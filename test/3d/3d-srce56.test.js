// Srce v »Organih v 3D« (scripts/atlas/srce56): eno vodotesno telo, razrezano na dele. Preverja pravilo šivov v pregledu
// mrež (preveri-sive.mjs), da prerez res odpre vse štiri votline in pokaže zaklopke, ter da pokrov in rezna ploskev nista
// nikoli vidna hkrati. Luknje celega srca preverja 3d-mreze.test.js. Zagon: node --test test/3d/3d-srce56.test.js
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import { MeshoptDecoder } from "meshoptimizer";
import { SKUPINE } from "../../public/3d/skupine.js";
import { ENO_TELO, nepokritiRobovi } from "../../scripts/atlas/preveri-sive.mjs";

const ORGANI = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "public", "3d", "modeli", "organi-3d");
const j = JSON.parse(fs.readFileSync(path.join(ORGANI, "srce.json"), "utf8"));

// Kocka 1 × 1 × 1, prerezana pri z = 0,5: spodnja in zgornja polovica sta vsaka zase odprti (štirje robovi na rezu).
const polovica = (z0, z1, odprta, dz = 0) => {
  const p = Float64Array.from([[0, 0], [1, 0], [1, 1], [0, 1]].flatMap(([x, y]) => [x, y, z0 + dz]).concat([[0, 0], [1, 0], [1, 1], [0, 1]].flatMap(([x, y]) => [x, y, z1 + dz])));
  const dno = [0, 2, 1, 0, 3, 2], vrh = [4, 5, 6, 4, 6, 7];
  const plasc = [0, 1, 5, 0, 5, 4, 1, 2, 6, 1, 6, 5, 2, 3, 7, 2, 7, 6, 3, 0, 4, 3, 4, 7];
  return { p, idx: Uint32Array.from([...plasc, ...(odprta === "vrh" ? dno : vrh)]) };
};
const VSI = { vse: { viden: () => true, preveri: () => true } };
const robovi = (deli, pogledi = VSI) => nepokritiRobovi(deli, pogledi).map((r) => [r.odprtiRobovi, r.luknje]);

test("šiv med deloma enega telesa ni luknja, razmik in manjkajoč sosed sta", () => {
  const a = { tkivo: "stena", ...polovica(0, 0.5, "vrh") }, b = { tkivo: "stena-p", ...polovica(0.5, 1, "dno") };
  assert.deepEqual(robovi([a, b]), [[0, 0], [0, 0]], "polovici se stikata");
  assert.deepEqual(robovi([a]), [[4, 1]], "ena polovica sama je odprta");
  const proc = { tkivo: "stena-p", ...polovica(0.5, 1, "dno", 0.001) };
  assert.deepEqual(robovi([a, proc]), [[4, 1], [4, 1]], "reža 0,1 % višine je luknja");
  // sosed, ki je v pogledu skrit, šiva ne pokriva; del, ki je sam skrit, se v tem pogledu ne šteje
  const brezPokrova = { viden: (t) => !t.endsWith("-p"), preveri: () => true };
  assert.deepEqual(robovi([a, b], { prerez: brezPokrova }), [[4, 1], [0, 0]]);
  assert.deepEqual(robovi([a, b], { celota: VSI.vse, prerez: brezPokrova }), [[4, 1], [0, 0]], "šteje najslabši pogled");
});

test("pregled šivov velja samo za srce in pozna oba pogleda iz srce.json", () => {
  assert.deepEqual(Object.keys(ENO_TELO).sort(), ["srce-telefon.glb", "srce.glb"]);
  for (const [pogled, skrita] of [["prerez", j.pogledi.prerez.skrijTkiva], ["celota", j.pogledi.celota.skrijTkiva]]) {
    const s = ENO_TELO["srce.glb"][pogled];
    assert.deepEqual(Object.keys(j.tkiva).filter((t) => !s.viden(t)).sort(), [...skrita].sort(), pogled);
  }
});

