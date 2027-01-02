// Enote pri »Preveri se« (AUDIT-227): vpisana enota se pretvori v enoto naloge ali pa odgovor ostane brez sodbe.
// Čiste funkcije brez DOM (splet, aplikacija, strežnik; public/preveri-se.js checkNumber).
//
// parseUnit("km/h") → { f, o, d } z vrednostjo v SI = x·f + o (o le pri samostojni °C, °F) in razsežnostjo d
// (»m1 s-1«; € in kot sta svoji razsežnosti, %, ‰ in ppm brez razsežnosti z oznako ratio); neznana enota → null.
// Nikoli ne ugiba: kar ne prepozna v celoti, ni enota (»48 rastlin«, »kN/Xs«).

// Tabele brez prototipa: »constructor«, »toString« ipd. iz besedila niso enote (AUDIT-253).
const bezPrototipa = (o) => Object.assign(Object.create(null), o);
const PREFIX = bezPrototipa({ T: 1e12, G: 1e9, M: 1e6, k: 1e3, h: 1e2, da: 1e1, d: 1e-1, c: 1e-2, m: 1e-3, µ: 1e-6, μ: 1e-6, u: 1e-6, n: 1e-9, p: 1e-12, f: 1e-15 });
const D = (s) => Object.fromEntries(s.split(" ").filter(Boolean).map((p) => [p.replace(/-?\d+$/, ""), Number(/-?\d+$/.exec(p)?.[0] ?? 1)]));
// Osnovne enote s predponami (k, m, µ …): faktor v SI in razsežnost.
const SI = bezPrototipa({
  m: [1, "m"], g: [1e-3, "kg"], s: [1, "s"], A: [1, "A"], K: [1, "K"], mol: [1, "mol"], cd: [1, "cd"],
  N: [1, "kg m s-2"], J: [1, "kg m2 s-2"], W: [1, "kg m2 s-3"], Pa: [1, "kg m-1 s-2"], Hz: [1, "s-1"],
  C: [1, "A s"], V: [1, "kg m2 s-3 A-1"], Ω: [1, "kg m2 s-3 A-2"], F: [1, "kg-1 m-2 s4 A2"], S: [1, "kg-1 m-2 s3 A2"],
  T: [1, "kg s-2 A-1"], Wb: [1, "kg m2 s-2 A-1"], H: [1, "kg m2 s-2 A-2"], Bq: [1, "s-1"], Gy: [1, "m2 s-2"], Sv: [1, "m2 s-2"],
  L: [1e-3, "m3"], l: [1e-3, "m3"], eV: [1.602176634e-19, "kg m2 s-2"], Wh: [3600, "kg m2 s-2"], cal: [4.184, "kg m2 s-2"],
  bar: [1e5, "kg m-1 s-2"], rad: [1, "rad"], lm: [1, "cd"], lx: [1, "cd m-2"],
});
// Enote brez predpon (in sestavljene okrajšave, ki jih dijaki pišejo skupaj).
const PLAIN = bezPrototipa({
  min: [60, "s"], h: [3600, "s"], d: [86400, "s"], t: [1000, "kg"], u: [1.6605390666e-27, "kg"], Da: [1.6605390666e-27, "kg"],
  atm: [101325, "kg m-1 s-2"], mmHg: [133.322387415, "kg m-1 s-2"], Å: [1e-10, "m"], AU: [1.495978707e11, "m"],
  ly: [9.4607304725808e15, "m"], pc: [3.0856775814913673e16, "m"], "°": [Math.PI / 180, "rad"], "′": [Math.PI / 10800, "rad"],
  "″": [Math.PI / 648000, "rad"], "€": [1, "EUR"], EUR: [1, "EUR"], eur: [1, "EUR"], ct: [0.01, "EUR"], dB: [1, "dB"],
  As: [1, "A s"], Ah: [3600, "A s"], mAh: [3.6, "A s"], Nm: [1, "kg m2 s-2"], Ws: [1, "kg m2 s-2"], VA: [1, "kg m2 s-3"],
  "%": [0.01, ""], "‰": [0.001, ""], ppm: [1e-6, ""], M: [1000, "mol m-3"], // M: mol/L (molarnost)
});
const TEMP = bezPrototipa({ "°C": [1, 273.15], "℃": [1, 273.15], "°F": [5 / 9, 459.67 * (5 / 9)], "℉": [5 / 9, 459.67 * (5 / 9)], K: [1, 0] });
const RATIO = new Set(["%", "‰", "ppm"]);

