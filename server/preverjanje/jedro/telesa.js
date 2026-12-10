// Liki in telesa (katalog RIC 4.7): ploščina, obseg, površina in prostornina osnovnih likov in teles iz besedila
// naloge (»Izračunaj prostornino krogle s polmerom r = 3 cm.«). Podatki so oznake z vrednostmi (r, v, a, b, c, d);
// rezultat je točen (tudi s π in koreni, vrednosti.js). Odgovor sme imeti enoto (»36π cm³«), enota se ne preverja.
// Več teles, manjkajoč podatek ali nejasno vprašanje: napaka (brez sodbe).
import { vrednost, enakaVrednost, preveriZaokrozitev } from "./vrednosti.js";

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
  "kocka|diagonala": "sqrt(3*a^2)",
  "kvader|diagonala": "sqrt(a^2 + b^2 + c^2)",
  "trapez|ploscina": "(a + c)/2*v",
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
  ["trapez", /trapez/i],
];
const KOLICINE = [
  ["diagonala", /telesn\w* diagonal/i],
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

export function primerjajTelo(naloga, odgovor, { veriga = false } = {}) {
  const s = String(naloga);
  // del telesa, sestavljena telesa, pretvorbe enot in zaokroževanje: formula iz tabele ne velja ali odgovor ni točen
  // telesna diagonala kocke ali kvadra je v tabeli; ploskovna diagonala ni
  if (/pol(?:krog|valj|sto|kock|kvad)|[čc]etrt|votl|prisekan|izsek|odsek|krožn\w* lok|v[čc]rtan|o[čc]rtan|(?<!telesn[a-zčšž]*\s)diagonal|zaokro|pribli[žz]|decimal|lit[e]?r|pretvor|sestavljen|skupaj|razlik/i.test(s))
    throw Error("posebna naloga");
  const enote = new Set([...s.matchAll(/\d\s*(mm|cm|dm|km|m)(?![a-zšžč])/gi)].map((m) => m[1].toLowerCase()));
  if (enote.size > 1) throw Error("različne enote");
  const telo = TELESA.filter(([, re]) => re.test(s)).map(([k]) => k);
  const kol = KOLICINE.filter(([, re]) => re.test(s)).map(([k]) => k);
  if (telo.length !== 1 || kol.length !== 1) throw Error("vprašanje");
  const f = FORMULE[`${telo[0]}|${kol[0]}`];
  if (!f) throw Error("formula");
  const p = podatki(s);
  const potrebni = [...new Set(f.match(/\b[rvabc]\b/g))];
  if (potrebni.some((k) => !(k in p))) throw Error("manjka podatek");
  // odvečen ali protisloven podatek (»kvadrata s stranicama a = 3 in b = 4«, »r = 3 in v = 4« pri krogu): brez sodbe
  const dani = Object.keys(p).filter((k) => !(k === "r" && "d" in p));
  if (dani.some((k) => !(k === "d" ? potrebni.includes("r") : potrebni.includes(k)))) throw Error("odvečen podatek");
  const izraz = f.replace(/\b([rvabc])\b/g, (k) => `(${p[k]})`);
  const prava = vrednost(izraz);
  // veriga v odgovoru (»P = 4/3·π·3^3 = 36π«): če kak drug obrazec iz tabele s temi podatki da isto vrednost,
  // iz verige ne vemo, ali je učenec uporabil pravi obrazec, zato brez sodbe (pravo število po napačnem obrazcu)
  if (veriga) {
    for (const [kljuc, g] of Object.entries(FORMULE)) {
      if (g === f) continue;
      const sprem = [...new Set(g.match(/\b[rvabc]\b/g))];
      if (!sprem.every((k) => k in p)) continue;
      let druga;
      try {
        druga = vrednost(g.replace(/\b([rvabc])\b/g, (k) => `(${p[k]})`));
      } catch {
        continue;
      }
      if (enakaVrednost(druga, prava)) throw Error(`veriga: isto vrednost da tudi ${kljuc}`);
    }
  }
  // enota na koncu odgovora (cm², m³, dm …) in »V = «
  const eo = /(mm|cm|dm|km|m)(\^?[23]|²|³)?\s*$/i.exec(String(odgovor).trim().replace(/[.!]+$/, ""));
  if (eo && enote.size === 1 && !enote.has(eo[1].toLowerCase())) throw Error("druga enota v odgovoru");
  // potenca enote mora ustrezati količini (cm³ za prostornino, cm² za ploščino, cm za obseg)
  const potenca = eo ? (eo[2] ? (/[3³]/.test(eo[2]) ? 3 : 2) : 1) : null;
  if (potenca && potenca !== { prostornina: 3, povrsina: 2, plasc: 2, ploscina: 2, obseg: 1, diagonala: 1 }[kol[0]]) throw Error("enota ne ustreza količini");
  // oznaka v odgovoru mora ustrezati količini (»r = 36π« za prostornino ni odgovor)
  const oz = /^\s*([A-Za-z]\w*)\s*=/.exec(String(odgovor));
  const DOVOLJENE = { prostornina: ["V"], povrsina: ["P", "S", "Pov"], plasc: ["pl", "Pl", "M"], ploscina: ["P", "S", "p"], obseg: ["o", "O"], diagonala: ["D", "d"] };
  if (oz && !DOVOLJENE[kol[0]].includes(oz[1])) throw Error("oznaka ne ustreza količini");
  const o = String(odgovor)
    .trim()
    .replace(/[.!]+$/, "")
    .replace(/^[A-Za-z]\w*\s*=\s*/, "")
    .replace(/\s*(?:mm|cm|dm|m|km)(?:\^?[23]|²|³)?$/, "")
    .replace(/(\d),(\d)/g, "$1.$2");
  const vo = vrednost(o);
  if (enakaVrednost(vo, prava)) return { izid: "enako", lean: LEAN_TELESA };
  if (/\d\.\d/.test(o)) throw Error("decimalni odgovor: morda zaokrožitev");
  preveriZaokrozitev(vo, prava);
  return { izid: "napaka", lean: LEAN_TELESA };
}
