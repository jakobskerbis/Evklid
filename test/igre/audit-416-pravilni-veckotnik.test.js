// AUDIT-416: velikost enega kota je določena le pri pravilnem večkotniku, zato vprašanje to pove.
import test from "node:test";
import assert from "node:assert/strict";
import { makeQuestion, withNumberStyle } from "../../public/games/topics.js";

test("AUDIT-416: vprašanje po enem kotu večkotnika pove, da je pravilen (sl in en)", () => {
  for (const [lang, kot, pravilen, mnogokotnik] of [["sl", /(notranji|zunanji) kot/, /^pravilni \d+-kotnik: /, /^\d+-kotnik: diagonale$/], ["en", /(interior|exterior) angle/, /^regular \d+-gon: /, /^\d+-gon: diagonals$/]]) {
    withNumberStyle(lang, () => {
      let koti = 0, diagonale = 0;
      for (let i = 0; i < 400; i++) for (const raven of [2, 3]) {
        const { q } = makeQuestion("polygon_angle", raven);
        assert.doesNotMatch(q, /--/);
        if (kot.test(q)) (koti++, assert.match(q, pravilen));
        else (diagonale++, assert.match(q, mnogokotnik));
      }
      assert.ok(koti > 400 && diagonale > 100, `${koti}, ${diagonale}`);
    });
  }
});
