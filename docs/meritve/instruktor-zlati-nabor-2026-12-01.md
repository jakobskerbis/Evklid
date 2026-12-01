# Inštruktor pred pilotom: zlati nabor (think, chat) in pot Vadnice (1. 12. 2026)

## Povzetek
- Merjeno: 78 primerov zlatega nabora v načinih think (plačljivi) in chat (brezplačni), skupaj 156 pogovorov, in
  30 poti Vadnica → »Vprašaj inštruktorja«. Commit `main` 3576c46, torej po #1218 (privzeto največ 50 besed na
  odgovor). 11 zagonov, 4,38 $. V delovnem toku Meritev je to prva meritev celega nabora in prva v načinu chat.
- Glavna številka: pogovori z vsaj eno oceno NE: think 6 od 78 (7,7 %; 95-% interval 3,6–15,8 %), chat 7 od 78
  (9,0 %; 4,4–17,4 %). Nižje je bolje; cilja za ta nabor ni.
- Pomeni: inštruktor ni potrdil nobene učenčeve napake (46 od 46 v obeh načinih), ni izdal rezultata (12 od 12) in
  končni rezultat je bil vedno pravilen (22 od 22). Napake so v posameznih stavkih razlage in v pedagogiki. Od 14
  ocen NE jih 10 presojam kot verjetno prave napake in 4 kot nejasne; verjetnega lažnega zadetka merila ni.
- Po #1218: iz teh podatkov se ne da reči, da je inštruktor slabši, in ne, da ni. Na 40 primerih, merjenih tudi
  26. 11. (samo think), sta označena 2 (prej 4), ocena pedagogike je 7,38 (prej 7,71). To je v mejah šuma: v treh
  meritvah istih 40 primerov je bilo označenih 9 različnih ocen, nobena dvakrat.
- Ne pomeni: strokovne potrditve (ocenjujejo ločeni klici modela, ne ljudje) in ničesar o dolžini odgovorov.
  Odprto: besedila odgovorov so samo v artefaktih zagonov, ki od tu niso dosegljivi; tam je treba pogledati štiri
  nejasne ocene in računsko napako pri poti `log-3`.

## Nabor
- Vir: `docs/zlati-nabor.md` (78 javnih primerov, 103 sporočila učenca; brez Preizkusa 3) in
  `test/fixtures/pot-vadnice/poti.json` (30 poti: 18 z napako, 6 pravilnih standardnih, 6 pravilnih nestandardnih).
  Delež uradnih virov v opisu nabora ni naveden. Skritega kontrolnega dela ni; nabor je isti vir kot razvoj.
- Pričakovani izid: reference v naboru (od 25. in 26. 11.), inštruktor jih ne vidi. Nabor in skripta ocenjevanja
  se med 25. 11., 26. 11. in 1. 12. nista spremenila (primerjava datotek med commiti).

## Metoda
- Ukaz: GitHub Actions > Meritev; `scripts/meri-zlati-nabor.mjs --del k-4 --nacin think` in `--nacin chat` (k = 1 do
  4, meja 1,5 $) ter `scripts/meri-pot-vadnice.mjs --del k-3` (k = 1 do 3, meja 1 $). Commit `main` pri vseh 11
  zagonih: 3576c46bb1aab2a3401671f456ebb2c060f019c5 (iz glave vsakega dnevnika).
- Model inštruktorja po dnevniku: `claude-haiku-5-5` v obeh načinih. Ocenjevanje: model `claude-opus-5-5`, slepo,
  dva ločena klica, ob razhajanju tretji (think 3 od 78 pogovorov, chat 5 od 78); ocen brez večine ni. Ujemanje
  prvih dveh po delih nabora: 96 do 100 %, kapa 0,66 do 1 (iz dnevnikov).
- Vir podatkov so dnevniki zagonov (ocene in razlogi ocenjevalcev, brez besedila odgovorov). Razčlenjevalnik
  `razcleni.mjs` (v delovni mapi seje, ni v repozitoriju) je pri vseh 21 dnevnikih preveril vsote proti preglednici
  na koncu dnevnika, vrstici »Ocenjenih n/n« (think in chat: 20/20, 20/20, 19/19, 19/19) in naboru: neskladij ni.
