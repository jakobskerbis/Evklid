// Točne vrednosti številskih izrazov (katalog RIC 4.15 kombinatorika, 4.16 verjetnost, 4.7 liki in telesa, 4.9, 4.8):
// vsota členov q·√m·π^k (q racionalen, m kvadratno prost, k celo). Podpira + − · / ^, oklepaje, n!, C(n, k) in
// binom(n, k) (kombinacije), V(n, k) (variacije), P(n) (permutacije), sqrt/√, π, decimalna vejica ali pika.
// Deljenje samo z enočlenskim izrazom; vse drugo (gnezdeni koreni, velika števila, nejasen zapis): napaka (brez sodbe).
import { Q, NIC, ENA, qadd, qmul, qdiv, qneg, qzero, qeq, qpowInt, gcd } from "./stevila.js";
import { stevilo } from "./zapis.js";

export const LEAN_VREDNOSTI = Object.freeze({
  kombinatorika: ["com_001", "com_009"],
  verjetnost: ["pro_002"],
  splosno: ["num_024"],
});
const MEJA_N = 400n; // n! in C(n, k) do n = 400
const MAX_CLENOV = 16;
// števci in imenovalci največ 4096 bitov (400! ima ~2900): dolge verige potenc in fakultet (»((400!)^64)^64«) takoj odpovejo
const MEJA_BITOV = 4096;
const bitov = (n) => (n < 0n ? -n : n).toString(16).length * 4;
function preveriBite(map) {
  for (const q of map.values()) if (bitov(q[0]) > MEJA_BITOV || bitov(q[1]) > MEJA_BITOV) throw Error("prevelika števila");
  return map;
}

// ---------- vrednost: Map(ključ »m|k« → Q) ----------
const kljuc = (m, k) => `${m}|${k}`;
const iz = (q, m = 1n, k = 0) => (qzero(q) ? new Map() : new Map([[kljuc(m, k), q]]));
const razbij = (key) => {
  const [m, k] = key.split("|");
  return [BigInt(m), Number(k)];
};
function sestej(a, b, f = (q) => q) {
  const r = new Map(a);
  for (const [key, q] of b) {
    const v = qadd(r.get(key) || NIC, f(q));
    if (qzero(v)) r.delete(key);
    else r.set(key, v);
  }
  if (r.size > MAX_CLENOV) throw Error("preveč členov");
  return r;
}
const kvPomnilnik = new Map();
function kvProsto(n) {
  // do 10^8: poskusno deljenje do 10^4, tudi ob mnogo korenih v odgovoru hitro
  if (n > 10n ** 8n) throw Error("prevelik koren");
  if (kvPomnilnik.has(n)) return kvPomnilnik.get(n);
  if (kvPomnilnik.size > 5000) kvPomnilnik.clear();
  const r = kvProstoRacunaj(n);
  kvPomnilnik.set(n, r);
  return r;
}
function kvProstoRacunaj(n) {
  let s = 1n;
  let m = n;
  for (let f = 2n; f * f <= m; f++)
    while (m % (f * f) === 0n) {
      m /= f * f;
      s *= f;
    }
  return [s, m];
}
function zmnozi(a, b) {
  let r = new Map();
  for (const [ka, qa] of a)
    for (const [kb, qb] of b) {
      const [ma, pa] = razbij(ka);
      const [mb, pb] = razbij(kb);
      const g = gcd(ma, mb);
      // √ma·√mb = g·√(ma·mb/g²)
      const [s, m] = kvProsto((ma / g) * (mb / g));
      r = sestej(r, iz(qmul(qmul(qa, qb), Q(g * s)), m, pa + pb));
    }
  return preveriBite(r);
}
function deli(a, b) {
  if (b.size !== 1) throw Error("deljenje z veččlenskim izrazom");
  const [[kb, qb]] = [...b];
  const [mb, pb] = razbij(kb);
  // 1/(q√m π^k) = √m / (q·m) · π^(−k)
  return zmnozi(a, iz(qdiv(ENA, qmul(qb, Q(mb))), mb, -pb));
}
const jeRacionalno = (a) => a.size === 0 || (a.size === 1 && a.has(kljuc(1n, 0)));
const racionalno = (a) => (a.size === 0 ? NIC : a.get(kljuc(1n, 0)));
function celo(a, ime) {
  if (!jeRacionalno(a)) throw Error(ime);
  const q = racionalno(a);
  if (q[1] !== 1n) throw Error(ime);
  return q[0];
}
export const enakaVrednost = (a, b) => a.size === b.size && [...a].every(([k, q]) => b.has(k) && qeq(b.get(k), q));
// približek vrednosti (samo za odločitev »morda zaokroženo«)
const priblizek = (v) => [...v].reduce((s, [k, q]) => {
  const [m, e] = k.split("|").map(Number);
  return s + (Number(q[0]) / Number(q[1])) * Math.sqrt(m) * Math.PI ** e;
}, 0);
// koeficient vrednosti q·π (drugače null)
const obPi = (v) => (v.size === 1 && v.has("1|1") ? v.get("1|1") : null);
/** Racionalen odgovor blizu iracionalne prave vrednosti (»113« za 36π, »14« za 10√2) ali celo število pred π blizu necelega
 * (»1333π« za 4000π/3, »6π« za 6,25π) je morda zaokrožen: brez sodbe. */
