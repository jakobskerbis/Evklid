// Tabla iz kosov v pravem brskalniku (korak 9 neskončne table, PR 5; public/zvezek/zvezek-kosi.js, pomočnik
// test/zvezek-pomoc-brskalnik.js): tabla s 40 kosi (narejena prek API, PUT …/kosi pretvori) naloži ob odprtju le vidne
// kose in en obroč, premik naloži manjkajoče, v pomnilniku ostane največ MAX_CISTIH kosov, poteza shrani le svoj kos,
// razveljavi deluje tudi po premiku daleč stran, delna radirka čez rob kosa, laso čez 4 kose preživi ponovno nalaganje.
// Meritev: čas odprtja table iz kosov proti enaki tabli v enem zapisu.
import test from "node:test";
import assert from "node:assert/strict";
import SL from "../public/zvezek/sl.js";
import { vZapis, izZapisa, KOS, PF_KOSI } from "../public/zvezek/poteza.js";
import { MAX_CISTIH } from "../public/zvezek/zvezek-kosi.js";
import { chromium, opts, A, withServer, odpri, naJaz, poteza, crta, poteze, streznik } from "./zvezek-pomoc-brskalnik.js";

test.after(() => chromium?.close());

const SIR = 10, VIS = 4; // 40 kosov
const OB = [0, 0, SIR * KOS, VIS * KOS];
const NA_KOS = 60; // potez v kosu (cela tabla ~420 KB, pod mejo strani 512 KB)
// Poteze kosa (kx, ky): v notranjosti [200, 700] točk od roba kosa (pasovi ob robovih kosov ostanejo prazni za test).
function potezeKosa(kx, ky) {
  return Array.from({ length: NA_KOS }, (_, j) => {
    const x = kx * KOS + 200 + (j % 6) * 80, y = ky * KOS + 200 + Math.floor(j / 6) * 50;
    return vZapis({ o: "pero", b: "crna", d: 1, w: 3, pts: crta([x, y], [x + 60, y + 40], 16, 2).map(([a, b]) => [a, b, 0.5]) }, OB);
  });
}
const vsePoteze = () => Array.from({ length: SIR * VIS }, (_, i) => potezeKosa(i % SIR, Math.floor(i / SIR))).flat();

// Zvezek z eno neskončno tablo te vsebine v enem zapisu (pf 3); kosi: pretvorjena v tablo iz kosov.
async function tabla(a, naslov, kosi) {
  const pot = `/api/students/${a.sid}/zvezek`;
  const z = (await a.c(pot, { method: "POST", body: { naslov, format: "neskoncna", predloga: "karo" } })).body.zvezek;
  const s0 = (await a.c(`${pot}/${z.id}`)).body.strani[0];
  const vsebina = { v: 1, ob: OB, poteze: vsePoteze(), predmeti: [], pr: 1, pj: 1, pf: 3, pt: 1 };
  const r = await a.c(`${pot}/${z.id}/strani/${s0.id}`, { method: "PUT", body: { vsebina, razlicica: s0.razlicica } });
  assert.equal(r.status, 200, JSON.stringify(r.body));
  if (kosi) {
    const k = await a.c(`${pot}/${z.id}/strani/${s0.id}/kosi`, { method: "PUT", body: { pf: PF_KOSI, kosi: [], pretvori: r.body.razlicica } });
    assert.equal(k.status, 200, JSON.stringify(k.body));
    assert.equal(k.body.kosi.length, SIR * VIS);
  }
  return { z, sid: s0.id, sp: `${pot}/${z.id}/strani/${s0.id}`, bajtov: JSON.stringify(vsebina).length };
}
const kosStreznika = async (a, t, kx, ky) => (await a.c(`${t.sp}/kosi?k=${kx},${ky}`)).body.kosi[0];
const potezeKosaNaStrezniku = async (a, t, kx, ky) => ((await kosStreznika(a, t, kx, ky)).vsebina?.poteze || []).map(izZapisa);
// ključi kosov iz zahtev GET …/kosi?k=…
const zahtevaniKosi = (zahtevki) => zahtevki.filter((u) => /\/kosi\?k=/.test(u)).flatMap((u) => new URL(u).searchParams.get("k").split(";"));
// Nalaganje po zadnjem premiku je končano (premakniPogled počaka, da ga zvezek-kosi.js obdela); s shranjeno: tudi
// tabla je shranjena, zato je meja pomnilnika že uveljavljena (zvezek-kosi.js odlozi ob koncu nalaganja in ob shranitvi).
const naloženo = (p, { shranjena = true } = {}) => p.waitForFunction((shranjena) => {
  const d = document.querySelector(".zv-urejevalnik")?.dataset;
  return d?.kosiNalaganje === "0" && Number(d.kosiNalozeni) > 0 && (!shranjena || document.querySelector(".zv-stanje")?.dataset.stanje === "saved");
}, shranjena, { timeout: 20000 });
const nalozenih = (p) => p.evaluate(() => Number(document.querySelector(".zv-urejevalnik").dataset.kosiNalozeni));
// okno kamere v točkah strani (izhodišče table je 0, 0: obseg se začne v 0, 0)
const okno = (p) =>
  p.evaluate(() => {
    const oder = document.querySelector(".zv-oder");
    const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
    const [ix, iy] = oder.dataset.izhodisce.split(",").map(Number);
    return [kx - ix, ky - iy, kx - ix + oder.clientWidth / ks, ky - iy + oder.clientHeight / ks];
  });
