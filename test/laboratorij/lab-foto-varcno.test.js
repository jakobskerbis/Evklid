// Gumb »Fotografski prikaz« v varčnem načinu (public/sim/foto.js): kaže, kar je na sliki, slik ne naloži sam, na klik jih.
import test from "node:test";
import assert from "node:assert/strict";
import { playwright, serve, odpri } from "./laboratorij-pomoc.js";

test("AUDIT-389: v varčnem načinu gumb kaže izklopljeno, klik fotografijo naloži", { timeout: 120000 }, async (t) => {
  if (!playwright) return t.skip("Playwright ni nameščen");
  const b = await playwright.chromium.launch().catch(() => null);
  if (!b) return t.skip("Chromium ni nameščen");
  const srv = await serve();
  t.after(async () => { await b.close(); srv.close(); });
  const osnova = `http://127.0.0.1:${srv.address().port}`;
  const zahtevki = [];
  const novo = async (demo, varcno) => {
    const ctx = await b.newContext({ locale: "sl-SI", serviceWorkers: "block" });
    // window.__varcno: varčevanje s podatki v brskalniku, ki ga preizkus lahko vklopi in izklopi
    await ctx.addInitScript((v) => {
      window.__varcno = v;
      Object.defineProperty(Navigator.prototype, "connection", { get: () => ({ saveData: window.__varcno, effectiveType: "4g" }) });
    }, varcno);
    ctx.on("request", (r) => /\/sim\/foto\//.test(r.url()) && zahtevki.push(r.url()));
    zahtevki.length = 0;
    const { p } = await odpri(ctx, osnova, demo);
    const gumb = p.locator(".lab-foto-gumb");
    const stanje = (kaze, fotografija) => p.waitForFunction(([v, f]) => document.querySelector(".lab-foto-gumb")?.getAttribute("aria-pressed") === v && !!document.querySelector("svg.lab-foto-on g.lab-foto image") === f, [String(kaze), fotografija], { timeout: 15000 });
    return { ctx, p, gumb, stanje };
  };

  for (const demo of ["lab-ph", "lab-hitrost"]) {
    const { ctx, p, gumb, stanje } = await novo(demo, true);
    await gumb.waitFor();
    assert.equal(await gumb.getAttribute("aria-pressed"), "false", `${demo}: na sliki je risba, gumb mora kazati izklopljeno`);
    await stanje(false, false);
    assert.deepEqual(zahtevki, [], `${demo}: varčni način slik ne naloži sam`);
    if (demo === "lab-hitrost") {
      await p.getByText(/^Mg \+ HCl/).first().click(); // magnezij uporablja svoj paket slik
      await stanje(false, false);
      assert.deepEqual(zahtevki, []);
    }
    // klik je izrecna želja: fotografija se naloži, naslednji klik jo izklopi
    await gumb.click();
    await stanje(true, true);
    await gumb.click();
    await stanje(false, false);
    // ob naslednjem odprtju varčni način spet velja, tudi če je bil zadnji klik vklop
    await gumb.click();
    await stanje(true, true);
    zahtevki.length = 0;
    await p.reload();
    await p.waitForFunction(() => window.ready);
    await p.evaluate((d) => window.mount(d), demo);
    await gumb.waitFor();
    await stanje(false, false);
    assert.deepEqual(zahtevki, [], `${demo}: po ponovnem odprtju varčni način slik ne naloži sam`);
    await ctx.close();
  }

  // varčni način se vklopi med poskusom: ob naslednjem risanju risba in izklopljen gumb, ob izklopu spet fotografija
  const { ctx, p, stanje } = await novo("lab-hitrost", false);
  await stanje(true, true);
  for (const nacin of [/^Mg \+ HCl/, /^marmor \+ HCl/]) {
    await p.evaluate(() => { window.__varcno = false; });
    await p.getByText(nacin).first().click();
    await stanje(true, true);
    await p.evaluate(() => { window.__varcno = true; });
    await p.getByText(nacin).first().click();
    await stanje(false, false);
  }
  await ctx.close();
});
