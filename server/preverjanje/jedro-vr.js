// Most med sodbo SymPy (sodba-cas.js) in matematičnim jedrom mature (lean/jedro-matura-vr-*.mjs).
// j, 9. 12. 2026: »Prilagodi zdaj« in »Izboljšaj vse«: jedro naj bere zapis dijakov in sodi kot druga, neodvisna stopnja.
//
// Kako: sodba-cas.js prebere učenčevo sporočilo in nalogo ter pokliče worker SymPy (ukaz »korak« ali »solve«).
// Ta modul ovije tisti klic: isti par (naloga, končni odgovor) prevede v strukturirani AST jedra in ga presodi
// še z jedrom (točna racionalna aritmetika, definicijsko območje, popolnost množice rešitev, periodične družine).
//   - SymPy in jedro se strinjata: sodba ostane (oznaka jedro: "drzi" / "ne_drzi");
//   - ne strinjata se: brez sodbe (raje nič kot napačna potrditev ali zavrnitev); števec neskladij;
//   - SymPy ne odloči (časovna meja, zapis, ki ga ne zna): odloči jedro, če ga zna presoditi.
// Jedro sodi samo končne odgovore v rešeni obliki (»x = 2 ali x = 3«, »x < -2 ali x > 3«, »x = π/6 + 2kπ«), ne vmesnih
// korakov. Vse, česar ta modul ne prebere natanko, vrne null (brez sodbe jedra) in klic SymPy ostane nespremenjen.
//
// Stikalo EVKLID_JEDRO_VR (privzeto izklopljeno): "1" = navzkrižno preverjanje in zapolnjevanje vrzeli,
// "preveri" = samo navzkrižno preverjanje (jedro nikoli ne odloči samo).
const NACIN = () => process.env.EVKLID_JEDRO_VR || "";
export const jedroVrOn = () => NACIN() === "1" || NACIN() === "preveri";

// Lean izreki, na katere se opira posamezna pot jedra (lean/Evklid/Jedro/MaturaVR.lean). Izrek podpira splošno pravilo;
// uporaba pravila na konkretnem odgovoru (ta modul in koda jedra) NI formalno dokazana.
export const LEAN_PODLAGA = Object.freeze({
  popolnost_racionalnih_intervalov_R: ["fun_017", "alg_014", "alg_015", "alg_018", "fun_037"],
  popolnost_korenskih_intervalov_R: ["pow_013", "pow_006", "pow_007"],
  popolnost_logaritemskih_intervalov_R: ["fun_024", "fun_029"],
  popolnost_eksponentnih_intervalov_R: ["fun_021", "fun_022"],
  trig_periodicno: ["fun_056", "fun_057", "fun_058"],
  koncni_trig_interval: ["fun_056", "fun_057", "fun_058"],
});

export const stevecJedra = { klicev: 0, drzi: 0, ne_drzi: 0, brezSodbe: 0, neskladij: 0, zapolnjenih: 0, potrjenih: 0 };

// ---------- racionalna števila (BigInt) ----------
const abs = (a) => (a < 0n ? -a : a);
const gcd = (a, b) => {
  a = abs(a);
  b = abs(b);
  while (b) [a, b] = [b, a % b];
  return a;
};
function Q(n, d = 1n) {
  if (d === 0n) throw Error("deljenje z 0");
  if (d < 0n) [n, d] = [-n, -d];
  const g = gcd(n, d) || 1n;
  return [n / g, d / g];
}
const qadd = (a, b) => Q(a[0] * b[1] + b[0] * a[1], a[1] * b[1]);
const qsub = (a, b) => Q(a[0] * b[1] - b[0] * a[1], a[1] * b[1]);
const qmul = (a, b) => Q(a[0] * b[0], a[1] * b[1]);
const qdiv = (a, b) => Q(a[0] * b[1], a[1] * b[0]);
const qneg = (a) => [-a[0], a[1]];
const qzero = (a) => a[0] === 0n;
const qstr = (a) => (a[1] === 1n ? `${a[0]}` : `${a[0]}/${a[1]}`);
function isqrt(n) {
  if (n < 0n) return null;
  if (n < 2n) return n;
  // Newtonova metoda v celih številih (plavajoča vejica je pri velikih n premalo natančna)
  let x = 1n << BigInt(Math.ceil(n.toString(2).length / 2));
  for (;;) {
    const y = (x + n / x) >> 1n;
    if (y >= x) break;
    x = y;
  }
  while (x * x > n) x--;
  while ((x + 1n) * (x + 1n) <= n) x++;
  return x;
}
function qsqrt(a) {
  const n = isqrt(a[0]);
  const d = isqrt(a[1]);
  return n !== null && d !== null && n * n === a[0] && d * d === a[1] ? [n, d] : null;
}
const MEJA = 10n ** 15n;
const majhno = (a) => abs(a[0]) < MEJA && a[1] < MEJA;

