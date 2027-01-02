// Najdbe revizije 2. 1. 2027 v nalogah Vadnice: AUDIT-426, 427, 430, 432, 443, 446, 447, 448, 449 in 452.
import test, { before } from "node:test";
import assert from "node:assert/strict";
import { generateTask } from "../../server/practice/index.js";
import { checkAnswer } from "../../server/practice/check.js";
import { naloziAngleske } from "../../server/practice/naloga-en.js";

before(() => naloziAngleske());

const st = (s) => Number(String(s).replace(/\\,|\s/g, "").replace(/\{,\}|,/g, "."));
function* naloge(tema, raven, id, n = 1500, jezik = "sl", letnik = null) {
  for (let seed = 1; seed <= n; seed++) yield [seed, generateTask(tema, raven, seed, jezik, letnik, id)];
}

test("AUDIT-426: enakokraki trapez iz naloge o obsegu obstaja", () => {
  let n = 0;
  for (const [seed, t] of naloge("MAT-OS-7/vrste-stirikotnikov", 2, "dod-mat-os-vrste-stirikotnikov", 6000)) {
    const m = /^Enakokraki trapez ima osnovnici \$a = ([\d{},]+)\\.*\$c = ([\d{},]+)\\.*krak \$b = ([\d{},]+)\\/.exec(t.text);
    if (!m) continue;
    n++;
    const [a, c, b] = m.slice(1).map((x) => Math.round(10 * st(x)));
    assert.ok(2 * b > Math.abs(a - c), `seme ${seed}: ${a}, ${c}, ${b} desetink`);
    assert.equal(Math.round(10 * t.answer.value), a + c + 2 * b, `seme ${seed}`);
  }
  assert.ok(n > 300, String(n));
});

test("AUDIT-427: naloga zahteva najbolj natančno ime štirikotnika, širša pravilna vrsta dobi pojasnilo", () => {
  const SIRSE = { romb: ["deltoid", "paralelogram", "trapez"], paralelogram: ["trapez"], pravokotnik: ["paralelogram", "trapez"], trapez: [], deltoid: [] };
  let n = 0, sirsih = 0;
  for (const [seed, t] of naloge("MAT-OS-7/vrste-stirikotnikov", 1, "dod-mat-os-vrste-stirikotnikov", 600)) {
    if (t.answer.type !== "choice") continue;
    n++;
    assert.match(t.text, /\? Izberi najbolj natančno ime\.$/);
    const { options, index, why } = t.answer;
    options.forEach((o, i) => {
      if (i === index) return;
      const sirsa = SIRSE[options[index]].includes(o);
      sirsih += sirsa;
      assert.equal(/^To sicer drži/.test(why[i]), sirsa, `seme ${seed}: ${options[index]} / ${o}: ${why[i]}`);
      assert.doesNotMatch(why[i], /natanko en par/);
    });
    assert.match(generateTask("MAT-OS-7/vrste-stirikotnikov", 1, seed, "en-GB", null, "dod-mat-os-vrste-stirikotnikov").text, /\? Choose the most precise name\.$/);
  }
  assert.ok(n > 200 && sirsih > 150, `${n}, ${sirsih}`);
});

test("AUDIT-430: mobilni paket vpraša po celih GB, meja v rešitvi je točna ali označena z ≈", () => {
  let n = 0, ulomkov = 0;
  for (const [seed, t] of naloge("MAT-SS-1/linearne-neenacbe", 1, "mat-ss1-matura-linearne-neenacbe")) {
    const m = /^Mobilni paket stane \$([\d{},]+)\\.*pa \$([\d{},]+)\\.*ne preseže \$([\d{},]+)\\.*\. (.*)$/.exec(t.text);
    if (!m) continue;
    n++;
    assert.equal(m[4], "Največ koliko celih dodatnih gigabajtov lahko porabi?");
    const [C0, per, C] = m.slice(1, 4).map(st);
    const meja = (C - C0) / per;
    assert.equal(t.answer.value, Math.floor(meja + 1e-9), `seme ${seed}`);
    const r = /\$x \\le (?:\\frac\{(\d+)\}\{(\d+)\} \\approx )?([\d{},]+)\$/.exec(t.solution);
    assert.ok(r, t.solution);
    if (r[1]) {
      ulomkov++;
      assert.ok(Math.abs(r[1] / r[2] - meja) < 1e-9, `seme ${seed}`);
    } else assert.ok(Math.abs(st(r[3]) - meja) < 1e-9, `seme ${seed}: ${t.solution}`);
    assert.match(generateTask("MAT-SS-1/linearne-neenacbe", 1, seed, "en-GB", null, "mat-ss1-matura-linearne-neenacbe").text, /largest whole number of extra gigabytes/);
  }
  assert.ok(n > 200 && ulomkov > 20, `${n}, ${ulomkov}`);
});

