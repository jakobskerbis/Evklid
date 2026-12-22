// Skupni pomočniki in podatki za dodatne oblike nalog iz kemije (oblike-kem-os8.js, oblike-kem-snovi.js, oblike-kem-os9.js).
import { choice } from "./vrzeli-util.js";
import { formulaTex, atomCount } from "./kem.js";
import { sz } from "./tek-util.js";
import { checkAnswer, roundHalfUp } from "../check.js";
import { stevilo, izberi, needsRounding, qty, tx } from "./oblike-pomocniki.js";

/** Formula v TeX brez $: f("H2SO4") → \mathrm{H_{2}SO_{4}}. */
export const f = (s) => `\\mathrm{${formulaTex(s)}}`;
/** Formula v besedilu: ff("CO2") → $\mathrm{CO_{2}}$. */
export const ff = (s) => `$${f(s)}$`;
/** Ion v TeX brez $: ion("Ca", 2) → \mathrm{Ca^{2+}}; naboj 0 da atom. */
export const ion = (s, q) => (q ? `\\mathrm{${formulaTex(s)}^{${Math.abs(q) === 1 ? "" : Math.abs(q)}${q > 0 ? "+" : "-"}}}` : f(s));

/** Zaokrožene relativne atomske mase, kot jih dobi učenec v besedilu naloge. */
export const AR = { H: 1, C: 12, N: 14, O: 16, Na: 23, Mg: 24, S: 32, K: 39, Ca: 40 };
export const molska = (s) => Object.entries(atomCount(s)).reduce((v, [e, n]) => v + AR[e] * n, 0);
/** Vsota atomskih mas z indeksi: "3 \cdot 12 + 8 \cdot 1". */
export const molskaTex = (s) => Object.entries(atomCount(s)).map(([e, n]) => (n === 1 ? `${AR[e]}` : `${n} \\cdot ${AR[e]}`)).join(" + ");
/** Atomske mase kot podatki: ["A_r(\mathrm{H}) = 1", …]. */
export const arPodatki = (s) => Object.keys(atomCount(s)).map((e) => `A_r(\\mathrm{${e}}) = ${AR[e]}`);

/** Samostalnik ob števniku: kol(3, ["molekula", "molekuli", "molekule", "molekul"]) → "molekule". */
export const kol = (n, [ena, dve, tri, pet]) => {
  const k = n % 100;
  return k === 1 ? ena : k === 2 ? dve : k === 3 || k === 4 ? tri : pet;
};

/** Rezultat na d decimalk; natančen rezultat brez odvečnih ničel: rez(135, 1, "g") → "= 135\\ \\mathrm{g}". */
export const rez = (x, d, unit) => {
  const v = Math.round(x * 1e9) / 1e9;
  return needsRounding(v, d) ? `\\approx ${qty(tx(v, d), unit)}` : `= ${qty(tx(v), unit)}`;
};
/** Razmerje kot ulomek; imenovalca 1 ne pišemo. */
export const ulomek = (a, b) => (b === 1 ? `${a}` : `\\dfrac{${a}}{${b}}`);

/** Število delcev v tožilniku (»ima …«): protone(3) → "$3$ protone". */
const delci = (oblike) => (n) => `$${n}$ ${kol(n, oblike)}`;
export const protone = delci(["proton", "protona", "protone", "protonov"]);
export const nevtrone = delci(["nevtron", "nevtrona", "nevtrone", "nevtronov"]);
export const elektrone = delci(["elektron", "elektrona", "elektrone", "elektronov"]);
/** Predlog s/z pred (tudi decimalnim) številom: s 40 g, z 80 g, s 72,8 g, z 0,5 g. */
export const predlogSZ = (x) => (x < 1 ? "z" : sz(Math.trunc(x)));

/** Vprašanje z izbiro brez računa: ok je pravilna možnost, wrong = [[možnost, zakaj ni prava], …] (vzamemo 3). */
export const vpr = (r, text, ok, wrong, hint, solution) => ({ text, answer: choice(r, ok, wrong), hint, data: false, formula: false, solution });

/** Naboj v kemijskem zapisu: nabojOzn(2) → "2+", nabojOzn(-1) → "1−". */
export const nabojOzn = (q) => (q === 0 ? "0" : `${Math.abs(q)}${q > 0 ? "+" : "−"}`);

// »Koliko gramov …?« → tudi »24 gramov«, »0,2 mol/dm³« ipd. (check.js pozna samo oznako enote)
const ENOTE_BESEDE = {
  g: ["gramov", "grama", "grame", "gram"],
  kg: ["kilogramov", "kilograma", "kilograme", "kilogram"],
  L: ["litrov", "litra", "litre", "liter"],
  mL: ["mililitrov", "mililitra", "mililitre", "mililiter"],
  mol: ["molov", "mola", "mole"],
  kJ: ["kilojoulov", "kilojoula", "kilojoule"],
  "mol/L": ["mol/l", "M", "mol/dm3", "mol/dm³", "mmol/mL", "mmol/ml"],
};

