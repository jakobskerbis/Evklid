# Zemljevid kode

Samodejno ustvarjeno z `node scripts/zemljevid-kode.mjs` (2026-12-30). Ne urejaj ročno: popravi uvodni
komentar datoteke in znova poženi skripto. Opis je prva vrstica komentarja na vrhu datoteke.

## Kje je kaj

| Kaj | Kje |
|---|---|
| Zagon strežnika, vse poti API | `server/app.js`, `server/index.js` |
| Računi, prijava, starost in privolitev staršev, izbris | `server/accounts/` (`auth.js`, `age.js`, `izbris.js`, `index.js`) |
| Plačila, paketi, odstop, garancija | `server/accounts/plans.js`, `server/accounts/billing.js`, `server/accounts/stripe.js`, `server/placila/` |
| Klic modela AI, poziv inštruktorja, meje porabe | `server/instruktor/claude.js`, `server/instruktor/prompt.js`, `prompts/system_prompt.md`, `server/poraba/usage.js`, `server/poraba/meje-ai.js` |
| Preverjanje odgovorov | `server/live-check.js`, `server/instruktor/verify.js`, `server/sodba-koraka.js`, `server/instruktor/hitri-korak.js` |
| Varnost učencev (stiska, nujni primeri) | `server/instruktor/nujno.js`, `server/instruktor/stiska-obvestilo.js`, `public/nujno.js` |
| Baza, šifriranje, roki hrambe, kopije | `server/db.js`, `server/varnost/crypto-polje.js`, `server/varnost/zasebnost.js`, `server/kopije*.js` |
| Vadnica (generatorji nalog) | `server/practice/` |
| Vsebina lekcij | `content/lessons/` (Markdown, ni v tem seznamu) |

## Vsote

