// Podobna naloga za vajo (funkcija 14): tema naloge iz pole, nova naloga iz generatorja Vadnice (brez AI), odgovor v
// zapisu KaTeX, predmet »vaja« (strežnik in odjemalec enako), izris z gumboma in okence z rešitvijo.
import { test } from "node:test";
import assert from "node:assert/strict";
import { temaNaloge, podobnaNaloga, besediloOdgovora, ravenVaje, TEMA } from "../server/zvezek-vaja.js";
import { cistPredmet } from "../server/zvezek.js";
import { predmetIzZapisa, zmoreIzbor, TEMA_VAJE } from "../public/zvezek/evklid.js";
import { htmlVaje, htmlResitveVaje, htmlNaloge } from "../public/zvezek/naloga.js";
import { ourPaperIds, loadOurPaper } from "../server/izpiti/our-papers.js";
import { kljucNaloge } from "../public/zvezek/naloga.js";

const esc = (s) => String(s).replace(/[&<>"]/g, (c) => `&#${c.charCodeAt(0)};`);
const t = (k, p = {}) => `${k}${Object.keys(p).length ? JSON.stringify(p) : ""}`;
const rich = (s) => `<p>${esc(s)}</p>`;

test("vaja: tema naloge iz pole; brez pole, naloge ali teme null", () => {
  assert.equal(temaNaloge("MATURA-MAT-OR-2025-spomladanski#1-A1"), "MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti");
  for (const slab of ["", "MATURA-MAT-OR-2025-spomladanski", "NI-POLE-2025#1", "MATURA-MAT-OR-2025-spomladanski#9-Z99", "../etc#1"]) assert.equal(temaNaloge(slab), null, slab);
  // naloga brez dela z generatorjem
  assert.equal(temaNaloge("NPZ9-BIO-2020-redni#7"), null);
});

test("vaja: skoraj vsaka naloga Evklidovih pol ima podobno nalogo (manjše je bolje: največ 12 brez)", () => {
  let brez = 0, vseh = 0;
  for (const id of ourPaperIds().keys())
    for (const tk of loadOurPaper(id).tasks) {
      vseh++;
      if (!temaNaloge(`${id}#${kljucNaloge(tk)}`)) brez++;
    }
  assert.ok(vseh > 500);
  assert.ok(brez <= 12, `${brez} od ${vseh} brez teme`);
});

test("vaja: nova naloga z rešitvijo, isto seme isto besedilo, drugo seme druga naloga", () => {
  const tema = "MAT-SS-1/linearne-neenacbe";
  const a = podobnaNaloga(tema, { seme: 5 });
  assert.equal(a.tema, tema);
  assert.equal(a.ime, "Linearne neenačbe");
  assert.ok(a.besedilo.length > 20 && a.resitev.length > 5);
  assert.deepEqual(podobnaNaloga(tema, { seme: 5 }), a);
  assert.notEqual(podobnaNaloga(tema, { seme: 6 }).besedilo, a.besedilo);
  assert.equal(podobnaNaloga("MAT-SS-1/ni-teme"), null);
  // 6. razred lažje (raven 1), drugo srednje
  assert.equal(ravenVaje("MAT-OS-6/preproste-enacbe"), 1);
  assert.equal(ravenVaje("MAT-OS-9/linearne-enacbe"), 2);
  assert.equal(ravenVaje("MAT-SS-1/linearne-neenacbe"), 2);
  assert.equal(podobnaNaloga("../x"), null);
  assert.ok(TEMA.test(tema) && String(TEMA) === String(TEMA_VAJE));
  // izbirna naloga: možnosti A) … v besedilu, odgovor s črko
  for (let s = 0; s < 40; s++) {
    const v = podobnaNaloga(tema, { seme: s });
    if (!/\nA\) /.test(v.besedilo)) continue;
    assert.match(v.odgovor, /^[A-D]\) /);
    assert.ok(v.besedilo.includes(v.odgovor.slice(3)), "pravi odgovor je med možnostmi");
    return;
  }
  assert.fail("ni izbirne naloge v 40 semenih");
});

