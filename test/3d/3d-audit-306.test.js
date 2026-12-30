// AUDIT-306 (pregled najdb #539, 23. 12. 2026), del 3D: zapis majhnih vrednosti na Gaussovi ploskvi, dotik osnovne ploskve
// pri prerezu valja, puščice v kratkih izbirah, mesto stikal organa in kader modela po spremembi širine okna.
import { test } from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { preveriPodrocje, IMA_THREE } from "./3d-preveri-gradnik.js";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";

const require = createRequire(import.meta.url);
let playwright = null;
for (const p of ["playwright", process.env.PLAYWRIGHT, "/opt/npm-tools/node_modules/playwright"].filter(Boolean)) {
  try {
    playwright = require(p);
    break;
  } catch {}
}
const brezThree = { skip: IMA_THREE ? false : "three ni nameščen" };

async function gradnik(ime) {
  await preveriPodrocje("matematika"); // nadomestki DOM za platno
  const THREE = await import("three");
  const { zgradi } = await import(`../../public/3d/modeli/matematika/${ime}.js`);
  return (zacetek, id, kakovost = "nizka") => {
    const r = zgradi(THREE, { kakovost, gibanje: false, zacetek });
    const s = r.nadzor.find((c) => c.id === id).vrednost();
    r.dispose?.();
    return s;
  };
}

test("graf-ploskev AUDIT-306 (7859131820): neničelna vrednost se nikoli ne izpiše kot 0", brezThree, async () => {
  const izpis = await gradnik("graf-ploskev");
  const G = { fn: "gauss", a: 1, b: 1, L: 6, x0: 0, prerez: "1" };
  assert.equal(izpis({ ...G, c: 3 }, "prerezIzpis"), "y = 3: z = 1,234·10⁻⁴·e^(−x²)");
  assert.equal(izpis({ ...G, c: 6 }, "prerezIzpis"), "y = 6: z = 2,32·10⁻¹⁶·e^(−x²)");
  assert.equal(izpis({ ...G, a: -1, c: 3 }, "prerezIzpis"), "y = 3: z = −1,234·10⁻⁴·e^(−x²)");
  assert.match(izpis({ ...G, c: 3 }, "tockaIzpis"), /f\(0; 3\) = 1,234·10⁻⁴ /);
  assert.match(izpis({ ...G, c: 6 }, "tockaIzpis"), /f\(0; 6\) = 2,32·10⁻¹⁶ /);
  // običajne vrednosti in prave ničle ostanejo v istem zapisu
  assert.equal(izpis({ ...G, c: 1 }, "prerezIzpis"), "y = 1: z = 0,368·e^(−x²)");
  assert.equal(izpis({ ...G, a: 0, c: 3 }, "prerezIzpis"), "y = 3: z = 0");
  assert.match(izpis({ fn: "xy", x0: 0, y0: 2 }, "tockaIzpis"), /= 0$/);
  // odštevanje enakih členov: vrednost je 0, čeprav računalnik dobi ostanek ≈ 1e-17
  assert.notEqual(0.1 * 0.9 * 0.9 - 0.9 * 0.3 * 0.3, 0);
  assert.match(izpis({ fn: "sedlo", a: 0.1, b: 0.9, x0: 0.9, y0: 0.3 }, "tockaIzpis"), /= 0$/);
  assert.match(izpis({ fn: "ravnina", a: 0.6, b: -0.2, x0: 0.1, y0: 0.3 }, "tockaIzpis"), /= 0$/);
});

