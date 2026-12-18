// Tabla iz kosov, vklop (korak 9 neskončne table, PR 7; public/zvezek/zvezek-kosi.js, načrt tabla-iz-kosov-nacrt.md §4):
// tabla v enem zapisu (stara pot, prek API) se ob prvem zapisu v urejevalniku pretvori (strežnik: kosi = 1, različica
// stare vsebine, vse staro črnilo in novo), nova neskončna tabla je takoj iz kosov (brez zapisa cele strani), spor dveh
// naprav se združi (SPOR_ZDRUZI) ali, ko je konstanta false, gre tvoja različica na novo stran; stara aplikacija (zapis
// cele strani, pf 3) na tabli iz kosov dobi zvezek_posodobi.
import test from "node:test";
import assert from "node:assert/strict";
import SL from "../public/zvezek/sl.js";
import { vZapis, izZapisa, KOS, PF_KOSI } from "../public/zvezek/poteza.js";
import { chromium, opts, A, withServer, odpri, naJaz, poteza, crta, poteze, zvezekSStreznika, vrstaNaNapravi } from "./zvezek-pomoc-brskalnik.js";

test.after(() => chromium?.close());

const OB = [0, 0, 3600, 2400];
const pero = (a, b, barva = "modra") => vZapis({ o: "pero", b: barva, d: 0, w: 3, pts: crta(a, b, 12).map(([x, y]) => [x, y, 0.5]) }, OB);
const prviTocki = (vs) => vs.map((z) => izZapisa(z).pts[0].map(Math.round).join(",")).sort();
const shranjeno = (p) => p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "saved", null, { timeout: 15000 });
// sredina pogleda v točkah strani in poteza v točkah strani (izhodišče table)
const sredina = (p) =>
  p.evaluate(() => {
    const o = document.querySelector(".zv-oder"), r = o.getBoundingClientRect();
    const [kx, ky, ks] = o.dataset.kamera.split(",").map(Number), [ix, iy] = o.dataset.izhodisce.split(",").map(Number);
    return [Math.round(kx + r.width / 2 / ks - ix), Math.round(ky + r.height / 2 / ks - iy)];
  });
async function potezaNaTabli(p, a, b, id) {
  const [ix, iy] = await p.evaluate(() => document.querySelector(".zv-oder").dataset.izhodisce.split(",").map(Number));
  await poteza(p, crta([a[0] + ix, a[1] + iy], [b[0] + ix, b[1] + iy]), { id });
}
async function vZvezek(p, zid) {
  await naJaz(p);
  await p.locator("#me-zvezek").click();
  await p.locator(`[data-zv-odpri="${zid}"]`).click();
  await p.locator(".zv-urejevalnik .zv-oder").waitFor();
}
async function cakajNa(pogoj, sporocilo = "pogoj ne velja") {
  for (let i = 0; i < 300; i++) {
    if (await pogoj()) return;
    await new Promise((ok) => setTimeout(ok, 50));
  }
  assert.fail(sporocilo);
}
// zapisi cele strani (PUT …/strani/:sid brez /kosi) iz brskalnika
const zapisiCele = (p) => {
  const out = [];
  p.on("request", (r) => r.method() === "PUT" && /\/strani\/\d+$/.test(new URL(r.url()).pathname) && out.push(r.url()));
  return out;
};

