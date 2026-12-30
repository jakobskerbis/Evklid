// Dodatne oblike vprašanj za nabore za razvrščanje (NAR, BIO): pravilnost vsake naloge se preveri neodvisno
// iz ključa skupine v naboru, ne iz kode generatorja.
import test from "node:test";
import { readFileSync } from "node:fs";
import assert from "node:assert/strict";
import { GENERATORS, generateTask } from "../../server/practice/index.js";
import { SETS as NAR } from "../../public/sim/nar-data.js";
import { SETS as BIO } from "../../public/sim/bio-data.js";
import { SIM_TOPICS } from "../../public/sim/katalog.js";
import { cap, pripraviNabor } from "../../server/practice/generators/razvrscanje-oblike.js";
import { NAR_TOPIC_SETS } from "../../server/practice/generators/nar.js";

const SETS = { ...NAR, ...BIO };
const OBLIKE = GENERATORS.filter((g) => g.id.endsWith("-oblike"));


// Nabori teme (kot jih določata nar.js in katalog simulacij): primer (z veliko začetnico) → napis skupine.
function nabori(topic) {
  const imena = NAR_TOPIC_SETS[topic] || (Array.isArray(SIM_TOPICS[topic]?.[0]) ? SIM_TOPICS[topic] : [SIM_TOPICS[topic]]).filter((x) => x?.[0] === "uvrsti").map((x) => x[2].set);
  assert.ok(imena.length, topic);
  return imena.map((n) => new Map(SETS[n].items.map((i) => [cap(i[0]), SETS[n].cats.find((c) => c[0] === i[1])[1]])));
}

// Nabor teme, ki vsebuje vse navedene primere in skupine (isti primer je lahko v dveh naborih teme, npr. želodec kot organ in kot del prebavil).
const najdi = (topic, cards, skupine = []) => nabori(topic).find((m) => cards.every((c) => m.has(c)) && skupine.every((k) => [...m.values()].includes(k)));

test("generatorji oblik: vsaka tema NAR in BIO z naborom ima generator …-oblike", () => {
  assert.ok(OBLIKE.length >= 100, `generatorjev: ${OBLIKE.length}`);
  for (const g of OBLIKE) assert.equal(g.topics.length, 1);
  assert.equal(new Set(OBLIKE.map((g) => g.id)).size, OBLIKE.length, "enolični id");
});

test("generatorji oblik: veljavna izbirna naloga z razlago napačnih možnosti", () => {
  for (const g of OBLIKE)
    for (let level = 1; level <= 3; level++)
      for (let seed = 1; seed <= 25; seed++) {
        const where = `${g.id} L${level} seme ${seed}`;
        const t = generateTask(g.topics[0], level, seed * 97, "sl", null, g.id);
        assert.equal(t.generator, g.id, where);
        const a = t.answer;
        assert.equal(a.type, "choice", where);
        assert.equal(new Set(a.options).size, a.options.length, `${where}: podvojene možnosti`);
        assert.ok(a.options.length >= 2 && a.options.length <= 5, where);
        assert.ok(Number.isInteger(a.index) && a.index >= 0 && a.index < a.options.length, where);
        assert.equal(a.why.length, a.options.length, where);
        a.why.forEach((w, i) => (i === a.index ? assert.equal(w, null, where) : assert.ok(typeof w === "string" && w.length > 10, `${where}: razlaga možnosti ${i}`)));
        assert.ok(t.solution && t.hint, where);
      }
});

test("generatorji oblike: pravilen odgovor ustreza naboru", () => {
  let preverjeno = { drzi: 0, izbira: 0, ne: 0, par: 0, stevilo: 0, trditev: 0 };
  for (const g of OBLIKE)
    for (let level = 1; level <= 3; level++)
      for (let seed = 1; seed <= 30; seed++) {
        const naloga = generateTask(g.topics[0], level, seed * 131, "sl", null, g.id);
        // pogoj pred vprašanjem (AUDIT-280) ne spremeni oblike vprašanja
        const t = { ...naloga, text: naloga.text.replace(/^Pri vsakem primeru upoštevaj [^\n]+\n\n/, "") };
        const { options, index } = t.answer;
        const where = `${g.id} L${level} seme ${seed}: ${t.text}`;
        let m;
        if ((m = t.text.match(/\*\*»(.+)« sodi v skupino »(.+)«\.\*\*$/s))) {
          const map = najdi(g.topics[0], [m[1]], [m[2]]);
          assert.ok(map, where);
          const drzi = map.get(m[1]) === m[2];
          assert.equal(options[index], drzi ? "Drži" : "Ne drži", where);
          preverjeno.drzi++;
        } else if ((m = t.text.match(/^Kateri primer sodi v skupino »(.+)«\?$/))) {
          const map = najdi(g.topics[0], options, [m[1]]);
          assert.ok(map, where);
          options.forEach((o, i) => assert.equal(map.get(o) === m[1], i === index, `${where}: ${o}`));
          preverjeno.izbira++;
        } else if ((m = t.text.match(/^Kateri primer \*\*ne sodi\*\* v skupino »(.+)«\?$/))) {
          const map = najdi(g.topics[0], options, [m[1]]);
          assert.ok(map, where);
          options.forEach((o, i) => assert.equal(map.get(o) !== m[1], i === index, `${where}: ${o}`));
          preverjeno.ne++;
        } else if ((m = t.text.match(/^Kateri par \(primer – skupina\) je \*\*(pravilen|napačen)\*\*\?$/))) {
          const pari = options.map((o) => o.split(" – "));
          const map = najdi(g.topics[0], pari.map((p) => p[0]), pari.map((p) => p[1]));
          assert.ok(map, where);
          pari.forEach(([card, k], i) => {
            const pravilen = map.get(card) === k;
            assert.equal(pravilen, m[1] === "pravilen" ? i === index : i !== index, `${where}: ${card}`);
          });
          preverjeno.par++;
        } else if ((m = t.text.match(/^Koliko od naštetih primerov sodi v skupino »(.+)«\?\n\n([\s\S]+)$/))) {
          const cards = m[2].split("\n").map((l) => l.replace(/^- /, ""));
          assert.equal(cards.length, 4, where);
          const map = najdi(g.topics[0], cards, [m[1]]);
          assert.ok(map, where);
          assert.equal(String(cards.filter((c) => map.get(c) === m[1]).length), options[index], where);
          preverjeno.stevilo++;
        } else if ((m = t.text.match(/^Katera trditev (drži|ne drži)\?$/))) {
          const map = najdi(g.topics[0], options, [m[1]]);
          assert.ok(map, where);
          options.forEach((o, i) => assert.equal(map.get(o) === m[1], i === index, `${where}: ${o}`));
          preverjeno.trditev++;
        } else if ((m = t.text.match(/^Koliko od naštetih trditev (drži|ne drži)\?\n\n([\s\S]+)$/))) {
          const cards = m[2].split("\n").map((l) => l.replace(/^- /, ""));
          const map = najdi(g.topics[0], cards, [m[1]]);
          assert.ok(map, where);
          assert.equal(String(cards.filter((c) => map.get(c) === m[1]).length), options[index], where);
          preverjeno.trditev++;
        } else assert.fail(`neznana oblika: ${t.text}`);
      }
  for (const [k, n] of Object.entries(preverjeno)) assert.ok(n > 50, `oblika ${k} premalo preverjena: ${n}`);
});

