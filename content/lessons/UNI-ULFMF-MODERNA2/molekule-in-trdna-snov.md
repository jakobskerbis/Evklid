---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V dimniku toplarne merilnik ves čas meri ogljikov monoksid. Skozi dimne pline potuje infrardeča svetloba z valovno dolžino $4{,}67\,\mathrm{\mu m}$, gre skozi okence iz prozornega kristala in pade na drobec polprevodnika. Od njega vodijo signal bakrene žice.

Zakaj prav $4{,}67\,\mathrm{\mu m}$? Zakaj molekula dušika, ki je je v dimu mnogo več, te svetlobe ne prestreže? Zakaj jo okence prepusti, polprevodnik pa zazna? In zakaj detektorja ne naredijo kar iz bakra?

Vsa vprašanja imajo skupen odgovor: katere energije so dovoljene elektronom in jedrom, ko se atomi združijo v molekulo ali v kristal. V Primeru 4 bomo izbrali pravi detektor.

## Razlaga

### Jedra so počasna, elektroni hitri

Proton ima $1836$-krat večjo maso od elektrona, jedra ogljika in kisika še mnogo večjo. Elektroni se zato skoraj v hipu prilagodijo vsakemu položaju jeder.

**Definicija.** **Born-Oppenheimerjev približek:** pri vsaki razdalji $R$ najprej poiščemo energijo elektronov, kot da jedra mirujejo. Ko ji prištejemo odboj jeder, dobimo **potencialno krivuljo** $E(R)$. Po njej se nato gibljejo jedra.

Približek je dober, če so elektronski nivoji pri tisti razdalji dovolj narazen. Iz njega sledijo tri zelo različna merila energije, kjer je $M$ značilna masa jeder:

| gibanje | razmerje do elektronskega | red velikosti |
|---|---|---|
| elektroni | $1$ | $1$ do $10\,\mathrm{eV}$ |
| nihanje jeder | $\sqrt{m_e/M}$ | $0{,}02$ do $0{,}5\,\mathrm{eV}$ |
| vrtenje molekule | $m_e/M$ | $10^{-5}$ do $10^{-2}\,\mathrm{eV}$ |

### Prvi primer: dva protona in en elektron

Ion $\mathrm{H_2^+}$ je najpreprostejša molekula. Če sta protona daleč narazen, je elektron pri enem od njiju, v orbitali $1\mathrm s$. Imenujmo ju $\varphi_A$ in $\varphi_B$. Obe možnosti imata enako energijo, $-13{,}6\,\mathrm{eV}$.

Protona približajmo. Za približek vzamemo **linearno kombinacijo atomskih orbital** (LCAO). Jedri sta enaki, zato mora biti gostota elektrona na obeh straneh ista. Ostaneta dve možnosti:

$$\psi_\pm = \frac{\varphi_A \pm \varphi_B}{\sqrt{2(1 \pm S)}}$$

$S = \int\varphi_A\varphi_B\,\mathrm dV$ je **prekrivalni integral**: nič, če sta orbitali daleč, in $1$, če sovpadata. Energiji sta povprečji operatorja energije $\hat H$ v teh stanjih:

$$E_\pm = \frac{H_{AA} \pm H_{AB}}{1 \pm S}$$

Tu je $H_{AA} = \int\varphi_A\hat H\varphi_A\,\mathrm dV$, element $H_{AB} = \int\varphi_A\hat H\varphi_B\,\mathrm dV$ pa pove, kako močno sta možnosti povezani. Vse integrale je tu mogoče izračunati s formulami. Izid kaže slika; razdalja je merjena v Bohrovih polmerih, $1$ polmer je $52{,}9\,\mathrm{pm}$.

:::risba graf
opis: Energija molekulskega iona vodika glede na ločena proton in atom, v odvisnosti od razdalje med jedroma. Spodnja krivulja ima minimum −1,76 elektronvolta pri razdalji 2,5 Bohrovega polmera in se nato bliža nič. Zgornja krivulja je ves čas nad nič in z manjšanjem razdalje strmo raste.
x: 0 .. 8 | 1 | R/a₀
y: -3 .. 10 | 1 | energija (eV)
f: 27,2114*(1/x-((1-(1+x)*exp(-2*x))/x+exp(-x)*(1+x))/(1+exp(-x)*(1+x+x*x/3))) | modra debelo | 1,1 .. 8
f: 27,2114*(1/x-((1-(1+x)*exp(-2*x))/x-exp(-x)*(1+x))/(1-exp(-x)*(1+x+x*x/3))) | oranžna debelo | 1,95 .. 8
napis: 4,3; 3 | razvezna | sredina
napis: 3,6; -2,3 | vezna | sredina
podnapis: Vezno in razvezno stanje iona H₂⁺
:::

- Stanje $\psi_+$ je **vezno**: krivulja ima minimum pri $R \approx 132\,\mathrm{pm}$ z globino $1{,}76\,\mathrm{eV}$.
- Stanje $\psi_-$ je **razvezno**: energija je v tem približku pri vsaki razdalji nad energijo ločenih delcev. Na sredini med jedroma ima ničlo.

Meritev da $R = 105\,\mathrm{pm}$ in globino $2{,}79\,\mathrm{eV}$. Preprosti približek torej vez pravilno *napove*, prešibko in predolgo. Tako mora biti: povprečje energije v poskusnem stanju nikoli ni pod pravo energijo osnovnega stanja.

Kje je elektron? V veznem stanju je gostota na sredini med jedroma $2/(1 + S)$-krat tolikšna, kot če bi obe možnosti le povprečili, pri $S = 0{,}46$ torej za $37\,\%$ večja. Elektron privlači obe jedri hkrati.

:::premisli
Zgornja in spodnja krivulja iona $\mathrm{H_2^+}$ nista enako oddaljeni od energije ločenih delcev: razvezno stanje je dvignjeno bolj, kot je vezno znižano. Kaj to pomeni za dva helijeva atoma, ki imata skupaj štiri elektrone?
---
V vsako stanje gresta dva elektrona z nasprotnima spinoma. Dva zasedeta vezno, dva razvezno stanje. Ker je dvig večji od znižanja, je skupni učinek odboj. Zato helij pri običajnih pogojih ne tvori molekul s kovalentno vezjo. Ostane le zelo šibek van der Waalsov privlak, ki ga ta račun ne zajame.
:::

### Dva elektrona in več: katera molekula obstane

Molekulska stanja zasedamo kot atomska: od najnižjega navzgor, po dva elektrona v vsako. Pri $\mathrm{H_2}$ gresta oba v vezno stanje, zato morata imeti nasprotna spina. Vez je močnejša in krajša kot v ionu: za razcep na atoma je potrebnih $4{,}48\,\mathrm{eV}$, razdalja je $74\,\mathrm{pm}$.

**Definicija.** **Red vezi** je polovica razlike med številoma elektronov v veznih in razveznih stanjih:

$$p = \frac{N_{\mathrm v} - N_{\mathrm r}}{2}$$

Za $\mathrm{H_2^+}$ je $\frac{1}{2}$, za $\mathrm{H_2}$ $1$, za $\mathrm{He_2}$ $0$, za $\mathrm{N_2}$ $3$. Višji red praviloma pomeni krajšo in trdnejšo vez.

### Različne snovi, različne vezi

Pri različnih atomih se elektron v povprečju zadržuje bližje enemu. Skrajni primer je **ionska vez**. Izračunajmo jo za molekulo $\mathrm{NaCl}$. Natriju elektron odvzamemo za $5{,}14\,\mathrm{eV}$ (ionizacijska energija), klor ob sprejemu vrne $3{,}61\,\mathrm{eV}$ (elektronska afiniteta). Prenos torej stane $5{,}14 - 3{,}61 = 1{,}53\,\mathrm{eV}$. Energija privlaka med ionoma je $e_0^2/(4\pi\varepsilon_0)$, deljeno z razdaljo; prva količina je $1{,}44\,\mathrm{eV\,nm}$. Privlak pri izmerjeni razdalji $0{,}236\,\mathrm{nm}$ vrne $\frac{1{,}44\,\mathrm{eV\,nm}}{0{,}236\,\mathrm{nm}} = 6{,}10\,\mathrm{eV}$. Razlika je $4{,}57\,\mathrm{eV}$, izmerjeno je $4{,}25\,\mathrm{eV}$. Manjka predvsem odboj elektronskih oblakov.

V **kovinski vezi** si zunanje elektrone delijo vsi atomi kristala. Med nevtralnimi molekulami delujejo šibkejše sile: **vodikova vez**, pri kateri je vodik vezan na $\mathrm N$, $\mathrm O$ ali $\mathrm F$, in **van der Waalsov** privlak, ki deluje med vsemi.

| vez | zgled | energija (eV) |
|---|---|---|
| kovalentna | $\mathrm{N_2}$ | $9{,}80$ |
| kovalentna | diamant | $7{,}41$ |
| ionska | $\mathrm{NaCl}$, molekula | $4{,}25$ |
| kovinska | baker | $3{,}50$ |
| vodikova | led | $0{,}53$ |
| van der Waals | $\mathrm{Ar_2}$ | $0{,}012$ |

