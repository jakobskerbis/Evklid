// Besedilne naloge v naravnem zapisu za jedro (seznam vrzeli niti »Povečaj pokritost matematičnega preverjanja«,
// 10. 12. 2026: /mnt/project-files/evklid/pokritost/vrzeli-jedro.md). Zaprti svet ostane: vsaka predloga je cel
// stavek (^…$), podatki imajo točno določeno vlogo, vse drugo vrne null (brez sodbe).
//
// - preoblikuj(naloga): naraven zapis (»stožca s polmerom osnovne ploskve 3 cm in višino 4 cm«) → kanonični zapis, ki
//   ga del jedra že pozna (»stožca s polmerom r = 3 cm in višino v = 4 cm«); sicer naloga nespremenjena.
// - besedilna(naloga): kombinatorika, verjetnost in podobnost v besedilu → { izraz, podrocje, potenca } (točen izraz,
//   ki ga izračuna vrednosti.js) ali null.
// - verigaOdgovora(odgovor): odgovor z verigo »P = 4/3 π r^3 = 36π« skrajša na zadnji člen le, če je vsak vmesni člen
//   čist račun z isto vrednostjo in enoto kot zadnji; sicer null. razvrsti.js iz verige nikoli ne da »enako« (pravo
//   število po napačnem postopku ni »pravilno«, dogovor z nitjo pokritosti), le »napaka«, ko je zadnja vrednost napačna.
import { vrednost, enakaVrednost, primerjajVrednost } from "./vrednosti.js";

const N = String.raw`\d+(?:[.,]\d+)?`;
const U = String.raw`(?: ?(?:mm|cm|dm|km|m))?`;
const BESEDE = { enkrat: 1, dvakrat: 2, trikrat: 3, štirikrat: 4, petkrat: 5, šestkrat: 6, sedemkrat: 7, osemkrat: 8, devetkrat: 9, desetkrat: 10 };
const KRAT = String.raw`(?:(\d+)-?krat|(${Object.keys(BESEDE).join("|")}))`;
const kratKoliko = (st, beseda) => (st ? Number(st) : BESEDE[beseda]);

// ---------- preoblikovanje v kanonični zapis ----------
const PREOBLIKUJ = [
  // valj, stožec: polmer (osnovne ploskve) in višina
  [new RegExp(`^(Izračunaj|Določi) (prostornino|površino) (valja|stožca) s (polmerom(?: osnovne ploskve)?|premerom(?: osnovne ploskve)?) (${N})(${U}) in višino (${N})(${U})\\.?$`, "u"),
    (m) => `Izračunaj ${m[2]} ${m[3]} s ${m[4].startsWith("premer") ? "premerom d" : "polmerom r"} = ${m[5]}${m[6]} in višino v = ${m[7]}${m[8]}.`],
  // krogla, krog: polmer ali premer
  [new RegExp(`^(Izračunaj|Določi) (prostornino|površino|ploščino|obseg) (krogle|kroga) s (polmerom|premerom) (${N})(${U})\\.?$`, "u"),
    (m) => `Izračunaj ${m[2]} ${m[3]} s ${m[4] === "premerom" ? "premerom d" : "polmerom r"} = ${m[5]}${m[6]}.`],
  // kocka (rob), kvadrat (stranica)
  [new RegExp(`^(Izračunaj|Določi) (prostornino|površino|telesno diagonalo) (kocke) z robom (${N})(${U})\\.?$`, "u"), (m) => `Izračunaj ${m[2]} ${m[3]} z robom a = ${m[4]}${m[5]}.`],
  [new RegExp(`^(Izračunaj|Določi) (ploščino|obseg) (kvadrata) s stranico (${N})(${U})\\.?$`, "u"), (m) => `Izračunaj ${m[2]} ${m[3]} s stranico a = ${m[4]}${m[5]}.`],
  // kvader z robovi
  [new RegExp(`^Kvader ima robove (${N})(${U}), (${N})(${U}) in (${N})(${U})\\. (?:Izračunaj|Določi) (njegovo )?(prostornino|površino|telesno diagonalo)\\.?$`, "u"),
    (m) => `Izračunaj ${m[8]} kvadra z robovi a = ${m[1]}${m[2]}, b = ${m[3]}${m[4]} in c = ${m[5]}${m[6]}.`],
  // trapez z osnovnicama in višino
  [new RegExp(`^Trapez ima osnovnici (${N})(${U}) in (${N})(${U})(?:,| ter| in) višino (${N})(${U})\\. (?:Izračunaj|Določi) (?:njegovo )?ploščino\\.?$`, "u"),
    (m) => `Izračunaj ploščino trapeza z osnovnicama a = ${m[1]}${m[2]} in c = ${m[3]}${m[4]} in višino v = ${m[5]}${m[6]}.`],
  // tangenta v točki z absciso
  [/^Zapiši enačbo tangente na graf (funkcije )?(f\(x\) = .+?) v točki z absciso (-?\d+(?:\/\d+)?)\.?$/u,
    (m) => `Zapiši enačbo tangente na graf ${m[1] || ""}${m[2]} v točki x0 = ${m[3]}.`],
];

