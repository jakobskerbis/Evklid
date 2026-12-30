// Angleška e-pošta (server/prevodi/posta.js): vse predloge za uporabnike brez slovenskih ostankov, slovenske nespremenjene.
import test from "node:test";
import assert from "node:assert/strict";
import * as P from "../../server/accounts/email.js";
import { withdrawalNote } from "../../server/accounts/potrdilo.js";
import { buildGoalReminder } from "../../server/accounts/goal-reminder.js";
import { goalPushText } from "../../server/mobile/push.js";
import { notFound } from "../../server/jedro/ni-strani.js";
import { prevediPosto, prevediHtml, prevediVrstico } from "../../server/prevodi/posta.js";

const U = "https://primer.test/";
const PISMA = {
  potrditevMladoletni: P.verifyEmail(U, { minor: true }),
  potrditev: P.verifyEmail(U),
  povabilo: P.parentInviteEmail(U),
  povabiloIme: P.parentInviteEmail(U, "Ana"),
  geslo: P.resetEmail(U),
  apple: P.appleLinkedEmail(),
  priporocilo: P.referralRewardEmail(U),
  placiloNiUspelo: P.paymentFailedEmail(U, 7),
  koda: P.promoEndingEmail("12. 1. 2027", U),
  sola: P.schoolSubEndEmail("12. 1. 2027", "9,99 €", U),
  solaBrezDatuma: P.schoolSubEndEmail("", "9,99 €", U),
  obnova: P.renewalEmail("12. 1. 2027", "99,00 €", U),
  paketIsti: P.planChangeEmail({ planText: "SŠ, mesečno", amountText: "9,99 €", dateText: "12. 1. 2027", same: true, higher: true }, U),
  paketIstiNizji: P.planChangeEmail({ planText: "OŠ, mesečno", amountText: "9,99 €", dateText: "12. 1. 2027", same: true }, U),
  paketVisji: P.planChangeEmail({ planText: "SŠ, mesečno", amountText: "9,99 €", dateText: "12. 1. 2027", up: true }, U),
  paketNizji: P.planChangeEmail({ planText: "OŠ, mesečno", amountText: "9,99 €", dateText: "12. 1. 2027" }, U),
  razlage: P.allowanceEmail({ childName: "Ana", stage: "warn", left: 12, untilText: "12. 1. 2027" }, U),
  razlageKonec: P.allowanceEmail({ childName: "Ana", stage: "out", left: 0, untilText: "12. 1. 2027", topup: false }, U),
  razlageDruzina: P.allowanceEmail({ stage: "out", left: 0, untilText: "12. 1. 2027", pool: true }, U),
  lastnik: P.ownerCodeEmail("123456"),
  nakup: P.purchaseEmail({ item: "Naročnina: SŠ, mesečno, 9,99 € na mesec, samodejno podaljšanje do preklica", paidText: "0,00 €", firstCharge: "17. 12. 2026, 9,99 €", dateText: "3. 12. 2026", statements: [], lang: "en", termsUrl: U, termsVersion: "17. 11. 2026", withdrawUrl: U, contact: "info@primer.test", withdrawal: withdrawalNote("sub"), appUrl: U }),
  darilo: P.purchaseEmail({ item: "Darilna koda: 1 leto SŠ, 99,00 €", paidText: "99,00 €", dateText: "3. 12. 2026", statements: [], lang: "en", termsUrl: U, termsVersion: "17. 11. 2026", withdrawUrl: U, contact: "info@primer.test", withdrawal: withdrawalNote("gift"), appUrl: U }),
  odstop: P.withdrawalAckEmail({ name: "A B", email: "a@primer.test", contract: "X", submitted: "3. 12. 2026", refundText: "9,99 € (celotno plačilo)", auto: true, contact: "info@primer.test", appUrl: U }),
  odstopRocno: P.withdrawalAckEmail({ name: "A B", email: "a@primer.test", contract: "X", details: "Y", submitted: "3. 12. 2026", contact: "info@primer.test" }),
  neaktiven: P.inactiveEmail({ appUrl: U, accountUrl: U, dateText: "12. 1. 2027" }),
  neaktivenMladoletni: P.inactiveEmail({ appUrl: U, accountUrl: U, dateText: "12. 1. 2027", minor: true }),
  opomnik: buildGoalReminder({ name: "Ana", settings: { goal: "matura", goal_date: "2027-06-01" } }, 153, { appUrl: U }),
  opomnikZame: buildGoalReminder({ name: "Ana", settings: { goal: "test", goal_date: "2027-06-01" } }, 1, { appUrl: U, self: true }),
};
const SLOVENSKO = /[čšž»«]|\b(?:je|se|za|na|od|ne|vaš|dni|vaje|naloge?|računa?|lahko)\b/iu;
const golo = (html) => html.replace(/<[^>]*>/g, "\n").replace(/&quot;/g, '"');

