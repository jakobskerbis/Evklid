// Generatorji za teme 2. letnika gimnazije, ki jih zahteva maturitetna pot (MAT-SS-2): iracionalne
// enačbe, presečišča parabol in sistemi kvadratnih neenačb, grafi z absolutno vrednostjo in stopničaste funkcije,
// ekstremalni problemi s kvadratno funkcijo.
// Merila: docs/kakovost.md §2. Vsi rezultati so izračunani v kodi iz istih števil, ki jih vidi dijak.
// Izvirne naloge, ne prepisane maturitetne.
import { g, verbOf } from "../rng.js";
import { roundHalfUp } from "../check.js";
import { tx } from "./mat.js";
import { num, frA, ft, sg, pickAns, name, wrapGens, decimalke, ap } from "./matura-util.js";

const P = "mat-ss2-matura-";
const T = (s) => `MAT-SS-2/${s}`;

// ---------- pomožne funkcije ----------
// Polinom iz koeficientov (od najvišje potence): poly([1, -3, 2]) → "x^2 - 3x + 2".
function poly(cs, v = "x") {
  const n = cs.length - 1;
  let s = "";
  cs.forEach((c, i) => {
    const e = n - i;
    if (c === 0) return;
    const abs = Math.abs(c);
    const coef = abs === 1 && e > 0 ? "" : tx(abs);
    const pw = e === 0 ? "" : e === 1 ? v : `${v}^${e}`;
    if (s === "") s = (c < 0 ? "-" : "") + coef + pw;
    else s += (c < 0 ? " - " : " + ") + coef + pw;
  });
  return s || "0";
}
const ev = (cs, x) => cs.reduce((acc, c) => acc * x + c, 0);
// x - a: xm(3) → "x - 3", xm(-2) → "x + 2", xm(0) → "x"; fac doda oklepaj za produkt.
const xm = (a) => (a === 0 ? "x" : `x ${sg(-a)}`);
const fac = (a) => (a === 0 ? "x" : `(${xm(a)})`);
const facs = (u, w) => (w === 0 ? fac(w) + fac(u) : fac(u) + fac(w));
// Negativno število v oklepaju: pt(-3) → "(-3)".
const pt = (x) => (x < 0 ? `(${tx(x)})` : tx(x));
// Vstavljanje v polinom za rešitev: evT([2, -1, 3], -2) → "2 \cdot (-2)^2 - (-2) + 3".
function evT(cs, x) {
  const n = cs.length - 1;
  const parts = [];
  cs.forEach((c, i) => {
    const e = n - i;
    if (c === 0) return;
    const ab = Math.abs(c);
    // Pri x = 0 koeficient 1 izpišemo, sicer bi dobili »-0^2«.
    parts.push([c < 0, e === 0 ? tx(ab) : `${ab === 1 && x !== 0 ? "" : `${tx(ab)} \\cdot `}${pt(x)}${e > 1 ? `^${e}` : ""}`]);
  });
  return parts.map(([neg, s], i) => (i === 0 ? (neg ? "-" : "") + s : (neg ? " - " : " + ") + s)).join("") || "0";
}
// Točka; pri decimalnih koordinatah podpičje kot v lekciji: (5; 7,5).
const pnt = (x, y) => `(${tx(x)}${Number.isInteger(x) && Number.isInteger(y) ? ", " : "; "}${tx(y)})`;
const txr = (x, d) => tx(roundHalfUp(x, d));
const r2 = (x) => Math.round(x * 100) / 100;
// Odpravi napake plavajoče vejice (1,4²/4 = 0,48999… → 0,49).
const cl = (x) => Math.round(x * 1e9) / 1e9;
const eur = (value, mistakes = []) => ({ ...num(r2(value), 2, mistakes.map((m) => ({ ...m, value: r2(m.value) })), "€"), unitAlternatives: ["eur", "evrov", "evra"] });
const eT = (x) => `${tx(x, 2)}\\ \\text{€}`;
const rootT = (n, a) => (n === 2 ? `\\sqrt{${a}}` : `\\sqrt[${n}]{${a}}`);
const absT = (a) => `|${xm(a)}|`;
const fl = (s) => `\\lfloor ${s} \\rfloor`;
// Sklanjatev ob številu (zadnji dve števki): sk(2, "uro", "uri", "ure", "ur") → "2 uri".
function sk(n, ena, dve, tri, pet) {
  const h = n % 100;
  return `$${n}$ ${h === 1 ? ena : h === 2 ? dve : h === 3 || h === 4 ? tri : pet}`;
}

// Množica rešitev: kritične točke crit = [{ x, tex, n, d }] in pogoj ok(x). Vrne kose (intervale
// in osamljene točke) in zapis v TeX.
function solveSet(crit, ok) {
  const pts = [...crit].sort((u, v) => u.x - v.x).filter((p, i, a) => i === 0 || Math.abs(p.x - a[i - 1].x) > 1e-9);
  const n = pts.length;
  const items = [];
  for (let i = 0; i <= n; i++) {
    const m = n === 0 ? 0 : i === 0 ? pts[0].x - 1 : i === n ? pts[n - 1].x + 1 : (pts[i - 1].x + pts[i].x) / 2;
    items.push({ seg: true, inn: ok(m), lo: i === 0 ? null : pts[i - 1], hi: i === n ? null : pts[i] });
    if (i < n) items.push({ seg: false, inn: ok(pts[i].x), p: pts[i] });
  }
  const groups = [];
  let cur = null;
  for (const it of items) {
    if (it.inn) {
      if (!cur) cur = { start: it };
      cur.end = it;
    } else if (cur) {
      groups.push(cur);
      cur = null;
    }
  }
  if (cur) groups.push(cur);
  const pieces = groups.map(({ start, end }) => {
    if (!start.seg && start === end) return { single: true, lo: start.p, hi: start.p, loC: true, hiC: true, tex: `\\{${start.p.tex}\\}` };
    const lo = start.seg ? start.lo : start.p;
    const hi = end.seg ? end.hi : end.p;
    const loC = !start.seg;
    const hiC = !end.seg;
    if (!lo && !hi) return { lo, hi, tex: "\\mathbb{R}" };
    const L = lo ? `${loC ? "[" : "("}${lo.tex}` : "(-\\infty";
    const R = hi ? `${hi.tex}${hiC ? "]" : ")"}` : "\\infty)";
    return { lo, hi, loC, hiC, tex: `${L}, ${R}` };
  });
  return { pieces, tex: pieces.length ? pieces.map((p) => p.tex).join(" \\cup ") : "\\emptyset" };
}
const REL = { "<": "<", "<=": "\\le", ">": ">", ">=": "\\ge" };
const RELS = ["<", "<=", ">", ">="];
const FLIP = { "<": "<=", "<=": "<", ">": ">=", ">=": ">" };
const holds = (v, rel) => {
  const z = Math.abs(v) < 1e-9 ? 0 : v;
  return rel === "<" ? z < 0 : rel === "<=" ? z <= 0 : rel === ">" ? z > 0 : z >= 0;
};
const icr = (x) => ({ x, tex: tx(x), n: x, d: 1 });
// Cela števila, ki zadoščajo pogoju; null, če množica ni omejena.
function intsOf(ok) {
  if (ok(-41) || ok(41)) return null;
  const out = [];
  for (let x = -40; x <= 40; x++) if (ok(x)) out.push(x);
  return out;
}
const listInts = (ks) => (ks.length <= 12 ? `$${ks.join(", ")}$` : `od $${ks[0]}$ do $${ks[ks.length - 1]}$`);
const sumOf = (ks) => (ks ? ks.reduce((s, k) => s + k, 0) : NaN);

// Parabola y = ax^2 + bx + c in premica y = kx + n z želenim številom presečišč (0, 1, 2):
// f - g = a(x - x0)^2 + e.
function parLine(r, want) {
  const a = r.pick([1, 1, -1, 2, -2]);
  const x0 = r.int(-3, 3);
  const k = r.int(-3, 3);
  const n = r.int(-5, 5);
  const e = want === 1 ? 0 : (want === 0 ? 1 : -1) * Math.sign(a) * r.int(1, 6);
  const b = k - 2 * a * x0;
  const c = n + a * x0 * x0 + e;
  const D = (b - k) ** 2 - 4 * a * (c - n);
  return { a, b, c, k, n, D };
}
const cntD = (D) => (D > 0 ? 2 : D === 0 ? 1 : 0);
const PL_KIND = { 2: "sekanta (dve presečišči)", 1: "tangenta (eno dotikališče)", 0: "mimobežnica (ni presečišč)" };

// Sistem dveh kvadratnih neenačb s celimi ničlami: f = s1 (x - p1)(x - p2), g = s2 (x - q1)(x - q2).
function quadSys(r) {
  const v = r.shuffle([-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5, 6, 7]).slice(0, 4);
  const [p1, p2] = [v[0], v[1]].sort((x, y) => x - y);
  const [q1, q2] = [v[2], v[3]].sort((x, y) => x - y);
  const s1 = r.pick([1, 1, -1]);
  const s2 = r.pick([1, -1]);
  const r1 = r.pick(RELS);
  const r2_ = r.pick(RELS);
  const F = [s1, -s1 * (p1 + p2), s1 * p1 * p2];
  const G = [s2, -s2 * (q1 + q2), s2 * q1 * q2];
  const A = (x, rel = r1, s = s1) => holds(s * (x - p1) * (x - p2), rel);
  const B = (x, rel = r2_, s = s2) => holds(s * (x - q1) * (x - q2), rel);
  const ok = (x) => A(x) && B(x);
  const crit = [p1, p2, q1, q2].map(icr);
  const S1 = solveSet([icr(p1), icr(p2)], (x) => A(x)).tex;
  const S2 = solveSet([icr(q1), icr(q2)], (x) => B(x)).tex;
  const S = solveSet(crit, ok);
  // Presek mora biti drugačen od rešitev obeh neenačb, sicer druga neenačba nič ne spremeni.
  const trivial = S.tex === S1 || S.tex === S2;
  return { p1, p2, q1, q2, s1, s2, r1, r2: r2_, F, G, A, B, ok, crit, S, S1, S2, trivial };
}
const facT = (s, u, w) => `${s < 0 ? "-" : ""}${facs(u, w)}`;
function sysSteps(q) {
  return [
    `$${poly(q.F)} = ${facT(q.s1, q.p1, q.p2)} ${REL[q.r1]} 0$: parabola je odprta ${q.s1 > 0 ? "navzgor" : "navzdol"}, ničli $${q.p1}$ in $${q.p2}$, rešitev $${q.S1}$`,
    `$${poly(q.G)} = ${facT(q.s2, q.q1, q.q2)} ${REL[q.r2]} 0$: parabola je odprta ${q.s2 > 0 ? "navzgor" : "navzdol"}, ničli $${q.q1}$ in $${q.q2}$, rešitev $${q.S2}$`,
    `Presek obeh množic: $x \\in ${q.S.tex}$`,
  ];
}
const SYS_FORMULA = ["a > 0:\\ ax^2 + bx + c < 0 \\text{ med ničlama}", "\\text{rešitev sistema} = \\text{presek rešitev}"];
const sysText = (q) => `$${poly(q.F)} ${REL[q.r1]} 0$ in $${poly(q.G)} ${REL[q.r2]} 0$`;
// Tipične napačne množice: unija, zamenjana strogost, parabola z a < 0 brana kot z a > 0.
function sysWrong(q) {
  const out = [{ ok: (x) => q.A(x) || q.B(x), why: "Rešitev sistema je presek, ne unija: veljati morata obe neenačbi hkrati." }];
  out.push({ ok: (x) => q.A(x, FLIP[q.r1]) && q.B(x, FLIP[q.r2]), why: "Pazi na krajišča: ničlo vključiš le pri nestrogi neenačbi ($\\le$, $\\ge$) in le, če jo vključita obe neenačbi." });
  if (q.s1 < 0 || q.s2 < 0) out.push({ ok: (x) => q.A(x, q.r1, 1) && q.B(x, q.r2, 1), why: "Parabola z negativnim vodilnim koeficientom je odprta navzdol: nad osjo $x$ je med ničlama." });
  return out;
}

