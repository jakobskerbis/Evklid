---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

:::skica nihanje/vedri
opis: Gradbišče. Levo hodi delavec z dolgimi, hitrimi koraki in nosi vedro; voda pljuska čez rob, hlače ima mokre, za njim je luža. Desno njegov sodelavec z enakim vedrom hodi počasneje, voda v vedru je mirna.
:::

Na gradbišče neseš vedro vode za malto. Vedro je široko $28\,\mathrm{cm}$, hoja pa čisto običajna: $1{,}8$ koraka na sekundo. Po dvajsetih korakih je pol litra vode na tvojih hlačah. Sodelavec nese enako vedro, naredi le $1{,}2$ koraka na sekundo in ne polije ničesar.

Tvoji koraki niso bili močnejši. Odločil je **ritem**: voda v tako velikem vedru že sama od sebe pljuska sem in tja približno $1{,}8$-krat na sekundo. Zakaj je ujemanje ritmov tako pomembno? In zakaj se voda umiri, ko vedro odložiš? Isti odgovor pove, zakaj se stroj v delavnici pri nekaterih vrtljajih strese in zakaj tesar okrepi brv, ki je sicer dovolj trdna.

## Razlaga

**1. Znano nihanje in novo nihanje.** Doslej je imelo nihalo stalno amplitudo. Tako **nedušeno nihanje** je poenostavitev brez trenja in upora. Deska na gradbenem odru se obnaša drugače. Ko skočiš z nje, zaniha $4$-krat na sekundo, vendar vsak nihaj seže manj daleč kot prejšnji.

:::skica nihanje/deska
opis: Interaktivna skica. Desko na gradbenem odru odmaknemo in spustimo; ob njej se riše graf odmika v milimetrih v odvisnosti od časa. Pri začetnem odmiku 10 mm in q = 0,80 so vrhovi 10; 8; 6,4; 5,1 in 4,1 mm, razmik med njimi je ves čas 0,25 s. Tanki sivi ovojnici povezujeta vrhove zgoraj in spodaj, črtkana krivulja je nedušeno nihanje. Učenec spreminja odmik in razmerje q.
:::

:::premisli
Po treh nihajih je amplituda deske le še približno polovica začetne. Kaj misliš, koliko časa traja četrti nihaj v primerjavi s prvim? Napovej, nato preveri na grafu.
---
Skoraj enako dolgo. Vrhovi si sledijo vsakih $0{,}25\,\mathrm{s}$. Pot je krajša, a deska jo opravi tudi počasneje. Nihajni čas že pri nedušenem nihanju ni bil odvisen od amplitude.
:::

Nihanje, pri katerem se amplituda zaradi trenja in upora zmanjšuje, je **dušeno nihanje**. Zmanjševanju amplitude rečemo **pojemanje**. Vzrok so sile, ki nasprotujejo gibanju: zračni upor, trenje v ležajih, notranje trenje v snovi, ki se upogiba. V nihajnem krogu energijo odnaša električni upor žic.

**2. Kako amplituda pojema.** Zapišimo vrhove z grafa. Zadnji stolpec bo pojasnila točka 3.

| Nihaj $N$ | Amplituda | Delež energije |
|---|---|---|
| $0$ | $10\,\mathrm{mm}$ | $100\,\%$ |
| $1$ | $8\,\mathrm{mm}$ | $64\,\%$ |
| $2$ | $6{,}4\,\mathrm{mm}$ | $41\,\%$ |
| $3$ | $5{,}1\,\mathrm{mm}$ | $26\,\%$ |

Razlike med vrsticami niso enake: $2\,\mathrm{mm}$; $1{,}6\,\mathrm{mm}$; približno $1{,}3\,\mathrm{mm}$. Enako ostaja **razmerje** $q$ med naslednjo in prejšnjo amplitudo, tu $q = 0{,}8$. Začetno amplitudo $x_0$ torej z vsakim nihajem še enkrat pomnožimo s $q$. Po $N$ nihajih ostane

$$x_N = x_0\, q^N$$

Tako pojemanje je **eksponentno**: v enako dolgih časih se amplituda zmanjša za enak *faktor*, ne za enako število milimetrov. Tanki sivi krivulji na grafu deske, ki povezujeta vrhove zgoraj in spodaj, sta **ovojnici**. Ničli se vse bolj približujeta.

Čas, v katerem se amplituda razpolovi, je **razpolovni čas** $t_{1/2}$. Z njim izračunamo amplitudo ob poljubnem času $t$; $x_0(0)$ je začetna amplituda:

$$x_0(t) = x_0(0) \cdot \left(\frac{1}{2}\right)^{t/t_{1/2}}$$

