// AUDIT-371: drobne napake v fakultetnih skicah. Najprej računske funkcije skic, na koncu preizkus v brskalniku.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import { SKICE_DIR } from "../../server/vsebina/skice.js";
import * as anova from "../../public/skice-lekcij/razprsenost-skupin/skica.js";
import * as gibbs from "../../public/skice-lekcij/gibbsov-vrh/skica.js";
import * as korak from "../../public/skice-lekcij/stabilnost-koraka/skica.js";
import * as okno from "../../public/skice-lekcij/drsece-okno/skica.js";
import * as prenosnik from "../../public/skice-lekcij/prenosnik/skica.js";
import * as smreka from "../../public/skice-lekcij/deveta-smreka/skica.js";
import * as vogali from "../../public/skice-lekcij/vogali-in-val/skica.js";
import * as argon from "../../public/skice-lekcij/razsirjanje-argona/skica.js";
import * as planck from "../../public/skice-lekcij/planckov-spekter/skica.js";
import * as povprecja from "../../public/skice-lekcij/povprecja/skica.js";
import * as trojna from "../../public/skice-lekcij/trojna-tocka/skica.js";
import * as stroj from "../../public/skice-lekcij/toplotni-stroj/skica.js";
import * as gumica from "../../public/skice-lekcij/gumica-in-poli/skica.js";

const slike = (paket) => fs.readFileSync(path.join(SKICE_DIR, paket, "slike.html"), "utf8");
const blizu = (a, b, d, opis) => assert.ok(Math.abs(a - b) <= d, `${opis ?? ""} ${a} namesto ${b}`);

test("ANOVA: p blizu 0,05 se izpiše tako, da se vidi, na kateri strani meje je", () => {
  const izpis = (p) => p.toFixed(anova.decimalk(p, 0.05, 3));
  assert.equal(izpis(0.05031), "0.0503");
  assert.equal(izpis(0.04963), "0.0496");
  assert.equal(izpis(0.032), "0.032");
  assert.equal(izpis(0.05), "0.050");
  for (let p = 0.049; p < 0.051; p += 0.0000371) assert.equal(+izpis(p) <= 0.05, p <= 0.05, String(p));
  assert.equal(anova.decimalk(3.8871, 3.8853, 2), 3); // F ob kritični vrednosti
});

test("Gibbsov vrh: najvišja vrednost velja za celo periodo, povečava pokaže svoj vrh", () => {
  const v = gibbs.najdiVrh(new Set([1, 3, 5])); // 1500, 3500 in 5500 Hz
  blizu(v.t, 1.5, 1e-3);
  blizu(v.u, 12 + 2096 / (77 * Math.PI), 1e-6);
  // Prvih šest brez 4500 Hz: najvišji vrh je za 0,3 ms, na povečavi pa je vrh 25,2 V pri 0,1 ms.
  const brez = new Set([0, 1, 2, 3, 5]);
  assert.ok(gibbs.najdiVrh(brez).t > 0.3);
  const p = gibbs.vrhPovecave(brez);
  blizu(p.u, 25.2, 0.05);
  blizu(p.t, 0.1, 0.02);
  // Vsaka izbira šestih harmonikov: izpisana vrednost je največja na vsej periodi.
  for (let maska = 0; maska < 64; maska++) {
    const vklop = new Set([0, 1, 2, 3, 4, 5].filter((k) => maska & (1 << k)));
    let naj = -Infinity;
    for (let i = 0; i <= 2000; i++) naj = Math.max(naj, gibbs.vsotaPri(vklop, i / 1000));
    const u = gibbs.najdiVrh(vklop).u;
    assert.ok(u >= naj - 1e-9 && u <= naj + 0.01, `${[...vklop]}: ${u}, ${naj}`);
  }
  // Zaporedni harmoniki: isti vrh kot prej; en sam sinus na povečavi le raste in vrha nima.
  for (let n = 2; n <= 30; n++) {
    const vklop = new Set(Array.from({ length: n }, (_, k) => k));
    blizu(gibbs.vrhPovecave(vklop).t, gibbs.najdiVrh(vklop).t, 1e-9, `n = ${n}`);
  }
  assert.equal(gibbs.vrhPovecave(new Set([0])), null);
});

