// Liki in telesa (katalog RIC 4.7): ploščina, obseg, površina in prostornina osnovnih likov in teles iz besedila
// naloge (»Izračunaj prostornino krogle s polmerom r = 3 cm.«). Podatki so oznake z vrednostmi (r, v, a, b, c, d);
// rezultat je točen (tudi s π in koreni, vrednosti.js). Odgovor sme imeti enoto (»36π cm³«), enota se ne preverja.
// Več teles, manjkajoč podatek ali nejasno vprašanje: napaka (brez sodbe).
import { vrednost, enakaVrednost } from "./vrednosti.js";

export const LEAN_TELESA = Object.freeze(["num_024"]);

// [telo, količina] → formula s spremenljivkami
const FORMULE = {
  "krog|ploscina": "π*r^2",
  "krog|obseg": "2*π*r",
  "kvadrat|ploscina": "a^2",
  "kvadrat|obseg": "4*a",
  "pravokotnik|ploscina": "a*b",
  "pravokotnik|obseg": "2*a + 2*b",
  "kocka|prostornina": "a^3",
  "kocka|povrsina": "6*a^2",
  "kvader|prostornina": "a*b*c",
  "kvader|povrsina": "2*(a*b + b*c + a*c)",
  "krogla|prostornina": "4/3*π*r^3",
  "krogla|povrsina": "4*π*r^2",
  "valj|prostornina": "π*r^2*v",
  "valj|povrsina": "2*π*r^2 + 2*π*r*v",
  "valj|plasc": "2*π*r*v",
  "stozec|prostornina": "1/3*π*r^2*v",
};
const TELESA = [
  ["krogla", /krogl/i],
  ["krog", /\bkrog(?!l)/i],
  ["kvadrat", /kvadrat(?!n)/i],
  ["pravokotnik", /pravokotnik/i],
  ["kocka", /kock/i],
  ["kvader", /kvader|kvadr(?!at)/i],
  ["valj", /valj/i],
  ["stozec", /sto[žz]/i],
];
const KOLICINE = [
  ["prostornina", /prostornin/i],
  ["povrsina", /povr[šs]in/i],
  ["plasc", /pla[šs][čc]/i],
  ["ploscina", /plo[šs][čc]in/i],
  ["obseg", /obseg/i],
];
// polmer iz premera: »premer d = 6« → r = 3
function podatki(naloga) {
  const out = {};
  for (const m of naloga.matchAll(/\b([rvabcd])\s*=\s*(\d+(?:[.,]\d+)?(?:\s*\/\s*\d+)?)/g)) {
    if (m[1] in out) throw Error("podatek dvakrat");
    out[m[1]] = m[2].replace(",", ".");
  }
  if ("d" in out) {
    if ("r" in out) throw Error("r in d");
    out.r = `(${out.d})/2`;
  }
  return out;
}

export function primerjajTelo(naloga, odgovor) {
  const s = String(naloga);
  const telo = TELESA.filter(([, re]) => re.test(s)).map(([k]) => k);
  const kol = KOLICINE.filter(([, re]) => re.test(s)).map(([k]) => k);
  if (telo.length !== 1 || kol.length !== 1) throw Error("vprašanje");
  const f = FORMULE[`${telo[0]}|${kol[0]}`];
  if (!f) throw Error("formula");
  const p = podatki(s);
  const potrebni = [...new Set(f.match(/\b[rvabc]\b/g))];
  if (potrebni.some((k) => !(k in p))) throw Error("manjka podatek");
  const izraz = f.replace(/\b([rvabc])\b/g, (k) => `(${p[k]})`);
  const prava = vrednost(izraz);
  // enota na koncu odgovora (cm², m³, dm …) in »V = «
  const o = String(odgovor)
    .trim()
    .replace(/[.!]+$/, "")
    .replace(/^[A-Za-z]\w*\s*=\s*/, "")
    .replace(/\s*(?:mm|cm|dm|m|km)(?:\^?[23]|²|³)?$/, "")
    .replace(/(\d),(\d)/g, "$1.$2");
  if (enakaVrednost(vrednost(o), prava)) return { izid: "enako", lean: LEAN_TELESA };
  if (/\d\.\d/.test(o)) throw Error("decimalni odgovor: morda zaokrožitev");
  return { izid: "napaka", lean: LEAN_TELESA };
}
