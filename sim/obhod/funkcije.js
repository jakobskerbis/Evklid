// Katalog funkcij Evklida za obhod digitalnega razreda (sim/obhod).
// Vsaka funkcija ima cilj, ki ga AI uporabnik poskusi doseči sam (kot resničen uporabnik, brez navodil,
// kje je kaj), in pot, po kateri jo doseže preprost obhod brez modela (--skripta), da tečejo vsaj samodejna
// preverjanja dostopnosti in videza. Pot je samo bližnjica za suhi zagon; AI uporabnik je ne vidi.
//
// Polja:
//   id, ime, podrocje   oznaka, ime za poročilo, skupina v poročilu
//   novo                datum, ko je funkcija prišla ali se bistveno spremenila (od 11/2026), sicer null
//   cilj                naloga za AI uporabnika (v prvi osebi, kot bi jo rekel resničen uporabnik)
//   vloge               kdo jo uporablja: ucenec, dijak, student, stars, ucitelj, obiskovalec
//   stopnje             OS, SS, UNI (prazno = vse)
//   pot                 koraki suhega obhoda: { pojdi }, { zavihek }, { klik }, { vpisi: [izbirnik, besedilo] }, { tipka }, { cakaj }
//   vidno               izbirnik, ki je viden, ko je funkcija odprta (za poročilo »doseženo«)
//   racun               true: potrebuje prijavljen račun staršev (stran za starše, učitelje, Račun)
//   odjavljen           true: funkcija za neprijavljenega obiskovalca (suhi obhod jo odpre v novem oknu brez prijave)
//   brezPovezave        true: med funkcijo brskalnik nima povezave

// Bližnjico z naslovom (?pogled=) pozna aplikacija le za nekatere poglede (public/app.js START_VIEW); druge odpre
// suhi obhod kot uporabnik: zavihek zgoraj ali spodaj, sicer »Jaz« → seznam.
const URL_POGLEDI = ["chat", "graph", "uci", "textbook", "lab", "3d"];
const V = (pogled) => (URL_POGLEDI.includes(pogled) ? { pojdi: `/?pogled=${pogled}` } : { zavihek: pogled });

export const PODROCJA = {
  vstop: "Vstop, račun in profili",
  ucenje: "Učenje in vaja",
  ucbenik: "Učbenik, laboratorij in 3D",
  instruktor: "AI inštruktor",
  orodja: "Orodja (kalkulator, skener, zvezek)",
  izpiti: "Izpiti in tekmovanja",
  motivacija: "Motivacija (igre, lige, zbirke)",
  nastavitve: "Nastavitve, videz in jezik",
  starsi: "Starši, učitelji in šole",
  splet: "Javne strani",
  aplikacija: "Aplikacija (namestitev, brez povezave, Nazaj)",
};

