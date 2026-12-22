// Končna oblika odgovora in pomožne funkcije za sodbo SymPy (iz sodba-cas.js, varovalo velikosti #1419).
// Vedenje je nespremenjeno; sodba-cas.js jih uvozi.
import { izTeX, vSympy, presledekMedStevili } from "./naloga.js";


// Končna oblika (peti pregled): rezultat, ki je enak nalogi, še ni odgovor (»Izračunaj 2^10.« → »2^10«, »Okrajšaj 12/16«
// → »6/8«, »Razstavi x^3 - x« → »x(x^2 - 1)«). Potrdimo le obliko, ki jo naloga zahteva; drugače brez sodbe.
export const gcd = (a, b) => (b ? gcd(b, a % b) : Math.abs(a));
export const kvadratProst = (k) => {
  for (let i = 2; i * i <= k; i++) if (k % (i * i) === 0) return false;
  return true;
};
// Zapis vSympy ima implicitno množenje (»(x + 1)(x - 2)«, »2x«) in »^«: za polinome ga zapišemo izrecno.
export const eksplicitno = (s) => String(s).replace(/\s+/g, "").replace(/\^/g, "**").replace(/(\d)(?=[a-zA-Z(])/g, "$1*").replace(/([a-zA-Z)])(?=[a-zA-Z(\d])/g, "$1*");
export function steviloKoncno(p) {
  // nezračunan produkt (»7*2«, »(4)(8)«, »1/(2*3)«) ali številki s presledkom (»7 8«) nista končno število (petindvajseti pregled)
  if (/\d\s*[*·×]\s*[-+]?\(?\d|\)\s*[*·×]?\s*\(|\d\s*\(|\)\s*\d/.test(izTeX(p)) || presledekMedStevili(izTeX(p))) return false;
  const z = izTeX(p).replace(/\s+/g, "").replace(/[−–—]/g, "-").replace(/\*/g, "").replace(/sqrt\((\d+)\)/g, "√$1").replace(/\bpi\b/g, "π")
    .replace(/\(([-+]?(?:√?\d+|\d*π))\)/g, "$1").replace(/^([-+]?)\(([^()]*)\)$/, "$1$2");
  let m;
  if (/^[-+]?\d+(?:[.,]\d+)?°?$/.test(z)) return true;
  if ((m = /^[-+]?(\d+)\/(\d+)$/.exec(z))) return gcd(+m[1], +m[2]) === 1 && +m[2] > 1;
  if ((m = /^[-+]?(\d*)√(\d+)(?:\/(\d+))?$/.exec(z))) return kvadratProst(+m[2]) && +m[2] > 1 && (!m[3] || gcd(+(m[1] || 1), +m[3]) === 1);
  if ((m = /^[-+]?(\d*)π(?:\/(\d+))?$/.exec(z))) return !m[2] || gcd(+(m[1] || 1), +m[2]) === 1;
  // kompleksno število a + bi
  if (/^(?:[-+]?\d+(?:[.,]\d+)?)?(?:[-+]?\d*i)?$/.test(z) && /i$/.test(z)) return true;
  return false;
}
// Polinom s celimi koeficienti iz zapisa SymPy (»(x - 3)*(x + 3)«): Map »x2y1« → koeficient; null ob dvomu.
export function polinom(src) {
  src = eksplicitno(src);
  const t = String(src).match(/\d+|\*\*|[a-zA-Z]|[-+*()]/g);
  if (!t || t.join("") !== String(src).replace(/\s+/g, "")) return null;
  let i = 0;
  const kljuc = (m) => Object.keys(m).sort().map((v) => `${v}${m[v]}`).join("");
  const izKljuca = (k) => Object.fromEntries([...k.matchAll(/([a-zA-Z])(\d+)/g)].map((x) => [x[1], +x[2]]));
  const sestej = (a, b, f = 1) => {
    const o = new Map(a);
    for (const [k, v] of b) o.set(k, (o.get(k) || 0) + f * v);
    for (const [k, v] of o) if (!v) o.delete(k);
    return o;
  };
  const zmnozi = (a, b) => {
    let o = new Map();
    for (const [ka, va] of a) for (const [kb, vb] of b) {
      const m = izKljuca(ka);
      for (const [v, e] of Object.entries(izKljuca(kb))) m[v] = (m[v] || 0) + e;
      o = sestej(o, new Map([[kljuc(m), va * vb]]));
    }
    return o;
  };
  const atom = () => {
    const x = t[i++];
    if (x === "(") {
      const v = vsota();
      if (t[i++] !== ")") throw 0;
      return v;
    }
    if (/^\d+$/.test(x)) return new Map([["", +x]]);
    if (/^[a-zA-Z]$/.test(x)) return new Map([[`${x}1`, 1]]);
    if (x === "-") return sestej(new Map(), atom(), -1);
    throw 0;
  };
  const potenca = () => {
    let a = atom();
    if (t[i] === "**") {
      i++;
      const e = t[i++];
      if (!/^\d+$/.test(e) || +e > 8) throw 0;
      let o = new Map([["", 1]]);
      for (let k = 0; k < +e; k++) o = zmnozi(o, a);
      a = o;
    }
    return a;
  };
  const produkt = () => {
    let a = potenca();
    while (t[i] === "*") {
      i++;
      a = zmnozi(a, potenca());
    }
    return a;
  };
  const vsota = () => {
    let a = t[i] === "-" ? (i++, sestej(new Map(), produkt(), -1)) : (t[i] === "+" && i++, produkt());
    while (t[i] === "+" || t[i] === "-") {
      const f = t[i++] === "-" ? -1 : 1;
      a = sestej(a, produkt(), f);
    }
    return a;
  };
  try {
    const v = vsota();
    return i === t.length ? v : null;
  } catch {
    return null;
  }
}
// Faktorji na vrhu produkta (»2*(x - 2)*(x + 2)«, »(x - 3)**2«).
export function faktorji(sym) {
  const out = [];
  let d = 0;
  let z = 0;
  const s = eksplicitno(sym).replace(/^-/, "");
  for (let i = 0; i < s.length; i++) {
    if (s[i] === "(") d++;
    else if (s[i] === ")") d--;
    else if (d === 0 && s[i] === "*" && s[i + 1] !== "*" && s[i - 1] !== "*") {
      out.push(s.slice(z, i));
      z = i + 1;
    }
  }
  out.push(s.slice(z));
  return out;
}
// Popolnoma razstavljen nad celimi števili: vsak faktor je število, monom, linearen s skupnim deliteljem 1 ali
// kvadraten brez racionalnih ničel. Višje stopnje: ne vemo (brez sodbe).
export function polnoRazstavljeno(sym) {
  if (!razstavljeno(sym)) return false;
  const vsi = faktorji(sym).map((f) => f.replace(/\*\*\d+$/, ""));
  // enak faktor dvakrat (»(x+2)(x+2)« namesto »(x+2)^2«): ni zahtevana oblika
  if (new Set(vsi).size !== vsi.length) return false;
  for (const f of faktorji(sym)) {
    const notr = /^\((.*)\)(?:\*\*\d+)?$/.exec(f)?.[1] ?? f;
    const pol = polinom(notr);
    if (!pol || (pol.size === 1 && pol.get("") === 1)) return false; // faktor 1
    const st = (k) => [...k.matchAll(/\d+/g)].reduce((a, x) => a + +x[0], 0);
    const deg = Math.max(...[...pol.keys()].map(st));
    if (pol.size === 1) continue; // število ali monom
    const vsebina = [...pol.values()].reduce((a, v) => gcd(a, v), 0);
    if (vsebina !== 1) return false;
    // vodilni koeficient faktorja negativen (»(3 - x)«): zapis ni urejen, ne potrdimo
    const vodilni = [...pol.entries()].filter(([k]) => st(k) === deg).sort(([a], [b]) => (a < b ? -1 : 1))[0]?.[1];
    if (vodilni < 0) return false;
    if (deg === 1) continue;
    if (deg !== 2) return false;
    // kvadratna forma v eni ali dveh spremenljivkah: a u^2 + b u v + c v^2 (ali a x^2 + b x + c)
    const vars = [...new Set([...pol.keys()].flatMap((k) => [...k.matchAll(/[a-zA-Z]/g)].map((x) => x[0])))];
    let a;
    let b;
    let c;
    if (vars.length === 1) {
      const [x] = vars;
      a = pol.get(`${x}2`) || 0;
      b = pol.get(`${x}1`) || 0;
      c = pol.get("") || 0;
    } else if (vars.length === 2 && [...pol.keys()].every((k) => st(k) === 2)) {
      const [u, v] = vars.sort();
      a = pol.get(`${u}2`) || 0;
      b = pol.get(`${u}1${v}1`) || 0;
      c = pol.get(`${v}2`) || 0;
    } else return false;
    const D = b * b - 4 * a * c;
    if (D >= 0 && Number.isInteger(Math.sqrt(D))) return false;
  }
  return true;
}
// Poenostavljeno: brez oklepajev, brez podobnih členov, v členu največ eno število in vsaka črka enkrat.
export function poenostavljeno(sym) {
  const s = eksplicitno(sym);
  if (/[()]/.test(s)) return false;
  const podpisi = new Set();
  for (const clen of s.replace(/^[-+]/, "").split(/(?<!\*)[-+]/)) {
    const f = clen.split(/(?<!\*)\*(?!\*)|\//).filter(Boolean);
    if (f.filter((x) => /^\d/.test(x)).length > 1 || f.some((x) => /^\d+\*\*\d/.test(x))) return false;
    // »a·1«, »x^1«, »+ 0«: ni poenostavljeno
    const mn = clen.split(/(?<!\*)\*(?!\*)/);
    if ((mn.length > 1 && mn.includes("1")) || /\/1$/.test(clen) || f.some((x) => /\*\*[01]$/.test(x)) || clen === "0") return false;
    // število za črko v členu (»x·4«): ni urejen zapis (dvanajsti pregled)
    if (mn.findIndex((x) => /^\d/.test(x)) > 0) return false;
    const crke = f.filter((x) => /^[a-zA-Z]/.test(x)).map((x) => x.split("**")[0]);
    if (new Set(crke).size !== crke.length) return false;
    const pod = f.filter((x) => /^[a-zA-Z]/.test(x)).sort().join("*");
    if (podpisi.has(pod)) return false;
    podpisi.add(pod);
  }
  return true;
}
// Očiten neizračunan ostanek (osmi pregled): »3x^(3-1)«, »2x^1 + 0«, »2·3x«, »16/6«, »2^3/3«, »8/3 - 0«, »x/1«.
// Funkcija posebne vrednosti ali številski ostanek (dvanajsti pregled): »sin(0)«, »sin(π/2)«, »ln(e)«, »ln 1«, »√9«, »|3|«,
// »−(−2x)«: zapis še ni izračunan.
export function posebnaVrednost(p) {
  const z = izTeX(p).replace(/[−–—]/g, "-").replace(/\\pi|\bpi\b/g, "π");
  for (const m of z.matchAll(/(?:sin|cos|tan|tg|cot|ctg)\s*(\([^()]*\)|[-+]?[\dπ][\d.,π/]*(?!\s*[a-zA-Z(]))/g)) if (!/[a-zA-Z]/.test(m[1])) return true;
  if (/(?<![a-zA-Z])(?:ln|log\w*|lg)\s*\(?\s*(?:1|e)(?![\w.,])/.test(z)) return true;
  if (/\|\s*[-+]?\d/.test(z) || /-\s*\(\s*-/.test(z) || /--|\+\s*-|-\s*\+/.test(z.replace(/\s+/g, ""))) return true;
  for (const m of z.matchAll(/√\s*\(?\s*(\d+)(?![\d.,])/g)) if (Number.isInteger(Math.sqrt(+m[1]))) return true;
  return false;
}
export function neizracunano(p) {
  if (posebnaVrednost(p)) return true;
  // oklepaji okrog števil (»x^(1)«, »(4)(3)«, »+ (0)«, »/(1)«): najprej izrecno množenje, nato brez oklepajev
  let s = izTeX(p).replace(/\s+/g, "").replace(/[·⋅×]/g, "*").replace(/[−–—]/g, "-")
    .replace(/\)\(/g, ")*(").replace(/\)(?=[\da-zA-Z])/g, ")*").replace(/(?<=\d)\(/g, "*(");
  for (let i = 0; i < 3; i++) s = s.replace(/\(([-+]?\d+(?:[.,]\d+)?|[a-zA-Z](?:\^\d+)?)\)/g, "$1");
  // produkt s številom v oklepaju ali dvema številskima faktorjema (»3(2x)«, »2(2x+1)·2«; deveti pregled)
  if (/\d\*\(\d+\*?[a-zA-Z][^()+\-]*\)|\d\*\([^()]*\)\*\d/.test(s)) return true;
  if (/\^[01](?![\d.,])|\/\([^()]*(?<![\^\d.,])\d+(?:[.,]\d+)?[-+*/]\d[^()]*\)|\/\(\d+[-+*/]\d+\)/.test(s)) return true;
  // koeficient pred oklepajem z ulomkom, ki se okrajša (»6·(x^2/2)«)
  for (const m of s.matchAll(/(?<![\d.,^])(\d+)\*\([^()]*\/(\d+)\)/g)) if (gcd(+m[1], +m[2]) !== 1) return true;
  if (/\^\([-+]?\d+(?:[.,]\d+)?[-+*/]\d|\^1(?![\d.,])|(?<![\d.,])1\*|\*1(?![\d.,])|[-+]0(?![\d.,*/^])|(?<![\d.,])0\*|\d\*\d|\/1(?![\d.,])/.test(s)) return true;
  if (/(?<![\p{L}\d.,^])\d+(?:[.,]\d+)?\^\(?\d/u.test(s)) return true; // številska potenca (»2^3/3«, »1^2/2«)
  for (const m of s.matchAll(/(?<![\d.,^])(\d+)\/(\d+)(?![\d.,^])/g)) if (gcd(+m[1], +m[2]) !== 1) return true;
  // koeficient, ki se okrajša z imenovalcem (»2x^2/2«)
  for (const m of s.matchAll(/(?<![\d.,^])(\d+)\*?[a-zA-Z][^-+/]*\/(\d+)(?![\d.,^])/g)) if (gcd(+m[1], +m[2]) !== 1) return true;
  return false;
}
// Končna oblika odvoda, nedoločenega integrala: brez funkcij in oklepajev poenostavljen polinom, sicer brez očitnega ostanka.
export function oblikaIzraza(p) {
  const sym = vSympy(p);
  if (!sym || neizracunano(p)) return false;
  if (!/[()]|[a-zA-Z]{2}/.test(sym)) return poenostavljeno(sym);
  return skupineKoncne(sym) && !neokrajsano(sym);
}
// Neokrajšan člen (enajsti pregled): ulomek s skupnim faktorjem števca in imenovalca (»2x/(x^2)«, »2/(2x)«,
// »(x + 1)/(x + 1)^2«), dve števili v istem produktu (»2(x^2 + 1)(2x)«), dvojni oklepaj (»((x − 3))«), enak faktor
// dvakrat (»(x + 1)(1 + x)«), konstanta C dvakrat. Klici funkcij (»sin(x)«) so en sam faktor.
export function neokrajsano(sym) {
  let s = String(sym).replace(/\s+/g, "").replace(/\^/g, "**");
  if (((s.match(/(?<![a-zA-Z])C(?![a-zA-Z])/g) || []).length) > 1) return true;
  if (/\(\([^()]*\)\)/.test(s)) return true;
  // klici funkcij → Φk (njihovi argumenti ostanejo nedotaknjeni)
  const klici = [];
  for (let k = 0; k < 20; k++) {
    const m = /[a-zA-Z]{2,}\(/.exec(s);
    if (!m) break;
    let d = 0;
    let j = m.index + m[0].length - 1;
    for (; j < s.length; j++) {
      if (s[j] === "(") d++;
      else if (s[j] === ")" && --d === 0) break;
    }
    klici.push(s.slice(m.index, j + 1));
    s = s.slice(0, m.index) + `Φ${klici.length - 1}Ψ` + s.slice(j + 1);
  }
  s = s.replace(/(\d)(?=[a-zA-Z(Φ])/g, "$1*").replace(/([a-zA-ZΨ)])(?=[a-zA-Z(\dΦ])/g, "$1*").replace(/Φ\*(\d+)\*?Ψ/g, "Φ$1Ψ");
  const vrh = (x, znaki) => {
    const out = [];
    let d = 0;
    let z = 0;
    for (let i = 0; i < x.length; i++) {
      const c = x[i];
      if (c === "(") d++;
      else if (c === ")") d--;
      else if (!d && znaki.includes(c)) {
        if (c === "*" && (x[i + 1] === "*" || x[i - 1] === "*")) continue;
        if ((c === "+" || c === "-") && (i === 0 || /[*/(eE]/.test(x[i - 1]))) continue;
        out.push([x.slice(z, i), x[i - 1] === undefined ? "" : c]);
        z = i + 1;
      }
    }
    out.push([x.slice(z), ""]);
    return out;
  };
  const kljuc = (g) => {
    const pol = polinom(g);
    return pol ? [...pol.entries()].sort().join(";") : g;
  };
  const clenNeokrajsan = (clen) => {
    // faktorji: [besedilo, v imenovalcu?]; enočlenski oklepaj se razpre
    const fak = [];
    const razpri = (x, imen) => {
      let prej = "*";
      for (const [f, ločilo] of vrh(x.replace(/^[-+]/, ""), "*/")) {
        const v = prej === "/" ? !imen : imen;
        prej = ločilo || prej;
        const m = /^\((.*)\)(?:\*\*(\d+))?$/.exec(f);
        if (m && vrh(m[1].replace(/^[-+]/, ""), "+-").length === 1 && !m[2]) razpri(m[1], v);
        else fak.push([f, v]);
      }
    };
    razpri(clen, false);
    const st = (imen) => fak.filter(([f, v]) => v === imen && /^\d+(?:\.\d+)?$/.test(f)).map(([f]) => +f);
    if (st(false).length > 1 || st(true).length > 1) return true;
    const [a, b] = [st(false)[0], st(true)[0]];
    if (Number.isInteger(a) && Number.isInteger(b) && gcd(a, b) !== 1) return true;
    const osnova = (f) => {
      const m = /^\((.*)\)(?:\*\*\d+)?$/.exec(f);
      if (m) return "(" + kljuc(m[1]);
      return f.replace(/\*\*\d+$/, "");
    };
    const zgoraj = fak.filter(([f, v]) => !v && !/^\d/.test(f)).map(([f]) => osnova(f));
    const spodaj = fak.filter(([f, v]) => v && !/^\d/.test(f)).map(([f]) => osnova(f));
    if (zgoraj.some((f) => spodaj.includes(f))) return true;
    // vsota v števcu, ki ima skupen faktor z imenovalcem (»(2x^2 + 3x)/x«)
    for (const [f, v] of fak) {
      const m = !v && /^\((.*)\)$/.exec(f);
      const pol = m && polinom(m[1]);
      if (!pol || pol.size < 2) continue;
      if (spodaj.some((g) => /^[a-zA-Z]$/.test(g) && [...pol.keys()].every((k) => k.includes(g)))) return true;
    }
    if (new Set(zgoraj).size !== zgoraj.length || new Set(spodaj).size !== spodaj.length) return true;
    return false;
  };
  for (const [clen] of vrh(s, "+-")) if (clen && clenNeokrajsan(clen)) return true;
  return false;
}
// Oklepaji v končnem zapisu (deseti pregled): vsota v najglobljem oklepaju mora biti poenostavljena (»(x + 1 - x)«),
// oklepaj z notranjim oklepajem in vsoto na svoji ravni ni končen (»((x + 1) - x)«, »(2x·x - (x^2 + 1))«).
export function skupineKoncne(sym) {
  const s = String(sym).replace(/\s+/g, "").replace(/\^/g, "**");
  const sklad = [];
  for (let i = 0; i < s.length; i++) {
    if (s[i] === "(") sklad.push({ od: i, notranji: false, funkcija: /[a-zA-Z]{2}$/.test(s.slice(0, i)) });
    else if (s[i] === ")") {
      const g = sklad.pop();
      if (!g) return false;
      // argument funkcije (»sin(x)«) ni notranji oklepaj vsote
      if (sklad.length && !g.funkcija) sklad.at(-1).notranji = true;
      const vsebina = s.slice(g.od + 1, i);
      // vsota na ravni tega oklepaja (ne v notranjih oklepajih, ne predznak na začetku ali za *, /, **)
      let globina = 0;
      let vsota = false;
      for (let j = 0; j < vsebina.length; j++) {
        const c = vsebina[j];
        if (c === "(") globina++;
        else if (c === ")") globina--;
        else if (!globina && (c === "+" || c === "-") && j > 0 && !/[*/(eE]/.test(vsebina[j - 1])) vsota = true;
      }
      if (!vsota) continue;
      if (g.notranji) return false;
      if (/[a-zA-Z]/.test(vsebina) && !/[a-zA-Z]{2}/.test(vsebina) && !poenostavljeno(vsebina)) return false;
    }
  }
  return !sklad.length;
}
// Končna številska vrednost (določen integral, teme): okrajšana oblika ali izraz brez očitnega ostanka (»e - 1«, »ln 2«).
// Zapis le iz števil, korenov in operacij (»9 - 1«, »2√18«, »8/3 - 1/3«, »\frac{27}{3}«) mora biti okrajšano število; kotne
// funkcije števila (»cos 60°«) niso izračunane (deveti pregled).
export const vrednostKoncna = (p) => {
  if (steviloKoncno(p)) return true;
  const z = izTeX(p).replace(/\s+/g, "");
  if (/^[-+\d.,/*·()√^]*$/.test(z.replace(/sqrt/g, "√"))) return false;
  if (/(?:sin|cos|tan|tg|cot|ctg)\s*\(?\s*[-+]?\d/.test(z)) return false;
  if (posebnaVrednost(p)) return false;
  return !neizracunano(p) && !/[-+]\s*0\s*$/.test(p);
};

export function koncnaOblika(n, p, sym) {
  const naloga = String(n.izraz || "").replace(/\s+/g, "");
  if (String(sym).replace(/\s+/g, "") === naloga) return false;
  // neizračunan ostanek ali neokrajšan člen (»2·x + x^0«, »−1 + 0i«, »(x + 1)(1 + x)«; enajsti pregled)
  if (/[-+]\s*0\s*\*?\s*i(?![a-zA-Z])/.test(String(sym))) return false;
  if (n.vrsta !== "vrednost" && (neizracunano(p) || neokrajsano(sym))) return false;
  if (n.vrsta === "vrednost") {
    // »Poenostavi 3^6 · 3^3« → »3^9«: ena potenca je zahtevana oblika
    if (/poenostav/iu.test(n.besedilo) && /^[-+]?\d+\^\(?\d+\)?$/.test(izTeX(p).replace(/\s+/g, ""))) return true;
    if (/racionaliz/iu.test(n.besedilo) && /√[^/]*\/[^/]*√|\/\s*\(?[^/]*√/.test(izTeX(p))) return false;
    return steviloKoncno(p);
  }
  if (n.vrsta === "razstavi") return polnoRazstavljeno(sym);
  // ulomljen izraz s spremenljivko v imenovalcu: okrajšan rezultat brez pogoja (»x ≠ 1«) ni cel odgovor (dvanajsti pregled)
  if (n.vrsta === "izraz" && /\/\s*\(?[^/]*[a-zA-Z]/.test(String(n.izraz || "")) && !/≠|!=|\\ne/.test(p)) return false;
  if (n.vrsta === "izraz") return poenostavljeno(sym);
  return true;
}
// Zaokrožen rezultat je odgovor le, ko naloga zaokroževanje zahteva ali je točna vrednost iracionalna (vsaj 2 decimalki).
export function dovoliZaokrozitev(n) {
  // le, ko naloga zaokroževanje zahteva (šesti pregled: »Izračunaj √50.« → »7,07« ni odgovor v zahtevani obliki)
  return /zaokro|decimal|približ|na \d+ mest/iu.test(n.besedilo) && !/okrajš|racionaliz|poenostav|razstav/iu.test(n.besedilo);
}

// »a / x(x+3)«, »1/2x«: deljenje s produktom brez oklepaja je dvoumno.
export const dvoumnoDeljenje = (p) => /\/\s*(?:\d+(?:[.,]\d+)?\s*[a-zA-Z(√]|[a-zA-Z]\s*\(|(?!(?:sin|cos|tan|tg|cot|ctg|log|ln|lg|sqrt|exp|arc)[^a-zA-Z])[a-zA-Z]\s*[a-zA-Z√])/.test(p);

// Razstavljen izraz: produkt (ali potenca) na vrhu, brez + ali - zunaj oklepajev (razen predznaka spredaj).
export function razstavljeno(sym) {
  let d = 0;
  const s = String(sym).replace(/^\s*-/, "");
  for (let i = 0; i < s.length; i++) {
    const c = s[i];
    if (c === "(") d++;
    else if (c === ")") d--;
    else if (d === 0 && (c === "+" || c === "-") && i > 0 && !/[eE^(*]/.test(s[i - 1].trim() ? s[i - 1] : s[i - 2] || "")) return false;
  }
  return /[()]/.test(s);
}

const ubeziX = (s) => String(s).replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
// Argument arkus tangensa (ali kotangensa) z neznanko v imenovalcu ali s tangensom v njem: primitivna funkcija ima
// lahko skok (enaindvajseti pregled); tangens v argumentu (»arctan(tan(x/2)/√3)«) prav tako.
export function arctanSkok(p, x) {
  const t = String(p).replace(/\s+/g, "");
  const xr = new RegExp(`(?<![a-zA-Z])${ubeziX(x)}(?![a-zA-Z])`);
  for (const m of t.matchAll(/(?:arctan|arctg|atan|arccot|arcctg|acot)/g)) {
    let i = m.index + m[0].length;
    let arg = "";
    if (t[i] === "(") {
      let g = 0;
      for (; i < t.length; i++) {
        if (t[i] === "(") g++;
        if (t[i] === ")") g--;
        arg += t[i];
        if (g === 0) break;
      }
    } else arg = (/^[^+\-*/]+/.exec(t.slice(i)) || [""])[0];
    if (/(?<![a-z])(?:tan|tg|cot|ctg)/.test(arg)) return true;
    const deli = arg.split("/");
    if (deli.slice(1).some((d) => xr.test(d))) return true;
  }
  return false;
}

// Besede inštruktorja, ki ne spremenijo vprašanja (»Odlično, kar izračunaj.«); iz sodba-cas.js (varovalo velikosti).
// Brez »katera/kateri/katere« in »a« (»Katera rešitev torej?«, »Katere torej?«, »Koliko je a?«: izbira ali druga
// količina; devetindvajseti pregled).
export const TUTOR_NEVTRALNE = new Set(("kaj dobiš dobite dobil dobila dobimo dobiva kako bi nadaljeval nadaljevala nadaljuješ nadaljuj " +
  "nadaljujva začel začela začneš začni pokaži pokažeš odlično dobro super lepo prav tako točno je to kar izračunaj izračunaš " +
  "reši rešiš rezultat končni končno odgovor poskusi poskusiš zdaj naprej lahko mi poveš povej napiši ali si da " +
  "pravilno ok okej no torej res kajne tvoj tvoja tvoje rešitev rešitve celotno do konca in pa kakšen kakšna kakšno kakšne " +
  "kakšni gremo še koliko ga jo sedaj ti postopek nalogo so razstavi razstaviti razstaviš izračunati rešiti " +
  "poenostavi poenostaviti odvajaj odvajati integriraj integrirati").split(/\s+/));
// Inštruktorjevo sporočilo pred sodbo na poznejšem sporočilu: le nevtralne besede, besede koraka in besede naloge.
// »Podvoji desno stran.«, »Tista z minusom?«, »Which solution is positive?«: drugo vprašanje, brez sodbe (43. pregled)
const KORAK_BESEDE = /^(?:prenesi|preneseš|prenesemo|deli|deliš|delimo|pomnoži|pomnožiš|množi|odštej|odšteješ|prištej|prišteješ|razširi|razširiš|zapiši|zapišeš|izpostavi|izpostaviš|uredi|urediš|združi|združiš|seštej|sešteješ|odpravi|odpraviš|vstavi|vstaviš|uporabi|uporabiš|preveri|preveriš|nadaljuj|poglej|razmisli|kateri|katero|katerega|pravil[oa]|obrazec|obrazca|formul[oa]|obe|oba|strani|stran|levo|desno|levi|desni|enačb[aeo]|neenačb[aeo]|izraz|izraza|člen|člene|členov|neznank[aeo]|na|z|s|v|iz|za|po|pri|od|do|ga|jo|jih|tega|tem|najprej|potem|nato|sedaj|bo|ki|moraš|bravo|skoraj|korak|koraku|naslednji|dalje|ulomek|ulomke|ulomka|imenovalec|imenovalcem|imenovalca|števec|števca|oklepaj|oklepaje|oklepajev|odpri|skupni|skupnim|odvod|odvoda|pravilu|verižno|kvocienta|produkta|substitucijo|vietovo|vietovi|diskriminanto|obrazcu|kvadratno|kot|ko|se|sta|ima|imata|pod|kje|tam|o|te|ter|velja|veljati|mora|pomeni|glasi|enak|isti|istega|sam|vsak|vsakim|glede|narediš|potenc\p{L}*|pravil\p{L}*|obrazc\p{L}*|odvod\p{L}*|integral\p{L}*|stranema|obema|obeh|skupn\p{L}*|števil[ao]?|podatk\p{L}*|člen\p{L}*|katerem|sestavljen\p{L}*|funkcij\p{L}*|komponent\p{L}*|imenoval\p{L}*|števc\p{L}*|kvadratom|binoma|okrajšaš|okrajšaj|diskriminant\p{L}*|vietov\p{L}*|zmnožek|zmnoži|koordinat\p{L}*|temen\p{L}*|parabol\p{L}*|logaritm\p{L}*|osnov\p{L}*|kvadrant\p{L}*|sinus\p{L}*|kosinus\p{L}*|izrek\p{L}*|predznak\p{L}*|tangens\p{L}*|izenači|izenačiš|uvedi|spremenljivk\p{L}*|splošn\p{L}*|aritmetičn\p{L}*|geometrijsk\p{L}*|zaporedj\p{L}*|izraziš|izrazi|pretvori|pretvoriš|ploščin\p{L}*|stranic\p{L}*|vmesni|smerni|koeficient\p{L}*|dopolni|popoln\p{L}*|sredin\p{L}*|absolutn\p{L}*|vrednost\p{L}*|konjugiran\p{L}*|potencira\p{L}*|eksponent\p{L}*|dogod\p{L}*|izid\p{L}*|ugodn\p{L}*|kvadra|kocke|prostornin\p{L}*|enot[ia]|dolžin\p{L}*|obrestovanj\p{L}*|obrestn\p{L}*|zaporedja|desetišk\p{L}*|logaritmiraj|lotil|pomagal|ulomljen\p{L}*|eksponentom|prehod|kotu|osjo|ni|ne|čisto|napaka|napako|napak|narobe|enkrat|spet|preden|nadaljujeva|nadaljujmo|tudi|vedno|ju|si|sem|smo|mi|me|nam|zakaj|imaš|imamo|veš|vidiš|opaziš|misliš|meniš|sledi|pravilen|pravilna|zdi|poskusiva|poskusimo|dajva|daj|pomisli|spomni|spomnimo|pozorno|natančno|pazljivo|naredil|naredila|izračunal|izračunala|zapisal|zapisala|dobil|dobila|vstavljanjem|zbereš|zberi|preoblikuj|preoblikuješ|izrazimo|računaj|računaš|izračunajmo|rešimo|rešujeva|poglejva|poglejmo|uredimo|delimo)$/iu;
// vprašanje (»Kateri x ni rešitev?«, »Kaj dobiš na desni?«, »Kaj mora veljati za x?«, »Kaj dobiš z obrazcem?«): brez besed, ki
// izberejo del ali drugo količino; gol ukaz z eno besedo (»Zmnoži.«) je lahko le del računa (44. pregled)
const NEVARNE_V_VPRASANJU = /^(?:velja|veljati|mora|moraš|absolutn\p{L}*|konjugiran\p{L}*|levi|desni|levo|desno|stran|strani|stranema|kateri|katera|katero|katerega|obrazec|obrazca|obrazcem|obrazcu|formul\p{L}*|odvod\p{L}*|integral\p{L}*|vrednost\p{L}*|ni|ne|narobe|pravilen|pravilna|člen\p{L}*|izraz\p{L}*|del)$/iu;
// Matematika inštruktorja zunaj $…$ (»Koliko je \\(\\sqrt{64}\\)?«, »Koliko je x₁?«, »Reši 3x = 6.«, »z »+««): brez sodbe,
// ker vprašanja po delu ali drugi enačbi beremo le v $…$ (45. pregled)
export const matematikaZunaj = (t) => /[0-9=+\-−/^√∛²³¹⁰-⁹₀-₉₊₋½⅓⅔¼¾⅛π°∫∑∏≤≥<>±·×÷\\|]/u.test(String(t || "").replace(/\$\$[^$]*\$\$|\$[^$]*\$/g, " "));
// Več vrednosti brez enačaja pri nalogi brez enačbe (»9/12 in 2/12« pri »Izračunaj 3/4 + 1/6«): vmesni korak, ne odgovor (45. pregled)
export const vecVrednosti = (text, naloga) => {
  const t = izTeX(String(text || "")).replace(/\$/g, " ");
  return !/[=<>≤≥]|reši|ničl|rešitv/iu.test(String(naloga || "")) && !/[=<>≤≥]/.test(t) &&
    (/\d[^,;]*?(?:\s+(?:in|ter|pa|oziroma|ozr|ali|nato|potem)\s+|,\s+|;\s*|\s*[→⇒]\s*|\s*\n\s*)[^,;]*?\d/iu.test(t) || /\d\s*\/\s*\d+(?:,|\s+\/\s+)\d+\s*\//.test(t)) &&
    (t.match(/\p{L}{2,}/gu) || []).every((w) => /^(?:in|ter|pa|oziroma|ozr|ali|nato|potem|prv\p{L}*|drug\p{L}*|dobim|dobimo|je|sta)$/iu.test(w));
};
// Sestavljena računska naloga (vsota ali razlika več členov, koeficient pred funkcijo, oklepajem ali |…|: »|3 - 4i| + 2«,
// »2 tg 45°«, »12/18 + 1/6«, »∫ (3x^2 + 2x) dx«, »f(x) = x^2 sin x + 3x«): namig ali ukaz inštruktorja je lahko za en člen,
// zato sodimo le po splošnem vprašanju (46. pregled)
export function sestavljena(besedilo) {
  let t = izTeX(String(besedilo || "")).replace(/\$/g, " ");
  const f = /(?:^|[^<>≤≥=])\b[a-z]\s*\(\s*x\s*\)\s*=\s*([^.;]+)/u.exec(t);
  t = f ? f[1] : t.replace(/^\s*(?:(?!(?:tg|tan|sin|cos|ctg|cot|ln|lg|log)(?!\p{L}))\p{L}{2,}[\s:,]*)+/u, "");
  t = t.replace(/∫(?:_\S+\s*\^?\S*)?/g, " ").replace(/\bd[x-z]\b/g, " ").replace(/^\s*od\s+\S+\s+do\s+\S+/u, " ").replace(/[.\s]+$/u, "").trim();
  for (let i = 0, g = 0; t[0] === "(" && i < t.length; i++) {
    g += t[i] === "(" ? 1 : t[i] === ")" ? -1 : 0;
    if (g === 0) { if (i === t.length - 1) { t = t.slice(1, -1).trim(); i = -1; } else break; }
  }
  if (/^-?\d+(?:[.,]\d+)?\s*(?:\|[^|]*\||(?:tg|tan|sin|cos|ctg|ln|lg|log\S*)\s*\S+|√\s*\S+|\([^()]*\))$/u.test(t)) return true;
  // vsota ali razlika, dve ali več računskih operacij (»12/18 · 3/4«, »(1+i)/(1-i) · 2«) ali |…| ob čem drugem (»|3-4i| · 2«, »|3-4i|^2«)
  let g = 0, abs = false, prej = false, ops = 0;
  for (const c of t) {
    if (c === "(" || c === "[" || c === "{") g++;
    else if (c === ")" || c === "]" || c === "}") g--;
    else if (c === "|") abs = !abs;
    else if (/[+\-−]/.test(c) && g === 0 && !abs && prej) return true;
    else if (/[*/·:×÷]/.test(c) && g === 0 && !abs) ops++;
    if (!/\s/.test(c)) prej = !/[+\-−*/^·:×÷(]/.test(c);
  }
  return ops >= 2 || /[*·:×÷]/.test(t.replace(/\([^()]*\)/g, "")) || (/\|/.test(t) && !/^\|[^|]*\|$/.test(t));
}
// Splošno vprašanje: le nevtralne besede, besede naloge in imena cele naloge (»Zapiši odvod.«, »Kako zdaj izračunaš določeni
// integral?«, »Odvajaj člen za členom.«)
const CELOTA = /^(?:zapiši|zapišeš|odvod|odvoda|integral|določen\p{L}*|nedoločen\p{L}*|izraz|izraza|vrednost)$/iu;
export const splosenTutor = (t, besediloNaloge) => {
  const nal = new Set((izTeX(String(besediloNaloge || "")).match(/\p{L}+/gu) || []).map((w) => w.toLowerCase()));
  const r = String(t || "").replace(/\$[^$]*\$/g, " ").replace(/člen\p{L}*\s+za\s+člen\p{L}*/giu, " ");
  return !matematikaZunaj(t) && (r.match(/\p{L}+/gu) || []).every((w) => TUTOR_NEVTRALNE.has(w.toLowerCase()) || nal.has(w.toLowerCase()) || CELOTA.test(w));
};
// Ukaz za podoperacijo (»Zmnoži ulomka.«, »Izračunaj absolutno vrednost.«, »Odvajaj odvod.«): le del računa, razen če je beseda
// v nalogi (45. pregled)
const PODOPERACIJA = /^(?:zmnož\p{L}*|množ\p{L}*|pomnož\p{L}*|sešte\p{L}*|seštej|odšte\p{L}*|odštej|prište\p{L}*|prištej|absolutn\p{L}*|konjugiran\p{L}*|vsot\p{L}*|razlik\p{L}*)$/iu;
// »Zmnoži vsak člen z vsakim.« pri nalogi, ki je le zmnožek oklepajev, je cela naloga
const celZmnozek = (t, nal) => /vsak\p{L}*\s+člen\p{L}*\s+z\s+vsakim/iu.test(t) && /^(?:\([^()]*\))+\.?$/u.test(String(nal).replace(/^[^(]*/u, "").replace(/\s+/g, ""));
// tudi v namigu o metodi (»Kako izračunaš absolutno vrednost?«, »Uporabi obrazec za absolutno vrednost.«)
export function podoperacija(t, besediloNaloge) {
  const nal = new Set((izTeX(String(besediloNaloge || "")).match(/\p{L}+/gu) || []).map((w) => w.toLowerCase()));
  const zmnozek = celZmnozek(String(t || ""), besediloNaloge);
  return /odvod\p{L}*\s+odvod|odvaj\p{L}*\s+odvod/iu.test(String(t)) || (String(t || "").replace(/\$[^$]*\$/g, " ").match(/\p{L}+/gu) || [])
    .some((w) => PODOPERACIJA.test(w) && !nal.has(w.toLowerCase()) && !(zmnozek && /^(?:zmnož|množ|pomnož)/iu.test(w)) &&
      !(/^absolutn/iu.test(w) && /\|/.test(besediloNaloge)) && !(/^konjugiran/iu.test(w) && /[/÷]|[\d)]\s*:\s*[\d(]/.test(besediloNaloge)));
}
export function zaprtTutor(t, besediloNaloge) {
  if (matematikaZunaj(t) || /odvod\p{L}*\s+odvod|odvaj\p{L}*\s+odvod/iu.test(String(t))) return false;
  const zmnozek = celZmnozek(String(t || ""), besediloNaloge);
  const nal = new Set((izTeX(String(besediloNaloge || "")).match(/\p{L}+/gu) || []).map((w) => w.toLowerCase()));
  const proza = String(t || "").replace(/\$[^$]*\$/g, " ").replace(/\\\(.*?\\\)/g, " ");
  const vprasanje = /\?/.test(proza) || /^\s*(?:\p{L}+[.!,]\s+){0,2}(?:kaj|kateri|katera|katero|kako|kje|koliko|kolikšn\p{L}*|kakšn\p{L}*|ali|zakaj|kdaj)(?!\p{L})/iu.test(proza);
  const besede = proza.match(/\p{L}+/gu) || [];
  if (besede.length === 1 && !/\$/.test(String(t)) && !TUTOR_NEVTRALNE.has(besede[0].toLowerCase())) return false;
  const sme = (w) => TUTOR_NEVTRALNE.has(w.toLowerCase()) || nal.has(w.toLowerCase()) || (KORAK_BESEDE.test(w) && !(PODOPERACIJA.test(w) && !(zmnozek && /^(?:zmnož|množ|pomnož)/iu.test(w))) && !(vprasanje && NEVARNE_V_VPRASANJU.test(w)));
  return besede.every(sme);
}
// »Na dve decimalki natančno, koliko je $…$?«: besedilo pred »koliko je« v isti povedi mora biti iz zaprtega seznama
// (osemindvajseti pregled)
export function neutralnaPredpona(prevTutor, re) {
  const tail = String(prevTutor || "").trim().slice(-300);
  const m = re.exec(tail);
  if (!m) return true;
  const pred = tail.slice(0, m.index).split(/(?<=[.!?])\s+/).at(-1) || "";
  return !/[$\d=<>+*/^√∫]/.test(pred) && (pred.match(/\p{L}+/gu) || []).every((w) => TUTOR_NEVTRALNE.has(w.toLowerCase()));
}
