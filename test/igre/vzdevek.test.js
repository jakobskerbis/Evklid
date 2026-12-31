// Vzdevki lig: v bazi in pri preverjanju slovenski, angleški učenec jih vidi v angleščini (public/vzdevek.js).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { PRIDEVNIKI, ZIVALI, vzdevekZaPrikaz } from "../../public/vzdevek.js";
import { isValidNickname, randomNickname } from "../../server/igre/leagues.js";

test("vzdevek je v angleščini preveden, v drugih jezikih ostane slovenski", () => {
  assert.equal(vzdevekZaPrikaz("Zvedavi Orel 95", "en"), "Curious Eagle 95");
  for (const j of ["sl", "de", "hr", "it", "hu"]) assert.equal(vzdevekZaPrikaz("Zvedavi Orel 95", j), "Zvedavi Orel 95", j);
  for (const v of ["", "Miha", "Zvedavi Miha 95", "Zvedavi Orel 95 x"]) assert.equal(vzdevekZaPrikaz(v, "en"), v);
});

test("vsak par besed da svoj angleški vzdevek, v bazo gre slovenski", () => {
  for (const seznam of [PRIDEVNIKI, ZIVALI]) {
    assert.equal(new Set(seznam.map(([sl]) => sl)).size, seznam.length);
    assert.equal(new Set(seznam.map(([, en]) => en)).size, seznam.length);
  }
  assert.ok(isValidNickname(randomNickname()));
  assert.ok(isValidNickname("Zvedavi Orel 95"));
  assert.ok(!isValidNickname("Curious Eagle 95"));
});

test("zasloni z vzdevki uporabljajo prevod", () => {
  for (const f of ["leagues.js", "kviz.js", "ucitelj.js", "games/daily-view.js"]) {
    const koda = fs.readFileSync(new URL(`../../public/${f}`, import.meta.url), "utf8");
    assert.match(koda, /vzdevekZaPrikaz/, f);
    assert.doesNotMatch(koda, /esc\(\w+\.nick(?:name)?\)/, f);
  }
});