// ================= generatorji =================
const GENS = [
  // ---------------- iracionalne enačbe ----------------
  {
    id: P + "iracionalne-enacbe",
    topics: [T("iracionalne-enacbe"), "MAT-SS-2/mesane-naloge-1-in-2-letnika", "MAT-SS-4/vadbena-maturitetna-pola"],
    gen(level, r) {
      if (level === 1) {
        const t = r.int(0, 2);
        if (t === 0) {
          const a = r.pick([1, 2, 3, 4, 5]);
          const c = r.int(2, 7);
          const x = r.int(-6, 9);
          const b = c * c - a * x;
          if (b === 0) return null;
          const A = poly([a, b]);
          return {
            text: `Reši enačbo $\\sqrt{${A}} = ${c}$.`,
            answer: num(x, null, [
              { value: (c - b) / a, why: "Koren odpraviš s kvadriranjem obeh strani: kvadrirati moraš tudi desno stran." },
              { value: (c * c + b) / a, why: "Pri prenosu člena na drugo stran mu spremeni predznak." },
              { value: c * c - b, why: `Na koncu še deli s koeficientom pred $x$.` },
            ]),
            hint: "Desna stran je pozitivna, zato obe strani kvadriraš. Dobiš linearno enačbo.",
            data: { given: [`\\sqrt{${A}} = ${c}`], find: ["x"] },
            formula: "\\sqrt{A} = c,\\ c \\ge 0 \\Rightarrow A = c^2",
            solution: `Desna stran $${c} \\ge 0$, zato kvadriramo: $${A} = ${c * c}$\n$${poly([a, 0])} = ${c * c} ${sg(-b)} = ${a * x}$\n${a === 1 ? "" : `$x = ${x}$\n`}Preizkus: $\\sqrt{${a * x + b}} = ${c}$, rešitev ustreza.`,
          };
        }
        if (t === 1) {
          const n = r.pick([2, 3, 4, 5, 6]);
          const k = r.int(2, n === 2 ? 9 : n === 3 ? 5 : n === 4 ? 3 : 2);
          const a = r.pick([1, -1]) * k ** n;
          const even = n % 2 === 0;
          const cnt = even ? (a > 0 ? 2 : 0) : 1;
          const ms = even
            ? a > 0
              ? [{ value: 1, why: "Pri sodem eksponentu imata število in njegovo nasprotno število isto potenco." }]
              : [
                  { value: 2, why: "Soda potenca realnega števila ni nikoli negativna." },
                  { value: 1, why: "Soda potenca realnega števila ni nikoli negativna, zato ne obstaja niti ena rešitev." },
                ]
            : a < 0
              ? [
                  { value: 0, why: "Liha potenca negativnega števila je negativna, zato rešitev obstaja." },
                  { value: 2, why: "Pri lihem eksponentu ima vsako realno število natanko en realni koren." },
                ]
              : [{ value: 2, why: "Pri lihem eksponentu ima nasprotno število nasprotno potenco, zato je rešitev ena sama." }];
          const eq = r.next() < 0.5 ? `x^{${n}} = ${a}` : `x^{${n}} ${sg(-a)} = 0`;
          const iso = /= 0$/.test(eq) ? `Osamimo potenco: $x^{${n}} = ${a}$\n` : "";
          const sol = iso + (even
            ? a > 0
              ? `Eksponent $${n}$ je sod in desna stran $${a}$ je pozitivna.\nRešitvi sta $x = \\pm${rootT(n, a)} = \\pm ${k}$.\nŠtevilo realnih rešitev: $2$.`
              : `Eksponent $${n}$ je sod, zato je $x^{${n}} \\ge 0$ za vsak realni $x$.\nDesna stran $${a}$ je negativna, zato realnih rešitev ni.\nŠtevilo realnih rešitev: $0$.`
            : `Eksponent $${n}$ je lih, zato ima enačba natanko eno realno rešitev.\n$x = ${rootT(n, a)} = ${Math.sign(a) * k}$\nŠtevilo realnih rešitev: $1$.`);
          return {
            text: `Koliko realnih rešitev ima enačba $${eq}$?`,
            answer: num(cnt, null, ms),
            zeroOk: true,
            hint: "Najprej osami potenco. Premisli, ali je eksponent sod ali lih in kakšen je predznak desne strani.",
            data: { given: [eq], find: ["\\text{število realnih rešitev}"] },
            formula: ["n \\text{ lih: } x = \\sqrt[n]{a}", "n \\text{ sod},\\ a > 0: x = \\pm\\sqrt[n]{a}", "n \\text{ sod},\\ a < 0: \\text{ni rešitev}"],
            solution: sol,
          };
        }
        const sub = r.int(0, 2);
        if (sub === 0) {
          const n = r.pick([3, 5]);
          const s = r.pick([1, -1]);
          const k = r.int(2, n === 3 ? 6 : 3);
          const a = (s * k) ** n;
          return {
            text: `Reši enačbo $x^{${n}} = ${a}$.`,
            answer: num(s * k, null, [
              { value: -s * k, why: "Liha potenca ohrani predznak osnove: preveri predznak z vstavljanjem." },
              { value: a / n, why: "Koren ni deljenje z eksponentom: iščeš število, katerega potenca je desna stran." },
            ]),
            hint: "Pri lihem eksponentu obstaja natanko ena realna rešitev: koren desne strani.",
            data: { given: [`x^{${n}} = ${a}`], find: ["x"] },
            formula: "n \\text{ lih: } x^n = a \\Rightarrow x = \\sqrt[n]{a}",
            solution: `Eksponent $${n}$ je lih, rešitev je ena sama.\n$x = ${rootT(n, a)} = ${s * k}$, saj je $${pt(s * k)}^{${n}} = ${a}$.`,
          };
        }
        if (sub === 1) {
          const n = r.pick([2, 4, 6]);
          const k = r.int(2, n === 2 ? 12 : n === 4 ? 4 : 2);
          const a = k ** n;
          const q = r.pick([0, 0, r.nonZero(-9, 9)]);
          const eq = q === 0 ? `x^{${n}} = ${a}` : `x^{${n}} ${sg(q)} = ${a + q}`;
          return {
            text: `Enačba $${eq}$ ima dve realni rešitvi. Vpiši negativno.`,
            answer: num(-k, null, [
              { value: k, why: "To je pozitivna rešitev. Pri sodem eksponentu ima enako potenco tudi nasprotno število." },
              { value: -a / n, why: "Koren ni deljenje z eksponentom: iščeš število, katerega potenca je desna stran." },
              { value: q ? -(Math.abs(a + 2 * q) ** (1 / n)) : NaN, why: "Pri prenosu člena na drugo stran mu spremeni predznak." },
            ]),
            hint: q ? "Najprej osami potenco $x^n$, nato koreni." : "Pri sodem eksponentu sta rešitvi nasprotni števili.",
            data: { given: [eq], find: ["x < 0"] },
            formula: "n \\text{ sod},\\ a > 0: x^n = a \\Rightarrow x = \\pm\\sqrt[n]{a}",
            solution: `${q ? `$x^{${n}} = ${a + q} ${sg(-q)} = ${a}$\n` : ""}Eksponent $${n}$ je sod, desna stran pozitivna: $x = \\pm${rootT(n, a)} = \\pm ${k}$\nNegativna rešitev: $x = -${k}$`,
          };
        }
        const b = r.int(-9, 9);
        const c = r.nonZero(-4, 4);
        const x = c ** 3 - b;
        return {
          text: `Reši enačbo $\\sqrt[3]{${xm(-b)}} = ${c}$.`,
          answer: num(x, null, [
            { value: c * c - b, why: "Kubni koren odpraviš s potenciranjem na tretjo potenco, ne s kvadriranjem." },
            { value: c ** 3 + b, why: "Pri prenosu člena na drugo stran mu spremeni predznak." },
            { value: c < 0 ? -(c ** 3) - b : NaN, why: "Liha potenca negativnega števila je negativna." },
          ]),
          hint: c < 0 ? "Kubni koren negativnega števila obstaja. Obe strani dvigni na tretjo potenco." : "Obe strani dvigni na tretjo potenco.",
          data: { given: [`\\sqrt[3]{${xm(-b)}} = ${c}`], find: ["x"] },
          formula: "\\sqrt[3]{A} = c \\Rightarrow A = c^3",
          solution: `Kubiranje je ekvivalentno preoblikovanje, navideznih rešitev ne prinese.\n$${xm(-b)} = ${pt(c)}^3 = ${c ** 3}$\n$x = ${x}$`,
        };
      }
      if (level === 2) {
        const t = r.int(0, 2);
        if (t === 0) {
          // √(ax + b) = x + c z eno navidezno rešitvijo
          const c = r.int(-3, 3);
          const x1 = r.int(-c, -c + 7);
          const x2 = r.int(-c - 6, -c - 1);
          const a = x1 + x2 + 2 * c;
          const b = c * c - x1 * x2;
          if (a <= 0 || a > 12 || b === 0) return null;
          const A = poly([a, b]);
          const R = xm(-c);
          const form = r.int(0, 2);
          const eq = form === 0 ? `\\sqrt{${A}} = ${R}` : form === 1 ? `\\sqrt{${A}} - x = ${c}` : `x - \\sqrt{${A}} = ${-c}`;
          const sq = c === 0 ? "x^2" : `(${R})^2 = ${poly([1, 2 * c, c * c])}`;
          return {
            text: `Reši enačbo $${eq}$.`,
            answer: num(x1, null, [
              { value: x2, why: "To je navidezna rešitev: desna stran je pri tem številu negativna, koren pa ne more biti negativen. Naredi preizkus." },
              { value: -x1, why: "Iz razstavljene oblike $(x - m) = 0$ sledi $x = m$: pazi na predznak." },
            ]),
            hint: `${form ? "Najprej osami koren. " : ""}Zapiši pogoj za desno stran, nato kvadriraj in vsakega kandidata preveri.`,
            data: { given: [eq], find: ["x"] },
            formula: ["\\sqrt{A} = B \\Rightarrow A = B^2", "B \\ge 0 \\text{ (preizkus)}"],
            solution: `${form ? `Osamimo koren: $\\sqrt{${A}} = ${R}$\n` : ""}Pogoj: $${R} \\ge 0$, torej $x \\ge ${-c}$.\nKvadriramo: $${A} = ${sq}$\n$${poly([1, 2 * c - a, c * c - b])} = 0$, $${facs(x1, x2)} = 0$\nKandidata: $${x1}$ in $${x2}$.\n$${x2}$ ne izpolni pogoja: $${c === 0 ? x2 : `${x2} ${sg(c)} = ${x2 + c}`} < 0$ (navidezna rešitev). Preizkus za $${x1}$: $\\sqrt{${(x1 + c) ** 2}} = ${x1 + c}$, ustreza.\nRešitev: $x = ${x1}$`,
          };
        }
        if (t === 1) {
          // Pogoja A ≥ 0 in B ≥ 0 za enačbo √(ax + b) = px + q
          const a = r.nonZero(-4, 4);
          const b = r.int(-8, 8);
          const p = r.nonZero(-3, 3);
          const q = r.int(-6, 6);
          const v1 = -b / a;
          const v2 = -q / p;
          if (Math.abs(v1 - v2) < 1e-9) return null;
          const A = poly([a, b]);
          const B = poly([p, q]);
          const ge1 = a > 0;
          const ge2 = p > 0;
          const cond = (ge, nn, dd) => `x ${ge ? "\\ge" : "\\le"} ${ft(nn, dd)}`;
          const steps = `Koren: $${A} \\ge 0$, torej $${cond(ge1, -b, a)}$${a < 0 ? " (delili smo z negativnim številom, znak se obrne)" : ""}.\nDesna stran: $${B} \\ge 0$, torej $${cond(ge2, -q, p)}$${p < 0 ? " (znak se obrne)" : ""}.`;
          const signErr = (nn, dd) => [
            { value: -nn / dd, why: "Pri prenosu prostega člena na drugo stran mu spremeni predznak." },
            { value: nn === 0 || Math.abs(dd) === 1 ? NaN : nn, why: "Ko izraziš $x$, deli s koeficientom pred $x$." },
          ];
          let ask;
          let ansN;
          let ansD;
          let other;
          let otherWhy;
          let res;
          if (ge1 === ge2) {
            const pickFirst = ge1 ? v1 > v2 : v1 < v2;
            [ansN, ansD] = pickFirst ? [-b, a] : [-q, p];
            other = pickFirst ? v2 : v1;
            otherWhy = "To je le šibkejši od obeh pogojev. Veljati morata oba hkrati, zato vzemi strožjega.";
            ask = `Skupni pogoj je oblike $x ${ge1 ? "\\ge" : "\\le"} m$. Koliko je $m$?`;
            res = `Oba pogoja hkrati: $x ${ge1 ? "\\ge" : "\\le"} ${ft(ansN, ansD)}$`;
          } else {
            const lo = ge1 ? [-b, a] : [-q, p];
            const hi = ge1 ? [-q, p] : [-b, a];
            if (lo[0] / lo[1] >= hi[0] / hi[1]) return null;
            const left = r.next() < 0.5;
            [ansN, ansD] = left ? lo : hi;
            other = left ? hi[0] / hi[1] : lo[0] / lo[1];
            otherWhy = "Pri deljenju neenačbe z negativnim številom se znak obrne. Preveri, kateri pogoj je oblike $x \\ge$ in kateri $x \\le$.";
            ask = `Skupni pogoj je interval $[m_1, m_2]$. Koliko je $m_${left ? 1 : 2}$?`;
            res = `Oba pogoja hkrati: $x \\in [${ft(...lo)}, ${ft(...hi)}]$`;
          }
          return {
            text: `Za enačbo $\\sqrt{${A}} = ${B}$ zapiši pogoja: izraz pod korenom ne sme biti negativen, desna stran pa tudi ne (koren je nenegativen). ${ask} Vpiši ulomek ali celo število.`,
            answer: frA(ansN, ansD, [{ value: other, why: otherWhy }, ...signErr(ansN, ansD)]),
            zeroOk: true,
            hint: "Reši vsako linearno neenačbo posebej. Pri deljenju z negativnim številom obrni znak. Nato vzemi presek obeh pogojev.",
            data: { given: [`A = ${A}`, `B = ${B}`], find: ["\\text{krajišče skupnega pogoja}"] },
            formula: ["\\sqrt{A} = B:\\ A \\ge 0,\\ B \\ge 0"],
            solution: `${steps}\n${res}`,
          };
        }
        // formula z besedilom: iz √ izrazi količino
        const nm = name(r);
        const ctx = r.int(0, 2);
        if (ctx === 0) {
          const Tn = r.pick([1.2, 1.4, 1.5, 1.6, 1.8, 2.2, 2.4, 2.5, 2.8, 3, 3.4]);
          const h = Tn / 2;
          const l = cl(h * h);
          return {
            text: `Nihajni čas nihala z dolžino $l$ (v metrih) je približno $T = 2\\sqrt{l}$ sekund. ${nm} želi narediti nihalo z nihajnim časom $${tx(Tn)}\\ \\mathrm{s}$. Kako dolgo mora biti nihalo? Rezultat v metrih zaokroži na dve decimalki.`,
            answer: num(l, 2, [
              { value: h, why: "Po deljenju z $2$ moraš obe strani še kvadrirati, da se znebiš korena." },
              { value: (Tn * Tn) / 2, why: "Ko kvadriraš $2\\sqrt{l}$, dobiš $4l$: kvadriraj tudi faktor $2$." },
              { value: Tn * Tn, why: "Najprej deli z $2$ (ali kvadriraj tudi faktor $2$)." },
            ], "m"),
            hint: "Osami koren (deli z $2$), nato obe strani kvadriraj.",
            data: { given: [`T = ${tx(Tn)}\\ \\mathrm{s}`], find: ["l"] },
            formula: "T = 2\\sqrt{l}",
            solution: `$2\\sqrt{l} = ${tx(Tn)}$\n$\\sqrt{l} = ${tx(h)}$\n$l = ${tx(h)}^2 ${ap(l, 2)} ${txr(l, 2)}\\ \\mathrm{m}$`,
          };
        }
        if (ctx === 1) {
          const v = r.pick([40, 45, 50, 55, 60, 65, 70, 75, 80, 90, 100, 110]);
          const s = cl((v * v) / 200);
          return {
            text: `Policija iz dolžine zavorne sledi $s$ (v metrih) na suhem asfaltu oceni hitrost avtomobila po formuli $v = \\sqrt{200\\,s}$ (v km/h). Kako dolga je sled, če je avto pred zaviranjem vozil s hitrostjo $${v}\\ \\mathrm{km/h}$? Zaokroži na desetinko metra.`,
            answer: num(s, 1, [
              { value: v / 200, why: "Najprej kvadriraj obe strani, da se znebiš korena." },
              { value: v * v * 200, why: "Iz $v^2 = 200\\,s$ izraziš $s$ z deljenjem z $200$, ne z množenjem." },
              { value: Math.sqrt(v) / 200, why: "Koren odpraviš s kvadriranjem obeh strani, ne s korenjenjem." },
            ], "m"),
            hint: "Vstavi hitrost, obe strani kvadriraj in izrazi $s$.",
            data: { given: [`v = ${v}\\ \\mathrm{km/h}`], find: ["s"] },
            formula: "v = \\sqrt{200\\,s}",
            solution: `$${v} = \\sqrt{200\\,s}$\n$${v * v} = 200\\,s$\n$s = \\dfrac{${v * v}}{200} ${ap(s, 1)} ${txr(s, 1)}\\ \\mathrm{m}$`,
          };
        }
        const v = r.pick([2.5, 3, 3.5, 4, 4.5, 5, 6, 7, 8, 9, 12]);
        const hh = cl((v * v) / 10);
        return {
          text: `Hitrost valov na plitvi vodi je približno $v = \\sqrt{10\\,h}$, kjer je $h$ globina vode v metrih in $v$ hitrost v m/s. Kako globoka je voda, kjer se valovi širijo s hitrostjo $${tx(v)}\\ \\mathrm{m/s}$? Rezultat v metrih zaokroži na dve decimalki.`,
          answer: num(hh, 2, [
            { value: v / 10, why: "Najprej kvadriraj obe strani, da se znebiš korena." },
            { value: v * v * 10, why: "Iz $v^2 = 10\\,h$ izraziš $h$ z deljenjem z $10$, ne z množenjem." },
            { value: (v / 10) ** 2, why: "Kvadriraj obe strani: $v^2 = 10\\,h$. Faktor $10$ je pod korenom, zato ga ne kvadriraš." },
          ], "m"),
          hint: "Vstavi hitrost, obe strani kvadriraj in izrazi $h$.",
          data: { given: [`v = ${tx(v)}\\ \\mathrm{m/s}`], find: ["h"] },
          formula: "v = \\sqrt{10\\,h}",
          solution: `$${tx(v)} = \\sqrt{10\\,h}$\n$${tx(v * v)} = 10\\,h$\n$h = \\dfrac{${tx(v * v)}}{10} ${ap(hh, 2)} ${txr(hh, 2)}\\ \\mathrm{m}$`,
        };
      }
      // raven 3
      const t = r.int(0, 2);
      if (t === 0) {
        // dva korena
        const diff = r.next() < 0.45;
        let p = r.int(0, 6);
        let q = r.int(0, 6);
        if (p === q) return null;
        if (diff && p < q) [p, q] = [q, p];
        const x0 = r.int(-4, 8);
        const a = p * p - x0;
        const b = q * q - x0;
        const c = diff ? p - q : p + q;
        const SA = `\\sqrt{${xm(-a)}}`;
        const SB = `\\sqrt{${xm(-b)}}`;
        const eq = `${SA} ${diff ? "-" : "+"} ${SB} = ${c}`;
        const rhs = diff ? a - b - c * c : c * c + b - a;
        const mistakes = diff
          ? [
              { value: ((a - b + c * c) / (2 * c)) ** 2 - b, why: "Pri urejanju po kvadriranju preveri predznake: na drugo stran prenašaš tudi $c^2$." },
              { value: ((a - b - c * c) / c) ** 2 - b, why: "Dvojni zmnožek pri $(c + \\sqrt{B})^2$ je $2c\\sqrt{B}$: deli z $2c$." },
            ]
          : [
              { value: (c * c - a - b) / 2, why: "$(\\sqrt{A} + \\sqrt{B})^2 \\ne A + B$: pozabil si dvojni zmnožek. Najprej osami en koren." },
              { value: ((c * c + b - a) / c) ** 2 - b, why: "Dvojni zmnožek pri $(c - \\sqrt{B})^2$ je $2c\\sqrt{B}$: deli z $2c$." },
            ];
        return {
          text: `Reši enačbo $${eq}$.`,
          answer: num(x0, null, mistakes),
          zeroOk: true,
          hint: "Osami en koren in kvadriraj. Nato osami drugi koren in kvadriraj še enkrat. Na koncu naredi preizkus.",
          data: { given: [eq], find: ["x"] },
          formula: ["(u \\pm v)^2 = u^2 \\pm 2uv + v^2", "\\text{preizkus v prvotni enačbi}"],
          solution: `Pogoja: $x \\ge ${-a}$ in $x \\ge ${-b}$.\nOsamimo prvi koren: $${SA} = ${c} ${diff ? "+" : "-"} ${SB}$\nKvadriramo: $${xm(-a)} = ${c * c} ${diff ? "+" : "-"} ${2 * c}${SB} + ${xm(-b)}$\nUredimo: $${2 * c}${SB} = ${rhs}$, torej $${SB} = ${q}$\nKvadriramo: $${xm(-b)} = ${q * q}$, $x = ${x0}$\nPreizkus: $\\sqrt{${x0 + a}} ${diff ? "-" : "+"} \\sqrt{${x0 + b}} = ${p} ${diff ? "-" : "+"} ${q} = ${c}$, rešitev ustreza.`,
        };
      }
      if (t === 1) {
        // koliko rešitev ima √(ax + b) = x + c
        const want = r.pick([0, 1, 1, 2, 2]);
        let pick = null;
        for (let i = 0; i < 60 && !pick; i++) {
          const c = r.int(-3, 3);
          const x1 = r.int(-8, 8);
          const x2 = r.int(-8, 8);
          const a = x1 + x2 + 2 * c;
          const b = c * c - x1 * x2;
          if (x1 >= x2 || a === 0 || Math.abs(a) > 12 || b === 0) continue;
          const cnt = (x1 + c >= 0) + (x2 + c >= 0);
          if (cnt === want) pick = { c, x1, x2, a, b, cnt };
        }
        if (!pick) return null;
        const { c, x1, x2, a, b, cnt } = pick;
        const A = poly([a, b]);
        const R = xm(-c);
        const lhs = (x) => (c === 0 ? `${x}` : `${x} ${sg(c)} = ${x + c}`);
        const ok = (x) => (x + c >= 0 ? `$${lhs(x)} \\ge 0$, ustreza` : `$${lhs(x)} < 0$, navidezna rešitev`);
        return {
          text: `Koliko realnih rešitev ima enačba $\\sqrt{${A}} = ${R}$?`,
          answer: num(cnt, null, [
            cnt < 2
              ? { value: 2, why: "Kvadriranje lahko doda navidezne rešitve: vsakega kandidata preveri v prvotni enačbi." }
              : { value: 1, why: "Kvadriranje lahko doda navidezno rešitev, ni pa nujno: preizkus naredi za vsakega kandidata posebej." },
            { value: cnt === 1 ? 0 : 1, why: "Koren je nenegativen, zato rešitev ustreza natanko tedaj, ko je desna stran $\\ge 0$. Preveri vsakega kandidata." },
          ]),
          zeroOk: true,
          hint: "Kvadriraj, reši kvadratno enačbo in za vsakega kandidata preveri, ali je desna stran nenegativna.",
          data: { given: [`\\sqrt{${A}} = ${R}`], find: ["\\text{število rešitev}"] },
          formula: ["\\sqrt{A} = B \\Leftrightarrow A = B^2 \\text{ in } B \\ge 0"],
          solution: `Kvadriramo: $${A} = ${c === 0 ? "x^2" : `(${R})^2`}$\n$${poly([1, 2 * c - a, c * c - b])} = 0$, $${facs(x1, x2)} = 0$: kandidata $${x1}$ in $${x2}$\nPogoj $${R} \\ge 0$: za $${x1}$ je ${ok(x1)}; za $${x2}$ je ${ok(x2)}.\nŠtevilo rešitev: $${cnt}$`,
        };
      }
      // obrestno obrestovanje / rast: (1 + p)^n = q
      const nm = name(r);
      const n = r.pick([2, 3, 4, 5, 6]);
      const pop = r.next() < 0.45;
      const p = pop ? r.pick([0.5, 1, 1.5, 2, 2.5, 3]) : r.pick([1.5, 2, 2.5, 3, 3.5, 4, 4.5, 5]);
      const K0 = pop ? r.int(8, 40) * 500 : r.pick([1000, 1500, 2000, 2500, 3000, 4000, 5000]);
      const Kn = pop ? Math.round(K0 * (1 + p / 100) ** n) : r2(K0 * (1 + p / 100) ** n);
      const q = Kn / K0;
      const root = q ** (1 / n);
      const pp = (root - 1) * 100;
      // Vmesna rezultata z dovolj mesti, da se veriga izide v isti desetinki odstotka kot odgovor.
      const dr = decimalke(root, 5, (x) => (x - 1) * 100, 1);
      if (dr == null) return null;
      const dq = decimalke(q, 5, (x) => x ** (1 / n), dr);
      if (dq == null) return null;
      const text = pop
        ? `Mesto je imelo $${K0}$ prebivalcev, po $${n}$ letih pa $${Kn}$. Za koliko odstotkov se je število prebivalcev v povprečju povečalo vsako leto, če je bila letna rast ves čas enaka? Zaokroži na desetinko odstotka.`
        : `${nm} je ${g(nm, "vložil", "vložila")} $${K0}$ € na varčevalni račun z obrestnim obrestovanjem (obresti se pripišejo enkrat letno). Po $${n}$ letih je na računu $${tx(Kn, 2)}$ €. Kolikšna je letna obrestna mera? Zaokroži na desetinko odstotka.`;
      return {
        text,
        answer: { ...num(pp, 1, [
          { value: ((q - 1) / n) * 100, why: "Rast ni enakomerna (linearna): vsako leto se poveča že povečana vrednost, zato rešiš enačbo $(1 + p)^n = q$." },
          { value: (q - 1) * 100, why: "To je skupna rast v vseh letih skupaj, ne letna." },
          { value: root * 100, why: "To je faktor rasti $1 + p$ v odstotkih: odštej še $100\\ \\%$." },
        ], "%"), unitAlternatives: ["odstotkov", "odstotka"] },
        hint: "Zapiši enačbo $K_0(1 + p)^n = K_n$, osami potenco in koreni.",
        data: { given: [`K_0 = ${K0}`, `K_${n} = ${tx(Kn)}`, `n = ${n}`], find: ["p\\ (\\%)"] },
        formula: "K_n = K_0 (1 + p)^n",
        solution: `$${K0}\\,(1 + p)^{${n}} = ${tx(Kn)}$\n$(1 + p)^{${n}} = \\dfrac{${tx(Kn)}}{${K0}} ${ap(q, dq)} ${txr(q, dq)}$\n$1 + p = ${rootT(n, txr(q, dq))} \\approx ${txr(root, dr)}$\n$p \\approx ${txr(root - 1, dr)} \\approx ${txr(pp, 1)}\\ \\%$`,
      };
    },
  },

  // ---------------- presečišča parabol, sistemi kvadratnih neenačb ----------------
  {
    id: P + "presecisca-sistemi",
    topics: [T("presecisca-parabol-in-sistemi-kvadratnih-neenacb"), "MAT-SS-2/mesane-naloge-1-in-2-letnika", "MAT-SS-4/vadbena-maturitetna-pola"],
    gen(level, r) {
      if (level === 1) {
        const t = r.int(0, 2);
        if (t === 0 || t === 1) {
          const want = r.pick([0, 1, 2, 2]);
          const L = parLine(r, want);
          const { a, b, c, k, n, D } = L;
          const pf = poly([a, b, c]);
          const lf = poly([k, n]);
          const own = cntD(b * b - 4 * a * c);
          const signErr = cntD((b + k) ** 2 - 4 * a * (c + n));
          const eqT = poly([a, b - k, c - n]);
          const sol = `$${pf} = ${lf}$\n$${eqT} = 0$\n$D = ${pt(b - k)}^2 - 4 \\cdot ${pt(a)} \\cdot ${pt(c - n)} = ${D}$\n${D > 0 ? "$D > 0$: dve presečišči, premica je sekanta." : D === 0 ? "$D = 0$: eno dotikališče, premica je tangenta." : "$D < 0$: ni presečišč, premica je mimobežnica."}`;
          const base = {
            hint: "Izenači desni strani, vse prenesi na levo in izračunaj diskriminanto dobljene kvadratne enačbe.",
            data: { given: [`y = ${pf}`, `y = ${lf}`], find: [t === 0 ? "\\text{število presečišč}" : "\\text{lega premice}"] },
            formula: ["ax^2 + bx + c = kx + n", "D = (b - k)^2 - 4a(c - n)"],
            solution: sol,
          };
          if (t === 0) {
            return {
              text: `Koliko skupnih točk imata parabola $y = ${pf}$ in premica $y = ${lf}$?`,
              answer: num(cntD(D), null, [
                { value: own, why: "To je število ničel parabole (presečišč z osjo $x$). Parabolo izenači s premico." },
                { value: signErr, why: "Ko premico preneseš na levo, spremeni predznak obema členoma." },
                { value: D === 0 ? 2 : NaN, why: "Pri $D = 0$ ima kvadratna enačba eno (dvojno) rešitev." },
              ]),
              zeroOk: true,
              ...base,
            };
          }
          const cnt = cntD(D);
          const why = (o) =>
            ({
              2: "Sekanta ima dve presečišči, takrat je $D > 0$. Izračunaj diskriminanto enačbe $f(x) = g(x)$.",
              1: "Tangenta se parabole dotakne, takrat je $D = 0$. Izračunaj diskriminanto enačbe $f(x) = g(x)$.",
              0: own > 0 || signErr > 0 ? "Mimobežnica nima presečišč, takrat je $D < 0$. Pazi: ničle parabole tu niso pomembne." : "Mimobežnica nima presečišč, takrat je $D < 0$. Izračunaj diskriminanto enačbe $f(x) = g(x)$.",
            })[o];
          return {
            text: `Kakšna je premica $y = ${lf}$ glede na parabolo $y = ${pf}$?`,
            answer: pickAns(r, PL_KIND[cnt], [2, 1, 0].filter((o) => o !== cnt).map((o) => [PL_KIND[o], why(o)])),
            ...base,
          };
        }
        // abscisa presečišča (a = 1)
        const v = r.shuffle([-6, -5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5, 6, 7]).slice(0, 2);
        const [x1, x2] = v.sort((p, q) => p - q);
        const k = r.int(-4, 4);
        const n = r.int(-6, 6);
        const b = k - (x1 + x2);
        const c = n + x1 * x2;
        const right = r.next() < 0.5;
        const ans = right ? x2 : x1;
        const pf = poly([1, b, c]);
        const lf = poly([k, n]);
        return {
          text: `Parabola $y = ${pf}$ in premica $y = ${lf}$ se sekata v dveh točkah. Vpiši absciso presečišča, ki leži bolj ${right ? "desno" : "levo"}.`,
          answer: num(ans, null, [
            { value: right ? x1 : x2, why: `To je abscisa drugega presečišča. Bolj ${right ? "desno" : "levo"} leži točka z ${right ? "večjo" : "manjšo"} absciso.` },
            { value: -ans, why: "Iz faktorja $(x - m) = 0$ sledi $x = m$: pazi na predznak." },
            { value: k * ans + n, why: "To je ordinata presečišča. Iščeš absciso ($x$)." },
          ]),
          zeroOk: true,
          hint: "Izenači desni strani, vse prenesi na levo in kvadratno enačbo razstavi.",
          data: { given: [`y = ${pf}`, `y = ${lf}`], find: [`x_{${right ? "\\text{desno}" : "\\text{levo}"}}`] },
          formula: "f(x) = g(x)",
          solution: `$${pf} = ${lf}$\n$${poly([1, b - k, c - n])} = 0$\n$${facs(x1, x2)} = 0$: $x_1 = ${x1}$, $x_2 = ${x2}$\nBolj ${right ? "desno" : "levo"} je presečišče z absciso $${ans}$.`,
        };
      }
      if (level === 2) {
        const t = r.int(0, 2);
        if (t === 0) {
          // ordinata presečišča parabole in premice
          const a = r.pick([-2, -1, 2, 3]);
          const v = r.shuffle([-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5, 6]).slice(0, 2);
          const [x1, x2] = v.sort((p, q) => p - q);
          const k = r.nonZero(-4, 4);
          const n = r.int(-6, 6);
          const b = k - a * (x1 + x2);
          const c = n + a * x1 * x2;
          const right = r.next() < 0.5;
          const xi = right ? x2 : x1;
          const xo = right ? x1 : x2;
          const y = k * xi + n;
          const pf = poly([a, b, c]);
          const lf = poly([k, n]);
          return {
            text: `Izračunaj presečišči parabole $y = ${pf}$ in premice $y = ${lf}$. Vpiši ordinato presečišča z ${right ? "večjo" : "manjšo"} absciso.`,
            answer: num(y, null, [
              { value: xi, why: "To je abscisa presečišča. Ordinato dobiš, ko abscisi vstaviš v enačbo premice." },
              { value: k * xo + n, why: `To je ordinata drugega presečišča. Izberi točko z ${right ? "večjo" : "manjšo"} absciso.` },
              { value: -k * xi + n, why: "Iz faktorja $(x - m) = 0$ sledi $x = m$: pazi na predznak abscise." },
            ]),
            zeroOk: true,
            hint: "Izenači desni strani in reši kvadratno enačbo. Ordinato izračunaj iz preprostejše funkcije, premice.",
            data: { given: [`y = ${pf}`, `y = ${lf}`], find: ["y"] },
            formula: ["f(x) = g(x)", "y = g(x_i)"],
            solution: `$${pf} = ${lf}$\n$${poly([a, b - k, c - n])} = 0$\n$${a < 0 ? "-" : ""}${Math.abs(a) === 1 ? "" : Math.abs(a)}${facs(x1, x2)} = 0$: $x_1 = ${x1}$, $x_2 = ${x2}$\nPresečišči: $${pnt(x1, k * x1 + n)}$ in $${pnt(x2, k * x2 + n)}$\nOrdinata pri $x = ${xi}$: $y = ${evT([k, n], xi)} = ${y}$`,
          };
        }
        if (t === 1) {
          // dve paraboli
          const a2 = r.pick([-1, 1, 2, -2]);
          const b2 = r.int(-4, 4);
          const c2 = r.int(-5, 5);
          if (r.next() < 0.35) {
            // enaka vodilna koeficienta → linearna enačba
            const b1 = r.int(-6, 6);
            const c1 = r.int(-8, 8);
            if (b1 === b2 || c1 === c2) return null;
            const fP = poly([a2, b1, c1]);
            const gP = poly([a2, b2, c2]);
            return {
              text: `Paraboli $y = ${fP}$ in $y = ${gP}$ imata natanko eno presečišče. Izračunaj njegovo absciso (ulomek ali celo število).`,
              answer: frA(c2 - c1, b1 - b2, [
                { value: (c1 - c2) / (b1 - b2), why: "Ko člen preneseš na drugo stran, mu spremeni predznak." },
                { value: (c2 - c1) / (b1 + b2), why: `Člen $${poly([b2, 0])}$ na levi dobi nasprotni predznak.` },
              ]),
              hint: "Izenači desni strani. Kvadratna člena se odštejeta, ostane linearna enačba.",
              data: { given: [`y = ${fP}`, `y = ${gP}`], find: ["x"] },
              formula: "f(x) = g(x)",
              solution: `$${fP} = ${gP}$\nKvadratna člena se odštejeta: $${poly([b1 - b2, c1 - c2])} = 0$\n$x = ${ft(c2 - c1, b1 - b2)}$`,
            };
          }
          let a1 = r.pick([-2, -1, 1, 2, 3]);
          if (a1 === a2) a1 = -a2;
          const d = a1 - a2;
          const v = r.shuffle([-4, -3, -2, -1, 0, 1, 2, 3, 4, 5]).slice(0, 2);
          const [x1, x2] = v.sort((p, q) => p - q);
          const b1 = b2 - d * (x1 + x2);
          const c1 = c2 + d * x1 * x2;
          const fP = poly([a1, b1, c1]);
          const gP = poly([a2, b2, c2]);
          const right = r.next() < 0.5;
          const xi = right ? x2 : x1;
          const xo = right ? x1 : x2;
          const yv = ev([a2, b2, c2], xi);
          return {
            text: `Poišči presečišči parabol $y = ${fP}$ in $y = ${gP}$. Vpiši ordinato presečišča z ${right ? "večjo" : "manjšo"} absciso.`,
            answer: num(yv, null, [
              { value: xi, why: "To je abscisa presečišča. Ordinato dobiš, ko absciso vstaviš v eno od enačb." },
              { value: ev([a2, b2, c2], xo), why: `To je ordinata drugega presečišča. Izberi točko z ${right ? "večjo" : "manjšo"} absciso.` },
              { value: ev([a2, b2, c2], -xi), why: "Iz faktorja $(x - m) = 0$ sledi $x = m$: pazi na predznak abscise." },
            ]),
            zeroOk: true,
            hint: "Izenači desni strani in vse prenesi na levo. Dobiš kvadratno enačbo.",
            data: { given: [`y = ${fP}`, `y = ${gP}`], find: ["y"] },
            formula: "f(x) = g(x)",
            solution: `$${fP} = ${gP}$\n$${poly([d, b1 - b2, c1 - c2])} = 0$\n$${d < 0 ? "-" : ""}${Math.abs(d) === 1 ? "" : Math.abs(d)}${facs(x1, x2)} = 0$: $x_1 = ${x1}$, $x_2 = ${x2}$\n$y = ${evT([a2, b2, c2], xi)} = ${yv}$`,
          };
        }
        // besedilna naloga: parabolični let in pobočje
        const nm = name(r);
        const a = r.pick([0.1, 0.2, 0.25, 0.5]);
        const b = r.pick([1, 1.2, 1.5, 2, 2.5]);
        const k = r.pick([0.2, 0.25, 0.3, 0.4, 0.5]);
        const x = cl((b - k) / a);
        const y = cl(k * x);
        const ctx = r.pick([
          { intro: `${nm} brcne žogo z vznožja travnatega nasipa. Žoga leti po paraboli`, slope: "pobočje nasipa", hit: "žoga pade na nasip", flat: "bi žoga padla na vodoravna tla" },
          { intro: `${nm} drži vrtno cev pri tleh ob vznožju klančine. Curek vode teče po paraboli`, slope: "klančina", hit: "curek zadene klančino", flat: "bi curek zadel vodoravna tla" },
          { intro: `${nm} z vznožja hriba izstreli raketo za ognjemet. Leti po paraboli`, slope: "pobočje", hit: "raketa pade na pobočje", flat: "bi raketa padla na vodoravna tla" },
        ]);
        const askY = r.next() < 0.4;
        const pP = poly([-a, b, 0]);
        const lP = poly([k, 0]);
        return {
          text: `${ctx.intro} $y = ${pP}$, ${ctx.slope} pa se dviga po premici $y = ${lP}$. Pri tem je $x$ vodoravna razdalja od začetne točke, $y$ višina, oboje v metrih. ${askY ? `Na kolikšni višini ${ctx.hit}?` : `Na kolikšni vodoravni razdalji ${ctx.hit}?`} Rezultat v metrih zaokroži na dve decimalki.`,
          answer: askY
            ? num(y, 2, [
                { value: x, why: "To je vodoravna razdalja. Višino dobiš, ko jo vstaviš v enačbo premice." },
                { value: (k * b) / a, why: `Vstavil si ničlo parabole, kjer ${ctx.flat}. Parabolo izenači s premico.` },
                { value: (b * b) / (4 * a), why: "To je najvišja točka poti, ne mesto zadetka." },
              ], "m")
            : num(x, 2, [
                { value: b / a, why: `To je ničla parabole: tam ${ctx.flat}. Parabolo izenači s premico.` },
                { value: (b + k) / a, why: "Ko premico preneseš na levo, spremeni predznak." },
              ], "m"),
          hint: "Izenači enačbo parabole in premice. Izpostavi $x$.",
          data: { given: [`y = ${pP}`, `y = ${lP}`], find: [askY ? "y" : "x"] },
          formula: "f(x) = g(x)",
          solution: `$${pP} = ${lP}$\n$${poly([-a, b - k, 0])} = 0$, $x\\,(${poly([-a, b - k])}) = 0$\n$x = 0$ (začetna točka) ali $x = \\dfrac{${tx(b - k)}}{${tx(a)}} ${ap(x, 2)} ${txr(x, 2)}\\ \\mathrm{m}$${askY ? `\nVišina: $y = ${tx(k)} \\cdot ${txr(x, 2)} ${ap(y, 2)} ${txr(y, 2)}\\ \\mathrm{m}$` : ""}`,
        };
      }
      // raven 3
      const t = r.int(0, 3);
      if (t === 0) {
        // sistem: vsota ali število celih rešitev
        const q = quadSys(r);
        const ks = intsOf(q.ok);
        if (q.trivial || !ks || ks.length === 0 || ks.length > 12) return null;
        const askSum = r.next() < 0.5;
        const val = (ok) => {
          const xs = intsOf(ok);
          if (!xs) return NaN;
          return askSum ? sumOf(xs) : xs.length;
        };
        return {
          text: `Reši sistem neenačb ${sysText(q)}. ${askSum ? "Koliko je vsota vseh celih rešitev sistema?" : "Koliko celih števil reši sistem?"}`,
          answer: num(askSum ? sumOf(ks) : ks.length, null, sysWrong(q).map((w) => ({ value: val(w.ok), why: w.why }))),
          hint: "Reši vsako neenačbo posebej (razstavi in skiciraj parabolo). Obe rešitvi nariši na isto številsko premico in vzemi presek.",
          data: { given: [`f(x) = ${poly(q.F)}`, `g(x) = ${poly(q.G)}`], find: [askSum ? "\\text{vsota celih rešitev}" : "\\text{število celih rešitev}"] },
          formula: SYS_FORMULA,
          solution: [...sysSteps(q), `Cela števila: ${listInts(ks)}${askSum ? `; vsota je $${sumOf(ks)}$` : `; teh je $${ks.length}$`}.`].join("\n"),
        };
      }
      if (t === 1) {
        // sistem: krajišče z racionalno ničlo
        // Iščemo sistem, katerega rešitev je en omejen interval, ki se razlikuje od rešitev obeh
        // neenačb, z racionalno ničlo u/m kot enim od krajišč.
        let C = null;
        for (let i = 0; i < 300 && !C; i++) {
          const m = r.pick([2, 3]);
          const u = r.int(-7, 9);
          const v = r.int(-4, 5);
          const qv = r.shuffle([-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5, 6]).slice(0, 2).sort((p, w) => p - w);
          if (u % m === 0 || qv.includes(v)) continue;
          const s1 = r.pick([1, -1]);
          const s2 = r.pick([1, -1]);
          const r1 = r.pick(RELS);
          const r2_ = r.pick(RELS);
          const F = [s1 * m, -s1 * (u + m * v), s1 * u * v];
          const G = [s2, -s2 * (qv[0] + qv[1]), s2 * qv[0] * qv[1]];
          const A = (x) => holds(ev(F, x), r1);
          const B = (x) => holds(ev(G, x), r2_);
          const cu = { x: u / m, tex: ft(u, m), n: u, d: m };
          const crit = [cu, icr(v), icr(qv[0]), icr(qv[1])];
          const S = solveSet(crit, (x) => A(x) && B(x));
          const S1 = solveSet([cu, icr(v)], A).tex;
          const S2 = solveSet([icr(qv[0]), icr(qv[1])], B).tex;
          const pc = S.pieces[0];
          if (S.pieces.length !== 1 || !pc.lo || !pc.hi || pc.single || S.tex === S1 || S.tex === S2) continue;
          if (pc.lo !== cu && pc.hi !== cu) continue;
          C = { m, u, v, qv, s1, s2, r1, r2_, F, G, cu, crit, S, S1, S2, pc };
        }
        if (!C) return null;
        const { m, u, v, qv, s1, s2, r1, r2_, F, G, cu, crit, S, S1, S2, pc } = C;
        const left = r.next() < 0.75 ? pc.lo === cu : pc.lo !== cu;
        const e = left ? pc.lo : pc.hi;
        const ms = [];
        if (e === cu) ms.push({ value: -u / m, why: `Ničla faktorja $${poly([m, -u])}$ je rešitev enačbe $${poly([m, -u])} = 0$: pazi na predznak.` });
        for (const z of crit) if (z !== pc.lo && z !== pc.hi) ms.push({ value: z.x, why: "To je ničla ene od parabol, a ni krajišče preseka. Obe množici nariši na isto številsko premico." });
        const fT = `${s1 < 0 ? "-" : ""}(${poly([m, -u])})${fac(v)}`;
        return {
          text: `Množica rešitev sistema $${poly(F)} ${REL[r1]} 0$ in $${poly(G)} ${REL[r2_]} 0$ je interval. Vpiši njegovo ${left ? "levo" : "desno"} krajišče (ulomek ali celo število).`,
          answer: frA(e.n, e.d, ms),
          zeroOk: true,
          hint: "Prvo kvadratno funkcijo razstavi (ena ničla ni celo število). Reši vsako neenačbo posebej in vzemi presek.",
          data: { given: [`f(x) = ${poly(F)}`, `g(x) = ${poly(G)}`], find: [`\\text{${left ? "levo" : "desno"} krajišče}`] },
          formula: SYS_FORMULA,
          solution: `$${poly(F)} = ${fT}$: ničli $${ft(u, m)}$ in $${v}$, rešitev $${S1}$\n$${poly(G)} = ${facT(s2, qv[0], qv[1])}$: ničli $${qv[0]}$ in $${qv[1]}$, rešitev $${S2}$\nPresek: $x \\in ${S.tex}$\n${left ? "Levo" : "Desno"} krajišče: $${e.tex}$`,
        };
      }
      if (t === 2) {
        // izbira množice rešitev sistema
        const q = quadSys(r);
        const S = q.S;
        if (q.trivial || !S.pieces.length) return null;
        const wrongs = sysWrong(q).map((w) => [solveSet(q.crit, w.ok).tex, w.why]);
        const ans = pickAns(r, S.tex, wrongs);
        if (ans.options.length < 3) return null;
        return {
          text: `Katera množica je rešitev sistema neenačb ${sysText(q)}?`,
          answer: ans,
          options_tex: true,
          hint: "Reši vsako neenačbo posebej s skico parabole. Nato poišči števila, ki zadoščajo obema.",
          data: { given: [`f(x) = ${poly(q.F)}`, `g(x) = ${poly(q.G)}`], find: ["\\text{množica rešitev sistema}"] },
          formula: SYS_FORMULA,
          solution: sysSteps(q).join("\n"),
        };
      }
      // tangenta: parameter n ali dotikališče
      const a = r.pick([1, -1, 2, -2]);
      const x0 = r.int(-3, 3);
      const k = r.int(-3, 3);
      const n = r.int(-6, 6);
      const b = k - 2 * a * x0;
      const c = n + a * x0 * x0;
      const pf = poly([a, b, c]);
      const eqT = (nn) => poly([a, b - k, c - nn]);
      if (r.next() < 0.6) {
        return {
          text: `Za katero število $n$ je premica $y = ${poly([k, 0]).replace(/^0$/, "")}${k === 0 ? "n" : " + n"}$ tangenta parabole $y = ${pf}$?`,
          answer: num(n, null, [
            { value: c + (b - k) ** 2 / (4 * a), why: "Za tangento velja $D = 0$. Pri izražanju $n$ iz te enačbe preveri predznak." },
            { value: c - (b + k) ** 2 / (4 * a), why: "Ko premico preneseš na levo, dobi člen $kx$ nasprotni predznak: koeficient je $b - k$." },
            { value: c, why: "Premica skozi presečišče parabole z osjo $y$ ni nujno tangenta: postavi $D = 0$." },
          ]),
          zeroOk: true,
          hint: "Izenači parabolo in premico. Premica je tangenta, ko ima dobljena kvadratna enačba diskriminanto $0$.",
          data: { given: [`y = ${pf}`, `y = ${poly([k, 0]).replace(/^0$/, "")}${k === 0 ? "n" : " + n"}`], find: ["n"] },
          formula: ["D = (b - k)^2 - 4a(c - n)", "\\text{tangenta: } D = 0"],
          solution: `$${pf} = ${poly([k, 0]).replace(/^0$/, "")}${k === 0 ? "n" : " + n"}$\n$${poly([a, b - k, 0])} + (${c} - n) = 0$\n$D = ${pt(b - k)}^2 - 4 \\cdot ${pt(a)} \\cdot (${c} - n) = 0$\n$${c} - n = ${ft((b - k) ** 2, 4 * a)}$, $n = ${n}$`,
        };
      }
      const lf = poly([k, n]);
      const y0 = k * x0 + n;
      const vy = c - (b * b) / (4 * a);
      return {
        text: `Premica $y = ${lf}$ je tangenta parabole $y = ${pf}$. Izračunaj ordinato dotikališča.`,
        answer: num(y0, null, [
          { value: x0, why: "To je abscisa dotikališča. Ordinato dobiš iz enačbe premice." },
          { value: vy, why: "To je ordinata temena parabole. Dotikališče s tangento je drugje: izenači parabolo in premico." },
          { value: k * -x0 + n, why: "Pazi na predznak: dvojna ničla $a(x - x_0)^2 = 0$ je $x = x_0$." },
        ]),
        zeroOk: true,
        hint: "Izenači parabolo in premico. Dobiš kvadratno enačbo z dvojno rešitvijo: to je abscisa dotikališča.",
        data: { given: [`y = ${pf}`, `y = ${lf}`], find: ["y_0"] },
        formula: ["f(x) = g(x)", "D = 0:\\ x_0 = -\\dfrac{b - k}{2a}"],
        solution: `$${eqT(n)} = 0$\n$${a < 0 ? "-" : ""}${Math.abs(a) === 1 ? "" : Math.abs(a)}${x0 === 0 ? "x^2" : `(${xm(x0)})^2`} = 0$: dvojna rešitev $x_0 = ${x0}$\n$y_0 = ${evT([k, n], x0)} = ${y0}$\nDotikališče: $${pnt(x0, y0)}$`,
      };
    },
  },

  // ---------------- absolutna vrednost, stopničaste funkcije ----------------
  {
    id: P + "absolutna-stopnicaste",
    topics: [T("grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije"), "MAT-SS-2/mesane-naloge-1-in-2-letnika", "MAT-SS-4/vadbena-maturitetna-pola"],
    gen(level, r) {
      if (level === 1) {
        const t = r.int(0, 2);
        if (t === 0) {
          // celi del
          const dec = () => r.int(0, 7) + r.pick([1, 2, 3, 4, 6, 7, 8, 9]) / 10;
          const u = dec();
          let v;
          let vT;
          if (r.next() < 0.4) {
            const d = r.pick([3, 4, 6, 7]);
            const nn = r.int(d + 1, 4 * d);
            if (nn % d === 0) return null;
            v = -nn / d;
            vT = ft(-nn, d);
          } else {
            v = -dec();
            vT = tx(v);
          }
          const [x1, x2, t1, t2] = r.next() < 0.5 ? [u, v, tx(u), vT] : [v, u, vT, tx(u)];
          const op = r.pick([1, -1]);
          const f1 = Math.floor(x1);
          const f2 = Math.floor(x2);
          const E = f1 + op * f2;
          const opT = op > 0 ? "+" : "-";
          return {
            text: `Izračunaj $${fl(t1)} ${opT} ${fl(t2)}$.`,
            answer: num(E, null, [
              { value: Math.trunc(x1) + op * Math.trunc(x2), why: "Celi del negativnega števila ni del pred decimalno vejico: $\\lfloor x \\rfloor$ je največje celo število, ki ni večje od $x$ (pri negativnem gremo navzdol)." },
              { value: Math.round(x1) + op * Math.round(x2), why: "Celi del ni zaokroževanje: vzameš največje celo število, ki ni večje od $x$." },
              { value: Math.ceil(x1) + op * Math.ceil(x2), why: "Celi del vedno vodi navzdol (v levo na številski premici), ne navzgor." },
            ]),
            hint: "Vsako število postavi na številsko premico in poišči najbližje celo število levo od njega (ali njega samega).",
            data: { given: [`x_1 = ${t1}`, `x_2 = ${t2}`], find: ["\\text{vrednost}"] },
            formula: "\\lfloor x \\rfloor = \\max\\{k \\in \\mathbb{Z} : k \\le x\\}",
            solution: `$${fl(t1)} = ${f1}$${x1 < 0 ? " (pri negativnem številu gremo navzdol)" : ""}\n$${fl(t2)} = ${f2}$${x2 < 0 ? " (pri negativnem številu gremo navzdol)" : ""}\n$${f1} ${opT} ${pt(f2)} = ${E}$`,
          };
        }
        if (t === 1) {
          // parkirnina
          const p1 = r.pick([0.5, 0.8, 1, 1.2, 1.5, 2]);
          const p2 = r.pick([0.6, 0.8, 1, 1.2, 1.5, 2]);
          if (p1 === p2) return null;
          const h = r.int(1, 5);
          const mins = r.pick([0, 0, 10, 15, 20, 30, 40, 45, 50]);
          const Tm = 60 * h + mins;
          if (Tm <= 60) return null;
          const H = Math.ceil(Tm / 60);
          const price = p1 + p2 * (H - 1);
          const inMin = r.next() < 0.3;
          const tGiven = inMin || !mins ? `t = ${inMin ? Tm : h}\\ \\mathrm{${inMin ? "min" : "h"}}` : `t = ${h}\\ \\mathrm{h}\\ ${mins}\\ \\mathrm{min}`;
          const dur = inMin ? `$${Tm}$ minut` : mins ? `${sk(h, "uro", "uri", "ure", "ur")} in $${mins}$ minut` : sk(h, "uro", "uri", "ure", "ur");
          const nm = name(r);
          return {
            text: `Na parkirišču stane prva ura $${eT(p1)}$, vsaka nadaljnja začeta ura pa $${eT(p2)}$ (ob natanko polni uri se naslednja ura še ne začne). ${nm} parkira ${dur}. Koliko plača?`,
            answer: eur(price, [
              { value: mins === 0 ? p1 + p2 * H : NaN, why: "Pri natanko celem številu ur se nova ura še ni začela: polna pika je na desnem koncu stopnice." },
              { value: p1 + p2 * (Tm / 60 - 1), why: "Plača se vsaka začeta ura v celoti, ne le del ure." },
              { value: p1 + p2 * (Math.floor(Tm / 60) - 1), why: "Začeta ura se plača v celoti: število ur zaokroži navzgor." },
            ]),
            hint: "Ugotovi, koliko ur se je začelo. Prva ura ima svojo ceno, vsaka naslednja začeta ura pa drugo.",
            data: { given: [tGiven, `p_1 = ${eT(p1)}`, `p_2 = ${eT(p2)}`], find: ["C"] },
            formula: "C = p_1 + p_2 \\cdot (\\text{začete ure} - 1)",
            solution: `Čas: $${Tm}$ minut, začetih ur je $${H}$${mins === 0 ? " (pri natanko celi uri se nova ura še ne začne)" : ""}.\n$C = ${tx(p1, 2)} + ${tx(p2, 2)} \\cdot ${H - 1} = ${eT(price)}$`,
          };
        }
        // poštnina / dostava
        const parcel = r.next() < 0.4;
        const lims = parcel ? r.pick([[2, 5, 10, 20], [1, 3, 5, 10], [5, 10, 15, 30]]) : r.pick([[20, 50, 100, 250], [50, 100, 250, 500], [100, 250, 500, 1000]]);
        const prices = [];
        let pr = parcel ? r.pick([3.5, 4, 4.5, 5]) : r.pick([0.55, 0.65, 0.75, 0.85, 0.95]);
        for (let i = 0; i < 4; i++) {
          prices.push(r2(pr));
          pr += parcel ? r.pick([1, 1.5, 2, 2.5]) : r.pick([0.2, 0.3, 0.4, 0.5]);
        }
        const onB = r.next() < 0.5;
        const i = onB ? r.int(0, 2) : r.int(1, 3);
        let m;
        if (onB) m = lims[i];
        else if (parcel) m = r2(lims[i - 1] + 0.1 * r.int(1, Math.round((lims[i] - lims[i - 1]) * 10) - 1));
        else m = r.int(lims[i - 1] + 1, lims[i] - 1);
        const u = parcel ? "kg" : "g";
        const tbl = lims.map((l, j) => `do $${l}\\ \\mathrm{${u}}$: $${eT(prices[j])}$`).join(", ");
        return {
          text: `${parcel ? "Dostava paketa" : "Poštnina za pismo"} stane: ${tbl} (meja »do« je vključena). Koliko stane ${parcel ? "dostava paketa" : "poštnina za pismo"} z maso $${tx(m)}\\ \\mathrm{${u}}$?`,
          answer: eur(prices[i], [
            onB
              ? { value: prices[i + 1], why: `»Do $${lims[i]}\\ \\mathrm{${u}}$« vključuje tudi natanko $${lims[i]}\\ \\mathrm{${u}}$: polna pika je na desnem koncu stopnice.` }
              : { value: prices[i - 1], why: `${parcel ? "Paket je težji" : "Pismo je težje"} od $${lims[i - 1]}\\ \\mathrm{${u}}$, zato ne spada več v ta razred.` },
            { value: onB ? (i > 0 ? prices[i - 1] : NaN) : prices[i + 1] ?? NaN, why: "Poišči prvi razred »do …«, v katerega masa še spada." },
          ]),
          hint: "Poišči najmanjšo mejo »do …«, ki ni manjša od dane mase.",
          data: { given: [`m = ${tx(m)}\\ \\mathrm{${u}}`], find: ["C"] },
          formula: "\\text{»do } m_i\\text{«: } m \\le m_i",
          solution: `${onB ? `Masa je natanko na meji $${lims[i]}\\ \\mathrm{${u}}$; »do« mejo vključuje (polna pika desno).` : `$${lims[i - 1]} < ${tx(m)} \\le ${lims[i]}$`}\nRazred »do $${lims[i]}\\ \\mathrm{${u}}$«: cena $${eT(prices[i])}$`,
        };
      }
      if (level === 2) {
        const t = r.int(0, 2);
        if (t === 0) {
          // vrednost m|x - a| ± |x - b|
          const a = r.int(-6, 6);
          const b = r.int(-6, 6);
          if (a === b) return null;
          const m = r.pick([1, 1, 2, 3]);
          const s = r.pick([1, 1, -1]);
          const x0 = r.int(-7, 7) + (r.next() < 0.3 ? 0.5 : 0);
          const fT = `${m === 1 ? "" : m}${absT(a)} ${s > 0 ? "+" : "-"} ${absT(b)}`;
          const val = m * Math.abs(x0 - a) + s * Math.abs(x0 - b);
          const inn = (c) => (c === 0 ? tx(x0) : `${tx(x0)} ${sg(-c)}`);
          return {
            text: `Dana je funkcija $f(x) = ${fT}$. Izračunaj $f(${tx(x0)})$.`,
            answer: num(val, null, [
              { value: m * (x0 - a) + s * (x0 - b), why: "Absolutna vrednost negativnega števila je pozitivna: izraza v $|\\ldots|$ izračunaj in vzemi njuni absolutni vrednosti." },
              { value: m === 1 && s > 0 ? Math.abs(2 * x0 - a - b) : NaN, why: "$|u| + |v|$ ni isto kot $|u + v|$: vsako absolutno vrednost izračunaj posebej." },
              { value: m === 1 && s > 0 ? Math.abs(a - b) : NaN, why: `Vsota je enaka $|a - b|$ le za $x$ med $${Math.min(a, b)}$ in $${Math.max(a, b)}$. Vstavi $x$.` },
            ]),
            zeroOk: true,
            hint: "Vstavi število in najprej izračunaj vsak izraz v absolutni vrednosti posebej.",
            data: { given: [`f(x) = ${fT}`, `x = ${tx(x0)}`], find: [`f(${tx(x0)})`] },
            formula: "|u| = u \\text{ za } u \\ge 0,\\ |u| = -u \\text{ za } u < 0",
            solution: `$f(${tx(x0)}) = ${m === 1 ? "" : m}|${inn(a)}| ${s > 0 ? "+" : "-"} |${inn(b)}|$\n$= ${m === 1 ? "" : `${m} \\cdot `}|${tx(x0 - a)}| ${s > 0 ? "+" : "-"} |${tx(x0 - b)}| = ${m === 1 ? "" : `${m} \\cdot `}${tx(Math.abs(x0 - a))} ${s > 0 ? "+" : "-"} ${tx(Math.abs(x0 - b))}$\n$= ${tx(val)}$`,
          };
        }
        if (t === 1) {
          // obratna naloga: največ koliko časa za dani znesek
          const bike = r.next() < 0.45;
          const nm = name(r);
          const p1 = bike ? r.pick([200, 250, 300, 400]) : r.pick([100, 120, 150, 200]);
          const p2 = bike ? r.pick([100, 150, 200]) : r.pick([80, 100, 120, 150, 200]);
          const H = r.int(2, 7);
          if (p1 === p2) return null;
          const extra = 10 * r.int(0, p2 / 10 - 1);
          const X = p1 + p2 * (H - 1) + extra;
          const unit = bike ? 30 : 1;
          const ms = [
            { value: unit * (H - 1), why: bike ? "Tudi prvih $30$ minut šteje: znesek zanje je že odštet, prištej jih." : "Prva ura šteje: znesek zanjo je že odštet, prištej jo." },
            { value: unit * Math.floor(X / p2), why: bike ? "Prvih $30$ minut ima drugačno ceno kot naslednji bloki." : "Prva ura ima drugačno ceno kot nadaljnje ure." },
            { value: unit * (H + 1), why: "Za naslednjo začeto enoto bi moral plačati še en blok, denarja pa ni dovolj." },
          ];
          return {
            text: bike
              ? `Izposoja kolesa stane $${eT(p1 / 100)}$ za prvih $30$ minut in $${eT(p2 / 100)}$ za vsakih nadaljnjih začetih $30$ minut (ob natanko $30$, $60$, … minutah se naslednji blok še ne začne). ${nm} ima $${eT(X / 100)}$. Največ koliko minut lahko vozi? Odgovor zapiši v minutah.`
              : `Na parkirišču stane prva ura $${eT(p1 / 100)}$, vsaka nadaljnja začeta ura pa $${eT(p2 / 100)}$ (ob natanko polni uri se naslednja ura še ne začne). ${nm} ima $${eT(X / 100)}$. Največ koliko ur lahko parkira?`,
            answer: num(unit * H, null, ms),
            hint: "Od zneska odštej ceno prve enote. Nato ugotovi, koliko celih nadaljnjih enot še lahko plačaš.",
            data: { given: [`p_1 = ${eT(p1 / 100)}`, `p_2 = ${eT(p2 / 100)}`, `X = ${eT(X / 100)}`], find: [bike ? "t_{\\max}\\ (\\text{min})" : "t_{\\max}\\ (\\text{h})"] },
            formula: "p_1 + p_2 \\cdot k \\le X",
            solution: `Po prvi enoti ostane $${tx(X / 100, 2)} - ${tx(p1 / 100, 2)} = ${eT((X - p1) / 100)}$.\nNadaljnjih enot: $\\left\\lfloor \\dfrac{${tx((X - p1) / 100, 2)}}{${tx(p2 / 100, 2)}} \\right\\rfloor = ${H - 1}$\nSkupaj ${bike ? `${sk(H, "blok", "bloka", "bloki", "blokov")} po $30$ minut, to je $${30 * H}$ minut` : sk(H, "ura", "uri", "ure", "ur")}. Ob začetku naslednje enote bi bilo treba plačati še $${eT(p2 / 100)}$.`,
          };
        }
        // najmanjša vrednost |x - a| + |x - b|
        const v = r.shuffle([-7, -6, -5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5, 6, 7, 8]).slice(0, 2);
        const [a, b] = v.sort((p, q) => p - q);
        if (b - a < 2) return null;
        const fT = `${absT(a)} + ${absT(b)}`;
        const askCount = r.next() < 0.4;
        const road = r.next() < 0.35 && !askCount;
        if (askCount) {
          return {
            text: `Za koliko celih števil $x$ doseže funkcija $f(x) = ${fT}$ svojo najmanjšo vrednost?`,
            answer: num(b - a + 1, null, [
              { value: b - a, why: "Najmanjšo vrednost funkcija doseže na zaprtem intervalu: šteješ tudi obe krajišči." },
              { value: 1, why: "Graf ni oblike V z eno konico: ima ravno dno med obema ničlama." },
              { value: b - a - 1, why: "Krajišči intervala dna pripadata dnu: tam je vrednost enaka." },
            ]),
            hint: "Nariši graf po primerih: ničli izrazov v absolutnih vrednostih razdelita os na tri dele.",
            data: { given: [`f(x) = ${fT}`], find: ["\\text{število celih } x \\text{ z najmanjšo vrednostjo } f(x)"] },
            formula: "a \\le x \\le b:\\ |x - a| + |x - b| = b - a",
            solution: `Za $x < ${a}$ je $f(x) = ${poly([-2, a + b])}$ (pada), za $x > ${b}$ je $f(x) = ${poly([2, -a - b])}$ (narašča).\nZa $${a} \\le x \\le ${b}$ je $f(x) = (${xm(a)}) - (${xm(b)}) = ${b - a}$: ravno dno.\nCela števila od $${a}$ do $${b}$: $${b} - ${pt(a)} + 1 = ${b - a + 1}$`,
          };
        }
        return {
          text: road
            ? `Ob ravni cesti stojita šola pri kilometru $${a + 10}$ in trgovina pri kilometru $${b + 10}$. Kolikšna je najmanjša možna vsota razdalj od hiše ob tej cesti do šole in do trgovine (v km)?`
            : `Kolikšna je najmanjša vrednost funkcije $f(x) = ${fT}$?`,
          answer: num(b - a, null, [
            { value: road ? NaN : Math.abs(a) + Math.abs(b), why: "To je vrednost pri $x = 0$, najmanjša vrednost pa ni nujno tam." },
            { value: (b - a) / 2, why: "Tudi na sredini intervala je vsota obeh razdalj enaka razdalji med točkama, ne njeni polovici." },
            { value: 2 * (b - a), why: "Na intervalu med točkama se razdalji seštejeta v razdaljo med njima." },
          ], road ? "km" : null),
          hint: road ? "Zapiši vsoto razdalj z absolutnima vrednostma. Premisli, kaj se zgodi, ko je hiša med obema stavbama." : "Odstrani absolutni vrednosti na intervalih, ki jih določata ničli izrazov.",
          data: { given: road ? [`a = ${a + 10}\\ \\mathrm{km}`, `b = ${b + 10}\\ \\mathrm{km}`] : [`f(x) = ${fT}`], find: ["f_{\\min}"] },
          formula: "a \\le x \\le b:\\ |x - a| + |x - b| = b - a",
          solution: road
            ? `Vsota razdalj: $f(x) = |x - ${a + 10}| + |x - ${b + 10}|$\nZunaj intervala $[${a + 10}, ${b + 10}]$ je vsota večja, saj greš do druge stavbe mimo prve.\nZa $${a + 10} \\le x \\le ${b + 10}$: $f(x) = ${b + 10} - ${a + 10} = ${b - a}\\ \\mathrm{km}$`
            : `Za $x < ${a}$: $f(x) = ${poly([-2, a + b])}$, pada.\nZa $${a} \\le x \\le ${b}$: $f(x) = ${b - a}$.\nZa $x > ${b}$: $f(x) = ${poly([2, -a - b])}$, narašča.\nNajmanjša vrednost: $${b - a}$`,
        };
      }
      // raven 3
      const t = r.int(0, 3);
      if (t === 0) {
        // |x^2 - c| = d
        const c = r.pick([1, 2, 3, 4, 5, 6, 8, 9, 12, 16]);
        if (r.next() < 0.3 && c >= 3) {
          return {
            text: `Za koliko celih števil $d$ ima enačba $|x^2 - ${c}| = d$ natanko štiri realne rešitve?`,
            answer: num(c - 1, null, [
              { value: c + 1, why: `Pri $d = 0$ in $d = ${c}$ rešitve niso štiri: preveri obe krajišči.` },
              { value: c, why: `Preveri krajišči: pri $d = ${c}$ se vodoravna premica dotakne vrha grafa v $x = 0$.` },
            ]),
            hint: `Nariši graf $y = |x^2 - ${c}|$: del parabole pod osjo $x$ prezrcali navzgor. Opazuj, koliko presečišč ima vodoravna premica $y = d$.`,
            data: { given: [`|x^2 - ${c}| = d`], find: ["\\text{število celih } d"] },
            formula: "y = |f(x)|: \\text{ del pod osjo } x \\text{ prezrcališ navzgor}",
            solution: `Graf $y = |x^2 - ${c}|$ ima ničli $\\pm\\sqrt{${c}}$ in lokalni vrh $(0, ${c})$.\nPremica $y = d$ ga seka v štirih točkah natanko za $0 < d < ${c}$.\nPri $d = 0$ sta rešitvi $2$, pri $d = ${c}$ pa $3$.\nCela števila $d$: od $1$ do $${c - 1}$, teh je $${c - 1}$.`,
          };
        }
        const kind = r.pick(["neg", "zero", "in", "in", "top", "top", "above"]);
        const d = kind === "neg" ? -r.int(1, 5) : kind === "zero" ? 0 : kind === "in" ? r.int(1, c - 1) : kind === "top" ? c : c + r.int(1, 6);
        if (kind === "in" && c < 2) return null;
        const cnt = { neg: 0, zero: 2, in: 4, top: 3, above: 2 }[kind];
        const plusCnt = c + d > 0 ? 2 : c + d === 0 ? 1 : 0;
        const ms = kind === "neg" ? [] : [{ value: plusCnt, why: "$|A| = d$ pomeni $A = d$ ali $A = -d$. Upoštevaj obe možnosti." }];
        if (kind === "top") ms.push({ value: 4, why: `Pri $x^2 = ${c} - d = 0$ je rešitev ena sama, $x = 0$.` });
        if (kind === "above") ms.push({ value: 4, why: `Enačba $x^2 = ${c} - d$ nima realne rešitve, ker je desna stran negativna.` });
        if (kind === "neg") ms.push({ value: 2, why: "Absolutna vrednost ni nikoli negativna." });
        if (kind === "zero") ms.push({ value: 4, why: "Pri $d = 0$ sta enačbi $A = d$ in $A = -d$ isti." });
        const sq = (w) => (w > 0 ? `dve rešitvi $x = \\pm\\sqrt{${w}}$` : w === 0 ? "ena rešitev $x = 0$" : "ni rešitev");
        return {
          text: `Koliko realnih rešitev ima enačba $|x^2 - ${c}| = ${d}$?`,
          answer: num(cnt, null, ms),
          zeroOk: true,
          hint: `Nariši graf $y = |x^2 - ${c}|$ in vodoravno premico $y = ${d}$. Ali reši enačbi $x^2 - ${c} = ${d}$ in $x^2 - ${c} = ${-d}$.`,
          data: { given: [`|x^2 - ${c}| = ${d}`], find: ["\\text{število rešitev}"] },
          formula: ["|A| = d,\\ d \\ge 0 \\Leftrightarrow A = d \\text{ ali } A = -d", "|A| = d,\\ d < 0: \\text{ ni rešitev}"],
          solution:
            d < 0
              ? `Absolutna vrednost je vedno $\\ge 0$, desna stran $${d}$ pa je negativna.\nŠtevilo rešitev: $0$`
              : `$x^2 - ${c} = ${d}$: $x^2 = ${c + d}$, ${sq(c + d)}\n${d === 0 ? "Pri $d = 0$ je druga enačba ista." : `$x^2 - ${c} = ${-d}$: $x^2 = ${c - d}$, ${sq(c - d)}`}\nŠtevilo rešitev: $${cnt}$ (graf ima vrh $(0, ${c})$, premica $y = ${d}$ ga seka v $${cnt}$ točkah).`,
        };
      }
      if (t === 1) {
        // |x - a| + |x - b| = d
        const v = r.shuffle([-6, -5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5, 6]).slice(0, 2);
        const [a, b] = v.sort((p, q) => p - q);
        const d = b - a + r.int(1, 7);
        const big = r.next() < 0.5;
        const xs = (a + b + d) / 2;
        const xm_ = (a + b - d) / 2;
        const ans = big ? xs : xm_;
        const fT = `${absT(a)} + ${absT(b)}`;
        return {
          text: `Enačba $${fT} = ${d}$ ima dve rešitvi. Vpiši ${big ? "večjo" : "manjšo"}.`,
          answer: num(ans, null, [
            { value: big ? xm_ : xs, why: `To je druga rešitev. Iščeš ${big ? "večjo" : "manjšo"}.` },
            { value: big ? -(a + b + d) / 2 : -(a + b - d) / 2, why: "Ko odstraniš absolutno vrednost negativnega izraza, spremeni predznak obema členoma." },
            { value: big ? b + d : a - d, why: "Na tem intervalu sta oba izraza v absolutnih vrednostih istega predznaka: upoštevaj oba." },
          ]),
          zeroOk: true,
          hint: `Ničli $${a}$ in $${b}$ razdelita os na tri intervale. Na vsakem odstrani absolutni vrednosti in reši linearno enačbo.`,
          data: { given: [`${fT} = ${d}`], find: [big ? "x_{\\text{večja}}" : "x_{\\text{manjša}}"] },
          formula: "|u| = u \\text{ za } u \\ge 0,\\ |u| = -u \\text{ za } u < 0",
          solution: `Za $${a} \\le x \\le ${b}$ je vsota enaka $${b - a} \\ne ${d}$: tam ni rešitev.\nZa $x > ${b}$: $${poly([2, -a - b])} = ${d}$, $x = ${tx(xs)}$\nZa $x < ${a}$: $${poly([-2, a + b])} = ${d}$, $x = ${tx(xm_)}$\n${big ? "Večja" : "Manjša"} rešitev: $${tx(ans)}$`,
        };
      }
      if (t === 2) {
        // najmanjša vrednost vsote treh razdalj ali uteženih razdalj
        if (r.next() < 0.35) {
          const v = r.shuffle([-6, -5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5, 6]).slice(0, 2);
          const [a, b] = v;
          const fT = `2${absT(a)} + ${absT(b)}`;
          const f = (x) => 2 * Math.abs(x - a) + Math.abs(x - b);
          return {
            text: `Kolikšna je najmanjša vrednost funkcije $f(x) = ${fT}$?`,
            answer: num(Math.abs(a - b), null, [
              { value: 2 * Math.abs(a - b), why: `To je vrednost pri $x = ${b}$. Izračunaj vrednost tudi v drugi točki preloma in ju primerjaj.` },
              { value: f((a + b) / 2), why: "Najmanjša vrednost ni na sredini med ničlama: graf ni simetričen, ker imata člena različni uteži." },
              { value: 0, why: "Obeh absolutnih vrednosti hkrati ne moreš izničiti." },
            ]),
            hint: "Funkcija je odsekoma linearna; najmanjša vrednost je v eni od ničel izrazov v absolutnih vrednostih. Izračunaj vrednost v obeh.",
            data: { given: [`f(x) = ${fT}`], find: ["f_{\\min}"] },
            formula: "\\text{odsekoma linearna funkcija: ekstrem v točki preloma}",
            solution: `Graf je sestavljen iz daljic in poltrakov, prelomi se v $x = ${a}$ in $x = ${b}$.\n$f(${a}) = 2 \\cdot 0 + |${tx(a - b)}| = ${Math.abs(a - b)}$\n$f(${b}) = 2 \\cdot |${tx(b - a)}| + 0 = ${2 * Math.abs(a - b)}$\nMed tema točkama je graf daljica, zunaj njiju pa vrednost z oddaljenostjo narašča, zato je najmanjša vrednost $${Math.abs(a - b)}$.`,
          };
        }
        const v = r.shuffle([-8, -7, -6, -5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10]).slice(0, 3);
        const [a, b, c] = v.sort((p, q) => p - q);
        const f = (x) => Math.abs(x - a) + Math.abs(x - b) + Math.abs(x - c);
        const mean = (a + b + c) / 3;
        const askWhere = r.next() < 0.45;
        const road = r.next() < 0.5;
        const nm = name(r);
        const text = road
          ? `Ob ravni cesti so trije zaselki, pri kilometrih $${a + 10}$, $${b + 10}$ in $${c + 10}$. ${nm} načrtuje skupno zbirno mesto za mleko, tako da bo vsota razdalj do vseh treh zaselkov najmanjša. ${askWhere ? "Pri katerem kilometru naj bo?" : "Kolikšna je ta najmanjša vsota (v km)?"}`
          : askWhere
            ? `Pri katerem $x$ doseže funkcija $f(x) = ${absT(a)} + ${absT(b)} + ${absT(c)}$ najmanjšo vrednost?`
            : `Kolikšna je najmanjša vrednost funkcije $f(x) = ${absT(a)} + ${absT(b)} + ${absT(c)}$?`;
        const sh = road ? 10 : 0;
        return {
          text,
          answer: askWhere
            ? num(b + sh, null, [
                { value: mean + sh, why: "Vsota razdalj je najmanjša v srednji točki (mediani), ne v povprečju." },
                { value: (a + c) / 2 + sh, why: "Sredina med skrajnima točkama ni najboljša: tam je razdalja do srednje točke odveč." },
              ])
            : num(c - a, null, [
                { value: f(mean), why: "Vsota razdalj je najmanjša v srednji točki (mediani), ne v povprečju." },
                { value: f(a), why: "V skrajni točki vsota ni najmanjša: premik proti sredini skrajša dve razdalji in podaljša le eno." },
                { value: c - b + (b - a) / 2, why: "Izračunaj vse tri razdalje v srednji točki in jih seštej." },
              ], road ? "km" : null),
          hint: "Premisli, kako se vsota spremeni, ko se premakneš za malo v levo ali desno: koliko razdalj se skrajša in koliko podaljša?",
          data: { given: road ? [`x_1 = ${a + 10}`, `x_2 = ${b + 10}`, `x_3 = ${c + 10}`] : [`f(x) = ${absT(a)} + ${absT(b)} + ${absT(c)}`], find: [askWhere ? "x_{\\min}" : "f_{\\min}"] },
          formula: "f(x) = |x - x_1| + |x - x_2| + |x - x_3|",
          solution: `Levo od $${b + sh}$ se pri premiku v desno dve razdalji skrajšata in ena podaljša, zato vsota pada; desno od $${b + sh}$ narašča.\nNajmanjša vrednost je v srednji točki $x = ${b + sh}$.\n$f(${b + sh}) = ${b - a} + 0 + ${c - b} = ${c - a}${road ? "\\ \\mathrm{km}" : ""}$`,
        };
      }
      // ⌊ax + b⌋ = k
      const a = r.pick([2, 3, 4]);
      const b = r.int(-5, 5);
      const k = r.int(-6, 8);
      const right = r.next() < 0.5;
      const inner = poly([a, b]);
      const [nL, nR] = [k - b, k + 1 - b];
      return {
        text: `Množica rešitev enačbe $${fl(inner)} = ${k}$ je interval $[\\alpha, \\beta)$. Vpiši ${right ? "$\\beta$" : "$\\alpha$"} (ulomek ali celo število).`,
        answer: frA(right ? nR : nL, a, [
          { value: (right ? nL : nR) / a, why: `Celi del je enak $${k}$ za vrednosti od $${k}$ (vključno) do $${k + 1}$ (izključno). Preveri, katero krajišče iščeš.` },
          { value: (right ? k + 1 + b : k + b) / a, why: "Ko prenašaš prosti člen na drugo stran neenačbe, mu spremeni predznak." },
          { value: right ? nR : nL, why: `Na koncu deli s koeficientom $${a}$.` },
        ]),
        zeroOk: true,
        hint: `$${fl("u")} = ${k}$ pomeni $${k} \\le u < ${k + 1}$. Zapiši dvojno neenačbo in izrazi $x$.`,
        data: { given: [`${fl(inner)} = ${k}`], find: [right ? "\\beta" : "\\alpha"] },
        formula: "\\lfloor u \\rfloor = k \\Leftrightarrow k \\le u < k + 1",
        solution: `$${k} \\le ${inner} < ${k + 1}$\n$${k - b} \\le ${a}x < ${k + 1 - b}$\n$${ft(nL, a)} \\le x < ${ft(nR, a)}$\n${right ? "$\\beta" : "$\\alpha"} = ${ft(right ? nR : nL, a)}$`,
      };
    },
  },
  // ---------------- ekstremalni problemi s kvadratno funkcijo (višja raven) ----------------
  {
    id: P + "ekstremalni-problemi",
    topics: [T("ekstremalni-problemi-s-kvadratno-funkcijo"), "MAT-SS-2/mesane-naloge-1-in-2-letnika", "MAT-SS-4/vadbena-maturitetna-pola"],
    gen(level, r) {
      const nm = name(r);
      const U = (u) => `\\ \\mathrm{${u.replace("²", "^2")}}`;
      const q = (v, u) => `${tx(cl(v))}${U(u)}`;
      // Cele evre brez decimalk, sicer na cente (26,50 €).
      const E = (v) => (Number.isInteger(cl(v)) ? `${tx(cl(v))}\\ \\text{€}` : eT(cl(v)));
      const VERTEX = "p = -\\frac{b}{2a}";
      const SIGN = "Pri $p = -\\frac{b}{2a}$ pazi na predznak.";
      if (level === 1) {
        const t = r.int(0, 2);
        if (t === 0) {
          if (r.next() < 0.5) {
            // vsota s, največji zmnožek
            const h = r.int(3, 20);
            const s = 2 * h;
            return {
              text: `Vsota dveh realnih števil je $${s}$. Kolikšen je največji možni zmnožek teh dveh števil?`,
              answer: num(h * h, null, [
                { value: h, why: "To je število, pri katerem je zmnožek največji. Izračunaj še zmnožek obeh števil." },
                { value: s * s, why: `Drugo število ni enako vsoti: če je prvo $x$, je drugo $${s} - x$.` },
                { value: -3 * h * h, why: `${SIGN} Tu je $a = -1$.` },
              ]),
              hint: "Prvo število označi z $x$ in drugo izrazi z vsoto. Zmnožek zapiši kot kvadratno funkcijo in poišči njeno teme.",
              data: { given: [`x + y = ${s}`], find: ["P_{\\max}"] },
              formula: ["P(x) = x(s - x)", VERTEX],
              solution: `Števili sta $x$ in $${s} - x$.\n$P(x) = x(${s} - x) = -x^2 + ${s}x$\nTeme: $p = -\\frac{${s}}{2 \\cdot (-1)} = ${h}$; ker je $a = -1 < 0$, je tu maksimum.\nŠtevili sta $${h}$ in $${s} - ${h} = ${h}$.\n$P_{\\max} = ${h} \\cdot ${h} = ${h * h}$`,
            };
          }
          // razlika d, najmanjši zmnožek
          const h = r.int(2, 10);
          const d = 2 * h;
          const askNum = r.next() < 0.4;
          const zero = { value: 0, why: "Pri $x = 0$ je zmnožek $0$. Če je manjše število negativno, večje pa pozitivno, je zmnožek negativen, torej še manjši." };
          return {
            text: `Dve realni števili se razlikujeta za $${d}$. ${askNum ? "Koliko je manjše od obeh števil, ko je njun zmnožek najmanjši?" : "Kolikšen je najmanjši možni zmnožek teh dveh števil?"}`,
            answer: askNum
              ? num(-h, null, [
                  { value: h, why: "To je večje od obeh števil." },
                  zero,
                  { value: -d, why: `To je ničla funkcije $P(x) = x(x + ${d})$. Teme leži na sredini med ničlama.` },
                ])
              : num(-h * h, null, [
                  { value: h * h, why: "Števili imata različna predznaka, zato je njun zmnožek negativen." },
                  zero,
                  { value: -h, why: "To je manjše število. Izračunaj še zmnožek obeh števil." },
                ]),
            hint: `Manjše število označi z $x$; večje je potem $x + ${d}$. Zmnožek je kvadratna funkcija z $a > 0$: poišči njeno teme.`,
            data: { given: [`y - x = ${d}`], find: [askNum ? "x" : "P_{\\min}"] },
            formula: ["P(x) = x(x + d)", VERTEX],
            solution: `Manjše število je $x$, večje $x + ${d}$.\n$P(x) = x(x + ${d}) = x^2 + ${d}x$\nTeme: $p = -\\frac{${d}}{2 \\cdot 1} = ${-h}$; ker je $a = 1 > 0$, je tu minimum.\nŠtevili sta $${-h}$ in $${-h} + ${d} = ${h}$.\n$P_{\\min} = (${-h}) \\cdot ${h} = ${-h * h}$`,
          };
        }
        if (t === 1) {
          // pravokotnik z danim obsegom
          const k = r.int(3, 15);
          const o = 4 * k;
          const s = 2 * k;
          const cm = r.next() < 0.3;
          const u = cm ? "cm" : "m";
          const askSide = r.next() < 0.35;
          const ctx = cm
            ? `${nm} iz žice, dolge $${o}${U(u)}$, upogne pravokoten okvir.`
            : r.pick([
                `${nm} ima $${o}${U(u)}$ mrežne ograje, s katero želi ograditi pravokoten prostor za kokoši.`,
                `Taborniki bodo z vrvjo, dolgo $${o}${U(u)}$, označili pravokoten prostor za šotore.`,
                `Na travniku bodo s trakom, dolgim $${o}${U(u)}$, označili pravokoten prostor za piknik.`,
              ]);
          return {
            text: `${ctx} ${askSide ? "Koliko naj meri vsaka stranica pravokotnika, da bo njegova ploščina največja?" : "Kolikšna je največja možna ploščina tega pravokotnika?"}`,
            answer: askSide
              ? num(k, null, [
                  { value: s, why: `Obseg šteje vsako stranico dvakrat: dolžina in širina skupaj merita polovico obsega, ne $${o}$.` },
                  { value: k * k, why: "To je ploščina, vprašanje pa je dolžina stranice." },
                ], u)
              : num(k * k, null, [
                  { value: s * s, why: `Obseg šteje vsako stranico dvakrat: dolžina in širina skupaj merita polovico obsega, ne $${o}$.` },
                  { value: k, why: "To je dolžina stranice. Izračunaj še ploščino." },
                  { value: o, why: "To je obseg. Ploščino zapiši kot funkcijo ene stranice." },
                ], u + "²"),
            hint: "Dolžina in širina skupaj merita polovico obsega. Eno stranico označi z $x$, drugo izrazi z njo in zapiši ploščino.",
            data: { given: [`o = ${o}${U(u)}`], find: [askSide ? "x" : "P_{\\max}"] },
            formula: ["P(x) = x\\left(\\frac{o}{2} - x\\right)", VERTEX],
            solution: `Dolžina in širina skupaj merita $${o} : 2 = ${s}$. Če je ena stranica $x$, je druga $${s} - x$.\n$P(x) = x(${s} - x) = -x^2 + ${s}x$, območje $0 < x < ${s}$\nTeme: $p = -\\frac{${s}}{2 \\cdot (-1)} = ${k}$; ker je $a = -1 < 0$, je tu maksimum.\nDruga stranica: $${s} - ${k} = ${k}$, pravokotnik je kvadrat s stranico $${q(k, u)}$.\n$P_{\\max} = ${k} \\cdot ${k} = ${q(k * k, u + "²")}$`,
          };
        }
        // navpični met: h(t) = -5t^2 + vt + h0
        // Z roko vržemo navzgor največ s približno 20 m/s; hitrejši začetek le pri raketi.
        const [subj, gen, vs] = r.pick([
          [`${nm} vrže žogo navpično navzgor.`, "žoge", [10, 15]],
          [`${nm} vrže kamen navpično navzgor.`, "kamna", [10, 15, 20]],
          [`${nm} odbije teniško žogico navpično navzgor.`, "žogice", [10, 15, 20]],
          ["Majhna raketa šolskega krožka poleti navpično navzgor.", "rakete", [20, 25, 30]],
        ]);
        const v = r.pick(vs);
        const h0 = r.pick([0, 1, 1.5, 2]);
        const tt = v / 10;
        const hm = cl(h0 + (v * v) / 20);
        const H = poly([-5, v, h0], "t");
        const askT = r.next() < 0.4;
        return {
          text: `${subj} Višino ${gen} v metrih po $t$ sekundah opisuje funkcija $h(t) = ${H}$. ${askT ? "Po koliko sekundah doseže najvišjo točko?" : "Kolikšna je največja višina, ki jo doseže?"}`,
          answer: askT
            ? num(tt, null, [
                { value: 2 * tt, why: "Takrat je spet na začetni višini. Najvišja točka je na sredini, v temenu parabole." },
                { value: -tt, why: `${SIGN} Tu je $a = -5$.` },
                { value: v / 20, why: "V imenovalcu je $2a = 2 \\cdot (-5)$." },
              ], "s")
            : num(hm, null, [
                { value: tt, why: "To je čas, ko je najvišje. Vstavi ga v $h(t)$." },
                { value: (v * v) / 20, why: "Ne pozabi začetne višine (prostega člena)." },
                { value: cl(h0 - (v * v) / 20), why: "Pazi na predznake, ko vstaviš čas v predpis: $-5t^2$ je negativen, $" + v + "t$ pozitiven." },
              ], "m"),
          hint: "Parabola je odprta navzdol, zato je največja vrednost v temenu. Najprej izračunaj prvo koordinato temena.",
          data: { given: [`h(t) = ${H}`], find: [askT ? "t" : "h_{\\max}"] },
          formula: [VERTEX, "h_{\\max} = h(p)"],
          solution: `Vodilni koeficient je $-5 < 0$, zato je v temenu maksimum.\nTeme: $p = -\\frac{${v}}{2 \\cdot (-5)} = ${tx(tt)}$, torej po $${q(tt, "s")}$ (leži v območju $t \\ge 0$).\n$h(${tx(tt)}) = -5 \\cdot ${tx(tt)}^2 + ${v} \\cdot ${tx(tt)}${h0 ? ` + ${tx(h0)}` : ""} = ${q(hm, "m")}$`,
        };
      }
      if (level === 2) {
        const t = r.int(0, 3);
        if (t === 0) {
          // ograda ob zidu, po želji s pregrado
          const n = r.next() < 0.6 ? 2 : 3;
          const k = r.int(3, 12);
          const L = 2 * n * k;
          const y = n * k;
          const A = n * k * k;
          const ask = r.int(0, 2);
          const eq = { value: L / (n + 1), why: "Stranice niso nujno enako dolge. Ploščino zapiši kot funkcijo ene stranice in poišči teme." };
          // Pregrado upošteva pri x, pri stranici ob zidu pa odšteje le dve stranici.
          const part = { why: "Pri stranici ob zidu odštej vse tri stranice, pravokotne na zid (tudi pregrado)." };
          const answers = [
            num(A, null, [
              { value: (L / 4) ** 2, why: "Ob zidu ograje ne potrebuješ: ograja pokrije le stranice, ki niso ob zidu." },
              n === 3
                ? { value: (L * L) / 8, why: "Ne pozabi pregrade: ograja pokrije tri stranice, pravokotne na zid." }
                : { value: (L * L) / 4, why: "Stranici, pravokotni na zid, sta dve: za stranico ob zidu ostane $l - 2x$, ne $l - x$." },
              n === 3 ? { value: k * (L - 2 * k), why: part.why } : { value: (L / (n + 1)) ** 2, why: eq.why },
            ], "m²"),
            num(y, null, [{ value: k, why: "To je stranica, pravokotna na zid." }, eq, ...(n === 3 ? [{ value: L - 2 * k, why: part.why }] : [])], "m"),
            num(k, null, [
              { value: y, why: "To je stranica ob zidu." },
              eq,
              { value: L / n, why: "Pri tej dolžini ostane za stranico ob zidu $0$: to je ničla funkcije ploščine. Teme leži na sredini med ničlama." },
            ], "m"),
          ];
          return {
            text: `${nm} ima $${L}${U("m")}$ ograje. Ob ravnem zidu skednja želi ograditi pravokoten pašnik za koze${n === 3 ? " in ga s pregrado, pravokotno na zid, razdeliti na dva dela" : ""}; ob zidu ograje ne potrebuje. ${["Kolikšna je največja možna ploščina pašnika?", "Koliko naj meri stranica ob zidu, da bo ploščina največja?", "Koliko naj meri stranica, pravokotna na zid, da bo ploščina največja?"][ask]}`,
            answer: answers[ask],
            hint: `Nariši skico. Stranice, pravokotne na zid, označi z $x$ (${n === 3 ? "s pregrado so tri" : "dve sta"}) in z dolžino ograje izrazi stranico ob zidu.`,
            data: { given: [`l = ${L}${U("m")}`], find: [["P_{\\max}", "y", "x"][ask]] },
            formula: [`P(x) = x(l - ${n}x)`, VERTEX],
            solution: `Stranice, pravokotne na zid, merijo $x$; ${n === 3 ? "s pregrado so tri" : "dve sta"}. Za stranico ob zidu ostane $${L} - ${n}x$.\n$P(x) = x(${L} - ${n}x) = ${poly([-n, L, 0])}$, območje $0 < x < ${ft(L, n)}$\nTeme: $p = -\\frac{${L}}{2 \\cdot (-${n})} = ${k}$; ker je $a = -${n} < 0$, je tu maksimum.\nStranica ob zidu: $${L} - ${n} \\cdot ${k} = ${q(y, "m")}$\n$P_{\\max} = ${k} \\cdot ${y} = ${q(A, "m²")}$\nPašnik sega $${q(k, "m")}$ od zidu in $${q(y, "m")}$ vzdolž zidu.`,
          };
        }
        if (t === 1) {
          // najmanjša vsota kvadratov
          const sub = r.int(0, 2);
          if (sub === 0) {
            const h = r.int(2, 15);
            const s = 2 * h;
            return {
              text: `Vsota dveh realnih števil je $${s}$. Kolikšna je najmanjša možna vsota kvadratov teh dveh števil?`,
              answer: num(2 * h * h, null, [
                { value: h * h, why: "Kvadrirati in sešteti moraš obe števili." },
                { value: s * s, why: "Pri $x = 0$ vsota kvadratov ni najmanjša: teme leži vmes." },
                { value: h, why: "To je število, pri katerem je vsota najmanjša. Izračunaj še vsoto kvadratov." },
              ]),
              hint: "Prvo število označi z $x$, drugo izrazi z vsoto. Vsoto kvadratov razvij v kvadratno funkcijo in poišči teme.",
              data: { given: [`x + y = ${s}`], find: ["S_{\\min}"] },
              formula: ["S(x) = x^2 + (s - x)^2", VERTEX],
              solution: `Števili sta $x$ in $${s} - x$.\n$S(x) = x^2 + (${s} - x)^2 = ${poly([2, -2 * s, s * s])}$\nTeme: $p = \\frac{${2 * s}}{2 \\cdot 2} = ${h}$; ker je $a = 2 > 0$, je tu minimum.\nŠtevili sta $${h}$ in $${h}$.\n$S_{\\min} = ${h}^2 + ${h}^2 = ${2 * h * h}$`,
            };
          }
          if (sub === 1) {
            const h = r.int(2, 12);
            const d = 2 * h;
            return {
              text: `Dve realni števili se razlikujeta za $${d}$. Kolikšna je najmanjša možna vsota kvadratov teh dveh števil?`,
              answer: num(2 * h * h, null, [
                { value: d * d, why: "Pri $x = 0$ vsota kvadratov ni najmanjša: teme leži pri negativnem $x$." },
                { value: h * h, why: "Kvadrirati in sešteti moraš obe števili." },
                { value: 5 * h * h * 2, why: `${SIGN} Teme leži pri negativnem $x$.` },
              ]),
              hint: "Manjše število označi z $x$, večje je $x + d$. Vsoto kvadratov razvij v kvadratno funkcijo in poišči teme.",
              data: { given: [`y - x = ${d}`], find: ["S_{\\min}"] },
              formula: ["S(x) = x^2 + (x + d)^2", VERTEX],
              solution: `Števili sta $x$ in $x + ${d}$.\n$S(x) = x^2 + (x + ${d})^2 = ${poly([2, 2 * d, d * d])}$\nTeme: $p = -\\frac{${2 * d}}{2 \\cdot 2} = ${-h}$; ker je $a = 2 > 0$, je tu minimum.\nŠtevili sta $${-h}$ in $${h}$.\n$S_{\\min} = (${-h})^2 + ${h}^2 = ${2 * h * h}$`,
            };
          }
          const m = r.int(1, 6);
          const s = 5 * m;
          return {
            text: `Za realni števili $x$ in $y$ velja $x + 2y = ${s}$. Kolikšna je najmanjša možna vrednost izraza $x^2 + y^2$?`,
            answer: num(5 * m * m, null, [
              { value: (s * s) / 4, why: "Pri $x = 0$ izraz ni najmanjši. Zapiši ga kot funkcijo ene spremenljivke in poišči teme." },
              { value: (2 * s * s) / 9, why: "Števili nista nujno enaki. Iz zveze izrazi $x$ z $y$." },
              { value: m, why: "To je vrednost $x$, pri kateri je izraz najmanjši. Izračunaj še $x^2 + y^2$." },
            ]),
            hint: "Iz zveze izrazi $x$ z $y$ in vstavi v $x^2 + y^2$. Dobiš kvadratno funkcijo spremenljivke $y$.",
            data: { given: [`x + 2y = ${s}`], find: ["(x^2 + y^2)_{\\min}"] },
            formula: ["x = s - 2y", VERTEX],
            solution: `Iz zveze: $x = ${s} - 2y$.\n$S(y) = (${s} - 2y)^2 + y^2 = ${poly([5, -4 * s, s * s], "y")}$\nTeme: $p = \\frac{${4 * s}}{2 \\cdot 5} = ${2 * m}$; ker je $a = 5 > 0$, je tu minimum.\n$y = ${2 * m}$, $x = ${s} - 2 \\cdot ${2 * m} = ${m}$\n$S_{\\min} = ${m}^2 + ${2 * m}^2 = ${5 * m * m}$`,
          };
        }
        if (t === 2) {
          // pravokotnik v pravokotnem trikotniku
          const a = 2 * r.int(3, 12);
          const b = 2 * r.int(2, 9);
          if (a === b) return null;
          const u = r.pick(["cm", "dm"]);
          const A = (a * b) / 4;
          const askSide = r.next() < 0.35;
          const tri = `pravokotnega trikotnika s katetama $${a}${U(u)}$ in $${b}${U(u)}$`;
          const ctx = r.pick([
            `${nm} ima leseno ploščo v obliki ${tri}. Iz nje želi izrezati pravokotno polico, ki ima dve stranici na katetah, nasprotno oglišče pa na hipotenuzi.`,
            `Na steklo v obliki ${tri} nalepijo pravokotno nalepko tako, da dve njeni stranici ležita na katetah, nasprotno oglišče pa na hipotenuzi.`,
          ]);
          const kb = ft(b, a);
          return {
            text: `${ctx} ${askSide ? `Koliko meri stranica pravokotnika na kateti z dolžino $${a}${U(u)}$, ko je njegova ploščina največja?` : "Kolikšna je največja možna ploščina pravokotnika?"}`,
            answer: askSide
              ? num(a / 2, null, [
                  { value: b / 2, why: "To je stranica na drugi kateti." },
                  { value: a, why: "Stranica pravokotnika ne more biti cela kateta: takrat bi bila druga stranica $0$." },
                  { value: A, why: "To je ploščina pravokotnika, vprašanje pa je dolžina stranice." },
                ], u)
              : num(A, null, [
                  { value: (a * b) / 2, why: "To je ploščina celega trikotnika. Pravokotnik pokrije le del." },
                  { value: a * b, why: "To je zmnožek katet. Stranici pravokotnika poveži s podobnostjo trikotnikov." },
                  { value: (a * b) / 8, why: "Pri ploščini zmnoži obe stranici pravokotnika." },
                ], u + "²"),
            hint: `Stranico na kateti $${a}${U(u)}$ označi z $x$. Trikotnik, ki ostane ob pravokotniku, je podoben celemu: tako izraziš drugo stranico z $x$.`,
            data: { given: [`a = ${a}${U(u)}`, `b = ${b}${U(u)}`], find: [askSide ? "x" : "P_{\\max}"] },
            formula: ["\\frac{y}{a - x} = \\frac{b}{a}", "P = x \\cdot y"],
            solution: `Stranica na kateti $${a}$ naj meri $x$, druga $y$. Ob pravokotniku ostane trikotnik s katetama $${a} - x$ in $y$, podoben celemu: $\\frac{y}{${a} - x} = \\frac{${b}}{${a}}$.\n$y = ${b} - ${kb}x$\n$P(x) = x\\left(${b} - ${kb}x\\right) = -${kb}x^2 + ${b}x$, območje $0 < x < ${a}$\nNičli sta $0$ in $${a}$, teme je na sredini: $p = ${a / 2}$; vodilni koeficient je negativen, zato je tu maksimum.\n$y = ${b} - ${kb} \\cdot ${a / 2} = ${b / 2}$\n$P_{\\max} = ${a / 2} \\cdot ${b / 2} = ${q(A, u + "²")}$\nStranici pravokotnika merita $${q(a / 2, u)}$ in $${q(b / 2, u)}$, polovici katet.`,
          };
        }
        // največja ali najmanjša vrednost na zaprtem intervalu
        const a = r.pick([1, -1, 2, -2]);
        const p = r.int(-4, 5);
        const qv = r.int(-8, 8);
        const inside = r.next() < 0.5;
        const len = r.int(2, 5);
        const m = inside ? r.int(p - len + 1, p - 1) : r.next() < 0.5 ? r.int(p + 1, p + 3) : r.int(p - len - 3, p - len - 1);
        const n = m + len;
        const F = [a, -2 * a * p, a * p * p + qv];
        const f = (x) => ev(F, x);
        const askMax = r.next() < 0.5;
        const cands = [[m, f(m)], [n, f(n)], ...(inside ? [[p, qv]] : [])];
        const best = cands.reduce((bb, c) => ((askMax ? c[1] > bb[1] : c[1] < bb[1]) ? c : bb));
        const ms = [];
        if (qv !== best[1]) {
          ms.push({
            value: qv,
            why: inside
              ? `Pri $a ${a < 0 ? "< 0" : "> 0"}$ je v temenu ${a < 0 ? "največja" : "najmanjša"} vrednost, ne ${a < 0 ? "najmanjša" : "največja"}.`
              : `Teme ($x = ${p}$) ne leži v intervalu, zato vrednosti v temenu funkcija tu ne doseže.`,
          });
        }
        for (const [x, y] of cands) if (x !== best[0] && x !== p) ms.push({ value: y, why: "Izračunaj vrednosti v obeh krajiščih (in v temenu, če leži v intervalu) ter jih primerjaj." });
        if (inside && p !== 0) ms.push({ value: f(-p), why: SIGN });
        const fT = poly(F);
        const word = askMax ? "največja" : "najmanjša";
        return {
          text: `Kolikšna je ${word} vrednost funkcije $f(x) = ${fT}$ na intervalu $[${m}, ${n}]$?`,
          answer: num(best[1], null, ms),
          zeroOk: true,
          hint: "Najprej poišči teme in preveri, ali leži v intervalu. Nato izračunaj vrednosti v krajiščih.",
          data: { given: [`f(x) = ${fT}`, `D = [${m}, ${n}]`], find: [askMax ? "f_{\\max}" : "f_{\\min}"] },
          formula: [VERTEX, "\\text{ekstrem na } [m, n]\\text{: v temenu ali v krajišču}"],
          solution: `Teme: $p = -\\frac{${pt(F[1])}}{2 \\cdot ${pt(a)}} = ${p}$, $f(${p}) = ${qv}$.\n${inside ? `Teme leži v intervalu $[${m}, ${n}]$.` : `Teme ne leži v intervalu $[${m}, ${n}]$, zato je funkcija na njem monotona in je ekstrem v krajišču.`}\n$f(${m}) = ${evT(F, m)} = ${f(m)}$\n$f(${n}) = ${evT(F, n)} = ${f(n)}$\n${askMax ? "Največja" : "Najmanjša"} izmed ${inside ? "teh treh vrednosti" : "vrednosti v krajiščih"} je $${best[1]}$ (pri $x = ${cands.filter((c) => c[1] === best[1]).map((c) => c[0]).join("$ in $x = ")}$).`,
        };
      }
      // ---------- raven 3 ----------
      const t = r.int(0, 3);
      if (t === 0) {
        // prihodek: R(x) = (c0 + x)(N0 - kx), po želji z zgornjo mejo cene
        const k = r.pick([5, 10, 10, 20, 20, 25, 30, 40]);
        const p = r.int(5, 15);
        const xs = r.pick([-3, -2, -1, 1, 2, 3, 4, 5, 6]);
        if (p + xs < 3) return null;
        const n = k * p + 2 * k * xs;
        if (n < 60 || n > 1200) return null;
        const cap = xs >= 2 && r.next() < 0.45;
        const C = cap ? p + r.int(1, xs - 1) : null;
        const xb = cap ? C - p : xs;
        const price = p + xb;
        const N = n - k * xb;
        const R = price * N;
        const askPrice = r.next() < 0.45;
        const [ctx, who] = r.pick([
          [`Vstopnica za poletno gledališko predstavo na prostem stane $${p}\\ \\text{€}$, pri tej ceni ${verbOf(n, "pride", "prideta", "pridejo")} $${n}$ ${verbOf(n, "gledalec", "gledalca", "gledalci", "gledalcev")}. Vsak evro podražitve odvrne $${k}$ ${verbOf(k, "gledalca", "gledalca", "gledalce", "gledalcev")}, vsak evro pocenitve pa privabi $${k}$ ${verbOf(k, "novega", "nova", "nove", "novih")}.`, "gledalcev"],
          [`Dnevna izposoja kajaka stane $${p}\\ \\text{€}$, pri tej ceni ${verbOf(n, "je", "sta", "so")} v poletnem mesecu $${n}$ ${verbOf(n, "izposoja", "izposoji", "izposoje", "izposoj")}. Vsak evro podražitve zmanjša število izposoj za $${k}$, vsak evro pocenitve pa ga poveča za $${k}$.`, "izposoj"],
          [`Vstopnica za koncert v mladinskem centru stane $${p}\\ \\text{€}$, pri tej ceni jih prodajo $${n}$. Anketa pokaže, da vsak evro podražitve pomeni $${k}$ ${verbOf(k, "prodano vstopnico", "prodani vstopnici", "prodane vstopnice", "prodanih vstopnic")} manj, vsak evro pocenitve pa $${k}$ več.`, "vstopnic"],
        ]);
        const capT = cap ? ` Cena je lahko največ $${C}\\ \\text{€}$.` : "";
        const vb = k * (p + xs) ** 2;
        return {
          text: `${ctx}${capT} ${askPrice ? "Pri kateri ceni je prihodek največji?" : "Kolikšen je največji možni prihodek?"}`,
          answer: askPrice
            ? eur(price, [
                cap ? { value: p + xs, why: "To je cena v temenu, ki pa ni dovoljena. Na dovoljenem delu prihodek narašča." } : { value: p - xs, why: SIGN },
                { value: p, why: "Pri sedanji ceni prihodek ni največji. Zapiši prihodek kot funkcijo spremembe cene in poišči teme." },
                { value: xb, why: "To je sprememba cene, vprašanje pa je nova cena." },
              ])
            : eur(R, [
                cap ? { value: vb, why: "To je prihodek v temenu, ki pa leži zunaj dovoljenih cen." } : { value: (p - xs) * (n + k * xs), why: SIGN },
                { value: p * n, why: "To je prihodek pri sedanji ceni." },
                { value: price * n, why: `Pri novi ceni se spremeni tudi število ${who}.` },
              ]),
          hint: "Spremembo cene označi z $x$ (pocenitev je negativen $x$). Ceno in število zapiši z $x$; prihodek je njun zmnožek.",
          data: { given: [`c_0 = ${p}\\ \\text{€}`, `N_0 = ${n}`, `k = ${k}`, ...(cap ? [`c_{\\max} = ${C}\\ \\text{€}`] : [])], find: [askPrice ? "c" : "R_{\\max}"] },
          formula: ["R(x) = (c_0 + x)(N_0 - kx)", VERTEX],
          solution: `Cena se spremeni za $x$ evrov ($x < 0$ je pocenitev): cena je $${p} + x$, ${who} je $${n} - ${k}x$.\n$R(x) = (${p} + x)(${n} - ${k}x) = ${poly([-k, n - k * p, p * n])}$\nTeme: $p = -\\frac{b}{2a} = \\frac{${n - k * p}}{${2 * k}} = ${xs}$; ker je $a = -${k} < 0$, je tu maksimum.\n${cap ? `Cena je največ $${C}\\ \\text{€}$, torej $x \\le ${C - p}$. Teme $x = ${xs}$ leži zunaj; levo od temena $R$ narašča, zato je največji prihodek v krajišču $x = ${C - p}$.\n` : ""}Cena: $${p} ${sg(xb)} = ${E(price)}$; ${who}: $${n} - ${k} \\cdot ${pt(xb)} = ${N}$\n$R = ${price} \\cdot ${N} = ${E(R)}$`,
        };
      }
      if (t === 1) {
        const trip = r.next() < 0.5;
        if (!trip) {
          // sadovnjak: (N0 + x)(y0 - kx), prostor za največ m dodatnih dreves
          const c = r.pick([2, 4, 5, 10]);
          const n0 = r.int(12, 30);
          const xs = r.int(3, 10);
          const y = c * (n0 + 2 * xs);
          const cap = r.next() < 0.5;
          const mm = cap ? r.int(1, xs - 1) : xs + r.int(2, 8);
          const xb = Math.min(mm, xs);
          const T = n0 + xb;
          const Y = y - c * xb;
          const tot = T * Y;
          const askT = r.next() < 0.45;
          const jw = (v) => { const h = v % 100; return h === 1 ? "jabolko" : h === 2 ? "jabolki" : h === 3 || h === 4 ? "jabolka" : "jabolk"; };
          return {
            text: `V sadovnjaku raste ${sk(n0, "jablana", "jablani", "jablane", "jablan")}, vsaka da povprečno ${sk(y, "jabolko", "jabolki", "jabolka", "jabolk")}. Za vsako dodatno jablano se pridelek vsake jablane zmanjša za ${sk(c, "jabolko", "jabolki", "jabolka", "jabolk")}, ker si drevesa delajo senco. Prostora je še za ${sk(mm, "drevo", "drevesi", "drevesa", "dreves")}. ${askT ? "Koliko jablan naj bo skupaj v sadovnjaku, da bo pridelek največji?" : "Kolikšen je največji možni skupni pridelek jabolk?"}`,
            answer: askT
              ? num(T, null, [
                  cap ? { value: n0 + xs, why: "Toliko jablan bi bilo v temenu, vendar za toliko dreves ni prostora." } : { value: n0 + mm, why: "Več dreves ne pomeni vedno več jabolk: poišči teme." },
                  { value: xb, why: "To je število dodatnih jablan, vprašanje pa je, koliko jih je skupaj." },
                  { value: n0, why: "Brez novih dreves pridelek ni največji. Zapiši pridelek kot funkcijo števila dodatnih dreves." },
                ])
              : num(tot, null, [
                  cap ? { value: c * (n0 + xs) ** 2, why: "To je pridelek v temenu, vendar za toliko dreves ni prostora." } : { value: (n0 + mm) * (y - c * mm), why: "Več dreves ne pomeni vedno več jabolk: poišči teme." },
                  { value: n0 * y, why: "To je sedanji pridelek." },
                  { value: T * y, why: "Pridelek vsake jablane se z dodatnimi drevesi zmanjša." },
                ]),
            hint: "Število dodatnih jablan označi z $x$. Zapiši število jablan in pridelek ene jablane z $x$, zmnoži in upoštevaj, za koliko dreves je prostora.",
            data: { given: [`N_0 = ${n0}`, `y_0 = ${y}`, `k = ${c}`, `x_{\\max} = ${mm}`], find: [askT ? "N" : "Q_{\\max}"] },
            formula: ["Q(x) = (N_0 + x)(y_0 - kx)", VERTEX],
            solution: `Z $x$ dodatnimi jablanami je jablan $${n0} + x$, vsaka da $${y} - ${c}x$ jabolk; $0 \\le x \\le ${mm}$.\n$Q(x) = (${n0} + x)(${y} - ${c}x) = ${poly([-c, y - c * n0, n0 * y])}$\nTeme: $p = -\\frac{b}{2a} = \\frac{${y - c * n0}}{${2 * c}} = ${xs}$; ker je $a = -${c} < 0$, je tu maksimum.\n${cap ? `Teme $${xs}$ leži zunaj intervala $[0, ${mm}]$. Levo od temena $Q$ narašča, zato je največ v krajišču $x = ${mm}$.` : `Teme $${xs}$ leži v intervalu $[0, ${mm}]$.`}\nJablan: $${n0} + ${xb} = ${T}$, vsaka da $${y} - ${c} \\cdot ${xb} = ${Y}$ ${jw(Y)}.\n$Q = ${T} \\cdot ${Y} = ${tot}$ ${jw(tot)}`,
          };
        }
        // izlet z avtobusom: (N0 + x)(c0 - kx), avtobus ima S sedežev
        const c = r.pick([0.5, 1, 1, 2]);
        const n0 = r.pick([10, 15, 20, 25, 30]);
        const xs = r.int(4, 14);
        const P0 = cl(c * (n0 + 2 * xs));
        const cap = r.next() < 0.5;
        // Pri polnem avtobusu mora biti cena še pozitivna: S - n0 < n0 + 2xs.
        const S = cap ? n0 + r.int(2, xs - 1) : n0 + xs + r.int(0, Math.min(15, n0 + xs - 1));
        const xb = Math.min(S - n0, xs);
        const T = n0 + xb;
        const pr = cl(P0 - c * xb);
        const R = cl(T * pr);
        const askT = r.next() < 0.45;
        return {
          text: `Agencija pripravlja enodnevni izlet. Pri $${n0}$ udeležencih stane izlet $${E(P0)}$ na osebo; za vsakega dodatnega udeleženca se cena za vse zniža za $${E(c)}$. Avtobus ima $${S}$ sedežev. ${askT ? "Pri koliko udeležencih bo prihodek agencije največji?" : "Kolikšen je največji možni prihodek agencije?"}`,
          answer: askT
            ? num(T, null, [
                cap ? { value: n0 + xs, why: "Toliko udeležencev bi bilo v temenu, vendar toliko ljudi ne gre na avtobus." } : { value: S, why: "Poln avtobus ne prinese največ: z vsakim dodatnim udeležencem se cena zniža za vse." },
                { value: xb, why: "To je število dodatnih udeležencev, vprašanje pa je skupno število." },
                { value: n0, why: "Pri najmanjšem številu udeležencev prihodek ni največji. Zapiši prihodek kot funkcijo števila dodatnih udeležencev." },
              ])
            : eur(R, [
                cap ? { value: c * (n0 + xs) ** 2, why: "To je prihodek v temenu, vendar toliko ljudi ne gre na avtobus." } : { value: S * (P0 - c * (S - n0)), why: "Poln avtobus ne prinese največ: z vsakim dodatnim udeležencem se cena zniža za vse." },
                { value: n0 * P0, why: `To je prihodek pri $${n0}$ udeležencih.` },
                { value: T * P0, why: "Cena se zniža za vse udeležence, ne le za nove." },
              ]),
          hint: "Število dodatnih udeležencev označi z $x$. Zapiši število udeležencev in ceno na osebo z $x$, zmnoži in upoštevaj število sedežev.",
          data: { given: [`N_0 = ${n0}`, `c_0 = ${E(P0)}`, `k = ${E(c)}`, `S = ${S}`], find: [askT ? "N" : "R_{\\max}"] },
          formula: ["R(x) = (N_0 + x)(c_0 - kx)", VERTEX],
          solution: `Z $x$ dodatnimi udeleženci jih je $${n0} + x$, vsak plača $${tx(P0)} - ${poly([c, 0])}$ evrov; sedežev je dovolj za $0 \\le x \\le ${S - n0}$.\n$R(x) = (${n0} + x)(${tx(P0)} - ${poly([c, 0])}) = ${poly([-c, cl(P0 - c * n0), n0 * P0])}$\nTeme: $p = -\\frac{b}{2a} = \\frac{${tx(cl(P0 - c * n0))}}{2 \\cdot ${tx(c)}} = ${xs}$; vodilni koeficient je negativen, zato je tu maksimum.\n${cap ? `Teme $${xs}$ leži zunaj intervala $[0, ${S - n0}]$. Levo od temena $R$ narašča, zato je največ v krajišču $x = ${S - n0}$ (poln avtobus).` : `Teme $${xs}$ leži v intervalu $[0, ${S - n0}]$.`}\nUdeležencev: $${n0} + ${xb} = ${T}$, cena: $${tx(P0)} - ${tx(c)} \\cdot ${xb} = ${E(pr)}$\n$R = ${T} \\cdot ${tx(pr)} = ${E(R)}$`,
        };
      }
      if (t === 2) {
        // dva kolesarja na pravokotnih cestah: najmanjša razdalja
        let nm2 = name(r);
        while (nm2 === nm) nm2 = name(r);
        // Dvojina: kolesarja/kolesarki, bila/bili.
        const fem2 = g(nm, false, true) && g(nm2, false, true);
        const kol = fem2 ? "kolesarki" : "kolesarja";
        // Hitrosti kolesarjev 9–20 km/h; pri kk = 5 je čas do temena cel le pri a = 25 km.
        const kk = r.pick([3, 4, 5]);
        const sw = r.next() < 0.5;
        const v1 = (sw ? 4 : 3) * kk;
        const v2 = (sw ? 3 : 4) * kk;
        const c = 5 * kk;
        const a = kk === 5 ? 25 : r.pick([5, 10, 15, 20, 25]);
        const D2 = [c * c, -2 * a * v1, a * a];
        const tmin = (60 * a * v1) / (c * c);
        if (!Number.isInteger(tmin)) return null;
        const dmin = (a * v2) / c;
        const Ts = [];
        // Zaokrožena razdalja v krajišču se mora razlikovati od d_min in od same oddaljenosti prvega kolesarja,
        // sicer bi bil prav tudi odgovor brez krajišča ali brez drugega kolesarja.
        for (let T = 3; T <= tmin - 2; T++) {
          if ((v1 * T) % 3 !== 0 || (v2 * T) % 3 !== 0) continue;
          const d = Math.hypot(a - (v1 * T) / 60, (v2 * T) / 60);
          if (d - dmin >= 0.15 && Math.abs(d - (a - (v1 * T) / 60)) >= 0.15) Ts.push(T);
        }
        const turn = Ts.length > 0 && r.next() < 0.35;
        const askT = !turn && r.next() < 0.4;
        const T = turn ? r.pick(Ts) : null;
        const dA = turn ? cl(a - (v1 * T) / 60) : 0;
        const dB = turn ? cl((v2 * T) / 60) : 0;
        const dT = turn ? Math.sqrt(dA * dA + dB * dB) : 0;
        const intro = `Cesti se pravokotno sekata v križišču $K$. Na začetku je ${nm} $${a}${U("km")}$ pred $K$ in kolesari proti njemu s hitrostjo $${v1}${U("km/h")}$, ${nm2} pa je v $K$ in kolesari po drugi cesti stran od križišča s hitrostjo $${v2}${U("km/h")}$.`;
        const ask = turn
          ? `${nm} po $${T}$ minutah zavije s ceste. Kolikšna je najmanjša razdalja med njima do tega trenutka? Zaokroži na desetinko kilometra.`
          : askT
            ? "Po koliko minutah sta si najbližje?"
            : "Kolikšna je najmanjša razdalja med njima?";
        const ts = ft(a * v1, c * c);
        const base = `Po $t$ urah je ${nm} od $K$ oddaljen${g(nm, "", "a")} $${a} - ${v1}t$, ${nm2} pa $${v2}t$ kilometrov; cesti sta pravokotni (Pitagorov izrek).\n$d^2 = (${a} - ${v1}t)^2 + (${v2}t)^2 = ${poly(D2, "t")}$\nRazdalja je najmanjša, ko je najmanjši $d^2$ (koren je naraščajoča funkcija).\nTeme: $p = \\frac{${2 * a * v1}}{2 \\cdot ${c * c}} = ${ts}\\ \\mathrm{h} = ${tmin}\\ \\mathrm{min}$; ker je $a = ${c * c} > 0$, je tu minimum.`;
        const tail = turn
          ? `${nm} zavije po $${T}$ min $= ${ft(T, 60)}\\ \\mathrm{h}$, še pred temenom. Na tem intervalu $d^2$ pada, zato je najmanjša razdalja v krajišču.\nTakrat: $${a} - ${v1} \\cdot ${ft(T, 60)} = ${tx(dA)}$ km in $${v2} \\cdot ${ft(T, 60)} = ${tx(dB)}$ km.\n$d = \\sqrt{${tx(dA)}^2 + ${tx(dB)}^2} ${ap(dT, 1)} ${tx(dT, 1)}\\ \\mathrm{km}$`
          : `Najmanjša vrednost: $q = c - \\frac{b^2}{4a} = ${a * a} - \\frac{${2 * a * v1}^2}{4 \\cdot ${c * c}} = ${tx(cl(dmin * dmin))}$, zato $d_{\\min} = \\sqrt{${tx(cl(dmin * dmin))}} = ${q(dmin, "km")}$`;
        return {
          text: `${intro} ${ask}`,
          answer: turn
            ? num(dT, 1, [
                { value: dmin, why: `Najbližje bi si bil${fem2 ? "i" : "a"} šele po tem, ko ${nm} zavije: teme leži zunaj intervala.` },
                { value: dA, why: `To je le, koliko je ${nm} oddaljen${g(nm, "", "a")} od križišča. Upoštevaj še, kje je ${nm2}, in uporabi Pitagorov izrek.` },
                { value: dA * dA + dB * dB, why: "To je $d^2$. Razdaljo dobiš s korenjenjem." },
              ], "km")
            : askT
              ? { ...num(tmin, null, [
                  { value: (a * v1) / (c * c), why: "To je čas v urah. Pretvori ga v minute." },
                  { value: (60 * a) / v1, why: `Takrat ${nm} pride do križišča, najbližje pa sta si prej.` },
                  { value: (60 * a * v1) / (2 * c * c), why: "Teme je pri $p = -\\frac{b}{2a}$: v imenovalcu je $2a$, ne $4a$." },
                ], "min"), unitAlternatives: ["minut", "minute", "minuti", "minuto"] }
              : num(dmin, null, [
                  { value: a, why: `Razdalja na začetku ni najmanjša: sprva se ${kol} približujeta.` },
                  { value: dmin * dmin, why: "To je $d^2$. Razdaljo dobiš s korenjenjem." },
                  { value: (a * v2) / v1, why: `To je razdalja, ko ${nm} pride do križišča; najbližje pa sta si prej.` },
                ], "km"),
          hint: `Zapiši oddaljenosti obeh od križišča kot funkciji časa $t$ in s Pitagorovim izrekom zapiši $d^2$. Poišči teme te kvadratne funkcije${turn ? ` in preveri, ali je takrat ${nm} še na cesti` : ""}.`,
          data: { given: [`d_0 = ${a}${U("km")}`, `v_1 = ${v1}${U("km/h")}`, `v_2 = ${v2}${U("km/h")}`, ...(turn ? [`t_1 = ${T}${U("min")}`] : [])], find: [askT ? "t" : "d_{\\min}"] },
          formula: ["d^2 = (d_0 - v_1 t)^2 + (v_2 t)^2", VERTEX],
          solution: `${base}\n${tail}`,
        };
      }
      // ograda ob kratkem zidu: teme je lahko zunaj območja
      const k = r.int(4, 12);
      const L = 4 * k;
      const short = r.next() < 0.65;
      const w = short ? 2 * r.int(Math.ceil(k / 2), k - 1) : 2 * k + 2 * r.int(0, 4);
      const xb = short ? (L - w) / 2 : k;
      const yb = L - 2 * xb;
      const A = xb * yb;
      const lo = Math.max(0, (L - w) / 2);
      const askX = r.next() < 0.4;
      const third = { value: L / 3, why: "Stranice niso nujno enako dolge. Ploščino zapiši kot funkcijo ene stranice." };
      return {
        text: `${nm} ima $${L}${U("m")}$ ograje. Ob ravnem zidu, ki je dolg $${w}${U("m")}$, želi ograditi pravokoten vrt; ob zidu ograje ne potrebuje, stranica ob zidu pa ne sme biti daljša od zidu. ${askX ? "Koliko naj meri stranica, pravokotna na zid, da bo ploščina vrta največja?" : "Kolikšna je največja možna ploščina vrta?"}`,
        answer: askX
          ? num(xb, null, short
              ? [
                  { value: k, why: "Pri temenu bi bila stranica ob zidu daljša od zidu. Preveri, ali teme leži v dovoljenem območju." },
                  { value: L - w, why: "Ograja pokrije dve stranici, pravokotni na zid." },
                  third,
                ]
              : [
                  { value: (L - w) / 2, why: "Zid je dovolj dolg: teme leži v dovoljenem območju, zato vrta ni treba raztegniti do konca zidu." },
                  { value: 2 * k, why: "To je stranica ob zidu." },
                  third,
                ], "m")
          : num(A, null, short
              ? [
                  { value: 2 * k * k, why: "Pri temenu bi bila stranica ob zidu daljša od zidu. Preveri, ali teme leži v dovoljenem območju." },
                  { value: (L - w) * w, why: "Ograja pokrije dve stranici, pravokotni na zid." },
                  { value: k * k, why: "Brez zidu bi bil najboljši kvadrat, tu pa ograja pokrije le tri stranice." },
                ]
              : [
                  { value: ((L - w) / 2) * w, why: "Zid je dovolj dolg: teme leži v dovoljenem območju, zato vrta ni treba raztegniti do konca zidu." },
                  { value: k * k, why: "Brez zidu bi bil najboljši kvadrat, tu pa ograja pokrije le tri stranice." },
                  { value: (L / 3) ** 2, why: third.why },
                ], "m²"),
        hint: "Stranici, pravokotni na zid, označi z $x$. Zapiši ploščino in iz dolžine zidu določi, kateri $x$ so dovoljeni. Nato preveri, ali teme leži med njimi.",
        data: { given: [`l = ${L}${U("m")}`, `z = ${w}${U("m")}`], find: [askX ? "x" : "P_{\\max}"] },
        formula: ["P(x) = x(l - 2x)", "l - 2x \\le z"],
        solution: `Stranici, pravokotni na zid, merita $x$; ob zidu ostane $${L} - 2x$.\n$P(x) = x(${L} - 2x) = -2x^2 + ${L}x$\nPogoja $${L} - 2x > 0$ in $${L} - 2x \\le ${w}$ dasta $${lo} ${lo > 0 ? "\\le" : "<"} x < ${L / 2}$.\nTeme: $p = -\\frac{${L}}{2 \\cdot (-2)} = ${k}$; ker je $a = -2 < 0$, je tu maksimum.\n${short ? `Teme $${k}$ leži levo od dovoljenih $x$; desno od temena $P$ pada, zato je največ v krajišču $x = ${xb}$ (stranica ob zidu je dolga kot zid).` : "Teme leži v dovoljenem območju."}\nStranica ob zidu: $${L} - 2 \\cdot ${xb} = ${q(yb, "m")}$\n$P_{\\max} = ${xb} \\cdot ${yb} = ${q(A, "m²")}$`,
      };
    },
  },
];

