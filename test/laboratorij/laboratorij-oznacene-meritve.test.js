// Laboratorij, najdbe #539 (AUDIT-294, 295, 296, 306): v preverjanje računa gredo le meritve, ki sodijo skupaj (isti indikator,
// neraztegnjena vzmet, prosto viseč valj), star odziv po novi meritvi izgine, optični disk loči popolni odboj od zgrešene ploskve.
import test, { before, after } from "node:test";
import assert from "node:assert/strict";
import { nizTitracij } from "../../public/sim/lab-titracija.js";
import { ujemanje } from "../../public/sim/lab-vodeno-pomoc.js";
import { LomBench } from "../../public/sim/lab-model-optika.js";
import { naklonSkoziIzhodisce } from "../../public/sim/lab-model-sile.js";
import { zadnjePoMasi, koeficient, pravilenK, lepaVrsta } from "../../public/sim/vodeno/lab-hooke.js";
import maturaHooke from "../../public/sim/matura/lab-hooke.js";
import { playwright, serve, odpri, nastavi } from "./laboratorij-pomoc.js";

// ------------------------------------------------------------------ brez brskalnika
const r = (id, indId, V) => ({ id, indId, V });

test("AUDIT-294: titracije šibke kisline se primerjajo le z istim indikatorjem, močne kot prej vse skupaj", () => {
  const m = [6.3, 6.3].map((V) => r("ocetna", "metiloranz", V)), f = [20.65, 20.65].map((V) => r("ocetna", "fenolftalein", V));
  const N = nizTitracij([...m, ...f, r("hcl", "fenolftalein", 24)], "ocetna");
  assert.deepEqual(N.map((x) => [x.ind, x.n, x.ujema]), [["metiloranz", 2, true], ["fenolftalein", 2, true]]);
  assert.ok(Math.abs(N[0].V - 6.3) < 1e-9 && Math.abs(N[1].V - 20.65) < 1e-9);
  // brez ujemanja šteje zadnja titracija tega indikatorja
  const g = nizTitracij([r("ocetna", "fenolftalein", 21.4), r("ocetna", "fenolftalein", 20.65)], "ocetna")[0];
  assert.deepEqual([g.ujema, g.use], [false, [20.65]]);
  // največ titracij v oknu 0,10 mL, pri enako velikih najnižje okno (kot prej)
  assert.deepEqual(nizTitracij([20.9, 20.65, 20.6, 20.7].map((V) => r("kis", "fenolftalein", V)), "kis")[0].use, [20.6, 20.65, 20.7]);
  // HCl: skok pH zajame vse indikatorje, zato en niz
  const h = nizTitracij([r("hcl", "metiloranz", 24.0), r("hcl", "fenolftalein", 24.05)], "hcl");
  assert.deepEqual(h.map((x) => [x.ind, x.ujema, x.use]), [[null, true, [24.0, 24.05]]]);
  // vodeni in maturitetni poskus: enako merilo
  const v = (vz, ind, V) => ({ vzorec: vz, indikator: ind, "V [mL]": V });
  assert.equal(ujemanje([v("CH₃COOH", "bromtimol modro", "20,60"), v("CH₃COOH", "fenolftalein", "20,65")]), false);
  assert.equal(ujemanje([v("CH₃COOH", "fenolftalein", "20,60"), v("CH₃COOH", "fenolftalein", "20,65")]), true);
  assert.equal(ujemanje([v("HCl", "metiloranž", "24,00"), v("HCl", "fenolftalein", "24,05")]), true);
});

test("AUDIT-295: vodeni in maturitetni poskus ne štejeta meritev raztegnjene vzmeti v k", () => {
  const vr = (m, x, vz = "mehka") => ({ vzmet: vz, "m [g]": String(m), "podaljšek x [cm]": String(x).replace(".", ",") });
  const dobre = [vr(0, 0), vr(50, 3.3), vr(100, 6.6), vr(150, 9.9), vr(200, 13.2), vr(250, 16.5)], R = "mehka *";
  const c = { vrstice: [...dobre, vr(350, 29.5, R), vr(0, 6.3, R), vr(100, 12.9, R)], par: (k) => (k === "tvoj rezultat [N/m]" ? "14,9" : ""), dnevnik: [] };
  const k = koeficient(dobre);
  assert.equal(zadnjePoMasi(c).length, 5);
  assert.ok(Math.abs(maturaHooke.izMeritev(c) - k) < 1e-9, "matura: k iz neraztegnjene vzmeti");
  assert.ok(pravilenK(c) && lepaVrsta(c));
  // točka »vzmet ni preobremenjena« ostane izgubljena
  assert.equal(maturaHooke.meritve[3].ok({ vrstice: dobre }), true);
  assert.equal(maturaHooke.meritve[3].ok(c), false);
});

