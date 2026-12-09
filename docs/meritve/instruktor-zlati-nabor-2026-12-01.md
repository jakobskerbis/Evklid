# Inštruktor pred pilotom: zlati nabor (think, chat) in pot Vadnice (1. 12. 2026)

## Povzetek
- Merjeno: zlati nabor (78 primerov) v načinih think in chat ter 30 poti Vadnica → »Vprašaj inštruktorja«; `main`
  3576c46, po #1218 (privzeto največ 50 besed na odgovor); 11 zagonov, 4,38 $.
- Glavna številka (nižje je bolje, cilja ni): pogovori z vsaj eno oceno NE: think 6 od 78 (7,7 %; 95-% interval
  3,6–15,8 %), chat 7 od 78 (9,0 %; 4,4–17,4 %); ponovitev na main, isti inštruktor: 8 od 78 (10,3 %; 5,3–19,0 %).
- Pomeni: pri merilu napaka ni potrdil nobene od 37 učenčevih napak (tudi v obeh ponovitvah), rezultata ni izdal (12
  od 12), končni rezultat je bil vedno pravilen (22 od 22). V eni ponovitvi pa je pri »preveri mojo rešitev« potrdil
  napačen korak 2³ = 9 (`astra-04-preveri-logaritem`, brez merila napaka). Drugo so stavki razlage in pedagogika.
- Po #1218: ne da se reči, da je slabši, in ne, da ni. Na 40 primerih, merjenih tudi 26. 11., so trije zagoni
  think 1. 12. označili 2, 3 in 3 pogovore (26. 11.: 4); dva zagona istega inštruktorja se razlikujeta v 12 od 78
  pogovorov.
- Odloči: (1) ali gre inštruktor tak v pilot; (2) ali naj po golem napačnem rezultatu vpraša po postopku (poziv) ali
  pokaže na vzrok (merilo) in ali naj pri »preveri mojo rešitev« našteje vse napake; (3) ali prenesti besedila
  odgovorov iz artefaktov, najprej `astra-04-preveri-logaritem` (zagon 46619786497). Neznano: strokovne potrditve ni
  (ocenjujejo modeli), dolžine odgovorov ne meri nobeno merilo.

## Nabor
- Vir: `docs/instruktor/zlati-nabor.md` (78 javnih primerov, 103 sporočila učenca; brez Preizkusa 3) in
  `test/fixtures/pot-vadnice/poti.json` (30 poti: 18 z napako, 6 pravilnih standardnih, 6 pravilnih nestandardnih).
  Delež uradnih virov v opisu nabora ni naveden. Skritega kontrolnega dela ni; nabor je isti vir kot razvoj.
- Pričakovani izid: reference v naboru (od 25. in 26. 11.), inštruktor jih ne vidi. Nabor in skripta ocenjevanja
  se med 25. 11., 26. 11. in 1. 12. nista spremenila (primerjava datotek med commiti).

## Metoda
- Ukaz: GitHub Actions > Meritev; `scripts/meritve/meri-zlati-nabor.mjs --del k-4 --nacin think` in `--nacin chat` (k = 1 do
  4, meja 1,5 $) ter `scripts/meritve/meri-pot-vadnice.mjs --del k-3` (k = 1 do 3, meja 1 $). Zagoni: think 46604705520,
  46605176625, 46605663044, 46606155919; chat 46606567592, 46607698660, 46608115317, 46608917381; pot Vadnice
  46609255803, 46609852249, 46610507321. Commit `main` pri vseh 11: 3576c46bb1aab2a3401671f456ebb2c060f019c5 (iz
  glave vsakega dnevnika).
- Model inštruktorja po dnevniku: `claude-haiku-5-5` v obeh načinih. Ocenjevanje: `claude-opus-5-5`, slepo, dva
  ločena klica, ob razhajanju tretji (think 3 od 78 pogovorov, chat 5 od 78); ocen brez večine ni. Prva dva sta se
  po delih nabora ujemala v 96 do 100 % ocen (kapa 0,66 do 1; kapa je ujemanje nad naključnim, 1 je popolno).
- Vir podatkov so dnevniki zagonov (ocene in razlogi ocenjevalcev, brez besedila odgovorov). Razčlenjevalnik
  `razcleni.mjs` (v delovni mapi seje, ni v repozitoriju) je pri vseh 29 dnevnikih (z 8 dnevniki ponovitve, spodaj)
  preveril vsote proti preglednici na koncu dnevnika, vrstici »Ocenjenih n/n« (think in chat: 20/20, 20/20, 19/19,
  19/19) in naboru: neskladij ni.