// Slovenske (in angleške) besede za enote (»180 litrov«, »2 minuti«); predpone kot besede (kilo-, centi- …).
const WPRE = bezPrototipa({ kilo: "k", centi: "c", mili: "m", milli: "m", deci: "d", mikro: "µ", micro: "µ", nano: "n", mega: "M", giga: "G" });
const WORDS = [
  [/^met(?:er|r[a-zčšž]*)$/, "m"], [/^gram[a-zčšž]*$/, "g"], [/^lit(?:er|r[a-zčšž]*)$/, "L"], [/^sekund[a-zčšž]*$/, "s"],
  [/^amper[a-zčšž]*$/, "A"], [/^volt[a-zčšž]*$/, "V"], [/^vat(?:a|i|ov|e|om)?$/, "W"], [/^(?:džul|joul)[a-zčšž]*$/, "J"],
  [/^(?:newton|njuton)[a-zčšž]*$/, "N"], [/^ohm[a-zčšž]*$/, "Ω"], [/^mol(?:a|i|ov|e)?$/, "mol"], [/^kelvin[a-zčšž]*$/, "K"],
  [/^paskal[a-zčšž]*$/, "Pa"], [/^herc[a-zčšž]*$/, "Hz"], [/^radian[a-zčšž]*$/, "rad"],
  // angleške lekcije (content/prevodi/en); »metre«, »litre«, »grams«, »volts« … pokrijejo že zgornji vzorci
  [/^meters$/, "m"], [/^liters?$/, "L"], [/^seconds?$/, "s"], [/^amps?$/, "A"], [/^watts?$/, "W"], [/^moles?$/, "mol"], [/^pascals?$/, "Pa"], [/^hertz$/, "Hz"],
];
const WHOLE = [
  [/^minut[a-zčšž]*$/, "min"], [/^(?:ura|ure|uri|uro|ur|urah)$/, "h"], [/^(?:dan|dni|dneva|dnevi|dnevov|dnevih)$/, "d"],
  [/^stopinj[a-zčšž]*$/, "°"], [/^evr(?:o|a|i|ov|ih)$/, "€"], [/^cent(?:a|i|ov)?$/, "ct"], [/^(?:odstot|procent)[a-zčšž]*$/, "%"], [/^promil[a-zčšž]*$/, "‰"],
  [/^(?:teden|tedna|tedne|tedni|tednov|tednih)$/, [604800, "s"]], [/^(?:leto|leti|leta|let|letih)$/, [31557600, "s"]],
  [/^tisoč$/, [1e3, ""]], [/^milijon[a-zčšž]*$/, [1e6, ""]], [/^milijard[a-zčšž]*$/, [1e9, ""]],
  [/^hours?$/, "h"], [/^days?$/, "d"], [/^degrees?$/, "°"], [/^euros?$/, "€"], [/^cents$/, "ct"], [/^percent$/, "%"],
  [/^weeks?$/, [604800, "s"]], [/^years?$/, [31557600, "s"]], [/^thousand$/, [1e3, ""]], [/^million$/, [1e6, ""]], [/^billion$/, [1e9, ""]],
];

function word(w) {
  const lw = w.toLowerCase();
  for (const [re, u] of WHOLE) if (re.test(lw)) return typeof u === "string" ? symbol(u) : { f: u[0], d: D(u[1]) };
  for (const [p, sym] of [["", ""], ...Object.entries(WPRE)]) {
    if (!lw.startsWith(p)) continue;
    const rest = lw.slice(p.length);
    for (const [re, base] of WORDS) if (re.test(rest)) return { f: (sym ? PREFIX[sym] : 1) * SI[base][0], d: D(SI[base][1]) };
  }
  return null;
}

function symbol(s) {
  if (PLAIN[s]) return { f: PLAIN[s][0], d: D(PLAIN[s][1]), ratio: RATIO.has(s) };
  if (TEMP[s]) return { f: TEMP[s][0], d: D("K"), o: TEMP[s][1] };
  if (SI[s]) return { f: SI[s][0], d: D(SI[s][1]) };
  if (/^(?:da|[TGMkhdcmµμunpf])?[oO]hm$/.test(s)) return symbol(s.replace(/[oO]hm$/, "Ω")); // »kohm« = kΩ
  for (const p of ["da", ...Object.keys(PREFIX).filter((x) => x !== "da")]) {
    if (s.startsWith(p) && SI[s.slice(p.length)]) {
      const [f, d] = SI[s.slice(p.length)];
      return { f: PREFIX[p] * f, d: D(d) };
    }
  }
  return /^[A-Za-zčšžČŠŽ]{2,}$/.test(s) ? word(s) : null;
}

const SUP = bezPrototipa({ "⁰": "0", "¹": "1", "²": "2", "³": "3", "⁴": "4", "⁵": "5", "⁶": "6", "⁷": "7", "⁸": "8", "⁹": "9", "⁻": "-", "⁺": "" });

