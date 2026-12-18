// MAT-12 (nit »Odpravi matematične napake in uskladi jedro«, 17. 12. 2026): prenos števila z »E« med zavihki.
// V Znanstvenem in Grafičnem je E lahko shranjena spremenljivka (drsnik E = 2): tam je »2E-5« = 2·E − 5 = −1.
// Prenos (Nedavni izidi, konstante, Orodja → Znanstveni) zato piše ·10^(n), prenos Znanstveni → graf pa ohrani pomen.
import { test } from "node:test";
import assert from "node:assert/strict";
import { analyze } from "../../public/graph/scisolve.js";
import { evaluate, constantText, CONSTANTS } from "../../public/graph/scicore.js";
import { parse, compile, calcText } from "../../public/graph/math.js";

const graf = (txt, scope) => compile(parse(calcText(txt.replace(/^y = /, ""), { names: new Set(Object.keys(scope)) })))(scope);

test("MAT-12: konstante se vstavijo kot ·10^(n), vrednost ista tudi ob E = 2", () => {
  const na = CONSTANTS.find((c) => c.id === "NA") || CONSTANTS.find((c) => c.value > 1e20);
  assert.match(constantText(na), /^6,02214076·10\^\(23\)$/);
  for (const c of CONSTANTS) {
    const t = constantText(c);
    assert.ok(!/E/.test(t), t);
    const v = evaluate(`(${t})`, { vars: { E: 2 }, comma: true }).value;
    assert.ok(Math.abs(v - c.value) <= 1e-12 * Math.abs(c.value), `${c.id}: ${t} = ${v}`);
  }
});

test("MAT-12: prenos Znanstveni → graf ohrani pomen E", () => {
  // E ni spremenljivka: znanstveni zapis, tudi če ima graf drsnik E = 2 (SEM-119, SEM-120)
  const a = analyze("2E-5·x", { vars: {}, comma: true });
  assert.ok(Math.abs(graf(a.plot[0], { E: 2, x: 1 }) - 2e-5) < 1e-15, a.plot[0]);
  // E je shranjena spremenljivka: v grafu prav tako 2·E − 5 (SEM-121), tudi brez drsnika E v grafu
  const b = analyze("2E-5·x", { vars: { E: 2 }, comma: true });
  assert.equal(evaluate("2E-5·1", { vars: { E: 2 }, comma: true }).value, -1);
  assert.equal(graf(b.plot[0], { E: 2, x: 1 }), -1, b.plot[0]);
  assert.match(b.plot[0], /2\*E-5/);
  assert.equal(graf(analyze("2E5·x", { vars: { E: 2 }, comma: true }).plot[0], { E: 2, x: 1 }), 20);
});

test("MAT-12 pregled: ·10^(n) pred enoto ostane vezan na enoto (ponovna uporaba izida z enoto in x²)", () => {
  const r = evaluate("2·10^(-7)⟦m⟧²", { vars: { E: 2 }, comma: true });
  assert.ok(Math.abs(r.value - 4e-14) < 1e-27, String(r.value));
  assert.equal(r.unit.sym, "m²");
});
