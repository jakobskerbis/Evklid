// Iskanje v 3D svetu: zbirka /3d (stran.js) in atlas (atlas-iskanje.js). Brez uvozov, da ga preizkus naloži v Node
// (test/3d/3d-iskanje.test.js). Pravila: brez strešic in velikih črk; ujemanje od začetka besede (»oko« ne najde več
// »šesterokotni«, »dna« ne »palisadna«); koren besede (»sonce« → »sončni«, »ledvice« → »ledvica«); ključne besede
// (kljucne: »valj« → Geometrijska telesa). Ujemanje sredi besede velja le, ko drugega zadetka ni (vsaj 4 črke).
export const brezStresic = (s) => String(s ?? "").normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();
export const vBesede = (s) => brezStresic(s).split(/[^\p{L}\p{M}\p{N}]+/u).filter(Boolean);

// Koren slovenske besede: brez sklonila (ostanejo vsaj 3 črke). Le za iskanje, ne za jezikovno rabo.
const korenov = new Map(); // ista beseda se ocenjuje v tisočih vrsticah atlasa
const KONCNICE = /(?:skega|skemu|skih|skim|ega|emu|imi|ami|ih|im|em|om|am|ah|eh|ov|ev|a|e|i|o|u)$/;
export function koren(beseda) {
  const b = brezStresic(beseda);
  const k = b.replace(KONCNICE, "");
  return k.length >= 3 ? k : b;
}

// Ocena ene iskane besede v seznamu besed polja: cela beseda 4, začetek besede 3, koren 2, sicer 0.
// brezKorena: latinska in angleška imena (koren »lun« od »luna« bi našel »Lungs«, »ven« od »vena« »Ventricle«).
// Kratka beseda (do 3 črke) v dolgem besedilu (samoCele) šteje le kot cela beseda: »oko« naj ne najde »okoli«.
export function ocenaBesede(b, polje, { samoCele = false, brezKorena = false } = {}) {
  if (polje.includes(b)) return 4;
  if (samoCele && b.length <= 3) return 0;
  if (polje.some((x) => x.startsWith(b))) return 3;
  if (brezKorena || b.length <= 3) return 0;
  if (!korenov.has(b)) korenov.set(b, koren(b));
  const k = korenov.get(b);
  return polje.some((x) => x.startsWith(k)) ? 2 : 0;
}

// polja: [{ besede, teza, samoCele, brezKorena }]. Vsaka iskana beseda se mora ujemati v vsaj enem polju; vrne vsoto najboljših ocen
// ali -1. sredina: dovoli tudi ujemanje sredi besede.
export function oceni(iskane, polja, sredina = false) {
  let vsota = 0;
  for (const b of iskane) {
    let naj = 0;
    for (const p of polja) naj = Math.max(naj, ocenaBesede(b, p.besede, p) * p.teza);
    if (!naj && sredina && b.length >= 4 && polja.some((p) => p.besede.some((x) => x.includes(b)))) naj = 0.5;
    if (!naj) return -1;
    vsota += naj;
  }
  return vsota;
}

// Zadetki po oceni; brez zadetka še enkrat z ujemanjem sredi besede (sredina: false = ne). poljaZa(x) → polja; razvrsti:
// dodatni vrstni red.
export function poisci(seznam, q, poljaZa, { dodatek = () => 0, razvrsti = () => 0, sredina = true } = {}) {
  const iskane = vBesede(q);
  if (!iskane.length) return [];
  for (const vmes of sredina ? [false, true] : [false]) {
    const z = [];
    for (const x of seznam) {
      const o = oceni(iskane, poljaZa(x), vmes);
      if (o >= 0) z.push([x, o + dodatek(x, iskane)]);
    }
    if (z.length) return z.sort((a, b) => b[1] - a[1] || razvrsti(a[0], b[0])).map(([x]) => x);
  }
  return [];
}

