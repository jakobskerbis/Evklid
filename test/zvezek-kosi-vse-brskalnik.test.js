// Cela tabla iz kosov v pravem brskalniku (korak 9 neskončne table, PR 6; public/zvezek/kosi-vse.js, zvezek-kosi.js
// naloziVse in zaSlicico): sličica nariše 4 najgostejše kose (ne naloži jih v urejevalnik), »Pokaži celo tablo« ne
// bere kosov (od daleč okvirji iz kazala), tisk zajame vse kose (branje po največ 32, napredek v obvestilu, meja
// pomnilnika ostane), predogled različice table iz kosov nariše njene kose, prepis pošlje do 4 izrezov cele table.
import test from "node:test";
import assert from "node:assert/strict";
import { beriPdf } from "../server/priprava/uvoz.js";
import SL from "../public/zvezek/sl.js";
import { vZapis, KOS, PF_KOSI, PERO_BARVE } from "../public/zvezek/poteza.js";
import { MAX_CISTIH } from "../public/zvezek/zvezek-kosi.js";
import { chromium, opts, A, withServer, odpri, naJaz, crta } from "./zvezek-pomoc-brskalnik.js";

test.after(() => chromium?.close());

const SIR = 10, VIS = 4; // 40 kosov
const OB = [0, 0, SIR * KOS, VIS * KOS];
const NA_KOS = 50;
const GOSTI = ["9,0", "0,3", "5,3", "9,3"]; // po 80 potez: sličica (po ky, kx)
const steviloPotez = (kx, ky) => (GOSTI.includes(`${kx},${ky}`) ? 80 : NA_KOS);
const potezaV = (x, y) => vZapis({ o: "pero", b: "crna", d: 1, w: 3, pts: crta([x, y], [x + 50, y + 30], 10, 2).map(([a, b]) => [a, b, 0.5]) }, OB);
const potezeKosa = (kx, ky) => Array.from({ length: steviloPotez(kx, ky) }, (_, j) => potezaV(kx * KOS + 200 + (j % 8) * 70, ky * KOS + 200 + Math.floor(j / 8) * 70));
const VSEH = Array.from({ length: SIR * VIS }, (_, i) => steviloPotez(i % SIR, Math.floor(i / SIR))).reduce((a, b) => a + b, 0);

async function tabla(a, poteze, predmeti = []) {
  const pot = `/api/students/${a.sid}/zvezek`;
  const z = (await a.c(pot, { method: "POST", body: { naslov: "Cela", format: "neskoncna", predloga: "karo" } })).body.zvezek;
  const s0 = (await a.c(`${pot}/${z.id}`)).body.strani[0];
  const sp = `${pot}/${z.id}/strani/${s0.id}`;
  const r = await a.c(sp, { method: "PUT", body: { vsebina: { v: 1, ob: OB, poteze, predmeti, pr: 1, pj: 1, pf: 3, pt: 1 }, razlicica: s0.razlicica } });
  assert.equal(r.status, 200, JSON.stringify(r.body));
  const k = await a.c(`${sp}/kosi`, { method: "PUT", body: { pf: PF_KOSI, kosi: [], pretvori: r.body.razlicica } });
  assert.equal(k.status, 200, JSON.stringify(k.body));
  return { z, sp };
}

