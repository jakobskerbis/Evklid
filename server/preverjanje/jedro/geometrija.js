// Koordinatna geometrija in vektorji (katalog RIC 4.9, 4.8): iz besedila naloge prebere točke »A(1, 2)« in vektorje
// »a = (1, 2, 3)«, iz ključne besede pa, kaj naloga sprašuje (razdalja, razpolovišče, ploščina trikotnika, smerni
// koeficient, vektor AB, dolžina vektorja, skalarni produkt, kot med vektorjema). Vrednosti so točne (vrednosti.js).
// Ko naloga omenja več vprašanj, ali točk ne prebere natanko: napaka (brez sodbe).
import { vrednost, enakaVrednost, preveriZaokrozitev } from "./vrednosti.js";

const LEAN = Object.freeze({
  razdalja: ["xy_001"],
  razpolovisce: ["xy_001"],
  ploscina: ["xy_003"],
  naklon: ["fun_012"],
  vektorAB: ["vec_002"],
  dolzina: ["vec_002"],
  skalarni: ["vec_005"],
  kot: ["vec_005"],
});
const VPRASANJA = [
  ["razdalja", /razdalj/i],
  ["razpolovisce", /razpolovi[šs]/i],
  ["ploscina", /plo[šs][čc]in\w* trikotnik/i],
  ["naklon", /smern\w* koeficient|naklon/i],
  ["skalarni", /skalarn\w* produkt/i],
  ["kot", /kot\w* med vektorjema/i],
  ["dolzina", /dol[žz]in\w* vektorja/i],
  ["vektorAB", /vektor\w*\s+(?:\\vec\s*)?[A-Z]{2}\b|koordinat\w* vektorja\s+[A-Z]{2}/i],
];

// ---------- majhna algebra vrednosti (Map) ----------
const V = (s) => vrednost(String(s));
const plus = (a, b) => V(`(${zapis(a)}) + (${zapis(b)})`);
// izraz nazaj v besedilo za vrednost(): členi q·√m·π^k
function zapis(a) {
  if (!a.size) return "0";
  return [...a]
    .map(([key, q]) => {
      const [m, k] = key.split("|");
      return `(${q[0]}/${q[1]})${m === "1" ? "" : `*sqrt(${m})`}${Number(k) ? `*π^(${k})` : ""}`;
    })
    .join(" + ");
}
const raz = (a, b) => V(`(${zapis(a)}) - (${zapis(b)})`);
const krat = (a, b) => V(`(${zapis(a)}) * (${zapis(b)})`);
const kvadrat = (a) => krat(a, a);
const koren = (a) => V(`sqrt(${zapis(a)})`);
const pol = (a) => V(`(${zapis(a)}) / 2`);

// ---------- branje ----------
function koordinate(niz) {
  // »A(1,5; 2)«: podpičje loči, vejica je decimalna; brez podpičja je vejica ločilo, a le enotno zapisana
  // (»A(1, 2)« ali »A(1,2)«); mešano »A(1,5, 2)« je dvoumno
  if (!niz.includes(";")) {
    const zRazmikom = (niz.match(/,\s/g) || []).length;
    const vseh = (niz.match(/,/g) || []).length;
    if (zRazmikom && zRazmikom !== vseh) throw Error("dvoumne koordinate");
  }
  const deli = (niz.includes(";") ? niz.split(";") : niz.split(",")).map((d) => d.trim());
  if (deli.length < 2 || deli.length > 3 || deli.some((d) => !d)) throw Error("koordinate");
  return deli.map((d) => V(d.replace(/,/g, ".")));
}
function tocke(besedilo) {
  const out = new Map();
  for (const m of besedilo.matchAll(/\b([A-Z])\s*\(\s*([^()]+?)\s*\)/g)) {
    if (out.has(m[1])) throw Error("točka dvakrat");
    out.set(m[1], koordinate(m[2]));
  }
  return out;
}
function vektorji(besedilo) {
  const out = new Map();
  for (const m of besedilo.matchAll(/(?:\\vec\s*|\b)([a-z])\s*=\s*\(\s*([^()]+?)\s*\)/g)) out.set(m[1], koordinate(m[2]));
  return out;
}

