// Besedilo v pisavi (ideja 50): public/zvezek/pisava.js (natipkano besedilo → poteze peresa v pisani pisavi).
import { test } from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { besediloVPoteze, crka, MAX_BESEDILA, PISAVA_BESEDILA } from "../public/zvezek/pisava.js";
import PISAVA from "../public/zvezek/pisava-felix.js";

const okvir = (poteze) => {
  let x0 = Infinity, y0 = Infinity, x1 = -Infinity, y1 = -Infinity;
  for (const s of poteze) for (const [x, y] of s.pts) (x0 = Math.min(x0, x)), (y0 = Math.min(y0, y)), (x1 = Math.max(x1, x)), (y1 = Math.max(y1, y));
  return { x0, y0, x1, y1 };
};

test("pisava ima vse črke slovenske, angleške in nemške abecede, števke in ločila", () => {
  const znaki = "abcčdefghijklmnopqrsštuvwxyzžABCČDEFGHIJKLMNOPQRSŠTUVWXYZŽ0123456789äöüßÄÖÜćđĆĐ.,;:!?()+-=/'\"%";
  const manjka = [...znaki].filter((z) => !crka(z));
  assert.deepEqual(manjka, []);
  // madžarski in italijanski znaki (ő, ű, à, è, ì, ò, ù)
  for (const z of "őűŐŰàèìòùé") assert.ok(crka(z), z);
});

test("č, š in ž so osnovna črka s strešico nad njo; ő ima dva ostrivca", () => {
  for (const [z, o] of [["č", "c"], ["š", "s"], ["ž", "z"], ["Č", "C"]]) {
    const g = crka(z);
    const osnova = crka(o);
    assert.equal(g[0], osnova[0], `${z}: enak premik kot ${o}`);
    assert.equal(g[1].length, osnova[1].length + 1, `${z}: ena poteza več (strešica)`);
    const vrh = Math.max(...osnova[1].flatMap((p) => p.filter((_, i) => i % 2)));
    const stresica = g[1].at(-1);
    assert.ok(Math.min(...stresica.filter((_, i) => i % 2)) > vrh, `${z}: strešica je nad črko`);
  }
  assert.equal(crka("ő")[1].length, crka("o")[1].length + 2 * PISAVA["´"][1].length);
  assert.equal(crka("☃"), null);
});

test("besedilo → poteze peresa z barvo in debelino, levi zgornji kot v (0, 0)", () => {
  const { poteze, manjka } = besediloVPoteze("Čaša", { b: "rdeca", d: 1, w: 4 });
  assert.deepEqual(manjka, []);
  assert.ok(poteze.length >= 4);
  for (const s of poteze) {
    assert.equal(s.o, "pero");
    assert.equal(s.b, "rdeca");
    assert.equal(s.d, 1);
    assert.equal(s.w, 4);
    assert.ok(s.pts.length >= 2);
    for (const p of s.pts) assert.ok(p.every(Number.isFinite) && p.length === 3);
  }
  const o = okvir(poteze);
  assert.ok(Math.abs(o.x0) < 1e-9 && Math.abs(o.y0) < 1e-9);
  // velika črka z akcentom: od vrha strešice do osnovnice več kot velikost, a manj kot dve vrstici
  assert.ok(o.y1 > PISAVA_BESEDILA.velikost * 0.9 && o.y1 < PISAVA_BESEDILA.velikost * 2, String(o.y1));
  // brez w ni širine peresa
  assert.ok(!("w" in besediloVPoteze("a").poteze[0]));
});

