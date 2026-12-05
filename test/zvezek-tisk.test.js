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
