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
//   { vrsta: "racun", id, x, y, v, vnos, c }        rezultat ob zapisu; x, y = levi rob in sredina vrstice, v = višina
//   { vrsta: "graf",  id, x, y, w, h, vnos, c }     graf v okvirju (levi zgornji kot, širina, višina)
//   vnos = prepis v zapisu kalkulatorja (do 200 znakov), c = 1, če je zapisan z decimalno vejico (2,5), 0 s piko.
//   k = 1: koti v radianih (izbira na plošči); brez k stopinje (privzeto v kalkulatorju). Integrali in odvodi so vedno
//   v radianih (calculusEnv kot v kalkulatorju).
import { okvir } from "./poteza.js";
import { merilo, ROB_SLIKE, oknoNaKaro } from "./laso.js";

// Register »kaj Evklid zna«: vrsta predmeta → kar ga sproži.
export const ZIVI_PREDMETI = Object.freeze(["racun", "graf"]);
export const MAX_VNOS = 200; // kot prepis kalkulatorja (server/claude.js readCalcInk)
export const MAX_PREDMETOV = 60; // na stran (server/zvezek.js)
export const GRAF_W = 360;
export const GRAF_H = 260;
export const ZELENA = "#1E7F4F"; // poteza.js PERO_BARVE.zelena
export const OSI = "#155C39"; // osi in številke grafa v zvezku: temnejša zelena, da se ločijo od krivulje

// Predmet iz zapisa (strežnik, naprava): samo znana polja v mejah strani, kot server/zvezek.js cistPredmet; sicer null.
const stevilo = (v, min, max) => typeof v === "number" && Number.isFinite(v) && v >= min && v <= max;
export function predmetIzZapisa(p) {
  if (!p || typeof p !== "object" || !ZIVI_PREDMETI.includes(p.vrsta)) return null;
  if (typeof p.id !== "string" || !/^[a-z0-9]{1,24}$/i.test(p.id)) return null;
  if (typeof p.vnos !== "string" || !p.vnos.trim() || p.vnos.length > MAX_VNOS || /[\u0000-\u001f\u007f]/.test(p.vnos)) return null;
  if (!(p.c === 0 || p.c === 1) || !stevilo(p.x, -100, 900) || !stevilo(p.y, -100, 1220)) return null;
  const z1 = (v) => Math.round(v * 10) / 10;
  if (p.k !== undefined && p.k !== 0 && p.k !== 1) return null;
  const o = { vrsta: p.vrsta, id: p.id, x: z1(p.x), y: z1(p.y), vnos: p.vnos, c: p.c, ...(p.k === 1 ? { k: 1 } : {}) };
  if (p.vrsta === "racun") return stevilo(p.v, 8, 120) ? { ...o, v: z1(p.v) } : null;
  return stevilo(p.w, 80, 800) && stevilo(p.h, 60, 1120) ? { ...o, w: z1(p.w), h: z1(p.h) } : null;
}

export const noviId = () => `p${Date.now().toString(36)}${Math.random().toString(36).slice(2, 6)}`;

// Ali Evklid iz izbranih potez kaj zna (pero; označevalnik ne).
export const zmoreIzbor = (poteze) => (poteze.some((s) => s.o === "pero") ? ZIVI_PREDMETI.slice() : []);

// --- branje ---

