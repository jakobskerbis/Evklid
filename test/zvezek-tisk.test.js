// PDF in tisk (ideja 17): stran kot vektorska slika SVG (papir, označevalnik pod črnilom, barve kot na platnu), okence.
import { test } from "node:test";
import assert from "node:assert/strict";
import { svgStrani, potSvg, htmlIzvoza } from "../public/zvezek/tisk.js";
import { PERO_BARVE, OZN_BARVA } from "../public/zvezek/poteza.js";

const crta = (a, b, n = 8) => Array.from({ length: n + 1 }, (_, i) => [a[0] + ((b[0] - a[0]) * i) / n, a[1] + ((b[1] - a[1]) * i) / n, 0.6]);

test("svg strani: predloga, poteze v pravem vrstnem redu in barvah, pot za piko", () => {
  const poteze = [
    { o: "pero", b: "rdeca", d: 0, pts: crta([100, 100], [300, 140]) },
    { o: "oznacevalec", b: "rumena", d: 1, pts: crta([90, 120], [310, 120]) },
    { o: "pero", b: "modra", d: 1, r: 1, pts: [[100, 300], [500, 300]] },
    { o: "pero", b: "<script>", d: 0, pts: crta([100, 400], [200, 420]) },
  ];
  const svg = svgStrani({ predloga: "karo", poteze });
  assert.ok(svg.startsWith("<svg") && svg.includes('viewBox="0 0 800 1120"'));
  assert.ok(svg.includes("M560 0V1120"), "delitev strani");
  assert.ok(svg.indexOf(OZN_BARVA) < svg.indexOf(PERO_BARVE.rdeca), "označevalnik pod črnilom");
  assert.ok(svg.includes(`stroke="${PERO_BARVE.modra}"`) && svg.includes('stroke-linecap="round"'), "ravna črta je črta");
  assert.ok(svg.includes(`fill="${PERO_BARVE.rdeca}"`), "pero je zapolnjen obris");
  assert.ok(!svg.includes("<script") && (svg.match(new RegExp(`fill="${PERO_BARVE.modra}"`, "g")) || []).length === 1, "neznana barva je modra");
  assert.equal((svg.match(/<path /g) || []).length, 1 + 1 + 4, "mreža, delitev, štiri poteze");
  assert.ok(/^M[\d.]+ [\d.]+(Q[\d. ]+)+Z$/.test(potSvg(poteze[0])), "obris s krivuljami");
  assert.equal(potSvg({ o: "pero", r: 1, pts: [[5, 6]] }), "M5 6L5.01 6");
  assert.equal(potSvg({ o: "pero", r: 1, pts: [] }), "");
  // trak (funkcija 3) se ne natisne: rešitev pod njim je na papirju vidna, trak le na zaslonu
  const sTrakom = svgStrani({ predloga: "prazno", poteze: [poteze[2], { o: "trak", b: "trak", d: 1, r: 1, pts: [[90, 300], [510, 300]] }] });
  assert.equal((sTrakom.match(/<path /g) || []).length, 1, "le črta, brez traku");
  const prazno = svgStrani({ predloga: "prazno", poteze: [] });
  assert.ok(!prazno.includes("<path"), "prazen list brez črt");
  assert.equal((svgStrani({ predloga: "crte", poteze: [] }).match(/M0 \d+H800/g) || []).length, 35);
});

test("okence izvoza: izbira strani le pri več straneh", () => {
  const t = (k, v) => (v ? `${k}(${Object.values(v).join("/")})` : k);
  const esc = (s) => String(s);
  const vec = htmlIzvoza(2, 5, { esc, t });
  assert.ok(vec.includes('value="stran" checked') && vec.includes("zv.print.page(3)") && vec.includes("zv.print.all(5)"));
  const ena = htmlIzvoza(0, 1, { esc, t });
  assert.ok(!ena.includes("radio") && ena.includes("zv.print.hint"));
});

