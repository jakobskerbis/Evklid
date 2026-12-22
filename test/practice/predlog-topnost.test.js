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
  const z = ["0", "0{,}5", "1", "1{,}5", "2", "8", "9", "10", "11", "12", "18", "20", "21", "22", "28", "80", "95".replace("5", "1"), "200", "1000000", "2000", "10 000", "1\\,000\\,000"];
  const s = ["3", "4", "5", "6", "7", "7,5", "13", "14", "17", "23", "24", "30", "57", "64", "100", "163", "300", "1000", "1991", "1\\,200", "100 000", "5.000"];
  for (const n of z) assert.equal(predlogPred(n), "z", n);
  for (const n of s) assert.equal(predlogPred(n), "s", n);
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
  ];
  for (const [prej, potem] of primeri) {
    assert.equal(popraviPredlog(prej), potem);
    assert.equal(popraviPredlog(potem), potem, "drugi klic ničesar ne spremeni");
  }
  // sekunde, spremenljivke, formule, druge besede in vrednosti, ki niso besedilo
  for (const x of ["po 3 s 8 m", "čas $2$ s 8 krat", "$t = 3\\ s 8$", "$z 5$", "element Z 14", "z x = 5", "vas 8", "s tremi", "brez 5", "z $-5$", null, undefined, 5]) assert.equal(popraviPredlog(x), x);
});

test("nobena slovenska naloga nima napačnega predloga s/z pred številom", () => {
  let n = 0;
  for (const g of GENERATORS) {
    if (g.langs) continue;
    for (const level of [1, 2, 3]) {
      for (let s = 1; s <= 8; s++) {
        const t = generateTask(g.topics[0], level, s, "sl", g.minYear ?? g.maxYear ?? null, g.id);
        for (const x of [t.text, t.hint, ...[].concat(t.solution || []), ...(t.answer.options || []), ...(t.answer.mistakes || []).map((m) => m?.why)]) {
          assert.equal(popraviPredlog(x), x, `${g.id} ${level} ${s}`);
          n += 1;
        }
      }
    }
  }
  assert.ok(n > 50000, String(n));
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
