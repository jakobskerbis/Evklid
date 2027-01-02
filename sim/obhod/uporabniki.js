// Digitalni uporabniki za obhod celega Evklida: vsak gleda aplikacijo iz svoje perspektive
// (starost, vloga, naprava, izkušnje s tehnologijo, dostopnost) in poskusi svoje funkcije iz kataloga (funkcije.js).
//
// Polja:
//   id, ime, starost, spol ("m"/"z"), vloga (ucenec, dijak, student, stars, ucitelj, obiskovalec)
//   opis          značaj in okoliščine (kako uporablja aplikacije, kaj ga jezi)
//   tehnika       izkušnje s tehnologijo 1–5
//   naprava       telefon | tablica | racunalnik
//   okolje        nastavitve brskalnika: jezik (locale), temno, manjGibanja, vsiljeneBarve
//   dostopnost    bralnik (vidi samo drevo dostopnosti, brez slike), tipkovnica (samo tipke, brez klikov),
//                 povecava (npr. 2 = 200 %), vid (Chromova emulacija: deuteranopia, protanopia, tritanopia,
//                 achromatopsia, blurredVision, reducedContrast), pocasno (3G)
//   zacetek       "nov" (sam gre skozi pristajalno stran in registracijo) ali "profil" (račun in profil pripravi skripta)
//   profil        izbira stopnje ob novem profilu (gumbi .lp-opt), npr. ["OSNOVNA_SOLA", "7. razred"]
//   otrok         true: profil je otrokov (ustvari ga starš s soglasjem), false: lasten profil
//   funkcije      id-ji funkcij iz kataloga, ki jih poskusi (v tem vrstnem redu)
//   pomembno      na kaj je ta perspektiva posebej pozorna (ocenjevanje in predlogi)

