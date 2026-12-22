// »Račun za kodo« (j, 2026-11-11: »da lahko odgovore inštruktorja vedno potrdimo s kodo«).
// Inštruktor na konec odgovora doda skrit blok z vsemi računskimi trditvami v strojni obliki, ena na vrstico:
//
//   <<RACUN
//   resi: x^2-5*x+6=0 | x | 2, 3
//   odvod: sin(x)^2 | x | 2*sin(x)*cos(x)
//   enote: 3.2*kg * 9.81*m/s^2 | 31.4*N
//   kemija: 2 H2 + O2 -> 2 H2O
//   >>
//
// Učenec bloka ne vidi (server/meta.js). Koda preveri vsako trditev: matematiko in enote SymPy (server/cas.js),
// kemijo naš urejevalnik enačb (public/graph/chemcore.js). Napačna trditev → isti »Popravek:« kot pri drugih
// najdbah (server/live-check.js). Trditev, ki je koda ne zna preveriti, ni napaka (šteje se kot nepreverjena).
import { casCheck } from "./cas.js";
import { parseSpecies } from "../public/graph/chemcore.js";
import { MASSES } from "../public/graph/pse-data.js";
import { texToText } from "../public/scan/solvecore.js";
import { parse, compile, calcText } from "../public/graph/math.js";
import { notClaimAt, hasExercise, TEX_SHORT, numTex, calcToTex, noteLine, presentedAsResult, prevLine } from "./preverjanje/besedilo-trditev.js";
import { STOPNJE } from "../public/stopnja.js";

// Tudi »RAČUN« (model piše slovensko); bloka učenec v nobeni obliki ne vidi (server/meta.js).
const BLOCK_RE = /<<\s*RA[CČ]UN\b([\s\S]*?)>>/g;
export const MAX_CLAIMS = 16;

// Ključne besede (slovensko ali angleško) → ukaz preverjevalnika.
const OPS = {
  resi: "solve", reši: "solve", solve: "solve", sistem: "solve",
  enako: "equal", equal: "equal", poenostavi: "equal", razstavi: "equal", identiteta: "equal",
  odvod: "diff", diff: "diff", derivative: "diff",
  integral: "int", int: "int",
  limita: "limit", limit: "limit",
  vrednost: "value", value: "value", racun: "value", račun: "value", matrika: "value",
  neenacba: "ineq", neenačba: "ineq", ineq: "ineq",
  enote: "units", units: "units", fizika: "units",
  kemija: "chem", chem: "chem", reakcija: "chem",
  molska: "molar", molar: "molar", "molska masa": "molar",
};

/** Vse trditve iz blokov RACUN v besedilu: [{ line, op, args }]. Odgovor inštruktorja: največ MAX_CLAIMS
 *  (čas za učenca); preverjanje lekcij (scripts/check-lesson.js) poda max = Infinity, da ne izpusti nobene. */
export function parseClaims(text, max = MAX_CLAIMS) {
  const out = [];
  for (const m of String(text || "").matchAll(BLOCK_RE)) {
    for (const raw of m[1].split("\n")) {
      const line = raw.replace(/^[\s\-*•]+/, "").trim();
      const k = /^([\p{L} ]{2,14}?)\s*:\s*(.+)$/u.exec(line);
      if (!k) continue;
      const op = OPS[k[1].trim().toLowerCase()];
      if (!op) continue;
      out.push({ line, op, args: k[2].split("|").map((s) => s.trim()) });
      if (out.length >= max) return out;
    }
  }
  return out;
}

export const hasClaimBlock = (text) => /<<\s*RA[CČ]UN\b/.test(String(text || ""));

// ---------------------------------------------------------------------------
// Kemija (brez Pythona)