test("telesa AUDIT-306 (7915085849): ravnina, ki se osnovne ploskve samo dotakne, da celo elipso", brezThree, async () => {
  const izpis = await gradnik("telesa");
  const P = { prerez: "1", lega: "0.5", zasuk: "0" };
  const valj = (r, v, nagib, dod = {}, kak) => izpis({ telo: "valj", r, v, nagib, ...P, ...dod }, "prerezIzpis", kak);
  for (const kak of ["nizka", "visoka"]) assert.match(valj(5, 10, 45, {}, kak), /^elipsa, S = 111,1/, kak); // 25π√2 = 111,07
  for (const r of [1, 1.5, 2, 2.5, 3, 3.5, 4, 4.5, 5]) for (const zasuk of [0, 17, 45, 90]) assert.match(valj(r, 2 * r, 45, { zasuk }), /^elipsa, /, `r = ${r}, zasuk ${zasuk}°`);
  assert.match(valj(5, 10, 44), /^elipsa, /);
  assert.match(valj(5, 10, 46), /^del elipse, /);
  assert.match(valj(5, 10, 45, { lega: 0.49 }), /^del elipse, /); // 1 mm nižje: osnovno ploskev že preseka
  assert.match(valj(5, 10, 45, { lega: 0.51 }), /^del elipse, /);
  // stožec z v = 2r: enak dotik roba osnovne ploskve
  const stozec = (nagib, lega = 0.5) => izpis({ telo: "stozec", r: 4, v: 8, nagib, ...P, lega }, "prerezIzpis");
  assert.match(stozec(45), /^elipsa, /);
  assert.match(stozec(44), /^elipsa, /);
  assert.match(stozec(46), /^del elipse, /);
  assert.match(stozec(45, 0.49), /^del elipse, /);
  // prisekani stožec: spodnjega roba se dotakne pri v = 2r₁, zgornjega pri v = 2r₂ (spodnji pa je tedaj že prerezan)
  const prisekan = (r1, r2, v, nagib) => izpis({ telo: "prisekan", r1, r2, v, nagib, ...P }, "prerezIzpis");
  assert.match(prisekan(4, 2, 8, 45), /^elipsa, /);
  assert.match(prisekan(4, 2, 8, 46), /^del elipse, /);
  assert.match(prisekan(5, 4, 8, 45), /^del elipse, /);
});

