// Zvezek 2 (bere in računa) v pravem brskalniku (Chromium, iPad 820 × 1180 s pisalom), funkcije zvezka (pomočnik
// test/zvezek-pomoc-evklid.js): barva papirja, hitri zapisek, elementi, kartice, skica, spremenljivke, drsnik in
// točke na grafu, tabela vrednosti, neprebran zapis (vpis s tipkami), enote, kazalo, PDF in tisk, iskanje po
// rokopisu, rezultat na zahtevo, matrike in 3D graf.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import SL from "../public/zvezek/sl.js";
import { chromium, opts, A, POSNETKI, withServer, odpri, vZvezek, poteza, crta, elipsa, napisiRacun, streznik, posnetek } from "./zvezek-pomoc-evklid.js";

test.after(() => chromium?.close());

test("Zvezek: Barva papirja (funkcija 26): temen papir s svetlim črnilom, samodejno po temi, e-papir bel, tisk bel", opts, async () => {
  await withServer([], async ({ base, signup, strani }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Temno" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    // svetlost (povprečje barvnih komponent) najtemnejše in najsvetlejše točke v okolici (x, y) strani
    const svetlost = (x, y, r = 4) =>
      p.evaluate(([x, y, r]) => {
        const cv = document.querySelector(".zv-oder canvas");
        const [kx, ky, ks] = document.querySelector(".zv-oder").dataset.kamera.split(",").map(Number);
        const dpr = cv.width / cv.clientWidth;
        const d = cv.getContext("2d").getImageData(Math.round((x - kx) * ks * dpr) - r, Math.round((y - ky) * ks * dpr) - r, 2 * r + 1, 2 * r + 1).data;
        let min = 255, max = 0;
        for (let i = 0; i < d.length; i += 4) {
          const v = (d[i] + d[i + 1] + d[i + 2]) / 3;
          (min = Math.min(min, v)), (max = Math.max(max, v));
        }
        return { min, max };
      }, [x, y, r]);
    // »Slog« je okence le na ozkem zaslonu; na računalniku so gumbi v vrstici
    const slog = async () => {
      if (await p.locator("[data-slog]").isVisible()) await p.locator("[data-slog]").click();
    };
    const izberi = async (v) => {
      await slog();
      await p.locator("[data-papir]").click();
      const d = p.locator(".zv-okence-papir");
      await d.waitFor({ state: "visible" });
      await d.locator(`label:has(input[value="${v}"])`).click();
      await d.locator('button[type="submit"]').click();
      await d.waitFor({ state: "detached" });
    };
    try {
      await p.clock.install();
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p, 100, 200);
      assert.ok((await svetlost(410, 710, 1)).min > 230, "privzeto svetel papir");
      // brez izbire papir sledi temi aplikacije (j 10. 12. 2026)
      await p.evaluate(() => document.documentElement.classList.add("dark"));
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik.zv-papir-temen"), null, { timeout: 5000 });
      assert.ok((await svetlost(410, 710, 1)).max < 60, "privzeto v temni temi: temen papir");
      await p.evaluate(() => document.documentElement.classList.remove("dark"));
      await p.waitForFunction(() => !document.querySelector(".zv-urejevalnik.zv-papir-temen"), null, { timeout: 5000 });
      await izberi("temen");
      assert.equal(await p.locator(".zv-urejevalnik.zv-papir-temen").count(), 1);
      assert.ok((await svetlost(410, 710, 1)).max < 60, "temen papir");
      assert.ok((await svetlost(110, 215, 8)).max > 150, "črnilo na temnem papirju je svetlo");
      assert.equal(await p.evaluate(() => localStorage.getItem("evklid.zvezek.papir")), "temen");
      // tisk in PDF ostaneta bela
      const svg = await p.evaluate(async () => (await import("/zvezek/tisk.js")).svgStrani({ predloga: "karo", poteze: [] }));
      assert.match(svg, /<rect width="800" height="1120" fill="#fff"\/>/);
      await posnetek(p, "55-temen-papir");
      // e-papir je vedno bel
      await slog();
      await p.locator("[data-epapir]").click();
      assert.ok((await svetlost(410, 710, 1)).min > 230, "e-papir bel");
      assert.equal(await p.locator(".zv-urejevalnik.zv-papir-temen").count(), 0);
      await slog();
      await p.locator("[data-epapir]").click();
      assert.ok((await svetlost(410, 710, 1)).max < 60);
      // samodejno: sledi temi aplikacije
      await izberi("auto");
      assert.ok((await svetlost(410, 710, 1)).min > 230, "svetla tema: svetel papir");
      await p.evaluate(() => document.documentElement.classList.add("dark"));
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik.zv-papir-temen"), null, { timeout: 5000 });
      assert.ok((await svetlost(410, 710, 1)).max < 60, "temna tema: temen papir");
      await p.evaluate(() => document.documentElement.classList.remove("dark"));
      await p.waitForFunction(() => !document.querySelector(".zv-urejevalnik.zv-papir-temen"), null, { timeout: 5000 });
      // izbira ostane na napravi ob ponovnem odprtju
      await izberi("rumen");
      await p.locator("[data-zv-nazaj]").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      const rumen = await p.evaluate(() => {
        const cv = document.querySelector(".zv-oder canvas");
        const [kx, ky, ks] = document.querySelector(".zv-oder").dataset.kamera.split(",").map(Number);
        const dpr = cv.width / cv.clientWidth;
        return [...cv.getContext("2d").getImageData(Math.round((410 - kx) * ks * dpr), Math.round((710 - ky) * ks * dpr), 1, 1).data];
      });
      assert.ok(rumen[0] > 240 && rumen[2] < 225, `rumenkast papir ${rumen}`);
      // nova stran z izbiro papirja deluje tudi ob izbrani barvi papirja
      await p.locator("[data-zv-nova-papir]").click();
      await p.locator('dialog.zv-okence input[name="predloga"]').first().waitFor();
      await p.keyboard.press("Escape");
      await p.locator("dialog.zv-okence").waitFor({ state: "detached" });
      // prepis rokopisa (iskanje) dobi svetlo stran tudi s temnega papirja
      await izberi("temen");
      await poteza(p, crta([100, 300], [400, 310]));
      await poteza(p, crta([100, 340], [380, 350]));
      await poteza(p, crta([100, 380], [300, 390]));
      await streznik(p, a.sid, z.id);
      await p.clock.runFor(100_000);
      for (let k = 0; k < 100 && !strani.length; k++) await p.waitForTimeout(100);
      assert.ok(strani.length >= 1, "stran se prepiše");
      const svetlostSlike = await p.evaluate(async (b64) => {
        const img = new Image();
        img.src = `data:image/jpeg;base64,${b64}`;
        await img.decode();
        const cv = document.createElement("canvas");
        (cv.width = img.width), (cv.height = img.height);
        const g = cv.getContext("2d");
        g.drawImage(img, 0, 0);
        const d = g.getImageData(0, 0, cv.width, cv.height).data;
        let v = 0;
        for (let i = 0; i < d.length; i += 4) v += (d[i] + d[i + 1] + d[i + 2]) / 3;
        return v / (d.length / 4);
      }, strani.at(-1).slika);
      assert.ok(svetlostSlike > 220, `prepis dobi svetlo stran (${svetlostSlike})`);
      assert.ok((await svetlost(410, 710, 1)).max < 60, "na zaslonu ostane temen papir");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Hitri zapisek (funkcija 27): en dotik z Učne poti ali iz klepeta do prazne strani v zvezku Hitri zapiski", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a);
    const zvezki = () => p.evaluate(async (sid) => (await (await fetch(`/api/students/${sid}/zvezek`)).json()).zvezki, a.sid);
    const odprt = async () => {
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      return p.evaluate(() => ({ naslov: document.querySelector(".zv-naslov")?.textContent.trim() }));
    };
    const naPot = async () => {
      await p.evaluate(() => (document.querySelector('#tabbar [data-view="path"]:not([hidden])') || document.querySelector('[data-view="path"]'))?.click());
      await p.waitForSelector("#view-path:not([hidden])", { timeout: 20000 });
    };
    try {
      // računalnik z miško (brez pisanja): nič se ne ustvari, odpre se knjižnica z razlago
      const pc = await odpri(base, a, { isMobile: false, hasTouch: false, viewport: { width: 1280, height: 800 } });
      try {
        await pc.p.locator("#path-hitri").waitFor({ state: "visible", timeout: 20000 });
        await pc.p.locator("#path-hitri").click();
        await pc.p.locator(".zv-knjiznica").waitFor({ timeout: 20000 });
        await pc.p.locator(".toast", { hasText: "samo gledaš" }).first().waitFor({ timeout: 5000 });
        assert.equal((await zvezki()).length, 0, "brez pisala se zvezek ne ustvari");
      } finally {
        await pc.ctx.close();
      }
      // z Učne poti: zvezek se ustvari, odpre se prazna stran
      await naPot();
      await p.locator("#path-hitri").waitFor({ state: "visible", timeout: 20000 });
      // na ozkem telefonu sta oba gumba v vrstici ob »Učna pot«
      for (const w of [320, 390]) {
        await p.setViewportSize({ width: w, height: 844 });
        const r = await p.evaluate(() => [...document.querySelectorAll("#view-path .path-label-row > *")].map((e) => e.getBoundingClientRect()).map((b) => [b.left, b.right, b.top]));
        assert.ok(r[0][1] <= r[1][0] && r[1][1] <= r[2][0] + 1 && r[2][1] <= w && r.every((b) => Math.abs(b[2] - r[1][2]) < 12), `${w}: ${JSON.stringify(r)}`);
        if (w === 390) await posnetek(p, "56-hitri-zapisek-pot");
      }
      await p.setViewportSize({ width: 820, height: 1180 });
      await p.locator("#path-hitri").click();
      assert.equal((await odprt()).naslov, "Hitri zapiski");
      let z = (await zvezki()).filter((x) => x.naslov === "Hitri zapiski");
      assert.equal(z.length, 1);
      assert.equal(z[0].strani, 1);
      assert.equal(await p.locator(".zv-nazaj").getAttribute("aria-label"), "Nazaj");
      await poteza(p, crta([100, 160], [400, 170]));
      await streznik(p, a.sid, z[0].id);
      // nazaj: tja, od koder je učenec prišel
      await p.locator("[data-zv-nazaj]").click();
      await p.waitForSelector("#view-path:not([hidden])", { timeout: 20000 });
      // iz glave klepeta: nova prazna stran na koncu istega zvezka
      await p.evaluate(() => (document.querySelector('#tabbar [data-view="chat"]:not([hidden])') || document.querySelector('[data-view="chat"]'))?.click());
      await p.waitForSelector("#view-chat:not([hidden])", { timeout: 20000 });
      await p.locator("#chat-hitri").waitFor({ state: "visible", timeout: 20000 });
      await p.locator("#chat-hitri").click();
      await odprt();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[data-i="1"]')?.getAttribute("aria-current") === "page", null, { timeout: 10000 });
      z = (await zvezki()).filter((x) => x.naslov === "Hitri zapiski");
      assert.equal(z.length, 1, "isti zvezek");
      assert.equal(z[0].strani, 2, "nova stran, ker je bila zadnja popisana");
      await posnetek(p, "57-hitri-zapisek-stran");
      await p.locator("[data-zv-nazaj]").click();
      await p.waitForSelector("#view-chat:not([hidden])", { timeout: 20000 });
      // druga naprava (brez zapomnjenega zvezka) najde istega po imenu
      await p.evaluate(() => localStorage.removeItem("evklid.zvezek.hitri"));
      // spet z Učne poti: prazna zadnja stran se uporabi, nove ni
      await naPot();
      await p.locator("#path-hitri").click();
      await odprt();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[data-i="1"]')?.getAttribute("aria-current") === "page", null, { timeout: 10000 });
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "saved", null, { timeout: 15000 });
      z = (await zvezki()).filter((x) => x.naslov === "Hitri zapiski");
      assert.equal(z.length, 1, "po imenu isti zvezek");
      assert.equal(z[0].strani, 2, "prazna zadnja stran ostane ena");
      await p.waitForFunction(() => document.querySelector('.zv-slicica[data-i="1"]')?.getAttribute("aria-current") === "page", null, { timeout: 10000 });
      assert.deepEqual(napake, []);
      // glava klepeta: na telefonu brez ikone (sicer bi Kalkulator padel v drugo vrsto), od 480 px z njo v eni vrsti
      await p.locator("[data-zv-nazaj]").click();
      await p.evaluate(() => (document.querySelector('#tabbar [data-view="chat"]:not([hidden])') || document.querySelector('[data-view="chat"]'))?.click());
      await p.waitForSelector("#view-chat:not([hidden])", { timeout: 20000 });
      await p.setViewportSize({ width: 390, height: 844 });
      await p.locator("#chat-hitri").waitFor({ state: "hidden" });
      await p.setViewportSize({ width: 480, height: 900 });
      await p.locator("#chat-hitri").waitFor({ state: "visible" });
      const glava = await p.evaluate(() => [...document.querySelectorAll(".chat-head > button")].filter((e) => e.getClientRects().length).map((e) => e.getBoundingClientRect().top));
      assert.ok(glava.every((y) => Math.abs(y - glava[0]) < 4), `gumbi glave v eni vrsti ${glava}`);
      // vrstica »Učna pot · Hitri zapisek · Kalkulator« na telefonu 320 v vseh živih jezikih
      await naPot();
      await p.setViewportSize({ width: 320, height: 700 });
      for (const jezik of ["en", "de", "hr", "it", "hu"]) {
        await p.evaluate((j) => localStorage.setItem("evklid.lang", j), jezik);
        await p.reload();
        await p.waitForFunction(() => !document.documentElement.hasAttribute("data-zacetek") && !!document.querySelector("#view-path:not([hidden]), #view-me"), null, { timeout: 60000 });
        await naPot();
        await p.locator("#path-hitri").waitFor({ state: "visible", timeout: 20000 });
        const r = await p.evaluate(() => [...document.querySelectorAll("#view-path .path-label-row > *")].map((e) => e.getBoundingClientRect()).map((b) => [b.left, b.right, b.top, b.height]));
        assert.ok(r[0][1] <= r[1][0] && r[1][1] <= r[2][0] + 1 && r[2][1] <= 320 && r.every((b) => Math.abs(b[2] - r[1][2]) < 12), `${jezik}: ${JSON.stringify(r)}`);
      }
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Elementi (funkcija 28): pripravljeni narisi in shranjen izbor se vstavijo na vidno stran kot izbor", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Elementi" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    const odpriElemente = async () => {
      if (!(await p.locator("[data-elementi]").isVisible()) && (await p.locator("[data-prip]").isVisible())) await p.locator("[data-prip]").click();
      await p.locator("[data-elementi]").click();
      await p.locator(".zv-okence-elementi").waitFor({ state: "visible" });
    };
    // sličica ni prazna: temne točke na svetlem ozadju
    const narisana = (sel) =>
      p.evaluate((sel) => {
        const cv = document.querySelector(sel);
        const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        let n = 0;
        for (let i = 0; i < d.length; i += 4) if (d[i] < 140 && d[i + 1] < 140) n++;
        return n;
      }, sel);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await odpriElemente();
      const d = p.locator(".zv-okence-elementi");
      assert.equal(await d.locator(".zv-element").count(), 3, "trije pripravljeni");
      for (const k of ["koord", "krog", "vezje"]) assert.ok((await narisana(`canvas[data-slicica="v:${k}"]`)) > 50, `sličica ${k}`);
      assert.equal(await d.locator(".zv-elementi-prazno").isVisible(), true, "navodilo, kako shraniš svojega");
      await posnetek(p, "58-elementi");
      // dotik sličice vstavi: poteze na stran, izbrane (okence izbora), na kvadratku
      await d.locator('label:has(input[value="v:koord"])').click();
      await d.waitFor({ state: "detached" });
      await p.locator(".zv-izbor-okence:not([hidden])").waitFor();
      let st = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
      const n = st.length;
      assert.ok(n > 20, `koordinatni sistem ima ${n} potez`);
      assert.equal(st[0].t[0] % 80, 0, "os x se začne na črti kvadratka");
      assert.equal(st[0].t[1] % 80, 0);
      await posnetek(p, "59-element-vstavljen");
      // Razveljavi vzame cel element
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "saved", null, { timeout: 15000 });
      st = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
      assert.equal(st.length, 0, "en korak zgodovine");
      // svoj element: nariši, izberi z lasom, shrani z imenom
      await p.locator('[data-orodje="pero"]').click();
      await poteza(p, crta([100, 300], [200, 300]));
      await poteza(p, crta([150, 260], [150, 340]));
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(150, 300, 80, 70));
      await p.locator('.zv-izbor-okence [data-uredi="element"]').click();
      const ime = p.locator('dialog.zv-okence input[name="naslov"]');
      await ime.fill("Križ");
      assert.ok((await narisana("dialog.zv-okence canvas")) > 20, "predogled elementa");
      await p.locator('dialog.zv-okence button[type="submit"]').click();
      await p.locator(".toast", { hasText: "Shranjeno med elemente" }).first().waitFor({ timeout: 10000 });
      const moji = await p.evaluate(async (sid) => (await (await fetch(`/api/students/${sid}/zvezek/elementi`)).json()).elementi, a.sid);
      assert.equal(moji.length, 1);
      assert.equal(moji[0].ime, "Križ");
      assert.equal(moji[0].vsebina.poteze.length, 2);
      assert.equal(Math.min(moji[0].vsebina.poteze[0].t[0], moji[0].vsebina.poteze[1].t[0]), 0, "levi rob v 0");
      // vstavi svojega (tipkovnica: izbira in »Vstavi«; brez izbire je »Vstavi« onemogočen)
      await p.keyboard.press("Escape");
      await p.locator('[data-orodje="pero"]').click();
      await odpriElemente();
      await d.locator(".zv-elementi-prazno").waitFor({ state: "hidden" });
      assert.equal(await d.locator('button[type="submit"]').isDisabled(), true);
      await d.locator(`input[value="m:${moji[0].id}"]`).focus();
      await p.keyboard.press("Space");
      await p.waitForTimeout(200);
      assert.equal(await d.isVisible(), true, "izbira s tipkovnico še ne vstavi");
      await d.locator('button[type="submit"]').click();
      await d.waitFor({ state: "detached" });
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "saved", null, { timeout: 15000 });
      st = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
      assert.equal(st.length, 4, "dva narisana in dva vstavljena");
      // izbriši svojega (s potrditvijo); na strani ostane
      await p.keyboard.press("Escape");
      await odpriElemente();
      await d.locator("[data-element-brisi]").click();
      await p.locator("dialog.zv-okence button.danger").click();
      await d.locator(".zv-elementi-prazno").waitFor({ state: "visible" });
      assert.equal(await d.locator(".zv-element").count(), 3);
      assert.equal((await p.evaluate(async (sid) => (await (await fetch(`/api/students/${sid}/zvezek/elementi`)).json()).elementi, a.sid)).length, 0);
      await d.locator("[data-zv-preklici]").click();
      assert.equal((await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.length, 4);
      // na dnu strani: element ostane na strani in na kvadratkih
      await p.keyboard.press("Escape");
      await p.locator('[data-orodje="pero"]').click();
      const oder = await p.locator(".zv-oder").boundingBox();
      await p.mouse.move(oder.x + oder.width / 2, oder.y + oder.height / 2);
      for (let k = 0; k < 6; k++) await p.mouse.wheel(0, 1500);
      await p.waitForTimeout(300);
      await p.evaluate(() => document.querySelector("[data-elementi]").click());
      await d.waitFor({ state: "visible" });
      await d.locator('label:has(input[value="v:vezje"])').click();
      await d.waitFor({ state: "detached" });
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "saved", null, { timeout: 15000 });
      st = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.slice(4);
      assert.ok(st.length > 5);
      const tocke = st.flatMap((x) => {
        const o = [];
        for (let k = 0, X = 0, Y = 0; k < x.t.length; k += 3) (X += x.t[k]), (Y += x.t[k + 1]), o.push([X / 4, Y / 4]);
        return o;
      });
      assert.ok(tocke.every(([x, y]) => x >= -1 && x <= 801 && y >= -1 && y <= 1121), "na strani");
      assert.ok(Math.max(...tocke.map(([, y]) => y)) > 900, "pri dnu strani");
      assert.equal(Math.min(...tocke.map(([x]) => x)) % 20, 0, "levi rob na črti kvadratka");
      assert.equal(Math.min(...tocke.map(([, y]) => y)) % 20, 0, "zgornji rob na črti kvadratka");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: besedilo v pisavi (ideja 50): natipkano besedilo postane poteze peresa kot izbor; manjkajoči znaki in zamenjana stran ne vstavijo nič, besedilo ostane", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Pisava", predloga: "crte" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      const tekoca = () => p.evaluate(() => Number(document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i ?? -1));
      const vsehPotez = async () => (await streznik(p, a.sid, z.id)).strani.reduce((n, s) => n + (s.vsebina.poteze || []).length, 0);
      const naStran = async (i) => {
        await p.locator(`.zv-slicica[data-i="${i}"]`).click();
        await p.waitForFunction((i) => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === String(i), i);
      };
      const odpriElemente = async () => {
        if (!(await p.locator("[data-elementi]").isVisible()) && (await p.locator("[data-prip]").isVisible())) await p.locator("[data-prip]").click();
        await p.locator("[data-elementi]").click();
      };
      const okno = p.locator(".zv-okence-elementi");
      const opozorilo = okno.locator('[role="alert"]');
      // strani A in B; pisava se naloži počasi (nadzorovano)
      await p.locator("[data-zv-nova]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 2);
      await naStran(0);
      let spusti;
      const zadrzano = new Promise((r) => (spusti = r));
      await p.route("**/zvezek/pisava.js", async (rt) => (await zadrzano, rt.continue()));
      // izbran je označevalnik: besedilo vseeno dobi pero (ne širine označevalnika)
      await p.locator('[data-orodje="oznacevalec"]').click();
      // potrjeno na A, med nalaganjem pisave preklop na B: nič ne pristane na B (ne na A), okence se odpre z istim besedilom
      await odpriElemente();
      await okno.waitFor({ state: "visible" });
      await okno.locator('textarea[name="besedilo"]').fill("Čaša");
      await okno.locator('button[type="submit"]').click();
      await okno.waitFor({ state: "detached" });
      await naStran(1);
      spusti();
      await okno.waitFor({ state: "visible" });
      assert.equal(await opozorilo.textContent(), SL["zv.elements.textMoved"]);
      assert.equal(await okno.locator('textarea[name="besedilo"]').inputValue(), "Čaša", "besedilo ostane za ponovni poskus");
      assert.equal(await okno.locator('button[type="submit"]').isDisabled(), false);
      await p.waitForTimeout(1500); // shranjevanje čaka 1,2 s
      assert.equal(await vsehPotez(), 0, "ne na B ne na A");
      await p.keyboard.press("Escape");
      await okno.waitFor({ state: "detached" });
      await p.unroute("**/zvezek/pisava.js");
      await naStran(0);
      await odpriElemente();
      await okno.waitFor({ state: "visible" });
      // element, nato tipkanje: zadnje izbrano velja (element ni več izbran), dotik sličice ne vstavi takoj
      await okno.locator('input[name="element"]').first().evaluate((r) => ((r.checked = true), r.dispatchEvent(new Event("change", { bubbles: true }))));
      await okno.locator('textarea[name="besedilo"]').fill("x");
      assert.equal(await okno.locator('input[name="element"]:checked').count(), 0, "tipkanje odznači element");
      await okno.locator(".zv-element-izbira").first().click();
      assert.equal(await okno.isVisible(), true, "z besedilom dotik sličice ne vstavi");
      // izbran element ima prednost: besedilo ostane, a je zatemnjeno (vidno, da se ne vstavi)
      assert.equal(await okno.locator('input[name="element"]:checked').count(), 1);
      assert.equal(await okno.locator(".zv-elementi-besedilo.zv-neizbrano").count(), 1, "besedilo zatemnjeno");
      assert.equal(await okno.locator('textarea[name="besedilo"]').inputValue(), "x");
      await okno.locator('input[name="element"]').first().evaluate((r) => (r.checked = false));
      await okno.locator('textarea[name="besedilo"]').fill("");
      const vstavi = okno.locator('button[type="submit"]');
      assert.equal(await vstavi.isDisabled(), true);
      await okno.getByText(SL["zv.elements.textNote"]).waitFor();
      // znak brez oblike (2π bi postal 2): nič se ne vstavi, okence se odpre znova z razlogom in istim besedilom
      await okno.locator('textarea[name="besedilo"]').fill("2π ☃");
      assert.equal(await vstavi.isDisabled(), false, "z besedilom je »Vstavi« na voljo");
      await vstavi.click();
      await okno.locator('[role="alert"]').waitFor();
      assert.equal(await opozorilo.textContent(), SL["zv.elements.textMissing"].replace("{chars}", "π ☃"));
      assert.equal(await okno.locator('textarea[name="besedilo"]').inputValue(), "2π ☃");
      assert.equal(await vsehPotez(), 0, "spremenjen izraz se ne vstavi");
      // kontrola: šumniki in ≤ se pretvorijo
      await okno.locator('textarea[name="besedilo"]').fill("Čaša đaka a ≤ b\nTo je moj zapis.");
      await okno.locator('button[type="submit"]').click();
      await p.locator(".zv-izbor-okence").waitFor();
      assert.equal(await tekoca(), 0);
      let st;
      for (let k = 0; k < 40 && !(st = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze || []).length; k++) await p.waitForTimeout(150);
      assert.ok(st.length >= 20, `poteze: ${st.length}`);
      assert.ok(st.every((s) => s.o === "pero" && s.b === "modra"), "pero v izbrani barvi");
      const sirine = await p.evaluate(() => JSON.parse(localStorage.getItem("evklid.zvezek.orodja") || "{}").sirina || {});
      assert.ok(st.every((s) => !s.w || s.w === sirine.pero), "širina peresa, ne označevalnika");
      // prva osnovnica 2 točki nad črto (razmik črt 30), ne glede na debelino peresa
      const { besediloVPoteze } = await import("../public/zvezek/pisava.js");
      const { izZapisa } = await import("../public/zvezek/poteza.js");
      const { osnovnica } = besediloVPoteze("Čaša đaka a ≤ b\nTo je moj zapis.");
      const vrh = Math.min(...st.flatMap((s) => izZapisa(s).pts.map((q) => q[1])));
      const crta = vrh + osnovnica + 2;
      assert.ok(Math.abs(crta - Math.round(crta / 30) * 30) <= 0.6, `osnovnica ${vrh + osnovnica}`);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/77-besedilo-pisava.png` });
      // vstavljanje je en korak: en »Razveljavi« odstrani vse besedilo
      await p.locator("[data-razveljavi]").click();
      for (let k = 0; k < 40 && (await vsehPotez()); k++) await p.waitForTimeout(150);
      assert.equal(await vsehPotez(), 0, "en korak Razveljavi");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
    // zvezek se zapre, preden se pisava naloži (svež brskalnik: pisava še ni naložena): nič se ne vstavi, okence se ne
    // odpre nad knjižnico
    const b = await odpri(base, a);
    try {
      await vZvezek(b.p);
      await b.p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await b.p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      let spusti;
      const zadrzano = new Promise((r) => (spusti = r));
      await b.p.route("**/zvezek/pisava.js", async (rt) => (await zadrzano, rt.continue()));
      if (!(await b.p.locator("[data-elementi]").isVisible()) && (await b.p.locator("[data-prip]").isVisible())) await b.p.locator("[data-prip]").click();
      await b.p.locator("[data-elementi]").click();
      const okno = b.p.locator(".zv-okence-elementi");
      await okno.locator('textarea[name="besedilo"]').fill("Čaša");
      await okno.locator('button[type="submit"]').click();
      await okno.waitFor({ state: "detached" });
      await b.p.locator("[data-zv-nazaj]").click();
      await b.p.locator(".zv-urejevalnik").waitFor({ state: "detached" });
      spusti();
      await b.p.waitForResponse("**/zvezek/pisava.js");
      await b.p.waitForTimeout(1500); // shranjevanje čaka 1,2 s
      assert.equal(await okno.count(), 0, "okence se ne odpre nad knjižnico");
      const zaprt = await b.p.evaluate(async ([sid, zid]) => (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json(), [a.sid, z.id]);
      assert.equal(zaprt.strani.reduce((n, s) => n + (s.vsebina.poteze || []).length, 0), 0, "nič v zaprt zvezek");
      assert.deepEqual(b.napake, []);
    } finally {
      await b.ctx.close();
    }
  });
});


test("Zvezek: Danes ponovi (funkcija 11): sklopi kartic iz napak na vrsti v knjižnici, dotik začne ponavljanje", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const kartica = (topic, front) => a.c(`/api/students/${a.sid}/flashcards`, { method: "POST", body: { source: "zvezek", topic, front, back: "Poišči napako." } });
    // sklop je »Zvezek« v jeziku vmesnika, brez imena zvezka (pregled #1401); kartica v drugem jeziku je svoj sklop
    assert.equal((await kartica("Zvezek", "Je ta korak pravilen? 2x = 6 ⇒ x = 4")).status, 201);
    assert.equal((await kartica("Zvezek", "Je ta korak pravilen? x² = 9 ⇒ x = 3")).status, 201);
    assert.equal((await kartica("Notebook", "Je ta korak pravilen? α + β = 90°")).status, 201);
    // lastna kartica ni iz zvezka: ne šteje
    assert.equal((await a.c(`/api/students/${a.sid}/flashcards`, { method: "POST", body: { front: "Lastna", back: "x" } })).status, 201);
    await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Algebra" } });
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 } });
    try {
      await vZvezek(p);
      const ponovi = p.locator(".zv-ponovi:not([hidden])");
      await ponovi.waitFor({ timeout: 20000 });
      assert.match(await ponovi.innerText(), /Na vrsti danes: 3\./);
      const sklopi = ponovi.locator(".zv-ponovi-sklop");
      assert.deepEqual(await sklopi.allInnerTexts(), ["Zvezek\n2", "Notebook\n1"], "največ kartic najprej");
      assert.equal(await sklopi.first().getAttribute("aria-label"), "Zvezek, na vrsti: 2");
      await posnetek(p, "12-ponovi");
      // dotik sklopa odpre Kartice in takoj začne ponavljati le ta sklop
      await sklopi.first().click();
      await p.waitForSelector("#view-cards:not([hidden]) .fc-front", { timeout: 20000 });
      assert.match(await p.locator(".fc-count").innerText(), /^1 \/ 2$/);
      assert.match(await p.locator(".fc-front").innerText(), /Je ta korak pravilen\?/);
      await posnetek(p, "13-ponovi-kartica");
      // »Končaj« vrne v zvezek (ne v pregled Kartic), knjižnica pa še vedno kaže oba sklopa (ocena ni bila dana)
      assert.equal((await p.locator(".fc-exit").innerText()).trim(), "Končaj");
      await p.locator(".fc-exit").click();
      await p.locator(".zv-ponovi:not([hidden])").waitFor({ timeout: 20000 });
      // dokončan sklop: gumb na koncu vaje pravi »Nazaj v zvezek«
      await p.locator(".zv-ponovi-sklop").last().click();
      await p.waitForSelector("#view-cards:not([hidden]) .fc-flip", { timeout: 20000 });
      await p.locator(".fc-flip").click();
      await p.locator('.fc-grade:not([inert]) [data-act="know"]').click();
      await p.locator(".fc-done [data-back]", { hasText: "Nazaj v zvezek" }).click();
      await p.locator(".zv-ponovi-sklop", { hasText: "Zvezek" }).waitFor({ timeout: 20000 });
      assert.equal(await p.locator(".zv-ponovi-sklop", { hasText: "Notebook" }).count(), 0, "ponovljena kartica ni več na vrsti");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Preveri mojo skico (funkcija se prebere, lastnosti izračuna kalkulator, ocena v rob)", opts, async () => {
  const ocena = { ocena: "narobe", text: "Teme je pri (0, −4), na skici je nad osjo x." };
  await withServer(
    ["y=x^2-4"],
    async ({ base, signup }) => {
      const a = await signup(A);
      const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Skica" } })).body.zvezek;
      const { ctx, p, napake } = await odpri(base, a);
      try {
        await vZvezek(p);
        await p.locator(`[data-zv-odpri="${z.id}"]`).click();
        await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
        await napisiRacun(p, 100, 200);
        await p.locator('[data-orodje="laso"]').click();
        await poteza(p, elipsa(126, 215, 60, 40));
        await p.locator('.zv-izbor-okence [data-namen="skica"]').click();
        await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="skica"]')?.disabled, null, { timeout: 15000 });
        await p.locator('.zv-prepis [data-dejanje="skica"]').click();
        const el = p.locator('.zv-predmet[data-vrsta="namig"]');
        await el.waitFor({ state: "visible", timeout: 15000 });
        assert.equal((await el.textContent()).trim(), `✗ ${ocena.text}`);
        // model dobi funkcijo in lastnosti pravega grafa, ki jih je izračunal kalkulator
        assert.equal(ocena.dobil.vnos, "y=x^2-4");
        assert.match(ocena.dobil.lastnosti, /ničle: x = -2, x = 2/);
        assert.match(ocena.dobil.lastnosti, /minimum: \(0, -4\)/);
        await posnetek(p, "15-skica");
        const shranjeno = await streznik(p, a.sid, z.id);
        assert.equal(shranjeno.strani[0].vsebina.predmeti.find((x) => x.vrsta === "namig")?.vnos, `✗ ${ocena.text}`);
        assert.deepEqual(napake, []);
      } finally {
        await ctx.close();
      }
    },
    { skice: [ocena] },
  );
});

test("Zvezek: Preveri skico z Enter le preveri (krožnica ne nariše pravega grafa)", opts, async () => {
  const skice = [];
  await withServer(
    ["x^2+y^2=4"],
    async ({ base, signup }) => {
      const a = await signup(A);
      const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Skica" } })).body.zvezek;
      const { ctx, p, napake } = await odpri(base, a);
      try {
        await vZvezek(p);
        await p.locator(`[data-zv-odpri="${z.id}"]`).click();
        await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
        await napisiRacun(p, 100, 200);
        await p.locator('[data-orodje="laso"]').click();
        await poteza(p, elipsa(126, 215, 60, 40));
        await p.locator('.zv-izbor-okence [data-namen="skica"]').click();
        const polje = p.locator(".zv-prepis input");
        await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "x^2+y^2=4", null, { timeout: 15000 });
        await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="graf"]')?.disabled, null, { timeout: 15000 });
        assert.equal(await p.locator('.zv-prepis [data-dejanje="skica"]').isDisabled(), true, "krožnica ni graf funkcije y = f(x)");
        await polje.press("Enter");
        await p.waitForTimeout(300);
        assert.equal(await p.locator(".zv-prepis").isVisible(), true, "plošča ostane odprta");
        assert.equal(await p.locator(".zv-predmet").count(), 0, "Enter ne nariše pravega grafa");
        // funkcija: Enter preveri skico; ponaredek je ne zna oceniti → obvestilo, nič na strani
        await polje.fill("y=2x");
        await polje.press("Enter");
        await p.waitForFunction(() => /zanesljivo preveriti/.test(document.querySelector("#toast")?.textContent || ""), null, { timeout: 15000 });
        assert.equal(await p.locator(".zv-predmet").count(), 0);
        assert.deepEqual(napake, []);
      } finally {
        await ctx.close();
      }
    },
    { skice },
  );
});

test("Zvezek: spremenljivke na strani (a = 5 zgoraj, računi nižje ga uporabijo in se osvežijo)", opts, async () => {
  await withServer(["a=5", "2a+1"], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Spremenljivke" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    const polje = p.locator(".zv-prepis input");
    const izracunaj = async (y) => {
      await napisiRacun(p, 100, y);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, y + 15, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value, null, { timeout: 15000 });
    };
    const besedila = () => p.evaluate(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="racun"]')].map((e) => e.textContent.replace(/\s+/g, "")));
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await izracunaj(200);
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.locator('.zv-predmet[data-vrsta="racun"]').waitFor({ state: "visible", timeout: 15000 });
      await izracunaj(300);
      // predogled že pozna a = 5
      await p.waitForFunction(() => /11/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="racun"]').length === 2, null, { timeout: 15000 });
      await p.waitForFunction(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="racun"]')].some((e) => /11/.test(e.textContent)), null, { timeout: 15000 });
      await posnetek(p, "11-spremenljivke");
      // popravek a = 5 → a = 2 (laso na predmet): račun nižje se osveži na 5
      await p.locator('[data-orodje="laso"]').click();
      const sredina = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const el = [...document.querySelectorAll('.zv-predmet[data-vrsta="racun"]')].sort((x, y) => x.getBoundingClientRect().top - y.getBoundingClientRect().top)[0];
        const b = el.getBoundingClientRect();
        return [(b.left + b.width / 2 - r.left) / ks + kx, (b.top + b.height / 2 - r.top) / ks + ky];
      });
      await poteza(p, [sredina, [sredina[0] + 1, sredina[1]]]);
      await p.locator(".zv-prepis").waitFor({ state: "visible" });
      assert.equal(await polje.inputValue(), "a=5");
      await polje.fill("a=2");
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="racun"]')?.disabled, null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.waitForFunction(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="racun"]')].some((e) => /^=?5$/.test(e.textContent.replace(/\s+/g, ""))), null, { timeout: 15000 });
      // razveljavi vrne a = 5 in 11
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="racun"]')].some((e) => /11/.test(e.textContent)), null, { timeout: 15000 });
      assert.ok((await besedila()).length === 2);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: drsnik na grafu (y = a·x²: drsnik za a, graf se riše sproti, spuščen zapiše vrednost)", opts, async () => {
  await withServer(["y=a x^2"], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Drsnik" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="graf"]').click();
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="graf"]')?.disabled, null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="graf"]').click();
      const drsnik = p.locator('.zv-predmet[data-vrsta="graf"] .zv-drsniki input[data-par="a"]');
      await drsnik.waitFor({ state: "visible", timeout: 20000 });
      assert.equal(await p.locator(".zv-drsniki span").textContent(), "a = 1,00");
      const slika = () => p.evaluate(() => document.querySelector('.zv-predmet[data-vrsta="graf"] canvas').toDataURL());
      const prej = await slika();
      // drsnik je na vrhu (plast svežih potez ga ne prekrije): pravi poteg z miško
      const b = await drsnik.boundingBox();
      const [cx, cy] = [b.x + b.width / 2, b.y + b.height / 2];
      assert.equal(await p.evaluate(([x, y]) => document.elementFromPoint(x, y)?.dataset.par, [cx, cy]), "a");
      await p.mouse.move(cx, cy);
      await p.mouse.down();
      for (let k = 1; k <= 8; k++) await p.mouse.move(cx - (k * b.width) / 32, cy);
      await p.waitForFunction((s) => document.querySelector('.zv-predmet[data-vrsta="graf"] canvas')?.toDataURL() !== s, prej, { timeout: 15000 });
      await p.mouse.up();
      const vrednost = Math.round(Number(await drsnik.inputValue()) * 1e4) / 1e4;
      assert.ok(vrednost < 0, `a = ${vrednost}`);
      let s;
      await p.waitForFunction(() => document.querySelector(".zv-drsniki span")?.textContent !== "a = 1,00");
      await p.waitForFunction((v) => Number(document.querySelector('.zv-predmet[data-vrsta="graf"] .zv-drsniki input')?.value) === v && document.querySelector(".zv-stanje")?.dataset.stanje === "saved", vrednost, { timeout: 15000 });
      // nastavljena vrednost: −2,5 (s tipkovnico in dogodkom, kot na računalniku)
      await drsnik.evaluate((el) => {
        el.value = "-2.5";
        el.dispatchEvent(new Event("input", { bubbles: true }));
        el.dispatchEvent(new Event("change", { bubbles: true }));
      });
      await p.waitForFunction(() => document.querySelector(".zv-drsniki span")?.textContent === "a = −2,50");
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="graf"] .zv-drsniki input')?.value === "-2.5" && document.querySelector('.zv-predmet[data-vrsta="graf"]')?.dataset.ok === "1", null, { timeout: 15000 });
      await p.waitForTimeout(800);
      await posnetek(p, "12-drsnik");
      s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani[0].vsebina.predmeti.map((x) => x.par), [{ a: -2.5 }]);
      // en sam korak zgodovine za poteg in en za −2,5: razveljavi vrne vrednost s potega
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction((v) => Number(document.querySelector('.zv-predmet[data-vrsta="graf"] .zv-drsniki input')?.value) === v, vrednost, { timeout: 15000 });
      // razveljavi vrne a = 1
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => document.querySelector(".zv-drsniki span")?.textContent === "a = 1,00", null, { timeout: 15000 });
      s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani[0].vsebina.predmeti.map((x) => x.par), [{ a: 1 }]);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: točke na grafu (dotik temena ga označi s koordinatami, ponoven dotik oznako odstrani)", opts, async () => {
  await withServer(["y=x^2-4"], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Točke" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="graf"]').click();
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="graf"]')?.disabled, null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="graf"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="graf"]')?.dataset.tocke, null, { timeout: 20000 });
      const tocke = Object.fromEntries((await p.locator('.zv-predmet[data-vrsta="graf"]').getAttribute("data-tocke")).split(" ").map((t) => [t.split(":")[0], t.split(":")[1].split(",").map(Number)]));
      // teme (0; −4) je hkrati presečišče z osjo y, ničli ±2
      assert.deepEqual(Object.keys(tocke).sort(), ["0ext0", "0root0", "0root1"]);
      let s = await streznik(p, a.sid, z.id);
      const g = s.strani[0].vsebina.predmeti[0];
      const potez = s.strani[0].vsebina.poteze.length;
      await p.locator('[data-orodje="pero"]').click();
      const dotik = async ([px, py]) => poteza(p, [[g.x + px + 3, g.y + py - 2], [g.x + px + 3.4, g.y + py - 2]]);
      const slika = () => p.evaluate(() => document.querySelector('.zv-predmet[data-vrsta="graf"] canvas').toDataURL());
      const prej = await slika();
      await dotik(tocke["0ext0"]);
      await p.waitForFunction(() => /\(0; −4\)/.test(document.querySelector('.zv-predmet[data-vrsta="graf"]')?.getAttribute("aria-label")), null, { timeout: 15000 });
      await dotik(tocke["0root1"]);
      await p.waitForFunction(() => /\(2; 0\)/.test(document.querySelector('.zv-predmet[data-vrsta="graf"]')?.getAttribute("aria-label")), null, { timeout: 15000 });
      assert.notEqual(await slika(), prej);
      await posnetek(p, "13-tocke");
      s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani[0].vsebina.predmeti.map((x) => x.oz), [["0ext0", "0root1"]]);
      // dotik ni pustil pike na strani
      assert.equal(s.strani[0].vsebina.poteze.length, potez);
      // ponoven dotik oznako odstrani, razveljavi jo vrne
      await dotik(tocke["0ext0"]);
      await p.waitForFunction(() => !/−4/.test(document.querySelector('.zv-predmet[data-vrsta="graf"]')?.getAttribute("aria-label")), null, { timeout: 15000 });
      s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani[0].vsebina.predmeti.map((x) => x.oz), [["0root1"]]);
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => /\(0; −4\)/.test(document.querySelector('.zv-predmet[data-vrsta="graf"]')?.getAttribute("aria-label")), null, { timeout: 15000 });
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: tabela vrednosti po kvadratkih (y = x² − 4: x od −3 do 3, y izračuna Evklid)", opts, async () => {
  await withServer(["y=x^2-4"], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Tabela" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="tabela"]').click();
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="tabela"]')?.disabled, null, { timeout: 15000 });
      assert.ok(await p.locator('.zv-prepis [data-dejanje="tabela"]').evaluate((b) => b.classList.contains("primary")));
      await p.locator('.zv-prepis [data-dejanje="tabela"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="tabela"]')?.dataset.ok === "1", null, { timeout: 20000 });
      const opis = await p.locator('.zv-predmet[data-vrsta="tabela"]').getAttribute("aria-label");
      assert.match(opis, /−3 → 5, −2 → 0, −1 → −3, 0 → −4, 1 → −3, 2 → 0, 3 → 5/);
      await posnetek(p, "14-tabela");
      const s = await streznik(p, a.sid, z.id);
      const t = s.strani[0].vsebina.predmeti[0];
      assert.equal(t.vrsta, "tabela");
      assert.deepEqual(t.xs, [-3, -2, -1, 0, 1, 2, 3]);
      // na kvadratkih kara (20 točk): kot narisana v zvezek
      for (const v of [t.x, t.y, t.w, t.h]) assert.equal(v % 20, 0, JSON.stringify(t));
      // laso na tabelo jo odpre za urejanje; nov zapis da nove vrednosti
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[t.x + 30, t.y + 20], [t.x + 31, t.y + 20]]);
      const polje = p.locator(".zv-prepis input");
      await polje.waitFor({ state: "visible" });
      assert.equal(await polje.inputValue(), "y=x^2-4");
      await polje.fill("y=2x+1");
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="tabela"]')?.disabled, null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="tabela"]').click();
      await p.waitForFunction(() => /0 → 1, 1 → 3/.test(document.querySelector('.zv-predmet[data-vrsta="tabela"]')?.getAttribute("aria-label")), null, { timeout: 20000 });
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek 2: neprebran zapis se vpiše s tipkami; Prekliči ne doda ničesar", opts, async () => {
  await withServer([null], async ({ base, signup, slike }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Fizika" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      await p.locator('[data-orodje="laso"]').click();
      // Laso, ki ne zajame ničesar, ne odpre okenca.
      await poteza(p, elipsa(500, 700, 60, 40));
      assert.equal(await p.locator(".zv-izbor-okence").isVisible(), false);
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="graf"]').click();
      await p.waitForFunction(() => /prebrati/.test(document.querySelector(".zv-prepis-stanje")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(slike.length, 1);
      const polje = p.locator(".zv-prepis input");
      assert.equal(await polje.inputValue(), "");
      await polje.fill("2,5*4");
      await p.waitForFunction(() => /10/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(await p.locator('.zv-prepis [data-dejanje="graf"]').isDisabled(), true, "število nima grafa");
      assert.equal(await p.locator(".zv-prepis-koti").isVisible(), false, "brez kotov ni izbire stopinj");
      // Koti: privzeto stopinje, izbira radianov spremeni rezultat.
      await polje.fill("sin(30)");
      await p.waitForFunction(() => /0,5/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(await p.locator('.zv-prepis-koti [data-koti="deg"]').getAttribute("aria-pressed"), "true");
      await p.locator('.zv-prepis-koti [data-koti="rad"]').click();
      await p.waitForFunction(() => /0,988/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      // Esc zapre ploščo.
      await p.keyboard.press("Escape");
      await p.locator(".zv-prepis").waitFor({ state: "detached" });
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();
      await p.locator(".zv-prepis").waitFor({ state: "visible" });
      await p.locator(".zv-prepis [data-zapri]").click();
      assert.equal(await p.locator(".zv-prepis").count(), 0);
      assert.equal(await p.locator(".zv-predmet").count(), 0);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek 2: zapis starejšega odjemalca (brez pr: 1) ne izbriše Evklidovih predmetov", async () => {
  await withServer([], async ({ signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "M" } })).body.zvezek;
    const pot = `/api/students/${a.sid}/zvezek/${z.id}`;
    const st = (await a.c(pot)).body.strani[0];
    const predmet = { vrsta: "racun", id: "p1", x: 200, y: 300, v: 24, vnos: "2+3", c: 1 };
    let r = await a.c(`${pot}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [], predmeti: [predmet], pr: 1 }, razlicica: st.razlicica } });
    assert.equal(r.status, 200, JSON.stringify(r.body));
    // stari odjemalec: predmeti: [] brez oznake → predmeti ostanejo
    r = await a.c(`${pot}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [{ o: "pero", b: "modra", d: 0, t: [400, 400, 50, 4, 4, 0] }], predmeti: [] }, razlicica: r.body.razlicica } });
    assert.equal(r.status, 200);
    let v = (await a.c(pot)).body.strani[0].vsebina;
    assert.equal(v.poteze.length, 1);
    assert.deepEqual(v.predmeti, [predmet]);
    // nov odjemalec: izbris predmetov velja
    r = await a.c(`${pot}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [], predmeti: [], pr: 1 }, razlicica: r.body.razlicica } });
    v = (await a.c(pot)).body.strani[0].vsebina;
    assert.deepEqual(v.predmeti, []);
    assert.equal(v.pr, undefined, "oznaka se ne shrani");
  });
});

