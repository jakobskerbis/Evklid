// Naloga v Vadnici na telefonu (docs/NACRT-UX-UI.md, UX-121, 125–130, 133, 134, 142, 154, 155, 157): iz klepeta in
// lekcije se učenec vrne na isto nalogo z istim vnosom, napake imajo »Poskusi znova«, poskusni izpit pove »Oddaj«.
import test from "node:test";
import assert from "node:assert/strict";
import { chromium, opts, streznik, racunZame, stran, zavihek } from "../pomocniki/maturant-splet-pomoc.js";

const srv = chromium ? streznik() : null;
const NAPAKA = { status: 503, contentType: "application/json", body: '{"error":"Preizkus napake."}' };

async function naUcniPoti(email) {
  const racun = await racunZame(srv, email);
  const s = await stran(srv.base, racun);
  s.p.setDefaultTimeout(15000);
  await s.p.goto(srv.base + "/");
  await s.p.waitForSelector("#xp-card [data-danes-topic]", { state: "attached" });
  return s;
}
const dom = (p, sel) => p.evaluate((s) => document.querySelector(s).click(), sel);
const odgovor = (id) => JSON.parse(srv.store.db.prepare("SELECT payload FROM tasks WHERE id = ?").get(id).payload).answer;
const pravilen = (id) => {
  const a = odgovor(id);
  return a.type === "fraction" ? `${a.num}/${a.den}` : a.type === "coefficients" ? a.values.join(", ") : `${String(a.value).replace(".", ",")}${a.unit ? ` ${a.unit}` : ""}`;
};
const naloga = (p) => p.evaluate(() => Number(document.querySelector("#practice .card.task").dataset.taskId));
const vpis = (p) => p.evaluate(() => document.querySelector("#answer").value);
const vidna = (p) => p.waitForFunction(() => {
  const r = document.querySelector("#practice").getBoundingClientRect();
  return r.top > -20 && r.top < innerHeight / 2;
});

// Od testa predznanja do naloge z vpisom (ne izbiro).
async function doNaloge(p, zVpisom = true) {
  await dom(p, "#xp-card [data-danes-topic]");
  await p.waitForSelector("#practice .pretest-head", { state: "attached" });
  for (let i = 0; i < 5 && (await p.locator("#p-skip").count()); i++) {
    const prej = await naloga(p);
    await dom(p, "#p-skip");
    await p.waitForFunction((n) => document.querySelector("#pt-practice") || (document.querySelector("#p-skip") && Number(document.querySelector("#practice .card.task").dataset.taskId) !== n), prej);
  }
  await p.waitForSelector("#pt-practice", { state: "attached" });
  await dom(p, "#pt-practice");
  for (let i = 0; i < 12; i++) {
    await p.waitForSelector("#practice :is(#ex-next, #answer, .choice)", { state: "attached" });
    if (await p.locator(zVpisom ? "#answer" : ".choice").count()) return;
    const prej = await p.evaluate(() => document.querySelector("#practice").innerHTML);
    await p.evaluate(() => (document.querySelector("#ex-next") || document.querySelector("#t-practice")).click());
    await p.waitForFunction((h) => document.querySelector("#practice").innerHTML !== h, prej);
  }
  assert.fail("ni naloge z vpisom");
}
const vpisi = (p, v) => p.evaluate((x) => {
  const a = document.querySelector("#answer");
  a.value = x;
  a.dispatchEvent(new Event("input", { bubbles: true }));
}, v);
const oddaj = (p) => p.evaluate(() => document.querySelector("#practice form").requestSubmit());

