import test from "node:test";
import assert from "node:assert/strict";
import { preveriPodrocje, IMA_THREE, izmeri, MEJE } from "./3d-preveri-gradnik.js";

// Every matematika model follows the builder contract (docs/3d.md): info, parts with ime + opis,
// controls at every extreme, triangle and draw-call budgets, fits the unit sphere.
test("3D matematika: gradniki po pogodbi in v proračunu", { skip: IMA_THREE ? false : "three ni nameščen" }, async () => {
  const { seznam, izid } = await preveriPodrocje("matematika");
  assert.ok(seznam.length > 0);
  assert.equal(new Set(seznam.map((e) => e.id)).size, seznam.length, "id-ji niso enolični");
  for (const { e, mod, napake } of izid) {
    assert.deepEqual(napake, [], e.id);
    assert.equal(mod.info.podrocje, "matematika", e.id);
    assert.equal(mod.info.naslov, e.naslov, e.id);
    assert.equal(mod.info.predmet, e.predmet, e.id);
  }
});

// Telesa (j, 4. 11.): ob spremembi mer se podlaga in koordinatni sistem prilagodita (številke kažejo prave mere),
// obris začetne velikosti (»hologram«) ostane viden, tudi ko je večji od telesa, kamera pa se mehko umakne ali približa.
test("telesa: axes follow the sliders, the start-size hologram stays visible, the camera eases to the new scale", { skip: IMA_THREE ? false : "three ni nameščen" }, async () => {
  await preveriPodrocje("matematika"); // DOM stubs for canvas
  const THREE = await import("three");
  const { zgradi } = await import("../../public/3d/modeli/matematika/telesa.js");
  const r = zgradi(THREE, { kakovost: "nizka", gibanje: false, zacetek: {} });
  const a = r.nadzor.find((c) => c.id === "a"), telo = r.nadzor.find((c) => c.id === "telo");
  const obris = r.group.getObjectByName("obris-zacetka"), osi = r.group.getObjectByName("koordinatne-osi");
  const opis = () => r.deli.find((d) => d.id === "osi").opis;
  const m0 = r.merilo().oznaka;
  assert.equal(obris.visible, false, "no outline before a change");
  assert.ok(osi.count > 3, "axes with tick marks");
  assert.match(opis(), /x = 4,0\scm/);
  const fits = () => izmeri(r.group).polmer <= MEJE.polmer;
  a.vrednost = 6; a.ob(6);
  assert.notEqual(r.merilo().oznaka, m0, "a bigger cube rescales the grid");
  assert.match(opis(), /x = 6,0\scm/, "axis values follow the slider");
  assert.match(r.povzetek(), /V = 216,0/, "volume shown on the stage");
  assert.equal(obris.visible, true, "hologram of the start size is shown");
  assert.ok(fits());
  a.vrednost = 2; a.ob(2);
  assert.equal(obris.visible, true, "hologram stays visible when it is bigger than the solid");
  assert.equal(r.merilo().oznaka, m0, "the bigger hologram sets the scale, so the solid looks smaller");
  assert.ok(fits());
  telo.ob("valj");
  assert.equal(obris.visible, false, "a new body starts without an outline");

  // with motion: the scene first keeps the old scale (the solid visibly grows), then eases back to 1
  const g = zgradi(THREE, { kakovost: "nizka", gibanje: true, zacetek: {} });
  const ga = g.nadzor.find((c) => c.id === "a");
  ga.vrednost = 8; ga.ob(8);
  assert.ok(g.group.scale.x > 1.2, "solid looks bigger right after the change");
  assert.equal(g.korakBrezGumba, true, "no play button for this transition");
  let t = 0; while (g.korak(t, 1 / 30) !== false && t < 10) t += 1 / 30;
  assert.ok(t < 5, "the transition ends");
  assert.equal(g.group.scale.x, 1);
});

