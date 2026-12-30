---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Na dnu jezera leži jekleno breme, pod več metri vode in mulja. Čoln nad njim vleče magnetometer, ki pokaže odklon nekaj deset nanotesel. To je približno tisočina Zemljinega polja, a dovolj, da potapljači vedo, kje iskati.

Nekaj sto kilometrov više leti satelit s podobnim merilnikom. Meri polje, ki izvira pretežno iz tekočega jedra Zemlje, tisoče kilometrov globoko. Kako natanko tam tečejo tokovi, ne ve nihče.

Merilnika gledata na videz povsem različna vira. Zapisa pa imata skupno zgradbo: polje obeh je v prvem približku določeno z **enim samim vektorjem** in pada s tretjo potenco razdalje. Pokazali bomo, zakaj podrobnosti toka od daleč izginejo. Videli bomo tudi, zakaj je odklon nad bremenom odvisen predvsem od njegove velikosti in oblike in le malo od vrste jekla.

## Razlaga

Magnetno polje ravnega vodnika, krožne zanke in dolge tuljave že poznaš. Zdaj iščemo polje **poljubne** stacionarne porazdelitve toka, v praznem prostoru in v snovi.

### Slika: zanka od blizu in od daleč

Risba kaže silnice zanke v ravnini, ki vsebuje njeno os. V križcu tok teče v ravnino risbe, v piki iz nje.

:::risba skica
opis: Prerez krožne zanke s polmerom 1. Leva točka zanke je pika (tok iz ravnine risbe), desna je križec (tok v ravnino). Skozi sredino zanke gredo silnice navzgor, zunaj zanke navzdol. Ob vsakem prerezu vodnika je sklenjena silnica v obliki malo stisnjenega kroga, širše silnice pa se iz zanke razprejo kot pri dipolu.
območje: -3,3; -2,3 .. 3,3; 2,3
enota: 44
črta: 0; -2,2 -> 0; 2,2 | modra
črta: 0,81; -2,21 -> 0,67; -1,91 -> 0,55; -1,60 -> 0,43; -1,29 -> 0,34; -0,98 -> 0,26; -0,66 -> 0,22; -0,33 -> 0,20; 0 -> 0,22; 0,33 -> 0,26; 0,66 -> 0,34; 0,98 -> 0,43; 1,29 -> 0,55; 1,60 -> 0,67; 1,91 -> 0,81; 2,21 | modra
črta: -0,81; -2,21 -> -0,67; -1,91 -> -0,55; -1,60 -> -0,43; -1,29 -> -0,34; -0,98 -> -0,26; -0,66 -> -0,22; -0,33 -> -0,20; 0 -> -0,22; 0,33 -> -0,26; 0,66 -> -0,34; 0,98 -> -0,43; 1,29 -> -0,55; 1,60 -> -0,67; 1,91 -> -0,81; 2,21 | modra
črta: 3,21; -1,63 -> 2,95; -1,68 -> 2,69; -1,70 -> 2,43; -1,69 -> 2,19; -1,66 -> 1,93; -1,60 -> 1,69; -1,52 -> 1,45; -1,41 -> 1,23; -1,27 -> 1,02; -1,11 -> 0,84; -0,93 -> 0,69; -0,73 -> 0,56; -0,50 -> 0,48; -0,26 -> 0,45; 0 -> 0,48; 0,26 -> 0,56; 0,50 -> 0,69; 0,73 -> 0,84; 0,93 -> 1,02; 1,11 -> 1,23; 1,27 -> 1,45; 1,41 -> 1,69; 1,52 -> 1,93; 1,60 -> 2,19; 1,66 -> 2,43; 1,69 -> 2,69; 1,70 -> 2,95; 1,68 -> 3,21; 1,63 | modra
črta: -3,21; -1,63 -> -2,95; -1,68 -> -2,69; -1,70 -> -2,43; -1,69 -> -2,19; -1,66 -> -1,93; -1,60 -> -1,69; -1,52 -> -1,45; -1,41 -> -1,23; -1,27 -> -1,02; -1,11 -> -0,84; -0,93 -> -0,69; -0,73 -> -0,56; -0,50 -> -0,48; -0,26 -> -0,45; 0 -> -0,48; 0,26 -> -0,56; 0,50 -> -0,69; 0,73 -> -0,84; 0,93 -> -1,02; 1,11 -> -1,23; 1,27 -> -1,45; 1,41 -> -1,69; 1,52 -> -1,93; 1,60 -> -2,19; 1,66 -> -2,43; 1,69 -> -2,69; 1,70 -> -2,95; 1,68 -> -3,21; 1,63 | modra
črta: 0,70; 0 -> 0,71; 0,09 -> 0,74; 0,18 -> 0,78; 0,26 -> 0,85; 0,34 -> 0,92; 0,40 -> 0,99; 0,44 -> 1,09; 0,48 -> 1,17; 0,50 -> 1,26; 0,51 -> 1,36; 0,50 -> 1,45; 0,48 -> 1,54; 0,44 -> 1,62; 0,39 -> 1,69; 0,34 -> 1,75; 0,26 -> 1,79; 0,18 -> 1,82; 0,08 -> 1,83; 0 -> 1,82; -0,08 -> 1,79; -0,18 -> 1,75; -0,26 -> 1,69; -0,34 -> 1,62; -0,39 -> 1,54; -0,44 -> 1,45; -0,48 -> 1,36; -0,50 -> 1,26; -0,51 -> 1,17; -0,50 -> 1,09; -0,48 -> 0,99; -0,44 -> 0,92; -0,40 -> 0,85; -0,34 -> 0,78; -0,26 -> 0,74; -0,18 -> 0,71; -0,09 -> 0,70; 0 | modra
črta: -0,70; 0 -> -0,71; 0,09 -> -0,74; 0,18 -> -0,78; 0,26 -> -0,85; 0,34 -> -0,92; 0,40 -> -0,99; 0,44 -> -1,09; 0,48 -> -1,17; 0,50 -> -1,26; 0,51 -> -1,36; 0,50 -> -1,45; 0,48 -> -1,54; 0,44 -> -1,62; 0,39 -> -1,69; 0,34 -> -1,75; 0,26 -> -1,79; 0,18 -> -1,82; 0,08 -> -1,83; 0 -> -1,82; -0,08 -> -1,79; -0,18 -> -1,75; -0,26 -> -1,69; -0,34 -> -1,62; -0,39 -> -1,54; -0,44 -> -1,45; -0,48 -> -1,36; -0,50 -> -1,26; -0,51 -> -1,17; -0,50 -> -1,09; -0,48 -> -0,99; -0,44 -> -0,92; -0,40 -> -0,85; -0,34 -> -0,78; -0,26 -> -0,74; -0,18 -> -0,71; -0,09 -> -0,70; 0 | modra
puščica: 0; 1,2 -> 0; 1,75 |  | desno | modra
puščica: 1,83; 0,1 -> 1,83; -0,2 |  | desno | modra
puščica: -1,83; 0,1 -> -1,83; -0,2 |  | levo | modra
krog: 1; 0 | 0,13 | oranžna
krog: -1; 0 | 0,13 | oranžna
črta: 0,91; -0,09 -> 1,09; 0,09 | oranžna
črta: 0,91; 0,09 -> 1,09; -0,09 | oranžna
točka: -1; 0 |  | nad | oranžna
napis: 2,55; 0 | tok I | sredina
podnapis: Silnice krožne zanke v ravnini skozi njeno os
:::

Dve lastnosti vidimo takoj. Silnice nikjer ne izvirajo in ne poniknejo, vrtinčijo pa se okoli mest, kjer teče tok. To sta vsebini obeh osnovnih enačb.

### Enačbi in pogoj zanju

Tok opišemo z **gostoto toka** $\vec j(\vec r)$: skozi ploskev $\Sigma$ teče tok $I = \int_\Sigma\vec j\cdot\mathrm d\vec a$. Z $\mathrm d\vec a$ označujemo element ploskve, ker črka $\vec A$ pripada potencialu.

**Osnovna zakona magnetostatike** za prazen prostor s tokovi sta

$$\nabla\cdot\vec B = 0$$

$$\nabla\times\vec B = \mu_0\vec j$$

Drugi je **Amperov zakon v diferencialni obliki**. Divergenca rotorja je nič, zato zakon zahteva