test("vklop (PR 7): tabla v enem zapisu se ob prvem zapisu pretvori, staro in novo črnilo ostane, prej različica", opts, async () => {
  await withServer(async ({ base, signup, store }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    // stara pot: zvezek brez kosi (starejša aplikacija), cela stran s črnilom v treh kosih
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Stara tabla", format: "neskoncna", predloga: "karo" } })).body.zvezek;
    const s0 = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    assert.equal(s0.kosi, undefined, "brez kosi: tabla v enem zapisu");
    const stare = [pero([100, 100], [300, 150]), pero([1300, 200], [1500, 260]), pero([2500, 1300], [2700, 1400])];
    const r = await a.c(`${pot}/${z.id}/strani/${s0.id}`, { method: "PUT", body: { vsebina: { v: 1, ob: OB, poteze: stare, predmeti: [], pr: 1, pj: 1, pf: 3, pt: 1 }, razlicica: s0.razlicica } });
    assert.equal(r.status, 200, JSON.stringify(r.body));
    const vrstica = () => store.db.prepare("SELECT kosi, razlicica FROM zvezek_strani WHERE id = ?").get(s0.id);
    const razlicic = () => store.db.prepare("SELECT COUNT(*) AS n FROM zvezek_razlicice WHERE stran_id = ?").get(s0.id).n;
    assert.equal(vrstica().kosi, 0);
    const prejRazlicic = razlicic();
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const cele = zapisiCele(p);
    try {
      await vZvezek(p, z.id);
      assert.equal(await poteze(p), 3);
      const c = await sredina(p);
      await potezaNaTabli(p, c, [c[0] + 120, c[1] + 40], 31);
      await cakajNa(() => vrstica().kosi === 1, "tabla ni pretvorjena");
      await shranjeno(p);
      assert.equal(razlicic(), prejRazlicic + 1, "pred pretvorbo različica stare vsebine");
      const sv = (await zvezekSStreznika(p, a.sid, z.id)).strani[0];
      assert.ok(Array.isArray(sv.kosi) && sv.kosi.length >= 3, JSON.stringify(sv.kosi));
      assert.equal(sv.vsebina.poteze.length, 4, "staro in novo črnilo");
      for (const t of prviTocki(stare)) assert.ok(prviTocki(sv.vsebina.poteze).includes(t), `stara poteza ${t}`);
      assert.deepEqual(cele, [], "brez zapisa cele strani");
      // kopija cele strani na napravi ni več potrebna (kopije kosov po potrebi)
      await cakajNa(async () => !(await vrstaNaNapravi(p)).includes(`${a.sid}:${z.id}:${s0.id}`), "kopija cele strani ostane");
      // naslednja poteza gre le v svoj kos, brez nove pretvorbe
      const n = razlicic();
      await potezaNaTabli(p, [c[0] + 10, c[1] + 200], [c[0] + 130, c[1] + 240], 32);
      await cakajNa(async () => (await zvezekSStreznika(p, a.sid, z.id)).strani[0].vsebina.poteze.length === 5);
      assert.equal(razlicic(), n, "brez nove različice (manj kot 15 minut)");
      // ponovno odprtje: tabla iz kosov z vsem črnilom
      await p.reload();
      await vZvezek(p, z.id);
      await cakajNa(async () => (await poteze(p)) === 5, "po ponovnem odprtju");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("vklop (PR 7): nova neskončna tabla je takoj iz kosov; stara aplikacija (cela stran, pf 3) dobi zvezek_posodobi", opts, async () => {
  await withServer(async ({ base, signup, store }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const cele = zapisiCele(p);
    try {
      await p.evaluate(() => localStorage.setItem("evklid.zvezek.neskoncna", "1"));
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      await p.locator(".zv-okence input[name=naslov]").fill("Nova tabla");
      await p.locator('.zv-okence label:has(input[value="neskoncna"])').click();
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      const z = (await a.c(pot)).body.zvezki.find((x) => x.naslov === "Nova tabla");
      const s0 = (await a.c(`${pot}/${z.id}`)).body.strani[0];
      assert.equal(s0.format, "neskoncna");
      assert.deepEqual(s0.kosi, [], "tabla iz kosov brez kosov");
      assert.equal(store.db.prepare("SELECT kosi FROM zvezek_strani WHERE id = ?").get(s0.id).kosi, 1);
      const c = await sredina(p);
      await potezaNaTabli(p, c, [c[0] + 150, c[1] + 30], 41);
      await shranjeno(p);
      await cakajNa(async () => (await zvezekSStreznika(p, a.sid, z.id)).strani[0].vsebina.poteze.length === 1);
      const sv = (await zvezekSStreznika(p, a.sid, z.id)).strani[0];
      assert.deepEqual(sv.kosi.map((k) => [k[0], k[1]]), [[Math.floor(c[0] / KOS), Math.floor(c[1] / KOS)]]);
      assert.deepEqual(cele, [], "brez zapisa cele strani");
      // nova stran v zvezku (gumb ob sličicah, velikost kot tekoča): tudi tabla iz kosov
      const nova = await a.c(`${pot}/${z.id}/strani`, { method: "POST", body: { za: s0.id, kosi: 1 } });
      assert.equal(nova.status, 201);
      assert.deepEqual(nova.body.stran.kosi, []);
      // brez kosi (starejša aplikacija): tabla v enem zapisu, ki jo novejša pretvori ob prvem zapisu
      assert.equal((await a.c(`${pot}/${z.id}/strani`, { method: "POST", body: { za: s0.id } })).body.stran.kosi, undefined);
      // stara aplikacija: zapis cele strani (pf 3) table iz kosov
      const stara = await a.c(`${pot}/${z.id}/strani/${s0.id}`, { method: "PUT", body: { vsebina: { v: 1, ob: OB, poteze: [], predmeti: [], pr: 1, pj: 1, pf: 3, pt: 1 }, razlicica: sv.razlicica } });
      assert.equal(stara.status, 400);
      assert.equal(stara.body.code, "zvezek_posodobi");
      assert.equal((await zvezekSStreznika(p, a.sid, z.id)).strani[0].vsebina.poteze.length, 1, "tabla ostane");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

// Spor dveh naprav na tabli iz kosov: druga naprava (API) piše v isti kos; združi = obe črnili v isti tabli, sicer
// (SPOR_ZDRUZI false, modul prepisan v brskalniku) tvoja različica na novi strani, strežnikova ostane.
for (const zdruzi of [true, false]) {
  test(`vklop (PR 7): spor dveh naprav ${zdruzi ? "se združi v isto tablo" : "s SPOR_ZDRUZI false gre na novo stran"}`, opts, async () => {
    await withServer(async ({ base, signup }) => {
      const a = await signup(A);
      const pot = `/api/students/${a.sid}/zvezek`;
      const z = (await a.c(pot, { method: "POST", body: { naslov: "Spor", format: "neskoncna", predloga: "karo", kosi: 1 } })).body.zvezek;
      const s0 = (await a.c(`${pot}/${z.id}`)).body.strani[0];
      const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
      if (!zdruzi)
        await p.route(/\/zvezek\/zvezek-kosi\.js(\?|$)/, async (rt) => {
          const r = await rt.fetch();
          const js = await r.text();
          assert.ok(js.includes("export const SPOR_ZDRUZI = true;"));
          await rt.fulfill({ response: r, body: js.replace("export const SPOR_ZDRUZI = true;", "export const SPOR_ZDRUZI = false;") });
        });
      try {
        await vZvezek(p, z.id);
        await shranjeno(p);
        const c = await sredina(p);
        const [kx, ky] = [Math.floor(c[0] / KOS), Math.floor(c[1] / KOS)];
        // druga naprava: poteza v kos sredine pogleda (ta naprava kosa še nima)
        const tuja = pero([c[0] + 30, c[1] + 300], [c[0] + 160, c[1] + 330], "rdeca");
        const r = await a.c(`${pot}/${z.id}/strani/${s0.id}/kosi`, { method: "PUT", body: { pf: PF_KOSI, kosi: [{ kx, ky, razlicica: 0, vsebina: { v: 1, poteze: [tuja], predmeti: [] } }] } });
        assert.equal(r.status, 200, JSON.stringify(r.body));
        assert.equal(Math.floor((c[0] + 30) / KOS), kx);
        await potezaNaTabli(p, c, [c[0] + 120, c[1] + 40], 51);
        await p.locator("#toast", { hasText: SL[zdruzi ? "zv.chunks.merged" : "zv.conflict"] }).waitFor({ timeout: 15000 });
        await shranjeno(p);
        const zv = await zvezekSStreznika(p, a.sid, z.id);
        if (zdruzi) {
          assert.equal(zv.strani.length, 1, "brez nove strani");
          assert.equal(zv.strani[0].vsebina.poteze.length, 2, "obe črnili na strežniku");
          assert.equal(await poteze(p), 2, "obe črnili na tej napravi");
        } else {
          assert.equal(zv.strani.length, 2, "tvoja različica na novi strani");
          assert.deepEqual(prviTocki(zv.strani[0].vsebina.poteze), prviTocki([tuja]), "strežnikova ostane");
          assert.equal(zv.strani[1].vsebina.poteze.length, 1);
          assert.ok(Array.isArray(zv.strani[1].kosi), "nova stran je tabla iz kosov");
          assert.notDeepEqual(prviTocki(zv.strani[1].vsebina.poteze), prviTocki([tuja]));
        }
        assert.deepEqual(napake.filter((m) => !/status of 409/.test(m)), []); // 409 je pričakovan (brskalnik ga izpiše)
      } finally {
        await ctx.close();
      }
    });
  });
}
