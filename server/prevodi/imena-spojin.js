// Imena spojin in izotopov, ki jih generator sestavi iz kosov (»heks« + »an«, »2-bromo-2,3-dimetilbutan«, »cezija-137«): v slovarju
// jih ni, ker nastanejo šele v nalogi. Pretvorijo se po pravilih imenovanja IUPAC, ko je besedilo naloge že angleško (naloga-en.js).
// Beseda se spremeni samo, če jo pravila razčlenijo v celoti (predpone, veriga, končnica); vse drugo ostane, kot je.
const par = (s) => new Map(s.trim().split(/\s+/).map((x) => x.split("=")));
const DOLGOST = par("met=meth et=eth prop=prop but=but pent=pent heks=hex hept=hept okt=oct non=non dek=dec");
const SKUPINA = par(`metil=methyl etil=ethyl propil=propyl izopropil=isopropyl butil=butyl fenil=phenyl vinil=vinyl halogeno=halo bromo=bromo kloro=chloro fluoro=fluoro jodo=iodo
  hidroksi=hydroxy okso=oxo metoksi=methoxy etoksi=ethoxy propoksi=propoxy butoksi=butoxy amino=amino nitro=nitro ciklo=cyclo`);
const VEZ = par("an=an en=en in=yn");
const KONCNICA = par("ol=ol al=al on=one amin=amine diol=diol triol=triol dial=dial diamin=diamine ojska=oic ojske=oic ojsko=oic dien=diene");
const izmed = (...m) => m.flatMap((x) => [...x.keys()]).sort((a, b) => b.length - a.length).join("|");
const LOKANT = "\\d+(?:,\\d+)*";
const IME = new RegExp(
  `(?<![\\p{L}\\\\\\d,])((?:(?:${LOKANT}-)?(?:di|tri|tetra)?(?:${izmed(SKUPINA)})-?)*)(${izmed(DOLGOST)})(?:(a)(-${LOKANT}-)(dien)|(-${LOKANT}-)?(${izmed(VEZ)})(?:(-${LOKANT}-)?(${izmed(KONCNICA)}))?)(?:a|u|om)?(?![\\p{L}])`,
  "giu",
);
const PREDPONA = new RegExp(izmed(SKUPINA), "giu");
const zacetnica = (vzorec, s) => (/^[\d,-]*\p{Lu}/u.test(vzorec) ? s.replace(/\p{L}/u, (x) => x.toUpperCase()) : s);
const spojina = (vse, predpone, dolg, a, lokA, dien, lokVezi = "", vez, lokKonec = "", konec) => {
  const p = predpone.toLowerCase().replace(PREDPONA, (x) => SKUPINA.get(x));
  const veriga = DOLGOST.get(dolg.toLowerCase());
  if (dien) return zacetnica(vse, `${p}${veriga}a${lokA}diene`);
  const k = konec && KONCNICA.get(konec.toLowerCase());
  const e = !k || /^[dt]/.test(k) ? "e" : ""; // butan-1-ol, a butane-1,4-diol
  return zacetnica(vse, `${p}${veriga}${lokVezi}${VEZ.get(vez.toLowerCase())}${e}${lokKonec}${k || ""}`);
};

const IZOTOP = par(`vodik=hydrogen devterij=deuterium tritij=tritium helij=helium litij=lithium berilij=beryllium bor=boron ogljik=carbon dušik=nitrogen kisik=oxygen fluor=fluorine natrij=sodium
  fosfor=phosphorus žveplo=sulfur klor=chlorine kalij=potassium kalcij=calcium krom=chromium železo=iron kobalt=cobalt nikelj=nickel baker=copper cink=zinc galij=gallium kripton=krypton stroncij=strontium
  itrij=yttrium cirkonij=zirconium molibden=molybdenum tehnecij=technetium indij=indium jod=iodine ksenon=xenon cezij=caesium barij=barium iridij=iridium zlato=gold talij=thallium svinec=lead bizmut=bismuth
  polonij=polonium radon=radon radij=radium aktinij=actinium torij=thorium protaktinij=protactinium uran=uranium neptunij=neptunium plutonij=plutonium americij=americium srebro=silver
  bakra=copper nikla=nickel svinca=lead`);
const element = (b) => [b, b.replace(/[auo]$|[oe]m$/, ""), b.replace(/j[au]$|jem$/, ""), b.replace(/[aeu]$/, "o")].map((x) => IZOTOP.get(x)).find(Boolean); // cezija, fosforja, železa
const Z_MASNIM = /(?<![\p{L}\\])(\p{L}{3,})-(\d{1,3}m?)(?![\p{L}\d-])/gu;

// Del imena je preveden sam (propan → propane), končnica pa mu sledi v predlogi: »propaneal« → propanal. Enako, ko je ime že
// angleško: iz »pentan-3-one« nastane »pentane-3-one« → pentan-3-one (butane-1,4-diol ohrani e).
const ODVECNI_E = /((?:meth|eth|prop|but|pent|hex|hept|oct)(?:an|(?:-\d+(?:,\d+)*-)?[ey]n))e(?=(?:-\d+(?:,\d+)*-)?(?:al|ol|one|oic|amine|amide|oate|oyl)(?!\p{L}))/gu;

/** Angleška imena sestavljenih spojin in izotopov v besedilu naloge. */
export function imenaSpojin(s) {
  return /[a-zčšž]{2}/i.test(s)
    ? s.replace(IME, spojina).replace(ODVECNI_E, "$1").replace(Z_MASNIM, (vse, b, n) => {
        const en = element(b.toLowerCase());
        return en ? `${zacetnica(b, en)}-${n}` : vse;
      })
    : s;
}