test("neskončna tabla, korak 8: listi A4 ležeče čez okvir črnila (prazni izpuščeni), en pomanjšan list, SVG lista", async () => {
  const { listiTable, LIST } = await import("../public/zvezek/poteza.js");
  const { listiZaTisk } = await import("../public/zvezek/tisk.js");
  const ob = [-3200, -1600, 6400, 4800];
  const crta = (x, y) => ({ o: "pero", b: "modra", d: 0, pts: [[x, y, 0.5], [x + 100, y + 10, 0.5]] });
  // dva zapisa daleč narazen (levo zgoraj in desno spodaj): mreža 2 × 2 listov, prazna lista se izpustita
  const st = { format: "neskoncna", ob, predloga: "karo", poteze: [crta(-3000, -1400), crta(-3000 + 1200, -1400 + 900)], predmeti: [] };
  const l = listiTable(st);
  assert.deepEqual(LIST, [1120, 800]);
  assert.equal(l.length, 2, JSON.stringify(l));
  const [gx, gy] = l[0];
  assert.ok(gx <= -3020 && gx > -3060 && gy <= -1420 && gy > -1460, JSON.stringify(l[0]));
  assert.deepEqual(l[1], [gx + 1120, gy + 800, gx + 2240, gy + 1600], "desno spodaj (diagonala), levo spodaj in desno zgoraj izpuščena");
  // predmet na praznem listu ga doda; poteza čez rob dveh listov je na obeh
  assert.equal(listiTable({ ...st, predmeti: [{ vrsta: "graf", x: gx + 1200, y: gy + 100, w: 300, h: 200 }] }).length, 3);
  const cez = listiTable({ ...st, poteze: [...st.poteze, { ...crta(0, 0), pts: [[gx + 1060, gy + 100, 0.5], [gx + 1180, gy + 100, 0.5]] }] });
  assert.deepEqual(cez, [l[0], [gx + 1120, gy, gx + 2240, gy + 800], l[1]]);
  // prazna tabla: en list levo zgoraj
  assert.deepEqual(listiTable({ ...st, poteze: [] }), [[ob[0], ob[1], ob[0] + 1120, ob[1] + 800]]);
  // privzeto »listi«; »en«: en list v razmerju A4 ležeče čez ves okvir črnila
  assert.deepEqual(listiZaTisk(st).map((x) => x.ob), l);
  const [en] = listiZaTisk(st, "en");
  assert.equal(listiZaTisk(st, "en").length, 1);
  assert.ok(Math.abs((en.ob[2] - en.ob[0]) / (en.ob[3] - en.ob[1]) - 1120 / 800) < 1e-9);
  assert.ok(en.ob[0] <= -3040 && en.ob[2] >= -1700 && en.f < 1 && Math.abs(en.f * (en.ob[2] - en.ob[0]) - 1120) < 1e-6, JSON.stringify(en));
  // SVG lista: viewBox na list, poteze le na tem listu, mreža od roba lista
  const svg = svgStrani(st, l[1], LIST);
  assert.match(svg, new RegExp(`viewBox="${l[1][0]} ${l[1][1]} 1120 800" width="1120" height="800"`));
  assert.equal((svg.match(/fill="#23408E"/g) || []).length, 1, "ena poteza na listu");
  assert.equal((svgStrani(st, l[0], LIST).match(/fill="#23408E"/g) || []).length, 1);
  // črte na tabli brez zgornjega roba: prva črta na vrhu lista
  assert.match(svgStrani({ ...st, predloga: "crte" }, [0, -600, 1120, 200], LIST), /M0 -600H1120/);
  // navadna stran kot prej
  assert.match(svgStrani({ predloga: "karo", poteze: [] }), /viewBox="0 0 800 1120" width="800" height="1120" aria-hidden="true"><rect width="800" height="1120" fill="#fff"\/>/);
});
