// Točna množica rešitev enačbe ali neenačbe z eno realno neznanko in primerjava z učenčevim odgovorom.
//
// Metoda (brez približkov pri sodbi): f = leva − desna. Najprej zberemo pogoje definicijskega območja IZVIRNEGA zapisa
// (imenovalec ≠ 0, radikand ≥ 0, argument logaritma > 0, osnova negativne potence ≠ 0). Nato poiščemo končno
// množico kandidatnih točk, ki vsebuje vse ničle f in vse meje območja (točne ničle polinomov). Med zaporednima
// točkama f ne spremeni predznaka in območje se ne spremeni, zato zadošča ena racionalna vzorčna točka na celico.
// Predznak f v vsaki točki in vzorcu izračunamo TOČNO (racionalna števila in p + q√m). Česar ne znamo točno, vrže
// napako: klicatelj takrat ne sodi.
//
// Podprte oblike (vsaka s svojim »preročiščem« predznaka):
//   racionalna   f racionalna funkcija, tudi z absolutnimi vrednostmi |u| (razdelitev po predznakih u)
//   koren        f = A + B·√u (en koren), ali c₁√u = c₂√v
//   logaritem    f = Σ cᵢ·log_b(uᵢ) + K (ista osnova, celi cᵢ)
//   potenca      c₁·g^E₁ = c₂·g^E₂ (skupna osnova g) ali f racionalna v t = g^x
import { smul as smulS, gcd, Q, NIC, ENA, qadd, qsub, qmul, qdiv, qneg, qzero, qsign, qeq, qstr, qpowInt, qroot, R, jeRac, ssign, ssub, sjeEnak, scmp, med, vMeje, izMeje } from "./stevila.js";
import { X, konst, rf, rfadd, rfsub, rfmul, rfdiv, rfneg, rfpow, rfkonst, rfvrednostKonst, rfvred, nicle, stopnja } from "./polinomi.js";
import { verigaRelacij } from "./zapis.js";

// predznak racionalne funkcije v točki; izven območja (imenovalec 0) izrecno odpove, ne po naključju
const predznakV = (f, pt) => {
  const v = rfvred(f, pt);
  if (v === null) throw Error("imenovalec");
  return ssign(v);
};

// Lean izreki (lean/Evklid/Jedro/MaturaVR.lean), na katere se opira posamezna oblika. Izrek podpira pravilo;
// uporaba pravila v tej kodi ni formalno dokazana.
export const LEAN_OBLIKE = Object.freeze({
  racionalna: ["fun_017", "alg_014", "alg_018", "fun_037"],
  absolutna: ["num_026", "alg_014"],
  koren: ["pow_013", "pow_006", "alg_014"],
  logaritem: ["fun_024", "fun_025", "fun_026", "fun_027", "fun_029"],
  potenca: ["fun_021", "fun_022"],
  zamenjava: ["fun_021", "fun_022", "fun_017", "alg_014"],
});

const kljuc = (n) => JSON.stringify(n, (_, v) => (typeof v === "bigint" ? `${v}n` : v));
const LOGI = new Set(["lg", "ln", "log"]);
const jeKonstantaDrevesa = (n) => !vsebuje(n, (m) => m.t === "var");
function vsebuje(n, pogoj) {
  if (!n || typeof n !== "object") return false;
  if (pogoj(n)) return true;
  return ["a", "b"].some((k) => vsebuje(n[k], pogoj)) || (n.args || []).some((a) => vsebuje(a, pogoj));
}
// celoštevilski eksponent iz drevesa (»2«, »-1«) ali null
function celEksponent(n) {
  if (n.t === "num" && n.q[1] === 1n) return n.q[0];
  if (n.t === "neg" && n.a.t === "num" && n.a.q[1] === 1n) return -n.a.q[0];
  return null;
}

