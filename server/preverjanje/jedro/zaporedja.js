// Aritmetično in geometrijsko zaporedje (katalog RIC 4.12): iz besedila prebere vrsto zaporedja, podatke (a1, d, q,
// znani členi »a_3 = 7«) in vprašanje (n-ti člen, vsota prvih n členov, splošni člen, d, q, a1, vsota vrste).
// Splošni člen v odgovoru je izraz v n; enakost je dokazana, ko je odgovor po obliki polinom stopnje <= D (preverimo
// v D + 2 točkah) ali A·B^n (preverimo v dveh točkah): obe obliki sta s toliko vrednostmi enolično določeni.
import { Q, NIC, ENA, qadd, qsub, qmul, qdiv, qzero, qeq, qsign, qpowInt, qroot } from "./stevila.js";
import { vrednost, enakaVrednost } from "./vrednosti.js";
import { zetoni, razcleni } from "./zapis.js";

export const LEAN_ZAPOREDJA = Object.freeze({ aritmeticno: ["seq_001"], geometrijsko: ["seq_003"], vrsta: ["seq_006"] });

const q = (s) => {
  const v = vrednost(String(s).replace(/(\d),(\d)/g, "$1.$2"));
  if (v.size > 1 || (v.size === 1 && !v.has("1|0"))) throw Error("ni racionalno");
  return v.size ? v.get("1|0") : NIC;
};
const kot = (x) => vrednost(`${x[0]}/${x[1]}`);

function podatki(naloga) {
  const s = String(naloga);
  const vrsta = /aritmeti/i.test(s) ? "aritmeticno" : /geometrij/i.test(s) ? "geometrijsko" : null;
  if (!vrsta || (/aritmeti/i.test(s) && /geometrij/i.test(s))) throw Error("vrsta");
  const clen = new Map(); // indeks → vrednost
  let d = null;
  let k = null;
  for (const m of s.matchAll(/\ba_?\{?(\d+)\}?\s*=\s*(-?\s*\d+(?:[.,]\d+)?(?:\s*\/\s*\d+)?)/g)) {
    const i = BigInt(m[1]);
    if (clen.has(i)) throw Error("člen dvakrat");
    clen.set(i, q(m[2].replace(/\s/g, "")));
  }
  const md = /\bd\s*=\s*(-?\s*\d+(?:[.,]\d+)?(?:\s*\/\s*\d+)?)/.exec(s);
  if (md) d = q(md[1].replace(/\s/g, ""));
  const mq = /\bq\s*=\s*(-?\s*\d+(?:[.,]\d+)?(?:\s*\/\s*\d+)?)/.exec(s);
  if (mq) k = q(mq[1].replace(/\s/g, ""));
  if (vrsta === "aritmeticno") {
    if (k) throw Error("q pri aritmetičnem");
    if (d === null) {
      if (clen.size !== 2) throw Error("podatki");
      const [[i, ai], [j, aj]] = [...clen];
      d = qdiv(qsub(aj, ai), Q(j - i));
    }
    const [[i, ai]] = clen.size ? [...clen] : [[null]];
    if (i === null) throw Error("podatki");
    const a1 = qsub(ai, qmul(Q(i - 1n), d));
    for (const [j, aj] of clen) if (!qeq(aj, qadd(a1, qmul(Q(j - 1n), d)))) throw Error("protislovni podatki");
    return { vrsta, a1, d };
  }
  if (d) throw Error("d pri geometrijskem");
  if (k === null) {
    if (clen.size !== 2) throw Error("podatki");
    const [[i, ai], [j, aj]] = [...clen].sort((x, y) => (x[0] < y[0] ? -1 : 1));
    if (qzero(ai)) throw Error("ničelni člen");
    const r = qdiv(aj, ai);
    const e = j - i;
    // q^e = r: pri sodem e sta dve rešitvi (±): brez sodbe, razen ko naloga pove, da je q pozitiven
    const kor = qroot(r, e);
    if (!kor) throw Error("q ni racionalen");
    if (e % 2n === 0n && !/q\s*>\s*0|pozitiv/i.test(s)) throw Error("dva q");
    k = e % 2n === 0n ? (qsign(kor) < 0 ? [-kor[0], kor[1]] : kor) : kor;
  }
  if (qzero(k)) throw Error("q = 0");
  const [[i, ai]] = clen.size ? [...clen] : [[null]];
  if (i === null) throw Error("podatki");
  const a1 = qdiv(ai, qpowInt(k, i - 1n));
  for (const [j, aj] of clen) if (!qeq(aj, qmul(a1, qpowInt(k, j - 1n)))) throw Error("protislovni podatki");
  return { vrsta, a1, q: k };
}