Prve štiri so energije za razstavitev na proste atome pri $298\,\mathrm K$, pri diamantu in bakru na en atom. Pri ledu je energija sublimacije na molekulo; na vsako prideta približno dve vodikovi vezi. Pri argonu je globina krivulje $E(R)$. Za primerjavo: $k_BT$ pri sobni temperaturi je $0{,}026\,\mathrm{eV}$. Zato je argon plin in baker trdna snov. Meje med vrstami niso ostre; v številnih snoveh se mešajo.

### Kako molekula niha in se vrti

Vrnimo se k jedrom na krivulji $E(R)$. Ob minimumu je krivulja približno parabola, zato molekula niha kot harmonski oscilator z nivoji $\hbar\omega\left(v + \frac{1}{2}\right)$, $v = 0, 1, 2, \dots$ Tu je $\omega = \sqrt{k/\mu}$, kjer je $k$ konstanta vezi in $\mu = \frac{m_1m_2}{m_1 + m_2}$ **reducirana masa**.

Molekula se hkrati vrti. Klasična energija vrtenja je $\frac{L^2}{2I}$ z **vztrajnostnim momentom** $I = \mu r^2$, kjer je $r$ razdalja med jedroma. V kvantni mehaniki ima kvadrat vrtilne količine vrednosti $\hbar^2J(J + 1)$, zato je

$$E_J = \frac{\hbar^2}{2I}\,J(J + 1) = hcB\,J(J + 1)$$

$$B = \frac{h}{8\pi^2cI}$$

$B$ je **rotacijska konstanta**, navajamo jo v $\mathrm{cm^{-1}}$, tako kot **valovno število** $\tilde\nu = 1/\lambda$. Nivo $J = 0, 1, 2, \dots$ ima $2J + 1$ stanj.

**Izbirna pravila** za dvoatomno molekulo v osnovnem elektronskem stanju, z vsemi elektroni v parih: pri absorpciji ali sevanju prek električnega dipola je $\Delta J = \pm1$ in pri nihajnih prehodih v harmonskem približku $\Delta v = \pm1$. Za čisto rotacijski spekter mora molekula *imeti* električni dipolni moment, za nihajnega se mora ta pri nihanju *spreminjati*. $\mathrm{N_2}$ in $\mathrm{O_2}$ sta simetrični: moment je pri vsaki razdalji nič. Zato dušik v dimniku svetlobe pri $4{,}67\,\mathrm{\mu m}$ praktično ne absorbira.

Čisto rotacijski prehodi $J \to J + 1$ dajo črte pri $\tilde\nu = 2B(J + 1)$, torej **enako razmaknjene za $2B$**. Pri nihajnem prehodu dobimo dve veji: **vejo R** ($J \to J + 1$) nad središčem $\tilde\nu_0$ in **vejo P** ($J \to J - 1$) pod njim. Med njima je vrzel, ker prehoda $\Delta J = 0$ ni.

:::risba graf
opis: Izračunani infrardeči spekter ogljikovega monoksida pri 300 kelvinih. Črte so razmaknjene za približno 4 recipročne centimetre. V sredini pri 2143 je vrzel. Leva veja P je najmočnejša okoli 2116, desna veja R okoli 2173; proti robovoma obe slabita.
x: 2060 .. 2220 | 40 | 1/cm
y: 0 .. 1,2 | 0,2 | jakost
črta: 2068,7; 0 -> 2068,7; 0,16 | modra debelo
črta: 2073,1; 0 -> 2073,1; 0,21 | modra debelo
črta: 2077,5; 0 -> 2077,5; 0,27 | modra debelo
črta: 2081,9; 0 -> 2081,9; 0,34 | modra debelo
črta: 2086,2; 0 -> 2086,2; 0,42 | modra debelo
črta: 2090,5; 0 -> 2090,5; 0,51 | modra debelo
črta: 2094,8; 0 -> 2094,8; 0,60 | modra debelo
črta: 2099,0; 0 -> 2099,0; 0,68 | modra debelo
črta: 2103,2; 0 -> 2103,2; 0,76 | modra debelo
črta: 2107,4; 0 -> 2107,4; 0,82 | modra debelo
črta: 2111,5; 0 -> 2111,5; 0,86 | modra debelo
črta: 2115,6; 0 -> 2115,6; 0,88 | modra debelo
črta: 2119,6; 0 -> 2119,6; 0,85 | modra debelo
črta: 2123,7; 0 -> 2123,7; 0,79 | modra debelo
črta: 2127,6; 0 -> 2127,6; 0,70 | modra debelo
črta: 2131,6; 0 -> 2131,6; 0,56 | modra debelo
črta: 2135,5; 0 -> 2135,5; 0,40 | modra debelo
črta: 2139,4; 0 -> 2139,4; 0,21 | modra debelo
črta: 2147,0; 0 -> 2147,0; 0,21 | modra debelo
črta: 2150,8; 0 -> 2150,8; 0,41 | modra debelo
črta: 2154,6; 0 -> 2154,6; 0,59 | modra debelo
črta: 2158,3; 0 -> 2158,3; 0,75 | modra debelo
črta: 2161,9; 0 -> 2161,9; 0,87 | modra debelo
črta: 2165,6; 0 -> 2165,6; 0,95 | modra debelo
črta: 2169,2; 0 -> 2169,2; 1,00 | modra debelo
črta: 2172,7; 0 -> 2172,7; 1,00 | modra debelo
črta: 2176,3; 0 -> 2176,3; 0,97 | modra debelo
črta: 2179,8; 0 -> 2179,8; 0,91 | modra debelo
črta: 2183,2; 0 -> 2183,2; 0,84 | modra debelo
črta: 2186,6; 0 -> 2186,6; 0,74 | modra debelo
črta: 2190,0; 0 -> 2190,0; 0,65 | modra debelo
črta: 2193,4; 0 -> 2193,4; 0,55 | modra debelo
črta: 2196,7; 0 -> 2196,7; 0,45 | modra debelo
črta: 2200,0; 0 -> 2200,0; 0,37 | modra debelo
črta: 2203,2; 0 -> 2203,2; 0,29 | modra debelo
črta: 2206,5; 0 -> 2206,5; 0,22 | modra debelo
črta: 2209,6; 0 -> 2209,6; 0,17 | modra debelo
črta: 2143,2; 0 -> 2143,2; 1 | siva črtkano
napis: 2143; 1,1 | vrzel | sredina
napis: 2090; 0,9 | veja P | sredina
napis: 2201; 0,9 | veja R | sredina
podnapis: Ogljikov monoksid pri 300 K, najmočnejša črta ima jakost 1
:::

Višine črt določata zasedenost nivojev in jakost prehoda. Število molekul v nivoju $J$ je sorazmerno z $(2J + 1)\,\mathrm e^{-E_J/(k_BT)}$. Najprej raste zaradi degeneracije, nato pada zaradi eksponentne funkcije. Oblika spektra je zato termometer: v vročih dimnih plinih so močnejše črte dlje od središča.

Razmiki v veji R se proti koncu manjšajo, v veji P večajo. V nihajno vzbujenem stanju je vez v povprečju malo daljša, zato je tam $B$ malo manjši.

### Od dveh atomov do kristala

Dva atoma: iz dveh enakih nivojev nastaneta dva različna. Kaj pa trije, štirje, deset?

Vzemimo verigo $N$ enakih atomov, vsak s po eno orbitalo. Elektron na atomu ima energijo $E_a$, s sosedoma ga povezuje element $\beta < 0$; prekrivanje $S$ in oddaljenejše atome zanemarimo. Za amplitude $c_1, \dots, c_N$ na atomih velja

$$E\,c_m = E_a\,c_m + \beta\,(c_{m-1} + c_{m+1})$$

Zunaj verige elektrona ni, zato je $c_0 = c_{N+1} = 0$. Reši jo $c_m = \sin m\theta$, saj je $\sin(m - 1)\theta + \sin(m + 1)\theta = 2\cos\theta\sin m\theta$. Pogoj na koncu zahteva $\theta = \frac{j\pi}{N + 1}$:

$$E_j = E_a + 2\beta\cos\frac{j\pi}{N + 1}$$

z $j = 1, \dots, N$.

V skici dodajaj atome, od dveh do šestdeset. Najprej napovej: ali razpon med najnižjim in najvišjim nivojem raste brez meje? Poglej, kam gre, in poišči razlog v formuli za $E_j$. Drugi del skice, elektrone, prihrani za naslednji razdelek.

:::skica atomi-v-verigo/pas
opis: Interaktivna skica. Učenec dodaja atome verigi od 2 do 60 in napove razpon nivojev. Ta je 2,00 enote pri dveh atomih, 2,83 pri treh, 3,24 pri štirih in 3,995 pri šestdesetih; pod mejo 4 ostane vedno. Nato izbere enake ali izmenične povezave (1,3 in 0,7 enote) in število elektronov na atom ter napove, ali je dolga veriga kovina ali izolator. Pri enakih povezavah in enem elektronu na atom je do praznega nivoja pri 60 atomih 0,10 enote in razmik gre z dolžino proti nič, to je kovina. Pri izmeničnih povezavah ostane reža 1,2 enote, to je izolator.
:::

