// Naloga na strani (ideja 12): zapis predmeta (strežnik in odjemalec enako), ključi nalog vseh Evklidovih pol,
// štetje točk in izris (public/zvezek/naloga.js, server/zvezek.js cistPredmet).
import { test } from "node:test";
import assert from "node:assert/strict";
import { readdirSync, readFileSync } from "node:fs";
import { cistPredmet, NALOGA_VNOS as VNOS_S, cistiTockeNaloge as tockeS, MAX_BESEDILA as MAX_S } from "../server/zvezek.js";
import { predmetIzZapisa, cistiTockeNaloge, zmoreIzbor } from "../public/zvezek/evklid.js";
import { NALOGA_VNOS, MAX_BESEDILA, nalogePole, kljucNaloge, kljucDela, vsotaTock, htmlNaloge, htmlTockovnika, htmlFotoNaloge, povzetek, popraviPrepis, deliNaloge } from "../public/zvezek/naloga.js";

const pole = readdirSync(new URL("../content/exam-papers/", import.meta.url))
  .filter((f) => f.endsWith(".json"))
  .map((f) => JSON.parse(readFileSync(new URL(`../content/exam-papers/${f}`, import.meta.url), "utf8")));

test("naloga: strežnik in odjemalec sprejmeta isto obliko, drugo zavrneta", () => {
  assert.equal(String(NALOGA_VNOS), String(VNOS_S));
  const n = { vrsta: "naloga", id: "pn1", x: 20, y: 20, w: 760, h: 240, vnos: "MATURA-MAT-OR-2025-spomladanski#1-A1", c: 1 };
  assert.deepEqual(cistPredmet(n), n);
  const t = { ...n, tocke: { a: 2, b: 0, "-": 1 } };
  assert.deepEqual(cistPredmet(t), t);
  // velika naloga: pomanjšana na višino strani (m v odstotkih)
  const m = { ...n, h: 1080, m: 45 };
  assert.deepEqual(cistPredmet(m), m);
  // naloga pole v zvezku (funkcija 13): točkovnik zaklenjen do oddaje
  const z = { ...n, pz: 1, zc: 29400000 };
  assert.deepEqual(cistPredmet(z), z);
  const od = { ...n, pz: 2, zc: 29400000, tocke: { a: 1 } };
  assert.deepEqual(cistPredmet(od), od);
  for (const p of [n, t, m, z, od]) assert.deepEqual(predmetIzZapisa(p), cistPredmet(p));
  for (const slab of [{ pz: 0 }, { pz: 3 }, { pz: true }, { pz: "1" }, { zc: 5 }, { pz: 1, zc: -1 }, { pz: 1, zc: 1.5 }, { pz: 1, zc: "1" }]) {
    assert.equal(cistPredmet({ ...n, ...slab }), null, JSON.stringify(slab));
    assert.equal(predmetIzZapisa({ ...n, ...slab }), null, JSON.stringify(slab));
  }
  const slabi = [
    { ...n, vnos: "MA#1" },
    { ...n, vnos: "MATURA-MAT#" },
    { ...n, vnos: "../x#A1" },
    { ...n, vnos: "MATURA-MAT-OR-2025-spomladanski#a1" },
    { ...n, w: 20 },
    { ...n, h: 5000 },
    { ...n, tocke: {} },
    { ...n, tocke: { a: 1.5 } },
    { ...n, tocke: { a: -1 } },
    { ...n, tocke: { a: 21 } },
    { ...n, tocke: { ab: 1 } },
    { ...n, tocke: [1] },
    { ...n, m: 100 },
    { ...n, m: 20 },
    { ...n, m: 50.5 },
    { ...n, tocke: Object.fromEntries("abcdefghijklm".split("").map((k) => [k, 1])) },
  ];
  for (const p of slabi) {
    assert.equal(cistPredmet(p), null, JSON.stringify(p));
    assert.equal(predmetIzZapisa(p), null, JSON.stringify(p));
  }
  assert.deepEqual(cistiTockeNaloge({ a: 3 }), tockeS({ a: 3 }));
  // naloga se ne ustvari iz izbora z lasom (le gumb v traku strani)
  assert.ok(!zmoreIzbor([{ o: "pero" }]).includes("naloga"));
});

