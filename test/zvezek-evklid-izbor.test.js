// Zvezek 2 (bere in računa) v pravem brskalniku (Chromium, iPad 820 × 1180 s pisalom), dejanja na izboru z lasom
// (pomočnik test/zvezek-pomoc-evklid.js):
// - laso okoli zapisa → okence »Izračunaj« / »Nariši graf« → en klic branja (POST calc/read, model zamenjan s ponaredkom)
//   → plošča s popravljivim prepisom in predogledom → »Zapiši rezultat« doda zelen rezultat ob zapis;
// - Razveljavi in Ponovi veljata tudi za Evklidov zapis; predmet gre na strežnik kot zapis (vnos), ne slika;
// - kot na papirju: graf na karu brez okvirja, radirka briše tudi Evklidov zapis (rezultat ob dotiku, graf ob drgnjenju,
//   ne pa ob brisanju učenčeve oznake v grafu);
// - dotik predmeta z lasom odpre prepis: popravek v graf (zelena krivulja), odstrani;
// - po ponovnem nalaganju se predmeti izračunajo in izrišejo znova;
// - preveri korak in izpeljavo, namig, vprašaj inštruktorja, kopiraj, pretvori, oznake in povezave.
import test from "node:test";
import assert from "node:assert/strict";
import SL from "../public/zvezek/sl.js";
import { chromium, opts, A, withServer, odpri, vZvezek, poteza, crta, elipsa, napisiRacun, streznik, zelenihTock, posnetek } from "./zvezek-pomoc-evklid.js";

test.after(() => chromium?.close());

