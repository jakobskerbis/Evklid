// Inštruktor iz mehurčka (revizija UX pred pilotom 1. 12. 2026, public/okna.js): na telefonu in tablici spodnji list, na
// računalniku premično okno.
// - UX-120: z odprto Evklidovo tipkovnico je list segal do dna zaslona (--tabbar-h je ob skriti spodnji vrstici 0), tipke so
//   prekrile vrstico za pisanje in »Pošlji« (390 × 844: tipkovnica 471–844, list 338–844); enako v oknu na računalniku po Σ.
// - UX-123: tipka Nazaj lista na Učni poti ni zaprla (pokazala je »Še enkrat pritisni Nazaj za izhod«); ← v glavi lista je
//   zamenjal le pogled za njim.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";
import SL from "../../public/i18n/sl.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
test.after(() => chromium?.close());
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 300000 };
const META = '\n<<META subject=MAT topic="-" error=0 mode=A flag=none done=0>>';

async function withApp(fn) {
  const streamFn = async ({ onText }) => {
    const text = "Seštej enice, nato desetice." + META;
    onText(text);
    return { content: [{ type: "text", text }], text, stopReason: "end_turn" };
  };
  const app = createApp(openDb(":memory:"), { scheduler: false, streamFn, log: { error() {}, warn() {}, info() {} } });
  const server = app.listen(0);
  try {
    await fn(`http://127.0.0.1:${server.address().port}`);
  } finally {
    server.close();
  }
}
// Profil z enim pogovorom; nato Učna pot, kjer je mehurček (klepet ni na zaslonu).
async function naUcniPoti(base, viewport, mobile) {
  const ctx = await chromium.newContext({ viewport, isMobile: mobile, hasTouch: mobile, serviceWorkers: "block" });
  const p = await ctx.newPage();
  const errors = [];
  p.on("pageerror", (e) => errors.push(e.message));
  await p.goto(base + "/healthz");
  const id = await p.evaluate(() =>
    fetch("/api/students", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ name: "Nika", settings: { interests: [], educational_track: "OSNOVNA_SOLA", curriculum_level: "9. razred", subject: "MAT" } }) })
      .then((r) => r.json())
      .then((s) => s.id),
  );
  await p.evaluate((id) => (localStorage.setItem("studentId", String(id)), localStorage.setItem("evklid.tour", "1")), id);
  await p.goto(base + "/");
  await p.waitForSelector("#view-path #xp-card .hero", { timeout: 60000 });
  await p.waitForFunction(() => window.evklid && window.evklid.showView, null, { timeout: 60000 });
  await p.waitForLoadState("networkidle").catch(() => {});
  await p.evaluate(() => window.evklid.showView("chat"));
  await p.waitForSelector("#input", { state: "visible" });
  await p.fill("#input", "Koliko je 12 + 30?");
  await p.click("#send");
  await p.waitForSelector(".msg.assistant:not(.typing)");
  await p.evaluate(() => window.evklid.showView("path"));
  await p.waitForSelector("#chat-bubble:not([hidden])");
  await p.waitForTimeout(600);
  return { ctx, p, errors };
}
async function odpriKlepet(p) {
  await p.click("#chat-bubble .cb-main");
  await p.waitForSelector(".okno #input", { state: "visible" });
  await p.waitForTimeout(300);
}
// Polje in »Pošlji« sta cela nad tipkovnico in tapljiva (elementFromPoint v središču), glava okna je na zaslonu.
const merilo = (p) =>
  p.evaluate(() => {
    const tk = document.querySelector("body > .tk:not([hidden])").getBoundingClientRect();
    const okno = document.querySelector(".okno");
    const prost = (s) => {
      const el = okno.querySelector(s);
      const r = el.getBoundingClientRect();
      const h = document.elementFromPoint(r.left + r.width / 2, r.top + r.height / 2);
      return { tapljiv: !!h && (h === el || el.contains(h)), nad: r.bottom <= tk.top + 0.5 };
    };
    const glava = okno.querySelector(".okno-head").getBoundingClientRect();
    return { polje: prost("#input"), poslji: prost("#send"), glava: glava.top >= 0 && glava.bottom <= tk.top };
  });