Deski se amplituda razpolovi v približno $0{,}78\,\mathrm{s}$, to je v dobrih treh nihajih. Po $1{,}55\,\mathrm{s}$ ostane še četrtina začetne amplitude.

Manjši $q$ pomeni močnejše dušenje, zato je tudi razpolovni čas krajši. Če je dušenje zelo močno, telo sploh ne zaniha, ampak se počasi vrne v ravnovesno lego. Tako deluje samozapiralo na vratih.

:::skica nihanje/samozapiralo
opis: Priprta vrata s samozapiralom ob zgornjem robu. V prerezu valja vzmet potiska bat, olje pa se počasi pretaka skozi ozko odprtino v batu. Graf odmika v odvisnosti od časa. Pri šibkem dušenju telo večkrat zaniha okrog ravnovesne lege, pri zelo močnem se počasi približa ravnovesni legi in je ne prečka.
:::

**3. Kam gre energija.** Pri nedušenem nihanju se energija le pretaka med prožnostno in kinetično, vsota je stalna. Pri dušenem del energije vsak nihaj odteče: upor zraka in trenje v lesu jo spremenita v notranjo energijo, deska in zrak se malenkost segrejeta.

V skrajni legi deska za hip miruje, zato je tam vsa energija prožnostna. Na začetku je $W_0 = \frac{1}{2} k x_0^2$, po $N$ nihajih pa $W_N = \frac{1}{2} k x_N^2$, kjer je $k$ koeficient prožnosti deske. Energija je torej sorazmerna s **kvadratom** amplitude. Ko amplituda pade na $0{,}8$ prejšnje, pade energija na $0{,}8^2 = 0{,}64$ prejšnje:

$$\frac{W_N}{W_0} = \left(\frac{x_N}{x_0}\right)^2$$

:::skica nihanje/energija
opis: Štiri zaporedne skrajne lege deske z amplitudami 10; 8; 6,4 in 5,1 mm. Pod vsako je kvadrat s stranico, sorazmerno amplitudi. Ploščine kvadratov so 100, 64, 41 in 26 odstotkov prve.
:::

Pri šibkem dušenju je odstotek izgubljene energije skoraj dvakrat večji od odstotka, za katerega pade amplituda. Če amplituda v enem nihaju pade za $10\,\%$, ostane $0{,}9^2 = 0{,}81$ energije, izgubi pa se $19\,\%$ energije.

:::premisli
Nihalu se amplituda razpolovi vsake $3\,\mathrm{s}$. Kolikšen del začetne amplitude in kolikšen del začetne energije ima po $9\,\mathrm{s}$?
---
V $9\,\mathrm{s}$ minejo trije razpolovni časi. Amplituda je $\left(\frac{1}{2}\right)^3 = \frac{1}{8}$ začetne. Energija gre s kvadratom amplitude: $\left(\frac{1}{8}\right)^2 = \frac{1}{64}$, to je približno $1{,}6\,\%$ začetne.
:::

**4. En sunek ali stalno potiskanje.** Po skoku je deska prepuščena sama sebi. Niha s frekvenco, ki jo določata njena masa in prožnost. To je **lastna frekvenca** $\nu_0$, ki jo že poznaš iz nihajnega kroga. Pri nihalu na vzmeti jo dobiš iz nihajnega časa $t_0 = 2\pi\sqrt{\frac{m}{k}}$, saj je $\nu_0 = \frac{1}{t_0}$:

$$\nu_0 = \frac{1}{2\pi}\sqrt{\frac{k}{m}}$$

Zdaj na desko pritrdimo napravo, ki jo ves čas izmenično potiska in vleče s frekvenco $\nu$. Na začetku je gibanje neurejeno, nato se ustali. Deska niha s frekvenco **naprave**, ne s svojo. To je **vsiljeno nihanje**, $\nu$ pa je frekvenca vzbujanja.

| | Nedušeno | Dušeno | Vsiljeno |
|---|---|---|---|
| Amplituda | stalna | pojema | se ustali |
| Frekvenca | $\nu_0$ | skoraj $\nu_0$ | $\nu$ |
| Energija | stalna | odteka | odteka in doteka |

**5. Kolikšna je amplituda vsiljenega nihanja?** Naprava naj potiska vedno z enako veliko silo, spreminjamo le frekvenco. Pri zelo počasnem potiskanju se deska odmika za $1\,\mathrm{mm}$.

:::premisli
Lastna frekvenca deske je $4\,\mathrm{Hz}$. Napravo nastavimo na $8\,\mathrm{Hz}$, sila ostane enaka. Bo amplituda večja od $1\,\mathrm{mm}$, enaka ali manjša? Zakaj?
---
Manjša, približno $0{,}3\,\mathrm{mm}$. Sila tako hitro menja smer, da se deska zaradi svoje mase komaj premakne, ko jo naprava že vleče nazaj. Hitrejše tresenje torej ne pomeni nujno večje amplitude.
:::