// ---------- branje zapisa workerja (isti niz, ki ga dobi SymPy) ----------
// Strogo: neznano ime, funkcija brez oklepaja, dvoumen zapis (»x/2x«, »log(a, b)«, »2sin^2 x«) → napaka → brez sodbe.
const FUNKCIJE = new Set(["sqrt", "lg", "sin", "cos", "tan"]);
function zetoni(s) {
  const out = [];
  const re = /\s*(?:(\d+(?:\.\d+)?)|(log_\{?\d+\}?|[a-zA-Z]+)|(\*\*|<=|>=|[-+*/^()=<>≤≥√π,]))/y;
  let i = 0;
  s = String(s).replace(/·/g, "*").replace(/−/g, "-");
  while (i < s.length) {
    if (/^\s*$/.test(s.slice(i))) break;
    re.lastIndex = i;
    const m = re.exec(s);
    if (!m) throw Error("znak");
    i = re.lastIndex;
    if (m[1]) out.push({ t: "num", v: m[1] });
    else if (m[2]) out.push({ t: "id", v: m[2] });
    else out.push({ t: "op", v: m[3] === "**" ? "^" : m[3] === "≤" ? "<=" : m[3] === "≥" ? ">=" : m[3] });
  }
  if (out.length > 200) throw Error("predolgo");
  return out;
}
function stevilo(v) {
  const [c, dec = ""] = v.split(".");
  return Q(BigInt(c + dec), 10n ** BigInt(dec.length));
}

// Razčlenjevalnik izraza: vrne drevo { t: "num" | "var" | "pi" | "op" | "neg" | "fn" }.
function razcleni(tokens, imena) {
  let i = 0;
  const pogled = () => tokens[i];
  const je = (v) => pogled()?.t === "op" && pogled().v === v;
  const vzemi = (v) => {
    if (!je(v)) throw Error(`pričakujem ${v}`);
    i++;
  };
  const zacnePrimarno = () => {
    const t = pogled();
    return t && (t.t === "id" || t.t === "num" || (t.t === "op" && ["(", "√", "π"].includes(t.v)));
  };
  function izraz() {
    let a = clen();
    while (je("+") || je("-")) {
      const op = tokens[i++].v === "+" ? "add" : "sub";
      a = { t: "op", op, a, b: clen() };
    }
    return a;
  }
  function clen() {
    let a = enoclen();
    let poDeljenju = false;
    for (;;) {
      if (je("*") || je("/")) {
        const op = tokens[i++].v === "*" ? "mul" : "div";
        a = { t: "op", op, a, b: enoclen() };
        poDeljenju = op === "div";
      } else if (zacnePrimarno()) {
        if (poDeljenju || pogled().t === "num") throw Error("dvoumno množenje");
        a = { t: "op", op: "mul", a, b: potenca() };
      } else return a;
    }
  }
  function enoclen() {
    if (je("-")) {
      i++;
      return { t: "neg", a: enoclen() };
    }
    if (je("+")) {
      i++;
      return enoclen();
    }
    return potenca();
  }
  function potenca() {
    const a = primarno();
    if (je("^")) {
      i++;
      return { t: "op", op: "pow", a, b: je("-") ? (i++, { t: "neg", a: primarno() }) : primarno() };
    }
    return a;
  }
  function primarno() {
    const t = tokens[i++];
    if (!t) throw Error("konec");
    if (t.t === "num") return { t: "num", q: stevilo(t.v) };
    if (t.t === "op" && t.v === "(") {
      const a = izraz();
      vzemi(")");
      return a;
    }
    if (t.t === "op" && t.v === "π") return { t: "pi" };
    if (t.t === "op" && t.v === "√") return { t: "fn", f: "sqrt", args: [primarno()] };
    if (t.t !== "id") throw Error("znak");
    if (t.v === "pi") return { t: "pi" };
    const log = /^log_\{?(\d+)\}?$/.exec(t.v);
    if (log || FUNKCIJE.has(t.v)) {
      vzemi("(");
      const a = izraz();
      vzemi(")");
      if (je("^")) throw Error("potenca funkcije");
      return log ? { t: "fn", f: "log", baza: stevilo(log[1]), args: [a] } : { t: "fn", f: t.v, args: [a] };
    }
    if (!imena.includes(t.v)) throw Error(`neznano ime ${t.v}`);
    return { t: "var", ime: t.v };
  }
  const a = izraz();
  if (i !== tokens.length) throw Error("ostanek");
  return a;
}
const REL = { "=": "eq", "<": "lt", ">": "gt", "<=": "le", ">=": "ge" };
// Niz z relacijami → [izraz, rel, izraz, rel, …]. Vejica (seznam) ni dovoljena.
function verigaRelacij(s, imena) {
  const tokens = zetoni(s);
  const deli = [[]];
  const rels = [];
  for (const t of tokens) {
    if (t.t === "op" && t.v === ",") throw Error("seznam");
    if (t.t === "op" && Object.hasOwn(REL, t.v)) {
      rels.push(REL[t.v]);
      deli.push([]);
    } else deli.at(-1).push(t);
  }
  return { deli: deli.map((d) => razcleni(d, imena)), rels };
}

