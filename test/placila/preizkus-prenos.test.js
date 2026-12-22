// AUDIT-202: Račun obljubi »prvo plačilo bo šele po koncu preizkusa« samo, ko blagajna preostanek preizkusa res
// prenese v Stripe (trial_end, več kot 49 ur). Isti prag (plans.js carriesToStripe) za Račun, nakup in povezavo za starše.
import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { carriesToStripe, trialKept, CARRY_MIN_MS } from "../../server/accounts/plans.js";
import { promoEndingEmail } from "../../server/accounts/email.js";
import { LIVE_UI_LANGUAGES } from "../../public/i18n/languages.js";

const YEAR = new Date().getFullYear();
const HOUR = 3600000;
const inHours = (h) => new Date(Date.now() + h * HOUR).toISOString();
const PAY = { adult: true, withdrawal: true, terms: true };

function fakeStripe() {
  const calls = [];
  let n = 0;
  const fetchFn = async (url, init = {}) => {
    const body = init.body ? (init.headers["Content-Type"]?.includes("json") ? JSON.parse(init.body) : Object.fromEntries(new URLSearchParams(init.body))) : null;
    const u = new URL(url);
    calls.push({ method: init.method, path: u.pathname, body, host: u.host });
    const ok = (data) => ({ ok: true, status: 200, json: async () => data });
    if (u.host === "api.resend.com") return ok({ id: "email_" + ++n });
    const p = u.pathname.replace("/v1", "");
    if (p === "/customers") return ok({ id: "cus_" + ++n });
    if (p === "/prices" && init.method === "GET") return ok({ data: [] });
    if (p === "/products") return ok({ id: "prod_1" });
    if (p === "/prices") return ok({ id: "price_" + body.lookup_key });
    if (p === "/checkout/sessions" && init.method === "POST") return ok({ id: "cs_" + ++n, url: "https://checkout.stripe.test/" + n });
    return { ok: false, status: 404, json: async () => ({ error: { message: "ni" } }) };
  };
  return { calls, fetchFn, sessions: () => calls.filter((c) => c.path === "/v1/checkout/sessions" && c.method === "POST") };
}