Če izmerimo amplitudo pri vsaki frekvenci, dobimo **resonančno krivuljo**:

:::skica nihanje/resonanca
opis: Interaktivna skica. Naprava s spremenljivo frekvenco potiska desko z lastno frekvenco 4 Hz. Resonančna krivulja od 0 do 10 Hz se začne pri 1 mm in ima vrh pri 4 Hz: pri šibkem dušenju približno 14 mm, pri močnejšem približno 5 mm. Učenec spreminja frekvenco vzbujanja in dušenje.
:::

Vrh je pri šibkem dušenju tam, kjer je $\nu = \nu_0$. Pojav, da telo zaniha z veliko amplitudo, ko se frekvenca vzbujanja ujema z lastno, je **resonanca**.

**6. Od kod velika amplituda, če je sila enaka?** V resonanci sila vedno potiska v smeri gibanja, zato deski ves čas dovaja energijo. Pri drugih frekvencah jo del nihaja zavira. Z amplitudo pa rastejo tudi izgube, saj se deska giblje hitreje in jo upor bolj zavira. Amplituda zato raste le, dokler dušenje v enem nihaju ne odvzame toliko energije, kolikor je naprava dovede.

:::skica nihanje/sila-in-hitrost
opis: V resonanci kažeta sila in hitrost v vseh štirih četrtinah nihaja v isto smer: sila ves čas dovaja energijo. Pri dvakratni lastni frekvenci kažeta sila in hitrost v prvi in tretji četrtini v isto smer, v drugi in četrti v nasprotno: sila izmenično dovaja energijo in zavira.
:::

Pri močnejšem dušenju to ravnovesje nastopi že pri manjši amplitudi, zato je vrh nižji. Krivulja je ob njem tudi manj strma, zato rečemo, da je vrh širši.

**7. Nazaj k vedru.** Voda ima $\nu_0 \approx 1{,}8\,\mathrm{Hz}$, tvoji koraki pa so jo potiskali z $\nu = 1{,}8\,\mathrm{Hz}$. Počasnejša hoja je dovolj, da se resonanci izogneš. Ko vedro odložiš, vzbujanja ni več: voda niha dušeno in se umiri.

:::skica nihanje/vedro
opis: Interaktivna skica. Vedro z vodo, ki ga učenec premika levo in desno ali požene hojo. Pri 1,8 koraka na sekundo se val z vsakim korakom poveča in pljuskne čez rob, pri 1,2 ostane nizek. Lastna frekvenca vode je 1,8 Hz.
:::

V skici spodaj (»Utež na vzmeti«) je najprej $k = 40\,\mathrm{N/m}$ in $m = 1\,\mathrm{kg}$. Preberi lastno frekvenco. S takim ritmom bi moral potiskati utež, da bi zanihala najmočneje. Nato maso podvoji z drugo utežjo: lastna frekvenca se zniža z $1{,}01\,\mathrm{Hz}$ na $0{,}71\,\mathrm{Hz}$. Opazi še, da amplituda ne pojema, ker skica dušenja ne upošteva. V simulaciji spodaj (»Nihanje uteži na vzmeti«) spremeni še amplitudo in preveri, da lastna frekvenca ostane enaka.

:::skica nihanje/vzmet
opis: Interaktivna skica. Utež na vzmeti niha brez dušenja, ob njej je sled odmika v času. Pri 40 N/m in 1 kg je lastna frekvenca 1,01 Hz, pri 2 kg 0,71 Hz. Učenec dodaja uteži in spreminja koeficient prožnosti.
:::

Resonanca je včasih zaželena: radijski sprejemnik z njo izbere postajo, saj lastno frekvenco nihajnega kroga nastavi na frekvenco oddajnika. Upor kroga mora biti majhen: vrh je tedaj visok in ozek, zato sprejemnik loči postaji z bližnjima frekvencama.

Pri strojih, mostovih in stavbah se resonanci izogibamo tako, da spremenimo $\nu$ ali $\nu_0$ ali pa povečamo dušenje. Avto ima zato ob vzmeteh **blažilnike**: po grbini se karoserija umiri v enem ali dveh nihajih. Z obrabljenimi blažilniki poskakuje še dolgo.

## Rešeni primeri

### Primer 1: svinčnica v vedru

Zidar obesi svinčnico in utež potopi v vedro vode, da se prej umiri. Začetna amplituda je $40\,\mathrm{mm}$, vsaka naslednja je $70\,\%$ prejšnje. Kolikšna je amplituda po treh nihajih in kolikšen delež energije je takrat še ostal?

