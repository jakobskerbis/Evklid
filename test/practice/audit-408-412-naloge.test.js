// AUDIT-408: naloga o vzporednici ne zahteva iste premice. AUDIT-412: izpisani premer da sprejeti polmer.
import test from "node:test";
import assert from "node:assert/strict";
import { generateTask } from "../../server/practice/index.js";
import { roundHalfUp } from "../../server/practice/check.js";

const st = (s) => Number(String(s).replace(/\{,\}/g, ".").replace(/\s/g, ""));
// »kx + n« z ulomki \frac{p}{q} in predznaki → [k, n]
function premica(t) {
  const s = t.replace(/\\d?frac\{(\d+)\}\{(\d+)\}/g, "($1/$2)").replace(/\s/g, "");
  const m = /^(-?)(\([^)]*\)|[\d.]*)x(?:([+-])(\([^)]*\)|[\d.]+))?$/.exec(s);
  assert.ok(m, `ne preberem premice ${t}`);
  const u = (x) => { const [a, b = 1] = x.replace(/[()]/g, "").split("/").map(Number); return a / b; };
  return [(m[1] ? -1 : 1) * (m[2] ? u(m[2]) : 1), m[4] ? (m[3] === "-" ? -1 : 1) * u(m[4]) : 0];
}
const vrednost = (a) => (a.type === "fraction" ? a.num / a.den : a.value);

test("AUDIT-408: zahtevana vzporednica ni ista premica (linearna funkcija, ravni 2 in 3)", () => {
  let n2 = 0, n3 = 0;
  const sovpada = [];
  for (let seed = 1; seed <= 3000; seed++) for (const level of [2, 3]) {
    const t = generateTask("MAT-SS-1/linearna-funkcija", level, seed, "sl", null, "mat-ss1-matura-linearna-funkcija");
    const a = /vzporedna premici \$y = ([^$]+)\$\. Zapiši/.exec(t.text);
    if (a) {
      n2++;
      if (Math.abs(premica(a[1])[1] - vrednost(t.answer)) < 1e-9) sovpada.push([level, seed]);
    }
    const b = /f\(x\) = \((\d*)m ([+-] \d+)\)x (?:\+ (\d*)m )?([+-] \d+)\$.*vzporeden premici \$y = ([^$]+)\$/.exec(t.text);
    if (b) {
      n3++;
      const m = vrednost(t.answer);
      const c = b[3] === undefined ? 0 : Number(b[3] || 1);
      const [k, nn] = premica(b[5]);
      assert.ok(Math.abs(Number(b[1] || 1) * m + Number(b[2].replace(" ", "")) - k) < 1e-9, `${level}/${seed}`);
      if (Math.abs(c * m + Number(b[4].replace(" ", "")) - nn) < 1e-9) sovpada.push([level, seed]);
    }
  }
  assert.ok(n2 > 150 && n3 > 100, `${n2}, ${n3}`);
  assert.deepEqual(sovpada, []);
});

test("AUDIT-412: polmer očrtane krožnice iz izpisanega premera je enak sprejetemu", () => {
  let n = 0;
  for (let seed = 1; seed <= 600; seed++) for (const lang of ["sl", "en"]) {
    const t = generateTask("MAT-SS-3/sinusni-in-kosinusni-izrek", 1, seed, lang, null, "gim-sin-kos-izrek-dop");
    const m = /^\$2R = .*?\\approx ([\d{},.]+)\\ \\mathrm\{cm\}\$\n\$R \\approx \\dfrac\{([\d{},.]+)\}\{2\} \\approx ([\d{},.]+)\\ /.exec(t.solution);
    if (!/^\$2R/.test(t.solution)) continue;
    assert.ok(m, t.solution);
    n++;
    assert.equal(m[1], m[2]);
    assert.equal(roundHalfUp(st(m[1]) / 2, 2), roundHalfUp(t.answer.value, 2), `${lang} ${seed}`);
    assert.equal(st(m[3]), roundHalfUp(t.answer.value, 2), `${lang} ${seed}`);
  }
  assert.ok(n > 300, String(n));
});
