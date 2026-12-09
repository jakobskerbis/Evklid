// Široke formule in tabele v lekcijah (public/sirina.js, public/textbook.css; j 2026-10-31).
// Celoten videz v brskalniku preverja scripts/vsebina/preveri-videz-lekcij.cjs.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { MIN, pomanjsaj, mestoFormule } from "../../public/sirina.js";
import { appIzvor } from "../pomocniki/app-izvor.js"; // public/app.js z deli v public/aplikacija/

const pub = (f) => fs.readFileSync(path.join(import.meta.dirname, "..", "..", "public", f), "utf8");

test("textbook icon size never applies to KaTeX svgs (root sign kept its bar)", () => {
  const rule = pub("textbook.css").split("\n").find((l) => l.startsWith(".textbook svg"));
  assert.ok(rule, "pravilo za ikone");
  assert.match(rule, /:not\(\.katex svg\)/);
});

// Element, katerega širina raste s pisavo (kot formula ali tabela).
function fake(natural, base = 20) {
  const el = { style: { fontSize: "" } };
  const size = () => (el.style.fontSize ? parseFloat(el.style.fontSize) : base);
  globalThis.getComputedStyle = () => ({ fontSize: `${size()}px` });
  return { el, meri: () => (natural * size()) / base };
}

test("too wide: shrinks just enough to fit", () => {
  const { el, meri } = fake(330);
  pomanjsaj(el, 300, meri);
  assert.ok(meri() <= 301, `širina ${meri()}`);
  assert.ok(parseFloat(el.style.fontSize) > 20 * 0.85);
});

test("far too wide: stops at the minimum size and leaves the rest to the scrollbar", () => {
  const { el, meri } = fake(900);
  pomanjsaj(el, 300, meri);
  assert.equal(Number(parseFloat(el.style.fontSize).toFixed(1)), 20 * MIN);
  assert.ok(meri() > 300);
});

test("fits already: size is left alone (and an old size is cleared)", () => {
  const { el, meri } = fake(200);
  el.style.fontSize = "16px";
  pomanjsaj(el, 300, meri);
  assert.equal(el.style.fontSize, "");
});

test("lesson and »Razloži drugače« both get fitted", () => {
  const js = pub("ucenje/textbook.js");
  // Lekcija in vsak korak, ki se izriše pozneje (#9: wireContent(box), nato wireContent(korak)).
  assert.match(js, /const wireContent = \(root\) => \{\n\s+wireFormulas\(root\);\n\s+prilagodiSirino\(root\);/);
  assert.match(js, /wireContent\(box\);/);
  assert.match(js, /stepInner\(Number\(el\.dataset\.step\)\)\);\n\s+wireContent\(el\);/);
  assert.match(js, /wireFormulas\(altBody\);\n\s+prilagodiSirino\(altBody\);/);
});

test("an inline formula never breaks across two lines", () => {
  assert.match(pub("textbook.css"), /^\.textbook \.katex \{ white-space: nowrap; \}$/m);
});

test("a setting with only a few values is buttons, not a slider (axis sliders stay sliders)", async () => {
  const { GUMBI_DO } = await import("../../public/sim/kit.js");
  assert.ok(GUMBI_DO >= 4 && GUMBI_DO <= 8);
  const kit = pub("sim/kit.js");
  assert.match(kit, /n <= GUMBI_DO && !wrap\.classList\.contains\("axis-slider"\)/);
  assert.match(kit, /sl\.classList\.add\("axis-slider"\);\n\s+sl\.sync\?\.\(\);/);
  assert.match(pub("textbook.css"), /\.demo-slider\.as-choice \.demo-choice/);
});