:::skica nihanje/svincnica
opis: Med lesenima kozama leži tram. Z njega visi svinčnica, utež je potopljena v vedro z vodo in odmaknjena 40 mm od ravnovesne lege.
:::

**Podatki:** $x_0 = 40\,\mathrm{mm}$, $q = 0{,}70$, $N = 3$
**Iščemo:** amplitudo $x_3$ in delež energije $\dfrac{W_3}{W_0}$

:::formula
$x_N = x_0\, q^N$

$\dfrac{W_N}{W_0} = \left(\dfrac{x_N}{x_0}\right)^2$
:::

**Rešitev:**

1. Vsak nihaj amplitudo pomnoži z istim številom, zato uporabimo potenco: $0{,}70^3 = 0{,}343$.
2. Amplituda: $x_3 = 40\,\mathrm{mm} \cdot 0{,}343 = 13{,}72\,\mathrm{mm} \approx 14\,\mathrm{mm}$.
3. Energija je sorazmerna s kvadratom amplitude, zato razmerje amplitud kvadriramo: $0{,}343^2 \approx 0{,}12$.
4. Odgovor: po treh nihajih je amplituda približno $14\,\mathrm{mm}$, ostalo je le še okrog $12\,\%$ energije.

:::skica nihanje/svincnica-odmiki
opis: Odmiki svinčnice v skrajnih legah po 0, 1, 2 in 3 nihajih: 40; 28; 19,6 in 13,7 mm. Vsak je 0,70 prejšnjega.
:::

### Primer 2: kompresor na gumijastih nogicah

Kompresor z maso $40\,\mathrm{kg}$ stoji na gumijastih nogicah, ki skupaj delujejo kot vzmet s koeficientom $160\,000\,\mathrm{N/m}$. Motor se med delom vrti s $1500$ vrtljaji na minuto in ohišje enkrat na vrtljaj sune. Ali kompresor med delom niha v resonanci? Pri koliko vrtljajih na minuto bi bil v njej?

:::skica nihanje/kompresor
opis: Kompresor z rdečo tlačno posodo, motorjem in črpalko stoji na gumijastih nogicah, ki delujejo kot vzmet s koeficientom 160 000 N/m. Masa je 40 kg, motor se vrti s 1500 vrtljaji na minuto.
:::

**Podatki:** $m = 40\,\mathrm{kg}$, $k = 160\,000\,\mathrm{N/m}$, $1500$ vrtljajev na minuto
**Iščemo:** frekvenco vzbujanja $\nu$, lastno frekvenco $\nu_0$ in vrtljaje na minuto pri resonanci

:::formula
$\nu_0 = \dfrac{1}{2\pi}\sqrt{\dfrac{k}{m}}$

Resonanca: $\nu = \nu_0$
:::

**Rešitev:**

1. Vrtljaje na minuto pretvorimo v herce, ker primerjamo frekvenci v isti enoti: $\nu = \dfrac{1500}{60\,\mathrm{s}} = 25\,\mathrm{Hz}$.
2. Lastno frekvenco določata masa in prožnost nogic. Najprej koren: $\sqrt{\dfrac{160\,000}{40}} = \sqrt{4000} \approx 63{,}2$ (enota $\mathrm{s^{-1}}$).
3. Lastna frekvenca: $\nu_0 = \dfrac{63{,}2\,\mathrm{s^{-1}}}{2\pi} \approx 10{,}1\,\mathrm{Hz}$. To je precej manj od $25\,\mathrm{Hz}$, zato resonance med delom ni.
4. V resonanci bi motor sunil $10{,}1$-krat na sekundo, torej $10{,}1 \cdot 60 = 606$-krat na minuto, okrog $600$-krat.
5. Odgovor: med delom kompresor ni v resonanci. Vanjo pride pri približno $600$ vrtljajih na minuto. To vrednost motor preide ob vsakem zagonu in ustavljanju, zato se kompresor takrat za hip močno strese.

:::skica nihanje/kompresor-zagon
opis: Interaktivna skica. Kompresor na gumijastih nogicah in graf tresenja v odvisnosti od vrtljajev na minuto. Vrh je pri 600 vrtljajih na minuto, petkrat višji kot med delom pri 1500. Učenec motor zažene, ugasne ali sam nastavi vrtljaje.
:::

### Primer 3: brv, ki se ziblje

Tesar postavi leseno brv in jo preizkusi: enkrat skoči nanjo in izmeri $12$ nihajev v $6{,}0\,\mathrm{s}$. Ljudje čez brv hodijo s približno $2$ korakoma na sekundo. Zakaj je to težava? Kolikokrat večji mora biti koeficient prožnosti brvi, da se njena lastna frekvenca pri enaki masi zviša na $3{,}0\,\mathrm{Hz}$?