async function tablaZRazlicico(a, store) {
  const poteze = Array.from({ length: SIR * VIS }, (_, i) => potezeKosa(i % SIR, Math.floor(i / SIR))).flat();
  const { z, sp } = await tabla(a, poteze);
  // različica table iz kosov: po 15 minutah zapis kosa 0,0 posname stanje (glava + kazalci na kose)
  store.db.prepare("UPDATE zvezek_razlicice SET created_at = datetime(created_at, '-16 minutes')").run();
  const k00 = (await a.c(`${sp}/kosi?k=0,0`)).body.kosi[0];
  const w = await a.c(`${sp}/kosi`, { method: "PUT", body: { pf: PF_KOSI, kosi: [{ kx: 0, ky: 0, razlicica: k00.razlicica, vsebina: { v: 1, poteze: [...k00.vsebina.poteze, potezaV(1000, 1000)], predmeti: [] } }] } });
  assert.equal(w.status, 200, JSON.stringify(w.body));
  const razlicice = (await a.c(`${sp}/razlicice`)).body.razlicice;
  assert.ok(store.db.prepare("SELECT glava FROM zvezek_razlicice WHERE id = ?").get(razlicice[0].id).glava != null, "najnovejša različica je tabla iz kosov");
  return { z, sp, rid: razlicice[0].id };
}
// GET …/kosi?k=…: seznam ključev vsake zahteve
const branja = (zahtevki) => zahtevki.filter((u) => /\/kosi\?k=/.test(u)).map((u) => new URL(u).searchParams.get("k").split(";"));
const dataset = (p) => p.evaluate(() => ({ ...document.querySelector(".zv-urejevalnik").dataset }));
const naloženo = (p) => p.waitForFunction(() => {
  const d = document.querySelector(".zv-urejevalnik")?.dataset;
  return d?.kosiNalaganje === "0" && Number(d.kosiNalozeni) > 0;
}, null, { timeout: 20000 });
// slikovnih točk črnega črnila na platnu (zelo pomanjšano: svetlo sivo, nenasičeno; papir #fffefb, mreža modrikasta)
const crnilo = (p, sel) => p.evaluate((sel) => {
  const cv = document.querySelector(sel), d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
  let n = 0;
  for (let k = 0; k < d.length; k += 4) if (d[k + 3] > 200 && d[k] < 245 && Math.max(d[k], d[k + 1], d[k + 2]) - Math.min(d[k], d[k + 1], d[k + 2]) < 18) n++;
  return n;
}, sel);

