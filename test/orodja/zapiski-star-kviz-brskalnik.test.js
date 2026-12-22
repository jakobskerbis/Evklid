// AUDIT-269: kviz v zapiskih, odprt pred posodobitvijo. Ko strežnik vprašanje zavrne (409 zapiski_kviz_star), možnosti
// ostanejo zaklenjene in pri vprašanju je gumb »Nov kviz«; ob omrežni napaki se da isti odgovor poslati znova.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";
import zapSl from "../../public/zapiski/sl.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 120000 };
test.after(() => chromium?.close());

const zapiskiCardsFn = async () => ({ unrelated: false, outside: false, title: "Ohmov zakon", cards: [{ front: "Ohmov zakon?", back: "$U = R \\cdot I$", checked: true }], usage: [] });

test("AUDIT-269: zastarelo vprašanje ostane zaklenjeno in ponudi nov kviz; omrežna napaka dovoli ponovitev", opts, async () => {
  const server = createApp(openDb(":memory:"), { scheduler: false, zapiskiCardsFn, log: { error() {}, warn() {}, info() {} } }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const post = (p, body) => fetch(base + p, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) }).then((r) => r.json());
  const ctx = await chromium.newContext({ viewport: { width: 360, height: 740 }, isMobile: true, hasTouch: true, serviceWorkers: "block", locale: "sl-SI" });
  try {
    const { id } = await post("/api/students", { name: "Eva", settings: { educational_track: "OSNOVNA_SOLA", curriculum_level: "9. razred", subject: "FIZ", interests: [] } });
    const { note } = await post(`/api/students/${id}/zapiski`, { pages: [{ text: "Ohmov zakon\nU = R · I\nUpor merimo v ohmih.", kind: "besedilo" }], keep: true });
    const p = await ctx.newPage();
    const errors = [];
    p.on("pageerror", (e) => errors.push(e.message));
    await p.addInitScript((sid) => (localStorage.setItem("studentId", String(sid)), localStorage.setItem("evklid.tour", "1")), id);
    // Prvo odprtje vrne kviz stare različice (ID brez generatorja in odtisa), naslednja so prava.
    let odprtja = 0;
    let zadrzi = null;
    await p.route(`**/zapiski/${note.id}`, async (r) => {
      const res = await r.fetch();
      if (zadrzi) await zadrzi;
      const body = await res.json();
      if (!odprtja++) body.quiz.forEach((q) => (q.id = q.id.split("|").slice(0, 3).join("|")));
      await r.fulfill({ response: res, json: body });
    });
    const oddaje = [];
    let brezOmrezja = false;
    let zadrziOddajo = null;
    await p.route("**/zapiski/kviz", async (r) => {
      oddaje.push(r.request().postDataJSON());
      if (zadrziOddajo) await zadrziOddajo;
      return brezOmrezja ? r.abort() : r.continue();
    });
    await p.goto(base + "/");
    await p.waitForSelector("#view-path #xp-card .hero", { timeout: 60000 });
    await p.evaluate(() => window.evklid.showView("cards"));
    await p.click("#view-cards [data-notes]");
    await p.click(`.zap-row[data-id="${note.id}"] [data-act="open"]`);
    const li = p.locator(".zap-q").first();
    await li.locator(".zap-opt").first().click();

    const nov = li.locator(".zap-nov-kviz");
    await nov.waitFor();
    assert.equal(await li.locator(".zap-fb").innerText(), zapSl["zap.errOldQuiz"]);
    assert.equal((await nov.innerText()).trim(), zapSl["zap.again"]);
    assert.ok((await nov.boundingBox()).height >= 44, "gumb je dovolj velik za prst");
    // Odgovor, ki pride pozno, ne prestavi učenca, ki je že pri tretjem vprašanju.
    let spusti;
    zadrziOddajo = new Promise((ok) => (spusti = ok));
    await p.locator(".zap-q").nth(1).locator(".zap-opt").first().click();
    await p.locator(".zap-q").nth(2).locator(".zap-opt").first().focus();
    spusti();
    zadrziOddajo = null;
    await p.locator(".zap-q").nth(1).locator(".zap-nov-kviz").waitFor();
    assert.equal(await p.evaluate(() => document.activeElement.closest(".zap-q")?.dataset.i), "2", "fokus ostane pri tretjem vprašanju");
    // Četrto vprašanje: možnosti so na spodnjem robu zaslona, obvestilo in gumb bi bila pod njim. Fokus ju pokaže.
    const cetrto = p.locator(".zap-q").nth(3);
    const dno = await cetrto.locator(".zap-opts").evaluate((x) => (x.scrollIntoView({ block: "end", behavior: "instant" }), innerHeight - x.getBoundingClientRect().bottom));
    assert.ok(Math.abs(dno) < 5, `možnosti so na dnu zaslona (${dno})`);
    await cetrto.locator(".zap-opt").first().evaluate((x) => (x.focus({ preventScroll: true }), x.click()));
    await cetrto.locator(".zap-nov-kviz").waitFor();
    const viden = await cetrto.locator(".zap-nov-kviz").evaluate((x) => {
      const { top, bottom } = x.getBoundingClientRect();
      return { fokus: document.activeElement === x, vZaslonu: top >= 0 && bottom <= innerHeight, opis: document.getElementById(x.getAttribute("aria-describedby"))?.textContent };
    });
    assert.deepEqual(viden, { fokus: true, vZaslonu: true, opis: zapSl["zap.errOldQuiz"] });
    // Peto vprašanje: učenec se med počasnim odgovorom pomakne naprej, zaslon ostane, kjer je.
    const peto = p.locator(".zap-q").nth(4);
    zadrziOddajo = new Promise((ok) => (spusti = ok));
    await peto.locator(".zap-opt").first().click();
    const vrh = () => p.locator(".zap-cards").evaluate((x) => x.getBoundingClientRect().top);
    await p.locator(".zap-cards").evaluate((x) => x.scrollIntoView({ block: "center", behavior: "instant" }));
    const prej = await vrh();
    assert.ok(await peto.evaluate((x) => x.getBoundingClientRect().bottom < 0), "peto vprašanje ni več na zaslonu");
    spusti();
    zadrziOddajo = null;
    await peto.locator(".zap-nov-kviz").waitFor();
    const premik = (await vrh()) - prej; // višina obvestila in gumba, če brskalnik nima sidranja drsenja
    assert.ok(Math.abs(premik) < 200, `zaslon ne skoči nazaj k petemu vprašanju (${premik})`);
    assert.equal(await peto.evaluate((x) => x.contains(document.activeElement)), false);
    oddaje.length = 1;
    assert.equal(await li.locator(".zap-opt:not([disabled])").count(), 0, "možnosti ostanejo zaklenjene");
    assert.equal(await p.locator(".zap-right, .zap-bad").count(), 0, "brez sodbe");
    await li.locator(".zap-opt").nth(1).click({ force: true });
    assert.equal(oddaje.length, 1, "zastareli ID se ne pošlje znova");

    await nov.click();
    await p.waitForFunction(() => document.querySelector(".zap-opt") && !document.querySelector(".zap-nov-kviz"));
    assert.ok(await p.evaluate(() => document.activeElement === document.querySelector(".zap-opt")), "fokus na prvi možnosti novega kviza");

    // Omrežna napaka: isti odgovor se da poslati znova, gumba za nov kviz ni.
    brezOmrezja = true;
    await li.locator(".zap-opt").first().click();
    await p.waitForFunction(() => document.querySelector(".zap-q .zap-fb").textContent);
    assert.equal(await nov.count(), 0);
    assert.equal(await li.locator(".zap-opt[disabled]").count(), 0, "možnosti so spet na voljo");
    brezOmrezja = false;
    await li.locator(".zap-opt").first().click();
    await li.locator(".zap-right").waitFor();
    assert.equal(oddaje.length, 3);
    assert.equal(oddaje[1].task, oddaje[2].task);
    // Kdor med nalaganjem novega kviza odide na seznam, tam ostane.
    zadrzi = new Promise((ok) => (spusti = ok));
    const nalozen = p.waitForResponse(`**/zapiski/${note.id}`);
    await p.click("[data-again]");
    await p.click(".zap-back");
    await p.waitForSelector(".zap-row");
    spusti();
    await (await nalozen).finished();
    await p.waitForTimeout(200);
    assert.equal(await p.locator(".zap-quiz").count(), 0, "seznam ostane odprt");
    assert.deepEqual(errors, []);
  } finally {
    await ctx.close();
    server.close();
  }
});