test("Zvezek: računi z enotami (5 km + 300 m = 5,3 km; 72 km/h → m/s = 20 m/s; različni količini ne gresta skupaj)", opts, async () => {
  await withServer(["5 km + 300 m", "72 km/h → m/s", "5 m + 2 s"], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Fizika" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    const izberi = async (y) => {
      await napisiRacun(p, 100, y);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, y + 15, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value, null, { timeout: 15000 });
    };
    const rezultati = () => p.evaluate(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="racun"]')].map((e) => e.textContent.replace(/\s+/g, "")));
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await izberi(200);
      await p.waitForFunction(() => /5,3/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="racun"]').length === 1, null, { timeout: 15000 });
      await izberi(320);
      await p.waitForFunction(() => /20/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="racun"]').length === 2, null, { timeout: 15000 });
      await p.waitForFunction(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="racun"]')].some((e) => /20m\/s/.test(e.textContent.replace(/\s+/g, ""))), null, { timeout: 15000 });
      const r = await rezultati();
      assert.ok(r.some((x) => /5,3km/.test(x)), JSON.stringify(r));
      await posnetek(p, "20-enote");
      // metri in sekunde: sporočilo kalkulatorja, nič se ne zapiše
      await izberi(440);
      await p.waitForFunction(() => /enot/i.test(document.querySelector(".zv-prepis")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(await p.locator('.zv-prepis [data-dejanje="racun"]').isDisabled(), true);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: jeziček strani se shrani, starejši odjemalec (brez pj: 1) ga ne izbriše, nov ga lahko odstrani", async () => {
  await withServer([], async ({ signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "M" } })).body.zvezek;
    const pot = `/api/students/${a.sid}/zvezek/${z.id}`;
    const st = (await a.c(pot)).body.strani[0];
    const jz = { ime: "Odvodi", b: 2 };
    let r = await a.c(`${pot}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [], predmeti: [], pr: 1, pj: 1, jz }, razlicica: st.razlicica } });
    assert.equal(r.status, 200, JSON.stringify(r.body));
    assert.deepEqual((await a.c(pot)).body.strani[0].vsebina.jz, jz);
    r = await a.c(`${pot}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [{ o: "pero", b: "modra", d: 0, t: [400, 400, 50, 4, 4, 0] }], predmeti: [], pr: 1 }, razlicica: r.body.razlicica } });
    assert.equal(r.status, 200);
    let v = (await a.c(pot)).body.strani[0].vsebina;
    assert.equal(v.poteze.length, 1);
    assert.deepEqual(v.jz, jz, "starejši odjemalec jeziček pusti");
    r = await a.c(`${pot}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [], predmeti: [], pr: 1, pj: 1, jz: { ime: "", b: 0 } }, razlicica: r.body.razlicica } });
    assert.equal(r.status, 400, "neveljaven jeziček");
    r = await a.c(`${pot}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [], predmeti: [], pr: 1, pj: 1 }, razlicica: (await a.c(pot)).body.strani[0].razlicica } });
    assert.equal(r.status, 200);
    v = (await a.c(pot)).body.strani[0].vsebina;
    assert.equal(v.jz, undefined, "nov odjemalec jeziček odstrani");
    assert.equal(v.pj, undefined, "oznaka se ne shrani");
  });
});