export function preveriZaokrozitev(odgovor, prava) {
  const [qo, qp] = [obPi(odgovor), obPi(prava)];
  if (qo && qp && qo[1] === 1n && qp[1] !== 1n) return blizu(Number(qo[0]), Number(qp[0]) / Number(qp[1]));
  if (![...prava.keys()].some((k) => k !== "1|0") || ![...odgovor.keys()].every((k) => k === "1|0")) return;
  blizu(priblizek(odgovor), priblizek(prava));
}
function blizu(o, p) {
  if (!Number.isFinite(p) || !Number.isFinite(o) || Math.abs(o - p) <= 0.01 * Math.abs(p) + 0.5) throw Error("morda zaokrožen odgovor");
  // »310« ali »300« za 100π: zaokroženo na dve ali eno veljavno mesto (zadnja neničelna števka določa natančnost)
  if (Number.isInteger(o) && o !== 0) {
    let mesto = 1;
    while (o % (mesto * 10) === 0) mesto *= 10;
    if (Math.abs(o - p) <= mesto / 2) throw Error("morda zaokrožen odgovor");
  }
}
// poenostavljena vrednost: »15/128«, »2√3«, »√2/2«, »36π«, »3 + 2√2«, »0,25«; koren brez kvadratnega faktorja, okrajšan ulomek
const CLEN_V = String.raw`(?:\d+(?:[.,]\d+)?)?(?:√\d+|π)?(?:/\d+)?`;
function poenostavljeno(s) {
  const t = s.replace(/\s+/g, "");
  if (!new RegExp(`^-?${CLEN_V}(?:[+-]${CLEN_V})?$`).test(t) || /[+-]$|^-?$|[+-][+-]/.test(t)) return false;
  const cleni = t.replace(/^-/, "").split(/[+-]/);
  // vsota dveh racionalnih (»1/3 + 1/2«) ali dveh členov z istim korenom ali π (»√2 + √2«) ni poenostavljena
  const del = (c) => (/√\d+|π/.exec(c) || [""])[0];
  if (cleni.length === 2 && del(cleni[0]) === del(cleni[1])) return false;
  for (const c of cleni) {
    const m = /^(\d+(?:[.,]\d+)?)?(√(\d+)|π)?(?:\/(\d+))?$/.exec(c);
    if (!m) return false;
    const [, k, , pod, im] = m;
    if (k && (/^0\d/.test(k) || (/^0+(?:[.,]0+)?$/.test(k) && (cleni.length === 2 || m[2] || im)))) return false; // »+ 0«, »0√2«, »007«
    if (im === "1" || pod === "1" || pod === "0" || (k === "1" && m[2])) return false; // »/1«, »√1«, »1√2«
    if (im && k && /[.,]/.test(k)) return false; // »0,5/2«
    if (im && k && gcd(BigInt(k), BigInt(im)) !== 1n) return false; // »2√3/4«, »4π/2«
  }
  for (const m of t.matchAll(/√(\d+)/g)) if (kvProsto(BigInt(m[1]))[0] !== 1n) return false;
  for (const m of t.matchAll(/(?<![\d.,√])(\d+)\/(\d+)/g)) if (gcd(BigInt(m[1]), BigInt(m[2])) !== 1n) return false;
  return true;
}

// ---------- kombinatorika ----------
function fakulteta(n) {
  if (n < 0n || n > MEJA_N) throw Error("fakulteta");
  let r = 1n;
  for (let i = 2n; i <= n; i++) r *= i;
  return r;
}
function kombinacije(n, k) {
  if (n < 0n || n > MEJA_N || k < 0n) throw Error("kombinacije");
  if (k > n) throw Error("k > n: definicija ni enotna");
  return fakulteta(n) / (fakulteta(k) * fakulteta(n - k));
}
const variacije = (n, k) => {
  if (k < 0n || k > n) throw Error("variacije");
  return k > n ? 0n : fakulteta(n) / fakulteta(n - k);
};

