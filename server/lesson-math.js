// Samodejno preračunavanje številskih korakov v lekciji (docs/kakovost.md §1.1, docs/token-rules.md §3).
// Vsako formulo $…$ razbije ob »=« in »\approx« na dele. Del brez spremenljivk (samo števila,
// + − · / ^, ulomki, mešana števila, zapis a · 10ⁿ, koreni, |x|, π, odstotki, enote) izračuna in ga
// primerja s sosednjim izračunanim delom. Ne preverja: pretvorb enot (3 kg = 3 · 100 = 300 dag,
// 4157 J ≈ 4,16 kJ), ustreznic v odstotkih (20 % = 60 €), stopinj proti radianom, izjav iz dveh
// golih števil (1 eV = 1,602 · 10⁻¹⁹ J, »0 = 4 ni res«), vrstic o ocenjevanju (ohlapneje) ter
// razdelkov »Pogoste napake« in »Preveri se«, kjer napačni računi stojijo namenoma.
// Uporaba: checkArithmetic(bodyMarkdown) → { checked, mismatches: [{ line, tex, left, right, rel }] }

// Tudi namerno napačna razlaga napačne možnosti (»**D** dobimo, če vzamemo, da je 1 bar = 1000 Pa«; AUDIT-058).
const SKIP_LINE = /napačn|narobe|ne velja|ni enako|nepravil|ni res|neresnič|protislov|nemogoč|nima rešit|nesmisel|ne drži|✗|napak[aeio]?(?!\p{L})|dobimo,? če|če vzamemo|merilo|v naravi|na zemljevidu|na karti|v resnici|če pozabimo|(?<!\p{L})bi (?:dobil|dobili|bilo|bil)(?!\p{L})/iu;
const LOOSE_LINE = /ocen|približ|zaokrož/i; // ocenjevanje: 48² ≈ 50² = 2500
const SKIP_TEX = /\\(pm|mp|le|ge|leq|geq|neq|ne|lt|gt|in|to|rightarrow|Rightarrow|longrightarrow|iff|implies|infty|ldots|cdots|dots|equiv|sim|propto)\b|[<>≤≥≠→]/;
const SEP = /(=|\\approx|\\doteq)/;
const WORDS = /\b(sqrt|root|abs|pi|sind|cosd|tand|sin|cos|tan|logb|log|ln|lg)\b/g;
// AUDIT-123: funkcije v računu (sin 30° = 0,5, log 100 = 2, ln, log₂ 8). sind/cosd/tand: argument v stopinjah.
const FUNCS = new Set(["sind", "cosd", "tand", "sin", "cos", "tan", "logb", "log", "ln", "lg"]);

// Količniki pri pretvorbah enot (×10ⁿ): 1 (10, 100, …), 3,6 (km/h ↔ m/s, kWh ↔ J, 360°), 6 (60 s),
// 2,4 (24 h), 1,44 (1440 min), 8,64 (86400 s), 2,7778 (1/3,6), 1,6667 (1/60); konstante
// 1,602 (eV ↔ J), 1,66 (u ↔ kg), 4,184 (cal ↔ J), 1,013 (atm ↔ Pa), 2,54 (in ↔ cm).
const CONVERSION_MANTISSAS = [1, 3.6, 6, 2.4, 1.44, 8.64, 2.77778, 1.66667, 1.602, 1.66, 4.184, 1.013, 2.54];
function isConversionRatio(a, b, tol) {
  if (!a || !b) return false;
  const r = Math.abs(a / b) >= 1 ? Math.abs(a / b) : Math.abs(b / a);
  const m = r / 10 ** Math.floor(Math.log10(r) + 1e-9);
  // tudi obratne vrednosti (1/1,602 → 6,242; 1/3,6 → 2,778)
  return CONVERSION_MANTISSAS.some((c0) => [c0, 10 / c0].some((c) => Math.abs(m - c) / c < tol || Math.abs(m / 10 - c) / c < tol));
}

// Enote podatkov (meritev SŠ 18. 11.: »2 MB = 2 · 10⁶ B · 8 bit/B = 1,6 · 10⁷ bit« je bil lažen »Popravek«).
// Pregledi PR #835: pri enoti podatkov velja samo natančen količnik q = izraz / vrednost (ne le mantisa) za korak od
// vrednosti z enoto podatkov k izrazu, ki jo pretvarja: bit → bajt 10^(3k)/8 ali 1024^k/8, bajt → bit 8 · 10^(3k) ali
// 8 · 1024^k, ista vrsta (sprememba predpone) 10^(3k) ali 1024^k. Splošni količniki (isConversionRatio) pri enotah
// podatkov ne veljajo, korak takoj za sprejeto pretvorbo pa se primerja strogo, da rezultat ne skrije napake ×10.
const DATA_UNIT = /^(?:[kKMGTP]?i?B|[kKMGTP]?(?:bit(?:ov|a|i)?|b)|bajt\p{L}*|byte\p{L}*)(?:\/s)?$/u;
const BIT_UNIT = /^[kKMGTP]?i?(?:bit(?:ov|a|i)?|b)(?:\/s)?$/u;
const DATA_POWERS = [];
for (let k = -4; k <= 4; k++) DATA_POWERS.push(10 ** (3 * k), 1024 ** k);
const hasDataUnit = (x) => x.units.some((u) => DATA_UNIT.test(u));
function isDataStep(a, b, tol) {
  const unit = a.units.find((u) => DATA_UNIT.test(u));
  if (!a.bare || b.bare || !unit || !a.value || !b.value) return false;
  const q = b.value / a.value;
  const near = (c) => Math.abs(q / c - 1) < tol;
  if (DATA_POWERS.some(near)) return true; // ista vrsta enote, druga predpona
  // bit → bajt deli z 8, bajt → bit množi z 8 (smer: 100 Mbit/s = 100 · 8 ni pretvorba)
  return BIT_UNIT.test(unit) ? DATA_POWERS.some((p) => near(p / 8)) : DATA_POWERS.some((p) => near(8 * p));
}

