// Pot do prvega preizkusa znanja v pilotu (odločitev j 1. 12. 2026, revizija poti člana pilota): »Dokler prvi preizkus
// ni oddan, je na vrhu kartica »Preizkus znanja« z »Začni preizkus« ali »Nadaljuj · 5 od 12«. Dotik ob listu in Nazaj
// obvestila ne zapreta za vedno. Trening ostane dosegljiv.«
// - UX-118: dotik ob listu ali Nazaj je obvestilo zaprl za vedno (POST /pilot/seen), Učna pot preizkusa ni omenila.
// - UX-141: po »Začni preizkus« sta bila naslov kartice in navodilo »Reši jih sam …« pod glavo (gumb na sredini).
// - UX-143: polje preizkusa se je odprlo na črkah (ABC brez a/b), na 360 × 740 je tipkovnica prekrila »Tega še ne znam«.
// - UX-144: osvežitev sredi preizkusa je odprla Učno pot brez omembe nedokončanega preizkusa.
// - UX-167: po zadnjem odgovoru je kartica skočila na dno, rezultat ni imel poti naprej.
// Pregled 3: Nazaj z zaslona pilota, odprtega s kartice, je vodil v Jaz; obvestilo se je po osvežitvi odprlo čez začet
// preizkus (izbrisalo vpis) z »Začni preizkus«; gumb s fokusom je bil na ležečem telefonu pod spodnjo vrstico.
// Polnoleten član pilota z lastnim profilom (maturant), telefon na dotik.
import "../pomocniki/pilot-tece.js"; // pilot teče tudi po 31. 1. 2027 (nočni preizkus z navideznimi datumi)
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
test.after(() => chromium?.close());
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 240000 };
const quiet = { error() {}, warn() {}, info() {}, log() {} };

const store = openDb(":memory:");
const server = createApp(store, { accounts: true, scheduler: false, resendKey: "re_x", fetchFn: async () => ({ ok: true, status: 200, json: async () => ({ id: "e" }) }), log: quiet }).listen(0);
const base = `http://127.0.0.1:${server.address().port}`;
test.after(() => server.close());

