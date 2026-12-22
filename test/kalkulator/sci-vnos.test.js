// Vnos znanstvenega kalkulatorja je viden samo kot lep zapis s kazalcem (j, 5. 11.; pregled #457).
import { test } from "node:test";
import assert from "node:assert/strict";
import katex from "katex";
import { readFileSync } from "node:fs";
import { entryBase, entryTex, caretTex, caretStops, stopsTex, stripCaret, complete, analyzeLive, CARET, HOLE, TRUST } from "../../public/graph/sci-vnos.js";
import { previewTex } from "../../public/graph/scisolve.js";
import { functionDef } from "../../public/graph/scicore.js";

const env = { vars: {}, funcs: {}, ans: 0, deg: true, grad: false, comma: true };
const carets = (tex) => tex.split(CARET).length - 1;
const render = (tex) => katex.renderToString(tex, { throwOnError: true, strict: "ignore", trust: TRUST });
// za vsak položaj kazalca: natanko en kazalec, zapis brez kazalca je enak zapisu besedila, KaTeX ga izriše
function everyCaret(text, expected, e = env) {
  const base = entryBase(text, e);
  assert.ok(base?.ok, text);
  for (let p = 0; p <= text.length; p++) {
    const tex = caretTex(base, p);
    assert.equal(carets(tex), 1, `${text} @${p}: ${tex}`);
    assert.equal(stripCaret(tex), expected, `${text} @${p}: kazalec spremeni zapis`);
    render(tex);
  }
}

test("kazalec je samostojen atom: zapis brez kazalca je enak previewTex(besedilo) na vsakem položaju", () => {
  for (const t of ["1/2", "2^(10)", "√(2)+3", "12345", "sin(30)", "2+3", "x³−8", "2,5+1"]) everyCaret(t, previewTex(t, env));
  // razstavi gre po poti predogleda (ukaz CAS), ne po previewTex, ki ime razbije na črke
  const r = analyzeLive("razstavi(x^3-8)", env);
  assert.match(r.tex, /\\operatorname\{razstavi\}/);
  everyCaret("razstavi(x^3-8)", r.tex);
});

test("kazalec stoji tam, kjer je v besedilu (ulomek, potenca, število, ime funkcije)", () => {
  const at = (t, p) => entryTex(t, p, env).tex.replace(CARET, "‸");
  assert.equal(at("1/2", 2), "\\frac{1}{‸2}");
  assert.equal(at("1/2", 1), "\\frac{1‸}{2}");
  assert.equal(at("12345", 2), "12‸345");
  assert.equal(at("2^(10)", 1), "2‸^{10}");
  assert.equal(at("2^(10)", 3), "2^{‸10}");
  assert.equal(at("2^(10)", 6), "2^{10}‸");
  assert.equal(at("2+3", 0), "‸2+3");
  assert.equal(at("sin(30)", 4), "\\sin\\left(‸30\\right)");
  for (const p of [1, 2]) assert.ok(!/s.*‸.*in|\\sin‸?[a-z]/.test(at("sin(30)", p)), at("sin(30)", p)); // ime funkcije ostane celo
  assert.equal(at("x³−8", 2), "x^{3}‸-8");
});