| Del | Koda (vrstic) | Podatki (vrstic) | Datotek |
|---|---:|---:|---:|
| Strežnik | 163.657 | 61.797 | 322 |
| Odjemalec (public/*.js, samo vrhnja mapa) | 42.518 | 3357 | 156 |
| Skripte | 9523 | 0 | 37 |

»Podatki« so datoteke, ki so večinoma tabele (učni načrti, izpitne pole, fakultetni predmeti), ne logika.

## Strežnik

| Datoteka | Vrstic | Kaj dela |
|---|---:|---|
| `server/accounts/account-lock.js` | 68 | Zaklep računa (j, 2026-10-30): zavihek Račun in dejanja lastnika računa (naročnina, profili, |
| `server/accounts/age.js` | 58 | Preverjanje starosti ob registraciji (GDPR čl. 8). |
| `server/accounts/auth.js` | 342 | Gesla (scrypt), seje s piškotkom in žetoni za e-poštne povezave. |
| `server/accounts/billing.js` | 1129 | Novi del plačil (j 2026-10-30, načrt »Evklid – nov sistem plačil«): |
| `server/accounts/devices.js` | 133 | Naprave: profil je hkrati odprt samo na eni napravi, menjava profilov je omejena, |
| `server/accounts/email.js` | 419 | Pošiljanje e-pošte prek Resend. Brez ključa se sporočilo izpiše v dnevnik (razvoj). |
| `server/accounts/gate.js` | 173 | Zaščita testne različice z enim skupnim geslom (EVKLID_PASSWORD). |
| `server/accounts/goal-reminder.js` | 91 | Dnevni opomnik ob OPOMNIK_URA (public/goal-data.js, 16.00 v Ljubljani) do datuma cilja: »Matura: še 215 dni. Danes 15 minut?« |
| `server/accounts/guest.js` | 201 | Uporaba brez registracije (gost) je odstranjena (j, 2026-10-29); ta koda ostane za stare goste in teste. |
| `server/accounts/index.js` | 362 | Starševski računi, soglasja, naročnine (Stripe), priporočila in tedenska poročila (Resend). |
| `server/accounts/izbris.js` | 108 | Izbris profilov in računa iz baze: ena pot za DELETE /api/account, prevzem nepotrjenega računa (#747, pregled 2) |
| `server/accounts/meje-racuna.js` | 871 | Pravice in meje računov (del mountAccounts v ./index.js): stopnje pilota, osebni paket, zajamčeni AI, okna |
| `server/accounts/meseci.js` | 14 | Seštevanje mesecev po UTC brez prelivanja dneva (AUDIT-256): 31. 1. + 1 mesec = 28. (29.) 2., ne 3. 3.; 31. 3. − 1 mesec |
| `server/accounts/neaktivni.js` | 149 | Neaktivni računi (j 18. 11. 2026, po osnutku DPIA). Vklop samo z EVKLID_NEAKTIVNI=1 (privzeto izklopljeno, j vklopi |
| `server/accounts/pilot-meja.js` | 120 | Meja inštruktorja za pilot in lastnika (j 2026-11-06 12:14). |
| `server/accounts/plans.js` | 540 | Paketi, cene in pravica do polnega dostopa. |
| `server/accounts/pogoji-stran.js` | 30 | Stran /pogoji.html glede na EVKLID_POGOJI_OBJAVLJENI (server/accounts/potrdilo.js termsPublished). |
| `server/accounts/ponoven-id.js` | 103 | id računa (parents.id, INTEGER PRIMARY KEY brez AUTOINCREMENT) dobi po izbrisu naslednji nov račun. Dogodek Stripa, |
| `server/accounts/posta-kvota.js` | 138 | SRV-002 (utrditev strežnika 9,5): skupna meja pošiljanja e-pošte za ves strežnik. |
| `server/accounts/poti-placila.js` | 568 | Poti računov (del mountAccounts v ./index.js): naročnina (Stripe), paketi pred testom, darila, garancija, odstop |
| `server/accounts/poti-porocila.js` | 166 | Poti računov (del mountAccounts v ./index.js): tedensko poročilo, opomniki cilja in neaktivni računi. |
| `server/accounts/poti-prijava.js` | 752 | Poti računov (del mountAccounts v ./index.js): preverjanje prijave za vse /api klice, registracija, prijava, gesla. |
| `server/accounts/poti-racun.js` | 802 | Poti računov (del mountAccounts v ./index.js): stanje in nastavitve računa, skrbnik, cene, koda, izvoz, izbris, odjava |
| `server/accounts/poti-ucenci.js` | 213 | Poti računov (del mountAccounts v ./index.js): profili otrok (GET/POST /api/students, odklep, geslo profila). |
| `server/accounts/potrdilo.js` | 137 | Splošni pogoji ob registraciji in nakupu ter potrdilo o nakupu po e-pošti (#765 točki 2 in 3, j 2026-11-17). |
| `server/accounts/predprijava.js` | 53 | Predprijava na naročnino (j 2026-11-27, kartica »Da, po 2. 12.«; merilo za s.p. »Uporaba + pripravljenost plačati«: |
| `server/accounts/profile-lock.js` | 88 | Geslo za vsak profil (j, 2026-10-29: »vsak profil naj ima svoje geslo«). |
| `server/accounts/promo.js` | 159 | Aktivacijske kode: poln dostop za D dni brez kartice (npr. EVKLID3X). |
| `server/accounts/schema.js` | 186 | Tabele za starševske račune, soglasja, naročnine, priporočila in e-pošto. |
| `server/accounts/schools.js` | 776 | Šole, učitelji, razredi s šolsko licenco in razredne naloge. |
| `server/accounts/settings.js` | 204 | Nastavitve učenca (nadzorna plošča) in njihovo preverjanje. |
| `server/accounts/skupno.js` | 30 | Skupne konstante računov (soglasja, piškotek starosti, priporočilne kode) za ./index.js in poti-*.js. |
| `server/accounts/sole.js` | 328 | Stran za šole (/sole) in naročila šolske licence (j, 2026-10-30). |
| `server/accounts/stripe.js` | 181 | Tanek odjemalec za Stripe REST API (brez dodatne knjižnice) in preverjanje webhookov. |
| `server/accounts/vabila-kode.js` | 39 | Kode vabila v pilot iz okolja EVKLID_VABILA (server/accounts/vabila.js) brez Expressa: uvozita jih stran /api/vabilo in meja |
| `server/accounts/vabila.js` | 129 | Kode vabila v pilot (j 2026-11-15, 4. korak načrta pilota): stran /vabilo?koda=… (public/vabilo.html). |
| `server/accounts/weekly.js` | 423 | Tedensko poročilo: kaj se je učenec ta teden učil, kaj mu gre, kje se zatika in kaj naj naredi naslednji teden. |
| `server/app.js` | 2770 | HTTP strežnik Evklid: API + statični vmesnik. |
| `server/brand.js` | 6 | Ime aplikacije (brand.json v korenu) za strežnik in skripte. Prejšnja imena (legacy) uporablja |
| `server/cas.js` | 244 | Most do pravega računalniškega algebrskega sistema (SymPy, server/cas/worker.py). |
| `server/db.js` | 693 | Shramba (SQLite, vgrajen v Node 22). |
| `server/env.js` | 24 | Nastavitve v .env iz časa prejšnjih imen aplikacije (brand.json → legacy, npr. <STARO>_PASSWORD) |
| `server/igre/avatar.js` | 206 | Kovanci in avatar: pravilni odgovori v igrah prinesejo kovance, z njimi učenec kupuje dele avatarja |
| `server/igre/daily-puzzle.js` | 160 | Dnevna uganka (public/games/daily.js): ena uganka na dan za vse, v treh stopnjah, lestvica po času. |
| `server/igre/games.js` | 365 | Igre (razdelek IGRE): najboljši rezultat in stopnja za vsako igro, XP za pravilne odgovore. |
| `server/igre/kviz.js` | 332 | Kviz v živo za razred (kot Kahoot): učitelj vodi kviz na projektorju (ucitelj.html), učenci razreda |
| `server/igre/leagues.js` | 596 | Tedenske lige in razredne/prijateljske lestvice. |
| `server/igre/vitrina.js` | 131 | Vitrina v razredu (j-jev dokument o kozmetiki, »Avatar, vitrina in socialni sloj«): v razredu, ki ga je |
| `server/igre/zbirke.js` | 216 | Zbirke znanja in učni pass (public/zbirke.js). Odklepanje je samo na strežniku: obvladane teme |
| `server/index.js` | 127 | Prvi uvoz: prestar Node ustavi zagon z jasnim sporočilom (REV-SRV-004, server/proces/razlicica-node.js). |
| `server/instruktor/ai-oznaka.js` | 42 | Podporni metapodatki za vsebino, ki jo je ustvarila umetna inteligenca (j 18. 11. 2026; v zvezi z AI Act čl. 50, |
| `server/instruktor/casi-odgovora.js` | 106 | Časi odgovorov inštruktorja (j, 17. 11. 2026: »prvo besedilo naj pride prej«; najprej merimo, brez stroška). |
| `server/instruktor/chat-settings-mock.js` | 81 | Preizkusni način (brez ključa API): klic orodja nastavitev ali urnika iz besedila učenca in besedilo odgovora iz |
| `server/instruktor/chat-settings.js` | 661 | Inštruktor spreminja nastavitve iz klepeta: orodji za model (get_settings, change_settings), |
| `server/instruktor/claude.js` | 832 | Klic Claude API (pretakanje), izbira modela, strošek, preizkusni način. |
| `server/instruktor/flashcards.js` | 162 | Kartice za ponavljanje: pomembna dejstva, ki jih inštruktor zapiše v blok <<KARTICA …>>, |
| `server/instruktor/hints.js` | 59 | Prvi odgovor pri »Vprašaj Evklida« iz Vadnice brez klica modela. |
| `server/instruktor/hitri-korak.js` | 21 | Poskus (j, 17. 11. 2026, privzeto IZKLOPLJEN): lahek prvi korak brez razmišljanja modela, da prvo besedilo pride |
| `server/instruktor/instruktor-kandidat.js` | 188 | Popravki inštruktorja (j 21. 11. 2026, kartici z odločitvijo): meritev pedagoških mer 19. 11. |
| `server/instruktor/lekcija-za-vprasanje.js` | 196 | Lokalno iskanje lekcije za vprašanje v prostem pogovoru (optimizator 2026-11-04, »local lesson search«). |
| `server/instruktor/meta.js` | 267 | Branje in odstranjevanje strojnih blokov iz odgovorov modela: |
| `server/instruktor/nacin.js` | 59 | Način A (vodenje) / B (celotna rešitev) med pogovorom (j 14. 11. 2026): učenec zamenja način v glavi Inštruktorja, |
| `server/instruktor/napacne-predstave.js` | 141 | Prepoznava napačnih predstav s kodo (P1-5; načrt kakovosti pred obsegom, j 25. 11. 2026: »A gradi module, B jih |
| `server/instruktor/nujno.js` | 442 | Varnost čez mejo porabe (j, 6. 11. 2026; kartica-nujno, potrjena 6. 11.). |
| `server/instruktor/odpri.js` | 436 | Inštruktor odpre orodja aplikacije iz pogovora (j 2026-11-04, ideje 1, 4, 6, 7, 11, 25, 26; docs/odpri.md). |
| `server/instruktor/odrezan-odgovor.js` | 167 | Odrezan odgovor inštruktorja (P1-2, j 26. 11. 2026, plan na issue #539): ko se odgovor konča na meji izhoda |
| `server/instruktor/opomba-preverjanja.js` | 105 | Opomba brez modela pod odgovorom (AUDIT-060, AUDIT-066; j 27. 11.: »Dokončaj pred pilotom«): ko koda zanesljivo ve, |
| `server/instruktor/paper-context.js` | 61 | Skrit kontekst pri nalogi iz pretekle pole (»Pomoč pri tej nalogi«, »Rešuj z inštruktorjem«, public/app.js): |
| `server/instruktor/povzetek.js` | 115 | Sprotni povzetek dolgega pogovora (optimizator 2026-11-04, j sprožil čakalno vrsto). Inštruktor dobi |
| `server/instruktor/prompt.js` | 156 | Sestavi sistemski prompt iz predloge in aktivnih nastavitev. |
| `server/instruktor/results.js` | 90 | Rezultati učenca za sistemski prompt (del pod črto, ni predpomnjen): iz njih inštruktor |
| `server/instruktor/skrite-opombe.js` | 67 | Skrite opombe za inštruktorja v sporočilih (učenec jih ne vidi): pola, preverjen račun, povzetek pogovora, |
| `server/instruktor/stiska-obvestilo.js` | 366 | Obvestilo skrbniku ob oznaki stiske (j 18. 11. 2026): ko inštruktor označi stisko (events.flag »distress«), dobi |
| `server/instruktor/stopnja-namiga.js` | 217 | Stopnja namiga v kodi (P1-6; načrt kakovosti pred obsegom, j 25. 11. 2026: »A gradi module, B jih vklopi«). |
| `server/instruktor/ucni-kontekst.js` | 147 | Skrit učni kontekst ob vprašanju iz poskusa ali 3D modela (j, 24. 11. 2026, načrt »Evklid – povezan učni prostor«, |
| `server/instruktor/vaja-opomba.js` | 102 | Pomoč iz Vadnice (»Vprašaj inštruktorja«): rezultat naloge pozna generator, zato inštruktor dobi preverjeni rezultat |
| `server/instruktor/vaja-po-razlagi.js` | 56 | Vaja po razlagi iz generatorjev (P1-3, del A; j 25. 11. 2026, načrt treh prioritet): po razlagi učenec dobi gumb |
| `server/instruktor/verify.js` | 174 | Trojno preverjanje, preden se odgovor inštruktorja shrani za ponovno uporabo (j, 2026-10-30: |
| `server/izpiti/competition.js` | 178 | Razdelek »Tekmovanja«: samo težje naloge v slogu tekmovanj (MAT, FIZ, KEM; OŠ in SŠ). |
| `server/izpiti/exam-data-africa.js` (podatki) | 1332 | Državni izpiti (podatki, enaka oblika kot EXAMS v exam-data.js). |
| `server/izpiti/exam-data-asia.js` (podatki) | 704 | Državni izpiti (podatki, enaka oblika kot EXAMS v exam-data.js). |
| `server/izpiti/exam-data-si.js` (podatki) | 159 | Slovenski državni izpiti kot poskusni izpit na čas: NPZ (6. in 9. razred) in splošna matura. |
| `server/izpiti/exam-data-southasia.js` (podatki) | 1183 | Državni izpiti (podatki, enaka oblika kot EXAMS v exam-data.js). |
| `server/izpiti/exam-data-west.js` (podatki) | 313 | Državni in mednarodni izpiti (podatki, enaka oblika kot EXAMS v exam-data.js). |
| `server/izpiti/exam-data.js` (podatki) | 1612 | Priprave na izpite po državah (podatki). Izpiti po regijah so v exam-data-si.js (NPZ, matura), |
| `server/izpiti/exam-helpers.js` | 12 | Gradniki podatkov o izpitih (exam-data.js in exam-data-*.js): teme iz banke in skupine |
| `server/izpiti/exam-hi.js` | 257 | Indijski izpiti v hindijščini: imena in opisi izpitov ter imena sklopov in tem (po NCERT |
| `server/izpiti/exam-papers-si.js` (podatki) | 441 | Katalog preteklih pol NPZ in mature (samo povezave na ric.si). Ustvari: node scripts/vsebina/pole-ric.js (2026-10-30). |
| `server/izpiti/exams.js` | 213 | Priprave na izpite (SAT, gaokao, JEE, NEET, CBSE, ICSE/ISC …): poti, poskusni izpit in točkovanje. |
| `server/izpiti/our-paper-structures.js` | 85 | Zgradba izvirnih pol RIC, ki jim sledijo naše pole (content/exam-papers): samo število nalog, točke po delih in |
| `server/izpiti/our-papers.js` (podatki) | 165 | Naše pole v slogu preteklih pol NPZ in mature (j 30. 10. 2026: »ne uporabljaj dobesednih nalog, samo strukturo |
| `server/izpiti/poskusna-pola.js` | 115 | Poskusni izpit na naši poli (j, 25. 11. 2026, modul NPZ in matura): učenec piše eno izpitno polo naše pole |
| `server/jedro/compress.js` | 196 | Stiskanje odgovorov (brotli ali gzip) brez dodatnih knjižnic: za počasne in drage |
| `server/jedro/i18n-jedro.js` | 102 | Jedro slovenskih besedil za prvi izris aplikacije (public/i18n-osnova.js): ključi iz public/i18n/sl.js, ki jih omenjajo |
| `server/jedro/ikone.js` | 10 | Ikone v <head> strani, ki jih izdela strežnik (tisk, gradiva, predračun ...), enake kot v public/index.html. |
| `server/jedro/ni-strani.js` | 77 | Kratke povezave na javne strani in prijazna stran 404 (pregled celotne aplikacije, 17. 11. 2026). |
| `server/jedro/odpiranje-delov.js` | 94 | Točka B2 (pilot, j 2026-11-14): kateri deli aplikacije se odpirajo in ali se isti učenec vanje vrača. |
| `server/jedro/pomnilnik.js` | 83 | Pomnilnik strežnika za Stražo (točka D4, master brief j 13. 11.): delež porabe od meje gostovanja. |
| `server/jedro/pot-takoj.js` | 221 | Učna pot že v prvem odgovoru strani (naloga hitrost, j 20. 11. 2026: »vsaj 30 %, 60 %, če gre, brez padca kakovosti«). |
| `server/jedro/prenos-uporabnik.js` | 184 | Prenosi z naslova, ki ga vpiše uporabnik (točka A4): en modul za vse take prenose (zdaj uvoz koledarja .ics, |
| `server/jedro/preverjevalniki.js` | 36 | K-04 (načrt kakovosti po reviziji): kateri preverjevalnik ne dela, za /healthz/stanje. Ob izpadu nobena trditev ne |
| `server/jedro/pristajalna-takoj.js` | 115 | Pristajalna stran že v prvem odgovoru strežnika (naloga hitrost prvega nalaganja, j 19. 11. 2026; zunanji pregled: |
| `server/jedro/razlicica.js` | 81 | Katera različica Evklida teče (za samodejno osvežitev odprtih strani po posodobitvi). |
| `server/jedro/skrci.js` | 78 | Skrčene datoteke JS (N-08c, j 26. 11. 2026, kartica »Vse tri«): pred stiskanjem (server/jedro/compress.js) odstranimo |
| `server/jedro/stanje-dostop.js` | 38 | SEC-003 (utrditev strežnika 9,5): /healthz/stanje javno pokaže samo, kar potrebujejo odjemalci; podrobnosti |
| `server/jedro/startup-files.js` | 84 | Datoteke, ki jih brskalnik potrebuje ob prvem odprtju strani: vse, kar naloži public/index.html |
| `server/jedro/tisk-predpomnilnik.js` | 167 | Predpomnilnik strani za tisk (/ucbenik/..., /gradiva/povzetek/...): javne poti brez prijave, izris celotnega |
| `server/jedro/transakcija.js` | 100 | Ena pot za transakcije nad node:sqlite (DATA-003). |
| `server/jedro/vidnost.js` | 387 | Vidnost v iskalnikih in pri pomočnikih AI (j 2026-11-10): Google AI je evklid.app zamenjal s tujimi projekti |
| `server/jedro/vstopna-stran.js` | 274 | Vstopna stran (public/index.html) z vnaprejšnjim nalaganjem modulov (<link rel="modulepreload">). |
| `server/jedro/webapp.js` | 132 | Evklid kot aplikacija na telefonu in računalniku (PWA). |
| `server/jedro/zacetni-podatki.js` | 216 | Začetni podatki Učne poti v prvem odgovoru strežnika (naloga hitrost, docs/meritve/prijavljen-mobilno-2026-11-19.md |
| `server/jedro/zaustavitev.js` | 128 | Nadzorovana zaustavitev strežnika (DATA-002, REV-SRV-001/002; server/index.js ob SIGTERM/SIGINT, objava na Renderju). |
| `server/jedro/zdravje.js` | 373 | Zdravje strežnika za lastnika (pilot, 21. 11. 2026): ali inštruktor AI dela za vse, nepričakovani ponovni zagoni, |
| `server/lesson-math.js` | 633 | Samodejno preračunavanje številskih korakov v lekciji (docs/kakovost.md §1.1, docs/token-rules.md §3). |
| `server/live-check.js` | 1769 | Sprotno preverjanje odgovorov inštruktorja (j, 2026-10-30: »kako vemo, da Haiku najprej ne da napačnega |
| `server/mobile/apk-info.js` | 120 | Različica datoteke APK (versionCode, versionName) iz AndroidManifest.xml v njej. |
| `server/mobile/app-link.js` | 151 | Iz brskalnika v aplikacijo brez ponovne prijave (j, 2026-10-30: »če app prenese nekdo iz spletne strani |
| `server/mobile/apple-crypto.js` | 152 | Preverjanje podpisov Apple brez zunanjih knjižnic: |
| `server/mobile/apple-signin.js` | 196 | Prijava z Apple v mobilni aplikaciji (iPhone, iPad). |
| `server/mobile/calculator.js` | 15 | Stran /kalkulator: kalkulator spletne aplikacije (znanstveni, grafični, orodja, PSE) brez prijave, |
| `server/mobile/download.js` | 241 | Stran /prenesi: Evklid kot aplikacija za Android in iPhone, tudi mimo trgovin. |
| `server/mobile/google-play.js` | 83 | Google Play Developer API: stanje naročnine iz žetona nakupa (purchases.subscriptionsv2). |
| `server/mobile/index.js` | 55 | Strežniški del mobilne aplikacije (mobile/): prijava brez piškotkov, prijava z Apple, |
| `server/mobile/push.js` | 146 | Potisna obvestila v mobilno aplikacijo (Expo Push: ena pot za APNs na iPhonu in FCM na Androidu). |
| `server/mobile/store-billing.js` | 288 | Naročnine iz App Store (StoreKit 2) in Google Play (Play Billing) za mobilno aplikacijo. |
| `server/mobile/trgovina.js` | 73 | Različica aplikacije iz trgovine (Google Play, App Store) ne sme ponuditi nakupa s kartico (Apple 3.1.1, Google Play |
| `server/mobile/web-session.js` | 35 | Aplikacija pokaže pravo spletno stran (j, 2026-11-04: »Splet znotraj aplikacije«, da sta splet in aplikacija |
| `server/napredek/level-up.js` | 83 | Prehod v višji razred, letnik ali na fakulteto. |
| `server/napredek/moje-napake.js` | 80 | »Moje napake« (Evklid 2.0, faza 2): naloge, ki jih je učenec v prvem poskusu rešil napačno, po temah, s |
| `server/napredek/progress.js` | 1483 | Napredovanje: prilagodljiva težavnost, obvladanje tem, odklepanje sklopov, |
| `server/napredek/vaja-iz-lista.js` | 483 | Vaja iz mojega testa ali domače naloge, faza 1 (j potrdil 18. 11. 2026): učenec slika test ali domačo nalogo |
| `server/napredek/weaknesses.js` | 367 | Šibke točke: ročno vnesene + samodejno zaznane iz vseh mest, kjer učenec rešuje naloge (j 2026-11-04: |
| `server/napredek/znanje.js` | 94 | Skupna fasada znanja (Evklid 2.0, faza 2): en pogled na učenčevo znanje po temah iz treh obstoječih modelov, |
| `server/orodja/corner.js` | 292 | Kotiček zanimanj: novice iz uglednih znanstvenih virov (RSS) za področja, ki jih je učenec |
| `server/orodja/graphs.js` | 76 | Shranjeni grafi grafičnega kalkulatorja (po učencu). Graf je JSON s seznamom izrazov, |
| `server/orodja/laboratorij.js` | 147 | Virtualni laboratorij kot svoj zavihek (public/laboratorij.js, docs/laboratorij.md): vsi poskusi iz |
| `server/orodja/schedule-api.js` | 147 | HTTP za urnik učenca (server/orodja/schedule.js): branje, shranjevanje, uvoz s fotografije in iz koledarja, |
| `server/orodja/schedule.js` | 592 | Urnik učenca: ure v tednu (dan, čas, predmet, učilnica) in datumi testov, kolokvijev in izpitov. |
| `server/orodja/tri-d.js` | 240 | 3D atlas in modeli (docs/3d.md): stran /3d, knjižnica three pod /vendor/three in seznam datotek modelov. |
| `server/orodja/ustno-api.js` | 517 | Poti ustnega spraševanja (server/orodja/ustno.js). Zvok nikoli ne pride sem: samo besedilo, ki ga učenec pred oddajo |
| `server/orodja/ustno.js` | 970 | Ustno spraševanje (»Vprašaj me«, korak 1 predloga; j potrdil 10. 11. 2026 z vsemi priporočili). |
| `server/orodja/zapiski.js` | 578 | Uči se iz svojih zapiskov, korak 1 (predlog 10. 11. 2026, j potrdil vsa priporočila): |
| `server/pilot/anketa-teden.js` | 178 | Točka B3 (pilot, j 2026-11-14 potrdil besedilo in pravila): kratka anketa s tremi vprašanji 7 dni po prvi uporabi. |
| `server/pilot/feedback.js` | 353 | Povratne informacije testerjev: vprašalnik (ocene po področjih + pripombe) in kratek pogovor. |
| `server/pilot/meritev-po-objavi.js` | 339 | Samodejna ciljna meritev natančnosti po vsaki spremembi lekcij ali prompta v main (j 2026-11-12). |
| `server/pilot/pilot-clanstvo.js` | 203 | Zgodovina članstva računa v pilotu (AUDIT-250, j 20. 12. 2026 »Nova majhna tabela članstva«) in pokritost okna za |
| `server/pilot/pilot-meritve.js` | 193 | Meritve pilota v enem poročilu za skrbnika (N-09, načrt »Kakovost pred obsegom«, j 2026-11-25), brez imen: |
| `server/pilot/pilot-mnenja.js` | 295 | Mnenja članov pilota (j, 2026-11-10): ocena 1–5 zvezdic, »Kaj ti je najbolj všeč?«, »Kaj te najbolj moti?« in |
| `server/pilot/pilot-naloge.js` | 744 | Naloge za člane pilota (j 2026-11-06): »Pomagaj izboljšati Evklid« v zavihku Jaz. |
| `server/pilot/pilot-prikrivanje.js` | 191 | Prikaz poteka preizkusa znanja v poročilu pilota brez posredno izračunljivih majhnih skupin (AUDIT-247, |
| `server/pilot/pilot-ucinek.js` | 592 | Merjenje učinka v pilotu (j, 6. 11. 16:0x; N-10, j 2026-11-25): preizkus znanja na začetku in čez 14 dni ter |
| `server/pilot/pilot.js` | 136 | Merjenje v pilotu (j 2026-10-30, točka 6 načrta »Evklid Osebno in šolska licenca»): |
| `server/pilot/rast.js` | 441 | Lastna analitika rasti (j 2026-11-04, načrt rasti pred pilotom 15. 11.): od kod pridejo učenci, |
| `server/pilot/reports.js` | 419 | Prijave napak: v odgovorih inštruktorja (gumb »Prijavi napako« pod vsakim odgovorom), v lekcijah |
| `server/placila/darila.js` | 308 | Darilna koda (j 2026-10-30): polnoletna oseba kupi kodo za eno leto Osebno (en profil) za 49 € |
| `server/placila/garancija.js` | 350 | Garancija »Boljša ocena ali vrnemo denar« (j 2026-11-04, kartici ob 3.55 in 7.56). |
| `server/placila/krediti.js` | 124 | Dokupljena poraba AI (j 2026-10-30): ko učenec porabi svoj mesečni delež skupnega proračuna |
| `server/placila/odstop.js` | 540 | Funkcija za odstop od pogodbe (ZVPot-1A, nov 138.a člen; Direktiva (EU) 2023/2673, člen 11a Direktive 2011/83/EU). |
| `server/placila/placano.js` | 177 | Dejansko plačilo naročnine po obdobjih (j 2026-11-06 12:53, pregled #462 A2): meja AI in vračilo iz tega, kar je |
| `server/placila/podari.js` | 263 | »Podari Evklid« (j 2026-11-04, kartica »Oboje«): otroci, ki si naročnine ne morejo privoščiti, dobijo kodo |
| `server/placila/ponudbe.js` | 63 | Pravila ponudb (j 2026-10-30, načrt »Šolska licenca in Evklid Osebno«, UCPD Priloga I, točka 28): |
| `server/placila/pravice.js` | 164 | Pravice: kaj učenec dobi iz vseh virov skupaj (j 2026-10-30, načrt »Šolska licenca in Evklid Osebno«). |
| `server/placila/sola-vir.js` | 104 | Šolska licenca kot vir pravic (server/placila/pravice.js). Podatke o šolah, licencah in razredih ima |
| `server/poraba/advice.js` | 212 | Predlog mesečne meje AI in cene za skrbnika (števec porabe, public/usage-meter.js). |
| `server/poraba/meje-ai.js` | 148 | Trda meja stroška AI na uporabnika (j 2026-11-06 6:40, »marža vedno ≥ 75 %«). |
| `server/poraba/opozorilo-ai.js` | 131 | Opozorilo o dnevnem strošku AI (6. korak priprave na pilot, docs/spremljanje.md). Vsakih 10 min sešteje današnjo |
| `server/poraba/proracun.js` | 89 | Mesečni proračun API (j 2026-10-30): izbira modela naj porabi čim bližje mesečnemu znesku |
| `server/poraba/tecaji.js` | 104 | Tečaji tujih valut za mejo AI regijskih paketov (j 2026-11-06 12:53): tedensko iz odprtega vira brez ključa, |
| `server/poraba/usage.js` | 977 | Poraba AI: beleženje žetonov in stroška, dnevne omejitve, mesečni proračun. |
| `server/poraba/vrsta-ai.js` | 110 | Čakalna vrsta za AI (točka 23 načrta izboljšav, j 19. 11. 2026): ob navalu učenec vidi »Si v vrsti (mesto N)« |
| `server/poraba/zetoni.js` | 33 | Zgornja ocena vhodnih žetonov za rezervo stroška AI (server/poraba/meje-ai.js). Ločen modul brez uvoza claude.js: |
| `server/practice/check.js` | 989 | Preverjanje odgovorov: števila (z zaokroževanjem in enotami), ulomki in razmerja, |
| `server/practice/choice.js` | 95 | Izbirna vprašanja za izpite (SAT, JEE, NEET, gaokao …): številski ali ulomkovni odgovor |
| `server/practice/generators/bio.js` | 481 | Naloge pri biologiji (OŠ 8. in 9. razred, gimnazija 1.–4. letnik). |
| `server/practice/generators/dodatne-fiz-ss.js` | 7528 | Generatorji za teme, ki prej niso imele nalog (fiz-ss). Merila: docs/kakovost.md §2. |
| `server/practice/generators/dodatne-kem-ss.js` | 5469 | Generatorji za teme, ki prej niso imele nalog (kem-ss). Merila: docs/kakovost.md §2. |
| `server/practice/generators/dodatne-mat-os.js` | 5143 | Generatorji za teme, ki prej niso imele nalog (mat-os). Merila: docs/kakovost.md §2. |
| `server/practice/generators/dodatne-mat-ss12.js` | 3393 | Generatorji za teme, ki prej niso imele nalog (mat-ss12: gimnazija, 1. in 2. letnik). Merila: docs/kakovost.md §2. |
| `server/practice/generators/dodatne-mat-ss34.js` | 3772 | Generatorji za teme, ki prej niso imele nalog (mat-ss34). Merila: docs/kakovost.md §2. |
| `server/practice/generators/dodatne-os-fiz-kem.js` | 3760 | Generatorji za teme, ki prej niso imele nalog (os-fiz-kem). Merila: docs/kakovost.md §2. |
| `server/practice/generators/dodatne-vrzeli-fiz-kem.js` | 1561 | Naloge za teme fizike in kemije, dodane po primerjavi z učnimi načrti (2026-10-30): fizika v sodobnih |
| `server/practice/generators/dodatne-vrzeli-mat.js` | 1191 | Naloge za teme matematike, dodane po primerjavi z učnimi načrti (2026-10-30): množice in diagrami (OŠ 6), |
| `server/practice/generators/exam-fiz.js` | 1438 | Izpitne naloge iz fizike (angleško in hindijsko) za JEE, NEET, gaokao in CBSE: mehanika, nihanje, |
| `server/practice/generators/exam-gap-bio.js` | 2330 | Naloge za teme drugih državnih izpitov, ki jih banka še ni imela (angleško in hindijsko). |
| `server/practice/generators/exam-gap-fiz.js` | 1423 | Naloge za teme drugih državnih izpitov, ki jih banka še ni imela (angleško in hindijsko). |
| `server/practice/generators/exam-gap-kem.js` | 944 | Naloge za teme drugih državnih izpitov, ki jih banka še ni imela (angleško in hindijsko). |
| `server/practice/generators/exam-gap-mat.js` | 2342 | Naloge za teme drugih državnih izpitov, ki jih banka še ni imela (angleško in hindijsko): |
| `server/practice/generators/exam-in-bio.js` | 3752 | Indija: izpitne naloge iz biologije (NEET-UG, CBSE/ICSE/ISC), angleško in hindijsko. |
| `server/practice/generators/exam-in-fiz.js` | 2471 | Indija: izpitne naloge iz fizike (CBSE/NCERT, ICSE/ISC, državne šole, JEE, NEET), angleško in hindijsko. |
| `server/practice/generators/exam-in-kem.js` | 3331 | Indija: izpitne naloge iz kemije (CBSE, ICSE/ISC, državne šole, JEE, NEET), angleško in hindijsko. |
| `server/practice/generators/exam-in-mat.js` | 3361 | Indija: izpitne naloge (CBSE, ICSE/ISC, državne šole, JEE, NEET), angleško in hindijsko. |
| `server/practice/generators/exam-kem.js` | 1055 | Izpitne naloge iz kemije (angleško) za JEE, NEET, gaokao in CBSE: mol, stehiometrija, |
| `server/practice/generators/exam-mat.js` | 1695 | Izpitne naloge iz matematike (angleško in hindijsko): teme, ki jih zahtevajo SAT, gaokao, JEE in |
| `server/practice/generators/exam-util.js` | 97 | Pomožne funkcije za izpitne generatorje (SAT, gaokao, JEE, NEET, CBSE …). |
| `server/practice/generators/fiz.js` | 607 | Generatorji nalog za fiziko (OŠ in gimnazija). |
| `server/practice/generators/gimnazija-fiz-ss1.js` | 991 | Gimnazija: drugi tip naloge za teme fiz-ss1, ki so imele en sam generator (j, 2026-11-25). |
| `server/practice/generators/gimnazija-fiz-ss23.js` | 919 | Gimnazija: drugi tip naloge za teme fiz-ss23, ki so imele en sam generator (j, 2026-11-25). |
| `server/practice/generators/gimnazija-kem-ss.js` | 941 | Gimnazija: drugi tip naloge za teme kem-ss, ki so imele en sam generator (j, 2026-11-25). |
| `server/practice/generators/gimnazija-mat-ss1.js` | 996 | Gimnazija: drugi tip naloge za teme mat-ss1, ki so imele en sam generator (j, 2026-11-25). |
| `server/practice/generators/gimnazija-mat-ss2.js` | 1435 | Gimnazija: drugi tip naloge za teme mat-ss2, ki so imele en sam generator (j, 2026-11-25). |
| `server/practice/generators/gimnazija-mat-ss3.js` | 1344 | Gimnazija: drugi tip naloge za teme mat-ss3, ki so imele en sam generator (j, 2026-11-25). |
| `server/practice/generators/gimnazija-mat-ss4.js` | 1656 | Gimnazija: drugi tip naloge za teme mat-ss4, ki so imele en sam generator (j, 2026-11-25). |
| `server/practice/generators/kem.js` | 440 | Generatorji nalog za kemijo (OŠ in gimnazija). |
| `server/practice/generators/mat.js` | 2072 | Generatorji nalog za matematiko v OŠ (6.–9. razred). |
| `server/practice/generators/matura-mat-ss1-geo.js` | 1164 | Generatorji za geometrijske teme 1. letnika gimnazije, ki jih zahteva maturitetna pot (MAT-SS-1): |
| `server/practice/generators/matura-mat-ss1.js` | 3030 | Generatorji za teme 1. letnika gimnazije, ki jih zahteva maturitetna pot (MAT-SS-1): kartezični produkt in |
| `server/practice/generators/matura-mat-ss2.js` | 2047 | Generatorji za teme 2. letnika gimnazije, ki jih zahteva maturitetna pot (MAT-SS-2): iracionalne |
| `server/practice/generators/matura-mat-ss3.js` | 2129 | Generatorji za teme 3. letnika gimnazije, ki jih zahteva maturitetna pot (MAT-SS-3): premice in |
| `server/practice/generators/matura-mat-ss4.js` | 2769 | Generatorji za teme 4. letnika gimnazije, ki so prišle z maturitetno potjo (MAT-SS-4). |
| `server/practice/generators/matura-util.js` | 81 | Skupne pomožne funkcije generatorjev za maturitetne teme (matura-mat-ss2/3/4.js). |
| `server/practice/generators/nar.js` | 95 | Naloge pri naravoslovju (OŠ 6. in 7. razred): izbirna vprašanja iz naborov za razvrščanje |
| `server/practice/generators/oblike-fiz-os.js` | 801 | Dodatne oblike nalog za fiziko v OŠ (in 1. letniku gimnazije, kjer imajo teme isti generator). Generatorji teza, |
| `server/practice/generators/oblike-kem-os8.js` | 951 | Dodatne oblike nalog za kemijo v 8. razredu in splošno kemijo 1. letnika (kisline in baze, enačbe, reakcija, atom, periodni |
| `server/practice/generators/oblike-kem-os9.js` | 927 | Dodatne oblike nalog za organsko kemijo v 9. razredu in redoks reakcije (2. letnik): generatorji »…-druge« ob obstoječih |
| `server/practice/generators/oblike-kem-pomocniki.js` | 139 | Skupni pomočniki in podatki za dodatne oblike nalog iz kemije (oblike-kem-os8.js, oblike-kem-snovi.js, oblike-kem-os9.js). |
| `server/practice/generators/oblike-kem-snovi.js` | 726 | Dodatne oblike nalog za kemijo v 8. razredu: kovine, nekovine, nevtralizacija, ionska in kovalentna vez (generatorji »…-druge«). |
| `server/practice/generators/oblike-mat-os.js` | 949 | Dodatne oblike nalog za matematiko v OŠ. Teme, ki so imele na kaki ravni samo eno obliko naloge (generatorji |
| `server/practice/generators/oblike-pomocniki.js` | 45 | Skupni pomočniki za dodatne oblike nalog OŠ (oblike-mat-os.js, oblike-fiz-os.js): zapis količin, rubrika »Podatki« in |
| `server/practice/generators/povprecje-skupin.js` | 41 | Povprečje dveh skupin s točnimi podatki (AUDIT-215). Ocene in točke so cela števila, zato mora biti vsota v skupini |
| `server/practice/generators/razvrscanje-oblike.js` | 212 | Dodatne oblike vprašanj za nabore za razvrščanje (naravoslovje OŠ 6. in 7. razred, biologija OŠ 8. in 9. razred, gimnazija). |
| `server/practice/generators/tek-fiz.js` | 1477 | Tekmovalne naloge iz fizike (Stefanovo priznanje, fizikalna olimpijada), OŠ in SŠ. |
| `server/practice/generators/tek-kem.js` | 1280 | Tekmovalne naloge iz kemije (Preglovo priznanje, kemijska olimpijada), OŠ in SŠ. |
| `server/practice/generators/tek-mat-os-mladi.js` | 528 | Tekmovalne naloge iz matematike za 1.–4. razred (Kenguru za mlajše; j, 15. 11. 2026). |
| `server/practice/generators/tek-mat-os.js` | 1326 | Tekmovalne naloge iz matematike za OŠ (Kenguru, Vegovo priznanje). |
| `server/practice/generators/tek-mat-ss.js` | 1088 | Tekmovalne naloge iz matematike za SŠ (Vegovo priznanje, matematična olimpijada). |
| `server/practice/generators/tek-util.js` | 151 | Pomožne funkcije za tekmovalne generatorje (tek-*.js). |
| `server/practice/generators/uni.js` | 1665 | Generatorji nalog za fakultetne predmete (1. stopnja). |
| `server/practice/generators/vrzeli-util.js` | 94 | Skupne pomožne funkcije za naloge tem, dodanih po primerjavi z učnimi načrti (2026-10-30): |
| `server/practice/index.js` | 254 | Register generatorjev in ustvarjanje nalog. |
| `server/practice/mesta.js` | 32 | Koliko mest vmesnih vrednosti pokaže rešitev (AUDIT-312): zadnji račun iz IZPISANIH števil mora dati isti zaokroženi |
| `server/practice/odtis.js` | 42 | Odtis izdane naloge (AUDIT-263). Naloga iz paketa brez povezave in vprašanje kviza v Zapiskih se ob oddaji znova |
| `server/practice/predlog.js` | 55 | Predlog s/z pred številom v slovenskih nalogah: »s 5 %«, »z 8 dijaki«, »z 0,5 A«. Generator ne ve vnaprej, katero |
| `server/practice/rng.js` | 63 | Ponovljiv generator naključnih števil (mulberry32) in pomožne funkcije. |
| `server/preverjanje/besedilo-trditev.js` | 192 | Lahka pravila za besedilo odgovora (vrstice, ki niso trditev, vaje, kratki TeX), brez odvisnosti od strežnika: uvažata |
| `server/preverjanje/imenovane.js` | 472 | Imenovane trditve v učenčevem koraku, katerih resničnost določa naloga sama: vrednost funkcije in odvoda |
| `server/preverjanje/jedro-klepet.js` | 110 | Del jedra za naloge v besedilu (server/preverjanje/jedro/razvrsti.js) kot zadnje orodje sodbe v klepetu |
| `server/preverjanje/jedro-vr.js` | 464 | Most med sodbo SymPy (sodba-cas.js) in matematičnim jedrom mature (lean/jedro-matura-vr-*.mjs). |
| `server/preverjanje/jedro/analiza.js` | 149 | Odvod in integral racionalnih funkcij (katalog RIC 4.13, 4.14): točno, brez približkov. |
| `server/preverjanje/jedro/funkcije.js` | 368 | Funkcije in premice v besedilu (seznam vrzeli niti »Povečaj pokritost matematičnega preverjanja«, 10. 12. 2026): |
| `server/preverjanje/jedro/geometrija.js` | 203 | Koordinatna geometrija in vektorji (katalog RIC 4.9, 4.8): iz besedila naloge prebere točke »A(1, 2)« in vektorje |
| `server/preverjanje/jedro/kompleksne.js` | 154 | Kompleksne rešitve polinomskih enačb z realnimi (racionalnimi) koeficienti (katalog RIC 4.3.4 »Reševanje enačb z |
| `server/preverjanje/jedro/parameter.js` | 191 | Linearne enačbe s parametrom (katalog RIC 4.4 »Linearna enačba s parametrom«, »obravnava linearne enačbe s |
| `server/preverjanje/jedro/polinomi.js` | 142 | Polinomi z racionalnimi koeficienti (seznam od prostega člena navzgor) in njihove točne realne ničle. |
| `server/preverjanje/jedro/predloge.js` | 204 | Besedilne naloge v naravnem zapisu za jedro (seznam vrzeli niti »Povečaj pokritost matematičnega preverjanja«, |
| `server/preverjanje/jedro/razvrsti.js` | 154 | Skupen vhod jedra za nalogo v besedilu in končni odgovor (j, 9. 12. 2026: »Naj jedro pokriva vsaj 13 sklopov«). |
| `server/preverjanje/jedro/resi.js` | 554 | Točna množica rešitev enačbe ali neenačbe z eno realno neznanko in primerjava z učenčevim odgovorom. |
| `server/preverjanje/jedro/sistemi.js` | 145 | Sistemi linearnih enačb (katalog RIC 4.10.1 »Sistem linearnih enačb«, 4.4): točna Gaussova eliminacija nad Q. |
| `server/preverjanje/jedro/stevila.js` | 197 | Točna števila jedra: racionalna števila (BigInt) in števila oblike p + q·√m (m kvadratno prosto celo število). |
| `server/preverjanje/jedro/stoznice.js` | 186 | Stožnice (katalog RIC 4.11): enačbe kot polinomi v x in y z racionalnimi koeficienti. Dve enačbi sta enakovredni, |
| `server/preverjanje/jedro/telesa.js` | 106 | Liki in telesa (katalog RIC 4.7): ploščina, obseg, površina in prostornina osnovnih likov in teles iz besedila |
| `server/preverjanje/jedro/vrednosti.js` | 334 | Točne vrednosti številskih izrazov (katalog RIC 4.15 kombinatorika, 4.16 verjetnost, 4.7 liki in telesa, 4.9, 4.8): |
| `server/preverjanje/jedro/zapis.js` | 155 | Strogo branje zapisa, ki ga sodba-cas.js pošlje workerju SymPy (»x^2 - 5x + 6 = 0«, »lg(x) + lg(x - 3) = 1«, |
| `server/preverjanje/jedro/zaporedja.js` | 184 | Aritmetično in geometrijsko zaporedje (katalog RIC 4.12): iz besedila prebere vrsto zaporedja, podatke (a1, d, q, |
| `server/preverjanje/jedro/zaprto.js` | 144 | Zaprti svet za besedilo naloge: del jedra sodi samo naloge v točno znanih stavčnih oblikah (predlogah). |
| `server/preverjanje/korak-enacbe.js` | 231 | Prehodi med enačbami (neenačbami) v istem učenčevem koraku: »x + 1 = 5, torej x = 6«, »k³ = 27, k = 9«, |
| `server/preverjanje/lean-algebra.js` | 404 | Točna algebra za primerjavo prevoda z izvirnikom (PV-13, docs/preverjanje.md »Prevod v Lean«). Brez vzorčenja in |
| `server/preverjanje/lean-izraz.js` | 543 | Izrazi za prevod trditev v Lean (PV-13, docs/preverjanje.md). Brez odvisnosti: razčlenjevalnik zapisa RACUN |
| `server/preverjanje/lean-obratno.js` | 598 | Obratni prevod izreka Lean v zapis in primerjava z izvirno trditvijo (PV-13, docs/preverjanje.md »Prevod v Lean«). |
| `server/preverjanje/lean-prevod.js` | 724 | Deterministični prevod trditve v Lean (PV-13, docs/preverjanje.md »Prevod v Lean«). Brez AI: iz zapisa RACUN |
| `server/preverjanje/lesson-identity.js` | 451 | Varovalo za enačbe z neznankami (j, 1. 11. 2026: napaka kot »z·z̄ = a² − b²« se ne sme ponoviti; |
| `server/preverjanje/naloga.js` | 549 | Prepoznava matematične naloge in učenčevih trditev v besedilu klepeta za sodbo s SymPy (server/preverjanje/sodba-cas.js). |
| `server/preverjanje/nastevanje.js` | 144 | Naštevanje števil z decimalno vejico (j, 6. 11. 2026): kadar je v naštevanju vsaj eno število z |
| `server/preverjanje/racuni-koraka.js` | 275 | Računi v učenčevem koraku, ki jih stepVerdict (server/sodba-koraka.js, lastnik kalkulatorja) ne bere: kotne funkcije |
| `server/preverjanje/resevalci-besedil.js` | 437 | Rešljivci besedilnih nalog, ki jih jedro (server/preverjanje/jedro/) nima: odstotki in DDV, obresti in rast, |
| `server/preverjanje/resitev-naloge.js` | 313 | Končna rešitev učenčevega koraka proti nalogi »Reši …« (enačba ali neenačba z eno neznanko), »Poišči ničle polinoma |
| `server/preverjanje/sodba-cas.js` | 1527 | Sodba učenčevega koraka s SymPy (naročilo j, 6. 12. 2026: »čim več matematičnih sodb naj temelji na neodvisnem, |
| `server/preverjanje/sodba-klepeta.js` | 45 | Sodba učenčevega koraka v klepetu: najprej sodba-cas.js (naloga in odgovor, zaprto branje), nato orodja za |
| `server/preverjanje/sodba-oblika.js` | 494 | Končna oblika odgovora in pomožne funkcije za sodbo SymPy (iz sodba-cas.js, varovalo velikosti #1419). |
| `server/preverjanje/varna-zavrnitev.js` | 83 | Varovalo za živo zavrnitev (»napačno«/»nepopolno«) pri računskih nalogah (izraz, vrednost, razstavi, odvod, integral, |
| `server/preverjanje/zaokrozitev.js` | 71 | Ali je učenčeva decimalna vrednost zaokrožitev točne vrednosti? (AUDIT-237, j 21. 12. 2026) |
| `server/priprava/aktivna.js` | 76 | Načrt testa v pripravi (docs/priprava.md, PR 2b): nekdanja tabela test_plans je zdaj priprava z oznako aktivna. |
| `server/priprava/ciscenje.js` | 33 | Samodejni izbris priprav na test (odločitev j 24. 11. 2026, docs/priprava.md): 30 dni po datumu testa; brez |
| `server/priprava/izseki.js` | 313 | Izseki iz prebranih strani (docs/priprava.md, PR 3a): vsak vir se razreže na izseke z izvorom (vir, stran, |
| `server/priprava/nacrt.js` | 148 | Načrtovalnik priprave (docs/priprava.md, PR 5): dnevni načrt do testa iz obsega testa (teme.js), izkazanega znanja |
| `server/priprava/nit-uvoza.js` | 24 | Ločena nit za uvoz enega vira priprave (uvoz.js uvoziVNiti): prebere dokument in ga razreže na izseke, ali (sken) |
| `server/priprava/postavke.js` | 380 | Razlaga teme z izvorom (docs/priprava.md, PR 6b): model razloži eno temo samo iz izsekov učenčevih zapiskov (način A), |
| `server/priprava/poti.js` | 967 | Poti priprave na test iz zapiskov (docs/priprava.md, PR 2a): seznam, nova, ena, sprememba in izbris priprave ter |
| `server/priprava/shema.js` | 168 | Tabele priprave na test iz zapiskov (docs/priprava.md, PR 2a in 2b). Kliče jih server/db.js ob vsakem odprtju baze |
| `server/priprava/shramba.js` | 180 | Izvirniki virov priprave na test (docs/priprava.md, odločitev j 24. 11. 2026): fotografija, PDF, Word, PowerPoint |
| `server/priprava/sken.js` | 230 | Skenirane strani PDF (docs/priprava.md, PR 3b-2): iz strani brez plasti z besedilom vzame največjo sliko (skener in |
| `server/priprava/teme.js` | 282 | Tematski zemljevid priprave (docs/priprava.md, PR 4): izseki → Evklidove teme, obseg testa, pokritost in predznanje. |
| `server/priprava/uvoz.js` | 542 | Uvoz virov priprave na test brez AI (docs/priprava.md, PR 3a): iz izvirnika (shramba.js) naredi strani z vrsticami. |
| `server/proces/opravila.js` | 118 | Opravila strežnika, ki morajo končati pred zaustavitvijo (REV-SRV-001; server/jedro/zaustavitev.js). |
| `server/proces/preveri-node.js` | 11 | Uvozi ga server/index.js PRVEGA (ESM izvede uvoze po vrsti): ob prenizki različici Node se strežnik ustavi z jasnim |
| `server/proces/razlicica-node.js` | 29 | Najnižja podprta različica Node (REV-SRV-004). En vir resnice: package.json »engines.node« (»>=X.Y.Z«). |
| `server/racun.js` | 475 | »Račun za kodo« (j, 2026-11-11: »da lahko odgovore inštruktorja vedno potrdimo s kodo«). |
| `server/scan-jedro.js` | 156 | I-09 (načrt 9,5, j 10. 12. 2026): skener dobi matematično jedro kot drugo, neodvisno sodbo. |
| `server/scan.js` | 809 | Skeniranje nalog (zaslon »Skeniraj«, public/scan/): |
| `server/sodba-koraka.js` | 961 | Sodba kode o učenčevem koraku (Geminijev pregled 18. 11. 2026: inštruktor včasih reče »Prav«, ko je učenčev |
| `server/varnost/crypto-polje.js` | 344 | Šifriranje osebnih polj v bazi (AES-256-GCM, node:crypto). Pregled: docs/varnost-podatkov.md. |
| `server/varnost/dnevnik-dostopov.js` | 62 | Dnevnik dostopov (audit log): prijave, izvoz in izbris računa, gesla, dejanja skrbnika in učiteljev. |
| `server/varnost/ime-oznaka.js` | 219 | Ime učenca ne gre k ponudniku AI (j, 18. 11. 2026, po osnutku ocene učinka DPIA). |
| `server/varnost/kopije-oblak.js` | 369 | Dnevna kopija baze tudi zunaj Renderja (docs/objava.md → »Kopija zunaj Renderja«). |
| `server/varnost/kopije-preizkus.js` | 138 | Preizkus obnove iz kopije (scripts/obnovi-kopijo.js --preveri in nočni preizkus, server/varnost/kopije-preveri.js). |
| `server/varnost/kopije-preveri.js` | 222 | Nočni samodejni preizkus obnove iz varnostne kopije (docs/objava.md → »Varnostna kopija«); ročno isto naredi |
| `server/varnost/kopije.js` | 589 | Dnevne varnostne kopije baze in obnova iz kopije (docs/objava.md → »Varnostna kopija«). |
| `server/varnost/zasebnost.js` | 431 | Varstvo podatkov učencev (docs/varnost-podatkov.md): šifriranje obstoječih vrstic ob zagonu, |
| `server/vsebina/curriculum-data.js` (podatki) | 1057 | Učne poti po učnih načrtih (OŠ in gimnazija). |
| `server/vsebina/curriculum.js` | 380 | Učne poti: dostop do podatkov iz curriculum-data.js. |
| `server/vsebina/explanations.js` | 28 | Vnaprej pripravljene razlage tem (ustvarjene enkrat z Batch API, glej |
| `server/vsebina/govor.js` | 336 | Besedilo lekcije (Markdown + LaTeX) → slovensko besedilo za branje na glas (zvočni povzetek). |
| `server/vsebina/gradiva-vsebina.js` (podatki) | 230 | Napisana gradiva ob temi (docs/gradiva.md): domači poskus, projekt iz resničnega življenja in kratek |
| `server/vsebina/gradiva.js` | 490 | Nove vrste gradiv ob lekciji (docs/gradiva.md): povzetek na eni strani z miselnim vzorcem |
| `server/vsebina/lesson-check.js` | 379 | Preverjanje oblike lekcije učbenika (content/lessons/README.md). |
| `server/vsebina/oznake-vsebine.js` | 193 | Poštene oznake vsebine (N-03, načrt »Kakovost pred obsegom«, j 25. 11. 2026: »Jasno razlikuj strojno preverjeno |
| `server/vsebina/pdf-potrdilo.js` | 100 | Preverjanje potrdila o izvoru (GitHub artifact attestation, Sigstore) za kazalo vnaprej izdelanih PDF-jev učbenika |
| `server/vsebina/references.js` | 147 | Referenčni material za fakultetne predmete: prosto in zakonito dostopni viri |
| `server/vsebina/region-curricula.js` | 981 | Učni načrti za regijske profile (public/regions.js). |
| `server/vsebina/risbe.js` | 14 | Risbe v lekcijah (j, 10. 11. 2026): blok »:::risba <vrsta> … :::« se na strežniku izriše v vrstični SVG. |
| `server/vsebina/skice.js` | 116 | Slike in interaktivne skice v lekcijah (j, 23. 12. 2026): blok |
| `server/vsebina/subjects.js` | 42 | Predmeti aplikacije po predmetniku: OŠ 6. in 7. razred matematika in naravoslovje, |
| `server/vsebina/textbook-print.js` | 507 | Učbenik za tiskanje oziroma shranjevanje kot PDF (brezplačno, brez prijave). |
| `server/vsebina/textbook.js` | 737 | Učbenik: lekcije za teme učnih poti. |
| `server/vsebina/ucbenik-pdf.js` | 456 | Vnaprej izdelani PDF-ji učbenika (j, 10. 11. 2026: »12 s je preveč«). PDF razreda, poglavja in celega predmeta |
| `server/vsebina/university-data.js` (podatki) | 1386 | Univerzitetni študijski programi 1. stopnje (UN) in enoviti magistrski (EMŠ, le prvi letniki) ter njihovi predmeti. |
| `server/vsebina/university-extra.js` (podatki) | 52.923 | Dodatne naravoslovne fakultete in strokovni predmeti. |
| `server/vsebina/university-razsiritve.js` (podatki) | 292 | Razširitve predmetov po uradnih učnih načrtih (vsebina po tednih predavanj). |
| `server/zvezek-kosi-razlicice.js` | 135 | Različice table iz kosov (korak 9 neskončne table, PR 2; načrt tabla-iz-kosov-nacrt.md, server/zvezek-kosi.js). |
| `server/zvezek-kosi.js` | 357 | Tabla iz kosov (korak 9 neskončne table, j 18. 12. 2026; načrt tabla-iz-kosov-nacrt.md, PR 1: strežnik). Polna |
| `server/zvezek-vaja.js` | 85 | Podobna naloga za vajo (funkcija 14 iz seznama 50, j 3. 12. 2026): k nalogi iz Evklidove pole v zvezku (predmet |
| `server/zvezek.js` | 1226 | Zvezek (1. različica; odločitev j 1. 12. 2026): samostojen del Evklida, beležnica s pisalom (knjižnica zvezkov, |

## Odjemalec (public/*.js, samo vrhnja mapa)

| Datoteka | Vrstic | Kaj dela |
|---|---:|---|
| `public/account.js` | 1483 | Starševski račun: prijava, potrditev e-naslova, otroci s soglasjem, naročnina, priporočila. |
| `public/aktivnost.js` | 81 | Koledar aktivnosti (Napredek in Jaz): en kvadratek na dan za zadnjih 53 tednov, barva po XP tistega dne |
| `public/anketa-teden.js` | 125 | Točka B3 (pilot, j 14. 11.): kratka anketa s tremi vprašanji 7 dni po prvi uporabi (server/pilot/anketa-teden.js). |
| `public/app.js` | 5072 | Evklid – odjemalec (brez ogrodja). |
| `public/appearance.js` | 149 | Nastavitve → Videz: slog (Čist / Igriv in zgodovinski slogi iz theme.js → ERAS), svetli/temni način, poudarki, barve oken, menijev in pisave, naključne barve. |
| `public/avatar.js` | 326 | Avatar učenca (j: kovanci iz iger za predmete, kot skini; avatar je edino, kar učenec izbere in vidijo drugi). |
| `public/brez-lebdenja.js` | 92 | Zaslon na dotik: brez »lebdečega« videza (:hover) (j, 17. 11. 2026: »ikone ostanejo označene«). |
| `public/chat-settings.js` | 139 | Nastavitve iz klepeta na strani odjemalca (strežnik: server/instruktor/chat-settings.js). |
| `public/check-progress.js` | 27 | Vrstica napredka med preverjanjem odgovora (j, 2. 11. 2026): pokaže se šele, ko preverjanje traja več |
| `public/corner.js` | 423 | Kotiček zanimanj: novice iz znanosti o temah, ki jih je učenec izbral, pripete novice, |
| `public/credit-card.js` | 102 | Kartica »Dodatna poraba AI« v zavihku Račun (server/accounts/billing.js, /api/billing/credit). |
| `public/crnilo.js` | 363 | Risalna površina (prst, miška, pisalo). Pri pisalu so dotiki dlani prezrti. |
| `public/datum.js` | 28 | Datumi v besedilu: v slovenščini mesec v rodilniku (»do 23. novembra 2026«, »ponedeljek, 23. novembra«), kot ga |
| `public/deli-kartico.js` | 195 | Deljiva kartica zbirke (j-jev dokument o kozmetiki: »Deljiva kartica (slika) za družbena omrežja brez osebnih |
| `public/deli-most.js` | 58 | Most za deljenje slike v mobilni aplikaciji (WebView, mobile/src/app/web.tsx). WebView ne podpira Web Share |
| `public/demos.js` | 650 | Interaktivne demonstracije za učbenik (brez knjižnic, SVG + drsniki). |
| `public/dialects.js` | 79 | Narečje inštruktorja oziroma različica jezika (nastavitev profila »dialect«). |
| `public/dotik.js` | 17 | Povezave na dotik (j 2026-11-13): ko na telefonu pridržiš kartico ali gumb, ki je povezava (<a href>, |
| `public/dropdown.js` | 364 | Spustni meniji v slogu aplikacije (zaobljen seznam namesto sistemskega). |
| `public/drsniki.js` | 245 | Vrstice, ki se pomikajo vstran (j 2026-11-01: »zdaj se sploh ne vidi, ali je navadna vrstica ali ne«). |
| `public/enote-izbira.js` | 326 | Izbira enote pri številski nalogi (j, 16. 11. 2026: v »Testu predznanja« je gumb ob polju za odgovor že |
| `public/exam-papers.js` | 192 | Pretekle pole NPZ in mature v razdelku »NPZ in matura«: izbira po korakih kot pri ravni izobrazbe |
| `public/feedback.js` | 305 | Povratne informacije testerjev: vprašalnik (ocene po področjih + pripombe) ali kratek pogovor |
| `public/flashcards.js` | 327 | Kartice za ponavljanje: pomembna dejstva iz razlag inštruktorja (in lastne kartice), razdeljena v sklope po temah |
| `public/fokus-okna.js` | 76 | Okno čez zaslon (role="dialog", aria-modal="true"): fokus gre v okno, Tab in Shift+Tab krožita samo po njem |
| `public/formula-card.js` | 181 | Kartica oznake (simbol ali enota) iz kode data-fx: { label, html }. Brez DOM, zato jo uporablja |
| `public/formula-data.js` (podatki) | 1023 | Klikljive formule: vsak znan simbol in enota v formuli (KaTeX) je pikčasto podčrtan. |
| `public/formula-info.js` | 540 | Klikljive formule: kartica ob kliku na simbol ali enoto (slovar in označevanje sta v formula-data.js). |
| `public/fullscreen.js` | 96 | Celozaslonski način v brskalniku (privzeto izklopljen, vklop v Nastavitvah, velja za to napravo). |
| `public/garancija-ui.js` | 248 | Zavihek Račun: garancija »Boljša ocena ali vrnemo denar« in »Podari Evklid« (strežnik: server/placila/garancija.js, |
| `public/goal-data.js` (podatki) | 156 | Cilj učenca (NPZ, matura, tekmovanje, izpit …) in neobvezni datum. Vpraša se enkrat ob novem profilu, |
| `public/goal.js` | 236 | Cilj in datum cilja: vprašamo enkrat (nov profil), nato le vrstica z odštevanjem na Učni poti, |
| `public/gradiva.js` | 261 | Gradiva ob lekciji: povzetek na eni strani, kratek video in delovni list za tisk z rešitvami (strežnik: server/vsebina/gradiva.js). |
| `public/greek.js` | 67 | Kartica zgodovinskih dejstev (docs/oblikovanje.md → »Pridih stare Grčije«, »Zgodovinski slogi«). |
| `public/i18n-osnova.js` | 229 | Jezik vmesnika brez vgrajenih slovenskih besedil (osnova za prvi izris aplikacije). Moduli prvega izrisa |
| `public/i18n-zasloni.js` | 12 | Besedila zaslonov po prvem izrisu (vadnica, Račun, Kartice, Kotiček, kalkulator, Urnik …). Modul zaslona uvozi to |
| `public/i18n.js` | 13 | Jezik vmesnika: t("ključ", { spremenljivke }) in prevod statičnih napisov v strani (data-i18n). |
| `public/icons.js` | 208 | Ikone Lucide (ISC licenca, https://lucide.dev) in lastne (CUSTOM). Ustvarjeno s scripts/slike/build-icons.js. |
| `public/ime-skupine.js` | 47 | Ime skupine prijateljev ali razreda vidijo drugi otroci (lestvica, kviz, vitrina), zato v njem ni kontaktov: |
| `public/install.js` | 254 | Evklid kot aplikacija na napravi. |
| `public/interests.js` | 119 | Kotiček zanimanj: področja, ki jih učenec izbere v vprašalniku, in viri novic zanje. |
| `public/izpis-toka.js` | 77 | Izpis odgovora med pretakanjem (točka D5, master brief j 13. 11.): prej se je ob vsaki besedi znova izrisal ves |
| `public/kalkulator-nastavi.js` | 15 | Stran /kalkulator, pred moduli: tema (?theme=dark/light, sicer nastavitev naprave) in jezik (?lang=xx) |
| `public/kalkulator-zaslon.js` | 340 | Zavihek Kalkulator in kalkulator čez cel zaslon (znanstveni, grafični, orodja, periodni sistem, formule): iz |
| `public/kalkulator.js` | 71 | Samostojni kalkulator za /kalkulator (mobilna aplikacija ga pokaže v WebView): isti moduli kot okno |
| `public/kartice-sklopi.js` | 42 | Sklopi kartic za ponavljanje (brez DOM, za public/flashcards.js in teste). |
| `public/kliki.js` | 153 | Kliki brez čakanja (j 15. 11. 2026: »vse se ob kliku odpre takoj«, naloga hitrost klikov 20. 11. 2026). |
| `public/kviz.js` | 315 | Kviz v živo za razred: učitelj ga vodi na projektorju (ucitelj.html), učenci odgovarjajo v Ligah. |
| `public/laboratorij.js` | 254 | Laboratorij (zavihek v »Uči se«, public/uci-se.js): vsi virtualni poskusi na enem mestu, po predmetih, |
| `public/language.js` | 37 | Izbira jezika (Nastavitve in prvi zagon). Seznam ima iskalnik (dropdown.js pri dolgih seznamih). |
| `public/leagues.js` | 417 | Pogled »Lige«: tedenska liga, vzdevek, razredi in skupine prijateljev. |
| `public/lepi-zapis.js` | 92 | Lep zapis med pisanjem v klepetu (j, 2026-11-04: »naj se potence in ulomki izpisujejo tudi v chatboxu, ne kot |
| `public/lesson-steps.js` | 137 | Lekcija po korakih: razdeli razdelke lekcije na kratke kartice in med njih vstavi |
| `public/level-picker.js` | 238 | Izbira šole po korakih: OŠ → razred, SŠ → letnik → raven matematike, |
| `public/level-up.js` | 139 | Prehod v višji razred, letnik ali na fakulteto (kartica na vrhu Učne poti). |
| `public/magnet.js` | 45 | Magnetni X za mehurček inštruktorja (okna.js): blizu X-a mehurček skoči nanj, hiter poteg (flik) proti |
| `public/meja-placilo.js` | 155 | Kartica ob porabljenih brezplačnih vprašanjih za inštruktorja (j 2026-11-15, korak 5 načrta pilota): |
| `public/mnenje.js` | 252 | Mnenje člana pilota (server/pilot/pilot-mnenja.js): ocena 1–5 zvezdic, »Kaj ti je najbolj všeč?«, »Kaj te najbolj moti?« |
| `public/naloga-pole.js` | 170 | Naloga iz pretekle pole, omenjena v klepetu (j 19. 11. 2026: »naj učenec napiše številko naloge, raven in predmet |
| `public/naloga-ux.js` | 189 | Pot nazaj na nalogo, čakanje in napake v Vadnici (UX-121, 126–134, 142, 157; docs/NACRT-UX-UI.md §3). Ločeno od |
| `public/nastavitve-samodejno.js` | 307 | Nastavitve se shranijo same (UX-135): vsaka sprememba v obrazcu gre takoj na strežnik, brez gumba »Shrani«. |
| `public/noga.js` | 149 | Spodnja vrstica (»noga«, #tabbar) se po 3 s neuporabe skrije, ob drsenju pa se pojavi nazaj |
| `public/nujno.js` | 970 | Zaznavalnik nujnih primerov brez AI (strošek 0), za strežnik in vmesnik (j, 6. 11. 2026: »varnost ima |
| `public/obrat.js` | 92 | Bralni položaj ostane ob obratu zaslona (UX PR 2, docs/NACRT-UX-UI.md: »izguba stanja pri menjavi orientacije«). |
| `public/odgovor.js` | 17 | Telo odgovora vedno preberemo ali zavržemo. Neprebrano telo odgovora s »Cache-Control: no-store« (vse /api in |
| `public/odpri.js` | 346 | Gumbi pod odgovorom inštruktorja za orodja aplikacije (server/instruktor/odpri.js, docs/odpri.md): poskus z nastavljenimi |
| `public/odstop-ui.js` | 118 | Zavihek Račun: povezava »Odstop od pogodbe« (ZVPot-1A, funkcija za odstop je na /odstop.html), pasica ob novi |
| `public/odstop.js` | 123 | Stran »Odstop od pogodbe« (/odstop.html): funkcija za odstop po ZVPot-1A (138.a člen). Naslov strani je zakonska oznaka |
| `public/offline.js` | 538 | Vaje brez povezave (lahki način). |
| `public/okna.js` | 1061 | Premična okna in mehurček inštruktorja (docs/oblikovanje.md, »Premična okna«). |
| `public/our-paper-key.js` | 65 | Oznake delov naše pole (public/our-paper.js, server/instruktor/paper-context.js). Pola z dvema izpitnima polama ali deli |
| `public/our-paper.js` | 674 | Naša pola v slogu pretekle pole NPZ ali mature (server/izpiti/our-papers.js, content/exam-papers): naloge napiše Evklid |
| `public/oznake-vsebine.js` | 40 | Poštene oznake vsebine v učbeniku in na naših polah (N-03; pravila so v server/vsebina/oznake-vsebine.js, tu je samo izris). |
| `public/pace.js` | 177 | Tempo izpisa odgovorov: besedilo se pokaže beseda za besedo z berljivo hitrostjo |
| `public/pad.js` | 294 | Vnos odgovora pri nalogi: tipke so Evklidova tipkovnica (public/tipkovnica.js, 123 + enote, Enter = Preveri), |
| `public/paper-tasks.js` | 127 | Razdelitev prenesene pole na naloge iz besedilne plasti PDF (pdf.js getTextContent), brez DOM-a (test/izpiti/paper-tasks.test.js). |
| `public/paper-viewer.js` | 360 | Prenesena pola v Evklidu: učenec polo prenese z ric.si (Izpitna pola) in jo izbere tukaj. PDF ostane v napravi: |
| `public/pass-offer.js` | 123 | Kartica »Pripravi se na test« v Urniku: paket pred testom (enkratno plačilo, 7 ali 14 dni polnega dostopa). |
| `public/pay-ui.js` | 147 | Skupni deli plačilnih zaslonov: tri potrditve pred plačilom (polnoletnost, odstop, pogoji) in povezava »Prosi starše za plačilo«. |
| `public/pilot-naloge.js` | 934 | Naloge za člane pilota (server/pilot/pilot-naloge.js): v zavihku Jaz »Pomagaj izboljšati Evklid«. |
| `public/pilot-tabele.js` | 44 | Tabele skrbnika v pilotu (Račun: merjenje v pilotu, rast, naloge članov, preizkus znanja) se nikoli ne pomikajo |
| `public/pilot-vrstni-red.js` | 18 | Vrstni red nalog pilota (j, 1. 12. 2026, pregled pripravljenosti pilota z odraslimi maturanti): prvi preizkus znanja |
| `public/placaj.js` | 125 | Stran za starše »Plačilo za Evklid« (placaj.html?t=…): najstnik ali otrok pošlje povezavo, |
| `public/poraba-skrbnik.js` | 22 | Kartica Poraba v Nastavitvah (samo skrbnik). Naloži se šele, ko jo strežnik dovoli (loadUsage v public/app.js); |
| `public/posnetek.js` | 70 | Posnetek zadnjega zaslona (hiter zagon, j 2026-11-10): public/zacetek.js ga ob naslednjem odprtju pokaže takoj, |
| `public/potrditev-po-nalogi.js` | 65 | Opomnik za potrditev e-naslova po rešeni nalogi (#747, j 2026-11-17): nov učenec najprej reši prvo nalogo, šele |
| `public/povabi.js` | 109 | »Pokaži Evklida prijatelju«: majhna kartica s povezavo za povabilo takoj po uspehu (osvojena tema, opravljen |
| `public/predlogi.js` | 132 | Predlogi vprašanj v praznem klepetu (j, 17. 11. 2026): po profilu in vsakič drugačni. |
| `public/predogled-vnosa.js` | 417 | Formule v poljih za vnos (j, 12. 11. 2026: »Naj se ulomki, koreni itd. izpisujejo tudi v takih poljih«; 14. 11.: |
| `public/predracun.js` | 3 | Gumb »Natisni ali shrani kot PDF« na predračunu (server/accounts/sole.js, predracunHtml). CSP ne dovoli vrinjenih |
| `public/preveri-se-enote.js` | 179 | Enote pri »Preveri se« (AUDIT-227): vpisana enota se pretvori v enoto naloge ali pa odgovor ostane brez sodbe. |
| `public/preveri-se-ziv.js` | 197 | »Preveri se« v spletnem učbeniku: vpiši število in razvrsti (vrste z poljem type, public/preveri-se.js). |
| `public/preveri-se.js` | 343 | »Preveri se« v lekciji: preverjanje odgovorov na vprašanja z vpisom števila in razvrščanjem. |
| `public/prijave.js` | 330 | Prijave napak (server/pilot/reports.js): »Prijavi napako« v lekciji, skrbnikova prijava iz klepeta in seznam |
| `public/pristajalna.js` | 155 | Pristajalna stran za nove obiskovalce pred prijavo (j 2026-11-04, kartica »Pristajalna stran«). |
| `public/profile-menu.js` | 167 | Meni profila zgoraj desno (klik na ime): kdo uči, menjava profila, nov profil, zbirke, mnenje, nastavitve, |
| `public/programs.js` | 33 | Univerzitetni študijski programi (1. stopnja in enoviti magistrski): seznam s strežnika in izbirnik. |
| `public/quick-start.js` | 171 | Klik na klobuk (logotip zgoraj levo): »Nadaljuj z učenjem« (j, 2026-10-30). |
| `public/racun-geslo.js` | 94 | »Pozabljeno geslo« in »Novo geslo« (povezava iz e-pošte). Iz account.js, naloži se šele ob uporabi. |
| `public/racun-ux.js` | 51 | Drobne poti računa (docs/NACRT-UX-UI.md UX-115, 136, 140): obvestilo na naslednjem zaslonu, zaščita pred dvojnim |
| `public/racun.js` | 1236 | Zavihek Račun (naročnina, paketi, darila, dokup, garancija, odstop, skrbniške kartice) in računi gostov: iz |
| `public/razdelilnik.js` | 285 | Ločnice med deli strani (docs/oblikovanje.md, »Spreminjanje velikosti delov«). |
| `public/razpri.js` | 118 | Besedilo, ki na zaslonu nima prostora, se samodejno pokaže v celoti v pojavnem oknu (mirna animacija). |
| `public/regions.js` (podatki) | 555 | Šolski sistemi po državah (regijski profili). Uporabljata jih strežnik in vmesnik. |
| `public/restart-retry.js` | 23 | Med objavo nove različice je strežnik ~1 minuto ustavljen (Render s trajnim diskom) in gostitelj vrne |
| `public/rich.js` | 604 | Izris besedila z Markdownom in formulami (inštruktor, razlage, naloge, lekcije, kartice). |
| `public/risbe-izris.js` | 729 | Risbe v lekcijah (j, 10. 11. 2026): blok »:::risba <vrsta> … :::« se na strežniku izriše v vrstični SVG. |
| `public/risbe-zive.js` | 71 | Grafi z drsniki v lekcijah (j, 11. 11. 2026): blok »:::risba graf« s ključem »drsnik:« strežnik izriše pri |
| `public/schedule.js` | 492 | Urnik učenca (Jaz → Urnik): ure v tednu in testi. Strežnik: server/orodja/schedule.js, server/orodja/schedule-api.js. |
| `public/settings-registry.js` | 96 | Vse nastavitve, ki jih inštruktor sme spremeniti iz klepeta (orodji v server/instruktor/chat-settings.js). |
| `public/sirina.js` | 770 | Široke formule in tabele v lekciji (j 2026-10-31: na telefonu so se skrivali stolpci in konci formul). |
| `public/slike-nalog.js` | 86 | Slike pri nalogah (iz public/app.js, da app.js ostane v proračunu 80 KB stisnjeno na datoteko). |
| `public/soglasje-profila.js` | 25 | Soglasje na zaslonu »Ustvari profil« in »Dodaj profil« (account.js childForm; UX-117, j 23. 12. 2026 »Prevod ob |
| `public/sole.js` | 84 | Stran za šole (/sole): obrazec za naročilo ali povpraševanje. |
| `public/speech.js` | 210 | Glasovni vnos vprašanj (prepoznavanje govora v brskalniku, slovenščina). |
| `public/starsi.js` | 67 | Stran za starše (starsi.html); ločena datoteka zaradi politike CSP (brez vrinjenih skript). |
| `public/stopnja.js` | 63 | Stopnja profila: OŠ, SŠ ali faks (j 2026-11-01, načrt »Delitev na OŠ, SŠ in faks«). |
| `public/subject-switch.js` | 92 | Menjava predmeta v menijih zgoraj (klobuk »Nadaljuj z učenjem« in meni profila), da učenec |
| `public/sw.js` | 488 | Service worker: aplikacija se odpre tudi brez povezave in ponovno ne prenaša knjižnic. |
| `public/symbols.js` | 132 | Simboli za plast Σ Evklidove tipkovnice (public/tipkovnica.js): koreni, potence, integrali, |
| `public/testna-verzija.js` | 72 | Obvestilo »Testna verzija« pod glavo: kaj v aplikaciji še ne dela. Seznam pošlje strežnik (/api/config → test_notice), |
| `public/textbook.js` | 1231 | Učbenik: kazalo, iskanje in lekcije z interaktivnimi demonstracijami. |
| `public/theme.js` | 692 | Svetli/temni način in lastne barve. Navaden skript v <head>, da se barve nastavijo pred prvim izrisom. |
| `public/tipkovnica-besede.js` (podatki) | 46 | Predlogi besed nad črkami (Nastavitve → Vnos → Predlogi besed, privzeto izklopljeno). |
| `public/tipkovnica-data.js` (podatki) | 513 | Evklidova tipkovnica: podatki in čista pravila brez DOM (razporeditve po jeziku, različice črk, |
| `public/tipkovnica-glide-sl.js` (podatki) | 1064 | Ustvari: node scripts/glide-besede.js (iz content/**/*.md; ne urejaj ročno). Slovenske besede za drsenje po črkah, |
| `public/tipkovnica-lena.js` | 60 | Evklidova tipkovnica (tipkovnica.js s podatki, ~45 KB stisnjeno) ni del prvega izrisa Učne poti |
| `public/tipkovnica-nastavitve.js` | 16 | Nastavitve Evklidove tipkovnice v napravi ({ mode, words, buzz, glide }); tipkovnica-data.js jih izvozi naprej. |
| `public/tipkovnica-strani.js` | 5 | Evklidova tipkovnica tudi na straneh zunaj aplikacije (plačilo, šole, starši, učitelji): j, 1. 11. |
| `public/tipkovnica.js` | 1804 | Evklidova tipkovnica: ena tipkovnica na zaslonu za vso aplikacijo (docs/oblikovanje.md »Evklidova tipkovnica»). |
| `public/tisk-v-chromu.js` | 14 | Strani za tisk, ki jih aplikacija odpre v privzetem brskalniku telefona (navadno Chrome; mobile/src/app/web.tsx), |
| `public/ucbenik-priprava.js` | 95 | Učbenik za tiskanje (server/vsebina/textbook-print.js): pregrada »Pripravljam učbenik …« z napredkom, med tem ko se stran |
| `public/ucbenik-ravni.js` | 17 | Učbenik, filtri predmet / raven (j 2026-11-14): vrstica predmetov pokaže le predmete, ki imajo učbenik na ravni |
| `public/ucbenik-tisk.js` | 35 | Učbenik za tiskanje (server/vsebina/textbook-print.js): gumb »Shrani kot PDF« in samodejni tisk (#natisni). |
| `public/uci-se.js` | 459 | Uči se (j, 4. 11. 2026): en gumb v zgornji in spodnji vrstici, v njem trije zavihki Učbenik / Laboratorij / 3D svet. |
| `public/ucitelj.js` | 454 | Stran za učitelje (ucitelj.html): šola, razredi, razredne naloge, pregled razreda, licenca. |
| `public/urnik-kartica.js` | 113 | Kartica »Danes imaš …« na Učni poti (ponovitev pred uro, opomnik pred testom) in stanje urnika, ki ga berejo Učna pot, |
| `public/usage-meter.js` | 225 | Števec porabe AI v zgornji vrstici: vidi ga samo skrbnik (strežnik vrne porabo le na |
| `public/uvodni-ogled.js` | 112 | Uvodni ogled (iz public/app.js; naloži se šele, ko se ogled začne). app.js odloči, kdaj (maybeTour, »Ponovi uvodni ogled«). |
| `public/v-aplikaciji.js` | 19 | Javne strani brez theme.js (Za starše, Za šole, Zasebnost; videz po napravi): v aplikaciji za Android/iOS enako kot |
| `public/vabilo.js` | 150 | Stran /vabilo (j 2026-11-15, 4. korak načrta pilota): koda iz povezave (?koda=…) ali vpisana, preverjanje |
| `public/vadnica.js` | 1500 | Vadnica (tema, naloge, serije, preizkus predznanja), tekmovanja, NPZ in matura ter pretekle pole: iz public/app.js |
| `public/vir.js` | 36 | Od kod je učenec prišel (server/pilot/rast.js): oznaka iz povezave se shrani ob prvem obisku in gre zraven, |
| `public/vnos-formul.js` | 327 | Formule, ki jih učenec napiše v klepetu s tipkami Evklidove tipkovnice (j, 4. 11.: »ulomke, integrale, |
| `public/vodic.js` | 24 | Vodič po aplikaciji: kratek opis vsakega dela (Nastavitve → Pomoč na spletu, Jaz → Vodič v aplikaciji). |
| `public/vodoravna-tabela.js` | 81 | Vodoravna tabela: oznaka v prvem stolpcu, ena vrstica vrednosti in vsaj 6 stolpcev (relativne atomske mase, |
| `public/vrstice.js` | 263 | Vrstice zavihkov in načinov, ki jih učenec preuredi s potegom (docs/oblikovanje.md, »Premična okna«). |
| `public/vrzeli.js` | 80 | »Kaj še ne znam« (P1-8, 2. del; načrt treh prioritet, j 25. 11. 2026: na vrhu Napredka). Šibke teme iz vseh virov |
| `public/xp-fx.js` | 234 | Občutek dosežka ob XP: števec v zgornji vrstici steče do novega zneska, zvezdice odletijo k njemu, |
| `public/xp-levels.js` | 40 | Ravni, dnevni cilj in mejniki XP. Skupno strežniku (server/napredek/progress.js, settings.js) in odjemalcu (public/xp-fx.js). |
| `public/zacetek.js` | 934 | Zagon na zadnjem zaslonu in hiter zagon s posnetkom (j 2026-11-10). Navaden skript v <head>, pred prvim izrisom. |
| `public/zacetna.js` | 410 | Začetna stran (Učna pot) po stopnji (j 2026-11-01, načrt »Delitev na OŠ, SŠ in faks«): isti videz in iste |
| `public/zagon.js` | 73 | Zagon strani: najprej prevodi, nato moduli strani (v vrstnem redu iz data-moduli). |
| `public/zasloni-vnaprej.js` | 27 | Prenos zaslonov, ki jih prijavljen učenec najverjetneje odpre takoj po Učni poti (tema in vadnica, Račun, Kartice, |
| `public/zbirke-view.js` | 374 | Pogled »Zbirke in nagradna pot« (public/zbirke.js): vitrina, nagradna pot (pass) s 30 stopnjami, tri zbirke |
| `public/zbirke.js` | 591 | Zbirke znanja in učni pass (j, 29. 10. 2026: dokument »Kozmetika in personalizacija v igrah Evklid«). |

## Skripte

| Datoteka | Vrstic | Kaj dela |
|---|---:|---|
| `scripts/bliznjice.js` | 35 | Windows: bližnjice s prejšnjimi imeni aplikacije (brand.json → legacy) na namizju in v samodejnem |
| `scripts/ci-stanje.mjs` | 133 | Stanje CI za PR ali commit v enem pogledu (j, 20. 12. 2026: izboljšave delovnega toka). |
| `scripts/dnevnik-dostopov.js` | 30 | Dnevnik dostopov (server/varnost/dnevnik-dostopov.js): prijave, izvozi, izbrisi, gesla, dejanja skrbnika in učiteljev. |
| `scripts/kljuc-podatkov.js` | 47 | Ključ za šifriranje osebnih podatkov v bazi (docs/varnost-podatkov.md). |
| `scripts/lean-aksiomi.mjs` | 70 | Na katerih aksiomih stoji vsak dokaz v lean/Evklid (docs/lean.md; pregled L1, 25. 11. 2026). Dovoljeni so samo |
| `scripts/lean-lekcije.mjs` | 834 | Lean dokazi lekcij (docs/lean.md, L2): vsaka datoteka lean/Evklid/Lekcije/**.lean ima v glavi |
| `scripts/lean-popis.mjs` | 269 | Popis matematičnih trditev v Evklidu in delež, ki je dokazan v Leanu (j, 10. 12. 2026: »Naj pokriva vse |
| `scripts/lean-prevod.mjs` | 337 | Meritev prevoda v Lean (PV-13, docs/preverjanje.md »Prevod v Lean«). Brez AI. |
| `scripts/nadzor.js` | 146 | Skupno za scripts/zagon.js (računalnik) in scripts/telefon.js (telefon prek povezave): |
| `scripts/najdi-sporocilo.js` | 98 | Ob neljubem dogodku (docs/krizni-nacrt.md): poišče sporočilo inštruktorja po kodi s posnetka zaslona |
| `scripts/namesti-sympy.cjs` | 40 | Namesti SymPy za preverjanje s kodo (server/cas.js) v mapo .pylib. Teče sam ob `npm install` / `npm ci` |
| `scripts/napredek.js` | 177 | Kratko poročilo o napredku lekcij in vaj (nalog) za j – samo štetje v repozitoriju, brez agentov. |
| `scripts/obnovi-kopijo.js` | 152 | Varnostne kopije baze (server/varnost/kopije.js). Poženi v Render → evklid → Shell ali v mapi aplikacije. |
| `scripts/obvestilo-zasebnost.js` | 79 | Enkratna e-pošta o spremembi politike zasebnosti (PRIVACY_VERSION) potrjenim naslovom obstoječih računov. |
| `scripts/pilot-naloge.js` | 21 | Pilot: povzetek nalog članov za jutranji pregled (brez imen in e-naslovov, brez API in stroškov). |
| `scripts/popravi-datum-rojstva.js` | 46 | Popravek datuma rojstva imetnika računa (samo skrbnik, ne samopostrežno): |
| `scripts/posnetki-naprave.cjs` | 376 | Posnetki in dimni test na več napravah za zunanji pregled (j, 25. 11. 2026, R3 v »Evklid – zunanji pregled«). |
| `scripts/posodobitev.js` | 350 | Samodejna posodobitev Evklida z GitHuba (veja main), brez git in brez dodatnih orodij. |
| `scripts/potrdi-racun.js` | 40 | Potrdi e-naslov računa brez e-pošte: node scripts/potrdi-racun.js ime@primer.si |
| `scripts/povzetek-povratnih.js` | 26 | Povzetek povratnih informacij testerjev (brez API, brez stroškov). |
| `scripts/pregled-popravkov.js` | 100 | Pregled žive kontrole odgovorov (server/live-check.js; j 2026-11-04 »nadaljuj kontrolo«): koliko popravkov, |
| `scripts/preimenuj.js` | 132 | Preimenuje aplikacijo: node scripts/preimenuj.js <Ime> [--slug ime] [--env IME] [--znak Ime,] [--domena ime.app] [--suho] |
| `scripts/premakni.mjs` | 468 | Premik datotek v nove mape s popravkom vseh poti (j 9. 12. 2026: »razdelitev kode po mapah za lažji pregled in |
| `scripts/preveri-aplikacijo.cjs` | 2647 | Dimni test celotne aplikacije v pravem brskalniku: ali vsak del deluje od začetka do konca. |
| `scripts/pristajalna-noscript.js` | 63 | Pristajalna stran brez JavaScripta (pregled »kupca« 16. 11. 2026): kdor prebere surovi HTML strani https://evklid.app/ |
| `scripts/razdeli-teste.mjs` | 109 | Razdelitev npm test na dele CI po izmerjenem trajanju (j 1. 12. 2026: »skrajšaj čas testov pred objavo za vsaj 75 %«). |
| `scripts/render-objava.js` | 269 | Kdaj objaviti novo različico na Renderju (j, 2026-10-30: »optimiziraj samodejne posodobitve«). |
| `scripts/revizija-stanje.mjs` | 372 | K-01 in K-02 (načrt dviga kakovosti po reviziji): primerja register revizije (docs/revizija/register.md v veji |
| `scripts/spomin.mjs` | 189 | Trajni projektni spomin (j, 30. 12. 2026): odločitve, delovni zapisi niti in samodejni pregledi. Navodila za uporabo: |
| `scripts/straza.mjs` | 172 | Straža: preveri, ali živo spletišče deluje. Samo branje (GET), brez prijave, brez računov, brez klicev AI. |
| `scripts/telefon.js` | 395 | Odpre Evklid na telefonu: zažene strežnik (z računi prijava v račun, sicer skupno geslo) in odpre povezavo z interneta. |
| `scripts/vaja-obnove.mjs` | 420 | Vaja obnove baze na sveži namestitvi (j 2026-11-15, priprava na zaprt pilot; zapis v docs/obnova.md). |
| `scripts/wiki-splet.mjs` | 425 | Wiki za razvoj kot ena spletna stran (j 20. 12. 2026: »naredi ga še za iPad«). Iste strani kot trezor Obsidian |
| `scripts/wiki.mjs` | 273 | Samodejne strani wikija za razvoj (docs/wiki/samodejno/, j 20. 12. 2026: »wiki za Evklid v Obsidianu«). |
| `scripts/zaganjalnik.js` | 35 | Zažene scripts/zagon.js ali scripts/telefon.js in ga zažene znova, ko se ta posodobi |
| `scripts/zagon.js` | 43 | Evklid na tem računalniku: zažene strežnik, ga drži prižganega in ga |
| `scripts/zemljevid-kode.mjs` | 105 | Zemljevid kode za človeka (zunanji pregled 18. 11. 2026, točki 41 in 42 načrta izboljšav): za vsako datoteko v |