// ---------- drevo → racionalna funkcija (|u| po vzorcu predznakov) ----------
export function vRf(n, x, vzorec = null, zam = null) {
  if (zam?.has(kljuc(n))) return zam.get(kljuc(n));
  switch (n.t) {
    case "num":
      return rf(konst(n.q));
    case "var":
      if (n.ime !== x) throw Error("druga spremenljivka");
      if (zam) throw Error("spremenljivka zunaj potenc");
      return rf(X);
    case "neg":
      return rfneg(vRf(n.a, x, vzorec, zam));
    case "op": {
      if (n.op === "pow") {
        const k = celEksponent(n.b);
        if (k === null || k > 12n || k < -12n) throw Error("eksponent");
        return rfpow(vRf(n.a, x, vzorec, zam), Number(k));
      }
      const a = vRf(n.a, x, vzorec, zam);
      const b = vRf(n.b, x, vzorec, zam);
      return { add: rfadd, sub: rfsub, mul: rfmul, div: rfdiv }[n.op](a, b);
    }
    case "fn":
      if (n.f === "Abs" && vzorec?.has(kljuc(n.args[0]))) {
        const u = vRf(n.args[0], x, vzorec);
        return vzorec.get(kljuc(n.args[0])) < 0 ? rfneg(u) : u;
      }
      throw Error("ni racionalno");
    default:
      throw Error("ni racionalno");
  }
}

// ---------- pogoji definicijskega območja izvirnega zapisa ----------
// vsak pogoj: { u: racionalna funkcija, vrsta: "ne0" | "ge0" | "gt0" }
export function pogoji(n, x, out = []) {
  if (!n || typeof n !== "object") return out;
  const dodaj = (u, vrsta) => out.push({ u: vRf(u, x), vrsta });
  if (n.t === "op" && n.op === "div") dodaj(n.b, "ne0");
  if (n.t === "op" && n.op === "pow") {
    const k = celEksponent(n.b);
    if (k === null && !jeKonstantaDrevesa(n.a)) throw Error("potenca s spremenljivo osnovo");
    // tudi 0^0 ni definirano (šolski dogovor jedra), tudi pri konstantni osnovi
    if (k !== null && k <= 0n) dodaj(n.a, "ne0");
  }
  if (n.t === "fn" && n.f === "sqrt") dodaj(n.args[0], "ge0");
  if (n.t === "fn" && LOGI.has(n.f)) dodaj(n.args[0], "gt0");
  for (const k of ["a", "b"]) pogoji(n[k], x, out);
  for (const a of n.args || []) pogoji(a, x, out);
  return out;
}
export function vObmocju(pogs, pt) {
  for (const { u, vrsta } of pogs) {
    const v = rfvred(u, pt);
    if (v === null) return false;
    const s = ssign(v);
    if ((vrsta === "ne0" && s === 0) || (vrsta === "ge0" && s < 0) || (vrsta === "gt0" && s <= 0)) return false;
  }
  return true;
}
function mejeRf(u) {
  const out = [];
  for (const p of [u.n, u.d]) if (stopnja(p) >= 1) out.push(...nicle(p));
  return out;
}

// ---------- oblike ----------
function atomi(n, out = new Map()) {
  if (!n || typeof n !== "object") return out;
  if (n.t === "fn") out.set(kljuc(n), n);
  if (n.t === "op" && n.op === "pow" && !jeKonstantaDrevesa(n.b)) out.set(kljuc(n), n);
  for (const k of ["a", "b"]) atomi(n[k], out);
  for (const a of n.args || []) atomi(a, out);
  return out;
}

