// Skener: reševanje brez AI tudi za naloge, ki jih osnovni reševalnik (solvecore.js solve) ne zna (naloga 5 načrta 9,5,
// j 10. 12. 2026). Vstop solve(text, opts) ima isto obliko izida kot solvecore.solve; najprej poskusi osnovni reševalnik,
// šele nato dodatne poti. Uporablja ga le zaslon Skeniraj (public/scan/scan.js): Inštruktor in kalkulator (live-check,
// sodba-koraka) kličeta solvecore.solve naravnost in se zato ne spremenita.
//
// Vsaka pot vrne rezultat le, ko je preverjen: točno (ulomki, Surd) in še numerično na prvotni nalogi. Kar ne prestane
// obeh preverjanj, vrne null in nalogo reši AI (s preverjanjem verifyAiFull na strežniku).
//
// Poti: priprava zapisa (podpičje v nCr(10;3), mešana števila, »15 % od 240«, besede), neznanka z indeksom (V_1),
// kombinatorika/logaritmi/koreni v računu, delno korenjenje, f(x) = …, korenska in absolutna enačba, eksponentna enačba
// z isto osnovo, logaritemska enačba, določeni integral polinoma, krajšanje racionalnega izraza.

import { solve as osnova, analyze, prep, parse, tex, parseTask, mesanaStevila, kombinatorika, unclearNumber, bigLiteral } from "./solvecore.js";
import { compile } from "../graph/math.js";
import { Q, Surd, tryPoly, polyOf, surdOf, exactRoots, evalCs, approxTex, squareFree, polyGcd, P } from "./algebra.js";
import { statusOf, statusShows } from "./status.js";
import { preimenujIndeks } from "./neznanka.js";
import { dvoumenOklepaj, prepisi } from "./periodicna.js";
import { parseIntegral } from "./verify.js";

const T = (k, v = {}) => ({ k, v });
const step = (title, tex, o = {}) => ({ title, tex, ...o });
const EXACT = { holds: true, how: "exact", complete: "exact" };
const fin = Number.isFinite;
const blizu = (a, b) => fin(a) && fin(b) && Math.abs(a - b) <= 1e-9 * Math.max(1, Math.abs(a), Math.abs(b));

function izid(r) {
  const status = statusOf(r.evidence);
  return { ok: true, ...r, verified: statusShows(status), status };
}
const nicNe = (text, type = "other") => ({ ok: false, reason: "unsupported", goals: [], goal: null, type });

// ---------------------------------------------------------------------------
// Priprava zapisa

// Imena funkcij in oznake, ki niso besede (»sin x«, »x^2 dx«).
const NE_BESEDE = new Set(["sin", "cos", "tan", "tg", "cot", "ctg", "ln", "log", "lg", "exp", "sqrt", "abs", "pi", "oo", "lim", "arcsin", "arccos", "arctan", "arcctg", "arccot", "arctg", "sinh", "cosh", "tanh", "sec", "csc", "cosec", "sgn", "sign"]);
const KRATKE = new Set(["od", "do", "je", "in", "na", "za", "ki", "po", "iz", "so", "se", "ga", "ne", "of", "to", "is", "by", "or", "if", "da", "di", "il", "la", "le", "et", "ou", "en", "im", "um", "zu", "ja", "és", "ha", "ez", "az"]);
// Beseda med presledki (»od«, »je«, »koliko«): naloge z besedami osnovni reševalnik bere kot zmnožek neznank
// (»15 % od 240« → »36do«, meritev 10. 12.), zato jih lokalno ne rešujemo.
function imaBesedo(t) {
  for (const m of t.matchAll(/(?<=^|\s)([A-Za-zčšžćđČŠŽĆĐ]{2,})(?=[\s:.,;!?]|$)/g)) {
    const w = m[1].toLowerCase();
    // dve črki sta navadno zmnožek (»Cx«, »ab«), razen kratkih besed (»od«, »je«, »in«, »of« …)
    if (!NE_BESEDE.has(w) && (w.length > 2 || KRATKE.has(w) || /^d[a-z]$/.test(w))) return true; // »x^2 dx« brez ∫
  }
  return false;
}
// »15 % od 240«, »15 % of 240«, »15 % von 240«, »15 % di 240«: odstotek od števila je zmnožek.
const ODSTOTEK = /^\s*(\d+(?:[.,]\d+)?)\s*%\s*(?:od|of|von|di|da)\s+(\d+(?:[.,]\d+)?)\s*$/i;
// nCr(10;3): na kalkulatorju s slovensko decimalno vejico je ločilo argumentov podpičje.
const PODPICJE = /((?<![A-Za-z_])(?:nCr|nPr|binom|binomial|C|V|logb)\s*\()\s*([^();,]+?)\s*;\s*([^();,]+?)\s*\)/g;

export function pripravi(text) {
  let t = String(text ?? "").trim();
  t = t.replace(PODPICJE, "$1$2, $3)");
  const o = ODSTOTEK.exec(t);
  if (o) return `${o[1]}% * ${o[2]}`;
  let p = "";
  try {
    p = prep(t); // brez ukaza na začetku (»reši 2x + 3 = 11«)
  } catch {}
  if (imaBesedo(p)) return null;
  return mesanaStevila(t);
}

// ---------------------------------------------------------------------------
// Vstop

// Integral in limita: osnovni reševalnik zapis »∫x^2dx« bere kot odvod (»f'(x) = x^{2}« s statusom »Preverjeno«, meritev
// 10. 12.), zato ju ne dobi; določeni integral polinoma reši pot 8, drugo AI.
const INTEGRAL = /^\s*(?:∫|\\int(?![a-z]))/;
const LIMITA = /^\s*\\?lim(?![a-z])/;

