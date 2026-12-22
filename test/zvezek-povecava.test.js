// Okno za povečavo (funkcija 17): okvir na strani (3 kvadratki visok, širok po razmerju okna), naprej za pol širine
// (zadnji korak do desnega roba), na koncu vrstice nova vrstica, pod zadnjo na naslednjo stran ali null (polna).
import { test } from "node:test";
import assert from "node:assert/strict";
import { okvirZa, naprej, nazaj, novaVrsta, zadnjaVrsta, VISINA, ROB } from "../public/zvezek/povecava.js";
import { STRAN_W, STRAN_H } from "../public/zvezek/poteza.js";

test("povečava: okvir po razmerju okna, poravnan na kvadratke, v mejah strani", () => {
  // telefon: okno 330 × 180 → 3 točke zaslona na točko strani, okvir 110 × 60
  const b = okvirZa(0, 47, 133, 330, 180);
  assert.deepEqual(b, { i: 0, x: 40, y: 140, w: 110, h: VISINA, f: 3 });
  // široko okno: največ ena vrstica med robovoma
  const s = okvirZa(1, 300, 2000, 4000, 180);
  assert.equal(s.w, STRAN_W - 2 * ROB);
  assert.equal(s.x, ROB);
  assert.equal(s.y, zadnjaVrsta());
  assert.equal(zadnjaVrsta() % 20, 0, "na kvadratkih");
  assert.ok(zadnjaVrsta() + VISINA <= STRAN_H);
});

test("povečava: naprej za pol širine do desnega roba, nato nova vrstica, nazaj do roba", () => {
  let b = okvirZa(0, 20, 40, 330, 180);
  b = naprej(b);
  assert.equal(b.x, 75);
  const xs = [b.x];
  while (b.y === 40) xs.push((b = naprej(b)).x);
  const zadnji = xs[xs.length - 2];
  assert.equal(zadnji, STRAN_W - ROB - b.w, "zadnji okvir vrstice sega do desnega roba");
  assert.deepEqual([b.x, b.y], [ROB, 100], "nova vrstica pod prejšnjo");
  assert.ok(xs.length < 20);
  assert.deepEqual(nazaj(b), b, "na levem robu ostane");
  assert.equal(nazaj(naprej(b)).x, ROB);
});

test("povečava: zadnja vrstica, nato naslednja stran ali null (stran je polna), brez prekrivanja vrstic", () => {
  let b = okvirZa(0, 20, 0, 330, 180);
  const ys = [b.y];
  for (let n = 0; n < 40; n++) {
    const z = novaVrsta(b, 2);
    if (z.i !== 0) {
      assert.deepEqual([z.i, z.x, z.y], [1, ROB, 20], "na vrh naslednje strani");
      break;
    }
    ys.push((b = z).y);
  }
  for (let k = 1; k < ys.length; k++) assert.equal(ys[k] - ys[k - 1], VISINA, "vrstice se ne prekrivajo");
  const zad = ys[ys.length - 1];
  assert.ok(zad <= zadnjaVrsta() && zad > zadnjaVrsta() - VISINA, String(zad));
  assert.equal(novaVrsta(b, 1), null, "zadnja stran: polna");
  assert.equal(naprej({ ...b, x: STRAN_W - ROB - b.w }, b.w / 2, 1), null);
});

test("povečava na strani druge velikosti (funkcija 30): meje ležeče in A5 strani, na ožjo naslednjo stran ožji okvir", () => {
  const mere = (i) => [[1120, 800], [560, 800]][i];
  // ležeča stran: okvir do desnega roba pri 1120, najnižja vrsta nad 800
  const b = okvirZa(0, 2000, 2000, 4000, 180, mere);
  assert.equal(b.x + b.w, 1120 - ROB);
  assert.equal(b.y, zadnjaVrsta(VISINA, 800));
  assert.ok(b.y + VISINA <= 800);
  // na koncu zadnje vrste: naslednja stran (A5) z okvirjem, ki gre nanjo
  const n = novaVrsta({ ...b, x: ROB }, 2, mere);
  assert.equal(n.i, 1);
  assert.ok(n.w <= 560 - 2 * ROB, String(n.w));
  // A5: naprej se ustavi ob njenem desnem robu
  let a = okvirZa(1, 20, 40, 330, 180, mere);
  while (a && a.y === 40) a = naprej(a, a.w / 2, 2, mere);
  assert.ok(a === null || a.y > 40);
  // brez mer A4 pokončno kot prej
  assert.equal(zadnjaVrsta(), zadnjaVrsta(VISINA, STRAN_H));
});

test("neskončna tabla (korak 7): okvir pri negativnih koordinatah, vrstice v stolpcu širine A4 od mesta okvirja, pod obsegom naprej navzdol", async () => {
  const { STOLPEC } = await import("../public/zvezek/povecava.js");
  const { OB_MAX } = await import("../public/zvezek/poteza.js");
  const { KARO } = await import("../public/zvezek/oblike.js");
  const ob = [-1600, -800, 3200, 2400];
  const mere = () => ob;
  // okvir sme levo od 0 (prej vpet na ROB), stolpec se začne pri okvirju
  const b = okvirZa(0, -1213, -507, 330, 180, mere);
  assert.deepEqual(b, { i: 0, x: -1220, y: -500, w: 110, h: VISINA, f: 3, s0: -1220 - ROB });
  // naprej do desnega roba stolpca (A4 od mesta okvirja), nato nova vrsta na začetku stolpca
  let a = b;
  const xs = [];
  while (a.y === b.y) xs.push((a = naprej(a, a.w / 2, 1, mere)).x);
  assert.equal(Math.max(...xs.slice(0, -1)), b.s0 + STOLPEC - ROB - b.w);
  assert.deepEqual([a.x, a.y, a.s0], [b.x, b.y + VISINA, b.s0]);
  assert.equal(nazaj(a).x, b.s0 + ROB, "nazaj ne čez levi rob stolpca");
  // pod spodnjim robom obsega: naprej navzdol (tabla zraste), ne na naslednjo stran
  const dno = { ...b, y: ob[3] - VISINA };
  assert.deepEqual(novaVrsta(dno, 3, mere), { ...dno, x: b.s0 + ROB, y: ob[3] });
  assert.equal(novaVrsta({ ...b, y: OB_MAX - VISINA }, 3, mere), null, "do OB_MAX");
  // vpeto na OB_MAX
  const dalec = okvirZa(0, -40000, 40000, 330, 180, mere);
  assert.ok(dalec.x >= -OB_MAX + ROB && dalec.y + VISINA <= OB_MAX, JSON.stringify(dalec));
  // s strani A4 na naslednjo stran, ki je neskončna tabla: levi zgornji rob obsega, stolpec od tam
  const m2 = (i) => (i === 0 ? [800, 1120] : ob);
  const s = { ...okvirZa(0, 20, 0, 330, 180, m2), y: zadnjaVrsta() };
  assert.deepEqual(novaVrsta(s, 2, m2), { ...s, i: 1, x: ob[0] + ROB, y: ob[1] + KARO, s0: ob[0] });
});
