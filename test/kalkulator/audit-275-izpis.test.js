// AUDIT-275 ostanek (j kartica »Popravi vseh deset«, 24. 12. 2026): izpis regresije z letnicami je zaokrožil
// koeficiente na 4 mesta. Za x = 2015…2022, y = (x − 2018)² je pisalo x² − 4036x + 4072000, kar pri 2025 da −275
// namesto 49. Izpisana enačba mora, prepisana v novo vrstico, dati isto napoved kot model.
import { test } from "node:test";
import assert from "node:assert/strict";
import {
  regression,
  regressionTex,
  buildModel,
  emptyState,
} from "../../public/graph/model.js";

const leta = (a, b) => Array.from({ length: b - a + 1 }, (_, i) => a + i);
const izTex = (tex) =>
  tex
    .replace(/^y\s*=\s*/, "")
    .replace(/\{,\}/g, ".")
    .replace(/\^\{([^}]*)\}/g, "^($1)")
    .replace(/[{}]/g, "");
const vrednost = (tex, x) =>
  buildModel(
    {
      ...emptyState(),
      items: [{ id: "a", type: "expr", text: `y = ${izTex(tex)}` }],
    },
    { comma: false },
  ).items[0].fn(x);

test("AUDIT-275: izpisana enačba z letnicami da pravo napoved", () => {
  for (const [model, xs, f, x, tex] of [
    [
      "quad",
      leta(2015, 2022),
      (x) => (x - 2018) ** 2,
      2025,
      "y = (x-2018)^{2}",
    ],
    [
      "cubic",
      leta(2015, 2022),
      (x) => (x - 2018) ** 3,
      2025,
      "y = (x-2018)^{3}",
    ],
    [
      "cubic",
      leta(2020, 2025),
      (x) => (x - 2022) ** 3 + 6 * (x - 2022) ** 2 + 12 * (x - 2022) + 9,
      2030,
      null,
    ],
    [
      "quad",
      leta(2015, 2022),
      (x) => 0.0123 * (x - 2018) ** 2 + 1.5 * x,
      2025,
      null,
    ],
    // pregled #1680: odmik v y (merilo je razpon napovedi, ne max|y|) in veliko središče (c s 15 mesti)
    [
      "quad",
      leta(2015, 2022),
      (x) => 10000 + (x - 2018) ** 2,
      2025,
      "y = (x-2018)^{2}+10000",
    ],
    ["lin", leta(2015, 2022), (x) => 100000 + 0.37 * (x - 2018), 2025, null],
    [
      "quad",
      leta(1234567890120, 1234567890130),
      (x) => (x - 1234567890125) ** 2,
      1234567890133,
      null,
    ],
    ["lin", leta(1990, 2020), (x) => 0.5 * x - 900, 2030, "y = 0.5x-900"],
  ]) {
    const t = regressionTex(regression(xs, xs.map(f), model), false);
    if (tex) assert.equal(t, tex);
    const y = vrednost(t, x);
    assert.ok(
      Math.abs(y - f(x)) <= 1e-4 * Math.max(1, Math.abs(f(x))),
      `${t} pri ${x}: ${y} ≠ ${f(x)}`,
    );
  }
});

test("AUDIT-275: majhni x ostanejo v običajni obliki", () => {
  // pregled 2 #1680: negativne letnice dobijo simetrično sredino
  assert.equal(
    regressionTex(
      regression(
        leta(-2022, -2015),
        leta(-2022, -2015).map((x) => (x + 2018) ** 2),
        "quad",
      ),
      false,
    ),
    "y = (x+2018)^{2}",
  );
  assert.equal(
    regressionTex(
      regression([1, 2, 3, 4, 5], [1, 4, 9, 16, 25], "quad"),
      false,
    ),
    "y = x^{2}",
  );
  assert.equal(
    regressionTex(
      regression([0, 1, 2, 3], [0.05, 2.04, 4.03, 6.02], "lin"),
      true,
    ),
    "y = 1{,}99x+0{,}05",
  );
});
