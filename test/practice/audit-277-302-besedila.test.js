// Popravki besedil in rešenih zgledov nalog (AUDIT-277 do 280, 282 in 302): besedilo pove vse, kar ocenjevanje zahteva,
// izpisani račun pa da izpisani rezultat. Števila se preračunajo iz BESEDILA rešitve, ne iz kode generatorja.
import test from "node:test";
import assert from "node:assert/strict";
import { GENERATORS, generateTask } from "../../server/practice/index.js";
import { checkAnswer, fmt, roundHalfUp } from "../../server/practice/check.js";
import { spremenjenGenerator } from "../../server/practice/odtis.js";
import { decimalkeBesedila } from "../../scripts/vsebina/enote-generatorjev.mjs";

const gen = (id) => GENERATORS.find((g) => g.id === id);
const naloga = (id, level, seme, lang = "sl") => generateTask(gen(id).topics[0], level, seme, lang, gen(id).minYear ?? gen(id).maxYear ?? null, id);
const naloge = (id, level, n = 400, lang = "sl") => Array.from({ length: n }, (_, i) => naloga(id, level, i + 1, lang));
const resitev = (t) => [].concat(t.solution).join("\n");
const st = (s) => Number(s.replace("{,}", ".").replace(",", "."));
const S = String.raw`(-?[\d{},]+)`; // število v zapisu LaTeX z decimalno vejico
const blizu = (a, b, rel = 1e-9) => assert.ok(Math.abs(a - b) <= rel * Math.max(1e-12, Math.abs(b)), `${a} ≠ ${b}`);
const sodba = (t, vnos) => checkAnswer(t.answer, vnos, { text: t.text }).kind;

// ---------------------------------------------------------------- AUDIT-277
test("AUDIT-277: plinska enačba pove, da je dani tlak v gumi in jeklenki absolutni", () => {
  let gume = 0, jeklenke = 0;
  for (const id of ["gim-plinska-dop", "dod-fiz-ss-plinska-enacba"]) for (const level of [1, 2, 3]) for (const t of naloge(id, level)) {
    assert.doesNotMatch(t.text, /manometer|merilnik/, t.text); // merilnik kaže nadtlak, račun pa velja za absolutni tlak
    // tlak v barih je mogoče prebrati tudi kot nadtlak; razlika tlakov pri puščanju je v obeh primerih ista
    const tlaki = (t.data?.given || []).filter((p) => /^p(_\w+)? = .*bar\}?$/.test(p));
    if (tlaki.length && !/je ušlo/.test(t.text)) assert.match(t.text, /absolutn/i, t.text);
    if (/pnevmatik/.test(t.text)) gume += 1;
    if (/jeklenk/i.test(t.text)) jeklenke += 1;
  }
  assert.ok(gume > 30 && jeklenke > 60, `${gume} ${jeklenke}`);
  const t = naloga("gim-plinska-dop", 2, 4);
  assert.match(t.text, /Absolutni tlak v pnevmatiki/);
  assert.equal(sodba(t, "35 °C"), "correct");
});

// ---------------------------------------------------------------- AUDIT-278
test("AUDIT-278: hidrostatika in difuzija: račun, vmesni rezultat z enoto in pretvorba se ujemajo", () => {
  for (const level of [1, 2, 3]) for (const t of naloge("uni-hidrostatika", level)) {
    const r = resitev(t);
    const m = new RegExp(String.raw`F = 1000\\cdot 9\{,\}81\\cdot ${S}\\cdot ${S} = ${S}\\ \\mathrm\{N\}`).exec(r);
    assert.ok(m, r);
    blizu(9810 * st(m[1]) * st(m[2]), st(m[3]));
    const kN = new RegExp(String.raw`zato \$F = ${S}\\ \\mathrm\{kN\}`).exec(r);
    blizu(st(m[3]) / 1000, st(kN[1]));
    assert.ok(r.includes(`${fmt(t.answer.value, 2).replace(",", "{,}")}\\ \\mathrm{kN}`) || st(kN[1]) === roundHalfUp(t.answer.value, 2), r);
  }
  for (const level of [1, 2, 3]) for (const t of naloge("uni-fick", level)) {
    const r = resitev(t);
    const m = new RegExp(String.raw`J = ${S}\\cdot 10\^\{-9\}\\cdot \\dfrac\{${S}\}\{${S}\} \\approx ${S}\\cdot 10\^\{-6\}\\ \\mathrm\{mol/`).exec(r);
    assert.ok(m, r);
    const mol = (st(m[1]) * 1e-9 * st(m[2])) / st(m[3]);
    assert.ok(Math.abs(mol * 1e6 - st(m[4])) < 1e-4, r);
    const p = new RegExp(String.raw`J \\approx ${S}\\cdot 10\^\{-3\}\\ \\mathrm\{mmol/\(m\^2\\,s\)\} \\approx ${S}\\ \\mathrm\{mmol/`).exec(r);
    assert.equal(st(p[1]), st(m[4]));
    assert.equal(st(p[2]), roundHalfUp(t.answer.value, 4));
    assert.equal(roundHalfUp(st(p[1]) / 1000, 4), st(p[2]), r);
  }
});

