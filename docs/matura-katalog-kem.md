# Matura iz kemije: katalog in lekcije

Vir: *Predmetni izpitni katalog za splošno maturo – kemija* (RIC, določil Strokovni svet RS za splošno izobraževanje
17. 6. 2021, uporablja se od spomladanskega roka 2023; po RIC-ovem pregledu *Maturitetni izpitni katalog za splošno
maturo 2027* je podlaga za izpit tudi v letu 2027), poglavje 4 »Izpitne vsebine in cilji« in poglavje 6
»Laboratorijske vaje«. Vsebine in cilji so povzeti po vrsti in s parafrazo besedila kataloga; ta preglednica ni
nadomestilo za katalog. Primerov nalog iz poglavja 5 ne povzemamo.

**Izpit (poglavje 3).** Ena raven. Izpitna pola 1: 90 minut, 35 nalog izbirnega tipa (22 iz splošne in anorganske,
13 iz organske kemije), 35 % ocene. Izpitna pola 2: 90 minut, 15 nalog zaprtega in polodprtega tipa (10 splošna in
anorganska, 5 organska, po 2–6 točk), 45 % ocene. Pripomočki: računalo, priloga je periodni sistem. Notranji del:
laboratorijske vaje s poročili, 20 % ocene (1. sklop 12 ur, 2. sklop 8 ur; vsaj 6 ur organske kemije).

**Splošno in posebno znanje.** Katalog v poglavju 4 pove, da zunanji del preverja »splošno in posebno znanje«,
laboratorijske vaje pa še izbirno, vendar v preglednicah poglavja 4 nobene vsebine ali cilja ne označi kot posebno
znanje: v PDF-ju ni posebnih znakov, poševni tisk je uporabljen le za simbol konstante *K*, krepki tisk le za naslove
vsebin (preverjeno s `pdftohtml -xml` na straneh 11–25). Zato preglednice tu nimajo stolpca »posebno«; vse postavke
veljajo za vse kandidate.

**Številčenje.** Sklopi 4.1–4.20 so številke kataloga. Katalog ciljev ne številči; oznaka 4.x.n je naša (n-ti cilj
sklopa po vrstnem redu v katalogu) in služi le za sklicevanje v razdelkih »Vrzeli za 4. letnik« in »Načrt
dopolnitev (10. 12. 2026)«.

**Lekcija.** Pot do lekcije v `content/lessons/` brez `.md`. Ocenjene so lekcije KEM-SS-1 do KEM-SS-4 (42 lekcij;
ob prvi oceni 34; 39. je nova lekcija `KEM-SS-1/kristali-in-trdne-snovi` iz paketa K7, `stanje: preverjeno` po treh pregledih Opus;
40. je nova lekcija `KEM-SS-3/mehanizmi-organskih-reakcij` iz paketa K21, `stanje: preverjeno` po treh pregledih Opus;
41. je nova lekcija `KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi` iz paketa K28, `stanje: preverjeno` po treh pregledih Opus;
42. je nova lekcija `KEM-SS-3/aminokisline-in-beljakovine` iz paketa K29, `stanje: osnutek`).
KEM-OS-8/9 (osnovna šola) in KEM-TEK-SS (tekmovalni sklop za Preglovo priznanje in olimpijado, ni del poti splošne
gimnazije) sta navedena le, kadar sta edino pokritje.

**Pokritost.**
- »da« – razloženo v lekciji v obsegu gimnazije, z vsaj enim rešenim primerom ali vprašanjem v »Preveri se« na ravni
  mature (pri računskih ciljih obvezno računski primer ali vprašanje);
- »delno – …« – omenjeno ali razloženo le deloma; opomba pove, kaj točno manjka;
- »manjka« – v nobeni lekciji KEM-SS ni razloženo;
- »OŠ« – razloženo le na ravni osnovne šole (KEM-OS-8/9).

Pokritost sta ocenila dva pregledovalca (Opus) z branjem lekcij (26. 11. 2026).

Ocena je bila narejena z branjem lekcij (iskanje pojmov z `grep` in branje razdelkov »Razlaga«, »Rešeni primeri«,
»Drugače« in »Preveri se«), 25. 11. 2026. Pri dvomu je postavka ocenjena kot »delno«.