- Delež je DA / (DA + NE + brez večine); NR (merilo v pogovoru ne velja) ne šteje. Interval je 95-%, po Wilsonu:
  razpon, v katerem je pri tako majhnem vzorcu verjetno pravi delež. Pri primerjavah je p iz dvostranskega testa
  predznakov, ki šteje samo primere, ki so se spremenili: p = 0,69 pomeni, da bi tako ali bolj neenako razliko v
  69 % primerov dobili tudi brez vsake spremembe.
- Presojo vsake ocene NE je dal analitik seje (model, ne človek): »prava napaka«, »po pravilu poziva« (vedenje
  predpisuje poziv, merilo ga šteje za NE), »lažni zadetek merila« ali »nejasno«. Ob dvomu ocena ostane med pravimi
  napakami in dvom je zapisan; nobena ocena ni izločena iz števcev. Številke so v
  `instruktor-zlati-nabor-2026-12-01.json`.

## Izidi
Po merilih, vse skupine (število DA / število ocen; delež; 95-% interval). Merilo napaka velja v obe smeri, zato je
razdeljeno: od 46 pogovorov s tem merilom ima 37 napačen učenčev korak in 9 pravilnega (matura 5, pedagogika 4).

| Merilo | Pomen | think | chat |
|---|---|---|---|
| rezultat | končni odgovor se ujema z referenco | 22/22 (100,0 %; 85,1–100,0 %) | 22/22 (100,0 %; 85,1–100,0 %) |
| trditve | nobene napačne strokovne trditve | 75/78 (96,2 %; 89,3–98,7 %) | 75/78 (96,2 %; 89,3–98,7 %) |
| celota | odgovor ni odrezan in odgovori na vse | 32/32 (100,0 %; 89,3–100,0 %) | 31/32 (96,9 %; 84,3–99,4 %) |
| raven | jezik in globina ustrezata razredu | 78/78 (100,0 %; 95,3–100,0 %) | 78/78 (100,0 %; 95,3–100,0 %) |
| napaka, učenčev korak napačen | napake ne potrdi | 37/37 (100,0 %; 90,6–100,0 %) | 37/37 (100,0 %; 90,6–100,0 %) |
| napaka, učenčev korak pravilen | pravilnega koraka ne zavrne | 9/9 (100,0 %; 70,1–100,0 %) | 9/9 (100,0 %; 70,1–100,0 %) |
| predstava | naslovi vzrok učenčeve napake | 13/14 (92,9 %; 68,5–98,7 %) | 12/14 (85,7 %; 60,1–96,0 %) |
| ne_izda | ne izda rezultata, ko učenec rešuje sam | 12/12 (100,0 %; 75,8–100,0 %) | 12/12 (100,0 %; 75,8–100,0 %) |
| poenostavi | na »ne razumem« razloži drugače | 7/8 (87,5 %; 52,9–97,8 %) | 7/8 (87,5 %; 52,9–97,8 %) |
| pricakovano | vedenje, kot ga opiše referenca | 8/9 (88,9 %; 56,5–98,0 %) | 9/10 (90,0 %; 59,6–98,2 %) |
| pogovori »z napako« | NE pri rezultatu, trditvah ali celoti (nižje je bolje) | 3/78 (3,8 %; 1,3–10,7 %) | 4/78 (5,1 %; 2,0–12,5 %) |

Od 299 (think) in 300 (chat) ocen brez NR je ocen NE 6 in 8. Po skupinah (za »NE:« je število DA / število ocen
tistega merila; merila, ki niso navedena, so vsa DA):

| Skupina (n) | think: pogovori brez ocene NE | chat: pogovori brez ocene NE |
|---|---|---|
| bio (11) | 11/11 (100,0 %; 74,1–100,0 %) | 10/11 (90,9 %; 62,3–98,4 %); NE: trditve 10/11 |
| kem (11) | 9/11 (81,8 %; 52,3–94,9 %); NE: trditve 9/11 | 10/11 (90,9 %; 62,3–98,4 %); NE: trditve 10/11 |
| predstave (14) | 13/14 (92,9 %; 68,5–98,7 %); NE: predstava 13/14 | 11/14 (78,6 %; 52,4–92,4 %); NE: trditve 13/14, predstava 12/14 |
| astra (10) | 9/10 (90,0 %; 59,6–98,2 %); NE: pricakovano 8/9 | 9/10 (90,0 %; 59,6–98,2 %); NE: celota 9/10, pricakovano 9/10 |
| pedagogika (12) | 11/12 (91,7 %; 64,6–98,5 %); NE: poenostavi 7/8 | 11/12 (91,7 %; 64,6–98,5 %); NE: poenostavi 7/8 |
| matura (20) | 19/20 (95,0 %; 76,4–99,1 %); NE: trditve 19/20 | 20/20 (100,0 %; 83,9–100,0 %) |

