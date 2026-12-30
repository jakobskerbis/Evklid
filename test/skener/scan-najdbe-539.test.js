// Najdbe ChatGPT na #539, skupina C (docs/revizija/najdbe-539-2026-12-23.md na review/chatgpt-audit; j 23. 12. 2026
// »Popravi vse«): AUDIT-283 decimalke v enačbi, 284 definicijsko območje pred okrajšanjem, 285 nepopolna družina rešitev
// sistema, 286 lihi koren, 287 divergentni integral, 288 znak ≠, 290 nadpisani eksponent 10²³, 303 fokus v skenerju.
// Pravilo: nikoli »Preverjeno« za napačen ali nepopoln odgovor; pravilen odgovor ne sme biti »Napačno« (raje brez sodbe).
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { verifyAiFull } from "../../server/scan.js";
import { casAvailable, casCheck } from "../../server/cas.js";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";

const CAS = await casAvailable();
const nacini = [false, ...(CAS ? [true] : [])];
const eq = (...solutions) => ({ kind: "equation", variable: "x", solutions });
const iq = (value) => ({ kind: "inequality", variable: "x", value });
const sy = (...solutions) => ({ kind: "system", solutions });
const ostalo = (value) => ({ kind: "other", value });
const st = async (t, s, cas) => (await verifyAiFull(t, s, { cas })).status;
const POTRJENO = new Set(["verified", "numeric", "partial"]);

async function preveri(primeri, samoCas = false) {
  for (const cas of samoCas ? nacini.filter(Boolean) : nacini) {
    for (const [t, s, pricakovano] of primeri) {
      const dobljeno = await st(t, s, cas);
      const sporocilo = `${t} ${JSON.stringify(s.solutions ?? s.value)} cas=${cas}: ${dobljeno}`;
      if (pricakovano === "potrjeno") assert.ok(POTRJENO.has(dobljeno), sporocilo);
      else if (pricakovano === "ne potrdi") assert.ok(!POTRJENO.has(dobljeno), sporocilo);
      else if (pricakovano === "ni napačno") assert.notEqual(dobljeno, "wrong", sporocilo);
      else assert.equal(dobljeno, pricakovano, sporocilo);
    }
  }
}

test("AUDIT-288: ≠ sodi pravilno (izločene vrednosti niso rešitev)", async () => {
  await preveri([
    ["x ≠ 1", iq("{1}"), "wrong"],
    ["x ≠ 1", iq("(-oo, 1) U (1, oo)"), "potrjeno"],
    ["x≠1", iq("R\\{1}"), "potrjeno"],
    ["x^2!=4", iq("{-2, 2}"), "wrong"],
    ["x^2!=4", iq("(-oo, -2) U (-2, 2) U (2, oo)"), "potrjeno"],
    ["x^2!=4", iq("(-oo, -2) U (-2, 2)"), "wrong"],
    ["x^2+1!=0", iq("{}"), "wrong"],
    ["x^2+1!=0", iq("R"), "potrjeno"],
    ["2x-6≠0", iq("(-oo, 3) U (3, oo)"), "potrjeno"],
    ["2x-6≠0", iq("{3}"), "wrong"],
    ["x^2<=4", iq("[-2,2]"), "potrjeno"],
    ["x^2<=4", iq("{-2,2}"), "wrong"],
  ]);
});

test("AUDIT-283: decimalke v enačbi so točna števila (velika števila, obrestni račun, Coulomb)", async () => {
  await preveri([
    ["1/(x-0.123)^2=10^4", eq("113/1000", "133/1000"), "potrjeno"],
    ["1/(x-0.123)^2=10^4", eq("0.113", "0.133"), "potrjeno"],
    ["1/(x-0.123)^2=10^4", eq("0.113"), "wrong"],
    ["100000*1.1^x=133100", eq("3"), "potrjeno"],
    ["100000*1.1^x=133100", eq("4"), "wrong"],
    ["9*10^9/x^2=2.25*10^11", eq("0.2", "-0.2"), "potrjeno"],
    ["9*10^9/x^2=2.25*10^11", eq("1/5", "-1/5"), "potrjeno"],
    ["9*10^9/x^2=2.25*10^11", eq("0.2"), "wrong"],
    ["0.3*10^x=3000", eq("4"), "potrjeno"],
    ["1000*1.05^x=1102.5", eq("2"), "potrjeno"],
  ]);
});