**Ponovna ocena (10. 12. 2026).** Po prvi oceni so bile dodane štiri lekcije: `KEM-SS-1/topnost-in-sestava-raztopin`,
`KEM-SS-2/elektroliti-in-ionske-reakcije`, `KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine` in
`KEM-SS-4/anorganske-snovi-v-industriji-in-okolju` (10. 12. 2026 po treh pregledih Opus `stanje: preverjeno`, PR #1459). Vse postavke z oceno »delno«,
»manjka« ali »OŠ«, ki bi jih nova lekcija lahko pokrila, je ponovno ocenil Opus z branjem teh lekcij po istih merilih
(10. 12. 2026); »da« le, če ima postavka v lekciji tudi rešeni primer ali vprašanje v »Preveri se«, sicer »delno«.
Nova lekcija je dodana kot vir tudi pri postavkah »da«, ki jih očitno dopolni. Ocene drugih postavk so iz 25. in
26. 11. 2026. Vse vsote so preštete iz preglednic s skripto, ne ročno.


## Povzetek pokritosti

Postavk (ciljev kataloga): 244. Pokrito (»da«): 226 (92,6 %), delno: 10 (4,1 %), manjka: 6 (2,5 %), snov OŠ: 2 (0,8 %).
Po novi lekciji K28, pred novo lekcijo K29: da 217 (88,9 %), delno 15 (6,1 %), manjka 10 (4,1 %), OŠ 2 (0,8 %).
Po novi lekciji K21, pred novo lekcijo K28: da 210 (86,1 %), delno 18 (7,4 %), manjka 14 (5,7 %), OŠ 2 (0,8 %).
Po novi lekciji K7, pred novo lekcijo K21: da 204 (83,6 %), delno 23 (9,4 %), manjka 15 (6,1 %), OŠ 2 (0,8 %).
Po vseh 22 dopolnitvah, pred novo lekcijo K7: da 195 (79,9 %), delno 30 (12,3 %), manjka 17 (7,0 %), OŠ 2 (0,8 %).
Po dopolnitvah K22, K24 in K25, pred K26, K27 in K30: da 187 (76,6 %), delno 38 (15,6 %), manjka 17 (7,0 %), OŠ 2 (0,8 %).
Po dopolnitvah K18 in K19, pred K22, K24 in K25: da 176 (72,1 %), delno 47 (19,3 %), manjka 19 (7,8 %), OŠ 2 (0,8 %).
Po dopolnitvah K14, K15, K16 in K17, pred K18 in K19: da 167 (68,4 %), delno 56 (23,0 %), manjka 19 (7,8 %), OŠ 2 (0,8 %).
Po dopolnitvah K11 in K13, pred K14, K15, K16 in K17: da 158 (64,8 %), delno 64 (26,2 %), manjka 20 (8,2 %), OŠ 2 (0,8 %).
Po dopolnitvah K5, K6, K10 in K12, pred K11 in K13: da 152 (62,3 %), delno 67 (27,5 %), manjka 23 (9,4 %), OŠ 2 (0,8 %).
Po dopolnitvah K2, K3, K8 in K9, pred K5, K6, K10 in K12: da 143 (58,6 %), delno 74 (30,3 %), manjka 23 (9,4 %), OŠ 4 (1,6 %).
Po ponovni oceni 10. 12. 2026, pred dopolnitvami K2, K3, K8 in K9: da 138 (56,6 %), delno 78 (32,0 %), manjka 24 (9,8 %), OŠ 4 (1,6 %).
Ob prvi oceni (25.–26. 11. 2026, 34 lekcij): da 115 (47,1 %), delno 86 (35,2 %), manjka 39 (16,0 %), OŠ 4 (1,6 %).

| Sklop | Postavk | da | delno | manjka | OŠ |
|---|---|---|---|---|---|
| 4.1 Uvod v varno eksperimentalno delo | 6 | 0 | 1 | 3 | 2 |
| 4.2 Delci (gradniki) snovi | 14 | 14 | 0 | 0 | 0 |
| 4.3 Povezovanje delcev (gradnikov) | 22 | 18 | 4 | 0 | 0 |
| 4.4 Množina snovi | 7 | 7 | 0 | 0 | 0 |
| 4.5 Kemijska reakcija | 18 | 18 | 0 | 0 | 0 |
| 4.6 Raztopine | 11 | 11 | 0 | 0 | 0 |
| 4.7 Hitrost kemijskih reakcij | 9 | 9 | 0 | 0 | 0 |
| 4.8 Kemijsko ravnotežje | 14 | 14 | 0 | 0 | 0 |
| 4.9 Ravnotežja v vodnih raztopinah | 24 | 24 | 0 | 0 | 0 |
| 4.10 Reakcije oksidacije in redukcije | 8 | 8 | 0 | 0 | 0 |
| 4.11 Elementi v periodnem sistemu | 3 | 3 | 0 | 0 | 0 |
| 4.12 Alkalijske kovine in halogeni | 8 | 8 | 0 | 0 | 0 |
| 4.13 Elementi in spojine v bioloških sistemih in sodobnih tehnologijah | 8 | 8 | 0 | 0 | 0 |
| 4.14 Zgradba in poimenovanje organskih spojin | 12 | 7 | 4 | 1 | 0 |
| 4.15 Osnove organskih reakcij | 6 | 6 | 0 | 0 | 0 |
| 4.16 Ogljikovodiki | 11 | 10 | 0 | 1 | 0 |
| 4.17 Halogenirani ogljikovodiki | 5 | 5 | 0 | 0 | 0 |
| 4.18 Organske kisikove spojine | 35 | 33 | 1 | 1 | 0 |
| 4.19 Organske dušikove spojine | 18 | 18 | 0 | 0 | 0 |
| 4.20 Polimeri | 5 | 5 | 0 | 0 | 0 |
| **Skupaj** | **244** | **226** | **10** | **6** | **2** |

Splošna in anorganska kemija (4.1–4.13): 152 postavk, da 142, delno 5, manjka 3, OŠ 2 (pred novo lekcijo K7 da 133, delno 12, manjka 5, OŠ 2; ob prvi oceni da 72, delno 51,
manjka 25, OŠ 4; pred dopolnitvami K2, K3, K8, K9 da 95, delno 43, manjka 10; pred K5, K6, K10, K12 da 100, delno 39, manjka 9, OŠ 4; pred K11, K13 da 109, delno 32, manjka 9, OŠ 2; pred K14–K17 da 115, delno 29, manjka 6, OŠ 2; pred K18, K19 da 124, delno 21, manjka 5, OŠ 2). Organska kemija (4.14–4.20): 92 postavk, da 84, delno 5, manjka 3 (pred novo lekcijo K29 da 75, delno 10, manjka 7; pred novo lekcijo K28 da 68, delno 13, manjka 11; pred novo lekcijo K21 da 62, delno 18, manjka 12; pred dopolnitvami K26, K27 in K30 da 54, delno 26, manjka 12; pred dopolnitvami K22, K24 in K25 da 43, delno 35,
manjka 14; nova lekcija organskega dela K21 je zaprla sklop 4.15 in postavko 4.16.4, nova lekcija K28 lipide v sklopu 4.18, nova lekcija K29 sklop 4.19). Nove lekcije so sklope 4.6, 4.9 in 4.11 skoraj ali povsem zaprle, dopolnitve K2, K3, K8 in K9 sklopa 4.2 in 4.4, K12 sklop 4.6, K10 in K11 sklop 4.5, K13 sklop 4.7, K14 sklop 4.8, K15 in K16 sklop 4.9, K17 sklop 4.10 ter K18 in K19 sklopa 4.12 in 4.13 povsem, K24 sklop 4.17, K30 pa sklop 4.20; nova lekcija K7 je v sklopu 4.3 zaprla kristale (4.3: da 18 od 22, prej 9). Najšibkejši je
zdaj sklop 4.1 (da 0 od 6), v sklopu 4.3 ostaja oblika molekul (K4); v organskem delu še hibridizacija in formule (4.14)
ter aromatske substitucije in fenoli (4.16, 4.18).

Laboratorijske vaje (poglavje 6.2, 37 naslovov): pokrito 25, delno 11, manjka 0, samo OŠ 1 (podrobno spodaj; pred K29
24, 12, 0, 1; pred K28 23, 13, 0, 1; pred K7 22, 14, 0, 1; ob prvi oceni 15, 18, 3, 1). Lekcije o pisanju poročila in o laboratorijskih veščinah iz poglavij 6.1 in 6.3 ni.

### Manjka

Postavke, ki jih ne razloži nobena lekcija KEM-SS (stanje 10. 12. 2026):

- **4.1** razlikovanje konstante in spremenljivke ter eksperimentalni pogoji (4.1.1); parametri izpostavljenosti
  nevarnim snovem (odmerek, trajanje, pogostost, način vstopa) (4.1.5); pomen LD50 (4.1.6).
- **4.14** hibridizacija ogljikovih atomov (4.14.2) (le v tekmovalnem KEM-TEK-SS/kemijska-vez-in-geometrija-molekul).
- **4.16** elektrofilne substitucije na benzenu (nitriranje, sulfoniranje, halogeniranje, alkiliranje, aciliranje) in
  imena produktov (4.16.9).
- **4.18** razlika med alkoholi in fenoli (4.18.3).

Od prve ocene so iz tega seznama izpadle (zdaj »da« ali »delno«) vse postavke sklopov 4.6, 4.9, 4.11 in 4.13 ter
4.3.13 (kristalinične in amorfne snovi), 4.2.12 (dopolnitev K3), 4.5.13, 4.5.15 in 4.5.16 (dopolnitev K11, zdaj »da«) ter 4.10.8 (dopolnitev K17, zdaj »da«), 4.17.3 (dopolnitev K24) in 4.18.14 (dopolnitev K25), obe zdaj »da«, ter 4.3.19 (diamant in grafit) in 4.3.22 (NaCl in CsCl), obe z novo lekcijo K7 zdaj »da«, ter 4.15.4 (substrat, reagent, intermediat), z novo lekcijo K21 zdaj »da«, ter 4.18.28 (umiljivi in neumiljivi lipidi), 4.18.32 (žarkost), 4.18.33 (steroidi) in 4.18.34 (površinsko aktivne snovi), z novo lekcijo K28 zdaj »da«, ter 4.19.5 (delitev aminokislin), 4.19.10 (kromatografija), 4.19.12 (izoelektrična točka) in 4.19.18 (esencialne aminokisline), z novo lekcijo K29 zdaj »da«.


## Po sklopih

### 4.1 Uvod v varno eksperimentalno delo

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Varno delo v šolskem laboratoriju* – 4.1.1 razlikuje konstanto in spremenljivko, definira eksperimentalne pogoje (temperatura, tlak) | – | manjka |
| 4.1.2 pozna osnovne laboratorijske pripomočke in jih zna uporabiti | `KEM-SS-2/titracija` | delno – opisani so le polnilna pipeta, bireta in erlenmajerica; pregled pripomočkov (merilna bučka, merilni valj, čaše, lij, hladilnik …) manjka |
| 4.1.3 pozna osnovne tehnike: tehtanje z digitalno tehtnico, merjenje prostornine, Bunsenov gorilnik, ločevanje zmesi | `KEM-OS-8/snovi-in-njihove-lastnosti` | OŠ – filtriranje, destilacija, izparevanje le na ravni OŠ; Bunsenov gorilnik, ekstrakcija, sublimacija, kromatografija manjkajo |
| *Osnove toksikologije* – 4.1.4 slikovne in črkovne oznake nevarnih snovi, piktogrami GHS | `KEM-OS-8/varno-delo-v-laboratoriju` | OŠ – piktogrami GHS, H- in P-stavki le na ravni OŠ |
| 4.1.5 parametri izpostavljenosti (odmerek, trajanje, pogostost, način vstopa) in ustrezna zaščitna oprema | – | manjka (zaščitna oprema le v KEM-OS-8) |
| 4.1.6 razume pomen LD50 | – | manjka |

### 4.2 Delci (gradniki) snovi

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Osnovni delci v atomu* – 4.2.1 razloži zgradbo atoma glede na porazdelitev mase in naboja | `KEM-SS-1/zgradba-atoma` | da |
| 4.2.2 določi število osnovnih delcev v atomih, ionih in molekulah | `KEM-SS-1/zgradba-atoma` | da |
| 4.2.3 prepozna proton, nevtron, elektron po relativnem naboju in masi | `KEM-SS-1/zgradba-atoma` | da |
| 4.2.4 pomen vrstnega in masnega števila | `KEM-SS-1/zgradba-atoma` | da |
| *Izotopi* – 4.2.5 definicija izotopa in razlike med izotopi | `KEM-SS-1/zgradba-atoma` | da |
| 4.2.6 izračuna relativno atomsko maso iz izotopske sestave | `KEM-SS-1/zgradba-atoma` | da – Primer 2 in dve vprašanji |
| *Zgradba elektronske ovojnice* – 4.2.7 elektronske konfiguracije atomov in ionov reprezentativnih elementov, daljši in krajši zapis (z žlahtnim plinom) ter grafični zapis | `KEM-SS-1/zgradba-atoma`, `KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine` | da – daljši zapis, ion (Primer 3) in predalčki (risba dušika); krajši zapis z žlahtnim plinom (Na [Ne] 3s¹, Cl, Cl⁻ kot [Ar]) z vprašanjem o Cl⁻ |
| 4.2.8 opredeli lupine, podlupine, orbitale in valenčne elektrone | `KEM-SS-1/zgradba-atoma` | da |
| 4.2.9 razlika med osnovnim in vzbujenim stanjem | `KEM-SS-1/zgradba-atoma` | da – osnovno in vzbujeno stanje poimenovani pri plamenski reakciji, Na [Ne] 3s¹ proti [Ne] 3p¹, vprašanje |
| *Periodičnost lastnosti* – 4.2.10 pomen period in skupin | `KEM-SS-1/periodni-sistem` | da |
| 4.2.11 spreminjanje atomskega polmera po periodah in skupinah | `KEM-SS-1/periodni-sistem`, `KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu` | da |
| 4.2.12 primerja velikost atomov in njihovih ionov | `KEM-SS-1/periodni-sistem` | da – »Polmer iona«: Na proti Na⁺, Cl proti Cl⁻ s polmeri, vprašanje |
| 4.2.13 nastanek ionov in povezava z ionizacijsko energijo | `KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu`, `KEM-SS-2/alkalijske-kovine-in-halogeni`, `KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine` | da – zaporedne ionizacijske energije in skok pri prvem notranjem elektronu (Ca tvori le Ca²⁺, Ti do +4) v `KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine`, vprašanje z vanadijem |
| 4.2.14 pomen ionizacijske energije, spreminjanje prve IE po periodah in skupinah | `KEM-SS-1/periodni-sistem`, `KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu` | da |

### 4.3 Povezovanje delcev (gradnikov)

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Ionska vez, kovalentna vez* – 4.3.1 razlikuje ionsko, nepolarno in polarno kovalentno vez, lastnosti snovi glede na tip vezi | `KEM-SS-1/kemijske-vezi` | da |
| 4.3.2 opredeli značaj vezi iz elektronegativnosti | `KEM-SS-1/kemijske-vezi`, `KEM-SS-1/periodni-sistem` | da |
| 4.3.3 povezava med jakostjo, energijo in dolžino vezi | `KEM-SS-1/energija-pri-reakcijah` | delno – povprečne energije vezi (H–H, O=O, O–H) in »močnejše vezi sprostijo več energije« le pri računu ΔH; dolžina vezi in primerjava enojne, dvojne, trojne vezi manjkata |
| *Strukturne formule molekul* – 4.3.4 strukturne formule preprostih molekul (H₂, N₂, halogeni, H₂O, CO₂, NH₃, BeCl₂, BF₃, CH₄, etan, eten, etin), oblika, koti, vezni in nevezni pari, polarnost | `KEM-SS-1/kemijske-vezi`, `KEM-SS-3/ogljikovodiki` | delno – Lewisove formule H₂O, Cl₂, N₂, CO₂ in organske molekule da; BeCl₂ in BF₃ manjkata, obliki NH₃ (piramida) in H₂O (kotna) z koti nista obravnavani; preglednica kotov le za alkan, alken, alkin |
| 4.3.5 poveže model snovi z njeno formulo | `KEM-SS-1/kemijske-vezi` | delno – modelov (kroglice, paličice, prostorski) ni v nalogah; le CCl₄ opisno |
| 4.3.6 razloži razliko v kotih z odboji elektronskih parov | `KEM-SS-3/karbonilne-spojine` | delno – odboj elektronskih oblakov (trikotna planarna oblika, 120°) le pri karbonilni skupini v »Bolj natančno«; vpliv neveznih parov na kote (CH₄, NH₃, H₂O) manjka (sicer le v tekmovalnem KEM-TEK-SS) |
| 4.3.7 razlikuje polarnost vezi in molekule | `KEM-SS-1/kemijske-vezi` | da |
| *Nomenklatura IUPAC binarnih spojin* – 4.3.8 formule in imena binarnih spojin | `KEM-SS-2/oksidacijska-stevila`, `KEM-OS-8/formule-spojin` | da – pravila imen (-id, Stockov zapis, grške predpone, ne oboje hkrati), vprašanje CuCl₂ in N₂O₃ (dopolnitev K5) |
| *Molekulske vezi* – 4.3.9 sile med molekulami glede na polarnost (orientacijske, indukcijske, disperzijske) in vpliv na fizikalne lastnosti | `KEM-SS-1/medmolekulske-sile` | da – orientacijske, indukcijske in disperzijske sile kot van der Waalsove sile, vprašanje o paru z indukcijsko silo (dopolnitev K6) |
| 4.3.10 opredeli polarizabilnost molekul | `KEM-SS-1/medmolekulske-sile` | da – polarizabilnost razložena, vprašanje z vrelišči halogenov (dopolnitev K6) |
| *Vodikova vez* – 4.3.11 opredeli in prikaže vodikove vezi (tudi pri organskih spojinah) | `KEM-SS-1/medmolekulske-sile`, `KEM-SS-3/halogenoalkani-in-alkoholi` | da |
| 4.3.12 vpliv vodikovih vezi na fizikalne lastnosti | `KEM-SS-1/medmolekulske-sile` | da |
| *Vrste kristalov* – 4.3.13 kristalinične in amorfne snovi, primeri amorfnih (steklo, plastika, škrob) | `KEM-SS-1/kristali-in-trdne-snovi`, `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju` | da – mreža proti neredu, ostro tališče proti postopnemu mehčanju; steklo, plastika, škrob, bonbon; risba kremen proti steklu, vprašanje o steklu (nova lekcija K7) |
| 4.3.14 vrste kristalov glede na delce v mreži in tip vezi | `KEM-SS-1/kristali-in-trdne-snovi`, `KEM-SS-1/kemijske-vezi` | da – ionski, molekulski, kovalentni (atomski) in kovinski kristal po delcih in vezeh; vprašanje z delčnim prikazom joda (K7) |
| 4.3.15 iz formule uvrsti snov v vrsto kristala | `KEM-SS-1/kristali-in-trdne-snovi` | da – tri vprašanja do vrste kristala z izjemami (C, Si, SiO₂, SiC); rešeni primer 1, vprašanje CO₂, SiO₂, MgCl₂, Cu (K7) |
| 4.3.16 primerja privlačne sile v ionskih, molekulskih in kovalentnih kristalih in vpliv na lastnosti | `KEM-SS-1/kristali-in-trdne-snovi`, `KEM-SS-1/medmolekulske-sile` | da – sile in tališča vseh vrst, »premisli« jod proti diamantu, razvrščanje H₂O, I₂, NaCl, SiO₂ po tališču (K7) |
| 4.3.17 razlike v lastnostih različnih vrst kristalov | `KEM-SS-1/kristali-in-trdne-snovi`, `KEM-SS-1/kemijske-vezi` | da – preglednica tališča in prevodnosti, trdota, topnost; rešeni primer s štirimi vzorci, vprašanje s snovjo X (MgO) (K7) |
| 4.3.18 kovinska vez in njen vpliv na lastnosti kovin | `KEM-SS-1/kemijske-vezi` | da |
| 4.3.19 alotropija, struktura, lastnosti in uporaba diamanta in grafita | `KEM-SS-1/kristali-in-trdne-snovi` | da – alotropija, diamant (KŠ 4) in grafit (plasti, KŠ 3) z risbama, lastnosti in uporaba, vprašanje o prevodnosti (K7) |
| *Urejena zgradba trdnih snovi* – 4.3.20 koordinacijsko število v ionskih in kovinskih kristalih | `KEM-SS-1/kristali-in-trdne-snovi` | da – KŠ 6 (NaCl) in 8 (CsCl), kovine 12 (tesni sklad) in 8 (Fe, Na); vprašanje z ravnino NaCl (K7) |
| 4.3.21 zgradba kristalov na submikroskopski ravni | `KEM-SS-1/kristali-in-trdne-snovi` | da – osnovna celica, risbe celic NaCl in CsCl ter mrež diamanta in grafita, delčna prikaza joda in ravnine NaCl v vprašanjih (K7) |
| 4.3.22 razlike med strukturama NaCl in CsCl | `KEM-SS-1/kristali-in-trdne-snovi` | da – KŠ 6 proti 8, razmerje polmerov (meji 0,414 in 0,732) z rešenim primerom NaCl in CsCl, MgO, vprašanje CsBr (K7) |

### 4.4 Množina snovi

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Relativne mase in molska masa* – 4.4.1 definiciji relativne molekulske mase in molske mase, razlika med njima | `KEM-SS-1/mnozina-snovi` | da – Ar in Mr kot razmerje z 1/12 mase ¹²C, razlika (brez enote proti g/mol) v razlagi, vprašanje z Mr(H₂SO₄) |
| 4.4.2 izračuna molsko maso večatomnih elementov in spojin | `KEM-SS-1/mnozina-snovi` | da |
| *Množina in Avogadrova konstanta* – 4.4.3 preračunava množino, maso in število delcev | `KEM-SS-1/mnozina-snovi` | da |
| 4.4.4 število atomov, molekul in ionov v dani količini snovi | `KEM-SS-1/mnozina-snovi` | da |
| *Karakteristične lastnosti plinov* – 4.4.5 značilne lastnosti plinov | `KEM-SS-1/plini` | da – razdalje med delci, stisljivost, zapolnitev prostora in difuzija iz delčne slike; vprašanje z risbo brizge |
| *Molska prostornina* – 4.4.6 opiše stanje plina s p, V, n, T | `KEM-SS-1/plini` | da |
| 4.4.7 izračuna količino plina in molsko prostornino | `KEM-SS-1/plini` | da |

### 4.5 Kemijska reakcija

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Snovna sprememba* – 4.5.1 opredeli kemijsko reakcijo kot snovno spremembo | `KEM-SS-1/urejanje-enacb`, `KEM-OS-8/kemijska-reakcija` | da – fizikalna sprememba proti snovni, vprašanje v »Preveri se« (dopolnitev K10) |
| 4.5.2 razbere in prikaže snovne spremembe v submikroskopskih prikazih | `KEM-SS-1/urejanje-enacb` | da – risba 2 H₂ + O₂ → 2 H₂O, vprašanje z delčnim prikazom 4 H₂ + 3 O₂ (dopolnitev K10) |
| 4.5.3 kvalitativni in kvantitativni pomen kemijskih enačb | `KEM-SS-1/stehiometrija` | da |
| 4.5.4 prepozna kemijsko reakcijo | `KEM-SS-1/urejanje-enacb`, `KEM-OS-8/kemijska-reakcija` | da – znaki reakcije (namig, ne dokaz), vprašanje »Katera sprememba je kemijska reakcija?« (dopolnitev K10) |
| 4.5.5 urejena enačba z označenimi agregatnimi stanji | `KEM-SS-1/urejanje-enacb`, `KEM-SS-1/energija-pri-reakcijah`, `KEM-SS-2/elektroliti-in-ionske-reakcije` | da – oznake (s), (l), (g), (aq) razložene v `KEM-SS-2/elektroliti-in-ionske-reakcije` (Primer 1) |
| 4.5.6 formule elementov, ki so pri sobnih pogojih večatomne molekule | `KEM-SS-1/urejanje-enacb`, `KEM-SS-1/kemijske-vezi` | da – seznam H₂, N₂, O₂, halogeni, P₄, S₈ in pravilo zapisa v enačbi, vprašanje (dopolnitev K10) |
| 4.5.7 množinska razmerja iz enačbe, kvantitativno vrednotenje | `KEM-SS-1/stehiometrija`, `KEM-SS-4/kemijsko-racunanje` | da |
| 4.5.8 ugotovi reaktant v presežku | `KEM-SS-1/stehiometrija`, `KEM-SS-4/kemijsko-racunanje` | da |
| *Energijska sprememba* – 4.5.9 opredeli reakcije kot energijske spremembe | `KEM-SS-1/energija-pri-reakcijah` | da |
| 4.5.10 razlikuje eksotermne in endotermne reakcije | `KEM-SS-1/energija-pri-reakcijah` | da |
| 4.5.11 predznak spremembe entalpije | `KEM-SS-1/energija-pri-reakcijah` | da |
| 4.5.12 energijske spremembe pri prekinitvi in nastanku vezi | `KEM-SS-1/energija-pri-reakcijah` | da |
| 4.5.13 standardna tvorbena entalpija elementov, pomen standardnega stanja | `KEM-SS-1/energija-pri-reakcijah` | da – standardni pogoji in stanje (O₂(g), grafit, Br₂(l)), ΔH_tv° = 0 za elemente, vprašanje o N₂ (dopolnitev K11) |
| 4.5.14 zapiše termokemijsko enačbo za tvorbeno oz. reakcijsko entalpijo | `KEM-SS-1/energija-pri-reakcijah` | da – H₂ + ½O₂ → H₂O(l), vprašanje o tvorbeni enačbi etanola (dopolnitev K11) |
| 4.5.15 razlika med standardno tvorbeno in standardno reakcijsko entalpijo | `KEM-SS-1/energija-pri-reakcijah` | da – 2 H₂ + O₂ → 2 H₂O(l) ni tvorbena (−571,6 = 2 · (−285,8)), gorenje kot odgovor, ki ni tvorbena enačba (dopolnitev K11) |
| 4.5.16 izračuna standardno reakcijsko entalpijo iz standardnih tvorbenih entalpij | `KEM-SS-1/energija-pri-reakcijah`, `KEM-TEK-SS/termokemija` | da – ΔH_r° = Σν·ΔH_tv°(produkti) − Σν·ΔH_tv°(reaktanti), Primer 5 (gorenje metana, −890,3 kJ), vprašanje fotosinteza +2802,5 kJ (dopolnitev K11) |
| 4.5.17 energijski diagram, odčita aktivacijsko energijo in ΔH | `KEM-SS-1/energija-pri-reakcijah`, `KEM-SS-2/hitrost-reakcij` | da |
| 4.5.18 gorenje (eksotermno), fotosinteza (endotermna), življenjski primeri | `KEM-SS-1/energija-pri-reakcijah` | da – gorenje, hladilna obloga, fotosinteza in celično dihanje, vprašanje ΔH fotosinteze (dopolnitev K11) |

### 4.6 Raztopine

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Sestava raztopin* – 4.6.1 definicija topnosti snovi | `KEM-SS-1/topnost-in-sestava-raztopin` | da |
| 4.6.2 vpliv temperature na topnost trdnih snovi | `KEM-SS-1/topnost-in-sestava-raztopin` | da – diagram topnosti KNO₃ in NaCl, vprašanje z odčitkom |
| 4.6.3 nasičene in nenasičene raztopine | `KEM-SS-1/topnost-in-sestava-raztopin` | da – tudi prenasičena raztopina |
| 4.6.4 sestava raztopin na submikroskopski ravni | `KEM-SS-1/raztopine`, `KEM-SS-1/topnost-in-sestava-raztopin` | da – raztopina na ravni delcev (ločeni ioni v razmerju formule), vprašanje z delčnim prikazom raztopine MgCl₂ (dopolnitev K12) |
| 4.6.5 odčita topnost iz diagrama topnosti in jo preračuna v masni delež | `KEM-SS-1/topnost-in-sestava-raztopin` | da – odčitek z diagrama in w = S/(S + 100 g), vprašanje v »Preveri se« |
| 4.6.6 izračuna topnost iz masnega deleža v nasičeni raztopini | `KEM-SS-1/topnost-in-sestava-raztopin` | da – vprašanje s KCl |
| 4.6.7 definira in izračuna sestavo raztopin | `KEM-SS-1/raztopine`, `KEM-SS-1/topnost-in-sestava-raztopin` | da – masni delež in množinska koncentracija |
| 4.6.8 pretvarja masni delež, množinsko in masno koncentracijo | `KEM-SS-1/topnost-in-sestava-raztopin`, `KEM-SS-1/raztopine`, `KEM-SS-2/titracija` | da – γ = w·ρ, c = γ/M (Primer 2) |
| 4.6.9 sprememba sestave pri redčenju, koncentriranju in mešanju | `KEM-SS-1/raztopine`, `KEM-SS-1/topnost-in-sestava-raztopin` | da – redčenje, izparevanje (Primer 3), mešanje (Primer 4, vprašanje) |
| 4.6.10 vpliv temperature in tlaka na topnost plinov in vplivi na okolje | `KEM-SS-1/topnost-in-sestava-raztopin` | da – kisik v ribniku (dve vprašanji), tlak in gazirane pijače kvalitativno |
| *Raztapljanje* – 4.6.11 procesi pri raztapljanju ionskih in molekulskih kristalov (hidratacija) | `KEM-SS-1/topnost-in-sestava-raztopin` | da – hidratacija ionov in polarnih molekul, mrežna in hidratacijska energija, vprašanje NaOH segreje, NH₄NO₃ ohladi (dopolnitev K12) |

### 4.7 Hitrost kemijskih reakcij

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Hitrost reakcije* – 4.7.1 pojem hitrosti, izraz za hitrost | `KEM-SS-2/hitrost-reakcij` | da |
| 4.7.2 iz diagrama odčita spreminjanje količine snovi s časom | `KEM-SS-2/hitrost-reakcij` | da |
| 4.7.3 izračuna povprečno hitrost v časovnem intervalu | `KEM-SS-2/hitrost-reakcij` | da |
| *Vplivi na hitrost* – 4.7.4 vpliv koncentracije, temperature, površine | `KEM-SS-2/hitrost-reakcij` | da |
| 4.7.5 vpliv katalizatorja na potek reakcije | `KEM-SS-2/hitrost-reakcij` | da – pojma homogena in heterogena kataliza (vsebina) nista poimenovana |
| 4.7.6 encimi kot biokatalizatorji | `KEM-SS-2/hitrost-reakcij` | da – beljakovine, specifičnost, aktivno mesto (ključ in ključavnica), temperaturni in pH optimum, denaturacija, vprašanje o kuhani amilazi (dopolnitev K13) |
| 4.7.7 avtomobilski katalizator in procesi v njem | `KEM-SS-2/hitrost-reakcij`, `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju` | da – Pt, Pd, Rh, enačbi za CO in NO, vprašanje |
| *Teorija trkov* – 4.7.8 reakcija kot posledica trkov, aktivacijska energija | `KEM-SS-2/hitrost-reakcij` | da – aktivirani kompleks da; stopnje in mehanizem reakcije (vsebina) le omenjeni |
| 4.7.9 povezava aktivacijske energije in hitrosti | `KEM-SS-2/hitrost-reakcij` | da |

### 4.8 Kemijsko ravnotežje

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Kemijsko ravnotežje* – 4.8.1 obojesmernost reakcij | `KEM-SS-2/kemijsko-ravnotezje` | da |
| 4.8.2 ravnotežje kot dinamičen proces | `KEM-SS-2/kemijsko-ravnotezje` | da |
| 4.8.3 enačba ravnotežne reakcije z agregatnimi stanji | `KEM-SS-2/kemijsko-ravnotezje` | da |
| 4.8.4 izraz za Kc in njen pomen | `KEM-SS-2/kemijsko-ravnotezje` | da |
| 4.8.5 razlika med homogenim in heterogenim ravnotežjem | `KEM-SS-2/kemijsko-ravnotezje` | da – pojma homogeno in heterogeno ravnotežje poimenovana in primerjana (H₂/I₂ proti apnenici, K = [CO₂]), vprašanje s C(s) + H₂O(g) |
| 4.8.6 K je odvisna od temperature | `KEM-SS-2/kemijsko-ravnotezje` | da |
| 4.8.7 izračuna K iz ravnotežnih količin in oceni položaj | `KEM-SS-2/kemijsko-ravnotezje` | da |
| 4.8.8 iz K izračuna ravnotežne količine | `KEM-SS-2/kemijsko-ravnotezje` | da |
| 4.8.9 ravnotežne količine pri vzpostavljanju ravnotežja | `KEM-SS-2/kemijsko-ravnotezje` | da – Primer 4 (začetne in ravnotežne koncentracije) |
| 4.8.10 položaj ravnotežja na submikroskopski ravni | `KEM-SS-2/kemijsko-ravnotezje` | da – delčni prikaz ravnotežja H₂ + I₂ ⇌ 2 HI (K iz števila molekul), vprašanje s sliko X₂ + Y₂ ⇌ 2 XY |
| 4.8.11 pomen ravnotežnih reakcij v industriji, okolju in organizmih | `KEM-SS-2/kemijsko-ravnotezje` | da – sinteza amoniaka in apnenica; CO₂ v morju in kapniki (okolje), hemoglobin in kisik (organizmi) z vprašanjem |
| *Dejavniki* – 4.8.12 dejavniki, ki vplivajo na položaj ravnotežja | `KEM-SS-2/kemijsko-ravnotezje` | da |
| 4.8.13 vpliv tlaka (prostornine), temperature in koncentracij | `KEM-SS-2/kemijsko-ravnotezje` | da |
| 4.8.14 Le Chatelierovo načelo na primerih | `KEM-SS-2/kemijsko-ravnotezje` | da |

### 4.9 Ravnotežja v vodnih raztopinah

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Protolitska ravnotežja* – 4.9.1 Brønstedova definicija kislin in baz | `KEM-SS-2/kisline-in-baze` | da |
| 4.9.2 enačbe protolitskih reakcij | `KEM-SS-2/kisline-in-baze` | da |
| 4.9.3 formule in imena pomembnejših kislin (tudi oksokislin), baz, soli (tudi hidrogensoli in kristalohidratov) in ionov | `KEM-SS-2/kisline-in-baze`, `KEM-SS-2/oksidacijska-stevila`, `KEM-SS-2/elektroliti-in-ionske-reakcije` | da – oksokisline (-at, -it), hidrogensoli, hidrogensulfatni ion in hidrati v `KEM-SS-2/elektroliti-in-ionske-reakcije` (Blok 5) z vprašanjem z imeni v »Preveri se« |
| 4.9.4 konjugirana kislina in baza | `KEM-SS-2/kisline-in-baze` | da |
| 4.9.5 izraz za Ka in Kb, pomen | `KEM-SS-2/sibke-kisline-in-baze` | da |
| 4.9.6 oceni jakost kislin in baz iz Ka in Kb | `KEM-SS-2/sibke-kisline-in-baze` | da |
| 4.9.7 položaj ravnotežja v raztopinah kislin in baz na submikroskopski ravni | `KEM-SS-2/kisline-in-baze`, `KEM-SS-2/sibke-kisline-in-baze` | da – slike prenosa protona; delčni opis HCl proti CH₃COOH in vprašanje s sliko dveh čaš (močna proti šibki kislini) v `KEM-SS-2/sibke-kisline-in-baze` |
| 4.9.8 pomen ionskega produkta vode Kw | `KEM-SS-2/ph` | da |
| 4.9.9 opredeli elektrolit | `KEM-SS-2/elektroliti-in-ionske-reakcije` | da |
| 4.9.10 jakost, koncentracija in zgradba elektrolita ter električna prevodnost | `KEM-SS-2/elektroliti-in-ionske-reakcije`, `KEM-SS-1/kemijske-vezi`, `KEM-SS-4/splosna-in-anorganska-kemija` | da – močni in šibki elektroliti, neelektroliti, vpliv koncentracije, vprašanje s prevodnostjo štirih raztopin |
| 4.9.11 pomen kislin in baz v življenju, kisel dež | `KEM-SS-4/splosna-in-anorganska-kemija`, `KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu` | da |
| *pH in indikatorji* – 4.9.12 definicija pH, pH močnih kislin in baz | `KEM-SS-2/ph` | da |
| 4.9.13 barve fenolftaleina, lakmusa in metiloranža glede na pH | `KEM-SS-2/titracija`, `KEM-SS-2/elektroliti-in-ionske-reakcije` | da – lakmus v `KEM-SS-2/elektroliti-in-ionske-reakcije` (Primer 4, vprašanje) |
| 4.9.14 iz pH izračuna koncentracijo oz. sestavo raztopin močnih kislin in baz | `KEM-SS-2/ph` | da |
| 4.9.15 primerja pH in lastnosti raztopin (koncentracija, moč, potreben titrant) | `KEM-SS-2/ph`, `KEM-SS-2/sibke-kisline-in-baze`, `KEM-SS-2/titracija` | da |
| *Titracije* – 4.9.16 enačba nevtralizacije in kemijsko računanje | `KEM-SS-2/titracija` | da |
| 4.9.17 spreminjanje pH pri titraciji močne kisline z močno bazo | `KEM-SS-2/titracija` | da |
| 4.9.18 titracijska krivulja in ekvivalentna točka | `KEM-SS-2/titracija` | da |
| 4.9.19 izbira indikatorja | `KEM-SS-2/titracija` | da |
| *Ionske reakcije* – 4.9.20 vzroki za potek ionskih reakcij, ionska enačba z agregatnimi stanji, računanje | `KEM-SS-2/elektroliti-in-ionske-reakcije`, `KEM-SS-1/urejanje-enacb`, `KEM-SS-2/titracija`, `KEM-SS-2/elementi-v-bioloskih-sistemih` | da – trije vzroki, pravila topnosti, ionska in skrajšana ionska enačba z (aq)/(s), masa oborine (Primera 2 in 3, vprašanje) |
| 4.9.21 razloži, zakaj ionske reakcije potekajo | `KEM-SS-2/elektroliti-in-ionske-reakcije` | da – ioni zapustijo raztopino (oborina, plin, voda), vprašanje z marmorjem |
| 4.9.22 potek ionskih reakcij na submikroskopski ravni | `KEM-SS-2/elektroliti-in-ionske-reakcije` | da – delčna slika obarjanja AgCl v »Na sliki«; vprašanje s sliko čaše (3 AgNO₃ + 5 NaCl: ionska enačba, ioni opazovalci, prebitek) |
| *Protoliza ionov soli* – 4.9.23 kislost oz. bazičnost raztopin soli kot posledica protolize | `KEM-SS-2/elektroliti-in-ionske-reakcije`, `KEM-SS-2/titracija` | da – NH₄Cl, NaCl, CH₃COONa, Na₂CO₃, vprašanje z razvrščanjem |
| 4.9.24 enačba protolitske reakcije ionov soli | `KEM-SS-2/elektroliti-in-ionske-reakcije`, `KEM-SS-2/titracija`, `KEM-SS-2/kisline-in-baze` | da – NH₄⁺, CH₃COO⁻, CO₃²⁻, HCO₃⁻ (Primer 4) |

### 4.10 Reakcije oksidacije in redukcije

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Oksidacija in redukcija* – 4.10.1 določi oksidacijsko število | `KEM-SS-2/oksidacijska-stevila` | da |
| 4.10.2 prepozna redoks reakcijo, oksidant, reducent, število elektronov | `KEM-SS-2/redoks-reakcije` | da |
| 4.10.3 uredi enostavne redoks enačbe in računa z njimi | `KEM-SS-2/redoks-reakcije` | da |
| *Redoks vrsta* – 4.10.4 smer reakcij, razvrščanje oksidantov in reducentov | `KEM-SS-2/galvanski-cleni-in-elektroliza`, `KEM-SS-2/redoks-reakcije`, `KEM-SS-2/alkalijske-kovine-in-halogeni` | da |
| *Galvanski člen* – 4.10.5 zgradba in delovanje galvanskega člena (baterije, akumulatorji, gorivne celice) | `KEM-SS-2/galvanski-cleni-in-elektroliza` | da – Daniellov člen; alkalna baterija, svinčev akumulator (polreakciji) in vodikova gorivna celica (polreakciji, 1,23 V), vprašanje o praznjenju akumulatorja |
| 4.10.6 napetost člena iz standardnih potencialov | `KEM-SS-2/galvanski-cleni-in-elektroliza` | da |
| *Elektroliza* – 4.10.7 elektroliza taline binarne spojine in vodne raztopine binarne soli, reakcije na elektrodah | `KEM-SS-2/galvanski-cleni-in-elektroliza`, `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju` | da – raztopina CuCl₂, talina NaCl s polreakcijama, vodne raztopine (redukcija in oksidacija vode po E°, KI, NaNO₃, H₂SO₄, slanica), vprašanje s polreakcijami pri KI(aq) |
| 4.10.8 Faradayev zakon za izračun različnih veličin | `KEM-SS-2/galvanski-cleni-in-elektroliza` | da – m = M·I·t/(z·F), rešeni primer (masa bakra in čas), vprašanje s prostornino vodika |

### 4.11 Elementi v periodnem sistemu

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Področja v periodnem sistemu* – 4.11.1 reakcije kovinskih in nekovinskih oksidov z vodo | `KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu`, `KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine` | da – področja s, p, d, f v `KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine` |
| *Prehodni elementi in koordinacijske spojine* – 4.11.2 značilnosti prehodnih elementov (uporabnost, različna oksidacijska števila, barve spojin) | `KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine` | da – več oksidacijskih števil, barve (vprašanje Cu²⁺ proti Zn²⁺), katalizatorji |
| 4.11.3 zgradba koordinacijskih spojin, centralni atom oz. ion in ligandi iz formule ali imena | `KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine` | da – centralni ion, ligandi, koordinacijsko število, imena (Primeri 1–3, vprašanja) |

### 4.12 Alkalijske kovine in halogeni

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Alkalijske kovine* – 4.12.1 reakcije s kisikom in z vodo | `KEM-SS-2/alkalijske-kovine-in-halogeni` | da |
| 4.12.2 reakcije alkalijskih oksidov z vodo | `KEM-SS-2/alkalijske-kovine-in-halogeni`, `KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu` | da – enačbe za peroksid in superoksid z vodo manjkajo |
| 4.12.3 fizikalne lastnosti v primerjavi z drugimi kovinami | `KEM-SS-2/alkalijske-kovine-in-halogeni` | da – preglednica tališč in gostot Li, Na, K proti Fe, Cu, šibka kovinska vez, vprašanje (K18) |
| 4.12.4 barvi plamena natrija in kalija | `KEM-SS-2/alkalijske-kovine-in-halogeni` | da – barve v preglednici, povzetku in laboratorijski simulaciji; vprašanje o barvi plamena (KCl) (K18) |
| *Halogeni* – 4.12.5 viri halogenov v naravi, pridobivanje klora z elektrolizo | `KEM-SS-2/alkalijske-kovine-in-halogeni`, `KEM-SS-2/galvanski-cleni-in-elektroliza`, `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju` | da – viri halogenov (morska voda, kamena sol, fluorit, kriolit, alge, jodati) in brom iz morske vode s klorom, vprašanje (K18); kloralkalna elektroliza slanice z vprašanjem |
| 4.12.6 fizikalne in kemijske lastnosti F, Cl, Br, I | `KEM-SS-2/alkalijske-kovine-in-halogeni` | da |
| 4.12.7 relativna reaktivnost halogenov kot oksidantov | `KEM-SS-2/alkalijske-kovine-in-halogeni` | da |
| 4.12.8 reakcije halogenov z vodikom, lastnosti vodnih raztopin vodikovih halogenidov | `KEM-SS-2/alkalijske-kovine-in-halogeni`, `KEM-SS-2/kemijsko-ravnotezje`, `KEM-SS-2/sibke-kisline-in-baze` | da – H₂ + X₂ → 2 HX po reaktivnosti F > Cl > Br > I, HCl, HBr, HI močne, HF šibka (jedka za steklo), vprašanje (K18) |

### 4.13 Lastnosti izbranih elementov in spojin v bioloških sistemih in sodobnih tehnologijah

Opomba: lekcija `KEM-SS-2/elementi-v-bioloskih-sistemih` obravnava biogene elemente (C, H, O, N, P, S, Ca, Fe), ciljev tega
sklopa pa skoraj ne pokrije. Sklop od 10. 12. 2026 razloži `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju`;
vprašanja za pet postavk so dodana z dopolnitvijo K19.

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Pridobivanje kovin iz rud* – 4.13.1 vir aluminija, pridobivanje iz boksita | `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju` | da – Bayerjev postopek, elektroliza taline v kriolitu, vprašanje z računom |
| *Anorganske spojine v življenju* – 4.13.2 lastnosti H₂SO₄, H₃PO₄, HNO₃ (in NH₃) | `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju`, `KEM-SS-2/kisline-in-baze`, `KEM-SS-2/ph` | da – higroskopnost in oksidativnost H₂SO₄, oksidativnost HNO₃, H₃PO₄ in NH₃ razloženi v `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju`; vprašanji o sladkorju s H₂SO₄ in bakru v HNO₃ proti HCl (K19) |
| 4.13.3 klorove oksokisline, formule in imena njihovih soli | `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju`, `KEM-SS-2/oksidacijska-stevila` | da – preglednica HClO do HClO₄ z imeni soli; vprašanje o varikini in vprašanje s formulami in imeni soli (K19) |
| 4.13.4 sestava umetnih gnojil, priprava dušikovih in fosforjevih spojin | `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju`, `KEM-SS-2/elementi-v-bioloskih-sistemih`, `KEM-SS-2/kemijsko-ravnotezje` | da – Haber–Bosch, Ostwald, H₃PO₄, NPK (Primer 4, vprašanje) |
| 4.13.5 onesnaževanje zaradi gnojil in dušikovih oksidov | `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju`, `KEM-SS-4/splosna-in-anorganska-kemija` | da – evtrofikacija, nitrati v podtalnici, NOₓ in smog, vprašanje o katalizatorju |
| *Elementi v modernih tehnologijah* – 4.13.6 silicij kot polprevodnik | `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju`, `KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu` | da – odstavek (polprevodnik, prevodnost pri segrevanju proti kovini, čipi, sončne celice), vprašanje Si proti Cu (K19) |
| 4.13.7 silicijeve spojine za steklo in cement | `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju` | da – steklo (amorfno; pesek, soda, apnenec) in cement (klinker, kalcijevi silikati, CO₂ iz apnenca), vprašanje (K19) |
| 4.13.8 pojem nanotehnologija | `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju` | da – odstavek (1–100 nm, površina, TiO₂, Ag), vprašanje o nanodelcih TiO₂ (K19) |

### 4.14 Zgradba molekul organskih spojin in njihovo poimenovanje

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Imena in formule* – 4.14.1 elementna sestava organskih spojin | `KEM-SS-3/ogljikovodiki`, `KEM-SS-2/elementi-v-bioloskih-sistemih` | da |
| 4.14.2 hibridizacija ogljikovih atomov | – | manjka (le KEM-TEK-SS) |
| 4.14.3 delitev po skeletu (ciklične/aciklične, nasičene/nenasičene, alifatske/aromatske) | `KEM-SS-3/ogljikovodiki` | delno – nasičene, nenasičene, ciklične in areni da; sistematična delitev in pojem alifatski manjkata |
| 4.14.4 empirične, molekulske, strukturne, racionalne in skeletne formule | `KEM-SS-3/ogljikovodiki`, `KEM-SS-4/organska-kemija` | delno – molekulske, strukturne, racionalne da; empirična le v KEM-SS-4/organska-kemija; skeletna (črtna) formula manjka |
| 4.14.5 splošne formule organskih spojin | `KEM-SS-3/ogljikovodiki`, `KEM-SS-3/halogenoalkani-in-alkoholi` | da |
| 4.14.6 imena IUPAC iz strukture in obratno (alkani do aminokislin, etri, estri, amini, amidi, nitrili) | `KEM-SS-3/ogljikovodiki`, `KEM-SS-3/halogenoalkani-in-alkoholi`, `KEM-SS-3/karbonilne-spojine`, `KEM-SS-3/karboksilne-kisline-in-derivati`, `KEM-SS-3/dusikove-organske-spojine` | delno – alkani, alkeni, alkini, halogenoalkani, alkoholi, aldehidi, ketoni, kisline, estri, amini, amidi da; etri (le metoksimetan omenjen), nitrili, substituirani benzeni in aminokisline (sistematična imena) manjkajo |
| 4.14.7 imena in strukture funkcionalnih skupin (hidroksilna, karbonilna, karboksilna, estrska, etrska, amidna, amino, halogeno, nitro, ciano) | `KEM-SS-4/organska-kemija`, lekcije KEM-SS-3 | delno – nitro in ciano manjkata |
| *Izomerija* – 4.14.8 verižna, položajna, funkcionalna, geometrijska izomerija | `KEM-SS-3/izomerija` | da |
| 4.14.9 vrsta izomerije med pari spojin | `KEM-SS-3/izomerija` | da |
| 4.14.10 centri kiralnosti | `KEM-SS-3/izomerija` | da |
| 4.14.11 formule in imena izomerov iz molekulske formule | `KEM-SS-3/izomerija` | da |
| 4.14.12 možni izomeri (tudi geometrijski in optični) iz molekulske formule | `KEM-SS-3/izomerija` | da |

### 4.15 Osnove organskih reakcij

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Prekinitev vezi in vrste delcev* – 4.15.1 iz zapisa prepozna elektrofile, nukleofile, radikale | `KEM-SS-3/mehanizmi-organskih-reakcij`, `KEM-SS-3/organske-reakcije` | da – nova lekcija K21: elektrofil, nukleofil, radikal po naboju, neveznem paru in piki; Primer 1 (razvrščanje sedmih delcev), vprašanje v »Preveri se« |
| 4.15.2 heterolitska in homolitska prekinitev vezi C–Y, karbokation, karboanion, radikal | `KEM-SS-3/mehanizmi-organskih-reakcij` | da – nova lekcija K21: obe prekinitvi z risbo (Cl₂, (CH₃)₃C–Br), karbokation, karboanion, radikal z risbo in obstojnostjo; vprašanje z risbo v »Preveri se« |
| *Reakcijska shema* – 4.15.3 napiše reakcijsko shemo | `KEM-SS-3/mehanizmi-organskih-reakcij`, `KEM-SS-3/organske-reakcije` | da – nova lekcija K21: reagent nad puščico, pogoji pod njo, večstopenjska shema (PVC, Primer 2 do propan-2-ola); vprašanje »razvrsti« s tristopenjsko shemo do propanona |
| 4.15.4 pojmi substrat, reagent, intermediat, produkt, reakcijski pogoji | `KEM-SS-3/mehanizmi-organskih-reakcij` | da – nova lekcija K21: vsi pojmi, intermediat proti vmesnemu produktu; Primer 2, vprašanje v »Preveri se« |
| *Razdelitev organskih reakcij* – 4.15.5 vrsta in mehanizem iz narave substrata in reagenta | `KEM-SS-3/mehanizmi-organskih-reakcij`, `KEM-SS-3/organske-reakcije` | da – nova lekcija K21: preglednica petih mehanizmov (radikalska substitucija, elektrofilna adicija in aromatska substitucija, nukleofilna substitucija in adicija) s pravilom iz substrata in reagenta, potek elektrofilne adicije in verižne radikalske substitucije z risbama, oksidacija in redukcija kot vrsti; Primer 2, vprašanje (nitriranje benzena) |
| 4.15.6 splošen zapis adicije, substitucije, eliminacije in tipi spojin | `KEM-SS-3/organske-reakcije` | da |

### 4.16 Ogljikovodiki

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Alkani in cikloalkani* – 4.16.1 vrelišča z dolžino verige, kateri alkani so plini | `KEM-SS-3/ogljikovodiki`, `KEM-SS-4/organska-kemija` | da |
| 4.16.2 vpliv razvejenosti na vrelišče | `KEM-SS-3/izomerija`, `KEM-SS-4/organska-kemija` | da |
| 4.16.3 nereaktivnost alkanov s kislinami, bazami, oksidanti, reducenti | `KEM-SS-3/ogljikovodiki` | da – nepolarne, močne vezi C–H in C–C, vprašanje s heksanom (dopolnitev K22) |
| 4.16.4 radikalsko halogeniranje in vpliv zgradbe substrata na produkte | `KEM-SS-3/mehanizmi-organskih-reakcij`, `KEM-SS-3/organske-reakcije` | da – nova lekcija K21: primarni, sekundarni, terciarni H, statistično proti dejanskemu razmerju, relativna reaktivnost, selektivnost Br₂ proti Cl₂; Primer 3 (2-metilpropan), računsko vprašanje (butan) in vprašanje »zakaj« |
| *Alkeni, cikloalkeni, alkini* – 4.16.5 elektrofilne adicije HX, vode, Br₂, Cl₂ | `KEM-SS-3/organske-reakcije`, `KEM-SS-3/ogljikovodiki`, `KEM-SS-3/karbonilne-spojine`, `KEM-SS-3/mehanizmi-organskih-reakcij` | da – eten in propen (Markovnikovo pravilo); adicija v dveh stopnjah na alkine in adicije na cikloheksen z vprašanjem (dopolnitev K22); hidratacija alkinov (K25) |
| 4.16.6 katalitsko hidrogeniranje | `KEM-SS-3/organske-reakcije`, `KEM-SS-4/organska-kemija` | da – Primer 1 (propen + H₂, nikljev katalizator), utrjevanje olj; hidrogeniranje trojne vezi le v splošni definiciji adicije |
| *Aromatske spojine* – 4.16.7 struktura benzena, prepozna formulo arena | `KEM-SS-3/ogljikovodiki` | da |
| 4.16.8 razlika v reaktivnosti arenov in alkenov | `KEM-SS-3/ogljikovodiki` | da |
| 4.16.9 elektrofilne substitucije na benzenu (nitriranje, sulfoniranje, halogeniranje, alkiliranje, aciliranje), imena produktov | – | manjka |
| *Ogljikovodiki kot gorivo* – 4.16.10 naravni viri, energija, surovina za industrijo, vpliv na okolje | `KEM-SS-3/ogljikovodiki` | da – nafta, frakcionirna destilacija (preglednica frakcij), kreking, petrokemija, učinek tople grede; dve vprašanji (dopolnitev K22) |
| 4.16.11 enačba popolne oksidacije in računanje | `KEM-SS-1/urejanje-enacb`, `KEM-SS-4/organska-kemija`, `KEM-SS-1/plini` | da |

### 4.17 Halogenirani ogljikovodiki

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Reakcije* – 4.17.1 nukleofilna substitucija (bazična hidroliza, reakcija z amoniakom) | `KEM-SS-3/halogenoalkani-in-alkoholi`, `KEM-SS-3/organske-reakcije` | da – bazična hidroliza; reakcija z amoniakom do amina z vprašanjem (dopolnitev K24) |
| 4.17.2 eliminacije vodikovih halogenidov | `KEM-SS-3/halogenoalkani-in-alkoholi`, `KEM-SS-3/organske-reakcije` | da |
| *Lastnosti in uporaba* – 4.17.3 reaktivnost glede na vrsto halogena | `KEM-SS-3/halogenoalkani-in-alkoholi` | da – energije vezi C–F do C–I, vrsta reaktivnosti, vprašanje z razvrščanjem (dopolnitev K24) |
| 4.17.4 lastnosti (vrelišče, topnost v vodi) | `KEM-SS-3/halogenoalkani-in-alkoholi` | da |
| 4.17.5 vpliv na okolje (freoni, ozonska luknja) | `KEM-SS-3/halogenoalkani-in-alkoholi` | da |

### 4.18 Organske kisikove spojine

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Fizikalne lastnosti* – 4.18.1 primerja vrelišča | `KEM-SS-3/halogenoalkani-in-alkoholi`, `KEM-SS-3/karbonilne-spojine`, `KEM-SS-3/karboksilne-kisline-in-derivati` | da |
| 4.18.2 topnost v vodi in nepolarnih topilih | `KEM-SS-3/halogenoalkani-in-alkoholi`, `KEM-SS-3/karbonilne-spojine` | da |
| *Alkoholi in fenoli* – 4.18.3 razlika med alkoholi in fenoli | – | manjka |
| 4.18.4 nastanek alkoholatov in fenolatov (Na, NaOH) | `KEM-SS-3/halogenoalkani-in-alkoholi` | delno – alkoholat z natrijem da; fenolat in razlika pri NaOH manjkata |
| 4.18.5 razvrsti alkohole na primarne, sekundarne, terciarne | `KEM-SS-3/halogenoalkani-in-alkoholi` | da |
| 4.18.6 nastanek etanola s fermentacijo | `KEM-SS-3/halogenoalkani-in-alkoholi`, `KEM-SS-3/karbonilne-spojine` | da – enačba alkoholnega vrenja, kvasovke, računsko vprašanje (dopolnitev K24) |
| 4.18.7 sinteze alkoholov iz kisikovih spojin in alkenov | `KEM-SS-3/organske-reakcije`, `KEM-SS-3/karbonilne-spojine`, `KEM-SS-3/halogenoalkani-in-alkoholi` | da – hidratacija alkena, redukcija karbonila, hidroliza halogenoalkana |
| 4.18.8 dehidriranje alkoholov do etrov oz. alkenov | `KEM-SS-3/halogenoalkani-in-alkoholi` | da – do alkena pri 170 °C, do etra pri 140 °C s presežkom alkohola, vprašanje (dopolnitev K24) |
| 4.18.9 oksidacija do karbonilnih spojin in karboksilnih kislin | `KEM-SS-3/halogenoalkani-in-alkoholi`, `KEM-SS-3/karbonilne-spojine` | da |
| 4.18.10 substitucija alkoholov do alkil halogenidov | `KEM-SS-3/halogenoalkani-in-alkoholi` | da – enačba alkohol + HBr in vprašanje s propan-2-olom (dopolnitev K24) |
| 4.18.11 nastanek estrov | `KEM-SS-3/karboksilne-kisline-in-derivati` | da |
| 4.18.12 pomen in razširjenost metanola, etanola, glicerola | `KEM-SS-3/halogenoalkani-in-alkoholi`, `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da – uporaba etanola, strupenost in uporaba metanola, lastnosti in uporaba glicerola, vprašanje (dopolnitev K24) |
| *Aldehidi in ketoni* – 4.18.13 nastanek iz alkoholov, karboksilnih kislin in alkinov | `KEM-SS-3/karbonilne-spojine` | da – oksidacija alkoholov; hidratacija alkinov prek enola z vprašanjem; keton s segrevanjem kalcijeve soli kisline (dopolnitev K25) |
| 4.18.14 adicije (NaCN/H⁺, NaHSO₃) in adicije z eliminacijo (amini, hidrazini, 2,4-dinitrofenilhidrazin) | `KEM-SS-3/karbonilne-spojine` | da – nukleofilna adicija HCN in NaHSO₃, adicija z eliminacijo (imin, hidrazon), dokaz z 2,4-DNFH; rešeni primer in dve vprašanji (dopolnitev K25) |
| 4.18.15 produkti oksidacije in redukcije karbonilne skupine | `KEM-SS-3/karbonilne-spojine` | da |
| 4.18.16 oksidacija aldehidov in ketonov, Tollensov in Fehlingov reagent | `KEM-SS-3/karbonilne-spojine` | da |
| *Karboksilne kisline in derivati* – 4.18.17 nastanek iz primarnih alkoholov in aldehidov | `KEM-SS-3/karbonilne-spojine`, `KEM-SS-3/halogenoalkani-in-alkoholi` | da |
| 4.18.18 reakcijske sheme nastanka derivatov in medsebojnih pretvorb | `KEM-SS-3/karboksilne-kisline-in-derivati` | da – soli, estri, amidi; kislinski kloridi, anhidridi, nitrili, vrstni red reaktivnosti in shema pretvorb z dvema vprašanjema (dopolnitev K26) |
| *Ogljikovi hidrati* – 4.18.19 delitev po številu monosaharidnih enot | `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da |
| 4.18.20 delitev monosaharidov po številu C in vrsti karbonilne skupine (aldoze, ketoze) | `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da – trioze, pentoze, heksoze, aldoze, ketoze, vprašanje z ribozo (dopolnitev K27) |
| 4.18.21 formuli glukoze in fruktoze v ciklični in aciklični obliki | `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da – Fischerjevi formuli glukoze in fruktoze, Haworthova formula α-glukoze (piranoza), α/β; furanoza fruktoze narisana v vprašanju (dopolnitev K27) |
| 4.18.22 saharoza in laktoza | `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da – saharoza, maltoza, laktoza (galaktoza + glukoza), redukcija Fehlingovega reagenta, dve vprašanji (dopolnitev K27) |
| 4.18.23 monosaharidni enoti disaharida, glikozidna vez | `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da – α(1→4), β(1→4), α1→β2, vezi v škrobu in celulozi, vprašanje s hidrolizo laktoze (dopolnitev K27) |
| 4.18.24 polisaharidi (škrob, glikogen, celuloza): povezava, oblika verige, pomen | `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da |
| 4.18.25 reakcija s Fehlingovim in Tollensovim reagentom | `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da |
| 4.18.26 produkti hidrolize škroba | `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da |
| 4.18.27 dokaz škroba z jodovico | `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da – jodovica, vijačnica škroba, spremljanje hidrolize z amilazo v vprašanju (dopolnitev K27) |
| *Lipidi* – 4.18.28 umiljivi in neumiljivi lipidi | `KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi` | da – nova lekcija K28: estrska vez kot merilo, preglednica (triglicerid, vosek, holesterol, skvalen), »premisli« z odtisom prsta; vprašanje v »Preveri se« (holesterol se ne umili) |
| 4.18.29 struktura trigliceridov in voskov | `KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi`, `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da – nova lekcija K28: risbi mešanega triglicerida in estra čebeljega voska, enostavni in mešani trigliceridi, lastnosti voskov; vprašanje z risbo (gradnika voska) |
| 4.18.30 fizikalne lastnosti trigliceridov | `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine`, `KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi` | da |
| 4.18.31 pomen maščob v prehrani | `KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi`, `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da – nova lekcija K28: energijska vrednost, esencialni linolna (omega-6) in α-linolenska kislina (omega-3), vitamini A, D, E, K topni v maščobah; Primer 3 (linolna kislina iz adicije broma), vprašanje »zakaj« (β-karoten z oljem) |
| 4.18.32 občutljivost maščob na kisik, svetlobo, toploto (žarkost) | `KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi`, `KEM-SS-3/mehanizmi-organskih-reakcij` | da – nova lekcija K28: oksidativna žarkost kot radikalska veriga (sklic na mehanizme), vloga dvojnih vezi, hidrolitska žarkost, zaščita in antioksidanti; vprašanje »razvrsti« (koraki žarkosti) |
| 4.18.33 tetraciklični skelet steroidov | `KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi` | da – nova lekcija K28: risba holesterola (obroči A, B, C, D, 17 ogljikov), vloga holesterola; vprašanje z risbo skeleta (število ogljikov) |
| 4.18.34 delovanje površinsko aktivnih snovi | `KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi` | da – nova lekcija K28: hidrofoben rep in hidrofilna glava (risba stearata), molekule na gladini in micela z oljem (risbi), emulgiranje; vprašanje »zakaj se micele ne zlijejo« |
| 4.18.35 mila in detergenti, razlika v strukturi in biološki razgradljivosti | `KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi`, `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine`, `KEM-SS-3/karboksilne-kisline-in-derivati` | da – nova lekcija K28: dodecil sulfat (risba) in alkilbenzensulfonat proti milu, trda voda (enačba, Primer 2), pH milnice, razvejene in ravne verige, fosfati; računsko vprašanje (trda voda) in vprašanje o biorazgradljivosti |

### 4.19 Organske dušikove spojine

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Amini* – 4.19.1 bazičnost aminov | `KEM-SS-3/dusikove-organske-spojine` | da |
| 4.19.2 reakcije aminov s kislinami | `KEM-SS-3/dusikove-organske-spojine` | da |
| 4.19.3 primarni, sekundarni, terciarni amini | `KEM-SS-3/dusikove-organske-spojine` | da |
| *Proteinogene aminokisline* – 4.19.4 osnovna struktura | `KEM-SS-3/dusikove-organske-spojine`, `KEM-SS-3/aminokisline-in-beljakovine` | da |
| 4.19.5 delitev na nevtralne, kisle, bazične, alifatske, aromatske, heterociklične | `KEM-SS-3/aminokisline-in-beljakovine` | da – nova lekcija K29: merili (naboj in skelet R), razvrstitev 15 aminokislin s kraticami, stranske skupine sedmih; vprašanje »kdo ne spada zraven« (aromatski fenilalanin) |
| 4.19.6 kisle in bazične lastnosti aminokislin | `KEM-SS-3/dusikove-organske-spojine`, `KEM-SS-3/aminokisline-in-beljakovine` | da |
| 4.19.7 dipolarna struktura in agregatno stanje | `KEM-SS-3/dusikove-organske-spojine`, `KEM-SS-3/aminokisline-in-beljakovine` | da |
| 4.19.8 struktura v kislem, nevtralnem in bazičnem okolju | `KEM-SS-3/dusikove-organske-spojine`, `KEM-SS-3/aminokisline-in-beljakovine` | da – Primer 2 (glicin); kation, dipolarni ion, anion s splošno formulo (K29) |
| 4.19.9 dokazni reakciji: biuretska in ninhidrinski test | `KEM-SS-3/aminokisline-in-beljakovine`, `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da – nova lekcija K29: ninhidrin (proste amino skupine, vijolično, prolin rumeno), biuretna reakcija (NaOH, CuSO₄, vsaj dve peptidni vezi); vprašanji »vzrok in posledica« (ninhidrin +, biuret −) in »kateri korak je napačen« (dipeptid) |
| 4.19.10 kromatografija aminokislin | `KEM-SS-3/aminokisline-in-beljakovine` | da – nova lekcija K29: papirna kromatografija (startna črta, topilo, fronta, ninhidrin), R_f, primerjava s standardi; Primer 1 (račun R_f z risbo kromatograma, Leu in Ile v isti lisi), vprašanje »vpiši število« z risbo in »razvrsti« (koraki postopka) |
| 4.19.11 splošna formula D- in L-aminokisline | `KEM-SS-3/aminokisline-in-beljakovine`, `KEM-SS-3/izomerija` | da – nova lekcija K29: Fischerjeva formula D- in L-aminokisline (risba), zasuk za 180° (premisli), D/L ni smer sukanja svetlobe; Primer 4 (D-serin), vprašanje z risbo (L-valin) |
| 4.19.12 izoelektrična točka in ocena njene vrednosti | `KEM-SS-3/aminokisline-in-beljakovine` | da – nova lekcija K29: pI, naboj pod in nad pI, elektroforeza, ocena (nevtralne okoli 6, kisle okoli 3, bazične nad 7), pI iz pK_a v »Bolj natančno«; Primer 3 (Asp, Gly, Lys pri pH 6,0), vprašanje (Glu pri pH 7) |
| *Proteini* – 4.19.13 reakcijska shema nastanka peptida | `KEM-SS-3/aminokisline-in-beljakovine`, `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da – nova lekcija K29: shema glicin + alanin → Gly-Ala + voda s strukturnimi formulami (risba), N- in C-konec, hidroliza; vprašanje »kateri korak je napačen« (Ala-Gly) |
| 4.19.14 iz formule peptida ugotovi aminokisline | `KEM-SS-3/aminokisline-in-beljakovine`, `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da – nova lekcija K29: postopek razreza pri peptidnih vezeh; Primer 2 (tripeptid Ser-Ala-Phe z risbo, voda pri hidrolizi), vprašanje z risbo tripeptida (Ala-Gly-Lys) |
| 4.19.15 lastnosti peptidne oz. amidne vezi | `KEM-SS-3/dusikove-organske-spojine`, `KEM-SS-3/karboksilne-kisline-in-derivati` | da |
| 4.19.16 zgradba proteinov (zaporedje, zvijanje, konjugirani proteini) | `KEM-SS-3/aminokisline-in-beljakovine`, `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da – primarna do kvartarna zgradba (stara lekcija); nova lekcija K29: zaporedje določi zvitje (nepolarni R znotraj, vodikove in ionske vezi, disulfidni mostički), enostavne in konjugirane beljakovine (hem v hemoglobinu in mioglobinu, fosfo-, gliko-, lipoproteini); vprašanje (zakaj je hemoglobin konjugiran) |
| 4.19.17 pomen strukture za funkcijo, denaturacija | `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da |
| 4.19.18 pomen beljakovin in esencialnih aminokislin v prehrani | `KEM-SS-3/aminokisline-in-beljakovine` | da – nova lekcija K29: vloga beljakovin, devet esencialnih aminokislin (histidin zlasti za otroke, zato mnogi učbeniki naštejejo osem), popolne beljakovine, žita (malo lizina) in stročnice (malo metionina) se dopolnjujejo, odvečni dušik kot sečnina; vprašanje »vzrok in posledica« (veslač brez lizina) |

### 4.20 Polimeri

| Vsebina ali cilj (kataloga) | Lekcija | Pokritost |
|---|---|---|
| *Polimerizacija* – 4.20.1 adicijska in kondenzacijska polimerizacija, sheme | `KEM-SS-3/polimeri` | da |
| 4.20.2 razlika v strukturi monomerov | `KEM-SS-3/polimeri` | da |
| 4.20.3 iz strukture polimera sklepa na monomere | `KEM-SS-3/polimeri` | da |
| *Naravni polimeri* – 4.20.4 strukturne značilnosti (kavčuk, škrob, celuloza, svila, volna, usnje) | `KEM-SS-3/polimeri`, `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da – škrob, celuloza, beljakovine; kavčuk (poliizopren) z risbo, vulkanizacija, vprašanje o monomeru (dopolnitev K30) |
| *Sintezni polimeri* – 4.20.5 adicijski in kondenzacijski polimeri, lastnosti, uporaba | `KEM-SS-3/polimeri` | da – PE, PP, PVC, PS, najlon, PET, teflon (PTFE), polietri (PEG), vprašanje o monomerih (dopolnitev K30) |


## Laboratorijske vaje

Katalog (6.2) navaja 37 naslovov; učitelj izbere deset. Laboratorijsko delo se v aplikaciji ne more opraviti, lahko pa
lekcija razloži ozadje, potek, varnost in račun vaje, da učenec pripravi in napiše poročilo. Ocena velja za to ozadje.

| Št. | Vaja (kataloga) | Lekcija | Pokritost ozadja |
|---|---|---|---|
| 1 | Laboratorijski pripomočki za ločevanje zmesi (sublimacija, destilacija, ekstrakcija, filtracija, kromatografija) | `KEM-OS-8/snovi-in-njihove-lastnosti` | OŠ – filtracija in destilacija; sublimacija, ekstrakcija, kromatografija manjkajo |
| 2 | Zgradba atoma – osnovno in vzbujeno stanje (plamenske reakcije, plinske sijalke) | `KEM-SS-1/zgradba-atoma`, `KEM-SS-2/alkalijske-kovine-in-halogeni` | delno – plamenska reakcija (tudi simulacija) da; vzbujeno stanje in črtni spektri sijalk ne |
| 3 | Zgradba atoma in periodni sistem (lastnosti oksidov in hidridov) | `KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu` | delno – oksidi da; hidridi ne |
| 4 | Določitev formule spojine (voda v kristalohidratu) | `KEM-SS-4/organska-kemija` | delno – empirična formula organske spojine; kristalohidrat manjka |
| 5 | Molska prostornina plina (elektroliza vode v Hofmannovem aparatu) | `KEM-SS-1/plini`, `KEM-SS-2/galvanski-cleni-in-elektroliza` | da – Hofmannov aparat, Faradayev zakon in vprašanje s prostornino vodika iz naboja (V = n·V_m) |
| 6 | Stehiometrija (termični razkroj KMnO₄, titracija vitamina C) | `KEM-SS-1/stehiometrija`, `KEM-SS-2/redoks-reakcije` | da |
| 7 | Kemijska reakcija in energija (Fe + CuSO₄) | `KEM-SS-1/energija-pri-reakcijah` | delno – kalorimetrični račun (Q = m·c·ΔT) manjka |
| 8 | Molekulske sile (izhlapevanje, izparilna toplota) | `KEM-SS-1/medmolekulske-sile` | da |
| 9 | Lastnosti trdnih snovi (tališče, raztapljanje, prevodnost) | `KEM-SS-1/kristali-in-trdne-snovi`, `KEM-SS-1/kemijske-vezi` | da – štiri vrste kristalov po tališču, topnosti in prevodnosti, rešeni primer s štirimi vzorci brez nalepke s potekom (segrevanje, topnost v vodi, prevodnost z elektrodama in žarnico) (K7); prevodnost raztopin je v `KEM-SS-2/elektroliti-in-ionske-reakcije` |
| 10 | Priprava raztopin (w, γ, c, redčenje, koncentriranje, nasičene raztopine, gostota) | `KEM-SS-1/raztopine`, `KEM-SS-1/topnost-in-sestava-raztopin` | da |
| 11 | Vplivi na hitrost reakcije – kvalitativno | `KEM-SS-2/hitrost-reakcij` | da |
| 12 | Hitrost reakcije – kvantitativno (Na₂S₂O₃ + HCl, razpad H₂O₂) | `KEM-SS-2/hitrost-reakcij` | da |
| 13 | Kemijsko ravnotežje (vplivi na položaj) | `KEM-SS-2/kemijsko-ravnotezje` | da |
| 14 | Kisline in baze v vodnih raztopinah (pH, protoliza ionov soli, indikatorji) | `KEM-SS-2/ph`, `KEM-SS-2/sibke-kisline-in-baze`, `KEM-SS-2/titracija`, `KEM-SS-2/elektroliti-in-ionske-reakcije` | delno – protoliza soli in lakmus da; naravni indikatorji manjkajo |
| 15 | Nevtralizacijska titracija | `KEM-SS-2/titracija` | da |
| 16 | Ionske reakcije (nastanek oborin) | `KEM-SS-2/elektroliti-in-ionske-reakcije`, `KEM-SS-1/urejanje-enacb`, `KEM-SS-2/elementi-v-bioloskih-sistemih` | da |
| 17 | Prevodnost raztopin (elektroliti, neelektroliti) | `KEM-SS-2/elektroliti-in-ionske-reakcije`, `KEM-SS-1/kemijske-vezi` | da |
| 18 | Redoks reakcije (redoks titracija) | `KEM-SS-2/redoks-reakcije` | da – permanganat in železo |
| 19 | Redoks vrsta (kovine, vodik, halogeni) | `KEM-SS-2/galvanski-cleni-in-elektroliza`, `KEM-SS-2/redoks-reakcije`, `KEM-SS-2/alkalijske-kovine-in-halogeni` | da |
| 20 | Galvanski člen | `KEM-SS-2/galvanski-cleni-in-elektroliza` | da |
| 21 | Elektroliza vodnih raztopin (KI, NaNO₃, H₂SO₄) | `KEM-SS-2/galvanski-cleni-in-elektroliza`, `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju` | da – redukcija in oksidacija vode po E°, KI (jod, H₂ in OH⁻), NaNO₃ in H₂SO₄ (H₂ in O₂), vprašanje s KI |
| 22 | Koordinacijske spojine (Co, Ni, Cu, Ag kompleksi) | `KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine` | da |
| 23 | Lastnosti tehnološko pomembnih anorganskih spojin (H₂SO₄, NH₃, HNO₃, H₃PO₄) | `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju`, `KEM-SS-2/ph`, `KEM-SS-2/sibke-kisline-in-baze` | da |
| 24 | Alkalijske kovine in halogeni | `KEM-SS-2/alkalijske-kovine-in-halogeni` | da |
| 25 | Določanje neznane anorganske soli | `KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine`, `KEM-SS-2/elektroliti-in-ionske-reakcije` | delno – dokazi kationov (Cu²⁺, Fe²⁺, Fe³⁺, Ag⁺) in anionov (SO₄²⁻, Cl⁻) da; sistematičen postopek določanja manjka |
| 26 | Analiza vode in prsti (pH, ioni, kisik, trdota vode) | `KEM-SS-1/topnost-in-sestava-raztopin`, `KEM-SS-2/elektroliti-in-ionske-reakcije` | delno – topnost kisika, dokaz sulfata in klorida da; trdota vode in analiza prsti manjkata |
| 27 | Vpliv strukture na lastnosti organskih spojin | `KEM-SS-3/halogenoalkani-in-alkoholi`, `KEM-SS-3/karbonilne-spojine`, `KEM-SS-3/izomerija` | da |
| 28 | Tipi organskih reakcij | `KEM-SS-3/organske-reakcije` | da |
| 29 | Ogljikovodiki (priprava in lastnosti metana, etena, etina) | `KEM-SS-3/ogljikovodiki` | delno – lastnosti da; laboratorijska priprava (npr. etin iz CaC₂) manjka |
| 30 | Alkoholi (lastnosti in reaktivnost) | `KEM-SS-3/halogenoalkani-in-alkoholi` | da |
| 31 | Dokazne reakcije aldehidov, ketonov in ogljikovih hidratov | `KEM-SS-3/karbonilne-spojine`, `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | da |
| 32 | Lipidi (sinteza mila) | `KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi`, `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine`, `KEM-SS-3/karboksilne-kisline-in-derivati` | da – potek (NaOH, etanol, izsoljevanje z NaCl, preizkus pene, trde vode in fenolftaleina), račun mase mila (Primer 1), micele (nova lekcija K28) |
| 33 | Aminokisline (dokazne reakcije, kromatografija) | `KEM-SS-3/aminokisline-in-beljakovine`, `KEM-SS-3/dusikove-organske-spojine` | da – ninhidrin, papirna kromatografija (potek, R_f, standardi, Primer 1, vprašanje »razvrsti«) (nova lekcija K29) |
| 34 | Beljakovine (denaturacija, biuretska reakcija) | `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine`, `KEM-SS-3/aminokisline-in-beljakovine` | da – biuretna reakcija s potekom tudi v novi lekciji K29 |
| 35 | Sinteza organske spojine (aspirin, paracetamol, metiloranž, estri) | `KEM-SS-3/karboksilne-kisline-in-derivati` | delno – esterifikacija in izkoristek da; aspirin, paracetamol, azo barvilo ne |
| 36 | Kvalitativno določanje neznane organske spojine | lekcije KEM-SS-3 | delno – posamezni dokazi (bromovica, dikromat, Fehling, Tollens, jodovica, biuret) raztreseni; sistematičen postopek in dokaz fenolov manjkata |
| 37 | Kvalitativno razlikovanje živil (reducenti, barvila, škrob, beljakovine) | `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | delno – jodovica, Fehling, biuret da; barvila ne |

Povzetek (10. 12. 2026): da 25, delno 11, manjka 0, OŠ 1 (pred novo lekcijo K29 da 24, delno 12; pred novo lekcijo K28 da 23, delno 13; pred novo lekcijo K7 da 22, delno 14; pred dopolnitvijo K17 da 20, delno 16; ob prvi oceni da 15, delno 18, manjka 3, OŠ 1).

**Laboratorijske veščine (6.1, 6.3).** Navajanje virov in načrtovanje preprostega poskusa, izbrane tehnike, opazovanje
in zapis meritev, kritično vrednotenje rezultatov in virov napak, predlogi izboljšav, varnost in odnos do okolja ter
sestava poročila (naslov, cilj, inventar, opis in varnostni ukrepi, meritve, računi, rezultati, ovrednotenje): nobena
lekcija tega ne razloži. Ker poročila nosijo 20 % ocene, je to vrzel, ki jo pokrije predlagana lekcija
`KEM-SS-4/laboratorijske-vaje-in-porocila`.


## Vrzeli za 4. letnik

*Stanje 26. 11. 2026, ohranjeno za sled. Predlogi 1, 2 (kot `KEM-SS-2/elektroliti-in-ionske-reakcije`), 7 in 8 so
izvedeni; veljavni načrt za preostale postavke je v razdelku »Načrt dopolnitev (10. 12. 2026)« na koncu.*

Predlog zapira vse postavke z oceno »manjka« in »delno«. Prednost je določena po teži na izpitu (pola 1 ima 22 nalog
iz splošne in anorganske ter 13 iz organske kemije), po tem, ali gre za računske cilje (pola 2), in po številu
odprtih postavk. Kjer učni načrt snov jasno uči prej (1. ali 2. letnik), je lekcija predlagana v tem letniku;
snov za pripravo na maturo in anorganska kemija po skupinah gresta v KEM-SS-4. Velikost: 6–12 postavk na lekcijo,
kot obstoječe lekcije. Vse nove lekcije pišeta in pregledata Opus (ali Fable), preverba s `scripts/vsebina/check-lesson.js`.

### Prednost 1 (veliko izpitnih nalog, računski cilji)

1. **`KEM-SS-1/topnost-in-sestava-raztopin`** – *Topnost in sestava raztopin* (nova lekcija). Zapira 4.6.1, 4.6.2,
   4.6.3, 4.6.4, 4.6.5, 4.6.6, 4.6.8, 4.6.9, 4.6.10, 4.6.11 (10 postavk) ter ozadje vaje 10. Vsebina: topnost in
   diagram topnosti, nasičena raztopina, topnost ↔ masni delež, pretvorbe w ↔ c ↔ γ z gostoto, koncentriranje in
   mešanje raztopin, topnost plinov (T, p, kisik v vodi, gazirane pijače), hidratacija ionov in molekul.
   `KEM-SS-1/raztopine` ostane uvodna lekcija.
2. **`KEM-SS-2/ionske-reakcije-in-elektroliti`** – *Elektroliti in ionske reakcije* (nova lekcija). Zapira 4.9.3,
   4.9.9, 4.9.10, 4.9.20, 4.9.21, 4.9.22, 4.9.23, 4.9.24, 4.9.13 (lakmus) (9 postavk) ter ozadje vaj 14, 16, 17.
   Vsebina: elektrolit in prevodnost, trije vzroki ionskih reakcij, pravila topnosti, ionski zapis z (aq)/(s),
   računi z oborino, protoliza ionov soli (NH₄Cl, Na₂CO₃, CH₃COONa), imena oksokislin, hidrogensoli, kristalohidratov.
3. **Dopolnitev `KEM-SS-1/energija-pri-reakcijah`** – *Standardne tvorbene entalpije* (dopolnitev obstoječe lekcije,
   nov blok in rešeni primer). Zapira 4.5.13, 4.5.14, 4.5.15, 4.5.16, 4.5.18 (5 postavk) ter ozadje vaje 7
   (kalorimetrija Q = m·c·ΔT). Če lekcija s tem preseže dolžino, nova lekcija `KEM-SS-1/standardne-entalpije`.
4. **`KEM-SS-1/oblika-in-polarnost-molekul`** – *Oblika molekul in sile med njimi* (nova lekcija). Zapira 4.3.3,
   4.3.4, 4.3.5, 4.3.6, 4.3.8, 4.3.9, 4.3.10 (7 postavk). Vsebina: model odboja elektronskih parov za BeCl₂, BF₃, CH₄,
   NH₃, H₂O, CO₂, koti, vezni in nevezni pari, energija in dolžina enojne, dvojne, trojne vezi, indukcijske sile in
   polarizabilnost, pravila imen binarnih spojin. Hibridizacija ostane v organskem delu (predlog 11).
5. **`KEM-SS-1/kristali-in-trdne-snovi`** – *Kristali in trdne snovi* (nova lekcija; opravljeno 10. 12. 2026 kot K7). Zapira 4.3.13, 4.3.14, 4.3.15,
   4.3.16, 4.3.17, 4.3.19, 4.3.20, 4.3.21, 4.3.22 (9 postavk) ter ozadje vaje 9. Vsebina: kristalinične in amorfne
   snovi, ionski, molekulski, kovalentni, kovinski kristal, uvrščanje po formuli, alotropija (diamant, grafit),
   koordinacijsko število, NaCl proti CsCl.
6. **`KEM-SS-2/elektroliza-in-faradayev-zakon`** – *Elektroliza in Faradayev zakon* (nova lekcija; elektroliza se
   uči v 2. letniku skupaj z redoks reakcijami). Zapira 4.10.5, 4.10.7, 4.10.8 (3 postavke) ter ozadje vaj 5 in 21.
   Vsebina: elektroliza talin, tekmovanje vode pri raztopinah (NaCl, KI, NaNO₃, H₂SO₄), Faradayev zakon z računi,
   baterije, svinčev akumulator, gorivna celica. Majhno število postavk, a veliko računskih nalog za polo 2;
   industrijska uporaba (Al, klor) je v predlogu 7.

### Prednost 2 (anorganska kemija po skupinah, sklop, ki ga zdaj skoraj ni)

7. **`KEM-SS-4/anorganske-snovi-v-industriji-in-okolju`** – *Anorganske snovi v industriji in okolju* (nova lekcija).
   Zapira 4.13.1, 4.13.2, 4.13.3, 4.13.4, 4.13.5, 4.13.6, 4.13.7, 4.13.8, 4.12.5, 4.7.7 (10 postavk) ter ozadje vaj
   23 in 26. Vsebina: Al iz boksita (Bayer, elektroliza taline s kriolitom), kloralkalna elektroliza, H₂SO₄
   (kontaktni postopek), NH₃ (Haber-Bosch), HNO₃ (Ostwald), H₃PO₄ in fosfati, NPK gnojila, evtrofikacija in NOₓ,
   klorove oksokisline in soli, avtomobilski katalizator, silicij, steklo, cement, nanotehnologija.
8. **`KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine`** – *Prehodni elementi in koordinacijske spojine* (nova
   lekcija). Zapira 4.11.1 (področja s, p, d, f), 4.11.2, 4.11.3, 4.2.13 (zaporedne ionizacijske energije, ioni
   Fe²⁺/Fe³⁺, Cu⁺/Cu²⁺) (4 postavke, a obsežna tema) ter ozadje vaj 22 in 25. Vsebina: lega in lastnosti prehodnih
   kovin, več oksidacijskih števil, barve, centralni ion, ligandi, koordinacijsko število v kompleksu, branje formul in
   imen ([Cu(NH₃)₄]²⁺, [Fe(CN)₆]³⁻, [Ag(NH₃)₂]⁺ v Tollensovem reagentu), dokazovanje kationov s kompleksi.
9. **Dopolnitev `KEM-SS-2/alkalijske-kovine-in-halogeni`** – *Vodikovi halogenidi in lastnosti alkalijskih kovin*
   (dopolnitev). Zapira 4.12.3, 4.12.4, 4.12.8 (3 postavke; viri halogenov in elektroliza klora so v predlogu 7):
   primerjava tališč in gostot s Fe in Cu, vprašanje o barvah plamena, H₂ + X₂, HF kot šibka in HCl, HBr, HI kot
   močne kisline. Enačbe peroksida in superoksida z vodo (opomba k 4.12.2).
10. **Dopolnitev `KEM-SS-1/zgradba-atoma` in `KEM-SS-1/periodni-sistem`** – *Konfiguracije in velikost ionov*
    (dopolnitev). Zapira 4.2.7 (krajši zapis z žlahtnim plinom), 4.2.9 (osnovno in vzbujeno stanje, ozadje vaje 2),
    4.2.12 (polmer kationa in aniona) (3 postavke).

### Prednost 3 (organska kemija)

11. **`KEM-SS-3/zgradba-organskih-molekul-in-mehanizmi`** – *Hibridizacija, formule in mehanizmi* (nova lekcija na
    začetku organskega dela). Zapira 4.14.2, 4.14.3, 4.14.4, 4.14.6 (etri, nitrili, substituirani benzeni), 4.14.7,
    4.15.1, 4.15.2, 4.15.3, 4.15.4, 4.15.5 (10 postavk). Vsebina: sp³, sp², sp, delitev skeletov, skeletne in empirične
    formule, funkcionalni skupini nitro in ciano, homolitska in heterolitska prekinitev, karbokation, karboanion,
    radikal, substrat, reagent, intermediat, zapis reakcijske sheme.
12. **`KEM-SS-3/areni-in-fenoli`** – *Areni in fenoli* (nova lekcija). Zapira 4.16.9, 4.18.3, 4.18.4 ter dopolni
    4.16.3, 4.16.4, 4.16.5, 4.16.10, 4.17.1, 4.17.3 (9 postavk) in ozadje vaje 29. Vsebina: pet elektrofilnih
    substitucij na benzenu in imena produktov, fenol proti alkoholu, fenolati, dokaz s FeCl₃; v drugem delu ogljikovodiki
    in halogenoalkani: nereaktivnost alkanov, selektivnost radikalskega halogeniranja, adicije na alkine in
    cikloalkene, nafta in učinek tople grede, reakcija halogenoalkana z amoniakom in reaktivnost po vrsti halogena. Če je preobsežna, se drugi del razdeli kot dopolnitev `KEM-SS-3/ogljikovodiki` in
    `KEM-SS-3/halogenoalkani-in-alkoholi`.
13. **Dopolnitev `KEM-SS-3/karbonilne-spojine` in `KEM-SS-3/karboksilne-kisline-in-derivati`** – *Nukleofilne
    adicije in derivati kislin* (dopolnitev obeh). Zapira 4.18.6, 4.18.8, 4.18.12, 4.18.13, 4.18.14, 4.18.18
    (6 postavk). Vsebina: fermentacija, etri iz alkoholov, pomen metanola, etanola, glicerola, nastanek karbonilov iz
    kislin in alkinov, adicije HCN in NaHSO₃, reakcija s hidrazini in 2,4-DNFH, kislinski kloridi, anhidridi, nitrili,
    shema medsebojnih pretvorb.
14. **`KEM-SS-3/ogljikovi-hidrati-in-lipidi`** – *Ogljikovi hidrati in lipidi* (nova lekcija, nadomesti prva dva dela
    `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine`). Zapira 4.18.20, 4.18.21, 4.18.22, 4.18.23, 4.18.27, 4.18.28,
    4.18.29, 4.18.31, 4.18.32, 4.18.33, 4.18.34, 4.18.35 (12 postavk) ter ozadje vaj 32 in 37. Vsebina: aldoze, ketoze,
    Fischerjeva in Haworthova formula, furanoza, piranoza, laktoza, glikozidne vezi, dokaz škroba z jodovico (vprašanje),
    umiljivi in neumiljivi lipidi,
    voski, steroidi, žarkost, površinsko aktivne snovi (micele), mila proti detergentom in biorazgradljivost.
15. **`KEM-SS-3/aminokisline-in-beljakovine`** – *Aminokisline in beljakovine* (nova lekcija, nadomesti tretji del
    `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine`; obstoječa lekcija se nato skrči na pregled biomolekul ali se
    umakne – odloči j). Zapira 4.19.5, 4.19.9, 4.19.10, 4.19.11, 4.19.12, 4.19.13, 4.19.14, 4.19.16, 4.19.18 (9 postavk)
    ter ozadje vaj 33 in 34. Vsebina: delitev aminokislin, izoelektrična točka, ninhidrin, papirna kromatografija (Rf),
    D/L v Fischerjevem zapisu, shema nastanka in hidrolize peptida, konjugirani proteini, esencialne aminokisline.
16. **Dopolnitev `KEM-SS-3/polimeri`** – *Kavčuk, teflon, polietri* (manjša dopolnitev). Zapira 4.20.4, 4.20.5
    (2 postavki).

### Prednost 4 (laboratorij in priprava na izpit)

17. **`KEM-SS-1/varno-eksperimentalno-delo`** – *Varno eksperimentalno delo in osnove toksikologije* (nova lekcija;
    sklop 4.1 se po učnem načrtu uči na začetku 1. letnika). Zapira 4.1.1, 4.1.2, 4.1.3, 4.1.4, 4.1.5, 4.1.6
    (6 postavk) ter ozadje vaje 1. Vsebina: spremenljivka in konstanta, pripomočki in tehnike (tehtanje, merjenje
    prostornine, Bunsenov gorilnik, ločevanje zmesi, kromatografija, ekstrakcija), GHS, H- in P-stavki, odmerek,
    izpostavljenost, LD50.
18. **`KEM-SS-4/laboratorijske-vaje-in-porocila`** – *Laboratorijske vaje in poročilo za maturo* (nova lekcija).
    Zapira veščine iz 6.1 in sestavo poročila iz 6.3 ter ozadje vaj 4, 25, 26, 35, 36: načrt poskusa in viri,
    zapis meritev, napake in negotovost, kritično ovrednotenje, kvalitativna analiza (neznana sol, neznana organska
    spojina), trdota vode, primer celotnega poročila.
19. **Drobne dopolnitve obstoječih lekcij** (brez nove lekcije): `KEM-SS-1/mnozina-snovi` (4.4.1 Mr proti M),
    `KEM-SS-1/plini` (4.4.5 lastnosti plinov), `KEM-SS-1/urejanje-enacb` (4.5.2 delčni prikazi, 4.5.5 agregatna
    stanja, 4.5.6 večatomni elementi), `KEM-SS-2/kemijsko-ravnotezje` (4.8.5 homogeno in heterogeno, 4.8.10 delčni
    prikaz, 4.8.11 okolje in organizmi), `KEM-SS-2/hitrost-reakcij` (4.7.6 encimi z vprašanjem; homogena in
    heterogena kataliza, stopnje reakcije kot opombi k 4.7.5 in 4.7.8), `KEM-SS-2/sibke-kisline-in-baze` (4.9.7
    delčni prikaz), `KEM-SS-3/halogenoalkani-in-alkoholi` (4.18.10 enačba alkohol + HX z vprašanjem). Skupaj
    11 postavk.
20. **`KEM-SS-4/mesane-maturitetne-naloge`** – *Mešane maturitetne naloge* (nova lekcija). **Manjka:** fizika ima
    `FIZ-SS-4/mesane-maturitetne-naloge`, kemija nima nič podobnega. Tri obstoječe lekcije KEM-SS-4
    (`splosna-in-anorganska-kemija`, `organska-kemija`, `kemijsko-racunanje`) so tematski pregledi s po 7 vprašanji,
    ne posnemajo pa zgradbe izpita. Predlog: naloge v obliki pole 1 (izbirni tip, razmerje 22 : 13 med splošno in
    anorgansko ter organsko kemijo, vse vsebine kataloga) in pole 2 (zaprti in polodprti tip: dopolnjevanje,
    nadomeščanje napačnih trditev, urejanje, reakcijske sheme, interpretacija grafa, računi po 2–6 točk), z navedbo
    sklopa kataloga pri vsaki nalogi in pregledom, iz katerega sklopa je bila napaka. Naloge morajo biti izvirne
    (ne prepisane iz poglavja 5 kataloga ali iz izpitnih pol RIC).

### Učinek predloga

Ob izvedbi predlogov 1–19 se pokritost dvigne s 115 »da« na 242 od 244: vse »manjka« in »delno« ter postavki 4.1.3 in
4.1.4 (zdaj le OŠ, zapre ju predlog 17). Ostaneta 4.5.1 in 4.5.4 (kemijska reakcija kot snovna sprememba), ki ju
zadošča pokriti v OŠ ali z enim stavkom v `KEM-SS-1/urejanje-enacb` (pokriti z dopolnitvijo K10, 10. 12. 2026). Najprej naj gredo predlogi 1, 2, 3 in 6 (računske naloge za polo 2), nato 7 in 8 (sklopa
4.11 in 4.13 sta zdaj skoraj prazna), nato 4 in 5 ter organski del. Pred pisanjem lekcij v KEM-SS-4 velja preveriti,
ali `server/vsebina/curriculum-data.js` za KEM-SS-4 pričakuje točno tri lekcije (vrstni red in dolžina poti učenja).


## Načrt dopolnitev (10. 12. 2026)

Načrt razvrsti vseh 106 postavk, ki po ponovni oceni niso »da« (delno 78, manjka 24, OŠ 4), v 30 paketov: 22
dopolnitev obstoječih lekcij in 8 novih lekcij. Vsaka postavka je v natanko enem paketu. Dopolnitev je izbrana, kadar
manjka le odstavek, rešeni primer ali vprašanje v »Preveri se«; nova lekcija le za povezano skupino vsaj treh odprtih
postavk ali za snov, ki je nobena lekcija ne obravnava. Pot nove lekcije sledi letniku, v katerem gimnazijski učni
načrt snov uči. Postavka preide v »da« šele, ko ima tudi rešeni primer ali vprašanje na ravni mature (pri računskih
ciljih računsko). Stolpec »Zdaj« pove sedanje ocene postavk v paketu, zadnji stolpec pa, koliko postavk paket premakne v »da«.
Lekcije pišeta in pregledata Opus (ali Fable); preverba s `node scripts/vsebina/check-lesson.js -q`.

### a) Dopolnitev obstoječe lekcije

| Paket | Lekcija | Postavke | Kaj dodati | Zdaj | V »da« |
|---|---|---|---|---|---|
| K2 – opravljeno 10. 12. 2026 | `KEM-SS-1/zgradba-atoma` | 4.2.7, 4.2.9 | Krajši zapis z žlahtnim plinom (Na, Cl⁻), poimenovati osnovno in vzbujeno stanje; dve vprašanji. | 2 delno | 2 |
| K3 – opravljeno 10. 12. 2026 | `KEM-SS-1/periodni-sistem` | 4.2.12 | Odstavek o polmeru kationa in aniona, vprašanje Na proti Na⁺ in Cl proti Cl⁻. | 1 manjka | 1 |
| K5 – opravljeno 10. 12. 2026 | `KEM-SS-2/oksidacijska-stevila` | 4.3.8 | Pravila imen binarnih spojin (Stockov zapis, grške predpone) z vprašanjem v »Preveri se«. | 1 delno | 1 |
| K6 – opravljeno 10. 12. 2026 | `KEM-SS-1/medmolekulske-sile` | 4.3.9, 4.3.10 | Indukcijske sile in pojem polarizabilnost v razlago, vprašanje z vrelišči halogenov. | 2 delno | 2 |
| K8 – opravljeno 10. 12. 2026 | `KEM-SS-1/mnozina-snovi` | 4.4.1 | Mr proti M (brez enote, g/mol) iz »Bolj natančno« v razlago, z vprašanjem. | 1 delno | 1 |
| K9 – opravljeno 10. 12. 2026 | `KEM-SS-1/plini` | 4.4.5 | Odstavek o stisljivosti, difuziji in zapolnitvi prostora, vprašanje v »Preveri se«. | 1 delno | 1 |
| K10 – opravljeno 10. 12. 2026 | `KEM-SS-1/urejanje-enacb` | 4.5.1, 4.5.2, 4.5.4, 4.5.6 | Snovna sprememba in znaki reakcije, naloga z delčnim prikazom, seznam večatomnih elementov (H₂ … S₈). | 2 delno, 2 OŠ | 4 |
| K11 – opravljeno 10. 12. 2026 | `KEM-SS-1/energija-pri-reakcijah` | 4.5.13, 4.5.14, 4.5.15, 4.5.16, 4.5.18 | Blok o standardni tvorbeni entalpiji, rešeni primer ΔH iz tvorbenih entalpij, fotosinteza; ozadje vaje 7 (kalorimetrični račun Q = m·c·ΔT ni dodan, vaja 7 ostaja »delno«). | 2 delno, 3 manjka | 5 |
| K12 – opravljeno 10. 12. 2026 | `KEM-SS-1/topnost-in-sestava-raztopin` | 4.6.4, 4.6.11 | Vprašanje o hidrataciji (NaOH se segreje, NH₄NO₃ ohladi) in naloga z delčnim prikazom raztopine. | 2 delno | 2 |
| K13 – opravljeno 10. 12. 2026 | `KEM-SS-2/hitrost-reakcij` | 4.7.6 | Odstavek o encimih (specifičnost, temperatura, pH) z vprašanjem v »Preveri se«. | 1 delno | 1 |
| K14 – opravljeno 10. 12. 2026 | `KEM-SS-2/kemijsko-ravnotezje` | 4.8.5, 4.8.10, 4.8.11 | Poimenovati homogeno in heterogeno ravnotežje, naloga z delčnim prikazom, primeri iz okolja in organizmov. | 3 delno | 3 |
| K15 – opravljeno 10. 12. 2026 | `KEM-SS-2/elektroliti-in-ionske-reakcije` | 4.9.3, 4.9.22 | Vprašanje z imeni oksokislin, hidrogensoli in hidratov; naloga z delčnim prikazom obarjanja. | 2 delno | 2 |
| K16 – opravljeno 10. 12. 2026 | `KEM-SS-2/sibke-kisline-in-baze` | 4.9.7 | Naloga z delčnim prikazom močne in šibke kisline v »Preveri se«. | 1 delno | 1 |
| K17 – opravljeno 10. 12. 2026 | `KEM-SS-2/galvanski-cleni-in-elektroliza` | 4.10.5, 4.10.7, 4.10.8 | Faradayev zakon z rešenim primerom in vprašanjem; polreakcije pri elektrolizi taline NaCl in raztopine KI (redukcija vode) z vprašanjem; baterija, svinčev akumulator, gorivna celica; vaji 5, 21. | 2 delno, 1 manjka | 3 |
| K18 – opravljeno 10. 12. 2026 | `KEM-SS-2/alkalijske-kovine-in-halogeni` | 4.12.3, 4.12.4, 4.12.5, 4.12.8 | Tališča in gostote proti Fe, Cu; vprašanje o plamenu; viri halogenov; H₂ + X₂, kislost HX. | 4 delno | 4 |
| K19 – opravljeno 10. 12. 2026 | `KEM-SS-4/anorganske-snovi-v-industriji-in-okolju` | 4.13.2, 4.13.3, 4.13.6, 4.13.7, 4.13.8 | Vprašanja o lastnostih H₂SO₄ in HNO₃, imenih klorovih soli, siliciju, steklu, cementu, nanodelcih. | 5 delno | 5 |
| K22 – opravljeno 10. 12. 2026 | `KEM-SS-3/ogljikovodiki` | 4.16.3, 4.16.5, 4.16.10 | Zakaj so alkani nereaktivni; adicije na alkine in cikloalkene; nafta, frakcionirna destilacija, topla greda. | 3 delno | 3 |
| K24 – opravljeno 10. 12. 2026 | `KEM-SS-3/halogenoalkani-in-alkoholi` | 4.17.1, 4.17.3, 4.18.6, 4.18.8, 4.18.10, 4.18.12 | Reakcija z NH₃, reaktivnost C–F do C–I, fermentacija, etri, alkohol + HX, metanol in glicerol. | 5 delno, 1 manjka | 6 |
| K25 – opravljeno 10. 12. 2026 | `KEM-SS-3/karbonilne-spojine` | 4.18.13, 4.18.14 | Karbonili iz alkinov in kislin (kalcijeve soli); adicije HCN, NaHSO₃, hidrazinov in 2,4-DNFH z rešenim primerom. | 1 delno, 1 manjka | 2 |
| K26 – opravljeno 10. 12. 2026 | `KEM-SS-3/karboksilne-kisline-in-derivati` | 4.18.18 | Kislinski kloridi, anhidridi, nitrili in shema medsebojnih pretvorb z vprašanjem. | 1 delno | 1 |
| K27 – opravljeno 10. 12. 2026 | `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` | 4.18.20, 4.18.21, 4.18.22, 4.18.23, 4.18.27 | Aldoze, ketoze, Fischerjeva in Haworthova formula, laktoza, glikozidne vezi, vprašanje z jodovico. | 5 delno | 5 |
| K30 – opravljeno 10. 12. 2026 | `KEM-SS-3/polimeri` | 4.20.4, 4.20.5 | Kavčuk (poliizopren), teflon in polietri z vprašanjem o monomerih. | 2 delno | 2 |

Skupaj 22 dopolnitev, 57 postavk; opravljene vse (K2, K3, K5, K6, K8, K9, K10, K11, K12, K13, K14, K15, K16, K17, K18, K19, K22, K24, K25, K26, K27 in K30).

### b) Nova lekcija

| Paket | Pot | Naslov | Postavke | Vsebina | Zdaj | V »da« |
|---|---|---|---|---|---|---|
| K1 | `KEM-SS-1/varno-eksperimentalno-delo` | *Varno eksperimentalno delo in osnove toksikologije* | 4.1.1, 4.1.2, 4.1.3, 4.1.4, 4.1.5, 4.1.6 | Spremenljivka in konstanta, pripomočki, tehnike ločevanja, piktogrami GHS, izpostavljenost, LD50; ozadje vaje 1. | 1 delno, 3 manjka, 2 OŠ | 6 |
| K4 | `KEM-SS-1/oblika-molekul` | *Oblika molekul in energija vezi* | 4.3.3, 4.3.4, 4.3.5, 4.3.6 | Odboj elektronskih parov (BeCl₂, BF₃, CH₄, NH₃, H₂O), koti, modeli, dolžina in energija vezi. | 4 delno | 4 |
| K7 – opravljeno 10. 12. 2026 | `KEM-SS-1/kristali-in-trdne-snovi` | *Kristali in trdne snovi* | 4.3.13, 4.3.14, 4.3.15, 4.3.16, 4.3.17, 4.3.19, 4.3.20, 4.3.21, 4.3.22 | Štiri vrste kristalov, amorfne snovi, diamant in grafit, koordinacijsko število, NaCl proti CsCl; vaja 9. | 7 delno, 2 manjka | 9 |
| K20 | `KEM-SS-3/zgradba-organskih-molekul` | *Hibridizacija, formule in imena organskih spojin* | 4.14.2, 4.14.3, 4.14.4, 4.14.6, 4.14.7 | sp³, sp², sp; delitev skeletov; skeletne in empirične formule; etri, nitrili, nitro in ciano skupina. | 4 delno, 1 manjka | 5 |
| K21 – opravljeno 10. 12. 2026 | `KEM-SS-3/mehanizmi-organskih-reakcij` | *Mehanizmi organskih reakcij* | 4.15.1, 4.15.2, 4.15.3, 4.15.4, 4.15.5, 4.16.4 | Elektrofil, nukleofil, radikal; homolitska in heterolitska prekinitev; substrat, reagent, shema; selektivnost halogeniranja. | 5 delno, 1 manjka | 6 |
| K23 | `KEM-SS-3/areni-in-fenoli` | *Areni in fenoli* | 4.16.9, 4.18.3, 4.18.4 | Pet elektrofilnih substitucij na benzenu z imeni produktov; fenol proti alkoholu, fenolati, dokaz s FeCl₃. | 1 delno, 2 manjka | 3 |
| K28 – opravljeno 10. 12. 2026 | `KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi` | *Lipidi, mila in detergenti* | 4.18.28, 4.18.29, 4.18.31, 4.18.32, 4.18.33, 4.18.34, 4.18.35 | Umiljivi in neumiljivi lipidi, voski, steroidi, žarkost, micele, mila proti detergentom; ozadje vaje 32. | 3 delno, 4 manjka | 7 |
| K29 – opravljeno 10. 12. 2026 | `KEM-SS-3/aminokisline-in-beljakovine` | *Aminokisline in beljakovine* | 4.19.5, 4.19.9, 4.19.10, 4.19.11, 4.19.12, 4.19.13, 4.19.14, 4.19.16, 4.19.18 | Delitev, izoelektrična točka, ninhidrin, kromatografija, D/L, shema peptida, konjugirani proteini; vaji 33, 34. | 5 delno, 4 manjka | 9 |

Skupaj 8 novih lekcij, 49 postavk; opravljene K7 (9 postavk), K21 (6 postavk), K28 (7 postavk) in K29 (9 postavk).

### Učinek in vrstni red

- Če so izvedeni vsi paketi, se »da« dvigne s 195 (stanje po vseh 22 dopolnitvah) na 244 od 244 (100 %; cilj ≥ 90 % je 220 postavk).
- Po novi lekciji K7: 204 (83,6 %). Po novi lekciji K21: 210 (86,1 %). Po novi lekciji K28: 217 (88,9 %). Po novi lekciji K29: 226 (92,6 %); cilj 220 (≥ 90 %) je dosežen.
- Samo dopolnitve (vse opravljene): 195 (79,9 %), cilja ne dosežejo. Cilj doseže na primer vse dopolnitve in nove lekcije
  K7, K21, K28 in K29: 195 + 31 = 226 (92,6 %).
- Prednost: najprej računski cilji za polo 2 (K17 Faradayev zakon in K11 standardne entalpije opravljeno), nato kratke dopolnitve,
  ki rabijo le vprašanje (K15, K16 in K19 opravljeno), nato K7 in K4 (sklop 4.3 je najšibkejši) in organski del.
- K11: če lekcija `KEM-SS-1/energija-pri-reakcijah` z dopolnitvijo postane predolga, se blok izloči v novo lekcijo
  `KEM-SS-1/standardne-entalpije` (iste postavke). Po dopolnitvi ima lekcija 2806 besed (cilj 1300–2300,
  `check-lesson.js` opozori); blok je ostal v lekciji.
- K14 in K17: po dopolnitvi imata `KEM-SS-2/kemijsko-ravnotezje` 3375 in `KEM-SS-2/galvanski-cleni-in-elektroliza`
  3125 besed (cilj 1300–2300, `check-lesson.js` opozori). Vsa dodana snov je v besedilu postavk (4.10.5 izrecno našteje
  baterije, akumulatorje in gorivne celice), zato je ostala v lekcijah; razdelitev lekcij odloči j.
- K18: po dopolnitvi ima `KEM-SS-2/alkalijske-kovine-in-halogeni` 3130 besed (cilj 1300–2300, `check-lesson.js`
  opozori). Dodana snov sledi postavkam 4.12.3, 4.12.5 in 4.12.8, zato je ostala v lekciji; razdelitev odloči j.
- K22, K24 in K25: po dopolnitvi imajo `KEM-SS-3/ogljikovodiki` 3274, `KEM-SS-3/halogenoalkani-in-alkoholi` 3318 in
  `KEM-SS-3/karbonilne-spojine` 2920 besed (cilj 1300–2300, `check-lesson.js` opozori). Pregled je skrajšal dodano besedilo,
  ki je presegalo postavke (hidrogeniranje alkinov, imena etrov, pot prek kislinskega klorida, ki ga dijak tedaj še ne pozna);
  ostalo je v besedilu postavk. Razdelitev lekcij odloči j.
- K26, K27 in K30: po dopolnitvi imajo `KEM-SS-3/karboksilne-kisline-in-derivati` 2743, `KEM-SS-3/polimeri` 2537 in
  `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` 3326 besed (cilj 1300–2300; `check-lesson.js` opozori pri zadnji). Pregled je
  skrajšal dodano besedilo pri K27 (podvojeni opis glikozidnih vezi, segrevanje jodovice, ponovitev α/β v »Bolj natančno«);
  ostalo je v besedilu postavk. Razdelitev odloči j.
- K7: nova lekcija `KEM-SS-1/kristali-in-trdne-snovi` ima po pregledu 2 2485 besed (pisec 2525; cilj 1300–2300; `check-lesson.js` ne opozori,
  meja opozorila je 2800). Pregled 2 je odstranil vrstice »Hitro preveri« in podvojene stavke, dodal pa potek vaje 9 v primer 3 in razlago KŠ 8 pri železu in natriju. Devet postavk (štiri vrste kristalov, amorfne snovi, diamant in grafit, KŠ, NaCl proti CsCl)
  ima vsaka razlago in vprašanje v »Preveri se« (8 vprašanj); povezave na `KEM-SS-1/kemijske-vezi` in
  `KEM-SS-1/medmolekulske-sile` namesto ponovitve vezi. Lekcija je `stanje: preverjeno` (pisec, pregled 2 in bralec 3, vsi Opus, 10. 12. 2026); generator nalog `dod-kem-ss-1-kristali-trdne-snovi`.
- K21: nova lekcija `KEM-SS-3/mehanizmi-organskih-reakcij` (za `KEM-SS-3/organske-reakcije`) ima 2590 besed (cilj 1300–2300;
  `check-lesson.js` ne opozori, meja opozorila je 2800). Šest postavk (elektrofil, nukleofil, radikal; homolitska in
  heterolitska prekinitev, karbokation, karboanion; shema; substrat, reagent, intermediat; vrsta mehanizma iz substrata in
  reagenta; selektivnost radikalskega halogeniranja) ima vsaka razlago in vprašanje v »Preveri se« (7 vprašanj); strukture
  in potek mehanizmov so risbe `:::risba skica`, brez ukrivljenih puščic (katalog jih ne zahteva). Na vrste reakcij,
  halogenoalkane in nukleofilno adicijo na karbonil se sklicuje, ne ponavlja jih. Lekcija je `stanje: preverjeno` (pisec,
  pregled 2 in bralec 3, vsi Opus, 10. 12. 2026). Postavka 4.16.9 ostaja »manjka« (paket K23),
  čeprav lekcija omeni bromiranje in nitriranje benzena kot primera elektrofilne substitucije.
- K28: nova lekcija `KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi` (za `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine`) ima 2461 besed
  (pisec 2720, pregled 2 skrajšal brez izgube postavk; cilj 1300–2300; `check-lesson.js` ne opozori, meja opozorila je 2800). Sedem postavk (umiljivi in neumiljivi lipidi,
  triglicerid in vosek, maščobe v prehrani, žarkost, steroidni skelet, delovanje površinsko aktivnih snovi, mila proti
  detergentom) ima vsaka razlago in vprašanje v »Preveri se« (8 vprašanj); 4.18.30 je dodana kot vir. Strukture (triglicerid,
  ester voska, holesterol, stearat, dodecil sulfat, micela, gladina z milom) so risbe `:::risba molekula/skica`. Lekcija se na
  osnovo trigliceridov in umiljenja v `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` ter na radikalsko verigo v
  `KEM-SS-3/mehanizmi-organskih-reakcij` sklicuje in ju ne ponavlja; stare lekcije ne spreminja (skrajšanje odloči j).
  Ozadje vaje 32 (potek, izsoljevanje, preizkusi mila, račun mase mila v Primeru 1, micele) je zdaj »da«. Lekcija je
  `stanje: preverjeno` (pisec, pregled 2 in bralec 3, vsi Opus, 10.–11. 12. 2026).
- K29: nova lekcija `KEM-SS-3/aminokisline-in-beljakovine` (za `KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi`) ima 2533 besed
  (pisec 2651, pregled 2 skrajšal; cilj 1300–2300, dlje zaradi devetih postavk in desetih vprašanj; `check-lesson.js` ne opozori, meja opozorila je 2800). Devet postavk (delitev aminokislin, ninhidrin in
  biuret, kromatografija in R_f, D/L v Fischerjevi formuli, izoelektrična točka, shema nastanka peptida, aminokisline iz
  formule tripeptida, zgradba in konjugirane beljakovine, esencialne aminokisline) ima vsaka razlago in vprašanje v »Preveri se«
  (10 vprašanj); 4.19.4, 4.19.6, 4.19.7 in 4.19.8 imajo novo lekcijo kot dodaten vir. Strukture (alanin in splošna formula,
  Fischerjevi formuli D in L, dipolarni ion, shema glicin + alanin, tripeptida, serin, valin) so risbe `:::risba molekula/skica`,
  kromatograma `:::risba skica`. Lekcija se na peptidno vez, ravni zgradbe, denaturacijo in biuret v
  `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine`, na kiralnost v `KEM-SS-3/izomerija` ter na amine in dipolarni ion v
  `KEM-SS-3/dusikove-organske-spojine` sklicuje in jih ne ponavlja; stare lekcije ne spreminja (skrajšanje odloči j).
  Ozadje vaje 33 (ninhidrin, potek kromatografije, R_f) je zdaj »da«, vaja 34 ima novo lekcijo kot dodaten vir. Lekcija je
  `stanje: osnutek` (pisec Opus, pregled 2 Opus, 10.–11. 12. 2026); pregled 3 in generator nalog sta naslednja koraka.
- K27, K28, K29: lekcija `KEM-SS-3/ogljikovi-hidrati-lipidi-beljakovine` se dopolni pri ogljikovih hidratih; ali se po
  novih lekcijah o lipidih in o aminokislinah njen del o lipidih in beljakovinah skrajša, odloči j.
- Zunaj paketov (niso postavke poglavja 4): predlog 18 (`KEM-SS-4/laboratorijske-vaje-in-porocila`, veščine 6.1 in
  6.3, vaje 4, 25, 26, 35, 36) in predlog 20 (`KEM-SS-4/mesane-maturitetne-naloge`) iz razdelka »Vrzeli za 4. letnik«
  ostaneta odprta.
- Štiri lekcije, dodane po prvi oceni, so od PR #1459 `stanje: preverjeno` (strokovno jih ni pregledal človek).
