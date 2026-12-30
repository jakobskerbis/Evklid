// Vnos znanstvenega kalkulatorja kot lep zapis s kazalcem (j, 5. 11.: »nikjer v kalkulatorju naj ne bo viden surov vnos«).
// Zapis se izriše iz pravega besedila po isti poti kot rezultat (ukazi CAS, M(H2O), lastne funkcije, decimalna vejica
// po jeziku: analyzeLive z env). Kazalec NI del besedila: v izrisan TeX se vstavi kot samostojen atom na meji žetona,
// zato ne sodeluje pri množenju, potencah, številih ali imenih funkcij (zapis brez kazalca = zapis besedila).
// Nedokončano besedilo (odprt oklepaj, operator na koncu) se pred izrisom dokonča: oklepaji se zaprejo, manjkajoči
// operand je prazen okvirček □ (v izraz ga vstavimo kot število, ki ga v TeX zamenjamo z □, da se operator vidi).
// Brez DOM; test/sci-vnos.test.js.
import { previewTex, analyze, exactIntegral, calculusEnv } from "./scisolve.js";
import { evaluate, functionDef } from "./scicore.js";
import { parseCommand, commandInside, COMMAND_NAMES } from "./cas.js";
import { BUILTINS, intVar, oneArgFn } from "./math.js";
import { chemSub } from "./molska.js";
import { OPEN, CLOSE, unitKeys, tokenAround, hasUnits, unitTokens } from "./enote.js";

// Barvi kazalca in okvirčka sta v graph.css (.sc-caret, .sc-hole: CSS spremenljivke, tudi temna tema).
// \smash: črta kazalca ne sme dvigniti eksponenta, ko stoji pred ^ ali _ (odmik enak kot brez kazalca)
export const CARET = "{\\htmlClass{sc-caret}{\\smash{\\rule[-0.25em]{0.08em}{1.15em}}}}";
export const HOLE = "\\htmlClass{sc-hole}{\\square}";
/** KaTeX `trust` za zapis vnosa: samo oznaki kazalca/okvirčka (htmlClass) in merilne točke (htmlData). */
export const TRUST = (c) => c.command === "\\htmlClass" || c.command === "\\htmlData";

// ---------- ista pot kot sproten predogled (prej v sci.js) ----------

/** M(H2SO4) v vnosu je molska masa (molska.js): fn dobi vnos s spremenljivkami namesto M(…). */
export function withChem(text, fn, env = {}, extra) {
  const k = chemSub(text);
  if (!k) return fn(text, { ...env, ...extra });
  // z enotami (⟦mol⟧ · M(H₂O), tudi Ans v molih) je molska masa v g/mol
  const ansUnit = extra?.ansUnit ?? env.ansUnit;
  const varUnits = hasUnits(k.text) || (ansUnit && /(?<![A-Za-z])Ans(?![A-Za-z])/.test(k.text)) ? Object.fromEntries(Object.keys(k.vars).map((n) => [n, "g/mol"])) : undefined;
  const r = k.fix(fn(k.text, { ...env, ...extra, vars: { ...(env.vars || {}), ...k.vars }, ...(varUnits ? { varUnits } : {}) }));
  // »M(NaCl) = 58,44« je preverjanje, ne shranjevanje v spremenljivko
  if (r?.assign?.startsWith("M_kem")) return { kind: "bool", value: Math.abs(r.value - k.vars[r.assign]) < 1e-9 * Math.max(1, Math.abs(r.value)), tex: r.tex };
  // molska masa je merjena vrednost: rezultat samo decimalno (ne 249677/1000)
  return r && typeof r === "object" ? { ...r, approx: true, exact: undefined } : r;
}

/** Sproten predogled ne rešuje enačb in neenačb (rešitev pride ob =): samo račun, odvod, kompleksno število, ukaz CAS. */
export function analyzeLive(text, env = {}) {
  env = { ...calculusEnv(text, env), live: true }; // integrali v predogledu s kratko časovno mejo; odvodi in integrali v radianih (AUDIT-055)
  // limita(f; x; a), taylor(f; x; a; n), det([[a; b]; [c; d]]): podpičje loči argumente oziroma elemente
  const cmd = parseCommand(text);
  if (cmd && ["integrate", "limit", "taylor", "det", "inverse"].includes(cmd.op) && !/[=<>≤≥]/.test(text)) return analyze(text, { ...env, live: true });
  // ukaz sredi izraza (2·limita(…)): CAS ga ne izračuna, zapis pa mora biti matematika, ne »l i m i t a(x; x; 0)« (AUDIT-071)
  // Predogled je isti kot ob Izračunaj (kot na main): odvod v točki sredi računa (d/dx(tan(x); π/4)·2) ima vrednost
  // (AUDIT-055), ukaz, ki ga Izračunaj ne zna (poenostavi(x)+1, 1+integriraj(x)), je napaka casTrailing (zapis vnosa
  // pa je kljub temu matematika, liveTex); zapis brez rezultata ni »Pritisni =«, če ni enačbe
  if (!cmd && embeddedCmd(text)) {
    const tex = embeddedTex(String(text), env);
    const r = liveRest(text, env);
    if (!r || r.error || !tex) return r;
    if (r.kind === "solve" && (commandInside(text) || !/[=<>≤≥]/.test(text))) return { kind: "tex", tex };
    return { ...r, tex };
  }
  return liveRest(text, env);
}

function liveRest(text, env) {
  if (/[=<>≤≥;]/.test(text) && !functionDef(text)) {
    const r = withChem(text, evaluate, env);
    // ∫(1/√x; 0; 1): v predogledu isto kot ob Izračunaj (»= 2«, ne »≈ 2«)
    if (r && !r.error) return { kind: "value", ...(r.est ? exactIntegral(text, env, r) : r) };
    const tex = withChem(text, previewTex, env);
    // »Pritisni = za rešitev« le pri enačbi ali neenačbi; (1; 2) ali nedokončan gcd(12; je samo zapis
    return tex ? { kind: /[=<>≤≥]/.test(text) ? "solve" : "tex", tex } : null;
  }
  return withChem(text, analyze, env, { live: true });
}

/** TeX besedila po poti predogleda; null, če ga ni mogoče razčleniti. */
// ukaz CAS (limita, integriraj, det …) ali odvod z redom sredi izraza: zapis brez ukaza bi bil surov
// (»2·limita(x; x; 0)« → l i m i t a(x; x; 0), »1d/dx(x³;2)« → ((x³; 2))). AUDIT-071
const EMBED = new RegExp(`(?:d\\/dx|${COMMAND_NAMES.map((n) => n.replace(/[.*+?^${}()|[\]\\/]/g, "\\$&")).join("|")})\\s*\\(`, "giu");
function embeddedTex(text, env) {
  const parts = [];
  let out = "";
  let i = 0;
  const base = ["86420", "97531", "75319", "64208"].find((h) => !text.includes(h));
  if (!base) return null;
  for (const m of text.matchAll(EMBED)) {
    if (m.index < i) continue;
    const o = m.index + m[0].length - 1;
    const c = closeAt(text, o);
    const end = c < 0 ? text.length : c + 1;
    // cel vnos je ukaz: to zna liveTex sam
    if (m.index === 0 && end === text.length) return null;
    const seg = text.slice(m.index, end);
    const tex = liveTex(seg, env);
    if (!tex) return null;
    out += text.slice(i, m.index) + `(${base}${parts.length})`;
    parts.push(tex);
    i = end;
  }
  if (!parts.length) return null;
  out += text.slice(i);
  let tex = null;
  try {
    tex = withChem(out, previewTex, env) || null;
  } catch {}
  if (!tex) return null;
  for (let k = parts.length - 1; k >= 0; k--) {
    if (!tex.includes(`${base}${k}`)) return null;
    // za ukazom eksponent ((limita(…))²): oklepaj ostane, da je jasno, kaj je na kvadrat
    const at = tex.indexOf(`${base}${k}`);
    const pow = tex[at + base.length + String(k).length] === "^";
    tex = tex.replace(`${base}${k}`, pow ? `\\left(${parts[k]}\\right)` : `{${parts[k]}}`);
  }
  return tex;
}

// taylor(sin(x); x; 0,5; 3): argumente loči »;« kot na tipki (vejica bi bila dvoumna z decimalno vejico 0{,}5)
export function liveTex(text, env = {}) {
  if (embeddedCmd(text)) {
    const t = embeddedTex(String(text ?? ""), env);
    if (t) return t;
  }
  return liveTexPlain(text, env);
}
// ukaz CAS sredi izraza (√(integriraj(x²)) bi bil √(int e g r …)); odvod le z redom (d/dx(x³;2)+1), brez reda ga
// zapis že zna
function embeddedCmd(text) {
  for (const m of String(text ?? "").matchAll(EMBED)) {
    if (!/^d\/dx/i.test(m[0])) return true;
    const o = m.index + m[0].length - 1;
    const c = closeAt(String(text), o);
    if (/;/.test(String(text).slice(o, c < 0 ? undefined : c))) return true;
  }
  return false;
}

function liveTexPlain(text, env = {}) {
  let r = null;
  try {
    r = analyzeLive(text, env);
  } catch {}
  if (r && !r.error && typeof r.tex === "string" && r.tex) return r.tex;
  // ukaz, ki ga CAS (še) ne zna: ime ukaza kot ime, ne kot črke r·a·z…
  const cmd = /^\s*([A-Za-zčšž]+)\s*\((.*)\)\s*$/s.exec(text);
  if (cmd && parseCommand(text)) {
    const inner = cmd[2].split(";").map((p) => (p.trim() ? previewTex(p, env) : null));
    const op = parseCommand(text)?.op;
    // integral in limita z (še) prazno režo: zapis predloge, ne ime ukaza (»integriraj(t²; □)« → ∫ t² d□; AUDIT-004)
    if (inner.every(Boolean) && op === "integrate" && inner.length === 2) return `\\int ${inner[0]}\\,d${inner[1]}`;
    if (inner.every(Boolean) && op === "limit" && inner.length === 3) return `\\lim\\limits_{${inner[1]} \\to ${inner[2]}} ${inner[0]}`;
    if (inner.every(Boolean)) return `\\operatorname{${cmd[1]}}\\left(${inner.join(",\\ ")}\\right)`;
  }
  try {
    return withChem(text, previewTex, env) || null;
  } catch {
    return null;
  }
}

// ---------- dokončanje nedokončanega besedila ----------

const OPENERS = "([";
const CLOSERS = ")]";
const OPS = "+-−×÷*/^·=<>≤≥,.→";
const POSTFIX = "²³⁻¹!%°′″"; // brez operanda pred seboj (√(² , ∫(⁻¹;;)) dobijo okvirček
const OPSX = OPS + "_"; // za indeksom manjka operand kot za operatorjem
const LEFT = "×÷*/^·=<>≤≥,._→" + POSTFIX; // potrebujejo levi operand (predznaki + − ne)

/**
 * Dokonča besedilo za izris: zapre oklepaje in na mesto manjkajočega operanda vstavi `hole`.
 * Vrne { text, at } (at(p): položaj v dokončanem besedilu za položaj p v izvirnem; okvirček na p je ZA kazalcem).
 */
