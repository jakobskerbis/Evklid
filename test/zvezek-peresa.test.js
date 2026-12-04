// Vrste peresa (funkcija 20): kemični (brez k, kot doslej), nalivno (k: 1, debelina močno po pritisku), svinčnik
// (k: 2, zrnato, prosojno). Zapis gre na strežnik in nazaj, strežnik napačno vrsto zavrne, tisk svinčnik posvetli.
import { test } from "node:test";
import assert from "node:assert/strict";
import { polmer, vZapis, izZapisa, cistaVrsta, VRSTE_PERESA } from "../public/zvezek/poteza.js";
import { cistaVsebina } from "../server/zvezek.js";
import { svgStrani } from "../public/zvezek/tisk.js";

const pts = [[100, 100, 0.2], [140, 120, 0.9], [180, 110, 0.5]];

test("peresa: debelina po pritisku; pri pritisku 0,5 (prst) vse vrste enako debele", () => {
  const kem = { o: "pero", b: "modra", d: 0, pts };
  const nal = { ...kem, k: 1 };
  const svi = { ...kem, k: 2 };
  for (const s of [kem, nal, svi]) assert.ok(Math.abs(polmer(s, 0.5) - 1.1) < 1e-9, `${s.k}`);
  const razpon = (s) => polmer(s, 1) / polmer(s, 0);
  // nalivno se na pritisk odzove najmočneje, svinčnik najmanj (večje je bolj občutljivo)
  assert.ok(razpon(nal) > razpon(kem) && razpon(kem) > razpon(svi), `${razpon(nal)} ${razpon(kem)} ${razpon(svi)}`);
  assert.ok(Math.abs(razpon(nal) - 1.7 / 0.3) < 1e-9);
  // ravna črta in označevalec ostaneta enakomerna
  assert.equal(polmer({ ...nal, r: 1 }, 0), polmer({ ...nal, r: 1 }, 1));
  assert.equal(cistaVrsta("oznacevalec", 1), 0);
  assert.deepEqual(VRSTE_PERESA, ["kemicni", "nalivno", "svincnik"]);
});

test("peresa: vrsta v zapisu in nazaj; kemični brez k; strežnik sprejme 1 in 2 le pri peresu", () => {
  for (const k of [1, 2]) {
    const z = vZapis({ o: "pero", b: "modra", d: 0, k, pts });
    assert.equal(z.k, k);
    assert.equal(izZapisa(z).k, k);
    const r = cistaVsebina({ v: 1, poteze: [z] });
    assert.ok(r.json, r.napaka);
    assert.equal(JSON.parse(r.json).poteze[0].k, k);
  }
  assert.ok(!("k" in vZapis({ o: "pero", b: "modra", d: 0, k: 0, pts })));
  assert.ok(!("k" in vZapis({ o: "pero", b: "modra", d: 0, k: 7, pts })));
  const t = vZapis({ o: "pero", b: "modra", d: 0, pts }).t;
  for (const slab of [{ o: "pero", b: "modra", k: 3 }, { o: "pero", b: "modra", k: "1" }, { o: "oznacevalec", b: "rumena", k: 1 }])
    assert.ok(cistaVsebina({ v: 1, poteze: [{ d: 0, ...slab, t }] }).napaka, JSON.stringify(slab));
  assert.ok(!cistaVsebina({ v: 1, poteze: [{ o: "pero", b: "modra", d: 0, t }] }).json.includes('"k"'));
});

test("peresa: tisk nariše svinčnik svetleje, drugi dve polno", () => {
  const svg = (k) => svgStrani({ predloga: "prazno", poteze: [{ o: "pero", b: "modra", d: 0, ...(k ? { k } : {}), pts }] });
  assert.match(svg(2), /<path d="M[^"]+" fill="#[0-9A-Fa-f]{6}" opacity="0\.75"\/>/);
  assert.ok(!svg(1).includes('opacity="0.75"') && !svg(0).includes('opacity="0.75"'));
});
