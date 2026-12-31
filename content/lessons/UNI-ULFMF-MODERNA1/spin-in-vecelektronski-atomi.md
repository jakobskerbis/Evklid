---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

»Natrijev atom rad odda elektron, ker hoče imeti polno lupino. Zato je v krvi in v celicah natrij kot ion $\mathrm{Na^+}$.« Tako je sošolec razložil snov pri biologiji.

Meritev pove drugače. Da osamljenemu natrijevemu atomu vzamemo elektron, moramo vložiti $5{,}14\,\mathrm{eV}$. Klor ob sprejemu elektrona vrne le $3{,}61\,\mathrm{eV}$. Nevtralna atoma daleč narazen sta torej *ugodnejša* od para ionov, čeprav bi oba iona imela »polno lupino«. Ioni nastanejo šele, ko se energija zniža drugje: s privlakom med njimi v kristalu ali z molekulami vode okrog njih.

Nekaj resničnega pa sošolec vendarle opazi. Drugi elektron natrija je vezan kar s $47{,}3\,\mathrm{eV}$. Zakaj tak skok? Isti odgovor razloži periodni sistem, rumeno barvo natrijevega plamena in cepitev črt v magnetnem polju.

## Razlaga

### Vzorec, ki ga je treba opaziti

**Ionizacijska energija** $E_{\mathrm i}$ je najmanjša energija, s katero osamljenemu atomu v osnovnem stanju odvzamemo en elektron. Poglej prvih dvajset elementov. Kje so vrhovi, kje padci in kje majhne zareze?

:::risba graf
opis: Prva ionizacijska energija elementov od vodika do kalcija v elektronvoltih. Vrhovi so pri heliju 24,6, neonu 21,6 in argonu 15,8. Globoki padci so pri litiju 5,4, natriju 5,1 in kaliju 4,3. Manjši zarezi v drugi periodi sta pri boru 8,3 in kisiku 13,6, v tretji pri aluminiju 6,0 in žveplu 10,4.
x: 0 .. 21 | 2 | Z
y: 0 .. 28 | 4 | ionizacijska energija (eV)
črta: 1; 13,60 -> 2; 24,59 -> 3; 5,39 -> 4; 9,32 -> 5; 8,30 -> 6; 11,26 -> 7; 14,53 -> 8; 13,62 -> 9; 17,42 -> 10; 21,56 -> 11; 5,14 -> 12; 7,65 -> 13; 5,99 -> 14; 8,15 -> 15; 10,49 -> 16; 10,36 -> 17; 12,97 -> 18; 15,76 -> 19; 4,34 -> 20; 6,11 | modra debelo
točka: 2; 24,59 | He | nad | modra
točka: 3; 5,39 | Li | pod | oranžna
točka: 5; 8,30 | B | pod | siva
točka: 8; 13,62 | O | pod | siva
točka: 10; 21,56 | Ne | nad | modra
točka: 11; 5,14 | Na | pod | oranžna
točka: 18; 15,76 | Ar | nad | modra
točka: 19; 4,34 | K | pod | oranžna
podnapis: Izmerjene prve ionizacijske energije v odvisnosti od Z
:::

Naboj jedra raste enakomerno, vezava pa ne. Po heliju, neonu in argonu se zgodi nekaj, zaradi česar je naslednji elektron vezan mnogo šibkeje. Najprej poiščimo vzrok padcev, nato zarez.

### Paulijevo načelo na delu

Atom z več elektroni opišemo s približkom **neodvisnih elektronov**: vsak se giblje v povprečnem polju jedra in drugih elektronov in ima svojo orbitalo s kvantnimi števili $n$, $l$, $m$ in spinom $m_s$.

**Paulijevo načelo.** Celotna valovna funkcija elektronov pri zamenjavi poljubnih dveh spremeni predznak. V približku neodvisnih elektronov zato nobena dva nimata enakih vseh štirih števil $n$, $l$, $m$, $m_s$.

V orbitalo gresta torej največ dva elektrona, z nasprotnima spinoma. **Podlupina** ($n$ in $l$) jih sprejme $2(2l + 1)$: $\mathrm s$ dva, $\mathrm p$ šest, $\mathrm d$ deset, $\mathrm f$ štirinajst.

Zdaj je litij razumljiv. Prva dva elektrona zasedeta $1\mathrm s$, za tretjega tam ni prostora. Mora v lupino $n = 2$, kjer je povprečno mnogo dlje od jedra. Vezan je s $5{,}39\,\mathrm{eV}$, medtem ko zadnji preostali elektron v $\mathrm{Li^{2+}}$ jedro drži s $122{,}5\,\mathrm{eV}$. Brez Paulijevega načela bi bili vsi elektroni v $1\mathrm s$ in takih padcev na grafu ne bi bilo.

**Elektronska konfiguracija** je seznam zasedenih podlupin, na primer natrij $1\mathrm s^2\,2\mathrm s^2\,2\mathrm p^6\,3\mathrm s$ ali krajše $[\mathrm{Ne}]\,3\mathrm s$.

### Zaslanjanje: koliko naboja elektron čuti

Zunanji elektron natrija vidi jedro z nabojem $+11e_0$, okrog katerega je deset drugih elektronov. Če bi bil ves čas zunaj njih, bi čutil naboj $+e_0$. Primerjajmo ga z vodikom, ki ima pri $n = 3$ energijo $-1{,}51\,\mathrm{eV}$.

:::risba skica
opis: Energije zunanjega elektrona v natriju glede na mejo ionizacije: 3s −5,14; 3p −3,04; 3d −1,52 elektronvolta. Desno za primerjavo vodikov nivo n = 3 pri −1,51. Nivo 3d natrija se z njim skoraj ujema, 3s je mnogo nižje.
območje: 0; -5,9 .. 7; 0,8
enota: 44
črta: 0,3; 0 -> 6,7; 0 | siva črtkano
napis: 3,5; 0,3 | prost elektron, 0 eV | sredina
črta: 0,3; -5,14 -> 1,7; -5,14 | modra debelo
črta: 2; -3,04 -> 3,4; -3,04 | oranžna debelo
črta: 3,7; -1,52 -> 5,1; -1,52 | zelena debelo
črta: 5,4; -1,51 -> 6,8; -1,51 | siva debelo
napis: 1; -4,85 | 3s | sredina
napis: 1; -5,5 | −5,14 | sredina
napis: 2,7; -2,75 | 3p | sredina
napis: 2,7; -3,4 | −3,04 | sredina
napis: 4,4; -1,23 | 3d | sredina
napis: 4,4; -1,88 | −1,52 | sredina
napis: 6,1; -1,22 | H, n = 3 | sredina
napis: 6,1; -1,88 | −1,51 | sredina
podnapis: Isti n, različni l: natrij in vodik
:::

Elektron v $3\mathrm d$ se skoraj ne razlikuje od vodikovega. Elektron v $3\mathrm s$ je vezan trikrat močneje. Vzrok je v prejšnji lekciji: orbitala z majhnim $l$ ima vrhove tudi blizu jedra. Tam elektron prodre pod notranje elektrone in čuti večji del naboja. Pri $1/r$ potencialu so energije odvisne le od $n$; tu potencial ni več tak, zato nivoji z istim $n$ razpadejo:

$$E_{n\mathrm s} < E_{n\mathrm p} < E_{n\mathrm d}$$

Koliko naboja elektron v povprečju čuti, povzamemo z enim številom.

**Definicija.** **Efektivni naboj** $Z_{\mathrm{ef}}$ elektrona z vezavno energijo $E_{\mathrm v}$ in glavnim kvantnim številom $n$ je naboj, s katerim bi vodikova formula dala isto energijo:

$$Z_{\mathrm{ef}} = n\sqrt{\frac{E_{\mathrm v}}{hcR_\infty}}$$

Za natrijeve $3\mathrm s$, $3\mathrm p$ in $3\mathrm d$ dobimo $1{,}84$; $1{,}42$ in $1{,}00$. Razliko $\sigma = Z - Z_{\mathrm{ef}}$ imenujemo **zaslanjanje**. V literaturi so tudi drugačne definicije (na primer Slaterjeva pravila) z drugačnimi številkami, zato vrednosti iz različnih virov ne mešaj.