test("Zvezek 2: laso → branje → popravljiv prepis → zelen rezultat; razveljavi; graf; ponovno nalaganje", opts, async () => {
  await withServer(["2+3*4"], async ({ base, signup, slike }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Matematika" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), "4");

      // Laso okoli zapisa: okence z »Izračunaj« in »Nariši graf«.
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), "4", "laso ni poteza");
      await p.locator(".zv-izbor-okence").waitFor({ state: "visible" });
      await posnetek(p, "1-izbor");
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();

      // Plošča: prebran zapis v polju, predogled z rezultatom.
      const polje = p.locator(".zv-prepis input");
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "2+3*4", null, { timeout: 15000 });
      await p.waitForFunction(() => /14/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(slike.length, 1, "en klic branja");
      assert.ok(slike[0].dolzina > 500 && slike[0].comma === true);
      await posnetek(p, "2-prepis");
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.locator('.zv-predmet[data-vrsta="racun"]').waitFor({ state: "visible", timeout: 15000 });
      await p.waitForFunction(() => /14/.test(document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || ""));
      const barva = await p.evaluate(() => getComputedStyle(document.querySelector('.zv-predmet[data-vrsta="racun"]')).color);
      assert.equal(barva, "rgb(30, 127, 79)", "Evklidov zapis je zelen");
      // Na karu vsak znak v svojem kvadratku: robovi celic na navpičnih črtah, vrstica med vodoravnima črtama.
      const celice = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const el = document.querySelector('.zv-predmet[data-vrsta="racun"]');
        return {
          razred: el.classList.contains("zv-celice"),
          celice: [...el.querySelectorAll(".zv-c")].map((c) => {
            const b = c.getBoundingClientRect();
            return { z: c.textContent, x0: (b.left - r.left) / ks + kx, x1: (b.right - r.left) / ks + kx, y0: (b.top - r.top) / ks + ky, y1: (b.bottom - r.top) / ks + ky };
          }),
        };
      });
      assert.ok(celice.razred, "zapis po kvadratkih");
      assert.deepEqual(celice.celice.map((c) => c.z), ["=", "1", "4"]);
      const naCrti = (v) => Math.abs(v / 20 - Math.round(v / 20)) < 0.02;
      for (const c of celice.celice) assert.ok([c.x0, c.x1, c.y0, c.y1].every(naCrti), `celica »${c.z}« na karu ${JSON.stringify(c)}`);
      // Rezultat je desno od zapisa, na isti višini.
      const [bRez, bOder] = await p.evaluate(() => [document.querySelector('.zv-predmet[data-vrsta="racun"]').getBoundingClientRect().toJSON(), document.querySelector(".zv-oder").dataset.kamera]);
      const [kx, ky, ks] = bOder.split(",").map(Number);
      assert.ok(bRez.left > (182 - kx) * ks, "desno od zapisa");
      assert.equal(await p.locator('[data-orodje="pero"]').getAttribute("aria-pressed"), "true", "po zapisu spet pero");
      await posnetek(p, "3-rezultat");

      // Na strežniku je zapis (vnos), ne slika.
      let s = await streznik(p, a.sid, z.id);
      const pr = s.strani[0].vsebina.predmeti;
      assert.equal(pr.length, 1);
      assert.equal(pr[0].vrsta, "racun");
      assert.equal(pr[0].vnos, "2+3*4");
      assert.equal(pr[0].c, 1);
      assert.ok(!JSON.stringify(pr).includes("data:image"));

      // Razveljavi in Ponovi.
      await p.locator("[data-razveljavi]").click();
      assert.equal(await p.locator(".zv-predmet").count(), 0);
      await p.locator("[data-ponovi]").click();
      await p.locator('.zv-predmet[data-vrsta="racun"]').waitFor({ state: "visible" });

      // Radirka: brisanje v vrstici nad rezultatom ga ne zbriše, dotik rezultata ga (kot na papirju); Razveljavi ga vrne.
      const rez = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const b = document.querySelector('.zv-predmet[data-vrsta="racun"]').getBoundingClientRect();
        return { x: (b.left + b.width / 2 - r.left) / ks + kx, y: (b.top + b.height / 2 - r.top) / ks + ky, h: b.height / ks };
      });
      await p.locator('[data-orodje="radirka"]').click();
      await poteza(p, [[rez.x - 10, rez.y - rez.h / 2 - 22], [rez.x + 10, rez.y - rez.h / 2 - 22]]);
      assert.equal(await p.locator('.zv-predmet[data-vrsta="racun"]').count(), 1, "vrstica nad rezultatom");
      await poteza(p, [[rez.x, rez.y], [rez.x + 2, rez.y]]);
      await p.waitForFunction(() => !document.querySelector('.zv-predmet[data-vrsta="racun"]'));
      await p.locator("[data-razveljavi]").click();
      await p.locator('.zv-predmet[data-vrsta="racun"]').waitFor({ state: "visible" });

      // Skrij Evklida (samopreverjanje): zapis se ne vidi, radirka ga ne zbriše; ponovni dotik ga pokaže.
      await p.locator("[data-evklid]").click();
      assert.equal(await p.locator("[data-evklid]").getAttribute("aria-pressed"), "true");
      assert.equal(await p.locator('.zv-predmet[data-vrsta="racun"]').isVisible(), false, "skrit zapis");
      await poteza(p, [[rez.x, rez.y], [rez.x + 2, rez.y]]);
      assert.equal(await p.locator('.zv-predmet[data-vrsta="racun"]').count(), 1, "radirka skritega ne zbriše");
      await p.locator("[data-evklid]").click();
      await p.locator('.zv-predmet[data-vrsta="racun"]').waitFor({ state: "visible" });

      // Dotik predmeta z lasom: prepis za urejanje; popravek v graf.
      await p.locator('[data-orodje="laso"]').click();
      const sredina = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const b = document.querySelector('.zv-predmet[data-vrsta="racun"]').getBoundingClientRect();
        return [(b.left + b.width / 2 - r.left) / ks + kx, (b.top + b.height / 2 - r.top) / ks + ky];
      });
      await poteza(p, [sredina, [sredina[0] + 1, sredina[1]]]);
      await p.locator(".zv-prepis").waitFor({ state: "visible" });
      assert.equal(await polje.inputValue(), "2+3*4");
      assert.equal(await p.locator('.zv-prepis [data-dejanje="odstrani"]').count(), 1);
      await polje.fill("x^2-5x+6=0");
      await p.waitForFunction(() => /x_\{?1|x1|x₁|2/.test(document.querySelector(".zv-prepis-rez")?.textContent || "") && !document.querySelector('.zv-prepis [data-dejanje="graf"]').disabled, null, { timeout: 15000 });
      await posnetek(p, "4-urejanje");
      await p.locator('.zv-prepis [data-dejanje="graf"]').click();
      await p.locator('.zv-predmet[data-vrsta="graf"] canvas').waitFor({ timeout: 20000 });
      assert.equal(await p.locator('.zv-predmet[data-vrsta="racun"]').count(), 0, "račun je zamenjan z grafom");
      assert.ok((await zelenihTock(p, '.zv-predmet[data-vrsta="graf"] canvas')) > 200, "zelena krivulja");
      await posnetek(p, "5-graf");
      // Razveljavi zamenjavo vrne račun, Ponovi spet graf.
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => /14/.test(document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || ""));
      assert.equal(await p.locator('.zv-predmet[data-vrsta="graf"]').count(), 0);
      await p.locator("[data-ponovi]").click();
      await p.locator('.zv-predmet[data-vrsta="graf"] canvas').waitFor({ timeout: 20000 });
      s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani[0].vsebina.predmeti.map((x) => [x.vrsta, x.vnos]), [["graf", "x^2-5x+6=0"]]);
      // Graf leži na karu strani (kot narisan v zvezek): kot na presečišču kara, brez okvirja.
      const gp = s.strani[0].vsebina.predmeti[0];
      assert.ok(gp.x % 20 === 0 && gp.y % 20 === 0, `graf na karu (${gp.x}, ${gp.y})`);
      assert.equal(await p.evaluate(() => getComputedStyle(document.querySelector('.zv-predmet[data-vrsta="graf"]')).borderTopWidth), "0px", "brez okvirja");

      // Ponovno nalaganje: predmet se izriše znova iz zapisa.
      await p.reload();
      await p.waitForFunction(() => !document.documentElement.hasAttribute("data-zacetek"), null, { timeout: 60000 });
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator('.zv-predmet[data-vrsta="graf"] canvas').waitFor({ timeout: 20000 });
      assert.ok((await zelenihTock(p, '.zv-predmet[data-vrsta="graf"] canvas')) > 200);

      // Radirka: dotik ob robu grafa ga ne zbriše, drgnjenje po njem ga (kot na papirju); Razveljavi ga vrne.
      const okvirGrafa = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const b = document.querySelector('.zv-predmet[data-vrsta="graf"]').getBoundingClientRect();
        return { x0: (b.left - r.left) / ks + kx, y0: (b.top - r.top) / ks + ky, x1: (b.right - r.left) / ks + kx, y1: (b.bottom - r.top) / ks + ky };
      });
      const gy = (okvirGrafa.y0 + okvirGrafa.y1) / 2;
      // učenčeva oznaka v grafu: radirka jo zbriše, graf ostane
      await p.locator('[data-orodje="pero"]').click();
      const oznaka = [];
      for (let k = 0; k <= 20; k++) oznaka.push([okvirGrafa.x0 + 60 + k * 6, okvirGrafa.y0 + 30]);
      await poteza(p, oznaka);
      const prej = Number(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze));
      await p.locator('[data-orodje="radirka"]').click();
      await poteza(p, oznaka);
      assert.equal(Number(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze)), prej - 1, "oznaka zbrisana");
      assert.equal(await p.locator('.zv-predmet[data-vrsta="graf"]').count(), 1, "brisanje oznake ne zbriše grafa");
      await poteza(p, [[okvirGrafa.x0 + 4, gy], [okvirGrafa.x0 + 14, gy]]);
      assert.equal(await p.locator('.zv-predmet[data-vrsta="graf"]').count(), 1, "kratek dotik ne zbriše grafa");
      const drgni = [];
      for (let k = 0; k <= 12; k++) drgni.push([okvirGrafa.x0 + 40 + (k % 2) * 60, gy + k * 3]);
      await poteza(p, drgni);
      await p.waitForFunction(() => !document.querySelector('.zv-predmet[data-vrsta="graf"]'));
      await p.locator("[data-razveljavi]").click();
      await p.locator('.zv-predmet[data-vrsta="graf"] canvas').waitFor({ timeout: 20000 });

      // Odstrani.
      await p.locator('[data-orodje="laso"]').click();
      const g = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const b = document.querySelector('.zv-predmet[data-vrsta="graf"]').getBoundingClientRect();
        return [(b.left + b.width / 2 - r.left) / ks + kx, (b.top + b.height / 2 - r.top) / ks + ky];
      });
      await poteza(p, [g, [g[0] + 1, g[1]]]);
      await p.locator('.zv-prepis [data-dejanje="odstrani"]').click();
      assert.equal(await p.locator(".zv-predmet").count(), 0);
      s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani[0].vsebina.predmeti, []);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: krog, narisan s peresom, ob dotiku postane laso (izbor brez kroga, razveljavi ga vrne)", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Krog" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    const potez = () => p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      // krog s peresom okoli zapisa je navadna poteza
      await poteza(p, elipsa(141, 215, 75, 40));
      assert.equal(await potez(), "5");
      assert.equal(await p.locator(".zv-izbor-okence").isVisible(), false);
      // dotik peresa daleč od kroga je pika
      await poteza(p, [[400, 600]]);
      assert.equal(await potez(), "6");
      await p.locator("[data-razveljavi]").click();
      assert.equal(await potez(), "5");
      await posnetek(p, "6-krog");
      // dotik peresa na krog: krog izgine, zapis v njem je izbran (okence Izračunaj / Nariši graf)
      await poteza(p, [[216, 215]]);
      await p.locator(".zv-izbor-okence").waitFor({ state: "visible" });
      await posnetek(p, "7-krog-laso");
      assert.equal(await potez(), "4");
      // razveljavi vrne krog
      await p.locator("[data-razveljavi]").click();
      assert.equal(await potez(), "5");
      // pero v izboru piše naprej (vlek izbora le z lasom, funkcija 1)
      await poteza(p, [[216, 215]]);
      await p.locator(".zv-izbor-okence").waitFor({ state: "visible" });
      await poteza(p, crta([120, 205], [160, 205]));
      assert.equal(await potez(), "5", "poteza peresa v izboru je zapis");
      assert.equal(await p.locator(".zv-izbor-okence").isVisible(), false);
      await p.locator("[data-razveljavi]").click();
      await p.locator("[data-razveljavi]").click();
      assert.equal(await potez(), "5", "krog spet tu");
      // izbor s krogom ostane ob izbiri lasa in se z njim premakne
      await poteza(p, [[216, 215]]);
      await p.locator(".zv-izbor-okence").waitFor({ state: "visible" });
      await p.locator('[data-orodje="laso"]').click();
      assert.equal(await p.locator(".zv-izbor-okence").isVisible(), true, "laso obdrži izbor");
      const prej = await p.evaluate(() => document.querySelector(".zv-izbor-okence").getBoundingClientRect().y);
      // dovolj daleč, da je premik viden, tudi če okence (višje od izbora) skoči z vrha pod izbor ali obratno
      await poteza(p, crta([141, 215], [141, 615], 12));
      await p.locator(".zv-izbor-okence").waitFor({ state: "visible" });
      const potem = await p.evaluate(() => document.querySelector(".zv-izbor-okence").getBoundingClientRect().y);
      assert.ok(potem - prej > 50, `izbor premaknjen (${prej} → ${potem})`);
      assert.equal(await potez(), "4");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Preveri korak (dve vrstici → kljukica ali križec, le zanesljiva sodba)", opts, async () => {
  await withServer(["2x+3=7", "2x+3=7"], async ({ base, signup, slike }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Korak" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p, 100, 200);
      await napisiRacun(p, 100, 260);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 245, 80, 70));
      await p.locator('.zv-izbor-okence [data-namen="korak"]').click();
      const prej = p.locator('.zv-korak-plosca [data-polje="0"]');
      const potem = p.locator('.zv-korak-plosca [data-polje="1"]');
      await p.waitForFunction(() => document.querySelector('.zv-korak-plosca [data-polje="1"]')?.value === "2x+3=7", null, { timeout: 15000 });
      assert.equal(slike.length, 2, "dve vrstici, dve branji");
      const gumb = p.locator('.zv-korak-plosca [data-dejanje="korak"]');
      // nezanesljivo: brez sodbe se ne da zapisati
      await potem.fill("y=2");
      await p.waitForFunction(() => document.querySelector(".zv-korak-sodba")?.textContent && !document.querySelector(".zv-korak-sodba").dataset.sodba, null, { timeout: 15000 });
      assert.equal(await gumb.isDisabled(), true);
      await potem.fill("x=3");
      await p.waitForFunction(() => document.querySelector(".zv-korak-sodba")?.dataset.sodba === "narobe", null, { timeout: 15000 });
      await potem.fill("2x=4");
      await p.waitForFunction(() => document.querySelector(".zv-korak-sodba")?.dataset.sodba === "prav", null, { timeout: 15000 });
      assert.equal(await prej.inputValue(), "2x+3=7");
      await gumb.click();
      const el = p.locator('.zv-predmet[data-vrsta="korak"]');
      await el.waitFor({ state: "visible", timeout: 15000 });
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="korak"]')?.dataset.sodba === "prav", null, { timeout: 15000 });
      assert.equal((await el.textContent()).trim(), "✓");
      await posnetek(p, "8-korak");
      // korak ostane po ponovnem nalaganju (strežnik ga sprejme)
      const shranjeno = await streznik(p, a.sid, z.id);
      const k = shranjeno.strani[0].vsebina.predmeti.find((x) => x.vrsta === "korak");
      assert.equal(k?.pred, "2x+3=7");
      assert.equal(k?.vnos, "2x=4");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Preveri izpeljavo (tri vrstice → ocena ob vsaki, en korak zgodovine)", opts, async () => {
  await withServer(["2x+3=7", "2x=4", "x=3"], async ({ base, signup, slike }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Izpeljava" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p, 100, 200);
      await napisiRacun(p, 100, 260);
      await napisiRacun(p, 100, 320);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 275, 85, 105));
      await p.locator('.zv-izbor-okence [data-namen="korak"]').click();
      await p.locator(".zv-izpeljava").waitFor({ timeout: 15000 });
      await p.waitForFunction(() => document.querySelector('.zv-izpeljava [data-polje="2"]')?.value === "x=3", null, { timeout: 15000 });
      assert.equal(slike.length, 3, "tri vrstice, tri branja");
      await p.waitForFunction(() => [...document.querySelectorAll(".zv-izpeljava .zv-korak-sodba")].map((e) => e.dataset.sodba).join() === "prav,narobe", null, { timeout: 15000 });
      await posnetek(p, "9-izpeljava-plosca");
      await p.locator('.zv-izpeljava [data-dejanje="korak"]').click();
      await p.waitForFunction(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="korak"]')].map((e) => e.dataset.sodba).sort().join() === "narobe,prav", null, { timeout: 15000 });
      await posnetek(p, "9-izpeljava");
      // kartice iz napak (ideja 19): napačni korak gre v ponavljanje, pravilni ne
      await p.locator("#toast", { hasText: "kartic" }).waitFor({ timeout: 15000 });
      await posnetek(p, "24-kartice-iz-napak");
      const kartice = await p.evaluate(async (sid) => (await (await fetch(`/api/students/${sid}/flashcards`)).json()).cards, a.sid);
      assert.equal(kartice.length, 1, JSON.stringify(kartice));
      assert.equal(kartice[0].source, "zvezek");
      assert.equal(kartice[0].topic, "Zvezek", "sklop brez imena zvezka (flashcards.topic ni šifriran; pregled #1401)");
      assert.match(kartice[0].front, /`2x=4` ⇒ `x=3`/);
      assert.match(kartice[0].back, /ni pravilen.*Poišči napako/);
      // obe oceni sta en korak zgodovine
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => !document.querySelector('.zv-predmet[data-vrsta="korak"]'), null, { timeout: 15000 });
      await p.locator("[data-ponovi]").click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="korak"]').length === 2, null, { timeout: 15000 });
      const shranjeno = await streznik(p, a.sid, z.id);
      const k = shranjeno.strani[0].vsebina.predmeti.filter((x) => x.vrsta === "korak").map((x) => `${x.pred}→${x.vnos}`);
      assert.deepEqual(k.sort(), ["2x+3=7→2x=4", "2x=4→x=3"]);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Namig v robu (obkroženo → zelen namig ob zapisu, shrani se)", opts, async () => {
  const besedilo = "Na obeh straneh enačbe najprej odštej 3, nato deli z 2.";
  await withServer(
    [],
    async ({ base, signup }) => {
      const a = await signup(A);
      const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Namig" } })).body.zvezek;
      const { ctx, p, napake } = await odpri(base, a);
      try {
        await vZvezek(p);
        await p.locator(`[data-zv-odpri="${z.id}"]`).click();
        await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
        await napisiRacun(p, 100, 200);
        await p.locator('[data-orodje="laso"]').click();
        await poteza(p, elipsa(126, 215, 60, 40));
        await p.locator('.zv-izbor-okence [data-namen="namig"]').click();
        const el = p.locator('.zv-predmet[data-vrsta="namig"]');
        await el.waitFor({ state: "visible", timeout: 15000 });
        assert.equal((await el.textContent()).trim(), besedilo);
        await posnetek(p, "10-namig");
        const shranjeno = await streznik(p, a.sid, z.id);
        const n = shranjeno.strani[0].vsebina.predmeti.find((x) => x.vrsta === "namig");
        assert.equal(n?.vnos, besedilo);
        assert.ok(n.x > 150 && n.w >= 160, "desno od zapisa, v robu");
        assert.deepEqual(napake, []);
      } finally {
        await ctx.close();
      }
    },
    { namigi: [besedilo] },
  );
});

