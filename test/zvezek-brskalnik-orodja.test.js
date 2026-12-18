// Zvezek v pravem brskalniku (Chromium), orodja (pomočnik test/zvezek-pomoc-brskalnik.js): posnetek pisanja,
// E-papir, laso, radirka, trak, koš, kretnje s prsti, paleta in matematični papirji.
import test from "node:test";
import assert from "node:assert/strict";
import SL from "../public/zvezek/sl.js";
import { izZapisa, polmer, PERO_BARVE, TRAK_BARVA } from "../public/zvezek/poteza.js";
import { ROB_IZBORA } from "../public/zvezek/laso.js";
import { chromium, opts, A, withServer, odpri, naJaz, poteza, crta, poteze, streznik, dotikPrstov } from "./zvezek-pomoc-brskalnik.js";

test.after(() => chromium?.close());

test("posnetek pisanja (ideja 20): stran se predvaja potezo za potezo, ustavi, znova, hitrost; tudi samo za branje", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Posnetek" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    // črnilo na platnu posnetka (modri piksli), po želji le v pasu strani y0–y1
    const crnilo = (y0 = 0, y1 = 1120) =>
      p.evaluate(
        ([y0, y1]) => {
          const cv = document.querySelector(".zv-posnetek-platno");
          const k = cv.height / 1120;
          const d = cv.getContext("2d").getImageData(0, Math.floor(y0 * k), cv.width, Math.ceil((y1 - y0) * k)).data;
          let n = 0;
          for (let i = 0; i < d.length; i += 4) if (d[i + 2] > 100 && d[i] < 80 && d[i + 1] < 100) n++;
          return n;
        },
        [y0, y1],
      );
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await p.locator("[data-zv-posnetek]").click();
      await p.locator("#toast", { hasText: "še ni pisanja" }).waitFor();
      for (let k = 0; k < 4; k++) await poteza(p, crta([100, 150 + 120 * k], [600, 200 + 120 * k], 60, 6), { tip: "pen", id: 20 + k });
      // označevalnik čez prvo črto (pozneje): na strani je pod črnilom, v posnetku tudi
      await p.locator('[data-orodje="oznacevalec"]').click();
      await poteza(p, crta([100, 150], [600, 200], 30), { tip: "pen", id: 30 });
      await p.locator('[data-orodje="pero"]').click();
      await streznik(p, a.sid, z.id);
      await p.locator("[data-zv-posnetek]").click();
      await p.locator(".zv-okence-posnetek canvas").waitFor();
      assert.equal(await p.locator('[data-pn-hitrost][aria-pressed="true"]').textContent(), "1×");
      // zmanjšano gibanje (ta preizkus): posnetek se ne začne sam
      await p.waitForTimeout(150);
      assert.equal(await p.locator("[data-pn-igraj]").getAttribute("aria-label"), "Predvajaj");
      assert.equal(await crnilo(), 0, "prazna stran pred predvajanjem");
      await p.locator("[data-pn-igraj]").click();
      await p.waitForFunction(() => document.querySelector("[data-pn-igraj]")?.classList.contains("zv-pn-igra"));
      await p.waitForTimeout(500);
      await p.locator("[data-pn-igraj]").click(); // ustavi
      const delno = await crnilo();
      await p.waitForTimeout(400);
      assert.equal(await crnilo(), delno, "ustavljeno se ne riše naprej");
      assert.ok(delno > 0, "nekaj je že narisano");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/25-posnetek.png` });
      await p.locator('[data-pn-hitrost="16"]').click();
      await p.locator("[data-pn-igraj]").click();
      await p.waitForFunction(() => document.querySelector(".zv-okence-posnetek")?.dataset.konec === "1", null, { timeout: 15000 });
      const vse = await crnilo();
      assert.ok(vse > delno * 1.5, `${vse} > ${delno}`);
      assert.ok((await crnilo(130, 220)) > 50, "črnilo prve črte je nad označevalnikom (kot na strani)");
      assert.equal(await p.locator("[data-pn-igraj]").getAttribute("aria-label"), "Znova");
      await p.locator('[data-pn-hitrost="1"]').click();
      await p.locator("[data-pn-znova]").click();
      await p.locator("[data-pn-igraj]").click(); // ustavi takoj
      assert.ok((await crnilo()) < vse, "znova od začetka");
      await p.locator("[data-pn-konec]").click();
      assert.equal(await crnilo(), vse, "do konca: cela stran");
      assert.equal(await p.locator("[data-pn-igraj]").getAttribute("aria-label"), "Znova");
      await p.keyboard.press("Escape");
      await p.locator(".zv-okence-posnetek").waitFor({ state: "detached" });
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
    // računalnik z miško (samo branje, brez zmanjšanega gibanja): posnetek se začne sam
    const pc = await odpri(base, a, { viewport: { width: 1280, height: 900 }, reducedMotion: "no-preference" });
    try {
      await naJaz(pc.p);
      await pc.p.locator("#me-zvezek").click();
      await pc.p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await pc.p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await pc.p.locator("[data-zv-posnetek]").click();
      await pc.p.waitForFunction(() => document.querySelector(".zv-okence-posnetek")?.dataset.konec === "1", null, { timeout: 30000 });
      assert.deepEqual(pc.napake, []);
    } finally {
      await pc.ctx.close();
    }
    // telefon pokonci in ležeče, nizek računalniški zaslon: okence brez drsenja, gumbi in Zapri vidni
    for (const viewport of [{ width: 740, height: 360 }, { width: 360, height: 640 }, { width: 1280, height: 700 }]) {
      const m = viewport.width < 1000 ? { isMobile: true, hasTouch: true } : {};
      const x = await odpri(base, a, { viewport, ...m });
      try {
        await naJaz(x.p);
        await x.p.locator("#me-zvezek").click();
        await x.p.locator(`[data-zv-odpri="${z.id}"]`).click();
        await x.p.locator(".zv-urejevalnik .zv-oder").waitFor();
        await x.p.locator("[data-zv-posnetek]").click();
        await x.p.locator(".zv-okence-posnetek canvas").waitFor();
        const preveri = async (vp) => {
          const r = await x.p.evaluate(() => {
            const d = document.querySelector(".zv-okence-posnetek");
            const dno = (s) => d.querySelector(s).getBoundingClientRect().bottom;
            const cv = d.querySelector("canvas").getBoundingClientRect();
            return { drsi: d.scrollHeight - d.clientHeight, igraj: dno("[data-pn-igraj]"), hitrost: dno('[data-pn-hitrost="16"]'), zapri: dno(".zv-okence-gumbi .primary"), razmerje: cv.height / cv.width, sirina: cv.width };
          });
          const ime = `${vp.width}×${vp.height}`;
          assert.ok(r.drsi <= 1, `${ime}: okence ne drsi (${r.drsi})`);
          for (const k of ["igraj", "hitrost", "zapri"]) assert.ok(r[k] <= vp.height, `${ime}: ${k} viden (${r[k]})`);
          assert.ok(Math.abs(r.razmerje - 1.4) < 0.02, `${ime}: razmerje strani ${r.razmerje}`);
          assert.ok(r.sirina >= 120, `${ime}: platno ${r.sirina}`);
        };
        await preveri(viewport);
        if (process.env.ZVEZEK_POSNETKI && viewport.height === 360) await x.p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/25-posnetek-lezece.png` });
        // obrat zaslona med odprtim posnetkom: platno se prilagodi
        if (viewport.width === 360) {
          await x.p.setViewportSize({ width: 640, height: 360 });
          await x.p.waitForTimeout(100);
          await preveri({ width: 640, height: 360 });
        }
        assert.deepEqual(x.napake, []);
      } finally {
        await x.ctx.close();
      }
    }
  });
});