:::risba skica
opis: Nivoji verige z 1, 2, 3, 4 in 8 atomi ter z zelo mnogo atomi. Dva atoma imata nivoja razmaknjena za 2 enoti, trije za 2,8, štirje za 3,2, osem za 3,8 enote med najnižjim in najvišjim. Pri zelo mnogo atomih je na sliki zapolnjen pas s širino 4 enote.
območje: 0; -2,9 .. 7; 2,5
enota: 44
črta: 0,55; 0,00 -> 1,25; 0,00 | modra debelo
napis: 0,90; -2,5 | 1 | sredina
črta: 1,60; -1,00 -> 2,30; -1,00 | modra debelo
črta: 1,60; 1,00 -> 2,30; 1,00 | oranžna debelo
napis: 1,95; -2,5 | 2 | sredina
črta: 2,65; -1,41 -> 3,35; -1,41 | modra debelo
črta: 2,65; -0,00 -> 3,35; -0,00 | modra debelo
črta: 2,65; 1,41 -> 3,35; 1,41 | oranžna debelo
napis: 3,00; -2,5 | 3 | sredina
črta: 3,70; -1,62 -> 4,40; -1,62 | modra debelo
črta: 3,70; -0,62 -> 4,40; -0,62 | modra debelo
črta: 3,70; 0,62 -> 4,40; 0,62 | oranžna debelo
črta: 3,70; 1,62 -> 4,40; 1,62 | oranžna debelo
napis: 4,05; -2,5 | 4 | sredina
črta: 4,75; -1,88 -> 5,45; -1,88 | modra debelo
črta: 4,75; -1,53 -> 5,45; -1,53 | modra debelo
črta: 4,75; -1,00 -> 5,45; -1,00 | modra debelo
črta: 4,75; -0,35 -> 5,45; -0,35 | modra debelo
črta: 4,75; 0,35 -> 5,45; 0,35 | oranžna debelo
črta: 4,75; 1,00 -> 5,45; 1,00 | oranžna debelo
črta: 4,75; 1,53 -> 5,45; 1,53 | oranžna debelo
črta: 4,75; 1,88 -> 5,45; 1,88 | oranžna debelo
napis: 5,10; -2,5 | 8 | sredina
pravokotnik: 5,9; -2 .. 6,8; 2 | siva polno
napis: 6,35; -2,5 | 10²⁰ | sredina
puščica: 0,25; -1,9 -> 0,25; 1,9 | | desno | siva
napis: 0,9; 2,2 | energija | sredina
podnapis: Število atomov v verigi; enota energije je velikost povezave β
:::

Dve ugotovitvi bosta pomembni ves čas:

1. **Nivojev je toliko, kot je bilo orbital.** Iz $N$ orbital nastane $N$ stanj, vanje gre $2N$ elektronov.
2. **Širina ostane končna.** Ne preseže $4\lvert\beta\rvert$, čeprav je atomov $10^{20}$. Razmiki med nivoji postanejo zato neizmerljivo majhni. Tak gost niz nivojev je **energijski pas**.

Vsak atomski nivo da svoj pas. Kjer se pasova ne prekrivata, je med njima **energijska reža** $E_g$: območje brez dovoljenih stanj. Notranje orbitale se s sosednjimi skoraj ne prekrivajo, zato so njihovi pasovi zelo ozki.

:::premisli
Natrij ima zunaj zapolnjenih lupin en elektron na atom. Kristal ima $N$ atomov. Kolikšen del pasu, ki nastane iz orbital $3\mathrm s$, je zaseden in zakaj je to pomembno za prevajanje?
---
Pas ima $N$ stanj in prostor za $2N$ elektronov, elektronov je $N$: napolnjen je do polovice. Tik nad najvišjim zasedenim nivojem so prazni nivoji. Že majhno električno polje lahko elektrone premakne vanje in steče tok. Natrij je zato kovina.
:::

### Kovina, polprevodnik, izolator

Električno polje elektronu lahko poveča hitrost le, če je tik nad njim prazno stanje. **Popolnoma zaseden pas toka ne vodi**: na vsako stanje z neko hitrostjo pride zasedeno stanje z nasprotno, prostih stanj, v katera bi polje elektrone premaknilo, pa ni.

- **Kovina:** najvišji zasedeni pas je zaseden le delno, ali pa se zaseden pas prekriva s praznim. Tako je pri magneziju: elektrona na atom je dovolj, da bi zapolnila pas $3\mathrm s$, a se ta prekriva s pasom $3\mathrm p$.
- **Polprevodnik in izolator:** pri absolutni ničli je najvišji zasedeni, **valenčni pas**, poln, naslednji, **prevodni pas**, prazen. Loči ju reža.

Vrni se k skici in napolni nivoje. Veriga z enim elektronom na atom ima pas zaseden natanko do polovice. Je kovina ali izolator? Odgovori najprej za enake povezave, nato za izmenične. Kaj se spremeni pri $\frac{1}{2}$ elektrona na atom?

Pri enakih povezavah je razmik do praznega nivoja pri dolgi verigi približno obratno sorazmeren z njeno dolžino in gre proti nič: v tem modelu je to kovina. Če sta povezavi izmenično $\beta_1$ in $\beta_2$, se pas razcepi na dva, med njima je reža $2\lvert\beta_1 - \beta_2\rvert$. En elektron na atom zapolni ravno spodnjega in dolga veriga je izolator. Pri $\frac{1}{2}$ elektrona na atom je spodnji pas zaseden le do polovice, zato je kovina tudi izmenična veriga. Model zanemari odboj med elektroni in premike atomov; v pravi verigi lahko eno ali drugo odpre režo tudi pri na videz kovinski zasedenosti.

| snov | $E_g$ (eV) | meja svetlobe |
|---|---|---|
| $\mathrm{InSb}$ | $0{,}17$ | $7{,}3\,\mathrm{\mu m}$ |
| $\mathrm{Ge}$ | $0{,}66$ | $1{,}9\,\mathrm{\mu m}$ |
| $\mathrm{Si}$ | $1{,}12$ | $1{,}1\,\mathrm{\mu m}$ |
| $\mathrm{GaAs}$ | $1{,}42$ | $0{,}87\,\mathrm{\mu m}$ |
| diamant | $5{,}5$ | $0{,}23\,\mathrm{\mu m}$ |

Vrednosti so za sobno temperaturo. Foton lahko elektron dvigne čez režo le, če je $hc/\lambda \ge E_g$. Tretji stolpec je največja taka valovna dolžina. Safir ima režo, večjo od $4\,\mathrm{eV}$, fotoni vidne svetlobe pa imajo največ približno $3{,}2\,\mathrm{eV}$. Čist kristal jo zato prepusti, silicij pa jo absorbira. Fotoni pri $4{,}67\,\mathrm{\mu m}$ so za tako režo še mnogo prešibki. (Dovolj dolge valove lahko snov absorbira tudi z nihanjem atomov v kristalu, zato okenca niso prozorna pri poljubno veliki valovni dolžini.)

Razlika med polprevodnikom in izolatorjem je v velikosti reže in ni ostra. Pri podobni zgradbi diamant velja za izolator, silicij za polprevodnik.

### Elektroni v kovini: koliko stanj in do kod

Model **prostih elektronov** odboj med elektroni in polje ionov zanemari. Elektroni so v škatli s prostornino $V = l^3$. Merilo za lastna stanja je valovni vektor $\vec k$ z energijo $E = \frac{\hbar^2k^2}{2m_e}$. Ob periodičnih robnih pogojih so njegove komponente mnogokratniki $\frac{2\pi}{l}$, zato v prostoru vektorjev $\vec k$ vsaki dovoljeni vrednosti pripada prostornina $\frac{(2\pi)^3}{V}$.

**Izrek.** Pri $T = 0$ $N_e$ prostih elektronov v prostornini $V$ zasede vsa stanja do **Fermijeve energije**

$$E_F = \frac{\hbar^2}{2m_e}\left(3\pi^2n\right)^{2/3}$$

kjer je $n = N_e/V$. **Gostota stanj** (število stanj na enoto energije) je

$$g(E) = \frac{V}{2\pi^2}\left(\frac{2m_e}{\hbar^2}\right)^{3/2}\sqrt E$$

**Izpeljava.** V krogli s polmerom $k$ je, s faktorjem $2$ za spin,

$$N(k) = 2\cdot\frac{4\pi k^3}{3}\cdot\frac{V}{(2\pi)^3} = \frac{Vk^3}{3\pi^2}$$

stanj. Enačba $N(k_F) = N_e$ da $k_F = (3\pi^2n)^{1/3}$ in s tem $E_F$. Z energijo izraženo je $N(E) = \frac{V}{3\pi^2}\left(\frac{2m_eE}{\hbar^2}\right)^{3/2}$; odvod po $E$ je $g(E)$. $\blacksquare$

Zaradi Paulijevega načela imajo elektroni v kovini tudi pri absolutni ničli veliko energijo. V bakru je $E_F \approx 7\,\mathrm{eV}$, kar je skoraj tristokrat več od $k_BT$ pri sobni temperaturi. Segrevanje zato vpliva le na elektrone z energijo blizu Fermijeve: drugi v dosegu $k_BT$ nimajo praznih stanj. Verjetnost, da je stanje z energijo $E$ zasedeno, je **Fermi-Diracova porazdelitev**

$$f(E) = \frac{1}{\mathrm e^{(E - E_F)/(k_BT)} + 1}$$

(natančno stoji namesto $E_F$ kemijski potencial, ki je v kovini pri običajnih temperaturah skoraj enak). Izpelje jo statistična fizika. V aplikaciji premikaj temperaturo in opazuj, kateri del elektronov se sploh zgane.