// racionalna (z absolutnimi vrednostmi)
function oblikaRacionalna(f, x) {
  const vsi = [...atomi(f).values()];
  const abs = vsi.filter((a) => a.f === "Abs");
  const ostali = vsi.filter((a) => a.f !== "Abs");
  if (ostali.length || abs.length > 3) return null;
  const kljuci = abs.map((a) => kljuc(a.args[0]));
  const argumenti = abs.map((a) => vRf(a.args[0], x)); // argument |u| mora biti racionalen
  const vzorci = [];
  for (let i = 0; i < 1 << kljuci.length; i++) {
    const vz = new Map(kljuci.map((k, j) => [k, i & (1 << j) ? -1 : 1]));
    vzorci.push({ vz, f: vRf(f, x, vz) });
  }
  const kandidati = [];
  for (const { f: g } of vzorci) if (stopnja(g.n) >= 1) kandidati.push(...nicle(g.n));
  for (const u of argumenti) kandidati.push(...mejeRf(u));
  for (const { f: g } of vzorci) kandidati.push(...mejeRf(g));
  const predznak = (pt) => {
    const vz = new Map(kljuci.map((k, j) => [k, predznakV(argumenti[j], pt) < 0 ? -1 : 1]));
    const g = vzorci.find((v) => kljuci.every((k) => v.vz.get(k) === vz.get(k))).f;
    const v = rfvred(g, pt);
    if (v === null) throw Error("imenovalec");
    return ssign(v);
  };
  return { oblika: abs.length ? "absolutna" : "racionalna", kandidati, predznak };
}

// koren: f = A + B·S, S = √u; algebra parov (a, b) z S² = u
function oblikaKoren(f, x) {
  const at = [...atomi(f).values()];
  if (!at.length || at.some((a) => a.f !== "sqrt")) return null;
  if (at.length === 2 && f.t === "op" && f.op === "sub") {
    // c₁√u − c₂√v
    const del = (n) => (n.t === "fn" ? { c: ENA, u: n.args[0] } : n.t === "op" && n.op === "mul" && n.a.t === "num" && n.b.t === "fn" ? { c: n.a.q, u: n.b.args[0] } : null);
    const l = del(f.a);
    const d = del(f.b);
    if (!l || !d || qsign(l.c) <= 0 || qsign(d.c) <= 0) return null;
    const U = vRf(l.u, x);
    const V = vRf(d.u, x);
    const g = rfsub(rfmul(rf(konst(qmul(l.c, l.c))), U), rfmul(rf(konst(qmul(d.c, d.c))), V));
    const kandidati = [...(stopnja(g.n) >= 1 ? nicle(g.n) : []), ...mejeRf(U), ...mejeRf(V), ...mejeRf(g)];
    return { oblika: "koren", kandidati, predznak: (pt) => predznakV(g, pt) };
  }
  if (at.length !== 1) return null;
  const S = kljuc(at[0]);
  const u = vRf(at[0].args[0], x);
  const ena = rf(konst(ENA));
  const nic = rf([]);
  const par = (n) => {
    if (kljuc(n) === S) return [nic, ena];
    if (n.t === "op" && ["add", "sub", "mul"].includes(n.op)) {
      const [a1, b1] = par(n.a);
      const [a2, b2] = par(n.b);
      if (n.op === "add") return [rfadd(a1, a2), rfadd(b1, b2)];
      if (n.op === "sub") return [rfsub(a1, a2), rfsub(b1, b2)];
      return [rfadd(rfmul(a1, a2), rfmul(rfmul(b1, b2), u)), rfadd(rfmul(a1, b2), rfmul(a2, b1))];
    }
    if (n.t === "neg") {
      const [a, b] = par(n.a);
      return [rfneg(a), rfneg(b)];
    }
    if (n.t === "op" && n.op === "div") {
      if (vsebuje(n.b, (m) => kljuc(m) === S)) throw Error("koren v imenovalcu");
      const [a, b] = par(n.a);
      const d = vRf(n.b, x);
      return [rfdiv(a, d), rfdiv(b, d)];
    }
    if (n.t === "op" && n.op === "pow" && kljuc(n.a) === S && celEksponent(n.b) === 2n) return [u, nic];
    if (vsebuje(n, (m) => kljuc(m) === S)) throw Error("koren v nepodprti obliki");
    return [vRf(n, x), nic];
  };
  const [A, B] = par(f);
  const g = rfsub(rfmul(A, A), rfmul(rfmul(B, B), u)); // ničle f so med ničlami A² − B²u
  const kandidati = [...(stopnja(g.n) >= 1 ? nicle(g.n) : []), ...mejeRf(u), ...mejeRf(A), ...mejeRf(B), ...mejeRf(g)];
  const predznak = (pt) => {
    const a = rfvred(A, pt);
    const b = rfvred(B, pt);
    const U = rfvred(u, pt);
    if (a === null || b === null || U === null) throw Error("imenovalec");
    const sa = ssign(a);
    const sb = ssign(b) * (ssign(U) > 0 ? 1 : 0);
    if (sb === 0) return sa;
    if (sa === 0 || sa === sb) return sb;
    return sb * ssign(ssub(smulS(smulS(b, b), U), smulS(a, a)));
  };
  return { oblika: "koren", kandidati, predznak };
}