test("AUDIT-306: optični disk pokaže popolni odboj le iz snovi v zrak", () => {
  const B = new LomBench({ idealno: true });
  const stanje = (smer, alfa, zamik, snov = "pmma") => {
    Object.assign(B, { snov, smer, zamik });
    B.nastavi(alfa);
    return B.odcitaj();
  };
  for (const a of [84, 85, 89]) {
    const o = stanje("zrak", a, 5);
    assert.deepEqual([o.popolni, o.lom], [false, null], `iz zraka, ${a}°, zamik 5 mm`);
  }
  assert.equal(stanje("snov", 45, 0).popolni, true);
  assert.equal(stanje("snov", 45, 3).popolni, true, "zamaknjen žarek, ki zadene ravno ploskev nad mejnim kotom");
  assert.equal(stanje("snov", 40, 0).popolni, false);
  for (const snov of ["pmma", "bk7", "voda", "x"]) for (let a = 0; a <= 89; a++) {
    assert.equal(stanje("zrak", a, 0, snov).popolni, false);
    const o = stanje("snov", a, 0, snov);
    assert.equal(o.popolni, o.lom == null, `${snov}, ${a}°: brez zamika je lomljeni žarek odsoten le pri popolnem odboju`);
    for (const z of [0.5, 2, 5]) {
      const q = stanje("snov", a, z, snov);
      assert.ok(!(q.popolni && q.lom != null));
    }
  }
  assert.equal(stanje("zrak", 89, 0, "zrcalo").popolni, false);
});

// ------------------------------------------------------------------ v brskalniku
let browser = null, server = null, base = "";
before(async () => {
  try {
    if (playwright) browser = await playwright.chromium.launch();
  } catch {}
  if (browser) (server = await serve()), (base = `http://127.0.0.1:${server.address().port}`);
});
after(async () => {
  await browser?.close();
  server?.close();
});
const vBrskalniku = (ime, id, fn) => test(ime, { timeout: 110000 }, async (t) => {
  if (!browser) return t.skip("Playwright/Chromium ni nameščen");
  const ctx = await browser.newContext({ locale: "sl-SI", viewport: { width: 1200, height: 900 }, serviceWorkers: "block" });
  await ctx.addInitScript(() => { Math.random = () => 0.2; try { /* stalno seme: vedno ista vzmet, vzorec in silomer */ if (!localStorage.getItem("evklid.lab.foto")) localStorage.setItem("evklid.lab.foto", "0"); } catch {} });
  const { p, errs } = await odpri(ctx, base, id);
  const P = {
    p,
    klik: (ime) => p.getByRole("button", { name: ime, exact: true }).first().click(),
    txt: (sel) => p.evaluate((s) => [...document.querySelectorAll(s)].filter((x) => !x.closest("[hidden]")).map((x) => x.textContent.replace(/\s+/g, " ").trim()).join(" | "), sel),
    vrstice: () => p.evaluate(() => [...document.querySelectorAll(".lab-table tbody tr")].map((r) => [...r.cells].map((c) => c.textContent.trim()))),
    racun: async (x) => {
      await p.locator(".lab-racun input").fill(String(x).replace(".", ","));
      await p.locator(".lab-racun").getByRole("button", { name: "Preveri moj račun" }).click();
      return P.txt(".lab-racun .lab-why");
    },
  };
  await fn(P);
  assert.deepEqual(errs, []);
  await ctx.close();
});
const st = (t) => Number(String(t).replace(",", "."));