:::risba graf
opis: Zasedena stanja v bakru v odvisnosti od energije pri temperaturi {T} kelvinov. Krivulja raste kot koren iz energije in pri 7,04 elektronvolta strmo pade na nič. Pri 300 kelvinih je rob skoraj navpičen, pri 3000 je zaobljen v pasu približno enega elektronvolta. Črtkano je gostota vseh stanj.
x: 0 .. 10 | 1 | energija (eV)
y: 0 .. 3,5 | 0,5 | stanja (rel. enote)
drsnik: T | 300 .. 3000 | 300 | 300 | temperatura v kelvinih
f: sqrt(x) | siva črtkano
f: sqrt(x)/(exp((x-7,04)/(0,00008617*T))+1) | modra debelo
napis: 6,9; 3,1 | E_F | sredina
podnapis: Zasedena stanja v bakru pri {T} K
:::

**Upor kovine** zato z segrevanjem *raste*: število prevodnih elektronov se skoraj ne spremeni, pogosteje pa se sipajo na nihanju kristala. Baker ima pri $120\,\mathrm{^\circ C}$ približno $39\,\%$ večji upor kot pri $20\,\mathrm{^\circ C}$.

### Elektroni v polprevodniku

V čistem polprevodniku toplota nekaj elektronov dvigne čez režo. V valenčnem pasu za njimi ostanejo prazna stanja, **vrzeli**, ki se obnašajo kot nosilci s pozitivnim nabojem. Elektronov in vrzeli je enako: $n = p = n_i$. Pri reži, mnogo večji od $k_BT$, je

$$n_i = C\,T^{3/2}\,\mathrm e^{-E_g/(2k_BT)}$$

Konstanta $C$ je odvisna od snovi. V eksponentu je *polovica* reže, ker vsak prehod ustvari dva nosilca in velja $np = n_i^2$. V siliciju je pri $300\,\mathrm K$ $n_i \approx 1{,}0 \cdot 10^{16}\,\mathrm{m^{-3}}$, atomov pa $5 \cdot 10^{28}\,\mathrm{m^{-3}}$.

**Prevodnost** sestavljata oba nosilca, z **gibljivostma** $\mu_n$ in $\mu_p$ (hitrost na enoto polja):

$$\sigma = e_0\,(n\mu_n + p\mu_p)$$

Z naraščajočo temperaturo se gibljivost zmanjša, a $n_i$ raste mnogo hitreje. Upor čistega polprevodnika zato *pada*.

**Dopiranje.** V silicij vgradimo malo atomov s petimi zunanjimi elektroni, na primer fosfor. Štirje sodelujejo v vezeh, peti je vezan le šibko (približno $0{,}045\,\mathrm{eV}$) in je pri sobni temperaturi pretežno prost. Tak atom je **donor**, polprevodnik je **tipa n**. Atom s tremi zunanjimi elektroni, denimo bor, je **akceptor** in ustvari vrzel (**tip p**). Zveza $np = n_i^2$ v ravnovesju še velja, dokler koncentracija primesi ni zelo velika. Pri $N_D \gg n_i$ je zato $n \approx N_D$, $p \approx n_i^2/N_D$.

Sestavljena tipa p in n dasta diodo. Ta, kristalne strukture, uklon rentgenskih žarkov, nihanje kristala in natančna oblika pasov so v posebnih lekcijah, enako kvantni plini.

## Rešeni primeri

V primerih so $h = 6{,}62607 \cdot 10^{-34}\,\mathrm{J\,s}$, $\hbar = 1{,}05457 \cdot 10^{-34}\,\mathrm{J\,s}$, $m_e = 9{,}10938 \cdot 10^{-31}\,\mathrm{kg}$, $e_0 = 1{,}60218 \cdot 10^{-19}\,\mathrm C$, $k_B = 8{,}61733 \cdot 10^{-5}\,\mathrm{eV/K}$, $hc = 1239{,}84\,\mathrm{eV\,nm}$.

### Primer 1 (lažji): dolžina vezi iz radijskega signala

Najnižja rotacijska črta molekule $\mathrm{^{12}C^{16}O}$, $J = 0 \to 1$, je pri $115{,}271\,\mathrm{GHz}$. Izračunaj razdaljo med jedroma in napovej naslednjo črto. Reducirana masa je $1{,}13850 \cdot 10^{-26}\,\mathrm{kg}$.

**Podatki:** $\nu = 1{,}15271 \cdot 10^{11}\,\mathrm{s^{-1}}$, $\mu = 1{,}13850 \cdot 10^{-26}\,\mathrm{kg}$
**Iščemo:** $r$, $\nu'$

:::formula
$h\nu = \dfrac{\hbar^2}{I}(J + 1)$, $\quad I = \mu r^2$
:::

**Rešitev:**

1. Pri $J = 0$ je $h\nu = \frac{\hbar^2}{I}$, zato je $I = \dfrac{h}{4\pi^2\nu} = \dfrac{6{,}62607 \cdot 10^{-34}}{4\pi^2 \cdot 1{,}15271 \cdot 10^{11}} \approx 1{,}4560 \cdot 10^{-46}$ (v $\mathrm{kg\,m^2}$).
2. $r^2 = \dfrac{I}{\mu} \approx 1{,}2789 \cdot 10^{-20}$ (v $\mathrm{m^2}$), koren je $1{,}131 \cdot 10^{-10}\,\mathrm m$.
3. Črte so sorazmerne z $J + 1$, naslednja je pri $2 \cdot 115{,}271 = 230{,}54$ (v $\mathrm{GHz}$).
4. Odgovor: $r \approx 113{,}1\,\mathrm{pm}$, naslednja črta je pri $230{,}5\,\mathrm{GHz}$. Izmerjena razdalja v minimumu krivulje je $112{,}8\,\mathrm{pm}$; naša je malo večja, ker molekula tudi v najnižjem stanju niha.

### Primer 2: elektroni v bakreni žici

Baker ima gostoto $8960\,\mathrm{kg/m^3}$, molsko maso $63{,}546\,\mathrm{g/mol}$ in en prevodni elektron na atom. (a) Izračunaj $n$, $E_F$ in hitrost elektronov pri tej energiji. (b) S kolikšno povprečno hitrostjo se elektroni premikajo pri gostoti toka $1{,}0\,\mathrm{A/mm^2}$?

**Podatki:** $\varrho = 8960\,\mathrm{kg/m^3}$, $M = 0{,}063546\,\mathrm{kg/mol}$, $N_A = 6{,}02214 \cdot 10^{23}\,\mathrm{mol^{-1}}$, $j_e = 1{,}0 \cdot 10^6\,\mathrm{A/m^2}$
**Iščemo:** $n$, $E_F$, $v_F$, $v_d$

:::formula
$n = \dfrac{\varrho N_A}{M}$, $\quad E_F = \dfrac{\hbar^2}{2m_e}(3\pi^2n)^{2/3}$, $\quad j_e = ne_0v_d$
:::

**Rešitev:**

1. (a) $n = \dfrac{8960 \cdot 6{,}02214 \cdot 10^{23}}{0{,}063546} \approx 8{,}491 \cdot 10^{28}$ (v $\mathrm{m^{-3}}$).
2. $k_F = (3\pi^2 \cdot 8{,}491 \cdot 10^{28})^{1/3} \approx 1{,}3598 \cdot 10^{10}$ (v $\mathrm{m^{-1}}$).
3. $\hbar k_F \approx 1{,}4340 \cdot 10^{-24}\,\mathrm{kg\,m/s}$, zato je $E_F = \dfrac{(1{,}4340 \cdot 10^{-24})^2}{2 \cdot 9{,}10938 \cdot 10^{-31}} \approx 1{,}129 \cdot 10^{-18}$ (v joulih), torej $7{,}04\,\mathrm{eV}$.
4. $v_F = \hbar k_F/m_e \approx 1{,}57 \cdot 10^6$ (v $\mathrm{m/s}$).
5. (b) $v_d = \dfrac{1{,}0 \cdot 10^6}{8{,}491 \cdot 10^{28} \cdot 1{,}60218 \cdot 10^{-19}} \approx 7{,}35 \cdot 10^{-5}$ (v $\mathrm{m/s}$).
6. Odgovor: $n = 8{,}49 \cdot 10^{28}\,\mathrm{m^{-3}}$, $E_F = 7{,}04\,\mathrm{eV}$, $v_F = 1{,}57 \cdot 10^6\,\mathrm{m/s}$, premikanje s tokom pa je le $0{,}07\,\mathrm{mm/s}$. Tok je drobna nesomernost v hitrem gibanju na vse strani.

### Primer 3 (izpitna raven): zakaj čip ne mara vročine

Ploščica čistega silicija ima pri $300\,\mathrm K$ $n_i = 1{,}0 \cdot 10^{16}\,\mathrm{m^{-3}}$. Druga je dopirana s fosforjem, $N_D = 1{,}0 \cdot 10^{21}\,\mathrm{m^{-3}}$. Reža je $1{,}12\,\mathrm{eV}$, gibljivosti sta $\mu_n = 0{,}14$ in $\mu_p = 0{,}045\,\mathrm{m^2/(V\,s)}$. Spreminjanje reže s temperaturo zanemari. (a) Izračunaj specifična upora obeh pri $300\,\mathrm K$. (b) Kolikokrat se poveča $n_i$ med $20$ in $120\,\mathrm{^\circ C}$? (c) Pri kateri temperaturi $n_i$ doseže $N_D$? Kaj to pomeni za čip?