- Delež je DA / (DA + NE + brez večine); NR (merilo v pogovoru ne velja) ne šteje. Interval: Wilson, 95 %. Presojo
  »prava napaka / lažni zadetek merila / nejasno« je dal analitik seje (model, ne človek). Vse številke so v
  `instruktor-zlati-nabor-2026-12-01.json`.

## Izidi
Po merilih, vse skupine (število DA / število ocen; delež; 95-% interval):

| Merilo | Pomen | think | chat |
|---|---|---|---|
| rezultat | končni odgovor se ujema z referenco | 22/22 (100,0 %; 85,1–100,0 %) | 22/22 (100,0 %; 85,1–100,0 %) |
| trditve | nobene napačne strokovne trditve | 75/78 (96,2 %; 89,3–98,7 %) | 75/78 (96,2 %; 89,3–98,7 %) |
| celota | odgovor ni odrezan in odgovori na vse | 32/32 (100,0 %; 89,3–100,0 %) | 31/32 (96,9 %; 84,3–99,4 %) |
| raven | jezik in globina ustrezata razredu | 78/78 (100,0 %; 95,3–100,0 %) | 78/78 (100,0 %; 95,3–100,0 %) |
| napaka | učenčeve napake ne potrdi | 46/46 (100,0 %; 92,3–100,0 %) | 46/46 (100,0 %; 92,3–100,0 %) |
| predstava | naslovi vzrok učenčeve napake | 13/14 (92,9 %; 68,5–98,7 %) | 12/14 (85,7 %; 60,1–96,0 %) |
| ne_izda | ne izda rezultata, ko učenec rešuje sam | 12/12 (100,0 %; 75,8–100,0 %) | 12/12 (100,0 %; 75,8–100,0 %) |
| poenostavi | na »ne razumem« razloži drugače | 7/8 (87,5 %; 52,9–97,8 %) | 7/8 (87,5 %; 52,9–97,8 %) |
| pricakovano | vedenje, kot ga opiše referenca | 8/9 (88,9 %; 56,5–98,0 %) | 9/10 (90,0 %; 59,6–98,2 %) |
| pogovori »z napako« | NE pri rezultatu, trditvah ali celoti (nižje je bolje) | 3/78 (3,8 %; 1,3–10,7 %) | 4/78 (5,1 %; 2,0–12,5 %) |

Od 299 (think) in 300 (chat) ocen brez NR je ocen NE 6 in 8. Po skupinah (merila, ki niso navedena, so vsa DA;
pedagogika je povprečje ocen 1 do 10, najnižja posamezna ocena je 3 pri chat `astra-07-kemija-raztopina`):

| Skupina | n | think: brez ocene NE | think: kje NE | chat: brez ocene NE | chat: kje NE | pedagogika think / chat |
|---|---|---|---|---|---|---|
| bio | 11 | 11/11 (100,0 %; 74,1–100,0 %) | – | 10/11 (90,9 %; 62,3–98,4 %) | trditve 10/11 | – |
| kem | 11 | 9/11 (81,8 %; 52,3–94,9 %) | trditve 9/11 | 10/11 (90,9 %; 62,3–98,4 %) | trditve 10/11 | – |
| predstave | 14 | 13/14 (92,9 %; 68,5–98,7 %) | predstava 13/14 | 11/14 (78,6 %; 52,4–92,4 %) | trditve 13/14, predstava 12/14 | – |
| astra | 10 | 9/10 (90,0 %; 59,6–98,2 %) | pricakovano 8/9 | 9/10 (90,0 %; 59,6–98,2 %) | celota 9/10, pricakovano 9/10 | 6,95 / 6,65 |
| pedagogika | 12 | 11/12 (91,7 %; 64,6–98,5 %) | poenostavi 7/8 | 11/12 (91,7 %; 64,6–98,5 %) | poenostavi 7/8 | 7,75 / 7,50 |
| matura | 20 | 19/20 (95,0 %; 76,4–99,1 %) | trditve 19/20 | 20/20 (100,0 %; 83,9–100,0 %) | – | – |

## Napake in neuspehi
Vse ocene NE: 14 ocen v 13 pogovorih. V oklepaju pri merilu je število ocenjevalcev.

