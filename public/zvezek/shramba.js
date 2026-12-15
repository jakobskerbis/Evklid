// Zvezek: shramba (strežnik server/zvezek.js, samodejno shranjevanje z zamikom, vrsta brez povezave v IndexedDB).
// Neshranjena stran čaka v IndexedDB »evklid-zvezek« (ključ profil:zvezek:stran), dokler je strežnik ne sprejme;
// public/offline.js clearPrivate bazo izbriše ob odjavi; pred tem jo odjava pošlje na strežnik (posljiPredOdjavo).
// Brez IndexedDB (zasebno okno) ostane vrsta v pomnilniku.
import { cistJezicek } from "./kazalo.js";
import { vZapis, MAX_POTEZ, STRAN_B } from "./poteza.js";
import { predmetIzZapisa } from "./evklid.js";

const ZAMIK = 1200; // ms po zadnji spremembi
const BAZA = "evklid-zvezek";
const TRGOVINA = "vrsta";

// --- IndexedDB (majhen ovoj s Promise) ---
let bazaP = null;
const spomin = new Map();
function baza() {
  if (bazaP) return bazaP;
  bazaP = new Promise((ok) => {
    try {
      const r = indexedDB.open(BAZA, 1);
      r.onupgradeneeded = () => r.result.createObjectStore(TRGOVINA);
      r.onsuccess = () => {
        // Druga koda izbriše bazo (clearPrivate ob odjavi): povezavo zapremo, sicer bi brisanje čakalo.
        r.result.onversionchange = () => {
          r.result.close();
          bazaP = null;
        };
        ok(r.result);
      };
      r.onerror = () => ok(null);
      r.onblocked = () => ok(null);
    } catch {
      ok(null);
    }
  });
  return bazaP;
}
async function idb(nacin, fn) {
  const db = await baza();
  if (!db) return fn(null);
  return new Promise((ok) => {
    try {
      const tr = db.transaction(TRGOVINA, nacin);
      fn(tr.objectStore(TRGOVINA));
      tr.oncomplete = () => ok(true);
      tr.onerror = tr.onabort = () => ok(false);
    } catch {
      ok(false);
    }
  });
}
const vrstaZapisi = (kljuc, v) => idb("readwrite", (s) => (s ? s.put(v, kljuc) : (spomin.set(kljuc, v), true)));
const vrstaBrisi = (kljuc) => idb("readwrite", (s) => (s ? s.delete(kljuc) : (spomin.delete(kljuc), true)));
// Identiteta posamezne kopije, ne strani ali strežniške različice (različna zavihka imata lahko isto različico).
const novIdZapisa = () => Array.from(crypto.getRandomValues(new Uint32Array(4)), (n) => n.toString(16).padStart(8, "0")).join("");
function enakZapis(a, b) {
  if (!a || !b || a.razlicica !== b.razlicica) return false;
  if (a.idZapisa || b.idZapisa) return a.idZapisa === b.idZapisa;
  // Stare kopije brez ID: sprejmemo samo enako vsebino iste strani in različice.
  return a.zid === b.zid && a.sid === b.sid && JSON.stringify(a.vsebina) === JSON.stringify(b.vsebina);
}
// Preverjanje in sprememba MORATA biti v isti readwrite transakciji. Brez vmesnega await.
async function vrstaSpremeni(kljuc, pricakovan, novi = null, dovoliManjkajoc = false) {
  const ustreza = (v) => enakZapis(v, pricakovan) || (dovoliManjkajoc && novi !== null && v === undefined);
  const db = await baza();
  if (!db) {
    if (!ustreza(spomin.get(kljuc))) return false;
    if (novi) spomin.set(kljuc, novi);
    else spomin.delete(kljuc);
    return true;
  }
  return new Promise((ok) => {
    try {
      const tr = db.transaction(TRGOVINA, "readwrite");
      const s = tr.objectStore(TRGOVINA);
      let spremenjen = false;
      tr.oncomplete = () => ok(spremenjen);
      tr.onerror = tr.onabort = () => ok(false);
      const r = s.get(kljuc);
      r.onsuccess = () => {
        if (!ustreza(r.result)) return;
        try {
          if (novi) s.put(novi, kljuc);
          else s.delete(kljuc);
          spremenjen = true;
        } catch {
          tr.abort();
        }
      };
    } catch {
      ok(false);
    }
  });
}
async function vrstaVse(predpona) {
  const db = await baza();
  if (!db) return [...spomin].filter(([k]) => k.startsWith(predpona)).map(([kljuc, v]) => ({ kljuc, ...v }));
  return new Promise((ok) => {
    const out = [];
    try {
      const tr = db.transaction(TRGOVINA, "readonly");
      const r = tr.objectStore(TRGOVINA).openCursor();
      r.onsuccess = () => {
        const c = r.result;
        if (!c) return;
        if (String(c.key).startsWith(predpona)) out.push({ kljuc: c.key, ...c.value });
        c.continue();
      };
      tr.oncomplete = () => ok(out);
      tr.onerror = () => ok(out);
    } catch {
      ok(out);
    }
  });
}