:::skica nihanje/brv
opis: Pešec hodi čez tanko leseno brv, ki se pod njim močno ziblje gor in dol. Ista brv z dodatnim nosilcem in poševnima podporama se pod pešcem upogne le malo.
:::

**Podatki:** $12$ nihajev v $6{,}0\,\mathrm{s}$, hoja $\nu = 2\,\mathrm{Hz}$, želena lastna frekvenca $\nu_2 = 3{,}0\,\mathrm{Hz}$, masa ostane enaka
**Iščemo:** sedanjo lastno frekvenco $\nu_1$ in razmerje $\dfrac{k_2}{k_1}$

:::formula
Iz $\nu_0 = \dfrac{1}{2\pi}\sqrt{\dfrac{k}{m}}$ pri enaki masi sledi

$\dfrac{k_2}{k_1} = \left(\dfrac{\nu_2}{\nu_1}\right)^2$
:::

**Rešitev:**

1. Po enem skoku je brv prepuščena sama sebi, zato preizkus pokaže lastno frekvenco: $\nu_1 = \dfrac{12}{6{,}0\,\mathrm{s}} = 2{,}0\,\mathrm{Hz}$.
2. Koraki imajo enako frekvenco, $2\,\mathrm{Hz}$. Hoja vzbuja brv v resonanci, zato lahko močno zaniha že pod enim samim pešcem.
3. Lastna frekvenca je sorazmerna s korenom iz $k$, zato je $k$ sorazmeren s kvadratom frekvence: $\dfrac{k_2}{k_1} = \left(\dfrac{3{,}0}{2{,}0}\right)^2 = 2{,}25$.
4. Odgovor: brv niha v ritmu hoje. Tesar mora koeficient prožnosti povečati na $2{,}25$-kratnik, na primer z dodatnimi nosilci. Ker tudi ti nekaj tehtajo, mora biti povečanje v resnici še malo večje.

### Primer 4: zdaj ti

Breme visi z žerjava na $36\,\mathrm{m}$ dolgi vrvi. Sunki vetra prihajajo približno vsakih $12\,\mathrm{s}$ in breme se vse bolj ziblje. Žerjavist skrajša vrv na $16\,\mathrm{m}$. Je ravnal prav? Računaj z $g = 9{,}81\,\mathrm{m/s^2}$.

:::skica nihanje/zerjav
opis: Stolpni žerjav z bremenom na 36 m dolgi vrvi; breme se ziblje, veter sune vsakih 12 s. Stolpni žerjav z bremenom na 16 m dolgi vrvi; veter še vedno sune vsakih 12 s.
:::

**Podatki:** $l_1 = 36\,\mathrm{m}$, $l_2 = 16\,\mathrm{m}$, čas med sunki $12\,\mathrm{s}$, $g = 9{,}81\,\mathrm{m/s^2}$
**Iščemo:** lastna nihajna časa bremena pred skrajšanjem in po njem

:::formula
$t_0 = 2\pi\sqrt{\dfrac{l}{g}}$
:::

**Rešitev:**

1. Breme na vrvi je nihalo. Pri dolgi vrvi je $t_0 = 2\pi\sqrt{\dfrac{36}{9{,}81}}\,\mathrm{s} \approx 12{,}0\,\mathrm{s}$.
2. Enaka časa pomenita tudi enaki frekvenci, zato so sunki breme zibali v resonanci.
3. Izračunaj nihajni čas pri krajši vrvi in presodi:

:::premisli
Kolikšen je $t_0$ pri $l_2 = 16\,\mathrm{m}$ in kaj to pomeni za zibanje?
---
$t_0 = 2\pi\sqrt{\dfrac{16}{9{,}81}}\,\mathrm{s} \approx 8{,}0\,\mathrm{s}$. Sunki na $12\,\mathrm{s}$ se z nihanjem ne ujemajo več. Žerjavist je ravnal prav: resonance ni in dušenje zibanje postopno zmanjša.
:::

## Pogoste napake

- **»Vsak nihaj vzame $10\,\%$, torej je po desetih nihajih konec.«** Tako odštevaš vedno $10\,\%$ *začetne* amplitude. V resnici se vsakič izgubi $10\,\%$ *trenutne*, zato množiš: $0{,}9^{10} \approx 0{,}35$. Po desetih nihajih ostane še približno tretjina amplitude.

  :::skica nihanje/napaka-odstevanje
  opis: Narobe: vrhovi padajo po premici in so po desetih nihajih na ničli. Prav: vrhovi 1; 0,9; 0,81 in tako naprej, po desetih nihajih ostane 0,35 začetne amplitude.
  :::

