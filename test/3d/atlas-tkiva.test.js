// Tkiva v atlasu telesa: kite na mišicah, hrustanec na kosteh in snopi vlaken so zapisani v barvi oglišč (COLOR_0:
// R okluzija, G in B prečni koordinati vlaken ali šiv, A osnovno tkivo); scripts/atlas/telo/drugo_tkivo.mjs.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import { MeshoptDecoder } from "meshoptimizer";
import { vzorecTkiva } from "../../public/3d/tkiva-vzorci.js";

const ROOT = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const vrstice = JSON.parse(fs.readFileSync(path.join(ROOT, "public/3d/atlas-strukture.json"), "utf8"));
// Edine strukture med mišicami, ki so res samo kita ali ovojnica iz veziva.
const SAMO_KITA = /^(Common tendinous ring|Trochlea|Epicranial aponeurosis|Tendon of |Calcaneal tendon|Iliotibial tract|Tendinous arch)/;

async function barve(rel) {
  await MeshoptDecoder.ready;
  const doc = await new NodeIO().registerExtensions(ALL_EXTENSIONS).registerDependencies({ "meshopt.decoder": MeshoptDecoder }).read(path.join(ROOT, "public/3d/modeli", rel));
  const izid = new Map();
  for (const n of doc.getRoot().listNodes()) {
    const c = n.getMesh()?.listPrimitives()[0].getAttribute("COLOR_0");
    if (c) izid.set(n.getExtras()?.zid || n.getName(), c.getArray());
  }
  return izid;
}
// Mišica v prostoru modela (m; x desna–leva, y gor, z naprej), z barvo oglišč in trikotniki.
async function misica(rel, id) {
  await MeshoptDecoder.ready;
  const doc = await (odprto[rel] ||= new NodeIO().registerExtensions(ALL_EXTENSIONS).registerDependencies({ "meshopt.decoder": MeshoptDecoder }).read(path.join(ROOT, "public/3d/modeli", rel)));
  const n = doc.getRoot().listNodes().find((x) => x.getMesh() && (x.getExtras()?.zid || x.getName()) === id);
  const prim = n.getMesh().listPrimitives()[0], M = n.getWorldMatrix(), P = prim.getAttribute("POSITION");
  const toc = [], p = [];
  for (let i = 0; i < P.getCount(); i++) {
    P.getElement(i, p);
    toc.push([0, 1, 2].map((k) => M[k] * p[0] + M[4 + k] * p[1] + M[8 + k] * p[2] + M[12 + k]));
  }
  return { toc, barva: prim.getAttribute("COLOR_0").getArray(), idx: prim.getIndices().getArray() };
}
const odprto = {};
// Povprečni naklon vlaken (stopinje, −90 … 90): 0 = vodoravno, + = navzgor in stran od sredine telesa. Gledano od
// spredaj, z `okrog` pa po obodu trupa (na boku je »stran od sredine« proti hrbtu). Vlakno teče tam, kjer je G enak.
function naklon({ toc, barva, idx }, pas = () => true, okrog = false) {
  let s = 0, c = 0;
  for (let i = 0; i < idx.length; i += 3) {
    const t = [idx[i], idx[i + 1], idx[i + 2]];
    const q = t.map((j) => toc[j]);
    if (!pas([0, 1, 2].map((k) => (q[0][k] + q[1][k] + q[2][k]) / 3))) continue;
    const e1 = q[1].map((v, k) => v - q[0][k]), e2 = q[2].map((v, k) => v - q[0][k]);
    const d1 = barva[t[1] * 4 + 1] - barva[t[0] * 4 + 1], d2 = barva[t[2] * 4 + 1] - barva[t[0] * 4 + 1];
    const f = e1.map((v, k) => v * d2 - e2[k] * d1); // smer v ploskvi z enakim G
    const stran = Math.sign(q[0][0]) || 1, r = okrog ? Math.hypot(q[0][0], q[0][2]) : 1;
    const x = okrog ? ((f[0] * q[0][2] - f[2] * q[0][0]) / r) * stran : f[0] * stran, y = f[1];
    s += 2 * x * y, c += x * x - y * y;
  }
  return (Math.atan2(s, c) * 90) / Math.PI;
}
const delez = (a, k, pogoj) => {
  let n = 0;
  for (let i = k; i < a.length; i += 4) if (pogoj(a[i])) n++;
  return n / (a.length / 4);
};

