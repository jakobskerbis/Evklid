// Zadnji korak rešitve naloge, preračunan iz IZPISANIH števil (AUDIT-312): učenec, ki v kalkulator vtipka zadnji
// prikazani račun in ga zaokroži, kot zahteva naloga, mora dobiti sprejet odgovor. Bere samo besedilo rešitve.
import { checkAnswer, fmt, roundHalfUp } from "../../server/practice/check.js";

const FUNKCIJE = {
  sin: Math.sin, cos: Math.cos, tan: Math.tan, arcsin: Math.asin, arccos: Math.acos, arctan: Math.atan, sinh: Math.sinh, cosh: Math.cosh, ln: Math.log, log: Math.log10, exp: Math.exp,
};
const OBRATNE = new Set(["arcsin", "arccos", "arctan"]);
const ZETON = /\s+|\\(?:mathrm|text|operatorname)\s*\{((?:[^{}]|\{[^{}]*\})*)\}|\\[a-zA-Z]+|\\.|\d+(?:\.\d+)?|./gu;

function zetoni(tex) {
  const s = tex
    .replace(/\\ /g, " ").replace(/\\[,;:! ]/g, " ").replace(/\\(?:displaystyle|left|right|bigl?|bigr|Bigl?|Bigr)(?![a-zA-Z])/g, " ")
    .replace(/€|\\Omega(?![a-zA-Z])|\^\{?\\circ\}?\s*\\mathrm\{C\}/g, "\\mathrm{e}").replace(/\{([.,])\}/g, ".").replace(/(\d),(?=\d)/g, "$1.").replace(/−/g, "-").replace(/(\d) (?=\d{3}(?!\d))/g, "$1");
  return [...s.matchAll(ZETON)].filter((m) => m[0].trim()).map((m) => (m[1] !== undefined ? { enota: m[1].trim() } : m[0]));
}

