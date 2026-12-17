// Zvezek: most do Evklida (2. različica, j 2. 12. 2026 »Začni zdaj«): Zvezek bere in računa.
// Načelo (j 1. 12. 2026): kar uporabnik nariše ali napiše in Evklid zna, začne delovati in ostane živo, ko zvezek spet
// odpre. Prepoznava teče samo na zahtevo (laso + »Izračunaj« / »Nariši graf«), en klic branja na izbor.
//
// Pot: laso (public/zvezek/laso.js) → slika izbranih potez → obstoječi POST /api/students/:id/calc/read (isti prepis
// kot okno »Piši« kalkulatorja, iste meje AI; brez novega klica modela) → natipkan, popravljiv prepis
// (public/zvezek/prepis.js) → živ predmet na strani.
//
// Živi predmeti (vsebina strani `predmeti`, server/zvezek.js cistPredmet): zapis, ne slika. Ob vsakem odprtju se
// izračunajo in izrišejo znova iz vnosa z javnimi funkcijami kalkulatorja (public/graph/scisolve.js analyze,
// public/graph/model.js buildModel, public/graph/plot.js GraphView); te datoteke ima seja kalkulatorja, Zvezek jih
// samo kliče. Kar doda Evklid, je zeleno (PERO_BARVE.zelena; učencu ni na voljo).
//   { vrsta: "racun", id, x, y, v, vnos, c, sk? }   rezultat ob zapisu; x, y = levi rob in sredina vrstice, v = višina
//                                                   (sk: 1 = skrit do dotika, funkcija 5)
//   { vrsta: "graf",  id, x, y, w, h, vnos, c }     graf v okvirju (levi zgornji kot, širina, višina); par? drsniki,
//                                                   oz? označene posebne točke (»0ext0«, ideja 7)
//   { vrsta: "tisk",  id, x, y, v, vnos, c, b }     natisnjen učenčev zapis namesto rokopisa (funkcija 31): KaTeX v
//                                                   barvi črnila b, x = levi rob, y = sredina, v = velikost pisave
//   vnos = prepis v zapisu kalkulatorja (do 200 znakov), c = 1, če je zapisan z decimalno vejico (2,5), 0 s piko.
//   k = 1: koti v radianih (izbira na plošči); brez k stopinje (privzeto v kalkulatorju). Integrali in odvodi so vedno
//   v radianih (calculusEnv kot v kalkulatorju).
import { okvir, FORMATI, mejeVsebine, PERO_BARVE, LASTNA_BARVA, podobnaZeleni } from "./poteza.js";
import { KARO, CRTE, vrstaPapirja } from "./oblike.js";
import { merilo, ROB_SLIKE, oknoNaKaro, stolpec } from "./laso.js";
import { NALOGA_VNOS, MAX_BESEDILA } from "./naloga.js";
import { narisiPloskev, ZASUK, ROB_PLOSKVE } from "./ploskev.js";

// Register »kaj Evklid zna«: vrsta predmeta → kar ga sproži.
// cilj povezave (funkcija 24, public/zvezek/povezave.js CILJ; server/zvezek.js CILJ_POVEZAVE)
export const CILJ_POVEZAVE = /^(s:[1-9]\d{0,11}|l:[A-Z]{2,6}-[A-Z0-9-]{1,20}\/[a-z0-9-]{1,120})$/;
export const ZIVI_PREDMETI = Object.freeze(["racun", "graf", "korak", "namig", "tabela", "naloga", "foto", "vaja", "oznaka", "povezava", "tisk"]);
export const MAX_VRSTIC_IZPELJAVE = 6; // Preveri izpeljavo (ideja 2): plošča ostane pregledna tudi na telefonu
export const MAX_VNOS = 200; // kot prepis kalkulatorja (server/claude.js readCalcInk)
export const MAX_PREDMETOV = 60; // na stran (server/zvezek.js)
export const GRAF_W = 360;
export const GRAF_H = 260;
export const ZELENA = "#1E7F4F"; // poteza.js PERO_BARVE.zelena
export const OSI = "#155C39"; // osi in številke grafa v zvezku: temnejša zelena, da se ločijo od krivulje

// Predmet iz zapisa (strežnik, naprava): samo znana polja v mejah strani, kot server/zvezek.js cistPredmet; sicer null.
const stevilo = (v, min, max) => typeof v === "number" && Number.isFinite(v) && v >= min && v <= max;
export const TEMA_VAJE = /^[A-Za-z0-9._/-]{3,120}$/; // server/zvezek-vaja.js TEMA
const pravVnos = (v) => typeof v === "string" && !!v.trim() && v.length <= MAX_VNOS && !/[\u0000-\u001f\u007f]/.test(v);
// barva natisnjenega zapisa (funkcija 31): kot barva peresa (server/zvezek.js cistPredmet)
export const pravaBarvaTiska = (b) => typeof b === "string" && b !== "zelena" && (Object.hasOwn(PERO_BARVE, b) || (LASTNA_BARVA.test(b) && !podobnaZeleni(b)));
// meje: [W, H] vsebine strani (mejeVsebine(format) iz poteza.js; tabla je večja)
export function predmetIzZapisa(p, [MAX_W, MAX_H] = mejeVsebine()) {
  if (!p || typeof p !== "object" || !ZIVI_PREDMETI.includes(p.vrsta)) return null;
  if (typeof p.id !== "string" || !/^[a-z0-9]{1,24}$/i.test(p.id)) return null;
  if (!pravVnos(p.vnos)) return null;
  if (!(p.c === 0 || p.c === 1) || !stevilo(p.x, -100, MAX_W + 100) || !stevilo(p.y, -100, MAX_H + 100)) return null;
  const z1 = (v) => Math.round(v * 10) / 10;
  if (p.k !== undefined && p.k !== 0 && p.k !== 1) return null;
  const o = { vrsta: p.vrsta, id: p.id, x: z1(p.x), y: z1(p.y), vnos: p.vnos, c: p.c, ...(p.k === 1 ? { k: 1 } : {}) };
  // sk: rezultat skrit, dokler se ga učenec ne dotakne (funkcija 5, zvezek z nastavitvijo »predlagaj«)
  if (p.vrsta === "racun") return stevilo(p.v, 8, 120) && (p.sk === undefined || p.sk === 1) ? { ...o, v: z1(p.v), ...(p.sk === 1 ? { sk: 1 } : {}) } : null;
  // korak: vnos je vrstica »potem«, pred vrstica »prej« (sodba se izračuna ob izrisu)
  if (p.vrsta === "korak") return stevilo(p.v, 8, 120) && pravVnos(p.pred) ? { ...o, pred: p.pred, v: z1(p.v) } : null;
  // natisnjen zapis (funkcija 31): b = barva črnila učenca (ne Evklidova zelena)
  if (p.vrsta === "tisk") return stevilo(p.v, 8, 120) && pravaBarvaTiska(p.b) ? { ...o, v: z1(p.v), b: p.b } : null;
  // naloga na strani (ideja 12): vnos »<pola>#<naloga>«, tocke po delih (server/zvezek.js cistiTockeNaloge)
  if (p.vrsta === "naloga") {
    const tocke = p.tocke === undefined ? undefined : cistiTockeNaloge(p.tocke);
    if (!NALOGA_VNOS.test(p.vnos) || tocke === null || !(stevilo(p.w, 100, 800) && stevilo(p.h, 40, 1120))) return null;
    if (!(p.m === undefined || (Number.isInteger(p.m) && p.m >= 30 && p.m <= 99))) return null;
    // pola v zvezku (funkcija 13): pz 1 = točkovnik zaklenjen do oddaje, 2 = pola oddana; zc = začetek (minute od 1970)
    if (!(p.pz === undefined || p.pz === 1 || p.pz === 2)) return null;
    if (!(p.zc === undefined || (p.pz !== undefined && Number.isInteger(p.zc) && p.zc >= 0 && p.zc <= 1e9))) return null;
    return { ...o, w: z1(p.w), h: z1(p.h), ...(p.m !== undefined ? { m: p.m } : {}), ...(tocke ? { tocke } : {}), ...(p.pz ? { pz: p.pz } : {}), ...(p.zc !== undefined ? { zc: p.zc } : {}) };
  }
  // naloga s fotografije (ideja 13): besedilo prepisa (server/zvezek.js pravoBesedilo)
  if (p.vrsta === "foto") {
    const b = p.besedilo;
    if (!(typeof b === "string" && b.trim() && b.length <= MAX_BESEDILA && !/[\u0000-\u0008\u000b-\u001f\u007f]/.test(b))) return null;
    if (!(stevilo(p.w, 100, 800) && stevilo(p.h, 40, 1120)) || !(p.sl === undefined || p.sl === 1)) return null;
    if (!(p.m === undefined || (Number.isInteger(p.m) && p.m >= 30 && p.m <= 99))) return null;
    return { ...o, w: z1(p.w), h: z1(p.h), ...(p.m !== undefined ? { m: p.m } : {}), besedilo: b, ...(p.sl === 1 ? { sl: 1 } : {}) };
  }
  // podobna naloga za vajo (funkcija 14): besedilo, resitev, odgovor (en stavek) in tema Vadnice (server/zvezek-vaja.js)
  if (p.vrsta === "vaja") {
    const prav = (b) => typeof b === "string" && b.trim() && b.length <= MAX_BESEDILA && !/[\u0000-\u0008\u000b-\u001f\u007f]/.test(b);
    if (!prav(p.besedilo) || !prav(p.resitev) || !(stevilo(p.w, 100, 800) && stevilo(p.h, 40, 1120))) return null;
    if (!(typeof p.tema === "string" && TEMA_VAJE.test(p.tema)) || !(p.odgovor === undefined || (prav(p.odgovor) && p.odgovor.length <= 300 && !p.odgovor.includes("\n")))) return null;
    if (!(p.m === undefined || (Number.isInteger(p.m) && p.m >= 30 && p.m <= 99))) return null;
    return { ...o, w: z1(p.w), h: z1(p.h), ...(p.m !== undefined ? { m: p.m } : {}), besedilo: p.besedilo, resitev: p.resitev, ...(p.odgovor !== undefined ? { odgovor: p.odgovor } : {}), tema: p.tema };
  }
  // povezava (funkcija 24, public/zvezek/povezave.js): cilj = »s:<id strani>« ali »l:<id teme>«, ob kot pri oznaki
  if (p.vrsta === "povezava") {
    const ob = p.ob === undefined ? undefined : Array.isArray(p.ob) && p.ob.length === 4 && stevilo(p.ob[0], -100, MAX_W + 100) && stevilo(p.ob[2], -100, MAX_W + 100) && stevilo(p.ob[1], -100, MAX_H + 100) && stevilo(p.ob[3], -100, MAX_H + 100) && p.ob[2] > p.ob[0] && p.ob[3] > p.ob[1] ? p.ob.map(z1) : null;
    return typeof p.cilj === "string" && CILJ_POVEZAVE.test(p.cilj) && stevilo(p.v, 8, 120) && ob !== null ? { ...o, v: z1(p.v), cilj: p.cilj, ...(ob ? { ob } : {}) } : null;
  }
  // oznaka zapisa (funkcija 23, public/zvezek/oznake.js): vnos = vrsta oznake, ob = označeni del strani [x0, y0, x1, y1]
  if (p.vrsta === "oznaka") {
    const ob = p.ob === undefined ? undefined : Array.isArray(p.ob) && p.ob.length === 4 && stevilo(p.ob[0], -100, MAX_W + 100) && stevilo(p.ob[2], -100, MAX_W + 100) && stevilo(p.ob[1], -100, MAX_H + 100) && stevilo(p.ob[3], -100, MAX_H + 100) && p.ob[2] > p.ob[0] && p.ob[3] > p.ob[1] ? p.ob.map(z1) : null;
    return ["ponovi", "vprasaj", "pomembno"].includes(p.vnos) && stevilo(p.v, 8, 120) && ob !== null ? { ...o, v: z1(p.v), ...(ob ? { ob } : {}) } : null;
  }
  // namig (ideja 3): vnos je besedilo namiga v vrsticah širine w, levi zgornji kot (x, y)
  if (p.vrsta === "namig") return stevilo(p.v, 8, 120) && stevilo(p.w, 40, MAX_W) ? { ...o, v: z1(p.v), w: z1(p.w) } : null;
  // tabela vrednosti (ideja 8): xs = vrednosti x, par kot pri grafu
  if (p.vrsta === "tabela") {
    const xs = cistiXs(p.xs);
    const par = p.par === undefined ? undefined : cistiParametri(p.par);
    if (!xs || par === null || !(stevilo(p.w, 40, MAX_W) && stevilo(p.h, 20, 200))) return null;
    if (p.s0 !== undefined && !stevilo(p.s0, 20, 400)) return null;
    return { ...o, w: z1(p.w), h: z1(p.h), xs, ...(p.s0 !== undefined ? { s0: z1(p.s0) } : {}), ...(par ? { par } : {}) };
  }
  if (!(stevilo(p.w, 80, MAX_W) && stevilo(p.h, 60, MAX_H))) return null;
  // par: parametri grafa za drsnik (ideja 6), do 3 črke (ne x, y), vrednost na 4 decimalke
  // oz: označene posebne točke (ideja 7), ključi kot »0ext0«
  const oz = p.oz === undefined ? undefined : cistiOznake(p.oz);
  if (oz === null) return null;
  // r3: pogled 3D grafa ploskve (ideja 39) [zasuk, nagib] v celih stopinjah
  const r3 = p.r3 === undefined ? undefined : cistPogled(p.r3);
  if (r3 === null) return null;
  const g = { ...o, w: z1(p.w), h: z1(p.h), ...(oz ? { oz } : {}), ...(r3 ? { r3 } : {}) };
  if (p.par === undefined) return g;
  const par = cistiParametri(p.par);
  return par ? { ...g, par } : null;
}
export const cistPogled = (r3) => (Array.isArray(r3) && r3.length === 2 && Number.isInteger(r3[0]) && Number.isInteger(r3[1]) && r3[0] >= ZASUK.aMin && r3[0] <= ZASUK.aMax && r3[1] >= ZASUK.eMin && r3[1] <= ZASUK.eMax ? [r3[0], r3[1]] : null);
// ena črka, ne x, y (osi) in ne r (polarna koordinata v kalkulatorju grafov)
const PARAMETER = /^(?!r$)[a-wzA-WZ]$/;
export function cistiParametri(par) {
  if (!par || typeof par !== "object" || Array.isArray(par)) return null;
  const e = Object.entries(par);
  if (!e.length || e.length > MAX_PARAMETROV || e.some(([l, v]) => !PARAMETER.test(l) || !stevilo(v, -1e6, 1e6))) return null;
  return Object.fromEntries(e.map(([l, v]) => [l, Math.round(v * 1e4) / 1e4]));
}