// ---------- drevo → AST jedra ----------
const rat = (q) => ({ op: "rat", vrednost: qstr(q) });
function vJedro(n, x) {
  switch (n.t) {
    case "num":
      if (!majhno(n.q)) throw Error("velik literal");
      return rat(n.q);
    case "var":
      if (n.ime !== x) throw Error("druga spremenljivka");
      return { op: "var", ime: x };
    case "neg":
      return { op: "neg", args: [vJedro(n.a, x)] };
    case "op": {
      if (n.op === "pow") {
        const e = konstanta(n.b);
        if (e && e[1] === 1n && abs(e[0]) <= 2n) return { op: "pow", args: [vJedro(n.a, x), rat(e)] };
        return { op: "pow", args: [vJedro(n.a, x), vJedro(n.b, x)] };
      }
      return { op: n.op, args: [vJedro(n.a, x), vJedro(n.b, x)] };
    }
    case "fn":
      if (n.f === "sqrt") return { op: "sqrt", args: [vJedro(n.args[0], x)] };
      if (n.f === "lg") return { op: "log", args: [rat([10n, 1n]), vJedro(n.args[0], x)] };
      if (n.f === "log") return { op: "log", args: [rat(n.baza), vJedro(n.args[0], x)] };
      throw Error("funkcija");
    default:
      throw Error("vozlišče");
  }
}
// Racionalna konstanta drevesa (brez spremenljivk, korenov, π) ali null.
function konstanta(n) {
  try {
    const v = kvadratno(n);
    return qzero(v.q) ? v.p : null;
  } catch {
    return null;
  }
}