// ================= podobnost (MAT-SS-2/podobnost) =================
// Zapisi kot v lekciji: koeficient podobnosti k, razmerje ploščin k², odseka hipotenuze c_a in c_b, višina v_c,
// središčni razteg x' = x_S + k(x - x_S). Talesov izrek o sorazmerjih: kraka kota sekata vzporednici.
const cmT = (x, u = "cm") => `${tx(x)}\\ \\mathrm{${u}}`;
const decOf = (x) => (String(cl(x)).split(".")[1] || "").length;
// Odgovor z enoto: točen, če ima največ dve decimalki, sicer zaokrožen na d decimalk (besedilo to pove z rnd()).
const exactOr = (x, d) => (decOf(x) <= d ? null : d);
const rnd = (x, d) => (decOf(x) <= d ? "" : ` Zaokroži na ${d === 1 ? "desetinko" : "stotinko"}.`);
// Zaokrožen rezultat ima vedno natanko d decimalk, kot zahteva besedilo.
const res = (x, d, u) => (decOf(x) <= d ? `= ${cmT(cl(x), u)}` : `\\approx ${tx(roundHalfUp(x, d), d)}\\ \\mathrm{${u}}`);
const KS = [1.5, 2.5, 0.4, 0.6, 0.75, 1.25, 3.5, 0.8, 1.2, 2.4];
// Velika števila s presledkom med tisočicami in decimalno vejico: big(23437.5) → "23\,437{,}5".
const big = (n) => {
  const [i, d] = String(n).split(".");
  return i.replace(/\B(?=(\d{3})+(?!\d))/g, "\\,") + (d ? `{,}${d}` : "");
};
// Stranice trikotnika (trikotniška neenakost).
function triSides(r) {
  const a = r.int(4, 12);
  const b = r.int(4, 12);
  const c = r.int(Math.abs(a - b) + 1, a + b - 1);
  return [a, b, c];
}

