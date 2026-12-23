// Računski del na novo narisanih simulacij: osmoza, mutacije, silnice tuljave.
import test from "node:test";
import assert from "node:assert/strict";
import { IZO, poci, prostornina } from "../../public/sim/bio-osmoza.js";
import { transcribe, translate, ucinek } from "../../public/sim/bio-dna.js";
import { eliptica, polSilnice, polje, zadnjiLok } from "../../public/sim/fiz-magnet.js";

test("osmoza: prostornina sledi koncentraciji, krvnička poči pod približno 0,45 % NaCl", () => {
  for (const v of ["zival", "rastlina"]) {
    assert.equal(prostornina(IZO, v), 1);
    let prej = Infinity;
    for (let c = 0; c <= 5; c += 0.1) {
      const V = prostornina(c, v);
      assert.ok(V <= prej && V > 0.2, `${v}, c = ${c}`);
      prej = V;
    }
  }
  assert.ok(poci(0) && poci(0.4) && !poci(0.5) && !poci(IZO));
  assert.ok(prostornina(0, "rastlina") < 1.1, "celična stena ne pusti, da bi celica počila");
});

test("DNA: učinek mutacije je opisan po beljakovini", () => {
  const gen = "TACGGTCTAAAGATT";
  assert.deepEqual(translate(transcribe(gen)), ["Met", "Pro", "Asp", "Phe", "STOP"]);
  const zamenjaj = (i, b) => gen.slice(0, i) + b + gen.slice(i + 1);
  assert.match(ucinek(gen, zamenjaj(5, "A"), 5), /Tiha/); // CCA → CCU, še vedno Pro
  assert.match(ucinek(gen, zamenjaj(3, "A"), 3), /Sprememba smisla.*Pro.*Ser/); // CCA → UCA
  assert.match(ucinek("TACATGATT", "TACATTATT", 5), /Nesmiselna/); // UAC → UAA
  assert.match(ucinek(gen, zamenjaj(0, "A"), 0), /začetni kodon/);
  assert.match(ucinek(gen, zamenjaj(13, "A"), 13), /Stop kodon je izginil/);
  assert.match(ucinek(gen, gen.slice(0, 4) + "A" + gen.slice(4), 4, true), /Premik bralnega okvirja/);
  assert.match(ucinek("TACATTGGG", "TACATTGGA", 8), /za stop kodonom/);
});

test("DNA: vseh 64 kodonov se ujema s standardnim genskim kodom", () => {
  // neodvisen zapis: aminokisline po vrsti baz U, C, A, G na 1., 2. in 3. mestu (NCBI, tabela 1)
  const ENOCRKOVNE = "FFLLSSSSYY**CC*WLLLLPPPPHHQQRRRRIIIMTTTTNNKKSSRRVVVVAAAADDEEGGGG";
  const IME = { F: "Phe", L: "Leu", S: "Ser", Y: "Tyr", C: "Cys", W: "Trp", P: "Pro", H: "His", Q: "Gln", R: "Arg", I: "Ile", M: "Met", T: "Thr", N: "Asn", K: "Lys", V: "Val", A: "Ala", D: "Asp", E: "Glu", G: "Gly", "*": "STOP" };
  const B = "UCAG";
  let i = 0;
  for (const a of B) for (const b of B) for (const c of B) assert.deepEqual(translate("AUG" + a + b + c).slice(1), [IME[ENOCRKOVNE[i++]]], a + b + c);
});

test("DNA: vrinek in izbris povesta prvi kodon, ki je res drugačen", () => {
  const gen = "TACGGTCTAAAGATT";
  const vrini = (i, b) => gen.slice(0, i) + b + gen.slice(i), izbrisi = (i) => gen.slice(0, i) + gen.slice(i + 1);
  // TAC GGT → TAC GGG: vrinjeni G za GG je v 2. kodonu; vrinjeni T na mesto 5 pusti GGT nespremenjen
  assert.match(ucinek(gen, vrini(5, "G"), 5, true), /od 2\. kodona/);
  assert.match(ucinek(gen, vrini(5, "T"), 5, true), /od 3\. kodona/);
  assert.match(ucinek(gen, izbrisi(4), 4, true), /Premik bralnega okvirja.*od 2\. kodona/);
  assert.match(ucinek(gen, izbrisi(14), 14, true), /Zadnji trojček ni več popoln/);
  assert.match(ucinek("TACGGTC", "TACGGT", 6, true), /za zadnjim popolnim trojčkom/);
});