// Delež površine dela, ki ga pokriva drugo tkivo ali šiv v kanalu k (0 = v celoti, 255 = nič).
const delezPovrsine = ({ toc, barva, idx }, k) => {
  let vsa = 0, s = 0;
  for (let i = 0; i < idx.length; i += 3) {
    const [a, b, c] = [idx[i], idx[i + 1], idx[i + 2]], u = toc[b].map((v, e) => v - toc[a][e]), w = toc[c].map((v, e) => v - toc[a][e]);
    const p = Math.hypot(u[1] * w[2] - u[2] * w[1], u[2] * w[0] - u[0] * w[2], u[0] * w[1] - u[1] * w[0]);
    vsa += p;
    s += p * (1 - (barva[a * 4 + k] + barva[b * 4 + k] + barva[c * 4 + k]) / 765);
  }
  return s / vsa;
};

test("nobena mišica ni v celoti narisana kot kita (trapezasta mišica, upogibalke prstov ...)", () => {
  const napacne = vrstice.filter((r) => r.sistem === "misice" && r.material === "Tendon" && !SAMO_KITA.test(r.ime)).map((r) => r.id);
  assert.deepEqual(napacne, []);
  for (const id of ["Ascending part of trapezius muscle.l", "Flexor digitorum profundus.r", "Semitendinosus muscle.l"])
    assert.notEqual(vrstice.find((r) => r.id === id)?.material, "Tendon", id);
});

test("trapezasta mišica: zgornji del je padajoči, spodnji vzpenjajoči (TA2; v viru zamenjana)", () => {
  for (const s of ["l", "r"]) {
    const del = (ime) => vrstice.find((r) => r.ime === `${ime} part of trapezius muscle` && r.stran === s).c[1];
    assert.ok(del("Descending") > del("Transverse") && del("Transverse") > del("Ascending"));
  }
});