test("Zvezek: kazalo in jezički (ime in barva strani, jeziček ob robu in na sličici, skok na stran)", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Analiza" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    const tekoca = () => p.evaluate(() => Number(document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i ?? -1));
    const jezicek = async (ime, barva) => {
      await p.locator("[data-zv-kazalo]").click();
      await p.locator(".zv-okence-kazalo input[name=ime]").fill(ime);
      if (barva !== undefined) await p.locator(`.zv-okence-kazalo input[name=b][value="${barva}"]`).check({ force: true });
      await p.locator('.zv-okence-kazalo button[value="ok"]').click();
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
    };
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      assert.equal(await p.locator(".zv-jezicki").isHidden(), true, "brez jezičkov ni traku");
      await p.locator("[data-zv-kazalo]").click();
      await p.locator(".zv-okence-kazalo").getByText("Še nobena stran nima jezička", { exact: false }).waitFor();
      await p.keyboard.press("Escape");
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
      await jezicek("Limite", 0);
      await p.locator(".zv-jezicek").waitFor();
      for (const ime of ["Odvodi", "Integrali"]) {
        await p.locator("[data-zv-nova]").click();
        await p.waitForFunction((n) => document.querySelectorAll(".zv-slicica").length === n, ime === "Odvodi" ? 2 : 3);
        await jezicek(ime, ime === "Odvodi" ? 3 : undefined);
      }
      await p.waitForFunction(() => document.querySelectorAll(".zv-jezicek").length === 3);
      assert.equal(await p.locator(".zv-jez-trak").count(), 3);
      assert.equal(await tekoca(), 2);
      assert.equal(await p.locator('.zv-jezicek[aria-current="page"]').textContent(), "Integrali");
      await p.locator(".zv-jezicek", { hasText: "Limite" }).click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "0");
      // kazalo: seznam, skok na stran 2
      await p.locator("[data-zv-kazalo]").click();
      assert.deepEqual(await p.locator(".zv-kazalo-ime").allTextContents(), ["Limite", "Odvodi", "Integrali"]);
      await posnetek(p, "21-kazalo");
      // ime, natipkano pred dotikom strani v seznamu, se shrani
      await p.locator(".zv-okence-kazalo input[name=ime]").fill("Limite in zveznost");
      await p.locator(".zv-kazalo-vnos", { hasText: "Odvodi" }).click();
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "1");
      await p.locator(".zv-jezicek", { hasText: "Limite in zveznost" }).waitFor();
      // strežnik: jezički shranjeni; prazno ime jeziček odstrani
      // iskanje (ideja 15): »ZVEZNOST« brez strešic najde stran 1, Enter skoči nanjo
      await p.locator("[data-zv-kazalo]").click();
      await p.locator(".zv-okence-kazalo input[name=q]").fill("ZVEZNOST");
      await p.locator(".zv-zadetek").first().waitFor();
      assert.equal(await p.locator(".zv-zadetek").count(), 1);
      assert.equal(await p.locator(".zv-kazalo-telo").isHidden(), true);
      await posnetek(p, "26-iskanje");
      await p.locator(".zv-okence-kazalo input[name=q]").press("Enter");
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "0");
      await p.locator(".zv-jezicek", { hasText: "Odvodi" }).click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "1");
      const s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani.map((x) => x.vsebina.jz), [{ ime: "Limite in zveznost", b: 0 }, { ime: "Odvodi", b: 3 }, { ime: "Integrali", b: 4 }]);
      await posnetek(p, "21-jezicki");
      await jezicek("");
      await p.waitForFunction(() => document.querySelectorAll(".zv-jezicek").length === 2);
      await p.waitForFunction(async ([sid, zid]) => !(await (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json()).strani[1].vsebina.jz, [a.sid, z.id], { timeout: 15000, polling: 300 });
      // brez povezave: jeziček ostane na napravi in ga ponovno odprt zvezek pokaže in pošlje strežniku
      await p.route("**/strani/**", (r) => (r.request().method() === "PUT" ? r.abort() : r.continue()));
      await jezicek("Brez povezave", 5);
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "offline", null, { timeout: 15000 });
      await p.unroute("**/strani/**");
      await p.reload();
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await p.locator(".zv-jezicek", { hasText: "Brez povezave" }).waitFor();
      await p.waitForFunction(async ([sid, zid]) => (await (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json()).strani[1].vsebina.jz?.ime === "Brez povezave", [a.sid, z.id], { timeout: 15000, polling: 300 });
      assert.deepEqual(napake.filter((m) => !/Failed to load resource|ERR_FAILED/.test(m)), []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: PDF in tisk (stran kot vektorska slika z Evklidovim zapisom, cel zvezek, en list A4 na stran)", opts, async () => {
  await withServer(["2+3", "y=x^2"], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Moj PDF" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    await p.addInitScript(() => (window.print = () => (window.__tiskano = (window.__tiskano || 0) + 1)));
    try {
      await p.reload();
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p, 100, 200);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();
      await p.waitForFunction(() => document.querySelector(".zv-prepis-rez")?.textContent, null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="racun"]').length === 1, null, { timeout: 15000 });
      await napisiRacun(p, 100, 500);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 515, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="graf"]').click();
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="graf"]')?.disabled, null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="graf"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="graf"] canvas'), null, { timeout: 20000 });
      await p.locator('[data-orodje="pero"]').click();
      // ena stran: brez izbire obsega
      await p.locator("[data-zv-tisk]").click();
      assert.equal(await p.locator('.zv-okence-izvoz input[name="obseg"]').count(), 0);
      await p.locator('.zv-okence-izvoz button[value="ok"]').click();
      await p.waitForFunction(() => window.__tiskano === 1, null, { timeout: 20000 });
      assert.equal(await p.locator(".zv-tisk-stran").count(), 1);
      assert.match(await p.locator('.zv-tisk .zv-predmet[data-vrsta="racun"]').textContent(), /5/, "zapis izrisan pred tiskom");
      assert.equal(await p.evaluate(() => document.title), "Moj PDF", "ime datoteke PDF");
      assert.equal(await p.locator(".zv-tisk svg path").count(), 2 + 8, "papir, delitev in osem potez");
      // graf: izrisan, platno postane slika (pomnilnik)
      assert.equal(await p.locator('.zv-tisk [data-vrsta="graf"] canvas').count(), 0);
      assert.ok(await p.evaluate(() => [...document.querySelectorAll('.zv-tisk [data-vrsta="graf"] img')].some((i) => i.complete && i.naturalWidth >= 600)), "graf kot slika v ostrini 2");
      // druga stran, cel zvezek
      await p.locator("[data-zv-nova]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 2);
      await poteza(p, crta([100, 100], [500, 400]));
      await p.locator("[data-zv-tisk]").click();
      await p.locator('.zv-okence-izvoz input[value="vse"]').check();
      await p.locator('.zv-okence-izvoz button[value="ok"]').click();
      await p.waitForFunction(() => window.__tiskano === 2, null, { timeout: 20000 });
      assert.equal(await p.locator(".zv-tisk").count(), 1, "prejšnja priprava odstranjena");
      assert.equal(await p.locator(".zv-tisk-stran").count(), 2);
      await p.emulateMedia({ media: "print" });
      assert.equal(await p.locator(".zv-urejevalnik").isVisible(), false, "ob tisku samo strani");
      await posnetek(p, "22-tisk");
      await p.emulateMedia({ media: null }); // »screen« bi veljal tudi za PDF
      // pravi PDF (Chromium): en list A4 na stran zvezka; po tisku (afterprint) se priprava pospravi
      const pdf = await p.pdf({ preferCSSPageSize: true, printBackground: true });
      if (POSNETKI) fs.writeFileSync(`${POSNETKI}/22-tisk.pdf`, pdf);
      assert.equal((pdf.toString("latin1").match(/\/Type\s*\/Page[^s]/g) || []).length, 2, "dva lista");
      // pospravi se ob prvem dotiku po tisku (afterprint na telefonu lahko pride prezgodaj)
      assert.equal(await p.locator(".zv-tisk").count(), 1);
      await p.mouse.click(5, 5);
      await p.waitForFunction(() => !document.querySelector(".zv-tisk"));
      assert.equal(await p.evaluate(() => document.title) === "Moj PDF", false, "naslov vrnjen");
      // skriti Evklidovi zapisi se ne natisnejo
      await p.locator("[data-evklid]").click();
      await p.locator("[data-zv-tisk]").click();
      await p.locator('.zv-okence-izvoz input[value="stran"]').check();
      await p.locator('.zv-okence-izvoz button[value="ok"]').click();
      await p.waitForFunction(() => window.__tiskano === 3, null, { timeout: 20000 });
      assert.equal(await p.locator(".zv-tisk .zv-predmet").count(), 0);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Kartice iz zvezka (ideja 19): vir »zvezek« s sklopom, prazen ali rezerviran sklop zavrnjen, drug vir ostane »own«", async () => {
  await withServer([], async ({ signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/flashcards`;
    let r = await a.c(pot, { method: "POST", body: { source: "zvezek", topic: " Zvezek:\nAnaliza ", front: "Je ta korak pravilen? `x=1` ⇒ `x=2`", back: "Ni." } });
    assert.equal(r.status, 201, JSON.stringify(r.body));
    assert.equal(r.body.source, "zvezek");
    assert.equal(r.body.topic, "Zvezek", "ime zvezka se ne shrani v nešifriran sklop (AUDIT-178)");
    r = await a.c(pot, { method: "POST", body: { source: "zvezek", topic: " Zvezek:\nAnaliza ", front: "Je ta korak pravilen? `x=1` ⇒ `x=2`", back: "Ni." } });
    assert.equal(r.status, 409, "isti korak drugič ne");
    for (const topic of ["", "   ", "__own", undefined, 5]) {
      r = await a.c(pot, { method: "POST", body: { source: "zvezek", topic, front: `F ${String(topic)}`, back: "B" } });
      assert.equal(r.status, 400, String(topic));
    }
    r = await a.c(pot, { method: "POST", body: { source: "tutor", topic: "Odvodi", front: "Kaj je odvod?", back: "Hitrost spreminjanja." } });
    assert.equal(r.status, 201);
    assert.equal(r.body.source, "own");
    assert.equal(r.body.topic, null);
  });
});

test("Zvezek: iskanje po rokopisu (ideja 15): stran, ki miruje, se v ozadju prepiše enkrat na različico, iskanje jo najde (tudi samo za branje)", opts, async () => {
  const rokopisi = ["Kvadratna enačba ima dve rešitvi", "Odvod produkta"];
  await withServer(
    [],
    async ({ base, signup, strani }) => {
      const a = await signup(A);
      const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Algebra" } })).body.zvezek;
      const { ctx, p, napake } = await odpri(base, a);
      const pocakajPrepis = async (n) => {
        for (let k = 0; k < 100 && strani.length < n; k++) await p.waitForTimeout(100);
        assert.equal(strani.length, n);
      };
      try {
        await p.clock.install();
        await vZvezek(p);
        await p.locator(`[data-zv-odpri="${z.id}"]`).click();
        await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
        await poteza(p, crta([100, 160], [400, 170]));
        await poteza(p, crta([100, 200], [380, 210]));
        await streznik(p, a.sid, z.id);
        // dve potezi: premalo za prepis
        await p.clock.runFor(70_000);
        await p.waitForTimeout(300);
        assert.equal(strani.length, 0, "stran z dvema potezama se ne pošlje");
        await poteza(p, crta([100, 240], [300, 250]));
        await streznik(p, a.sid, z.id);
        // med pisanjem (manj kot minuto po zadnji potezi) se ne pošlje
        await p.clock.runFor(31_000);
        await p.waitForTimeout(300);
        assert.equal(strani.length, 0, "stran, ki se je pravkar spremenila, se ne pošlje");
        await p.clock.runFor(60_000); // pregled je vsakih 30 s
        await pocakajPrepis(1);
        assert.equal(strani[0].mediaType, "image/jpeg");
        // iskanje: rokopis (brez strešic)
        await p.locator("[data-zv-kazalo]").click();
        await p.locator(".zv-okence-kazalo input[name=q]").fill("enacba resitvi");
        await p.locator(".zv-zadetek").first().waitFor();
        assert.equal(await p.locator(".zv-zadetek").count(), 1);
        assert.match(await p.locator(".zv-zadetek").first().innerText(), /Rokopis[\s\S]*Kvadratna enačba/);
        await posnetek(p, "26-iskanje-rokopis");
        await p.locator(".zv-okence-kazalo [data-zv-preklici]").click();
        await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
        // nespremenjena stran se ne pošlje znova (ne strežniku, ne AI)
        const poslano = [];
        p.on("request", (r) => r.url().endsWith("/zvezek/prepis") && poslano.push(r.url()));
        await p.clock.runFor(65_000);
        await p.waitForTimeout(300);
        assert.deepEqual(poslano, [], "nespremenjena stran se ne pošlje znova");
        // sprememba: po minuti mirovanja nov prepis iste strani
        await poteza(p, crta([100, 280], [300, 290]));
        await streznik(p, a.sid, z.id);
        await p.clock.runFor(95_000);
        await pocakajPrepis(2);
        await p.locator("[data-zv-kazalo]").click();
        await p.locator(".zv-okence-kazalo input[name=q]").fill("kvadratna");
        await p.locator(".zv-iskanje-zadetki", { hasText: "Ni zadetkov" }).waitFor();
        await p.locator(".zv-okence-kazalo input[name=q]").fill("odvod");
        await p.locator(".zv-zadetek").first().waitFor();
        await p.locator(".zv-okence-kazalo [data-zv-preklici]").click();
        assert.deepEqual(napake, []);
      } finally {
        await ctx.close();
      }
      // računalnik (samo za branje): rokopis je najden, nič se ne pošlje
      const pc = await odpri(base, a, { viewport: { width: 1280, height: 900 }, hasTouch: false, isMobile: false });
      try {
        await vZvezek(pc.p);
        await pc.p.locator(`[data-zv-odpri="${z.id}"]`).click();
        await pc.p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
        await pc.p.locator("[data-zv-kazalo]").click();
        await pc.p.locator(".zv-okence-kazalo input[name=q]").fill("produkta");
        await pc.p.locator(".zv-zadetek", { hasText: "Rokopis" }).waitFor();
        assert.equal(strani.length, 2);
        assert.deepEqual(pc.napake, []);
      } finally {
        await pc.ctx.close();
      }
    },
    { rokopisi },
  );
});

test("rezultat samo na zahtevo (funkcija 5): skrit do dotika, izklopljen; nastavitev zvezka", opts, async () => {
  await withServer(["2+3*4", "2+3*4"], async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Vaja", rezultat: "predlagaj" } })).body.zvezek;
    assert.equal(z.rezultat, "predlagaj");
    const { ctx, p, napake } = await odpri(base, a);
    const vRezultatu = () => p.evaluate(() => document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || "");
    try {
      // nastavitev v okencu »Uredi zvezek« (knjižnica)
      await vZvezek(p);
      await p.locator(`[data-zv-preimenuj="${z.id}"]`).click();
      assert.equal(await p.locator('.zv-okence input[name="rezultat"][value="predlagaj"]').isChecked(), true);
      await p.locator(".zv-okence [data-zv-preklici]").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();
      // plošča: predogled brez rezultata, opomba pove, da bo skrit
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="racun"]')?.disabled, null, { timeout: 15000 });
      assert.ok(!/14/.test(await p.locator(".zv-prepis-rez").textContent()), "predogled ne pokaže rezultata");
      assert.ok((await p.locator(".zv-prepis-opomba").textContent()).includes("skrit"));
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.locator('.zv-predmet[data-vrsta="racun"]').waitFor({ state: "visible", timeout: 15000 });
      assert.ok(!/14/.test(await vRezultatu()) && /\?/.test(await vRezultatu()), "na strani skrit");
      let s = await streznik(p, a.sid, z.id);
      assert.equal(s.strani[0].vsebina.predmeti[0].sk, 1);
      if (POSNETKI) await posnetek(p, "32-rezultat-skrit");
      // dotik s pisalom: rezultat se pokaže (pika ne nastane); razveljavi ga spet skrije
      const b = await p.locator('.zv-predmet[data-vrsta="racun"]').boundingBox();
      const [kx, ky, ks, ox, oy] = await p.evaluate(() => {
        const o = document.querySelector(".zv-oder");
        const r = o.getBoundingClientRect();
        return [...o.dataset.kamera.split(",").map(Number), r.left, r.top];
      });
      const tx = (b.x + b.width / 2 - ox) / ks + kx, ty = (b.y + b.height / 2 - oy) / ks + ky;
      await p.locator('[data-orodje="pero"]').click();
      // pika tik desno od »= ?« (učenčev odgovor) ostane pika in rezultata ne pokaže
      const desno = (b.x + b.width - ox) / ks + kx + 6;
      const prej = Number(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze));
      await poteza(p, [[desno, ty], [desno + 0.3, ty + 0.3]], { id: 8 });
      assert.equal(Number(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze)), prej + 1, "pika ob »= ?« ostane");
      assert.ok(!/14/.test(await vRezultatu()), "pika ob »= ?« ga ne pokaže");
      const poteze = await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze);
      await poteza(p, [[tx, ty], [tx + 0.3, ty + 0.3]], { id: 9 });
      await p.waitForFunction(() => /14/.test(document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || ""), null, { timeout: 15000 });
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), poteze, "dotik ni pika");
      s = await streznik(p, a.sid, z.id);
      assert.equal(s.strani[0].vsebina.predmeti[0].sk, undefined);
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => /\?/.test(document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || ""));
      // izklopljeno: plošča nima »Zapiši rezultat«, graf ostane
      assert.equal((await a.c(`${pot}/${z.id}`, { method: "PATCH", body: { rezultat: "izklop" } })).body.zvezek.rezultat, "izklop");
      await p.reload();
      await p.waitForFunction(() => !document.documentElement.hasAttribute("data-zacetek"), null, { timeout: 60000 });
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="graf"]').waitFor({ state: "visible" });
      assert.equal(await p.locator('.zv-izbor-okence [data-namen="racun"]').isVisible(), false, "izklop: brez Izračunaj ob izboru");
      await p.locator('.zv-izbor-okence [data-namen=""]').click();
      // urejanje obstoječega zapisa (laso na rezultat) tudi upošteva izklop: brez »Zapiši rezultat«
      await p.locator('[data-orodje="pero"]').click();
      await poteza(p, [[tx, ty], [tx + 0.3, ty + 0.3]], { id: 9 });
      await p.waitForFunction(() => /14/.test(document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || ""), null, { timeout: 15000 });
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[tx, ty], [tx + 0.3, ty + 0.3]], { id: 10 });
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "2+3*4", null, { timeout: 15000 });
      await p.locator(".zv-prepis input").fill("2+3");
      await p.waitForFunction(() => /Evklid/.test(document.querySelector(".zv-prepis-opomba")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(await p.locator('.zv-prepis [data-dejanje="racun"]').isVisible(), false, "urejanje v izklopu: brez Zapiši rezultat");
      assert.equal((await p.locator(".zv-prepis-rez").textContent()).trim(), "");
      await p.locator(".zv-prepis input").press("Enter");
      await p.waitForTimeout(300);
      assert.ok(!/=\s*5\b/.test(await vRezultatu()), "Enter ne zapiše novega rezultata");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("rezultat samo na zahtevo (funkcija 5): v branju (računalnik z miško) klik pokaže skrit rezultat le na tej napravi", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Vaja", rezultat: "predlagaj" } })).body.zvezek;
    const st = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const predmet = { vrsta: "racun", id: "r1", x: 200, y: 200, v: 24, vnos: "2+3*4", c: 1, sk: 1 };
    assert.equal((await a.c(`${pot}/${z.id}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [], predmeti: [predmet], pr: 1 }, razlicica: st.razlicica } })).status, 200);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 1280, height: 800 }, isMobile: false, hasTouch: false });
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      const el = p.locator('.zv-predmet[data-vrsta="racun"]');
      await el.waitFor({ state: "visible", timeout: 20000 });
      assert.ok(!/14/.test(await el.textContent()));
      const b = await el.boundingBox();
      await p.mouse.click(b.x + b.width / 2, b.y + b.height / 2);
      await p.waitForFunction(() => /14/.test(document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || ""), null, { timeout: 15000 });
      const s = (await a.c(`${pot}/${z.id}`)).body.strani[0];
      assert.equal(s.vsebina.predmeti[0].sk, 1, "na strežniku ostane skrit");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: matrike in determinante (ideja 38): prebrana determinanta se izračuna in zapiše; matrika sama pove, kaj zvezek zna", opts, async () => {
  await withServer(["det([[1; 2]; [3; 4]])"], async ({ base, signup, slike }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Matrike" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();
      const polje = p.locator(".zv-prepis input");
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "det([[1; 2]; [3; 4]])", null, { timeout: 15000 });
      await p.waitForFunction(() => /−2|-2/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(slike.length, 1);
      // predogled kot matrika (KaTeX pmatrix), ne kot oklepaji v oklepajih
      assert.equal(await p.locator(".zv-prepis-predogled .katex .mtable").count() > 0, true);
      await posnetek(p, "68-determinanta");
      // matrika sama: jasno sporočilo namesto »deljenje z 0«, Zapiši ni na voljo
      await polje.fill("[[1; 2]; [3; 4]]");
      await p.waitForFunction(() => /det\(…\)/.test(document.querySelector(".zv-prepis-stanje")?.textContent || ""), null, { timeout: 10000 });
      assert.equal(await p.locator('.zv-prepis [data-dejanje="racun"]').isDisabled(), true);
      await polje.fill("det([[1; 2]; [3; 4]])");
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="racun"]')?.disabled, null, { timeout: 10000 });
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.locator('.zv-predmet[data-vrsta="racun"]').waitFor({ state: "visible", timeout: 15000 });
      await p.waitForFunction(() => /−2|-2/.test(document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || ""), null, { timeout: 10000 });
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: 3D graf ploskve (ideja 39): z = x² + y² → Nariši graf → ploskev v prostoru, drsnika zasuka in nagiba se shranita", opts, async () => {
  await withServer(["z = x^2 + y^2"], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Ploskve" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "z = x^2 + y^2", null, { timeout: 15000 });
      // ni računa, je ploskev: namig in »Nariši graf«
      await p.waitForFunction(() => /ploskev v prostoru/.test(document.querySelector(".zv-prepis")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(await p.locator('.zv-prepis [data-dejanje="racun"]').isDisabled(), true);
      await p.locator('.zv-prepis [data-dejanje="graf"]').click();
      const graf = p.locator('.zv-predmet[data-vrsta="graf"]');
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="graf"]')?.dataset.ploskev === "1", null, { timeout: 15000 });
      // barvna ploskev (modra do rumena), ne prazen okvir
      const barvnih = async () =>
        p.evaluate(() => {
          const cv = document.querySelector('.zv-predmet[data-vrsta="graf"] canvas');
          const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
          let n = 0;
          for (let i = 0; i < d.length; i += 4) if (d[i + 3] > 200 && Math.max(d[i], d[i + 1], d[i + 2]) - Math.min(d[i], d[i + 1], d[i + 2]) > 60) n++;
          return n;
        });
      assert.ok((await barvnih()) > 5000, "barvna ploskev");
      assert.match(await graf.getAttribute("aria-label"), /3D graf ploskve z = x\^2 \+ y\^2/);
      const drsniki = graf.locator(".zv-drsniki input[type=range]");
      assert.equal(await drsniki.count(), 2);
      assert.deepEqual(await graf.locator(".zv-drsnik span").allTextContents(), ["Zasuk −40°", "Nagib 30°"]);
      await posnetek(p, "70-ploskev");
      // zasuk: drsnik zapiše pogled ob spustu (en korak zgodovine), strežnik ga shrani
      const prej = await p.evaluate(() => document.querySelector('.zv-predmet[data-vrsta="graf"] canvas').toDataURL());
      await drsniki.first().evaluate((x) => {
        x.value = "60";
        x.dispatchEvent(new Event("input", { bubbles: true }));
        x.dispatchEvent(new Event("change", { bubbles: true }));
      });
      await p.waitForFunction(async () => true);
      await p.waitForFunction((d) => document.querySelector('.zv-predmet[data-vrsta="graf"] canvas')?.toDataURL() !== d, prej, { timeout: 10000 });
      const sv = await streznik(p, a.sid, z.id);
      assert.deepEqual(sv.strani[0].vsebina.predmeti.find((x) => x.vrsta === "graf").r3, [60, 30]);
      assert.match(await graf.locator(".zv-drsnik span").first().textContent(), /Zasuk 60°/);
      assert.equal(await graf.locator(".zv-drsniki input").first().getAttribute("aria-valuetext"), "Zasuk 60°");
      // s tipkovnico: puščica, po premoru zapis; fokus ostane na drsniku zasuka (nov element grafa)
      await graf.locator(".zv-drsniki input").first().focus();
      const pid = await p.evaluate(() => document.activeElement.closest("[data-pid]").dataset.pid);
      await p.keyboard.press("ArrowRight");
      await p.waitForFunction((star) => document.activeElement?.dataset.par === "a" && document.activeElement.closest("[data-pid]")?.dataset.pid !== star && document.activeElement.value === "61", pid, { timeout: 5000 });
      await p.waitForFunction(async () => true);
      const sv2 = await streznik(p, a.sid, z.id);
      assert.deepEqual(sv2.strani[0].vsebina.predmeti.find((x) => x.vrsta === "graf").r3, [61, 30]);
      assert.equal(await p.evaluate(() => document.activeElement?.dataset.par), "a", "fokus ostane na drsniku");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});
