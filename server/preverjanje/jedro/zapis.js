// Strogo branje zapisa, ki ga sodba-cas.js pošlje workerju SymPy (»x^2 - 5x + 6 = 0«, »lg(x) + lg(x - 3) = 1«,
// »Abs(2x - 1) = 5«). Isti niz bere SymPy; tu ga beremo neodvisno. Vse dvoumno (»x/2x«, »log(a, b)«, »2sin^2 x«,
// neznano ime) je napaka in pomeni brez sodbe.
import { Q } from "./stevila.js";

// Strogo: neznano ime, funkcija brez oklepaja, dvoumen zapis (»x/2x«, »log(a, b)«, »2sin^2 x«) → napaka → brez sodbe.
export const FUNKCIJE = new Set(["sqrt", "lg", "ln", "Abs", "sin", "cos", "tan"]);
export function zetoni(s) {
  const out = [];
  const re = /\s*(?:(\d+(?:\.\d+)?)|(log_\{?\d+\}?|[a-zA-Z]+)|(\*\*|<=|>=|[-+*/^()=<>≤≥√π,]))/y;
  let i = 0;
  s = String(s).replace(/·/g, "*").replace(/−/g, "-");
  // »+-«, »-+«, »--« brez presledka sta lahko ±: brez sodbe (»x + -4« s presledkom je enoznačen)
  if (/\+-|-\+|--/.test(s)) throw Error("dva predznaka");
  // »2·-2^(n-1)«: -(2^…) ali (-2)^…? brez sodbe
  if (/[*/]\s*-\s*\d+(?:\.\d+)?\s*\^/.test(s)) throw Error("dvoumen predznak potence");
  // »25^1/2«, »2^3/2«, »2^n/2«, »x^1/2«: potenca ali deljenje? (»x^3/3« ostane: nihče ne misli x^(3/3))
  if (/(?<![\w.])\d+(?:\.\d+)?\s*\^\s*-?\s*[\w.]+\s*\/|\^\s*-?\s*1\s*\//.test(s)) throw Error("dvoumna potenca z ulomkom");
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
export function stevilo(v) {
  // »1.000« je lahko tisoč ali 1,000: brez sodbe
  if (/^[1-9]\d{0,2}\.\d{3}$/.test(v)) throw Error("dvoumna pika");
  const [c, dec = ""] = v.split(".");
  return Q(BigInt(c + dec), 10n ** BigInt(dec.length));
}

// Razčlenjevalnik izraza: vrne drevo { t: "num" | "var" | "pi" | "op" | "neg" | "fn" }.
export function razcleni(tokens, imena) {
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
        if (poDeljenju || pogled().t === "num" || golEksponent) throw Error("dvoumno množenje");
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
  // gnezdene potence: zmnožek eksponentov v verigi največ 64 (»(x^2 + 1)^3« da, »((q^12)^12)^12« ne), sicer bi
  // števila eksplodirala v velikosti; številska potenca v eksponentu (»2^(3^4)«) je brez sodbe, »2^(x^2 - 1)« ne
  const moc = (n) => {
    if (!n || typeof n !== "object") return 1;
    if (n.t === "op" && n.op === "pow") return (n.b.t === "num" ? Number(n.b.q[0] / n.b.q[1]) || 1 : 1) * moc(n.a);
    return Math.max(1, ...["a", "b"].map((k) => moc(n[k])), ...(n.args || []).map(moc));
  };
  const imaSpr = (n) => !!n && typeof n === "object" && (n.t === "var" || ["a", "b"].some((k) => imaSpr(n[k])) || (n.args || []).some(imaSpr));
  // »2^3x« (2^(3x) ali 8x) in »√2i« (√(2i) ali i√2): za golim številom v eksponentu ali pod korenom ne sme slediti
  // implicitni faktor; zastavico nastavi šele konec faktorja, da notranji oklepaji ne vplivajo nanjo
  let golEksponent = false;
  function potenca() {
    const zac = i;
    const a = primarno();
    if (je("^")) {
      i++;
      const gol = pogled()?.t === "num" || (je("-") && tokens[i + 1]?.t === "num");
      const b = je("-") ? (i++, { t: "neg", a: primarno() }) : primarno();
      const p = { t: "op", op: "pow", a, b };
      if ((moc(b) > 1 && !imaSpr(b)) || moc(p) > 64) throw Error("gnezdena potenca");
      golEksponent = gol;
      return p;
    }
    golEksponent = tokens[zac]?.t === "op" && tokens[zac].v === "√" && tokens[zac + 1]?.t === "num" && i === zac + 2;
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
    if (t.v === "e" && !imena.includes("e")) return { t: "e" };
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
export const REL = { "=": "eq", "<": "lt", ">": "gt", "<=": "le", ">=": "ge" };
// Niz z relacijami → [izraz, rel, izraz, rel, …]. Vejica (seznam) ni dovoljena.
export function verigaRelacij(s, imena) {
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

