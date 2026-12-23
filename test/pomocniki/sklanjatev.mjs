// Sklanjatev ob številu (AUDIT-318): poišče »4 prijateljev«, »5 vodikove atome«, »je 3 atomi« v besedilu naloge.
// Oblike samostalnikov pobere iz samih generatorjev: vsak klic nOf/verbOf/kol/nw s štirimi oblikami pove,
// katera beseda sodi k 1, 2, 3–4 in 5+. Beseda, ki jo kdo pravilno sklanja, je s tem preverjena povsod.
// Neznane besede ujame po končnicah rodilnika množine (-ov, -ev, -ih).
import fs from "node:fs";

const MAPA = new URL("../../server/practice/generators/", import.meta.url);

// Samostalniki, ki jih generatorji morda ne sklanjajo več, a so že bili napačni.
const STALNI = [
  ["prijatelj", "prijatelja", "prijatelji", "prijateljev"], ["dijak", "dijaka", "dijaki", "dijakov"], ["kroglica", "kroglici", "kroglice", "kroglic"],
  ["leto", "leti", "leta", "let"], ["ura", "uri", "ure", "ur"], ["minuta", "minuti", "minute", "minut"], ["molekula", "molekuli", "molekule", "molekul"],
  ["baterija", "bateriji", "baterije", "baterij"], ["oseba", "osebi", "osebe", "oseb"], ["knjiga", "knjigi", "knjige", "knjig"], ["zob", "zoba", "zobje", "zob"],
  ["rešitev", "rešitvi", "rešitve", "rešitev"], ["fanta", "fanta", "fante", "fantov"], ["proton", "protona", "protoni", "protonov"], ["nevtron", "nevtrona", "nevtroni", "nevtronov"],
  ["dan", "dneva", "dnevi", "dni"], ["dan", "dneva", "dni", "dni"], ["četrtina", "četrtini", "četrtine", "četrtin"], ["milijon", "milijona", "milijoni", "milijonov"], ["milijarda", "milijardi", "milijarde", "milijard"],
];

// Razred števila po zadnjih dveh števkah: 1/101 → 0, 2/102 → 1, 3–4/103–104 → 2, sicer 3 (kot nOf v rng.js).
export const razred = (n) => { const o = Math.abs(n) % 100; return o === 1 ? 0 : o === 2 ? 1 : o === 3 || o === 4 ? 2 : 3; };

export function oblikeIzKode(mapa = MAPA) {
  const oblike = new Map();
  const dodaj = (v) => v.forEach((b, i) => {
    const x = oblike.get(b) || oblike.set(b, new Set()).get(b);
    // Pridevnik: »celi« je dvojina ženskega in množina moškega spola, zato pri 1–4 velja vsaka oblika razen -ih.
    if (v[3].endsWith("ih") && i < 3) [0, 1, 2].forEach((k) => x.add(k));
    else x.add(i);
  });
  STALNI.forEach(dodaj);
  for (const f of fs.readdirSync(mapa).filter((x) => x.endsWith(".js"))) {
    for (const m of fs.readFileSync(new URL(f, mapa), "utf8").matchAll(/"([^"$]+)", "([^"$]+)", "([^"$]+)", "([^"$]+)"\s*[)\]]/g)) {
      const v = m.slice(1, 5);
      // Glagoli imajo pri 1 in 5+ isto obliko ali »je/so«; naštevanja brez skupnega začetka niso sklanjatev.
      if (v[0] === v[3] || v.some((x) => /^(je|sta|so|bo|bosta|bodo|se|jih|ima|imata|en|ena|eno|dva|dve|štirje|tri)( |$)/.test(x))) continue;
      const b = v.map((x) => x.split(" ")[0]);
      if (b.every((x) => x.slice(0, 2) === b[0].slice(0, 2)) && b.every((x) => /^\p{Ll}{2,}$/u.test(x))) dodaj(b);
    }
  }
  return oblike;
}