/** Naraven zapis naloge → kanonični zapis, ki ga del jedra pozna; sicer nespremenjena naloga. */
export function preoblikuj(naloga) {
  const s = String(naloga).replace(/\s+/g, " ").trim();
  for (const [re, f] of PREOBLIKUJ) {
    const m = re.exec(s);
    if (m) return f(m);
  }
  return naloga;
}

// ---------- besedilne naloge (kombinatorika, verjetnost, podobnost) ----------
const ST = (s) => s.replace(",", ".");
// število pojavitev vsake črke
const crke = (beseda) => [...beseda].reduce((m, c) => m.set(c, (m.get(c) || 0) + 1), new Map());

const BESEDILNE = [
  // kombinacije: izbira k-članske skupine (vrstni red ni pomemben)
  [/^Na koliko načinov lahko iz (\d+) (?:dijakov|učencev|oseb|ljudi|igralcev|članov|tekmovalcev) izberemo (\d+)-člansko (?:komisijo|skupino|ekipo|delegacijo)\?$/u,
    (m) => (Number(m[2]) <= Number(m[1]) && Number(m[2]) >= 1 ? { izraz: `C(${m[1]}, ${m[2]})`, podrocje: "kombinatorika", oznake: STEVILO_NACINOV } : null)],
  // permutacije s ponavljanjem: premetavanje črk besede
  [/^Koliko različnih besed(?: \(tudi nesmiselnih\))? (?:dobimo|lahko sestavimo) s premetavanjem (?:vseh )?črk besede ([A-ZČŠŽ]{2,10})\?$/u,
    (m) => ({ izraz: `${m[1].length}!/(${[...crke(m[1]).values()].map((k) => `${k}!`).join("*")})`, podrocje: "kombinatorika", oznake: STEVILO_NACINOV })],
  // dve kocki, vsota pik
  [/^Vržemo dve (?:igralni )?kocki\. Kolikšna je verjetnost, da je vsota pik (\d+)\?$/u, (m) => {
    const v = Number(m[1]);
    if (v < 2 || v > 12) return null;
    return { izraz: `${6 - Math.abs(v - 7)}/36`, podrocje: "verjetnost" };
  }],
  // dve kroglici brez vračanja ali z vračanjem, obe iste barve
  [/^V (?:vrečki|škatli|posodi|žari) je (\d+) (rdeč\p{L}*)(?: kroglic\p{L}*)? in (\d+) (modr\p{L}*) kroglic\p{L}*\. (Brez vračanja|Z vračanjem) izvlečemo dve(?: kroglici)?\. Kolikšna je verjetnost, da sta obe (rdeči|modri)\?$/u, (m) => {
    const r = Number(m[1]), b = Number(m[3]), vse = r + b;
    const k = m[6] === "rdeči" ? r : b;
    if (vse < 2 || r < 1 || b < 1) return null;
    return { izraz: m[5] === "Brez vračanja" ? `${k}/${vse}*${k - 1}/${vse - 1}` : `(${k}/${vse})^2`, podrocje: "verjetnost" };
  }],
  // kovanec n-krat: natanko k-krat grb/cifra
  [new RegExp(`^Kovanec vržemo ${KRAT}\\. Kolikšna je verjetnost, da (?:pade )?natanko ${KRAT} (?:pade )?(?:grb|cifra)\\?$`, "u"), (m) => {
    const n = kratKoliko(m[1], m[2]), k = kratKoliko(m[3], m[4]);
    if (!(n >= 1 && n <= 20 && k >= 0 && k <= n)) return null;
    return { izraz: `C(${n}, ${k})/2^${n}`, podrocje: "verjetnost" };
  }],
  // kovanec n-krat: vsaj en grb / noben grb
  [new RegExp(`^Kovanec vržemo ${KRAT}\\. Kolikšna je verjetnost, da (?:pade (vsaj en|noben) (?:grb|cifra)|(noben) (?:grb|cifra) ne pade)\\?$`, "u"), (m) => {
    const n = kratKoliko(m[1], m[2]);
    if (!(n >= 1 && n <= 20)) return null;
    // »da pade noben grb« in »da noben grb ne pade«: oboje pomeni 0 grbov
    return { izraz: (m[3] || m[4]) === "vsaj en" ? `1 - 1/2^${n}` : `1/2^${n}`, podrocje: "verjetnost" };
  }],
  // unija dveh dogodkov z dano verjetnostjo preseka
  [new RegExp(`^Verjetnost, da (\\p{Ll}[\\p{Ll} ]{2,40}), je (${N}), da (\\p{Ll}[\\p{Ll} ]{2,40}),? (?:pa )?(${N}), da se zgodi(?:ta)? (?:oboje|oba) pa (${N})\\. Kolikšna je verjetnost, da \\1 ali \\3\\?$`, "u"), (m) => {
    const [p, q, r] = [m[2], m[4], m[5]].map((x) => Number(ST(x)));
    // isti dogodek ali eden vsebuje drugega (»pada dež« in »pada dež in piha veter«): podatki si lahko nasprotujejo
    if (m[1].includes(m[3]) || m[3].includes(m[1]) || !(p <= 1 && q <= 1 && r <= Math.min(p, q) && p + q - r <= 1)) return null;
    return { izraz: `${ST(m[2])} + ${ST(m[4])} - ${ST(m[5])}`, podrocje: "verjetnost" };
  }],
  // podobna trikotnika: ploščina ali obseg večjega
  [new RegExp(`^Trikotnika sta podobna s koeficientom podobnosti (\\d+)\\. Manjši ima (ploščino|obseg) (${N})(?: ?(mm|cm|dm|km|m)(\\^?2|²)?)?\\. Kolikš(?:na|en) je (ploščina|obseg) večjega\\?$`, "u"), (m) => {
    const k = Number(m[1]);
    const ploscina = m[2] === "ploščino";
    if (k < 2 || ploscina !== (m[6] === "ploščina")) return null;
    // enota v nalogi: potenca mora ustrezati količini (cm² za ploščino, cm za obseg)
    if (m[4] && ploscina !== Boolean(m[5])) return null;
    return { izraz: ploscina ? `${ST(m[3])}*${k}^2` : `${ST(m[3])}*${k}`, podrocje: "splosno", potenca: ploscina ? 2 : 1, enota: m[4] || null, oznake: ploscina ? ["P", "S", "p"] : ["o", "O"] };
  }],
];

