#!/usr/bin/env node
// Diferencialni preizkus enotne matematične semantike (docs/preverjanje/enotna-semantika.md, brief j 17. 12. 2026,
// točka 5): vsak primer iz test/fixtures/semantika/primeri.json pošlje skozi vsako izvedbo, ki računa ali sodi
// matematiko, rezultat poenoti (točno število / nedefinirano / množica rešitev / sodba) in ga primerja s
// specifikacijo in z drugimi izvedbami.
//
//   node scripts/preverjanje/semantika-diff.mjs [--json izhod.json] [--md izhod.md] [--brez-sympy] [--samo SEM-001,SEM-002]
//
// Izvedbe (vstopne točke, ki jih kličemo; nobene ne spreminjamo):
//   kalkulator      public/graph/scisolve.js analyze(besedilo, okolje)  (znanstveni kalkulator, ℝ; z »i« sam preklopi v ℂ)
//   kalkulator-c    public/graph/toolscore.js evalComplex(besedilo)      (kompleksni račun kalkulatorja)
//   graf            public/graph/model.js buildModel (math.js parse/compile) z definicijo »q = …« in spremenljivkami grafa;
//                   pri prenosu public/graph/v-graf.js graphPlan → buildModel
//   skener          public/scan/resi.js solve(besedilo) (zaslon Skeniraj; najprej solvecore.js solve)
//   skener-sodba    public/scan/verify.js verifyAi(naloga, { kind, value | solutions })
//   sympy           server/cas.js casCheck("value" | "solve", …) → server/cas/worker.py
//   vadnica         server/practice/check.js checkAnswer(answer, vnos, { convert, text, math }) (strežnik in splet brez povezave)
//   vadnica-telefon isti checkAnswer brez možnosti math (mobile/src/lib/offline.ts)
//   preveri-se      public/preveri-se.js parseAnswerLine + checkNumber
//   klepet          kot server/jedro/app (server/app.js): naloga v prvem sporočilu, trditev »Dobil sem …« v poznejšem;
//                   isClaim, presolve/taskCloser za firstPre, najprej server/sodba-koraka.js stepVerdict, nato
//                   server/preverjanje/sodba-klepeta.js sodbaKlepeta({ isFirst: false, claimAsked: true, … })
//   klepet-prvo     sodbaKlepeta({ isFirst: true, claimAsked: false }) (naloga in odgovor v prvem sporočilu, AUDIT-119)
//   jedro           server/preverjanje/jedro/vrednosti.js primerjajVrednost, server/preverjanje/jedro-vr.js sodbaJedra
import { readFileSync, writeFileSync, mkdirSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";

const ROOT = join(dirname(fileURLToPath(import.meta.url)), "..", "..");
export const PRIMERI = join(ROOT, "test", "fixtures", "semantika", "primeri.json");
const uvozi = (p) => import(pathToFileURL(join(ROOT, p)).href);

// ---------------------------------------------------------------------------------------------------------------------
// Referenčni izračun pričakovanih vrednosti (neodvisen od kode aplikacije): kompleksna števila [re, im] v plavajoči
// vejici in, kjer gre, točni racionalni ulomki (BigInt) za primerjavo tik ob polu (1000 + 10^(−30) ≠ 1000).

const C = {
  add: (a, b) => [a[0] + b[0], a[1] + b[1]],
  sub: (a, b) => [a[0] - b[0], a[1] - b[1]],
  mul: (a, b) => [a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0]],
  div: (a, b) => {
    const d = b[0] * b[0] + b[1] * b[1];
    if (d === 0) throw new Error("deljenje z 0");
    return [(a[0] * b[0] + a[1] * b[1]) / d, (a[1] * b[0] - a[0] * b[1]) / d];
  },
  exp: (a) => [Math.exp(a[0]) * Math.cos(a[1]), Math.exp(a[0]) * Math.sin(a[1])],
  ln: (a) => [Math.log(Math.hypot(a[0], a[1])), Math.atan2(a[1], a[0])],
};
function cpow(a, b) {
  if (b[1] === 0 && Number.isInteger(b[0])) {
    if (a[0] === 0 && a[1] === 0 && b[0] < 0) throw new Error("0 na negativno");
    let n = Math.abs(b[0]);
    let r = [1, 0];
    let x = a;
    while (n > 0) {
      if (n % 2) r = C.mul(r, x);
      x = C.mul(x, x);
      n = Math.floor(n / 2);
    }
    return b[0] < 0 ? C.div([1, 0], r) : r;
  }
  if (a[1] === 0 && b[1] === 0 && a[0] > 0) return [a[0] ** b[0], 0];
  if (a[0] === 0 && a[1] === 0) return [0, 0];
  return C.exp(C.mul(b, C.ln(a)));
}
const real = (f) => (a) => {
  if (Math.abs(a[1]) > 1e-12) throw new Error("kompleksen argument");
  const v = f(a[0]);
  if (Number.isNaN(v)) throw new Error("zunaj definicijskega območja");
  return [v, 0];
};
const FN = {
  sin: real(Math.sin),
  cos: real(Math.cos),
  tan: real(Math.tan),
  arcsin: real(Math.asin),
  arccos: real(Math.acos),
  arctan: real(Math.atan),
  arccot: real((x) => Math.PI / 2 - Math.atan(x)),
  ln: real(Math.log),
  sqrt: (a) => (a[1] === 0 && a[0] >= 0 ? [Math.sqrt(a[0]), 0] : cpow(a, [0.5, 0])),
  cbrt: real(Math.cbrt),
};

