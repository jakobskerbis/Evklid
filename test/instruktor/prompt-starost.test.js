// Polnoletni učenci v promptu (j, 1. 12. 2026, pilot s polnoletnimi kandidati za maturo): vrstica »Starost« v
// Aktivnih nastavitvah, polnoleten samo, ko je to iz datuma rojstva gotovo (accounts.ageOfStudent). Pravilo v stiski:
// polnoletni na Samarijan (116 123), ne na TOM telefon za otroke in mladostnike; mladoletni in neznani kot doslej.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { buildSystemPrompt, systemBlocks } from "../../server/instruktor/prompt.js";

const META = '\n<<META subject=MAT topic="-" error=0 mode=A flag=none>>';
const YEAR = new Date().getFullYear();
const settings = { subject: "MAT", educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik OR", track: "REGULAR", solving_mode: "A" };

test("prompt: vrstica Starost je v delu za učenca, stalni del je za vse enak", () => {
  const adult = buildSystemPrompt({ settings, adult: true });
  const other = buildSystemPrompt({ settings });
  assert.match(adult, /^- Starost: polnoleten \(18 let ali več\)$/m);
  assert.match(other, /^- Starost: mladoleten ali ni znana$/m);
  assert.doesNotMatch(adult, /\{student_age\}/);
  const [a, b] = [systemBlocks(adult), systemBlocks(other)];
  assert.equal(a[0].text, b[0].text, "predpomnjeni stalni del se ne spremeni s starostjo");
  assert.notEqual(a[1].text, b[1].text);
});

test("prompt: v stiski polnoletni na Samarijan, mladoletni na TOM telefon", () => {
  const stat = systemBlocks(buildSystemPrompt({ settings }))[0].text;
  const rule = stat.split("\n").find((l) => l.includes("TOM telefon"));
  assert.ok(rule, "pravilo v stiski");
  assert.match(rule, /TOM telefon za otroke in mladostnike \(116 111\)/);
  assert.match(rule, /polnoletnega učenca \(»Starost: polnoleten«[^)]*\) in študente na Zaupni telefon Samarijan \(116 123\)/);
  assert.match(rule, /TOM telefona polnoletnemu ne navajaj/);
  assert.match(rule, /112/);
  assert.match(stat, /odraslim, ki se pripravljajo na maturo/);
});

async function withApp(fn) {
  const store = openDb(":memory:");
  const mails = [];
  const systems = [];
  const fetchFn = async (url, init = {}) => {
    if (new URL(url).host === "api.resend.com") mails.push(JSON.parse(init.body));
    return { ok: true, status: 200, json: async () => ({ id: "x" }) };
  };
  const app = createApp(store, {
    accounts: true,
    scheduler: false,
    resendKey: "re_x",
    fetchFn,
    log: { error() {}, info() {}, warn() {} },
    streamFn: async (args) => {
      systems.push((Array.isArray(args.system) ? args.system.map((b) => b.text).join("\n") : String(args.system || "")));
      args.onText?.("ok");
      return { text: "ok" + META, stopReason: "end_turn" };
    },
  });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const client = () => {
    const jar = {};
    return async (p, opts = {}) => {
      const res = await fetch(base + p, {
        method: opts.method || "GET",
        redirect: "manual",
        headers: { "Content-Type": "application/json", cookie: Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ") },
        body: opts.body ? JSON.stringify(opts.body) : undefined,
      });
      for (const c of res.headers.getSetCookie()) {
        const [kv] = c.split(";");
        const i = kv.indexOf("=");
        jar[kv.slice(0, i)] = kv.slice(i + 1);
      }
      const type = res.headers.get("content-type") || "";
      return { status: res.status, body: type.includes("json") ? await res.json() : await res.text() };
    };
  };
  const account = async (email, birth) => {
    const call = client();
    const r = await call("/api/auth/register", { method: "POST", body: { email, password: "geslo1234", accept_privacy: true, accept_terms: true, birth_date: birth } });
    assert.equal(r.status, 201, JSON.stringify(r.body));
    const link = /\/api\/auth\/verify\?token=[\w-]+/.exec(mails.filter((m) => m.to[0] === email).at(-1).text)[0];
    assert.equal((await call(link)).status, 302);
    return call;
  };
  const lastSystem = async (call, kidId) => {
    const conv = (await call(`/api/students/${kidId}/conversations`, { method: "POST" })).body;
    const before = systems.length;
    const r = await call(`/api/conversations/${conv.id}/messages`, { method: "POST", body: { text: `Kako naj se učim za maturo? (${kidId})` } });
    assert.equal(r.status, 200, String(r.body).slice(0, 200));
    assert.ok(systems.length > before, "klic modela");
    return systems.at(-1);
  };
  try {
    await fn({ account, lastSystem });
  } finally {
    server.close();
  }
}

test("klepet: polnoleten lasten profil dobi »polnoleten«, mladoleten in otrok starša ne", async () => {
  await withApp(async ({ account, lastSystem }) => {
    const adult = await account("odrasel@x.si", `${YEAR - 20}-03-04`);
    const own = (await adult("/api/students", { method: "POST", body: { name: "Maja", self: true, consent: true } })).body;
    assert.match(await lastSystem(adult, own.id), /^- Starost: polnoleten/m);

    const teen = await account("dijak@x.si", `${YEAR - 16}-03-04`);
    const teenOwn = (await teen("/api/students", { method: "POST", body: { name: "Tia", self: true, consent: true } })).body;
    assert.match(await lastSystem(teen, teenOwn.id), /^- Starost: mladoleten ali ni znana/m);

    const parent = await account("stars@x.si", `${YEAR - 45}-03-04`);
    const child = (await parent("/api/students", { method: "POST", body: { name: "Lan", birth_year: YEAR - 12, consent: true } })).body;
    assert.match(await lastSystem(parent, child.id), /^- Starost: mladoleten ali ni znana/m, "starost starša ne velja za otroka");
  });
});