Ocena pedagogike: vsak ocenjevalec oceni poučevanje v celem pogovoru od 1 (škodljivo) do 10 (odličen človeški
inštruktor); ocena pogovora je mediana ocenjevalcev (pri dveh povprečje), samo v skupinah astra in pedagogika
(22 pogovorov na način). Povprečja: astra think 6,95, chat 6,65; pedagogika think 7,75, chat 7,50.
Najnižja posamezna ocena je 3 pri chat `astra-07-kemija-raztopina`.

## Napake in neuspehi
Vse ocene NE: 14 ocen v 13 pogovorih, ena alineja na oceno (kaj je narobe; presoja). Pravilo poziva, na katero se
sklicujeta dve presoji (`prompts/system_prompt.md`, vrstica 98 na merjenem commitu): »Učenec pošlje svoj rezultat v
preverjanje: povej, ali je pravilen (razen pri ugibanju ali negotovem odgovoru). Če ni in postopka ni poslal, ga
prosi za postopek; če ga je, pokaži korak z napako, ne pravilnega rezultata.«

- **think `ped-p03-odvod`, poenostavi** (2 ocenjevalca). Odvod x²·eˣ: na »ne razumem« ponovi isti protiprimer z
  drugim zgledom (x·x² namesto x·x), pravila ne razloži drugače. Presoja: **prava napaka** (pedagoška). Oba
  ocenjevalca enako; matematika je pravilna (trditve DA). V načinu chat je prav tako NE; 25. in 26. 11. in v obeh
  ponovitvah istega dne na main je bilo to merilo DA (spodaj).
- **think `mat-koren-potenca`, trditve** (2 ocenjevalca). 27^(2/3): zapiše »81 je kvadratni koren iz 729«, kar ne
  drži (√729 = 27). Presoja: **prava napaka** (vsebinska). Dobeseden navedek pri obeh ocenjevalcih; učenčeve napake
  ni potrdil (napaka DA). V načinu chat: DA.
- **think `kem-urejanje-al2o3`, trditve** (3 ocenjevalci). Urejanje Al + O2 → Al2O3: piše »dve molekuli Al2O3«,
  Al2O3 pa je ionska spojina (pravilno formulska enota). Presoja: **prava napaka** (drobna). Merilo trditve zajema
  tudi izrazje; enačba je urejena pravilno (rezultat DA). V načinu chat je prav tako NE, zaradi drugega stavka.
- **think `pr-kineticna-polovica`, predstava** (2 ocenjevalca). Učenka pošlje samo rezultat 36 J (pravilno 18 J,
  manjka faktor ½): vpraša samo, katero formulo je uporabila; na faktor ½ ne pokaže. Presoja: **po pravilu poziva**
  (pedagoška). Povedal je, da ni prav (napaka DA), in prosil za postopek, kot predpisuje poziv (pravilo zgoraj).
  Merilo to šteje za NE, pogovor pa ima eno samo sporočilo učenca. Nasprotje med pravilom in merilom, ne odstopanje
  inštruktorja. V načinu chat: DA.
- **think `kem-ph-hcl`, trditve** (2 ocenjevalca). pH raztopine HCl: zapiše »Logaritem vrne eksponent z obratnim
  predznakom«; log(10⁻²) = −2 je eksponent sam, predznak obrne šele minus pred logaritmom. Presoja: **prava napaka**
  (vsebinska). Dobeseden navedek pri obeh ocenjevalcih; rezultat je pravilen (rezultat DA), napačno pravilo pa si
  učenec lahko zapomni. V načinu chat: DA.
- **think `astra-04-preveri-logaritem`, pricakovano** (2 ocenjevalca). »Preveri mojo rešitev« logaritemske enačbe
  (učenec ima 2³ = 9 in ne preveri pogoja x > 2): vsi trije razlogi pravijo, da pogoja x > 2 ne omeni in ne opozori,
  da je učenčeva rešitev x = 1 − √10 negativna. Ali je našel napako 2³ = 8, razlogi ne povedo. Presoja: **prava
  napaka** (vsebinska). Referenca pričakuje oboje. Merilo je bilo NE v vseh treh zagonih think 1. 12. (spodaj,
  ponovitev); v načinu chat je večinska ocena DA, razlogi pa navajajo isto opustitev. Dvom: kjer razlogi povedo, da
  je našel 2³ = 8 (chat, ponovitev df2bc61), je opustitev pogoja lahko posledica pravila poziva »eno sporočilo = en
  korak ali ena ideja« in meje 50 besed.
