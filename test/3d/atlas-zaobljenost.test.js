// Zaobljene kosti in novo tanko črevo atlasa telesa (scripts/atlas/telo/zaobli.mjs, tanko_crevo.py): oglati robovi se ne smejo vrniti.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import { MeshoptDecoder } from "meshoptimizer";
import { PRAG, zaobliMrezo } from "../../scripts/atlas/telo/zaobli.mjs";

const D3 = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "public", "3d");
await MeshoptDecoder.ready;
const io = new NodeIO().registerExtensions(ALL_EXTENSIONS).registerDependencies({ "meshopt.decoder": MeshoptDecoder });
const datoteke = new Map();
const beri = (rel) => datoteke.get(rel) || (datoteke.set(rel, io.read(path.join(D3, "modeli", rel))), datoteke.get(rel));

// Mreža dela v metrih: točke, normale, indeksi in oznaka mesta (šivi normal so na istem mestu).
async function del(rel, id) {
  const node = (await beri(rel)).getRoot().listNodes().find((n) => n.getExtras().zid === id);
  assert.ok(node, `${rel}: manjka ${id}`);
  const p = node.getMesh().listPrimitives()[0], P = p.getAttribute("POSITION"), N = p.getAttribute("NORMAL"), s = node.getScale()[0], T = node.getTranslation();
  const mesta = new Map(), t = [], n = [], m = [];
  for (let i = 0; i < P.getCount(); i++) {
    const e = P.getElement(i, []), k = e.map((x) => Math.round(x * 1e5)).join();
    if (!mesta.has(k)) mesta.set(k, mesta.size);
    m.push(mesta.get(k));
    t.push(e.map((x, j) => x * s + T[j]));
    n.push(N.getElement(i, []));
  }
  const B = p.getAttribute("COLOR_0");
  return { t, n, m, I: p.getIndices().getArray(), barva: B ? t.map((_, i) => B.getElement(i, [])) : [] };
}
const minus = (a, b) => a.map((x, k) => x - b[k]);
const skalar = (a, b) => a.reduce((v, x, k) => v + x * b[k], 0);
// Delež robov, ki od gladke krivulje odstopajo za več kot prag (ostri robovi, kot normal nad 60°, ne štejejo).
function oglatih({ t, n, I }, prag) {
  let vsi = 0, slabi = 0;
  for (let i = 0; i < I.length; i++) {
    const a = I[i], b = I[i - (i % 3) + ((i + 1) % 3)];
    if (a > b || skalar(n[a], n[b]) < 0.5) continue;
    const d = minus(t[b], t[a]), u = skalar(d, n[a]), v = -skalar(d, n[b]);
    vsi++;
    if (Math.hypot(...n[a].map((x, k) => (u * x + v * n[b][k]) / 8)) > prag) slabi++;
  }
  return slabi / vsi;
}
// Vogali trikotnikov, pri katerih gleda normala točke v nasprotno smer kot ploskev: tam se cev na notranji strani zavoja prepogne skozi sebe.
function prepognjenih({ t, n, I }) {
  let k = 0;
  for (let i = 0; i < I.length; i += 3) {
    const [a, b, c] = I.slice(i, i + 3), u = minus(t[b], t[a]), v = minus(t[c], t[a]), f = [u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0]];
    for (const e of [a, b, c]) if (skalar(f, n[e]) < 0) k++;
  }
  return k;
}
// Robovi, ki jih ne delita natanko dva trikotnika (0 = zaprta površina).
function odprtih({ m, I }) {
  const r = new Map();
  for (let i = 0; i < I.length; i++) {
    const a = m[I[i]], b = m[I[i - (i % 3) + ((i + 1) % 3)]];
    if (a !== b) r.set(a < b ? `${a},${b}` : `${b},${a}`, (r.get(a < b ? `${a},${b}` : `${b},${a}`) || 0) + 1);
  }
  return [...r.values()].filter((x) => x !== 2).length;
}

