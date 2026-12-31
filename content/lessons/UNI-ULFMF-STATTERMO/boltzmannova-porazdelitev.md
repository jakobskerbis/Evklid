---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V tanki plasti vode lebdijo drobne kroglice iz umetne snovi. Mikroskop izostrimo na različne višine in jih štejemo. Pri dnu jih je največ, vsakih nekaj deset mikrometrov više pa jih je pol manj.

V hladnem medzvezdnem oblaku so molekule $\mathrm{CN}$. Iz svetlobe zvezde za oblakom astronom razbere, koliko molekul miruje in koliko se jih vrti. Na vsakih sto mirujočih pride približno $40$ vrtečih.

Poskusa nimata skupnega ne merila ne snovi, pa vendar ju opiše ista formula. Iz prvega lahko dobimo Boltzmannovo konstanto, iz drugega temperaturo oblaka, ki ga noben termometer ne bo dosegel. Kaj imajo kroglice in molekule skupnega?

## Razlaga

### Mamljiva, a napačna misel

»V ravnovesju se energija porazdeli enakomerno, zato ima vsak delec enako.« Preizkusimo na najmanjšem primeru. Trije oscilatorji imajo skupaj tri enake obroke energije (**kvante**). Kako jih lahko razdelimo?

| razdelitev | načinov |
|---|---|
| $3, 0, 0$ | $3$ |
| $2, 1, 0$ | $6$ |
| $1, 1, 1$ | $1$ |

Načinov je deset, enaka razdelitev je *ena sama*. Če so vsi enako verjetni, ima izbrani oscilator $0$, $1$, $2$ ali $3$ kvante z verjetnostmi $0{,}4$; $0{,}3$; $0{,}2$ in $0{,}1$. Enako je le *povprečje*. Pri petdesetih oscilatorjih s petdesetimi kvanti je vzorec še izrazitejši:

:::risba stolpci
opis: Verjetnost, da ima izbrani od petdesetih oscilatorjev s skupno petdesetimi kvanti dano število kvantov: nič 0,495, en 0,253, dva 0,128, tri 0,064, štiri 0,032, pet 0,015. Vsak stolpec je približno pol nižji od prejšnjega.
os: verjetnost
korak: 0,1
stolpec: 0 | 0,495
stolpec: 1 | 0,253
stolpec: 2 | 0,128
stolpec: 3 | 0,064
stolpec: 4 | 0,032
stolpec: 5 | 0,015
podnapis: Število kvantov izbranega oscilatorja, povprečje je 1
:::

Vsak kvant več verjetnost približno razpolovi. Od kod to stalno razmerje?

### Mikrostanja in entropija

**Definicija.** **Mikrostanje** je popoln opis sistema (kvantno stanje celote). **Makrostanje** določajo količine, ki jih merimo, na primer energija $E$, prostornina $V$ in število delcev $N$. Število mikrostanj, ki pripadajo makrostanju, je $\Omega(E, V, N)$.

**Osnovni postulat.** V izoliranem sistemu v ravnovesju so vsa dostopna mikrostanja enako verjetna.

Dva sistema, ki skoraj ne vplivata drug na drugega, imata skupaj $\Omega_1\Omega_2$ mikrostanj. Entropija pa se sešteva. Zmnožek v vsoto spremeni logaritem:

$$S = k_B\ln\Omega$$

To enačbo že poznaš iz drugega zakona termodinamike. Tu bo izhodišče, ne opomba.

### Kaj je temperatura

Telesi v toplotnem stiku si delita energijo $E = E_1 + E_2$. Vseh mikrostanj je $\Omega_1(E_1)\,\Omega_2(E - E_1)$. Najverjetnejša je delitev, pri kateri je vsota $S_1 + S_2$ največja, torej:

$$\frac{\partial S_1}{\partial E_1} = \frac{\partial S_2}{\partial E_2}$$

V ravnovesju torej ni enaka energija, temveč *odvod entropije po energiji*. Količino, ki je v ravnovesju enaka, imenujemo temperatura.

**Definicija.** **Temperatura** sistema z entropijo $S(E, V, N)$ je

$$\frac{1}{T} = \left(\frac{\partial S}{\partial E}\right)_{V, N}$$

Preverimo smer. Če telo 1 prejme $\mathrm dE$, se skupna entropija spremeni za $\left(\frac{1}{T_1} - \frac{1}{T_2}\right)\mathrm dE$. Povečati se more le, če gre energija k telesu z nižjo (pozitivno) temperaturo. Pri stalnih $V$ in $N$ je $\mathrm dE$ dovedena toplota in dobimo znano $\mathrm dS = \mathrm dQ/T$.

Definicija pove tudi, kaj je $k_BT$. Ko telesu pri stalni temperaturi dodamo energijo $\varepsilon$, se $\Omega$ pomnoži z $\mathrm e^{\varepsilon/(k_BT)}$. Energija $k_BT$ torej število mikrostanj poveča za faktor $\mathrm e$. V hladnem telesu za to zadošča manj energije.

:::premisli
Izolirani telesi v stiku imata skupaj deset milijonov milijard ($10^{16}$) delcev. Osnovni postulat dopušča tudi mikrostanja, pri katerih je skoraj vsa energija v enem telesu. Zakaj tega nikoli ne opazimo?
---
Vsako posamezno mikrostanje je enako verjetno, vendar je takih, ki pripadajo delitvi daleč od najverjetnejše, neprimerno manj. Število mikrostanj raste eksponentno s številom delcev. Relativni odmiki od najverjetnejše delitve so reda $1/\sqrt N$, tu približno $10^{-8}$. Drugi zakon je zato statističen, a pri velikih telesih praktično brez izjem.
:::

### Preštej sam

Dve majhni telesi iz enakih oscilatorjev si delita devet kvantov. Telo A ima tri oscilatorje, telo B šest. Najprej napovej, koliko kvantov bo najverjetneje v A, nato preštej razporeditve. Kje je vrh zmnožka $\Omega_A\Omega_B$ in koliko nižji je sosednji stolpec?