// ---------- bralnik ----------
function zetoni(s) {
  const out = [];
  s = decimalnaVejica(String(s).replace(/·|×/g, "*").replace(/−/g, "-")).replace(/\s+/g, " ");
  // »+-«, »-+«, »--« brez presledka sta lahko ±: brez sodbe
  if (/\+-|-\+|--/.test(s)) throw Error("dva predznaka");
  if (/[*/]\s*-\s*\d+(?:\.\d+)?\s*\^/.test(s)) throw Error("dvoumen predznak potence");
  // »25^1/2«, »2^3/2«, »2^n/2«, »x^1/2«: potenca ali deljenje? (»x^3/3« ostane: nihče ne misli x^(3/3))
  if (/(?:(?<![\w.])\d+(?:\.\d+)?|\))\s*\^\s*-?\s*[\w.]+\s*\/|\^\s*-?\s*1\s*\//.test(s)) throw Error("dvoumna potenca z ulomkom");
  // »√16·2«: (√16)·2 ali √(16·2)? brez sodbe (»√2/2« ostane)
  if (/√\s*\d+(?:\.\d+)?\s*\*\s*\d/.test(s)) throw Error("dvoumen koren");
  const re = /\s*(?:(\d+(?:\.\d+)?)|([A-Za-z]+)|([-+*/^()!√π;,]))/y;
  let i = 0;
  while (i < s.length) {
    if (/^\s*$/.test(s.slice(i))) break;
    re.lastIndex = i;
    const m = re.exec(s);
    if (!m) throw Error("znak");
    i = re.lastIndex;
    out.push(m[1] ? { t: "num", v: m[1] } : m[2] ? { t: "id", v: m[2] } : { t: "op", v: m[3] });
  }
  if (out.length > 200) throw Error("predolgo");
  return out;
}
// decimalna vejica (»0,5«) → pika; vejica med argumenti funkcije (»C(10,3)«) ostane ločilo
function decimalnaVejica(s) {
  let out = "";
  const sklad = [];
  for (let i = 0; i < s.length; i++) {
    const c = s[i];
    if (c === "(") sklad.push(/[A-Za-z]\s*$/.test(s.slice(0, i)));
    if (c === ")") sklad.pop();
    out += c === "," && !sklad.at(-1) && /\d/.test(s[i - 1] || "") && /\d/.test(s[i + 1] || "") ? "." : c;
  }
  return out;
}
const FUNKCIJE = new Set(["C", "binom", "V", "P", "sqrt"]);
export function vrednost(izraz) {
  const t = zetoni(izraz);
  let i = 0;
  const je = (v) => t[i]?.t === "op" && t[i].v === v;
  const vzemi = (v) => {
    if (!je(v)) throw Error(`pričakujem ${v}`);
    i++;
  };
  const zacne = () => t[i] && (t[i].t === "num" || t[i].t === "id" || je("(") || je("√") || je("π"));
  function izr() {
    let a = cl();
    while (je("+") || je("-")) {
      const minus = t[i++].v === "-";
      const b = cl();
      a = sestej(a, b, minus ? qneg : undefined);
    }
    return a;
  }
  function cl() {
    let a = eno();
    let poDeljenju = false;
    for (;;) {
      if (je("*") || je("/")) {
        const d = t[i++].v === "/";
        const b = eno();
        a = d ? deli(a, b) : zmnozi(a, b);
        poDeljenju = d;
      } else if (zacne()) {
        // »2^3x«, »2^-3π«: za golim številom v eksponentu implicitni faktor ni enoznačen
        const golE = t[i - 1]?.t === "num" && (t[i - 2]?.v === "^" || (t[i - 2]?.v === "-" && t[i - 3]?.v === "^"));
        if (poDeljenju || t[i].t === "num" || golE) throw Error("dvoumno množenje");
        a = zmnozi(a, pot());
      } else return a;
    }
  }
  function eno() {
    if (je("-") || je("+")) {
      const minus = t[i++].v === "-";
      return minus ? sestej(new Map(), eno(), qneg) : eno();
    }
    return pot();
  }
  function pot() {
    let a = fak();
    if (je("^")) {
      i++;
      const neg = je("-") ? (i++, true) : false;
      // »2^3!« je lahko 2^(3!) ali (2^3)!: brez sodbe
      const e = celo(prim(), "eksponent");
      if (je("!")) throw Error("dvoumna fakulteta v eksponentu");
      if (e > 64n) throw Error("eksponent");
      if (e === 0n && !a.size) throw Error("0^0");
      for (const q of a.values()) if ((bitov(q[0]) + bitov(q[1])) * Number(e) > 2 * MEJA_BITOV) throw Error("prevelika potenca");
      if (jeRacionalno(a)) {
        const q = qpowInt(racionalno(a), neg ? -e : e);
        return preveriBite(iz(q));
      }
      let r = iz(ENA);
      for (let k = 0n; k < e; k++) r = zmnozi(r, a);
      return neg ? deli(iz(ENA), r) : r;
    }
    return a;
  }
  function fak() {
    let a = prim();
    while (je("!")) {
      i++;
      // »n!!« je dvojna fakulteta, ne (n!)!
      if (je("!")) throw Error("dvojna fakulteta");
      a = preveriBite(iz(Q(fakulteta(celo(a, "fakulteta")))));
    }
    return a;
  }
  function prim() {
    const z = t[i++];
    if (!z) throw Error("konec");
    if (z.t === "num") {
      // »1.000« je lahko tisoč ali 1,000: brez sodbe
      if (/^[1-9]\d{0,2}\.\d{3}$/.test(z.v)) throw Error("dvoumna pika");
      if (z.v.length > 30) throw Error("predolgo število");
      return iz(stevilo(z.v));
    }
    if (z.t === "op" && z.v === "(") {
      const a = izr();
      vzemi(")");
      return a;
    }
    if (z.t === "op" && z.v === "π") return iz(ENA, 1n, 1);
    if (z.t === "op" && z.v === "√") {
      const k = koren(prim());
      // »√4!« (√(4!) ali (√4)!) in »√2π« (√(2π) ali π√2) sta dvoumna
      if (zacne() || je("!")) throw Error("dvoumen koren");
      return k;
    }
    if (z.t !== "id") throw Error("znak");
    if (z.v === "pi") return iz(ENA, 1n, 1);
    if (!FUNKCIJE.has(z.v)) throw Error(`neznano ime ${z.v}`);
    vzemi("(");
    const args = [izr()];
    while (je(",") || je(";")) {
      i++;
      args.push(izr());
    }
    vzemi(")");
    if (z.v === "sqrt") {
      if (args.length !== 1) throw Error("sqrt");
      return koren(args[0]);
    }
    const c = args.map((a) => celo(a, z.v));
    if (z.v === "P") {
      // P(n) so permutacije; P(n, k) pomeni v različnih knjigah variacije ali kaj drugega: brez sodbe
      if (c.length !== 1) throw Error("P z dvema argumentoma");
      return iz(Q(fakulteta(c[0])));
    }
    if (c.length !== 2) throw Error(z.v);
    return iz(Q(z.v === "V" ? variacije(c[0], c[1]) : kombinacije(c[0], c[1])));
  }
  function koren(a) {
    if (!jeRacionalno(a)) throw Error("gnezden koren");
    const q = racionalno(a);
    if (q[0] < 0n) throw Error("koren negativnega");
    if (q[0] === 0n) return new Map();
    const [s, m] = kvProsto(q[0] * q[1]);
    return iz(Q(s, q[1]), m);
  }
  const r = izr();
  if (i !== t.length) throw Error("ostanek");
  return r;
}

