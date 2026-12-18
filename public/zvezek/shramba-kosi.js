// Tabla iz kosov, shramba odjemalca (korak 9 neskončne table, načrt tabla-iz-kosov-nacrt.md §3–5, PR 4). Strežnik:
// server/zvezek-kosi.js (PUT/GET …/strani/:sid/kosi), čiste funkcije: public/zvezek/kosi.js (razdeli, razlika, zdruzi).
// Celo stran shranjuje public/zvezek/shramba.js; od nje ta modul vzame vrsto na napravi (IndexedDB »evklid-zvezek«,
// brez nje pomnilnik), napako NapakaZvezka in seznam odprtih shramb za odjavo (posljiPredOdjavo).
//
// - Tabla (odpriTablo) hrani za vsak naložen kos njegovo različico na strežniku in kanoničen niz ob zadnjem
//   shranjevanju (osnova). Shrani se le kos, ki je naložen in se razlikuje od osnove (razlika); nov kos, ki ga v kazalu
//   ni, ima različico 0. V kos iz kazala, ki ni naložen, se NIKOLI ne piše: najprej se naloži (GET, unija s tem, kar je
//   na napravi), sicer počaka (ni povezave).
// - Zamik 1,2 s kot shramba.js; zapisi ene table gredo po vrsti. Paketi do PAKET_B bajtov (telo PUT ima mejo 2 MB,
//   server/app.js VELIKA_TELESA) in do 64 kosov; najprej kosi, ki črnilo dobijo ali ohranijo, nato kosi, ki ga izgubijo
//   (spremenjeni z manj potezami ali predmeti in izbrisani). Če je kakšen umazan kos zadržan (423, 413, še ni naložen,
//   paket zavrnjen), kosi z izgubo počakajo in ostanejo umazani: premik z lasom tako izvora nikoli ne zbriše, preden je
//   shranjen cilj (kvečjemu za hip podvoji).
// - 409 zvezek_razlicica (zastareli kosi): kosi s strežnika, trismerno združevanje z osnovo (zdruzi), nov poskus, največ
//   KROGI krogov (nato velja zadnji vzrok); obZdruzeno(zid, stran, ključi, { spor: true }) naj tablo nariše znova in
//   pokaže obvestilo (brez spor: kos, v katerega je naprava pisala, se je pred zapisom naložil; le izris).
//   409 lahko našteje tudi kos, ki ni zastarel: v njem je še predmet z id-jem iz zapisa (id je edinstven na tabli); po
//   vsakem nalaganju in združitvi ostane en predmet na id (kosi.js dvojniki), kos z odstranjeno kopijo se shrani, predmet
//   iz kosa v kos (poveziPremike) pa gre z izvorom v istem PUT.
//   423 (neberljiv kos): kos se nikoli ne prepiše, ostane na napravi. 413 zvezek_kos_velik, poln kos že na napravi ali
//   en sam kos čez mejo telesa: obPolno(zid, stran, k) (zaprta tabla: stran null, 4. argument id strani).
//   Premik čez več kosov, ki ne gre v en paket (prevelikeSkupine) ali ga strežnik zavrne s 413: kosi skupine počakajo
//   (stanje napaka zvezek_premik_velik, obPolno s kodo), dokler se kateri ne spremeni; nikoli se ne razdeli.
// - Kopija na napravi: en vnos na umazan kos, ključ »profil:zvezek:stran:kx,ky« (kos, razlicica, osnova, nalozen,
//   vsebina); izbriše se, ko je kos shranjen. Ob odprtju table se kopije vrnejo v pomnilnik (kot ob zapisu), kopije
//   zaprtih tabel gredo na strežnik ob »online« in pred odjavo (posljiKose, keepalive za majhna telesa). Pošiljanje
//   kopij zaprte table se ustavi, ko se tabla odpre ali pozabi; odpriTablo počaka, da se konča.
// - Odprta tabla: ponovni odpriTablo iste strani vrne obstoječe stanje ({ obnovljeni: [], stran }); zapriTablo in
//   pozabiTablo počakata tekoče shranjevanje, po njiju shraniKasneje ne naredi nič. odlozi (PR 5) vzame čist kos iz
//   pomnilnika skupaj z osnovo.
// - Kopija cele strani (pf 3) table iz kosov ne prepiše table, ampak gre med spore (zvezek.js, potrebenPf s kosi).
// - Pretvorba (PR 7): odpriTablo s pretvori { razlicica, osnova, obPretvorjeno? } odpre tablo v enem zapisu; kosi
//   osnove (vsebina strežnika) so naloženi z različico 0, prvi PUT ima pretvori in cele kose, ki se razlikujejo od
//   osnove (strežnik ostale razdeli sam). Do uspeha ni kopij kosov na napravi in nič se ne odloži; po uspehu
//   obPretvorjeno(zid, stran) (iz pretvori, sicer iz možnosti shrambe; tudi ko se tabla zapira). Zavrnjena pretvorba
//   (npr. 413 zvezek_poln, ne spor): pretvori.obZavrnjeno(zid, stran), tabla ostane odprta in pretvorbo poskusi znova
//   ob naslednji spremembi. Paket ima različice kosov ob pošiljanju (po pretvorbi v prvem paketu imajo kosi osnove v
//   naslednjih paketih že novo različico).
// - Brez združevanja (zdruzi: false) in ob 409 pretvorbe: tabla neha pošiljati (spor) in obSporu(zid, stran) naj
//   različico shrani kot novo stran; koncajSpor, ko to ne uspe.
import { vrstaZapisi, vrstaBrisi, vrstaVse, prijaviOdprto, NapakaZvezka } from "./shramba.js";
import { razdeli, razlika, zapisKosa, zapisPredmeta, zdruzi, dvojniki, kljuc, izKljuca } from "./kosi.js";
import { izZapisa, obseg, pokrijVsebino, cistOb, mejeVsebine, kljucKosa, MAX_POTEZ, STRAN_B, PF_KOSI, OB_MAX } from "./poteza.js";
import { predmetIzZapisa } from "./evklid.js";
import { cistJezicek } from "./kazalo.js";

