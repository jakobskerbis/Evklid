// AUDIT-320: trije generatorji so imeli napačen sprejeti odgovor. Piramida z a = 10 in v = 24 nima v_s = 26 (trojica
// [10, 24, 26] ni upoštevala polovice roba), 9,075 € in 8195,835 € pa sta se zaradi dvojiškega zapisa zaokrožila navzdol.
import test from "node:test";
import assert from "node:assert/strict";
import { GENERATORS, generateTask } from "../../server/practice/index.js";
import { checkAnswer, fmt, roundHalfUp } from "../../server/practice/check.js";
import { spremenjenGenerator } from "../../server/practice/odtis.js";
import { razlicice } from "../pomocniki/razlicice.mjs";

const gen = (id) => GENERATORS.find((x) => x.id === id);
const naloga = (id, level, seme, [tema, razred] = [gen(id).topics[0], gen(id).minYear ?? gen(id).maxYear ?? null]) => generateTask(tema, level, seme, "sl", razred, id);
const podatek = (t, ime) => {
  const x = t.data.given.find((d) => d.startsWith(`${ime} = `));
  return x && /-?[\d{},]+/.exec(x.slice(ime.length + 3))[0].replace("{,}", ".");
};
// Decimalni zapis kot ulomek celih števil: "36.3" → [363n, 10n]. Računamo natančno, brez dvojiškega zapisa.
const ulomek = (s) => {
  const [c, d = ""] = s.split(".");
  return [BigInt(c + d), 10n ** BigInt(d.length)];
};
const naCent = ([a, b]) => Number((200n * a + b) / (2n * b)) / 100; // pozitivna števila, polovica navzgor
const sprejme = (t, x) => checkAnswer(t.answer, `${fmt(x, 2)} €`).kind === "correct";

test("AUDIT-320: višina stranske ploskve piramide je vs² = v² + (a/2)²", () => {
  const trojice = new Set();
  for (const raz of razlicice(gen("telesa-druge"))) for (const level of [2, 3]) for (let seme = 1; seme <= 300; seme++) {
    const t = naloga("telesa-druge", level, seme, raz);
    const [a, v, vs] = ["a", "v", "v_s"].map((x) => Number(podatek(t, x) ?? NaN));
    if (!/štiristrana piramida/.test(t.text) || !(a && v)) continue;
    const s = vs || (/višina stranske ploskve/.test(t.text) ? t.answer.value : NaN);
    if (!s) continue;
    assert.equal(s * s, v * v + (a / 2) ** 2, `${level}/${seme}: ${t.text}`);
    trojice.add(`${a} ${v} ${s}`);
  }
  assert.ok(trojice.size >= 6 && trojice.has("20 24 26"), [...trojice].join("; "));
});

test("AUDIT-320: odstotni račun zaokroži natančno polovico centa navzgor", () => {
  let polovic = 0;
  for (const level of [1, 2, 3]) for (let seme = 1; seme <= 1500; seme++) {
    const t = naloga("odstotki", level, seme);
    if (t.answer.unit !== "€") continue;
    const [p, [c, d]] = [BigInt(podatek(t, "p")), ulomek(podatek(t, "c"))];
    const tocno = [(/popusta/.test(t.text) ? 100n - p : p) * c, 100n * d];
    if ((200n * tocno[0]) % tocno[1] === 0n && (100n * tocno[0]) % tocno[1] !== 0n) polovic += 1;
    assert.equal(roundHalfUp(t.answer.value, 2), naCent(tocno), `${level}/${seme}: ${t.text}`);
  }
  assert.ok(polovic > 20, `${polovic}`);
  const t = naloga("odstotki", 2, 212); // 25 % od 36,3 € = 9,075 €
  assert.ok(sprejme(t, 9.08) && !sprejme(t, 9.07));
});

test("AUDIT-279: »Koliko je p % od c?« pove zaokroževanje, kadar izid ni na cent natančen", () => {
  let zaokrozenih = 0;
  for (let seme = 1; seme <= 400; seme++) {
    const t = naloga("odstotki", 2, seme);
    if (!/^Koliko je/.test(t.text)) continue;
    const [c, d] = ulomek(podatek(t, "c"));
    const [a, b] = [BigInt(podatek(t, "p")) * c, 100n * d];
    const cel = (100n * a) % b === 0n;
    assert.equal(/zaokroži na cente/.test(t.text), !cel, `${seme}: ${t.text}`);
    assert.equal(checkAnswer(t.answer, `${String(Number(a) / Number(b)).replace(".", ",")} €`).kind, cel ? "correct" : "rounding", `${seme}: nezaokrožen izid je pravilen izračun, manjka le zaokrožitev`);
    assert.ok(sprejme(t, naCent([a, b])), `${seme}: na cente`);
    if (!cel) zaokrozenih += 1;
  }
  assert.ok(zaokrozenih > 50, `${zaokrozenih}`);
});

test("AUDIT-320: ostanek dolga zaokroži natančno polovico centa navzgor", () => {
  let nalog = 0;
  for (let seme = 1; seme <= 1500; seme++) {
    const t = naloga("mat-ss4-matura-anuitete", 2, seme);
    if (!/Koliko dolga ostane/.test(t.text)) continue;
    const [G, k] = [BigInt(podatek(t, "G_0")), Number(podatek(t, "k"))];
    const [[a, da], [p, dp]] = [ulomek(podatek(t, "a")), ulomek(podatek(t, "p"))];
    const [q, dq] = [100n * dp + p, 100n * dp]; // r = 1 + p/100
    let [D, i] = [G * da, 1n]; // vsako leto D → D · r − a, imenovalec da · i
    for (let j = 0; j < k; j++) [D, i] = [D * q - a * i * dq, i * dq];
    assert.equal(roundHalfUp(t.answer.value, 2), naCent([D, da * i]), `${seme}: ${t.text}`);
    nalog += 1;
  }
  assert.ok(nalog > 300, `${nalog}`);
  const t = naloga("mat-ss4-matura-anuitete", 2, 324); // 8195,835 €
  assert.ok(sprejme(t, 8195.84) && !sprejme(t, 8195.83));
});

test("AUDIT-320: naloge iz starega paketa s spremenjenim odgovorom ostanejo brez sodbe", () => {
  for (const id of ["odstotki", "mat-ss4-matura-anuitete", "telesa-druge"]) assert.ok(spremenjenGenerator(id), id);
});
