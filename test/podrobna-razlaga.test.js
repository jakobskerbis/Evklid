// Stikalo »Podrobna razlaga« (j, 27. 11. 2026): izklopljeno = kratki odgovori, vklopljeno = običajne dolžine.
import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { createHash } from "node:crypto";
import { buildSystemPrompt, systemBlocks } from "../server/prompt.js";
import { normalizeSettings } from "../server/settings.js";
import { cacheKey } from "../server/app.js";
import { createSettingsTools } from "../server/chat-settings.js";
import { PROFILE_SETTINGS } from "../public/settings-registry.js";
import { openDb } from "../server/db.js";

const dolzina = (p) => systemBlocks(p)[1].text.match(/Dolžina odgovorov: (.+)/)[1];

test("privzeto kratki odgovori, stikalo vklopi podrobno razlago, lahki način ostane kratek", () => {
  assert.equal(normalizeSettings({}).detailed, false);
  assert.equal(normalizeSettings({ detailed: true }).detailed, true);
  assert.equal(normalizeSettings({ detailed: "nekaj" }).detailed, false);
  assert.equal(dolzina(buildSystemPrompt({ settings: normalizeSettings({}) })), "kratka");
  assert.equal(dolzina(buildSystemPrompt({ settings: normalizeSettings({ detailed: true }) })), "podrobna");
  assert.equal(dolzina(buildSystemPrompt({ settings: normalizeSettings({ detailed: true }), lite: true })), "kratka (lahki način)");
});

test("stalni del prompta ima meje 50/150/300 in je enak ne glede na stikalo", () => {
  const a = systemBlocks(buildSystemPrompt({ settings: normalizeSettings({}) }))[0].text;
  const b = systemBlocks(buildSystemPrompt({ settings: normalizeSettings({ detailed: true }) }))[0].text;
  assert.equal(a, b);
  assert.match(a, /Največ 50 besed za vsak odgovor .*Do 150 besed le za celotno rešitev ene naloge/);
  assert.match(a, /do 300 le za rešitev naloge s podvprašanji/);
  assert.match(a, /»Podrobna razlaga«/);
});

test("shranjeni dolgi odgovori se ne vrnejo kratkemu načinu", () => {
  const t = "Kaj je množina snovi in kako jo izračunam?";
  const s = { subject: "KEM", educational_track: "SREDNJA_SOLA", curriculum_level: "1. letnik", solving_mode: "A" };
  assert.notEqual(cacheKey(t, { ...s, detailed: false }, "chat"), cacheKey(t, { ...s, detailed: true }, "chat"));
});

test("popravki poziva 1. 12. 2026 in vrnitev (PR A′): kratki odgovori s ključem »k1« in »k2« se ne vrnejo, podrobna razlaga in lahki način obdržita ključ", () => {
  const t = "Kaj je množina snovi in kako jo izračunam?";
  const s = { subject: "KEM", track: "REGULAR", educational_track: "SREDNJA_SOLA", study_program: "", study_course: "", curriculum_level: "1. letnik", solving_mode: "A", personality_setting: "nevtralna", language: "sl" };
  // Ključ, kot ga računa server/app.js cacheKey (z oznako po izbiri).
  const prej = (...extra) => createHash("sha256").update([t.toLowerCase().replace(/\s+/g, " ").replace(/[\s.!?]+$/, "").trim(), s.subject, s.track, s.educational_track, s.study_program, s.study_course, s.curriculum_level, s.solving_mode, s.personality_setting, 0, ...extra].join("|")).digest("hex");
  assert.notEqual(cacheKey(t, { ...s, detailed: false }, "chat"), prej("k1"), "kratka: odgovor s »k1« se ne vrne");
  assert.notEqual(cacheKey(t, { ...s, detailed: false }, "chat"), prej("k2"), "kratka: odgovor s »k2« (vrnjeno besedilo) se ne vrne");
  assert.equal(cacheKey(t, { ...s, detailed: false }, "chat"), prej("k3"));
  assert.equal(cacheKey(t, { ...s, detailed: true }, "chat"), prej(), "podrobna: ključ kot doslej");
  assert.equal(cacheKey(t, { ...s, detailed: false }, "chat", true), prej("lite"), "lahki način: ključ kot doslej");
});

test("inštruktor stikalo preklopi iz klepeta, v obrazcu je stikalo", async () => {
  assert.deepEqual(PROFILE_SETTINGS.detailed.values, ["on", "off"]);
  const html = readFileSync(new URL("../public/index.html", import.meta.url), "utf8");
  assert.match(html, /role="switch"[^>]*data-detailed/);
  assert.match(html, /name="detailed"/);
  const store = openDb(":memory:");
  const s = store.createStudent("Ana", { educational_track: "OSNOVNA_SOLA", curriculum_level: "8. razred", subject: "MAT" });
  const st = createSettingsTools({ store, studentId: s.id, conversationId: 1, pending: new Map() });
  const call = async (name, input) => JSON.parse((await st.onToolUse(name, input)).content);
  const r = await call("change_settings", { changes: { detailed: "on" } });
  assert.equal(r.status, "applied");
  assert.equal(store.getStudent(s.id).settings.detailed, true);
  assert.match(JSON.stringify(await call("get_settings", {})), /"detailed":"on"/);
});
