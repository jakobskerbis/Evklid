// AUDIT-304: tipkovnica v Učbeniku in Vadnici ne izgubi mesta, bralnik zaslona dobi zgradbo formule brez klikljivih
// črk, gumb Kalkulator pri fakultetni kemiji odpre periodni sistem.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 180000 };
test.after(() => chromium?.close());

async function zazeni(settings) {
  const server = createApp(openDb(":memory:"), { scheduler: false, log: { error() {}, warn() {}, info() {} } }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const { id } = await fetch(`${base}/api/students`, {
    method: "POST",
    headers: { "content-type": "application/json" },
    body: JSON.stringify({ name: "Eva", settings: { educational_track: "OSNOVNA_SOLA", curriculum_level: "6. razred", subject: "MAT", interests: [], ...settings } }),
  }).then((r) => r.json());
  const ctx = await chromium.newContext({ viewport: { width: 1280, height: 800 }, serviceWorkers: "block", locale: "sl-SI" });
  const p = await ctx.newPage();
  p.setDefaultTimeout(30000);
  const napake = [];
  p.on("pageerror", (e) => napake.push(e.message));
  await p.addInitScript((sid) => (localStorage.setItem("studentId", String(sid)), localStorage.setItem("evklid.tour", "1")), id);
  await p.goto(base + "/");
  await p.waitForSelector("#view-path #xp-card .hero", { timeout: 60000 });
  return { p, base, napake, zapri: async () => (await ctx.close(), server.close()) };
}
const fokus = (p, sel) => p.waitForFunction((s) => document.activeElement?.matches(s), sel, { timeout: 5000 });
const enter = async (loc) => (await loc.focus(), await loc.press("Enter"));

test("AUDIT-304 (7830010428): po pravilnem številu in razvrščanju gre fokus na razlago", opts, async () => {
  const { p, base, napake, zapri } = await zazeni();
  try {
    const tema = "MAT-OS-6/kombinatoricne-situacije";
    const { lesson } = await fetch(`${base}/api/lesson?id=${encodeURIComponent(tema)}`).then((r) => r.json());
    const stevilo = lesson.checks.findIndex((c) => c.type === "stevilo");
    const vrsta = lesson.checks.findIndex((c) => c.type === "razvrsti");
    await p.evaluate((id) => window.evklid.openLesson(id), tema);
    const polje = p.locator(`.tb-typed[data-q="${stevilo}"] input`);
    await polje.waitFor({ state: "attached" });
    await p.evaluate(() => document.querySelectorAll("[data-lazy], .tb-step").forEach((x) => (x.hidden = false)));
    await polje.fill(String(lesson.checks[stevilo].answer));
    await polje.press("Enter");
    await fokus(p, `.tb-typed[data-q="${stevilo}"] .tb-why`);

    const blok = p.locator(`.tb-typed[data-q="${vrsta}"]`);
    const { items, shown } = lesson.checks[vrsta];
    // Elemente po vrsti postavi na mesto: na zaslonu jih najdemo po njihovem mestu v premešanem redu.
    let red = shown.slice();
    for (let i = 0; i < items.length; i++) {
      const j = red.indexOf(i);
      await enter(blok.locator(".tb-order-pick").nth(j));
      red.splice(j, 1);
      red.splice(i, 0, i);
    }
    await enter(blok.locator(".tb-order-check"));
    await fokus(p, `.tb-typed[data-q="${vrsta}"] .tb-why.ok`);
    assert.deepEqual(napake, []);
  } finally {
    await zapri();
  }
});

test("AUDIT-304 (7849444145): vrnitev iz lekcije in menjava razreda ohranita mesto tipkovnice", opts, async () => {
  const { p, napake, zapri } = await zazeni();
  try {
    await p.evaluate(() => window.evklid.showView("textbook"));
    const tema = '.tb-topic[data-lesson="MAT-OS-6/kombinatoricne-situacije"]';
    await enter(p.locator(`#view-textbook ${tema}`));
    await p.locator("#tb-back").and(p.locator(":visible")).waitFor();
    await p.locator(".tb-title").waitFor();
    await enter(p.locator("#tb-back"));
    await fokus(p, tema);

    const drugi = p.locator("#view-textbook [data-group]").nth(1);
    const razred = await drugi.getAttribute("data-group");
    await enter(drugi);
    await fokus(p, `[data-group="${razred}"].active`);

    // Tipka Nazaj naprave ali brskalnika gre po drugi poti (textbookBack).
    const prva = p.locator("#view-textbook .tb-topic").first();
    const id = await prva.getAttribute("data-lesson");
    await enter(prva);
    await p.locator(".tb-title").waitFor();
    await p.waitForFunction(() => document.activeElement === document.body); // odprta tema je izginila
    await p.goBack();
    await fokus(p, `.tb-topic[data-lesson="${id}"]`);

    // Lekcija iz povezave, vrnitev z miško: kazalo ostane na starem položaju, čeprav je tema drugje.
    const vrh = () => p.evaluate(() => document.querySelector("#view-textbook").scrollTop);
    await p.setViewportSize({ width: 1280, height: 420 });
    const zadnja = await p.locator("#view-textbook .tb-topic").last().getAttribute("data-lesson");
    await p.evaluate(() => (document.querySelector("#view-textbook").scrollTop = 60));
    await p.waitForTimeout(100);
    const prej = await vrh();
    assert.ok(prej > 0, "kazalo se da pomakniti");
    await p.evaluate(() => window.evklid.showView("path"));
    await p.evaluate((t) => window.evklid.openLesson(t), zadnja);
    await p.locator(".tb-title").waitFor();
    await p.locator("#tb-back").click();
    await fokus(p, `.tb-topic[data-lesson="${zadnja}"]`);
    assert.equal(await vrh(), prej);
    await p.setViewportSize({ width: 1280, height: 800 });

    // Počasno kazalo prve izbire ne vzame fokusa drugi.
    await enter(p.locator("#tb-browse"));
    const vrata = {};
    await p.route(/textbook\/toc\?/, async (r) => {
      await new Promise((ok) => (vrata[/book=(\w+)/.exec(r.request().url())[1]] = ok));
      await r.continue();
    });
    await enter(p.locator('[data-subj="FIZ"]'));
    while (!vrata.FIZ) await p.waitForTimeout(20);
    await enter(p.locator('[data-subj="KEM"]'));
    while (!vrata.KEM) await p.waitForTimeout(20);
    const odziv = p.waitForResponse(/toc\?book=FIZ/);
    vrata.FIZ();
    await odziv;
    await p.waitForTimeout(500);
    vrata.KEM();
    await p.waitForSelector("#view-textbook .tb-topic");
    await p.waitForTimeout(300);
    await fokus(p, '[data-subj="KEM"]');
    assert.deepEqual(napake, []);
  } finally {
    await zapri();
  }
});

test("AUDIT-304 (7908883075): formula brez klikljivih črk ima za bralnik zaslona spet MathML", opts, async () => {
  const { p, napake, zapri } = await zazeni({ curriculum_level: "8. razred", subject: "FIZ" });
  try {
    await p.evaluate(() => window.evklid.openLesson("FIZ-OS-8/enakomerno-gibanje"));
    await p.waitForSelector("#view-textbook .katex [role=button]", { state: "attached" });
    // Vsi koraki na zaslon: oznake ponovitev dobijo le vidne formule.
    await p.waitForFunction(() => !document.querySelector("#view-textbook [data-lazy]"));
    await p.evaluate(() => document.querySelectorAll("#view-textbook .tb-step").forEach((x) => (x.hidden = false)));
    await p.waitForSelector("#view-textbook .katex .fx-dup", { state: "attached" });
    await p.waitForTimeout(1500);
    const stanje = await p.evaluate(() =>
      [...document.querySelectorAll("#view-textbook .katex")].reduce((n, k) => {
        const html = k.querySelector(".katex-html");
        const mathml = k.querySelector(".katex-mathml");
        if (!html || !mathml || !k.querySelector(".fx-dup")) return n;
        const gumbi = !!html.querySelector("[role=button]");
        const prav = gumbi ? mathml.getAttribute("aria-hidden") === "true" && !html.hasAttribute("aria-hidden") : !mathml.hasAttribute("aria-hidden") && html.getAttribute("aria-hidden") === "true";
        n[gumbi ? "zGumbi" : "brez"]++;
        if (!prav) n.narobe++;
        return n;
      }, { zGumbi: 0, brez: 0, narobe: 0 }),
    );
    assert.ok(stanje.brez > 0, "lekcija ima formule, kjer so vse črke ponovitve");
    assert.equal(stanje.narobe, 0, JSON.stringify(stanje));
    assert.deepEqual(napake, []);
  } finally {
    await zapri();
  }
});

test("AUDIT-304 (7977675463): po »Poskusi znova« pri izbiri fokus ostane na izbrani možnosti", opts, async () => {
  const { p, napake, zapri } = await zazeni({ educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik" });
  try {
    // Strežnikova naloga, spremenjena v izbiro, in napačen odgovor z drugim poskusom: preverjamo le odjemalca.
    let id = 0;
    await p.route("**/practice/next", async (r) => {
      const res = await r.fetch();
      const body = await res.json();
      const naloga = body.task || body.example;
      id = naloga.id || 1;
      await r.fulfill({ response: res, json: { task: { ...naloga, id, answerType: "choice", options: ["2", "3", "4"] } } });
    });
    await p.route("**/tasks/*/answer", (r) => r.fulfill({ json: { correct: false, attemptsLeft: 1 } }));
    await p.evaluate(() => window.evklid.openTopic("MAT-SS-4/kombinatorika"));
    await p.locator("#t-practice").click(); // najprej test predznanja: preskočimo ga do vaje
    await p.locator("#p-skip").waitFor();
    for (let i = 0; i < 6 && !(await p.locator("#pt-practice").count()); i++) {
      const prej = await p.locator("#practice").innerHTML();
      await p.locator("#p-skip").click();
      await p.waitForFunction((h) => document.querySelector("#practice").innerHTML !== h && document.querySelector("#pt-practice, #p-skip:not([disabled])"), prej);
    }
    await p.locator("#pt-practice").click();
    await p.locator("#practice .choice").nth(1).waitFor();
    await enter(p.locator("#practice .choice").nth(1));
    await enter(p.locator("#fb-retry"));
    await fokus(p, '#practice .choice[data-i="1"]');
    assert.deepEqual(napake, []);
  } finally {
    await zapri();
  }
});

test("AUDIT-304 (7983635096): gumb Kalkulator pri fakultetni kemiji odpre periodni sistem", opts, async () => {
  const { p, napake, zapri } = await zazeni({ educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik", subject: "MAT" });
  try {
    await p.evaluate(() => window.evklid.openTopic("UNI-ULFKKT-KEMIJA/stehiometrija"));
    await p.locator("#view-topic .calc-open").and(p.locator(":visible")).first().click();
    await p.waitForSelector('[data-calc-mode="pse"][aria-selected="true"]', { state: "attached", timeout: 10000 });
    assert.deepEqual(napake, []);
  } finally {
    await zapri();
  }
});

test("AUDIT-304: »Pokaži vse« pri virih programa pusti stran na mestu, fokus gre na prvi novi vir", opts, async () => {
  const { p, napake, zapri } = await zazeni({ educational_track: "UNIVERZA", study_program: "UL-FKKT-KEM", curriculum_level: "1. letnik" });
  try {
    await p.evaluate(() => window.evklid.showView("textbook"));
    await p.locator('#view-textbook [data-mode="refs"]').click();
    const gumb = p.locator("[data-ref-more]").first();
    await gumb.scrollIntoViewIfNeeded();
    const kljuc = await gumb.getAttribute("data-ref-more");
    const y = () => p.evaluate(() => [scrollY, document.querySelector("#view-textbook").scrollTop]);
    const prej = await y();
    await enter(gumb);
    await p.waitForFunction(() => document.activeElement?.matches(".ref-list > :nth-child(6)"));
    assert.deepEqual(await y(), prej);
    await enter(p.locator(`[data-ref-more="${kljuc}"]`));
    await p.waitForFunction(() => !document.querySelector(".ref-list > :nth-child(6)"));
    await fokus(p, `[data-ref-more="${kljuc}"]`);
    assert.deepEqual(napake, []);
  } finally {
    await zapri();
  }
});