const PODOBNOST = [
  {
    id: P + "podobnost",
    topics: [T("podobnost"), "MAT-SS-2/mesane-naloge-1-in-2-letnika", "MAT-SS-4/vadbena-maturitetna-pola"],
    gen(level, r) {
      const t = r.int(0, 4);
      if (level === 1) {
        if (t === 0) {
          // Istoležne stranice: k ni nujno celo število.
          const [a, b, c] = triSides(r);
          const k = r.pick(KS);
          const a1 = cl(k * a);
          const b1 = cl(k * b);
          return {
            text: `Trikotnik $A'B'C'$ je podoben trikotniku $ABC$ (stranica $a'$ je istoležna stranici $a$, $b'$ stranici $b$). Stranice trikotnika $ABC$ merijo $a = ${cmT(a)}$, $b = ${cmT(b)}$ in $c = ${cmT(c)}$, stranica $a'$ pa $${cmT(a1)}$. Koliko meri stranica $b'$?`,
            answer: num(b1, null, [
              { value: cl(b + a1 - a), why: "Pri podobnosti se dolžine ne povečajo za isto število, ampak za isti faktor $k$." },
              { value: cl(b / k), why: "Razmerje si obrnil: $k = \\frac{a'}{a}$, zato je $b' = k \\cdot b$." },
              { value: a1, why: "Stranica $b'$ je istoležna stranici $b$, ne $a$." },
            ], "cm"),
            hint: "Iz istoležnih stranic $a$ in $a'$ izračunaj koeficient podobnosti $k$.",
            data: { given: [`a = ${cmT(a)}`, `b = ${cmT(b)}`, `c = ${cmT(c)}`, `a' = ${cmT(a1)}`], find: ["b'"] },
            formula: ["k = \\dfrac{a'}{a}", "b' = k \\cdot b"],
            solution: `$k = \\dfrac{a'}{a} = \\dfrac{${tx(a1)}}{${a}} = ${tx(k)}$\n$b' = k \\cdot b = ${tx(k)} \\cdot ${cmT(b)} = ${cmT(b1)}$`,
          };
        }
        if (t === 1 || t === 2) {
          // Obseg (k) ali ploščina (k²) podobnega lika.
          const k = r.pick(KS);
          const area = t === 2;
          const x = area ? r.int(6, 60) : r.int(12, 48);
          const val = area ? x * k * k : x * k;
          const what = r.pick(area ? ["trikotnika", "pravokotnika", "petkotnika"] : ["trikotnika", "štirikotnika", "šestkotnika"]);
          return {
            text: `Lik $L'$ je podoben liku $L$ s koeficientom podobnosti $k = ${tx(k)}$ (vse dolžine lika $L'$ so $k$-kratnik dolžin lika $L$). ${area ? `Ploščina ${what} $L$ je $${cmT(x, "cm^2")}$. Kolikšna je ploščina ${what} $L'$?` : `Obseg ${what} $L$ je $${cmT(x)}$. Kolikšen je obseg ${what} $L'$?`}${rnd(val, 2)}`,
            answer: num(cl(val), exactOr(val, 2), area
              ? [
                  { value: x * k, why: "Ploščina se ne spremeni s faktorjem $k$, ampak s $k^2$: lik se raztegne v dveh smereh." },
                  { value: x / (k * k), why: "Lik $L'$ ima dolžine $k$-krat dolžine lika $L$: ploščino pomnoži s $k^2$, ne deli." },
                  { value: 2 * k * x, why: "Kvadrat koeficienta je $k \\cdot k$, ne $2k$." },
                ]
              : [
                  { value: x * k * k, why: "Obseg je dolžina, zato se spremeni s faktorjem $k$, ne s $k^2$." },
                  { value: x / k, why: "Dolžine lika $L'$ so $k$-kratnik dolžin lika $L$: pomnoži s $k$." },
                  { value: x + k, why: "Pri podobnosti dolžine množimo s $k$, ne prištevamo." },
                ], area ? "cm²" : "cm"),
            hint: area ? "Kako se spremeni ploščina, če vse dolžine pomnožiš s $k$?" : "Obseg je vsota stranic; vsaka stranica se pomnoži s $k$.",
            data: { given: [`k = ${tx(k)}`, area ? `S = ${cmT(x, "cm^2")}` : `o = ${cmT(x)}`], find: [area ? "S'" : "o'"] },
            formula: area ? "S' = k^2 \\cdot S" : "o' = k \\cdot o",
            solution: area
              ? `Ploščina se pomnoži s $k^2 = ${tx(k)}^2 = ${tx(cl(k * k))}$.\n$S' = ${tx(cl(k * k))} \\cdot ${cmT(x, "cm^2")} ${res(val, 2, "cm^2")}$`
              : `Vsaka stranica se pomnoži s $k$, zato tudi obseg.\n$o' = ${tx(k)} \\cdot ${cmT(x)} = ${cmT(cl(val))}$`,
          };
        }
        if (t === 3) {
          // Višinski ali Evklidov izrek (en korak).
          if (r.next() < 0.5) {
            const v = r.int(3, 12);
            const ds = [];
            for (let d = 1; d < v; d++) if ((v * v) % d === 0) ds.push(d);
            const ca = r.pick(ds);
            const cb = (v * v) / ca;
            return {
              text: `Višina $v_c$ na hipotenuzo pravokotnega trikotnika razdeli hipotenuzo na odseka $c_a = ${cmT(ca)}$ in $c_b = ${cmT(cb)}$. Koliko meri višina $v_c$?`,
              answer: num(v, null, [
                { value: ca * cb, why: "Višinski izrek da $v_c^2$: na koncu še koreni." },
                { value: (ca + cb) / 2, why: "Višina ni aritmetična sredina odsekov, ampak geometrijska: $v_c = \\sqrt{c_a c_b}$." },
                { value: Math.sqrt(ca * ca + cb * cb), why: "To ni Pitagorov izrek: uporabi višinski izrek $v_c^2 = c_a \\cdot c_b$." },
              ], "cm"),
              hint: "Uporabi višinski izrek, ki povezuje višino na hipotenuzo z odsekoma hipotenuze.",
              data: { given: [`c_a = ${cmT(ca)}`, `c_b = ${cmT(cb)}`], find: ["v_c"] },
              formula: "v_c^2 = c_a \\cdot c_b",
              solution: `$v_c^2 = c_a \\cdot c_b = ${ca} \\cdot ${cb} = ${v * v}$\n$v_c = \\sqrt{${v * v}} = ${cmT(v)}$`,
            };
          }
          const ca = r.int(2, 16);
          const cb = r.int(2, 20);
          const c = ca + cb;
          const a = Math.sqrt(c * ca);
          return {
            text: `Pravokotni trikotnik ima hipotenuzo $c = ${cmT(c)}$. Višina na hipotenuzo jo razdeli tako, da odsek ob kateti $a$ meri $c_a = ${cmT(ca)}$. Koliko meri kateta $a$?${rnd(a, 2)}`,
            answer: num(cl(a), exactOr(a, 2), [
              { value: Math.sqrt(c * cb), why: "Kateta $a$ je povezana z odsekom ob njej, $c_a$, ne z drugim odsekom." },
              { value: c * ca, why: "Evklidov izrek da $a^2$: na koncu še koreni." },
              { value: Math.sqrt(ca * cb), why: "To je višina $v_c$ (višinski izrek), ne kateta." },
            ], "cm"),
            hint: "Uporabi Evklidov izrek: kvadrat katete je zmnožek hipotenuze in odseka ob tej kateti.",
            data: { given: [`c = ${cmT(c)}`, `c_a = ${cmT(ca)}`], find: ["a"] },
            formula: "a^2 = c \\cdot c_a",
            solution: `$a^2 = c \\cdot c_a = ${c} \\cdot ${ca} = ${c * ca}$\n$a = \\sqrt{${c * ca}} ${res(a, 2, "cm")}$`,
          };
        }
        // Talesov izrek o sorazmerjih (odseki na krakih).
        const sa = r.int(2, 9);
        const aa = r.int(2, 9);
        const sb = r.int(2, 12);
        if (sa === sb) return null;
        const bb = (sb * aa) / sa;
        return {
          text: `Kraka kota z vrhom $S$ sekata vzporednici $p$ in $p'$. Premica $p$ seka kraka v točkah $A$ in $B$, premica $p'$ pa v točkah $A'$ in $B'$ (dlje od $S$). Velja $|SA| = ${cmT(sa)}$, $|AA'| = ${cmT(aa)}$ in $|SB| = ${cmT(sb)}$. Koliko meri $|BB'|$?${rnd(bb, 2)}`,
          answer: num(cl(bb), exactOr(bb, 2), [
            { value: (sb * sa) / aa, why: "Razmerje si obrnil: velja $|SA| : |AA'| = |SB| : |BB'|$." },
            { value: sb + aa - sa, why: "Talesov izrek govori o enakih razmerjih, ne o enakih razlikah." },
            { value: (aa * sa) / sb, why: "Na drugem kraku je $|SB|$ v istem položaju kot $|SA|$ na prvem: $|BB'| = \\frac{|SB| \\cdot |AA'|}{|SA|}$." },
          ], "cm"),
          hint: "Po Talesovem izreku sta razmerji odsekov na obeh krakih enaki.",
          data: { given: [`|SA| = ${cmT(sa)}`, `|AA'| = ${cmT(aa)}`, `|SB| = ${cmT(sb)}`], find: ["|BB'|"] },
          formula: "|SA| : |AA'| = |SB| : |BB'|",
          solution: `$${sa} : ${aa} = ${sb} : |BB'|$\n$|BB'| = \\dfrac{${sb} \\cdot ${aa}}{${sa}} ${res(bb, 2, "cm")}$`,
        };
      }
      if (level === 2) {
        if (t === 0) {
          // Razmerje ploščin → razmerje dolžin.
          const k = r.pick([1.5, 2, 2.5, 3, 1.2, 1.25, 4]);
          const S = r.int(4, 30);
          const S2 = cl(S * k * k);
          // ploščina večjega trikotnika naj ima največ dve decimalki
          if (Math.abs(S2 * 100 - Math.round(S2 * 100)) > 1e-6) return null;
          const a = r.int(3, 15);
          const a2 = cl(a * k);
          return {
            text: `Podobna trikotnika imata ploščini $${cmT(S, "cm^2")}$ in $${cmT(S2, "cm^2")}$. Stranica manjšega trikotnika meri $${cmT(a)}$. Koliko meri istoležna stranica večjega trikotnika?`,
            answer: num(a2, null, [
              { value: cl((a * S2) / S), why: "Ploščini sta v razmerju $k^2$, ne $k$: iz razmerja ploščin najprej koreni." },
              { value: cl(a / k), why: "Večji trikotnik ima daljše stranice: pomnoži s $k$." },
              { value: cl(a * k * k * k), why: "Razmerje ploščin je $k^2$; $k$ dobiš s korenjenjem, ne s potenciranjem." },
            ], "cm"),
            hint: "Razmerje ploščin podobnih likov je $k^2$. Kako iz njega dobiš $k$?",
            data: { given: [`S = ${cmT(S, "cm^2")}`, `S' = ${cmT(S2, "cm^2")}`, `a = ${cmT(a)}`], find: ["a'"] },
            formula: ["\\dfrac{S'}{S} = k^2", "a' = k \\cdot a"],
            solution: `$k^2 = \\dfrac{S'}{S} = \\dfrac{${tx(S2)}}{${S}} = ${tx(cl(k * k))}$, $k = ${tx(k)}$\n$a' = k \\cdot a = ${tx(k)} \\cdot ${cmT(a)} = ${cmT(a2)}$`,
          };
        }
        if (t === 1) {
          // Merilo zemljevida in ploščina (k², pretvorba enot).
          const M = r.pick([10000, 20000, 25000, 50000]);
          const A = r.pick([2, 3, 4, 5, 6, 8, 10, 12, 1.5, 2.5, 4.5]);
          const km2 = cl((A * M * M) / 1e10);
          const what = r.pick(["gozd", "jezero", "park", "polje"]);
          return {
            text: `Na zemljevidu v merilu $1 : ${big(M)}$ ima ${what} ploščino $${cmT(A, "cm^2")}$. Kolikšna je dejanska ploščina v $\\mathrm{km^2}$?`,
            answer: num(km2, null, [
              { value: cl((A * M) / 1e10), why: "Ploščina se poveča s kvadratom merila: $k^2 = M^2$, ne $M$." },
              { value: cl((A * M * M) / 1e8), why: "Preveri pretvorbo: $1\\ \\mathrm{km^2} = 10^{10}\\ \\mathrm{cm^2}$." },
              { value: cl((A * M) / 1e5), why: "To je dolžina v km, ne ploščina: ploščino pomnoži s $k^2$." },
            ], "km²"),
            hint: "Dolžine v naravi so $k$-krat večje, ploščine $k^2$-krat. Na koncu pretvori $\\mathrm{cm^2}$ v $\\mathrm{km^2}$.",
            data: { given: [`k = ${big(M)}`, `S_{\\text{zemljevid}} = ${cmT(A, "cm^2")}`], find: ["S"] },
            formula: ["S = k^2 \\cdot S_{\\text{zemljevid}}", "1\\ \\mathrm{km^2} = 10^{10}\\ \\mathrm{cm^2}"],
            solution: `$S = ${big(M)}^2 \\cdot ${cmT(A, "cm^2")} = ${tx(A)} \\cdot ${big(M * M)}\\ \\mathrm{cm^2}$\n$S = ${big(cl(A * M * M))}\\ \\mathrm{cm^2} = ${cmT(km2, "km^2")}$`,
          };
        }
        if (t === 2) {
          // Sence: podobna pravokotna trikotnika.
          const h1 = r.pick([1.2, 1.5, 1.6, 1.8, 2]);
          const s1 = r.pick([0.8, 0.9, 1.2, 1.5, 2.4, 2.5, 3]);
          const s2 = r.int(30, 180) / 10;
          const h2 = (h1 * s2) / s1;
          if (h2 < 3 || h2 > 40) return null;
          const [obj, adj, stick] = r.pick([["Drevo", "visoko", "navpična palica, visoka"], ["Zvonik", "visok", "navpičen drog, visok"], ["Stavba", "visoka", "navpična palica, visoka"]]);
          return {
            text: `${obj} meče senco, dolgo $${cmT(s2, "m")}$. Ob istem času ${stick} $${cmT(h1, "m")}$, meče senco, dolgo $${cmT(s1, "m")}$. Kako ${adj} je ${obj.toLowerCase()}?${rnd(h2, 1).replace("desetinko.", "desetinko metra.")}`,
            answer: num(cl(h2), exactOr(h2, 1), [
              { value: (s2 * s1) / h1, why: "Razmerje si obrnil: višina proti senci je pri obeh telesih enaka." },
              { value: h1 + s2 - s1, why: "Podobnost ohranja razmerja, ne razlik." },
              { value: (h1 * s1) / s2, why: "Višina predmeta je v razmerju s svojo senco: $\\frac{h}{s} = \\frac{h_1}{s_1}$." },
            ], "m"),
            hint: "Sončni žarki so vzporedni, zato sta trikotnika (predmet, senca, žarek) podobna.",
            data: { given: [`h_1 = ${cmT(h1, "m")}`, `s_1 = ${cmT(s1, "m")}`, `s = ${cmT(s2, "m")}`], find: ["h"] },
            formula: "\\dfrac{h}{s} = \\dfrac{h_1}{s_1}",
            solution: `$\\dfrac{h}{${tx(s2)}} = \\dfrac{${tx(h1)}}{${tx(s1)}}$\n$h = \\dfrac{${tx(h1)} \\cdot ${tx(s2)}}{${tx(s1)}} ${res(h2, 1, "m")}$`,
          };
        }
        if (t === 3) {
          // Odseka hipotenuze → kateta ali višina (dva koraka).
          const ca = r.int(2, 16);
          const cb = r.int(2, 20);
          const c = ca + cb;
          const askB = r.next() < 0.5;
          const v = askB ? Math.sqrt(c * cb) : Math.sqrt(ca * cb);
          return {
            text: `Višina na hipotenuzo pravokotnega trikotnika razdeli hipotenuzo na odseka $c_a = ${cmT(ca)}$ in $c_b = ${cmT(cb)}$. Koliko meri ${askB ? "kateta $b$" : "višina $v_c$"}?${rnd(v, 2)}`,
            answer: num(cl(v), exactOr(v, 2), askB
              ? [
                  { value: Math.sqrt(c * ca), why: "Kateta $b$ je povezana z odsekom ob njej, $c_b$." },
                  { value: Math.sqrt(ca * cb), why: "To je višina $v_c$, ne kateta." },
                  { value: c * cb, why: "Evklidov izrek da $b^2$: na koncu še koreni." },
                ]
              : [
                  { value: ca * cb, why: "Višinski izrek da $v_c^2$: na koncu še koreni." },
                  { value: Math.sqrt(c * ca), why: "To je kateta $a$ (Evklidov izrek), ne višina." },
                  { value: (ca + cb) / 2, why: "Višina ni aritmetična sredina odsekov." },
                ], "cm"),
            hint: askB ? "Najprej izračunaj hipotenuzo, nato uporabi Evklidov izrek za kateto $b$." : "Uporabi višinski izrek.",
            data: { given: [`c_a = ${cmT(ca)}`, `c_b = ${cmT(cb)}`], find: [askB ? "b" : "v_c"] },
            formula: askB ? ["c = c_a + c_b", "b^2 = c \\cdot c_b"] : "v_c^2 = c_a \\cdot c_b",
            solution: askB
              ? `$c = ${ca} + ${cb} = ${cmT(c)}$\n$b^2 = c \\cdot c_b = ${c} \\cdot ${cb} = ${c * cb}$\n$b = \\sqrt{${c * cb}} ${res(v, 2, "cm")}$`
              : `$v_c^2 = c_a \\cdot c_b = ${ca} \\cdot ${cb} = ${ca * cb}$\n$v_c = \\sqrt{${ca * cb}} ${res(v, 2, "cm")}$`,
          };
        }
        // Talesov izrek: vzporedni daljici.
        const sa = r.int(2, 9);
        const aa = r.int(2, 9);
        const ab = r.int(2, 10);
        const a2 = (ab * (sa + aa)) / sa;
        return {
          text: `Kraka kota z vrhom $S$ sekata vzporednici $AB$ in $A'B'$ ($A$ in $A'$ ležita na enem kraku, $B$ in $B'$ na drugem, $A'$ je dlje od $S$). Velja $|SA| = ${cmT(sa)}$, $|AA'| = ${cmT(aa)}$ in $|AB| = ${cmT(ab)}$. Koliko meri $|A'B'|$?${rnd(a2, 2)}`,
          answer: num(cl(a2), exactOr(a2, 2), [
            { value: (ab * aa) / sa, why: "V razmerje vzporednih daljic vstavi razdaljo od vrha: $|SA'| = |SA| + |AA'|$." },
            { value: (ab * sa) / (sa + aa), why: "Razmerje si obrnil: daljša vzporednica je dlje od vrha." },
            { value: ab + aa, why: "Talesov izrek govori o razmerjih, ne o razlikah dolžin." },
          ], "cm"),
          hint: "Najprej izračunaj $|SA'|$. Vzporedni daljici sta v enakem razmerju kot razdalji njunih krajišč od vrha $S$.",
          data: { given: [`|SA| = ${cmT(sa)}`, `|AA'| = ${cmT(aa)}`, `|AB| = ${cmT(ab)}`], find: ["|A'B'|"] },
          formula: "\\dfrac{|A'B'|}{|AB|} = \\dfrac{|SA'|}{|SA|}",
          solution: `$|SA'| = ${sa} + ${aa} = ${cmT(sa + aa)}$\n$|A'B'| = |AB| \\cdot \\dfrac{|SA'|}{|SA|} = ${ab} \\cdot \\dfrac{${sa + aa}}{${sa}} ${res(a2, 2, "cm")}$`,
        };
      }
      // raven 3
      if (t === 0) {
        // Prostornina podobnih teles: k³.
        if (r.next() < 0.5) {
          const [h1, h2] = r.pick([[8, 12], [10, 15], [6, 9], [8, 10], [10, 12], [12, 18], [6, 12], [10, 20]]);
          const k = h2 / h1;
          const V1 = r.pick([100, 120, 150, 160, 200, 240, 250]);
          const V2 = V1 * k ** 3;
          return {
            text: `Dva kozarca imata podobno obliko. Manjši je visok $${cmT(h1)}$ in drži $${cmT(V1, "ml")}$, večji je visok $${cmT(h2)}$. Koliko drži večji kozarec? Zaokroži na cel mililiter.`,
            answer: num(V2, 0, [
              { value: V1 * k, why: "Prostornina se ne spremeni s $k$, ampak s $k^3$: telo se raztegne v treh smereh." },
              { value: V1 * k * k, why: "$k^2$ velja za ploščine; za prostornino uporabi $k^3$." },
            ], "ml"),
            hint: "Izračunaj koeficient podobnosti iz višin. Kako se spremeni prostornina?",
            data: { given: [`h_1 = ${cmT(h1)}`, `h_2 = ${cmT(h2)}`, `V_1 = ${cmT(V1, "ml")}`], find: ["V_2"] },
            formula: ["k = \\dfrac{h_2}{h_1}", "V_2 = k^3 \\cdot V_1"],
            solution: `$k = \\dfrac{${h2}}{${h1}} = ${tx(k)}$, $k^3 = ${tx(k ** 3)}$\n$V_2 = ${tx(k ** 3)} \\cdot ${cmT(V1, "ml")} ${res(V2, 0, "ml")}$`,
          };
        }
        const [M, what] = r.pick([[20, "vrtne ute"], [25, "garaže"], [50, "hiše"]]);
        const Vm = r.pick([0.4, 0.6, 0.8, 1.2, 1.5, 2, 2.4]);
        const Vr = (Vm * M ** 3) / 1000; // dm³ → m³
        return {
          text: `Maketa ${what} v merilu $1 : ${M}$ ima prostornino $${cmT(Vm, "dm^3")}$. Kolikšna je prostornina prave ${what} v $\\mathrm{m^3}$?`,
          answer: num(cl(Vr), null, [
            { value: cl((Vm * M) / 1000), why: "Prostornina se poveča s $k^3$, ne s $k$." },
            { value: cl((Vm * M * M) / 1000), why: "$k^2$ velja za ploščine; za prostornino uporabi $k^3$." },
            { value: cl(Vm * M ** 3), why: "Rezultat je v $\\mathrm{dm^3}$; pretvori v $\\mathrm{m^3}$ ($1\\ \\mathrm{m^3} = 1000\\ \\mathrm{dm^3}$)." },
          ], "m³"),
          hint: "Vse dolžine pravega objekta so $k$-krat večje kot na maketi. Kolikokrat večja je prostornina? Na koncu pretvori enote.",
          data: { given: [`k = ${M}`, `V_{\\text{maketa}} = ${cmT(Vm, "dm^3")}`], find: ["V"] },
          formula: ["V = k^3 \\cdot V_{\\text{maketa}}", "1\\ \\mathrm{m^3} = 1000\\ \\mathrm{dm^3}"],
          solution: `$k^3 = ${M}^3 = ${big(M ** 3)}$\n$V = ${big(M ** 3)} \\cdot ${cmT(Vm, "dm^3")} = ${big(cl(Vm * M ** 3))}\\ \\mathrm{dm^3} = ${cmT(cl(Vr), "m^3")}$`,
        };
      }
      if (t === 1) {
        // Razmerje prostornin → razmerje površin.
        const [p, q] = r.pick([[1, 2], [2, 3], [3, 4], [2, 5], [3, 5], [1, 3]]);
        const s = r.pick([2, 3, 4, 5]);
        const V1 = s * p ** 3;
        const V2 = s * q ** 3;
        // Površina mora ustrezati prostornini (izoperimetrična neenakost; vzamemo vsaj površino kocke × 4/3).
        const P1 = (Math.ceil(8 * s ** (2 / 3)) + r.int(0, 8)) * p * p;
        const P2 = (P1 / (p * p)) * q * q;
        const body = r.pick(["Dva podobna kipca", "Dve podobni vazi", "Dve podobni steklenici", "Dva podobna lesena modela"]);
        return {
          text: `${body} imata prostornini $${cmT(V1, "cm^3")}$ in $${cmT(V2, "cm^3")}$. Površina manjšega telesa je $${cmT(P1, "cm^2")}$. Kolikšna je površina večjega?`,
          answer: num(P2, null, [
            { value: (P1 * V2) / V1, why: "Površine so v razmerju $k^2$, prostornine pa $k^3$: iz razmerja prostornin najprej izračunaj $k$." },
            { value: (P1 * q) / p, why: "Površina se spremeni s $k^2$, ne s $k$." },
            { value: (P1 * q ** 3) / p ** 3, why: "To bi veljalo za prostornino; za površino uporabi $k^2$." },
          ], "cm²"),
          hint: "Iz razmerja prostornin s tretjim korenom izračunaj $k$, nato uporabi $k^2$ za površini.",
          data: { given: [`V_1 = ${cmT(V1, "cm^3")}`, `V_2 = ${cmT(V2, "cm^3")}`, `P_1 = ${cmT(P1, "cm^2")}`], find: ["P_2"] },
          formula: ["\\dfrac{V_2}{V_1} = k^3", "\\dfrac{P_2}{P_1} = k^2"],
          solution: `$k^3 = \\dfrac{${V2}}{${V1}} = ${ft(q ** 3, p ** 3)}$, $k = ${ft(q, p)}$\n$P_2 = k^2 \\cdot P_1 = ${ft(q * q, p * p)} \\cdot ${P1} = ${cmT(P2, "cm^2")}$`,
        };
      }
      if (t === 2) {
        // Vzporednica, ki odreže trikotnik z deležem ploščine.
        const v = r.int(6, 20);
        const [fa, fb, word] = r.pick([[1, 2, "polovica"], [1, 4, "četrtina"], [4, 9, "$\\frac{4}{9}$"], [1, 3, "tretjina"], [9, 16, "$\\frac{9}{16}$"], [9, 25, "$\\frac{9}{25}$"]]);
        const d = v * Math.sqrt(fa / fb);
        const fromBase = r.next() < 0.4;
        const ans = fromBase ? v - d : d;
        return {
          text: `Trikotnik ima višino $v_c = ${cmT(v)}$ na stranico $c$. Vzporednica s stranico $c$ odreže pri oglišču $C$ manjši trikotnik, katerega ploščina je ${word} ploščine celega trikotnika. Kako daleč od ${fromBase ? "stranice $c$" : "oglišča $C$"} poteka vzporednica?${rnd(ans, 1)}`,
          answer: num(cl(ans), exactOr(ans, 1), [
            { value: fromBase ? v - (v * fa) / fb : (v * fa) / fb, why: "Razmerje ploščin je $k^2$: koeficient $k$ dobiš s korenjenjem." },
            { value: fromBase ? d : v - d, why: fromBase ? "To je razdalja od oglišča $C$; iščemo razdaljo od stranice $c$." : "To je razdalja od stranice $c$; iščemo razdaljo od oglišča $C$." },
          ], "cm"),
          hint: "Odrezani trikotnik je podoben celemu. Iz razmerja ploščin izračunaj $k$; višini sta v razmerju $k$.",
          data: { given: [`v_c = ${cmT(v)}`, word.startsWith("$") ? `\\dfrac{S'}{S} = \\dfrac{${fa}}{${fb}}` : `S' = \\text{${word} od } S`], find: [fromBase ? "v_c - v'" : "v'"] },
          formula: ["\\dfrac{S'}{S} = k^2", "v' = k \\cdot v_c"],
          solution: `$k^2 = ${ft(fa, fb)}$, $k = \\sqrt{${ft(fa, fb)}} ${ap(Math.sqrt(fa / fb), 4)} ${txr(Math.sqrt(fa / fb), 4)}$\n$v' = k \\cdot v_c ${res(d, fromBase ? 3 : 1, "cm")}$${fromBase ? `\nRazdalja od stranice $c$: $${v} - ${txr(d, 3)} ${res(ans, 1, "cm")}$` : ""}`,
        };
      }
      if (t === 3) {
        // Trapez: trikotnika ob diagonalah sta podobna.
        const a = r.int(6, 16);
        const c = r.int(3, a - 2);
        const S1 = r.pick([9, 12, 16, 18, 20, 24, 25, 32, 36]);
        const S2 = (S1 * c * c) / (a * a);
        return {
          text: `V trapezu $ABCD$ z osnovnicama $a = |AB| = ${cmT(a)}$ in $c = |CD| = ${cmT(c)}$ se diagonali sekata v točki $S$. Ploščina trikotnika $ABS$ je $${cmT(S1, "cm^2")}$. Kolikšna je ploščina trikotnika $CDS$?${rnd(S2, 2)}`,
          answer: num(cl(S2), exactOr(S2, 2), [
            { value: (S1 * c) / a, why: "Ploščini podobnih trikotnikov sta v razmerju $k^2$, ne $k$." },
            { value: (S1 * a * a) / (c * c), why: "Trikotnik $CDS$ leži ob krajši osnovnici, zato je manjši: $k = \\frac{c}{a}$." },
          ], "cm²"),
          hint: "Trikotnika $ABS$ in $CDS$ imata enake kote (vzporedni osnovnici, sovršna kota). Kolikšen je koeficient podobnosti?",
          data: { given: [`a = ${cmT(a)}`, `c = ${cmT(c)}`, `S_{ABS} = ${cmT(S1, "cm^2")}`], find: ["S_{CDS}"] },
          formula: ["k = \\dfrac{c}{a}", "S_{CDS} = k^2 \\cdot S_{ABS}"],
          solution: `Trikotnika $ABS$ in $CDS$ sta podobna, $k = \\dfrac{c}{a} = ${ft(c, a)}$.\n$S_{CDS} = \\left(${ft(c, a)}\\right)^2 \\cdot ${S1} = ${ft(c * c * S1, a * a)} ${res(S2, 2, "cm^2")}$`,
        };
      }
      // Središčni razteg v koordinatah: ploščina slike.
      const xs = r.int(-3, 3);
      const ys = r.int(-3, 3);
      const x0 = r.int(-2, 4);
      const y0 = r.int(-2, 4);
      const u = r.int(2, 5);
      const w = r.int(1, 4);
      const k = r.pick([-2, -1.5, -0.5, 1.5, 2, 3, -3, 0.5]);
      const S = (u * w) / 2;
      const S2 = S * k * k;
      return {
        text: `Trikotnik z oglišči $A(${x0}, ${y0})$, $B(${x0 + u}, ${y0})$ in $C(${x0}, ${y0 + w})$ preslikamo s središčnim raztegom s središčem $S(${xs}, ${ys})$ in koeficientom $k = ${tx(k)}$. Kolikšna je ploščina slike $A'B'C'$?`,
        answer: num(cl(S2), null, [
          { value: cl(S * Math.abs(k)), why: "Ploščina se pomnoži s $k^2$, ne s $|k|$." },
          { value: cl(S * k), why: "Ploščina ne more biti negativna: pomnoži s $k^2$." },
          { value: S, why: "Središčni razteg s $|k| \\ne 1$ spremeni velikost lika." },
        ]),
        hint: "Najprej izračunaj ploščino trikotnika $ABC$ (pravokotni trikotnik). Središče raztega na ploščino slike ne vpliva.",
        data: { given: [`A = (${x0}, ${y0})`, `B = (${x0 + u}, ${y0})`, `C = (${x0}, ${y0 + w})`, `k = ${tx(k)}`], find: ["S'"] },
        formula: ["S = \\dfrac{|AB| \\cdot |AC|}{2}", "S' = k^2 \\cdot S"],
        solution: `$|AB| = ${u}$, $|AC| = ${w}$, kot pri $A$ je pravi: $S = \\dfrac{${u} \\cdot ${w}}{2} = ${tx(S)}$\n$S' = k^2 \\cdot S = ${tx(k * k)} \\cdot ${tx(S)} = ${tx(cl(S2))}$`,
      };
    },
  },
];

export const MATURA_MAT_SS2 = wrapGens([...GENS, ...PODOBNOST]);