$$\nabla\cdot\vec j = 0$$

To je **pogoj stacionarnosti**: naboj se nikjer ne kopiči. Kjer ni izpolnjen, Amperov zakon v tej obliki ne velja.

### Vektorski potencial

Polje brez divergence v vsem prostoru lahko zapišemo kot rotor drugega polja:

$$\vec B = \nabla\times\vec A$$

**Definicija.** $\vec A$ je **vektorski potencial** magnetnega polja (enota $\mathrm{T\,m}$).

Potencial ni enoličen. Rotor gradienta je nič, zato $\vec A' = \vec A + \nabla\chi$ s poljubno dvakrat zvezno odvedljivo funkcijo $\chi$ da isto polje $\vec B$. Zamenjavi pravimo **umeritvena transformacija**. Prostost izkoristimo in izberemo **Coulombovo umeritev**

$$\nabla\cdot\vec A = 0$$

To je mogoče: če prvotni $\vec A$ pogoja ne izpolnjuje, poiščemo $\chi$, ki reši Poissonovo enačbo $\nabla^2\chi = -\nabla\cdot\vec A$.

Vstavimo potencial v Amperov zakon. Ker je $\nabla\times(\nabla\times\vec A) = \nabla(\nabla\cdot\vec A) - \nabla^2\vec A$, ostane

$$\nabla^2\vec A = -\mu_0\vec j$$

V kartezičnih komponentah so to tri Poissonove enačbe, kot v elektrostatiki. Tudi rešitev je enaka.

**Izrek.** Naj bo $\vec j$ gladka, različna od nič le na omejenem območju, in $\nabla\cdot\vec j = 0$. Potem je

