// Zvezek: shramba (strežnik server/zvezek.js, samodejno shranjevanje z zamikom, vrsta brez povezave v IndexedDB).
// Neshranjena stran čaka v IndexedDB »evklid-zvezek« (ključ profil:zvezek:stran), dokler je strežnik ne sprejme;
// public/offline.js clearPrivate bazo izbriše ob odjavi. Brez IndexedDB (zasebno okno) ostane vrsta v pomnilniku.
import { vZapis } from "./poteza.js";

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
      r.onsuccess = () => ok(r.result);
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
      const r = fn(tr.objectStore(TRGOVINA));
      tr.oncomplete = () => ok(r?.result);
      tr.onerror = tr.onabort = () => ok(undefined);
    } catch {
      ok(undefined);
    }
  });
}
const vrstaZapisi = (kljuc, v) => idb("readwrite", (s) => (s ? s.put(v, kljuc) : void spomin.set(kljuc, v)));
const vrstaBrisi = (kljuc) => idb("readwrite", (s) => (s ? s.delete(kljuc) : void spomin.delete(kljuc)));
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

export function ustvariShrambo(studentId, { obStanju = () => {}, obSporu = async () => {}, obNapaki = () => {} } = {}) {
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
  const cakajo = new Map(); // id strani → { stran, zid, casovnik }
  const zive = new Map(); // id strani → { stran, zid }: odprte strani (ponovni poskus vzame njihovo vsebino in različico)
  let vTeku = 0;
  let brez = false; // zadnji zapis ni prišel do strežnika
  const stanje = () => obStanju(brez ? "offline" : cakajo.size || vTeku ? "saving" : "saved");
  const kljuc = (zid, sid) => `${studentId}:${zid}:${sid}`;
  const zapis = (stran) => ({ v: 1, poteze: stran.poteze.map(vZapis), predmeti: [] });

  // Zapisi iste strani gredo po vrsti: naslednji počaka na odgovor prejšnjega (nova različica), sicer bi strežnik
  // drugega zavrnil kot spor.
  const veriga = new Map();
  function shraniZdaj(zid, stran) {
    zive.set(stran.id, { stran, zid });
    const c = cakajo.get(stran.id);
    if (c) clearTimeout(c.casovnik);
    cakajo.delete(stran.id);
    vTeku++;
    const p = (veriga.get(stran.id) || Promise.resolve()).then(() => izvedi(zid, stran));
    veriga.set(stran.id, p);
    p.finally(() => {
      if (veriga.get(stran.id) === p) veriga.delete(stran.id);
    });
    return p;
  }
  async function izvedi(zid, stran) {
    const vsebina = zapis(stran);
    const k = kljuc(zid, stran.id);
    // Najprej na napravo: ob zaprtju zavihka ali izpadu povezave stran ne izgine.
    await vrstaZapisi(k, { vsebina, razlicica: stran.razlicica, zid, sid: stran.id });
    stanje();
    try {
      const r = await klic(`/${zid}/strani/${stran.id}`, { method: "PUT", body: { vsebina, razlicica: stran.razlicica } });
      stran.razlicica = r.razlicica;
      // Medtem nova sprememba: zapis na napravi ostane za naslednje shranjevanje.
      if (!cakajo.has(stran.id)) await vrstaBrisi(k);
      brez = false;
    } catch (e) {
      if (e.mreza) brez = true;
      else if (e.status === 409) {
        await vrstaBrisi(k);
        await obSporu(zid, stran, vsebina);
      } else {
        await vrstaBrisi(k);
        obNapaki(e);
      }
    } finally {
      vTeku--;
      stanje();
    }
  }
  function shraniKasneje(zid, stran) {
    zive.set(stran.id, { stran, zid });
    const c = cakajo.get(stran.id);
    if (c) clearTimeout(c.casovnik);
    cakajo.set(stran.id, { stran, zid, casovnik: setTimeout(() => shraniZdaj(zid, stran), ZAMIK) });
    // Na napravo takoj (brez čakanja na zamik): zapis v IndexedDB je poceni.
    vrstaZapisi(kljuc(zid, stran.id), { vsebina: zapis(stran), razlicica: stran.razlicica, zid, sid: stran.id });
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
  // Ponovni poskus, ko se povezava vrne.
  let ponovno = 0;
  const poskusi = async () => {
    if (!brez) return;
    const ostale = await vrstaVse(`${studentId}:`);
    brez = false;
    for (const v of ostale) {
      if (cakajo.has(v.sid)) continue;
      // Odprta stran: zapis z njeno trenutno vsebino in različico (sicer bi naslednji zapis veljal za spor).
      const z = zive.get(v.sid);
      if (z) {
        await shraniZdaj(z.zid, z.stran);
        continue;
      }
      try {
        await klic(`/${v.zid}/strani/${v.sid}`, { method: "PUT", body: { vsebina: v.vsebina, razlicica: v.razlicica } });
        await vrstaBrisi(v.kljuc);
      } catch (e) {
        if (e.mreza) brez = true;
        else await vrstaBrisi(v.kljuc); // spor ali napaka: rešimo ob naslednjem odprtju zvezka (naNapravi)
      }
    }
    stanje();
  };
  addEventListener("online", poskusi);
  ponovno = setInterval(poskusi, 15000);

  return {
    seznam: () => klic(""),
    ustvari: (naslov, predloga) => klic("", { method: "POST", body: { naslov, predloga } }),
    preimenuj: (zid, naslov) => klic(`/${zid}`, { method: "PATCH", body: { naslov } }),
    izbrisi: (zid) => klic(`/${zid}`, { method: "DELETE" }),
    odpri: (zid) => klic(`/${zid}`),
    novaStran: (zid, { za = null, predloga } = {}) => klic(`/${zid}/strani`, { method: "POST", body: { ...(za ? { za } : {}), ...(predloga ? { predloga } : {}) } }),
    izbrisiStran: async (zid, sid) => {
      const c = cakajo.get(sid);
      if (c) clearTimeout(c.casovnik);
      cakajo.delete(sid);
      await vrstaBrisi(kljuc(zid, sid));
      return klic(`/${zid}/strani/${sid}`, { method: "DELETE" });
    },
    shraniKasneje,
    shraniZdaj,
    izprazni,
    naNapravi,
    pozabiNaNapravi: (zid, sid) => vrstaBrisi(kljuc(zid, sid)),
    pozabiOdprte: () => zive.clear(),
    zapri() {
      removeEventListener("online", poskusi);
      clearInterval(ponovno);
    },
  };
}