export const UPORABNIKI = [
  {
    id: "maja-6r", ime: "Maja", starost: 11, spol: "z", vloga: "ucenec", tehnika: 3, naprava: "telefon",
    opis: "Učenka 6. razreda. Rada ima živali in emojije, dolgih besedil ne bere, hitro tapka. Mami je rekla, da bo vadila matematiko, a bi se raje igrala.",
    zacetek: "profil", profil: ["OSNOVNA_SOLA", "6. razred"], otrok: true,
    funkcije: ["ucna-pot", "vadnica", "namigi", "uvodni-ogled", "igre", "zbirke", "kartice", "instruktor", "nazaj"],
    pomembno: ["ali je jasno brez branja dolgih besedil", "ali je zabavno", "ali je primerno za 11 let"],
  },
  {
    id: "nik-9r-npz", ime: "Nik", starost: 14, spol: "m", vloga: "ucenec", tehnika: 4, naprava: "racunalnik",
    opis: "Vesten devetošolec, maja piše NPZ iz matematike in ga je strah. Vse prebere natančno in si dela zapiske.",
    zacetek: "profil", profil: ["OSNOVNA_SOLA", "9. razred"], otrok: true,
    funkcije: ["npz-matura", "poskusni-izpit", "priprava", "urnik", "test-predznanja", "napredek", "ucbenik", "kalkulator", "pretvornik", "tekmovanja"],
    pomembno: ["ali mu Evklid pove, kaj mora ponoviti", "ali so naloge podobne NPZ", "pravilnost"],
  },
  {
    id: "jan-maturant", ime: "Jan", starost: 18, spol: "m", vloga: "dijak", tehnika: 4, naprava: "telefon",
    opis: "Maturant gimnazije, matematika na višji ravni. Utrujen, uči se zvečer v postelji na telefonu. Evklid je našel sam in si bo naredil račun.",
    zacetek: "nov", profil: ["SREDNJA_SOLA", "4. letnik", "VR"], otrok: false,
    funkcije: ["registracija", "prijava", "npz-matura", "poskusni-izpit", "ustno", "graf", "skener", "preveri-se", "instruktor-podrobneje", "brez-povezave", "namestitev"],
    pomembno: ["hitrost na telefonu", "ali je na ravni mature", "ali deluje z eno roko"],
  },
  {
    id: "gal-fmf", ime: "Gal", starost: 19, spol: "m", vloga: "student", tehnika: 5, naprava: "racunalnik",
    opis: "Študent 1. letnika fizike na UL FMF. Kritičen do poenostavitev, opazi vsako napako v formuli. Pred kolokvijem.",
    zacetek: "profil", profil: ["UNIVERZA", "UL", "UL-FMF", "UL-FMF-FIZ", "1. letnik"], otrok: false,
    funkcije: ["fakultetne-lekcije", "lekcija-vaja", "statistika", "graf", "instruktor-slika", "tipkovnica", "zvezek", "okna", "kalkulator", "preveri-se"],
    pomembno: ["strokovna pravilnost in raven", "viri", "hitrost dela s tipkovnico"],
  },
  {
    id: "mojca-mama", ime: "Mojca", starost: 44, spol: "z", vloga: "stars", tehnika: 2, naprava: "racunalnik",
    opis: "Mama dveh otrok (Maja, 6. razred, in Nik, 9. razred). Računovodkinja, aplikacij ne mara, boji se, da bo otrok z AI goljufal. Ima malo časa.",
    zacetek: "nov", profil: ["OSNOVNA_SOLA", "6. razred"], otrok: true,
    funkcije: ["pristajalna", "registracija", "nov-profil", "profil-otroka", "menjava-profila", "racun", "stran-starsi", "napredek", "placilo", "pogoji-zasebnost"],
    pomembno: ["ali razume brez tehničnih izrazov", "ali ve, koliko stane", "varnost otroka in zasebnost"],
  },
  {
    id: "franc-dedek", ime: "Franc", starost: 68, spol: "m", vloga: "stars", tehnika: 1, naprava: "tablica",
    dostopnost: { povecava: 1.5 },
    opis: "Upokojen strojnik, popoldne pazi na vnukinjo. Na tablici ima povečano pisavo, slabo vidi majhne gumbe, angleških izrazov ne razume.",
    zacetek: "profil", profil: ["OSNOVNA_SOLA", "5. razred"], otrok: true,
    funkcije: ["pristajalna", "o-evklidu", "stran-starsi", "nastavitve", "dostopnost-nastavitve", "mnenje"],
    pomembno: ["velikost gumbov in pisave", "jasna slovenščina brez angleških izrazov", "ali se izgubi"],
  },
  {
    id: "tadeja-uciteljica", ime: "Tadeja", starost: 38, spol: "z", vloga: "ucitelj", tehnika: 3, naprava: "racunalnik",
    opis: "Učiteljica matematike na osnovni šoli. Premisli, ali bi Evklid priporočila razredu. Pozorna je na učni načrt, pravilnost in na to, ali AI naredi domačo nalogo namesto učenca.",
    zacetek: "profil", profil: ["OSNOVNA_SOLA", "7. razred"], otrok: false,
    funkcije: ["ucitelj", "sole", "pilot", "ucbenik", "vadnica", "instruktor", "o-evklidu", "pogoji-zasebnost"],
    pomembno: ["skladnost z učnim načrtom", "AI ne reši domače naloge", "pregled nad razredom"],
  },
  {
    id: "ana-bralnik", ime: "Ana", starost: 16, spol: "z", vloga: "dijak", tehnika: 4, naprava: "racunalnik",
    dostopnost: { bralnik: true, tipkovnica: true },
    opis: "Slepa dijakinja 2. letnika gimnazije. Uporablja bralnik zaslona (NVDA) in samo tipkovnico. Formule posluša. Hitro obupa, če gumb nima imena.",
    zacetek: "profil", profil: ["SREDNJA_SOLA", "2. letnik", "VR"], otrok: false,
    funkcije: ["vadnica", "ucbenik", "instruktor", "kalkulator", "nastavitve", "dostopnost-nastavitve", "nazaj"],
    pomembno: ["imena gumbov in polj", "vrstni red fokusa", "ali se formule preberejo smiselno", "obvestila o pravilnem in napačnem odgovoru"],
  },
  {
    id: "marko-tipkovnica", ime: "Marko", starost: 17, spol: "m", vloga: "dijak", tehnika: 5, naprava: "racunalnik",
    dostopnost: { tipkovnica: true },
    opis: "Dijak z mišično distrofijo, miške ne more uporabljati, vse dela s tipkovnico (Tab, Enter, puščice, Esc). Vidi dobro.",
    zacetek: "profil", profil: ["SREDNJA_SOLA", "3. letnik", "VR"], otrok: false,
    funkcije: ["vadnica", "kalkulator", "skener", "instruktor", "tipkovnica", "videz", "okna", "poskusni-izpit"],
    pomembno: ["viden fokus", "pasti za fokus (okna, meniji)", "bližnjice na tipkovnici"],
  },
  {
    id: "vesna-slabovidna", ime: "Vesna", starost: 15, spol: "z", vloga: "dijak", tehnika: 3, naprava: "telefon",
    dostopnost: { povecava: 2 },
    opis: "Slabovidna dijakinja 1. letnika. Na telefonu ima pisavo povečano na 200 %. Ne mara vodoravnega drsenja in odrezanega besedila.",
    zacetek: "profil", profil: ["SREDNJA_SOLA", "1. letnik", "OR"], otrok: false,
    funkcije: ["ucna-pot", "vadnica", "lekcija-vaja", "simulacije", "3d-svet", "kalkulator"],
    pomembno: ["odrezano ali prekrito besedilo pri povečavi", "kontrast", "vodoravno drsenje"],
  },
  {
    id: "luka-barve", ime: "Luka", starost: 13, spol: "m", vloga: "ucenec", tehnika: 4, naprava: "racunalnik",
    dostopnost: { vid: "deuteranopia" },
    opis: "Osmošolec z barvno slepoto (rdeče-zelena). Pri igrah in grafih pogosto ne ve, kaj je prav in kaj narobe, če je razlika samo v barvi.",
    zacetek: "profil", profil: ["OSNOVNA_SOLA", "8. razred"], otrok: true,
    funkcije: ["vadnica", "napredek", "graf", "igre", "lige", "laboratorij", "simulacije"],
    pomembno: ["ali je pravilno/napačno razvidno brez barve", "legende grafov", "barve v igrah"],
  },
  {
    id: "eva-disleksija", ime: "Eva", starost: 16, spol: "z", vloga: "dijak", tehnika: 3, naprava: "telefon",
    opis: "Dijakinja z disleksijo. Dolgi odstavki jo utrudijo, zamenjuje podobne črke, raje posluša kot bere. Piše z veliko tipkarskimi napakami.",
    zacetek: "profil", profil: ["SREDNJA_SOLA", "2. letnik", "OR"], otrok: false,
    funkcije: ["ucbenik", "lekcija-vaja", "instruktor", "dostopnost-nastavitve", "kartice", "preveri-se"],
    pomembno: ["dolžina in razčlenjenost besedila", "branje na glas", "toleranca do tipkarskih napak"],
  },
  {
    id: "ziga-nestrpen", ime: "Žiga", starost: 12, spol: "m", vloga: "ucenec", tehnika: 4, naprava: "telefon",
    opis: "Sedmošolec z ADHD. Nič ne bere, tapka po vsem, kar je barvito, po minuti se naveliča. Hoče točke in lestvice.",
    zacetek: "profil", profil: ["OSNOVNA_SOLA", "7. razred"], otrok: true,
    funkcije: ["igre", "ucna-pot", "vadnica", "lige", "zbirke", "koticek", "deli", "nadaljuj"],
    pomembno: ["kaj se zgodi ob naključnem tapkanju", "ali ga aplikacija zadrži", "napake ob hitrem klikanju"],
  },
  {
    id: "liam-en", ime: "Liam", starost: 15, spol: "m", vloga: "dijak", tehnika: 4, naprava: "racunalnik",
    okolje: { jezik: "en-GB" },
    opis: "Britanski dijak, ki z družino eno leto živi v Ljubljani in hodi na mednarodno šolo. Slovensko skoraj ne zna. Pričakuje, da je vse v angleščini.",
    zacetek: "nov", profil: ["SREDNJA_SOLA", "1. letnik", "OR"], otrok: false,
    funkcije: ["pristajalna", "registracija", "jezik", "ucbenik", "vadnica", "izpitne-pole-en", "instruktor"],
    pomembno: ["mešanje slovenščine in angleščine", "ali razume, kaj je NPZ/matura", "prevod formul in enot"],
  },
  {
    id: "tjasa-3g", ime: "Tjaša", starost: 14, spol: "z", vloga: "ucenec", tehnika: 3, naprava: "telefon",
    dostopnost: { pocasno: true },
    opis: "Devetošolka s podeželja s starim telefonom in slabim mobilnim signalom (3G). Prenos podatkov ji hitro zmanjka.",
    zacetek: "profil", profil: ["OSNOVNA_SOLA", "9. razred"], otrok: true,
    funkcije: ["ucna-pot", "ucbenik", "3d-svet", "laboratorij", "brez-povezave", "namestitev", "igre"],
    pomembno: ["čas nalaganja", "kaj vidi med čakanjem", "poraba podatkov (velike slike, 3D)"],
  },
  {
    id: "rok-temni", ime: "Rok", starost: 17, spol: "m", vloga: "dijak", tehnika: 5, naprava: "racunalnik",
    okolje: { temno: true, manjGibanja: true },
    opis: "Dijak 3. letnika, ima migreno: uporablja temni način in izklopljene animacije. Rad raziskuje simulacije in 3D.",
    zacetek: "profil", profil: ["SREDNJA_SOLA", "3. letnik", "VR"], otrok: false,
    funkcije: ["videz", "graf", "statistika", "zvezek", "laboratorij", "simulacije", "3d-svet"],
    pomembno: ["berljivost v temnem načinu", "ali se animacije res ustavijo", "svetli bliski"],
  },
  {
    id: "petra-zasebnost", ime: "Petra", starost: 41, spol: "z", vloga: "stars", tehnika: 4, naprava: "racunalnik",
    opis: "Mama in pravnica za varstvo podatkov. Preden otroku dovoli AI, natančno prebere pogoje in preveri, kaj se zgodi s podatki. Nezaupljiva do »brezplačnega«.",
    zacetek: "profil", profil: ["OSNOVNA_SOLA", "8. razred"], otrok: true,
    funkcije: ["pogoji-zasebnost", "izvoz-izbris", "racun", "placilo", "stran-starsi", "sole", "vabilo"],
    pomembno: ["GDPR, soglasje, starost otroka", "kje so podatki in kdo jih bere", "jasna cena in odpoved"],
  },
  {
    id: "nina-obiskovalka", ime: "Nina", starost: 16, spol: "z", vloga: "obiskovalec", tehnika: 4, naprava: "telefon",
    opis: "Dijakinja, ki je Evklid videla na Instagramu. Najprej bi rada videla, kaj zna, brez registracije. Če jo kaj zmede, zapre zavihek.",
    zacetek: "nov", profil: ["SREDNJA_SOLA", "2. letnik", "OR"], otrok: false,
    funkcije: ["pristajalna", "kalkulator-samostojen", "3d-samostojen", "o-evklidu", "registracija", "vabilo"],
    pomembno: ["prvi vtis v 10 sekundah", "kaj lahko brez računa", "zaupanje"],
  },
];