/** Besedilo → drevo. Števila z vejico ali piko, %, π, i, e, k (celoštevilski parameter), √, ∛, implicitno množenje. */
export function razcleni(src) {
  const s = String(src)
    .replace(/[−–]/g, "-")
    .replace(/[·×⋅]/g, "*")
    .replace(/\s+/g, "");
  let i = 0;
  const peek = () => s[i];
  const num = () => {
    const m = /^(\d+(?:[.,]\d+)?|[.,]\d+)/.exec(s.slice(i));
    i += m[0].length;
    return { k: "num", v: m[0].replace(",", ".") };
  };
  const atom = () => {
    const c = peek();
    if (c === undefined) throw new Error("nepričakovan konec");
    if (/[\d.,]/.test(c)) return num();
    if (c === "(") {
      i++;
      const e = expr();
      if (s[i] !== ")") throw new Error("manjka )");
      i++;
      return e;
    }
    if (c === "√" || c === "∛") {
      i++;
      return { k: "fn", f: c === "√" ? "sqrt" : "cbrt", a: power() };
    }
    if (c === "π") return i++, { k: "c", v: [Math.PI, 0], name: "π" };
    const m = /^[a-z]+/.exec(s.slice(i));
    if (!m) throw new Error(`znak ${c}`);
    const w = m[0];
    if (FN[w] && s[i + w.length] === "(") {
      i += w.length;
      return { k: "fn", f: w, a: atom() };
    }
    if (w.startsWith("pi")) return (i += 2), { k: "c", v: [Math.PI, 0], name: "π" };
    i++;
    if (w[0] === "i") return { k: "c", v: [0, 1], name: "i" };
    if (w[0] === "e") return { k: "c", v: [Math.E, 0], name: "e" };
    if (w[0] === "k") return { k: "k" };
    throw new Error(`ime ${w}`);
  };
  const postfix = () => {
    let a = atom();
    while (peek() === "%") {
      i++;
      a = { k: "/", a, b: { k: "num", v: "100" } };
    }
    return a;
  };
  const power = () => {
    const a = postfix();
    if (peek() === "^") {
      i++;
      return { k: "^", a, b: unary() };
    }
    return a;
  };
  const unary = () => {
    if (peek() === "-") return i++, { k: "neg", a: unary() };
    if (peek() === "+") return i++, unary();
    return power();
  };
  const term = () => {
    let a = unary();
    for (;;) {
      const c = peek();
      if (c === "*" || c === "/") {
        i++;
        a = { k: c, a, b: unary() };
      } else if (c !== undefined && /[\d(√∛πa-z]/.test(c)) a = { k: "*", a, b: power() };
      else return a;
    }
  };
  const expr = () => {
    let a = term();
    while (peek() === "+" || peek() === "-") {
      const op = s[i++];
      a = { k: op, a, b: term() };
    }
    return a;
  };
  const e = expr();
  if (i !== s.length) throw new Error(`ostanek ${s.slice(i)}`);
  return e;
}

export function izracunaj(node, k = 0) {
  const ev = (n) => {
    switch (n.k) {
      case "num":
        return [Number(n.v), 0];
      case "c":
        return n.v;
      case "k":
        return [k, 0];
      case "neg":
        return C.sub([0, 0], ev(n.a));
      case "+":
        return C.add(ev(n.a), ev(n.b));
      case "-":
        return C.sub(ev(n.a), ev(n.b));
      case "*":
        return C.mul(ev(n.a), ev(n.b));
      case "/":
        return C.div(ev(n.a), ev(n.b));
      case "^":
        return cpow(ev(n.a), ev(n.b));
      case "fn":
        return FN[n.f](ev(n.a));
    }
    throw new Error("vozlišče");
  };
  return ev(typeof node === "string" ? razcleni(node) : node);
}

// Točni ulomki [števec, imenovalec] (BigInt) za izraze iz števil, + − · / in celih potenc; sicer null.
const bgcd = (a, b) => {
  a = a < 0n ? -a : a;
  b = b < 0n ? -b : b;
  while (b) [a, b] = [b, a % b];
  return a;
};
const Qn = (n, d = 1n) => {
  if (d === 0n) throw new Error("deljenje z 0");
  if (d < 0n) [n, d] = [-n, -d];
  const g = bgcd(n, d) || 1n;
  return [n / g, d / g];
};
export function tocno(node) {
  try {
    const ev = (n) => {
      switch (n.k) {
        case "num": {
          const [w, f = ""] = n.v.split(".");
          return Qn(BigInt(w + f || "0"), 10n ** BigInt(f.length));
        }
        case "neg": {
          const a = ev(n.a);
          return [-a[0], a[1]];
        }
        case "+":
        case "-": {
          const a = ev(n.a);
          const b = ev(n.b);
          return Qn(a[0] * b[1] + (n.k === "+" ? 1n : -1n) * b[0] * a[1], a[1] * b[1]);
        }
        case "*": {
          const a = ev(n.a);
          const b = ev(n.b);
          return Qn(a[0] * b[0], a[1] * b[1]);
        }
        case "/": {
          const a = ev(n.a);
          const b = ev(n.b);
          return Qn(a[0] * b[1], a[1] * b[0]);
        }
        case "^": {
          const a = ev(n.a);
          const b = ev(n.b);
          if (b[1] !== 1n || b[0] > 4000n || b[0] < -4000n) throw new Error("ne");
          const e = b[0] < 0n ? -b[0] : b[0];
          const p = Qn(a[0] ** e, a[1] ** e);
          return b[0] < 0n ? Qn(p[1], p[0]) : p;
        }
      }
      throw new Error("ne");
    };
    return ev(typeof node === "string" ? razcleni(node) : node);
  } catch {
    return null;
  }
}
const imaK = (node) => JSON.stringify(node).includes('"k":"k"');

// ---------------------------------------------------------------------------------------------------------------------
// Poenoteni rezultati: { t: "stevilo", v: [re, im], q?: točen ulomek } | { t: "nedef" } | { t: "resitve", vs: [...] }
// | { t: "vsa" } | { t: "vzdrzan", zakaj } | { t: "na", zakaj } | { t: "sodba", v: "pravilno" | "napačno" | "brez sodbe" }

const DVA_PI = 2 * Math.PI;
const NED = "nedefinirano";
const stevilo = (v, q = null) => ({ t: "stevilo", v, ...(q ? { q } : {}) });
const vzdrzan = (zakaj) => ({ t: "vzdrzan", zakaj: String(zakaj).slice(0, 160) });
const na = (zakaj) => ({ t: "na", zakaj });

/** Seznam rešitev »x = a ali x = b«, »x_1 = 2, x_2 = −2«, »x = ±√2«, družine s k → [{ node }] (točke ali družine). */
export function resitveIzBesedila(text) {
  const deli = String(text)
    .replace(/\s+ali\s+|;|,\s+|\\lor|∨/g, "|")
    .split("|")
    .map((d) => d.replace(/^\s*[a-z](?:_\{?\d+\}?)?\s*=\s*/, "").trim())
    .filter(Boolean);
  const out = [];
  for (const d of deli) {
    if (d.startsWith("±")) {
      out.push(razcleni(d.slice(1)), razcleni(`-(${d.slice(1)})`));
    } else out.push(razcleni(d));
  }
  return out;
}
// točke na [0, 2π) iz družine ali točke
function naPeriodi(node) {
  if (!imaK(node)) return [izracunaj(node)];
  const out = [];
  for (let k = -60; k <= 60; k++) {
    const v = izracunaj(node, k);
    if (v[0] >= -1e-12 && v[0] < DVA_PI - 1e-9) out.push([Math.max(0, v[0]), v[1]]);
  }
  return out;
}
const blizu = (a, b, tol = 1e-12) => Math.hypot(a[0] - b[0], a[1] - b[1]) <= tol * Math.max(1, Math.hypot(b[0], b[1]));
const enakQ = (a, b) => a && b && a[0] === b[0] && a[1] === b[1];
// množica brez ponovitev (točke na [0, 2π) iz več družin se lahko prekrivajo)
function mnozica(vs) {
  const out = [];
  for (const v of vs) if (!out.some((w) => blizu(w.v, v.v, 1e-9))) out.push(v);
  return out.sort((a, b) => a.v[0] - b.v[0]);
}

// pričakovan rezultat primera za računske izvedbe
export function pricakovanRezultat(p) {
  if (p.vrsta === "enacba") {
    const periodicno = !!p.druzine;
    const vs = (p.druzine || p.resitve).flatMap((t) => {
      const n = razcleni(t);
      return periodicno ? naPeriodi(n).map((v) => ({ v })) : [{ v: izracunaj(n), q: tocno(n) }];
    });
    return { t: "resitve", vs: mnozica(vs), periodicno, izkljuceno: (p.izkljuceno || []).map((t) => ({ v: izracunaj(t), q: tocno(t) })) };
  }
  const e = p.tocno ?? p.pricakovano;
  if (e === NED) return { t: "nedef" };
  const n = razcleni(e);
  return stevilo(izracunaj(n), tocno(n));
}

/** Ujemanje računskega rezultata s specifikacijo: { izid: "da" | "ne" | "vzdrzan" | "na", zakaj? }. */
export function primerjajRacun(pric, r) {
  if (r.t === "na") return { izid: "na", zakaj: r.zakaj };
  if (r.t === "vzdrzan") return { izid: "vzdrzan", zakaj: r.zakaj };
  if (pric.t === "nedef") return r.t === "nedef" ? { izid: "da" } : { izid: "ne", zakaj: "vrne vrednost, ki ne obstaja" };
  if (pric.t === "stevilo") {
    if (r.t !== "stevilo") return { izid: "ne", zakaj: r.t === "nedef" ? "pravi, da ni definirano" : "ni število" };
    if (pric.q && r.q) return enakQ(pric.q, r.q) ? { izid: "da" } : { izid: "ne", zakaj: "druga točna vrednost" };
    return blizu(r.v, pric.v) ? { izid: "da" } : { izid: "ne", zakaj: "druga vrednost" };
  }
  // enačba
  if (r.t === "vsa") return { izid: "ne", zakaj: "pravi, da velja za vsak x" };
  if (r.t !== "resitve") return { izid: "ne", zakaj: r.t === "nedef" ? "brez rešitve" : "ni množica rešitev" };
  for (const x of r.vs) {
    const izk = pric.izkljuceno?.find((z) => (x.q && z.q ? enakQ(x.q, z.q) : x.v[0] === z.v[0] && x.v[1] === z.v[1]));
    if (izk) return { izid: "ne", zakaj: "izpiše izključeno točko (pol)" };
  }
  const prava = pric.vs;
  const ista = (a, b) => (a.q && b.q ? enakQ(a.q, b.q) : blizu(a.v, b.v, 1e-9));
  if (r.vs.length !== prava.length) return { izid: "ne", zakaj: `${r.vs.length} rešitev namesto ${prava.length}` };
  if (!prava.every((a) => r.vs.some((b) => ista(a, b)))) return { izid: "ne", zakaj: "druge rešitve" };
  return { izid: "da" };
}

// kratek zapis rezultata za tabelo
export function zapis(r) {
  const f = (v) => {
    const n = (x) => (Math.abs(x) < 1e-300 ? "0" : Number(x.toPrecision(12)).toString());
    return v[1] === 0 ? n(v[0]) : v[0] === 0 ? `${n(v[1])}i` : `${n(v[0])}${v[1] < 0 ? "−" : "+"}${n(Math.abs(v[1]))}i`;
  };
  switch (r.t) {
    case "stevilo":
      return r.tex ? `${f(r.v)} (${r.tex})` : f(r.v);
    case "nedef":
      return NED;
    case "resitve":
      return r.vs.length ? `{${r.vs.map((x) => x.tex || f(x.v)).join("; ")}}` : "∅";
    case "vsa":
      return "ℝ";
    case "sodba":
      return r.v;
    default:
      return r.zakaj ? `${r.t === "na" ? "n. p." : "vzdržan"}: ${r.zakaj}` : r.t;
  }
}

// ---------------------------------------------------------------------------------------------------------------------
// Pretvorbe zapisov za posamezne izvedbe

// TeX skenerja → navadno besedilo za razcleni (desna stran zadnjega »=«)
export function texVBesedilo(tex) {
  let s = String(tex);
  for (let n = 0; n < 6; n++) s = s.replace(/\\[dt]?frac\{([^{}]*)\}\{([^{}]*)\}/g, "(($1)/($2))").replace(/\\sqrt\{([^{}]*)\}/g, "√($1)");
  return s
    .replace(/\\left|\\right|\\,|\\;|\\quad|\\!/g, " ")
    .replace(/\{,\}/g, ",")
    .replace(/\^\{\\circ\}/g, "°")
    .replace(/\\cdot|\\times/g, "·")
    .replace(/\\pi/g, "π")
    .replace(/\\pm/g, "±")
    .replace(/(\d)\s+(?=\d{3}(?!\d))/g, "$1")
    .replace(/[{}]/g, (c) => (c === "{" ? "(" : ")"))
    .replace(/_\((\d+)\)/g, "_$1")
    .trim();
}

// zapis za SymPy (server/cas/worker.py): decimalna pika, »*« pri π in k, √/∛ kot funkciji, ± razstavljen
function vSympy(t) {
  return String(t)
    .replace(/(\d),(\d)/g, "$1.$2")
    .replace(/[−–]/g, "-")
    .replace(/[·×]/g, "*")
    .replace(/√\(/g, "sqrt(")
    .replace(/√(\d+)/g, "sqrt($1)")
    .replace(/∛(\d+)/g, "cbrt($1)")
    .replace(/([\dk)])\s*π/g, "$1*pi")
    .replace(/π/g, "pi")
    .replace(/(\d)\s*k\b/g, "$1*k")
    .replace(/(\d)\s*i\b/g, "$1*i");
}
function trditevSympy(odg) {
  const deli = String(odg)
    .split(/\s+ali\s+/)
    .map((d) => d.replace(/^\s*[a-z]\s*=\s*/, "").trim());
  return deli.flatMap((d) => (d.startsWith("±") ? [d.slice(1), `-(${d.slice(1)})`] : [d])).map(vSympy).join(", ");
}
const vJedro = (t) => String(t).replace(/(\d|k|\))\s*π/g, "$1*pi").replace(/π/g, "pi");

