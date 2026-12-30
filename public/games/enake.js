// AUDIT-355: dve možnosti z isto vrednostjo (»(x + 1)(x + 7)« in »(x + 7)(x + 1)«, »0« in »0/8«, »{0; 0}« in »{0}«)
// sta isti odgovor. `kljuc` vrne kanonično obliko možnosti; česar ne zna zanesljivo izračunati (besede, formule,
// konfiguracije elektronov, matrike), primerja kot niz. Modul je čist (brez DOM).

const SUP = "⁰¹²³⁴⁵⁶⁷⁸⁹";

// Vrednost matematičnega izraza pri stalnih vrednostih spremenljivk; ob vsem drugem vrže napako.
// Zmnožek brez znaka (»2x«, »(x + 1)(x + 7)«, »3√2«) velja le brez presledka (»1s² 2s²« ni zmnožek).
function value(src) {
  let i = 0;
  const s = src.replace(/−/g, "-");
  const ws = () => {
    while (s[i] === " ") i++;
  };
  function sum() {
    let v = product();
    for (;;) {
      ws();
      if (s[i] === "+") (i++, (v += product()));
      else if (s[i] === "-") (i++, (v -= product()));
      else return v;
    }
  }
  function product() {
    let v = unary();
    for (;;) {
      if (s[i] && /[a-zπ√(]/.test(s[i])) {
        v *= unary();
        continue;
      }
      const at = i;
      ws();
      if (s[i] === "·") (i++, (v *= unary()));
      else if (s[i] === "/" || s[i] === ":") (i++, (v /= unary()));
      else {
        i = at;
        return v;
      }
    }
  }
  function unary() {
    ws();
    if (s[i] === "-") return (i++, -unary());
    return power();
  }
  function power() {
    let v = atom();
    for (;;) {
      let e = "";
      while (s[i] && (s[i] === "⁻" || SUP.includes(s[i]))) e += s[i] === "⁻" ? (i++, "-") : SUP.indexOf(s[i++]);
      if (e) v **= Number(e);
      else if (s[i] === "^") (i++, (v **= unary()));
      else return v;
    }
  }
  function atom() {
    ws();
    const m = /^\d+(?:\.\d+)?/.exec(s.slice(i));
    if (m) return ((i += m[0].length), Number(m[0]));
    if (s[i] === "(") {
      i++;
      const v = sum();
      ws();
      if (s[i++] !== ")") throw new Error("paren");
      return v;
    }
    if (s[i] === "√") return (i++, Math.sqrt(power()));
    if (s[i] === "π") return (i++, Math.PI);
    if (/[a-z]/.test(s[i] || "") && !/[a-z]/.test(s[i + 1] || "")) return 1.1 + Math.abs(Math.sin(s.charCodeAt(i++) * 7.3)) * 2;
    throw new Error("text");
  }
  const v = sum();
  ws();
  if (i < s.length || !Number.isFinite(v)) throw new Error("text");
  return v;
}

function number(s) {
  // dolga cela števila (tudi dvojiška) natanko
  if (/^\d+$/.test(s)) return s.replace(/^0+(?=\d)/, "");
  try {
    const v = value(s);
    return Number.isInteger(v) && Math.abs(v) < 1e21 ? String(v) : String(Number(v.toPrecision(12)));
  } catch {
    return null;
  }
}

// { comma: decimalna vejica (slovenske naloge), groups: vejica loči tisočice }
export function kljuc(option, { comma = true, groups = false } = {}) {
  let s = String(option);
  if (comma) s = s.replace(/(\d),(\d)/g, "$1.$2").replace(/(\d)[  ](?=\d{3}(?!\d))/g, "$1");
  else if (groups) s = s.replace(/(\d),(?=\d{3}(?!\d))/g, "$1");
  else if (/\d,\d{3}(?!\d)/.test(s)) return s; // dvoumno (tisočice ali decimalke)
  else s = s.replace(/(\d),(\d)/g, "$1.$2");
  return canon(s);
}

function canon(s) {
  let m;
  if ((m = /^\{(.*)\}$/.exec(s))) return `{${[...new Set(m[1].split("; ").map(canon))].sort().join(";")}}`;
  if ((m = /^\(([^()]*, [^()]*)\)$/.exec(s))) return `(${m[1].split(", ").map(canon).join(",")})`;
  if ((m = /^([a-z] ?[=<>≤≥]|⇒) ?(.*)$/.exec(s))) return `${m[1].replace(/ /g, "")}${canon(m[2])}`;
  const parts = s.split(" : ");
  if (parts.length > 1) {
    const v = parts.map((p) => Number(number(p) ?? NaN));
    // razmerje: »45 : 45« = »1 : 1«, »9 : 3 : 3 : 1« ni »1 : 1«
    return v.every(Number.isFinite) && v[0] ? `r${v.map((x) => Number((x / v[0]).toPrecision(12))).join(":")}` : s;
  }
  if ((m = /^(.*?) ?(%|°|€)$/.exec(s) || /^(.*?) (\p{L}{1,4}[²³]?(?:\/\p{L}{1,3}[²³]?)?)$/u.exec(s))) {
    const v = number(m[1]);
    if (v != null) return `${v} ${m[2]}`;
  }
  return number(s) ?? s;
}

// Naloga brez napačnih možnosti, ki imajo vrednost pravilne ali ena druge. Če bi ostale manj kot tri, nova naloga.
export function razlicne(make, options) {
  let q;
  for (let i = 0; i < 60; i++) {
    q = make();
    const seen = new Set([kljuc(q.a, options())]);
    const w = q.w.filter((x) => {
      const k = kljuc(x, options());
      return !seen.has(k) && !!seen.add(k);
    });
    if (w.length >= Math.min(3, q.w.length)) return { ...q, w };
  }
  return q;
}
