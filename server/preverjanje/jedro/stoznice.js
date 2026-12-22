// Stožnice (katalog RIC 4.11): enačbe kot polinomi v x in y z racionalnimi koeficienti. Dve enačbi sta enakovredni,
// ko je razlika strani ena večkratnik druge (P₁ = c·P₂, c ≠ 0). Naloge:
//   - »Zapiši enačbo krožnice s središčem S(1, -2) in polmerom r = 3« (ali »… ki gre skozi točko T(…)«);
//   - »Zapiši enačbo elipse s polosema a = 5 in b = 3« (središče v izhodišču);
//   - »Določi središče in polmer krožnice x^2 + y^2 - 4x + 6y - 3 = 0« (odgovor »S(2, -3), r = 4«);
//   - »Zapiši enačbo tangente na krožnico … v točki T(…)«.
// Vse drugo ali nejasno: napaka (brez sodbe).
import { Q, NIC, ENA, qadd, qsub, qmul, qdiv, qneg, qzero, qeq, qsign } from "./stevila.js";
import { zetoni, razcleni } from "./zapis.js";
import { vrednost, enakaVrednost, preveriZaokrozitev } from "./vrednosti.js";

export const LEAN_STOZNICE = Object.freeze({ kroznica: ["con_001"], tangenta: ["con_007"], elipsa: ["con_001"] });

// ---------- polinomi v x, y: Map("i,j" → Q) ----------
const P = (m) => {
  for (const [k, v] of m) if (qzero(v)) m.delete(k);
  return m;
};
const konst = (q) => P(new Map([["0,0", q]]));
function padd(a, b, f = (q) => q) {
  const r = new Map(a);
  for (const [k, v] of b) r.set(k, qadd(r.get(k) || NIC, f(v)));
  return P(r);
}
function pmul(a, b) {
  let r = new Map();
  for (const [ka, va] of a)
    for (const [kb, vb] of b) {
      const [i1, j1] = ka.split(",").map(Number);
      const [i2, j2] = kb.split(",").map(Number);
      if (i1 + i2 + j1 + j2 > 8) throw Error("stopnja");
      r = padd(r, new Map([[`${i1 + i2},${j1 + j2}`, qmul(va, vb)]]));
    }
  return r;
}
const jeKonst = (a) => [...a.keys()].every((k) => k === "0,0");
const vrKonst = (a) => a.get("0,0") || NIC;
function poli(n) {
  switch (n.t) {
    case "num":
      return konst(n.q);
    case "var":
      return P(new Map([[n.ime === "x" ? "1,0" : "0,1", ENA]]));
    case "neg":
      return padd(new Map(), poli(n.a), qneg);
    case "op": {
      const a = poli(n.a);
      const b = poli(n.b);
      if (n.op === "add") return padd(a, b);
      if (n.op === "sub") return padd(a, b, qneg);
      if (n.op === "mul") return pmul(a, b);
      if (n.op === "div") {
        if (!jeKonst(b) || qzero(vrKonst(b))) throw Error("deljenje");
        return pmul(a, konst(qdiv(ENA, vrKonst(b))));
      }
      if (n.op === "pow") {
        if (!jeKonst(b)) throw Error("eksponent");
        const e = vrKonst(b);
        if (e[1] !== 1n || e[0] < 0n || e[0] > 4n) throw Error("eksponent");
        let r = konst(ENA);
        for (let k = 0n; k < e[0]; k++) r = pmul(r, a);
        return r;
      }
      throw Error("operacija");
    }
    default:
      throw Error("vozlišče");
  }
}
// »L = D« → L − D
function enacba(s) {
  const t = zetoni(String(s).replace(/·/g, "*"));
  const i = t.findIndex((z) => z.t === "op" && z.v === "=");
  if (i < 0 || t.some((z, j) => j !== i && z.t === "op" && ["=", "<", ">", "<=", ">=", ","].includes(z.v))) throw Error("enačba");
  return padd(poli(razcleni(t.slice(0, i), ["x", "y"])), poli(razcleni(t.slice(i + 1), ["x", "y"])), qneg);
}
function enakovredni(a, b) {
  if (!a.size || !b.size || a.size !== b.size) return false;
  const [k0] = a.keys();
  if (!b.has(k0)) return false;
  const c = qdiv(a.get(k0), b.get(k0));
  return [...a].every(([k, v]) => b.has(k) && qeq(v, qmul(c, b.get(k))));
}

