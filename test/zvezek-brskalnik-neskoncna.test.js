// Zvezek v pravem brskalniku (Chromium), neskončna tabla (pomočnik test/zvezek-pomoc-brskalnik.js): stikalo in izbira
// velikosti, izris in kamera, rast ob robu, kolesce in tipke, raven podrobnosti, predmeti, sličica, tisk in slika.
import test from "node:test";
import assert from "node:assert/strict";
import SL from "../public/zvezek/sl.js";
import { izZapisa, polmer } from "../public/zvezek/poteza.js";
import { chromium, opts, A, withServer, odpri, naJaz, poteza, crta, poteze, streznik, pripomocek, dotikPrstov } from "./zvezek-pomoc-brskalnik.js";

test.after(() => chromium?.close());

// Neskončna tabla (načrt neskoncna-tabla-nacrt.md, korak 2): stikalo v nastavitvah zvezka (na tej napravi, privzeto
// izklopljeno) ponudi neskončno tablo pri izbiri velikosti nove strani in zvezka; izklopljeno jo skrije, obstoječa
// tabla pa se odpre in deluje naprej.
test("neskončna tabla, korak 2: stikalo v nastavitvah; izklopljeno brez možnosti, vklopljeno 7 velikosti in nova tabla", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Stikalo", predloga: "karo" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const vZvezek = async () => {
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
    };
    const formati = async (izbira) => {
      const v = await p.locator(`${izbira} input[name=format]`).evaluateAll((els) => els.map((e) => e.value));
      await p.locator(`${izbira} [data-zv-preklici]`).click();
      await p.locator("dialog.zv-okence").waitFor({ state: "detached" });
      return v;
    };
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      // privzeto izklopljeno: 6 velikosti v novem zvezku in na novi strani
      await p.locator("[data-zv-nov]").click();
      assert.deepEqual(await formati(".zv-okence"), ["a4", "a4l", "a5", "a5l", "siroka", "tabla"]);
      await vZvezek();
      await p.locator("[data-zv-nova-papir]").click();
      assert.equal(await p.locator(".zv-nova-stran input[value=neskoncna]").count(), 0);
      await formati(".zv-nova-stran");
      // vklop v nastavitvah zvezka: stikalo, opis in sporočilo
      await p.locator("[data-nastavitve]").click();
      const st = p.locator('dialog.zv-okence input[name="neskoncna"]');
      assert.equal(await st.isChecked(), false, "privzeto izklopljeno");
      assert.equal(await p.locator("#zv-neskoncna-opis").innerText(), SL["zv.infinite.hint"]);
      await st.check();
      await p.locator('dialog.zv-okence button[type="submit"]').click();
      await p.locator("#toast", { hasText: SL["zv.infinite.on"] }).waitFor();
      assert.equal(await p.evaluate(() => localStorage.getItem("evklid.zvezek.neskoncna")), "1");
      // nova stran: 7 velikosti, izbrana neskončna tabla se ustvari na strežniku z začetnim obsegom
      await p.locator("[data-zv-nova-papir]").click();
      assert.deepEqual(await p.locator(".zv-nova-stran input[name=format]").evaluateAll((els) => els.map((e) => e.value)), ["a4", "a4l", "a5", "a5l", "siroka", "tabla", "neskoncna"]);
      assert.equal(await p.locator('.zv-nova-stran label:has(input[value="neskoncna"])').innerText().then((s) => s.includes(SL["zv.format.neskoncna"]) && s.includes(SL["zv.format.neskoncnaOpis"])), true);
      await p.locator('.zv-nova-stran label:has(input[value="neskoncna"])').click();
      await p.locator(".zv-nova-stran button[type=submit]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 2);
      let s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani.map((x) => x.format), ["a4", "neskoncna"]);
      assert.deepEqual(s.strani[1].vsebina.ob, [0, 0, 3200, 2400]);
      // nov zvezek ponudi neskončno tablo tudi v knjižnici
      await p.locator(".zv-nazaj").click();
      await p.locator("[data-zv-nov]").click();
      assert.equal(await p.locator(".zv-okence input[value=neskoncna]").count(), 1);
      await p.locator(".zv-okence input[name=naslov]").fill("Tabla");
      await p.locator('.zv-okence label:has(input[value="neskoncna"])').click();
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      const zvezki = await p.evaluate(async (sid) => (await (await fetch(`/api/students/${sid}/zvezek`)).json()).zvezki, a.sid);
      const z2 = zvezki.find((x) => x.naslov === "Tabla");
      s = await streznik(p, a.sid, z2.id);
      assert.deepEqual(s.strani.map((x) => x.format), ["neskoncna"]);
      // izklop: možnosti ni več (na tabli nova stran privzeto A4), obstoječa tabla se odpre in na njej se piše
      await p.locator("[data-nastavitve]").click();
      await p.locator('dialog.zv-okence input[name="neskoncna"]').uncheck();
      await p.locator('dialog.zv-okence button[type="submit"]').click();
      await p.locator("#toast", { hasText: SL["zv.infinite.off"] }).waitFor();
      assert.equal(await p.evaluate(() => localStorage.getItem("evklid.zvezek.neskoncna")), null);
      await p.locator("[data-zv-nova-papir]").click();
      assert.equal(await p.locator(".zv-nova-stran input[value=neskoncna]").count(), 0);
      assert.equal(await p.locator(".zv-nova-stran input[name=format]:checked").getAttribute("value"), "a4");
      await formati(".zv-nova-stran");
      await p.reload();
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z2.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await poteza(p, crta([1500, 1150], [1700, 1200]), { id: 21 });
      await p.waitForFunction(async ([sid, zid]) => (await (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json()).strani[0].vsebina.poteze.length === 1, [a.sid, z2.id]);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});