// Enote s predponami (AUDIT-058): vrednost enote v SI kot število pri izbranih vrednostih osnovnih dimenzij. Pri dveh
// različnih izbirah je razmerje dveh količin enako natanko takrat, ko imata isto dimenzijo; takrat je to pravo
// razmerje v SI (72 km/h : 20 m/s = 1). Tako se pretvorba preveri točno, ne po »mantisi« (prej je bil 72 km/h = 200 m/s
// »pretvorba«, ker je 10 = 10ⁿ). Neznana enota (kemijska formula \mathrm{H_2O}, mmHg …) vrne null: velja staro pravilo.
// Osnovne dimenzije: m, kg, s, A, K, mol.
const UNIT_BASES = [
  [1.7, 2.3, 3.1, 0.7, 1.9, 2.9],
  [0.37, 5.3, 0.61, 4.1, 0.53, 1.3],
];
const U = (f, m = 0, kg = 0, sec = 0, a = 0, k = 0, mol = 0) => ({ f, d: [m, kg, sec, a, k, mol] });
const UNITS = {
  m: U(1, 1), g: U(1e-3, 0, 1), t: U(1000, 0, 1), s: U(1, 0, 0, 1), min: U(60, 0, 0, 1), h: U(3600, 0, 0, 1), A: U(1, 0, 0, 0, 1),
  K: U(1, 0, 0, 0, 0, 1), mol: U(1, 0, 0, 0, 0, 0, 1), N: U(1, 1, 1, -2), J: U(1, 2, 1, -2), W: U(1, 2, 1, -3), Wh: U(3600, 2, 1, -2),
  Pa: U(1, -1, 1, -2), bar: U(1e5, -1, 1, -2), atm: U(101325, -1, 1, -2), V: U(1, 2, 1, -3, -1), "Ω": U(1, 2, 1, -3, -2),
  Omega: U(1, 2, 1, -3, -2), C: U(1, 0, 0, 1, 1), Hz: U(1, 0, 0, -1), L: U(1e-3, 3), l: U(1e-3, 3), eV: U(1.602176634e-19, 2, 1, -2),
  cal: U(4.184, 2, 1, -2), T: U(1, 0, 1, -2, -1), F: U(1, -2, -1, 4, 2), M: U(1000, -3, 0, 0, 0, 0, 1), Ah: U(3600, 0, 0, 1, 1),
};
const NO_PREFIX = new Set(["t", "h", "min", "atm", "M"]);
const PREFIXES = { da: 10, h: 100, k: 1e3, M: 1e6, G: 1e9, T: 1e12, d: 0.1, c: 0.01, m: 1e-3, "µ": 1e-6, u: 1e-6, n: 1e-9, p: 1e-12 };
const symbolSI = (name, base) => {
  const val = (x) => x.f * x.d.reduce((p, e, i) => p * base[i] ** e, 1);
  if (UNITS[name]) return val(UNITS[name]);
  for (const p of Object.keys(PREFIXES).sort((x, y) => y.length - x.length)) {
    const u = name.slice(p.length);
    // brez predpone pri t, h, min (»nt« so nukleotidi, ne nanotone)
    if (name.startsWith(p) && UNITS[u] && u && !NO_PREFIX.has(u)) return PREFIXES[p] * val(UNITS[u]);
  }
  return null;
};
// »kgK« (J/(kg\,K) brez presledka): zaporedje znanih enot, najdaljša najprej
function joinedSI(name, base, depth = 0) {
  if (depth > 3) return null;
  for (let i = name.length - 1; i >= 1; i--) {
    const a = symbolSI(name.slice(0, i), base);
    if (a === null) continue;
    const rest = name.slice(i);
    const b = symbolSI(rest, base) ?? joinedSI(rest, base, depth + 1);
    if (b !== null) return a * b;
  }
  return null;
}
const SUP = { "²": 2, "³": 3, "⁻¹": -1, "⁻²": -2, "⁻³": -3 };
/** Vrednost enote (»km/h«, »g/cm^3«, »J/(kg K)«, »kΩ«) v SI pri osnovah base ali null. */
export function unitSI(unit, base = UNIT_BASES[0]) {
  const s = String(unit).replace(/\\Omega/g, "Ω").replace(/\\mu\s*/g, "µ").replace(/μ/g, "µ").replace(/\\cdot|·|⋅|\*|\\,|~/g, " ");
  let expr = "";
  const re = /\s*(?:([A-Za-zµΩ]+)(?:\s*\^\s*(?:\{\s*(-?\d+)\s*\}|(-?\d+))|(⁻?[¹²³]))?|([/()]))/gy;
  let pos = 0;
  while (pos < s.length) {
    re.lastIndex = pos;
    const m = re.exec(s);
    if (!m) return /^\s*$/.test(s.slice(pos)) ? (expr ? evaluate(expr) : null) : null;
    pos = re.lastIndex;
    if (m[5]) {
      expr += m[5];
      continue;
    }
    const v = symbolSI(m[1], base) ?? joinedSI(m[1], base);
    if (v === null) return null;
    const e = m[2] ?? m[3] ?? (m[4] ? SUP[m[4]] : 1);
    expr += ` (${(v ** Number(e)).toExponential(14).replace(/e([+-]\d+)$/, (x, n) => `*10**(${Number(n)})`)}) `;
  }
  if (!expr) return null;
  const v = evaluate(expr);
  return Number.isFinite(v) && v > 0 ? v : null;
}
// Vrednost dela z enotami v SI pri obeh izbirah osnov ali null (kakšne enote ni mogoče prebrati).
// SI_ONE: vse osnove 1, vrednost količine v koherentnih enotah SI (2,58 kN → 2580, 0,3638 mmol → 0,0003638)
const SI_ONE = [1, 1, 1, 1, 1, 1];
function siValues(x, bases = UNIT_BASES) {
  if (!x.units.length || x.units.some((u) => u === "%" || u === "°")) return null;
  const out = [];
  for (const base of bases) {
    const n = normalizeTex(x.tex, x.pct, { unitSub: (u) => unitSI(u, base) });
    if (!n || n.unitFail) return null;
    const v = evaluate(n.expr);
    if (!Number.isFinite(v)) return null;
    out.push(v);
  }
  return out;
}
const sameRatio = (p, q) => Math.abs(p / q - 1) < 1e-6;
function conversionFactorWritten(a, b, relTol = 1e-6) {
  const sa = siValues(a);
  const sb = siValues(b);
  if (!sa || !sb) return false;
  const r = sa[0] / sb[0];
  if (Math.abs(sa[1] / sb[1] / r - 1) > 1e-6) return false;
  const lits = [a, b].filter((x) => !x.bare).flatMap((x) => (x.expr.match(/\d+(?:\.\d+)?/g) || []).map(Number)).filter((n) => n > 1);
  // relTol: zaokrožen rezultat (4756,7 s / 60 ≈ 79,3 min) je še vedno zapisan pretvorbeni faktor
  return lits.some((n) => Math.abs(r * n - 1) <= relTol || Math.abs(r / n - 1) <= relTol);
}