test("AUDIT-278: pretvorbo pokažejo tudi zgledi z istim vzrokom (MJ, mm, kJ/mol, min)", () => {
  for (const t of naloge("exf-energy", 3, 200, "en").filter((x) => /megajoules/.test(x.text))) assert.match(resitev(t), /\\times 10\^6\\ \\text\{J\} \\approx [\d.]+\\ \\text\{MJ\}/);
  for (const t of naloge("exf-magnetism", 3, 200, "en").filter((x) => /in mm/.test(x.text))) assert.match(resitev(t), /\\times 10\^\{-3\}\\ \\text\{m\} \\approx [\d.]+\\ \\text\{mm\}/);
  for (const t of naloge("exk-kinetics", 3, 200, "en").filter((x) => /activation energy, in kJ/.test(x.text))) assert.match(resitev(t), /\\text\{J\/mol\} \\approx [\d.]+\\ \\text\{kJ\/mol\}/);
  for (const t of naloge("tek-delo-hitrost", 3).filter((x) => /gre peš/.test(x.text))) {
    const m = new RegExp(String.raw`\\dfrac\{(\d+) \\cdot (\d+)\}\{(\d+)\}\\ \\mathrm\{min\} (?:=|\\approx) ${S}\\ \\mathrm\{min\}`).exec(resitev(t));
    assert.equal(roundHalfUp((m[1] * m[2]) / m[3], 1), st(m[4]), resitev(t));
  }
});

// ---------------------------------------------------------------- AUDIT-279
// Navodilo je lahko tudi brez »zaokroži« (»Rezultat v gramih na eno decimalko.«) ali z enoto (»zaokroži na centimeter« pri m).
const BESEDE = { eno: 1, dve: 2, tri: 3 };
const zahteva = (t) => {
  const d = decimalkeBesedila(t.text);
  if (d !== null) return d;
  const m = /na (eno|dve|tri) decimalk/.exec(t.text);
  if (m) return BESEDE[m[1]];
  return /zaokroži na centimeter/.test(t.text) && t.answer.unit === "m" ? 2 : null;
};
const nenapisano = (t) => {
  const { type, value, decimals: d } = t.answer;
  return type === "number" && d != null && Math.abs(value - roundHalfUp(value, d)) > 1e-9 && zahteva(t) !== d;
};

test("AUDIT-279: noben generator ne zahteva zaokroževanja, ki ga besedilo ne pove", () => {
  const napake = new Set();
  let zaokrozenih = 0;
  for (const g of GENERATORS) for (const level of [1, 2, 3]) for (let s = 1; s <= 40; s++) {
    const t = naloga(g.id, level, s, g.langs ? "en" : "sl");
    if (t.answer.type === "number" && t.answer.decimals != null) zaokrozenih += 1;
    if (nenapisano(t)) napake.add(`${g.id} ${level}/${s}: ${t.text.slice(-80)} (${t.answer.value}, d = ${t.answer.decimals})`);
  }
  assert.deepEqual([...napake].slice(0, 20), []);
  assert.ok(zaokrozenih > 20000, String(zaokrozenih));
});