for (const mapa of ["telo", "telo-hd"]) {
  test(`${mapa}: mišice imajo trebuh, kite in snope vlaken; okluzija ostane`, async () => {
    const b = await barve(`${mapa}/misice.glb`);
    for (const ime of ["Ascending part of trapezius muscle", "Long head of biceps brachii", "Rectus femoris muscle", "Palmaris longus muscle"])
      for (const s of [".l", ".r"]) {
        const a = b.get(ime + s);
        assert.ok(a, ime + s);
        assert.ok(delez(a, 3, (x) => x < 60) > 0.03, `${ime + s}: brez kite`);
        assert.ok(delez(a, 3, (x) => x > 200) > 0.1, `${ime + s}: brez trebuha`);
      }
    const brezVlaken = [];
    let temnih = 0;
    for (const r of vrstice) {
      if (r.sistem !== "misice" || !r.vl) continue;
      const a = b.get(r.id);
      let lo = 255, hi = 0;
      for (let i = 1; i < a.length; i += 4) (lo = Math.min(lo, a[i])), (hi = Math.max(hi, a[i]));
      if (hi - lo < 60) brezVlaken.push(`${r.id} ${hi - lo}`);
      if (delez(a, 0, (x) => x < 250) > 0) temnih++;
      assert.ok(r.vl >= 8 && r.vl <= 32, `${r.id}: snopov ${r.vl}`);
    }
    assert.deepEqual(brezVlaken, [], "prečna koordinata vlaken mora segati čez mišico");
    assert.ok(temnih > 200, `zapečena okluzija (R) je ostala: ${temnih} mišic`);
  });

  test(`${mapa}: vlakna trupnih mišic tečejo v pravo smer, trebušne aponevroze so ob sredini`, async () => {
    const f = `${mapa}/misice.glb`;
    for (const s of [".l", ".r"]) {
      const med = (ime, od, do_, pas) => async () => {
        const a = naklon(await misica(f, ime + s), pas, !!pas);
        assert.ok(a >= od && a <= do_, `${ime + s}: naklon ${a.toFixed(0)}°, pričakovan ${od} … ${do_}`);
      };
      // spodnji del trapezaste mišice (v viru »descending«): od trnov navzgor in vstran, vzporedno z zunanjim robom
      await med("Descending part of trapezius muscle", 50, 88)();
      await med("Transversus thoracis muscle", 20, 75)();
      // na boku: zunanja poševna navzdol proti sredini (roke v žepih), notranja navzgor proti sredini
      const bok = (c) => Math.abs(c[0]) > 0.09 && c[1] > 1.02 && c[1] < 1.12;
      const kosa = await misica(f, `External abdominal oblique muscle${s}`);
      await med("External abdominal oblique muscle", 25, 80, bok)();
      await med("Internal abdominal oblique muscle", -80, -25, bok)();
      const meso = (m, pogoj) => {
        const i = m.toc.map((_, j) => j).filter((j) => pogoj(m.toc[j]));
        return i.reduce((v, j) => v + m.barva[j * 4 + 3], 0) / i.length / 255;
      };
      const spredaj = (c) => c[2] > 0.06 && c[1] > 1.0 && c[1] < 1.2;
      assert.ok(meso(kosa, (c) => spredaj(c) && Math.abs(c[0]) < 0.04) < 0.15, "ob sredini je aponevroza");
      assert.ok(meso(kosa, (c) => Math.abs(c[0]) > 0.11 && c[1] > 1.05) > 0.7, "na boku je mišica");
      // prečna trebušna: v višini popka je za premo mišico kita, pod rebri sega meso skoraj do sredine
      const precna = await misica(f, `Transversus abdominis muscle${s}`);
      const pas = (od, do_) => (c) => c[2] > 0.05 && c[1] > od && c[1] < do_ && Math.abs(c[0]) > 0.035 && Math.abs(c[0]) < 0.06;
      assert.ok(meso(precna, pas(0.98, 1.05)) < 0.2, "prečna trebušna: ob popku je aponevroza");
      assert.ok(meso(precna, pas(1.13, 1.2)) > 0.6, "prečna trebušna: pod rebri je mišica");
    }
  });

  test(`${mapa}: kosti imajo sklepni hrustanec, lobanja šive, zobje korenine`, async () => {
    const b = await barve(`${mapa}/okostje.glb`);
    for (const id of ["Femur.l", "Humerus.r", "Upper canine.l"]) assert.ok(delez(b.get(id), 3, (x) => x < 60) > 0.02, id);
    // šiv temenice: delež površine (ne oglišč), da je merilo isto tudi po zgostitvi mreže (vir 8,7–9,2 %)
    const siv = delezPovrsine(await misica(`${mapa}/okostje.glb`, "Parietal bone.l"), 1);
    assert.ok(siv > 0.075 && siv < 0.105, `šiv temenice ${(siv * 100).toFixed(1)} %`);
    assert.ok(delez(b.get("Femur.l"), 3, (x) => x > 200) > 0.4, "stegnenica je večinoma kost");
  });
}

test("vzorci tkiv: telefon ima barve tkiv brez dragih vzorcev organov, GLSL ima parne oklepaje", () => {
  for (const razred of ["misica", "kost", "zob", "koza", "oko", "sluznica", "pljuca"])
    for (const polno of [true, false]) {
      const g = vzorecTkiva(razred, polno);
      assert.equal(!!g, polno || !["sluznica", "pljuca"].includes(razred), `${razred} ${polno}`);
      assert.doesNotMatch(g, /undefined|NaN|\$\{/);
      for (const [o, z] of ["()", "{}", "[]"]) assert.equal(g.split(o).length, g.split(z).length, `${razred}: ${o}${z}`);
    }
  assert.equal(vzorecTkiva("zila", true), "");
  assert.ok(vzorecTkiva("misica", false).length < vzorecTkiva("misica", true).length);
});