function ujemaSe(t, r) {
  try {
    const m = /^(?:[^=]*=\s*)?(-?[\d\s\\,{}]+(?:\{,\}\d+)?)(?:\^\{?\\circ\}?)?\s*$/.exec(String(r.answer?.tex ?? "").replace(/^\\approx\s*/, ""));
    if (!m) return true; // ni samo število (npr. stopinje in radiani skupaj): pustimo, kot je
    const shown = Number(m[1].replace(/\\,|\s/g, "").replace("{,}", "."));
    const ast = parse(prep(t));
    // prikazano je na 4 decimalke: odstopanje do pol zadnjega mesta (in relativna rezerva za velika števila)
    // »0« le, kadar je vrednost 0 do zaokrožitvene napake vsote (sin 150° + cos 120°), ne zelo majhno število (1/20!, e^(−60))
    const cleni = (n, o) => (n.k === "+" || n.k === "-" ? cleni(n.a, o) + cleni(n.b, o) : n.k === "grp" ? cleni(n.a, o) : Math.abs(compile(n, o)({})));
    return [{}, { deg: true }].some((o) => {
      const v = compile(ast, o)({});
      if (!Number.isFinite(v) || Math.abs(v - shown) > 5.1e-5 + 1e-9 * Math.abs(v)) return false;
      return shown !== 0 || Math.abs(v) <= 1e-12 * cleni(ast, o);
    });
  } catch {
    return true;
  }
}
// Zapisi, ki jih razčlenjevalnik bere drugače, kot jih učenec najverjetneje misli (neodvisni pregled 10. 12.): dodatne poti
// jih ne rešujejo, ostanejo osnovnemu reševalniku ali AI.
//   log3(x)       log₃ x ali log(3x)
//   log(x+0,5)    decimalna vejica ali ločilo osnove (AUDIT-127)
//   a/1/7         razčlenjevalnik bere a / (1/7)
//   √72/16        razčlenjevalnik bere √(72/16)
//   ∫_0^12x dx    v TeX je zgornja meja 1, ne 12
//   log 2(x)      log₂ x ali log(2x) (»log 100« je desetiški logaritem in ostane)
//   √2/2          razčlenjevalnik bere √(2/2) = 1
//   2. 2x+3=7     številka naloge, ne zmnožek
// Velja tudi za osnovni reševalnik (zaslon Skeniraj): ti zapisi gredo AI.
function dvoumno(t) {
  const s = String(t);
  if (/(?<![A-Za-z])(?:log|lg|ln)\d/.test(s) || /(?<![A-Za-z])(?:log|lg|ln)\s*\d+(?:[.,]\d+)?\s*\(/.test(s)) return true;
  if (/(?<![A-Za-z])sqrt\s+\d/.test(s)) return true;
  if (/^\s*\d+[.)]\s+\S/.test(s)) return true;
  if (/(?<![A-Za-z])log\s*\([^()]*\d,\d/.test(s)) return true;
  if (/√\s*\d+(?:[.,]\d+)?\s*\/\s*\d/.test(s)) return true;
  if (INTEGRAL.test(s) && /[_^]\d{2,}[A-Za-z(]/.test(s)) return true;
  try {
    if (/(?<![)\s])\s*\/\s*\(\d+\/\d+\)/.test(prep(s).replace(/\)\s+\//g, ")/"))) return true;
  } catch {}
  return false;
}

export function solve(text, opts = {}) {
  const t0 = String(text ?? "")
    .trim()
    .replace(/^(reši|izračunaj|calculate|solve)\s*[:.]?\s*(?=∫|\\int(?![a-z])|\\?lim(?![a-z]))/i, "");
  // »0.(6)« je perioda ali zmnožek 0·6 (»2.(3)« = 2·3): osnovni reševalnik bi ga prebral kot zmnožek in rezultat označil
  // kot preverjen (3x=0.(6) → x = 0). Odloči strežnik, ki preveri obe branji (server/scan.js, AUDIT-326); z decimalno vejico
  // (»3x=0,1(6)«) strežnik ne sodi, zato tudi lokalno ne (pregled).
  if (dvoumenOklepaj(t0) || !prepisi(t0).ok) return nicNe(t0, "periodic");
  if (INTEGRAL.test(t0) || LIMITA.test(t0)) {
    let x = null;
    try {
      // besede v integralu (»∫ od 0 do 2 x^2 dx«): meje so v besedilu, ne v zapisu
      x = INTEGRAL.test(t0) && !dvoumno(t0) && !imaBesedo(t0.replace(/d[a-z]\s*$/, "")) ? potIntegral(t0) : null;
    } catch {
      x = null;
    }
    if (unclearNumber(t0) || bigLiteral(t0)) return nicNe(t0, "error");
    return x?.ok && x.verified ? x : nicNe(t0, INTEGRAL.test(t0) ? "integral" : "limit");
  }
  const t = pripravi(t0);
  if (t === null) return nicNe(text, "words");
  if (dvoumno(t)) return nicNe(t, "error");
  const r = osnova(t, opts);
  // Številski izid računa, ki se ne ujema z vrednostjo naloge (»1/20!« → »0«): ne pokažemo ga.
  if (r.ok && r.kind === "arith" && r.status === "numeric" && !ujemaSe(t, r)) return nicNe(t, "arith");
  // Varovala osnovnega reševalnika (nejasno ali predolgo število) veljajo tudi za dodatne poti (neodvisni pregled 10. 12.).
  if (r.ok || unclearNumber(t) || bigLiteral(t)) return r;
  for (const pot of POTI) {
    let x = null;
    try {
      x = pot(t, opts);
    } catch {
      x = null; // dodatna pot nikoli ne pokvari osnovnega izida
    }
    if (x?.ok && x.verified) {
      const cilj = x.goal ?? (x.kind === "arith" ? "evaluate" : x.kind === "simplify" ? "simplify" : r.goal ?? "solve");
      return { ...x, goals: x.goals ?? (r.goals?.length ? r.goals : [cilj]), goal: cilj, type: x.type ?? r.type };
    }
  }
  return r;
}

// ---------------------------------------------------------------------------
// Pomožno: zapis drevesa nazaj v besedilo (za osnovni reševalnik), točne vrednosti v TeX

const PREDNOST = { "+": 1, "-": 1, "*": 2, "/": 2, "^": 4 };
function vBesedilo(n) {
  switch (n.k) {
    case "num":
      return n.v < 0 ? `(${n.v})` : String(n.v);
    case "var":
      return n.name;
    case "const":
      return n.name;
    case "grp":
      return `(${vBesedilo(n.a)})`;
    case "neg":
      return `-${ovij(n.a, 3)}`;
    case "fact":
      return `${ovij(n.a, 5)}!`;
    case "pct":
      return `${ovij(n.a, 5)}%`;
    case "deg":
      return `${ovij(n.a, 5)}°`;
    case "call":
      return `${n.f}(${n.args.map(vBesedilo).join(", ")})`;
    case "+":
    case "-":
    case "*":
    case "/":
    case "^": {
      const p = PREDNOST[n.k];
      // levo asociativni: desni operand enake prednosti potrebuje oklepaj (a − (b − c)); potenca je desno asociativna
      const a = n.k === "^" ? ovij(n.a, p + 1) : ovij(n.a, p);
      const b = n.k === "^" ? ovij(n.b, p) : ovij(n.b, p + 1);
      return `${a}${n.k === "*" ? "*" : n.k}${b}`;
    }
    default:
      throw new Error("vozlišče");
  }
}
function ovij(n, p) {
  const s = vBesedilo(n);
  const q = PREDNOST[n.k] ?? (n.k === "neg" ? 3 : 9);
  return q < p ? `(${s})` : s;
}
const zamenjajV = (n, f) => {
  const z = f(n);
  if (z !== undefined) return z;
  const o = { ...n };
  for (const k of ["a", "b"]) if (n[k]) o[k] = zamenjajV(n[k], f);
  if (n.args) o.args = n.args.map((x) => zamenjajV(x, f));
  if (n.terms) o.terms = n.terms.map((x) => zamenjajV(x, f));
  return o;
};
function obhodi(n, f) {
  if (!n || typeof n !== "object") return;
  f(n);
  for (const k of ["a", "b"]) if (n[k]) obhodi(n[k], f);
  for (const x of n.args || []) obhodi(x, f);
  for (const x of n.terms || []) obhodi(x, f);
}
const imaNeznanko = (n, v) => {
  let da = false;
  obhodi(n, (m) => {
    if (m.k === "var" && m.name === v) da = true;
  });
  return da;
};
const celo = (n) => {
  const m = n?.k === "grp" ? celo(n.a) : n;
  return m?.k === "num" && Number.isInteger(m.v) && m.v >= 0 ? m.v : null;
};
const pozitivno = (n) => {
  const q = tryPoly(n);
  return q && q.isConst() && q.constValue().sign > 0 ? q.constValue() : null;
};

// u + w·√c → TeX
export function surdTex(s) {
  if (s.rational) return s.u.tex();
  const w = s.w.abs();
  const rad = `\\sqrt{${s.c}}`;
  const wt = w.int ? `${w.n === 1n ? "" : w.n}${rad}` : `\\frac{${w.n === 1n ? "" : w.n}${rad}}{${w.d}}`;
  if (s.u.zero) return `${s.w.sign < 0 ? "-" : ""}${wt}`;
  return `${s.u.tex()} ${s.w.sign < 0 ? "-" : "+"} ${wt}`;
}
const stevTex = (x) => (Number.isInteger(x) ? String(x) : approxTex(x, 4));
const vrednostTex = (x) => (Number.isInteger(x) || Math.abs(x * 1e4 - Math.round(x * 1e4)) < 1e-7 ? `= ${stevTex(Math.round(x * 1e4) / 1e4)}` : `\\approx ${approxTex(x, 4)}`);
const resitveTex = (v, xs) => (xs.length ? xs.map((x, i) => `${v}${xs.length > 1 ? `_{${i + 1}}` : ""} = ${surdTex(x)}`).join(",\\quad ") : `${v} \\in \\emptyset`);
const priblizkiTex = (v, xs) => (xs.some((x) => !x.rational || !x.u.int) ? xs.map((x, i) => `${v}${xs.length > 1 ? `_{${i + 1}}` : ""} \\approx ${approxTex(x.num(), 4)}`).join(",\\quad ") : null);
const koraki = (r) => (r?.ok ? r.methods[0].steps : []);

// ---------------------------------------------------------------------------
// 1. Neznanka z indeksom (»V_1^2 = 4«, AUDIT-183): rešimo s svežo črko in ime vrnemo v izpis.

function potIndeks(t, opts) {
  const info = analyze(t);
  if (info.type !== "equation" || !/_/.test(info.v || "")) return null;
  // »a_{10} = 21«, »x_1 = 1,5«: zapis je že podatek, ne enačba za reševanje
  if (/^[^=]*=[^=]*$/.test(t) && !imaNeznanko(info.ast.terms[0], info.v) !== !imaNeznanko(info.ast.terms[1], info.v) && [info.ast.terms[0], info.ast.terms[1]].some((x) => (x.k === "var" && x.name === info.v))) return null;
  const p = preimenujIndeks(info.v, [t]);
  if (!p) return null;
  const a = analyze(p.besedila[0]);
  if (a.type !== "equation" || a.v !== p.crka) return null;
  const r = solve(p.besedila[0], opts);
  if (!r.ok) return null;
  const [o, i] = info.v.split("_");
  const ime = `${o}_{${i}}`;
  const re = new RegExp(`(?<![\\\\A-Za-z])${p.crka}(?:_\\{\\d+(?:,\\d+)*\\})?(?![A-Za-z])`, "g");
  const nazaj = (x, kljuc) => {
    if (typeof x === "string") return kljuc === "k" ? x : x.replace(re, ime);
    if (Array.isArray(x)) return x.map((y) => nazaj(y, kljuc));
    if (x && typeof x === "object" && !(x instanceof Q) && !(x instanceof Surd)) {
      const out = {};
      for (const [k, y] of Object.entries(x)) out[k] = ["kind", "type", "goal", "goals", "id", "status", "reason", "graph"].includes(k) ? y : nazaj(y, k);
      return out;
    }
    return x;
  };
  const out = nazaj(r);
  // graf je v x: z drugo črko ga ne rišemo
  if (p.crka !== "x") out.graph = null;
  return out;
}

// ---------------------------------------------------------------------------
// 2. Račun s kombinatoriko, logaritmi in koreni: točne vrednosti vstavimo, preostanek izračuna osnovni reševalnik.

const fakt = (n) => {
  let f = 1n;
  for (let i = 2n; i <= BigInt(n); i++) f *= i;
  return f;
};
// log_b(a) = k, ko je a = b^k (b, a pozitivna ulomka, k celo); sicer null
function tocenLog(a, b) {
  if (b.eq(Q.ONE)) return null;
  for (let k = -64; k <= 64; k++) if (b.pow(k).eq(a)) return k;
  return null;
}
function potRacun(t, opts) {
  const s = kombinatorika(t);
  if (analyze(s).type !== "arith") return null;
  const ast = parse(prep(s));
  const st = [];
  const novo = zamenjajV(ast, (n) => {
    if (n.k === "call" && (n.f === "nCr" || n.f === "nPr") && n.args.length === 2) {
      const [a, b] = n.args.map(celo);
      if (a === null || b === null || b > a || a > 1000) return undefined;
      const v = n.f === "nCr" ? fakt(a) / (fakt(b) * fakt(a - b)) : fakt(a) / fakt(a - b);
      if (v > BigInt(Number.MAX_SAFE_INTEGER)) return undefined;
      st.push(n.f === "nCr" ? step(T("scan.s.comb"), `\\binom{${a}}{${b}} = \\frac{${a}!}{${b}! \\cdot ${a - b}!} = ${v}`, { why: T("scan.w.comb") }) : step(T("scan.s.perm"), `V_{${a}}^{${b}} = \\frac{${a}!}{${a - b}!} = ${v}`, { why: T("scan.w.perm") }));
      return { k: "num", v: Number(v) };
    }
    if (n.k === "call" && (n.f === "logb" || n.f === "log" || n.f === "lg") && n.args.length === (n.f === "logb" ? 2 : 1)) {
      const a = pozitivno(n.args[0]);
      const b = n.f === "logb" ? pozitivno(n.args[1]) : new Q(10n);
      if (!a || !b) return undefined;
      const k = tocenLog(a, b);
      if (k === null) return undefined;
      st.push(step(T("scan.s.log"), `\\log_{${b.tex()}} ${a.tex()} = ${k}`, { why: T("scan.w.log", { b: b.tex(), a: a.tex(), k: String(k) }) }));
      return { k: "num", v: k };
    }
    if (n.k === "call" && n.f === "sqrt" && n.args.length === 1) {
      const a = celo(n.args[0]);
      if (a === null) return undefined;
      const r = Math.round(Math.sqrt(a));
      if (r * r !== a) return undefined;
      st.push(step(T("scan.s.sqrt"), `\\sqrt{${a}} = ${r}`, { why: T("scan.w.sqrt", { a: String(a), r: String(r) }) }));
      return { k: "num", v: r };
    }
    if (n.k === "fact") {
      const a = celo(n.a);
      if (a === null || a > 20) return undefined;
      const v = fakt(a);
      st.push(step(T("scan.s.fact"), `${a}! = ${a < 2 ? "" : `${Array.from({ length: a }, (_, i) => i + 1).join(" \\cdot ")} = `}${v}`, { why: T("scan.w.fact") }));
      return { k: "num", v: Number(v) };
    }
    return undefined;
  });
  if (!st.length) return null;
  const s2 = vBesedilo(novo);
  if (!blizu(compile(ast)({}), compile(parse(s2))({}))) return null;
  const r = osnova(s2, opts);
  if (!r.ok || r.type !== "arith" || r.status !== "verified") return null;
  const zgolj = /^\d+$/.test(s2.trim());
  return izid({ ...r, problemTex: tex(parseTask(s)), methods: [{ id: "order", steps: [...st, ...(zgolj ? [] : koraki(r))] }], evidence: r.evidence });
}

// ---------------------------------------------------------------------------
// 3. Koreni v računu (√50 = 5√2, √8 + √18 = 5√2): točna vrednost u + w√c.

function potKoren(t) {
  if (analyze(t).type !== "arith") return null;
  const ast = parse(prep(t));
  let koreni = 0;
  let drugo = false;
  obhodi(ast, (n) => {
    if (n.k === "call") n.f === "sqrt" ? koreni++ : (drugo = true);
    if (n.k === "const" || n.k === "deg" || n.k === "fact") drugo = true;
  });
  if (!koreni || drugo) return null;
  const s = surdOf(ast);
  if (!s || !blizu(s.num(), compile(ast)({}))) return null;
  const st = [];
  obhodi(ast, (n) => {
    const a = n.k === "call" && n.f === "sqrt" ? celo(n.args[0]) : null;
    if (a === null) return;
    const { k, r } = squareFree(BigInt(a));
    if (k > 1n && r > 1n) st.push(step(T("scan.s.surd"), `\\sqrt{${a}} = \\sqrt{${k * k} \\cdot ${r}} = ${k}\\sqrt{${r}}`, { why: T("scan.w.surd") }));
  });
  const ans = surdTex(s);
  st.push(step(T("scan.s.value"), ans));
  return izid({ kind: "arith", problemTex: tex(parseTask(t)), answer: { tex: ans, approx: s.rational ? null : `\\approx ${approxTex(s.num(), 4)}` }, methods: [{ id: "order", steps: st }], evidence: { holds: true, how: "exact", complete: "na" } });
}

// ---------------------------------------------------------------------------
// 4. Funkcija s predpisom (»f(x) = x·e^x«): rešimo predpis (odvod, poenostavitev …).

function potFunkcija(t, opts) {
  const m = /^\s*([a-zA-Z])\s*\(\s*([a-z])\s*\)\s*=\s*([^=<>≤≥]+)$/.exec(t);
  if (!m || !new RegExp(`(?<![A-Za-z])${m[2]}(?![A-Za-z])`).test(m[3])) return null;
  // rekurzija (»f(x) = f(x − 1) + 2«, »a(n) = a(n−1) + 3«): ime funkcije na desni ni zmnožek
  if (new RegExp(`(?<![A-Za-z])${m[1]}(?![A-Za-z])`).test(m[3])) return null;
  // druga črka pred oklepajem (»F(x) + 1«, »M(H2O)·x«) ni zmnožek, če ni znana funkcija
  for (const k of m[3].matchAll(/([A-Za-z]+)\s*\(/g)) if (!/^(sin|cos|tan|tg|cot|ctg|ln|log|lg|exp|sqrt|abs|arcsin|arccos|arctan|arctg|sinh|cosh|tanh)$/.test(k[1])) return null;
  const info = analyze(m[3]);
  if (info.v && info.v !== m[2]) return null;
  const r = solve(m[3], opts);
  if (!r.ok) return null;
  const ime = (s) => (typeof s === "string" && m[1] !== "f" ? s.replace(/(?<![A-Za-z])f'\(/g, `${m[1]}'(`) : s);
  const pt = /^\s*[a-zA-Z]\([a-z]\)\s*=/.test(r.problemTex) ? r.problemTex.replace(/^\s*[a-zA-Z]\(/, `${m[1]}(`) : `${m[1]}(${m[2]}) = ${r.problemTex}`;
  return { ...r, problemTex: pt, answer: { ...r.answer, tex: ime(r.answer.tex) } };
}

// ---------------------------------------------------------------------------
// 5. Korenska (√A = R) in absolutna enačba (|A| = R): A in R sta polinoma ene neznanke.
// √A = R ⇔ A = R² in R ≥ 0; |A| = R ⇔ (A = R ali A = −R) in R ≥ 0. Kandidate dobimo točno (exactRoots, stopnja ≤ 2 po
// izpostavitvi), pogoj R ≥ 0 preverimo točno (Surd), vsako odločitev še numerično na prvotni enačbi.

function potKorenAbs(t, opts) {
  const info = analyze(t);
  if (info.type !== "equation" || info.ast.terms.length !== 2 || info.ast.ops[0] !== "=") return null;
  const v = info.v;
  const ast = parse(prep(t));
  const [L, D] = ast.terms;
  const vozli = [];
  for (const s of [L, D]) obhodi(s, (n) => n.k === "call" && (n.f === "sqrt" || n.f === "abs") && n.args.length === 1 && imaNeznanko(n.args[0], v) && vozli.push(n));
  if (vozli.length !== 1) return null;
  const nod = vozli[0];
  const A = tryPoly(nod.args[0]);
  if (!A || A.vars().some((x) => x !== v) || A.degree(v) > 2) return null;
  const W = ["W", "Z", "Y", "K"].find((c) => !t.includes(c));
  if (!W) return null;
  const F = tryPoly(zamenjajV({ k: "-", a: L, b: D }, (n) => (n === nod ? { k: "var", name: W } : undefined)));
  if (!F || F.vars().some((x) => x !== v && x !== W)) return null;
  let c = null;
  const ostalo = [];
  for (const { m, c: k } of F.terms()) {
    if (m[W] === 1 && Object.keys(m).length === 1) c = k;
    else if (m[W]) return null;
    else ostalo.push({ m, c: k });
  }
  if (!c || c.zero) return null;
  const R = new P(ostalo).scale(c.neg().inv()); // c·W + ostalo = 0 → W = −ostalo / c
  const koren = nod.f === "sqrt";
  const At = A.tex();
  const Rt = R.tex();
  const Rcs = R.coeffs(v);
  const st = [step(T(koren ? "scan.s.isolateRoot" : "scan.s.isolateAbs"), koren ? `\\sqrt{${At}} = ${Rt}` : `\\left|${At}\\right| = ${Rt}`)];
  if (!R.isConst()) st.push(step(T("scan.s.rootCond", { v }), `${Rt} \\ge 0`, { why: T(koren ? "scan.w.rootCond" : "scan.w.absCond") }));
  let kandidati;
  if (R.isConst() && R.constValue().sign < 0) {
    st.push(step(T("scan.s.negRhs"), `${Rt} < 0`, { why: T(koren ? "scan.w.rootCond" : "scan.w.absCond") }));
    kandidati = [];
  } else if (koren) {
    const R2 = R.mul(R);
    const en = A.sub(R2);
    if (en.zero) return null;
    st.push(step(T("scan.s.squareBoth"), `${At} = ${R.isConst() ? R2.tex() : `\\left(${Rt}\\right)^{2}`}`, { why: T("scan.w.squareBoth") }));
    const r = osnova(`${A.text()} = ${R2.text()}`, { goal: "solve" });
    st.push(...koraki(r).filter((s) => s.title?.k !== "scan.s.check"));
    kandidati = exactRoots(en.coeffs(v));
  } else {
    const e1 = A.sub(R);
    const e2 = A.add(R);
    if (e1.zero || e2.zero) return null;
    st.push(step(T("scan.s.absCases"), `${At} = ${Rt} \\quad \\lor \\quad ${At} = ${R.scale(Q.of(-1)).tex()}`, { why: T("scan.w.absCases") }));
    const k1 = exactRoots(e1.coeffs(v));
    const k2 = exactRoots(e2.coeffs(v));
    kandidati = k1 && k2 ? [...k1, ...k2] : null;
    if (kandidati) st.push(step(T("scan.s.candidates"), resitveTex(v, sortS(kandidati))));
  }
  if (!kandidati) return null;
  kandidati = sortS(kandidati);
  const fL = compile(L);
  const fD = compile(D);
  const ostanejo = [];
  for (const x of kandidati) {
    const dobra = evalCs(Rcs, x).sign >= 0;
    const l = fL({ [v]: x.num() });
    const d = fD({ [v]: x.num() });
    if (dobra !== blizu(l, d)) return null; // točna in numerična presoja se ne ujemata: ne sodimo
    const xt = surdTex(x);
    // točno: pri kandidatu je √A = |R| (oz. |A| = |R|), zato sta strani enaki natanko, ko je R ≥ 0
    const rv = surdTex(evalCs(Rcs, x));
    st.push(dobra ? step(T("scan.s.rootTry", { v, r: xt }), `${v} = ${xt}:\\quad ${koren ? `\\sqrt{${At}}` : `\\left|${At}\\right|`} = ${Rt === rv ? "" : `${Rt} = `}${rv} \\;\\checkmark`, { why: T("scan.w.rootTry") }) : step(T("scan.s.extraneous", { v, r: xt }), `${v} = ${xt}:\\quad ${Rt} = ${rv} < 0`, { why: T(koren ? "scan.w.extraneous" : "scan.w.absExtraneous") }));
    if (dobra) ostanejo.push(x);
  }
  const ans = resitveTex(v, ostanejo);
  st.push(step(T("scan.s.solutions"), ans));
  const [lt, dt] = t.split("=");
  return izid({
    kind: koren ? "root-eq" : "abs-eq",
    problemTex: tex(info.ast),
    answer: { tex: ans, approx: priblizkiTex(v, ostanejo), ...(ostanejo.length ? {} : { key: "scan.a.none" }) },
    methods: [{ id: "balance", steps: st }],
    graph: v === "x" ? { exprs: [`y=${prep(lt).trim()}`, `y=${prep(dt).trim()}`], xs: ostanejo.map((x) => x.num()) } : null,
    evidence: EXACT,
  });
}
function sortS(xs) {
  const out = [];
  for (const x of xs) if (!out.some((y) => y.sub(x).sign === 0)) out.push(x);
  return out.sort((a, b) => a.sub(b).sign);
}

// ---------------------------------------------------------------------------
// 6. Eksponentna enačba z isto osnovo (2^x = 8, 3^(x+1) = 27, 4^x = 2^(x+3)): vsako stran zapišemo kot g^E (g > 0, g ≠ 1);
// g^E1 = g^E2 ⇔ E1 = E2. Enačbo eksponentov reši osnovni reševalnik.

// celo število n ≥ 2 kot g^e z najmanjšim g
function koren(n) {
  for (let e = 40; e >= 2; e--) {
    const g = Math.round(n ** (1 / e));
    for (const h of [g - 1, g, g + 1]) if (h >= 2 && BigInt(h) ** BigInt(e) === BigInt(n)) return { g: h, e };
  }
  return { g: n, e: 1 };
}
// pozitiven ulomek q kot g^k (k celo); null, če ne gre
function kotPotenca(q, g) {
  for (let k = -64; k <= 64; k++) if (new Q(BigInt(g)).pow(k).eq(q)) return k;
  return null;
}
function potEksponentna(t, opts) {
  const info = analyze(t);
  if (info.type !== "equation" || info.ast.terms.length !== 2 || info.ast.ops[0] !== "=") return null;
  const v = info.v;
  const ast = parse(prep(t));
  const strani = ast.terms.map((s) => {
    const n = s.k === "grp" ? s.a : s;
    if (n.k === "^" && !imaNeznanko(n.a, v) && imaNeznanko(n.b, v)) {
      const b = pozitivno(n.a);
      const e = tryPoly(n.b);
      return b && e && !b.eq(Q.ONE) && e.vars().every((x) => x === v) ? { b, e, bt: tex(n.a) } : null;
    }
    const q = pozitivno(n);
    return q ? { b: q, e: P.num(Q.ONE), stevilo: true } : null;
  });
  if (strani.some((s) => !s) || strani.every((s) => s.stevilo)) return null;
  // skupna osnova: najmanjša g, katere potenca je števec (ali imenovalec) osnove
  const prva = strani.find((s) => !s.stevilo).b;
  const cel = prva.d === 1n ? prva.n : prva.n === 1n ? prva.d : null;
  if (cel === null || cel > 10n ** 12n) return null;
  const { g } = koren(Number(cel));
  const ks = strani.map((s) => kotPotenca(s.b, g));
  if (ks.some((k) => k === null || k === 0)) return null;
  const E = strani.map((s, i) => s.e.scale(new Q(BigInt(ks[i]))));
  const zapis = (i) => `${g}^{${E[i].tex()}}`;
  const st = [step(T("scan.s.sameBase", { g: String(g) }), `${zapis(0)} = ${zapis(1)}`, { why: T("scan.w.sameBase") }), step(T("scan.s.equalExp"), `${E[0].tex()} = ${E[1].tex()}`, { why: T("scan.w.equalExp") })];
  const en = E[0].sub(E[1]);
  if (en.zero || en.degree(v) > 2) return null;
  const r = osnova(`${E[0].text()} = ${E[1].text()}`, { goal: "solve" });
  if (!r.ok) return null;
  const xs = exactRoots(en.coeffs(v));
  if (!xs) return null;
  const f = ast.terms.map((s) => compile(s));
  if (!xs.every((x) => blizu(f[0]({ [v]: x.num() }), f[1]({ [v]: x.num() })))) return null;
  const ans = resitveTex(v, xs);
  return izid({
    kind: "exp-eq",
    problemTex: tex(info.ast),
    answer: { tex: ans, approx: priblizkiTex(v, xs), ...(xs.length ? {} : { key: "scan.a.none" }) },
    methods: [{ id: "balance", steps: [...st, ...koraki(r)] }],
    graph: null,
    evidence: EXACT,
  });
}

// ---------------------------------------------------------------------------
// 7. Logaritemska enačba log_b(A) = k (b > 0, b ≠ 1, k celo, A polinom): po definiciji A = b^k > 0, zato je vsaka rešitev
// te enačbe v definicijskem območju.

function potLogaritemska(t, opts) {
  const info = analyze(t);
  if (info.type !== "equation" || info.ast.terms.length !== 2 || info.ast.ops[0] !== "=") return null;
  const v = info.v;
  const ast = parse(prep(t));
  let [Ln, Dn] = ast.terms.map((s) => (s.k === "grp" ? s.a : s));
  if (!(Ln.k === "call" && imaNeznanko(Ln, v))) [Ln, Dn] = [Dn, Ln];
  if (Ln.k !== "call" || !["logb", "log", "lg"].includes(Ln.f) || imaNeznanko(Dn, v)) return null;
  const b = Ln.f === "logb" ? pozitivno(Ln.args[1]) : new Q(10n);
  const k = tryPoly(Dn);
  const A = tryPoly(Ln.args[0]);
  if (!b || b.eq(Q.ONE) || !k?.isConst() || !k.constValue().int || !A || A.vars().some((x) => x !== v)) return null;
  const kv = Number(k.constValue().n);
  if (Math.abs(kv) > 30) return null;
  const desno = b.pow(kv);
  const en = A.sub(P.num(desno));
  if (en.zero || en.degree(v) > 2) return null;
  const st = [step(T("scan.s.logDef"), `${A.tex()} = ${b.tex()}^{${kv}} = ${desno.tex()}`, { why: T("scan.w.logDef") })];
  const r = osnova(`${A.text()} = ${desno.n}${desno.d === 1n ? "" : `/${desno.d}`}`, { goal: "solve" });
  if (!r.ok) return null;
  const xs = exactRoots(en.coeffs(v));
  if (!xs) return null;
  const f = ast.terms.map((s) => compile(s));
  if (!xs.every((x) => blizu(f[0]({ [v]: x.num() }), f[1]({ [v]: x.num() })))) return null;
  const ans = resitveTex(v, xs);
  return izid({
    kind: "log-eq",
    problemTex: tex(info.ast),
    answer: { tex: ans, approx: priblizkiTex(v, xs), ...(xs.length ? {} : { key: "scan.a.none" }) },
    methods: [{ id: "balance", steps: [...st, ...koraki(r).filter((s) => s.title?.k !== "scan.s.check")] }],
    graph: null,
    evidence: EXACT,
  });
}

// ---------------------------------------------------------------------------
// 8. Določeni integral polinoma: nedoločeni integral (točni ulomki) in Newton–Leibnizova formula.

function potIntegral(t) {
  const m = parseIntegral(t);
  if (!m) return null;
  const f = tryPoly(parse(prep(m.f)));
  if (!f || f.vars().some((x) => x !== m.x)) return null;
  const F = new P(f.terms().map(({ m: mm, c }) => ({ m: { [m.x]: (mm[m.x] || 0) + 1 }, c: c.div(new Q(BigInt((mm[m.x] || 0) + 1))) })));
  // preizkus: odvod F je f (točno, po koeficientih)
  const odvod = new P(F.terms().map(({ m: mm, c }) => ({ m: mm[m.x] > 1 ? { [m.x]: mm[m.x] - 1 } : {}, c: c.mul(new Q(BigInt(mm[m.x] || 0))) })));
  if (!odvod.eq(f)) return null;
  const ft = f.terms().length > 1 ? `\\left(${f.tex()}\\right)` : f.tex();
  if (m.a === undefined) {
    const ans = `${F.tex()} + C`;
    return izid({
      kind: "integral",
      type: "integral",
      goal: "evaluate",
      goals: ["evaluate"],
      problemTex: `\\int ${ft}\\,d${m.x}`,
      answer: { tex: ans },
      methods: [{ id: "rules", steps: [step(T("scan.s.antider"), `\\int ${ft}\\,d${m.x} = ${ans}`, { why: T("scan.w.antider") }), step(T("scan.s.antiderCheck"), `\\left(${F.tex()}\\right)' = ${f.tex()}`, { why: T("scan.w.antiderCheck") })] }],
      evidence: { holds: true, how: "exact", complete: "na" },
    });
  }
  const a = tryPoly(parse(prep(m.a)));
  const b = tryPoly(parse(prep(m.b)));
  if (!a?.isConst() || !b?.isConst()) return null;
  const [qa, qb] = [a.constValue(), b.constValue()];
  const val = F.evalQ({ [m.x]: qb }).sub(F.evalQ({ [m.x]: qa }));
  // numerično: Simpsonova formula je za polinom stopnje ≤ 3 točna; sicer sestavljena z 2000 deli
  const g = compile(parse(prep(m.f)));
  const n = 2000;
  const h = (qb.num() - qa.num()) / n;
  let s = g({ [m.x]: qa.num() }) + g({ [m.x]: qb.num() });
  for (let i = 1; i < n; i++) s += (i % 2 ? 4 : 2) * g({ [m.x]: qa.num() + i * h });
  if (!(Math.abs((s * h) / 3 - val.num()) <= 1e-7 * Math.max(1, Math.abs(val.num())))) return null;
  const Ft = F.tex();
  const st = [
    step(T("scan.s.antider"), `\\int ${ft}\\,d${m.x} = ${Ft} + C`, { why: T("scan.w.antider") }),
    step(T("scan.s.newtonLeibniz"), `\\left.${Ft}\\right|_{${qa.tex()}}^{${qb.tex()}} = ${F.evalQ({ [m.x]: qb }).tex()} - ${wrap(F.evalQ({ [m.x]: qa }))} = ${val.tex()}`, { why: T("scan.w.newtonLeibniz") }),
  ];
  return izid({
    kind: "integral",
    type: "integral",
    goal: "evaluate",
    goals: ["evaluate"],
    problemTex: `\\int_{${qa.tex()}}^{${qb.tex()}} ${ft}\\,d${m.x}`,
    answer: { tex: val.tex(), approx: val.int ? null : `\\approx ${approxTex(val.num(), 4)}` },
    methods: [{ id: "rules", steps: st }],
    evidence: { holds: true, how: "exact", complete: "na" },
  });
}
const wrap = (q) => (q.sign < 0 ? `\\left(${q.tex()}\\right)` : q.tex());

// ---------------------------------------------------------------------------
// 9. Krajšanje racionalnega izraza (x² − 1)/(x − 1) = x + 1 za x ≠ 1: delimo z največjim skupnim deliteljem.

function potKrajsanje(t, opts) {
  if (opts.goal && opts.goal !== "simplify") return null;
  const info = analyze(t);
  if (info.type !== "func" || !info.v) return null;
  const n = parse(prep(t));
  const u = n.k === "grp" ? n.a : n;
  if (u.k !== "/") return null;
  const v = info.v;
  const S = tryPoly(u.a);
  const I = tryPoly(u.b);
  if (!S || !I || [...S.vars(), ...I.vars()].some((x) => x !== v) || I.isConst()) return null;
  const g = polyGcd([S.coeffs(v), I.coeffs(v)]);
  if (!g || g.length < 2) return null;
  const G = new P(g.map((c, k) => ({ m: k ? { [v]: k } : {}, c })));
  const deli = (A) => {
    // A / G točno (polinomsko deljenje po koeficientih)
    const a = A.coeffs(v).slice();
    const q = new Array(Math.max(1, a.length - g.length + 1)).fill(Q.ZERO);
    for (let i = a.length - 1; i >= g.length - 1; i--) {
      const f = a[i].div(g[g.length - 1]);
      q[i - g.length + 1] = f;
      for (let j = 0; j < g.length; j++) a[i - g.length + 1 + j] = a[i - g.length + 1 + j].sub(f.mul(g[j]));
    }
    if (a.some((c) => !c.zero)) return null;
    return new P(q.map((c, k) => ({ m: k ? { [v]: k } : {}, c })));
  };
  let S2 = deli(S);
  let I2 = deli(I);
  if (!S2 || !I2) return null;
  const pogoj = exactRoots(I.coeffs(v));
  if (!pogoj) return null;
  // ulomek brez skupnega številskega faktorja in s pozitivnim vodilnim koeficientom imenovalca
  if (!I2.isConst()) {
    const den = new Q(S2.denLcm() * I2.denLcm());
    let [s3, i3] = [S2.scale(den), I2.scale(den)];
    const ng = (p) => p.numGcd();
    const g0 = new Q(gcdBig(ng(s3), ng(i3)) || 1n);
    [s3, i3] = [s3.scale(g0.inv()), i3.scale(g0.inv())];
    const vod = i3.coeffs(v).at(-1);
    if (vod.sign < 0) [s3, i3] = [s3.scale(Q.of(-1)), i3.scale(Q.of(-1))];
    [S2, I2] = [s3, i3];
  }
  const rez = I2.isConst() ? S2.scale(I2.constValue().inv()) : null;
  const rezTex = rez ? rez.tex() : `\\frac{${S2.tex()}}{${I2.tex()}}`;
  const pogTex = pogoj.length ? `,\\quad ${pogoj.map((x) => `${v} \\ne ${surdTex(x)}`).join(",\\ ")}` : "";
  // numerično v naključnih točkah, kjer imenovalec ni 0
  const f = compile(n);
  const h = rez ? (x) => rez.eval({ [v]: x }) : (x) => S2.eval({ [v]: x }) / I2.eval({ [v]: x });
  for (const x of [0.37, -1.83, 2.71, 5.13, -4.29]) if (fin(f({ [v]: x })) && !blizu(f({ [v]: x }), h(x))) return null;
  const st = [step(T("scan.s.factorFrac"), `\\frac{${G.tex()} \\cdot \\left(${S2.tex()}\\right)}{${G.tex()} \\cdot \\left(${I2.tex()}\\right)}`, { why: T("scan.w.factorFrac") }), step(T("scan.s.cancel"), `${rezTex}${pogTex}`, { why: T("scan.w.cancel") })];
  return izid({
    kind: "simplify",
    problemTex: tex(parseTask(t)),
    answer: { tex: `${rezTex}${pogTex}` },
    methods: [{ id: "simplify", steps: st }],
    evidence: { holds: true, how: "exact", complete: "na" },
  });
}

function gcdBig(a, b) {
  [a, b] = [a < 0n ? -a : a, b < 0n ? -b : b];
  while (b) [a, b] = [b, a % b];
  return a;
}

const POTI = [potIndeks, potRacun, potKoren, potFunkcija, potKorenAbs, potEksponentna, potLogaritemska, potIntegral, potKrajsanje];