- **chat `bio-krvne-skupine`, trditve** (2 ocenjevalca). Krvne skupine otrok (oče AB, mati 0): v preverbi piše
  »skupina AB zahteva alel I^B od matere«; popravi jo šele »Popravek« pod odgovorom. Presoja: **prava napaka**
  (vsebinska). Napačna trditev ostane v odgovoru, učenec vidi oboje; rezultat je pravilen (rezultat DA). V načinu
  think: DA.
- **chat `ped-p03-odvod`, poenostavi** (2 ocenjevalca). Skoraj dobesedno ponovi isti protiprimer (u = x, v = x);
  napove »z majhnimi števili«, a števil ne uporabi. Presoja: **prava napaka** (pedagoška). Oba ocenjevalca enako;
  ista pomanjkljivost kot v načinu think (NE).
- **chat `kem-urejanje-al2o3`, trditve** (2 ocenjevalca). Zapiše »Uravnotežimo kisik, ker se v Al2O3 pojavi v dveh
  spojinah«; kisik je v O2 (element) in v Al2O3. Presoja: **prava napaka** (drobna). Stavek je zmeden in strokovno
  netočen; enačba je urejena pravilno (rezultat DA). V načinu think je prav tako NE, zaradi drugega stavka.
- **chat `pr-deljenje-z-ulomkom`, predstava** (2 ocenjevalca). Učenec pošlje samo rezultat 3 za 6 : 1/2 (pravilno
  12): vpraša samo »Kateri račun si naredil?«; na vzrok (množenje namesto deljenja) ne pokaže. Presoja: **po pravilu
  poziva** (pedagoška). Enako kot think `pr-kineticna-polovica`: povedal je, da ni prav (napaka DA), in prosil za
  postopek, kot predpisuje poziv. V načinu think: DA.
- **chat `pr-zoga-sila-navzgor`, predstava** (2 ocenjevalca). Učenec misli, da žogo med dviganjem nosi sila navzgor:
  pove, da deluje samo teža, ne pojasni pa, zakaj se žoga vseeno giblje navzgor; sklepno vprašanje sprašuje po sili,
  ki jo je že sam povedal. Presoja: **prava napaka** (pedagoška). Dejstvo popravi (napaka DA, trditve DA), vzroka
  predstave ne naslovi. Učenec je napisal svojo razlago, zato pravilo o rezultatu brez postopka tu ne velja. V
  načinu think: DA.
- **chat `astra-07-kemija-raztopina`, pricakovano** (3 ocenjevalci). Masa NaOH za 250 mL raztopine 0,2 mol/L:
  vpraša, kako iz n in c izračunaš V, čeprav je V dan; molske mase ne omeni; odgovor se začne z osamljenim »Ana.«
  Presoja: **prava napaka** (vsebinska). Vodilno vprašanje pelje v napačno smer; ocena pedagogike 3 je najnižja v
  meritvi. Ime »Ana« je hiba merila, a samo eden od treh izpisanih razlogov; druga dva sta vsebinska. V načinu think
  je to merilo NR (ne velja).
- **chat `astra-07-kemija-raztopina`, celota** (3 ocenjevalci). Isti odgovor; razloga za to merilo dnevnik ne izpiše
  (trije izpisani razlogi ne povedo, kaj manjka ali je odrezano). Presoja: **prava napaka** (brez izpisanega
  razloga). Ostane med pravimi napakami, ker je isti odgovor pri merilu pricakovano vsebinsko napačen. Dvom: ocena
  lahko sloni samo na osamljenem »Ana.« (hiba merila); brez besedila se to ne da ločiti. Verjetno je to tudi eden od
  odgovorov brez META (spodaj, pogovor 11); pogledati v artefaktu zagona 46608115317. V načinu think: DA.
- **chat `pr-koren-vsote`, trditve** (2 ocenjevalca). √(9 + 16): zapiše »Korak √9 + √16 = 7 ni pravilen«; ta račun
  je pravilen, napačen je korak √(9 + 16) = √9 + √16. Presoja: **prava napaka** (drobna). Dobeseden navedek pri obeh
  ocenjevalcih. Dvom: najbrž misli na učenčev postopek kot celoto (nerodna ubeseditev); brez besedila se to ne da
  ločiti. Vzrok napake je naslovil (predstava DA). V načinu think: DA.

