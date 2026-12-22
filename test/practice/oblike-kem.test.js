// Dodatne oblike nalog za kemijo (generatorji …-druge v oblike-kem-*.js): veljavnost vseh nalog in neodvisni kemijski
// preračuni (enačbe, molske mase, naboji, izomeri) z razčlenjevalnikom formul, ki ga generatorji ne uporabljajo.
import test from "node:test";
import assert from "node:assert/strict";
import { GENERATORS, generateTask } from "../../server/practice/index.js";
import { checkAnswer, roundHalfUp } from "../../server/practice/check.js";

const DRUGE = GENERATORS.filter((g) => g.id.endsWith("-druge") && g.topics[0].startsWith("KEM"));
const IDJI = ["ph", "kisline-baze", "enacbe", "kemijska-reakcija", "zgradba-atoma", "periodni-sistem", "kovine", "nekovine", "nevtralizacija", "ionska-vez", "kovalentna-vez", "ogljik-organske", "amini-aminokisline", "nafta-plin", "alkoholi", "ogljikovi-hidrati", "beljakovine", "redoks"].map((s) => `${s}-druge`);

function* vse(semen, ids = IDJI) {
  for (const g of DRUGE.filter((x) => ids.includes(x.id)))
    for (const topic of g.topics)
      for (const level of [1, 2, 3])
        for (let seed = 1; seed <= semen; seed++) yield { t: generateTask(topic, level, seed, "sl", undefined, g.id), kje: `${g.id} ${topic} L${level} s${seed}` };
}

const stevila = (s) => [...s.replace(/\\mathrm\{(?:[^{}]|\{[^{}]*\})*\}/g, " ").replace(/\\[a-zA-Z]+/g, " ").replace(/\{,\}/g, ".").replace(/\\ (?=\d{3})/g, "").replace(/(\d)\s(?=\d{3}\b)/g, "$1").matchAll(/\d+(?:\.\d+)?/g)].map((m) => Number(m[0]));

