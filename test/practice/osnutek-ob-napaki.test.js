// AUDIT-197: neuspelo preverjanje (napaka povezave, 503) ne izbriše osnutka odgovora v sessionStorage. Prej je
// checkTask po napaki vrnil false kot pri veljavnem »poskusi znova« in submit je osnutek vedno izbrisal; po osvežitvi
// je ista naloga (isti id, server/napredek/progress.js) imela prazno polje. Test izvede prave funkcije iz
// public/vadnica.js (odgovorKey/odgovorOsnutek/odgovorShrani, checkTask, submit iz renderTask) z nadomestki.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";

const src = fs.readFileSync(new URL("../../public/vadnica.js", import.meta.url), "utf8");
const grab = (start, endRe) => {
  const i = src.indexOf(start);
  assert.ok(i >= 0, `v public/vadnica.js ni »${start}«`);
  const rest = src.slice(i);
  const m = endRe.exec(rest);
  return rest.slice(0, m.index + m[0].length);
};
const storeFns = grab("const odgovorKey = ", /\n  \} catch \{\}\n\}\n/);
const checkTaskSrc = grab("async function checkTask(", /\n\}\n/);
const submitSrc = grab("  const submit = async (value) => {", /\n  \};\n/);

const ODGOVOR = "(-3+sqrt(29))/10";

function setup(odziv) {
  const ss = new Map();
  const fb = { innerHTML: "", querySelector: () => null, querySelectorAll: () => [], scrollIntoView() {}, replaceChildren(el) { this.innerHTML = el.besedilo; } };
  const klici = { api: 0, nextPractice: 0, telesa: [] };
  const sendBtns = [{ disabled: false }];
  const stubs = {
    sessionStorage: { getItem: (k) => (ss.has(k) ? ss.get(k) : null), setItem: (k, v) => ss.set(k, String(v)), removeItem: (k) => ss.delete(k) },
    state: { student: { id: 7 }, topic: { id: "t" } },
    $: (s) => (s === "#feedback" ? fb : null),
    api: async (_, o) => {
      klici.api++;
      klici.telesa.push(o.body);
      return odziv();
    },
    t: (k) => k,
    escapeHtml: (s) => String(s),
    icon: () => "",
    checkBar: () => () => {},
    CAKAJ_MS: 30000,
    napakaZnova: (besedilo) => ({ besedilo }),
    brezPodvojenegaNamiga() {},
    pokaziNapako() {},
    nextPractice: () => {
      klici.nextPractice++;
    },
    markFirstTask() {},
    contestStep() {},
    pretestStep() {},
    fbText: (r) => r.message || "",
    mistakeHtml: () => "",
    renderRich: (s) => String(s),
    workedBlock: () => "",
    tutorRow: () => "",
    sessionDoneCard: () => "",
    xpItemsHtml: () => "",
    unlockedHtml: () => "",
    accountsOn: () => false,
    accountStatus: () => null,
    povabiPoUspehu() {},
    refreshXp() {},
    closePad() {},
    openPad() {},
    padIsSheet: () => false,
    extraSession: () => null,
    prefetchPractice() {},
    toast() {},
    card: { querySelectorAll: () => [] },
    sendBtns,
    task: { id: 42 },
    ctx: { mode: "practice" },
  };
  const body = `${storeFns}\n${checkTaskSrc}\nlet checking = false, finished = false;\n${submitSrc}\nreturn { submit, odgovorShrani, odgovorOsnutek, finished: () => finished };`;
  const h = new Function(...Object.keys(stubs), body)(...Object.values(stubs));
  h.odgovorShrani(42, ODGOVOR); // kar naredi poslušalec »input« med tipkanjem
  return { ...h, fb, klici, sendBtns };
}
const napaka = (status, message) => Object.assign(new Error(message), status ? { status } : {});