// ---------------------------------------------------------------------------------------------------------------------
// Adapterji. Računske izvedbe: racun(p), enacba(p), prenos(p) → poenoten rezultat. Sodniki: sodi(p, odgovor) → sodba.

const imaI = (t) => /(?<![a-z])i(?![a-z])/.test(String(t));
const vrednostKalk = (r) => {
  if (!r) return vzdrzan("ni rezultata");
  if (r.error) return r.error.code === "notReal" ? { t: "nedef", tex: "ni realno" } : vzdrzan(`napaka ${r.error.code}`);
  if (r.kind === "value") return r.value === null || Number.isNaN(r.value) ? { t: "nedef" } : Number.isFinite(r.value) ? stevilo([r.value, 0]) : { t: "nedef" };
  if (r.kind === "complex") return Number.isFinite(r.re) && Number.isFinite(r.im) ? stevilo([r.re, r.im]) : { t: "nedef" };
  return vzdrzan(`vrsta ${r.kind}`);
};

async function grafVrednost(vrstice, izberi, x) {
  const { buildModel, emptyState, ZAPIS, toNum } = await uvozi("public/graph/model.js");
  const s = emptyState();
  s.zapis = ZAPIS;
  s.vejica = true;
  s.settings.deg = false;
  s.items = vrstice.map((it, i) => ({ id: `i${i}`, color: i, type: "expr", ...(typeof it === "string" ? { text: it } : it) }));
  const m = buildModel(s, { comma: true });
  const o = izberi(m.items);
  if (!o) return vzdrzan("v grafu ni vrstice");
  if (o.kind === "error" || o.error) return vzdrzan(`napaka grafa ${o.error?.code || o.error}`);
  const v = o.fn && x !== undefined ? toNum(o.fn(x)) : o.value;
  return typeof v === "number" && Number.isFinite(v) ? stevilo([v, 0], null) : { t: "nedef" };
}
const izberiFunkcijo = (desna) => (items) => {
  const f = items.filter((o) => o.fn && /^\s*y\s*=/.test(o.src?.text || ""));
  return desna ? f.find((o) => o.src?.style === "dash") || f.at(-1) : f[0];
};