// Točke na grafu (ideja 7): dotik ničle, presečišča ali teme označi točko s koordinatami (pisava roke). Ključ točke =
// krivulja (0–9) + vrsta + zaporedje te vrste po x (»0ext0«, »0root1«, »1int0«), da ob drsniku teme ostane teme (tudi ko
// se parabola obrne: minimum in maksimum sta ista vrsta). Zaporedje šteje točke v oknu grafa: ko točka med vlečenjem
// drsnika zapusti okno, oznaka lahko preide na sosednjo točko iste vrste (sprejeto, okno je med vlečenjem isto).
export const MAX_OZNAK = 12;
const VRSTE_TOCK = ["ext", "int", "root", "yint"]; // prednost, ko se točke pokrijejo (teme x² je tudi ničla)
export const pravKljucTocke = (k) => typeof k === "string" && /^\d(?:ext|int|root|yint)\d{1,2}$/.test(k);
export function cistiTockeNaloge(t) {
  if (!t || typeof t !== "object" || Array.isArray(t)) return null;
  const e = Object.entries(t);
  if (!e.length || e.length > 12 || !e.every(([k, v]) => /^(?:[a-z]|-)$/.test(k) && Number.isInteger(v) && v >= 0 && v <= 20)) return null;
  return Object.fromEntries(e);
}
export function cistiOznake(oz) {
  if (!Array.isArray(oz) || !oz.length || oz.length > MAX_OZNAK || !oz.every(pravKljucTocke) || new Set(oz).size !== oz.length) return null;
  return oz.slice();
}
// tocke: [{ ci, x, y, types }] (vsaka točka enkrat) → isti seznam s ključi k
export function kljuciTock(tocke) {
  const vrsta = (t) => VRSTE_TOCK.find((v) => t.types.includes(v) || (v === "ext" && (t.types.includes("min") || t.types.includes("max"))));
  const st = new Map();
  return tocke
    .filter((t) => vrsta(t))
    .sort((a, b) => a.ci - b.ci || a.x - b.x)
    .map((t) => {
      const pre = `${t.ci}${vrsta(t)}`;
      const n = st.get(pre) || 0;
      st.set(pre, n + 1);
      return { ...t, k: `${pre}${n}` };
    })
    .filter((t) => pravKljucTocke(t.k));
}

export const noviId = () => `p${Date.now().toString(36)}${Math.random().toString(36).slice(2, 6)}`;

// Ali Evklid iz izbranih potez kaj zna (pero; označevalnik ne).
// naloga, naloga s fotografije in vaja se ne ustvarijo iz izbora (gumbi v traku strani in na nalogi)
export const zmoreIzbor = (poteze) => (poteze.some((s) => s.o === "pero") ? ZIVI_PREDMETI.filter((v) => v !== "naloga" && v !== "foto" && v !== "vaja" && v !== "oznaka" && v !== "povezava") : []);

// --- branje ---

// Slika izbranih potez za branje: črno črnilo na belem, enaka velikost kot pri oknu »Piši« (public/crnilo.js).
// mreza: velikost kvadratka strani (preveri skico: svetla mreža zvezka kot merilo), 0 = brez mreže
export function slikaIzbora(poteze, { mreza = 0 } = {}) {
  const pts = poteze.flatMap((s) => s.pts);
  if (!pts.length) return null;
  const b = okvir(pts);
  const m = ROB_SLIKE;
  const x0 = b.x0 - m, y0 = b.y0 - m;
  const { k, W, H } = merilo(b.w + 2 * m, b.h + 2 * m);
  const c = document.createElement("canvas");
  c.width = W;
  c.height = H;
  const g = c.getContext("2d");
  g.fillStyle = "#fff";
  g.fillRect(0, 0, W, H);
  g.setTransform(k, 0, 0, k, -x0 * k, -y0 * k);
  if (mreza > 0 && mreza * k >= 4) {
    const x1 = x0 + W / k, y1 = y0 + H / k;
    g.strokeStyle = "#c8c8c8";
    g.lineWidth = 1 / k;
    g.beginPath();
    for (let x = Math.ceil(x0 / mreza) * mreza; x <= x1; x += mreza) (g.moveTo(x, y0), g.lineTo(x, y1));
    for (let y = Math.ceil(y0 / mreza) * mreza; y <= y1; y += mreza) (g.moveTo(x0, y), g.lineTo(x1, y));
    g.stroke();
  }
  g.strokeStyle = "#000";
  g.fillStyle = "#000";
  g.lineCap = "round";
  g.lineJoin = "round";
  g.lineWidth = Math.min(5, Math.max(3, 3 * k)) / k;
  for (const s of poteze) {
    if (s.o !== "pero") continue;
    g.beginPath();
    s.pts.forEach(([x, y], i) => (i ? g.lineTo(x, y) : g.moveTo(x, y)));
    if (s.pts.length === 1) g.lineTo(s.pts[0][0] + 0.01, s.pts[0][1]);
    g.stroke();
  }
  return c.toDataURL("image/png");
}

export class NapakaBranja extends Error {
  constructor(sporocilo, { code = null, mreza = false } = {}) {
    super(sporocilo || "");
    this.code = code;
    this.mreza = mreza;
  }
}
// Prepis slike (strežnik vrne { text, message }; text je null, ko zapisa ni mogel prebrati).
export async function preberi(studentId, image, { comma = true } = {}) {
  let res;
  try {
    res = await fetch(`/api/students/${studentId}/calc/read`, { method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ image, comma }) });
  } catch {
    throw new NapakaBranja("", { mreza: true });
  }
  const data = await res.json().catch(() => null);
  if (!res.ok) throw new NapakaBranja(data?.error || data?.message || "", { code: data?.code || null, mreza: res.status === 503 && !!res.headers.get("X-Offline") });
  return { text: typeof data?.text === "string" && data.text.trim() ? data.text.trim().slice(0, MAX_VNOS) : null, message: data?.message || null };
}

// Namig v robu (ideja 3): strežnik vrne { namig } ali { namig: null, code } (server/zvezek.js POST …/zvezek/namig).
export async function zahtevajNamig(studentId, image, { jezik = "sl" } = {}) {
  let res;
  try {
    res = await fetch(`/api/students/${studentId}/zvezek/namig`, { method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ image, jezik }) });
  } catch {
    throw new NapakaBranja("", { mreza: true });
  }
  const data = await res.json().catch(() => null);
  if (!res.ok) throw new NapakaBranja(data?.error || data?.message || "", { code: data?.code || null, mreza: res.status === 503 && !!res.headers.get("X-Offline") });
  const namig = typeof data?.namig === "string" ? data.namig.replace(/[\u0000-\u001f\u007f]+/g, " ").trim().slice(0, MAX_VNOS) : "";
  return { namig: namig || null, code: data?.code || null };
}
// Podobna naloga za vajo (funkcija 14): telo { vnos } (naloga na strani) ali { tema } (še ena iste teme) →
// { vaja: { tema, ime, besedilo, resitev, odgovor? } } ali { vaja: null } (naloga nima teme z generatorjem, 404).
export async function zahtevajPodobno(studentId, telo, { jezik = "sl" } = {}) {
  let res;
  try {
    res = await fetch(`/api/students/${studentId}/zvezek/podobna`, { method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ ...telo, jezik }) });
  } catch {
    throw new NapakaBranja("", { mreza: true });
  }
  const data = await res.json().catch(() => null);
  if (res.status === 404 && data?.code === "ni_teme") return { vaja: null };
  if (!res.ok || !data?.vaja) throw new NapakaBranja(data?.error || "", { code: data?.code || null, mreza: res.status === 503 && !!res.headers.get("X-Offline") });
  return { vaja: data.vaja };
}
// Preveri mojo skico (ideja 9): { ocena: "prav" | "narobe" | null, opis, code }.
export async function zahtevajSkico(studentId, image, { jezik = "sl", vnos, lastnosti }) {
  let res;
  try {
    res = await fetch(`/api/students/${studentId}/zvezek/skica`, { method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ image, jezik, vnos, lastnosti }) });
  } catch {
    throw new NapakaBranja("", { mreza: true });
  }
  const data = await res.json().catch(() => null);
  if (!res.ok) throw new NapakaBranja(data?.error || data?.message || "", { code: data?.code || null, mreza: res.status === 503 && !!res.headers.get("X-Offline") });
  const ocena = data?.ocena === "prav" || data?.ocena === "narobe" ? data.ocena : null;
  const opis = typeof data?.opis === "string" ? data.opis.replace(/[\u0000-\u001f\u007f]+/g, " ").trim().slice(0, MAX_VNOS - 2) : "";
  return ocena && opis ? { ocena, opis } : { ocena: null, opis: null, code: data?.code || null };
}
// Namig na strani: besedilo v pisavi roke, v vrsticah širine p.w.
// vrstica: razmik črt predloge (karo, črte), da besedilo sedi v vrsticah kot pisano; 0 = prazna stran.
export function izrisiNamig(el, p, { vrstica = 0 } = {}) {
  naloziPisavoRoke();
  el.style.fontSize = `${p.v || 18}px`;
  el.style.lineHeight = vrstica ? `${vrstica}px` : "1.25";
  el.style.width = `${p.w}px`;
  el.textContent = p.vnos;
}

// --- spremenljivke na strani (ideja 5, j 3. 12. 2026) ---
// Učenec zgoraj zapiše »a = 5« (Izračunaj): vsi računi in grafi nižje na isti strani uporabijo a = 5 in se ob
// spremembi sami osvežijo. x in y ostaneta neznanki (rezultat »x = 3« ne spremeni naslednje enačbe).
export const PROSTE_SPREMENLJIVKE = Object.freeze(["x", "y"]);
export const MAX_PARAMETROV = 3; // drsniki na enem grafu (ideja 6)
// ista vrstica: sredini bližje od pol velikosti pisave (rezultat 1 in 2 kvadratka v isti vrstici ima različno sredino)
const pred = (q, cilj) => {
  const tol = 0.5 * Math.max(q.v || 24, cilj.v || 24);
  return q.y < cilj.y - tol || (Math.abs(q.y - cilj.y) <= tol && q.x < cilj.x);
};
// Spremenljivke, ki veljajo na mestu cilj ({ x, y } točke strani): prirejanja računov nad njim, po vrsti branja
// (od zgoraj navzdol, v vrstici od leve); kasnejše prirejanje iste črke velja nižje. Vrne { ime: vrednost }.
export async function spremenljivkeNa(predmeti, cilj) {
  const prirejanja = (predmeti || []).filter((q) => q.vrsta === "racun" && q !== cilj && pred(q, cilj) && /^\s*[a-zA-Z]\w*\s*=(?!=)/.test(q.vnos));
  if (!prirejanja.length) return {};
  const [S] = await naloziRacunalo();
  const vars = {};
  for (const q of prirejanja.sort((a, b) => (pred(a, b) ? -1 : pred(b, a) ? 1 : 0))) {
    let r;
    try {
      r = S.analyze(q.vnos.trim().slice(0, MAX_VNOS), { comma: q.c !== 0, deg: q.k !== 1, grad: false, vars: { ...vars }, funcs: {} });
    } catch {
      continue;
    }
    if (r?.kind === "value" && r.assign && !PROSTE_SPREMENLJIVKE.includes(r.assign) && Number.isFinite(r.value)) vars[r.assign] = r.value;
  }
  return vars;
}
// Podpis prirejanj na strani: ko se spremeni (novo, popravljeno, zbrisano, razveljavljeno »a = …«), se predmeti strani
// izrišejo znova.
export const podpisPrirejanj = (predmeti) =>
  JSON.stringify((predmeti || []).filter((q) => q.vrsta === "racun" && /^\s*[a-zA-Z]\w*\s*=(?!=)/.test(q.vnos)).map((q) => [q.vnos, q.x, q.y, q.c, q.k || 0]));
// Vrednost spremenljivke kot besedilo za kalkulator (vejica ali pika, brez eksponentnega zapisa)
const stevilka = (v, comma) => {
  const s = Math.abs(v) >= 1e15 || (v !== 0 && Math.abs(v) < 1e-6) ? v.toPrecision(15).replace(/e\+?/, "*10^(") + ")" : String(Number(v.toPrecision(15)));
  return comma ? s.replace(".", ",") : s;
};

// --- računanje (javne funkcije kalkulatorja) ---
let racunalo = null;
const naloziRacunalo = () =>
  (racunalo ||= Promise.all([import("../graph/scisolve.js"), import("../graph/scicore.js"), import("../graph/enote.js")]).catch((e) => {
    racunalo = null;
    throw e;
  }));

// --- računi z enotami (ideja 14, j 3. 12. 2026) ---
// Kalkulator računa z enotami, ko je enota svoj žeton ⟦km⟧ (public/graph/enote.js, vstavi ga tipka). V zvezku je
// zapis roke »5 km + 300 m« ali »72 km/h → m/s« (tudi »->« ali »v«): enota je simbol takoj za številom. Ker je
// »m« lahko tudi spremenljivka, se zapis prevede le, ko je račun brez enačaja in brez drugih črk (2x + 3 m ostane
// kot je), črka ni spremenljivka s strani (m = 3) in ni a ali d (pogosti spremenljivki, ar in dan sta redka).
const ENOTA = "[A-Za-zμΩ°]+(?:[²³]|\\^[23])?(?:\\s*/\\s*[A-Za-zμΩ]+(?:[²³]|\\^[23])?)?";
// število pred enoto: tudi ulomek (1/2 h → (1/2)·h, ne 1/(2 h)); ne sredi števila
const STEVILO = "(?<![\\d.,])\\d+(?:[.,]\\d+)?(?:\\s*/\\s*\\d+(?:[.,]\\d+)?)?";
const BREZ_ENOTE = new Set(["a", "d", "e", "x", "y", "z", "°"]);
// kos enote: l → L (ml, dl, cl, hl, kl), u → μ (um, ug)
const kosEnote = (k) => k.replace(/^u(?=[a-zA-Z])/, "μ").replace(/^([mdchk]?)l(?=[²³]?$)/, "$1L");
const cistaEnota = (s) => s.replace(/\s+/g, "").replace(/\^2/g, "²").replace(/\^3/g, "³").split("/").map(kosEnote).join("/");
export function vEnote(besedilo, znana, spremenljivke = []) {
  const s = String(besedilo ?? "").replace(/\s*\^\s*/g, "^");
  if (/[=<>≤≥⟦⟧;]/.test(s.replace(/->|=>/g, ""))) return null;
  const deli = s.split(/\s*(?:→|->|=>|\s+v\s+)\s*/);
  if (deli.length > 2) return null;
  const sprem = new Set(spremenljivke);
  // kos enote, ki je spremenljivka s strani (m = 3: 4 m² je 4·m²) ali iz samih spremenljivk (k = 2, m = 3: 5 km)
  const izSpremenljivk = (e) => e.split("/").some((k) => {
    const c = k.replace(/[²³]/g, "");
    return sprem.has(c) || [...c].every((z) => sprem.has(z));
  });
  const dovoljena = (e) => !BREZ_ENOTE.has(e) && !izSpremenljivk(e) && znana(e);
  let n = 0;
  let levo = deli[0].replace(new RegExp(`(${STEVILO})(\\s*)(${ENOTA})(?![A-Za-z0-9(])`, "gu"), (m, st, presledek, e) => {
    const c = cistaEnota(e);
    // enočrkovna enota (m, s, t, h, g …) le s presledkom za številom: 2t + 3t ostane račun s spremenljivko
    if (!dovoljena(c) || (/^[A-Za-zμΩ][²³]?$/u.test(c) && !presledek)) return m;
    n++;
    return `${st.includes("/") ? `(${st})` : st}⟦${c}⟧`;
  });
  // ostale črke (spremenljivke, funkcije) zunaj žetonov: ni račun z enotami
  if (!n || /[A-Za-zμΩ°]/u.test(levo.replace(/⟦[^⟧]*⟧/g, ""))) return null;
  // 2 h 30 min, 5 m 20 cm: količine druga ob drugi se seštejejo (ne zmnožijo)
  levo = levo.replace(/⟧\s+(?=\(?\d[\d.,]*(?:\s*\/\s*\d[\d.,]*\))?⟦)/g, "⟧ + ");
  if (deli.length === 1) return levo;
  const cilj = cistaEnota(deli[1].trim());
  return dovoljena(cilj) || cilj === "°C" || cilj === "°F" ? `${levo}→⟦${cilj}⟧` : null;
}
// Napake enot v besedilih kalkulatorja (sci.js errorText).
const NAPAKE_ENOT = { unitMismatch: "sc.errUnitMismatch", unitTemp: "sc.errUnitTemp", unitCalcOnly: "sc.errUnitCalcOnly", unitPower: "sc.errUnitPower", unitFunc: "sc.errUnitFunc", unitTarget: "sc.errUnitTarget" };
function napakaEnot(e) {
  if (e.code === "unitConvert") return e.info?.from ? { kljuc: "sc.errUnitConvert", vars: { from: e.info.from, to: e.info.to } } : { kljuc: "sc.errUnitConvertNone", vars: { to: e.info?.to } };
  if (e.code === "unitUnknown") return { kljuc: "sc.errUnitUnknown", vars: { u: e.info?.u } };
  return NAPAKE_ENOT[e.code] ? { kljuc: NAPAKE_ENOT[e.code] } : { kljuc: "zv.calc.error" };
}