// Slika izbranih potez za branje: črno črnilo na belem, enaka velikost kot pri oknu »Piši« (public/crnilo.js).
export function slikaIzbora(poteze) {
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

// --- računanje (javne funkcije kalkulatorja) ---
let racunalo = null;
const naloziRacunalo = () =>
  (racunalo ||= Promise.all([import("../graph/scisolve.js"), import("../graph/scicore.js")]).catch((e) => {
    racunalo = null;
    throw e;
  }));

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
export async function izracunaj(vnos, { comma = true, rad = false, multText } = {}) {
  const besedilo = String(vnos ?? "").trim().slice(0, MAX_VNOS);
  const prazno = { tex: "", rez: null, graf: null, opomba: null, koti: false };
  if (!besedilo) return { ...prazno, napaka: { kljuc: "zv.calc.empty" } };
  const [S, C] = await naloziRacunalo();
  let env = { comma, deg: !rad, grad: false, vars: {}, funcs: {} };
  let r;
  let koti = false;
  try {
    const prej = env;
    env = S.calculusEnv(besedilo, env);
    // izbira kotov samo, ko nanje vpliva (cel ∫ ali d/dx je vedno v radianih)
    koti = env === prej && C.usesAngles(besedilo);
    r = S.analyze(besedilo, env);
  } catch {
    r = null;
  }
  if (!r) return { ...prazno, koti, napaka: { kljuc: "zv.calc.error" } };
  if (r.error) {
    const names = (r.error.info?.names || []).join(", ");
    return { ...prazno, koti, napaka: r.error.code === "missing" && names ? { kljuc: "gc.errMissing", vars: { names } } : { kljuc: "zv.calc.error" } };
  }
  if (r.rad) koti = false; // integriraj, limita, taylor: kalkulator računa v radianih ne glede na izbiro
  const graf = Array.isArray(r.plot) && r.plot.length ? r.plot.slice(0, 4) : null;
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
  const napaka = rez || graf || opomba ? null : { kljuc: r.kind === "value" ? "zv.calc.undefined" : "zv.calc.none" };
  return { tex: r.tex || "", rez, graf, napaka, opomba, koti };
}

// --- izris predmetov ---

// Velikost pisave rezultata iz višine zapisa (točke strani).
export const visinaPisave = (h) => Math.round(Math.max(20, Math.min(64, h * 0.8)));

// Rezultat računa v element (KaTeX, zelena barva iz CSS .zv-predmet).
export async function izrisiRacun(el, p, { izrisiTex, multText }) {
  const r = await izracunaj(p.vnos, { comma: p.c !== 0, rad: p.k === 1, multText });
  el.style.fontSize = `${p.v || 24}px`;
  el.innerHTML = r.rez ? izrisiTex(r.rez) : `<span class="zv-predmet-napaka">?</span>`;
  el.dataset.ok = r.rez ? "1" : "0";
  return r;
}

let grafika = null;
const naloziGrafiko = () =>
  (grafika ||= Promise.all([import("../graph/plot.js"), import("../graph/model.js"), import("../graph/okno.js")]).catch((e) => {
    grafika = null;
    throw e;
  }));

// Graf v element: GraphView kalkulatorja nariše v skrito okno velikosti predmeta, slika gre v platno predmeta (q-krat
// gostejša, da je ostra tudi pri povečavi). Kot narisan v zvezek: prozorno ozadje brez lastne mreže (vidi se papir strani),
// osi temnejše zelene, krivulja zelena (prozorna barva papirja: mešanice barv kalkulatorja ostanejo svetle). Okno grafa izbere okno.js (ničle, ekstremi, presečišča), kot pri grafu v odgovoru inštruktorja
// (public/odpri.js); mreza > 0 (karo strani, točke) ga poravna na kvadratke (laso.js oknoNaKaro).
export async function izrisiGraf(el, p, { label, q = 2, mreza = 0 }) {
  const r = await izracunaj(p.vnos, { comma: p.c !== 0, rad: p.k === 1 });
  if (!r.graf) {
    el.innerHTML = `<span class="zv-predmet-napaka">?</span>`;
    el.dataset.ok = "0";
    return r;
  }
  const [{ GraphView }, { buildModel, emptyState, newId }, { fitModelView }] = await naloziGrafiko();
  const state = emptyState();
  state.items = r.graf.map((text) => ({ id: newId(), type: "expr", text, color: 2 }));
  state.settings.deg = p.k !== 1; // isti koti kot pri računu (sin(x) = 1/2: presečišča pri 30° in 150°)
  state.settings.grid = false; // mreža je karo strani
  const model = buildModel(state, { comma: p.c !== 0 });
  const host = document.createElement("div");
  host.className = "zv-graf-skrit";
  host.style.cssText = `position:fixed;left:-10000px;top:0;width:${p.w}px;height:${p.h}px;--surface:rgba(255,254,251,0);--text:${OSI};--muted:${OSI};--accent:${ZELENA};--g-green:${ZELENA}`;
  document.body.append(host);
  let view = null;
  try {
    const fmt = (v, d = 4) => String(Math.round(v * 10 ** d) / 10 ** d).replace(".", p.c !== 0 ? "," : ".").replace("-", "−");
    view = new GraphView(host, { getState: () => state, getModel: () => model, label, fmt, axisFmt: (v, dec) => v.toFixed(Math.max(0, dec)).replace(".", p.c !== 0 ? "," : ".").replace(/^-/, "−") });
    const fit = fitModelView(model, { W: p.w, H: p.h });
    if (fit) {
      state.view = fit;
      state.settings.square = false;
    } else {
      const v = view.fitBounds?.();
      if (v) state.view = v;
    }
    if (mreza > 0) {
      state.view = oknoNaKaro(state.view, { w: p.w, h: p.h, g: mreza, kvadratno: !fit });
      state.settings.square = false;
    }
    const cv = document.createElement("canvas");
    const k = Math.max(1, Math.min(4, q));
    cv.width = Math.round(p.w * k);
    cv.height = Math.round(p.h * k);
    const g = cv.getContext("2d");
    g.setTransform(k, 0, 0, k, 0, 0);
    view.W = p.w;
    view.H = p.h;
    view.render(g, p.w, p.h, { exporting: true });
    el.replaceChildren(cv);
    el.dataset.ok = "1";
  } finally {
    view?.destroy?.();
    host.remove();
  }
  return r;
}