$$\vec A(\vec r) = \frac{\mu_0}{4\pi}\int\frac{\vec j(\vec r\,')}{\lvert\vec r - \vec r\,'\rvert}\,\mathrm dV'$$

potencial v Coulombovi umeritvi, njegovo polje pa

$$\vec B(\vec r) = \frac{\mu_0}{4\pi}\int\frac{\vec j(\vec r\,')\times(\vec r - \vec r\,')}{\lvert\vec r - \vec r\,'\rvert^3}\,\mathrm dV'$$

Druga formula je **Biot-Savartov zakon**. To je edina rešitev obeh zakonov, ki v neskončnosti pojema proti nič.

**Dokaz.** Označimo $\vec R = \vec r - \vec r\,'$. Vsaka komponenta $\vec A$ reši Poissonovo enačbo. Preveriti moramo umeritev:

- $\nabla\cdot\dfrac{\vec j(\vec r\,')}{R} = \vec j\cdot\nabla\dfrac{1}{R} = -\vec j\cdot\nabla'\dfrac{1}{R}$, ker je $R$ odvisen le od razlike.
- Zaradi $\nabla'\cdot\vec j = 0$ je to enako $-\nabla'\cdot\dfrac{\vec j}{R}$.
- Integral po prostoru prevedemo z Gaussovim izrekom na ploskev zunaj tokov, kjer je $\vec j = 0$. Torej je $\nabla\cdot\vec A = 0$.

Polje dobimo z rotorjem: $\nabla\times\dfrac{\vec j(\vec r\,')}{R} = \nabla\dfrac{1}{R}\times\vec j = -\dfrac{\vec R}{R^3}\times\vec j = \dfrac{\vec j\times\vec R}{R^3}$.

Razlika dveh rešitev ima divergenco in rotor enaka nič, zato je vsaka njena komponenta harmonična. Harmonična funkcija, ki v neskončnosti pojema proti nič, je povsod nič. $\blacksquare$

Za tanek vodnik zamenjamo $\vec j\,\mathrm dV'$ z $I\,\mathrm d\vec l\,'$ in dobimo obliko, ki jo poznaš.

### Kdaj Amperov zakon določi polje

Diferencialno obliko integriramo po ploskvi $\Sigma$ z robom $C$ in uporabimo Stokesov izrek:

$$\oint_C\vec B\cdot\mathrm d\vec l = \mu_0\int_\Sigma\vec j\cdot\mathrm d\vec a$$

Zakon velja za vsako sklenjeno pot. Zaradi $\nabla\cdot\vec j = 0$ je vseeno, katero ploskev napnemo nanjo. Da pa bi iz enega števila dobili polje, mora biti $B$ na poti znan do ene neznanke. To zagotovi simetrija.

**Pravilo o zrcaljenju.** Če se porazdelitev toka pri zrcaljenju čez ravnino ne spremeni, je $\vec B$ v točkah te ravnine pravokoten nanjo. Razlog je vektorski produkt: zrcaljenje, ki tok ohrani, pri $\vec B$ obrne komponenti v ravnini in ohrani pravokotno.

- **Dolg raven valj** z osno simetričnim tokom vzdolž osi: pot je krožnica s polmerom $s$, $B = \dfrac{\mu_0I_{\mathrm{ob}}}{2\pi s}$.
- **Dolga tuljava** z $n$ ovoji na meter: zunaj je polje zanemarljivo, pot je pravokotnik čez steno, znotraj je $B = \mu_0nI$.
- **Velika ravnina** s tokom $K$ na širino: pot je pravokotnik čez ravnino, $B = \tfrac{1}{2}\mu_0K$.

Tu je $s$ razdalja od osi, $I_{\mathrm{ob}}$ objeti tok, $K$ pa **gostota površinskega toka** v $\mathrm{A/m}$. Pri dolgem ravnem vodniku integral za $\vec A$ divergira, ker tok ni omejen. Potencial kljub temu obstaja: $A_z = -\dfrac{\mu_0I}{2\pi}\ln\dfrac{s}{s_0}$ s poljubno razdaljo $s_0$.

:::premisli
Ravna žica s končno dolžino vodi tok $I$. Na simetrali žice je polje po Biot-Savartovem zakonu manjše od $\mu_0I/(2\pi s)$, čeprav krožnica okoli žice objame ves tok $I$. Zakaj Amperov zakon tu odpove?
---
Kos žice sam zase ni stacionarna porazdelitev toka: na koncih se kopiči naboj, zato $\nabla\cdot\vec j \neq 0$. Napnemo lahko ploskev, ki gre mimo konca žice in je tok ne prebada, zato »objeti tok« sploh ni določen. Biot-Savartova formula da za kos le prispevek k polju. Ko tokokrog sklenemo, se ujemata obe poti.
:::

### Od daleč vsaka zanka postane dipol

Točka opazovanja naj bo daleč od omejenega toka, $r \gg r'$. Razvijemo $\dfrac{1}{\lvert\vec r - \vec r\,'\rvert} \approx \dfrac{1}{r} + \dfrac{\vec r\cdot\vec r\,'}{r^3}$.

Prvi člen da $\int\vec j\,\mathrm dV'$. Ker je $j_i = \nabla'\cdot(x_i'\,\vec j)$, je ta integral po Gaussovem izreku nič: magnetnega »naboja« ni. Podobno iz $\nabla'\cdot(x_i'x_l'\,\vec j) = x_l'j_i + x_i'j_l$ sledi, da je $\int(x_l'j_i + x_i'j_l)\,\mathrm dV' = 0$. V drugem členu simetrični del zato odpade. Ostane antisimetrični, ki ga zaradi $(\vec r\,'\times\vec j)\times\vec r = (\vec r\cdot\vec r\,')\,\vec j - (\vec r\cdot\vec j)\,\vec r\,'$ zapišemo z vektorskim produktom:

$$\int(\vec r\cdot\vec r\,')\,\vec j\,\mathrm dV' = \vec m\times\vec r$$

**Definicija.** **Magnetni dipolni moment** toka je

$$\vec m = \frac{1}{2}\int\vec r\,'\times\vec j\,\mathrm dV'$$

Za ravno zanko s ploščino $S$ je $m = IS$, smer da pravilo desne roke. Potencial in polje dipola sta

$$\vec A = \frac{\mu_0}{4\pi}\frac{\vec m\times\vec r}{r^3}$$

$$\vec B = \frac{\mu_0}{4\pi}\frac{3(\vec m\cdot\hat r)\hat r - \vec m}{r^3}$$

kjer je $\hat r = \vec r/r$. Na osi dipola je polje dvakrat močnejše kot na enaki razdalji v ekvatorialni ravnini. Pri $\vec m = 0$ prevlada naslednji neničelni člen, ki pada še hitreje.

### Sila in navor

Na tok v zunanjem polju deluje sila $\vec F = \int\vec j\times\vec B\,\mathrm dV$. V homogenem polju je zaradi $\int\vec j\,\mathrm dV = 0$ skupna sila na sklenjen tok nič. Ostane **navor**

$$\vec\tau = \vec m\times\vec B$$

V nehomogenem polju na majhen dipol deluje sila, pri kateri v odvodu $\vec m$ držimo stalen:

$$\vec F = \nabla(\vec m\cdot\vec B)$$

Navor in sila sledita iz potencialne energije $W_p = -\vec m\cdot\vec B$ dipola s stalnim momentom. Tak dipol se skuša obrniti v smer polja in, že obrnjen, zdrsniti tja, kjer je polje močnejše.

### Snov: $\vec B$, $\vec H$ in $\vec M$

**Magnetizacija** $\vec M$ je magnetni moment na prostornino (enota $\mathrm{A/m}$). Kos snovi razdelimo na dipole $\vec M\,\mathrm dV'$ in seštejemo njihove potenciale. Z integracijo po delih dobimo potencial dveh porazdelitev toka, **vezanih tokov**:

$$\vec j_{\mathrm{vez}} = \nabla\times\vec M$$

$$\vec K_{\mathrm{vez}} = \vec M\times\hat n$$

Drugi teče po površini, $\hat n$ je zunanja normala. Slika je preprosta: tokovne zančice sosedov se v notranjosti enakomerno namagnetenega kosa izničijo, ob robu pa ostane neizničen obhodni tok.

Amperov zakon zapišemo z vsemi tokovi, $\nabla\times\vec B = \mu_0(\vec j_{\mathrm{pr}} + \nabla\times\vec M)$, kjer so $\vec j_{\mathrm{pr}}$ **prosti tokovi**, ki jih poganjamo po vodnikih.

**Definicija.** **Magnetna poljska jakost** je

$$\vec H = \frac{\vec B}{\mu_0} - \vec M$$

Zanjo velja $\nabla\times\vec H = \vec j_{\mathrm{pr}}$ oziroma $\oint\vec H\cdot\mathrm d\vec l = I_{\mathrm{pr}}$. Rotor $\vec H$ torej določajo le prosti tokovi. Divergenca pa ni nujno nič: $\nabla\cdot\vec H = -\nabla\cdot\vec M$.

V **linearni izotropni** snovi je $\vec M = \chi\vec H$ in $\vec B = \mu_0\mu_r\vec H$ z $\mu_r = 1 + \chi$.

- **Diamagnetna** snov se namagneti proti polju, navadno zelo šibko: voda ima $\chi = -9{,}0 \cdot 10^{-6}$.
- **Paramagnetna** snov se šibko namagneti v smeri polja, $\chi$ je pozitivna in navadno majhna.
- **Feromagnetna** snov se namagneti močno; $\chi$ ni stalna, pojavita se nasičenje in histereza.

Vrednost za vodo velja pri $20\,^\circ\mathrm C$. Za feromagnetno snov je $\chi$ le približek pri šibkem polju. Trajni magnet ima $\vec M$ tudi brez zunanjega polja, zato zanj zveza $\vec M = \chi\vec H$ ne velja.

### Na meji dveh snovi

Normala $\hat n$ naj kaže iz snovi 1 v snov 2. Zakona uporabimo na nizki škatlici in na ozki zanki, ki segata čez mejo:

$$\hat n\cdot(\vec B_2 - \vec B_1) = 0$$

$$\hat n\times(\vec H_2 - \vec H_1) = \vec K_{\mathrm{pr}}$$

Pravokotna komponenta $\vec B$ je zvezna. Tangencialna komponenta $\vec H$ je zvezna, če po meji ne teče prosti površinski tok.

### Razmagnetenje

Krogla s polmerom $R$ je enakomerno namagnetena z $\vec M$ v smeri $z$. Prostih tokov ni, zato je $\nabla\times\vec H = 0$ in $\vec H = -\nabla\psi$, kjer **magnetni skalarni potencial** $\psi$ znotraj in zunaj krogle reši Laplaceovo enačbo.

**Izpeljava.** Poskusimo z najpreprostejšo obliko: znotraj $\psi = Cz$, zunaj dipol $\psi = CR^3z/r^3$. Na površini sta potenciala enaka, zato je tangencialna $\vec H$ zvezna. Normalna komponenta $\vec B$ je znotraj $\mu_0(M - C)\cos\vartheta$, zunaj $2\mu_0C\cos\vartheta$; $\vartheta$ je kot od osi. Enaki sta pri $C = M/3$. Našli smo rešitev, ki izpolni vse pogoje in v neskončnosti pojema; druge ni. Zato je v krogli

$$\vec H = -\frac{1}{3}\vec M$$

$$\vec B = \frac{2}{3}\mu_0\vec M$$

zunaj pa polje natanko dipolno z $m = \frac{4\pi}{3}R^3M$, že od površine naprej. $\blacksquare$

Polje $\vec H$ v krogli kaže **proti** magnetizaciji. Imenujemo ga **razmagnetilno polje**. V elipsoidu z enakomerno magnetizacijo vzdolž ene od glavnih osi je homogeno, v zunanjem polju $H_0$ pa velja

$$H = H_0 - NM$$

**Razmagnetilni faktor** $N$ je odvisen od oblike; vsota po treh glavnih oseh je $1$.

| Oblika | Smer $\vec M$ | $N$ |
|---|---|---|
| krogla | poljubna | $\frac{1}{3}$ |
| dolga palica | vzdolž, prečno | $0$, $\frac{1}{2}$ |
| tanka plošča | pravokotno | $1$ |

V linearni snovi iz $M = \chi H$ sledi

$$M = \frac{\chi H_0}{1 + N\chi}$$

Pri $N\chi \gg 1$ je $M \approx H_0/N$: magnetizacijo določa oblika, ne snov.

:::premisli
Jekleni krogli z $\mu_r = 300$ in brez trajne magnetizacije zamenjamo jeklo z drugim, ki ima $\mu_r = 3000$. Za koliko se poveča odklon, ki ga krogla v Zemljinem polju povzroči nad seboj?
---
Za manj kot odstotek. Pri krogli je $M = 3\frac{\mu_r - 1}{\mu_r + 2}H_0$. Ulomek je v prvem primeru $0{,}990$, v drugem $0{,}999$. Desetkrat bolj dovzetna snov ima približno desetkrat manjši $H$ v notranjosti, $M$ pa ostane skoraj $3H_0$.
:::

Kaj pa oblika? Kroglo iz jekla z $\mu_r = 300$ v mislih preoblikujemo v podolgovat elipsoid z razmerjem osi $5 : 1$ in enako prostornino, polje je vzdolž njegove osi. Najprej napovej odklon $2{,}00\,\mathrm m$ nad središčem in zapelji čoln čez telo. Nato pri isti obliki spreminjaj $\mu_r$, potem pa pri istem $\mu_r$ obliko. Bodi pozoren, pri kateri obliki se zamenjava snovi najbolj pozna, in to razloži s produktom $N\chi$.

:::skica oblika-in-jeklo/odklon
opis: Interaktivna skica. Levo je jekleno telo v Zemljinem polju 48,3 mikrotesla s silnicami skozi telo, desno graf odklona, ki ga izmeri magnetometer na čolnu 2 m nad središčem telesa. Učenec izbere obliko od plošče 1 : 5 prek krogle do palice 5 : 1 z enako prostornino in relativno permeabilnost od 30 do 3000, napove odklon in zapelje čoln. Krogla da pri 300 odklon 40,3 nT, pri 3000 pa 40,7 nT; palica 5 : 1 da 243 in 256 nT, plošča 1 : 5 obakrat približno 18 nT.
:::

### Energija magnetnega polja

Pri povečevanju toka se inducira električno polje $\vec E$, vir mora proti njemu (poleg Joulovih izgub) opraviti delo z močjo $-\int\vec j_{\mathrm{pr}}\cdot\vec E\,\mathrm dV$. Vstavimo $\vec j_{\mathrm{pr}} = \nabla\times\vec H$, integriramo po delih in uporabimo indukcijski zakon $\nabla\times\vec E = -\partial\vec B/\partial t$. Pri počasnih spremembah in omejenem viru je delo

$$\delta W = \int\vec H\cdot\delta\vec B\,\mathrm dV$$

V linearni snovi seštejemo prispevke od nič do končnega polja:

$$W = \frac{1}{2}\int\vec H\cdot\vec B\,\mathrm dV = \frac{1}{2}\int\vec j_{\mathrm{pr}}\cdot\vec A\,\mathrm dV$$

Gostota energije v praznem prostoru je $w = \dfrac{B^2}{2\mu_0}$. Za eno zanko je $W = \frac{1}{2}LI^2$, kar je priročna pot do induktivnosti $L$. Silo na pomičen del dobimo iz majhnega premika: pri **stalnem pretoku** vir ne dela in je $F_x = -\partial W/\partial x$; pri **stalnem toku** v linearnem sistemu opravi vir dvojno delo in je $F_x = +\partial W/\partial x$. Sila je v obeh primerih ista.

## Rešeni primeri

Povsod je $\mu_0 = 1{,}25664 \cdot 10^{-6}\,\mathrm{V\,s/(A\,m)}$, torej $\mu_0/(4\pi) = 1{,}00000 \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$.

### Primer 1 (lažji): Zemlja kot dipol

Dipolni del Zemljinega polja (model IGRF-14, epoha 2025) ima na magnetnem ekvatorju ob površini gostoto $B_e = 29{,}73\,\mathrm{\mu T}$; polmer Zemlje v modelu je $6371{,}2\,\mathrm{km}$. (a) Kolikšen je dipolni moment? (b) Kolikšno je polje dipola nad ekvatorjem v višini $450\,\mathrm{km}$? (c) Kolikšno polje in kot pod vodoravnico napove dipol v Ljubljani, na magnetni širini $\lambda = 45{,}72^\circ$?

**Podatki:** $B_e = 29{,}73\,\mathrm{\mu T}$, $a = 6371{,}2\,\mathrm{km}$, višina $h = 450\,\mathrm{km}$, $\lambda = 45{,}72^\circ$
**Iščemo:** $m$, $B(h)$, $B(\lambda)$, naklon $\beta$

:::formula
$B_e = \dfrac{\mu_0m}{4\pi a^3}$, $\quad B = B_e\sqrt{1 + 3\sin^2\lambda}$, $\quad \tan\beta = 2\tan\lambda$
:::

**Rešitev:**

1. (a) V ekvatorialni ravnini je $\vec m\cdot\hat r = 0$, zato $m = B_ea^3/10^{-7}$. S $a^3 \approx 2{,}5862 \cdot 10^{20}$ (v $\mathrm{m^3}$) je $m \approx 7{,}69 \cdot 10^{22}\,\mathrm{A\,m^2}$.
2. (b) Polje pada kot $r^{-3}$: $29{,}73 \cdot (6371{,}2/6821{,}2)^3 \approx 24{,}2$ (v $\mathrm{\mu T}$).
3. (c) Komponenti dipola sta radialna $2B_e\sin\lambda$ in vodoravna $B_e\cos\lambda$. Njun kvadratni seštevek da drugo formulo, razmerje pa tretjo.
4. Velikost: $29{,}73 \cdot \sqrt{1 + 3 \cdot 0{,}7159^2} \approx 47{,}4$ (v $\mathrm{\mu T}$). Naklon: $\beta \approx 64{,}0^\circ$.
5. Odgovor: moment je $7{,}69 \cdot 10^{22}\,\mathrm{A\,m^2}$, v višini satelita je polje $24{,}2\,\mathrm{\mu T}$. V Ljubljani dipol napove $47{,}4\,\mathrm{\mu T}$ in $64{,}0^\circ$, celotni model IGRF pa $48{,}3\,\mathrm{\mu T}$ in $62{,}7^\circ$. Pri nas torej en vektor opiše polje na nekaj odstotkov natančno. Drugod je lahko precej slabše: na jugu Brazilije dipol napove $34\,\mathrm{\mu T}$, model IGRF pa le $22\,\mathrm{\mu T}$.

### Primer 2: breme na dnu jezera

Polna jeklena krogla s polmerom $15{,}0\,\mathrm{cm}$ leži v Zemljinem polju $48{,}3\,\mathrm{\mu T}$. Vzemi linearno snov z $\mu_r = 300$ brez trajne magnetizacije (izmišljen podatek). (a) Kolikšen moment dobi? (b) Kolikšno dodatno polje povzroči $2{,}00\,\mathrm m$ od središča v smeri Zemljinega polja? (c) Do katere razdalje jo zazna magnetometer, ki v tej smeri loči $1{,}0\,\mathrm{nT}$?

**Podatki:** $R = 0{,}150\,\mathrm m$, $B_0 = 48{,}3\,\mathrm{\mu T}$, $\mu_r = 300$, $r = 2{,}00\,\mathrm m$, prag $1{,}0\,\mathrm{nT}$
**Iščemo:** $m$, $\Delta B$, $r_{\mathrm{max}}$

:::formula
$M = \dfrac{\chi H_0}{1 + \chi/3} = 3\,\dfrac{\mu_r - 1}{\mu_r + 2}\,H_0$, $\quad \Delta B = \dfrac{\mu_0m}{2\pi r^3}$ na osi
:::

**Rešitev:**

1. (a) Zunanje polje je $H_0 = B_0/\mu_0 = 48{,}3 \cdot 10^{-6}/(1{,}25664 \cdot 10^{-6}) \approx 38{,}4$ (v $\mathrm{A/m}$).
2. Krogla je elipsoid z $N = 1/3$, zato je $M = 3 \cdot \frac{299}{302} \cdot 38{,}44 \approx 114{,}2$ (v $\mathrm{A/m}$).
3. Prostornina je $0{,}01414\,\mathrm{m^3}$, moment $m = 114{,}2 \cdot 0{,}01414 \approx 1{,}61$ (v $\mathrm{A\,m^2}$).
4. (b) Zunaj krogle je polje natanko dipolno. Na osi je $\Delta B = 2 \cdot 10^{-7} \cdot 1{,}614/2{,}00^3 \approx 4{,}035 \cdot 10^{-8}$ (v $\mathrm T$), torej $40{,}35\,\mathrm{nT}$.
5. (c) Odklon sme pasti za faktor $40{,}35$, do $1{,}0\,\mathrm{nT}$. Iz $\Delta B \propto r^{-3}$ sledi $r_{\mathrm{max}} = 2{,}00 \cdot 40{,}35^{1/3} \approx 6{,}9$ (v metrih).
6. Odgovor: moment je $1{,}61\,\mathrm{A\,m^2}$, odklon na $2\,\mathrm m$ je $40\,\mathrm{nT}$, doseg $6{,}9\,\mathrm m$. Za dvakrat večji doseg bi potrebovali osemkrat občutljivejši merilnik. Odklon zavisi od $\mu_r$ le malo, od prostornine pa sorazmerno.

### Primer 3 (izpitna raven): jekleni oklep podmorskega kabla

Po dolgi ravni žili enosmernega podmorskega kabla teče $I = 800\,\mathrm A$; povratni vodnik je daleč stran. Žila ima polmer $20\,\mathrm{mm}$, okoli nje je izolacija, od polmera $b_1 = 45\,\mathrm{mm}$ do $b_2 = 50\,\mathrm{mm}$ pa jeklen oklep z $\mu_r = 300$, po katerem ne teče prosti tok. Podatki so izmišljeni. (a) Izračunaj $H$, $B$ in $M$ ob notranjem in zunanjem robu oklepa. (b) Določi vezane tokove. (c) Ali oklep zmanjša polje na morskem dnu $1{,}0\,\mathrm m$ od osi? (d) Koliko energije na meter je v oklepu in koliko v izolaciji?

**Podatki:** $I = 800\,\mathrm A$, polmer žile $20\,\mathrm{mm}$, $b_1 = 45\,\mathrm{mm}$, $b_2 = 50\,\mathrm{mm}$, $\mu_r = 300$
**Iščemo:** $H$, $B$, $M$, vezani tokovi, $B(1{,}0\,\mathrm m)$, energiji na dolžino

:::formula
$H = \dfrac{I}{2\pi s}$, $\quad B = \mu_0\mu_rH$, $\quad \dfrac{W}{l} = \dfrac{\mu_0\mu_rI^2}{4\pi}\ln\dfrac{b_2}{b_1}$
:::

**Rešitev:**

1. (a) Simetrija je osna, prosti tok je le v žili. Amperov zakon za $\vec H$ da povsod zunaj žile $H = I/(2\pi s)$, ne glede na snov.
2. Pri $b_1$: $H = 800/(2\pi \cdot 0{,}045) \approx 2829$ (v $\mathrm{A/m}$), $B = 1{,}07\,\mathrm T$. Pri $b_2$: $H \approx 2546\,\mathrm{A/m}$, $B = 0{,}96\,\mathrm T$.
3. Magnetizacija $M = 299H$ pada od $8{,}46 \cdot 10^5$ do $7{,}61 \cdot 10^5\,\mathrm{A/m}$ in kaže v smeri kroženja okoli osi.
4. (b) $\vec M$ je sorazmerna z $1/s$ in obkroža os, zato je $\nabla\times\vec M = 0$ in vezanega toka v notranjosti oklepa ni.
5. Po notranji površini teče vezani tok $2\pi b_1M(b_1) = 299I \approx 2{,}39 \cdot 10^5$ (v $\mathrm A$) v smeri toka v žili. Po zunanji teče enak tok $2\pi b_2M(b_2) = 299I$ v nasprotni smeri.
6. (c) Vsota vezanih tokov je nič, zato je zunaj oklepa $B = 2 \cdot 10^{-7} \cdot 800/1{,}0 = 1{,}6 \cdot 10^{-4}$ (v $\mathrm T$), kot če oklepa ne bi bilo. To je dobro trikrat več od Zemljinega polja.
7. (d) Gostoto $\frac{1}{2}HB$ integriramo po kolobarju. Oklep: $10^{-7} \cdot 300 \cdot 800^2 \cdot \ln(50/45) \approx 2{,}02$ (v $\mathrm{J/m}$).
8. Izolacija: $10^{-7} \cdot 800^2 \cdot \ln(45/20) \approx 0{,}052$ (v $\mathrm{J/m}$).
9. Odgovor: jeklo okoli **ene** žile polja navzven ne zmanjša, čeprav samo vsebuje $39$-krat več energije od izolacije. Polje zunaj zmanjšamo s povratnim vodnikom tik ob žili. To je pomembno tam, kjer nas skrbi vpliv kabla na morske živali, ki magnetno polje zaznavajo.

### Primer 4 – zdaj ti: elektromagnet na odpadu

Podkvast elektromagnet z dvema poloma po $0{,}050\,\mathrm{m^2}$ dviga jekleno ploščo. V ozki reži med poloma in ploščo je polje homogeno, $B = 0{,}60\,\mathrm T$ (izmišljen podatek), $\mu_r$ jekla je zelo velik, razpršeno polje ob robu zanemari. Izpelji silo na en pol in izračunaj največjo maso plošče, ki jo magnet še drži; $g = 9{,}81\,\mathrm{m/s^2}$.

**Podatki:** $B = 0{,}60\,\mathrm T$, ploščina enega pola $S = 0{,}050\,\mathrm{m^2}$, dva pola, $g = 9{,}81\,\mathrm{m/s^2}$
**Iščemo:** sila na pol $F$, največja masa plošče

:::formula
$w = \dfrac{B^2}{2\mu_0}$, $\quad F = -\dfrac{\partial W}{\partial x}$ pri stalnem pretoku
:::

**Rešitev:**

1. Rezultat velja ne glede na to, ali tuljavo napaja vir s stalnim tokom. Zato izberemo račun pri stalnem pretoku: $B$ v reži se ob premiku ne spremeni.
2. V jeklu je $H = B/(\mu_0\mu_r)$ zelo majhen, zato je pomembna le energija v reži. Če režo razširimo za $\mathrm dx$, naraste za $\mathrm dW = \frac{B^2}{2\mu_0}S\,\mathrm dx$ na pol.
3. Naprej sam: zapiši silo, vstavi števila in ju primerjaj s težo.

:::premisli
Elektromagnet z dvema poloma po $0{,}050\,\mathrm{m^2}$ drži jekleno ploščo; v ozki reži je $B = 0{,}60\,\mathrm T$. Kolikšna je sila in največja masa plošče ($g = 9{,}81\,\mathrm{m/s^2}$)?
---
Energija z razmikom raste, zato sila ploščo privlači: $F = \dfrac{B^2S}{2\mu_0}$ na pol. S števili je $\dfrac{0{,}36 \cdot 0{,}050}{2 \cdot 1{,}25664 \cdot 10^{-6}} \approx 7{,}16 \cdot 10^3\,\mathrm N$, za oba pola $14{,}3\,\mathrm{kN}$. Največja masa je približno $1{,}46\,\mathrm t$. Neravna ploskev razširi režo, polje oslabi in sila pade s kvadratom $B$, zato v praksi računajo z veliko rezervo.
:::

## Pogoste napake

- **»Amperov zakon velja le pri simetriji.«** Velja pri vsakem stacionarnem toku. Brez simetrije iz njega le ne moremo *izluščiti* $B$, ker ga na poti ne poznamo.
- **»$B = 0$ tam, kjer zanka ne objame toka.«** Nič je cirkulacija, ne polje. Pot ob vodniku, ki ga ne objame, ima cirkulacijo nič, polje na njej pa ne.
- **»V trajnem magnetu kaže $\vec H$ v smeri $\vec B$.«** V krogli z enakomerno magnetizacijo kaže $\vec H = -\vec M/3$ nasproti $\vec B = \frac{2}{3}\mu_0\vec M$. Enako smer zagotavlja zveza $\vec B = \mu_0\mu_r\vec H$, ta pa za trajni magnet ne velja.
- **»Ker ni prostih tokov, je $\vec H = 0$.«** Iz $\nabla\times\vec H = 0$ sledi le, da je $\vec H$ gradient. Izviri $-\nabla\cdot\vec M$ na površini magneta ga ustvarijo.
- **»Velik $\mu_r$ pomeni velik $M$.«** V odprtem kosu ga omeji razmagnetilno polje: $M \approx H_0/N$. Sorazmernost z $\chi$ velja, kadar je $N\chi \ll 1$, na primer v sklenjenem obroču.

## Povzetek

- **Osnovna zakona** za stacionarni tok, $\nabla\cdot\vec j = 0$:

$$\nabla\cdot\vec B = 0$$

$$\nabla\times\vec B = \mu_0\vec j$$

- **Vektorski potencial:** $\vec B = \nabla\times\vec A$; v Coulombovi umeritvi $\nabla\cdot\vec A = 0$ je $\nabla^2\vec A = -\mu_0\vec j$. Rotor rešitve je Biot-Savartov zakon.
- **Amperov zakon** določi polje, kadar je $B$ na poti zaradi simetrije znan do ene neznanke.
- **Dipol** je prvi člen polja omejenega toka, pada kot $1/r^3$; $\vec\tau = \vec m\times\vec B$, $\vec F = \nabla(\vec m\cdot\vec B)$.
- **Snov:** vezani tok $\nabla\times\vec M$, na površini $\vec M\times\hat n$;

$$\vec H = \frac{\vec B}{\mu_0} - \vec M$$

- **Meja:** zvezna sta normalna $\vec B$ in, brez prostega površinskega toka, tangencialna $\vec H$.
- **Razmagnetenje:** $H = H_0 - NM$; za kroglo $N = \frac{1}{3}$.
- **Energija** v linearni snovi: $W = \frac{1}{2}\int\vec H\cdot\vec B\,\mathrm dV$.

## Za izpit

Znati moraš povedati:

- osnovna zakona v diferencialni in integralski obliki ter pogoj stacionarnosti;
- definicijo vektorskega potenciala, umeritveno transformacijo in izpeljavo Biot-Savartovega zakona;
- kdaj in zakaj z Amperovim zakonom izračunamo polje;
- razvoj potenciala do dipolnega člena, silo in navor na dipol;
- definicije $\vec M$, $\vec H$ in vezanih tokov ter robna pogoja z izpeljavo;
- polje enakomerno namagnetene krogle, razmagnetilni faktor in energijo polja.

### Naloga 1

Tanka krogelna lupina s polmerom $R$ in enakomerno porazdeljenim nabojem $Q$ se vrti okoli svoje osi s stalno kotno hitrostjo $\omega$. (a) Pokaži, da je njeno magnetno polje enako polju enakomerno namagnetene krogle, in določi $\vec B$ v notranjosti ter dipolni moment. (b) Izračunaj magnetno energijo v notranjosti in zunaj. (c) Primerjaj magnetno energijo z električno za $R = 10\,\mathrm{cm}$, $Q = 1{,}0\,\mathrm{\mu C}$, $\omega = 1000\,\mathrm{s^{-1}}$; $c = 2{,}998 \cdot 10^8\,\mathrm{m/s}$.

**Rešitev:**

1. (a) Gostota naboja je $\sigma_q = Q/(4\pi R^2)$, hitrost točke lupine $\omega R\sin\vartheta$. Površinski tok $\sigma_q\omega R\sin\vartheta$ teče okoli osi.
2. Krogla z magnetizacijo $\vec M$ vzdolž osi ima vezani tok $\vec M\times\hat n$ z velikostjo $M\sin\vartheta$ v isti smeri. Tokova sta enaka pri $M = \sigma_q\omega R$. Enaka porazdelitev **vseh** tokov pomeni enak $\vec B$.
3. V notranjosti je $B = \dfrac{2}{3}\mu_0\sigma_q\omega R = \dfrac{\mu_0Q\omega}{6\pi R}$, moment pa $m = \dfrac{4\pi}{3}R^3M = \dfrac{Q\omega R^2}{3}$.
4. (b) Snovi tu ni, zato je gostota energije povsod $B^2/(2\mu_0)$. Znotraj je $W_1 = \dfrac{1}{2\mu_0}\cdot\dfrac{4}{9}\mu_0^2M^2\cdot\dfrac{4\pi}{3}R^3 = \dfrac{8\pi}{27}\mu_0M^2R^3$.
5. Zunaj je $B^2 = \left(\dfrac{\mu_0m}{4\pi r^3}\right)^2(1 + 3\cos^2\vartheta)$. Povprečje $\cos^2\vartheta$ po smereh je $\frac{1}{3}$, zato je povprečje oklepaja $2$.
6. $W_2 = \dfrac{1}{2\mu_0}\left(\dfrac{\mu_0m}{4\pi}\right)^2\cdot 2\displaystyle\int_R^\infty\dfrac{4\pi r^2}{r^6}\,\mathrm dr = \dfrac{\mu_0m^2}{12\pi R^3} = \dfrac{4\pi}{27}\mu_0M^2R^3$, polovica notranje.
7. Skupaj je $W = \dfrac{4\pi}{9}\mu_0M^2R^3 = \dfrac{\mu_0m^2}{4\pi R^3} = \dfrac{\mu_0Q^2\omega^2R}{36\pi}$.
8. (c) Električna energija nabite lupine je $W_e = \dfrac{Q^2}{8\pi\varepsilon_0R}$. Z $\mu_0\varepsilon_0 = 1/c^2$ je $\dfrac{W}{W_e} = \dfrac{2}{9}\left(\dfrac{\omega R}{c}\right)^2$.
9. Pri danih podatkih je $\omega R = 100\,\mathrm{m/s}$ in razmerje $\frac{2}{9} \cdot (100/(2{,}998 \cdot 10^8))^2 \approx 2{,}5 \cdot 10^{-14}$.
10. Odgovor: v notranjosti je polje homogeno, $\mu_0Q\omega/(6\pi R)$, dve tretjini magnetne energije sta v krogli. Proti električni je zanemarljiva, dokler je obodna hitrost majhna proti svetlobni.

### Naloga 2

Valjast trajni magnet s polmerom $5{,}0\,\mathrm{mm}$ in dolžino $L = 10{,}0\,\mathrm{mm}$ je enakomerno namagneten vzdolž osi, $\mu_0M = 1{,}30\,\mathrm T$ (izmišljen podatek). (a) Izpelji $B(z)$ na osi; $z$ meri od središča. (b) Izračunaj $B$ in $H$ v središču ter na osi tik pod in tik nad čelno ploskvijo. (c) Kolikšna je napaka dipolnega približka $20\,\mathrm{mm}$ nad čelno ploskvijo?

**Rešitev:**

1. (a) $\nabla\times\vec M = 0$, na čelnih ploskvah je $\vec M\times\hat n = 0$. Ostane tok po plašču z gostoto $K = M$, torej kot pri tuljavi z $nI = M$.
2. Zanka s polmerom $a$ in tokom $M\,\mathrm dz'$ da na osi $\mathrm dB = \dfrac{\mu_0Ma^2\,\mathrm dz'}{2\left(a^2 + (z - z')^2\right)^{3/2}}$. Integral od $-L/2$ do $L/2$ zapišemo z razdaljama od čelnih ploskev, $z_1 = z + \frac{L}{2}$ in $z_2 = z - \frac{L}{2}$:
   $$\frac{2B}{\mu_0M} = \frac{z_1}{\sqrt{a^2 + z_1^2}} - \frac{z_2}{\sqrt{a^2 + z_2^2}}$$
3. (b) V središču: $B = 1{,}30 \cdot 5/\sqrt{50} \approx 0{,}919$ (v $\mathrm T$), $H = (0{,}919 - 1{,}30)/\mu_0 \approx -3{,}03 \cdot 10^5$ (v $\mathrm{A/m}$).
4. Na čelni ploskvi, $z = L/2$: $B = 0{,}65 \cdot 10/\sqrt{125} \approx 0{,}581$ (v $\mathrm T$). Vrednost je na obeh straneh enaka, ker je normalna komponenta $\vec B$ zvezna.
5. Tik pod ploskvijo je $H = (0{,}5814 - 1{,}30)/\mu_0 \approx -5{,}72 \cdot 10^5\,\mathrm{A/m}$, tik nad njo $0{,}5814/\mu_0 \approx 4{,}63 \cdot 10^5\,\mathrm{A/m}$. Skok je $M \approx 1{,}03 \cdot 10^6\,\mathrm{A/m}$.
6. (c) Pri $z = 25\,\mathrm{mm}$ je $B = 0{,}65\left(\dfrac{30}{\sqrt{925}} - \dfrac{20}{\sqrt{425}}\right) \approx 0{,}01056$ (v $\mathrm T$).
7. Dipol z $m = M\pi a^2L$ v središču da $\dfrac{\mu_0Ma^2L}{2z^3} = \dfrac{1{,}30 \cdot 25 \cdot 10}{2 \cdot 25^3} \approx 0{,}0104$ (v $\mathrm T$).
8. Odgovor: v središču je $0{,}919\,\mathrm T$, na ploskvi $0{,}581\,\mathrm T$; $H$ v magnetu kaže proti $\vec M$ in na ploskvi skoči za $M$. Dipolni približek je pri $20\,\mathrm{mm}$ nad ploskvijo premajhen le za približno $1{,}5\,\%$.

### Naloga 3

a) Iz osnovnih zakonov magnetostatike izpelji Biot-Savartov zakon in povej, kje potrebuješ $\nabla\cdot\vec j = 0$. b) Dokaži, da na omejen sklenjen tok v homogenem polju ne deluje skupna sila. c) Utemelji, ali drži: »Ker je $\nabla\cdot\vec B = 0$, tudi $\vec H$ v snovi in zunaj nje nima izvirov.«

**Rešitev:**

1. a) Iz $\nabla\cdot\vec B = 0$ sledi $\vec B = \nabla\times\vec A$. V Coulombovi umeritvi Amperov zakon preide v $\nabla^2\vec A = -\mu_0\vec j$, rešitev je $\vec A = \frac{\mu_0}{4\pi}\int\frac{\vec j}{R}\,\mathrm dV'$.
2. Stacionarnost potrebujemo dvakrat: brez nje Amperov zakon ni skladen sam s seboj, rešitev pa ne izpolni pogoja $\nabla\cdot\vec A = 0$.
3. Z $\nabla\frac{1}{R} = -\frac{\vec R}{R^3}$ je $\nabla\times\frac{\vec j}{R} = \frac{\vec j\times\vec R}{R^3}$. Integral je Biot-Savartov zakon.
4. b) $\vec F = \left(\int\vec j\,\mathrm dV\right)\times\vec B$, ker je $\vec B$ stalen. Komponenta integrala je $\int j_i\,\mathrm dV = \int\nabla\cdot(x_i\vec j)\,\mathrm dV$, kar je po Gaussovem izreku pretok $x_i\vec j$ skozi ploskev zunaj toka, torej nič.
5. c) Trditev ne drži. $\nabla\cdot\vec H = -\nabla\cdot\vec M$. Protiprimer je namagnetena krogla: $\vec H$ je znotraj $-\vec M/3$, normalna komponenta pa na površini skoči. Trditev drži v homogeni linearni snovi, kjer je $\vec H = \vec B/(\mu_0\mu_r)$, ne pa na njeni meji.

## Drugače: Z analogijo

Elektrostatika in magnetostatika imata sorodne enačbe, le da sta izvir in vrtinec zamenjala vlogi.

| | Električno | Magnetno |
|---|---|---|
| vir | naboj | tok |
| potencial | $\varphi$ | $\vec A$ |
| od daleč | $1/r^2$ | $1/r^3$ |

Tretja vrstica velja za omejen vir. Vodilni člen električnega polja da skupni naboj (kadar ni nič), vodilni člen magnetnega pa dipol.

**Reka in vrtinci.** Električno polje je kot voda, ki priteka iz izvirov in ponikne v požiralnikih. Magnetno polje je kot voda, ki jo mešajo vrteče se palice: nikjer je ne nastane več, okoli vsake palice pa kroži. Palica je vodnik, hitrost mešanja tok. Amperov zakon šteje palice znotraj poti.

**Kje analogija odpove.** Električni in tokovni dipol imata od daleč polje enake oblike, v notranjosti pa ne. Med nabojema električnega dipola kaže polje *nasproti* dipolnemu momentu, sredi tokovne zanke pa *v smeri* momenta. Zato v enakomerno polarizirani krogli njeno lastno polje $\vec E$ kaže nasproti polarizaciji, v namagneteni krogli pa $\vec B$ v smeri magnetizacije.

## Drugače: Uporaba v stroki

**Geofizika in okolje.** Z magnetometri na čolnih, letalih in brezpilotnih letalnikih iščejo zakopane sode, cevi in neeksplodirana sredstva. Primer 2 pove, zakaj letijo nizko: dvakrat večja razdalja od predmeta pomeni osemkrat šibkejši odklon.

**Radijska tehnika.** Feritna palica v radijskem sprejemniku zbira magnetno polje vala. Pri podolgovatem elipsoidu z razmerjem osi $10 : 1$ je $N \approx 0{,}0203$. Ferit z $\mu_r = 125$ zato poveča polje v sebi za faktor $\dfrac{\mu_r}{1 + N(\mu_r - 1)} \approx 36$, ne za $125$. Dodajanje boljšega ferita kmalu ne pomaga več, daljša palica pa.

**Magnetna resonanca.** Superprevodna tuljava ustvari homogeno polje. Vzorec ga s svojo obliko in dovzetnostjo rahlo popači, zato imajo spektrometri popravne tuljave, slike pa so ob zračnih votlinah popačene.

**Merjenje snovi.** Kdor meri krivuljo $M(H)$ na kratkem vzorcu, mora od zunanjega polja odšteti $NM$. Sicer namesto lastnosti snovi izmeri obliko vzorca. Tej težavi se izogne s sklenjenim obročem.

## Drugače: Bolj natančno

**Polje dipola v izhodišču.** Točkast dipol je limita vse manjših zank z enakim momentom. Formula za $\vec B$ velja za $r > 0$; da se integral polja po krogli okoli dipola ujema z namagneteno kroglo, ji moramo dodati člen

$$\vec B_{\mathrm{jedro}} = \frac{2\mu_0}{3}\vec m\,\delta^3(\vec r)$$

kjer je $\delta^3$ Diracova funkcija delta. Ta člen ni računska podrobnost: v vodikovem atomu poveže momenta elektrona in protona v stanju $1s$ in prispeva k razcepu, iz katerega izvira sevanje z valovno dolžino $21\,\mathrm{cm}$.

**Skalarni potencial in luknje.** V območju brez prostih tokov je $\nabla\times\vec H = 0$, vendar $\vec H = -\nabla\psi$ z enolično $\psi$ ne sledi, če območje ni enostavno povezano. Okoli dolgega vodnika je $\psi = -\dfrac{I\varphi}{2\pi}$, ki se po enem obhodu spremeni za $-I$.

**Ali je $\vec A$ resničen?** V klasični fiziki magnetno silo na naboj določa $\vec B$. Integral $\oint\vec A\cdot\mathrm d\vec l$ pa je od umeritve neodvisen, saj je enak magnetnemu pretoku. V kvantni mehaniki ta pretok premakne interferenčne proge elektronov, čeprav gredo le skozi območje z $\vec B = 0$ (Aharonov-Bohmov pojav).

## Preveri se

? Homogeno polje $B$ v smeri osi $z$ opišemo s potencialom $\vec A = (0, Bx, 0)$. Kateri potencial opisuje isto polje?
- $(By, 0, 0)$
~ Komponenta $z$ rotorja je $\partial_xA_y - \partial_yA_x = -B$: polje je obrnjeno.
+ $(-By, 0, 0)$
- $(-By, Bx, 0)$
~ Oba člena prispevata po $B$, zato je polje dvakrat premočno. Potrebna je še polovica pred potencialom.
- $(By, Bx, 0)$
~ Prispevka se odštejeta; to je gradient funkcije $Bxy$ in polja ne da.
> Potenciala se razlikujeta za gradient funkcije $\chi = -Bxy$, rotor pa je pri obeh $(0, 0, B)$.

? Razvrsti vire po tem, kako polje pada z razdaljo, od najpočasnejšega do najhitrejšega upadanja. Razdalje so velike proti prečnim meram virov, majhne proti dolžini vodnikov in širini plošče.
1. velika ravna plošča z enakomernim površinskim tokom
2. dolg raven vodnik
3. dva dolga vzporedna vodnika z nasprotnima tokoma
4. tokovna zanka
5. enaki bližnji zanki z nasprotnima momentoma
> Po vrsti: ne pada, $1/r$, $1/r^2$, $1/r^3$ in $1/r^4$. Vsakič ko se vodilna prispevka odštejeta, se eksponent poveča za ena.

? Trajno namagneteno kroglo zamenjamo z dolgo tanko palico, ki ima enako magnetizacijo $\vec M$, usmerjeno vzdolž osi palice. Kaj se zgodi z $\vec B$ v sredini?
- Ostane enak, ker je $\vec M$ enaka.
~ $\vec B$ je odvisen tudi od razmagnetilnega polja, to pa od oblike.
+ Poveča se z $\frac{2}{3}\mu_0M$ na približno $\mu_0M$.
- Zmanjša se skoraj na nič, ker prostih tokov ni.
~ Vezani tok po plašču palice deluje kot tok v dolgi tuljavi. Skoraj nič je $\vec H$, ne $\vec B$.
- Poveča se s $\frac{1}{3}\mu_0M$ na $\frac{1}{2}\mu_0M$.
~ Števili $\frac{1}{3}$ in $\frac{1}{2}$ sta razmagnetilna faktorja krogle in prečno namagnetene palice, ne polji.
> $\vec B = \mu_0(1 - N)\vec M$: za kroglo je $N = \frac{1}{3}$, za dolgo palico vzdolž osi $N \approx 0$.

? Dolg raven vodnik obdaja cev iz linearne magnetne snovi. Graf kaže $B$ v odvisnosti od razdalje $s$ od osi. Z grafa odčitaj polje tik pred notranjo steno cevi in tik za njo ter določi relativno permeabilnost $\mu_r$ cevi.
:::risba graf
opis: Gostota magnetnega polja v odvisnosti od razdalje od osi vodnika. Polje do razdalje 2 pada do vrednosti 0,5, tam skoči na 2, v cevi pada do 1,33 pri razdalji 3, nato skoči na 0,33 in pada naprej.
x: 0 .. 6 | 1 | s (cm)
y: 0 .. 2,5 | 0,5 | B (mT)
f: 1/x | modra debelo | 0,5 .. 2
f: 4/x | modra debelo | 2 .. 3
f: 1/x | modra debelo | 3 .. 5,2
črta: 2; 0,5 -> 2; 2 | siva črtkano
črta: 3; 0,3333 -> 3; 1,3333 | siva črtkano
:::
= 4,0 | 0,2
~ 1,5 | To je razlika obeh vrednosti v militeslah; permeabilnost da njuno razmerje.
~ 0,25 | Razmerje si obrnil. V snovi je polje večje.
~ 3 | To je susceptibilnost $\chi = \mu_r - 1$.
> Polje je vzporedno s steno, zato je zvezna tangencialna $H$. Razmerje je $\mu_r = 2{,}0/0{,}5 = 4{,}0$.

? Krogla iz trdomagnetne snovi je enakomerno namagnetena, $\mu_0M = 1{,}20\,\mathrm T$. Zunanjega polja ni. Kolikšna je gostota magnetnega polja v njenem središču, v teslah?
= 0,80 T | 0,01
~ 1,20 | To je $\mu_0M$ in velja v dolgi palici. V krogli moraš odšteti razmagnetilno polje.
~ 0,40 | To je velikost $\mu_0H$, ne $B$.
~ 1,60 | Razmagnetilno polje si prištel; kaže nasproti magnetizaciji.
> $B = \mu_0(H + M) = \mu_0\left(-\frac{M}{3} + M\right) = \frac{2}{3} \cdot 1{,}20 = 0{,}80$ (v $\mathrm T$).

:::simboli
\vec B | gostota magnetnega polja | \vec B = \nabla\times\vec A | T
B | velikost gostote magnetnega polja | | T
\vec B_1, \vec B_2 | gostoti magnetnega polja na obeh straneh meje | | T
B_e | polje dipola na magnetnem ekvatorju ob površini | B_e = \frac{\mu_0m}{4\pi a^3} | T
\Delta B | dodatno polje krogle | | T
\vec B_{\mathrm{jedro}} | prispevek k polju v točki dipola | | T
\vec A | vektorski potencial | \vec B = \nabla\times\vec A | T\,m
A_z | komponenta vektorskega potenciala vzdolž vodnika | | T\,m
\chi | susceptibilnost | \chi = \mu_r - 1 | – | pri umeritvi je $\chi$ funkcija, ki spremeni potencial
\mu_0 | indukcijska konstanta | | V\,s/(A\,m)
\mu_r | relativna permeabilnost | \mu_r = 1 + \chi | –
\vec j | gostota toka | I = \int_\Sigma\vec j\cdot\mathrm d\vec a | A/m^2
\vec j_{\mathrm{vez}} | gostota vezanega toka | \vec j_{\mathrm{vez}} = \nabla\times\vec M | A/m^2
\vec j_{\mathrm{pr}} | gostota prostega toka | | A/m^2
\vec K_{\mathrm{vez}} | gostota vezanega površinskega toka | \vec K_{\mathrm{vez}} = \vec M\times\hat n | A/m
\vec K_{\mathrm{pr}} | gostota prostega površinskega toka | | A/m
I | tok | | A
\Sigma | ploskev, napeta na sklenjeno pot | |
C | sklenjena pot, rob ploskve | | | pri namagneteni krogli konstanta v $\psi$
\vec a | element ploskve $\mathrm d\vec a$ | | m^2
\vec l | element poti $\mathrm d\vec l$ | | m
l | dolžina kabla | | m
\vec r | krajevni vektor točke, kjer opazujemo polje | | m | s črtico: točka, kjer teče tok
r | razdalja od dipola | | m
\hat r | enotski vektor v smeri opazovalca | \hat r = \frac{\vec r}{r} | –
\hat n | enotska normala na ploskev | | –
s | razdalja od osi vodnika | | m
V' | prostornina območja s tokom | | m^3
V | prostornina | | m^3
\vec m | magnetni dipolni moment | \vec m = \frac{1}{2}\int\vec r\,'\times\vec j\,\mathrm dV' | A\,m^2
m | velikost dipolnega momenta | m = IS | A\,m^2
\vec\tau | navor | \vec\tau = \vec m\times\vec B | N\,m
\vec F | sila | | N
F | sila na en pol | F = \frac{B^2S}{2\mu_0} | N
\vec M | magnetizacija | | A/m
M | velikost magnetizacije | | A/m
\vec H | magnetna poljska jakost | \vec H = \frac{\vec B}{\mu_0} - \vec M | A/m
H | velikost magnetne poljske jakosti | | A/m
\vec H_1, \vec H_2 | magnetni poljski jakosti na obeh straneh meje | | A/m
H_0 | zunanja magnetna poljska jakost | H_0 = \frac{B_0}{\mu_0} | A/m
N | razmagnetilni faktor | | –
W | energija magnetnega polja | W = \frac{1}{2}\int\vec H\cdot\vec B\,\mathrm dV | J
w | gostota energije | w = \frac{B^2}{2\mu_0} | J/m^3
x | širina reže | | m
\lambda | magnetna širina | | °
\beta | naklon polja pod vodoravnico | \tan\beta = 2\tan\lambda | °
a | polmer | | m | Zemlje oziroma magneta
b_1, b_2 | notranji in zunanji polmer oklepa | | m
z | lega na osi magneta, merjena od središča | | m
z_1, z_2 | legi glede na čelni ploskvi | | m
L | dolžina magneta | | m
\delta | Diracova funkcija delta | | m^{-3} | $\delta W$ pomeni majhno delo
d | znak za diferencial | |
:::

<<RACUN
vrednost: sqrt(29350.0^2+1410.3^2+4545.5^2)/1000 | 29.733
vrednost: 29.733*10^(-6)*(6371200)^3/10^(-7)/10^22 | 7.69
vrednost: 29.733*(6371.2/6821.2)^3 | 24.23
vrednost: 29.733*sqrt(1+3*sin(45.72*pi/180)^2) | 47.37
vrednost: 29.733*sqrt(1+3*sin(18.40*pi/180)^2) | 33.89
vrednost: atan(2*tan(45.72*pi/180))*180/pi | 64.0
vrednost: 48.3/1.25664 | 38.44
vrednost: 3*299/302*38.436 | 114.16
vrednost: 4*pi/3*0.15^3 | 0.014137
vrednost: 114.16*0.014137 | 1.614
vrednost: 2*1.614/8*100 | 40.35
vrednost: 2*40.35^(1/3) | 6.86
vrednost: 800/(2*pi*0.045) | 2829.4
vrednost: 800/(2*pi*0.05) | 2546.5
vrednost: 1.25664*10^(-6)*300*2829.4 | 1.0667
vrednost: 1.25664*10^(-6)*300*2546.5 | 0.9600
vrednost: 299*2829.4/10^5 | 8.460
vrednost: 299*2546.5/10^5 | 7.614
vrednost: 299*800 | 239200
vrednost: 300*0.064*ln(50/45) | 2.0229
vrednost: 0.064*ln(45/20) | 0.0519
vrednost: 2.0229/0.0519 | 38.98
vrednost: 0.36*0.05/(2*1.25664*10^(-6)) | 7162
vrednost: 2*7162/9.81 | 1460.1
enako: 1/2*4/9*4/3 | 8/27
integral: 1/r^4 | r | 1 | oo | 1/3
enako: 8/27+4/27 | 4/9
vrednost: 2/9*(100/(2.998*10^8))^2*10^14 | 2.472
vrednost: 1.3*5/sqrt(50) | 0.91924
vrednost: (0.91924-1.3)/1.25664*10 | -3.030
vrednost: 0.65*10/sqrt(125) | 0.58138
vrednost: (0.58138-1.3)/1.25664*10 | -5.7186
vrednost: 0.58138/1.25664*10 | 4.6265
vrednost: 0.65*(30/sqrt(925)-20/sqrt(425)) | 0.010563
vrednost: 1.3*25*10/(2*25^3) | 0.0104
vrednost: (10*ln(10+sqrt(99))/sqrt(99)-1)/99 | 0.020286
vrednost: 125/(1+0.0203*124) | 35.54
enako: 2/0.5 | 4
vrednost: 2/3*1.2 | 0.8
>>
