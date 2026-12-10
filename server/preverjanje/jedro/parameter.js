// Linearne enačbe s parametrom (katalog RIC 4.4 »Linearna enačba s parametrom«, »obravnava linearne enačbe s
// parametrom«). Enačba v x je linearna, koeficienti so racionalne funkcije parametra a: A(a)·x = B(a).
// Splošna rešitev x = B/A velja, kjer je A(a) ≠ 0 in so definirani imenovalci; pri ničlah A je »ni rešitve«
// (B ≠ 0) ali »vsak x« (B = 0). Odgovor: deli, ločeni s podpičjem, npr.
//   »za a ≠ 2: x = 3/(a - 2); za a = 2 ni rešitve«   ali   »x = 3/(a - 2), za a = 2 ni rešitve«.
// Zunaj te oblike (nelinearno v x, izjeme pri neracionalnih a, nejasen odgovor): napaka (brez sodbe).
import { Q, NIC, ENA, qzero, qeq, qstr, R, ssign, sjeEnak } from "./stevila.js";
import { X, konst, rf, rfadd, rfsub, rfmul, rfdiv, rfneg, rfpow, rfvred, nicle, stopnja, pmul, psub } from "./polinomi.js";
import { zetoni, razcleni } from "./zapis.js";

export const LEAN_PARAMETER = Object.freeze(["alg_014", "alg_015"]);

// drevo → { k: rf(a), c: rf(a) } (k·x + c), koeficienti racionalne funkcije parametra
function lin(n, x, p) {
  const kon = (f) => ({ k: rf([]), c: f });
  switch (n.t) {
    case "num":
      return kon(rf(konst(n.q)));
    case "var":
      if (n.ime === x) return { k: rf(konst(ENA)), c: rf([]) };
      if (n.ime === p) return kon(rf(X));
      throw Error("ime");
    case "neg": {
      const a = lin(n.a, x, p);
      return { k: rfneg(a.k), c: rfneg(a.c) };
    }
    case "op": {
      const a = lin(n.a, x, p);
      const b = lin(n.b, x, p);
      const brezX = (t) => !t.k.n.length;
      if (n.op === "add") return { k: rfadd(a.k, b.k), c: rfadd(a.c, b.c) };
      if (n.op === "sub") return { k: rfsub(a.k, b.k), c: rfsub(a.c, b.c) };
      if (n.op === "mul") {
        if (brezX(a)) return { k: rfmul(a.c, b.k), c: rfmul(a.c, b.c) };
        if (brezX(b)) return { k: rfmul(b.c, a.k), c: rfmul(b.c, a.c) };
        throw Error("nelinearno v x");
      }
      if (n.op === "div") {
        if (!brezX(b) || !b.c.n.length) throw Error("deljenje");
        return { k: rfdiv(a.k, b.c), c: rfdiv(a.c, b.c) };
      }
      if (n.op === "pow") {
        if (!brezX(a) || !brezX(b) || stopnja(b.c.n) > 0 || stopnja(b.c.d) !== 0) throw Error("eksponent");
        const e = b.c.n.length ? b.c.n[0] : NIC;
        if (e[1] !== 1n || e[0] < 0n || e[0] > 12n || !qeq(b.c.d[0], ENA)) throw Error("eksponent");
        return kon(rfpow(a.c, Number(e[0])));
      }
      throw Error("operacija");
    }
    default:
      throw Error("vozlišče");
  }
}
// imenovalci v drevesu (vrednosti a, kjer zapis ni definiran)
function imenovalci(n, x, p, out = []) {
  if (!n || typeof n !== "object") return out;
  if (n.t === "op" && n.op === "div") out.push(lin(n.b, x, p).c);
  for (const k of ["a", "b"]) imenovalci(n[k], x, p, out);
  return out;
}
const enakeRf = (u, v) => !psub(pmul(u.n, v.d), pmul(v.n, u.d)).length;

// »ax«, »xa« → »a x« (samo dvočrkovna beseda iz parametra in neznanke)
const razmakni = (s, x, p) => String(s).replace(new RegExp(`\\b(${p}${x}|${x}${p})\\b`, "g"), (m) => `${m[0]} ${m[1]}`);

