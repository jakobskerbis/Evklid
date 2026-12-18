// Tabla iz kosov, shramba odjemalca (korak 9 neskončne table, načrt tabla-iz-kosov-nacrt.md §3–5, PR 4). Strežnik:
// server/zvezek-kosi.js (PUT/GET …/strani/:sid/kosi), čiste funkcije: public/zvezek/kosi.js (razdeli, razlika, zdruzi).
// Celo stran shranjuje public/zvezek/shramba.js; od nje ta modul vzame vrsto na napravi (IndexedDB »evklid-zvezek«,
// brez nje pomnilnik), napako NapakaZvezka in seznam odprtih shramb za odjavo (posljiPredOdjavo).
//
// - Tabla (odpriTablo) hrani za vsak naložen kos njegovo različico na strežniku in kanoničen niz ob zadnjem
//   shranjevanju (osnova). Shrani se le kos, ki je naložen in se razlikuje od osnove (razlika); nov kos, ki ga v kazalu
//   ni, ima različico 0. V kos iz kazala, ki ni naložen, se NIKOLI ne piše: najprej se naloži (GET, unija s tem, kar je
//   na napravi), sicer počaka (ni povezave).
// - Zamik 1,2 s kot shramba.js; zapisi ene table gredo po vrsti. Paketi do PAKET_B bajtov (telo PUT ima mejo 1 MB,
//   server/app.js zvezekJson) in do 64 kosov; dodani in spremenjeni kosi pred izbrisanimi (premik z lasom čez rob
//   paketov tako kvečjemu za hip podvoji, nikoli ne izgubi).
// - 409 zvezek_razlicica (zastareli kosi): kosi s strežnika, trismerno združevanje z osnovo (zdruzi), nov poskus, največ
//   KROGI krogov; obZdruzeno(zid, stran, ključi) naj tablo nariše znova in pokaže obvestilo. 423 (neberljiv kos):
//   kos se nikoli ne prepiše, ostane na napravi. 413 zvezek_kos_velik ali poln kos že na napravi: obPolno(zid, stran, k).
// - Kopija na napravi: en vnos na umazan kos, ključ »profil:zvezek:stran:kx,ky« (kos, razlicica, osnova, nalozen,
//   vsebina); izbriše se, ko je kos shranjen. Ob odprtju table se kopije vrnejo v pomnilnik (kot ob zapisu), kopije
//   zaprtih tabel gredo na strežnik ob »online« in pred odjavo (posljiKose, keepalive za majhna telesa).
// - Kopija cele strani (pf 3) table iz kosov ne prepiše table, ampak gre med spore (zvezek.js, potrebenPf s kosi).
import { vrstaZapisi, vrstaBrisi, vrstaVse, prijaviOdprto, NapakaZvezka } from "./shramba.js";
import { razdeli, razlika, zapisKosa, zdruzi, kljuc, izKljuca } from "./kosi.js";
import { izZapisa, obseg, pokrijVsebino, cistOb, mejeVsebine, MAX_POTEZ, STRAN_B, PF_KOSI, OB_MAX } from "./poteza.js";
import { predmetIzZapisa } from "./evklid.js";
import { cistJezicek } from "./kazalo.js";

const ZAMIK = 1200; // ms po zadnji spremembi (kot shramba.js)
export const PAKET_B = 900_000; // telo PUT pod 1 MB (express.json), z rezervo za glavo
const MAX_V_PAKETU = 64; // server/zvezek-kosi.js MAX_KOSOV_ZAPIS
const MAX_BRANJE = 32; // server/zvezek-kosi.js MAX_KOSOV_BRANJE
const KEEPALIVE_B = 60_000; // brskalnik dovoli keepalive do 64 KB teles hkrati
const KROGI = 4; // največ krogov (409, 423, 413) na eno shranjevanje

const enc = new TextEncoder();
const bajti = (s) => enc.encode(s).length;
const zaPonovno = (e) => e.mreza || !e.status || e.status >= 500;
const unija = (a, b) => (!a ? b : !b ? a : [Math.min(a[0], b[0]), Math.min(a[1], b[1]), Math.max(a[2], b[2]), Math.max(a[3], b[3])]);
const CELA = [-OB_MAX, -OB_MAX, OB_MAX, OB_MAX];
const izPredmeta = (p) => predmetIzZapisa(p, mejeVsebine("neskoncna"), CELA);
// vsebina kosa (zapis) → poteze in predmeti v pomnilniku
const izVsebine = (v) => ({ poteze: (v?.poteze || []).map(izZapisa), predmeti: (v?.predmeti || []).map(izPredmeta).filter(Boolean) });