test("AUDIT-279: popravljeni generatorji pri semenih 1–400", () => {
  const TOCNI = ["ploscina-trikotnika", "bio-populacije", "bio-piramida", "exk-mole", "exi-fiz-electric-power", "exi-bio-ecology-calc"];
  const NAPISANO = ["tek-delo-hitrost", "tek-fiz-graf-gibanja", "exi-mat-solids", "exi-mat-gst"];
  for (const id of [...TOCNI, ...NAPISANO]) for (const level of [1, 2, 3]) for (const t of naloge(id, level, 400, gen(id).langs ? "en" : "sl")) {
    assert.ok(!nenapisano(t), `${id} ${level} ${t.seed}: ${t.text}`);
    const a = t.answer;
    if (a.type !== "number") continue;
    const enota = a.unit ? ` ${a.unit}` : "";
    const zapis = (x, d) => (a.dot ? roundHalfUp(x, d).toFixed(d) : fmt(x, d)) + enota;
    assert.equal(sodba(t, zapis(a.value, a.decimals ?? 6)), "correct", `${id} ${level} ${t.seed}`);
    // brez navodila o zaokroževanju je sprejet točen rezultat z vsemi mesti
    if (zahteva(t) === null) assert.equal(sodba(t, String(Number(a.value.toFixed(6))).replace(".", a.dot ? "." : ",") + enota), "correct", `${id} ${level} ${t.seed}: točen odgovor`);
  }
  assert.equal(sodba(naloga("ploscina-trikotnika", 2, 1), "113,275 cm²"), "correct");
  assert.equal(sodba(naloga("bio-populacije", 1, 2), "9,25"), "correct");
  assert.match(naloga("tek-delo-hitrost", 3, 1).text, /Zaokroži na dve decimalki\.$/);
  assert.match(naloga("tek-delo-hitrost", 3, 5).text, /Zaokroži na eno decimalko\.$/);
  assert.doesNotMatch(naloga("tek-delo-hitrost", 3, 2).text, /Zaokroži/); // točno 8 l
  // zgled da isti rezultat, kot ga sprejme ocenjevanje
  for (const t of naloge("bio-piramida", 2)) assert.ok(resitev(t).endsWith(`= ${String(Number(t.answer.value.toFixed(6))).replace(".", ",")}\\ \\mathrm{kJ}$`), resitev(t));
});

// ---------------------------------------------------------------- AUDIT-280
test("AUDIT-280: oblike energije povedo, da šteje oblika pred pretvorbo", () => {
  for (const level of [1, 2, 3]) for (const t of naloge("nar-oblike-energije-oblike", level)) {
    assert.match(t.text, /^Pri vsakem primeru upoštevaj obliko energije pred pretvorbo, ne oblike, ki pri njej nastane\.\n\n/);
  }
  assert.doesNotMatch(naloga("nar-toplota-in-temperatura-oblike", 1, 1).text, /pretvorb/);
});

// ---------------------------------------------------------------- AUDIT-282
test("AUDIT-282: približek za šibko kislino velja le, kadar je dovolj natančen (kot v tek-kem-ph)", () => {
  const hf = naloga("uni-ph", 2, 74); // HF, 0,001 mol/L: x/c = 55 %
  assert.equal(sodba(hf, "3,26"), "correct");
  const napacen = checkAnswer(hf.answer, "3,08", { text: hf.text });
  assert.equal(napacen.kind, "wrong");
  assert.match(napacen.mistake.message, /Približek .* ne velja/);
  let da = 0, ne = 0;
  for (const t of naloge("uni-ph", 2)) {
    const [, c] = new RegExp(String.raw`koncentracijo \$${S}\\ `).exec(t.text);
    const [, m, e] = new RegExp(String.raw`K_a = ${S}\\cdot 10\^\{(-\d+)\}`).exec(t.text);
    const Ka = st(m) * 10 ** Number(e), C = st(c);
    const x = (-Ka + Math.sqrt(Ka * Ka + 4 * Ka * C)) / 2;
    const pH = -Math.log10(x), pribl = -Math.log10(Math.sqrt(Ka * C));
    blizu(t.answer.value, pH);
    assert.equal(sodba(t, fmt(pH, 2)), "correct");
    if (roundHalfUp(pH, 2) === roundHalfUp(pribl, 2)) continue;
    const dovolj = Math.abs(pH - pribl) < 0.02;
    assert.equal(sodba(t, fmt(pribl, 2)), dovolj ? "correct" : "wrong", `${t.text} ${pribl}`);
    dovolj ? (da += 1) : (ne += 1);
    // rešitev razloži, zakaj približek ne zadošča, samo kadar res ne
    assert.equal(/ni dovolj natančno/.test(resitev(t)), !dovolj);
    if (!dovolj) assert.ok(x / C > 0.05);
  }
  assert.ok(da > 50 && ne > 150, `${da} ${ne}`);
});

