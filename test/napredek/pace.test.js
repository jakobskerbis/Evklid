import { test } from "node:test";
import assert from "node:assert/strict";
import { beriDolzina, nextChunk, chunkDelay, createPacer, hitrostIzpisa, PACES } from "../../public/pace.js";

function reveal(text) {
  const out = [];
  let pos = 0;
  for (;;) {
    const c = nextChunk(text, pos, true);
    if (!c) break;
    out.push({ s: text.slice(pos, c.end), pause: c.pause });
    pos = c.end;
  }
  return out;
}

test("besedilo se razdeli na besede, formula ostane cela", () => {
  const parts = reveal("Velja $a^2 + b^2 = c^2$. Kaj je c?");
  assert.deepEqual(parts.map((p) => p.s), ["Velja", " $a^2 + b^2 = c^2$.", " Kaj", " je", " c?"]);
  assert.equal(parts[1].pause, "sentence");
  assert.equal(parts[4].pause, "sentence");
});

test("nedokončana formula ali beseda med pretakanjem počaka", () => {
  assert.equal(nextChunk("Velja $a^2 +", 5, false), null);
  assert.equal(nextChunk("Velja", 0, false), null);
  assert.deepEqual(nextChunk("Velja ", 0, false), { end: 5, pause: "none" });
});

test("prazna vrstica pomeni premor odstavka", () => {
  const parts = reveal("Prvo.\n\nDrugo");
  assert.equal(parts[1].pause, "para");
});

test("počasnejši tempo pomeni daljši zamik", () => {
  assert.ok(chunkDelay(PACES.pocasi, 6, "sentence") > chunkDelay(PACES.hitro, 6, "sentence"));
  assert.equal(chunkDelay(PACES.takoj, 6, "sentence"), 0);
});

test("pacer izpiše vse, skip pokaže takoj", async () => {
  const timers = [];
  let painted = "";
  const p = createPacer(PACES.pocasi, (t) => (painted = t), { setTimer: (f) => timers.push(f), clearTimer: () => {} });
  p.push("Ena dva ");
  assert.equal(painted, "Ena");
  timers.shift()();
  assert.equal(painted, "Ena dva");
  p.push("tri.");
  p.finish("Ena dva tri.");
  p.skip();
  assert.equal(painted, "Ena dva tri.");
  await p.done;
});

test("AUDIT-122: sprememba v že izpisanem delu se pokaže takoj, ne znova od začetka (pregled #1268)", async () => {
  const timers = [];
  const paints = [];
  const p = createPacer(PACES.pocasi, (t) => paints.push(t), { setTimer: (f) => timers.push(f), clearTimer: () => {} });
  p.push("Torej je x = 5. Kaj zdaj? ");
  while (timers.length) timers.shift()();
  const before = paints.length;
  p.finish("~~Torej je x = 5.~~\n\n> **Popravek:** x = 4.\n\nKaj zdaj?");
  assert.equal(paints.at(-1), "~~Torej je x = 5.~~\n\n> **Popravek:** x = 4.\n\nKaj zdaj?");
  assert.ok(!paints.slice(before).some((t) => t === "" || t === "~~Torej"), "ni ponovnega izpisa od začetka");
  while (timers.length) timers.shift()();
  await p.done;
});

test("UX-122: zapis formule ne ustavi izpisa; formula čaka največ sekundo", () => {
  assert.equal(beriDolzina("beseda ", 20), 7);
  assert.equal(beriDolzina("**beseda** ", 20), 7); // oznake krepkega se ne vidijo
  assert.ok(beriDolzina("$\\frac{3}{2}$ ", 20) <= 4, "ulomek 3/2 je kratek, čeprav je zapis dolg");
  const dolga = "$$\\lim_{n \\to \\infty} \\frac{3n^2+2n+1}{2n^2+5n+7} = \\frac{3+0+0}{2+0+0} = \\frac{3}{2}$$";
  for (const pace of Object.values(PACES).filter((x) => x.cps)) {
    assert.ok(chunkDelay(pace, beriDolzina(dolga, pace.cps), "") <= 1100, `${pace.cps} znakov/s`);
  }
});

test("UX-122: brez lastne izbire je srednja šola in faks »Srednje«, osnovna šola in neznana stopnja »Počasi« (j 23. 12. 2026)", () => {
  const p = (educational_track) => ({ settings: { educational_track } });
  assert.equal(hitrostIzpisa(null, p("OSNOVNA_SOLA")), "pocasi");
  assert.equal(hitrostIzpisa(null, p("SREDNJA_SOLA")), "srednje");
  assert.equal(hitrostIzpisa(null, p("UNIVERZA")), "srednje");
  assert.equal(hitrostIzpisa(null, null), "pocasi");
  for (const k of Object.keys(PACES)) for (const t of ["OSNOVNA_SOLA", "SREDNJA_SOLA"]) assert.equal(hitrostIzpisa(k, p(t)), k, "lastna izbira ostane");
  assert.equal(hitrostIzpisa("toString", p("SREDNJA_SOLA")), "srednje", "neznan zapis na napravi");
});