// ---------- vrednosti p + q·√d (meje intervalov) ----------
function kvadratno(n) {
  const K = (p, q = [0n, 1n], d = [0n, 1n]) => ({ p, q: qzero(q) || qzero(d) ? [0n, 1n] : q, d: qzero(q) || qzero(d) ? [0n, 1n] : d });
  switch (n.t) {
    case "num":
      return K(n.q);
    case "neg": {
      const a = kvadratno(n.a);
      return K(qneg(a.p), qneg(a.q), a.d);
    }
    case "fn": {
      if (n.f !== "sqrt") throw Error("funkcija");
      const a = kvadratno(n.args[0]);
      if (!qzero(a.q) || a.p[0] < 0n) throw Error("koren");
      const r = qsqrt(a.p);
      return r ? K(r) : K([0n, 1n], [1n, 1n], a.p);
    }
    case "op": {
      const a = kvadratno(n.a);
      const b = kvadratno(n.b);
      const d = qzero(a.q) ? b.d : a.d;
      if (!qzero(a.q) && !qzero(b.q) && (a.d[0] !== b.d[0] || a.d[1] !== b.d[1])) throw Error("različna korena");
      if (n.op === "add") return K(qadd(a.p, b.p), qadd(a.q, b.q), d);
      if (n.op === "sub") return K(qsub(a.p, b.p), qsub(a.q, b.q), d);
      if (n.op === "mul") return K(qadd(qmul(a.p, b.p), qmul(qmul(a.q, b.q), d)), qadd(qmul(a.p, b.q), qmul(a.q, b.p)), d);
      if (n.op === "div" && qzero(b.q) && !qzero(b.p)) return K(qdiv(a.p, b.p), qdiv(a.q, b.p), d);
      if (n.op === "pow") {
        const e = qzero(b.q) ? b.p : null;
        if (e && e[0] === 2n && e[1] === 1n) return kvadratno({ t: "op", op: "mul", a: n.a, b: n.a });
        if (e && e[1] === 1n && e[0] >= 0n && e[0] <= 12n && qzero(a.q)) {
          let r = [1n, 1n];
          for (let k = 0n; k < e[0]; k++) r = qmul(r, a.p);
          return K(r);
        }
      }
      throw Error("operacija");
    }
    default:
      throw Error("vozlišče");
  }
}
const meja = (v) => {
  for (const r of [v.p, v.q, v.d]) if (!majhno(r)) throw Error("velik literal");
  return { p: qstr(v.p), q: qstr(v.q), d: qstr(v.d) };
};
const vrednostJedra = (v) => ({ p: v.p, q: v.q, d: v.d });

// Končni odgovor (»x = 2 ali x = -3«, »x < -2 ali x > 3«, »-1 <= x < 4«) → unija intervalov jedra; null, če ni v rešeni obliki.
export function intervaliOdgovora(claim, x) {
  try {
    const kosi = String(claim).split(/\s+(?:ali|oziroma|or)\s+|\s*∨\s*/);
    if (kosi.length > 16) return null;
    const out = [];
    for (const kos of kosi) {
      const { deli, rels } = verigaRelacij(kos, [x]);
      const jeX = (n) => n.t === "var" && n.ime === x;
      const val = (n) => meja(kvadratno(n));
      if (rels.length === 1 && rels[0] === "eq") {
        if (!jeX(deli[0])) return null;
        const v = val(deli[1]);
        out.push({ levo: v, desno: v, zaprtoLevo: true, zaprtoDesno: true });
      } else if (rels.length === 1 && rels[0] !== "eq") {
        const [l, r] = deli;
        let rel = rels[0];
        let v;
        if (jeX(l)) v = val(r);
        else if (jeX(r)) {
          v = val(l);
          rel = { lt: "gt", gt: "lt", le: "ge", ge: "le" }[rel];
        } else return null;
        if (rel === "lt" || rel === "le") out.push({ levo: null, desno: v, zaprtoLevo: false, zaprtoDesno: rel === "le" });
        else out.push({ levo: v, desno: null, zaprtoLevo: rel === "ge", zaprtoDesno: false });
      } else if (rels.length === 2 && jeX(deli[1]) && rels.every((r) => r === "lt" || r === "le")) {
        out.push({ levo: val(deli[0]), desno: val(deli[2]), zaprtoLevo: rels[0] === "le", zaprtoDesno: rels[1] === "le" });
      } else return null;
    }
    return out;
  } catch {
    return null;
  }
}

// Naloga (»x^2 - 5x + 6 = 0«, »lg(x) + lg(x - 3) = 1«, »sqrt(x + 3) < x - 3«) → relacijski AST jedra ali null.
export function relacijaNaloge(naloga, x) {
  try {
    const { deli, rels } = verigaRelacij(naloga, [x]);
    if (rels.length !== 1) return null;
    return { op: rels[0], args: [vJedro(deli[0], x), vJedro(deli[1], x)] };
  } catch {
    return null;
  }
}

