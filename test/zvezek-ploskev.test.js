// Ideja 39: 3D graf ploskve z = f(x, y) v zvezku (public/zvezek/ploskev.js, prepoznava v evklid.js, pogled r3).
import test from "node:test";
import assert from "node:assert/strict";
import { vzorciPloskev, narisiPloskev, barvaVisine, projekcija, ZASUK } from "../public/zvezek/ploskev.js";
import { ploskevIz, izracunaj, predmetIzZapisa, cistPogled } from "../public/zvezek/evklid.js";

// 2D kontekst, ki šteje klice (brez DOM)
function lazenKontekst() {
  const klici = { fill: 0, stroke: 0, besedila: [] };
  const g = new Proxy(
    {},
    {
      get: (_, k) => {
        if (k === "fill") return () => klici.fill++;
        if (k === "stroke") return () => klici.stroke++;
        if (k === "fillText") return (b) => klici.besedila.push(b);
        if (k === "measureText") return () => ({ width: 10 });
        return () => {};
      },
      set: () => true,
    },
  );
  return { g, klici };
}

test("vzorciPloskev: višine, obrezane skrajnosti in ploskev brez realnih vrednosti", () => {
  const m = vzorciPloskev((x, y) => x * x + y * y);
  assert.equal(m.zmin, 0);
  assert.equal(m.zmax, 18);
  // 1/(x² + y²) ima v izhodišču ∞ in ob njem zelo velike vrednosti: lestvica se obreže
  const o = vzorciPloskev((x, y) => 1 / (x * x + y * y));
  assert.ok(o.zmax < 100, String(o.zmax));
  assert.equal(vzorciPloskev(() => NaN), null);
  // ravnina z = 2: lestvica ni ničelna
  const r = vzorciPloskev(() => 2);
  assert.deepEqual([r.zmin, r.zmax], [1, 3]);
});

