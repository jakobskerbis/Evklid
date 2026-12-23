// Oko krog r7 (scripts/atlas/oko-r7.mjs; ocena r6: »škripec je bel boben, narastišča premih mišic imajo žagast
// strgan rob, dvignjen ščit (1,3 mm debel konec trebuha), na telefonu ploščice; obroč je bel plastični pokrov; konec
// živca siv, brez vene«): ploščate kite premih mišic z gladko črto narastišča, odprt obroč škripca, skozi katerega gre
// kita zgornje poševne, tanek mat kitni obroč z vlakni, vena na koncu živca, merilo slike kot v r6.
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
const sub = (p, q) => [p[0] - q[0], p[1] - q[1], p[2] - q[2]];
const dot = (p, q) => p[0] * q[0] + p[1] * q[1] + p[2] * q[2];
const len = (p) => Math.hypot(...p);
const norm = (p) => p.map((x) => x / len(p));
const cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
const foto = J.tkiva["beločnica"].foto;
const C = foto.sredisce, A = norm(foto.os);
const kot = (p) => Math.acos(Math.max(-1, Math.min(1, dot(norm(sub(p, C)), A))));

async function beri(datoteka) {
  const doc = await new NodeIO().registerExtensions(ALL_EXTENSIONS).read(path.join(ORGANI, datoteka));
  const po = new Map();
  for (const n of doc.getRoot().listNodes()) {
    const m = n.getMesh();
    if (!m) continue;
    const W = n.getWorldMatrix(), P = [], UV = [], v = [0, 0, 0];
    const prim = m.listPrimitives()[0], a = prim.getAttribute("POSITION"), t = prim.getAttribute("TEXCOORD_0");
    for (let i = 0; i < a.getCount(); i++) {
      a.getElement(i, v);
      P.push([0, 1, 2].map((k) => W[k] * v[0] + W[4 + k] * v[1] + W[8 + k] * v[2] + W[12 + k]));
      UV.push(t.getElement(i, [0, 0]));
    }
    po.set(n.getName(), { P, UV, F: Array.from(prim.getIndices().getArray()), ex: n.getExtras() || {} });
  }
  const tex = doc.getRoot().listTextures().find((x) => /baza/.test(x.getName()));
  return { najdi: (rx) => [...po.entries()].find(([ime]) => rx.test(ime))?.[1], vse: [...po.values()], velikost: tex.getSize() };
}

// zunanja ploskev beločnice v smeri točke: žarek od zunaj proti središču zrkla (prvi zadetek)
function beločnica(S) {
  return (p) => {
    const d = norm(sub(p, C)), o = d.map((x, k) => C[k] + x * 0.03), r = d.map((x) => -x);
    let best = Infinity;
    for (let f = 0; f < S.F.length; f += 3) {
      const [a, b, c] = [S.P[S.F[f]], S.P[S.F[f + 1]], S.P[S.F[f + 2]]];
      if (dot(norm(sub(a, C)), d) < 0.99) continue;
      const e1 = sub(b, a), e2 = sub(c, a), q = cross(r, e2), det = dot(e1, q);
      if (Math.abs(det) < 1e-18) continue;
      const s = sub(o, a), u = dot(s, q) / det;
      if (u < 0 || u > 1) continue;
      const w = cross(s, e1), v = dot(r, w) / det;
      if (v < 0 || u + v > 1) continue;
      const t = dot(e2, w) / det;
      if (t > 0 && t < best) best = t;
    }
    return 0.03 - best;
  };
}

function normirniPolmer(vse) {
  const mn = [Infinity, Infinity, Infinity], mx = [-Infinity, -Infinity, -Infinity];
  for (const m of vse) for (const p of m.P) for (let k = 0; k < 3; k++) { mn[k] = Math.min(mn[k], p[k]); mx[k] = Math.max(mx[k], p[k]); }
  const s = mn.map((x, k) => (x + mx[k]) / 2);
  let r = 0;
  for (const m of vse) for (const p of m.P) r = Math.max(r, len(sub(p, s)));
  return r;
}

