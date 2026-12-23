// Vzgon (public/sim/lab-sile.js labVzgon): teža v zraku velja le z ničlo silomera, s katero je izmerjena.
import test from "node:test";
import assert from "node:assert/strict";
import { playwright, serve, odpri, nastavi } from "./laboratorij-pomoc.js";

test("AUDIT-313: po »Naravnaj ničlo« stara teža v zraku ne šteje, tudi po ponovnem odprtju", { timeout: 120000 }, async (t) => {
  let browser = null;
  try {
    if (playwright) browser = await playwright.chromium.launch();
  } catch {}
  if (!browser) return t.skip("Playwright/Chromium ni nameščen");
  const server = await serve();
  t.after(async () => {
    await browser.close();
    server.close();
  });
  const ctx = await browser.newContext({ viewport: { width: 390, height: 844 } });
  const { p, errs } = await odpri(ctx, `http://127.0.0.1:${server.address().port}`, "lab-vzgon");
  const rows = () => p.$$eval(".lab-table tbody tr", (trs) => trs.map((tr) => [...tr.cells].map((c) => c.textContent)));
  const zapisi = async (s) => {
    await nastavi(p, "dno valja pod gladino", s);
    await p.getByRole("button", { name: "Zapiši meritev" }).click();
  };
  const naravnaj = () => p.getByRole("button", { name: "Naravnaj ničlo silomera" }).click();
  // Vzgon iz dveh odčitkov se ujema z ρgV (na natančnost odčitka silomera).
  const prav = (r) => {
    const [Fv, Fa] = r.slice(-2).map((x) => Number(x.replace(",", ".")));
    assert.ok(Math.abs(Fv - Fa) <= 0.06, `vzgon ${Fv} N, ρgV ${Fa} N`);
  };

  await zapisi(-2); // teža v zraku z nenaravnano ničlo
  await naravnaj();
  assert.match(await p.textContent("#m"), /prejšnja meritev v zraku ne velja več/);
  await zapisi(4);
  assert.equal((await rows()).length, 1, "brez nove teže v zraku ni meritve v tekočini");
  await zapisi(-2);
  await zapisi(4);
  prav((await rows()).at(-1));

  // Ponovno odprt poskus: ničla ostane naravnana, teža v zraku velja naprej.
  await p.evaluate(() => window.mount("lab-vzgon"));
  await zapisi(4);
  assert.equal((await rows()).length, 4);
  prav((await rows()).at(-1));
  await naravnaj(); // že naravnana: teža v zraku ostane
  await zapisi(4);
  assert.equal((await rows()).length, 5);

  // Star zapis brez podatka o ničli: teža v zraku se ne obnovi, meritve v tabeli ostanejo.
  await p.evaluate(() => {
    const k = "evklid.lab.meritve.0.lab-vzgon";
    const d = JSON.parse(localStorage.getItem(k));
    delete d.nicla;
    localStorage.setItem(k, JSON.stringify(d));
    return window.mount("lab-vzgon");
  });
  assert.match(await p.textContent("#m"), /nima podatka o ničli silomera/);
  await zapisi(4);
  assert.equal((await rows()).length, 5);
  assert.match(await p.textContent("#m"), /Najprej zapiši silo/);
  assert.deepEqual(errs, []);
});
