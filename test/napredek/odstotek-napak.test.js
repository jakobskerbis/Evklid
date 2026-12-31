// AUDIT-396: odstotek napak pri temi v Napredku iz števcev, ne iz deleža (23/40 = 57,5 % se zaokroži na 58, prej 57).
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";

test("AUDIT-396: odstotek napak pri temi je pravilno zaokrožen, trak ga dopolni do 100", () => {
  const js = fs.readFileSync(new URL("../../public/app.js", import.meta.url), "utf8");
  const vrstica = js.split("\n").find((l) => l.includes('class="tp-bar"'));
  const odstotek = new Function("t", `return ${/\(\$\{(Math\.round.*?)\}\s%\)/.exec(vrstica)[1]}`);
  const trak = new Function("t", `return ${/width:\$\{(.*?)\}%/.exec(vrstica)[1]}`);
  assert.equal(odstotek({ errors: 23, turns: 40, rate: 23 / 40 }), 58);
  for (let turns = 1; turns <= 200; turns++) for (let errors = 0; errors <= turns; errors++) {
    const t = { errors, turns, rate: errors / turns };
    const prav = Math.floor((200 * errors + turns) / (2 * turns)); // celoštevilsko, polovica navzgor
    assert.equal(odstotek(t), prav, `${errors}/${turns}`);
    assert.equal(trak(t), 100 - prav);
  }
  assert.equal(odstotek({ errors: 0, turns: 0, rate: NaN }), 0);
});