const clenN = (z, n) => (z.vrsta === "aritmeticno" ? qadd(z.a1, qmul(Q(n - 1n), z.d)) : qmul(z.a1, qpowInt(z.q, n - 1n)));
function vsotaN(z, n) {
  if (z.vrsta === "aritmeticno") return qmul(qdiv(Q(n), Q(2n)), qadd(qmul(Q(2n), z.a1), qmul(Q(n - 1n), z.d)));
  if (qeq(z.q, ENA)) return qmul(Q(n), z.a1);
  return qdiv(qmul(z.a1, qsub(qpowInt(z.q, n), ENA)), qsub(z.q, ENA));
}

// oblika izraza v n: { stopnja } za polinom, { eksponentna: true } za A·B^n, sicer null
function oblika(n) {
  const imaN = (m) => m && typeof m === "object" && (m.t === "var" || ["a", "b"].some((k) => imaN(m[k])) || (m.args || []).some(imaN));
  const pol = (m) => {
    if (!imaN(m)) return 0;
    if (m.t === "var") return 1;
    if (m.t === "neg") return pol(m.a);
    if (m.t !== "op") return null;
    const a = pol(m.a);
    const b = pol(m.b);
    if (a === null || b === null) return null;
    if (m.op === "add" || m.op === "sub") return Math.max(a, b);
    if (m.op === "mul") return a + b;
    if (m.op === "div") return b === 0 ? a : null;
    if (m.op === "pow" && b === 0 && m.b.t === "num" && m.b.q[1] === 1n && m.b.q[0] >= 0n && m.b.q[0] <= 6n) return a * Number(m.b.q[0]);
    return null;
  };
  const eksp = (m) => {
    if (!imaN(m)) return true;
    if (m.t === "neg") return eksp(m.a);
    if (m.t !== "op") return false;
    if (m.op === "mul" || m.op === "div") return eksp(m.a) && eksp(m.b);
    if (m.op === "pow") return !imaN(m.a) && pol(m.b) !== null && pol(m.b) <= 1;
    return false;
  };
  const p = pol(n);
  if (p !== null) return { stopnja: p };
  if (eksp(n)) return { eksponentna: true };
  return null;
}
const vTocki = (izraz, n) => vrednost(izraz.replace(/(?<![A-Za-z])n(?![A-Za-z])/g, `(${n})`));

function vprasanje(s) {
  const V = [
    ["splosni", /splo[šs]n\w* [čc]len/i],
    ["vrsta", /vsot\w* (?:geometrijske )?vrste|vsot\w* vseh [čc]lenov/i],
    ["vsota", /vsot\w* prvih\s+(\d+)|\bs_?\{?(\d+)\}?\b(?!\s*=)/i],
    ["clen", /(\d+)\.\s*[čc]len|izra[čc]unaj\w*\s+a_?\{?(\d+)\}?|\ba_?\{?(\d+)\}?\s*(?:=\s*)?\?/i],
    ["d", /diferenc/i],
    ["q", /kvocient|koli[čc]nik/i],
  ];
  const najdeni = V.map(([k, re]) => [k, re.exec(s)]).filter(([, m]) => m);
  if (najdeni.length !== 1) throw Error("vprašanje");
  const [[k, m]] = najdeni;
  const n = m.slice(1).find(Boolean);
  return { k, n: n ? BigInt(n) : null };
}