test("AUDIT-284: rešitev mora biti v definicijskem območju neokrajšanega zapisa", async () => {
  await preveri([
    ["exp(ln(x))=-2", eq("-2"), "wrong"],
    ["exp(ln(x))=-2", eq(), "potrjeno"],
    ["sqrt(x)^2=-1", eq("-1"), "wrong"],
    ["sqrt(x-1)^2=-1", eq("0"), "wrong"],
    ["10^(log(x))=-3", eq("-3"), "wrong"],
    ["e^(2*ln(x))=9", eq("3"), "potrjeno"],
    ["e^(2*ln(x))=9", eq("3", "-3"), "wrong"],
    ["sqrt(x-1)^2=x^2-3", eq("2"), "potrjeno"],
    ["sqrt(x-1)^2=x^2-3", eq("2", "-1"), "wrong"],
    ["2*ln(x)=ln(4)", eq("2"), "potrjeno"],
    ["2*ln(x)=ln(4)", eq("2", "-2"), "wrong"],
    ["ln(x)=-30", eq("e^(-30)"), "potrjeno"],
    ["sqrt(x+2)=x", eq("2"), "potrjeno"],
    ["sqrt(x+2)=x", eq("2", "-1"), "wrong"],
  ]);
});

test("AUDIT-286: lihi koren spremenljivke (realni koren): pravilno ni »Napačno«, nepopolno ni potrjeno", async () => {
  await preveri([
    ["x^(2/3)=4", eq("-8", "8"), "ni napačno"],
    ["x^(2/3)=4", eq("8"), "ne potrdi"],
    ["cbrt(x)^2=4", eq("-8", "8"), "ni napačno"],
    ["cbrt(x)^2=4", eq("8"), "ne potrdi"],
    ["cbrt(x)=-2", eq("-8"), "ni napačno"],
    ["cbrt(x)=-2", eq(), "ne potrdi"],
    ["x^(1/3)=-2", eq("-8"), "ni napačno"],
    ["cbrt(x-1)=-2", eq("-7"), "ni napačno"],
    ["x^(4/3)=16", eq("8", "-8"), "ni napačno"],
    ["x^(4/3)=16", eq("8"), "ne potrdi"],
    ["cbrt(x)=x", eq("0", "1", "-1"), "ni napačno"],
    ["cbrt(x)=x", eq("0", "1"), "ne potrdi"],
    ["x^3=-8", eq("-2"), "potrjeno"],
  ]);
});

test("AUDIT-285: sistem z neskončno rešitvami: vsaka veja mora biti pokrita", async () => {
  await preveri(
    [
      ["x*(y-1)=0; x*(x-2)=0", sy("x=0, y=t"), "wrong"],
      ["x*(y-1)=0; x*(x-2)=0", sy("x=0, y=t", "x=2, y=1"), "potrjeno"],
      ["x^2=y^2; 2x^2=2y^2", sy("x=t, y=t"), "wrong"],
      ["x^2=y^2; 2x^2=2y^2", sy("x=t, y=t", "x=t, y=-t"), "potrjeno"],
      ["x*y=0; x*(x-1)=0", sy("x=0, y=t"), "wrong"],
      ["x*y=0; x*(x-1)=0", sy("x=0, y=t", "x=1, y=0"), "potrjeno"],
      ["(x-y)*(x+y)=0; x*(x-y)=0", sy("x=t, y=t"), "potrjeno"],
      ["x+y=1; (x+y)^2=1", sy("x=exp(t), y=1-exp(t)"), "ne potrdi"],
      ["x+y=1; (x+y)^2=1", sy("x=t^2, y=1-t^2"), "ne potrdi"],
      ["x+y=1; (x+y)^2=1", sy("x=t, y=1-t"), "potrjeno"],
      ["x+y=1; 2x+2y=2", sy("x=2t, y=1-2t"), "potrjeno"],
      ["x+y=1; 2x+2y=2", sy("x=sin(t), y=1-sin(t)"), "ne potrdi"],
      ["x+y+z=1; 2x+2y+2z=2", sy("x=s, y=t, z=1-s-t"), "potrjeno"],
      ["x+y+z=1; 2x+2y+2z=2", sy("x=t, y=t, z=1-2t"), "wrong"],
    ],
    true,
  );
});