function sodbaIzKlepeta(v) {
  if (!v) return "brez sodbe";
  return v.wrong || v.partial ? "napačno" : "pravilno";
}

// Inštruktorjev odgovor na nalogo (prvo sporočilo), preden učenec pošlje rezultat.
export const KLEPET_TUTOR = "Kaj dobiš?";
// Klepet kot server/app.js (pot claimAsked, ~1583–1612): naloga je prvo učenčevo sporočilo, trditev poznejše.
// »… Je prav?« v poznejšem sporočilu ni trditev (isClaim: vprašanje z besedami), zato trditev brez vprašaja.
export async function klepetDveSporocili(naloga, odg) {
  const { presolve, looksLikeTask, isClaim } = await uvozi("server/live-check.js");
  const { stepVerdict, taskCloser } = await uvozi("server/sodba-koraka.js");
  const { sodbaKlepeta } = await uvozi("server/preverjanje/sodba-klepeta.js");
  const text = `Dobil sem ${odg}.`;
  const prevTutorText = KLEPET_TUTOR;
  const fullHistory = [
    { role: "user", content: naloga },
    { role: "assistant", content: prevTutorText },
    { role: "user", content: text },
  ];
  const textOf = (m) => String(m.content);
  const pre = presolve(text, { first: false });
  const claimAsked = !pre && isClaim(text, prevTutorText);
  if (!claimAsked) return { v: null, vir: pre ? "presolve (nova naloga)" : "ni trditev (isClaim)" };
  const earlier = fullHistory.filter((m) => m.role === "user").slice(0, -1).map(textOf);
  let firstPre = null;
  let taskMsg = "";
  let closer = null;
  let at = -1;
  for (let i = earlier.length - 1; i >= 0 && !firstPre; i--) {
    firstPre = presolve(earlier[i], { first: i === 0, narrow: false });
    at = i;
  }
  if (firstPre) taskMsg = earlier[at];
  if (firstPre && (earlier.slice(at + 1).some(looksLikeTask) || (closer = taskCloser(earlier.slice(at + 1), firstPre)) !== null)) firstPre = null;
  const seen = fullHistory.slice(0, -1).map(textOf).join("\n").slice(-4000);
  const sv = stepVerdict(text, { pre: firstPre, prevTutor: prevTutorText, seen, turns: fullHistory.length - 1 });
  if (sv) return { v: sv, vir: "stepVerdict" };
  const k = await sodbaKlepeta({ text, isFirst: false, claimAsked, earlier, zgodovina: fullHistory, textOf, taskMsg, firstPre, prevTutorText, stepVerdict, presolve, looksLikeTask: closer === null ? looksLikeTask : (m) => m === closer || looksLikeTask(m) });
  return { v: k?.verdict || null, vir: "sodbaKlepeta" };
}