test("srce.json: pokrov (tkiva -p) je v prerezu skrit, rezna ploskev v celem srcu", () => {
  const pokrov = Object.keys(j.tkiva).filter((t) => t.endsWith("-p"));
  assert.ok(pokrov.length >= 5);
  for (const t of pokrov) {
    assert.ok(j.pogledi.prerez.skrijTkiva.includes(t), `${t} v prerezu`);
    assert.ok(!j.pogledi.celota.skrijTkiva.includes(t), `${t} v celoti`);
  }
  assert.ok(j.pogledi.celota.skrijTkiva.includes("rez") && !j.pogledi.prerez.skrijTkiva.includes("rez"));
});

// Kar se vidi iz smeri kamere: globinska slika 1 mm vidnih mrež (samo delov iz `deli`, če so podani); vrne površino [cm²]
// po delu in tkivu ter »luknje« (ozadje, ki ga mreže z vseh strani obdajajo).
async function vidno(datoteka, pogled, deli = null) {
  await MeshoptDecoder.ready;
  const doc = await new NodeIO().registerExtensions(ALL_EXTENSIONS).registerDependencies({ "meshopt.decoder": MeshoptDecoder }).read(path.join(ORGANI, datoteka));
  const enota = (v) => { const l = Math.hypot(...v); return v.map((x) => x / l); };
  const kriz = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
  const z = enota(pogled.pogled), x = enota(kriz([0, 1, 0], z)), y = kriz(z, x);
  const N = 300, K = 0.001, glob = new Float64Array(N * N).fill(-Infinity), kdo = new Array(N * N).fill(null);
  const el = [0, 0, 0];
  for (const node of doc.getRoot().listNodes()) {
    const mesh = node.getMesh(), ex = node.getExtras();
    if (!mesh || pogled.skrijTkiva.includes(ex.tkivo) || pogled.skrijDele.includes(ex.del) || (deli && !deli.has(ex.del))) continue;
    const M = node.getWorldMatrix();
    for (const prim of mesh.listPrimitives()) {
      const pos = prim.getAttribute("POSITION"), idx = prim.getIndices().getArray();
      const q = Array.from({ length: pos.getCount() }, (_, i) => {
        pos.getElement(i, el);
        const w = [0, 1, 2].map((c) => M[c] * el[0] + M[4 + c] * el[1] + M[8 + c] * el[2] + M[12 + c]);
        return [x, y, z].map((o, c) => (o[0] * w[0] + o[1] * w[1] + o[2] * w[2]) / (c < 2 ? K : 1) + (c < 2 ? N / 2 : 0));
      });
      for (let f = 0; f < idx.length; f += 3) {
        const [a, b, c] = [q[idx[f]], q[idx[f + 1]], q[idx[f + 2]]];
        const D = (b[0] - a[0]) * (c[1] - a[1]) - (c[0] - a[0]) * (b[1] - a[1]);
        if (Math.abs(D) < 1e-12) continue;
        for (let v = Math.max(0, Math.ceil(Math.min(a[1], b[1], c[1]))); v <= Math.min(N - 1, Math.max(a[1], b[1], c[1])); v++) {
          for (let u = Math.max(0, Math.ceil(Math.min(a[0], b[0], c[0]))); u <= Math.min(N - 1, Math.max(a[0], b[0], c[0])); u++) {
            const s = ((u - a[0]) * (c[1] - a[1]) - (c[0] - a[0]) * (v - a[1])) / D, t = ((b[0] - a[0]) * (v - a[1]) - (u - a[0]) * (b[1] - a[1])) / D;
            if (s < 0 || t < 0 || s + t > 1) continue;
            const g = a[2] + s * (b[2] - a[2]) + t * (c[2] - a[2]);
            if (g > glob[v * N + u]) { glob[v * N + u] = g; kdo[v * N + u] = `${ex.del}|${ex.tkivo}`; }
          }
        }
      }
    }
  }
  const S = {};
  for (const k of kdo) if (k) S[k] = (S[k] || 0) + 0.01;
  const zunaj = new Uint8Array(N * N), vrsta = [0]; // slika je večja od srca: ogel je vedno ozadje
  zunaj[0] = 1;
  while (vrsta.length) {
    const i = vrsta.pop(), u = i % N;
    for (const n of [u > 0 ? i - 1 : -1, u < N - 1 ? i + 1 : -1, i - N, i + N]) if (n >= 0 && n < N * N && !zunaj[n] && !kdo[n]) { zunaj[n] = 1; vrsta.push(n); }
  }
  S.luknje = kdo.reduce((n, k, i) => n + (!k && !zunaj[i] ? 0.01 : 0), 0);
  return S;
}

