// Oko krog r6 (scripts/atlas/oko-r6.mjs; ocena r5: »bel torus, črna praznina ob živcu, bela cev kite s kapico in
// škripec z gumbom«): skupni kitni obroč je ploščat vezivni obroč, ki objame duralno ovojnico (brez reže), preme mišice
// izhajajo iz njega (njihovi konci ne segajo skozi obroč nazaj), kita zgornje poševne je ploščat trak skozi majhen
// škripec, konec živca ima v oko.json a. ophthalmico spodaj-zunaj ob živcu.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";

const KOREN = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const ORGANI = path.join(KOREN, "public", "3d", "modeli", "organi-3d");
const J = JSON.parse(fs.readFileSync(path.join(ORGANI, "oko.json"), "utf8"));
const { sredisce: Q, os } = J.tkiva["živec"].konec;
const A = os.map((x) => x / Math.hypot(...os));
const sub = (p, q) => [p[0] - q[0], p[1] - q[1], p[2] - q[2]];
const dot = (p, q) => p[0] * q[0] + p[1] * q[1] + p[2] * q[2];
const s = (p) => dot(sub(p, Q), A); // vzdolž osi živca (nazaj)
const radij = (p) => { const d = sub(p, Q), t = dot(d, A); return Math.hypot(d[0] - t * A[0], d[1] - t * A[1], d[2] - t * A[2]); };

async function tocke(datoteka) {
  const doc = await new NodeIO().registerExtensions(ALL_EXTENSIONS).read(path.join(ORGANI, datoteka));
  const po = new Map();
  for (const n of doc.getRoot().listNodes()) {
    const m = n.getMesh();
    if (!m) continue;
    const W = n.getWorldMatrix(), P = [], v = [0, 0, 0];
    const a = m.listPrimitives()[0].getAttribute("POSITION");
    for (let i = 0; i < a.getCount(); i++) {
      a.getElement(i, v);
      P.push([0, 1, 2].map((k) => W[k] * v[0] + W[4 + k] * v[1] + W[8 + k] * v[2] + W[12 + k]));
    }
    po.set(n.getName(), { P, ex: n.getExtras() || {} });
  }
  return (rx) => [...po.entries()].find(([ime]) => rx.test(ime))?.[1];
}

