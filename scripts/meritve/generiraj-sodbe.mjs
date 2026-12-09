// Generator primerov za meritev sodb kode (pokritost matematičnega preverjanja, j 6. 12. 2026).
//
// Vsak primer je zgrajen OD REZULTATA NAZAJ: najprej izberemo rešitev (cela ali racionalna števila), iz nje sestavimo
// nalogo, pravilni odgovor in napačne odgovore (tipične napake: predznak, pozabljen člen, zamenjan vrstni red, manjkajoča
// rešitev, nepravilno obrnjen neenačaj). Pričakovana sodba je zato znana po konstrukciji, neodvisno od SymPy in od kode,
// ki jo merimo. Računamo z ulomki (BigInt), brez plavajoče vejice.
//
// Primer ima obliko nabora v scripts/meritve/pokritost-sodbe.mjs: { set, id, vrsta, naloga, isto, prejsnji, videno, korak,
// pricakovano, turns, podrocje }. »isto«: naloga in odgovor v istem (prvem) sporočilu (AUDIT-119); sicer naloga v prvem
// sporočilu, odgovor po inštruktorjevem vprašanju.
//
//   node scripts/meritve/generiraj-sodbe.mjs [--n 2400] [--seme 20261206] [--json pot]
//
// Nabor je deterministični (isto seme → isti primeri). Ni skriti kontrolni nabor: skriti nabor (v2-skrito.enc) ostane
// nedotaknjen in se ga ne uporablja za uglaševanje.

