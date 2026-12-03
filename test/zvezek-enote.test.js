// Računi z enotami v zvezku (ideja 14): zapis roke → žetoni enot kalkulatorja (public/zvezek/evklid.js vEnote),
// rezultat in napake računa kalkulator (public/graph/scicore.js, enote.js).
import { test } from "node:test";
import assert from "node:assert/strict";
import { vEnote, izracunaj } from "../public/zvezek/evklid.js";
import { knownUnit } from "../public/graph/enote.js";

test("enote: enota takoj za številom postane žeton, spremenljivke in enačbe ostanejo, kot so", () => {
  const v = (s, sprem) => vEnote(s, knownUnit, sprem);
  assert.equal(v("5 km + 300 m"), "5⟦km⟧ + 300⟦m⟧");
  assert.equal(v("72 km/h → m/s"), "72⟦km/h⟧→⟦m/s⟧");
  assert.equal(v("72 km/h -> m/s"), "72⟦km/h⟧→⟦m/s⟧");
  assert.equal(v("2 h + 30 min v min"), "2⟦h⟧ + 30⟦min⟧→⟦min⟧");
  assert.equal(v("5 m^2 + 20 dm^2"), "5⟦m²⟧ + 20⟦dm²⟧");
  assert.equal(v("2 l + 300 ml"), "2⟦L⟧ + 300⟦mL⟧");
  assert.equal(v("20 °C → K"), "20⟦°C⟧→⟦K⟧");
  assert.equal(v("3,5 kg · 2"), "3,5⟦kg⟧ · 2");
  for (const s of ["2x + 3 m", "2a + 3a", "m = 3", "2 m = 6", "sin(30°)", "30°", "5 + 3", "2 km → x", "5 km → m → cm", "3 e"]) assert.equal(v(s), null, s);
  // črka, ki je na strani spremenljivka (m = 3), ni enota
  assert.equal(v("2 m + 1", ["m"]), null);
});

test("enote: rezultat z enoto, pretvorba in napaka kalkulatorja", async () => {
  const r = async (s) => izracunaj(s, { comma: true });
  assert.equal((await r("5 km + 300 m")).rez, "= 5{,}3\\,\\mathrm{km}");
  assert.equal((await r("72 km/h → m/s")).rez, "= 20\\,\\mathrm{m/s}");
  assert.match((await r("10 N · 2 m")).rez, /= 20\\,\\mathrm\{J\}/);
  assert.match((await r("2 h + 30 min v min")).rez, /= 150\\,\\mathrm\{min\}/);
  assert.deepEqual((await r("5 m + 2 s")).napaka, { kljuc: "sc.errUnitMismatch" });
  assert.equal((await r("5 km → kg")).napaka?.kljuc, "sc.errUnitConvert");
  // brez enot kot prej
  assert.equal((await r("2+3*4")).rez, "= 14");
  assert.equal((await izracunaj("5 km + 300 m", { comma: false })).rez, "= 5.3\\,\\mathrm{km}");
});
