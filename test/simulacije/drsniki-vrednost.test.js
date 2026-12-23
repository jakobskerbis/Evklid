// Drsnik kaže vrednost, s katero simulacija računa (najdbe #539): omejena vrednost se zapiše nazaj v drsnik (AUDIT-297),
// izpisani polmer kroga in račun z njim se ujemata, zloženi izseki se dotikajo (AUDIT-298).
import test, { before, after } from "node:test";
import assert from "node:assert/strict";
import { playwright, serve, odpri, nastavi } from "../laboratorij/laboratorij-pomoc.js";

let browser = null, server = null, ctx = null, base = "";
before(async () => {
  try {
    if (playwright) browser = await playwright.chromium.launch();
  } catch {}
  if (!browser) return;
  server = await serve();
  base = `http://127.0.0.1:${server.address().port}`;
  ctx = await browser.newContext({ locale: "sl-SI", viewport: { width: 900, height: 900 }, serviceWorkers: "block" });
});
after(async () => {
  await browser?.close();
  server?.close();
});
const sim = (ime, fn) => test(ime, { timeout: 60000 }, async (t) => {
  if (!browser) return t.skip("Playwright/Chromium ni nameščen");
  await fn();
});
const odpriSim = async (id, opts) => {
  const { p, errs } = await odpri(ctx, base, null);
  await p.evaluate(([id, opts]) => window.mount(id, opts), [id, opts]);
  const drsnik = (l) => p.evaluate((l) => document.querySelector(`#m input[type="range"][aria-label="${l}"]`).valueAsNumber, l);
  // nekateri drsniki narišejo sliko šele v naslednji sličici (fino)
  const daj = async (l, v) => (await nastavi(p, l, v), await p.evaluate(() => new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r)))));
  const besedilo = () => p.evaluate(() => document.querySelector("#m .demo-out, #m .demo-readout, #m").textContent.replace(/\s+/g, " "));
  return { p, errs, drsnik, daj, besedilo };
};

sim("AUDIT-297: Talesov izrek, drsnika vzporednic kažeta uporabljeni vrednosti", async () => {
  const { p, errs, drsnik, daj, besedilo } = await odpriSim("tales");
  const izpis = async () => { const m = (await besedilo()).match(/\|SA\| = (\d+(?:,\d+)?), \|SC\| = (\d+(?:,\d+)?)/); return [m[1], m[2]].map((x) => Number(x.replace(",", "."))); };
  for (const [a, b] of [[["druga vzporednica", 0.3], ["prva vzporednica", 0.8]], [["prva vzporednica", 0.8], ["druga vzporednica", 0.3]]]) {
    for (const [l, v] of [a, b]) {
      await daj(l, v);
      const [sa, sc] = await izpis(), d1 = await drsnik("prva vzporednica"), d2 = await drsnik("druga vzporednica");
      assert.ok(Math.abs(sa - 10 * d1) < 0.011 && Math.abs(sc - 10 * d2) < 0.011, `${l} ${v}: SA ${sa}, SC ${sc}, drsnika ${d1}, ${d2}`);
      assert.ok(d2 - d1 >= 0.05 - 1e-9);
    }
  }
  assert.deepEqual(errs, []);
  await p.close();
});