test("Kdaj račun pobegne: opis slike našteje le vklopljene metode", () => {
  const vse = korak.opisSlike(1, ["euler", "heun", "rk4"]);
  for (const ime of ["Eulerjevi", "Heunovi", "RK4"]) assert.ok(vse.includes(ime));
  const ena = korak.opisSlike(5, ["rk4"]);
  assert.ok(ena.includes("RK4 približki: pojemajo") && !/Euler|Heun/.test(ena), ena);
  assert.ok(korak.opisSlike(1, []).endsWith("proti 0."));
});

test("Drseče okno: ročaj doseže vsako lego drsnika", () => {
  for (let t = 2; t <= 70; t += 0.5) for (const d of [-0.2, 0, 0.2]) assert.equal(okno.naKorak(t + d, 0.5), t);
});

test("Prenosnik: 29,97 in 30,02 °C nista »praktično enaki«", () => {
  const s = prenosnik.racun(0.264, true);
  blizu(s.tt2, 29.97, 0.005);
  blizu(s.th2, 30.02, 0.005);
  const b = prenosnik.primerjava(s, true);
  assert.ok(b.includes("30,02") && b.includes("29,97") && b.includes("skoraj enaki"), b);
  assert.match(prenosnik.primerjava(prenosnik.racun(0.6, true), true), /za 14,7\sK toplejša/);
  assert.match(prenosnik.primerjava(prenosnik.racun(0.6, false), false), /za 0,4\sK hladnejša/);
});

test("Deveta smreka: na mreži premikov je naloga izvedljiva, besedilo pa obljubi le približno lego", () => {
  const b8 = smreka.premica(smreka.SMREKE);
  const naPremici = [];
  for (let x = 10; x <= 80; x++) {
    const [mx, my] = smreka.naMrezo(x, b8.y(x));
    if (Math.abs(my - b8.y(mx)) < 1e-9) naPremici.push([mx, my]);
    // Pri debeli smreki je najbližja lega dovolj blizu, da skica napiše »skoraj na premici« in »komaj spremeni«.
    if (x >= 62) assert.ok(Math.abs(my - b8.y(mx)) < 0.5 && Math.abs(smreka.premica([...smreka.SMREKE, [mx, my]]).b - b8.b) < 0.03, String(x));
  }
  assert.deepEqual(naPremici, [[32, 23]]);
  assert.ok(slike("deveta-smreka").includes("približno lego"));
});

test("Vogali: raven profil nima ocene napovedi o vogalih", () => {
  const izbira = { topl: "takoj", val: "ostanejo" };
  assert.equal(vogali.jeRaven(Array(241).fill(0.4)), true);
  assert.equal(vogali.jeRaven([0, 0.5, 0]), false);
  assert.ok(!/Drži|izginili/.test(vogali.izid(true, izbira)));
  assert.ok(vogali.izid(true, izbira).includes("vogalov ni"));
  assert.ok(vogali.izid(false, izbira).endsWith("Drži oboje."));
  assert.ok(!vogali.izid(false, null).includes("napoved"));
});

test("Argon: dodana stopnica ne pokaže manj oddanega ali več vloženega dela, enaka razmerja ostanejo", () => {
  const D = (p) => argon.delo([10, ...p, 1]);
  const enaka = (n) => Array.from({ length: n - 1 }, (_, i) => 10 * 0.1 ** ((i + 1) / n));
  const po = D(argon.noviTlaki(enaka(4), 5, true));
  blizu(po.oddano, 4.57, 0.005);
  blizu(po.vrnitev, 7.25, 0.005);
  assert.deepEqual(argon.noviTlaki(enaka(5), 3, true), enaka(3));
  for (let n = 2; n <= 5; n++)
    for (const nov of [n + 1, 10, 100]) {
      const [a, b] = [D(enaka(n)), D(argon.noviTlaki(enaka(n), nov, false))]; // učenec je enaka razmerja našel z vlečenjem
      assert.ok(b.oddano >= a.oddano && b.vrnitev <= a.vrnitev, `${n} → ${nov}`);
    }
  // Prvi poskus ostane enak kot prej: enaki koraki tlaka.
  assert.deepEqual(argon.noviTlaki([4], 3, false), [7, 4]);
});

