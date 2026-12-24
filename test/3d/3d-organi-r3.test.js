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

test("r3: možgani – orodje za rezino z daljno ploskvijo", () => {
  const dir = path.join(import.meta.dirname, "..", "..");
  const rez = fs.readFileSync(path.join(dir, "scripts", "atlas", "mozgani-rez-mri.py"), "utf8");
  for (const s of ["daljna_ploskev", "REZ_CM", "zapolni"]) assert.ok(rez.includes(s), s);
});
