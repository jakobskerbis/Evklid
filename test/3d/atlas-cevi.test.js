// Gladke žile, živci in izvodila atlasa (scripts/atlas/telo/cevi.py, cevi.mjs): prvi izvoz je bil lomljen, na stikih so bile stopnice.
import test from "node:test";
import assert from "node:assert/strict";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import { MeshoptDecoder } from "meshoptimizer";
import { cev, NAJ_PREMIK, NATANCNO, poenostaviOs, zlijStike } from "../../scripts/atlas/telo/cevi.mjs";

const D3 = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "public", "3d", "modeli");
await MeshoptDecoder.ready;
const io = new NodeIO().registerExtensions(ALL_EXTENSIONS).registerDependencies({ "meshopt.decoder": MeshoptDecoder });
const lok = (r, n = 48) => Array.from({ length: n + 1 }, (_, i) => [r * Math.cos((i / n) * Math.PI), r * Math.sin((i / n) * Math.PI), 0, 0.002]);

test("os: v loku ostanejo obročki, na ravnem delu odpadejo; odstopanje je v meji", () => {
  for (const [ime, q] of Object.entries(NATANCNO)) {
    const o = poenostaviOs(lok(0.03), q);
    assert.ok(o.length >= 180 / q.zasuk && o.length < 40, `${ime}: ${o.length} obročkov na polkrogu`);
    for (let i = 1; i < o.length; i++) { // puščica loka med sosednjima obročkoma
      const l = Math.hypot(o[i][0] - o[i - 1][0], o[i][1] - o[i - 1][1]);
      assert.ok(0.03 - Math.sqrt(0.03 ** 2 - (l / 2) ** 2) < q.os * 1.3, `${ime}: tetiva ${l}`);
    }
    assert.equal(poenostaviOs(Array.from({ length: 30 }, (_, i) => [i / 100, 0, 0, 0.002]), q).length, 2);
  }
});

test("cev: zaprta površina, normale in ploskve gledajo ven", () => {
  const { P, N, I } = cev(poenostaviOs(lok(0.03), NATANCNO.telo), 6), robovi = new Map();
  for (let i = 0; i < I.length; i++) { const a = I[i], b = I[i - (i % 3) + ((i + 1) % 3)], k = a < b ? `${a},${b}` : `${b},${a}`; robovi.set(k, (robovi.get(k) || 0) + 1); }
  assert.ok([...robovi.values()].every((x) => x === 2));
  for (let t = 0; t < I.length; t += 3) {
    const [a, b, c] = [0, 1, 2].map((e) => P.slice(I[t + e] * 3, I[t + e] * 3 + 3)), u = b.map((x, e) => x - a[e]), v = c.map((x, e) => x - a[e]);
    const f = [u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0]];
    assert.ok([0, 1, 2].every((e) => f[0] * N[I[t + e] * 3] + f[1] * N[I[t + e] * 3 + 1] + f[2] * N[I[t + e] * 3 + 2] > 0), `ploskev ${t / 3} je obrnjena`);
  }
});

test("stik: konca dveh cevk dobita isto točko, polmer in smer", () => {
  const ravna = (x0, x1, r, dy = 0) => Array.from({ length: 25 }, (_, i) => [x0 + ((x1 - x0) * i) / 24, dy, 0, r]);
  const osi = { a: [ravna(0, 0.1, 0.005)], b: [ravna(0.101, 0.2, 0.004, 0.001)], c: [ravna(0.1, 0.2, 0.001, 0.05)] };
  assert.equal(zlijStike(osi), 1);
  assert.deepEqual(osi.a[0].at(-1), osi.b[0][0]);
  assert.deepEqual(osi.a[0].konec, osi.b[0].zacetek);
  assert.ok(Math.abs(osi.a[0].at(-1)[3] - 0.0045) < 2e-4);
  assert.deepEqual(osi.a[0][0], [0, 0, 0, 0.005], "drugi konec miruje");
});