**Podatki:** $n_i$, $N_D$, $E_g$, $\mu_n$, $\mu_p$ v besedilu; vse primesi so ionizirane
**Iščemo:** $\varrho_e$ za obe ploščici, razmerje $n_i$, $T$

:::formula
$\dfrac{1}{\varrho_e} = e_0(n\mu_n + p\mu_p)$, $\quad \dfrac{n_i(T)}{n_i(T_0)} = \left(\dfrac{T}{T_0}\right)^{3/2}\mathrm e^{-\frac{E_g}{2k_B}\left(\frac{1}{T} - \frac{1}{T_0}\right)}$
:::

**Rešitev:**

1. (a) Čisti: $\sigma = 1{,}60218 \cdot 10^{-19} \cdot 10^{16} \cdot 0{,}185 \approx 2{,}96 \cdot 10^{-4}$ (v $\mathrm{S/m}$), torej je $\varrho_e \approx 3{,}4 \cdot 10^3\,\mathrm{\Omega\,m}$.
2. Dopirani: $n \approx 10^{21}\,\mathrm{m^{-3}}$, $p \approx 10^{32}/10^{21} = 10^{11}\,\mathrm{m^{-3}}$ je zanemarljiv. $\sigma = 1{,}60218 \cdot 10^{-19} \cdot 10^{21} \cdot 0{,}14 \approx 22{,}4$ (v $\mathrm{S/m}$) in $\varrho_e \approx 0{,}045\,\mathrm{\Omega\,m}$.
3. (b) $\dfrac{E_g}{2k_B} = \dfrac{0{,}56}{8{,}61733 \cdot 10^{-5}} \approx 6498{,}5\,\mathrm K$. Eksponent je $6498{,}5 \cdot \left(\frac{1}{293{,}15} - \frac{1}{393{,}15}\right) \approx 5{,}639$, zato je razmerje $\left(\frac{393{,}15}{293{,}15}\right)^{3/2} \cdot \mathrm e^{5{,}639} \approx 1{,}553 \cdot 281 \approx 436$.
4. (c) Potrebujemo razmerje $10^5$ glede na $300\,\mathrm K$. Enačbo logaritmiramo in rešujemo z zaporednimi približki:
   $$\frac{1}{T} = \frac{1}{300} - \frac{\ln10^5 - \frac{3}{2}\ln(T/300)}{6498{,}5}$$
   Začnemo s $T = 300$ v logaritmu in dobimo $640$, nato $576$, $584$, $583$, $583$ (v $\mathrm K$).
5. Odgovor: fosfor na vsakih $50$ milijonov atomov silicija upor zmanjša $75\,000$-krat. Med $20$ in $120\,\mathrm{^\circ C}$ se $n_i$ poveča približno $440$-krat. Pri okoli $580\,\mathrm K$ ($310\,\mathrm{^\circ C}$) je toplotnih nosilcev toliko kot primesi in razlika med tipoma n in p se izgublja. Delovanje čipa se poslabša že precej prej. Reža se v resnici s temperaturo malo oži, zato je ocena nekoliko previsoka.

### Primer 4 – zdaj ti: detektor za dimnik

Nihajni prehod $\mathrm{CO}$ je pri $\tilde\nu_0 = 2143\,\mathrm{cm^{-1}}$. Na voljo so fotodiode iz $\mathrm{Si}$ ($1{,}12\,\mathrm{eV}$), $\mathrm{Ge}$ ($0{,}66\,\mathrm{eV}$) in $\mathrm{InSb}$ ($0{,}17\,\mathrm{eV}$ pri $300\,\mathrm K$, $0{,}23\,\mathrm{eV}$ pri $77\,\mathrm K$). Katera svetlobo zazna? Zakaj jo hladijo s tekočim dušikom?

**Podatki:** $\tilde\nu_0 = 2143\,\mathrm{cm^{-1}}$, reže v besedilu, $1\,\mathrm{eV} \leftrightarrow 8065{,}5\,\mathrm{cm^{-1}}$
**Iščemo:** energija fotona, ustrezna snov, vpliv hlajenja

:::formula
$E_{\mathrm f} = hc\tilde\nu_0 \ge E_g$, $\quad n_i \propto T^{3/2}\,\mathrm e^{-E_g/(2k_BT)}$
:::

**Rešitev:**

1. $E_{\mathrm f} = \dfrac{2143}{8065{,}5} \approx 0{,}266$ (v $\mathrm{eV}$), valovna dolžina je $\frac{10^4}{2143} \approx 4{,}67$ (v $\mathrm{\mu m}$).
2. Za silicij in germanij je foton prešibak: skoznju svetloba potuje, ne da bi ustvarila pare elektronov in vrzeli.
3. Naprej sam: preveri $\mathrm{InSb}$ pri obeh temperaturah in primerjaj $n_i$.

:::premisli
Detektor iz $\mathrm{InSb}$ ima režo $0{,}17\,\mathrm{eV}$ pri $300\,\mathrm K$ in $0{,}23\,\mathrm{eV}$ pri $77\,\mathrm K$. Ali zazna fotone z $0{,}266\,\mathrm{eV}$ pri obeh temperaturah? Zakaj ga kljub temu hladijo? Pri oceni vzemi, da je $n_i$ sorazmeren s $T^{3/2}\,\mathrm e^{-E_g/(2k_BT)}$.
---
Pri obeh temperaturah je foton močnejši od reže, zato ga zazna. Eksponent $E_g/(2k_BT)$ je pri $300\,\mathrm K$ približno $3{,}3$, pri $77\,\mathrm K$ pa $17{,}3$. Razmerje koncentracij je $(300/77)^{3/2} \cdot \mathrm e^{17{,}3 - 3{,}3} \approx 10^7$. Pri sobni temperaturi je toplotnih nosilcev toliko, da peščica, ki jo ustvari svetloba, izgine v šumu. Bakra v detektorju ne uporabijo, ker reže nima: prevodnih elektronov je že brez svetlobe ogromno.
:::

## Pogoste napake

- **»Razvezno stanje pomeni, da vezi ni.«** Vezi ni, če razvezna stanja izničijo vezna. V $\mathrm{N_2}$ in $\mathrm{O_2}$ sta zasedeni obe vrsti, veznih elektronov pa je več.
- **»Kristalni pas je en zelo širok nivo.«** Pas je $N$ gosto razporejenih stanj z omejenim prostorom, $2N$ elektronov. Prav ta meja odloča, ali je poln.
- **»Kovina s segrevanjem bolje prevaja, ker elektroni dobijo energijo.«** Število prevodnih elektronov se skoraj ne spremeni, trki so pogostejši. Upor raste. V čistem polprevodniku pada zaradi *števila* nosilcev.
- **Eksponent brez polovice.** Za $n_i$ je v eksponentu $E_g/(2k_BT)$. Brez dvojke bi Primer 3 dal $280$-krat prevelik porast.
- **»Tip n je negativno nabit.«** Dodamo nevtralne atome. Na vsak prost elektron pride pozitiven ion primesi, kristal ostane nevtralen.

## Povzetek

- **Born-Oppenheimer:** jedra se gibljejo po krivulji $E(R)$, ki jo ustvarijo elektroni.
- **LCAO:** iz dveh orbital nastaneta vezno in razvezno stanje:

$$E_\pm = \frac{H_{AA} \pm H_{AB}}{1 \pm S}$$

- **Vrtenje:** $E_J = hcBJ(J + 1)$, rotacijske črte so razmaknjene za $2B$; iz $B$ dobimo dolžino vezi.
- **Pas** nastane iz $N$ orbital, ima $N$ stanj in sprejme $2N$ elektronov.
- **Kovina** ima delno zaseden pas, **polprevodnik** in **izolator** poln valenčni pas in režo $E_g$.
- **Fermijeva energija** prostih elektronov:

$$E_F = \frac{\hbar^2}{2m_e}(3\pi^2n)^{2/3}$$

- **Gostota stanj** raste kot $\sqrt E$.
- **Čisti polprevodnik:** $n_i \propto T^{3/2}\,\mathrm e^{-E_g/(2k_BT)}$, upor s temperaturo pada.
- **Dopiranje:** donorji dajo elektrone (tip n), akceptorji vrzeli (tip p); $np = n_i^2$.

## Za izpit

Znati moraš povedati:

- Born-Oppenheimerjev približek in tri merila energije;
- izpeljavo energij veznega in razveznega stanja ter razlago, zakaj se dva helijeva atoma ne vežeta kovalentno;
- vrste vezi z značilno energijo in oceno ionske vezi;
- rotacijske nivoje, izbirna pravila, veji P in R ter pot do dolžine vezi;
- nastanek pasu iz $N$ orbital in razlago kovine, polprevodnika in izolatorja;
- izpeljavo $g(E)$ in $E_F$;
- odvisnost $n_i$ od temperature in učinek dopiranja.

### Naloga 1