// Kolesce: izris v naslednji sliki (stran.js narisiKmalu), tam obKamera zahteva korak zvezek-kosi.js za sliko pozneje;
// povratni klici requestAnimationFrame se izvedejo po vrsti, zato je po dveh slikah korak gotovo obdelal novo kamero
// (brez čakanja na čas).
async function premakniPogled(p, dx, dy) {
  const ks = await p.evaluate(() => Number(document.querySelector(".zv-oder").dataset.kamera.split(",")[2]));
  await p.evaluate(async ([dx, dy]) => {
    document.querySelector(".zv-oder").dispatchEvent(new WheelEvent("wheel", { bubbles: true, cancelable: true, deltaX: dx, deltaY: dy, clientX: 400, clientY: 500 }));
    for (let i = 0; i < 2; i++) await new Promise((ok) => requestAnimationFrame(ok));
  }, [dx * ks, dy * ks]);
}
const vZvezek = async (p, zid) => {
  await p.locator(`[data-zv-odpri="${zid}"]`).click();
  await p.locator(".zv-urejevalnik .zv-oder").waitFor();
};
// počaka, da pogoj velja (stanje, ne čas: vsak poskus po kratkem premoru, največ 15 s)
async function cakajNa(pogoj) {
  for (let i = 0; i < 300; i++) {
    if (await pogoj()) return;
    await new Promise((ok) => setTimeout(ok, 50));
  }
  assert.fail("pogoj ne velja");
}
const shranjeno = (p) => p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "saved", null, { timeout: 15000 });

