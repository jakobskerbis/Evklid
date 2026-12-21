// Skupni pomočniki za dodatne oblike nalog OŠ (oblike-mat-os.js, oblike-fiz-os.js): zapis količin, rubrika »Podatki« in
// sestava naloge v enaki obliki kot pri generatorjih v mat.js in fiz.js (ta ju ne izvozita).
import { roundHalfUp } from "../check.js";
import { tx, withMistakes } from "./mat.js";

export { tx, eqs, withMistakes } from "./mat.js";

const unitTex = (u) => (u.startsWith("\\") ? u : `\\mathrm{${u.replace("²", "^2").replace("³", "^3")}}`);
/** Količina z enoto za LaTeX: qty("2{,}5", "cm") → "2{,}5\ \mathrm{cm}". */
export const qty = (val, unit) => (unit ? `${val}\\ ${unitTex(unit)}` : `${val}`);
/** Vrstica podatka: dat("a", tx(a), "cm") → "a = 5\ \mathrm{cm}". Vrednost mora biti zapisana enako kot v besedilu. */
export const dat = (sym, val, unit) => `${sym} = ${qty(val, unit)}`;
export const needsRounding = (x, d) => d != null && Math.abs(x - roundHalfUp(x, d)) > 1e-9;
/** Rezultat: "= 4{,}5\ \mathrm{cm}" oz. "\approx 4{,}51\ \mathrm{cm}", če je bilo treba zaokrožiti. */
export const res = (x, d, unit) => `${needsRounding(x, d) ? "\\approx" : "="} ${qty(tx(x, d), unit)}`;
export const deg = (x) => `${x}^\\circ`;

export const EUR = "\\text{€}";
export const G = 9.81;
export const G_TEX = "9{,}81";

const UNIT_ALT = { "°": ["stopinj", "stopinje"], "€": ["eur", "evrov", "evra"], "%": ["odstotkov", "odstotka", "odstotke"], h: ["ur", "ure", "uri", "ura"] };

/**
 * Naloga s številskim odgovorom.
 * @param {object} o text, value, unit (za odgovor), decimals, extra (alsoAccept …), mistakes [[vrednost, razlaga]],
 *   hint, given [vrstice podatkov], find [simboli], formula, solution
 */
export function stevilo({ text, value, unit, decimals, extra = {}, mistakes = [], hint, given, find, formula, solution }) {
  // Celo število ne potrebuje navodila za zaokroževanje (rezultat je natančen).
  if (decimals != null && Number.isInteger(value)) {
    text = text.replace(/ in zaokroži na [^.$]*\./, ".").replace(/ (?:Rezultat )?[Zz]aokroži na [^.$]*\./, "");
    decimals = undefined;
  }
  const answer = { type: "number", value, ...(unit ? { unit } : {}), ...(decimals != null ? { decimals } : {}), ...(UNIT_ALT[unit] ? { unitAlternatives: UNIT_ALT[unit] } : {}), ...extra };
  return { text, answer: withMistakes(answer, mistakes), hint, data: { given, find }, formula, solution };
}

/** Naloga z izbiro: options[index] je pravilna, why[i] razlaga napačne možnosti (null pri pravilni). */
export function izbira({ text, options, index, why, hint, given, find, formula, solution }) {
  return { text, answer: { type: "choice", options, index, why }, hint, data: { given, find }, formula, solution };
}

/** Izbere obliko naloge: variants so funkcije (r) => naloga; izbira porabi eno žrebanje. */
export const izberi = (r, variants) => r.pick(variants)(r);