async function withServer(fn) {
  const store = openDb(":memory:");
  const stripe = fakeStripe();
  const app = createApp(store, { accounts: true, scheduler: false, stripeKey: "sk_test_x", resendKey: "re_x", fetchFn: stripe.fetchFn, log: { error() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const client = () => {
    const jar = {};
    return async (path, opts = {}) => {
      const res = await fetch(base + path, {
        method: opts.method || "GET",
        redirect: "manual",
        headers: { "Content-Type": "application/json", cookie: Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ") },
        body: opts.body ? JSON.stringify(opts.body) : undefined,
      });
      for (const c of res.headers.getSetCookie()) {
        const [kv] = c.split(";");
        jar[kv.slice(0, kv.indexOf("="))] = kv.slice(kv.indexOf("=") + 1);
      }
      return { status: res.status, body: (res.headers.get("content-type") || "").includes("json") ? await res.json() : await res.text() };
    };
  };
  const register = async (email, birth_date) => {
    const call = client();
    const r = await call("/api/auth/register", { method: "POST", body: { email, password: "geslo1234", accept_privacy: true, birth_date } });
    assert.equal(r.status, 201, JSON.stringify(r.body));
    await call(/\/api\/auth\/verify\?token=[\w-]+/.exec(stripe.calls.filter((c) => c.host === "api.resend.com").at(-1).body.text)[0]);
    return { call, id: r.body.parent.id };
  };
  const setTrial = (id, hours) => store.db.prepare("UPDATE parents SET trial_ends_at = ? WHERE id = ?").run(inHours(hours), id);
  try {
    await fn({ client, register, setTrial, stripe, store });
  } finally {
    server.close();
  }
}

test("AUDIT-202: prag prenosa preizkusa (več kot 49 ur) in trialKept", () => {
  const now = Date.UTC(2026, 11, 17, 12);
  assert.equal(CARRY_MIN_MS, 49 * HOUR);
  assert.equal(carriesToStripe(now + 24 * HOUR, now), false);
  assert.equal(carriesToStripe(now + 49 * HOUR, now), false, "točno 49 ur: Stripe ne dobi trial_end");
  assert.equal(carriesToStripe(now + 49 * HOUR + 1, now), true);
  assert.equal(carriesToStripe(now + 50 * HOUR, now), true);
  const at = (h) => new Date(now + h * HOUR).toISOString();
  assert.equal(trialKept({ trial_ends_at: at(50) }, now), true);
  assert.equal(trialKept({ trial_ends_at: at(49) }, now), false);
  assert.equal(trialKept({ trial_ends_at: at(24) }, now), false);
  // Darilo stopnje: prenos je odvisen od izbranega paketa, zato Račun ne obljubi ne enega ne drugega.
  assert.equal(trialKept({ trial_ends_at: at(24), gift_until: at(24 * 200) }, now), null);
  assert.equal(trialKept({ trial_ends_at: at(50), gift_until: at(24 * 200) }, now), true);
});

test("AUDIT-202: Račun in nakup se ujemata pri 24, 49 in 50 urah; prehod praga med prikazom in klikom", async () => {
  await withServer(async ({ register, setTrial, stripe }) => {
    const { call, id } = await register("preizkus@p.si", "1985-04-12");
    assert.equal((await call("/api/students", { method: "POST", body: { name: "Lan", birth_year: YEAR - 13, consent: true } })).status, 201);
    for (const [hours, kept] of [[24, false], [49, false], [50, true]]) {
      setTrial(id, hours);
      const acc = (await call("/api/account")).body;
      assert.equal(acc.access.tier, "trial");
      assert.equal(acc.trial_kept, kept, `${hours} h: Račun`);
      const co = await call("/api/billing/checkout", { method: "POST", body: { seats: 1, interval: "month", ...PAY, ...(acc.trial_kept ? { trial_kept: true } : {}) } });
      assert.equal(co.status, 200, JSON.stringify(co.body));
      assert.equal(!!stripe.sessions().at(-1).body["subscription_data[trial_end]"], kept, `${hours} h: blagajna`);
    }
    // Ob prikazu 50 ur (obljuba), ob kliku pod pragom: brez blagajne, 409 s trial_changed; nov klik brez obljube gre naprej.
    setTrial(id, 50);
    assert.equal((await call("/api/account")).body.trial_kept, true);
    setTrial(id, 48);
    const before = stripe.sessions().length;
    const changed = await call("/api/billing/checkout", { method: "POST", body: { seats: 1, interval: "month", ...PAY, trial_kept: true } });
    assert.equal(changed.status, 409);
    assert.equal(changed.body.trial_changed, true);
    assert.equal(stripe.sessions().length, before, "brez plačilne seje, dokler oseba ne vidi spremenjenega pogoja");
    const again = await call("/api/billing/checkout", { method: "POST", body: { seats: 1, interval: "month", ...PAY } });
    assert.equal(again.status, 200);
    assert.equal(stripe.sessions().at(-1).body["subscription_data[trial_end]"], undefined);
    // Brez preizkusa (potekel): Račun nič ne obljublja.
    setTrial(id, -1);
    assert.equal((await call("/api/account")).body.trial_kept, null);
  });
});

test("AUDIT-202: darilo stopnje pri nakupu: Račun nič ne obljubi, blagajna prenese darilo le za paket, ki ga darilo odpre", async () => {
  await withServer(async ({ register, setTrial, stripe, store }) => {
    const { call, id } = await register("darilo@p.si", "1984-02-02");
    for (const name of ["Ana", "Bor"]) assert.equal((await call("/api/students", { method: "POST", body: { name, birth_year: YEAR - 12, consent: true } })).status, 201);
    setTrial(id, 24);
    const giftUntil = inHours(24 * 200);
    store.db.prepare("UPDATE parents SET gift_level = 'OS', gift_until = ? WHERE id = ?").run(giftUntil, id);
    const acc = (await call("/api/account")).body;
    assert.equal(acc.trial_kept, null, "prenos je odvisen od paketa: ne obljube ne opozorila");
    // En profil OŠ: darilo OŠ odpre paket, zato Stripe dobi trial_end ob koncu darila.
    const one = await call("/api/billing/checkout", { method: "POST", body: { seats: 1, interval: "month", ...PAY } });
    assert.equal(one.status, 200, JSON.stringify(one.body));
    assert.equal(Number(stripe.sessions().at(-1).body["subscription_data[trial_end]"]), Math.floor(Date.parse(giftUntil) / 1000));
    // Družina (stopnja SŠ): darilo OŠ je ne odpre, preizkus 24 h se ne prenese, zato prvo plačilo takoj.
    const fam = await call("/api/billing/checkout", { method: "POST", body: { seats: 2, interval: "month", ...PAY } });
    assert.equal(fam.status, 200, JSON.stringify(fam.body));
    assert.equal(stripe.sessions().at(-1).body["subscription_data[trial_end]"], undefined);
  });
});

test("AUDIT-202: povezava za starše uporablja isti prag (24 h brez trial_end, 50 h s trial_end)", async () => {
  await withServer(async ({ client, register, setTrial, stripe }) => {
    const { call, id } = await register("dijak@p.si", `${YEAR - 16}-01-10`);
    assert.ok((await call("/api/students", { method: "POST", body: { name: "Nik", self: true, consent: true } })).body.id);
    const link = await call("/api/billing/pay-link", { method: "POST", body: { kind: "sub", seats: 1, interval: "month" } });
    assert.equal(link.status, 201, JSON.stringify(link.body));
    const token = new URL(link.body.url).searchParams.get("t");
    const mom = client();
    for (const [hours, kept] of [[24, false], [49, false], [50, true]]) {
      setTrial(id, hours);
      const co = await mom(`/api/pay/${token}/checkout`, { method: "POST", body: { email: "mama@p.si", ...PAY } });
      assert.equal(co.status, 200, JSON.stringify(co.body));
      assert.equal(!!stripe.sessions().at(-1).body["subscription_data[trial_end]"], kept, `${hours} h`);
    }
  });
});

test("AUDIT-202: Račun obljubo pokaže le po trial_kept s strežnika; besedila v živih jezikih", () => {
  const src = readFileSync(new URL("../../public/racun.js", import.meta.url), "utf8");
  // Obljuba ni več vezana samo na vrsto dostopa.
  assert.doesNotMatch(src, /tier === "trial" \? ` \$\{esc\(t\("pay\.trialKept"\)\)\}`/);
  assert.match(src, /acc\.trial_kept \? "pay\.trialKept" : "pay\.trialNotKept"/);
  assert.match(src, /trial_kept: true/, "klik pošlje, kaj je bilo obljubljeno");
  assert.match(src, /err\.data\?\.trial_changed/);
  const sl = readFileSync(new URL("../../public/i18n/sl.js", import.meta.url), "utf8");
  for (const key of ["pay.trialKept", "pay.trialNotKept", "pay.trialChanged"]) assert.ok(sl.includes(`"${key}":`), `sl ${key}`);
  for (const lang of LIVE_UI_LANGUAGES.filter((l) => l !== "sl")) {
    const ui = JSON.parse(readFileSync(new URL(`../../public/i18n/ui/${lang}.json`, import.meta.url), "utf8"));
    for (const key of ["pay.trialNotKept", "pay.trialChanged"]) assert.ok(ui[key]?.length > 20, `${lang} ${key}`);
  }
});

// AUDIT-204: opomnik 7 dni pred koncem aktivacijske kode je brezpogojno obljubil »Prvo plačilo bo šele po koncu kode.«,
// blagajna pa preostanek kode prenese v Stripe le pri več kot 49 urah. Obljuba zdaj velja le za izbiro vsaj tri dni prej.
test("AUDIT-204: opomnik o koncu kode obljubi kasnejše prvo plačilo le pogojno, pogoj se ujema z blagajno", async () => {
  const mail = promoEndingEmail("20. 12. 2026", "https://evklid.app/");
  const sentence = "Če jo izberete vsaj tri dni pred koncem kode, bo prvo plačilo šele, ko se koda izteče.";
  for (const part of [mail.html, mail.text]) {
    assert.ok(!part.includes("Prvo plačilo bo šele po koncu kode."), "brez brezpogojne obljube");
    assert.ok(part.includes(sentence), "pogojna obljuba v HTML in besedilnem delu");
  }
  // Tri dni je nad pragom prenosa (49 ur), zato obljuba vedno drži.
  assert.ok(72 * HOUR > CARRY_MIN_MS);
  await withServer(async ({ register, setTrial, stripe, store }) => {
    const { call, id } = await register("koda@p.si", "1983-03-03");
    assert.equal((await call("/api/students", { method: "POST", body: { name: "Eva", birth_year: YEAR - 13, consent: true } })).status, 201);
    setTrial(id, -1);
    for (const [hours, kept] of [[72, true], [48, false]]) {
      const until = inHours(hours);
      store.db.prepare("UPDATE parents SET promo_until = ? WHERE id = ?").run(until, id);
      const co = await call("/api/billing/checkout", { method: "POST", body: { seats: 1, interval: "month", ...PAY } });
      assert.equal(co.status, 200, JSON.stringify(co.body));
      const trialEnd = stripe.sessions().at(-1).body["subscription_data[trial_end]"];
      if (kept) assert.equal(Number(trialEnd), Math.floor(Date.parse(until) / 1000), `${hours} h: prvo plačilo po koncu kode`);
      else assert.equal(trialEnd, undefined, `${hours} h: prvo plačilo takoj`);
    }
  });
});
