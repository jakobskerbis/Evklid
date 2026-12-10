# Pokritost matematičnega preverjanja: sodba s SymPy (6. 12. 2026)

Naročilo j (6. 12. 2026, nit »Povečaj pokritost matematičnega preverjanja«): čim večji delež učenčevih rezultatov,
korakov in odgovorov naj preveri deterministična koda, neodvisno od jezikovnega modela; nikoli z nezanesljivimi
potrditvami; brez višjega stroška AI na učenca.

## Kaj je novo (PR #1384)

- `server/preverjanje/naloga.js`: prepozna nalogo (enačba, neenačba, sistem, odvod, določeni in nedoločeni integral,
  vrednost, izraz, razstavljanje, ničle, stacionarne točke, ekstrem, teme, pretvorba enot) in prevede slovenski zapis
  (decimalna vejica, »:« in »÷« z ulomki, U+2212, »log« = lg, »tg«, stopinje, LaTeX, tudi `\sqrt3`) v zapis za SymPy.
  Razdeli prvo sporočilo z nalogo in odgovorom (AUDIT-119).
- `server/preverjanje/sodba-cas.js`: sodba z obstoječim delavcem SymPy (`server/cas/worker.py`, ukazi korak, solve,
  equal, diff, int, value, units), ko `stepVerdict` ne sodi. Potrditev samo, ko se končni odgovor ujema z referenco iz
  naloge (simbolno ali z dovoljeno zaokrožitvijo) in je prebrano **vse** učenčevo besedilo (`vsePrebrano`, četrti
  pregled): vsak zapis razumljen, nobeno število zunaj prebranih zapisov, vsaka beseda zunaj zapisov z majhnega seznama
  nevtralnih besed, pri enačbah nobeno golo število (»x = 8 ali pa 6«, »odgovor: 2«), noben kandidat hkrati sprejet in
  zavrnjen, nobena veriga »x = log_2 8 = 4«; sicer brez sodbe. Poleg tega mora biti vsak sprejet del odgovora res
  preverjen (`vsiDeliPrebrani`, peti pregled): drugi zapis ob pravem (»1000 ali pa 1024«, »x = 6, y = 2«), korak, ki ga
  ne preverimo, ali pogoj, ki ga končne vrednosti ne izpolnjujejo, pomeni: brez sodbe. Končni odgovor mora biti v
  zahtevani obliki (izračunan, okrajšan, do konca razstavljen nad celimi števili, poenostavljen, v zahtevani enoti);
  zaokrožen le, ko naloga zaokroževanje zahteva ali je točna vrednost iracionalna (vsaj 2 decimalki). Naloge z dodatnim
  pogojem ali delom (»kjer je x pozitiven«, »v točki«, »in zapiši vsoto«, »nato še«) in odgovori z zapisom druge osebe
  (»sošolec pa x = 5«) niso sojeni. Na poznejših sporočilih sodimo le, ko inštruktorjevo zadnje vprašanje velja za
  nalogo (»Kaj dobiš?«, namig o metodi, »Izračunaj še $y$.«); vprašanje po drugi količini ali novem računu (»Kolikšna
  je vsota rešitev?«, »Integriraj še $2x + 1$.«, »Kaj dobiš pri x = 3?«) pomeni: brez sodbe (šesti pregled). Rešitve
  enačb morajo biti v končni obliki (ne »x = 18/3«, »x = log_2 8«) in v intervalu naloge; zožen odgovor (»x = 2 ali
  x = 3, torej x = 2«) ni sojen. Notranja skladnost verige nikoli ne da »pravilno«. Napaka: napačen korak, napačen vmesni rezultat ob pravem končnem, napačno splošno
  pravilo (»(a^m)^n = a^(m^n)«, protiprimer SymPy). Besedno opisan postopek (»prečrtam 9 zgoraj in spodaj«) potrdi le
  rezultat (status `rezultat`); enako pravilo, ki ga SymPy ne zna ne potrditi ne ovreči, ali dvoumno zapisano pravilo
  (»a^mn«, »1/ab«). Hipoteze (»Če je x = 4 …«), zavrnjeni kandidati, pogoji (»pogoj: x > 1«) in vprašanja
  na koncu (»a je to to?«) niso trditve.
- `server/app.js`: en blok za stikalom `EVKLID_SODBA_CAS` (**od 10. 12. privzeto vklopljeno**, kartica j »Najprej popravi, nato
  vklopi« 9. 12.; `EVKLID_SODBA_CAS=0` izklopi in vrne vedenje, kot je bilo na `main`). Prvo sporočilo s sodbo kode ni »trditev«: opomba gre modelu, odgovor ni zadržan in ni ponovnega
  odgovora (nov strošek AI bi zahteval kartico j). Anonimni dnevni števec `kv.sodbe_kode` (brez besedila in učenca).
- `server/cas.js`: neobvezen rok klica (`opts.rok`). Klicatelj s proračunom (sodba v klepetu) ob izteku dobi »brez
  sodbe« in ne čaka v vrsti dlje od roka; klic, ki pride na vrsto po roku, se ne izvede. Proces SymPy ob izteku
  proračuna računa naprej (ga ne ubijemo, zato naslednji klic ne plača ponovnega zagona), vrsta počaka nanj ali na
  skupni rok 9 s; iztek proračuna ni izpad za Stražo.
- `server/sodba-koraka.js` (datoteka kalkulatorja; lastnik, nit »Prevzemi kalkulator«, odobril 6. 12.): samo izvoz
  `WRONG_RULES`, `PARTIAL_RULES`, `RIGHT_RULES`.
- `scripts/meritve/generiraj-sodbe.mjs`: 2.400 novih primerov z referenco po konstrukciji (BigInt ulomki, brez SymPy).
- `test/fixtures/slepi-nabor-v1.json`: 300 primerov, ki jih je napisal ločen agent (Opus) brez vpogleda v kodo in
  obstoječe nabore; reference preveril s 162 preverbami SymPy. Po prvi meritvi je razvojni nabor (gl. spodaj).
- `scripts/meritve/pokritost-sodbe.mjs --cas [--gen 2400] [--slepi]`, `test/preverjanje/sodba-cas.test.js` (33 testov).

## Izid

k/n z 95-% intervalom (Wilson). Pokritost in pravilne sodbe: večje je boljše. Lažne potrditve in lažne zavrnitve:
manjše je boljše, pričakovano 0.

### Slepi nabor, prva meritev (neodvisna, na `67ea6f4b`)

| Meritev | Main | S SymPy |
|---|---|---|
| Pokritost | 9/300 (3,0 %) | 71/300 (23,7 %; 19,2–28,8 %) |
| Pravilna sodba od presojenih | – | 64/71 (90,1 %) |
| Lažne potrditve | – | 0/36 |
| Napačen postopek potrjen kot pravilen | – | 4 |
| Lažne zavrnitve | – | 3/24 (2 od teh že na `main`, v `stepVerdict`) |

