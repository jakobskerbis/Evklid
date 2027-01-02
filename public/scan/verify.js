// Preverjanje rešitev, ki jih napiše AI (strežnik in vmesnik uporabljata isto kodo).
// Polinomske enačbe in neenačbe preverimo točno (public/scan/algebra.js: rešitve oblike u + w·√c brez decimalk,
// Sturmov izrek za popolnost, kritične točke neenačbe); drugo numerično: rešitve vstavimo v enačbo,
// izraze primerjamo v naključnih točkah, odvode z numeričnim odvodom, nedoločene integrale z odvajanjem.
// Vsak izid ima status iz public/scan/status.js; numerična potrditev nikoli ni »Preverjeno« (AUDIT-001).
import { parse, compile, integrate } from "../graph/math.js";
import { prep, splitSystem, satisfies, equalNumerically, bigLiteral, kombinatorika, argumentiKlica } from "./solvecore.js";
import { tryPoly, withLimit, surdOf, polyEquationProof, polyGcd, inequalityCheck, qFromFloat, evalCs, constQ, P, Q } from "./algebra.js";
import { statusOf } from "./status.js";
import { tocnoVPlavajoci, tocnoResi, imenovalecTocnoNic, mesaneVelikosti, negotovoBlizu, negotovaPotenca, stopinjeNeznanke } from "./natancnost.js";
import { podizrazi, nedefiniranVmes, kriticneTocke, odprtRob, kriticnoBlizu } from "./definiranost.js";

const fin = Number.isFinite;

function fnOf(text) {
  try {
    return compile(parse(prep(text)));
  } catch {
    return null;
  }
}

// vrednost »2«, »-1/3«, »sqrt(2)«, »π/6 + 2kπ« (k = 0, 1, −1)
// Zapis števila v rešitvi: »1.4e6«, »1e-3« → 1.4*10^(6), 10^(-3) (sicer bi »e« prebrali kot Eulerjevo število),
// »−1.414« (unicode minus) in »- 1.414« (presledek za predznakom) → »-1.414«.
const stevilo = (t) =>
  String(t ?? "")
    .replace(/−/g, "-")
    .replace(/^\s*([+-])\s+/, "$1")
    .replace(/(\d)[eE]([+-]?\d+)(?![\d.])/g, "$1*10^($2)");

function values(expr) {
  const f = fnOf(stevilo(expr));
  if (!f) return [];
  const out = [];
  for (const k of [0, 1, -1]) {
    const v = f({ k });
    if (fin(v)) out.push(v);
  }
  return [...new Set(out)];
}

const brezSpremenljivke = (s) => String(s).replace(/^\s*[a-zA-Z](?:_\{?\d+\}?)?\s*=(?!=)/, "");
// Člen seznama rešitev, kot ga lahko zapiše AI: »≈1414«, »x_{1,2} = ±2«, »3,-2« (seznam v enem nizu), »1 ± √2«.
// false, če kakega dela ne preberemo (»x∈{√2}«, »$2k ∨ 1.000$«; AUDIT-132).
function berljiva(clen) {
  const t = String(clen);
  const deli = [];
  let d = 0;
  let del = "";
  for (let i = 0; i < t.length; i++) {
    const c = t[i];
    d += "([{".includes(c) ? 1 : ")]}".includes(c) ? -1 : 0;
    if (d === 0 && (c === ";" || (c === "," && !(/\d/.test(t[i - 1] || "") && /\d/.test(t[i + 1] || ""))))) (deli.push(del), (del = ""));
    else del += c;
  }
  deli.push(del);
  if (BREZ_RESITVE.test(t)) return true;
  return deli.every((x) => {
    const p = x
      .replace(/^\s*[a-zA-Z](?:_\{?\d+(?:,\d+)?\}?)?\s*=(?!=)/, "")
      .replace(/^\s*(?:≈|~|\\approx)\s*/, "")
      .trim();
    if (!p) return false;
    if (!p.includes("±")) return beremo(p);
    const [a, b] = p.split("±");
    return beremo(b) && (!a.trim() || beremo(a));
  });
}
const BREZ_RESITVE = /^\s*((enačba\s+|sistem\s+)?(ni|nima)\s+rešit(ev|ve)|(the\s+equation\s+has\s+)?no\s+(real\s+)?solutions?|none|∅|\{\s*\})\s*\.?\s*$/i;
// vrednost ali vsaj izraz, ki ga razčlenjevalnik prebere (»i« ni realno število, a ga SymPy razume)
const beremo = (p) => {
  if (values(p).length) return true;
  try {
    parse(prep(stevilo(p)));
    return true;
  } catch {
    return false;
  }
};
const K_MEJA = 400;
const OKNO_MAX = 2000;
/**
 * Navedene rešitve kot družine x(k), k celo (»π/3 + 2kπ«, »(−1)^k·π/6 + kπ«; rešitev brez k je konstantna družina):
 * [{ vrednosti: x(k) za k ∈ [−400, 400], tol }] ali null, če katere ni mogoče prebrati. tol je pol zadnjega mesta
 * zaokrožene decimalke (1.585), kot pri neperiodičnih rešitvah.
 */
function druzineResitev(solutions) {
  const out = [];
  for (const s of solutions) {
    const raw = brezSpremenljivke(s);
    const f = fnOf(stevilo(raw));
    if (!f) return null;
    const vrednosti = [];
    for (let k = -K_MEJA; k <= K_MEJA; k++) {
      const x = f({ k });
      if (fin(x)) vrednosti.push(x);
    }
    if (!vrednosti.length) return null;
    // linearna družina a + b·k: k izračunamo neposredno (kπ/100 ima na [−20, 20] več kot 800 vrednosti)
    const [f0, f1, f2] = [0, 1, 2].map((k) => f({ k }));
    const linearna = [f0, f1, f2].every(fin) && Math.abs(f2 - 2 * f1 + f0) <= 1e-9 * Math.max(1, Math.abs(f0), Math.abs(f2));
    out.push({ f, vrednosti, linearna: linearna && Math.abs(f1 - f0) > 1e-12 ? { a: f0, b: f1 - f0 } : null, tol: tolResitve(raw) || 0, konst: vrednosti.every((x) => Math.abs(x - vrednosti[0]) < 1e-12 * Math.max(1, Math.abs(x))) });
  }
  return out;
}

/** Imenovalci enačbe (deli z »/«) kot funkcije: ničla L − D, kjer je imenovalec 0, je vrzel, ne rešitev. */
function imenovalci(problemText) {
  const out = [];
  const isci = (n) => {
    if (!n || typeof n !== "object") return;
    if (n.k === "/" && n.b) {
      try {
        out.push(compile(n.b));
      } catch {
        /* neprevedljiv imenovalec: ne izločamo */
      }
    }
    for (const c of Object.values(n)) {
      if (Array.isArray(c)) c.forEach(isci);
      else if (c && typeof c === "object") isci(c);
    }
  };
  try {
    isci(parse(prep(problemText)));
  } catch {
    /* brez imenovalcev */
  }
  return out;
}

/** Ali je kak imenovalec enačbe pri x = vrednost točno 0 (vrednost ni v definicijskem območju; AUDIT-129). */
export function vImenovalcu(problemText, v, vrednost) {
  const x = values(String(vrednost))[0];
  return fin(x) && imenovalci(problemText).some((d) => d({ [v]: x }) === 0);
}

/**
 * Zaokroženo krajišče neenačbe (»x < 0.33« za 3x < 1): ali je vsako decimalno število v zapisu pol zadnjega mesta od
 * ničle kake strani L − D (vpliv premika ±pol enote na L − D pokrije |L − D|). false = kako krajišče je dlje (dokaz,
 * da zaokrožitev ne pojasni razlike), null = ne sodimo (zapis ni iz golih števil, L − D ob krajišču ni definiran).
 */
export function krajisceBlizu(problemText, v, value) {
  let ast;
  try {
    ast = parse(prep(problemText));
  } catch {
    return null;
  }
  if (ast?.k !== "cmp") return null;
  // Le polinomske strani: brez polov, logaritemskih singularnosti in meja območja je krajišče množice rešitev ničla L − D
  // (pregled 3: ln|3x−1| < 0 ima izločeno točko 1/3, kjer L − D ni 0). Drugače ne sodimo.
  if (!ast.ops.every((_, i) => sidesPoly(ast.terms[i], ast.terms[i + 1], v))) return null;
  const razlike = ast.ops.map((_, i) => {
    try {
      const [L, R] = [compile(ast.terms[i]), compile(ast.terms[i + 1])];
      return (x) => L({ [v]: x }) - R({ [v]: x });
    } catch {
      return null;
    }
  });
  if (razlike.some((f) => !f)) return null;
  // Sodimo le zapis iz golih števil, relacij in intervalov (»x < 0.33«, »(-oo, 0.33)«, »x<-1.41 ali x>1.41«). Funkcija,
  // potenca, ulomek, eksponentni zapis, k ali računska operacija med števili (»ln(2.5)«, »3.3e-1«, »0.52+6.28k«): null.
  const golo = String(value ?? "")
    .replace(/−/g, "-")
    .replace(/\b(?:ali|or|in|U|oo|inf|infty)\b|[∞∪∈≤≥]/g, " ")
    .replace(new RegExp(`(?<![A-Za-z])${v}(?![A-Za-z])`, "g"), " ");
  if (!/^[\d\s.,;<>=()[\]+-]*$/.test(golo) || /[\d.]\s*[+-]\s*[\d.]/.test(golo)) return null;
  const stevila = [...golo.matchAll(/(?<![\d.])-?\d*\.(\d+)(?![\d.])/g)];
  if (!stevila.length) return null;
  for (const m of stevila) {
    const x = Number(m[0]);
    const h = 0.5 * 10 ** -m[1].length;
    let neznano = false;
    const blizu = razlike.some((f) => {
      const y = f(x);
      // največja sprememba L − D na [x − h, x + h] (41 točk; ničla na intervalu jo omeji navzdol z |L − D|), z rezervo 5 % za vzorčenje
      let zamik = 0;
      for (let i = 0; i <= 40; i++) {
        const yt = f(x - h + (2 * h * i) / 40);
        if (!fin(yt)) return (neznano = true);
        zamik = Math.max(zamik, Math.abs(yt - y));
      }
      if (!fin(y)) return (neznano = true);
      return Math.abs(y) <= zamik * 1.05 + 1e-9 * Math.max(1, Math.abs(x));
    });
    if (neznano) return null;
    if (!blizu) return false;
  }
  return true;
}