// keepalive (odhod, odjava): zahteva preživi zaprt zavihek; skupni proračun KEEPALIVE_B za vse hkratne zahteve
let odhodB = 0;
async function zahteva(url, { method = "GET", body, odhod = false } = {}) {
  const telo = body ? JSON.stringify(body) : undefined;
  const n = odhod && telo ? bajti(telo) : 0;
  const keepalive = odhod && !!telo && odhodB + n < KEEPALIVE_B;
  if (keepalive) odhodB += n;
  let res;
  try {
    res = await fetch(url, { method, credentials: "same-origin", headers: telo ? { "Content-Type": "application/json" } : {}, body: telo, ...(keepalive ? { keepalive: true } : {}) });
  } catch {
    throw new NapakaZvezka(0, null, true);
  } finally {
    if (keepalive) odhodB -= n;
  }
  const data = await res.json().catch(() => null);
  if (!res.ok) throw new NapakaZvezka(res.status, data, res.status === 503 && !!res.headers?.get?.("X-Offline"));
  return data;
}
// GET …/kosi?k=… po MAX_BRANJE: Map ključ → { kx, ky, razlicica, vsebina | null, neberljiv? }
async function beri(pot, kljuci) {
  const out = new Map();
  for (let i = 0; i < kljuci.length; i += MAX_BRANJE) {
    const r = await zahteva(`${pot}?k=${encodeURIComponent(kljuci.slice(i, i + MAX_BRANJE).join(";"))}`);
    for (const x of r?.kosi || []) out.set(kljuc(x.kx, x.ky), x);
  }
  return out;
}

// Paketi za PUT: seznam [{ k, kx, ky, razlicica, z (zapisKosa ali null) }] → paketi pod meja bajtov in do 64 kosov,
// dodani in spremenjeni kosi pred izbrisanimi (z: null).
export function vPakete(seznam, meja = PAKET_B) {
  const out = [];
  let p = [], b = 0;
  for (const x of [...seznam.filter((x) => x.z), ...seznam.filter((x) => !x.z)]) {
    const n = (x.z ? bajti(x.z.niz) : 4) + 80;
    if (p.length && (b + n > meja || p.length >= MAX_V_PAKETU)) (out.push(p), (p = []), (b = 0));
    p.push(x);
    b += n;
  }
  if (p.length) out.push(p);
  return out;
}
const teloKosov = (paket) => paket.map((x) => ({ kx: x.kx, ky: x.ky, razlicica: x.razlicica, vsebina: x.z ? x.z.vsebina : null }));
const kodaNapake = (e) => (e.body?.taken ? "taken" : e.code || "other");

// Zamenja kose table v pomnilniku z združenimi (Map ključ → { poteze, predmeti }); lokalni: razdeli tik pred zdruzi.
// Seznama ostaneta isti tabeli (urejevalnik ima nanju sklic); kos pride na mesto svoje prve poteze ali na konec.
function zamenjaj(stran, zamenjave, lokalni) {
  const stari = new Map();
  for (const k of zamenjave.keys()) for (const x of [...(lokalni.get(k)?.poteze || []), ...(lokalni.get(k)?.predmeti || [])]) stari.set(x, k);
  const sestavi = (seznam, polje) => {
    const out = [], vstavljeni = new Set();
    const vstavi = (k) => {
      vstavljeni.add(k);
      for (const y of zamenjave.get(k)[polje]) out.push(y);
    };
    for (const x of seznam) {
      const k = stari.get(x);
      if (k === undefined) out.push(x);
      else if (!vstavljeni.has(k)) vstavi(k);
    }
    for (const k of zamenjave.keys()) if (!vstavljeni.has(k)) vstavi(k);
    seznam.length = 0;
    for (const x of out) seznam.push(x);
  };
  sestavi(stran.poteze, "poteze");
  sestavi((stran.predmeti ||= []), "predmeti");
}