const ARROW = /⇌|<=>|<->|⟶|→|->|=>|=/;
function sideOf(side) {
  return side
    .split(/\+(?=\s*(?:\d+(?:\/\d+)?\s*)?[A-Z([e])/)
    .map((x) => x.trim())
    .filter(Boolean)
    .map((x) => {
      const m = /^(\d+(?:\/\d+)?)\s*(?=[A-Z([e])(.*)$/.exec(x);
      const coef = m ? (m[1].includes("/") ? Number(m[1].split("/")[0]) / Number(m[1].split("/")[1]) : Number(m[1])) : 1;
      return { coef, sp: parseSpecies(m ? m[2] : x, MASSES) };
    });
}

/** Ali je zapisana enačba reakcije urejena (atomi in naboj na obeh straneh)? */
export function chemBalanced(eq) {
  const s = String(eq || "").replace(/[−–]/g, "-");
  const parts = s.split(ARROW);
  if (parts.length !== 2) return { ok: null, why: "ni puščice" };
  const L = sideOf(parts[0]);
  const R = sideOf(parts[1]);
  if (!L.length || !R.length) return { ok: null, why: "prazna stran" };
  const bad = [...L, ...R].find((x) => x.sp.error);
  if (bad) return { ok: null, why: "zapisa zvrsti ne razumem" };
  const tally = (side) => {
    const t = new Map();
    let q = 0;
    for (const { coef, sp } of side) {
      for (const [el, n] of sp.counts) t.set(el, (t.get(el) || 0) + coef * n);
      q += coef * sp.charge;
    }
    return { t, q };
  };
  const a = tally(L);
  const b = tally(R);
  for (const el of new Set([...a.t.keys(), ...b.t.keys()])) {
    const x = a.t.get(el) || 0;
    const y = b.t.get(el) || 0;
    if (Math.abs(x - y) > 1e-9) return { ok: false, why: `${el}: levo ${x}, desno ${y}` };
  }
  if (Math.abs(a.q - b.q) > 1e-9) return { ok: false, why: `naboj: levo ${a.q}, desno ${b.q}` };
  return { ok: true, why: "" };
}

/** Molska masa: »H2SO4 | 98.08« (g/mol). Šolske tabele zaokrožajo Ar, zato je dovoljeno 0,6 % ali pol zadnjega mesta. */
export function molarOk(formula, claimed) {
  const sp = parseSpecies(String(formula || ""), MASSES);
  const c = Number(String(claimed || "").replace(",", ".").replace(/\s*g\/mol\s*$/i, "").trim());
  if (sp.error || !Number.isFinite(c) || !(sp.M > 0)) return { ok: null, why: "zapisa ne razumem" };
  const dec = (String(claimed).replace(",", ".").split(".")[1] || "").replace(/\D.*$/, "").length;
  const tol = Math.max(0.5 * 10 ** -dec, 0.006 * sp.M);
  const ok = Math.abs(sp.M - c) <= tol;
  return { ok, why: ok ? "" : `M = ${sp.M.toFixed(2)} g/mol` };
}

// ---------------------------------------------------------------------------
// Logaritem brez osnove (AUDIT-118): kalkulator (public/graph/math.js), skener (server/scan.js casText) in šola berejo
// »log(x)« desetiško, SymPy (server/cas/worker.py) pa kot ln, zato je bil pravilen pH (»vrednost: -log(0.01) | 2«)
// ovržen in je sprožil popravek. V bloku inštruktorja in kartic je zapis »kot v kalkulatorju«, zato tam log z enim
// argumentom postane lg (worker: log(x, 10)). Ostanejo ln, lg, log10, log2, log_b(x) in log(x, b). Lekcije
// (scripts/check-lesson.js → checkClaims) berejo log(x) še kot SymPy: njihovi bloki ga pišejo kot ln (»2^x*log(2)«).

const LOG_KLIC = /(?<![A-Za-z_])log\s*\(/g;
// Ali ima klic od mesta »od« (za oklepajem) do zaklepaja en sam argument (brez vejice na vrhu)? Brez zaklepaja: ne.
function enArgument(s, od) {
  let globina = 1;
  for (let j = od; j < s.length; j++) {
    if ("([{".includes(s[j])) globina++;
    else if (")]}".includes(s[j])) {
      if (--globina === 0) return true;
    } else if (s[j] === "," && globina === 1) return false;
  }
  return false;
}
/** »log(…)« z enim argumentom → »lg(…)«; z dvema argumentoma (osnova) ali brez zaklepaja ostane, kot je. */
export const logKotKalkulator = (text) => String(text).replace(LOG_KLIC, (m, at, s) => (enArgument(s, at + m.length) ? "lg(" : m));
// Odgovor workerja izpiše izraz SymPy, kjer je log naravni (»odvod je 1/(x*log(10))«); popravek ga bere ob trditvi v
// zapisu kalkulatorja, zato tam log z enim argumentom postane ln (dvoargumentnega SymPy ne izpiše).
const lnIzSympy = (why) => String(why).replace(LOG_KLIC, (m, at, s) => (enArgument(s, at + m.length) ? "ln(" : m));

async function checkOne(c, kalkulator) {
  if (c.op === "chem") return chemBalanced(c.args[0]);
  if (c.op === "molar") return molarOk(c.args[0], c.args[1]);
  if (!kalkulator) return casCheck(c.op, c.args);
  const r = await casCheck(c.op, c.args.map(logKotKalkulator));
  return r.why ? { ...r, why: lnIzSympy(r.why) } : r;
}

/**
 * Preveri vse trditve. Vrne { checked, failed: [{ line, why }], unsure: [{ line, why }] }.
 * checked = koliko trditev je koda potrdila ali ovrgla. kalkulator: log(x) brez osnove je desetiški (AUDIT-118).
 */
// Skupni rok za en odgovor: 16 počasnih trditev po 9 s bi učenca pustilo čakati minute.
const BUDGET_MS = () => Number(process.env.EVKLID_RACUN_BUDGET_MS) || 20_000;

export async function checkClaims(claims, { max = MAX_CLAIMS, budgetMs = BUDGET_MS(), kalkulator = false } = {}) {
  const out = { checked: 0, failed: [], unsure: [], confirmed: [] };
  const t0 = Date.now();
  for (const c of claims.slice(0, max)) {
    let r;
    try {
      r = Date.now() - t0 > budgetMs ? { ok: null, why: "ni časa" } : await checkOne(c, kalkulator);
    } catch (e) {
      r = { ok: null, why: String(e?.message || e) };
    }
    if (r.ok === true) {
      out.checked++;
      out.confirmed.push(c);
    }
    else if (r.ok === false) {
      out.checked++;
      out.failed.push({ line: c.line, why: r.why });
    } else out.unsure.push({ line: c.line, why: r.why });
  }
  return out;
}

/** Besedilo za popravek (FIX_SYSTEM v server/live-check.js) ali null. */
export function claimIssue(res) {
  const f = res?.failed?.[0];
  if (!f) return null;
  return `an exact computer-algebra check of the claim »${f.line}« found it wrong (${f.why})`;
}

// Blok RACUN preveri le sebe (AUDIT-064): model zapiše trditve dvakrat, vidno in v bloku. Če vidno besedilo navede
// drugo vrednost neznanke kot blok (»$x = 5$«, v bloku »resi: 2*x+3=11 | x | 4«), je »potrjen« le blok, učenec pa vidi
// napačno vrednost. Zato se rešitve (»resi«) primerjajo z vrednostmi iste neznanke v vidnem besedilu.
// Število po istem pravilu kot kalkulatorja (calcText: decimalna vejica, »1 000«); »1.000« (tisočice ali decimalke?)
// ni jasno in se ne bere (pregled #1016).
const numOf = (t) => {
  const raw = String(t).trim();
  if (/(?<![\d.,])[1-9]\d{0,2}(?:\.\d{3})+(?![\d,.])/.test(raw)) return null;
  try {
    const v = compile(parse(calcText(raw, { comma: true })))({});
    return typeof v === "number" && Number.isFinite(v) ? v : null;
  } catch {
    return null;
  }
};
const close = (a, b) => Math.abs(a - b) <= 1e-6 * Math.max(1, Math.abs(a), Math.abs(b));
// Vrednost, ki jo besedilo navede kot rešitev (pregled prevzema 3): pred njo je v istem stavku »rešitev«, »ničla«,
// »torej« … ali pa vrstica nima drugega besedila kot zapise (»$x_1 = 2$, $x_2 = 3$«). »Teme je v $x = 2{,}5$«, »Izločimo
// $x = 1$«, »Na intervalu od $x = 0$ …« zato niso rešitve.
const SOLUTION_WORD = /(?<!\p{L})(?:rešit\p{L}*|ničl\p{L}*|torej|zato|sledi|dobimo|solution\p{L}*|therefore|hence|zero\p{L}*)(?!\p{L})/iu;
const MATH_SEG = /\$\$([\s\S]+?)\$\$|\$([^$\n]+?)\$/g;
/**
 * Vrednosti neznanke, ki jih vidno besedilo (brez blokov) navede kot rešitev. Vrstica se preskoči kot pri končnih
 * vrednostih na main (SKIP_LINE: vprašanje, »če«, »ali«, učenčev zapis, »poskus« …), tudi vrstica z drugo enačbo v tej
 * neznanki (»Za vajo: reši $3x = 15$. Rešitev: $x = 5$.«, »$2x = 8$, torej …«); od vrstice z vajo naprej se ne bere.
 * Približek (≈, ≐) in neenakost se ne bereta.
 */
const OTHER_TASK = /naloga|podobn|zdaj ti|še ena|(?<!\p{L})(?:your turn|try this|another)(?!\p{L})/iu;
// Vse vrednosti »$v = …$« v besedilu, tudi v preskočenih vrsticah (pregled prevzema 4).
function anyValues(plain, v) {
  const lhsRe = new RegExp(`^${v}(?:_?\\(?(\\d)\\)?)?$`);
  const out = [];
  for (const m of plain.matchAll(MATH_SEG)) {
    for (const piece of texToText(m[1] ?? m[2]).split(/,\s+|;|\bin\b/)) {
      const parts = piece.split("=").map((x) => x.trim());
      if (parts.length < 2 || !lhsRe.test(parts[0])) continue;
      const n = numOf(parts.at(-1).replace(/[.]$/, ""));
      if (n !== null) out.push(n);
    }
  }
  return out;
}
// Zapisi, ki jih branje vrednosti ne razume zanesljivo (pregled prevzema 6): »\frac12«, »0{,}\overline{6}«, »0,(3)«,
// »1{,}41\ldots«, mešani ulomek »1\tfrac12«, kot (»30°«, »30^\circ«), enota ali beseda za številom.
const UNSURE_TEX = /\\overline|\\l?dots|…|°|\\circ|\d\s*\\[dt]?frac(?![a-zA-Z])|\d(?:[.,]|\{,\})\d*\(\d+\)/;
const NEXT_OK = /^[^\S\n]*(?:$|[.,;:!)\]*_]|(?:in|and|ter|or)(?!\p{L}))/u;
function visibleValues(text, v) {
  const plain = String(text || "").replace(BLOCK_RE, "").replace(/<<META[^<>]*>>/g, "");
  const lhsRe = new RegExp(`^${v}(?:_?\\(?(\\d)\\)?)?$`);
  const varRe = new RegExp(`(?<![a-zA-Z])${v}(?![a-zA-Z])`);
  const pairRe = new RegExp(`^${v}_?\\(?1,\\s*2\\)?\\s*=\\s*(.+)$`);
  const out = [];
  for (const line of plain.split("\n")) {
    // Od vaje ali druge naloge naprej se ne bere (pregled prevzema 4: »**Zdaj ti:** $3x + 1 = 16$«, »Podobna naloga: …«).
    if (hasExercise(line) || OTHER_TASK.test(line)) break;
    if (notClaimAt(line)) continue;
    const segs = [...line.matchAll(MATH_SEG)];
    if (!segs.length) continue;
    const texts = segs.map((m) => texToText(m[1] ?? m[2]));
    // druga enačba v tej neznanki (leva stran ni sama neznanka): od tod naprej postopek ali druga naloga
    if (texts.some((t) => t.includes("=") && varRe.test(t) && !lhsRe.test(t.split("=")[0].trim()) && !pairRe.test(t.trim()))) break;
    const onlyMath = !/[\p{L}\d]/u.test(line.replace(MATH_SEG, " ").replace(/(?<!\p{L})(?:in|and|ter)(?!\p{L})/giu, " "));
    segs.forEach((m, k) => {
      const tex = m[1] ?? m[2];
      if (/\\pm|\\mp|[±∓]|\\approx|\\doteq|≈|≐|\\neq|≠|<|>|\\le|\\ge/.test(tex)) return;
      if (TEX_SHORT.test(tex) || UNSURE_TEX.test(tex)) return;
      // beseda ali enota takoj za zapisom (»$x = 5$ cm«, »$x = 30$ stopinj«): ni gola vrednost
      if (!NEXT_OK.test(line.slice(m.index + m[0].length))) return;
      if (!onlyMath) {
        const before = line.slice(Math.max(0, m.index - 200), m.index);
        const cut = Math.max(before.lastIndexOf(". "), before.lastIndexOf("! "), before.lastIndexOf("? "));
        if (!SOLUTION_WORD.test(cut >= 0 ? before.slice(cut + 2) : before)) return;
      }
      const add = (raw, idx) => {
        const last = raw.trim().replace(/[.]$/, "");
        if (/^[-−+]?\d[\d.,\s]*[\p{L}µ%]/u.test(last)) return; // enota ali beseda za številom v zapisu
        const n = numOf(last);
        // zaokrožena vrednost (»x = 1,41« za √2, »0,33« za 1/3): pol zadnjega zapisanega mesta
        const dec = /^[-−+]?\d+[.,](\d+)$/.exec(last.replace(/\s/g, ""))?.[1].length ?? null;
        if (n !== null) out.push({ n, tol: dec === null ? 0 : 0.5 * 10 ** -dec, idx });
      };
      // »x_{1,2} = 1, 6«: oba korena v enem zapisu (AUDIT-064)
      const pair = pairRe.exec(texts[k].trim());
      if (pair) {
        const vals = pair[1].split(/,\s+|;|\bin\b|\band\b/).filter((x) => x.trim());
        if (vals.length === 2) vals.forEach((x, i) => add(x, String(i + 1)));
        return;
      }
      // ločila med vrednostmi: », « (z presledkom), »;«, »in«, \quad; »2,5« je eno število
      for (const piece of texts[k].split(/,\s+|;|\bin\b/)) {
        const parts = piece.split("=").map((x) => x.trim());
        if (parts.length < 2 || !lhsRe.test(parts[0])) continue;
        add(parts.at(-1), lhsRe.exec(parts[0])[1]);
      }
    });
  }
  return out;
}
/**
 * Navedena rešitev, ki ni enaka nobeni rešitvi iz potrjenih blokov »resi« za to neznanko, je napaka. Ob dvomu nič:
 * rešitve iz bloka ni mogoče prebrati, ali besedilo navede več različnih vrednosti, kot ima naloga rešitev (»$x = 3$ …
 * ničli pa sta $x = 0$ in $x = 6$«: druge vrednosti so del razlage).
 */
export function visibleIssue(text, claims) {
  return visibleFinding(text, claims)?.issue ?? null;
}
// Vrednost za opombo: točno število ali zapis iz bloka (»sqrt(2)«) v TeX.
const valTex = (x, raw) => {
  const n = numTex(x);
  return n && n.rel === "=" ? n.tex : calcToTex(raw);
};
/** Kot visibleIssue, z ugotovitvijo za opombo brez modela (AUDIT-060): { issue, fact } ali null. */
export function visibleFinding(text, claims) {
  const sols = new Map();
  for (const c of claims) {
    if (c.op !== "solve" || c.args.length < 3 || !/^[a-zA-Z]$/.test(c.args[1])) continue;
    // logaritemske enačbe: zapisi vrednosti (osnova, \log_2) se berejo nezanesljivo (pregled prevzema 6)
    const unsureEq = /log|(?<![a-zA-Z])ln(?![a-zA-Z])/i.test(c.args[0]);
    const raw = c.args[2].split(/[,;]/).map((x) => x.trim()).filter(Boolean);
    const vals = raw.map(numOf);
    const prev = sols.get(c.args[1]) || { vals: [], raw: [], text: [], eqs: [], unsure: false };
    sols.set(c.args[1], { vals: [...prev.vals, ...vals.filter((x) => x !== null)], raw: [...prev.raw, ...raw], text: [...prev.text, c.args[2]], eqs: [...prev.eqs, c.args[0]], unsure: prev.unsure || unsureEq || !raw.length || vals.includes(null) });
  }
  for (const [v, s] of sols) {
    if (s.unsure) continue;
    const near = (x, y) => close(x.n, y) || Math.abs(x.n - y) <= x.tol * (1 + 1e-9);
    const seen = visibleValues(text, v);
    const keys = new Set();
    const distinct = seen.filter((x) => !keys.has(+x.n.toPrecision(9)) && keys.add(+x.n.toPrecision(9)));
    if (!distinct.length || distinct.length > new Set(s.vals).size) continue;
    // Navedeni koreni x₁, x₂ (AUDIT-064): besedilo kot rešitev navede natanko toliko oštevilčenih korenov, kot jih ima
    // preverjena rešitev, vsak z eno vrednostjo. Napačen koren je napaka, tudi če je drugi pravilen (prej: pravilna
    // vrednost kjerkoli v besedilu je ugotovitev utišala). Oštevilčenje je pozitiven znak, da gre za isto nalogo; le indeksi
    // 1 … n (x₀ je npr. teme, ne koren).
    const roots = new Set(s.vals.map((y) => +y.toPrecision(12)));
    const byIdx = new Map();
    for (const x of seen.filter((x) => +x.idx >= 1 && +x.idx <= roots.size)) byIdx.set(x.idx, [...(byIdx.get(x.idx) || []), x]);
    if (roots.size >= 2 && byIdx.size === roots.size && [...byIdx.values()].every((a) => a.every((x) => close(x.n, a[0].n)))) {
      const stated = [...byIdx.values()].map((a) => a[0]);
      const wrongRoots = stated.filter((x) => !s.vals.some((y) => near(x, y)));
      const missing = new Set(stated.map((x) => +x.n.toPrecision(12))).size < roots.size; // x₁ = x₂ = 2 pri korenih 2 in 3
      if (wrongRoots.length || missing) {
        const shown = stated.map((x) => String(+x.n.toPrecision(10)).replace(".", ",")).join(", ");
        return { issue: `the answer text states the roots ${v} = ${shown}, but the exactly checked solution is ${v} = ${s.text.join("; ")}`, fact: null };
      }
    }
    // Pravilna vrednost kjerkoli v besedilu (tudi v preskočeni vrstici): brez sodbe (pregled prevzema 4).
    const plain = String(text || "").replace(BLOCK_RE, "").replace(/<<META[^<>]*>>/g, "");
    if (anyValues(plain, v).some((n) => s.vals.some((y) => close(n, y)))) continue;
    const bad = distinct.filter((x) => !s.vals.some((y) => near(x, y)));
    if (bad.length) {
      const issue = `the answer text states ${v} = ${bad.map((x) => String(+x.n.toPrecision(10)).replace(".", ",")).join(", ")}, but the exactly checked solution is ${v} = ${s.text.join("; ")}`;
      const wrong = bad.map((x) => numTex(x.n)).every((n) => n?.rel === "=") ? bad.map((x) => `${v} = ${numTex(x.n).tex}`).join(",\\; ") : null;
      const rights = s.vals.map((x, i) => valTex(x, s.raw[i]));
      const right = rights.every(Boolean) ? rights.map((r) => `${v} = ${r}`).join(",\\; ") : null;
      const eq = new Set(s.eqs).size === 1 ? calcToTex(s.eqs[0]) : null;
      // Opomba le ob pozitivnih znakih (pregled A, 018af7ab6): vse navedbe neznanke so ista (napačna) vrednost, zadnja
      // je predstavljena kot rezultat, vrstica ni zgled, vaja, teme, enota … Sicer brez opombe (kot main).
      const lines = plain.split("\n");
      const seg = new RegExp(`(?:^|[^a-zA-Z\\\\])${v}(?:_\\{?\\d+\\}?)?\\s*(?:=|\\\\approx)\\s*([-−]?\\d+(?:(?:[.,]|\\{,\\})\\d+)?)\\s*$`);
      const hasVar = new RegExp(`(?<![a-zA-Z\\\\])${v}(?![a-zA-Z])`);
      const found = [];
      for (const [i, l] of lines.entries()) {
        for (const mm of l.matchAll(/\$\$([\s\S]+?)\$\$|\$([^$\n]+?)\$/g)) {
          if (!hasVar.test(mm[1] ?? mm[2])) continue;
          const k = seg.exec(mm[1] ?? mm[2]);
          found.push({ i, start: mm.index, end: mm.index + mm[0].length, x: k ? Number(k[1].replace("−", "-").replace("{,}", ".").replace(",", ".")) : NaN });
        }
      }
      const last = found.at(-1);
      const safe = bad.length === 1 && !!last && found.every((f) => Math.abs(f.x - bad[0].n) <= 1e-9 * Math.max(1, Math.abs(bad[0].n))) && noteLine(`${prevLine(lines, last.i)}\n${lines[last.i]}`) && presentedAsResult(plain, lines, last.i, last.start, last.end);
      return { issue, fact: wrong && right && safe ? { kind: "value", wrong, eq, right } : null };
    }
  }
  return null;
}

/** Celoten krog za besedilo: trditve iz bloka → { checked, issue, failed, unsure, claims }. */
export async function checkAnswerClaims(text) {
  const claims = parseClaims(text);
  if (!claims.length) return { checked: 0, issue: null, failed: [], unsure: [], claims: 0 };
  const r = await checkClaims(claims, { kalkulator: true });
  // Vidno besedilo le proti blokom, ki jih je SymPy res potrdil (pregled prevzema 2): nepreverjen blok ali blok z le
  // enim od dveh korenov ni »točno preverjena rešitev«; brez SymPy ni primerjave.
  const own = claimIssue(r);
  const seen = own || r.failed.length ? null : visibleFinding(text, r.confirmed || []);
  // fact: ugotovitev za opombo brez modela (AUDIT-060); trditev iz bloka brez nje dobi splošno opombo
  return { ...r, issue: own || seen?.issue || null, fact: seen?.fact || null, claims: claims.length };
}

// Števec (kv »racun_statistika«): { "2026-11-11": { odgovori, z_blokom, potrjene, napake, nepreverjene, popravki } },
// zadnjih 60 dni; pove, kolikšen del odgovorov je koda res preverila in kako se je končal popravek njenih ugotovitev.
// Samo števila po dnevu (UTC). Napaka pri zapisu ne ustavi odgovora.
export const STATS_KV = "racun_statistika";
// Današnji zapis prebere, spremeni in shrani (oba števca spodaj): ista oblika dneva, istih zadnjih 60 dni.
function noteDay(db, now, change) {
  try {
    const day = new Date(now).toISOString().slice(0, 10);
    const cur = JSON.parse(db.prepare("SELECT value FROM kv WHERE key = ?").get(STATS_KV)?.value || "{}");
    change((cur[day] ||= { odgovori: 0, z_blokom: 0, potrjene: 0, napake: 0, nepreverjene: 0 }));
    for (const k of Object.keys(cur).sort().slice(0, -60)) delete cur[k];
    db.prepare("INSERT OR REPLACE INTO kv (key, value) VALUES (?, ?)").run(STATS_KV, JSON.stringify(cur));
  } catch {
    // brez tabele kv (stara baza v testu) ali neberljiv zapis: števec ostane, kot je
  }
}
export function noteClaimStats(db, { hadBlock, res }, now = Date.now()) {
  noteDay(db, now, (d) => {
    d.odgovori++;
    if (hadBlock) d.z_blokom++;
    d.potrjene += (res?.checked || 0) - (res?.failed?.length || 0);
    d.napake += res?.failed?.length || 0;
    d.nepreverjene += res?.unsure?.length || 0;
  });
}

// Števec izidov popravka (polje »popravki« dneva; docs/spremljanje.md): za vsako ugotovitev kode, pri kateri strežnik
// popravek poskusi (server/app.js), natanko en izid, po stopnji in vrsti ugotovitve:
//   popravki: { "SS": { "trdna": { "popravljeno": 2, "zavrnjeno_ok": 1 }, "blaga": { "zavrnjeno_ok": 4 } } }
// Vrste: trdna (koda ima dejstvo za opombo), trdna_brez_dejstva (opombe brez modela zanjo ni: napačen račun ali vrednost
// v vmesnem koraku, ki ni podan kot rezultat, trditev iz bloka RACUN, vrstica z uro, ostankom, zgledom ali enoto,
// spremenjena naloga, kemija, °C in primeri, ko koda sama dvomi: prava vrednost drugje v odgovoru, zaokrožen rezultat
// besedilne naloge, pretvorba enot, »namesto«), blaga (AUDIT-066). Izidi: popravljeno, zavrnjeno_ok (model popravka je
// odgovoril brez bloka popravka, praviloma z »OK«), brez_popravka_meja, napaka_klica, prekinjeno. Dokaz kode model z
// »OK« zavrne v trdna in v trdna_brez_dejstva (docs/spremljanje.md).
export const FIX_KINDS = ["trdna", "trdna_brez_dejstva", "blaga"];
export const FIX_OUTCOMES = ["popravljeno", "zavrnjeno_ok", "brez_popravka_meja", "napaka_klica", "prekinjeno"];
export function noteFixOutcome(db, { stopnja, vrsta, izid }, now = Date.now()) {
  if (!STOPNJE.includes(stopnja) || !FIX_KINDS.includes(vrsta) || !FIX_OUTCOMES.includes(izid)) return;
  noteDay(db, now, (d) => {
    const v = (((d.popravki ||= {})[stopnja] ||= {})[vrsta] ||= {});
    v[izid] = (v[izid] || 0) + 1;
  });
}

// Seštevek števil po poljih, poljubno globoko. Zbiralnik je brez prototipa (ime polja iz baze ne more zadeti
// podedovane lastnosti); vrednost druge oblike, kot jo ima polje že od prej, se preskoči.
function addCounts(acc, v) {
  for (const [k, x] of Object.entries(v)) {
    if (typeof x === "number") {
      if (Number.isFinite(x) && typeof (acc[k] ?? 0) === "number") acc[k] = (acc[k] ?? 0) + x;
    } else if (x && typeof x === "object" && !Array.isArray(x) && typeof (acc[k] ??= Object.create(null)) === "object") addCounts(acc[k], x);
  }
  return acc;
}
/**
 * Števci iz kv (»racun_statistika«, »pregledi_preskoceni«) za zadnjih `days` dni (UTC, z današnjim; 1–60) in vsote:
 * { days, od, do, neberljivo: [ključ …], <ključ>: { dnevi: { "2026-12-10": {…} }, vsota: {…} } }. Neberljiv zapis
 * (pokvarjen JSON, baza brez tabele kv) je prazen in naveden v »neberljivo«, da ničle niso videti kot meritev.
 */
export function countersReport(db, keys, { days = 30, now = Date.now() } = {}) {
  const n = days >= 1 ? Math.min(60, Math.trunc(days)) : 30;
  const to = new Date(now).toISOString().slice(0, 10);
  const from = new Date(Date.parse(to) - (n - 1) * 86400000).toISOString().slice(0, 10);
  const out = { days: n, od: from, do: to, neberljivo: [] };
  for (const key of keys) {
    let all = null;
    try {
      all = JSON.parse(db.prepare("SELECT value FROM kv WHERE key = ?").get(key)?.value || "{}");
    } catch {
      // neberljivo (spodaj)
    }
    if (!all || typeof all !== "object" || Array.isArray(all)) {
      out.neberljivo.push(key);
      all = {};
    }
    const dnevi = {};
    const vsota = Object.create(null);
    for (const d of Object.keys(all).sort()) {
      if (!/^\d{4}-\d{2}-\d{2}$/.test(d) || d < from || d > to || !all[d] || typeof all[d] !== "object" || Array.isArray(all[d])) continue;
      dnevi[d] = all[d];
      addCounts(vsota, all[d]);
    }
    out[key] = { dnevi, vsota };
  }
  return out;
}

// Skrbnik (z računi) ali računalnik s strežnikom (brez računov), kot GET /api/admin/rast (server/rast.js):
// GET /api/admin/racun-statistika?days=30 (največ 60). Samo števila po dnevu in stopnji, nič o učencih.
// skipKv: ključ števca preskočenih pregledov (SKIP_KV iz server/live-check.js; poda ga server/app.js, ker to datoteko
// uvaža tudi scripts/check-lesson.js in preverjanja odgovorov ne potrebuje).
export function mountRacunStatistika(app, store, { accounts, isLocalRequest, skipKv }) {
  app.get("/api/admin/racun-statistika", (req, res) => {
    const ok = accounts ? !!req.parent?.is_admin : isLocalRequest(req);
    if (!ok) return res.status(403).json({ error: "Samo za skrbnika." });
    const days = typeof req.query.days === "string" && /^[1-9]\d{0,8}$/.test(req.query.days) ? Number(req.query.days) : 30;
    res.json(countersReport(store.db, [STATS_KV, skipKv].filter(Boolean), { days }));
  });
}