// število načinov: »N = 120«, »n = 120« (ne »P = 120«, »x = 120«)
const STEVILO_NACINOV = ["N", "n", "k", "K", "m", "M"];
/** Besedilna naloga → { izraz, podrocje, potenca } ali null (naloga ni v nobeni predlogi). */
export function besedilna(naloga) {
  const s = String(naloga).replace(/\s+/g, " ").trim();
  for (const [re, f] of BESEDILNE) {
    const m = re.exec(s);
    if (m) return f(m);
  }
  return null;
}

export const prepoznaBesedilno = (n) => besedilna(n) !== null;

/** Primerjava odgovora z izrazom besedilne naloge (za razvrsti.js); napaka = brez sodbe. */
export function primerjajBesedilno(naloga, odgovor) {
  const b = besedilna(naloga);
  if (!b) throw Error("ni predloge");
  let o = String(odgovor).trim().replace(/[.!]+$/, "");
  const eo = /\s*(mm|cm|dm|km|m)(\^?[23]|²|³)?$/.exec(o);
  if (eo) {
    if (!b.potenca) throw Error("enota pri neimenovani količini");
    const p = eo[2] ? (/[3³]/.test(eo[2]) ? 3 : 2) : 1;
    if (p !== b.potenca) throw Error("enota ne ustreza količini");
    if (b.enota && eo[1] !== b.enota) throw Error("druga enota v odgovoru");
    o = o.slice(0, eo.index);
  }
  // oznaka mora ustrezati količini (»o = 108« ni ploščina); pri verjetnosti sme biti »P(A ∪ B) =«
  const oz = /^\s*([A-Za-z]\w*)\s*(\([^()=]*\))?\s*=\s*/.exec(o);
  if (oz) {
    if (b.oznake ? !b.oznake.includes(oz[1]) || oz[2] : b.podrocje === "verjetnost" ? oz[1] !== "P" : oz[2]) throw Error("oznaka ne ustreza količini");
    o = o.slice(oz[0].length);
  }
  // verjetnost v odstotkih (»37,5 %«) je drug zapis: brez sodbe
  if (/%/.test(o)) throw Error("odstotek");
  return primerjajVrednost(b.izraz, o, b.podrocje);
}