V sežigalnici odpadkov spremljajo vodikov klorid. Štiri črte ob središču infrardečega traku $\mathrm{H^{35}Cl}$ so pri $2843{,}68$; $2865{,}16$; $2906{,}30$ in $2925{,}94\,\mathrm{cm^{-1}}$ (izračunane iz konstant NIST). (a) Pripiši jim prehode. (b) Določi rotacijski konstanti $B_0$ in $B_1$ v stanjih $v = 0$ in $v = 1$ ter središče traku. (c) Izračunaj dolžini vezi v obeh stanjih; $\mu = 1{,}62665 \cdot 10^{-27}\,\mathrm{kg}$. (d) Kateri nivo $J$ je pri $300\,\mathrm K$ najbolj zaseden? $k_BT/(hc) = 208{,}5\,\mathrm{cm^{-1}}$.

**Rešitev:**

1. (a) Največja vrzel, $41{,}14\,\mathrm{cm^{-1}}$, je med drugo in tretjo. Pod njo je veja P: $\mathrm P(2)$ pri $2843{,}68$ in $\mathrm P(1)$ pri $2865{,}16$. Nad njo je veja R: $\mathrm R(0)$ pri $2906{,}30$ in $\mathrm R(1)$ pri $2925{,}94$. V oklepaju je začetni $J$.
2. (b) $\mathrm R(0)$ in $\mathrm P(2)$ se končata v istem nivoju $J = 1$. Razlika je razlika začetnih nivojev, $6B_0$:
   $$B_0 = \frac{2906{,}30 - 2843{,}68}{6} \approx 10{,}44\,\mathrm{cm^{-1}}$$
3. $\mathrm R(1)$ in $\mathrm P(1)$ se začneta v istem nivoju $J = 1$, končata pa pri $J = 2$ in $J = 0$. Razlika je razlika končnih nivojev, $6B_1$:
   $$B_1 = \frac{2925{,}94 - 2865{,}16}{6} \approx 10{,}13\,\mathrm{cm^{-1}}$$
4. Središče je namišljen prehod med nivojema $J = 0$. $\mathrm R(0)$ se konča pri $J = 1$, torej $2B_1$ višje: $\tilde\nu_0 = \mathrm R(0) - 2B_1 = 2906{,}30 - 20{,}26 = 2886{,}04$ (v $\mathrm{cm^{-1}}$).
5. (c) $r = \sqrt{\dfrac{h}{8\pi^2cB\mu}}$. Za $B_0 = 1043{,}7\,\mathrm{m^{-1}}$ dobimo $128{,}4\,\mathrm{pm}$, za $B_1 = 1013\,\mathrm{m^{-1}}$ pa $130{,}3\,\mathrm{pm}$.
6. (d) Maksimum $(2J + 1)\,\mathrm e^{-hcBJ(J+1)/(k_BT)}$ je kot zvezna funkcija pri $J = \sqrt{\dfrac{k_BT}{2hcB}} - \dfrac{1}{2} = \sqrt{\dfrac{208{,}5}{20{,}88}} - 0{,}5 \approx 2{,}66$. Preverimo $J = 2$ in $J = 3$: vrednosti sta $3{,}70$ in $3{,}84$.
7. Odgovor: črte so $\mathrm P(2)$, $\mathrm P(1)$, $\mathrm R(0)$, $\mathrm R(1)$; $B_0 = 10{,}44$, $B_1 = 10{,}13$, središče $2886{,}0\,\mathrm{cm^{-1}}$; vez je dolga $128{,}4$ in $130{,}3\,\mathrm{pm}$; najbolj zaseden je $J = 3$. Izotop $\mathrm{^{37}Cl}$ ima svoj niz črt, za približno $2\,\mathrm{cm^{-1}}$ nižje.

### Naloga 2

(a) Izpelji gostoto stanj prostih elektronov in pokaži, da je povprečna energija elektrona pri $T = 0$ enaka $\frac{3}{5}E_F$. (b) Izračunaj $E_F$ za aluminij: gostota $2699\,\mathrm{kg/m^3}$, molska masa $26{,}982\,\mathrm{g/mol}$, trije prevodni elektroni na atom. (c) Pokaži, da je $g(E_F) = \frac{3N_e}{2E_F}$, in oceni, kolikšen delež elektronov je v pasu širine $k_BT$ ob Fermijevi energiji pri $300\,\mathrm K$. (d) Zakaj elektroni k toplotni kapaciteti aluminija pri sobni temperaturi prispevajo malo, čeprav jih je trikrat več kot atomov?

**Rešitev:**

1. (a) Stanj z valovnim vektorjem do $k$ je $N(k) = \frac{Vk^3}{3\pi^2}$. Z $k = \sqrt{2m_eE}/\hbar$ je $N(E) = \frac{V}{3\pi^2}\left(\frac{2m_eE}{\hbar^2}\right)^{3/2}$ in $g(E) = \frac{\mathrm dN}{\mathrm dE} = \frac{V}{2\pi^2}\left(\frac{2m_e}{\hbar^2}\right)^{3/2}\sqrt E$.
2. Povprečje:
   $$\langle E\rangle = \frac{\int_0^{E_F}E\sqrt E\,\mathrm dE}{\int_0^{E_F}\sqrt E\,\mathrm dE} = \frac{\frac{2}{5}E_F^{5/2}}{\frac{2}{3}E_F^{3/2}} = \frac{3}{5}E_F$$
3. (b) $n = \dfrac{3 \cdot 2699 \cdot 6{,}02214 \cdot 10^{23}}{0{,}026982} \approx 1{,}807 \cdot 10^{29}$ (v $\mathrm{m^{-3}}$), $k_F \approx 1{,}749 \cdot 10^{10}\,\mathrm{m^{-1}}$, $E_F \approx 11{,}66\,\mathrm{eV}$.
4. (c) Ker je $N(E) \propto E^{3/2}$, je $g = \frac{3N(E)}{2E}$ in pri $E_F$ $\frac{3N_e}{2E_F}$. Delež je
   $$\frac{g(E_F)\,k_BT}{N_e} = \frac{3}{2} \cdot \frac{0{,}02585}{11{,}66} \approx 0{,}0033$$
5. (d) Toploto lahko sprejmejo le elektroni, ki imajo v dosegu $k_BT$ prazna stanja, torej nekaj tisočin. Vsak prejme energijo reda $k_BT$, zato je njihov prispevek reda $\frac{k_BT}{E_F}$ klasičnega. Večino prispevajo nihanja atomov.
6. Odgovor: $E_F(\mathrm{Al}) = 11{,}7\,\mathrm{eV}$, sodeluje približno $0{,}3\,\%$ elektronov.

### Naloga 3

a) V približku LCAO izpelji energiji $E_\pm$ za dve enaki jedri. b) Naj bo $H_{AB} < S H_{AA}$ in $0 < S < 1$, energija elektrona v ločenem atomu pa naj ne presega $H_{AA}$. Dokaži, da štirje elektroni v obeh stanjih (brez upoštevanja sprememb zaradi njihovega odboja) nimajo nižje energije kot v ločenih atomih. c) Utemelji, ali drži: »Snov s sodim številom elektronov na atom je izolator, ker so vsi pasovi polni.« d) Utemelji, ali drži: »Dopiran silicij tipa n ima manj vrzeli kot čist silicij pri isti temperaturi.«

**Rešitev:**

1. a) $\psi_\pm = N_\pm(\varphi_A \pm \varphi_B)$. Norma: $1 = N_\pm^2(2 \pm 2S)$. Povprečje: $E_\pm = N_\pm^2(H_{AA} + H_{BB} \pm 2H_{AB})$, kjer je $H_{BB} = H_{AA}$ zaradi simetrije in $H_{BA} = H_{AB}$, ker sta funkciji realni in $\hat H$ hermitski. Sledi $E_\pm = \frac{H_{AA} \pm H_{AB}}{1 \pm S}$.
2. b) Skupna energija je
   $$2E_+ + 2E_- = \frac{4(H_{AA} - SH_{AB})}{1 - S^2}$$
3. Razlika do štirih elektronov z energijo $H_{AA}$ je
   $$\frac{4(H_{AA} - SH_{AB})}{1 - S^2} - 4H_{AA} = \frac{4S(SH_{AA} - H_{AB})}{1 - S^2} > 0$$
   V ločenih atomih je energija kvečjemu $4H_{AA}$, zato je razlika do njih vsaj tolikšna. Skupni učinek je odboj.
4. c) Ne drži. Sodo število elektronov v osnovni celici kristala je pri modelu neodvisnih elektronov potreben pogoj za same polne pasove, ni pa zadosten: pasova se lahko prekrivata. Magnezij in cink sta kovini.
5. d) Drži v ravnovesju, dokler velja $np = n_i^2$. Ker je $n > n_i$, je $p = n_i^2/n < n_i$. Dodatni elektroni zapolnijo del vrzeli. Skupno število nosilcev se kljub temu poveča.

## Drugače: Z analogijo

Predstavljaj si garažno hišo z dvema etažama. Spodnja je zasedena do zadnjega mesta, zgornja prazna. Prometa ni: v spodnji se nihče ne more premakniti, v zgornji ni nikogar. To je **izolator**.

Dvigalo en avto prepelje gor. Zdaj se lahko ta avto pelje po zgornji etaži. Hkrati se je sprostilo mesto spodaj: sosednji avto zapelje vanj, za njim naslednji in *prazno mesto* potuje v nasprotno smer. En dvig je omogočil dve gibanji: **elektron** in **vrzel**. Močnejše ko je dvigalo glede na višino etaže, več je prometa. To je **čisti polprevodnik**.