test("Zvezek: Preveri črkovanje (ideja 48): napačna beseda rdeče podčrtana s popravkom; ko jo učenec popravi ali zbriše, oznaka izgine", opts, async () => {
  const odgovor = { popravki: [{ n: 2, popravek: "enačba" }] };
  const drugi = { popravki: [{ n: 3, popravek: "šola" }] };
  await withServer(
    [],
    async ({ base, signup }) => {
      const a = await signup(A);
      const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Črkovanje", predloga: "crte" } })).body.zvezek;
      const { ctx, p, napake } = await odpri(base, a);
      try {
        await vZvezek(p);
        await p.locator(`[data-zv-odpri="${z.id}"]`).click();
        await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
        // dve »besedi« iz črk (lok na črko), med njima presledek
        const crka = (x, y) => Array.from({ length: 9 }, (_, k) => [x + k * 1.2, y - 14 * Math.abs(Math.cos((Math.PI * k) / 8))]);
        // dve vrstici: »bese bese« in »bese«
        for (const x of [100, 114, 128, 160, 174, 188, 202]) await poteza(p, crka(x, 208));
        for (const x of [100, 114, 128]) await poteza(p, crka(x, 238));
        const preveri = async () => {
          await p.locator('[data-orodje="laso"]').click();
          await poteza(p, elipsa(155, 222, 90, 45));
          await p.locator('.zv-izbor-okence [data-namen="crkovanje"]').click();
        };
        await preveri();
        await p.locator("#toast", { hasText: SL["zv.spell.found"].replace("{seznam}", "enačba") }).waitFor({ timeout: 15000 });
        assert.equal(odgovor.besed, 3, "tri besede na sliki");
        assert.equal(await p.locator(".zv-oder").getAttribute("data-crkovanje"), "enačba");
        // oznaka ni del strani: na strežniku ni predmeta
        assert.equal((await streznik(p, a.sid, z.id)).strani[0].vsebina.predmeti?.length || 0, 0);
        await posnetek(p, "78-crkovanje");
        // učenec besedo popravi z novo potezo (strešica nad besedo): oznaka izgine
        await p.locator('[data-orodje="pero"]').click();
        await poteza(p, [[176, 186], [180, 190], [184, 186]], { id: 8 });
        await p.waitForFunction(() => document.querySelector(".zv-oder").dataset.crkovanje === "");
        // nova poteza drugje (pod vrsticami) oznake ne pobriše; zbrisana beseda jo
        await preveri();
        await p.locator("#toast", { hasText: SL["zv.spell.found"].replace("{seznam}", "šola") }).waitFor({ timeout: 15000 });
        await p.locator('[data-orodje="pero"]').click();
        await poteza(p, [[300, 320], [340, 320]], { id: 10 });
        await p.waitForTimeout(200);
        assert.equal(drugi.besed, 3, "strešica je del besede, ne svoja beseda");
        assert.equal(await p.locator(".zv-oder").getAttribute("data-crkovanje"), "šola");
        await p.locator('[data-orodje="radirka"]').click();
        await poteza(p, Array.from({ length: 24 }, (_, k) => [95 + k * 2, 230]), { id: 9 });
        await p.waitForFunction(() => document.querySelector(".zv-oder").dataset.crkovanje === "");
        assert.deepEqual(napake, []);
      } finally {
        await ctx.close();
      }
    },
    { crkovanja: [odgovor, drugi] },
  );
});