// »Ali je trditev o vrednosti pravilna?« naloga: izraz, odgovor: vrednost (lahko »x = …« ali »P = …«).
// Decimalni odgovor: »enako« le, ko je to natančna vrednost; sicer brez sodbe (zaokrožitev).
export function primerjajVrednost(izraz, odgovor, podrocje = "splosno") {
  const a = vrednost(izraz);
  const s = String(odgovor).replace(/^\s*[A-Za-z]\w*\s*=\s*/, "");
  // odgovor je vrednost (število, ulomek, koren, π), ne izraz naloge (»C(10, 3)«, »5!«, »2^10«): sicer brez sodbe
  // odgovor mora biti poenostavljena vrednost (ne »C(10, 3)«, »3·2«, »720/6«, »sqrt(8)«)
  if (!poenostavljeno(s)) throw Error("odgovor ni poenostavljena vrednost");
  const b = vrednost(s);
  const lean = LEAN_VREDNOSTI[podrocje] || LEAN_VREDNOSTI.splosno;
  if (enakaVrednost(a, b)) return { izid: "enako", lean };
  if (/\d[.,]\d/.test(s)) throw Error("decimalni odgovor ni natančen: morda zaokrožitev");
  preveriZaokrozitev(b, a);
  return { izid: "napaka", lean };
}