// ---------- računanje ----------
const dolzina2 = (u) => u.reduce((s, c) => plus(s, kvadrat(c)), new Map());
const razlika = (A, B) => B.map((b, i) => raz(b, A[i]));
const skalarni = (u, w) => u.reduce((s, c, i) => plus(s, krat(c, w[i])), new Map());
// kot iz kosinusa: samo »lepi« koti (0°, 30°, 45°, 60°, 90°, 120°, 135°, 150°, 180°)
const LEPI = [
  [0, "1"],
  [30, "sqrt(3)/2"],
  [45, "sqrt(2)/2"],
  [60, "1/2"],
  [90, "0"],
  [120, "-1/2"],
  [135, "-sqrt(2)/2"],
  [150, "-sqrt(3)/2"],
  [180, "-1"],
];

function izracunaj(naloga) {
  const vpr = VPRASANJA.filter(([, re]) => re.test(naloga)).map(([k]) => k);
  if (vpr.length !== 1) throw Error("vprašanje");
  const [k] = vpr;
  const T = tocke(naloga);
  const W = vektorji(naloga);
  const dveTocki = () => {
    if (T.size !== 2) throw Error("točke");
    const [A, B] = [...T.values()];
    if (A.length !== B.length) throw Error("dimenzija");
    return [A, B];
  };
  const dvaVektorja = () => {
    if (W.size === 2) return [...W.values()];
    if (T.size === 3 && W.size === 0) throw Error("vektorja");
    throw Error("vektorja");
  };
  switch (k) {
    case "razdalja": {
      const [A, B] = dveTocki();
      return { k, v: koren(dolzina2(razlika(A, B))), dane: [...T.keys()] };
    }
    case "razpolovisce": {
      const [A, B] = dveTocki();
      return { k, tocka: A.map((a, i) => pol(plus(a, B[i]))), dane: [...T.keys()] };
    }
    case "ploscina": {
      if (T.size !== 3) throw Error("točke");
      const [A, B, C] = [...T.values()];
      if (A.length !== 2 || B.length !== 2 || C.length !== 2) throw Error("ravnina");
      const u = razlika(A, B);
      const w = razlika(A, C);
      const d = raz(krat(u[0], w[1]), krat(u[1], w[0]));
      // točke na premici: »trikotnik ne obstaja« ali ploščina 0, odvisno od dogovora: brez sodbe
      if (!d.size) throw Error("izrojen trikotnik");
      return { k, v: pol(koren(kvadrat(d))) };
    }
    case "naklon": {
      const [A, B] = dveTocki();
      if (A.length !== 2) throw Error("ravnina");
      const dx = raz(B[0], A[0]);
      if (!dx.size) throw Error("navpična premica");
      if (dx.size !== 1) throw Error("deljenje");
      return { k, v: V(`(${zapis(raz(B[1], A[1]))}) / (${zapis(dx)})`) };
    }
    case "vektorAB": {
      const m = /([A-Z])([A-Z])\b/.exec(naloga.match(/vektor\w*\s+(?:\\vec\s*)?([A-Z]{2})|koordinat\w* vektorja\s+([A-Z]{2})/i)?.slice(1).find(Boolean) || "");
      if (!m || !T.has(m[1]) || !T.has(m[2])) throw Error("točke");
      return { k, tocka: razlika(T.get(m[1]), T.get(m[2])), ime: m[1] + m[2] };
    }
    case "dolzina": {
      const ime = /dol[žz]in\w* vektorja\s+(?:\\vec\s*)?([a-z])\b/i.exec(naloga)?.[1];
      const u = ime && W.get(ime);
      if (!u) throw Error("vektor");
      return { k, v: koren(dolzina2(u)), ime };
    }
    case "skalarni": {
      const [u, w] = dvaVektorja();
      if (u.length !== w.length) throw Error("dimenzija");
      return { k, v: skalarni(u, w) };
    }
    case "kot": {
      const [u, w] = dvaVektorja();
      if (u.length !== w.length) throw Error("dimenzija");
      const n = dolzina2(u);
      const m = dolzina2(w);
      if (!n.size || !m.size) throw Error("ničelni vektor");
      // cos φ = u·w / (|u||w|); |u||w| = √(n·m)
      const im = koren(krat(n, m));
      if (im.size !== 1) throw Error("deljenje");
      const c = V(`(${zapis(skalarni(u, w))}) / (${zapis(im)})`);
      const lep = LEPI.find(([, s]) => enakaVrednost(V(s), c));
      if (!lep) throw Error("kot ni lep");
      return { k, stopinje: lep[0] };
    }
    default:
      throw Error("vprašanje");
  }
}