test("»Vadi« pokaže test predznanja, »Vadi naloge« ga ne opusti (UX-129, UX-142)", opts, async () => {
  const { ctx, p } = await naUcniPoti("vadi@test.si");
  try {
    await dom(p, "#xp-card [data-danes-topic]");
    await p.waitForSelector("#practice .pretest-head", { state: "attached" });
    await vidna(p);
    const id = await naloga(p);
    await p.evaluate(() => (document.querySelector("#view-topic").scrollTop = 0));
    await dom(p, "#t-practice");
    await vidna(p);
    assert.equal(await naloga(p), id, "ista naloga testa");
    assert.equal(await p.locator("#practice .pretest-head").count(), 1);
    assert.deepEqual(p.napake, []);
  } finally {
    await ctx.close();
  }
});

test("klepet in lekcija iz naloge: ← in Nazaj vrneta na isto nalogo z vnosom in namigom (UX-121, UX-128)", opts, async () => {
  const { ctx, p } = await naUcniPoti("vrnitev@test.si");
  try {
    await doNaloge(p);
    const id = await naloga(p);
    const tema = await p.locator("#topic-content h1").textContent();
    const enako = async (kje) => {
      await p.waitForSelector("#view-topic:not([hidden])");
      assert.equal(await naloga(p), id, `${kje}: ista naloga`);
      assert.equal(await vpis(p), "987", `${kje}: vnos`);
    };
    await vpisi(p, "987");
    await oddaj(p);
    await p.waitForSelector("#fb-help", { state: "attached" });
    for (const nazaj of ["#chat-back", "#chat-return", null]) {
      await dom(p, "#fb-help");
      await p.waitForSelector("#view-chat:not([hidden])");
      await p.waitForFunction((x) => document.querySelector("#chat-return")?.textContent.includes(x), tema);
      if (nazaj) await dom(p, nazaj);
      else await p.goBack();
      await enako(`klepet ${nazaj || "Nazaj"}`);
      await p.waitForFunction(() => document.querySelector("#fb-help") && !document.querySelector("#fb-help").disabled);
    }
    for (const nazaj of ["#tb-back", null]) {
      await dom(p, "#t-lesson");
      await p.waitForSelector("#view-uci:not([hidden]) .tb-main .tb-title", { state: "attached" });
      await p.waitForFunction(() => document.querySelector(".tb-goals, .tb-tools"));
      assert.equal((await p.locator("#tb-back").textContent()).trim(), tema.trim(), "gumb ← nosi ime teme");
      if (nazaj) await dom(p, nazaj);
      else await p.goBack();
      await enako(`lekcija ${nazaj || "Nazaj"}`);
    }
    // Klepet iz lekcije: vrnitev pokaže lekcijo na istem mestu (pomika se #view-textbook, ne okno).
    await dom(p, "#t-lesson");
    await p.waitForSelector("#view-uci:not([hidden]) .tb-main :is(#tb-ask, #tb-ask-topic, [data-step])", { state: "attached" });
    for (let i = 0; i < 40 && !(await p.locator("#tb-ask, #tb-ask-topic").count()); i++) await dom(p, "#tb-next");
    const vrh = () => p.evaluate(() => document.querySelector("#view-textbook").scrollTop);
    // Lekcija po »Naprej« še kratek čas sama pomika pogled na začetek koraka: počakamo, da ostane pomaknjena 300 ms.
    await p.waitForFunction(() => {
      const v = document.querySelector("#view-textbook");
      if (v.scrollTop <= 50) (v.scrollTop = 1e6), (window.odKdaj = performance.now());
      return v.scrollTop > 50 && performance.now() - window.odKdaj > 300;
    });
    const prej = await vrh();
    assert.ok(prej > 50, `lekcija se pomika (${prej})`);
    const vrnitev = async (kdaj) => {
      await p.evaluate(() => document.querySelector("#tb-ask, #tb-ask-topic").click());
      await p.waitForSelector("#view-chat:not([hidden]) #chat-return:not([hidden])");
      await dom(p, "#chat-return");
      await p.waitForSelector("#view-uci:not([hidden]) #view-textbook");
      await p.waitForFunction((x) => Math.abs(document.querySelector("#view-textbook").scrollTop - x) < 5, prej, { timeout: 5000 }).catch(() => {});
      assert.ok(Math.abs((await vrh()) - prej) < 5, `isto mesto v lekciji (${kdaj}): ${prej} -> ${await vrh()}`);
    };
    await vrnitev("prvič");
    await vrnitev("drugič, brez pomika vmes");
    // Lekcija, odprta na novo, se začne na vrhu.
    await dom(p, "#tb-back");
    await p.waitForSelector("#view-topic:not([hidden])");
    await dom(p, "#t-lesson");
    await p.waitForSelector("#view-uci:not([hidden]) .tb-main :is(#tb-ask, #tb-ask-topic, [data-step])", { state: "attached" });
    await p.waitForTimeout(400);
    assert.equal(await vrh(), 0, "nova lekcija na vrhu");
    assert.deepEqual(p.napake, []);
  } finally {
    await ctx.close();
  }
});