// AUDIT-233: Gaussova ploskev v T = (3, 0) ima ∇f = (−6e⁻⁹; 0) ≈ (−7,4·10⁻⁴; 0); izpis je kazal »(0; 0), |∇f| = 0«
// in hkrati razlagal puščico. Neničelne komponente, ki bi se zaokrožile v 0, so zdaj v znanstvenem zapisu.
test("graf-ploskev AUDIT-233: tiny nonzero gradient is not printed as (0; 0); a true stationary point keeps its text", { skip: IMA_THREE ? false : "three ni nameščen" }, async () => {
  await preveriPodrocje("matematika"); // DOM stubs for canvas
  const THREE = await import("three");
  const { zgradi } = await import("../../public/3d/modeli/matematika/graf-ploskev.js");
  const izpis = (zacetek) => {
    const r = zgradi(THREE, { kakovost: "nizka", gibanje: false, zacetek: { gradient: "1", ...zacetek } });
    const s = r.nadzor.find((c) => c.id === "gradientIzpis").vrednost();
    r.dispose();
    return s;
  };
  const s = izpis({ fn: "gauss", x0: 3, y0: 0 });
  assert.doesNotMatch(s, /\(0; 0\)/, s);
  assert.doesNotMatch(s, /\|∇f\| = 0\b/, s);
  assert.match(s, /= \(−7,4·10⁻⁴; 0\), \|∇f\| = 7,4·10⁻⁴; puščica kaže/, s);
  assert.match(izpis({ fn: "gauss", x0: 2.7, y0: 0 }), /\(−3,68·10⁻³; 0\)/, "first component already rounded to 0 from x ≈ 2,7");
  assert.equal(izpis({ fn: "gauss", x0: 0, y0: 0 }), "∇f = (∂z/∂x; ∂z/∂y) = (0; 0), |∇f| = 0 (vodoravna tangentna ravnina)");
  assert.match(izpis({ fn: "gauss", x0: 1, y0: -1 }), /= \(−0,27; 0,27\), \|∇f\| = 0,38;/, "ordinary values keep the old format");
});

// AUDIT-233 (ponovni pregled 18. 12.): Gaussova ploskev a = b = 1, L = 6, T = (5, 0) ima ∇f = (−10e⁻²⁵; 0) ≈ (−1,39·10⁻¹⁰; 0),
// izpis pa je kazal »(0; 0), |∇f| = 0 (vodoravna tangentna ravnina)« brez puščice (prag 1e-9; stGrad pa je pod 1e-12 pisal 0).
// Pri |∇f| = 1e-9 točno je besedilo govorilo o puščici, ki je ni bilo (< 1e-9 in > 1e-9). Zdaj: »vodoravna« in brez puščice
// natanko takrat, ko je izračunani gradient točno 0.
test("graf-ploskev AUDIT-233: tiny gradients are not called horizontal; text and arrow agree at every magnitude", { skip: IMA_THREE ? false : "three ni nameščen" }, async () => {
  await preveriPodrocje("matematika"); // DOM stubs for canvas
  const THREE = await import("three");
  const { zgradi } = await import("../../public/3d/modeli/matematika/graf-ploskev.js");
  const stanje = (zacetek) => {
    const r = zgradi(THREE, { kakovost: "nizka", gibanje: false, zacetek: { gradient: "1", ...zacetek } });
    const izpis = r.nadzor.find((c) => c.id === "gradientIzpis").vrednost();
    const puscic = r.group.children.find((o) => o.isInstancedMesh && o.instanceMatrix.count === 4).count;
    r.dispose();
    return { izpis, puscic };
  };
  const t5 = stanje({ fn: "gauss", a: 1, b: 1, L: 6, x0: 5, y0: 0 });
  assert.match(t5.izpis, /= \(−1,39·10⁻¹⁰; 0\), \|∇f\| = 1,39·10⁻¹⁰; puščica kaže/, t5.izpis);
  assert.equal(t5.puscic, 2, "gradient arrows on the floor and on the surface");
  const t6 = stanje({ fn: "gauss", a: 1, b: 1, L: 6, x0: 6, y0: 0 }); // −12e⁻³⁶ ≈ −2,78·10⁻¹⁵ (pod nekdanjim pragom 1e-12)
  assert.match(t6.izpis, /= \(−2,78·10⁻¹⁵; 0\)/, t6.izpis);
  const kot = stanje({ fn: "gauss", a: 1, b: 2, L: 6, x0: 6, y0: 6 }); // ≈ 9,8·10⁻⁶² (vogal pri a = 1, b = 2)
  assert.match(kot.izpis, /\|∇f\| = 9,82·10⁻⁶²; puščica kaže/, kot.izpis);
  const meja = stanje({ fn: "ravnina", a: 1e-9, b: 0, L: 3, x0: 1, y0: 1 }); // |∇f| = 1e-9 točno
  assert.match(meja.izpis, /\|∇f\| = 1·10⁻⁹; puščica kaže/, meja.izpis);
  assert.equal(meja.puscic, 2, "the text promises an arrow, so it is drawn");
  for (const z of [{ fn: "gauss", x0: 0, y0: 0 }, { fn: "sedlo", x0: 0, y0: 0 }, { fn: "ravnina", a: 0, b: 0 }, { fn: "sincos", b: 0 }]) {
    const s = stanje(z);
    assert.match(s.izpis, /= \(0; 0\), \|∇f\| = 0 \(vodoravna tangentna ravnina\)$/, JSON.stringify(z));
    assert.equal(s.puscic, 0, JSON.stringify(z));
  }
});
