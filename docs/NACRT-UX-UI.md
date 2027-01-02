# Evklid – načrt optimizacije UX/UI (2. faza)

Stanje: 25. 11. 2026. Referenčni commit zunanjega pregleda: `fe998f2`. Ta načrt je pripravljen na `main` `2ad0e44`, dimni test pa je tekel na veji PR 0 (#1079, `5a37a89`).
Načrt zamenja izgubljeni `NACRT-UX-UI.md` iz paketa za ChatGPT, ki v repozitoriju ni bil shranjen. Nove ugotovitve so oštevilčene od UX-100 naprej, da se ne pomešajo z oznakami zunanjega poročila (UX-001 do UX-099).

## 1. Izhodišče

Ocene zunanjega pregleda (ChatGPT) so predhodne strokovne presoje. Niso rezultati popolnega interaktivnega testiranja.

| Naprava | Ocena | Cilj (razvojni, ni zahtevan) |
|---|---|---|
| Računalnik | 8,8 | ≥ 9,5 |
| iPad ležeče | 8,3 | ≥ 9,5 |
| iPad pokončno | 8,0 | ≥ 9,3 |
| Telefon pokončno | 8,0 | ≥ 9,3 |
| Telefon ležeče | 6,8 | ≥ 9,0 |

Dodatni dimni testi pred tem načrtom so dali 240 posnetkov in 13 težav. Po napravah: telefon pokončno 0, telefon ležeče 10, iPad pokončno 2 in iPad ležeče 1 težava. Vir so lokalni zagoni avtorja #1079 pred zunanjim pregledom. Ti rezultati niso shranjeni v repozitoriju.

Od številčnih ocen so pomembnejši:
- zanesljivo opravljanje učnih nalog;
- da se uporabnikov vnos nikoli ne izgubi;
- da ni potrjenih pomembnih prekrivanj;
- da ni novih regresij;
- dostopnost in pravilen matematični zapis (KaTeX);
- da se zmogljivost, varnost in pedagoška vrednost ohranijo.

## 2. Ponovno preverjeno 25. 11. 2026

Ukaz: `node scripts/posnetki-naprave.cjs --naprave tel-390 --teme temna`. Na 2 jedrih traja zagon 4–7 min (telefon ~4, računalnik ~7).

- **Telefon 390 × 844 pokončno:** 61 posnetkov, 2 težavi.
- **Telefon 844 × 390 ležeče:** 58 posnetkov, 10 težav. Imajo 4 skupne vzroke (UX-100 do UX-103).
- **axe-core:** vsak zagon ima 9 pravil, v obeh zagonih skupaj pa se ponovi vseh 10 pravil iz zunanjega pregleda.
- Pokončno sta zdaj 2 težavi namesto 0. Najdeta jih nova preverjanja v #1079 (UX-103 fokus, UX-104 prijava napake), ne nova napaka v aplikaciji.
- Številke so iz zagona na `5a37a89`. Po zadnjih spremembah skript v #1079 jih je treba znova izmeriti v GitHub Actions.

Odpravljenega še ni nič. Commita na `main` po `fe998f2` (#1076, #1068) se UX-ugotovitev ne dotikata.

## 2a. Stanje 1. 12. 2026 (seja UI/UX)

Od 1. 12. 2026 ima UI/UX eno sejo (`CLAUDE.md`). Združeno od priprave načrta:
- **PR 1** #1127: plasti `--z-*`, `data-ne-prekrij`, mehurček in obvestilo ne prekrijeta kontrolnikov (UX-022, UX-023, UX-101, UX-104, UX-105).
- **PR 2** #1128: ležeč telefon, stanje ob obratu, Evklidova tipkovnica ob strani (UX-100 klepet, UX-101, UX-102, UX-106 postavitev).
- **PR 3** večinoma #1163 (K-11): axe 19/20 glavnih zaslonov, ostanki spodaj. #1196: klikljive črke v formulah ≥ 24 px.

Dimni test `--naprave tel-390,ipad-820 --teme temna` na `cfc2239`: **5 težav**, po popravkih te seje **0**.
- **UX-103 potrjena napaka, ne lažni alarm:** `.form input:focus { outline: none }` skrije obrobo, `.goal-date input[type=date]` v `ui.css` pa vrne sivi rob, zato fokus datuma v uvodu ni bil viden. Popravek: `ui.css` (rob in obroba v barvi `--accent`).
- **UX-108 (nova, P2):** ležeč telefon, pasici »Preizkusni način« in »Testna različica« z dolgim besedilom sta vzeli 130 px od 390 px; uvodu je ostalo 201 px. Popravek: `touch.css`, pasici v eni vrstici kot pokončno (uvod ima zdaj 263 px).
- **Nastavitve ležeče 5,0 zaslona (meja 3,5):** merilo je bilo zasnovano za pokončno lego. Preverjanje zdaj šteje v višinah pokončnega zaslona (ležeče 2,3).
  To je sprememba merila, ne zaslona: ležeče je vidni del pogleda le ~186 px, zato so nastavitve še vedno ~11 vidnih višin. Odprto kot UX-114.

Odločitve j 1. 12. 2026 (kartica po reviziji poti člana pilota, predlogih slogov in navigacije):
- **Revizija poti člana pilota** (6 segmentov: vstop in račun, začetek in preizkus, naloga, Matura, Inštruktor, odzivi; vsaka najdba neodvisno preverjena v brskalniku): 66 ugotovitev, 1 ovržena. UI/UX: UX-118 do UX-168 spodaj. Kalkulator in drugi lastniki: AUDIT-134 do AUDIT-143 v `docs/revizija/register.md` (P1: 134 ulomek s tipko a/b, 135 novo geslo pred potrditvijo, 136 neoddan odgovor poskusnega izpita).
- **Preizkus znanja (UX-118, P1):** dokler prvi preizkus ni oddan, je na vrhu Učne poti kartica »Preizkus znanja« z »Začni preizkus« ali »Nadaljuj · n od 12«; dotik ob listu in Nazaj obvestila ne zapreta za vedno; trening ostane dosegljiv.
- **Navigacija pred pilotom** (vsaka sprememba svoj PR na kartici j): »Test sklopa« (UX-112), zavihek Matura na računalniku (UX-111), spodnja vrstica ostane na preglednih zaslonih (UX-169), Uči se se odpre na Učbeniku (UX-170).
- **Predlog navigacije** »Danes z orodji ob nalogi« (platno https://claude.ai/artifact/Lo2tUfBmSMytSPTcgL56nq#page-navigacija): po pilotu pet mest Danes · Teme · Inštruktor · Matura · Jaz, vrstica orodij nad tipkovnico v nalogi, eno pravilo za Nazaj; 10 pogostih opravil na telefonu 25 dotikov in 17 potegov → 17 dotikov. Končno stanje po pilotu še ni odločeno.
- **Slog:** po pilotnih popravkih nov izbirni slog »Karo« (na kartici še pod imenom »Zvezek«, preimenovan po odločitvi j istega dne) z dodatki (zelena kljukica, ožji rob, formule iz Igrišča, merilnik napredka in temni način iz Vektorja); privzeti ostane Čist. Predlogi: https://claude.ai/artifact/Lo2tUfBmSMytSPTcgL56nq
- **Zvezek** (j, 1. 12.): ločen del Evklida za pisanje s pisalom, v slogu aplikacij za zapiske, z vgrajenimi Evklidovimi zmožnostmi. Načelo: kar narišeš ali napišeš in Evklid zna, začne delovati in ostane živo tudi ob ponovnem odprtju.
  - Primeri: graf iz napisane formule na narisanih oseh, poravnava na karo, ravnilo, živ kalkulator na strani, tipka, ki jo nariše uporabnik (npr. ⁷√).
  - Evklid bere zapis samo na zahtevo. Pisanje je na napravah na dotik, ogled povsod. Strani so na strežniku šifrirane, z mejo strani na profil.
  - 1. različica je od 2. 12. 2026 na `main` (#1280), skrita: vidna samo e-naslovom v `EVKLID_ZVEZEK_EMAILS` (Render; j: »Združi, viden samo meni«). Na računalniku z miško je samo za branje (`public/zvezek/zvezek.js`). Naslednja različica (laso, žive tipke) ni pred pilotom. O ceni odloči j.
  - Table so na strani »Zvezek s pisalom« istega platna (https://claude.ai/artifact/Lo2tUfBmSMytSPTcgL56nq#page-zvezek).
- **Po pilotu** (j, 8. 12., kartica v koordinacijski niti profila B; od 11. 12., ne prej): manjša prenova iz treh neodvisnih pregledov kataloga UI/UX, vsaka točka svoj PR in svoja kartica j.
  1. Nazaj in napake: eno pravilo za Nazaj (klepet in lekcija iz naloge se vrneta na isto nalogo z istim vnosom; UX-121, UX-128), pot nazaj iz Priprave na test (UX-125), odzivi ob napakah (časovna meja, »Poskusi znova«, nalaganje, vnos ostane; UX-130 do UX-134).
  2. Poti v Zvezek iz Učbenika, Vadnice in Skenerja (zdaj samo Jaz); Zvezek ponudi pravkar brano lekcijo; tok razlaga → Zvezek → preverjanje → vaja (zdaj ~24 dotikov na telefonu).
  3. En števec »Danes ponovi: N« namesto »Ponavljanje« in »Kartice«; načini učenja višje na Učni poti. Razmiki ponavljanja (`server/progress.js`, `server/flashcards.js`) so učna logika: kartica j.
  4. Tablica ležeče: kalkulator iz naloge ob nalogi (s sejo kalkulatorja); povezava za preskok (13 postankov Tab na računalniku); zavihki tipkovnice ≥ 44 px (UX-158); besedilo pri 200 %; gumb »Piši« brez imena (AUDIT-174, seja kalkulatorja).
  5. Vzorčna naloga brez računa (j, 12. 12., kartica v koordinacijski niti profila B; po prvem tednu pilota, ne prej): novinec na naslovnici reši vzorčno nalogo brez računa; ko inštruktor (AI) ni dosegljiv, se ponudi vaja iz iste teme, že vpisani postopek ostane. Iz neodvisne ocene 12. 12. Načrt in PR na kartici j.
- **Veje:** seja UI/UX sme vzporedne PR-je odpirati z dodatnih vej (`-2`, `-3` …); nov videz ali funkcija na kartici j, majhna napaka videza brez nje (od 2. 1. 2027, [Koordinacija](koordinacija.md) §4).

Odprto:
- PR 3 ostanek: gumbi z izbiro odgovora, ki so samo formula (Vadba za izpit), nimajo imena (`button-name`); potreben je izgovor formul v slovenščini.
- PR 4 iPad: j 10. 12. 2026 na kartici »Kot računalnik«: ležeča tablica na dotik (višja od 600 px) ima zgornje zavihke (44 px) in plavajoča okna kot računalnik; pokončno in ležeč telefon ostaneta pri spodnji vrstici (nit »Izboljšaj Evklid na telefonu in tablici«).
- PR 6 videz, PR 7 končna validacija na vseh 8 napravah v obeh temah.

## 3. Register ugotovitev

Stolpec P je prioriteta: P1 = blokira opravilo ali izgubi vnos, P2 = moti ali je nedostopno, P3 = videz.

| ID | P | Področje | Opis | Dokaz | Reprodukcija | Popravek (PR) | Kriterij sprejema |
|---|---|---|---|---|---|---|---|
| UX-022 | P1, rešeno, preverjeno 23. 12. (0 zadetkov na posnetkih naprav) | Prekrivanje | Mehurček inštruktorja prekrije iskanje učbenika | Zunanji pregled. V zagonu tel-390 temna se ni ponovilo; preveriti na iPadu | Učbenik na telefonu ali iPadu, mehurček desno | Skupna pravila umeščanja (PR 1) | 0 zadetkov »mehurček prekriva« na 26 zagonih |
| UX-023 | P1, rešeno, preverjeno 23. 12. (iPad 1180 × 820 in 820 × 1180, Zbirke → PSE: mehurčka ni) | Prekrivanje | Mehurček prekrije izbiro teme in PSE na iPadu | Zunanji pregled. V tel-390 je `[data-tab=pse]` samo opozorilo axe o kontrastu | iPad ležeče, Zbirke → PSE | PR 1 | kot UX-022 |
| UX-100 | P2, rešeno, preverjeno v kodi 23. 12. | Ležeči telefon | Mali navpični drsniki ▲▼ (6×, 3 elementi) | `div.messages`, `div.sc-history`, `main.view.narrow` | 844 × 390, klepet, kalkulator, naloga | PR 2. `sc-history` je kalkulator, zato gre v register AUDIT | Dimni test: 0 opozoril »mali navpični drsnik« |
| UX-101 | rešeno | Ležeči telefon | Stran je za 18–40 px višja od zaslona, zato drsi stran in ne pogled | `klepet-prijava-tel`, `klepet-funkcija-tel` | 844 × 390, klepet z odprtim vnosom | PR 2: višina pogleda (`dvh`, `visualViewport`, varna območja) (rešeno: dimni test 7. 12. (844 × 390): 0 opozoril »cela stran je višja«) | 0 opozoril »cela stran je višja« |
| UX-102 | rešeno, preverjeno v kodi 23. 12. | Ležeči telefon | Klik `[view-chat]` ne uspe v 5 s. Na posnetku je klepet že odprt, zato je to lahko napaka testa | korak `tel-klepet` | 844 × 390, spodnja vrstica | PR 2 | korak uspe; vsi gumbi menija so vidni in klikljivi |
| UX-103 | rešeno 1. 12. | Fokus | Fokus na datumskem polju ni viden. Potrjena napaka (§2a), ne lažni alarm | `input#onb-goal-date`, obe legi | Tab skozi uvodni ogled | PR 3 | Tipkovnica: 0 težav |
| UX-104 | rešeno | Prekrivanje | Mehurček prekrije polje »Kaj je narobe…« pri prijavi napake | `lekcija-prijava-tel`, 390 pokončno | Lekcija → prijavi napako | PR 1 (rešeno: dimni test 7. 12.: mehurček ob okviru, ne na polju) | kot UX-022 |
| UX-105 | P2, rešeno, preverjeno v kodi 23. 12. | Prekrivanje | Obvestila in plavajoči elementi prekrijejo odgovore, lekcije in simulacije | Zunanji pregled | Obvestilo med lekcijo ali simulacijo | PR 1 | Nov test prekrivanja: obvestilo ne prekrije nobenega kontrolnika |
| UX-106 | rešeno | Ležeči telefon, vnos | Tipkovnica za vnos (123/ABC/f(x)) zasede ves zaslon 844 × 390, besedila naloge se ne vidi | `tel-390-lezece-temna/024-tel-naloga.png` | Naloga, odpri vnos | `vnos-formul.js` je kalkulator, zato gre v register AUDIT; postavitev okoli tipkovnice reši PR 2 (rešeno: dimni test 7. 12. (844 × 390): tipkovnica ob strani, naloga vidna) | Naloga in vnos sta hkrati vidna |
| UX-107 | P2, rešeno, preverjeno 23. 12. (390 × 844: »Cilji« so cel nad koraki; plavajoči krogi nad besedilom so namerni, konec koraka se odpelje nadnje) | Prekrivanje | Števec korakov »1/11« prekrije besedilo »Cilji: …« | `tel-390-pokoncno-temna/036-lekcija-prijava-tel.png` | Lekcija po korakih, 390 pokončno | Najprej preveriti #1050 (profil A), sicer PR 1 | Števec ne prekrije besedila |
| UX-108 | rešeno | Ležeči telefon | Pasici z dolgim besedilom vzameta 130 px od 390 px | dimni test 1. 12. | 844 × 390, uvod | ta seja, `touch.css` | Pasica v eni vrstici |
| UX-109 | rešeno | Račun | Zaslon »Ustvari profil« se po registraciji odpre na sredini (drsi `#view-auth`, ne okno); »Za koga je profil?« ni viden | pregled pilota 1. 12. | EVKLID_ACCOUNTS=1, nov račun | ta seja, `account.js` `naVrh()` (rešeno: #1243) | `test/profil-na-vrhu.test.js` (telefon, iPad, 1440) |
| UX-110 | rešeno, preverjeno 23. 12. (tipkovnica ima svoj »Preveri« in vrstico »Namig«, 360 × 740) | Telefon pokončno, vnos | Evklidova tipkovnica dvigne polje na sredino, besedilo naloge zdrsne pod glavo. Po preverbi #1243: sledenje se po »Preveri« ustavi in pogleda nikoli ne vleče navzgor; kartica, ki gre ravno še na zaslon, je cela nad tipkovnico (rob do 8 px); daljša gre na vrh. Ostanek (revizija 1. 12.): pri kartici, ki je dosti višja od prostora, ostane gumb pod poljem pod tipkovnico (naloga-3: 360 × 740 v 17 od 23 tem), rešitev je vrstica dejanj nad tipkami (predlog navigacije D3); pri 320 × 640 ostane prva vrstica pod glavo (odzivi-13, dodatek seje kalkulatorja za dolgo nalogo) | pregled pilota 1. 12., preverba #1243 | Vadnica, prva naloga, 390 × 844, iPad | ta seja, `tipkovnica.js` `pokaziNalogo()`, `slediNalogi()` | `test/tipkovnica-naloga.test.js` (11 primerov) |
| UX-111 | rešeno | Navigacija | Na računalniku ni zavihka Matura (je Tekmovanja), čeprav je cilj matura | pregled pilota 1. 12. | 1440, cilj matura | ta seja, veja `-5` (rešeno: #1285) | Pri cilju matura je na računalniku zavihek Matura, Tekmovanja so pod Jaz, kot na telefonu |
| UX-112 | P2, rešeno, preverjeno v kodi 23. 12. (»Test sklopa«; »izpiti« po pilotu) | Besedila | Trije podobni »testi«: Test predznanja, Preizkus znanja, Preskoči s preizkusom znanja. Na strani Matura še štirje podobni »izpiti« z različnimi imeni (revizija matura-11) | pregled pilota 1. 12. | Učna pot, Matura | ta seja, veja `-4` (»Test sklopa«, j 1. 12.); »izpiti« po pilotu | »Preizkus znanja« pomeni samo pilotni preizkus; en izraz za en pojem |
| UX-113 | P3, rešeno, preverjeno v kodi 23. 12. (števec in /api/usage le za skrbnika) | Glava | Učencu je prikazan strošek »0,00 €« | pregled pilota 1. 12. | glava, profil učenca | – | Strošek vidi samo skrbnik |
| UX-114 | rešeno (PR C) | Ležeči telefon | Nastavitve so ležeče ~11 vidnih višin (pogled ~186 px pod glavo in pasicami); merilo dimnega testa šteje v pokončnih zaslonih | pregled profila B 1. 12. | 844 × 390, Nastavitve | – | Glava in pasice ležeče nižje ali Nastavitve v dveh stolpcih |
| UX-115 | rešeno (PR D) | Račun, pilot | Obvestilo »Koda vabila je shranjena …« 4 s prekrije vprašanje »Za koga je profil?« (zaslon je zdaj na vrhu) | pregled profila B 1. 12. | 360 × 740, vabilo → registracija | – | Obvestilo ne prekrije prvega kontrolnika |
| UX-116 | rešeno 23. 12. (PR F): nov namig se pomakne v vidni del nad tipkovnico | Ležeči telefon | Razkriti namigi segajo pod tipkovnico ob strani | pregled profila B 1. 12. | 844 × 390, naloga, Namig | – | Namig levo od tipkovnice |
| UX-117 | P2, rešeno 23. 12. (PR D in PR I, j 23. 12. »Prevod ob slovenskem«) | Jeziki | Zaslon »Ustvari profil« je v drugih jezikih večinoma slovenski (nizi v `childForm` brez ključev) | pregled profila B 1. 12. | en, de, hr, it, hu | – | Ključi v živih jezikih; pod slovenskim soglasjem prevod za razumevanje, shrani se slovensko (`public/soglasje-profila.js`). Test: `test/accounts/soglasje-prevod.test.js` |
| UX-118 | rešeno | Pilot, Učna pot | Prvi preizkus po zaprtju obvestila ni več nikjer na Učni poti | revizija pilota 1. 12. (zacetek-1, potrjeno) | telefon 390×844 pokončno, telefon 360×740, telefon ležeče 844×390, iPad 820×1180 | ta seja, veja `-2` (j 1. 12.: kartica na vrhu Učne poti) (rešeno: #1282) | Dokler velja quizFirst(st), naj Učna pot nad kartico Danes kaže kartico »Preizkus znanja (12 nalog)« z gumbom »Začni« ali »Nadaljuj (Naloga N od 12)«. POST /pilot/seen naj gre samo ob »Začni preizkus«. |
| UX-119 | rešeno | Račun, Jaz | Po ponovni prijavi vrstice v zavihku Jaz odprejo okrnjen obrazec »Nov račun« | revizija pilota 1. 12. (racun-1, potrjeno) | tel-390 (390×844), ipad-820 (820×1180), pc-1440 (1440×900) | ta seja, veja `-3` (rešeno: #1283) | V public/account.js naj bindLinks() išče samo znotraj #view-auth (ali naj bo en delegiran poslušalec na #view-auth). goAuth in renderAuthMode naj sprejmeta le login, register in forgot, drugače naj ne naredita nič. |
| UX-120 | rešeno | Inštruktor, tipkovnica | Klepet iz mehurčka: Evklidova tipkovnica prekrije polje in »Pošlji« | revizija pilota 1. 12. (instruktor-1, potrjeno) | tel-390, tel-360, ipad-820, pc-1440, tel-390 temna | ta seja, veja `-3` (rešeno: #1283) | V tipkovnica.css razširi pravilo »body.tk-open :is(.graph-overlay, .overlay, .corner-board) { bottom: … }« še na .okno-sheet in .okno: bottom calc(var(--tk-h) + var(--tk-vv)), višina največ 100dvh − --tk-h. |
| UX-121 | rešeno (PR A, 22. 12.) | Navigacija, Nazaj | Tipka Nazaj iz klepeta, odprtega iz naloge ali teme, vodi na Učno pot, naloga je izgubljena | revizija pilota 1. 12. (instruktor-2, potrjeno) | tel-390 | – (predlog navigacije D2, odloči j) | V vadnica.js (#fb-help in learnWithTutor) nastavi state.chatReturn (view »topic«, conv), kot to naredi askTutorFrom, da Nazaj vrne na isto nalogo. Druga možnost: backStep() za klepet uporabi prevView, ko je ta »topic«. |
| UX-122 | P2, rešeno 23. 12. (zastoj PR B; privzeta hitrost po j PR G) | Inštruktor | Odgovor se privzeto izpisuje zelo počasi, po formuli izpis 15 s miruje | revizija pilota 1. 12. (instruktor-3, potrjeno) | tel-390 | – | V pace.js za odrasle (ali privzeto) nastavi »srednje« ali »hitro«, zamik za formulo pa računaj po izrisani dolžini (največ ~1 s na formulo). j 23. 12.: srednja šola in faks »Srednje«, osnovna »Počasi«, lastna izbira ostane (`hitrostIzpisa` v pace.js) |
| UX-123 | rešeno | Navigacija, Nazaj | Tipka Nazaj ne zapre lista Inštruktorja, ampak ponudi izhod iz aplikacije | revizija pilota 1. 12. (instruktor-4, potrjeno) | tel-390 | ta seja, veja `-3` (rešeno: #1283) | Ob odprtju lista naj okna.js prek onOverlay doda zapis v zgodovino, backStep() pa naj najprej zapre list oz. premično okno klepeta. V listu skrij #chat-back ali naj ta zapre list. |
| UX-124 | rešeno (PR B) | Ležeči telefon, Inštruktor | Ležeč telefon: v klepetu iz mehurčka je za sporočila le 48 px | revizija pilota 1. 12. (instruktor-6, potrjeno) | tel-lez | – | Na nizkem zaslonu (max-height 500 px) naj mehurček odpre klepet čez cel zaslon ali kot glavni pogled. Seznam pogovorov v listu naj bo skrit za ☰ kot v ležečem klepetu (@container okno). |
| UX-125 | rešeno (PR A, 22. 12.) | Priprava na test | Priprava na test: prvi korak in začetni zaslon nimata poti nazaj | revizija pilota 1. 12. (matura-4, potrjeno) | telefon 390×844, telefon ležeče 844×390, iPad 820×1180 | – | V priprava.js naj glava dobi puščico Nazaj tudi na koraku 1 in v izrisiDomov (D.showView na backTo ali »path«). Druga možnost: priprava.css naj skrije #back-to-path samo, kadar ima glava [data-pr-nazaj]. |
| UX-126 | rešeno (PR A, 22. 12.) | Naloga, namigi | Namigi v lestvici so na telefonu odrezani na desni | revizija pilota 1. 12. (naloga-2, potrjeno) | telefon 390×844 (svetla in temna tema), telefon 360×740 | – | V style.css dodaj .hint-box { grid-template-columns: minmax(0, 1fr) } in .fb > span, .fb > div { min-width: 0 }. Široka formula tako drsi v svojem .formula-body (overflow-x: auto že ima) ali jo zloži sirina.js. |
| UX-127 | rešeno (PR A, 22. 12.) | Naloga, Poskusi znova | »Poskusi znova« izbriše namig in ne odpre tipkovnice | revizija pilota 1. 12. (naloga-4, potrjeno) | telefon 390×844, telefon ležeče 844×390, iPad 820×1180, iPad 1180×820 | – | V vadnica.js naj »Poskusi znova« odstrani le sporočilo in gumbe, namig in razlaga napake pa ostaneta (npr. prestavi ju v #hint-box). |
| UX-128 | rešeno (PR A, 22. 12.) | Navigacija, lekcija | Iz lekcije ni poti nazaj na nalogo | revizija pilota 1. 12. (naloga-5, delno) | telefon 390×844 (enako na drugih napravah na dotik) | – (predlog navigacije D2, odloči j) | Kot pri lessonFromLab naj si lekcija, odprta z #t-lesson, #pt-lesson ali #side-lesson, zapomni temo. Nazaj in gumb v glavi (»← Verjetnost«) naj vrneta na stran teme na isto mesto naloge. |
| UX-129 | rešeno (PR A, 22. 12.) | Tema, test predznanja | Test predznanja je skrit pod razlago, »Vadi naloge« ga preskoči | revizija pilota 1. 12. (naloga-7, potrjeno) | telefon 390×844, telefon 360×740 | – | Pri novi temi naj se pogled po »Vadi« pomakne na test predznanja, ali pa naj bo test takoj pod glavo teme, nad razlago. »Vadi naloge« med odprtim testom naj test začne ali vpraša, ne pa ga tiho opusti. |
| UX-130 | rešeno (PR A, 22. 12.) | Naloga, napaka | Napaka pri preverjanju odgovora je skrita pod Evklidovo tipkovnico | revizija pilota 1. 12. (odzivi-1, potrjeno) | tel-360 (360×740), tel-390 (390×844) | – | V checkTask (public/vadnica.js, catch ~589–600) ob napaki naredi isto kot ob izidu (~664–672): zapri ploščo/tipkovnico ali pokliči fb.scrollIntoView({block: 'nearest'}). |
| UX-131 | rešeno (AUDIT-197) | Naloga, odgovor | Vpisan odgovor se izgubi, če preverjanje ne uspe in član osveži stran | revizija pilota 1. 12. (odzivi-2, potrjeno) | tel-390 (390×844) | – | V submit() (public/vadnica.js ~313–323) briši osnutek samo, ko je strežnik odgovor sprejel (checkTask naj vrne npr. {ok, finished}); ob napaki ga pusti v sessionStorage. |
| UX-132 | rešeno (PR A naloga 30 s, PR B klepet 60 s) | Odzivi, čakanje | Ko strežnik ne odgovori, »Preverjam … še malo« in »Pripravljam razlago …« ostaneta v nedogled | revizija pilota 1. 12. (odzivi-3, potrjeno) | tel-390 (390×844) | – | Dodaj časovno mejo z AbortController (npr. 20 s za preverjanje, ~60 s do prvega bajta v klepetu); ob izteku pokaži »Evklid se ne odziva. Poskusi znova.« z omogočenim gumbom in vprašanje vrni v polje (restoreDraft). |
| UX-133 | rešeno (PR A, 22. 12.) | Odzivi, čakanje | Nalaganje naslednje naloge nima znaka čakanja | revizija pilota 1. 12. (odzivi-4, potrjeno) | tel-390 (390×844) | – | V nextPractice (public/vadnica.js ~148–175) takoj onemogoči tapnjeni gumb in mu daj aria-busy z napisom »Nalagam nalogo …« (ali okostje kartice v #practice); po časovni meji pokaži napako z gumbom za ponovni poskus (odzivi-5). |
| UX-134 | rešeno (PR A, 22. 12.) | Odzivi, napaka | Napaka pri nalaganju naloge ali Mature je slepa ulica | revizija pilota 1. 12. (odzivi-5, potrjeno) | tel-390 (390×844) | – | V catch nextPractice (~157–159) in loadExams (~892–894) izriši gumb »Poskusi znova«, ki pokliče isto funkcijo; pri nalogi pusti prejšnjo kartico in napako dodaj pod njo, namesto da zamenjaš celoten #practice. |
| UX-135 | rešeno (PR E) | Nastavitve | Nastavitve: izbrana sprememba se brez »Shrani« tiho izgubi | revizija pilota 1. 12. (odzivi-6, potrjeno) | tel-390 (390×844) | – | Vsaka sprememba se shrani takoj, brez gumba »Shrani« (public/nastavitve-samodejno.js); ob izpadu povezave počaka v napravi pri svojem profilu (tudi po osvežitvi) in se pošlje znova, zavrnjena se vrne na shranjeno vrednost |
| UX-136 | rešeno (PR D) | Dvojni dotik | Drugi dotik dvojnega dotika pade na naslednji zaslon (Ustvari račun, Ustvari profil) | revizija pilota 1. 12. (odzivi-7, potrjeno) | tel-390 (390×844), tel-360 (360×740) | – | Po menjavi zaslona v public/account.js (oddaja #auth-form ~810, #child-form ~1318, naVrh ~588) in prehodu na Učno pot ~500 ms prezri dotike na novem zaslonu (inert ali pointer-events: none na novem pogledu, ali zavrzi click, kater … |
| UX-137 | P2, rešeno 23. 12. (PR G) | Pilot, račun | Po registraciji z vabilom nič ne vodi k potrditvi e-naslova in preizkusu znanja, glavni gumb je »Vadi« | revizija pilota 1. 12. (racun-3, potrjeno) | tel-390, tel-360, tel-lezece (844×390), ipad-820, pc-1440 | – (j 23. 12.: »Dodaj korak«; `test/pilot/pilot-potrditev-korak.test.js`) | /api/account/status naj pove, da račun čaka na kodo vabila (npr. pilot_pending). Takemu članu naj public/account.js po »Ustvari profil« pokaže korak »Potrdi e-naslov, nato te čaka preizkus znanja«, ali pa naj public/zacetna.js to … |
| UX-138 | rešeno (gumb je zaseden že na main, zaščita pred dvojnim dotikom v PR D) | Račun | »Ustvari profil« ne pokaže, da dela; drugi tap odpre »Potrdi e-naslov« namesto Učne poti | revizija pilota 1. 12. (racun-5, potrjeno) | tel-390 | – | bindChildForm v public/account.js naj ob oddaji pokliče busy(f, true) in prezre ponovno oddajo, dokler je gumb zaseden; ob napaki naj pokliče busy(f, false), kot renderLogin. |
| UX-139 | rešeno (PR D) | Račun, novo geslo | Zaslon »Novo geslo« je slepa ulica, ko povezava poteče; brez »Pokaži geslo« in namiga o 8 znakih | revizija pilota 1. 12. (racun-6, potrjeno) | tel-390, tel-360, tel-lezece (844×390), ipad-820 | – | renderReset v public/account.js: dodaj vrstico povezav (»Pošlji novo povezavo« → goAuth('forgot') in »Prijava«), ob napaki 400 pa pokaži gumb za novo povezavo. |
| UX-140 | rešeno (PR D) | Račun, registracija | Registracija izgubi vpisano, ko član odpre »Kaj je Evklid?« in se vrne | revizija pilota 1. 12. (racun-9, potrjeno) | tel-390 | – | V public/account.js shranjuj osnutek obrazca za registracijo (brez gesla) v sessionStorage in ga obnovi v renderLogin('register'). Druga možnost: »Kaj je Evklid?« odpri brez ponovnega izrisa obrazca. |
| UX-141 | P2, rešeno, preverjeno v kodi 23. 12. | Pilot, preizkus | Po »Začni preizkus« navodilo »Reši jih sam« ni vidno | revizija pilota 1. 12. (zacetek-3, potrjeno) | telefon 390×844 pokončno, telefon 360×740, telefon ležeče 844×390 | ta seja, veja `-2` | Pomakni zaslon na vrh kartice #pn-quiz (block: start, scroll-margin-top = višina glave in pasic). Pravilo »brez pomoči« naj bo v eni kratki vrstici tik nad gumbom »Začni preizkus« in v uvodnem obvestilu. |
| UX-142 | rešeno (PR A, 22. 12.) | Učna pot, Danes | »Vadi« na kartici Danes ne pokaže naloge | revizija pilota 1. 12. (zacetek-4, potrjeno) | telefon 390×844 pokončno, telefon 360×740, telefon ležeče 844×390, iPad 820×1180 | – | Ko temo odpre »Vadi« (Danes, Matura), naj zaslon po izrisu testa predznanja pomakne #practice na vrh kot nextPractice(). Če je test predznanja že izrisan, naj »Vadi naloge« pomakne do njega in ne naloži nove naloge. |
| UX-143 | P2, rešeno, preverjeno v kodi 23. 12. | Pilot, preizkus, tipkovnica | Tipkovnica v preizkusu znanja ni nastavljena za račune | revizija pilota 1. 12. (zacetek-5, potrjeno) | telefon 390×844 pokončno, telefon 360×740, telefon ležeče 844×390, iPad 820×1180 | ta seja, veja `-2` | Po izrisu naloge v pilot-naloge.js kliči configureKeyboard(#pn-quiz-in, { math: true, layers: [num, abc, fx, sym], start: num, enter: check }). |
| UX-144 | P2, rešeno, preverjeno v kodi 23. 12. | Pilot, preizkus | Ponovno nalaganje sredi preizkusa odpre Učno pot | revizija pilota 1. 12. (zacetek-7, potrjeno) | telefon 390×844 pokončno (vzrok neodvisen od naprave) | ta seja, veja `-2` | startScreen() naj sprejme pogled »pilot«, ko je zapis tega profila, in ga odpre šele po loadPilot(). Učna pot naj ima tudi kartico »Nadaljuj preizkus« iz zacetek-1. |
| UX-145 | rešeno (PR B) | Inštruktor | Po osvežitvi strani je osnutek vprašanja v polju odrezan na eno vrstico | revizija pilota 1. 12. (instruktor-5, potrjeno) | tel-390, ipad-820 | – | V app.js naj autoGrow() ne meri, ko polje ni vidno (!input.offsetParent). Pokliči ga, ko se Inštruktor pokaže (initView ali zgodovinaVidna) ali iz ResizeObserverja na #input. |
| UX-146 | rešeno (PR B) | Inštruktor | Dolgo vprašanje: »Pošlji« zdrsne pod tipkovnico, v oknu »Tvoje sporočilo« ↵ ne pošlje | revizija pilota 1. 12. (instruktor-7, delno) | tel-390 | – | V autoGrow() računaj največjo višino od prostora nad Evklidovo tipkovnico (visualViewport − --tk-h). Polju .razpri-area v razpri.js nastavi tipkovnico z enter = pošlji (configureKeyboard) ali v okno dodaj gumb »Pošlji«. |
| UX-147 | P3, rešeno, preverjeno v kodi 23. 12. | Prekrivanje | Mehurček na Učni poti prekrije besedilo kartice »Danes« | revizija pilota 1. 12. (instruktor-8, potrjeno) | tel-390, tel-360, tel-390 temna | – | Kartici »Danes« (#xp-card .hero) dodaj data-ne-prekrij ali naj placeBubble() prednostno izbere mesto pod njo. |
| UX-148 | rešeno (PR C) | Matura, pola | »Shrani rezultat« brez ocene skoči na vrh pole brez pojasnila | revizija pilota 1. 12. (matura-10, potrjeno) | telefon 390×844 | – | V our-paper.js naj se rezultat shrani tudi brez ocenjenih delov (vsi 0), ali naj se ob gumbu pokaže »Najprej oceni vsaj en del« brez skoka na vrh. |
| UX-149 | rešeno (PR C) | Matura, cilj dotika | Razdelek »Splošna matura (gimnazija)« ima cilj dotika le 25 px | revizija pilota 1. 12. (matura-12, potrjeno) | telefon 390×844, telefon ležeče 844×390, iPad 820×1180 | – | V competition.css naj .exam-about summary zapolni kartico: min-height 44 px, oblazinjenje kartice prestavi na summary. |
| UX-150 | P3, rešeno 10. 12. (#1483) | Ležeči telefon, vnos | Ležeče je polje za odgovor ob tipkovnici široko le 95 px | revizija pilota 1. 12. (naloga-10, matura-13, potrjeno) | telefon ležeče 844×390 | nit »Izboljšaj Evklid na telefonu in tablici« (10. 12.), `touch.css`: »Piši« samo z ikono, gumba pod polje, če bi bilo ožje od 180 px; 844 × 390: 95 → 227 px | Ko je tipkovnica ob strani (body.tk-open v ležeči postavitvi), skrij napis »Piši« in pusti samo ikono kot pokončno, ali postavi gumba pod polje, da bo polje široko vsaj ~180 px. |
| UX-151 | rešeno (PR C) | Matura, pola na čas | Začeta »Pola na čas« ni nikjer vidna, ura pa teče | revizija pilota 1. 12. (matura-2, delno) | telefon 390×844 | – | V vadnica.js showPapers preberi shranjeno stanje evklid.sim.<id>.<pola> in ga podaj v exam-papers.js rowHtml, ki naj gumb preimenuje v »Nadaljuj polo (še N min)« oziroma »Oceni polo«. V simsHtml dodaj vrstico »Začeta: 2026 · 1. |
| UX-152 | rešeno 23. 12. (PR F): rešitev s točkovnikom, pod njo izbirnik 0 … n, postopek zložen | Matura, Evklidova pola | Evklidova pola: »Imam prav« je nad dolgo rešitvijo in da vse ali nič točk | revizija pilota 1. 12. (matura-5, delno) | telefon 390×844 | – | V our-paper.js partHtml postavi ocenjevanje pod rešitev in uporabi izbirnik točk 0 … n kot v openExamSim (kratka rešitev s točkovanjem, postopek v <details>). sum() naj šteje izbrane točke. |
| UX-153 | rešeno (PR A, 22. 12.) | Matura, Vadi | »Vadi« odpre stran teme, prva naloga je dva zaslona niže | revizija pilota 1. 12. (matura-6, delno) | telefon 390×844 | – | V vadnica.js practiceTopic in v app.js wireDanes (topic) po startPretest pomakni #practice na vrh pogleda (scrollIntoView, block start). »Nova snov« z Učne poti lahko ostane na vrhu kot zdaj. |
| UX-154 | rešeno (PR A, 22. 12.) | Matura, poskusni izpit | Poskusni izpit: »Preveri« ne preveri, pojasnilo je na telefonu odrezano | revizija pilota 1. 12. (matura-7, delno) | telefon 390×844, telefon ležeče 844×390 | – | V načinu contest naj gumb v vadnica.js renderTask in tipka v tipkovnica.js pišeta »Oddaj« (izraz že obstaja, npr. kv.send). Pojasnilo v .contest-bar naj se na ozkem zaslonu prelomi v drugo vrstico namesto tropičja. |
| UX-155 | rešeno (PR A, 22. 12.) | Prekrivanje | Obvestilo »Odgovor je shranjen.« prekrije naslednjo nalogo | revizija pilota 1. 12. (matura-8, potrjeno) | telefon 390×844 | – | V vadnica.js contestStep obvestila ne kaži (števec 2/11 in nova naloga povesta dovolj) ali v okna.js placeToast dodaj #practice .task-text med ovire. showContestResult naj skrije staro obvestilo. |
| UX-156 | rešeno (PR C) | Matura, glava pole | Na telefonu glava pole ne pokaže leta in roka | revizija pilota 1. 12. (matura-9, potrjeno) | telefon 390×844 | – | V competition.css naj .pv-title b na ozkem zaslonu teče v dveh vrsticah (line-clamp 2) ali naj naslov na telefonu začne z letom in rokom (»2026, spomladanski rok – …«). .pv-status naj se prelomi. |
| UX-157 | rešeno (PR A, 22. 12.) | Naloga z izbiro | Pri nalogi z izbiro napačna izbira ni označena | revizija pilota 1. 12. (naloga-8, potrjeno) | telefon 390×844 | – | V vadnica.js izbrani gumb označi (npr. .choice.picked.bad z rdečim robom in ikono ×, aria-pressed) in oznako pusti do naslednje izbire. Ob rešitvi označi še pravilno možnost (style.css .choice). |
| UX-158 | P3, rešeno 10. 12. (#1483) | Tipkovnica, cilj dotika | Zavihki Evklidove tipkovnice so manjši od 40 px | revizija pilota 1. 12. (naloga-9, odzivi-12, potrjeno) | telefon 360×740, telefon 390×844, iPad 820×1180 | nit »Izboljšaj Evklid na telefonu in tablici« (10. 12.), `tipkovnica.css`: zavihki, ⌄, dejanja, podzavihki in čipi 40 px na telefonu, 44 px na tablici (ležeč telefon ostane, da je vsaka plast cela) | V tipkovnica.css daj .tk-tab in .tk-hide min-height in min-width 40px (Σ s širšim paddingom), .tk-subtab in .tk-chip pa min-height 40px. |
| UX-159 | rešeno (PR B) | Inštruktor, glava | Naslov pogovora je na ozkem telefonu skrčen na eno črko | revizija pilota 1. 12. (odzivi-10, potrjeno) | tel-320 (320×640), tel-360 (360×740) | – | Pod ~400 px premakni redkeje rabljene gumbe glave (prijava napake, predlog, glas) v meni ☰ ali daj naslovu svojo vrstico (public/touch.css .chat-head ~78–94). |
| UX-160 | rešeno (PR B) | Inštruktor | Po odgovoru inštruktorja sta »Razloži podrobneje« in »Prijavi napako« pod poljem za pisanje | revizija pilota 1. 12. (odzivi-11, potrjeno) | tel-320 (320×640), tel-360 (360×740) | – | V send() (public/app.js) po končnem izrisu in dodani vrstici gumbov še enkrat pomakni #messages na dno, če je bil član na dnu (atBottom). |
| UX-161 | rešeno (PR B) | Sporočila o napakah | Sporočila o napakah: gola »Napaka 500« in podvojeno, protislovno besedilo | revizija pilota 1. 12. (odzivi-8, potrjeno) | tel-390 (390×844) | – | serverError (public/app.js ~428–433): za status ≥ 500 brez sporočila strežnika prijazen ključ (»Pri Evklidu je šlo nekaj narobe. Poskusi znova čez trenutek.«). |
| UX-162 | rešeno (PR D) | Pilot, vabilo | Nazaj z registracije vrne na prazno stran vabila | revizija pilota 1. 12. (racun-10, delno) | tel-390 | – | Če naslov nima ?koda=, naj public/vabilo.js vzame shranjeno kodo iz localStorage (KEY) in pokaže kartico ali kodo znova preveri. Prijavljenemu naj ponudi pot v aplikacijo. |
| UX-163 | rešeno (PR D) | Pilot, vabilo | Datum konca pilota se na strani vabila prelomi sredi datuma (»31.« / »1. 2027«) | revizija pilota 1. 12. (racun-11, potrjeno) | tel-390 (svetla in temna) | – | V fmtDay (public/vabilo.js) zamenjaj presledke v datumu z nedeljivimi (U+00A0) ali datum zavij v element z white-space: nowrap. |
| UX-164 | P3, rešeno 23. 12. (PR H, j 23. 12. »Dodaj«) | Račun, geslo | V Računu ni mogoče spremeniti gesla računa; »Spremeni geslo profila« zavede | revizija pilota 1. 12. (racun-7, delno) | tel-390 | – | V public/racun.js pod »Podatki in zasebnost« dodaj »Spremeni geslo računa« (trenutno in novo geslo; nova pot v server/accounts/index.js). »Spremeni geslo profila« pokaži šele pri dveh ali več profilih. Test: `test/accounts/geslo-racuna.test.js` |
| UX-165 | rešeno (PR D) | Račun, cilj dotika | Povezave na zaslonih prijave, registracije in v Računu so visoke le 18–25 px | revizija pilota 1. 12. (racun-8, potrjeno) | tel-390, tel-360, tel-lezece (844×390), ipad-820 | – | V public/account.css za zaslone na dotik nastavi .auth-links a { display:inline-flex; align-items:center; min-height:40px; padding-inline:4px }, enako za #add-child-logout. |
| UX-166 | P3, odprto (vpliva na meritev pilota: odloči lastnik pilota, ali preizkus dobi cel Evklidov kalkulator) | Pilot, preizkus | Računalo je dovoljeno, na zaslonu preizkusa ga ni | revizija pilota 1. 12. (zacetek-6, delno) | telefon 390×844 pokončno | – | V kartico naloge dodaj gumb Kalkulator, ki odpre openCalcOverlay čez preizkus (kot .task-calc v vadnica.js, z napisom za nazaj »Preizkus«). Pred ponovnim izrisom kartice shrani vrednost #pn-quiz-in (npr. |
| UX-167 | P3, rešeno, preverjeno v kodi 23. 12. | Pilot, preizkus | Po koncu preizkusa ni poti naprej, kartica skoči na dno | revizija pilota 1. 12. (zacetek-8, delno) | telefon 390×844 pokončno, telefon 360×740, telefon ležeče 844×390, iPad 820×1180 | ta seja, veja `-2` | Kartico preizkusa pusti na vrhu do naslednjega odprtja zaslona (npr. zastavica justFinished v pilot-naloge.js). Ob rezultat dodaj glavni gumb »Na Učno pot« (D.showView(path)). |
| UX-168 | P2, rešeno 23. 12. (PR I): 5, a/b, 12 da (5)/(12); presledek pred a/b pusti prazen ulomek (mešano število); ⌫ takoj po a/b vrne število; v kalkulatorju nespremenjeno | Tipkovnica, ulomek | Tipka a/b brez izbire vstavi prazen ulomek »()/()«; kdor piše kot na papirju (5, a/b, 12), dobi »5(12)/()«. Strežniški del (oklepaji v ulomku) je AUDIT-134 seje kalkulatorja | revizija pilota 1. 12. (naloga-1, potrjeno) | 390 × 844, 360 × 740, naloga z ulomkom | – (po AUDIT-134) | a/b brez izbire prestavi število pred kazalcem v števec (`tipkovnica-data.js`, `tipkovnica.js`) |
| UX-169 | P2, rešeno, preverjeno v kodi 23. 12. (`PREGLED` v noga.js) | Navigacija, spodnja vrstica | Spodnja vrstica se po 3 s mirovanja skrije tudi na preglednih zaslonih (Učna pot, Jaz, Matura, seznam pogovorov) | predlog navigacije 1. 12. (P9) | 390 × 844, 4 s brez dotika | ta seja, veja `-6` | Na preglednih zaslonih vrstica ostane, na zaslonih za branje in reševanje se še umika |
| UX-170 | P2, rešeno, preverjeno v kodi 23. 12. (`UCI_ODPRI_UCBENIK`) | Navigacija, Uči se | Uči se se odpre na zadnjem podoknu, tudi na zamrznjenem Laboratoriju ali 3D svetu | predlog navigacije 1. 12. (P10) | 390 × 844, 1440 | ta seja, veja `-7` | Dokler sta Laboratorij in 3D svet zamrznjena, se Uči se odpre na Učbeniku |
| UX-171 | rešeno (PR D) | Jeziki | Zaslona »Potrdi e-naslov« in zaklep računa imata slovenska besedila zapisana neposredno v `account.js` (renderVerify, okno zaklepa), čeprav ključi `verify.open`, `verify.resend`, `pm.logout` obstajajo; v drugih jezikih ostanejo slovenska | pregled #1270 (1. 12.) | de, ar, 360 px | – | Ključi v živih jezikih (sl, en, de, hr, it, hu) |
| UX-172 | P2, rešeno, preverjeno v kodi 23. 12. (`gumb-cilja.test.js`) | Navigacija | Na računalniku sta pri cilju matura drug ob drugem dva napisa »Matura«: zavihek (#1285) odpre pogled Matura, gumb cilja `#goal-chip` pa urejanje cilja. Isti napis, različni dejanji | pregled #1285 (1. 12.), kartica j 2. 12. | 1440, cilj matura | – | Gumb cilja kaže odštevanje ali datum (»še 179 dni«), ne napisa »Matura«; ločen PR po #1285 |
| UX-173 | P3, rešeno, preverjeno 23. 12. (posnetki naprav `ipad-1024` svetla: 0 težav ležeče in pokončno; #1483) | iPad ležeče, preverjanje | Posnetki naprav `ipad-1024` ležeče (1366 × 1024, dotik, tok »racunalnik«): po popravkih (list namesto okna, okno ravni nad tipkovnico) ostane 20 napak na temo, vse posledica enega koraka v `examsView` (»naša pola«): pola po »Preveri rešitve« ostane odprta, nadaljnji kliki potečejo. Pola sama deluje (sonda: gumb dosegljiv). Tok »racunalnik« na napravi na dotik v `preveri-aplikacijo.cjs` ni bil nikoli zelen | posnetki naprav 7. 12. (47882999127) | ipad-1024 ležeče | – | Korak zapre polo tudi na dotik; nato 0 napak na ipad-1024 ležeče |
| UX-174 | rešeno (PR C) | Lekcije, oznake | Pravilo `.oz-formalno` v `public/textbook.css` nima več uporabe: od #1582 (štiri stopnje preverjanja) dokazi Lean nimajo svoje oznake, število je v razlagi »Kaj to pomeni?« | pregled #1582 (21. 12.) | – | seja UI/UX | `.oz-formalno` odstranjen, videz oznak nespremenjen |
| UX-175 | rešeno (PR A, 22. 12.) | Naloga, namigi | Isti namig je bil po napačnem odgovoru prikazan dvakrat: v lestvi namigov in pod sporočilom | obhod 22. 12. | 390 × 844, 1440 | seja UI/UX | Namig, ki je že odprt, se pod sporočilom ne ponovi |
| UX-176 | rešeno (PR A, 22. 12.) | Poskusni izpit | Števec »1 / 15« dvakrat, zastavica se dotika napisa »Končaj izpit« | obhod 22. 12. | 390 × 844 | seja UI/UX | En števec v vrstici z uro, razmik ob ikoni |
| UX-177 | rešeno (PR C) | Jaz | »Zbirke in nagradna pot« nima ozadja kartice, v stolpcih na računalniku ostanejo delne ločilne črte | obhod 22. 12. | 390 × 844, 1440 | seja UI/UX (PR C) | Isti videz kartice kot drugi razdelki |
| UX-178 | rešeno (PR C) | Kartice | Polji »Dodaj svojo kartico« sta brez sloga (privzet črn rob brskalnika) | obhod 22. 12. | 390 × 844, 1440 | seja UI/UX (PR C) | Slog drugih vnosnih polj |
| UX-179 | rešeno (PR C) | Naslovi zaslonov | Naslov se v Nastavitvah, Ligah, Napredku in Skenerju dotika prve kartice, razmiki se razlikujejo | obhod 22. 12. | vse naprave | seja UI/UX (PR C) | Enoten razmik naslova |
| UX-180 | rešeno (PR B) | Prekrivanje | Mehurček inštruktorja prekrije besedilo lekcije in opise v Laboratoriju | obhod 22. 12. | 390 × 844 | seja UI/UX (PR B) | Ob besedilu se umakne v jeziček na robu |
| UX-181 | rešeno (PR C) | Matura | Gumbi pri pretekli poli so na telefonu različno široki in neporavnani | obhod 22. 12. | 390 × 844 | seja UI/UX (PR C) | Mreža enako širokih gumbov |
| UX-182 | rešeno (PR A, 22. 12.) | Lekcija | Ob odprtju lekcije s testom predznanja je bil gumb »Začni test« pod krogom 1/12 | dimni test CI 22. 12. | 360 × 740 | seja UI/UX | Gumb je na telefonu nad pojasnilom |
| UX-183 | rešeno (PR C) | Lekcija | Risbe v lekciji so na računalniku raztegnjene čez vso kartico (320 → 723 px), ker rich.js odstrani style z največjo širino | nit »Primerjaj Opus 5.6 na lekciji« 22. 12. | 1440 × 900 | seja UI/UX (PR C) | Širina je v atributu width: največ 1,25-kratna (400 px); na telefonu so široke risbe nespremenjene, majhne (molekula, stožec) niso več raztegnjene |
| UX-184 | P2, rešeno 23. 12. (PR F) | Napredek | Tabela »Teme« je na telefonu in v ozki kartici na računalniku odrezana, stolpec »Napake« se ne vidi | drugi krog pregleda 23. 12. | 390 × 844, Napredek → Teme | Predmet pod temo, tabela brez drsenja vstran | `test/vmesnik/telefon-drugi-krog-splet.test.js` ali posnetek |
| UX-185 | P2, rešeno 23. 12. (PR F) | Mehurček, telefon | Okrogel mehurček prekrije besedilo na Učni poti in v Napredku (kjer ob robu ni gumba) | drugi krog pregleda 23. 12. | 390 × 844, po pogovoru na Učno pot | Na telefonu vedno jeziček ob robu | `test/vmesnik/telefon-drugi-krog-splet.test.js` ali posnetek |
| UX-186 | P3, rešeno 23. 12. (PR F) | Stran »Te strani ni« | Besedilo gumba je pri vrhu, gumb previsok | drugi krog pregleda 23. 12. | /nikjer | Gumb poravnan na sredino | `test/vmesnik/telefon-drugi-krog-splet.test.js` ali posnetek |
| UX-187 | P2, rešeno 23. 12. (PR F) | Barve | Bele številke na rumeni (mesto 1 v ligi, značke, teme za ponovitev) imajo kontrast 2,0 (večje je boljše, cilj 4,5) | drugi krog pregleda 23. 12. | Lige, Učna pot | `--gold-ink`: temno besedilo na rumeni, kontrast 8,0 | `test/vmesnik/telefon-drugi-krog-splet.test.js` ali posnetek |
| UX-188 | P3, rešeno 23. 12. (PR F) | Začetna stran, telefon | Glava brez imena Evklid, pika na koncu vrstice s ponudnikom | drugi krog pregleda 23. 12. | 390 × 844, odjavljen | Ime v glavi, kontakt v svoji vrstici | `test/vmesnik/telefon-drugi-krog-splet.test.js` ali posnetek |
| UX-189 | P3, rešeno 23. 12. (PR F) | Testna različica | Razprt seznam »Kaj še ne deluje« ostane na vsakem naslednjem pogledu (pol telefona) | drugi krog pregleda 23. 12. | 390 × 844 | Ob odhodu na drug pogled se zloži | `test/vmesnik/telefon-drugi-krog-splet.test.js` ali posnetek |
| UX-190 | P3, rešeno 23. 12. (PR F) | Učna pot, telefon | Med prvo in drugo vrsto bližnjic je dvojni razmik | drugi krog pregleda 23. 12. | 390 × 844 | Enak razmik 8 px | `test/vmesnik/telefon-drugi-krog-splet.test.js` ali posnetek |
| UX-191 | P3, rešeno 23. 12. (PR I): del z izbranimi 0 točkami je ocenjen | Evklidova pola, šibke točke | Kdor si povsod da 0 ali manj kot polovico točk, šteje kot da je rešitve le bral, zato se šibke teme ne zapišejo (enako prej pri »Imam prav«) | pregled PR F 23. 12. | pola, povsod 0 | – | Strežnik (`weaknesses.js` `grading`) loči izbrano 0 od neocenjenega dela |
| UX-192 | P2, rešeno 23. 12. (PR J) | Evklidova tipkovnica, telefon | Dotik polja, preden se tipkovnica naloži (počasen telefon, takoj po odprtju), da polju fokus, tipkovnica pa se ne odpre do naslednjega dotika | preizkus UX-146 na CI 23. 12. | 360 × 740, 4× počasnejši procesor: 5 od 6 | – | `public/tipkovnica-lena.js` si dotik zapomni, tipkovnico naloži takoj in jo odpre. Test: `test/vmesnik/tipkovnica-zgodnji-dotik.test.js` |
| UX-193 | P3, rešeno 23. 12. (PR I) | Zbirke | Ključavnica pri zaklenjenem elementu prekrije vrstno število (1, 2, 10 …) | tretji krog pregleda 23. 12. | 390 × 844, 820 × 1180, Zbirke → Periodni sistem | Ključavnica je v desnem kotu | posnetek |
| UX-194 | P3, rešeno 23. 12. (PR I) | Zbirke, nagradna pot | Prva stopnja je zbledela, kot da je levo še kaj: poravnava drsnika (scroll-snap) vrstico zadrži zamaknjeno | tretji krog pregleda 23. 12. | 820 × 1180 in 1180 × 820, Zbirke | Brez scroll-snap (vrstica se že sama postavi na trenutno stopnjo) | `test/vmesnik/drsniki.test.js`, posnetek |
| UX-195 | P2, rešeno 23. 12. (PR I) | Tipkovnica, Vadnica | Na telefonu, širokem 360 px ali manj, je desni stolpec (a/b, ⌫, →, »Preveri«) čez rob: vrstica zavihkov z dejanjem »Tega še ne znam« raztegne tipkovnico | pregled PR I 23. 12. | 360 × 740, naloga z vpisom | Tipkovnica ni nikoli širša od zaslona | `test/vmesnik/tipkovnica-sirina-splet.test.js` |
| UX-196 | P3 | Tipkovnica, mešana števila | Plast 123 nima presledka, zato mešano število 2 3/4 zahteva preklop na ABC (»2 (3)/(4)« strežnik sprejme) | pregled PR I 23. 12. | naloga z mešanim številom, OŠ | – | Mešano število se vpiše brez menjave plasti |
| UX-197 | P2, rešeno 30. 12. (#1633) | Učbenik, Test predznanja | Na nizkem telefonu je gumb »Začni test« ob odprtju lekcije pod krogi Nazaj · 1/12 · Naprej (nočni preizkus v WebKitu rdeč 26.–29. 12.) | nočni preizkus | 360 × 640 in WebKit 390 × 664, lekcija s testom predznanja | Gumb in oznake so ob odprtju nad krogi (kartica je nad namigom in cilji); velja za lekcije brez povezav ali z eno, ostalo UX-198 | `test/vmesnik/ucbenik-predznanje-splet.test.js`, posnetek |
| UX-198 | P3 | Učbenik, Test predznanja | Gumb »Začni test« je ob odprtju še delno pod krogi: lekcije z dvema ali več povezavami do laboratorija in 3D (okoli 65 od 495), nemščina na 360 × 640 in povečano besedilo; z drsenjem je dosegljiv | pregled PR 1706 30. 12. | FIZ-SS-3/magnetno-polje, 360 × 640 in 390 × 664 | – | Gumb je ob odprtju nad krogi tudi v teh primerih |
| UX-199 | P3 | Račun, Spremeni geslo | Vsak tap na Račun zavihek izriše na novo; na počasni povezavi pozni drugi odgovor zapre že odprt obrazec in izbriše vpisano (`public/racun.js` `renderAccount` nima varovala za novejši izris ali izpolnjevanje) | pregled PR 1723 30. 12. | `/?pogled=racun`, odgovor `/api/account` zakasnjen za 1,6 s, še en tap na Račun, takoj odpri obrazec in piši | – | Pozni odgovor ne zapre odprtega obrazca in ne izbriše vpisanega |

## 2b. Sistematični obhod 22. 12. 2026

Naročilo j (22. 12. 2026): sistematično izboljšati UX/UI. Pregledanih 16 zaslonov in poti skozi nalogo, izpit, pripravo in kartice na telefonu (390 × 844 in ležeče), iPadu in računalniku, na preizkusnem strežniku. Sedanji videz se izboljša, ne zamenja. Ocena je presoja seje (večje je boljše, cilj 9,5), ne meritev z učenci.

| Vrsta | Zaslon | Ocena prej | Glavna pomanjkljivost | PR |
|---|---|---|---|---|
| 1 | Naloga, poskusni izpit, Priprava na test | 7,0 | iz klepeta in lekcije ni poti na isto nalogo, napake brez izhoda | A |
| 2 | Jaz | 7,0 | kartica »Zbirke in nagradna pot« brez videza kartice, ostanki črt v stolpcih | C |
| 3 | Inštruktor | 7,3 | mehurček prekrije besedilo, naslov odrezan, izpis obstane po formuli | B |
| 4 | Račun, registracija | 7,3 | slepe ulice, slovenska besedila v drugih jezikih | D |
| 5 | Kartice | 7,5 | polji za svojo kartico brez sloga | C |
| 6 | Matura | 7,8 | gumbi pol neporavnani, majhen cilj dotika | C |
| 7 | Nastavitve | 7,8 | sprememba se brez »Shrani« izgubi | E |
| 8 | Učna pot, Učbenik, Napredek, Lige, Skener | 8,3 | razmiki naslovov, preklopnik z ostro senco | C |

Drugi krog (23. 12. 2026): vsi zasloni v temni temi in javne strani na telefonu, iPadu in računalniku. Temna tema: 1 par barv pod WCAG AA od vseh preverjenih besedil brez gradienta (manjše je boljše, cilj 0), rešeno v PR F. Ocena temne teme 8,5 in začetne strani 8,6 (večje je boljše, cilj 9,5; presoja seje).

### axe-core (PR 3)

Za vsako pravilo se določi, ali gre za potrjeno napako, lažni alarm ali dovoljeno izjemo. Določi se še kriterij WCAG, popravek in regresijski test.

| Pravilo | Primer | Prva presoja |
|---|---|---|
| aria-allowed-attr | KaTeX (`.katex-html`) | Verjetno izjema KaTeX. Dostopnosti KaTeX ne odstranjujemo samo zato, da opozorilo izgine |
| aria-progressbar-name | `.zb-bar`, `.tb-progress` | Potrjeno v kodi: nimata `aria-label` (WCAG 4.1.2) |
| button-name | `.calc-top > .me-back` | Za preverbo (gumb kalkulatorja; register AUDIT) |
| target-size | `#chat-bug` | Za preverbo (WCAG 2.5.8, 24 px) |
| aria-prohibited-attr | `.gm-lives` | Za preverbo |
| svg-img-alt | `.demo-svg` | Za preverbo (besedilna alternativa) |
| scrollable-region-focusable | `#usage > .md-table-wrap` | Za preverbo (WCAG 2.1.1) |
| color-contrast | `[data-tab=pse] small` | Za preverbo v obeh temah (WCAG 1.4.3) |
| aria-required-children | `.fb-tabs` | Za preverbo |
| label | `input[data-i]` v orodjih kalkulatorja | Kalkulator: register AUDIT |

Nič opozoril axe-core ne pomeni popolne skladnosti z WCAG. Pragovi so trije:
- 24 × 24 px je zahteva WCAG 2.2 AA (2.5.8);
- ≥ 40 px je pravilo projekta (`docs/pregled.md`);
- 44 × 44 px je raven AAA (2.5.5) in oblikovalski cilj za pomembne kontrolnike na dotik.

## 4. Skupni vzrok prekrivanj (za PR 1)

- `public/okna.js` `placeBubble()` se izogiba le oknom, `KEEP_CLEAR` (tipke kalkulatorja), `CONTROLS` v glavnem pogledu in pasovom `BANNERS`.
- Simulacij, PSE in obvestil ne pozna, prav tako ne elementov zunaj `main.view`.
- Ko prostega mesta ni (nizek zaslon), mehurček ostane, kjer je.
- CSS uporablja 28 različnih vrednosti `z-index` (od 1 do 1200) brez skupnih pravil.

Rešitev je sistemska in ne posamezni popravki CSS:
1. **Plasti kot spremenljivke** v `public/ui.css`: vsebina < `--z-noga` < `--z-mehurcek` < `--z-obvestilo` < `--z-okno` < `--z-modal`. Obstoječe vrednosti se preslikajo nanje.
2. **Oznaka `data-ne-prekrij`** za površine, ki jih plavajoči elementi ne smejo prekriti (simulacije, PSE, iskalna polja). `placeBubble()` jo upošteva skupaj z obstoječimi pravili. Površine kalkulatorja (grafi, vnos odgovora) se zajamejo s selektorjem v `okna.js`, kot `KEEP_CLEAR`, ali prek registra AUDIT. Datotek kalkulatorja ne urejamo.
3. **Nizek zaslon** (višina pod ~500 px): mehurček se umakne na rob kot majhen jeziček in ne prekriva vsebine.
4. **Obvestila** so vedno nad spodnjo vrstico in varnim območjem ter na drugi strani kot mehurček.
5. **Splošen test** v dimnem testu: noben fiksni element ne prekrije vidnega kontrolnika.

## 5. Vrstni red PR-jev

| PR | Vsebina | Pogoj |
|---|---|---|
| 0 | #1079: matrika naprav, referenčni paket, ta načrt | j odobri združitev |
| 1 | Pravila umeščanja plavajočih elementov (§4) | Po PR 0. Spor z #1050 (števec korakov) in #1077 je treba razrešiti |
| 2 | Ležeči telefon: višina, drsniki, navigacija, tipkovnica, ohranjanje stanja ob zasuku | Po PR 1 |
| 3 | WCAG 2.2 AA: axe, fokus, kontrast, 200 %, zmanjšane animacije | Po #1077 (profil A, 40 px in ARIA) |
| 4 | iPad: postavitev po razpoložljivem prostoru, ne po vrsti naprave (zdaj velja: vsaka naprava na dotik do širine 1240 px dobi telefonsko postavitev), razdeljeni pogledi | Po PR 2 |
| 5 | Matematični vnos | Kalkulator: samo prek registra AUDIT (lastnik kalkulatorja). Apple Pencil samo na pravi napravi |
| 6 | Videz: prazna stanja, hierarhija, pristajalna stran | Po #1078 (nastavitve, profil A). Brez manjšanja uporabne površine |
| 7 | Končna validacija in paket `EVKLID-UX-UI-PONOVNI-PREGLED.zip` | Po vseh odobrenih PR-jih |

Pred vsakim PR-jem j dobi opis z namenom, obsegom, tveganji in pričakovanim učinkom, in nato odloči.

## 6. Usklajevanje

- **Profil A** spreminja iste datoteke:
  - #1077: `style.css`, `ui.css`, `index.html`, `preveri-aplikacijo.cjs`;
  - #1078: nastavitve;
  - #1050: glava lekcije in `textbook.css`;
  - `scripts/preveri-aplikacijo.cjs` spreminjajo #1036, #1050, #1071, #1077 in #1078.
- **Kalkulator** (`public/graph/*`, `vnos-formul.js`, `predogled-vnosa.js` …): ugotovitve se vpišejo v `docs/revizija/register.md` (veja `review/chatgpt-audit`). Teh datotek ta sklop ne spreminja.
- **Inštruktor:** prompt in strežniški del ostaneta drugemu profilu. Preden se PR 1 dotakne `public/okna.js`, se uskladimo v #539.
- **Delo agentov:** vsako spremembo piše en agent v svoji veji in svojem delovnem drevesu; od 1. 12. 2026 (j) je več vej hkrati dovoljeno (`-2`, `-3` …), vsaka s svojim PR (kartica j po [Koordinaciji](koordinacija.md) §4). Pregledovalci delajo ločeno (samo branje, ločen kontekst). Simulirane vloge se ne predstavljajo kot neodvisni pregledi.

## 7. Metodologija ocenjevanja (PR 7)

Uteži so enake kot pri ChatGPT:
- uspešnost opravila 25 %;
- izkoristek prostora 20 %;
- način vnosa 15 %;
- berljivost in matematični zapis 15 %;
- dostopnost 15 %;
- doslednost 10 %.

Vsaka naprava, orientacija in funkcionalnost se oceni posebej, s konkretnim dokazom (posnetek, izid testa ali opozorilo). Kar ni zanesljivo preverjeno (npr. Apple Pencil, bralniki zaslona na pravi napravi), je označeno kot »nepreverjeno«. Rezultatov uporabniških testov si ne izmišljujemo.