/**
 * Periodične rešitve: ničle L − D na oknu, ki jih ne zajame nobena navedena družina. Okno je vsaj [−20, 20] (kot
 * SymPy, worker.py solve_one) in zajame vsaj dve periodi najdaljše družine (gosta mreža scanRoots se razširi), največ ±2000.
 * Vrne seznam manjkajočih ničel, najbližje 0 najprej ([] = na oknu nič ne manjka: ni dokaz za vse k, zato pravilen
 * odgovor ostane »delno«).
 */
function manjkajoceDruzine(problemText, v, druzine) {
  let okno = 20;
  for (const d of druzine) {
    const sredina = d.vrednosti[K_MEJA] ?? d.vrednosti[0];
    const korak = d.vrednosti.length > K_MEJA + 1 ? Math.abs(d.vrednosti[K_MEJA + 1] - sredina) : 0;
    if (fin(korak) && fin(sredina)) okno = Math.max(okno, 2 * korak + Math.abs(sredina));
  }
  okno = Math.min(okno, OKNO_MAX); // perioda daljša od ~1000: preverimo vsaj ±2000 (manj ničel, nikoli lažni alarm)
  const ims = imenovalci(problemText);
  const vrzel = (r) => ims.some((d) => {
    const y = d({ [v]: r });
    return fin(y) && Math.abs(y) < 1e-6 * Math.max(1, Math.abs(r)); // ničla je najdena na ~10⁻⁸
  });
  // Vsak član družine (k) pokrije le eno ničlo: zaokrožen »0.5+2k« ne sme pokriti dveh bližnjih ničel 0,455 in 0,545
  // (pregled AUDIT-131). Ključ je družina in k (oz. indeks vrednosti).
  const zasedeni = new Map();
  const pokrita = (r) => druzine.some(({ f, vrednosti, linearna, tol }, di) => {
    const meja = Math.max(1e-6 * Math.max(1, Math.abs(r)), tol * 1.0001);
    let kljuc = null;
    if (linearna) {
      const k = Math.round((r - linearna.a) / linearna.b);
      if (Math.abs(f({ k }) - r) <= meja) kljuc = `${di}:${k}`;
    } else {
      const i = vrednosti.findIndex((x) => Math.abs(x - r) <= meja);
      if (i >= 0) kljuc = `${di}:${i}`;
    }
    if (kljuc === null) return false;
    const prej = zasedeni.get(kljuc);
    if (prej !== undefined && Math.abs(prej - r) > 1e-6 * Math.max(1, Math.abs(r))) return false;
    zasedeni.set(kljuc, r);
    return true;
  });
  const nicle = scanRoots(problemText, v, Math.max(50, okno)).filter((r) => Math.abs(r) <= okno);
  const manjka = nicle.filter((r) => !vrzel(r) && !pokrita(r));
  // Manjkajoče ničle, ki se kopičijo (sin(1/x) = 0 pri x → 0, k zunaj [−400, 400]): popolnosti ne moremo oceniti,
  // ostane »delno«. Ena pokrita soseda (cos x = 0,9999999: ±0,00045) ni kopičenje.
  if (manjka.some((r) => manjka.some((q) => q !== r && Math.abs(q - r) < 1e-3))) return [];
  return manjka.sort((x, y) => Math.abs(x) - Math.abs(y) || x - y); // najbližje 0 najprej (−π/3 pred 5π/3)
}

// Ničle L − D (za rešitve, ki jih AI morda ni našel): gosta mreža na [−50, 50], redkejša (geometrijska) do ±10⁶,
// predznak se zamenja → bisekcija; dotikalne ničle (|L − D| ima lokalni minimum ≈ 0, npr. |x − 1,1| = 0) → zlati rez.
// Ali sta bližnji točki a in b dve različni ničli funkcije g? Da, kadar je na sredini med njima pol (1 ± 10⁻¹⁰ pri
// 1/(x − 1)² = 10²⁰; MAT-04). Grbe (|x − 100| = 10⁻¹⁰) ne iščemo: tam je g zaradi odštevanja šumno in bi šum ločil
// približka iste ničle (pravilen odgovor bi bil »nepopoln«).
function locena(g, a, b) {
  return a !== b && !fin(g((a + b) / 2));
}

function scanRoots(eqText, v, meja = 50, okoli = []) {
  let ast = typeof eqText === "string" ? null : eqText; // drevo »L = D« (neenačbe, AUDIT-404)
  try {
    ast ||= parse(prep(eqText));
  } catch {
    return [];
  }
  if (ast.k !== "cmp" || ast.terms.length !== 2 || ast.ops[0] !== "=") return [];
  const L = compile(ast.terms[0]);
  const R = compile(ast.terms[1]);
  const g = (x) => L({ [v]: x }) - R({ [v]: x });
  const fs = podizrazi(ast);
  const tol = (x) => 1e-9 * Math.max(1, Math.abs(L({ [v]: x })), Math.abs(R({ [v]: x })));
  const xs = [];
  // gosta mreža s korakom 1/40 (pri širšem oknu periodičnih družin največ 80 000 točk)
  const n = Math.min(80000, Math.ceil(80 * meja));
  for (let i = 0; i <= n; i++) xs.push(-meja + (2 * meja * i) / n);
  for (let i = 1; i <= 400; i++) {
    const x = meja * Math.pow(1e6 / meja, i / 400);
    xs.push(x, -x);
  }
  // Okolica navedenih rešitev (ponovni pregled ChatGPT 24. 12.): 1/(x − 0,123)² = 10⁶ ima ničli 0,122 in 0,124 v istem
  // koraku mreže kot pol, zato je iskanje obe zgrešilo in »0,122« sam je dobil »Numerično«.
  for (const x of new Set(okoli)) if (fin(x)) for (let k = 1; k <= 15; k++) for (const m of [1, 2, 5]) xs.push(x - m * 10 ** -k * Math.max(1, Math.abs(x)), x + m * 10 ** -k * Math.max(1, Math.abs(x)));
  // Pol točno na mreži (1/(x − 1) = 1000 pri x = 1): ničla 1,001 leži v istem koraku kot pol in bi ostala skrita.
  // Okoli vsake osamljene nedefinirane točke mreže (ne na robu območja, npr. √(x − 60)) dodamo točke na razdaljah 10⁻² … 10⁻¹⁵
  // (1/x² = 10²⁰ ima ničli ±10⁻¹⁰ tik ob polu 0; MAT-04).
  // brez podvojenih točk: par z isto x bi iskanje minimuma bralo kot minimum (dvojna rešitev, navedena dvakrat; pregled 3)
  const urejeno = () => {
    xs.sort((a, b) => a - b);
    for (let i = xs.length - 1; i > 0; i--) if (xs[i] === xs[i - 1]) xs.splice(i, 1);
  };
  urejeno();
  const fx = xs.map((t) => fin(g(t)));
  // Pol je lahko tudi več sosednjih nedefiniranih točk mreže tik skupaj (okolica navedene rešitve 0,49 doda 0,49 + 0,01 = 0,5
  // ob točki mreže 0,5): štejemo jih kot en pol, sicer ničla 0,51 med polom in naslednjo točko ostane skrita
  const poli = [];
  for (let i = 0; i < xs.length; i++) {
    if (fx[i]) continue;
    let j = i;
    while (j + 1 < xs.length && !fx[j + 1] && xs[j + 1] - xs[i] <= 1e-9 * Math.max(1, Math.abs(xs[i]))) j++;
    if (fx[i - 1] !== false && fx[j + 1] !== false) poli.push((xs[i] + xs[j]) / 2);
    i = j;
  }
  for (const x of poli) for (let k = 2; k <= 15; k++) xs.push(x - 10 ** -k * Math.max(1, Math.abs(x)), x + 10 ** -k * Math.max(1, Math.abs(x)));
  urejeno();
  const ys = xs.map(g);
  const roots = [];
  // Odpravljiva vrzel ((x² − 1)/(x + 1) = −2 pri x = −1): iskanje najde »ničlo« tik ob točki, kjer enačba ni
  // definirana, L − D pa je okoli nje zvezna in majhna (pri polu bi bila ogromna). Taka točka ni rešitev (N-01, luknja-009).
  const hole = (r) =>
    [1, 2, 3, 4, 5, 6, 8, 10, 12].some((k) => {
      const s = Math.round(r * k) / k;
      const h = 1e-6 * Math.max(1, Math.abs(s));
      return Math.abs(r - s) <= 1e-6 * Math.max(1, Math.abs(s)) && !fin(g(s)) && [s - h, s + h].every((t) => fin(g(t)) && Math.abs(g(t)) <= 1e-3);
    });
  // Podkoračitev (AUDIT-418): 5^(x + 1) in 25^(x + 2) sta pri x < −464 v plavajoči vejici oba 0, zato je bila vsaka točka repa
  // »ničla«. Ničla ni, kadar sta obe strani 0 tudi v okolici, bližje izhodišču pa ne (x² = x³ pri 0 ostane ničla, x − x = 0 kot prej).
  const podTlemi = (t) => [L({ [v]: t }), R({ [v]: t })].every((y) => fin(y) && Math.abs(y) < 1e-300);
  const podkoracitev = (r) => {
    const h = 1e-3 * Math.max(1, Math.abs(r));
    if (!(podTlemi(r) && podTlemi(r - h) && podTlemi(r + h))) return false;
    for (let t = r / 2; Math.abs(t) >= 1; t /= 2) if (!podTlemi(t)) return true;
    return false;
  };
  const add = (r, rob = false) => {
    if (hole(r) || podkoracitev(r)) return;
    // podizraz tam ni definiran (exp(ln(x)) = 0 pri 0: exp(−∞) = 0 v plavajoči vejici) ali je prekoračil obseg: ni rešitev
    if (nedefiniranVmes(fs, v, r)) return;
    // ničli na nasprotnih straneh pola (1 ± 10⁻¹⁰ pri 1/(x − 1)² = 10²⁰) sta dve, čeprav sta zelo blizu (MAT-04)
    if (fin(g(r)) && (Math.abs(g(r)) <= tol(r) || rob) && !roots.some((q) => Math.abs(q - r) < 1e-6 * Math.max(1, Math.abs(r)) && !locena(g, q, r))) roots.push(r);
  };
  for (let i = 1; i < xs.length; i++) {
    const [px, x, py, y] = [xs[i - 1], xs[i], ys[i - 1], ys[i]];
    if (fin(py) !== fin(y)) {
      // rob definicijskega območja (npr. √(x − 60) = 0 ima ničlo v x = 60)
      let lo = px;
      let hi = x;
      for (let k = 0; k < 80; k++) {
        const m = (lo + hi) / 2;
        if (fin(g(m)) === fin(py)) lo = m;
        else hi = m;
      }
      // rob, ki ni v območju (exp(ln(x)) = 0 pri 0), ni rešitev
      if (!odprtRob(ast, v, fin(py) ? lo : hi)) add(fin(py) ? lo : hi);
      continue;
    }
    if (!fin(py) || !fin(y)) continue;
    if (py === 0) add(px);
    if (py * y < 0) {
      let lo = px;
      let hi = x;
      for (let k = 0; k < 80; k++) {
        const m = (lo + hi) / 2;
        if (g(lo) * g(m) <= 0) hi = m;
        else lo = m;
      }
      // Ničla na meji natančnosti (1 ± 10⁻¹⁰ pri 1/(x − 1)² = 10²⁰): sosednji števili z nasprotnim predznakom, L − D
      // majhen glede na strani. Pri polu (1/(x − ⅓)) je L − D tam ogromen in to ni ničla (MAT-04).
      // Skok (floor(x) + 10⁵·x = 300002,5) ni ničla: sprememba med sosednjima številoma mora ustrezati naklonu z obeh strani.
      const majhna = (t) => fin(g(t)) && Math.abs(g(t)) <= 1e-3 * Math.max(1, Math.abs(L({ [v]: t })), Math.abs(R({ [v]: t })));
      const gladka = () => {
        const w = hi - lo;
        const h = 1000 * w;
        const sl = (g(lo) - g(lo - h)) / h;
        const sr = (g(hi + h) - g(hi)) / h;
        const sum = 1e-12 * Math.max(1, Math.abs(L({ [v]: lo })), Math.abs(R({ [v]: lo })));
        return fin(sl) && fin(sr) && Math.abs(g(hi) - g(lo)) <= 10 * Math.max(Math.abs(sl), Math.abs(sr)) * w + sum;
      };
      // Strma, a zvezna ničla (∛(x − 0,6)·(x − 3,4) = 0: naklon je v ničli neskončen, zato gladka() ne velja): |L − D| se ob
      // približevanju manjša (skok floor(x) ostane enako velik, pri polu raste); pregled 3
      const strma = () => {
        const m = (lo + hi) / 2;
        const s = Math.max(1, Math.abs(m));
        return [-1, 1].every((z) => {
          const [a, b] = [g(m + z * 1e-6 * s), g(m + z * 1e-12 * s)];
          return fin(a) && fin(b) && Math.abs(b) <= 0.1 * Math.abs(a);
        }) && g(m - 1e-12 * s) * g(m + 1e-12 * s) < 0 && !kriticnoBlizu(ast, v, m);
      };
      add((lo + hi) / 2, hi - lo <= 8 * Number.EPSILON * Math.max(1, Math.abs(lo)) && majhna(lo) && majhna(hi) && (gladka() || strma()));
    } else if (i + 1 < xs.length && fin(ys[i + 1]) && Math.abs(y) <= Math.abs(py) && Math.abs(y) <= Math.abs(ys[i + 1]) && y * ys[i + 1] > 0) {
      let a = px;
      let b = xs[i + 1];
      const k = (Math.sqrt(5) - 1) / 2;
      for (let n = 0; n < 120 && b - a > 1e-15 * Math.max(1, Math.abs(a)); n++) {
        const c = b - k * (b - a);
        const d = a + k * (b - a);
        if (Math.abs(g(c)) < Math.abs(g(d))) b = d;
        else a = c;
      }
      // Dotik je globok minimum (|L − D| v njem ≪ v sosednjih točkah). Pri majhnih straneh (5^(3x − 2) = 25^(2x + 1) pri
      // x ≈ −4,2: obe ~10⁻¹¹) je plitev minimum pod absolutno toleranco 10⁻⁹, a ni ničla (pregled AUDIT-418).
      // Primerjava tudi na razdalji 10⁻³: točke okolice navedene rešitve (√2 ± 10⁻¹⁵) so tik ob dotiku (drugi pregled).
      const r = (a + b) / 2;
      const h = 1e-3 * Math.max(1, Math.abs(r));
      const okolica = Math.max(Math.abs(py), Math.abs(ys[i + 1]), ...[g(r - h), g(r + h)].filter(fin).map(Math.abs));
      if (Math.abs(g(r)) <= 1e-3 * okolica) add(r);
    }
  }
  return roots.sort((a, b) => Math.abs(a) - Math.abs(b));
}