// ---------------------------------------------------------------- AUDIT-302
test("AUDIT-302: dodana sol se v vodi res lahko raztopi", () => {
  let n = 0;
  for (const t of naloge("dod-kem-ss-1-topnost-raztopin", 2, 1000)) {
    if (!/raztopimo še|strese/.test(t.text)) continue;
    n += 1;
    // nasičena raztopina NaCl: 35,7 g na 100 g vode, to je 26,3 %
    assert.ok(t.answer.value <= 26, t.text);
    const [m, w, ms] = [...t.text.matchAll(new RegExp(String.raw`\$(?:w = )?${S}\\ `, "g"))].map((x) => st(x[1]));
    blizu(t.answer.value, (100 * ((w / 100) * m + ms)) / (m + ms));
  }
  assert.ok(n > 60, String(n));
});

test("AUDIT-302: Carnotov stroj: izpisani zadnji račun da sprejeti rezultat", () => {
  for (const t of naloge("tek-fiz-plin", 3, 1000)) {
    const m = new RegExp(String.raw`A = \\eta Q_1 = \\left\(1 - \\dfrac\{(\d+)\}\{(\d+)\}\\right\) \\cdot (\d+) (?:=|\\approx) ${S}\\ \\mathrm\{kJ\}`).exec(resitev(t));
    assert.ok(m, resitev(t));
    const A = roundHalfUp((1 - m[1] / m[2]) * m[3], 2);
    assert.equal(A, st(m[4]));
    assert.equal(sodba(t, `${fmt(A, 2)} kJ`), "correct");
  }
});

test("AUDIT-302: verjetnost: odštevanje izpisanih števil da isto zadnjo števko kot sprejeti odgovor", () => {
  let n = 0;
  for (const level of [1, 2, 3]) for (const t of naloge("mat-ss4-matura-bernoulli", level, 1000)) {
    const m = new RegExp(String.raw`= 1 - ${S}(?: - ${S})? (?:=|\\approx) ${S}\$$`).exec(resitev(t));
    if (!m) continue;
    n += 1;
    assert.equal(roundHalfUp(1 - st(m[1]) - (m[2] ? st(m[2]) : 0), 4), roundHalfUp(t.answer.value, 4), resitev(t));
  }
  assert.ok(n > 500, String(n));
  assert.match(resitev(naloga("mat-ss4-matura-bernoulli", 3, 105)), /1 - 0\{,\}7413504 \\approx 0\{,\}2586/);
});

test("AUDIT-302: led v vodi: ravno dovolj toplote ni premalo", () => {
  assert.match(resitev(naloga("tek-fiz-toplotne-bilance", 3, 280)), /Toplote je ravno dovolj: ves led se stali, končna temperatura je 0 °C/);
  let ravno = 0;
  for (const t of naloge("tek-fiz-toplotne-bilance", 3, 3000)) {
    const m = new RegExp(String.raw`= ${S}\$ J, za ves led bi potrebovali \$${S}\$ J\.`).exec(resitev(t));
    if (!m) continue;
    if (st(m[1]) === st(m[2])) ravno += 1;
    assert.equal(/ravno dovolj/.test(resitev(t)), st(m[1]) === st(m[2]), resitev(t));
    assert.equal(/premalo/.test(resitev(t)), st(m[1]) < st(m[2]), resitev(t));
  }
  assert.ok(ravno >= 3, String(ravno));
});

test("AUDIT-302: namig za vsoto kotov omeji pahljačo iz enega oglišča na konveksne večkotnike", () => {
  for (const t of naloge("dod-mat-os-veckotniki", 1).filter((x) => /vsota notranjih kotov/.test(x.text))) {
    assert.match(t.hint, /Pri konveksnem večkotniku lahko vse te diagonale narišeš iz enega oglišča/);
    for (const m of t.answer.mistakes || []) assert.doesNotMatch(m.why, /enega oglišča/);
  }
});

// ---------------------------------------------------------------- paketi brez povezave
test("AUDIT-263: paketi brez zapisa generatorja: naloge s spremenjenim besedilom ali natančnostjo se ne ocenijo", () => {
  for (const id of ["gim-plinska-dop", "dod-fiz-ss-plinska-enacba", "tek-delo-hitrost", "ploscina-trikotnika", "tek-fiz-graf-gibanja", "bio-populacije", "bio-piramida", "dod-kem-ss-1-topnost-raztopin", "exk-mole", "exi-fiz-electric-power", "exi-bio-ecology-calc", "exi-mat-solids", "exi-mat-gst", "uni-ph", "nar-oblike-energije-oblike"]) {
    assert.ok(gen(id), id);
    assert.ok(spremenjenGenerator(id), id);
  }
});
