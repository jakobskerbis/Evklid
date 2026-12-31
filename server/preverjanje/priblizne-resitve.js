// AUDIT-325: rešitve, ki jih reševalnik da le približno (x⁴ − 3x² + x = 0: x₁ ≈ −1,8794, x₂ = 0, x₃ ≈ 0,3473 …), niso
// v solverValues. Pravilno zaokrožena vrednost »x = 0,3473« je bila zato »napačna« (primerjava le z x₂ = 0). Sodba »ne«
// ob približnih rešitvah: »da«, kadar ima enačba ničlo v intervalu zaokrožitve zapisa (menjava predznaka, le pri
// polinomski enačbi), »ne«, kadar je vrednost daleč od vseh približnih rešitev, sicer brez sodbe kode.
import { texToText, prep } from "../../public/scan/solvecore.js";
import { parse, compile, calcText } from "../../public/graph/math.js";

const stevilo = (s) => {
  const t = String(s).replace(/\{,\}/g, ",").replace(/\s/g, "").replace(/[−–]/g, "-").replace(",", ".");
  return /^-?\d+(?:\.\d+)?$/.test(t) ? Number(t) : null;
};
const decimalke = (s) => /[.,](\d+)\s*$/.exec(String(s).replace(/\{,\}/g, ","))?.[1].length ?? 0;

// približne rešitve iz zapisa reševalnika: { v, x, tol } (tol: pol enote zadnjega mesta)
export function priblizneResitve(answerTex) {
  const out = [];
  for (const part of String(answerTex || "").split(/,?\s*\\quad\s*|;/)) {
    const m = /^\s*([a-zA-Z])(?:_\{?\d+\}?)?\s*\\approx([^=]+)$/.exec(part);
    const x = m ? stevilo(texToText(m[2].replace(/\{,\}/g, ","))) : null;
    if (x !== null) out.push({ v: m[1], x, tol: 0.5 * 10 ** -decimalke(texToText(m[2].replace(/\{,\}/g, ","))) });
  }
  return out;
}

function nicklaVIntervalu(problem, v, x, h) {
  const strani = String(problem).split("=");
  const polinom = new RegExp(`^[\\d\\s+\\-−*^().,${v}]+$`);
  if (strani.length !== 2 || !strani.every((t) => polinom.test(t))) return false;
  try {
    const [L, R] = strani.map((t) => compile(parse(calcText(prep(t), { comma: false }))));
    const F = (t) => {
      const [a, b] = [L({ [v]: t }), R({ [v]: t })];
      return typeof a === "number" && typeof b === "number" ? a - b : NaN;
    };
    const ys = [x - h, x, x + h].map(F);
    return ys.every(Number.isFinite) && (ys.includes(0) || Math.sign(ys[0]) !== Math.sign(ys[2]));
  } catch {
    return false;
  }
}

/** k: sodba kode ("da", "ne", "nejasno"); p: naloga iz presolve; v, zapis: učenčeva neznanka in vrednost; r: verifyAi. */
export function sodbaPribliznih(k, p, v, zapis, r = {}) {
  if (k !== "ne" || r.zunajObmocja || !/\\approx/.test(p?.answerTex || "")) return k;
  const ap = priblizneResitve(p.answerTex).filter((s) => s.v === v);
  const x = stevilo(zapis);
  if (!ap.length || x === null) return k;
  const h = 0.5 * 10 ** -decimalke(zapis) * (1 + 1e-9);
  if (nicklaVIntervalu(p.problem, v, x, Math.max(h, 1e-12 * Math.max(1, Math.abs(x))))) return "da";
  return ap.every((s) => Math.abs(x - s.x) > s.tol + h + 1e-3 * Math.max(1, Math.abs(s.x))) ? "ne" : "nejasno";
}