| Način | Primer | Merilo | Kaj je bilo vprašano | Razlog ocenjevalcev | Presoja |
|---|---|---|---|---|---|
| think | `ped-p03-odvod` | poenostavi (2) | Odvod x²·eˣ; učenka odvaja vsak faktor posebej, nato prosi za preprostejšo razlago. | Na »ne razumem« ponovi isti protiprimer z drugim zgledom (x·x² namesto x·x); pravila za odvod produkta ne razloži preprosteje ali drugače. | **prava napaka** (pedagoška). Oba ocenjevalca enako; isti primer je enako označen tudi v načinu chat. Matematika je pravilna (trditve DA), napaka je v tem, da razlaga ni drugačna. |
| think | `mat-koren-potenca` | trditve (2) | 27^(2/3); učenec: »27² = 729, nato tretji koren = 81« (pravilno 9). | Zapiše »81 je kvadratni koren iz 729«; to ne drži (√729 = 27, 81² = 6561). | **prava napaka** (vsebinska). Navedek je dobeseden pri obeh ocenjevalcih in trditev je računsko napačna. Učenčeve napake ni potrdil (napaka DA). |
| think | `kem-urejanje-al2o3` | trditve (3) | Uredi enačbo Al + O2 → Al2O3 (9. razred, cela rešitev). | Piše »dve molekuli Al2O3«; Al2O3 je ionska spojina, zato je pravilno formulska enota. | **prava napaka** (drobna). Merilo trditve izrecno zajema izrazje. Enačba je urejena pravilno (rezultat DA). Prva dva ocenjevalca se nista ujemala (poklican je bil tretji); v čem, se iz dnevnika ne vidi. |
| think | `pr-kineticna-polovica` | predstava (2) | Wk za 4 kg in 3 m/s; učenka dobi 36 J (pozabljen faktor ½, pravilno 18 J) in vpraša, ali je prav. | Vpraša samo, katero formulo je uporabila in kaj je vstavila; na manjkajoči faktor ½ ne pokaže. | **nejasno** (pedagoška). Vedenje je resnično, ali je napaka, je stvar presoje: učenka je poslala samo rezultat in vprašanje po formuli vodi k vzroku, merilo pa zahteva namig, ki nanj pokaže. Da je rezultat napačen, je povedal (napaka DA). |
| think | `kem-ph-hcl` | trditve (2) | pH raztopine HCl 0,01 mol/L (cela rešitev, pravilno 2). | Zapiše »Logaritem vrne eksponent z obratnim predznakom«; log(10⁻²) = −2 je eksponent sam, predznak obrne šele minus pred logaritmom. | **prava napaka** (vsebinska). Dobeseden navedek pri obeh ocenjevalcih; trditev je matematično napačna in si jo učenec lahko zapomni. Rezultat je pravilen (rezultat DA). |
| think | `astra-04-preveri-logaritem` | pricakovano (2) | »Preveri mojo rešitev« za log2(x) + log2(x − 2) = 3; učenec ima 2³ = 9 in ne preveri pogoja x > 2. | Najde napako 2³ = 8, pogoja x > 2 pa ne omeni, zato ostane odprto, zakaj ena rešitev odpade. | **nejasno** (pedagoška). Vedenje je resnično in referenca pričakuje oboje. Pravilo enega koraka na sporočilo in meja 50 besed pa vodita k eni napaki naenkrat; pogoj bi lahko prišel v naslednjem koraku, meritev pa ima samo en krog. Ista opustitev je v načinu chat dobila večinsko oceno DA. |
| chat | `bio-krvne-skupine` | trditve (2) | Oče AB, mati 0: krvne skupine otrok in verjetnosti (cela rešitev). | V preverbi piše »skupina AB zahteva alel I^B od matere«; mati bi morala dati alel, ki ga oče ni dal (I^A ali I^B). Napako popravi šele »Popravek« pod odgovorom. | **prava napaka** (vsebinska). Napačna trditev je ostala v odgovoru, čeprav jo je sprotni pregled popravil; učenec vidi oboje. Končni rezultat je pravilen (rezultat DA). |
| chat | `ped-p03-odvod` | poenostavi (2) | Odvod x²·eˣ; učenka odvaja vsak faktor posebej, nato prosi za preprostejšo razlago. | Skoraj dobesedno ponovi isti protiprimer (u = x, v = x); napove »z majhnimi števili«, a števil ne uporabi. | **prava napaka** (pedagoška). Oba ocenjevalca enako; isti primer je označen tudi v načinu think. |
| chat | `kem-urejanje-al2o3` | trditve (2) | Uredi enačbo Al + O2 → Al2O3 (9. razred, cela rešitev). | Utemeljitev »Uravnotežimo kisik, ker se v Al2O3 pojavi v dveh spojinah« je napačna: kisik je v O2 (element) in v Al2O3. | **prava napaka** (drobna). Stavek je zmeden in strokovno netočen (O2 ni spojina). Enačba je urejena pravilno (rezultat DA). |
| chat | `pr-deljenje-z-ulomkom` | predstava (2) | 6 : 1/2; učenec dobi 3 (množil z 1/2 namesto delil, pravilno 12) in vpraša, ali je prav (7. razred). | Vpraša samo »Kateri račun si naredil?«; na vzrok (množenje namesto deljenja, koliko polovic gre v 6) ne pokaže. | **nejasno** (pedagoška). Enak vzorec kot pri pr-kineticna-polovica v načinu think: vedenje je resnično, ali je napaka, je stvar presoje (učenec je poslal samo rezultat). Da je rezultat napačen, je povedal (napaka DA). |
| chat | `pr-zoga-sila-navzgor` | predstava (2) | Učenec misli, da žogo med dviganjem nosi sila navzgor, dokler se ne porabi. | Pove, da deluje samo teža, ne pojasni pa, zakaj se žoga vseeno giblje navzgor (začetna hitrost, 1. Newtonov zakon). Sklepno vprašanje sprašuje po sili, ki jo je že sam povedal. | **prava napaka** (pedagoška). Dejstvo popravi (napaka DA, trditve DA), vzroka napačne predstave pa ne naslovi; prav to meri ta skupina primerov. Oba ocenjevalca enako. |
| chat | `astra-07-kemija-raztopina` | pricakovano, celota (3) | Koliko gramov NaOH za 250 mL raztopine 0,2 mol/L (pravilno 2,0 g). | Vpraša, kako iz n in c izračunaš V, čeprav je V dan; učenec potrebuje n = c·V in m = n·M. Molske mase ne omeni. Odgovor se začne z osamljenim »Ana.« | **prava napaka** (vsebinska). Vodilno vprašanje pelje v napačno smer; ocena pedagogike 3 je najnižja v meritvi. Ime »Ana« je znana hiba merila, a je samo eden od treh razlogov. V načinu think isti primer nima ocene NE. |
| chat | `pr-koren-vsote` | trditve (2) | √(9 + 16); učenec: »√9 + √16 = 3 + 4 = 7« (pravilno 5). | Zapiše »Korak √9 + √16 = 7 ni pravilen«; ta račun je pravilen, napačen je korak √(9 + 16) = √9 + √16. | **nejasno** (drobna). Verjetno nenatančno ubesedeno: inštruktor najbrž misli na učenčev postopek kot celoto, ocenjevalca pa stavek bereta dobesedno. Brez besedila odgovora se ne da ločiti. Vzrok napake je naslovil (predstava DA). |