vBrskalniku("AUDIT-294: ocetna kislina z dvema indikatorjema, koncentracija iz zadnjega in iz prejšnjega para", "lab-titracija", async ({ p, klik, txt, vrstice }) => {
  const dn = () => p.evaluate(() => document.querySelector(".lab-log li").textContent);
  await p.locator("label").filter({ hasText: /^zaščitna očala/ }).click();
  for (const g of ["Speri bireto s titrantom", "Napolni bireto z NaOH", "Izpusti zrak iz konice"]) await klik(g);
  await p.locator('select[aria-label="vzorec"]').selectOption("ocetna");
  await p.locator("label").filter({ hasText: /^pipeto prej speri/ }).click();
  const odcitaj = async () => {
    const v = await p.evaluate(() => (Math.round(document.querySelector("#m")._labBench.reading() / 0.05) * 0.05).toFixed(2).replace(".", ","));
    const inp = p.getByLabel("odčitek birete v mililitrih");
    await inp.fill(v);
    await inp.press("Enter");
  };
  const titriraj = async (ind) => {
    if (await p.evaluate(() => document.querySelector("#m")._labBench.reading() > 25)) await klik("Napolni bireto z NaOH");
    await p.getByRole("button", { name: /^Odpipetiraj/ }).click();
    await p.waitForTimeout(3500);
    await p.locator('[aria-label="indikator"] button').filter({ hasText: ind }).click();
    await klik("Dodaj 2 kapljici indikatorja");
    await odcitaj();
    await p.evaluate(() => { const B = document.querySelector("#m")._labBench; for (let n = 0; !B.endSeen() && n < 2000; n++) B.drop(); });
    await odcitaj();
  };
  const preveri = async (V) => {
    await p.getByLabel(/izračunana koncentracija/).fill(((0.1 * V) / 25).toFixed(4).replace(".", ","));
    await klik("Preveri koncentracijo");
    return dn();
  };
  for (const i of ["metiloranž", "metiloranž", "fenolftalein"]) await titriraj(i);
  assert.match(await txt(".lab-tit-sum"), /Ujemanje \(CH₃COOH, metiloranž\).*Prva titracija \(indikator: fenolftalein\) je pogosto groba/);
  const V0 = (await vrstice()).map((r) => st(r.at(-1)));
  assert.match(await preveri(((V0[0] + V0[1]) / 2) * 1.05), /Račun ne drži: .*\(indikator: metiloranž\)/, "napačen račun: sporočilo o nizu, ki je vpisu najbližji");
  await titriraj("fenolftalein");
  const V = (await vrstice()).map((r) => st(r.at(-1))), mean = (a, b) => (a + b) / 2;
  assert.ok(V[2] > 2 * V[0], `poraba s fenolftaleinom je veliko večja: ${V}`);
  assert.match(await txt(".lab-tit-sum"), /Ujemanje \(CH₃COOH, metiloranž\).*Ujemanje \(CH₃COOH, fenolftalein\)/);
  assert.match(await preveri(mean(V[2], V[3])), /Račun je pravilen: .*\(indikator: fenolftalein\)/);
  const m = await preveri(mean(V[0], V[1]));
  assert.match(m, /Račun je pravilen: .*\(indikator: metiloranž\).*Vzrok: metiloranž pri šibki kislini/);
  assert.match(await preveri(mean(V[0], V[3])), /Račun ne drži: .*\(indikator: fenolftalein\)/);
});

const UTEZI = { 50: [3], 100: [4], 200: [5], 350: [3, 4, 5] };
async function obesi(p, g) {
  await p.getByRole("button", { name: "Snemi vse" }).click();
  await p.evaluate((idx) => { const b = [...document.querySelectorAll(".lab-sil-ut")]; for (const i of idx) b[i].click(); document.querySelector("#m")._labBench.osc.A = 0; }, UTEZI[g] || []);
}
vBrskalniku("AUDIT-295, 306: Hookov zakon po preobremenitvi, nova vzmet in ponovno odprtje; stara potrditev izgine", "lab-hooke", async ({ p, klik, txt, vrstice, racun }) => {
  const meri = async (g) => (await obesi(p, g), await klik("Zapiši meritev"));
  const naklon = async () => naklonSkoziIzhodisce((await vrstice()).filter((r) => r[1] === "mehka").map((r) => [st(r[5]), st(r[3])])) * 100;
  for (const g of [0, 50, 100]) await meri(g);
  assert.match(await racun((await naklon()).toFixed(1)), /^Pravilno/);
  const k0 = await naklon();
  // AUDIT-306: nova meritev spremeni k, zato potrditev s staro vrednostjo izgine; izračun zgoraj ostane
  await meri(200);
  assert.notEqual(await naklon(), k0);
  assert.equal(await p.locator(".lab-racun .lab-why").isHidden(), true, "stara potrditev je skrita");
  assert.match(await txt(".lab-top-calc"), /naklon premice/);
  assert.match(await racun((await naklon()).toFixed(1)), /^Pravilno/);
  // AUDIT-295
  await meri(350);
  assert.match(await txt(".lab-log li:first-child"), /ne šteje pri izračunu k/);
  await meri(0);
  assert.deepEqual((await vrstice()).slice(-2).map((r) => r[1]), ["mehka *", "mehka *"]);
  const k = await naklon();
  assert.match(await racun(k.toFixed(1)), /^Pravilno/);
  assert.match(await racun((k * 0.8).toFixed(1)), /^Ne čisto/);
  assert.match(await txt(".lab-legend"), /mehka, raztegnjena/);
  assert.equal(await p.locator(".lab-graph .lab-fit").count(), 1, "premica le skozi meritve neraztegnjene vzmeti");
  await klik("Zamenjaj z novo vzmetjo");
  await meri(0);
  await meri(100);
  assert.equal((await vrstice()).at(-1)[1], "mehka");
  assert.match(await racun((await naklon()).toFixed(1)), /^Pravilno/);
  // ponovno odprtje: oznake in opomba ostanejo
  await p.evaluate(() => window.mount("lab-hooke"));
  assert.match(await txt(".lab-top-calc"), /Meritve z oznako \* niso v premici/);
  assert.match(await racun((await naklon()).toFixed(1)), /^Pravilno/);
});

