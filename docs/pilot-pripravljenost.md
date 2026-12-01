# Pripravljenost za pilot, faza 1 (stanje 1. 12. 2026)

Faza 1 je pilot s polnoletnimi člani. Začne se 10. 12. 2026. Zadnji dan je 31. 1. 2027 (odločitev j, 1. 12. 2026).
Dokument za vsak pogoj faze 1 pove: ali je izpolnjen, s katerim dokazom, kdo je lastnik in kaj narediš sam.

- **Preverjeno:** 1. 12. 2026 ob 9.45 po slovenskem času, na `main` `b5d7aced9` in na registru ugotovitev `a3bde4e14`
  (veja `review/chatgpt-audit`). Oboje se danes še spreminja: `main` je ob 9.47 dobil še #1247 (`d14a2a178`), ki
  spremeni samo teste in njihov zagon.
- **»Izpolnjen«** pomeni, da sem dokaz danes ponovil sam: pognal test ali meritev ali pogledal v GitHub. Dokaz je v oklepaju.
- **Od tu se ne vidi:** evklid.app in Render (povezava iz seje vrne 403). Te točke so tvoji ročni koraki (razdelek 4).
- **Povzetek:** od 8 pogojev so 4 izpolnjeni (1, 3, 4, 5), 1 delno (2), 2 nista izpolnjena (6, 8), 1 od tu ni mogoče
  preveriti (7). Po pravilu g10 se pilot ne začne, dokler je odprta katera ugotovitev P1. Odprtih je 6 (razdelek 2).
- **Najbolj nujno:** na `main` je konec pilota še 15. 12. 2026 (`render.yaml`, vrstica 65; `server/accounts/pilot-meja.js`,
  vrstica 12). Katera vrednost velja na Renderju, od tu ni mogoče prebrati. Nov datum je v dveh spremembah, ki še nista
  združeni: PR konec pilota (veja `claude/b-konec-pilota`, številke PR še ni; doda tudi opozorilo Straže) in PR #1248
  (druga seja; isti datum, brez opozorila Straže). Če do 15. 12. 2026 nobena ni združena in objavljena, strežnik 16. 12.
  kmalu po polnoči izbriše kode vabil. Tega ni mogoče vrniti (razdelek 5).

## 1. Osem pogojev faze 1

Teste sem pognal 1. 12. na `b5d7aced9`. Delovni tok »Testi« je na tem commitu zelen (zagon 46606344022).

