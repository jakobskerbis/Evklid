// Seznam laboratorija (GET /api/students/:id/lab) v angleščini: naslov in opis vsakega poskusa. Pred popravkom so bile
// prevedene samo teme ob poskusu, naslovi in opisi pa so ostali slovenski.
import test from "node:test";
import assert from "node:assert/strict";
import { labList } from "../../server/orodja/laboratorij.js";
import { angleskaSporocila, GLAVA_JEZIKA } from "../../server/prevodi/sporocila.js";

const vJeziku = (jezik) =>
  new Promise((ok) => {
    const glave = { [GLAVA_JEZIKA]: jezik };
    angleskaSporocila({ headers: glave, query: {}, path: "/api/students/1/lab", originalUrl: "/api/students/1/lab", get: (k) => glave[k.toLowerCase()] }, { json() {}, set() {}, setHeader() {}, vary() {}, append() {} }, () => ok(labList("FIZ-SS-1")));
  });

test("seznam laboratorija: angleški naslovi in opisi, slovenski ostanejo", async () => {
  const sl = await vJeziku("sl"), en = await vJeziku("en");
  assert.equal(en.length, sl.length);
  const poKljucu = new Map(sl.map((x) => [x.key, x]));
  for (const x of en) {
    const s = poKljucu.get(x.key);
    assert.notEqual(x.title, s.title, x.key);
    if (s.desc) assert.notEqual(x.desc, s.desc, x.key);
    assert.doesNotMatch(`${x.title} ${x.desc}`, /[čšž]/i, x.key);
  }
  assert.ok(sl.some((x) => x.title === "Taljenje ledu in vrenje vode"));
});
