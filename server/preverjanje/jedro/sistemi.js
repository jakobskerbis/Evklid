// Sistemi linearnih enačb (katalog RIC 4.10.1 »Sistem linearnih enačb«, 4.4): točna Gaussova eliminacija nad Q.
// Naloga: enačbe, ločene s podpičjem ali »in« (»2x + y = 5; x - y = 1«). Odgovor: »x = 2, y = 1«, »x = 2 in y = 1«,
// »(2, 1)« (vrstni red spremenljivk po abecedi) ali »ni rešitve«. Vse, česar bralnik ne prebere natanko, ali
// nelinearen člen: napaka (brez sodbe).
import { Q, NIC, ENA, qadd, qsub, qmul, qdiv, qneg, qzero, qeq, qstr } from "./stevila.js";
import { zetoni, razcleni } from "./zapis.js";

const IMENA = ["x", "y", "z", "a", "b", "c"];
export const LEAN_SISTEM = Object.freeze(["fun_013", "alg_014"]);

// linearna oblika: { k: Map(ime → Q), c: Q }
const konstanta = (c) => ({ k: new Map(), c });
function zdruzi(a, b, f) {
  const k = new Map(a.k);
  for (const [v, q] of b.k) k.set(v, f(k.get(v) || NIC, q));
  for (const [v, q] of k) if (qzero(q)) k.delete(v);
  return { k, c: f(a.c, b.c) };
}
const skaliraj = (a, s) => ({ k: new Map([...a.k].map(([v, q]) => [v, qmul(q, s)]).filter(([, q]) => !qzero(q))), c: qmul(a.c, s) });
const jeKonst = (a) => a.k.size === 0;
function linearno(n) {
  switch (n.t) {
    case "num":
      return konstanta(n.q);
    case "var":
      return { k: new Map([[n.ime, ENA]]), c: NIC };
    case "neg":
      return skaliraj(linearno(n.a), Q(-1n));
    case "op": {
      const a = linearno(n.a);
      if (n.op === "pow") {
        const b = linearno(n.b);
        if (!jeKonst(a) || !jeKonst(b) || b.c[1] !== 1n || b.c[0] < 0n || b.c[0] > 12n) throw Error("nelinearno");
        let r = ENA;
        for (let i = 0n; i < b.c[0]; i++) r = qmul(r, a.c);
        return konstanta(r);
      }
      const b = linearno(n.b);
      if (n.op === "add") return zdruzi(a, b, qadd);
      if (n.op === "sub") return zdruzi(a, b, qsub);
      if (n.op === "mul") {
        if (jeKonst(a)) return skaliraj(b, a.c);
        if (jeKonst(b)) return skaliraj(a, b.c);
        throw Error("nelinearno");
      }
      if (n.op === "div") {
        if (!jeKonst(b) || qzero(b.c)) throw Error("deljenje");
        return skaliraj(a, qdiv(ENA, b.c));
      }
      throw Error("operacija");
    }
    default:
      throw Error("nelinearno");
  }
}
const kosi = (s) => String(s).split(/\s*;\s*|\s+in\s+/).map((k) => k.trim()).filter(Boolean);
function enacba(s) {
  const t = zetoni(s);
  const i = t.findIndex((z) => z.t === "op" && z.v === "=");
  if (i < 0 || t.some((z, j) => j !== i && z.t === "op" && ["=", "<", ">", "<=", ">=", ","].includes(z.v))) throw Error("enačba");
  return zdruzi(linearno(razcleni(t.slice(0, i), IMENA)), linearno(razcleni(t.slice(i + 1), IMENA)), qsub); // L − D = 0
}