test("generatorji oblik: primeri v skupini »oboje« (sodijo v obe skupini) so izpuščeni", () => {
  let n = 0;
  for (const set of ["fotosinteza", "s1-mejoza", "s4-energetika", "b8-celice"]) {
    const def = SETS[set];
    const obe = def.cats.find(([, ime]) => ["oboje", "obe", "oba", "vse tri"].includes(ime))[0];
    const prekriva = def.items.filter((i) => i[1] === obe).map((i) => cap(i[0]));
    assert.ok(prekriva.length > 0, set);
    const g = OBLIKE.find((x) => (NAR_TOPIC_SETS[x.topics[0]] || []).includes(set) || JSON.stringify(SIM_TOPICS[x.topics[0]] || "").includes(`"set":"${set}"`));
    assert.ok(g, set);
    for (let level = 1; level <= 3; level++)
      for (let seed = 1; seed <= 400; seed++) {
        const t = generateTask(g.topics[0], level, seed * 53, "sl", null, g.id);
        const vse = [t.text, ...t.answer.options].join("\n");
        if (!def.items.some((i) => vse.includes(cap(i[0])))) continue; // tema ima lahko več naborov
        n++;
        for (const p of prekriva) assert.ok(!vse.includes(p), `${g.id} L${level} seme ${seed}: ${p}`);
      }
  }
  assert.ok(n > 50, `premalo nalog: ${n}`);
});

test("generatorji oblik: sporni primeri in nabori z nezanesljivimi skupinami so izpuščeni", () => {
  const sporni = JSON.parse(readFileSync(new URL("../../server/practice/generators/razvrscanje-sporni.json", import.meta.url), "utf8"));
  assert.ok(Object.keys(sporni.primeri).length >= 20 && sporni.nabori.length >= 2);
  for (const n of sporni.nabori) assert.equal(pripraviNabor(n), null, n);
  const imenaNaborov = (topic) => NAR_TOPIC_SETS[topic] || (Array.isArray(SIM_TOPICS[topic]?.[0]) ? SIM_TOPICS[topic] : [SIM_TOPICS[topic]]).filter((x) => x?.[0] === "uvrsti").map((x) => x[2].set);
  let preverjeno = 0;
  for (const g of OBLIKE) {
    const imena = imenaNaborov(g.topics[0]);
    const izlocene = new Set();
    for (const n of imena) for (const c of sporni.primeri[n] || []) izlocene.add(cap(c));
    // primer, ki je v drugem naboru iste teme brez izločitve, sme ostati
    for (const n of imena) if (!sporni.nabori.includes(n)) for (const i of SETS[n].items) if (!(sporni.primeri[n] || []).map((c) => c.toLowerCase()).includes(i[0].toLowerCase())) izlocene.delete(cap(i[0]));
    if (!izlocene.size) continue;
    for (let level = 1; level <= 3; level++)
      for (let seed = 1; seed <= 60; seed++) {
        const t = generateTask(g.topics[0], level, seed * 71, "sl", null, g.id);
        const vse = `${t.text}\n${t.answer.options.join("\n")}`;
        for (const c of izlocene) assert.ok(!vse.includes(c), `${g.id} L${level} seme ${seed}: sporni primer ${c}`);
        preverjeno++;
      }
  }
  assert.ok(preverjeno > 500, `premalo nalog: ${preverjeno}`);
  // sporni primeri iz datoteke obstajajo v naborih (tipkarska napaka bi tiho pustila primer v igri)
  for (const [n, cards] of Object.entries(sporni.primeri)) for (const c of cards) assert.ok(SETS[n].items.some((i) => i[0].toLowerCase() === c.toLowerCase()), `${n}: ${c}`);
});

test("generatorji oblik: isto seme da isto nalogo", () => {
  for (const g of OBLIKE.slice(0, 20)) {
    const a = generateTask(g.topics[0], 2, 4242, "sl", null, g.id);
    const b = generateTask(g.topics[0], 2, 4242, "sl", null, g.id);
    assert.deepEqual(a, b, g.id);
  }
});