sim("AUDIT-297: drugi drsniki z omejitvijo (lestev, intervali, ulomki, trak) kažejo uporabljeno vrednost", async () => {
  // [simulacija, možnosti, drsnik in vrednost, ki presega mejo, drsnik, ki ga preberemo, pričakovano]
  for (const [id, opts, koraki, l, v] of [
    ["pitagora-uporaba", {}, [["dolžina lestve", 5], ["razdalja od stene", 7]], "razdalja od stene", 4.9],
    ["pitagora-uporaba", {}, [["dolžina lestve", 5], ["razdalja od stene", 4.5], ["dolžina lestve", 3]], "razdalja od stene", 2.9],
    ["neenacba", { mode: "intervali" }, [["A do", 0], ["A od", 5]], "A do", 5],
    ["neenacba", { mode: "intervali" }, [["B od", 2], ["B do", -6]], "B do", 2],
    ["ulomki-primerjava", {}, [["prvi imenovalec", 7], ["prvi števec", 11]], "prvi števec", 7],
    ["ulomki-primerjava", {}, [["drugi imenovalec", 12], ["drugi števec", 9], ["drugi imenovalec", 8]], "drugi števec", 8],
    ["trak", { mode: "ulomek" }, [["imenovalec", 8], ["števec", 10]], "števec", 8],
    ["trak", { mode: "ulomek" }, [["števec", 5], ["imenovalec", 3]], "števec", 3],
  ]) {
    const { p, errs, drsnik, daj } = await odpriSim(id, opts);
    for (const [x, y] of koraki) await daj(x, y);
    assert.equal(await drsnik(l), v, `${id}: ${l}`);
    assert.deepEqual(errs, []);
    await p.close();
  }
});

sim("AUDIT-298: ploščina kroga, izpisani polmer in izračun se ujemata pri vsaki legi drsnika", async () => {
  const { p, errs, daj } = await odpriSim("krog-ploscina");
  assert.equal(await p.evaluate(() => document.querySelector('#m input[aria-label="polmer"]').step), "0.0001");
  for (const v of [1, 1.045, 1.2345, 2.005, 2.0333, 2.0667, 2.4951, 2.5]) {
    await daj("polmer", v);
    const o = await p.evaluate(() => ({ t: document.querySelector("#m").textContent, d: document.querySelector('#m input[aria-label="polmer"]').parentElement.querySelector("output").textContent }));
    const m = o.t.replace(/\{,\}/g, ",").match(/\\pi\\cdot ([\d,]+)\^2 \\approx ([\d,]+)/), st = (x) => Number(x.replace(",", "."));
    assert.ok(m, o.t.slice(-400));
    assert.equal(st(m[2]), Number((Math.PI * st(m[1]) ** 2).toFixed(2)), `v = ${v}: π·${m[1]}² ≈ ${m[2]}`);
    assert.equal(st(o.d.replace(/\s*cm/, "")), st(m[1]), "drsnik kaže isti polmer kot enačba");
  }
  // zloženi izseki se dotikajo: desni rob izseka k in levi rob izseka k+1 sta ista daljica (vrh in točka na loku)
  await daj("polmer", 2.5);
  await daj("število izsekov", 4);
  await daj("zloži", 1);
  const T = await p.evaluate(() => [...document.querySelectorAll("#m svg path.shape")].map((x) => x.getAttribute("d").match(/-?[\d.]+(?:e-?\d+)?/g).map(Number)).map((a) => [[a[0], a[1]], [a[2], a[3]], [a[9], a[10]]]));
  assert.equal(T.length, 4);
  const blizu = (a, b) => Math.hypot(a[0] - b[0], a[1] - b[1]) < 1e-6;
  for (let i = 1; i < 4; i++) assert.ok(T[i - 1].slice(1).some((q) => blizu(q, T[i][0])) && T[i].slice(1).some((q) => blizu(q, T[i - 1][0])), `izseka ${i} in ${i + 1} se dotikata po stranici`);
  assert.deepEqual(errs, []);
  await p.close();
});

sim("AUDIT-298: krog in točka, premer je dvakratnik izpisanega polmera", async () => {
  const { p, errs, daj, besedilo } = await odpriSim("krog");
  const [od, dO] = await p.evaluate(() => { const i = document.querySelector('#m input[aria-label="polmer r"]'); return [+i.min, +i.max]; });
  for (const f of [0.01, 0.123, 0.4567, 0.99]) {
    await daj("polmer r", od + f * (dO - od));
    const m = (await besedilo()).match(/r = ([\d,]+) cm, premer d = 2r = ([\d,]+) cm/).slice(1).map((x) => Number(x.replace(",", ".")));
    assert.ok(Math.abs(2 * m[0] - m[1]) < 1e-9, `r = ${m[0]}, d = ${m[1]}`);
  }
  assert.deepEqual(errs, []);
  await p.close();
});
