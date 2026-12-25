import test from "node:test";
import assert from "node:assert/strict";
import { IMA_THREE, namestiPlatno } from "./3d-preveri-gradnik.js";
import { _test } from "../../server/instruktor/odpri.js";
import { delPoImenu, zacetnaIzbira } from "../../public/3d/skupine.js";

// The tutor server reads part ids and names from the model source (server/instruktor/odpri.js imenaDelov: del("id", "Ime").
// If a name is not a literal there, a request for a part silently selects a whole group instead.
const skip = IMA_THREE ? false : "three ni nameščen";
const MODELI = ["paramecij", "ameba", "gladka-misicna", "skeletno-vlakno", "epitelna", "palicica-cepek", "nevron", "casasta", "palisadna", "zapiralka"];

for (const f of MODELI) test(`imena delov: ${f} – strežnik vsak id in ime razreši v ta del, ne v skupino`, { skip }, async () => {
  namestiPlatno();
  const THREE = await import("three"), mod = await import(`../../public/3d/modeli/celice/${f}.js`), id = mod.info.id;
  const r = mod.zgradi(THREE, { kakovost: "nizka", gibanje: false, zacetek: {} }), vsi = new Map();
  const dodaj = () => { for (const d of r.deli) for (const q of [d.id, d.ime]) if (!vsi.has(`${q}|${d.id}`)) vsi.set(`${q}|${d.id}`, { q, d: { id: d.id, ime: d.ime }, deli: [...r.deli] }); };
  dodaj();
  for (const c of r.nadzor.filter((x) => x.tip === "izbira")) { const prej = c.vrednost; for (const [v] of c.moznosti) { c.vrednost = v; c.ob(v); dodaj(); } c.vrednost = prej; c.ob(prej); }
  assert.ok(vsi.size >= 8);
  const seznam = [...new Map([...vsi.values()].map((x) => [`${x.d.id}|${x.d.ime}`, x.d])).values()];
  for (const { q, d, deli } of vsi.values()) {
    const out = _test.delAliSkupina(id, q);
    assert.equal(out, q, `${id}: »${q}« se razreši v »${out}« namesto v del ${d.id}`);
    assert.equal(delPoImenu(seznam, out), d.id, `${id}: ime »${q}« ne določa dela ${d.id}`);
    assert.equal(zacetnaIzbira(id, deli, out), d.id, `${id}: pregledovalnik za »${q}« ne izbere dela ${d.id}`);
  }
  r.dispose?.();
});