// ---------- trigonometrija (enota π) ----------
// Linearna oblika v x, π in parametru k: { x, pi, k, kpi, c } (racionalni koeficienti) ali napaka.
function linearno(n, x, par) {
  const Z = [0n, 1n];
  const nic = () => ({ x: Z, pi: Z, k: Z, kpi: Z, c: Z });
  const zdruzi = (a, b, f) => Object.fromEntries(Object.keys(a).map((key) => [key, f(a[key], b[key])]));
  const samoC = (v) => Object.entries(v).every(([key, r]) => key === "c" || qzero(r));
  switch (n.t) {
    case "num":
      return { ...nic(), c: n.q };
    case "pi":
      return { ...nic(), pi: [1n, 1n] };
    case "var":
      if (n.ime === x) return { ...nic(), x: [1n, 1n] };
      if (n.ime === par) return { ...nic(), k: [1n, 1n] };
      throw Error("ime");
    case "neg":
      return zdruzi(linearno(n.a, x, par), nic(), (a) => qneg(a));
    case "op": {
      const a = linearno(n.a, x, par);
      const b = linearno(n.b, x, par);
      if (n.op === "add") return zdruzi(a, b, qadd);
      if (n.op === "sub") return zdruzi(a, b, qsub);
      if (n.op === "div" && samoC(b) && !qzero(b.c)) return zdruzi(a, b, (u) => qdiv(u, b.c));
      if (n.op === "mul") {
        if (samoC(a)) return zdruzi(b, b, (u) => qmul(u, a.c));
        if (samoC(b)) return zdruzi(a, a, (u) => qmul(u, b.c));
        // k·π oziroma π·k
        const jeK = (v) => !qzero(v.k) && Object.entries(v).every(([key, r]) => key === "k" || qzero(r));
        const jePi = (v) => !qzero(v.pi) && Object.entries(v).every(([key, r]) => key === "pi" || qzero(r));
        if (jeK(a) && jePi(b)) return { ...nic(), kpi: qmul(a.k, b.pi) };
        if (jePi(a) && jeK(b)) return { ...nic(), kpi: qmul(a.pi, b.k) };
      }
      throw Error("nelinearno");
    }
    default:
      throw Error("vozlišče");
  }
}
const TRIG_VREDNOST = (v) => {
  if (qzero(v.q)) return qstr(v.p);
  if (!qzero(v.p)) return null;
  const q = qstr(v.q);
  const d = qstr(v.d);
  const tab = { "2": { "1/2": "sqrt2/2", "-1/2": "-sqrt2/2" }, "3": { "1/2": "sqrt3/2", "-1/2": "-sqrt3/2", "1": "sqrt3", "-1": "-sqrt3", "1/3": "sqrt3/3", "-1/3": "-sqrt3/3" } };
  return tab[d]?.[q] ?? null;
};
function trigNaloga(naloga, x) {
  const { deli, rels } = verigaRelacij(naloga, [x]);
  if (rels.length !== 1 || rels[0] !== "eq") return null;
  let [l, r] = deli;
  if (r.t === "fn" && ["sin", "cos", "tan"].includes(r.f)) [l, r] = [r, l];
  if (l.t !== "fn" || !["sin", "cos", "tan"].includes(l.f)) return null;
  const arg = linearno(l.args[0], x, null);
  if (qzero(arg.x) || !qzero(arg.c)) return null;
  const vrednost = TRIG_VREDNOST(kvadratno(r));
  if (vrednost === null) return null;
  return { funkcija: l.f, a: qstr(arg.x), b: qstr(arg.pi), vrednost, enota: "pi" };
}
// Družina »x = π/3 + 2kπ ali x = -π/3 + 2kπ« → veje jedra; null, če ni natanko te oblike.
function vejeOdgovora(vrednosti, x) {
  const veje = [];
  for (const v of vrednosti) {
    const par = /(?<![a-zA-Z])k(?![a-zA-Z])/.test(v) ? "k" : /(?<![a-zA-Z])n(?![a-zA-Z])/.test(v) ? "n" : null;
    if (!par) return null;
    const lin = linearno(razcleni(zetoni(v), [par]), x, par);
    if (!qzero(lin.x) || !qzero(lin.k) || !qzero(lin.c) || qzero(lin.kpi)) return null;
    veje.push({ zacetek: qstr(lin.pi), perioda: qstr(lin.kpi[0] < 0n ? qneg(lin.kpi) : lin.kpi) });
  }
  return veje.length ? veje : null;
}
function obmocjeTrig(obm) {
  const m = /^\s*([[(])\s*([^,]+?)\s*,\s*([^,]+?)\s*([\])])\s*$/.exec(obm);
  if (!m) return null;
  const v = (s) => {
    const lin = linearno(razcleni(zetoni(s), []), "x", null);
    if (!qzero(lin.c) || !qzero(lin.x) || !qzero(lin.k) || !qzero(lin.kpi)) {
      if (qzero(lin.pi) && qzero(lin.c)) return [0n, 1n];
      throw Error("meja");
    }
    return lin.pi;
  };
  return { levo: qstr(v(m[2])), desno: qstr(v(m[3])), zaprtoLevo: m[1] === "[", zaprtoDesno: m[4] === "]" };
}