test("vsa pisma za uporabnike so v angleščini brez slovenskih ostankov", () => {
  for (const [ime, msg] of Object.entries(PISMA)) {
    const en = prevediPosto(msg, "en");
    for (const del of [en.subject, ...(en.text || "").split("\n"), ...golo(en.html || "").split("\n")]) {
      const brez = del.replace(/https?:\S+|\S+@\S+|Jakob Skerbiš/g, "");
      assert.ok(!SLOVENSKO.test(brez), `${ime}: ${brez}`);
      assert.ok(!/⟨/.test(brez), `${ime}: ${brez}`);
    }
    assert.match(en.html, /<html lang="en">/);
    assert.equal((en.html.match(/</g) || []).length, (msg.html.match(/</g) || []).length, `${ime}: oznake HTML`);
  }
});

test("slovenska pisma ostanejo enaka; potrditve pri nakupu ostanejo slovenske", () => {
  assert.equal(prevediPosto(PISMA.obnova, "sl"), PISMA.obnova);
  assert.equal(prevediPosto(PISMA.obnova, undefined), PISMA.obnova);
  const izjava = "Imam 18 let ali več in plačujem s svojo plačilno kartico.";
  const m = prevediPosto(P.purchaseEmail({ item: "X", paidText: "1,00 €", dateText: "3. 12. 2026", statements: [izjava], lang: "en", termsUrl: U, termsVersion: "1", withdrawUrl: U, contact: "a@primer.test", appUrl: U }), "en");
  assert.ok(m.text.includes(`- ${izjava}`) && m.html.includes(izjava));
  assert.match(m.text, /€1\.00/);
});

test("stavki tedenskega poročila, potisno obvestilo in stran 404", () => {
  assert.equal(prevediVrstico("Odličen teden: 4 dni vaje, 1 naloga, 2 novi osvojeni temi."), "An excellent week: 4 days of practice, 1 task, 2 new topics mastered.");
  assert.equal(prevediVrstico("Ana ta teden: 3 dnevi vaje, 🏆 1 nova tema, 🔥 3 dni zapored"), "Ana this week: 3 days of practice, 🏆 1 new topic, 🔥 3 days in a row");
  assert.equal(prevediVrstico("(matematika: veliko napak v klepetu in pri karticah)"), "(mathematics: many mistakes in the chat and with the flashcards)");
  assert.equal(prevediHtml("<p>75 %</p><div>nalog, 3 rešene</div>"), "<p>75%</p><div>tasks, 3 solved</div>");
  assert.deepEqual(goalPushText({ name: "Ana", settings: { goal: "matura", language: "en" } }, 30), { title: "Matura: 30 days to go", body: "Ana, 15 minutes of practice today? Today’s training is waiting for you." });
  assert.match(goalPushText({ name: "Ana", settings: { goal: "matura" } }, 30).title, /še 30 dni/);
  const stran = (jezik) => {
    let telo = "";
    const res = { status: () => res, set: () => res, type: () => res, send: (x) => ((telo = x), res) };
    notFound({ path: "/ni", method: "GET", headers: { "accept-language": jezik }, query: {}, accepts: () => "html" }, res);
    return telo;
  };
  assert.match(stran("en-GB,en"), /This page does not exist/);
  assert.match(stran("sl"), /Te strani ni/);
});
