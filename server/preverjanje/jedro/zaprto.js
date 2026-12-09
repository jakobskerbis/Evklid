// Zaprti svet za besedilo naloge: del jedra sme soditi samo, če razume VSAKO besedo in vsak podatek naloge.
// Podatki so le »oznaka = navadno število (z enoto)«, točke A(…), vektorji a = (…) in izrazi, ki jih del zna prebrati.
// Vse, česar del izrecno ne pozna (»brez pokrova«, »drugi odvod«, »a = 3√2«, »v = 2r«, »na intervalu«, drugo
// vprašanje …), pomeni »brez sodbe«. Tako napačna sodba zaradi delno prebrane naloge ni mogoča (pregled #1429).

// navadno število: celo, decimalno ali ulomek (brez korenov, potenc, črk)
const STEV = String.raw`-?\d+(?:[.,]\d+)?(?:\s*/\s*\d+)?`;
const ENOTA = String.raw`(?:\s*(?:mm|cm|dm|km|m)(?![\p{L}\d²³^]))?`;
// za podatkom sme priti le konec, ločilo, zaklepaj ali »in«/»ter«; »v = 2r«, »a = 3√2«, »r = 3 + 1« se ne ujemajo
const KONEC = String.raw`(?=\s*$|\s*[,;:)]|\s*\.(?!\d)|\s+(?:in|ter)\s)`;
const PRED = String.raw`(?<![\p{L}\d_+\-−*/·^])`;

const podatek = (oznake) => new RegExp(`${PRED}(?:${oznake})\\s*=\\s*${STEV}${ENOTA}${KONEC}`, "gu");
const TOCKA = new RegExp(String.raw`(?<!\p{L})([A-Z])\s*\(\s*${STEV}\s*[,;]\s*${STEV}(?:\s*[,;]\s*${STEV})?\s*\)`, "gu");
const VEKTOR = new RegExp(String.raw`${PRED}[a-z]\s*=\s*\(\s*${STEV}(?:\s*[,;]\s*${STEV}){1,2}\s*\)`, "gu");
// predpis funkcije: samo znaki izraza v x; konča se pred »v točki«, ločilom s presledkom ali na koncu
const FUNKCIJA = /f\s*\(\s*x\s*\)\s*=\s*[\dx+\-−*/^()., ²³·]+?(?=\s+v točki|[,;.]\s|[.;]?\s*$)/gu;
const INTEGRAL = /∫\s*(?:_\{?-?\d+(?:\/\d+)?\}?\s*\^\{?-?\d+(?:\/\d+)?\}?)?\s*[\dx+\-−*/^() ²³·]+?\s*d\s*x(?![\p{L}\d])/gu;
// enačba v x in y (krožnica): levo in desno samo znaki izraza
const ENACBA_XY = /[\dxy+\-−*/^()., ²³·]+=\s*-?\d+(?:[.,]\d+)?/gu;

const besede = (s) => new Set(s.split(/\s+/).filter(Boolean));
const PONOVLJIVE = besede("in s z v na je ima");
const stVektorjev = (s) => (s.match(VEKTOR) || []).length;
// geometrija: število točk in vektorjev mora ustrezati vprašanju
function geometrijaPreveri(s, imena) {
  const v = stVektorjev(s);
  const t = imena.length;
  if (/dolžin/i.test(s)) return v === 1 && t === 0;
  if (/skalarn|\bkot\b/i.test(s)) return v === 2 && t === 0;
  if (/trikotnik/i.test(s)) return v === 0 && t === 3;
  return v === 0 && t === 2;
}