// ---------- klic jedra ----------
let JEDRO = null;
async function jedro() {
  JEDRO ||= Promise.all([import("../../lean/jedro-matura-vr-domena-ast.mjs"), import("../../lean/jedro-matura-vr-trig-periodicnost.mjs")])
    .then(([d, t]) => ({ intervali: d.preveriIzvirneIntervale, periodicno: t.preveriPeriodicneResitve, trigInterval: t.preveriTrigInterval }))
    .catch((e) => {
      console.error("[jedro-vr] jedra ni mogoče naložiti:", e?.message);
      JEDRO = null; // naslednji klic poskusi znova
      throw e;
    });
  return JEDRO;
}
const vrednostiOdgovora = (claim, x) => {
  const kosi = String(claim).split(/\s+(?:ali|oziroma|or)\s+|\s*,\s+/);
  const out = [];
  for (const k of kosi) {
    const m = new RegExp(`^\\s*${x}\\s*=\\s*(.+)$`).exec(k);
    if (!m) return null;
    out.push(m[1]);
  }
  return out;
};

// Sodba jedra o končnem odgovoru: { izid: "enako" | "manjka" | "odvec" | "oboje", obseg, manjka, dodatne } ali null.
export async function sodbaJedra(naloga, claim, x, obm = "") {
  try {
    if (!/^[a-z]$/.test(x)) return null;
    const J = await jedro();
    const izid = (r, obseg) => {
      if (!r || r.diagnostika === "brez_sodbe") return null;
      if (r.diagnostika === "drzi") return { izid: "enako", obseg };
      const m = Array.isArray(r.manjka) ? r.manjka.length > 0 : r.manjka != null;
      const o = Array.isArray(r.dodatne) ? r.dodatne.length > 0 : r.dodatna != null;
      // »ne drži« brez priče ni zanesljiva sodba
      if (!m && !o) return null;
      return { izid: m && o ? "oboje" : m ? "manjka" : "odvec", obseg, manjka: r.manjka, dodatne: r.dodatne ?? r.dodatna, x };
    };
    let tn = null;
    try {
      tn = trigNaloga(naloga, x);
    } catch {
      tn = null;
    }
    if (tn) {
      const vred = vrednostiOdgovora(claim, x);
      if (!vred) return null;
      if (vred.some((v) => /(?<![a-zA-Z])[kn](?![a-zA-Z])/.test(v))) {
        if (obm) return null;
        const veje = vejeOdgovora(vred, x);
        return veje ? izid(J.periodicno(JSON.stringify({ ...tn, obmocje: "R", veje })), "trig_periodicno") : null;
      }
      if (!obm) return null;
      const o = obmocjeTrig(obm);
      if (!o) return null;
      const resitve = vred.map((v) => {
        const lin = linearno(razcleni(zetoni(v), []), "x", null);
        if (!qzero(lin.x) || !qzero(lin.c) || !qzero(lin.k) || !qzero(lin.kpi)) throw Error("vrednost");
        return qstr(lin.pi);
      });
      return izid(J.trigInterval(JSON.stringify({ ...tn, obmocje: o, resitve })), "koncni_trig_interval");
    }
    if (obm) return null; // omejeno območje pri algebrskih nalogah jedro ne podpira
    const trditev = relacijaNaloge(naloga, x);
    const intervali = intervaliOdgovora(claim, x);
    if (!trditev || !intervali) return null;
    const r = J.intervali(JSON.stringify({ trditev, neznanka: x, obmocje: "R", intervali }));
    return izid(r, r?.obseg || "intervali");
  } catch {
    return null;
  }
}