:::premisli
Drugi elektron natrija (iz podlupine $2\mathrm p$ iona $\mathrm{Na^+}$) je vezan s $47{,}3\,\mathrm{eV}$, prvi iz $3\mathrm s$ s $5{,}14\,\mathrm{eV}$. Kaj k skoku prispeva nižji $n$ in kaj večji efektivni naboj?
---
Efektivna naboja sta $2\sqrt{47{,}3/13{,}6} \approx 3{,}7$ in $3\sqrt{5{,}14/13{,}6} \approx 1{,}8$. Večji naboj da faktor $(3{,}73/1{,}84)^2 \approx 4{,}1$, nižji $n$ pa faktor $\frac{9}{4} = 2{,}25$; zmnožek je približno $9{,}2$, kolikor je $47{,}3/5{,}14$. Elektroni v isti lupini se med seboj slabo zaslanjajo, zato je efektivni naboj za $2\mathrm p$ velik. »Polna lupina« torej ni cilj atoma, temveč opis mesta, za katerim je naslednji odvzem elektrona zelo drag.
:::

### Vrstni red zapolnjevanja in kje se pravilo ustavi

Ker je energija odvisna od $n$ in $l$, vrstni red ni očiten. V nevtralnih atomih podlupine večinoma zapolnjujejo **Madelungovo pravilo**: najprej tiste z manjšim $n + l$, pri enakem $n + l$ tiste z manjšim $n$:

$$1\mathrm s, 2\mathrm s, 2\mathrm p, 3\mathrm s, 3\mathrm p, 4\mathrm s, 3\mathrm d, 4\mathrm p, 5\mathrm s, \dots$$

Pravilo je izkustveno. Napove osnovne konfiguracije večine nevtralnih atomov, ni pa lestvica energij, ki bi veljala za vsak atom in ion. Preverimo na treh delcih z istimi $19$ elektroni. Zadnji elektron je zunaj zapolnjenega jedra $[\mathrm{Ar}]$:

| delec | osnovno stanje | $E_{3\mathrm d} - E_{4\mathrm s}$ |
|---|---|---|
| $\mathrm K$ | $[\mathrm{Ar}]\,4\mathrm s$ | $+2{,}67\,\mathrm{eV}$ |
| $\mathrm{Ca^+}$ | $[\mathrm{Ar}]\,4\mathrm s$ | $+1{,}69\,\mathrm{eV}$ |
| $\mathrm{Sc^{2+}}$ | $[\mathrm{Ar}]\,3\mathrm d$ | $-3{,}17\,\mathrm{eV}$ |

Trditev »$4\mathrm s$ je pod $3\mathrm d$« torej drži za kalij, za $\mathrm{Sc^{2+}}$ pa ne. Z naraščajočim nabojem jedra se orbitala $3\mathrm d$ hitro skrči in njena energija pade. Od skandija do cinka v osnovnem stanju iona $\mathrm M^{2+}$ zato ni elektronov $4\mathrm s$: železo je $[\mathrm{Ar}]\,3\mathrm d^6\,4\mathrm s^2$, $\mathrm{Fe^{2+}}$ pa $[\mathrm{Ar}]\,3\mathrm d^6$.

Zakaj ima potem nevtralno železo sploh elektrona v $4\mathrm s$? Ker odloča energija *celega* atoma. Orbitala $3\mathrm d$ je majhna, elektroni v njej se med seboj močneje odbijajo. Konfiguracija z dvema elektronoma v razsežni $4\mathrm s$ ima lahko nižjo skupno energijo, čeprav je posamezen elektron v $3\mathrm d$ močneje vezan.

Kjer sta možnosti skoraj enaki, pravilo odpove. Med prvimi $36$ elementi sta izjemi dve: krom $[\mathrm{Ar}]\,3\mathrm d^5\,4\mathrm s$ in baker $[\mathrm{Ar}]\,3\mathrm d^{10}\,4\mathrm s$. Pri težjih jih je več; paladij, na primer, elektronov $5\mathrm s$ sploh nima.

### Periodni sistem

Lastnosti se ponavljajo, ker se ponavlja zunanja konfiguracija. Dva trenda sledita neposredno iz efektivnega naboja.

| element | $E_{\mathrm i}$ (eV) | polmer (pm) |
|---|---|---|
| Li | $5{,}39$ | $128$ |
| Na | $5{,}14$ | $166$ |
| K | $4{,}34$ | $203$ |
| Mg | $7{,}65$ | $141$ |
| Si | $8{,}15$ | $111$ |
| Cl | $12{,}97$ | $102$ |

Polmeri so **kovalentni**: določeni so iz izmerjenih razdalj med vezanimi atomi v kristalih. Druge definicije polmera dajo druge številke, trend pa je podoben.

- *Po skupini navzdol* raste $n$ zunanjega elektrona. Efektivni naboj raste počasneje, zato je atom praviloma večji in elektron šibkeje vezan.
- *Po periodi v desno* se jedru doda naboj, novi elektron v isti lupini pa ga slabo zasloni. $Z_{\mathrm{ef}}$ raste, atom se praviloma krči, ionizacijska energija praviloma raste.
- *Zarezi.* Bor začne podlupino $2\mathrm p$, ki je vezana šibkeje od $2\mathrm s$. Pri kisiku mora četrti elektron $2\mathrm p$ v že zasedeno orbitalo, kjer je odboj močnejši. V tretji periodi se to ponovi pri aluminiju in žveplu.

### Hundova pravila in termi

Konfiguracija ne pove vsega. Ogljik ima $2\mathrm p^2$: dva elektrona lahko v šest stanj (orbitala in spin) postavimo na $\binom{6}{2} = 15$ načinov. Meritev pokaže, da vseh petnajst *nima* iste energije:

| nivo | energija ($\mathrm{cm^{-1}}$) | stanj $2J + 1$ |
|---|---|---|
| $^3\mathrm P_0$ | $0$ | $1$ |
| $^3\mathrm P_1$ | $16{,}4$ | $3$ |
| $^3\mathrm P_2$ | $43{,}4$ | $5$ |
| $^1\mathrm D_2$ | $10\,192{,}7$ | $5$ |
| $^1\mathrm S_0$ | $21\,648{,}0$ | $1$ |

Vidimo dve merili: velike razmike med skupinami in zelo majhne znotraj prve. Velike dela električni odboj med elektroni, majhne magnetna sklopitev spina s tirom.

**Definicija.** V lahkih atomih se tirne vrtilne količine elektronov sestavijo v skupno s kvantnim številom $L$, spini v skupni spin $S$. Skupina stanj z istima $L$ in $S$ je **term**. $L$ in $S$ se sestavita še v celotno vrtilno količino $J = \lvert L - S\rvert, \dots, L + S$. Zapis je

$$^{2S+1}L_J$$

Za $L = 0, 1, 2, 3$ pišemo $\mathrm S$, $\mathrm P$, $\mathrm D$, $\mathrm F$. Zapolnjene podlupine prispevajo $L = S = 0$: na vsak $m$ pride $-m$ in na vsak spin gor spin dol. Štejejo le nezapolnjene.

**Hundova pravila** za najnižji nivo konfiguracije z eno nezapolnjeno podlupino:

1. najnižji je term z največjim $S$, ki ga dopušča Paulijevo načelo;
2. med temi tisti z največjim $L$;
3. če je podlupina manj kot napol polna, je najnižji $J = \lvert L - S\rvert$, če je več kot napol polna, $J = L + S$.

Pri natanko napol polni podlupini je po prvih dveh pravilih $L = 0$ in je $J = S$ edini.

V praksi narišeš škatlice $m = l, \dots, -l$ in vanje daješ elektrone: najprej vse s spinom gor od največjega $m$ navzdol, nato s spinom dol. $S$ in $L$ sta vsoti. Pri $2\mathrm p^2$ je $S = 1$ in $L = 1 + 0 = 1$, torej $^3\mathrm P_0$. Pri kisiku ($2\mathrm p^4$) dobimo $S = 1$, $L = 1$, a $J = 2$; izmerjeni nivoji so res obrnjeni: $^3\mathrm P_2$ pri $0$, $^3\mathrm P_1$ pri $158{,}3$ in $^3\mathrm P_0$ pri $227{,}0\,\mathrm{cm^{-1}}$.

