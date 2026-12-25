// Skeletno mišično vlakno v štirih prikazih: odsek vlakna v tkivu, miofibrile s sarkoplazemskim retikulumom in T-cevkami,
// ena sarkomera, živčno-mišični stik. Drsnik »Krčenje« skrajša sarkomere: pas A ostane enak, pas I in cona H se zožita.
// Geometrija prikazov je v sosednjih pomožnih modulih skeletno-*.js. Pogodba graditelja: docs/3d.md.
import { videzCelic, BARVE as B } from "../../celice-videz.js";
import { orodja, BARVE_M as C, L0, L1, DEBELI, TANKI } from "./skeletno-orodja.js";
import { prikazVlakno } from "./skeletno-prikaz-vlakno.js";
import { prikazTriada } from "./skeletno-triada.js";
import { prikazSarkomera, KS } from "./skeletno-sarkomera.js";
import { prikazStik } from "./skeletno-stik.js";

export const info = {
  id: "celica-skeletno-misicno-vlakno",
  naslov: "Skeletno mišično vlakno",
  podrocje: "celice",
  predmet: "BIO",
  opis: "Dolga valjasta celica z mnogimi jedri tik pod membrano, polna prečno progastih miofibril. Narisan je kratek odsek tanjšega vlakna v tkivu (vlakna so dolga tudi več centimetrov), od leve proti desni odprt plast za plastjo. Membrane so debelejše, filamenti v prerezih pa večji in redkejši kot v resnici.",
  poskusi: "Izberi »Sarkomera« in premikaj »Krčenje«: kateri pas ostane enako dolg?",
  merilo: { m: 100e-6, oznaka: "100 µm" },
};

// prikaz: merilo = metri na 2 enoti modela, µm = mikrometri na enoto, lega in nagib v odru, smer kamere, okvir
const PRIKAZI = {
  vlakno: { um: 50, lega: [-0.015, 0.112, 0.14], nagib: 0.1, pogled: [0.42, 0.34, 0.84] },
  miofibrila: { um: 4.6, lega: [0, 0, 0.12], nagib: 0.06, pogled: [0.4, 0.42, 0.82] },
  sarkomera: { um: 1 / KS, lega: [0, 0.06, 0], nagib: 0, pogled: [-0.34, 0.26, 0.9] },
  stik: { um: 5.25, lega: [0, 0.14, 0.16], nagib: 0, pogled: [0.16, 0.24, 0.96] },
};