// Ključne besede modelov zbirke: izrazi, ki jih učenec vpiše, v naslovu in opisu pa jih ni.
export const KLJUCNE = {
  atlas: "človek telo anatomija kosti kost okostje skelet mišice organi žile živci koža",
  mikroskop: "preparat tkivo povečava histologija",
  "celica-zivalska": "organeli jedro mitohondrij ribosom lizosom membrana citoplazma evkariont",
  "celica-rastlinska": "organeli jedro mitohondrij kloroplast vakuola stena evkariont rastlina",
  "celice-primerjava": "razlike organeli",
  "celica-bakterijska": "prokariont mikrob",
  "celica-kvasovka": "kvas gliva glive",
  "virus-bakteriofag-t4": "fag virusi",
  "virus-sars-cov-2": "korona covid virusi",
  "virus-hiv": "aids virusi",
  "celica-nevron": "živčna celica živec živčevje možgani sinapsa akson dendrit",
  "celica-gladka-misicna": "mišica",
  "celica-skeletno-misicno-vlakno": "mišica sarkomera aktin miozin",
  "celica-srcna-misicna": "srce mišica miokard",
  "celica-eritrocit": "krvna celica krvne celice kri rdeče hemoglobin",
  "celica-levkociti": "krvna celica krvne celice kri limfocit nevtrofilec monocit imunski odpornost",
  "celica-trombocit": "krvna celica krvne celice kri strjevanje",
  "celica-epitelna": "epitel črevo koža",
  "celica-casasta": "črevo sluz",
  "celica-osteocit": "kost kosti",
  "celica-mascobna": "maščevje mast",
  "celica-spermij": "sperma spolna celica gameta moški",
  "celica-jajcece": "jajčece spolna celica gameta ženska",
  "celica-palicica-cepek": "oko vid čutilo mrežnica fotoreceptor",
  "celica-palisadna": "list rastlina klorofil",
  "celica-zapiralka": "list rastlina stoma dihanje",
  "celica-koreninski-lasek": "korenina rastlina voda osmoza",
  "celica-ksilem-floem": "steblo rastlina žila prevajalno tkivo",
  "celica-ameba": "praživali protist",
  "celica-paramecij": "praživali protist",
  "celica-evglena": "praživali protist alga",
  "organ-mozgani": "glava živčevje mali veliki skorja",
  "organ-srce": "krvožilje obtočila aorta preddvor prekat kri",
  "organ-oko": "vid čutilo zrklo roženica mrežnica zenica leča",
  "organ-pljuca": "dihala dihanje bronhij sapnik mešički zrak",
  "organ-ledvica": "ledvice ledvici sečila izločala seč urin",
  "organ-jetra": "prebavila žolč žolčnik",
  "organ-mreznica": "oko vid",
  "organ-mesicki": "pljuča alveola alveole dihanje",
  "organ-nefron": "ledvica ledvice seč urin",
  "organ-jetrni-reznjic": "jetra lobulus žolč",
  "elektricno-polje": "naboj elektrika coulomb silnica",
  "magnetno-polje": "magnet tuljava silnica elektromagnet",
  atom: "elektron proton nevtron jedro lupina bohr",
  orbitale: "elektron orbitala kvantna",
  "periodni-sistem": "element elementi tabela mendelejev",
  molekule: "molekula vez voda metan vsepr spojina",
  kristali: "kristal sol nacl diamant grafit mreža",
  dnk: "dnk dna rna rnk gen genetika vijačnica nukleotid dedni zapis kromosom",
  beljakovina: "protein aminokislina encim hemoglobin inzulin",
  telesa: "valj stožec krogla kocka kvader prizma piramida geometrija prostornina površina presek polieder",
  "graf-ploskev": "funkcija ploskev paraboloid sedlo",
  mitoza: "delitev celice kromosom profaza metafaza anafaza telofaza",
  mejoza: "delitev celice kromosom spolne celice gamete",
  fotosinteza: "kloroplast klorofil list rastlina calvinov cikel tilakoida",
  "sinteza-beljakovin": "protein transkripcija translacija ribosom gen dna dnk rna rnk mrna",
  "soncni-sistem": "sonce planeti planet zemlja mars jupiter saturn merkur venera uran neptun osončje vesolje",
  "letni-casi": "sonce zemlja pomlad poletje jesen zima solsticij enakonočje",
  "lunine-mene": "luna mesec ščip mlaj krajec zemlja",
  mrki: "sonce luna mesec zemlja senca",
};

// Modeli zbirke po iskanju: naslov pred ključnimi besedami, te pred opisom in področjem.
export function najdi(modeli, q, { sredina = true } = {}) {
  return poisci(modeli, q, (m) => [
    { besede: vBesede(m.naslov), teza: 3 },
    { besede: vBesede(KLJUCNE[m.id]), teza: 2 },
    { besede: vBesede(`${m.opis || ""} ${m.podrocjeIme || ""}`), teza: 1, samoCele: true },
  ], { sredina });
}