const ok = { polje: { tapljiv: true, nad: true }, poslji: { tapljiv: true, nad: true }, glava: true };
const izhod = (p) => p.evaluate(() => (document.querySelector("#toast").hidden ? null : document.querySelector("#toast").textContent));
// Po tipki Nazaj: okno ali list se zapre (do 3 s), sicer false.
const zaprto = (p) => p.waitForFunction(() => !document.querySelector(".okno"), null, { timeout: 3000 }).then(() => true, () => false);

test("telefon 390 × 844, 360 × 740, iPad 820 × 1180: v listu iz mehurčka sta polje in »Pošlji« nad Evklidovo tipkovnico (UX-120)", opts, async () => {
  await withApp(async (base) => {
    for (const vp of [{ width: 390, height: 844 }, { width: 360, height: 740 }, { width: 820, height: 1180 }]) {
      const { ctx, p, errors } = await naUcniPoti(base, vp, true);
      await odpriKlepet(p);
      assert.equal(await p.evaluate(() => !!document.querySelector(".okno.okno-sheet")), true, `${vp.width}: klepet je spodnji list`);
      await p.tap("#input");
      await p.waitForSelector("body.tk-open .tk:not([hidden])");
      await p.waitForTimeout(500); // list spremeni višino (prehod 0,15 s), plošča se dvigne (0,16 s)
      assert.deepEqual(await merilo(p), ok, `${vp.width} × ${vp.height}`);
      // Vnos gre v polje lista (tipka črke).
      await p.locator(".tk .tk-k").filter({ hasText: /^a$/i }).first().tap();
      assert.match(await p.inputValue("#input"), /a$/i, `${vp.width}: tipka piše v polje lista`);
      assert.deepEqual(errors, [], `${vp.width}`);
      await ctx.close();
    }
  });
});

// Varovalo: list se dvigne samo za svoje polje. Tipkovnica za polje glavnega pogleda nad listom (iskanje v učbeniku) ga
// ne premakne, sicer bi list prekril prav to polje.
test("telefon 390 × 844: iskanje v učbeniku nad listom – list ostane spodaj, polje je vidno in tapljivo", opts, async () => {
  await withApp(async (base) => {
    const { ctx, p, errors } = await naUcniPoti(base, { width: 390, height: 844 }, true);
    await p.evaluate(() => window.evklid.showView("textbook"));
    await p.waitForSelector("#tb-q", { state: "visible" });
    await p.waitForSelector("#chat-bubble:not([hidden])");
    await p.waitForTimeout(600);
    await odpriKlepet(p);
    await p.tap("#tb-q");
    await p.waitForSelector("body.tk-open .tk:not([hidden])");
    await p.waitForTimeout(500);
    const m = await p.evaluate(() => {
      const q = document.querySelector("#tb-q");
      const r = q.getBoundingClientRect();
      const h = document.elementFromPoint(r.left + r.width / 2, r.top + r.height / 2);
      return { iskanje: !!h && (h === q || q.contains(h)), list: !!document.querySelector(".okno-sheet") };
    });
    assert.deepEqual(m, { iskanje: true, list: true });
    assert.deepEqual(errors, []);
    await ctx.close();
  });
});

test("računalnik 1440 × 900: premično okno klepeta gre po Σ nad tipkovnico in se ob zaprtju vrne na svoje mesto (UX-120)", opts, async () => {
  await withApp(async (base) => {
    const { ctx, p, errors } = await naUcniPoti(base, { width: 1440, height: 900 }, false);
    await odpriKlepet(p);
    const lega = () => p.evaluate(() => (({ top, height }) => ({ top: Math.round(top), height: Math.round(height) }))(document.querySelector(".okno").getBoundingClientRect()));
    const prej = await lega();
    assert.equal(await p.evaluate(() => document.querySelector(".okno").classList.contains("okno-sheet")), false, "premično okno");
    await p.click("#sym-btn");
    await p.waitForSelector("body.tk-open .tk:not([hidden])");
    await p.waitForTimeout(300);
    assert.deepEqual(await merilo(p), ok);
    // ⌄ zapre tipkovnico: okno je spet tam, kjer je bilo (shranjena lega se ne spremeni).
    await p.click(".tk .tk-hide");
    await p.waitForFunction(() => !document.body.classList.contains("tk-open"));
    assert.deepEqual(await lega(), prej);
    assert.deepEqual(errors, []);
    await ctx.close();
  });
});