// Vrednost kot v kalkulatorju (sci.js valueTex, oblika »samodejno«): numberTex da točno obliko in približek
// (1/3 ≈ 0,333333) ali samo decimalni zapis; ocena (integral, vsota) in približek samo decimalno z »≈«.
// Celo število nad 2⁵³ (r.big): točne števke, pri zelo dolgem le približek.
const BIG_STEVK = 30;
function vrednostTex(S, C, r, comma) {
  if (r.big && /^-?\d+$/.test(r.big)) {
    const neg = r.big.startsWith("-");
    const d = r.big.replace("-", "");
    if (d.length <= BIG_STEVK) return `= ${neg ? "-" : ""}${d.replace(/\B(?=(\d{3})+(?!\d))/g, "\\,")}`;
    return `\\approx ${C.formatNumber(r.value, { comma }).tex}`;
  }
  if (r.approx || r.est || r.bigApprox) return `\\approx ${C.formatNumber(r.value, { comma }).tex}`;
  return `= ${S.numberTex(r.value, comma)}`;
}
// Pogoj veljavnosti (x ≠ 1) in perioda (rešitve na [0°; 360°)) gresta v zapis, ker spremenita pomen rezultata.
// Prazna množica perioda nima (cos x = 2 → x ∈ ∅).
const prazno = (r) => (r.kind === "ineq" ? !r.intervals?.length : !r.roots?.length && !r.all);
const dodatek = (r) => `${r.cond ? `,\\quad ${r.cond}` : ""}${r.interval && r.v && !prazno(r) ? `,\\quad ${r.v} \\in ${r.interval}` : ""}`;