// enačba z enim samim »=« (neenačbe in izrazi se ne preverjajo kot enačbe)
function isEquation(text) {
  try {
    const ast = parse(prep(text));
    return ast.k === "cmp" && ast.ops.every((o) => o === "=");
  } catch {
    return false;
  }
}

// Polinom L − D enačbe ali neenačbe z neznanko v (koeficienti a0..an kot Q), sicer null. Večja meja ulomkov:
// (x − 10¹²)(x − 2·10¹²)(x − 3·10¹²) ima koeficiente do 10³⁷.
const POLY_LIMIT = 10n ** 400n;
function sidesPoly(a, b, v) {
  try {
    return withLimit(POLY_LIMIT, () => {
      const pa = tryPoly(a);
      const pb = tryPoly(b);
      if (!pa || !pb || [...pa.vars(), ...pb.vars()].some((x) => x !== v)) return null;
      return pa.sub(pb).coeffs(v);
    });
  } catch {
    return null;
  }
}

// Zaokroženo decimalno število (»1.324718«): toleranca pol zadnjega mesta; drug zapis z decimalno piko: majhna
// toleranca (vrednost je približek); brez decimalk 0 (vrednost je točna).
// Periodična rešitev z zaokroženimi decimalkami (»0.17+2k«, »1.05+2kπ«; AUDIT-131): vpliv pol zadnjega mesta vsake
// decimalke na vrednost pri k = 0 (vsota). 0, če izraza ne preberemo. Prej je imela taka rešitev toleranco 10⁻¹², zato
// je bila pravilna zaokrožena rešitev »Napačno«.
function izrazTol(text) {
  const t = stevilo(text).replace(/(\d),(\d)/g, "$1.$2");
  const f = fnOf(t);
  const y0 = f?.({ k: 0 });
  if (!fin(y0)) return 0;
  let tol = 0;
  for (const m of t.matchAll(/(?<![\d.])\d*\.(\d+)(?![\d.])/g)) {
    const h = 0.5 * 10 ** -m[1].length;
    const y = fnOf(t.slice(0, m.index) + String(Number(m[0]) + h) + t.slice(m.index + m[0].length))?.({ k: 0 });
    if (!fin(y)) return 0;
    tol += Math.abs(y - y0);
  }
  return tol * 1.0001;
}
const periodicna = (s) => /(?<![A-Za-z])k(?![A-Za-z])/.test(String(s));
const tolResitve = (raw) => (periodicna(raw) && izrazTol(raw)) || decimalTol(raw);
function decimalTol(text) {
  const t = stevilo(text).trim();
  const m = /^[+-]?\d*\.(\d+)$/.exec(t);
  if (m) return 0.5 * 10 ** -m[1].length * 1.0001;
  return /\d\.\d/.test(t) ? 1e-12 : 0;
}

// Račun brez neznank z zaokroženim decimalnim rezultatom (1/3 → 0.33, √2 → 1.414): dovoljeno odstopanje (pol zadnjega
// mesta) ali 0, kadar zaokrožitve ne smemo sprejeti (pregled N-01 popravka):
//  - vsaj dve veljavni števki (»0.0« za 1/30000 in »0.3« za 1/3 nista preverljiva zaokrožitev);
//  - točna vrednost nima kratkega decimalnega zapisa: 1/2 + 1/4 = 0.75 ni »0.8« (naloga ne pove, da zaokrožimo);
//  - toleranca je velika v primerjavi s 53-bitno natančnostjo (15240740602.07 ni preverljiv s plavajočo vejico).
export function zaokrozenRacun(problemText, value) {
  const t = stevilo(String(value)).trim();
  const m = /^[+-]?(\d*)[.,](\d+)$/.exec(t);
  if (!m || (m[1] + m[2]).replace(/^0+/, "").length < 2) return 0;
  const tol = 0.5 * 10 ** -m[2].length;
  let v;
  try {
    v = compile(parse(prep(problemText)))({});
  } catch {
    return 0;
  }
  if (!fin(v) || tol < 1e-9 * Math.abs(v)) return 0;
  // Racionalna vrednost: točno, imenovalec le s 2 in 5 pomeni končen decimalni zapis (1/2^13 = 0.0001220703125).
  let q = null;
  try {
    q = withLimit(POLY_LIMIT, () => constQ(parse(prep(problemText))));
  } catch {
    q = null;
  }
  if (q) {
    let d = q.d;
    for (const p of [2n, 5n]) while (d % p === 0n) d /= p;
    return d === 1n ? 0 : tol;
  }
  // Sicer (√, π, ln …) številsko: le dokler v · 10ᵏ ostane v natančnosti plavajoče vejice (√6.25 = 2.5).
  for (let k = 0; k <= 12 && Math.abs(v * 10 ** k) <= 1e8; k++) {
    const w = v * 10 ** k;
    if (Math.abs(w - Math.round(w)) <= 1e-7) return 0; // kratek decimalni zapis
  }
  return tol;
}

// »2«, »-1/3«, »(1+sqrt(5))/2« → točno (Surd); sicer null
function exactValue(text) {
  try {
    return surdOf(parse(prep(stevilo(text))));
  } catch {
    return null;
  }
}