test("tabla iz kosov (PR 6): sličica iz 4 najgostejših kosov, »Pokaži celo tablo« brez branja kosov, tisk vseh kosov, predogled različice, prepis do 4 izrezov", opts, async () => {
  await withServer(async ({ base, signup, store }) => {
    const a = await signup(A);
    const t = await tablaZRazlicico(a, store);
    const { ctx, p, napake, zahtevki } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const prepisi = [];
    await p.route("**/zvezek/prepis", async (r) => {
      const b = JSON.parse(r.request().postData());
      prepisi.push(b.slike || [b.image]);
      await r.fulfill({ status: 200, contentType: "application/json", body: JSON.stringify({ besedilo: "", razlicica: b.razlicica }) });
    });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${t.z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await naloženo(p);
      await p.evaluate(() => (window.slikaSlicice = () => document.querySelector(".zv-slicica canvas").toDataURL()));
      const slikaPrej = await p.evaluate(() => slikaSlicice());

      // sličica: en GET s 4 najgostejšimi kosi (ki niso naloženi), nato črnilo na sličici; urejevalnik jih ne naloži
      // (gosti kos v obroču vidnega dela je že naložen in se ne bere znova)
      const zaSlicico = () => branja(zahtevki).filter((k) => k.every((x) => GOSTI.includes(x)));
      for (let i = 0; i < 100 && !zaSlicico().length; i++) await p.waitForTimeout(100);
      assert.equal(zaSlicico().length, 1, JSON.stringify(branja(zahtevki)));
      assert.ok(zaSlicico()[0].length >= 2, JSON.stringify(zaSlicico()));
      // sličica se po branju nariše znova (z vsemi 4 kosi: drugačna slika kot iz naloženega kosa)
      await p.waitForFunction((prej) => slikaSlicice() !== prej, slikaPrej, { timeout: 15000 });
      let d = await dataset(p);
      const potezPrej = d.poteze;
      assert.ok(Number(d.kosiNalozeni) <= MAX_CISTIH, JSON.stringify(d));

      // »Pokaži celo tablo«: vsa tabla na zaslonu, noben nov GET kosov, v pomnilniku isti kosi
      const prej = zahtevki.length;
      const nalozeniPrej = d.kosiNalozeni;
      await p.locator('.zv-slicica[data-i="0"]').dispatchEvent("contextmenu");
      await p.locator('.zv-moznosti-okence [data-akcija="celo"]').click();
      await p.waitForTimeout(800);
      const okno = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const [ix, iy] = oder.dataset.izhodisce.split(",").map(Number);
        return [kx - ix, ky - iy, kx - ix + oder.clientWidth / ks, ky - iy + oder.clientHeight / ks];
      });
      // (velika tabla: ne manj kot najmanjša povečava) na zaslonu več kosov s črnilom, kot jih sme biti v pomnilniku
      let vidnih = 0;
      for (let kx = 0; kx < SIR; kx++) for (let ky = 0; ky < VIS; ky++) if (kx * KOS + 200 <= okno[2] && kx * KOS + 800 >= okno[0] && ky * KOS + 200 <= okno[3] && ky * KOS + 950 >= okno[1]) vidnih++;
      assert.ok(vidnih > MAX_CISTIH, `okno ${okno}, vidnih ${vidnih}`);
      assert.deepEqual(branja(zahtevki.slice(prej)), [], "od daleč se kosi ne berejo");
      d = await dataset(p);
      assert.equal(d.kosiNalozeni, nalozeniPrej);

      // tisk (en pomanjšan list): vse poteze vseh kosov; branje po največ 32 kosov z napredkom; po tisku meja pomnilnika
      const predTiskom = zahtevki.length;
      await p.evaluate(() => {
        window.__potez = null;
        window.print = () => (window.__potez = [...document.querySelectorAll(".zv-tisk svg path")].filter((x) => x.getAttribute("fill") === window.__barva).length);
      });
      await p.evaluate((b) => (window.__barva = b), PERO_BARVE.crna);
      await p.locator("[data-zv-tisk]").click();
      await p.locator(".zv-okence-izvoz").waitFor();
      await p.locator('.zv-okence-izvoz input[name="tabla"][value="en"]').check();
      await p.locator('.zv-okence-izvoz button[value="ok"]').click();
      await p.locator("#toast", { hasText: SL["zv.chunks.loading"].split(" … ")[0] }).waitFor({ timeout: 15000 });
      await p.waitForFunction(() => window.__potez != null, null, { timeout: 30000 });
      assert.equal(await p.evaluate(() => window.__potez), VSEH + 1, "vse poteze (+ poteza različice v kosu 0,0)");
      const tisk = branja(zahtevki.slice(predTiskom));
      assert.ok(tisk.length >= 1 && tisk.every((k) => k.length <= 32), JSON.stringify(tisk.map((k) => k.length)));
      assert.equal(new Set(tisk.flat()).size, SIR * VIS - Number(nalozeniPrej), "prebrani vsi nenaloženi kosi");
      await p.mouse.click(5, 5);
      await p.waitForFunction(() => !document.querySelector(".zv-tisk"));
      d = await dataset(p);
      assert.deepEqual([d.kosiNalozeni, d.poteze], [nalozeniPrej, potezPrej], "stran v urejevalniku: isti kosi (meja pomnilnika)");

      // predogled različice table iz kosov: črnilo vseh njenih kosov
      await p.locator('.zv-slicica[data-i="0"]').dispatchEvent("contextmenu");
      await p.locator('.zv-moznosti-okence [data-akcija="razlicice"]').click();
      await p.locator(`.zv-razlicice-okence input[name=v][value="${t.rid}"]`).check();
      await p.locator(".zv-razlicica-predogled[data-nalozeno]").waitFor({ timeout: 15000 });
      const pred = await crnilo(p, ".zv-razlicica-predogled");
      // primerjava: ista tabla brez potez na enako velikem platnu
      await p.evaluate(async (ob) => {
        const { narisiSlicico } = await import("/zvezek/stran.js");
        const prvi = document.querySelector(".zv-razlicica-predogled"), cv = document.createElement("canvas");
        cv.className = "zv-razlicica-predogled zv-prazen-predogled";
        prvi.after(cv);
        narisiSlicico(cv, { predloga: "karo", format: "neskoncna", ob, poteze: [], predmeti: [] });
      }, OB);
      const prazen = await crnilo(p, ".zv-prazen-predogled");
      assert.ok(pred > prazen + 50, `črnilo v predogledu ${pred}, brez potez ${prazen}`);
      await p.keyboard.press("Escape");
      await p.locator(".zv-razlicice-okence").waitFor({ state: "detached" });

      // prepis (iskanje): do 4 izrezi cele table (prebrani vsi nenaloženi kosi)
      const predPrepisom = zahtevki.length;
      await p.locator("[data-zv-kazalo]").click();
      await p.waitForFunction(() => document.querySelector(".zv-okence-kazalo"), null, { timeout: 10000 });
      for (let i = 0; i < 100 && !prepisi.length; i++) await p.waitForTimeout(100);
      assert.equal(prepisi.length, 1);
      assert.ok(prepisi[0].length >= 1 && prepisi[0].length <= 4, `izrezov ${prepisi[0].length}`);
      assert.equal(new Set(branja(zahtevki.slice(predPrepisom)).flat()).size, SIR * VIS - Number(nalozeniPrej));
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("#539: PDF table iz kosov upošteva a=5 tudi pred obiskom kosa z računom 2*a+1", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    // Prirejanje in račun sta v kosu 7,0. V naravni velikosti sta na različnih listih A4.
    const racun = (id, y, vnos) => ({ vrsta: "racun", id, x: 8500, y, v: 18, vnos, c: 1 });
    const predmeti = [racun("a", 200, "a=5"), racun("odvisni", 1040, "2*a+1"), racun("kontrola", 1120, "2*5+1")];
    const { z } = await tabla(a, [potezaV(6000, 2400), potezaV(8800, 1100)], predmeti);
    const { ctx, p, napake, zahtevki } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await naloženo(p);
      const izvozi = async (nacin) => {
        const prej = await dataset(p);
        await p.evaluate(() => {
          window.__tisk = false;
          window.print = () => (window.__tisk = true);
        });
        await p.locator("[data-zv-tisk]").click();
        await p.locator(`.zv-okence-izvoz input[name="tabla"][value="${nacin}"]`).check();
        await p.locator('.zv-okence-izvoz button[value="ok"]').click();
        await p.waitForFunction(() => window.__tisk);
        const pdf = await beriPdf(await p.pdf({ preferCSSPageSize: true, printBackground: true }));
        await p.mouse.click(5, 5);
        await p.waitForFunction(() => !document.querySelector(".zv-tisk"));
        const po = await dataset(p);
        assert.deepEqual([po.kosiNalozeni, po.poteze], [prej.kosiNalozeni, prej.poteze], "izvoz ne naloži kosov v urejevalnik");
        assert.ok(Number(po.kosiNalozeni) <= MAX_CISTIH);
        return pdf.strani.map((s) => s.vrstice.map((v) => v.besedilo).join("").replace(/\s/g, ""));
      };

      const od = zahtevki.length;
      const en = await izvozi("en");
      assert.ok(branja(zahtevki.slice(od)).flat().includes("7,0"), "tisk prebere manjkajoči kos");
      assert.equal(await p.locator('.zv-predmeti [data-pid="odvisni"]').count(), 0);
      assert.deepEqual(en, ["=5=11=11"]);
      const listi = await izvozi("listi");
      assert.deepEqual(listi.filter(Boolean), ["=5", "=11=11"]);

      await p.locator(".zv-oder").evaluate((o) => {
        const [x, y, s] = o.dataset.kamera.split(",").map(Number);
        const [ix, iy] = o.dataset.izhodisce.split(",").map(Number);
        const deltaX = (8500 + ix - x) * s - o.clientWidth / 2, deltaY = (1040 + iy - y) * s - o.clientHeight / 2;
        o.dispatchEvent(new WheelEvent("wheel", { bubbles: true, cancelable: true, deltaX, deltaY }));
      });
      await p.locator('.zv-predmeti [data-pid="odvisni"][data-ok="1"]').waitFor();
      await naloženo(p);
      const poObisku = zahtevki.length;
      assert.deepEqual(await izvozi("en"), en);
      assert.deepEqual(await izvozi("listi"), listi);
      assert.ok(!branja(zahtevki.slice(poObisku)).flat().includes("7,0"), "po obisku tisk uporabi že naloženi kos");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});