export const IZVEDBE = [
  {
    id: "kalkulator",
    opis: "Znanstveni kalkulator",
    klic: "public/graph/scisolve.js analyze(vhod, { vars, comma: true })",
    async racun(p) {
      if (p.domena === "C" && !imaI(p.vhod)) return na("kalkulator računa v ℝ; ℂ le z »i« v vnosu");
      const { analyze } = await uvozi("public/graph/scisolve.js");
      return vrednostKalk(analyze(p.vhod, { vars: p.kalkulator_okolje?.vars || {}, comma: true }));
    },
    async enacba(p) {
      const { analyze } = await uvozi("public/graph/scisolve.js");
      const r = analyze(p.vhod, { vars: {}, comma: true });
      if (r?.error) return vzdrzan(`napaka ${r.error.code}`);
      if (r?.kind !== "solve") return vzdrzan(`vrsta ${r?.kind}`);
      if (r.all) return { t: "vsa" };
      return { t: "resitve", vs: mnozica((r.roots || []).map((x) => ({ v: [x, 0] }))), ...(r.periodic ? { periodicno: true } : {}), ...(r.searched && !r.roots?.length ? { tex: `iskano na ${r.searched}` } : {}) };
    },
    async prenos(p) {
      const { analyze } = await uvozi("public/graph/scisolve.js");
      const r = analyze(p.vhod, { vars: p.kalkulator_okolje?.vars || {}, comma: true });
      const plot = r?.plot || [];
      if (!plot.length) return vzdrzan("brez grafa");
      return grafVrednost([...(p.graf || []), ...plot], izberiFunkcijo(p.desna), p.x);
    },
  },
  {
    id: "kalkulator-c",
    opis: "Kompleksni račun kalkulatorja",
    klic: "public/graph/toolscore.js evalComplex(vhod)",
    async racun(p) {
      if (p.domena !== "C") return na("samo domena ℂ");
      const { evalComplex } = await uvozi("public/graph/toolscore.js");
      try {
        const [re, im] = evalComplex(p.vhod);
        return Number.isFinite(re) && Number.isFinite(im) ? stevilo([re, im]) : { t: "nedef" };
      } catch (e) {
        return vzdrzan(`napaka ${e.code || e.message}`);
      }
    },
  },
  {
    id: "graf",
    opis: "Grafični kalkulator (math.js)",
    klic: "public/graph/model.js buildModel z vrstico »q = vhod« (math.js parse/compile); prenos: v-graf.js graphPlan",
    async racun(p) {
      if (p.domena === "C") return na("graf računa v ℝ");
      return grafVrednost([...(p.graf || []), `q = ${p.vhod}`], (items) => items.find((o) => o.name === "q"));
    },
    async prenos(p) {
      const { graphPlan } = await uvozi("public/graph/v-graf.js");
      const plan = graphPlan(p.vhod, { vars: p.kalkulator_okolje?.vars || {}, funcs: {}, ans: 0, angle: "rad", comma: true }, { texts: p.graf || [], deg: false, W: 360, H: 320 });
      if (!plan?.items?.length) return vzdrzan("ni načrta za graf");
      const r = await grafVrednost([...(p.graf || []), ...plan.items], izberiFunkcijo(p.desna), p.x);
      return { ...r, tex: plan.items.map((o) => o.text).join(" | ") };
    },
  },
  {
    id: "skener",
    opis: "Skener, lokalni reševalnik",
    klic: "public/scan/resi.js solve(vhod) (najprej solvecore.js solve)",
    async racun(p) {
      if (p.domena === "C") return na("skener bere i kot spremenljivko (ℝ)");
      return skener(p, false);
    },
    async enacba(p) {
      return skener(p, true);
    },
  },
  {
    id: "skener-sodba",
    opis: "Skener, preverjanje odgovora AI",
    klic: "public/scan/verify.js verifyAi(vhod, { kind, value | solutions })",
    sodnik: true,
    async sodi(p, odg) {
      if (!p.vhod || p.vrsta === "sodba") return na("ni zapisa naloge");
      if (p.domena === "C") return na("skener je v ℝ");
      const { verifyAi } = await uvozi("public/scan/verify.js");
      const ai = p.vrsta === "enacba" ? { kind: "equation", solutions: String(odg).split(/\s+ali\s+/) } : { kind: "arith", value: odg };
      const r = verifyAi(p.vhod, ai);
      // »partial« (vsaka navedena rešitev drži, popolnost ni preverjena) ni potrditev odgovora
      return { t: "sodba", v: r.verified && r.status !== "partial" ? "pravilno" : r.reason === "wrong" || r.reason === "missing" ? "napačno" : "brez sodbe", tex: r.status };
    },
  },
  {
    id: "sympy",
    opis: "SymPy (worker.py)",
    klic: "server/cas.js casCheck(\"value\", [vhod, odgovor, \"C\" pri domeni ℂ]) ali casCheck(\"solve\", [enačba, \"x\", rešitve])",
    sodnik: true,
    sympy: true,
    async sodi(p, odg) {
      if (!p.vhod) return na("ni zapisa naloge");
      const { casCheck } = await uvozi("server/cas.js");
      const r = p.vrsta === "enacba" ? await casCheck("solve", [vSympy(p.vhod), "x", trditevSympy(odg)]) : await casCheck("value", [vSympy(p.vhod), vSympy(odg), ...(p.domena === "C" ? ["C"] : [])]);
      return { t: "sodba", v: r.ok === true ? "pravilno" : r.ok === false ? "napačno" : "brez sodbe", tex: r.why || r.how || "" };
    },
  },
  {
    id: "vadnica",
    opis: "Vadnica (strežnik, splet brez povezave)",
    klic: "server/practice/check.js checkAnswer(answer, vnos, { convert: true, text, math })",
    sodnik: true,
    async sodi(p, odg) {
      return vadnica(p, odg, true);
    },
  },
  {
    id: "vadnica-telefon",
    opis: "Vadnica na telefonu brez povezave",
    klic: "server/practice/check.js checkAnswer(answer, vnos, { convert: true, text }) brez math (mobile/src/lib/offline.ts)",
    sodnik: true,
    async sodi(p, odg) {
      return vadnica(p, odg, false);
    },
  },
  {
    id: "preveri-se",
    opis: "Učbenik, Preveri se",
    klic: "public/preveri-se.js checkNumber(parseAnswerLine(vrstica), vnos)",
    sodnik: true,
    async sodi(p, odg) {
      if (!p.preveri_se) return na("naloga nima vrstice Preveri se");
      const { parseAnswerLine, checkNumber } = await uvozi("public/preveri-se.js");
      const c = parseAnswerLine(p.preveri_se.replace(/^\s*=\s*/, ""));
      if (!c) return vzdrzan("vrstice ne prebere");
      const r = checkNumber(c, odg);
      return { t: "sodba", v: r.empty ? "brez sodbe" : r.ok ? "pravilno" : "napačno" };
    },
  },
  {
    id: "klepet",
    opis: "Klepet, trditev v poznejšem sporočilu",
    klic: "kot server/app.js: naloga, »Kaj dobiš?«, »Dobil sem …« → isClaim, firstPre, server/sodba-koraka.js stepVerdict, nato sodbaKlepeta({ isFirst: false, claimAsked: true, … })",
    sodnik: true,
    sympy: true,
    async sodi(p, odg) {
      if (!p.naloga) return na("ni besedila naloge");
      const r = await klepetDveSporocili(p.naloga, odg);
      return { t: "sodba", v: sodbaIzKlepeta(r.v), tex: `${r.vir}${r.v?.finding ? `: ${r.v.finding.slice(0, 80)}` : ""}` };
    },
  },
  {
    id: "klepet-prvo",
    opis: "Klepet, naloga in odgovor v prvem sporočilu (AUDIT-119)",
    klic: "server/preverjanje/sodba-klepeta.js sodbaKlepeta({ text: naloga + »Dobil sem …. Je prav?«, isFirst: true, claimAsked: false, … })",
    sodnik: true,
    sympy: true,
    async sodi(p, odg) {
      if (!p.naloga) return na("ni besedila naloge");
      const { presolve, looksLikeTask } = await uvozi("server/live-check.js");
      const { stepVerdict } = await uvozi("server/sodba-koraka.js");
      const { sodbaKlepeta } = await uvozi("server/preverjanje/sodba-klepeta.js");
      const text = `${p.naloga}\nDobil sem ${odg}. Je prav?`;
      const k = await sodbaKlepeta({ text, isFirst: true, claimAsked: false, stepVerdict, presolve, looksLikeTask });
      return { t: "sodba", v: sodbaIzKlepeta(k?.verdict), tex: k?.verdict?.finding?.slice(0, 80) || "" };
    },
  },
  {
    id: "jedro",
    opis: "Matematično jedro mature",
    klic: "server/preverjanje/jedro/vrednosti.js primerjajVrednost(vhod, odgovor); server/preverjanje/jedro-vr.js sodbaJedra(enačba, odgovor, \"x\")",
    sodnik: true,
    async sodi(p, odg) {
      if (!p.vhod) return na("ni zapisa naloge");
      if (p.vrsta === "enacba") {
        const { sodbaJedra } = await uvozi("server/preverjanje/jedro-vr.js");
        const r = await sodbaJedra(vJedro(p.vhod), vJedro(odg), "x");
        return { t: "sodba", v: !r ? "brez sodbe" : r.izid === "enako" ? "pravilno" : "napačno", tex: r?.izid || "" };
      }
      const { primerjajVrednost } = await uvozi("server/preverjanje/jedro/vrednosti.js");
      try {
        const r = primerjajVrednost(p.vhod, odg);
        return { t: "sodba", v: r.izid === "enako" ? "pravilno" : "napačno", tex: r.izid };
      } catch (e) {
        return { t: "sodba", v: "brez sodbe", tex: String(e.message).slice(0, 60) };
      }
    },
  },
];