// Vrednost izpisanega računa brez enot ali null, če vsebuje spremenljivko ali česa ne razumemo.
export function vrednost(tex, pi = Math.PI) {
  const z = zetoni(tex);
  let i = 0, stevilk = 0;
  const NE = new Error("ne razumem");
  const jeEnota = (t) => typeof t === "object" && !(t.enota in FUNKCIJE);
  const skupina = () => {
    if (z[i] !== "{") { const t = z[i]; if (/^\d/.test(t || "")) { i++; if (t.length > 1) { z.splice(i, 0, t.slice(1)); } stevilk++; return Number(t[0]); } return atom(); }
    i++; const v = vsota(); if (z[i++] !== "}") throw NE; return v;
  };
  const preskociEnote = () => {
    // enota s potenco in ulomkom: \mathrm{m}^2, \mathrm{kg} \cdot \mathrm{m}
    for (;;) {
      if (jeEnota(z[i])) { i++; if (z[i] === "^") { i++; if (z[i] === "{") { while (i < z.length && z[i] !== "}") i++; } i++; } continue; }
      if (z[i] === "\\%" || (z[i] === "^" && (z[i + 1] === "\\circ" || (z[i + 1] === "{" && z[i + 2] === "\\circ" && z[i + 3] === "}")))) { i += z[i] === "\\%" ? 1 : z[i + 1] === "{" ? 4 : 2; continue; }
      if ((z[i] === "\\cdot" || z[i] === "/") && jeEnota(z[i + 1])) { i++; continue; }
      return;
    }
  };
  function atom() {
    const t = z[i++];
    if (t === undefined) throw NE;
    if (typeof t === "object") { if (t.enota in FUNKCIJE) return funkcija(t.enota); throw NE; }
    if (/^\d/.test(t)) { stevilk++; return Number(t); }
    if (t === "(" || t === "[") { const v = vsota(); if (z[i] !== (t === "(" ? ")" : "]")) throw NE; i++; return v; }
    if (t === "|") { const v = vsota(); if (z[i++] !== "|") throw NE; return Math.abs(v); }
    if (t === "{") { const v = vsota(); if (z[i++] !== "}") throw NE; return v; }
    if (/^\\[dt]?frac$/.test(t)) { const a = skupina(), b = skupina(); return a / b; }
    if (t === "\\binom") { const n = skupina(), k = skupina(); let b = 1; for (let j = 1; j <= k; j++) b = (b * (n - k + j)) / j; return b; }
    if (t === "e" && z[i] === "^") return Math.E;
    if (t === "\\sqrt") { let n = 2; if (z[i] === "[") { i++; n = vsota(); if (z[i++] !== "]") throw NE; } return skupina() ** (1 / n); }
    if (t === "\\pi" || t === "π") return pi;
    if (t[0] === "\\" && t.slice(1) in FUNKCIJE) return funkcija(t.slice(1));
    throw NE;
  }
  function funkcija(ime) {
    let n = 1, osnova = null;
    if (z[i] === "_") { i++; osnova = skupina(); }
    if (z[i] === "^") { i++; if (z[i] === "{" && z[i + 1] === "-" && z[i + 2] === "1" && z[i + 3] === "}") { i += 4; n = -1; } else n = skupina(); }
    const start = i;
    const x = z[i] === "-" ? (i++, -potenca()) : potenca();
    const stopinje = z.slice(start, i + 1).some((k) => k === "\\circ") || z.slice(i, i + 4).includes("\\circ");
    if (n === -1) { const o = { sin: "arcsin", cos: "arccos", tan: "arctan" }[ime]; if (!o) throw NE; return (FUNKCIJE[o](x) * 180) / Math.PI; }
    let v = osnova !== null ? Math.log(x) / Math.log(osnova) : FUNKCIJE[ime](["sin", "cos", "tan"].includes(ime) && stopinje ? (x * Math.PI) / 180 : x);
    if (OBRATNE.has(ime)) v = (v * 180) / Math.PI;
    return v ** n;
  }
  function potenca() {
    let v = atom();
    preskociEnote();
    while (z[i] === "^" || z[i] === "!") { if (z[i++] === "!") { let f = 1; for (let k = 2; k <= v; k++) f *= k; v = f; } else { const e = z[i] === "-" ? (i++, -skupina()) : skupina(); v **= e; } preskociEnote(); }
    return v;
  }
  function clen() {
    let predznak = 1;
    while (z[i] === "-" || z[i] === "+") if (z[i++] === "-") predznak = -predznak;
    if (jeEnota(z[i])) preskociEnote();
    let v = potenca();
    for (;;) {
      preskociEnote();
      const t = z[i];
      if (t === "\\cdot" || t === "\\times" || t === "·" || t === "*") { i++; const m = z[i] === "-" ? (i++, -1) : 1; v *= m * potenca(); }
      else if (t === ":" || t === "/" || t === "\\div") { i++; v /= potenca(); }
      else if (t === "(" || t === "[" || t === "\\sqrt" || t === "\\pi" || /^\\[dt]?frac$/.test(t) || (typeof t === "string" && t[0] === "\\" && t.slice(1) in FUNKCIJE)) v *= potenca();
      else return predznak * v;
    }
  }
  function vsota() {
    let v = clen();
    while (z[i] === "+" || z[i] === "-") v = z[i++] === "+" ? v + clen() : v - clen();
    return v;
  }
  try {
    const v = vsota();
    return i === z.length && stevilk && Number.isFinite(v) ? v : null;
  } catch (e) {
    if (e === NE) return null;
    throw e;
  }
}