test("Planckov spekter: 16-krat velja za ves spekter, osenčeni pas zraste 17-krat", () => {
  const pas = (t, a = 0.5, b = 20) => {
    let s = 0;
    const n = 20000;
    for (let i = 0; i < n; i++) s += planck.planck(a + ((b - a) * (i + 0.5)) / n, t);
    return (s * (b - a)) / n;
  };
  blizu(pas(1000) / pas(500), 17.25, 0.02);
  blizu(100 * (1 - pas(500) / (5.67e-11 * 500 ** 4)), 9, 0.5);
  blizu(100 * (1 - pas(1000) / (5.67e-11 * 1000 ** 4)), 1, 0.5);
  assert.match(planck.primerjavaPloscin(1000), /pod vso krivuljo je 16-krat/);
  const html = slike("planckov-spekter");
  assert.ok(html.includes("pod vso krivuljo pa se poveča 16-krat") && html.includes("približno 17-krat"));
});

test("Povprečja: legenda pove, da rep sega čez rob slike", () => {
  blizu(povprecja.rep(1, 2.5), 0.082, 0.0005);
  blizu(povprecja.rep(1, 2.5) - povprecja.rep(1, 5), 0.0753, 0.0001); // osenčeno le do z = 4
  assert.ok(slike("povprecja").includes("rep sega še desno od slike"));
});

test("Trojna točka: drsnik gre v obe smeri, na meji faz velja prava temperatura", () => {
  const L3 = Math.log10(0.6117);
  // Drsnik ima korak 0,02; brskalnik trojno točko (−0,2135) postavi na −0,22.
  const lega = (l) => Math.round(l * 50) / 50;
  let l = L3;
  for (let i = 0; i < 20; i++) {
    const n = trojna.poDrsniku(lega(l) + 0.02, l);
    assert.ok(n > l, `navzgor: ${l} → ${n}`);
    l = n;
  }
  let obiskana = false;
  for (let i = 0; i < 30; i++) {
    const n = trojna.poDrsniku(lega(l) - 0.02, l);
    assert.ok(n < l, `navzdol: ${l} → ${n}`);
    l = n;
    obiskana ||= l === L3;
  }
  assert.ok(obiskana);
  // Med vlečenjem isto mesto vedno pomeni isti tlak, sicer bi številka pod prstom nihala.
  for (const prej of [L3, -0.18, -0.24]) assert.equal(trojna.poDrsniku(-0.2, prej, true), L3);
  // Vakuum 0,1 kPa: meja je −20,34 °C; dve fazi le tam, ne pri −20 °C.
  const r = trojna.ravnotezje(-1, -20);
  assert.deepEqual(r.faze, ["led", "para"]);
  blizu(r.tt, -20.34, 0.01);
  assert.deepEqual(trojna.ravnotezje(-1, -19).faze, ["para"]);
  assert.equal(trojna.ravnotezje(-1, -19).tt, -19);
  assert.deepEqual(trojna.ravnotezje(-1, -21).faze, ["led"]);
  assert.deepEqual(trojna.ravnotezje(L3, 0).faze, ["led", "voda", "para"]);
  assert.deepEqual(trojna.ravnotezje(2, 25).faze, ["voda"]);
});

test("Toplotni stroj: ob meji velja natanko meja", () => {
  const meja = 1 - 288.15 / 373.15;
  assert.equal(stroj.deloPri(0.23, meja), meja);
  assert.equal(stroj.deloPri(0.235, meja), 0.235);
});

test("Gumica: tik ob polu integral obstaja, graf se konča pri isti vrednosti", () => {
  const krog = (x, y, r) => ({ x, y, r: [r, r, r, r] });
  assert.equal(gumica.lega(krog(0, 1.1, 1.5), 1), 1);
  assert.equal(gumica.lega(krog(0, 1.1, 1.5), 2), 0);
  assert.equal(gumica.lega(krog(0, 0, 1), 1), null); // res skozi pol
  assert.equal(gumica.lega(krog(1.4, 0.8, 1), 2), null); // 0,6² + 0,8² = 1
  // Najmanjši odmik na mreži desetink (3 · 10⁻⁷) in legi iz prijave.
  for (const g of [krog(0, 1.1, 1.5), krog(1.9, 0.1, 0.9), krog(1.8, 0.4, 0.9), { x: -0.9, y: 0.1, r: [2.7, 1.9, 1.9, 1.9] }, { x: -0.9, y: -0.1, r: [1.9, 1.9, 1.9, 2.7] }, { x: 0.1, y: 0.1, r: [2.7, 1.9, 1.9, 1.9] }]) {
    const lege = [1, 2].map((p) => gumica.lega(g, p));
    assert.ok(!lege.includes(null), JSON.stringify(g));
    blizu(gumica.potGumice(g).tocke.at(-1).v, 2 * (2 * lege[0] + 3 * lege[1]), 1e-9, JSON.stringify(g));
  }
});