// slovar besed in vzorci podatkov za vsak del; »tocke« so dovoljena imena točk (vsako največ enkrat)
const DELI = {
  telesa: {
    besede: besede(`izračunaj prostornino površino ploščino obseg kroga krogle kvadrata pravokotnika kocke kvadra valja stožca
      s z polmerom premerom stranico stranicama robom robovi robovoma višino in krogla krog kvadrat pravokotnik kocka kvader
      valj stožec ima polmer premer rob višina stranici plašča`),
    vzorci: [podatek("[rvabcd]")],
  },
  geometrija: {
    besede: besede(`izračunaj določi razdaljo med točkama razpolovišče daljice ploščino trikotnika smerni koeficient premice
      skozi koordinate vektorja dolžino skalarni produkt vektorjev kot vektorjema in točki točke`),
    vzorci: [VEKTOR, TOCKA],
    tocke: true,
    preveri: geometrijaPreveri,
  },
  zaporedja: {
    besede: besede(`aritmetično aritmetičnem aritmetičnega geometrijsko geometrijskem geometrijskega zaporedje zaporedja
      zaporedju ima je v izračunaj določi zapiši splošni člen vsoto členov kvocient diferenco geometrijske vrste z in`),
    vzorci: [podatek(String.raw`a\d+|[dq]`), /prvih\s+\d+\s+členov/gu],
    dovoli: /^a\d+$/,
  },
  analiza: {
    besede: besede(`odvajaj funkcijo funkcije določi odvod zapiši enačbo tangente na graf v točki stacionarne točke izračunaj
      nedoločeni določeni integral`),
    vzorci: [INTEGRAL, FUNKCIJA, podatek(String.raw`x_?0`)],
  },
  stoznice: {
    besede: besede(`zapiši enačbo krožnice s z središčem in polmerom ki gre skozi točko določi središče polmer elipse
      polosema tangente na krožnico v točki`),
    vzorci: [podatek("[rab]"), TOCKA, ENACBA_XY],
    tocke: /^[ST]$/,
    // tangenta samo »v točki« na krožnici; »skozi točko« je tangenta iz zunanje točke (drugo vprašanje)
    preveri: (s) => !(/tangent/i.test(s) && /skozi/i.test(s)),
  },
};

// Enačbe: celotna naloga je ena enačba (z dovoljenim uvodom in koncem)
const IZRAZ = (spr) => String.raw`[\d${spr}+\-−*/^()., ²³·]+`;
const CELE = {
  parameter: new RegExp(
    String.raw`^(?:reši enačbo:?\s*)?${IZRAZ("ax")}=${IZRAZ("ax")}?(?:\s*(?:,\s*)?(?:v odvisnosti od parametra a|za vse vrednosti parametra a))?\s*\.?$`,
    "iu",
  ),
  sistemi: new RegExp(
    String.raw`^(?:reši sistem(?: enačb)?:?\s*)?${IZRAZ("xyzabc")}=${IZRAZ("xyzabc")}(?:(?:;|\s+in)\s*${IZRAZ("xyzabc")}=${IZRAZ("xyzabc")}){1,3}\s*\.?$`,
    "iu",
  ),
  kompleksne: new RegExp(String.raw`^(?:reši (?:enačbo:?\s*)?)?${IZRAZ("x")}=${IZRAZ("x")}(?:\s*,?\s*v množici kompleksnih števil|\s+v ℂ)?\s*\.?$`, "iu"),
};

/** true, če del jedra razume celotno besedilo naloge; sicer false (brez sodbe). */
export function razumeNalogo(del, naloga) {
  const s = String(naloga).replace(/−/g, "-").replace(/a_\{?(\d+)\}?/g, "a$1").trim();
  if (/[?]/.test(s)) return false;
  if (CELE[del]) return CELE[del].test(s);
  if (del === "vrednost") return true; // razvrsti že zahteva samo števke, operatorje in znane funkcije
  const d = DELI[del];
  if (!d) return false;
  let ostanek = s;
  const imena = [];
  for (const re of d.vzorci) {
    ostanek = ostanek.replace(re, (m, ime) => {
      if (re === TOCKA) imena.push(ime);
      if (re === ENACBA_XY && !(/x/.test(m) && /y/.test(m))) return m;
      return " ";
    });
  }
  if (new Set(imena).size !== imena.length) return false;
  if (d.preveri && !d.preveri(s, imena)) return false;
  if (d.tocke instanceof RegExp && imena.some((i) => !d.tocke.test(i))) return false;
  // ostanejo smejo samo besede iz slovarja, imena točk (AB, ABC) in ločila
  if (/[^\p{L}\d\s,.;:()]/u.test(ostanek)) return false;
  const videne = new Set();
  for (const b of ostanek.split(/[\s,.;:()]+/).filter(Boolean)) {
    // ponovljena beseda vprašanja (»dolžino vektorja a … in vektorja b«) pomeni več vprašanj
    const m = b.toLowerCase();
    if (!PONOVLJIVE.has(m) && videne.has(m)) return false;
    videne.add(m);
    if (d.besede.has(m)) continue;
    if (d.dovoli && d.dovoli.test(b)) continue;
    if (d.tocke === true && /^[A-Z]{1,3}$/.test(b) && [...b].every((c) => imena.includes(c))) continue;
    return false;
  }
  return true;
}
