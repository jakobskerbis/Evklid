// scripts/ci-stanje.mjs: povzetek check-runov loči pravo napako od preklica in najde nestabilne teste.
import test from "node:test";
import assert from "node:assert/strict";
import { povzemi } from "../../scripts/ci-stanje.mjs";

let id = 0;
const tek = (name, conclusion, extra = {}) => ({
  id: ++id, name, status: conclusion ? "completed" : "in_progress", conclusion, started_at: "2026-12-20T10:00:00Z",
  output: { annotations_count: 0 }, html_url: `https://example.test/${name}`, ...extra,
});

test("vse uspešno je zeleno", () => {
  const p = povzemi([tek("testi", "success"), tek("testi (1/8)", "success"), tek("hrosci", "success"), tek("analiza", "skipped")]);
  assert.equal(p.stanje, "zeleno");
  assert.equal(p.padli.length, 0);
});

test("povzetni posel, padel zaradi preklicanih delov, je preklic in ne napaka", () => {
  const p = povzemi([tek("testi", "failure"), tek("testi (1/8)", "cancelled"), tek("testi (2/8)", "success"), tek("hrosci", "success")]);
  assert.equal(p.stanje, "preklicano");
  assert.deepEqual(p.zaradiPreklica.map((t) => t.name), ["testi"]);
  assert.equal(p.padli.length, 0);
});

test("pravi padec dela je padlo, tudi ob preklicanih drugih delih", () => {
  const p = povzemi([tek("testi", "failure"), tek("testi (1/8)", "failure"), tek("testi (2/8)", "cancelled")]);
  assert.equal(p.stanje, "padlo");
  assert.deepEqual(p.padli.map((t) => t.name).sort(), ["testi", "testi (1/8)"]);
});

test("tek, ki še teče, ima prednost pred preklicem", () => {
  const p = povzemi([tek("testi (1/8)", null), tek("hrosci", "cancelled")]);
  assert.equal(p.stanje, "teče");
});

test("ponovni zagon: šteje najnovejši tek istega imena", () => {
  const p = povzemi([tek("lekcije", "failure"), tek("lekcije", "success")]);
  assert.equal(p.stanje, "zeleno");
  assert.equal(p.skupaj, 1);
});

test("posla z istim imenom v različnih potekih sta dva preizkusa: padec enega se ne skrije za drugim", () => {
  const p = povzemi([tek("lekcije", "failure", { potek: "lean-lekcije" }), tek("lekcije", "success", { potek: "Testi" })]);
  assert.equal(p.stanje, "padlo");
  assert.equal(p.skupaj, 2);
  assert.deepEqual(p.padli.map((t) => t.potek), ["lean-lekcije"]);
  const q = povzemi([tek("lekcije", "failure", { potek: "Testi" }), tek("lekcije", "success", { potek: "Testi" })]);
  assert.equal(q.stanje, "zeleno");
});

test("ponovitev, ki še čaka brez started_at, prekrije star padec", () => {
  const p = povzemi([tek("lekcije", "failure"), tek("lekcije", null, { status: "queued", started_at: null })]);
  assert.equal(p.stanje, "teče");
});

test("povzetni posel padel, deli pa uspešni: padlo", () => {
  const p = povzemi([tek("preveri", "failure"), tek("preveri (telefon)", "success")]);
  assert.equal(p.stanje, "padlo");
});

test("timed_out dela je padec; neutral in skipped sta zelena", () => {
  assert.equal(povzemi([tek("testi (5/8)", "timed_out")]).stanje, "padlo");
  assert.equal(povzemi([tek("CodeQL", "neutral"), tek("lekcije", "skipped")]).stanje, "zeleno");
});

test("preklican del pod padlim povzetkom preveri je preklic; brez tekov je svoje stanje", () => {
  assert.equal(povzemi([tek("preveri", "failure"), tek("preveri (telefon)", "cancelled")]).stanje, "preklicano");
  assert.equal(povzemi([]).stanje, "brez");
});

test("uspel del testov z opombo je nestabilen", () => {
  const p = povzemi([tek("testi (3/8)", "success", { output: { annotations_count: 1 } }), tek("preveri (telefon)", "success", { output: { annotations_count: 2 } })]);
  assert.equal(p.stanje, "zeleno");
  assert.deepEqual(p.nestabilni.map((t) => t.name), ["testi (3/8)"]);
});

const potek = (name, conclusion, extra = {}) => ({
  id: ++id, name, path: `.github/workflows/${name}.yml`, status: conclusion ? "completed" : "in_progress", conclusion, html_url: "https://example.test/potek", ...extra,
});

test("potek, ki še teče, ni zelen, čeprav so vsi vidni posli uspeli (posel z needs še nima check-runa)", () => {
  const posli = [tek("predhodno", "success", { potek: "Testi" }), tek("testi (1/8)", "success", { potek: "Testi" })];
  assert.equal(povzemi(posli, [potek("Testi", null)]).stanje, "teče");
  assert.equal(povzemi(posli, [potek("Testi", "success")]).stanje, "zeleno");
});

test("potek, ki je padel ob zagonu brez poslov, je padlo; novejši tek istega poteka prekrije starega", () => {
  const posli = [tek("hrosci", "success", { potek: "Testi" })];
  const p = povzemi(posli, [potek("Testi", "success"), potek("lean", "startup_failure")]);
  assert.equal(p.stanje, "padlo");
  assert.deepEqual(p.padli.map((t) => t.potek), ["lean"]);
  assert.equal(povzemi(posli, [potek("lean", "startup_failure"), potek("lean", "success")]).stanje, "zeleno");
});

test("padec posla se ne podvoji s padcem njegovega poteka; preklican del ostane preklic", () => {
  assert.equal(povzemi([tek("lekcije", "failure", { potek: "lean-lekcije" })], [potek("lean-lekcije", "failure")]).padli.length, 1);
  const t = { potek: "Testi" };
  assert.equal(povzemi([tek("testi", "failure", t), tek("testi (1/8)", "cancelled", t)], [potek("Testi", "failure")]).stanje, "preklicano");
  assert.equal(povzemi([tek("hrosci", "success", t)], [potek("Testi", "success"), potek("lean", "cancelled")]).stanje, "preklicano");
});