// Izračun prepisa. Vrne { tex, rez, graf, napaka, opomba, koti }:
//   tex   zapis vnosa (TeX), rez = rezultat (TeX) ali null, graf = izrazi za graf (zapis grafičnega kalkulatorja) ali null,
//   napaka / opomba = { kljuc, vars } ali null (ključ besedila v public/zvezek/sl.js ali v besedilih kalkulatorja),
//   koti = vnos uporablja kote (plošča pokaže izbiro stopinje / radiani).
// rad: koti v radianih (privzeto stopinje, kot v kalkulatorju); integrali in odvodi vedno v radianih (calculusEnv).
// par (graf, ideja 6): vrednosti parametrov grafa (drsnik); {} = parametri dovoljeni, privzeto 1; null = brez.
// zaTex (Kopiraj zapis, funkcija 22): ob manjkajoči vrednosti (A = πr²) vrne vsaj zapis; vrednosti izmišljene črke ne
// vplivajo na zapis, rezultat ostane prazen.
// z = f(x, y) ali f(x, y) = … s spremenljivko y (z = 5 ali z = x + 1 ostaneta zapisa, ki ju zna kalkulator); črke s
// strani (a = 2) se vstavijo. Ko sta x ali y na strani (x = 2), je zapis račun, ne ploskev. Koti kot nastavitev zvezka
// (rad), kot pri 2D grafu; v stopinjah s kotno funkcijo je območje x, y od −360° do 360°, sicer od −3 do 3.
// Vrne { f(x, y), tex, rob, koti } ali null.
const PLOSKEV = /^\s*(?:z|f\s*\(\s*x\s*[,;]\s*y\s*\))\s*=\s*([^=<>≤≥≠]+)$/;
const KOTNE = /\b(?:a?sin|a?cos|a?tan|a?cot|arcsin|arccos|arctan|arccot|tg|ctg|sec|csc)\b/i;
let anaJedro = null;
export async function ploskevIz(besedilo, vars = {}, { comma = true, rad = false } = {}) {
  const m = PLOSKEV.exec(String(besedilo ?? ""));
  if (!m || Number.isFinite(vars.x) || Number.isFinite(vars.y)) return null;
  try {
    const A = await (anaJedro ||= import("../graph/anacore.js").catch((e) => ((anaJedro = null), Promise.reject(e))));
    const koti = KOTNE.test(m[1]);
    const F = A.fn(m[1], { deg: !rad });
    const proste = [...F.vars].filter((v) => !["x", "y"].includes(v));
    if (!F.vars.has("y") || proste.some((v) => !Number.isFinite(vars[v]))) return null;
    const pv = Object.fromEntries(proste.map((v) => [v, vars[v]]));
    const f = (x, y) => F.f({ ...pv, x, y });
    const rob = koti && !rad ? 360 : ROB_PLOSKVE;
    let realnih = 0;
    for (let i = 0; i <= 8 && realnih < 3; i++) for (let j = 0; j <= 8; j++) if (Number.isFinite(f(rob * (i / 4 - 1), rob * (j / 4 - 1)))) realnih++;
    if (!realnih) return null;
    return { f, rob, koti, tex: `${/^\s*z/.test(besedilo) ? "z" : "f(x, y)"} = ${A.toTex(F.node, { comma })}` };
  } catch {
    return null;
  }
}
export async function izracunaj(vnos, { comma = true, rad = false, multText, vars = {}, par = null, zaTex = false } = {}) {
  const besedilo = String(vnos ?? "").trim().slice(0, MAX_VNOS);
  const prazno = { tex: "", rez: null, graf: null, opomba: null, koti: false };
  if (!besedilo) return { ...prazno, napaka: { kljuc: "zv.calc.empty" } };
  // ploskev v prostoru (ideja 39): z = f(x, y) ali f(x, y) = …, v katerem nastopa y; nariše se kot 3D graf
  const pl = await ploskevIz(besedilo, vars, { comma, rad });
  if (pl) return { ...prazno, tex: pl.tex, ploskev: true, koti: pl.koti, napaka: null, opomba: { kljuc: "zv.graph3d.hint" } };
  const [S, C, E] = await naloziRacunalo();
  // račun z enotami (ideja 14): 5 km + 300 m = 5,3 km
  const zEnotami = vEnote(besedilo, E.knownUnit, Object.keys(vars));
  if (zEnotami) {
    let u;
    try {
      u = S.analyze(zEnotami, { comma, deg: !rad, grad: false, vars: {}, funcs: {} });
    } catch {
      u = null;
    }
    if (!u) return { ...prazno, napaka: { kljuc: "zv.calc.error" } };
    if (u.error) return { ...prazno, tex: "", napaka: napakaEnot(u.error) };
    if (u.kind === "value" && Number.isFinite(u.value)) {
      // točna vrednost z »=«, zaokrožena (10 m / 3 s) z »≈« na 6 mest kot v kalkulatorju; brez enote (2 m / 4 m) samo število
      const tocno = !u.est && Number(u.value.toPrecision(10)) === u.value;
      const st = C.formatNumber(u.value, { comma, ...(tocno ? {} : { mode: "sig6" }) }).tex.replace(/(\{,\}\d*?)0+$/, "$1").replace(/\{,\}$/, "");
      return { ...prazno, tex: u.tex || "", rez: `${tocno ? "=" : "\\approx"} ${st}${E.unitResultTex(u.unit?.sym)}`, napaka: null, enote: true };
    }
    return { ...prazno, napaka: { kljuc: "zv.calc.undefined" } };
  }
  let r;
  let koti = false;
  let rabi = false; // izračun uporablja spremenljivke s strani
  const analiziraj = (v) => {
    let env = { comma, deg: !rad, grad: false, vars: v, funcs: {} };
    const prej = env;
    env = S.calculusEnv(besedilo, env);
    // izbira kotov samo, ko nanje vpliva (cel ∫ ali d/dx je vedno v radianih)
    koti = env === prej && C.usesAngles(besedilo);
    return S.analyze(besedilo, env);
  };
  try {
    r = analiziraj({});
    // spremenljivke s strani (a = 5) samo, ko zapis brez njih ostane s prosto črko (2a + 1, a·x = 10, y = a·x²);
    // enačba v tej črki (3a − 1 = 8) se še vedno reši
    if (Object.keys(vars).length && (!r || r.error || r.kind === "expr" || r.kind === "symeq")) {
      const z = analiziraj({ ...vars });
      if (z && !z.error) (r = z), (rabi = true);
    }
  } catch {
    r = null;
  }
  // drsnik na grafu (ideja 6): y = a·x², y = a·sin x, y = x^a brez a na strani so grafi s parametrom a (privzeto 1),
  // ki ga učenec premika. Le ko z vrednostmi nastane graf funkcije (a·x + 3 = 0 ostane enačba brez rešitve).
  let parametri = null;
  if (par && r && (r.kind === "symeq" || r.error?.code === "missing")) {
    // črke, ki so na strani (b = 2), vzamemo s strani; ostale so parametri
    const vse = (r.kind === "symeq" ? r.solveFor || [] : r.error.info?.names || []).filter((l) => l !== "x" && l !== "y");
    const crke = vse.filter((l) => !(l in vars));
    if (crke.length >= 1 && crke.length <= MAX_PARAMETROV && crke.every((l) => PARAMETER.test(l))) {
      const pv = Object.fromEntries(crke.map((l) => [l, Number.isFinite(par[l]) ? par[l] : 1]));
      const sStrani = rabi || crke.length < vse.length;
      try {
        const z = analiziraj({ ...(sStrani ? vars : {}), ...pv });
        if (z && !z.error && (z.kind === "plot" || z.kind === "func") && Array.isArray(z.plot) && z.plot.length) (r = z), (parametri = pv), (rabi = sStrani);
      } catch {}
    }
  }
  if (!r) return { ...prazno, koti, napaka: { kljuc: "zv.calc.error" } };
  if (r.error) {
    const names = (r.error.info?.names || []).join(", ");
    let tex = "";
    if (zaTex && r.error.code === "missing" && names) {
      try {
        const z = analiziraj({ ...vars, ...Object.fromEntries(r.error.info.names.map((l) => [l, 2])) });
        if (z && !z.error) tex = z.tex || "";
      } catch {}
    }
    // matrike (ideja 38): singularna in nekvadratna matrika imata svoje besedilo kalkulatorja
    const kljuc = r.error.code === "casSingular" ? "sc.cas.singular" : r.error.code === "casMatrix" ? "sc.cas.matrix" : "zv.calc.error";
    return { ...prazno, tex, koti, napaka: r.error.code === "missing" && names ? { kljuc: "gc.errMissing", vars: { names } } : { kljuc } };
  }
  if (r.rad) koti = false; // integriraj, limita, taylor: kalkulator računa v radianih ne glede na izbiro
  const graf = Array.isArray(r.plot) && r.plot.length ? r.plot.slice(0, 4) : null;
  // tabela vrednosti (ideja 8): le funkcija y = f(x) brez privzetih parametrov (a = 1 bi bil tiho izmišljen)
  const tabela = !!graf && !parametri && /^\s*y\s*=[^=<>≤≥≠]+$/.test(graf[0]) && !/(^|[^a-zA-Z])y([^a-zA-Z]|$)/.test(graf[0].replace(/^\s*y\s*=/, ""));
  let rez = null;
  let opomba = null;
  try {
    switch (r.kind) {
      case "value":
        rez = Number.isFinite(r.value) ? vrednostTex(S, C, r, comma) : null;
        break;
      case "solve":
        rez = `\\Rightarrow\\ ${S.solutionTex(r, comma, "auto", multText)}${dodatek(r)}`;
        if (!r.roots?.length && r.complex?.length) opomba = { kljuc: "sc.noReal" };
        break;
      case "ineq":
        rez = `\\Rightarrow\\ ${S.intervalsTex(r, comma)}${dodatek(r)}`;
        break;
      case "system":
        if (r.values) rez = `\\Rightarrow\\ ${S.systemTex(r, comma)}`;
        else opomba = { kljuc: r.none ? "sc.sysNone" : "sc.sysMany" };
        break;
      case "deriv":
        rez = r.resTex ? `= ${r.resTex}` : null;
        break;
      case "cas":
        if (r.none && r.op === "limit") opomba = { kljuc: "sc.cas.limitNone" };
        else if (r.resTex) rez = `${r.approx ? "\\approx" : "="} ${r.resTex}${r.cond ? `,\\quad ${r.cond}` : ""}`;
        break;
    }
  } catch {
    rez = null;
  }
  // matrika sama ali račun z matrikami (množenje, vsota) nima vrednosti: pove, kaj zna (det, inverz), ne »deljenje z 0«
  const matrika = r.kind === "value" && rez == null && /\[\s*\[/.test(besedilo);
  const napaka = rez || graf || opomba ? null : { kljuc: matrika ? "zv.calc.matrix" : r.kind === "value" ? "zv.calc.undefined" : "zv.calc.none" };
  return { tex: r.tex || "", rez, graf, ...(tabela ? { tabela } : {}), napaka, opomba, koti, ...(rabi ? { spremenljivke: true } : {}), ...(parametri ? { parametri } : {}) };
}

// --- izris predmetov ---

// --- preveri korak (ideja 1, j 3. 12. 2026): ali je druga vrstica pravilen korak iz prve ---
// Načelo »pravilno ali nič«: sodba samo, ko jo kalkulator zanesljivo da (iste rešitve enačbe ali neenačbe, isti izraz
// v več točkah, ista vrednost); drugače null (Evklid ne zapiše ničesar). Sodbe:
//   prav       ekvivalenten korak
//   dodatne    dovoljen korak, a z dodatnimi rešitvami (npr. kvadriranje): preveri rešitve
//   izgubljene izgubljena rešitev (npr. deljenje z x)
//   narobe     korak ni pravilen
// Točke za primerjavo izrazov: blizu ničle in nekaj širših (|x+3| in x+3 se ločita šele pri x < −3).
const TOCKE_IZRAZA = [-23.7, -11.3, -2.3, -0.7, 0.4, 1.9, 3.1, 7.3, 12.9, 31.1];
// Enakost do šuma računanja s plavajočo vejico (ne skrije računske napake pri velikih ali majhnih številih).
const enako = (a, b) => Math.abs(a - b) <= 1e-13 + 1e-11 * Math.max(Math.abs(a), Math.abs(b));
// Zaokrožen končni rezultat (x = 1,41 za √2): toliko decimalk, kot jih je zapisanih, a vsaj ena.
function decimalke(besedilo) {
  const m = /^\s*(?:[a-zA-Z]\s*=\s*)?[-−]?\d+[.,](\d+)\s*$/.exec(besedilo);
  return m ? m[1].length : 0;
}
// Velja le, ko ima točna vrednost več decimalk, kot jih je zapisanih, zaokroženo navzgor pri 5 (1,55 → 1,6, ne 1,5)
// in ne na 0 (x = ±0,01 ni x = 0,0). Vrne 2 (zaokrožena dolga ali neskončna decimalka, npr. √2 → 1,41),
// 1 (zaokrožena kratka decimalka, 3,75 → 3,8: ali je zaokroževanje dovoljeno, ve le naloga, zato ni sodbe) ali 0.
function zaokrozeno(tocno, zapisano, d) {
  if (!(d > 0) || !Number.isFinite(tocno)) return 0;
  const decimalnoTocno = (dd) => {
    const t = Math.abs(tocno) * 10 ** dd;
    return Math.abs(t - Math.round(t)) <= 1e-9 * Math.max(1, t);
  };
  if (decimalnoTocno(d)) return 0;
  const k = 10 ** d;
  const z = Math.sign(tocno) * Math.round(Math.abs(tocno) * k * (1 + 1e-12));
  if (z === 0 || !enako(z / k, zapisano)) return 0;
  return decimalnoTocno(6) ? 1 : 2;
}
// Zapis → množica rešitev ali izraz v obliki za primerjavo; null, ko zanesljive oblike ni.
function oblikaKoraka(S, besedilo, env) {
  let r;
  try {
    r = S.analyze(besedilo, env);
  } catch {
    return null;
  }
  if (!r || r.error) return null;
  const d = decimalke(besedilo);
  if (r.kind === "value" && r.assign && Number.isFinite(r.value)) return { tip: "tocke", v: r.assign, tocke: [r.value], obmocje: "", koncno: true, d };
  if (r.kind === "value") return Number.isFinite(r.value) ? { tip: "vrednost", vrednost: r.value, d } : null;
  if (r.kind === "bool") return { tip: r.value ? "vse" : "prazno" };
  if (r.kind === "solve") {
    // pogoj (x/x = 1 velja za x ≠ 0) in numerično iskanje brez dokaza praznosti (AUDIT-015): ni zanesljive sodbe
    if (r.cond || r.searched) return null;
    if (r.all) return { tip: "vse", v: r.v };
    if (!Array.isArray(r.roots) || r.roots.some((x) => !Number.isFinite(x))) return null;
    // periodične rešitve samo na istem intervalu (sin x = 1/2 na [0°; 360°)); pri veliko ničlah kalkulator vrne le del
    if ((r.periodic && !r.interval) || r.roots.length >= 12) return null;
    const tocke = [...r.roots].sort((a, b) => a - b);
    return tocke.length ? { tip: "tocke", v: r.v, tocke, obmocje: r.interval || "" } : { tip: "prazno", v: r.v };
  }
  if (r.kind === "ineq") {
    if (r.periodic || r.searched || !Array.isArray(r.intervals)) return null;
    return { tip: "intervali", v: r.v, intervali: r.intervals };
  }
  if (r.kind === "expr" && r.v) return { tip: "izraz", v: r.v, besedilo };
  return null;
}
const istiIntervali = (a, b) =>
  a.length === b.length &&
  a.every((x, i) => {
    const y = b[i];
    // meja je število, ±Infinity ali null
    const m = (p, q) => p === q || (p == null && q == null) || (Number.isFinite(p) && Number.isFinite(q) && enako(p, q));
    return m(x.lo, y.lo) && m(x.hi, y.hi) && !!x.loIn === !!y.loIn && !!x.hiIn === !!y.hiIn;
  });
export async function presodiKorak(prej, potem, { comma = true, rad = false } = {}) {
  const a = String(prej ?? "").trim().slice(0, MAX_VNOS);
  const b = String(potem ?? "").trim().slice(0, MAX_VNOS);
  if (!a || !b) return null;
  const [S] = await naloziRacunalo();
  const env = { comma, deg: !rad, grad: false, vars: {}, funcs: {} };
  const A = oblikaKoraka(S, a, env);
  const B = oblikaKoraka(S, b, env);
  if (!A || !B) return null;
  const mnozica = (X) => ["tocke", "vse", "prazno"].includes(X.tip);
  if (mnozica(A) && mnozica(B)) {
    if (A.v && B.v && A.v !== B.v) return null;
    if (A.tip === "vse" || B.tip === "vse") {
      if (A.tip === B.tip) return "prav";
      // iz identitete do točk: izgubljene rešitve; iz končno mnogo (ali nič) rešitev do identitete (2x = 4 → 0 = 0): narobe
      return A.tip === "vse" ? "izgubljene" : "narobe";
    }
    if (A.tip === "tocke" && B.tip === "tocke" && A.obmocje !== B.obmocje) return null;
    // enačba brez rešitev: končni odgovor x = … je napačen; korak z rešitvami (npr. množenje z x − 1) ni zanesljiv
    if (A.tip === "prazno" && B.tip === "tocke") return B.koncno ? "narobe" : null;
    const ta = A.tocke || [];
    const tb = B.tocke || [];
    let kratka = false;
    const ista = (x, y) => {
      if (enako(x, y)) return true;
      const z = zaokrozeno(x, y, B.d || 0);
      if (z === 1) kratka = true;
      return z > 0;
    };
    // dve rešitvi, zaokroženi v isto zapisano vrednost: ni zanesljive sodbe
    if (tb.some((y) => ta.filter((x) => ista(x, y)).length > 1)) return null;
    const vB = (x) => tb.some((y) => ista(x, y));
    const vA = (y) => ta.some((x) => ista(x, y));
    const aVb = ta.every(vB);
    const bVa = tb.every(vA);
    if (kratka) return null;
    return aVb && bVa ? "prav" : aVb ? "dodatne" : bVa ? "izgubljene" : "narobe";
  }
  if (A.tip === "intervali" && B.tip === "intervali") return A.v === B.v ? (istiIntervali(A.intervali, B.intervali) ? "prav" : "narobe") : null;
  if (A.tip === "vrednost" && B.tip === "vrednost") {
    if (enako(A.vrednost, B.vrednost)) return "prav";
    const z = zaokrozeno(A.vrednost, B.vrednost, B.d);
    return z === 2 ? "prav" : z === 1 ? null : "narobe";
  }
  // izraz in izraz (ali izraz in število): iste vrednosti v več točkah
  const izraz = (X) => X.tip === "izraz" || X.tip === "vrednost";
  if (izraz(A) && izraz(B) && (A.tip === "izraz" || B.tip === "izraz")) {
    const v = A.v || B.v;
    if (A.v && B.v && A.v !== B.v) return null;
    const vrednost = (X, x) => {
      if (X.tip === "vrednost") return X.vrednost;
      try {
        const r = S.analyze(X.besedilo, { ...env, vars: { [v]: x } });
        return r?.kind === "value" && Number.isFinite(r.value) ? r.value : null;
      } catch {
        return null;
      }
    };
    let primerjanih = 0;
    for (const x of TOCKE_IZRAZA) {
      const p = vrednost(A, x);
      const q = vrednost(B, x);
      if (p == null && q == null) continue;
      // definiran le na eni strani: korak spremeni definicijsko območje (ln x² → 2 ln x), ni zanesljive sodbe
      if (p == null || q == null) return null;
      if (enako(p, q)) primerjanih++;
      // majhna razlika je lahko izguba natančnosti (razviti (x − 31)⁶ blizu ničle): točka ne šteje
      else if (Math.abs(p - q) > 1e-4 * Math.max(1, Math.abs(p), Math.abs(q))) return "narobe";
    }
    return primerjanih >= 4 ? "prav" : null;
  }
  return null;
}

// Sodba koraka na strani: kljukica ali križec v pisavi roke, ob dodatnih ali izgubljenih rešitvah kratka opomba.
// Ko sodbe ni več (npr. drugačen kalkulator), ostane »?«.
export const ZNAK_SODBE = { prav: "✓", dodatne: "✓", izgubljene: "✗", narobe: "✗" };
export async function izrisiKorak(el, p, { t }) {
  const s = await presodiKorak(p.pred, p.vnos, { comma: p.c !== 0, rad: p.k === 1 }).catch(() => null);
  naloziPisavoRoke();
  el.style.fontSize = `${p.v || 24}px`;
  el.dataset.sodba = s || "";
  const opomba = s === "dodatne" || s === "izgubljene" ? `<span class="zv-korak-opomba">${escHtml(t(`zv.step.mark.${s}`))}</span>` : "";
  el.innerHTML = `<span class="zv-korak-znak">${s ? ZNAK_SODBE[s] : "?"}</span>${opomba}`;
  el.dataset.ok = s ? "1" : "0";
  return s;
}

// Velikost pisave rezultata iz višine zapisa (točke strani).
export const visinaPisave = (h) => Math.round(Math.max(20, Math.min(64, h * 0.8)));

// --- zapis po kvadratkih kara (j 2. 12. 2026: »naj se pisava in grafi primejo na karo v podlagi«) ---
// Kot v karo zvezku: vsak znak v svojem kvadratku, indeks in eksponent v pol kvadratka, ulomek čez dve vrstici
// s ulomkovo črto na črti kara, koren s črto nad korenjencem. Zapis, ki ga ta podmnožica TeX ne zajame, ostane v KaTeX.

const ZNAKI_TEX = {
  approx: "≈", Rightarrow: "⇒", Leftrightarrow: "⇔", Leftarrow: "⇐", cdot: "·", times: "×", pm: "±", mp: "∓", in: "∈",
  notin: "∉", varnothing: "∅", emptyset: "∅", pi: "π", infty: "∞", le: "≤", leq: "≤", ge: "≥", geq: "≥", ne: "≠", neq: "≠",
  degree: "°", circ: "°", lt: "<", gt: ">", ldots: "…", dots: "…", cup: "∪", cap: "∩", alpha: "α", beta: "β", varphi: "φ",
  phi: "φ", Delta: "Δ", prime: "′", lbrace: "{", rbrace: "}", vert: "|", mid: "|", to: "→", rightarrow: "→", setminus: "∖",
};
const PRAZNO_TEX = new Set([",", "!", ":", "left", "right", "displaystyle", "textstyle", "big", "Big", "bigl", "bigr"]);
// »\ « (za ⇒) ne vzame kvadratka: zapis varčuje s prostorom (j 3. 12. 2026)
const PRESLEDEK_TEX = { " ": 0, ";": 1, quad: 1, qquad: 2 };
// imena funkcij (\cos x) so navadne črke
const FUNKCIJE = new Set(["sin", "cos", "tan", "cot", "tg", "ctg", "sec", "csc", "arcsin", "arccos", "arctan", "sinh", "cosh", "tanh", "ln", "log", "lg", "exp", "lim", "min", "max", "det", "sgn"]);
const MNOZICE = { R: "ℝ", Z: "ℤ", N: "ℕ", Q: "ℚ", C: "ℂ" };

// TeX rezultata → seznam celic: { z } znak, { z, tes } vejica na črti med kvadratkoma (gor: stopinja v kotu), { pr } prazen kvadratek, { pod | nad: [celice] }, { ul: [števec, imenovalec] },
// { kor: [celice] }. null, kadar zapis ni v podmnožici (rezultat ostane v KaTeX).
export function celiceIzTex(tex) {
  let i = 0;
  const t = String(tex || "");
  const napaka = () => {
    throw new Error("tex");
  };
  const ukaz = () => {
    i++; // \
    if (/[A-Za-z]/.test(t[i] || "")) {
      const m = /^[A-Za-z]+/.exec(t.slice(i))[0];
      i += m.length;
      return m;
    }
    return t[i++] || napaka();
  };
  const skupina = () => {
    while (t[i] === " ") i++;
    if (t[i] !== "{") napaka();
    i++;
    const v = zaporedje("}");
    i++;
    return v;
  };
  const besedilo = () => {
    while (t[i] === " ") i++;
    if (t[i] !== "{") napaka();
    const k = t.indexOf("}", i);
    if (k < 0) napaka();
    const v = [...t.slice(i + 1, k)].map((z) => (z === " " ? { pr: 1 } : { z }));
    i = k + 1;
    return v;
  };
  // en člen za _ ali ^: skupina, ukaz ali en znak
  const clen = () => {
    while (t[i] === " ") i++;
    if (t[i] === "{") return skupina();
    if (t[i] === "\\") {
      const m = ukaz();
      if (ZNAKI_TEX[m]) return [{ z: ZNAKI_TEX[m] }];
      napaka();
    }
    if (i >= t.length) napaka();
    const z = t[i++];
    return [{ z: z === "-" ? "−" : z }];
  };
  function zaporedje(konec) {
    const out = [];
    while (i < t.length && t[i] !== konec) {
      const z = t[i];
      if (z === " ") {
        i++;
      } else if (z === "{") {
        // {,} je decimalna vejica
        out.push(...skupina());
      } else if (z === "}") {
        napaka();
      } else if (z === "_" || z === "^") {
        i++;
        const v = clen();
        // ^{\circ} je stopinja, ^{\prime} odvod: navaden znak (spodaj ob znaku pred njim)
        if (z === "^" && v.length && v.every((c) => /^′+$/.test(c.z || ""))) out.push({ z: v.map((c) => c.z).join("") });
        else if (z === "^" && v.length === 1 && v[0].z === "°") out.push(v[0]);
        else out.push(z === "_" ? { pod: v } : { nad: v });
      } else if (z === "\\") {
        const m = ukaz();
        // \quad loči dele rezultata (x₁ = 2,  x₂ = 3): tam se dolg zapis lahko prelomi v novo vrstico (lom)
        if (m in PRESLEDEK_TEX) for (let k = 0; k < PRESLEDEK_TEX[m]; k++) out.push(m === "quad" || m === "qquad" ? { pr: 1, lom: 1 } : { pr: 1 });
        else if (PRAZNO_TEX.has(m)) {
          // \left( → oklepaj ostane kot navaden znak
        } else if (ZNAKI_TEX[m]) out.push({ z: ZNAKI_TEX[m] });
        else if (FUNKCIJE.has(m)) {
          // sin x: prazen kvadratek pred argumentom brez oklepaja (sinx bi se bral kot s·i·n·x)
          out.push(...[...m].map((z) => ({ z })));
          if (!/^\s*(\(|\\left|\^|_|$)/.test(t.slice(i))) out.push({ pr: 1 });
        }
        else if (m === "frac" || m === "dfrac" || m === "tfrac") out.push({ ul: [skupina(), skupina()] });
        else if (m === "sqrt") {
          if (t[i] === "[") napaka();
          out.push({ kor: skupina() });
        } else if (m === "text" || m === "mathrm" || m === "textrm" || m === "operatorname") out.push(...besedilo());
        else if (m === "mathbb") {
          const v = besedilo();
          if (v.length !== 1 || !MNOZICE[v[0].z]) napaka();
          out.push({ z: MNOZICE[v[0].z] });
        } else if (m === "{" || m === "}" || m === "%" || m === "#") out.push({ z: m });
        else napaka();
      } else {
        i++;
        out.push({ z: z === "-" ? "−" : z === "*" ? "·" : z === "'" ? "′" : z });
      }
    }
    // decimalna vejica (in vejica za številom) na črti med kvadratkoma, kot v karo zvezku: ne vzame svojega kvadratka
    // stopinja v zgornjem kotu za številom
    for (let k = 1; k < out.length; k++) {
      if (out[k - 1].pr) continue;
      if (out[k].z === "," || out[k].z === ".") out[k] = { z: out[k].z, tes: 1 };
      else if (!out[k - 1].z || out[k - 1].tes) continue;
      else if (out[k].z === "°") out[k] = { z: "°", tes: 1, gor: 1 };
    }
    // odvod (f′, y″): črtica zgoraj desno ob znaku, brez svojega kvadratka (j 3. 12. 2026)
    for (let k = 1; k < out.length; k++) {
      if (!/^′+$/.test(out[k].z || "") || out[k].tes) continue;
      const prej = out[k - 1];
      if (prej.tes && prej.odv) (prej.z += out[k].z), out.splice(k--, 1);
      else if (prej.z && !prej.tes) out[k] = { z: out[k].z, tes: 1, gor: 1, odv: 1 };
    }
    // en znak v indeksu ali eksponentu (x₁, x²) ob znaku pred njim, brez svojega kvadratka, kot pišemo z roko
    for (let k = 1; k < out.length; k++) {
      const v = out[k].pod || out[k].nad;
      const prej = out[k - 1];
      // le med dvema navadnima znakoma: na koncu (ali pred presledkom) in pred širokim znakom (≈, ∈ …) ostane v
      // svojem kvadratku, da ne gre čez rob zapisa in se ne zaleti v znak
      const za = out[k + 1];
      const prostoZa = za?.z && !za.tes && !SIROKI.has(za.z) && !SIROKI_OZKO.has(za.z);
      if (v && v.length === 1 && v[0].z && !v[0].tes && prej.z && !prej.tes && prostoZa) out[k].ob = 1;
    }
    return out;
  }
  try {
    const v = zaporedje(null);
    return v.length ? v : null;
  } catch {
    return null;
  }
}

// Mere zapisa po kvadratkih za pisavo, visoko n kvadratkov kara: znak je širok en kvadratek (n ≤ 2) ali dva (n = 3),
// kot pišemo v karo zvezek; f: velikost pisave (Caveat), ozko: znak je ožji od višine (puščice, ≈ … dobijo dva).
// Pri enem kvadratku je pisava malo večja (kot učenčeva vrstica). pol: preprost ulomek v eni vrstici (števec in
// imenovalec vsak v enem kvadratku, črta na črti kara v sredini) pri dva kvadratka visoki vrstici (varčno s prostorom).
export function mereCelic(n, mreza = KARO) {
  const ch = n * mreza;
  const cw = Math.ceil(n / 2) * mreza;
  const f = n === 1 ? 1.5 * ch : Math.min(1.2 * ch, 2.2 * cw);
  return { cw, ch, f, ozko: f > 1.6 * cw, pol: n === 2 };
}
// Širši znaki (pisava KaTeX, Caveat jih nima) vzamejo dva kvadratka.
const SIROKI = new Set(["⇒", "⇔", "⇐", "→"]);
const SIROKI_OZKO = new Set(["≈", "∈", "∉", "±", "∓", "≤", "≥", "≠", "∪", "∩", "∅", "ℝ", "ℤ", "ℕ", "ℚ", "ℂ", "×", "…", "∖", "Δ", "∞"]);
const kvadratkov = (z, ozko) => (SIROKI.has(z) || (ozko && SIROKI_OZKO.has(z)) ? 2 : 1);

// Širina celic v kvadratkih (indeks in eksponent: pol kvadratka na znak, zaokroženo na cele kvadratke,
// ulomek širina daljšega dela, koren 1 + korenjenec).
export function sirinaCelic(v, ozko = false) {
  let w = 0;
  for (const c of v || []) {
    if (c.tes) continue;
    if (c.pr) w += 1;
    else if (c.z) w += kvadratkov(c.z, ozko);
    else if (c.ob) continue;
    else if (c.pod || c.nad) w += Math.max(1, Math.ceil(sirinaCelic(c.pod || c.nad, ozko) / 2));
    else if (c.ul) w += Math.max(sirinaCelic(c.ul[0], ozko), sirinaCelic(c.ul[1], ozko), 1);
    else if (c.kor) w += 1 + sirinaCelic(c.kor, ozko);
  }
  return w;
}
// Prelom dolgega zapisa v vrstice (kot v zvezku): deli med \quad gredo v vrstico, dokler je ta široka največ
// najvec kvadratkov; presledka na prelomu odpadeta. Del, daljši od vrstice, ostane cel (vrstica je širša).
export function vrsticeCelic(v, najvec, ozko = false) {
  const deli = [[]];
  for (const c of v) c.lom ? deli.push([]) : deli[deli.length - 1].push(c);
  const vrstice = [];
  for (const d of deli.filter((d) => d.length)) {
    const z = vrstice[vrstice.length - 1];
    if (z && sirinaCelic(z, ozko) + 1 + sirinaCelic(d, ozko) <= najvec) z.push({ pr: 1 }, ...d);
    else vrstice.push([...d]);
  }
  return vrstice;
}
// Najdaljši nedeljivi del zapisa (v kvadratkih): določa, ali zapis pri tej velikosti sploh gre v stolpec.
export const najdaljsiDel = (v, ozko = false) => Math.max(0, ...vrsticeCelic(v, 0, ozko).map((d) => sirinaCelic(d, ozko)));
export const imaUlomek = (v) => (v || []).some((c) => c.ul || (c.kor && imaUlomek(c.kor)) || ((c.pod || c.nad) && imaUlomek(c.pod || c.nad)));
// Ulomek gre v eno vrstico (mereCelic pol), ko sta števec in imenovalec iz samih znakov, presledkov, vejic ter
// eksponentov in indeksov iz znakov; koren ali ulomek v njem bi bil v pol vrstice previsok, zato ta ostane čez dve.
const preprosto = (v) => v.every((c) => c.pr || c.z || ((c.pod || c.nad) && preprosto(c.pod || c.nad)));
const vEni = (c, pol) => pol && preprosto(c.ul[0]) && preprosto(c.ul[1]);
// Ali je v zapisu ulomek čez dve vrstici kara (v eksponentu ali indeksu je s pol pisave visok le eno vrstico).
const visokUlomek = (v, pol) => v.some((c) => (c.ul && !vEni(c, pol)) || (c.kor && visokUlomek(c.kor, pol)));

function htmlCelic(v, esc, ozko, pol = false) {
  return v
    .map((c) => {
      if (c.pr) return '<span class="zv-c"></span>';
      if (c.tes) return `<span class="zv-c-tes${c.gor ? " zv-c-gor" : ""}${c.odv ? " zv-c-odv" : ""}">${esc(c.z)}</span>`;
      // pri enem kvadratku (ne ozko) gre ≈, ∈, ± … manjši v en kvadratek, da zapis ni raztegnjen
      if (c.z && !ozko && SIROKI_OZKO.has(c.z)) return `<span class="zv-c zv-c-sim">${esc(c.z)}</span>`;
      if (c.z) return kvadratkov(c.z, ozko) === 2 ? `<span class="zv-c" style="--k:2">${esc(c.z)}</span>` : `<span class="zv-c">${esc(c.z)}</span>`;
      if (c.pod || c.nad) {
        const w = Math.max(1, Math.ceil(sirinaCelic(c.pod || c.nad, ozko) / 2));
        return `<span class="zv-c-${c.pod ? "pod" : "nad"}${c.ob ? " zv-c-ob" : ""}" style="--n:${w}">${htmlCelic(c.pod || c.nad, esc, ozko, pol)}</span>`;
      }
      if (c.ul) {
        const w = Math.max(sirinaCelic(c.ul[0], ozko), sirinaCelic(c.ul[1], ozko), 1);
        return `<span class="zv-c-ul${vEni(c, pol) ? " zv-c-ul-pol" : ""}" style="--n:${w}"><span>${htmlCelic(c.ul[0], esc, ozko, pol)}</span><span>${htmlCelic(c.ul[1], esc, ozko, pol)}</span></span>`;
      }
      // koren narisan kot z roko: kljukica v enem kvadratku, od dna vrstice do črte nad korenjencem
      if (c.kor) return `${KLJUKICA}<span class="zv-c-kor">${htmlCelic(c.kor, esc, ozko, pol)}</span>`;
      return "";
    })
    .join("");
}
const KLJUKICA = '<span class="zv-c zv-c-koren" aria-hidden="true"><svg viewBox="0 0 10 20" preserveAspectRatio="none"><path d="M2.2 12.6 L4.2 11.4 L6.2 19 L10 0.6" /></svg></span>';
const escHtml = (x) => String(x).replace(/[&<>"]/g, (z) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[z]);

// Desni rob, do katerega se prelomi zapis z levim robom x: rob stolpca papirja (karo: delitev, dva stolpca: sredina,
// milimetrski in koordinatni: rob strani), kot laso.js rezultatNaCrto (rob 12).
// W: širina strani (funkcija 30: velikost strani)
export const robRacuna = (x, predloga, W = FORMATI.a4[0]) => stolpec({ x0: x + 1, x1: x + 1 }, predloga, { W }).x1 - 12;

// Rezultat računa v element (KaTeX, zelena barva iz CSS .zv-predmet).
// mreza > 0 (karo strani): zapis po kvadratkih (celiceIzTex); drugače ali za zapis zunaj podmnožice KaTeX v pisavi roke.
// mere: [W, H] strani, na kateri je zapis (funkcija 30)
export async function izrisiRacun(el, p, { izrisiTex, multText, mreza = 0, vars = {}, predloga = "karo", mere: [STRAN_W, STRAN_H] = FORMATI.a4 }) {
  const r = await izracunaj(p.vnos, { comma: p.c !== 0, rad: p.k === 1, multText, vars });
  naloziPisavoRoke();
  let celice = mreza > 0 && r.rez ? celiceIzTex(r.rez) : null;
  // n kvadratkov visoka pisava (laso.js rezultatNaCrto: v = 0,9·n·mreza); vrstica zapisa leži med črtama kara
  // (crta − ch, crta), ulomek s črto na spodnji črti vrstice. Dolg zapis se prelomi v vrstice do roba stolpca
  // (delitev strani); kar tudi tako ne gre na stran, ostane v KaTeX.
  const n = Math.max(1, Math.min(3, Math.round((p.v || 18) / (0.9 * (mreza || 1)))));
  // ulomek pri treh kvadratkih bi bil čez šest; pri dveh je v eni vrstici (mereCelic pol), kot pišemo (tudi po urejanju)
  const m = mereCelic(n === 3 && celice && imaUlomek(celice) ? 2 : n, mreza);
  const x = p.x || 0;
  const rob = robRacuna(x, predloga, STRAN_W);
  const vrstice = celice ? vrsticeCelic(celice, Math.max(1, Math.floor((rob - x) / m.cw)), m.ozko) : null;
  const sirina = vrstice ? Math.max(...vrstice.map((v) => sirinaCelic(v, m.ozko))) * m.cw : 0;
  if (celice && (!vrstice.length || x + sirina > STRAN_W + 1)) celice = null;
  if (celice) {
    let crta = Math.round((p.y + 2 + 0.32 * (p.v || 18)) / mreza) * mreza;
    // mere v em pisave (zvezek.css .zv-c: var(--cw) × var(--ch)), da eksponent in indeks s pol pisave dobita pol
    // kvadratka. Vsaka vrstica leži med črtama kara, z visokim ulomkom čez dve.
    el.style.fontSize = `${m.f.toFixed(2)}px`;
    el.style.width = `${sirina}px`;
    el.classList.add("zv-celice");
    const em = (v) => `${(v / m.f).toFixed(4)}em`;
    const vrh = crta - m.ch;
    const vrste = [];
    let dno = vrh;
    for (const v of vrstice) {
      // ulomek čez dve vrstici kara, razen preprostega v dva kvadratka visoki vrstici (mereCelic pol)
      const ul = visokUlomek(v, m.pol);
      // nova vrstica pod prejšnjo; pri enem kvadratku visoki pisavi en kvadratek razmika (kot v zvezku)
      if (vrste.length) crta = dno + m.ch + (m.pol ? 0 : mreza);
      const h = ul ? 2 * m.ch : m.ch;
      const zgoraj = (ul ? crta : crta - m.ch / 2) - h / 2;
      vrste.push({ v, zgoraj });
      dno = zgoraj + h;
    }
    // prelomljen zapis ostane na strani: pri dnu strani se ves dvigne za cele kvadratke
    const gor = Math.min(vrh, Math.max(0, Math.ceil((dno - STRAN_H) / mreza) * mreza));
    for (const r of vrste) r.zgoraj -= gor;
    const vrh0 = vrh - gor;
    // element je visok kot vse vrstice; stran.js ga sredini na p.y (translateY(−50 %)), zato so vrstice postavljene
    // od njegovega zgornjega roba (p.y − višina / 2)
    const visina = dno - vrh;
    el.style.height = `${visina}px`;
    const html = vrste
      .map(({ v, zgoraj }) => `<span class="zv-celice-v" style="--cw:${em(m.cw)};--ch:${em(m.ch)};top:${(zgoraj - (p.y - visina / 2)).toFixed(2)}px">${htmlCelic(v, escHtml, m.ozko, m.pol)}</span>`)
      .join("");
    // vidni pas v točkah strani (stran.js vPredmetu, radirka in laso): vse vrstice zapisa
    el.dataset.vrh = String(vrh0);
    el.dataset.vis = String(visina);
    el.dataset.ch = String(m.ch);
    el.innerHTML = html;
    el.dataset.ok = "1";
    return r;
  }
  el.style.width = "";
  el.style.height = "";
  el.classList.remove("zv-celice");
  delete el.dataset.vrh;
  delete el.dataset.vis;
  delete el.dataset.ch;
  el.style.fontSize = `${p.v || 24}px`;
  // stopinje kot znak »°« (pisava roke ga ima), ne nadpisan krožec \circ, ki se v pisavi roke zlije s števko
  el.innerHTML = r.rez ? izrisiTex(r.rez.replace(/\^\s*(?:\{\s*\\circ\s*\}|\\circ)/g, "\\degree ")) : `<span class="zv-predmet-napaka">?</span>`;
  el.dataset.ok = r.rez ? "1" : "0";
  return r;
}

// Natisnjen zapis (funkcija 31) v element: zapis (ne rezultat) v KaTeX, barva črnila iz CSS (--zv-tisk, zvezek.js).
// Velikost p.v; zapis, ki bi segel čez rob svojega stolpca (delitev strani, robRacuna) ali strani, se pomanjša (do
// tretjine), da ostane v njem; izmeri se znova, ko se naložijo pisave KaTeX. Navadno besedilo (besede brez računa)
// ostane besedilo, ne produkt poševnih črk. mere: [W, H] strani. Vrne { tex } ali null (»?«, vnos ostane za bralnik).
export const ROB_TISKA = 8;
export const besediloTiska = (vnos) => /^[\p{L}][\p{L}\s,.!?:'-]*$/u.test(String(vnos).trim()) && /\p{L}{4,}/u.test(vnos);
export async function izrisiTisk(el, p, { izrisiTex, mere: [STRAN_W] = FORMATI.a4, predloga = "karo" }) {
  el.style.fontSize = `${p.v}px`;
  let tex = "";
  if (besediloTiska(p.vnos)) tex = `\\text{${String(p.vnos).trim().replace(/\s+/g, " ")}}`;
  else tex = (await izracunaj(p.vnos, { comma: p.c !== 0, rad: p.k === 1, zaTex: true }).catch(() => null))?.tex || "";
  if (!tex) {
    el.innerHTML = `<span class="zv-predmet-napaka">?</span>`;
    el.dataset.ok = "0";
    return null;
  }
  el.innerHTML = izrisiTex(tex);
  el.dataset.ok = "1";
  const x = p.x || 0;
  const prostor = Math.min(STRAN_W - ROB_TISKA, x < robRacuna(x, predloga, STRAN_W) ? robRacuna(x, predloga, STRAN_W) + 12 : STRAN_W) - x;
  // širina brez povečave pogleda (offsetWidth ne upošteva transform: scale)
  const prilagodi = () => {
    if (!el.isConnected) return;
    el.style.fontSize = `${p.v}px`;
    const w = el.offsetWidth;
    if (w > prostor && prostor > 0) el.style.fontSize = `${Math.max(p.v / 3, (p.v * prostor) / w).toFixed(2)}px`;
  };
  prilagodi();
  globalThis.document?.fonts?.ready?.then(prilagodi);
  return { tex };
}

// --- pisava roke (j 2. 12. 2026: »vse naj bo kot napisano z roko v zvezek«; grafi in osi natančni, »le pisava ročna«) ---

// Pisava roke (Caveat, OFL, paket @fontsource-variable/caveat, streže se pod /vendor/caveat/); manjkajoči znaki
// (≈, ∈, π, ∅ …) iz pisave KaTeX.
export const PISAVA_ROKE = "'Caveat Variable', 'KaTeX_Main', 'Bradley Hand', cursive";
let pisavaRoke = null;
export function naloziPisavoRoke() {
  if (typeof document === "undefined") return Promise.resolve();
  return (pisavaRoke ||= (async () => {
    const cakaj = (ms) => new Promise((ok) => setTimeout(ok, ms));
    let l = document.querySelector('link[data-font="caveat"]');
    // ponovni poskus: slog, ki se ni naložil (brez povezave), zamenjaj z novim (brskalnik ga sicer ne zahteva znova)
    if (l && !l.sheet) (l.remove(), (l = null));
    if (!l) {
      l = document.createElement("link");
      l.rel = "stylesheet";
      l.href = "vendor/caveat/index.css";
      l.dataset.font = "caveat";
      document.head.append(l);
    }
    // fonts.load najde pisavo šele, ko so pravila @font-face prebrana: najprej počakaj na slog (največ 2,5 s)
    if (!l.sheet) await Promise.race([new Promise((ok) => (l.addEventListener("load", ok, { once: true }), l.addEventListener("error", ok, { once: true }))), cakaj(2500)]);
    const nalozene = await Promise.race([document.fonts?.load("600 20px 'Caveat Variable'", "0123456789,−xy") ?? [], cakaj(2500).then(() => [])]);
    // brez pisave (brez povezave) graf vseeno nastane s pisavo naprave; ob naslednjem izrisu poskusi znova
    if (!nalozene?.length) pisavaRoke = null;
  })().catch(() => {
    pisavaRoke = null;
  }));
}

// Oznake osi grafa (pišemo jih sami z roko, kalkulator jih ne): vsak drugi kvadratek kara (mreza) oziroma
// lep korak ≥ 45 točk brez kara. Vrne { ax, ay (osi na sliki, null zunaj), x: [{ v, px }], y: [{ v, py }], dx, dy (decimalke) }.
export function oznakeOsi(v, { w, h, mreza = 0 }) {
  const lepo = (a) => {
    const e = 10 ** Math.floor(Math.log10(a));
    for (const m of [1, 2, 5, 10]) if (m * e >= a * (1 - 1e-9)) return m * e;
    return 10 * e;
  };
  const korak = (raz, n) => (mreza > 0 ? 2 * ((raz * mreza) / n) : lepo((raz / n) * 45));
  const sx = korak(v.xmax - v.xmin, w), sy = korak(v.ymax - v.ymin, h);
  const X = (x) => ((x - v.xmin) / (v.xmax - v.xmin)) * w;
  const Y = (y) => h - ((y - v.ymin) / (v.ymax - v.ymin)) * h;
  const ax = X(0) >= 0 && X(0) <= w ? X(0) : null;
  const ay = Y(0) >= 0 && Y(0) <= h ? Y(0) : null;
  const dec = (st) => Math.max(0, -Math.floor(Math.log10(st) + 1e-9));
  const x = [], y = [];
  for (let k = Math.ceil(v.xmin / sx - 1e-9); k <= Math.floor(v.xmax / sx + 1e-9); k++) {
    const px = X(k * sx);
    if (k !== 0 && px >= 10 && px <= w - 14) x.push({ v: Number((k * sx).toPrecision(12)), px });
  }
  for (let k = Math.ceil(v.ymin / sy - 1e-9); k <= Math.floor(v.ymax / sy + 1e-9); k++) {
    const py = Y(k * sy);
    if (k !== 0 && py >= 14 && py <= h - 10) y.push({ v: Number((k * sy).toPrecision(12)), py });
  }
  return { ax, ay, x, y, dx: dec(sx), dy: dec(sy) };
}

// Posebne točke vseh krivulj (javni GraphView.computePois kalkulatorja, ena krivulja naenkrat), vsaka točka enkrat.
function tockeGrafa(view, model, krivulje) {
  const vse = [];
  try {
    for (const [ci, o] of krivulje.slice(0, 10).entries()) {
      view.selected = o.id;
      try {
        view.computePois(model.items);
      } catch {
        continue;
      }
      for (const t of view.pois || []) {
        const px = view.X(t.x), py = view.Y(t.y);
        if (!Number.isFinite(px) || !Number.isFinite(py) || vse.some((q) => Math.abs(q.px - px) < 2 && Math.abs(q.py - py) < 2)) continue;
        vse.push({ ci, x: t.x, y: t.y, px, py, types: t.types || [t.type] });
      }
    }
  } finally {
    view.selected = null;
    view.pois = [];
  }
  return kljuciTock(vse);
}

// Označena točka: pika in koordinate s pisavo roke, nad desno od točke (ob robu na drugo stran).
export const zapisTocke = (x, y, { c = 1, stopinje = false } = {}) => {
  const f = (n) => {
    const v = Math.round(n * 100) / 100 || 0;
    return String(v).replace(".", c !== 0 ? "," : ".").replace(/^-/, "−");
  };
  return `(${f(x)}${stopinje ? "°" : ""}${c !== 0 ? "; " : ", "}${f(y)})`;
};
// Koliko točk slike pod pravokotnikom (v točkah grafa) že ni prazen papir (slika: ena getImageData celega platna).
function crnilo(slika, k, x, y, w, h) {
  if (!slika) return 0;
  const x0 = Math.max(0, Math.round(x * k)), y0 = Math.max(0, Math.round(y * k));
  const x1 = Math.min(slika.width, Math.round((x + w) * k)), y1 = Math.min(slika.height, Math.round((y + h) * k));
  let n = 0;
  for (let yy = y0; yy < y1; yy++) for (let xx = x0; xx < x1; xx++) if (slika.data[(yy * slika.width + xx) * 4 + 3] > 40) n++;
  return n;
}
function risiOznakeTock(g, tocke, p, { stopinje = false, k = 1 } = {}) {
  if (!tocke.length) return;
  let slika = null;
  try {
    slika = g.getImageData(0, 0, g.canvas.width, g.canvas.height);
  } catch {}
  g.save();
  g.fillStyle = OSI;
  g.font = `600 16px ${PISAVA_ROKE}`;
  g.textBaseline = "middle";
  for (const t of tocke) {
    g.beginPath();
    g.arc(t.px, t.py, 3.6, 0, 2 * Math.PI);
    g.fill();
    const besedilo = zapisTocke(t.x, t.y, { c: p.c, stopinje });
    const w = g.measureText(besedilo).width;
    // mesto zapisa: kjer je na sliki najmanj črnila (krivulja, osi, številke, druge oznake), kot bi pisal na prazno
    const mesta = [[7, -13], [-7 - w, -13], [7, 14], [-7 - w, 14], [-w / 2, -16], [-w / 2, 17]]
      .map(([dx, dy]) => [Math.min(Math.max(2, t.px + dx), p.w - w - 2), Math.min(Math.max(9, t.py + dy), p.h - 9)])
      .map(([x, y]) => [x, y, crnilo(slika, k, x, y - 8, w, 16)]);
    const [x, y] = mesta.reduce((a, b) => (b[2] < a[2] ? b : a));
    g.textAlign = "left";
    g.save();
    g.lineWidth = 3.5;
    g.lineJoin = "round";
    g.strokeStyle = "#fffefb";
    g.strokeText(besedilo, x, y);
    g.restore();
    g.fillText(besedilo, x, y);
  }
  g.restore();
}

// Oznake osi s pisavo roke v kontekst grafa (koordinate predmeta, transformacija že nastavljena).
function pisiOznake(g, v, p, mreza, { stopinje = false } = {}) {
  const o = oznakeOsi(v, { w: p.w, h: p.h, mreza });
  const fmtX = (n, d) => fmt(n, d) + (stopinje ? "°" : "");
  const fmt = (n, d) => n.toFixed(d).replace(".", p.c !== 0 ? "," : ".").replace(/^-/, "−");
  g.save();
  g.fillStyle = OSI;
  g.strokeStyle = OSI;
  g.lineWidth = 1.4;
  g.lineCap = "round";
  g.font = `600 17px ${PISAVA_ROKE}`;
  // številke z robom barve papirja (krivulja ne gre čeznje), kot bi jih napisal na prazno mesto
  const pisi = (t, x, y) => {
    g.save();
    g.lineWidth = 3.5;
    g.lineJoin = "round";
    g.strokeStyle = "#fffefb";
    g.strokeText(t, x, y);
    g.restore();
    g.fillText(t, x, y);
  };
  const ay = o.ay ?? p.h - 1, ax = o.ax ?? 1;
  const pod = ay + 20 > p.h - 2 ? ay - 7 : ay + 15;
  g.textAlign = "center";
  g.textBaseline = "middle";
  // vsaka druga oznaka, če bi se sosednji dotikali (»−360°−270°«); črtice ostanejo na vseh
  const sirX = Math.max(...o.x.map((t) => g.measureText(fmtX(t.v, o.dx)).width), 0);
  const korakX = o.x.length > 1 && o.x[1].px - o.x[0].px < sirX + 6 ? 2 : 1;
  for (const t of o.x) {
    if (Math.round(t.v / (o.x[1]?.v - o.x[0]?.v || 1)) % korakX === 0) pisi(fmtX(t.v, o.dx), t.px, pod);
    if (o.ay != null) (g.beginPath(), g.moveTo(t.px, ay - 3.5), g.lineTo(t.px, ay + 3.5), g.stroke());
  }
  const levo = ax - 7 < 16;
  g.textAlign = levo ? "left" : "right";
  for (const t of o.y) {
    pisi(fmt(t.v, o.dy), levo ? ax + 7 : ax - 7, t.py);
    if (o.ax != null) (g.beginPath(), g.moveTo(ax - 3.5, t.py), g.lineTo(ax + 3.5, t.py), g.stroke());
  }
  if (o.ax != null && o.ay != null) levo ? ((g.textAlign = "left"), pisi("0", ax + 6, pod)) : ((g.textAlign = "right"), pisi("0", ax - 6, pod));
  g.font = `italic 600 20px ${PISAVA_ROKE}`;
  if (o.ay != null) (g.textAlign = "right", pisi("x", p.w - 6, Math.max(11, ay - 13)));
  // »y« na drugi strani osi kot številke osi y (da se ne prekrivata)
  if (o.ax != null) levo ? ((g.textAlign = "right"), pisi("y", Math.max(12, ax - 8), 10)) : ((g.textAlign = "left"), pisi("y", Math.min(p.w - 12, ax + 10), 10));
  g.restore();
}

// Okno za kotne funkcije: x ∈ [−P, P], y iz vrednosti krivulj na tem intervalu (brez skokov tan: 5.–95. percentil),
// z osjo x, kadar je blizu, in 15 % prostora (prileganje kalkulatorja s podano osjo x ohrani razmerje osi in sin x stisne v črto).
export function oknoPeriode(model, P) {
  const ys = [];
  for (const o of model?.items || []) {
    if (o.kind !== "y" || typeof o.fn !== "function") continue;
    for (let i = 0; i <= 400; i++) {
      let y;
      try {
        y = o.fn(-P + (2 * P * i) / 400);
      } catch {
        continue;
      }
      if (Number.isFinite(y)) ys.push(y);
    }
  }
  ys.sort((a, b) => a - b);
  const q = (t) => ys[Math.min(ys.length - 1, Math.max(0, Math.round(t * (ys.length - 1))))];
  if (!ys.length) ys.push(0);
  let [y0, y1] = ys.length > 40 ? [q(0.05), q(0.95)] : [ys[0], ys[ys.length - 1]];
  // os x v oknu, če je blizu (ne pa pri y = 100 + sin x: val bi bil ravna črta)
  if (y0 > 0 && y0 <= y1 - y0) y0 = 0;
  if (y1 < 0 && -y1 <= y1 - y0) y1 = 0;
  if (!(y1 > y0)) [y0, y1] = [y0 - 1, y1 + 1];
  const rob = 0.15 * (y1 - y0);
  return { xmin: -P, xmax: P, ymin: y0 - rob, ymax: y1 + rob };
}

let grafika = null;
const naloziGrafiko = () =>
  (grafika ||= Promise.all([import("../graph/plot.js"), import("../graph/model.js"), import("../graph/okno.js"), import("../graph/sci-info.js")]).catch((e) => {
    grafika = null;
    throw e;
  }));

// Stanje in model kalkulatorja grafov za izračun r (izracunaj) predmeta p: krivulje r.graf, pred njimi spremenljivke
// s strani in parametri drsnika; P = perioda kotnih funkcij (0, če je ni).
async function modelGrafa(r, p, vars) {
  const [, { buildModel, emptyState, newId }, , { periodOf }] = await naloziGrafiko();
  const state = emptyState();
  // spremenljivke s strani (a = 5) kot vrednosti v kalkulatorju grafov, pred krivuljami; le ko jih graf rabi.
  // r in θ sta v kalkulatorju grafov polarni koordinati (»r = 5« bi narisal krožnico): ne kot vrednosti.
  const def = Object.entries({ ...(r.spremenljivke ? vars : {}), ...(r.parametri || {}) }).filter(([ime]) => ime !== "r" && ime !== "θ").map(([ime, v]) => ({ id: newId(), type: "expr", text: `${ime}=${stevilka(v, p.c !== 0)}`, color: 2 }));
  const krivulje = r.graf.map((text) => ({ id: newId(), type: "expr", text, color: 2 }));
  state.items = [...def, ...krivulje];
  state.settings.deg = p.k !== 1; // isti koti kot pri računu (sin(x) = 1/2: presečišča pri 30° in 150°)
  state.settings.grid = false; // mreža je karo strani
  // številke in imeni osi napišemo sami s pisavo roke (pisiOznake)
  state.settings.numbers = false;
  state.settings.xLabel = "";
  state.settings.yLabel = "";
  const model = buildModel(state, { comma: p.c !== 0 });
  // kotne funkcije: os x čez dve periodi [−P, P] (kot podatki kalkulatorja), da je oblika krivulje prava
  // (sin x v stopinjah na [−40°, 40°] je skoraj premica)
  const P = Math.max(0, ...r.graf.map((t) => {
    try {
      return periodOf(t.replace(/^\s*y\s*=\s*/, ""), { deg: p.k !== 1, vars: { ...vars, ...(r.parametri || {}) } }) || 0;
    } catch {
      return 0;
    }
  }));
  return { state, krivulje, model, P };
}

// --- tabela vrednosti (ideja 8) ---
// { vrsta: "tabela", id, x, y, w, h, vnos, c, k?, xs, s0? } levi zgornji kot; s0 = širina prvega stolpca; xs = vrednosti x (2–MAX_STOLPCEV), y se
// izračunajo ob vsakem izrisu iz vnosa (prva krivulja y = f(x)), kot pri grafu.
export const MAX_STOLPCEV = 9;
export function cistiXs(xs) {
  if (!Array.isArray(xs) || xs.length < 2 || xs.length > MAX_STOLPCEV || !xs.every((v) => stevilo(v, -1e6, 1e6))) return null;
  return xs.map((v) => Math.round(v * 1e4) / 1e4);
}
// Vrednosti x za tabelo: oznake osi x okna, ki bi ga izbral graf (lepi koraki okoli ničel in temena), z 0, do 9.
export function izbiraXs(okno, { w = GRAF_W, h = GRAF_H } = {}) {
  if (!okno || !(okno.xmax > okno.xmin)) return [-3, -2, -1, 0, 1, 2, 3];
  const o = oznakeOsi(okno, { w, h });
  const vse = [...new Set([...o.x.map((t) => t.v), ...(okno.xmin <= 0 && okno.xmax >= 0 ? [0] : [])])].sort((a, b) => a - b);
  if (vse.length < 2) return [-3, -2, -1, 0, 1, 2, 3];
  const s = Math.min(...vse.slice(1).map((v, k) => v - vse[k]));
  let m = 1;
  const izbor = () => vse.filter((v) => Math.abs(Math.round(v / (s * m)) * s * m - v) < s * 1e-6);
  while (izbor().length > MAX_STOLPCEV) m++;
  return izbor().map((v) => Number(v.toPrecision(12)));
}
// Vrednosti tabele za vnos: { xs, ys (null = ni definirano), ime ("y" ali »f(x)«), stopinje, parametri } ali null.
export async function tabelaVrednosti(vnos, { comma = true, rad = false, vars = {}, par = {}, xs = null } = {}) {
  const r = await izracunaj(vnos, { comma, rad, vars, par: par || {} });
  if (!r.tabela) return null;
  const p = { c: comma ? 1 : 0, ...(rad ? { k: 1 } : {}) };
  const { model, krivulje, P } = await modelGrafa(r, p, vars);
  const [, { toNum }, { fitModelView }] = await naloziGrafiko();
  const ids = new Set(krivulje.map((k) => k.id));
  const o = model.items.find((x) => ids.has(x.id) && x.fn && (x.kind === "y" || (x.kind === "func" && x.plot === "y")));
  if (!o) return null;
  if (!xs && P > 0 && !rad) {
    // kotne funkcije v stopinjah: ena perioda od 0° v lepih korakih (sin x: 0°, 45°, …, 360°; tan x: 0°, 30°, …, 180°)
    // korak deli periodo (sin 5x: P = 72°, korak 9°), da je perioda cela
    const korak = [15, 30, 45, 60, 90, 180].find((d) => Math.abs(P / d - Math.round(P / d)) < 1e-9 && P / d + 1 <= MAX_STOLPCEV) || P / 8;
    xs = Array.from({ length: Math.floor(P / korak + 1e-9) + 1 }, (_, i) => i * korak);
  }
  if (!xs) {
    let okno = null;
    try {
      okno = fitModelView(model, { W: GRAF_W, H: GRAF_H, ...(P > 0 ? { fixed: oknoPeriode(model, P) } : {}) });
    } catch {}
    xs = izbiraXs(okno);
  }
  const ys = xs.map((x) => {
    try {
      const v = toNum(o.fn(x));
      return Number.isFinite(v) ? v : null;
    } catch {
      return null;
    }
  });
  const f = /^\s*([a-zA-Z])\s*\(\s*x\s*\)\s*=/.exec(vnos);
  return { xs, ys, ime: f ? `${f[1]}(x)` : "y", stopinje: P > 0 && !rad };
}
// Lastnosti pravega grafa za Preveri mojo skico (ideja 9): ničle, presečišče z osjo y, ekstremi v oknu, ki bi ga izbral
// graf, in smer na robovih okna; besedilo za model (pike, decimalna pika). null, ko zapis ni funkcija y = f(x).
// Lastnosti pravega grafa za »Preveri mojo skico« (ideja 9): besedilo za model (vrstice s stalnimi začetki, strežnik
// server/zvezek.js VRSTICE_LASTNOSTI sprejme le te). Ničle, ekstremi in asimptote v oknu grafa in, pri neperiodičnih
// funkcijah, na x od −1000 do 1000 (x²/1000 − 3, (x − 300)²); definicijsko območje in ničle na njegovem robu (√x pri 0);
// presečišče z osjo y iz f(0), ne iz okna. Pri radianih x v večkratnikih π, pri stopinjah z °.
const OBSEG_LASTNOSTI = 1000;
const MAX_TOCK_LASTNOSTI = 5;
export async function lastnostiGrafa(vnos, { rad = false, vars = {} } = {}) {
  const r = await izracunaj(vnos, { comma: false, rad, vars, par: {} });
  if (!r.tabela) return null;
  const { model, krivulje, P } = await modelGrafa(r, { c: 0, ...(rad ? { k: 1 } : {}) }, vars);
  const [, { toNum, specialPoints }, { fitModelView }] = await naloziGrafiko();
  const ids = new Set(krivulje.map((k) => k.id));
  const o = model.items.find((x) => ids.has(x.id) && x.fn && (x.kind === "y" || (x.kind === "func" && x.plot === "y")));
  if (!o) return null;
  let okno = null;
  try {
    okno = fitModelView(model, { W: GRAF_W, H: GRAF_H, ...(P > 0 ? { fixed: oknoPeriode(model, P) } : {}) });
  } catch {}
  const [a, b] = okno ? [okno.xmin, okno.xmax] : [-5, 5];
  const f = (x) => {
    try {
      return toNum(o.fn(x));
    } catch {
      return NaN;
    }
  };
  // 2 decimalki, majhne vrednosti na 2 mestni števki (1/(x + 500) pri 0 ni »0«); ostanki zaokroževanja (tan π) so 0
  const st = (v) => (Math.abs(v) >= 1e-9 && Math.abs(v) < 0.005 ? String(Number(v.toPrecision(2))) : String(Math.round(v * 100) / 100 || 0));
  const zPi = (x) => {
    const k = x / Math.PI;
    const d = [1, 2, 3, 4, 6].find((d) => Math.abs(k * d - Math.round(k * d)) < 1e-6);
    if (!d) return st(x);
    const n = Math.round(k * d);
    return n === 0 ? "0" : `${n === 1 ? "" : n === -1 ? "-" : n}π${d > 1 ? "/" + d : ""}`;
  };
  // kotne funkcije tudi brez periode (x sin x): x v stopinjah z °, v radianih v večkratnikih π
  const kotne = P > 0 || /\b(sin|cos|tan|tg|cot|ctg|sec|csc)\b/.test(r.graf[0]);
  const zx = (x) => (kotne ? (rad ? zPi(x) : st(x) + "°") : st(x));
  const tocka = (p) => `(${zx(p.x)}, ${st(p.y)})`;
  // obseg: pri periodičnih ena perioda (okno), sicer tudi daleč zunaj okna
  const [A, B] = P > 0 ? [a, b] : [Math.min(a, -OBSEG_LASTNOSTI), Math.max(b, OBSEG_LASTNOSTI)];
  const N = P > 0 ? 800 : 8000, h = (B - A) / N;
  const xs = Array.from({ length: N + 1 }, (_, i) => A + i * h);
  const ys = xs.map(f);
  // podkoračitev (e^(−x²) je pri |x| > 27 točno 0): taki vzorci niso ničle; specialPoints jih ne vidi (sicer tisoče »ničel«)
  const podkoracitev = ys.map((y, i) => y === 0 && ys[i - 1] === 0 && ys[i + 1] === 0);
  const fnBrez = (x) => {
    const i = Math.round((x - A) / h);
    return podkoracitev[i] && Math.abs(A + i * h - x) < 1e-9 * h ? NaN : o.fn(x);
  };
  let tocke = [];
  try {
    tocke = specialPoints(o.fn, a, b, 800).filter((p) => p.type !== "yint");
  } catch {}
  // hitro nihajoče (sin x² na ±1000) brez iskanja zunaj okna: tisoče točk bi bilo počasnih in modelu nekoristnih
  let nihanj = 0;
  for (let i = 1; i <= N && nihanj <= 100; i++) if (Number.isFinite(ys[i]) && Number.isFinite(ys[i - 1]) && ys[i] < 0 !== ys[i - 1] < 0) nihanj++;
  if (P <= 0 && nihanj <= 100) {
    try {
      tocke = tocke.concat(specialPoints(fnBrez, A, B, N).filter((p) => p.type !== "yint" && (p.x < a || p.x > b)));
    } catch {}
  }
  const def = (y) => !Number.isNaN(y);
  // velika vrednost ali NaN tik ob polu (kalkulator pri tan x blizu π/2 vrne NaN)
  const velika = (v) => !(Math.abs(v) <= 1e6);
  // rob definicijskega območja med sosednjima vzorcema: točka na definirani strani, zaokrožena, če je tam definirana
  const rob = (x0, x1) => {
    const d0 = def(f(x0));
    for (let k = 0; k < 80; k++) {
      const m = (x0 + x1) / 2;
      if (def(f(m)) === d0) x0 = m;
      else x1 = m;
    }
    const e = d0 ? x0 : x1, er = Math.round(e * 1e6) / 1e6, s = d0 ? -1 : 1; // s: smer v definirano stran
    const yr = f(er);
    // rob je v območju (√x pri 0; ln x pri 0 da −∞: pol)
    if (def(yr)) return { x: er, vkljucen: Number.isFinite(yr), asimptota: !Number.isFinite(yr), nicla: Math.abs(yr) < 1e-9 };
    // rob ni v območju: pol, če vrednosti proti robu hitro rastejo (tan 90°)
    const blizu = f(e), dlje = f(e + s * 1e-3 * (1 + Math.abs(e)));
    return { x: Math.abs(er - e) < 1e-6 ? er : e, vkljucen: false, asimptota: Math.abs(blizu) > 20 && Math.abs(blizu) > 3 * Math.abs(dlje), nicla: false };
  };
  // pol: |f| proti točki hitro raste (1/x², ln|x|), ne le velika vrednost (−x² + 1000)
  const jePol = (m) => {
    const v = f(m), d = 1e-3 * (1 + Math.abs(m));
    if (!def(v) || !Number.isFinite(v)) return true;
    const ob = Math.max(Math.abs(f(m - d)), Math.abs(f(m + d)));
    return Math.abs(v) > 20 && (Math.abs(v) > 3 * ob || !(ob <= 1e6));
  };
  const asimptote = [];
  const dodajAsimptoto = (x) => {
    if (!asimptote.some((q) => Math.abs(q - x) < h)) asimptote.push(x);
  };
  const dodajNiclo = (x) => {
    if (!tocke.some((p) => p.type === "root" && Math.abs(p.x - x) < h)) tocke.push({ x, y: 0, type: "root" });
  };
  const deli = [];
  let zacetek = null;
  let iskanjPolov = 0; // hitro nihajoče funkcije (sin x² na ±1000) imajo tisoče vrhov: največ 40 iskanj
  for (let i = 0; i <= N; i++) {
    const y = ys[i];
    if (def(y) && zacetek === null) zacetek = i === 0 ? { x: -Infinity } : rob(xs[i - 1], xs[i]);
    if (def(y) && (i === N || !def(ys[i + 1]))) {
      deli.push([zacetek, i === N ? { x: Infinity } : rob(xs[i], xs[i + 1])]);
      zacetek = null;
    }
    // pol znotraj definiranega dela: neskončen osamljen vzorec (1/x pri 0) ali skok čez os z velikimi vrednostmi
    if (i > 0 && i < N && !Number.isFinite(y) && def(y) && Number.isFinite(ys[i - 1]) && Number.isFinite(ys[i + 1])) dodajAsimptoto(xs[i]);
    if (i < N && Number.isFinite(y) && Number.isFinite(ys[i + 1]) && y !== 0 && ys[i + 1] !== 0 && y < 0 !== ys[i + 1] < 0) {
      let x0 = xs[i], x1 = xs[i + 1];
      for (let k = 0; k < 80; k++) {
        const m = (x0 + x1) / 2;
        if (f(m) < 0 === y < 0) x0 = m;
        else x1 = m;
      }
      if (velika(f((x0 + x1) / 2))) dodajAsimptoto((x0 + x1) / 2);
    }
    if (i > 0 && i < N && [ys[i - 1], y, ys[i + 1]].every(Number.isFinite)) {
      const [l, m, d] = [Math.abs(ys[i - 1]), Math.abs(y), Math.abs(ys[i + 1])];
      // pol sode stopnje med vzorci (1/(x − 2,1)², ln|x − 2,1|): oster vrh |f|, poiščemo ga z zlatim rezom
      if (m > l && m > d && m > 1 && m > 1.5 * Math.min(l, d) && iskanjPolov++ < 40) {
        let x0 = xs[i - 1], x1 = xs[i + 1];
        const g = (x) => {
          const v = Math.abs(f(x));
          return Number.isNaN(v) ? Infinity : v;
        };
        for (let k = 0; k < 80; k++) {
          const c = x1 - 0.618 * (x1 - x0), e = x0 + 0.618 * (x1 - x0);
          if (g(c) >= g(e)) x1 = e;
          else x0 = c;
        }
        if (jePol((x0 + x1) / 2)) dodajAsimptoto((x0 + x1) / 2);
      }
      // ničla, kjer je vzorec točno 0 (x⁶: specialPoints je ne najde), in teme, ko je okolica na isti strani
      if (y === 0 && (ys[i - 1] !== 0 || ys[i + 1] !== 0)) {
        dodajNiclo(xs[i]);
        const t = nihanj > 100 ? null : ys[i - 1] > 0 && ys[i + 1] > 0 ? "min" : ys[i - 1] < 0 && ys[i + 1] < 0 ? "max" : null;
        if (t && !tocke.some((p) => p.type === t && Math.abs(p.x - xs[i]) < h)) tocke.push({ x: xs[i], y: 0, type: t });
      }
    }
  }
  for (const [l, d] of deli)
    for (const m of [l, d]) {
      if (!Number.isFinite(m.x)) continue;
      if (m.asimptota) dodajAsimptoto(m.x);
      if (m.nicla) dodajNiclo(m.x);
    }
  const obPolu = (x) => asimptote.some((q) => Math.abs(q - x) < Math.max(h, (b - a) / 200));
  // ob polih specialPoints ekstremov ne vidi (razpon vrednosti je ogromen; 1/cos x ima minimum (0, 1)): poiščemo jih sami
  if (asimptote.length && nihanj <= 100)
    for (let i = 1; i < N; i++) {
      const [l, m, d] = [ys[i - 1], ys[i], ys[i + 1]];
      if (![l, m, d].every(Number.isFinite) || Math.abs(m) > 1e12 || obPolu(xs[i])) continue;
      const t = m < l && m <= d ? "min" : m > l && m >= d ? "max" : null;
      if (!t || tocke.some((p) => p.type === t && Math.abs(p.x - xs[i]) < 2 * h)) continue;
      const z = t === "min" ? 1 : -1;
      let x0 = xs[i - 1], x1 = xs[i + 1];
      for (let k = 0; k < 80; k++) {
        const c = x1 - 0.618 * (x1 - x0), e = x0 + 0.618 * (x1 - x0);
        if (z * f(c) <= z * f(e)) x1 = e;
        else x0 = c;
      }
      const x = Math.abs((x0 + x1) / 2) < 1e-9 ? 0 : (x0 + x1) / 2;
      if (Number.isFinite(f(x))) tocke.push({ x, y: f(x), type: t });
    }
  // »ničle« iz podkoračitve niso ničle; ekstremi ob polih (tan x) in ogromne vrednosti niso ekstremi
  tocke = tocke.filter((p) =>
    p.type === "root" ? ![f(p.x - h), f(p.x + h)].filter(Number.isFinite).every((v) => Math.abs(v) < 1e-250) : !(Math.abs(p.y) > 1e12) && !obPolu(p.x),
  );
  // najbližje oknu (sredini), urejene po x; več jih nakaže »…«
  const sredina = (a + b) / 2;
  const izpis = (arr, fmt) => {
    const izbrane = [...arr].sort((p, q) => Math.abs(p.x - sredina) - Math.abs(q.x - sredina)).slice(0, MAX_TOCK_LASTNOSTI);
    return izbrane.sort((p, q) => p.x - q.x).map(fmt).join(", ") + (arr.length > MAX_TOCK_LASTNOSTI ? ", …" : "");
  };
  const vrsta = (t) => tocke.filter((p) => p.type === t);
  const vrstice = [`funkcija: y = ${r.graf[0].replace(/^\s*y\s*=\s*/, "")}${kotne ? (rad ? " (x v radianih)" : " (x v stopinjah)") : ""}`];
  // definicijsko območje (pri največ 4 delih; x^x ima na negativni strani le posamezne točke)
  if (P <= 0 && deli.length && deli.length <= 4 && !(deli.length === 1 && deli[0][0].x === -Infinity && deli[0][1].x === Infinity)) {
    const del = ([l, d]) => {
      const [lk, dk] = [Number.isFinite(l.x), Number.isFinite(d.x)];
      if (lk && !dk) return `x ${l.vkljucen ? "≥" : ">"} ${zx(l.x)}`;
      return lk || dk ? `${lk ? `${zx(l.x)} ${l.vkljucen ? "≤" : "<"} ` : ""}x ${d.vkljucen ? "≤" : "<"} ${zx(d.x)}` : "vse x";
    };
    vrstice.push(`definirana za ${deli.map(del).join(" ali ")}`);
  }
  const nicle = vrsta("root");
  vrstice.push(nicle.length ? `ničle: ${izpis(nicle, (p) => `x = ${zx(p.x)}`)}` : `ničel na x od ${zx(A)} do ${zx(B)} ni`);
  const y0 = f(0);
  vrstice.push(Number.isFinite(y0) && !obPolu(0) ? `presečišče z osjo y: ${tocka({ x: 0, y: y0 })}` : "os y: graf je ne seka");
  for (const [t, ime] of [["min", "minimum"], ["max", "maksimum"]]) if (vrsta(t).length) vrstice.push(`${ime}: ${izpis(vrsta(t), tocka)}`);
  if (asimptote.length) vrstice.push(`navpična asimptota: ${izpis(asimptote.map((x) => ({ x })), (p) => `x = ${zx(p.x)}`)}`);
  // vedenje na robovih okna: prvi in zadnji definirani vzorec v oknu, ne tik ob polu ali robu območja
  const vOknu = Array.from({ length: 401 }, (_, i) => a + ((b - a) * i) / 400)
    .map((x) => ({ x, y: f(x) }))
    .filter((p) => Number.isFinite(p.y) && !(Math.abs(p.y) > 1e12) && !obPolu(p.x) && def(f(p.x - (b - a) / 200)) && def(f(p.x + (b - a) / 200)));
  if (vOknu.length > 1) {
    const [l, d] = [vOknu[0], vOknu[vOknu.length - 1]];
    vrstice.push(`levo (x = ${zx(l.x)}) y = ${st(l.y)}, desno (x = ${zx(d.x)}) y = ${st(d.y)}`);
  }
  // le cele vrstice (strežnik sprejme le znane začetke)
  let besedilo = vrstice[0];
  for (const v of vrstice.slice(1)) if (besedilo.length + 1 + v.length <= 800) besedilo += "\n" + v;
  return besedilo.slice(0, 800);
}

// Vrednost v celici: točna do 4 decimalk (2⁻³ = 0,125), sicer na 2 decimalki (√2 → 1,41), majhna na 2 mestni števki
// (e⁻⁶ → 0,0025), da ni videti 0; pod 0,0001 »≈ 0«.
export const zapisVrednosti = (v, c, { stopinje = false } = {}) => {
  if (v === null) return "/"; // ni definirano (kot v šolskem zvezku)
  const r4 = Math.round(v * 1e4) / 1e4;
  let n;
  if (Math.abs(r4 - v) <= 1e-12 * Math.max(1, Math.abs(v))) n = String(r4 || 0);
  else if (Math.abs(v) < 1e-4) return "≈ 0";
  else if (Math.abs(v) < 0.1) n = String(Number(v.toPrecision(2)));
  else n = String(Math.round(v * 100) / 100 || 0);
  return n.replace(".", c !== 0 ? "," : ".").replace(/^-/, "−") + (stopinje ? "°" : "");
};
// Mere tabele v točkah strani: vrstica 2 kvadratka (karo), ena črta (črte); stolpci enako široki, na celih kvadratkih.
// Preširoka za sirina izpusti vrednosti z robov. Vrne { xs, w, h, s0, s }.
export function mereTabele(t, { predloga = "karo", sirina = 760, c = 1, meri = (b) => b.length * 9 } = {}) {
  predloga = vrstaPapirja(predloga);
  const g = predloga === "karo" ? KARO : 0;
  const vh = predloga === "karo" ? 2 * KARO : predloga === "crte" ? CRTE : 36;
  const na = (v) => (g ? Math.max(2 * g, Math.ceil(v / g) * g) : Math.max(36, Math.ceil(v)));
  let xs = t.xs.slice();
  let ys = t.ys.slice();
  for (;;) {
    const besedila = [...xs.map((x) => zapisVrednosti(x, c, { stopinje: t.stopinje })), ...ys.map((y) => zapisVrednosti(y, c))];
    const s = na(Math.max(...besedila.map(meri)) + 12);
    const s0 = na(meri(t.ime) + 12);
    const w = s0 + xs.length * s;
    if (w <= sirina || xs.length <= 2) return { xs, w, h: 2 * vh, s0, s };
    // kotne: vsaka druga vrednost (0°, 90°, … 360°), da ostane cela perioda
    if (t.stopinje && xs.length >= 5) {
      xs = xs.filter((_, i) => i % 2 === 0);
      ys = ys.filter((_, i) => i % 2 === 0);
      continue;
    }
    // z roba, ki je dlje od 0 (tabela ostane okoli sredine)
    const levo = Math.abs(xs[0]) >= Math.abs(xs[xs.length - 1]);
    xs = levo ? xs.slice(1) : xs.slice(0, -1);
    ys = levo ? ys.slice(1) : ys.slice(0, -1);
  }
}
const PISAVA_TABELE = 21; // števke v kvadratku kara visoke kot učenčeve (vrstica 2 kvadratka)
const meriRoko = (() => {
  let g = null;
  return (b) => {
    g ||= document.createElement("canvas").getContext("2d");
    g.font = `600 ${PISAVA_TABELE}px ${PISAVA_ROKE}`;
    return g.measureText(b).width;
  };
})();
export async function mereTabeleNaStrani(t, moznosti) {
  await naloziPisavoRoke();
  return mereTabele(t, { ...moznosti, meri: meriRoko });
}
// Tabela v element: črte po kvadratkih, x in vrednosti s pisavo roke (zeleno kot graf), vrednosti y izračunane znova.
export async function izrisiTabelo(el, p, { q = 2, vars = {}, mreza = 0 } = {}) {
  const t = await tabelaVrednosti(p.vnos, { comma: p.c !== 0, rad: p.k === 1, vars, par: p.par || {}, xs: p.xs });
  await naloziPisavoRoke();
  if (!t) {
    el.innerHTML = `<span class="zv-predmet-napaka">?</span>`;
    el.dataset.ok = "0";
    return null;
  }
  const k = Math.max(1, Math.min(4, q));
  const cv = document.createElement("canvas");
  cv.width = Math.round(p.w * k);
  cv.height = Math.round(p.h * k);
  const g = cv.getContext("2d");
  g.setTransform(k, 0, 0, k, 0, 0);
  const n = t.xs.length;
  const vh = p.h / 2;
  // prvi stolpec (x, y) kot ob nastanku (mereTabele), ostali enako široki do desnega roba
  const s0 = stevilo(p.s0, 20, p.w - 20) ? p.s0 : Math.min((p.w / (n + 1)) * 1.5, mreza ? Math.max(2 * mreza, Math.ceil((meriRoko(t.ime) + 12) / mreza) * mreza) : Math.max(36, meriRoko(t.ime) + 12));
  const s = (p.w - s0) / n;
  g.strokeStyle = OSI;
  g.fillStyle = OSI;
  g.lineWidth = 1.4;
  g.lineCap = "round";
  const crta = (x0, y0, x1, y1) => (g.beginPath(), g.moveTo(x0, y0), g.lineTo(x1, y1), g.stroke());
  crta(0.7, vh, p.w - 0.7, vh);
  for (let i = 0; i < n; i++) crta(s0 + i * s, 0.7, s0 + i * s, p.h - 0.7);
  g.strokeRect(0.7, 0.7, p.w - 1.4, p.h - 1.4);
  g.textAlign = "center";
  g.textBaseline = "middle";
  // vrednost, ki je širša od celice (a = 250 na strani), se zapiše manjše, da ne sega v sosednjo
  const pisi = (b, x, y, sirina, nagnjeno = false) => {
    let px = nagnjeno ? PISAVA_TABELE + 2 : PISAVA_TABELE;
    const font = () => `${nagnjeno ? "italic " : ""}600 ${px}px ${PISAVA_ROKE}`;
    g.font = font();
    const w = g.measureText(b).width;
    if (w > sirina - 6) (px = Math.max(9, (px * (sirina - 6)) / w)), (g.font = font());
    g.fillText(b, x, y);
  };
  pisi("x", s0 / 2, vh / 2, s0, true);
  pisi(t.ime, s0 / 2, vh * 1.5, s0, true);
  t.xs.forEach((x, i) => {
    pisi(zapisVrednosti(x, p.c, { stopinje: t.stopinje }), s0 + (i + 0.5) * s, vh / 2, s);
    pisi(zapisVrednosti(t.ys[i], p.c), s0 + (i + 0.5) * s, vh * 1.5, s);
  });
  el.replaceChildren(cv);
  el.dataset.ok = "1";
  el.setAttribute("aria-label", `${p.vnos}: ${t.xs.map((x, i) => `${zapisVrednosti(x, p.c, { stopinje: t.stopinje })} → ${zapisVrednosti(t.ys[i], p.c)}`).join(", ")}`);
  return t;
}

// Graf v element: GraphView kalkulatorja nariše v skrito okno velikosti predmeta, slika gre v platno predmeta (q-krat
// gostejša, da je ostra tudi pri povečavi). Kot narisan v zvezek: prozorno ozadje brez lastne mreže (vidi se papir strani),
// osi temnejše zelene, krivulja zelena (prozorna barva papirja: mešanice barv kalkulatorja ostanejo svetle). Okno grafa izbere okno.js (ničle, ekstremi, presečišča), kot pri grafu v odgovoru inštruktorja
// (public/odpri.js); mreza > 0 (karo strani, točke) ga poravna na kvadratke (laso.js oknoNaKaro).
// okno: med vlečenjem drsnika ostane okno grafa, kot je bilo (osi ne skačejo); vrne ga v r.okno.
const SPODAJ_PLOSKVE = 64; // prostor za drsnika zasuka in nagiba (le, ko sta na grafu)
async function izrisiPloskev(el, p, pl, { q, drsniki }) {
  await naloziPisavoRoke();
  const star = el.querySelector(":scope > canvas, :scope > .zv-predmet-napaka");
  const k = Math.max(1, Math.min(4, q));
  const W = Math.round(p.w * k), H = Math.round(p.h * k);
  const cv = star?.tagName === "CANVAS" && star.width === W && star.height === H ? star : document.createElement("canvas");
  cv.width = W;
  cv.height = H;
  const g = cv.getContext("2d");
  g.setTransform(k, 0, 0, k, 0, 0);
  const [a, e] = p.r3 || [ZASUK.a, ZASUK.e];
  const fmt = (v) => String(v).replace(".", p.c !== 0 ? "," : ".").replace(/^-/, "−");
  // spodaj prostor za drsnika zasuka in nagiba (ne v PDF in samo za branje, kjer ju ni)
  const r = narisiPloskev(g, p.w, p.h, { f: pl.f, rob: pl.rob, stopinje: pl.rob === 360, a, e, osi: OSI, pisava: PISAVA_ROKE, fmt, spodaj: drsniki ? SPODAJ_PLOSKVE : 0 });
  if (!r) {
    const n = document.createElement("span");
    n.className = "zv-predmet-napaka";
    n.textContent = "?";
    star ? star.replaceWith(n) : el.prepend(n);
    el.dataset.ok = "0";
    return { ploskev: true };
  }
  if (star !== cv) {
    for (const x of ["role", "aria-label"]) if (star?.hasAttribute?.(x)) cv.setAttribute(x, star.getAttribute(x));
    star ? star.replaceWith(cv) : el.prepend(cv);
  }
  el.dataset.ok = "1";
  el.dataset.ploskev = "1";
  return { ploskev: true, tocke: [], r3: [a, e] };
}
export async function izrisiGraf(el, p, { label, q = 2, mreza = 0, vars = {}, okno = null, drsniki = false }) {
  // ploskev z = f(x, y) (ideja 39): 3D graf v pogledu p.r3 = [zasuk, nagib] v stopinjah
  const pl = await ploskevIz(p.vnos, vars, { comma: p.c !== 0, rad: p.k === 1 });
  if (pl) return izrisiPloskev(el, p, pl, { q, drsniki });
  const r = await izracunaj(p.vnos, { comma: p.c !== 0, rad: p.k === 1, vars, par: p.par || {} });
  // zamenja se le slika grafa (drsniki pod njim ostanejo)
  const star = el.querySelector(":scope > canvas, :scope > .zv-predmet-napaka");
  if (!r.graf) {
    const n = document.createElement("span");
    n.className = "zv-predmet-napaka";
    n.textContent = "?";
    if (star) star.replaceWith(n);
    else el.prepend(n);
    el.dataset.ok = "0";
    return r;
  }
  const [[{ GraphView }, , { fitModelView }]] = await Promise.all([naloziGrafiko(), naloziPisavoRoke()]);
  const { state, krivulje, model, P } = await modelGrafa(r, p, vars);
  const host = document.createElement("div");
  host.className = "zv-graf-skrit";
  host.style.cssText = `position:fixed;left:-10000px;top:0;width:${p.w}px;height:${p.h}px;--surface:rgba(255,254,251,0);--text:${OSI};--muted:${OSI};--accent:${ZELENA};--g-green:${ZELENA}`;
  document.body.append(host);
  let view = null;
  try {
    const fmt = (v, d = 4) => String(Math.round(v * 10 ** d) / 10 ** d).replace(".", p.c !== 0 ? "," : ".").replace("-", "−");
    view = new GraphView(host, { getState: () => state, getModel: () => model, label, fmt, axisFmt: (v, dec) => v.toFixed(Math.max(0, dec)).replace(".", p.c !== 0 ? "," : ".").replace(/^-/, "−") });
    const fit = okno ? null : fitModelView(model, { W: p.w, H: p.h, ...(P > 0 ? { fixed: oknoPeriode(model, P) } : {}) });
    if (okno) {
      state.view = { ...okno };
      state.settings.square = false;
    } else if (fit) {
      state.view = fit;
      state.settings.square = false;
    } else {
      const v = view.fitBounds?.();
      if (v) state.view = v;
    }
    if (mreza > 0 && !okno) {
      state.view = oknoNaKaro(state.view, { w: p.w, h: p.h, g: mreza, kvadratno: !fit, stopinje: P > 0 && p.k !== 1 });
      state.settings.square = false;
    }
    // isto platno, ko je enake velikosti (drsnik riše vsako sličico; iPad ima omejen pomnilnik za platna)
    const k = Math.max(1, Math.min(4, q));
    const W = Math.round(p.w * k), H = Math.round(p.h * k);
    const cv = star?.tagName === "CANVAS" && star.width === W && star.height === H ? star : document.createElement("canvas");
    cv.width = W; // tudi počisti platno
    cv.height = H;
    const g = cv.getContext("2d");
    g.setTransform(k, 0, 0, k, 0, 0);
    view.W = p.w;
    view.H = p.h;
    // osi in krivulja natančno (j 2. 12. 2026: »naj bodo grafi bolj točno narisani«, »naj bodo osi tudi točne«,
    // »le pisava ročna«): skozi prave točke kara; številke osi s pisavo roke na vrhu (rob papirja, krivulja jih ne prečka)
    view.render(g, p.w, p.h, { exporting: true });
    pisiOznake(g, state.view, p, mreza, { stopinje: P > 0 && p.k !== 1 });
    // posebne točke krivulj (ideja 7): označene (p.oz) zapišemo, vse vrnemo za dotik
    const tocke = tockeGrafa(view, model, krivulje);
    risiOznakeTock(g, tocke.filter((t) => p.oz?.includes(t.k)), p, { stopinje: p.k !== 1 && P > 0, k });
    r.tocke = tocke.map(({ k, px, py, x, y }) => ({ k, px, py, zapis: zapisTocke(x, y, { c: p.c, stopinje: p.k !== 1 && P > 0 }) }));
    if (star !== cv) {
      for (const a of ["role", "aria-label"]) if (star?.hasAttribute?.(a)) cv.setAttribute(a, star.getAttribute(a));
      star ? star.replaceWith(cv) : el.prepend(cv);
    }
    el.dataset.ok = "1";
    r.okno = { ...state.view };
  } finally {
    view?.destroy?.();
    host.remove();
  }
  return r;
}
