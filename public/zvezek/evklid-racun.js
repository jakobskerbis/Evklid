// Zvezek: račun v zvezku (iz evklid.js, razdelitev velikih datotek): spremenljivke na strani (ideja 5), enote
// (ideja 14), 3D ploskev (ideja 39), izračun z javnimi funkcijami kalkulatorja in sodba koraka. Drugi moduli to
// uvažajo prek evklid.js (ponovni izvoz), zato se uvozi niso spremenili.
import { ROB_PLOSKVE } from "./ploskev.js";

// --- meje vnosa (rabijo jih tudi preverjanje predmeta v evklid.js) ---
export const MAX_VNOS = 200; // kot prepis kalkulatorja (server/claude.js readCalcInk)
// ena črka, ne x, y (osi) in ne r (polarna koordinata v kalkulatorju grafov)
export const PARAMETER = /^(?!r$)[a-wzA-WZ]$/;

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
export const stevilka = (v, comma) => {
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
// produkt enot v števcu (J·s, N·m, kg·m/s²; AUDIT-421)
const ENOTA = "[A-Za-zμΩ°]+(?:[²³]|\\^[23])?(?:\\s*[·⋅*]\\s*[A-Za-zμΩ]+(?:[²³]|\\^[23])?)*(?:\\s*/\\s*[A-Za-zμΩ]+(?:[²³]|\\^[23])?)?";
// število pred enoto: tudi ulomek (1/2 h → (1/2)·h, ne 1/(2 h)) in potenca pred ulomkom (3^2/2 m → (3^2/2)·m, ne
// 3^(2/2)·m; AUDIT-339); ne sredi števila in ne v eksponentu; eksponent tudi v oklepaju (10^(-27) kg, AUDIT-421)
const STEVILO = "(?<![\\d.,])(?<!\\^[-+−]?)\\d+(?:[.,]\\d+)?(?:\\^(?:[-+−]?\\d+(?:[.,]\\d+)?|\\([-+−]?\\d+(?:[.,]\\d+)?\\)))?(?:\\s*/\\s*\\d+(?:[.,]\\d+)?)?";
const BREZ_ENOTE = new Set(["a", "d", "e", "x", "y", "z", "°"]);
// kos enote: l → L (ml, dl, cl, hl, kl), u → μ (um, ug)
const kosEnote = (k) => k.replace(/^u(?=[a-zA-Z])/, "μ").replace(/^([mdchk]?)l(?=[²³]?$)/, "$1L");
const cistaEnota = (s) =>
  s.replace(/\s+/g, "").replace(/\^2/g, "²").replace(/\^3/g, "³").replace(/[⋅*]/g, "·").split("/").map((d) => d.split("·").map(kosEnote).join("·")).join("/");
// 2,5 in -3 → »0,0025«: decimalna vejica premaknjena v nizu (brez zaokroževanja), ločilo kot v zapisu (brez ločila pika,
// ki jo kalkulator sprejme v obeh načinih); varovalka dolžine: pri |eksponent| > 100 null (zapis ostane, kot je); fizikalne
// konstante (1,66e-27 kg, 6,626e-34 J) so znotraj meje (AUDIT-405)
function izEZapisa(st, e) {
  if (!Number.isInteger(e) || Math.abs(e) > 100) return null;
  const sep = st.match(/[.,]/)?.[0] || ".";
  const [cel, dec = ""] = st.split(/[.,]/);
  const stevke = cel + dec, k = cel.length + e;
  const out = k <= 0 ? `0${sep}${"0".repeat(-k)}${stevke}` : k >= stevke.length ? stevke + "0".repeat(k - stevke.length) : `${stevke.slice(0, k)}${sep}${stevke.slice(k)}`;
  return out.replace(/^0+(?=\d)/, "");
}
export function vEnote(besedilo, znana, spremenljivke = []) {
  // e-zapis števila (2,5e-3, 3E2, .5e3) kot navadno število (AUDIT-381): sicer črka e ni del števila in enota ni
  // prepoznana; enota sme biti tik za eksponentom (3e2km, AUDIT-394). Znak mikro (U+00B5) in ohm (U+2126) s tipkovnice
  // sta ista enota kot grška μ in Ω (AUDIT-405).
  const s = String(besedilo ?? "")
    .replace(/\u00B5/g, "μ")
    .replace(/\u2126/g, "Ω")
    .replace(/\s*\^\s*/g, "^")
    .replace(/(?<![\w.,^])(\d*[.,]\d+|\d+(?:[.,]\d+)?)[eE]([-+−]?\d+)(?![\d.,])/gu, (m, st, e) => izEZapisa(st, Number(e.replace("−", "-"))) ?? m);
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
    // produkt samih malih enočrkovnih kosov (m·g·h, s·t) je zapis s spremenljivkami, ne enota (N·m, J·s, kW·h so)
    if (c.includes("·") && c.split(/[·/]/).every((k) => /^[a-zμ][²³]?$/u.test(k))) return m;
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
// Zaokroževanje na d decimalk ob šumu računanja (isti kot pri enako): vrne { z, tocno, negotovo } v enotah zadnje
// decimalke; negotovo, ko šum ne dovoli odločitve (vrednost blizu polovice enote ali šum ≥ pol enote). Prej je bila
// toleranca 1e-9 · vrednost · 10^d: pri velikih vrednostih večja od ene enote, zato je pravilno zaokrožena decimalka
// (2000/3 → 666,67) ostala brez sodbe (AUDIT-454).
function naDecimalke(tocno, dd, globlje = true) {
  const k = 10 ** dd;
  let t = Math.abs(tocno) * k;
  const sum = (1e-13 + 1e-11 * Math.abs(tocno)) * k;
  const del = t - Math.floor(t);
  // dopustni šum: vsaj 1e-9 relativno (odštevanje skoraj enakih števil pusti šum večjega člena), a največ 0,01 enote
  const dop = Math.max(sum, Math.min(1e-9 * t, 0.01), 1e-9);
  const tocnoNa = Math.min(del, 1 - del) <= dop;
  let negotovo = sum >= 0.5;
  if (!negotovo && !tocnoNa && Math.abs(del - 0.5) <= dop) {
    // blizu polovice: prava polovica, ko je vrednost točna na 6 decimalk (3,75 na 1 decimalko), sicer šum odloči smer
    const r6 = globlje && dd < 6 ? naDecimalke(tocno, 6, false) : null;
    if (r6 && r6.tocno && !r6.negotovo) t = Math.round(Math.abs(tocno) * 1e6) / 10 ** (6 - dd);
    else negotovo = true;
  }
  // pol navzgor stran od 0 (−2,5 → −3, 1,55 → 1,6)
  return { z: Math.sign(tocno) * Math.floor(t + 0.5), tocno: tocnoNa, negotovo, sum };
}
// ob negotovosti brez sodbe le, ko je zapisano znotraj šuma in ene enote; daleč stran je narobe
const blizu = (tocno, zapisano, dd, r) => Math.abs((tocno - zapisano) * 10 ** dd) <= r.sum + 1;
const stevkeNa = (x, dd) => Math.round(x * 10 ** dd);
// Vrednost, zaokrožena na celo (1000/3 → 333, ne 0): ali je dovoljeno, ve le naloga, zato brez sodbe (AUDIT-454).
function naCelo(tocno, zapisano) {
  if (!Number.isFinite(tocno) || !Number.isInteger(zapisano) || zapisano === 0) return false;
  const r = naDecimalke(tocno, 0);
  return !r.tocno && (r.negotovo ? blizu(tocno, zapisano, 0, r) : r.z === zapisano);
}
function zaokrozeno(tocno, zapisano, d) {
  if (!(d > 0) || !Number.isFinite(tocno)) return 0;
  const r = naDecimalke(tocno, d);
  if (r.negotovo) return blizu(tocno, zapisano, d, r) ? 1 : 0;
  if (r.tocno || r.z === 0 || r.z !== stevkeNa(zapisano, d)) return 0;
  // dolga ali kratka decimalka: pri šestih decimalkah še ni točna (√2) ali je (3,75); ob negotovosti brez sodbe
  const r6 = naDecimalke(tocno, 6);
  return r6.negotovo || r6.tocno ? 1 : 2;
}
// Decimalke količine (3,75 m), le brez pretvorbe (→) in brez drugih števil.
function decimalkeKolicine(besedilo) {
  const m = /^\s*[-−]?\d+[.,](\d+)\s*[^\d\s→>][^\d→>]*$/.exec(besedilo.replace(/\s*\^\s*[23]/g, "²"));
  return m ? m[1].length : 0;
}
// Zapis → množica rešitev ali izraz v obliki za primerjavo; null, ko zanesljive oblike ni. racun: zapis z enotami kot
// žetoni (vEnote), izvirnik: zapis, kot ga je učenec napisal.
function oblikaKoraka(S, racun, env, besedilo = racun) {
  let r;
  try {
    r = S.analyze(racun, env);
  } catch {
    return null;
  }
  if (!r || r.error) return null;
  // količina z enoto (1 m → cm je 100 cm): primerja se vrednost v osnovnih enotah in razsežnost, ne samo število
  // (AUDIT-438). °C in °F nista sorazmerni z osnovno enoto (premik), zato brez sodbe.
  if (r.kind === "value" && r.unit) {
    if (!Number.isFinite(r.value) || !(r.unit.f > 0) || !Array.isArray(r.unit.d) || /°/.test(r.unit.sym || "")) return null;
    return { tip: "kolicina", vrednost: r.value, f: r.unit.f, dim: r.unit.d.join(","), d: decimalkeKolicine(besedilo) };
  }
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
  const [S, , E] = await naloziRacunalo();
  const env = { comma, deg: !rad, grad: false, vars: {}, funcs: {} };
  let A = oblikaKoraka(S, vEnote(a, E.knownUnit) ?? a, env, a);
  let B = oblikaKoraka(S, vEnote(b, E.knownUnit) ?? b, env, b);
  // enota le na eni strani (2 m + 3 m, nato 5m): sodba kot prej, iz zapisa brez prevoda enot
  if (A && B && (A.tip === "kolicina") !== (B.tip === "kolicina")) {
    A = oblikaKoraka(S, a, env);
    B = oblikaKoraka(S, b, env);
  }
  if (!A || !B) return null;
  // količine: druga razsežnost (m in s) je narobe; enota le na eni strani (1 m → cm, nato 100) nima zanesljive sodbe
  if (A.tip === "kolicina" || B.tip === "kolicina") {
    if (A.tip !== B.tip) return null;
    if (A.dim !== B.dim) return "narobe";
    const sodba = (A, B) => {
      const tocno = (A.vrednost * A.f) / B.f;
      if (enako(tocno, B.vrednost)) return "prav";
      if (!B.d && naCelo(tocno, B.vrednost)) return null;
      const z = zaokrozeno(tocno, B.vrednost, B.d);
      return z === 2 ? "prav" : z === 1 ? null : "narobe";
    };
    const s = sodba(A, B);
    // 1 cal je 4,184 J ali 4,1868 J: 1 cal → 4,19 J ni narobe (AUDIT-455)
    if (s === "prav" || !/cal/.test(a + b)) return s;
    const [A2, B2] = E.zDrugoKalorijo(() => [a, b].map((t) => oblikaKoraka(S, vEnote(t, E.knownUnit) ?? t, env, t)));
    // z drugo vrednostjo velja ista sodba kot sicer: 4,19 J je zaokroženo (brez sodbe kot 4,18 J), 4,1868 J je prav
    const s2 = A2?.tip === "kolicina" && B2?.tip === "kolicina" && A2.dim === B2.dim ? sodba(A2, B2) : "narobe";
    return s === "narobe" ? s2 : s2 === "prav" ? s2 : s;
  }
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
    if (!B.d && naCelo(A.vrednost, B.vrednost)) return null;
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
