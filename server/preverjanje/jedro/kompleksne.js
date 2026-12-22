// Kompleksne rešitve polinomskih enačb z realnimi (racionalnimi) koeficienti (katalog RIC 4.3.4 »Reševanje enačb z
// realnimi koeficienti«, »poišče tudi kompleksne rešitve enačbe«). Ničle: racionalne (izrek o racionalnih ničlah) in
// ničli ostanka stopnje <= 2 (kvadratna formula, tudi z negativno diskriminanto). Kompleksno število je par
// { re, im } števil oblike p + q√m. Ostanek višje stopnje brez racionalnih ničel: napaka (brez sodbe).
import { Q, NIC, ENA, qadd, qsub, qmul, qdiv, qneg, qzero, qsign, R, koren, sadd, ssub, smul, sdiv, sneg, sjeEnak } from "./stevila.js";
import { pocisti, konst, X, padd, psub, pmul, ppow, racionalniRazcep, stopnja } from "./polinomi.js";
import { zetoni, razcleni } from "./zapis.js";

export const LEAN_KOMPLEKSNE = Object.freeze(["num_029", "num_031", "fun_017"]);

// drevo → polinom v x (racionalni koeficienti)
function polinom(n, x) {
  switch (n.t) {
    case "num":
      return konst(n.q);
    case "var":
      if (n.ime !== x) throw Error("druga spremenljivka");
      return X;
    case "neg":
      return psub([], polinom(n.a, x));
    case "op": {
      const a = polinom(n.a, x);
      if (n.op === "pow") {
        const b = polinom(n.b, x);
        if (stopnja(b) > 0 || (b[0] || NIC)[1] !== 1n || (b[0] || NIC)[0] < 0n || (b[0] || NIC)[0] > 12n) throw Error("eksponent");
        return ppow(a, Number((b[0] || NIC)[0]));
      }
      const b = polinom(n.b, x);
      if (n.op === "add") return padd(a, b);
      if (n.op === "sub") return psub(a, b);
      if (n.op === "mul") return pmul(a, b);
      if (n.op === "div" && stopnja(b) === 0) return a.map((c) => qdiv(c, b[0]));
      throw Error("ni polinom");
    }
    default:
      throw Error("ni polinom");
  }
}

// ---------- kompleksna števila { re, im } ----------
const C = (re, im = R(NIC)) => ({ re, im });
const cadd = (a, b) => C(sadd(a.re, b.re), sadd(a.im, b.im));
const csub = (a, b) => C(ssub(a.re, b.re), ssub(a.im, b.im));
const cmul = (a, b) => C(ssub(smul(a.re, b.re), smul(a.im, b.im)), sadd(smul(a.re, b.im), smul(a.im, b.re)));
function cdiv(a, b) {
  const im = sadd(smul(b.re, b.re), smul(b.im, b.im));
  const k = C(b.re, sneg(b.im));
  const s = cmul(a, k);
  return C(sdiv(s.re, im), sdiv(s.im, im));
}
const cjeEnak = (a, b) => sjeEnak(a.re, b.re) && sjeEnak(a.im, b.im);

// vrednost konstantnega izraza z imaginarno enoto i
function vrednost(n) {
  switch (n.t) {
    case "num":
      return C(R(n.q));
    case "var":
      if (n.ime !== "i") throw Error("spremenljivka");
      return C(R(NIC), R(ENA));
    case "neg": {
      const a = vrednost(n.a);
      return C(sneg(a.re), sneg(a.im));
    }
    case "fn": {
      if (n.f !== "sqrt") throw Error("funkcija");
      const a = vrednost(n.args[0]);
      if (!qzero(a.im.p) || !qzero(a.im.q) || !qzero(a.re.q)) throw Error("koren");
      const r = a.re.p;
      return qsign(r) >= 0 ? C(koren(r)) : C(R(NIC), koren(qneg(r)));
    }
    case "op": {
      const a = vrednost(n.a);
      if (n.op === "pow") {
        const b = vrednost(n.b);
        if (!qzero(b.im.p) || !qzero(b.im.q) || !qzero(b.re.q) || b.re.p[1] !== 1n || b.re.p[0] < 0n || b.re.p[0] > 12n) throw Error("eksponent");
        let r = C(R(ENA));
        for (let k = 0n; k < b.re.p[0]; k++) r = cmul(r, a);
        return r;
      }
      const b = vrednost(n.b);
      return { add: cadd, sub: csub, mul: cmul, div: cdiv }[n.op](a, b);
    }
    default:
      throw Error("vozlišče");
  }
}