async function skener(p, enacba) {
  const { solve } = await uvozi("public/scan/resi.js");
  let r;
  try {
    // kot public/scan/scan.js solveNow za dijaka SŠ (complex, ko ni OŠ)
    r = solve(p.vhod, { complex: true });
  } catch (e) {
    return vzdrzan(`izjema ${e.message}`);
  }
  if (!r?.ok) return vzdrzan(`${r?.reason || "ne"}${r?.detail ? ` (${r.detail})` : ""}`);
  const tex = r.answer?.tex || "";
  let t = texVBesedilo(tex);
  try {
    if (!enacba) {
      t = t.split("=").at(-1).trim();
      const stopinje = /°/.test(t);
      const n = razcleni(t.replace(/°/g, ""));
      const v = izracunaj(n);
      return stopinje ? stevilo([(v[0] * Math.PI) / 180, 0]) : { ...stevilo(v, tocno(n)), tex: t };
    }
    if (/∅|\\emptyset|ni rešit/.test(tex)) return { t: "resitve", vs: [] };
    const vs = resitveIzBesedila(t).flatMap((n) => (imaK(n) ? naPeriodi(n).map((v) => ({ v })) : [{ v: izracunaj(n), q: tocno(n), tex: undefined }]));
    return { t: "resitve", vs: mnozica(vs), tex: t };
  } catch (e) {
    return { t: "drugo", zakaj: `odgovor »${t.slice(0, 60)}« ni vrednost (${e.message})` };
  }
}

const VADNICA_SODBA = { correct: "pravilno", wrong: "napačno", rounding: "napačno", format: "brez sodbe", unit: "brez sodbe" };
async function vadnica(p, odg, zMath) {
  if (!p.vadnica) return na("naloga ni naloga Vadnice");
  const { checkAnswer } = await uvozi("server/practice/check.js");
  let answer = p.vadnica;
  let text = p.naloga;
  let find;
  if (p.vadnica.generator) {
    const { generateTask } = await uvozi("server/practice/index.js");
    const g = p.vadnica.generator;
    const t = generateTask(g.tema, g.raven, g.seme, "sl");
    answer = t.answer;
    text = t.text;
    find = t.data?.find;
  }
  const math = zMath ? await uvozi("public/graph/math.js") : null;
  // kot server/napredek/progress.js (~1084): { convert, text, find, math }
  const r = checkAnswer(answer, odg, { convert: true, text, find, ...(math ? { math } : {}) });
  return { t: "sodba", v: VADNICA_SODBA[r.kind] || "brez sodbe", tex: r.code || r.kind };
}

// ---------------------------------------------------------------------------------------------------------------------
// Zagon

function izidSodbe(pric, dej) {
  if (dej === pric) return "da";
  if (dej === "brez sodbe") return "vzdrzan";
  return "ne";
}