test("telefon 390 × 844: Nazaj na Učni poti zapre tipkovnico, nato list inštruktorja, šele nato pokaže izhod; ← v listu ni (UX-123)", opts, async () => {
  await withApp(async (base) => {
    const { ctx, p, errors } = await naUcniPoti(base, { width: 390, height: 844 }, true);
    const url = p.url();
    await odpriKlepet(p);
    await p.tap("#input");
    await p.waitForSelector("body.tk-open .tk:not([hidden])");
    // 1. Nazaj: tipkovnica (najvišja plast), list ostane.
    await p.goBack();
    await p.waitForFunction(() => !document.body.classList.contains("tk-open"));
    assert.equal(await p.evaluate(() => !!document.querySelector(".okno-sheet")), true, "list ostane, ko Nazaj zapre tipkovnico");
    // 2. Nazaj: list se zapre, aplikacija ostane na Učni poti, brez obvestila za izhod.
    await p.goBack();
    assert.equal(await zaprto(p), true, "Nazaj zapre list");
    await p.waitForTimeout(300);
    assert.equal(p.url(), url);
    assert.equal(await p.locator("#view-path").isVisible(), true);
    assert.equal(await izhod(p), null, "Nazaj je zaprl list, ne pokaže »Še enkrat pritisni Nazaj za izhod«");
    // 3. Nazaj kot prej: obvestilo za izhod, aplikacija še ostane.
    await p.goBack();
    await p.waitForFunction(() => !document.querySelector("#toast").hidden);
    assert.equal(await izhod(p), SL["nav.exitAgain"]);
    assert.equal(p.url(), url);
    // ← v glavi lista ga ni (zamenjal je le pogled za listom). Seznam pogovorov (☰) v listu: Nazaj zapre najprej seznam.
    await p.waitForFunction(() => document.querySelector("#toast").hidden, null, { timeout: 10000 });
    await p.waitForTimeout(300); // varovalo izhoda se vrne (app.js EXIT_MS)
    await p.waitForSelector("#chat-bubble:not([hidden])");
    await odpriKlepet(p);
    assert.equal(await p.locator(".okno #chat-back").isVisible(), false, "← v glavi lista");
    await p.tap(".okno #toggle-sidebar");
    await p.waitForSelector(".okno .sidebar.open");
    await p.goBack();
    await p.waitForFunction(() => !document.querySelector(".sidebar.open"));
    assert.equal(await p.evaluate(() => !!document.querySelector(".okno-sheet")), true, "list ostane, ko Nazaj zapre seznam pogovorov");
    await p.goBack();
    assert.equal(await zaprto(p), true, "nato Nazaj zapre list");
    assert.equal(await izhod(p), null);
    // List, zaprt z ×, ne pusti odvečnega zapisa v zgodovini: naslednji Nazaj ni prazen pritisk.
    await p.waitForSelector("#chat-bubble:not([hidden])");
    await odpriKlepet(p);
    await p.click(".okno .okno-x");
    await p.waitForTimeout(400);
    await p.goBack();
    await p.waitForFunction(() => !document.querySelector("#toast").hidden);
    assert.equal(await izhod(p), SL["nav.exitAgain"], "po × je prvi Nazaj spet izhod");
    assert.deepEqual(errors, []);
    await ctx.close();
  });
});