// Ali se izid SymPy ujema s sodbo jedra. SymPy: ekvivalenca = enaka množica, izguba = manjka del, posledica = odveč,
// napaka = odveč ali oboje (končni odgovor s tujo rešitvijo SymPy imenuje napaka).
function ujemanje(r, j, druzina) {
  if (druzina) {
    if (r.ok === true) return j.izid === "enako";
    if (/manjka/.test(r.why || "")) return j.izid === "manjka" || j.izid === "oboje";
    return j.izid === "odvec" || j.izid === "oboje";
  }
  if (r.ok === true && r.vrsta === "ekvivalenca") return j.izid === "enako";
  if (r.ok === true && r.vrsta === "posledica") return j.izid === "odvec";
  if (r.ok === false && r.vrsta === "izguba") return j.izid === "manjka";
  if (r.ok === false && r.vrsta === "napaka") return j.izid === "odvec" || j.izid === "oboje";
  return false;
}
// Berljiv zapis prič jedra za opombo inštruktorju (enak slog kot razlogi SymPy: »x ∈ (3, 4]«, »x = 5π/6«).
function stevec(q) {
  return qstr(q);
}
function zapisMeje(v) {
  if (v === null) return null;
  const p = Q(...v.p.split("/").map(BigInt).concat(v.p.includes("/") ? [] : [1n]));
  let q = Q(...v.q.split("/").map(BigInt).concat(v.q.includes("/") ? [] : [1n]));
  let d = Q(...v.d.split("/").map(BigInt).concat(v.d.includes("/") ? [] : [1n]));
  let kor = qzero(q) || qzero(d) ? [0n, 1n] : qsqrt(d);
  if (qzero(q) || qzero(d) || kor) return stevec(kor ? qadd(p, qmul(q, kor)) : p);
  // √(a/b) = √(a·b)/b, kvadratni faktorji pred koren: √8/2 → √2
  let m = d[0] * d[1];
  let zunaj = Q(1n, d[1]);
  for (let f = 2n; f * f <= m && f < 100000n; f++) while (m % (f * f) === 0n) {
    m /= f * f;
    zunaj = qmul(zunaj, [f, 1n]);
  }
  q = qmul(q, zunaj);
  d = [m, 1n];
  const qs = qzero(q) ? "" : `${q[0] < 0n ? "-" : ""}${abs(q[0]) === 1n ? "" : abs(q[0])}√${stevec(d)}${q[1] === 1n ? "" : `/${q[1]}`}`;
  if (qzero(p)) return qs;
  return `${stevec(p)} ${q[0] < 0n ? "-" : "+"} ${qs.replace(/^-/, "")}`;
}
function zapisIntervalov(seznam, x) {
  return seznam
    .map((t) => {
      const l = zapisMeje(t.levo);
      const d = zapisMeje(t.desno);
      if (l !== null && l === d) return `${x} = ${l}`;
      return `${x} ∈ ${t.zaprtoLevo ? "[" : "("}${l ?? "-∞"}, ${d ?? "∞"}${t.zaprtoDesno ? "]" : ")"}`;
    })
    .join(", ");
}
function zapisPi(v, x) {
  const q = Q(...String(v).split("/").map(BigInt).concat(String(v).includes("/") ? [] : [1n]));
  if (qzero(q)) return `${x} = 0`;
  const st = abs(q[0]) === 1n ? "" : `${abs(q[0])}`;
  return `${x} = ${q[0] < 0n ? "-" : ""}${st}π${q[1] === 1n ? "" : `/${q[1]}`}`;
}
function zapisPrice(v, j) {
  if (v == null || (Array.isArray(v) && !v.length)) return "";
  const x = j.x || "x";
  try {
    if (j.obseg === "trig_periodicno") return `${zapisPi(v, x)} (in vse vrednosti, ki se od nje razlikujejo za periodo)`;
    if (j.obseg === "koncni_trig_interval") return v.map((u) => zapisPi(u, x)).join(", ");
    return zapisIntervalov(v, x);
  } catch {
    return "";
  }
}
function izJedra(j, druzina) {
  const how = "symbolic";
  const obseg = j.obseg;
  if (j.izid === "enako") return { ok: true, vrsta: "ekvivalenca", how, why: "", jedro: "drzi", obseg };
  const manjka = zapisPrice(j.manjka, j);
  const odvec = zapisPrice(j.dodatne, j);
  if (j.izid === "manjka") return { ok: false, vrsta: "izguba", how, why: `manjka del rešitve${manjka ? `: ${manjka}` : ""}`, jedro: "ne_drzi", obseg };
  // pri družinah sodba-cas razbere »nepopolno« iz besede »manjka«; mešani izid je napaka, zato tu ni te besede
  const why = `odveč${odvec ? `: ${odvec}` : ""}${j.izid === "oboje" ? `; izpuščeno${manjka ? `: ${manjka}` : ""}` : ""}`;
  return { ok: false, vrsta: druzina ? null : "napaka", how, why, jedro: "ne_drzi", obseg };
}