async function obdelajPrimer(p, izv) {
  if ((p.ni_za || []).includes(izv.id)) return { izid: "na", dejansko: "n. p.: izključeno v primeru" };
  if (izv.sodnik) {
    const sodbe = [];
    for (const s of p.pricakovana_sodba || []) {
      let r;
      try {
        r = await izv.sodi(p, s.odgovor);
      } catch (e) {
        // izjema adapterja ali izvedbe ni vzdržana sodba: šteje se posebej (povzetek »izjema«)
        sodbe.push({ odgovor: s.odgovor, pricakovano: s.sodba, dejansko: "izjema", izid: "izjema", opomba: String(e?.message || e).slice(0, 120) });
        continue;
      }
      if (r.t === "na") return { izid: "na", dejansko: `n. p.: ${r.zakaj}` };
      const v = r.t === "sodba" ? r.v : "brez sodbe";
      const izid = izidSodbe(s.sodba, v);
      sodbe.push({ odgovor: s.odgovor, pricakovano: s.sodba, dejansko: v, izid, ...(r.tex ? { opomba: r.tex } : {}), ...(izid === "ne" ? { vrsta_napake: v === "pravilno" ? "lazna_potrditev" : v === "napačno" ? "lazna_zavrnitev" : "sodba_brez_podlage" } : {}) });
    }
    if (!sodbe.length) return { izid: "na", dejansko: "n. p.: ni sodb" };
    const izid = sodbe.some((s) => s.izid === "ne") ? "ne" : sodbe.some((s) => s.izid === "izjema") ? "izjema" : sodbe.every((s) => s.izid === "da") ? "da" : "vzdrzan";
    return { izid, dejansko: sodbe.map((s) => `${s.odgovor} → ${s.dejansko}`).join("; "), sodbe };
  }
  const fn = p.vrsta === "racun" ? izv.racun : p.vrsta === "enacba" ? izv.enacba : p.vrsta === "prenos" ? izv.prenos : null;
  if (!fn) return { izid: "na", dejansko: "n. p." };
  let r;
  try {
    r = await fn.call(izv, p);
  } catch (e) {
    return { izid: "izjema", dejansko: `izjema: ${String(e?.message || e).slice(0, 120)}` };
  }
  const pric = pricakovanRezultat(p);
  const c = r.t === "drugo" ? { izid: "ne", zakaj: r.zakaj } : primerjajRacun(pric, r);
  return { izid: c.izid, dejansko: zapis(r), ...(c.zakaj && c.izid !== "na" ? { zakaj: c.zakaj } : {}), kljuc: kljuc(r) };
}

// ključ za primerjavo izvedb med seboj (le določeni rezultati)
function kljuc(r) {
  const n = (v) => `${Number(v[0].toPrecision(10))},${Number(v[1].toPrecision(10))}`;
  if (r.t === "stevilo") return r.q ? `q${r.q[0]}/${r.q[1]}` : `v${n(r.v)}`;
  if (r.t === "nedef") return NED;
  if (r.t === "vsa") return "vsa";
  if (r.t === "resitve") return `{${r.vs.map((x) => n(x.v)).join(";")}}`;
  return null;
}
function neskladja(p, rez) {
  const out = [];
  const racunske = Object.entries(rez).filter(([, r]) => r.kljuc);
  // točen ulomek in plavajoča vejica: primerjamo po vrednosti
  const vred = (k) => (k.startsWith("q") ? (() => { const [a, b] = k.slice(1).split("/"); return `v${Number((Number(a) / Number(b)).toPrecision(10))},0`; })() : k);
  const kljuci = new Map();
  for (const [id, r] of racunske) {
    const k = vred(r.kljuc);
    kljuci.set(k, [...(kljuci.get(k) || []), id]);
  }
  if (kljuci.size > 1) out.push(`računi: ${[...kljuci.values()].map((ids) => `${ids.join(", ")} → ${rez[ids[0]].dejansko}`).join(" | ")}`);
  for (const s of p.pricakovana_sodba || []) {
    const po = new Map();
    for (const [id, r] of Object.entries(rez)) {
      const x = r.sodbe?.find((y) => y.odgovor === s.odgovor);
      if (x && x.dejansko !== "brez sodbe") po.set(x.dejansko, [...(po.get(x.dejansko) || []), id]);
    }
    if (po.size > 1) out.push(`sodba »${s.odgovor}«: ${[...po].map(([v, ids]) => `${ids.join(", ")} → ${v}`).join(" | ")}`);
  }
  return out;
}

export async function zazeni({ brezSympy = false, samo = null, primeri = null } = {}) {
  const t0 = Date.now();
  const vsi = primeri || JSON.parse(readFileSync(PRIMERI, "utf8")).primeri;
  const izbrani = samo ? vsi.filter((p) => samo.includes(p.id)) : vsi;
  let imaSympy = false;
  if (!brezSympy) {
    const { casAvailable } = await uvozi("server/cas.js");
    imaSympy = await casAvailable();
  }
  const izvedbe = IZVEDBE.filter((i) => !i.sympy || imaSympy);
  const izpusceno = IZVEDBE.filter((i) => i.sympy && !imaSympy).map((i) => i.id);
  const rezultati = [];
  for (const p of izbrani) {
    const rez = {};
    for (const izv of izvedbe) rez[izv.id] = await obdelajPrimer(p, izv);
    for (const id of izpusceno) rez[id] = { izid: "na", dejansko: "n. p.: SymPy ni na voljo" };
    rezultati.push({ id: p.id, podrocje: p.podrocje, vrsta: p.vrsta, vhod: p.vhod, domena: p.domena, pricakovano: p.pricakovano, prioriteta: p.prioriteta, rezultati: rez, neskladja: neskladja(p, rez) });
  }
  if (imaSympy) (await uvozi("server/cas.js")).casStop();
  const povzetek = { primerov: rezultati.length, sympy: imaSympy, po_izvedbah: {}, sodbe: {}, primerov_z_neskladjem: rezultati.filter((r) => r.neskladja.length).length };
  for (const izv of IZVEDBE) {
    const s = { da: 0, ne: 0, vzdrzan: 0, izjema: 0, na: 0 };
    const sd = { sodb: 0, pravilnih: 0, lazne_potrditve: 0, lazne_zavrnitve: 0, sodbe_brez_podlage: 0, vzdrzanih: 0, izjem: 0 };
    for (const r of rezultati) {
      const x = r.rezultati[izv.id];
      s[x.izid]++;
      for (const y of x.sodbe || []) {
        sd.sodb++;
        if (y.izid === "da") sd.pravilnih++;
        if (y.izid === "vzdrzan") sd.vzdrzanih++;
        if (y.izid === "izjema") sd.izjem++;
        if (y.vrsta_napake === "lazna_potrditev") sd.lazne_potrditve++;
        if (y.vrsta_napake === "lazna_zavrnitev") sd.lazne_zavrnitve++;
        if (y.vrsta_napake === "sodba_brez_podlage") sd.sodbe_brez_podlage++;
      }
    }
    povzetek.po_izvedbah[izv.id] = s;
    if (izv.sodnik) povzetek.sodbe[izv.id] = sd;
  }
  povzetek.trajanje_ms = Date.now() - t0;
  return { izvedbe: IZVEDBE.map(({ id, opis, klic, sodnik }) => ({ id, opis, klic, vrsta: sodnik ? "sodnik" : "racun" })), povzetek, primeri: rezultati };
}