test("tuljava: zadnji del zavoja ostane med robovoma tuljave", () => {
  for (const [d, R] of [[4, 24], [30, 60], [14, 40]]) {
    const lok = zadnjiLok(100, d, 8, R), y = lok.map((q) => q[1]), x = lok.map((q) => q[0]);
    const sredina = (y[0] + y.at(-1)) / 2;
    assert.ok(Math.abs(y[0] - y.at(-1) - 2 * R) < 1e-9, "od spodnjega do zgornjega roba");
    assert.ok(y.every((v) => Math.abs(v - sredina) <= R + 1e-9));
    assert.ok(x[0] === 100 && Math.abs(x.at(-1) - 100 - d) < 1e-9 && Math.min(...x) >= 100 - 8 && Math.max(...x) <= 100 + d + 1e-9);
  }
});

test("magnet: polje tuljave je na osi enako formuli za krožne toke in silnice so sklenjene", () => {
  const [K, E] = eliptica(0.5);
  assert.ok(Math.abs(K - 1.8540746773) < 1e-9 && Math.abs(E - 1.3506438810) < 1e-9);
  // na osi: vsota R² / (R² + z²)^(3/2), pomnožena s π (tak je skupni faktor v polje())
  const R = 30, naOsi = (z) => Array.from({ length: 31 }, (_, i) => z - (-60 + 4 * i)).reduce((v, d) => v + (Math.PI * R * R) / (R * R + d * d) ** 1.5, 0);
  for (const z of [0, 40, 90, 160]) assert.ok(Math.abs(polje(z, 0, R)[0] / naOsi(z) - 1) < 1e-6, `z = ${z}`);
  assert.ok(polje(0, 0, R)[0] > 0 && polje(0, 90, R)[0] < 0, "v tuljavi od S k N, zunaj nazaj");
  const zunanja = polSilnice(R * 0.84, R);
  assert.equal(zunanja.at(-1)[0], 0, "silnica se vrne v sredinsko ravnino");
  assert.ok(zunanja.at(-1)[1] > R, "in to zunaj tuljave");
});

test("animate: izven zaslona ne riše, naSekundo omeji število slik, čas ne preskoči", async () => {
  const { animate } = await import("../../public/sim/kit.js");
  const prej = { raf: globalThis.requestAnimationFrame, io: globalThis.IntersectionObserver };
  let klic = null, videz = null;
  globalThis.requestAnimationFrame = (f) => ((klic = f), 1);
  globalThis.IntersectionObserver = class {
    constructor(f) { videz = (v) => f([{ isIntersecting: v }]); }
    observe() {}
    disconnect() {}
  };
  try {
    const teci = (opts) => {
      const koraki = [], el = { isConnected: true, dataset: {} };
      const a = animate(el, (dt) => void koraki.push(dt), { autoplay: false, ...opts });
      a.play();
      let t = performance.now();
      return { koraki, a, el, slike: (n) => { for (let i = 0; i < n; i++) klic((t += 1000 / 60)); } };
    };
    const x = teci({});
    x.slike(60);
    assert.equal(x.koraki.length, 60);
    videz(false);
    x.slike(120);
    assert.equal(x.koraki.length, 60, "izven zaslona se ne riše");
    videz(true);
    x.slike(1);
    assert.equal(x.koraki.length, 61);
    assert.ok(x.koraki[60] < 0.02, "po vrnitvi se nadaljuje, brez skoka");
    x.el.isConnected = false;
    x.slike(1);
    assert.equal(x.a.running, false, "odstranjena simulacija se ustavi");
    const y = teci({ naSekundo: 30 });
    y.slike(120);
    assert.ok(Math.abs(y.koraki.length - 60) <= 1, `30 slik na sekundo, dobil ${y.koraki.length} v 2 s`);
    assert.ok(Math.abs(y.koraki.reduce((s, d) => s + d, 0) - 2) < 0.05, "čas teče enako hitro");
  } finally {
    globalThis.requestAnimationFrame = prej.raf;
    globalThis.IntersectionObserver = prej.io;
  }
});