// Pred odjavo (public/account.js, AUDIT-179): odprte shrambe pošljejo svoje strani po svoji vrsti (zamik, čakajoče,
// zavrnjene; spor različic shrani vsebino kot novo stran kot doslej), nato gre na strežnik vsaka druga stran, ki je še
// na napravi (vseh profilov, ključ »profil:zvezek:stran«). Vrne { ostale: strani, ki jih strežnik ni sprejel (odjava
// bi jih z napravo izbrisala), mreza: vse neuspele zaradi povezave }. Največ »rok« ms, polovica za odprte strani.
const odprte = new Set(); // { predOdjavo, kljuci, mreza(kljuc) } vsake odprte shrambe
export async function posljiPredOdjavo(rok = 8000) {
  const konec = Date.now() + rok;
  const ostane = () => Math.max(1, konec - Date.now());
  const pocakaj = (p, ms) => Promise.race([p, new Promise((ok) => setTimeout(ok, ms))]);
  const shrambe = [...odprte];
  await pocakaj(Promise.all(shrambe.map((o) => o.predOdjavo().catch(() => {}))), rok / 2);
  const odprtiKljuci = new Set(shrambe.flatMap((o) => o.kljuci()));
  const mreza = new Set(); // ključi, ki niso šli zaradi povezave
  const poslani = new Map(); // poslane kopije, ne le ključi
  for (const v of (await pocakaj(vrstaVse(""), ostane())) || []) {
    if (odprtiKljuci.has(v.kljuc) || Date.now() >= konec) continue;
    const [profil, zid, sid] = String(v.kljuc).split(":");
    poslani.set(v.kljuc, v);
    try {
      const signal = typeof AbortSignal !== "undefined" && AbortSignal.timeout ? AbortSignal.timeout(ostane()) : undefined;
      const res = await fetch(`/api/students/${profil}/zvezek/${zid}/strani/${sid}`, { method: "PUT", credentials: "same-origin", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ vsebina: v.vsebina, razlicica: v.razlicica }), signal });
      if (res.ok) await vrstaSpremeni(v.kljuc, v);
      else if (res.status === 503 && res.headers?.get?.("X-Offline")) mreza.add(v.kljuc);
    } catch {
      mreza.add(v.kljuc);
    }
  }
  const ostale = (await pocakaj(vrstaVse(""), 2000)) || [];
  const zaradiMreze = (v) => enakZapis(poslani.get(v.kljuc), v) ? mreza.has(v.kljuc) : !poslani.has(v.kljuc) && shrambe.some((o) => o.mreza(v.kljuc));
  return { ostale: ostale.length, mreza: ostale.length > 0 && ostale.every(zaradiMreze) };
}
globalThis.evklidZvezekPredOdjavo = posljiPredOdjavo;