test("vrstice se lomijo ob novi vrstici in po besedah pri širini", () => {
  const ena = okvir(besediloVPoteze("abc").poteze);
  const dve = okvir(besediloVPoteze("abc\nabc").poteze);
  assert.ok(Math.abs(dve.y1 - ena.y1 - PISAVA_BESEDILA.razmik) < 1e-6);
  const dolgo = "beseda ".repeat(20).trim();
  const ozko = okvir(besediloVPoteze(dolgo, { sirina: 200 }).poteze);
  assert.ok(ozko.x1 <= 200 + 1e-6, `širina ${ozko.x1}`);
  assert.ok(ozko.y1 > PISAVA_BESEDILA.razmik * 3);
  // beseda, daljša od širine (dolga formula, naslov brez presledkov), se razdeli med črkami: zapis ostane v širini
  const dolgaBeseda = okvir(besediloVPoteze("a " + "m".repeat(30), { sirina: 100 }).poteze);
  assert.ok(dolgaBeseda.x1 <= 100 + 1e-6 && dolgaBeseda.y1 > 3 * PISAVA_BESEDILA.razmik, JSON.stringify(dolgaBeseda));
  const W = okvir(besediloVPoteze("W".repeat(200), { sirina: 640 }).poteze);
  assert.ok(W.x1 <= 640 + 1e-6, `širina ${W.x1}`);
  // prazne vrstice na začetku se izpustijo (osnovnica je osnovnica prve vrstice z besedilom)
  assert.equal(besediloVPoteze("\n\n  \nNaslov").osnovnica, besediloVPoteze("Naslov").osnovnica);
  // razmik vrstic (na karu 40)
  const kar = okvir(besediloVPoteze("abc\nabc", { razmik: 40 }).poteze);
  assert.ok(Math.abs(kar.y1 - ena.y1 - 40) < 1e-6);
});

test("manjkajoči znaki so našteti in nadomeščeni s presledkom; meja dolžine", () => {
  const { poteze, manjka } = besediloVPoteze("a☃b😀");
  assert.deepEqual(manjka.sort(), ["☃", "😀"].sort());
  assert.ok(poteze.length >= 2);
  assert.deepEqual(besediloVPoteze("   \n ").poteze, []);
  const dolgo = besediloVPoteze("i".repeat(MAX_BESEDILA + 50), { sirina: 1e9 }).poteze;
  assert.equal(dolgo.length, besediloVPoteze("i".repeat(MAX_BESEDILA), { sirina: 1e9 }).poteze.length);
  // okence (zvezek-izbire.js) ima isto mejo kot pisava.js
  assert.match(readFileSync(new URL("../public/zvezek/zvezek-izbire.js", import.meta.url), "utf8"), new RegExp(`name="besedilo"[^>]*maxlength="${MAX_BESEDILA}"`));
});

test("pisava je v mejah: majhna datoteka, z licenco OFL", () => {
  const src = readFileSync(new URL("../public/zvezek/pisava-felix.js", import.meta.url), "utf8");
  assert.ok(src.length < 40_000, `velikost ${src.length}`);
  assert.match(src, /SIL Open Font License/);
  assert.match(readFileSync(new URL("../public/zvezek/pisava-licenca.txt", import.meta.url), "utf8"), /SIL OPEN FONT LICENSE Version 1\.1/i);
});

test("drugi pregled: velike črke z naglasom ne segajo do prejšnje vrstice; tri pike, ≤, ≥, NFD in nevidni znaki", () => {
  // naglas nad Á, É, Ö, Å … je pod razmikom vrstic (30): sestavljen kot pri Č
  const k = PISAVA_BESEDILA.velikost / 700;
  for (const z of "ÁÉÍÓÚÅÖÜČŐ") {
    const vrh = Math.max(...crka(z)[1].flatMap((p) => p.filter((_, i) => i % 2)));
    assert.ok(vrh * k < PISAVA_BESEDILA.razmik - 3, `${z}: ${(vrh * k).toFixed(1)}`);
  }
  assert.deepEqual(besediloVPoteze("Čakam… a ≤ b ≥ c „x“ ‚y‘").manjka, []);
  assert.deepEqual(besediloVPoteze("c\u030Caj").manjka, [], "razstavljen č (NFD)");
  assert.deepEqual(besediloVPoteze("❤️ a\u200db").manjka, ["❤"], "izbira oblike in spoj nista manjkajoča");
  // osnovnica prve vrstice glede na vrh (stran.js vstavi jo postavi na črto)
  const { poteze, osnovnica } = besediloVPoteze("Ana");
  const dnoL = Math.max(...poteze.at(-1).pts.map((p) => p[1]));
  assert.ok(Math.abs(dnoL - osnovnica) < 2, `${dnoL} ${osnovnica}`);
});