// Reši sistem: { spremenljivke, enolicna: {ime → Q} | null, protislovje, prostih }
export function resiSistem(naloga) {
  const enacbe = kosi(naloga).map(enacba);
  if (enacbe.length < 2 || enacbe.length > 4) throw Error("sistem");
  const sprem = [...new Set(enacbe.flatMap((e) => [...e.k.keys()]))].sort();
  // spremenljivka v besedilu, ki se pokrajša (»0z«), bi ostala prosta: brez sodbe
  const vBesedilu = new Set((String(naloga).match(/[xyzabc]/g) || []));
  if (vBesedilu.size !== sprem.length) throw Error("spremenljivka brez koeficienta");
  if (sprem.length < 2 || sprem.length > 4) throw Error("spremenljivke");
  // matrika [A | b], A·v = −c
  const M = enacbe.map((e) => [...sprem.map((v) => e.k.get(v) || NIC), qneg(e.c)]);
  const n = sprem.length;
  let vrstica = 0;
  const pivoti = [];
  for (let s = 0; s < n && vrstica < M.length; s++) {
    const p = M.findIndex((r, i) => i >= vrstica && !qzero(r[s]));
    if (p < 0) continue;
    [M[vrstica], M[p]] = [M[p], M[vrstica]];
    const piv = M[vrstica][s];
    M[vrstica] = M[vrstica].map((q) => qdiv(q, piv));
    for (let i = 0; i < M.length; i++) {
      if (i === vrstica || qzero(M[i][s])) continue;
      const f = M[i][s];
      M[i] = M[i].map((q, j) => qsub(q, qmul(f, M[vrstica][j])));
    }
    pivoti.push(s);
    vrstica++;
  }
  const protislovje = M.some((r) => r.slice(0, n).every(qzero) && !qzero(r[n]));
  const enolicna = !protislovje && pivoti.length === n ? Object.fromEntries(sprem.map((v, i) => [v, M[i][n]])) : null;
  return { spremenljivke: sprem, enolicna, protislovje, prostih: n - pivoti.length, enacbe };
}

// Odgovor: { ime → Q } ali "prazna"
export function odgovorSistema(claim, sprem) {
  const s = String(claim).trim().replace(/[.!]+$/, "");
  if (/^(?:ni rešitve|sistem nima rešitve|nima rešitve|∅|\{\s*\})$/i.test(s)) return "prazna";
  const vred = (t) => {
    const l = linearno(razcleni(zetoni(t), []));
    if (!jeKonst(l)) throw Error("vrednost");
    return l.c;
  };
  const par = /^\(\s*([^()]+)\)$/.exec(s);
  if (par) {
    // vrstni red v »(2, 1, 5)« je očiten le pri x, y, z ali a, b, c (ne pri mešanih imenih)
    if (!sprem.every((v) => "xyz".includes(v)) && !sprem.every((v) => "abc".includes(v))) throw Error("vrstni red");
    const deli = par[1].split(",");
    if (deli.length !== sprem.length) throw Error("par");
    return Object.fromEntries(sprem.map((v, i) => [v, vred(deli[i])]));
  }
  const out = {};
  for (const k of s.split(/\s*[,;]\s*|\s+in\s+|\s+ter\s+/)) {
    const m = /^([a-z])\s*=\s*(.+)$/.exec(k.trim());
    if (!m || !sprem.includes(m[1]) || m[1] in out) throw Error("odgovor");
    out[m[1]] = vred(m[2]);
  }
  if (Object.keys(out).length !== sprem.length) throw Error("manjka spremenljivka");
  return out;
}

const izpolni = (enacbe, t) => enacbe.every((e) => qzero([...e.k].reduce((s, [v, q]) => qadd(s, qmul(q, t[v])), e.c)));
const zapis = (t, sprem) => sprem.map((v) => `${v} = ${qstr(t[v])}`).join(", ");

// Primerjava odgovora z rešitvijo: { izid: enako | manjka | odvec | oboje, razlog, lean }
export function primerjajSistem(naloga, claim) {
  const r = resiSistem(naloga);
  const odg = odgovorSistema(claim, r.spremenljivke);
  const lean = LEAN_SISTEM;
  if (odg === "prazna") {
    if (r.protislovje) return { izid: "enako", lean };
    return { izid: "manjka", razlog: r.enolicna ? `rešitev je ${zapis(r.enolicna, r.spremenljivke)}` : "sistem ima neskončno rešitev", lean };
  }
  if (r.protislovje) return { izid: "odvec", razlog: "sistem nima rešitve", lean };
  if (r.enolicna) {
    const ok = r.spremenljivke.every((v) => qeq(odg[v], r.enolicna[v]));
    return ok ? { izid: "enako", lean } : { izid: "oboje", razlog: `rešitev je ${zapis(r.enolicna, r.spremenljivke)}`, lean };
  }
  // neskončno rešitev: ena točka je le del množice
  return izpolni(r.enacbe, odg)
    ? { izid: "manjka", razlog: "sistem ima neskončno rešitev, to je le ena", lean }
    : { izid: "oboje", razlog: "to ni rešitev sistema, ki ima neskončno rešitev", lean };
}
