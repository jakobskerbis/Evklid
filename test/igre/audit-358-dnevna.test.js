// AUDIT-358: pri uganki o ostanku so vtipkane števke vidne; »Začni« po polnoči (UTC) pokaže uganko novega dne.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";
import { puzzleFor, dayKey } from "../../public/games/daily.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
test.after(() => chromium?.close());
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 120000 };

// Dva zaporedna dneva: prvi s piramido ali enačbo z okvirčkom, drugi z uganko o ostanku.
function days() {
  for (let i = 0; i < 400; i++) {
    const d = new Date(Date.UTC(2026, 0, 1 + i));
    const next = dayKey(new Date(Date.UTC(2026, 0, 2 + i)));
    if (puzzleFor(next, "hard").kind === "mod") return [dayKey(d), next];
  }
}

// Pogled uganke z lažnim strežnikom: ob odprtju je dan `before`, »Začni« pa odgovori z dnem `after`.
// started: uganka je ob odprtju že začeta.
async function view(before, after, started, run) {
  const store = openDb(":memory:");
  const server = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await chromium.newContext({ viewport: { width: 390, height: 844 }, locale: "sl-SI", serviceWorkers: "block" });
  try {
    const p = await ctx.newPage();
    const napake = [];
    p.on("pageerror", (e) => napake.push(e.message));
    await p.goto(base + "/healthz");
    await p.evaluate(
      async ([before, after, begun]) => {
        let today = before;
        let started = begun;
        const none = { started: false, done: false, solved: false, hints: 0, wrong: 0 };
        const api = async (url) => {
          if (url.endsWith("/start")) {
            today = after;
            started = true;
            return { day: today, ...none, started: true, elapsed: 0 };
          }
          const st = started ? { ...none, started: true, elapsed: 1000 } : none;
          return { day: today, status: { easy: none, medium: none, hard: st }, streak: { days: 0 }, board: null };
        };
        const root = document.createElement("div");
        document.body.replaceChildren(root);
        const { openDaily } = await import("/games/daily-view.js");
        openDaily(root, { api, student: { id: 1 }, level: "hard", t: (k) => k, lang: "sl", onClose() {}, suggested: "hard" });
      },
      [before, after, started],
    );
    await run(p);
    assert.deepEqual(napake, []);
  } finally {
    await ctx.close();
    server.close();
  }
}

test("AUDIT-358: pri uganki o ostanku so vtipkane števke vidne", opts, async () => {
  const [, day] = days();
  await view(day, day, true, async (p) => {
    await p.locator(".gm-dz-eq").waitFor({ timeout: 10000 });
    await p.keyboard.type("42");
    const shown = p.locator(".gm-dz-input");
    await shown.waitFor({ timeout: 5000 });
    assert.match(await shown.textContent(), /42/);
  });
});

test("AUDIT-358: »Začni« po polnoči (UTC) pokaže uganko novega dne", opts, async () => {
  const [before, after] = days();
  await view(before, after, false, async (p) => {
    await p.click('[data-act="start"]');
    const eq = puzzleFor(after, "hard").show.text.replace(/\s+/g, "");
    await p.waitForFunction((x) => document.querySelector(".gm-dz-eq")?.textContent.replace(/\s+/g, "") === x, eq, { timeout: 10000 });
  });
});
