// Pomožne funkcije ob nalogi (public/naloga-ux.js) in pot nazaj iz lekcije (public/uci-se.js) brez brskalnika.
import test from "node:test";
import assert from "node:assert/strict";

const noop = () => {};
globalThis.document ??= { documentElement: { lang: "sl", dataset: {}, style: { setProperty: noop }, setAttribute: noop, classList: { toggle: noop, add: noop, remove: noop, contains: () => false } }, querySelector: () => null, querySelectorAll: () => [], getElementById: () => null, addEventListener: noop, body: { classList: { contains: () => false } } };
globalThis.window ??= globalThis;
globalThis.location ??= new URL("http://localhost/");
globalThis.addEventListener ??= noop;
globalThis.matchMedia ??= () => ({ matches: false, addEventListener: noop });
globalThis.localStorage ??= { getItem: () => null, setItem: noop, removeItem: noop };

const { casovno, zasedi, oznaciIzbiro } = await import("../../public/naloga-ux.js");
const { lessonFromTopic, vrnitevLekcije, nazajNaNalogo, leaveUci } = await import("../../public/uci-se.js");

test("casovno: odgovor in napaka gresta skozi, brez odgovora pride napaka (UX-132)", async () => {
  assert.equal(await casovno(Promise.resolve(7), 50), 7);
  await assert.rejects(casovno(Promise.reject(new Error("x")), 50), /^Error: x$/);
  await assert.rejects(casovno(new Promise(() => {}), 10), (e) => e.iztek === true && e.message.length > 5);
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