test("tabla iz kosov (PR 5): ob odprtju vidni kosi in obroč, premik naloži več, meja pomnilnika, brez podvojenih potez", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const t = await tabla(a, "Kosi", true);
    const { ctx, p, napake, zahtevki } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      const prej = zahtevki.length;
      await vZvezek(p, t.z.id);
      await naloženo(p);
      // le vidni kosi in en obroč: celice okna ±1 (na sredini table 4 × 4 = 16 od 40), vsak kos enkrat
      const [x0, y0, x1, y1] = await okno(p);
      const celice = new Set();
      for (let kx = Math.floor(x0 / KOS) - 1; kx <= Math.floor(x1 / KOS) + 1; kx++) for (let ky = Math.floor(y0 / KOS) - 1; ky <= Math.floor(y1 / KOS) + 1; ky++) if (kx >= 0 && ky >= 0 && kx < SIR && ky < VIS) celice.add(`${kx},${ky}`);
      let k = zahtevaniKosi(zahtevki.slice(prej));
      assert.deepEqual(new Set(k), celice);
      assert.equal(k.length, celice.size, "vsak kos ena zahteva");
      assert.ok(k.length < SIR * VIS / 2, `naloženih ${k.length} od ${SIR * VIS}`);
      assert.equal(await poteze(p), k.length * NA_KOS);
      assert.equal(await nalozenih(p), k.length);
      // premik za dva kosa desno: naložijo se le novi kosi (stolpec, ki pride v obroč)
      let n = zahtevki.length;
      await premakniPogled(p, 2 * KOS, 0);
      await naloženo(p);
      const novi = zahtevaniKosi(zahtevki.slice(n));
      assert.ok(novi.length > 0 && novi.every((x) => !k.includes(x)), JSON.stringify(novi));
      // vožnja čez vso tablo: v pomnilniku nikoli več kot MAX_CISTIH kosov (ni umazanih ne zgodovine)
      for (const [dx, dy] of [[3 * KOS, 0], [0, 3 * KOS], [-3 * KOS, 0], [-3 * KOS, 0], [-3 * KOS, 0], [0, -3 * KOS], [3 * KOS, 0]]) {
        await premakniPogled(p, dx, dy);
        await naloženo(p);
        assert.ok((await nalozenih(p)) <= MAX_CISTIH, `naloženih ${await nalozenih(p)}`);
        assert.equal(await poteze(p), (await nalozenih(p)) * NA_KOS, "brez podvojenih potez");
      }
      assert.equal(new Set(zahtevaniKosi(zahtevki.slice(prej))).size, SIR * VIS, "vsi kosi so bili kdaj naloženi");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("tabla iz kosov (PR 5): poteza shrani le svoj kos, razveljavi po premiku daleč, radirka čez rob kosa, laso čez 4 kose po ponovnem nalaganju", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const t = await tabla(a, "Kosi", true);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const puti = [];
    p.on("request", (r) => r.method() === "PUT" && /\/kosi$/.test(r.url()) && puti.push(JSON.parse(r.postData()).kosi.map((x) => `${x.kx},${x.ky}`)));
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await vZvezek(p, t.z.id);
      await naloženo(p);
      // okno na sredini: x 5575–6425, y 1789–3011 (kosi 4–5 × 1–2)
      const [x0, y0] = await okno(p);
      assert.ok(x0 < 5800 && y0 < 1950, JSON.stringify([x0, y0]));
      // poteza v kosu (4, 1): PUT samo s tem kosom
      await poteza(p, crta([5560 + 100, 2000], [5760, 2060]), { id: 31 });
      await shranjeno(p);
      assert.deepEqual(puti, [["4,1"]]);
      assert.equal((await potezeKosaNaStrezniku(a, t, 4, 1)).length, NA_KOS + 1);
      // levi rob table: poteza v kosu (0, 1) (pas ob robu kosa je prazen)
      const zacetek = await okno(p);
      await premakniPogled(p, -zacetek[0] - 600, 0);
      await naloženo(p);
      assert.ok((await okno(p))[0] < 0, "levi rob");
      puti.length = 0;
      await poteza(p, crta([300, 2000], [450, 2060]), { id: 34 });
      await shranjeno(p);
      assert.deepEqual(puti, [["0,1"]]);
      assert.equal((await potezeKosaNaStrezniku(a, t, 0, 1)).length, NA_KOS + 1);
      // daleč stran (desni rob table): kosi se odložijo (v pomnilniku največ MAX_CISTIH), kos (0, 1) ostane zaradi
      // zgodovine (brez tega bi razveljavi potezo zbrisal le na zaslonu); razveljavi jo zbriše tudi na strežniku
      for (let i = 0; i < 8; i++) {
        await premakniPogled(p, 1.5 * KOS, i % 2 ? -KOS : KOS);
        await naloženo(p);
        assert.ok((await nalozenih(p)) <= MAX_CISTIH, `naloženih ${await nalozenih(p)}`);
      }
      assert.ok((await okno(p))[2] > SIR * KOS - 600, "desni rob");
      puti.length = 0;
      await p.locator("[data-razveljavi]").click();
      await shranjeno(p);
      assert.deepEqual(puti, [["0,1"]]);
      assert.equal((await potezeKosaNaStrezniku(a, t, 0, 1)).length, NA_KOS);
      assert.equal((await potezeKosaNaStrezniku(a, t, 4, 1)).length, NA_KOS + 1, "prejšnja poteza ostane");
      // nazaj na sredino (izhodišče ostane 0, 0)
      const zdaj = await okno(p);
      await premakniPogled(p, zacetek[0] - zdaj[0], zacetek[1] - zdaj[1]);
      await naloženo(p);
      assert.ok(Math.abs((await okno(p))[0] - zacetek[0]) < 1, "spet na sredini");
      // delna radirka čez rob kosov 4 | 5: poteza iz kosa (4, 1) čez x = 6000, radirka pri x = 6080 (desni del gre v kos 5)
      await poteza(p, crta([5850, 2000], [6150, 2000], 30), { id: 32 });
      await shranjeno(p);
      await p.locator('[data-orodje="radirka"]').click();
      await p.locator("[data-radirka-del]").click();
      puti.length = 0;
      await poteza(p, crta([6080, 1940], [6080, 2060], 8), { id: 33 });
      await shranjeno(p);
      assert.deepEqual(puti.flat().sort(), ["4,1", "5,1"]);
      const v4 = await potezeKosaNaStrezniku(a, t, 4, 1), v5 = await potezeKosaNaStrezniku(a, t, 5, 1);
      assert.equal(v4.length, NA_KOS + 2);
      assert.equal(v5.length, NA_KOS + 1);
      const levi = v4.at(-1).pts.map((q) => q[0]), desni = v5.at(-1).pts.map((q) => q[0]);
      assert.ok(Math.min(...levi) < 5860 && Math.max(...levi) < 6080, JSON.stringify([Math.min(...levi), Math.max(...levi)]));
      assert.ok(Math.min(...desni) > 6080 && Math.max(...desni) > 6140, JSON.stringify([Math.min(...desni), Math.max(...desni)]));
      // laso čez 4 kose ob oglišču (6000, 2400): štiri kratke poteze, izbor se premakne za (60, 120): zgornji dve
      // preideta iz kosov (4, 1) in (5, 1) v (4, 2) in (5, 2)
      await p.locator('[data-orodje="pero"]').click();
      const mesta = [[5870, 2300], [6070, 2300], [5870, 2500], [6070, 2500]];
      for (const [j, [x, y]] of mesta.entries()) await poteza(p, crta([x, y], [x + 60, y]), { id: 40 + j });
      await shranjeno(p);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[5820, 2240], [6180, 2240], [6180, 2560], [5820, 2560], [5820, 2242]], { id: 50 });
      await p.locator(".zv-izbor-okence").waitFor();
      await poteza(p, crta([5900, 2300], [5960, 2420], 8), { id: 51 });
      await shranjeno(p);
      await p.reload();
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await vZvezek(p, t.z.id);
      await naloženo(p);
      const premaknjene = [];
      for (const [kx, ky] of [[4, 1], [5, 1], [4, 2], [5, 2]]) {
        const ps = await potezeKosaNaStrezniku(a, t, kx, ky);
        assert.equal(ps.length, NA_KOS + (kx === 4 && ky === 1 ? 2 : ky === 1 ? 1 : 2), `${kx},${ky}`);
        premaknjene.push(...ps.filter((s) => s.pts[0][0] >= 5800 && s.pts[0][0] < 6200 && s.pts[0][1] >= 2250));
      }
      assert.deepEqual(premaknjene.map((s) => [Math.round(s.pts[0][0]), Math.round(s.pts[0][1])]).sort(), mesta.map(([x, y]) => [x + 60, y + 120]).sort());
      // po ponovnem nalaganju jih ima tudi stran v pomnilniku (vsak kos enkrat)
      const vPomnilniku = await p.evaluate(() => Number(document.querySelector(".zv-urejevalnik").dataset.poteze));
      assert.equal(vPomnilniku, (await nalozenih(p)) * NA_KOS + 7);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