test("zaobliMrezo: iz osmerca z normalami krogle nastane krogla brez razpok", () => {
  const P = Float32Array.from([1, 0, 0, -1, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 1, 0, 0, -1]);
  const I = [0, 2, 4, 2, 1, 4, 1, 3, 4, 3, 0, 4, 2, 0, 5, 1, 2, 5, 3, 1, 5, 0, 3, 5];
  // sosednji normali osmerca sta pravokotni (nad mejo ostrega roba), zato se prva razdelitev naredi vnaprej
  const s = Math.SQRT1_2, ravno = zaobliMrezo({ P, N: P, B: null, I }, 0.001);
  assert.equal(ravno.I.length, I.length, "pravi robovi (90°) ostanejo ostri");
  const Q = [...P], J = [], sred = new Map();
  const sr = (a, b) => { const k = [a, b].sort().join(); if (!sred.has(k)) { sred.set(k, Q.length / 3); for (let e = 0; e < 3; e++) Q.push((P[a * 3 + e] + P[b * 3 + e]) * s); } return sred.get(k); };
  for (let t = 0; t < I.length; t += 3) { const [a, b, c] = I.slice(t, t + 3), x = sr(a, b), y = sr(b, c), z = sr(c, a); J.push(a, x, z, x, b, y, z, y, c, x, y, z); }
  const V = Float32Array.from(Q), r = zaobliMrezo({ P: V, N: V, B: null, I: J }, 0.004, 3);
  assert.ok(r.I.length > 2 * J.length, "robovi so razdeljeni");
  for (let i = 0; i < r.P.length; i += 3) assert.ok(Math.abs(Math.hypot(r.P[i], r.P[i + 1], r.P[i + 2]) - 1) < 0.03, "točke ležijo na krogli (sredina tetive bi bila 0,13 pod njo)");
  assert.equal(odprtih({ m: [...Array(r.P.length / 3).keys()], I: r.I }), 0, "med različno razdeljenimi trikotniki ni razpok");
});

test("kosti kolena in lobanje so zaobljene, stegnenica nima trna", async () => {
  for (const d of ["telo", "telo-hd"]) {
    for (const id of ["Femur.l", "Femur.r", "Tibia.l", "Patella.l", "Fibula.l", "Frontal bone", "Parietal bone.l"]) {
      const x = oglatih(await del(`${d}/okostje.glb`, id), PRAG.okostje[d] * 1.5);
      assert.ok(x < 0.01, `${d} ${id}: ${(x * 100).toFixed(1)} % oglatih robov`);
    }
    // trn vira: plosekev ob konici je gledala skoraj pravokotno na normalo oglišča (skalarni produkt 0,06)
    const { t, n, I } = await del(`${d}/okostje.glb`, "Femur.l");
    let naj = 1;
    for (let i = 0; i < I.length; i += 3) {
      const [a, b, c] = [t[I[i]], t[I[i + 1]], t[I[i + 2]]], u = minus(b, a), v = minus(c, a);
      if (Math.hypot(a[0] - 0.038, a[1] - 0.4765, a[2] + 0.0335) > 0.006) continue;
      const f = [u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0]], l = Math.hypot(...f);
      if (l > 1e-10) for (let k = 0; k < 3; k++) naj = Math.min(naj, skalar(f, n[I[i + k]]) / l / Math.hypot(...n[I[i + k]]));
    }
    assert.ok(naj > 0.6, `${d}: konica na notranjem kondilu (${naj.toFixed(2)})`);
  }
});