const ZAMIK = 1200; // ms po zadnji spremembi (kot shramba.js)
export const PAKET_B = 1_900_000; // telo PUT pod 2 MB (server/app.js VELIKA_TELESA za …/kosi), z rezervo za glavo; premik med dvema polnima kosoma (2 × 512 KB) gre v en paket
const MAX_V_PAKETU = 64; // server/zvezek-kosi.js MAX_KOSOV_ZAPIS
export const MAX_BRANJE = 32; // server/zvezek-kosi.js MAX_KOSOV_BRANJE
const KEEPALIVE_B = 60_000; // brskalnik dovoli keepalive do 64 KB teles hkrati
const KROGI = 4; // največ krogov (409, 423, 413) na eno shranjevanje

// Table vseh shramb v tem zavihku, ključ »profil:zvezek:stran«: odprte (število odprtij), pozabljene (stran izbrisana)
// in tekoča pošiljanja kopij zaprtih tabel. Pošiljanje zaprte table se ustavi, ko je tabla odprta ali pozabljena.
const odprteTable = new Map();
const pozabljene = new Set();
const zaprtaVTeku = new Map();
const prosta = (p) => !odprteTable.get(p) && !pozabljene.has(p);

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
export async function beri(pot, kljuci) {
  const out = new Map();
  for (let i = 0; i < kljuci.length; i += MAX_BRANJE) {
    const r = await zahteva(`${pot}?k=${encodeURIComponent(kljuci.slice(i, i + MAX_BRANJE).join(";"))}`);
    for (const x of r?.kosi || []) out.set(kljuc(x.kx, x.ky), x);
  }
  return out;
}

// Kos izgubi črnilo: v osnovi (niz ob zadnjem shranjevanju) je poteza ali predmet, ki ga v novi vsebini (zapisKosa
// vsebina ali null) ni; večkratna množica zapisov.
export function izgubi(osnova, vsebina) {
  if (!osnova) return false;
  const b = JSON.parse(osnova);
  const n = new Map();
  for (const x of [...(vsebina?.poteze || []), ...(vsebina?.predmeti || [])]) {
    const s = JSON.stringify(x);
    n.set(s, (n.get(s) || 0) + 1);
  }
  for (const x of [...(b.poteze || []), ...(b.predmeti || [])]) {
    const s = JSON.stringify(x), c = n.get(s) || 0;
    if (!c) return true;
    n.set(s, c - 1);
  }
  return false;
}

// Premiki predmetov med kosi: predmet (id), ki ga v osnovi enega kosa seznama ni več, v drugem pa je na novo, poveže kosa
// v skupino (x.skupina = ključ prvega kosa skupine); skupina gre v isti PUT (vPakete), sicer bi strežnik id v novem kosu
// zavrnil (409: še je v starem), stari kos pa bi brez novega izgubil predmet. osnova(x) → niz kosa ob zadnjem shranjevanju.
export function poveziPremike(seznam, osnova) {
  const ids = (v) => new Set((v?.predmeti || []).map((p) => p?.id).filter((id) => typeof id === "string"));
  const odvzeti = new Map(), dodani = new Map(); // id → kosi
  for (const x of seznam) {
    const prej = osnova(x), b = ids(prej && JSON.parse(prej)), z = ids(x.z?.vsebina);
    for (const id of b) if (!z.has(id)) odvzeti.has(id) ? odvzeti.get(id).push(x) : odvzeti.set(id, [x]);
    for (const id of z) if (!b.has(id)) dodani.has(id) ? dodani.get(id).push(x) : dodani.set(id, [x]);
  }
  const koren = new Map(seznam.map((x) => [x, x]));
  const najdi = (x) => (koren.get(x) === x ? x : najdi(koren.get(x)));
  for (const [id, iz] of odvzeti) for (const a of iz) for (const d of dodani.get(id) || []) koren.set(najdi(d), najdi(a));
  const n = new Map();
  for (const x of seznam) n.set(najdi(x), (n.get(najdi(x)) || 0) + 1);
  for (const x of seznam) if (n.get(najdi(x)) > 1) x.skupina = najdi(x).k;
  return seznam;
}