// { izid: enako | napaka, lean }
export function primerjajGeometrijo(naloga, odgovor) {
  const r = izracunaj(String(naloga));
  const lean = LEAN[r.k];
  const s = String(odgovor).trim().replace(/[.!]+$/, "");
  // oznaka v odgovoru: le take, ki ustrezajo vprašanju; sicer brez sodbe (»BA = (3, 4)« za AB)
  const oz = /^\s*(\\vec\s*\{?[A-Za-z]+\}?|\|[A-Za-z]+\||[A-Za-z]\w*)\s*[=(]/.exec(s);
  if (oz) {
    const [P1, P2] = r.dane || [];
    const DOVOLJENE = { razdalja: ["d", `|${P1}${P2}|`, `|${P2}${P1}|`, `d(${P1},${P2})`], ploscina: ["S", "P", "p"], naklon: ["k"], dolzina: ["d"], skalarni: [], kot: ["φ", "α", "kot"] };
    const ime = oz[1].replace(/\s+/g, "");
    const ok = r.k === "vektorAB" ? new RegExp(`^(?:\\\\vec\\{?)?${r.ime || "AB"}\\}?$`).test(ime) : r.k === "razpolovisce" ? /^[A-Z]$/.test(ime) && !(r.dane || []).includes(ime) : (DOVOLJENE[r.k] || []).includes(ime) || (r.k === "dolzina" && ime === `|${r.ime}|`);
    if (!ok) throw Error("oznaka ne ustreza vprašanju");
  }
  if (r.tocka) {
    const m = /^(?:[A-Za-z]\w*\s*=\s*)?(?:[A-Z]\s*)?(?:\\vec\s*[A-Za-z]+\s*=\s*)?\(\s*([^()]+?)\s*\)$/.exec(s);
    if (!m) throw Error("odgovor");
    const c = koordinate(m[1]);
    // druga razsežnost je lahko le drugače prebrana vejica (»(2,5,3)«): brez sodbe
    if (c.length !== r.tocka.length) throw Error("razsežnost odgovora");
    return { izid: c.every((x, i) => enakaVrednost(x, r.tocka[i])) ? "enako" : "napaka", lean };
  }
  if (r.k === "kot") {
    const m = /^(?:[φαβγ]|kot)?\s*=?\s*(\d+(?:[.,]\d+)?)\s*°$/.exec(s);
    if (!m) throw Error("odgovor");
    return { izid: Number(m[1].replace(",", ".")) === r.stopinje ? "enako" : "napaka", lean };
  }
  const v = V(s.replace(/^[A-Za-z|][\w|]*\s*=\s*/, "").replace(/(\d),(\d)/g, "$1.$2"));
  if (enakaVrednost(v, r.v)) return { izid: "enako", lean };
  if (/\d[.,]\d/.test(s)) throw Error("decimalni odgovor: morda zaokrožitev");
  preveriZaokrozitev(v, r.v);
  return { izid: "napaka", lean };
}