test("narisiPloskev: vse ploskvice, osi x, y, z z mejami; korena negativnega ni (manjkajoče ploskvice)", () => {
  const { g, klici } = lazenKontekst();
  const r = narisiPloskev(g, 320, 240, { f: (x, y) => x * x + y * y, fmt: (v) => String(v).replace("-", "−") });
  assert.deepEqual(r, { zmin: 0, zmax: 18 });
  assert.equal(klici.fill, 32 * 32);
  for (const b of ["x", "y", "z", "−3", "3", "0", "18"]) assert.ok(klici.besedila.includes(b), b);
  const pol = lazenKontekst();
  narisiPloskev(pol.g, 320, 240, { f: (x, y) => Math.sqrt(9 - x * x - y * y) });
  assert.ok(pol.klici.fill > 300 && pol.klici.fill < 32 * 32, String(pol.klici.fill));
  assert.equal(narisiPloskev(lazenKontekst().g, 320, 240, { f: () => NaN }), null);
  // vsak pogled v mejah se nariše
  for (const [a, e] of [[ZASUK.aMin, ZASUK.eMin], [ZASUK.aMax, ZASUK.eMax], [0, 45]]) assert.ok(narisiPloskev(lazenKontekst().g, 200, 200, { f: (x, y) => x * y, a, e }));
  assert.match(barvaVisine(0), /^hsl\(230 /);
  assert.match(barvaVisine(1), /^hsl\(50 /);
});

test("ploskevIz in izracunaj: z = f(x, y) in f(x, y) = … sta ploskev; z = 5, z = x + 1 in y = x² ostanejo, kar so bili", async () => {
  for (const [v, tex] of [["z = x^2 + y^2", "z = x^{2}+y^{2}"], ["f(x, y) = x*y", "f(x, y) = x y"], ["z=sin(x)*cos(y)", null]]) {
    const r = await izracunaj(v);
    assert.equal(r.ploskev, true, v);
    assert.equal(r.napaka, null);
    assert.equal(r.opomba?.kljuc, "zv.graph3d.hint");
    if (tex) assert.equal(r.tex, tex);
  }
  assert.equal((await izracunaj("z = 5")).rez, "= 5");
  assert.equal((await izracunaj("z = x+1")).ploskev, undefined);
  assert.deepEqual((await izracunaj("y = x^2")).graf, ["y = x^2"]);
  // črke s strani se vstavijo; neznana črka ali brez realnih vrednosti: ni ploskev
  const a = await ploskevIz("z = a*x*y", { a: 2 });
  assert.equal(a.f(1, 2), 4);
  assert.equal(await ploskevIz("z = b*x*y", { a: 2 }), null);
  assert.equal(await ploskevIz("z = sqrt(-1-x^2-y^2)"), null);
  assert.equal(await ploskevIz("z = x^2 + y^2 = 3"), null);
});

test("pogled r3 na grafu: cela števila v mejah, drugače zapis zavrnjen", () => {
  const graf = { vrsta: "graf", id: "g1", x: 10, y: 10, w: 320, h: 240, vnos: "z = x*y", c: 1 };
  assert.deepEqual(predmetIzZapisa({ ...graf, r3: [-40, 30] }).r3, [-40, 30]);
  assert.equal(predmetIzZapisa(graf).r3, undefined);
  for (const r3 of [[0.5, 30], [200, 30], [0, 90], [0, -1], [0], "0,30"]) assert.equal(predmetIzZapisa({ ...graf, r3 }), null, JSON.stringify(r3));
  assert.deepEqual(cistPogled([180, 85]), [180, 85]);
});

test("strežnik: pogled r3 enako kot odjemalec (cistPredmet = predmetIzZapisa)", async () => {
  const { cistPredmet } = await import("../server/zvezek.js");
  const graf = { vrsta: "graf", id: "g1", x: 10, y: 10, w: 320, h: 240, vnos: "z = x*y", c: 1 };
  for (const r3 of [[-40, 30], [-180, 0], [180, 85]]) assert.deepEqual(cistPredmet({ ...graf, r3 }), predmetIzZapisa({ ...graf, r3 }));
  for (const r3 of [[0.5, 30], [200, 30], [0, 90], [0], null]) assert.equal(cistPredmet({ ...graf, r3 }), null, JSON.stringify(r3));
});

test("projekcija je desnosučna: x desno, y v globino (višje na zaslonu, dlje), z gor", () => {
  for (const [a, e] of [[0, 30], [-40, 30], [ZASUK.a, ZASUK.e], [90, 60]]) {
    const P = projekcija(a, e);
    const o = P(0, 0, 0), X = P(1, 0, 0), Y = P(0, 1, 0), Z = P(0, 0, 1);
    const v = (q) => [q.sx - o.sx, -(q.sy - o.sy)]; // zaslon z y navzgor
    // x × y na zaslonu ima pozitivno smer (proti urinemu kazalcu), ko gledamo od zgoraj (e > 0)
    const [x1, x2] = v(X), [y1, y2] = v(Y);
    assert.ok(x1 * y2 - x2 * y1 > 0, `${a}, ${e}`);
    assert.ok(v(Z)[1] > 0, "z gor");
    assert.ok(Y.d < o.d, "y v globino");
  }
  const P = projekcija(0, 30);
  assert.ok(P(1, 0, 0).sx > P(-1, 0, 0).sx, "x desno");
});

test("pregled 39: x, y na strani (z = x + y je račun), koti po nastavitvi, ogromne vrednosti, pol, decimalna pika", async () => {
  assert.equal(await ploskevIz("z = x + y", { x: 2, y: 3 }), null);
  assert.equal((await izracunaj("z = x + y", { vars: { x: 2, y: 3 } })).rez, "= 5");
  assert.equal(await ploskevIz("z = 5y", { y: 3 }), null);
  // stopinje (privzeto): s kotno funkcijo x, y od −360° do 360°; radiani: od −3 do 3
  const st = await ploskevIz("z = sin(x)*cos(y)");
  assert.equal(st.rob, 360);
  assert.ok(Math.abs(st.f(90, 0) - 1) < 1e-9);
  const rad = await ploskevIz("z = sin(x)*cos(y)", {}, { rad: true });
  assert.equal(rad.rob, 3);
  assert.ok(Math.abs(rad.f(Math.PI / 2, 0) - 1) < 1e-9);
  assert.equal((await izracunaj("z = sin(x)*cos(y)")).koti, true);
  assert.equal((await ploskevIz("z = x*y")).rob, 3);
  // ogromne vrednosti: ne ploska ploskev pri −1
  const ogromno = vzorciPloskev((x, y) => 1e308 * x * y);
  assert.ok(ogromno === null || Number.isFinite(ogromno.zmax - ogromno.zmin));
  // pol (ob sosednjih točkah −∞ in +∞): brez navpične stene (ploskvice z vrednostmi pod in nad lestvico izpadejo)
  const { g, klici } = lazenKontekst();
  const blizu = (a, b) => Math.abs(a - b) < 1e-9;
  narisiPloskev(g, 320, 240, { f: (x, y) => (blizu(y, 0) && blizu(x, 0) ? -1e6 : blizu(y, 0) && blizu(x, 0.1875) ? 1e6 : x + y) });
  assert.ok(klici.fill < 32 * 32);
  // decimalna pika v zapisu ostane pika
  assert.equal((await izracunaj("z = 1.5x+y", { comma: false })).tex, "z = 1.5x+y");
  // oznake v stopinjah
  const s = lazenKontekst();
  narisiPloskev(s.g, 320, 240, { f: (x, y) => Math.sin((x * Math.PI) / 180), rob: 360, stopinje: true, fmt: (v) => String(v).replace("-", "−") });
  assert.ok(s.klici.besedila.includes("−360°") && s.klici.besedila.includes("360°"));
});