test("ukazi, kemija, lastne funkcije in decimalna vejica gredo po isti poti kot predogled", () => {
  const tex = (t, e = env, p) => stripCaret(entryTex(t, p ?? t.length, e).tex);
  assert.match(tex("razstavi(x³−8)"), /^\\operatorname\{razstavi\}\\left\(x\^\{3\}-8\\right\)$/);
  assert.match(tex("limita(sin(x)/x;x;0)"), /^\\lim\\limits_\{x \\to 0\}/);
  assert.equal(tex("f(x)=x^2"), "f\\left(x\\right) = x^{2}");
  assert.equal(tex("M(H2O)"), "M(\\mathrm{H_{2}O})");
  const f = functionDef("f(x)=x^2+1");
  assert.equal(tex("f(2)", { ...env, funcs: { f } }), "f\\left(2\\right)");
  assert.equal(tex("2.5+1"), "2{,}5+1", "slovenščina: vejica");
  assert.equal(tex("2.5+1", { ...env, comma: false }), "2.5+1", "angleščina: pika");
  for (const t of ["razstavi(x³−8)", "limita(sin(x)/x;x;0)", "M(H2O)", "∫(x;0;1)", "d/dx(x^2)"]) everyCaret(t, tex(t));
  // nedokončan ukaz: ime ukaza, ne črke
  assert.match(entryTex("razstavi(", 9, env).tex, /^\\operatorname\{razstavi\}\\left\(/);
});

test("za operatorjem s kazalcem se vidita znak in prazen okvirček", () => {
  const e = entryTex("2×", 2, env);
  assert.ok(e.ok);
  assert.equal(e.tex, `2\\cdot${CARET} ${HOLE}`);
  assert.equal(entryTex("e^(", 3, env).tex, `e^{${CARET}${HOLE}}`);
  assert.equal(entryTex("5+", 2, env).tex, `5+${CARET}${HOLE}`);
  assert.match(entryTex("sin(", 4, env).tex, /^\\sin\\left\(.*sc-caret.*sc-hole.*\\right\)$/);
  assert.match(entryTex("(2+3)/", 6, env).tex, /^\\frac\{2\+3\}\{/);
  assert.equal(complete("sin(2+(3", "7").text, "sin(2+(3))");
  assert.equal(complete("2+", "7777").text, "2+7777");
  assert.equal(complete("2+", "7777").at(2), 2, "kazalec je pred okvirčkom");
});

test("samostojni kalkulator (mobilna aplikacija) ima spustne menije kot aplikacija: »Samodejno« cel pri 360 px", () => {
  const src = readFileSync(new URL("../../public/kalkulator.js", import.meta.url), "utf8");
  assert.match(src, /^import "\.\/dropdown\.js";$/m);
});

test("nerazčlenljivo besedilo ni surovo; vedno natanko en kazalec; merilne točke za dotik", () => {
  assert.equal(entryTex("", 0), null);
  for (const [t, c] of [["2x+3=7", 6], ["d/dx(x^2", 8], ["∫(x;0;", 6], ["3;", 2], ["))", 1], ["x$#", 3], ["5ee^(e", 3]]) {
    const e = entryTex(t, c, env);
    assert.ok(e && carets(e.tex) === 1, `${t}: ${e && e.tex}`);
    render(e.tex);
  }
  const base = entryBase("1/2+3", env);
  const stops = caretStops(base);
  assert.deepEqual(stops.map((s) => s.p), [0, 1, 2, 3, 4, 5]);
  const html = render(stopsTex(base));
  assert.equal((html.match(/data-evk-p=/g) || []).length, stops.length);
});

test("oklepaj, ki ga vtipka učenec, ostane viden (pregled #457)", () => {
  assert.notEqual(entryTex("2×(", 3, env).tex, entryTex("2×", 2, env).tex);
  for (const t of ["2×(", "(2+3", "(", "((1+2)", "1/(2+3"]) {
    const e = entryTex(t, t.length, env);
    assert.match(stripCaret(e.tex), /\\left\(/, t);
    assert.match(stripCaret(e.tex), /\\right\./, t);
    render(e.tex);
  }
  assert.match(entryTex("(2+3", 4, env).tex, /^\\left\( ?2\+3/);
  // kazalec pred in za oklepajem: natanko en kazalec, TeX se izriše
  const base = entryBase("(2+3", env);
  for (let p = 0; p <= 4; p++) {
    const tex = caretTex(base, p);
    assert.equal(carets(tex), 1);
    render(tex);
  }
  // učenčev zaklepaj ostane kot prej
  assert.equal(stripCaret(entryTex("(2+3)", 5, env).tex), previewTex("(2+3)", env));
});

test("kazalec pred ^ ne dvigne eksponenta (\\smash)", () => {
  assert.match(CARET, /\\smash/);
  const sup = (tex) => (/class="msupsub"[\s\S]*?top:\s*(-?[\d.]+em)/.exec(katex.renderToString(tex, { trust: TRUST })) || [])[1];
  assert.equal(sup(`x${CARET}^{2}`), sup("x^{2}"));
  assert.ok(sup("x^{2}"), "izmerjen odmik eksponenta");
});

// AUDIT-003: zapis predloge prestavi reže (meje pred integrandom), dotik in kazalec morata ostati v pravi reži
test("∫(f;a;b), limita(f;x;a), integriraj(f): vsaka vidna reža ima svoj položaj v besedilu (AUDIT-003)", () => {
  const where = (text, p) => {
    const tex = caretTex(entryBase(text, env), p).replace(CARET, "‸");
    return tex;
  };
  // kazalec v integrandu je pri integrandu, v spodnji meji v podpisu, v zgornji v nadpisu, za predlogo za dx
  assert.equal(where("∫(x;0;2)", 2), "\\int_{0}^{2}‸x\\,dx");
  assert.equal(where("∫(x;0;2)", 3), "\\int_{0}^{2}x‸\\,dx");
  assert.equal(where("∫(x;0;2)", 4), "\\int_{‸0}^{2}x\\,dx");
  assert.equal(where("∫(x;0;2)", 5), "\\int_{0‸}^{2}x\\,dx");
  assert.equal(where("∫(x;0;2)", 6), "\\int_{0}^{‸2}x\\,dx");
  assert.equal(where("∫(x;0;2)", 8), "\\int_{0}^{2}x\\,dx‸");
  const hole = HOLE;
  assert.equal(where("∫(;;)", 2), `\\int_{${hole}}^{${hole}}‸${hole}\\,dx`);
  assert.equal(where("∫(;;)", 3), `\\int_{‸${hole}}^{${hole}}${hole}\\,dx`);
  assert.equal(where("∫(;;)", 4), `\\int_{${hole}}^{‸${hole}}${hole}\\,dx`);
  // merilne točke (dotik): točka v podpisu da položaj v spodnji meji, v nadpisu v zgornji, pri integrandu v integrandu
  const slotOf = (text) => {
    const base = entryBase(text, env);
    const tex = stopsTex(base);
    const p = (re) => Number(re.exec(tex)?.[1]);
    return { lower: p(/\\int_\{\{\\htmlData\{evk-p=(\d+)\}/), upper: p(/\^\{\{\\htmlData\{evk-p=(\d+)\}/) };
  };
  assert.deepEqual(slotOf("∫(x;;2)"), { lower: 4, upper: 5 });
  assert.deepEqual(slotOf("∫(;;)"), { lower: 3, upper: 4 });
  assert.deepEqual(slotOf("∫(x²+1;−1;π)"), { lower: 7, upper: 10 });
  // nobena merilna točka ni sredi imena ukaza ali med ∫ in oklepajem (tam vnos pokvari ukaz)
  for (const t of ["∫(x;0;2)", "∫(;;)", "integriraj(x)", "limita(x; x; 0)", "limita(; x; )", "∫(∫(x;0;y);0;1)", "2∫(x;0;1)+3"]) {
    for (const s of caretStops(entryBase(t, env))) {
      assert.ok(!/[A-Za-zčšž]$/.test(t.slice(0, s.p)) || !/^[A-Za-zčšž(]/.test(t.slice(s.p)), `${t}: točka v imenu @${s.p}`);
      assert.ok(!t.slice(0, s.p).endsWith("∫"), `${t}: točka med ∫ in ( @${s.p}`);
    }
    const b = entryBase(t, env);
    everyCaret(t, b.hole ? b.tex.split(b.hole).join(HOLE) : b.tex);
  }
  // limita: x in a v podpisu, telo za njim; integriraj: kazalec na koncu je za dx
  assert.equal(where("limita(x; x; 0)", 13), "\\lim\\limits_{x \\to ‸0} x");
  assert.equal(where("limita(x; x; 0)", 7), "\\lim\\limits_{x \\to 0} ‸x");
  assert.equal(where("limita(x; x; 0)", 15), "\\lim\\limits_{x \\to 0} x‸");
  assert.equal(where("integriraj(x)", 13), "\\int x\\,dx‸");
  // ∑ in ∏: kazalec pred znakom je pred znakom (ne v spodnji meji), nikoli med spodnjo in zgornjo mejo
  assert.equal(where("∑_(n=1)^(5) n", 0), "‸\\sum_{n=1}^{5}n");
  assert.equal(where("∏_(n=1)^(5) n", 0), "‸\\prod_{n=1}^{5}n");
  for (let p = 0; p <= 13; p++) assert.ok(!where("∑_(n=1)^(5) n", p).includes("}‸^"), `∑ @${p}`);
});

test("root in logb: drugi argument je v zapisu pred prvim, kazalec sledi zapisu (AUDIT-022)", () => {
  const at = (s) => {
    const b = entryBase(s, { comma: true });
    return [...Array(s.length + 1).keys()].map((p) => b.place(p).at);
  };
  // logb(8;2) → \log_{2}\left(8\right): »8« je za »2«, konec besedila za zaklepajem
  const l = at("logb(8;2)");
  assert.ok(l[5] > l[7], "8 je v zapisu za osnovo 2");
  assert.equal(l[9], Math.max(...l));
  // root(16;4) → \sqrt[4]{16}: indeks pred korenjencem
  const r = at("root(16;4)");
  assert.ok(r[8] < r[5], "4 je pred 16");
  assert.equal(r[10], Math.max(...r));
  assert.equal(r[0], 0, "pred korenom je kazalec pred \\sqrt");
});

// j, 27. 11. (iPad): »na ulomkih ne morem vnesti več členov«: 3, ÷, ◀, x, +, 1 je dalo 3x + 1/□ namesto (3x+1)/□.
test("ulomek: + ali − na koncu števca ostane nad ulomkovo črto", async () => {
  const { pressKey } = await import("../../public/graph/sci-vnos.js");
  const env = { vars: {}, funcs: {}, ans: 0, deg: true, comma: true };
  const run = (keys) => {
    let [t, s] = ["", 0];
    for (const k of keys) {
      if (k === "◀") {
        s--;
        continue;
      }
      const r = pressKey(t, s, k, env);
      assert.ok(r, `${keys.join(" ")}: ${k} zavrnjen pri ${t}`);
      [t, s] = [r.text, r.pos];
    }
    return [t, s];
  };
  assert.deepEqual(run(["3", "÷", "◀", "x", "+", "1"]), ["(3x+1)÷", 5]);
  assert.deepEqual(run(["3", "x", "÷", "◀", "−", "2"]), ["(3x−2)÷", 5]);
  assert.deepEqual(run(["2", "+", "3", "x", "÷", "◀", "+", "1"]), ["2+(3x+1)÷", 7]); // števec je le 3x
  assert.deepEqual(run(["3", "÷", "◀", "x", "+", "1", "+", "y"]), ["(3x+1+y)÷", 7]); // že v oklepaju: nov člen gre noter
  // brez spremembe: za ulomkom (6 ÷ 2 + 1 = 4), prazen števec (− je predznak), sredi števca
  assert.deepEqual(run(["6", "÷", "2", "+", "1"]), ["6÷2+1", 5]);
  assert.deepEqual(run(["÷", "◀", "−", "2"]), ["−2÷", 2]);
  assert.deepEqual(run(["3", "x", "÷", "◀", "◀", "+", "1"]), ["3+1x÷", 3]);
  // enomestni minus pred števcem je del števca (pregled F): −3+1 nad črto, ne −(3+1)
  assert.deepEqual(run(["−", "3", "÷", "◀", "+", "1"]), ["(−3+1)÷", 5]);
  assert.deepEqual(run(["x", "=", "−", "3", "÷", "◀", "+", "1"]), ["x=(−3+1)÷", 7]);
  assert.deepEqual(run(["2", "+", "−", "3", "÷", "◀", "+", "1"]), ["2+(−3+1)÷", 7]);
  // sredi d/dx( (dotik): brez ovijanja
  assert.equal(pressKey("d/dx(x)", 1, "+", env)?.text?.startsWith("(d"), false);
});