- **»Polovična amplituda, polovična energija.«** Energija je sorazmerna s kvadratom amplitude. Pri polovični amplitudi ostane le četrtina energije.

  :::skica nihanje/napaka-energija
  opis: Narobe: pri polovični amplitudi je pobarvana polovica kvadrata. Prav: kvadrat s polovično stranico pokrije le četrtino velikega kvadrata.
  :::

- **»Telo vedno niha s svojo lastno frekvenco.«** To drži, ko ga po sunku pustiš pri miru. Dokler ga nekaj stalno potiska, prevzame frekvenco vzbujanja $\nu$. Lastna frekvenca pove le, pri katerem $\nu$ bo odziv največji.
- **»Močno nihanje pomeni močno silo.«** Sklep spregleda frekvenco. Šibka sila v pravem ritmu lahko telo zaniha bolj kot velika v napačnem. Najprej primerjaj $\nu$ in $\nu_0$, šele nato velikost sile.

## Povzetek

- **Dušeno nihanje**: amplituda zaradi trenja in upora pojema, nihajni čas ostane skoraj enak.
- Zaporedne amplitude so v stalnem razmerju $q$:

$$x_N = x_0\, q^N$$

- Pojemanje je **eksponentno**: v vsakem razpolovnem času $t_{1/2}$ se amplituda razpolovi.
- Energija je sorazmerna s kvadratom amplitude; odteka v notranjo energijo.
- **Lastna frekvenca** $\nu_0$ je frekvenca, s katero telo niha, ko je prepuščeno samo sebi.
- **Vsiljeno nihanje**: zunanja sila stalno vzbuja telo, ki niha s frekvenco vzbujanja $\nu$.
- **Resonanca**: pri šibkem dušenju je amplituda največja, ko je $\nu = \nu_0$.
- **Resonančna krivulja** kaže amplitudo v odvisnosti od $\nu$; močnejše dušenje pomeni nižji in širši vrh.

## Drugače: Na sliki

Vse nihanje iz te lekcije gre na en sam graf. Telo z lastno frekvenco $1\,\mathrm{Hz}$ osem sekund potiskamo v resonanci, nato potiskanje izklopimo.

:::risba graf
opis: Odmik telesa v centimetrih v odvisnosti od časa od 0 do 14 s. Od 0 do 8 s telo potiskamo: amplituda najprej hitro raste, nato se ustali pri skoraj 10 cm. Pri 8 s je navpična črta z napisom izklop. Potem amplituda pojema in je pri 14 s manjša od 1 cm. Nihajni čas je ves čas 1 s.
x: 0 .. 14 | 2 | t [s]
y: -14 .. 14 | 5 | x [cm]
f: 10*(1-0,6^x)*sin(6,28319*x) | modra | 0 .. 8
f: 9,83*0,6^(x-8)*sin(6,28319*x) | modra | 8 .. 14
črta: 8; -13 -> 8; 13 | siva črtkano
napis: 3,9; 12,4 | potiskamo | sredina
napis: 11; 12,4 | izklop, dušenje | sredina
:::

Beri z leve proti desni:

- **Rast.** Sila v vsakem nihaju dovede več energije, kot je dušenje odvzame.
- **Ravnovesje.** Vrhovi so enako visoki: kolikor energije priteče, toliko je odteče.
- **Pojemanje.** Dotoka ni več, ostane samo odtekanje.

:::skica nihanje/korito
opis: Tri korita, v katerih je gladina energija nihanja. Rast: priteče več, kot odteče, gladina se dviga. Ravnovesje: priteče toliko, kolikor odteče. Pojemanje: pipa je zaprta, voda samo odteka.
:::

Isto dušenje določa oboje: kako visoko amplituda zraste in kako hitro pozneje upade.

## Drugače: Iz vsakdanjega življenja

Na gugalnici sedi bratec. Enkrat ga porineš in stopiš stran: vsak zamah je malo nižji, dokler se ne ustavi. To je dušeno nihanje. Če s stopali podrsa po tleh, se ustavi prej, ker je dušenje močnejše.

Zdaj ga porivaš stalno. Vsakič potisneš rahlo, a natanko takrat, ko se začne gibati stran od tebe. Zamahi rastejo, čeprav si ves čas enako nežen. Tvoj ritem se ujema z lastno frekvenco gugalnice, to je resonanca.

Poskusi porivati v napačnem ritmu. Včasih ga porineš naprej, drugič ga ujameš med vračanjem in ga ustaviš. Trudiš se enako, gugalnica pa skoraj miruje.