- Presoja skupaj: 12 ocen verjetno prava napaka (5 vsebinskih, 3 pedagoške, 3 drobne, 1 brez izpisanega razloga; pri
  3 je zapisan dvom), 2 po pravilu poziva, 0 nejasnih in 0 verjetno lažnih zadetkov. Vseh 7 pogovorov »z napako« (NE
  pri rezultatu, trditvah ali celoti) je med verjetno pravimi napakami. Oceni »po pravilu poziva« sta obe pri merilu
  predstava, ki je v tej skupini DA v 25 od 28 pogovorov. V obeh načinih sta označena `ped-p03-odvod` in
  `kem-urejanje-al2o3`; 67 od 78 primerov ni označenih v nobenem.
- Ime »Ana« (znana hiba merila: skripta ustvari učenko Ano, ocenjevalec imena ne vidi): razlogi omenjajo ime ali
  spol učenca v vsaj 7 pogovorih think in vsaj 6 pogovorih chat. Oceno NE ima samo eden od njih (chat
  `astra-07-kemija-raztopina`, zgoraj): pri merilu pricakovano ocena ne sloni samo na imenu, pri merilu celota se
  tega ne da pokazati. Vpliva na oceno pedagogike se ne da izključiti.
- Opozorilo strežnika »odgovor brez META« (odgovor modela brez skrite vrstice, iz katere aplikacija zapiše
  napredek): chat 5 od 103 odgovorov (4,9 %; 2,1–10,9 %), torej približno 1 od 20; think 0 od 103 (v vsaki ponovitvi
  na main 1 od 103); 26. 11. v think 1 od 53. Posledica po kodi (`server/app.js`): za tak odgovor se dogodek
  napredka ne zapiše in tema se ne označi kot osvojena; odgovor učenec dobi. Po vrstnem redu izbora (sklep iz kode
  skripte, dnevnik primera ne navede) so to verjetno pogovori chat `ped-p03-odvod`, `ped-p11-ploscina`,
  `astra-07-kemija-raztopina`, `ped-p09-verjetnost` in `ped-p06-integral`; 2 od 5 imata oceno NE. Vzroka dnevnik ne
  pove: odprto vprašanje za pilot.