Zakaj vzporedni spini? Med njimi ni omembe vredne magnetne sile, ki bi to povzročila. Vzporedna spina pomenita simetričen spinski del, zato je krajevni del antisimetričen in elektrona sta redko na istem mestu. To spremeni električno energijo. Pravila zanesljivo napovedujejo osnovni nivo, vrstnega reda vseh višjih pa ne.

### Sklopitev spina s tirom in natrijevi črti

Z vidika elektrona se giblje jedro, gibajoči se naboj pa ustvarja magnetno polje. Vanj se postavlja spinski magnetni moment. Energija je sorazmerna s skalarnim produktom:

$$\hat H_{LS} = \frac{A}{\hbar^2}\,\hat{\vec L}\cdot\hat{\vec S}$$

Iz $\hat J^2 = \hat L^2 + \hat S^2 + 2\hat{\vec L}\cdot\hat{\vec S}$ sledi

$$E_{LS} = \frac{A}{2}\left[J(J + 1) - L(L + 1) - S(S + 1)\right]$$

Razmik sosednjih nivojev je $E_J - E_{J-1} = AJ$. To je **intervalno pravilo**. Pri ogljiku bi bilo razmerje razmikov $2$, izmerjeno je $27{,}0/16{,}4 \approx 1{,}6$: sklopitev ni edini majhen popravek.

Natrij ima zunaj zapolnjenih lupin en elektron, zato je $S = \frac{1}{2}$. Osnovno stanje je $^2\mathrm S_{1/2}$. Vzbujeno stanje $3\mathrm p$ se razcepi na $^2\mathrm P_{1/2}$ pri $16\,956{,}17\,\mathrm{cm^{-1}}$ in $^2\mathrm P_{3/2}$ pri $16\,973{,}37\,\mathrm{cm^{-1}}$. Od tod dve rumeni črti:

- $\mathrm D_1$ ($^2\mathrm P_{1/2} \to {}^2\mathrm S_{1/2}$), v zraku $589{,}592\,\mathrm{nm}$;
- $\mathrm D_2$ ($^2\mathrm P_{3/2} \to {}^2\mathrm S_{1/2}$), v zraku $588{,}995\,\mathrm{nm}$.

Razmik nivojev je $17{,}2\,\mathrm{cm^{-1}}$ ali $2{,}1\,\mathrm{meV}$. Z naraščajočim nabojem jedra hitro raste: pri kaliju je v $4\mathrm p$ že $7{,}2\,\mathrm{meV}$, v notranji lupini $2\mathrm p$ bakra pa približno $20\,\mathrm{eV}$. Zato je bakrova črta $\mathrm K_\alpha$ v resnici dvojna, pri $8{,}05$ in $8{,}03\,\mathrm{keV}$. Dvojica rentgenskih črt in dvojica v plamenu imata isti vzrok.

### Magnetni moment atoma

Spin je pri isti vrtilni količini približno dvakrat močnejši magnet kot tir. Celotni moment atoma zato v splošnem ni vzporeden z $\vec J$.

**Izrek (Landé).** V šibkem polju $B$ vzdolž osi $z$ se nivo z $L$, $S$ in $J > 0$ razcepi na $2J + 1$ podnivojev:

$$\Delta E = g_J\,\mu_BB\,M_J$$

$$g_J = 1 + \frac{J(J + 1) + S(S + 1) - L(L + 1)}{2J(J + 1)}$$

Tu je $\mu_B$ Bohrov magneton iz prejšnje lekcije, $M_J = -J, \dots, J$ pa določa projekcijo celotne vrtilne količine na smer polja. Polje je šibko, če je $\mu_BB$ mnogo manjši od razmika fine strukture. Za g-faktor spina smo vzeli $2$.

**Izpeljava.** Moment je $\vec\mu = -\frac{\mu_B}{\hbar}(\vec L + 2\vec S) = -\frac{\mu_B}{\hbar}(\vec J + \vec S)$. V stanju z določenim $J$ k povprečju prispeva samo del $\vec S$, vzporeden z $\vec J$ (strog razlog je v razdelku Bolj natančno). Njegov delež je $\frac{\vec S\cdot\vec J}{J^2}$. Iz $\vec L = \vec J - \vec S$ s kvadriranjem dobimo

$$\vec S\cdot\vec J = \frac{1}{2}\left(J^2 + S^2 - L^2\right)$$

Vstavimo lastne vrednosti in dobimo $g_J$. $\blacksquare$

Preizkus: pri $S = 0$ je $g_J = 1$, pri $L = 0$ je $g_J = 2$. V Stern-Gerlachovem poskusu, kjer je polje nehomogeno, na vsak podnivo deluje drugačna sila, zato se curek atomov razdeli na $2J + 1$ sledi.

| nivo | $g_J$ |
|---|---|
| $^2\mathrm S_{1/2}$ | $2$ |
| $^2\mathrm P_{1/2}$ | $\frac{2}{3}$ |
| $^2\mathrm P_{3/2}$ | $\frac{4}{3}$ |

### Zeemanov pojav v spektru

Za električne dipolne prehode velja $\Delta J = 0, \pm1$ (ne $0 \to 0$) in $\Delta M_J = 0, \pm1$. Če imata nivoja različna $g_J$, se premiki praviloma ne pokrijejo več v tri črte:

$$\frac{\Delta E}{\mu_BB} = g'M' - gM$$

Črtica označuje zgornji nivo. Tudi tu velja, kar že poznaš iz normalnega pojava: prehodov z $\Delta M_J = 0$ vzdolž polja ne vidimo.

Preizkusi v skici. Izberi črto $\mathrm D_1$ in iz $J$ in $g_J$ obeh nivojev napovej, na koliko črt se razcepi, nato vklopi polje. Potem napovej še, koliko jih vidimo, če gledamo vzdolž polja. Isto ponovi za $\mathrm D_2$, za kadmij in za železo. Pri kateri črti je dovoljenih prehodov več kot vidnih črt in zakaj?

:::skica crte-v-polju/zeeman
opis: Interaktivna skica. Zgoraj sta nivoja izbrane črte s podnivoji in dovoljenimi prehodi, spodaj spekter v gigahertzih, polje od 0 do 1 T. Učenec izbere črto, napove število črt in vklopi polje. Pravokotno na polje se D1 razcepi na štiri črte pri ±9,3 in ±18,7 GHz, D2 na šest, kadmijeva črta na tri iz devetih prehodov, železova črta pri 630,25 nm na tri z 2,5-krat večjim razmikom. Vzdolž polja prehodov brez spremembe M ni videti, zato ostanejo pri D1 dve, pri D2 štiri, pri kadmiju in železu dve črti. Slika velja za šibko polje.
:::

Za natrij dobimo:

:::risba skica
opis: Razcep treh črt v magnetnem polju, premiki v enotah mu B krat B. Pri normalnem pojavu so tri črte pri −1, 0 in 1. Črta D1 se razcepi na štiri pri ±2/3 in ±4/3. Črta D2 na šest pri ±1/3, ±1 in ±5/3.
območje: -2,5; -0,8 .. 2,5; 4,9
enota: 60
črta: -2,3; 3,3 -> 2,3; 3,3 | siva
črta: -1; 3,3 -> -1; 4,1 | modra debelo
črta: 0; 3,3 -> 0; 4,1 | modra debelo
črta: 1; 3,3 -> 1; 4,1 | modra debelo
napis: 0; 4,5 | normalni pojav (S = 0) | sredina
črta: -2,3; 1,7 -> 2,3; 1,7 | siva
črta: -1,333; 1,7 -> -1,333; 2,5 | oranžna debelo
črta: -0,667; 1,7 -> -0,667; 2,5 | oranžna debelo
črta: 0,667; 1,7 -> 0,667; 2,5 | oranžna debelo
črta: 1,333; 1,7 -> 1,333; 2,5 | oranžna debelo
napis: 0; 2,85 | natrij D_1 | sredina
črta: -2,3; 0,1 -> 2,3; 0,1 | siva
črta: -1,667; 0,1 -> -1,667; 0,9 | zelena debelo
črta: -1; 0,1 -> -1; 0,9 | zelena debelo
črta: -0,333; 0,1 -> -0,333; 0,9 | zelena debelo
črta: 0,333; 0,1 -> 0,333; 0,9 | zelena debelo
črta: 1; 0,1 -> 1; 0,9 | zelena debelo
črta: 1,667; 0,1 -> 1,667; 0,9 | zelena debelo
napis: 0; 1,25 | natrij D_2 | sredina
napis: -1; -0,2 | −1 | sredina
napis: 0; -0,2 | 0 | sredina
napis: 1; -0,2 | 1 | sredina
napis: 0; -0,55 | premik v enotah μB·B | sredina
podnapis: Vse višine so enake: slika kaže lege, ne jakosti
:::