:::skica nihanje/gugalnica
opis: Interaktivna skica. Oseba poriva otroka na gugalnici z nihajnim časom 2,8 s. Potiski v ritmu gugalnice zamah povečujejo, potiski vsake 1,8 s ga včasih povečajo in včasih zmanjšajo.
:::

In zakaj bratec ne odleti vedno višje? Pri višjih zamahih je hitrejši in zrak ga bolj zavira. Prej ali slej tvoj potisk le še nadomesti, kar vzameta zrak in trenje v obesih.

## Drugače: Bolj natančno

Stalno razmerje $q$ velja, kadar je zaviralna sila sorazmerna s hitrostjo. Pri suhem drsnem trenju se amplituda vsak nihaj zmanjša za enako **razliko**, zato vrhovi padajo po premici in nihanje se res ustavi po končnem številu nihajev.

Eksponentno pojemanje v fiziki pogosto zapišemo z osnovo $e$:

$$x_0(t) = x_0(0) \cdot e^{-t/\tau}$$

Tu je $\tau$ **karakteristični čas**: v njem amplituda pade na $\frac{1}{e} \approx 37\,\%$ začetne. To je isti zakon kot z razpolovnim časom, saj je $t_{1/2} = \tau \ln 2 \approx 0{,}69\,\tau$. Pri deski je $\tau \approx 1{,}1\,\mathrm{s}$.

Dušenje nihajni čas malenkost podaljša: pri deski s $q = 0{,}8$ le za približno $0{,}06\,\%$. Pri močnem dušenju se tudi vrh resonančne krivulje pomakne nekoliko pod $\nu_0$. Pri šibkem je razlika premajhna, da bi jo opazil.

## Preveri se

? Graf kaže amplitudo police v delavnici v odvisnosti od frekvence, s katero jo trese vrtalni stroj. Kolikšna je lastna frekvenca police?
:::risba graf
opis: Resonančna krivulja police. Vodoravno je frekvenca vzbujanja od 0 do 10 Hz, navpično amplituda od 0 do 10 mm. Krivulja se začne pri 1 mm, doseže najvišji vrh 9 mm nad 6 Hz in nato pade pod 1 mm.
x: 0 .. 10 | 1 | ν [Hz]
y: 0 .. 10 | 1 | amplituda [mm]
f: 1/sqrt((1-(x/6)^2)^2+(x/54)^2) | modra debelo | 0 .. 9
:::
= 6 Hz | 0,2
~ 9 | To je višina vrha, torej amplituda v milimetrih. Frekvenco odčitaš na vodoravni osi pod vrhom.
~ 10 | To je konec vodoravne osi. Lastna frekvenca je tam, kjer je amplituda največja.
> Amplituda je največja v resonanci, ko je $\nu = \nu_0$. Vrh krivulje leži nad $6\,\mathrm{Hz}$.

? Nihalu se amplituda z vsakim nihajem zmanjša za $10\,\%$ prejšnje vrednosti. Oceni, po koliko nihajih bo amplituda približno polovica začetne. Vpiši celo število.
= 7 | 6 do 7
~ 5 | Odšteval si vsakič 10 % začetne amplitude. Izguba je vsakič 10 % trenutne amplitude, zato množi z 0,9.
~ 3 | Po treh nihajih se na približno polovico zmanjša energija. Vprašanje sprašuje po amplitudi.
> Množiš z $0{,}9$: $0{,}9^6 \approx 0{,}53$ in $0{,}9^7 \approx 0{,}48$. Polovica je vmes, zato sta sprejeti oceni $6$ in $7$.

? Greda niha v resonanci s strojem, ki ga ne izklopimo. Zakaj njena amplituda kljub temu ne raste brez konca?
- Ker se sila stroja v resonanci zmanjša.
~ Sila stroja ostane enaka. Resonanca je posledica ujemanja frekvenc, ne spremembe sile.
- Ker greda čez nekaj časa začne nihati s svojo frekvenco namesto s frekvenco stroja.
~ Pri vsiljenem nihanju telo obdrži frekvenco vzbujanja, v resonanci pa sta frekvenci tako ali tako enaki.
+ Ker pri dovolj veliki amplitudi dušenje v vsakem nihaju odvzame toliko energije, kolikor je stroj dovede.
> Z večjo amplitudo rastejo izgube. Ko se izenačijo z dovedeno energijo, se amplituda ustali. Pri šibkem dušenju se to zgodi šele pri zelo velikem nihanju, ki lahko gredo poškoduje.