// Napaka API z oznako (code) iz strežnika; mreza = ni povezave.
class NapakaZvezka extends Error {
  constructor(status, body, mreza = false) {
    super(body?.error || `HTTP ${status}`);
    this.status = status;
    this.body = body || {};
    this.code = body?.code || null;
    this.mreza = mreza;
  }
}

export function ustvariShrambo(studentId, { obStanju = () => {}, obSporu = async () => false, obNapaki = () => {}, obPolno = () => {} } = {}) {
  const pot = `/api/students/${studentId}/zvezek`;
  async function klic(url, { method = "GET", body } = {}) {
    let res;
    try {
      res = await fetch(pot + url, { method, credentials: "same-origin", headers: body ? { "Content-Type": "application/json" } : {}, body: body ? JSON.stringify(body) : undefined });
    } catch {
      throw new NapakaZvezka(0, null, true);
    }
    const data = await res.json().catch(() => null);
    if (!res.ok) throw new NapakaZvezka(res.status, data, res.status === 503 && !!res.headers.get("X-Offline"));
    return data;
  }

  // --- samodejno shranjevanje ---
  // Stran, ki je strežnik (še) ni sprejel, NIKOLI ne izgine z naprave: kopija v IndexedDB se izbriše šele po uspešnem
  // zapisu (ali ko jo spor različic shrani kot novo stran).
  //   caka:      brez povezave, 5xx → nov poskus ob »online« in vsakih 15 s;
  //   zavrnjene: strežnik je zavrnil vsebino (400, 413), profil je odprt drugje (409 taken), seja ali zaklep (401, 403,
  //              423), spor, ki ga ni bilo mogoče rešiti → stanje »Ni shranjeno«; nov poskus ob naslednji spremembi
  //              strani ali ob naslednjem odprtju zvezka (naNapravi).
  const cakajo = new Map(); // id strani → { stran, zid, casovnik }
  const zive = new Map(); // id strani → { stran, zid }: odprte strani (ponovni poskus vzame njihovo vsebino in različico)
  const caka = new Map(); // id strani → zid
  const zavrnjene = new Map(); // id strani → koda
  let vTeku = 0;
  const stanje = () => obStanju(zavrnjene.size ? "error" : caka.size ? "offline" : cakajo.size || vTeku ? "saving" : "saved", [...zavrnjene.values()][0] || null);
  const kljuc = (zid, sid) => `${studentId}:${zid}:${sid}`;
  const zapis = (stran) => ({ v: 1, poteze: stran.poteze.map(vZapis), predmeti: (stran.predmeti || []).map(predmetIzZapisa).filter(Boolean), ...(cistJezicek(stran.jz) ? { jz: cistJezicek(stran.jz) } : {}), pr: 1, pj: 1, pf: 1, pt: 1 });
  const zaPonovno = (e) => e.mreza || !e.status || e.status >= 500;

  // Zadnja kopija tega objekta strani. Zamik, odjava in retry je ne zapišejo znova čez kopijo drugega zavihka.
  const lokalni = new WeakMap();
  const zadnjiZapisan = new WeakMap(); // samo potrjen commit ali prebrani osnutek; ne neuspešen poskus
  function pripravi(zid, stran, obnovljeni = null) {
    const vsebina = zapis(stran);
    const ser = JSON.stringify(vsebina);
    const k = kljuc(zid, stran.id);
    const prejsnji = lokalni.get(stran);
    if (!obnovljeni && prejsnji?.ser === ser) {
      // Napaka IDB ni uspeh: isti posnetek poskusi na napravo znova, ne da bi prepisal drug zavihek.
      prejsnji.zapisano = prejsnji.zapisano.then(async (uspel) => {
        if (uspel || lokalni.get(stran) !== prejsnji) return uspel;
        const v = prejsnji.v;
        const shranjen = await vrstaSpremeni(k, zadnjiZapisan.get(stran), v, true);
        if (shranjen) zadnjiZapisan.set(stran, v);
        return shranjen;
      });
      return;
    }
    const v = obnovljeni || { vsebina: JSON.parse(ser), razlicica: stran.razlicica, zid, sid: stran.id, idZapisa: novIdZapisa() };
    const n = { v, ser, zapisano: null };
    lokalni.set(stran, n);
    if (obnovljeni) zadnjiZapisan.set(stran, v);
    n.zapisano = (obnovljeni ? Promise.resolve(true) : vrstaZapisi(k, v)).then((uspel) => {
      if (uspel) zadnjiZapisan.set(stran, v);
      return uspel;
    });
  }

  // Zapisi iste strani gredo po vrsti: naslednji počaka na odgovor prejšnjega (nova različica), sicer bi strežnik
  // drugega zavrnil kot spor.
  const veriga = new Map();
  // Stran, ki se briše (čaka na strežnik): nov zapis počaka (sicer bi šel za brisanjem in dobil 404); če brisanje
  // ne uspe (brez povezave), se shrani kot običajno. id strani → { zid, stran } ali null
  const brisem = new Map();
  function shraniZdaj(zid, stran) {
    if (brisem.has(stran.id)) return (brisem.set(stran.id, { zid, stran }), Promise.resolve());
    zive.set(stran.id, { stran, zid });
    const c = cakajo.get(stran.id);
    if (c) clearTimeout(c.casovnik);
    cakajo.delete(stran.id);
    pripravi(zid, stran);
    vTeku++;
    const p = (veriga.get(stran.id) || Promise.resolve()).then(() => izvedi(zid, stran));
    veriga.set(stran.id, p);
    p.finally(() => {
      if (veriga.get(stran.id) === p) veriga.delete(stran.id);
    });
    return p;
  }
  async function izvedi(zid, stran) {
    const k = kljuc(zid, stran.id);
    const n = lokalni.get(stran);
    let v;
    try {
      if (!n) return; // prejšnji člen verige je že shranil zadnjo kopijo
      await n.zapisano;
      v = n.v; // poslana kopija je nespremenljiv posnetek
      const { vsebina } = v;
      // Polna stran (meja strežnika): ne pošljemo, ponudimo novo stran; kopija ostane na napravi.
      if (vsebina.poteze.length > MAX_POTEZ || JSON.stringify(vsebina).length > STRAN_B) {
        zavrnjene.set(stran.id, "zvezek_stran_velika");
        caka.delete(stran.id);
        obPolno(zid, stran);
        return;
      }
      stanje();
      const r = await klic(`/${zid}/strani/${stran.id}`, { method: "PUT", body: { vsebina, razlicica: v.razlicica } });
      stran.razlicica = r.razlicica;
      caka.delete(stran.id);
      zavrnjene.delete(stran.id);
      // Medtem nova sprememba: zapis na napravi ostane za naslednje shranjevanje, a z novo različico (sicer bi ga
      // ob naslednjem odprtju, npr. po zaprtem zavihku, šteli za spor in podvojili stran).
      const naslednji = lokalni.get(stran);
      if (naslednji === n) lokalni.delete(stran);
      else if (naslednji?.v.razlicica === v.razlicica) {
        const prejsnji = naslednji.v;
        const novi = { ...prejsnji, razlicica: r.razlicica, idZapisa: novIdZapisa() };
        naslednji.v = novi;
        naslednji.zapisano = naslednji.zapisano.then(() => vrstaSpremeni(k, prejsnji, novi)).then((uspel) => {
          if (uspel) zadnjiZapisan.set(stran, novi);
          return uspel;
        });
        await naslednji.zapisano;
      }
      await vrstaSpremeni(k, v);
    } catch (e) {
      if (zaPonovno(e)) caka.set(stran.id, zid);
      else if (e.status === 409 && e.code === "zvezek_razlicica") {
        // Spor različic: obSporu shrani učenčevo vsebino kot novo stran in šele nato pozabi to kopijo.
        try {
          if (!(await obSporu(zid, stran, v.vsebina))) zavrnjene.set(stran.id, "zvezek_razlicica");
          else {
            await vrstaSpremeni(k, v);
            if (lokalni.get(stran) === n) lokalni.delete(stran);
            caka.delete(stran.id);
            zavrnjene.delete(stran.id);
          }
        } catch (e2) {
          if (zaPonovno(e2)) caka.set(stran.id, zid);
          else zavrnjene.set(stran.id, e2.code || "other");
        }
      } else {
        caka.delete(stran.id);
        zavrnjene.set(stran.id, e.body?.taken ? "taken" : e.code || "other");
        // Razlog pove stanje (gumb v glavi); profil drugje, seja in zaklep imajo še svoje okno (public/account.js).
        if (e.code === "zvezek_stran_velika") obPolno(zid, stran);
      }
    } finally {
      vTeku--;
      stanje();
    }
  }
  function shraniKasneje(zid, stran, obnovljeni = null) {
    if (brisem.has(stran.id)) return void brisem.set(stran.id, { zid, stran });
    zive.set(stran.id, { stran, zid });
    zavrnjene.delete(stran.id); // nova vsebina: nov poskus
    const c = cakajo.get(stran.id);
    if (c) clearTimeout(c.casovnik);
    cakajo.set(stran.id, { stran, zid, casovnik: setTimeout(() => shraniZdaj(zid, stran), ZAMIK) });
    // Na napravo takoj (brez čakanja na zamik): zapis v IndexedDB je poceni.
    pripravi(zid, stran, obnovljeni);
    stanje();
  }
  async function izprazni() {
    await Promise.all([...cakajo.values()].map((c) => shraniZdaj(c.zid, c.stran)));
    await Promise.all([...veriga.values()]);
  }
  // Strani tega zvezka, ki so ostale na napravi (zaprt zavihek, brez povezave): { id strani: { vsebina, razlicica } }.
  async function naNapravi(zid) {
    const out = {};
    for (const v of await vrstaVse(`${studentId}:${zid}:`)) out[v.sid] = v;
    return out;
  }
  // Ponovni poskus, ko se povezava vrne (in vsakih 15 s): samo strani, ki čakajo na povezavo.
  let ponovno = 0;
  let poskusTece = false;
  const poskusi = async () => {
    if (!caka.size || poskusTece) return;
    poskusTece = true;
    try {
      const naprava = new Map((await vrstaVse(`${studentId}:`)).map((v) => [v.sid, v]));
      for (const [sid, zid] of [...caka]) {
        if (cakajo.has(sid)) continue;
        // Odprta stran: zapis z njeno trenutno vsebino in različico (sicer bi naslednji zapis veljal za spor).
        const z = zive.get(sid);
        if (z) {
          await shraniZdaj(z.zid, z.stran);
          continue;
        }
        const v = naprava.get(sid);
        if (!v) {
          caka.delete(sid);
          continue;
        }
        try {
          await klic(`/${zid}/strani/${sid}`, { method: "PUT", body: { vsebina: v.vsebina, razlicica: v.razlicica } });
          await vrstaSpremeni(v.kljuc, v);
          caka.delete(sid);
        } catch (e) {
          // Spor ali zavrnitev: kopija ostane na napravi, reši se ob naslednjem odprtju zvezka (naNapravi).
          if (!zaPonovno(e)) caka.delete(sid);
        }
      }
    } finally {
      poskusTece = false;
      stanje();
    }
  };
  addEventListener("online", poskusi);
  ponovno = setInterval(poskusi, 15000);
  // Pred odjavo: zamik takoj, čakajoče in zavrnjene odprte strani znova (po vrsti, z njihovo različico).
  const zaOdjavo = {
    async predOdjavo() {
      for (const sid of [...caka.keys(), ...zavrnjene.keys()]) {
        const z = zive.get(sid);
        if (z && !cakajo.has(sid)) shraniZdaj(z.zid, z.stran);
      }
      await izprazni();
    },
    kljuci: () => [...zive.values()].map((z) => kljuc(z.zid, z.stran.id)),
    // caka: brez povezave ali 5xx (nov poskus); odjava pokaže »Ni povezave«, ne vprašanja o izbrisu.
    mreza: (k) => [...caka].some(([sid, zid]) => kljuc(zid, sid) === k),
  };
  odprte.add(zaOdjavo);

  return {
    seznam: () => klic(""),
    ustvari: (naslov, predloga, rezultat, format) => klic("", { method: "POST", body: { naslov, predloga, ...(rezultat ? { rezultat } : {}), ...(format ? { format } : {}) } }),
    preimenuj: (zid, naslov, rezultat) => klic(`/${zid}`, { method: "PATCH", body: { naslov, ...(rezultat ? { rezultat } : {}) } }),
    izbrisi: (zid) => klic(`/${zid}`, { method: "DELETE" }),
    odpri: (zid) => klic(`/${zid}`),
    // koš (funkcija 4)
    kos: () => klic("/kos"),
    obnoviZvezek: (zid) => klic(`/kos/zvezki/${zid}/obnovi`, { method: "POST" }),
    obnoviStran: (sid) => klic(`/kos/strani/${sid}/obnovi`, { method: "POST" }),
    zaVednoZvezek: (zid) => klic(`/kos/zvezki/${zid}`, { method: "DELETE" }),
    zaVednoStran: (sid) => klic(`/kos/strani/${sid}`, { method: "DELETE" }),
    izprazniKos: () => klic("/kos", { method: "DELETE" }),
    // elementi (funkcija 28): shranjeni narisi učenca
    elementi: () => klic("/elementi"),
    shraniElement: (ime, vsebina) => klic("/elementi", { method: "POST", body: { ime, vsebina } }),
    izbrisiElement: (eid) => klic(`/elementi/${eid}`, { method: "DELETE" }),
    // format (funkcija 30): velikost in lega strani; brez: kot stran za, sicer kot zvezek (strežnik)
    novaStran: (zid, { za = null, predloga, format } = {}) => klic(`/${zid}/strani`, { method: "POST", body: { ...(za ? { za } : {}), ...(predloga ? { predloga } : {}), ...(format ? { format } : {}) } }),
    // funkcija 9: prerazporedi; podvoji ali kopiraj (najprej se shrani čakajoči zapis, da kopija dobi zadnjo različico)
    premakniStran: (zid, sid, na) => klic(`/${zid}/strani/${sid}/premakni`, { method: "POST", body: { na } }),
    kopirajStran: async (zid, sid, v = null) => {
      const c = cakajo.get(sid) || (caka.has(sid) || zavrnjene.has(sid) ? zive.get(sid) : null);
      if (c) await shraniZdaj(c.zid, c.stran);
      await veriga.get(sid)?.catch(() => {});
      // zadnja različica ni na strežniku (ni povezave, polno, prevelika): kopija bi bila starejša, zato je ni
      if (cakajo.has(sid) || caka.has(sid) || zavrnjene.has(sid)) throw new NapakaZvezka(0, { code: zavrnjene.get(sid) || null }, !zavrnjene.has(sid));
      return klic(`/${zid}/strani/${sid}/kopiraj`, { method: "POST", body: v == null ? {} : { v } });
    },
    // zgodovina različic strani (funkcija 35): seznam in vsebina ene; vrnitev najprej shrani čakajoči zapis (trenutna
    // vsebina postane različica na strežniku), brez shranjene zadnje različice ne vrne (napaka kot pri kopiji)
    razlicice: (zid, sid) => klic(`/${zid}/strani/${sid}/razlicice`),
    razlicica: (zid, sid, rid) => klic(`/${zid}/strani/${sid}/razlicice/${rid}`),
    obnoviRazlicico: async (zid, stran, rid) => {
      const sid = stran.id;
      const c = cakajo.get(sid) || (caka.has(sid) || zavrnjene.has(sid) ? zive.get(sid) : null);
      if (c) await shraniZdaj(c.zid, c.stran);
      await veriga.get(sid)?.catch(() => {});
      if (cakajo.has(sid) || caka.has(sid) || zavrnjene.has(sid)) throw new NapakaZvezka(0, { code: zavrnjene.get(sid) || null }, !zavrnjene.has(sid));
      const r = await klic(`/${zid}/strani/${sid}/razlicice/${rid}/obnovi`, { method: "POST", body: { razlicica: stran.razlicica } });
      // Stran na napravi zamenja vrnjena: zapis, ki bi čakal na staro stran (zvezek je med vrnitvijo zaklenjen, a za
      // vsak primer), se zavrže, sicer bi dobil spor in staro stran ponudil kot novo.
      const c2 = cakajo.get(sid);
      if (c2) clearTimeout(c2.casovnik);
      for (const m of [cakajo, zive, caka, zavrnjene]) m.delete(sid);
      await veriga.get(sid)?.catch(() => {});
      await vrstaBrisi(kljuc(zid, sid)); // kopija na napravi je zdaj starejša od strežnika
      stanje();
      return r;
    },
    izbrisiStran: async (zid, sid) => {
      // v koš gre zadnja različica strani: čakajoči zapis se najprej shrani (ob napaki stran vseeno gre v koš)
      // (tudi zapis, ki je čakal na povezavo)
      const c = cakajo.get(sid) || (caka.has(sid) || zavrnjene.has(sid) ? zive.get(sid) : null);
      if (c) await shraniZdaj(c.zid, c.stran).catch(() => {});
      await veriga.get(sid)?.catch(() => {});
      // kopija na napravi in vrsta se pozabita šele, ko strežnik stran sprejme v koš (brez povezave ostaneta)
      brisem.set(sid, null);
      let r;
      try {
        r = await klic(`/${zid}/strani/${sid}`, { method: "DELETE" });
      } catch (e) {
        const med = brisem.get(sid);
        brisem.delete(sid);
        if (med) shraniKasneje(med.zid, med.stran); // zapis med neuspelim brisanjem se shrani
        throw e;
      }
      brisem.delete(sid);
      clearTimeout(cakajo.get(sid)?.casovnik);
      cakajo.delete(sid);
      caka.delete(sid);
      zavrnjene.delete(sid);
      await vrstaBrisi(kljuc(zid, sid));
      stanje();
      return r;
    },
    shraniKasneje,
    shraniZdaj,
    izprazni,
    // stran je na strežniku taka, kot je na napravi (ni čakajočega ali zavrnjenega zapisa)
    shranjena: (sid) => !cakajo.has(sid) && !veriga.has(sid) && !caka.has(sid) && !zavrnjene.has(sid),
    // iskanje po rokopisu (ideja 15): prepisi strani zvezka in prepis ene strani (slika rokopisa)
    prepisi: (zid) => klic(`/${zid}/prepisi`),
    prepisStrani: (zid, sid, razlicica, image) => klic("/prepis", { method: "POST", body: { zid, sid, razlicica, image } }),
    naNapravi,
    pozabiNaNapravi: (zid, sid, v) => vrstaSpremeni(kljuc(zid, sid), v),
    // »Poskusi znova« (gumb stanja): zavrnjene in čakajoče odprte strani takoj znova.
    poskusiZnova() {
      for (const sid of [...zavrnjene.keys(), ...caka.keys()]) {
        const z = zive.get(sid);
        if (z && !cakajo.has(sid)) (zavrnjene.delete(sid), shraniZdaj(z.zid, z.stran));
      }
      poskusi();
    },
    pozabiOdprte: () => {
      zive.clear();
      // Zavrnjene strani zaprtega zvezka ostanejo na napravi; ob naslednjem odprtju se poskusijo znova.
      zavrnjene.clear();
    },
    zapri() {
      removeEventListener("online", poskusi);
      clearInterval(ponovno);
      odprte.delete(zaOdjavo);
    },
  };
}
