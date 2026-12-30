// Točen zapis ničel kvadratne funkcije za simulacije kvadratne funkcije, enačbe in neenačbe (AUDIT-365: −2/3 ni −0,67, √2 ni 1,41).
// Koeficienti so večkratniki 1/16 (koraki drsnikov, pri temenski obliki a·p²), zato računamo s celimi števili. Dogovor o zapisu je kot v
// mat-algebra.js: ulomek, razen če ima decimalni zapis največ dve mesti; koren natančno, z dodanim približkom »≈«.
import { fmt, tfmt, gcd } from "./kit.js";

const krajsaj = (p, q) => {
  const g = (gcd(Math.abs(p), Math.abs(q)) || 1) * (q < 0 ? -1 : 1);
  return [p / g || 0, q / g];
};
// Ulomek p/q: { tex, txt, v }
export function ulomek(p, q) {
  [p, q] = krajsaj(p, q);
  const v = p / q;
  if ((100 * p) % q === 0) return { tex: tfmt(v), txt: fmt(v), v };
  const n = Math.abs(p);
  return { tex: `${p < 0 ? "-" : ""}\\frac{${n}}{${q}}`, txt: `${p < 0 ? "−" : ""}${n}/${q}`, v };
}
// Količnik dveh koeficientov (−b/a, c/a, −b/(2a)).
export const kolicnik = (u, v) => ulomek(Math.round(16 * u), Math.round(16 * v));

// (p + z·s√r)/q, z = ±1, r > 1 brez kvadratnih deliteljev
function koren(p, z, s, r, q) {
  const v = (p + z * s * Math.sqrt(r)) / q;
  const m = z < 0;
  const kTex = `${s === 1 ? "" : s}\\sqrt{${r}}`, kTxt = `${s === 1 ? "" : s}√${r}`;
  const tex = p ? `${p < 0 ? "-" : ""}${Math.abs(p)} ${m ? "-" : "+"} ${kTex}` : `${m ? "-" : ""}${kTex}`;
  const txt = p ? `${p < 0 ? "−" : ""}${Math.abs(p)} ${m ? "−" : "+"} ${kTxt}` : `${m ? "−" : ""}${kTxt}`;
  return {
    tex: `${q === 1 ? tex : !p && m ? `-\\frac{${kTex}}{${q}}` : `\\frac{${tex}}{${q}}`} \\approx ${tfmt(v)}`,
    txt: `${q === 1 ? txt : `${p ? `(${txt})` : txt}/${q}`} ≈ ${fmt(v)}`,
    v,
    priblizek: true,
  };
}

// Ničle ax² + bx + c (a ≠ 0) po velikosti: [], [dvojna] ali [manjša, večja].
export function nicleKvadratne(a, b, c) {
  let [A, B, C] = [a, b, c].map((x) => Math.round(16 * x));
  const g = gcd(gcd(Math.abs(A), Math.abs(B)), Math.abs(C)) * (A < 0 ? -1 : 1);
  [A, B, C] = [A / g, B / g, C / g];
  const D = B * B - 4 * A * C;
  if (D < 0) return [];
  if (D === 0) return [ulomek(-B, 2 * A)];
  let s = 1, r = D;
  for (let k = 2; k * k <= r; k++) while (r % (k * k) === 0) [r, s] = [r / (k * k), s * k];
  if (r === 1) return [ulomek(-B - s, 2 * A), ulomek(-B + s, 2 * A)];
  const d = gcd(gcd(Math.abs(B), s), 2 * A);
  return [-1, 1].map((z) => koren(-B / d || 0, z, s / d, r, (2 * A) / d));
}
