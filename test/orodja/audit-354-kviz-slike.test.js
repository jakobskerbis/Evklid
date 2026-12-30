import test from "node:test";
import assert from "node:assert/strict";
import { quizFor } from "../../server/orodja/zapiski.js";
import { generateTask } from "../../server/practice/index.js";

const TOPICS = ["MAT-OS-9/linearna-funkcija", "MAT-OS-9/linearne-neenacbe"];

test("AUDIT-354: kviz v Mojih zapiskih nima nalog s sliko, vprašanj je še vedno 8", () => {
  let x = 7;
  const rnd = () => (x = (x * 48271) % 2147483647);
  let withFigure = 0;
  for (let k = 0; k < 60; k++) {
    for (const ids of [...TOPICS.map((t) => [t]), TOPICS]) {
      const quiz = quizFor(ids, rnd);
      assert.equal(quiz.length, 8, ids.join());
      for (const q of quiz) {
        const [topic, level, seed, generator] = q.id.split("|");
        if (generateTask(topic, Number(level), Number(seed), "sl", null, generator).figure) withFigure++;
        assert.doesNotMatch(q.text, /[Nn]a sliki|[Nn]a grafu/, q.text);
      }
    }
  }
  assert.equal(withFigure, 0);
});