/** Neodvisno štetje atomov (sklad oklepajev) in naboja v zapisu LaTeX. */
function delec(tex) {
  let s = tex.replace(/\\mathrm|\\,|\s|\\/g, "");
  let naboj = 0;
  s = s.replace(/\^\{?(\d*)([+-])\}?/g, (_, n, z) => ((naboj += (z === "+" ? 1 : -1) * Number(n || 1)), ""));
  s = s.replace(/\{-\}|\{=\}|[{}_]/g, "");
  const sklad = [{}];
  for (const m of s.matchAll(/([A-Z][a-z]?)(\d*)|(\()|\)(\d*)/g)) {
    if (m[3]) sklad.push({});
    else if (m[1]) sklad.at(-1)[m[1]] = (sklad.at(-1)[m[1]] || 0) + Number(m[2] || 1);
    else {
      const v = sklad.pop();
      for (const [e, n] of Object.entries(v)) sklad.at(-1)[e] = (sklad.at(-1)[e] || 0) + n * Number(m[4] || 1);
    }
  }
  assert.equal(sklad.length, 1, tex);
  return { atomi: sklad[0], naboj };
}
const kljuc = (tex) => JSON.stringify(Object.entries(delec(tex).atomi).sort());
/** Vsota atomov in naboja ene strani enačbe. */
function stran(tex) {
  const v = { q: 0 };
  // znak + med snovmi ima ob sebi presledek; + v naboju ga nima
  for (const clen of tex.replace(/^\\mathrm\{(?=\d)/, "").split(/ \+ /)) {
    const m = clen.trim().replace(/^\\mathrm\{(?=\d)/, "").match(/^(\d*)(?:\\,)?(.*)$/);
    const { atomi, naboj } = delec(m[2]);
    const k = Number(m[1] || 1);
    v.q += k * naboj;
    for (const [e, n] of Object.entries(atomi)) v[e] = (v[e] || 0) + k * n;
  }
  return JSON.stringify(Object.entries(v).sort());
}
const urejena = (enacba) => {
  const [l, d] = enacba.split("\\rightarrow");
  return stran(l) === stran(d);
};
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

test("oblike KEM: molske mase, masni deleži, formule soli in izomeri se ujemajo z neodvisnim izračunom", () => {
  const st = { molska: 0, delez: 0, sol: 0, formula: 0, izomer: 0, atomi: 0 };
  const ELEMENTI = { vodika: "H", kisika: "O", ogljika: "C", dušika: "N", žvepla: "S", železa: "Fe", aluminija: "Al", natrija: "Na", magnezija: "Mg", klora: "Cl", kalcija: "Ca", fosforja: "P", kalija: "K" };
  for (const { t, kje } of vse(200)) {
    const Ar = Object.fromEntries([...t.text.matchAll(/A_r\(\\mathrm\{(\w+)\}\) = (\d+)/g)].map((m) => [m[1], Number(m[2])]));
    const prva = t.text.match(/\$(\\mathrm\{[^$]*)\$/)?.[1];
    const masa = (at) => Object.entries(at).reduce((v, [e, n]) => v + Ar[e] * n, 0);
    let m;
    if (/^Izračunaj molsko maso/.test(t.text)) {
      assert.equal(masa(delec(prva).atomi), t.answer.value, kje);
      st.molska++;
    } else if ((m = t.text.match(/masni delež (\S+) v spojini/))) {
      const at = delec(prva).atomi;
      const e = ELEMENTI[m[1]];
      assert.ok(Math.abs((100 * at[e] * Ar[e]) / masa(at) - t.answer.value) < 1e-6, kje);
      st.delez++;
    } else if (/pravilna formula ionske spojine/.test(t.text)) {
      const [k, a] = [...t.text.matchAll(/\$(\\mathrm[^$]*)\$/g)].map((x) => delec(x[1]));
      const [ek, ea] = [Object.keys(k.atomi)[0], Object.keys(a.atomi)[0]];
      const nic = (o) => delec(o).atomi[ek] * k.naboj + delec(o).atomi[ea] * a.naboj;
      const ok = t.answer.options[t.answer.index];
      assert.equal(nic(ok), 0, kje);
      t.answer.options.forEach((o, i) => i !== t.answer.index && assert.ok(nic(o) !== 0 || delec(o).atomi[ek] > delec(ok).atomi[ek], `${kje}: ${o}`));
      st.sol++;
    } else if (/Kakšna je njena molekulska formula/.test(t.text)) {
      t.answer.options.forEach((o, i) => assert.equal(kljuc(o) === kljuc(prva), i === t.answer.index, `${kje}: ${o}`));
      st.formula++;
    } else if (/enako molekulsko formulo kot/.test(t.text)) {
      t.answer.options.forEach((o, i) => assert.equal(kljuc(o.match(/\$([^$]*)\$/)[1]) === kljuc(prva), i === t.answer.index, `${kje}: ${o}`));
      st.izomer++;
    } else if ((m = t.text.match(/^Koliko atomov (\S+) je v zapisu \$(\d*)(?:\\,)?(.*)\$\?$/))) {
      assert.equal(Number(m[2] || 1) * delec(m[3]).atomi[ELEMENTI[m[1]]], t.answer.value, kje);
      st.atomi++;
    }
  }
  for (const [k, n] of Object.entries(st)) assert.ok(n >= 20, `${k}: preverjenih samo ${n}`);
});

test("oblike KEM: predznak naboja sprejmemo kot +3 in 3, napačnega ne", () => {
  let n = 0;
  for (const { t, kje } of vse(80, ["zgradba-atoma-druge", "ionska-vez-druge"])) {
    if (!/Zapiši s predznakom/.test(t.text)) continue;
    const v = t.answer.value;
    if (v > 0) assert.equal(checkAnswer(t.answer, `+${v}`).kind, "correct", kje);
    assert.notEqual(checkAnswer(t.answer, String(-v)).kind, "correct", kje);
    n++;
  }
  assert.ok(n > 20);
});
