// Urejanje testa v urniku: sklopi starega predmeta ne ostanejo (AUDIT-359); »Shrani« med nalaganjem sklopov ali ob
// izpadu shrani vnos in ne izbriše izbranih sklopov (AUDIT-360).
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";
import { nowParts } from "../../server/orodja/schedule.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 120000 };
test.after(() => chromium?.close());

async function zUrnikom(fn) {
  const server = createApp(openDb(":memory:"), { scheduler: false, log: { error() {}, warn() {}, info() {} } }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const req = (p, method = "GET", body) => fetch(base + p, { method, headers: { "content-type": "application/json" }, body: body && JSON.stringify(body) }).then((r) => r.json());
  const ctx = await chromium.newContext({ viewport: { width: 1000, height: 800 }, serviceWorkers: "block", locale: "sl-SI" });
  try {
    const { id } = await req("/api/students", "POST", { name: "Eva", settings: { curriculum_level: "8. razred" } });
    const date = new Date(Date.parse(`${nowParts().date}T12:00:00Z`) + 5 * 86400000).toISOString().slice(0, 10);
    await req(`/api/students/${id}/schedule`, "PUT", { events: [{ date, kind: "test", name: "Test – Matematika", subject_name: "Matematika", units: [1] }] });
    const p = await ctx.newPage();
    p.setDefaultTimeout(20000);
    const errors = [];
    p.on("pageerror", (e) => errors.push(e.message));
    await p.addInitScript((sid) => (localStorage.setItem("studentId", String(sid)), localStorage.setItem("evklid.tour", "1")), id);
    const odpri = async () => {
      await p.goto(base + "/");
      await p.waitForSelector("#view-path #xp-card .hero", { timeout: 60000 });
      await p.evaluate(() => window.evklid.showView("schedule"));
      await p.click("#view-schedule [data-event]");
      await p.waitForSelector("#sch-event-form");
    };
    const shrani = async (opomba) => {
      await p.fill('#sch-event-form [name="note"]', opomba);
      const odziv = p.waitForResponse((r) => r.request().method() === "PUT", { timeout: 10000 });
      await p.click("#sch-event-form button.primary");
      await odziv;
      return (await req(`/api/students/${id}/schedule`)).schedule;
    };
    await fn({ p, odpri, shrani });
    assert.deepEqual(errors, []);
  } finally {
    await ctx.close();
    server.close();
  }
}

test("AUDIT-359: ko testu spremeniš predmet, se sklopi starega predmeta ne shranijo", opts, async () => {
  await zUrnikom(async ({ p, odpri, shrani }) => {
    await odpri();
    await p.waitForSelector('#sch-event-form input[name="unit"]:checked');
    await p.fill('#sch-event-form [name="subject"]', "Fizika");
    const s = await shrani("nov predmet");
    assert.deepEqual(s.events[0].units, []);
    assert.equal(s.testPlan.subject, "FIZ");
  });
});

test("AUDIT-359: popravljeno ime istega predmeta ohrani na novo izbrane sklope", opts, async () => {
  await zUrnikom(async ({ p, odpri, shrani }) => {
    await odpri();
    await p.waitForSelector('#sch-event-form input[name="unit"]:checked');
    await p.uncheck('#sch-event-form input[name="unit"]:checked');
    const nov = await p.evaluate(() => [...document.querySelectorAll('#sch-event-form input[name="unit"]')].map((x) => x.value).find((v) => v !== "1"));
    await p.check(`#sch-event-form input[name="unit"][value="${nov}"]`);
    await p.fill('#sch-event-form [name="subject"]', "Matematika 8");
    const s = await shrani("isto, drugo ime");
    assert.deepEqual(s.events[0].units, [Number(nov)]);
    assert.deepEqual(s.testPlan.units, [Number(nov)]);
    assert.equal("units_path" in s.events[0], false, "pomožno polje se ne shrani");
  });
});

test("AUDIT-360: »Shrani« pred koncem nalaganja sklopov shrani vnos in ohrani sklope", opts, async () => {
  await zUrnikom(async ({ p, odpri, shrani }) => {
    let spusti;
    const caka = new Promise((ok) => (spusti = ok));
    await p.route("**/path?key=*", async (r) => (await caka, r.continue().catch(() => {})));
    await odpri();
    try {
      const s = await shrani("med nalaganjem");
      assert.equal(s.events[0].note, "med nalaganjem");
      assert.deepEqual(s.events[0].units, [1]);
    } finally {
      spusti();
    }
  });
});

test("AUDIT-360: ko sklopov ni mogoče naložiti, shranjevanje ne izbriše izbranih", opts, async () => {
  await zUrnikom(async ({ p, odpri, shrani }) => {
    await p.route("**/path?key=*", (r) => r.fulfill({ status: 503, contentType: "application/json", body: "{}" }));
    await odpri();
    await p.waitForLoadState("networkidle");
    const s = await shrani("ob izpadu");
    assert.equal(s.events[0].note, "ob izpadu");
    assert.deepEqual(s.events[0].units, [1]);
  });
});