test("Zvezek: Preveri črkovanje: beseda, popravljena med čakanjem na odgovor, ni podčrtana (AUDIT-305)", opts, async () => {
  const odgovor = { popravki: [{ n: 2, popravek: "enačba" }, { n: 3, popravek: "šola" }], zamik: 2500 };
  await withServer(
    [],
    async ({ base, signup }) => {
      const a = await signup(A);
      const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Črkovanje", predloga: "crte" } })).body.zvezek;
      const { ctx, p, napake } = await odpri(base, a);
      try {
        await vZvezek(p);
        await p.locator(`[data-zv-odpri="${z.id}"]`).click();
        await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
        const crka = (x, y) => Array.from({ length: 9 }, (_, k) => [x + k * 1.2, y - 14 * Math.abs(Math.cos((Math.PI * k) / 8))]);
        for (const x of [100, 114, 128, 160, 174, 188, 202]) await poteza(p, crka(x, 208));
        for (const x of [100, 114, 128]) await poteza(p, crka(x, 238));
        await p.locator('[data-orodje="laso"]').click();
        await poteza(p, elipsa(155, 222, 90, 45));
        await p.locator('.zv-izbor-okence [data-namen="crkovanje"]').click();
        await p.locator("#toast", { hasText: SL["zv.spell.wait"] }).waitFor({ timeout: 10000 });
        // med čakanjem strešica nad 2. besedo
        await p.locator('[data-orodje="pero"]').click();
        await poteza(p, [[176, 186], [180, 190], [184, 186]], { id: 8 });
        // obvestilo našteje le besedo, ki je še označena (ostanek AUDIT-305, #934 komentar 8021160204)
        await p.locator("#toast", { hasText: SL["zv.spell.found"].replace("{seznam}", "šola") }).waitFor({ timeout: 15000 });
        await p.waitForTimeout(200);
        assert.equal(await p.locator("#toast").textContent(), SL["zv.spell.found"].replace("{seznam}", "šola"), "popravljena beseda ni v obvestilu");
        assert.equal(await p.locator(".zv-oder").getAttribute("data-crkovanje"), "šola", "popravljena beseda ni označena, druga je");
        assert.deepEqual(napake, []);
      } finally {
        await ctx.close();
      }
    },
    { crkovanja: [odgovor] },
  );
});

test("Zvezek: Preveri črkovanje: le zadnje preverjanje spremeni oznake in obvestilo; nepopoln odgovor ni »brez napak«", opts, async () => {
  const A1 = { popravki: [], zamik: 1500 }; // starejše preverjanje, odgovor pride zadnji
  const B1 = { popravki: [{ n: 3, popravek: "šola" }] };
  const D1 = { popravki: [{ n: 2, popravek: "enačba" }] };
  await withServer(
    [],
    async ({ base, signup }) => {
      const a = await signup(A);
      const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Črkovanje", predloga: "crte" } })).body.zvezek;
      const { ctx, p, napake } = await odpri(base, a);
      try {
        await vZvezek(p);
        await p.locator(`[data-zv-odpri="${z.id}"]`).click();
        await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
        const crka = (x, y) => Array.from({ length: 9 }, (_, k) => [x + k * 1.2, y - 14 * Math.abs(Math.cos((Math.PI * k) / 8))]);
        for (const x of [100, 114, 128, 160, 174, 188, 202]) await poteza(p, crka(x, 208));
        for (const x of [100, 114, 128]) await poteza(p, crka(x, 238));
        const preveri = async () => {
          await p.locator('[data-orodje="laso"]').click();
          await poteza(p, elipsa(155, 222, 90, 45));
          await p.locator('.zv-izbor-okence [data-namen="crkovanje"]').click();
        };
        const toast = () => p.locator("#toast").textContent();
        let odgovori = 0, padli = 0;
        p.on("response", (r) => r.url().endsWith("/zvezek/crkovanje") && odgovori++);
        p.on("requestfailed", (r) => r.url().endsWith("/zvezek/crkovanje") && padli++);
        // A (počasen, prazen) in nato B (hiter, »šola«): B pride prvi, A pozneje ne pobriše oznake in ne javi »brez napak«
        await preveri();
        await preveri();
        await p.locator("#toast", { hasText: SL["zv.spell.found"].replace("{seznam}", "šola") }).waitFor({ timeout: 15000 });
        await p.waitForFunction(() => document.querySelector(".zv-oder").dataset.crkovanje === "šola");
        while (odgovori < 2) await p.waitForTimeout(50);
        await p.waitForTimeout(300);
        assert.equal(await p.locator(".zv-oder").getAttribute("data-crkovanje"), "šola");
        assert.equal(await toast(), SL["zv.spell.found"].replace("{seznam}", "šola"));
        // C (omrežje pade pozneje) in nato D (»enačba«): zastarela napaka omrežja ne prepiše obvestila
        let prva = true;
        await p.route("**/zvezek/crkovanje", async (route) => {
          if (!prva) return route.continue();
          prva = false;
          await new Promise((r) => setTimeout(r, 1500));
          await route.abort();
        });
        await preveri();
        await preveri();
        await p.locator("#toast", { hasText: SL["zv.spell.found"].replace("{seznam}", "enačba") }).waitFor({ timeout: 15000 });
        while (padli < 1) await p.waitForTimeout(50);
        await p.waitForTimeout(300);
        assert.equal(await toast(), SL["zv.spell.found"].replace("{seznam}", "enačba"));
        assert.equal(await p.locator(".zv-oder").getAttribute("data-crkovanje"), "enačba");
        await p.unroute("**/zvezek/crkovanje");
        // nepopoln odgovor: prazen → »ni preverjeno«, s popravki → popravki in »ne vseh besed«; le popoln prazen → »brez napak«
        await preveri();
        await p.locator("#toast", { hasText: SL["zv.spell.unchecked"] }).waitFor({ timeout: 15000 });
        assert.equal(await p.locator(".zv-oder").getAttribute("data-crkovanje"), "");
        await preveri();
        await p.locator("#toast", { hasText: SL["zv.spell.partial"] }).waitFor({ timeout: 15000 });
        assert.ok((await toast()).startsWith(SL["zv.spell.found"].replace("{seznam}", "ura")));
        await preveri();
        await p.locator("#toast", { hasText: SL["zv.spell.ok"] }).waitFor({ timeout: 15000 });
        assert.deepEqual(napake.filter((m) => !/net::ERR_FAILED/.test(m)), [], "le namerno prekinjena zahteva C");
      } finally {
        await ctx.close();
      }
    },
    { crkovanja: [A1, B1, D1, { popravki: [], popolno: false }, { popravki: [{ n: 1, popravek: "ura" }], popolno: false }, { popravki: [] }] },
  );
});

