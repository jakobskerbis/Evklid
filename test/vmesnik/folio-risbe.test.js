import test from "node:test";
import assert from "node:assert/strict";
import { studija, motiv } from "../../public/folio/studije.js";
import { periMaterial, risaniPogled } from "../../public/folio/sencenje.js";
import { izberiFoto } from "../../public/sim/foto.js";
import { DEFS } from "../../public/sim/materiali.js";
import { readFileSync } from "node:fs";

test("Folio – štiri študije se sklenejo, podatek o predmetu ne postane vsebina SVG", () => {
  for (const [k, ime] of [["BIO-SS", "mera"], ["FIZ-OS", "vijak"], ["KEM", "kemija"], ["MAT", "sestilo"]]) {
    assert.equal(motiv(k), ime);
    const risbe = new Set();
    for (let i = 0; i < 48; i++) {
      const svg = studija(ime, i);
      assert.match(svg, /^<svg .*aria-hidden="true">.*<\/svg>$/s);
      assert.doesNotMatch(svg, /NaN|Infinity|undefined|<script|<image|href=/);
      risbe.add(svg);
    }
    assert.ok(risbe.size >= 12, ime);
    assert.equal(studija(ime, 48), studija(ime, 0));
  }
  assert.equal(studija("<img>", NaN), studija("sestilo"));
  assert.equal(studija("constructor"), studija("sestilo"));
});

test("Folio – vzorci imajo en sam vir, izbrana fotografija ostane na voljo", () => {
  const css = readFileSync(new URL("../../public/folio.css", import.meta.url), "utf8");
  const refs = new Set([...css.matchAll(/url\("#(mat-folio-[a-z]+)"\)/g)].map((m) => m[1]));
  assert.equal(refs.size, 4);
  for (const id of refs) assert.equal(DEFS.split('id="' + id + '"').length, 2);
  assert.equal(izberiFoto(null, "cist"), false);
  assert.equal(izberiFoto(null, "igriv"), true);
  for (const style of ["cist", "igriv"]) {
    assert.equal(izberiFoto("1", style), true);
    assert.equal(izberiFoto("0", style), false);
  }
});

test("Folio – 3D šrafura v enem koraku ohrani posebne prikaze in omogoča izklop", () => {
  const standard = { onBeforeCompile() {}, customProgramCacheKey() {} };
  const pot = { value: 1 };
  const trden = { ...standard, isMeshStandardMaterial: true };
  for (const izjema of [{ transparent: true }, { opacity: 0.6 }, { map: {} }, { vertexColors: true },
    { transmission: 1 }, { onBeforeCompile() {} }, { customProgramCacheKey() {} }]) {
    const m = { ...trden, ...izjema };
    const f = m.onBeforeCompile;
    periMaterial(m, standard, pot);
    assert.equal(m.onBeforeCompile, f);
  }
  const scena = { group: { traverse: (fn) => fn({ isMesh: true, material: [trden] }) } };
  const three = { Material: { prototype: standard } };
  risaniPogled(three, { ...scena, postavitev: "organ" }, pot);
  assert.equal(trden.onBeforeCompile, standard.onBeforeCompile);
  risaniPogled(three, scena, pot);
  const prvi = trden.onBeforeCompile;
  assert.notEqual(prvi, standard.onBeforeCompile);
  risaniPogled(three, scena, pot);
  assert.equal(trden.onBeforeCompile, prvi);
  const shader = { fragmentShader: "#include <common>\n#include <opaque_fragment>", uniforms: {} };
  trden.onBeforeCompile(shader);
  assert.match(shader.fragmentShader, /uniform float uFolioPero;/);
  assert.match(shader.fragmentShader, /#include <opaque_fragment>/);
  pot.value = 0;
  assert.equal(shader.uniforms.uFolioPero.value, 0);
});
