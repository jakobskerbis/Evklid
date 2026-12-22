// Dodatne oblike nalog za kemijo (generatorji …-druge v oblike-kem-*.js): veljavnost vseh nalog in neodvisni kemijski
// preračuni iz besedila z razčlenjevalnikom formul, ki ga generatorji ne uporabljajo (test/pomocniki/kemija-iz-besedila.js).
import test from "node:test";
import assert from "node:assert/strict";
import { GENERATORS, generateTask } from "../../server/practice/index.js";
import { checkAnswer, roundHalfUp } from "../../server/practice/check.js";
import { delec, urejena, resiIzBesedila, indeksOblike, STEVILO_OBLIK } from "../pomocniki/kemija-iz-besedila.js";

const DRUGE = GENERATORS.filter((g) => g.id.endsWith("-druge") && g.topics[0].startsWith("KEM"));
const IDJI = ["ph", "kisline-baze", "enacbe", "kemijska-reakcija", "zgradba-atoma", "periodni-sistem", "kovine", "nekovine", "nevtralizacija", "ionska-vez", "kovalentna-vez", "ogljik-organske", "amini-aminokisline", "nafta-plin", "alkoholi", "ogljikovi-hidrati", "beljakovine", "redoks"].map((s) => `${s}-druge`);

function* vse(semen, ids = IDJI) {
  for (const g of DRUGE.filter((x) => ids.includes(x.id)))
    for (const topic of g.topics)
      for (const level of [1, 2, 3])
        for (let seed = 1; seed <= semen; seed++) yield { t: generateTask(topic, level, seed, "sl", undefined, g.id), kje: `${g.id} ${topic} L${level} s${seed}` };
}

const stevila = (s) => [...s.replace(/\\mathrm\{(?:[^{}]|\{[^{}]*\})*\}/g, " ").replace(/\\[a-zA-Z]+/g, " ").replace(/\{,\}/g, ".").replace(/\\ (?=\d{3})/g, "").replace(/(\d)\s(?=\d{3}\b)/g, "$1").matchAll(/\d+(?:\.\d+)?/g)].map((m) => Number(m[0]));

const kljuc = (tex) => JSON.stringify(Object.entries(delec(tex).atomi).sort());
const enacbe = (besedilo) => [...besedilo.matchAll(/\$+([^$]*\\rightarrow[^$]*)\$+/g)].map((m) => m[1]);

test("razčlenjevalnik formul v testu šteje prav", () => {
  assert.deepEqual(delec("\\mathrm{Al_{2}(SO_{4})_{3}}"), { atomi: { Al: 2, S: 3, O: 12 }, naboj: 0 });
  assert.deepEqual(delec("\\mathrm{Cr_2O_7^{2-}}"), { atomi: { Cr: 2, O: 7 }, naboj: -2 });
  assert.deepEqual(delec("\\mathrm{CH_3{-}CH(CH_3){-}CH_3}").atomi, { C: 4, H: 10 });
  assert.ok(urejena("\\mathrm{2\\,Al + 3\\,Cu^{2+} \\rightarrow 2\\,Al^{3+} + 3\\,Cu}"));
  assert.ok(!urejena("\\mathrm{Al + Cu^{2+} \\rightarrow Al^{3+} + Cu}"), "neujemanje naboja mora opaziti");
  assert.ok(!urejena("\\mathrm{H_{2}} + \\mathrm{O_{2}} \\rightarrow \\mathrm{H_{2}O}"));
});

test("oblike KEM: vseh 18 generatorjev obstaja z enoličnimi id", () => {
  assert.deepEqual(DRUGE.map((g) => g.id).sort(), [...IDJI].sort());
});