Slika kaže vse komponente, ki jih vidimo pravokotno na polje. Razcep na več kot tri črte so imenovali **anomalni Zeemanov pojav**, ker ga stara teorija ni znala razložiti. V resnici je anomalen le po imenu: normalen je poseben primer s $S = 0$ v obeh stanjih.

:::premisli
V zelo močnem polju, ko je $\mu_BB$ mnogo večji od razmika fine strukture, se natrijev vzorec poenostavi v tri skupine črt. Zakaj spin takrat skoraj ne vpliva več na lego črt?
---
Močno polje spin in tir razveže: vsak se postavi glede na polje zase, energija je približno $\mu_BB(m + 2m_s)$. Električni dipolni prehod spina ne obrne, zato je $m_s$ pred prehodom in po njem enak in se člen $2m_s$ v razliki odšteje. Ostane $\mu_BB\,\Delta m$ z $\Delta m = 0, \pm1$, torej normalna trojica; majhne razlike znotraj skupin so ostanek sklopitve spina s tirom.
:::

## Rešeni primeri

V primerih so $hcR_\infty = 13{,}6057\,\mathrm{eV}$; $1\,\mathrm{eV} \leftrightarrow 8065{,}54\,\mathrm{cm^{-1}}$; $k_B = 8{,}61733 \cdot 10^{-5}\,\mathrm{eV/K}$; $\mu_B/(hc) = 0{,}466864\,\mathrm{cm^{-1}/T}$ in $\mu_B/h = 13{,}9962\,\mathrm{GHz/T}$.

### Primer 1 (lažji): zakaj je v celici $\mathrm{K^+}$ in ne $\mathrm{K^{2+}}$

Prvi dve ionizacijski energiji kalija sta $4{,}341$ in $31{,}63\,\mathrm{eV}$. Zapiši konfiguraciji $\mathrm K$ in $\mathrm{K^+}$, izračunaj efektivna naboja za odvzeta elektrona in razloži skok.

**Podatki:** $Z = 19$, $E_1 = 4{,}341\,\mathrm{eV}$, $E_2 = 31{,}63\,\mathrm{eV}$
**Iščemo:** konfiguraciji, $Z_{\mathrm{ef}}$ za oba elektrona

:::formula
$Z_{\mathrm{ef}} = n\sqrt{\dfrac{E_{\mathrm v}}{hcR_\infty}}$
:::

**Rešitev:**

1. Podlupine po vrsti sprejmejo $2 + 2 + 6 + 2 + 6 = 18$ elektronov, devetnajsti gre v $4\mathrm s$: $\mathrm K$ je $[\mathrm{Ar}]\,4\mathrm s$, $\mathrm{K^+}$ je $[\mathrm{Ar}]$, torej $\dots3\mathrm s^2\,3\mathrm p^6$.
2. Prvi elektron ($n = 4$): $4\sqrt{4{,}341/13{,}6057} \approx 2{,}26$.
3. Drugi elektron ($n = 3$): $3\sqrt{31{,}63/13{,}6057} \approx 4{,}57$.
4. Razmerje energij je $31{,}63/4{,}341 \approx 7{,}29$.
5. Odgovor: drugi elektron je iz nižje lupine in čuti dvakrat večji efektivni naboj, zato je vezan sedemkrat močneje. Privlak vode ali sosednjih ionov poplača prvi odvzem, drugega v običajni kemiji ne.

### Primer 2: natrij in kalij v plamenu

Raztopino razpršimo v plamen s temperaturo $2200\,\mathrm K$ (izbrana vrednost) in merimo svetlobo atomov. (a) Iz nivojev $16\,956{,}17$ in $16\,973{,}37\,\mathrm{cm^{-1}}$ izračunaj valovni dolžini natrijevih črt v vakuumu. (b) Kolikšno je v ravnovesju razmerje števila atomov v $3\mathrm p$ in $3\mathrm s$? (c) Kalijeva nivoja $4\mathrm p$ sta pri $12\,985{,}19$ in $13\,042{,}90\,\mathrm{cm^{-1}}$. Kolikšno je razmerje pri kaliju?

**Podatki:** $T = 2200\,\mathrm K$, nivoji v besedilu, degeneracija $2J + 1$
**Iščemo:** $\lambda_1$, $\lambda_2$, $N^*/N$ za oba elementa

:::formula
$\lambda = \dfrac{1}{\tilde\nu}$, $\quad \dfrac{N^*}{N} = \dfrac{\sum_J(2J + 1)\,\mathrm e^{-E_J/(k_BT)}}{2}$
:::

**Rešitev:**

1. (a) $\dfrac{10^7}{16\,956{,}17} \approx 589{,}756$ in $\dfrac{10^7}{16\,973{,}37} \approx 589{,}158$ (v $\mathrm{nm}$). V zraku sta zaradi lomnega količnika $1{,}000277$ vrednosti $589{,}592$ in $588{,}995\,\mathrm{nm}$.
2. (b) $k_BT = 8{,}61733 \cdot 10^{-5} \cdot 2200 \approx 0{,}18958$ (v $\mathrm{eV}$). Energiji nivojev sta $2{,}1023$ in $2{,}1044\,\mathrm{eV}$.
3. V ravnovesju je vsako stanje zasedeno sorazmerno z $\mathrm e^{-E/(k_BT)}$. Spodnji nivo $^2\mathrm S_{1/2}$ ima dve stanji, zgornja dve in štiri:
   $$\frac{2\,\mathrm e^{-2{,}1023/0{,}18958} + 4\,\mathrm e^{-2{,}1044/0{,}18958}}{2} \approx 4{,}55 \cdot 10^{-5}$$
4. (c) Pri kaliju sta energiji $1{,}6099$ in $1{,}6171\,\mathrm{eV}$:
   $$\frac{2\,\mathrm e^{-1{,}6099/0{,}18958} + 4\,\mathrm e^{-1{,}6171/0{,}18958}}{2} \approx 6{,}00 \cdot 10^{-4}$$
5. Odgovor: natrijevi črti sta pri $589{,}76$ in $589{,}16\,\mathrm{nm}$ v vakuumu. Vzbujen je le vsak dvaindvajsettisoči natrijev atom, pri kaliju približno vsak tisoč sedemstoti. Ker so skoraj vsi atomi v osnovnem stanju, je merjenje *absorpcije* svetlobe manj občutljivo na temperaturo plamena kot merjenje izsevane svetlobe.

### Primer 3 (izpitna raven): natrijevi črti v magnetu

Natrijevo svetilko postavimo v polje $0{,}500\,\mathrm T$. (a) Izračunaj $g_J$ za vse tri nivoje. (b) Poišči premike vseh komponent črt $\mathrm D_1$ in $\mathrm D_2$ v $\mathrm{GHz}$. (c) Kako širok je v nanometrih razcep $\mathrm D_2$ v primerjavi z razmikom črt $0{,}597\,\mathrm{nm}$? (d) Pri katerem polju bi bila $\mu_BB$ in razmik fine strukture $17{,}20\,\mathrm{cm^{-1}}$ enaka? Hiperfino strukturo (drobni razcep zaradi spina jedra) zanemari.

**Podatki:** $B = 0{,}500\,\mathrm T$, $\lambda = 588{,}995\,\mathrm{nm}$, $c = 2{,}99792 \cdot 10^8\,\mathrm{m/s}$
**Iščemo:** $g_J$, premiki, $\Delta\lambda$, $B$

:::formula
$\Delta\nu = (g'M' - gM)\,\dfrac{\mu_BB}{h}$, $\quad \Delta M = 0, \pm1$, $\quad \Delta\lambda = \dfrac{\lambda^2}{c}\,\Delta\nu$
:::

**Rešitev:**