/**
 * Korak med deloma z različnimi enotami (ali brez enote na eni strani), preverjen s pravimi pretvorbami.
 * Vrne null (drži), relativno razliko (ne drži), "skip" (dimenziji se ne ujemata: o tem koda ne sodi) ali
 * undefined (enot ni mogoče prebrati: velja staro pravilo).
 * chainUnits: enote delov verige z eno samo enoto (cilj pretvorbe, npr. m/s v »72 km/h = 72/3,6 = 20 m/s«).
 */
function unitStep(a, b, relTol, chainUnits) {
  const sa = a.units.length ? siValues(a) : null;
  const sb = b.units.length ? siValues(b) : null;
  if ((a.units.length && !sa) || (b.units.length && !sb)) return undefined;
  if (sa && sb) {
    const r = [sa[0] / sb[0], sa[1] / sb[1]];
    if (!sameRatio(r[0], r[1])) return "skip"; // različni dimenziji (vmesni korak formule)
    return Math.abs(r[0] - 1) <= relTol ? null : Math.abs(r[0] - 1);
  }
  // Ena stran brez enote: golo število je ista količina v eni od enot verige (ali v enoti, kot je zapisana).
  // Dve goli števili, le eno z enoto (»1 s ≈ 16,7«, »1200 nt = 400«), sta izjava, ne račun: o tem koda ne sodi.
  if (a.bare && b.bare) return "skip";
  const [bare, withU, si] = sa ? [b, a, sa] : [a, b, sb];
  const cands = [withU.value];
  if (sameRatio(si[0], si[1])) cands.push(si[0]); // brezdimenzijsko: 1000 m / 1 km = 1
  // račun brez enot v koherentnih enotah SI, rezultat s predpono (1000 · 9,81 · 0,25 · 1,05 ≈ 2,58 kN; 0,8²/800 = 0,8 mW)
  const one = siValues(withU, [SI_ONE]);
  if (one) cands.push(one[0]);
  for (const u of chainUnits) {
    const us = UNIT_BASES.map((base) => unitSI(u, base));
    if (us.some((v) => v === null)) return undefined;
    const c = [si[0] / us[0], si[1] / us[1]];
    if (sameRatio(c[0], c[1])) cands.push(c[0]);
  }
  // Račun brez enot je lahko v kateri koli običajni enoti iste količine (0,002 · 180 = 360 mg: g; 0,25 · 2 = 500 mL: L;
  // 2000 · 3 = 6 kWh: Wh; 120/80 = 90 min: h; pregled): rezultat × 10³ᵏ, × 60 ali × 3600. Pri enotah z dolžino tudi
  // 10ⁿ (4 · 25 = 1 m: cm; 540/200 = 2700 kg/m³: g/cm³), kot pred AUDIT-058; napaka ×10ⁿ med zapisanimi enotami
  // (72 km/h = 200 m/s) se še vedno ujame na poti z enotami na obeh straneh.
  // dimenzija enote: eksponent dolžine in ali vsebuje čas (osnove v vrstnem redu m, kg, s, A, K, mol)
  const at = (base) => siValues(withU, [base])?.[0];
  const v1 = at(SI_ONE);
  const dimExp = (i) => {
    const base = SI_ONE.map((x, j) => (j === i ? 2 : 1));
    const v = at(base);
    return v1 && v ? Math.round(Math.log2(v / v1)) : 0;
  };
  const dims = [0, 1, 2, 3, 4, 5].map(dimExp);
  const pureLen = dims[0] !== 0 && dims.slice(1).every((e) => e === 0);
  // čista dolžina, ploščina ali prostornina (cm, dm², cm³): 10ⁿ v koraku dolžinske enote; sicer predpone 10³ᵏ
  // dolžina: razmerja običajnih enot (km, m, dm, cm, mm, µm, nm) na potenco enote, ne vsaka potenca 10
  // (340 · 3 = 10,2 km ni prav: 1020 m = 1,02 km; pregled)
  const LEN = [1e3, 1, 0.1, 0.01, 1e-3, 1e-6, 1e-9];
  // golo število je v eni od teh enot U: rezultat × (enota rezultata v SI) / U
  const sV = v1 / withU.value;
  const pows = pureLen && Number.isFinite(sV) && sV > 0 ? LEN.map((u) => sV / u ** Math.abs(dims[0])) : [-3, -2, -1, 1, 2, 3].map((k) => 10 ** (3 * k));
  // × 60 in × 3600 le, če je v zapisu enote čas (min, h, s, Wh, Ah), ne pri N (s⁻² v dimenziji)
  const times = /(?:^|[^A-Za-z])(?:min|h|s)(?![A-Za-z])|Wh|Ah/.test(withU.units.join(" ")) ? [1, 60, 3600, 1 / 60, 1 / 3600] : [1];
  const scale = [];
  for (const p of [1, ...pows]) for (const t of times) if (p !== 1 || t !== 1) scale.push(p * t);
  const near = (c) => Math.abs(bare.value - c) <= relTol * Math.max(Math.abs(bare.value), Math.abs(c), 1e-12);
  // le, ko veriga nima druge enote (72 km/h = 72/3,6 = 200 m/s: golo število je v eni od enot verige, ne poljubno)
  const only = chainUnits.every((u) => withU.units.length === 1 && u === withU.units[0]);
  const ok = cands.some(near) || (only && scale.some((f) => near(withU.value * f)));
  return ok ? null : Math.abs(bare.value - withU.value) / Math.max(Math.abs(bare.value), Math.abs(withU.value), 1e-12);
}