// logaritem: f = Σ cᵢ·log_b(uᵢ) + K
function osnovaLog(n) {
  if (n.f === "lg") return Q(10n);
  if (n.f === "ln") return "e";
  return n.baza;
}
function oblikaLog(f, x) {
  const at = [...atomi(f).values()];
  if (!at.length || at.some((a) => !LOGI.has(a.f))) return null;
  const osnove = new Set(at.map((a) => (osnovaLog(a) === "e" ? "e" : qstr(osnovaLog(a)))));
  if (osnove.size !== 1) return null;
  const b = osnovaLog(at[0]);
  if (b !== "e" && (qsign(b) <= 0 || qeq(b, ENA))) throw Error("osnova");
  // linearna kombinacija: { k: racionalna konstanta, c: Map(ključ → koeficient) }
  const lin = (n) => {
    if (n.t === "fn" && LOGI.has(n.f)) return { k: NIC, c: new Map([[kljuc(n), ENA]]) };
    if (n.t === "neg") {
      const a = lin(n.a);
      return { k: qneg(a.k), c: new Map([...a.c].map(([k, v]) => [k, qneg(v)])) };
    }
    if (n.t === "op" && (n.op === "add" || n.op === "sub")) {
      const a = lin(n.a);
      const d = lin(n.b);
      const s = n.op === "add" ? ENA : Q(-1n);
      const c = new Map(a.c);
      for (const [k, v] of d.c) c.set(k, qadd(c.get(k) || NIC, qmul(s, v)));
      return { k: qadd(a.k, qmul(s, d.k)), c };
    }
    if (n.t === "op" && (n.op === "mul" || n.op === "div")) {
      const konstanta = (m) => (vsebuje(m, (z) => z.t === "fn" || z.t === "var") ? null : rfvrednostKonst(vRf(m, x)));
      if (n.op === "mul") {
        const ka = konstanta(n.a);
        const kb = konstanta(n.b);
        const [k, m] = ka !== null ? [ka, n.b] : kb !== null ? [kb, n.a] : [null, null];
        if (k === null) throw Error("produkt logaritmov");
        const a = lin(m);
        return { k: qmul(a.k, k), c: new Map([...a.c].map(([z, v]) => [z, qmul(v, k)])) };
      }
      const kb = konstanta(n.b);
      if (kb === null || qzero(kb)) throw Error("deljenje z logaritmom");
      const a = lin(n.a);
      return { k: qdiv(a.k, kb), c: new Map([...a.c].map(([z, v]) => [z, qdiv(v, kb)])) };
    }
    if (vsebuje(n, (z) => z.t === "fn")) throw Error("logaritem v nepodprti obliki");
    const r = vRf(n, x);
    if (!rfkonst(r)) throw Error("spremenljivka zunaj logaritma");
    return { k: rfvrednostKonst(r), c: new Map() };
  };
  const { k, c } = lin(f);
  const clen = [...c].filter(([, v]) => !qzero(v));
  if (clen.some(([, v]) => v[1] !== 1n || v[0] > 12n || v[0] < -12n)) throw Error("koeficient logaritma");
  // B = b^(−K)
  let B;
  if (b === "e") {
    if (!qzero(k)) throw Error("e na racionalno potenco");
    B = ENA;
  } else {
    const e = qneg(k);
    const kor = qroot(b, e[1]);
    if (!kor) throw Error("osnova na necelo potenco");
    B = qpowInt(kor, e[0]);
  }
  // osnova je e ali celo število ≥ 2 (bralnik zavrne 0, 1 in ulomke), torej vec je danes vedno 1; ostane za varnost
  const vec = qsign(b === "e" ? ENA : qsub(b, ENA)) > 0 ? 1 : -1;
  const arg = new Map(at.map((a) => [kljuc(a), vRf(a.args[0], x)]));
  let P = rf(konst(ENA));
  for (const [z, v] of clen) P = rfmul(P, rfpow(arg.get(z), Number(v[0])));
  const g = rfsub(P, rf(konst(B)));
  const kandidati = [...(stopnja(g.n) >= 1 ? nicle(g.n) : []), ...[...arg.values()].flatMap(mejeRf), ...mejeRf(g)];
  const predznak = (pt) => {
    const v = rfvred(g, pt);
    if (v === null) throw Error("imenovalec");
    return vec * ssign(v);
  };
  return { oblika: "logaritem", kandidati, predznak };
}

