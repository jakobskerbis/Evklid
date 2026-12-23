// Zvezek v pravem brskalniku (Chromium), neskončna tabla (pomočnik test/zvezek-pomoc-brskalnik.js): stikalo in izbira
// velikosti, izris in kamera, rast ob robu, kolesce in tipke, raven podrobnosti, predmeti, sličica, tisk in slika.
import test from "node:test";
import assert from "node:assert/strict";
import SL from "../public/zvezek/sl.js";
import { izZapisa, vZapis, obmocjeCrnila } from "../public/zvezek/poteza.js";
import { chromium, opts, A, withServer, odpri, naJaz, poteza, crta, poteze, streznik, pripomocek, potezNaStrezniku } from "./zvezek-pomoc-brskalnik.js";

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
      await potezNaStrezniku(p, a.sid, z2.id, 1);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

// Neskončna tabla: točke strani (lahko negativne) v točke sveta z izhodiščem tekoče strani (data-izhodisce).
async function potezaNaTabli(p, tocke, o) {
  const [ix, iy] = await p.evaluate(() => document.querySelector(".zv-oder").dataset.izhodisce.split(",").map(Number));
  await poteza(p, tocke.map(([x, y]) => [x + ix, y + iy]), o);
}
// Najtemnejša rdeča komponenta okoli točke strani (x, y) na osnovi (črnilo je temno, papir in mreža svetla).
const crniloPri = (p, x, y) =>
  p.evaluate(([x, y]) => {
    const oder = document.querySelector(".zv-oder"), cv = oder.querySelector("canvas");
    const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
    const [ix, iy] = oder.dataset.izhodisce.split(",").map(Number);
    const dpr = cv.width / cv.clientWidth;
    const sx = Math.round((x + ix - kx) * ks * dpr), sy = Math.round((y + iy - ky) * ks * dpr);
    const d = cv.getContext("2d").getImageData(sx - 3, sy - 3, 7, 7).data;
    let naj = 255;
    for (let k = 0; k < d.length; k += 4) naj = Math.min(naj, d[k]);
    return naj;
  }, [x, y]);
const kameraTable = (p) => p.evaluate(() => document.querySelector(".zv-oder").dataset.kamera.split(",").map(Number));
const izhodisceTable = (p) => p.evaluate(() => document.querySelector(".zv-oder").dataset.izhodisce.split(",").map(Number));
// Premik pogleda s kolescem (brez Ctrl) za (dx, dy) točk strani.
async function premakniPogled(p, dx, dy) {
  const [, , ks] = await kameraTable(p);
  await p.evaluate(([dx, dy]) => document.querySelector(".zv-oder").dispatchEvent(new WheelEvent("wheel", { bubbles: true, cancelable: true, deltaX: dx, deltaY: dy, clientX: 400, clientY: 500 })), [dx * ks, dy * ks]);
  await p.waitForTimeout(60);
}