test("računalnik 1440 × 900: Nazaj zapre premično okno klepeta; Esc ga zapre kot prej (UX-123)", opts, async () => {
  await withApp(async (base) => {
    const { ctx, p, errors } = await naUcniPoti(base, { width: 1440, height: 900 }, false);
    const url = p.url();
    await odpriKlepet(p);
    await p.goBack();
    assert.equal(await zaprto(p), true, "Nazaj zapre okno");
    await p.waitForTimeout(300);
    assert.equal(p.url(), url);
    assert.equal(await izhod(p), null);
    // Esc s fokusom v oknu (klik na naslovno vrstico) okno zapre, tudi brez tipke Nazaj.
    await p.waitForSelector("#chat-bubble:not([hidden])");
    await odpriKlepet(p);
    await p.click(".okno .okno-title");
    await p.keyboard.press("Escape");
    assert.equal(await zaprto(p), true, "Esc zapre okno s fokusom");
    assert.deepEqual(errors, []);
    await ctx.close();
  });
});

// Pregled P1 (1. 12. 2026): na računalniku so okna del postavitve. Nazaj zapre premično okno le na Učni poti; drugje gre po
// pogledih kot prej: pripeto okno ostane, Učna pot v oknu se vrne v glavni del (docs/oblikovanje.md »Tipka Nazaj«).
test("računalnik 1440 × 900: Nazaj z drugega pogleda pusti premično in pripeto okno, Učno pot v oknu vrne v glavni del", opts, async () => {
  await withApp(async (base) => {
    const { ctx, p, errors } = await naUcniPoti(base, { width: 1440, height: 900 }, false);
    const stanje = () =>
      p.evaluate(() => ({
        okna: [...document.querySelectorAll(".okno")].map((o) => (o.classList.contains("snapped") ? "pripeto:" : "") + o.querySelector(".okno-body > .view")?.id),
        pot: !!document.querySelector("body > main#view-path:not([hidden])") && document.querySelector("#view-path").offsetParent !== null,
      }));
    // Premično okno klepeta, glavni pogled »Uči se«: Nazaj gre na Učno pot, okno ostane.
    await odpriKlepet(p);
    await p.evaluate(() => window.evklid.showView("uci"));
    await p.waitForTimeout(300);
    await p.goBack();
    await p.waitForFunction(() => document.querySelector("#view-path").offsetParent !== null);
    await p.waitForTimeout(300);
    assert.deepEqual(await stanje(), { okna: ["view-chat"], pot: true }, "premično okno ostane, pogled je Učna pot");
    // Na Učni poti pa Nazaj okno zapre (UX-123).
    await p.goBack();
    assert.equal(await zaprto(p), true, "na Učni poti Nazaj zapre okno");
    assert.equal(await izhod(p), null);
    // Pripeto okno (dvoklik na naslovno vrstico) ostane tudi na Učni poti.
    await p.waitForSelector("#chat-bubble:not([hidden])");
    await odpriKlepet(p);
    await p.dblclick(".okno .okno-title");
    await p.waitForSelector(".okno.snapped");
    await p.evaluate(() => window.evklid.showView("uci"));
    await p.waitForTimeout(300);
    await p.goBack();
    await p.waitForFunction(() => document.querySelector("#view-path").offsetParent !== null);
    await p.waitForTimeout(300);
    assert.deepEqual(await stanje(), { okna: ["pripeto:view-chat"], pot: true }, "pripeto okno ostane");
    await p.goBack();
    await p.waitForTimeout(500);
    assert.deepEqual((await stanje()).okna, ["pripeto:view-chat"], "pripeto okno ostane tudi na Učni poti");
    await p.click(".okno .okno-x");
    await p.waitForTimeout(300);
    // Učna pot v oknu (obnovljena ob zagonu), glavni pogled »Uči se«: prvi Nazaj jo vrne v glavni del.
    await p.evaluate(() => localStorage.setItem("evklid.okna", JSON.stringify({ open: ["path"] })));
    await p.reload();
    await p.waitForSelector(".okno #view-path", { timeout: 60000 });
    await p.waitForFunction(() => window.evklid && window.evklid.showView, null, { timeout: 60000 });
    await p.evaluate(() => window.evklid.showView("uci"));
    await p.waitForTimeout(300);
    await p.goBack();
    await p.waitForFunction(() => !document.querySelector(".okno #view-path"), null, { timeout: 3000 });
    await p.waitForTimeout(300);
    assert.deepEqual(await stanje(), { okna: [], pot: true }, "Učna pot iz okna v glavni del");
    assert.deepEqual(errors, []);
    await ctx.close();
  });
});