let stevec = 0;
// Nov kontekst s polnoletnim članom pilota (potrjen e-naslov, lastni profil 4. letnik SŠ, matematika) na Učni poti.
async function clan(viewport) {
  const email = `clan${++stevec}@pilot.si`;
  const ctx = await chromium.newContext({ viewport, isMobile: true, hasTouch: true, locale: "sl-SI", timezoneId: "Europe/Ljubljana", serviceWorkers: "block" });
  const p = await ctx.newPage();
  const errors = [];
  p.on("pageerror", (e) => errors.push(e.message));
  const seen = [];
  p.on("request", (r) => r.url().endsWith("/pilot/seen") && seen.push(r.postData()));
  await p.goto(base + "/healthz");
  const post = (url, body) => p.evaluate(([u, b]) => fetch(u, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(b) }).then(async (r) => ({ status: r.status, body: await r.json().catch(() => null) })), [url, body]);
  const r = await post("/api/auth/register", { email, password: "geslo1234", accept_privacy: true, country: "SI", birth_date: "1990-01-15" });
  assert.equal(r.status, 201, JSON.stringify(r.body));
  store.db.prepare("UPDATE parents SET email_verified_at = datetime('now'), pilot_at = datetime('now') WHERE email = ?").run(email);
  const s = await post("/api/students", { name: "Maja", self: true, consent: true, settings: { interests: [], educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik", subject: "MAT" } });
  assert.equal(s.status, 201, JSON.stringify(s.body));
  const sid = s.body.id;
  await p.evaluate((id) => (localStorage.setItem("studentId", String(id)), localStorage.setItem("evklid.tour", "1")), sid);
  await odpri(p);
  return { ctx, p, sid, errors, seen };
}

// Odprtje aplikacije: Učna pot je izrisana in posnetek zadnjega zaslona (zagon) je zamenjan.
async function odpri(p, reload = false) {
  if (reload) await p.reload();
  else await p.goto(base + "/");
  await p.waitForSelector("#view-path #xp-card .hero", { timeout: 60000 });
  await p.waitForFunction(() => !document.querySelector("main[data-posnetek]") && !document.documentElement.hasAttribute("data-zacetek-pod"), null, { timeout: 15000 });
}

// Pogled (okno ali drsni pogled) se ne premika več (gladek pomik).
const mirno = (p) =>
  p.waitForFunction(
    () => {
      const v = document.querySelector("main.view:not([hidden])");
      const k = `${scrollY}|${v?.scrollTop}`;
      const ok = window.__mirno === k;
      window.__mirno = k;
      return ok;
    },
    null,
    { polling: 150, timeout: 5000 },
  );

const kartica = (p) =>
  p.evaluate(() => {
    const el = document.querySelector("#pot-preizkus");
    const hero = document.querySelector("#xp-card .hero button.primary");
    return { vidna: !!el && !el.hidden && el.getClientRects().length > 0, gumb: el?.querySelector("[data-pn-pot]")?.textContent.trim() || "", treningPoln: !!hero && getComputedStyle(hero).backgroundColor !== "rgba(0, 0, 0, 0)" };
  });

// Po »Začni preizkus«: gumb s fokusom je ves viden nad spodnjo vrstico (WCAG 2.4.11); naslov kartice preizkusa in začetek
// navodila sta vidna pod glavo in pasicami, kadar je kartica do gumba cela na zaslonu (pokončen telefon; na 360 × 740 s
// pasicama testnega okolja gre naslov nekaj px pod glavo, da je gumb ves viden).
async function navodiloVidno(p, ime, { naslov = true, navodilo = true } = {}) {
  await p.waitForSelector('#pn-quiz [data-pn="quiz-start"]');
  await mirno(p);
  const m = await p.evaluate(() => {
    const v = document.querySelector("#view-pilot").getBoundingClientRect();
    const tab = document.querySelector("#tabbar")?.getBoundingClientRect();
    const spodaj = tab && tab.height && tab.top < innerHeight ? tab.top : innerHeight;
    const h2 = document.querySelector("#pn-quiz .pn-head h2").getBoundingClientRect();
    const nav = document.querySelector("#pn-quiz .pn-head p").getBoundingClientRect();
    const tocka = document.elementFromPoint(nav.left + 4, nav.top + 6);
    const g = document.querySelector('#pn-quiz [data-pn="quiz-start"]').getBoundingClientRect();
    return {
      gumbPodGlavo: Math.round(g.top - v.top),
      gumbNadDnom: Math.round(spodaj - g.bottom),
      naslovPodGlavo: Math.round(h2.top - v.top),
      navodiloPodGlavo: Math.round(nav.top - v.top),
      navodiloNadDnom: Math.round(spodaj - (nav.top + 40)),
      navodiloNiPrekrito: !!tocka && document.querySelector("#pn-quiz .pn-head p").contains(tocka),
      fokus: document.activeElement?.dataset?.pn || document.activeElement?.tagName,
    };
  });
  assert.ok(m.gumbPodGlavo >= 0 && m.gumbNadDnom >= 0, `${ime}: »Začni preizkus« je ves nad spodnjo vrstico: ${JSON.stringify(m)}`);
  if (naslov) assert.ok(m.naslovPodGlavo >= 0, `${ime}: naslov kartice je viden: ${JSON.stringify(m)}`);
  if (navodilo) assert.ok(m.navodiloPodGlavo >= 0 && m.navodiloNadDnom >= 0 && m.navodiloNiPrekrito, `${ime}: navodilo »Reši jih sam …« je vidno: ${JSON.stringify(m)}`);
  assert.equal(m.fokus, "quiz-start", `${ime}: fokus na »Začni preizkus«`);
}

test("390 × 844: dotik ob listu in Nazaj obvestila ne zapreta za vedno; kartica »Preizkus znanja« na vrhu Učne poti, tudi po osvežitvi", opts, async () => {
  const { ctx, p, sid, errors, seen } = await clan({ width: 390, height: 844 });
  try {
    await p.waitForSelector("dialog#pilot-notice[open]", { timeout: 30000 });
    assert.match(await p.locator("#pilot-notice").textContent(), /Preizkus te čaka na vrhu Učne poti/, "obvestilo pove, kje preizkus čaka");
    // Dotik na zatemnjen del nad listom.
    const box = await p.locator("#pilot-notice .is-box").boundingBox();
    assert.ok(box.y > 60, `nad listom je zatemnjen del: ${JSON.stringify(box)}`);
    await p.touchscreen.tap(195, Math.round(box.y / 2));
    await p.waitForFunction(() => !document.querySelector("dialog#pilot-notice[open]"));
    await p.waitForTimeout(300);
    assert.deepEqual(seen, [], "dotik ob listu ne zapiše »videno«");
    let k = await kartica(p);
    assert.deepEqual(k, { vidna: true, gumb: "Začni preizkus", treningPoln: false }, "kartica na Učni poti, trening z obrobljenim gumbom");
    // Kartica je nad treningom (Danes).
    assert.ok(await p.evaluate(() => document.querySelector("#pot-preizkus").getBoundingClientRect().bottom <= document.querySelector("#xp-card").getBoundingClientRect().top), "kartica je nad treningom");

    // Osvežitev: kartica je takoj tu, obvestilo pride spet.
    await odpri(p, true);
    k = await kartica(p);
    assert.equal(k.vidna, true, "kartica po osvežitvi");
    assert.equal(k.gumb, "Začni preizkus");
    await p.waitForSelector("dialog#pilot-notice[open]", { timeout: 30000 });

    // Nazaj (telefon): obvestilo se zapre le za zdaj.
    await p.evaluate(() => history.back());
    await p.waitForFunction(() => !document.querySelector("dialog#pilot-notice[open]"));
    await p.waitForTimeout(300);
    assert.deepEqual(seen, [], "Nazaj ne zapiše »videno«");
    const st = await p.evaluate((id) => fetch(`/api/students/${id}/pilot`).then((r) => r.json()), sid);
    assert.equal(st.intro, true, "obvestilo pride ob naslednjem odprtju");
    assert.equal((await kartica(p)).vidna, true);

    // »Začni preizkus« na kartici: zaslon pilota, kartica preizkusa pod glavo.
    await p.locator("#pot-preizkus [data-pn-pot]").tap();
    await navodiloVidno(p, "kartica na Učni poti");
    // »←« in Nazaj vodita nazaj na Učno pot (od tam je član prišel), ne v Jaz.
    assert.equal((await p.locator("#view-pilot .me-back").textContent()).trim(), "Učna pot", "»←« nosi ime Učne poti");
    await p.evaluate(() => history.back());
    await p.waitForFunction(() => !document.querySelector("#view-path").hidden && document.querySelector("#view-me").hidden, null, { timeout: 5000 });
    // Iz Jaz: »←« vodi v Jaz.
    await p.evaluate(() => window.evklid.showView("me"));
    await p.evaluate(() => window.evklid.showView("pilot"));
    assert.equal((await p.locator("#view-pilot .me-back").textContent()).trim(), "Jaz");
    await p.locator("#view-pilot .me-back").click();
    await p.waitForFunction(() => !document.querySelector("#view-me").hidden);
    assert.deepEqual(errors, []);
  } finally {
    await ctx.close();
  }
});

// Najdaljša naloga preizkusa (content/pilot-preizkus/matura-mat.json, mesto 2) kot navadno besedilo.
const DOLGO =
  "Temperaturo v stopinjah Fahrenheita izračunamo po obrazcu F = 1,8 C + 32, kjer je C temperatura v stopinjah Celzija. Iz obrazca izrazi C in izračunaj, koliko stopinj Celzija je −22 °F.";
for (const viewport of [{ width: 360, height: 740 }, { width: 390, height: 844 }]) {
  const ime = `${viewport.width} × ${viewport.height}`;
  test(`${ime}: po »Začni preizkus« je gumb ves viden, navodilo pod glavo; tipkovnica na številkah z a/b, naloga, polje in »Tega še ne znam« nad njo`, opts, async () => {
    const { ctx, p, errors } = await clan(viewport);
    try {
      await p.waitForSelector("dialog#pilot-notice[open]", { timeout: 30000 });
      await p.locator('[data-pn-notice="go"]').tap();
      await navodiloVidno(p, `${ime}, obvestilo`, { naslov: viewport.width > 360 });
      await p.locator('#pn-quiz [data-pn="quiz-start"]').tap();
      await p.waitForSelector("#pn-quiz-in");
      // Najdaljša naloga preizkusa, polje ob spodnjem robu (kot ko učenec pomakne pogled do polja).
      await p.evaluate((besedilo) => {
        document.querySelector("#pn-quiz .task-text").textContent = besedilo;
        document.querySelector("#pn-quiz .pn-quiz-task").scrollIntoView({ block: "end" });
      }, DOLGO);
      await mirno(p);
      await p.locator("#pn-quiz-in").tap();
      await p.waitForSelector(".tk:not([hidden])");
      await p.waitForTimeout(400);
      await mirno(p);
      const m = await p.evaluate(() => {
        const tk = document.querySelector(".tk:not([hidden])").getBoundingClientRect().top;
        const v = document.querySelector("#view-pilot").getBoundingClientRect().top;
        const r = (s) => document.querySelector(s).getBoundingClientRect();
        const besedilo = r("#pn-quiz .task-text");
        return {
          plast: document.querySelector(".tk .tk-tab.on")?.textContent,
          ab: [...document.querySelectorAll(".tk .tk-k")].some((x) => x.textContent.trim() === "a/b"),
          oddaj: document.querySelector(".tk .tk-k.go")?.textContent.trim(),
          besediloPodGlavo: Math.round(besedilo.top - v),
          besediloNadTipkovnico: Math.round(tk - besedilo.bottom),
          poljeNadTipkovnico: Math.round(tk - r("#pn-quiz-in").bottom),
          neZnamNadTipkovnico: Math.round(tk - r('#pn-quiz [data-pn="quiz-skip"]').bottom),
        };
      });
      assert.deepEqual([m.plast, m.ab, m.oddaj], ["123", true, "Oddaj"], `${ime}: številke z a/b, Enter odda: ${JSON.stringify(m)}`);
      assert.ok(m.besediloPodGlavo >= 0 && m.besediloNadTipkovnico >= 0 && m.poljeNadTipkovnico >= 0 && m.neZnamNadTipkovnico >= 0, `${ime}: naloga, polje in »Tega še ne znam« nad tipkovnico: ${JSON.stringify(m)}`);
      assert.deepEqual(errors, []);
    } finally {
      await ctx.close();
    }
  });
}

test("844 × 390 (ležeč telefon): po »Začni preizkus« v obvestilu je gumb s fokusom ves nad spodnjo vrstico", opts, async () => {
  const { ctx, p, errors } = await clan({ width: 844, height: 390 });
  try {
    await p.waitForSelector("dialog#pilot-notice[open]", { timeout: 30000 });
    await p.locator('[data-pn-notice="go"]').tap();
    await navodiloVidno(p, "844 × 390, obvestilo", { naslov: false, navodilo: false });
    assert.deepEqual(errors, []);
  } finally {
    await ctx.close();
  }
});

test("390 × 844: začetek preizkusa s kartice zapiše uvodno obvestilo kot videno (j 2. 12.); po osvežitvi ga ni, kartica pravi »Nadaljuj«, vpis ostane", opts, async () => {
  const { ctx, p, errors, seen } = await clan({ width: 390, height: 844 });
  const naloga = (n) => p.waitForFunction((n) => document.querySelector("#pn-quiz .pn-quiz-task p")?.textContent === `Naloga ${n} od 12`, n);
  try {
    await p.waitForSelector("dialog#pilot-notice[open]", { timeout: 30000 });
    const box = await p.locator("#pilot-notice .is-box").boundingBox();
    await p.touchscreen.tap(195, Math.round(box.y / 2));
    await p.waitForFunction(() => !document.querySelector("dialog#pilot-notice[open]"));
    await p.locator("#pot-preizkus [data-pn-pot]").tap();
    await p.locator('#pn-quiz [data-pn="quiz-start"]').tap();
    for (let i = 1; i <= 2; i++) {
      await naloga(i);
      await p.locator('#pn-quiz [data-pn="quiz-skip"]').click();
    }
    await naloga(3);
    // Dotik ob listu ni zapisal ničesar, začetek preizkusa pa obvestilo zapiše kot videno (j 2. 12. 2026).
    for (let i = 0; i < 30 && !seen.length; i++) await p.waitForTimeout(100);
    assert.deepEqual(seen.map((x) => JSON.parse(x)), [{ what: "intro" }], "začetek preizkusa zapiše uvodno obvestilo kot videno");

    // Osvežitev brez dotika: obvestila ni več, kartica na Učni poti pravi »Nadaljuj«.
    await odpri(p, true);
    await p.waitForTimeout(3000);
    assert.equal(await p.locator("dialog#pilot-notice[open]").count(), 0, "obvestilo po začetku preizkusa ne pride več");
    assert.equal((await kartica(p)).gumb, "Nadaljuj preizkus · 3 od 12");

    // Osvežitev in takoj »Nadaljuj« na kartici, vpis v polje: obvestilo se ne odpre čez nalogo.
    await odpri(p, true);
    await p.locator("#pot-preizkus [data-pn-pot]").tap();
    await naloga(3);
    await p.locator("#pn-quiz-in").tap();
    await p.keyboard.type("12");
    await p.waitForTimeout(2500);
    const r = await p.evaluate(() => ({ obvestilo: !!document.querySelector("dialog#pilot-notice[open]"), vpis: document.querySelector("#pn-quiz-in")?.value }));
    assert.deepEqual(r, { obvestilo: false, vpis: "12" });
    // Tudi po vrnitvi na Učno pot ne pride več na tem nalaganju (zaslon pilota je član že odprl).
    await p.evaluate(() => window.evklid.showView("path"));
    await p.waitForFunction(() => !document.querySelector("#view-path").hidden);
    await p.waitForTimeout(1500);
    assert.equal(await p.locator("dialog#pilot-notice[open]").count(), 0);
    assert.equal(seen.length, 1, "nič drugega ni zapisano kot »videno«");
    assert.deepEqual(errors, []);
  } finally {
    await ctx.close();
  }
});

test("390 × 844: osvežitev sredi preizkusa → »Nadaljuj preizkus · 3 od 12«; po zadnjem odgovoru kartica ostane na vrhu z »Na učno pot«, na Učni poti je ni več", opts, async () => {
  const { ctx, p, errors, seen } = await clan({ width: 390, height: 844 });
  const naloga = (n) => p.waitForFunction((n) => document.querySelector("#pn-quiz .pn-quiz-task p")?.textContent === `Naloga ${n} od 12`, n);
  try {
    // »Pozneje« ostane kot prej (obvestilo se ne vrne), kartica na Učni poti pa ostane.
    await p.waitForSelector("dialog#pilot-notice[open]", { timeout: 30000 });
    await p.locator('[data-pn-notice="later"]').tap();
    await p.waitForFunction(() => !document.querySelector("dialog#pilot-notice[open]"));
    assert.equal((await kartica(p)).gumb, "Začni preizkus");
    for (let i = 0; i < 20 && !seen.length; i++) await p.waitForTimeout(100);
    assert.equal(seen.length, 1, "»Pozneje« zapiše »videno«");

    await p.locator("#pot-preizkus [data-pn-pot]").tap();
    await p.waitForSelector('#pn-quiz [data-pn="quiz-start"]');
    await p.locator('#pn-quiz [data-pn="quiz-start"]').tap();
    for (let i = 1; i <= 2; i++) {
      await naloga(i);
      await p.locator('#pn-quiz [data-pn="quiz-skip"]').click();
    }
    await naloga(3);

    // Osvežitev sredi preizkusa: Učna pot s kartico »Nadaljuj«, dotik odpre naslednjo nalogo.
    await odpri(p, true);
    const k = await kartica(p);
    assert.deepEqual(k, { vidna: true, gumb: "Nadaljuj preizkus · 3 od 12", treningPoln: false });
    await p.locator("#pot-preizkus [data-pn-pot]").tap();
    await naloga(3);
    await mirno(p);
    assert.ok(await p.evaluate(() => document.querySelector("#pn-quiz").getBoundingClientRect().top >= document.querySelector("#view-pilot").getBoundingClientRect().top), "kartica preizkusa je pod glavo");

    for (let i = 3; i <= 12; i++) {
      await naloga(i);
      await p.locator('#pn-quiz [data-pn="quiz-skip"]').click();
    }
    await p.waitForSelector("#pn-quiz-help-no");
    await p.locator("#pn-quiz-help-no").click();
    await p.waitForSelector('#pn-quiz [data-pn="to-path"]');
    const r = await p.evaluate(() => ({
      prva: document.querySelector("#view-pilot .pn-body > section")?.id,
      gumb: document.querySelector('#pn-quiz [data-pn="to-path"]').textContent.trim(),
      poln: document.querySelector('#pn-quiz [data-pn="to-path"]').classList.contains("primary"),
    }));
    assert.deepEqual(r, { prva: "pn-quiz", gumb: "Na učno pot", poln: true }, "rezultat ostane na vrhu z glavnim gumbom");
    await p.locator('#pn-quiz [data-pn="to-path"]').tap();
    await p.waitForFunction(() => !document.querySelector("#view-path").hidden);
    assert.deepEqual(await kartica(p), { vidna: false, gumb: "", treningPoln: true }, "na Učni poti ni več kartice, trening je spet glavni");
    // Novo odprtje zaslona pilota: kartica preizkusa gre na svoje mesto (zadnja), brez gumba »Na učno pot«.
    await p.evaluate(() => window.evklid.showView("pilot"));
    await p.waitForFunction(() => document.querySelector("#view-pilot .pn-body > section:last-child")?.id === "pn-quiz");
    assert.equal(await p.locator('[data-pn="to-path"]').count(), 0);
    assert.deepEqual(errors, []);
  } finally {
    await ctx.close();
  }
});

test("AUDIT-304: drugega preizkusa ne bo (dostop se konča prej): obvestilo in kartica ne obljubita ponovitve čez 14 dni", opts, async () => {
  const { ctx, p, errors } = await clan({ width: 390, height: 844 });
  const prej = process.env.EVKLID_PILOT_DO;
  try {
    await p.waitForSelector("dialog#pilot-notice[open]", { timeout: 30000 });
    assert.match(await p.locator("#pilot-notice").textContent(), /čez 14 dni/, "drugi preizkus bo: besedilo kot prej");
    process.env.EVKLID_PILOT_DO = new Date(Date.now() + 5 * 86_400_000).toISOString().slice(0, 10); // pilot se konča čez 5 dni
    await odpri(p, true);
    await p.waitForSelector("dialog#pilot-notice[open]", { timeout: 30000 });
    const obvestilo = await p.locator("#pilot-notice").textContent();
    assert.match(obvestilo, /Pokaže, kaj že znaš/);
    assert.doesNotMatch(obvestilo, /14 dni/);
    await p.locator('[data-pn-notice="go"]').tap();
    await p.waitForSelector('#pn-quiz [data-pn="quiz-start"]');
    const besedilo = await p.locator("#pn-quiz").textContent();
    assert.match(besedilo, /Drugega preizkusa ne bo/);
    assert.doesNotMatch(besedilo, /14 dni/);
    assert.deepEqual(errors, []);
  } finally {
    process.env.EVKLID_PILOT_DO = prej;
    await ctx.close();
  }
});