for (const [ime, err, besedilo] of [
  ["napaka povezave", napaka(0, "Failed to fetch"), "task.checkFailed"],
  ["odgovor 503", napaka(503, "Strežnik je preobremenjen."), "task.checkFailed"],
]) {
  test(`AUDIT-197: ${ime} obdrži osnutek, brez samodejnega ponovnega pošiljanja, ročni »Preveri« deluje`, async () => {
    let poskus = 0;
    const h = setup(() => {
      if (poskus++ === 0) throw err;
      return { correct: false, attemptsLeft: 2 };
    });
    await h.submit(ODGOVOR);
    assert.match(h.fb.innerHTML, new RegExp(besedilo), "učenec vidi napako");
    assert.equal(h.odgovorOsnutek(42), ODGOVOR, "osvežitev iste naloge prebere nespremenjen osnutek");
    assert.equal(h.finished(), false);
    assert.equal(h.sendBtns[0].disabled, false, "gumb »Preveri« je spet dejaven");
    await new Promise((r) => setTimeout(r, 10));
    assert.equal(h.klici.api, 1, "brez samodejnega ponovnega pošiljanja");
    await h.submit(ODGOVOR); // ročni ponovni »Preveri«
    assert.equal(h.klici.api, 2);
    assert.equal(h.odgovorOsnutek(42), "", "po prejetem izidu osnutka ni več (kot prej)");
  });
}

test("AUDIT-197: veljaven napačen izid z novim poskusom deluje kot prej (osnutek izbrisan, nov poskus mogoč)", async () => {
  const h = setup(() => ({ correct: false, attemptsLeft: 2, message: "Ni pravilno." }));
  await h.submit(ODGOVOR);
  assert.match(h.fb.innerHTML, /fb-retry/);
  assert.equal(h.odgovorOsnutek(42), "");
  assert.equal(h.finished(), false);
  assert.equal(h.sendBtns[0].disabled, false);
});

test("AUDIT-197: zaključen izid ne pusti zastarelega osnutka", async () => {
  for (const r of [{ correct: true, xp: { gained: 5 }, solution: { steps: [] } }, { correct: false, solution: { steps: [] } }, { closed: true, correct: false }]) {
    const h = setup(() => r);
    await h.submit(ODGOVOR);
    assert.equal(h.finished(), true, JSON.stringify(r));
    assert.equal(h.odgovorOsnutek(42), "", JSON.stringify(r));
  }
});

test("AUDIT-197: naloge ni več, prehod na naslednjo nalogo ostane", async () => {
  const h = setup(() => {
    throw napaka(400, "Naloga ne obstaja.");
  });
  await h.submit(ODGOVOR);
  assert.equal(h.klici.nextPractice, 1);
  assert.equal(h.finished(), true);
});

test("AUDIT-304: ponovljena oddaja po izgubljenem odzivu nosi isto številko poskusa, naslednji odgovor novo", async () => {
  const odzivi = [null, { correct: false, attempts: 1, attemptsLeft: 2 }, { correct: false, attempts: 2, attemptsLeft: 1 }];
  const h = setup(() => {
    const r = odzivi.shift();
    if (!r) throw napaka(0, "Failed to fetch");
    return r;
  });
  for (const v of ["5", "5", "5"]) await h.submit(v); // izgubljen odziv, »Preveri« znova, nato zavestno isti odgovor
  assert.deepEqual(h.klici.telesa, [{ answer: "5", attempt: 1 }, { answer: "5", attempt: 1 }, { answer: "5", attempt: 2 }]);
});

test("AUDIT-450: polna shramba brez povezave pokaže svoje sporočilo, vnos ostane, poskus se ne porabi", async () => {
  const odzivi = [null, { correct: true, offline: true, solution: { steps: [] } }];
  const h = setup(() => {
    const r = odzivi.shift();
    if (!r) throw Object.assign(new Error("storage"), { polno: true });
    return r;
  });
  await h.submit(ODGOVOR);
  assert.equal(h.fb.innerHTML, "off.storageFull");
  assert.doesNotMatch(h.fb.innerHTML, /correctBang|storage"/);
  assert.equal(h.odgovorOsnutek(42), ODGOVOR);
  assert.equal(h.finished(), false);
  await h.submit(ODGOVOR);
  assert.deepEqual(h.klici.telesa.map((x) => x.attempt), [1, 1]);
  assert.match(h.fb.innerHTML, /off\.xpLater/);
});