test("oblike KEM: vsaka naloga je veljavna, pravilni odgovor je v rešitvi in ga preverjanje sprejme, napačnih ne", () => {
  for (const { t, kje } of vse(80)) {
    assert.ok(t && t.text && t.solution && t.hint, kje);
    assert.ok(!/\bNaN\b|undefined|Infinity|null,null/.test(JSON.stringify([t.text, t.solution, t.hint, t.data, t.formula])), kje);
    for (const s of [t.text, t.solution, t.hint]) assert.equal((s.match(/\$/g) || []).length % 2, 0, `${kje}: neparen $`);
    assert.ok(!/\\dfrac\{[^{}]*\}\{1\}|\b1 \\cdot 1\b.*\b1 \\cdot 1\b/.test(t.solution), `${kje}: ulomek z imenovalcem 1`);
    const a = t.answer;
    if (a.type === "number") {
      const zadnja = stevila(t.solution.split("\n").pop());
      const tol = Math.max(1e-9, Math.abs(a.value) * 1e-9, a.decimals != null ? 0.5 * 10 ** -a.decimals + 1e-9 : 0);
      assert.ok(zadnja.some((x) => Math.abs(x - Math.abs(a.value)) <= tol), `${kje}: ${a.value} ni v rešitvi »${t.solution.split("\n").pop()}«`);
      const zapis = String(a.decimals != null ? roundHalfUp(a.value, a.decimals) : a.value).replace(".", ",");
      assert.equal(checkAnswer(a, `${zapis}${a.unit ? ` ${a.unit}` : ""}`).kind, "correct", `${kje}: ${zapis}`);
      for (const m of a.mistakes ?? []) {
        assert.ok(Number.isFinite(m.value) && m.why?.length > 5, kje);
        assert.notEqual(checkAnswer(a, `${String(m.value).replace(".", ",")}${a.unit ? ` ${a.unit}` : ""}`).kind, "correct", `${kje}: napačni ${m.value} je sprejet kot pravilen (${a.value})`);
      }
      if (a.decimals == null) assert.ok(!/zaokroži/i.test(t.text), `${kje}: zaokroževanje pri natančnem rezultatu`);
    } else {
      assert.equal(a.type, "choice", kje);
      assert.ok(a.options.length >= 3 && a.index >= 0 && a.index < a.options.length, kje);
      assert.equal(new Set(a.options).size, a.options.length, `${kje}: podvojene možnosti`);
      a.options.forEach((_, i) => (i === a.index ? assert.ok(!a.why[i], kje) : assert.ok(a.why[i]?.length > 5, `${kje}: možnost brez razlage`)));
    }
  }
});

test("oblike KEM: isto seme da isto nalogo, več semen da več različnih nalog", () => {
  for (const g of DRUGE)
    for (const topic of g.topics)
      for (const level of [1, 2, 3]) {
        const naloga = (s) => generateTask(topic, level, s, "sl", undefined, g.id);
        assert.deepEqual(naloga(7), naloga(7));
        const razlicne = new Set();
        for (let s = 1; s <= 60; s++) razlicne.add(naloga(s).text + JSON.stringify([...(naloga(s).answer.options ?? [])].sort()));
        assert.ok(razlicne.size >= 15, `${g.id} ${topic} L${level}: samo ${razlicne.size} različnih`);
      }
});

test("oblike KEM: vse reakcijske enačbe imajo enako atomov in naboja na obeh straneh", () => {
  let danih = 0, izbranih = 0, vrzeli = 0;
  for (const { t, kje } of vse(150, ["enacbe-druge", "redoks-druge", "nevtralizacija-druge"])) {
    if (/je pravilno urejena/.test(t.text)) {
      t.answer.options.forEach((o, i) => assert.equal(urejena(enacbe(o)[0]), i === t.answer.index, `${kje}: ${o}`));
      izbranih++;
      continue;
    }
    for (const e of enacbe(t.text)) {
      if (e.includes("\\square")) {
        assert.ok(urejena(e.replace(/\\square(\\,)?/, `${t.answer.value}\\,`)), `${kje}: ${e}`);
        assert.ok(!urejena(e.replace(/\\square(\\,)?/, `${t.answer.value + 1}\\,`)), `${kje}: ${e}`);
        vrzeli++;
      } else {
        assert.ok(urejena(e), `${kje}: ${e}`);
        danih++;
      }
    }
  }
  assert.ok(danih > 100 && izbranih > 20 && vrzeli > 50, `${danih} ${izbranih} ${vrzeli}`);
});