// LaTeX → preprost aritmetični izraz. Vrne null, če del ni čisto številski.
// pct: "div" bere »25\%« kot 25/100, "unit" kot število 25 z enoto %.
// unitSub (AUDIT-058): enota → število (vrednost enote v SI pri izbranih osnovnih dimenzijah) ali null; enota se tedaj
// v izrazu nadomesti s tem številom, da izraz izračuna količino z enotami (540 g / 200 cm³ → g/cm³). unitFail: enote ni
// bilo mogoče prebrati.
// colon: »:« med števili je deljenje (48 : 6 = 8, slovenski zapis v OŠ; AUDIT-062), razen pri razmerju z več »:«
// (3 : 4 : 5) in pri deljenju z ostankom (vrstica z »ostane«, checkArithmetic tedaj poda colon: false).
export function normalizeTex(tex, pct = "div", { unitSub = null, colon = true } = {}) {
  if (tex.length > 300) return null;
  // »100\ \mu\mathrm{m}«: predpona µ pred enoto
  tex = tex.replace(/\\mu\s*\\(mathrm|text)\s*\{/g, "\\$1{µ");
  let s = tex.replace(/\\,/g, "").replace(/\\left|\\right|\\[!;>]|\\quad|\\qquad|\\ |~/g, " ");
  // »\:« je presledek (kot \;), »:« in »\colon« med števili ali oklepaji deljenje
  s = s.replace(/\\:/g, " ");
  // ura ali trajanje h:mm (»1:30 h«, »8:05«) ni deljenje: dvopičje brez presledkov in dve števki za njim
  if (/(?<![\d.,])\d{1,2}:\d{2}(?!\d)/.test(s)) return null;
  // € pred deljenjem (»45 € : 3«), da ga dvopičje najde za številom
  s = s.replace(/\s*(?:€|\\euro\b|\\EUR\b)/g, " \\EURO ");
  const colons = (s.match(/(?<!\\):|\\colon/g) || []).length;
  if (colons) {
    if (!colon || colons > 1) return null;
    s = s.replace(/([\d)}](?:\s*\\EURO)?)\s*(?:\\colon|:)\s*(?=[\d({]|\\[dt]?frac)/g, "$1 / ");
  }
  const units = [];
  let unitFail = false;
  const sub = (u) => {
    if (!unitSub) return " ";
    const v = unitSub(u);
    if (v === null || !Number.isFinite(v) || v <= 0) {
      unitFail = true;
      return " ";
    }
    const [mant, ex] = v.toExponential(14).split("e");
    return ` (${mant}*10**(${Number(ex)})) `;
  };
  // € (tudi \euro) je enota: 80 € · 0,75 = 60 €; pri pretvorbah (unitSub) je neznana, zato velja staro pravilo
  s = s.replace(/\\EURO/g, () => (units.push("€"), sub("€")));
  // Enote: \mathrm{kW}, \text{cm}^2, \Omega, °, ^\circ
  let label = false;
  s = s.replace(/\\(?:mathrm|text|textrm|textit|operatorname|mathit|mathbf)\s*\{([^{}]*)\}(\s*\^\s*(?:\{[^{}]*\}|\\circ|\w))?/g, (cela, u, e, at, cel) => {
    if (!u.trim()) return " ";
    // AUDIT-087: besedilo z več besedami namesto števila (»\text{št. skupine} - 10«) je oznaka količine, ne enota:
    // izraz ni samo račun (le, ko ji sledi operator ali =; uvod »\text{od tega}\ 3 \cdot 4« ostane). Za številom (»37\ \text{kosov jabolk}«) ostane kot enota; ukazi (\mu m, N \cdot m, ^\circ C) niso besede.
    const besede = u.replace(/\\[A-Za-z]+|\^/g, " ").trim();
    const zaNjo = cel.slice(at + cela.length);
    if (/[\p{L}]{2,}\.?\s+[\p{L}]/u.test(besede) && !/[\d)}]\s*$/.test(cel.slice(0, at)) && /^\s*(?:[-+*/=]|\\(?:cdot|times|div)\b)/.test(zaNjo)) {
      label = true;
      return " ";
    }
    const unit = u.trim() + (e || "").replace(/\s/g, "");
    units.push(unit);
    return sub(unit);
  });
  s = s.replace(/\\(Omega|degree)\b/g, (_, u) => (units.push(u === "degree" ? "°" : u), u === "degree" ? " " : sub("Ω")));
  // AUDIT-123: »\sin 30^\circ«, »\cos(60°)«: kot v stopinjah je argument, ne enota rezultata
  s = s.replace(/\\(sin|cos|tan)\s*(\()?\s*([-−]?\d+(?:(?:\{,\}|[.,])\d+)?)\s*(?:\^\s*(?:\{\\circ\}|\\circ)|°)\s*(\))?/g, (cel, f, o, x, c) =>
    !o === !c ? ` ${f}d(${x.replace("−", "-").replace(/\{,\}|,/, ".")}) ` : cel,
  );
  s = s.replace(/\\log_\s*(?:\{\s*(\d+(?:[.,]\d+)?)\s*\}|(\d))/g, (_, a, b) => ` logb(${(a ?? b).replace(",", ".")}) `);
  s = s.replace(/\\(sin|cos|tan|ln|lg|log)\b/g, " $1 ");
  s = s.replace(/\^\s*(?:\{\\circ\}|\\circ)|°/g, () => (units.push("°"), " "));
  s = s.replace(/\\[dt]?frac\s*\{\s*\}\s*\{\s*\}/g, " "); // ostanek enote m/s
  // Decimalna vejica, ločila stavka, odstotki, operatorji
  // AUDIT-186: pika za tisočice pred decimalno vejico (»1.234{,}5«, »1.234,5«) je nedvoumna: tisočice brez pike
  s = s.replace(/(?<![\d.,])\d{1,3}(?:\.\d{3})+(?=(?:\{,\}|,)\d)/g, (m) => m.replace(/\./g, ""));
  s = s.replace(/\{,\}/g, ".").replace(/(\d),(\d)/g, "$1.$2").replace(/[.,;]\s*$/, "");
  s = s.replace(/\\%/g, () => (pct === "unit" ? (units.push("%"), " ") : "/100"));
  s = s.replace(/\\cdot|\\times/g, "*").replace(/\\div/g, "/").replace(/\\pi\b/g, " pi ");
  s = s.replace(/\\lvert|\\rvert|\\vert/g, "|");
  // Mešano število 2\frac{1}{3} = 2 + 1/3
  s = s.replace(/(\d+(?:\.\d+)?)\s*(\\[dt]?frac\s*\{[^{}]*\}\s*\{[^{}]*\})/g, "($1+$2)");
  // Potence, ulomki, koreni od znotraj navzven
  let prev;
  do {
    prev = s;
    s = s.replace(/\^\s*\{([^{}]*)\}/g, "**($1)");
    s = s.replace(/\\[dt]?frac\s*\{([^{}]*)\}\s*\{([^{}]*)\}/g, "(($1)/($2))");
    s = s.replace(/\\sqrt\s*\[([^\]{}]*)\]\s*\{([^{}]*)\}/g, "root($1,$2)");
    s = s.replace(/\\sqrt\s*\{([^{}]*)\}/g, "sqrt($1)");
    s = s.replace(/\\sqrt\s*(\d+(?:\.\d+)?)/g, "sqrt($1)");
  } while (s !== prev);
  s = s.replace(/\|([^|]*)\|/g, "abs($1)");
  s = s.replace(/[{]/g, "(").replace(/[}]/g, ")").replace(/\^/g, "**");
  // Zapis a · 10ⁿ je eno število: 3,97 · 10⁻¹⁹ / 1,602 · 10⁻¹⁹ pomeni (3,97 · 10⁻¹⁹) / (1,602 · 10⁻¹⁹).
  // AUDIT-087: ne, ko je mantisa sama eksponent (10**4 * 10**1 je 10⁵, ne 10**(4·10))
  // »\log 2 \cdot 10^3«: log(2000) ali (log 2)·10³? brez sodbe (pregled #1267)
  if (/\b(?:sin|cos|tan|ln|lg|log|logb\([^()]*\))\s+\d+\.?\d*\s*\*\s*10\s*\*\*/.test(s)) return null;
  s = s.replace(/(?<!\*\*\s*\(?\s*|[\d.])(\d+\.?\d*)\s*\*\s*10\s*\*\*\s*(\(\s*[-+]?\d+\s*\)|[-+]?\d+)/g, "($1*10**$2)");
  s = s.replace(/[*/]\s*$/, "").replace(/\(\s*\)/g, "").trim(); // ostanek po odstranjeni enoti
  if (label || !/\d/.test(s)) return null;
  // AUDIT-123: funkcija ob »enoti« (\mathrm{pH} - \log …, \operatorname{arsh}) je oznaka ali druga funkcija: brez sodbe
  if (units.length && /\b(?:sind|cosd|tand|sin|cos|tan|logb|log|ln|lg)\b/.test(s)) return null;
  // (enako, ko je funkcija na eni strani enačaja, »enota« na drugi: \operatorname{arsh}\frac{3}{4} = \ln 2; checkChain)
  if (/[^\d\s.+\-*/(),]/.test(s.replace(WORDS, ""))) return null;
  // Golo število: 6,5 | -36 | (1.602*10**(-19))
  const lit = s.match(/^-?\(?(-?\d+(?:\.\d+)?)(?:\*10\*\*\(?([-+]?\d+)\)?)?\)?$/);
  const bare = !!lit;
  const mantissa = bare ? lit[1].replace("-", "") : "";
  const decimals = bare ? (mantissa.split(".")[1] || "").length : null;
  const exp = bare && lit[2] ? Number(lit[2]) : 0;
  const ulp = bare ? 10 ** (exp - decimals) : null;
  const trailingZeros = bare && !mantissa.includes(".") ? (mantissa.match(/0*$/) || [""])[0].length : 0;
  const maxLiteral = Math.max(0, ...(s.match(/\d+\.?\d*/g) || []).map(Number));
  // razmerje količin z enotama (50 cm : 2 m = 1 : 4) ni deljenje števil
  if (colons && units.length >= 2) return null;
  const fn = /\b(?:sind|cosd|tand|sin|cos|tan|logb|log|ln|lg)\b/.test(s);
  return { expr: s, units, bare, ulp, exp, trailingZeros, maxLiteral, tex, pct, unitFail, fn };
}