export function complete(text, hole) {
  const src = String(text ?? "");
  const stack = [];
  for (const c of src) {
    if (OPENERS.includes(c)) stack.push(c === "(" ? ")" : "]");
    else if (CLOSERS.includes(c) && stack.length) stack.pop();
  }
  let s = src + stack.reverse().join("");
  // ∑_(n=1)^(10) brez telesa: telo je okvirček (predloga tipke ∑ in ∏, AUDIT-020); meje so lahko gnezdene. Tudi v
  // prazni reži predloge (∫(∑_(n=1)^() ;0;1), nCr(∑_(n=1)^() ;)): za mejama je le še ločilo ali zaklepaj
  const bigOps = new Set();
  for (const m of s.matchAll(/[∑∏]/g)) {
    let j = m.index + 1;
    const group = (open) => {
      if (s[j] !== open[0] || s[j + 1] !== "(") return false;
      let d = 0;
      for (j += 1; j < s.length; j++) {
        if (s[j] === "(") d++;
        else if (s[j] === ")" && --d === 0) return ++j;
      }
      return false;
    };
    if (group("_") && group("^") && /^\s*(?:[;)\]]|$)/.test(s.slice(j))) bigOps.add(j); // indeks za mejama
  }
  // ∫( z manj kot dvema »;« (ročno natipkan »∫(«, »∫(x«, »∫(x;0«): pred zaklepajem manjkajoči reži (AUDIT-037)
  const intMissing = new Map();
  {
    const st = [];
    for (let i = 0; i < s.length; i++) {
      if (OPENERS.includes(s[i])) st.push({ int: s[i] === "(" && s[i - 1] === "∫", semis: 0 });
      else if (s[i] === ";" && st.length) st[st.length - 1].semis++;
      else if (CLOSERS.includes(s[i]) && st.length) {
        const g = st.pop();
        if (g.int && g.semis < 2) intMissing.set(i, 2 - g.semis);
      }
    }
  }
  // M(Fe3+), M(NH4+), M(SO4^2-): znak pred zaklepajem molske mase je naboj iona, ne operator brez desnega operanda
  const chemClose = new Set();
  for (const m of src.matchAll(/(?<![A-Za-z_α-ωΑ-Ω])M\s*\(/g)) {
    let d = 0;
    let j = m.index + m[0].length - 1;
    for (; j < src.length; j++) {
      if (src[j] === "(") d++;
      else if (src[j] === ")" && --d === 0) break;
    }
    if (j < src.length && /[+\-−–⁺⁻]$/.test(src.slice(m.index, j)) && chemSub(src.slice(m.index, j + 1))) chemClose.add(j);
  }
  let out = "";
  const shift = new Array(s.length + 1).fill(0); // koliko znakov okvirčkov je pred položajem i (brez tistih NA i)
  let added = 0;
  for (let i = 0; i <= s.length; i++) {
    shift[i] = added;
    const c = s[i];
    let k = i - 1;
    while (k >= 0 && /\s/.test(s[k])) k--;
    const p = k >= 0 ? s[k] : "";
    let want = false;
    if (chemClose.has(i)) want = false;
    else if (i === s.length || CLOSERS.includes(c) || c === ";") want = !!p && (OPENERS.includes(p) || p === ";" || OPSX.includes(p)) && !(i === s.length && !OPSX.includes(p));
    // operator ali pripona brez levega operanda (izbrisan: »/2«, »²«, »,5«, »2x+=7«, »∑_(=1)«): okvirček pred njim (AUDIT-034)
    else if (LEFT.includes(c) && !(POSTFIX.includes(c) && POSTFIX.includes(s[i - 1] || "\u0000"))) want = !p || OPENERS.includes(p) || p === ";" || OPSX.includes(p);
    // predznak je lahko brez levega operanda, razen za vejico, piko ali indeksom (»2,+1«, »x_+x_2«); za vejico ali piko
    // mora biti števka (»1,E3«)
    else if ("+-−".includes(c)) want = !!p && ",._".includes(p);
    else if (c && p && ",.".includes(p) && !/[\d\s]/.test(c)) want = true;
    if (want) {
      out += hole;
      added += hole.length;
    }
    if (bigOps.has(i)) {
      out += ` ${hole}`;
      added += hole.length + 1;
    }
    for (let m = intMissing.get(i) || 0; m > 0; m--) {
      out += `;${hole}`;
      added += 1 + hole.length;
    }
    if (i < s.length) out += c;
  }
  return { text: out, at: (p) => Math.max(0, Math.min(src.length, p)) + shift[Math.max(0, Math.min(src.length, p))] };
}

// ---------- žetoni TeX ----------

const PREFIX = { frac: 2, dfrac: 2, tfrac: 2, binom: 2, dbinom: 2, tbinom: 2, sqrt: 1, mathrm: 1, mathbf: 1, mathit: 1, mathsf: 1, boldsymbol: 1, overline: 1, underline: 1, vec: 1, hat: 1, bar: 1, tilde: 1, dot: 1, ddot: 1, widehat: 1, overrightarrow: 1 };
const OPAQUE = { operatorname: 1, text: 1, textrm: 1, textbf: 1, textit: 1, mbox: 1, color: 1, rule: 2, begin: 1, end: 1, htmlClass: 1, htmlData: 1 };
const BIGOP = new Set(["int", "iint", "iiint", "oint", "sum", "prod", "lim", "limsup", "liminf", "max", "min", "sup", "inf", "bigcup", "bigcap"]);
const NOKEY = new Set(["quad", "qquad", "nobreak", "displaystyle", "textstyle", "scriptstyle", "limits", "nolimits", "cdots", "ldots", "dots", "to", "mapsto"]);
const CW = { cdot: "*", times: "*", ast: "*", div: "/", le: "≤", leq: "≤", ge: "≥", geq: "≥", ne: "≠", neq: "≠", infty: "∞", pm: "±", circ: "°", degree: "°", approx: "≈", rightarrow: "→", lt: "<", gt: ">", mid: "|", vert: "|", lbrack: "[", rbrack: "]" };
const DELIM = /^\\(left|right|bigl|bigr|Bigl|Bigr|biggl|biggr|big|Big|bigg|Bigg|middle)$/;
const DKEY = { "(": "(", ")": ")", "[": "[", "]": "]", "|": "|", "\\|": "|", "\\{": "(", "\\}": ")", "\\lvert": "|", "\\rvert": "|", "\\lfloor": "(", "\\rfloor": ")", "\\lceil": "(", "\\rceil": ")", "\\langle": "(", "\\rangle": ")" };

function groupEnd(tex, j, open = "{", close = "}") {
  let d = 0;
  for (; j < tex.length; j++) {
    if (tex[j] === "\\") {
      j++;
      continue;
    }
    if (tex[j] === open) d++;
    else if (tex[j] === close && --d === 0) return j + 1;
  }
  return tex.length;
}

/** Razbije TeX v žetone; vsak ima ključe (kaj predstavlja v besedilu) in vrsto (kje je kazalec dovoljen). */
export function lex(tex, hole = "") {
  const toks = [];
  const push = (s, keys, kind, extra) => toks.push({ s, keys: [...keys].filter(Boolean), kind, ...extra });
  let i = 0;
  while (i < tex.length) {
    const c = tex[i];
    if (tex.startsWith("{,}", i)) {
      push("{,}", ["."], "ord");
      i += 3;
      continue;
    }
    if (hole && tex.startsWith(hole, i) && !/\d/.test(tex[i - 1] || "") && !/\d/.test(tex[i + hole.length] || "")) {
      push(hole, ["□"], "hole");
      i += hole.length;
      continue;
    }
    if (c === "\\") {
      const m = /^\\([A-Za-z]+)/.exec(tex.slice(i, i + 40));
      if (!m) {
        const s = tex.slice(i, i + 2);
        const k = { "\\{": "(", "\\}": ")", "\\|": "|", "\\%": "%" }[s];
        push(s, k ? [k] : [], /^\\[,;:! ]$/.test(s) ? "space" : s === "\\\\" ? "sep" : "ord");
        i += 2;
        continue;
      }
      const name = m[1];
      let j = i + m[0].length;
      if (DELIM.test(`\\${name}`)) {
        let k = j;
        while (tex[k] === " ") k++;
        const d = /^(\\[A-Za-z]+|\\.|.)/s.exec(tex.slice(k))?.[0] || "";
        j = k + d.length;
        push(tex.slice(i, j), DKEY[d] ? [DKEY[d]] : [], "ord");
        i = j;
        continue;
      }
      if (name in OPAQUE) {
        let content = "";
        if (name === "rule" && tex[j] === "[") j = groupEnd(tex, j, "[", "]");
        for (let a = 0; a < OPAQUE[name]; a++) {
          while (tex[j] === " ") j++;
          if (tex[j] !== "{") break;
          const e = groupEnd(tex, j);
          content += tex.slice(j + 1, e - 1);
          j = e;
        }
        const keys = /^(operatorname|text|textrm|textbf|textit|mbox)$/.test(name) ? content.replace(/\\[A-Za-z]+/g, "").replace(/[^\p{L}\p{N}]/gu, "") : "";
        push(tex.slice(i, j), keys, name === "color" ? "space" : name === "begin" || name === "end" ? "sep" : "ord");
        i = j;
        continue;
      }
      const kind = name in PREFIX ? "prefix" : BIGOP.has(name) ? "bigop" : name === "limits" || name === "nolimits" ? "limits" : NOKEY.has(name) ? "space" : "ord";
      const keys = NOKEY.has(name) ? "" : CW[name] ?? name;
      push(m[0], keys, kind, { name, arity: PREFIX[name] || 0 });
      i = j;
      continue;
    }
    if (/\s/.test(c)) push(c, "", "space");
    else if (c === "^" || c === "_") push(c, c, "prefix", { name: c, arity: 1 });
    else if (c === "{") push(c, "", "open");
    else if (c === "}") push(c, "", "close");
    else if (c === "&") push(c, "", "sep");
    else push(c, c === "," ? ";" : c === "−" ? "-" : c, "ord");
    i++;
  }
  // argumenti ukazov: zaviti oklepaji argumentov niso samostojni (kazalec ne sme stati pred njimi)
  const match = (j) => {
    let d = 0;
    for (; j < toks.length; j++) {
      if (toks[j].kind === "open") d++;
      else if (toks[j].kind === "close" && --d === 0) return j;
    }
    return toks.length - 1;
  };
  const skip = (j) => {
    while (j < toks.length && toks[j].kind === "space") j++;
    return j;
  };
  toks.forEach((t, ti) => {
    if (!t.arity) return;
    let j = skip(ti + 1);
    if (t.name === "sqrt" && toks[j]?.s === "[") {
      toks[j].argOpen = true;
      while (j < toks.length && toks[j].s !== "]") j++;
      if (toks[j]) toks[j].optClose = true;
      j = skip(j + 1);
    }
    for (let a = 0; a < t.arity && j < toks.length; a++) {
      j = skip(j);
      if (toks[j].kind === "open") {
        const e = match(j);
        toks[j].argOpen = true;
        toks[j].keys = /frac$/.test(t.name) && a === 1 ? ["/"] : ["("];
        toks[e].keys = [")"];
        j = e + 1;
      } else {
        toks[j].argTok = true;
        j++;
      }
    }
  });
  return toks;
}

/** Ali je med žetonoma i−1 in i lahko samostojen atom (kazalec), ne da bi spremenil zapis? */
export function canInsert(toks, i) {
  let a = i - 1;
  while (a >= 0 && toks[a].kind === "space") a--;
  let b = i;
  while (b < toks.length && toks[b].kind === "space") b++;
  const P = toks[a];
  const N = toks[b];
  if (P && (P.kind === "prefix" || P.optClose)) return false;
  if (N && (N.argOpen || N.argTok || N.kind === "limits")) return false;
  // pred ^ in _ le za navadnim znakom (potenca se nato drži kazalca, osnova ostane ista); nikoli za ∫, lim
  // ne med mejama ∑_{…}^{…} (ali x_{1}^{2}): zgornja meja bi se prijela kazalca (AUDIT-003)
  if (N && (N.s === "^" || N.s === "_") && (!P || /^(open|close|bigop|limits|sep)$/.test(P.kind))) return false;
  return true;
}

// ---------- ujemanje besedila in TeX ----------

const SUP = { "⁰": "0", "¹": "1", "²": "2", "³": "3", "⁴": "4", "⁵": "5", "⁶": "6", "⁷": "7", "⁸": "8", "⁹": "9", "⁻": "-", "⁺": "+" };
// grške črke kot v zapisu (math.js TEXVAR): kazalec za »α« je za \alpha (prej pred njo; pregled #974)
const TKEY = { "θ": "theta", "α": "alpha", "β": "beta", "γ": "gamma", "δ": "delta", "λ": "lambda", "μ": "mu", "φ": "varphi", "ω": "omega", "σ": "sigma", "ρ": "rho", "ε": "varepsilon", "τ": "tau", "π": "pi", "→": "→", "√": "sqrt", "∛": "sqrt", "∫": "int", "∑": "sum", "∏": "prod", "×": "*", "·": "*", "⋅": "*", "÷": "/", "−": "-", ",": ".", "∞": "∞" };