test("oblike KEM: vsaka številska naloga ima rezultat, ki ga iz besedila izračunamo neodvisno", () => {
  const pokrite = new Set();
  for (const { t, kje } of vse(200)) {
    if (t.answer.type !== "number") continue;
    const v = resiIzBesedila(t.text);
    assert.ok(Number.isFinite(v), `${kje}: oblike test ne pozna, dodaj jo v kemija-iz-besedila.js: ${t.text}`);
    assert.ok(Math.abs(v - t.answer.value) <= 1e-7 * Math.max(1, Math.abs(v)), `${kje}: ${t.answer.value}, iz besedila ${v}: ${t.text}`);
    pokrite.add(indeksOblike(t.text));
  }
  assert.equal(pokrite.size, STEVILO_OBLIK, "kakšna oblika v pomočniku ni več v rabi ali je zakrita");
});

test("oblike KEM: formule soli, molekulske formule, izomeri in naboji: pravilna je natanko ena možnost", () => {
  const st = { sol: 0, formula: 0, izomer: 0, delec: 0, kovina: 0 };
  const naboj = (o) => (o.endsWith("−") ? -1 : 1) * Number(o.replace(/[+−]/, ""));
  for (const { t, kje } of vse(200)) {
    if (t.answer.type !== "choice") continue;
    const F = [...t.text.matchAll(/\$(\\mathrm\{[^$]*)\$/g)].map((m) => m[1]);
    const natankoEna = (velja) => t.answer.options.forEach((o, i) => assert.equal(velja(o), i === t.answer.index, `${kje}: ${o}`));
    if (/pravilna formula ionske spojine/.test(t.text)) {
      const [k, a] = F.map(delec);
      const [ek, ea] = [Object.keys(k.atomi)[0], Object.keys(a.atomi)[0]];
      const gcd = (x, y) => (y ? gcd(y, x % y) : x);
      natankoEna((o) => {
        const { atomi } = delec(o);
        return atomi[ek] * k.naboj + atomi[ea] * a.naboj === 0 && gcd(atomi[ek], atomi[ea]) === 1;
      });
      st.sol++;
    } else if (/Kakšna je njena molekulska formula/.test(t.text)) {
      natankoEna((o) => kljuc(o) === kljuc(F[0]));
      st.formula++;
    } else if (/enako molekulsko formulo kot/.test(t.text)) {
      natankoEna((o) => kljuc(o.match(/\$([^$]*)\$/)[1]) === kljuc(F[0]));
      st.izomer++;
    } else if (/Kolikšen je njegov naboj/.test(t.text)) {
      const [p, , e] = [...t.text.matchAll(/\$(\d+)\$/g)].map((m) => Number(m[1]));
      natankoEna((o) => naboj(o) === p - e);
      st.delec++;
    } else if (/Kolikšen je naboj iona kovine/.test(t.text)) {
      const [nk, na] = Object.values(delec(F[1]).atomi);
      natankoEna((o) => nk * naboj(o) + na * delec(F[2]).naboj === 0);
      st.kovina++;
    }
  }
  for (const [k, n] of Object.entries(st)) assert.ok(n >= 20, `${k}: preverjenih samo ${n}`);
});

test("oblike KEM: enote z besedo, mol/dm³ in M veljajo; navadno povprečje izotopov ni »skoraj prav«", () => {
  const BESEDE = { g: "gramov", kg: "kilogramov", L: "litrov", mL: "mililitrov", mol: "molov", kJ: "kilojoulov", "mol/L": "mol/dm³" };
  const videne = new Set();
  for (const { t, kje } of vse(60)) {
    const a = t.answer;
    if (a.type !== "number") continue;
    const zapis = String(a.decimals != null ? roundHalfUp(a.value, a.decimals) : a.value).replace(".", ",");
    if (BESEDE[a.unit]) {
      assert.equal(checkAnswer(a, `${zapis} ${BESEDE[a.unit]}`).kind, "correct", `${kje}: ${zapis} ${BESEDE[a.unit]}`);
      videne.add(a.unit);
    }
    if (a.unit === "mol/L") assert.equal(checkAnswer(a, `${zapis} M`).kind, "correct", kje);
    // »rounding« pove »izračun je pravilen«: tega ne sme dobiti nobena predvidena napaka
    for (const m of a.mistakes ?? []) assert.notEqual(checkAnswer(a, `${String(roundHalfUp(m.value, a.decimals ?? 3)).replace(".", ",")}${a.unit ? ` ${a.unit}` : ""}`).kind, "rounding", `${kje}: napaka ${m.value} pri ${a.value}`);
  }
  assert.deepEqual([...videne].sort(), Object.keys(BESEDE).sort());
});