for (const dat of ["srce.glb", "srce-telefon.glb"]) {
  test(`${dat}: prerez odpre vse štiri votline in pokaže zaklopke, celo srce je zaprto`, async () => {
    const [p, c] = await Promise.all([vidno(dat, j.pogledi.prerez), vidno(dat, j.pogledi.celota)]);
    // notranjost votline skupaj s tem, kar raste iz njene stene
    const votline = { "levi-prekat": ["trabekule-levega-prekata"], "desni-prekat": ["trabekule-desnega-prekata", "conus-arteriosus"], "levi-preddvor": ["levo-srcno-uho"], "desni-preddvor": ["glavnicaste-misice", "mejni-greben", "ovalna-kotanja", "desno-srcno-uho"] };
    for (const [v, se] of Object.entries(votline)) {
      const s = [v, ...se].reduce((n, d) => n + (p[`${d}|endokard`] || 0), 0);
      assert.ok(s >= 2, `${v}: v prerezu vidno ${s.toFixed(1)} cm² notranjosti`);
    }
    assert.ok((p["av-zaklopki|zaklopka"] || 0) >= 1 && (p["pljucna-zaklopka|zaklopka"] || 0) >= 0.5 && (p["av-zaklopki|tetiva"] || 0) >= 0.5, JSON.stringify(p));
    const rez = Object.entries(p).filter(([k]) => k.endsWith("|rez")).reduce((n, [, s]) => n + s, 0);
    assert.ok(rez >= 10, `rezna ploskev ${rez.toFixed(1)} cm²`);
    // od zunaj se notranjost ne vidi, na površini pa sta sprednji žili v žlebu
    const notri = Object.entries(c).filter(([k]) => /\|(endokard|rez|tetiva|zaklopka)/.test(k)).reduce((n, [, s]) => n + s, 0);
    assert.ok(notri < 0.1, `v celem srcu vidno ${notri.toFixed(2)} cm² notranjosti`);
    assert.ok((c["sprednja-medprekatna-arterija|arterija-p"] || 0) > 0.5 && (c["velika-srcna-vena|vena-p"] || 0) > 0.3);
  });
}

// Skupina pokaže samo svoje člane. Trabekule, papilarne mišice in pretin so del iste stene, zato brez njih v prekatih zazijajo luknje.
const clani = (id) => {
  const izbrani = new Set(SKUPINE["organ-srce"].find((g) => g.id === id).deli);
  return new Set([...izbrani, ...j.deli.filter((d) => izbrani.has(d.skupina)).map((d) => d.id)]);
};
for (const dat of ["srce.glb", "srce-telefon.glb"]) {
  test(`${dat}: skupina »Prekata« ima v prerezu cele stene, »Pretina« pokaže pretin tudi v celem srcu`, async () => {
    const prekata = await vidno(dat, j.pogledi.prerez, clani("prekata"));
    assert.ok(prekata.luknje < 1.5, `prekata: ${prekata.luknje.toFixed(1)} cm² lukenj v stenah`);
    const brez = await vidno(dat, j.pogledi.prerez, new Set(["desni-prekat", "levi-prekat", "conus-arteriosus"]));
    assert.ok(brez.luknje > 1.5, `kontrola: brez trabekul in pretina so luknje (${brez.luknje.toFixed(1)} cm²)`);
    const pretina = await vidno(dat, j.pogledi.celota, clani("pretina"));
    assert.ok((pretina["medprekatni-pretin|endokard"] || 0) >= 8, `pretin v celem srcu: ${(pretina["medprekatni-pretin|endokard"] || 0).toFixed(1)} cm²`);
  });
}