// ---------- branje naloge ----------
const stevilo = (s) => {
  const v = vrednost(String(s).replace(/(\d),(\d)/g, "$1.$2"));
  if (v.size > 1 || (v.size === 1 && !v.has("1|0"))) throw Error("ni racionalno");
  return v.size ? v.get("1|0") : NIC;
};
// »S(1, 2)«, »S(1,2)«, »S(1,5; 2)«; podpičje loči in vejica je decimalna; brez podpičja loči vejica (natanko ena)
// celo število, decimalno ali ulomek, prebrano v celoti (»3 / 2« ali »3/2,5« ne)
const ST = String.raw`(-?\d+(?:[.,]\d+)?(?:\/\d+)?)(?![\d/]|[.,]\d|\s*\/)`;
const pozitivno = (q) => {
  if (qsign(q) <= 0) throw Error("dolžina ni pozitivna");
  return q;
};
function tocka(s, ime) {
  const m = new RegExp(`\\b${ime}\\s*\\(([^()]*)\\)`).exec(s);
  if (!m) return null;
  const deli = m[1].includes(";") ? m[1].split(";") : m[1].split(",");
  if (deli.length !== 2 || deli.some((d) => !d.trim())) throw Error("dvoumne koordinate");
  return deli.map((d) => stevilo(d.trim()));
}
const kvadrat = (q) => qmul(q, q);
// (x − p)² + (y − q)² − r²
const kroznica = ([p, q], r2) => padd(padd(pmul(lin("x", p), lin("x", p)), pmul(lin("y", q), lin("y", q))), konst(r2), qneg);
const lin = (v, c) => P(new Map([[v === "x" ? "1,0" : "0,1", ENA], ["0,0", qneg(c)]]));

