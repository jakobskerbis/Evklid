// AUDIT-196: kartica »Potrdi e-naslov« po prvi nalogi (public/potrditev-po-nalogi.js) ob neuspelem pošiljanju povezave
// (strežnik: 503 verify.mailDown ali 429 verify.mailQuota) ne pokaže »Poslano«, ampak napako, gumb »Pošlji znova« pa
// ostane na voljo. Najmanjši DOM brez brskalnika; strežnik nadomesti fetch.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import SL from "../../public/i18n/sl.js";

const mem = new Map();
const noop = () => {};
const cls = { add: noop, remove: noop, toggle: noop, contains: () => false };
globalThis.localStorage = { getItem: (k) => (mem.has(k) ? mem.get(k) : null), setItem: (k, v) => mem.set(k, String(v)), removeItem: (k) => mem.delete(k) };
globalThis.document = {
  documentElement: { lang: "sl", dataset: {}, style: { setProperty: noop }, classList: cls, setAttribute: noop },
  body: { classList: cls, appendChild: noop },
  querySelector: () => null,
  querySelectorAll: () => [],
  getElementById: () => null,
  addEventListener: noop,
  createElement: () => ({ style: {}, setAttribute: noop, appendChild: noop }),
};
globalThis.window ??= globalThis;
globalThis.location ??= new URL("http://localhost/");
globalThis.addEventListener ??= noop;

const ST = { logged_in: true, parent: { id: 7, email: "ana@primer.si", verified: false, guest: false } };
let resendReply = null;
globalThis.fetch = async (url) => {
  const body = String(url).includes("/api/auth/resend-verification") ? resendReply : String(url).includes("/api/account/status") ? { status: 200, body: ST } : { status: 404, body: {} };
  return { ok: body.status < 400, status: body.status, json: async () => body.body };
};

const { setStatus, resendErrorText } = await import("../../public/account.js");
const { potrdiPoNalogi } = await import("../../public/potrditev-po-nalogi.js");
setStatus(ST);

// Reža s karto: innerHTML se samo shrani, querySelector vrne gumba in vrstico stanja.
function slot() {
  const on = {};
  const btn = (name) => ({ disabled: false, addEventListener: (type, fn) => (on[name] = fn) });
  const els = { '[role="status"]': { textContent: "" }, '[data-potrdi="znova"]': btn("znova"), '[data-potrdi="pozneje"]': btn("pozneje") };
  return { isConnected: true, innerHTML: "", querySelector: (s) => els[s], els, on };
}

for (const [name, reply, key] of [
  ["503 verify.mailDown", { status: 503, body: { error: "x", code: "verify.mailDown", retry_after: 60 } }, "verify.mailDown"],
  ["429 verify.mailQuota", { status: 429, body: { error: "x", code: "verify.mailQuota", params: { h: 5 }, retry_after: 18000 } }, "verify.mailQuota"],
  ["429 verify.mailQuotaDays", { status: 429, body: { error: "x", code: "verify.mailQuotaDays", params: { d: 5 }, retry_after: 432000 } }, "verify.mailQuotaDays"],
]) {
  test(`AUDIT-196: ${name} – kartica pokaže napako, ne »Poslano«; gumb ostane na voljo`, async () => {
    resendReply = reply;
    const s = slot();
    await potrdiPoNalogi(s);
    assert.ok(s.on.znova, "kartica je izrisana");
    await s.on.znova();
    const note = s.els['[role="status"]'].textContent;
    assert.equal(note, SL[key].replace(/\{[hd]\}/, "5"));
    assert.doesNotMatch(note, /^Poslano/);
    assert.equal(s.els['[data-potrdi="znova"]'].disabled, false);
  });
}

test("AUDIT-196: uspeh – kartica pokaže »Poslano« (kot prej)", async () => {
  resendReply = { status: 200, body: { ok: true } };
  const s = slot();
  await potrdiPoNalogi(s);
  await s.on.znova();
  assert.equal(s.els['[role="status"]'].textContent, SL["verify.sent"]);
});

test("AUDIT-196: meja na račun (429 brez kode) – besedilo verify.tooMany kot prej", async () => {
  resendReply = { status: 429, body: { error: "x", retry_after: 600 } };
  const s = slot();
  await potrdiPoNalogi(s);
  await s.on.znova();
  assert.equal(s.els['[role="status"]'].textContent, SL["verify.tooMany"].replace("{min}", "10"));
});

// Zaslon »Potrdi e-naslov« (public/account.js renderVerify → resendErrorText): koda neuspelega pošiljanja ima prednost
// pred mejo (429 z retry_after bi sicer pokazal »verify.tooMany«).
test("AUDIT-196: zaslon za potrditev – besedilo napake »Pošlji znova«", () => {
  const err = (status, data) => Object.assign(new Error(data.error || String(status)), { status, data });
  assert.equal(resendErrorText(err(429, { error: "x", code: "verify.mailQuota", params: { h: 7 }, retry_after: 25200 })), SL["verify.mailQuota"].replace("{h}", "7"));
  assert.equal(resendErrorText(err(429, { error: "x", code: "verify.mailQuotaDays", params: { d: 9 }, retry_after: 777600 })), SL["verify.mailQuotaDays"].replace("{d}", "9"));
  assert.equal(resendErrorText(err(503, { error: "x", code: "verify.mailDown", retry_after: 60 })), SL["verify.mailDown"]);
  assert.equal(resendErrorText(err(429, { error: "x", retry_after: 600 })), SL["verify.tooMany"].replace("{min}", "10"));
  assert.equal(resendErrorText(err(429, { error: "x", code: "verify.tooManyNet", net: true, retry_after: 120 })), SL["verify.tooManyNet"].replace("{min}", "2"));
  assert.equal(resendErrorText(err(409, { error: "Račun se je medtem spremenil." })), "Račun se je medtem spremenil.");
  assert.equal(resendErrorText(new TypeError("Failed to fetch")), SL["lock.offline"]);
  // Gumb »Pošlji znova« v renderVerify uporablja to besedilo.
  const src = fs.readFileSync(new URL("../../public/account.js", import.meta.url), "utf8");
  const verify = src.slice(src.indexOf("function renderVerify("), src.indexOf('$("#verify-logout")'));
  assert.match(verify, /api\("\/api\/auth\/resend-verification"[\s\S]*catch \(err\) \{\s*resend\.disabled = false;\s*say\(resendErrorText\(err\)\);/);
});
