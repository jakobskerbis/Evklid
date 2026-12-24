// Popravki pregleda pred PR organov 3D (2026-12-09): roženica v učnih barvah ob izbiri, fotografska tekstura
// (risanje ob prihodu, ponovni poskus, sprostitev), dispose rezne ploskve in zamenjanega preseka, prerez možganov
// (ohranjena polobla cela), prerez ledvice (piramide in papile na seznamu in na rezu, ovoj: false, sencaOd).
// Zagon: node --test test/3d/3d-organi-pregled-pr.test.js
import { test } from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const pub = new URL("../../public/3d/", import.meta.url);
const src = readFileSync(new URL("organ.js", pub), "utf8");
const organ = (ime) => JSON.parse(readFileSync(new URL(`modeli/organi-3d/${ime}.json`, pub), "utf8"));
let THREE = null;
try {
  THREE = await import("three");
} catch {
  /* three pride s 3D kompletom */
}

// telo funkcije iz organ.js (od »function ime(« do prve vrstice »}« brez zamika)
const funkcija = (ime) => {
  const m = src.match(new RegExp(`\\nfunction ${ime}\\([^]*?\\n\\}\\n`));
  assert.ok(m, `manjka function ${ime}`);
  return m[0];
};

test("roženica (ucnaRob): material ohrani senčilnik tudi v kopiji ob izbiri (pregledovalnik clone())", { skip: !THREE }, () => {
  // blok ucnaRob v ucniZa ovije material z ohraniSencilnik (kot vse druge materiale s svojim senčilnikom)
  const blok = src.match(/if \(tk\.ucnaRob\) \{[^]*?\n {6}\}\n/);
  assert.ok(blok, "blok ucnaRob");
  assert.match(blok[0], /umat\.customProgramCacheKey = [^\n]*\n[^]*ohraniSencilnik\(umat\)/);
  // obnašanje: isti blok na pravem materialu three, kopija in kopija kopije obdržita prosojno sredino
  const ohrani = new Function(`${funkcija("ohraniSencilnik")}; return ohraniSencilnik;`)();
  const fl = (x) => (Number.isInteger(x) ? `${x}.0` : String(x));
  const umat = new THREE.MeshStandardMaterial({ color: 0xffffff });
  const tk = organ("oko").tkiva["roženica"];
  new Function("tk", "umat", "fl", "ohraniSencilnik", blok[0])(tk, umat, fl, ohrani);
  for (const c of [umat.clone(), umat.clone().clone()]) {
    assert.equal(c.customProgramCacheKey(), umat.customProgramCacheKey());
    assert.ok(c.transparent && c.userData.rob, "kopija ostane prosojna");
    const sh = { fragmentShader: "#include <opaque_fragment>" };
    c.onBeforeCompile(sh);
    assert.match(sh.fragmentShader, /diffuseColor\.a \*= mix\(/, "kopija dobi Fresnelovo prosojnost (sicer neprozorna kupola čez šarenico)");
  }
});

test("fotografska tekstura: ob prihodu nova sličica, neuspel prenos se ponovi, organ jo ob dispose() sprosti", () => {
  const f = funkcija("fotoSlika");
  assert.match(f, /for \(const f of e\.ob\) f\(\);/, "onLoad pokliče risanje organov");
  assert.match(f, /if \(fotoSlike\.get\(ime\) === e\) fotoSlike\.delete\(ime\);/, "napaka odstrani vnos (ponovni poskus)");
  const z = funkcija("fotoZahtevaj");
  assert.match(z, /e\.tx\?\.dispose\(\)/);
  assert.match(src, /fotoZahtevaj\(ime, \(\) => ctx\.narisi\?\.\(\)\)/);
  assert.match(src, /for \(const f of fotoSprosti\) f\(\);/, "dispose() sprosti fotografske teksture");
});

test("fotografska tekstura: vnos po neuspehu, risanje in sprostitev (obnašanje)", { skip: !THREE }, () => {
  const klici = [];
  let napaka = null;
  let nalozi = null;
  const T = {
    SRGBColorSpace: "srgb",
    TextureLoader: class {
      load(pot, ob, _n, err) {
        const tx = { pot, dispose: () => klici.push(`dispose ${pot}`) };
        nalozi = ob;
        napaka = err;
        return tx;
      }
    },
  };
  const koda = `const fotoSlike = new Map();\n${funkcija("fotoVnos")}${funkcija("fotoSlika")}${funkcija("fotoZahtevaj")}return { fotoSlike, fotoSlika, fotoZahtevaj };`;
  const { fotoSlike, fotoSlika, fotoZahtevaj } = new Function("THREE", "BAZA", "console", koda)(T, "/b/", { warn: () => {} });
  const sprosti = fotoZahtevaj("a.webp", () => klici.push("narisi"));
  assert.equal(fotoSlike.get("a.webp").tx, null, "brez senčilnika se slika ne prenese (učne barve)");
  const tx = fotoSlika("a.webp");
  assert.equal(fotoSlika("a.webp"), tx, "ena tekstura za vsa tkiva");
  nalozi();
  assert.deepEqual(klici, ["narisi"]);
  napaka(new Error("404"));
  assert.ok(!fotoSlike.has("a.webp"), "po napaki naslednji organ poskusi znova");
  assert.notEqual(fotoSlika("a.webp"), tx);
  sprosti();
  assert.ok(klici.includes("dispose /b/a.webp"));
});

test("dispose(): materiala rezne ploskve (naravni, učni) in zamenjani učni presek", () => {
  assert.match(src, /if \(rezPlosca\) for \(const m of new Set\(\[rezPlosca\.real, rezPlosca\.ucna\]\)\) m\.dispose\(\);/);
  assert.match(src, /\(u\.presek\.dispose\(\), \(u\.presek = ucniPresekSlike\(/);
});

test("možgani v prerezu: skrita je le odstranjena polobla, ohranjena ima senčni in limbični reženj", () => {
  const j = organ("mozgani"), p = j.pogledi.prerez;
  assert.ok(p.skrijTkiva.length > 0 && p.skrijTkiva.every((t) => t.endsWith("-p")), "skrita so samo tkiva odstranjene poloble (-p)");
  for (const id of ["senceni", "limbicni"]) assert.ok(j.deli.find((d) => d.id === id).vozlisca.includes(`${id} (skorja)`), `${id} ohranjene poloble`);
  for (const d of ["senceni", "limbicni"]) assert.ok(!(p.skrijMreze || []).includes(d) && !(p.skrijDele || []).includes(d), d);
  assert.ok(!(p.skrijTkiva || []).includes("skorja"));
});

test("ledvica v prerezu: cele piramide in papile so skrite (skrijMreze), njuni ploskvi na rezu sta narisani in odzivni na tap (naRezu)", () => {
  const j = organ("ledvica");
  const p = j.pogledi.prerez;
  for (const d of ["piramide", "papile"]) {
    assert.ok(p.skrijMreze.includes(d), d);
    assert.ok(!(p.skrijDele || []).includes(d), d);
  }
  assert.ok(!["piramida", "papila"].some((t) => (p.skrijTkiva || []).includes(t)), "skrijTkiva bi dela odstranila s seznama");
  // vsako tkivo rezne polovice ima naRezu, v celem pogledu pa je skrito
  const rezna = Object.keys(j.tkiva).filter((t) => t.endsWith("-p"));
  for (const t of ["piramida-p", "papila-p"]) assert.ok(rezna.includes(t), t);
  for (const t of rezna) {
    assert.equal(j.tkiva[t].naRezu, true, t);
    assert.ok(j.pogledi.celota.skrijTkiva.includes(t), `${t} v celem pogledu`);
    assert.ok(!(p.skrijTkiva || []).includes(t), `${t} v prerezu`);
  }
  // pravilo vidnosti iz organ.js, izvedeno: v prerezu sta od piramid in papil narisani le ploskvi na rezu
  const vrstica = src.match(/m\.visible = (m\.userData\.stran !== skrijStran[^;]*);/);
  assert.ok(vrstica, "pravilo vidnosti mrež");
  const vidna = new Function("m", "skrijStran", "skrijTkiva", "skrijDele", "skrijMreze", "podatki", `return ${vrstica[1]};`);
  const s = (x) => new Set(x || []);
  const vidno = (tkivo, del) => vidna({ userData: { tkivo, del } }, "r", s(p.skrijTkiva), s(p.skrijDele), s(p.skrijMreze), j);
  assert.deepEqual([vidno("piramida", "piramide"), vidno("piramida-p", "piramide"), vidno("papila", "papile"), vidno("papila-p", "papile")], [false, true, false, true]);
  // žarek tapa: tkivo na rezu ima pravo mrežo, ne grobe kopije
  assert.match(src, /new THREE\.Mesh\(tk\.naRezu \? k\.geo : k\.groba, proxyMat\)/);
});

test("ledvica: ovojnica, skorja, maščevje sinusa in meh se ob izbiri drugega dela ne skrijejo (ovoj: false), skupine žil in sečnih poti pa nimajo sence skrite ledvice", () => {
  const deli = Object.fromEntries(organ("ledvica").deli.map((d) => [d.id, d]));
  for (const d of ["ovojnica", "skorja", "mascoba-sinusa", "meh"]) assert.equal(deli[d].ovoj, false, d);
  for (const d of ["ledvicna-arterija", "ledvicna-vena", "meh"]) assert.equal(deli[d].sencaOd, "ovojnica", d);
  assert.notEqual(deli["mascoba-sinusa"].barva, deli.meh.barva);
});

test("ledvica: izbira nadledvične žleze pusti ovojnico in skorjo vidni (ovoji.js s škatlami namesto organa)", { skip: !THREE }, async () => {
  const { mrezeOvojev } = await import("../../public/3d/ovoji.js");
  const deli = organ("ledvica").deli.filter((d) => ["ovojnica", "skorja", "nadledvicna"].includes(d.id));
  const poskus = (ovoj) => {
    const group = new THREE.Group();
    const del = (d) => {
      const r = d.id === "nadledvicna" ? 1 : 3;
      const m = new THREE.Mesh(new THREE.BoxGeometry(r, r, r), new THREE.MeshBasicMaterial({ side: THREE.DoubleSide }));
      group.add(m);
      return { id: d.id, ovoj: ovoj ?? d.ovoj, meshes: [m] };
    };
    const D = deli.map(del);
    group.updateMatrixWorld(true);
    return mrezeOvojev(THREE, D, D.find((d) => d.id === "nadledvicna"), { group }).length;
  };
  assert.equal(poskus(), 0);
  assert.equal(poskus(true), 2, "brez ovoj: false bi oba skril");
});