// potence s konstantno osnovo: skupna osnova g > 1
function skupnaOsnova(baze) {
  // vsako bazo zapišemo kot g^m (m celo) za najmanjši g > 1
  const kand = [];
  for (const b of baze) {
    const v = qsign(qsub(b, ENA)) > 0 ? b : qdiv(ENA, b);
    for (let k = 12n; k >= 1n; k--) {
      const r = qroot(v, k);
      if (r && qsign(qsub(r, ENA)) > 0) {
        kand.push(r);
        break;
      }
    }
  }
  for (const g of kand) {
    const m = [];
    let ok = true;
    for (const b of baze) {
      let naj = null;
      for (let k = -24n; k <= 24n && naj === null; k++) if (qeq(qpowInt(g, k), b)) naj = k;
      if (naj === null) {
        ok = false;
        break;
      }
      m.push(naj);
    }
    if (ok) return { g, m };
  }
  return null;
}
function oblikaPotenca(f, x) {
  const at = [...atomi(f).values()];
  if (!at.length || at.some((a) => !(a.t === "op" && a.op === "pow" && jeKonstantaDrevesa(a.a)))) return null;
  const baze = at.map((a) => rfvrednostKonst(vRf(a.a, x)));
  if (baze.some((b) => qsign(b) <= 0)) throw Error("osnova");
  // konstante kot potence g (npr. 8 = 2^3), za zapis c·g^E
  const s = skupnaOsnova(baze);
  if (!s) throw Error("ni skupne osnove");
  const { g } = s;
  const logG = (c) => {
    for (let k = -40n; k <= 40n; k++) if (qeq(qpowInt(g, k), c)) return Q(k);
    return null;
  };
  // (a) c₁·g^E₁ − c₂·g^E₂ (oba dela ena potenca ali pozitivna konstanta, ki je potenca g)
  const del = (n) => {
    const i = at.findIndex((a) => kljuc(a) === kljuc(n));
    if (i >= 0) return rfmul(rf(konst(Q(s.m[i]))), vRf(n.b, x));
    if (n.t === "op" && n.op === "mul") {
      const c = vsebuje(n.a, (z) => z.t === "var") ? null : rfvrednostKonst(vRf(n.a, x));
      if (c !== null && qsign(c) > 0 && logG(c) !== null) {
        const d = del(n.b);
        return d && rfadd(d, rf(konst(logG(c))));
      }
      return null;
    }
    if (!vsebuje(n, (z) => z.t === "var")) {
      const c = rfvrednostKonst(vRf(n, x));
      return qsign(c) > 0 && logG(c) !== null ? rf(konst(logG(c))) : null;
    }
    return null;
  };
  if (f.t === "op" && f.op === "sub") {
    const l = del(f.a);
    const d = del(f.b);
    if (l && d) {
      // sign(g^L − g^D) = sign(L − D), g > 1
      const h = rfsub(l, d);
      const kandidati = [...(stopnja(h.n) >= 1 ? nicle(h.n) : []), ...mejeRf(h)];
      return { oblika: "potenca", kandidati, predznak: (pt) => predznakV(h, pt) };
    }
  }
  return null;
}