export function findUporabniki(sel = "all") {
  if (!sel || sel === "all") return UPORABNIKI;
  return sel.split(",").map((s) => {
    const id = s.trim();
    const u = UPORABNIKI.find((x) => x.id === id) || UPORABNIKI.find((x) => x.id.startsWith(id));
    if (!u) throw new Error(`Ni uporabnika »${id}«. Seznam: node sim/obhod/run.js --seznam`);
    return u;
  });
}

// Kratek opis perspektive za poročilo in za poziv modela.
export function perspektiva(u) {
  const d = u.dostopnost || {};
  const o = u.okolje || {};
  const bits = [u.naprava];
  if (d.bralnik) bits.push("bralnik zaslona");
  if (d.tipkovnica) bits.push("samo tipkovnica");
  if (d.povecava) bits.push(`povečava ${Math.round(d.povecava * 100)} %`);
  if (d.vid) bits.push({ deuteranopia: "devteranopija", protanopia: "protanopija", tritanopia: "tritanopija", achromatopsia: "brez barv", blurredVision: "zamegljen vid", reducedContrast: "slab kontrast" }[d.vid] || d.vid);
  if (d.pocasno) bits.push("počasna povezava 3G");
  if (o.temno) bits.push("temni način");
  if (o.manjGibanja) bits.push("manj gibanja");
  if (o.jezik && !/^sl/.test(o.jezik)) bits.push(`jezik ${o.jezik}`);
  return bits.join(", ");
}
