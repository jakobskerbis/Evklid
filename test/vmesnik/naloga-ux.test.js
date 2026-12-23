// Pomožne funkcije ob nalogi (public/naloga-ux.js) in pot nazaj iz lekcije (public/uci-se.js) brez brskalnika.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { fetchThroughRestart } from "../../public/restart-retry.js";

const noop = () => {};
globalThis.document ??= { documentElement: { lang: "sl", dataset: {}, style: { setProperty: noop }, setAttribute: noop, classList: { toggle: noop, add: noop, remove: noop, contains: () => false } }, querySelector: () => null, querySelectorAll: () => [], getElementById: () => null, addEventListener: noop, body: { classList: { contains: () => false } } };
globalThis.window ??= globalThis;
globalThis.location ??= new URL("http://localhost/");
globalThis.addEventListener ??= noop;
globalThis.matchMedia ??= () => ({ matches: false, addEventListener: noop });
globalThis.localStorage ??= { getItem: () => null, setItem: noop, removeItem: noop };

const { vRoku } = await import("../../public/kliki.js");
const { zasedi, oznaciIzbiro } = await import("../../public/naloga-ux.js");
const { lessonFromTopic, vrnitevLekcije, nazajNaNalogo, leaveUci } = await import("../../public/uci-se.js");

test("rok: prekinjena zahteva, ne pa čakanje med objavo; odgovor ne gre na strežnik dvakrat (UX-132)", async () => {
  const busy = (r) => r.status === 502;
  let klici = 0;
  const visi = (u, { signal }) => (klici++, new Promise((_, ne) => signal.addEventListener("abort", () => ne(new Error("abort")))));
  assert.equal(await fetchThroughRestart("/x", {}, { busy, fetchFn: visi, rok: 10 }), undefined); // prepozno: ne na vaje brez povezave
  assert.equal(await fetchThroughRestart("/x", {}, { busy, fetchFn: async () => { throw new TypeError("failed"); }, rok: 10 }), null); // ni povezave
  assert.equal(klici, 1);
  // Objava: ponovni poskusi trajajo dlje od roka, odgovor vseeno pride v istem klicu.
  const odgovori = [502, 502, 502, 200];
  const res = await fetchThroughRestart("/x", {}, { busy, fetchFn: async () => ({ status: odgovori.shift() }), rok: 10, delays: [8, 8, 8] });
  assert.equal(res.status, 200);
  const vad = fs.readFileSync("public/vadnica.js", "utf8");
  for (const pot of ["practice/next", "/hint", "/answer", "/competition", "/exams"]) assert.match(vad, new RegExp(`${pot}[^\\n]*rok: CAKAJ_MS`), pot);
});

test("vRoku: skupen ali vnaprej prenesen GET, ki obvisi, dobi rok klicatelja (UX-132)", async () => {
  await assert.rejects(vRoku(new Promise(() => {}), 10, () => new Error("prepozno")), /prepozno/);
  assert.equal(await vRoku(Promise.resolve(7), 10, () => new Error("prepozno")), 7);
  assert.equal(await vRoku(Promise.resolve(8), 0), 8);
  // Med objavo nove različice rok ne teče: počasen odgovor še pride.
  let posodablja = true;
  setTimeout(() => (posodablja = false), 60);
  assert.equal(await vRoku(new Promise((ok) => setTimeout(() => ok(9), 40)), 10, () => new Error("prepozno"), () => posodablja), 9);
  await assert.rejects(vRoku(new Promise(() => {}), 10, () => new Error("prepozno"), () => posodablja), /prepozno/);
});

test("zasedi: gumb je takoj onemogočen, po sprostitvi enak kot prej (UX-133)", () => {
  const attr = {};
  const b = { disabled: false, innerHTML: "Naslednja naloga", setAttribute: (k, v) => (attr[k] = v), removeAttribute: (k) => delete attr[k] };
  const sprosti = zasedi(b);
  assert.equal(b.disabled, true);
  assert.equal(attr["aria-busy"], "true");
  sprosti();
  assert.deepEqual([b.disabled, b.innerHTML, attr["aria-busy"]], [false, "Naslednja naloga", undefined]);
  zasedi(null)(); // brez gumba ni napake
});

test("oznaciIzbiro: napačna izbira in ob rešitvi pravilna možnost (UX-157)", () => {
  const gumb = (i) => ({ dataset: { i: String(i) }, k: new Set(), a: {}, classList: null, setAttribute(k, v) { this.a[k] = v; } });
  const g = [0, 1, 2].map(gumb);
  g.forEach((b) => (b.classList = { toggle: (k, on) => (on ? b.k.add(k) : b.k.delete(k)) }));
  const card = { querySelectorAll: () => g };
  const stanje = () => g.map((b) => [...b.k].join());
  oznaciIzbiro(card, "0", { correct: false });
  assert.deepEqual(stanje(), ["bad", "", ""]);
  assert.deepEqual(g.map((b) => b.a["aria-pressed"]), ["true", "false", "false"]);
  oznaciIzbiro(card, "1", { correct: false, correctIndex: 2 });
  assert.deepEqual(stanje(), ["", "bad", "right"]);
  oznaciIzbiro(card, "2", { correct: true });
  assert.deepEqual(stanje(), ["", "", "right"]);
  // Že preverjena naloga (izgubljen odgovor): izid velja za prejšnjo izbiro, napačna nova ne sme biti zelena.
  oznaciIzbiro(card, "0", { correct: true, correctIndex: 2 });
  assert.deepEqual(stanje(), ["bad", "", "right"]);
  // Nov odgovor je na poti: stare oznake gredo. Že preverjena naloga testa rešitve ne pove: brez sodbe.
  oznaciIzbiro(card, "1");
  assert.deepEqual(stanje(), ["", "izbrana", ""]);
  oznaciIzbiro(card, "0", { closed: true, correct: true });
  assert.deepEqual(stanje(), ["izbrana", "", ""]);
});

test("lekcija iz naloge: vrnitev velja enkrat in le iz iste lekcije; odhod iz »Uči se« jo pozabi (UX-128)", () => {
  let n = 0;
  const v = { id: "MAT-SS-4/zaporedja", ime: "Zaporedja", nazaj: () => n++ };
  lessonFromTopic(v);
  assert.equal(vrnitevLekcije(v.id), "Zaporedja");
  assert.equal(nazajNaNalogo("MAT-SS-4/odvod"), false);
  assert.equal(nazajNaNalogo(v.id), true);
  assert.equal(nazajNaNalogo(v.id), false);
  assert.equal(n, 1);
  lessonFromTopic(v);
  leaveUci();
  assert.equal(vrnitevLekcije(v.id), null);
});