// Klepet na telefonu (j 17. 11. 2026): leva stran ni več sama v vrstici, koraki gredo v isto vrstico, dokler gredo vanjo.
test("in the tutor chat a folded equation keeps its left side on the first line and packs steps up to the line length", async () => {
  const { zlozTex, STRNJENO } = await import("../../public/sirina.js");
  assert.equal(STRNJENO, ".msg");
  const f = "F = k m g = 0{,}80 \\cdot 1200 \\cdot 9{,}81 \\approx 9418";
  // dovolj prostora za dva koraka: »F = k m g = 0,80 · …« in pod enačajem »≈ 9418«
  assert.equal(zlozTex(f, 2, 22, true), "\\begin{aligned}F &{}= k m g = 0{,}80 \\cdot 1200 \\cdot 9{,}81 \\\\ &{}\\approx 9418\\end{aligned}");
  // brez ocene dolžine vrstice: vsak naslednji korak v svoji vrstici, leva stran še vedno s prvim
  assert.equal(zlozTex(f, 2, 0, true), "\\begin{aligned}F &{}= k m g \\\\ &{}= 0{,}80 \\cdot 1200 \\cdot 9{,}81 \\\\ &{}\\approx 9418\\end{aligned}");
  assert.equal(zlozTex("n(\\mathrm{O_2}) = \\frac{pV}{RT} = 0{,}204\\ \\text{mol}", 2, 10, true), "\\begin{aligned}n(\\mathrm{O_2}) &{}= \\frac{pV}{RT} \\\\ &{}= 0{,}204\\ \\text{mol}\\end{aligned}");
  // nobene prazne vrstice in nobene vrstice s samo levo stranjo
  for (const m of [0, 6, 10, 22]) for (const vr of (zlozTex(f, 2, m, true) || "").split(" \\\\ ")) assert.doesNotMatch(vr.replace(/\\\\(?:begin|end)\{aligned\}/g, ""), /^&?\s*(?:F\s*)?$/);
  // kar gre v vrstico, ostane cela; enačba z enim samim enačajem se pri enačaju ne lomi (leva stran ne ostane sama)
  assert.equal(zlozTex("Q = a - b = 1050", 2, 30, true), null);
  assert.equal(zlozTex("s = v t", 2, 2, true), null);
  // več izjav: brez poravnave pod prvim enačajem (stolpec leve strani bi zamaknil drugo izjavo), nadaljevanje za \\quad
  assert.equal(zlozTex("x = 1 + 2 = 3 \\quad y = 4 + 5 = 9", 2, 4, true), "\\begin{aligned}&x = 1 + 2 \\\\ &\\quad {}= 3 \\\\ &y = 4 + 5 \\\\ &\\quad {}= 9\\end{aligned}");
  // predolg del se nadaljuje pred + v novi vrstici
  assert.equal(zlozTex("S = 1 + 2 + 3 + 4 + 5 + 6 + 7 + 8 = 36", 3, 14, true), "\\begin{aligned}S &{}= 1 + 2 + 3 + 4 \\\\ &\\quad {}+ 5 + 6 + 7 + 8 = 36\\end{aligned}");
  // učbenik (brez strnjeno) ostane, kot je bil
  assert.equal(zlozTex(f, 2, 0), "\\begin{aligned}&F \\\\ &\\quad {}= k m g \\\\ &\\quad {}= 0{,}80 \\cdot 1200 \\cdot 9{,}81 \\\\ &\\quad {}\\approx 9418\\end{aligned}");
});