Če je v spodnji etaži že od začetka polovica mest praznih, dvigala ni treba. To je **kovina**. Če na zgornjo etažo z ulice pripelješ nekaj dodatnih avtov, dobiš **tip n**; če nekaj mest spodaj izprazniš, **tip p**.

Kje primerjava odpove: avti ostanejo na svojem mestu, elektroni pa imajo valovne funkcije čez ves kristal. »Mesto« v pasu ni prostor v kristalu, temveč stanje z določeno energijo in hitrostjo. Zato avti v garaži tudi ne pojasnijo, zakaj se kovina s segrevanjem upira bolj.

## Drugače: Uporaba v stroki

**Zgorevanje in emisije.** Merilniki $\mathrm{CO}$, $\mathrm{CO_2}$, $\mathrm{NO}$ in $\mathrm{HCl}$ v dimnikih in na preskusnih mizah motorjev merijo absorpcijo pri nihajnih trakovih. Vodna para absorbira v bližini, zato ozki laser izbere eno samo rotacijsko črto. Iz razmerja dveh črt določijo tudi temperaturo plina.

**Merjenje temperature in raztezkov.** Platinski uporovni termometer izkorišča rast upora kovine. Silicijev merilni listič meri deformacijo: ta spremeni pasove in gibljivost, zato se upor spremeni več desetkrat bolj kot pri kovinskem lističu z enakim raztezkom, a je tudi občutljivejši na temperaturo.

**Močnostna elektronika.** Pretvorniki v električnih vozilih uporabljajo silicijev karbid. Zaradi skoraj trikrat večje reže prenese višjo temperaturo in večje električno polje kot silicij; Primer 3 pokaže, zakaj je reža pri vročini odločilna.

**Izbira gradiva.** Trdnost vezi se kaže v lastnostih: diamant reže kamen in steklo, trak iz svinca z mnogo šibkejšo vezjo pa upogneš z roko. Pri kovinah o trdnosti odločajo tudi napake v kristalu, zato sama energija vezi zanjo ne zadošča.

## Drugače: Bolj natančno

**Od kod vez v $\mathrm{H_2^+}$.** Razlaga »elektron med jedroma ima nižjo potencialno energijo« je nepopolna. Če orbitali dovolimo, da se skrči (elektron čuti prosti naboj $\zeta$ namesto $1$), je najboljša vrednost $\zeta = 1{,}24$ pri $R = 106\,\mathrm{pm}$ in globina $2{,}35\,\mathrm{eV}$, bližje izmerjeni $2{,}79\,\mathrm{eV}$. Velik del vezi nastane, ker se elektron med jedroma manj omejeno giblje, orbitala pa se hkrati tesneje ovije okrog obeh jeder.

**Meja molekulskih orbital.** Pri $\mathrm{H_2}$ preprosta slika predpostavi, da je v veznem stanju vsak elektron neodvisno pri enem ali drugem jedru. Tudi pri velikih razdaljah zato v polovici primerov napove $\mathrm{H^+}$ in $\mathrm{H^-}$, kar je napačno. Popravi jo mešanje z razporeditvijo, pri kateri sta oba elektrona v razveznem stanju.

**Kristal kot neskončna veriga.** V obroču z $N$ atomi in razmikom $d$ so rešitve $c_m \propto \mathrm e^{\mathrm ikmd}$ in energija je

$$E(k) = E_a + 2\beta\cos kd$$

Ob dnu pasu je $E \approx E_a + 2\beta + \lvert\beta\rvert d^2k^2$, kot pri prostem delcu z **efektivno maso** $m^* = \frac{\hbar^2}{2\lvert\beta\rvert d^2}$. Močnejša povezava pomeni širši pas in lažji elektron.

**Zakaj polovica reže.** V ravnovesju je $n = N_c\,\mathrm e^{-(E_c - \mu_F)/(k_BT)}$ in $p = N_v\,\mathrm e^{-(\mu_F - E_v)/(k_BT)}$, kjer sta $E_c$ in $E_v$ roba pasov, $N_c$ in $N_v$ pa sorazmerna s $T^{3/2}$. V zmnožku se kemijski potencial $\mu_F$ odšteje, ostane $np = N_cN_v\,\mathrm e^{-E_g/(k_BT)}$. Pri $n = p$ vzamemo koren in dobimo polovico.

**Donor kot velik vodik.** Peti elektron fosforja je vezan v snovi z relativno dielektričnostjo $\varepsilon_r \approx 11{,}7$ in z efektivno maso $m^* \approx 0{,}26\,m_e$. Vodikova formula da $13{,}6\,\mathrm{eV} \cdot 0{,}26/11{,}7^2 \approx 0{,}026\,\mathrm{eV}$ in polmer približno $2{,}4\,\mathrm{nm}$. Red velikosti je pravi, izmerjena vrednost pa je večja, ker je v bližini iona zaslanjanje slabše.

**Kjer pasovna slika odpove.** Pri nekaterih oksidih, denimo $\mathrm{NiO}$, bi neodvisni elektroni dali delno zaseden pas, snov pa je izolator. Odboj med elektroni na istem atomu je tam večji od širine pasu.

## Preveri se

? Tri od štirih snovi imajo pri absolutni ničli delno zaseden pas ali prekrivajoča se pasova. Katera med njimi ne sodi?
- magnezij
~ Dva elektrona na atom bi pas 3s zapolnila, a se ta prekriva s pasom 3p. Magnezij je kovina.
- aluminij
~ Trije zunanji elektroni pasov ne zapolnijo do konca. Aluminij je kovina.
+ germanij
- natrij
~ En zunanji elektron na atom zapolni polovico pasu 3s. Natrij je kovina.
> Germanij ima poln valenčni in prazen prevodni pas z režo (pri sobni temperaturi $0{,}66\,\mathrm{eV}$), zato je polprevodnik.

? Graf (izmišljeni podatki) kaže del čisto rotacijskega spektra dvoatomne molekule. Kolikšna je njena rotacijska konstanta $B$ v $\mathrm{cm^{-1}}$?
:::risba graf
opis: Rotacijski spekter s petimi enako razmaknjenimi črtami pri 12, 16, 20, 24 in 28 recipročnih centimetrih. Črte so različno visoke.
x: 8 .. 32 | 4 | 1/cm
y: 0 .. 1,1 | 0,2 | jakost
črta: 12; 0 -> 12; 0,62 | modra debelo
črta: 16; 0 -> 16; 0,8 | modra debelo
črta: 20; 0 -> 20; 0,94 | modra debelo
črta: 24; 0 -> 24; 1 | modra debelo
črta: 28; 0 -> 28; 0,97 | modra debelo
:::
= 2,0 | 0,05
~ 4 | To je razmik med črtami, ki je 2B.
~ 6 | Prvo narisano črto si imel za prehod iz J = 0. Slika kaže le del spektra; zanesljiv je razmik.
~ 12 | To je lega ene črte, ne rotacijska konstanta.
> Sosednji črti sta razmaknjeni za $2B = 4\,\mathrm{cm^{-1}}$. Črta pri $12\,\mathrm{cm^{-1}}$ je prehod $J = 2 \to 3$.

? Čist silicij segrejemo z $20$ na $120\,\mathrm{^\circ C}$ in njegov upor močno pade. Kaj je glavni vzrok?
- Elektroni se pri višji temperaturi gibljejo hitreje, zato je tok večji.
~ Gibljivost se s segrevanjem zmanjša, ker so trki pogostejši. To bi upor povečalo.
+ Čez režo preide mnogo več elektronov, zato se število nosilcev poveča nekaj stokrat.
- Reža izgine in silicij postane kovina.
~ Reža se le malo zoži, z 1,12 eV na malo manj. Silicij ostane polprevodnik.
- Kristal se raztegne in elektroni imajo več prostora.
~ Raztezek je nekaj desettisočin in ne razloži stokratne spremembe.
> $n_i$ se poveča približno $440$-krat, zmanjšanje gibljivosti je mnogo manjše.

? Študent računa Fermijevo energijo magnezija: »(1) Gostota atomov je $\varrho N_A/M$. (2) Magnezij ima dva zunanja elektrona, zato je $n$ dvakrat tolikšen. (3) $k_F = (3\pi^2n)^{1/3}$. (4) Ker je v vsakem stanju en elektron z vsakim spinom, $E_F$ na koncu delim z $2$.« Kateri korak je napačen?
- Korak (1): deliti bi moral z vrstnim številom.
~ Gostota atomov je masa na prostornino, deljena z maso atoma. Vrstno število tu nima vloge.
- Korak (2): ker je pas 3s poln, prevodnih elektronov ni.
~ Pasova 3s in 3p se prekrivata, zato pri prevajanju sodelujeta oba elektrona.
- Korak (3): eksponent mora biti 2/3.
~ Eksponent 2/3 ima energija; valovni vektor ima 1/3.
+ Korak (4): spin je upoštevan že v faktorju $3\pi^2$.
> Brez spina bi bil faktor $6\pi^2$. Dodatno deljenje bi spin štelo dvakrat, pa še na napačnem mestu.