1. (a) Za $^2\mathrm S_{1/2}$ je $L = 0$ in $g = 2$. Za $^2\mathrm P_{1/2}$ je $g' = 1 + \dfrac{0{,}75 + 0{,}75 - 2}{2 \cdot 0{,}75} = \dfrac{2}{3}$, za $^2\mathrm P_{3/2}$ pa $g' = 1 + \dfrac{3{,}75 + 0{,}75 - 2}{2 \cdot 3{,}75} = \dfrac{4}{3}$.
2. (b) Enota premika je $13{,}9962 \cdot 0{,}500 \approx 6{,}998$ (v $\mathrm{GHz}$).
3. $\mathrm D_1$: zgornja premika sta $\pm\frac{1}{3}$, spodnja $\pm1$. Vse štiri kombinacije so dovoljene in dajo $\pm\frac{2}{3}$, $\pm\frac{4}{3}$, torej $\pm4{,}67$ in $\pm9{,}33\,\mathrm{GHz}$.
4. $\mathrm D_2$: zgornji premiki so $\pm\frac{2}{3}$ in $\pm2$. Od osmih kombinacij dve odpadeta, ker bi bil $\Delta M = \pm2$. Ostanejo $\pm\frac{1}{3}$, $\pm1$, $\pm\frac{5}{3}$, torej $\pm2{,}33$; $\pm7{,}00$; $\pm11{,}66\,\mathrm{GHz}$.
5. (c) Skrajni komponenti $\mathrm D_2$ sta razmaknjeni za $2 \cdot 11{,}66 \approx 23{,}3$ (v $\mathrm{GHz}$):
   $$\Delta\lambda = \frac{(588{,}995 \cdot 10^{-9})^2 \cdot 23{,}33 \cdot 10^9}{2{,}99792 \cdot 10^8} \approx 2{,}70 \cdot 10^{-11}\,\mathrm m$$
6. (d) $B = \dfrac{17{,}20}{0{,}466864} \approx 36{,}8$ (v teslah).
7. Odgovor: $\mathrm D_1$ ima štiri, $\mathrm D_2$ šest komponent, skupaj deset. Razcep $0{,}027\,\mathrm{nm}$ je dvaindvajsetkrat manjši od razmika črt. Polje je približno $74$-krat manjše od $37\,\mathrm T$, zato je Landéjeva formula tu upravičena.

### Primer 4 – zdaj ti: ion železa iz hemoglobina

Prost ion $\mathrm{Fe^{2+}}$ ima konfiguracijo $[\mathrm{Ar}]\,3\mathrm d^6$. Določi osnovni nivo po Hundovih pravilih, izračunaj $g_J$ in velikost momenta $\mu = g_J\sqrt{J(J + 1)}\,\mu_B$. Primerjaj jo z momentom samih spinov, $2\sqrt{S(S + 1)}\,\mu_B$.

**Podatki:** podlupina $3\mathrm d$ ($l = 2$, pet orbital), šest elektronov
**Iščemo:** $S$, $L$, $J$, $g_J$, $\mu$

:::formula
$g_J = 1 + \dfrac{J(J + 1) + S(S + 1) - L(L + 1)}{2J(J + 1)}$
:::

**Rešitev:**

1. Pet elektronov s spinom gor zasede $m = 2, 1, 0, -1, -2$, šesti gre s spinom dol v $m = 2$. Zato je $S = \frac{5}{2} - \frac{1}{2} = 2$ in $L = 0 + 2 = 2$.
2. Podlupina je več kot napol polna, zato je $J = L + S = 4$. Nivo je $^5\mathrm D_4$.
3. Naprej sam: izračunaj $g_J$ in oba momenta.

:::premisli
Prost ion $\mathrm{Fe^{2+}}$ je v osnovnem nivoju $^5\mathrm D_4$. Kolikšna sta $g_J$ in moment $g_J\sqrt{J(J + 1)}$ v enotah $\mu_B$? Izmerjeni momenti oktaedričnih železovih(II) spojin s štirimi nesparjenimi elektroni so navadno med $5{,}0$ in $5{,}6\,\mu_B$. Kaj to pove?
---
$g_J = 1 + (20 + 6 - 6)/40 = 1{,}5$ in moment $1{,}5\sqrt{20} \approx 6{,}71\,\mu_B$. Sami spini dajo $2\sqrt 6 \approx 4{,}90\,\mu_B$. Izmerjene vrednosti so bližje spinski: v spojini električno polje sosednjih atomov razcepi orbitale $\mathrm d$ in tirni prispevek večinoma zaduši. Hundova pravila za *prost* ion v snovi torej ne veljajo nespremenjena. V hemoglobinu z vezanim kisikom so elektroni sparjeni in spojina ni paramagnetna; ta razlika omogoča slikanje delovanja možganov z magnetno resonanco.
:::

## Pogoste napake

- **»Atomi hočejo polno lupino.«** Atom nima cilja. Za $\mathrm{Na} \to \mathrm{Na^+}$ je treba energijo vložiti; ion nastane, če jo povrne okolica.
- **»$4\mathrm s$ je vedno pod $3\mathrm d$.«** V kaliju je, v $\mathrm{Sc^{2+}}$ ni. Madelungovo pravilo opisuje osnovne konfiguracije nevtralnih atomov, ne vrstnega reda odvzemanja.
- **»Vzporedni spini se privlačijo, zato prvo Hundovo pravilo.«** Magnetna sila med spinoma je premajhna. Razlika energij je električna.
- **Tretje pravilo brez pogoja.** Pri več kot napol polni podlupini je najnižji *največji* $J$. Kisik je $^3\mathrm P_2$, ogljik $^3\mathrm P_0$.
- **$g_J = 2$ za vsak elektron.** To velja pri $L = 0$. Pri $L \neq 0$ in $S \neq 0$ računamo po Landéju; $g_J$ je lahko tudi $\frac{2}{3}$.

## Povzetek

- **Paulijevo načelo:** nobena dva elektrona nimata enakih $n$, $l$, $m$, $m_s$; podlupina sprejme $2(2l + 1)$ elektronov.
- **Efektivni naboj** pove, koliko naboja elektron čuti; $\mathrm s$ prodre globlje kot $\mathrm p$ in $\mathrm d$:

$$Z_{\mathrm{ef}} = n\sqrt{\frac{E_{\mathrm v}}{hcR_\infty}}$$

- **Zapolnjevanje** po $n + l$ je pravilo za nevtralne atome z izjemami; ioni $\mathrm M^{2+}$ od skandija do cinka v osnovnem stanju nimajo elektronov $4\mathrm s$.
- **Trendi:** po periodi $E_{\mathrm i}$ praviloma raste in polmer pada, po skupini navzdol obratno.
- **Hundova pravila:** največji $S$, nato največji $L$, nato $J$ po zapolnjenosti; zapis $^{2S+1}L_J$.
- **Sklopitev spina s tirom** razcepi terme; natrijevi črti sta pri $589{,}0$ in $589{,}6\,\mathrm{nm}$.
- **Zeemanov pojav** v šibkem polju:

$$\Delta E = g_J\,\mu_BB\,M_J$$

- Pri $S = 0$ so tri črte, $\mathrm D_1$ jih da štiri, $\mathrm D_2$ šest.

## Za izpit

Znati moraš povedati:

- Paulijevo načelo v obeh oblikah in število elektronov v podlupini;
- definicijo efektivnega naboja in razlago, zakaj je $E_{n\mathrm s} < E_{n\mathrm p} < E_{n\mathrm d}$;
- vrstni red zapolnjevanja, njegove meje in primer izjeme;
- Hundova pravila s pogoji ter določitev osnovnega nivoja;
- energijo sklopitve spina s tirom, intervalno pravilo, izvor natrijeve dvojice;
- izpeljavo Landéjevega faktorja in vzorca za $\mathrm D_1$ in $\mathrm D_2$.

### Naloga 1