/** Številska naloga; vrednost očistimo napake zapisa s plavajočo vejico, da je natančen rezultat res natančen. */
export const st = (o) => {
  const enote = [...(ENOTE_BESEDE[o.unit] ?? []), ...(o.extra?.unitAlternatives ?? [])];
  const extra = enote.length ? { ...o.extra, unitAlternatives: enote } : o.extra;
  const t = stevilo({ ...o, extra, value: Math.round(o.value * 1e9) / 1e9 });
  return o.given ? t : { ...t, data: false }; // brez podatkov: vse je že v besedilu ali enačbi
};

/**
 * Trditve o snovi teme: ena pravilna med tremi napačnimi ali ena napačna med tremi pravilnimi.
 * oCem je mestnik (»o kovinah«), T so pravilne trditve, F napačne z razlago [[trditev, zakaj ne drži], …].
 */
export function trditve(r, oCem, T, F, hint) {
  if (r.next() < 0.5) {
    const ok = r.pick(T);
    return vpr(r, `Katera trditev ${oCem} je pravilna?`, ok, F, hint, `Pravilna trditev: ${ok}`);
  }
  const [bad, why] = r.pick(F);
  return vpr(r, `Katera trditev ${oCem} ni pravilna?`, bad, T.map((t) => [t, "Ta trditev je pravilna; iščemo napačno."]), hint, `Napačna trditev: ${bad}\n${why}`);
}

/** Prvih 20 elementov: simbol, ime, rodilnik, Z, masno število najpogostejšega izotopa, skupina, perioda. */
export const EL20 = [
  ["H", "vodik", "vodika", 1, 1, 1, 1],
  ["He", "helij", "helija", 2, 4, 18, 1],
  ["Li", "litij", "litija", 3, 7, 1, 2],
  ["Be", "berilij", "berilija", 4, 9, 2, 2],
  ["B", "bor", "bora", 5, 11, 13, 2],
  ["C", "ogljik", "ogljika", 6, 12, 14, 2],
  ["N", "dušik", "dušika", 7, 14, 15, 2],
  ["O", "kisik", "kisika", 8, 16, 16, 2],
  ["F", "fluor", "fluora", 9, 19, 17, 2],
  ["Ne", "neon", "neona", 10, 20, 18, 2],
  ["Na", "natrij", "natrija", 11, 23, 1, 3],
  ["Mg", "magnezij", "magnezija", 12, 24, 2, 3],
  ["Al", "aluminij", "aluminija", 13, 27, 13, 3],
  ["Si", "silicij", "silicija", 14, 28, 14, 3],
  ["P", "fosfor", "fosforja", 15, 31, 15, 3],
  ["S", "žveplo", "žvepla", 16, 32, 16, 3],
  ["Cl", "klor", "klora", 17, 35, 17, 3],
  ["Ar", "argon", "argona", 18, 40, 18, 3],
  ["K", "kalij", "kalija", 19, 39, 1, 4],
  ["Ca", "kalcij", "kalcija", 20, 40, 2, 4],
].map(([s, ime, rod, Z, A, sk, per]) => ({ s, ime, rod, Z, A, sk, per }));
export const el = (s) => EL20.find((e) => e.s === s);

/** Enoatomni ioni prvih 20 elementov: [simbol, naboj]. */
export const IONI = [["Li", 1], ["Na", 1], ["K", 1], ["Be", 2], ["Mg", 2], ["Ca", 2], ["Al", 3], ["F", -1], ["Cl", -1], ["O", -2], ["S", -2], ["N", -3], ["P", -3]];
/** Naboj s predznakom: naboj(2) → "+2". */
export const naboj = (q) => (q > 0 ? `+${q}` : `${q}`);

/** Razporeditev elektronov po lupinah za Z ≤ 20: lupine(13) → [2, 8, 3]. */
export function lupine(Z) {
  const out = [];
  let ostalo = Z;
  for (const najvec of [2, 8, 8, 2]) {
    if (ostalo <= 0) break;
    out.push(Math.min(najvec, ostalo));
    ostalo -= najvec;
  }
  return out;
}

const raven = (level) => Math.min(3, Math.max(1, level || 1));
/** Predvidena napaka, ki bi jo preverjanje sprejelo kot »izračun je pravilen, popravi zaokroževanje« (npr. 6 pri 5,9). */
const napakaPreblizu = ({ answer: a }) =>
  a.type === "number" && (a.mistakes ?? []).some((m) => checkAnswer(a, `${roundHalfUp(m.value, a.decimals ?? 3)}`.replace(".", ",") + (a.unit ? ` ${a.unit}` : "")).kind !== "wrong");
/** Generator iz oblik po ravneh: V je { 1: [...], 2: [...], 3: [...] } ali funkcija (raven, tema) => [...]. */
export const gen = (id, topics, V) => ({
  id,
  topics,
  gen: (level, r, topic) => {
    const oblike = typeof V === "function" ? V(raven(level), topic) : V[raven(level)];
    let t = izberi(r, oblike);
    for (let i = 0; i < 20 && napakaPreblizu(t); i++) t = izberi(r, oblike); // isti r, zato isto seme še vedno da isto nalogo
    return t;
  },
});