// ---------- veriga v odgovoru ----------
const OZNAKA = /^\s*(?:[A-Za-z]\w*'*(?:\([A-Za-z0-9 ,∪∩]*\))?|[A-Za-z]_\{?\w+\}?)\s*$/;
const ENOTA = /\s*(?:mm|cm|dm|km|m)(?:\^?[23]|²|³)?\s*$/;
const cist = (s) => s.trim().replace(ENOTA, "").replace(/(\d),(\d)/g, "$1.$2").replace(/·/g, "*");

/** Odgovor z več »=«: vrne »oznaka = zadnji člen« ali zadnji člen, če so vsi vmesni členi čist račun z isto vrednostjo;
 * sicer null. Odgovor z enim »=« (»y = 3x - 5«, »V = 12π«) ostane nespremenjen. */
export function verigaOdgovora(odgovor) {
  const o = String(odgovor);
  const deli = o.split(/(?<![<>≤≥!=])=(?!=)/);
  if (deli.length <= 2) return o;
  // seznam rešitev (»x = 2 ali x = 3«, »x1 = 2, x2 = 3«, »S(1, 2) in r = 3«) ni veriga: odgovor ostane, kot je
  if (deli.slice(1, -1).some((d) => /,(?!\d)|;| ali | in | ter | oz\. |∨/.test(d))) return o;
  const zadnji = deli[deli.length - 1];
  const imaOznako = OZNAKA.test(deli[0]);
  const racuni = imaOznako ? deli.slice(1, -1) : deli.slice(0, -1);
  let prava;
  try {
    prava = vrednost(cist(zadnji));
  } catch {
    return null;
  }
  // enota vmesnega člena mora biti enota zadnjega (»V = 36π dm³ = 36π cm³« ni dosledno)
  const enota = (d) => (/\s*((?:mm|cm|dm|km|m)(?:\^?[23]|²|³)?)\s*$/.exec(d)?.[1] || "").replace(/\^?2|²/, "2").replace(/\^?3|³/, "3");
  if (racuni.some((d) => enota(d) && enota(d) !== enota(zadnji))) return null;
  for (const d of racuni) {
    // črka (r, v, a, x …) v vmesnem členu je obrazec ali spremenljivka, ne račun: brez sodbe
    if (/\p{L}/u.test(d.replace(/sqrt|π|√/g, "").replace(ENOTA, ""))) return null;
    try {
      if (!enakaVrednost(vrednost(cist(d)), prava)) return null;
    } catch {
      return null;
    }
  }
  return imaOznako ? `${deli[0].trim()} = ${zadnji.trim()}` : zadnji.trim();
}

/** Ali odgovor vsebuje neporačunan račun s samimi števili (»4·π·3^2«, »3 + 6«, »(3 - 1)/(4 - 2)«, »720/6«, »6 + 3«)?
 * Pravo število, zapisano z napačnim računom, ne pokaže pravega postopka: tak odgovor nikoli ne dobi »enako«.
 * Poenostavljene oblike ostanejo: »3/8«, »2√3«, »3 + 2√2«, »3 + 4i«, »y = 2x - 1«, »x/2 + 1«. */
const STEVILO = String.raw`(?<![\w.,√^/])\d+(?:[.,]\d+)?(?:\/\d+)?`;
const NEPORACUNANO = [
  /\(\s*-?\d+(?:[.,]\d+)?(?:\s*[/+\-·*:^]\s*-?\d+(?:[.,]\d+)?)+\s*\)/, // »4/(1/2)«: oklepaj s samim računom
  // drugi člen brez oklepaja: »10*(5x + 2)^1« ni račun s samimi števili (oklepaj s samim računom ujame vrstica zgoraj)
  new RegExp(String.raw`${STEVILO}\s*[+\-·*:]\s*-?\d+(?:[.,]\d+)?(?![\w.,√π(^\d])`), // »3 + 6«, »3·7«, »(3 - 1)«
  /(?<![\w^])\d+(?:[.,]\d+)?\s*\^\s*\(?\s*-?\d/, // »3^2« (potenca števila)
  /\d\s*[·*]\s*(?:π|√|sqrt)|(?:π|\))\s*[·*]\s*\(?\d/, // »4·π«, »π·3«, »(…)·2«
];
export function neporacunano(odgovor) {
  const s = String(odgovor);
  if (NEPORACUNANO.some((re) => re.test(s))) return true;
  // neokrajšan ulomek dveh števil (»720/6«, »4/2«)
  for (const m of s.matchAll(/(?<![\w.,√^/])(\d+)\s*\/\s*(\d+)(?![\d.,])/g)) {
    let [a, b] = [BigInt(m[1]), BigInt(m[2])];
    while (b) [a, b] = [b, a % b];
    if (a !== 1n) return true;
  }
  return false;
}