// Vse kompleksne ničle polinoma (brez ponovitev)
export function kompleksneNicle(p) {
  const { racionalne, ostanek } = racionalniRazcep(pocisti(p), { ohrani: true });
  const out = racionalne.map((r) => C(r));
  if (ostanek.length === 3) {
    const [c, b, a] = ostanek;
    const D = qsub(qmul(b, b), qmul(Q(4n), qmul(a, c)));
    const dva = R(qmul(Q(2n), a));
    const re = sdiv(R(qneg(b)), dva);
    if (qsign(D) >= 0) {
      const k = sdiv(koren(D), dva);
      out.push(C(sadd(re, k)), C(ssub(re, k)));
    } else {
      const k = sdiv(koren(qneg(D)), dva);
      out.push(C(re, k), C(re, sneg(k)));
    }
  } else if (ostanek.length === 2) out.push(C(R(qdiv(qneg(ostanek[0]), ostanek[1]))));
  else if (ostanek.length === 5 && qzero(ostanek[1]) && qzero(ostanek[3])) {
    // bikvadratna: a·t² + b·t + c, t = x², t racionalen (sicer gnezdeni koreni: brez sodbe)
    const [c, , b, , a] = ostanek;
    const D = qsub(qmul(b, b), qmul(Q(4n), qmul(a, c)));
    if (qsign(D) < 0) throw Error("bikvadratna s kompleksnim t");
    const k = koren(D);
    if (!qzero(k.q)) throw Error("bikvadratna z iracionalnim t");
    for (const t of [qdiv(qadd(qneg(b), k.p), qmul(Q(2n), a)), qdiv(qsub(qneg(b), k.p), qmul(Q(2n), a))]) {
      if (qsign(t) >= 0) out.push(C(koren(t)), C(sneg(koren(t))));
      else out.push(C(R(NIC), koren(qneg(t))), C(R(NIC), sneg(koren(qneg(t)))));
    }
  } else if (ostanek.length > 3) throw Error("ostanek višje stopnje");
  const urejene = [];
  for (const z of out) if (!urejene.some((y) => cjeEnak(z, y))) urejene.push(z);
  return urejene;
}

// Odgovor »x = 1 + 2i ali x = 1 - 2i«, »x₁ = …, x₂ = …«, »x = 1 ± 2i«
export function odgovorKompleksno(claim, x = "x") {
  const deli = String(claim).trim().replace(/[.!]+$/, "").split(/\s*[,;]\s*|\s+ali\s+|\s+in\s+/);
  const vrednosti = [];
  const glava = new RegExp(`^${x}(?:_?\\d|[₁₂₃₄₅₆])?\\s*=\\s*`);
  for (const d of deli) {
    if (!glava.test(d)) throw Error("odgovor");
    const t = d.replace(glava, "");
    const pm = t.split("±");
    if (pm.length > 2) throw Error("±");
    // ± velja za člen tik za njim: »(-1 ± i√3)/2« je (-1 + i√3)/2 in (-1 - i√3)/2, »±2i - 1« je 2i - 1 in -2i - 1
    const izrazi = pm.length === 2 ? [`${pm[0]}+${pm[1]}`, `${pm[0]}-${pm[1]}`] : [t];
    for (const s of izrazi) vrednosti.push(vrednost(razcleni(zetoni(s), ["i"])));
  }
  if (!vrednosti.length || vrednosti.length > 12) throw Error("odgovor");
  return vrednosti;
}

// { izid: enako | manjka | odvec | oboje, manjka: n, dodatne: n, lean }
export function primerjajKompleksno(naloga, claim, x = "x") {
  const t = zetoni(naloga);
  const i = t.findIndex((z) => z.t === "op" && z.v === "=");
  if (i < 0 || t.some((z, j) => j !== i && z.t === "op" && ["=", "<", ">", "<=", ">=", ","].includes(z.v))) throw Error("enačba");
  const p = psub(polinom(razcleni(t.slice(0, i), [x]), x), polinom(razcleni(t.slice(i + 1), [x]), x));
  if (stopnja(p) < 1) throw Error("ni enačba");
  const prave = kompleksneNicle(p);
  const trdi = odgovorKompleksno(claim, x);
  const dodatne = trdi.filter((z) => !prave.some((y) => cjeEnak(z, y))).length;
  const manjka = prave.filter((y) => !trdi.some((z) => cjeEnak(z, y))).length;
  const izid = manjka && dodatne ? "oboje" : manjka ? "manjka" : dodatne ? "odvec" : "enako";
  return { izid, manjka, dodatne, lean: LEAN_KOMPLEKSNE };
}
