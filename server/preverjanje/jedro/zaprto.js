// Zaprti svet za besedilo naloge: del jedra sodi samo naloge v točno znanih stavčnih oblikah (predlogah).
// Vsaka predloga veže podatek na njegovo vlogo (»s polmerom r = …«, »s središčem S(…)«, »v točki T(…)«), zato
// »premerom r = 6«, »središčem T(…)«, »drugi odvod«, »brez pokrova«, »a = 3√2«, drugo vprašanje ali drug
// predmet v isti nalogi ne ustrezajo nobeni predlogi in ostanejo brez sodbe (pregleda #1429).
// razumeNalogo(del, naloga) vrne besedilo, ki ga dobi del jedra, ali null.

// navadno število (decimalna vejica ali pika, ulomek brez presledkov: »3 / 2« ni podatek)
const N = String.raw`-?\d+(?:[.,]\d+)?(?:/\d+)?`;
const N0 = String.raw`-?\d+(?:\.\d+)?(?:/\d+)?`; // brez decimalne vejice (v koordinatah z vejico)
const U = String.raw`(?:\s*(?:mm|cm|dm|km|m))?`;
// koordinate: »(1, 2)«, »(1,2)«, »(1,5; 2)«, »(1, 2, 3)«; »(1,5,2)« in »(1,5, 2)« sta dvoumna
const P2 = String.raw`\(\s*(?:${N0}\s*,\s*${N0}|${N}\s*;\s*${N})\s*\)`;
const P3 = String.raw`\(\s*(?:${N0},\s+${N0},\s+${N0}|${N}\s*;\s*${N}\s*;\s*${N})\s*\)`;
const P = `(?:${P2}|${P3})`;
// izraz v x (brez vejic in drugih črk), enačba v x in y
// pika samo kot decimalna med števkama (»3 . x^2« ni izraz, ki bi ga del prebral enako)
const E = String.raw`(?:[\dx+\-*/^()²³· ]|(?<=\d)\.(?=\d))+?`;
const EQXY = String.raw`[\dxy+\-*/^().,²³· ]+=\s*-?\d+(?:[.,]\d+)?`;
const MEJA = String.raw`\{?-?\d+(?:/\d+)?\}?`;

const veliko = (w) => `[${w[0]}${w[0].toLowerCase()}]${w.slice(1)}`; // prva črka stavka velika ali mala
const re = (s) => new RegExp(`^${s}\\.?$`, "u");

const TELESA = (() => {
  const kol = "(?:prostornino|površino|ploščino|obseg|telesno diagonalo)";
  const telo = "(?:krogle|kroga|kvadrata|pravokotnika|kocke|kvadra|valja|stožca|trapeza)";
  const d = [
    `(?:polmerom )?r = ${N}${U}`,
    `(?:premerom )?d = ${N}${U}`,
    `(?:višino )?v = ${N}${U}`,
    `(?:stranico|robom) a = ${N}${U}`,
    `(?:stranicama|robovoma) a = ${N}${U} in b = ${N}${U}`,
    `(?:robovi|robovima) a = ${N}${U}, b = ${N}${U} in c = ${N}${U}`,
    `osnovnicama a = ${N}${U} in c = ${N}${U}`,
  ].join("|");
  return [re(`${veliko("Izračunaj")} ${kol} ${telo} (?:s|z) (?:${d})(?:(?:,| in) (?:z )?(?:${d}))?`)];
})();

const ZAPOREDJA = (() => {
  const uvod = `(?:V (?:aritmetičnem|geometrijskem) zaporedju je|(?:Aritmetično|Geometrijsko) zaporedje(?: ima|:))`;
  // člen a0 bi spremenil pomen »prvih n členov«: samo a1, a2, …
  const zd = `(?:a[1-9]\\d*|d|q) = ${N}`;
  const vpr = `(?:Izračunaj a[1-9]\\d*|Izračunaj vsoto prvih \\d+ členov|Zapiši splošni člen|Določi kvocient|Določi diferenco)`;
  return [re(`${uvod} ${zd}(?:(?:,| in) ${zd})*\\. ${vpr}`), re(`Izračunaj vsoto geometrijske vrste z a1 = ${N} in q = ${N}`)];
})();

const ANALIZA = [
  re(`Odvajaj(?: funkcijo)? f\\(x\\) = ${E}`),
  re(`Določi odvod funkcije f\\(x\\) = ${E}`),
  re(`Zapiši enačbo tangente na graf(?: funkcije)? f\\(x\\) = ${E} v točki x_?0 = ${N}`),
  re(`Določi stacionarne točke funkcije f\\(x\\) = ${E}`),
  re(`Izračunaj(?: nedoločeni integral)? ∫ ${E} dx`),
  re(`Izračunaj(?: določeni integral)? ∫_${MEJA}\\^${MEJA} ${E} dx`),
];

const STOZNICE = [
  re(`Zapiši enačbo krožnice s središčem S ?${P2} in polmerom (?:r = )?${N}`),
  re(`Zapiši enačbo krožnice s središčem S ?${P2}, ki gre skozi točko T ?${P2}`),
  re(`Določi središče in polmer krožnice ${EQXY}`),
  re(`Zapiši enačbo elipse s polosema a = ${N} in b = ${N}`),
  re(`Zapiši enačbo tangente na krožnico s središčem S ?${P2}(?: in polmerom (?:r = )?${N})? v točki T ?${P2}`),
];