Napake te meritve so popravljene (napačno splošno pravilo, `\sqrt3`, opisan postopek v vrstici z enačbo). Po popravkih
in po popravkih četrtega do devetega pregleda, na veji z združenim `main` (b1fc2862, vsebuje #1385; slepi nabor je odslej
razvojni): 54/300 (18,0 %; 14,1–22,7 %), 0 lažnih potrditev, 0 potrjenih napačnih postopkov, 0 lažnih zavrnitev
(s-140 in s-199 iz `stepVerdict` je lastnik kalkulatorja popravil v #1385: dvoumen √a/b zdaj brez sodbe).

### Četrti neodvisni pregled (Opus): krpanje besed ne zadošča

Pregledovalec je našel še ~25 oblik, pri katerih je koda potrdila odgovor z neprebranim delom (»x = 8 ali pa 6«,
»x je 8 ali 6«, »x = 8\n6«, »… končna rešitev: x = 2«, »x = 2 ali x = 3, a 3 ne pride v poštev«, »x = 3\ny = 2 ali 4«,
»x > 2 in x < -2«, »f''(x) = 3«, »(uv)' = u'v'«) in priporočil zaprto branje namesto novih izrazov za zavrnitev.
Uvedeno (`vsePrebrano`); vse njegove oblike so v testu in nobena ne da več »pravilno« (`stepVerdict` na poznejših
sporočilih, kot na `main`, ni del tega PR in je prijavljen lastniku). Cena: pokritost je nekoliko manjša (matura 48 → 45,
v2 isto sporočilo 14 → 12, slepi 67 → 61; večje je boljše), lažnih potrditev pa ostaja 0 (pričakovano 0). Presek
»x > -2 in x < 2« ni več lažna zavrnitev (brez sodbe).

### Peti neodvisni pregled (Opus): 275 novih primerov

Pregledovalec je napisal 199 napačnih, nepopolnih ali omahujočih odgovorov in 76 pravilnih. Na `5ed20d50` je koda
92 od 199 označila »pravilno« (glavni vzroki: drug zapis ob pravem ni bil preverjen, preverjena le zadnja alternativa,
rezultat enak nalogi, a ne izračunan ali razstavljen, zaokrožitev pri točni nalogi, prezrt dodatni pogoj naloge).
Po popravkih: 0 resničnih lažnih potrditev na istih 199 primerih (pričakovano 0; manjše je boljše). Ostanejo trije,
ki jih pregledovalec šteje za napačne, mi pa jih puščamo: »4^(x+1) = 8^(x-1) … x = 5« je pravilno; »x > 3 ali x > 4«
je točno množica rešitev (odvečen zapis); »2^3/2 - 0 = 4« pri ∫₀² 2x dx ima pravo vrednost po napačni poti, česar iz
vrednosti ni mogoče ločiti (omejitev, zapisana spodaj). Pravilni odgovori: 69 od 76 potrjenih, 0 lažnih zavrnitev
(večje je boljše oziroma pričakovano 0). Popravljeno je še branje `log_10(x)` (prej `log_1(0)(x)`).

### Šesti neodvisni pregled (Opus): ~620 novih primerov

Na `d710b902` je pregledovalec našel 8 vzrokov lažnih potrditev (interval naloge, zožen odgovor v istem stavku,
pogoj »x ≠ 3«, drug red odvoda ali več delov naloge, napačna oblika, zaokrožitev brez zahteve, inštruktor je vprašal
nekaj drugega) in eno lažno zavrnitev (»a + 3b«: črka »a« je bila prebrana kot veznik). Vse je popravljeno in v testu.
Po popravkih na njegovih ~520 napačnih odgovorih: 0 resničnih lažnih potrditev (pričakovano 0; manjše je boljše; 5
primerov, ki jih je sam označil za napačne, so pravilni, npr. »2 < x«, »5!/3! = 20«); pravilni: 63 od 84 potrjenih,
0 lažnih zavrnitev. Cena: zaokrožen rezultat potrdimo le, ko ga naloga zahteva (»Izračunaj √50.« → »7,07« ni več
potrjen), zato je pokritost na maturi 38/121 (prej 45; večje je boljše; cilj prve faze 30 % dosežen).

### Sedmi neodvisni pregled (Opus): 486 novih primerov

Na `207ad9fd` je pregledovalec našel 36 lažnih potrditev v treh skupinah in 11 lažnih zavrnitev:
- naloga omeji množico števil (»naravna števila«, »celoštevilske rešitve«, »x ∈ N«): taka naloga zdaj nima sodbe kode;
- napačen pogoj (»log(x − 1) = 1, pogoj x > 0«): pogoj je prebran le, če res opiše mejo definicijskega območja
  (numerična preizkušnja levo in desno od meje), sicer ni potrditve;
- inštruktor je vprašal nekaj drugega (»Koliko je odvod pri x = 2?«, »Katera rešitev je liha?«, »Zdaj razstavi
  levo stran.«): potrditev je odslej mogoča le na splošno vprašanje (»Je prav?«, »Kaj dobiš?«) ali namig o metodi
  (»Uporabi Vietovo pravilo.«); vprašanje o drugi količini ali drugem izrazu ne da nobene sodbe;
- lažne zavrnitve: zapis »f(x) = x^2 − 4 = 0«, podkorak integrala na namig inštruktorja, periodična decimalka
  »0,8(3)«, ločilo tisočic »1.000«: zdaj brez zavrnitve.

Po popravkih na njegovih primerih: 0 resničnih lažnih potrditev (pričakovano 0; manjše je boljše; 2 primera, ki ju je
sam označil za napačna, sta pravilna), 0 lažnih zavrnitev na pravilnih (pričakovano 0), potrjenih 78 od 117 pravilnih
(večje je boljše). Prejšnji pregledi (4.–6.) ostanejo čisti. Cena na razvojnih naborih: nič (matura 38/121, generirano
2.320/2.400); slepi nabor 57 → 56/300 (s-066 »Uganil sem x = 2, ker 4 − 10 + 6 = 0« nima več sodbe: račun v utemeljitvi ni
prebran; »Katere so?« šteje kot splošno vprašanje).

### Osmi neodvisni pregled (Opus): 521 novih primerov

Na `ef177be4` je pregledovalec našel ~98 lažnih potrditev v desetih skupinah in 3 lažne zavrnitve. Glavni vzrok:
besedilo naloge je bilo brano odprto (iskali smo znane dodatke), zato so ušli novi: pogoj ali interval pri ničlah
(»na [0, 3]«, », x ≥ 0«), »v ℕ:«, drugo vprašanje v nalogi (»Koliko je f'(2)?«, »F(0) = 3«), zahteva oblike (»Rezultat
zapiši z ulomkom.«, »v stopinjah«, »z intervalom«, »Zaokroži na stotinke.«) in učenčev postopek pred »dobim« (»Ker je
(x+1)^2 = x^2 + 1, dobim …«), ki je bil prebran kot del naloge. Popravki:
- **zaprto branje naloge**: vsako besedilo naloge mora biti prebrano (besede le s seznama navodil, en sam matematični
  zapis, pri sistemu en na enačbo; interval in »na N decimalk« le, kjer ju sodba upošteva); sicer ni nobene sodbe kode;
- končna oblika še pri odvodu (»3x^(3-1)«, »2x^1 + 0«), nedoločenem in določenem integralu (»2x^2/2 + C«, »16/6«,
  »8/3 − 0«), temenu (»p = 4/2«; obe koordinati, ne dvakrat p), pretvorbi (»2 · 1000 m«; vsi deli verige v radiane
  enaki; zaokrožena pretvorba »27,8 m/s« le, ko naloga zahteva zaokroževanje) in pri vprašanju »Koliko je $…$?«
  (»6/8«, »2^10«);
- »2^3 x^2« ni poenostavljeno, »2/ab« je dvoumno deljenje, oznaka »g'(x)« pri nalogi s f ni odvod naloge;
- lažne zavrnitve: »(x^2)' = 2x« je odvod dela (ni prebran), dva para rešitev sistema, »x_1 + x_2«.

Po popravkih na njegovih primerih: 0 resničnih lažnih potrditev (pričakovano 0; manjše je boljše; ostane »(x + 1)^2/2
+ C«, ki je pravilna primitivna funkcija), 0 lažnih zavrnitev (pričakovano 0), potrjenih 155 od 195 pravilnih (večje je
boljše). Pregledi 4–7 ostanejo čisti. Cena: v2-isto 12 → 11/55 (naloga s pripisom »rad bi celo rešitev da preverim
svojo:« ni zaprto prebrana), drugi nabori brez izgube (matura 38/121, slepi 56/300, generirano 2.320/2.400).

### Deveti neodvisni pregled (Opus): 623 novih primerov

Na `49dc9962` je pregledovalec napadel nove mehanizme osmega pregleda in našel 85 lažnih potrditev v sedmih skupinah
ter 3 lažne zavrnitve:
- nedokončana oblika, ki jo skrije zapis LaTeX (»10x^{1}«, »(4)(3)x^2«, »\frac{3x^3}{3} + C«, »6·(x^2/2) + C«,
  »3(2x)«, »x^0«): oklepaji okrog števil se zdaj odstranijo pred preverjanjem, produkt dveh števil ni končna oblika;
- vrednost določenega integrala ali odgovor na »Koliko je $…$?« iz samih števil mora biti okrajšano število (»9 − 1«,
  »8/3 − 1/3«, »2√18«, »cos 60°« niso); pri »Koliko je« morajo biti vsi deli verige enaki vprašanemu zapisu;
- ponovljena vrednost (»x_1 = 2, x_2 = 3, končna rešitev x = 3«): končni odgovor je zadnji del (tu nepopoln);
- zaokroževanje v nalogi je sprejeto le pri vrednosti, izrazu in določenem integralu (pri enačbi, pretvorbi ali temenu
  naloga z »na dve decimalki« nima sodbe); »e − 1« ni odgovor »na dve decimalki«;
- meje integrala za »dx« (»|_0^2«, »[0, 3]«) in »ln(x − 2) + C« brez absolutne vrednosti: brez potrditve;
- lažne zavrnitve: »log_2 2^3« se zdaj bere kot log_2(2^3).

Po popravkih na njegovih primerih: 0 resničnih lažnih potrditev (pričakovano 0; manjše je boljše; ostanejo le primeri,
ki jih je sam označil za napačne, a so pravilni, npr. »1 + 2x«, »30,0«, »cos(2x)·2«), 0 lažnih zavrnitev (pričakovano 0),
potrjenih 144 od 166 pravilnih (večje je boljše). Pregledi 4–8 ostanejo čisti. Razvojni nabori brez izgube (matura
38/121, generirano 2.320/2.400, v2-isto 11/55).

### Deseti neodvisni pregled (Opus): 596 novih primerov

Na `main` po združitvi #1384 (stikalo izključeno) je pregledovalec našel 45 lažnih potrditev in 25 lažnih zavrnitev
v štirih skupinah:
- ukazi LaTeX, ki jih je pretvorba tiho izbrisala (»\pm«, »\lvert … \rvert«, »\arccos«, »\dfrac«, »\div«,
  »\overline«, »\binom«, »\implies«): znani ukazi se zdaj prevedejo (±, |…|, arccos, :, ⇒), vsak drug ukaz označi
  zapis kot neprebran in koda ne sodi; ob »±« in |…| v prvem sporočilu ne sodi niti `stepVerdict`;
- kompleksne rešitve (»x = 2i«): worker rešuje v realnih številih, zato odgovor z »i« nima sodbe;
- inštruktor nalogo spremeni z besedami (»Obrni predznak pri 6.«, »Zamenjaj sin x s cos x.«, »Pomnoži 5x z dva.«):
  potrditev le, ko je tudi stavek pred vprašanjem iz zaprtega seznama splošnih besed ali namig o metodi;
- oblika odvoda (»(x + 1 − x)/(x + 1)^2«, »((x + 1) − x)/…«): vsota v oklepaju mora biti poenostavljena, oklepaj z
  notranjim oklepajem in vsoto ni končna oblika;
- lažne zavrnitve: pomožni odvodi (»u' = 2x«, »g'(x) = 2x«) brez imenovane funkcije niso odvod naloge, oznake
  substitucije in per partes (»u = x«, »t = x^2 + 1«) niso integral; »sin 30« brez enote (stopinje ali radiani?) nima sodbe.

Po popravkih na njegovih primerih: 0 lažnih potrditev (pričakovano 0; manjše je boljše), 0 lažnih zavrnitev
(pričakovano 0; manjše je boljše), potrjenih 173 od 254 pravilnih (večje je boljše; ostalo varna odpoved). Pregledi 7–9
ostanejo čisti (razen znanih napačnih oznak pregledovalcev). Razvojni nabori brez izgube: matura 38/121, koraki 14/28,
v2-isto 11/55, generirano 2.320/2.400, slepi 54/300 (večje je boljše), povsod 0 lažnih potrditev in 0 lažnih zavrnitev.

### Enajsti neodvisni pregled (Opus): 998 novih primerov

Na PR #1421 je pregledovalec našel 41 lažnih potrditev in 32 lažnih zavrnitev:
- omejitev inštruktorja, skrita za »Dobro.« ali »Ok.« (»Upoštevaj, da iščemo samo pozitivne rešitve. Dobro. Kaj
  dobiš?«): zdaj se berejo vse povedi; potrditev le, ko so vse iz zaprtega seznama ali namig o metodi;
- neokrajšana oblika (»2x/(x^2)«, »2/(2x)«, »(x + 1)/(x + 1)^2«, »2(x^2 + 1)(2x)«, »3x^2 + C + C«, »(x + 1)(1 + x)«,
  »((x − 3))«, »2·x + x^0«, »−1 + 0i«): nova preverba skupnega faktorja, dveh števil v produktu, enakih faktorjev;
- dvoumen ali šolsko nedefiniran zapis (»log10 x«, »e^2x«, »x^1/2«, »1/2x«, »0^0«, kubni koren negativnega števila,
  »2\frac{1}{2}«): brez sodbe;
- lažne zavrnitve na vprašanje po delu (»integral prvega člena«, »Katera rešitev odpade?«, »v primeru x ≥ 2«,
  »ko rešiš kvadratno enačbo«): brez sodbe.

Po popravkih na njegovih primerih: 0 lažnih potrditev (pričakovano 0; manjše je boljše), 0 lažnih zavrnitev
(pričakovano 0), potrjenih 179 od 345 pravilnih (večje je boljše; ostalo varna odpoved). Pregledi 7–10 ostanejo čisti.
Razvojni nabori: matura 37/121 (prej 38; izpadla je edina sodba, ki ni ustrezala pričakovani: log-definicijsko je
koda prej označila »napačno« namesto »nepopolno«; zdaj vseh 37 od 37 pravilnih), koraki 14/28, v2-isto 11/55,
generirano 2.320/2.400, slepi 54/300 (večje je boljše); povsod 0 lažnih potrditev in 0 lažnih zavrnitev.

### Dvanajsti neodvisni pregled (Opus): 835 novih primerov

Pregledovalec je našel 55 lažnih potrditev in 13 lažnih zavrnitev:
- namig, ki nalogo omeji (»Uporabi samo cela števila.«, »… v množici celih števil?«, »povej le eno rešitev«): nove
  besede v seznamu »druga količina« (cel…, množic…, lih…, sod…, samo, le, eno, brez, faktor…, linearn…, tretj…);
- določen integral »na N decimalk«: odgovor mora imeti natanko N decimalk;
- teme: del verige z obrazcem (»p = b/(2a) = 2«, »q = c − b«) ni prebran; sprejeti so le pravilni obrazci
  (»−b/2a«, »−D/4a«, »c − b^2/4a«, »f(p)«);
- zavrnitev, ki se lahko nanaša na več kandidatov (»x = 4 tudi«, »odpadeta«, »ta ne ustreza«, »ki pa ne ustreza«):
  brez sodbe; »ta«, »ki« niso spremenljivke;
- neizračunan ostanek (»√9«, »|3|«, »−(−2x)«, »sin(0)«, »ln(e)«, »sin(π/2)«, »(2x^2 + 3x)/x«): ni končna oblika;
- unija neenačb z istosmernima deloma (»x > 3 ali x > 5«): ni končna oblika;
- dvoumen zapis (»log_2 4x«, »√2x«, »√x+1«, »8 : 2(2 + 2)«, »1/2x«, »e^-2x«, »6!« v TeX, »√(−4)«): brez sodbe;
- okrajšan ulomljen izraz brez pogoja (»(x^2 − 1)/(x − 1)« → »1 + x« brez »x ≠ 1«) in »x·4«: ni končna oblika;
- »Pomnoži z dve. Koliko je …?«: potrditev vrednosti le, ko so povedi pred vprašanjem splošne;
- lažne zavrnitve: tisočice s presledkom in decimalno vejico (»2 000,5«), enota dl, učenec se popravi
  (»ne, popravek: …«).

Po popravkih na njegovih primerih: 0 lažnih zavrnitev (pričakovano 0), 15 primerov s potrditvijo, ki jih je
pregledovalec označil kot napačne, a so po naši presoji matematično pravilni (»p = −b/2a = 2«, »f'(x) = e^−2« za x/e^2,
»(4x^3)«, »x^2 + 2x + 1« na »Koliko je (x+1)^2?«, »= 2,0«) ali mejni (»√2 = 1,41« z »=« namesto »≈«;
»x(x − 5) = −6 … x = 2 ali x = 3«: pravi končni odgovor z nedokazanim skokom). Pregledi 7–11 ostanejo čisti.
Razvojni nabori: matura 37/121, koraki 14/28, v2-isto 11/55, generirano 2.320/2.400, slepi 54/300 (večje je boljše);
povsod 0 lažnih potrditev in 0 lažnih zavrnitev (pričakovano 0).

### Trinajsti neodvisni pregled (Opus): 876 novih primerov

Vseh 41 lažnih potrditev je imelo en sam vzrok: kratka beseda »ni« (»x = 6 → ni rešitev«, »… Ni rešitev.«) se je brala
kot račun n·i, zavrnitev se je pripisala temu »računu« in ne učenčevemu kandidatu. Popravki:
- »ni«, »je«, »bo«, »bi« niso spremenljivke; zavrnitev ali dvom (»ampak«, »vendar«, »morda«, »ne vem«), ki ga ne
  pripišemo kandidatu, ali umik v besednem koraku (»Delim s 3 in dobim x = 6, ampak to ni prav«) prepreči potrditev
  pri vseh vrstah nalog; nove zavrnitve »izpade«, »ne obstaja«, »ni prav«;
- lažne zavrnitve (28): »Kandidata sta …« ni končni odgovor; vprašanje o dobljeni enačbi, o meji integrala, o odvodu
  dela (»Odvajaj $x^2$.«); veriga za del naloge v prvem sporočilu; ulomki ½ in zapis operacije »/ +7« (brez sodbe).

Po popravkih na njegovih primerih: 0 lažnih zavrnitev (pričakovano 0), 5 potrditev, ki jih je pregledovalec označil
kot napačne, a so vrednosti pravilne (∫ od 0 do 1 (2x + 1) dx = 1 + 1 = 2; ∫ od −1 do 1 (2x + 1) dx = 2), potrjenih 134
od 272 pravilnih (večje je boljše). Pregledi 7–12 ostanejo čisti (razen znanih napačnih oznak). Razvojni nabori: matura
37/121, koraki 14/28, v2-isto 11/55, generirano 2.320/2.400, slepi 53/300 (večje je boljše; ena ujeta napaka manj,
zdaj varna odpoved); povsod 0 lažnih potrditev in 0 lažnih zavrnitev (pričakovano 0).

### Štirinajsti neodvisni pregled (Opus): 1.117 novih primerov – strožje pravilo

Pregledovalec je našel 59 lažnih potrditev: zavrnjen kandidat, zapisan drugače kot sprejeti (»x1 odpade«, »x = 6/2 ne
ustreza«, »−\sqrt2 odpade«) ali zavrnitev v oklepaju ob napačnem kandidatu (»x1 = 6, x2 = 1 (x1 ne ustreza)«), ter
okoli 80 lažnih zavrnitev, ko je v sporočilu še kaj drugega (tuja rešitev, »ah ne«, Photomath, del b), vsota korenov).

Namesto krpanja posameznih zapisov velja zdaj strožje pravilo: **sporočilo z zavrnitvijo, popravkom, dvomom, tujim
virom, drugo nalogo ali stranskim izračunom nima sodbe kode** (ne potrditve ne napake; odloči jezikovni model kot
doslej). Dodatno: istovetnost in pomožna enačba pri neenačbi nista korak naloge; »C + 1« ni končna oblika; »Kaj, če …«.

Po popravku na njegovih primerih: 5 potrditev od 710 napačnih, vse po naši presoji pravilne ali mejne (vprašanje
»Ali sta rešitvi x = 2 in x = 3?« s pravilnima vrednostma; »x = 6« pri √(x + 3) = x − 3 brez preizkusa; »4x ?? 🤷«),
1 lažna zavrnitev od 412 (dve nalogi v istem sporočilu brez glagola: »x^2 = 4 … x^2 = 9«). Pregledi 7–13 ostanejo čisti.
Razvojni nabori: matura 37/121 (enako), koraki 14/28, v2-isto 10/55 (prej 11; »tuja rešitev« je zdaj varna odpoved),
generirano 2.320/2.400, slepi 52/300 (prej 53); povsod 0 lažnih potrditev in 0 lažnih zavrnitev (pričakovano 0).

### Petnajsti neodvisni pregled (Opus): 853 novih primerov

Besedne zavrnitve, sopomenke, napake v pisanju, angleščina, prečrtano (~~…~~, \cancel) in \text{ni rešitev} so vse
brez sodbe (strožje pravilo drži). Vseh 111 lažnih potrditev je imelo en vzrok: zavrnitev z znakom kot samostojen del
sporočila (»x = 3, x = −3 → ∅«, »→ ✖«, »🚫«, »✓ … ✕«, »→ (−)«, »{}«). Popravek: znak zunaj zaprtega seznama
matematičnih in ločilnih znakov ali osamljen operator pomeni »brez sodbe«. Po popravku na njegovih primerih:
0 lažnih potrditev od 641 napačnih (pričakovano 0; manjše je boljše), 0 lažnih zavrnitev od 212 pravilnih, potrjenih
124 (večje je boljše). Pregledi 7–14 ostanejo čisti (razen znanih napačnih oznak pregledovalcev). Razvojni nabori:
matura 37/121, koraki 14/28, v2-isto 10/55, generirano 2.320/2.400, slepi 52/300 (večje je boljše); povsod 0 lažnih
potrditev in 0 lažnih zavrnitev.

Znana omejitev (vključitev v app.js, ne ta modul): naloga, ki jo je inštruktor zastavil dve sporočili nazaj, se ne
upošteva (DRUGA_NALOGA bere le zadnje sporočilo inštruktorja); verjetnejši izid je napačna zavrnitev pravilnega
odgovora na vajo, redkeje potrditev.

### Šestnajsti neodvisni pregled (Opus): 975 novih primerov

Enačbe (definicijsko območje, tuje rešitve, absolutna vrednost, ulomljene, eksponentne, logaritemske), neenačbe,
trigonometrija, sistemi, zaokroževanje, odvodi, integrali, razcep, ničle, teme in pretvorbe so zdržali brez lažne
potrditve. Vseh 29 lažnih potrditev je imelo en vzrok: račun z enotami v nalogi z izrazom (»Izračunaj 2 dm · 3 m« →
»6 dm^2«), kjer so se enote brale kot črke. Popravek: naloga z izrazom, ki vsebuje enote, nima sodbe (pretvorbe ostanejo
na poti z enotami); worker pri neznani predponi enote (»dg«, »mN«, »kL«) vrne »ne vem« namesto »napačno«; negativna
osnova z ulomljenim eksponentom (»(−8)^(2/3)«) nima sodbe. Po popravku na njegovih primerih: 0 lažnih potrditev od
495 napačnih (pričakovano 0; manjše je boljše), 0 lažnih zavrnitev od 480 pravilnih, potrjenih 276 (večje je boljše).
Pregledi 7–15 ostanejo čisti (razen znanih napačnih oznak). Razvojni nabori brez spremembe: matura 37/121, koraki
14/28, v2-isto 10/55, generirano 2.320/2.400, slepi 52/300; povsod 0 lažnih potrditev in 0 lažnih zavrnitev.

### Sedemnajsti neodvisni pregled (Opus): 2.010 primerov

Aritmetika, ulomki, potence, koreni, trigonometrija, logaritmi, kompleksna števila, zapis odvoda, pretvorbe enot,
zaokroževanje, razcep, intervali in množice, absolutna vrednost, parametri in besede zavrnitve so zdržali brez lažne
potrditve. 21 lažnih potrditev je imelo dva vzroka: (1) integracijska konstanta, ki ni prištevek (»x^3 + Cx«,
»(x + C)^3«, »x^2 + e^C«), in (2) inštruktorjev ukaz za drugo operacijo ali na dobljenem rezultatu (»Odvajaj rezultat.«,
»Zdaj ga odvajaj.«, »Zdaj razstavi rezultat.«, »Reši.« pri poenostavljanju, »Koliko je rešitev?«), ki je veljal za
splošno vprašanje. 33 lažnih zavrnitev: vprašanje po vrednosti dela z neznanko pri enačbi (»Koliko je $2x$?« → »4«),
isti ukazi inštruktorja, »∫_0^1« brez TeX prebran kot nedoločeni integral, »x^2 + ln C« in »x = 2 x = 3« brez ločila.
Popravek: konstanta le kot en »+ C« na koncu, sicer brez sodbe; ukaz za operacijo, ki ni operacija naloge, ukaz na
rezultatu in vprašanje po številu rešitev: brez sodbe; vrednost dela z neznanko pri enačbi: brez sodbe; »∫_a^b« brez
TeX: brez sodbe (TeX »\int_0^1« se bere kot prej); »x = 3!«, »x = 2 x = 3«, »x = 3 ali y = 2« in vrstica »x > 0« pri
enačbi: brez sodbe. Po popravku na njegovih primerih: 0 pravih lažnih potrditev od 1.338 napačnih (pričakovano 0;
manjše je boljše; ostane 10 zapisov, ki jih pregledovalec sam šteje za napačne oznake ali mejne, npr. »x = 6,«), 0
lažnih zavrnitev od 672 pravilnih (prej 35), potrjenih 194 (večje je boljše; enako kot prej). Pregledi 7–16 ostanejo
čisti (razen znanih napačnih oznak); 2 potrditvi manj (»C - cos x«, odgovor na »Koliko je rešitev?«). Razvojni nabori
brez spremembe: matura 37/121, koraki 14/28, v2-isto 10/55, generirano 2.320/2.400, slepi 52/300; povsod 0 lažnih
potrditev in 0 lažnih zavrnitev. Opažanje za pozneje: pravilen nedoločeni integral »x^2 + C« je že pred tem popravkom
ostal brez sodbe (delno preverjeno), zato pokritost integralov ostaja nizka.

### Osemnajsti neodvisni pregled (Opus): 1.152 primerov

Eksponentne enačbe, zamenjave osnov logaritma, dvojne ničle, zaokroževanje, π in e, sistemi z neskončno ali nič
rešitvami, oklepaji intervalov, pretvorbe enot in oblike odgovora (»x je 6«, »rešitev:«, indeksi, seznami) so zdržali brez
lažne potrditve. 70 lažnih potrditev je imelo tri vzroke: (1) argument funkcije brez oklepaja, ki mu sledi potenca
s črko, oklepajem ali minusom ali pa deljenje (»ln e^x«, »log_3 9^x«, »log_2 2^-3«, »log_2 1/8«, »sin 3π/2«), se je
prebral narobe; (2) meja enostranske rešitve neenačbe ni imela preverjanja končne oblike (»x > 18/3«, »x > 4 + 2«,
»x ≥ −6/2«, »x > ln 1«, »x > √8«); (3) dvoumno deljenje v inštruktorjevem vprašanju (»Koliko je $6a/2a$?«).
Popravek: tak argument funkcije in »√x^2« v nalogi, odgovoru ali vprašanju: brez sodbe (z golim številom, npr. »ln e^2«,
»sin x^2«, in z deljenjem s presledki, npr. »log 20 / log 3«, beremo kot prej); meja neenačbe mora biti končno število
(ali e); inštruktorjevo vprašanje z dvoumnim deljenjem ali logaritmom: brez sodbe; na prvem sporočilu »±2√2« ne gre več
skozi stepVerdict (ta ga je bral kot »±2«; datoteka lastnika kalkulatorja ostane nespremenjena, odloča SymPy). Po
popravku na njegovih primerih: 0 pravih lažnih potrditev od 703 napačnih (pričakovano 0; manjše je boljše; ostane 7
zapisov, ki jih pregledovalec sam šteje za napačne oznake ali mejne), 0 lažnih zavrnitev od 449 pravilnih (prej 65),
potrjenih 143 (prej 148, večje je boljše; izgubljeni so dvoumni zapisi, npr. »log 10^-3«). Pregledi 7–17 brez nove
napake, potrjenih 1.625 (prej 1.621). Razvojni nabori brez spremembe: matura 37/121, koraki 14/28, v2-isto 10/55,
generirano 2.320/2.400, slepi 52/300; povsod 0 lažnih potrditev in 0 lažnih zavrnitev.

### Devetnajsti neodvisni pregled (Opus): 1.096 primerov

Odgovori, ki ponovijo nalogo, zahtevana oblika, verige z napačnim vmesnim členom, decimalna vejica in seznam, ločila
tisočic, znanstveni zapis, absolutna vrednost, fakulteta, odstotki, sporočila inštruktorja z emoji, seznami in kodo,
naloge z dvema spremenljivkama in parametrom, omejena območja, vrednosti funkcij in gnezdeni koreni so zdržali brez lažne
potrditve. 48 lažnih potrditev je imelo štiri vzroke, vsi v branju zapisa: (1) TeX »\frac{1}2«, »\frac{x}2«,
»\frac1{2}« z mešanimi oklepaji se je zlepil v »12«; (2) »√x²« z Unicode potenco je obšel pravilo za »√x^2«; (3) »2³²«
se je bral kot stolp 2^3^2; (4) »sin 2 x«, »ln 2 x« s presledkom se je bral kot sin(2)·x. Popravek: \frac z mešanimi
oklepaji je neprebran (⍰, brez sodbe); pravila dvoumnosti preverijo tudi zapis z »²«/»³« kot »^2«/»^3«; dve zaporedni
Unicode potenci, »sin 2 x«, »2^ab«, »x = +-3«, »2πr«, »e3«, »e^ 2 x« in navpičnica, ki lahko zapre ali odpre absolutno
vrednost (»|2|-3|-5|«): brez sodbe; periodično decimalno število ne gre skozi stepVerdict. Po popravku na njegovih
primerih: 0 pravih lažnih potrditev od 630 napačnih (pričakovano 0; manjše je boljše; ostane »$\sqrt x^2 = 4$ → x = 4«,
ki je v TeX pravilen), 0 lažnih zavrnitev od 466 pravilnih (prej 53), potrjenih 164 (prej 170, večje je boljše).
Pregledi 7–18 brez spremembe (1.768 potrjenih, nobena nova napaka). Razvojni nabori: matura 37/121, koraki 14/28,
v2-isto 10/55, generirano 2.320/2.400 nespremenjeni; slepi 51/300 (prej 52: »i²³« je zdaj brez sodbe); povsod 0 lažnih
potrditev in 0 lažnih zavrnitev.

### Dvajseti neodvisni pregled (Opus): 1.123 primerov

Prednost deljenja, unarni minus, neenačbe in intervali, razcep, zahtevane oblike, sistemi, ločila rešitev in Unicode
potence so zdržali brez lažne potrditve. 63 lažnih potrditev je imelo skoraj vse en izvor: pretvornik TeX
(`texToText` v `public/scan/solvecore.js`, lastnik skener; ostane nespremenjen) na koncu izbriše vsak preostali ukaz in
zaviti oklepaj, zato so se »\sqrt(16)«, »\sqrt\frac{1}{4}«, »\sqrt\sqrt{16}«, »\frac {3}{4}« (presledek),
»{2^{3}}^{2}«, »{x+1}^2« in »\cos{3x - 1}« tiho prebrali kot drug račun; poleg tega »4/2π« kot (4/2)·π. Popravek: izTeX
naredi iste pretvorbe kot texToText in, če ostane »\sqrt«, »\frac« ali zaviti oklepaj, označi zapis kot neprebran (⍰,
brez sodbe); »\sqrt 16« in »\frac 123« sta neprebrana; deljenje s številom pred π in kotna funkcija števila s π (»cos 2π«,
prej lažna zavrnitev) brez sodbe; zaokrožen rezultat z manj decimalkami, kot jih naloga zahteva (»1« za »na dve
decimalki«), ni potrjen. Po popravku na njegovih primerih: 0 pravih lažnih potrditev od 578 napačnih (pričakovano 0;
manjše je boljše; ostane »$\log_2 8^2$ = 6«, ki sledi dogovoru o golem številu), 0 pravih lažnih zavrnitev od 545
pravilnih (prej 92; ostane »e^(-x)^2«, desno vezan stolp po dogovoru), potrjenih 151 (prej 158, večje je boljše).
Pregledi 7–19 brez nove napake (ena potrditev manj: »1/2π« je dvoumen). Razvojni nabori brez spremembe: matura 37/121,
koraki 14/28, v2-isto 10/55, generirano 2.320/2.400, slepi 51/300; povsod 0 lažnih potrditev in 0 lažnih zavrnitev.

### Enaindvajseti neodvisni pregled (Opus): 1.201 primer

Pregled je iskal vsebinske vrzeli: množice rešitev (dvojne ničle, prazna množica, istovetnosti, tuje rešitve),
neenačbe, periodične trigonometrične rešitve, istovetnosti, ki veljajo le na območju, zahtevane oblike
(racionaliziraj, okrajšaj, razstavi nad ℤ/ℝ), točne in približne vrednosti, enote, sisteme in pogovor z več koraki. Vse
to je zdržalo brez lažne potrditve. 29 lažnih potrditev je imelo dva vzroka: (1) kotna funkcija golega celega števila,
ki ji sledi beseda (»sin 30 na dve decimalki«), je obšla pravilo »stopinje ali radiani?« in se brala v radianih; (2)
primitivna funkcija s skokom na definicijskem območju integranda (»−arctan(1/x) + C«, »arctan((1 + x)/(1 − x)) + C«,
»arctan(tan(x/2)/√3)«) se je potrdila, ker se je preverjal le odvod. Popravek: beseda za številom ne šteje za
argument; inštruktorjevo vprašanje »Koliko je $\sin 30$?« brez stopinj nima sodbe; arkus tangens z neznanko v
imenovalcu argumenta ali s tangensom v argumentu nima sodbe; negativna osnova z ulomljenim ali decimalnim eksponentom
in koren negativnega števila tudi po prevodu TeX (»$(-8)^{\frac{1}{3}}$«, »$\sqrt{-4}$«), »arcctg«/»arccot« in
»sin 30°^2«: brez sodbe. Po popravku na njegovih primerih: 0 lažnih potrditev od 680 napačnih (pričakovano 0; manjše
je boljše), 0 lažnih zavrnitev od 521 pravilnih (prej 22), potrjenih 205 (enako kot prej, večje je boljše). Pregledi
7–20 brez spremembe. Razvojni nabori brez spremembe: matura 37/121, koraki 14/28, v2-isto 10/55, generirano
2.320/2.400, slepi 51/300; povsod 0 lažnih potrditev in 0 lažnih zavrnitev.

### Dvaindvajseti neodvisni pregled (Opus): 1.483 primerov

Pregled je preizkusil realne napake maturantov po vseh sklopih (enačbe vseh vrst, neenačbe, sistemi, kompleksna števila,
potence in koreni, zaokroževanje, logaritmi in kotne funkcije, razcep, odvodi, integrali, teme, ekstremi, ničle,
pretvorbe, kombinatorika, statistika, geometrija) in tipična sporočila inštruktorja. 28 lažnih potrditev je imelo tri
ozke vzroke: (1) »log (x)« s presledkom pred oklepajem se je bral kot naravni logaritem; (2) fakulteta na koncu naloge
pred odgovorom (»Izračunaj 2 · 3! Dobil sem 6«) se je brala kot ločilo; (3) deljenje » : « pred odgovorom brez uvoda
(»Izračunaj 4 + 4 : 4 + 4 = 8«) je razcepilo sporočilo na nalogo in odgovor. Popravek: »log (« je desetiški kot »log(«;
na prvem sporočilu »3!« pred presledkom in veliko začetnico ali novo vrstico ter razcep pri dvopičju za številom nimata
sodbe; »e^(-∞)« nima sodbe. sodba-cas.js je zaradi varovala velikosti (#1419) razdeljen: pomožne funkcije končne
oblike so v `server/preverjanje/sodba-oblika.js` (sodbe na vseh naborih enake kot pred premikom). Po popravku na
njegovih primerih: 0 pravih lažnih potrditev od 861 napačnih (pričakovano 0; manjše je boljše), 0 pravih lažnih
zavrnitev od 622 pravilnih (prej 34; ostaneta dve napačni oznaki pregledovalca pri sistemu), potrjenih 306 (prej 292,
večje je boljše). Pregledi 7–21 brez spremembe. Razvojni nabori brez spremembe: matura 37/121, koraki 14/28, v2-isto
10/55, generirano 2.320/2.400, slepi 51/300; povsod 0 lažnih potrditev in 0 lažnih zavrnitev.

### Triindvajseti neodvisni pregled (Opus): 921 primerov

Pregled je preizkusil, kako se eno sporočilo razdeli na nalogo in odgovor (brez »Dobil sem«, z vprašanji, dvopičji,
puščicami, novimi vrsticami, podnalogami a) b), prepisano nalogo iz učbenika, v prvi osebi, v angleščini, z emoji, z
odgovorom pred nalogo, z dvema nalogama) in poznejša sporočila, ko inštruktor pokaže zgled s številkami. Pogoji v
naslednji vrstici, popravki naloge (»*7«, »oz. 7«), podnaloge, vprašanja in zgledi inštruktorja so zdržali brez lažne
potrditve. 59 lažnih potrditev je imelo dva vzroka: (1) puščica v nalogi (»2^x = 8 → 16«) je skrila številko za njo
(popravek naloge ali drug odgovor?); (2) slovenski zapis operacije v nalogi (»2x + 3 = 9 / -3«, »2x = 10 /2«) se je bral
kot deljenje. Popravek: naloga s puščico, z zapisom operacije (»/ -3«, »/(-3)«, »// -3«, presledek pred »/«) ali s
številko v oklepaju na koncu (»(5)«, »(2019)«) nima sodbe; na prvem sporočilu tudi druga vrstica, ki se začne z
operatorjem in nima relacije (nadaljevanje naloge), ter vprašanje v oklepaju (»(še x = 3?)«). Po popravku na njegovih
primerih: 0 lažnih potrditev od 583 napačnih (pričakovano 0; manjše je boljše), lažne zavrnitve 47 → 2 od 338
pravilnih (ostaneta dve sprejeti posebnosti: dve enačbi brez glagola in »9°« v linearni enačbi). Pregledi 7–22 brez
nove napake (ena potrditev manj: »1 / 2 / 3« s presledki). Razvojni nabori brez spremembe: matura 37/121, koraki 14/28,
v2-isto 10/55, generirano 2.320/2.400, slepi 51/300; povsod 0 lažnih potrditev in 0 lažnih zavrnitev.

### Štiriindvajseti neodvisni pregled (Opus): 1.051 primerov

Pregled je prvič preizkusil pogovore z več učenčevimi sporočili za nalogo (pomožni skript, ki ponovi pripravo `earlier`,
`taskMsg` in `firstPre` iz `server/app.js`). Odgovori z besedami, besedilne naloge, geometrija, namigi inštruktorja,
zapisi števil, sistemi, naloge z obliko, trigonometrija, logaritmi in kompleksna števila so zdržali brez napake.
47 lažnih potrditev je imelo en vzrok: učenčevo sporočilo za nalogo, ki ni bilo videti kot nova naloga, se je prezrlo
(popravek »Popravek: x^2 + 5x + 6 = 0«, različica »pa 3x + 5 = 20?«, pogoj »x > 0«, »na 2 decimalki prosim«,
»drugi odvod prosim«, »z osnovo 2«); odgovor se je potrdil proti prvotni nalogi. 16 lažnih zavrnitev: beseda »minus«
se je ob branju izgubila (»minus 1« se je bralo kot 1). Popravek: v poznejšem sporočilu koda sodi le, ko je naloga
zadnje učenčevo sporočilo pred odgovorom; odgovor z izgovorjeno operacijo (»minus«, »plus«, »krat«, »deljeno«,
»kvadrat«, »koren«) nima sodbe. Po popravku na njegovih primerih: 1 potrditev od 637 napačnih (pričakovano 0; manjše je
boljše; znana oblika »1/3?«, kjer je vrednost pravilna), 0 lažnih zavrnitev od 401 pravilnih (pričakovano 0), 99
pravilnih potrjenih (večje je boljše). Pregledi 7–23 brez spremembe. Razvojni nabori brez spremembe (vsi imajo nalogo
v zadnjem sporočilu): matura 37/121, koraki 14/28, v2-isto 10/55, generirano 2.320/2.400, slepi 51/300; povsod 0 lažnih
potrditev in 0 lažnih zavrnitev. V pogovoru z več koraki bo koda v živo sodila redkeje (varna odpoved).

Za lastnika kalkulatorja (register AUDIT): `stepVerdict` v `server/sodba-koraka.js` potrdi isti odgovor tudi, ko
učenec za nalogo pošlje popravek ali pogoj, in ko inštruktor vpraša po drugi količini (»Kolikšna je vrednost izraza
3x + 5 za x = 4?« → »x = 3« pravilno); ta pot teče pred sodbo SymPy.

### Petindvajseti neodvisni pregled (Opus): 2.670 primerov

Popravka 24. pregleda zdržita (36 novih pogovorov s popravkom, različico ali pogojem za nalogo: vsi brez sodbe; »minus«
brez sodbe). Okrog 417 lažnih potrditev je imelo štiri vzroke: (1) inštruktorjev namig, ki se začne kot metoda
(»Kako odvajaš …?«, »Uporabi …«), je veljal za splošno vprašanje, ne glede na to, kaj je vprašal (»Kako odvajaš
tangens?«, »Kako izračunaš obratno vrednost?«, »… povej f'(π)«); (2) nezračunan produkt (»7*2«, »(4)(8)«, »x = 2*9«)
je veljal za končno število; (3) številki s presledkom (»7 8«, »1 5«, »2x = 1 0«) sta se brali kot produkt; (4)
»lahko da x = 4« ni štel kot dvom. 13 lažnih zavrnitev je imelo vzrok (1) (pravilen odgovor na drugo vprašanje,
ocenjen proti nalogi). Popravek: ostanek povedi z namigom o metodi mora biti iz zaprtega seznama (pravilo, obrazec,
ulomek …, področne besede naloge, besedne zveze za funkcijo, ki je v nalogi), drugače brez sodbe; imena funkcij in
količin v besedilu (tangens, logaritem, obratna vrednost, polovica, koren, kvadrat, manjka …) pomenijo drugo
vprašanje, razen funkcije iz naloge; produkt števil in številki s presledkom (razen tisočic »3 500« in mej »od 1 do 3«)
nista končna oblika in nimata sodbe; »lahko« (razen »lahko preveriš«) je dvom; dvojna potenca (»2^3^2«) in potenca
pri argumentu funkcije brez oklepaja (»ln e^2«, »sin x^2«) nimata sodbe. Po popravku na njegovih primerih: 11 potrditev
od 1.650 napačnih, vse znane napačne oznake pregledovalca (običajno branje »√16+9 = 13«, »12 : 3 · 2 = 8«, »1/2·3 = 3/2«)
ali vprašanje s pravilno vrednostjo (pričakovano 0 resničnih; manjše je boljše), 0 lažnih zavrnitev od 1.020 pravilnih
(pričakovano 0), 631 pravilnih potrjenih (večje je boljše). Pregledi 7–24 brez nove lažne potrditve; potrditev manj
pri »ln e^3 = 3« in podobnih (zdaj varna odpoved). Razvojni nabori brez spremembe: matura 37/121, koraki 14/28,
v2-isto 10/55, generirano 2.320/2.400, slepi 51/300; povsod 0 lažnih potrditev in 0 lažnih zavrnitev.

### Šestindvajseti neodvisni pregled (Opus): 2.328 primerov

Popravki 24. in 25. pregleda zdržijo. 57 lažnih potrditev je imelo tri vzroke, vse dvoumen zapis, ki ga je koda v
sorodni obliki že zavračala: (1) logaritem z osnovo in potenco v argumentu (»log_2 8^2« = 6 ali 9?); (2) deljenje z ÷ ali
»:« pred produktom brez znaka (»6 ÷ 2(1 + 2)«, »1 ÷ 2π«, »12 : 2√3«); (3) dvojna potenca s črko (»e^x^2«). 12 lažnih
zavrnitev: »12x^2 : 4x« se je bralo kot (12x^2/4)·x; oštevilčena naloga na prvem sporočilu (»4. x^2 = 16«) se je pri
stepVerdict brala kot 4x^2; »x = 1,5« pri kvadratni enačbi z rešitvama 1 in 5. Popravek: vsi trije zapisi in
»2^x-1« brez presledkov nimajo sodbe; »napačno« iz stepVerdict na prvem sporočilu pri oštevilčeni nalogi ali decimalni
vejici velja le, ko ga potrdi SymPy; »napačno« pri »1,5« v nelinearni enačbi ali sistemu nima sodbe; TeX, odrezan sredi
računa (»$2^$3«), nima sodbe; »povprečna vrednost« je druga količina. Po popravku na njegovih primerih: 14 potrditev od
1.576 napačnih, vse običajno branje, ki ga je pregledovalec sam označil kot znano (»6 ÷ 2·3 = 9«, »2 ÷ 1/2 = 4«,
»10^-2·5«, »2.33« pri dveh decimalkah; pričakovano 0 resničnih; manjše je boljše), 1 lažna zavrnitev od 769 pravilnih
(zaokrožitev na cela števila »1629« pri obrestih; pričakovano 0), 247 pravilnih potrjenih (večje je boljše). Pregledi
7–25 brez nove lažne potrditve. Razvojni nabori brez spremembe: matura 37/121, koraki 14/28, v2-isto 10/55, generirano
2.320/2.400, slepi 51/300; povsod 0 lažnih potrditev in 0 lažnih zavrnitev.

### Sedemindvajseti neodvisni pregled (Opus): 4.216 primerov

Prejšnji popravki zdržijo; 0 lažnih zavrnitev od 989 pravilnih (pričakovano 0). 89 lažnih potrditev je imelo dva vzroka:
(1) pogoj ali navodilo v učenčevem sporočilu PRED nalogo (»Enačbe rešujemo v množici naravnih števil.«, »Pogoj: x > 0«,
»Rezultat mora biti v obliki ulomka.«, »Rešitev zapiši v stopinjah.«) se je prezrlo; (2) neznanka z ali w (v šoli
kompleksno število) se je reševala v realnih številih (»z^3 = 1« → »z = 1« pravilno). Popravek: v poznejšem sporočilu
morajo biti vsa učenčeva sporočila pred nalogo druga naloga brez pogoja, račun brez neenakosti in besed ali pozdrav iz
zaprtega seznama, drugače brez sodbe; enačba z neznanko z, w (kompleksno) ali n, k (naravno ali celo število) nima sodbe.
Po popravku na njegovih primerih: 12 potrditev od 3.231 napačnih, vse po oceni pregledovalca pravilne vrednosti
(»x = 2, x = 2« pri linearni enačbi, »x = 3, mislim«, »6.«; pričakovano 0 resničnih; manjše je boljše), 0 lažnih
zavrnitev od 990 pravilnih, 495 pravilnih potrjenih (večje je boljše). Pregledi 7–26 brez nove lažne potrditve.
Razvojni nabori brez spremembe: matura 37/121, koraki 14/28, v2-isto 10/55, generirano 2.320/2.400, slepi 51/300;
povsod 0 lažnih potrditev in 0 lažnih zavrnitev. Ostaja: pogoj, ki ga je inštruktor povedal v starejšem sporočilu,
koda ne vidi (vidi le zadnje inštruktorjevo sporočilo).

### Osemindvajseti neodvisni pregled (Opus): 3.808 primerov

Prvo sporočilo brez napake; prejšnji popravki zdržijo. 115 lažnih potrditev je imelo dva vzroka v inštruktorjevem
zadnjem sporočilu: (1) pogoj ali zahtevana oblika v povedi pred namigom o metodi (»Iščemo nenegativne rešitve. Kako rešiš
enačbo?«, »Rezultat podaj v procentih. Kako izračunaš?«) se je prezrl, ker je namig o metodi zaobšel zaprti seznam za
prejšnje povedi; (2) pogoj v isti povedi pred »koliko je $…$?« (»Na dve decimalki natančno, koliko je $\frac{7}{3}$?«).
26 lažnih zavrnitev (23 »nepopolno«, 3 »napačno«) je imelo vzrok (1). Popravek: vse povedi pred zadnjo morajo biti iz
zaprtega seznama tudi ob namigu o metodi, besedilo pred »koliko je« v isti povedi prav tako; drugače ni ne potrditve ne
napake. Po popravku na njegovih primerih: 2 potrditvi od 2.707 napačnih (»2 < x«, pregledovalec sam: pravilno;
pričakovano 0 resničnih; manjše je boljše), 0 lažnih zavrnitev od 1.113 pravilnih (pričakovano 0), 102 pravilni
potrjeni (večje je boljše). Pregledi 7–27 brez nove lažne potrditve. Razvojni nabori: matura 36/121 (prej 37; večje je
boljše; »Kaj pomeni absolutna vrednost? Kaj narediš?« je zdaj varna odpoved), koraki 14/28, v2-isto 10/55, generirano
2.320/2.400, slepi 51/300; povsod 0 lažnih potrditev in 0 lažnih zavrnitev.

### Devetindvajseti neodvisni pregled (Opus): 2.379 primerov, z oznako realnosti

Pregledovalec je vsak primer označil kot pogost, verjeten ali umetno sestavljen. 153 resničnih lažnih potrditev (62
pogostih) je imelo dva vzroka: (1) pretvorba enot je potrdila verigo z napačnim vmesnim korakom, ko je bil zadnji del
pravilen (»72 km/h · 3,6 = 20 m/s«, »5 x 100 = 5000 m«, »3 m : 100 = 300 cm«; »do« iz »Prišla sem do« je ostal v
trditvi); (2) vprašanje z izbiro (»Katera rešitev torej?«, »Katere torej?«) in »Koliko je a?« sta veljala za splošno
vprašanje. 12 primerov je bilo meja zasnove: besedilno nalogo je inštruktor zastavil v starejšem sporočilu, ki ga modul
ni videl. Popravek: vsak del verige pred rezultatom mora biti količina, enaka nalogi, ali račun brez enote z vrednostjo
rezultata (»72 : 3,6 = 20 m/s« ostane potrjen); »do« je kratka beseda; »katera/kateri/katere« in »a« niso več splošne
besede; modul dobi zgodovino pogovora in nima sodbe, ko je inštruktor pred nalogo napisal sporočilo s števili ali
računom; »Kaj dobiš, ko …?« je vprašanje po drugem koraku. Po popravku na njegovih primerih: 0 resničnih lažnih
potrditev od 1.620 napačnih (pričakovano 0; manjše je boljše; 8 preostalih označb je meja zasnove, ki je pomožni skript
ne more izraziti, popravek pokriva test), 5 lažnih zavrnitev od 759 pravilnih (prej 14; manjše je boljše; pričakovano 0:
»Koliko je $(2a − 3)^2$?«, ko učenec računa naprej, »dve na tri«, »odvod x«, »x = 75 %«), 216 pravilnih potrjenih (večje
je boljše). Pregledi 7–28 brez nove lažne potrditve. Razvojni nabori: matura 36/121, koraki 14/28, v2-isto 10/55,
generirano 2.320/2.400, slepi 50/300 (prej 51; večje je boljše; »Katere so?« je zdaj varna odpoved); povsod 0 lažnih
potrditev in 0 lažnih zavrnitev.

### Trideseti neodvisni pregled (Opus): 2.749 primerov, z oznako realnosti

Dolgi odgovori inštruktorja (markdown, emoji, TeX, povzetki, namigi) so bili vedno brez sodbe. Brez napake so bili tudi
tipkanje učencev, zaporedja, kombinatorika, statistika in analitična geometrija. 198 resničnih lažnih potrditev je imelo
tri vzroke: (1) pogoj z besedami v inštruktorjevem sporočilu pred nalogo (»Vse rezultate zaokroži na dve decimalki.«,
»x je število učencev«); (2) izgubljen eksponent (»(x + 1)2«, »x 2 − 3 x«, »(x − 3)2 = 16«), ki ga je SymPy bral kot
produkt; (3) vektor brez presledkov (»(1,2)·(3,4)« kot decimalni števili). Popravek: pred nalogo je dovoljen le
inštruktorjev pozdrav iz zaprtega seznama; »)« ali posamezna črka pred številom (s presledkom ali brez, v nalogi) in
»(a,b)« brez presledka nimajo sodbe; vrstica, ki se konča z operatorjem, in »ost.« nimata sodbe. Po popravku na
njegovih primerih: 1 potrditev od 1.710 napačnih (»Izračunaj 32 + 42« z izgubljenima eksponentoma med samimi števili,
umetno sestavljen primer, ki ga ni mogoče prepoznati; pričakovano 0; manjše je boljše), 2 lažni zavrnitvi od 1.039
pravilnih (pričakovano 0), 330 pravilnih potrjenih (večje je boljše). Pregledi 7–29 brez nove lažne potrditve.
Razvojni nabori brez spremembe: matura 36/121, koraki 14/28, v2-isto 10/55, generirano 2.320/2.400, slepi 50/300;
povsod 0 lažnih potrditev in 0 lažnih zavrnitev.

### Enaintrideseti neodvisni pregled (Opus): 4.275 primerov, prvi čist

Prvi pregled brez resnične lažne potrditve: 0 od 2.802 napačnih (pričakovano 0; manjše je boljše). 11 oznak »napačno«
je matematično pravilnih: 8 umetno sestavljenih enačb besedilnih nalog (odgovor reši zapisano enačbo), »x = 3 ali
x = -3?«, »x = 6 (rešitev)« in »x = 2, x = 3 ??«. Dve vrsti lažnih zavrnitev sta zdaj varna odpoved: unija z dvojno
neenačbo (»-1 < x < 0 ali x > 1« je bila »nepopolno«, ker se je prebral le zadnji del) in »x = 5/2 ± 1/2« (»napačno«).
Po popravku: 0 lažnih zavrnitev od 1.473 pravilnih (pričakovano 0), 486 pravilnih potrjenih (večje je boljše);
»x = ±3« pri x³ = −27 ostane ujeta napaka. Regresijski seznam pregledov 7–30: spremenile so se le sodbe v odpoved.
Razvojni nabori brez spremembe (0 spremenjenih sodb od 2.907): matura 36/121, koraki 14/28, v2-isto 10/55,
generirano 2.320/2.400, slepi 50/300; povsod 0 lažnih potrditev in 0 lažnih zavrnitev.

### Po področju (slepi nabor po popravkih)

| Področje | Pokritost prej | Pokritost potem | Primerov | Napačne potrditve | Napačne zavrnitve | Preostale omejitve |
|---|---|---|---|---|---|---|
| aritmetika | 3 | 9 | 37 | 0 | 0 | odstotki, besedilne naloge |
| algebra | 3 | 21 | 41 | 0 | 0 | absolutna vrednost, parametri |
| funkcije | 0 | 7 | 37 | 0 | 0 | definicijsko območje, asimptote, inverz kot odgovor |
| trigonometrija | 0 | 8 | 36 | 0 | 0 | periodične množice v stopinjah, intervali |
| analiza | 0 | 3 | 39 | 0 | 0 | limite, tangente, zaporedja v besedilu |
| geometrija | 1 | 1 | 38 | 0 | 0 | vektorji, razdalje, ploščine: ni preverjevalnika |
| verjetnost in statistika | 0 | 0 | 36 | 0 | 0 | ni preverjevalnika |
| enote in fizika | 0 | 5 | 36 | 0 | 0 | formule z imeni količin |
| skupaj | 7 | 54 | 300 | 0 | 0 | |

### Razvojni in generirani nabori (`node scripts/meritve/pokritost-sodbe.mjs --cas --gen 2400 --slepi`)

| Nabor | Primerov | Main | S SymPy | Lažne potrditve | Lažne zavrnitve |
|---|---|---|---|---|---|
| matura (razvojni) | 121 | 8 (6,6 %) | 38 (31,4 %; 23,8–40,1 %) | 0/27 | 0/11 |
| koraki (razvojni) | 28 | 14 | 14 | 0/10 | 0/4 |
| v2, naloga in odgovor v istem sporočilu (AUDIT-119) | 55 | 0 | 11 (20,0 %; 11,6–32,4 %) | 0/10 | 0/1 |
| generirano (referenca po konstrukciji) | 2.400 | 367 (15,3 %) | 2.320 (96,7 %; 95,9–97,3 %) | 0/1.359 | 0/900 |

Edina neujemajoča sodba v razvojnih naborih: `matura/log-definicijsko` (koda »napačno«, nabor »nepopolno«): učenec
navede tudi tujo rešitev zunaj definicijskega območja, zato je »napačno« matematično pravilno; nabora ne uglašujemo.

**Pridržki:** matura, koraki, v2 in generirani nabor so razvojni (generirani nabor je pisala ista seja, zato so oblike
zapisa ugodnejše kot pri pravih učencih: 96,7 % tam proti 18,7 % na slepem naboru). Skriti kontrolni nabor
(`v2-skrito.enc`) ni bil uporabljen. Noben pregled ni človeški: ocene so avtomatske ali modelske (9 neodvisnih
pregledov Opus, lastnik kalkulatorja, slepi nabor Opus).

## Strošek in obremenitev (j 6. 12.: »ne poveča stroškov AI na učenca«)

S stikalom izklopljenim: 0 sprememb (0 dodatnih žetonov, 0 dodatnih klicev AI).

S stikalom vklopljenim, ocena brez živega prometa (manjše je boljše):

| Meritev | Vrednost |
|---|---|
| Dodatni klici AI na sodbo kode | 0 (SymPy je lokalen) |
| Prvo sporočilo (AUDIT-119) in sodba SymPy na vprašanje (»x = 5?«) | samo opomba modelu; brez zadržanega in brez ponovnega odgovora |
| Vhodni žetoni opombe | povprečno ≈ 180 (716 znakov), največ ≈ 340; le v klicu tega odgovora |
| Strošek opombe na 100 sodb | Haiku ≈ 0,002 $; Sonnet (način mid) ≈ 0,04 $; Opus (»Razloži podrobneje«) ≈ 0,07 $ |
| Prihranek na poznejšem sporočilu | odpade pregled sodbe Sonnet (≈ 0,002 $), ker `modelReview` teče le brez sodbe kode |
| Premik pregleda | brez `verdictChecked` lahko pri plačljivih učencih na Haiku teče `reviewAnswer` (obstaja na `main`) |
| Ponovni odgovor, ko inštruktor prezre sodbo kode (le poznejša sporočila, kot na `main`) | Haiku ≈ 0,0005 $, Sonnet ali Opus ≈ 0,02–0,05 $ na ponovitev; sodba SymPy nosi `asked`/`vals` kot `stepVerdict`, da vprašanje »Kako si prišel do tega?« ne šteje kot prezrta sodba |
| CPU (Node) | 1,8 ms na primer |
| Pomnilnik | Node +23 MB (predpomnilnik 2.000 zapisov); delavec SymPy ≈ 59 MB RSS (že na `main`) |
| Čas sodbe p50 / p95 / p99 | 2 / 20 / 40 ms (vsi nabori); proračun 2.500 ms pred prvim žetonom odgovora |

Pravo meritev žetonov, klicev AI in stroška na 100 odgovorov naredi nit »Dvigni kakovost AI-inštruktorja na 8,8« z
zlatim naborom 3 + 3 (stikalo vklopljeno proti izklopljenemu), po združitvi in samo s kartico j.

## Najdbe za lastnika kalkulatorja (`stepVerdict`, že na `main`)

- s-140: »b = a·sin β/sin α = 10 · (√2/2)/(1/2) = 10√2 ≈ 14,14« → napačno (pravilno je).
- s-199: »cos φ = 1/(1·√2) = √2/2, φ = 45°« → napačno (pravilno je).
- Poznejše sporočilo »x = 3, x = -3 ni rešitev« pri x² = 9: `stepVerdict` zavrnitev prezre in reče »pravilno«.

## Kaj ostane

Prava vrednost po napačni poti v verigi števil (»2^3/2 - 0 = 4«) ni ločljiva od pravilne poti.

Geometrija (vektorji, razdalje, ploščine), verjetnost in statistika, zaporedja, limite v besedilu, definicijsko
območje in asimptote kot samostojni odgovori, trigonometrija s periodo v stopinjah, formule z imeni količin, Lean
(le raziskava, zamrznjeno).