// Kopije kosov zaprtih tabel (vrsta na napravi, vseh profilov) na strežnik: ob »online« in pred odjavo (shramba.js
// posljiPredOdjavo). Kos brez znane osnove (ni bil naložen) ali zastarel (409) se najprej prebere in združi; neberljiv
// (423) ali prevelik kos ostane na napravi. Vrne { mreza: ključi, ki niso šli zaradi povezave }.
export async function posljiKose(vnosi, { konec = Infinity, odhod = false } = {}) {
  const mreza = new Set();
  const table = new Map();
  for (const v of vnosi) {
    if (!v?.kos) continue;
    const p = String(v.kljuc).split(":").slice(0, 3).join(":");
    table.has(p) ? table.get(p).push(v) : table.set(p, [v]);
  }
  for (const [p, vs] of table) {
    if (Date.now() >= konec) break;
    const [profil, zid, sid] = p.split(":");
    try {
      await posljiZaprto(`/api/students/${profil}/zvezek/${zid}/strani/${sid}/kosi`, vs, odhod);
    } catch (e) {
      if (zaPonovno(e)) for (const v of vs) mreza.add(v.kljuc);
    }
  }
  return { mreza };
}
async function posljiZaprto(pot, vnosi, odhod) {
  const ostali = new Map(vnosi.map((v) => [v.kos, { ...v }]));
  const ob = vnosi.map((v) => cistOb(v.ob)).reduce(unija, null);
  const zapisi = (v) => {
    const { kljuc: k, zastarel, ...brez } = v;
    return vrstaZapisi(k, brez);
  };
  for (let krog = 0; krog < KROGI && ostali.size; krog++) {
    const zaBranje = [...ostali.values()].filter((v) => !v.nalozen || v.zastarel).map((v) => v.kos);
    if (zaBranje.length) {
      const s = await beri(pot, zaBranje);
      for (const k of zaBranje) {
        const v = ostali.get(k), sk = s.get(k);
        if (!sk || sk.neberljiv) {
          ostali.delete(k); // ostane na napravi
          continue;
        }
        const rez = zdruzi(sk, v.nalozen ? (v.osnova ?? null) : null, izVsebine(v.vsebina));
        const z = zapisKosa(rez);
        const nov = { ...v, razlicica: sk.razlicica, nalozen: true, zastarel: false, osnova: rez.osnova, vsebina: z ? z.vsebina : null };
        ostali.set(k, nov);
        await zapisi(nov);
      }
    }
    const seznam = [];
    for (const v of ostali.values()) {
      const niz = v.vsebina ? JSON.stringify(v.vsebina) : null;
      // brez sprememb glede na osnovo: kopija ni več potrebna
      if (niz === (v.osnova ?? null)) {
        await vrstaBrisi(v.kljuc);
        ostali.delete(v.kos);
      } else seznam.push({ k: v.kos, kx: v.kx, ky: v.ky, razlicica: v.razlicica, z: niz && { vsebina: v.vsebina, niz } });
    }
    for (const paket of vPakete(seznam)) {
      try {
        const r = await zahteva(pot, { method: "PUT", body: { pf: PF_KOSI, ...(ob ? { glava: { ob } } : {}), kosi: teloKosov(paket) }, odhod });
        for (const x of r?.kosi || []) {
          const v = ostali.get(kljuc(x.kx, x.ky));
          if (!v) continue;
          await vrstaBrisi(v.kljuc);
          ostali.delete(v.kos);
        }
      } catch (e) {
        const kosi = (Array.isArray(e.body?.kosi) ? e.body.kosi : []).map((x) => kljuc(x.kx, x.ky));
        if (e.status === 409 && e.code === "zvezek_razlicica" && kosi.length) for (const k of kosi) ostali.has(k) && (ostali.get(k).zastarel = true);
        else if (e.status === 423 && kosi.length) for (const k of kosi) ostali.delete(k);
        else if (e.status === 413 && e.code === "zvezek_kos_velik") ostali.delete(kljuc(e.body.kx, e.body.ky));
        else throw e;
        break;
      }
    }
  }
}

