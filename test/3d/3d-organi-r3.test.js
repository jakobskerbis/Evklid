// Krog r3 (ocena r2): zaobljen krajši konec hrbtenjače, medialna ploskev senčnega režnja na risbi reza, manj likvorja.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { razpored, naOsi, KUP } from "../../scripts/atlas/mozgani-hrbtenjaca-konec.mjs";

test("r3: hrbtenjača – cev do s_t, nato kupola s koti do < 90°", () => {
  const r = razpored(15, 0.02);
  assert.equal(r.length, 15);
  assert.ok(r.slice(0, 15 - KUP).every((x, i, a) => x.phi === 0 && (i === 0 || x.s > a[i - 1].s)));
  assert.ok(Math.abs(r[15 - KUP - 1].s - 0.02) < 1e-12);
  const phi = r.slice(15 - KUP).map((x) => x.phi);
  assert.ok(phi.every((f, i) => f > 0 && f < Math.PI / 2 && (i === 0 || f > phi[i - 1])));
  const [p, t] = naOsi([[0, 0, 0], [0, -0.01, 0], [0, -0.02, -0.001]], 0.015);
  assert.ok(Math.abs(p[1] + 0.015) < 1e-3 && t[1] < -0.9);
});

test("r3: možgani – hrbtenjača se konča z zaobljenim koncem, risba reza z daljno ploskvijo", () => {
  const dir = path.join(import.meta.dirname, "..", "..");
  const m = JSON.parse(fs.readFileSync(path.join(dir, "public", "3d", "modeli", "organi-3d", "mozgani.json"), "utf8"));
  const h = m.prerez.hrbtenjaca;
  assert.equal(h.b.at(-1), 0, "vrh kupole");
  assert.ok(h.b.at(-2) < h.b.at(-KUP - 2) * 0.5, "kupola se zoži");
  const dno = h.os[0][1] - 0.004, konec = h.os.at(-1)[1];
  assert.ok(dno - konec < 0.02, `hrbtenjača ≤ 20 mm pod deblom (${((dno - konec) * 1000).toFixed(1)} mm)`);
  const rez = fs.readFileSync(path.join(dir, "scripts", "atlas", "mozgani-rez-mri.py"), "utf8");
  for (const s of ["daljna_ploskev", "REZ_CM", "zapolni"]) assert.ok(rez.includes(s), s);
});