Titan ima osnovno konfiguracijo $[\mathrm{Ar}]\,3\mathrm d^2\,4\mathrm s^2$. (a) Koliko stanj ima $3\mathrm d^2$? Preveri, da jih termi $^3\mathrm F$, $^3\mathrm P$, $^1\mathrm G$ ($L = 4$), $^1\mathrm D$ in $^1\mathrm S$ izčrpajo. (b) Določi osnovni nivo. (c) Izmerjeni nivoji osnovnega terma so $0$; $170{,}13$ in $386{,}87\,\mathrm{cm^{-1}}$. Preveri intervalno pravilo. (d) Izračunaj $g_J$ osnovnega nivoja. Koliko sledi bi dal curek atomov v tem nivoju v Stern-Gerlachovem poskusu in kolikšna je največja projekcija momenta?

**Rešitev:**

1. (a) V podlupini $\mathrm d$ je $10$ stanj, dva elektrona lahko razporedimo na $\binom{10}{2} = 45$ načinov. Term ima $(2S + 1)(2L + 1)$ stanj: $21 + 9 + 9 + 5 + 1 = 45$.
2. (b) Največji spin je $S = 1$. Elektrona s spinom gor zasedeta $m = 2$ in $m = 1$, zato je $L = 3$. Podlupina je manj kot napol polna, $J = \lvert3 - 1\rvert = 2$. Nivo je $^3\mathrm F_2$.
3. (c) Razmika sta $E_3 - E_2 = 170{,}13$ in $E_4 - E_3 = 386{,}87 - 170{,}13 = 216{,}74$ (v $\mathrm{cm^{-1}}$). Po pravilu sta $3A$ in $4A$:
   $$A = \frac{170{,}13}{3} \approx 56{,}7\,\mathrm{cm^{-1}}$$
   $$A = \frac{216{,}74}{4} \approx 54{,}2\,\mathrm{cm^{-1}}$$
4. Vrednosti se ujemata na $5\,\%$. Sklopitev z enim $L$ in enim $S$ je pri titanu dober približek.
5. (d) $g_J = 1 + \dfrac{6 + 2 - 12}{12} = \dfrac{2}{3}$.
6. Projekcij $M_J$ je $2J + 1 = 5$, največja projekcija momenta je $\frac{2}{3} \cdot 2\,\mu_B = \frac{4}{3}\,\mu_B$.
7. Odgovor: osnovni nivo je $^3\mathrm F_2$ z $g_J = \frac{2}{3}$, curek bi dal pet sledi. Čeprav sta spina vzporedna, je moment majhen, ker je spin obrnjen nasproti tirni vrtilni količini in se njuna prispevka delno odštejeta.

### Naloga 2

V spektru Sončeve pege opazujejo železovo črto pri $630{,}25\,\mathrm{nm}$, prehod med nivojem $^5\mathrm P_1$ (spodnji) in $^5\mathrm D_0$ (zgornji). (a) Določi osnovni nivo železovega atoma, $[\mathrm{Ar}]\,3\mathrm d^6\,4\mathrm s^2$. (b) Izračunaj $g_J$ spodnjega nivoja črte. (c) Na koliko komponent se črta razcepi? Je to normalni Zeemanov pojav? (d) Skrajni komponenti sta v pegi razmaknjeni za $28{,}0\,\mathrm{pm}$ (izmišljen, a tipičen podatek). Kolikšno je magnetno polje? (e) Dopplerjeva razširitev črte je nekaj pikometrov. Zakaj za taka merjenja ne izberejo črte z $g_J = 1$ pri $300\,\mathrm{nm}$?

**Rešitev:**

1. (a) Podlupina $4\mathrm s^2$ je polna, $3\mathrm d^6$ da $S = 2$, $L = 2$, $J = 4$, torej $^5\mathrm D_4$.
2. (b) $S = 2$, $L = 1$, $J = 1$: $g_J = 1 + \dfrac{2 + 6 - 2}{4} = 2{,}5$.
3. (c) Zgornji nivo z $J = 0$ se ne cepi, spodnji na tri. Vsi trije prehodi so dovoljeni, zato nastane trojica z razmikom $2{,}5\,\mu_BB$. Videti je kot normalni pojav, a razmik ni $\mu_BB$ in spin ni nič.
4. (d) Skrajni komponenti sta razmaknjeni za $2g_J\frac{\mu_BB}{hc}$ v valovnem številu, zato je $\Delta\lambda = 2g_J\lambda^2\frac{\mu_BB}{hc}$.
5. Na teslo je to, z dolžinami v $\mathrm{cm}$:
   $$2 \cdot 2{,}5 \cdot (6{,}3025 \cdot 10^{-5})^2 \cdot 0{,}466864 \approx 9{,}272 \cdot 10^{-9}$$
   ali $92{,}7\,\mathrm{pm}$. Polje je $B = \dfrac{28{,}0}{92{,}72} \approx 0{,}302$ (v teslah).
6. (e) Zeemanov razmik v valovni dolžini je sorazmeren z $g_J\lambda^2$, Dopplerjeva širina z $\lambda$. Razmerje je sorazmerno z $g_J\lambda$ in bi bilo pri drugi črti $\frac{2{,}5 \cdot 630{,}25}{1 \cdot 300} \approx 5{,}3$-krat manjše.
7. Odgovor: osnovni nivo železa je $^5\mathrm D_4$, črta da trojico z $g_J = 2{,}5$, polje v pegi je $0{,}30\,\mathrm T$, približno šesttisočkrat močnejše od Zemljinega ($50\,\mathrm{\mu T}$).

### Naloga 3

a) Natančno navedi Paulijevo načelo in iz njega izpelji, koliko elektronov sprejme podlupina $l$. b) Utemelji, da ima zapolnjena podlupina $L = S = 0$. c) Izpelji Landéjev faktor. d) Utemelji, ali drži: »Ker se $4\mathrm s$ zapolni pred $3\mathrm d$, titan pri ionizaciji najprej izgubi elektrona $3\mathrm d$.«

**Rešitev:**

1. a) Valovna funkcija vseh elektronov, s krajem in spinom vred, pri zamenjavi poljubnih dveh spremeni predznak. Če bi bila dva neodvisna elektrona v istem stanju $n, l, m, m_s$, bi bila funkcija enaka svoji nasprotni, torej nič. Števil $m$ je $2l + 1$, števil $m_s$ je $2$, skupaj $2(2l + 1)$.
2. b) V zapolnjeni podlupini je zasedeno vsako stanje. Mogoča je ena sama razporeditev, zato imata skupni projekciji $M_L$ in $M_S$ po eno samo vrednost, vsoti $\sum m = 0$ in $\sum m_s = 0$. Če bi bil $L > 0$, bi moralo obstajati še stanje z $M_L = L \neq 0$, ki ga ni. Zato je $L = 0$ in enako $S = 0$.
3. c) $\vec\mu = -\frac{\mu_B}{\hbar}(\vec J + \vec S)$. Vzporedni del $\vec S$ je $\frac{\vec S\cdot\vec J}{J^2}\vec J$ in $\vec S\cdot\vec J = \frac{1}{2}(J^2 + S^2 - L^2)$. Z lastnimi vrednostmi $\hbar^2J(J + 1)$ in podobno za $S$, $L$ dobimo $g_J = 1 + \frac{J(J + 1) + S(S + 1) - L(L + 1)}{2J(J + 1)}$ za $J > 0$.
4. d) Ne drži. $\mathrm{Ti^{2+}}$ ima osnovno konfiguracijo $[\mathrm{Ar}]\,3\mathrm d^2$, torej odideta elektrona $4\mathrm s$. Pravilo zapolnjevanja primerja *različne nevtralne atome*, pri katerih se s številom elektronov spreminja tudi naboj jedra. Pri ionizaciji naboj jedra ostane isti, elektronov je manj, zaslanjanje je šibkejše in $3\mathrm d$ je nižje.

## Drugače: Korak za korakom s številkami

Od kod trije termi za $2\mathrm p^2$? Preštejmo stanja, brez formul.

**Korak 1: oba spina gor.** Elektrona morata imeti različna $m$. Mogoči pari so $(1, 0)$, $(1, -1)$ in $(0, -1)$, njihove vsote $M_L$ so $1, 0, -1$. To so natanko tri vrednosti za $L = 1$. Vsota spinov je $M_S = 1$, zato je $S = 1$: term $^3\mathrm P$. Parov z $M_L = 2$ ni, zato terma $^3\mathrm D$ ni.

**Korak 2: en spin gor, eden dol.** Zdaj sta $m$ poljubna, stanj je $3 \cdot 3 = 9$:

| $M_L$ | stanj | po odštetju $^3\mathrm P$ |
|---|---|---|
| $2$ | $1$ | $1$ |
| $1$ | $2$ | $1$ |
| $0$ | $3$ | $2$ |
| $-1$ | $2$ | $1$ |
| $-2$ | $1$ | $1$ |

**Korak 3: odštevanje.** Term $^3\mathrm P$ ima tudi stanja z $M_S = 0$, po eno pri $M_L = 1, 0, -1$. Ko jih odštejemo, ostane najvišji $M_L = 2$. To je $L = 2$ s spinom $0$, term $^1\mathrm D$, ki porabi po eno stanje od $2$ do $-2$.

**Korak 4: ostanek.** Ostane eno stanje z $M_L = 0$: $^1\mathrm S$.

**Preizkus.** $9 + 5 + 1 = 15$. Izmerjenih pet nivojev ogljika ima $1 + 3 + 5 + 5 + 1 = 15$ stanj.

## Drugače: Bolj natančno

**Kaj konfiguracija je.** Izhodišče je povprečno polje, ki ga ustvarijo elektroni sami. Izberemo orbitale, iz njih izračunamo polje, v tem polju nove orbitale in ponavljamo, dokler se ne umirijo. Tako dobljeno stanje je najboljši približek z eno konfiguracijo, ne pa natančno stanje. Energija posamezne orbitale je odvisna od zasedenosti drugih, zato »lestvice orbital«, ki bi veljala za vse atome, ni.

**Izmenjava.** Pri antisimetrični krajevni funkciji dveh elektronov je verjetnost za majhne medsebojne razdalje manjša. Že v prvem približku se zato energija terma z vzporednima spinoma zniža za izmenjalni integral. Natančnejši računi pokažejo, da pri vrsti atomov glavni del znižanja pride posredno: elektrona se slabše zaslanjata, se približata jedru in sta močneje vezana.

**Zakaj sme le vzporedni del.** V prostoru stanj z istim $J$ so matrični elementi vsakega vektorskega operatorja sorazmerni z matričnimi elementi $\hat{\vec J}$ (projekcijski izrek, poseben primer Wigner-Eckartovega izreka). Sorazmernostni faktor je $\langle\hat{\vec S}\cdot\hat{\vec J}\rangle/(\hbar^2J(J + 1))$. Polje meša stanja z različnimi $J$, zato formula velja le, dokler je $\mu_BB$ majhen v primerjavi z razmiki med njimi.

**Težki atomi.** Sklopitev spina s tirom z nabojem hitro raste. V težkih atomih je primerljiva z električnim odbojem med elektroni, zato $L$ in $S$ nista več dobri kvantni števili. Takrat spin in tir vsakega elektrona najprej sestavimo v $j$ in šele nato $j$ vseh elektronov v $J$ (**sklopitev jj**). $J$ ostane določen v obeh primerih.

**Spin jedra.** Moment jedra nivoje razcepi še mnogo drobneje. Osnovno stanje natrija ima tako dva hiperfina nivoja, razmaknjena za $1{,}77\,\mathrm{GHz}$. V zelo šibkih poljih velja zato Zeemanov račun s celotno vrtilno količino atoma skupaj z jedrom.

## Drugače: Uporaba v stroki

**Klinični in živilski laboratorij.** Natrij in kalij v raztopinah merijo iz svetlobe v plamenu (Primer 2) ali iz absorpcije pri njunih črtah. Kalijevi črti sta pri $766{,}49$ in $769{,}90\,\mathrm{nm}$, zato ju filter zlahka loči od natrijevih. V krvi danes natrij in kalij večinoma merijo z elektrodami.

**Atomski magnetometri.** Hlapi rubidija ali cezija imajo zunaj zapolnjenih lupin en elektron v $\mathrm s$. Laser spine uredi, nato iz njihove precesije določijo polje. Najboljši zaznajo polja možganske aktivnosti brez hlajenja na nizke temperature.

**Nadzor površin v mikroelektroniki.** Rentgenska fotoelektronska spektroskopija meri vezavne energije notranjih elektronov. Vrh $2\mathrm p$ silicija je dvojica z razmikom $0{,}6\,\mathrm{eV}$ in razmerjem ploščin približno $2 : 1$, ker imata nivoja $J = \frac{3}{2}$ in $\frac{1}{2}$ štiri in dve stanji. Kemijski premik vrha loči silicij od njegovega oksida.

**Trajni magneti.** V zlitini neodima, železa in bora za motorje železo prispeva večino momenta, neodimovi ioni pa z neničelnim $L$ in močno sklopitvijo spina s tirom držijo smer magnetizacije.

## Preveri se

? Katera trditev je pravilna?
- Natrijev atom spontano odda elektron, ker ima ion polno lupino in zato nižjo energijo.
~ Za odvzem je treba vložiti 5,14 eV. Energijo vrne šele okolica iona.
+ V kalijevem atomu je $4\mathrm s$ nižje od $3\mathrm d$, v ionu $\mathrm{Sc^{2+}}$ pa je obratno.
- Orbitala $4\mathrm s$ je v vsakem atomu in ionu nižje od $3\mathrm d$, ker ima manjši $n + l$.
~ Pravilo n + l opisuje zapolnjevanje nevtralnih atomov, ne energij v vsakem delcu.
- Železo pri nastanku $\mathrm{Fe^{2+}}$ izgubi dva elektrona $3\mathrm d$, ker sta bila dodana zadnja.
~ Ion Fe²⁺ je [Ar] 3d⁶: odideta elektrona 4s.
> Oba delca imata po en elektron zunaj $[\mathrm{Ar}]$. Večji naboj jedra $3\mathrm d$ zniža bolj kot $4\mathrm s$.

? Stolpci kažejo prvih pet zaporednih ionizacijskih energij neznanega elementa. Koliko elektronov ima v zunanji lupini?
:::risba stolpci
opis: Zaporedne ionizacijske energije v elektronvoltih. Prva je 7,6, druga 15,0, tretja 80,1, četrta 109,3 in peta 141,3.
os: energija (eV)
korak: 20
stolpec: 1. | 7,6
stolpec: 2. | 15,0
stolpec: 3. | 80,1
stolpec: 4. | 109,3
stolpec: 5. | 141,3
:::
= 2
~ 3 | Veliki skok je pred tretjim odvzemom: tretji elektron je že iz nižje lupine.
~ 1 | Drugi elektron je vezan le dvakrat močneje kot prvi. Pravi skok pride za njim.
~ 5 | Število stolpcev pove le, koliko energij je na sliki.
> Skok s $15{,}0$ na $80{,}1\,\mathrm{eV}$ pomeni, da tretji elektron izhaja iz nižje lupine. Element je magnezij.

? Študent določa osnovni nivo kisika ($2\mathrm p^4$): »(1) Trije elektroni gredo s spinom gor v $m = 1, 0, -1$, četrti s spinom dol v $m = 1$. (2) Zato je $S = 1$. (3) $L = 1$. (4) Najnižji je najmanjši $J$, torej $J = 0$ in $^3\mathrm P_0$.« Kje je napaka?
- V koraku (1): četrti elektron mora imeti spin gor.
~ Vsa tri mesta s spinom gor so zasedena; Paulijevo načelo četrtega ne dovoli.
- V koraku (2): štirje elektroni dajo $S = 2$.
~ Trije spini gor in eden dol dajo 3/2 − 1/2 = 1.
- V koraku (3): vsota je $L = 2$.
~ Vsota m je 1 + 0 − 1 + 1 = 1.
+ V koraku (4): podlupina je več kot napol polna, zato je $J = L + S = 2$.
> Osnovni nivo je $^3\mathrm P_2$, nivo $^3\mathrm P_0$ je $227\,\mathrm{cm^{-1}}$ višje.

? Primerjaj elektron natrijevega atoma, ko je v $3\mathrm s$, in ko je vzbujen v $3\mathrm d$. Kaj drži?
- Vezana sta enako močno, ker imata isti $n$.
~ To velja v vodiku. V natriju potencial zaradi notranjih elektronov ni 1/r.
- Elektron v $3\mathrm d$ je vezan močneje, ker je njegov glavni vrh bliže jedru.
~ Odloča delež ob jedru pod notranjimi elektroni. Tega ima 3d zelo malo.
+ Elektron v $3\mathrm s$ je vezan močneje, ker prodre med notranje elektrone in čuti večji naboj.
- Elektron v $3\mathrm s$ je vezan močneje, ker ima večjo vrtilno količino.
~ V stanju s je l = 0; tirne vrtilne količine nima.
> Vezavni energiji sta $5{,}14$ in $1{,}52\,\mathrm{eV}$; druga je skoraj vodikova.