// --- naključje (mulberry32) ---
export function rng(seme) {
  let a = seme >>> 0;
  return () => {
    a = (a + 0x6d2b79f5) >>> 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

// --- ulomki ---
const gcd = (a, b) => {
  a = a < 0n ? -a : a;
  b = b < 0n ? -b : b;
  while (b) [a, b] = [b, a % b];
  return a;
};
export class Q {
  constructor(p, q = 1n) {
    p = BigInt(p);
    q = BigInt(q);
    if (q === 0n) throw new Error("deljenje z 0");
    if (q < 0n) [p, q] = [-p, -q];
    const g = gcd(p, q) || 1n;
    this.p = p / g;
    this.q = q / g;
  }
  add(o) { o = q(o); return new Q(this.p * o.q + o.p * this.q, this.q * o.q); }
  sub(o) { o = q(o); return new Q(this.p * o.q - o.p * this.q, this.q * o.q); }
  mul(o) { o = q(o); return new Q(this.p * o.p, this.q * o.q); }
  div(o) { o = q(o); return new Q(this.p * o.q, this.q * o.p); }
  neg() { return new Q(-this.p, this.q); }
  eq(o) { o = q(o); return this.p === o.p && this.q === o.q; }
  isInt() { return this.q === 1n; }
  sign() { return this.p > 0n ? 1 : this.p < 0n ? -1 : 0; }
  // zapis: »3«, »-3/4«; decimalno z vejico, če je končno in krajše (»1,25«)
  toString() { return this.q === 1n ? `${this.p}` : `${this.p}/${this.q}`; }
  decimalno() {
    let q2 = this.q;
    for (const f of [2n, 5n]) while (q2 % f === 0n) q2 /= f;
    if (q2 !== 1n) return null;
    let k = 0;
    let m = 1n;
    while (m % this.q !== 0n) { m *= 10n; k++; }
    const n = this.p * (m / this.q);
    const neg = n < 0n;
    const s = (neg ? -n : n).toString().padStart(k + 1, "0");
    return `${neg ? "-" : ""}${s.slice(0, s.length - k)}${k ? "," + s.slice(s.length - k) : ""}`;
  }
}
const q = (x) => (x instanceof Q ? x : new Q(x));

// --- zapis polinomov ---
// koeficienti [c0, c1, c2, …] (Q ali število) → »3x^2 - 2x + 1«
export function poli(koef, x = "x") {
  const deli = [];
  for (let i = koef.length - 1; i >= 0; i--) {
    const c = q(koef[i]);
    if (c.sign() === 0) continue;
    const abs = c.sign() < 0 ? c.neg() : c;
    const st = i === 0 ? "" : i === 1 ? x : `${x}^${i}`;
    let telo;
    if (i === 0) telo = abs.toString();
    else if (abs.eq(1)) telo = st;
    else telo = abs.isInt() ? `${abs}${st}` : `${abs}${st}`.replace(/^(\d+)\/(\d+)(.*)$/, "$1/$2 $3");
    if (!abs.isInt() && i > 0) telo = `(${abs})${st}`;
    deli.push({ z: c.sign() < 0 ? "-" : "+", telo });
  }
  if (!deli.length) return "0";
  return deli.map((d, k) => (k === 0 ? (d.z === "-" ? "-" : "") + d.telo : ` ${d.z} ${d.telo}`)).join("");
}
const mnoziPoli = (a, b) => {
  const out = Array(a.length + b.length - 1).fill(null).map(() => new Q(0));
  a.forEach((x, i) => b.forEach((y, j) => (out[i + j] = out[i + j].add(q(x).mul(q(y))))));
  return out;
};
const odvodPoli = (k) => k.slice(1).map((c, i) => q(c).mul(i + 1));
const integralPoli = (k) => [new Q(0), ...k.map((c, i) => q(c).div(i + 1))];
const vrednostPoli = (k, x) => k.reduce((s, c, i) => s.add(q(c).mul(potenca(q(x), i))), new Q(0));
const potenca = (b, n) => { let r = new Q(1); for (let i = 0; i < n; i++) r = r.mul(b); return r; };

const vez = (x, minus) => (minus && x.sign() < 0 ? `${x}`.replace("-", "−") : `${x}`);
const clen = (c, z = "") => (c.sign() < 0 ? ` - ${c.neg()}${z}` : ` + ${c}${z}`);

// --- predloge ---
// Vsaka predloga vrne { podrocje, naloga, odgovori: [{ vrsta, korak, pricakovano }] }. »korak« je učenčev odgovor
// (brez naloge); oblike (uvod, LaTeX, Unicode minus, decimalna vejica) izbere sestavljalec spodaj.
const PREDLOGE = {
  linearna(r) {
    const a = pick(r, [2, 3, 4, 5, 6, 7, -2, -3, -4, -5]);
    const x0 = int(r, -9, 9);
    const b = int(r, -12, 12) || 5;
    const c = a * x0 + b;
    const naloga = `Reši enačbo ${a === 1 ? "" : a === -1 ? "-" : a}x${b < 0 ? ` - ${-b}` : ` + ${b}`} = ${c}.`;
    const napacnaB = new Q(c + b, a); // b prenesen brez spremembe predznaka
    const odg = [
      { vrsta: "pravilen", korak: `x = ${x0}`, pricakovano: "pravilno" },
      { vrsta: "pravilen", korak: `${a}x = ${c - b}\nx = ${x0}`, pricakovano: "pravilno" },
      { vrsta: "napacen", korak: `${a}x = ${c + b}\nx = ${napacnaB}`, pricakovano: napacnaB.eq(x0) ? "pravilno" : "napacno" },
    ];
    if (x0 !== 0) odg.push({ vrsta: "napacen", korak: `x = ${-x0}`, pricakovano: "napacno" });
    // pravilen rezultat, napačen vmesni korak (»a·x = c + b«, nato vseeno »x = x0«)
    if (!napacnaB.eq(x0)) odg.push({ vrsta: "napacen_postopek", korak: `${a}x = ${c + b}\nx = ${x0}`, pricakovano: "napacno" });
    return { podrocje: "algebra", naloga, odgovori: odg };
  },
  kvadratna(r) {
    let r1 = int(r, -8, 8);
    let r2 = int(r, -8, 8);
    if (r1 === r2) r2 = r1 + pick(r, [1, 2, 3]);
    [r1, r2] = [Math.min(r1, r2), Math.max(r1, r2)];
    const k = [r1 * r2, -(r1 + r2), 1];
    const naloga = `Reši enačbo ${poli(k)} = 0.`;
    const odg = [
      { vrsta: "pravilen", korak: `x1 = ${r1}, x2 = ${r2}`, pricakovano: "pravilno" },
      { vrsta: "pravilen", korak: `(x ${r1 < 0 ? "+ " + -r1 : "- " + r1})(x ${r2 < 0 ? "+ " + -r2 : "- " + r2}) = 0\nx = ${r1} ali x = ${r2}`.replace(/\(x - 0\)/g, "x"), pricakovano: "pravilno" },
      { vrsta: "nepoln", korak: `x = ${r2}`, pricakovano: "nepopolno" },
    ];
    if (r1 !== -r2 && r1 !== 0 && r2 !== 0) odg.push({ vrsta: "napacen", korak: `x1 = ${-r1}, x2 = ${-r2}`, pricakovano: "napacno" });
    odg.push({ vrsta: "napacen", korak: `x1 = ${r1}, x2 = ${r2 + 1}`, pricakovano: r2 + 1 === r1 ? "nepopolno" : "napacno" });
    return { podrocje: "algebra", naloga, odgovori: odg };
  },
  odvod(r) {
    const n = pick(r, [2, 3, 4, 5]);
    const a = pick(r, [1, 2, 3, 4, 5, -2, -3]);
    const b = pick(r, [1, 2, 3, 5, 7, -1, -4]);
    const c = int(r, -9, 9);
    const k = Array(n + 1).fill(0);
    k[n] = a;
    k[1] = b;
    k[0] = c;
    const f = poli(k);
    const d = odvodPoli(k);
    const napacen = [...d];
    napacen[n - 1] = new Q(a); // pozabljen faktor eksponenta: (a x^n)' = a x^(n-1)
    const brezStopnje = Array(n + 1).fill(0);
    brezStopnje[n] = a * n; // eksponent ni zmanjšan: a·n·x^n
    brezStopnje[0] = b;
    const odg = [
      { vrsta: "pravilen", korak: `f'(x) = ${poli(d)}`, pricakovano: "pravilno" },
      { vrsta: "napacen", korak: `f'(x) = ${poli(napacen)}`, pricakovano: "napacno" }, // n ≥ 2: a·x^(n-1) ≠ a·n·x^(n-1)
      { vrsta: "napacen", korak: `f'(x) = ${poli(brezStopnje)}`, pricakovano: "napacno" },
    ];
    if (c !== 0) odg.push({ vrsta: "napacen", korak: `f'(x) = ${poli([c, ...d])}`, pricakovano: "napacno" }); // konstanta ostane
    return { podrocje: "analiza", naloga: `Odvajaj f(x) = ${f}.`, odgovori: odg };
  },
  odvodTrig(r) {
    const fn = pick(r, ["sin", "cos"]);
    const a = pick(r, [1, 2, 3, 5]);
    const b = pick(r, [2, 3, 4]);
    const A = a === 1 ? "" : `${a}`;
    const prav = fn === "sin" ? `${a * b}cos(${b}x)` : `-${a * b}sin(${b}x)`;
    const brezVerige = fn === "sin" ? `${A}cos(${b}x)` : `-${A}sin(${b}x)`;
    const predznak = fn === "sin" ? `-${a * b}cos(${b}x)` : `${a * b}sin(${b}x)`;
    return {
      podrocje: "analiza",
      naloga: `Odvajaj f(x) = ${A}${fn}(${b}x).`,
      odgovori: [
        { vrsta: "pravilen", korak: `f'(x) = ${prav}`, pricakovano: "pravilno" },
        { vrsta: "napacen", korak: `f'(x) = ${brezVerige}`, pricakovano: "napacno" },
        { vrsta: "napacen", korak: `f'(x) = ${predznak}`, pricakovano: "napacno" },
      ],
    };
  },
  dolocen(r) {
    const k = [int(r, -4, 4), int(r, -4, 4), pick(r, [1, 2, 3, -1])];
    const p = int(r, -2, 1);
    const qq = p + pick(r, [1, 2, 3]);
    const F = integralPoli(k);
    const v = vrednostPoli(F, qq).sub(vrednostPoli(F, p));
    const samoZgornja = vrednostPoli(F, qq);
    const obrnjeno = v.neg();
    const odg = [
      { vrsta: "pravilen", korak: `Rezultat je ${v}.`, pricakovano: "pravilno" },
      { vrsta: "napacen", korak: `Rezultat je ${obrnjeno}.`, pricakovano: obrnjeno.eq(v) ? "pravilno" : "napacno" },
    ];
    if (!samoZgornja.eq(v)) odg.push({ vrsta: "napacen", korak: `Rezultat je ${samoZgornja}.`, pricakovano: "napacno" });
    return { podrocje: "analiza", naloga: `Izračunaj ∫ od ${p} do ${qq} (${poli(k)}) dx.`, odgovori: odg };
  },
  ulomki(r) {
    const a = int(r, 1, 9), b = int(r, 2, 9), c = int(r, 1, 9), d = int(r, 2, 9);
    const op = pick(r, ["+", "-", "·", ":"]);
    const A = new Q(a, b), C = new Q(c, d);
    const prav = op === "+" ? A.add(C) : op === "-" ? A.sub(C) : op === "·" ? A.mul(C) : A.div(C);
    const napacen = op === "+" ? new Q(a + c, b + d) : op === "-" ? new Q(a - c, b - d || 1) : op === "·" ? new Q(a * d, b * c) : new Q(a * c, b * d);
    const odg = [
      { vrsta: "pravilen", korak: `${a}/${b} ${op} ${c}/${d} = ${prav}`, pricakovano: "pravilno" },
      { vrsta: "napacen", korak: `${a}/${b} ${op} ${c}/${d} = ${napacen}`, pricakovano: napacen.eq(prav) ? "pravilno" : "napacno" },
    ];
    const dec = prav.decimalno();
    if (dec && !prav.isInt()) odg.push({ vrsta: "pravilen", korak: `Dobil sem ${dec}.`, pricakovano: "pravilno" });
    return { podrocje: "aritmetika", naloga: `Izračunaj ${a}/${b} ${op} ${c}/${d}.`, odgovori: odg };
  },
  neenacba(r) {
    const a = pick(r, [2, 3, 4, 5, -2, -3, -4]);
    const x0 = int(r, -6, 6);
    const b = int(r, -9, 9);
    const c = a * x0 + b;
    const rel = pick(r, ["<", ">", "≤", "≥"]);
    const obrni = { "<": ">", ">": "<", "≤": "≥", "≥": "≤" };
    const pravRel = a < 0 ? obrni[rel] : rel;
    const napRel = a < 0 ? rel : obrni[rel];
    const naloga = `Reši neenačbo ${a}x${b < 0 ? ` - ${-b}` : b ? ` + ${b}` : ""} ${rel} ${c}.`;
    return {
      podrocje: "algebra",
      naloga,
      odgovori: [
        { vrsta: "pravilen", korak: `x ${pravRel} ${x0}`, pricakovano: "pravilno" },
        { vrsta: "napacen", korak: `x ${napRel} ${x0}`, pricakovano: "napacno" }, // neenačaj ni obrnjen (ali obrnjen po nepotrebnem)
      ],
    };
  },
  sistem(r) {
    const x0 = int(r, -6, 6), y0 = int(r, -6, 6);
    let a1 = int(r, 1, 4), b1 = pick(r, [1, 2, -1, 3]), a2 = pick(r, [1, 2, 3, -1]), b2 = int(r, -3, 3);
    if (a1 * b2 - a2 * b1 === 0) b2 += 1;
    if (a1 * b2 - a2 * b1 === 0) b2 += 1;
    const c1 = a1 * x0 + b1 * y0, c2 = a2 * x0 + b2 * y0;
    const e = (a, b, c) => `${poli([0, a])}${b === 0 ? "" : clen(new Q(b), "y").replace(/ 1y$/, " y")} = ${c}`;
    const odg = [
      { vrsta: "pravilen", korak: `x = ${x0}, y = ${y0}`, pricakovano: "pravilno" },
      { vrsta: "napacen", korak: `x = ${x0}, y = ${-y0 || 1}`, pricakovano: (-y0 || 1) === y0 ? "pravilno" : "napacno" },
    ];
    if (x0 !== y0) odg.push({ vrsta: "napacen", korak: `x = ${y0}, y = ${x0}`, pricakovano: "napacno" });
    return { podrocje: "algebra", naloga: `Reši sistem enačb ${e(a1, b1, c1)} in ${e(a2, b2, c2)}.`, odgovori: odg };
  },
  razstavi(r) {
    let r1 = int(r, -7, 7) || 1;
    let r2 = int(r, -7, 7) || -2;
    const k = [r1 * r2, -(r1 + r2), 1];
    const f = (x) => (x === 0 ? "x" : x < 0 ? `(x + ${-x})` : `(x - ${x})`);
    const odg = [{ vrsta: "pravilen", korak: `${f(r1)}${f(r2)}`, pricakovano: "pravilno" }];
    if (!(r1 === -r2) && r1 && r2) odg.push({ vrsta: "napacen", korak: `${f(-r1)}${f(-r2)}`, pricakovano: "napacno" });
    odg.push({ vrsta: "napacen", korak: `${f(r1)}${f(r2 + 1)}`, pricakovano: "napacno" });
    return { podrocje: "algebra", naloga: `Razstavi ${poli(k)}.`, odgovori: odg };
  },
  potence(r) {
    const b = pick(r, [2, 3, 5, 10]);
    const m = int(r, 2, 6), n = int(r, 2, 6);
    const odg = [
      { vrsta: "pravilen", korak: `${b}^${m} · ${b}^${n} = ${b}^${m + n}`, pricakovano: "pravilno" },
      { vrsta: "napacen", korak: `${b}^${m} · ${b}^${n} = ${b}^${m * n}`, pricakovano: m * n === m + n ? "pravilno" : "napacno" },
      { vrsta: "napacen", korak: `${b}^${m} · ${b}^${n} = ${b * b}^${m + n}`, pricakovano: "napacno" },
    ];
    return { podrocje: "aritmetika", naloga: `Poenostavi ${b}^${m} · ${b}^${n}.`, odgovori: odg };
  },
  eksponentna(r) {
    const b = pick(r, [2, 3, 5]);
    const p = int(r, -4, 4) || 2;
    const s = int(r, 1, 5);
    const naloga = `Reši enačbo ${b}^(x ${p < 0 ? "- " + -p : "+ " + p}) = ${b ** s}.`;
    return {
      podrocje: "algebra",
      naloga,
      odgovori: [
        { vrsta: "pravilen", korak: `${b}^(x ${p < 0 ? "- " + -p : "+ " + p}) = ${b}^${s}\nx = ${s - p}`, pricakovano: "pravilno" },
        { vrsta: "napacen", korak: `x = ${s + p}`, pricakovano: s + p === s - p ? "pravilno" : "napacno" },
      ],
    };
  },
  logaritem(r) {
    const b = pick(r, [2, 3, 5, 10]);
    const n = int(r, 2, 4);
    const v = b ** n;
    const odg = [
      { vrsta: "pravilen", korak: `x = ${v}`, pricakovano: "pravilno" },
      { vrsta: "napacen", korak: `x = ${b * n}`, pricakovano: b * n === v ? "pravilno" : "napacno" },
    ];
    if (n ** b !== v) odg.push({ vrsta: "napacen", korak: `x = ${n ** b}`, pricakovano: "napacno" });
    return { podrocje: "algebra", naloga: `Reši enačbo log_${b}(x) = ${n}.`, odgovori: odg };
  },
  enote(r) {
    const [iz, v, f] = pick(r, [["km", "m", 1000], ["m", "cm", 100], ["kg", "g", 1000], ["h", "min", 60], ["L", "mL", 1000], ["m", "mm", 1000]]);
    const x = new Q(int(r, 1, 95), pick(r, [1, 2, 4, 10]));
    const prav = x.mul(f);
    const dec = (y) => y.decimalno() || y.toString();
    const nap = x.mul(f / 10);
    return {
      podrocje: "enote in fizika",
      naloga: `Pretvori ${dec(x)} ${iz} v ${v}.`,
      odgovori: [
        { vrsta: "pravilen", korak: `${dec(x)} ${iz} = ${dec(prav)} ${v}`, pricakovano: "pravilno" },
        { vrsta: "napacen", korak: `${dec(x)} ${iz} = ${dec(nap)} ${v}`, pricakovano: "napacno" },
      ],
    };
  },
};

const int = (r, a, b) => a + Math.floor(r() * (b - a + 1));
const pick = (r, xs) => xs[Math.floor(r() * xs.length)];

// Oblika učenčevega sporočila: uvod, Unicode minus, LaTeX. Spremeni samo zapis, ne matematike.
const UVODI_ISTO = ["Dobil sem ", "Rešitev: ", "Moj rezultat je ", "", ""];
const KONCI = ["", " Je prav?", " a je to to?", "", " ok?"];
function oblikuj(r, korak, { isto }) {
  let k = korak;
  if (r() < 0.25) k = k.replace(/(^|[\s(=])-(?=\d|x)/g, "$1−"); // Unicode minus (U+2212)
  if (r() < 0.2) k = k.replace(/(−|-)?(\d+)\/(\d+)/g, (m, z, a, b) => `$${z ? "-" : ""}\\frac{${a}}{${b}}$`); // LaTeX ulomek
  const vrstice = k.split("\n");
  if (isto && vrstice.length === 1 && !/^(?:Dobil|Rezultat|Rešitev|Moj)/.test(k)) k = pick(r, UVODI_ISTO) + k;
  return (k + pick(r, KONCI)).trim();
}

export function generiraj({ n = 2400, seme = 20261206 } = {}) {
  const r = rng(seme);
  const imena = Object.keys(PREDLOGE);
  const out = [];
  let i = 0;
  while (out.length < n) {
    const ime = imena[i % imena.length];
    i++;
    const { podrocje, naloga, odgovori } = PREDLOGE[ime](r);
    for (const o of odgovori) {
      if (out.length >= n) break;
      const isto = r() < 0.5;
      const korak = oblikuj(r, o.korak, { isto });
      const id = `gen-${ime}-${out.length}`;
      if (isto) out.push({ set: "generirano", id, vrsta: o.vrsta, predloga: ime, naloga: "", isto: true, prejsnji: "", videno: "", korak: `${naloga}\n${korak}`, pricakovano: o.pricakovano, turns: 0, podrocjeGen: podrocje });
      else out.push({ set: "generirano", id, vrsta: o.vrsta, predloga: ime, naloga, prejsnji: pick(r, ["Kaj dobiš?", "Pokaži, kako bi začel.", "Kako bi nadaljeval?", "Odlično, kar izračunaj."]), videno: naloga, korak, pricakovano: o.pricakovano, turns: 3, podrocjeGen: podrocje });
    }
  }
  return out;
}

if (import.meta.url === `file://${process.argv[1]}`) {
  const arg = (k, d) => (process.argv.includes(k) ? process.argv[process.argv.indexOf(k) + 1] : d);
  const primeri = generiraj({ n: Number(arg("--n", 2400)), seme: Number(arg("--seme", 20261206)) });
  const pot = arg("--json", null);
  if (pot) (await import("node:fs")).writeFileSync(pot, JSON.stringify(primeri, null, 1));
  const po = {};
  for (const p of primeri) po[`${p.predloga}/${p.pricakovano}`] = (po[`${p.predloga}/${p.pricakovano}`] || 0) + 1;
  console.log(primeri.length, "primerov", po);
}