const STEVILO = /(?<![\p{L}\d,.}{_^(\/%-]|[-−–+·×=] ?|št\. )(?:\$([^$]*= ?)?(\d{1,3}(?:(?:\\,|\\ )?\d{3})*)\$|(\d{1,3}(?:[  .]?\d{3})*))(?![\d,.]*\d) (\p{Ll}+)(?: (\p{Ll}+)|(,))?/gu;
// Pred številom: rodilnik (od 4 prijateljev, reakcija 3 molekul, nimamo 2 enakih) …
const RODILNIK = /(?:^|[\s("»])(?:od|izmed|iz|do|brez|zaradi|namesto|okoli|okrog|mimo|ni|nima|nimamo|vsot[aeio]|vsoto|izbir[aeio]|vseh|zmnožek|produkt|skupin[aeio]|skupino|povprečj[eua]|reakcij[iaeo]|vezav[aeio]|sistem(?:a|u|om)?|gorenj[eua]|mas[aeo]|prostornin[aeo]|števil[aou]|razlik[aeo])(?: \p{Ll}+(?:ih|eh|ega|ga))?(?: natanko| vsaj)?\s*$/iu;
// … ali mestnik in orodnik (v 3 okusih, pred 6 leti, na prvih 4 testih, med 11 števili) z lastnimi oblikami.
const PREDLOG = /(?:^|[\s("»$])(?:pri|po|v|na|ob|o|z|s|med|za|pred|nad|pod)(?: \p{Ll}+ih)?(?: natanko| približno)?(?: \$\d+\$ in)?\s*$/iu;
// Mestnik množine se nikoli ne konča na -i ali -u: »po 9 uri«, »v 5 uri« (pri 2–4 je lahko tožilnik: »vadi po 2 uri«).
const MESTNIK = /(?:^|[\s("»$])(?:pri|po|v|na|ob|o)(?: natanko)?\s*$/iu;
const SKLON = /(?:ih|ah|eh|mi|ma|i|om|em|u|o)$/;
const NI_SAMOSTALNIK = new Set(["enako", "ni", "deli", "delavec"]);
// Naštevanje točk (…, $24$, $4$ točk) in deljenje (pri deljenju s 4 ostanek 1).
// Ob decimalnem številu stoji rodilnik ednine: 8,02 dneva, 13,8 milijarde (ne dni, milijard).
const DECIMALNO = /(?<![\d.,}])\d+(?:\{,\}|,)\d+\$? (\p{Ll}+)/gu;
// Povratni »si« oziroma »se« stoji za »sta« in »so«, pred »je«: sta si ogledala, si je ogledal.
const POVRATNI = /(?<=^|\s)(?:si|se) (?:so|sta)(?= )/gu;
const DRUGO = /(?:\d\$, |\d, |delj\p{L}* (?:s|z) )$/u;

/** Vrne seznam najdenih napak kot odlomke besedila. */
export function napakeSklanjatve(besedilo, oblike) {
  const napake = [];
  const s = String(besedilo || "");
  for (const m of s.matchAll(STEVILO)) {
    const [, enacba, n1, n2, b, b2, vejica] = m;
    const c = razred(Number((n1 || n2).replace(/\D/g, "")));
    const prej = s.slice(Math.max(0, m.index - 40), m.index);
    if (NI_SAMOSTALNIK.has(b) || DRUGO.test(prej) || RODILNIK.test(prej)) continue;
    const mnozina = /(?:ov|ev|ih)$/.test(b);
    const rodilnik = (x) => /(?:ov|ev)$/.test(x) || (oblike.get(x)?.size === 1 && oblike.get(x).has(3));
    const znana = oblike.get(b);
    let napacna = znana ? !znana.has(c) && !(c === 3 && mnozina) : c < 3 && mnozina && b !== "vsakih" && !(c === 0 && /ov$/.test(b)); // »1 kisikov atom«
    // »je $x = 3$ rešitev«: za enačbo beseda ni nujno ob številu, zato tam štejemo le druge besede v rodilniku množine.
    if (enacba) napacna &&= c < 3 && !b.startsWith("rešit") && (rodilnik(b) || c === 0);
    if ((c === 1 || c === 2) && (vejica || !b2) && /(?:ov|ev)$/.test(b) && !RODILNIK.test(prej) && !PREDLOG.test(prej) && !b.startsWith("rešit")) napacna = true; // »2 vodikov,« ni pridevnik
    if (!enacba && MESTNIK.test(prej) && c === 3 && /(?<!m)[iu]$/.test(b)) napacna = true;
    else if (PREDLOG.test(prej)) napacna &&= /ih$/.test(b) ? rodilnik(b2 || "") : rodilnik(b) || !SKLON.test(b);
    const glagol = /(?:^|[\s(])(je|sta|so|bilo)\s*$/.exec(prej)?.[1];
    const samo = !vejica && !/^(?:in|od|star|mlajš)/.test(b2 || "");
    const stevek = glagol && samo && znana?.has(c) && znana.size === 1 && (glagol === "je" ? !enacba && (c === 1 || c === 2) : glagol === "bilo" ? c < 3 : glagol === "so" ? c !== 2 : c !== 1);
    if (napacna || stevek) napake.push(s.slice(Math.max(0, m.index - 30), m.index + m[0].length + 10).replace(/\n/g, " "));
  }
  for (const m of s.matchAll(DECIMALNO)) if (STALNI.some((v) => v[3] === m[1] && v[0] !== m[1]) || (oblike.get(m[1])?.size === 1 && oblike.get(m[1]).has(3))) napake.push(m[0]);
  for (const m of s.matchAll(POVRATNI)) napake.push(s.slice(Math.max(0, m.index - 20), m.index + 25).replace(/\n/g, " "));
  return napake;
}

/** Vsa slovenska besedila naloge, ki jih vidi učenec. */
export const besedilaNaloge = (t) => [t.text, t.hint, ...[].concat(t.solution || []), ...(t.answer?.mistakes || []).map((x) => x?.why), ...(t.answer?.why || []), ...(t.answer?.options || []), ...(t.answer?.items || [])].filter((x) => typeof x === "string");