const VEZAJ = /(=|\\approx|\\doteq|≈|\\sim|<|>|\\leq?(?![a-z])|\\geq?(?![a-z])|\\neq?(?![a-z])|\\Rightarrow|\\Longrightarrow|\\to|\\rightarrow|\\quad|\\qquad|(?<!\\);|(?<![{\\]),(?!\d))/;
// Del verige, ki je samo število (morda z enoto ali potenco števila 10).
const STEVILO = /^\s*-?\d(?!.*(?:frac|sqrt|[(+]|\d\s*-|\\cdot(?!\s*(?:10\s*\^|\\(?:mathrm|text)))))/;
const ENAKO = /^(=|\\approx|\\doteq|≈)$/;
// Razmerja med izpisanima enotama (km/h : m/s, h : min : s : dan, delež : %); potence števila 10 dodamo sproti.
const PRETVORBE = [1, 3.6, 60, 3600, 6, 36, 24, 86.4, 1.8].flatMap((k) => [k, 1 / k]);

// Faktor k, pri katerem je a·k ≈ b (ista količina v drugi enoti; brez enote le potenca števila 10), ali null.
function faktor(a, b, korak, enota = true) {
  if (a === 0 || b === 0) return a === b ? 1 : null;
  const r = b / a, dop = Math.max(0.02, Math.min(0.3, (0.75 * korak) / Math.abs(b))); // »≈ 0,02« je lahko 0,0151
  if (r < 0) return null;
  if (Math.abs(r - 1) < Math.max(0.1, dop)) return 1;
  const potenca = 10 ** Math.round(Math.log10(r));
  if (enota && Math.abs(r / potenca - 1) < dop) return potenca; // mJ → J: 0,004 · 10⁻⁶ J je 0,004 µJ, ne 0,004 · 1,08
  let naj = null;
  for (const k of enota ? PRETVORBE : [1]) {
    const f = k * 10 ** Math.round(Math.log10(r / k));
    if (Math.abs(r / f - 1) < dop && (naj === null || Math.abs(r / f - 1) < Math.abs(r / naj - 1))) naj = f;
  }
  return naj;
}

const zapis = (ans, x, d) => {
  const s = d == null ? String(Number(x.toPrecision(12))) : roundHalfUp(x, d).toFixed(d);
  return (/e/.test(s) ? Number(x).toFixed(15).replace(/0+$/, "") : ans.dot ? s : fmt(Number(s), d ?? undefined)) + (ans.unit ? ` ${ans.unit}` : "");
};
const sprejme = (t, x, d) => checkAnswer(t.answer, zapis(t.answer, x, d), { text: t.text }).kind === "correct";
// Hitra primerjava pred checkAnswer (večina računov se ujema): vrednost, zaokrožena kot odgovor, je enaka pravi.
const enako = (a, x, d) => [a.value, ...(a.alsoAccept || [])].some((e) => (d == null ? Math.abs(x - e) <= 1e-9 * Math.max(1, Math.abs(e)) : Math.abs(roundHalfUp(x, d) - roundHalfUp(e, d)) < 1e-9));

// Oznaka količine na levi strani enačbe: F, F_0, n(\mathrm{HCl}), \Delta T.
const OZNAKA = /^\\mathrm\{pH\}$|^(?:\\Delta\s*)?(?:[a-zA-Z]|\\(?:alpha|beta|gamma|lambda|mu|nu|eta|rho|varrho|omega|varphi|phi|theta|tau|sigma|Phi|dot\s*\{?[a-zA-Z]\}?|bar\s*\{?[a-zA-Z]\}?|overline\{[a-zA-Z]+\}))'?(?:_(?:[a-zA-Z0-9]|\{[^{}]*(?:\{[^{}]*\}[^{}]*)*\}))?(?:\((?:\\mathrm\{(?:[^{}]|\{[^{}]*\})*\}|[^(){}]|\{[^{}]*\})*\))?$/;
const goli = (x) => x.replace(/\s+/g, "");
const pobeg = (x) => x.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
const enotaIzpisa = (x) => (x.match(/\\(?:mathrm|text)\{(?:[^{}]|\{[^{}]*\})*\}|\\%|\\circ/g) || []).join("");
// Izraz z znanimi oznakami namesto izpisanih vrednosti: »\dfrac{F_0}{0{,}76}« pri F_0 = 110{,}36.
function vstavi(izraz, znane, koti) {
  let x = izraz.replace(/\\(?:mathrm|text)\{([^{}]*)\}/g, (c) => c.replace(/\s+/g, "")).replace(/([a-zA-Z}\d]) (?=[_^({])/g, "$1").replace(/\\Delta\s+(?=[a-zA-Z])/g, "\\Delta");
  for (const [ime, v] of znane) if (goli(x).includes(ime)) x = x.replace(new RegExp(`${ime[0] === "\\" ? "" : "(?<![a-zA-Z\\\\_])"}${pobeg(ime)}(?![_('a-zA-Z])`, "g"), ` \\cdot (${v.toFixed(20)})${koti.has(ime) ? "^\\circ" : ""} `);
  return x.replace(/(^|[({+\-=/]|\\(?:log|ln|sin|cos|tan)|\\cdot|\\times)(\s*)\\cdot/g, "$1$2");
}

// Veriga, ki se nadaljuje v novi vrstici (»$3 \cdot 0{,}02083$« in nato »$\approx 6{,}3\ \%$«), je en sam račun.
const zdruzi = (resitev) => [].concat(resitev || []).join("\n").replace(/\$[ \t]*\n[ \t]*\$(?=\s*(?:=|\\approx|\\doteq|≈))/g, " ").split("\n");

// { verige: število preverjenih računov, napake: ["račun → izračunano, sprejeto …"], neznano: [razmerja enot ne poznamo] }
export function zadnjiKorak(t) {
  const a = t.answer, out = { verige: 0, napake: [], neznano: [] };
  if (a.type !== "number" || !Number.isFinite(a.value)) return out;
  const d = a.decimals ?? null;
  const vse = `${t.text}\n${[].concat(t.solution || []).join("\n")}`;
  const pi = /\\d?frac\{22\}\{7\}|22\/7/.test(vse) ? 22 / 7 : /\\pi (?:=|\\approx) 3(?:\{,\}|\.)14\b/.test(vse) ? 3.14 : Math.PI; // π, kot ga predpiše naloga
  const zapisani = []; // [oznaka, izpisanih decimalk, napake]
  const znane = new Map(); // oznaka → zadnja izpisana vrednost
  const koti = new Set(); // oznake, izpisane v stopinjah
  const izKotne = new Map(); // \alpha → kot iz izpisane vrednosti \sin\alpha
  const izpisi = new Map(); // oznaka → izpisana vrednost z enoto in računi, iz katerih je nastala
  const zadnjiIzraz = new Map(); // oznaka → računi iz prejšnjih vrstic (»I = \dfrac{4,5}{266}« in nato »I \approx 0,017«)
  for (const f of [].concat(t.formula || [])) { // potrebna formula naloge: »\mathrm{pH} = -\log x« pri izpisanem x
    const [ime, izraz, ...vec] = String(f).split("=");
    if (izraz && !vec.length && !izraz.includes("\\text") && OZNAKA.test(goli(ime))) zadnjiIzraz.set(goli(ime), [izraz]);
  }
  const zapisi = [...(t.data?.given || []).map((x) => [`$${x}$`, false]), ...zdruzi(t.solution).map((x) => [x, true])];
  for (const [besedilo, resitev] of zapisi) for (const m of String(besedilo).matchAll(/\$\$?([^$]+)\$/g)) {
    const deli = m[1].split(VEZAJ);
    for (let j = 0, zacetek = 0; j < deli.length; j += 2) {
      if (j && !ENAKO.test(deli[j - 1])) zacetek = j;
      const ime = goli(deli[zacetek]);
      const oznaka = OZNAKA.test(ime) ? ime : null;
      const b = STEVILO.test(deli[j]) ? vrednost(deli[j]) : null;
      const racuni = j > zacetek ? deli.slice(zacetek, j).filter((_, i) => i % 2 === 0) : [];
      if (resitev && b !== null && (racuni.length || oznaka) && (enako(a, b, d) || sprejme(t, b, d))) {
        const tocno = enako(a, b, d) ? a.value : b; // razmerje enot beremo iz točnega odgovora (0,65 → »0,7« ni 0,65 · 1,08)
        const mest = d ?? (/\d(?:\{,\}|[.,])(\d+)/.exec(deli[j])?.[1].length || 0);
        const slabi = [];
        let stevilskiDober = false; // račun, v celoti izpisan s števili, da sprejeti odgovor: vstavljanje v splošno formulo ni potrebno
        for (const racun of new Set([...racuni, ...((oznaka && zadnjiIzraz.get(oznaka)) || []).filter((x) => !OZNAKA.test(goli(x)))])) {
          // zaokroževanje je sama naloga (»968\,694 \approx 969\,000«) ali deljenje z ostankom (»486 : 12 = 40, ostanek 6«)
          if (d === null && /^\s*[\d{},.\\ ]+$/.test(racun) && deli[j - 1] !== "=") continue;
          if (racun.includes(":") && /^\$, ostanek/.test(String(besedilo).slice(m.index + m[0].length - 1))) continue;
          let v = vrednost(racun, pi);
          const posredno = v === null;
          if (posredno && goli(racun) !== oznaka) v = vrednost(vstavi(racun, znane, koti), pi);
          if (v === null) continue;
          const k = faktor(v, tocno, 10 ** -(d ?? mest), Boolean(a.unit));
          if (k === null) { if (!posredno) out.neznano.push(`${racun} … ${deli[j]}`); continue; }
          out.verige += 1;
          const x = v * k;
          if (enako(a, x, d) || sprejme(t, x, d) || (d === null && sprejme(t, x, mest))) stevilskiDober ||= !posredno;
          else slabi.push([posredno, `${racun.trim()} → ${zapis(a, x, d ?? mest)}, sprejeto ${zapis(a, b, d)}`]);
        }
        // Zadnja vrstica samo pretvori enoto ali poišče kot (»v \approx 123967 km/s«, »\alpha \approx 21{,}6^\circ«): učenec vtipka
        // prejšnjo izpisano vrednost ali račun, iz katerega je nastala.
        const izpis = oznaka && racuni.every((x) => OZNAKA.test(goli(x))) ? (izKotne.get(oznaka) ?? izpisi.get(oznaka)) : undefined;
        if (izpis && izpis.enota !== enotaIzpisa(deli[j])) for (const [v, posredno, opis] of izpis.vrednosti) {
          const k = faktor(v, tocno, 10 ** -(d ?? mest), Boolean(a.unit));
          if (k === null || (!izpis.enota && k !== 1 && !(a.unit === "%" && Math.round(1000 * k) === 1e5))) continue;
          out.verige += 1;
          if (enako(a, v * k, d) || sprejme(t, v * k, d) || (d === null && sprejme(t, v * k, mest))) stevilskiDober ||= !posredno && opis !== null;
          else slabi.push([posredno, `${opis ?? `${oznaka}: ${Number(v.toPrecision(10))}`} → ${zapis(a, v * k, d ?? mest)}, sprejeto ${zapis(a, b, d)}`]);
        }
        zapisani.push([/\d/.test(ime.replace(/_\{?\d+\}?/g, "")) ? null : ime, /\d(?:\{,\}|[.,])(\d+)/.exec(deli[j])?.[1].length || 0, slabi.filter(([posredno]) => !(posredno && stevilskiDober)).map(([, opis]) => opis), enotaIzpisa(deli[j])]);
      }
      const kotna = /^\\(sin|cos|tan)(?:\\,)?(\\[a-z]+.*|[a-zA-Z](?:_.*)?)$/.exec(ime);
      if (kotna && OZNAKA.test(kotna[2]) && j > zacetek) {
        const x = b ?? vrednost(deli[j], pi);
        if (x !== null && Math.abs(x) <= 1 + 1e9 * (kotna[1] === "tan")) znane.delete(kotna[2]), izKotne.set(kotna[2], { enota: null, vrednosti: [[(FUNKCIJE[`arc${kotna[1]}`](x) * 180) / Math.PI, false, null]] });
      }
      if (oznaka && j > zacetek) {
        const osnovna = oznaka.replace(/\(.*$/, ""); // n(\mathrm{Ni}) je v »m = n \cdot M« zapisana kot n
        if (b !== null) {
          for (const x of new Set([osnovna, oznaka])) znane.delete(x), znane.set(x, b), koti[/\\circ(?!\s*\\mathrm)/.test(deli[j]) ? "add" : "delete"](x);
          const vrednosti = racuni.filter((x) => goli(x) !== oznaka).map((x) => { const v = vrednost(x, pi); return [v ?? vrednost(vstavi(x, znane, koti), pi), v === null, x.trim()]; }).filter(([v]) => v !== null);
          izpisi.set(oznaka, { enota: enotaIzpisa(deli[j]), vrednosti: [[b, false, null], ...vrednosti] });
          izKotne.delete(oznaka), zadnjiIzraz.delete(oznaka);
        }
        else zadnjiIzraz.set(oznaka, [...(zadnjiIzraz.get(oznaka) || []), deli[j]]);
      }
    }
  }
  // Vmesna količina, ki je le po naključju blizu odgovora (»y_1 \approx 2,3940« pri odgovoru »\Delta t \approx 2,4«): zapisana je
  // na več decimalk kot odgovor, odgovor pa stoji na koncu pod svojo oznako ali (brez oznake) z drugo enoto.
  const [zadnja, zadnjaMest, , zadnjaEnota] = zapisani.at(-1) || [];
  for (const [oznaka, mest, napake, enota] of zapisani) {
    const druga = zadnja && oznaka ? oznaka !== zadnja : enota && zadnjaEnota && enota !== zadnjaEnota;
    if (!(d !== null && druga && mest > d && zadnjaMest === d)) out.napake.push(...napake);
  }
  return out;
}