test("3D v brskalniku AUDIT-306: puščice v izbirah, stikala srca in kader po zožitvi okna", { skip: playwright ? false : "Playwright ni nameščen", timeout: 300000 }, async (t) => {
  let browser;
  try {
    browser = await playwright.chromium.launch({ args: ["--use-gl=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist"] });
  } catch {
    return t.skip("Chromium ni nameščen");
  }
  const app = createApp(openDb(":memory:"), { accounts: true, scheduler: false, log: { error() {}, info() {}, warn() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const nalozen = (p) => p.waitForFunction(() => document.querySelector(".k3-pregled")?.k3Pregled?.model?.group && !document.querySelector(".k3-nalaganje"), null, { timeout: 120000 });
  const slicici = (p) => p.evaluate(() => new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(() => requestAnimationFrame(r)))));
  const kamera = (p) => p.evaluate(() => {
    const { kit } = document.querySelector(".k3-pregled").k3Pregled;
    const v = kit.camera.position.clone().sub(kit.controls.target);
    return { w: kit.velikost.w, h: kit.velikost.h, d: v.length(), smer: v.normalize().toArray(), cilj: kit.controls.target.toArray() };
  });
  // Okno na širino in počakaj, da oder dobi novo širino in se nariše.
  const okno = async (p, width, height = 800) => {
    const prej = (await kamera(p)).w;
    await p.setViewportSize({ width, height });
    await p.waitForFunction((w) => document.querySelector(".k3-pregled").k3Pregled.kit.velikost.w !== w, prej, { timeout: 20000 });
    await slicici(p);
    return kamera(p);
  };
  const enako = (a, b, kaj) => {
    assert.ok(Math.abs(a.d - b.d) < 0.01, `${kaj}: razdalja ${a.d} in ${b.d}`);
    a.smer.forEach((x, i) => assert.ok(Math.abs(x - b.smer[i]) < 0.01, `${kaj}: smer ${a.smer} in ${b.smer}`));
  };
  const seja = async (viewport, f) => {
    const ctx = await browser.newContext({ viewport, reducedMotion: "reduce", serviceWorkers: "block", locale: "sl-SI" });
    const p = await ctx.newPage();
    const napake = [];
    p.on("pageerror", (e) => napake.push(String(e)));
    try {
      await f(p);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  };
  try {
    await t.test("7874036456: puščice, Home in End preklopijo skupino teles, Tab gre na izbrani gumb", () => seja({ width: 1000, height: 800 }, async (p) => {
      await p.goto(`${base}/3d?kakovost=nizka#telesa`);
      await nalozen(p);
      let skupina = p.locator(".k3-seg").filter({ hasText: "Osnovna telesa" });
      const stanje = () => skupina.evaluate((s) => {
        const g = [...s.querySelectorAll("[role=radio]")];
        return { n: g.length, izbran: g.findIndex((x) => x.getAttribute("aria-checked") === "true"), fokus: g.indexOf(document.activeElement), tab: g.flatMap((x, i) => (x.tabIndex === 0 ? [i] : [])) };
      });
      let n = 0;
      const na = (i) => ({ n, izbran: i, fokus: i, tab: [i] });
      const preveri = async () => {
        n = (await stanje()).n;
        assert.ok(n >= 2);
        await skupina.locator("[role=radio]").first().click();
        assert.deepEqual(await stanje(), na(0));
        for (const [tipka, i] of [["ArrowRight", 1], ["ArrowLeft", 0], ["ArrowDown", 1], ["ArrowUp", 0], ["ArrowUp", n - 1], ["ArrowDown", 0], ["End", n - 1], ["Home", 0]]) {
          await p.keyboard.press(tipka);
          assert.deepEqual(await stanje(), na(i), `${tipka}, ${n} gumbov`);
        }
      };
      await preveri();
      await p.keyboard.press("ArrowRight");
      assert.equal(await p.evaluate(() => document.querySelector(".k3-pregled").k3Pregled.model.nadzor.find((c) => c.id === "skupina").vrednost), "platonova", "model je dobil izbiro");
      // v pisavi od desne je naslednji gumb levo
      await skupina.evaluate((s) => (s.style.direction = "rtl"));
      await p.keyboard.press("ArrowRight");
      assert.deepEqual(await stanje(), na(0), "RTL");
      await skupina.evaluate((s) => (s.style.direction = ""));
      // klik z miško premakne tudi vstop s tipko Tab
      await skupina.locator("[role=radio]").nth(1).click();
      assert.deepEqual((await stanje()).tab, [1]);
      // skupina s petimi in več gumbi (Višina ploščic)
      await p.goto("about:blank");
      await p.goto(`${base}/3d?kakovost=nizka#periodni-sistem`);
      await nalozen(p);
      skupina = p.locator(".k3-seg").filter({ hasText: "Brez (ravno)" });
      await preveri();
      assert.ok(n > 4);
    }));

    await t.test("7874036456: puščice delujejo tudi v nastavitvah atlasa", () => seja({ width: 900, height: 700 }, async (p) => {
      await p.goto(`${base}/3d?kakovost=nizka#atlas`);
      await p.waitForFunction(() => window.__atlas?.kit, null, { timeout: 120000 });
      await p.getByRole("button", { name: "Nastavitve pogleda" }).first().click();
      const gumbi = p.locator(".a3-seg").first().locator("[role=radio]");
      await gumbi.first().click();
      await p.keyboard.press("ArrowRight");
      assert.deepEqual(await gumbi.evaluateAll((g) => g.map((x) => [x.getAttribute("aria-checked"), x.tabIndex, x === document.activeElement])), [["false", -1, false], ["true", 0, true], ["false", -1, false], ["false", -1, false]]);
    }));

    await t.test("7979102898: periodni sistem je po zožitvi okna cel, pogled uporabnika ostane", () => seja({ width: 1280, height: 800 }, async (p) => {
      await p.goto(`${base}/3d?kakovost=nizka#periodni-sistem`);
      await nalozen(p);
      await slicici(p);
      const siroko = await kamera(p);
      const ozko = await okno(p, 360);
      assert.ok(ozko.d > siroko.d * 1.2, `kamera se oddalji (${siroko.d} → ${ozko.d})`);
      await p.locator("canvas.k3-platno").focus();
      await p.keyboard.press("Home");
      await slicici(p);
      enako(ozko, await kamera(p), "enako kot po tipki Home");
      enako(await okno(p, 1280), siroko, "razširjeno okno");
      // zavrten model: smer ostane, razdalja se prilagodi
      await p.evaluate(() => document.querySelector(".k3-pregled").k3Pregled.kit.obrni(0.5, 0.2));
      const zavrten = await kamera(p);
      const zavrtenOzko = await okno(p, 360);
      enako({ ...zavrtenOzko, d: 0 }, { ...zavrten, d: 0 }, "smer zavrtenega modela");
      assert.ok(Math.abs(zavrtenOzko.d - ozko.d) < 0.01, "zavrten model je cel");
      // uporabnikova povečava ostane natanko taka
      await p.locator(".k3-povecava").last().click();
      await slicici(p);
      const povecan = await kamera(p);
      assert.ok(povecan.d < zavrtenOzko.d * 0.9);
      enako(await okno(p, 1280), povecan, "uporabnikova povečava");
    }));

    await t.test("7958492932: srce v lekciji, stikala po zožitvi okna ne prekrijejo gumbov", () => seja({ width: 740, height: 800 }, async (p) => {
      const odpri = async (skrit = false) => {
        await p.goto(`${base}/healthz`); // brez CSP strani /3d in brez njene skripte
        await p.evaluate(async (skrit) => {
          document.body.innerHTML = `<div${skrit ? " hidden" : ""}><div id="m" style="padding:0 16px"></div></div>`;
          for (const href of ["/style.css", "/3d/3d.css"]) document.head.append(Object.assign(document.createElement("link"), { rel: "stylesheet", href }));
          const { mountSim } = await import("/sim/index.js");
          mountSim("3d-organ-srce", document.getElementById("m"), { raven: 1 });
        }, skrit);
        await nalozen(p);
        await slicici(p);
      };
      const videz = () => p.evaluate(() => {
        const nadzor = document.querySelector(".k3-nadzor");
        const zakriti = [...document.querySelectorAll(".k3-orodja button")].filter((b) => b.offsetParent).filter((b) => {
          const r = b.getBoundingClientRect();
          return !b.contains(document.elementFromPoint(r.x + r.width / 2, r.y + r.height / 2));
        });
        return { naOdru: !!nadzor.closest(".k3-oder-ovoj"), vrstniRed: [...document.querySelector(".k3-spodaj").children].map((x) => x.className), zakriti: zakriti.map((b) => b.getAttribute("aria-label")) };
      });
      await odpri();
      const siroko = await videz();
      assert.deepEqual([siroko.naOdru, siroko.zakriti], [true, []]);
      await p.locator(".k3-nadzor [role=switch]").first().focus();
      const kOzko = await okno(p, 320);
      const ozko = await videz();
      assert.deepEqual([ozko.naOdru, ozko.zakriti], [false, []]);
      assert.ok(await p.evaluate(() => document.activeElement.matches(".k3-nadzor [role=switch]")), "fokus ostane na stikalu");
      const nazaj = await okno(p, 740);
      assert.deepEqual(await videz(), siroko, "razširjeno okno je kot na začetku");
      await okno(p, 320);
      await odpri(); // prvo odprtje pri 320 px
      assert.deepEqual(await videz(), ozko, "enako kot ob prvem odprtju pri 320 px");
      enako(kOzko, await kamera(p), "kader srca");
      assert.ok(nazaj.d < kOzko.d);
      // model je sestavljen v skritem koraku lekcije pri 740 px, okno se zoži, šele nato se korak pokaže
      await p.setViewportSize({ width: 740, height: 800 });
      await odpri(true);
      await p.setViewportSize({ width: 320, height: 800 });
      await p.evaluate(() => { document.getElementById("m").parentElement.hidden = false; });
      await p.waitForFunction(() => document.querySelector(".k3-pregled").k3Pregled.kit.velikost.w > 1, null, { timeout: 20000 });
      await slicici(p);
      assert.deepEqual(await videz(), ozko, "skriti korak, pokazan pri 320 px");
    }));

    await t.test("7958492932: srce na strani /3d, stikala po zasuku telefona ne prekrijejo gumbov", () => seja({ width: 375, height: 667 }, async (p) => {
      const zakriti = () => p.evaluate(() => {
        const n = document.querySelector(".k3-nadzor").getBoundingClientRect();
        return [...document.querySelectorAll(".k3-orodja button")].filter((b) => b.offsetParent).filter((b) => {
          const r = b.getBoundingClientRect();
          return r.left < n.right && n.left < r.right && r.top < n.bottom && n.top < r.bottom;
        }).map((b) => b.getAttribute("aria-label"));
      });
      const odpri = async () => {
        await p.goto(`${base}/healthz`);
        await p.goto(`${base}/3d?kakovost=nizka#organ-srce`);
        await nalozen(p);
        await slicici(p);
      };
      await odpri();
      assert.deepEqual(await zakriti(), [], "pokonci");
      for (const [w, h] of [[667, 375], [375, 667], [740, 360], [360, 740], [844, 390]]) {
        await okno(p, w, h);
        assert.deepEqual(await zakriti(), [], `zasuk v ${w}×${h}`);
      }
      await odpri();
      assert.deepEqual(await zakriti(), [], "odprto v ležeči legi");
      await okno(p, 1280, 800);
      assert.ok(await p.evaluate(() => !!document.querySelector(".k3-oder-ovoj .k3-nadzor")), "na širokem zaslonu stikala lebdijo na odru");
      assert.deepEqual(await zakriti(), [], "širok zaslon");
    }));
  } finally {
    await browser.close();
    server.close();
  }
});