const ZAPOLNI = /^(?:proračun časa|prepočasno|korak s parametrom ne znam preveriti)/;

// Ovoj klica workerja: cas(op, args, opts) → isti izid, preverjen še z jedrom (glej glavo datoteke).
export function zJedrom(cas, nacin = NACIN()) {
  if (nacin !== "1" && nacin !== "preveri") return cas;
  return async (op, args, opts) => {
    const r = await cas(op, args, opts);
    let par = null;
    if (op === "korak" && args.length >= 3) par = { naloga: args[0], claim: args[1], x: args[2], obm: args[3] || "", druzina: false };
    else if (op === "solve" && args.length === 3 && /^[a-z]$/.test(args[1])) par = { naloga: args[0], claim: args[2].split(/\s*,\s*/).map((v) => `${args[1]} = ${v}`).join(" ali "), x: args[1], obm: "", druzina: true };
    if (!par) return r;
    let j = await sodbaJedra(par.naloga, par.claim, par.x, par.obm);
    // decimalni zapis je lahko zaokrožen (»x = 1,41«): jedro ga sodi le, ko je natanko enak rešitvi
    if (j && j.izid !== "enako" && /\d\.\d/.test(par.claim)) j = null;
    stevecJedra.klicev++;
    if (!j) {
      stevecJedra.brezSodbe++;
      return r;
    }
    stevecJedra[j.izid === "enako" ? "drzi" : "ne_drzi"]++;
    const lean = LEAN_PODLAGA[j.obseg] || [];
    if (!r || r.ok === null || r.ok === undefined) {
      // družina s parametrom k pri »korak«: SymPy je ne zna, jedro pa (sodba-cas jo pošlje kot »solve«)
      // Jedro odloči samo, ko SymPy ni utegnil (časovna meja) ali ne zna družine s parametrom. Ko SymPy namenoma ne
      // sodi (zapis, definicijsko območje, veriga relacij …), tudi jedro ne (seznam dovoljenih razlogov, ne prepovedanih).
      if (nacin !== "1" || !ZAPOLNI.test(r?.why || "")) return r;
      stevecJedra.zapolnjenih++;
      if (j.izid === "enako") stevecJedra.potrjenih++;
      return { ...izJedra(j, par.druzina), lean };
    }
    if (ujemanje(r, j, par.druzina)) return { ...r, jedro: j.izid === "enako" ? "drzi" : "ne_drzi", obseg: j.obseg, lean };
    stevecJedra.neskladij++;
    if (process.env.EVKLID_JEDRO_DEBUG) console.error("NESKLADJE", JSON.stringify({ op, args, r, j }));
    return { ok: null, why: "SymPy in jedro se ne strinjata", jedro: "neskladje" };
  };
}
