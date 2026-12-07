// Lekcija ob zvezku (funkcija 18): izris lekcije (naslov, pot, razdelki, prazna lekcija) in oblika id teme.
import { test } from "node:test";
import assert from "node:assert/strict";
import { htmlLekcije, TEMA_ID, LEKCIJA_KEY, predmetLekcije } from "../public/zvezek/lekcija.js";
import brand from "../brand.json" with { type: "json" };

const esc = (s) => String(s).replace(/[&<>"]/g, (c) => `&#${c.charCodeAt(0)};`);
const t = (k) => k;
const rich = (s) => `<div class="md">${esc(s)}</div>`;

test("lekcija: naslov, pot in razdelki gredo skozi esc oz. rich; prazna lekcija ima opombo", () => {
  const v = { id: "MAT-OS-8/pitagorov-izrek", name: "Pitagorov <izrek>", pathLabel: "Matematika, 8. razred", lesson: { sections: [{ title: "Uvod", md: "$a^2+b^2=c^2$" }, { title: "<b>Vaja</b>", md: "x" }] } };
  const h = htmlLekcije(v, { rich, esc, t });
  assert.match(h, /Pitagorov &#60;izrek&#62;/);
  assert.match(h, /Matematika, 8\. razred/);
  assert.equal((h.match(/<section class="zv-lk-del">/g) || []).length, 2);
  assert.match(h, /<div class="md">\$a\^2\+b\^2=c\^2\$<\/div>/);
  assert.ok(!h.includes("<b>Vaja"), "naslov razdelka je ubežen");
  assert.ok(!h.includes("zv.lesson.none"));
  const prazna = htmlLekcije({ id: "MAT-OS-8/x" }, { rich, esc, t });
  assert.match(prazna, /zv\.lesson\.none/);
  assert.match(prazna, /MAT-OS-8\/x/, "brez imena naslov iz id");
  // tema brez lekcije: razlaga kot v Učbeniku
  const razlaga = htmlLekcije({ id: "FIZ-OS-9/x", name: "X", explanation: "Kratka razlaga." }, { rich, esc, t });
  assert.match(razlaga, /<div class="explanation"><div class="md">Kratka razlaga\.<\/div><\/div>/);
  assert.ok(!razlaga.includes("zv.lesson.none"));
});

test("lekcija: predmet za simbole v formulah kot v Učbeniku", () => {
  assert.equal(predmetLekcije({ id: "FIZ-OS-9/tlak" }), "FIZ");
  assert.equal(predmetLekcije({ id: "UNI-ULFKKT-MATINZ/x" }), null);
  assert.equal(predmetLekcije({ id: "UNI-ULFKKT-MATINZ/x", subject: "KEM" }), "KEM");
  assert.equal(predmetLekcije({}), null);
});

test("lekcija: id teme kot v Učbeniku, ključ na napravi z imenom aplikacije", () => {
  for (const ok of ["MAT-OS-8/pitagorov-izrek", "UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin", "FIZ-SS-2/enakomerno-krozenje"]) assert.ok(TEMA_ID.test(ok), ok);
  for (const slab of ["", "mat-os-8/x", "MAT-OS-8/", "MAT-OS-8/../x", "MAT-OS-8/a b", "MAT/x/y", `MAT-OS-8/${"a".repeat(121)}`]) assert.ok(!TEMA_ID.test(slab), slab);
  assert.ok(LEKCIJA_KEY.startsWith(`${brand.slug}.`));
});