// Zamenjava t = g^(u·x) (npr. 4^x − 3·2^x + 2 = 0 → t² − 3t + 2 = 0, t > 0): vse potence imajo skupno osnovo g in
// linearen eksponent; f postane racionalna funkcija F(t). Točke so pozitivne ničle in poli F in imenovalcev izvirnega
// zapisa; vsaka se vrne v x = log_g(t)/u, ki mora biti racionalen (sicer brez sodbe). Ker je t = g^(u·x) strogo
// monotona, ima F na vsaki celici v x en predznak, ki ga izračunamo v ustrezni celici v t.
function oblikaZamenjava(f, x) {
  const at = [...atomi(f).values()];
  if (!at.length || at.some((a) => !(a.t === "op" && a.op === "pow" && jeKonstantaDrevesa(a.a)))) return null;
  const baze = at.map((a) => rfvrednostKonst(vRf(a.a, x)));
  if (baze.some((b) => qsign(b) <= 0)) throw Error("osnova");
  const s = skupnaOsnova(baze);
  if (!s) throw Error("ni skupne osnove");
  const { g } = s;
  // eksponent v osnovi g: m_i·(a_i·x + b_i)
  const lin = at.map((a, i) => {
    const e = vRf(a.b, x);
    if (stopnja(e.d) !== 0 || stopnja(e.n) > 1) throw Error("eksponent ni linearen");
    const c = qmul(Q(s.m[i]), qdiv(ENA, e.d[0]));
    return { a: qmul(e.n[1] || NIC, c), b: qmul(e.n[0] || NIC, c) };
  });
  if (lin.some((l) => qzero(l.a))) throw Error("konstantna potenca");
  // u = največji skupni delitelj koeficientov a_i (racionalno), n_i = a_i/u cela
  let num = 0n;
  let den = 1n;
  for (const { a } of lin) {
    num = gcd(num, a[0] < 0n ? -a[0] : a[0]);
    den = (den * a[1]) / gcd(den, a[1]);
  }
  const u = Q(num, den);
  const pot = (b) => {
    if (b[1] === 1n) return qpowInt(g, b[0]);
    const r = qroot(g, b[1]);
    if (!r) throw Error("osnova na necelo potenco");
    return qpowInt(r, b[0]);
  };
  const zam = new Map();
  at.forEach((a, i) => {
    const n = qdiv(lin[i].a, u);
    if (n[1] !== 1n || n[0] > 12n || n[0] < -12n) throw Error("eksponent");
    zam.set(kljuc(a), rfmul(rf(konst(pot(lin[i].b))), rfpow(rf(X), Number(n[0]))));
  });
  const F = vRf(f, x, null, zam);
  // imenovalci izvirnega zapisa (deljenje, negativna potenca) kot racionalne funkcije v t
  const imen = [];
  const zberi = (n) => {
    if (!n || typeof n !== "object") return;
    if (n.t === "op" && n.op === "div") imen.push(vRf(n.b, x, null, zam));
    if (n.t === "op" && n.op === "pow" && !zam.has(kljuc(n))) {
      const k = celEksponent(n.b);
      if (k === null) throw Error("eksponent");
      if (k <= 0n) imen.push(vRf(n.a, x, null, zam));
    }
    for (const k of ["a", "b"]) zberi(n[k]);
    for (const a of n.args || []) zberi(a);
  };
  zberi(f);
  const vObmT = (t) => imen.every((d) => {
    const v = rfvred(d, t);
    return v !== null && ssign(v) !== 0;
  });
  // pozitivne kritične točke v t
  const tt = [];
  for (const t of [...mejeRf(F), ...imen.flatMap(mejeRf)]) if (ssign(t) > 0 && !tt.some((y) => sjeEnak(t, y))) tt.push(t);
  if (tt.length > 24) throw Error("preveč točk");
  // log_g(t) racionalen: g^k = t^d za majhna d in k
  const logG = (t) => {
    if (!jeRac(t)) throw Error("logaritem ni racionalen");
    for (let d = 1n; d <= 6n; d++) {
      const T = qpowInt(t.p, d);
      for (let k = -64n; k <= 64n; k++) if (qeq(qpowInt(g, k), T)) return Q(k, d);
    }
    throw Error("logaritem ni racionalen");
  };
  const pari = tt.map((t) => ({ t, x: R(qdiv(logG(t), u)) }));
  pari.sort((p1, p2) => scmp(p1.x, p2.x));
  const rast = qsign(u) > 0; // t narašča z x
  const vzorecT = (pt) => {
    const i = pari.findIndex((p) => sjeEnak(p.x, pt));
    if (i >= 0) return pari[i].t;
    const j = pari.filter((p) => scmp(p.x, pt) < 0).length; // celica med pari[j-1] in pari[j]
    const levo = j > 0 ? pari[j - 1].t : null;
    const desno = j < pari.length ? pari[j].t : null;
    // meje celice v t (null pri levem robu pomeni 0 ali ∞)
    const [nizje, visje] = rast ? [levo, desno] : [desno, levo];
    if (nizje && visje) return R(med(nizje, visje));
    if (visje) return R(qdiv(visje.p, Q(2n))); // (0, t₀): t₀ racionalen
    if (nizje) return R(qadd(nizje.p, ENA));
    return R(ENA);
  };
  return {
    oblika: "zamenjava",
    kandidati: pari.map((p) => p.x),
    vObm: (pt) => vObmT(vzorecT(pt)),
    predznak: (pt) => predznakV(F, vzorecT(pt)),
  };
}

