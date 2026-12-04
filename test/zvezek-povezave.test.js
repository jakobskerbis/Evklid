// Povezave (funkcija 24): predmet »povezava« na strežniku in odjemalcu, ime povezave, okence izbire cilja, zadetki
// lekcij, značka in premik z izborom.
import { test } from "node:test";
import assert from "node:assert/strict";
import { cistPredmet } from "../server/zvezek.js";
import { predmetIzZapisa, zmoreIzbor } from "../public/zvezek/evklid.js";
import { jeCilj, vrstaCilja, idCilja, imePovezave, izrisiPovezavo, htmlPovezovanja, htmlLekcijZaPovezavo } from "../public/zvezek/povezave.js";
import { vIzboru, premakniOznako } from "../public/zvezek/oznake.js";
import { besedilaStrani } from "../public/zvezek/iskanje.js";

const t = (k, v = {}) => (k === "zv.page" ? `${v.i}. stran` : k) + (v.ime ? `:${v.ime}` : "");
const esc = (s) => String(s).replace(/[&<>"]/g, (c) => `&#${c.charCodeAt(0)};`);
const icon = (n) => `<svg class="i" data-i="${n}"></svg>`;
const povezava = (cilj, vnos = "Ulomki") => ({ vrsta: "povezava", id: "p1", x: 60, y: 120, v: 20, vnos, c: 1, cilj, ob: [60, 134, 300, 200] });

test("povezava: strežnik in odjemalec sprejmeta stran in lekcijo, drugo zavrneta; ni namen lasa", () => {
  for (const cilj of ["s:12", "l:SS-MAT1/ulomki", "l:OS-MAT-7/linearna-funkcija"]) {
    const p = povezava(cilj);
    assert.deepEqual(cistPredmet(p), p, cilj);
    assert.deepEqual(predmetIzZapisa(p), p, cilj);
  }
  const { ob, ...brez } = povezava("s:3");
  assert.deepEqual(cistPredmet(brez), brez, "ob ni obvezen");
  assert.deepEqual(predmetIzZapisa(brez), brez);
  for (const cilj of [undefined, "", "s:0", "s:abc", "s:1x", "x:12", "l:ulomki", "l:SS-MAT1/Ulomki", "l:SS-MAT1/a b", "https://evil.example", "javascript:alert(1)", 12]) {
    assert.equal(cistPredmet({ ...povezava("s:1"), cilj }), null, String(cilj));
    assert.equal(predmetIzZapisa({ ...povezava("s:1"), cilj }), null, String(cilj));
  }
  for (const slab of [{ v: 2 }, { v: 500 }, { ob: [1, 2, 3] }, { vnos: "" }]) {
    assert.equal(cistPredmet({ ...povezava("s:1"), ...slab }), null, JSON.stringify(slab));
    assert.equal(predmetIzZapisa({ ...povezava("s:1"), ...slab }), null, JSON.stringify(slab));
  }
  assert.equal(zmoreIzbor([{ o: "pero" }]).includes("povezava"), false);
  assert.equal(jeCilj("s:7"), true);
  assert.equal(vrstaCilja("s:7"), "stran");
  assert.equal(vrstaCilja("l:SS-MAT1/ulomki"), "lekcija");
  assert.equal(vrstaCilja("drugo"), null);
  assert.equal(idCilja("l:SS-MAT1/ulomki"), "SS-MAT1/ulomki");
});

test("povezava: ime strani po trenutni številki in jezičku, izbrisana stran, lekcija po imenu ob nastanku", () => {
  const strani = [{ id: 5 }, { id: 9, jz: { ime: "Ulomki", b: 1 } }, { id: 11 }];
  assert.equal(imePovezave(povezava("s:11", "staro ime"), strani, { t }), "3. stran");
  assert.equal(imePovezave(povezava("s:9", "staro ime"), strani, { t }), "2. stran · Ulomki");
  assert.equal(imePovezave(povezava("s:99"), strani, { t }), "zv.link.gone");
  assert.equal(imePovezave(povezava("l:SS-MAT1/ulomki", "Seštevanje ulomkov"), strani, { t }), "Seštevanje ulomkov");
  // značka: gumb z ubežanim imenom, ikona po vrsti cilja
  const el = { style: { setProperty(k, v) { this[k] = v; } }, removeAttribute() {} };
  izrisiPovezavo(el, povezava("l:SS-MAT1/ulomki", '<b>"x"'), { t, esc, icon, strani });
  assert.match(el.innerHTML, /data-i="book-open"/);
  assert.match(el.innerHTML, /&#60;b&#62;&#34;x&#34;/);
  assert.doesNotMatch(el.innerHTML, /<b>/);
  assert.match(el.innerHTML, /data-cilj="l:SS-MAT1\/ulomki"/);
  assert.equal(el.style["--zv-oznaka"], "#1565C0");
  izrisiPovezavo(el, povezava("s:9"), { t, esc, icon, strani });
  assert.match(el.innerHTML, /data-i="file-text"/);
  assert.match(el.innerHTML, /2\. stran · Ulomki/);
});

test("povezava: okence našteje druge strani (brez tekoče in brez strani brez id), iskanje lekcij le teme z lekcijo", () => {
  const strani = [{ id: 5 }, { id: 9, jz: { ime: "Ulomki", b: 1 } }, { id: 11 }, { id: undefined }];
  const html = htmlPovezovanja(strani, 0, { esc, t, icon });
  assert.deepEqual([...html.matchAll(/data-zv-cilj="([^"]+)"/g)].map((m) => m[1]), ["s:9", "s:11"]);
  assert.match(html, /data-zv-ime="Ulomki"/);
  assert.match(html, /data-zv-ime="3\. stran"/);
  assert.match(html, /name="lq"/);
  assert.match(htmlPovezovanja([{ id: 5 }], 0, { esc, t, icon }), /zv\.link\.noPages/);
  // zadetki iskanja
  assert.match(htmlLekcijZaPovezavo(null, { esc, t, icon }), /zv\.lesson\.fail/);
  assert.match(htmlLekcijZaPovezavo([], { esc, t, icon }), /zv\.lesson\.noResults/);
  const r = [
    { id: "SS-MAT1/ulomki", name: "Ulomki <i>", pathLabel: "1. letnik", lesson: true },
    { id: "SS-MAT1/brez", name: "Brez lekcije", lesson: false },
    { id: "slab id", name: "Slab", lesson: true },
    ...Array.from({ length: 10 }, (_, k) => ({ id: `SS-MAT1/t${k}`, name: `T${k}`, lesson: true })),
  ];
  const z = htmlLekcijZaPovezavo(r, { esc, t, icon });
  const cilji = [...z.matchAll(/data-zv-cilj="([^"]+)"/g)].map((m) => m[1]);
  assert.equal(cilji.length, 8, "največ 8 zadetkov");
  assert.equal(cilji[0], "l:SS-MAT1/ulomki");
  assert.ok(!cilji.includes("l:SS-MAT1/brez") && !cilji.includes("l:slab id"));
  assert.match(z, /Ulomki &#60;i&#62;/);
});

test("povezava: gre z izborom kot oznaka, iskanje najde ime lekcije", () => {
  const p = povezava("s:9");
  assert.equal(vIzboru(p, { x0: 58, y0: 130, x1: 302, y1: 204 }), true);
  const q = premakniOznako(p, { x0: 60, y0: 134, x1: 300, y1: 200 }, { x0: 60, y0: 334, x1: 300, y1: 400 });
  assert.deepEqual([q.x, q.y, q.ob, q.cilj], [60, 320, [60, 334, 300, 400], "s:9"]);
  assert.deepEqual(besedilaStrani({ predmeti: [povezava("l:SS-MAT1/ulomki", "Seštevanje ulomkov")] }), [{ vir: "povezava", besedilo: "Seštevanje ulomkov" }]);
  assert.deepEqual(besedilaStrani({ predmeti: [povezava("s:9", "2. stran")] }), [], "ime strani se spreminja: ne išče se");
});