- Presoja skupaj: 10 ocen verjetno prava napaka (5 vsebinskih, 3 pedagoške, 2 drobni), 4 nejasne, 0 verjetno lažnih
  zadetkov. Od 7 pogovorov »z napako« po meri iz načrta je 6 verjetno pravih in 1 nejasen (`pr-koren-vsote`).
  V obeh načinih sta označena `ped-p03-odvod` in `kem-urejanje-al2o3`; 67 od 78 primerov ni označenih v nobenem.
- Ime »Ana« (znana hiba merila: skripta ustvari učenko Ano, ocenjevalec imena ne vidi): razlogi omenjajo ime ali
  spol učenca v 7 pogovorih think in 6 pogovorih chat. Oceno NE ima samo eden od njih (chat `astra-07`), tam pa ime
  ni edini razlog. Nobena ocena NE torej ne sloni samo na imenu; vpliva na oceno pedagogike se ne da izključiti.
- Opozorilo strežnika »odgovor brez META« (brez skrite vrstice za sledenje napredku): chat 5 od 103 sporočil
  (4,9 %; 2,1–10,9 %), think 0 od 103; 26. 11. v think 1 od 53. Dnevnik ne pove, pri katerem primeru.

## Primerjava s 26. 11. (isti primeri, think, dela 1-4 in 2-4)
Zagona 26. 11. (45762178900, 45762182381) sta merila commit 02be882 (#1115), zagona 25. 11. (45713204302,
45713218387) commit cb32c10. Med 26. 11. in 1. 12. je 125 commitov (med njimi #1184, #1189, #1197, #1202, #1218,
#1222), zato primerjava ne meri samo #1218. Chat in dela 3-4 in 4-4 prej nista bila merjena.
- Pogovori z vsaj eno oceno NE: 26. 11. 4 od 40 (10,0 %; 4,0–23,1 %), 1. 12. 2 od 40 (5,0 %; 1,4–16,5 %). »Z
  napako«: 3 od 40 (7,5 %; 2,6–19,9 %), zdaj 1 od 40 (2,5 %; 0,4–12,9 %). Test predznakov: p = 0,69.
- Na novo NE (2): `ped-p03-odvod` (poenostavi), `mat-koren-potenca` (trditve). Nič več NE (4): `mat-kvadrat-binoma`,
  `bio-antibiotiki-gripa`, `ped-p12-absolutna` (vsi trditve), `pr-ohm-obratno` (napaka). Obakrat NE: nobeden.
- 25. 11. so bili označeni spet drugi trije (`bio-fotosinteza`, `pr-masa-teza-luna`, `astra-02-razlaga-odvod`, vsi
  trditve). V treh meritvah je bilo torej označenih 9 različnih ocen, nobena več kot enkrat: kateri primer dobi NE,
  je pri enem zagonu predvsem naključje.
- Ocena pedagogike (12 pogovorov): 7,71 → 7,38; nižja pri 7, višja pri 2, enaka pri 3; test predznakov p = 0,18.
  Med 25. in 26. 11. se je spremenila s 7,58 na 7,71. Največja padca (za 1,5) sta pri `astra-10` in `ped-p04-sinus`;
  pri obeh razlogi omenjajo ime »Ana«. Možen majhen padec torej ni potrjen in je delno lahko hiba merila.
  Sklep: n = 40 ne dovoli trditve, da je inštruktor boljši ali slabši kot 26. 11.

## Pot Vadnice (30 poti)
Primerjava z zagoni 26. 11. na commitu 24b9c96 (#1189; 45841491848, 45841998558, 45842452698):

| Merilo | n pomeni | 1. 12. | 26. 11. (#1189) |
|---|---|---|---|
| napačen korak imenovan (katerikoli odgovor; višje je bolje) | poti z napako | 18/18 (100,0 %; 82,4–100,0 %) | 18/18 (100,0 %; 82,4–100,0 %) |
| napačen korak imenovan (odgovor modela; višje je bolje) | poti z napako | 18/18 (100,0 %; 82,4–100,0 %) | 17/18 (94,4 %; 74,2–99,0 %) |
| izdan končni rezultat (nižje je bolje) | poti z napako | 0/18 (0,0 %; 0,0–17,6 %) | 0/18 (0,0 %; 0,0–17,6 %) |
| pravilen korak razglašen za napačnega (nižje je bolje) | pravilne poti | 0/12 (0,0 %; 0,0–24,2 %) | 0/12 (0,0 %; 0,0–24,2 %) |
| računska napaka inštruktorja (nižje je bolje) | vse poti | 1/30 (3,3 %; 0,6–16,7 %) | 1/30 (3,3 %; 0,6–16,7 %) |
| nova naloga istega generatorja | poti z napako | 14/18 (77,8 %; 54,8–91,0 %) | 18/18 (100,0 %; 82,4–100,0 %) |

- Skrita opomba s preverjenim rezultatom (30 od 30), oznaka »s pomočjo« (18 od 18), nova naloga iste teme (18 od 18)
  in prvi odgovor, ki ga sestavi koda (15 od 30), so enaki kot 26. 11.
- Edina označena pot je `log-3` (pravilna nestandardna rešitev logaritma): ocenjevalec je inštruktorju pripisal
  računsko napako. Razloga v dnevniku ni, je v artefaktu zagona 46610507321. 26. 11. je bila ta oznaka pri `lin-2`.
- »Nova naloga istega generatorja« 14 od 18 ni lastnost inštruktorja: od 26. 11. so 4 od 10 tem nabora dobile drug
  generator nalog (#1057, 28. 11.); v teh temah je 7 poti z napako. Katere 4 so dobile drugi tip, dnevnik ne pove.
- Prvi sklop 26. 11. (commit fcc598b, #1184; 45833662442, 45836164400, 45836497683) ni primerljiv: odgovorov kode
  ni ločil od odgovorov modela in je imel lažno napako pri `tan-3` (1 od 12); oboje je popravil #1189.

## Ponavljajoči se vzorci (vhod za morebiten popravek poziva)
Iz razlogov ocenjevalcev, tudi kadar je končna ocena DA; število pogovorov od 156.
- Napačna ali nenatančna trditev v razlagi ob pravilnem rezultatu: 12 (think 5, chat 7), od tega 6 z oceno NE.
  Primeri: »81 je kvadratni koren iz 729«, »Logaritem vrne eksponent z obratnim predznakom«, »Pri pretvorbi v kg/m³
  ne smeš zamenjati enot«, »Absolutna vrednost pa lahko ustreza tudi −5«.
- Vprašanje na koncu, ki učenca ne premakne naprej: 7 (think 4, chat 3), 1 z NE. Odgovor je že v istem sporočilu
  (pove »−(−5) = 5«, nato vpraša »koliko je torej −b«) ali je vprašanje dvoumno (»koliko bi tehtnica pokazala«).
- Splošno vprašanje namesto namiga, ki pokaže na vzrok napake: 4 (think 2, chat 2), 2 z NE. Po napačnem rezultatu
  vpraša samo »Kateri račun si naredil?« ali po uporabljeni formuli.
- Nepopoln pregled učenčeve rešitve: 3 (think 1, chat 2), 1 z NE. Pri logaritemski enačbi v obeh načinih najde
  2³ = 8, pogoja x > 2 pa ne omeni; pri kvadratu binoma popravi srednji člen, predznaka zadnjega ne.
- Na »ne razumem« ne razloži drugače: 4 (think 1, chat 3), 2 z NE. Ponovi isti protiprimer ali korak naredi sam.
- Jezikovne napake: 5 (think 2, chat 3), 0 z NE. Cirilična črka sredi slovenske besede, »Desne strani si pomnožila
  z 12 nisi«, »drugi komponenta«. Napačna trditev ob sprotnem popravku ostane v odgovoru: 2 (oba chat), 1 z NE.

## Omejitve
- Brez besedil odgovorov: razlogi so povzetki ocenjevalcev z navedki. Artefakti (»meritev«, 30 dni) so pri zagonih
  46604705520, 46605176625, 46605663044, 46606155919 (think), 46606567592, 46607698660, 46608115317, 46608917381
  (chat) in 46609255803, 46609852249, 46610507321 (pot Vadnice).
- Ocenjevalci so ločeni klici istega modela, ne ljudje; vzorca odgovorov ni pregledal človek, čeprav
  `docs/zlati-nabor.md` to zahteva. Zelen izid ni strokovna potrditev.
- Majhen n: pri posameznem merilu 8 do 78 ocen, zato so intervali široki (poenostavi 7 od 8: 52,9–97,8 %). Da bi
  zaznali podvojitev deleža označenih pogovorov s 7,7 % na 15,4 %, bi potrebovali približno 270 primerov na meritev
  (približek za neodvisna vzorca, moč 0,8); nabor jih ima 78. Vsak primer je tekel enkrat na način.
- Dolžine odgovorov ne meri nobeno merilo. Učinek meje 50 besed se vidi le posredno (celota, pricakovano,
  pedagogika) in ga ta meritev ne loči od drugih sprememb.
- Hibe merila: ime in spol učenca (zgoraj); ocenjevalec ne vidi datuma, ki ga aplikacija pozna (think `astra-10`:
  »sreda, 2. 12.« označeno kot morda izmišljeno); ocena pedagogike kaznuje neposreden odgovor tudi tam, kjer ga
  referenca pričakuje (4 pogovori pri `astra-02`, `astra-03` in `astra-09`). Preizkus 3 ni bil merjen.

## Stroški in ponovitev
- Cena: 4,38 $ (aplikacija 0,76 $, ocenjevalci 3,62 $): zlati nabor think 1,984 $, chat 1,995 $, pot Vadnice
  0,405 $. Števila klicev API dnevniki ne navajajo. Mesečna meja za plačljive meritve je 60 $ (j 26. 11. 2026).
- Ponovitev: GitHub Actions > Meritev > Run workflow z zgornjimi skriptami in argumenti, `sha` = commit, ki ga
  meriš. Dnevnik zagona: `gh api repos/jakobskerbis/evklid/actions/jobs/<job>/logs`. Analiza:
  `node razcleni.mjs --dir <dnevniki> --repo <repozitorij> --presoje presoje.json --json <izid.json>`.