// Meja pomnilnika ne odloži kosa z izbranimi potezami in nobenega kosa, dokler tabla ni shranjena (zapis na strežnik
// zadržimo); ko se shrani, je meja takoj spet dosežena. Zaprtje urejevalnika takoj po potezi jo shrani.
test("tabla iz kosov (PR 5): brez odlaganja ob izboru in neshranjeni spremembi, meja po shranitvi, zaprtje shrani", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const t = await tabla(a, "Kosi", true);
    const { ctx, p, napake, zahtevki } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const zadrzani = [];
    let zadrzi = false;
    await p.route((u) => /\/kosi$/.test(u.pathname), (r) => (zadrzi && r.request().method() === "PUT" ? zadrzani.push(r) : r.continue()));
    const dalec = async () => {
      for (let i = 0; i < 8; i++) {
        await premakniPogled(p, 1.5 * KOS, i % 2 ? -KOS : KOS);
        await naloženo(p, { shranjena: !zadrzi });
        if (!zadrzi) assert.ok((await nalozenih(p)) <= MAX_CISTIH, `naloženih ${await nalozenih(p)}`);
      }
      assert.ok((await okno(p))[2] > SIR * KOS - 600, "desni rob");
    };
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await vZvezek(p, t.z.id);
      await naloženo(p);
      const zacetek = await okno(p);
      const vrni = async (na) => {
        const zdaj = await okno(p);
        await premakniPogled(p, na[0] - zdaj[0], na[1] - zdaj[1]);
        await naloženo(p);
      };
      // dva kosa levo (okno v kosih 2–3), izbor z lasom v kosu (3, 2) (poteze kosa so od x 3800, y 2600), nato daleč
      // desno in nazaj: sosednja kosa (3, 1) in (3, 3) sta bila odložena, kos z izborom ne
      await premakniPogled(p, -2 * KOS, 0);
      await naloženo(p);
      const levo = await okno(p);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[3780, 2580], [4020, 2580], [4020, 2760], [3780, 2760], [3780, 2582]], { id: 70 });
      await p.locator(".zv-izbor-okence").waitFor();
      await dalec();
      assert.ok(await p.evaluate(() => !!document.querySelector(".zv-izbor-okence")), "izbor ostane");
      const n = zahtevki.length;
      await vrni(levo);
      const znova = zahtevaniKosi(zahtevki.slice(n));
      assert.ok(znova.includes("3,1") && znova.includes("3,3") && !znova.includes("3,2"), JSON.stringify(znova));
      await vrni(zacetek);
      await p.locator('[data-orodje="pero"]').click();
      // neshranjena sprememba (zapis zadržan): med vožnjo se nič ne odloži
      zadrzi = true;
      await poteza(p, crta([6050, 2450], [6150, 2480]), { id: 71 });
      await dalec();
      const brez = await nalozenih(p);
      assert.ok(brez > MAX_CISTIH, `naloženih ${brez}`);
      assert.equal(await poteze(p), brez * NA_KOS + 1);
      assert.notEqual(await p.evaluate(() => document.querySelector(".zv-stanje")?.dataset.stanje), "saved");
      // zapis gre naprej: ko je tabla shranjena, je meja dosežena brez novega premika
      await cakajNa(() => zadrzani.length > 0);
      zadrzi = false;
      for (const r of zadrzani.splice(0)) await r.continue();
      await naloženo(p);
      assert.ok((await nalozenih(p)) <= MAX_CISTIH, `naloženih ${await nalozenih(p)}`);
      assert.equal(await poteze(p), (await nalozenih(p)) * NA_KOS + 1);
      assert.equal((await potezeKosaNaStrezniku(a, t, 5, 2)).length, NA_KOS + 1);
      // poteza in takoj zaprtje urejevalnika (pred zamikom shranjevanja): poteza je na strežniku
      const [x0, y0, x1, y1] = await okno(p);
      const [cx, cy] = [(x0 + x1) / 2, (y0 + y1) / 2];
      const [kx, ky] = [Math.floor(cx / KOS), Math.floor(cy / KOS)];
      const prej = (await potezeKosaNaStrezniku(a, t, kx, ky)).length;
      await poteza(p, crta([cx, cy], [cx + 80, cy + 30]), { id: 72 });
      await p.locator(".zv-nazaj").click();
      await p.locator(`[data-zv-odpri="${t.z.id}"]`).waitFor();
      await cakajNa(async () => (await potezeKosaNaStrezniku(a, t, kx, ky)).length === prej + 1);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