for (const datoteka of ["oko.glb", "oko-telefon.glb"]) {
  const telefon = datoteka.includes("telefon");

  test(`oko r7 (${datoteka}): kite premih mišic ležijo ploščato na beločnici, brez dvignjenega ščita in žagastega roba`, async () => {
    const { najdi } = await beri(datoteka);
    const rS = beločnica(najdi(/^sclera/));
    const eu = norm(cross(A, [1, 0, 0])), ev = cross(A, eu);
    for (const ime of ["Superior", "Inferior", "Medial", "Lateral"]) {
      const m = najdi(new RegExp(`^${ime} rectus`));
      assert.ok(m.ex.r7 && m.ex.kita, `${ime} rectus iz kroga r7`);
      const R = 0.0125;
      const vidne = m.P.map((p) => ({ p, k: kot(p), h: len(sub(p, C)) - rS(p) })).filter((x) => x.h > -0.00002);
      const kmin = Math.min(...vidne.map((x) => x.k));
      // r6: konec trebuha 1,2–1,4 mm nad beločnico (ščit); kita je ob narastišču tanka
      const spredaj = vidne.filter((x) => (x.k - kmin) * R < 0.001);
      const hMax = Math.max(...spredaj.map((x) => x.h));
      assert.ok(hMax < 0.00025, `${ime} rectus: kita prvi mm za narastiščem ${(hMax * 1000).toFixed(2)} mm nad beločnico (< 0,25 mm)`);
      // gladka črta narastišča: sprednji rob vidnih oglišč po azimutnih predalih brez zobcev
      const az = (p) => { const d = sub(p, C); return Math.atan2(dot(d, ev), dot(d, eu)); };
      const s0 = norm(spredaj.reduce((v, x) => v.map((y, k) => y + norm(sub(x.p, C))[k]), [0, 0, 0])), aS = az(s0.map((x, k) => C[k] + x));
      const sp = spredaj.map((x) => ({ ...x, a: Math.atan2(Math.sin(az(x.p) - aS), Math.cos(az(x.p) - aS)) }));
      const a0 = Math.min(...sp.map((x) => x.a)), a1 = Math.max(...sp.map((x) => x.a)), B = 8, rob = new Array(B).fill(Infinity);
      for (const x of sp) { const b = Math.min(B - 1, Math.floor(((x.a - a0) / (a1 - a0)) * B)); rob[b] = Math.min(rob[b], x.k); }
      let zob = 0;
      for (let b = 2; b < B - 2; b++) if ([rob[b - 1], rob[b], rob[b + 1]].every(isFinite)) zob = Math.max(zob, Math.abs(rob[b] - (rob[b - 1] + rob[b + 1]) / 2) * R);
      assert.ok(zob < 0.00012, `${ime} rectus: zobec črte narastišča ${(zob * 1000).toFixed(3)} mm (r6 žaga ≈ 0,3 mm)`);
      // širina narastišča (pahljača) 8–12 mm
      const sir = (a1 - a0) * Math.sin(kmin) * R;
      assert.ok(sir > 0.008 && sir < 0.0125, `${ime} rectus: širina narastišča ${(sir * 1000).toFixed(1)} mm`);
    }
  });

  test(`oko r7 (${datoteka}): kita ima vezivno zaplato v atlasu (dovolj tekslov, brez ploščic na telefonu)`, async () => {
    const { najdi, velikost } = await beri(datoteka);
    const m = najdi(/^Lateral rectus/);
    // oglišča kite (zadnja dodana) imajo uv v zaplati: obseg v tekslih
    const uv = m.UV.slice(-200);
    const sx = (Math.max(...uv.map((x) => x[0])) - Math.min(...uv.map((x) => x[0]))) * velikost[0];
    const sy = (Math.max(...uv.map((x) => x[1])) - Math.min(...uv.map((x) => x[1]))) * velikost[1];
    assert.ok(sx >= (telefon ? 20 : 30) && sy >= (telefon ? 40 : 80), `zaplata kite ${sx.toFixed(0)} × ${sy.toFixed(0)} tekslov`);
  });

  test(`oko r7 (${datoteka}): škripec je odprt obroč, skozi katerega gre kita zgornje poševne`, async () => {
    const { najdi } = await beri(datoteka);
    const sk = najdi(/^Trochlea/), so = najdi(/^Superior oblique/);
    assert.ok(sk.ex.r7);
    const c = [0, 1, 2].map((k) => sk.P.reduce((v, p) => v + p[k], 0) / sk.P.length);
    // os obroča: smer najmanjše razpršenosti oglišč (PCA, potenčna metoda na obrnjeni matriki je odveč: 3 × 3)
    const M = [[0, 0, 0], [0, 0, 0], [0, 0, 0]];
    for (const p of sk.P) { const d = sub(p, c); for (let i = 0; i < 3; i++) for (let j = 0; j < 3; j++) M[i][j] += d[i] * d[j]; }
    let best = null;
    for (let t = 0; t < 4000; t++) {
      const u = norm([Math.sin(t * 2.399) * Math.sqrt(1 - ((t / 4000) * 2 - 1) ** 2), Math.cos(t * 2.399) * Math.sqrt(1 - ((t / 4000) * 2 - 1) ** 2), (t / 4000) * 2 - 1]);
      const v = dot(u, M.map((r) => dot(r, u)));
      if (!best || v < best.v) best = { u, v };
    }
    const os = best.u;
    const dolz = Math.max(...sk.P.map((p) => dot(sub(p, c), os))) - Math.min(...sk.P.map((p) => dot(sub(p, c), os)));
    const rMin = Math.min(...sk.P.map((p) => { const d = sub(p, c); return len(sub(d, os.map((x) => x * dot(d, os)))); }));
    assert.ok(dolz < 0.0014, `obroč je kratek (${(dolz * 1000).toFixed(2)} mm), ne boben (r6 rokav 1,8 mm)`);
    assert.ok(rMin > 0.0007, `odprtina obroča ${(rMin * 1000).toFixed(2)} mm od osi (ni poln valj)`);
    // kita gre skozi: oglišča kite v odprtini na obeh straneh ravnine obroča
    const v = so.P.filter((p) => { const d = sub(p, c); return len(sub(d, os.map((x) => x * dot(d, os)))) < rMin; }).map((p) => dot(sub(p, c), os));
    assert.ok(v.some((x) => x > 0.0003) && v.some((x) => x < -0.0003), "kita zgornje poševne gre skozi obroč");
  });

  test(`oko r7 (${datoteka}): kitni obroč je tanek, z vlakni; ovojnica ni enobarvna cev`, async () => {
    const { najdi } = await beri(datoteka);
    const O = najdi(/^Common tendinous ring/), ov = najdi(/^Dural sheath/);
    assert.ok(O.ex.r7 && ov.ex.r7);
    const { sredisce: Q, os } = J.tkiva["živec"].konec, Az = norm(os);
    const s = (p) => dot(sub(p, Q), Az), r = (p) => { const d = sub(p, Q); return len(sub(d, Az.map((x) => x * dot(d, Az)))); };
    const rIn = Math.min(...O.P.map(r));
    const rob = O.P.filter((p) => r(p) < rIn + 0.0001).map(s);
    assert.ok(Math.max(...rob) - Math.min(...rob) < 0.0002, `debelina obroča ob živcu ${((Math.max(...rob) - Math.min(...rob)) * 1000).toFixed(2)} mm < 0,2 mm (r6 0,3)`);
    for (const m of [O, ov]) {
      const u = new Set(m.UV.map((x) => x.map((y) => y.toFixed(4)).join(",")));
      assert.ok(u.size > 50, "uv po zaplati z vlakni (r6: en sam teksel)");
    }
  });

  test(`oko r7 (${datoteka}): merilo slike ostane kot v r6 (okvir popravljen za nov normirni polmer)`, async () => {
    const { vse } = await beri(datoteka);
    const R = normirniPolmer(vse);
    const ok = J.pogledi.celota.okvir, okP = J.pogledi.prerez.okvir;
    // r6: celota 1,2642 / 1,201 pri polmeru 30,099 / 30,003 mm; prerez 0,6826 / 0,6574
    const [c, p, R6] = telefon ? [ok.polmerTelefon, okP.polmerTelefon, 0.030003] : [ok.polmer, okP.polmer, 0.030099];
    const [c6, p6] = telefon ? [1.201, 0.6574] : [1.2642, 0.6826];
    assert.ok(Math.abs((c * R) / (c6 * R6) - 1) < 0.003, `celota: okvir v metrih ${(c * R * 1000).toFixed(2)} mm (r6 ${(c6 * R6 * 1000).toFixed(2)})`);
    assert.ok(Math.abs((p * R) / (p6 * R6) - 1) < 0.003, "prerez: okvir v metrih kot v r6");
  });
}

test("oko r7: konec živca ima krem osnovo, snopiče kot pike, ločen duralni obroč, arterijo in veno", () => {
  const k = J.tkiva["živec"].konec;
  assert.ok(k.arterija && k.vena, "arterija in vena");
  assert.ok(k.vena.r > 0.6 && k.vena.r < 0.8 && k.vena.velikost <= 0.1 && Math.abs(k.vena.kot) > 20, "drobna vena mehke ovojnice ob arteriji, ne na njej");
  const js = fs.readFileSync(path.join(KOREN, "public", "3d", "organ-zivec.js"), "utf8");
  assert.match(js, /export function konecZivcaGLSL\(/);
  assert.match(js, /orgKonV/, "enotne spremenljivke vene");
  assert.match(js, /vec3\( 0\.95, 0\.90, 0\.78 \)/, "krem osnova pokrova");
  assert.doesNotMatch(js, /ce\.y - ce\.x/, "snopiči niso zvezdasti robovi celic");
  const kita = J.tkiva.kita;
  assert.ok(kita.lak <= 0.2 && kita.sijaj <= 0.3, "vezivo (obroč, škripec, ovojnica) je mat");
});