test("napačen odgovor in napake: namig ostane enkrat, »Poskusi znova« povsod (UX-127, 130, 133, 134)", opts, async () => {
  const { ctx, p } = await naUcniPoti("napake@test.si");
  try {
    await doNaloge(p);
    const id = await naloga(p);
    while (await p.locator("#hint-btn").count()) {
      const n = await p.locator("#hint-box > *").count();
      await dom(p, "#hint-btn");
      await p.waitForFunction((x) => document.querySelectorAll("#hint-box > *").length > x, n);
    }
    // Preverjanje ne uspe: sporočilo je vidno, tipkovnica zaprta, »Poskusi znova« pošlje isti odgovor.
    await p.route("**/answer", (r) => r.fulfill(NAPAKA));
    await vpisi(p, "987");
    await oddaj(p);
    await p.waitForSelector("#feedback .nalozi-napaka button");
    assert.equal(await p.locator("body.tk-open").count(), 0, "tipkovnica ne prekriva napake");
    await p.waitForFunction(() => {
      const r = document.querySelector("#feedback .nalozi-napaka button").getBoundingClientRect();
      return r.top >= 0 && r.bottom <= innerHeight;
    });
    await p.unroute("**/answer");
    await dom(p, "#feedback .nalozi-napaka button");
    await p.waitForSelector("#fb-retry", { state: "attached" });
    const namigi = () => p.evaluate(() => [...document.querySelectorAll("#hint-box .fb.hint > div, #feedback .fb.hint > div")].map((x) => { const k = x.cloneNode(true); k.querySelector("b")?.remove(); return k.textContent.replace(/\s+/g, " ").trim(); }));
    const n = await namigi();
    assert.equal(new Set(n).size, n.length, `namig se ponovi: ${n.join(" | ")}`);
    await dom(p, "#fb-retry");
    assert.equal(await p.locator("#feedback .fb.bad").count(), 0);
    assert.deepEqual(await namigi(), n, "namigi ostanejo");
    assert.equal(await p.evaluate(() => document.activeElement.id), "answer");
    // Pravilen odgovor, nato naslednja naloga ne pride: rešena naloga ostane, gumb pod njo.
    await p.route("**/practice/next", (r) => r.fulfill(NAPAKA));
    await vpisi(p, pravilen(id));
    await oddaj(p);
    await p.waitForSelector("#fb-next", { state: "attached" });
    await dom(p, "#fb-next");
    await p.waitForSelector("#practice > .nalozi-napaka button", { state: "attached" });
    assert.equal(await naloga(p), id, "rešena naloga ostane");
    assert.equal(await p.evaluate(() => document.querySelector("#fb-next").disabled), false);
    await p.unroute("**/practice/next");
    await dom(p, "#practice > .nalozi-napaka button");
    await p.waitForFunction((n) => { const c = document.querySelector("#practice .card.task"); return c && Number(c.dataset.taskId) !== n; }, id);
    assert.equal(await p.locator(".nalozi-napaka").count(), 0);
    assert.deepEqual(p.napake, []);
  } finally {
    await ctx.close();
  }
});