Potem telo A skrči na en sam oscilator, telo B jih ima osem. Na oscilator pride še vedno povprečno en kvant. Kje zdaj pričakuješ vrh? Nazadnje naj bo telo B veliko: $49$ oscilatorjev, skupaj $50$ kvantov. Primerjaj razmerja sosednjih stolpcev s prejšnjimi. Formula za štetje in ista števila so v delu »Korak za korakom s številkami«.

:::skica delitev-kvantov/delitev
opis: Interaktivna skica. Devet oscilatorjev si deli devet kvantov. Učenec napove, koliko kvantov je najverjetneje v telesu A, nato vidi število razporeditev za vsako delitev. Pri treh oscilatorjih v A in šestih v B je vrh pri 2 kvantih, 4752 od 24310 razporeditev, skoraj enako jih je pri 3, namreč 4620. Ko ima A en sam oscilator, je vrh pri 0 in stolpci padajo, razmerja sosednjih so 0,56; 0,53; 0,50; 0,46. Pri petdesetih oscilatorjih s petdesetimi kvanti so prva razmerja 0,51; 0,51; 0,50, torej skoraj stalna.
:::

### Boltzmannova porazdelitev

Zdaj naj bo prvo telo majhno: en oscilator, ena molekula ali ena kroglica. Drugo je velik **toplotni rezervoar** z energijo $E_R$.

**Izrek (Boltzmannova porazdelitev).** Sistem naj bo v ravnovesju z rezervoarjem temperature $T$ in naj z njim izmenjuje le energijo. Sklopitev naj bo šibka, rezervoar pa tako velik, da mu izmenjana energija temperature ne spremeni. Potem je verjetnost, da je sistem v *mikrostanju* $r$ z energijo $E_r$,

$$P_r = \frac{\mathrm e^{-E_r/(k_BT)}}{Z}$$

$$Z = \sum_r \mathrm e^{-E_r/(k_BT)}$$

**Izpeljava.** Sistem in rezervoar sta skupaj izolirana in imata energijo $E_0$. Ko je sistem v enem samem stanju $r$, je mikrostanj celote toliko, kolikor jih ima rezervoar:

$$P_r \propto \Omega_R(E_0 - E_r) = \mathrm e^{S_R(E_0 - E_r)/k_B}$$

Entropijo rezervoarja razvijemo okrog $E_0$:

$$S_R(E_0 - E_r) \approx S_R(E_0) - \frac{E_r}{T}$$

Naslednji člen je $-\frac{E_r^2}{2T^2C_R}$, kjer je $C_R$ toplotna kapaciteta rezervoarja. Pri dovolj velikem $C_R$ je zanemarljiv. Prvi člen je za vsa stanja enak, zato ostane $P_r \propto \mathrm e^{-E_r/(k_BT)}$. Vsota verjetnosti mora biti $1$, kar določi $Z$. $\blacksquare$

Stanje z visoko energijo torej ni redko zato, ker bi se ga sistem »izogibal«. Redko je, ker rezervoarju vzame energijo in mu pusti manj mikrostanj.

Vsoti $Z$ pravimo **particijska funkcija**. Tu le poskrbi, da je vsota verjetnosti $1$; naslednja lekcija pokaže, koliko več zna.

### Stanje ni isto kot nivo

Eni energiji lahko pripada več stanj. Številu stanj nivoja pravimo **degeneracija** $g_i$. Verjetnost *nivoja* je vsota po njegovih stanjih, zato je razmerje zasedenosti:

$$\frac{N_2}{N_1} = \frac{g_2}{g_1}\,\mathrm e^{-(E_2 - E_1)/(k_BT)}$$

Maxwellova porazdelitev hitrosti, ki jo poznaš iz kinetične teorije plinov, je poseben primer. Boltzmannov faktor je v njej $\mathrm e^{-mv^2/(2k_BT)}$, faktor $v^2$ pa šteje stanja z dano velikostjo hitrosti.

Formula za razmerje zasedenosti velja za povprečni števili enakih delcev, ki so med seboj neodvisni. Če so plini tako gosti ali hladni, da se delci potegujejo za ista kvantna stanja, šteje simetrija valovne funkcije; to je tema lekcije o kvantnih plinih.

Pri dveh nivojih z razmikom $\varepsilon$ in $g_1 = 1$, $g_2 = g$ je na zgornjem delež $\frac{g}{g + \mathrm e^{\varepsilon/(k_BT)}}$. V aplikaciji spreminjaj $g$ in opazuj, kam se krivulja izteče.

:::risba graf
opis: Delež sistemov na zgornjem nivoju v odvisnosti od temperature, podane kot kT deljeno z razmikom nivojev. Degeneracija zgornjega nivoja je {g}. Krivulja je pri nizki temperaturi skoraj nič, nato raste in se bliža črtkani meji {g/(1+g):.2}.
x: 0 .. 5 | 1 | kT/ε
y: 0 .. 1 | 0,2 | delež zgoraj
drsnik: g | 1 .. 5 | 1 | 1 | degeneracija zgornjega nivoja
f: g/(1+g) | siva črtkano
f: g/(g+exp(1/x)) | modra debelo | 0,05 .. 5
podnapis: Delež na zgornjem nivoju pri g = {g}, meja je {g/(1+g):.2}
:::

Pri $g = 1$ segrevanje ne spravi zgoraj več kot polovice. Zelo vroče pomeni, da so *stanja* enako zasedena, ne da so vsi delci zgoraj.

### Negativna temperatura

Imejmo $N$ spinov. Vsak ima dve stanji, razmaknjeni za $\varepsilon$, in $n$ spinov je v zgornjem. Potem je $E = n\varepsilon$ in $\Omega = \binom{N}{n}$. S Stirlingovim približkom $\ln N! \approx N\ln N - N$ dobimo

$$\frac{1}{T} = \frac{1}{\varepsilon}\frac{\partial S}{\partial n} = \frac{k_B}{\varepsilon}\ln\frac{N - n}{n}$$