test("AUDIT-432: premica vzporedne tangente v rešitvi ima pravi naklon", () => {
  let n = 0, dvojnih = 0, enojnih = 0;
  for (const [seed, t] of naloge("MAT-SS-4/uporaba-odvoda", 3, "dod-mat-ss34-uporaba-odvoda-tangenta-ekstremi", 2500)) {
    const m = /\$y = (-?\d*)\(x ([+-]) ?(\d+)\) ([+-]) ?(\d+)\$ \$\\Rightarrow\$ \$n = (-?\d+)\$/.exec(t.solution);
    if (!m || !/vzporedna premici/.test(t.text)) continue;
    n++;
    const k = m[1] === "" ? 1 : m[1] === "-" ? -1 : Number(m[1]);
    dvojnih += Math.abs(k) === 11;
    enojnih += Math.abs(k) === 1;
    assert.equal(k * Number(m[2] + m[3]) + Number(m[4] + m[5]), t.answer.value, `seme ${seed}: ${t.solution}`);
    assert.doesNotMatch(t.solution, /y = -?1\(x/);
  }
  assert.ok(n > 500 && dvojnih > 20 && enojnih > 20, `${n}, ${dvojnih}, ${enojnih}`);
});

test("AUDIT-443: premo in obratno sorazmerje dobita samo naloge svoje vrste", () => {
  const ID = "premo-sorazmerje";
  const OBRATNO = /^(\d+) \S+ šolo \S+ v (\d+) dneh\. V koliko dneh bi jo \S+ (\d+) /;
  const PREMO = /^\S+ je za \$?([\d{},]+)\$? kg jabolk \S+ \$([\d{},]+)\$ €\. Koliko bi \S+ za \$?([\d{},]+)\$? kg\?$/;
  for (const raven of [1, 2, 3]) {
    for (const [seed, t] of naloge("MAT-OS-7/obratno-sorazmerje", raven, ID, 400)) {
      if (raven === 3) { // od AUDIT-460 vpraša po dodatnih delavcih (audit-459-465-ostanek.test.js)
        assert.match(t.text, /šolo .*Koliko delavcev je treba dodati/, `${raven}/${seed}: ${t.text}`);
        continue;
      }
      const m = OBRATNO.exec(t.text);
      assert.ok(m, `${raven}/${seed}: ${t.text}`);
      const [n1, t1, n2] = m.slice(1).map(Number);
      assert.ok(Math.abs(t.answer.value - (n1 * t1) / n2) < 1e-9, `${raven}/${seed}`);
      if (raven === 1) assert.ok(Number.isInteger(t.answer.value), `${raven}/${seed}: ${t.answer.value}`);
    }
    for (const [seed, t] of naloge("MAT-OS-7/premo-sorazmerje", raven, ID, 400)) {
      if (raven === 2 && /Koliko kilogramov enakih jabolk/.test(t.text)) continue; // AUDIT-460
      const m = PREMO.exec(t.text);
      assert.ok(m, `${raven}/${seed}: ${t.text}`);
      const [m1, c1, m2] = m.slice(1).map(st);
      assert.ok(Math.abs(t.answer.value - (c1 / m1) * m2) < 1e-6, `${raven}/${seed}`);
      assert.ok(Math.abs(100 * t.answer.value - Math.round(100 * t.answer.value)) < 1e-6, `${raven}/${seed}: ni na cent`);
      if (raven === 3) {
        assert.ok(!Number.isInteger(m1) && !Number.isInteger(m2));
        assert.equal(checkAnswer(t.answer, `${String(t.answer.value).replace(".", ",")} €`).kind, "correct");
      }
    }
  }
  // sklepni račun obravnava obe vrsti
  const vrste = new Set();
  for (const [, t] of naloge("MAT-OS-6/sklepni-racun", 2, ID, 100)) vrste.add(OBRATNO.test(t.text));
  assert.equal(vrste.size, 2);
  const en = generateTask("MAT-OS-7/premo-sorazmerje", 3, 5, "en-GB", null, ID);
  assert.match(en.text, /^\S+ paid €\$\d+\.\d\d\$ for \$\d+\.5\$ kg of apples\. How much would \$\d+\.5\$ kg cost\?$/);
});

const VELIKA = ["MAT-OS-6/zapis-in-urejanje-velikih-stevil", "dod-mat-os-velika-stevila"];
test("AUDIT-446: angleška petica ni petek, sobota ni soba", () => {
  let petic = 0, dni = 0;
  for (const [seed, t] of naloge(VELIKA[0], 2, VELIKA[1], 600, "en-GB")) {
    const vse = JSON.stringify(t);
    assert.doesNotMatch(vse, /\bFri\b/, `seme ${seed}`);
    petic += /\bfive\b/.test(t.text);
  }
  for (const [seed, t] of naloge("MAT-OS-6/prikazi-podatkov", 3, "dod-mat-os-prikazi-podatkov", 800, "en-GB")) {
    if (!/temperature on six days/.test(t.text)) continue;
    dni++;
    assert.match(t.text, /Mon .*Tue .*Wed .*Thu .*Fri .*Sat /, `seme ${seed}`);
    assert.doesNotMatch(JSON.stringify(t), /rooms/);
  }
  assert.ok(petic > 30 && dni > 20, `${petic}, ${dni}`);
});

test("AUDIT-447: pri urejanju velikih števil so vsa štiri števila različna", () => {
  let n = 0;
  for (const [seed, t] of naloge(VELIKA[0], 2, VELIKA[1], 6000)) {
    const m = /^Uredi števila (.*) od naj/.exec(t.text);
    if (!m) continue;
    n++;
    const st4 = [...m[1].matchAll(/\$([^$]+)\$/g)].map((x) => st(x[1]));
    assert.equal(new Set(st4).size, 4, `seme ${seed}: ${st4}`);
    const veriga = /\$([^$]*[<>][^$]*)\$/.exec(t.solution)[1].split(/[<>]/).map(st);
    const padajoce = t.solution.includes(" > ");
    for (let i = 1; i < 4; i++) assert.ok(padajoce ? veriga[i] < veriga[i - 1] : veriga[i] > veriga[i - 1], `seme ${seed}`);
  }
  assert.ok(n > 1500, String(n));
});

test("AUDIT-448: namig pri obratnem zaokroževanju vključi spodnjo mejo", () => {
  let n = 0;
  for (const [seed, t] of naloge(VELIKA[0], 3, VELIKA[1], 300)) {
    if (!/naravno število, ki se na/.test(t.text)) continue;
    n++;
    assert.match(t.hint, /Spodnja meja še šteje, zgornja pa ne več\.$/);
    assert.doesNotMatch(t.hint, /manj kot polovico/);
    assert.match(generateTask(VELIKA[0], 3, seed, "en-GB", null, VELIKA[1]).hint, /The lower limit still counts, but the upper one does not\.$/);
  }
  assert.ok(n > 100, String(n));
});

test("AUDIT-449: količnik pri tortnem prikazu je zapisan točno", () => {
  let n = 0, ulomkov = 0;
  const stevilo = (x) => { const u = /^\\dfrac\{(\d+)\}\{(\d+)\}$/.exec(x); return u ? (ulomkov++, u[1] / u[2]) : st(x); };
  for (const [seed, t] of naloge("MAT-OS-7/tortni-prikaz", 3, "dod-mat-os-tortni-prikaz", 900)) {
    const m = /\$360\^\\circ : (\d+)\^\\circ = ([^$]+)\$\n\$N = (.+?) \\cdot (\d+) = (\d+)\$/.exec(t.solution);
    if (!m) continue;
    n++;
    assert.equal(m[2], m[3]);
    assert.ok(m[2].length < 8 || m[2].startsWith("\\dfrac"), m[2]);
    const q = stevilo(m[2]);
    assert.ok(Math.abs(q * m[1] - 360) < 1e-9 && Math.abs(q * m[4] - m[5]) < 1e-9, `seme ${seed}: ${t.solution}`);
    assert.equal(Number(m[5]), t.answer.value);
  }
  assert.ok(n > 200 && ulomkov > 60, `${n}, ${ulomkov}`);
});

test("AUDIT-452: zgled v razlagi kombinatorike ima samo dovoljene števke", () => {
  let n = 0;
  for (const jezik of ["sl", "en-GB"]) for (const [seed, t] of naloge("MAT-OS-6/kombinatoricne-situacije", 2, "dod-mat-os-kombinatorika", 600, jezik)) {
    const m = /(?:s števkami|with the digits) \$([^$]+)\$/.exec(t.text);
    if (!m) continue;
    const dovoljene = new Set(m[1].match(/\d/g));
    for (const { why } of t.answer.mistakes || []) for (const x of why.match(/\b\d\d\b/g) || []) {
      n++;
      for (const c of x) assert.ok(dovoljene.has(c), `${jezik} ${seed}: ${why} (${m[1]})`);
    }
  }
  assert.ok(n > 300, String(n));
});

test("pregled 2. 1. 2027: zapis v rešitvah in zgledi v razlagah", () => {
  let n = 0;
  for (const jezik of ["sl", "en-GB"]) {
    for (const [seed, t] of naloge("MAT-SS-1/linearne-neenacbe", 1, undefined, 1500, jezik)) {
      // zunaj $…$ ni ukazov TeX (»$x < \\frac{10}{3}$ \\approx 3,33«)
      assert.doesNotMatch(t.solution.replace(/\$[^$]*\$/g, ""), /\\[a-z]/, `seme ${seed}: ${t.solution}`);
      n += /approx/.test(t.solution);
      if (jezik !== "sl") assert.doesNotMatch(`${t.text} ${t.hint} ${t.solution}`, /[čšž]|število|neenačb/, `seme ${seed}: prevod manjka`);
    }
    let kartic = 0;
    for (const [seed, t] of naloge("MAT-TEK-OS/prestevanje-moznosti", 3, "tek-mladi-moznosti", 300, jezik, 3)) {
      const m = /(?:kartice s števkami|cards with the digits) ((?:\d, )+\d (?:in|and) \d)/.exec(t.text);
      const zgled = /(?:npr\.|e\.g\.) (\d)(\d) /.exec(t.answer.mistakes?.[0]?.why || "");
      if (!m || !zgled) continue;
      kartic++;
      assert.equal(zgled[1], zgled[2]);
      assert.ok(m[1].includes(zgled[1]), `seme ${seed}: ${m[1]} / ${zgled[0]}`);
    }
    assert.ok(kartic > 50, `${jezik}: ${kartic}`);
    for (const [seed, t] of naloge("MAT-OS-7/obratno-sorazmerje", 1, "premo-sorazmerje", 300, jezik)) {
      assert.doesNotMatch(t.text, /Zaokroži|Round/, `seme ${seed}`);
      assert.doesNotMatch(t.solution, /[,.]0/, `seme ${seed}: ${t.solution}`);
    }
  }
  assert.ok(n > 100, String(n));
  for (const [seed, t] of naloge("MAT-OS-9/podobni-trikotniki", 3, "podobnost-druge", 300)) {
    const m = /^\$k = \\dfrac\{(\d+)\}\{(\d+)\} = ([\d{},]+)\$/.exec(t.solution);
    if (m) assert.equal(Math.round(st(m[3]) * 1e4) * m[2], m[1] * 1e4, `seme ${seed}: ${t.solution}`);
  }
});