test("vaja: odgovor v zapisu KaTeX (decimalna vejica, enota, ulomek, koeficienti, izbira)", () => {
  assert.equal(besediloOdgovora({ answer: { type: "number", value: 1.9205726, decimals: 2 } }), "$1{,}92$");
  assert.equal(besediloOdgovora({ answer: { type: "number", value: 12.5, decimals: null, unit: "cm" } }), "$12{,}5$ cm");
  // kot Vadnica (fmt): vse decimalke brez predpisanih, polovica navzgor pri predpisanih
  assert.equal(besediloOdgovora({ answer: { type: "number", value: 0.000034, decimals: null, unit: "km" } }), "$0{,}000034$ km");
  assert.equal(besediloOdgovora({ answer: { type: "number", value: 144.285, decimals: 2 } }), "$144{,}29$");
  assert.equal(besediloOdgovora({ answer: { type: "number", value: 30, decimals: null, unit: "°" } }), "$30$°");
  assert.equal(besediloOdgovora({ answer: { type: "number", value: 9.81, decimals: null, unit: "m/s^2" } }), "$9{,}81$ m/s²");
  assert.equal(besediloOdgovora({ answer: { type: "number", value: 1e-9, decimals: null } }), null);
  assert.equal(besediloOdgovora({ answer: { type: "number", value: -4, decimals: null } }), "$-4$");
  assert.equal(besediloOdgovora({ answer: { type: "fraction", num: 43, den: 90 } }), "$\\dfrac{43}{90}$");
  assert.equal(besediloOdgovora({ answer: { type: "fraction", num: 3, den: 1 } }), "$3$");
  assert.equal(besediloOdgovora({ answer: { type: "coefficients", values: [1, -2.5] } }), "$1;\\ -2{,}5$");
  assert.equal(besediloOdgovora({ answer: { type: "choice", options: ["(-\\infty, 2]", "[2, \\infty)"], index: 1 } }), "B) $[2, \\infty)$");
  assert.equal(besediloOdgovora({ answer: { type: "choice", options: ["$x = 1$", "$x = 2$"], index: 0 } }), "A) $x = 1$");
  assert.equal(besediloOdgovora({ answer: { type: "line" } }), null);
  assert.equal(besediloOdgovora({ answer: { type: "number", value: NaN } }), null);
});

test("vaja: predmet na strežniku in odjemalcu enak, napačen zavrnjen, ne iz izbora", () => {
  const v = podobnaNaloga("MAT-SS-2/kompleksna-stevila", { seme: 3 });
  const p = { vrsta: "vaja", id: "pv1", x: 20, y: 20, w: 760, h: 200, vnos: v.ime, c: 1, besedilo: v.besedilo, resitev: v.resitev, odgovor: v.odgovor, tema: v.tema };
  assert.deepEqual(cistPredmet(p), p);
  assert.deepEqual(predmetIzZapisa(p), p);
  const { odgovor, ...brezOdg } = p;
  assert.deepEqual(cistPredmet(brezOdg), brezOdg);
  const m = { ...p, h: 1080, m: 50 };
  assert.deepEqual(cistPredmet(m), m);
  for (const slab of [{ tema: undefined }, { tema: "a b" }, { tema: "x".repeat(121) }, { besedilo: "" }, { resitev: undefined }, { resitev: "x".repeat(3001) }, { odgovor: "a\nb" }, { odgovor: "x".repeat(301) }, { odgovor: 5 }, { w: 50 }, { m: 10 }, { besedilo: "a\u0001b" }]) {
    assert.equal(cistPredmet({ ...p, ...slab }), null, JSON.stringify(slab));
    assert.equal(predmetIzZapisa({ ...p, ...slab }), null, JSON.stringify(slab));
  }
  assert.ok(!zmoreIzbor([{ o: "pero" }]).includes("vaja"));
});

test("vaja: izris z gumboma (brez njih v branju), okence z odgovorom in rešitvijo; naloga ima gumb razen med polo", () => {
  const p = { vnos: "Kompleksna števila", besedilo: "Reši $x^2+1=0$.", resitev: "$x = \\pm i$", odgovor: "$i$" };
  const h = htmlVaje(p, { rich, esc, t });
  assert.match(h, /zv\.similar\.title/);
  assert.match(h, /zv\.similar\.source\{&#34;tema&#34;:&#34;Kompleksna števila&#34;\}/);
  assert.match(h, /data-v-resitev/);
  assert.match(h, /data-v-se/);
  assert.ok(!h.includes(p.resitev), "rešitev ni na strani");
  assert.ok(!/data-v-/.test(htmlVaje(p, { rich, esc, t, gumbi: false })));
  const r = htmlResitveVaje(p, { rich, esc, t });
  assert.match(r, /zv\.similar\.answer[\s\S]*zv\.similar\.steps/);
  assert.ok(r.includes(esc(p.resitev)) && r.includes(esc(p.odgovor)));
  assert.ok(!htmlResitveVaje({ ...p, odgovor: undefined }, { rich, esc, t }).includes("zv.similar.answer"));
  const paper = loadOurPaper("MATURA-MAT-OR-2025-spomladanski");
  const tk = paper.tasks[0];
  assert.match(htmlNaloge(paper, tk, { rich, esc, t }), /data-n-podobna/);
  assert.ok(!htmlNaloge(paper, tk, { rich, esc, t, zaklenjeno: true }).includes("data-n-podobna"));
  assert.ok(!htmlNaloge(paper, tk, { rich, esc, t, podobna: false }).includes("data-n-podobna"));
});