// Majhen razčlenjevalnik: števila, + - * / **, oklepaji, sqrt/root/abs/pi, implicitno množenje (2 pi, 2(3+4)).
// Dve števili zapored (»1 30« iz »1 h 30 min«) nista izraz → NaN.
// logE: »log« brez osnove je naravni logaritem (univerza, angleščina); privzeto desetiški (srednja šola).
export function evaluate(expr, { logE = false } = {}) {
  const toks = [];
  const re = /\s*(\d+\.?\d*|\.\d+|\*\*|[+\-*/(),]|[a-z]+)/gy;
  let m;
  let pos = 0;
  while (pos < expr.length) {
    re.lastIndex = pos;
    m = re.exec(expr);
    if (!m) {
      if (/^\s*$/.test(expr.slice(pos))) break;
      return NaN;
    }
    pos = re.lastIndex;
    const t = m[1];
    const last = toks[toks.length - 1];
    const isNum = /^[\d.]/.test(t);
    const isValueStart = isNum || t === "(" || t === "pi" || t === "sqrt" || t === "root" || t === "abs" || FUNCS.has(t);
    const prevIsValueEnd = last && (/^[\d.]/.test(last) || last === ")" || last === "pi");
    if (isNum && last && /^[\d.]/.test(last)) return NaN;
    if (isValueStart && prevIsValueEnd) toks.push("×"); // vrinjeno množenje (funkcije ločijo od zapisanega)
    toks.push(t);
  }
  let i = 0;
  const peek = () => toks[i];
  const next = () => toks[i++];
  const expect = (t) => {
    if (next() !== t) throw new Error("syntax");
  };
  function atom() {
    const t = next();
    if (t === undefined) throw new Error("eof");
    if (t === "(") {
      const v = sum();
      expect(")");
      return v;
    }
    if (t === "pi") return Math.PI;
    if (FUNCS.has(t)) {
      const base = t === "logb" ? (expect("("), sum()) : null;
      if (base !== null) {
        expect(")");
        if (peek() === "×") next(); // »logb(2) 8«: razčlenjevalnik vrine množenje pred argument
      }
      const from = i;
      let a;
      if (peek() === "(") {
        next();
        a = sum();
        expect(")");
      } else if (/^[\d.]/.test(peek() ?? "")) {
        a = Number(next());
        // »\ln 2\pi«, »\log 25 \cdot 4«: je to ln(2π) ali ln(2)·π? Brez oklepaja dvoumno (pregled #1267).
        if (["*", "/", "×"].includes(peek())) throw new Error("ambiguous");
      }
      else throw new Error("arg");
      // »\log 10^3«, »\sin^2«: dvoumno, brez sodbe
      if (peek() === "**") throw new Error("ambiguous");
      // Kotna funkcija brez stopinj le z π v argumentu (sin(π/6)); »\sin 30« je lahko 30° ali 30 rad.
      if (/^(sin|cos|tan)$/.test(t) && !toks.slice(from, i).includes("pi")) throw new Error("unit");
      const rad = (x) => (x * Math.PI) / 180;
      if (t === "sin" || t === "sind") return Math.sin(t === "sind" ? rad(a) : a);
      if (t === "cos" || t === "cosd") return Math.cos(t === "cosd" ? rad(a) : a);
      if (t === "tan" || t === "tand") return Math.tan(t === "tand" ? rad(a) : a);
      if (t === "ln" || (t === "log" && logE)) return Math.log(a);
      if (t === "log" || t === "lg") return Math.log10(a);
      return Math.log(a) / Math.log(base);
    }
    if (t === "sqrt" || t === "abs" || t === "root") {
      expect("(");
      const a = sum();
      let b;
      if (t === "root") {
        expect(",");
        b = sum();
      }
      expect(")");
      if (t === "sqrt") return Math.sqrt(a);
      if (t === "abs") return Math.abs(a);
      return a % 2 === 1 && b < 0 ? -((-b) ** (1 / a)) : b ** (1 / a);
    }
    if (/^[\d.]/.test(t)) return Number(t);
    throw new Error("token " + t);
  }
  function power() {
    const base = atom();
    if (peek() === "**") {
      next();
      return base ** unary();
    }
    return base;
  }
  function unary() {
    if (peek() === "-") return (next(), -unary());
    if (peek() === "+") return (next(), unary());
    return power();
  }
  function product() {
    let v = unary();
    while (peek() === "*" || peek() === "/" || peek() === "×") v = next() === "/" ? v / unary() : v * unary();
    return v;
  }
  function sum() {
    let v = product();
    while (peek() === "+" || peek() === "-") v = next() === "+" ? v + product() : v - product();
    return v;
  }
  try {
    const v = sum();
    if (i !== toks.length) return NaN;
    return v;
  } catch {
    return NaN;
  }
}