// ---------------------------------------------------------------------------------------------------------------------
// Poročilo v Markdownu

const CELICA = { da: "da", ne: "**NE**", vzdrzan: "vzd.", izjema: "**izj.**", na: "–" };
const esc = (s) => String(s ?? "").replace(/\\/g, "\\\\").replace(/\|/g, "\\|").replace(/\n/g, " ");
export function markdown(por) {
  const P = por.povzetek;
  const ids = por.izvedbe.map((i) => i.id);
  const L = [];
  L.push("# Enotna semantika: diferencialni preizkus", "");
  L.push(`Primerov: ${P.primerov}. SymPy: ${P.sympy ? "da" : "ne"}. Primerov z neskladjem med izvedbami: ${P.primerov_z_neskladjem}. Trajanje: ${(P.trajanje_ms / 1000).toFixed(1).replace(".", ",")} s.`, "");
  L.push("Specifikacija: `docs/preverjanje/enotna-semantika.md`; nabor: `test/fixtures/semantika/primeri.json`.", "");
  L.push("## Povzetek po izvedbah", "", "Izjema: adapter ali izvedba je vrgla izjemo (ni vzdržana sodba).", "", "| Izvedba | Klic | da | ne | vzdržan | izjema | n. p. |", "| --- | --- | --- | --- | --- | --- | --- |");
  for (const i of por.izvedbe) {
    const s = P.po_izvedbah[i.id];
    L.push(`| ${i.id} | ${esc(i.klic)} | ${s.da} | ${s.ne} | ${s.vzdrzan} | ${s.izjema} | ${s.na} |`);
  }
  L.push("", "## Sodniki: lažne potrditve in zavrnitve (po posameznih odgovorih)", "", "| Izvedba | sodb | pravilnih | lažnih potrditev | lažnih zavrnitev | sodb brez podlage | vzdržanih | izjem |", "| --- | --- | --- | --- | --- | --- | --- | --- |");
  for (const [id, s] of Object.entries(P.sodbe)) L.push(`| ${id} | ${s.sodb} | ${s.pravilnih} | ${s.lazne_potrditve} | ${s.lazne_zavrnitve} | ${s.sodbe_brez_podlage} | ${s.vzdrzanih} | ${s.izjem} |`);
  L.push("", "## Primeri", "", `| Primer | P | Vhod | Pričakovano | ${ids.join(" | ")} |`, `| --- | --- | --- | --- | ${ids.map(() => "---").join(" | ")} |`);
  for (const r of por.primeri) L.push(`| ${r.id} | ${r.prioriteta} | \`${esc(r.vhod ?? "(besedilo)")}\` | ${esc(r.pricakovano)} | ${ids.map((id) => CELICA[r.rezultati[id].izid]).join(" | ")} |`);
  L.push("", "## Neujemanja s specifikacijo", "", "| Primer | Izvedba | Dejansko | Zakaj |", "| --- | --- | --- | --- |");
  for (const r of por.primeri) {
    for (const id of ids) {
      const x = r.rezultati[id];
      if (x.izid !== "ne") continue;
      const zakaj = x.sodbe ? x.sodbe.filter((s) => s.izid === "ne").map((s) => `»${s.odgovor}«: pričakovano ${s.pricakovano}, dobi ${s.dejansko}`).join("; ") : `${x.zakaj || ""} (pričakovano ${r.pricakovano})`;
      L.push(`| ${r.id} | ${id} | ${esc(x.dejansko).slice(0, 160)} | ${esc(zakaj).slice(0, 220)} |`);
    }
  }
  L.push("", "## Neskladja med izvedbami", "");
  for (const r of por.primeri) for (const n of r.neskladja) L.push(`- ${r.id} \`${esc(r.vhod ?? "")}\`: ${esc(n).slice(0, 400)}`);
  L.push("");
  return L.join("\n");
}

// ---------------------------------------------------------------------------------------------------------------------

async function main(argv) {
  const arg = (ime) => {
    const i = argv.indexOf(ime);
    return i >= 0 ? argv[i + 1] : null;
  };
  const brezSympy = argv.includes("--brez-sympy");
  if (brezSympy) process.env.EVKLID_CAS = "0";
  const samo = arg("--samo")?.split(",");
  const por = await zazeni({ brezSympy, samo });
  const json = arg("--json");
  const md = arg("--md");
  if (json) {
    mkdirSync(dirname(json), { recursive: true });
    writeFileSync(json, JSON.stringify(por, null, 2) + "\n");
  }
  if (md) {
    mkdirSync(dirname(md), { recursive: true });
    writeFileSync(md, markdown(por));
  }
  const P = por.povzetek;
  console.log(`primerov ${P.primerov}, SymPy ${P.sympy ? "da" : "ne"}, z neskladjem ${P.primerov_z_neskladjem}, ${(P.trajanje_ms / 1000).toFixed(1)} s`);
  for (const [id, s] of Object.entries(P.po_izvedbah)) console.log(`${id.padEnd(16)} da ${s.da}  ne ${s.ne}  vzdržan ${s.vzdrzan}  izjema ${s.izjema}  n. p. ${s.na}`);
  if (!json && !md) console.log(markdown(por));
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) {
  main(process.argv.slice(2)).then(
    () => process.exit(0),
    (e) => {
      console.error(e);
      process.exit(1);
    },
  );
}