export function primerjajStoznico(naloga, odgovor) {
  const s = String(naloga).replace(/−/g, "-");
  const o = String(odgovor).trim().replace(/[.!]+$/, "");
  if (/sredi[šs][čc]\w* in polmer/i.test(s)) {
    const m = /krožnic\w*\s+(.+?=\s*[^.]+?)(?=\.\s|\.?$)/i.exec(s);
    if (!m) throw Error("enačba");
    const E = enacba(m[1]);
    // a(x² + y²) + Dx + Ey + F
    const a = E.get("2,0");
    if (!a || !qeq(a, E.get("0,2") || NIC) || [...E.keys()].some((k) => !["2,0", "0,2", "1,0", "0,1", "0,0"].includes(k))) throw Error("ni krožnica");
    const p = qdiv(qneg(E.get("1,0") || NIC), qmul(Q(2n), a));
    const q = qdiv(qneg(E.get("0,1") || NIC), qmul(Q(2n), a));
    const r2 = qsub(qadd(kvadrat(p), kvadrat(q)), qdiv(E.get("0,0") || NIC, a));
    const imaS = (o.match(/\bS\s*\(/g) || []).length;
    const imaR = (o.match(/\br\s*=/g) || []).length;
    const zanika = /\b(?:ni|ne|nima|ampak|vendar|ali)\b|prazn/i.test(o);
    // r² = 0 je točka: o zapisu (»r = 0« ali »ni krožnica«) se knjige ne ujemajo, zato brez sodbe
    if (qzero(r2)) throw Error("izrojena krožnica");
    if (qsign(r2) < 0) {
      if (!imaS && !imaR && /^(?:to |enačba )?(?:ni (?:enačba )?krožnic[ae]|ne (?:predstavlja|opisuje) krožnice|krožnica ne obstaja|ne obstaja|prazna množica|∅)\.?$/i.test(o.trim()))
        return { izid: "enako", lean: LEAN_STOZNICE.kroznica };
      if (!zanika && imaS === 1 && imaR === 1) return { izid: "napaka", lean: LEAN_STOZNICE.kroznica };
      throw Error("odgovor o prazni krožnici");
    }
    // natanko eno središče in en polmer, brez zanikanja ali omahovanja
    if (zanika || imaS !== 1 || imaR !== 1) throw Error("odgovor");
    const S = tocka(o, "S");
    // polmer: vse, kar ostane po središču (»S(0, 0), r = 2,5« ali »r = 2,5; S(0, 0)«)
    const mr = /^r\s*=\s*(.+)$/.exec(o.replace(/\bS\s*\([^()]*\)/, "").replace(/^[\s,;]+|[\s,;.]+$/g, ""));
    if (!S || !mr) throw Error("odgovor");
    const okS = qeq(S[0], p) && qeq(S[1], q);
    const vr = vrednost(mr[1].replace(/(\d),(\d)/g, "$1.$2"));
    const pravR = vrednost(`sqrt(${r2[0]}/${r2[1]})`);
    const okR = enakaVrednost(vr, pravR);
    if (!okR && /\d[.,]\d/.test(mr[1])) throw Error("decimalni polmer");
    if (!okR) preveriZaokrozitev(vr, pravR);
    return { izid: okS && okR ? "enako" : "napaka", lean: LEAN_STOZNICE.kroznica };
  }
  let prava;
  let lean;
  if (/tangent/i.test(s) && /krožnic/i.test(s)) {
    const S = tocka(s, "S");
    const T = tocka(s, "T");
    const mr = new RegExp(`(?:\\br\\s*=|polmerom)\\s*(?:r\\s*=\\s*)?${ST}`).exec(s);
    if (!S || !T) throw Error("podatki");
    if (/polmer/.test(s) && !mr) throw Error("polmer");
    // T mora ležati na krožnici
    const r2 = mr ? kvadrat(pozitivno(stevilo(mr[1]))) : qadd(kvadrat(qsub(T[0], S[0])), kvadrat(qsub(T[1], S[1])));
    if (qzero(r2)) throw Error("izrojena krožnica");
    if (!qeq(qadd(kvadrat(qsub(T[0], S[0])), kvadrat(qsub(T[1], S[1]))), r2)) throw Error("T ni na krožnici");
    // (T − S)·(X − T) = 0
    const u = [qsub(T[0], S[0]), qsub(T[1], S[1])];
    prava = padd(padd(pmul(konst(u[0]), lin("x", T[0])), pmul(konst(u[1]), lin("y", T[1]))), new Map());
    lean = LEAN_STOZNICE.tangenta;
  } else if (/krožnic/i.test(s)) {
    const S = tocka(s, "S");
    if (!S) throw Error("središče");
    const mr = new RegExp(`(?:\\br\\s*=|polmerom)\\s*(?:r\\s*=\\s*)?${ST}`).exec(s.replace(/S\s*\([^)]*\)/, ""));
    const T = tocka(s, "T");
    if (mr && T) throw Error("podatki");
    if (/polmer/.test(s) && !mr) throw Error("polmer");
    const r2 = mr ? kvadrat(pozitivno(stevilo(mr[1]))) : T ? qadd(kvadrat(qsub(T[0], S[0])), kvadrat(qsub(T[1], S[1]))) : null;
    if (!r2 || qzero(r2)) throw Error("polmer");
    prava = kroznica(S, r2);
    lean = LEAN_STOZNICE.kroznica;
  } else if (/elips/i.test(s)) {
    const ma = new RegExp(`\\ba\\s*=\\s*${ST}`).exec(s);
    const mb = new RegExp(`\\bb\\s*=\\s*${ST}`).exec(s);
    if (!ma || !mb || /sredi[šs][čc]/i.test(s)) throw Error("podatki");
    const a2 = kvadrat(pozitivno(stevilo(ma[1])));
    const b2 = kvadrat(pozitivno(stevilo(mb[1])));
    // b²x² + a²y² − a²b²
    prava = P(new Map([["2,0", b2], ["0,2", a2], ["0,0", qneg(qmul(a2, b2))]]));
    lean = LEAN_STOZNICE.elipsa;
  } else throw Error("vprašanje");
  return { izid: enakovredni(enacba(o), prava) ? "enako" : "napaka", lean };
}