test("neskončna tabla, korak 3: obseg z negativnim izhodiščem, odpre se na sredini, pisanje pri negativnih koordinatah ostane po ponovnem nalaganju, dva prsta in Ctrl + kolesce", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Neskončna", format: "neskoncna", predloga: "karo" } })).body.zvezek;
    const s0 = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const ob = [-1600, -800, 3200, 2400];
    const r = await a.c(`${pot}/${z.id}/strani/${s0.id}`, { method: "PUT", body: { vsebina: { v: 1, ob, poteze: [], predmeti: [], pr: 1, pj: 1, pf: 3, pt: 1 }, razlicica: s0.razlicica } });
    assert.equal(r.status, 200, JSON.stringify(r.body));
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const vZvezek = async () => {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
    };
    try {
      await vZvezek();
      // izhodišče strani je zamaknjeno za obseg; odpre se na sredini obsega s povečavo strani A4 (kot tabla)
      assert.deepEqual(await izhodisceTable(p), [1600, 800]);
      const [kx, ky, ks] = await kameraTable(p);
      assert.ok(Math.abs(ks - Math.min(1, (820 - 48) / 800)) < 0.01, `povečava ${ks}`);
      const sredina = await p.evaluate(() => {
        const r = document.querySelector(".zv-oder").getBoundingClientRect();
        return [r.width / 2, r.height / 2];
      });
      assert.ok(Math.abs(kx + sredina[0] / ks - 1600 - 800) < 2 && Math.abs(ky + sredina[1] / ks - 800 - 800) < 2, `sredina obsega ${kx},${ky}`);
      // pisanje pri negativnih koordinatah (levo zgoraj od začetne table)
      await premakniPogled(p, -1800, -1300);
      await potezaNaTabli(p, crta([-1200, -500], [-900, -450], 24, 1), { id: 31 });
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik")?.dataset.poteze === "1");
      assert.ok((await crniloPri(p, -1050, -475)) < 140, "črnilo pri negativnih koordinatah");
      let q = null;
      for (let k = 0; k < 60 && !q?.length; k++) {
        q = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
        if (!q.length) await p.waitForTimeout(150);
      }
      const t = izZapisa(q[0]).pts;
      assert.ok(Math.abs(t[0][0] + 1200) < 3 && Math.abs(t[0][1] + 500) < 3, `poteza ${t[0]}`);
      // po ponovnem nalaganju: poteza in obseg ostaneta, črnilo je na istem mestu strani
      await p.reload();
      await vZvezek();
      // tabla je ob prvem zapisu postala tabla iz kosov (korak 9): kosi se naložijo po odprtju
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik")?.dataset.poteze === "1");
      assert.deepEqual(await izhodisceTable(p), [1600, 800]);
      await premakniPogled(p, -1800, -1300);
      assert.ok((await crniloPri(p, -1050, -475)) < 140, "črnilo po ponovnem nalaganju");
      assert.deepEqual((await streznik(p, a.sid, z.id)).strani[0].vsebina.ob, ob);
      // Ctrl + kolesce poveča okoli kazalca
      const [, , s1] = await kameraTable(p);
      await p.evaluate(() => document.querySelector(".zv-oder").dispatchEvent(new WheelEvent("wheel", { bubbles: true, cancelable: true, deltaY: -60, ctrlKey: true, clientX: 400, clientY: 500 })));
      await p.waitForTimeout(60);
      const [, , s2] = await kameraTable(p);
      assert.ok(s2 > s1 * 1.5, `Ctrl + kolesce ${s1} → ${s2}`);
      // dva prsta pomanjšata (in ne pišeta)
      await p.evaluate(async () => {
        const oder = document.querySelector(".zv-oder"), r = oder.getBoundingClientRect();
        const ev = (type, id, x) => oder.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, pointerId: id, pointerType: "touch", isPrimary: id === 41, buttons: type === "pointerup" ? 0 : 1, clientX: r.left + x, clientY: r.top + 500 }));
        ev("pointerdown", 41, 200);
        ev("pointerdown", 42, 600);
        for (let k = 1; k <= 10; k++) {
          ev("pointermove", 41, 200 + 15 * k);
          ev("pointermove", 42, 600 - 15 * k);
          await new Promise((ok) => setTimeout(ok, 16));
        }
        ev("pointerup", 41, 350);
        ev("pointerup", 42, 450);
      });
      await p.waitForTimeout(100);
      const [, , s3] = await kameraTable(p);
      assert.ok(s3 < s2 * 0.6, `dva prsta ${s2} → ${s3}`);
      assert.equal(await poteze(p), 1, "dva prsta ne pišeta");
      // pomanjšano do najmanjše povečave: cel obseg na zaslonu
      await p.evaluate(() => document.querySelector(".zv-oder").dispatchEvent(new WheelEvent("wheel", { bubbles: true, cancelable: true, deltaY: 4000, ctrlKey: true, clientX: 410, clientY: 500 })));
      await p.waitForFunction(() => {
        const o = document.querySelector(".zv-oder"), r = o.getBoundingClientRect();
        return Number(o.dataset.kamera.split(",")[2]) <= 0.95 * Math.min(r.width / 4800, r.height / 3200) + 0.002;
      }, null, { timeout: 3000 });
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("neskončna tabla, korak 4: poteza ob robu poveča obseg za širino A4, pogled ne skoči; razveljavi obseg ohrani; čez OB_MAX se ne sprejme", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Raste", format: "neskoncna", predloga: "karo" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const vZvezek = async (id) => {
      await p.locator(`[data-zv-odpri="${id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
    };
    // obseg na strežniku, ko je shranjeno n potez
    const obseg = async (zid, n) => {
      await potezNaStrezniku(p, a.sid, zid, n);
      return (await streznik(p, a.sid, zid)).strani[0].vsebina.ob;
    };
    const naZaslonu = async ([x, y]) => {
      const [[kx, ky, ks], [ix, iy]] = [await kameraTable(p), await izhodisceTable(p)];
      return [(x + ix - kx) * ks, (y + iy - ky) * ks];
    };
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await vZvezek(z.id);
      // desno spodaj: rob se odmakne, izhodišče in kamera ostaneta (pogled ne skoči)
      await premakniPogled(p, 1300, 1000);
      const k0 = await kameraTable(p);
      await potezaNaTabli(p, crta([2950, 2250], [3120, 2280], 24, 1), { id: 51 });
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik")?.dataset.poteze === "1");
      assert.deepEqual(await izhodisceTable(p), [0, 0]);
      const k1 = await kameraTable(p);
      assert.ok(k1.every((v, j) => Math.abs(v - k0[j]) < 0.02), `kamera ${k0} → ${k1}`);
      assert.ok((await crniloPri(p, 3035, 2265)) < 140, "črnilo ob desnem robu");
      assert.deepEqual(await obseg(z.id, 1), [0, 0, 4000, 3200]);
      // laso: premik izbora čez rob obsega (prej omejen na začetno tablo) in tabla zraste še za korak
      await p.locator('[data-orodje="laso"]').click();
      await potezaNaTabli(p, [[2920, 2220], [3150, 2220], [3150, 2310], [2920, 2310], [2920, 2222]], { id: 55 });
      await p.locator(".zv-izbor-okence").waitFor();
      await potezaNaTabli(p, crta([3030, 2265], [3730, 2265], 10), { id: 56 });
      await p.waitForFunction(async ([sid, zid]) => (await (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json()).strani[0].vsebina.ob[2] === 4800, [a.sid, z.id]);
      assert.deepEqual(await obseg(z.id, 1), [0, 0, 4800, 3200]);
      const xs = izZapisa((await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze[0]).pts.map((t) => t[0]);
      assert.ok(Math.min(...xs) > 3600 && Math.max(...xs) < 3840, JSON.stringify([Math.min(...xs), Math.max(...xs)]));
      await p.locator('[data-orodje="pero"]').click();
      // levo zgoraj: tabla zraste v negativne koordinate, izhodišče in kamera se premakneta za isto razliko, poteza
      // ostane na istem mestu zaslona
      await premakniPogled(p, -6000, -6000);
      const zaslon0 = await naZaslonu([130, 70]);
      await potezaNaTabli(p, crta([60, 60], [200, 80], 24, 1), { id: 52 });
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik")?.dataset.poteze === "2");
      assert.deepEqual(await izhodisceTable(p), [800, 800]);
      const zaslon1 = await naZaslonu([130, 70]);
      assert.ok(Math.abs(zaslon1[0] - zaslon0[0]) < 0.5 && Math.abs(zaslon1[1] - zaslon0[1]) < 0.5, `pogled ${zaslon0} → ${zaslon1}`);
      assert.ok((await crniloPri(p, 130, 70)) < 140, "črnilo ob levem zgornjem robu");
      assert.deepEqual(await obseg(z.id, 2), [-800, -800, 4800, 3200]);
      // razveljavi odstrani potezo, obseg ostane (tabla se ne krči)
      await p.locator("[data-razveljavi]").click();
      assert.equal(await poteze(p), 1);
      assert.deepEqual(await izhodisceTable(p), [800, 800]);
      assert.deepEqual(await obseg(z.id, 1), [-800, -800, 4800, 3200]);
      // po ponovnem nalaganju ostane zrasla tabla
      await p.reload();
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await vZvezek(z.id);
      assert.deepEqual(await izhodisceTable(p), [800, 800]);
      await p.evaluate(() => document.querySelector(".zv-oder").dispatchEvent(new WheelEvent("wheel", { bubbles: true, cancelable: true, deltaY: 4000, ctrlKey: true, clientX: 410, clientY: 500 })));
      await p.waitForTimeout(150);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/70-neskoncna-tabla.png` });
      // na največjem obsegu (±OB_MAX): poteza čez rob se ne sprejme (sporočilo), ob robu znotraj pa da, brez rasti
      const z2 = (await a.c(pot, { method: "POST", body: { naslov: "Velika", format: "neskoncna", predloga: "karo" } })).body.zvezek;
      const s2 = (await a.c(`${pot}/${z2.id}`)).body.strani[0];
      const najvec = [-16000, -16000, 16000, 16000];
      assert.equal((await a.c(`${pot}/${z2.id}/strani/${s2.id}`, { method: "PUT", body: { vsebina: { v: 1, ob: najvec, poteze: [], predmeti: [], pr: 1, pj: 1, pf: 3, pt: 1 }, razlicica: s2.razlicica } })).status, 200);
      await p.locator(".zv-nazaj").click();
      await vZvezek(z2.id);
      await premakniPogled(p, 40000, 0);
      // začne se na tabli (do 40 točk čez rob), konča daleč čez
      await potezaNaTabli(p, crta([16020, 0], [16260, 20]), { id: 53 });
      await p.locator("#toast", { hasText: SL["zv.infinite.edge"] }).waitFor();
      assert.equal(await poteze(p), 0, "poteza čez OB_MAX ni sprejeta");
      await potezaNaTabli(p, crta([15800, 0], [15960, 20]), { id: 54 });
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik")?.dataset.poteze === "1");
      assert.deepEqual(await obseg(z2.id, 1), najvec);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("neskončna tabla, pregled: obnova različice z drugim obsegom ne premakne pogleda; Prilepi brez mesta daleč od izvirnika na sredino pogleda", opts, async () => {
  await withServer(async ({ base, signup, store }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Različice", format: "neskoncna", predloga: "karo" } })).body.zvezek;
    const s0 = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const ob0 = [0, 0, 3200, 2400], ob1 = [-1600, -800, 3200, 2400];
    const zapis = (ob) => ({ v: 1, ob, poteze: [vZapis({ o: "pero", b: "modra", d: 0, pts: crta([200, 200], [400, 210]).map(([x, y]) => [x, y, 0.5]) }, ob)], predmeti: [], pr: 1, pj: 1, pf: 3, pt: 1 });
    assert.equal((await a.c(`${pot}/${z.id}/strani/${s0.id}`, { method: "PUT", body: { vsebina: zapis(ob0), razlicica: s0.razlicica } })).status, 200);
    // različica z začetnim obsegom (strežnik jo shrani šele po 15 minutah: vstavljena neposredno)
    const vrsta = store.db.prepare("SELECT * FROM zvezek_strani WHERE id = ?").get(s0.id);
    assert.equal((await a.c(`${pot}/${z.id}/strani/${s0.id}`, { method: "PUT", body: { vsebina: zapis(ob1), razlicica: vrsta.razlicica } })).status, 200);
    store.db.prepare("INSERT INTO zvezek_razlicice (stran_id, student_id, razlicica, vsebina, velikost, created_at) VALUES (?, ?, ?, ?, ?, datetime('now', '-50 minutes'))").run(vrsta.id, vrsta.student_id, vrsta.razlicica, vrsta.vsebina, vrsta.velikost);
    const rid = (await a.c(`${pot}/${z.id}/strani/${s0.id}/razlicice`)).body.razlicice.find((r) => r.razlicica === vrsta.razlicica).id;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const naZaslonu = async ([x, y]) => {
      const [[kx, ky, ks], [ix, iy]] = [await kameraTable(p), await izhodisceTable(p)];
      return [(x + ix - kx) * ks, (y + iy - ky) * ks];
    };
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      assert.deepEqual(await izhodisceTable(p), [1600, 800]);
      // sredina pogleda pri (300, 200) strani
      await premakniPogled(p, -500, -600);
      assert.ok((await crniloPri(p, 300, 205)) < 140, "črnilo pred obnovo");
      // možnosti strani skočijo na vrh obsega; pogled nato nazaj dol, da je v obeh obsegih (omeji ga ne premakne)
      await p.locator('.zv-slicica[data-i="0"]').dispatchEvent("contextmenu");
      await p.locator(".zv-moznosti-okence").waitFor();
      await premakniPogled(p, 0, 700);
      const zaslon0 = await naZaslonu([300, 205]);
      await p.locator('.zv-moznosti-okence [data-akcija="razlicice"]').click();
      await p.locator(`.zv-razlicice-okence input[name=v][value="${rid}"]`).check();
      await p.locator('.zv-razlicice-okence button[value="ok"]').click();
      await p.waitForFunction(() => document.querySelector(".zv-oder").dataset.izhodisce === "0,0", null, { timeout: 10000 });
      // izhodišče se je premaknilo za (−1600, −800), pogled ostane na istem mestu strani
      const zaslon1 = await naZaslonu([300, 205]);
      assert.ok(Math.abs(zaslon1[0] - zaslon0[0]) < 0.5 && Math.abs(zaslon1[1] - zaslon0[1]) < 0.5, `pogled ${zaslon0} → ${zaslon1}`);
      if (zaslon1[1] > 20 && zaslon1[1] < 1100) assert.ok((await crniloPri(p, 300, 205)) < 140, "črnilo po obnovi na istem mestu zaslona");
      assert.deepEqual((await streznik(p, a.sid, z.id)).strani[0].vsebina.ob, ob0);
      // Prilepi brez mesta (Ctrl+V): izvirnik je daleč zunaj pogleda, zato gre na sredino pogleda, tabla ne zraste
      await p.locator('[data-orodje="laso"]').click();
      await potezaNaTabli(p, [[160, 160], [440, 160], [440, 260], [160, 260], [160, 162]], { id: 61 });
      await p.locator(".zv-izbor-okence").waitFor();
      await p.keyboard.press("Control+c");
      await p.locator("#toast", { hasText: SL["zv.sel.copied"] }).waitFor();
      await premakniPogled(p, 2200, 1500);
      const sredina = await p.evaluate(() => {
        const o = document.querySelector(".zv-oder"), r = o.getBoundingClientRect();
        const [kx, ky, ks] = o.dataset.kamera.split(",").map(Number), [ix, iy] = o.dataset.izhodisce.split(",").map(Number);
        return [kx + r.width / 2 / ks - ix, ky + r.height / 2 / ks - iy];
      });
      await p.keyboard.press("Control+v");
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik")?.dataset.poteze === "2");
      const sv = (await streznik(p, a.sid, z.id)).strani[0].vsebina;
      // tabla se je ob prvem zapisu pretvorila v kose (korak 9): poteze so po kosih, izvirnik je pri (200, 200)
      const izvirnik = (pts) => Math.abs(pts[0][0] - 200) < 2 && Math.abs(pts[0][1] - 200) < 2;
      const t = sv.poteze.map((x) => izZapisa(x).pts).find((pts) => !izvirnik(pts)), xs = t.map((q) => q[0]), ys = t.map((q) => q[1]);
      const c = [(Math.min(...xs) + Math.max(...xs)) / 2, (Math.min(...ys) + Math.max(...ys)) / 2];
      assert.ok(Math.abs(c[0] - sredina[0]) < 8 && Math.abs(c[1] - sredina[1]) < 8, `prilepljeno ${c}, sredina ${sredina}`);
      assert.deepEqual(sv.ob, ob0);
      // izvirnik v pogledu: kot doslej 20 točk ob izvirniku
      await premakniPogled(p, -2200, -1500);
      await p.keyboard.press("Control+v");
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik")?.dataset.poteze === "3");
      const t2 = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.map((x) => izZapisa(x).pts).filter((pts) => pts !== t && !izvirnik(pts));
      assert.ok(t2.some((pts) => Math.abs(pts[0][0] - 220) < 2 && Math.abs(pts[0][1] - 220) < 2), `ob izvirniku ${t2.map((pts) => pts[0])}`);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("neskončna tabla, korak 5: kolesce, Shift + kolesce, desni gumb vleče, tipke (puščice, + in −, ne v okencu), »Pokaži celo tablo« v možnostih strani", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Tipke", format: "neskoncna", predloga: "karo" } })).body.zvezek;
    const s0 = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const ob = [-1600, -800, 4800, 3200];
    assert.equal((await a.c(`${pot}/${z.id}/strani/${s0.id}`, { method: "PUT", body: { vsebina: { v: 1, ob, poteze: [], predmeti: [], pr: 1, pj: 1, pf: 3, pt: 1 }, razlicica: s0.razlicica } })).status, 200);
    const z2 = (await a.c(pot, { method: "POST", body: { naslov: "A4" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 1180, height: 820 }, isMobile: true, hasTouch: true });
    const kolo = (o) => p.evaluate((o) => document.querySelector(".zv-oder").dispatchEvent(new WheelEvent("wheel", { bubbles: true, cancelable: true, clientX: 400, clientY: 400, ...o })), o);
    const blizu = (a, b, eps = 0.05) => Math.abs(a - b) < eps;
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // kolesce: navpično; Shift + kolesce brez deltaX: vodoravno; z deltaX kot doslej
      let [x0, y0, s] = await kameraTable(p);
      await kolo({ deltaY: 100 });
      await p.waitForTimeout(60);
      let [x1, y1] = await kameraTable(p);
      assert.ok(blizu(x1, x0) && blizu(y1 - y0, 100 / s), `kolesce ${[x0, y0]} → ${[x1, y1]}`);
      await kolo({ deltaY: 100, shiftKey: true });
      await p.waitForTimeout(60);
      let [x2, y2] = await kameraTable(p);
      assert.ok(blizu(x2 - x1, 100 / s) && blizu(y2, y1), `Shift + kolesce ${[x1, y1]} → ${[x2, y2]}`);
      await kolo({ deltaX: 50, deltaY: 0, shiftKey: true });
      await p.waitForTimeout(60);
      assert.ok(blizu((await kameraTable(p))[0] - x2, 50 / s), "Shift + kolesce z deltaX");
      // desni gumb miške vleče in ne piše
      [x0, y0] = await kameraTable(p);
      await p.evaluate(async () => {
        const oder = document.querySelector(".zv-oder"), r = oder.getBoundingClientRect();
        const ev = (type, x, y) => oder.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, pointerId: 71, pointerType: "mouse", isPrimary: true, button: type === "pointermove" ? -1 : 2, buttons: type === "pointerup" ? 0 : 2, clientX: r.left + x, clientY: r.top + y }));
        ev("pointerdown", 600, 400);
        for (let k = 1; k <= 10; k++) (ev("pointermove", 600 - 20 * k, 400 - 10 * k), await new Promise((ok) => setTimeout(ok, 16)));
        ev("pointerup", 400, 300);
      });
      await p.waitForTimeout(60);
      [x1, y1] = await kameraTable(p);
      assert.ok(blizu(x1 - x0, 200 / s, 1) && blizu(y1 - y0, 100 / s, 1), `desni gumb ${[x0, y0]} → ${[x1, y1]}`);
      assert.equal(await poteze(p), 0, "desni gumb ne piše");
      // tipke, ko fokus ni v polju: puščice (s Shift dlje), + in −
      await p.evaluate(() => document.activeElement?.blur());
      await p.keyboard.press("ArrowRight");
      await p.waitForTimeout(40);
      [x2, y2] = await kameraTable(p);
      assert.ok(blizu(x2 - x1, 80 / s) && blizu(y2, y1), `→ ${[x1, y1]} → ${[x2, y2]}`);
      await p.keyboard.press("Shift+ArrowDown");
      await p.waitForTimeout(40);
      assert.ok(blizu((await kameraTable(p))[1] - y2, 400 / s), "Shift + ↓");
      await p.keyboard.press("ArrowUp");
      await p.keyboard.press("ArrowLeft");
      await p.waitForTimeout(40);
      const sredina = async () => {
        const [kx, ky, ks] = await kameraTable(p);
        const r = await p.evaluate(() => document.querySelector(".zv-oder").getBoundingClientRect().toJSON());
        return [kx + r.width / 2 / ks, ky + r.height / 2 / ks, ks];
      };
      const c0 = await sredina();
      await p.keyboard.press("+");
      await p.waitForTimeout(40);
      const c1 = await sredina();
      assert.ok(blizu(c1[2], c0[2] * 1.25, 0.002) && blizu(c1[0], c0[0], 0.5) && blizu(c1[1], c0[1], 0.5), `+ ${c0} → ${c1}`);
      await p.keyboard.press("-");
      await p.waitForTimeout(40);
      assert.ok(blizu((await sredina())[2], c0[2], 0.002), "−");
      // fokus v plošči (trak sličic, plošča prepisa): tipke niso pogledove
      const kp = await kameraTable(p);
      await p.locator('.zv-slicica[data-i="0"]').focus();
      await p.keyboard.press("ArrowDown");
      await p.keyboard.press("+");
      await p.evaluate(() => {
        const s = document.createElement("section");
        s.className = "zv-prepis";
        s.tabIndex = -1;
        s.id = "preizkus-plosca";
        document.querySelector(".zv-urejevalnik").append(s);
        s.focus();
      });
      await p.keyboard.press("ArrowRight");
      await p.keyboard.press("-");
      await p.evaluate(() => document.getElementById("preizkus-plosca").remove());
      await p.waitForTimeout(40);
      assert.deepEqual(await kameraTable(p), kp, "fokus v plošči: pogled ostane");
      // možnosti strani (okence): tipke so okenca, pogled ostane
      await p.locator('.zv-slicica[data-i="0"]').dispatchEvent("contextmenu");
      await p.locator(".zv-moznosti-okence").waitFor();
      const k0 = await kameraTable(p);
      await p.keyboard.press("ArrowRight");
      await p.keyboard.press("+");
      await p.waitForTimeout(40);
      assert.deepEqual(await kameraTable(p), k0, "tipke v okencu ne premikajo pogleda");
      // »Pokaži celo tablo«: ves obseg na sredini zaslona
      await p.locator('.zv-moznosti-okence [data-akcija="celo"]').click();
      await p.waitForTimeout(60);
      const r = await p.evaluate(() => document.querySelector(".zv-oder").getBoundingClientRect().toJSON());
      const [kx, ky, ks] = await kameraTable(p), [ix, iy] = await izhodisceTable(p);
      assert.ok(blizu(ks, Math.min((0.95 * r.width) / 6400, (0.95 * r.height) / 4000), 0.001), `povečava ${ks}`);
      assert.ok(blizu(kx + r.width / 2 / ks - ix, 1600, 2) && blizu(ky + r.height / 2 / ks - iy, 1200, 2), `sredina ${[kx, ky]}`);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/71-cela-tabla.png` });
      // na navadni strani tega ukaza ni
      await p.locator(".zv-nazaj").click();
      await p.locator(`[data-zv-odpri="${z2.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await p.locator('.zv-slicica[data-i="0"]').dispatchEvent("contextmenu");
      await p.locator(".zv-moznosti-okence").waitFor();
      assert.equal(await p.locator('.zv-moznosti-okence [data-akcija="celo"]').count(), 0);
      await p.keyboard.press("Escape");
      await p.locator(".zv-moznosti-okence").waitFor({ state: "detached" });
      // navadna stran kot prej: tipke ne premikajo pogleda, Shift + kolesce premika navpično
      await p.evaluate(() => document.activeElement?.blur());
      const a0 = await kameraTable(p);
      for (const k of ["ArrowRight", "ArrowDown", "Shift+ArrowLeft", "+", "-"]) await p.keyboard.press(k);
      await p.waitForTimeout(40);
      assert.deepEqual(await kameraTable(p), a0, "stran A4: tipke ne spremenijo pogleda");
      await kolo({ deltaY: 100, shiftKey: true });
      await p.waitForTimeout(60);
      const a1 = await kameraTable(p);
      assert.ok(blizu(a1[0], a0[0]) && a1[1] > a0[1], `stran A4: Shift + kolesce navpično ${a0} → ${a1}`);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

// Temnost (vsota 255 − rdeča) osnove v pravokotniku točk strani [x0, y0, x1, y1] tekoče strani.
const temnostPri = (p, [x0, y0, x1, y1]) =>
  p.evaluate(([x0, y0, x1, y1]) => {
    const oder = document.querySelector(".zv-oder"), cv = oder.querySelector("canvas");
    const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number), [ix, iy] = oder.dataset.izhodisce.split(",").map(Number);
    const dpr = cv.width / cv.clientWidth, sx = (x) => Math.round((x + ix - kx) * ks * dpr), sy = (y) => Math.round((y + iy - ky) * ks * dpr);
    const d = cv.getContext("2d").getImageData(sx(x0), sy(y0), Math.max(1, sx(x1) - sx(x0)), Math.max(1, sy(y1) - sy(y0))).data;
    let n = 0;
    for (let k = 0; k < d.length; k += 4) n += 255 - d[k];
    return n;
  }, [x0, y0, x1, y1]);

test("neskončna tabla, korak 6: od daleč črnilo iz predizrisane slike (raven podrobnosti), nova poteza se doda, razveljavi jo odstrani; blizu kot prej", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Od daleč", format: "neskoncna", predloga: "karo" } })).body.zvezek;
    const s0 = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const ob = [-1600, -800, 4800, 3200];
    // 300 potez v vrsticah zgoraj (y < 1200), spodnja polovica prazna
    const vrste = Array.from({ length: 300 }, (_, k) => vZapis({ o: "pero", b: "crna", d: 1, w: 6, pts: crta([-1500 + (k % 30) * 200, -700 + Math.floor(k / 30) * 180], [-1400 + (k % 30) * 200, -640 + Math.floor(k / 30) * 180], 12).map(([x, y]) => [x, y, 0.5]) }, ob));
    assert.equal((await a.c(`${pot}/${z.id}/strani/${s0.id}`, { method: "PUT", body: { vsebina: { v: 1, ob, poteze: vrste, predmeti: [], pr: 1, pj: 1, pf: 3, pt: 1 }, razlicica: s0.razlicica } })).status, 200);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const lod = () => p.evaluate(() => document.querySelector(".zv-oder").dataset.lod === "1");
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      assert.equal(await lod(), false, "blizu: poteza za potezo");
      // povečava 0,2 (Ctrl + kolesce okoli sredine)
      await p.evaluate(() => {
        const o = document.querySelector(".zv-oder"), r = o.getBoundingClientRect(), s = Number(o.dataset.kamera.split(",")[2]);
        o.dispatchEvent(new WheelEvent("wheel", { bubbles: true, cancelable: true, ctrlKey: true, deltaY: -100 * Math.log(0.2 / s), clientX: r.left + r.width / 2, clientY: r.top + r.height / 2 }));
      });
      await p.waitForFunction(() => document.querySelector(".zv-oder").dataset.lod === "1", null, { timeout: 3000 });
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/72-tabla-od-dalec.png` });
      // obstoječe črnilo je vidno (iz slike)
      assert.ok((await temnostPri(p, [-1500, -720, -1100, -380])) > 2000, "črnilo iz slike");
      // nova poteza v prazen del: slika se dopolni (tudi po naslednjem izrisu ob premiku)
      const prazno = [800, 2200, 1600, 2600];
      const t0 = await temnostPri(p, prazno);
      await potezaNaTabli(p, crta([850, 2400], [1550, 2420], 30, 60), { id: 81 });
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik")?.dataset.poteze === "301");
      await premakniPogled(p, 5, 0);
      assert.equal(await lod(), true);
      assert.equal(await p.evaluate(() => document.querySelector(".zv-oder").dataset.lodSlik), "1");
      const t1 = await temnostPri(p, prazno);
      assert.ok(t1 > t0 + 800, `nova poteza v sliki ${t0} → ${t1}`);
      // razveljavi: slika se izriše na novo brez nje
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik")?.dataset.poteze === "300");
      const t2 = await temnostPri(p, prazno);
      assert.ok(Math.abs(t2 - t0) < 200, `razveljavljeno ${t0} → ${t2}`);
      // spet blizu: brez slike (poteza za potezo)
      await p.evaluate(() => {
        const o = document.querySelector(".zv-oder"), r = o.getBoundingClientRect();
        o.dispatchEvent(new WheelEvent("wheel", { bubbles: true, cancelable: true, ctrlKey: true, deltaY: 100 * Math.log(0.2 / 0.9658), clientX: r.left + r.width / 2, clientY: r.top + r.height / 2 }));
      });
      await p.waitForFunction(() => document.querySelector(".zv-oder").dataset.lod !== "1", null, { timeout: 3000 });
      const [, , ks] = await kameraTable(p);
      assert.ok(ks > 0.35, `povečava ${ks}`);
      // spet blizu: slika črnila je sproščena (pomnilnik)
      assert.equal(await p.evaluate(() => document.querySelector(".zv-oder").dataset.lodSlik), "0");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("neskončna tabla, korak 7: graf pri negativnem x (daleč stran ga ni), okno za povečavo levo od 0 in pod obsegom (tabla zraste), posnetek in predstavitev po okvirju črnila", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Predmeti", format: "neskoncna", predloga: "karo" } })).body.zvezek;
    const s0 = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const ob = [-1600, -800, 3200, 2400];
    const pts = crta([-1300, -500], [-1000, -480], 20).map(([x, y]) => [x, y, 0.5]);
    const predmeti = [
      { vrsta: "graf", id: "g1", x: -1500, y: -400, w: 360, h: 260, vnos: "x^2", c: 0 },
      { vrsta: "graf", id: "g2", x: 2700, y: -400, w: 360, h: 260, vnos: "x^3", c: 0 },
    ];
    assert.equal((await a.c(`${pot}/${z.id}/strani/${s0.id}`, { method: "PUT", body: { vsebina: { v: 1, ob, poteze: [vZapis({ o: "pero", b: "modra", d: 0, pts }, ob)], predmeti, pr: 1, pj: 1, pf: 3, pt: 1 }, razlicica: s0.razlicica } })).status, 200);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const naZaslonu = async ([x, y]) => {
      const [[kx, ky, ks], [ix, iy]] = [await kameraTable(p), await izhodisceTable(p)];
      const r = await p.evaluate(() => document.querySelector(".zv-oder").getBoundingClientRect().toJSON());
      return [r.left + (x + ix - kx) * ks, r.top + (y + iy - ky) * ks];
    };
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // pogled levo zgoraj (sredina pri −1300, −300): graf pri negativnem x je na svojem mestu, oddaljeni ni ustvarjen
      await premakniPogled(p, -2100, -1100);
      const graf = p.locator('.zv-predmet[data-vrsta="graf"]:not([hidden])');
      await graf.first().waitFor();
      assert.equal(await graf.count(), 1, "graf daleč desno ni viden");
      const bb = await graf.first().boundingBox(), [gx, gy] = await naZaslonu([-1500, -400]);
      assert.ok(Math.abs(bb.x - gx) < 3 && Math.abs(bb.y - gy) < 3, `graf ${bb.x},${bb.y} ≠ ${gx},${gy}`);
      // okno za povečavo: okvir levo od 0, pisanje v oknu gre na negativne koordinate
      await pripomocek(p, "povecava");
      const okno = p.locator(".zv-povecava");
      await okno.waitFor();
      const okvir = async () => (await okno.getAttribute("data-okvir")).split(",").map(Number);
      const [, ox0, oy0, ow] = await okvir();
      assert.ok(ox0 < -1000 && oy0 < 0, `okvir ${await okvir()}`);
      await p.locator(".zv-povecava-platno").evaluate(async (c) => {
        const r = c.getBoundingClientRect();
        const ev = (type, [x, y]) => c.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, pointerId: 3, pointerType: "pen", isPrimary: true, pressure: 0.5, button: type === "pointermove" ? -1 : 0, buttons: type === "pointerup" ? 0 : 1, clientX: r.left + x * r.width, clientY: r.top + y * r.height }));
        const t = [[0.1, 0.3], [0.2, 0.7], [0.3, 0.3], [0.4, 0.6]];
        ev("pointerdown", t[0]);
        for (const q of t.slice(1)) (ev("pointermove", q), await new Promise((ok) => setTimeout(ok, 4)));
        ev("pointerup", t[t.length - 1]);
      });
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik")?.dataset.poteze === "2");
      const q = izZapisa((await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze[1]).pts;
      assert.ok(q.every(([x, y]) => x >= ox0 && x <= ox0 + ow && y >= oy0 && y <= oy0 + 60), JSON.stringify(q[0]));
      // dotik ob spodnjem robu obsega postavi okvir tja; tabla zraste, »Nova vrstica« gre pod obseg, ne na novo stran
      // (poteza v oknu ob levem zgornjem robu je tablo razširila levo in gor, kot poteza na strani)
      const izh = await izhodisceTable(p);
      await premakniPogled(p, 0, 2500);
      await potezaNaTabli(p, [[-1300, 2330], [-1299.6, 2330.4]], { id: 91, pauza: 0 });
      await p.waitForFunction(() => Number(document.querySelector(".zv-povecava").dataset.okvir.split(",")[2]) > 2200);
      for (let k = 0; k < 4; k++) await p.locator("[data-pv-vrsta]").click();
      const [i1, , oy1] = await okvir();
      assert.ok(i1 === 0 && oy1 > 2400, `okvir pod obsegom ${await okvir()}`);
      assert.deepEqual(await izhodisceTable(p), izh, "tabla zraste le navzdol");
      assert.equal(await p.locator("#toast", { hasText: SL["zv.zoomWin.pageEnd"] }).count(), 0);
      await p.locator(".zv-povecava-platno").evaluate(async (c) => {
        const r = c.getBoundingClientRect();
        const ev = (type, [x, y]) => c.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, pointerId: 4, pointerType: "pen", isPrimary: true, pressure: 0.5, button: type === "pointermove" ? -1 : 0, buttons: type === "pointerup" ? 0 : 1, clientX: r.left + x * r.width, clientY: r.top + y * r.height }));
        ev("pointerdown", [0.1, 0.5]);
        for (let k = 1; k <= 8; k++) (ev("pointermove", [0.1 + k * 0.03, 0.5 + (k % 2) * 0.1]), await new Promise((ok) => setTimeout(ok, 4)));
        ev("pointerup", [0.34, 0.5]);
      });
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik")?.dataset.poteze === "3");
      for (let k = 0; k < 60; k++) {
        if ((await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.length === 3) break;
        await p.waitForTimeout(100);
      }
      const sv = (await streznik(p, a.sid, z.id)).strani[0].vsebina;
      assert.ok(sv.ob[3] >= oy1 + 60, `obseg ${sv.ob}`);
      assert.deepEqual(sv.ob.slice(0, 2), [ob[0] - (izh[0] - 1600), ob[1] - (izh[1] - 800)]);
      await p.locator("[data-pv-zapri]").click();
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/73-tabla-povecava.png` });
      // posnetek: platno okvirja črnila (poteze levo zgoraj in spodaj so vidne)
      await p.locator("[data-zv-posnetek]").click();
      await p.locator(".zv-okence-posnetek canvas").waitFor();
      await p.locator("[data-pn-konec]").click();
      const modrih = await p.evaluate(() => {
        const cv = document.querySelector(".zv-posnetek-platno"), d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        let n = 0;
        // platno je ozko kot okvir črnila (visok pas, približno 220 točk široko): tanka poteza je svetlejša, mreža karo
        // pa ni nikjer tako temna (rdeča nad 150)
        for (let i = 0; i < d.length; i += 4) if (d[i] < 140 && d[i + 2] > d[i] + 40) n++;
        return n;
      });
      assert.ok(modrih > 20, `črnilo v posnetku: ${modrih}`);
      await p.keyboard.press("Escape");
      await p.locator(".zv-okence-posnetek").waitFor({ state: "detached" });
      // predstavitev: kamera se prilega okvirju črnila (poteze in grafa), ne vsemu obsegu
      const st = { format: "neskoncna", ob: sv.ob, poteze: sv.poteze.map(izZapisa), predmeti };
      const [X0, Y0, X1, Y1] = obmocjeCrnila(st, { rob: 60, min: [1120, 800] });
      await p.locator("[data-zv-predstavi]").click();
      await p.locator(".zv-urejevalnik.zv-predstavitev").waitFor();
      await p.waitForTimeout(300);
      const r = await p.evaluate(() => document.querySelector(".zv-oder").getBoundingClientRect().toJSON());
      const [kx, ky, ks] = await kameraTable(p), [ix, iy] = await izhodisceTable(p);
      assert.ok(Math.abs(ks - Math.min(r.width / (X1 - X0), r.height / (Y1 - Y0)) * 0.97) < 0.002, `povečava ${ks}`);
      assert.ok(Math.abs(kx + r.width / 2 / ks - ix - (X0 + X1) / 2) < 3 && Math.abs(ky + r.height / 2 / ks - iy - (Y0 + Y1) / 2) < 3, `sredina ${kx},${ky}`);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/74-tabla-predstavitev.png` });
      await p.keyboard.press("Escape");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("neskončna tabla, korak 8: sličica po okvirju črnila, tisk v naravni velikosti na listih A4 ležeče (prazni izpuščeni) ali pomanjšan na en list", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Tisk", format: "neskoncna", predloga: "karo" } })).body.zvezek;
    const s0 = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const ob = [-1600, -800, 4800, 3200];
    const zapis = (pts) => vZapis({ o: "pero", b: "modra", d: 1, w: 6, pts: pts.map(([x, y]) => [x, y, 0.5]) }, ob);
    // zapis levo zgoraj (graf ob njem) in en daleč desno spodaj
    const poteze = [zapis(crta([-1400, -600], [-1000, -560], 20, 8)), zapis(crta([-1400, -500], [-1000, -470], 20, 8))];
    const predmeti = [{ vrsta: "graf", id: "g1", x: -1400, y: -400, w: 360, h: 260, vnos: "x^2", c: 0 }];
    const put = (vs, r) => a.c(`${pot}/${z.id}/strani/${s0.id}`, { method: "PUT", body: { vsebina: { v: 1, ob, poteze: vs, predmeti, pr: 1, pj: 1, pf: 3, pt: 1 }, razlicica: r } });
    assert.equal((await put(poteze, s0.razlicica)).status, 200);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const odpriZvezek = async () => {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
    };
    // temne točke črnila na sličici
    const crniloSlicice = () =>
      p.evaluate(() => {
        const cv = document.querySelector(".zv-slicica canvas"), d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        let n = 0;
        for (let k = 0; k < d.length; k += 4) if (d[k + 3] > 200 && d[k + 2] - d[k] > 40) n++;
        return n;
      });
    const natisni = async (nacin) => {
      await p.evaluate(() => {
        window.__listi = null;
        window.print = () => {
          const mm = (px) => Math.round((px * 25.4) / 96);
          window.__listi = [...document.querySelectorAll(".zv-tisk .zv-tisk-stran")].map((el) => ({ format: el.dataset.format, mere: [mm(el.offsetWidth), mm(el.offsetHeight)], viewBox: el.querySelector("svg").getAttribute("viewBox"), poteze: el.querySelectorAll('svg path[fill="#23408E"]').length, grafov: el.querySelectorAll('.zv-predmet[data-vrsta="graf"]').length }));
        };
      });
      await p.locator("[data-zv-tisk]").click();
      await p.locator(".zv-okence-izvoz").waitFor();
      assert.equal(await p.locator('.zv-okence-izvoz input[name="tabla"][value="listi"]').isChecked(), true, "privzeto v naravni velikosti");
      if (nacin) await p.locator(`.zv-okence-izvoz input[name="tabla"][value="${nacin}"]`).check();
      await p.locator('.zv-okence-izvoz button[value="ok"]').click();
      await p.waitForFunction(() => window.__listi, null, { timeout: 20000 });
      const l = await p.evaluate(() => window.__listi);
      await p.mouse.click(5, 5);
      await p.waitForFunction(() => !document.querySelector(".zv-tisk"));
      return l;
    };
    try {
      await odpriZvezek();
      // sličica: okvir črnila (zapis je na njej velik), ne ves obseg 6400 × 4000
      const blizu = await crniloSlicice();
      assert.ok(blizu > 30, `črnilo na sličici ${blizu}`);
      // tisk »v naravni velikosti«: en list (vse je levo zgoraj), graf na njem
      let l = await natisni(null);
      assert.equal(l.length, 1, JSON.stringify(l));
      assert.deepEqual([l[0].format, l[0].mere, l[0].poteze, l[0].grafov], ["a4l", [252, 180], 2, 1]);
      assert.match(l[0].viewBox, /^-1\d{3} -6\d{2} 1120 800$/);
      // zapis daleč desno spodaj: listi po vrsticah, prazni vmes izpuščeni; pomanjšano: en list
      await put([...poteze, zapis(crta([3200, 2800], [3500, 2830], 20, 8))], (await streznik(p, a.sid, z.id)).strani[0].razlicica);
      await p.reload();
      await odpriZvezek();
      const dalec = await crniloSlicice();
      assert.ok(dalec < blizu, `sličica čez ves okvir črnila: ${dalec} < ${blizu}`);
      l = await natisni(null);
      assert.equal(l.length, 2, JSON.stringify(l));
      assert.deepEqual(l.map((x) => [x.poteze, x.grafov]), [[2, 1], [1, 0]]);
      l = await natisni("en");
      assert.equal(l.length, 1);
      assert.deepEqual([l[0].format, l[0].poteze, l[0].grafov], ["a4l", 3, 1]);
      const [, , vw, vh] = l[0].viewBox.split(" ").map(Number);
      assert.ok(Math.abs(vw / vh - 1120 / 800) < 0.01 && vw > 4900, l[0].viewBox);
      // predmet čez rob dveh listov je na obeh; diagonala čez veliko tablo (več kot 40 listov): en pomanjšan list
      const r = await p.evaluate(async () => {
        const { natisni, pospraviTisk } = await import("/zvezek/tisk.js");
        const { OB_MAX: M } = await import("/zvezek/poteza.js");
        const crta = (x0, y0, x1, y1) => ({ o: "pero", b: "modra", d: 0, pts: [[x0, y0, 0.5], [x1, y1, 0.5]] });
        const ustvariPredmet = (pr) => Object.assign(document.createElement("div"), { className: "preizkus" });
        const listi = async (st) => {
          const r = await natisni([st], { ustvariPredmet, tiskaj: () => {} });
          const out = [...r.box.querySelectorAll(".zv-tisk-stran")].map((el) => [el.dataset.format, el.querySelectorAll(".preizkus").length, el.querySelector("svg").outerHTML.length]);
          pospraviTisk();
          return out;
        };
        const cez = await listi({ format: "neskoncna", ob: [-3200, -1600, 6400, 4800], predloga: "karo", poteze: [crta(-3000, -1400, -2900, -1390), crta(-1800, -1400, -1700, -1390)], predmeti: [{ vrsta: "graf", id: "g", x: -2000, y: -1300, w: 300, h: 200 }] });
        const velika = await listi({ format: "neskoncna", ob: [-M, -M, M, M], predloga: "tocke", poteze: [crta(-M + 100, -M + 100, M - 100, M - 100)], predmeti: [] });
        return { cez, velika };
      });
      assert.deepEqual(r.cez.map((x) => x.slice(0, 2)), [["a4l", 1], ["a4l", 1]], "graf čez rob na obeh listih");
      assert.equal(r.velika.length, 1, JSON.stringify(r.velika));
      assert.ok(r.velika[0][0] === "a4l" && r.velika[0][2] < 5000, `pomanjšan list brez pregostih pik: ${r.velika[0][2]}`);
      // okence izvoza pove, da se prevelika tabla natisne pomanjšana (le z neskončno tablo nad mejo)
      await p.locator("[data-zv-tisk]").click();
      await p.locator(".zv-okence-izvoz").waitFor();
      assert.equal(await p.locator(".zv-okence-izvoz").getByText("več kot 40 listov").count(), 0);
      await p.keyboard.press("Escape");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

// Odločitev 6 (j 18. 12. 2026): rokopis velike table gre v prepis v do 4 izrezih (vsak en klic AI), besedila se
// staknejo v en prepis strani; stran A4 pošlje eno sliko kot doslej.
test("neskončna tabla, odločitev 6: prepis rokopisa v 4 izrezih (slike), A4 ena slika (image); bralnik pokaže združen prepis", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Prepis", format: "neskoncna", predloga: "karo" } })).body.zvezek;
    const t = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const ob = [-1600, -800, 4800, 3200];
    const zapis = (x, y) => vZapis({ o: "pero", b: "modra", d: 1, w: 6, pts: crta([x, y], [x + 200, y + 20], 20, 8).map(([px, py]) => [px, py, 0.5]) }, ob);
    // črnilo v štirih kotih: 6000 × 3600 točk, merilo 0,5 doseže šele 2 × 2
    const poteze = [zapis(-1400, -600), zapis(4400, -600), zapis(-1400, 2900), zapis(4400, 2900)];
    assert.equal((await a.c(`${pot}/${z.id}/strani/${t.id}`, { method: "PUT", body: { vsebina: { v: 1, ob, poteze, predmeti: [], pr: 1, pj: 1, pf: 3, pt: 1 }, razlicica: t.razlicica } })).status, 200);
    const a4 = (await a.c(`${pot}/${z.id}/strani`, { method: "POST", body: { format: "a4" } })).body.stran;
    const pz = (x, y) => ({ o: "pero", b: "modra", d: 0, t: [x * 4, y * 4, 50, 8, 0, 0, 8, 4, 2, 60, 30, 3] });
    assert.equal((await a.c(`${pot}/${z.id}/strani/${a4.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [pz(30, 30), pz(60, 30), pz(90, 30)], predmeti: [], pr: 1, pj: 1, pf: 1, pt: 1 }, razlicica: a4.razlicica } })).status, 200);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    try {
      const zahteve = [];
      await p.route(`**/zvezek/${z.id}/prepisi`, (rt) => rt.fulfill({ json: { prepisi: [] } }));
      await p.route("**/zvezek/prepis", async (rt) => {
        const b = rt.request().postDataJSON();
        // velikost vsake slike (dekodirana na platnu) za preverbo merila
        const mere = await p.evaluate(
          (urls) => Promise.all(urls.map((u) => new Promise((ok) => Object.assign(new Image(), { onload: (e) => ok([e.target.naturalWidth, e.target.naturalHeight]), src: u })))),
          b.slike || [b.image],
        );
        zahteve.push({ sid: b.sid, image: typeof b.image, slike: b.slike?.length ?? 0, mere });
        const st = (await streznik(p, a.sid, z.id)).strani.find((s) => s.id === b.sid);
        rt.fulfill({ json: { besedilo: b.slike ? "levo zgoraj desno zgoraj levo spodaj desno spodaj" : "stran A4", razlicica: st.razlicica } });
      });
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      const beri = async (i, besedilo) => {
        await p.locator(`.zv-slicica[data-i="${i}"]`).click();
        await p.waitForTimeout(450);
        await p.locator(`.zv-slicica[data-i="${i}"]`).click();
        await p.locator('.zv-moznosti-okence [data-akcija="beri"]').click();
        const okno = p.locator(".zv-bralnik-okence");
        await okno.waitFor();
        await p.waitForFunction((b) => document.querySelector(".zv-bralnik-besedilo")?.textContent.includes(b), besedilo, { timeout: 10000 });
        await okno.locator('button[value="ok"]').click();
        await okno.waitFor({ state: "detached" });
      };
      await beri(0, "levo zgoraj desno zgoraj");
      assert.equal(zahteve.length, 1, JSON.stringify(zahteve));
      assert.deepEqual([zahteve[0].sid, zahteve[0].image, zahteve[0].slike], [t.id, "undefined", 4], "tabla: 4 izrezi v slike, brez image");
      // izrezi 3000 × 1800 točk (z robom 20): merilo 1600 / 3020 > 0,5, vsaka slika do 1600 točk
      for (const [w, h] of zahteve[0].mere) assert.ok(w === 1600 && h > 900 && h < 1000, JSON.stringify(zahteve[0].mere));
      await beri(1, "stran A4");
      assert.deepEqual([zahteve[1].sid, zahteve[1].image, zahteve[1].slike, zahteve[1].mere], [a4.id, "string", 0, [[800, 1120]]], "A4: ena slika kot doslej");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

// Zravnava (ideja 47) in besedilo v pisavi (ideja 50) po obsegu table: črte so čez ves obseg (tudi pri negativnem y,
// brez glave strani), besedilo se vstavi kamorkoli na tabli, predolgo je šele čez višino obsega (ne strani A4).
test("neskončna tabla: zravnava na črto pri negativnem y; besedilo v pisavi na črti pri negativnem y, daljše od strani A4", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Črte", format: "neskoncna", predloga: "crte" } })).body.zvezek;
    const s0 = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const ob = [-1600, -800, 3200, 2400];
    assert.equal((await a.c(`${pot}/${z.id}/strani/${s0.id}`, { method: "PUT", body: { vsebina: { v: 1, ob, poteze: [], predmeti: [], pr: 1, pj: 1, pf: 3, pt: 1 }, razlicica: s0.razlicica } })).status, 200);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const potezeStrani = async (pogoj) => {
      let zadnje = null;
      for (let k = 0; k < 80; k++) {
        zadnje = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.map((s) => izZapisa(s).pts);
        if (pogoj(zadnje)) return zadnje;
        await p.waitForTimeout(150);
      }
      assert.fail(JSON.stringify(zadnje?.length));
    };
    const dna = (q) => q.map((pts) => Math.max(...pts.map(([, y]) => y)));
    const razpon = (d) => Math.max(...d) - Math.min(...d);
    const naCrti = (y) => Math.abs((y + 2) / 30 - Math.round((y + 2) / 30)) < 0.05;
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // pogled levo zgoraj od začetne table (sredina pri -1000, -500)
      await premakniPogled(p, -1800, -1300);
      // osem »črk« (u) na poševni vrstici, 7° navzdol desno, osnovnica med črtama (nad tablo A4: y < 0)
      const kot = (7 * Math.PI) / 180;
      for (let i = 0; i < 8; i++) {
        const x = -1200 + i * 28 * Math.cos(kot), y = -588 + i * 28 * Math.sin(kot);
        await potezaNaTabli(p, Array.from({ length: 9 }, (_, k) => [x + 2.5 * k, y - 18 * Math.abs(Math.cos((Math.PI * k) / 8))]), { id: 60 + i });
      }
      assert.ok(razpon(dna(await potezeStrani((q) => q.length === 8))) > 20, "poševno");
      await p.locator('[data-orodje="laso"]').click();
      await potezaNaTabli(p, [[-1220, -640], [-940, -640], [-940, -540], [-1220, -540], [-1220, -638]], { id: 70 });
      await p.locator(".zv-izbor-okence").waitFor();
      await p.locator('[data-uredi="zravnaj"]').click();
      await p.locator("#toast", { hasText: SL["zv.sel.straightenDone"] }).waitFor();
      const po = dna(await potezeStrani((q) => q.length === 8 && razpon(dna(q)) < 2));
      const y = po.reduce((s, v) => s + v, 0) / po.length;
      assert.ok(naCrti(y) && y < -540 && y > -640, `osnovnica tik nad črto obsega: ${y}`);
      // besedilo v pisavi: na sredini pogleda (y < 0), prva osnovnica na črti; 40 vrstic (1200 točk) je več kot stran A4
      // brez glave (1010), a manj kot obseg table
      await p.keyboard.press("Escape");
      await p.locator('[data-orodje="pero"]').click();
      const vstavi = async (besedilo) => {
        if (!(await p.locator("[data-elementi]").isVisible()) && (await p.locator("[data-prip]").isVisible())) await p.locator("[data-prip]").click();
        await p.locator("[data-elementi]").click();
        const okno = p.locator(".zv-okence-elementi");
        await okno.waitFor({ state: "visible" });
        await okno.locator('textarea[name="besedilo"]').fill(besedilo);
        await okno.locator('button[type="submit"]').click();
        await okno.waitFor({ state: "detached" });
      };
      await vstavi("To je moj zapis.");
      await p.locator(".zv-izbor-okence").waitFor();
      const { besediloVPoteze } = await import("../public/zvezek/pisava.js");
      const q1 = await potezeStrani((q) => q.length > 20);
      const nove = q1.slice(8);
      const vrh = Math.min(...nove.flatMap((pts) => pts.map(([, y]) => y)));
      assert.ok(vrh < -300 && vrh > -800, `besedilo pri sredini pogleda: ${vrh}`);
      assert.ok(naCrti(vrh + besediloVPoteze("To je moj zapis.").osnovnica), `prva osnovnica na črti: ${vrh}`);
      await p.keyboard.press("Escape");
      const n1 = q1.length;
      await vstavi(Array.from({ length: 40 }, () => "a").join("\n"));
      const q2 = await potezeStrani((q) => q.length >= n1 + 40);
      const visina = Math.max(...q2.slice(n1).flatMap((pts) => pts.map(([, y]) => y))) - Math.min(...q2.slice(n1).flatMap((pts) => pts.map(([, y]) => y)));
      assert.ok(visina > 1100, `40 vrstic: ${visina}`);
      assert.equal(await p.locator("#toast", { hasText: SL["zv.elements.textTooLong"] }).count(), 0);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

// »Pokaži celo tablo« na ozkem zaslonu: tabla, širša od 10-kratnika zaslona (4000 točk na 360 točkah), se pokaže cela
// v pregledu pod najmanjšo povečavo 0,1; naslednja povečava se vrne v meje urejanja, pisanje deluje. Na 820 kot doslej.
test("neskončna tabla, pregled: »Pokaži celo tablo« na ozkem zaslonu pokaže oba roba (pod 0,1), nato urejanje v mejah; 820 kot doslej", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Ozka", format: "neskoncna", predloga: "karo" } })).body.zvezek;
    const s0 = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    // tabla po eni rasti desno (4000 × 2400), debeli oznaki ob levem in desnem robu
    const ob = [0, 0, 4000, 2400];
    const oznaka = (x) => vZapis({ o: "pero", b: "crna", d: 1, w: 40, pts: crta([x, 1000], [x, 1400], 12).map(([px, py]) => [px, py, 0.5]) }, ob);
    assert.equal((await a.c(`${pot}/${z.id}/strani/${s0.id}`, { method: "PUT", body: { vsebina: { v: 1, ob, poteze: [oznaka(100), oznaka(3900)], predmeti: [], pr: 1, pj: 1, pf: 3, pt: 1 }, razlicica: s0.razlicica } })).status, 200);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 360, height: 884 }, isMobile: true, hasTouch: true });
    const oder = () => p.evaluate(() => document.querySelector(".zv-oder").getBoundingClientRect().toJSON());
    // točka strani (x, y) na zaslonu (v točkah risalne ploskve)
    const naZaslonu = async (x, y) => {
      const [kx, ky, ks] = await kameraTable(p), [ix, iy] = await izhodisceTable(p);
      return [(x + ix - kx) * ks, (y + iy - ky) * ks];
    };
    const vidni = async (r) => {
      for (const x of [100, 3900]) {
        const [sx, sy] = await naZaslonu(x, 1200);
        assert.ok(sx > 0 && sx < r.width && sy > 0 && sy < r.height, `oznaka ${x} na zaslonu ${[sx, sy]} (${r.width} × ${r.height})`);
        assert.ok((await crniloPri(p, x, 1200)) < 160, `črnilo oznake ${x}`);
      }
    };
    const celo = async () => {
      await p.locator('.zv-slicica[data-i="0"]').dispatchEvent("contextmenu");
      await p.locator('.zv-moznosti-okence [data-akcija="celo"]').click();
      await p.locator(".zv-moznosti-okence").waitFor({ state: "detached" });
      await p.waitForTimeout(80);
    };
    const ctrlKolo = async (deltaY) => {
      await p.evaluate((d) => document.querySelector(".zv-oder").dispatchEvent(new WheelEvent("wheel", { bubbles: true, cancelable: true, deltaY: d, ctrlKey: true, clientX: 180, clientY: 300 })), deltaY);
      await p.waitForTimeout(60);
    };
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      let r = await oder();
      assert.ok(Math.abs(r.width - 360) < 1 && r.height >= 560 && r.height <= 640, `risalna ploskev ${r.width} × ${r.height}`);
      await celo();
      const [, , ks] = await kameraTable(p);
      assert.ok(Math.abs(ks - (0.95 * r.width) / 4000) < 0.001 && ks < 0.1, `pregled ${ks}`);
      await vidni(r);
      // naslednja povečava: v mejah urejanja (najmanj 0,1), pomanjšanje ne gre več pod 0,1
      await ctrlKolo(-5);
      assert.ok((await kameraTable(p))[2] >= 0.1 - 1e-9, `po povečavi ${(await kameraTable(p))[2]}`);
      await ctrlKolo(4000);
      assert.ok(Math.abs((await kameraTable(p))[2] - 0.1) < 1e-9, `najmanjša povečava ${(await kameraTable(p))[2]}`);
      // pisanje deluje
      await ctrlKolo(-200);
      const [kx, ky, k2] = await kameraTable(p), [ix, iy] = await izhodisceTable(p);
      const [cx, cy] = [kx + r.width / 2 / k2 - ix, ky + r.height / 2 / k2 - iy];
      await potezaNaTabli(p, crta([cx - 40 / k2, cy], [cx + 40 / k2, cy + 10 / k2], 16, 0), { id: 51 });
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik")?.dataset.poteze === "3");
      // nadzor: 820 točk, tabla gre na zaslon nad 0,1 kot doslej
      await p.setViewportSize({ width: 820, height: 1180 });
      await p.waitForTimeout(150);
      r = await oder();
      await celo();
      const [, , k3] = await kameraTable(p);
      assert.ok(Math.abs(k3 - Math.min((0.95 * r.width) / 4000, (0.95 * r.height) / 2400)) < 0.001 && k3 >= 0.1, `820: ${k3}`);
      await vidni(r);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

