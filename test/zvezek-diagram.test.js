import { test } from "node:test";
import assert from "node:assert/strict";
import { urediDiagram, konicaOb, vrstaRavne } from "../public/zvezek/diagram.js";

// prostoročna poteza skozi oglišča (zgoščena, z rahlim tresenjem)
const crta = (oglisca, korak = 4) => {
  const out = [];
  let n = 0;
  for (let i = 0; i + 1 < oglisca.length; i++) {
    const [a, b] = [oglisca[i], oglisca[i + 1]];
    const k = Math.max(1, Math.round(Math.hypot(b[0] - a[0], b[1] - a[1]) / korak));
    for (let j = 0; j < k; j++, n++) out.push([a[0] + ((b[0] - a[0]) * j) / k + Math.sin(n * 1.7) * 1.2, a[1] + ((b[1] - a[1]) * j) / k + Math.cos(n * 2.3) * 1.2, 0.5]);
  }
  out.push([...oglisca.at(-1), 0.5]);
  return out;
};
const pero = (pts) => ({ o: "pero", b: "modra", d: 0, pts });
const skatla = (x0, y0, x1, y1) => pero(crta([[x0, y0], [x1, y0], [x1, y1], [x0, y1], [x0 + 2, y0 + 1]]));
const blizu = (p, q, r = 1.5) => Math.hypot(p[0] - q[0], p[1] - q[1]) <= r;

test("ideja 43: skica sile na telo → pravokotnik, puščica iz dveh potez s prijemališčem v središču, navpično", () => {
  const telo = skatla(300, 300, 500, 420); // središče (400, 360)
  const sila = pero(crta([[404, 364], [409, 540]])); // skoraj navpično navzdol, začne blizu središča
  const konica = pero(crta([[394, 522], [409, 541], [424, 521]], 2)); // »V« ob spodnjem koncu
  const crka = pero(crta([[420, 560], [420, 580], [432, 580]], 2)); // oznaka (majhna): ostane
  const { nove, odstrani, spremenjenih } = urediDiagram([telo, sila, konica, crka]);
  assert.deepEqual(odstrani, [2]);
  assert.equal(nove[2], null);
  assert.equal(nove[3], crka);
  assert.equal(spremenjenih, 3);
  assert.equal(nove[0].r, 1);
  assert.equal(vrstaRavne(nove[0].pts), "lik");
  const p = nove[1].pts;
  assert.equal(vrstaRavne(p), "puscica");
  assert.ok(blizu(p[0], [400, 360], 3), `prijemališče ${p[0]}`);
  assert.ok(Math.abs(p[1][0] - p[0][0]) < 1e-9, "navpična sila");
  assert.ok(p[1][1] > 520, "konica spodaj");
  assert.ok(nove[1].okvir && nove[1].r === 1);
});

test("ideja 43: dve škatli v vrsto in povezovalnik od roba do roba", () => {
  const a = skatla(100, 200, 220, 280); // središče y 240
  const b = skatla(400, 208, 520, 288); // središče y 248 → poravnano
  const vez = pero(crta([[230, 236], [392, 252]]));
  const { nove } = urediDiagram([a, b, vez]);
  const cy = (s) => (s.okvir.y0 + s.okvir.y1) / 2;
  assert.ok(Math.abs(cy(nove[0]) - cy(nove[1])) < 1e-6, "v isti vrsti");
  const [A, B] = nove[2].pts;
  assert.ok(Math.abs(A[0] - nove[0].okvir.x1) < 2.5, `začetek na desnem robu ${A}`);
  assert.ok(Math.abs(B[0] - nove[1].okvir.x0) < 2.5, `konec na levem robu ${B}`);
});

test("ideja 43: brez oblik ni sprememb (besedilo ostane), konica le ob koncu daljice", () => {
  const besedilo = [pero(crta([[10, 10], [14, 30], [20, 12]], 2)), pero(crta([[30, 10], [30, 30]], 2))];
  const r = urediDiagram(besedilo);
  assert.equal(r.spremenjenih, 0);
  assert.deepEqual(r.nove, besedilo);
  assert.equal(konicaOb([0, 0], [200, 0], crta([[100, -15], [120, 0], [100, 15]], 2)), null);
  const u = konicaOb([0, 0], [200, 0], crta([[182, -14], [200, 0], [182, 14]], 2));
  assert.ok(u && blizu(u.do, [200, 0]) && u.krak > 15);
  // označevalnik in že ravne oblike brez povezav ostanejo
  const ozn = { o: "oznacevalec", b: "rumena", d: 0, pts: crta([[0, 0], [300, 0]]) };
  assert.equal(urediDiagram([ozn]).nove[0], ozn);
});

test("ideja 43: na karu se daljica pripne na presečišče, konica, narisana malo mimo, se vseeno zlije", () => {
  const sila = pero(crta([[403, 363], [409, 540]]));
  const konica = pero(crta([[394, 522], [409, 541], [424, 521]], 3));
  const { nove, odstrani } = urediDiagram([sila, konica], { karo: true });
  assert.deepEqual(odstrani, [1]);
  assert.deepEqual(nove[0].pts.slice(0, 2).map(([x, y]) => [x, y]), [[400, 360], [400, 540]]);
});