test("Limitni izreki in interpolacija: ocena po CLI ni jamstvo, stopnja polinoma je »največ«", () => {
  // Simetrična napaka ±2 s (vsaka z verjetnostjo 1/200), sicer 0: σ = 0,2 s, pri n = 16 pa P(|povprečje| < 0,1 s) ni 0,95.
  let p = [1]; // porazdelitev vsote, v korakih po 2 s
  for (let i = 0; i < 16; i++) {
    const q = Array(p.length + 2).fill(0);
    p.forEach((v, k) => ((q[k] += v / 200), (q[k + 1] += 0.99 * v), (q[k + 2] += v / 200)));
    p = q;
  }
  blizu(p[16], 0.857, 0.0005);
  const lekcija = (pot) => fs.readFileSync(new URL(`../../content/lessons/${pot}.md`, import.meta.url), "utf8");
  const cli = lekcija("UNI-ULFKKT-STATVAR/limitni-izreki");
  assert.ok(cli.includes("Samo simetrija napak tega ne zagotovi") && cli.includes("ima po normalnem približku dovolj velik vzorec"));
  assert.ok(!cli.includes("je varen pri vsakem"));
  assert.ok(lekcija("UNI-ULFKKT-NUMVAR/interpolacija-in-aproksimacija").includes("polinom največ sedme stopnje zadene"));
});

let chromium = null;
try {
  chromium = createRequire(import.meta.url)("playwright").chromium;
  if (!fs.existsSync(chromium.executablePath())) chromium = null;
} catch {}