test("stik debele zavite žile: os se ne odmakne, veja se konča v deblu in ne štrli iz njega", () => {
  const kot = (a, b, n = 24) => Array.from({ length: n + 1 }, (_, i) => { const f = a + ((b - a) * i) / n; return [0.04 * Math.cos(f), 0.04 * Math.sin(f), 0, 0.012]; });
  const veja = Array.from({ length: 20 }, (_, i) => [0, 0.0521 + i * 0.004, 0, 0.004]); // začne se na površini loka
  const osi = { "Aortic arch": [kot(Math.PI, Math.PI / 3)], "Descending aorta": [kot(Math.PI / 3, -0.5)], "Left common carotid artery": [veja] }, prej = structuredClone(osi);
  assert.equal(zlijStike(osi), 1);
  for (const k of ["Aortic arch", "Descending aorta"]) osi[k][0].forEach((p, i) => assert.ok(Math.hypot(...[0, 1, 2].map((e) => p[e] - prej[k][0][i][e])) < NAJ_PREMIK + 1e-6, k));
  const z = osi["Left common carotid artery"][0], deblo = [...osi["Aortic arch"][0], ...osi["Descending aorta"][0]];
  assert.ok(Math.min(...deblo.map((p) => Math.hypot(...[0, 1, 2].map((e) => p[e] - z[0][e])))) < 0.0105, "veja sega v deblo");
  assert.deepEqual(z.at(-1), prej["Left common carotid artery"][0].at(-1), "drugi konec veje miruje");
});

test("leva in desna ledvična vena nista ena cev", () => {
  const v = (x0, x1) => Array.from({ length: 20 }, (_, i) => [x0 + ((x1 - x0) * i) / 19, 0, 0, 0.005]);
  assert.equal(zlijStike({ "Right renal vein": [v(-0.05, 0.018)], "Left renal vein": [v(0.02, 0.09)] }), 0);
});

test("objavljene veje loka aorte se loka dotikajo", async () => {
  for (const d of ["telo", "telo-hd"]) {
    const deli = (await io.read(path.join(D3, d, "zile.glb"))).getRoot().listNodes();
    const tocke = (id) => { const n = deli.find((x) => x.getExtras().zid === id), p = n.getMesh().listPrimitives()[0], A = p.getAttribute("POSITION"), s = n.getScale()[0], T = n.getTranslation(); return { P: Array.from({ length: A.getCount() }, (_, i) => A.getElement(i, []).map((x, e) => x * s + T[e])), I: p.getIndices().getArray() }; };
    const lok = tocke("Aortic arch"), G = [];
    for (let t = 0; t < lok.I.length; t += 3) for (let a = 0; a <= 8; a++) for (let b = 0; a + b <= 8; b++) G.push([0, 1, 2].map((e) => (lok.P[lok.I[t]][e] * a + lok.P[lok.I[t + 1]][e] * b + lok.P[lok.I[t + 2]][e] * (8 - a - b)) / 8));
    for (const id of ["Brachiocephalic trunk", "Left common carotid artery", "Left subclavian artery"]) {
      const naj = Math.min(...tocke(id).P.map((p) => G.reduce((m, g) => Math.min(m, Math.hypot(p[0] - g[0], p[1] - g[1], p[2] - g[2])), 1)));
      assert.ok(naj < 0.0015, `${d} ${id}: ${(naj * 1000).toFixed(1)} mm od loka aorte`);
    }
  }
});

test("objavljene žile so gladke in zaprte", async () => {
  for (const d of ["telo", "telo-hd"]) {
    const deli = (await io.read(path.join(D3, d, "zile.glb"))).getRoot().listNodes();
    for (const id of ["Femoral artery.l", "Femoral vein.r", "Radial artery.l", "External iliac artery.r", "Internal carotid artery.l"]) {
      const p = deli.find((n) => n.getExtras().zid === id).getMesh().listPrimitives()[0], P = p.getAttribute("POSITION"), N = p.getAttribute("NORMAL"), I = p.getIndices().getArray(), r = new Map();
      let najvec = 0;
      for (let i = 0; i < I.length; i++) {
        const a = I[i], b = I[i - (i % 3) + ((i + 1) % 3)], k = a < b ? `${a},${b}` : `${b},${a}`;
        r.set(k, (r.get(k) || 0) + 1);
        const x = P.getElement(a, []), y = P.getElement(b, []), n = N.getElement(a, []), nb = N.getElement(b, []), l = Math.hypot(...x.map((v, e) => y[e] - v));
        // vzdolžni rob (normali kažeta skoraj enako, na kapici ne) sme od ravnine normale odstopati le malo (lomljena cev: do 25°)
        if (l > 0.05 && n.reduce((s, v, e) => s + v * nb[e], 0) > 0.87) najvec = Math.max(najvec, Math.abs(x.reduce((s, v, e) => s + (y[e] - v) * n[e], 0)) / l);
      }
      assert.ok([...r.values()].every((x) => x === 2), `${d} ${id}: ni zaprta`);
      assert.ok((Math.asin(najvec) * 180) / Math.PI < 25, `${d} ${id}: pregib ${((Math.asin(najvec) * 180) / Math.PI).toFixed(1)}°`);
    }
  }
});