// Paketi za PUT: seznam [{ k, kx, ky, razlicica, z (zapisKosa ali null), izgubi?, skupina? }] → paketi pod meja bajtov in
// do 64 kosov; najprej kosi, ki črnila ne izgubijo, nato spremenjeni z izgubo, na koncu izbrisani (z: null). Kosi iste
// skupine (poveziPremike) gredo skupaj, na mesto prvega izmed njih.
const velikostEnote = (x) => (x.z ? bajti(x.z.niz) : 4) + 80;
export function vPakete(seznam, meja = PAKET_B) {
  const out = [], enote = [], skupine = new Map();
  for (const x of [...seznam.filter((x) => x.z && !x.izgubi), ...seznam.filter((x) => x.z && x.izgubi), ...seznam.filter((x) => !x.z)]) {
    if (x.skupina === undefined) enote.push([x]);
    else if (skupine.has(x.skupina)) skupine.get(x.skupina).push(x);
    else (skupine.set(x.skupina, [x]), enote.push(skupine.get(x.skupina)));
  }
  let p = [], b = 0;
  for (const e of enote) {
    const n = e.reduce((v, x) => v + velikostEnote(x), 0);
    if (p.length && (b + n > meja || p.length + e.length > MAX_V_PAKETU)) (out.push(p), (p = []), (b = 0));
    p.push(...e);
    b += n;
  }
  if (p.length) out.push(p);
  return out;
}
// Skupine premikov (poveziPremike), ki ne gredo v en paket (nad meja bajtov ali nad MAX_V_PAKETU kosov), npr. en premik
// čez več polnih kosov: skupine se ne deli (izbris v izvoru in vpis v cilju gresta v isti PUT), zato se ne pošlje; kosi
// ostanejo na napravi in strežnik obdrži zadnje shranjeno stanje (zvezek_premik_velik: razveljavi ali premikaj po delih).
export function prevelikeSkupine(seznam, meja = PAKET_B) {
  const s = new Map();
  for (const x of seznam) {
    if (x.skupina === undefined) continue;
    const v = s.get(x.skupina) || { b: 0, n: 0 };
    s.set(x.skupina, { b: v.b + velikostEnote(x), n: v.n + 1 });
  }
  return new Set([...s].filter(([, v]) => v.b > meja || v.n > MAX_V_PAKETU).map(([k]) => k));
}
// paket, ki ga strežnik zavrne s 413, je ena sama nedeljiva skupina (manjši paketi ne pomagajo)
const enaSkupina = (paket) => paket.length > 1 && paket[0].skupina !== undefined && paket.every((x) => x.skupina === paket[0].skupina);
// Zadržan kos (kosi z izgubo počakajo): skupaj z izgubo počaka vsa njena skupina (premik predmeta ostane cel).
export const brezIzgube = (seznam) => {
  const cakajo = new Set(seznam.filter((x) => x.izgubi && x.skupina !== undefined).map((x) => x.skupina));
  return seznam.filter((x) => !x.izgubi && !cakajo.has(x.skupina));
};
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
// (423) ali prevelik kos ostane na napravi (prevelik: obPolno(zid, null, k, sid)). 413 zvezek_poln in 404 (strani ni,
// zvezek ali stran v košu): obPolno(zid, null, null, sid, koda), kopije ostanejo na napravi. Tabla, ki je odprta ali
// pozabljena, se preskoči ali ustavi. Vrne { mreza: ključi, ki niso šli zaradi povezave }.
export async function posljiKose(vnosi, { konec = Infinity, odhod = false, obPolno = () => {} } = {}) {
  const mreza = new Set();
  const table = new Map();
  for (const v of vnosi) {
    if (!v?.kos) continue;
    const p = String(v.kljuc).split(":").slice(0, 3).join(":");
    table.has(p) ? table.get(p).push(v) : table.set(p, [v]);
  }
  for (let [p, vs] of table) {
    if (Date.now() >= konec) break;
    // ta tabla se že pošilja (druga shramba, odjava): počakaj in vzemi kopije, kot so zdaj
    if (zaprtaVTeku.has(p)) {
      while (zaprtaVTeku.has(p)) await zaprtaVTeku.get(p).catch(() => {});
      vs = (await vrstaVse(`${p}:`)).filter((v) => v.kos);
    }
    if (!prosta(p) || !vs.length) continue;
    const [profil, zid, sid] = p.split(":");
    const tece = posljiZaprto(`/api/students/${profil}/zvezek/${zid}/strani/${sid}/kosi`, vs, odhod, p, (k) => obPolno(zid, null, k, sid));
    zaprtaVTeku.set(p, tece);
    try {
      await tece;
    } catch (e) {
      if (zaPonovno(e)) for (const v of vs) mreza.add(v.kljuc);
      // zvezki polni ali strani (zvezka) ni več ali je v košu: učenec izve (obPolno s kodo), kopije ostanejo na napravi
      else if ((e.status === 413 && e.code === "zvezek_poln") || e.status === 404) obPolno(zid, null, null, sid, e.code || "zvezek_ni_strani");
    } finally {
      zaprtaVTeku.delete(p);
    }
  }
  return { mreza };
}
async function posljiZaprto(pot, vnosi, odhod, p, polno) {
  const ostali = new Map(vnosi.map((v) => [v.kos, { ...v }]));
  const ob = vnosi.map((v) => cistOb(v.ob)).reduce(unija, null);
  // kopija se piše ali briše le, dokler tabla ni odprta ali pozabljena (sicer je kopija njena)
  const zapisi = (v) => {
    if (!prosta(p)) return false;
    const { kljuc: k, zastarel, ...brez } = v;
    return vrstaZapisi(k, brez).then(() => true);
  };
  const brisi = (v) => (prosta(p) ? vrstaBrisi(v.kljuc).then(() => true) : false);
  let meja = PAKET_B;
  let zadrzan = false; // kakšen kos ostane na napravi: kosi z izgubo črnila počakajo
  const zadrzi = (k) => ((zadrzan = true), ostali.delete(k));
  for (let krog = 0; krog < KROGI && ostali.size; krog++) {
    const zaBranje = [...ostali.values()].filter((v) => !v.nalozen || v.zastarel).map((v) => v.kos);
    if (zaBranje.length) {
      const s = await beri(pot, zaBranje);
      for (const k of zaBranje) {
        const v = ostali.get(k), sk = s.get(k);
        if (!sk || sk.neberljiv) {
          zadrzi(k); // ostane na napravi
          continue;
        }
        const rez = zdruzi(sk, v.nalozen ? (v.osnova ?? null) : null, izVsebine(v.vsebina));
        const z = zapisKosa(rez);
        const nov = { ...v, razlicica: sk.razlicica, nalozen: true, zastarel: false, osnova: rez.osnova, vsebina: z ? z.vsebina : null };
        ostali.set(k, nov);
        if (!(await zapisi(nov))) return;
      }
    }
    const seznam = [];
    for (const v of ostali.values()) {
      const niz = v.vsebina ? JSON.stringify(v.vsebina) : null;
      // brez sprememb glede na osnovo: kopija ni več potrebna
      if (niz === (v.osnova ?? null)) {
        if (!(await brisi(v))) return;
        ostali.delete(v.kos);
      } else seznam.push({ k: v.kos, kx: v.kx, ky: v.ky, razlicica: v.razlicica, z: niz && { vsebina: v.vsebina, niz }, izgubi: izgubi(v.osnova ?? null, v.vsebina) });
    }
    poveziPremike(seznam, (x) => ostali.get(x.k).osnova ?? null);
    const velike = prevelikeSkupine(seznam);
    for (const x of seznam) if (velike.has(x.skupina)) zadrzi(x.k); // prevelik premik ostane na napravi (odprta tabla ga pokaže)
    const gredo = (zadrzan ? brezIzgube(seznam) : seznam).filter((x) => !velike.has(x.skupina));
    for (const x of seznam) if (!gredo.includes(x)) ostali.delete(x.k); // ostane na napravi (kosov je malo)
    for (const paket of vPakete(gredo, meja)) {
      if (!prosta(p)) return;
      try {
        const r = await zahteva(pot, { method: "PUT", body: { pf: PF_KOSI, ...(ob ? { glava: { ob } } : {}), kosi: teloKosov(paket) }, odhod });
        for (const x of r?.kosi || []) {
          const v = ostali.get(kljuc(x.kx, x.ky));
          if (!v) continue;
          if (!(await brisi(v))) return;
          ostali.delete(v.kos);
        }
      } catch (e) {
        const kosi = (Array.isArray(e.body?.kosi) ? e.body.kosi : []).map((x) => kljuc(x.kx, x.ky));
        if (e.status === 409 && e.code === "zvezek_razlicica" && kosi.length) for (const k of kosi) ostali.has(k) && (ostali.get(k).zastarel = true);
        else if (e.status === 423 && kosi.length) for (const k of kosi) zadrzi(k);
        else if (e.status === 413 && e.code === "zvezek_kos_velik") {
          const k = kljuc(e.body.kx, e.body.ky);
          zadrzi(k);
          polno(k);
        } else if (e.status === 413 && !e.code && enaSkupina(paket)) for (const x of paket) zadrzi(x.k); // nedeljiv premik
        else if (e.status === 413 && !e.code && paket.length > 1) meja = Math.floor(meja / 2); // telo čez mejo: manjši paketi
        else if (e.status === 413 && !e.code) (zadrzi(paket[0].k), polno(paket[0].k));
        else throw e;
        break;
      }
    }
  }
}