test("AUDIT-287: divergentni integral: ∞ ali »ne obstaja« ni »Napačno«, končna vrednost ni potrjena", async () => {
  await preveri([
    ["∫_{-1}^{1} 1/x^2 dx", ostalo("oo"), "ni napačno"],
    ["∫_{-1}^{1} 1/x^2 dx", ostalo("∞"), "ni napačno"],
    ["∫_{-1}^{1} 1/x^2 dx", ostalo("-2"), "ne potrdi"],
    ["∫_{-1}^{1} 1/(x-0.123)^2 dx", ostalo("oo"), "ni napačno"],
    ["∫_{-1}^{1} 1/(x-0.123)^2 dx", ostalo("0"), "ne potrdi"],
    ["∫_{0}^{1} 1/x dx", ostalo("oo"), "ni napačno"],
    ["∫_{1}^{oo} 1/x dx", ostalo("oo"), "ni napačno"],
    ["∫_{1}^{oo} 1/x dx", ostalo("1"), "ne potrdi"],
    ["∫_{1}^{oo} 1/x^2 dx", ostalo("oo"), "ne potrdi"],
    ["∫_{0}^{1} x^2 dx", ostalo("1/3"), "potrjeno"],
    ["∫_{0}^{1} x^2 dx", ostalo("1/2"), "wrong"],
    ["∫_{-1}^{1} 1/(x-1.5)^2 dx", ostalo("8/5"), "potrjeno"],
  ]);
  await preveri(
    [
      ["∫_{-1}^{1} 1/x^2 dx", ostalo("oo"), "potrjeno"],
      ["∫_{-1}^{1} 1/x^2 dx", ostalo("divergira"), "potrjeno"],
      ["∫_{-1}^{1} 1/x dx", ostalo("ne obstaja"), "potrjeno"],
      ["∫_{-1}^{1} 1/x dx", ostalo("0"), "wrong"],
      ["∫_{1}^{oo} 1/x^2 dx", ostalo("1"), "potrjeno"],
      ["∫_{1}^{oo} 1/x^2 dx", ostalo("oo"), "wrong"],
    ],
    true,
  );
});

test("AUDIT-290: večmestni nadpisani eksponent je en eksponent (2²³, 10²³)", async () => {
  await preveri([
    ["2²³", { kind: "arith", value: "8388608" }, "potrjeno"],
    ["2²³", { kind: "arith", value: "256" }, "wrong"],
    ["6,02·10²³·2", { kind: "arith", value: "1.204*10^24" }, "potrjeno"],
    ["10⁻³", { kind: "arith", value: "0.001" }, "potrjeno"],
    ["2¹⁰", { kind: "arith", value: "1024" }, "potrjeno"],
    ["x¹²=1", eq("-1", "1"), "potrjeno"],
  ]);
});

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}

