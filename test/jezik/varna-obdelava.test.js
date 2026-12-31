// Angleška različica: naslovi in poti iz zahteve ne zapustijo svoje mape oziroma strani, obdelava HTML teče v linearnem času
// (opozorila CodeQL ob PR 1729).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import vm from "node:vm";
import { brezOpomb, prevediStran } from "../../server/jedro/strani-en.js";
import { razlicice } from "../../scripts/prevodi/strani.mjs";
import { brezOznak, deliOznak } from "../../server/prevodi/html.js";
import { prevediHtml } from "../../server/prevodi/posta.js";
import { imenaSpojin } from "../../server/prevodi/imena-spojin.js";
import { PREVODI_DIR, potPrevoda, prikazBesedila, vMapi } from "../../server/vsebina/prevod-prikaza.js";
import { authoredMap } from "../../server/vsebina/gradiva.js";
import { loadGradivo } from "../../server/vsebina/gradiva-vsebina.js";
import { formulaSheet, lessonSource, loadLesson } from "../../server/vsebina/textbook.js";

const koren = path.join(import.meta.dirname, "..", "..");

test("pot prevoda ostane v svoji mapi", () => {
  const lekcije = path.join(PREVODI_DIR, "en", "lessons");
  assert.equal(potPrevoda("lessons", "MAT-OS-8/potence.md", "en"), path.join(lekcije, "MAT-OS-8", "potence.md"));
  assert.equal(potPrevoda("lessons", "MAT-OS-8/potence.md", "sl"), null);
  for (const rel of ["../gradiva/naslovi.json", "../../../../package.json", "a/../../x.md", "/etc/passwd", "..", ".", ""]) assert.equal(vMapi(lekcije, rel), null, rel);
  assert.equal(vMapi("/a/en", "../en-tuje/x.md"), null, "sosednja mapa z isto predpono");
  assert.equal(vMapi("/a/en", "b/../c.md"), "/a/en/c.md");
});

test("lekcija, gradivo, miselni vzorec in formule: oznaka s potjo iz mape ne vrne ničesar", () => {
  for (const lang of ["sl", "en"]) {
    for (const id of ["../../package", "MAT-OS-8/../../../package", "MAT-OS-8/..\\x", "/etc/passwd", "MAT-OS-8/a\0b", "../miselni/MAT-OS-8/potence"]) {
      assert.equal(loadLesson(id, lang), null, id);
      assert.equal(lessonSource(id, lang), null, id);
      assert.equal(authoredMap(id, lang), null, id);
      assert.equal(loadGradivo("poskus", id, lang), null, id);
    }
    for (const k of ["../../package", "MAT-OS/../MAT-SS", "", null]) assert.equal(formulaSheet(k, lang), null, String(k));
    assert.ok(formulaSheet("MAT-OS", lang));
  }
});

test("jezik-strani.js: ista stran, jezik samo sl ali en, druge poizvedbe in sidro ostanejo", () => {
  const koda = fs.readFileSync(path.join(koren, "public/jezik-strani.js"), "utf8");
  const zazeni = (izbran, search = "", hash = "", lang = "sl") => {
    let cilj = null;
    const location = { search, hash, pathname: "/starsi.html", replace: (u) => (cilj = u) };
    vm.runInNewContext(koda, { location, localStorage: { getItem: () => izbran }, document: { documentElement: { lang } }, URLSearchParams });
    return cilj && new URL(cilj, "https://primer.si/starsi.html").href;
  };
  assert.equal(zazeni("en"), "https://primer.si/starsi.html?l=en");
  assert.equal(zazeni("en-GB", "?utm_source=a%26b", "#cene"), "https://primer.si/starsi.html?utm_source=a%26b&l=en#cene");
  assert.equal(zazeni("sl", "", "", "en"), "https://primer.si/starsi.html?l=sl");
  assert.equal(zazeni("en", "?//tuje.si/", "#javascript:alert(1)").startsWith("https://primer.si/starsi.html?"), true);
  for (const izbran of [null, "", "de", "english", "javascript:alert(1)", "sl"]) assert.equal(zazeni(izbran), null, String(izbran));
  assert.equal(zazeni("en", "?l=sl"), null, "izbira na strani velja");
  assert.equal(zazeni("en-\"><script>"), "https://primer.si/starsi.html?l=en", "v naslov gre samo znana oznaka");
});

test("oznake in opombe: enako kot prej z regularnim izrazom, brez nove oznake iz ostankov", () => {
  const primeri = ["", "<", ">", "a<b", "a<b>c", "<<b>>", "a <i>b</i> < c", "<scr<b>ipt>x</scr</b>ipt>", "<a\nhref='x'>y</a>", ...Object.values(razlicice()).flat()];
  for (const s of primeri) {
    assert.deepEqual(deliOznak(s), s.split(/(<[^>]*>)/), s.slice(0, 60));
    assert.equal(brezOznak(s), s.replace(/<[^>]*>/g, ""), s.slice(0, 60));
    assert.ok(!/<[^>]*>/.test(brezOznak(s)));
    assert.equal(brezOpomb(s), s.replace(/<!--[\s\S]*?-->/g, ""), s.slice(0, 60));
  }
  assert.equal(brezOpomb("a<!-- x\ny -->b<!---->c"), "abc");
  assert.equal(brezOpomb("a<!-<!-- x -->- y -->b"), "ab", "opomba, ki nastane iz ostankov");
  assert.equal(brezOpomb("a<!-- x"), "a<!-- x");
});

test("mnogo začetkov brez konca ne upočasni strežnika", () => {
  const n = 200_000;
  const zacetek = performance.now();
  assert.equal(brezOpomb("<!--".repeat(n)).length, 4 * n);
  assert.equal(brezOznak("<".repeat(n)).length, n);
  assert.equal(prevediHtml("<".repeat(n)).length, n);
  assert.ok(performance.now() - zacetek < 2000, "z regularnim izrazom traja več deset sekund");
});

test("imena spojin in oznake v oklepaju se prevedejo kot prej", () => {
  assert.equal(imenaSpojin("ethaneal, propaneone in butaneamine"), "ethanal, propanone in butanamine");
  assert.equal(imenaSpojin("ethane"), "ethane");
  assert.equal(prikazBesedila("**Odgovor (število):** 5\nOdgovor: 5", "en"), "**Answer (number):** 5\nAnswer: 5");
  assert.equal(prevediStran("<p>a<!-- x -->b</p>", () => undefined), "<p>ab</p>");
});
