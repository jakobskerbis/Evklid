// AUDIT-439: številka vprašanja, naloge ali koraka v povedanem odgovoru ni rezultat.
import test from "node:test";
import assert from "node:assert/strict";
import { resultStatus } from "../../server/orodja/ustno.js";

const status = (v, t, polje = "") => resultStatus({ type: "number", value: v, tolerance: 1e-9 }, polje, t).status;
const OZNAKE = ["Vprašanje #:", "Naloga #:", "naloga #,", "Korak #:", "V koraku #", "Pri nalogi #", "Primer #:", "Naloga št. #:", "Vprašanje številka #:", "#. naloga:", "#. vprašanje:", "Točka #:", "Question #:", "Task #:", "Step #:", "Question number #:", "Exercise no. #:", "Problem #.",
  "VPRAŠANJE #:", "Vprasanje #:", "Vprašanje št #:", "Question No. #:", "Q#:", "Vprašanje 1 od #:", "Question # of 40:", "#. Naloga:", "#) ", "V #. primeru", "Pri #. nalogi", "Odgovor na vprašanje #:", "Odgovor na #. vprašanje je", "Answer to question #:", "Vprašanje # je", "Za vprašanje #:", "Za nalogo #", "For question #"];

test("AUDIT-439: napačen odgovor s številko vprašanja, enako rezultatu, ne dobi točke", () => {
  for (const o of OZNAKE) for (let v = 1; v <= 30; v++) for (const jedro of ["odgovor je X.", "X", "the answer is X."]) {
    const t = `${o.replace("#", v)} ${jedro.replace("X", v + 6)}`;
    assert.equal(status(v, t), "napacno", t);
    assert.equal(status(v, t, String(v + 6)), "napacno", `${t} (vpisano)`);
  }
});

test("AUDIT-439: pravilen odgovor ob oznaki ostane pravilen, sama oznaka ni odgovor", () => {
  for (const o of OZNAKE) for (let v = 1; v <= 30; v++) {
    for (const jedro of ["odgovor je X.", "X", "the answer is X."]) assert.equal(status(v, `${o.replace("#", v % 9 + 1)} ${jedro.replace("X", v)}`), "povedal", `${o} ${v}`);
    assert.equal(status(v, o.replace("#", v)), "manjka", `${o} ${v}`);
  }
});

test("AUDIT-439: število ob množini ali brez oznake je še vedno rezultat", () => {
  for (const t of ["Rešil je 5 nalog.", "Dobimo 5 primerov.", "Število nalog 5", "Odgovor je 5. Naloga je končana.", "Potrebuješ 5 korakov.", "naloge so bile 3, rezultat pa 5", "It takes 5 steps.", "9 − 4 = 5", "Korak 5: dobim 5"]) assert.equal(status(5, t), "povedal", t);
});

test("AUDIT-439: število za »v tem primeru«, »na primer« in mera koraka sta rezultat", () => {
  const izjave = ["Rezultat je v tem primeru #.", "V tem primeru #", "torej v našem primeru #", "Na primer #", "v danem primeru # je 3 krat 4", "v mojem primeru #: to je vse", "rezultat je na primer #", "for example #", "In this example #", "In this problem #", "The answer to this question #", "In the last step #", "Pri tej nalogi #", "Rešitev te naloge #", "Odgovor na to vprašanje #", "V zadnjem koraku #", "v prvem primeru 3, v drugem primeru #", "odgovor je #. naloga je končana", "dobim #. korak je končan", "Naloga: #", "Vprašanje 2 #", "Korak 1: 3 + 4, korak 2: #", "V koraku 2 s kalkulatorjem dobim #"];
  for (const i of izjave) for (const v of [5, 8, 12, 45]) assert.equal(status(v, i.replace("#", v)), "povedal", `${i} ${v}`);
  for (const [v, unit, t] of [[45, "min", "Trajanje vaje 45 min"], [80, "cm", "Korak 80 cm."], [60, "cm", "step 60 cm"], [12, "m/s", "Hitrost je v tem primeru 12 m/s"]])
    assert.equal(resultStatus({ type: "number", value: v, tolerance: 1e-9, unit }, "", t).status, "povedal", t);
});