To je ista porazdelitev, $\frac{n}{N - n} = \mathrm e^{-\varepsilon/(k_BT)}$, izpeljana s štetjem brez rezervoarja. Kaj pa pri $n > N/2$? Z dodajanjem energije se $\Omega$ tedaj *manjša* in $T$ je negativna. Tako stanje, **obrnjena zasedenost**, ni hladnejše od absolutne ničle. V stiku z običajnim telesom oddaja energijo, torej je »bolj vroče« od vsake pozitivne temperature. Mogoče je le, če ima sistem najvišjo energijo in je od okolice dovolj dolgo ločen.

:::premisli
Ali bi lahko tudi plin v posodi, katerega molekule se prosto gibljejo, dosegel ravnovesno stanje z negativno temperaturo?
---
Ne. Kinetična energija nima zgornje meje, zato je z več energije dostopnih več stanj in $\Omega$ z energijo vedno raste. Odvod entropije po energiji ostane pozitiven. Pri spinih se rast ustavi, ker najvišji energiji pripada ena sama razporeditev: vsi zgoraj.
:::

## Rešeni primeri

V primerih so $k_B = 1{,}380649 \cdot 10^{-23}\,\mathrm{J/K} = 8{,}61733 \cdot 10^{-5}\,\mathrm{eV/K}$, $h = 6{,}62607 \cdot 10^{-34}\,\mathrm{J\,s}$ in $c = 2{,}99792 \cdot 10^8\,\mathrm{m/s}$.

### Primer 1 (lažji): kaj naredi en foton

Črna ploščica pri $300\,\mathrm K$ absorbira en foton z valovno dolžino $500\,\mathrm{nm}$. Za kolikšen faktor se poveča število njenih mikrostanj?

**Podatki:** $T = 300\,\mathrm K$, $\lambda = 500\,\mathrm{nm}$
**Iščemo:** $\Omega'/\Omega$