export function primerjajZaporedje(naloga, odgovor) {
  const z = podatki(naloga);
  const v = vprasanje(String(naloga));
  const lean = LEAN_ZAPOREDJA[v.k === "vrsta" ? "vrsta" : z.vrsta];
  // oznaka v odgovoru mora ustrezati vprašanju (»a9 = 21« za a10 ni odgovor)
  const oz = /^\s*([a-zA-Z])_?\{?(\w*)\}?\s*=/.exec(String(odgovor));
  if (oz) {
    const [, crka, ind] = oz;
    const ok =
      (v.k === "clen" && crka === "a" && ind === String(v.n)) ||
      (v.k === "vsota" && /^[sS]$/.test(crka) && ind === String(v.n)) ||
      (v.k === "splosni" && crka === "a" && ind === "n") ||
      (v.k === "vrsta" && /^[sS]$/.test(crka) && ind === "") ||
      ((v.k === "d" || v.k === "q") && crka === v.k && ind === "");
    if (!ok) throw Error("oznaka ne ustreza vprašanju");
  }
  const o = String(odgovor).trim().replace(/[.!]+$/, "").replace(/^[a-zA-Z](?:_?\{?\w+\}?)?\s*=\s*/, "");
  const decimalen = /\d[.,]\d/.test(o);
  const sodba = (prava) => {
    // »3·2^5-1« za a5: učenec pogosto misli 2^(5-1); brez sodbe
    if (/\^\s*[\w.]+\s*[-+]\s*\d/.test(o)) throw Error("dvoumen eksponent");
    if (enakaVrednost(vrednost(o.replace(/(\d),(\d)/g, "$1.$2")), kot(prava))) return { izid: "enako", lean };
    if (decimalen) throw Error("decimalni odgovor: morda zaokrožitev");
    return { izid: "napaka", lean };
  };
  switch (v.k) {
    case "clen":
      if (!v.n || v.n > 400n) throw Error("indeks");
      return sodba(clenN(z, v.n));
    case "vsota":
      if (!v.n || v.n > 400n) throw Error("indeks");
      return sodba(vsotaN(z, v.n));
    case "d":
      if (z.vrsta !== "aritmeticno") throw Error("vprašanje");
      return sodba(z.d);
    case "q":
      if (z.vrsta !== "geometrijsko") throw Error("vprašanje");
      return sodba(z.q);
    case "vrsta": {
      if (z.vrsta !== "geometrijsko") throw Error("vprašanje");
      const absq = qsign(z.q) < 0 ? [-z.q[0], z.q[1]] : z.q;
      if (qsign(qsub(absq, ENA)) >= 0) {
        // samo jasen odgovor brez števil šteje; številka je napaka; vse drugo (»vrsta ne konvergira«, »∞«, »… ali 8«) brez sodbe
        if (/^(?:vsota |vrsta )?(?:ne obstaja|divergira|ni končna)\.?$/i.test(o.trim())) return { izid: "enako", lean };
        if (/^[-+\d\s.,/]+$/.test(o.trim())) return { izid: "napaka", lean };
        throw Error("odgovor o divergenci");
      }
      return sodba(qdiv(z.a1, qsub(ENA, z.q)));
    }
    case "splosni": {
      const ob = oblika(razcleni(zetoni(o), ["n"]));
      if (!ob) throw Error("oblika");
      // Pravi člen je a + b·n ali A·q^n. Polinom stopnje D, ki se z njim ujema v D + 2 zaporednih točkah, je enak
      // (končne diference reda D + 1), izraz A·B^n pa v treh (ujemanje s c + b·n zahteva b = 0 in B = 1).
      const tocke = ob.stopnja !== undefined ? Math.max(ob.stopnja, 1) + 2 : 3;
      for (let n = 1n; n <= BigInt(tocke); n++) if (!enakaVrednost(vTocki(o, n), kot(clenN(z, n)))) return { izid: "napaka", lean };
      return { izid: "enako", lean };
    }
    default:
      throw Error("vprašanje");
  }
}
