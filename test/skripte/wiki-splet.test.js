// Spletna različica wikija za iPad (scripts/wiki-splet.mjs, j 20. 12. 2026): ena stran HTML z vsemi dokumenti iz docs/,
// zemljevidom in podatki v veljavnem JSON. Brskalnika test ne zažene (izris preveri nit s posnetki ob objavi).
import { test } from "node:test";
import assert from "node:assert/strict";
import { sestavi, zberi, oznaka } from "../../scripts/wiki-splet.mjs";

test("wiki-splet: stran vsebuje vse dokumente, zemljevid in veljaven JSON", () => {
  const html = sestavi("2000-01-01");
  assert.match(html, /^<!DOCTYPE html>/);
  assert.match(html, /<meta name="claude:search"/);
  const json = html.match(/<script id="podatki" type="application\/json">([\s\S]*?)<\/script>/)[1];
  assert.ok(!json.includes("</"), "v podatkih ni zapiranja oznake (</script>)");
  const p = JSON.parse(json);
  const { strani } = zberi();
  assert.equal(p.strani.length, strani.length);
  for (const rel of ["wiki/Domov.md", "wiki/Preizkusi.md", "wiki/Procesi.md", "koordinacija.md"]) {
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