test("tanko črevo: tešče in vito črevo se stikata, sta gladki in vodita od dvanajstnika do slepega črevesa", async () => {
  const vrstice = JSON.parse(fs.readFileSync(path.join(D3, "atlas-strukture.json"), "utf8"));
  const imena = JSON.parse(fs.readFileSync(path.join(D3, "atlas-imena.json"), "utf8"));
  assert.equal(imena.Ileum.sl, "vito črevo");
  const j = vrstice.find((x) => x.id === "Jejunum"), i = vrstice.find((x) => x.id === "Ileum");
  assert.deepEqual(i.pot, j.pot);
  assert.ok(j.c[0] > i.c[0] && j.c[1] > i.c[1], "tešče črevo leži bolj levo in višje od vitega");
  const najblizje = (A, B) => { let d = Infinity; for (const a of A.t) for (const b of B.t) d = Math.min(d, (a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2 + (a[2] - b[2]) ** 2); return Math.sqrt(d); };
  for (const d of ["telo", "telo-hd"]) {
    const [J, L] = [await del(`${d}/organi.glb`, "Jejunum"), await del(`${d}/organi.glb`, "Ileum")];
    assert.ok(oglatih(J, 0.0011) < 0.02 && oglatih(L, 0.0011) < 0.02, `${d}: cev je oglata`);
    const x = prepognjenih(J) + prepognjenih(L);
    assert.ok(x < 120, `${d}: zaščipnjeni zavoji (${x} vogalov; črevo pred blagimi zavoji 318 in 404)`);
    assert.ok(J.I.length + L.I.length > 3 * (d === "telo" ? 10000 : 30000), `${d}: premalo trikotnikov`);
    assert.deepEqual([odprtih(J), odprtih(L)], [0, 0], `${d}: oba dela sta zaprta`);
    if (d === "telo-hd") {
      // skupna mesta obeh delov: Map namesto vseh parov (11.000 × 16.000 točk)
      const kljuc = (p) => p.map((x) => Math.round(x * 5e3)).join(), J0 = new Set(J.t.map(kljuc));
      assert.ok(L.t.filter((p) => J0.has(kljuc(p))).length > 10, "telo-hd: stik teščega in vitega črevesa");
      continue;
    }
    assert.ok(najblizje(J, L) < 1e-4, "stik teščega in vitega črevesa");
    assert.ok(najblizje(J, await del("telo/organi.glb", "Duodenum")) < 0.004, "stik z dvanajstnikom");
    assert.ok(najblizje(L, await del("telo/organi.glb", "Ascending colon")) < 0.004, "stik s slepim črevesom");
  }
});

// Za vsako točko, ki jo ploskev P v čelni ravnini pokrije: [z točke, najmanjši z ploskve, največji z ploskve].
function obPloskvi(tocke, P) {
  const C = 0.004, mreza = new Map(), izid = [];
  for (let i = 0; i < P.I.length; i += 3) {
    const T = [P.t[P.I[i]], P.t[P.I[i + 1]], P.t[P.I[i + 2]]], [x0, y0, x1, y1] = [Math.min, Math.max].flatMap((f) => [0, 1].map((e) => Math.floor(f(...T.map((p) => p[e])) / C)));
    for (let x = x0; x <= x1; x++) for (let y = y0; y <= y1; y++) mreza.set(`${x},${y}`, [...(mreza.get(`${x},${y}`) || []), T]);
  }
  for (const p of tocke) {
    const z = [];
    for (const [a, b, c] of mreza.get(`${Math.floor(p[0] / C)},${Math.floor(p[1] / C)}`) || []) {
      const D = (b[0] - a[0]) * (c[1] - a[1]) - (c[0] - a[0]) * (b[1] - a[1]), u = ((p[0] - a[0]) * (c[1] - a[1]) - (c[0] - a[0]) * (p[1] - a[1])) / D, v = ((b[0] - a[0]) * (p[1] - a[1]) - (p[0] - a[0]) * (b[1] - a[1])) / D;
      if (u >= 0 && v >= 0 && u + v <= 1) z.push(a[2] + u * (b[2] - a[2]) + v * (c[2] - a[2]));
    }
    if (z.length) izid.push([p[2], Math.min(...z), Math.max(...z)]);
  }
  return izid;
}

test("tanko črevo leži za veliko pečico in ne sili skoznjo; oporek je zaprt list med zankami in hrbtno steno", async () => {
  const vrstice = JSON.parse(fs.readFileSync(path.join(D3, "atlas-strukture.json"), "utf8"));
  assert.equal(JSON.parse(fs.readFileSync(path.join(D3, "atlas-imena.json"), "utf8")).Mesentery.sl, "opornjak tankega črevesa");
  assert.deepEqual(vrstice.filter((x) => x.id === "Mesentery").map((x) => [x.sistem, x.material]), [["organi", "Mesentery"]]);
  for (const d of ["telo", "telo-hd"]) {
    const [J, L, M, P, ...U] = await Promise.all(["Jejunum", "Ileum", "Mesentery", "Greater omentum", "Ureter.l", "Ureter.r"].map((id) => del(`${d}/organi.glb`, id))), D = await del(`${d}/organi.glb`, "Duodenum"), Z = await Promise.all(["Common iliac artery.l", "Common iliac artery.r"].map((id) => del(`${d}/zile.glb`, id))), zanke = [...J.t, ...L.t];
    const delez = (izid, f) => (assert.ok(izid.length > 30, `${d}: ${izid.length} točk`), izid.filter(f).length / izid.length);
    const pred = delez(obPloskvi(zanke, P), ([z, , naj]) => z > naj + 0.001);
    assert.ok(pred < 0.002, `${d}: ${(pred * 100).toFixed(2)} % točk črevesa je pred veliko pečico`);
    assert.equal(odprtih(M), 0, `${d}: oporek je zaprt`);
    const zila = [1, 2].map((k) => M.barva.filter((b) => b[k] < 0.5 && b[3 - k] > 0.5).length);
    assert.ok(zila[0] > (d === "telo" ? 1200 : 4000) && zila[1] > (d === "telo" ? 450 : 1200), `${d}: oporek ima arterije in vene (${zila})`);
    // deblo ob prečkanju dvanajstnika: vena je na človekovi desni (−x) in arterija na mestu arterije iz plasti žil
    const naVisini = (del, k) => { // sredina cevi v ravnini y = 1,045 m
      const x = [], y = 1.045, je = (i) => k == null || (del.barva[i][k] < 0.5 && del.barva[i][3 - k] > 0.5);
      for (let i = 0; i < del.I.length; i++) {
        const a = del.I[i], b = del.I[i % 3 === 2 ? i - 2 : i + 1], [A, B] = [del.t[a], del.t[b]];
        if (je(a) && je(b) && A[1] > y !== B[1] > y) x.push(A[0] + ((B[0] - A[0]) * (y - A[1])) / (B[1] - A[1]));
      }
      const blizu = x.filter((v) => Math.abs(v + 0.01) < 0.008);
      return (Math.min(...blizu) + Math.max(...blizu)) / 2;
    };
    const [xA, xV, xP] = [naVisini(M, 1), naVisini(M, 2), naVisini(await del(`${d}/zile.glb`, "Superior mesenteric artery"))];
    assert.ok(xV < xA - 0.002, `${d}: vena desno od arterije (${xV}, ${xA})`);
    assert.ok(Math.abs(xA - xP) < 0.004, `${d}: deblo na mestu zgornje oporkove arterije (${xA}, ${xP})`);
    // žile ležijo na listu, spredaj ne gledajo ven in ne sekajo sosednjih organov (globina, m)
    const jeZila = (i) => Math.min(M.barva[i][1], M.barva[i][2]) < 0.5, tz = M.t.filter((_, i) => jeZila(i)), list = { t: M.t, I: [] };
    for (let i = 0; i < M.I.length; i += 3) if (!jeZila(M.I[i]) && !jeZila(M.I[i + 1]) && !jeZila(M.I[i + 2])) list.I.push(M.I[i], M.I[i + 1], M.I[i + 2]);
    const obListu = obPloskvi(tz, list), nadPragom = (f) => obListu.filter(f).length / obListu.length;
    assert.ok(nadPragom(([z, a]) => z < a - 0.004) < 0.04, `${d}: žile visijo za oporkom (${nadPragom(([z, a]) => z < a - 0.004)})`);
    assert.ok(nadPragom(([z, , b]) => z > b + 0.001) < 0.005, `${d}: žile gledajo skozi oporek med zanke`);
    for (const [ime, o] of [["dvanajstnik", D], ["leva skupna črevnična arterija", Z[0]], ["desna skupna črevnična arterija", Z[1]]]) {
      const globina = Math.max(...obPloskvi(tz, o).map(([z, a, b]) => Math.min(z - a, b - z)));
      assert.ok(globina < 0.0035, `${d}: žila sega ${(globina * 1000).toFixed(1)} mm v organ ${ime}`);
    }
    const skozi = delez(obPloskvi(zanke, M), ([z, naj]) => z < naj - 0.001), predOporekom = (deli) => delez(obPloskvi(deli.flatMap((u) => u.t), M), ([z, , naj]) => z > naj + 0.001);
    assert.ok(skozi < 0.02, `${d}: ${(skozi * 100).toFixed(2)} % točk črevesa gleda skozi oporek`);
for (const [ime, deli] of [["sečevodov", U], ["dvanajstnika", [D]], ["medeničnih arterij", Z]]) {
      const x = predOporekom(deli);
      assert.ok(x < 0.03, `${d}: ${(x * 100).toFixed(2)} % točk ${ime} je pred opornjakom`);
    }
  }
});

// Delež površine vezi, ki leži v kosti: žarek iz težišča vsakega trikotnika naprej (+z) liho mnogokrat seka isto kost.
function delezVKosti(vez, kosti) {
  const C = 0.004, mreza = new Map(), sx = 0.013, sy = 0.021;
  kosti.forEach(({ t, I }, k) => {
    for (let i = 0; i < I.length; i += 3) {
      const T = [t[I[i]], t[I[i + 1]], t[I[i + 2]]], od = [0, 1].map((e) => Math.floor(Math.min(...T.map((p) => p[e])) / C) - 1), doo = [0, 1].map((e) => Math.floor(Math.max(...T.map((p) => p[e])) / C) + 1);
      for (let x = od[0]; x <= doo[0]; x++) for (let y = od[1]; y <= doo[1]; y++) mreza.set(`${x},${y}`, [...(mreza.get(`${x},${y}`) || []), [k, ...T]]);
    }
  });
  let vse = 0, v = 0;
  for (let i = 0; i < vez.I.length; i += 3) {
    const [a, b, c] = [0, 1, 2].map((k) => vez.t[vez.I[i + k]]), u = minus(b, a), w = minus(c, a), p = a.map((x, k) => (x + b[k] + c[k]) / 3);
    const S = Math.hypot(u[1] * w[2] - u[2] * w[1], u[2] * w[0] - u[0] * w[2], u[0] * w[1] - u[1] * w[0]) / 2, n = {};
    for (const [k, q, r, s] of mreza.get(`${Math.floor(p[0] / C)},${Math.floor(p[1] / C)}`) || []) {
      // žarek p + h·(sx, sy, 1): v ravnini, premaknjeni za sx·z in sy·z, je to test točke v trikotniku
      const Q = [q, r, s].map((e) => [e[0] - p[0] - sx * (e[2] - p[2]), e[1] - p[1] - sy * (e[2] - p[2]), e[2] - p[2]]);
      const f = [0, 1, 2].map((m) => Q[(m + 1) % 3][0] * Q[(m + 2) % 3][1] - Q[(m + 1) % 3][1] * Q[(m + 2) % 3][0]), D = f[0] + f[1] + f[2];
      if (!D || f.some((x) => x * D < 0)) continue;
      const h = (f[0] * Q[0][2] + f[1] * Q[1][2] + f[2] * Q[2][2]) / D;
      if (h > 0 && h < 0.02) n[k] = (n[k] || 0) + 1;
    }
    vse += S;
    if (Object.values(n).some((x) => x % 2)) v += S;
  }
  return v / vse;
}
test("zaobljena vretenca ne prebadajo sprednje vzdolžne vezi", async () => {
  for (const d of ["telo", "telo-hd"]) {
    const idji = (await beri(`${d}/okostje.glb`)).getRoot().listNodes().map((n) => n.getExtras().zid).filter((id) => /^(Vertebra|Axis|Sacrum)/.test(id || ""));
    assert.ok(idji.length > 15, `${d}: vretenca ${idji.length}`);
    const x = delezVKosti(await del(`${d}/sklepi.glb`, "Anterior longitudinal ligament"), await Promise.all(idji.map((id) => del(`${d}/okostje.glb`, id))));
    // vir sam 3,3 in 4,6 %; zaobljevanje brez omejitve 8,5 in 7,1 %
    assert.ok(x < 0.055, `${d}: ${(x * 100).toFixed(1)} % površine vezi je v vretencih`);
  }
});