test("način E-papir: črno-belo črnilo in temnejši kvadratki, gumb ostane na napravi, posnetek le cele poteze, ob zaprtju zvezka izklopljen", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "E-papir" } })).body.zvezek;
    // 10,3-palčni e-bralnik (Boox Note Air): 702 × 936 točk
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 702, height: 936 }, isMobile: true, hasTouch: true });
    const gumb = () => p.locator("[data-epapir]");
    // pri 702 px sta barva, debelina in E-papir v okencu za gumbom »Slog« (klik na E-papir okence zapre)
    const preklopi = async () => {
      await p.locator("[data-slog]").click();
      // okence se odpre tik pod vrstico orodij in je v zaslonu (pri 640–739 px ga vrstica prej ni držala)
      const [vrsta, gb] = await p.evaluate(() => [document.querySelector(".zv-orodja").getBoundingClientRect().bottom, document.querySelector("[data-epapir]").getBoundingClientRect().toJSON()]);
      assert.ok(gb.top > vrsta && gb.bottom <= 936 && gb.right <= 702, `E-papir v okencu ${JSON.stringify(gb)}`);
      await gumb().click();
      assert.equal(await p.locator(".zv-slog").isVisible(), false);
    };
    // barva prve plasti platna v točki strani (x, y)
    const barva = (x, y) =>
      p.evaluate(
        ([x, y]) => {
          const oder = document.querySelector(".zv-oder");
          const cv = oder.querySelector("canvas");
          const r = cv.getBoundingClientRect();
          const or = oder.getBoundingClientRect();
          const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
          const k = cv.width / r.width;
          const px = Math.round((or.left - r.left + (x - kx) * ks) * k), py = Math.round((or.top - r.top + (y - ky) * ks) * k);
          return [...cv.getContext("2d").getImageData(px, py, 1, 1).data.slice(0, 3)];
        },
        [x, y],
      );
    const vZvezek = async () => {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
    };
    try {
      await vZvezek();
      assert.equal(await gumb().getAttribute("aria-pressed"), "false", "brez izbire je zvezek barven");
      await poteza(p, crta([100, 300], [500, 300], 40), { tip: "pen", id: 3 });
      const modra = await barva(300, 300);
      assert.ok(modra[2] > modra[0] + 40, `modro črnilo ${modra}`);
      await preklopi();
      assert.equal(await gumb().getAttribute("aria-pressed"), "true");
      await p.locator("#toast", { hasText: "črno-belo" }).waitFor();
      assert.equal(await p.evaluate(() => document.body.classList.contains("zv-epapir")), true);
      // kopija za tisk in PDF (tisk.js, .zv-tisk pod body) ostane barvna; sivine le na zaslonu urejevalnika
      assert.deepEqual(
        await p.evaluate(() => {
          const t = document.createElement("div");
          t.className = "zv-tisk";
          t.innerHTML = '<div class="zv-predmet"></div>';
          document.body.append(t);
          const u = document.createElement("div");
          u.className = "zv-predmet";
          document.querySelector(".zv-urejevalnik").append(u);
          const f = [getComputedStyle(t.firstChild).filter, getComputedStyle(u).filter === "none" ? "none" : "sivine"];
          t.remove();
          u.remove();
          return f;
        }),
        ["none", "sivine"],
      );
      const crna = await barva(300, 300);
      assert.ok(Math.max(...crna) < 60, `črno črnilo ${crna}`);
      // kvadratek (x = 200) temnejši kot prej, list bel
      let mreza = [255, 255, 255];
      for (let x = 198; x <= 202; x += 0.25) {
        const b = await barva(x, 410);
        if (b[0] < mreza[0]) mreza = b;
      }
      assert.ok(Math.max(...mreza) < 190 && Math.abs(mreza[0] - mreza[2]) < 8, `siva mreža ${mreza}`);
      assert.deepEqual(await barva(210, 410), [255, 255, 255]);
      // gumbi brez senc, izbran gumb črn
      assert.equal(await p.locator('[data-orodje="pero"]').evaluate((b) => getComputedStyle(b).backgroundColor), "rgb(0, 0, 0)");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/27-epapir.png` });
      // posnetek pisanja: le cele poteze (brez delnih slik)
      await p.locator("[data-zv-posnetek]").click();
      await p.locator(".zv-okence-posnetek canvas").waitFor();
      assert.equal(await p.locator(".zv-okence-posnetek").evaluate((d) => getComputedStyle(d).boxShadow), "none");
      await p.locator(".zv-okence-posnetek .primary").click();
      // izbira ostane na napravi
      await p.reload();
      await vZvezek();
      assert.equal(await gumb().getAttribute("aria-pressed"), "true");
      assert.ok(Math.max(...(await barva(300, 300))) < 60);
      // izklop: spet modro
      await preklopi();
      assert.equal(await p.evaluate(() => document.body.classList.contains("zv-epapir")), false);
      const spet = await barva(300, 300);
      assert.ok(spet[2] > spet[0] + 40, `spet modro ${spet}`);
      // ob zaprtju zvezka ostane aplikacija kot prej
      await preklopi();
      await p.locator(".zv-glava .back").click();
      await p.waitForFunction(() => !document.querySelector(".zv-urejevalnik"));
      assert.equal(await p.evaluate(() => document.body.classList.contains("zv-epapir")), false);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("laso ureja izbrano (funkcija 1): premakni, povečaj, pobarvaj, kopiraj in prilepi, izreži, izbriši; vse razveljavljivo", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Laso" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    // okvir potez strani 1 na strežniku (po shranjevanju), ko izpolni pogoj
    const naStrezniku = async (pogoj, opis) => {
      let zadnje = null;
      for (let k = 0; k < 60; k++) {
        const s = await p.evaluate(async ([sid, zid]) => (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json(), [a.sid, z.id]);
        zadnje = s.strani[0].vsebina.poteze.map((q) => {
          const pts = izZapisa(q).pts;
          return { b: q.b, x0: Math.min(...pts.map((t) => t[0])), y0: Math.min(...pts.map((t) => t[1])), x1: Math.max(...pts.map((t) => t[0])), y1: Math.max(...pts.map((t) => t[1])) };
        });
        if (pogoj(zadnje)) return zadnje;
        await p.waitForTimeout(250);
      }
      assert.fail(`${opis}: ${JSON.stringify(zadnje)}`);
    };
    const okence = () => p.locator(".zv-izbor-okence");
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await poteza(p, crta([100, 300], [300, 300], 30, 3), { id: 2 });
      await poteza(p, crta([100, 330], [300, 330], 30, 3), { id: 3 });
      assert.equal(await poteze(p), 2);
      await naStrezniku((q) => q.length === 2, "dve potezi");
      // laso okoli obeh: okence z vrsto za urejanje
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[80, 280], [340, 280], [340, 350], [80, 350], [80, 282]], { id: 4 });
      await okence().waitFor();
      assert.equal(await p.locator(".zv-izbor-uredi").isVisible(), true);
      assert.equal(await p.locator(".zv-izbor-prilepi").isVisible(), false);
      // premik: vlek znotraj okvirja za 200 točk navzdol (okence se med vlekom skrije in vrne)
      await poteza(p, crta([200, 315], [200, 515], 20), { id: 5 });
      await okence().waitFor();
      let q = await naStrezniku((q) => q.length === 2 && q[0].y0 > 450, "premik");
      assert.ok(Math.abs(q[0].y0 - 497) < 4 && Math.abs(q[0].x0 - 100) < 4, `premaknjeno ${JSON.stringify(q[0])}`);
      // razveljavi vrne na staro mesto, ponovi spet premakne
      await p.locator("[data-razveljavi]").click();
      await naStrezniku((q) => q[0].y0 < 350, "razveljavi premik");
      await p.locator("[data-ponovi]").click();
      await naStrezniku((q) => q[0].y0 > 450, "ponovi premik");
      // znova izberi (razveljavi izbor počisti) in povečaj z ročajem (spodnji desni kot) za 2
      await poteza(p, [[80, 480], [340, 480], [340, 550], [80, 550], [80, 482]], { id: 6 });
      await okence().waitFor();
      q = await naStrezniku(() => true, "");
      const b = { x0: Math.min(q[0].x0, q[1].x0), y0: Math.min(q[0].y0, q[1].y0), x1: Math.max(q[0].x1, q[1].x1), y1: Math.max(q[0].y1, q[1].y1) };
      // okvir izbora ima še polmer črte (polmer(…, 1)); ročaj je ROB_IZBORA zunaj
      const pr = polmer({ o: "pero", d: 0 }, 1);
      const r = [b.x1 + pr + ROB_IZBORA, b.y1 + pr + ROB_IZBORA];
      const w = b.x1 - b.x0 + 2 * pr, h = b.y1 - b.y0 + 2 * pr;
      await poteza(p, crta(r, [r[0] + w, r[1] + h], 20), { id: 7 });
      q = await naStrezniku((q) => q[0].x1 - q[0].x0 > 300, "povečava");
      assert.ok(Math.abs(q[0].x1 - q[0].x0 - 2 * (b.x1 - b.x0)) < 12, `dvakrat širše ${JSON.stringify(q)}`);
      assert.ok(Math.abs(q[0].x0 - b.x0) < 3 && Math.abs(q[0].y0 - b.y0) < 3, "levi zgornji kot ostane");
      // pobarvaj rdeče (izbor ostane)
      await p.locator('[data-barva-izbora="rdeca"]').click();
      await naStrezniku((q) => q.every((s) => s.b === "rdeca"), "rdeča");
      assert.equal(await okence().isVisible(), true, "izbor ostane po barvanju");
      // razveljavi barvo (zamenjani potezi na istem mestu), ponovi
      await p.locator("[data-razveljavi]").click();
      await naStrezniku((q) => q.every((s) => s.b === "modra") && q[0].x1 - q[0].x0 > 300, "razveljavi barvo");
      await p.locator("[data-ponovi]").click();
      await naStrezniku((q) => q.every((s) => s.b === "rdeca"), "ponovi barvo");
      await poteza(p, [[60, 470], [780, 470], [780, 760], [60, 760], [60, 472]], { id: 10 });
      await okence().waitFor();
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/28-laso-uredi.png` });
      // kopiraj, dotik z lasom na prazno mesto pokaže le »Prilepi«
      await p.locator('[data-uredi="kopiraj"]').click();
      await p.locator("#toast", { hasText: SL["zv.sel.copied"] }).waitFor();
      // »Prilepi« izgine ob menjavi orodja in ob novi potezi
      await poteza(p, [[150, 900], [150.5, 900.5]], { id: 8, pauza: 0 });
      await p.locator(".zv-izbor-prilepi").waitFor();
      await p.locator('[data-orodje="pero"]').click();
      assert.equal(await okence().isVisible(), false, "menjava orodja skrije »Prilepi«");
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[150, 900], [150.5, 900.5]], { id: 8, pauza: 0 });
      await p.locator(".zv-izbor-prilepi").waitFor();
      assert.equal(await p.locator(".zv-izbor-uredi").isVisible(), false);
      await p.locator(".zv-izbor-prilepi").click();
      q = await naStrezniku((q) => q.length === 4, "prilepljeno");
      assert.ok(Math.abs(q[2].y0 - 900) < 6 || Math.abs(q[3].y0 - 900) < 6, `prilepljeno na dotik ${JSON.stringify(q.slice(2))}`);
      // prilepljeno je izbrano: tipka Delete ga izbriše
      await okence().waitFor();
      await p.keyboard.press("Delete");
      await naStrezniku((q) => q.length === 2, "Delete");
      // izreži prvotni dve, Ctrl+V ju prilepi nazaj (zamaknjeno), razveljavi ju odstrani
      await poteza(p, [[60, 470], [780, 470], [780, 760], [60, 760], [60, 472]], { id: 9 });
      await okence().waitFor();
      await p.locator('[data-uredi="izrezi"]').click();
      await naStrezniku((q) => q.length === 0, "izreži");
      await p.keyboard.press("Control+v");
      await naStrezniku((q) => q.length === 2, "Ctrl+V");
      await p.locator("[data-razveljavi]").click();
      await naStrezniku((q) => q.length === 0, "razveljavi lepljenje");
      await p.locator("[data-razveljavi]").click();
      await naStrezniku((q) => q.length === 2 && q.every((s) => s.b === "rdeca"), "razveljavi izrez");
      // Ctrl+C in Backspace; pero znotraj izbora piše (ne premakne)
      await poteza(p, [[60, 470], [780, 470], [780, 760], [60, 760], [60, 472]], { id: 11 });
      await okence().waitFor();
      await p.keyboard.press("Control+c");
      await p.locator("#toast", { hasText: SL["zv.sel.copied"] }).waitFor();
      await p.locator('[data-orodje="pero"]').click();
      assert.equal(await okence().isVisible(), false, "pero: izbor izgine");
      await poteza(p, crta([150, 520], [250, 540], 10), { id: 12 });
      q = await naStrezniku((q) => q.length === 3, "pero piše v izboru");
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[60, 470], [780, 470], [780, 760], [60, 760], [60, 472]], { id: 13 });
      await okence().waitFor();
      await p.keyboard.press("Backspace");
      await naStrezniku((q) => q.length === 0, "Backspace");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("laso na telefonu s prstom (funkcija 1): izbor, premik s prstom, okence v zaslonu, »Prilepi« izgine ob novi potezi", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Telefon" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 360, height: 740 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await poteza(p, crta([100, 200], [300, 200], 30, 3), { tip: "touch", id: 2 });
      assert.equal(await poteze(p), 1);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[60, 150], [360, 150], [360, 260], [60, 260], [60, 152]], { tip: "touch", id: 3 });
      const okence = p.locator(".zv-izbor-okence");
      await okence.waitFor();
      // okence (z vrsto za urejanje) je v zaslonu, gumbi vsaj 44 točk
      const o = await okence.evaluate((el) => {
        const r = el.getBoundingClientRect();
        const gumbi = [...el.querySelectorAll(".zv-izbor-uredi button")].map((b) => b.getBoundingClientRect());
        const lx = el.querySelector('[data-namen="latex"]').getBoundingClientRect();
        return { l: r.left, d: r.right, h: r.height, g: gumbi.map((b) => b.width), desno: Math.max(...gumbi.map((b) => b.right)), lx: { w: lx.width, d: lx.right } };
      });
      console.log("# okence laso 360 px: višina", Math.round(o.h));
      assert.ok(o.h <= 251, `okence laso ni višje kot pred funkcijama 22 in 23 (manjše je boljše): ${o.h}`);
      assert.ok(o.l >= 0 && o.d <= 360 && o.desno <= o.d, JSON.stringify(o));
      // Pretvori ali kopiraj (funkciji 22 in 31): na telefonu le ikona (ime ostane za bralnik), okence ne zraste
      assert.ok(o.lx.w <= 48 && o.lx.d <= o.d, JSON.stringify(o));
      assert.equal(await p.getByRole("button", { name: "Pretvori ali kopiraj" }).count(), 1);
      // Označi (funkcija 23): prav tako le ikona
      assert.ok((await p.locator(".zv-izbor-okence [data-oznaci]").evaluate((b) => b.getBoundingClientRect().width)) <= 48);
      assert.equal(await p.getByRole("button", { name: "Označi" }).count(), 1);
      // tri barve, polnilo (funkcija 21), uredi diagram (ideja 43), zravnaj rokopis (ideja 47), preveri črkovanje (ideja 48),
      // kopiraj, izreži, shrani kot element (funkcija 28), izbriši
      assert.ok(o.g.length === 11 && o.g.every((w) => w >= 44), JSON.stringify(o.g));
      // prst v potezah premakne (tudi blizu desnega kota, ki je ročaj le zunaj potez)
      const y = async () => p.evaluate(() => document.querySelector(".zv-izbor-okence").getBoundingClientRect().y);
      const prej = await y();
      await poteza(p, crta([290, 200], [290, 400], 16), { tip: "touch", id: 4 });
      await okence.waitFor();
      assert.ok((await y()) - prej > 40, "premaknjeno navzdol");
      assert.equal(await poteze(p), 1);
      // kopiraj, »Prilepi« na prazno mesto, nova poteza ga skrije
      await p.locator('[data-uredi="kopiraj"]').click();
      await poteza(p, [[150, 700], [150.5, 700.5]], { tip: "touch", id: 5, pauza: 0 });
      await p.locator(".zv-izbor-prilepi").waitFor();
      await poteza(p, [[60, 800], [200, 800], [200, 900], [60, 900], [60, 802]], { tip: "touch", id: 6 });
      assert.equal(await okence.isVisible(), false, "nova poteza lasa skrije »Prilepi«");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("radirka (funkcija 2): briše le del poteze, tri velikosti, izbira ostane na napravi; privzeto cele poteze", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Radirka" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const vZvezek = async () => {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
    };
    try {
      await vZvezek();
      await poteza(p, crta([100, 300], [500, 300], 40), { id: 2 });
      await poteza(p, crta([100, 400], [500, 400], 40), { id: 3 });
      await poteza(p, crta([100, 600], [500, 600], 40), { id: 30 });
      assert.equal(await poteze(p), 3);
      // pero: možnosti radirke skrite; radirka: namesto debeline velikost in »le del«
      assert.equal(await p.locator(".zv-radirka-moznosti").isVisible(), false);
      await p.locator('[data-orodje="radirka"]').click();
      assert.equal(await p.locator(".zv-radirka-moznosti").isVisible(), true);
      assert.equal(await p.locator(".zv-debeline").isVisible(), false);
      assert.equal(await p.locator('[data-radirka-v="1"]').getAttribute("aria-pressed"), "true", "privzeto srednja");
      assert.equal(await p.locator("[data-radirka-del]").getAttribute("aria-pressed"), "false", "privzeto cele poteze");
      // cele poteze: navpičen poteg čez sredino zgornje črte jo zbriše vso
      await poteza(p, crta([300, 280], [300, 320], 8), { id: 4 });
      assert.equal(await poteze(p), 2);
      await p.locator("[data-razveljavi]").click();
      assert.equal(await poteze(p), 3);
      // le del poteze, velika radirka: čez obe črti (hitro, z dvema točkama) ostanejo štirje kosi
      await p.locator("[data-radirka-del]").click();
      await p.locator('[data-radirka-v="2"]').click();
      await poteza(p, [[300, 250], [300, 450]], { id: 5 });
      assert.equal(await poteze(p), 5, "vsaka črta v dveh kosih");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/29-radirka-del.png` });
      const prej = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
      // razveljavi vrne celi črti, ponovi spet kose na istem mestu v vrstnem redu (tretja črta ostane zgoraj)
      await p.locator("[data-razveljavi]").click();
      assert.equal(await poteze(p), 3);
      await p.locator("[data-ponovi]").click();
      assert.equal(await poteze(p), 5);
      // shranjeno: kosi na strežniku, levi konča pred radirko
      const s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani[0].vsebina.poteze, prej, "ponovi: isti kosi v istem vrstnem redu");
      const xs = s.strani[0].vsebina.poteze.map((q) => izZapisa(q).pts.map((t) => t[0]));
      assert.equal(xs.length, 5);
      assert.ok(xs.some((x) => Math.max(...x) < 290) && xs.some((x) => Math.min(...x) > 310), JSON.stringify(xs.map((x) => [Math.min(...x), Math.max(...x)])));
      // vrzel v prvi črti (velika radirka)
      const vrzel = (q) => {
        const [l, d] = q.map((z) => izZapisa(z).pts.map((t) => t[0]));
        return Math.min(...d) - Math.max(...l);
      };
      const velika = vrzel(s.strani[0].vsebina.poteze.slice(0, 2));
      // izbira radirke ostane na napravi
      await p.reload();
      await vZvezek();
      await p.locator('[data-orodje="radirka"]').click();
      assert.equal(await p.locator("[data-radirka-del]").getAttribute("aria-pressed"), "true");
      assert.equal(await p.locator('[data-radirka-v="2"]').getAttribute("aria-pressed"), "true");
      // mala radirka čez tretjo črto naredi ožjo vrzel kot velika
      await p.locator('[data-radirka-v="0"]').click();
      await poteza(p, [[300, 560], [300, 640]], { id: 6 });
      assert.equal(await poteze(p), 6);
      const s2 = await streznik(p, a.sid, z.id);
      const mala = vrzel(s2.strani[0].vsebina.poteze.slice(-2));
      assert.ok(mala > 0 && mala < velika / 2, `mala ${mala}, velika ${velika}`);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("radirka samo za označevalnik (funkcija 29): črnilo ostane, tudi z le delom poteze; izbira ostane na napravi", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Označevalnik" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const vZvezek = async () => {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
    };
    const vrste = async () => (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.map((q) => izZapisa(q));
    try {
      await vZvezek();
      // črnilo in čezenj označevalnik
      await poteza(p, crta([100, 300], [500, 300], 40), { id: 2 });
      await p.locator('[data-orodje="oznacevalec"]').click();
      await poteza(p, crta([100, 302], [500, 302], 40), { id: 3 });
      // črnilo in čezenj trak (funkcija 3)
      await p.locator('[data-orodje="pero"]').click();
      await poteza(p, crta([100, 400], [500, 400], 40), { id: 30 });
      await p.locator('[data-orodje="trak"]').click();
      await poteza(p, [[150, 400], [450, 400]], { id: 31 });
      assert.equal(await poteze(p), 4);
      await p.locator('[data-orodje="radirka"]').click();
      const ozn = p.locator("[data-radirka-ozn]");
      assert.equal(await ozn.getAttribute("aria-pressed"), "false", "privzeto radirka briše vse");
      assert.equal(await ozn.getAttribute("aria-label"), "Briši le označevalnik");
      await ozn.click();
      assert.equal(await ozn.getAttribute("aria-pressed"), "true");
      // poteza radirke le čez črnilo in trak: nič se ne zbriše, obvestilo pove zakaj
      await poteza(p, crta([300, 380], [300, 420], 8), { id: 32 });
      assert.equal(await poteze(p), 4);
      await p.getByText("Radirka briše le označevalnik.", { exact: false }).waitFor();
      // cele poteze: poteg čez črnilo z označevalnikom zbriše le označevalnik
      await poteza(p, crta([300, 270], [300, 330], 8), { id: 4 });
      assert.equal(await poteze(p), 3);
      let q = await vrste();
      assert.deepEqual(q.map((s) => s.o).sort(), ["pero", "pero", "trak"], "črnilo in trak ostaneta");
      // razveljavi vrne označevalnik, trak ostane
      await p.locator("[data-razveljavi]").click();
      assert.equal(await poteze(p), 4);
      assert.ok((await vrste()).some((s) => s.o === "oznacevalec"));
      assert.ok((await vrste()).some((s) => s.o === "trak"));
      // le del poteze: označevalnik v dveh kosih, črnilo celo
      await p.locator("[data-radirka-del]").click();
      await poteza(p, [[300, 250], [300, 350]], { id: 5 });
      assert.equal(await poteze(p), 5);
      q = await vrste();
      assert.deepEqual(q.map((s) => s.o).sort(), ["oznacevalec", "oznacevalec", "pero", "pero", "trak"]);
      const pero = q.find((s) => s.o === "pero" && s.pts[0][1] < 350).pts.map((t) => t[0]);
      assert.ok(Math.min(...pero) < 120 && Math.max(...pero) > 480, "črnilo ni razrezano");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/60-radirka-oznacevalnik.png` });
      // izbira ostane na napravi; izklopljena radirka spet briše črnilo
      await p.reload();
      await vZvezek();
      await p.locator('[data-orodje="radirka"]').click();
      assert.equal(await p.locator("[data-radirka-ozn]").getAttribute("aria-pressed"), "true");
      // izklop samo tega stikala (le del poteze ostane vklopljen): radirka spet razreže črnilo
      await p.locator("[data-radirka-ozn]").click();
      await poteza(p, [[450, 270], [450, 330]], { id: 6 });
      q = await vrste();
      assert.equal(q.filter((s) => s.o === "pero").length, 3, JSON.stringify(q.map((s) => s.o)));
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("trak (funkcija 3): skrije rešitev, dotik jo pokaže, shrani se, ob odprtju je spet zaprt, radirka ga zbriše", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Trak" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const barva = (x, y) =>
      p.evaluate(
        ([x, y]) => {
          const oder = document.querySelector(".zv-oder");
          const cv = oder.querySelector("canvas");
          const r = cv.getBoundingClientRect();
          const or = oder.getBoundingClientRect();
          const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
          const k = cv.width / r.width;
          const px = Math.round((or.left - r.left + (x - kx) * ks) * k), py = Math.round((or.top - r.top + (y - ky) * ks) * k);
          return [...cv.getContext("2d").getImageData(px, py, 1, 1).data.slice(0, 3)];
        },
        [x, y],
      );
    const blizu = (c, hex) => {
      const t = [1, 3, 5].map((i) => parseInt(hex.slice(i, i + 2), 16));
      return c.every((v, i) => Math.abs(v - t[i]) <= 12);
    };
    const vZvezek = async () => {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
    };
    try {
      await vZvezek();
      // rešitev: debela modra črta
      await p.locator('[data-debelina="1"]').click();
      await poteza(p, crta([100, 300], [500, 300], 40), { id: 2 });
      await p.waitForTimeout(100);
      assert.ok(blizu(await barva(300, 300), PERO_BARVE.modra), String(await barva(300, 300)));
      // trak čez rešitev (malo daljši od nje): pas v barvi traku
      await p.locator('[data-orodje="trak"]').click();
      await poteza(p, crta([80, 302], [520, 298], 20), { id: 3 });
      assert.equal(await poteze(p), 2);
      // prvi trak na napravi: namig, da ga dotik odpre; trak ima svojo širino (pero ostane debelo)
      await p.locator("#toast", { hasText: SL["zv.tape.hint"] }).waitFor({ timeout: 3000 });
      assert.equal(await p.locator('[data-debelina="0"]').getAttribute("aria-pressed"), "true", "trak privzeto ožji");
      await p.waitForTimeout(100);
      assert.ok(blizu(await barva(300, 300), TRAK_BARVA), "rešitev skrita: " + (await barva(300, 300)));
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/30-trak.png` });
      // dotik s pisalom: trak se odpre (rešitev vidna); nova poteza ne nastane
      await p.locator('[data-orodje="pero"]').click();
      await poteza(p, [[300, 300], [300.5, 300.5]], { id: 4, pauza: 0 });
      await p.waitForTimeout(100);
      assert.equal(await poteze(p), 2, "dotik ni pika");
      assert.ok(blizu(await barva(300, 300), PERO_BARVE.modra), "odprt: " + (await barva(300, 300)));
      assert.equal(await p.locator("[data-zv-zivo]").textContent(), SL["zv.tape.shown"]);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/30-trak-odprt.png` });
      assert.equal(await p.locator('[data-debelina="1"]').getAttribute("aria-pressed"), "true", "pero ostane debelo");
      // na odprtem traku pero piše (pika pod trakom), trak ostane odprt
      await poteza(p, [[250, 310], [250.5, 310.5]], { id: 5, pauza: 0 });
      assert.equal(await poteze(p), 3, "pika na odprtem traku");
      await p.locator("[data-razveljavi]").click();
      assert.equal(await poteze(p), 2);
      // dotik z orodjem »Trak« ga zapre in spet odpre
      await p.locator('[data-orodje="trak"]').click();
      await poteza(p, [[300, 300], [300.5, 300.5]], { id: 8, pauza: 0 });
      await p.waitForTimeout(100);
      assert.ok(blizu(await barva(300, 300), TRAK_BARVA), "spet zaprt");
      assert.equal(await poteze(p), 2, "dotik z orodjem ni trak");
      // zapis čez zaprt trak ostane pod trakom (trak vedno zgoraj)
      await p.locator('[data-orodje="pero"]').click();
      await poteza(p, crta([290, 290], [310, 310], 10), { id: 9 });
      await p.waitForTimeout(100);
      assert.ok(blizu(await barva(300, 300), TRAK_BARVA), "nov zapis pod trakom");
      await p.locator("[data-razveljavi]").click();
      // odpre ga še enkrat; shranjen je kot trak (odprtost se ne shrani)
      await poteza(p, [[300, 300], [300.5, 300.5]], { id: 6, pauza: 0 });
      const s = await streznik(p, a.sid, z.id);
      const shranjene = s.strani[0].vsebina.poteze;
      assert.equal(shranjene.length, 2);
      assert.deepEqual({ o: shranjene[1].o, b: shranjene[1].b, r: shranjene[1].r }, { o: "trak", b: "trak", r: 1 });
      assert.ok(!JSON.stringify(shranjene).includes("odkrit"));
      // ob ponovnem odprtju je trak zaprt
      await p.reload();
      await vZvezek();
      await p.waitForTimeout(150);
      assert.ok(blizu(await barva(300, 300), TRAK_BARVA), "po odprtju zaprt");
      assert.equal(await p.locator('[data-orodje="pero"]').getAttribute("aria-pressed"), "true", "orodje trak se ne zapomni");
      // radirka čez konec traku (zunaj rešitve) zbriše le trak
      await p.locator('[data-orodje="radirka"]').click();
      await poteza(p, crta([512, 280], [512, 320], 8), { id: 7 });
      assert.equal(await poteze(p), 1);
      await p.waitForTimeout(100);
      assert.ok(blizu(await barva(300, 300), PERO_BARVE.modra), "trak zbrisan");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("koš (funkcija 4): izbrisana stran in zvezek gresta v koš, vrni in izbriši za vedno", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Algebra" } })).body.zvezek;
    await a.c(`${pot}/${z.id}/strani`, { method: "POST", body: {} });
    const g = (await a.c(pot, { method: "POST", body: { naslov: "Geometrija" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const vKnjiznico = async () => {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(".zv-seznam:not([aria-busy])").waitFor();
    };
    try {
      await vKnjiznico();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // druga stran: zapis, nato v koš (okence pove 30 dni, obvestilo pove, kje je)
      await p.locator('.zv-slicica[data-i="1"]').click();
      await poteza(p, crta([100, 1348], [500, 1408], 30), { id: 2 }); // stran 2 je pod prvo (1120 + 28 razmika)
      await p.locator("[data-zv-brisi-stran]").click();
      assert.ok((await p.locator(".zv-okence p").innerText()).includes("30 dni"));
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator("#toast", { hasText: SL["zv.trash.movedPage"] }).waitFor();
      assert.equal(await p.locator(".zv-slicica").count(), 1);
      await p.locator("[data-zv-nazaj]").click();
      await p.locator(".zv-seznam:not([aria-busy])").waitFor();
      // zvezek v koš
      await p.locator(`[data-zv-izbrisi="${g.id}"]`).click();
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(`[data-zv-odpri="${g.id}"]`).waitFor({ state: "detached" });
      // gumb Koš je v glavi, nad seznamom (najdeš ga brez drsenja)
      const [yKos, ySeznam] = await Promise.all([p.locator("[data-zv-kos]"), p.locator(".zv-seznam")].map((l) => l.boundingBox().then((b) => b.y)));
      assert.ok(yKos < ySeznam, "Koš nad seznamom");
      // koš: zvezek in stran (z zapisom na sličici), datum za vedno
      await p.locator("[data-zv-kos]").click();
      await p.locator(".zv-kos .zv-seznam:not([aria-busy])").waitFor();
      assert.equal(await p.locator(".zv-kos h1").innerText(), SL["zv.trash"]);
      assert.equal(await p.locator(`.zv-kos [data-zvezek="${g.id}"]`).count(), 1);
      const vrsticaStrani = p.locator(".zv-kos [data-stran]");
      assert.equal(await vrsticaStrani.count(), 1);
      assert.ok((await vrsticaStrani.innerText()).includes("Algebra, 2. stran"));
      assert.ok((await vrsticaStrani.innerText()).includes("Izbrisano"), "čas izbrisa loči strani z istim mestom");
      // Vrni je z besedo (na dotik ni namigov), velik vsaj 44 px
      const vrni = vrsticaStrani.locator("[data-zv-vrni]");
      assert.equal(await vrni.innerText(), SL["zv.trash.restore"]);
      assert.ok((await vrni.getAttribute("aria-label")).includes("Izbrisano"));
      assert.ok((await vrni.boundingBox()).height >= 44);
      // v koš je šla zadnja različica (čakajoči zapis se je pred brisanjem shranil); sličica je narisana
      const vKosu = await p.evaluate(async (pot) => (await fetch(`${pot}/kos`)).json(), pot);
      assert.equal(vKosu.strani[0].vsebina.poteze.length, 1, "zapis je v košu");
      assert.ok(await vrsticaStrani.locator("canvas").evaluate((cv) => cv.width > 0 && cv.height > cv.width));
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/31-kos.png` });
      // ozek telefon: vrstice brez vodoravnega drsenja, »Izbriši za vedno« viden
      await p.setViewportSize({ width: 320, height: 700 });
      assert.ok(await p.evaluate(() => [...document.querySelectorAll(".zv-kos .zv-zvezek")].every((li) => li.getBoundingClientRect().right <= innerWidth + 0.5 && li.scrollWidth <= li.clientWidth + 1)));
      assert.ok(await p.evaluate(() => document.querySelector(".zv-kos [data-zv-za-vedno]").getBoundingClientRect().right <= innerWidth));
      await p.setViewportSize({ width: 820, height: 1180 });
      // vrni stran: spet v zvezku na svojem mestu z zapisom
      await vrsticaStrani.locator("[data-zv-vrni]").click();
      await p.locator("#toast", { hasText: "Algebra" }).waitFor();
      await p.locator(".zv-kos [data-stran]").waitFor({ state: "detached" });
      const s = (await p.evaluate(async (u) => (await fetch(u)).json(), `${pot}/${z.id}`)).strani;
      assert.equal(s.length, 2);
      assert.ok(s[1].vsebina.poteze.length >= 1);
      // zvezek za vedno (s potrditvijo), koš prazen
      await p.locator(`.zv-kos [data-zvezek="${g.id}"] [data-zv-za-vedno]`).click();
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-kos .zv-prazno", { hasText: SL["zv.trash.none"] }).waitFor();
      assert.equal(await p.locator("[data-zv-izprazni]").isVisible(), false);
      assert.equal((await p.evaluate(async (pot) => (await fetch(`${pot}/kos`)).json(), pot)).zvezki.length, 0);
      // nazaj v knjižnico: Algebra z dvema stranema
      await p.locator("[data-zv-v-knjiznico]").click();
      assert.ok((await p.locator(`[data-zv-odpri="${z.id}"]`).innerText()).includes("2"));
      assert.equal(await p.evaluate(() => document.activeElement?.hasAttribute("data-zv-kos")), true, "fokus nazaj na Koš");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("dotik z dvema prstoma razveljavi, s tremi ponovi (funkcija 6); premik ali počasen dotik ne; namig ob gumbu enkrat", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Prsti" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // namig ob gumbu Razveljavi (na dotik), samo prvič
      await poteza(p, crta([120, 200], [400, 260], 20, 5), { tip: "touch", id: 3 });
      await p.locator("[data-razveljavi]").click();
      await p.locator("#toast", { hasText: SL["zv.fingers.hint"] }).waitFor();
      assert.equal(await poteze(p), 0);
      await dotikPrstov(p, 2);
      await p.locator("#toast", { hasText: SL["zv.fingers.noUndo"] }).waitFor();
      // dve potezi, dva prsta: ena manj (in ne nova poteza); trije prsti: spet dve
      await poteza(p, crta([120, 200], [400, 260], 20, 5), { tip: "touch", id: 3 });
      await poteza(p, crta([120, 300], [400, 360], 20, 5), { tip: "touch", id: 4 });
      assert.equal(await poteze(p), 2);
      await dotikPrstov(p, 2);
      assert.equal(await poteze(p), 1, "dva prsta razveljavita");
      await p.locator("#toast", { hasText: SL["zv.fingers.undone"] }).waitFor();
      await dotikPrstov(p, 3);
      assert.equal(await poteze(p), 2, "trije prsti ponovijo");
      await dotikPrstov(p, 3);
      await p.locator("#toast", { hasText: SL["zv.fingers.noRedo"] }).waitFor();
      // razmik (povečava) in počasen dotik nista razveljavitev
      await dotikPrstov(p, 2, { premik: 60 });
      assert.equal(await poteze(p), 2, "povečava ne razveljavi");
      await dotikPrstov(p, 2, { trajanje: 600 });
      assert.equal(await poteze(p), 2, "dolg dotik ne razveljavi");
      await dotikPrstov(p, 2, { premik: 15 });
      assert.equal(await poteze(p), 2, "hitra majhna povečava ne razveljavi");
      await dotikPrstov(p, 2, { zamik: 200 });
      assert.equal(await poteze(p), 2, "prst za prstom (dlan) ne razveljavi");
      await dotikPrstov(p, 2, { preklic: true });
      assert.equal(await poteze(p), 2, "preklican dotik (sistemska kretnja) ne razveljavi");
      // radirka s prstom: drugi prst takoj za prvim ne zbriše ničesar, dotik razveljavi zadnjo potezo
      await p.locator('[data-orodje="radirka"]').click();
      await dotikPrstov(p, 2, { na: [200, 217] });
      assert.equal(await poteze(p), 1, "radirka z dvema prstoma: razveljavi drugo, prva (pod prstom) ostane");
      await dotikPrstov(p, 3);
      assert.equal(await poteze(p), 2);
      // ista točka z enim prstom res zbriše prvo potezo (preverjanje, da je bil prst na njej)
      await poteza(p, [[200, 217], [202, 218]], { tip: "touch", id: 5 });
      assert.equal(await poteze(p), 1);
      await p.locator("[data-razveljavi]").click();
      assert.equal(await poteze(p), 2);
      await p.locator('[data-orodje="pero"]').click();
      // namig ob gumbu se ne ponovi
      await p.locator("[data-razveljavi]").click();
      await p.locator("[data-ponovi]").click();
      assert.equal(await p.locator("#toast", { hasText: SL["zv.fingers.hint"] }).count(), 0);
      // s pisalom (samo pisalo): dlan takoj po pisanju ne razveljavi, dva prsta pozneje da
      await poteza(p, crta([120, 500], [400, 560], 20, 5), { tip: "pen", id: 8 });
      assert.equal(await poteze(p), 3);
      await dotikPrstov(p, 2);
      assert.equal(await poteze(p), 3, "dlan ob pisalu ne razveljavi");
      await p.waitForTimeout(450);
      await dotikPrstov(p, 2);
      assert.equal(await poteze(p), 3, "dlan pol sekunde po dvigu pisala ne razveljavi");
      await p.waitForTimeout(250);
      await dotikPrstov(p, 2);
      assert.equal(await poteze(p), 2, "dva prsta s pisalom razveljavita");
      const s = await streznik(p, a.sid, z.id);
      assert.equal(s.strani[0].vsebina.poteze.length, 2);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("paleta (funkcija 7): 10 barv, lastna barva (ne zelena), kapalka, drsnik debeline; izbira ostane na napravi", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Barve" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const zadnja = async () => (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.at(-1);
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // paleta: 10 barv, izberem oranžno; četrta pika v vrstici jo pokaže
      await p.locator("[data-paleta]").click();
      assert.equal(await p.locator(".zv-paleta-okence [data-p-barva]").count(), 10);
      assert.equal(await p.evaluate(() => document.activeElement?.dataset.pBarva), "modra", "fokus na izbrani barvi");
      await p.locator('.zv-paleta-okence [data-p-barva="oranzna"]').click();
      assert.equal(await p.locator('.zv-paleta-okence [data-p-barva="oranzna"]').getAttribute("aria-pressed"), "true");
      // drsnik debeline: 6 točk
      await p.locator(".zv-paleta-okence [name=sirina]").evaluate((r) => ((r.value = "6"), r.dispatchEvent(new Event("input", { bubbles: true }))));
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/33-paleta.png` });
      // iPad pokonci z dotikom in barvo iz palete (četrta pika): vrstica orodij gre v zaslon brez drsenja vstran
      for (const w of [800, 820, 834, 899, 900, 1024, 1099, 1100, 1180]) {
        await p.setViewportSize({ width: w, height: 1180 });
        const o = await p.evaluate(() => {
          const el = document.querySelector(".zv-orodja");
          return [el.scrollWidth, el.clientWidth, Math.round(Math.max(...[...el.querySelectorAll(".zv-gumb")].filter((g) => g.offsetParent).map((g) => g.getBoundingClientRect().right)))];
        });
        assert.ok(o[0] <= o[1] + 1 && o[2] <= w, `${w} px: orodja ${o[0]} > ${o[1]} ali gumb do ${o[2]}`);
      }
      await p.setViewportSize({ width: 820, height: 1180 });
      await p.locator(".zv-paleta-okence button[type=submit]").click();
      // pri 820 px (iPad pokonci) izbrano barvo iz palete pokaže gumb Paleta, širše je četrta pika ob osnovnih treh
      assert.equal(await p.locator("[data-barva-tekoca]").isVisible(), false);
      assert.equal(await p.locator("[data-paleta] .zv-paleta-pika").isVisible(), true);
      assert.equal(await p.locator("[data-paleta]").getAttribute("aria-description"), SL["zv.palette.currentIs"].replace("{ime}", SL["zv.ink.oranzna"]));
      await p.setViewportSize({ width: 1024, height: 1180 });
      assert.equal(await p.locator("[data-barva-tekoca]").isVisible(), true);
      assert.equal(await p.locator("[data-paleta] .zv-paleta-pika").isVisible(), false);
      assert.equal(await p.locator("[data-barva-tekoca]").getAttribute("aria-label"), SL["zv.palette.currentIs"].replace("{ime}", SL["zv.ink.oranzna"]));
      await p.setViewportSize({ width: 820, height: 1180 });
      // označevalnik riše v svoji barvi: gumb Paleta ne kaže barve peresa
      await p.locator('[data-orodje="oznacevalec"]').click();
      assert.equal(await p.locator("[data-paleta] .zv-paleta-pika").isVisible(), false);
      assert.equal(await p.locator("[data-paleta]").getAttribute("aria-description"), null);
      await p.locator('[data-orodje="pero"]').click();
      await poteza(p, crta([100, 200], [400, 230], 20, 4), { tip: "pen", id: 21 });
      let s = await zadnja();
      assert.deepEqual([s.b, s.w, s.d], ["oranzna", 6, 1]);
      // lastna barva: zelenkasta ni dovoljena (Evklidova), vijolično-rdeča je
      await p.locator("[data-paleta]").click();
      const lastna = p.locator(".zv-paleta-okence [name=lastna]");
      await lastna.evaluate((i) => ((i.value = "#2e7d32"), i.dispatchEvent(new Event("input", { bubbles: true }))));
      assert.equal(await p.locator(".zv-paleta-napaka").innerText(), SL["zv.palette.green"]);
      await lastna.evaluate((i) => ((i.value = "#b0306a"), i.dispatchEvent(new Event("input", { bubbles: true })), i.dispatchEvent(new Event("change", { bubbles: true }))));
      await p.locator(".zv-paleta-okence button[type=submit]").click();
      await poteza(p, crta([100, 320], [400, 350], 20, 4), { tip: "pen", id: 22 });
      s = await zadnja();
      assert.equal(s.b, "#b0306a");
      // gumb Tanko: širina z drsnika ne velja več
      await p.locator('[data-debelina="0"]').click();
      await poteza(p, crta([100, 440], [400, 470], 20, 4), { tip: "pen", id: 23 });
      s = await zadnja();
      assert.deepEqual([s.b, s.w, s.d], ["#b0306a", undefined, 0]);
      // kapalka: barva prve poteze (oranžna); dotik ne nariše ničesar
      await p.locator('[data-barva="modra"]').click();
      await p.locator("[data-paleta]").click();
      assert.equal(await p.locator('.zv-paleta-okence [data-p-barva="#b0306a"]').count(), 1, "zadnje lastne barve");
      await p.locator(".zv-paleta-okence [data-kapalka]").click();
      await p.locator("#toast", { hasText: SL["zv.palette.pickHint"] }).waitFor();
      const n = await poteze(p);
      await poteza(p, [[250, 215], [250.2, 215.2]], { tip: "pen", id: 24 });
      assert.equal(await poteze(p), n, "kapalka ne riše");
      await poteza(p, crta([100, 560], [400, 590], 20, 4), { tip: "pen", id: 25 });
      assert.equal((await zadnja()).b, "oranzna");
      // kapalka: dlan (samo pisalo je vklopljeno) je ne porabi; prazno mesto pove, da ni poteze
      await p.locator("[data-paleta]").click();
      await p.locator(".zv-paleta-okence [data-kapalka]").click();
      await p.waitForTimeout(1600); // dlan šele po pravilu »takoj po pisalu«
      await poteza(p, [[600, 900], [600.5, 900.5]], { tip: "touch", id: 26 });
      await poteza(p, [[600, 1000], [600.2, 1000.2]], { tip: "pen", id: 27 });
      await p.locator("#toast", { hasText: SL["zv.palette.none"] }).waitFor();
      // Esc in drug gumb orodne vrstice kapalko prekličeta: naslednja poteza se nariše
      for (const [ime, preklic] of [["Esc", () => p.keyboard.press("Escape")], ["orodje", () => p.locator('[data-orodje="pero"]').click()]]) {
        await p.locator("[data-paleta]").click();
        await p.locator(".zv-paleta-okence [data-kapalka]").click();
        await p.locator(".zv-oder.zv-kapalka").waitFor();
        await preklic();
        await p.locator(".zv-oder.zv-kapalka").waitFor({ state: "detached" });
        const m = await poteze(p);
        await poteza(p, crta([100, 680], [400, 700], 20, 4), { tip: "pen", id: 28 });
        assert.equal(await poteze(p), m + 1, `po preklicu kapalke (${ime}) pisalo spet piše`);
      }
      // ozek telefon: paleta brez vodoravnega drsenja
      await p.setViewportSize({ width: 320, height: 640 });
      await p.locator("[data-slog]").click();
      await p.locator("[data-paleta]").click();
      const preseg = await p.locator(".zv-paleta-okence").evaluate((d) => d.scrollWidth - d.clientWidth);
      assert.ok(preseg <= 0, `paleta pri 320 px drsi vodoravno (${preseg} px)`);
      await p.keyboard.press("Escape");
      await p.waitForFunction(() => document.activeElement?.hasAttribute("data-slog"), null, { timeout: 3000 }); // fokus na gumbu sloga
      await p.setViewportSize({ width: 820, height: 1180 });
      // izbira ostane na napravi
      await p.reload();
      await p.waitForFunction(() => !document.documentElement.hasAttribute("data-zacetek"), null, { timeout: 60000 });
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      assert.equal(await p.locator("[data-paleta] .zv-paleta-pika").isVisible(), true);
      assert.equal(await p.locator('[data-barva="modra"]').getAttribute("aria-pressed"), "false");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("matematični papirji (funkcija 8): zvezek s koordinatnim sistemom, nova stran z izbiro papirja, vsi papirji", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      assert.equal(await p.locator(".zv-okence input[name=predloga]").count(), 11, "8 papirjev in 3 predloge strani (funkcija 25)");
      // ozek telefon: sličice v vrsticah, brez vodoravnega drsenja
      assert.ok(await p.locator(".zv-okence").evaluate((d) => d.scrollWidth <= d.clientWidth));
      await p.locator(".zv-okence input[name=naslov]").fill("Funkcije");
      await p.locator('.zv-okence label:has(input[value="koord"])').click();
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      // os x na sredini strani: temnejša od kara (barva osi, ne mreže)
      const os = await p.evaluate(() => {
        const cv = document.querySelector(".zv-oder canvas");
        const [kx, ky, ks] = document.querySelector(".zv-oder").dataset.kamera.split(",").map(Number);
        const dpr = cv.width / cv.clientWidth;
        const x = Math.round((300 - kx) * ks * dpr), y = Math.round((560 - ky) * ks * dpr);
        const c = cv.getContext("2d");
        let naj = 255;
        for (let d = -3; d <= 3; d++) naj = Math.min(naj, c.getImageData(x, y + d, 1, 1).data[0]);
        return naj;
      });
      assert.ok(os < 120, `os x ni narisana (${os})`);
      // nova stran z drugim papirjem: okence ponudi papir te strani, izberem milimetrskega
      await p.locator("[data-zv-nova-papir]").click();
      assert.equal(await p.locator('.zv-nova-stran input[name=predloga]:checked').getAttribute("value"), "koord");
      assert.equal(await p.evaluate(() => document.activeElement?.value), "koord", "fokus na izbranem papirju");
      await p.locator('.zv-nova-stran label:has(input[value="mm"])').click();
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/34-nova-stran-papir.png` });
      await p.locator(".zv-nova-stran button[type=submit]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 2);
      // preklic: strani ni več, fokus nazaj na gumb
      await p.locator("[data-zv-nova-papir]").click();
      await p.locator(".zv-nova-stran [data-zv-preklici]").click();
      assert.equal(await p.locator(".zv-slicica").count(), 2);
      assert.equal(await p.evaluate(() => document.activeElement?.hasAttribute("data-zv-nova-papir")), true);
      // »+« doda stran takoj, s papirjem tekoče strani (milimetrski)
      await p.locator("[data-zv-nova]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 3);
      // ozek telefon: spodnji trak z gumbom za papir ne drsi vodoravno, sličica ostane vidna
      await p.setViewportSize({ width: 320, height: 640 });
      const trak = await p.locator(".zv-trak").evaluate((n) => ({ preseg: n.scrollWidth - n.clientWidth, slicice: n.querySelector(".zv-slicice").getBoundingClientRect().width }));
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/36-trak-320.png` });
      assert.ok(trak.preseg <= 0 && trak.slicice >= 40, JSON.stringify(trak));
      await p.setViewportSize({ width: 390, height: 844 });
      const zid = await p.evaluate(async (sid) => (await (await fetch(`/api/students/${sid}/zvezek`)).json()).zvezki[0].id, a.sid);
      const s = await streznik(p, a.sid, zid);
      assert.deepEqual(s.strani.map((x) => x.predloga), ["koord", "mm", "mm"]);
      // vsi papirji in predloge strani (tisk.js, kot na papirju): pregled za posnetek in vsak ima svojo sliko
      const svg = await p.evaluate(async () => {
        const { svgStrani } = await import("/zvezek/tisk.js");
        const { PAPIRJI } = await import("/zvezek/oblike.js");
        return PAPIRJI.map((pr) => [pr, svgStrani({ predloga: pr, poteze: [] })]);
      });
      assert.equal(new Set(svg.map(([, x]) => x)).size, 11, "vsak papir je drugačen");
      assert.match(svg.find(([pr]) => pr === "cornell")[1], /Povzetek/, "napisi predlog v jeziku vmesnika");
      if (process.env.ZVEZEK_POSNETKI) {
        const q = await ctx.newPage();
        await q.setViewportSize({ width: 1240, height: 980 });
        await q.setContent(
          `<body style="margin:12px;font:15px system-ui;display:grid;grid-template-columns:repeat(4,1fr);gap:14px;background:#eef1f5">${svg
            .map(([pr, x]) => `<figure style="margin:0"><div style="border:1px solid #ccd;background:#fff">${x.replace(/width="800" height="1120"/, 'width="100%" style="display:block"')}</div><figcaption style="text-align:center;margin-top:4px">${SL[`zv.tpl.${pr}`]}</figcaption></figure>`)
            .join("")}</body>`,
        );
        await q.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/35-papirji.png` });
        await q.close();
      }
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});