// Polovica zadnjega izpisanega mesta: 6,5 → 0,05; 1,602·10⁻¹⁹ → 0,0005·10⁻¹⁹; pri »≈« tudi 4 600 000 → 50 000.
const halfUlp = (x, approx) => 0.5 * (approx && x.trailingZeros && x.ulp === 1 ? 10 ** x.trailingZeros : x.ulp);

// Izraz brez deljenja, korenov in π (le števila, + − · in cele potence): njegova vrednost je točna.
// Števila z največ 4 veljavnimi mesti: večja (41 135) so pogosto zaokrožen vmesni rezultat (2 · 41 135 = 82 271).
const sig = (n) => n.replace(".", "").replace(/^0+/, "").replace(/0+$/, "").length;
const exactExpr = (x) => !/[/a-z]/.test(x.expr) && !/\*\*\s*\(?\s*-/.test(x.expr) && (x.expr.match(/\d+(?:\.\d+)?/g) || []).every((n) => sig(n) <= 4);

// Primerja dva izračunana dela. Vrne null (ujema se), "skip" (pretvorba, ustreznica, izjava) ali relativno razliko.
function compare(a, b, approx, loose, afterData = false, chainUnits = []) {
  const diff = Math.abs(a.value - b.value);
  const scale = Math.max(Math.abs(a.value), Math.abs(b.value), 1e-12);
  // 1 % rezultata (zaokrožanje, 3,14 za π) ali polovica zadnjega mesta; pri ocenah 15 %.
  // Pri odštevanju skoraj enakih števil (39,9 − 39,8 ≈ 0) 1 % operandov.
  const cancel = /\d\s*-/.test(a.expr) || /\d\s*-/.test(b.expr);
  let tol = (loose ? 0.15 : 0.01) * (cancel ? Math.max(scale, a.maxLiteral, b.maxLiteral) : scale);
  let ratioTol = 0.01;
  for (const x of [a, b]) {
    if (!x.bare) continue;
    tol = Math.max(tol, halfUlp(x, approx));
    ratioTol = Math.min(0.03, Math.max(ratioTol, halfUlp(x, approx) / Math.max(Math.abs(x.value), 1e-12)));
  }
  // Točna števila (cela in končne decimalke, le + − · in potence, brez »≈«, ocen in deljenja): rezultat je točen, zato
  // velja le pol zadnjega zapisanega mesta (AUDIT-061). Prej je 1 % operandov spustil 305 − 7 = 297 in 1000 − 1 = 990.
  // Dve goli števili (»0 = 8« ni res) ostaneta izjava kot prej.
  if (!approx && !loose && !(a.bare && b.bare) && exactExpr(a) && exactExpr(b) && a.units.join() === b.units.join()) {
    // pol zadnjega mesta: zapisanega rezultata ali zaokroženega vmesnega števila (20 + 1,5 · 5,71 = 20 + 8,57)
    const decOf = (xs) => Math.max(0, ...xs.flatMap((x) => (x.expr.match(/\d+\.\d+/g) || []).map((n) => n.split(".")[1].length)));
    // zaokrožen vmesni korak z decimalkami (10 · 3 − 4,905 · 3² = 30 − 44,1): šteje natančnost zapisa na desni
    const dec = !b.bare && decOf([b]) > 0 ? decOf([b]) : decOf([a, b]);
    // Z decimalnim podatkom je rezultat lahko zaokrožen na desetice ali tisočice (9,81 · 125 = 1230, 0,5 · 1500 · 25² =
    // 469 000): ničle na koncu golega rezultata takrat štejejo kot zaokrožitev (pregled #1011).
    const rounded = dec > 0;
    const t = Math.max(...[a, b].map((x) => (x.bare ? halfUlp(x, rounded) : 0)), 0.5 * 10 ** -dec * (a.bare && b.bare ? 0 : 1), 1e-9 * scale);
    if (diff <= t * (1 + 1e-9) + 1e-12) return null; // 8,565 → 8,57 (zaokroženo navzgor)
    return diff / scale;
  }
  const ua = a.units.join();
  const ub = b.units.join();
  // Različne enote (ali enota le na eni strani): prava pretvorba s predponami (AUDIT-058), razen pri enotah podatkov,
  // odstotkih in stopinjah. Preveri se tudi, ko sta števili enaki (50 N · 2 cm = 100 J: enote ne ustrezajo).
  const pctDeg = [a, b].some((x) => x.units.includes("%") || x.units.includes("°"));
  if (ua !== ub && !pctDeg && !hasDataUnit(a) && !hasDataUnit(b)) {
    let rel0 = loose ? 0.15 : approx ? 0.02 : 0.01;
    for (const x of [a, b]) if (x.bare) rel0 = Math.max(rel0, halfUlp(x, approx) / Math.max(Math.abs(x.value), 1e-12));
    const u0 = unitStep(a, b, rel0, chainUnits);
    if (u0 === null) return null;
    // Razlika enot je enaka golemu številu v računu (0,6 cm/min · 60 = 36 cm/h: 60 je min → h): pretvorba, ne napaka.
    if (typeof u0 === "number" && !conversionFactorWritten(a, b, rel0)) return u0;
  }
  if (diff <= tol + 1e-12) return null;
  if (a.units.includes("%") !== b.units.includes("%")) return "skip"; // 20 % = 60 €
  if (a.units.includes("°") !== b.units.includes("°")) return "skip"; // 150° = 5π/6
  if (ua !== ub && !hasDataUnit(a) && !hasDataUnit(b)) {
    // relativna toleranca po pretvorbi: 1 % (ocene 15 %) ali pol zadnjega mesta zapisanega števila (3142 cm³ ≈ 3,1 L)
    let rel = loose ? 0.15 : 0.01;
    for (const x of [a, b]) if (x.bare) rel = Math.max(rel, halfUlp(x, approx) / Math.max(Math.abs(x.value), 1e-12));
    const u = unitStep(a, b, rel, chainUnits);
    if (u !== undefined) return u;
  }
  if (a.bare && b.bare) return "skip"; // 1 eV = 1,602·10⁻¹⁹ J, 10 m = 1000 cm, »0 = 4«
  if (ua !== ub && (a.units.length || b.units.length)) {
    if (hasDataUnit(a) || hasDataUnit(b)) {
      if (!afterData && isDataStep(a, b, ratioTol)) return "data"; // 2 MB = 2 · 10⁶ · 8, 100 Mbit/s = 100/8
    } else if (!afterData && (a.bare || b.bare) && isConversionRatio(a.value, b.value, ratioTol)) return "skip"; // 3 kg = 3 · 100 = 300 dag
  }
  return diff / scale;
}

const fmt = (v) => String(Number(v.toPrecision(6))).replace(".", ",");

function checkChain(tex, pct, loose, colon = true, logE = false) {
  const parts = tex.split(SEP); // del, ločilo, del, …
  let prev = null;
  let checked = 0;
  const mismatches = [];
  let afterData = false; // prejšnji korak je bil sprejeta pretvorba enot podatkov
  // enote delov z eno samo enoto: možni cilji pretvorbe za golo število (72/3,6 = 20 ob »20 m/s«)
  const chainUnits = [];
  for (let k = 0; k < parts.length; k += 2) {
    const n = normalizeTex(parts[k], pct);
    if (n?.units.length === 1 && !chainUnits.includes(n.units[0])) chainUnits.push(n.units[0]);
  }
  for (let k = 0; k < parts.length; k += 2) {
    const n = normalizeTex(parts[k], pct, { colon });
    const value = n ? evaluate(n.expr, { logE }) : NaN;
    if (!Number.isFinite(value)) {
      prev = null;
      afterData = false;
      continue;
    }
    const cur = { ...n, value };
    // AUDIT-123: funkcija na eni strani, »enota« na drugi (\operatorname{arsh}\frac{3}{4} = \ln 2): ni primerljivo
    if (prev && (prev.fn || cur.fn) && (prev.units.length || cur.units.length)) {
      prev = cur;
      continue;
    }
    if (prev) {
      const r = compare(prev, cur, parts[k - 1] !== "=", loose, afterData, chainUnits);
      afterData = r === "data";
      if (r !== "skip" && r !== "data") checked++;
      // lhs, op, rhs, lv, units: za opombo brez modela v sprotnem preverjanju (AUDIT-060, »$7 \cdot 8 = 54$ ne drži«)
      if (typeof r === "number") mismatches.push({ left: fmt(prev.value), right: fmt(cur.value), rel: r, lhs: parts[k - 2].trim(), op: parts[k - 1], rhs: parts[k].trim(), lv: prev.value, rv: cur.value, units: !!(prev.units?.length || cur.units?.length) });
    }
    prev = cur;
  }
  return { checked, mismatches };
}

export function checkArithmetic(body) {
  const mismatches = [];
  let checked = 0;
  // Razdelek za vsako vrstico (da izpustimo Pogoste napake in Preveri se).
  const lines = body.split("\n");
  const skipLine = [];
  let skipSection = false;
  lines.forEach((l, i) => {
    const h = l.match(/^## +(.*)/);
    if (h) skipSection = /^(pogoste|preveri)/i.test(h[1].trim());
    skipLine[i] = skipSection || SKIP_LINE.test(l);
  });
  const lineOf = (idx) => body.slice(0, idx).split("\n").length - 1;
  const re = /\$\$([\s\S]+?)\$\$|(^|[^\\$])\$([^$\n]+?)\$/g;
  let m;
  while ((m = re.exec(body))) {
    const tex = m[1] ?? m[3];
    const line = lineOf(m.index + (m[2] ? m[2].length : 0));
    if (skipLine[line]) continue;
    if (!SEP.test(tex) || SKIP_TEX.test(tex)) continue;
    const loose = LOOSE_LINE.test(lines[line] || "");
    // Odstotek je lahko količnik (25 % · 80 = 20) ali enota (0,10 · 100 = 10 %): velja ugodnejše branje, branje kot
    // enota pa le, kadar je % na koncu dela (»= 10 %«, »· 100 %«), ne sredi računa (»20 % · 60 = 3« je 20 % od 60; AUDIT-062).
    const colon = !/ostan|ostal|ostanek|remainder|razmerj/i.test(lines[line] || "");
    let r = checkChain(tex, "div", loose, colon);
    // »\log« brez osnove: desetiški ali naravni, napaka le, če ne drži nobeno branje (AUDIT-123)
    if (r.mismatches.length && /\\log(?!_)/.test(tex)) {
      const e = checkChain(tex, "div", loose, colon, true);
      if (e.mismatches.length < r.mismatches.length) r = e;
    }
    if (r.mismatches.length && tex.includes("\\%") && tex.split(SEP).every((p) => !p.includes("\\%") || /\\%(?:\s|\\[ ,;!]|\\(?:mathrm|text)\s*\{[^{}]*\})*[.,;]*$/.test(p))) {
      const u = checkChain(tex, "unit", loose, colon);
      if (u.mismatches.length < r.mismatches.length) r = u;
    }
    checked += r.checked;
    for (const x of r.mismatches) mismatches.push({ line: line + 1, tex: tex.trim().slice(0, 80), ...x });
  }
  // AUDIT-123: koren z besedami (»$81$ je kvadratni koren iz $729$«) se preveri kot »$\sqrt{729} = 81$«
  lines.forEach((l, i) => {
    if (skipLine[i]) return;
    for (const { tex } of proseRoots(l)) {
      const r = checkChain(tex, "div", LOOSE_LINE.test(l));
      checked += r.checked;
      for (const x of r.mismatches) mismatches.push({ line: i + 1, tex, ...x });
    }
  });
  return { checked, mismatches };
}

// »$10,000$«, »$10.000$«: tisočice ali decimalke? (pregled #1267) Tri števke za ločilom: brez sodbe.
const NUM_TEX = String.raw`\$\s*(\d+(?:(?:\{,\}|[.,])(?!\d{3}(?!\d))\d+)?)\s*\$`;
const ROOT_DEG = { kvadratni: 2, drugi: 2, tretji: 3, kubični: 3, četrti: 4, square: 2, cube: 3, fourth: 4 };
const ROOT_SL = String.raw`(?:(kvadratni|drugi|tretji|kubični|četrti)\s+)?koren\s+(?:iz|števila)\s+`;
const ROOT_EN = String.raw`the\s+(square|cube|fourth)\s+root\s+of\s+`;
const PROSE_ROOT = [
  // »$A$ je (kvadratni) koren iz $B$«, »$A$ is the square root of $B$«
  [new RegExp(`${NUM_TEX}\\s+(?:je|is)\\s+(?:${ROOT_SL}|${ROOT_EN})${NUM_TEX}`, "giu"), (m) => ({ deg: m[2] || m[3], a: m[1], b: m[4] })],
  // »Torej je $A$ kvadratni koren iz $B$« (»je« pred številom)
  [new RegExp(`(?<!\\p{L})je\\s+${NUM_TEX}\\s+${ROOT_SL}${NUM_TEX}`, "giu"), (m) => ({ deg: m[2], a: m[1], b: m[3] })],
  // »(kvadratni) koren iz $B$ je $A$«, »the square root of $B$ is $A$«
  [new RegExp(`(?:${ROOT_SL}|${ROOT_EN})${NUM_TEX}\\s+(?:je|is)\\s+(?:enak\\s+|equal\\s+to\\s+)?${NUM_TEX}`, "giu"), (m) => ({ deg: m[1] || m[2], a: m[4], b: m[3] })],
];
// Vprašanje, pogoj ali preizkus (»Ali je $9$ koren iz $81$?«, »če je …«, »preveri, ali …«) ni trditev.
const NOT_CLAIM = /(?<!\p{L})(?:ali|če|whether|if|is it|preveri|check|recimo|denimo|predpostavimo|misli\p{L}*|pravi\p{L}*|piše|piši|reci|učen\p{L}*|says?|suppose)(?!\p{L})/iu;
// Za številom A se trditev konča (»$3$ koren iz $2$«, »$2$ krat«, »$5$-kratnik« so del izraza, pregled #1267).
const CLAIM_END = /^\s*(?:[.,;:!»«")]|$|(?:in|and|ter|zato|ker|torej|so)(?!\p{L}))/u;
// Pred »koren« neznan red (peti, šesti, n-ti) ali računska operacija (»… krat koren iz«): brez sodbe.
const ROOT_BEFORE_BAD = /(?:(?<!\p{L})(?:\p{L}+i|n-ti)|krat|times|plus|minus|deljeno|[·+\-−])\s*$/iu;

export function proseRoots(line) {
  const out = [];
  const seen = []; // prekrivajoči se zadetki vzorcev štejejo enkrat
  for (const [re, get] of PROSE_ROOT) {
    re.lastIndex = 0;
    let m;
    while ((m = re.exec(line))) {
      const before = line.slice(Math.max(0, m.index - 200), m.index).split(/[.!?;]\s/).pop();
      const rest = line.slice(m.index + m[0].length, m.index + m[0].length + 300);
      const after = rest.split(/[.!;]\s|[.!;]$/)[0];
      if (NOT_CLAIM.test(before) || after.includes("?") || !CLAIM_END.test(rest)) continue;
      // »Koren iz $18$ je $3$ koren iz $2$«: že prej v stavku koren; »peti koren«, »… krat koren iz«
      const rootAt = m[0].search(/koren|root/i);
      if (/koren|root/i.test(before) || ROOT_BEFORE_BAD.test(before + m[0].slice(0, rootAt).replace(/(?:kvadratni|drugi|tretji|kubični|četrti|the\s+(?:square|cube|fourth))\s+$/iu, ""))) continue;
      if (seen.some(([a, b]) => m.index < b && a < m.index + m[0].length)) continue;
      seen.push([m.index, m.index + m[0].length]);
      const { deg, a, b } = get(m);
      const n = ROOT_DEG[(deg || "kvadratni").toLowerCase()];
      out.push({ tex: `${n === 2 ? "\\sqrt" : `\\sqrt[${n}]`}{${b}} = ${a}` });
    }
  }
  return out;
}