test("naloga: vsaka naloga vsake Evklidove pole ima veljaven zapis, deli in točke v mejah", () => {
  assert.ok(pole.length > 10);
  for (const paper of pole)
    for (const tk of paper.tasks) {
      const vnos = `${paper.id}#${kljucNaloge(tk)}`;
      assert.match(vnos, NALOGA_VNOS, vnos);
      const deli = deliNaloge(tk);
      assert.ok(deli.length >= 1 && deli.length <= 12, vnos);
      assert.equal(new Set(deli.map((d) => d.kljuc)).size, deli.length, `ključi delov: ${vnos}`);
      const tocke = Object.fromEntries(deli.map((d) => [d.kljuc, d.max]));
      assert.deepEqual(cistiTockeNaloge(tocke), tocke, vnos);
    }
});

test("naloga: vsota točk po točkovniku, naloga na strani brez rešitev, točkovnik v okencu (samo branje brez gumbov ±)", () => {
  const tk = { pola: 1, section: "B", n: 2, intro: "Dana je $f$.", parts: [
    { id: "a", points: 2, format: "open", text: "Ničle", answer: "$x=1$", scoring: "1 t. za …" },
    { id: "b", points: 3, format: "choice", text: "Izberi", choices: ["A1", "B1"], answer: "B" },
  ] };
  assert.equal(kljucNaloge(tk), "1-B2");
  assert.equal(kljucDela({ id: "" }), "-");
  assert.deepEqual(vsotaTock(tk), { got: 0, max: 5, ocenjeno: false });
  assert.deepEqual(vsotaTock(tk, { a: 2, b: 9 }), { got: 5, max: 5, ocenjeno: true }, "največ toliko, kot jih da del");
  const t = (k, v = {}) => `${k}(${Object.values(v).join("/")})`;
  const esc = (s) => String(s).replace(/[&<>"]/g, (c) => `&#${c.charCodeAt(0)};`);
  const rich = (s) => `<span>${esc(s)}</span>`;
  const naloga = htmlNaloge({ id: "X" }, tk, { rich, esc, t, vir: "Matura <MAT>", tocke: { a: 1 } });
  assert.ok(naloga.includes("data-n-tockovnik") && !naloga.includes("data-n-del") && !naloga.includes("zv.task.answer"), "rešitve niso na strani");
  assert.ok(naloga.includes("Matura &#60;MAT&#62;"), "oznaka pole je ubežana");
  assert.ok(naloga.includes('type="A"'), "izbirni odgovori");
  assert.ok(naloga.includes("zv.task.sum(1/5)"), "vsota v glavi");
  const tock = htmlTockovnika(tk, { rich, esc, t, tocke: { a: 1 } });
  assert.equal((tock.match(/data-n-del=/g) || []).length, 4);
  assert.ok(tock.includes("1 / 2") && tock.includes("– / 3"));
  assert.ok(tock.includes("zv.task.answer") && tock.includes("zv.task.scoring") && tock.includes("zv.task.sum(1/5)"));
  assert.ok(tock.includes('data-n-stej="a"') && tock.includes('data-n-stej="b"'));
  const branje = htmlTockovnika(tk, { rich, esc, t, samoBranje: true });
  assert.ok(branje.includes("zv.task.answer") && !branje.includes("data-n-del"));
});

test("naloga s fotografije (ideja 13): besedilo z novimi vrsticami, enako na strežniku in odjemalcu, izris", () => {
  assert.equal(MAX_BESEDILA, MAX_S);
  const f = { vrsta: "foto", id: "pf1", x: 20, y: 20, w: 760, h: 180, vnos: "Reši enačbo 2x+3=7", besedilo: "Reši enačbo $2x+3=7$.\na) Preizkusi.\tb) Nariši.", c: 1 };
  assert.deepEqual(cistPredmet(f), f);
  const fs = { ...f, sl: 1 };
  assert.deepEqual(cistPredmet(fs), fs);
  for (const p of [f, fs]) assert.deepEqual(predmetIzZapisa(p), cistPredmet(p));
  for (const p of [
    { ...f, besedilo: "" },
    { ...f, besedilo: "  " },
    { ...f, besedilo: "a\rb" },
    { ...f, besedilo: "a\u0000b" },
    { ...f, besedilo: "x".repeat(MAX_BESEDILA + 1) },
    { ...f, besedilo: 5 },
    { ...f, sl: true },
    { ...f, w: 50 },
    { ...f, vnos: "a\nb" },
  ]) {
    assert.equal(cistPredmet(p), null, JSON.stringify(p).slice(0, 80));
    assert.equal(predmetIzZapisa(p), null, JSON.stringify(p).slice(0, 80));
  }
  assert.ok(!zmoreIzbor([{ o: "pero" }]).includes("foto"));
  assert.equal(povzetek("Reši $\\frac{1}{2}x = 3$\nin  preveri."), "Reši 12x = 3 in preveri.");
  const t = (k) => k;
  const esc = (s) => String(s).replace(/[&<>"]/g, (c) => `&#${c.charCodeAt(0)};`);
  const html = htmlFotoNaloge(fs, { rich: (s) => `<div>${esc(s)}</div>`, esc, t });
  assert.ok(html.includes("zv.photo.title") && html.includes("zv.photo.source") && html.includes("zv.photo.figure"));
  assert.ok(!htmlFotoNaloge(f, { rich: esc, esc, t }).includes("zv.photo.figure"));
});

test("prepis s fotografije: ukazi LaTeX, ki jih je JSON spremenil v krmilne znake, se vrnejo; strežnik stran sprejme", () => {
  // »\frac«, »\beta«, »\theta«, »\right« in »\neq« brez podvojene poševnice v JSON
  const surov = JSON.parse('{"t":"Izračunaj $\\frac{1}{2} + \\beta \\theta (x\\right) \\neq 0$.\\r\\na) Preveri."}').t;
  assert.ok(/[\u0008\u000c\t\r]/.test(surov));
  const b = popraviPrepis(surov);
  assert.equal(b, "Izračunaj $\\frac{1}{2} + \\beta \\theta (x\\right) \\neq 0$.\na) Preveri.");
  assert.equal(popraviPrepis("a\u0001b\u007fc\td"), "abc d");
  const f = { vrsta: "foto", id: "pf2", x: 20, y: 20, w: 760, h: 1080, m: 70, vnos: "x", besedilo: b, c: 1 };
  assert.deepEqual(cistPredmet(f), f);
  assert.deepEqual(predmetIzZapisa(f), cistPredmet(f));
  assert.equal(cistPredmet({ ...f, m: 120 }), null);
});

test("pola v zvezku (funkcija 13): zaklenjena naloga ima »Oddaj polo« namesto točkovnika in brez vsote", () => {
  const paper = pole.find((x) => x.id === "MATURA-MAT-OR-2025-spomladanski");
  const tk = paper.tasks[0];
  const o = { rich: (x) => x, esc: (x) => String(x), t: (k) => k };
  const odprta = htmlNaloge(paper, tk, { ...o, tocke: { [kljucDela(tk.parts[0])]: 1 } });
  assert.match(odprta, /data-n-tockovnik/);
  assert.match(odprta, /zv-n-vsota/);
  const zaprta = htmlNaloge(paper, tk, { ...o, tocke: { [kljucDela(tk.parts[0])]: 1 }, zaklenjeno: true });
  assert.doesNotMatch(zaprta, /data-n-tockovnik|zv-n-vsota/);
  assert.match(zaprta, /data-n-oddaj/);
  // odgovori niso v besedilu naloge (le v točkovniku)
  for (const del of tk.parts) if (del.answer) assert.ok(!zaprta.includes(del.answer), "odgovor ni viden");
});

test("AUDIT-305: podvojena stran pole šteje v seštevku pole enkrat (prva po vrsti strani)", () => {
  const n = (vnos, tocke, pz = 2) => ({ vrsta: "naloga", id: vnos + tocke, vnos, pz, tocke });
  const strani = [
    { predmeti: [n("M251-1#A1", { "-": 2 })] },
    { predmeti: [n("M251-1#A2", { "-": 1 }), { vrsta: "racun", id: "r" }] },
    { predmeti: [n("M251-1#A1", { "-": 0 })] }, // podvojena 1. stran
    { predmeti: [n("M251-1#A3", {}, 1), n("M999-1#A1", {})] }, // neoddana in druga pola
  ];
  assert.deepEqual(nalogePole(strani, "M251-1").map((p) => [p.vnos, p.tocke["-"]]), [["M251-1#A1", 2], ["M251-1#A2", 1]]);
});