// Klepet, 3. pregled PR #798: predolga leva stran (»E_{k,1}+E_{p,1}+W_{zun}+Q_{dovedena} = …«) v strnjeni obliki ostane
// v prvi vrstici, ki se pomika; prilagodiFormulo zato za strnjeno obliko poskusi še obliko iz učbenika, ki levo stran razreže.
test("in the chat a long left side that does not fit in the packed layout falls back to the textbook fold", async () => {
  const { zlozTex } = await import("../../public/sirina.js");
  const e = "E_{k,1}+E_{p,1}+W_{zun}+Q_{dovedena} = E_{k,2}+E_{p,2} = 1250\\ \\text{J}";
  // strnjeno: leva stran in prvi korak ostaneta skupaj v prvi vrstici na vseh stopnjah (predolga za mejo 12)
  for (const st of [2, 3, 4, 5]) assert.match(zlozTex(e, st, 12, true).split(" \\\\ ")[0], /Q_\{dovedena\} = E_\{k,2\}/);
  // učbenik: od stopnje 3 se leva stran nadaljuje pred + v novi vrstici
  const u = zlozTex(e, 3, 12).split(" \\\\ ");
  assert.equal(u[0], "\\begin{aligned}&E_{k,1}+E_{p,1}");
  assert.ok(u.every((v) => !v.includes("Q_{dovedena} =")), u.join(" | "));
  // prilagodiFormulo: po strnjenih stopnjah 1–5 še stopnje 2–5 iz učbenika; oblika (sn) gre v zlozi in v predpomnilnik
  const js = pub("sirina.js");
  assert.match(js, /\[\[1, s0\], \[2, s0\], \[3, s0\], \[4, s0\], \[5, s0\], \.\.\.\(s0 \? \[\[2, false\], \[3, false\], \[4, false\], \[5, false\]\] : \[\]\)\]/);
  assert.match(js, /const z = zlozi\(k, st, meja, sn\);/);
  assert.match(js, /zapomni\(kljuc, \{ st: st0, sn: sn0, meja,/);
  assert.match(js, /zlozi\(k, r\[i\]\.st, r\[i\]\.meja, r\[i\]\.sn\)/);
  // strnjena oblika s predolgo prvo vrstico se ne izriše in ne meri (hitrost pri 320 px)
  assert.match(js, /if \(sn && st >= 2 && meja > 0 && sirokaPrva\(al, meja\)\) continue;/);
  // tabela v mehurčku tudi; ob spremembi okna (obrat) se mehurčki prilagodijo znova; ostane najožja poskušena oblika
  assert.match(js, /const vMehurcku = \(el\) => el\.matches\("\.katex-display, \.md-table-wrap"\)/);
  assert.match(js, /addEventListener\?\.\("resize", [\s\S]{0,200}vMehurcku\(el\) && prilagodi\(el\)/);
  assert.match(js, /naj\.st \? zlozi\(k, naj\.st, meja, naj\.sn\) : obnovi\(k\)/);
  // formula v svoji vrstici v mehurčku meri proti prostoru mehurčka (ne trenutni širini), sicer bi se zlaganje vrtelo v krogu
  assert.match(js, /const w = vMehurcku\(el\) \? Math\.floor\(prostor\(el\)\) : el\.clientWidth;/);
});

test("folding never splits inside a root index and keeps a relation that ends the formula", async () => {
  const { zlozTex } = await import("../../public/sirina.js");
  for (const sn of [true, false]) for (const st of [3, 4, 5]) assert.match(zlozTex("a = \\sqrt[n+1]{x_1 + x_2 + x_3 + x_4 + x_5 + x_6} = 5", st, 10, sn), /\\sqrt\[n\+1\]\{x_1/);
  assert.equal(zlozTex("F = m a + b c + d e =", 2, 6), "\\begin{aligned}&F \\\\ &\\quad {}= m a + b c + d e =\\end{aligned}");
  assert.match(zlozTex("F = m a + b c = 5 \\quad G = 4 \\approx", 2, 4, true), /G = 4 \\approx\\end\{aligned\}$/);
});

test("an arrow with a label (»Zapomni si« chain) folds before the arrow and keeps its label", async () => {
  const { zlozTex } = await import("../../public/sirina.js");
  const v = "V \\xrightarrow{pV=nRT} n(\\text{plin}) \\xrightarrow{\\text{koeficienta}} n(\\text{snov}) \\xrightarrow{m=nM} m";
  assert.equal(zlozTex(v, 2, 25, true), "\\begin{aligned}V &{}\\xrightarrow{pV=nRT} n(\\text{plin}) \\\\ &{}\\xrightarrow{\\text{koeficienta}} n(\\text{snov}) \\\\ &{}\\xrightarrow{m=nM} m\\end{aligned}");
  assert.equal(zlozTex(v, 2, 60, true), null); // napis šteje v dolžino: gre v vrstico
  assert.equal(zlozTex("V \\xrightarrow[a]{pV=nRT} n \\xrightarrow{m=nM} m", 2, 8, true), "\\begin{aligned}V &{}\\xrightarrow[a]{pV=nRT} n \\\\ &{}\\xrightarrow{m=nM} m\\end{aligned}");
  // v kemijski enačbi ostane napis pri puščici, zunaj \\mathrm
  assert.equal(zlozTex("\\mathrm{CaCO_3 \\xrightarrow{T} CaO + CO_2}", 2, 0), "\\begin{aligned}&\\mathrm{CaCO_3} \\\\ &\\quad {}\\xrightarrow{T} \\mathrm{CaO + CO_2}\\end{aligned}");
});

test("a formula that does not fit is folded at its equals signs: left side on top, each »= …« below", async () => {
  const { zlozTex } = await import("../../public/sirina.js");
  assert.equal(zlozTex("a = b + c = d"), "\\begin{aligned}&a \\\\ &\\quad {}= b + c \\\\ &\\quad {}= d\\end{aligned}");
  assert.equal(zlozTex("s = v t"), "\\begin{aligned}&s \\\\ &\\quad {}= v t\\end{aligned}");
  // relacije v ulomku, oklepaju ali {…} ostanejo na mestu
  assert.equal(zlozTex("F = \\dfrac{a = b}{c}"), "\\begin{aligned}&F \\\\ &\\quad {}= \\dfrac{a = b}{c}\\end{aligned}");
  assert.equal(zlozTex("\\left( x = 1 \\right) + (a \\ge 0)"), null);
  // stopnja 1: le izjave, ločene s \quad, vsaka v svoji vrstici
  assert.equal(zlozTex("x^2 = 4 \\qquad (x > 0)", 1), "\\begin{aligned}&x^2 = 4 \\\\ &(x > 0)\\end{aligned}");
  // kemijska enačba v enem \mathrm
  assert.equal(zlozTex("\\mathrm{CaCO_3 \\to CaO + CO_2}"), "\\begin{aligned}&\\mathrm{CaCO_3} \\\\ &\\quad {}\\to \\mathrm{CaO + CO_2}\\end{aligned}");
  // ni kje zložiti ali že ima vrstice
  assert.equal(zlozTex("x + y"), null);
  assert.equal(zlozTex("\\begin{aligned}a&=b\\end{aligned}"), null);
});

test("an inline formula never overlaps the lines around it and keeps line spacing even", async () => {
  const css = pub("textbook.css");
  // celota (inline-block): vedno razširi vrstico, nikoli ne prekrije sosednje; rahlo višja ne razmakne vrstice
  assert.match(css, /\.katex:not\(\.katex-display > \.katex\) \{ display: inline-block; text-indent: 0; margin-block: -0\.15em; \}/);
  // višja (ulomek \dfrac) se izriše v velikosti besedila; šele previsoka gre v svojo vrstico
  const { besedilniTex } = await import("../../public/sirina.js");
  assert.equal(besedilniTex("\\dfrac{1}{2} + \\dbinom{n}{k}"), "\\frac{1}{2} + \\binom{n}{k}");
  assert.equal(besedilniTex("\\frac12"), null);
  const { VISOKA } = await import("../../public/sirina.js");
  assert.ok(VISOKA > 1 && VISOKA <= 1.3);
  assert.match(pub("sirina.js"), /if \(visoka < Infinity && k\.getBoundingClientRect\(\)\.height > visoka\) k = zlozi\(k, "t"\) \|\| k;/);
});

// j 2026-11-04: »Predolge zapise ustrezno prelomi v drugo vrstico. Če je mogoče, ne uporabljaj scrollanja. To naj velja
// za vse enačbe.« Celoten videz v simulacijah, klepetu in nalogah preverja scripts/vsebina/preveri-formule.cjs.
test("every equation in the app is fitted: sims, chat, exercises, formula cards (not only lessons)", async () => {
  assert.match(pub("kalkulator.js"), /import \{ initSirina(?:, prilagodiZdaj)? \} from "\.\/sirina\.js";[\s\S]*\ninitSirina\(\);\ninitDrsniki\(\);/);
  // app.js: sirina.js se naloži z izrisom formul (pripraviIzris, rich.js), ne pred Učno potjo (test/jedro/zacetek-leno.test.js).
  assert.match(appIzvor(), /const sirinaMod = lenModul\("\.\/sirina\.js", \(m\) => m\.initSirina\(\)\);/);
  assert.match(appIzvor(), /const pripraviIzris = \(\) => Promise\.all\(\[naloziKnjiznice\(\), fxMod\.load\(\), sirinaMod\.load\(\)\]\);/);
  assert.match(appIzvor(), /\ninitDrsniki\(\);/);
  const js = pub("sirina.js");
  assert.match(js, /mo\.observe\(document\.body, \{ childList: true, subtree: true \}\)/);
  // simulacija ob vsakem premiku drsnika: rešitev za isto obliko formule brez merjenja (drsnik ostane gladek)
  assert.match(js, /tex\.replace\(\/\\d\/g, "0"\)/);
  const { OKVIRI } = await import("../../public/sirina.js");
  for (const sel of [".demo-eq", ".graf-eq", ".formula-body", ".fm-f"]) assert.ok(OKVIRI.includes(sel), sel);
  // v okviru se formula ne prelomi sama sredi izraza; zloži jo sirina.js
  assert.match(pub("ui.css"), /^:is\(\.demo-eq, \.graf-eq, \.formula-body, \.fm-f\) \.katex \{ white-space: nowrap; \}$/m);
  // zbirka formul nima več svojega pomanjševanja (prej 78 %, brez zlaganja)
  assert.doesNotMatch(pub("graph/tools.js"), /function fit\(\)/);
});

test("sim formulas fold like lesson ones: statements, then »= …«, »⇒« and »ali« start a new line", async () => {
  const { zlozTex } = await import("../../public/sirina.js");
  // stehiometrija (j-jev posnetek s telefona): ⇒ in \quad začneta novo vrstico
  const t = "\\frac{n(\\mathrm{MgO})}{n(\\mathrm{Mg})} = \\frac{2}{2} \\Rightarrow n(\\mathrm{MgO}) = 0{,}041\\ \\text{mol},\\quad m = n M = 1{,}66\\ \\text{g}";
  assert.equal(zlozTex(t, 1), "\\begin{aligned}&\\frac{n(\\mathrm{MgO})}{n(\\mathrm{Mg})} = \\frac{2}{2} \\\\ &\\Rightarrow  n(\\mathrm{MgO}) = 0{,}041\\ \\text{mol}, \\\\ &m = n M = 1{,}66\\ \\text{g}\\end{aligned}");
  // »ali« med dvema rešitvama začne novo izjavo (razmik pred njim odpade)
  assert.equal(zlozTex("x = a + 2k\\pi \\ \\text{ ali } \\ x = \\pi - a", 1), "\\begin{aligned}&x = a + 2k\\pi \\\\ &\\text{ali}\\ x = \\pi - a\\end{aligned}");
  assert.equal(zlozTex("x = 1 \\quad\\text{in}\\quad y = 2", 1), "\\begin{aligned}&x = 1 \\\\ &\\text{in}\\ y = 2\\end{aligned}");
});

test("a long sum is continued before + or − in balanced pieces, never inside brackets or after a sign", async () => {
  const { zlozTex } = await import("../../public/sirina.js");
  const vsota = "3\\cdot 1\\,000 + 4\\cdot 100 + 5\\cdot 10 + 6\\cdot 1";
  assert.equal(zlozTex(vsota, 2), null); // brez relacije: stopnja 2 ne pomaga
  assert.equal(zlozTex(vsota, 3), "\\begin{aligned}&3\\cdot 1\\,000 + 4\\cdot 100 \\\\ &\\quad {}+ 5\\cdot 10 + 6\\cdot 1\\end{aligned}");
  // del za enačajem: nadaljevanje je zamaknjeno še za en \quad
  assert.equal(zlozTex("S = 1 + 2 + 3 + 4 + 5 + 6 + 7 + 8 = 36", 3), "\\begin{aligned}&S \\\\ &\\quad {}= 1 + 2 + 3 + 4 \\\\ &\\quad \\quad {}+ 5 + 6 + 7 + 8 \\\\ &\\quad {}= 36\\end{aligned}");
  // predznak (»= -3«, »(-2)«, »\\cdot -1«) in oklepaji ostanejo celi
  const z = zlozTex("y = -30 + 2\\cdot(-20 - 10) - 40\\cdot -10 + 50", 3);
  assert.ok(!/\{\}-30|\{\}- 10|\{\}-10/.test(z), z);
  assert.match(z, /2\\cdot\(-20 - 10\)/);
  // dolg zmnožek števil in enot: pred ·, nikoli sredi števila v desetiškem zapisu (»2\\cdot10^6«)
  const f = zlozTex("F = 1{,}6\\cdot10^{-19}\\,\\mathrm{A\\,s} \\cdot 2\\cdot10^6\\,\\mathrm{m/s} \\cdot 0{,}3\\,\\mathrm{T} \\cdot 0{,}5", 3, 20);
  assert.equal(f, "\\begin{aligned}&F \\\\ &\\quad {}= 1{,}6\\cdot10^{-19}\\,\\mathrm{A\\,s} \\\\ &\\quad \\quad {}\\cdot 2\\cdot10^6\\,\\mathrm{m/s} \\cdot 0{,}3\\,\\mathrm{T} \\cdot 0{,}5\\end{aligned}");
});

test("with a line length (meja) only the statements that do not fit are folded; matrices stay whole", async () => {
  const { zlozTex } = await import("../../public/sirina.js");
  const t = "c^2 = a^2 + b^2 - 2ab\\cos\\gamma:\\quad 64 = 61 + 45 - 2\\cdot 7{,}81\\cdot 6{,}71\\cdot\\cos 67^\\circ";
  assert.equal(zlozTex(t, 2, 24), "\\begin{aligned}&c^2 = a^2 + b^2 - 2ab\\cos\\gamma: \\\\ &64 \\\\ &\\quad {}= 61 + 45 - 2\\cdot 7{,}81\\cdot 6{,}71\\cdot\\cos 67^\\circ\\end{aligned}");
  // determinanta je celota; zložimo pri enačajih okoli nje
  assert.equal(zlozTex("p(\\lambda) = \\begin{vmatrix} a & b \\\\ c & d \\end{vmatrix} = ad - bc"), "\\begin{aligned}&p(\\lambda) \\\\ &\\quad {}= \\begin{vmatrix} a & b \\\\ c & d \\end{vmatrix} \\\\ &\\quad {}= ad - bc\\end{aligned}");
  for (const x of ["\\begin{cases} x = 1 \\\\ y = 2 \\end{cases}", "a &= b \\\\ c &= d"]) assert.equal(zlozTex(x), null);
  // puščice niso oklepaji (\\leftarrow, \\rightarrow)
  assert.equal(zlozTex("x \\leftarrow y = a \\rightarrow b"), "\\begin{aligned}&x \\leftarrow y \\\\ &\\quad {}= a \\\\ &\\quad {}\\rightarrow b\\end{aligned}");
});

test("decimal comma in sim formulas has no gap (»0,041«, not »0, 041«); lists stay lists", async () => {
  const { decVejica } = await import("../../public/sim/kit.js");
  assert.equal(decVejica("n = 0,041\\ \\text{mol}"), "n = 0{,}041\\ \\text{mol}");
  assert.equal(decVejica("2,5 + 3,75 = 6,25"), "2{,}5 + 3{,}75 = 6{,}25");
  assert.equal(decVejica("10^{2,5}"), "10^{2{,}5}");
  for (const t of ["1{,}5", "x_{1,2} = 3", "\\{1,2,3\\}", "\\{1,5\\}", "(1,2,3)", "T(1, 2)", "5\\,000"]) assert.equal(decVejica(t), t);
  // Izris s skupnim pravilom za vejico (public/mat/izris.js, vejica: true; enoten matematični zapis F1).
  // Ločilo jezika vmesnika najprej (decTeX: pri angleščini pika), nato skupno pravilo za vejico; demos.js uporablja isti tex.
  assert.match(pub("sim/kit.js"), /izrisi\(decTeX\(t\), \{ vejica: true \}\)/);
  assert.match(pub("ucenje/demos.js"), /import \{[^}]*\btex\b[^}]*\} from "\.\.\/sim\/kit\.js"/);
  assert.doesNotMatch(pub("ucenje/demos.js"), /izrisi\(/);
});

// Pregled 4. 11.: zložena formula ostane za bralnik zaslona in kopiranje izvirna (MathML in njegov TeX); klepet
// pomakne odgovor na dno šele po zlaganju (sicer zložena enačba odrine konec odgovora pod rob in pogovor ne sledi).
test("a folded formula keeps the original MathML; the chat scrolls to the bottom after folding", async () => {
  const js = pub("sirina.js");
  assert.equal((js.match(/const n = zamenjaj\(k, html\);\n\s*ohraniMathml\(k, n\);/g) || []).length, 2);
  assert.match(js, /export function prilagodiZdaj\(\) \{\n\s*if \(mo\) noveFormule\(mo\.takeRecords\(\)\);/);
  const app = appIzvor();
  // D5 (#684): izris med tokom gre prek predpomnilnika blokov (izrisBlokov), končni prek chatRich; vrstni red ostane.
  // Napis med čakanjem (#790): HTML odgovora najprej v html, nato v mehurček (z napisom ali brez); vrstni red ostane.
  assert.match(app, /const html = koncno \? chatRich\(shown\) : izrisBlokov\(streamSafe\(shown\)\);/);
  assert.match(app, /bubble\.innerHTML = \(html \? [^\n]*\n\s*\};/);
  assert.match(app, /narisi\(shown, koncno\);\n\s*prilagodiZdaj\(\);[^\n]*\n\s*if \(atBottom\) box\.scrollTop = box\.scrollHeight;/);
  // Sporočilo z meritvami (meri: false = klicatelj prilagodi in pomakne enkrat za vsa, test/instruktor/klepet-zgodovina.test.js).
  assert.match(app, /else box\.appendChild\(el\);\n\s*if \(!meri\) return el;\n\s*prilagodiZdaj\(\);\n\s*box\.scrollTop = box\.scrollHeight;/);
  // kemijska enačba: znak na začetku nadaljevanja ostane zunaj \mathrm (sicer predznak brez razmika)
  const { zlozTex } = await import("../../public/sirina.js");
  const z = zlozTex("\\mathrm{2Mg + O_2 \\rightarrow 2MgO + 2H_2O + CO_2 + NaCl + KCl + HCl}", 3, 20);
  assert.match(z, /\{\}\+ \\mathrm\{NaCl \+ KCl \+ HCl\}/);
  assert.doesNotMatch(z, /\\mathrm\{\s*\+/);
});

test("a long tuple or set continues after a comma in its outer bracket (not inside \\left(…\\right) or {…})", async () => {
  const { zlozTex } = await import("../../public/sirina.js");
  assert.equal(
    zlozTex("\\vec n = \\big(2 \\cdot 3 - 0 \\cdot 0,\\ 0 \\cdot (-1) - (-1) \\cdot 3,\\ (-1) \\cdot 0 - 2 \\cdot (-1)\\big) = (6, 3, 2)", 5, 30),
    "\\begin{aligned}&\\vec n \\\\ &\\quad {}= \\big(2 \\cdot 3 - 0 \\cdot 0, \\\\ &\\quad \\quad {}0 \\cdot (-1) - (-1) \\cdot 3, \\\\ &\\quad \\quad {}(-1) \\cdot 0 - 2 \\cdot (-1)\\big) \\\\ &\\quad {}= (6, 3, 2)\\end{aligned}",
  );
  assert.equal(zlozTex("A \\times B = \\{(0, x), (0, y), (0, z), (1, x), (1, y), (1, z)\\}", 3, 30), "\\begin{aligned}&A \\times B \\\\ &\\quad {}= \\{(0, x), (0, y), (0, z), \\\\ &\\quad \\quad {}(1, x), (1, y), (1, z)\\}\\end{aligned}");
  assert.doesNotMatch(zlozTex("f(x, y) = \\left(x^2 + y^2, 2xy, x - y, x + y, 3x, 4y, 5x, 6y\\right)", 5, 20), /, \\\\/);
});

test("a list without brackets folds after top-level commas, a chemical chain before a top-level bond (j 2026-11-12: nothing scrolls)", async () => {
  const { zlozTex } = await import("../../public/sirina.js");
  assert.equal(zlozTex("12, 13, 14, 14, 15, 15, 16, 16, 17, 18, 45", 3, 20), "\\begin{aligned}&12, 13, 14, 14, 15, \\\\ &\\quad {}15, 16, 16, 17, 18, 45\\end{aligned}");
  assert.equal(
    zlozTex("\\mathrm{CH_3{-}CH(CH_3){-}CH_2{-}CH(CH_2CH_3){-}CH_2{-}CH_3}", 3, 20),
    "\\begin{aligned}&\\mathrm{CH_3{-}CH(CH_3)} \\\\ &\\quad {}\\mathrm{{-}CH_2{-}CH(CH_2CH_3)} \\\\ &\\quad {}\\mathrm{{-}CH_2{-}CH_3}\\end{aligned}",
  );
  // Decimalna vejica ({,} ali brez presledka) in vez v oklepaju (veja) nista mesti za prelom.
  assert.equal(zlozTex("12,5 13,25 14,75 15,5 16,25 17,75 18,5 19,25", 3, 10), null);
  assert.doesNotMatch(zlozTex("2{,}998 \\cdot 10^{8} \\cdot 6{,}674 \\cdot 10^{-11} \\cdot 1{,}602 \\cdot 10^{-19}", 3, 10), /\{,\}\s*\\\\|,\s*\\\\/);
  assert.equal(zlozTex("\\mathrm{CH(CH_2{-}CH_2{-}CH_2{-}CH_3)}", 3, 6), null);
  // Naboj iona (^{-}) ni vez: »\mathrm{OH^}« bi se ne izrisal.
  assert.doesNotMatch(zlozTex("\\mathrm{C_6H_{11}Br + OH^{-} \\xrightarrow{H_2O} C_6H_{11}OH + Br^{-}}", 3, 8), /\^\}/);
});

// Znanstveni kalkulator ima svojo postavitev: zlaganje je formule v zgodovini zlagalo in razlagalo (utripanje),
// vnos pa izrisalo brez oznake kazalca (rdeč »\\htmlClass«; j 14. 11. 2026).
test("formulas in the scientific calculator are left to the calculator", () => {
  const sc = { classes: ["sc"] };
  const k = { parentElement: { closest: () => null }, closest: (sel) => (sel.split(",").some((s) => s.trim() === ".sc") ? sc : null) };
  assert.equal(mestoFormule(k), null);
});

// j 2026-11-14: v odzivu »Pravilno! …« (odstavek z display: inline) je bila vsaka formula drsna in pomanjšana, čeprav je
// bilo prostora dovolj: vrstični element nima clientWidth, zato je račun od prostora odštel ves odstavek.
test("an inline paragraph (quiz feedback) measures the space of its block, not its own text", () => {
  assert.match(pub("sirina.js"), /if \(cs\.display === "inline" && el\.parentElement && el\.parentElement !== document\.body\) return prostor\(el\.parentElement\);/);
  assert.match(pub("textbook.css"), /\.tb-checks \.tb-why p \{ display: inline; \}/);
});