? Laborant v plamenu preizkuša kalijevo sol, ki bi morala plamen obarvati vijolično. Plamen je rumen. Kaj je najverjetnejši vzrok?
- V vročem plamenu kalij odda drugi elektron in začne svetiti rumeno.
~ Za to bi potreboval 31,6 eV. Pri temperaturi plamena je kT le približno 0,2 eV.
+ Vzorec vsebuje malo natrija, katerega črti pri $589\,\mathrm{nm}$ oko dobro zazna.
- Sklopitev spina s tirom premakne kalijeve črte v rumeno.
~ Razcep je le 3,4 nm; črti ostaneta pri 766 in 770 nm.
- Plamen je prevroč, zato se valovne dolžine kalijevih črt skrajšajo.
~ Lege črt določajo nivoji atoma. Temperatura spremeni predvsem jakosti.
> Kalijevi črti pri $766$ in $770\,\mathrm{nm}$ sta na robu vidnega, za natrij pri $589\,\mathrm{nm}$ pa je oko zelo občutljivo. Zato plamen gledajo skozi modro steklo, ki rumeno zadrži.

:::simboli
n | glavno kvantno število | | –
l | tirno kvantno število enega elektrona | | –
m | magnetno kvantno število | | –
m_s | spinsko kvantno število | | –
E_{\mathrm i} | prva ionizacijska energija | | eV
E_1, E_2 | prva in druga ionizacijska energija | | eV
E_{\mathrm v} | vezavna energija elektrona | | eV
E_{n\mathrm s}, E_{n\mathrm p}, E_{n\mathrm d} | energije orbital z istim $n$ | | eV
Z | vrstno število | | –
Z_{\mathrm{ef}} | efektivni naboj v enotah osnovnega naboja | Z_{\mathrm{ef}} = n\sqrt{\frac{E_{\mathrm v}}{hcR_\infty}} | –
\sigma | zaslanjanje | \sigma = Z - Z_{\mathrm{ef}} | –
R_\infty | Rydbergova konstanta | | m^{-1}
h | Planckova konstanta | | J\,s
\hbar | reducirana Planckova konstanta | \hbar = \frac{h}{2\pi} | J\,s
c | hitrost svetlobe | | m/s
L | kvantno število skupne tirne vrtilne količine | | –
S | kvantno število skupnega spina | | –
J | kvantno število celotne vrtilne količine | J = \lvert L - S\rvert, \dots, L + S | –
M_J, M, M' | projekcija celotne vrtilne količine | | –
\vec L, \vec S, \vec J | vektorji tirne, spinske in celotne vrtilne količine | \vec J = \vec L + \vec S | J\,s
\hat L, \hat S, \hat J | operatorji vrtilnih količin | \hat J^2 = \hat L^2 + \hat S^2 + 2\hat{\vec L}\cdot\hat{\vec S} | J\,s
\hat H_{LS} | operator sklopitve spina s tirom | | eV
A | sklopitvena konstanta spina s tirom | | cm^{-1} | energija, podana z valovnim številom
E_{LS} | energija sklopitve spina s tirom | | cm^{-1}
E_J, E_{J-1} | energiji sosednjih nivojev terma | E_J - E_{J-1} = AJ | cm^{-1}
\Delta E | sprememba energije v magnetnem polju | \Delta E = g_J\mu_BBM_J | eV
g_J, g, g' | Landéjev faktor nivoja | g_J = 1 + \frac{J(J + 1) + S(S + 1) - L(L + 1)}{2J(J + 1)} | – | črtica: zgornji nivo
\vec\mu | magnetni moment | \vec\mu = -\frac{\mu_B}{\hbar}(\vec L + 2\vec S) | J/T
\mu_B | Bohrov magneton | \mu_B = \frac{e_0\hbar}{2m_e} | J/T
B | gostota magnetnega polja | | T
\lambda | valovna dolžina | \lambda = \frac{1}{\tilde\nu} | m
\tilde\nu | valovno število | \tilde\nu = \frac{1}{\lambda} | cm^{-1}
\Delta\nu | premik frekvence | | s^{-1}
\Delta\lambda | razmik valovnih dolžin | \Delta\lambda = \frac{\lambda^2}{c}\Delta\nu | m
\Delta M | sprememba projekcije pri prehodu | | –
N | število atomov v osnovnem oziroma (z zvezdico) vzbujenem stanju | | –
s, p, d | oznake za $l = 0$, $1$ in $2$ | | –
k_B | Boltzmannova konstanta | | eV/K
T | temperatura | | K
e | osnova naravnih logaritmov | | –
:::

<<RACUN
vrednost: 5.139-3.613 | 1.526
vrednost: 3*sqrt(5.13908/13.60569) | 1.8438
vrednost: 5.13908-16956.172/8065.544 | 3.0368
vrednost: 5.13908-29172.89/8065.544 | 1.5221
vrednost: 3*sqrt(3.0368/13.60569) | 1.4173
vrednost: 3*sqrt(1.5221/13.60569) | 1.0034
vrednost: 13.5983/9 | 1.5109
vrednost: 2*sqrt(47.3/13.6) | 3.730
vrednost: (2*sqrt(47.3/13.6)/(3*sqrt(5.14/13.6)))^2 | 4.090
vrednost: 47.3/5.14 | 9.202
vrednost: 21534.7/8065.544 | 2.670
vrednost: 13650.2/8065.544 | 1.6924
vrednost: 25539.32/8065.544 | 3.166
enako: 6*5/2 | 15
enako: 1+3+5+5+1 | 15
vrednost: 27.0/16.4 | 1.646
enako: (x*(x+1)-(x-1)*x)/2 | x
vrednost: (16973.37-16956.17)/8.065544 | 2.1325
vrednost: (13042.90-12985.19)/8.065544 | 7.155
enako: 1+(3/4+3/4-2)/(2*3/4) | 2/3
enako: 1+(15/4+3/4-2)/(2*15/4) | 4/3
enako: 1+(3/4+3/4-0)/(2*3/4) | 2
enako: 2/3*1/2-2*1/2 | -2/3
enako: 2/3*1/2+2*1/2 | 4/3
enako: 4/3*3/2-2*1/2 | 1
enako: 4/3*1/2-2*1/2 | -1/3
enako: 4/3*1/2+2*1/2 | 5/3
vrednost: 4*sqrt(4.341/13.6057) | 2.259
vrednost: 3*sqrt(31.63/13.6057) | 4.574
vrednost: 31.63/4.341 | 7.286
vrednost: 10^7/16956.17 | 589.756
vrednost: 10^7/16973.37 | 589.158
vrednost: 589.756/1.000277 | 589.593
vrednost: 0.0000861733*2200 | 0.18958
vrednost: (2*exp(-2.1023/0.18958)+4*exp(-2.1044/0.18958))/2*10^5 | 4.549
vrednost: (2*exp(-1.6099/0.18958)+4*exp(-1.6171/0.18958))/2*10^4 | 6.001
vrednost: 13.9962*0.5 | 6.998
vrednost: 6.9981*5/3 | 11.6635
vrednost: 588.995^2*23.327/299792.458/10^3 | 0.02699
vrednost: 17.20/0.466864 | 36.84
enako: 1+(20+6-6)/40 | 3/2
vrednost: 1.5*sqrt(20) | 6.708
vrednost: 2*sqrt(6) | 4.899
enako: 10*9/2 | 45
enako: 21+9+9+5+1 | 45
vrednost: 170.13/3 | 56.71
vrednost: (386.87-170.13)/4 | 54.185
enako: 1+(6+2-12)/12 | 2/3
enako: 1+(2+6-2)/4 | 5/2
vrednost: 5*6.3025^2*0.466864 | 92.72
vrednost: 28.0/92.72 | 0.3020
vrednost: 2.5*630.25/300 | 5.252
>>