? Iz rotacijskega spektra določaš dolžino vezi. Razvrsti korake v pravilni vrstni red.
1. Izmeri razmik med sosednjima črtama.
2. Razmik deli z 2 in dobiš $B$.
3. Iz $B$ izračunaj vztrajnostni moment.
4. Vztrajnostni moment deli z reducirano maso.
5. Koreni in dobiš razdaljo med jedroma.
> $2B \to B \to I = \frac{h}{8\pi^2cB} \to r^2 = \frac{I}{\mu} \to r$.

:::simboli
R | razdalja med jedroma | | m
E | energija | | J
\psi_\pm, \psi_+, \psi_- | vezno (+) in razvezno (−) stanje | \psi_\pm = \frac{\varphi_A \pm \varphi_B}{\sqrt{2(1 \pm S)}} | m^{-3/2}
\varphi_A, \varphi_B | atomski orbitali | | m^{-3/2}
S | prekrivalni integral | S = \int\varphi_A\varphi_B\,\mathrm dV | –
H_{AA}, H_{BB} | povprečje energije v atomski orbitali | | J
H_{AB}, H_{BA} | povezava med orbitalama | | J
\hat H | operator energije | | J
E_\pm, E_+, E_- | energija veznega in razveznega stanja | E_\pm = \frac{H_{AA} \pm H_{AB}}{1 \pm S} | J
p | red vezi ali koncentracija vrzeli | | – | koncentracija je v $\mathrm{m^{-3}}$
N_{\mathrm v} | število elektronov v veznih stanjih | | –
N_{\mathrm r} | število elektronov v razveznih stanjih | | –
E_J | rotacijska energija | E_J = hcB\,J(J + 1) | J
J | rotacijsko kvantno število | | –
B | rotacijska konstanta | B = \frac{h}{8\pi^2cI} | cm^{-1}
B_0, B_1 | rotacijski konstanti v dveh nihajnih stanjih | | cm^{-1}
I | vztrajnostni moment | I = \mu r^2 | kg\,m^2
\mu | reducirana masa | \mu = \frac{m_1m_2}{m_1 + m_2} | kg
r | razdalja med jedroma v stanju molekule | | m
\nu | frekvenca | | s^{-1}
\tilde\nu_0 | središče nihajnega traku | | cm^{-1}
E_{\mathrm f} | energija fotona | E_{\mathrm f} = hc\tilde\nu_0 | J
E_a | energija elektrona na atomu | | J
\beta | povezava sosednjih atomov | | J
\beta_1, \beta_2 | povezavi v izmenični verigi | | J
c | hitrost svetlobe | | m/s
c_m, c_{m-1}, c_{m+1}, c_0, c_{N+1} | amplituda na atomu | | –
E_j | nivo verige | E_j = E_a + 2\beta\cos\frac{j\pi}{N + 1} | J
N | število atomov ali stanj | | –
j | zaporedna številka nivoja | | –
j_e | gostota električnega toka | j_e = ne_0v_d | A/m^2
m | zaporedna številka atoma | | –
\theta | fazni korak med atomoma | \theta = \frac{j\pi}{N + 1} | –
E_g | energijska reža | | J
E_F | Fermijeva energija | E_F = \frac{\hbar^2}{2m_e}(3\pi^2n)^{2/3} | J
k_F | Fermijev valovni vektor (velikost) | k_F = (3\pi^2n)^{1/3} | m^{-1}
v_F | hitrost pri Fermijevi energiji | v_F = \frac{\hbar k_F}{m_e} | m/s
v_d | povprečna hitrost s tokom | | m/s
n | koncentracija elektronov | n = \frac{N_e}{V} | m^{-3}
N_e | število elektronov | | –
N_A | Avogadrova konstanta | | mol^{-1}
g | gostota stanj | g(E) = \frac{\mathrm dN}{\mathrm dE} | J^{-1}
f | verjetnost, da je stanje zasedeno | | –
V | prostornina | | m^3
k | velikost valovnega vektorja | | m^{-1} | pri nihanju: konstanta vezi v $\mathrm{N/m}$
m_e | masa elektrona | | kg
M | molska masa | | kg/mol
n_i | koncentracija nosilcev v čistem polprevodniku | n_i = C\,T^{3/2}\,\mathrm e^{-E_g/(2k_BT)} | m^{-3}
C | konstanta snovi | | m^{-3}\,K^{-3/2}
T, T_0 | temperatura | | K
k_B | Boltzmannova konstanta | | J/K
\sigma | električna prevodnost | \sigma = e_0(n\mu_n + p\mu_p) | S/m
\varrho | gostota snovi | | kg/m^3
\varrho_e | specifični električni upor | \varrho_e = \frac{1}{\sigma} | \Omega\,m
\mu_n, \mu_p | gibljivost elektronov in vrzeli | | m^2/(V\,s)
N_D | koncentracija donorjev | | m^{-3}
e_0 | osnovni naboj | | C
\varepsilon_0 | influenčna konstanta | | A\,s/(V\,m)
h | Planckova konstanta | | J\,s
\hbar | reducirana Planckova konstanta | \hbar = \frac{h}{2\pi} | J\,s
d | razmik med atomoma | | m | pokončen: znak za odvajanje
e | osnova naravnih logaritmov | | –
:::

<<RACUN
vrednost: 27.2114*(1/2.4928-((1-3.4928*exp(-4.9856))/2.4928+exp(-2.4928)*3.4928)/(1+exp(-2.4928)*(3.4928+2.4928^2/3))) | -1.764
vrednost: 2.4928*52.9177 | 131.9
vrednost: 2/(1+0.460) | 1.370
vrednost: 2.65073+(2321.7/2-66.2/4)/8065.54 | 2.793
vrednost: 36118/8065.54 | 4.478
vrednost: 5.14-3.61 | 1.53
vrednost: 1.44/0.236 | 6.10
vrednost: 1.43996/0.23608-1.53 | 4.57
vrednost: (181.42+107.30+121.30)/96.4853 | 4.250
vrednost: 2*472.68/96.4853 | 9.798
vrednost: (716.68-1.89)/96.4853 | 7.408
vrednost: 337.4/96.4853 | 3.497
vrednost: 51.06/96.4853 | 0.529
vrednost: 99.5/8065.54 | 0.01234
vrednost: 1.23984/0.17 | 7.293
vrednost: 1.23984/0.66 | 1.879
vrednost: 1.23984/1.12 | 1.107
vrednost: 1.23984/1.42 | 0.873
vrednost: 1.23984/5.5 | 0.2254
vrednost: 4*cos(pi/9) | 3.76
vrednost: 6.62607*10^(-34)/(4*pi^2*1.15271*10^11)*10^46 | 1.4560
vrednost: sqrt(1.4560*10^(-46)/(1.13850*10^(-26)))*10^12 | 113.1
vrednost: 8960*6.02214*10^23/0.063546/10^28 | 8.491
vrednost: (3*pi^2*8.4912*10^28)^(1/3)/10^10 | 1.3598
vrednost: (1.05457*10^(-34)*1.35977*10^10)^2/(2*9.10938*10^(-31)*1.60218*10^(-19)) | 7.044
vrednost: 1.05457*10^(-34)*1.35977*10^10/(9.10938*10^(-31))/10^6 | 1.574
vrednost: 10^6/(8.4912*10^28*1.60218*10^(-19))*10^5 | 7.35
vrednost: 1/(1.60218*10^(-19)*10^16*0.185) | 3374
vrednost: 1/(1.60218*10^(-19)*10^21*0.14) | 0.0446
vrednost: 10^5*0.14/0.185/1000 | 75.68
vrednost: (393.15/293.15)^1.5*exp(6498.5*(1/293.15-1/393.15)) | 436
vrednost: exp(6498.5*(1/293.15-1/393.15)) | 281
vrednost: 1/(1/300-(ln(10^5)-1.5*ln(583.06/300))/6498.5) | 583
vrednost: 1/(1/300-ln(10^5)/6498.5) | 640
vrednost: 2143/8065.5 | 0.2657
vrednost: 0.17/(2*8.61733*10^(-5)*300) | 3.29
vrednost: 0.23/(2*8.61733*10^(-5)*77) | 17.33
vrednost: (300/77)^1.5*exp(17.331-3.288)/10^7 | 0.965
vrednost: (2906.30-2843.68)/6 | 10.437
vrednost: (2925.94-2865.16)/6 | 10.130
vrednost: 2906.30-2*10.13 | 2886.04
vrednost: sqrt(6.62607*10^(-34)/(8*pi^2*2.99792*10^8*1043.7*1.62665*10^(-27)))*10^12 | 128.4
vrednost: sqrt(6.62607*10^(-34)/(8*pi^2*2.99792*10^8*1013*1.62665*10^(-27)))*10^12 | 130.3
vrednost: sqrt(208.5/20.88)-0.5 | 2.66
vrednost: 5*exp(-10.44*6/208.5) | 3.70
vrednost: 7*exp(-10.44*12/208.5) | 3.84
vrednost: 3*2699*6.02214*10^23/0.026982/10^29 | 1.807
vrednost: (3*pi^2*1.80717*10^29)^(1/3)/10^10 | 1.749
vrednost: (1.05457*10^(-34)*1.74907*10^10)^2/(2*9.10938*10^(-31)*1.60218*10^(-19)) | 11.66
vrednost: 1.5*0.02585/11.66 | 0.00333
enako: (2/5)/(2/3) | 3/5
vrednost: 13.6*0.26/11.7^2 | 0.0258
vrednost: 11.7/0.26*0.052918 | 2.38
>>
