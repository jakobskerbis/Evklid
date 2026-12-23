// Predlog s/z pred številom v nalogah (server/practice/predlog.js) in koncentracije pod topnostjo v nalogah o pH.
import test from "node:test";
import assert from "node:assert/strict";
import { GENERATORS, generateTask } from "../../server/practice/index.js";
import { popraviPredlog, predlogPred } from "../../server/practice/predlog.js";

const naloge = (id, level, n = 400, lang = "sl") => {
  const topic = GENERATORS.find((g) => g.id === id).topics[0];
  return Array.from({ length: n }, (_, i) => generateTask(topic, level, i + 1, lang, null, id)).filter(Boolean);
};

test("predlogPred: kot število preberemo", () => {
  const z = ["0", "0{,}5", "1", "1{,}5", "2", "8", "9", "10", "11", "12", "18", "20", "21", "22", "28", "80", "95".replace("5", "1"), "200", "1000000", "1000000000", "2000000", "2000", "10 000", "1\\,000\\,000", "0,125", "-3", "−5"];
  const s = ["3", "4", "5", "6", "7", "7,5", "13", "14", "17", "23", "24", "30", "57", "64", "100", "163", "300", "1000", "1991", "1\\,200", "100 000", "5.000", "3000000", "+2"];
  for (const n of z) assert.equal(predlogPred(n), "z", n);
  for (const n of s) assert.equal(predlogPred(n), "s", n);
  assert.match(predlogPred("8".repeat(400)), /^[sz]$/); // zelo dolgo število se ne zatakne
});

test("popraviPredlog: popravi samo predlog", () => {
  const primeri = [
    ["Razred s $9$ dijaki", "Razred z $9$ dijaki"],
    ["deli z 6.", "deli s 6."],
    ["segrejemo s $12\\ ^\\circ\\mathrm{C}$ na $20$", "segrejemo z $12\\ ^\\circ\\mathrm{C}$ na $20$"],
    ["Zlitina (z 5 %) s 8 in z 7", "Zlitina (s 5 %) z 8 in s 7"],
    ["Z $6$ pomnoži vse. S 2 deli.", "S $6$ pomnoži vse. Z 2 deli."],
    ["vrsta\nz 4 členi", "vrsta\ns 4 členi"],
    ["deljivo z $$5$$", "deljivo s $$5$$"],
    ["ostanek $17^{9812}$ z 7?", "ostanek $17^{9812}$ s 7?"],
    ["polje $B = 2\\ \\mathrm{T}$ s $250$ obrati", "polje $B = 2\\ \\mathrm{T}$ z $250$ obrati"],
    ["deli z $\\frac{3}{2}$ ali s $\\dfrac{1}{2}$", "deli s $\\frac{3}{2}$ ali z $\\dfrac{1}{2}$"],
    ["pomnoži z $\\sqrt{15} + 3$", "pomnoži s $\\sqrt{15} + 3$"],
    ["sorazmeren z $(4, 2, 4)$", "sorazmeren s $(4, 2, 4)$"],
    ["ohladi s $-7\\ {}^\\circ\\mathrm{C}$ na -9", "ohladi z $-7\\ {}^\\circ\\mathrm{C}$ na -9"],
    ["pomnoži z $\\binom{7}{1} = 7$", "pomnoži s $\\binom{7}{1} = 7$"],
    ["deli 12 z 5 in z 6", "deli 12 s 5 in s 6"],
    ["z 1. januarjem in s 2. razredom", "s 1. januarjem in z 2. razredom"],
  ];
  for (const [prej, potem] of primeri) {
    assert.equal(popraviPredlog(prej), potem);
    assert.equal(popraviPredlog(potem), potem, "drugi klic ničesar ne spremeni");
  }
  // sekunde, spremenljivke, formule, druge besede in vrednosti, ki niso besedilo
  for (const x of ["po 3 s 8 m", "čas $2$ s 8 krat", "$t = 3\\ s 8$", "$z 5$", "element Z 14", "z x = 5", "vas 8", "s tremi", "brez 5", "Atomi: S 2, O 4", "z $-5$", null, undefined, 5]) assert.equal(popraviPredlog(x), x);
});