// Spor (409): druga naprava je medtem pisala v isti kos; zapis združi obe potezi, tabla se nariše znova z obvestilom.
test("tabla iz kosov (PR 5): spor v kosu se združi, obe potezi ostaneta, obvestilo", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const t = await tabla(a, "Kosi", true);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await vZvezek(p, t.z.id);
      await naloženo(p);
      const prej = await poteze(p);
      // druga naprava: poteza v kos (4, 1) mimo te naprave
      const k = await kosStreznika(a, t, 4, 1);
      const tuja = vZapis({ o: "pero", b: "rdeca", d: 1, w: 3, pts: crta([5700, 2100], [5800, 2150], 12).map(([x, y]) => [x, y, 0.5]) }, OB);
      const r = await a.c(`${t.sp}/kosi`, { method: "PUT", body: { pf: PF_KOSI, kosi: [{ kx: 4, ky: 1, razlicica: k.razlicica, vsebina: { v: 1, poteze: [...k.vsebina.poteze, tuja], predmeti: [] } }] } });
      assert.equal(r.status, 200, JSON.stringify(r.body));
      await poteza(p, crta([5660, 2000], [5760, 2060]), { id: 61 });
      await p.locator("#toast", { hasText: SL["zv.chunks.merged"] }).waitFor();
      await shranjeno(p);
      assert.equal(await poteze(p), prej + 2, "obe potezi v pomnilniku");
      assert.equal((await potezeKosaNaStrezniku(a, t, 4, 1)).length, NA_KOS + 2, "obe potezi na strežniku");
      assert.deepEqual(napake.filter((m) => !/status of 409/.test(m)), []); // 409 je pričakovan (brskalnik ga izpiše)
    } finally {
      await ctx.close();
    }
  });
});