test("Zvezek: Vprašaj inštruktorja (funkcija 10): izrez gre v klepet kot slika z vpisanim vprašanjem, »Nazaj« vrne na isto stran", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Vprašanje" } })).body.zvezek;
    const s2 = (await a.c(`${pot}/${z.id}/strani`, { method: "POST", body: {} })).body.stran;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      // Inštruktor v premičnem oknu: ob vprašanju mora priti v ospredje (ne ostati pod Zvezkom čez cel zaslon)
      assert.ok(await p.evaluate(() => window.evklid.openWindow("chat")), "klepet v oknu");
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      // na drugi strani
      await p.locator('.zv-slicica[data-i="1"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[data-i="1"]')?.getAttribute("aria-current") === "page");
      await napisiRacun(p, 100, 1320); // druga stran (prva je 0–1120)
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(126, 1335, 60, 40));
      await p.locator('.zv-izbor-okence [data-namen="vprasaj"]').click();
      await p.waitForSelector("#view-chat:not([hidden])", { timeout: 15000 });
      assert.equal(await p.locator(".okno #view-chat").count(), 0, "klepet ni več v oknu");
      assert.ok(await p.locator("#input").isVisible(), "polje klepeta je vidno");
      assert.equal(await p.evaluate(() => document.elementFromPoint(...(({ x, y, width, height }) => [x + width / 2, y + height / 2])(document.querySelector("#input").getBoundingClientRect()))?.closest("#view-chat") != null), true, "nič ga ne prekriva");
      assert.equal(await p.locator("#input").inputValue(), "Pomagaj mi pri tem zapisu iz mojega zvezka.");
      await p.locator("#image-preview:not([hidden])").waitFor({ timeout: 15000 });
      assert.ok((await p.locator("#image-preview img").getAttribute("src")).startsWith("data:image/"));
      await posnetek(p, "11-vprasaj");
      // nič se ne pošlje samo: vprašanje ostane v polju, da ga učenec dopolni in pošlje
      await p.waitForTimeout(300);
      assert.equal(await p.locator("#input").inputValue(), "Pomagaj mi pri tem zapisu iz mojega zvezka.");
      // »Nazaj na: Vprašanje« odpre zvezek na drugi strani
      await p.locator("#chat-return").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await p.waitForFunction(() => document.querySelector('.zv-slicica[data-i="1"]')?.getAttribute("aria-current") === "page", null, { timeout: 10000 });
      assert.equal(await p.locator(".zv-naslov").innerText(), "Vprašanje");
      assert.ok(s2.id);
      // drugič vpraša, a iz klepeta gre drugam (Jaz) brez »Nazaj na«: Zvezek se odpre v knjižnici, ne na stari strani
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(126, 1335, 60, 40));
      await p.locator('.zv-izbor-okence [data-namen="vprasaj"]').click();
      await p.waitForSelector("#view-chat:not([hidden])", { timeout: 15000 });
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).waitFor({ timeout: 20000 });
      assert.equal(await p.locator(".zv-urejevalnik").count(), 0, "brez »Nazaj na« ni vrnitve v zvezek");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Kopiraj zapis (funkcija 22): laso → LaTeX ali besedilo v odložišče, na stran se nič ne zapiše", opts, async () => {
  await withServer(["sqrt(16)/2"], async ({ base, signup, slike }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Kopiraj" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      // odložišče: zapomni si, kar bi šlo vanj (writeText za takoj znan niz, write z obljubo, ko se zapis še računa)
      await p.evaluate(() => {
        window.__kopije = [];
        navigator.clipboard.writeText = async (s) => void window.__kopije.push(s);
        navigator.clipboard.write = async (items) => void window.__kopije.push(await (await items[0].getType("text/plain")).text());
      });
      await napisiRacun(p, 100, 200);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 80, 45));
      await p.locator('.zv-izbor-okence [data-namen="latex"]').click();
      const polje = p.locator(".zv-prepis input");
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "sqrt(16)/2", null, { timeout: 15000 });
      assert.equal(slike.length, 1, "en zapis, eno branje");
      const tex = p.locator('.zv-prepis [data-kopiraj="tex"]');
      const besedilo = p.locator('.zv-prepis [data-kopiraj="besedilo"]');
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-kopiraj="tex"]')?.disabled, null, { timeout: 15000 });
      // kopiranje in »Natisni na stran« (funkcija 31): brez Zapiši, Graf in Tabela; predogled ulomka s korenom je viden
      assert.deepEqual(await p.locator(".zv-prepis [data-dejanje]").evaluateAll((v) => v.map((b) => b.dataset.dejanje)), ["tisk"]);
      assert.match(await tex.getAttribute("class"), /primary/);
      assert.equal(await p.locator(".zv-prepis-predogled").isVisible(), true, "učenec vidi, kaj bo kopiral");
      await posnetek(p, "45-kopiraj");
      // Enter kopira LaTeX, plošča ostane odprta
      await polje.press("Enter");
      await p.waitForFunction(() => window.__kopije.length === 1, null, { timeout: 10000 });
      assert.deepEqual(await p.evaluate(() => window.__kopije), ["\\frac{\\sqrt{16}}{2}"]);
      // sporočilo pride en okvir za kopijo (prepis.js kopiraj: najprej prazno za bralnik zaslona, nato requestAnimationFrame)
      await p.waitForFunction(() => /LaTeX/.test(document.querySelector(".zv-prepis-stanje")?.textContent || ""), null, { timeout: 10000 });
      assert.equal(await p.locator(".zv-prepis").count(), 1);
      // popravljen zapis: besedilo polja; LaTeX takoj po tipkanju (še ni izračunan) gre kot obljuba; enote pokončno
      await polje.fill("2+3*4");
      await besedilo.click();
      await p.waitForFunction(() => window.__kopije.length === 2, null, { timeout: 10000 });
      await polje.fill("3,5 m + 2 m");
      await polje.press("Enter");
      await p.waitForFunction(() => window.__kopije.length === 3, null, { timeout: 10000 });
      assert.deepEqual((await p.evaluate(() => window.__kopije)).slice(1), ["2+3*4", "3{,}5\\,\\mathrm{m}+2\\,\\mathrm{m}"]);
      // formula s črko brez vrednosti se vseeno kopira (kalkulator bi rekel »manjka r«)
      await polje.fill("A=pi r^2");
      await p.waitForFunction(() => document.querySelector(".zv-prepis-stanje")?.textContent === "", null, { timeout: 10000 });
      assert.equal(await tex.isDisabled(), false);
      // odložišče zavrne: LaTeX se pokaže označen, da ga učenec kopira sam
      await p.evaluate(() => {
        navigator.clipboard.writeText = async () => { throw new Error("ne"); };
        navigator.clipboard.write = async () => { throw new Error("ne"); };
        document.execCommand = () => false;
      });
      await tex.click();
      await p.locator(".zv-prepis-tex").waitFor({ state: "visible", timeout: 10000 });
      assert.equal(await p.locator(".zv-prepis-tex").inputValue(), "A = \\pi r^{2}");
      assert.equal(await p.evaluate(() => document.activeElement?.classList.contains("zv-prepis-tex")), true);
      await p.keyboard.press("Escape");
      await p.locator(".zv-prepis").waitFor({ state: "detached", timeout: 10000 });
      // na stran se ni zapisalo nič, tudi na strežniku ne
      assert.equal(await p.locator(".zv-predmet").count(), 0);
      const shranjeno = await streznik(p, a.sid, z.id);
      assert.deepEqual(shranjeno.strani[0].vsebina.predmeti ?? [], []);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Pretvori (funkcija 31): laso → Pretvori ali kopiraj → rokopis postane natisnjen zapis na istem mestu; razveljavi, urejanje, skrij Evklida", opts, async () => {
  await withServer(["sqrt(16)/2", "x+1=3; x=2"], async ({ base, signup, slike }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Natisni" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    const stPotez = () => p.evaluate(() => Number(document.querySelector(".zv-urejevalnik").dataset.poteze));
    const vStrani = (sel) =>
      p.evaluate((sel) => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const b = document.querySelector(sel).getBoundingClientRect();
        return { x0: (b.left - r.left) / ks + kx, x1: (b.right - r.left) / ks + kx, y0: (b.top - r.top) / ks + ky, y1: (b.bottom - r.top) / ks + ky };
      }, sel);
    await p.addInitScript(() => (window.print = () => (window.__tiskano = (window.__tiskano || 0) + 1)));
    try {
      await p.reload();
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p, 100, 200); // rokopis: x 100–182, y 200–230
      await poteza(p, crta([600, 600], [700, 640])); // druga poteza zunaj izbora ostane
      assert.equal(await stPotez(), 5);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 80, 45));
      await p.locator('.zv-izbor-okence [data-namen="latex"]').click();
      const polje = p.locator(".zv-prepis input");
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "sqrt(16)/2", null, { timeout: 15000 });
      assert.equal(slike.length, 1, "en zapis, eno branje");
      const gumb = p.locator('.zv-prepis [data-dejanje="tisk"]');
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="tisk"]')?.disabled, null, { timeout: 15000 });
      // natisni ali kopiraj (brez rezultata, Graf, Tabela, Odstrani); Enter ostane »Kopiraj LaTeX« (funkcija 22)
      assert.equal(await p.locator(".zv-prepis [data-dejanje]").count(), 1);
      assert.equal(await p.locator(".zv-prepis [data-kopiraj]").count(), 2);
      assert.equal(await p.locator(".zv-prepis-rez").textContent(), "");
      // zapis, ki ga ni mogoče izrisati, se ne natisne
      await polje.fill("(((");
      await p.waitForFunction(() => document.querySelector('.zv-prepis [data-dejanje="tisk"]')?.disabled, null, { timeout: 15000 });
      await polje.fill("sqrt(16)/2");
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="tisk"]')?.disabled, null, { timeout: 15000 });
      await posnetek(p, "63-natisni-plosca");
      await gumb.click();
      const tisk = p.locator('.zv-predmet[data-vrsta="tisk"]');
      await tisk.locator(".katex").waitFor({ state: "visible", timeout: 15000 });
      assert.equal(await stPotez(), 1, "rokopis izbora je zamenjan, poteza zunaj ostane");
      assert.equal(await tisk.getAttribute("aria-label"), "sqrt(16)/2");
      assert.equal(await p.evaluate(() => document.activeElement?.dataset.orodje), "pero", "fokus na peresu");
      // na istem mestu: levi rob kot rokopis, sredina v vrstici rokopisa; barva črnila (modra), ne Evklidova zelena
      const b = await vStrani('.zv-predmet[data-vrsta="tisk"]');
      assert.ok(Math.abs(b.x0 - 100) < 4, JSON.stringify(b));
      assert.ok(Math.abs((b.y0 + b.y1) / 2 - 215) < 6, JSON.stringify(b));
      assert.equal(await tisk.evaluate((el) => getComputedStyle(el).color), "rgb(35, 64, 142)");
      assert.equal(await p.locator('[data-orodje="pero"]').getAttribute("aria-pressed"), "true", "po tisku spet pero");
      await posnetek(p, "64-natisnjeno");
      let s = await streznik(p, a.sid, z.id);
      let st0 = s.strani[0].vsebina;
      assert.equal(st0.poteze.length, 1);
      assert.deepEqual(st0.predmeti.map(({ vrsta, vnos, b }) => ({ vrsta, vnos, b })), [{ vrsta: "tisk", vnos: "sqrt(16)/2", b: "modra" }]);
      // Razveljavi vrne rokopis in odstrani natisnjeno (en korak), Ponovi spet natisne
      await p.locator("[data-razveljavi]").click();
      assert.equal(await stPotez(), 5);
      assert.equal(await tisk.count(), 0);
      await p.locator("[data-ponovi]").click();
      await tisk.waitFor({ state: "visible" });
      assert.equal(await stPotez(), 1);
      // Skrij Evklida skrije le Evklidove zapise; natisnjen zapis je učenčev in ostane
      await p.locator("[data-evklid]").click();
      assert.equal(await p.locator("[data-evklid]").getAttribute("aria-pressed"), "true");
      assert.equal(await tisk.isVisible(), true);
      // tudi v PDF in tisku (Evklidovih zapisov tam takrat ni)
      await p.locator("[data-zv-tisk]").click();
      await p.locator('.zv-okence-izvoz button[value="ok"]').click();
      await p.waitForFunction(() => window.__tiskano === 1, null, { timeout: 20000 });
      assert.equal(await p.locator('.zv-tisk .zv-predmet[data-vrsta="tisk"] .katex').count(), 1);
      await p.mouse.click(5, 5);
      await p.waitForFunction(() => !document.querySelector(".zv-tisk"));
      await p.locator("[data-evklid]").click();
      // dotik z lasom: popravi zapis (ali ga odstrani)
      await p.locator('[data-orodje="laso"]').click();
      const sr = await vStrani('.zv-predmet[data-vrsta="tisk"]');
      await poteza(p, [[(sr.x0 + sr.x1) / 2, (sr.y0 + sr.y1) / 2], [(sr.x0 + sr.x1) / 2 + 1, (sr.y0 + sr.y1) / 2]]);
      await p.locator(".zv-prepis").waitFor({ state: "visible" });
      assert.equal(await polje.inputValue(), "sqrt(16)/2");
      assert.equal(await p.locator('.zv-prepis [data-dejanje="odstrani"]').count(), 1);
      await polje.fill("x^2+1");
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="tisk"]')?.disabled, null, { timeout: 15000 });
      await gumb.click();
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="tisk"]')?.getAttribute("aria-label") === "x^2+1", null, { timeout: 15000 });
      assert.equal(slike.length, 1, "urejanje ne bere znova");
      s = await streznik(p, a.sid, z.id);
      st0 = s.strani[0].vsebina;
      assert.deepEqual(st0.predmeti.map((q) => q.vnos), ["x^2+1"]);
      // navadno besedilo ostane besedilo (s presledkom), ne produkt poševnih črk
      await poteza(p, [[(sr.x0 + sr.x1) / 2, (sr.y0 + sr.y1) / 2], [(sr.x0 + sr.x1) / 2 + 1, (sr.y0 + sr.y1) / 2]]);
      await p.locator(".zv-prepis").waitFor({ state: "visible" });
      await polje.fill("Pitagorov izrek");
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="tisk"]')?.disabled, null, { timeout: 15000 });
      await gumb.click();
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="tisk"]')?.getAttribute("aria-label") === "Pitagorov izrek", null, { timeout: 15000 });
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="tisk"] .katex')?.textContent.includes("Pitagorov izrek"), null, { timeout: 15000 });
      // dve vrstici rokopisa, prepis »a; b«: dva natisnjena zapisa, vsak na mestu svoje vrstice (ne sistem v oklepaju)
      await p.locator('[data-orodje="pero"]').click();
      await napisiRacun(p, 100, 400);
      await napisiRacun(p, 100, 460);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 445, 95, 80));
      await p.locator('.zv-izbor-okence [data-namen="latex"]').click();
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "x+1=3; x=2", null, { timeout: 15000 });
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="tisk"]')?.disabled, null, { timeout: 15000 });
      await gumb.click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="tisk"] .katex').length === 3, null, { timeout: 15000 });
      const vrstici = await p.evaluate(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="tisk"]')].slice(1).map((el) => el.getAttribute("aria-label")));
      assert.deepEqual(vrstici, ["x+1=3", "x=2"]);
      const y1 = (await vStrani('.zv-predmet[data-vrsta="tisk"]:nth-child(2)')), y2 = await vStrani('.zv-predmet[data-vrsta="tisk"]:nth-child(3)');
      assert.ok(Math.abs((y1.y0 + y1.y1) / 2 - 415) < 8 && Math.abs((y2.y0 + y2.y1) / 2 - 475) < 8, JSON.stringify([y1, y2]));
      assert.equal(await p.locator(".zv-predmet .katex .mopen.delimcenter, .zv-predmet .katex .delimsizing").count(), 0, "brez zavitega oklepaja");
      await posnetek(p, "65-pretvori-vrstici");
      // en korak: Razveljavi vrne obe vrstici rokopisa
      const pred = await stPotez();
      await p.locator("[data-razveljavi]").click();
      assert.equal(await stPotez(), pred + 8);
      assert.equal(await tisk.count(), 1);
      // po ponovnem nalaganju je zapis spet natisnjen
      await p.reload();
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await tisk.locator(".katex").waitFor({ state: "visible", timeout: 20000 });
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Oznake zapisov (funkcija 23): laso → Označi → Ponovi; značka, seznam v kazalu z izrezom, skok, radirka", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Oznake" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p, 100, 560);
      await p.locator('[data-orodje="laso"]').click();
      const izberi = async () => {
        await poteza(p, elipsa(141, 575, 80, 45));
        await p.locator(".zv-izbor-okence [data-oznaci]").click();
      };
      await izberi();
      // izbira oznake: le tri oznake in »Nazaj«; »Nazaj« vrne vse gumbe
      const okence = p.locator(".zv-izbor-okence");
      await okence.locator('[data-oznaka="ponovi"]').waitFor({ state: "visible" });
      assert.equal(await okence.locator('[data-namen="racun"]').isVisible(), false);
      assert.equal(await okence.locator("[data-oznaci]").getAttribute("aria-expanded"), "true");
      await okence.locator("[data-oznaci-nazaj]").click();
      await okence.locator('[data-namen="racun"]').waitFor({ state: "visible" });
      assert.equal(await okence.locator('[data-oznaka="ponovi"]').isVisible(), false);
      await okence.locator("[data-oznaci]").click();
      await okence.locator('[data-oznaka="ponovi"]').click();
      const znacka = p.locator('.zv-predmet[data-vrsta="oznaka"]');
      await znacka.waitFor({ state: "visible", timeout: 10000 });
      assert.equal((await znacka.textContent()).trim(), "Za ponovitev");
      assert.equal(await okence.isVisible(), false, "izbor se zapre");
      // značka je nad zapisom (ne čez njega)
      const zb = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const b = document.querySelector('.zv-predmet[data-vrsta="oznaka"]').getBoundingClientRect();
        return { x: (b.left + b.width / 2 - r.left) / ks + kx, y: (b.top + b.height / 2 - r.top) / ks + ky, spodaj: (b.bottom - r.top) / ks + ky };
      });
      assert.ok(zb.spodaj <= 562, JSON.stringify(zb));
      // ista oznaka na istem mestu se ne podvoji; nov izbor ima spet zaprto izbiro oznake
      await poteza(p, elipsa(141, 575, 80, 45));
      assert.equal(await okence.locator("[data-oznaci]").getAttribute("aria-expanded"), "false");
      await okence.locator("[data-oznaci]").click();
      await okence.locator('[data-oznaka="ponovi"]').click();
      await p.locator("#toast", { hasText: "že označen" }).waitFor({ timeout: 10000 });
      assert.equal(await znacka.count(), 1);
      // druga oznaka: Pomembno
      await izberi();
      await okence.locator('[data-oznaka="pomembno"]').click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="oznaka"]').length === 2, null, { timeout: 10000 });
      await posnetek(p, "46-oznake");
      const shranjeno = await streznik(p, a.sid, z.id);
      const oz = shranjeno.strani[0].vsebina.predmeti.filter((x) => x.vrsta === "oznaka");
      assert.deepEqual(oz.map((x) => x.vnos).sort(), ["pomembno", "ponovi"]);
      assert.ok(oz.every((x) => Array.isArray(x.ob) && x.ob[1] < 570 && x.ob[3] > 580), JSON.stringify(oz));
      // kazalo: seznam »Označeno« z izrezom označenega dela strani; dotik skoči na mesto oznake
      await p.locator("[data-zv-kazalo]").click();
      const seznam = p.locator(".zv-okence-kazalo .zv-oznake");
      await seznam.waitFor({ state: "visible", timeout: 10000 });
      assert.equal(await seznam.locator("[data-zv-na-stran]").count(), 2);
      assert.deepEqual(await seznam.locator("h4 > span:first-of-type").allTextContents(), ["Za ponovitev", "Pomembno"]);
      const izrez = await seznam.locator("canvas.zv-oznaka-izrez").first().evaluate((cv) => {
        const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        let crnilo = 0;
        for (let i = 0; i < d.length; i += 4) if (d[i] < 120 && d[i + 2] > 80) crnilo++;
        return { w: cv.width, h: cv.height, crnilo };
      });
      assert.ok(izrez.w > 40 && izrez.h > 10 && izrez.crnilo > 20, JSON.stringify(izrez));
      await posnetek(p, "47-oznake-kazalo");
      const ky = async () => Number((await p.locator(".zv-oder").getAttribute("data-kamera")).split(",")[1]);
      const prej = await ky();
      await seznam.locator("[data-zv-na-stran]").first().click();
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
      await p.waitForFunction((prej) => Number(document.querySelector(".zv-oder").dataset.kamera.split(",")[1]) > prej + 100, prej, { timeout: 10000 });
      // iskanje najde ime oznake
      await p.locator("[data-zv-kazalo]").click();
      await p.locator(".zv-okence-kazalo input[name=q]").fill("pomembno");
      await p.locator(".zv-okence-kazalo .zv-zadetek").waitFor({ timeout: 10000 });
      assert.match(await p.locator(".zv-okence-kazalo .zv-zadetek").textContent(), /Oznaka/);
      await p.locator('.zv-okence-kazalo button[value="ok"]').click();
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
      // radirka zbriše značko (zapis pod njo ostane), Razveljavi jo vrne
      const poteze = await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze);
      const prva = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const b = document.querySelector('.zv-predmet[data-vrsta="oznaka"]').getBoundingClientRect();
        return { x: (b.left + b.width / 2 - r.left) / ks + kx, y: (b.top + b.height / 2 - r.top) / ks + ky };
      });
      await p.locator('[data-orodje="radirka"]').click();
      await poteza(p, [[prva.x - 4, prva.y], [prva.x + 4, prva.y]]);
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="oznaka"]').length === 1, null, { timeout: 10000 });
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), poteze, "zapis ostane");
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="oznaka"]').length === 2, null, { timeout: 10000 });
      // znački gresta z zapisom: premik z lasom (en korak zgodovine), izbris
      const yZnack = async () => (await streznik(p, a.sid, z.id)).strani[0].vsebina.predmeti.filter((x) => x.vrsta === "oznaka").map((x) => x.y);
      const prejY = await yZnack();
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 575, 80, 45));
      await okence.waitFor({ state: "visible" });
      await poteza(p, crta([141, 575], [141, 775]));
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje !== "saved", null, { timeout: 5000 }).catch(() => {});
      const potemY = await yZnack();
      assert.deepEqual(potemY.map((y, k) => Math.round(y - prejY[k])), [200, 200], JSON.stringify({ prejY, potemY }));
      await okence.locator('[data-uredi="izbrisi"]').click();
      await p.waitForFunction(() => !document.querySelector('.zv-predmet[data-vrsta="oznaka"]'), null, { timeout: 10000 });
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="oznaka"]').length === 2, null, { timeout: 10000 });
      await p.locator("[data-razveljavi]").click();
      assert.deepEqual((await yZnack()).map((y, k) => Math.round(y - prejY[k])), [0, 0], "Razveljavi premik vrne tudi znački");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Povezave (funkcija 24): laso → Označi → Poveži; stran zvezka in lekcija Evklida, dotik sledi povezavi", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Povezave" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    const tekoca = () => p.evaluate(() => Number(document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i ?? -1));
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await p.locator("[data-zv-nova]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 2);
      assert.equal(await tekoca(), 1);
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "0", null, { timeout: 10000 });
      await napisiRacun(p, 100, 560);
      await p.locator('[data-orodje="laso"]').click();
      const okence = p.locator(".zv-izbor-okence");
      const povezi = async () => {
        await poteza(p, elipsa(141, 575, 80, 45));
        await okence.locator("[data-oznaci]").click();
        await okence.locator("[data-povezi]").click();
        await p.locator(".zv-okence-povezava").waitFor({ state: "visible", timeout: 10000 });
      };
      // povezava na 2. stran: okence našteje le druge strani
      await povezi();
      const dlg = p.locator(".zv-okence-povezava");
      assert.deepEqual(await dlg.locator(".zv-kazalo [data-zv-cilj]").allTextContents(), ["2. stran"]);
      await posnetek(p, "49-povezave-okence");
      await dlg.locator(".zv-kazalo [data-zv-cilj]").click();
      await dlg.waitFor({ state: "detached" });
      const znacke = p.locator('.zv-predmet[data-vrsta="povezava"]');
      await znacke.first().waitFor({ state: "visible", timeout: 10000 });
      assert.equal((await znacke.first().textContent()).trim(), "2. stran");
      // ista povezava na istem mestu se ne podvoji
      await povezi();
      await dlg.locator(".zv-kazalo [data-zv-cilj]").click();
      await p.locator("#toast", { hasText: "že povezan" }).waitFor({ timeout: 10000 });
      assert.equal(await znacke.count(), 1);
      // povezava na lekcijo: iskanje, le teme z lekcijo
      await povezi();
      await dlg.locator("input[name=lq]").fill("pitagorov izrek");
      const lekcija = dlg.locator('[data-zv-cilj="l:MAT-OS-8/pitagorov-izrek"]');
      await lekcija.waitFor({ timeout: 10000 });
      await lekcija.click();
      await dlg.waitFor({ state: "detached" });
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="povezava"]').length === 2, null, { timeout: 10000 });
      assert.equal((await znacke.nth(1).textContent()).trim(), "Pitagorov izrek");
      // značke ne prekrivajo zapisa ne druga druge
      const okvirji = await p.evaluate(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="povezava"] button')].map((b) => b.getBoundingClientRect().toJSON()));
      assert.ok(okvirji[0].right <= okvirji[1].left + 1 || okvirji[0].bottom <= okvirji[1].top + 1 || okvirji[1].bottom <= okvirji[0].top + 1, JSON.stringify(okvirji));
      await posnetek(p, "48-povezave");
      const shranjeno = await streznik(p, a.sid, z.id);
      const pov = shranjeno.strani[0].vsebina.predmeti.filter((x) => x.vrsta === "povezava");
      assert.deepEqual(pov.map((x) => x.cilj), [`s:${shranjeno.strani[1].id}`, "l:MAT-OS-8/pitagorov-izrek"]);
      assert.ok(pov.every((x) => Array.isArray(x.ob)), JSON.stringify(pov));
      // pisalo s peresom in radirka gresta skozi značko na stran: pika ostane, radirka značko zbriše (Razveljavi jo vrne)
      const tapni = (sel, tip, n = 0) =>
        p.evaluate(({ sel, tip, n }) => {
          const r = document.querySelectorAll(sel)[n].getBoundingClientRect();
          const x = r.left + r.width / 2, y = r.top + r.height / 2;
          const el = document.elementFromPoint(x, y);
          const o = { bubbles: true, cancelable: true, pointerId: 9, pointerType: tip, isPrimary: true, clientX: x, clientY: y, pressure: 0.5, buttons: 1 };
          el.dispatchEvent(new PointerEvent("pointerdown", o));
          el.dispatchEvent(new PointerEvent("pointermove", { ...o, clientX: x + 1 }));
          el.dispatchEvent(new PointerEvent("pointerup", { ...o, clientX: x + 1, buttons: 0, pressure: 0 }));
          el.dispatchEvent(new MouseEvent("click", { bubbles: true, cancelable: true, detail: 1, clientX: x, clientY: y }));
          return el.closest("[data-zv-povezava]") != null;
        }, { sel, tip, n });
      await p.locator('[data-orodje="pero"]').click();
      const potez = () => p.evaluate(() => Number(document.querySelector(".zv-urejevalnik").dataset.poteze));
      const prejPotez = await potez();
      assert.equal(await tapni('.zv-predmet[data-vrsta="povezava"] button', "pen"), true, "dotik zadene značko");
      await p.waitForFunction((n) => Number(document.querySelector(".zv-urejevalnik").dataset.poteze) > n, prejPotez, { timeout: 5000 });
      assert.equal(await tekoca(), 0, "pero ne sledi povezavi");
      assert.equal(await p.locator(".zv-lekcija").count(), 0);
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction((n) => Number(document.querySelector(".zv-urejevalnik").dataset.poteze) === n, prejPotez, { timeout: 5000 });
      await p.locator('[data-orodje="radirka"]').click();
      await tapni('.zv-predmet[data-vrsta="povezava"] button', "mouse", 1);
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="povezava"]').length === 1, null, { timeout: 5000 });
      assert.equal(await p.locator(".zv-lekcija").count(), 0, "radirka ne sledi povezavi");
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="povezava"]').length === 2, null, { timeout: 5000 });
      await p.locator('[data-orodje="laso"]').click();
      // dotik povezave na stran skoči na 2. stran (tudi z orodjem laso)
      await znacke.first().locator("button").click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "1", null, { timeout: 10000 });
      // dotik povezave na lekcijo odpre lekcijo ob zvezku
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "0", null, { timeout: 10000 });
      await znacke.nth(1).locator("button").click();
      await p.locator(".zv-lekcija .zv-lk-naslov").filter({ hasText: "Pitagorov izrek" }).waitFor({ timeout: 15000 });
      // ime povezave na stran sledi jezičku strani
      await p.locator('.zv-slicica[data-i="1"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "1", null, { timeout: 10000 });
      await p.locator("[data-zv-kazalo]").click();
      await p.locator(".zv-okence-kazalo input[name=ime]").fill("Uvod");
      await p.locator('.zv-okence-kazalo button[value="ok"]').click();
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="povezava"] span')?.textContent === "2. stran · Uvod", null, { timeout: 10000 });
      // iskanje najde povezavo na lekcijo po imenu (povezave na stran ne, njeno ime se spreminja)
      await p.locator("[data-zv-kazalo]").click();
      await p.locator(".zv-okence-kazalo input[name=q]").fill("pitagorov");
      await p.locator(".zv-okence-kazalo .zv-zadetek").waitFor({ timeout: 10000 });
      assert.match(await p.locator(".zv-okence-kazalo .zv-zadetek").first().textContent(), /Povezava/);
      await p.locator('.zv-okence-kazalo button[value="ok"]').click();
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
      // izbrisana stran (v košu): značka pove »Ni v tem zvezku«, dotik to pove in ne skoči
      await p.locator('.zv-slicica[data-i="1"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "1", null, { timeout: 10000 });
      await p.locator("[data-zv-brisi-stran]").click();
      await p.locator(".zv-okence button[type=submit]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 1, null, { timeout: 10000 });
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="povezava"] span')?.textContent === "Ni v tem zvezku", null, { timeout: 10000 });
      await znacke.first().locator("button").click();
      await p.locator("#toast", { hasText: "Te strani ni v tem zvezku" }).waitFor({ timeout: 10000 });
      assert.equal(await tekoca(), 0);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Predloge strani (funkcija 25): Cornellovi zapiski, tedenski plan, laboratorijsko poročilo", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Biologija", predloga: "cornell" } })).body.zvezek;
    assert.equal(z.predloga, "cornell");
    const zadnja = (await a.c(`${pot}/${z.id}`)).body.strani[0].id;
    const s2 = (await a.c(`${pot}/${z.id}/strani`, { method: "POST", body: { predloga: "plan", za: zadnja } })).body.stran;
    await a.c(`${pot}/${z.id}/strani`, { method: "POST", body: { predloga: "lab", za: s2.id } });
    const { ctx, p, napake } = await odpri(base, a);
    // temnejša točka papirja okoli (x, y) strani (črta predloge ali napis): najmanjša rdeča komponenta
    const temno = (x, y, r = 3) =>
      p.evaluate(([x, y, r]) => {
        const cv = document.querySelector(".zv-oder canvas");
        const [kx, ky, ks] = document.querySelector(".zv-oder").dataset.kamera.split(",").map(Number);
        const dpr = cv.width / cv.clientWidth;
        const c = cv.getContext("2d");
        let naj = 255;
        for (let dx = -r; dx <= r; dx++) for (let dy = -r; dy <= r; dy++) naj = Math.min(naj, c.getImageData(Math.round((x - kx) * ks * dpr) + dx, Math.round((y - ky) * ks * dpr) + dy, 1, 1).data[0]);
        return naj;
      }, [x, y, r]);
    const naStran = async (i) => {
      await p.locator(`.zv-slicica[data-i="${i}"]`).click();
      await p.waitForFunction((i) => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === String(i), i, { timeout: 10000 });
      await p.waitForTimeout(300);
    };
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      // Cornell: stolpec vprašanj (x 240) in črta povzetka (y 900) temnejša od vrstic; napis nad stolpcem
      assert.ok((await temno(240, 500)) < 170, "stolpec vprašanj");
      assert.ok((await temno(500, 900, 1)) < 170, "povzetek");
      assert.ok((await temno(400, 600, 6)) > 120 && (await temno(400, 615, 1)) > 230, "med vrsticami prazno");
      // pisanje v stolpcu zapiskov (pero na predlogi deluje kot na vsakem papirju)
      await napisiRacun(p, 300, 380);
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), "4");
      await posnetek(p, "50-cornell");
      await naStran(1);
      assert.ok((await temno(150, 600)) < 170, "plan: stolpec dni");
      await posnetek(p, "51-tedenski-plan");
      await naStran(2);
      assert.ok((await temno(300, 330, 1)) < 170, "poročilo: razdelek »Postopek«");
      assert.ok((await temno(300, 700, 1)) < 230, "poročilo: karo meritev");
      await posnetek(p, "52-laboratorijsko-porocilo");
      // napisi predlog v jeziku vmesnika (tudi v tisku in PDF)
      const napisi = await p.evaluate(async () => {
        const { svgStrani } = await import("/zvezek/tisk.js");
        return ["cornell", "plan", "lab"].map((pr) => svgStrani({ predloga: pr, poteze: [] }));
      });
      assert.match(napisi[0], /Vprašanja in ključne besede/);
      assert.match(napisi[1], /Ponedeljek[\s\S]*Nedelja/);
      assert.match(napisi[2], /Naslov vaje[\s\S]*Meritve in graf/);
      // »+« za poročilom: stran s črtami, ne nov obrazec
      await p.locator("[data-zv-nova]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 4);
      // nova stran s predlogo iz okenca papirjev (predloge pod svojim naslovom)
      await p.locator("[data-zv-nova-papir]").click();
      assert.equal(await p.locator('.zv-nova-stran input[name=predloga]:checked').getAttribute("value"), "crte");
      assert.deepEqual(await p.locator('.zv-nova-stran fieldset:has(input[value="cornell"]) input').evaluateAll((v) => v.map((x) => x.value)), ["cornell", "plan", "lab"]);
      await p.locator('.zv-nova-stran label:has(input[value="cornell"])').click();
      await posnetek(p, "53-predloge-izbira");
      await p.locator(".zv-nova-stran button[type=submit]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 5);
      const s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani.map((x) => x.predloga), ["cornell", "plan", "lab", "crte", "cornell"]);
      // telefon: okence papirjev brez vodoravnega drsenja, vse predloge dosegljive
      await p.setViewportSize({ width: 360, height: 740 });
      await p.locator("[data-zv-nova-papir]").click();
      assert.ok(await p.locator(".zv-nova-stran").evaluate((d) => d.scrollWidth <= d.clientWidth));
      assert.equal(await p.locator(".zv-nova-stran input[name=predloga]").count(), 11);
      await posnetek(p, "54-predloge-telefon");
      await p.locator(".zv-nova-stran [data-zv-preklici]").click();
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: preklicana priprava PDF ne pospravi naslova in razreda naslednjega tiska (AUDIT-305)", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      const r = await p.evaluate(async () => {
        const { natisni, pospraviTisk } = await import("/zvezek/tisk.js");
        // prva priprava obvisi pri pretvorbi platna v sliko (toBlob), dokler je test ne spusti
        const orig = HTMLCanvasElement.prototype.toBlob;
        let spusti = null, prvi = true;
        HTMLCanvasElement.prototype.toBlob = function (cb, ...x) {
          if (!prvi) return orig.call(this, cb, ...x);
          prvi = false;
          spusti = () => orig.call(this, cb, ...x);
        };
        const ust = () => {
          const d = document.createElement("div"), c = document.createElement("canvas");
          c.width = c.height = 20;
          d.append(c);
          return d;
        };
        const st = (n, predmeti = []) => ({ id: n, predloga: "karo", poteze: [{ o: "pero", b: "modra", d: 1, pts: [[100, 100, 0.5], [200, 200, 0.5]] }], predmeti });
        let ziv = true;
        const prva = natisni([st(1, [{ id: "g", vrsta: "graf", x: 1, y: 1, w: 20, h: 20 }])], { naslov: "PRVI", ustvariPredmet: ust, aktivno: () => ziv, tiskaj: () => {} });
        while (!spusti) await new Promise((k) => setTimeout(k, 20));
        ziv = false;
        pospraviTisk(); // zvezek zaprt med pripravo
        await natisni([st(2), st(3)], { naslov: "DRUGI", tiskaj: () => {} });
        const stanje = () => [document.title, document.body.classList.contains("zv-tiskam"), document.querySelectorAll(".zv-tisk-stran").length];
        const pred = stanje();
        spusti();
        await prva;
        await new Promise((k) => setTimeout(k, 100));
        HTMLCanvasElement.prototype.toBlob = orig;
        return { pred, po: stanje() };
      });
      assert.deepEqual(r.pred, ["DRUGI", true, 2]);
      assert.deepEqual(r.po, ["DRUGI", true, 2], "konec prve priprave ne pospravi druge");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});