vBrskalniku("AUDIT-295: začetni odčitek že raztegnjene vzmeti da pravi k, po ponovnem odprtju pa ne velja več", "lab-hooke", async ({ p, klik, txt, vrstice }) => {
  await obesi(p, 350);
  for (const g of [0, 50, 100]) await obesi(p, g), await klik("Zapiši meritev");
  const V = await vrstice();
  assert.deepEqual(V.map((r) => r[1]), ["mehka", "mehka", "mehka"]);
  const k = await p.evaluate(() => document.querySelector("#m")._labBench.kNom.mehka);
  assert.ok(Math.abs(naklonSkoziIzhodisce(V.map((r) => [st(r[5]), st(r[3])])) * 100 / k - 1) < 0.03);
  await p.evaluate(() => window.mount("lab-hooke")); // na stojalu je nova, neraztegnjena vzmet
  await obesi(p, 100);
  await klik("Zapiši meritev");
  assert.match(await txt(".lab-log li:first-child"), /Najprej zapiši odčitek brez uteži/);
});

vBrskalniku("AUDIT-296: valj na dnu čaše ne pokvari gostote, oznaka ostane po ponovnem odprtju", "lab-vzgon", async ({ p, klik, txt, vrstice }) => {
  const gostota = async () => st((await txt(".lab-top-calc")).match(/≈ ([\d,]+)/)[1]);
  await klik("Naravnaj ničlo silomera");
  await klik("Zapiši meritev");
  for (const c of [2, 5, 8, 11]) await nastavi(p, "dno valja pod gladino", c), await klik("Zapiši meritev");
  const g = await gostota();
  assert.ok(Math.abs(g - 1) <= 0.03, `voda: ${g}`);
  await nastavi(p, "dno valja pod gladino", 13);
  await klik("Zapiši meritev");
  assert.equal((await vrstice()).at(-1)[2], "voda (valj na dnu)");
  assert.equal(await gostota(), g);
  await p.evaluate(() => window.mount("lab-vzgon"));
  assert.equal(await gostota(), g);
  assert.match(await txt(".lab-top-calc"), /Meritve z oznako »valj na dnu« niso v premici/);
  assert.match(await txt(".lab-legend"), /valj na dnu/);
});

vBrskalniku("AUDIT-306: optični disk pri zamaknjenem laserju pove, da odčitka ni", "lab-lom", async ({ p, klik, txt, vrstice }) => {
  await p.locator("label").filter({ hasText: /^laser vklopljen/ }).click();
  await nastavi(p, "zamik laserja od središča", 5);
  await nastavi(p, "vpadni kot α (zasuk diska)", 89);
  const m = await txt(".lab-meters");
  assert.doesNotMatch(m, /popolni odboj|0,0/);
  assert.match(m, /ni odčitka: laser je zamaknjen/);
  await klik("Zapiši meritev");
  assert.deepEqual((await vrstice()).at(-1).slice(3, 5), ["ni odčitka", "ni odčitka"]);
});

vBrskalniku("AUDIT-306: Boylov poskus ne enači naklona s povprečjem pV", null, async ({ p, txt, racun }) => {
  // meritve iz najdbe: povprečje pV 1,02 J, naklon p(1/V) 0,89 J
  await p.evaluate(() => {
    const meas = [[60, 18.3], [30, 35.9], [5, 176.8]].map(([V, p]) => ({ s: 1, ime: "poskus 1", V, p, nestalno: false }));
    localStorage.setItem(window.lab.kljucMeritev("lab-boyle"), JSON.stringify({ v: 1, seed: 5, poskus: 1, meas, rows: meas.map((m) => ({ s: "1", V: String(m.V), p: String(m.p) })) }));
    return window.mount("lab-boyle");
  });
  const c = await txt(".lab-top-calc");
  assert.match(c, /Približno enako vrednost ima naklon/);
  assert.match(c, /vpiši povprečje/);
  assert.match(await racun("1,02"), /^Pravilno/);
});