// Meritev (PR 5, prej/potem): čas od klika na zvezek do izrisane table, tabla v enem zapisu (prej) proti isti tabli iz
// kosov (potem); mediana treh odprtij. Manjše je boljše.
test("tabla iz kosov (PR 5): meritev odprtja proti tabli v enem zapisu", opts, async (tt) => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const ena = await tabla(a, "En zapis", false);
    const kosi = await tabla(a, "Kosi", true);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    // prejeti bajti: odprtje zvezka (GET …/zvezek/:zid) in kosi (GET …/kosi?k=…)
    const prejeto = { n: 0, cakam: [] };
    p.on("response", (r) => {
      const u = new URL(r.url());
      if (r.request().method() === "GET" && /\/zvezek\/\d+(\/strani\/\d+\/kosi)?$/.test(u.pathname)) prejeto.cakam.push(r.body().then((b) => (prejeto.n += b.length), () => {}));
    });
    const mediana = (xs) => xs.sort((x, y) => x - y)[1];
    const izmeri = async (t, pogoj, arg) => {
      const casi = [], bajti = [];
      for (let i = 0; i < 3; i++) {
        await naJaz(p);
        await p.locator("#me-zvezek").click();
        await p.locator(`[data-zv-odpri="${t.z.id}"]`).waitFor();
        await p.waitForTimeout(200);
        prejeto.n = 0;
        prejeto.cakam = [];
        const t0 = Date.now();
        await vZvezek(p, t.z.id);
        await p.waitForFunction(pogoj, arg, { timeout: 20000, polling: "raf" });
        casi.push(Date.now() - t0);
        await Promise.all(prejeto.cakam);
        bajti.push(prejeto.n);
        await p.locator(".zv-nazaj").click();
      }
      return { ms: mediana(casi), bajti: mediana(bajti) };
    };
    try {
      const prej = await izmeri(ena, (n) => document.querySelector(".zv-urejevalnik")?.dataset.poteze === String(n), SIR * VIS * NA_KOS);
      const potem = await izmeri(kosi, (n) => {
        const d = document.querySelector(".zv-urejevalnik")?.dataset;
        return d?.kosiNalaganje === "0" && Number(d.kosiNalozeni) > 0 && Number(d.poteze) === Number(d.kosiNalozeni) * n;
      }, NA_KOS);
      tt.diagnostic(`odprtje table s ${SIR * VIS} kosi (${ena.bajtov} B črnila): en zapis ${prej.ms} ms, ${prej.bajti} B; kosi ${potem.ms} ms, ${potem.bajti} B`);
      console.log(`[meritev kosi PR 5] en zapis ${prej.ms} ms / ${prej.bajti} B; kosi ${potem.ms} ms / ${potem.bajti} B`);
      assert.ok(potem.bajti < prej.bajti / 2, JSON.stringify({ prej, potem }));
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});
