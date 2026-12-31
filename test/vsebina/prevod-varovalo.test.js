// Angleška lekcija se pokaže le, če sodi enako kot slovenska: enaka vrednost, dovoljeno odstopanje, razpon, enota in
// tipične napačne vrednosti (enakaVprasanja v server/vsebina/prevod-prikaza.js). Zastarel prevod nadomesti slovenski izvirnik.
import { test, after } from "node:test";
import assert from "node:assert/strict";
import crypto from "node:crypto";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";

const tmp = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-varovalo-"));
after(() => fs.rmSync(tmp, { recursive: true, force: true }));
process.env.EVKLID_LESSONS = path.join(tmp, "lessons");
process.env.EVKLID_PREVODI = path.join(tmp, "prevodi");
const { loadLesson } = await import("../../server/vsebina/textbook.js");
const { istaEnota } = await import("../../server/vsebina/prevod-prikaza.js");
const { primerjajPrevod } = await import("../../server/vsebina/prevod-preverjanje.js");

const TEMA = "FIZ-OS-9/upor-in-ohmov-zakon";
const lekcija = (vprasanje, odgovor, napacna = "~ 25 | desetkrat preveč") => `# Lekcija\n\n## Razlaga\n\nBesedilo.\n\n## Preveri se\n\n? ${vprasanje}\n= ${odgovor}\n${napacna}\n> Pojasnilo.\n`;
let ura = Date.now() / 1000 - 1000;
const zapisi = (koren, md) => {
  const f = path.join(tmp, koren, `${TEMA}.md`);
  fs.mkdirSync(path.dirname(f), { recursive: true });
  fs.writeFileSync(f, md);
  fs.utimesSync(f, ++ura, ura); // vsak zapis ima svoj čas, tudi v isti milisekundi
};
const slo = (...a) => zapisi("lessons", lekcija("Kolikšna je hitrost?", ...a));
const eng = (...a) => zapisi("prevodi/en/lessons", lekcija("What is the speed?", ...a));
const jezik = () => loadLesson(TEMA, "en")?.lang ?? "sl";

test("prevod z isto vrednostjo, odstopanjem in enoto se pokaže", () => {
  slo("2,5 m/s | 0,1");
  eng("2.5 m/s | 0.1");
  assert.equal(loadLesson(TEMA, "en").checks[0].type, "stevilo");
  assert.equal(jezik(), "en");
});

test("sprememba samo slovenskega izvirnika prevod takoj umakne in po popravku vrne", () => {
  slo("2,5 m/s | 0,1");
  eng("2.5 m/s | 0.1");
  assert.equal(jezik(), "en");
  slo("2,5 m/s | 0,01");
  assert.equal(jezik(), "sl", "drugačno dovoljeno odstopanje");
  slo("2,5 m/s | 0,1");
  assert.equal(jezik(), "en");
  slo("2,5 km/h | 0,1");
  assert.equal(jezik(), "sl", "druga enota");
});

test("drugačen razpon ali druga tipična napačna vrednost: slovenska lekcija", () => {
  slo("2,5 m/s | 2,4 do 2,6");
  eng("2.5 m/s | 2.4 do 2.6");
  assert.equal(jezik(), "en");
  eng("2.5 m/s | 2.4 do 2.7");
  assert.equal(jezik(), "sl");
  slo("2,5 m/s | 0,1");
  eng("2.5 m/s | 0.1", "~ 250 | desetkrat preveč");
  assert.equal(jezik(), "sl");
});

test("prevedeno ime iste enote ni razlika, druga enota je", () => {
  for (const [a, b] of [["dni", "days"], ["a.e.", "au"], ["a. e.", "AU"], ["m/s", "m/s"], [undefined, ""]]) assert.ok(istaEnota(a, b), `${a} = ${b}`);
  for (const [a, b] of [["g", "kg"], ["mW", "MW"], ["dni", "weeks"], ["m", ""], ["m s", "ms"]]) assert.ok(!istaEnota(a, b), `${a} ≠ ${b}`);
});

// Prevod s svežo glavo, kot ga zapiše scripts/prevodi/lekcije.mjs.
const svez = (izvirnik, prevod) => `---\nizvirnik: ${crypto.createHash("sha256").update(izvirnik).digest("hex").slice(0, 12)}\n---\n${prevod}`;
test("preverjanje prevodov javi vse, zaradi česar se prevod ne bi pokazal", () => {
  const izvirnik = lekcija("Koliko?", "2,5 g | 0,1", "~ 25,0 | desetkrat preveč");
  const napake = (...a) => primerjajPrevod(izvirnik, svez(izvirnik, lekcija("How much?", ...a))).napake.join("\n");
  assert.equal(napake("2.5 g | 0.1", "~ 25.0 | ten times too much"), "");
  assert.match(napake("2.5 kg | 0.1", "~ 25.0 | ten times too much"), /enota g ≠ kg/);
  assert.match(napake("2.5 g | 0.1", "~ 25 | ten times too much"), /napačne vrednosti/, "napačna vrednost z drugo natančnostjo");
});