function textAtoms(s, hole) {
  const out = [];
  for (let i = 0; i < s.length; i++) {
    if (hole && s.startsWith(hole, i) && !/\d/.test(s[i - 1] || "") && !/\d/.test(s[i + hole.length] || "")) {
      out.push({ k: "□", s: i, e: i + hole.length });
      i += hole.length - 1;
      continue;
    }
    const c = s[i];
    if (/\s/.test(c)) continue;
    // enota ⟦km⟧ je en žeton zapisa (\operatorname{km}): vsi njeni ključi pokrivajo cel žeton, da je kazalec le pred
    // ali za njo (public/graph/enote.js)
    if (c === OPEN) {
      const e = s.indexOf(CLOSE, i + 1);
      if (e > 0) {
        for (const k of unitKeys(s.slice(i + 1, e))) out.push({ k, s: i, e: e + 1 });
        i = e;
        continue;
      }
    }
    // x³ ali x⁻¹: potenca kot ^(…), da se kazalec za njo postavi ZA eksponent
    const keys = c in SUP ? (s[i - 1] in SUP ? "" : "^(") + SUP[c] + (s[i + 1] in SUP ? "" : ")") : TKEY[c] ?? c;
    for (const k of keys) out.push({ k, s: i, e: i + 1 });
  }
  return out;
}

/**
 * Atomi besedila v vrstnem redu zapisa (AUDIT-003). Kjer zapis argumente prestavi, jih prestavimo tudi tu, da
 * ujemanje (align) poveže vsako režo s pravim delom zapisa:
 * ∫(f; a; b) → \int_{a}^{b} f\,dx, limita(f; x; a) → \lim_{x\to a} f, integriraj(f; x) → \int f\,dx.
 * Oklepaji in podpičja teh predlog v zapisu niso vidni, zato nimajo atomov; zaklepaj dobi »d x«, da je kazalec za
 * predlogo za dx (ne pred njim). Atomi obdržijo svoje položaje v besedilu (s, e), spremeni se le vrstni red.
 */
