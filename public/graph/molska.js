// Kemijska formula v znanstvenem kalkulatorju: M(H2SO4) je molska masa žveplove kisline (98,08 g/mol),
// tudi sredi računa: m = 0,5 · M(H₂SO₄), 2 = n · M(NaCl). Brez DOM (preizkusi v test/formula-calc.test.js).
// Kalkulator M(…) ne pozna, zato vsako formulo zamenjamo s spremenljivko M_kem0, M_kem1 … z vrednostjo iz
// periodnega sistema in v zapisu rezultata (TeX) spet pokažemo M(H₂SO₄). M brez oklepaja ostane spomin (MR).
import { molarMass, splitCharge } from "./toolscore.js";
import { MASSES } from "./pse-data.js";

// formula in na koncu morda naboj iona: Fe3+, Fe^3+, Fe³⁺, SO4^2−, NH4+ (M(Fe³⁺) = M(Fe), naboj mase ne spremeni);
// ^-1 ni naboj, ampak potenca: M(C^-1) ostane spomin krat C⁻¹
const KEM = /^[A-Z([][A-Za-z0-9₀-₉()[\]·•*×.]*(?:\^\{?\d*[+\-−–]\}?|[⁰¹²³⁴⁵⁶⁷⁸⁹]*[⁺⁻]|\d*[+\-−–])?$/;

/**
 * TeX kemijske formule: H2SO4 → \mathrm{H_{2}SO_{4}}, CuSO4·5H2O → \mathrm{CuSO_{4}\cdot 5H_{2}O},
 * Fe3+ → \mathrm{Fe}^{3+}, NH4+ → \mathrm{NH_{4}}^{+} (naboj po splitCharge).
 */
export function chemTex(f) {
  const { body, charge } = splitCharge(f);
  const q = charge ? `^{${Math.abs(charge) > 1 ? Math.abs(charge) : ""}${charge > 0 ? "+" : "-"}}` : "";
  const s = body
    .replace(/[₀-₉]/g, (c) => String(c.charCodeAt(0) - 0x2080))
    .replace(/[·•*×.]/g, "·")
    .replace(/(\d+)/g, (m, d, i, str) => (i === 0 || str[i - 1] === "·" ? m : `_{${m}}`))
    .replace(/·/g, "\\cdot ");
  return `\\mathrm{${s}}${q}`;
}

/**
 * Poišče M(formula) v vnosu. Vrne null, če ga ni; sicer { text, vars, fix(r) }: text je vnos s spremenljivkami
 * namesto M(…), vars njihove molske mase, fix(r) pa v rezultatu zamenja imena spremenljivk z M(formula).
 */
export function chemSub(text) {
  const src = String(text ?? "");
  if (!/M\s*\(/.test(src)) return null;
  const found = [];
  let out = "";
  let i = 0;
  while (i < src.length) {
    const at = src.indexOf("M", i);
    if (at < 0) break;
    let o = at + 1;
    while (src[o] === " ") o++;
    if (src[o] !== "(" || /[A-Za-z_α-ωΑ-Ω]/.test(src[at - 1] || "")) {
      out += src.slice(i, at + 1);
      i = at + 1;
      continue;
    }
    // zaklepaj, ki zapre M( … ); vmes so lahko oklepaji formule: M(Ca(OH)2)
    let d = 0;
    let c = o;
    for (; c < src.length; c++) {
      if (src[c] === "(") d++;
      else if (src[c] === ")" && --d === 0) break;
    }
    const f = src.slice(o + 1, c).trim();
    // koeficient 2–9 spredaj velja za celo formulo: M(2H2O) = 2·M(H2O), M(2Fe3+) = 2·M(Fe), M(2CuSO4·5H2O) =
    // 2·M(CuSO4·5H2O) (AUDIT-104); M(12C) ostane brez pomena (izotop ogljik-12, ne 12 atomov)
    const lead = /^([2-9])(?=[A-Z([])/.exec(f);
    const body = lead ? f.slice(1) : f;
    const r0 = c < src.length && KEM.test(body) ? molarMass(body.replace(/×/g, "·"), MASSES) : null;
    const r = r0 && lead && Number.isFinite(r0.M) ? { ...r0, M: Number(lead[1]) * r0.M } : r0;
    if (!r || r.error || !Number.isFinite(r.M)) {
      out += src.slice(i, at + 1);
      i = at + 1;
      continue;
    }
    let k = found.findIndex((x) => x.f === f);
    if (k < 0) k = found.push({ f, M: r.M }) - 1;
    out += `${src.slice(i, at)}M_(kem${k})`;
    i = c + 1;
  }
  if (!found.length) return null;
  out += src.slice(i);
  const vars = Object.fromEntries(found.map((x, k) => [`M_kem${k}`, x.M]));
  // TeX pokaže M(H₂SO₄); v besedilu (telo funkcije, graf, ukaz za »Po korakih«) ostane število
  const fixStr = (s) => s.replace(/M_\{kem(\d+)\}/g, (m, k) => `M(${chemTex(found[k].f)})`).replace(/M_\(kem(\d+)\)/g, (m, k) => `(${Number(found[k].M.toPrecision(12))})`);
  const fix = (r) => {
    if (typeof r === "string") return fixStr(r);
    if (Array.isArray(r)) return r.map(fix);
    if (r && typeof r === "object") return Object.fromEntries(Object.entries(r).map(([key, v]) => [key, fix(v)]));
    return r;
  };
  return { text: out, vars, fix };
}

const SUB = "₀₁₂₃₄₅₆₇₈₉";
/**
 * Besedilo za vnos v kalkulator iz periodnega sistema: »H2SO4« → »M(H₂SO₄)«, »CuSO4·5H2O« → »M(CuSO₄·5H₂O)«.
 * Naboj iona (Fe3+, SO4^2-, NH4+; splitCharge) odpade, ker ne spremeni molske mase: Fe3+ → M(Fe), en atom
 * železa. Vrne null, če kalkulator formule ne bi prebral.
 */
export function chemText(formula) {
  const f = splitCharge(formula)
    .body.replace(/[⁰¹²³⁴⁵⁶⁷⁸⁹]+$/, "")
    .replace(/[*•×]/g, "·")
    .replace(/\.(?=\d*[A-Z])/g, "·")
    .replace(/[₀-₉]/g, (c) => String(c.charCodeAt(0) - 0x2080))
    .replace(/(\d+)/g, (m, d, i, s) => (i === 0 || s[i - 1] === "·" ? m : [...m].map((x) => SUB[x]).join("")));
  const text = `M(${f})`;
  return f && chemSub(text) ? text : null;
}

/** M(…) zamenja s številom (za »Po korakih«, ki molskih mas ne pozna): »2 = n·M(NaCl)« → »2 = n·58.44«. */
export function chemNumbers(text) {
  const k = chemSub(text);
  if (!k) return text;
  return k.text.replace(/M_\(kem(\d+)\)/g, (m, i) => String(Number(k.vars[`M_kem${i}`].toPrecision(12))));
}