:::formula
$\Delta S = \dfrac{\varepsilon}{T}$, $\quad \dfrac{\Omega'}{\Omega} = \mathrm e^{\varepsilon/(k_BT)}$, $\quad \varepsilon = \dfrac{hc}{\lambda}$
:::

**Rešitev:**

1. Energija fotona:
   $$\varepsilon = \frac{6{,}62607 \cdot 10^{-34} \cdot 2{,}99792 \cdot 10^8}{500 \cdot 10^{-9}} \approx 3{,}973 \cdot 10^{-19}\,\mathrm J$$
2. Ploščica je velika, zato se $T$ ne spremeni. Eksponent je
   $$\frac{3{,}973 \cdot 10^{-19}}{1{,}380649 \cdot 10^{-23} \cdot 300} \approx 95{,}9$$
3. Faktor je $\mathrm e^{95{,}9} \approx 10^{41{,}7}$, saj je $95{,}9/\ln 10 \approx 41{,}7$.
4. Odgovor: mikrostanj je približno $5 \cdot 10^{41}$-krat več. Da bi se ista energija sama od sebe spet zbrala v enem določenem stanju, je zato verjetnost reda $10^{-42}$.

### Primer 2: kroglice pod mikroskopom

Kroglice s polmerom $0{,}200\,\mathrm{\mu m}$ so za $200\,\mathrm{kg/m^3}$ gostejše od vode (izmišljena podatka). Temperatura je $293{,}15\,\mathrm K$. (a) Na kateri višini se njihova koncentracija razpolovi? (b) Kako visoko bi se razpolovila koncentracija dušika ($28{,}0134\,\mathrm{u}$) v ozračju z isto, povsod enako temperaturo?

**Podatki:** $r = 2{,}00 \cdot 10^{-7}\,\mathrm m$, $\Delta\rho = 200\,\mathrm{kg/m^3}$, $g_0 = 9{,}80665\,\mathrm{m/s^2}$, $\mathrm u = 1{,}66054 \cdot 10^{-27}\,\mathrm{kg}$
**Iščemo:** $z_{1/2}$ za kroglice in za dušik

:::formula
$n(z) = n(0)\,\mathrm e^{-m'g_0z/(k_BT)}$, $\quad z_{1/2} = \dfrac{k_BT\ln 2}{m'g_0}$, $\quad m' = \dfrac{4\pi r^3}{3}\,\Delta\rho$
:::

**Rešitev:**

1. (a) Enako debeli plasti kroglici ponujata enako mnogo leg, zato je $g_2/g_1 = 1$ in ostane samo Boltzmannov faktor. Ker voda kroglico podpira z vzgonom, šteje presežna masa:
   $$m' = \frac{4\pi \cdot (2{,}00 \cdot 10^{-7})^3}{3} \cdot 200 \approx 6{,}702 \cdot 10^{-18}\,\mathrm{kg}$$
2. $k_BT = 1{,}380649 \cdot 10^{-23} \cdot 293{,}15 \approx 4{,}047 \cdot 10^{-21}$ (v $\mathrm J$).
3. Razpolovna višina:
   $$z_{1/2} = \frac{4{,}047 \cdot 10^{-21} \cdot 0{,}69315}{6{,}702 \cdot 10^{-18} \cdot 9{,}80665} \approx 4{,}27 \cdot 10^{-5}\,\mathrm m$$
4. (b) Pri dušiku je $m = 28{,}0134 \cdot 1{,}66054 \cdot 10^{-27} \approx 4{,}652 \cdot 10^{-26}$ (v $\mathrm{kg}$):
   $$z_{1/2} = \frac{4{,}047 \cdot 10^{-21} \cdot 0{,}69315}{4{,}652 \cdot 10^{-26} \cdot 9{,}80665} \approx 6{,}15 \cdot 10^3\,\mathrm m$$
5. Odgovor: kroglice $43\,\mathrm{\mu m}$, dušik $6{,}1\,\mathrm{km}$. Zakon je isti, presežna masa kroglice je približno $1{,}4 \cdot 10^8$-krat večja od mase molekule. V pravem ozračju temperatura z višino ni stalna, zato je (b) le ocena.

### Primer 3 (izpitna raven): termometer v medzvezdnem oblaku

Rotacijski nivoji molekule $\mathrm{CN}$ so $E_J = hcB\,J(J + 1)$ z $B = 1{,}8910\,\mathrm{cm^{-1}}$ in degeneracijo $2J + 1$. (Drobni razcep zaradi spinov zanemarimo: prispeva faktor, ki je za vse $J$ enak.) Iz absorpcijskih črt pri $388\,\mathrm{nm}$ dobimo razmerje $N_1/N_0 = 0{,}41 \pm 0{,}02$ (izmišljen, a stvaren podatek). (a) Kolikšna je temperatura? (b) Kolikšna je njena napaka? (c) Kolikšen delež molekul je v $J = 2$?

**Podatki:** $B = 1{,}8910\,\mathrm{cm^{-1}}$, $N_1/N_0 = 0{,}41 \pm 0{,}02$, $k_B/(hc) = 0{,}695035\,\mathrm{cm^{-1}/K}$
**Iščemo:** $T$, $\Delta T$, delež $P_2$

:::formula
$\dfrac{N_J}{N_0} = (2J + 1)\,\mathrm e^{-J(J + 1)\,\theta/T}$, $\quad \theta = \dfrac{hcB}{k_B}$
:::

**Rešitev:**

1. (a) $\theta = \dfrac{1{,}8910}{0{,}695035} \approx 2{,}7207$ (v $\mathrm K$). Iz $0{,}41 = 3\,\mathrm e^{-2\theta/T}$ sledi
   $$T = \frac{2\theta}{\ln(3/0{,}41)}$$
   $$T = \frac{5{,}4414}{1{,}9902} \approx 2{,}73\,\mathrm{K}$$
2. (b) Z odvajanjem $\ln\frac{N_1}{N_0} = \ln 3 - \frac{2\theta}{T}$ dobimo $\Delta T = \frac{T^2}{2\theta} \cdot \frac{\Delta(N_1/N_0)}{N_1/N_0}$:
   $$\Delta T = \frac{2{,}734^2}{5{,}4414} \cdot \frac{0{,}02}{0{,}41} \approx 0{,}07\,\mathrm{K}$$
3. (c) $\dfrac{N_2}{N_0} = 5\,\mathrm e^{-6\theta/T} = 5\left(\dfrac{0{,}41}{3}\right)^3 \approx 0{,}0128$.
4. Nivo $J = 3$ prispeva le $5 \cdot 10^{-5}$, zato je
   $$P_2 = \frac{0{,}0128}{1 + 0{,}41 + 0{,}0128} \approx 0{,}0090$$
5. Odgovor: $T = (2{,}73 \pm 0{,}07)\,\mathrm K$, v $J = 2$ je $0{,}9\,\%$ molekul. Temperatura se ujema z mikrovalovnim prasevanjem, ki napolnjuje vesolje ($2{,}73\,\mathrm K$). Rezervoar je torej lahko tudi sevanje, ne le plin.

### Primer 4 – zdaj ti: vodik v zvezdni atmosferi

Balmerjeve črte v vidnem spektru zvezde absorbirajo samo atomi vodika z $n = 2$. Nivo je $10{,}199\,\mathrm{eV}$ nad osnovnim, degeneracija je $2n^2$. Primerjaj razmerje $N_2/N_1$ pri $5800\,\mathrm K$ (površje Sonca) in pri $10\,000\,\mathrm K$.

**Podatki:** $\varepsilon = 10{,}199\,\mathrm{eV}$, $g_1 = 2$, $g_2 = 8$
**Iščemo:** $N_2/N_1$ pri obeh temperaturah

:::formula
$\dfrac{N_2}{N_1} = \dfrac{g_2}{g_1}\,\mathrm e^{-\varepsilon/(k_BT)}$
:::

**Rešitev:**

1. $\dfrac{\varepsilon}{k_B} = \dfrac{10{,}199}{8{,}61733 \cdot 10^{-5}} \approx 1{,}1835 \cdot 10^5$ (v $\mathrm K$).
2. Pri $5800\,\mathrm K$ je $4\,\mathrm e^{-20{,}41} \approx 5{,}5 \cdot 10^{-9}$.
3. Naprej sam: izračunaj razmerje pri $10\,000\,\mathrm K$ in povečanje.

:::premisli
V atmosferi s $5800\,\mathrm K$ je razmerje vodikovih atomov z $n = 2$ in $n = 1$ enako $5{,}5 \cdot 10^{-9}$. Kolikokrat večje je pri $10\,000\,\mathrm K$, če je $\varepsilon/k_B = 1{,}1835 \cdot 10^5\,\mathrm K$? Zakaj so Balmerjeve črte pri še precej bolj vročih zvezdah kljub temu spet šibkejše?
---
Pri $10\,000\,\mathrm K$ je $4\,\mathrm e^{-11{,}835} \approx 2{,}9 \cdot 10^{-5}$, približno $5300$-krat več. Temperatura se poveča za faktor $1{,}7$, razmerje za več tisoč, ker je $\varepsilon$ mnogo večji od $k_BT$. V precej bolj vročih atmosferah pa je skoraj ves vodik ioniziran, zato je nevtralnih atomov, ki bi absorbirali, malo. Boltzmannova formula primerja samo nivoja istega nevtralnega atoma.
:::

## Pogoste napake

- **»V ravnovesju ima vsak delec enako energije.«** Enaka je temperatura. Energije posameznih delcev se razlikujejo in se ves čas spreminjajo.
- **Pozabljena degeneracija.** $\mathrm e^{-E/(k_BT)}$ primerja *stanji*. Pri nivojih dodaj $g_2/g_1$; v Primeru 3 bi brez trojke dobil $6{,}1\,\mathrm K$.
- **»Pri dovolj visoki temperaturi so vsi zgoraj.«** Pri dveh nivojih z $g = 1$ v ravnovesju s pozitivno $T$ zgornji nikoli nima več kot polovice.
- **Celzijeve stopinje v eksponentu.** $T$ je v kelvinih, energija in $k_BT$ v isti enoti.
- **Formula zunaj ravnovesja.** V delujočem laserju na zasedenosti vpliva črpanje, zato v splošnem niso Boltzmannove. Iz razmerja dobljena »temperatura« je tedaj le računska in je za različne pare nivojev lahko različna.

## Povzetek

- **Osnovni postulat:** v izoliranem sistemu v ravnovesju so vsa dostopna mikrostanja enako verjetna.
- **Entropija** šteje mikrostanja:

$$S = k_B\ln\Omega$$

- **Temperatura** pove, kako entropija raste z energijo; v ravnovesju je enaka:

$$\frac{1}{T} = \left(\frac{\partial S}{\partial E}\right)_{V, N}$$

- **Boltzmannova porazdelitev** velja za mikrostanje sistema v stiku z velikim rezervoarjem:

$$P_r = \frac{\mathrm e^{-E_r/(k_BT)}}{Z}$$

- **Nivoji** dobijo še degeneracijo:

$$\frac{N_2}{N_1} = \frac{g_2}{g_1}\,\mathrm e^{-(E_2 - E_1)/(k_BT)}$$

- **Obrnjena zasedenost** ($T < 0$) je mogoča le v sistemu z najvišjo energijo.

## Za izpit

Znati moraš povedati:

- definiciji mikrostanja in makrostanja ter osnovni postulat;
- zakaj je $S = k_B\ln\Omega$ aditivna in kako iz nje definiramo temperaturo;
- izrek o Boltzmannovi porazdelitvi s pogoji in izpeljavo z rezervoarjem;
- razliko med stanjem in nivojem;
- entropijo in temperaturo $N$ dvonivojskih sistemov, pomen negativne temperature.

### Naloga 1

V kristalu je $N = 6{,}0 \cdot 10^{20}$ neodvisnih elektronskih spinov v polju $2{,}00\,\mathrm T$. Stanji sta razmaknjeni za $\varepsilon = 2\mu_BB$, $\mu_B = 9{,}27401 \cdot 10^{-24}\,\mathrm{J/T}$. (a) S štetjem izpelji $n(T)$ za število spinov v zgornjem stanju. (b) Izračunaj $n/N$, energijo in entropijo spinov pri $1{,}00\,\mathrm K$. (c) Mikrovalovni sunek stanji zamenja. Kolikšni sta zdaj temperatura in entropija spinov? (d) Koliko energije oddajo spini, ko se vrnejo v ravnovesje s kristalom pri $1{,}00\,\mathrm K$?

**Rešitev:**

1. (a) $\Omega = \binom{N}{n}$, zato je po Stirlingu
   $$\frac{S}{k_B} = N\ln N - n\ln n - (N - n)\ln(N - n)$$
   Iz $E = n\varepsilon$ in $\frac{1}{T} = \frac{\partial S}{\partial E}$ sledi $\frac{1}{T} = \frac{k_B}{\varepsilon}\ln\frac{N - n}{n}$, torej $n = \frac{N}{\mathrm e^{\varepsilon/(k_BT)} + 1}$.
2. (b) $\varepsilon = 2 \cdot 9{,}27401 \cdot 10^{-24} \cdot 2{,}00 \approx 3{,}7096 \cdot 10^{-23}$ (v $\mathrm J$) in $\varepsilon/k_B \approx 2{,}6869\,\mathrm K$.
3. Delež zgoraj je $x = \dfrac{1}{\mathrm e^{2{,}6869} + 1} \approx 0{,}0638$. Energija, merjena od spodnjega stanja, je
   $$E = 6{,}0 \cdot 10^{20} \cdot 0{,}06375 \cdot 3{,}7096 \cdot 10^{-23} \approx 1{,}42 \cdot 10^{-3}\,\mathrm J$$
4. V izraz za $S/k_B$ vstavimo $n = xN$ in delimo z $N$. Entropija na spin je $-k_B\left[x\ln x + (1 - x)\ln(1 - x)\right] \approx 0{,}237\,k_B$, skupaj
   $$S = 6{,}0 \cdot 10^{20} \cdot 0{,}2372 \cdot 1{,}380649 \cdot 10^{-23} \approx 1{,}96 \cdot 10^{-3}\,\mathrm{J/K}$$
5. (c) Zgoraj je zdaj delež $1 - x$. Logaritem $\ln\frac{N - n}{n}$ spremeni predznak, zato je $T = -1{,}00\,\mathrm K$. Entropija je enaka, ker je $\binom{N}{n} = \binom{N}{N - n}$.
6. (d) Število spinov zgoraj se zmanjša z $(1 - x)N$ na $xN$:
   $$\Delta E = 6{,}0 \cdot 10^{20} \cdot (1 - 2 \cdot 0{,}06375) \cdot 3{,}7096 \cdot 10^{-23} \approx 0{,}0194\,\mathrm J$$
7. Odgovor: pri $1{,}00\,\mathrm K$ je zgoraj $6{,}4\,\%$ spinov, $E = 1{,}42\,\mathrm{mJ}$ in $S = 1{,}96\,\mathrm{mJ/K}$. Po sunku je $T = -1{,}00\,\mathrm K$ pri isti entropiji. V kristal odteče $19{,}4\,\mathrm{mJ}$.

### Naloga 2

S kroglicami iz Primera 2 ($m' = 6{,}702 \cdot 10^{-18}\,\mathrm{kg}$, $T = 293{,}15\,\mathrm K$) študent določa Boltzmannovo konstanto. V enako debelih plasteh na višinah $0$, $30$, $60$ in $90\,\mathrm{\mu m}$ prešteje $200$, $122$, $76$ in $46$ kroglic (izmišljena meritev). (a) Kaj mora narisati, da dobi premico? (b) Po metodi najmanjših kvadratov določi naklon in $k_B$. (c) Iz $R = 8{,}31446\,\mathrm{J/(mol\,K)}$ izračunaj Avogadrovo konstanto. (d) Polmer kroglic pozna na $1\,\%$. Kolikšno relativno napako to prinese v $k_B$?

**Rešitev:**

1. (a) $\ln N = \ln N(0) - \frac{m'g_0}{k_BT}z$, torej $\ln N$ v odvisnosti od $z$.
2. (b) Logaritmi so $5{,}2983$; $4{,}8040$; $4{,}3307$; $3{,}8286$. Povprečna višina je $45\,\mathrm{\mu m}$, odmiki so $-45$; $-15$; $15$; $45$.
3. Vsota kvadratov odmikov je $2 \cdot 45^2 + 2 \cdot 15^2 = 4500$, vsota zmnožkov odmikov z logaritmi pa $45 \cdot (3{,}8286 - 5{,}2983) + 15 \cdot (4{,}3307 - 4{,}8040) \approx -73{,}236$. Naklon na mikrometer je
   $$a = \frac{-73{,}236}{4500} \approx -0{,}016275$$
   Na meter je to milijonkrat več, $-1{,}6275 \cdot 10^4\,\mathrm{m^{-1}}$.
4. Iz $\lvert a\rvert = \frac{m'g_0}{k_BT}$ sledi
   $$k_B = \frac{6{,}702 \cdot 10^{-18} \cdot 9{,}80665}{1{,}6275 \cdot 10^4 \cdot 293{,}15} \approx 1{,}378 \cdot 10^{-23}\,\mathrm{J/K}$$
5. (c) $N_A = \dfrac{8{,}31446}{1{,}378 \cdot 10^{-23}} \approx 6{,}03 \cdot 10^{23}$ (na mol).
6. (d) $m' \propto r^3$, zato je napaka zaradi polmera $3\,\%$.
7. Odgovor: $k_B \approx 1{,}38 \cdot 10^{-23}\,\mathrm{J/K}$ in $N_A \approx 6{,}03 \cdot 10^{23}\,\mathrm{mol^{-1}}$. Dobro ujemanje je deloma srečno: že polmer dopušča $3\,\%$, naključno nihanje pri štetju $46$ kroglic pa je približno $\sqrt{46}/46 \approx 15\,\%$.

### Naloga 3

a) Natančno navedi izrek o Boltzmannovi porazdelitvi in ga izpelji. b) Pokaži, da je $\left(\frac{\partial^2S}{\partial E^2}\right)_{V, N} = -\frac{1}{T^2C_V}$, in razloži, zakaj zato smemo izpustiti kvadratni člen razvoja. c) Utemelji, ali drži: »Če je na višjem nivoju več delcev kot na nižjem, je temperatura negativna.«

**Rešitev:**

1. a) Pogoji: ravnovesje z rezervoarjem temperature $T$, šibka sklopitev, izmenjava samo energije, rezervoar tako velik, da se mu $T$ ne spremeni. Tedaj je $P_r = \mathrm e^{-E_r/(k_BT)}/Z$ za vsako mikrostanje $r$.
2. Celota je izolirana, zato je $P_r$ sorazmeren s številom mikrostanj rezervoarja $\Omega_R(E_0 - E_r) = \mathrm e^{S_R(E_0 - E_r)/k_B}$. Razvoj $S_R(E_0 - E_r) \approx S_R(E_0) - E_r/T$ da $P_r \propto \mathrm e^{-E_r/(k_BT)}$, normiranje pa $Z$.
3. b) $\frac{\partial^2S}{\partial E^2} = \frac{\partial}{\partial E}\frac{1}{T} = -\frac{1}{T^2}\frac{\partial T}{\partial E} = -\frac{1}{T^2C_V}$, ker je $\frac{\partial E}{\partial T} = C_V$. Kvadratni člen v eksponentu je $\frac{E_r^2}{2k_BT^2C_R}$ in gre z naraščajočim $C_R$ proti nič, linearni člen pa od velikosti rezervoarja ni odvisen.
4. c) Ne drži v splošnem. V ravnovesju s $T > 0$ je $N_2/N_1 = \frac{g_2}{g_1}\mathrm e^{-\varepsilon/(k_BT)}$, kar je pri $g_2 > g_1$ in dovolj visoki temperaturi več kot $1$. Primer: $g_2 = 3g_1$ in $\varepsilon = k_BT$ da $1{,}10$. Negativno temperaturo pokaže šele $\frac{N_2}{g_2} > \frac{N_1}{g_1}$.