const SUP_CH = /[⁰¹²³⁴⁵⁶⁷⁸⁹⁻⁺]/;
function visualOrder(s, A, names = null) {
  const alias = new Map();
  const at = new Map();
  for (const a of A) at.has(a.s) ? at.get(a.s).push(a) : at.set(a.s, [a]);
  const closeOf = (o) => {
    let d = 0;
    for (let j = o; j < s.length; j++) {
      if (OPENERS.includes(s[j])) d++;
      else if (CLOSERS.includes(s[j]) && --d === 0) return j;
    }
    return -1;
  };
  // reže med oklepajem o in zaklepajem c: [[od, do), …]
  const slots = (o, c) => {
    const cut = [o];
    let d = 0;
    for (let j = o + 1; j < c; j++) {
      if (OPENERS.includes(s[j])) d++;
      else if (CLOSERS.includes(s[j])) d--;
      else if (s[j] === ";" && d === 0) cut.push(j);
    }
    cut.push(c);
    const g = cut.slice(0, -1).map((b, k) => [b + 1, cut[k + 1]]);
    // presledki na robu reže: kazalec je na začetku oziroma koncu njene vsebine (»limita(□; x; )«)
    for (const [b, e] of g) {
      let x = b;
      while (x < e && /\s/.test(s[x])) x++;
      for (let q = b; q < x && x < e; q++) alias.set(q, x);
      let y = e;
      while (y > x && /\s/.test(s[y - 1])) y--;
      for (let q = y + 1; q <= e && y > x; q++) alias.set(q, y);
    }
    return g;
  };
  const out = [];
  let moved = false;
  const walk = (lo, hi) => {
    for (let i = lo; i < hi; ) {
      if (s[i] === "∫" && s[i + 1] === "(") {
        const c = closeOf(i + 1);
        const g = c > 0 && c < hi ? slots(i + 1, c) : null;
        if (g?.length === 3) {
          out.push(...(at.get(i) || []));
          alias.set(i + 1, i + 2); // med ∫ in oklepajem = začetek integranda
          walk(...g[1]);
          walk(...g[2]);
          walk(...g[0]);
          // zaklepaj je »d x« oziroma »d t« (∫(t²; 0; 2) je po t, AUDIT-085): kazalec na koncu je za dt, ne med d in t
          const v = intVar(s.slice(...g[0]), names, `${s.slice(...g[1])} ${s.slice(...g[2])}`);
          out.push({ k: "d", s: c, e: c + 1 }, ...[...(TKEY[v] ?? v)].map((k) => ({ k, s: c, e: c + 1 })));
          moved = true;
          i = c + 1;
          continue;
        }
      }
      // sin(x)² in sin(x)^(2): zapis je \sin^{2}\left(x\right) – potenca pred oklepajem; kazalec za ² je za oklepajem
      const fn = /^(?:arcsin|arccos|arctan|sinh|cosh|tanh|sin|cos|tan|cot|ln|log)\(/.exec(s.slice(i));
      if (fn && !/[A-Za-z]/.test(s[i - 1] || "")) {
        const o = i + fn[0].length - 1;
        const c = closeOf(o);
        let e = -1;
        if (c > 0 && c < hi) {
          if (SUP_CH.test(s[c + 1] || "")) {
            e = c + 1;
            while (SUP_CH.test(s[e] || "")) e++;
          } else if (s[c + 1] === "^" && s[c + 2] === "(") {
            const cc = closeOf(c + 2);
            if (cc > 0 && cc < hi) e = cc + 1;
          }
        }
        if (e > 0) {
          for (let k = i; k < o; k++) out.push(...(at.get(k) || []));
          walk(c + 1, e);
          walk(o, c);
          // zaklepaj »konča« tudi potenco: kazalec na koncu (za ²) je za oklepajem, kjer je v zapisu konec
          out.push(...(at.get(c) || []).map((x) => ({ ...x, e })));
          moved = true;
          i = e;
          continue;
        }
      }
      // root(x; n) → ⁿ√x in logb(x; b) → log_b x: drugi argument je v zapisu pred prvim (AUDIT-022);
      // tudi za črko (xroot(3; 8) = x·⁸√3): razčlenjevalnik ime loči od črke pred njim
      if (s.startsWith("root(", i) || s.startsWith("logb(", i)) {
        const o = i + 4;
        const c = closeOf(o);
        const g = c > 0 && c < hi ? slots(o, c) : null;
        if (g?.length === 2) {
          // ime: pri korenu je v zapisu \sqrt (ključi s, q, r, t), pri logb \log
          if (s[i] === "r") out.push(...[..."sqrt"].map((k) => ({ k, s: i, e: o })));
          else for (let q = i; q < o; q++) out.push(...(at.get(q) || []));
          for (let q = i + 1; q <= o; q++) alias.set(q, o + 1); // v imenu = začetek prvega argumenta
          walk(...g[1]);
          // oklepaj in zaklepaj besedila sta oklepaja korenjenca oziroma logaritmanda: ⁿ√{x}, log_b(x)
          out.push(...(at.get(o) || []));
          walk(...g[0]);
          out.push(...(at.get(c) || []));
          moved = true;
          i = c + 1;
          continue;
        }
      }
      // limita in integriraj: tudi sredi izraza (2·limita(…), AUDIT-071), ne le kot cel vnos
      const lm = /^(?:limita|limit|integriraj|integrate)\s*\(/i.exec(s.slice(i, hi));
      let cmd = null;
      if (lm && !/[A-Za-zčšž]/.test(s[i - 1] || "")) {
        const cc = closeOf(i + lm[0].length - 1);
        try {
          cmd = parseCommand(s.slice(i, cc > 0 ? cc + 1 : hi));
        } catch {}
      }
      if (cmd && (cmd.op === "limit" || cmd.op === "integrate")) {
        const o = i + lm[0].length - 1;
        const c = closeOf(o);
        const g = c > 0 && c < hi ? slots(o, c) : null;
        const ne = i + lm[0].replace(/\s*\($/, "").length;
        // v imenu ukaza ali tik pred oklepajem = začetek prve reže (ime se ne razbije)
        const inName = () => { for (let q = i + 1; q <= o; q++) alias.set(q, o + 1); };
        if (g && cmd.op === "limit" && g.length === 3) {
          inName();
          out.push(...[..."lim"].map((k) => ({ k, s: i, e: ne })));
          walk(...g[1]);
          walk(...g[2]);
          walk(...g[0]);
          // za zaklepajem je kazalec za telesom limite (zadnja stvar v zapisu)
          alias.set(c + 1, g[0][1]);
          moved = true;
          i = c + 1;
          continue;
        }
        if (g && cmd.op === "integrate" && g.length <= 2) {
          inName();
          out.push(...[..."int"].map((k) => ({ k, s: i, e: ne })));
          walk(...g[0]);
          if (g[1] && s.slice(...g[1]).trim()) {
            out.push({ k: "d", s: g[1][0] - 1, e: g[1][0] });
            walk(...g[1]);
          } else out.push({ k: "d", s: c, e: c + 1 }, { k: "x", s: c, e: c + 1 });
          moved = true;
          i = c + 1;
          continue;
        }
      }
      out.push(...(at.get(i) || []));
      i++;
    }
  };
  walk(0, s.length);
  return { A: moved ? out : A, alias };
}

/**
 * abs(…) je v zapisu |…|: oklepaj in zaklepaj dobita ključ »|«, da se ujameta s \left| in \right|. Sicer kazalec na
 * koncu »abs(x−1)« stoji v zapisu znotraj črt (|x−1‸|), vnos pa gre zunaj (AUDIT-048).
 */
function absBars(s, A) {
  const bar = new Set();
  for (const m of s.matchAll(/(?<![A-Za-z])abs\s*\(/g)) {
    const o = m.index + m[0].length - 1;
    bar.add(o);
    const c = closeAt(s, o);
    if (c >= 0) bar.add(c);
  }
  return bar.size ? A.map((a) => (bar.has(a.s) && (a.k === "(" || a.k === ")") ? { ...a, k: "|" } : a)) : A;
}

function texAtoms(toks) {
  const out = [];
  toks.forEach((t, ti) => t.keys.forEach((k, n) => out.push({ k, t: ti, first: n === 0, last: n === t.keys.length - 1 })));
  return out;
}

/** Najdaljše skupno podzaporedje ključev: za vsak atom besedila indeks atoma TeX ali −1. */
function align(A, B) {
  const n = A.length;
  const m = B.length;
  const W = m + 1;
  const dp = new Uint16Array((n + 1) * W);
  for (let i = n - 1; i >= 0; i--)
    for (let j = m - 1; j >= 0; j--) dp[i * W + j] = A[i].k === B[j].k ? dp[(i + 1) * W + j + 1] + 1 : Math.max(dp[(i + 1) * W + j], dp[i * W + j + 1]);
  const to = new Array(n).fill(-1);
  for (let i = 0, j = 0; i < n && j < m; ) {
    if (A[i].k === B[j].k && dp[i * W + j] === dp[(i + 1) * W + j + 1] + 1) to[i++] = j++;
    else if (dp[(i + 1) * W + j] >= dp[i * W + j + 1]) i++;
    else j++;
  }
  return to;
}

/** Globina zavitih oklepajev {} pred žetonom i. */
function depthAt(toks, i) {
  let d = 0;
  for (let k = 0; k < i; k++) d += toks[k].kind === "open" ? 1 : toks[k].kind === "close" ? -1 : 0;
  return d;
}

// Žetona [open, close), med katerima sme stati \left( … \right.: na isti globini {} in okolij (\begin … \end), brez
// zapiranja skupine vmes. Ukaz sredi izraza je ena skupina ({\lim…}, {\det\begin{pmatrix}…\end{pmatrix}}): če prvi in
// zadnji atom v oklepaju nista v isti skupini, se meji razširita na celo skupino (2·(limita(…), (det([[1;2];[3;4]])).
function parenSpan(toks, open, close) {
  const step = (t) => (t.kind === "open" || /^\\begin\b/.test(t.s) ? 1 : t.kind === "close" || /^\\end\b/.test(t.s) ? -1 : 0);
  const lvl = [0];
  for (const t of toks) lvl.push(lvl.at(-1) + step(t));
  if (open >= close) return null;
  let min = Math.min(lvl[open], lvl[close]);
  for (let j = open; j < close; j++) min = Math.min(min, lvl[j]);
  for (let target = min; target >= 0; target--) {
    let a = open;
    while (a > 0 && lvl[a] > target) a--;
    let b = close;
    while (b < toks.length && lvl[b] > target) b++;
    if (lvl[a] !== target || lvl[b] !== target) return null;
    // ne čez celice matrike ali vrstice sistema (& in \\ na isti globini): oklepaj gre okoli cele matrike
    let cell = false;
    for (let j = a; j < b && !cell; j++) cell = lvl[j] === target && (toks[j].s === "&" || toks[j].s === "\\\\");
    if (!cell && canInsert(toks, a) && canInsert(toks, b)) return [a, b];
  }
  return null;
}

/** TeX z vstavljenimi \left( in \right. za učenčeve odprte oklepaje, ki jih je previewTex odstranil; null, če ni kaj vstaviti. */
function openParens(end, A, to, toks) {
  const stack = [];
  const ins = []; // [indeks žetona, vrstni red (zaklepaj pred oklepajem), niz]
  A.forEach((a, i) => {
    if (a.k === "(" || a.k === "[") stack.push(i);
    else if ((a.k === ")" || a.k === "]") && stack.length) {
      const o = stack.pop();
      // učenčev zaklepaj ali oklepaj, ki je v zapisu že viden; end = konec učenčevega besedila v dokončanem
      // (okvirčki pred njim premaknejo položaje: det([[; ]; [; ]]) je bil zaprt, a je dobil \left( v matriki, AUDIT-020)
      if (a.s < end || to[o] >= 0) return;
      let first = -1;
      for (let j = o + 1; j < i; j++) if (to[j] >= 0) { first = j; break; }
      let last = -1;
      for (let j = i - 1; j > o; j--) if (to[j] >= 0) { last = j; break; }
      if (first < 0 || last < 0) return;
      const r = parenSpan(toks, texAtoms(toks)[to[first]].t, texAtoms(toks)[to[last]].t + 1);
      if (!r) return;
      ins.push([r[0], 1, `\\left${A[o].k} `], [r[1], 0, "\\right."]);
    }
  });
  if (!ins.length) return null;
  ins.sort((x, y) => y[0] - x[0] || y[1] - x[1]);
  const parts = toks.map((t) => t.s);
  for (const [at, , str] of ins) parts.splice(at, 0, str);
  return parts.join("");
}

/**
 * Pripravi zapis vnosa (brez kazalca). `render(text)` vrne TeX dokončanega besedila (privzeto liveTex z env).
 * Vrne { ok, tex, ... } za caretTex in caretStops.
 */
export function entryBase(text, env = {}, render = (s) => liveTex(s, env)) {
  const raw = String(text ?? "");
  if (!raw.trim()) return null;
  const hole = ["7777", "8888", "9999", "6666", "5555", "4444"].find((h) => !raw.includes(h)) || "";
  const done = complete(raw, hole);
  let tex = null;
  try {
    tex = render(done.text);
  } catch {}
  if (!tex) return { ok: false, raw };
  let toks = lex(tex, hole);
  const names = new Set([...Object.keys(env.vars || {}), ...Object.keys(env.funcs || {})]);
  const { A, alias } = visualOrder(done.text, absBars(done.text, textAtoms(done.text, hole)), names);
  let B = texAtoms(toks);
  let to = align(A, B);
  // oklepaj, ki ga je učenec odprl, previewTex pa ga je kot nepotrebnega odstranil, mora ostati viden:
  // \left( … \right. (zaklepaj, ki ga je dodal complete, ni izrisan, da se vidi, da je oklepaj odprt)
  const fix = openParens(done.at(raw.length), A, to, toks);
  if (fix) {
    tex = fix;
    toks = lex(tex, hole);
    B = texAtoms(toks);
    to = align(A, B);
  }
  // položaj kazalca → mesto v žetonih (najbližji ujeti atom levo ali desno, kjer je atom lahko samostojen)
  const place = (p) => {
    const q0 = done.at(p);
    const q = alias.get(q0) ?? q0;
    const c = [];
    A.forEach((a, i) => {
      if (to[i] < 0) return;
      const b = B[to[i]];
      if (a.e <= q && b.last) c.push([q - a.e, 0, -i, b.t + 1]);
      if (a.s >= q && b.first) c.push([a.s - q, 1, i, b.t]);
    });
    // najbližji atom; pri enaki razdalji levi, med levimi zadnji (x³| je za eksponentom, ne v njem)
    c.sort((x, y) => x[0] - y[0] || x[1] - y[1] || x[2] - y[2]);
    let rank = 0;
    for (const [dist, , , at] of c) {
      // preslikan položaj (v imenu ukaza, za zaklepajem limite) ni nikoli glavni položaj mesta
      if (canInsert(toks, at)) return { at, rank, dist: dist + (q !== q0 ? 1e3 : 0) };
      rank++;
    }
    return { at: q === 0 ? 0 : toks.length, rank: 99, dist: 99 };
  };
  return { ok: true, raw, tex, toks, place, hole };
}

const join = (base, ins) => {
  let s = "";
  base.toks.forEach((t, i) => {
    if (ins.has(i)) s += ins.get(i);
    s += t.kind === "hole" ? HOLE : t.s;
  });
  if (ins.has(base.toks.length)) s += ins.get(base.toks.length);
  return s;
};

/** TeX zapisa s kazalcem na položaju p (v izvirnem besedilu). */
export function caretTex(base, p) {
  if (!base) return null;
  if (!base.ok) {
    // nerazčlenljivo: besedilo v matematični pisavi, kazalec na mestu
    const esc = (x) => x.replace(/[\\{}$&#^_%~]/g, (c) => `\\${c === "\\" ? "textbackslash " : c}`);
    const at = Math.max(0, Math.min(base.raw.length, p));
    return `\\text{${esc(base.raw.slice(0, at))}}${CARET}\\text{${esc(base.raw.slice(at))}}`;
  }
  // kazalec na začetku indeksa korena (xroot(|;)): \sqrt[{kazalec}□] KaTeX zavrne, zato indeks v eno skupino
  return optGroups(join(base, new Map([[base.place(p).at, CARET]])));
}

/** Vsa različna mesta kazalca: [{ p, at }] (za vsako mesto najbolj naraven položaj v besedilu). */
export function caretStops(base) {
  if (!base?.ok) return [];
  const best = new Map();
  for (let p = 0; p <= base.raw.length; p++) {
    if (tokenAround(base.raw, p)) continue; // nikoli sredi enote ⟦k|m⟧ (enote.js)
    const { at, rank, dist = 0 } = base.place(p);
    const b = best.get(at);
    // mesto dobi položaj, ki se z njim ujema najbolje (najmanjši rang, nato najmanjša razdalja do atoma):
    // dotik na spodnjo mejo ∫ da položaj v spodnji meji, ne v integrandu (AUDIT-003)
    if (!b || rank < b.rank || (rank === b.rank && dist < b.dist)) best.set(at, { p, at, rank, dist });
  }
  // mesto, ki ga doseže le preslikan položaj (za praznim telesom limite), ni merilna točka: tam bi vnos šel za ukaz
  return [...best.values()].filter((s) => s.dist < 1e3).sort((x, y) => x.p - y.p);
}

/**
 * TeX z merilno točko (htmlData evk-p) na vsakem mestu kazalca: dotik na lep zapis → položaj v besedilu.
 * Točka je 0,4 em visoka (nižja od x in števk): ne spremeni višine zapisa (gnezdeni ulomki), točke števca in imenovalca
 * pa se navpično ne prekrivajo (z \smash so se in dotik na števec, ki ga Chromium premakne ~8 px, je padel v imenovalec).
 */
export function stopsTex(base) {
  // dotik nikoli ne postavi kazalca sredi imena ali odpirala (»d|/dx(«, »sin|(«): tam bi vnos ime pokvaril (AUDIT-004)
  // mesto v odpiralu, ki je v zapisu isto kot začetek odpirala (pred |x| iz »abs(«), dobi začetek, ne izgine (AUDIT-048)
  const stops = caretStops(base)
    .map((s) => {
      const o = openerAround(base.raw, s.p)?.[0];
      if (!(o < s.p)) return s;
      // za »×10« (pred ^): dotik na 0 postavi kazalec pred eksponent, ne za celo predlogo (AUDIT-048)
      if (s.p === o + 3 && base.raw.startsWith("×10^(", o)) return { ...s, p: o + 5 };
      return base.place(o).at === s.at ? { ...s, p: o } : null;
    })
    .filter(Boolean);
  return optGroups(join(base, new Map(stops.map((s) => [s.at, `{\\htmlData{evk-p=${s.p}}{\\rule{0em}{0.4em}}}`]))));
}
// KaTeX: neobvezni argument, ki se začne z »{«, je ena skupina (\sqrt[{a}8]{3} je napaka); merilna točka pred indeksom
// korena (root(3; 8), AUDIT-022) zato ovije cel indeks v svojo skupino: \sqrt[{{…}8{…}}]{3}
function optGroups(tex) {
  let out = "";
  let i = 0;
  for (let k = tex.indexOf("\\sqrt[", i); k >= 0; k = tex.indexOf("\\sqrt[", i)) {
    const a = k + 6;
    let d = 0;
    let e = a;
    for (; e < tex.length; e++) {
      if (tex[e] === "\\") e++;
      else if (tex[e] === "{") d++;
      else if (tex[e] === "}") d--;
      else if (tex[e] === "]" && d === 0) break;
    }
    const inner = optGroups(tex.slice(a, e)); // tudi koren v indeksu korena
    out += tex.slice(i, a) + (inner.startsWith("{") ? `{${inner}}` : inner);
    i = e;
  }
  return out + tex.slice(i);
}

/** Zapis vnosa s kazalcem: { ok, tex } ali null za prazen vnos. */
export function entryTex(text, caret = String(text ?? "").length, env = {}, render) {
  const base = entryBase(text, env, render);
  return base && { ok: base.ok, tex: caretTex(base, caret) };
}

/** Zapis brez kazalca in brez okvirčkov (za preverjanje): odstrani vstavljeni kazalec. */
export const stripCaret = (tex) => tex.split(CARET).join("");

// vodoravni okvirji vidnih znakov zapisa (brez kazalca) po vrsti
export function glyphBoxes(root) {
  const out = [];
  const w = document.createTreeWalker(root.querySelector(".katex-html") || root, NodeFilter.SHOW_TEXT);
  for (let n; (n = w.nextNode()); ) {
    if (n.parentElement.closest(".sc-caret")) continue;
    for (let k = 0; k < n.data.length; k++) {
      if (!n.data[k].trim()) continue;
      const r = document.createRange();
      r.setStart(n, k);
      r.setEnd(n, k + 1);
      const b = r.getBoundingClientRect();
      if (b.width > 0) out.push([b.left, b.right]);
    }
  }
  return out;
}
// x v prvem izrisu → x v drugem: znotraj znaka sorazmerno, med znakoma sorazmerno, zunaj premik najbližjega
export function mapX(x, A, B) {
  if (!A.length || A.length !== B.length) return x;
  const lin = (x, a0, a1, b0, b1) => (a1 - a0 > 0.5 ? b0 + ((x - a0) * (b1 - b0)) / (a1 - a0) : b0 + (x - a0));
  const idx = A.map((_, i) => i).sort((i, j) => A[i][0] - A[j][0]);
  const first = idx[0], last = idx.at(-1);
  if (x <= A[first][0]) return B[first][0] + (x - A[first][0]);
  if (x >= A[last][1]) return B[last][1] + (x - A[last][1]);
  for (const i of idx) if (A[i][0] <= x && x <= A[i][1]) return lin(x, A[i][0], A[i][1], B[i][0], B[i][1]);
  for (let k = 0; k + 1 < idx.length; k++) {
    const i = idx[k], j = idx[k + 1];
    if (A[i][1] <= x && x <= A[j][0]) return lin(x, A[i][1], A[j][0], B[i][1], B[j][0]);
  }
  return x;
}

// ---------- brisanje in premik kazalca (AUDIT-004) ----------
// Ena pot za zaslonsko ⌫ in strojni Backspace/Delete: ime funkcije ali ukaza se nikoli ne razpolovi, predloga
// (∫(f;a;b), d/dx(…), limita(…), ∑_(…)^(…), det([[…]])) ne pusti ostankov (»integriraj)«, »;;)«, »)«).

const esc = (x) => x.replace(/[.*+?^${}()|[\]\\/]/g, "\\$&");
const WORDS = [...new Set([...BUILTINS, ...COMMAND_NAMES, "Ans"])].filter((w) => w.length > 1).sort((a, b) => b.length - a.length);
// odpiralo predloge ali funkcije, ki se konča z oklepajem
const OPENER = new RegExp(`(?:×10\\^\\(|[∑∏]_\\(|d\\/dx\\(|[√∛∫]\\(|\\^\\(|_\\(|(?:${WORDS.map(esc).join("|")})\\s*\\()$`, "u");
const OPENER_AT = new RegExp(`^(?:×10\\^\\(|[∑∏]_\\(|d\\/dx\\(|[√∛∫]\\(|(?:${WORDS.map(esc).join("|")})\\s*\\()`, "u");
const WORD_CHAR = /[A-Za-zčšž]/;
/** Dolžina odpirala (»limita(«, »sin(«, »∫(« …) na mestu o v besedilu vnosa ali 0 (AUDIT-115: dotik na ime). */
export function openerLen(raw, o) {
  const m = OPENER_AT.exec(String(raw ?? "").slice(o));
  return m ? m[0].length : 0;
}
// mesta, kjer kazalec ne sme stati (sredi imena ali odpirala). »×10^(« iz tipke ×10ˣ je enota kot ime: kazalec v »10« bi
// tiho spremenil število (2×1|0^(5) + ⌫ → 2×0^(5) = 0; AUDIT-048)
const OPENERS_ALL = new RegExp(`×10\\^\\(|[∑∏]_\\(|d\\/dx\\(|[√∛∫]\\(|(?:${WORDS.map(esc).join("|")})\\s*\\(`, "gu");

/** Zaklepaj za oklepajem na o (ali -1, če ni zaprt). */
function closeAt(s, o) {
  let d = 0;
  for (let j = o; j < s.length; j++) {
    if (OPENERS.includes(s[j])) d++;
    else if (CLOSERS.includes(s[j]) && --d === 0) return j;
  }
  return -1;
}
/** Reže med oklepajem o in zaklepajem c (c = -1: do konca). */
function slotsOf(s, o, c) {
  const end = c < 0 ? s.length : c;
  const out = [];
  let d = 0;
  let b = o + 1;
  for (let j = o + 1; j < end; j++) {
    if (OPENERS.includes(s[j])) d++;
    else if (CLOSERS.includes(s[j])) d--;
    else if (s[j] === ";" && d === 0) {
      out.push([b, j]);
      b = j + 1;
    }
  }
  out.push([b, end]);
  return out;
}
/** Najbližji odprt oklepaj levo od p (indeks) in odpiralo pred njim. */
function enclosing(s, p) {
  let d = 0;
  for (let j = p - 1; j >= 0; j--) {
    if (CLOSERS.includes(s[j])) d++;
    else if (OPENERS.includes(s[j])) {
      if (d === 0) {
        const m = OPENER.exec(s.slice(0, j + 1));
        return { o: j, start: m ? j + 1 - m[0].length : j, name: m ? m[0].replace(/\s*\($/, "") : s[j] };
      }
      d--;
    }
  }
  return null;
}
// predloge s stalnim številom rež: ločila se ne briše (∫(x;0) ni več integral), ⌫ gre v prejšnjo režo
const FIXED = (name) => name === "∫" || name === "[" || /^(limita|limit|lim|taylor)$/i.test(name);
const blank = (s, [a, b]) => !s.slice(a, b).replace(/[[\];\s]/g, "");
// privzete vrednosti predlog (sci.js anaKeys) štejejo kot prazne: prazno »limita(□; x; □)« se izbriše kot celota
const DEFAULTS = { limita: [, "x"], limit: [, "x"], lim: [, "x"], taylor: [, "x", "0", "5"] };
const emptySlot = (s, name, x, k) => blank(s, x) || s.slice(...x).trim() === DEFAULTS[name.toLowerCase()]?.[k];
const done = (text, pos) => ({ text, pos });

/** Ime (ali »Ans«), v katerem je položaj p (strogo znotraj), ali null: { start, end }. */
function wordAround(s, p) {
  if (!WORD_CHAR.test(s[p - 1] || "") || !WORD_CHAR.test(s[p] || "")) return null;
  let b = p;
  while (b < s.length && WORD_CHAR.test(s[b])) b++;
  let a = p;
  while (a > 0 && WORD_CHAR.test(s[a - 1])) a--;
  const run = s.slice(a, b);
  const x = WORDS.find((w) => run.endsWith(w) && b - w.length < p);
  return x ? { start: b - x.length, end: b } : null;
}

/** Odpiralo (ime z oklepajem, ∫(, d/dx( …), ki vsebuje položaj p ali se na njem začne: [začetek, konec) ali null. */
function openerAround(s, p) {
  for (const m of s.matchAll(OPENERS_ALL)) if (m.index <= p && p < m.index + m[0].length) return [m.index, m.index + m[0].length];
  return null;
}

/** Odstrani predlogo z odpiralom [start, o] in zaklepajem c; ohrani vsebino prve reže. */
function unwrap(s, start, o, c, keep) {
  const end = c < 0 ? s.length : c + 1;
  const inner = keep ? s.slice(o + 1, keep[1]) : "";
  return done(s.slice(0, start) + inner + s.slice(end), start);
}

/**
 * Izbira [s, e) razširjena tako, da ne zajame le dela imenovane predloge (∫(, sin(, limita(, d/dx(, √( …; AUDIT-039):
 * izbira je v eni reži, zajame celo predlogo ali je zunaj nje; sicer se razširi na celo predlogo z imenom. Navadni
 * oklepaji se ne razširijo (j, 24. 11.): pri njih deleteSpan obdrži oklepaj, ki bi ostal brez para. Vrne [s, e].
 */
export function selectionSpan(text, s, e) {
  const t = String(text ?? "");
  let a = Math.max(0, Math.min(s, e));
  let b = Math.min(t.length, Math.max(s, e));
  if (a === b) return [a, b];
  // enota ⟦km⟧ je cela ali je ni
  for (const u of unitTokens(t)) {
    if (u.start < a && a < u.end) a = u.start;
    if (u.start < b && b < u.end) b = u.end;
  }
  for (let changed = true, guard = 0; changed && guard < 50; guard++) {
    changed = false;
    for (let o = 0; o < t.length; o++) {
      if (!OPENERS.includes(t[o])) continue;
      const m = OPENER.exec(t.slice(0, o + 1));
      if (!m) continue; // navaden oklepaj ali [ matrike: brez razširitve
      const start = o + 1 - m[0].length;
      const c = closeAt(t, o);
      const end = c < 0 ? t.length : c + 1;
      if (b <= start || a >= end || (a <= start && b >= end)) continue; // zunaj ali cela
      if (slotsOf(t, o, c).some(([x, y]) => a >= x && b <= y)) continue; // v eni reži
      a = Math.min(a, start);
      b = Math.max(b, end);
      changed = true;
    }
  }
  return [a, b];
}

/**
 * Izbriše izbiro [s, e) (razširjeno s selectionSpan); oklepaj ali zaklepaj, katerega par je zunaj izbire, ostane
 * (»(1+2)·3«, izbrano »(1« → »(+2)·3«). pos: mesto prvega izbrisanega znaka (tja gre vnos čez izbiro).
 */
export function deleteSpan(text, s, e) {
  const t = String(text ?? "");
  const [a, b] = selectionSpan(t, s, e);
  const keep = new Set();
  for (let i = a; i < b; i++) {
    if (OPENERS.includes(t[i])) {
      const c = closeAt(t, i);
      if (c >= b) keep.add(i);
    } else if (CLOSERS.includes(t[i])) {
      let d = 0;
      let o = -1;
      for (let j = i; j >= 0; j--) {
        if (CLOSERS.includes(t[j])) d++;
        else if (OPENERS.includes(t[j]) && --d === 0) {
          o = j;
          break;
        }
      }
      if (o >= 0 && o < a) keep.add(i);
    }
  }
  let out = t.slice(0, a);
  let pos = -1;
  let afterOpen = -1; // za ohranjenim oklepajem: vnos gre v oklepaj (»2+(3« izbrano, 4 → »(4+4)«)
  for (let i = a; i < b; i++) {
    if (keep.has(i)) {
      out += t[i];
      if (OPENERS.includes(t[i])) afterOpen = out.length;
    } else if (pos < 0) pos = out.length;
  }
  return done(out + t.slice(b), afterOpen >= 0 ? afterOpen : pos < 0 ? out.length : pos);
}

/** ⌫: { text, pos } po brisanju levo od kazalca (s, e: izbira). */
function backspaceRaw(text, s, e = s) {
  const t = String(text ?? "");
  if (s !== e) return deleteSpan(t, s, e);
  if (s <= 0) return done(t, 0);
  // enota ⟦km⟧ gre cela (kazalec v njej šteje kot za njo)
  const ut = tokenAround(t, s);
  if (ut) s = ut.end;
  if (t[s - 1] === CLOSE) {
    const o = t.lastIndexOf(OPEN, s - 1);
    if (o >= 0) return done(t.slice(0, o) + t.slice(s), o);
  }
  // kazalec sredi odpirala (»integr|iraj(«, »sin|(«, »d/d|x(«, »∫|(«): kot da je za njegovim oklepajem
  const inOp = openerAround(t, s);
  if (inOp && inOp[0] < s) s = inOp[1];
  // sredi imena brez oklepaja (»An|s«): ime gre celo
  const w = wordAround(t, s);
  if (w && !/^\s*\(/.test(t.slice(w.end))) return done(t.slice(0, w.start) + t.slice(w.end), w.start);
  const before = t.slice(0, s);
  const op = OPENER.exec(before);
  if (op) {
    const start = s - op[0].length;
    const o = s - 1;
    const c = closeAt(t, o);
    // ^( v ∑_(…)^(…): na začetku zgornje meje gre ⌫ na konec spodnje
    if (op[0] === "^(" && /[∑∏]_\([^()]*\)$/.test(t.slice(0, start))) return done(t, start - 1);
    if (/^[∑∏]_\($/.test(op[0])) {
      const up = /^\^\(/.test(t.slice(c + 1)) ? closeAt(t, c + 2) : -2;
      const body = up >= 0 ? t.slice(up + 1) : "";
      if (c >= 0 && up >= 0 && blank(t, [c + 3, up]) && !body.trim()) return done(t.slice(0, start), start);
      if (c < 0 || up === -2) return done(t.slice(0, start) + t.slice(c < 0 ? t.length : c + 1), start);
      return done(t, start); // izpolnjena vsota: kazalec pred ∑, nič se ne izbriše
    }
    // ×10^(…) je enota: gre cela z eksponentom (vsebina »5« brez ×10 bi spremenila število: 2×10^(5) → 25; AUDIT-048)
    if (op[0] === "×10^(") return done(t.slice(0, start) + t.slice(c < 0 ? t.length : c + 1), start);
    const slots = slotsOf(t, o, c);
    const name = op[0].replace(/\s*\($/, "");
    if (slots.slice(1).every((x, k) => emptySlot(t, name, x, k + 1))) return unwrap(t, start, o, c, blank(t, slots[0]) ? null : slots[0]);
    return done(t, start); // druge reže niso prazne: kazalec gre pred predlogo, nič se ne izbriše
  }
  // [ matrike: prazna matrika (tudi v det(…), inverz(…)) gre kot celota, izpolnjena ostane, kazalec gre pred njo
  if (t[s - 1] === "[") {
    // začetek druge vrstice: na konec prejšnje vrstice
    let j = s - 2;
    while (j >= 0 && /\s/.test(t[j])) j--;
    if (t[j] === ";") {
      let k = j - 1;
      while (k >= 0 && /\s/.test(t[k])) k--;
      if (t[k] === "]") return done(t, k);
    }
    let o = s - 1;
    for (let enc = enclosing(t, o); enc && enc.name === "["; enc = enclosing(t, o)) o = enc.o;
    const enc = enclosing(t, o);
    const c = closeAt(t, o);
    if (enc && enc.start < o && enc.o === o - 1 && closeAt(t, enc.o) === (c < 0 ? -1 : c + 1)) {
      if (blank(t, [o, c < 0 ? t.length : c + 1])) return backspaceRaw(t, enc.o + 1);
      return done(t, enc.start);
    }
    if (blank(t, [o, c < 0 ? t.length : c + 1])) return done(t.slice(0, o) + t.slice(c < 0 ? t.length : c + 1), o);
    return done(t, o);
  }
  // zaklepaj se ne briše posamič (predloga ali oklepaj bi razpadla): kazalec gre v oklepaj
  if (CLOSERS.includes(t[s - 1])) return done(t, s - 1);
  // navaden oklepaj: prazen gre s parom, sicer gresta oba oklepaja, vsebina ostane
  if (t[s - 1] === "(") return unwrap(t, s - 1, s - 1, closeAt(t, s - 1), [s, closeAt(t, s - 1) < 0 ? t.length : closeAt(t, s - 1)]);
  if (/Ans$/.test(before)) return done(t.slice(0, s - 3) + t.slice(s), s - 3);
  // »f(x)=« kot celota, ne »n(x)=« iz »sin(x)=« (prej »sin(x)=|0,5« → »si0,5«)
  const fx = /(?<![A-Za-zčšž])[a-z]\([a-z]\)=$/.exec(before);
  if (fx) return done(t.slice(0, s - fx[0].length) + t.slice(s), s - fx[0].length);
  if (t[s - 1] === ";") {
    const enc = enclosing(t, s - 1);
    if (enc) {
      const c = closeAt(t, enc.o);
      const slot = slotsOf(t, enc.o, c).find(([a]) => a === s);
      if (FIXED(enc.name) || (slot && !blank(t, slot))) return done(t, s - 1);
    }
  }
  // en znak (tudi znak zunaj BMP)
  const n = /[\uDC00-\uDFFF]/.test(t[s - 1]) && s > 1 ? 2 : 1;
  return done(t.slice(0, s - n) + t.slice(s), s - n);
}

/** Delete: { text, pos } po brisanju desno od kazalca. */
function deleteForwardRaw(text, s, e = s) {
  const t = String(text ?? "");
  if (s !== e) return backspaceRaw(t, s, e);
  if (s >= t.length) return done(t, t.length);
  const ut = tokenAround(t, s);
  if (ut) s = ut.start;
  if (t[s] === OPEN) {
    const e = t.indexOf(CLOSE, s);
    if (e > 0) return done(t.slice(0, s) + t.slice(e + 1), s);
  }
  const inOp = openerAround(t, s);
  if (inOp) s = inOp[0];
  const w = wordAround(t, s);
  if (w) s = w.start;
  const after = t.slice(s);
  const op = OPENER_AT.exec(after);
  if (op) {
    const o = s + op[0].length - 1;
    const c = closeAt(t, o);
    if (/^[∑∏]_\($/.test(op[0])) return done(t, o + 1);
    if (op[0] === "×10^(") return done(t.slice(0, s) + t.slice(c < 0 ? t.length : c + 1), s); // enota (AUDIT-048)
    const slots = slotsOf(t, o, c);
    const name = op[0].replace(/\s*\($/, "");
    if (slots.slice(1).every((x, k) => emptySlot(t, name, x, k + 1))) return unwrap(t, s, o, c, blank(t, slots[0]) ? null : slots[0]);
    return done(t, o + 1); // v prvo režo
  }
  if (/^Ans/.test(after)) return done(t.slice(0, s) + t.slice(s + 3), s);
  if (CLOSERS.includes(t[s])) return done(t, s + 1); // zaklepaja ne brišemo naprej: kazalec gre čez
  if (t[s] === "(") {
    const c = closeAt(t, s);
    return unwrap(t, s, s, c, [s + 1, c < 0 ? t.length : c]);
  }
  if (t[s] === "[") return done(t, s + 1);
  if (t[s] === ";") {
    const enc = enclosing(t, s);
    if (enc) {
      const c = closeAt(t, enc.o);
      const slot = slotsOf(t, enc.o, c).find(([, b]) => b === s);
      if (FIXED(enc.name) || (slot && !blank(t, slot))) return done(t, s + 1);
    }
  }
  if (t[s] === "^" && t[s + 1] === "(") {
    const c = closeAt(t, s + 1);
    if (c > 0 && !t.slice(s + 2, c).trim()) return done(t.slice(0, s) + t.slice(c + 1), s);
    return done(t, s + 2);
  }
  const n = /[\uD800-\uDBFF]/.test(t[s]) ? 2 : 1;
  return done(t.slice(0, s) + t.slice(s + n), s);
}

// Varovalo (AUDIT-034): brisanje nikoli ne pokvari izrisa. ok(besedilo) pove, ali se zapis izriše (sci.js: entryBase z
// okoljem kalkulatorja); če se je prej in se po brisanju ne bi (»0,1+0,2« brez + → »0,10,2«, »∑_(n=1)« brez n), se nič ne
// izbriše in kazalec gre en korak v smer brisanja.
function guarded(raw, step) {
  return (text, s, e = s, { ok } = {}) => {
    const t = String(text ?? "");
    const r = raw(t, s, e);
    if (!ok || r.text === t || !r.text.trim() || ok(r.text) || !ok(t)) return r;
    // ⌫ se ne sme zatakniti (pregled #986: ∑_(n=)^() s kazalcem le hodi levo): najbližji znak vsebine levo, ki ga lahko
    // izbrišemo, sicer najmanjša predloga okoli kazalca, sicer vse levo od kazalca
    if (step < 0 && s === e && s > 0) return progress(t, s, ok);
    return { text: t, pos: Math.max(0, Math.min(t.length, (s === e ? s : step < 0 ? Math.min(s, e) : Math.max(s, e)) + (s === e ? step : 0))) };
  };
}
function progress(t, s, ok) {
  const cut = (a, b) => ({ text: t.slice(0, a) + t.slice(b), pos: a });
  const content = (k) => {
    if (!/[\d.,+\-−×÷·*/=<>≤≥!%π∞²³°A-Za-zα-ω]/u.test(t[k])) return false;
    if (!/[A-Za-zčšž]/.test(t[k])) return true;
    let b = k;
    while (/[A-Za-zčšž]/.test(t[b] || "")) b++;
    return t[b] !== "("; // črka imena funkcije ni vsebina
  };
  for (let k = s - 1; k >= Math.max(0, s - 12); k--) if (content(k) && ok(cut(k, k + 1).text)) return cut(k, k + 1);
  for (let o = s - 1, d = 0; o >= 0; o--) {
    if (CLOSERS.includes(t[o])) d++;
    else if (OPENERS.includes(t[o])) {
      if (d > 0) {
        d--;
        continue;
      }
      const m = OPENER.exec(t.slice(0, o + 1));
      const start = m ? o + 1 - m[0].length : o;
      const c = closeAt(t, o);
      let end = c < 0 ? t.length : c + 1;
      if (m && /^[∑∏]_\($/.test(m[0]) && t[end] === "^" && t[end + 1] === "(") end = closeAt(t, end + 1) < 0 ? t.length : closeAt(t, end + 1) + 1;
      const r = cut(start, end);
      if (!r.text.trim() || ok(r.text)) return { text: r.text.trim() ? r.text : "", pos: r.text.trim() ? start : 0 };
    }
  }
  return ok(t.slice(s)) ? cut(0, s) : { text: "", pos: 0 };
}
/** ⌫: { text, pos }; opts.ok(besedilo) → ali se izriše (varovalo). */
export const backspace = guarded(backspaceRaw, -1);
/** Delete: { text, pos }; opts.ok kot pri backspace. */
export const deleteForward = guarded(deleteForwardRaw, 1);

/** ◀ ▶: naslednje mesto kazalca v zapisu (merilne točke), ne naslednji znak besedila (ime ostane celo). */
export function stepCaret(base, text, p, d) {
  const t = String(text ?? "");
  // začetek in konec sta vedno mesti; mesto sredi imena ali odpirala (»integr|iraj(«, »d/d|x(«, »∫|(«) je začetek
  // prve reže, sredi imena brez oklepaja (»An|s«) ga ni
  const openers = [...t.matchAll(OPENERS_ALL)].map((m) => [m.index, m.index + m[0].length]);
  const fix = (x) => openers.find(([a, b]) => a < x && x < b)?.[1] ?? x;
  // za zaklepajem limite ali integrala sredi izraza ((limita(x; x; 0)|)²): zapis ga kaže za telesom, a je svoje mesto
  // (vnos gre za ukaz, ne v telo); caretStops ga kot preslikan položaj izpusti
  const after = [];
  for (const m of t.matchAll(/(?<![A-Za-zčšž])(?:limita|limit|lim|integriraj|integrate)\s*\(/gi)) {
    const c = closeAt(t, m.index + m[0].length - 1);
    if (c >= 0 && c + 1 < t.length) after.push(c + 1);
  }
  // Mesta po vrstnem redu v ZAPISU (base.place(x).at), ne v besedilu: ∫(f; a; b) je na zaslonu a → b → f → dx,
  // limita(f; x; a) x → a → f, root(x; n) n → x, sin(x)² ² → x. Po besedilu je ▶ iz meje preskočil integrand
  // (AUDIT-112). Enako mesto v zapisu (telo limite in za njo) loči položaj v besedilu.
  const key = (x) => [base.place(x).at, x];
  const cmp = (a, b) => a[0] - b[0] || a[1] - b[1];
  const stops = base?.ok ? [...new Set([0, ...caretStops(base).map((x) => fix(x.p)), ...after, t.length])].filter((x) => !wordAround(t, x)).map(key).sort(cmp) : [];
  if (stops.length) {
    const cur = key(p);
    const next = d > 0 ? stops.find((x) => cmp(x, cur) > 0) : [...stops].reverse().find((x) => cmp(x, cur) < 0);
    return next ? next[1] : p;
  }
  let q = Math.max(0, Math.min(t.length, p + d));
  const w = wordAround(t, q);
  if (w) q = d > 0 ? w.end : w.start;
  return q;
}

// ---------- zapis za bralnik zaslona (AUDIT-040) ----------
// Polje vnosa je prosojno besedilo (»∫(x;0;1)«); bralnik zaslona dobi opis matematike iz izrisanega zapisa (drevo KaTeX),
// z besedami v jeziku vmesnika (sc.say.* v i18n), npr. »integral od 0 do 1 x d x«. Kazalec in okvirček sta besedi.

/** Imena besed v ključu sc.say.words (ločene z »|«, v tem vrstnem redu). */
export const SAY_WORDS = ["plus", "minus", "times", "div", "eq", "ne", "lt", "gt", "le", "ge", "approx", "to", "infty", "pi", "comma", "hole", "caret", "int", "sum", "prod", "lim", "det", "sin", "cos", "tan", "cot", "ln", "log", "fact", "percent", "deg", "pm"];
const SAY_SYM = { "+": "plus", "-": "minus", "−": "minus", "\\cdot": "times", "\\times": "times", "*": "times", "\\div": "div", "/": "div", ":": "div", "=": "eq", "\\ne": "ne", "\\neq": "ne", "<": "lt", ">": "gt", "\\lt": "lt", "\\gt": "gt", "\\le": "le", "\\leq": "le", "\\ge": "ge", "\\geq": "ge", "\\approx": "approx", "\\to": "to", "\\rightarrow": "to", "\\infty": "infty", "\\pi": "pi", ",": "comma", "!": "fact", "\\%": "percent", "%": "percent", "\\circ": "deg", "^\\circ": "deg", "\\degree": "deg", "\\pm": "pm" };
const SAY_OP = { "\\int": "int", "\\sum": "sum", "\\prod": "prod", "\\lim": "lim", "\\det": "det", "\\sin": "sin", "\\cos": "cos", "\\tan": "tan", "\\cot": "cot", "\\ln": "ln", "\\log": "log" };
/** Imena grških črk v ključu sc.say.greek (ločena z »|«, v tem vrstnem redu), v jeziku vmesnika. */
export const SAY_GREEK = ["alpha", "beta", "gamma", "delta", "epsilon", "theta", "lambda", "mu", "sigma", "tau", "phi", "omega", "rho"];
const GREEK_TEX = { varepsilon: "epsilon", varphi: "phi" };

/**
 * TeX zapisa vnosa → besedilo za bralnik zaslona.
 * say(key, vars): prevod sc.say.<key> (range, frac, fracLong, pow, powLong, sub, at, sqrt, sqrtLong, root, rootLong, abs, absLong, binom,
 * paren, matrix, deriv); greek: { ime: beseda } za SAY_GREEK;
 * words: { ime: beseda } za SAY_WORDS; parse: katex.__parse.
 */
export function texSpeech(tex, { say, words, greek = {}, parse }) {
  let tree;
  try {
    tree = parse(String(tex ?? ""), { trust: TRUST, strict: "ignore", throwOnError: true });
  } catch {
    return "";
  }
  const w = (k) => words[k] ?? k;
  // en člen (brez presledka; beseda »kazalec« ne šteje)
  const one = (x) => !/ /.test(x.replace(w("caret"), "").trim());
  // več členov ali faktorjev na vrhnji ravni skupine (√(x²+1), √(4·9) ≠ √(4)·9, AUDIT-386; ne √(x²))
  const terms = (g, num = (x) => /^[\d.,]$/.test(x?.text ?? "") || (x?.type === "ordgroup" && x.body?.length === 1 && /^[.,]$/.test(x.body[0].text ?? ""))) => list(g?.type === "ordgroup" ? g.body : g).filter((x) => node(x).replace(w("caret"), "").trim()).some((x, i, a) => (x?.type === "atom" && x.family === "bin") || (x?.type === "textord" && x.text === "/") || (i > 0 && !(num(x) && num(a[i - 1])))); // tudi implicitni produkt √(2x) ≠ √(2)x; števke in decimalna vejica so eno število
  const list = (body) => (Array.isArray(body) ? body : body ? [body] : []);
  const sp = (nodes) => {
    const out = [];
    for (const n of list(nodes)) {
      const s = node(n);
      if (s) out.push(s);
    }
    // števke in decimalna vejica skupaj (»2 cela 5«, ne »2 5«)
    return out.join(" ").replace(/(\d) (?=\d)/g, "$1");
  };
  const node = (n) => {
    if (!n) return "";
    switch (n.type) {
      case "ordgroup":
      case "styling":
      case "sizing":
      case "font":
      case "text":
      case "smash":
      case "mclass":
        return sp(n.body);
      case "mathord":
      case "textord": {
        if (n.text in SAY_SYM) return w(SAY_SYM[n.text]);
        const g = /^\\([a-zA-Z]+)$/.exec(n.text);
        if (g) return g[1] === "square" ? w("hole") : greek[GREEK_TEX[g[1]] ?? g[1]] ?? g[1];
        return n.text;
      }
      case "atom":
      case "spacing":
        if (n.type === "spacing") return "";
        return n.text in SAY_SYM ? w(SAY_SYM[n.text]) : /^[,;]$/.test(n.text) ? "," : "";
      case "kern":
      case "rule":
      case "phantom":
        return "";
      case "html": {
        const cls = n.attributes?.class || "";
        if (/sc-caret/.test(cls)) return w("caret");
        if (/sc-hole/.test(cls)) return w("hole");
        return sp(n.body);
      }
      case "htmlmathml":
        return sp(n.mathml ?? n.html);
      case "op":
        return SAY_OP[n.name] ? w(SAY_OP[n.name]) : n.name ? n.name.replace(/^\\/, "") : sp(n.body);
      case "operatorname":
        return sp(n.body).replace(/ /g, "");
      case "supsub": {
        const base = node(n.base);
        if (n.base?.type === "op" && n.sub && n.sup) return say("range", { op: base, a: node(n.sub), b: node(n.sup) });
        let s = base;
        // odvod v točki: \left. … \right|_{x=2}
        if (n.sub && n.base?.type === "leftright" && n.base.right === "|") s = say("at", { a: s, b: node(n.sub) });
        else if (n.sub) s = n.base?.type === "op" ? `${s} ${node(n.sub)}` : say("sub", { a: s, b: node(n.sub) });
        if (n.sup) {
          const sup = node(n.sup);
          // eksponent iz več členov: povemo, kje se konča (»2 na x plus 1, konec potence« ≠ »2 na x, plus 1«)
          s = sup.startsWith(w("deg")) ? `${s} ${sup}` : say(terms(n.sup) ? "powLong" : "pow", { a: s, b: sup });
        }
        return s;
      }
      case "genfrac": {
        const a = node(n.numer);
        const b = node(n.denom);
        if (!n.hasBarLine) return say("binom", { a, b });
        const dx = /^d ?(\S+)$/.exec(b);
        if (a === "d" && dx) return say("deriv", { x: dx[1] });
        // sestavljen števec ali imenovalec: povemo, kje se začne in konča (»1 plus 2 skozi 3 plus 4« je dvoumno)
        return say(one(a) && one(b) ? "frac" : "fracLong", { a, b });
      }
      case "sqrt": {
        // korenjenec iz več členov: »koren iz x na 2 plus 1, konec korena« ≠ »koren iz x na 2, plus 1«
        const a = node(n.body);
        const long = terms(n.body) ? "Long" : "";
        return n.index ? say(`root${long}`, { k: node(n.index), a }) : say(`sqrt${long}`, { a });
      }
      case "leftright": {
        const a = sp(n.body);
        // več členov: »absolutna vrednost x minus 1, konec absolutne vrednosti« ≠ »… minus 1 plus 2« (AUDIT-048)
        if (n.left === "|" || n.left === "\\vert" || n.left === "\\lvert") return say(terms({ type: "ordgroup", body: list(n.body) }) ? "absLong" : "abs", { a });
        if (n.left === ".") return a;
        if (list(n.body).length === 1 && list(n.body)[0].type === "array") return a; // matrika: oklepaj je del matrike
        return say("paren", { a });
      }
      case "array":
        return say("matrix", { a: n.body.map((row) => row.map(node).join(", ")).join("; ") });
      case "accent":
        return node(n.base);
      default:
        return n.body ? sp(n.body) : "";
    }
  };
  return sp(tree).replace(/\s+/g, " ").trim();
}

/**
 * Vstavi besedilo tipke na mesto s (»@« = mesto kazalca po vstavljanju). Odprt oklepaj tipke (»^(«, »√(«, »sin(«) se
 * zapre pred prvim »;«, »)« ali »]« zunanje predloge za kazalcem: sicer bi požrl njene reže (∫(|;0;1) + xʸ je dalo
 * ∫(^(;0;1), torej ∫ brez mej in eksponent »(□; 0; 1)«; AUDIT-067). Brez zunanje reže za kazalcem (konec vnosa,
 * »sin(|x« na vrhu) ostane odprt kot prej: zajame, kar sledi, in complete ga zapre za prikaz.
 * Vrne { text, pos }.
 */
export function insertKey(text, s, ins) {
  const t = String(text ?? "");
  s = Math.max(0, Math.min(t.length, s));
  const ut = tokenAround(t, s); // nikoli v ime enote ⟦k|m⟧
  if (ut) s = ut.end;
  const at = ins.indexOf("@");
  let clean = ins.replace("@", "");
  let open = 0;
  for (const c of clean) {
    if (OPENERS.includes(c)) open++;
    else if (CLOSERS.includes(c) && open > 0) open--;
  }
  let rest = t.slice(s);
  if (open > 0) {
    // prvo ločilo ali zaklepaj na globini 0 (glede na kazalec): tam se konča reža, v kateri je kazalec
    let d = 0;
    let end = -1;
    for (let j = 0; j < rest.length; j++) {
      const c = rest[j];
      if (OPENERS.includes(c)) d++;
      else if (CLOSERS.includes(c)) {
        if (d === 0) {
          end = j;
          break;
        }
        d--;
      } else if (c === ";" && d === 0) {
        end = j;
        break;
      }
    }
    // vsebina do konca reže (brez presledkov na koncu) gre v novi oklepaj, zaklepaji pred ločilom
    if (end >= 0) {
      let k = end;
      while (k > 0 && /\s/.test(rest[k - 1])) k--;
      rest = rest.slice(0, k) + ")".repeat(open) + rest.slice(k);
    }
  }
  return { text: t.slice(0, s) + clean + rest, pos: s + (at >= 0 ? at : clean.length) };
}

// tipke predlog in operatorjev, ki potrebujejo režo ali levi operand (številke in črke niso tu)
const TEMPLATE_KEY = (ins) => /\(/.test(ins) || ["²", "³", "⁻¹", ";", "!", "%", "°", "′", "″"].includes(ins);
// odprte skupine okoli mesta p: začetek, število »;« v njej, zaprta
function groupsAt(t, p) {
  const st = [];
  for (let i = 0; i < p; i++) {
    if (OPENERS.includes(t[i])) st.push(i);
    else if (CLOSERS.includes(t[i])) st.pop();
  }
  return st
    .map((o) => {
      let d = 0;
      let sep = 0;
      let cl = -1;
      for (let j = o; j < t.length && cl < 0; j++) {
        const c = t[j];
        if (OPENERS.includes(c)) d++;
        else if (CLOSERS.includes(c)) {
          if (--d === 0) cl = j;
        } else if (c === ";" && d === 1) sep++;
      }
      return `${o}:${sep}:${cl >= 0}`;
    })
    .join(",");
}
/** Najbolj notranja skupina, odprta na položaju p: { o, ch, closed } ali null (▶ in »)« v sci.js). */
export function openGroup(text, p) {
  const t = String(text ?? "");
  const g = groupsAt(t, Math.max(0, Math.min(t.length, p))).split(",").filter(Boolean).at(-1);
  if (!g) return null;
  const [o, , closed] = g.split(":");
  return { o: Number(o), ch: t[Number(o)], closed: closed === "true" };
}
const topSemis = (t) => {
  let d = 0;
  let n = 0;
  for (const c of t) {
    if (OPENERS.includes(c)) d++;
    else if (CLOSERS.includes(c)) d--;
    else if (c === ";" && d === 0) n++;
  }
  return n;
};
// »;« v zapisu (zunaj \text) je surovo ločilo: predloga ni prepoznana (»(□; 0; 1)« v eksponentu). Izjema so ločila
// argumentov funkcij, ki jih zapis loči s »;« (\gcd(12; 18), \max(1; 2), taylor(f; x; 0; 5)): ta so del predloge
const OWN_SEMI = /(?:\\(?:gcd|min|max)|\\operatorname\{(?:lcm|mod|round|nPr|Pol|Rec|mean|median|stdev|stdevp|total|taylor)\}|\\mathrm\{RanInt\})\s*$/;
function texSemis(tex) {
  const s = String(tex ?? "").replace(/\\text\{[^}]*\}/g, "");
  const st = []; // \left … \right: [ločila so del predloge, globina {} ob odprtju]
  let br = 0;
  let n = 0;
  for (let i = 0; i < s.length; i++) {
    const c = s[i];
    if (c === "\\") {
      if (s.startsWith("\\left", i) && !/[A-Za-z]/.test(s[i + 5] ?? "")) st.push([OWN_SEMI.test(s.slice(Math.max(0, i - 40), i)) && s[i + 5] === "(", br]);
      else if (s.startsWith("\\right", i) && !/[A-Za-z]/.test(s[i + 6] ?? "")) st.pop();
      const m = /^\\(?:[A-Za-z]+|.)/.exec(s.slice(i));
      i += (m?.[0].length ?? 1) - 1;
    } else if (c === "{") br++;
    else if (c === "}") br--;
    else if (c === ";" && !(st.at(-1)?.[0] && st.at(-1)[1] === br)) n++;
  }
  return n;
}

// največ »;« v predlogi (reže − 1); brez imena (navaden oklepaj, točka, matrika) in seznami niso omejeni
const SEMIS_MAX = { "∑_": 0, "∏_": 0, "^": 0, "√": 0, "∛": 0, poenostavi: 0, razvij: 0, razstavi: 0, simplify: 0, expand: 0, factor: 0, "∫": 2, "d/dx": 1, integriraj: 1, integrate: 1, limita: 2, limit: 2, lim: 2, taylor: 3, reši: 1, resi: 1, solve: 1, inverz: 0, inverse: 0, inv: 0, det: 0, nCr: 1, nPr: 1, gcd: Infinity, lcm: Infinity, mod: 1, round: 1, randint: 1, Pol: 1, Rec: 1, root: 1, logb: 1, mean: Infinity, median: Infinity, stdev: Infinity, stdevp: Infinity, min: Infinity, max: Infinity, total: Infinity };
// ali sme »;« na mestu s: v najbolj notranji skupini, ki jo predloga dovoli (∫ ima 3 reže, sin, √ in xʸ eno)
// najbolj notranja odprta skupina okoli s: { o, name } (name: ime predloge pred oklepajem, »« za [ ali navaden oklepaj)
function innerGroup(t, s) {
  const st = [];
  for (let i = 0; i < s; i++) {
    if (OPENERS.includes(t[i])) st.push(i);
    else if (CLOSERS.includes(t[i])) st.pop();
  }
  if (!st.length) return null;
  const o = st.at(-1);
  if (t[o] === "[") return { o, name: "" };
  return { o, name: /(∫|d\/dx|[∑∏]_|\^|[√∛]|[A-Za-zčšžČŠŽ]+)\s*$/u.exec(t.slice(0, o))?.[1] || "" };
}
// 0: ne sme; 1: nova reža predloge s stalnimi režami (zapis brez surovega ločila); 2: prosto ločilo (vrh, [, navaden
// oklepaj, funkcija poljubno ali več argumentov)
function semiAllowed(t, s, env = {}) {
  const g = innerGroup(t, s);
  if (!g) return 2;
  const { o, name } = g;
  if (!name) return 2;
  // uporabniška funkcija (f(x) = …) ima en argument: ∫(f(x|; 0; 2) – »;« gre v naslednjo režo ∫
  if (env.funcs && Object.hasOwn(env.funcs, name)) return 0;
  // ime, ki ga ni v SEMIS_MAX: funkcija z enim argumentom (sin, ln, abs …) ne sprejme »;«; vse drugo (avg, binom, var,
  // sort, uporabniška f(2; 3) …) ga sprejme kot na main – števke se nikoli ne zlepijo (avg(126)), napaka arity ostane
  const lower = Object.keys(SEMIS_MAX).find((k) => k.toLowerCase() === name.toLowerCase());
  const max = name in SEMIS_MAX ? SEMIS_MAX[name] : lower ? SEMIS_MAX[lower] : oneArgFn(name) || oneArgFn(name.toLowerCase()) ? 0 : Infinity;
  if (max === Infinity) return 2;
  const now = Number(groupsAt(t, o + 1).split(",").at(-1).split(":")[1]);
  return now + 1 <= max ? 1 : 0;
}

// mesto za naslednjim »;« najbolj notranje skupine (inner) ali prve zunanje skupine, ki ga ima (outer); −1, če ga ni
function nextSlot(t, s) {
  const out = { inner: -1, outer: -1 };
  const depth = groupsAt(t, s).split(",").filter(Boolean).length; // odprte skupine okoli kazalca
  let d = 0;
  let level = 0; // 0 = najbolj notranja skupina, 1+ = zunanje
  for (let j = s; j < t.length && level < depth; j++) {
    const c = t[j];
    if (OPENERS.includes(c)) d++;
    else if (CLOSERS.includes(c)) {
      if (d === 0) level++;
      else d--;
    } else if (c === ";" && d === 0) {
      let p = j + 1;
      // v naslednjo vrstico matrike: kazalec gre v njeno prvo celico (det([[1; 2]; [|; ]]), ne pred »[«
      while (t[p] === " " || (t[p] === "[" && level > 0)) p++;
      if (level === 0) out.inner = p;
      else out.outer = p;
      break;
    }
  }
  return out;
}

/**
 * Tipka na mestu s: insertKey in varovalo (kot pri ⌫, AUDIT-034). Tipka predloge (xʸ, √, sin, ∫, ;, x², !, …), po
 * kateri se zapis ne bi izrisal, bi pokazal surovo ločilo ali bi zunanji predlogi spremenil reže (∫ bi izgubil meje),
 * se ne zgodi: vrne null (AUDIT-067). Če zapis že prej ni bil čist, varovala ni (ne zaklene vnosa).
 */
export function pressKey(text, s, ins, env = {}, { render, check } = {}) {
  const t = String(text ?? "");
  s = Math.max(0, Math.min(t.length, s));
  // zaklepaj: pred (samodejno vstavljenim) enakim zaklepajem kazalec stopi čez njega; zaklepaj, ki bi zaprl že zaprto
  // skupino (∫(x+1|;;) → ∫(x+1);;) zapre ∫ prezgodaj), se ne zgodi (pregled #1017)
  if (ins === ")" || ins === "]") {
    if (t[s] === ins) return { text: t, pos: s + 1 };
    // za zadnjo celico matrike (det([[1; 2]; [3; 4|]])): »)« stopi čez »]]« in zaklepaj predloge (nato +1 gre za det)
    const out = ins === ")" && /^[\s\]]*\]\s*\)/.exec(t.slice(s));
    if (out) return { text: t, pos: s + out[0].length };
    const g = groupsAt(t, s).split(",").filter(Boolean).at(-1);
    // zaklepaj brez odprtega oklepaja (x+1 nato »)«) gre noter kot na main
    if (!g) return insertKey(t, s, ins);
    const [o, sep, closed] = g.split(":");
    if (t[Number(o)] !== (ins === ")" ? "(" : "[")) return null; // ] ne zapre (
    if (closed === "true") {
      // skupina je že zaprta, ker je tipka »(« ali »√(« pred vsebino reže zaklepaj dodala sama na konec reže
      // (√(|2+3×4) + ( → √((2+3×4))): zaklepaj se premakne na kazalec (√((2+3)×4), kot na main). Zaklepaj predloge
      // z več režami (∫(x+1|;0;1)) ali skupine, za katero sledi še kaj (√((2+3×4)+5)), se ne premakne.
      if (sep !== "0") return null;
      const c = closeAt(t, Number(o));
      let n = c + 1;
      while (/\s/.test(t[n] ?? "")) n++;
      if (c < 0 || !(n >= t.length || ";)]".includes(t[n]))) return null;
      const moved = { text: t.slice(0, s) + ins + t.slice(s, c) + t.slice(c + 1), pos: s + 1 };
      return keyGuard(t, moved, env, render, check);
    }
    return keyGuard(t, insertKey(t, s, ins), env, render, check);
  }
  // »;« v predlogi: v naslednjo režo, če jo predloga že ima (∫(x|;;) → ∫(x;|;), kot ▶); sicer nova reža, kjer jo
  // predloga sprejme (d/dx(x³|) → d/dx(x³;|)); iz gnezdene skupine (∫(sin(x|);0;1)) v naslednjo režo zunanje
  if (ins === ";") {
    const next = nextSlot(t, s);
    if (next.inner >= 0) return { text: t, pos: next.inner };
    const how = semiAllowed(t, s, env);
    // funkcija z enim argumentom: v naslednjo režo zunanje predloge (∫(sin(t|); 0; 1)); brez nje gre »;« noter kot na
    // main, da Izračunaj pokaže napako arity (log(8; 2), sin(1; 2)), ne zlepi števk v log(82)
    if (!how) return next.outer >= 0 ? { text: t, pos: next.outer } : insertKey(t, s, ins);
    // prosto ločilo (matrika na roko det([[1; 2]; …]), točka (1; 2), avg(1; 2), binom(5; 2), f(2; 3) z napako arity
    // kot na main): zapis ga sme pokazati; če se zapis ne izriše, gre kazalec v naslednjo režo zunanje predloge (kot ▶),
    // v funkciji več argumentov pa gre »;« noter kot na main – števke se nikoli ne zlepijo (avg(126))
    if (how === 2) {
      const r = keyGuard(t, insertKey(t, s, ins), env, render, check, 1);
      if (r || next.outer >= 0) return r || { text: t, pos: next.outer };
      return innerGroup(t, s)?.name ? insertKey(t, s, ins) : null; // v funkciji več argumentov kot na main
    }
  }
  // + ali − na koncu števca (3x|÷□ → kazalec je v ulomku nad črto): števec dobi oklepaj, da ostane cel nad črto
  // ((3x+|)÷□), ne 3x + |÷□ (j, 27. 11.: »na ulomkih ne morem vnesti več členov«)
  const wrapped = numeratorWrap(t, s, ins);
  if (wrapped) return keyGuard(t, wrapped, env, render, check);
  const r = insertKey(t, s, ins);
  // števka, črka ali operator: le varovalo izrisa (»0|,5« + x → 0x,5 ni zapis; AUDIT-071), reže se ne preverjajo
  if (!TEMPLATE_KEY(ins)) return keyGuard(t, r, env, render, check);
  const g = keyGuard(t, r, env, render, check);
  if (g && ins !== ";" && (groupsAt(t, s) !== groupsAt(r.text, s) || topSemis(t) !== topSemis(r.text))) return null;
  return g;
}

const LOW_OPS = new Set(["+", "−", "-", "=", "<", ">", "≤", "≥", "≠"]);
/** Kazalec tik pred ÷ ali / (konec števca) ter + ali −: števec v oklepaj, kazalec pred zaklepaj. */
export function numeratorWrap(t, s, ins) {
  if (!"+−-".includes(ins) || ins.length !== 1 || !/^\s*[÷/]/.test(t.slice(s)) || tokenAround(t, s)) return null;
  if (openerAround(t, s)?.[0] < s) return null; // sredi d/dx( (dotik): ni konec števca
  let p = s;
  let d = 0;
  for (let i = s - 1; i >= 0; i--) {
    const c = t[i];
    if (CLOSERS.includes(c)) d++;
    else if (OPENERS.includes(c)) {
      if (d === 0) break;
      d--;
    } else if (d === 0 && (LOW_OPS.has(c) || ";→".includes(c))) {
      if ("+−-".includes(c) && /\dE$/.test(t.slice(0, i))) {
        p = i; // 3E−2: predznak eksponenta je del števila
        continue;
      }
      if ("+−-".includes(c) && /(^|[([{=<>≤≥≠;→·×*÷/^+−-])\s*$/.test(t.slice(0, i))) {
        p = i; // −3÷□, 2·−3÷□, x=−3÷□: predznak (enomestni minus) je del števca, kot ga izriše ulomek
        continue;
      }
      break;
    }
    p = i;
  }
  while (/\s/.test(t[p] ?? "")) p++;
  if (p >= s || !t.slice(p, s).trim()) return null; // prazen števec: »−« je predznak
  return { text: `${t.slice(0, p)}(${t.slice(p, s)}${ins})${t.slice(s)}`, pos: s + 1 + ins.length };
}

// r, če se zapis po njem izriše brez surovih ločil (in ga je bilo pred njim mogoče izrisati); sicer null
function keyGuard(t, r, env, render, check, extraSemis = 0) {
  let b0 = null;
  let b = null;
  try {
    b0 = t.trim() ? entryBase(t, env, render) : null;
    b = entryBase(r.text, env, render);
  } catch {}
  if (t.trim() && !(b0?.ok && !/;;\)|undefined/.test(b0.tex))) return r;
  if (!b?.ok || /;;\)|undefined/.test(b.tex) || texSemis(b.tex) > texSemis(b0?.tex) + extraSemis) return null;
  // izris v pravem KaTeX (kalkulator poda check): »(x+1)°^(2)« je dvojni eksponent
  if (check && !check(caretTex(b, r.pos))) return null;
  return r;
}