function resiParameter(naloga, x, p) {
  const t = zetoni(razmakni(naloga, x, p));
  const i = t.findIndex((z) => z.t === "op" && z.v === "=");
  if (i < 0 || t.some((z, j) => j !== i && z.t === "op" && ["=", "<", ">", "<=", ">=", ","].includes(z.v))) throw Error("enačba");
  const L = razcleni(t.slice(0, i), [x, p]);
  const D = razcleni(t.slice(i + 1), [x, p]);
  const f = { k: rfsub(lin(L, x, p).k, lin(D, x, p).k), c: rfsub(lin(L, x, p).c, lin(D, x, p).c) };
  if (!f.k.n.length) throw Error("ni neznanke");
  // A·x + C = 0 → x = −C/A; izjeme: ničle A (števec), poli koeficientov in imenovalcev naloge
  const izjeme = [];
  const dodaj = (v) => !izjeme.some((y) => sjeEnak(y, v)) && izjeme.push(v);
  for (const v of nicle(f.k.n)) dodaj(v);
  const imenNaloge = [...imenovalci(L, x, p), ...imenovalci(D, x, p)];
  for (const u of [f.k, f.c, ...imenNaloge]) if (stopnja(u.d) >= 1) for (const v of nicle(u.d)) dodaj(v);
  for (const u of imenNaloge) if (stopnja(u.n) >= 1) for (const v of nicle(u.n)) dodaj(v);
  if (izjeme.some((v) => !qzero(v.q))) throw Error("iracionalna izjema");
  const imen = imenNaloge;
  const nedef = (v) =>
    imen.some((u) => {
      const w = rfvred(u, v);
      return w === null || ssign(w) === 0;
    }) || [f.k, f.c].some((u) => rfvred(u, v) === null);
  const primeri = izjeme.map((v) => {
    if (nedef(v)) return { a: v.p, vrsta: "nedefinirano" };
    const A = rfvred(f.k, v);
    const Cc = rfvred(f.c, v);
    if (qzero(A.p) && qzero(A.q)) return { a: v.p, vrsta: qzero(Cc.p) && qzero(Cc.q) ? "vsak" : "nobena" };
    return { a: v.p, vrsta: "ena", x: rfvred(rfdiv(rfneg(f.c), f.k), v) };
  });
  return { splosna: rfdiv(rfneg(f.c), f.k), primeri };
}

// odgovor → { splosna: rf | null, primeri: Map(a → "nobena" | "vsak" | "nedefinirano" | rf) }
function odgovor(claim, x, p) {
  const deli = razmakni(claim, x, p).trim().replace(/[.!]+$/, "").split(/\s*;\s*|\s*,\s*(?=za\b|če\b)/);
  let splosna = null;
  const primeri = new Map();
  const razen = [];
  const vrednostA = (s) => {
    const l = lin(razcleni(zetoni(s), [x, p]), x, p);
    if (l.k.n.length || l.c.n.length > 1 || stopnja(l.c.n) > 0 || stopnja(l.c.d) > 0) throw Error("vrednost");
    return rfvred(l.c, R(NIC)).p;
  };
  const izrazX = (s) => {
    const m = new RegExp(`^${x}\\s*=\\s*(.+)$`).exec(s.trim());
    if (!m) return null;
    const l = lin(razcleni(zetoni(m[1]), [x, p]), x, p);
    if (l.k.n.length) throw Error("x v rešitvi");
    return l.c;
  };
  for (const d0 of deli) {
    const d = d0.trim();
    const pogoj = new RegExp(`^(?:za|če(?: je)?)\\s+${p}\\s*(=|≠|!=)\\s*([^:,]+?)\\s*[:,]?\\s+(.+)$`).exec(d);
    if (!pogoj) {
      const e = izrazX(d);
      if (!e || splosna) throw Error("odgovor");
      splosna = e;
      continue;
    }
    const [, rel, vr, ostalo] = pogoj;
    const v = vrednostA(vr);
    if (rel === "=") {
      const k = qstr(v);
      if (primeri.has(k)) throw Error("dvakrat");
      if (/^(?:ni rešitve|nima rešitve|enačba nima rešitve|∅)$/i.test(ostalo)) primeri.set(k, "nobena");
      else if (/^(?:vsak x|vsako število|x je poljuben|neskončno rešitev|vsa realna števila|x ∈ ℝ)$/i.test(ostalo)) primeri.set(k, "vsak");
      else if (/^(?:enačba ni definirana|ni definirana|nima smisla)$/i.test(ostalo)) primeri.set(k, "nedefinirano");
      else {
        const e = izrazX(ostalo);
        if (!e) throw Error("odgovor");
        primeri.set(k, e);
      }
    } else {
      // »za a ≠ v: x = …« je splošna rešitev; izjemo v pove posebej
      const e = izrazX(ostalo);
      if (!e || splosna) throw Error("odgovor");
      splosna = e;
      razen.push(v);
    }
  }
  return { splosna, primeri, razen };
}