export function ustvariShramboKosov(studentId, { obStanju = () => {}, obZdruzeno = () => {}, obPolno = () => {} } = {}) {
  const pot = `/api/students/${studentId}/zvezek`;
  const table = new Map(); // id strani → tabla (odpriTablo)
  const caka = new Set(); // id strani: brez povezave ali 5xx → nov poskus ob »online« in vsakih 15 s
  const zavrnjene = new Map(); // id strani → koda (strežnik je zapis zavrnil; nov poskus ob naslednji spremembi)
  let vTeku = 0;
  const umazanoZadrzano = (t) => [...t.zadrzani].find(([k]) => t.umazani.has(k))?.[1].code;
  function stanje() {
    let koda = [...zavrnjene.values()][0] || null;
    for (const t of table.values()) koda ||= umazanoZadrzano(t) || null;
    const zamik = [...table.values()].some((t) => t.casovnik);
    obStanju(koda ? "error" : caka.size ? "offline" : zamik || vTeku ? "saving" : "saved", koda);
  }
  const tabla = (sid) => {
    const t = table.get(sid);
    if (!t) throw new Error("Tabla iz kosov ni odprta (odpriTablo).");
    return t;
  };
  const kljucNaNapravi = (t, k) => `${studentId}:${t.zid}:${t.sid}:${k}`;
  const shranjeni = (t) => new Map([...t.nalozeni].map(([k, v]) => [k, v.niz]));
  const umazani = (t) => (t.umazani = razlika(razdeli(t.stran.poteze, t.stran.predmeti || []), shranjeni(t)));

  // Odpre tablo iz kosov: kazalo [[kx, ky, razlicica, …]] s strežnika (odprtje zvezka). Kopije kosov z naprave se vrnejo
  // v pomnilnik (v stran) s svojo različico in osnovo, kot ob zapisu; klic pred prvim nalozi. Vrne { obnovljeni }.
  async function odpriTablo(zid, stran, { kazalo = [] } = {}) {
    const t = { zid, sid: stran.id, stran, pot: `${pot}/${zid}/strani/${stran.id}/kosi`, kazalo: new Map(), nalozeni: new Map(), zadrzani: new Map(), vNapravi: new Map(), umazani: new Map(), nalaganje: new Map(), casovnik: 0, veriga: Promise.resolve(), jz: JSON.stringify(cistJezicek(stran.jz) || null), meja: PAKET_B };
    for (const v of kazalo || []) t.kazalo.set(kljuc(v[0], v[1]), v[2]);
    table.set(stran.id, t);
    stran.predmeti ||= [];
    const obnovljeni = [];
    for (const v of await vrstaVse(`${studentId}:${zid}:${stran.id}:`)) {
      if (!v.kos || table.get(stran.id) !== t) continue;
      const d = izVsebine(v.vsebina);
      for (const s of d.poteze) stran.poteze.push(s);
      for (const p of d.predmeti) stran.predmeti.push(p);
      if (v.nalozen) t.nalozeni.set(v.kos, { razlicica: v.razlicica, niz: v.osnova ?? null });
      if (cistOb(v.ob)) stran.ob = unija(cistOb(stran.ob), cistOb(v.ob));
      t.vNapravi.set(v.kos, {});
      obnovljeni.push(v.kos);
    }
    if (obnovljeni.length) shraniKasneje(zid, stran);
    return { obnovljeni };
  }

  // Strežnikovi kosi (beri) v pomnilnik: trismerno z osnovo (zOsnovo, po 409) ali unija s tem, kar je že na napravi
  // (nalaganje: kosa ni bilo v pomnilniku). Sinhrono: razdeli, zdruzi in zamenjaj brez vmesnega čakanja.
  function vstavi(t, kosi, zOsnovo) {
    const lokalni = razdeli(t.stran.poteze, t.stran.predmeti || []);
    const zamenjave = new Map();
    for (const [k, s] of kosi) {
      const rez = zdruzi(s, zOsnovo ? (t.nalozeni.get(k)?.niz ?? null) : null, lokalni.get(k));
      zamenjave.set(k, rez);
      t.nalozeni.set(k, { razlicica: s.razlicica, niz: rez.osnova });
      if (s.neberljiv) t.zadrzani.set(k, { code: "zvezek_kos_neberljiv" });
      if (s.razlicica) t.kazalo.set(k, s.razlicica);
      else t.kazalo.delete(k);
    }
    zamenjaj(t.stran, zamenjave, lokalni);
    return [...kosi.keys()];
  }

  // Naloži kose (vidni del, PR 5): kos, ki je že naložen, ostane. Poteze kosa pridejo v stran.poteze (unija s potezami,
  // ki jih je naprava v ta kos že narisala). Vrne ključe na novo naloženih kosov.
  async function nalozi(sid, kljuci) {
    const t = tabla(sid);
    const nove = [...new Set(kljuci)].filter((k) => !t.nalozeni.has(k) && !t.nalaganje.has(k));
    const cakam = kljuci.map((k) => t.nalaganje.get(k)).filter(Boolean);
    if (nove.length) {
      const p = beri(t.pot, nove).then((kosi) => (table.get(sid) === t ? vstavi(t, kosi, false) : []));
      for (const k of nove) t.nalaganje.set(k, p);
      try {
        await p;
      } finally {
        for (const k of nove) t.nalaganje.delete(k);
      }
    }
    await Promise.all(cakam.map((p) => p.catch(() => {})));
    return nove.filter((k) => t.nalozeni.has(k));
  }

  // Kopija na napravi: vsak umazan kos en vnos (le, ko se je spremenil), čisti kosi se pozabijo.
  async function naNapravo(t) {
    const u = umazani(t);
    const dela = [];
    for (const [k, z] of u) {
      const n = t.nalozeni.get(k);
      const v = { niz: z ? z.niz : null, razlicica: n?.razlicica ?? 0, nalozen: !!n || !t.kazalo.has(k), osnova: n?.niz ?? null };
      const prej = t.vNapravi.get(k);
      if (prej && ["niz", "razlicica", "nalozen", "osnova"].every((p) => prej[p] === v[p])) continue;
      t.vNapravi.set(k, v);
      const [kx, ky] = izKljuca(k);
      dela.push(vrstaZapisi(kljucNaNapravi(t, k), { kos: k, zid: t.zid, sid: t.sid, kx, ky, razlicica: v.razlicica, nalozen: v.nalozen, osnova: v.osnova, ob: cistOb(t.stran.ob), vsebina: z ? z.vsebina : null }));
    }
    for (const k of [...t.vNapravi.keys()])
      if (!u.has(k)) {
        t.vNapravi.delete(k);
        dela.push(vrstaBrisi(kljucNaNapravi(t, k)));
      }
    await Promise.all(dela);
  }

  // Kosi za zapis: le naloženi (ali novi, ki jih v kazalu ni); kos iz kazala, ki ni naložen, se najprej naloži.
  // Vrne { seznam, glava } ali { koda } (cela tabla ne gre: vsebina čez ±OB_MAX).
  async function pripravi(t) {
    const { stran } = t;
    const p = pokrijVsebino(obseg(stran), stran.poteze, stran.predmeti || []);
    if (p.cez) return { koda: "zvezek_stran_velika" };
    if (!stran.ob || p.ob.some((v, i) => v !== stran.ob[i])) stran.ob = p.ob.slice();
    const nenalozeni = (u) => [...u.keys()].filter((k) => t.kazalo.has(k) && !t.nalozeni.has(k));
    const prej = nenalozeni(umazani(t));
    if (prej.length) obZdruzeno(t.zid, stran, vstavi(t, await beri(t.pot, prej), false));
    const u = umazani(t);
    const seznam = [];
    for (const [k, z] of u) {
      if (t.kazalo.has(k) && !t.nalozeni.has(k)) continue; // naložil se bo v naslednjem krogu (sprememba med branjem)
      const h = t.zadrzani.get(k);
      if (h && (h.code === "zvezek_kos_neberljiv" || h.niz === (z ? z.niz : null))) continue;
      t.zadrzani.delete(k);
      if (z && (z.vsebina.poteze.length > MAX_POTEZ || bajti(z.niz) > STRAN_B)) {
        t.zadrzani.set(k, { code: "zvezek_kos_velik", niz: z.niz });
        obPolno(t.zid, stran, k);
        continue;
      }
      const [kx, ky] = izKljuca(k);
      seznam.push({ k, kx, ky, razlicica: t.nalozeni.get(k)?.razlicica ?? 0, z });
    }
    const glava = { ob: cistOb(stran.ob) };
    const jz = cistJezicek(stran.jz) || null;
    if (JSON.stringify(jz) !== t.jz) glava.jz = jz;
    return { seznam, glava };
  }

  function uspeh(t, paket, r, glava) {
    if (Number.isInteger(r?.razlicica)) t.stran.razlicica = r.razlicica;
    const poslani = new Map(paket.map((x) => [x.k, x]));
    for (const x of r?.kosi || []) {
      const k = kljuc(x.kx, x.ky), p = poslani.get(k);
      if (!p) continue;
      t.nalozeni.set(k, { razlicica: x.razlicica, niz: p.z ? p.z.niz : null });
      if (x.razlicica) t.kazalo.set(k, x.razlicica);
      else t.kazalo.delete(k);
    }
    if ("jz" in glava) t.jz = JSON.stringify(glava.jz);
  }

  // Zavrnitev enega paketa: true = nov krog (409 združi, 423 in 413 kos zadrži), false = napaka velja.
  async function obZavrnitvi(t, e, paket) {
    const kosi = (Array.isArray(e.body?.kosi) ? e.body.kosi : []).map((x) => kljuc(x.kx, x.ky));
    if (e.status === 409 && e.code === "zvezek_razlicica" && kosi.length) {
      obZdruzeno(t.zid, t.stran, vstavi(t, await beri(t.pot, kosi), true));
      return true;
    }
    if (e.status === 423 && e.code === "zvezek_kos_neberljiv" && kosi.length) {
      for (const k of kosi) t.zadrzani.set(k, { code: e.code });
      return true;
    }
    if (e.status === 413 && e.code === "zvezek_kos_velik" && Number.isInteger(e.body.kx)) {
      const k = kljuc(e.body.kx, e.body.ky);
      t.zadrzani.set(k, { code: e.code, niz: paket.find((x) => x.k === k)?.z?.niz ?? null });
      obPolno(t.zid, t.stran, k);
      return true;
    }
    // telo čez mejo strežnika (413 brez code): manjši paketi
    if (e.status === 413 && !e.code && paket.length > 1) {
      t.meja = Math.floor(t.meja / 2);
      return true;
    }
    return false;
  }

  // Zapis table: vrne kodo, če je tabla zavrnjena v celoti (cez), sicer null; napaka (povezava, 4xx) se vrže.
  async function posljiTablo(t, odhod) {
    for (let krog = 0; krog < KROGI; krog++) {
      const pr = await pripravi(t);
      if (pr.koda) return pr.koda;
      if (!pr.seznam.length && !("jz" in pr.glava)) return null;
      let znova = false;
      for (const paket of pr.seznam.length ? vPakete(pr.seznam, t.meja) : [[]]) {
        try {
          uspeh(t, paket, await zahteva(t.pot, { method: "PUT", body: { pf: PF_KOSI, glava: pr.glava, kosi: teloKosov(paket) }, odhod }), pr.glava);
        } catch (e) {
          if (!(e instanceof NapakaZvezka) || !(await obZavrnitvi(t, e, paket))) throw e;
          znova = true;
          break;
        }
      }
      if (!znova) return null;
    }
    throw new NapakaZvezka(409, { code: "zvezek_razlicica" });
  }

  async function izvedi(t, odhod) {
    vTeku++;
    try {
      await naNapravo(t); // najprej na napravo: ob zaprtju zavihka ali izpadu povezave kos ne izgine
      stanje();
      const koda = await posljiTablo(t, odhod);
      caka.delete(t.sid);
      if (koda) (zavrnjene.set(t.sid, koda), obPolno(t.zid, t.stran, null));
      else zavrnjene.delete(t.sid);
    } catch (e) {
      if (zaPonovno(e)) caka.add(t.sid);
      else (caka.delete(t.sid), zavrnjene.set(t.sid, kodaNapake(e)));
    } finally {
      await naNapravo(t).catch(() => {});
      vTeku--;
      stanje();
    }
  }
  function shraniZdaj(zid, stran, { odhod = false } = {}) {
    const t = tabla(stran.id);
    clearTimeout(t.casovnik);
    t.casovnik = 0;
    const p = t.veriga.then(() => izvedi(t, odhod));
    t.veriga = p.catch(() => {});
    return p;
  }
  function shraniKasneje(zid, stran) {
    const t = tabla(stran.id);
    zavrnjene.delete(t.sid); // nova vsebina: nov poskus
    clearTimeout(t.casovnik);
    t.casovnik = setTimeout(() => shraniZdaj(zid, stran), ZAMIK);
    naNapravo(t); // na napravo takoj (brez čakanja na zamik)
    stanje();
  }
  async function izprazni({ odhod = false } = {}) {
    await Promise.all([...table.values()].filter((t) => t.casovnik).map((t) => shraniZdaj(t.zid, t.stran, { odhod })));
    await Promise.all([...table.values()].map((t) => t.veriga));
  }

  // Ponovni poskus ob »online« in vsakih 15 s: odprte table, ki čakajo; kopije zaprtih tabel tega profila (ob
  // »online«, ob odprtju shrambe in dokler kakšna čaka na povezavo).
  let zaprte = true;
  let poskusTece = false;
  async function poskusi() {
    if (poskusTece) return;
    poskusTece = true;
    try {
      for (const t of [...table.values()]) if (caka.has(t.sid) && !t.casovnik) await shraniZdaj(t.zid, t.stran);
      if (zaprte) {
        const odprte = new Set([...table.values()].map((t) => `${studentId}:${t.zid}:${t.sid}`));
        const vnosi = (await vrstaVse(`${studentId}:`)).filter((v) => v.kos && !odprte.has(String(v.kljuc).split(":").slice(0, 3).join(":")));
        zaprte = vnosi.length > 0 && (await posljiKose(vnosi)).mreza.size > 0;
      }
    } finally {
      poskusTece = false;
      stanje();
    }
  }
  const obPovezavi = () => ((zaprte = true), poskusi());
  addEventListener("online", obPovezavi);
  const ponovno = setInterval(poskusi, 15000);

  // Odjava (shramba.js posljiPredOdjavo) in odhod (pagehide): zamik takoj, čakajoče in zavrnjene table znova; keepalive
  // za majhna telesa (kopije na napravi ostanejo za vsak primer).
  async function predOdjavo() {
    for (const sid of new Set([...caka, ...zavrnjene.keys()])) {
      const t = table.get(sid);
      if (t && !t.casovnik) (zavrnjene.delete(sid), shraniZdaj(t.zid, t.stran, { odhod: true }));
    }
    await izprazni({ odhod: true });
  }
  const odjavi = prijaviOdprto({
    predOdjavo,
    kljuci: () => [...table.values()].flatMap((t) => [...t.vNapravi.keys()].map((k) => kljucNaNapravi(t, k))),
    mreza: (k) => [...table.values()].some((t) => caka.has(t.sid) && String(k).startsWith(`${studentId}:${t.zid}:${t.sid}:`)),
  });

  return {
    odpriTablo,
    nalozi,
    shraniKasneje,
    shraniZdaj,
    izprazni,
    posljiObOdhodu: predOdjavo,
    // kos je naložen (različica in osnova znani)
    nalozen: (sid, k) => !!table.get(sid)?.nalozeni.has(k),
    // tabla je na strežniku taka, kot je na napravi
    shranjena: (sid) => {
      const t = table.get(sid);
      return !t || (!t.casovnik && !vTeku && !caka.has(sid) && !zavrnjene.has(sid) && !umazani(t).size);
    },
    // kopije kosov table na napravi (vnosi vrste)
    naNapravi: async (zid, sid) => (await vrstaVse(`${studentId}:${zid}:${sid}:`)).filter((v) => v.kos),
    // stran izbrisana (koš): kopije njenih kosov se pozabijo
    async pozabiTablo(zid, sid) {
      const t = table.get(sid);
      if (t) (clearTimeout(t.casovnik), table.delete(sid));
      caka.delete(sid);
      zavrnjene.delete(sid);
      for (const v of await vrstaVse(`${studentId}:${zid}:${sid}:`)) if (v.kos) await vrstaBrisi(v.kljuc);
      stanje();
    },
    // zapri tablo (nova stran ali zvezek): najprej shrani; kopije, ki ostanejo, gredo kot kopije zaprte table
    async zapriTablo(sid) {
      const t = table.get(sid);
      if (!t) return;
      if (t.casovnik) shraniZdaj(t.zid, t.stran);
      await t.veriga;
      if (table.get(sid) === t) table.delete(sid);
      if (t.vNapravi.size) zaprte = true;
      caka.delete(sid);
      zavrnjene.delete(sid);
      stanje();
    },
    // »Poskusi znova«: zavrnjene in čakajoče table takoj znova; zadržani kosi (razen neberljivih) gredo znova
    poskusiZnova() {
      for (const t of table.values()) {
        for (const [k, h] of [...t.zadrzani]) if (h.code !== "zvezek_kos_neberljiv") t.zadrzani.delete(k);
        if ((zavrnjene.has(t.sid) || caka.has(t.sid)) && !t.casovnik) (zavrnjene.delete(t.sid), shraniZdaj(t.zid, t.stran));
      }
      zaprte = true;
      poskusi();
    },
    zapri() {
      removeEventListener("online", obPovezavi);
      clearInterval(ponovno);
      for (const t of table.values()) clearTimeout(t.casovnik);
      odjavi();
    },
  };
}