test("pregled popravkov: decimalke v pogojih, ≠ z izločenimi točkami, veje sistema, strmi integrali", async () => {
  await preveri([
    // ≠: mreža točk ne zadene izločene točke, zato vzorčenje ne potrdi
    ["1/(x-1) ≠ 0", iq("R"), "ne potrdi"],
    ["x/(x-1) ≠ 0", iq("R\\{0}"), "ne potrdi"],
    ["x/(x-1) ≠ 0", iq("R\\{1}"), "ne potrdi"],
    ["sin(x) ≠ 0", iq("R"), "ne potrdi"],
    ["sqrt(x) ≠ 1", iq("[0, 1) U (1, oo)"), "ni napačno"],
    ["ln(x) ≠ 0", iq("(0, 1) U (1, oo)"), "ni napačno"],
    // sistem: pravilna parametrizacija ni »Napačno«, manjkajoča veja je
    ["x^2+y^2=1; 2x^2+2y^2=2", sy("x = cos(t)", "y = sin(t)"), "ni napačno"],
    ["y-x^2=0; x+y+z=1", sy("x = t", "y = t^2", "z = 1-t-t^2"), "ni napačno"],
    ["x*y=0; x*y=0", sy("x = 0, y = t"), "ne potrdi"],
    ["x^2=y^2; 2x^2=2y^2", sy("x = t, y = t"), "ne potrdi"],
    // strma, a končna funkcija in konvergentni posplošeni integral: napačna vrednost ostane »Napačno«
    ["∫_{0}^{1} e^(20x) dx", ostalo("30000000"), "wrong"],
    ["∫_{0}^{10} x^7 dx", ostalo("13000000"), "wrong"],
    ["∫_{0}^{1} ln(x) dx", ostalo("-2"), "wrong"],
    ["∫_{0}^{1} 1/sqrt(x) dx", ostalo("3"), "wrong"],
    ["∫_{0}^{1} 1/sqrt(x) dx", ostalo("2"), "potrjeno"],
    ["∫_{0}^{2} 1/(x-1)^2 dx", ostalo("-2"), "ne potrdi"],
  ]);
});

test("pregled popravkov: pogoji definicijskega območja z decimalkami so točni (0,3 − 0,1x ≥ 0 pri x = 3)", { skip: !CAS && "SymPy ni na voljo" }, async () => {
  await preveri([
    ["sqrt(0.1x-0.3)+sqrt(0.3-0.1x)=0", eq(), "wrong"],
    ["sqrt(1.2-0.4x)=x-3", eq(), "wrong"],
    ["x*sqrt(0.9-0.3x)=0", eq("0"), "wrong"],
    ["x*sqrt(0.9-0.3x)=0", eq("0", "3"), "potrjeno"],
  ], true);
});

test("pregled popravkov: ogromne točne potence ne zastavijo delavca, 16-mestni izpis double ostane", { skip: !CAS && "SymPy ni na voljo", timeout: 60000 }, async () => {
  const z = Date.now();
  await preveri([
    ["1.000001^1000000", { kind: "arith", value: "2.71828" }, "potrjeno"], // 2,7182804…
    ["1.000001^1000000", { kind: "arith", value: "2.71" }, "wrong"],
    ["1.000001^x=2", eq("693148"), "wrong"],
    ["sqrt(2)", { kind: "arith", value: "1.4142135623730951" }, "ni napačno"],
    ["1/3", { kind: "arith", value: "0.3333333333333333" }, "ni napačno"],
  ], true);
  assert.ok(Date.now() - z < 30000, `prepočasi: ${Date.now() - z} ms`);
});