const RELACIJE = { eq: (s) => s === 0, lt: (s) => s < 0, le: (s) => s <= 0, gt: (s) => s > 0, ge: (s) => s >= 0 };

// Množica rešitev kot celična razdelitev: { tocke: [{x, v}], celice: [{v}] } (celice med točkami, n + 1)
// Naloga je ena relacija, dvojna neenačba (»-1 < 2x + 1 < 5«) ali sistem, ločen s podpičjem ali »in«
// (»x^2 - 4 < 0; x - 1 > 0«): množica rešitev je presek množic rešitev vseh relacij.
export function resi(naloga, x) {
  const kosi = String(naloga).split(/\s*;\s*|\s+in\s+/).filter((k) => k.trim());
  if (!kosi.length || kosi.length > 4) throw Error("sistem");
  const deli = [];
  for (const k of kosi) {
    const { deli: d, rels } = verigaRelacij(k, [x]);
    if (!rels.length || rels.length > 2) throw Error("relacija");
    rels.forEach((rel, i) => deli.push(resiDel({ t: "op", op: "sub", a: d[i], b: d[i + 1] }, rel, x)));
  }
  if (deli.length === 1) return deli[0];
  const tocke = [];
  for (const t of deli.flatMap((d) => d.tocke)) if (!tocke.some((y) => sjeEnak(t, y))) tocke.push(t);
  if (tocke.length > 64) throw Error("preveč točk");
  tocke.sort(scmp);
  return {
    tocke,
    drzi: (pt) => deli.every((d) => d.drzi(pt)),
    oblika: "sistem",
    lean: [...new Set(["alg_014", ...deli.flatMap((d) => d.lean)])],
  };
}