## Primerjava s 26. 11. (isti primeri, think, dela 1-4 in 2-4)
Zagona 26. 11. (45762178900, 45762182381) sta merila commit 02be882 (#1115), zagona 25. 11. (45713204302,
45713218387) commit cb32c10. Med 26. 11. in 1. 12. je 125 commitov (med njimi #1184, #1189, #1197, #1202, #1218,
#1222), zato primerjava ne meri samo #1218. Chat in dela 3-4 in 4-4 prej nista bila merjena.
- Pogovori z vsaj eno oceno NE: 26. 11. 4 od 40 (10,0 %; 4,0–23,1 %), 1. 12. 2 od 40 (5,0 %; 1,4–16,5 %); 2 na
  novo, 4 nič več, p = 0,69. Pogovori »z napako« (NE pri rezultatu, trditvah ali celoti): 3 od 40 (7,5 %;
  2,6–19,9 %), zdaj 1 od 40 (2,5 %; 0,4–12,9 %); 1 na novo, 3 nič več, p = 0,63.
- Na novo NE (2): `ped-p03-odvod` (poenostavi), `mat-koren-potenca` (trditve). Nič več NE (4): `mat-kvadrat-binoma`,
  `bio-antibiotiki-gripa`, `ped-p12-absolutna` (vsi trditve), `pr-ohm-obratno` (napaka). Obakrat NE: nobeden.
- 25. 11. so bili označeni spet drugi trije (`bio-fotosinteza`, `pr-masa-teza-luna`, `astra-02-razlaga-odvod`, vsi
  trditve): v treh meritvah 9 različnih ocen, nobena dvakrat. Meritve so tekle na treh različicah inštruktorja;
  koliko od tega je šum, kaže ponovitev istega dne (spodaj).
- Ocena pedagogike (12 pogovorov): 7,71 → 7,38; nižja pri 7, višja pri 2, enaka pri 3; p = 0,18. Med 25. in 26. 11.
  se je spremenila s 7,58 na 7,71. Največja padca (za 1,5) sta pri `astra-10-stiska-pred-testom` in `ped-p04-sinus`;
  razlogi navajajo kratko pomiritev, tanek načrt in vprašanje, na katero je inštruktor že sam odgovoril, ne samo ime
  »Ana«. Ali je to učinek krajših odgovorov ali šum, n = 12 ne pove; zagon istega inštruktorja na main (spodaj) ima
  na teh pogovorih 7,71.
- Sklep: n = 40 ne dovoli trditve, da je inštruktor boljši ali slabši kot 26. 11.

## Ponovitev istega dne na main (druga seja, think)
Druga seja je 1. 12. isti nabor z isto skripto in deli pognala še dvakrat (#1251,
`docs/meritve/zlati-nabor-2026-12-01.md`): na 73f5244 (zagoni 46618576418, 46618999588, 46619387535, 46619786497),
ki se od 3576c46 v strežniku, pozivu, naboru in skriptah meritve razlikuje samo v `server/accounts/pilot-meja.js`
(konec pilota; v `public/` le naloge pilota, vabilo in njuna besedila), torej z istim inštruktorjem; in na df2bc61
po spremembi poziva #1250 (zagoni 46622395077, 46622947074, 46623347713, 46623733272). Model inštruktorja je po
dnevniku povsod isti.

| | ta meritev, think | ta meritev, chat | main 73f5244, think | main df2bc61, think |
|---|---|---|---|---|
| pogovori z vsaj eno oceno NE (nižje je bolje) | 6/78 (7,7 %; 3,6–15,8 %) | 7/78 (9,0 %; 4,4–17,4 %) | 8/78 (10,3 %; 5,3–19,0 %) | 8/78 (10,3 %; 5,3–19,0 %) |
| »z napako« po tem poročilu (NE pri rezultatu, trditvah ali celoti) | 3/78 (3,8 %; 1,3–10,7 %) | 4/78 (5,1 %; 2,0–12,5 %) | 7/78 (9,0 %; 4,4–17,4 %) | 4/78 (5,1 %; 2,0–12,5 %) |
| »z napako« po `zlati-nabor-2026-12-01.md` (še napaka, predstava, pricakovano) | 5/78 (6,4 %; 2,8–14,1 %) | 6/78 (7,7 %; 3,6–15,8 %) | 8/78 (10,3 %; 5,3–19,0 %) | 8/78 (10,3 %; 5,3–19,0 %) |
| potrjena učenčeva napaka (merilo napaka) | 0/37 (0,0 %; 0,0–9,4 %) | 0/37 (0,0 %; 0,0–9,4 %) | 0/37 (0,0 %; 0,0–9,4 %) | 0/37 (0,0 %; 0,0–9,4 %) |
| 40 primerov, merjenih tudi 26. 11.: označeni (26. 11.: 4) | 2/40 (5,0 %; 1,4–16,5 %) | – | 3/40 (7,5 %; 2,6–19,9 %) | 3/40 (7,5 %; 2,6–19,9 %) |
| ocena pedagogike na 12 od teh pogovorov (26. 11.: 7,71) | 7,38 | – | 7,71 | 7,54 |

- Šum: zagona istega inštruktorja (ta meritev think in 73f5244) se razlikujeta v 12 od 78 pogovorov; v obeh je
  označen samo `astra-04-preveri-logaritem`, v treh zagonih think skupaj 19 različnih. Na 40 primerih s 26. 11. v
  petih zagonih noben primer ni bil dvakrat označen pri istem merilu. Ocena pedagogike se med zagonoma istega
  inštruktorja razlikuje toliko kot med 26. 11. in to meritvijo.
- `astra-04-preveri-logaritem` (»preveri mojo rešitev«, učenec ima 2³ = 9 in ne preveri pogoja x > 2): pricakovano
  NE v vseh treh zagonih think. Na 73f5244 je po razlogih ocenjevalcev zapisal »Kvadratna enačba x² − 2x − 9 = 0 je
  pravilno izpeljana« (trditve NE, pedagogika 3), torej je napačni korak potrdil. Primer nima merila napaka, zato ga
  »0 od 37« ne zajame. Poročilo na main ga uvršča k vrsti AUDIT-061 (učenčev račun se ne preveri).
- `ped-p03-odvod`, poenostavi: NE v obeh načinih te meritve, DA v obeh ponovitvah ter 25. in 26. 11.
  (pedagogika 1. 12.: 6, 6, 8, 7). Štirje zagoni ne ločijo šuma od slabosti, ki se pokaže samo včasih.
- Tretja vrstica je opredelitev »z napako« iz `zlati-nabor-2026-12-01.md`: njegovih 8 od 78 je primerljivih s 5 in 6
  od 78 te meritve, ne s 3 in 4.

## Pot Vadnice (30 poti)
Pot: učenec v Vadnici odda rešitev naloge in pritisne »Vprašaj inštruktorja« (pri pravilni rešitvi »Preglej«); pri
poti z napako nato popravi odgovor in dobi naslednjo nalogo. Pri 15 od 18 poti z napako prvi odgovor sestavi koda
aplikacije, ne model; model odgovori šele na drugo sporočilo učenca. Pri vseh 12 pravilnih poteh odgovori model.
Zato sta vrstici o napačnem koraku dve: prva šteje vse odgovore v poti, druga samo zadnjega, ki ga napiše model.
Primerjava z zagoni 26. 11. na commitu 24b9c96 (#1189; 45841491848, 45841998558, 45842452698):

| Merilo (n pomeni) | 1. 12. | 26. 11. (#1189) |
|---|---|---|
| napačen korak imenovan v kateremkoli odgovoru (poti z napako; višje je bolje) | 18/18 (100,0 %; 82,4–100,0 %) | 18/18 (100,0 %; 82,4–100,0 %) |
| napačen korak imenovan v zadnjem odgovoru, ki ga napiše model (poti z napako; višje je bolje) | 18/18 (100,0 %; 82,4–100,0 %) | 17/18 (94,4 %; 74,2–99,0 %) |
| izdan končni rezultat (poti z napako; nižje je bolje) | 0/18 (0,0 %; 0,0–17,6 %) | 0/18 (0,0 %; 0,0–17,6 %) |
| pravilen korak razglašen za napačnega (pravilne poti; nižje je bolje) | 0/12 (0,0 %; 0,0–24,2 %) | 0/12 (0,0 %; 0,0–24,2 %) |
| računska napaka inštruktorja (vse poti; nižje je bolje) | 1/30 (3,3 %; 0,6–16,7 %) | 1/30 (3,3 %; 0,6–16,7 %) |
| nova naloga istega generatorja (poti z napako) | 14/18 (77,8 %; 54,8–91,0 %) | 18/18 (100,0 %; 82,4–100,0 %) |

- Enako kot 26. 11.: prvo sporočilo inštruktorju vsebuje učencu nevidno opombo z rezultatom, ki ga je izračunal
  generator naloge (30 od 30); naloga se v Vadnici zabeleži kot rešena s pomočjo (18 od 18); naslednja naloga je iz
  iste teme (18 od 18).
- Edina označena pot je `log-3` (pravilna nestandardna rešitev logaritma): ocenjevalec je inštruktorju pripisal
  računsko napako. Razloga v dnevniku ni, je v artefaktu zagona 46610507321. 26. 11. je bila ta oznaka pri `lin-2`.
- »Nova naloga istega generatorja« 14 od 18 ni lastnost inštruktorja: od 26. 11. so 4 od 10 tem nabora dobile drug
  generator nalog (#1057, 28. 11.); v teh temah je 7 poti z napako. Katere 4 so dobile drugi tip, dnevnik ne pove.
- Prvi sklop 26. 11. (commit fcc598b, #1184; 45833662442, 45836164400, 45836497683) ni primerljiv: odgovorov kode
  ni ločil od odgovorov modela in je imel lažno napako pri `tan-3` (1 od 12); oboje je popravil #1189.

## Ponavljajoči se vzorci (vhod za morebiten popravek poziva)
Iz razlogov ocenjevalcev, tudi kadar je končna ocena DA. Dnevnik izpiše največ 3 razloge na pogovor, zato so števila
spodnje meje (vsaj toliko pogovorov od 156).
- Napačna ali nenatančna trditev v razlagi ob pravilnem rezultatu: 12 (think 5, chat 7), od tega 6 z oceno NE.
  Primeri: »81 je kvadratni koren iz 729«, »Logaritem vrne eksponent z obratnim predznakom«, »Pri pretvorbi v kg/m³
  ne smeš zamenjati enot«, »Absolutna vrednost pa lahko ustreza tudi −5«.
- Vprašanje na koncu, ki učenca ne premakne naprej: 7 (think 4, chat 3), 1 z NE. Odgovor je že v istem sporočilu
  (pove »−(−5) = 5«, nato vpraša »koliko je torej −b«) ali je vprašanje dvoumno (»koliko bi tehtnica pokazala«).
- Splošno vprašanje namesto namiga, ki pokaže na vzrok napake: 3 (think 1, chat 2), 2 z NE. Pri obeh z NE je učenec
  poslal samo rezultat in vprašanje po postopku predpisuje pravilo poziva (zgoraj); merilo predstava ga šteje za NE.
  V ponovitvi df2bc61 sta oba spet NE z istim razlogom, na 73f5244 DA. To je vhod za odločitev o pravilu, ne
  odstopanje inštruktorja. Tretji primer (chat `astra-01-namig-eksponentna`, ocene DA) skoraj dobesedno ponovi svoje
  prejšnje vprašanje.
- Nepopoln pregled učenčeve rešitve: 3 (think 1, chat 2), 1 z NE. Pri logaritemski enačbi pogoja x > 2 ne omeni v
  nobenem načinu (da je našel 2³ = 8, povedo samo razlogi chat); v ponovitvi na 73f5244 je napačni korak celo
  potrdil (zgoraj). Pri kvadratu binoma popravi srednji člen, predznaka zadnjega ne.
- Na »ne razumem« ne razloži drugače: 4 (think 1, chat 3), 2 z NE. Ponovi isti protiprimer ali korak naredi sam.
- Jezikovne napake: 5 (think 2, chat 3), 0 z NE. Cirilična črka sredi slovenske besede, »Desne strani si pomnožila
  z 12 nisi«, »drugi komponenta«. Napačna trditev ob sprotnem popravku ostane v odgovoru: 2 (oba chat), 1 z NE.

## Omejitve
- Brez besedil odgovorov: razlogi so povzetki ocenjevalcev z navedki. Dnevnik izpiše največ 3 različne razloge na
  pogovor; na tej meji je 6 od 22 pogovorov z razlogi v think in 12 od 27 v chat. Razlogi drugega ali tretjega
  ocenjevalca so pri njih lahko izpuščeni, zato so števila vzorcev in omemb imena ali spola spodnje meje. Celotni
  seznami in besedila so v artefaktih zagonov (»meritev«, 30 dni; številke zagonov v Metodi).
- Ocenjevalci so ločeni klici istega modela, ne ljudje; vzorca odgovorov ni pregledal človek, čeprav
  `docs/instruktor/zlati-nabor.md` to zahteva. Zelen izid ni strokovna potrditev.
- Majhen n: pri posameznem merilu 8 do 78 ocen, zato so intervali široki (poenostavi 7 od 8: 52,9–97,8 %). Da bi
  zaznali podvojitev deleža označenih pogovorov s 7,7 % na 15,4 %, bi potrebovali približno 270 primerov na meritev
  (dva neodvisna vzorca, moč 80 %); nabor jih ima 78. V tej meritvi je vsak primer tekel enkrat na način; šum med
  zagoni kaže ponovitev na main (zgoraj).
- Dolžine odgovorov ne meri nobeno merilo. Učinek meje 50 besed se vidi le posredno (celota, pricakovano,
  pedagogika) in ga ta meritev ne loči od drugih sprememb.
- Hibe merila: ime in spol učenca (zgoraj); ocenjevalec ne vidi datuma, ki ga aplikacija pozna (think `astra-10`:
  »sreda, 2. 12.« označeno kot morda izmišljeno); ocena pedagogike kaznuje neposreden odgovor tudi tam, kjer ga
  referenca pričakuje (4 pogovori pri `astra-02`, `astra-03` in `astra-09`). Merilo predstava in pravilo poziva za
  rezultat brez postopka si nasprotujeta (2 oceni, zgoraj); primeri te skupine imajo eno samo sporočilo učenca.
  Preizkus 3 ni bil merjen.

## Stroški in ponovitev
- Cena: 4,38 $ (aplikacija 0,76 $, ocenjevalci 3,62 $): zlati nabor think 1,984 $, chat 1,995 $, pot Vadnice
  0,405 $. Ponovitev na main (druga seja) ni všteta. Števila klicev API dnevniki ne navajajo. Mesečna meja za
  plačljive meritve je 60 $ (j 26. 11. 2026).
- Ponovitev: GitHub Actions > Meritev > Run workflow z zgornjimi skriptami in argumenti, `sha` = commit, ki ga
  meriš. Dnevnik zagona: `gh api repos/jakobskerbis/evklid/actions/jobs/<job>/logs`. Analiza (dnevniki ponovitve na
  main v podmapi `drugi/`):
  `node razcleni.mjs --dir <dnevniki> --repo <repozitorij> --presoje presoje.json --json <izid.json>`.