| # | Pogoj | Stanje | Dokaz | Lastnik | Kaj manjka |
|---|---|---|---|---|---|
| 1 | Nabor 1.020 trditev za preverjanje matematike je v `main`, nobena napačna ni potrjena; meritev teče vsak dan | **izpolnjen** | #1133 združen 26. 11. Lastna meritev: potrjenih 0 od 512 napačnih trditev (SymPy) in 0 od 471 (skener) (`node scripts/meri-preverjanje.mjs --strogo`). Delovni tok »Meritev preverjanja« je zelen 27., 28., 29. in 30. 11. (zadnji zagon 46438239467) | profil A | Nič. Nabor nima mešanih števil (AUDIT-105, razdelek 2) |
| 2 | Ugotovitve P1 iz načrta so zaprte z dokazom: 001, 003, 058, 059, 060, 066, 067, 081 (in 080) | **delno** | Register: 003, 059, 060, 066, 067, 080 in 081 so ZAKLJUČENO. 001 in 058 sta »PRIPRAVLJENO ZA PONOVNI PREGLED«. Popravki so združeni (#935, #1089, #1179), testa z oznako sta zelena (`test/scan-statusi.test.js` 15 od 15, `test/lesson-math.test.js` 16 od 16) | j (preizkus); koordinacijska nit profila B (register) | Preizkus 001 in 058 na evklid.app s prijavljenim računom (razdelek 3) |
| 3 | Varna odpoved preverjevalnikov (K-04) in notranji varnostni pregled (K-13) | **izpolnjen** | #1147 združen 26. 11., `test/odpoved-preverjevalnikov.test.js` 11 od 11. #1141 združen 26. 11., `test/gate.test.js` 10 od 10, `test/sifrirano-vse.test.js` 3 od 3 | profil A | Nič. Poročilo K-13 je zasebno, od tu ga ni mogoče prebrati |
| 4 | Pilot samo s polnoletnimi (#1121); meritve pilota in preizkus znanja pred in po (#1123) | **izpolnjen** | Oba združena 26. 11. `test/pilot-polnoletni.test.js` 11 od 11, `test/pilot-meritve.test.js` 7 od 7, `test/pilot-ucinek.test.js` 6 od 6, `test/vabilo-clanstvo.test.js` 10 od 10 | profil A | Nič |
| 5 | Strop porabe AI na učenca deluje (del K-14) | **izpolnjen v testu**; žive porabe od tu ni mogoče preveriti | `test/meja-ai-napad.test.js` 10 od 10 (hkratni klici ne presežejo meje), `test/meja-ai-nov-profil.test.js` 4 od 4, `test/pilot-meja.test.js` 16 od 16. #1154 (K-14) združen 26. 11. | profil A; j (živa poraba) | Po prvem tednu poglej porabo (ročni korak 15) |
| 6 | Posnetki na napravah članov so brez napak (del K-12) | **ni izpolnjen** | Enkratna meritev 26. 11.: 0 prekrivanj na 9 od 9 posnemanih naprav (`docs/meritve/matrika-naprav-2026-11-26.md`, #1185). Toda: nočni preizkus telefona v Safariju (»Nočna matrika«) je rdeč 5 noči zapored, 26.–30. 11. (zadnji zagon 46411027286). »Posnetki naprav«: oba zagona 25. 11. sta rdeča. Odprta je AUDIT-107 (P1). Tabela pravih naprav v `docs/naprave-rocno.md` je prazna | seja »UI in UX izboljšave« (#1243); j (prave naprave) | Združen #1243, zelena Nočna matrika, tvoj preizkus na pravem iPhonu, Androidu in iPadu |
| 7 | Tvoji ročni koraki: UptimeRobot, alarm, Stripe webhook, meja Anthropic | **ni mogoče preveriti od tu** | V repozitoriju ni datuma izvedbe za noben korak. evklid.app iz seje ni dosegljiv (403) | j | Opravi korake in vpiši datume (razdelek 4) |
| 8 | g10: nobene odprte P0 ali P1 in nobene kritične ali visoke varnostne točke | **ni izpolnjen** | Register: 0 P0, 6 odprtih P1 (001, 042, 058, 092, 105, 107). Dependabot: nobenega odprtega kritičnega ali visokega opozorila; kritično št. 12 je zaprto 1. 12. z #1240, odprta so 3 srednja (št. 4, 10, 11; mobilna aplikacija). Opozoril pregleda kode (CodeQL) od tu ni mogoče prebrati (403) | seja »Kalkulator (profil B)« (105); »UI in UX izboljšave« (107); j (preizkus štirih P1) | Zaprtih vseh 6 P1; tvoj pogled v opozorila pregleda kode (ročni korak 12) |

## 2. Odprte ugotovitve P1 (6)

Register `a3bde4e14`: 114 ugotovitev, 61 zaključenih. Od 23 P1 je 17 zaključenih, 4 čakajo samo preizkus v živo, 2 sta v izvedbi.

| ID | Kaj je bilo narobe | Stanje | Kaj manjka do zaprtja | Lastnik |
|---|---|---|---|---|
| AUDIT-001 | Skener je pokazal »Preverjeno«, čeprav je ena rešitev manjkala | PRIPRAVLJENO ZA PONOVNI PREGLED. Popravek je v `main` (#935, #1089), `test/scan-statusi.test.js` 15 od 15, zunanji pregled ga je potrdil 26. 11. (#934) | Samo preizkus s prijavljenim računom (razdelek 3, A) | j; vrstico zapre koordinacijska nit profila B |
| AUDIT-042 | Preverjanje v klepetu je števila bralo drugače kot kalkulator (»1.234,5«) | Enako. Popravek #976, `test/branje-stevil-preverjanje.test.js` 2 od 2 | Samo preizkus (B) | enako |
| AUDIT-058 | Napačna pretvorba enot ni bila ujeta (72 km/h = 200 m/s) | Enako. Popravek #1179, `test/lesson-math.test.js` 16 od 16 | Samo preizkus (C) | enako |
| AUDIT-092 | Pri nalogi brez realne rešitve koda ni presodila napačnega odgovora (x⁶ = −64, »x = ±2«) | Enako. Popravek #1190, `test/sodba-koraka.test.js` 18 od 18 | Samo preizkus (D) | enako |
| AUDIT-105 | Mešano število v nalogi (1 ½) se bere kot zmnožek. Pravilen odgovor dobi »napačno«, napačen »pravilno« | V IZVEDBI. PR #1246 je odprt in ni združen; 1. 12. ob 9.40 njegovi testi še tečejo | Dva pregleda, zeleni testi, tvoja odločitev o združitvi, objava, preizkus v živo | seja »Kalkulator (profil B)« |
| AUDIT-107 | Na telefonu tipkovnica ob prvi nalogi v Vadnici prekrije besedilo naloge | V IZVEDBI. Popravek je v odprtem PR #1243. PR #1245 je zaprt brez združitve (tvoja kartica 1. 12.) | Združitev #1243, dodatek za dolgo nalogo, tvoj preizkus na pravem iPhonu | seja »UI in UX izboljšave«; dodatek seja »Kalkulator (profil B)« |

Niso P1, so pa nove in na istem področju (preverjanje odgovorov): AUDIT-106 (V IZVEDBI), 108, 113 in 114 (NOVO).

## 3. Protokol za j: preizkus s prijavljenim računom (približno 15 minut)

Štiri P1 čakajo samo ta preizkus. Popravki so v `main`, a nobena seja nima prijave na evklid.app.

1. Odpri https://evklid.app/healthz/stanje in si zapiši vrednost `razlicica`. Nato se prijavi v https://evklid.app.
2. Vnose **vtipkaj**, minus s tipko na tipkovnici. Ne kopiraj jih od drugod: s kopiranim dolgim minusom »−« koda
   naloge ne prepozna in preizkus ne pove ničesar (sonda 1. 12. na `b5d7aced9`; tega v registru še ni).
3. Inštruktor odgovori vsakič malo drugače. Šteje vsebina odgovora, ne besede.

| | Ugotovitev | Kje | Vnos | Pričakovan izid | Napaka je |
|---|---|---|---|---|---|
| A1 | AUDIT-001 | zavihek »Skeniraj« → »Vpiši« → polje »Naloga« → »Reši« | `(x-2)(x-2000000)=0` | Rešitev kaže obe: x₁ = 2 in x₂ = 2 000 000. Oznaka »Preverjeno« | Samo x = 2 z oznako »Preverjeno« |
| A2 | AUDIT-001, z AI | enako | `x^4-4x^2+4=0` | Dve rešitvi: √2 in −√2 (»Rešil Evklid AI«) | »Ni rešitve« ali ena sama rešitev z oznako »Preverjeno« |
| B | AUDIT-042 | zavihek »Inštruktor« → »Nov pogovor« | 1. sporočilo: `Reši 2x = 2469`. Po odgovoru 2. sporočilo: `x = 1.234,5` | Inštruktor potrdi, da je odgovor pravilen (1234,5) | Inštruktor reče, da je odgovor napačen, ali ga bere kot drugo število (prej 0,617) |
| C | AUDIT-058 | »Inštruktor« → »Nov pogovor« | `72 km/h = 200 m/s` | Inštruktor pove, da to ne drži; pravilno je 20 m/s | Inštruktor trditev potrdi ali sam zapiše 200 m/s kot pravilno |
| D | AUDIT-092 | »Inštruktor« → »Nov pogovor« | 1. sporočilo: `Reši enačbo x^6 = -64`. Po odgovoru 2. sporočilo: `x = 2` (ali `x = ±2`) | Inštruktor odgovora ne potrdi; pove ali vodi k temu, da enačba nima realne rešitve | Inštruktor potrdi x = 2 ali x = ±2 kot rešitev |

Vnosi so iz vrstic registra in iz testov: A iz `test/scan-statusi.test.js`, B iz `test/racunanje-zapis.test.js`, C iz
`test/lesson-math.test.js`, D iz `test/sodba-koraka.test.js`. Za A, B in D koda na `b5d7aced9` da pričakovano sodbo
(sonde 1. 12.). Za C glej omejitev spodaj.

Omejitve, ki jih moraš poznati:
- **A1:** prvotne napake (AI izpusti rešitev) ročno ni mogoče izsiliti, ker to enačbo Evklid reši sam, brez AI. A2 je
  najbližji primer, ki gre res skozi AI. Če A2 pokaže »Napačno« brez rešitve, je to znana AUDIT-106 (decimalna vejica),
  ne AUDIT-001. Zapiši in nadaljuj.
- **C:** popravek AUDIT-058 preverja račune, ki jih zapiše inštruktor sam. Inštruktorja ne moreš prisiliti v napako,
  zato je to najbližji izvedljiv preizkus. Tvojo trditev tu presodi model, ne koda.

Po preizkusu: za vsako vrstico zapiši »drži« ali »ne drži«, datum in `razlicica` ter to sporoči koordinacijski niti
profila B. Ta zapre vrstice v registru. Če katera ne drži, se pilot ne začne (g10); priloži posnetek zaslona.

## 4. Ročni koraki j

Zadnji stolpec izpolniš ti. Koraki 1–13 so pred 10. 12. 2026, korak 14 je začetek pilota, 15 in 16 sta po začetku.

| # | Kaj | Kje | Podrobno | Opravljeno dne |
|---|---|---|---|---|
| 1 | Po združitvi PR konec pilota preveri, da je `EVKLID_PILOT_DO` enak `2027-01-31`. **Rok: 15. 12. 2026** | Render → evklid → Environment | Žive vrednosti ne more prebrati nobena seja. Če je še stara: Render → Blueprints → evklid → Manual Sync, ponoči med 3. in 5. uro, ker lahko znova zažene strežnik (`docs/objava.md`). Kontrola brez Renderja: stran vabila z veljavno kodo napiše »do vključno 31. 1. 2027« | |
| 2 | Vaja obnove iz kopije, ko nihče ne uporablja Evklida | Render → evklid → Shell | `node scripts/obnovi-kopijo.js --zdaj`, nato `--preveri` (mora pisati »OBNOVA BI USPELA«), obnova, Restart, prijava, `--razveljavi`, Restart (`docs/objava.md` → Vaja obnove) | |
| 3 | Preizkus kopije zunaj Renderja (R2) | Render → evklid → Shell | `node scripts/obnovi-kopijo.js --oblak` (seznam ima včerajšnjo ali današnjo kopijo), `--oblak-prenesi <datum>`, nato `--preveri <datum>-0000` (`docs/objava.md`) | |
| 4 | UptimeRobot: oba monitorja sta zelena in pošiljata e-pošto | uptimerobot.com | `https://evklid.app/healthz` in `https://evklid.app/healthz/alarm`, vsakih 5 minut (`docs/spremljanje.md`, korak 5) | |
| 5 | Alarm GitHuba: e-pošta za neuspele delovne tokove in poskusni alarm | GitHub → Settings → Notifications; Actions → Straža → Run workflow | »Only notify for failed workflows« obkljukan. Poskus: v polje »Drug naslov« vpiši `https://evklid.app/ni-strani`; e-pošta mora priti (`docs/spremljanje.md`, koraka 1 in 2). Zadnja sprememba vrstice urnika Straže je pod tvojim računom, 8. 11. 2026 (zgodovina datoteke `straza.yml`), zato alarmi po urniku pridejo tebi | |
| 6 | Stripe: različica API webhooka je `2024-06-20`; en testni nakup | Stripe → Developers → Webhooks → endpoint | Z novejšo različico vračilo naročnine ne zniža meje AI (`docs/placila-poti.md`; koda `server/accounts/stripe.js` uporablja isto različico) | |
| 7 | Mesečna meja porabe | Anthropic Console → Settings → Limits | Varovalka zunaj aplikacije; šteje tudi meritve (`docs/spremljanje.md`, »Česar ni«) | |
| 8 | `EVKLID_ADMIN_EMAILS` in `RESEND_API_KEY` sta nastavljena | Render → evklid → Environment | Brez njiju strežnik ne pošlje e-pošte o strošku AI, kopiji in oznaki stiske (`docs/spremljanje.md`, korak 4) | |
| 9 | Trije nepojasnjeni ponovni zagoni | Render → evklid → Events | Poglej, kaj piše ob 21. 11. 12:54 in 14:04 UTC ter 25. 11. 21:46 UTC (po slovenskem času 13.54, 15.04 in 22.46). Časi so iz dnevnikov Straže (zagoni 44907592908, 44914358590, 45715665771), vzrok je povsod »neznan« | |
| 10 | Stanje v živo | https://evklid.app/healthz/stanje | `kopije` in `kopijeZunaj`: `napaka: false`; `preverjanjeKopij`: `ok: true`; `posta`: `nastavljena: true`; `varnostniPregled`: `vklopljen: true`; `sifriranje: true`; `mock: false` | |
| 11 | Preizkus na pravih napravah: iPhone, Android, iPad | pravi telefon in tablica | Točke so v `docs/naprave-rocno.md`. Izid vpiši v tabelo »Zapisi« na dnu tiste datoteke (danes je prazna). Posebej: prva naloga v Vadnici na iPhonu (AUDIT-107), ko bo #1243 objavljen | |
| 12 | Opozorila pregleda kode: nobenega kritičnega ali visokega | GitHub → Security → Code scanning | Od tu ni dostopa (403). Zadnji zagon CodeQL na `main` je zelen (`b5d7aced9`), a to ne pove števila odprtih opozoril | |
| 13 | Preizkus štirih P1 s prijavljenim računom | evklid.app | Razdelek 3, približno 15 minut. Izid sporoči koordinacijski niti profila B | |
| 14 | Pošiljanje vabil | e-pošta, vsakemu posebej | Kode so v `EVKLID_VABILA` (Render → Environment), ena koda na osebo, 8–64 znakov. Samo polnoletni; mlajšim od 18 let koda ne velja (#1121). Besedilo: `docs/vabilo-email.md`; na `main` še piše 15. december, popravi na 31. 1. 2027. Pošlji šele, ko je korak 1 opravljen in so vse P1 zaprte | |
| 15 | Po prvem tednu: `EVKLID_OPOZORILO_AI_USD` malo nad običajno dnevno porabo | merilnik »Poraba AI« (skrbnik); Render → Environment | Privzetih 3 $ je ocena (`docs/spremljanje.md`, »Strošek AI«) | |
| 16 | Pobriši datoteki z mnenji, če obstajata | Render → evklid → Shell | `data/povratne-informacije-povzetek.md` in `data/povratne-informacije.json`; izbris računa ju ne doseže (`docs/izbris-izvoz.md`, točka 7) | |

## 5. Konec pilota: kaj se zgodi in kako ga podaljšati

- **Ob koncu:** ob polnoči po slovenskem času po zadnjem dnevu člani preidejo na svoj običajni paket; profili ostanejo
  (`server/accounts/pilot-meja.js`). Koda vabila ne velja več. Strežnik ob zagonu in vsakih 30 minut izbriše porabljene
  kode vabil in kode na računih (`purgePilotKv`, `server/accounts/index.js`, vrstice 433–441). Tega ni mogoče vrniti.
- **Podaljšanje pred koncem:** PR z novim datumom v `render.yaml` in v kodi, združen in objavljen pred zadnjim dnem. Nato
  ročni korak 1. Datum sme biti največ eno leto naprej; ob napačnem zapisu velja privzeti datum iz kode (`pilotLastDay`).
- **Vrnitev članov po koncu:** nov datum (kot zgoraj) in e-naslovi članov v `EVKLID_PILOT_EMAILS` (Render → Environment).
  Stara koda članstva ne vrne. Kode v `EVKLID_VABILA` zamenjaj z novimi: seznam porabljenih kod je izbrisan, zato bi
  stara koda spet veljala za nov račun (`inviteUsed`, `server/vabila.js`).
- **Objave:** od 10. 12. gredo spremembe na evklid.app samo ponoči med 3. in 5. uro. Nujen popravek ima `[nujno]` na
  začetku naslova PR (`docs/posodobitve.md`).

## 6. Znana tveganja, ki niso pogoj faze 1

- **Nočna matrika je rdeča (telefon v Safariju).** 5 od 5 noči, 26.–30. 11. Nove napake na iPhonu ne bi nihče opazil,
  e-pošta o padcu pa pride vsak dan. Lastnik: ni določen; odprtega PR ni. Predlog: seja »UI in UX izboljšave«.
- **PDF učbenika.** Zadnji uspeh delovnega toka je 18. 11.; zadnjih 12 zagonov je rdečih (zagon 46590338190: »Vsaj en
  PDF ni prestal pregleda in ni objavljen«). Za ta PDF ostane tisk v brskalniku. Lastnik: ni določen; odprtega PR ni.
- **Nestabilni testi.** 12 od zadnjih 20 zelenih zagonov »Testi« (28. 11.–1. 12.) je zelenih šele po ponovitvi padlega
  testa (lastna meritev opozoril zagonov). #1247 (združen 1. 12.) zagon skrajša, ponovitev padlih testov pa ostane
  (`.github/workflows/testi.yml`). Lastnik: seja »Skrajšaj čas testov«; kalkulatorski testi seja »Kalkulator (profil B)«.
- **Testi, odvisni od datuma.** `test/pilot-naloge.test.js` veže rojstni dan na 15. 1.: z uro, premaknjeno na 10. 1. 2027,
  pade 5 od 12 testov (danes 12 od 12). Rdeč `main` ustavi objave. Lastnik: seja »Skrajšaj čas testov«.
- **Inštruktor še ni izmerjen.** Meritev zlatega nabora teče od 1. 12. (delovni tok »Meritev«, prvi zagon 46604705520);
  poročila v `docs/meritve/` še ni. Do takrat ni izhodišča za kakovost odgovorov. Lastnik: koordinacijska nit profila B.
- **Nepojasnjeni ponovni zagoni.** Trije (21. 11. dvakrat, 25. 11.). Od 26. 11. je Straža brez padca: 290 zagonov,
  0 neuspelih. Lastnik: j (ročni korak 9).

Prejšnja različica tega dokumenta (16. 11. 2026, stari pilot do 15. 12.) je v zgodovini datoteke. Njenih 6 tehničnih
korakov (#734–#767) ostaja združenih; ročni koraki, ki še veljajo, so preneseni v razdelek 4.
