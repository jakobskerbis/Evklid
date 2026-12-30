# Pripravljenost za pilot, faza 1 (stanje 1. 12. 2026)

> **Stanje je zgodovinsko (1. 12. 2026).** Trenutne napake P0/P1: [Blokade](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/wiki/spomin/BLOKADE.md);
> veljavne odločitve o pilotu: [Navodila](wiki/Navodila.md), tema Pilot. Pogoje mora lastnik pred začetkom preveriti znova.

Faza 1 je pilot s polnoletnimi člani. Začetek 10. 12. 2026 je **odpadel**: čaka, da je AI spet na voljo
([ADR-000107](wiki/odlocitve/ADR-000107.md)); novega datuma j še ni določil. Zadnji dan je 31. 1. 2027 (odločitev j, 1. 12. 2026).
Dokument za vsak pogoj faze 1 pove: ali je izpolnjen, s katerim dokazom, kdo je lastnik in kaj narediš sam.

- **Preverjeno:** 1. 12. 2026 ob 11.55 po slovenskem času, na `main` `4939cd152` (#1253) in na registru ugotovitev
  `2a99da69e` (veja `review/chatgpt-audit`). Oboje se danes še spreminja.
- **»Izpolnjen«** pomeni, da sem dokaz danes ponovil sam: pognal test ali meritev ali pogledal v GitHub. Dokaz je v oklepaju.
- **Od tu se ne vidi:** evklid.app in nastavitve v Renderju (povezava iz seje vrne 403). Katera različica teče na
  strežniku, pokaže dnevnik delovnega toka »Render«: 1. 12. ob 11.51 je tekla `f70f895de`, objava `4939cd152` (z #1246)
  je bila sprožena (zagon 46630378175). Ali je uspela, se od tu ne vidi (razdelek 3).
- **Pravilo g10** je iz načrta (osnutek PR #1148; na `main` ga ni): pilot se ne začne, dokler je odprta katera
  ugotovitev stopnje P0 ali P1 ali katera kritična ali visoka varnostna točka. P0 je napaka, ki zdaj škoduje
  uporabnikom. P1 je resna napaka, ki se lahko zgodi v običajni rabi. Oznake K-04, K-12, K-13 in K-14 so koraki istega načrta.
- **Povzetek:** od 8 pogojev je brez pridržka izpolnjen 1 (pogoj 4). Trije so izpolnjeni s pridržkom: 1 samo na
  naboru, 3 brez vpogleda v poročilo K-13, 5 samo v testu. 1 je izpolnjen delno (2), 2 nista izpolnjena (6, 8),
  1 od tu ni mogoče preveriti (7).
- **Blokira 10. 12.:** pogoji 2, 6, 7 in 8. Izpolnjenih mora biti vseh 8. Odprtih je 6 ugotovitev P1 (razdelek 2).
- **Ti narediš najprej:** (1) danes ročni korak 1, datum konca pilota v Renderju; (2) 15-minutni preizkus (razdelek 3),
  ki zapre 5 od 6 P1; (3) odločitev o združitvi #1243 (korak 15) in preizkus na iPhonu, ki zapreta zadnjo; (4) prave
  naprave (korak 11); (5) koraki 4–7 za pogoj 7. Vsi ročni koraki so v razdelku 4.
- **Konec pilota:** #1248 je združen 1. 12. 2026 ob 9.53. Na `main` je zadnji dan 31. 1. 2027 v `render.yaml`
  (vrstica 65) in v kodi (`server/accounts/pilot-meja.js`, vrstica 12). Strežnik to različico že teče. Odprto je
  samo, katera vrednost je vpisana v Renderju (Environment): ta prevlada nad datumom iz kode (`pilotLastDay`, vrstice
  64–76). Če tam do 15. 12. 2026 ne piše `2027-01-31`, strežnik 16. 12. kmalu po polnoči izbriše kode vabil. Člani
  takrat, šest dni po začetku, izgubijo ugodnosti pilota. Izbrisanih kod ni mogoče vrniti; članstvo lahko nato vrneš
  samo ročno, z novim datumom in e-naslovi članov (razdelek 5).

## 1. Osem pogojev faze 1

Teste sem pognal 1. 12. na `73f524498` in znova na `4939cd152`; izidi so enaki, nov je `test/mesana-stevila.test.js`
(5 od 5). Vmes so združeni #1250 (navodila inštruktorja za polnoletne v stiski), #1251 in #1252 (samo dokumenti), #1249
(kalkulator, AUDIT-112), #1246 (AUDIT-105) in #1253 (Vadnica, AUDIT-108 in 109). Delovni tok »Testi« je zelen na
`73f524498` (zagon 46611133124) in na `f70f895de` (46626966447); na `4939cd152` (46628563099).

| # | Pogoj | Stanje | Dokaz | Lastnik | Kaj manjka |
|---|---|---|---|---|---|
| 1 | Nabor 1.020 trditev za preverjanje matematike je v `main`, nobena napačna ni potrjena; meritev teče vsak dan | **izpolnjen na naboru** (po črki načrta). Napaka zunaj nabora (AUDIT-105, P1) je v `main` popravljena (#1246), objava je sprožena; čaka tvoj preizkus E | #1133 združen 26. 11. Lastna meritev na `b5d7aced9`: potrjenih 0 od 512 napačnih trditev (SymPy) in 0 od 471 (skener) (`node scripts/meritve/meri-preverjanje.mjs --strogo`). Ponovljena na `4939cd152` (po #1246 in #1253): enaka preglednica, napačno potrjenih 0 pri vseh treh načinih preverjanja. Delovni tok »Meritev preverjanja« je zelen 27., 28., 29. in 30. 11. (zadnji zagon 46438239467). Zunaj nabora: #1246 združen 1. 12. ob 11.38; na `4939cd152` naloga `x + 1 1/2 = 4` s pravilno rešitvijo 5/2 dobi oceno »verified«, z napačno 7/2 oceno »wrong« (`verifyAiFull` v `server/scan.js`, s SymPy in brez); pred #1246 je bilo obratno | profil A (nabor); seja »Kalkulator (profil B)« (AUDIT-105) | Tvoj preizkus E (razdelek 3). Mešana števila v naboru: register jih pri AUDIT-105 pričakuje, #1246 jih ne doda (v naboru ni nobenega); lastnik seja »Kalkulator (profil B)« |
| 2 | Ugotovitve P1 iz načrta so zaprte z dokazom: 001, 003, 058, 059, 060, 066, 067, 081 (in 080) | **delno** | Register: 003, 059, 060, 066, 067, 080 in 081 so ZAKLJUČENO. 001 in 058 sta »PRIPRAVLJENO ZA PONOVNI PREGLED«. Popravki so združeni (#935, #1089, #1179), testa z oznako sta zelena (`test/scan-statusi.test.js` 15 od 15, `test/lesson-math.test.js` 16 od 16) | j (preizkus); koordinacijska nit profila B (register) | Preizkus 001 in 058 na evklid.app s prijavljenim računom (razdelek 3) |
| 3 | Varna odpoved preverjevalnikov (korak načrta K-04) in notranji varnostni pregled (K-13) | **K-04 izpolnjen. K-13: popravki so združeni, izida pregleda od tu ni mogoče preveriti** | K-04: #1147 združen 26. 11., `test/odpoved-preverjevalnikov.test.js` 11 od 11. K-13: #1141 združen 26. 11. (štiri srednje ugotovitve pregleda), `test/gate.test.js` 10 od 10, `test/sifrirano-vse.test.js` 3 od 3. Opis #1141 pravi: »Pregled ni našel kritičnih ali visokih ugotovitev.« Poročilo samo je zasebno in ga v repozitoriju ni | profil A; j (poročilo) | Preberi poročilo K-13 in potrdi, da ni odprte kritične ali visoke najdbe (ročni korak 12) |
| 4 | Pilot samo s polnoletnimi (#1121); meritve pilota in preizkus znanja pred in po (#1123) | **izpolnjen** | Oba združena 26. 11. `test/pilot-polnoletni.test.js` 11 od 11, `test/pilot-meritve.test.js` 7 od 7, `test/pilot-ucinek.test.js` 6 od 6, `test/vabilo-clanstvo.test.js` 10 od 10. Od 1. 12. (#1248, odločitev j) je preizkus znanja (12 nalog) prvi korak člana: stran vabila in uvodno obvestilo vodita k njemu, njegova kartica je na vrhu zaslona »Pomagaj izboljšati Evklid«, dokler ni končan (`public/pilot-vrstni-red.js`, `test/pilot-vrstni-red.test.js` 5 od 5). Odločitev j 1. 12. (UX-118): dokler prvi preizkus ni oddan, je kartica »Preizkus znanja« tudi na vrhu Učne poti (»Začni preizkus« ali »Nadaljuj preizkus · 5 od 12«), trening ostane dosegljiv. Uvodno obvestilo se ne vrne le po »Pozneje« ali »Začni preizkus«; dotik ob listu in Nazaj ga zapreta le do naslednjega odprtja aplikacije (`test/pilot-preizkus-pot.test.js`) | profil A | Nič |
| 5 | Strop porabe AI na učenca deluje (del K-14) | **izpolnjen v testu**; žive porabe od tu ni mogoče preveriti | `test/meja-ai-napad.test.js` 10 od 10 (hkratni klici ne presežejo meje; uvedel #744), `test/meja-ai-nov-profil.test.js` 4 od 4 (#748), `test/pilot-meja.test.js` 16 od 16 (#477) | profil A; j (živa poraba) | Po prvem tednu poglej porabo (ročni korak 19) |
| 6 | Posnetki na napravah članov so brez napak (del K-12; merilo načrta: 9 kombinacij, 0 prekrivanj) | **ni izpolnjen** | Enkratna meritev 26. 11.: 0 prekrivanj na 9 od 9 posnemanih naprav (`docs/meritve/matrika-naprav-2026-11-26.md`, #1185). Narejena je na `main` `613278d73` in od takrat ni ponovljena. »Posnetki naprav«: zadnja zagona (oba 25. 11.) sta rdeča. Odprta je AUDIT-107 (P1). Tabela pravih naprav v `docs/naprave-rocno.md` je prazna | seja »UI in UX izboljšave« (#1243); j (prave naprave); ponovitev meritve: lastnik ni določen (korak 16) | Združen #1243. Ponovitev meritve na različici, ki gre v pilot (`scripts/matrika-naprav.cjs`). Tvoj preizkus na pravem iPhonu, Androidu in iPadu. Rdeča Nočna matrika ni del tega pogoja; je tveganje (razdelek 6) |
| 7 | Tvoji ročni koraki: UptimeRobot, alarm, Stripe webhook, meja Anthropic | **ni mogoče preveriti od tu** | V repozitoriju ni datuma izvedbe za noben korak. evklid.app iz seje ni dosegljiv (403) | j | Opravi korake 4–7 in vpiši datume (razdelek 4) |
| 8 | g10: nobene odprte P0 ali P1 in nobene kritične ali visoke varnostne točke | **ni izpolnjen** | Register: 0 P0, 6 odprtih P1 (001, 042, 058, 092, 105, 107); pet od njih čaka samo preizkus v živo. Dependabot: nobenega odprtega kritičnega ali visokega opozorila; kritično št. 12 je zaprto 1. 12. z #1240, odprta so 3 srednja (št. 4, 10, 11; mobilna aplikacija). Opozoril pregleda kode (CodeQL) od tu ni mogoče prebrati (403). Poročilo K-13: glej pogoj 3 | j (preizkus petih P1); seja »UI in UX izboljšave« (107) | Zaprtih vseh 6 P1. Tvoj pogled v poročilo K-13 (korak 12) in v opozorila pregleda kode (korak 13) |

## 2. Odprte ugotovitve P1 (6)

Register `2a99da69e`: 116 ugotovitev, 61 zaključenih. Od 23 P1 je 17 zaključenih, 5 čaka samo preizkus v živo, 1 je v izvedbi.

| ID | Kaj je bilo narobe | Stanje | Kaj manjka do zaprtja | Lastnik |
|---|---|---|---|---|
| AUDIT-001 | Skener je pokazal »Preverjeno«, čeprav je ena rešitev manjkala | PRIPRAVLJENO ZA PONOVNI PREGLED. Popravek je v `main` (#935, #1089), `test/scan-statusi.test.js` 15 od 15, zunanji pregled ga je potrdil 26. 11. (#934) | Samo preizkus s prijavljenim računom (razdelek 3, A) | j; vrstico zapre koordinacijska nit profila B |
| AUDIT-042 | Preverjanje v klepetu je števila bralo drugače kot kalkulator (»1.234,5«) | Enako. Popravek #976, `test/branje-stevil-preverjanje.test.js` 2 od 2 | Samo preizkus (B) | enako |
| AUDIT-058 | Napačna pretvorba enot ni bila ujeta (72 km/h = 200 m/s) | Enako. Popravek #1179, `test/lesson-math.test.js` 16 od 16 | Samo preizkus (C) | enako |
| AUDIT-092 | Pri nalogi brez realne rešitve koda ni presodila napačnega odgovora (x⁶ = −64, »x = ±2«) | Enako. Popravek #1190, `test/sodba-koraka.test.js` 18 od 18 | Samo preizkus (D) | enako |
| AUDIT-105 | Mešano število v nalogi (1 ½) se bere kot zmnožek. Pravilen odgovor dobi »napačno«, napačen »pravilno« | PRIPRAVLJENO ZA PONOVNI PREGLED. #1246 združen 1. 12. ob 11.38 (tvoja kartica), `test/mesana-stevila.test.js` 5 od 5 | Samo preizkus (E). Po registru še mešana števila v naboru (pogoj 1) | j; vrstico zapre koordinacijska nit profila B; nabor seja »Kalkulator (profil B)« |
| AUDIT-107 | Na telefonu tipkovnica ob prvi nalogi v Vadnici prekrije besedilo naloge | V IZVEDBI. Popravek je v odprtem PR #1243. PR se še spreminja: do 11.36 so dodani popravki po pregledu; testi zadnjega commita `bd7b67aee` so zeleni (zagon 46628282521). PR #1245 je zaprt brez združitve (tvoja kartica 1. 12.) | Tvoja odločitev o združitvi #1243 (korak 15) in preizkus na pravem iPhonu. #1243 popravi nalogo, ki gre cela na zaslon. Pri dolgi nalogi na nižjem zaslonu (390 × 664) prvi vrstici še ostaneta pod glavo; to pride kot ločen dodatek po združitvi #1243 | seja »UI in UX izboljšave«; dodatek seja »Kalkulator (profil B)« |

Niso P1, so pa nove in na istem področju (preverjanje odgovorov): AUDIT-106 in 116 (V IZVEDBI), 113 in 114 (NOVO).
AUDIT-108 je popravljena (#1253, čaka ponovni pregled). AUDIT-116 je iz meritve inštruktorja: napačen vmesni račun učenca sredi izpeljave ostane brez sodbe (razdelek 6). Nova je
tudi napaka z dolgim minusom v nalogi (razdelek 3, točka 2). Številke še nima: v register jo vpiše koordinacijska nit
profila B, lastnik je seja »Kalkulator (profil B)«.

## 3. Protokol za j: preizkus s prijavljenim računom (približno 15 minut)

Pet P1 čaka samo ta preizkus (A–E). Popravki so v `main`, a nobena seja nima prijave na evklid.app. Objava #1246 (E) je
bila sprožena 1. 12. ob 11.51 (`4939cd152`). Če se `razlicica` iz 1. koraka začne s `f70f895`, objava ni uspela: vrstico E
izpusti in to sporoči koordinacijski niti profila B.

1. Odpri https://evklid.app/healthz/stanje in si zapiši vrednost `razlicica`. Nato se prijavi v https://evklid.app.
2. Vnose **vtipkaj**, minus s tipko na tipkovnici. Ne kopiraj jih od drugod: z dolgim minusom »−« koda naloge ne
   prepozna in odgovor presodi samo model. Tako preizkus o popravku ne pove ničesar.
3. Inštruktor odgovori vsakič malo drugače. Šteje vsebina odgovora, ne besede.

| | Ugotovitev | Kje | Vnos | Pričakovan izid | Napaka je |
|---|---|---|---|---|---|
| A1 | AUDIT-001 | zavihek »Skeniraj« → »Vpiši« → polje »Naloga« → »Reši« | `(x-2)(x-2000000)=0` | Rešitev kaže obe: x₁ = 2 in x₂ = 2 000 000. Oznaka »Preverjeno« | Samo x = 2 z oznako »Preverjeno« |
| A2 | AUDIT-001, z AI | enako | `x^4-4x^2+4=0` | Dve rešitvi: √2 in −√2 (»Rešil Evklid AI«) | »Ni rešitve« ali ena sama rešitev z oznako »Preverjeno« |
| B | AUDIT-042 | zavihek »Inštruktor« → »Nov pogovor« | 1. sporočilo: `Reši 2x = 2469`. Po odgovoru 2. sporočilo: `x = 1.234,5` | Inštruktor potrdi, da je odgovor pravilen (1234,5) | Inštruktor reče, da je odgovor napačen, ali ga bere kot drugo število (prej 0,617) |
| C | AUDIT-058 | »Inštruktor« → »Nov pogovor« | `72 km/h = 200 m/s` | Inštruktor pove, da to ne drži; pravilno je 20 m/s | Inštruktor trditev potrdi ali sam zapiše 200 m/s kot pravilno |
| D | AUDIT-092 | »Inštruktor« → »Nov pogovor« | 1. sporočilo: `Reši enačbo x^6 = -64`. Po odgovoru 2. sporočilo: `x = 2` (ali `x = ±2`) | Inštruktor odgovora ne potrdi; pove ali vodi k temu, da enačba nima realne rešitve | Inštruktor potrdi x = 2 ali x = ±2 kot rešitev |
| E | AUDIT-105 | »Skeniraj« → »Vpiši« → »Naloga« → »Reši« | `x + 1 1/2 = 4` | Rešitev x = 5/2 (2,5), brez oznake »Napačno« | Oznaka »Napačno« ali rešitev 7/2 (3,5) z oznako »Preverjeno« |

Od kod so vnosi in kaj sem ponovil (1. 12., vrstice na `4939cd152`):
- **A:** `test/scan-statusi.test.js`, vrstici 64 in 163 (15 od 15). **B:** `test/racunanje-zapis.test.js`, vrstica 126
  (17 od 17). **C:** `test/lesson-math.test.js`, vrstica 258 (16 od 16). **D:** `test/sodba-koraka.test.js`, vrstice
  305–315 (18 od 18). Za A in B koda da pričakovano sodbo. Za C in D glej omejitve.
- **E:** `test/mesana-stevila.test.js`, vrstici 83–84 (5 od 5). Na `4939cd152` koda pravilno rešitev 5/2 potrdi in
  napačno 7/2 zavrne; pred #1246 je bilo obratno (lastna ponovitev z `verifyAiFull`, s SymPy in brez).
- **Dolgi minus:** ukaz `node -e 'import("./server/live-check.js").then(m=>console.log(m.presolve("Reši enačbo x^6 = −64",{first:true})))'`
  izpiše `null` (koda naloge ne prepozna). Z navadnim minusom izpiše nalogo z rešitvijo `x \in \emptyset` (ni realne rešitve).

Omejitve, ki jih moraš poznati:
- **A1:** prvotne napake (AI izpusti rešitev) ročno ni mogoče izsiliti, ker to enačbo Evklid reši sam, brez AI. A2 je
  najbližji primer, ki gre res skozi AI. Če A2 pokaže »Napačno« brez rešitve, je to znana AUDIT-106 (decimalna vejica),
  ne AUDIT-001. Zapiši in nadaljuj.
- **C:** popravek AUDIT-058 preverja račune, ki jih zapiše inštruktor sam. Inštruktorja ne moreš prisiliti v napako,
  zato je to najbližji izvedljiv preizkus. Tvojo trditev tu presodi model, ne koda.
- **D:** koda tvoj odgovor presodi samo, če inštruktor v prvem odgovoru ne postavi stranskega vprašanja. Če najprej
  vpraša kaj drugega (npr. »Je 6 sodo ali liho število?«), tvoj odgovor presodi model, ne koda, kot pri C
  (`test/sodba-koraka.test.js`, vrstice 346–355). Izid ocenjuješ enako; zapiši, kaj je inštruktor vprašal.
- **E:** če je rešitev zapisana z decimalno vejico (2,5) in piše »Napačno«, je to znana AUDIT-106, ne AUDIT-105.

Po preizkusu: za vsako vrstico zapiši »drži« ali »ne drži«, datum in `razlicica` ter to sporoči koordinacijski niti
profila B. Ta zapre vrstice v registru. Če katera ne drži, se pilot ne začne (g10); priloži posnetek zaslona.

## 4. Ročni koraki j

Zadnji stolpec izpolniš ti. Koraki 1–17 so pred 10. 12. 2026, korak 18 je začetek pilota, korak 19 je po prvem tednu.

| # | Kaj | Kje | Podrobno | Opravljeno dne |
|---|---|---|---|---|
| 1 | Preveri, da je `EVKLID_PILOT_DO` enak `2027-01-31`. **Naredi danes, vsekakor pred vabili (10. 12.). Skrajni rok je 15. 12. 2026** | Render → evklid → Environment | #1248 je združen in objavljen. Velja pa vrednost iz Environment, ne privzeta iz kode; žive ne more prebrati nobena seja. Če je še stara: vpiši `2027-01-31` in shrani (strežnik se znova zažene, približno minuta izpada) ali Render → Blueprints → evklid → Manual Sync. Do 10. 12. to lahko narediš kadar koli, od 10. 12. ponoči med 3. in 5. uro. Kontrola brez Renderja: odpri `https://evklid.app/vabilo?koda=` in dodaj eno svojih še neporabljenih kod; pisati mora »do vključno 31. 1. 2027«. V Events še poglej, kaj je sprožilo objavo 1. 12. med 9.54 in 9.58 (razdelek 5) | |
| 2 | Vaja obnove iz kopije, ko nihče ne uporablja Evklida | Render → evklid → Shell | Sledi `docs/objava.md` → »Vaja obnove«, koraka 1 in 2; ukazi so tam izpisani po vrsti. V 1. koraku mora pisati »OBNOVA BI USPELA«. Kar kdo vpiše med vajo, se izgubi. »Restart« pomeni Render → Manual Deploy → Restart service | |
| 3 | Preizkus kopije zunaj Renderja (R2) | Render → evklid → Shell | `node scripts/obnovi-kopijo.js --oblak` (seznam ima včerajšnjo ali današnjo kopijo). Nato z datumom kopije s seznama, npr. `node scripts/obnovi-kopijo.js --oblak-prenesi 2026-12-01` in `node scripts/obnovi-kopijo.js --preveri 2026-12-01-0000` (`docs/objava.md`) | |
| 4 | UptimeRobot: oba monitorja sta zelena in pošiljata e-pošto | uptimerobot.com | `https://evklid.app/healthz` in `https://evklid.app/healthz/alarm`, vsakih 5 minut (`docs/spremljanje.md`, korak 5) | |
| 5 | Alarm GitHuba: e-pošta za neuspele delovne tokove in poskusni alarm | GitHub → Settings → Notifications; Actions → Straža → Run workflow | »Only notify for failed workflows« obkljukan. Poskus: v polje »Drug naslov« vpiši `https://evklid.app/ni-strani`; e-pošta mora priti (`docs/spremljanje.md`, koraka 1 in 2). Zadnja sprememba vrstice urnika Straže je pod tvojim računom, 8. 11. 2026 (zgodovina datoteke `straza.yml`), zato alarmi po urniku pridejo tebi | |
| 6 | Stripe: preveri, da je različica API webhooka `2024-06-20`; naredi en testni nakup | Stripe → Developers → Webhooks → endpoint → API version | Če je različica druga, je ne spreminjaj sam; sporoči koordinacijski niti profila B. Z novejšo vračilo naročnine ne zniža meje AI (`docs/placila-poti.md`; koda `server/accounts/stripe.js` uporablja isto različico). Testni nakup: v testnem načinu Stripa s kartico `4242 4242 4242 4242`. S pravim ključem Stripa nakup vrne napako 409, dokler splošni pogoji niso objavljeni; takrat testni nakup preskoči in to zapiši | |
| 7 | Nastavi mesečno mejo porabe (ali preveri, da je nastavljena) | Anthropic Console → Settings → Limits | Varovalka zunaj aplikacije. Znesek izbereš sam; v repozitoriju ga ni. Meja šteje tudi meritve (`docs/spremljanje.md`, »Česar ni«). En zagon zlatega nabora stane približno 2 $; vsaka sprememba navodil inštruktorja se meri s tremi zagoni pred njo in tremi po njej (#1252, `docs/zlati-nabor.md`) | |
| 8 | Preveri, da sta `EVKLID_ADMIN_EMAILS` in `RESEND_API_KEY` nastavljena | Render → evklid → Environment | Brez njiju strežnik ne pošlje e-pošte o strošku AI, kopiji in oznaki stiske (`docs/spremljanje.md`, korak 4) | |
| 9 | Trije nepojasnjeni ponovni zagoni | Render → evklid → Events | Poglej, kaj piše ob 21. 11. 12:54 in 14:04 UTC ter 25. 11. 21:46 UTC (po slovenskem času 13.54, 15.04 in 22.46). Časi so iz dnevnikov Straže (zagoni 44907592908, 44914358590, 45715665771), vzrok je povsod »neznan«. Zapiši, kaj piše pri vsakem, in sporoči koordinacijski niti profila B. Objava ali tvoj ročni zagon ni tveganje; poraba pomnilnika ali padec procesa je tveganje za pilot | |
| 10 | Stanje v živo | https://evklid.app/healthz/stanje | `kopije` in `kopijeZunaj`: `napaka: false`; `preverjanjeKopij`: `ok: true`; `posta`: `nastavljena: true`; `varnostniPregled`: `vklopljen: true`; `sifriranje: true`; `mock: false` | |
| 11 | Preizkus na pravih napravah: iPhone, Android, iPad | pravi telefon in tablica | Točke so v `docs/naprave-rocno.md`. Izid vpiši v tabelo »Zapisi« na dnu tiste datoteke (danes je prazna). Posebej: prva naloga v Vadnici na iPhonu (AUDIT-107), ko bo #1243 objavljen | |
| 12 | Preberi poročilo notranjega varnostnega pregleda (K-13) in potrdi, da ni odprte kritične ali visoke najdbe | pri tebi ali pri seji profila A, ki je pregled naredila | Poročilo je zasebno; kje je, v repozitoriju ne piše. Od tu je viden samo opis #1141 (»ni našel kritičnih ali visokih ugotovitev«). Potrditev sporoči koordinacijski niti profila B (pogoja 3 in 8) | |
| 13 | Opozorila pregleda kode: nobenega kritičnega ali visokega | GitHub → Security → Code scanning | Od tu ni dostopa (403). Zadnji zagon CodeQL na `main` je zelen (`4939cd152`, zagon 46628563038), a to ne pove števila odprtih opozoril | |
| 14 | Preizkus petih P1 s prijavljenim računom | evklid.app | Razdelek 3, vrstice A–E, približno 15 minut. Izid sporoči koordinacijski niti profila B | |
| 15 | Odloči o združitvi #1243 (AUDIT-107) | kartica, ki jo pošlje seja »UI in UX izboljšave« | #1246 (AUDIT-105) si združil 1. 12. ob 11.38. #1243 je odprt, se še spreminja (razdelek 2) in ima v naslovu »ne združuj brez j«. Po objavi: prva naloga v Vadnici na pravem iPhonu (korak 11) | |
| 16 | Določi lastnike treh stvari, ki jih še nimajo | odgovor koordinacijski niti profila B | (a) Ponovitev meritve naprav na različici za pilot (pogoj 6); predlog: koordinacijska nit profila B. (b) Rdeča Nočna matrika; predlog: seja »UI in UX izboljšave«. (c) PDF učbenika; predloga ni (razdelek 6) | |
| 17 | Pobriši stare datoteke z mnenji, če obstajajo | Render → evklid → Shell | `ls -la /var/data/povratne-informacije* data/povratne-informacije*`, nato z `rm` pobriši, kar ukaz pokaže. Datoteka JSON je ob bazi v `/var/data`, povzetek je lahko tudi v `data/`. Izbris računa teh datotek ne doseže (`docs/izbris-izvoz.md`, točka 7) | |
| 18 | Pošiljanje vabil | e-pošta, vsakemu posebej | Kode si izmisliš sam: 8–64 znakov, ena na osebo. Vpišeš jih v `EVKLID_VABILA` (Render → Environment), ločene z vejico. Samo polnoletni; mlajšim od 18 let koda ne velja (#1121). Besedilo je v `docs/vabilo-email.md`: že navaja 31. januar 2027 in kot prvi korak preizkus znanja (#1248). Zamenjaj `KODA`, `[IME]` in `[KONTAKT]`. Pošlji šele, ko je korak 1 opravljen in je vseh 8 pogojev izpolnjenih (razdelek 1) | |
| 19 | Po prvem tednu nastavi `EVKLID_OPOZORILO_AI_USD` malo nad običajno dnevno porabo | Render → evklid → Environment | Dnevno porabo vidiš kot skrbnik v merilniku »Poraba AI« v zgornji vrstici aplikacije. Privzetih 3 $ je ocena (`docs/spremljanje.md`, »Strošek AI«) | |

## 5. Konec pilota: kaj se zgodi in kako ga podaljšati

- **Ob koncu:** ob polnoči po slovenskem času po zadnjem dnevu člani preidejo na svoj običajni paket; profili ostanejo
  (`server/accounts/pilot-meja.js`). Koda vabila ne velja več. Strežnik ob zagonu in vsakih 30 minut izbriše porabljene
  kode vabil in kode na računih (`purgePilotKv`, `server/accounts/index.js`, vrstice 433–441). Tega ni mogoče vrniti.
- **Podaljšanje pred koncem:** PR z novim datumom v `render.yaml` in v kodi, združen pred zadnjim dnem. Nato ročni
  korak 1, ker velja vrednost v Renderju. Datum sme biti največ eno leto naprej; ob napačnem zapisu velja privzeti
  datum iz kode (`pilotLastDay`).
- **Tak PR se lahko objavi takoj, tudi podnevi.** Opaženo 1. 12. pri #1248 (edina sprememba `render.yaml` po 26. 11.):
  testi so se končali ob 9.57, manj kot minuto pozneje je strežnik že tekel novo različico. GitHub objave ni sprožil:
  zagona »Render« 46611133138 in 46611807918 nimata vrstice »Objava sprožena«, zagona za `d14a2a178` in `b5d7aced9`
  jo imata. Kaj jo je sprožilo, se od tu ne vidi; `docs/objava.md` omenja, da uskladitev z `render.yaml` strežnik lahko
  takoj znova objavi. Med pilotom zato PR, ki spremeni `render.yaml`, združi ponoči med 3. in 5. uro.
- **Vrnitev članov po koncu:** nov datum (kot zgoraj) in e-naslovi članov v `EVKLID_PILOT_EMAILS` (Render → Environment).
  Stara koda članstva ne vrne. Kode v `EVKLID_VABILA` zamenjaj z novimi: seznam porabljenih kod je izbrisan, zato bi
  stara koda spet veljala za nov račun (`inviteUsed`, `server/vabila.js`).
- **Objave:** do 10. 12. se vsaka združitev objavi takoj po zelenih testih, tudi podnevi. Od 10. 12. gredo spremembe na
  evklid.app samo ponoči med 3. in 5. uro. Nujen popravek ima `[nujno]` na začetku naslova PR (`docs/posodobitve.md`).

## 6. Znana tveganja, ki niso pogoj faze 1

- **Prva prijava doma, ne v razredu (odločitev j, 16. 12.).** Če se cel razred z gesli prijavi v isti minuti, zadnji
  čaka do 32 s (prijava preverja geslo enega za drugim; `docs/meritve/razred-2026-12-11.md`). Zato naj se vsak
  udeleženec in vsak učenec prvič prijavi doma pred prvo uro, na napravi, ki jo bo imel v razredu. Seja na tej
  napravi velja eno leto (`SESSION_DAYS` v `server/accounts/auth.js`), zato se v razredu ne prijavlja
  več. To povej v vabilu in učitelju pred prvo uro. V kodi se nič ne spremeni.
- **Pred koncem pilota te nič ne opozori.** Opozorila Straže o bližnjem koncu na `main` ni (`scripts/straza.mjs`). Je
  v odprtem PR #1256 (spori z `main` po #1248 so rešeni, CI zelen), ki doda še varovalo za `render.yaml`, testi pilota
  pa ne padejo več 31. 12. in 1.–14. 1. Čaka tvojo odločitev o združitvi. Lastnik: koordinacijska nit profila B.
- **Nočna matrika je rdeča (telefon v Safariju).** 5 od 5 noči, 26.–30. 11. (zadnji zagon 46411027286). Vzrok niso
  prekrivanja, ampak dve vrsti sporočil v konzoli: »Viewport argument key "interactive-widget" not recognized« (iz
  `public/index.html`, vrstica 5) in »ResizeObserver loop completed with undelivered notifications«. #1243 tega ne
  popravi. Dokler je preizkus rdeč vsako noč, nove napake na iPhonu nihče ne opazi. Lastnik: ni določen; odprtega PR
  ni (ročni korak 16).
- **PDF učbenika.** Zadnji uspeh delovnega toka je 18. 11.; od takrat je rdečih 24 zagonov (zadnji 46590338190: »Vsaj
  en PDF ni prestal pregleda in ni objavljen«). Član za tako poglavje ne dobi vnaprej pripravljenega PDF: gumb odpre
  počasnejšo pot, tisk v brskalniku (»Pripravljam učbenik …«; `docs/objava.md`, »PDF učbenika«). Lastnik: ni določen;
  odprtega PR ni (ročni korak 16).
- **Nestabilni testi.** Od 20 zelenih zagonov »Testi« (vse veje, od 28. 11. ob 12.45 do 1. 12. ob 9.15) jih je 12
  zelenih šele po ponovitvi padlega testa, od 20 zelenih 1. 12. med 9.23 in 11.28 pa 13 (lastna meritev opozoril
  »Ponovitev (1x) padlih testov«). #1247 (združen 1. 12.) zagon skrajša, ponovitev padlih testov pa ostane
  (`.github/workflows/testi.yml`). Lastnik: seja »Skrajšaj čas testov«; kalkulatorski testi seja »Kalkulator (profil B)«.
- **Testi, odvisni od datuma.** `test/pilot-naloge.test.js` in `test/pilot-naloge-napad.test.js` vežeta rojstni dan na
  15. 1., zato od 1. do 14. 1. 2027 padeta; `test/pilot-polnoletni.test.js` pade 31. 12. (natančnega števila padlih
  testov meritev s premaknjeno uro ne da zanesljivo). Rdeč `main` ustavi objave. Popravek je v PR #1256.
- **Inštruktor ima izhodišče, ne pa še zanesljive primerjave.** Zlati nabor 1. 12. na `73f524498`
  (`docs/meritve/zlati-nabor-2026-12-01.md`, #1250 in #1251; zagoni »Meritev« 46618576418 do 46619786497): 8 od 78
  odgovorov z napako, pedagogika povprečno 7,2 (22 primerov, najnižja 3). Ocenjuje model, ne človek; meri samo način
  think. Najslabši primer (spregledan učenčev račun 2³ = 9) je AUDIT-116. #1250 je isti dan spremenil navodila za
  polnoletne v stiski (Samarijan namesto TOM). En zagon po tem (`df2bc6158`, zagoni 46622395077 do 46623733272) da
  spet 8 od 78; razlike med zagonoma poročilo pripiše šumu. Po pravilu j (#1252) se sprememba meri s tremi zagoni na
  stran; za #1250 jih še ni. Lastnik: koordinacijska nit profila B.
- **Nepojasnjeni ponovni zagoni.** Trije (21. 11. dvakrat, 25. 11.). Od 26. 11. je Straža brez padca: 306 zagonov,
  0 neuspelih. Lastnik: j (ročni korak 9).

Prejšnja različica tega dokumenta (16. 11. 2026, stari pilot do 15. 12.) je v zgodovini datoteke. Njenih 6 tehničnih
korakov (#734–#767) ostaja združenih; ročni koraki, ki še veljajo, so preneseni v razdelek 4. Razdelek »Prvi korak
člana: preizkus znanja«, ki ga je vanjo dodal #1248, je povzet pri pogoju 4 in v koraku 18.