test("Matura brez povezave in poskusni izpit: »Poskusi znova«, »Oddaj«, en števec, brez obvestila čez nalogo (UX-134, 154, 155)", opts, async () => {
  const { ctx, p } = await naUcniPoti("izpit@test.si");
  try {
    await p.route("**/exams*", (r) => r.fulfill(NAPAKA));
    await zavihek(p, "exams");
    await p.waitForSelector("#exams-content .nalozi-napaka button");
    await p.unroute("**/exams*");
    await dom(p, "#exams-content .nalozi-napaka button");
    await p.waitForSelector("#exams-content [data-comp-contest]", { state: "attached" });
    await dom(p, "#exams-content [data-comp-contest]");
    await p.waitForSelector("#practice .contest-bar");
    const stevci = () => p.evaluate(() => document.querySelector("#practice").innerText.match(/\d+ \/ \d+/g).length);
    assert.equal(await stevci(), 1, "števec je en sam");
    const id = await naloga(p);
    if (await p.locator("#answer").count()) {
      assert.equal(await p.locator("#practice form button.primary").textContent(), "Oddaj");
      await vpisi(p, pravilen(id));
      await oddaj(p);
    } else await dom(p, ".choice");
    await p.waitForFunction((n) => Number(document.querySelector("#practice .card.task")?.dataset.taskId) !== n, id);
    assert.match(await p.locator(".contest-bar [role=status]").textContent(), /shranjen/);
    assert.equal(await p.evaluate(() => /Odgovor je shranjen/.test(document.querySelector("#toast")?.textContent || "")), false);
    assert.deepEqual(p.napake, []);
  } finally {
    await ctx.close();
  }
});

test("Priprava na test: prvi korak ima pot nazaj na Učno pot (UX-125)", opts, async () => {
  const { ctx, p } = await naUcniPoti("priprava@test.si");
  try {
    await dom(p, '#modebar [data-mode="test"]');
    await p.waitForSelector("#pr-test", { state: "attached" });
    await p.click("[data-pr-nazaj]");
    await p.waitForSelector("#view-path:not([hidden])");
    assert.deepEqual(p.napake, []);
  } finally {
    await ctx.close();
  }
});

test.after(async () => {
  await chromium?.close();
  srv?.close();
});

test("strežnik ne odgovori: napaka z gumbom, ne naloga brez povezave; tudi ob vnaprej prenesenem GET (UX-132)", opts, async () => {
  const { ctx, p } = await naUcniPoti("visi@test.si");
  try {
    for (const [mod, iz, v] of [["naloga-ux", "CAKAJ_MS = 30000", "CAKAJ_MS = 1500"], ["kliki", "rok: 10_000", "rok: 800"]])
      await p.route(`**/${mod}.js*`, async (r) => {
        const res = await r.fetch();
        const js = await res.text();
        assert.ok(js.includes(iz), `${mod}: ${iz}`);
        await r.fulfill({ response: res, body: js.replace(iz, v) });
      });
    await p.reload();
    await p.waitForSelector("#xp-card [data-danes-topic]", { state: "attached" });
    await p.waitForFunction(() => Object.keys(localStorage).some((k) => k.startsWith("evklid.offline.pack")));
    await doNaloge(p);
    const id = await naloga(p);
    await p.route("**/practice/next", () => {}); // nikoli ne odgovori
    await vpisi(p, pravilen(id));
    await oddaj(p);
    await p.waitForSelector("#fb-next", { state: "attached" });
    await dom(p, "#fb-next");
    await p.waitForSelector("#practice > .nalozi-napaka button", { state: "attached" });
    assert.equal(await naloga(p), id, "brez naloge iz paketa brez povezave");
    await p.unroute("**/practice/next");
    await dom(p, "#practice > .nalozi-napaka button");
    await p.waitForFunction((n) => Number(document.querySelector("#practice .card.task")?.dataset.taskId) !== n, id);
    assert.ok((await naloga(p)) > id, "naloga s strežnika");
  } finally {
    await ctx.close();
  }
});