// { izid: enako | manjka | oboje, razlog, lean }
export function primerjajParameter(naloga, claim, x = "x", p = "a") {
  const r = resiParameter(naloga, x, p);
  const o = odgovor(claim, x, p);
  const lean = LEAN_PARAMETER;
  if (!o.splosna) throw Error("ni splošne rešitve");
  if (!enakeRf(o.splosna, r.splosna)) return { izid: "oboje", razlog: "splošna rešitev ne drži", lean };
  // zapis splošne rešitve mora biti definiran povsod razen v izjemah (npr. 0/a pri a = 0 ni enako 0)
  const luknje = stopnja(o.splosna.d) >= 1 ? nicle(o.splosna.d) : [];
  const izven = luknje.filter((v) => !r.primeri.some((q) => qzero(v.q) && qeq(q.a, v.p)));
  if (izven.length && !o.primeri.size) return { izid: "manjka", razlog: "splošna rešitev ni definirana za vse vrednosti parametra", lean };
  if (izven.length) return { izid: "oboje", razlog: "splošna rešitev ni definirana za vse vrednosti parametra", lean };
  // »za a ≠ v«: v mora biti prava izjema, sicer brez sodbe (zapis pogoja ne znamo zanesljivo oceniti)
  if (o.razen.some((v) => !r.primeri.some((q) => qeq(q.a, v)))) throw Error("pogoj ≠ ni izjema");
  // poseben primer v odgovoru, ki ni izjema: če je vrednost prava (enaka splošni rešitvi), je odveč, a pravilen
  for (const [k, v] of o.primeri) {
    if (r.primeri.some((q) => qstr(q.a) === k)) continue;
    if (typeof v !== "object") return { izid: "oboje", razlog: `${p} = ${k} ni posebna vrednost`, lean };
    const [st, im = "1"] = k.split("/");
    const a0 = Q(BigInt(st), BigInt(im));
    const prava = rfvred(r.splosna, R(a0));
    if (!prava || !sjeEnak(rfvred(v, R(a0)), prava)) return { izid: "oboje", razlog: `primer ${p} = ${k} ne drži`, lean };
  }
  const manjkajo = [];
  let nedefManjka = false;
  for (const q of r.primeri) {
    const v = o.primeri.get(qstr(q.a));
    // »za a ≠ 0: x = 2a« pri x/a = 2: izjema, kjer enačba ni definirana, je že izključena
    if (v === undefined && q.vrsta === "nedefinirano" && o.razen.some((w) => qeq(w, q.a))) continue;
    if (v === undefined) {
      if (q.vrsta !== "nedefinirano") manjkajo.push(`${p} = ${qstr(q.a)}`);
      else nedefManjka = true;
      continue;
    }
    // »ni rešitve« namesto »enačba ni definirana« (in obratno) je stvar dogovora: brez sodbe
    if ([v, q.vrsta].includes("nedefinirano") && [v, q.vrsta].includes("nobena") && v !== q.vrsta) throw Error("ni definirana / ni rešitve");
    const prav = q.vrsta === "ena" ? typeof v === "object" && sjeEnak(rfvred(v, R(q.a)), q.x) : v === q.vrsta;
    if (!prav) return { izid: "oboje", razlog: `primer ${p} = ${qstr(q.a)} ne drži`, lean };
  }
  // izrecna izključitev vrednosti, kjer enačba ni definirana (x/a = 2 → »x = 2a«), je stvar dogovora: brez sodbe
  if (!manjkajo.length && nedefManjka) throw Error("izključitev nedefinirane vrednosti ni zapisana");
  return manjkajo.length ? { izid: "manjka", razlog: `manjka obravnava: ${manjkajo.join(", ")}`, lean } : { izid: "enako", lean };
}