export function ustvariShramboKosov(studentId, { obStanju = () => {}, obZdruzeno = () => {}, obPolno = () => {}, zdruzi: zdruziSpor = true, obSporu = null, obPretvorjeno = () => {} } = {}) {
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
  const kljucTable = (zid, sid) => `${studentId}:${zid}:${sid}`;
  const shranjeni = (t) => new Map([...t.nalozeni].map(([k, v]) => [k, v.niz]));
  const umazani = (t) => (t.umazani = razlika(razdeli(t.stran.poteze, t.stran.predmeti || []), shranjeni(t)));
  const lastna = (t) => table.get(t.sid) === t; // tabla je še odprta (ni zaprta, pozabljena ali odprta znova)
  // tabla ni več odprta za pošiljanje kopij zaprtih tabel (enkrat na tablo)
  function odjaviTablo(t) {
    if (t.odjavljena) return;
    t.odjavljena = true;
    const n = (odprteTable.get(t.p) || 1) - 1;
    n ? odprteTable.set(t.p, n) : odprteTable.delete(t.p);
  }
  function odstrani(t) {
    if (lastna(t)) table.delete(t.sid);
    odjaviTablo(t);
  }

  // Odpre tablo iz kosov: kazalo [[kx, ky, razlicica, …]] s strežnika (odprtje zvezka). Kopije kosov z naprave se vrnejo
  // v pomnilnik (v stran) s svojo različico in osnovo, kot ob zapisu; klic pred prvim nalozi. Vrne { obnovljeni }.
  // Že odprta stran (isti id, ista stran): nič se ne spremeni, vrne { obnovljeni: [], stran }. Druga stran z istim id
  // (urejevalnik jo je zamenjal): stara tabla se zapre (zapriTablo: shrani, ostanek na napravo), nato se odpre tabla
  // nove strani, da se shranjujejo njene spremembe. Tabla, ki se zapira, se najprej zapre. Tekoče pošiljanje kopij te
  // table kot zaprte se najprej konča (sicer bi izbrisalo ali prepisalo kopijo odprte table). Ima nova stran ob odprtju
  // že spremembe (shraniKasneje med zapiranjem stare ne naredi nič), se shranijo z zamikom.
  async function odpriTablo(zid, stran, { kazalo = [], pretvori = null } = {}) {
    const prej = table.get(stran.id);
    if (prej && !prej.zapira && prej.stran !== stran) zapriTablo(stran.id);
    if (prej && !prej.zapira) {
      await prej.odpiranje.catch(() => {});
      return { obnovljeni: [], stran: prej.stran };
    }
    if (prej) {
      await prej.zapiranje;
      return odpriTablo(zid, stran, { kazalo, pretvori });
    }
    const p = kljucTable(zid, stran.id);
    const t = { zid, sid: stran.id, p, stran, pot: `${pot}/${zid}/strani/${stran.id}/kosi`, kazalo: new Map(), nalozeni: new Map(), zadrzani: new Map(), vNapravi: new Map(), umazani: new Map(), nalaganje: new Map(), casovnik: 0, veriga: Promise.resolve(), pisanje: Promise.resolve(), jz: JSON.stringify(cistJezicek(stran.jz) || null), meja: PAKET_B, pretvori: pretvori?.razlicica || 0, obPretvorjeno: pretvori?.obPretvorjeno || obPretvorjeno, obZavrnjeno: pretvori?.obZavrnjeno || (() => {}) };
    for (const v of kazalo || []) t.kazalo.set(kljuc(v[0], v[1]), v[2]);
    // pretvorba: kosi osnove (vsebina strežnika v enem zapisu) so naloženi z različico 0 (na strežniku jih še ni)
    for (const [k, niz] of pretvori?.osnova || []) t.nalozeni.set(k, { razlicica: 0, niz });
    table.set(stran.id, t);
    odprteTable.set(p, (odprteTable.get(p) || 0) + 1);
    pozabljene.delete(p); // stran spet odprta (npr. obnovljena iz koša)
    stran.predmeti ||= [];
    t.odpiranje = (async () => {
      await zaprtaVTeku.get(p)?.catch(() => {});
      const obnovljeni = [];
      // tabla v enem zapisu ima kopijo cele strani (shramba.js), kopij kosov pred pretvorbo ni
      for (const v of t.pretvori ? [] : await vrstaVse(`${p}:`)) {
        if (!v.kos || !lastna(t) || t.pozabljena) continue;
        const d = izVsebine(v.vsebina);
        for (const s of d.poteze) stran.poteze.push(s);
        for (const x of d.predmeti) stran.predmeti.push(x);
        if (v.nalozen) t.nalozeni.set(v.kos, { razlicica: v.razlicica, niz: v.osnova ?? null });
        if (cistOb(v.ob)) stran.ob = unija(cistOb(stran.ob), cistOb(v.ob));
        t.vNapravi.set(v.kos, {});
        obnovljeni.push(v.kos);
      }
      if (obnovljeni.length || (lastna(t) && umazani(t).size)) shraniKasneje(zid, stran);
      return { obnovljeni };
    })();
    return t.odpiranje;
  }

  // Strežnikovi kosi (beri) v pomnilnik: trismerno z osnovo (zOsnovo, po 409) ali unija s tem, kar je že na napravi
  // (nalaganje: kosa ni bilo v pomnilniku). Sinhrono: razdeli, zdruzi in zamenjaj brez vmesnega čakanja. shrani: klic
  // zunaj shranjevanja (nalozi), odstranjen dvojnik se shrani z zamikom (med shranjevanjem ga pobere naslednji krog).
  function vstavi(t, kosi, zOsnovo, shrani = false) {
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
    // dvojniki predmetov (isti predmet, ki sta ga dve napravi premaknili v različna kosa): ostane eden (kosi.js dvojniki),
    // kos, ki je kopijo izgubil, je umazan in se shrani (izbris na strežniku); lokalni predmeti obdržijo istovetnost
    const ven = dvojniki(t.stran.predmeti, (k) => t.nalozeni.get(k));
    if (!ven.size) return [...kosi.keys()];
    const izgubili = [...ven].map((p) => kljuc(...kljucKosa(p.x, p.y)));
    const ostanejo = t.stran.predmeti.filter((p) => !ven.has(p));
    t.stran.predmeti.length = 0;
    t.stran.predmeti.push(...ostanejo);
    if (shrani) shraniKasneje(t.zid, t.stran);
    return [...new Set([...kosi.keys(), ...izgubili])];
  }

  // Naloži kose (vidni del, PR 5): kos, ki je že naložen, ostane. Poteze kosa pridejo v stran.poteze (unija s potezami,
  // ki jih je naprava v ta kos že narisala). Vrne ključe na novo naloženih kosov.
  async function nalozi(sid, kljuci) {
    const t = tabla(sid);
    const nove = [...new Set(kljuci)].filter((k) => !t.nalozeni.has(k) && !t.nalaganje.has(k));
    const cakam = kljuci.map((k) => t.nalaganje.get(k)).filter(Boolean);
    if (nove.length) {
      const p = beri(t.pot, nove).then((kosi) => (lastna(t) ? vstavi(t, kosi, false, true) : []));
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

  // Odloži naložene kose iz pomnilnika (PR 5: kosi daleč od vidnega dela). Kos gre iz strani skupaj s svojo osnovo,
  // zato se nikoli ne spremeni v izbris; ob naslednjem nalozi se prebere znova. Ne odloži: umazanega kosa (ali kosa s
  // kopijo na napravi), kosa med nalaganjem, kosa s predmetom brez zapisa in nobenega kosa, dokler se tabla shranjuje
  // ali zapira. Vrne ključe odloženih kosov.
  function odlozi(sid, kljuci) {
    const t = tabla(sid);
    if (t.tece || t.zapira || t.pretvori) return [];
    const u = umazani(t);
    const kosi = razdeli(t.stran.poteze, t.stran.predmeti || []);
    const odlozeni = [...new Set(kljuci)].filter((k) => t.nalozeni.has(k) && !u.has(k) && !t.vNapravi.has(k) && !t.nalaganje.has(k) && (kosi.get(k)?.predmeti || []).every((x) => zapisPredmeta(x)));
    const ven = new Set();
    for (const k of odlozeni) for (const x of [...(kosi.get(k)?.poteze || []), ...(kosi.get(k)?.predmeti || [])]) ven.add(x);
    const pocisti = (seznam) => {
      let j = 0;
      for (const x of seznam) if (!ven.has(x)) seznam[j++] = x;
      seznam.length = j;
    };
    if (ven.size) (pocisti(t.stran.poteze), pocisti(t.stran.predmeti));
    for (const k of odlozeni) (t.nalozeni.delete(k), t.zadrzani.delete(k));
    return odlozeni;
  }

  // Kopija na napravi: vsak umazan kos en vnos (le, ko se je spremenil), čisti kosi se pozabijo. Pozabljena tabla nič.
  async function naNapravo(t) {
    if (t.pozabljena || t.pretvori) return;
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
    const p = Promise.all(dela);
    t.pisanje = Promise.all([t.pisanje, p]).then(() => {}, () => {});
    await p;
  }

  // Kosi za zapis: le naloženi (ali novi, ki jih v kazalu ni); kos iz kazala, ki ni naložen, se najprej naloži.
  // Če je kakšen umazan kos zadržan, kosi z izgubo črnila počakajo (ostanejo umazani).
  // Vrne { seznam, glava } ali { koda } (cela tabla ne gre: vsebina čez ±OB_MAX).
  async function pripravi(t) {
    const { stran } = t;
    const p = pokrijVsebino(obseg(stran), stran.poteze, stran.predmeti || []);
    if (p.cez) return { koda: "zvezek_stran_velika" };
    if (!stran.ob || p.ob.some((v, i) => v !== stran.ob[i])) stran.ob = p.ob.slice();
    const nenalozeni = (u) => [...u.keys()].filter((k) => t.kazalo.has(k) && !t.nalozeni.has(k));
    const prej = nenalozeni(umazani(t));
    if (prej.length) {
      const kosi = await beri(t.pot, prej);
      if (t.pozabljena) return { seznam: [], glava: {} };
      obZdruzeno(t.zid, stran, vstavi(t, kosi, false));
    }
    const u = umazani(t);
    const seznam = [];
    let zadrzan = false;
    // zadržan prevelik premik: ko se kateri od njegovih kosov spremeni (razveljavitev, nova poteza), se vsi sprostijo in
    // skupina se izračuna znova (sicer bi šel del premika brez para)
    const premik = [...t.zadrzani].filter(([, h]) => h.code === "zvezek_premik_velik");
    if (premik.some(([k, h]) => (u.get(k)?.niz ?? null) !== h.niz)) for (const [k] of premik) t.zadrzani.delete(k);
    for (const [k, z] of u) {
      if (t.kazalo.has(k) && !t.nalozeni.has(k)) {
        zadrzan = true; // naložil se bo v naslednjem krogu (sprememba med branjem)
        continue;
      }
      const h = t.zadrzani.get(k);
      if (h && (h.code === "zvezek_kos_neberljiv" || h.niz === (z ? z.niz : null))) {
        zadrzan = true;
        continue;
      }
      t.zadrzani.delete(k);
      if (z && (z.vsebina.poteze.length > MAX_POTEZ || bajti(z.niz) > STRAN_B)) {
        t.zadrzani.set(k, { code: "zvezek_kos_velik", niz: z.niz });
        obPolno(t.zid, stran, k);
        zadrzan = true;
        continue;
      }
      const [kx, ky] = izKljuca(k);
      seznam.push({ k, kx, ky, razlicica: t.nalozeni.get(k)?.razlicica ?? 0, z, izgubi: izgubi(t.nalozeni.get(k)?.niz ?? null, z?.vsebina) });
    }
    const glava = { ob: cistOb(stran.ob) };
    const jz = cistJezicek(stran.jz) || null;
    if (JSON.stringify(jz) !== t.jz) glava.jz = jz;
    poveziPremike(seznam, (x) => t.nalozeni.get(x.k)?.niz ?? null);
    const velike = prevelikeSkupine(seznam);
    if (velike.size) {
      drziPremik(t, seznam.filter((x) => velike.has(x.skupina)));
      zadrzan = true;
    }
    const gredo = seznam.filter((x) => !velike.has(x.skupina));
    return { seznam: zadrzan ? brezIzgube(gredo) : gredo, glava };
  }

  function uspeh(t, paket, r, glava) {
    if (Number.isInteger(r?.razlicica)) t.stran.razlicica = r.razlicica;
    const poslani = new Map(paket.map((x) => [x.k, x]));
    const pretvorba = !!t.pretvori;
    t.pretvori = 0;
    for (const x of r?.kosi || []) {
      const k = kljuc(x.kx, x.ky), p = poslani.get(k);
      // pretvorba: odgovor ima vse kose table; neposlani so kosi osnove (vsebina enaka osnovi), z novo različico
      if (!p && pretvorba) {
        t.nalozeni.set(k, { razlicica: x.razlicica, niz: t.nalozeni.get(k)?.niz ?? null });
        if (x.razlicica) t.kazalo.set(k, x.razlicica);
        continue;
      }
      if (!p) continue;
      t.nalozeni.set(k, { razlicica: x.razlicica, niz: p.z ? p.z.niz : null });
      if (x.razlicica) t.kazalo.set(k, x.razlicica);
      else t.kazalo.delete(k);
    }
    if ("jz" in glava) t.jz = JSON.stringify(glava.jz);
  }

  // Prevelik premik (prevelikeSkupine ali 413 za eno skupino): kosi skupine počakajo, dokler se kateri ne spremeni; stanje
  // »napaka« s kodo zvezek_premik_velik (umazanoZadrzano), obvestilo enkrat na stran. Kopije na napravi ostanejo (naNapravo).
  function drziPremik(t, kosi) {
    for (const x of kosi) t.zadrzani.set(x.k, { code: "zvezek_premik_velik", niz: x.z ? x.z.niz : null });
    obPolno(t.zid, t.stran, null, t.sid, "zvezek_premik_velik");
    return true;
  }

  // Zavrnitev enega paketa: true = nov krog (409 združi, 423 in 413 kos zadrži), false = napaka velja.
  async function obZavrnitvi(t, e, paket) {
    const kosi = (Array.isArray(e.body?.kosi) ? e.body.kosi : []).map((x) => kljuc(x.kx, x.ky));
    const velik = (k, niz) => {
      t.zadrzani.set(k, { code: "zvezek_kos_velik", niz });
      obPolno(t.zid, t.stran, k);
      return true;
    };
    // spor ob pretvorbi (tabla se je medtem spremenila drugje) ali brez združevanja: tvoja različica gre na novo stran
    // (obSporu, kot spor cele strani); tabla do takrat ne pošilja (t.spor)
    if (e.status === 409 && e.code === "zvezek_razlicica" && obSporu && (t.pretvori || !zdruziSpor)) {
      t.spor = true;
      setTimeout(() => lastna(t) && obSporu(t.zid, t.stran));
      return false;
    }
    if (e.status === 409 && e.code === "zvezek_razlicica" && kosi.length) {
      obZdruzeno(t.zid, t.stran, vstavi(t, await beri(t.pot, kosi), true), { spor: true });
      return true;
    }
    if (e.status === 423 && e.code === "zvezek_kos_neberljiv" && kosi.length) {
      for (const k of kosi) t.zadrzani.set(k, { code: e.code });
      return true;
    }
    if (e.status === 413 && e.code === "zvezek_kos_velik" && Number.isInteger(e.body.kx)) {
      const k = kljuc(e.body.kx, e.body.ky);
      return velik(k, paket.find((x) => x.k === k)?.z?.niz ?? null);
    }
    // telo čez mejo strežnika (413 brez code): manjši paketi; ena nedeljiva skupina je prevelik premik; en sam kos čez
    // mejo je prevelik kos
    if (e.status === 413 && !e.code && enaSkupina(paket)) return drziPremik(t, paket);
    if (e.status === 413 && !e.code && paket.length > 1) {
      t.meja = Math.floor(t.meja / 2);
      return true;
    }
    if (e.status === 413 && !e.code && paket.length === 1) return velik(paket[0].k, paket[0].z?.niz ?? null);
    return false;
  }

  // Zapis table: vrne kodo, če je tabla zavrnjena v celoti (cez), sicer null; napaka (povezava, 4xx) se vrže. Po KROGI
  // krogih se vrže zadnji vzrok (409, 423 ali 413). Pozabljena tabla se ne pošilja več.
  async function posljiTablo(t, odhod) {
    let zadnja = null;
    for (let krog = 0; krog < KROGI; krog++) {
      if (t.pozabljena) return null;
      const pr = await pripravi(t);
      if (pr.koda) return pr.koda;
      if (!pr.seznam.length && !("jz" in pr.glava)) return ((t.meja = PAKET_B), null);
      let znova = false;
      for (const paket of pr.seznam.length ? vPakete(pr.seznam, t.meja) : [[]]) {
        if (t.pozabljena) return null;
        if (t.spor) throw new NapakaZvezka(409, { code: "zvezek_razlicica" });
        // prvi paket table v enem zapisu jo pretvori (strežnik prej shrani različico); kosi v njem so celi
        const pretvori = t.pretvori;
        // različica kosa ob pošiljanju paketa (ne ob pripravi): po pretvorbi v prvem paketu imajo kosi osnove v
        // naslednjih paketih že različico pretvorbe (sicer lažen spor)
        for (const x of paket) x.razlicica = t.nalozeni.get(x.k)?.razlicica ?? 0;
        try {
          uspeh(t, paket, await zahteva(t.pot, { method: "PUT", body: { pf: PF_KOSI, glava: pr.glava, kosi: teloKosov(paket), ...(pretvori ? { pretvori } : {}) }, odhod }), pr.glava);
          if (pretvori) {
            await naNapravo(t); // kopije kosov, ki še niso shranjeni, preden se pozabi kopija cele strani
            await t.obPretvorjeno(t.zid, t.stran);
          }
        } catch (e) {
          if (t.pozabljena) return null;
          if (!(e instanceof NapakaZvezka) || !(await obZavrnitvi(t, e, paket))) throw e;
          zadnja = e;
          znova = true;
          break;
        }
      }
      if (!znova) return ((t.meja = PAKET_B), null);
    }
    throw zadnja;
  }

  async function izvedi(t, odhod) {
    if (t.pozabljena) return;
    vTeku++;
    t.tece = true;
    try {
      await naNapravo(t); // najprej na napravo: ob zaprtju zavihka ali izpadu povezave kos ne izgine
      stanje();
      const koda = await posljiTablo(t, odhod);
      if (lastna(t)) {
        caka.delete(t.sid);
        if (koda) (zavrnjene.set(t.sid, koda), obPolno(t.zid, t.stran, null));
        else zavrnjene.delete(t.sid);
        if (koda && t.pretvori) t.obZavrnjeno(t.zid, t.stran);
      }
    } catch (e) {
      // pozabljena ali na novo odprta tabla: izid tega zapisa ne velja več
      if (lastna(t)) {
        if (zaPonovno(e)) caka.add(t.sid);
        else (caka.delete(t.sid), zavrnjene.set(t.sid, kodaNapake(e)));
        // zavrnjena pretvorba (npr. 413 zvezek_poln; spor ima svojo pot, obSporu): tabla ostane v enem zapisu
        if (!zaPonovno(e) && t.pretvori && !t.spor) t.obZavrnjeno(t.zid, t.stran);
      }
    } finally {
      t.tece = false;
      await naNapravo(t).catch(() => {});
      vTeku--;
      stanje();
    }
  }
  function zacni(t, odhod) {
    clearTimeout(t.casovnik);
    t.casovnik = 0;
    const p = t.veriga.then(() => izvedi(t, odhod));
    t.veriga = p.catch(() => {});
    return p;
  }
  // Zaprta ali pozabljena tabla: nič.
  function shraniZdaj(zid, stran, { odhod = false } = {}) {
    const t = table.get(stran.id);
    return t && !t.pozabljena ? zacni(t, odhod) : Promise.resolve();
  }
  // Tabla, ki se zapira (zapriTablo), ali zaprta tabla: nič (zapriTablo zadnje stanje zapiše na napravo).
  function shraniKasneje(zid, stran) {
    const t = table.get(stran.id);
    if (!t || t.zapira) return;
    zavrnjene.delete(t.sid); // nova vsebina: nov poskus
    clearTimeout(t.casovnik);
    t.casovnik = setTimeout(() => {
      t.casovnik = 0;
      if (lastna(t) && !t.zapira) zacni(t, false);
    }, ZAMIK);
    naNapravo(t); // na napravo takoj (brez čakanja na zamik)
    stanje();
  }
  // zapri tablo (nova stran ali zvezek): najprej shrani; kopije, ki ostanejo, gredo kot kopije zaprte table. Med
  // zapiranjem shraniKasneje ne naredi nič; zadnje stanje gre na napravo.
  function zapriTablo(sid) {
    const t = table.get(sid);
    if (!t) return Promise.resolve();
    if (t.zapira) return t.zapiranje;
    t.zapira = true;
    t.zapiranje = (async () => {
      await t.odpiranje.catch(() => {});
      if (t.casovnik) zacni(t, false);
      await pocakaj(t);
      clearTimeout(t.casovnik);
      t.casovnik = 0;
      await naNapravo(t).catch(() => {});
      odstrani(t);
      if (t.vNapravi.size) zaprte = true;
      caka.delete(sid);
      zavrnjene.delete(sid);
      stanje();
    })();
    return t.zapiranje;
  }
  // počaka vse zapise table, tudi tiste, ki se začnejo med čakanjem
  async function pocakaj(t) {
    for (let v = null; v !== t.veriga; ) await (v = t.veriga);
  }
  async function izprazni({ odhod = false } = {}) {
    await Promise.all([...table.values()].filter((t) => t.casovnik).map((t) => zacni(t, odhod)));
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
      for (const t of [...table.values()]) if (caka.has(t.sid) && !t.casovnik && !t.zapira) await zacni(t, false);
      if (zaprte) {
        const odprte = new Set([...table.values()].map((t) => t.p));
        const vnosi = (await vrstaVse(`${studentId}:`)).filter((v) => v.kos && !odprte.has(String(v.kljuc).split(":").slice(0, 3).join(":")));
        zaprte = vnosi.length > 0 && (await posljiKose(vnosi, { obPolno })).mreza.size > 0;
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
      if (t && !t.casovnik && !t.zapira) (zavrnjene.delete(sid), zacni(t, true));
    }
    await izprazni({ odhod: true });
  }
  const odjavi = prijaviOdprto({
    predOdjavo,
    // tabla med pretvorbo: tudi kopija cele strani (shramba.js) je njena (ne gre kot zapis cele strani)
    kljuci: () => [...table.values()].flatMap((t) => [...(t.pretvori ? [t.p] : []), ...[...t.vNapravi.keys()].map((k) => kljucNaNapravi(t, k))]),
    mreza: (k) => [...table.values()].some((t) => caka.has(t.sid) && (String(k).startsWith(`${t.p}:`) || (t.pretvori && k === t.p))),
  });

  return {
    odpriTablo,
    nalozi,
    odlozi,
    shraniKasneje,
    shraniZdaj,
    izprazni,
    posljiObOdhodu: predOdjavo,
    // kos je naložen (različica in osnova znani)
    nalozen: (sid, k) => !!table.get(sid)?.nalozeni.has(k),
    // naložen kos, ki ga strežnik ni mogel prebrati (prazen, PUT ga ne prepiše)
    neberljiv: (sid, k) => table.get(sid)?.zadrzani.get(k)?.code === "zvezek_kos_neberljiv",
    // tabla je na strežniku taka, kot je na napravi
    shranjena: (sid) => {
      const t = table.get(sid);
      return !t || (!t.casovnik && !vTeku && !caka.has(sid) && !zavrnjene.has(sid) && !umazani(t).size);
    },
    // kopije kosov table na napravi (vnosi vrste)
    naNapravi: async (zid, sid) => (await vrstaVse(`${kljucTable(zid, sid)}:`)).filter((v) => v.kos),
    // stran izbrisana (koš): tabla se pozabi takoj (tekoči zapis se ustavi, njegov izid ne velja), kopije njenih kosov
    // se izbrišejo, ko se končajo tekoči zapisi (tudi pošiljanje kopij zaprte table)
    async pozabiTablo(zid, sid) {
      const p = kljucTable(zid, sid);
      pozabljene.add(p);
      const t = table.get(sid);
      if (t) {
        t.pozabljena = true;
        clearTimeout(t.casovnik);
        t.casovnik = 0;
        odstrani(t);
      }
      caka.delete(sid);
      zavrnjene.delete(sid);
      stanje();
      if (t) {
        await pocakaj(t);
        await t.odpiranje.catch(() => {});
        await t.pisanje;
      }
      await zaprtaVTeku.get(p)?.catch(() => {});
      for (const v of await vrstaVse(`${p}:`)) if (v.kos && pozabljene.has(p)) await vrstaBrisi(v.kljuc);
      stanje();
    },
    zapriTablo,
    // spor (obSporu) ni rešen (nova stran ni nastala): tabla spet pošilja, ob naslednjem zapisu znova 409 in obSporu
    koncajSpor(sid) {
      const t = table.get(sid);
      if (t) t.spor = false;
    },
    // »Poskusi znova«: zavrnjene in čakajoče table takoj znova; zadržani kosi (razen neberljivih) gredo znova
    poskusiZnova() {
      for (const t of table.values()) {
        if (t.zapira) continue;
        let sprosceni = false;
        for (const [k, h] of [...t.zadrzani]) if (h.code !== "zvezek_kos_neberljiv") (t.zadrzani.delete(k), (sprosceni = true));
        // sproščen zadržan kos (prevelik kos ali premik) gre takoj znova: sicer bi stanje kazalo »shranjeno« brez zapisa
        if ((sprosceni || zavrnjene.has(t.sid) || caka.has(t.sid)) && !t.casovnik) (zavrnjene.delete(t.sid), zacni(t, false));
      }
      zaprte = true;
      poskusi();
    },
    // zapri shrambo (zaprt zavihek, odjava): brez zamikov; table se odjavijo, ko se končajo tekoči zapisi
    zapri() {
      removeEventListener("online", obPovezavi);
      clearInterval(ponovno);
      for (const t of table.values()) {
        clearTimeout(t.casovnik);
        t.casovnik = 0;
        t.veriga.then(() => odjaviTablo(t));
      }
      odjavi();
    },
  };
}