? Po petih nihajih ima utež na vzmeti le še $36\,\%$ začetne energije. Začetna amplituda je bila $10\,\mathrm{cm}$. Kolikšna je amplituda zdaj?
= 6 cm | 0,1
~ 3,6 | Amplitudo si zmanjšal v enakem razmerju kot energijo. Energija je sorazmerna s kvadratom amplitude, zato delež energije koreni.
~ 1,3 | Delež energije si kvadriral. Pot je obratna: iz deleža energije do deleža amplitude prideš s korenom.
> $\dfrac{x_5}{x_0} = \sqrt{0{,}36} = 0{,}6$, zato je $x_5 = 0{,}6 \cdot 10\,\mathrm{cm} = 6\,\mathrm{cm}$.

? Avtobus stoji pred semaforjem z motorjem v prostem teku in šipa ob tebi glasno brni. Ko voznik spelje in se motor zavrti hitreje, brnenje utihne. Katera razlaga je najboljša?
- Šipa je dušena, zato vsako njeno nihanje po nekaj sekundah zamre.
~ To velja za prosto nihanje po enem sunku. Dokler motor šipo trese, ji stalno dovaja energijo.
+ V prostem teku se frekvenca tresljajev motorja ujema z lastno frekvenco šipe, pri višjih vrtljajih pa ne več.
- Hitrejši motor trese s šibkejšo silo.
~ S tem predpostaviš, da majhna amplituda pomeni majhno silo. Tudi enako velika sila povzroči majhno nihanje, če njena frekvenca ni blizu lastne.
- Z vrtljaji motorja se spremeni lastna frekvenca šipe.
~ Lastno frekvenco določajo masa, prožnost in vpetje šipe. Motor spremeni samo frekvenco vzbujanja.
> Resonanca je pri $\nu = \nu_0$. Ko motor pospeši, se $\nu$ oddalji od $\nu_0$ in amplituda šipe močno upade.

:::simboli
x_0 | začetna amplituda | | m | $x_0(t)$ je amplituda ob času $t$
x_N | amplituda po $N$ nihajih | x_N = x_0\, q^N | m
q | razmerje zaporednih amplitud | q = \frac{x_1}{x_0} | – | število med 0 in 1
N | število nihajev | | –
t | čas | | s
t_{1/2} | razpolovni čas amplitude | t_{1/2} = \tau \ln 2 | s
\tau | karakteristični čas dušenja | | s | amplituda pade na $\frac{1}{e}$
e | Eulerjevo število | | – | $e \approx 2{,}718$
W_0 | začetna energija nihanja | W_0 = \frac{1}{2} k x_0^2 | J
W_N | energija po $N$ nihajih | W_N = W_0 \left(\frac{x_N}{x_0}\right)^2 | J
\nu | frekvenca vzbujanja | | Hz | s to frekvenco deluje zunanja sila
\nu_0 | lastna frekvenca | \nu_0 = \frac{1}{t_0} | Hz | frekvenca telesa, prepuščenega samemu sebi
\nu_1 | lastna frekvenca brvi pred okrepitvijo | | Hz
\nu_2 | lastna frekvenca brvi po okrepitvi | | Hz
t_0 | lastni nihajni čas | t_0 = \frac{1}{\nu_0} | s
k | koeficient prožnosti | | N/m | pri vzmeti je to koeficient vzmeti
k_1 | koeficient prožnosti brvi pred okrepitvijo | | N/m
k_2 | koeficient prožnosti brvi po okrepitvi | | N/m
m | masa telesa, ki niha | | kg
l | dolžina vrvi | | m
l_1 | dolžina vrvi pred skrajšanjem | | m
l_2 | dolžina vrvi po skrajšanju | | m
g | težni pospešek | | m/s^2
:::

<<RACUN
vrednost: 10*0.8^3 | 5.1
vrednost: 0.8^6 | 0.26
vrednost: 0.25*ln(0.5)/ln(0.8) | 0.78
vrednost: 2*0.25*ln(0.5)/ln(0.8) | 1.55
vrednost: -0.25/ln(0.8) | 1.1
vrednost: 100*(1/2)^6 | 1.6
vrednost: 100-100*0.9^2 | 19
vrednost: sqrt(40/1)/(2*pi) | 1.01
vrednost: sqrt(40/2)/(2*pi) | 0.71
vrednost: 40*0.7^3 | 13.72
vrednost: 0.7^6 | 0.12
vrednost: 1500/60 | 25
vrednost: sqrt(160000/40)/(2*pi) | 10.1
vrednost: 10.1*60 | 606
vrednost: 12/6 | 2
vrednost: (3/2)^2 | 2.25
vrednost: 2*pi*sqrt(36/9.81) | 12.0
vrednost: 2*pi*sqrt(16/9.81) | 8.0
vrednost: 0.9^10 | 0.35
vrednost: 0.9^6 | 0.53
vrednost: 0.9^7 | 0.48
vrednost: 10*sqrt(0.36) | 6
>>