for (const datoteka of ["oko.glb", "oko-telefon.glb"]) {
  test(`oko r6 (${datoteka}): ploščat kitni obroč objame ovojnico, brez torusa in reže`, async () => {
    const najdi = await tocke(datoteka);
    const O = najdi(/^Common tendinous ring/), ovoj = najdi(/^Dural sheath/).P;
    assert.ok(O.ex.r6, "obroč iz kroga r6");
    const rMin = Math.min(...O.P.map(radij)), rMax = Math.max(...O.P.map(radij));
    // ovojnica v ravnini konca živca
    const rOv = Math.max(...ovoj.filter((p) => s(p) > -0.0005 && s(p) < 0.0002).map(radij));
    assert.ok(rMin <= rOv, `notranji rob obroča ${(rMin * 1000).toFixed(2)} mm ≤ ovojnica ${(rOv * 1000).toFixed(2)} mm (brez reže ob živcu)`);
    assert.ok(rMin > rOv - 0.0003, "notranji rob ne seže globoko v živec");
    assert.ok(rMax - rMin > 0.0015, `obroč je širok ploščat pas (${((rMax - rMin) * 1000).toFixed(1)} mm), ne tanek torus`);
    // ob notranjem robu je obroč tanek vzdolž osi (torus r5 je bil debel 3,7 mm)
    const rob = O.P.filter((p) => radij(p) < rMin + 0.0001).map(s);
    const deb = Math.max(...rob) - Math.min(...rob);
    assert.ok(deb < 0.0005, `debelina ob živcu ${(deb * 1000).toFixed(2)} mm < 0,5 mm`);
    // konec živca je v ravnini obroča: ne štrli nazaj čez njegovo zadnjo ploskev
    const konec = Math.max(...najdi(/^Optic nerve/).P.map(s));
    assert.ok(konec <= Math.max(...rob) + 1e-5, "pokrov živca ne štrli čez obroč");
  });

  test(`oko r6 (${datoteka}): preme mišice izhajajo iz obroča (konci ne gledajo skozenj)`, async () => {
    const najdi = await tocke(datoteka);
    const O = najdi(/^Common tendinous ring/).P;
    const zadnja = Math.max(...O.map(s));
    for (const m of ["Superior", "Inferior", "Medial", "Lateral"]) {
      const P = najdi(new RegExp(`^${m} rectus`)).P;
      const smax = Math.max(...P.map(s));
      assert.ok(smax <= zadnja + 1e-5, `${m} rectus: konec ${(smax * 1000).toFixed(2)} mm, zadnja ploskev obroča ${(zadnja * 1000).toFixed(2)} mm`);
      // izvor leži na obroču: najbolj zadnja oglišča mišice so blizu ploskve obroča
      const zad = P.filter((p) => s(p) > smax - 0.0003);
      const d = Math.min(...zad.map((p) => Math.min(...O.map((q) => Math.hypot(...sub(p, q))))));
      assert.ok(d < 0.0015, `${m} rectus: izvor ${(d * 1000).toFixed(2)} mm od obroča`);
    }
  });

  test(`oko r6 (${datoteka}): kita zgornje poševne je ploščat trak, škripec je majhen rokav brez gumba`, async () => {
    const najdi = await tocke(datoteka);
    const so = najdi(/^Superior oblique/), sk = najdi(/^Trochlea/);
    assert.ok(so.ex.r6 && sk.ex.r6);
    const c = [0, 1, 2].map((k) => sk.P.reduce((v, p) => v + p[k], 0) / sk.P.length);
    const ext = Math.max(...sk.P.map((p) => Math.hypot(...sub(p, c))));
    assert.ok(ext < 0.0045, `škripec sega ${(ext * 1000).toFixed(2)} mm od središča (gumb Z-Anatomy ≈ 6 mm)`);
    assert.ok(sk.P.length < 600, "škripec je preprost rokav");
    // presek traku 3–8 mm za škripcem: debelina / širina (PCA v ravnini preseka)
    const blizu = so.P.filter((p) => Math.hypot(...sub(p, c)) < 0.009 && Math.hypot(...sub(p, c)) > 0.004);
    const os_ = (() => { const z = blizu.reduce((v, p) => [v[0] + p[0], v[1] + p[1], v[2] + p[2]], [0, 0, 0]).map((x) => x / blizu.length); return sub(z, c).map((x, _, a) => x / Math.hypot(...a)); })();
    const rez = blizu.filter((p) => Math.abs(dot(sub(p, c), os_) - 0.006) < 0.0005);
    assert.ok(rez.length > 6, "presek traku ima oglišča");
    const m = [0, 1, 2].map((k) => rez.reduce((v, p) => v + p[k], 0) / rez.length);
    const D = rez.map((p) => { const d = sub(p, m), t = dot(d, os_); return [d[0] - t * os_[0], d[1] - t * os_[1], d[2] - t * os_[2]]; });
    let u = [1, 0.3, 0.2];
    for (let it = 0; it < 30; it++) { const n = [0, 0, 0]; for (const d of D) { const t = dot(d, u); for (let k = 0; k < 3; k++) n[k] += t * d[k]; } const l = Math.hypot(...n); u = n.map((x) => x / l); }
    const w = [os_[1] * u[2] - os_[2] * u[1], os_[2] * u[0] - os_[0] * u[2], os_[0] * u[1] - os_[1] * u[0]];
    const sir = Math.max(...D.map((d) => dot(d, u))) - Math.min(...D.map((d) => dot(d, u)));
    const db = Math.max(...D.map((d) => dot(d, w))) - Math.min(...D.map((d) => dot(d, w)));
    assert.ok(db / sir < 0.5, `trak: debelina ${(db * 1000).toFixed(2)} mm / širina ${(sir * 1000).toFixed(2)} mm < 0,5 (okrogla cev ≈ 1)`);
  });
}

test("oko r6: konec živca ima a. ophthalmico v duralni ovojnici (smer v ravnini pokrova, spodaj)", () => {
  const art = J.tkiva["živec"].konec.arterija;
  assert.ok(art && art.smer.length === 3);
  assert.ok(Math.abs(dot(art.smer, A)) < 0.05, "smer v ravnini pokrova");
  assert.ok(art.r > 0.7 && art.r < 0.9 && art.velikost <= 0.15, "med pio in duro, majhna pika");
});