// Tisk (privzeto v naravni velikosti na listih A4): tabla le s trakom (na papirju neviden) je kot prazna tabla, en list;
// v zvezku s popisano sosednjo stranjo »Ves zvezek« dva lista. »En list« enako.
test("neskončna tabla, pregled: tisk table le s trakom kot prazna tabla (en list), tudi v zvezku s popisano sosednjo stranjo", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Trak", format: "neskoncna", predloga: "karo" } })).body.zvezek;
    const s0 = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const ob = [0, 0, 3200, 2400];
    const trak = vZapis({ o: "trak", b: "trak", d: 1, r: 1, pts: [[100, 100, 0.5], [200, 100, 0.5]] }, ob);
    assert.equal((await a.c(`${pot}/${z.id}/strani/${s0.id}`, { method: "PUT", body: { vsebina: { v: 1, ob, poteze: [trak], predmeti: [], pr: 1, pj: 1, pf: 3, pt: 1 }, razlicica: s0.razlicica } })).status, 200);
    const a4 = (await a.c(`${pot}/${z.id}/strani`, { method: "POST", body: { format: "a4" } })).body.stran;
    const pz = (x, y) => ({ o: "pero", b: "modra", d: 0, t: [x * 4, y * 4, 50, 8, 0, 0, 8, 4, 2, 60, 30, 3] });
    assert.equal((await a.c(`${pot}/${z.id}/strani/${a4.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [pz(30, 30), pz(60, 30)], predmeti: [], pr: 1, pj: 1, pf: 1, pt: 1 }, razlicica: a4.razlicica } })).status, 200);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const natisni = async (obseg, nacin) => {
      await p.evaluate(() => {
        window.__listi = null;
        window.print = () => (window.__listi = [...document.querySelectorAll(".zv-tisk .zv-tisk-stran")].map((el) => [el.dataset.format || "a4", el.querySelector("svg").getAttribute("viewBox"), el.querySelectorAll('svg path[fill="#23408E"]').length]));
      });
      await p.locator("[data-zv-tisk]").click();
      await p.locator(".zv-okence-izvoz").waitFor();
      await p.locator(`.zv-okence-izvoz input[name="obseg"][value="${obseg}"]`).check();
      await p.locator(`.zv-okence-izvoz input[name="tabla"][value="${nacin}"]`).check();
      await p.locator('.zv-okence-izvoz button[value="ok"]').click();
      await p.waitForFunction(() => window.__listi, null, { timeout: 20000 });
      const l = await p.evaluate(() => window.__listi);
      await p.mouse.click(5, 5);
      await p.waitForFunction(() => !document.querySelector(".zv-tisk"));
      return l;
    };
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), "3");
      // le ta tabla: en prazen list levo zgoraj (kot prazna tabla); pomanjšano: ves obseg
      assert.deepEqual(await natisni("stran", "listi"), [["a4l", "0 0 1120 800", 0]]);
      const [en] = await natisni("stran", "en");
      assert.equal(en[0], "a4l");
      assert.deepEqual(en[1].split(" ").map(Number).map(Math.round), [-80, 0, 3360, 2400], "pomanjšano: ves obseg kot prazna tabla");
      // ves zvezek: list table in popisana stran A4
      for (const nacin of ["listi", "en"]) {
        const l = await natisni("vse", nacin);
        assert.equal(l.length, 2, `${nacin}: ${JSON.stringify(l)}`);
        assert.equal(l[0][0], "a4l");
        assert.deepEqual([l[1][0], l[1][1]], ["a4", "0 0 800 1120"]);
        assert.ok(l[1][2] >= 2, `zapis na strani A4: ${l[1][2]}`);
      }
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});