## Drugače: Korak za korakom s številkami

Devet enakih oscilatorjev si deli devet kvantov. $q$ kvantov lahko na $a$ oscilatorjev razdelimo na $\binom{q + a - 1}{a - 1}$ načinov.

**Korak 1: dve telesi.** Telo $A$ naj bodo trije oscilatorji, telo $B$ šest. Če ima $A$ $q_A$ kvantov, jih ima $B$ $9 - q_A$:

| $q_A$ | $\Omega_A \cdot \Omega_B$ | zmnožek |
|---|---|---|
| $0$ | $1 \cdot 2002$ | $2002$ |
| $1$ | $3 \cdot 1287$ | $3861$ |
| $2$ | $6 \cdot 792$ | $4752$ |
| $3$ | $10 \cdot 462$ | $4620$ |
| $4$ | $15 \cdot 252$ | $3780$ |
| $9$ | $55 \cdot 1$ | $55$ |

Vrstice od $5$ do $8$ smo izpustili; vseh načinov je $\binom{17}{8} = 24\,310$.

**Korak 2: kje je vrh.** Med $q_A = 2$ in $3$ se zmnožek skoraj ne spremeni. En kvant več poveča $\Omega_A$ za faktor $10/6 \approx 1{,}67$, en kvant manj zmanjša $\Omega_B$ za faktor $792/462 \approx 1{,}71$. Enaka faktorja pomenita enaki temperaturi, saj je $\ln(\Omega'/\Omega) = \varepsilon/(k_BT)$.

**Korak 3: telo A je en oscilator.** Preostalih osem je rezervoar; če ima izbrani $n$ kvantov, jih rezervoarju ostane $9 - n$. Verjetnost, da ima izbrani $n$ kvantov, je sorazmerna z $\binom{16 - n}{7}$:

| $n$ | $\Omega_R$ | razmerje s prejšnjim |
|---|---|---|
| $0$ | $11\,440$ | |
| $1$ | $6435$ | $0{,}56$ |
| $2$ | $3432$ | $0{,}53$ |
| $3$ | $1716$ | $0{,}50$ |
| $4$ | $792$ | $0{,}46$ |

**Korak 4: kaj vidimo.** Zasedenost pada, razmerje pa ni povsem stalno. Osem oscilatorjev je premajhen rezervoar: vsak odvzeti kvant ga malo ohladi. Pri petdesetih oscilatorjih je prvih nekaj razmerij že $0{,}51$; $0{,}51$; $0{,}50$. V meji velikega rezervoarja postane stalno, to je $\mathrm e^{-\varepsilon/(k_BT)}$.

## Drugače: Uporaba v stroki

**Astrofizika.** Iz jakosti črt istega atoma ali iona lahko ocenijo temperaturo zvezdne atmosfere. Logaritem zasedenosti na stanje, $\ln(N_i/g_i)$, narišejo v odvisnosti od $E_i$. Premica pomeni Boltzmannovo porazdelitev, naklon je $-1/(k_BT)$. Če točke niso na premici, je možen razlog odmik od ravnovesja ali pa zasičenost močnih črt, iz katerih smo zasedenost napačno razbrali.

**Optična merilna tehnika.** Pri Ramanovem sipanju svetloba nihanju snovi odda ali odvzame kvant. Odvzame ga lahko le že vzbujenim nihanjem, teh pa je po Boltzmannu tem več, čim višja je temperatura. Iz razmerja obeh črt zato lahko določimo temperaturo brez dotika, če upoštevamo še, da jakost sipanja in občutljivost merilnika nista pri obeh črtah enaki.

**Laserji.** Ojačenje zahteva na zgornjem laserskem nivoju več delcev na stanje kot na spodnjem. V toplotnem ravnovesju s pozitivno temperaturo to ni mogoče. Tudi s stalnim optičnim črpanjem samih dveh nivojev obrnjene zasedenosti ne dosežemo, zato pri optičnem črpanju uporabijo še tretji ali četrti nivo.

**Biofizika.** V pasti iz laserske svetlobe se kroglica trese. Po Boltzmannu je njena potencialna energija $U(x) = -k_BT\ln P(x) + \text{konst.}$ Če je $U = \frac{1}{2}\alpha x^2$, dobimo togost pasti iz razpršenosti leg: $\alpha = k_BT/\langle x^2\rangle$. Z umerjeno pastjo merijo sile nekaj pikonewtonov, na primer pri razpiranju dvojne vijačnice DNA.

## Preveri se

? Majhno in veliko telo sta v toplotnem stiku in v ravnovesju. Kaj je pri obeh zagotovo enako?
- Notranja energija.
~ Večje telo ima praviloma več energije. Ravnovesje ne izenači energij.
- Entropija.
~ Entropija raste z velikostjo telesa. V ravnovesju je največja vsota, telesi nimata enakih.
+ Odvod entropije po energiji pri stalnih $V$ in $N$.
- Število mikrostanj.
~ Ω večjega telesa je praviloma neprimerno večja. Enak je relativni prirast Ω ob dodani energiji.
> $\left(\frac{\partial S}{\partial E}\right)_{V, N} = \frac{1}{T}$. Prav to izenačenje je definicija enake temperature.

? Sistem ima dva nivoja z razmikom $\varepsilon$ in degeneracijama $g_1 = 1$ ter $g_2$. Razvrsti primere od najmanjšega do največjega razmerja $N_2/N_1$.
1. $\varepsilon = 3k_BT$, $g_2 = 1$
2. $\varepsilon = 3k_BT$, $g_2 = 3$
3. $\varepsilon = k_BT$, $g_2 = 1$
4. $\varepsilon = k_BT$, $g_2 = 3$
> Razmerja so $0{,}05$; $0{,}15$; $0{,}37$ in $1{,}10$. Pri zadnjem je zgoraj več delcev, čeprav je temperatura pozitivna.

? Snov z dvema nedegeneriranima nivojema segrevamo, temperatura raste brez meje. Kaj se zgodi z zasedenostjo?
- Vsi delci preidejo na zgornji nivo.
~ To bi zahtevalo obrnjeno zasedenost, ki je s segrevanjem ne dosežemo.
+ Zasedenosti nivojev se bližata vsaka polovici.
- Delež zgoraj raste sorazmerno s temperaturo.
~ Delež je omejen. Pri visoki temperaturi raste vse počasneje.
- Nič, ker energiji nivojev nista odvisni od temperature.
~ Energiji sta res stalni, spreminja pa se Boltzmannov faktor.
> $\mathrm e^{-\varepsilon/(k_BT)} \to 1$, zato sta obe stanji enako verjetni.

? Graf (izmišljeni podatki) kaže logaritem števila kroglic v plasti v odvisnosti od višine. Na kateri višinski razliki se število zmanjša za faktor $\mathrm e$? Odgovori v mikrometrih.
:::risba graf
opis: Padajoča premica. Pri višini 0 je logaritem števila 5, pri 40 mikrometrih 4, pri 80 mikrometrih 3 in pri 120 mikrometrih 2.
x: 0 .. 130 | 20 | višina (μm)
y: 0 .. 6 | 1 | ln N
črta: 0; 5 -> 120; 2 | modra debelo
točka: 0; 5
točka: 40; 4
točka: 80; 3
točka: 120; 2
:::
= 40 μm | 2
~ 27,7 | To je razpolovna višina, 40 · ln 2. Vprašanje sprašuje po faktorju e.
~ 120 | Na 120 μm se logaritem zmanjša za 3, število torej za faktor e³.
~ 0,025 | To je velikost naklona. Iskana višina je njena obratna vrednost.
> Zmanjšanje za faktor $\mathrm e$ pomeni, da se $\ln N$ zmanjša za $1$. Ta višina je $k_BT/(m'g_0)$.

? Defekt v kristalu ima dve nedegenerirani stanji z razmikom $10{,}0\,\mathrm{meV}$. Razmerje zasedenosti $N_2/N_1$ je $0{,}10$ (izmišljena podatka). Kolikšna je temperatura? ($k_B = 8{,}617 \cdot 10^{-5}\,\mathrm{eV/K}$)
= 50,4 K | 0,5
~ 116 | Uporabil si desetiški logaritem. V eksponentu je osnova e, zato je ln 10 ≈ 2,30.
~ -50,4 | Izgubil si minus: ln 0,10 je negativen, v formuli pa je že en minus.
~ 1160 | Izpustil si logaritem in delil kar z 0,10.
> $T = \frac{\varepsilon}{k_B\ln(N_1/N_2)} = \frac{0{,}0100}{8{,}617 \cdot 10^{-5} \cdot 2{,}303} \approx 50{,}4\,\mathrm K$.

:::simboli
\Omega, \Omega_1, \Omega' | število mikrostanj | | –
\Omega_R | število mikrostanj rezervoarja | | –
\Omega_A, \Omega_B | števili mikrostanj teles A in B | | –
S, S_1, S_2, S_R | entropija | S = k_B\ln\Omega | J/K
\Delta S | sprememba entropije | \Delta S = \frac{\varepsilon}{T} | J/K
E, E_1, E_2 | energija telesa oziroma nivoja | | J
E_0 | skupna energija sistema in rezervoarja | | J
E_r | energija mikrostanja r | | J
E_R | energija rezervoarja | | J
E_J | energija rotacijskega nivoja | E_J = hcBJ(J + 1) | J
\Delta E | sprememba energije | | J
\varepsilon | razmik nivojev oziroma dodana energija | | J
T | temperatura | \frac{1}{T} = \left(\frac{\partial S}{\partial E}\right)_{V, N} | K
\Delta T | napaka temperature | | K
V | prostornina | | m^3
N | število delcev | | –
N_1, N_2, N_0, N_J | število delcev na nivoju | | –
n | število sistemov v zgornjem stanju; v Primeru 2 koncentracija; pri vodiku glavno kvantno število | | –
P_r | verjetnost mikrostanja r | P_r = \frac{\mathrm e^{-E_r/(k_BT)}}{Z} | –
P_2 | delež molekul v nivoju $J = 2$ | | –
Z | particijska funkcija | Z = \sum_r \mathrm e^{-E_r/(k_BT)} | –
r | oznaka mikrostanja; pri kroglicah polmer | | –
g, g_1, g_2, g_i | degeneracija nivoja | | –
C_R, C_V | toplotna kapaciteta | | J/K
k_B | Boltzmannova konstanta | | J/K
N_A | Avogadrova konstanta | N_A = \frac{R}{k_B} | mol^{-1}
R | splošna plinska konstanta | | J/(mol\,K)
h | Planckova konstanta | | J\,s
c | hitrost svetlobe | | m/s
\lambda | valovna dolžina | | m
z | višina | | m
v | hitrost molekule | | m/s
z_{1/2} | razpolovna višina | z_{1/2} = \frac{k_BT\ln 2}{m'g_0} | m
m' | presežna masa kroglice v vodi | m' = \frac{4\pi r^3}{3}\,\Delta\rho | kg
m | masa molekule | | kg
\Delta\rho | razlika gostot kroglice in vode | | kg/m^3
g_0 | težni pospešek | | m/s^2
B | rotacijska konstanta; v Nalogi 1 magnetno polje | | cm^{-1}
J | rotacijsko kvantno število | | –
\theta | rotacijska temperatura | \theta = \frac{hcB}{k_B} | K
\mu_B | Bohrov magneton | | J/T
x | delež spinov v zgornjem stanju; pri optični pasti odmik kroglice | x = \frac{n}{N} | –
U | potencialna energija kroglice v pasti | U = \frac{1}{2}\alpha x^2 | J
\alpha | togost optične pasti | \alpha = \frac{k_BT}{\langle x^2\rangle} | N/m
a | naklon premice | a = -\frac{m'g_0}{k_BT} | m^{-1}
q_A | število kvantov telesa A | | –
e | osnova naravnih logaritmov | | –
:::

<<RACUN
enako: 3+6+1 | 10
vrednost: 6.62607*10^(-34)*2.99792*10^8/(500*10^(-9))*10^19 | 3.973
vrednost: 3.973*10^(-19)/(1.380649*10^(-23)*300) | 95.92
vrednost: 95.92/ln(10) | 41.66
vrednost: 4*pi*0.2^3/3*200 | 6.702
vrednost: 1.380649*293.15/100 | 4.0474
vrednost: 4.0474*ln(2)/(6.702*9.80665)*1000 | 42.68
vrednost: 28.0134*1.66054/10 | 4.6517
vrednost: 4.0474*ln(2)/(4.6517*9.80665)*100 | 6.150
vrednost: 1.8910/0.695035 | 2.7207
vrednost: 5.4414/ln(3/0.41) | 2.734
vrednost: 5.4414/ln(1/0.41) | 6.103
vrednost: 2.734^2/5.4414*0.02/0.41 | 0.0670
vrednost: 5*(0.41/3)^3 | 0.01276
vrednost: 0.01276/(1+0.41+0.01276) | 0.00897
vrednost: 10.199/(8.61733*10^(-5)) | 118354
vrednost: 4*exp(-118354/5800)*10^9 | 5.494
vrednost: 4*exp(-118354/10000)*10^5 | 2.897
vrednost: 2.897*10^(-5)/(5.495*10^(-9)) | 5272
vrednost: 2*9.27401*2/1.380649/10 | 2.6869
vrednost: 1/(exp(2.6869)+1) | 0.06375
vrednost: 6*0.06375*3.7096 | 1.419
vrednost: -(0.06375*ln(0.06375)+0.93625*ln(0.93625)) | 0.2372
vrednost: 6*0.2372*1.380649/1 | 1.965
vrednost: 6*(1-2*0.06375)*3.7096/1000 | 0.01942
vrednost: (45*(ln(46)-ln(200))+15*(ln(76)-ln(122)))/4500 | -0.016274
vrednost: 6.702*9.80665/(1.6275*293.15)*10 | 1.3776
vrednost: 8.31446/1.378 | 6.034
vrednost: sqrt(46)/46 | 0.1474
vrednost: 3*exp(-1) | 1.1036
vrednost: 3*exp(-3) | 0.1494
enako: 17!/(8!*9!) | 24310
enako: 16!/(7!*9!) | 11440
vrednost: 0.01/(0.00008617*ln(10)) | 50.40
>>