export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka", group = new THREE.Group(), odpad = [];
  const V = videzCelic(THREE, { hi, odpad }), T = orodja(THREE, { hi, odpad });
  const krc = { L: L0, s: 1, B: Object.fromEntries([["z", C.Z], ["m", C.M], ["h", C.H], ["a", C.A], ["i", C.I]].map(([k, b]) => [k, T.hex(b)])) };
  const okolje = { hi, B, krc };
  const GRADNJA = { vlakno: prikazVlakno, miofibrila: prikazTriada, sarkomera: prikazSarkomera, stik: prikazStik };
  const P = {}, deli = {}, BESEDILA = []; // prikaz se zgradi, ko ga kdo prvič odpre: model se zato odpre hitreje
  let pogled = "vlakno", ucbenik = false;
  const zaokrozi = (v) => v.toArray().map((x) => Math.round(x * 1e4) / 1e4);
  function del(id, ime, opis, barva, prikaz) {
    BESEDILA.push({ id, ime, opis, barva, prikaz });
  }
  // ---------- vlakno ----------
  const JEDRO = B.jedro, V1 = "vlakno", V2 = "miofibrila", V3 = "sarkomera", V4 = "stik";
  del("sarkolema", "Sarkolema", "Celična membrana mišičnega vlakna, tu prosojna (na robu dvosloj, debelina povečana). Temne pike v vrstah so odprtine T-cevk, po katerih električni signal pride globoko v vlakno.", C.SARKOLEMA, V1);
  del("sarkoplazma", "Sarkoplazma", "Citoplazma mišičnega vlakna; vsebuje veliko glikogena in mioglobin, ki veže kisik.", "#6b4fb0", V1);
  del("jedra", "Jedra", "Vlakno nastane z zlitjem mnogih celic, zato ima na vsakem milimetru dolžine več deset jeder. So podolgovata, sploščena in ležijo tik pod sarkolemo; več jih je pod živčno-mišičnim stikom.", JEDRO, V1);
  del("miofibrile", "Miofibrile", "Približno 1,5 µm debele niti iz zaporedja sarkomer; v tem vlaknu jih je čez tristo. Njihove proge so poravnane, zato je celo vlakno prečno progasto. Snop v sredini je izvlečen.", "#b82c5e", V1);
  del("sarkoplazemski-retikulum", "Sarkoplazemski retikulum", "Mreža cevk okoli vsake miofibrile, ki hrani kalcijeve ione; ob signalu jih sprosti in sproži krčenje. Narisan je le okoli nekaterih miofibril.", B.ger, V1);
  del("t-cevke", "T-cevke (prečne cevke)", "Vdolbine sarkoleme, ki obkrožajo miofibrile na mejah pasov A in I, po dve na sarkomero. Signal prenesejo do sarkoplazemskega retikuluma.", C.TC, V1);
  del("mitohondriji", "Mitohondriji", "Ležijo med miofibrilami v pasu I, na obeh straneh Z-linije, in v skupinah pod sarkolemo. Z ATP oskrbujejo miozinske glavice in črpalke za kalcij.", B.mitohondrij, V1);
  del("glikogen", "Glikogen", "Zrnca shranjenega sladkorja med miofibrilami; ob naporu se razgradijo v glukozo, iz katere vlakno pridobi ATP.", B.glikogen, V1);
  del("filamenti", "Filamenti", "Konec izvlečene miofibrile: debeli filamenti iz miozina in tanki iz aktina. Narisani so večji in redkejši; natančneje jih pokaže prikaz »Sarkomera«.", C.MIO, V1);
  del("motoricna-ploscica", "Živčno-mišični stik", "Motorična ploščica: končni gumbi aksona se ugreznejo v površino vlakna. Izločijo acetilholin, ki vzdraži sarkolemo in sproži krčenje.", C.PLO, V1);
  del("motoricni-nevron", "Akson motoričnega nevrona", "Prinaša ukaz iz hrbtenjače. Do stika ga ovija mielin, nato se razveji. En nevron oživčuje več vlaken (motorična enota).", "#f2ead8", V1);
  del("bazalna-lamina", "Bazalna lamina", "Tanka plast beljakovin, ki tesno ovija vsako vlakno; na desni je odstranjena. Pod njo ležijo satelitske celice.", C.LAMINA, V1);
  del("endomizij", "Endomizij", "Nežno vezivo s kolagenskimi vlakni okoli vsakega mišičnega vlakna; povezuje ga s sosednjimi vlakni in kapilarami in prenaša silo.", C.VEZ, V1);
  del("satelitska-celica", "Satelitska celica", "Mirujoča matična celica med sarkolemo in bazalno lamino. Ob poškodbi ali vadbi se deli in vlaknu doda nova jedra.", C.SAT, V1);
  del("sosednje-vlakno", "Sosednje mišično vlakno", "Vlakna ležijo vzporedno v snopih. V prečnem prerezu se vidijo miofibrile, skozi površino proseva jedro.", C.SOS, V1);
  del("kapilara", "Kapilara", "Najtanjša žila, široka okoli 5 µm; vsako vlakno jih ima ob sebi več. Prinaša kisik in glukozo ter odnaša ogljikov dioksid in toploto. Desni del je odprt.", C.KAP, V1);
  del("eritrociti", "Rdeče krvničke", "Skozi kapilaro gredo druga za drugo in se pri tem zložijo v obliko padala, ker je žila ožja od njihovega premera (7,5 µm).", C.ERI, V1);
  // ---------- miofibrile s SR in T-cevkami ----------
  del("sarkolema", "Sarkolema", "Membrana vlakna nad miofibrilami (debelina povečana). Na mejah pasov A in I se odpira v T-cevke.", C.SARKOLEMA, V2);
  del("miofibrile", "Miofibrile", "Temni pas A (debeli filamenti), svetli pas I (samo tanki) in tanka temna Z-linija v njem. Od ene Z-linije do druge je ena sarkomera. Mere so za človeško mišico; v nalogah pogosto računamo s sarkomero 2,5 µm in tankimi filamenti 1,0 µm.", "#b82c5e", V2);
  del("filamenti", "Filamenti", "Iz konca miofibrile štrlijo debeli filamenti (miozin) in tanki filamenti (aktin). V resnici je debelih v eni miofibrili več sto.", C.MIO, V2);
  del("sarkoplazemski-retikulum", "Sarkoplazemski retikulum", "Vzdolžne cevke tvorijo mrežo okoli vsake miofibrile. Njihove črpalke po krčenju vračajo kalcijeve ione iz sarkoplazme.", B.ger, V2);
  del("koncne-cisterne", "Končne cisterne", "Razširjena dela retikuluma na obeh straneh T-cevke, polna kalcijevih ionov. Cisterna, T-cevka in cisterna skupaj so triada.", "#2f7fe0", V2);
  del("t-cevke", "T-cevke (prečne cevke)", "Uvihana sarkolema, ki obkroži vsako miofibrilo na mejah pasov A in I: dve na sarkomero. Električni signal v njih odpre kalcijeve kanalčke cistern.", C.TC, V2);
  del("mitohondriji", "Mitohondriji", "Ob Z-liniji med miofibrilami in pod sarkolemo. Prerezana mitohondrija kažeta kriste notranje membrane, kjer nastaja ATP.", B.mitohondrij, V2);
  del("glikogen", "Glikogen", "Zrnca shranjenega sladkorja, hiter vir energije tik ob miofibrilah.", B.glikogen, V2);
  del("kalcijevi-ioni", "Kalcijevi ioni", "Ob signalu stečejo iz končnih cistern med filamente in se vežejo na troponin; tako odprejo vezavna mesta na aktinu.", "#eaff6a", V2);
  // ---------- sarkomera ----------
  del("z-linija", "Z-linija (Z-disk)", "Meja med sosednjima sarkomerama iz beljakovine α-aktinin; nanjo so z obeh strani pripeti aktinski filamenti.", C.ZLIN, V3);
  del("aktin", "Aktinski (tanki) filamenti", "Dve zviti verigi aktina, pri človeku dolgi okoli 1,2 µm. Segajo od Z-linije proti sredini; med krčenjem se ne skrajšajo, ampak zdrsnejo globlje.", C.AKT, V3);
  del("tropomiozin-troponin", "Tropomiozin in troponin", "Tropomiozin v mirovanju zakriva mesta na aktinu, kamor se veže miozin. Ko se kalcij veže na troponin, se tropomiozin odmakne in krčenje steče.", "#b58cff", V3);
  del("miozin", "Miozinski (debeli) filamenti", "Debele niti v sredini sarkomere; njihova dolžina (1,6 µm) določa širino pasu A in se pri krčenju ne spremeni.", C.MIO, V3);
  del("miozinske-glavice", "Miozinske glavice", "Izrastki miozina, ki se z energijo iz ATP pripnejo na aktin, ga potegnejo proti sredini in spustijo, podobno kot veslači. V sredini filamenta jih ni.", C.GLAV, V3);
  del("m-linija", "M-linija", "Sredina sarkomere, kjer beljakovine povezujejo debele filamente med seboj in ohranjajo njihovo razporeditev.", C.MLIN, V3);
  del("titin", "Titin", "Največja beljakovina v človeškem telesu, sega od Z-linije do M-linije. Prožni del v pasu I deluje kot vzmet: preprečuje prevelik razteg in drži miozin v sredini.", B.citoskelet, V3);
  del("pas-a", "Pas A", "Temni pas, širok toliko, kot je dolg miozinski filament; pri krčenju ostane enako širok.", C.MIO, V3);
  del("pas-i", "Pas I", "Svetli pas samo s tankimi filamenti, na obeh straneh Z-linije; pri krčenju se zoži.", C.AKT, V3);
  del("cona-h", "Cona H", "Srednji del pasu A, kjer je samo miozin. Pri krčenju se zoži in izgine, ko se aktinski filamenti srečajo.", C.GLAV, V3);
  // ---------- živčno-mišični stik ----------
  del("motoricna-ploscica", "Končni gumb aksona", "Prerezani živčni končič leži v žlebu mišičnega vlakna. Ko pride signal, vanj vstopijo kalcijevi ioni in mešički izločijo acetilholin.", C.PLO, V4);
  del("motoricni-nevron", "Akson motoričnega nevrona", "Zadnji del aksona brez mielina; v prerezu se vidijo mikrotubuli, po katerih potujejo snovi iz telesa nevrona.", "#f2ead8", V4);
  del("sinapticni-mesicki", "Sinaptični mešički", "Okoli 50 nm veliki mehurčki, vsak z nekaj tisoč molekulami acetilholina. Najgostejši so ob membrani nasproti gub.", B.mesicki, V4);
  del("aktivna-mesta", "Aktivna mesta", "Zgoščeni deli membrane končiča nasproti ustij gub; tu se mešički zlijejo z membrano in izpraznijo.", "#7a2410", V4);
  del("acetilholin", "Acetilholin", "Živčni prenašalec, ki v manj kot milisekundi preide sinaptično špranjo (široka je okoli 50 nm, tu približno dvakrat več). Encim v špranji ga hitro razgradi.", "#ffee58", V4);
  del("acetilholinski-receptorji", "Receptorji za acetilholin", "Zgoščeni so na grebenih gub, naravnost pod aktivnimi mesti. Ko se nanje veže acetilholin, se odprejo in natrijevi ioni vdrejo v vlakno.", "#2fd6e8", V4);
  del("natrijevi-kanalcki", "Napetostni natrijevi kanalčki", "V globini gub; odpre jih sprememba napetosti ob receptorjih in sprožijo akcijski potencial, ki steče po vsej sarkolemi in v T-cevke.", "#b6e33c", V4);
  del("sarkolema", "Sarkolema z gubami", "Membrana vlakna je pod končičem nagubana do 1 µm globoko, pri človeku še posebno gosto. Tako je prostora za več receptorjev in kanalčkov. Debelina je povečana.", C.SARKOLEMA, V4);
  del("bazalna-lamina", "Bazalna lamina", "Tanka plast beljakovin, ki gre tudi skozi sinaptično špranjo; nanjo je pripet encim, ki razgrajuje acetilholin. V gubah ni narisana.", C.LAMINA, V4);
  del("schwannova-celica", "Končna Schwannova celica", "Pokriva končič, ga ščiti in hrani ter ob poškodbi vodi rast novega aksona. V njej je vidno jedro.", "#7fb7ff", V4);
  del("mitohondriji", "Mitohondriji", "V končiču dajejo ATP za polnjenje mešičkov z acetilholinom, pod gubami pa za ionske črpalke.", B.mitohondrij, V4);
  del("jedra", "Jedro pod stikom", "Pod stikom je zbranih več jeder vlakna; v njih so prižgani geni za receptorje acetilholina. Narisano je manjše.", JEDRO, V4);
  del("sarkoplazma", "Sarkoplazma", "Pod stikom je je več kot drugje; v njej so jedra, mitohondriji in ribosomi, miofibrile pa so odmaknjene.", "#6b4fb0", V4);
  del("miofibrile", "Miofibrile", "Prečno progaste niti pod stikom. Skrčijo se, ko signal po T-cevkah pride do njih.", "#b82c5e", V4);

  const P0 = new THREE.Vector3();
  function osveziTocke() {
    group.updateMatrixWorld(true);
    const nazaj = new THREE.Matrix4().copy(group.matrixWorld).invert();
    for (const d of deli[pogled]) { P0.copy(typeof d.lokalna === "function" ? d.lokalna() : d.lokalna); d.tocka = zaokrozi(P0.applyMatrix4(P[pogled].G.matrixWorld).applyMatrix4(nazaj)); }
  }

  // ---------- nadzor ----------
  // Prostornina vlakna se pri krčenju ohrani: dolžina × s, debelina × 1/√s. Razmik filamentov v prikazu »Sarkomera« ostane enak.
  function nastaviKrcenje(v) {
    krc.L = L0 + (L1 - L0) * Math.min(1, Math.max(0, +v || 0)); krc.s = krc.L / L0;
    for (const p of [P.vlakno, P.miofibrila]) p?.G.scale.set(krc.s, 1 / Math.sqrt(krc.s), 1 / Math.sqrt(krc.s));
    for (const p of Object.values(P)) p.krci.forEach((f) => f(krc.s));
    osveziTocke();
  }
  function nastaviPogled(v) { pogled = PRIKAZI[v] ? v : "vlakno"; zagotovi(pogled); for (const [k, p] of Object.entries(P)) p.kos.visible = k === pogled; osveziTocke(); }
  const f1 = (x) => x.toFixed(1).replace(".", ","), krciSe = () => pogled !== "stik";
  const nadzor = [
    { tip: "izbira", id: "pogled", oznaka: "Pogled", moznosti: [["vlakno", "Vlakno"], ["miofibrila", "Miofibrile"], ["sarkomera", "Sarkomera"], ["stik", "Živčni stik"]], vrednost: "vlakno", ob: nastaviPogled },
    { tip: "drsnik", id: "krcenje", oznaka: "Krčenje", min: 0, max: 1, korak: 0.01, vrednost: 0, vidno: krciSe, ob: nastaviKrcenje },
    { tip: "izpis", id: "dolzina", oznaka: "Sarkomera", vidno: krciSe, vrednost: () => `Dolžina sarkomere: ${f1(krc.L)} µm` },
    { tip: "izpis", id: "pasovi", oznaka: "Pasovi", vidno: krciSe, vrednost: () => `pas A: ${f1(DEBELI)} µm · pas I: ${f1(krc.L - DEBELI)} µm · cona H: ${f1(Math.max(0, krc.L - 2 * TANKI))} µm` },
  ];
  // relief je v mikrometrih posameznega prikaza (sarkomera: v enotah modela)
  const NAST = {
    vlakno: { jedra: { tex: "zrna", rf: 3, k: 1 }, mitohondriji: { tex: "gube", rf: 6, k: 0.8 }, sarkoplazma: { tex: "fino", rf: 2 }, miofibrile: { tex: "vlakna", rf: 4, k: 0.5, ton: 0.3 }, filamenti: { tex: null }, "bazalna-lamina": { tex: "vlakna", rf: 2, k: 0.8 }, "sosednje-vlakno": { tex: "vlakna", rf: 2, k: 0.4 }, "sarkoplazemski-retikulum": { tex: "fino", rf: 6, k: 0.6 }, "motoricna-ploscica": { tex: "fino", rf: 1.6, k: 0.5 }, "motoricni-nevron": { tex: "fino", rf: 1.2, k: 0.4 }, kapilara: { tex: "zrna", rf: 1.2, k: 0.5 }, eritrociti: { tex: null }, "satelitska-celica": { tex: "zrna", rf: 3, k: 0.8 }, "t-cevke": { tex: null } },
    miofibrila: { sarkolema: { tex: "fino", rf: 9, k: 0.7 }, miofibrile: { tex: "vlakna", rf: 38, k: 0.5, ton: 0.3 }, filamenti: { tex: null }, "sarkoplazemski-retikulum": { tex: "fino", rf: 26, k: 0.5 }, "koncne-cisterne": { tex: "fino", rf: 24, k: 0.5 }, "t-cevke": { tex: null }, mitohondriji: { tex: "gube", rf: 16, k: 0.8 } },
    sarkomera: { "z-linija": { tex: "fino", rf: 60, k: 0.6 }, "m-linija": { tex: "fino", rf: 80, k: 0.5 }, "*": { tex: null } },
    stik: { "motoricna-ploscica": { tex: "fino", rf: 7, k: 0.35 }, "motoricni-nevron": { tex: "fino", rf: 12, k: 0.6 }, sarkolema: { tex: "fino", rf: 9, k: 0.7 }, sarkoplazma: { tex: "fino", rf: 7, k: 0.3, b: 0.1 }, "schwannova-celica": { tex: "zrna", rf: 9, k: 0.6 }, miofibrile: { tex: "vlakna", rf: 30, k: 0.5, ton: 0.3 }, "bazalna-lamina": { tex: "fino", rf: 20, k: 0.5 }, "*": { tex: null } },
  };
  const UCBENIK = {
    sarkolema: "#e8809a", sarkoplazma: "#f5d6b8", jedra: "#9a6fe0", miofibrile: "#e07a8a", "sarkoplazemski-retikulum": "#35c4b0", "koncne-cisterne": "#1f9c8c",
    "t-cevke": "#f8de72", glikogen: "#f2ecd6", filamenti: "#4a6fd8", "motoricna-ploscica": "#f2a65a", "motoricni-nevron": "#f0dc9a", "bazalna-lamina": "#d9c7a0", endomizij: "#efe3cc",
    "satelitska-celica": "#8fd08a", "sosednje-vlakno": "#e8a0b4", kapilara: "#f0b0b0", eritrociti: "#d03a3a", "kalcijevi-ioni": "#d08a1e",
    "z-linija": "#2f1e80", aktin: "#d94f4f", miozin: "#4a6fd8", "miozinske-glavice": "#8fb0ff", "m-linija": "#5e40bd", titin: "#f5d23c", "tropomiozin-troponin": "#35a83a",
    "pas-a": "#4a6fd8", "pas-i": "#d94f4f", "cona-h": "#b6c3f5", "sinapticni-mesicki": "#f8de72", "aktivna-mesta": "#a03a1e", acetilholin: "#e46aa6",
    "acetilholinski-receptorji": "#28b8dc", "natrijevi-kanalcki": "#68c24a", "schwannova-celica": "#9fc3f0",
  };
  const NE_OVIJA = ["miofibrile", "motoricna-ploscica"]; // ob izbiri SR, T-cevk ali receptorjev morata ostati vidna
  function zagotovi(k) {
    if (P[k]) return P[k];
    const n = PRIKAZI[k], p = (P[k] = GRADNJA[k](THREE, V, T, okolje));
    p.kos = new THREE.Group(); p.kos.position.set(...n.lega); p.kos.rotation.z = n.nagib;
    if (k !== "sarkomera") p.kos.scale.setScalar(1 / n.um); // sarkomera je zgrajena že v enotah modela
    p.kos.add(p.G); p.kos.visible = k === pogled; group.add(p.kos);
    deli[k] = BESEDILA.filter((b) => b.prikaz === k).map(({ prikaz, ...b }) => {
      const [meshes, lokalna] = p.deli[b.id];
      meshes.forEach((m) => { m.userData.del = b.id; });
      return { ...b, meshes, lokalna, tocka: [0, 0, 0], ...(NE_OVIJA.includes(b.id) ? { ovoj: false } : {}) };
    });
    V.poliraj(p.kos, deli[k], NAST[k]);
    p.ucbenik = V.barveUcbenika(deli[k], UCBENIK); // po poliranju, da shrani končne barve
    if (P.vlakno !== p) p.ucbenik.ob(ucbenik);
    if (krc.s !== 1) nastaviKrcenje((krc.L - L0) / (L1 - L0));
    return p;
  }
  zagotovi("vlakno");
  ucbenik = P.vlakno.ucbenik.vrednost;
  nadzor.push({ ...P.vlakno.ucbenik, ob: (v) => { ucbenik = !!v; for (const p of Object.values(P)) p.ucbenik.ob(ucbenik); } }); // stikalo »Barve kot v učbeniku«
  const z = ctx.zacetek || {};
  for (const n of nadzor) if (n.ob && z[n.id] !== undefined) { n.vrednost = z[n.id]; n.ob(z[n.id]); }
  osveziTocke();

  group.userData.preizkus = { zagotovi, krc, PRIKAZI, L0, L1 };
  return {
    group,
    get deli() { return deli[pogled].filter((d) => d.meshes.some((m) => m.visible)); },
    nadzor,
    oder: "celica",
    pogled: () => PRIKAZI[pogled].pogled,
    get merilo() { const um = PRIKAZI[pogled].um * 2; return pogled === "vlakno" ? info.merilo : { m: um * 1e-6, oznaka: `${f1(um)} µm` }; },
    dispose() {
      group.traverse((x) => { x.geometry?.dispose(); if (x.isInstancedMesh) x.dispose(); x.userData.sprosti?.(); });
      odpad.forEach((m) => m.dispose());
    },
  };
}