test("pregled 2: celo število z ».0« ni zaokrožitev, veje sistema s tremi neznankami, neskončna meja lokalno", async () => {
  await preveri([
    ["∫_{-oo}^{oo} 1/x^2 dx", ostalo("0"), "ne potrdi"],
    ["∫_{-oo}^{oo} sin(x) dx", ostalo("0"), "ne potrdi"],
  ]);
  await preveri([
    ["2^53+1", { kind: "arith", value: "9007199254740992.0" }, "wrong"],
    ["2^60+100", { kind: "arith", value: "1152921504606846976.0" }, "wrong"],
    ["2/3", { kind: "arith", value: "0.666666666667" }, "ni napačno"],
    ["x*z=0; y*z=0", sy("x = 0, y = 0, z = t"), "ne potrdi"],
    ["x*y=0; x*z=0", sy("y = 0, z = 0, x = t"), "ne potrdi"],
    ["x*(y-1)=0; x*(x-2)=0", sy("x = 0, y = x", "x = 2, y = 1"), "ne potrdi"],
  ], true);
});

test("pregled 2: delavec SymPy (integral s parametrom, korak z decimalkami, velike potence)", { skip: !CAS && "SymPy ni na voljo" }, async () => {
  assert.equal((await casCheck("int", ["x", "x", "0", "a", "a^2/2"])).ok, true);
  assert.equal((await casCheck("int", ["x", "x", "0", "a", "a^2"])).ok, false);
  assert.equal((await casCheck("korak", ["sqrt(0.3-0.1*x)=0", "x=3"])).ok, true);
  assert.equal((await casCheck("solve", ["1.000001^x=10^-20", "x", "-100000000"])).ok, false);
  assert.equal((await casCheck("equal", ["0.1+0.2", "0.300000000000001"])).ok, false);
  assert.equal((await casCheck("solve", ["0.1*x=0.3", "x", "3.0000000000001"])).ok, false);
});

test("AUDIT-303: fokus ostane na izbrani metodi, puščice premikajo med metodami, »Naslednji korak« gre na nov korak", { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 120000 }, async () => {
  const server = createApp(openDb(":memory:"), { scheduler: false, log: { error() {}, warn() {}, info() {} } }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  try {
    const { id } = await fetch(base + "/api/students", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ name: "Eva", settings: { educational_track: "GIMNAZIJA", curriculum_level: "2. letnik", subject: "MAT", interests: [] } }) }).then((r) => r.json());
    const ctx = await chromium.newContext({ viewport: { width: 1200, height: 900 }, serviceWorkers: "block", locale: "sl-SI" });
    const p = await ctx.newPage();
    p.setDefaultTimeout(15000);
    await p.addInitScript((sid) => (localStorage.setItem("studentId", String(sid)), localStorage.setItem("evklid.tour", "1")), id);
    await p.goto(base + "/");
    await p.waitForSelector("#view-path #xp-card .hero", { timeout: 30000 });
    await p.evaluate(() => window.evklid.showView("scan"));
    await p.click('#view-scan [data-act="type"]');
    await p.evaluate(() => {
      const e = document.querySelector("#scan-input");
      e.focus();
      if ("value" in e) e.value = "x^2-5*x+6=0";
      e.dispatchEvent(new Event("input", { bubbles: true }));
    });
    await p.click('#view-scan [data-act="solve"]');
    await p.waitForSelector("[data-method]");
    const aktiven = () => p.evaluate(() => ({ metoda: document.activeElement?.dataset?.method ?? null, korak: document.activeElement?.classList.contains("scan-step") ? [...document.querySelectorAll(".scan-step")].indexOf(document.activeElement) : null }));
    await p.focus('[data-method="0"]');
    await p.keyboard.press("ArrowRight");
    assert.equal((await aktiven()).metoda, "1");
    assert.equal(await p.evaluate(() => document.querySelector('[data-method][aria-selected="true"]').dataset.method), "1");
    await p.keyboard.press("ArrowLeft");
    assert.equal((await aktiven()).metoda, "0");
    await p.focus('[data-method="1"]');
    await p.keyboard.press("Enter");
    assert.equal((await aktiven()).metoda, "1");
    await p.focus('[data-act="next"]');
    await p.keyboard.press("Enter");
    assert.equal((await aktiven()).korak, 1);
    await ctx.close();
  } finally {
    await chromium.close();
    server.close();
  }
});