test("AUDIT-371 v brskalniku: skice uporabljajo popravljene funkcije", { skip: chromium ? false : "Playwright/Chromium ni nameščen", timeout: 120_000 }, async (t) => {
  const browser = await chromium.launch();
  t.after(() => browser.close());
  const page = await browser.newPage({ viewport: { width: 360, height: 900 }, reducedMotion: "reduce" });
  await page.route("**/*", (r) => {
    const pot = new URL(r.request().url()).pathname;
    const f = path.join(SKICE_DIR, "..", pot);
    if (pot === "/") return r.fulfill({ contentType: "text/html", body: '<!doctype html><meta charset="utf-8">' });
    if (!fs.existsSync(f)) return r.fulfill({ status: 404 });
    return r.fulfill({ contentType: { ".js": "text/javascript", ".css": "text/css", ".html": "text/html" }[path.extname(f)], body: fs.readFileSync(f, "utf8") });
  });
  await page.goto("http://skice.test/");
  const odpri = async (kljuc) => {
    await page.evaluate(async (k) => {
      document.body.innerHTML = `<div class="skica-lekcije" data-skica="${k}"><p>opis</p></div>`;
      await (await import("/skice-lekcij/nalozi.js")).oziviSkice(document);
    }, kljuc);
    await page.waitForFunction(() => document.querySelector(".skica-lekcije").shadowRoot?.querySelector(".il")?.hasAttribute("height") || document.querySelector(".skica-lekcije").shadowRoot?.querySelector(".il *"));
    await page.waitForTimeout(100);
  };
  const m = (k) => page.locator(`[data-m="${k}"]`).first().textContent();
  const stanje = () => page.locator(".stanje").textContent();
  const nastavi = (izbira, v) => page.locator(izbira).evaluate((x, w) => ((x.value = w), x.dispatchEvent(new Event("input", { bubbles: true }))), String(v));

  await odpri("toplotni-stroj/stroj");
  const vrstni = async (...koraki) => {
    await page.locator('[data-g="B"]').click();
    for (const [k, v] of koraki) await nastavi(`[data-d="${k}"]`, v);
    return [await m("w"), await stanje()];
  };
  const prvo = await vrstni(["w", 0.23], ["h", 100]);
  assert.deepEqual(prvo, await vrstni(["h", 100], ["w", 0.23]));
  assert.match(prvo[1], /reverzibilen/);

  await odpri("trojna-tocka/voda");
  await page.locator('[data-g="0.6117"]').click();
  await page.locator('[data-d="p"]').press("ArrowRight");
  assert.match(await m("p"), /^0,66/);
  await page.locator('[data-d="p"]').press("ArrowLeft");
  assert.match(await m("p"), /^0,61/);
  // Drhtenje miške tik desno od trojne točke: tlak ne niha.
  const drsnik = await page.locator('[data-d="p"]').boundingBox();
  const priLegi = (l) => drsnik.x + 8 + ((l + 3) / 6) * (drsnik.width - 16);
  await page.mouse.move(priLegi(-0.22), drsnik.y + drsnik.height / 2);
  await page.mouse.down();
  await page.locator('[data-d="p"]').evaluate((x) => {
    window.tlaki = new Set();
    x.addEventListener("input", () => window.tlaki.add(x.getRootNode().querySelector('[data-m="p"]').textContent));
  });
  for (let i = 0; i < 8; i++) await page.mouse.move(priLegi(-0.2) + (i % 2) / 10, drsnik.y + drsnik.height / 2);
  assert.ok((await page.evaluate(() => window.tlaki.size)) <= 1);
  await page.mouse.up();
  await page.locator('[data-d="p"]').press("ArrowRight");
  assert.match(await m("p"), /^0,66/);
  await page.locator('[data-g="0.1"]').click();
  assert.match(await m("t"), /^−20,3/);
  assert.equal(await m("F"), "1");

  await odpri("stabilnost-koraka/metode");
  await page.locator('[data-g="euler"]').click();
  assert.doesNotMatch(await page.locator(".oder svg").first().getAttribute("aria-label"), /Euler/);

  await odpri("razsirjanje-argona/stopnice");
  await nastavi("input", 3);
  await page.locator('[data-g="razmerja"]').click();
  await nastavi("input", 4);
  assert.match(await m("o"), /^4,57/);

  await odpri("drsece-okno/brum");
  const svg = await page.locator(".oder svg").first().boundingBox();
  const msNaPx = 80 / (svg.width - 52);
  const x0 = svg.x + 34 + (svg.width - 52) / 2;
  await page.mouse.move(x0 + 5 / msNaPx, svg.y + 150);
  await page.mouse.down();
  await page.mouse.move(x0 + 9.75 / msNaPx, svg.y + 150, { steps: 3 });
  await page.mouse.up();
  assert.match(await m("T"), /^19,5/);

  await odpri("gibbsov-vrh/harmoniki");
  for (const hz of [500, 2500, 3500, 5500]) await page.locator(`.stolpci button[aria-label^="${hz} "]`).click();
  assert.match(await m("vrh"), /^20,7/);

  await odpri("prenosnik/smer");
  await nastavi("input", 0.264);
  assert.match(await stanje(), /skoraj enaki.*30,02.*29,97/);

  await odpri("gumica-in-poli/gumica");
  for (let i = 0; i < 11; i++) await page.locator('[data-r="s"]').press("ArrowUp");
  assert.match(await stanje(), /samo pol 1: integral je 4π.*Tik ob polu 1/);
  // Obe legi hkrati tik ob gumici: središče (−0,2; 1,5), desni ročaj 3,5.
  await page.locator('[data-g]').first().evaluate((b) => (b.dataset.g = "-0.2;1.5;3.5;0.9;0.9;0.9"));
  await page.locator('[data-g]').first().click();
  assert.match(await stanje(), /Tik ob polih 1 in 2 gre, a ne skoznju\./);

  await odpri("polinom-in-premica/napaka");
  assert.ok((await page.locator(".oder svg").first().textContent()).includes("polinom največ 4. stopnje"));

  // Raven profil: prosta konca in vodoravna poteza.
  await odpri("vogali-in-val/profil");
  assert.equal(await page.locator('[data-a="spusti"]').isDisabled(), true);
  await page.locator('[data-r="1"]').click();
  await page.locator(".oder svg").first().scrollIntoViewIfNeeded();
  const v = await page.locator(".oder svg").first().boundingBox();
  await page.mouse.move(v.x + 80, v.y + 60);
  await page.mouse.down();
  await page.mouse.move(v.x + 220, v.y + 60, { steps: 5 });
  await page.mouse.up();
  assert.match(await stanje(), /vogalov ni/);
  await page.locator('[data-a="spusti"]').click();
  for (let i = 0; i < 7; i++) await page.locator('[data-a="pavza"]').click();
  assert.match(await stanje(), /vogalov ni/);
  assert.doesNotMatch(await stanje(), /Drži/);
});