function clean(s) {
  return String(s ?? "")
    .replace(/\\(?:mathrm|text|rm|operatorname)\s*\{([^{}]*)\}/g, "$1")
    .replace(/\\(?:cdot|times)/g, "·")
    .replace(/\\Omega/g, "Ω")
    .replace(/\\(?:mu|micro)/g, "µ")
    .replace(/\\%/g, "%")
    .replace(/\\circ/g, "°")
    .replace(/\^\s*\{?\s*\\?°\s*\}?/g, "°")
    .replace(/\$|\\[,;: !]/g, " ")
    .replace(/[⁰¹²³⁴⁵⁶⁷⁸⁹⁻⁺]+/g, (m) => `^${[...m].map((c) => SUP[c]).join("")}`)
    .replace(/\^\s*\{\s*([+-]?\d+)\s*\}|\^\s*\(\s*([+-]?\d+)\s*\)/g, (_, a, b) => `^${a ?? b}`)
    .replace(/[−–]/g, "-")
    .replace(/°\s*([CF])\b/g, "°$1")
    .replace(/\bsv(?:\.|etlobn[a-zčšž]*)\s*let[a-zčšž]*\b/gi, "ly")
    .replace(/\blight[- ]years?\b/gi, "ly")
    .replace(/\ba\.\s?e\.|\bau\b|\bae\b/g, "AU") // tudi »au« v angleških lekcijah (AUDIT-459)
    .replace(/\s+/g, " ")
    .trim();
}

// Seznam znakov: (, ), /, ·, beseda z neobvezno potenco. Presledek in · množita.
function lex(s) {
  const out = [];
  const re = /\s*(?:([()/·⋅*])|([^\s()/·⋅*^\d+-]+?)(?:\^([+-]?\d+)|(-?\d+))?(?=[\s()/·⋅*]|$))/y;
  let i = 0;
  while (i < s.length) {
    re.lastIndex = i;
    const m = re.exec(s);
    if (!m || m[0] === "") return null;
    i = re.lastIndex;
    if (m[1]) out.push(m[1] === "⋅" || m[1] === "*" ? "·" : m[1]);
    else out.push({ sym: m[2], exp: Number(m[3] ?? m[4] ?? 1) });
  }
  return out;
}

const mul = (a, b, k = 1) => {
  const d = { ...a.d };
  for (const [x, n] of Object.entries(b.d)) d[x] = (d[x] || 0) + k * n;
  return { f: a.f * b.f ** k, d };
};

/** Enota iz besedila (»m/s«, »kg m s-2«, »$\mathrm{m^2}$«, »mol/(L·s)«, »°C«, »%«); prazno → brez enote; neznano → null. */
export function parseUnit(text) {
  const s = clean(text);
  if (!s) return { f: 1, d: {} };
  const one = symbol(s);
  if (one && (one.o != null || one.ratio)) return one; // samostojna °C, °F, %, ‰: s premikom ali kot delež
  const toks = lex(s);
  if (!toks) return null;
  let pos = 0;
  // izraz = člen {(·|presledek) člen} [/ imenovalec]; vse za prvo poševnico je v imenovalcu (»J/kg K« = J/(kg·K)).
  const seq = (stop) => {
    let acc = { f: 1, d: {} };
    let any = false;
    let div = false;
    while (pos < toks.length && toks[pos] !== stop) {
      const t = toks[pos++];
      if (t === "·") continue;
      if (t === "/") {
        if (div || !any) return null;
        div = true;
        continue;
      }
      let u;
      if (t === "(") {
        u = seq(")");
        if (!u || toks[pos++] !== ")") return null;
      } else if (t === ")") return null;
      else if (t.sym === "ms" && t.exp < 0) u = mul(symbol("m"), symbol("s"), t.exp); // »ms-1«, »ms^-2«: m·s⁻¹, ne na milisekundo
      else {
        const b = symbol(t.sym);
        if (!b || b.ratio) return null;
        u = t.exp === 1 ? b : mul({ f: 1, d: {} }, b, t.exp);
      }
      acc = mul(acc, u, div ? -1 : 1);
      any = true;
    }
    return any ? acc : null;
  };
  const u = seq(null);
  return u && pos === toks.length ? u : null;
}

const dimKey = (d) =>
  Object.entries(d)
    .filter(([, n]) => n)
    .sort(([a], [b]) => (a < b ? -1 : 1))
    .map(([k, n]) => `${k}${n}`)
    .join(" ");

/** Temperaturna lestvica s premikom (°C, °F, K): vrednosti dveh lestvic se ne pretvarjata brez sodbe (razlika ali temperatura). */
export const isTemp = (u) => u?.o != null;

/** Enaka razsežnost (»km/h« in »m/s«; »%« in »« brez enote). */
export const sameDim = (a, b) => dimKey(a.d) === dimKey(b.d);
/** Brez razsežnosti (»%«, »‰«, »tisoč«). */
export const dimensionless = (u) => dimKey(u.d) === "";

/** Vrednost x v enoti from izraženo v enoti to; null, če razsežnosti nista enaki. */
export function convert(x, from, to) {
  if (!sameDim(from, to)) return null;
  const si = x * from.f + (from.o || 0);
  return (si - (to.o || 0)) / to.f;
}