// Neodvisno pravilo: prva črka prebrane besede (ne uporablja predlog.js).
const ENICE = ["nič", "ena", "dva", "tri", "štiri", "pet", "šest", "sedem", "osem", "devet", "deset", "enajst", "dvanajst", "trinajst", "štirinajst", "petnajst", "šestnajst", "sedemnajst", "osemnajst", "devetnajst"];
const DESETICE = ["", "", "dvajset", "trideset", "štirideset", "petdeset", "šestdeset", "sedemdeset", "osemdeset", "devetdeset"];
function beri(n) {
  if (n < 20) return ENICE[n];
  if (n < 100) return n % 10 ? ENICE[n % 10] : DESETICE[n / 10];
  if (n < 1000) return n < 200 ? "sto" : ENICE[Math.floor(n / 100)];
  if (n < 1e6) return n < 2000 ? "tisoč" : beri(Math.floor(n / 1000));
  return n < 2e6 ? "milijon" : beri(Math.floor(n / 1e6));
}
const predlogBesede = (b) => (/^[ptkfhcčsš]/i.test(b) ? "s" : "z");
const SEKUNDE = /\d\$?\s*$/; // »po 3 s 8 m«

test("nobena slovenska naloga nima napačnega predloga s/z", () => {
  let n = 0;
  const napake = new Set();
  for (const g of GENERATORS) {
    if (g.langs) continue;
    for (const topic of g.topics.slice(0, 3)) for (const level of [1, 2, 3]) {
      for (let s = 1; s <= 8; s++) {
        const t = generateTask(topic, level, s, "sl", g.minYear ?? g.maxYear ?? null, g.id);
        for (const x of [t.text, t.hint, ...[].concat(t.solution || []), ...(t.answer.options || []), ...(t.answer.mistakes || []).map((m) => m?.why)]) {
          if (typeof x !== "string") continue;
          for (const m of x.matchAll(/(^|[\s(»„])([szSZ])[  ](\$*\s*(?:\\[dt]?(?:frac|binom)\{)?(\d+)(?!\d)(?!\d*[  .]\d{3})(?!\\,)|[a-zčšž]{2,})/g)) {
            const prej = x.slice(0, m.index + m[1].length);
            if ((m[2] === "s" && SEKUNDE.test(prej)) || (m[2] === m[2].toUpperCase() && !/(^|[.!?:\n]\s*)$/.test(prej))) continue;
            const beseda = m[4] ? beri(Number(m[4])) : m[3];
            // »po 3 s vozi«, »premica s je« – ne predlog
            if (!m[4] && /^(in|ali|je|sta|so|vozi|enakomerno|enak|enaka|oddaljen[aio]?|ležijo|vrednost|ustreza)$/.test(beseda)) continue;
            n += 1;
            if (m[2].toLowerCase() !== predlogBesede(beseda)) napake.add(`${g.id} ${level} ${s}: …${x.slice(Math.max(0, m.index - 25), m.index + 25)}`);
          }
        }
      }
    }
  }
  assert.deepEqual([...napake], []);
  assert.ok(n > 5000, String(n));
});

test("pH: koncentracija ne presega topnosti", () => {
  const najvec = (t) => Math.max(...[...t.text.matchAll(/([\d{},.]+)\\?\$? ?(?:\\ \\mathrm\{)?mol\/L/g)].map((m) => Number(m[1].replace("{,}", ".").replace(",", "."))));
  const pregled = (id, level, vzorec, meja, lang) => {
    const vse = naloge(id, level, 800, lang).filter((t) => vzorec.test(t.text));
    assert.ok(vse.length > 5, `${id} ${level}`);
    for (const t of vse) assert.ok(najvec(t) <= meja, t.text);
  };
  pregled("uni-ph", 2, /benzojske/, 0.02);
  pregled("tek-kem-ph", 2, /benzojska/, 0.02);
  pregled("exk-ph", 2, /Ca\(OH\)/, 0.02, "en");
  for (const id of ["uni-ph", "tek-kem-ph"]) {
    const l3 = naloge(id, 3, 400);
    assert.ok(l3.some((t) => t.text.includes("mlečne kisline")));
    for (const t of l3) assert.doesNotMatch(t.text, /benzojsk/);
  }
  const kalcij = naloge("gim-ph-dop", 3, 800).filter((t) => t.text.includes("kalcijevega"));
  assert.ok(kalcij.length > 5);
  for (const t of kalcij) assert.match(t.text, /kalcijevega hidroksida \(\$c = 0\{,\}02\\ /);
});