// Množica v zapisu »(-oo, 2) U [3, oo)«, »{1, 2}«, »R«, »{}« → intervali s krajišči { s: Surd|null, x: število };
// null = zapisa ne razumemo.
const INF = /^\s*([+-]?)\s*(oo|inf(inity)?|∞|\\infty)\s*$/i;
export function parseSet(text) {
  const src = normalizeSet(text);
  if (/^(\{\s*\}|∅|\\emptyset|none|ni rešitve|no solution)$/i.test(src)) return [];
  if (/^(R|ℝ|\\mathbb\{R\}|all|reals)$/i.test(src)) return [{ lo: null, hi: null }];
  const end = (e) => {
    const m = INF.exec(e);
    if (m) return m[1] === "-" ? { inf: -1 } : { inf: 1 };
    const x = compileValue(e);
    if (!Number.isFinite(x)) return null;
    return { s: exactValue(e), x, tol: decimalTol(e) };
  };
  const out = [];
  for (const part of src.split(/\s*(?:\bU\b|∪|\\cup)\s*/)) {
    const iv = /^([([])(.*),(.*)([)\]])$/.exec(part.trim());
    if (iv) {
      const lo = end(iv[2]);
      const hi = end(iv[3]);
      if (!lo || !hi || lo.inf === 1 || hi.inf === -1) return null;
      out.push({ lo: lo.inf ? null : lo, hi: hi.inf ? null : hi, loClosed: iv[1] === "[", hiClosed: iv[4] === "]" });
      continue;
    }
    const pt = /^\{(.*)\}$/.exec(part.trim());
    if (pt) {
      for (const e of pt[1].split(",")) {
        const p = end(e);
        if (!p || p.inf) return null;
        out.push({ point: p });
      }
      continue;
    }
    return null;
  }
  return out;
}
// Zapis množice v obliki, ki jo razumeta parseSet in SymPy (op ineq): »x ∈ [-2, 2]« → »[-2, 2]«,
// »]-2, 2[« (slovenski zapis) → »(-2, 2)«, »R \ {0}« → »(-oo, 0) U (0, oo)«.
export function normalizeSet(text) {
  let src = String(text ?? "")
    .replace(/\\left|\\right/g, "")
    .replace(/−/g, "-")
    .trim()
    .replace(/^[a-zA-Z]\s*(?:∈|\\in\b|in\b)\s*/, "")
    .trim();
  const minus = /^(R|ℝ|\\mathbb\{R\})\s*(?:\\|\\setminus|−|-)\s*\{(.*)\}$/.exec(src);
  if (minus) {
    const pts = minus[2]
      .split(/[,;]/)
      .map((t) => ({ t: t.trim(), x: compileValue(t) }))
      .filter((p) => p.t);
    if (!pts.length || pts.some((p) => !Number.isFinite(p.x))) return src;
    pts.sort((a, b) => a.x - b.x);
    const b = ["-oo", ...pts.map((p) => p.t), "oo"];
    return b
      .slice(1)
      .map((hi, i) => `(${b[i]}, ${hi})`)
      .join(" U ");
  }
  return src
    .split(/\s*(?:\bU\b|∪|\\cup)\s*/)
    .map((part) => {
      const m = /^([\]\[(])(.*),(.*)([\]\[)])$/.exec(part.trim());
      if (!m) return part.trim();
      return `${m[1] === "]" ? "(" : m[1]}${m[2].trim()}, ${m[3].trim()}${m[4] === "[" ? ")" : m[4]}`;
    })
    .join(" U ");
}
function compileValue(e) {
  try {
    return compile(parse(prep(e)))({});
  } catch {
    return NaN;
  }
}

/**
 * ai: { kind, variable, problem, solutions: [..], value, steps … }
 * Vrne { verified: bool, reason, missing: [x …], partial?, status }. verified: navedeno drži in nobena rešitev
 * ne manjka (lahko le numerično); partial: true = popolnosti (ni drugih rešitev) nismo preverili (sistem,
 * periodične rešitve). status: public/scan/status.js.
 */