// geometrija: imena točk v vprašanju (AB, ABC) morajo biti točno dane točke
const T = (i) => `(?<t${i}>[A-Z]) ?${P}`;
const GEOMETRIJA = [
  [re(`Izračunaj razdaljo med točkama ${T(1)} in ${T(2)}`), ""],
  [re(`Določi razpolovišče daljice (?<ime>[A-Z]{2}),? ${T(1)}(?:,| in) ${T(2)}`), "ime"],
  [re(`Izračunaj ploščino trikotnika (?<ime>[A-Z]{3})[:,]? ${T(1)}, ${T(2)}(?:,| in) ${T(3)}`), "ime"],
  [re(`Izračunaj smerni koeficient premice skozi(?: točki)? ${T(1)} in ${T(2)}`), ""],
  [re(`Določi koordinate vektorja (?<ime>[A-Z]{2}),? ${T(1)}(?:,| in) ${T(2)}`), "ime"],
  [re(`Izračunaj dolžino vektorja [a-z] = ${P}`), null],
  [re(`Izračunaj skalarni produkt vektorjev (?<v1>[a-z]) = ${P} in (?<v2>[a-z]) = ${P}`), null],
  [re(`Izračunaj kot med vektorjema (?<v1>[a-z]) = ${P} in (?<v2>[a-z]) = ${P}`), null],
];

// enačbe: vrne samo enačbo (del jedra bere izraze, ne besed)
const IZ = (spr) => String.raw`[\d${spr}+\-*/^()., ²³·]+`;
const ENACBA = (spr) => `${IZ(spr)}=${IZ(spr)}`;
const CELE = {
  parameter: re(`(?:Reši enačbo:? )?(?<jedro>${ENACBA("ax")})(?:,? (?:v odvisnosti od parametra a|za vse vrednosti parametra a))?`),
  sistemi: re(`(?:Reši sistem(?: enačb)?:? )?(?<jedro>${ENACBA("xyzabc")}(?:(?:;| in) ?${ENACBA("xyzabc")}){1,3})`),
  // kompleksne rešitve samo, ko naloga izrecno zahteva ℂ (matura sicer rešuje v ℝ)
  kompleksne: re(`(?:Reši(?: enačbo)?:? )?(?<jedro>${ENACBA("x")}) (?:v množici kompleksnih števil|v ℂ)`),
};

const oznake = (s) => [...s.matchAll(/(?<![\p{L}\d])([a-z]\d*) = /gu)].map((m) => m[1]);
// približna vrednost števila iz predloge (le za predznak in ničlo)
const vrednostStevila = (t) => {
  const [a, b = "1"] = t.replace(",", ".").split("/");
  return Number(a) / Number(b);
};
const brezPonovitev = (a) => new Set(a).size === a.length;

/** Besedilo za del jedra, če naloga ustreza predlogi tega dela; sicer null (brez sodbe). */
export function razumeNalogo(del, naloga) {
  const s = String(naloga)
    .replace(/−/g, "-")
    .replace(/a_\{?(\d+)\}?/g, "a$1")
    .replace(/\s+/g, " ")
    .trim();
  if (CELE[del]) {
    const m = CELE[del].exec(s);
    return m ? m.groups.jedro.replace(/[\s.,]+$/, "") : null;
  }
  if (del === "vrednost") return s; // razvrsti že zahteva samo števke, operatorje in znane funkcije
  if (del === "besedilna" || del === "funkcije") return s; // predloge.js prepozna samo cele stavke z vlogo vsakega podatka
  if (del === "geometrija") {
    for (const [r, ime] of GEOMETRIJA) {
      const m = r.exec(s);
      if (!m) continue;
      const g = m.groups || {};
      const dane = [g.t1, g.t2, g.t3].filter(Boolean);
      if (!brezPonovitev(dane)) return null;
      if (ime && [...g[ime]].sort().join("") !== [...dane].sort().join("")) return null;
      if (g.v1 && g.v1 === g.v2) return null;
      return s;
    }
    return null;
  }
  const predloge = { telesa: TELESA, zaporedja: ZAPOREDJA, analiza: ANALIZA, stoznice: STOZNICE }[del];
  if (!predloge || !predloge.some((r) => r.test(s))) return null;
  // vsaka oznaka podatka največ enkrat (»d = 2 in d = 5«)
  if (!brezPonovitev(oznake(s))) return null;
  // dolžine (polmer, premer, višina, stranice, polosi) morajo biti pozitivne
  if (del === "telesa" || del === "stoznice") {
    for (const m of s.matchAll(new RegExp(`(?:(?<![\\p{L}\\d])[rdvabc] = |polmerom )(${N})`, "gu")))
      if (!(vrednostStevila(m[1]) > 0)) return null;
  }
  // »x^1/2« je lahko x^(1/2) ali (x^1)/2
  if (del === "analiza" && /\^\s*-?\d+\s*\//.test(s)) return null;
  if (del === "zaporedja") {
    const ar = /aritmeti/i.test(s);
    const o = oznake(s);
    if (ar && o.includes("q")) return null;
    if (!ar && o.includes("d")) return null;
    if (/Določi kvocient/.test(s) && (ar || o.includes("q"))) return null;
    if (/Določi diferenco/.test(s) && (!ar || o.includes("d"))) return null;
    // vrsta z a1 = 0 je dogovor (vsota 0 ali »ne obstaja«)
    const a1 = /a1 = (\S+?)(?= in|,|\.?$)/.exec(s);
    if (/vrste/.test(s) && (!a1 || vrednostStevila(a1[1]) === 0)) return null;
  }
  return s;
}
