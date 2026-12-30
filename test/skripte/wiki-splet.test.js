// Spletna različica wikija za iPad (scripts/wiki-splet.mjs, j 20. 12. 2026): ena stran HTML z vsemi dokumenti iz docs/,
// zemljevidom in podatki v veljavnem JSON. Brskalnika test ne zažene (izris preveri nit s posnetki ob objavi).
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { sestavi, zberi, oznaka, povratne, lastnosti, RAZDELKI } from "../../scripts/wiki-splet.mjs";

test("wiki-splet: stran vsebuje vse dokumente, zemljevid in veljaven JSON", () => {
  const html = sestavi("2000-01-01");
  assert.match(html, /^<!DOCTYPE html>/);
  assert.match(html, /<meta name="claude:search"/);
  const json = html.match(/<script id="podatki" type="application\/json">([\s\S]*?)<\/script>/)[1];
  assert.ok(!json.includes("</"), "v podatkih ni zapiranja oznake (</script>)");
  const p = JSON.parse(json);
  const { strani } = zberi();
  assert.equal(p.strani.length, strani.length);
  for (const rel of ["wiki/Domov.md", "wiki/Navodila.md", "wiki/Zgodovina.md", "wiki/Preizkusi.md", "wiki/Procesi.md", "koordinacija.md"]) {
    assert.ok(p.strani.some((s) => s.rel === rel), rel);
  }
  assert.ok(p.platno.nodes.length > 10);
  assert.ok(p.strani.every((s) => !s.naslov.includes("{{")), "predloge imajo za naslov ime datoteke");
  const ids = p.strani.map((s) => s.id);
  assert.equal(new Set(ids).size, ids.length, "imena pogledov so enkratna");
  assert.ok(ids.every((i) => /^[a-z0-9-]+$/.test(i)), "imena pogledov samo ASCII");
});

test("wiki-splet: ime pogleda iz poti brez šumnikov", () => {
  assert.equal(oznaka("wiki/Odločitve.md"), "wiki-odlocitve");
  assert.equal(oznaka("NACRT-UX-UI.md"), "nacrt-ux-ui");
});

test("wiki-splet: povratne povezave (wiki najprej, brez samodejnih virov, brez podvojitev)", () => {
  const s = (rel, skupina, md) => ({ rel, id: oznaka(rel), skupina, md });
  const strani = povratne([
    s("wiki/Domov.md", "wiki", "[A](../a.md) in še enkrat [A](../a.md#x)"),
    s("a.md", "docs", "[Domov](wiki/Domov.md)"),
    s("b.md", "docs", "[A](a.md) [splet](https://x.test/a.md) [pokvarjena](a%zz.md) [absolutna](/a.md) [ven](../../a.md)"),
    s("wiki/Odločitve.md", "wiki", "[A](../a.md)"),
    s("c.md", "docs", "[O](wiki/Odlo%C4%8Ditve.md)"),
    s("wiki/samodejno/dokumenti.md", "samodejno", "[A](../../a.md)"),
  ]);
  const po = Object.fromEntries(strani.map((x) => [x.rel, x.nazaj]));
  assert.deepEqual(po["a.md"], ["wiki-domov", "wiki-odlocitve", "b"]);
  assert.deepEqual(po["wiki/Odločitve.md"], ["c"], "povezava s kodiranimi šumniki");
  assert.deepEqual(po["wiki/Domov.md"], ["a"]);
  assert.deepEqual(po["b.md"], []);
  const html = sestavi("2000-01-01");
  const p = JSON.parse(html.match(/<script id="podatki" type="application\/json">([\s\S]*?)<\/script>/)[1]);
  assert.ok(p.strani.find((x) => x.rel === "wiki/Domov.md").nazaj.length >= 5, "na Domov kaže več strani wikija");
});

test("wiki-splet: lastnosti na vrhu strani se preberejo in ne pridejo v besedilo", () => {
  const { meta, md } = lastnosti("---\nrazdelek: Kako delamo\naliases: [Pot, Od ideje do objave]\n---\n# Naslov\n");
  assert.equal(meta.razdelek, "Kako delamo");
  assert.deepEqual(meta.aliases, ["Pot", "Od ideje do objave"]);
  assert.equal(md, "# Naslov\n");
  assert.deepEqual(lastnosti("# Brez\n"), { meta: {}, md: "# Brez\n" });
  const p = zberi().strani.find((s) => s.rel === "wiki/Procesi.md");
  assert.equal(p.razdelek, "Kako delamo");
  assert.ok(p.md.startsWith("# Načrtovanje in izpeljava"));
});

test("wiki: vsaka ročna stran ima razdelek, pot do Domov in »Glej tudi« (enotna oblika, j 20. 12. 2026)", () => {
  const dir = path.join(import.meta.dirname, "../../docs/wiki");
  for (const ime of [...fs.readdirSync(dir), ...fs.readdirSync(path.join(dir, "spomin")).map((f) => `spomin/${f}`)].filter((f) => f.endsWith(".md"))) {
    const { meta, md } = lastnosti(fs.readFileSync(path.join(dir, ime), "utf8").replace(/\r\n/g, "\n"));
    assert.ok(RAZDELKI.includes(meta.razdelek), `${ime}: razdelek »${meta.razdelek}« ni v RAZDELKI`);
    // Obsidian zavrne YAML, če je v nenavedeni vrednosti »: « ali # (pokvarjene lastnosti, aliases ne delujejo).
    for (const [k, v] of Object.entries(meta)) if (typeof v === "string") assert.ok(!/: |#/.test(v), `${ime}: vrednost ${k} vsebuje »: « ali #`);
    if (ime === "Domov.md") continue;
    assert.match(md, /^# .+\n\n\[Domov\]\((\.\.\/)?Domov\.md\) › /, `${ime}: pod naslovom manjka pot »[Domov](Domov.md) › …«`);
    assert.match(md, /\n## Glej tudi\n/, `${ime}: manjka razdelek »Glej tudi«`);
  }
});

test("wiki-splet: odločitve imajo svojo stran s filtri, v meniju niso naštete posamezno, stanje je vidno", () => {
  const p = JSON.parse(sestavi("2000-01-01").match(/<script id="podatki" type="application\/json">([\s\S]*?)<\/script>/)[1]);
  const adr = p.strani.filter((s) => s.skupina === "odlocitve");
  assert.equal(adr.length, p.odlocitve.vse.length);
  assert.ok(adr.length >= 150);
  for (const o of p.odlocitve.vse) {
    const s = p.strani.find((x) => x.id === `wiki-odlocitve-${o.id.toLowerCase()}`);
    assert.ok(s && s.stanje === o.s, o.id);
    assert.match(s.md, /\| Stanje \| \*\*[^|]+\*\*/);
    assert.ok(!s.md.startsWith("---"), "glava YAML ni v besedilu");
  }
  for (const s of p.strani.filter((x) => x.rel.startsWith("wiki/spomin/"))) assert.equal(s.razdelek, "Projektni spomin", s.rel);
});