export const FUNKCIJE = [
  // ---------- vstop ----------
  { id: "pristajalna", odjavljen: true, ime: "Pristajalna stran", podrocje: "vstop", novo: null, vloge: ["obiskovalec", "stars", "ucenec", "dijak", "student"], cilj: "Odprl si evklid.app prvič. Ugotovi, kaj Evklid je, za koga je in koliko stane, preden se kamor koli prijaviš.", pot: [{ pojdi: "/" }], vidno: "#view-auth .land" },
  { id: "registracija", odjavljen: true, ime: "Registracija računa in potrditev e-naslova", podrocje: "vstop", novo: "2026-12", vloge: ["stars", "dijak", "student"], cilj: "Ustvari si račun, potrdi e-naslov (povezava za potrditev se v preizkusni različici pokaže na zaslonu) in pridi do prvega zaslona aplikacije.", pot: [{ pojdi: "/#registracija" }], vidno: "#auth-form" },
  { id: "prijava", odjavljen: true, ime: "Prijava, napačno geslo in pozabljeno geslo", podrocje: "vstop", novo: "2026-12", vloge: ["stars", "dijak", "student"], cilj: "Odjavi se in se spet prijavi. Enkrat namenoma vpiši napačno geslo in poglej, ali je jasno, kaj narediti, če geslo pozabiš.", pot: [{ pojdi: "/#prijava" }], vidno: "#auth-form" },
  { id: "nov-profil", ime: "Nov profil (uvod, izbira šole in razreda)", podrocje: "vstop", novo: "2026-11", vloge: ["ucenec", "dijak", "student", "stars"], cilj: "Ustvari profil zase (ali za otroka) z imenom, šolo in razredom ali letnikom, tako da dobiš snov, ki jo res imaš v šoli.", pot: [], vidno: "#view-path" },
  { id: "profil-otroka", ime: "Profil za otroka, soglasje starša", podrocje: "vstop", novo: "2026-11", vloge: ["stars"], racun: true, cilj: "Dodaj še drugega otroka kot nov profil in preveri, da vsak otrok vidi svojo snov.", pot: [V("account")], vidno: "#view-account" },
  { id: "menjava-profila", ime: "Menjava in zaklep profila", podrocje: "vstop", novo: null, vloge: ["stars", "ucenec"], racun: true, cilj: "Preklopi med profili in ugotovi, ali lahko otrok profil zaklene z geslom, da ga bratec ne odpre.", pot: [{ pojdi: "/" }, { klik: "#profile-btn" }], vidno: "#profile-pop" },
  { id: "uvodni-ogled", ime: "Vodič ob prvi uporabi in vprašalnik zanimanj", podrocje: "vstop", novo: null, vloge: ["ucenec", "dijak"], cilj: "Po prvi nalogi preglej vodič po aplikaciji in vprašalnik, kaj te zanima. Ali je jasen in ali ga lahko preskočiš?", pot: [V("settings"), { klik: "#tour-again" }], vidno: "#tour" },
  { id: "racun", ime: "Račun: naročnina, otroci, geslo, odjava", podrocje: "vstop", novo: "2026-12", vloge: ["stars"], racun: true, cilj: "Najdi, kje vidiš naročnino, spremeniš geslo računa in se odjaviš z vseh naprav.", pot: [V("account")], vidno: "#view-account" },
  { id: "izvoz-izbris", ime: "Izvoz in izbris podatkov (zasebnost)", podrocje: "vstop", novo: null, vloge: ["stars"], racun: true, cilj: "Kot skrben starš ugotovi, katere podatke o otroku Evklid hrani, kako jih preneseš in kako izbrišeš profil ali cel račun.", pot: [V("account")], vidno: "#view-account" },

  // ---------- učenje ----------
  { id: "ucna-pot", ime: "Učna pot (današnji trening, cilj, dnevi zapored)", podrocje: "ucenje", novo: "2026-11", vloge: ["ucenec", "dijak", "student"], cilj: "Poglej svojo učno pot in začni današnji trening. Ali razumeš, kaj pomenijo XP, dnevi zapored in cilj?", pot: [V("path")], vidno: "#view-path #xp-card" },
  { id: "vadnica", ime: "Vadnica: naloga, napačen in pravilen odgovor", podrocje: "ucenje", novo: "2026-12", vloge: ["ucenec", "dijak", "student"], cilj: "Reši vsaj dve nalogi na temo, ki jo zdaj imaš v šoli. Enkrat namenoma odgovori narobe in poglej, kako ti Evklid pomaga.", pot: [V("path"), { klik: "#xp-card .next-row[data-open]" }], vidno: "#view-topic" },
  { id: "namigi", ime: "Lestev namigov in rešen zgled", podrocje: "ucenje", novo: null, vloge: ["ucenec", "dijak"], cilj: "Pri nalogi, ki je ne znaš, prosi za namig, nato še za naslednjega, dokler ne razumeš.", pot: [V("path"), { klik: "#xp-card .next-row[data-open]" }], vidno: "#view-topic" },
  { id: "test-predznanja", ime: "Test predznanja pri novi temi", podrocje: "ucenje", novo: null, vloge: ["ucenec", "dijak"], cilj: "Odpri novo temo, ki je še nisi imel, in opravi uvodni test predznanja. Ali je jasno, zakaj ga delaš?", pot: [V("path"), { klik: "#xp-card .next-row[data-open]" }], vidno: "#view-topic" },
  { id: "kartice", ime: "Kartice (ponavljanje s karticami)", podrocje: "ucenje", novo: null, vloge: ["ucenec", "dijak", "student"], cilj: "Naredi si dve svoji kartici za ponavljanje in jih preizkusi.", pot: [V("path"), { klik: '#modebar [data-mode="cards"]' }], vidno: "#fc-add" },
  { id: "nadaljuj", ime: "»Nadaljuj z učenjem« (klobuk zgoraj levo)", podrocje: "ucenje", novo: null, vloge: ["ucenec", "dijak"], cilj: "Nadaljuj tam, kjer si nazadnje ostal, čim hitreje.", pot: [V("path"), { klik: ".topbar .brand" }], vidno: "#quick-pop" },
  { id: "napredek", ime: "Napredek: šibke točke, aktivnost, teme", podrocje: "ucenje", novo: "2026-12", vloge: ["ucenec", "dijak", "stars"], cilj: "Ugotovi, katere teme ti gredo slabo in kaj bi moral ponoviti pred testom.", pot: [V("progress")], vidno: "#view-progress" },
  { id: "urnik", ime: "Urnik in datumi testov", podrocje: "ucenje", novo: null, vloge: ["ucenec", "dijak"], cilj: "Vpiši, da imaš v petek test iz matematike, in poglej, ali ti Evklid prilagodi trening.", pot: [V("schedule")], vidno: "#view-schedule" },
  { id: "preveri-se", ime: "Preveri se (vprašanja s sodbo)", podrocje: "ucenje", novo: "2026-12", vloge: ["dijak", "student"], cilj: "Preveri svoje znanje iz ene teme z vprašanji, kjer sam napišeš odgovor, in poglej, ali je ocena poštena.", pot: [V("path")], vidno: "#view-path" },

  // ---------- učbenik, laboratorij, 3D ----------
  { id: "ucbenik", ime: "Učbenik: kazalo in lekcija", podrocje: "ucbenik", novo: "2026-12", vloge: ["ucenec", "dijak", "student"], cilj: "V učbeniku poišči lekcijo o snovi, ki jo zdaj imaš, in jo preberi do prve vaje.", pot: [V("uci"), { klik: '#view-uci [data-uci-tab="textbook"]' }], vidno: "#view-textbook" },
  { id: "lekcija-vaja", ime: "Lekcija: vprašanja med branjem, pomen črk, gradiva in PDF", podrocje: "ucbenik", novo: "2026-12", vloge: ["dijak", "student"], cilj: "V lekciji odgovori na vprašanje med besedilom, poglej, kaj pomenijo črke v formuli, in odpri gradiva ali PDF poglavja.", pot: [V("uci"), { klik: '#view-uci [data-uci-tab="textbook"]' }, { klik: "#tb-body .tb-topic:not(.pending)" }], vidno: "#view-textbook .tb-title" },
  { id: "simulacije", ime: "Interaktivne skice in simulacije v lekciji", podrocje: "ucbenik", novo: "2026-12", vloge: ["ucenec", "dijak", "student"], cilj: "Poišči lekcijo z interaktivno skico ali simulacijo in spreminjaj drsnike. Ali razumeš, kaj se dogaja?", pot: [V("uci"), { klik: '#view-uci [data-uci-tab="textbook"]' }], vidno: "#view-textbook" },
  { id: "laboratorij", ime: "Laboratorij (poskusi, fotografski prikaz)", podrocje: "ucbenik", novo: "2026-12", vloge: ["ucenec", "dijak"], cilj: "Odpri kemijski ali fizikalni poskus v laboratoriju, ga izvedi in preklopi na fotografije pravega poskusa.", pot: [V("uci"), { klik: '#view-uci [data-uci-tab="lab"]' }], vidno: "#view-lab" },
  { id: "3d-svet", ime: "3D svet: modeli, atlas telesa, mikroskop", podrocje: "ucbenik", novo: "2026-12", vloge: ["ucenec", "dijak", "student"], cilj: "Za biologijo poišči 3D model srca ali celice, ga zavrti, poglej prerez in preberi oznake delov.", pot: [V("uci"), { klik: '#view-uci [data-uci-tab="3d"]' }], vidno: "#view-3d" },
  { id: "fakultetne-lekcije", ime: "Fakultetne lekcije (UL FMF in druge)", podrocje: "ucbenik", novo: "2026-12", vloge: ["student"], stopnje: ["UNI"], cilj: "Poišči lekcijo za svoj predmet na faksu (npr. kvantna mehanika ali Lagrangeov formalizem) in preveri, ali je na ravni kolokvija, z viri na koncu.", pot: [V("uci"), { klik: '#view-uci [data-uci-tab="textbook"]' }], vidno: "#view-textbook" },

  // ---------- inštruktor ----------
  { id: "instruktor", ime: "AI inštruktor: klepet o nalogi", podrocje: "instruktor", novo: "2026-12", vloge: ["ucenec", "dijak", "student"], cilj: "Vprašaj inštruktorja za pomoč pri nalogi, ki je ne znaš (napiši jo, kot bi jo ti), in sledi njegovim vprašanjem vsaj tri korake.", pot: [V("chat")], vidno: "#view-chat #composer" },
  { id: "instruktor-podrobneje", ime: "»Razloži podrobneje«, nov pogovor, zgodovina", podrocje: "instruktor", novo: null, vloge: ["ucenec", "dijak"], cilj: "Ko razlage ne razumeš, prosi, naj razloži podrobneje; nato začni nov pogovor in poišči prejšnjega.", pot: [V("chat")], vidno: "#view-chat" },
  { id: "instruktor-slika", ime: "Slika naloge in formule v klepetu (tipkovnica)", podrocje: "instruktor", novo: "2026-11", vloge: ["ucenec", "dijak", "student"], cilj: "Napiši nalogo z ulomkom in korenom z Evklidovo tipkovnico (ali priloži sliko naloge) in preveri, ali je zapis lep in pravilen.", pot: [V("chat")], vidno: "#view-chat #composer" },
  { id: "ustno", ime: "Ustno spraševanje (»Vprašaj me«)", podrocje: "instruktor", novo: "2027-01", vloge: ["dijak", "ucenec"], cilj: "Naj te Evklid ustno vpraša iz snovi (kot učitelj pri ustnem spraševanju). Odgovori na vprašanja in poglej oceno.", pot: [V("chat"), { vpisi: ["#input", "Vprašaj me iz linearnih enačb"] }, { klik: "#send" }], vidno: "#view-chat" },

  // ---------- orodja ----------
  { id: "kalkulator", ime: "Znanstveni kalkulator", podrocje: "orodja", novo: "2026-12", vloge: ["ucenec", "dijak", "student"], cilj: "Izračunaj (3/4 + 1/8) · 2 in sin 30°, nato reši enačbo 2x + 3 = 11 s kalkulatorjem.", pot: [V("graph")], vidno: "#view-graph" },
  { id: "graf", ime: "Grafični kalkulator (funkcije, ničle, tangenta)", podrocje: "orodja", novo: "2026-12", vloge: ["dijak", "student"], cilj: "Nariši graf funkcije x² − 4 in poišči njene ničle in teme.", pot: [V("graph")], vidno: "#view-graph" },
  { id: "pretvornik", ime: "Pretvornik enot", podrocje: "orodja", novo: "2026-12", vloge: ["ucenec", "dijak"], cilj: "Pretvori 72 km/h v m/s.", pot: [V("graph")], vidno: "#view-graph" },
  { id: "statistika", ime: "Statistika, regresija, matrike, preglednica", podrocje: "orodja", novo: "2026-12", vloge: ["student", "dijak"], stopnje: ["SS", "UNI"], cilj: "Vnesi pet parov podatkov, izračunaj linearno regresijo in povprečje.", pot: [V("graph")], vidno: "#view-graph" },
  { id: "skener", ime: "Skeniraj nalogo (rešitev po korakih)", podrocje: "orodja", novo: "2026-12", vloge: ["ucenec", "dijak", "student"], cilj: "Vpiši (ali fotografiraj) enačbo (x+1)/2 − (x−1)/3 = 1 in poglej rešitev po korakih z razlago vsakega koraka.", pot: [V("scan")], vidno: "#view-scan" },
  { id: "zvezek", ime: "Zvezek (pisanje s pisalom, neskončna tabla)", podrocje: "orodja", novo: "2026-12", vloge: ["ucenec", "dijak", "student"], cilj: "Odpri zvezek, napiši ali nariši kratek izračun, zamenjaj pero in barvo in shrani stran.", pot: [V("zvezek")], vidno: "#view-zvezek" },
  { id: "okna", ime: "Premična okna (več orodij hkrati)", podrocje: "orodja", novo: null, vloge: ["dijak", "student"], cilj: "Na računalniku imej hkrati odprt kalkulator in lekcijo v ločenih oknih.", pot: [V("settings")], vidno: "#view-settings" },

  // ---------- izpiti ----------
  { id: "npz-matura", ime: "NPZ in matura: pripravljenost in pretekle pole", podrocje: "izpiti", novo: "2026-12", vloge: ["ucenec", "dijak"], cilj: "Ugotovi, kako dobro si pripravljen na NPZ ali maturo, in odpri eno preteklo polo.", pot: [V("exams")], vidno: "#view-exams" },
  { id: "poskusni-izpit", ime: "Poskusni izpit z uro in točkovnikom", podrocje: "izpiti", novo: "2026-12", vloge: ["dijak", "ucenec"], cilj: "Začni poskusni izpit, reši vsaj eno nalogo, oddaj in poglej oceno po temah.", pot: [V("exams"), { klik: "#exam-papers .pp-sim" }], vidno: ".pv.op-sim" },
  { id: "izpitne-pole-en", ime: "Izpitne pole v angleščini", podrocje: "izpiti", novo: "2027-01", vloge: ["dijak"], cilj: "Kot dijak mednarodne mature odpri izpitno polo v angleščini.", pot: [V("exams")], vidno: "#view-exams" },
  { id: "tekmovanja", ime: "Tekmovalni trening in poskusno tekmovanje", podrocje: "izpiti", novo: null, vloge: ["ucenec", "dijak"], cilj: "Pripravi se na tekmovanje iz matematike: reši nekaj tekmovalnih nalog.", pot: [V("competition")], vidno: "#view-competition" },
  { id: "priprava", ime: "Priprava na test (načrt do datuma)", podrocje: "izpiti", novo: "2026-12", vloge: ["ucenec", "dijak"], cilj: "Naredi si načrt ponavljanja do testa čez en teden.", pot: [V("exams")], vidno: "#view-exams" },

  // ---------- motivacija ----------
  { id: "igre", ime: "Igre (učenje z igrami)", podrocje: "motivacija", novo: "2026-12", vloge: ["ucenec"], stopnje: ["OS"], cilj: "Poišči igro iz snovi, ki jo imaš v šoli, in jo igraj do konca.", pot: [V("games")], vidno: "#view-games" },
  { id: "lige", ime: "Lige (tedenska lestvica, razred, prijatelji)", podrocje: "motivacija", novo: null, vloge: ["ucenec", "dijak"], cilj: "Poglej, kje si na tedenski lestvici, in dodaj prijatelja.", pot: [V("league")], vidno: "#view-league" },
  { id: "zbirke", ime: "Zbirke in nagrade", podrocje: "motivacija", novo: "2026-12", vloge: ["ucenec"], cilj: "Poglej, kaj si že zbral in kaj lahko odkleneš.", pot: [V("zbirke")], vidno: "#view-zbirke" },
  { id: "koticek", ime: "Moj kotiček (novice o tem, kar te zanima)", podrocje: "motivacija", novo: null, vloge: ["ucenec", "dijak"], cilj: "Preberi novico v svojem kotičku in preveri, ali je res o tem, kar te zanima.", pot: [V("corner")], vidno: "#view-corner" },
  { id: "deli", ime: "Deli dosežek (kartica za deljenje)", podrocje: "motivacija", novo: null, vloge: ["ucenec"], cilj: "Pokaži prijatelju, kaj si danes dosegel.", pot: [V("progress")], vidno: "#view-progress" },

  // ---------- nastavitve ----------
  { id: "nastavitve", ime: "Nastavitve (predmet, cilj, šola, ime)", podrocje: "nastavitve", novo: "2026-12", vloge: ["ucenec", "dijak", "student", "stars"], cilj: "Zamenjaj predmet na fiziko in dnevni cilj na 15 minut. Preveri, da se shrani brez gumba Shrani.", pot: [V("settings")], vidno: "#view-settings" },
  { id: "videz", ime: "Videz: slogi (Globina, zgodovinska obdobja), temni način, barve", podrocje: "nastavitve", novo: "2026-12", vloge: ["ucenec", "dijak", "student"], cilj: "Preizkusi drug videz aplikacije (temni način, slog Globina, zgodovinsko obdobje) in izberi tistega, ki se ti najlepše bere.", pot: [V("settings")], vidno: "#view-settings" },
  { id: "jezik", ime: "Jezik aplikacije in narečja", podrocje: "nastavitve", novo: "2027-01", vloge: ["obiskovalec", "dijak", "student"], cilj: "Preklopi aplikacijo v angleščino, preveri, da so lekcije in naloge res v angleščini, in preklopi nazaj.", pot: [V("settings")], vidno: "#view-settings" },
  { id: "tipkovnica", ime: "Evklidova tipkovnica za formule", podrocje: "nastavitve", novo: "2026-11", vloge: ["ucenec", "dijak", "student"], cilj: "Vpiši odgovor z ulomkom, korenom in potenco z Evklidovo tipkovnico.", pot: [V("chat")], vidno: "#view-chat" },
  { id: "dostopnost-nastavitve", ime: "Nastavitve za dostopnost (velikost pisave, gibanje, branje)", podrocje: "nastavitve", novo: null, vloge: ["ucenec", "dijak", "student", "stars"], cilj: "Poišči nastavitve, ki ti olajšajo branje (večja pisava, manj gibanja, pisava za disleksijo, branje na glas).", pot: [V("settings")], vidno: "#view-settings" },
  { id: "mnenje", ime: "Povej mnenje / povratne informacije", podrocje: "nastavitve", novo: null, vloge: ["ucenec", "dijak", "student", "stars"], cilj: "Pošlji razvijalcem mnenje o tem, kaj ti je bilo všeč in kaj ne.", pot: [V("feedback")], vidno: "#view-feedback" },

  // ---------- starši, učitelji ----------
  { id: "stran-starsi", ime: "Stran za starše (pregled otrokovega dela)", podrocje: "starsi", novo: null, vloge: ["stars"], racun: true, cilj: "Kot starš ugotovi, koliko je otrok ta teden vadil, kaj mu gre slabo in ali je AI varen za otroka.", pot: [{ pojdi: "/starsi.html" }], vidno: "body" },
  { id: "ucitelj", ime: "Stran za učitelje (razred, naloge razredu)", podrocje: "starsi", novo: null, vloge: ["ucitelj"], racun: true, cilj: "Kot učiteljica ustvari razred 7.a, mu dodeli temo in ugotovi, kako se učenci pridružijo.", pot: [{ pojdi: "/ucitelj.html" }], vidno: "#class-form" },
  { id: "sole", ime: "Stran za šole (licence, pilot)", podrocje: "starsi", novo: "2026-12", vloge: ["ucitelj"], cilj: "Kot ravnatelj ugotovi, kako bi šola začela uporabljati Evklid, koliko stane in kako je z varstvom podatkov.", pot: [{ pojdi: "/sole" }], vidno: "body" },
  { id: "pilot", ime: "Pilot (šolski preizkus)", podrocje: "starsi", novo: "2026-12", vloge: ["ucenec", "ucitelj"], cilj: "Poišči, kaj je pilot in kako se mu pridružiš.", pot: [V("pilot")], vidno: "#view-pilot" },
  { id: "placilo", ime: "Plačilo naročnine, garancija, odstop", podrocje: "starsi", novo: "2026-12", vloge: ["stars"], cilj: "Ugotovi, koliko stane naročnina, kaj dobiš zastonj, kako deluje garancija in kako odstopiš od pogodbe. Ne plačaj zares.", pot: [{ pojdi: "/placaj.html" }], vidno: "body" },
  { id: "vabilo", ime: "Vabilo (povabi starša ali prijatelja)", podrocje: "starsi", novo: "2026-12", vloge: ["ucenec", "stars"], cilj: "Povabi starša, naj ti uredi račun, ali povabi prijatelja.", pot: [{ pojdi: "/vabilo.html" }], vidno: "body" },

  // ---------- javne strani ----------
  { id: "o-evklidu", ime: "O Evklidu in Zakaj Evklid", podrocje: "splet", novo: null, vloge: ["obiskovalec", "stars", "ucitelj"], cilj: "Ugotovi, kdo stoji za Evklidom in zakaj bi mu zaupal.", pot: [{ pojdi: "/o-evklidu.html" }], vidno: "body" },
  { id: "pogoji-zasebnost", ime: "Pogoji uporabe in zasebnost", podrocje: "splet", novo: null, vloge: ["stars", "ucitelj"], cilj: "Preberi, kaj se zgodi z otrokovimi pogovori z AI in ali jih kdo bere.", pot: [{ pojdi: "/zasebnost.html" }], vidno: "body" },
  { id: "kalkulator-samostojen", ime: "Samostojna stran kalkulatorja", podrocje: "splet", novo: "2026-12", vloge: ["obiskovalec", "dijak"], cilj: "Brez prijave uporabi kalkulator na evklid.app/kalkulator.", pot: [{ pojdi: "/kalkulator.html" }], vidno: "body" },
  { id: "3d-samostojen", ime: "Samostojna stran 3D", podrocje: "splet", novo: "2026-12", vloge: ["obiskovalec"], cilj: "Brez prijave si oglej 3D model.", pot: [{ pojdi: "/3d.html" }], vidno: "body" },

  // ---------- aplikacija ----------
  { id: "namestitev", ime: "Namestitev aplikacije na telefon", podrocje: "aplikacija", novo: null, vloge: ["ucenec", "dijak", "stars"], cilj: "Namesti Evklid kot aplikacijo na začetni zaslon telefona (sledi navodilom, kolikor gre v brskalniku).", pot: [V("me")], vidno: "#view-me" },
  { id: "nazaj", ime: "Tipka Nazaj in navigacija med zasloni", podrocje: "aplikacija", novo: null, vloge: ["ucenec", "dijak", "stars"], cilj: "Odpri nekaj zaslonov zapored (lekcijo, nastavitve, kalkulator) in se s tipko Nazaj vrni na začetek, ne da bi zapustil aplikacijo.", pot: [V("path")], vidno: "#view-path" },
  { id: "brez-povezave", ime: "Delo brez povezave", podrocje: "aplikacija", novo: "2026-12", vloge: ["ucenec", "dijak"], cilj: "Izgubil si povezavo (na vlaku). Ugotovi, kaj še deluje: naloge, učbenik, kalkulator.", pot: [V("path")], vidno: "#view-path", brezPovezave: true },
];

export function findFunkcije(sel = "all") {
  if (!sel || sel === "all") return FUNKCIJE;
  const ids = sel.split(",").map((s) => s.trim()).filter(Boolean);
  const out = [];
  for (const id of ids) {
    // cela skupina po področju (npr. »ucbenik«) ali posamezna funkcija (id ali začetek id-ja)
    const grp = FUNKCIJE.filter((f) => f.podrocje === id);
    const one = FUNKCIJE.filter((f) => f.id === id || f.id.startsWith(id));
    const hit = grp.length ? grp : one;
    if (!hit.length) throw new Error(`Ni funkcije »${id}«. Seznam: node sim/obhod/run.js --funkcije-seznam`);
    for (const f of hit) if (!out.includes(f)) out.push(f);
  }
  return out;
}