function resiDel(f, rel, x) {
  if (vsebuje(f, (n) => n.t === "pi" || n.t === "e" || (n.t === "fn" && ["sin", "cos", "tan"].includes(n.f)))) throw Error("nepodprto");
  // pogoji izvirnega zapisa; pri zamenjavi t = g^x (imenovalci s potencami) jih da oblika sama
  let pogs = null;
  try {
    pogs = pogoji(f, x);
  } catch (e) {
    if (!(e instanceof Error) || e instanceof TypeError || e instanceof RangeError) throw e;
  }
  const ob = (pogs && (oblikaRacionalna(f, x) || oblikaKoren(f, x) || oblikaLog(f, x) || oblikaPotenca(f, x))) || oblikaZamenjava(f, x);
  if (!ob) throw Error("nepodprta oblika");
  if (!pogs && !ob.vObm) throw Error("območje");
  const tocke = [];
  for (const t of [...ob.kandidati, ...(pogs || []).flatMap(({ u }) => mejeRf(u))]) if (!tocke.some((y) => sjeEnak(t, y))) tocke.push(t);
  if (tocke.length > 64) throw Error("preveč točk");
  tocke.sort(scmp);
  const drzi = (pt) => (ob.vObm ? ob.vObm(pt) : vObmocju(pogs, pt)) && RELACIJE[rel](ob.predznak(pt));
  return { tocke, drzi, oblika: ob.oblika, lean: LEAN_OBLIKE[ob.oblika] };
}

// Primerjava z učenčevim odgovorom (unija intervalov z mejami {p, q, d}); izid kot pri jedru ChatGPT.
export function primerjaj(naloga, intervali, x) {
  const r = resi(naloga, x);
  const meje = intervali.flatMap((t) => [t.levo, t.desno]).filter((m) => m !== null).map(izMeje);
  const tocke = r.tocke.slice();
  for (const m of meje) if (!tocke.some((y) => sjeEnak(m, y))) tocke.push(m);
  tocke.sort(scmp);
  const odg = intervali.map((t) => ({ l: t.levo && izMeje(t.levo), d: t.desno && izMeje(t.desno), zl: t.zaprtoLevo, zd: t.zaprtoDesno }));
  const vOdgovoru = (pt) =>
    odg.some((t) => {
      const a = t.l ? scmp(pt, t.l) : 1;
      const b = t.d ? scmp(pt, t.d) : -1;
      return (a > 0 || (a === 0 && t.zl)) && (b < 0 || (b === 0 && t.zd));
    });
  const manjka = [];
  const dodatne = [];
  const zabelezi = (prava, trdi, celica) => {
    if (prava && !trdi) manjka.push(celica);
    if (!prava && trdi) dodatne.push(celica);
  };
  // celice: (−∞, t0), t0, (t0, t1), …, (tn, ∞)
  const vzorec = (i) => {
    if (!tocke.length) return R(NIC);
    if (i === 0) return R(Q(spodaj(tocke[0])));
    if (i === tocke.length) return R(Q(zgoraj(tocke.at(-1))));
    return R(med(tocke[i - 1], tocke[i]));
  };
  for (let i = 0; i <= tocke.length; i++) {
    const s = vzorec(i);
    zabelezi(r.drzi(s), vOdgovoru(s), { levo: i ? vMeje(tocke[i - 1]) : null, desno: i < tocke.length ? vMeje(tocke[i]) : null, zaprtoLevo: false, zaprtoDesno: false });
    if (i < tocke.length) {
      const t = tocke[i];
      zabelezi(r.drzi(t), vOdgovoru(t), { levo: vMeje(t), desno: vMeje(t), zaprtoLevo: true, zaprtoDesno: true });
    }
  }
  const izid = manjka.length && dodatne.length ? "oboje" : manjka.length ? "manjka" : dodatne.length ? "odvec" : "enako";
  return { izid, manjka, dodatne, oblika: r.oblika, lean: r.lean };
}
// celi števili pod in nad t = p + q√m (|q√m| < |q|·(m + 1))
function odmik(t) {
  if (jeRac(t)) return 0n;
  return ((t.q[0] < 0n ? -t.q[0] : t.q[0]) * (t.m + 1n)) / t.q[1] + 1n;
}
const spodaj = (t) => t.p[0] / t.p[1] - 1n - odmik(t);
const zgoraj = (t) => t.p[0] / t.p[1] + 1n + odmik(t);
