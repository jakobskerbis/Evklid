// Zvezek v pravem brskalniku (Chromium), strani in funkcije (pomočnik test/zvezek-pomoc-brskalnik.js): velikost
// strani, različice in možnosti strani, podobna naloga, okno za povečavo, lekcija ob zvezku, vrste peresa, oblike,
// bralnik, predstavitev, diagram in tabla.
import test from "node:test";
import assert from "node:assert/strict";
import SL from "../public/zvezek/sl.js";
import { izZapisa, polmer } from "../public/zvezek/poteza.js";
import { chromium, opts, A, withServer, odpri, naJaz, poteza, crta, poteze, streznik, pripomocek } from "./zvezek-pomoc-brskalnik.js";

test.after(() => chromium?.close());

test("velikost in lega strani (funkcija 30): ležeč zvezek, nova stran A5 na sredini, predloge le A4, pisanje do desnega roba", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 1024, height: 768 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      const formati = p.locator(".zv-okence input[name=format]");
      assert.equal(await formati.count(), 6, "5 velikosti in tabla (ideja 44)");
      assert.equal(await p.locator(".zv-okence input[name=format]:checked").getAttribute("value"), "a4", "privzeto A4 pokončno");
      // predloga strani (Cornell) je le na A4 pokončno: druge velikosti niso na voljo, opomba pove zakaj
      await p.locator('.zv-okence label:has(input[value="a4l"])').click();
      await p.locator('.zv-okence label:has(input[value="cornell"])').click();
      assert.equal(await p.locator(".zv-okence input[name=format]:checked").getAttribute("value"), "a4");
      assert.equal(await p.locator('.zv-okence input[value="a4l"]').isDisabled(), true);
      assert.equal(await p.locator(".zv-format-opomba").isVisible(), true);
      await p.locator('.zv-okence label:has(input[value="karo"])').click();
      assert.equal(await p.locator('.zv-okence input[value="a4l"]').isDisabled(), false);
      assert.equal(await p.locator(".zv-okence input[name=format]:checked").getAttribute("value"), "a4l", "spet izbrana velikost, ki jo je učenec izbral");
      assert.equal(await p.locator(".zv-format-opomba").isVisible(), false);
      await p.locator('.zv-okence label:has(input[value="a4l"])').click();
      await p.locator(".zv-okence input[name=naslov]").fill("Ležeči");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/61-velikost-strani.png` });
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      // ležeča stran zapolni širino zaslona (1120 točk); pisanje desno od nekdanjega roba A4 (800)
      const s0 = await p.evaluate(() => Number(document.querySelector(".zv-oder").dataset.kamera.split(",")[2]));
      assert.ok(Math.abs(s0 - (1024 - 48) / 1120) < 0.05, String(s0));
      await poteza(p, crta([900, 400], [1080, 400]), { id: 2 });
      const zid = await p.evaluate(async (sid) => (await (await fetch(`/api/students/${sid}/zvezek`)).json()).zvezki[0].id, a.sid);
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik")?.dataset.poteze === "1");
      let s = await streznik(p, a.sid, zid);
      assert.equal(s.strani[0].format, "a4l");
      await p.waitForFunction(async ([sid, zid]) => (await (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json()).strani[0].vsebina.poteze.length === 1, [a.sid, zid]);
      s = await streznik(p, a.sid, zid);
      const xs = izZapisa(s.strani[0].vsebina.poteze[0]).pts.map((t) => t[0]);
      assert.ok(Math.max(...xs) > 1050, JSON.stringify(xs));
      // nova stran A5: okence ponudi velikost te strani
      await p.locator("[data-zv-nova-papir]").click();
      assert.equal(await p.locator(".zv-nova-stran input[name=format]:checked").getAttribute("value"), "a4l");
      await p.locator('.zv-nova-stran label:has(input[value="a5"])').click();
      await p.locator(".zv-nova-stran button[type=submit]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 2);
      // A5 (560 točk) je na sredini pod ležečo stranjo: levi rob pri 280, vrh pri 800 + razmik 28
      await poteza(p, crta([380, 928], [580, 928]), { id: 3 });
      await p.waitForFunction(async ([sid, zid]) => (await (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json()).strani[1]?.vsebina.poteze.length === 1, [a.sid, zid]);
      s = await streznik(p, a.sid, zid);
      assert.deepEqual(s.strani.map((x) => x.format), ["a4l", "a5"]);
      const t2 = izZapisa(s.strani[1].vsebina.poteze[0]).pts;
      assert.ok(Math.abs(t2[0][0] - 100) < 2 && Math.abs(t2[0][1] - 100) < 2, JSON.stringify(t2[0]));
      // radirka na A5 strani na sredini zadene potezo na njenem mestu; razveljavi jo vrne
      await p.locator('[data-orodje="radirka"]').click();
      await poteza(p, crta([480, 900], [480, 960], 8), { id: 4 });
      assert.equal(await poteze(p), 1);
      await p.locator("[data-razveljavi]").click();
      assert.equal(await poteze(p), 2);
      // laso na ležeči strani: premik desno se ustavi ob njenem desnem robu (1120), ne ob robu A4
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[880, 370], [1100, 370], [1100, 430], [880, 430], [880, 372]], { id: 5 });
      await p.locator(".zv-izbor-okence").waitFor();
      await poteza(p, crta([990, 400], [1300, 400], 10), { id: 6 });
      await p.waitForFunction(async ([sid, zid]) => {
        const st = (await (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json()).strani[0];
        return st.razlicica > 2;
      }, [a.sid, zid]);
      s = await streznik(p, a.sid, zid);
      const xs2 = izZapisa(s.strani[0].vsebina.poteze[0]).pts.map((t) => t[0]);
      assert.ok(Math.max(...xs2) > 1100 && Math.max(...xs2) <= 1121, JSON.stringify([Math.min(...xs2), Math.max(...xs2)]));
      // tisk: ležeča stran na ležečem listu A4 (252 × 180 mm), A5 na A5 (126 × 180 mm); brskalnik pozna liste z imenom
      const tisk = await p.evaluate(async () => {
        const { natisni, pospraviTisk } = await import("/zvezek/tisk.js");
        const r = await natisni([{ predloga: "karo", format: "a4l", poteze: [] }, { predloga: "karo", format: "a5", poteze: [] }, { predloga: "karo", poteze: [] }], { tiskaj: () => {} });
        const mm = (px) => Math.round((px * 25.4) / 96);
        const out = { listi: CSS.supports("page", "zvezek"), strani: [...r.box.querySelectorAll(".zv-tisk-stran")].map((el) => [el.dataset.format || "a4", mm(el.offsetWidth), mm(el.offsetHeight), getComputedStyle(el).page]) };
        pospraviTisk();
        return out;
      });
      assert.deepEqual(tisk, { listi: true, strani: [["a4l", 252, 180, "zvezek-a4l"], ["a5", 126, 180, "zvezek-a5"], ["a4", 180, 252, "zvezek"]] });
      // sličici: ležeča in A5 v okvirju sličice
      assert.deepEqual(await p.locator(".zv-slicica canvas").evaluateAll((c) => c.map((x) => x.dataset.format || "")), ["a4l", "a5"]);
      // ponovno odprt zvezek obdrži velikosti
      await p.reload();
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${zid}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      assert.deepEqual(await p.locator(".zv-slicica canvas").evaluateAll((c) => c.map((x) => x.dataset.format || "")), ["a4l", "a5"]);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/62-lezeca-in-a5.png` });
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("zgodovina različic strani (funkcija 35): možnosti strani → Prejšnje različice, predogled, vrni; trenutno stanje ostane med različicami", opts, async () => {
  await withServer(async ({ base, signup, store }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Različice" } })).body.zvezek;
    const s = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    // stran s 60 potezami, nato skoraj vse zbrisano: strežnik shrani različico pred večjim brisanjem
    const pz = (x, y) => ({ o: "pero", b: "modra", d: 0, t: [x * 4, y * 4, 50, 8, 0, 0, 8, 4, 2, 60, 30, 3] });
    const pisi = (poteze, razlicica) => a.c(`${pot}/${z.id}/strani/${s.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze, predmeti: [], pr: 1, pj: 1, pf: 1, pt: 1 }, razlicica } });
    assert.equal((await pisi(Array.from({ length: 60 }, (_, k) => pz(60 + (k % 10) * 60, 100 + Math.floor(k / 10) * 80)), 1)).status, 200);
    assert.equal((await pisi([pz(100, 100)], 2)).status, 200);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), "1");
      // prvi dotik skoči na vrh strani, drugi (po 400 ms) odpre možnosti strani
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.waitForTimeout(450);
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.locator(".zv-moznosti-okence").waitFor();
      await p.locator('.zv-moznosti-okence [data-akcija="razlicice"]').click();
      const okno = p.locator(".zv-razlicice-okence");
      await okno.waitFor();
      assert.equal(await okno.locator("input[name=v]").count(), 1);
      assert.match(await okno.locator("label").first().textContent(), /min.*\(\d{1,2}[:.]\d{2}\)/i);
      // predogled izbrane različice (60 potez na sličici)
      await p.waitForFunction(() => document.querySelector(".zv-razlicica-predogled")?.dataset.nalozeno === "1", null, { timeout: 10000 });
      const crnilo = await p.evaluate(() => {
        const cv = document.querySelector(".zv-razlicica-predogled");
        const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        let n = 0;
        // črnilo (temnejše od mreže papirja): vsota r + g + b pod 560
        for (let i = 0; i < d.length; i += 4) if (d[i + 3] > 200 && d[i] + d[i + 1] + d[i + 2] < 560) n++;
        return n;
      });
      assert.ok(crnilo > 200, `modro črnilo na predogledu: ${crnilo}`);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/66-razlicice.png` });
      await okno.locator('button[value="ok"]').click();
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik").dataset.poteze === "60", null, { timeout: 10000 });
      // fokus nazaj na sličico vrnjene strani, zvezek po vrnitvi spet odklenjen
      await p.waitForFunction(() => document.activeElement?.matches('.zv-slicica[data-i="0"]'), null, { timeout: 5000 });
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").inert), false);
      const sv = await streznik(p, a.sid, z.id);
      assert.equal(sv.strani[0].vsebina.poteze.length, 60);
      assert.equal(sv.strani[0].razlicica, 4);
      // stanje pred vrnitvijo (ena poteza) je zdaj med različicami
      const l = (await a.c(`${pot}/${z.id}/strani/${s.id}/razlicice`)).body.razlicice;
      assert.deepEqual(l.map((v) => v.razlicica), [3, 2]);
      // nadaljnje pisanje se shrani na vrnjeno stran (različica se ujema)
      await poteza(p, crta([120, 900], [300, 920], 20, 3), { tip: "pen" });
      const sv2 = await streznik(p, a.sid, z.id);
      assert.equal(sv2.strani[0].vsebina.poteze.length, 61);
      // 20 različic na telefonu: predogled je nad seznamom in ostane viden, ko se okence pomakne do najstarejše
      const vrsta = store.db.prepare("SELECT * FROM zvezek_razlicice ORDER BY id LIMIT 1").get();
      for (let k = 0; k < 18; k++) store.db.prepare(`INSERT INTO zvezek_razlicice (stran_id, student_id, razlicica, vsebina, velikost, created_at) VALUES (?, ?, ?, ?, ?, datetime('now', '-${(k + 1) * 50} minutes'))`).run(vrsta.stran_id, vrsta.student_id, 100 + k, vrsta.vsebina, vrsta.velikost);
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.locator(".zv-moznosti-okence").waitFor();
      await p.locator('.zv-moznosti-okence [data-akcija="razlicice"]').click();
      await okno.waitFor();
      assert.equal(await okno.locator("input[name=v]").count(), 20);
      const napisi = await okno.locator("label").allTextContents();
      assert.equal(new Set(napisi).size, 20, JSON.stringify(napisi));
      await okno.locator("input[name=v]").last().check();
      await okno.locator("label").last().scrollIntoViewIfNeeded();
      const lega = await p.evaluate(() => {
        const d = document.querySelector(".zv-razlicice-okence").getBoundingClientRect();
        const cv = document.querySelector(".zv-razlicica-predogled").getBoundingClientRect();
        return { vrh: cv.top - d.top, dno: d.bottom - cv.bottom, pomik: document.querySelector(".zv-razlicice-okence").scrollTop };
      });
      assert.ok(lega.pomik > 0 && lega.vrh >= 0 && lega.dno > 0, JSON.stringify(lega));
      await p.waitForFunction(() => document.querySelector(".zv-razlicica-predogled")?.dataset.nalozeno === "1", null, { timeout: 10000 });
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/67-razlicice-telefon.png` });
      await okno.locator("[data-zv-preklici]").click();
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("možnosti strani (funkcija 9): premakni, podvoji, kopiraj v drug zvezek; dotik tekoče sličice ali dolg pritisk", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Algebra" } })).body.zvezek;
    const z2 = (await a.c(pot, { method: "POST", body: { naslov: "Geometrija" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // tri strani; na prvi ena poteza
      await poteza(p, crta([120, 200], [400, 260], 20, 5), { tip: "touch", id: 3 });
      await p.locator("[data-zv-nova]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 2);
      await p.locator("[data-zv-nova]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 3);
      const prej = (await streznik(p, a.sid, z.id)).strani.map((s) => s.id);
      // dotik prve sličice skoči nanjo, drugi dotik odpre možnosti; »Premakni na konec«
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[data-i="0"]')?.getAttribute("aria-current") === "page");
      await p.waitForTimeout(450); // dvojni dotik (drugi v 400 ms po skoku) možnosti ne odpre
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.locator(".zv-moznosti-okence").waitFor();
      assert.equal(await p.locator('.zv-moznosti-okence [data-akcija="prej"]').isDisabled(), true, "prva stran ne gre prej");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/37-moznosti-strani.png` });
      await p.locator('.zv-moznosti-okence [data-akcija="konec"]').click();
      await p.locator("#toast", { hasText: SL["zv.pageMenu.moved"].replace("{i}", "3") }).waitFor();
      let s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani.map((x) => x.id), [prej[1], prej[2], prej[0]]);
      assert.equal(await p.locator('.zv-slicica[aria-current="page"]').getAttribute("data-i"), "2", "tekoča ostane premaknjena stran");
      assert.equal(await poteze(p), 1);
      // podvoji: nova stran za njo, z isto potezo
      await p.locator('.zv-slicica[data-i="2"]').click();
      await p.locator('.zv-moznosti-okence [data-akcija="podvoji"]').click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 4);
      s = await streznik(p, a.sid, z.id);
      assert.equal(s.strani[3].vsebina.poteze.length, 1);
      assert.equal(await p.evaluate(() => document.activeElement?.dataset.i), "3", "fokus na podvojeni sličici");
      // dolg pritisk s prstom na drugo sličico (iPad: brez contextmenu) odpre možnosti te strani
      await p.locator('.zv-slicica[data-i="0"]').evaluate(async (b) => {
        const r = b.getBoundingClientRect();
        const o = { bubbles: true, pointerId: 9, pointerType: "touch", isPrimary: true, clientX: r.x + 20, clientY: r.y + 20 };
        b.dispatchEvent(new PointerEvent("pointerdown", o));
        await new Promise((ok) => setTimeout(ok, 650));
        b.dispatchEvent(new PointerEvent("pointerup", o));
      });
      await p.locator(".zv-moznosti-okence h2", { hasText: SL["zv.pageMenu.title"].replace("{i}", "1") }).waitFor();
      await p.keyboard.press("Escape");
      // desni klik na zadnjo sličico: možnosti te strani; kopiraj v Geometrijo
      await p.locator('.zv-slicica[data-i="3"]').click({ button: "right" });
      await p.locator('.zv-moznosti-okence [data-akcija="kopiraj"]').click();
      await p.locator(".zv-okence input[name=v]").first().waitFor(); // seznam zvezkov s strežnika
      assert.equal(await p.locator('.zv-okence input[name=v]').count(), 1, "le drugi zvezki");
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator("#toast", { hasText: "Geometrija" }).waitFor();
      const g = (await a.c(`${pot}/${z2.id}`)).body.strani;
      assert.equal(g.length, 2);
      assert.equal(g[1].vsebina.poteze.length, 1);
      assert.equal(await p.locator(".zv-slicica").count(), 4, "kopija v drug zvezek tega ne spremeni");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("podobna naloga za vajo (funkcija 14): gumb na nalogi, nova stran z vajo, rešitev v okencu, še ena podobna", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      await p.locator(".zv-okence input[name=naslov]").fill("Vaja");
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      const zid = (await (await p.evaluate(async (sid) => (await fetch(`/api/students/${sid}/zvezek`)).json(), a.sid)).zvezki[0]).id;
      await p.locator("[data-zv-naloga]").click();
      await p.locator(".zv-okence select[name=pola]").selectOption("MATURA-MAT-OR-2025-spomladanski");
      await p.waitForFunction(() => [...(document.querySelector(".zv-okence select[name=naloga]")?.options || [])].some((o) => o.value === "1-A1"));
      await p.locator(".zv-okence select[name=naloga]").selectOption("1-A1");
      await p.locator(".zv-okence button[type=submit]").click();
      const n = p.locator(".zv-predmet[data-vrsta=naloga]");
      await n.locator("[data-n-podobna]").waitFor({ timeout: 15000 });
      assert.equal((await n.locator("[data-n-podobna]").innerText()).trim(), "Podobna naloga");
      await n.locator("[data-n-podobna]").click();
      const v = p.locator(".zv-predmet[data-vrsta=vaja]");
      await v.locator(".zv-n-naslov").waitFor({ timeout: 15000 });
      assert.equal((await v.locator(".zv-n-naslov").innerText()).trim(), "Podobna naloga za vajo");
      assert.match(await v.locator(".zv-n-vir").innerText(), /^Tema: .+ · nalogo je sestavil Evklid$/);
      assert.ok((await v.locator(".katex").count()) > 0, "formule so izrisane");
      // vaja na novi strani za nalogo, rešitev v predmetu, ne na strani
      let s = await streznik(p, a.sid, zid);
      assert.equal(s.strani.length, 3);
      const [pr] = s.strani[2].vsebina.predmeti;
      assert.equal(pr.vrsta, "vaja");
      assert.equal(pr.tema, "MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti");
      assert.ok(pr.resitev && pr.besedilo && pr.h % 20 === 0);
      const vis = await v.evaluate((el) => el.offsetHeight);
      assert.ok(pr.h >= vis && pr.h <= vis + 40, `višina ${pr.h} za ${vis}`);
      assert.equal(await v.locator(".zv-n-tockovanje").count(), 0);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/40-podobna.png` });
      // »Pokaži rešitev«: odgovor in postopek v okencu
      await v.locator("[data-v-resitev]").click();
      const ok = p.locator(".zv-okence-tockovnik");
      await ok.waitFor();
      assert.match(await ok.innerText(), pr.odgovor ? /Rešitev\s+Odgovor:[\s\S]+Postopek:/ : /Rešitev\s+Postopek:/);
      assert.ok((await ok.locator(".katex").count()) > 0);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/40-podobna-resitev.png` });
      await ok.locator("button[type=submit]").click();
      await ok.waitFor({ state: "detached" });
      // »Še ena podobna«: nova vaja iste teme na naslednji strani
      await v.locator("[data-v-se]").click();
      await p.locator(".zv-predmet[data-vrsta=vaja]").nth(1).waitFor({ timeout: 15000 });
      s = await streznik(p, a.sid, zid);
      assert.equal(s.strani.length, 4);
      assert.equal(s.strani[3].vsebina.predmeti[0].vrsta, "vaja");
      assert.equal(s.strani[3].vsebina.predmeti[0].tema, pr.tema);
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "3");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("okno za povečavo (funkcija 17): pišeš veliko spodaj, na stran gre drobno v okvir, okvir gre naprej, nova vrsta, razveljavi", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, deviceScaleFactor: 3 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      await p.locator(".zv-okence input[name=naslov]").fill("Povečava");
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      const zid = (await (await p.evaluate(async (sid) => (await fetch(`/api/students/${sid}/zvezek`)).json(), a.sid)).zvezki[0]).id;
      await p.locator("[data-orodje=radirka]").click();
      // na telefonu je gumb med pripomočki (vrstica orodij ostane v širini zaslona)
      const odpriOkno = async () => {
        await p.locator("[data-prip]").click();
        await p.locator("[data-povecava]").click();
      };
      await odpriOkno();
      const okno = p.locator(".zv-povecava");
      await okno.waitFor();
      assert.equal(await p.locator("[data-povecava]").getAttribute("aria-pressed"), "true");
      assert.equal(await p.locator("[data-orodje=pero]").getAttribute("aria-pressed"), "true", "okno piše s peresom");
      const okvir = async () => (await okno.getAttribute("data-okvir")).split(",").map(Number);
      const [i0, x0, y0, w0, h0] = await okvir();
      assert.deepEqual([i0, h0], [0, 60]);
      const cv = await p.locator(".zv-povecava-platno").boundingBox();
      assert.ok(Math.abs(w0 - cv.width / (cv.height / 60)) <= 2, `${w0} za ${cv.width}×${cv.height}`);
      // kamera: okvir je na zaslonu nad oknom
      const nadOknom = () =>
        p.evaluate(() => {
          const oder = document.querySelector(".zv-oder"), r = oder.getBoundingClientRect();
          const [, ky, ks] = oder.dataset.kamera.split(",").map(Number);
          const [, , y, , h] = document.querySelector(".zv-povecava").dataset.okvir.split(",").map(Number);
          return r.top + (y + h - ky) * ks < document.querySelector(".zv-povecava").getBoundingClientRect().top;
        });
      assert.ok(await nadOknom());
      // poteza s prstom v oknu (zaslonske točke okna)
      const pisi = (tocke) =>
        p.locator(".zv-povecava-platno").evaluate(async (c, tocke) => {
          const r = c.getBoundingClientRect();
          const ev = (type, [x, y]) => c.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, pointerId: 3, pointerType: "touch", isPrimary: true, pressure: 0.5, button: type === "pointermove" ? -1 : 0, buttons: type === "pointerup" ? 0 : 1, clientX: r.left + x * r.width, clientY: r.top + y * r.height }));
          ev("pointerdown", tocke[0]);
          for (const t of tocke.slice(1)) (ev("pointermove", t), await new Promise((ok) => setTimeout(ok, 4)));
          ev("pointerup", tocke[tocke.length - 1]);
        }, tocke);
      // stran na strežniku, ko ima n potez (shranjevanje po potezi je zakasnjeno)
      const ko = async (n) => {
        for (let k = 0; k < 100; k++) {
          const s = await streznik(p, a.sid, zid);
          if (s.strani[0].vsebina.poteze.length === n) return s;
          await p.waitForTimeout(100);
        }
        assert.fail(`stran nima ${n} potez`);
      };
      await pisi([[0.1, 0.3], [0.2, 0.7], [0.3, 0.3], [0.4, 0.6]]);
      let s = await ko(1);
      // drobno v okvirju: točke strani znotraj okvirja
      const t = s.strani[0].vsebina.poteze[0].t;
      const xs = [], ys = [];
      for (let k = 0, x = 0, y = 0; k + 2 < t.length; k += 3) (x += t[k], y += t[k + 1], xs.push(x / 4), ys.push(y / 4));
      assert.ok(Math.min(...xs) >= x0 && Math.max(...xs) <= x0 + w0, `${Math.min(...xs)}–${Math.max(...xs)} v ${x0}–${x0 + w0}`);
      assert.ok(Math.min(...ys) >= y0 && Math.max(...ys) <= y0 + h0);
      assert.deepEqual([s.strani[0].vsebina.poteze[0].o, s.strani[0].vsebina.poteze[0].b], ["pero", "modra"]);
      assert.equal(await okvir().then((o) => o[1]), x0, "pisanje levo: okvir ostane");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/41-povecava.png` });
      // konec poteze v desni četrtini: okvir gre naprej šele po premoru; nova poteza (drugi del znaka) ga zadrži
      await pisi([[0.5, 0.2], [0.9, 0.2]]);
      await pisi([[0.6, 0.5], [0.7, 0.8]]);
      await p.waitForTimeout(1000);
      assert.equal((await okvir())[1], x0, "poteza po ulomkovi črti: okvir ostane");
      await pisi([[0.8, 0.3], [0.9, 0.6]]);
      await p.waitForFunction((x0) => Number(document.querySelector(".zv-povecava").dataset.okvir.split(",")[1]) > x0, x0);
      const [, x1] = await okvir();
      assert.ok(Math.abs(x1 - (x0 + w0 / 2)) < 1, `${x1}`);
      // nova vrsta in nazaj
      await okno.locator("[data-pv-vrsta]").click();
      assert.deepEqual((await okvir()).slice(1, 3), [20, y0 + 60]);
      assert.ok(await nadOknom());
      await okno.locator("[data-pv-naprej]").click();
      assert.ok(Math.abs((await okvir())[1] - (20 + w0 / 2)) < 1);
      await okno.locator("[data-pv-nazaj]").click();
      assert.equal((await okvir())[1], 20);
      // razveljavi odstrani zadnjo potezo (en korak na potezo)
      await ko(4);
      await p.locator("[data-razveljavi]").click();
      await ko(3);
      // zapri: okna ni več, gumb ni pritisnjen
      await okno.locator("[data-pv-zapri]").click();
      await okno.waitFor({ state: "detached" });
      assert.equal(await p.locator("[data-povecava]").getAttribute("aria-pressed"), "false");
      assert.equal(await p.evaluate(() => document.activeElement?.hasAttribute("data-prip")), true, "fokus na gumbu pripomočkov");
      const sirina = await p.evaluate(() => [document.querySelector(".zv-orodja").scrollWidth, innerWidth]);
      assert.ok(sirina[0] <= sirina[1], `vrstica orodij ${sirina[0]} px v ${sirina[1]} px`);
      // drugo orodje zapre okno
      await odpriOkno();
      await okno.waitFor();
      await p.locator("[data-orodje=radirka]").click();
      await okno.waitFor({ state: "detached" });
      // dotik strani s pisalom postavi okvir tja (pika ne nastane)
      await odpriOkno();
      await okno.waitFor();
      await poteza(p, [[400, 300], [400, 300]]);
      await p.waitForFunction(() => document.querySelector(".zv-povecava").dataset.okvir.split(",")[2] === "280");
      assert.equal((await okvir())[1], Math.round((400 - w0 / 2) / 20) * 20);
      await p.waitForTimeout(300);
      await ko(3);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("lekcija ob zvezku (funkcija 18): iskanje, lekcija levo in zvezek desno, pisanje ostane, zadnja lekcija ostane, na telefonu zgoraj", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Geometrija" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 1180, height: 820 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // brez klicev AI: plošča bere le lekcijo in iskanje Učbenika
      const zahteve = [];
      p.on("request", (r) => zahteve.push(new URL(r.url()).pathname));
      // shranjena lekcija, ki je ni več: ponudi izbiro in je ne ponuja znova
      await p.evaluate(() => localStorage.setItem("evklid.zvezek.lekcija", "MAT-OS-8/ni-te-lekcije"));
      const gumb = p.locator("[data-zv-lekcija]");
      await gumb.click();
      const lk = p.locator(".zv-lekcija");
      await lk.waitFor();
      assert.equal(await gumb.getAttribute("aria-pressed"), "true");
      await lk.locator(".zv-lk-prazno").filter({ hasText: SL["zv.lesson.pick"] }).waitFor();
      assert.equal(await p.evaluate(() => localStorage.getItem("evklid.zvezek.lekcija")), null);
      // iskanje in izbira
      await lk.locator("input[type=search]").fill("pitagorov izrek");
      await lk.locator("input[type=search]").press("Enter");
      await lk.locator('[data-lk-id="MAT-OS-8/pitagorov-izrek"]').click();
      await lk.locator(".zv-lk-naslov").filter({ hasText: "Pitagorov izrek" }).waitFor();
      assert.ok(await lk.locator(".zv-lk-zadetki").isHidden());
      assert.ok((await lk.locator(".zv-lk-del").count()) >= 2, "razdelki lekcije");
      await p.waitForFunction(() => document.querySelector(".zv-lk-vsebina .katex"), null, { timeout: 15000 });
      assert.equal(await lk.locator(".zv-lk-vsebina details[open]").count(), 0, "odgovori »Premisli« so skriti");
      assert.ok((await lk.locator(".zv-lk-vsebina details").count()) >= 1, "lekcija ima skrite odgovore");
      assert.equal(await p.evaluate(() => localStorage.getItem("evklid.zvezek.lekcija")), "MAT-OS-8/pitagorov-izrek");
      // lekcija levo, zvezek desno, oba dovolj široka
      const [l, z1] = await Promise.all([lk.boundingBox(), p.locator(".zv-platno").boundingBox()]);
      assert.ok(l.x + l.width <= z1.x + 1 && l.width >= 260 && z1.width >= 500, `${l.width} | ${z1.width}`);
      // zvezek ob lekciji še piše (kamera se prilagodi novi širini)
      await poteza(p, crta([100, 100], [300, 160]));
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik").dataset.poteze === "1");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/42-lekcija.png` });
      // zapri: fokus nazaj na gumb
      await lk.locator("[data-lk-zapri]").click();
      await lk.waitFor({ state: "detached" });
      assert.equal(await gumb.getAttribute("aria-pressed"), "false");
      assert.equal(await p.evaluate(() => document.activeElement?.hasAttribute("data-zv-lekcija")), true);
      // ponovno odpri: zadnja lekcija na tej napravi; Esc zapre
      await gumb.click();
      await lk.locator(".zv-lk-naslov").filter({ hasText: "Pitagorov izrek" }).waitFor();
      await lk.locator("input[type=search]").press("Escape");
      await lk.waitFor({ state: "detached" });
      await gumb.click();
      await lk.locator(".zv-lk-naslov").filter({ hasText: "Pitagorov izrek" }).waitFor();
      // telefon: lekcija zgoraj, zvezek spodaj, glava v zaslonu
      await p.setViewportSize({ width: 390, height: 844 });
      await p.waitForFunction(() => {
        const a = document.querySelector(".zv-lekcija").getBoundingClientRect(), b = document.querySelector(".zv-platno").getBoundingClientRect();
        return a.bottom <= b.top + 1 && b.height >= 250 && a.width >= 380;
      }, null, { timeout: 3000 }).catch(async () => assert.fail(JSON.stringify(await p.evaluate(() => [".zv-lekcija", ".zv-platno", ".zv-platno-ovoj"].map((s) => document.querySelector(s).getBoundingClientRect())))));
      assert.ok(await gumb.isHidden(), "ozek telefon: gumb med pripomočki");
      await p.locator("[data-prip]").click();
      assert.equal(await p.locator(".zv-prip [data-lekcija]").getAttribute("aria-pressed"), "true");
      await p.locator(".zv-prip [data-lekcija]").click();
      await lk.waitFor({ state: "detached" });
      await p.locator("[data-prip]").click();
      await p.locator(".zv-prip [data-lekcija]").click();
      await lk.locator(".zv-lk-naslov").filter({ hasText: "Pitagorov izrek" }).waitFor();
      const glava = await p.evaluate(() => [...document.querySelectorAll(".zv-glava > button")].filter((e) => e.offsetParent).every((e) => e.getBoundingClientRect().right <= innerWidth));
      assert.ok(glava, "glava v zaslonu");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/42-lekcija-telefon.png` });
      const ai = zahteve.filter((z) => /\/(tutor|chat|ai|ask|prepis|skica|evklid)(\/|$)/i.test(z));
      assert.deepEqual(ai, [], "brez klicev AI");
      assert.ok(zahteve.includes("/api/lesson") && zahteve.includes("/api/textbook/search"));
      // edina pričakovana napaka: 404 za lekcijo, ki je ni več
      assert.deepEqual(napake.filter((n) => !/status of 404/.test(n)), []);
      assert.ok(napake.length <= 1);
    } finally {
      await ctx.close();
    }
  });
});

// Navodila naloge na karo ali črte (j 5. 12. 2026): vrstica je visoka kvadratek ali razmik črt, vsak blok naloge
// (glava, odstavek, ulomek, del, izbira) se začne na črti mreže strani.
test("navodila naloge so poravnana na karo (20) in na črte (30)", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 1 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      await p.locator(".zv-okence input[name=naslov]").fill("Poravnava");
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      const dodajNalogo = async (n) => {
        await p.locator("[data-zv-naloga]").click();
        await p.locator(".zv-okence select[name=pola]").selectOption("MATURA-MAT-OR-2025-spomladanski");
        await p.waitForFunction(() => [...(document.querySelector(".zv-okence select[name=naloga]")?.options || [])].some((o) => o.value === "1-A1"));
        await p.locator(".zv-okence select[name=naloga]").selectOption("1-A1");
        await p.locator(".zv-okence button[type=submit]").click();
        await p.waitForFunction((n) => [...document.querySelectorAll(".zv-predmet[data-vrsta=naloga].zv-n-poravnano")].length >= n, n, { timeout: 15000 });
      };
      // začetki vsebine blokov v točkah strani (naloga je na y = 20), brez dviga na črtah
      const vrhovi = () =>
        p.evaluate(() =>
          [...document.querySelectorAll(".zv-predmet[data-vrsta=naloga].zv-n-poravnano")].filter((el) => el.offsetHeight > 0 && el.getBoundingClientRect().height > 0).map((el) => {
            const s = el.getBoundingClientRect().height / el.offsetHeight;
            const cs = getComputedStyle(el);
            const korak = parseFloat(cs.getPropertyValue("--zv-vr"));
            const dvig = el.classList.contains("zv-n-crte") ? parseFloat(cs.getPropertyValue("--zv-dvig")) : 0;
            const y0 = el.getBoundingClientRect().top;
            const bloki = [...el.querySelectorAll(".zv-n-glava, .zv-n-uvod > *, .zv-n-del, .zv-n-besedilo > *, .katex-display")].filter((b) => !b.parentElement.closest(".katex"));
            return { korak, lh: parseFloat(getComputedStyle(el.querySelector(".zv-n-besedilo")).lineHeight), vrhovi: [
                ...bloki.map((b) => 20 + (b.getBoundingClientRect().top - y0) / s + parseFloat(getComputedStyle(b).paddingTop) - dvig),
                // prikazana formula se konča na črti (besedilo za njo v istem odstavku sede v vrstico)
                ...[...el.querySelectorAll(".katex-display")].map((b) => 20 + (b.getBoundingClientRect().bottom - y0) / s - dvig),
              ],
            };
          }),
        );
      const preveri = (vse, korak) => {
        assert.ok(vse.some((n) => n.korak === korak), JSON.stringify(vse));
        for (const n of vse) {
          assert.equal(n.lh, n.korak, "vrstica je visoka kot kvadratek ali razmik črt");
          assert.ok(n.vrhovi.length >= 3);
          for (const y of n.vrhovi) {
            const ostanek = ((y % n.korak) + n.korak) % n.korak;
            assert.ok(Math.min(ostanek, n.korak - ostanek) < 1.01, `blok na ${y.toFixed(2)} ni na črti (${n.korak})`);
          }
        }
      };
      await dodajNalogo(1); // karo
      preveri(await vrhovi(), 20);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/41-poravnava-karo.png` });
      // nova stran s črtami, nato naloga (gre na novo stran s papirjem tekoče strani)
      await p.locator("[data-zv-nova-papir]").click();
      await p.locator('.zv-nova-stran label:has(input[value="crte"])').click();
      await p.locator(".zv-nova-stran button[type=submit]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 3);
      if ((await p.locator('.zv-slicica[aria-current="page"]').getAttribute("data-i")) !== "2") await p.locator('.zv-slicica[data-i="2"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "2");
      await dodajNalogo(2);
      preveri((await vrhovi()).filter((n) => n.korak === 30), 30);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/42-poravnava-crte.png` });
      // glava je poravnana cela: naslov na vrhu glave, gumbi brez dodanega odmika (oblika gumba ostane)
      const glave = await p.evaluate(() =>
        [...document.querySelectorAll(".zv-predmet[data-vrsta=naloga].zv-n-poravnano .zv-n-glava")].filter((g) => g.offsetHeight > 0).map((g) => ({
          zamik: g.querySelector(".zv-n-naslov").getBoundingClientRect().top - g.getBoundingClientRect().top - parseFloat(getComputedStyle(g).paddingTop),
          odmiki: [...g.querySelectorAll("*")].filter((x) => x.style.paddingTop || x.style.paddingBottom).length,
        })),
      );
      assert.ok(glave.length >= 1);
      for (const g of glave) assert.ok(Math.abs(g.zamik) < 1 && g.odmiki === 0, JSON.stringify(g));
      // naloga, shranjena pred poravnavo (nižja višina h): ostane neporavnana in ne zraste čez pisanje pod njo
      const zid = (await p.evaluate(async (sid) => (await fetch(`/api/students/${sid}/zvezek`)).json(), a.sid)).zvezki.find((z) => z.naslov === "Poravnava").id;
      await streznik(p, a.sid, zid);
      await p.locator("[data-zv-nazaj]").click(); // zaprt zvezek (sicer bi ga odjemalec ob zaprtju shranil po svoje)
      await p.locator(".zv-seznam:not([aria-busy])").waitFor();
      await p.waitForTimeout(1500);
      const s = await p.evaluate(async ([sid, zid]) => (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json(), [a.sid, zid]);
      const st = s.strani.find((x) => x.predloga === "crte" && x.vsebina?.predmeti?.length);
      const stara = { ...st.vsebina, predmeti: st.vsebina.predmeti.map((x) => ({ ...x, h: 150 })), pr: 1, pj: 1 };
      assert.equal(await p.evaluate(async ([sid, zid, id, vsebina, razlicica]) => (await fetch(`/api/students/${sid}/zvezek/${zid}/strani/${id}`, { method: "PUT", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ vsebina, razlicica }) })).status, [a.sid, zid, st.id, stara, st.razlicica]), 200);
      await p.locator(`[data-zv-odpri="${zid}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await p.locator(`.zv-slicica[data-i="${s.strani.indexOf(st)}"]`).click();
      await p.waitForFunction(() => [...document.querySelectorAll(".zv-predmet[data-vrsta=naloga]")].filter((el) => el.offsetHeight === 150 && el.querySelector(".zv-n-glava")).length === 1, null, { timeout: 15000 });
      await p.waitForTimeout(500);
      const st150 = await p.evaluate(() => [...document.querySelectorAll(".zv-predmet[data-vrsta=naloga]")].filter((el) => el.offsetHeight === 150).map((el) => ({ por: el.classList.contains("zv-n-poravnano"), h: el.offsetHeight })));
      assert.deepEqual(st150, [{ por: false, h: 150 }]);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("vrste peresa (funkcija 20): kemični, nalivno, svinčnik v paleti; vrsta gre na stran in ostane na napravi", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Peresa" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // val s pritiskom od rahlega do močnega (pisalo), v vrsti y
      // stalen pritisk 0,5: vse vrste enako debele (razlika v temnosti je le zrno in prosojnost svinčnika)
      const val = (y, id, stalen = false) =>
        p.evaluate(
          async ({ y, id, stalen }) => {
            const oder = document.querySelector(".zv-oder"), r = oder.getBoundingClientRect();
            const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
            const ev = (type, x, yy, pr) => oder.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, pointerId: id, pointerType: "pen", isPrimary: true, pressure: pr, button: type === "pointermove" ? -1 : 0, buttons: type === "pointerup" ? 0 : 1, clientX: r.left + (x - kx) * ks, clientY: r.top + (yy - ky) * ks }));
            const n = 60;
            ev("pointerdown", 80, y, stalen ? 0.5 : 0.05);
            for (let i = 1; i <= n; i++) {
              const x = 80 + (i / n) * 420;
              ev("pointermove", x, y + 18 * Math.sin(i / 4), stalen ? 0.5 : 0.05 + 0.95 * Math.sin((Math.PI * i) / n));
              await new Promise((ok) => setTimeout(ok, 4));
            }
            ev("pointerup", 500, y, 0);
          },
          { y, id, stalen },
        );
      const strani = async (n) => {
        for (let k = 0; k < 100; k++) {
          const s = await streznik(p, a.sid, z.id);
          if (s.strani[0].vsebina.poteze.length === n) return s.strani[0].vsebina.poteze;
          await p.waitForTimeout(100);
        }
        assert.fail(`stran nima ${n} potez`);
      };
      const izberi = async (i) => {
        await p.locator("[data-paleta]").click();
        const g = p.locator(`.zv-paleta-okence [data-p-vrsta="${i}"]`);
        await g.click();
        assert.equal(await g.getAttribute("aria-pressed"), "true");
        return g;
      };
      // privzeto kemični
      await p.locator("[data-paleta]").click();
      assert.equal(await p.locator(".zv-paleta-okence [data-p-vrsta]").count(), 3);
      assert.equal(await p.locator('.zv-paleta-okence [data-p-vrsta="0"]').getAttribute("aria-pressed"), "true");
      await p.locator(".zv-paleta-okence button[type=submit]").click();
      await val(160, 31, true);
      await izberi(1);
      if (process.env.ZVEZEK_POSNETKI) await p.locator(".zv-paleta-okence").screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/43-peresa-paleta.png` });
      await p.locator(".zv-paleta-okence button[type=submit]").click();
      await val(300, 32);
      await izberi(2);
      await p.locator(".zv-paleta-okence button[type=submit]").click();
      await val(440, 33, true);
      const pz = await strani(3);
      assert.deepEqual(pz.map((s) => s.k), [undefined, 1, 2]);
      // nalivno: debelina sledi pritisku (od tanke do debele)
      const s1 = izZapisa(pz[1]);
      const rs = s1.pts.map((t) => polmer(s1, t[2]));
      assert.ok(Math.max(...rs) / Math.min(...rs) > 3, `${Math.max(...rs)} / ${Math.min(...rs)}`);
      // svinčnik je na platnu svetlejši od kemičnega (manj pokritih slikovnih točk ob isti barvi)
      const pokritost = await p.evaluate(() => {
        const cv = [...document.querySelectorAll(".zv-oder canvas")].find((c) => c.width > 400);
        const g = cv.getContext("2d");
        const oder = document.querySelector(".zv-oder"), r = oder.getBoundingClientRect(), cr = cv.getBoundingClientRect();
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const sk = cv.width / cr.width;
        const temno = (y) => {
          const x0 = Math.round((r.left - cr.left + (80 - kx) * ks) * sk), y0 = Math.round((r.top - cr.top + (y - 30 - ky) * ks) * sk);
          const d = g.getImageData(x0, y0, Math.round(420 * ks * sk), Math.round(60 * ks * sk)).data;
          let v = 0;
          for (let i = 0; i < d.length; i += 4) v += 255 - (d[i] + d[i + 1] + d[i + 2]) / 3;
          return v;
        };
        return [temno(160), temno(440)];
      });
      assert.ok(pokritost[1] < pokritost[0], `svinčnik ${pokritost[1]} < kemični ${pokritost[0]}`);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/43-peresa.png` });
      // izbira ostane na napravi
      assert.equal(JSON.parse(await p.evaluate(() => localStorage.getItem("evklid.zvezek.orodja"))).vrsta, 2);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("več oblik (funkcija 21): zadrži za ravno naredi elipso, mnogokotnik in puščico; laso zapolni lik", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Oblike" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      const strani = async (pogoj) => {
        let zadnje = null;
        for (let k = 0; k < 80; k++) {
          zadnje = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
          if (pogoj(zadnje)) return zadnje;
          await p.waitForTimeout(150);
        }
        assert.fail(JSON.stringify(zadnje?.map((q) => ({ r: q.r, f: q.f, n: q.t.length / 3 }))));
      };
      // elipsa (polosi 4 in 2,5 kvadratka), nagnjen štirikotnik, puščica
      const elipsa = Array.from({ length: 81 }, (_, i) => {
        const t = 0.3 + (i / 80) * (2 * Math.PI + 0.4), q = 1 + 0.03 * Math.sin(5 * t);
        return [201 + 81 * q * Math.cos(t), 199 + 49 * q * Math.sin(t)];
      });
      await poteza(p, elipsa, { zadrzi: 700, id: 41 });
      const kot = Math.PI / 6, sr = [580, 200];
      const ogl = [[-60, -60], [60, -60], [60, 60], [-60, 60], [-60, -60]].map(([x, y]) => [sr[0] + x * Math.cos(kot) - y * Math.sin(kot), sr[1] + x * Math.sin(kot) + y * Math.cos(kot)]);
      await poteza(p, ogl.slice(1).flatMap((q, i) => crta(ogl[i], q, 16, 1.2).slice(i ? 1 : 0)), { zadrzi: 700, id: 42 });
      const pot = [[81, 402], [379, 398], [347, 379], [380, 400], [348, 421]];
      await poteza(p, pot.slice(1).flatMap((q, i) => crta(pot[i], q, i ? 8 : 30, 0.8).slice(i ? 1 : 0)), { zadrzi: 700, id: 43 });
      let q = await strani((q) => q.length === 3 && q.every((s) => s.r === 1));
      const pts = q.map((s) => izZapisa(s).pts);
      assert.equal(pts[0].length, 73, "elipsa");
      const xs = pts[0].map((t) => t[0]);
      assert.ok(Math.abs(Math.min(...xs) - 120) < 1 && Math.abs(Math.max(...xs) - 280) < 1, `elipsa na kvadratke ${Math.min(...xs)}–${Math.max(...xs)}`);
      assert.equal(pts[1].length, 5, "štirikotnik (sklenjen)");
      assert.equal(pts[2].length, 5, "puščica");
      assert.deepEqual([pts[2][0].slice(0, 2), pts[2][1].slice(0, 2)], [[80, 400], [380, 400]]);
      // laso okoli elipse in puščice: zapolni le elipso (puščica ni sklenjena); drugič polnilo odstrani
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[60, 120], [420, 120], [420, 450], [60, 450], [60, 122]], { id: 44 });
      await p.locator(".zv-izbor-okence").waitFor();
      await p.locator('[data-uredi="zapolni"]').click();
      q = await strani((q) => q[0].f === 1);
      assert.equal(q[2].f, undefined, "puščica (izbrana) brez polnila");
      assert.equal(q[1].f, undefined, "štirikotnik ni v izboru");
      await p.locator('[data-uredi="zapolni"]').click();
      await strani((q) => q[0].f === undefined);
      await p.locator("[data-razveljavi]").click();
      await strani((q) => q[0].f === 1);
      // razveljavi počisti izbor: okence se skrije
      await p.locator(".zv-izbor-okence").waitFor({ state: "hidden" });
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/44-oblike.png` });
      // izbor brez sklenjenega lika: namig
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[70, 370], [395, 370], [395, 430], [70, 430], [70, 372]], { id: 45 });
      await p.locator(".zv-izbor-okence").waitFor();
      await p.locator('[data-uredi="zapolni"]').click();
      await p.locator("#toast", { hasText: SL["zv.sel.fillNone"] }).waitFor();
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("bralnik strani (pregled #1498): zastarel prepis rokopisa se ne pokaže in ne bere; nov prepis se prebere", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Branje" } })).body.zvezek;
    const s = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const pz = (x, y) => ({ o: "pero", b: "modra", d: 0, t: [x * 4, y * 4, 50, 8, 0, 0, 8, 4, 2, 60, 30, 3] });
    const predmeti = [{ vrsta: "namig", id: "n1", x: 100, y: 300, vnos: "Tipkano ostane.", c: 1, v: 20, w: 300 }];
    const r = await a.c(`${pot}/${z.id}/strani/${s.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [pz(30, 30), pz(60, 30), pz(90, 30)], predmeti, pr: 1, pj: 1, pf: 1, pt: 1 }, razlicica: 1 } });
    assert.equal(r.status, 200);
    const razlicica = r.body.razlicica;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
    try {
      // prepis prejšnje različice (x = 2); nov prepis čaka, dokler ga test ne spusti
      await p.route(`**/zvezek/${z.id}/prepisi`, (rt) => rt.fulfill({ json: { prepisi: [{ sid: s.id, razlicica: razlicica - 1, besedilo: "x = 2" }] } }));
      let spusti;
      const nov = new Promise((ok) => (spusti = ok));
      await p.route("**/zvezek/prepis", async (rt) => rt.fulfill({ json: await nov }));
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await p.evaluate(() => {
        window.__izreceno = [];
        const ss = {
          getVoices: () => [{ lang: "sl-SI", name: "Test", localService: true }],
          addEventListener() {},
          removeEventListener() {},
          cancel() {},
          speak(u) {
            window.__izreceno.push(u.text);
            setTimeout(() => (u.onstart?.(), u.onend?.()), 10);
          },
        };
        Object.defineProperty(window, "speechSynthesis", { value: ss, configurable: true });
        window.SpeechSynthesisUtterance = class {
          constructor(text) {
            this.text = text;
          }
        };
      });
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.waitForTimeout(450);
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.locator('.zv-moznosti-okence [data-akcija="beri"]').click();
      const okno = p.locator(".zv-bralnik-okence");
      await okno.waitFor();
      const besedilo = okno.locator(".zv-bralnik-besedilo");
      await p.waitForFunction(() => /Berem rokopis/.test(document.querySelector(".zv-bralnik-stanje")?.textContent || ""), null, { timeout: 5000 });
      await p.waitForTimeout(300); // seznam prepisov (star) je naložen
      assert.deepEqual(await besedilo.locator(".zv-bralnik-vir").allTextContents(), ["Namig"], "star prepis ni prikazan");
      assert.doesNotMatch(await besedilo.textContent(), /x = 2/);
      await okno.locator('[data-bralnik="glas"]').click();
      await p.waitForFunction(() => window.__izreceno.length === 1, null, { timeout: 5000 });
      assert.deepEqual(await p.evaluate(() => window.__izreceno), ["Tipkano ostane."]);
      await p.waitForFunction(() => document.querySelector('[data-bralnik="glas"]')?.textContent.trim() === "Preberi na glas", null, { timeout: 5000 });
      // prepis te različice prispe: bralnik ga pokaže in prebere
      spusti({ besedilo: "x = 3", razlicica });
      await p.waitForFunction(() => /x = 3/.test(document.querySelector(".zv-bralnik-besedilo")?.textContent || ""), null, { timeout: 5000 });
      assert.doesNotMatch(await okno.locator(".zv-bralnik-stanje").textContent(), /Berem rokopis/);
      await okno.locator('[data-bralnik="glas"]').click();
      await p.waitForFunction(() => window.__izreceno.length >= 3, null, { timeout: 5000 });
      const drugic = (await p.evaluate(() => window.__izreceno)).slice(1);
      assert.ok(drugic.includes("x je enako 3"), JSON.stringify(drugic));
      assert.ok(!drugic.some((x) => /enako 2/.test(x)), JSON.stringify(drugic));
      await okno.locator('button[value="ok"]').click();
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("bralnik strani (ideja 40): možnosti strani → Preberi stran: velika pisava (ostane na napravi), branje na glas z besedami za matematiko", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Branje" } })).body.zvezek;
    const s = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const predmeti = [
      { vrsta: "racun", id: "r1", x: 100, y: 200, vnos: "x^2 - 4 = 0", c: 1, v: 28 },
      { vrsta: "namig", id: "n1", x: 100, y: 300, vnos: "Pomisli na razliko kvadratov.", c: 1, v: 20, w: 300 },
    ];
    assert.equal((await a.c(`${pot}/${z.id}/strani/${s.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [], predmeti, pr: 1, pj: 1, pf: 1, pt: 1 }, razlicica: 1 } })).status, 200);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // govor brskalnika: zapomni si izgovorjeno (brez zvoka)
      await p.evaluate(() => {
        window.__izreceno = [];
        // kot Chrome: cancel() sproži onerror »interrupted« na izgovoru, ki teče
        let tece = null;
        const ss = {
          getVoices: () => [{ lang: "sl-SI", name: "Test", localService: true }],
          addEventListener() {},
          removeEventListener() {},
          cancel() {
            const u = tece;
            tece = null;
            u?.onerror?.({ error: "interrupted" });
          },
          speak(u) {
            window.__izreceno.push({ besedilo: u.text, jezik: u.lang });
            tece = u;
            setTimeout(() => tece === u && (u.onstart?.(), setTimeout(() => tece === u && ((tece = null), u.onend?.()), window.__trajanje || 30)), 10);
          },
        };
        Object.defineProperty(window, "speechSynthesis", { value: ss, configurable: true });
        window.SpeechSynthesisUtterance = class {
          constructor(text) {
            this.text = text;
          }
        };
      });
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.waitForTimeout(450);
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.locator(".zv-moznosti-okence").waitFor();
      await p.locator('.zv-moznosti-okence [data-akcija="beri"]').click();
      const okno = p.locator(".zv-bralnik-okence");
      await okno.waitFor();
      const besedilo = okno.locator(".zv-bralnik-besedilo");
      assert.deepEqual(await besedilo.locator(".zv-bralnik-vir").allTextContents(), ["Račun", "Namig"]);
      assert.match(await besedilo.locator("p").nth(1).textContent(), /Pomisli na razliko kvadratov\./);
      // račun kot formula (KaTeX), za bralnik zaslona zapis
      await besedilo.locator(".katex").first().waitFor({ timeout: 10000 });
      // KaTeX z MathML (bralnik zaslona prebere formulo)
      assert.equal(await besedilo.locator('[data-k="0"] .katex-mathml').count(), 1);
      assert.equal(await besedilo.evaluate((x) => x.style.fontSize), "26px");
      await okno.locator('[data-bralnik="vec"]').click();
      await okno.locator('[data-bralnik="vec"]').click();
      assert.equal(await besedilo.evaluate((x) => x.style.fontSize), "34px");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/71-bralnik.png` });
      await okno.locator('[data-bralnik="glas"]').click();
      await p.waitForFunction(() => window.__izreceno.length === 2, null, { timeout: 5000 });
      assert.deepEqual(await p.evaluate(() => window.__izreceno), [
        { besedilo: "x na kvadrat minus 4 je enako 0", jezik: "sl-SI" },
        { besedilo: "Pomisli na razliko kvadratov.", jezik: "sl-SI" },
      ]);
      // po koncu je gumb spet »Preberi na glas«
      await p.waitForFunction(() => document.querySelector('[data-bralnik="glas"]')?.textContent.trim() === "Preberi na glas", null, { timeout: 5000 });
      // dvojni dotik: drugi ustavi; branje ne teče naprej (tudi ne po zaprtju) in ne začne drugič
      await p.evaluate(() => (window.__trajanje = 2000));
      await okno.locator('[data-bralnik="glas"]').click();
      await okno.locator('[data-bralnik="glas"]').click();
      await p.waitForTimeout(300);
      assert.equal(await p.evaluate(() => window.__izreceno.length), 3, "po ustavitvi nič več");
      assert.equal(await okno.locator('[data-bralnik="glas"]').textContent(), "Preberi na glas");
      assert.equal(await besedilo.locator("p[aria-current]").count(), 0);
      // orodja ostanejo na zaslonu, pomika se le besedilo
      const orodja = await okno.locator(".zv-bralnik-orodja").boundingBox();
      assert.ok(orodja.y >= 0, "orodja vidna");
      await okno.locator('button[value="ok"]').click();
      // velikost pisave ostane na napravi
      assert.equal(await p.evaluate(() => localStorage.getItem("evklid.zvezek.bralnik")), "34");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("predstavitev (ideja 42): ena stran čez cel zaslon, naprej in nazaj s tipkami, laserski kazalec zbledi in se ne shrani", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Predstavitev" } })).body.zvezek;
    const s = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const pz = (x, y) => ({ o: "pero", b: "modra", d: 0, t: [x * 4, y * 4, 50, 8, 0, 0, 8, 4, 2, 60, 30, 3] });
    assert.equal((await a.c(`${pot}/${z.id}/strani/${s.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [pz(100, 100), pz(200, 300)], predmeti: [], pr: 1, pj: 1, pf: 1, pt: 1 }, razlicica: 1 } })).status, 200);
    await a.c(`${pot}/${z.id}/strani`, { method: "POST", body: {} });
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 1280, height: 720 } });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      const shranjeno = async () => (await a.c(`${pot}/${z.id}`)).body.strani.map((x) => x.razlicica);
      const prej = await shranjeno();
      // povečava in vodoravni pomik (navpično gre pogled na vrh strani, na kateri je predstavitev končala)
      const kamera = () => p.evaluate(() => document.querySelector(".zv-oder").dataset.kamera.split(",").filter((_, k) => k !== 1).join());
      const kameraPrej = await kamera();
      await p.locator("[data-zv-predstavi]").click();
      await p.locator(".zv-urejevalnik.zv-predstavitev").waitFor();
      assert.equal(await p.locator(".zv-glava").isVisible(), false);
      assert.equal(await p.locator(".zv-predstavitev-stran").textContent(), "1 / 2");
      // cela pokončna stran na ležečem zaslonu (višina strani ≤ višina zaslona)
      await p.waitForFunction(() => {
        const s = Number(document.querySelector(".zv-oder").dataset.kamera.split(",")[2]);
        return s * 1120 <= innerHeight + 1 && s * 1120 > innerHeight * 0.9;
      }, null, { timeout: 5000 });
      // laser: rdeča sled, ki zbledi
      const laser = p.locator(".zv-laser");
      const box = await laser.boundingBox();
      await p.mouse.move(box.x + 500, box.y + 300);
      await p.mouse.down();
      for (let k = 1; k <= 10; k++) await p.mouse.move(box.x + 500 + k * 20, box.y + 300 + k * 5);
      const rdecih = () =>
        p.evaluate(() => {
          const cv = document.querySelector(".zv-laser");
          const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
          let n = 0;
          for (let i = 0; i < d.length; i += 4) if (d[i + 3] > 60 && d[i] > 200 && d[i + 1] < 120) n++;
          return n;
        });
      await p.waitForFunction(() => {
        const cv = document.querySelector(".zv-laser");
        const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        let n = 0;
        for (let i = 0; i < d.length; i += 4) if (d[i + 3] > 60 && d[i] > 200 && d[i + 1] < 120) n++;
        return n > 100;
      }, null, { timeout: 3000 });
      assert.ok((await rdecih()) > 100, "rdeča sled");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/72-predstavitev.png` });
      await p.mouse.up();
      await p.waitForFunction(() => {
        const cv = document.querySelector(".zv-laser");
        const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        for (let i = 3; i < d.length; i += 4) if (d[i] > 0) return false;
        return true;
      }, null, { timeout: 3000 });
      // pregled #1515: sled ne ostane na naslednji strani; poteza, ki teče, na novi strani riše naprej
      const vidnih = () =>
        p.evaluate(() => {
          const cv = document.querySelector(".zv-laser");
          const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
          let n = 0;
          for (let i = 3; i < d.length; i += 4) if (d[i] > 0) n++;
          return n;
        });
      await p.mouse.move(box.x + 300, box.y + 300);
      await p.mouse.down();
      for (let k = 1; k <= 10; k++) await p.mouse.move(box.x + 300 + k * 20, box.y + 300);
      await p.waitForFunction(() => {
        const cv = document.querySelector(".zv-laser");
        const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        let n = 0;
        for (let i = 0; i < d.length; i += 4) if (d[i + 3] > 60 && d[i] > 200 && d[i + 1] < 120) n++;
        return n > 100;
      }, null, { timeout: 3000 });
      await p.keyboard.press("ArrowRight");
      assert.equal(await p.locator(".zv-predstavitev-stran").textContent(), "2 / 2");
      assert.equal(await vidnih(), 0, "nova stran je čista");
      for (let k = 1; k <= 10; k++) await p.mouse.move(box.x + 500, box.y + 300 + k * 20);
      await p.waitForFunction(() => {
        const cv = document.querySelector(".zv-laser");
        const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        for (let i = 3; i < d.length; i += 4) if (d[i] > 0) return true;
        return false;
      }, null, { timeout: 3000 });
      await p.mouse.up();
      await p.keyboard.press("ArrowLeft");
      assert.equal(await p.locator(".zv-predstavitev-stran").textContent(), "1 / 2");
      assert.equal(await vidnih(), 0, "nazaj: stran je čista");
      // naprej in nazaj; preslednica vedno naprej (tudi ko ima fokus gumb »nazaj«)
      await p.keyboard.press(" ");
      assert.equal(await p.locator(".zv-predstavitev-stran").textContent(), "2 / 2");
      await p.keyboard.press(" ");
      assert.equal(await p.locator(".zv-predstavitev-stran").textContent(), "2 / 2");
      assert.equal(await p.locator('[data-pr="naprej"]').isDisabled(), true);
      await p.keyboard.press("PageUp");
      assert.equal(await p.locator(".zv-predstavitev-stran").textContent(), "1 / 2");
      // Esc konča; na strani se ni nič spremenilo, povečava je kot prej
      await p.keyboard.press("Escape");
      await p.locator(".zv-urejevalnik.zv-predstavitev").waitFor({ state: "detached" });
      // pogled se vrne po izhodu iz celega zaslona (asinhrono)
      await p.waitForFunction((k) => document.querySelector(".zv-oder").dataset.kamera.split(",").filter((_, j) => j !== 1).join() === k, kameraPrej, { timeout: 3000 }).catch(() => {});
      assert.equal(await kamera(), kameraPrej);
      // glava in trak strani spet vidna (orodij na računalniku ni: zvezek je tam samo za gledanje)
      assert.equal(await p.locator(".zv-glava").isVisible(), true);
      assert.equal(await p.locator(".zv-trak").isVisible(), true);
      assert.equal(await p.locator(".zv-predstavitev-plast").count(), 0);
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), "2");
      // End in ✕: konča na zadnji strani; fokus nazaj na gumb predstavitve
      await p.locator("[data-zv-predstavi]").click();
      await p.locator(".zv-urejevalnik.zv-predstavitev").waitFor();
      await p.keyboard.press("End");
      assert.equal(await p.locator(".zv-predstavitev-stran").textContent(), "2 / 2");
      assert.equal(await p.evaluate(() => document.activeElement?.dataset.pr), "nazaj", "fokus z onemogočenega »naprej«");
      await p.locator('[data-pr="konec"]').click();
      await p.locator(".zv-urejevalnik.zv-predstavitev").waitFor({ state: "detached" });
      assert.equal(await p.evaluate(() => document.activeElement?.hasAttribute("data-zv-predstavi")), true);
      assert.equal(await p.locator('.zv-slicica[aria-current="page"]').getAttribute("data-i"), "1");
      await p.waitForTimeout(1500);
      assert.deepEqual(await shranjeno(), prej);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("predstavitev (ideja 42) na tablici: tipke za urejanje ne spremenijo strani, izbor se počisti", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Tablica" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 1 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await poteza(p, crta([100, 100], [300, 160], 24, 1), { id: 61 });
      const st = async (n) => {
        for (let k = 0; k < 60; k++) {
          if ((await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.length === n) return;
          await p.waitForTimeout(150);
        }
        assert.fail(`ni ${n} potez`);
      };
      await st(1);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[80, 80], [320, 80], [320, 180], [80, 180], [80, 82]], { id: 62 });
      await p.locator(".zv-izbor-okence").waitFor();
      await p.locator("[data-zv-predstavi]").click();
      await p.locator(".zv-urejevalnik.zv-predstavitev").waitFor();
      for (const k of ["Delete", "Backspace", "Control+z", "Meta+z", "Control+x"]) await p.keyboard.press(k);
      await p.keyboard.press("Escape");
      await p.locator(".zv-urejevalnik.zv-predstavitev").waitFor({ state: "detached" });
      assert.equal(await p.locator(".zv-izbor-okence").isVisible(), false);
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), "1");
      await p.waitForTimeout(1200);
      await st(1);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("plasti (ideja 49): pomožne črte s svinčnikom se skrijejo in pokažejo; skritih radirka ne zbriše", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Konstrukcija", predloga: "prazno" } })).body.zvezek;
    const s = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    // pero: vodoravna črta y = 200; svinčnik (k: 2): navpična črta x = 300 (od y 300 do 500)
    const crtaZ = (o, x0, y0, x1, y1) => ({ o: "pero", b: "modra", d: 1, ...o, t: [x0 * 4, y0 * 4, 60, (x1 - x0) * 4, (y1 - y0) * 4, 0] });
    const poteze = [crtaZ({}, 100, 200, 500, 200), crtaZ({ k: 2, b: "crna" }, 300, 300, 300, 500)];
    assert.equal((await a.c(`${pot}/${z.id}/strani/${s.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze, predmeti: [], pr: 1, pj: 1, pf: 1, pt: 1 }, razlicica: 1 } })).status, 200);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      const barva = (x, y) =>
        p.evaluate(
          ([x, y]) => {
            const oder = document.querySelector(".zv-oder");
            const cv = oder.querySelector("canvas");
            const r = cv.getBoundingClientRect(), or = oder.getBoundingClientRect();
            const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
            const k = cv.width / r.width;
            let naj = 255;
            for (let d = -2; d <= 2; d++) {
              const px = Math.round((or.left - r.left + (x - kx) * ks) * k) + d, py = Math.round((or.top - r.top + (y - ky) * ks) * k);
              naj = Math.min(naj, cv.getContext("2d").getImageData(px, py, 1, 1).data[0]);
            }
            return naj;
          },
          [x, y],
        );
      assert.ok((await barva(300, 400)) < 200, "svinčnik viden");
      // okence pripomočkov (sedem gumbov) ostane na telefonu v zaslonu
      await p.locator("[data-prip]").click();
      const prip = await p.locator(".zv-prip").evaluate((el) => [el.getBoundingClientRect().left, Math.max(...[...el.querySelectorAll("button")].map((b) => b.getBoundingClientRect().right))]);
      assert.ok(prip[0] >= 0 && prip[1] <= 390, `okence pripomočkov v zaslonu: ${prip}`);
      await p.locator("[data-prip]").click();
      await pripomocek(p, "plast-svincnik");
      await p.locator("#toast", { hasText: SL["zv.pencilHidden"].replace("{n}", "1") }).waitFor();
      assert.equal(await p.locator("[data-plast-svincnik]").getAttribute("aria-pressed"), "true");
      assert.ok((await barva(300, 400)) > 230, "svinčnik skrit");
      assert.ok((await barva(200, 200)) < 200, "pero ostane");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/76-plast-skrita.png` });
      // radirka čez skrito črto je ne zbriše
      await p.locator('[data-orodje="radirka"]').click();
      await poteza(p, [[250, 400], [300, 400], [350, 400]], { id: 81 });
      await p.waitForTimeout(400);
      assert.equal((await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.length, 2);
      // spet pokaži
      await pripomocek(p, "plast-svincnik");
      await p.locator("#toast", { hasText: SL["zv.pencilShown"] }).waitFor();
      assert.ok((await barva(300, 400)) < 200, "svinčnik spet viden");
      // vidno črto ista radirka zbriše (preizkus zgoraj je res preizkusil skrito plast)
      await p.locator('[data-orodje="radirka"]').click();
      await poteza(p, [[250, 400], [300, 400], [350, 400]], { id: 82 });
      for (let k = 0; k < 40 && (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.length !== 1; k++) await p.waitForTimeout(150);
      assert.equal((await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.length, 1);
      // razveljavi vrne črto s svinčnikom; skrij; ponovi jo zbriše in pri tem pokaže plast (nič se ne zgodi nevidno)
      await p.locator("[data-razveljavi]").click();
      await pripomocek(p, "plast-svincnik");
      assert.equal(await p.locator("[data-plast-svincnik]").getAttribute("aria-pressed"), "true");
      assert.equal(await p.locator("[data-plast-svincnik]").getAttribute("title"), SL["zv.showPencil"]);
      await p.locator("[data-ponovi]").click();
      assert.equal(await p.locator("[data-plast-svincnik]").getAttribute("aria-pressed"), "false", "ponovi pokaže plast");
      await p.locator("#toast", { hasText: SL["zv.pencilShown"] }).waitFor();
      // 900–1023 px (mali prenosnik, tablica ležeče): okence pripomočkov se odpre pod vrstico orodij, v zaslonu in dosegljivo
      for (const w of [960, 1010]) {
        await p.setViewportSize({ width: w, height: 800 });
        await p.locator("[data-prip]").click();
        const g = await p.locator("[data-plast-svincnik]").evaluate((b) => {
          const r = b.getBoundingClientRect(), x = r.left + r.width / 2, y = r.top + r.height / 2;
          return { y: r.bottom, zadene: b.contains(document.elementFromPoint(x, y)) };
        });
        assert.ok(g.y <= 800 && g.zadene, `${w} px: ${JSON.stringify(g)}`);
        await p.locator("[data-prip]").click();
      }
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("zravnaj rokopis (ideja 47): poševna vrstica postane vodoravna na črti; Razveljavi vrne; ravna ostane", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Rokopis", predloga: "crte" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      const strani = async (pogoj) => {
        let zadnje = null;
        for (let k = 0; k < 80; k++) {
          zadnje = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
          if (pogoj(zadnje)) return zadnje;
          await p.waitForTimeout(150);
        }
        assert.fail(JSON.stringify(zadnje?.length));
      };
      // osem »črk« (u) na poševni vrstici, 7° navzdol desno, osnovnica med črtama
      const kot = (7 * Math.PI) / 180;
      for (let i = 0; i < 8; i++) {
        const x = 100 + i * 28 * Math.cos(kot), y = 250 + i * 28 * Math.sin(kot);
        const u = Array.from({ length: 9 }, (_, k) => [x + 2.5 * k, y - 18 * Math.abs(Math.cos((Math.PI * k) / 8))]);
        await poteza(p, u, { id: 60 + i });
      }
      const dna = (q) => q.map((s) => Math.max(...izZapisa(s).pts.map(([, y]) => y)));
      const pred = dna(await strani((q) => q.length === 8));
      assert.ok(Math.max(...pred) - Math.min(...pred) > 20, "poševno");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/75a-posevno.png` });
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[80, 200], [360, 200], [360, 300], [80, 300], [80, 202]], { id: 70 });
      await p.locator(".zv-izbor-okence").waitFor();
      await p.locator('[data-uredi="zravnaj"]').click();
      await p.locator("#toast", { hasText: SL["zv.sel.straightenDone"] }).waitFor();
      const po = dna(await strani((q) => {
        const d = dna(q);
        return Math.max(...d) - Math.min(...d) < 2;
      }));
      const y = po.reduce((s, v) => s + v, 0) / po.length;
      assert.ok(Math.abs((y + 2) / 30 - Math.round((y + 2) / 30)) < 0.05, `osnovnica tik nad črto: ${y}`);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/75-zravnano.png` });
      // še enkrat: že ravno
      await p.locator('[data-uredi="zravnaj"]').click();
      await p.locator("#toast", { hasText: SL["zv.sel.straightenNone"] }).waitFor();
      await p.locator("[data-razveljavi]").click();
      await strani((q) => {
        const d = dna(q);
        return Math.max(...d) - Math.min(...d) > 20;
      });
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("uredi diagram (ideja 43): skica sile na telo → pravokotnik in navpična puščica iz središča; Razveljavi vrne skico", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Diagram" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      const strani = async (pogoj) => {
        let zadnje = null;
        for (let k = 0; k < 80; k++) {
          zadnje = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
          if (pogoj(zadnje)) return zadnje;
          await p.waitForTimeout(150);
        }
        assert.fail(JSON.stringify(zadnje?.map((q) => ({ r: q.r, n: q.t.length / 3 }))));
      };
      const pot = (ogl, korak = 8) => ogl.slice(1).flatMap((q, i) => crta(ogl[i], q, Math.max(2, Math.round(Math.hypot(q[0] - ogl[i][0], q[1] - ogl[i][1]) / korak)), 1.2).slice(i ? 1 : 0));
      await poteza(p, pot([[300, 300], [500, 302], [498, 420], [301, 418], [303, 301]]), { id: 51 }); // telo
      await poteza(p, pot([[404, 364], [409, 540]]), { id: 52 }); // sila
      await poteza(p, pot([[394, 522], [409, 541], [424, 521]], 3), { id: 53 }); // konica posebej
      await strani((q) => q.length === 3);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/73a-skica.png` });
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[270, 270], [540, 270], [540, 580], [270, 580], [270, 272]], { id: 54 });
      await p.locator(".zv-izbor-okence").waitFor();
      await p.locator('[data-uredi="diagram"]').click();
      await p.locator("#toast", { hasText: SL["zv.sel.diagramDone"] }).waitFor();
      const q = await strani((q) => q.length === 2 && q.every((s) => s.r === 1));
      const [telo, sila] = q.map((s) => izZapisa(s).pts.map(([x, y]) => [Math.round(x * 10) / 10, Math.round(y * 10) / 10]));
      assert.deepEqual(telo[0], [300, 300], "pravokotnik na karu");
      assert.equal(sila.length, 5, "puščica (daljica in konica v eni potezi)");
      assert.deepEqual(sila[0], [400, 360], "prijemališče v središču telesa");
      assert.equal(sila[1][0], 400, "navpično");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/73-diagram.png` });
      await p.locator("[data-razveljavi]").click();
      await strani((q) => q.length === 3 && q.every((s) => !s.r));
      // izbor z le besedilom (brez likov): namig
      await p.locator('[data-orodje="pero"]').click();
      await poteza(p, pot([[600, 100], [604, 118], [612, 102]], 3), { id: 55 });
      await strani((q) => q.length === 4);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[590, 90], [630, 90], [630, 130], [590, 130], [590, 92]], { id: 56 });
      await p.locator(".zv-izbor-okence").waitFor();
      await p.locator('[data-uredi="diagram"]').click();
      await p.locator("#toast", { hasText: SL["zv.sel.diagramNone"] }).waitFor();
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("tabla (ideja 44): velika ploskev se odpre na sredini v naravni velikosti, piše se kjer koli, pomanjša se na celo", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Miselni vzorec", format: "tabla", predloga: "tocke" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      const kamera = () => p.evaluate(() => document.querySelector(".zv-oder").dataset.kamera.split(",").map(Number));
      const [kx, ky, ks] = await kamera();
      // povečava kot pri strani A4 na tem zaslonu (pisava enako velika), ne cela tabla
      assert.ok(Math.abs(ks - Math.min(1, (820 - 48) / 800)) < 0.01, `povečava ${ks}`);
      const sredina = await p.evaluate(() => {
        const r = document.querySelector(".zv-oder").getBoundingClientRect();
        return [r.width / 2, r.height / 2];
      });
      assert.ok(Math.abs(kx + sredina[0] / ks - 1600) < 2 && Math.abs(ky + sredina[1] / ks - 1200) < 2, `sredina table ${kx},${ky}`);
      // poteza na sredini table se shrani v točkah table
      await poteza(p, crta([1500, 1150], [1700, 1250], 24, 1), { id: 71 });
      let q = null;
      for (let k = 0; k < 60 && !q?.length; k++) {
        q = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
        if (!q.length) await p.waitForTimeout(150);
      }
      const t = izZapisa(q[0]).pts;
      assert.ok(Math.abs(t[0][0] - 1500) < 3 && Math.abs(t[0][1] - 1150) < 3, `poteza na tabli ${t[0]}`);
      // dva prsta pomanjšata do cele table (najmanjša povečava: tabla v celoti na zaslonu)
      await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        oder.dispatchEvent(new WheelEvent("wheel", { bubbles: true, cancelable: true, deltaY: 4000, ctrlKey: true, clientX: 410, clientY: 500 }));
      });
      // do cele table na zaslonu (ne le do pol prileganja)
      await p.waitForFunction(() => {
        const o = document.querySelector(".zv-oder"), r = o.getBoundingClientRect();
        return Number(o.dataset.kamera.split(",")[2]) <= 0.95 * Math.min(r.width / 3200, r.height / 2400) + 0.002;
      }, null, { timeout: 3000 });
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/74-tabla.png` });
      // zvezek A4 z dodano tablo: strani A4 ostanejo v velikosti A4 (prej ¼ širine), tudi ob ponovnem odprtju
      const z2 = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Mešan", predloga: "karo" } })).body.zvezek;
      const r = await a.c(`/api/students/${a.sid}/zvezek/${z2.id}/strani`, { method: "POST", body: { format: "tabla" } });
      assert.equal(r.status, 201);
      await p.locator(".zv-nazaj").click();
      await p.locator(`[data-zv-odpri="${z2.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await p.waitForFunction(() => document.querySelector(".zv-oder").dataset.kamera);
      const [, , ks2] = await kamera();
      assert.ok(Math.abs(ks2 - Math.min(1.5, (820 - 48) / 800)) < 0.01, `povečava v mešanem zvezku ${ks2}`);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
  const imena = (await import("../public/zvezek/poteza.js")).IMENA_FORMATOV;
  assert.ok(imena.includes("tabla"));
});