// Lokalno ni mogoče izračunati (»Nepreverjeno«, ne »Napačno«; meritev brez SymPy 26. 11.):
// - funkcija, ki je razčlenjevalnik ne pozna (»gamma(5)« bi bil g·a·m·m·a·5); seznam, ker je »ab(a+b)« ali
//   »d/dx(x^2)« veljaven zapis;
// - log z več kot dvema argumentoma, ostanek C(…)/V(…), ki ni kombinatorika s celimi števili;
// - kombinatorika s spremenljivko (n!, nCr(n, 2)): kalkulator jo izračuna tudi za n = −4 ali n = 2,5 (gama).
const NEZNANE = /(?<![A-Za-z_])(?:factorial|atan2|gamma|Gamma|digamma|perm|comb|choose|fact|erf|beta|zeta|Sum|summation|product|integrate|diff|limit|Matrix|det|rank|Mod|arg|re|im|conjugate|Abs|Max|Min|Rational)\s*\(/;
const ENOMESTNE = /^(?:a?(?:sin|cos|tan|tg|ctg|cot)h?|arc(?:sin|cos|tan|tg|ctg|cot)|ln|lg|sqrt|exp|abs)$/;
function neizracunljivo(t, { identiteta = false, resitev = false } = {}) {
  if (t === undefined || t === null || t === "") return false;
  const s = prep(String(t));
  if (NEZNANE.test(s) || /(?<![A-Za-z_])[CV]\s*\(/.test(s)) return true;
  // Decimalna vejica v oklepaju (»arcsin(0,5)«, »(2,5+1)·2«, »sin²(0,5)«, »log(0,5)«): ni jasno, ali je to 0,5 ali
  // dva argumenta (točka). Lokalno bi »arcsin(0,5)« = 30° razglasili za napačno (AUDIT-101). Kombinatorika ima vedno
  // cela števila; funkcija z enim argumentom pa dveh ne sprejme, tudi s presledkom (»arcsin(0, 5)«).
  // Gleda prvotni zapis: prep iz »log(0,5)« naredi »logb(0, 5)«.
  const z = String(t);
  for (let i = z.indexOf("("); i >= 0; i = z.indexOf("(", i + 1)) {
    const k = argumentiKlica(z, i + 1);
    if (!k || k.args.length < 2) continue;
    const ime = /([A-Za-z_]\w*)\s*(?:\^\s*\d+|[²³])?\s*$/.exec(z.slice(0, i))?.[1] || "";
    // rešitev neenačbe je interval »(0,1)« (brez imena funkcije)
    if (/^(?:nCr|nPr|C|V|binomial)$/.test(ime) || (resitev && !ime)) continue;
    if (/\d,\d/.test(z.slice(i, k.end)) || ENOMESTNE.test(ime)) return true;
  }
  for (const m of s.matchAll(/(?<![A-Za-z_])(log|nCr|nPr)\s*\(/g)) {
    const k = argumentiKlica(s, m.index + m[0].length);
    if (!k) return true;
    if (m[1] === "log" ? k.args.length > 2 : !identiteta && k.args.some((a) => /[A-Za-z]/.test(a))) return true;
  }
  // Pri istovetnosti izrazov (n!/(n−2)! = n(n−1)) je razširitev z gama pravilna tudi za realne n: primerjava v
  // točkah velja. Pri enačbi bi dala tuje rešitve (nCr(n, 2) = 10 tudi pri n = −4).
  if (identiteta) return false;
  for (let i = s.indexOf("!"); i >= 0; i = s.indexOf("!", i + 1)) {
    if (s[i + 1] === "=") continue;
    if (/[A-Za-z]/.test(s[i - 1] || "")) return true;
    if (s[i - 1] === ")") {
      let d = 0;
      let j = i - 1;
      for (; j >= 0; j--) if ((d += s[j] === ")" ? 1 : s[j] === "(" ? -1 : 0) === 0) break;
      if (/[A-Za-z]/.test(s.slice(j, i))) return true;
    }
  }
  return false;
}

export function verifyAi(problemText0, ai1) {
  const problemText = kombinatorika(problemText0);
  const ai0 = ai1 && stopinjeNeznanke(problemText0, ai1);
  const ai = ai0 && { ...ai0, value: kombinatorika(ai0.value), ...(Array.isArray(ai0.solutions) ? { solutions: ai0.solutions.map(kombinatorika) } : {}) };
  const identiteta = ai?.kind === "expression" || ai?.kind === "arith";
  // rešitev (in vrednost pri neenačbi) je lahko interval »(0,1)«
  const resitve = [...(ai?.kind === "inequality" ? [ai?.value] : []), ...(Array.isArray(ai?.solutions) ? ai.solutions : [])];
  if (neizracunljivo(problemText, { identiteta }) || (ai?.kind !== "inequality" && neizracunljivo(ai?.value, { identiteta })) || resitve.some((t) => neizracunljivo(t, { identiteta, resitev: true }))) return { verified: false, reason: "parse", status: "unverified" };
  // vrednost, ki v ℝ ni definirana ali je kalkulator ne zna zanesljivo ((−1)^(1/10¹³)): brez sodbe, tudi s SymPy (MAT-04)
  if ([problemText, ai?.value, ...resitve].some(negotovaPotenca)) return { verified: false, reason: "parse", neberljivo: true, status: "unverified" };
  // prevelika števila: prebrana vrednost ni vrednost iz naloge, odloči SymPy (status »unverified«)
  if (bigLiteral(problemText) || [...(ai?.solutions || []), ai?.value].some((x) => bigLiteral(x))) return { verified: false, reason: "big", status: "unverified" };
  const r = check(problemText, ai);
  const ev = r.evidence || (r.verified ? { holds: true, how: "numeric", complete: r.partial ? "unknown" : "numeric" } : { holds: r.reason === "wrong" || r.reason === "missing" ? false : null });
  const status = statusOf(ev);
  const out = { ...r, partial: ev.complete === "unknown" || undefined, status };
  // Točen protiprimer (ulomki, Sturm): strežnik ga ne sme preglasiti s SymPy (server/scan.js verifyAiFull). Ne, kadar
  // naloga ali odgovor vsebuje i, I ali E: SymPy ju bere kot imaginarno enoto oz. konstanto, tryPoly kot spremenljivko.
  // Gledamo le rešitve in vrednost, ne besedila korakov (»i« je beseda v hrvaščini in italijanščini).
  if (ev.holds === false && ev.how === "exact" && !/(?<![A-Za-z])[iIE](?![A-Za-z])/.test(`${problemText} ${JSON.stringify([ai?.solutions, ai?.value])}`)) out.exact = true;
  delete out.evidence;
  if (!out.partial) delete out.partial;
  return r.verified ? { ...out, reason: null } : out;
}

// odvod polinoma po spremenljivki v (druge črke so konstante)
const polyDiff = (p, v) => new P(p.terms().filter(({ m }) => m[v]).map(({ m, c }) => ({ m: { ...m, [v]: m[v] - 1 }, c: c.mul(Q.of(m[v])) })));

// Vrsta naloge iz zapisa: integral in limito prepoznamo po zapisu, ne po tem, kako ju je AI poimenoval (meritev 26. 11.:
// integral z odgovorom 0 namesto 6 je ostal nepreverjen, ker AI ni rekel »integral«, in se ni ponovil). Le, ko zapis
// z njima začne: »2∫…«, »d/dx ∫…« in enačbe z integralom ali limito odloči vrsta, ki jo je dal AI (pregled).
export function kindOfText(text) {
  const s = String(text ?? "").replace(/\\int/g, "∫");
  if (/[=<>≤≥]/.test(s.replace(/->/g, "→"))) return null;
  if (parseIntegral(s)) return "integral";
  if (parseLimit(s)) return "limit";
  return null;
}
// meja integrala ali točka limite: {…}, (…) ali eno število ali ime (»10«, »-1«, »pi«, »oo«, »a«)
function bound(s, i) {
  const open = s[i];
  if (open === "{" || open === "(") {
    const close = open === "{" ? "}" : ")";
    let d = 0;
    for (let j = i; j < s.length; j++) {
      if (s[j] === open) d++;
      else if (s[j] === close && --d === 0) return { v: s.slice(i + 1, j).trim(), end: j + 1 };
    }
    return null;
  }
  const m = /^[-−]?(?:\d+(?:[.,]\d+)?|\\infty|[a-zA-Zπ∞]+)/.exec(s.slice(i));
  return m ? { v: m[0], end: i + m[0].length } : null;
}
// ∫_a^b f dx, ∫ f dx (zapis se začne z ∫) → { a, b, f, x } (a, b le pri določenem integralu)
export function parseIntegral(text) {
  const s = String(text ?? "").replace(/\\int/g, "∫").trim();
  if (!s.startsWith("∫")) return null;
  let i = 1;
  let a;
  let b;
  if (s[i] === "_") {
    const lo = bound(s, i + 1);
    if (!lo || s[lo.end] !== "^") return null;
    const hi = bound(s, lo.end + 1);
    if (!hi) return null;
    [a, b, i] = [lo.v, hi.v, hi.end];
  }
  const m = /^\s*(.+?)\s*(?:[*·]\s*)?(?:\\,\s*)?d([a-z])\s*$/.exec(s.slice(i));
  if (!m || /[∫]/.test(m[1])) return null;
  const meja = (v) => v?.replace(/\\pi/g, "pi").replace(/\\infty|∞/g, "oo");
  return { a: meja(a), b: meja(b), f: m[1], x: m[2] };
}
// Nedoločeni integral: »F + C« → »F« (konstanta je poljubna); null, če je C (ali K) še kje drugje (x^2 + C*x ni
// pravilen odgovor, SymPy pa bi C nadomestil z 0).
export function bezKonstante(value) {
  const v = String(value ?? "").replace(/\s*\+\s*[CK]\s*$/, "");
  return /(?<![A-Za-z])[CK](?![A-Za-z])/.test(v) ? null : v;
}
// lim_(x->a) f, lim_{x\to a} f (zapis se začne z lim) → { x, point, f }; točka za SymPy (oo, 0+, 0-)
export function parseLimit(text) {
  const m = /^\s*\\?lim\s*_\s*([({])\s*([a-z])\s*(?:->|→|\\to)\s*/.exec(String(text ?? ""));
  if (!m) return null;
  const s = String(text);
  const close = m[1] === "{" ? "}" : ")";
  let d = 1;
  let j = m[0].length;
  for (; j < s.length && d; j++) d += s[j] === m[1] ? 1 : s[j] === close ? -1 : 0;
  if (d) return null;
  const point = s
    .slice(m[0].length, j - 1)
    .replace(/\\infty|∞/g, "oo")
    .replace(/\^\s*\{?\s*([+-])\s*\}?\s*$/, "$1")
    .replace(/\s+/g, "");
  const f = s.slice(j).trim();
  return point && f ? { x: m[2], point, f } : null;
}

// Enačba sistema L = D pri zaokroženih vrednostih: |L − D| ne presega vpliva zaokrožitve, vsote po spremenljivkah
// največje spremembe L − D, ko vrednost premaknemo za pol zadnjega mesta (pri linearni enačbi točno, pri nelinearni
// zajame tudi ukrivljenost vzdolž osi). Le, kadar je kaka vrednost zaokrožena decimalka (AUDIT-128).
function blizuSistema(p, env, tolV) {
  if (![...tolV.values()].some((t) => t > 1e-9)) return false;
  try {
    const ast = parse(prep(p));
    if (ast.k !== "cmp" || ast.terms.length !== 2 || ast.ops[0] !== "=") return false;
    const [L, R] = ast.terms.map((t) => compile(t));
    const F = (e) => L(e) - R(e);
    const f0 = F(env);
    if (!fin(f0)) return false;
    let meja = 0;
    for (const [n, t] of tolV) {
      if (!(t > 0)) continue;
      const [a, b] = [F({ ...env, [n]: env[n] + t }), F({ ...env, [n]: env[n] - t })];
      if (!fin(a) || !fin(b)) return false;
      meja += Math.max(Math.abs(a - f0), Math.abs(b - f0));
    }
    return Math.abs(f0) <= meja * 1.0001 + 1e-9 * Math.max(1, Math.abs(L(env)), Math.abs(R(env)));
  } catch {
    return false;
  }
}

function check(problemText, ai) {
  const kind = kindOfText(problemText) ?? ai?.kind;
  const v = /^[a-zA-Z]$/.test(ai?.variable || "") ? ai.variable : "x";
  try {
    if (kind === "system") {
      const parts = splitSystem(problemText) || String(problemText).split(/;|\n/).filter((s) => s.includes("="));
      let zaokrozeno = false;
      for (const sol of ai.solutions || []) {
        const vals = new Map(); // ključ je ena črka; Map namesto pisanja v objekt (CodeQL js/remote-property-injection)
        const tolV = new Map();
        for (const m of String(sol).matchAll(/([a-zA-Z])\s*=\s*([^;,]+(?:,\d+)?)/g)) {
          const val = values(m[2])[0];
          if (val === undefined) return { verified: false, reason: "parse" };
          vals.set(m[1], val);
          tolV.set(m[1], decimalTol(m[2].trim().replace(/^(-?\d+),(\d+)$/, "$1.$2")));
        }
        // rešitev brez vseh imen (»(2,1)«, »x=2« pri dveh neznankah) ni dokaz napake (pregled AUDIT-101)
        const neznanke = new Set(parts.join(" ").match(/(?<![A-Za-z_])[a-df-hj-zA-DF-HJ-Z](?![A-Za-z_(])/g) || []);
        if ([...neznanke].some((x) => !vals.has(x))) return { verified: false, reason: "parse" };
        const env = Object.fromEntries(vals);
        // Zaokrožene vrednosti (»x=0,33; y=0,33« za 1/3): enačba drži do vpliva pol zadnjega mesta (AUDIT-128).
        if (!parts.length) return { verified: false, reason: "wrong" };
        const izidi = parts.map((p) => (satisfies(p, env) === true ? "drzi" : blizuSistema(p, env, tolV) ? "blizu" : "ne"));
        if (izidi.includes("ne")) return { verified: false, reason: "wrong" };
        // vsaka enačba posebej drži do zaokrožitve, ni pa dokaz, da je ista točka blizu rešitve vseh (pregled): brez sodbe
        if (izidi.includes("blizu")) zaokrozeno = true;
      }
      if (zaokrozeno) return { verified: false, reason: "unknown" };
      // Numerika preveri le, da vsaka dana rešitev zadošča sistemu, ne pa, da ni še drugih (AUDIT-001):
      // »partial« pove strežniku, da »preverjeno« sme reči le SymPy (server/scan.js verifyAiFull).
      return { verified: (ai.solutions || []).length > 0, reason: (ai.solutions || []).length ? null : "empty", partial: true };
    }
    if (kind === "equation") {
      if (!isEquation(problemText)) return { verified: false, reason: "kind" };
      // »x = 2« ali »x_1 = 2« → »2«
      const sols = (ai.solutions || []).flatMap((s) => values(String(s).replace(/^\s*[a-zA-Z](?:_\{?\d+\}?)?\s*=(?!=)/, "")));
      // Neberljiv člen seznama (»x∈{√2}«, »$2k ∨ 1.000$«) ni izpuščen: brez njega bi napačna množica dobila »Numerično«
      // ali »Delno« (AUDIT-132). Strežnik takrat ne sodi niti s SymPy.
      const surove = (ai.solutions || []).map((s) => brezSpremenljivke(s));
      if (surove.some((s) => !berljiva(s))) return { verified: false, reason: "parse", neberljivo: true };
      // Točna rešitev, pri kateri je imenovalec enačbe 0 (»(x−2)²/(x−2) = 0« z x = 2, »x²/x = 0« z 0), ni v definicijskem
      // območju: to je dokaz, da ni rešitev, tudi kadar SymPy po krajšanju reče drugače (AUDIT-129).
      const ims = imenovalci(problemText);
      for (const raw of surove) {
        if (periodicna(raw) || decimalTol(raw) !== 0 || /\d,\d/.test(raw)) continue;
        const x = values(raw)[0];
        // točno, kjer znamo (polinomski imenovalec, racionalna vrednost); sicer v plavajoči vejici le, ko je x tam točno
        // zapisano število (»1000 + 10^(-30)« je tam 1000: MAT-04)
        const tocno = imenovalecTocnoNic(problemText, v, raw);
        const izgubljeno = mesaneVelikosti(raw) || tocnoVPlavajoci(raw, x) === false;
        if (tocno === true || (tocno === null && fin(x) && ims.some((d) => d({ [v]: x }) === 0) && !izgubljeno)) return { verified: false, reason: "wrong", zunajObmocja: true, evidence: { holds: false, how: "exact" } };
      }
      // »2kπ« (k ob števki) je periodična rešitev kot »2*k*pi«; isti vzorec kot periodicClaim v server/scan.js. Zapis s k,
      // ki ne da periode (»30 + 0k«), gre po neperiodični poti (iskanje do ±10⁶ in Sturm).
      const druzine = (ai.solutions || []).some((s) => /(?<![A-Za-z])k(?![A-Za-z])/.test(s)) ? druzineResitev(ai.solutions) : null;
      const periodic = (ai.solutions || []).some((s) => /(?<![A-Za-z])k(?![A-Za-z])/.test(s)) && !(druzine && druzine.every((d) => d.konst));
      // Polinomska enačba: točen preizkus in Sturmov izrek (popolnost na vsej realni osi, ne le do ±10⁶; AUDIT-001).
      // Veriga a = b = c: rešitve so skupne ničle vseh parov, torej ničle njihovega največjega skupnega delitelja.
      const ast = parse(prep(problemText));
      const pairs = periodic ? [] : ast.terms.slice(1).map((t, i) => sidesPoly(ast.terms[i], t, v));
      const cs = pairs.length && pairs.every(Boolean) ? (pairs.length === 1 ? pairs[0] : polyGcd(pairs)) : null;
      if (cs && cs.length === 1 && !cs[0].zero && !(ai.solutions || []).length) {
        // skupnih ničel ni (npr. x = x + 1 ali veriga brez skupne ničle): »ni rešitve« je dokazano
        return { verified: true, evidence: { holds: true, how: "exact", complete: "exact" } };
      }
      if (cs && cs.length > 1) {
        const raw = (ai.solutions || []).map((s) => String(s).replace(/^\s*[a-zA-Z](?:_\{?\d+\}?)?\s*=(?!=)/, ""));
        const claims = raw.map((s) => {
          const e = exactValue(s);
          const tol = decimalTol(s);
          const num = values(s)[0];
          return e ? { s: e, ...(tol ? { num, tol } : {}) } : { num, tol };
        });
        if (claims.some((c) => !c.s && !Number.isFinite(c.num))) return { verified: false, reason: "parse" };
        const pe = polyEquationProof(cs, claims);
        if (pe) {
          if (!pe.holds) return { verified: false, reason: "wrong", evidence: { holds: false, how: pe.exact ? "exact" : "numeric" } };
          if (pe.complete === false) return { verified: false, reason: "missing", missing: pe.missing };
          return { verified: true, evidence: { holds: true, how: pe.exact ? "exact" : "numeric", complete: pe.complete === true ? "exact" : "unknown" } };
        }
      }
      if (!(ai.solutions || []).length) {
        // »ni rešitve«: preverimo, da numerično res ni ničle. Iskanje seže le do ±10⁶, zato prazen izid
        // ni dokaz, da rešitve ni (numerično, AUDIT-001).
        const r = scanRoots(problemText, v);
        return r.length ? { verified: false, reason: "missing", missing: r } : { verified: true, reason: null, missing: r, ...(ast.terms.length > 2 ? { partial: true } : {}) };
      }
      if (!sols.length) return { verified: false, reason: "parse" };
      // zaokroženo decimalno število (2^x = 3 → 1.585): drži, če je ničla L − D v oknu pol zadnjega mesta
      const tols = (ai.solutions || []).flatMap((s) => {
        const raw = String(s).replace(/^\s*[a-zA-Z](?:_\{?\d+\}?)?\s*=(?!=)/, "");
        return values(raw).map(() => tolResitve(raw));
      });
      const tolOf = (i) => (tols.length === sols.length ? tols[i] : 0);
      // L − D za presojo natančnosti: ničla ali pol tik ob rešitvi (relativno 10⁻¹²) pomeni, da »ne drži« v plavajoči
      // vejici ni dokaz (1/(x − 1000) = 10³⁰ z x = 1000 + 10⁻³⁰; MAT-04): brez sodbe
      // (samo za zapise, ki seštevajo števila zelo različnih velikosti: tan(x) = 1 z π/2 ostane »Napačno«)
      const razlika = ast.terms.length === 2 ? ((L, R) => (x) => L({ [v]: x }) - R({ [v]: x }))(compile(ast.terms[0]), compile(ast.terms[1])) : null;
      const surovi = (ai.solutions || []).flatMap((s) => {
        const raw = String(s).replace(/^\s*[a-zA-Z](?:_\{?\d+\}?)?\s*=(?!=)/, "");
        return values(raw).map(() => raw);
      });
      const tocne = []; // rešitve, ki držijo le po točnem izračunu (plavajoča vejica jih ne vidi)
      const fs = podizrazi(ast);
      for (let i = 0; i < sols.length; i++) {
        if (satisfies(problemText, { [v]: sols[i] }) === true) {
          // exp(ln(x)) = 0 z »0«: plavajoča vejica da exp(−∞) = 0, ln 0 pa ne obstaja; brez sodbe (ponovni pregled 24. 12.)
          if (nedefiniranVmes(fs, v, sols[i])) return { verified: false, reason: "unknown", negotovo: true };
          continue;
        }
        if (tolOf(i) > 1e-12 && rootNear(ast, v, sols[i], tolOf(i))) continue;
        // točen racionalen izračun strani (SEM-132: 1/(x − 1) = 10¹² z 1 + 10⁻¹²): dokaz, kjer plavajoča vejica odpove
        if (surovi.length === sols.length && tocnoResi(ast, v, surovi[i]) === true) {
          tocne.push(i);
          continue;
        }
        if (razlika && surovi.length === sols.length && mesaneVelikosti(surovi[i]) && negotovoBlizu(razlika, sols[i])) return { verified: false, reason: "unknown", negotovo: true };
        return { verified: false, reason: "wrong" };
      }
      if (!periodic) {
        // nasprotna predznaka (−10⁻¹⁰ in 10⁻¹⁰) nista ista rešitev, tudi kadar sta po absolutni meri blizu, prav tako ne
        // točki, med katerima je pol (1 ± 10⁻¹⁰ pri 1/(x − 1)² = 10²⁰; MAT-04)
        const polMed = (s, r) => razlika !== null && locena(razlika, s, r);
        const ista = (s, r, i) => Math.abs(s - r) < Math.max(1e-5 * Math.max(1, Math.abs(r)), tolOf(i) * 1.0001) && !(s * r < 0 && Math.min(Math.abs(s), Math.abs(r)) > 1e-200) && !polMed(s, r);
        const najdene = scanRoots(problemText, v, 50, sols);
        const missing = najdene.filter((r) => !sols.some((s, i) => ista(s, r, i)));
        if (missing.length) return { verified: false, reason: "missing", missing };
        // Iskanje ni našlo niti navedene rešitve, ki drži: tam ničel ne loči, zato popolnosti ne vidimo (brez sodbe).
        // Izjema je rešitev na robu območja (x·√(0,9 − 0,3x) = 0 pri 3): ob robu je L − D strm in iskanje je ne doseže.
        const naRobu = (s) => razlika !== null && [-1, 1].some((m) => !fin(razlika(s + m * 1e-9 * Math.max(1, Math.abs(s)))));
        if (sols.some((s, i) => !tocne.includes(i) && !naRobu(s) && !najdene.some((r) => ista(s, r, i)))) return { verified: false, reason: "unknown", negotovo: true };
      }
      // Rešitev, ki drži le po točnem izračunu, leži tam, kjer plavajoča vejica ne loči ničel (1/(x − 100)² = 10¹⁶ le s
      // 100 + 10⁻⁸: druga ničla 100 − 10⁻⁸ je iskanju skrita). Popolnosti ne vidimo: brez sodbe, ne »Preverjeno«.
      if (tocne.length) {
        return { verified: false, reason: "unknown", negotovo: true };
      }
      // Periodične rešitve (k): manjkajoča veja (cos x = 1/2 le z π/3 + 2kπ, brez −π/3 + 2kπ) ali predolga perioda je
      // napaka »manjka« s seznamom ničel, ki jih nobena družina ne zajame (revizija 26. 11.: prej »delno preverjeno«).
      if (periodic) {
        const manjka = druzine ? manjkajoceDruzine(problemText, v, druzine) : [];
        if (manjka.length) return { verified: false, reason: "missing", missing: manjka };
      }
      // Sicer pri periodičnih rešitvah popolnosti numerično ne preverimo (le okno [−20, 20]): manjkajoča družina ali
      // »2+0·k« namesto dveh rešitev bi sicer veljala za preverjeno (AUDIT-001).
      // Brez periodičnih rešitev je popolnost preverjena numerično (iskanje ničel do ±10⁶); verige a = b = c
      // iskanje ne zajame, zato je tam popolnost nepreverjena.
      return periodic || ast.terms.length > 2 ? { verified: true, partial: true } : { verified: true };
    }
    if (kind === "inequality") return checkInequality(problemText, ai, v);
    if (kind === "expression" || kind === "arith") {
      const a = parse(prep(problemText));
      const b = parse(prep(ai.value));
      // polinoma primerjamo točno (ulomki), sicer v naključnih točkah
      const ok = withLimit(POLY_LIMIT, () => {
        const pa = tryPoly(a);
        const pb = tryPoly(b);
        return pa && pb ? pa.eq(pb) : null;
      });
      // Zaokroženo decimalno število kot vrednost števila (1/3 → 0.33, √2 → 1.414; pogoji v zaokrozenRacun): drži numerično,
      // če je razlika največ pol zadnjega mesta. Točna primerjava (ostane, kadar drži: 1.2·0.3 = 0.36) bi ga označila kot
      // napačnega (N-01, skoraj-016/018/022).
      const tol = kind === "arith" && ok !== true ? zaokrozenRacun(problemText, ai.value) : 0;
      if (tol) {
        const d = Math.abs(compile(a)({}) - compile(b)({}));
        const drzi = d <= tol + 1e-12 * Math.abs(compile(a)({}));
        if (fin(d)) return { verified: drzi, reason: "wrong", evidence: { holds: drzi, how: "numeric", complete: "na" } };
      }
      if (ok !== null) return { verified: ok, reason: "wrong", evidence: { holds: ok, how: "exact", complete: "na" } };
      return { verified: equalNumerically(a, b), reason: "wrong" };
    }
    if (kind === "derivative") {
      const izraz = String(problemText).replace(/^\s*(d\/d[a-z]|\\[dt]?frac\s*\{\s*d\s*\}\s*\{\s*d\s*[a-z]\s*\}|f\(x\)\s*=)\s*/, "");
      const f = fnOf(izraz);
      const g = fnOf(ai.value);
      if (!f || !g) return { verified: false, reason: "parse" };
      // Naloga brez »d/dx« ali »f(x) =«, ki je konstanta (npr. določeni integral): odvod bi bil 0 in bi potrdil napačno
      // rešitev »0«, ki jo AI označi kot odvod (meritev skenerja 19. 11., naloga s11).
      if (izraz === String(problemText)) {
        const y = [0.3, 1.7, -2.1].map((t) => f({ [v]: t }));
        if (y.every((w) => fin(w) && Math.abs(w - y[0]) < 1e-9)) return { verified: false, reason: "kind" };
      }
      // polinom odvajamo točno (ulomki); numerični odvod v točkah ne loči koeficienta 5999999 od 6000000 (PV-02)
      const ok = withLimit(POLY_LIMIT, () => {
        const pf = tryPoly(parse(prep(izraz)));
        const pg = tryPoly(parse(prep(ai.value)));
        return pf && pg ? polyDiff(pf, v).eq(pg) : null;
      });
      if (ok !== null) return { verified: ok, reason: "wrong", evidence: { holds: ok, how: "exact", complete: "na" } };
      return { verified: compareFns((x) => odvodV((t) => f({ [v]: t }), x), (x) => g({ [v]: x })), reason: "wrong" };
    }
    if (kind === "integral") {
      const m = parseIntegral(problemText);
      const g = fnOf(m?.a !== undefined ? ai.value : (bezKonstante(ai.value) ?? ""));
      if (!m || !g) return { verified: false, reason: "parse" };
      const f = fnOf(m.f);
      const x = m.x;
      if (!f) return { verified: false, reason: "parse" };
      // Map namesto pisanja v objekt z imenom iz besedila (CodeQL js/remote-property-injection), kot pri sistemih
      const env = (t) => Object.fromEntries(new Map([[x, t]]));
      if (m.a !== undefined) {
        const a = values(m.a)[0];
        const b = values(m.b)[0];
        // neskončna meja (»oo« da undefined): številski integral je ne zna, prej je vrnil 0 in potrdil ∫ = 0 (pregled 2)
        if (!fin(a) || !fin(b)) return { verified: false, reason: "unknown" };
        const exact = integrate((t) => f(env(t)), a, b);
        const val = g({});
        if (fin(exact) && fin(val) && Math.abs(exact - val) < 1e-6 * Math.max(1, Math.abs(exact))) return { verified: true };
        // Pol znotraj [a, b] ali odgovor ∞: številsko ne ločimo divergentnega od konvergentnega
        // (∫₋₁¹ 1/x² = ∞ je dobil »Napačno«; AUDIT-287): brez sodbe. Strma, a končna funkcija (e^(20x)) in
        // singularnost v krajišču s končno primitivno funkcijo (1/√x na [0, 1]) ostaneta pri sodbi.
        const sing = !fin(exact) || !fin(val) || polNaIntervalu((t) => f(env(t)), a, b);
        return { verified: false, reason: sing ? "unknown" : "wrong" };
      }
      const [ff, G] = [(t) => f(env(t)), (t) => g(env(t))];
      // AUDIT-436: odvod s končnimi diferencami ima absolutno toleranco (pri integrandu 10⁻⁹·x potrdi 0 + C) in ga pri veliki
      // prišteti konstanti (10⁷) pokvari zaokrožitev. Tedaj odloči primerjava F(b) − F(a) s številskim integralom na kratkih
      // odsekih, z relativno toleranco.
      const majhen = [0.37, 1.3, 2.1, -0.8].every((t) => !fin(ff(t)) || Math.abs(ff(t)) < 1e-6);
      if (!majhen && compareFns(ff, (t) => odvodV(G, t))) return { verified: true, reason: "wrong" };
      const p = primitivnaNaOdsekih(ff, G); // null: premalo odsekov (konstanta 10¹⁵ pogoltne vse), brez sodbe
      return { verified: p === true, reason: p === null ? "unknown" : "wrong" };
    }
  } catch {
    return { verified: false, reason: "error" };
  }
  return { verified: false, reason: "kind" };
}

// Ali ima f pol ali nedefinirano točko ZNOTRAJ (a, b) (AUDIT-287; a, b končna). Pol je vzorec, ki ni končen, ali
// največja vrednost, ki ob približevanju notranji točki raste brez meje (e^(20x) ima največjo vrednost v krajišču in ne
// raste, 1/(x − 0,5)² raste). Singularnost v samem krajišču ni pol na intervalu.
function polNaIntervalu(f, a, b) {
  if (!(b > a)) return false;
  const [ta, tb, g] = [a, b, f];
  const N = 2000;
  const rob = 1e-9 * Math.max(1, Math.abs(ta), Math.abs(tb));
  const naj = (lo, hi, n) => {
    let m = -1, kje = lo;
    for (let i = 0; i <= n; i++) {
      const t = lo + ((hi - lo) * i) / n;
      if (t - ta <= rob || tb - t <= rob) continue; // krajišče ni notranja točka
      const y = Math.abs(g(t));
      if (!fin(y)) return { nekoncno: true, kje: t };
      if (y > m) [m, kje] = [y, t];
    }
    return { m, kje };
  };
  let r = naj(ta, tb, N);
  if (r.nekoncno) return true;
  const zacetek = r.m;
  let h = (tb - ta) / N;
  for (let k = 0; k < 12 && h > 1e-13 * Math.max(1, Math.abs(r.kje)); k++) {
    const z = naj(Math.max(ta, r.kje - h), Math.min(tb, r.kje + h), 200);
    if (z.nekoncno) return true;
    if (z.m < 0) break;
    r = z;
    h /= 100;
  }
  // rast za več kot 1000-krat ob notranji točki (ne ob krajišču)
  const obRobu = r.kje - ta < 1e-6 * (tb - ta) || tb - r.kje < 1e-6 * (tb - ta);
  return !obRobu && r.m > 1e3 * Math.max(zacetek, 1e-300);
}

// Ali ima L − D ničlo na [x − tol, x + tol] (sprememba predznaka ali vrednost ≈ 0 v kateri od točk mreže)
function rootNear(ast, v, x, tol) {
  if (ast.k !== "cmp" || ast.terms.length !== 2) return false;
  const L = compile(ast.terms[0]);
  const R = compile(ast.terms[1]);
  const g = (t) => L({ [v]: t }) - R({ [v]: t });
  let prev = null;
  for (let i = 0; i <= 20; i++) {
    const t = x - tol + (2 * tol * i) / 20;
    const y = g(t);
    if (!fin(y)) return false;
    if (Math.abs(y) <= 1e-12 * Math.max(1, Math.abs(L({ [v]: t })))) return true;
    // menjava predznaka je ničla le, če se |L − D| ob bisekciji res zmanjša (ne pol: tan x = 1 z »1.57+kπ«)
    if (prev !== null && Math.sign(prev) !== Math.sign(y) && niclaMed(g, t - (2 * tol) / 20, t, L, v)) return true;
    prev = y;
  }
  return false;
}
function niclaMed(g, a, b, L, v) {
  let [ga, lo, hi] = [g(a), a, b];
  for (let i = 0; i < 60; i++) {
    const m = (lo + hi) / 2;
    const gm = g(m);
    if (!fin(gm)) return false;
    if (Math.sign(gm) === Math.sign(ga)) [lo, ga] = [m, gm];
    else hi = m;
  }
  const m = (lo + hi) / 2;
  return Math.abs(g(m)) <= 1e-6 * Math.max(1, Math.abs(L({ [v]: m })));
}

// Neenačba (AI navede množico v ai.value, npr. »(-oo, 2) U [3, oo)«). Polinomska: točno (kritične točke; ničle višje
// stopnje kot Sturmovi izolirajoči intervali, algebra.js inequalityCheck). Sicer numerično: v krajiščih (enakost odloči
// strogost znaka, zunaj definicijskega območja ni rešitve) in v mnogo točkah do ±10⁶.
function checkInequality(problemText, ai, v) {
  let ast;
  try {
    ast = parse(prep(problemText));
  } catch {
    return { verified: false, reason: "parse" };
  }
  if (ast.k !== "cmp" || ast.ops.some((o) => o === "=")) return { verified: false, reason: "kind" };
  const ivs = parseSet(ai.value);
  if (!ivs) return { verified: false, reason: "parse" };
  const ends = ivs.flatMap((iv) => [iv.lo, iv.hi, iv.point]).filter(Boolean);
  const rels = ast.ops.map((op, i) => ({ cs: sidesPoly(ast.terms[i], ast.terms[i + 1], v), op }));
  if (rels.every((r) => r.cs)) {
    // krajišče brez točne vrednosti (npr. sqrt(2)+sqrt(3)) je približek z majhno toleranco
    const endOf = (e) => (e ? (e.s ? { s: e.s, tol: e.tol || 0 } : { s: qFromFloatSafe(e.x), tol: 1e-9 * Math.max(1, Math.abs(e.x)) }) : null);
    const ok = ends.every((e) => e.s || qFromFloatSafe(e.x));
    const r = ok ? inequalityCheck(rels, ivs.map((iv) => ({ ...iv, lo: endOf(iv.lo), hi: endOf(iv.hi), point: endOf(iv.point) }))) : null;
    // rounded: numerično samo zaradi zaokroženih krajišč (sicer dokazano), strežnik tu SymPy ne pusti prevladati
    if (r) return r.holds ? { verified: true, ...(r.exact ? {} : { rounded: true }), evidence: { holds: true, how: r.exact ? "exact" : "numeric", complete: r.exact ? "exact" : "numeric" } } : { verified: false, reason: "wrong", evidence: { holds: false } };
  }
  const inSet = (x) =>
    ivs.some((iv) => (iv.point ? x === iv.point.x : (iv.lo == null || x > iv.lo.x || (iv.loClosed && x === iv.lo.x)) && (iv.hi == null || x < iv.hi.x || (iv.hiClosed && x === iv.hi.x))));
  const fs = ast.terms.map((t) => compile(t));
  // podizrazi v krajišču (AUDIT-328): exp(ln(0)) = 0 in (1/0)^(−1) = 0 sta v plavajoči vejici končna, a zapis v točki ni
  // definiran. Le v krajiščih in le za osamljeno točko: e^x pri x > 709 je prekoračitev, ne točka zunaj območja (pregled).
  const pod = podizrazi(ast);
  const zunajVKrajiscu = (x) => {
    const h = 1e-9 * Math.max(1, Math.abs(x));
    // vsak podizraz posebej: prekoračitev (nekončno tudi v x ± h) ne pomeni točke zunaj območja (pregled 3)
    return pod.some((f) => nedefiniranVmes([f], v, x) && !(nedefiniranVmes([f], v, x - h) && nedefiniranVmes([f], v, x + h)));
  };
  // resničnost v x: true / false / null (skoraj enako, a ne v krajišču: ne odločamo); undefined = zunaj območja
  const truthAt = (x, atEnd) => {
    const vals = fs.map((f) => f({ [v]: x }));
    if (vals.some((y) => !Number.isFinite(y))) return undefined;
    if (atEnd && zunajVKrajiscu(x)) return undefined;
    let truth = true;
    for (let i = 0; i < ast.ops.length; i++) {
      const [a, b] = [vals[i], vals[i + 1]];
      const tol = 1e-9 * Math.max(1, Math.abs(a), Math.abs(b));
      const op = ast.ops[i];
      const ni = op === "!=" || op === "≠";
      if (Math.abs(a - b) <= tol) {
        if (!atEnd) return null;
        if (op === "<" || op === ">" || ni) truth = false; // v krajišču, kjer sta strani enaki, odloči strogost znaka
        continue;
      }
      if (ni) continue; // »≠« (AUDIT-288): različni strani neenačbo izpolnita
      if ((op === "<" || op === "<=") !== a < b) truth = false;
    }
    return truth;
  };
  // krajišča: samo tista, ki jih double zapiše točno (cela števila, 0,5 …); pri √2 ali 1/49 je imenovalec v
  // zaokroženi točki le skoraj 0 in vrednost »končna«, zato tam ne odločamo (prej lažno »napačno«)
  const exactFloat = (e) => e.s?.rational && !e.tol && (e.s.u.d & (e.s.u.d - 1n)) === 0n && (e.s.u.n < 0n ? -e.s.u.n : e.s.u.n) < 2n ** 53n;
  // polinomske strani: krajišče s točno vrednostjo preverimo točno (ne v plavajoči vejici, kjer zaokrožitev v ničli
  // obrne predznak)
  const polyRels = rels.every((r) => r.cs) ? rels.map((r) => ({ cs: r.cs, op: r.op })) : null;
  for (const e of ends) {
    if (polyRels && e.s && !e.tol) {
      let t = null;
      try {
        t = polyRels.every((r) => relSign(evalCs(r.cs, e.s).sign, r.op));
      } catch {}
      if (t !== null) {
        if (t !== inSet(e.x)) return { verified: false, reason: "wrong" };
        continue;
      }
    }
    if (!exactFloat(e)) continue;
    const t = truthAt(e.x, true);
    const member = inSet(e.x);
    if (t === undefined) {
      if (member) return { verified: false, reason: "wrong" }; // zunaj definicijskega območja ne more biti rešitev
      continue;
    }
    if (t !== null && t !== member) return { verified: false, reason: "wrong" };
  }
  const xs = [];
  for (let i = 0; i <= 4000; i++) xs.push(-50 + i / 40 + 0.0013);
  for (let i = 1; i <= 400; i++) {
    const x = 50 * Math.pow(2e4, i / 400);
    xs.push(x, -x);
  }
  for (const e of ends) for (const d of [1e-4, 1e-2]) xs.push(e.x - d * Math.max(1, Math.abs(e.x)), e.x + d * Math.max(1, Math.abs(e.x)));
  let tested = 0;
  for (const x of xs) {
    if (ends.some((e) => Math.abs(x - e.x) < 1e-5 * Math.max(1, Math.abs(e.x)))) continue;
    const truth = truthAt(x, false);
    if (truth === undefined) {
      // daleč od izhodišča je ±∞ (ne NaN) lahko le prekoračitev (10^x pri x = 400), ne meja definicijskega območja
      const overflow = Math.abs(x) > 100 && fs.some((f) => Math.abs(f({ [v]: x })) === Infinity);
      if (!overflow && inSet(x)) return { verified: false, reason: "wrong" };
      continue;
    }
    if (truth === null) continue;
    tested++;
    if (truth !== inSet(x)) return { verified: false, reason: "wrong" };
  }
  // »≠« izloči posamezne točke (ničle, pole), ki jih mreža ne zadene: vzorčenje najde le napako, potrditi ne more
  if (ast.ops.some((op) => op === "!=" || op === "≠")) return { verified: false, reason: "parse" };
  // Pol ali ln 0 znotraj navedene množice, ki ga mreža ne zadene (1/(x − 1)² > 0 z »R«; ponovni pregled 24. 12.): točka
  // ni v območju, vzorčenje tega ne vidi. Brez sodbe; krajišče (»R\{1}«) je že preverjeno zgoraj.
  if (kriticneTocke(ast, v, xs.slice().sort((a, b) => a - b)).some((z) => inSet(z) && !ends.some((e) => Math.abs(z - e.x) <= 1e-6 * Math.max(1, Math.abs(e.x))))) return { verified: false, reason: "unknown" };
  // Dotikalna ničla (AUDIT-404): (x − 5)²/(x − 2) ≤ 0 ima tudi osamljeno rešitev 5, pri < je 5 izločena. Mreža je ne zadene;
  // scanRoots jo najde. Ničla, ki ni krajišče, je v množici natanko tedaj, ko znak ni strog. Pri točni vrednosti (5) odloči
  // truthAt, sicer ne sodimo.
  const blizuKrajisca = (z) => ends.some((e) => Math.abs(z - e.x) <= 1e-6 * Math.max(1, Math.abs(e.x)));
  for (let i = 0; i < ast.ops.length; i++) {
    // Prava ničla: |L − D| z razdaljo od z raste vsaj linearno (dvojna ničla kvadratno …). Plato zaradi zaokrožitve
    // (1/(1 + eˣ) = 1 pri x < −37) ali šum na repu tega ne kaže: ni osamljena točka, zanjo ne sodimo (pregled).
    const razlika = (x) => {
      const [a, b] = [fs[i]({ [v]: x }), fs[i + 1]({ [v]: x })];
      return fin(a) && fin(b) ? Math.abs(a - b) : NaN;
    };
    const prava = (z) => {
      const h = 1e-3 * Math.max(1, Math.abs(z));
      return [-1, 1].every((d) => {
        const [blizu, dlje] = [razlika(z + d * h), razlika(z + d * 10 * h)];
        return dlje > 0 && dlje >= 10 * blizu;
      });
    };
    const nicle = scanRoots({ k: "cmp", ops: ["="], terms: [ast.terms[i], ast.terms[i + 1]] }, v).filter((z) => !blizuKrajisca(z) && prava(z));
    for (const z of nicle) {
      const s = [1, 2, 4, 8].map((k) => Math.round(z * k) / k).find((q) => Math.abs(q - z) <= 1e-7 * Math.max(1, Math.abs(q)));
      const t = s !== undefined && !blizuKrajisca(s) ? truthAt(s, true) : null;
      if (t === true || t === false) {
        if (t !== inSet(s)) return { verified: false, reason: "wrong" };
      } else if (ast.ops.some((op) => op === "<=" || op === ">=") !== inSet(z) || ast.ops.length > 1) return { verified: false, reason: "unknown" };
    }
  }
  return tested ? { verified: true, evidence: { holds: true, how: "numeric", complete: "numeric" } } : { verified: false, reason: "parse" };
}
// »≠« (AUDIT-288): prej je padel v privzeto s === 0 in sodil ravno obratno
const relSign = (s, op) => (op === "<" ? s < 0 : op === ">" ? s > 0 : op === "<=" ? s <= 0 : op === ">=" ? s >= 0 : op === "!=" || op === "≠" ? s !== 0 && s === s : s === 0);
function qFromFloatSafe(x) {
  try {
    return qFromFloat(x);
  } catch {
    return null;
  }
}

// Odvod v točki s petimi točkami: pri hitro nihajočih funkcijah (cos(x⁵) pri x = 5,3) je simetrična
// razlika s tremi točkami netočna za ~10⁻³ in je sprožila lažni alarm (N-01, odvod2-027/043).
function odvodV(f, x) {
  const d = (h) => (f(x - 2 * h) - 8 * f(x - h) + 8 * f(x + h) - f(x + 2 * h)) / (12 * h);
  // Richardsonova ekstrapolacija (napaka ~h⁶): cos(x⁶) pri x = 5,3 niha prehitro tudi za pet točk s h = 10⁻⁵.
  return (16 * d(5e-6) - d(1e-5)) / 15;
}

function primitivnaNaOdsekih(f, G) {
  let tested = 0;
  let preskocen = false;
  for (const x of [0.37, 1.3, 2.1, -0.8, 3.7, -2.2, 0.9, 5.3]) {
    const d = 0.01 * Math.max(1, Math.abs(x));
    const [I, A, G0, G1] = [integrate(f, x, x + d), integrate((t) => Math.abs(f(t)), x, x + d), G(x), G(x + d)];
    // zaokrožitev velike konstante (10⁷) je nekaj ulp od |F|; kjer je večja od sledi integrala, odsek ne pove ničesar (pregled:
    // pri 10¹² je pogoltnila vsako napako)
    const zaokr = 8 * Number.EPSILON * Math.max(Math.abs(G0), Math.abs(G1));
    if (![I, A, G0, G1].every(fin)) continue;
    // drugi pregled: pri e^(−100x) so odseki s skoraj ničelnim integrandom izpuščeni, ostali (f ≈ e⁸⁰) napake ne vidijo
    if (zaokr > 1e-3 * A) {
      preskocen = true;
      continue;
    }
    tested++;
    if (Math.abs(G1 - G0 - I) > 1e-6 * A + zaokr) return false;
  }
  return tested >= 2 && !preskocen ? true : null;
}

function compareFns(f, g) {
  let tested = 0;
  for (const x of [0.37, 1.3, 2.1, -0.8, 3.7, -2.2, 0.9, 5.3]) {
    const a = f(x);
    const b = g(x);
    if (!fin(a) || !fin(b)) continue;
    tested++;
    if (Math.abs(a - b) > 1e-4 * Math.max(1, Math.abs(a))) return false;
  }
  return tested >= 2;
}
