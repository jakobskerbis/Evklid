---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

»Elektron v vodikovem atomu kroži okrog protona na razdalji $53\,\mathrm{pm}$. Tako je računal že Bohr in dobil $13{,}6\,\mathrm{eV}$, kar se ujema z meritvijo. Torej je slika pravilna.«

Številki, ki ju navaja sošolec, sta pravi, sklep pa ne. Krožeči elektron bi imel vrtilno količino in atom bi bil ploščat kot krožnik. Račun, ki ga bomo naredili, za osnovno stanje napove nekaj drugega: vrtilna količina zaradi gibanja okrog jedra je *natanko nič*, atom pa je krogelno simetričen. Isti račun vrne tudi obe Bohrovi številki in pove, kaj $53\,\mathrm{pm}$ v resnici pomeni.

Vodikov atom je edini nevtralni atom, za katerega znamo Schrödingerjevo enačbo rešiti s končnimi formulami. Iz njegovih rešitev so vzete oznake in kotne oblike orbital $\mathrm s$, $\mathrm p$, $\mathrm d$, s katerimi v kemiji opisujemo tudi druge atome.

## Razlaga

### Vrtilna količina ne pozna treh komponent hkrati

Klasična vrtilna količina je $\vec L = \vec r \times \vec p$. V operator jo spremenimo tako, da za gibalno količino vzamemo $\hat p_x = -\mathrm i\hbar\frac{\partial}{\partial x}$ in enako za drugi osi:

$$\hat L_z = \hat x\hat p_y - \hat y\hat p_x$$

$\hat L_x$ in $\hat L_y$ dobimo s krožno zamenjavo $x \to y \to z \to x$.

Pri operatorjih je vrstni red pomemben. Razliko $[\hat A, \hat B] = \hat A\hat B - \hat B\hat A$ imenujemo **komutator**; za lego in gibalno količino vzdolž iste osi je $[\hat x, \hat p_x] = \mathrm i\hbar$, za različni osi pa nič. Če je komutator dveh operatorjev nič, pravimo, da **komutirata**.

**Izrek.** Veljajo komutatorji

$$[\hat L_x, \hat L_y] = \mathrm i\hbar\hat L_z$$

in njegovi krožni zamenjavi, z $\hat L^2 = \hat L_x^2 + \hat L_y^2 + \hat L_z^2$ pa

$$[\hat L^2, \hat L_z] = 0$$

**Dokaz.** V $[\hat y\hat p_z - \hat z\hat p_y,\; \hat z\hat p_x - \hat x\hat p_z]$ prispevata samo člena, v katerih nastopata $\hat z$ in $\hat p_z$ skupaj:

$$\hat y\hat p_x[\hat p_z, \hat z] + \hat x\hat p_y[\hat z, \hat p_z] = \mathrm i\hbar(\hat x\hat p_y - \hat y\hat p_x) = \mathrm i\hbar\hat L_z$$

Za drugi del uporabimo $[\hat A^2, \hat B] = \hat A[\hat A, \hat B] + [\hat A, \hat B]\hat A$. Člen z $\hat L_x^2$ da $-\mathrm i\hbar(\hat L_x\hat L_y + \hat L_y\hat L_x)$, člen z $\hat L_y^2$ pa isto z nasprotnim predznakom. $\blacksquare$

Komponente med seboj ne komutirajo, zato v splošnem nimajo hkrati določenih vrednosti. Izjema je stanje, v katerem so vse tri nič. Določeni sta lahko velikost in *ena* komponenta. Po dogovoru je to $\hat L_z$; os $z$ izberemo sami.

### Lestvica za vrtilno količino

Pri oscilatorju smo energije dobili z operatorjema, ki stanje premakneta za eno stopnico. Tu je podobno:

$$\hat L_\pm = \hat L_x \pm \mathrm i\hat L_y$$

Iz komutatorjev sledi $[\hat L_z, \hat L_\pm] = \pm\hbar\hat L_\pm$ in $[\hat L^2, \hat L_\pm] = 0$. Operatorja sta drug drugemu **adjungirana**: v integralu smemo enega z desne funkcije prenesti na levo, če ga zamenjamo z drugim, $\int\varphi^*\hat L_+\psi\,\mathrm dV = \int(\hat L_-\varphi)^*\psi\,\mathrm dV$. Njuna zmnožka sta

$$\hat L_\mp\hat L_\pm = \hat L^2 - \hat L_z^2 \mp \hbar\hat L_z$$

**Izrek.** Naj trije hermitski operatorji zadoščajo zgornjim komutatorjem in naj bo $Y$ normirana skupna lastna funkcija $\hat L^2$ in $\hat L_z$. Potem sta lastni vrednosti $\hbar^2l(l + 1)$ in $\hbar m$, kjer je

- $l$ eno od števil $0; \frac{1}{2}; 1; \frac{3}{2}; \dots$ in
- $m$ eno od $2l + 1$ števil $-l, -l + 1, \dots, l$.

**Dokaz.** Zapišimo $\hat L^2Y = \hbar^2\lambda Y$ in $\hat L_zY = \hbar mY$.

1. *Korak.* Ker je $\hat L_z\hat L_\pm Y = \hat L_\pm(\hat L_z \pm \hbar)Y$, ima $\hat L_\pm Y$ vrednost $\hbar(m \pm 1)$ in isti $\lambda$, če ni nič.
2. *Meja.* Kvadrat norme funkcije $\hat L_\pm Y$, torej integral kvadrata njene absolutne vrednosti, je zaradi adjungiranosti povprečje operatorja $\hat L_\mp\hat L_\pm$ v stanju $Y$. To je $\hbar^2(\lambda - m^2 \mp m) \ge 0$. Pri danem $\lambda$ zato $m$ ne more rasti ali padati brez konca.
3. *Vrh.* Pri največjem $m$, označimo ga $l$, je $\hat L_+Y = 0$ in $\lambda = l(l + 1)$.
4. *Dno.* Z vrha stopamo z $\hat L_-$ navzdol do najmanjše vrednosti $m'$, kjer je $\lambda = m'(m' - 1)$. Enačba $m'(m' - 1) = l(l + 1)$ ima rešitvi $m' = -l$ in $m' = l + 1$; druga je nad vrhom.
5. *Število stopnic.* Od $l$ do $-l$ pridemo s celimi koraki, zato je $2l$ nenegativno celo število. $\blacksquare$

Ob običajni izbiri faz iz 2. koraka sledi še

$$\hat L_\pm Y_{lm} = \hbar\sqrt{l(l + 1) - m(m \pm 1)}\;Y_{l,m\pm1}$$

Dokaz je uporabil samo komutatorje. Polcele vrednosti zato niso računska napaka: v naslednji lekciji jih bomo potrebovali za spin. Pri vrtilni količini zaradi gibanja v prostoru pa odpadejo, kar pokaže naslednji razdelek.

:::risba graf
opis: Polkrog s polmerom koren iz 6, približno 2,45. Od izhodišča vodi pet puščic do polkroga, z višinami 2, 1, 0, minus 1 in minus 2. Nobena puščica ne kaže navpično.
x: -0,6 .. 3,4 | 1 | ⊥ z
y: -2,8 .. 2,8 | 1 | L_z / ħ
enako: da
f: sqrt(6-x^2) | siva črtkano | 0 .. 2,449
f: -sqrt(6-x^2) | siva črtkano | 0 .. 2,449
puščica: 0; 0 -> 1,414; 2 | | desno | modra
puščica: 0; 0 -> 2,236; 1 | | desno | modra
puščica: 0; 0 -> 2,449; 0 | | desno | modra
puščica: 0; 0 -> 2,236; -1 | | desno | modra
puščica: 0; 0 -> 1,414; -2 | | desno | modra
napis: 2,1; 2,15 | m = 2 | sredina
napis: 2,85; 1,1 | m = 1 | sredina
napis: 1,75; 0,2 | m = 0 | sredina
napis: 2,9; -1,1 | m = −1 | sredina
napis: 2,15; -2,15 | m = −2 | sredina
podnapis: Velikost in projekcije pri l = 2
:::

Navpično je projekcija na os $z$, vodoravno del, pravokoten nanjo. Dolžina puščice je $\sqrt{l(l + 1)}$, višina je $m$. Slika kaže le velikost in eno komponento. Smer v ravnini $xy$ ni skrita, temveč v teh stanjih ni določena.

:::premisli
Pri vrtilni količini z $l = 2$ je največja projekcija na os $z$ enaka $2\hbar$, velikost pa $\sqrt 6\,\hbar \approx 2{,}45\,\hbar$. Zakaj vrtilna količina ne more kazati natanko vzdolž osi $z$?
---
Potem bi bili $L_x$ in $L_y$ natanko nič, $L_z$ pa $\sqrt 6\,\hbar$. Vse tri komponente bi bile hkrati določene, česar komutator $[\hat L_x, \hat L_y] = \mathrm i\hbar\hat L_z$ pri neničelnem $L_z$ ne dopušča. V stanju z $m = 2$ je $\langle L_x^2 + L_y^2\rangle = (6 - 4)\hbar^2 = 2\hbar^2$. Zaradi tega preostanka je velikost $\sqrt 6\,\hbar$ večja od projekcije $2\hbar$.
:::

### Sferne harmonike

V krogelnih koordinatah $\vartheta$ (kot od osi $z$) in $\varphi$ (kot okrog nje) je

$$\hat L_z = -\mathrm i\hbar\frac{\partial}{\partial\varphi}$$

$$\hat L_\pm = \hbar\,\mathrm e^{\pm\mathrm i\varphi}\left(\pm\frac{\partial}{\partial\vartheta} + \mathrm i\cot\vartheta\,\frac{\partial}{\partial\varphi}\right)$$

Lastna funkcija $\hat L_z$ je $\mathrm e^{\mathrm im\varphi}$. Točki s kotoma $\varphi$ in $\varphi + 2\pi$ sta ista točka prostora, zato mora biti vrednost funkcije tam ista. Torej je $m$ **celo število** in z njim tudi $l = 0, 1, 2, \dots$

Najvišjo funkcijo da pogoj $\hat L_+Y_{ll} = 0$. Za $Y_{ll} = f(\vartheta)\,\mathrm e^{\mathrm il\varphi}$ postane $f' = l\cot\vartheta\,f$ z rešitvijo $f \propto \sin^l\vartheta$. Druge dobimo z $\hat L_-$. To so **sferne harmonike** $Y_{lm}$, normirane po prostorskem kotu:

$$\int_0^{2\pi}\!\!\int_0^\pi Y_{l'm'}^*\,Y_{lm}\sin\vartheta\,\mathrm d\vartheta\,\mathrm d\varphi = \delta_{ll'}\delta_{mm'}$$

Simbol na desni je $1$, če sta para indeksov enaka, in $0$ sicer.

| $l, m$ | $Y_{lm}$ |
|---|---|
| $0, 0$ | $\sqrt{\frac{1}{4\pi}}$ |
| $1, 0$ | $\sqrt{\frac{3}{4\pi}}\cos\vartheta$ |
| $1, \pm1$ | $\mp\sqrt{\frac{3}{8\pi}}\sin\vartheta\,\mathrm e^{\pm\mathrm i\varphi}$ |
| $2, 0$ | $\sqrt{\frac{5}{16\pi}}(3\cos^2\vartheta - 1)$ |

Pri zrcaljenju skozi izhodišče se $Y_{lm}$ pomnoži z $(-1)^l$; to je njena **parnost**.

### Gibanje v centralnem potencialu

Dva delca, ki delujeta drug na drugega s silo, odvisno le od razdalje, opišemo z gibanjem težišča in z relativnim gibanjem. Drugo je gibanje enega delca z reducirano maso $\mu$ v potencialu $V(r)$. Operator kinetične energije se razcepi na radialni in kotni del:

$$\hat H = -\frac{\hbar^2}{2\mu}\,\frac{1}{r^2}\frac{\partial}{\partial r}\left(r^2\frac{\partial}{\partial r}\right) + \frac{\hat L^2}{2\mu r^2} + V(r)$$

Operatorji $\hat H$, $\hat L^2$ in $\hat L_z$ med seboj komutirajo, zato iščemo skupne lastne funkcije

$$\psi(r, \vartheta, \varphi) = R(r)\,Y_{lm}(\vartheta, \varphi)$$

Kotni del že poznamo. Radialni se poenostavi z $u(r) = r\,R(r)$, ker velja $\frac{1}{r^2}(r^2R')' = \frac{u''}{r}$. Ostane **radialna enačba**

$$-\frac{\hbar^2}{2\mu}\,u'' + V_{\mathrm{ef}}(r)\,u = E\,u$$

$$V_{\mathrm{ef}}(r) = V(r) + \frac{\hbar^2l(l + 1)}{2\mu r^2}$$

To je enodimenzionalna Schrödingerjeva enačba za $r > 0$ s pogojema $u(0) = 0$ in $\int_0^\infty\lvert u\rvert^2\,\mathrm dr = 1$. Drugi člen efektivnega potenciala, **centrifugalna pregrada**, je kinetična energija kotnega gibanja. Število $m$ v enačbi ne nastopa, zato ima vsak nivo z danim $l$ v poljubnem centralnem potencialu vsaj $2l + 1$ stanj.

Za vodik je $V = -\frac{e_0^2}{4\pi\varepsilon_0r}$. Razdaljo na sliki merimo v enotah $a \approx 53\,\mathrm{pm}$; dolžino $a$ vpelje naslednji razdelek. Napovej, kje bo imela krivulja minimum pri $l = 1$ in kaj bo z njim pri $l = 0$, nato premakni drsnik.

:::risba graf
opis: Efektivni potencial vodikovega atoma v atomskih enotah pri l = {l}. Pri začetni vrednosti 1 je pri majhnih razdaljah visoka pregrada, minimum je pri razdalji 2 z vrednostjo minus 0,25. Pri l = 0 pregrade ni. Pri l = 2 je minimum plitvejši in pri razdalji 6. Črtkana krivulja je sam Coulombov potencial.
x: 0 .. 12 | 2 | r/a
y: -1 .. 1 | 0,5 | energija (27,2 eV)
drsnik: l | 0 .. 3 | 1 | 1 | kvantno število l
f: -1/x | siva črtkano | 1 .. 12
f: -1/x + l*(l+1)/(2*x^2) | modra debelo | 0,62 .. 12
podnapis: Efektivni potencial pri l = {l}
:::

### Vzorec v nekaj primerih

Naboj jedra naj bo $Ze_0$; za vodik je $Z = 1$. Iz konstant sestavimo dolžino

$$a = \frac{4\pi\varepsilon_0\hbar^2}{\mu e_0^2}$$

Potencialna energija je potem $V = -\frac{\hbar^2}{\mu}\,\frac{Z}{a\,r}$. Če bi bila masa jedra neskončna, bi bil $\mu = m_e$ in $a$ enak **Bohrovemu polmeru** $a_0 = 52{,}918\,\mathrm{pm}$. Za pravi vodik je $a$ večji za $0{,}05\,\%$.

Poskusimo $u = r^{l+1}\mathrm e^{-\kappa r}$. Dvakrat odvajamo:

$$u'' = \left[\frac{l(l + 1)}{r^2} - \frac{2\kappa(l + 1)}{r} + \kappa^2\right]u$$

Prvi člen se v radialni enačbi pokrajša s centrifugalnim. Člena z $\frac{1}{r}$ se uničita, če je $\kappa = \frac{Z}{(l + 1)a}$. Preostane $E = -\frac{\hbar^2\kappa^2}{2\mu}$. V enotah $\frac{\hbar^2Z^2}{2\mu a^2}$ dobimo:

| $l$ | $\kappa$ | $E$ |
|---|---|---|
| $0$ | $Z/a$ | $-1$ |
| $1$ | $Z/(2a)$ | $-\frac{1}{4}$ |
| $2$ | $Z/(3a)$ | $-\frac{1}{9}$ |

Kaže se zaporedje $-1/n^2$. Ali so to vse energije? Odgovor da splošna rešitev.

### Vrsta, ki se mora končati

Pri vezanem stanju je $E < 0$. Vpeljimo $\kappa = \frac{\sqrt{-2\mu E}}{\hbar}$, $\rho = \kappa r$ in $\rho_0 = \frac{2Z}{\kappa a}$. Radialna enačba postane

$$\frac{\mathrm d^2u}{\mathrm d\rho^2} = \left[1 - \frac{\rho_0}{\rho} + \frac{l(l + 1)}{\rho^2}\right]u$$

Večji $\rho_0$ pomeni manjši $\kappa$ in s tem višjo energijo, bližjo nič. Kaj pa energije med vrednostmi iz tabele? V skici enačbo rešujemo za $l = 0$ od jedra navzven. Pri $\rho_0 = 6$ se rep umiri pri nič. Najprej napovej, kaj naredi, če energijo zgrešimo le malo, v eno in v drugo smer. Nato poišči še drugi dve vrednosti $\rho_0$ med $1{,}5$ in $7$, pri katerih se rep umiri. Primerjaj krivulji tik pod vsako od njih in tik nad njo: kam gre rep in koliko ničel ima krivulja?

:::skica rep-krivulje/rep
opis: Interaktivna skica. Funkcija u za l = 0 v odvisnosti od brezrazsežne razdalje, od 0 do 15, pri izbranem parametru energije. Pri vrednosti 6, ki ustreza energiji −1,51 eV, se rep umiri pri nič. Učenec napove, kaj se zgodi pri 5,9 in 6,1. Pri 5,9 je krivulja do razdalje 5 podobna, nato pobegne navzgor; pri 6,1 pobegne navzdol. Učenec nato z drsnikom išče druge vrednosti. Med 1,5 in 7 se rep umiri le pri 2, 4 in 6, z 0, 1 in 2 ničlama, pri energijah −13,6; −3,40 in −1,51 eV. Ob prehodu čez vsako od njih rep zamenja smer.
:::

**Izrek.** Energije vezanih stanj so natanko

$$E_n = -\frac{\hbar^2Z^2}{2\mu a^2}\,\frac{1}{n^2}$$

za $n = 1, 2, 3, \dots$ Pri danem $n$ so mogoči $l = 0, 1, \dots, n - 1$.

**Izpeljava.**

1. *Obnašanje na robovih.* Pri velikih $\rho$ je $u'' \approx u$, dopusten je le padajoči del $\mathrm e^{-\rho}$. Pri majhnih prevlada člen z $l(l + 1)$ in dopustna rešitev je $\rho^{l+1}$.
2. *Nastavek.* $u = \rho^{l+1}\mathrm e^{-\rho}w(\rho)$ da
   $$\rho w'' + 2(l + 1 - \rho)w' + (\rho_0 - 2l - 2)w = 0$$
3. *Vrsta.* Vstavimo $w = \sum_kc_k\rho^k$ in izenačimo koeficiente pri $\rho^k$:
   $$c_{k+1} = \frac{2(k + l + 1) - \rho_0}{(k + 1)(k + 2l + 2)}\,c_k$$
4. *Če se ne konča.* Pri velikih $k$ je razmerje približno $\frac{2}{k}$, tako kot pri vrsti za $\mathrm e^{2\rho}$. Od nekega člena dalje imajo vsi koeficienti isti predznak, zato $\lvert w\rvert$ raste hitreje kot denimo $\mathrm e^{3\rho/2}$. Funkcija $u$ bi rasla vsaj kot $\mathrm e^{\rho/2}$ in se ne bi dala normirati.
5. *Vrsta se torej konča.* Pri nekem $k = N$ je števec nič: $\rho_0 = 2(N + l + 1) = 2n$. Sledi $\kappa = \frac{Z}{na}$ in s tem $E_n$. Ker je $N \ge 0$, je $l \le n - 1$. $\blacksquare$

Število $n = N + l + 1$ je **glavno kvantno število**. Polinom $w$ ima stopnjo $N = n - l - 1$ in prav toliko pozitivnih ničel, torej **radialnih vozlov**.

Energija ni odvisna od $l$. Degeneracija nivoja je

$$\sum_{l=0}^{n-1}(2l + 1) = n^2$$

Neodvisnost od $m$ sledi iz krogelne simetrije, neodvisnost od $l$ pa je posebnost potenciala $1/r$. V atomih z več elektroni je zato več ni. Zaradi spina se število stanj še podvoji.

Pri $E > 0$ vezanih stanj ni. Tam so dovoljene vse energije: elektron je prost, atom je ioniziran.

### Kje je elektron

Verjetnost, da je elektron med $r$ in $r + \mathrm dr$ v katerikoli smeri, je $P(r)\,\mathrm dr$. Po kotih integriramo do $1$ in ostane **radialna verjetnostna gostota**

$$P(r) = r^2\lvert R(r)\rvert^2 = \lvert u(r)\rvert^2$$

Prve normirane radialne funkcije so:

| stanje | $R_{nl}\cdot(a/Z)^{3/2}$, $s = Zr/a$ |
|---|---|
| $1\mathrm s$ | $2\,\mathrm e^{-s}$ |
| $2\mathrm s$ | $\frac{1}{\sqrt 2}\left(1 - \frac{s}{2}\right)\mathrm e^{-s/2}$ |
| $2\mathrm p$ | $\frac{1}{2\sqrt 6}\,s\,\mathrm e^{-s/2}$ |

:::risba graf
opis: Radialna verjetnostna gostota za 1s, 2s in 2p v vodiku. Krivulja 1s ima en vrh pri 1 z višino 0,54. Krivulja 2p ima en vrh pri 4 z višino 0,20. Krivulja 2s ima majhen vrh pri 0,76, ničlo pri 2 in velik vrh pri 5,24 z višino 0,19.
x: 0 .. 14 | 2 | r/a
y: 0 .. 0,6 | 0,1 | P(r) · a
f: 4*x^2*exp(-2*x) | modra debelo
f: 0,5*x^2*(1-x/2)^2*exp(-x) | oranžna debelo
f: x^4*exp(-x)/24 | zelena črtkano
napis: 2,2; 0,5 | 1s | sredina
napis: 3,1; 0,23 | 2p | sredina
napis: 7; 0,19 | 2s | sredina
podnapis: Kako daleč od jedra je elektron
:::

**Najverjetnejša razdalja** v osnovnem stanju: odvod $r^2\mathrm e^{-2Zr/a}$ je nič pri $r = a/Z$. To je sošolčevih $53\,\mathrm{pm}$. Ni polmer tira, temveč vrh porazdelitve, ki sega od nič do poljubno velikih razdalj. Povprečna razdalja je večja:

$$\langle r\rangle = \frac{a}{2Z}\left[3n^2 - l(l + 1)\right]$$

Za $1\mathrm s$ je to $\frac{3}{2}\,\frac{a}{Z}$. Za vsa stanja velja še $\left\langle\frac{1}{r}\right\rangle = \frac{Z}{n^2a}$, zato je povprečna potencialna energija $\langle V\rangle = 2E_n$, povprečna kinetična pa $\langle T\rangle = -E_n$. Elektron v osnovnem stanju nima vrtilne količine, ima pa $13{,}6\,\mathrm{eV}$ povprečne kinetične energije. Torej niti ne kroži niti ne miruje.

:::premisli
V osnovnem stanju vodika je verjetnostna gostota $\lvert\psi\rvert^2$ največja prav v jedru. Radialna gostota $P(r)$, ki pove, na kateri razdalji od jedra je elektron, pa je tam nič. Kako gre to dvoje skupaj?
---
Vprašanji sta različni. $\lvert\psi\rvert^2$ pove, kolikšna je verjetnost v *enako velikih* majhnih prostorninah; tik ob jedru je največja. $P(r)$ pove, kolikšna je verjetnost v *celi* krogelni lupini. Prostornina lupine $4\pi r^2\,\mathrm dr$ gre pri majhnih $r$ proti nič. Pri $r = a$ se rast lupine in padanje $\lvert\psi\rvert^2$ ravno izravnata.
:::

### Spektralne črte, ioni in masa jedra

Energijo pišimo z **Rydbergovo konstanto** $R_\infty = 1{,}0973732 \cdot 10^7\,\mathrm{m^{-1}}$, ki velja za neskončno težko jedro; $hcR_\infty = 13{,}60569\,\mathrm{eV}$. Pri prehodu med nivojema $n_2 > n_1$ je

$$\frac{1}{\lambda} = R_\infty\,\frac{\mu}{m_e}\,Z^2\left(\frac{1}{n_1^2} - \frac{1}{n_2^2}\right)$$

Formula velja za ione z enim elektronom ($\mathrm{He^+}$, $\mathrm{Li^{2+}}$, …), če zanemarimo relativistične popravke. Pri lahkih atomih so ti majhni, rastejo pa približno kot $Z^4$.

**Reducirana masa** $\mu = \frac{m_eM}{m_e + M}$ je odvisna od mase jedra $M$. Zato imata izotopa istega elementa malo premaknjene črte, čeprav je naboj enak.

### Izbirna pravila

Pri sevanju z električnim dipolom je verjetnost prehoda sorazmerna s kvadratom absolutne vrednosti integrala $\int\psi_2^*\,\vec r\,\psi_1\,\mathrm dV$. Neničelen je lahko samo pri

$$\Delta l = \pm1$$

$$\Delta m = 0, \pm1$$

Razlog je v kotih. Koordinate $x$, $y$ in $z$ so $r$ krat vsota sfernih harmonik z $l = 1$. Produkt $\cos\vartheta\,Y_{lm}$ vsebuje samo $Y_{l+1,m}$ in $Y_{l-1,m}$, produkt s $\sin\vartheta\,\mathrm e^{\pm\mathrm i\varphi}$ pa $m$ spremeni za $\pm1$. Integral s katerokoli drugo harmoniko je zaradi ortogonalnosti nič. V jeziku ohranitve: foton pri takem prehodu odnese vrtilno količino s kvantnim številom $1$, parnost atoma pa se obrne, zato $\Delta l = 0$ odpade. Za $\Delta n$ omejitve ni.

Atom v stanju $2\mathrm s$ zato z enim dipolnim fotonom ne more v $1\mathrm s$. Če je osamljen, odda dva fotona, kar je mnogo počasneje: povprečni čas je približno $0{,}12\,\mathrm s$ namesto $1{,}6\,\mathrm{ns}$ pri $2\mathrm p$.

## Rešeni primeri

V primerih so $a_0 = 52{,}9177\,\mathrm{pm}$, $hcR_\infty = 13{,}60569\,\mathrm{eV}$, $R_\infty = 1{,}0973732 \cdot 10^7\,\mathrm{m^{-1}}$, masi protona in devterona $1836{,}153\,m_e$ in $3670{,}483\,m_e$.

### Primer 1 (lažji): osnovno stanje v številkah

Za osnovno stanje vodika izračunaj verjetnost, da je elektron jedru bližje kot $a$, ter povprečno razdaljo. Kolikšna je najverjetnejša razdalja v ionu $\mathrm{He^+}$?

**Podatki:** $u(r) = \frac{2}{a^{3/2}}\,r\,\mathrm e^{-r/a}$, $a \approx a_0 = 52{,}9177\,\mathrm{pm}$, za $\mathrm{He^+}$ je $Z = 2$
**Iščemo:** $P(r < a)$, $\langle r\rangle$, $r_{\max}$

:::formula
$P(r < a) = \displaystyle\int_0^a\lvert u\rvert^2\,\mathrm dr$, $\quad \langle r\rangle = \displaystyle\int_0^\infty r\lvert u\rvert^2\,\mathrm dr$
:::

**Rešitev:**

1. S $s = r/a$ je $P = \int_0^14s^2\mathrm e^{-2s}\,\mathrm ds$. Dvakrat integriramo po delih:
   $$P = \left[-(2s^2 + 2s + 1)\,\mathrm e^{-2s}\right]_0^1 = 1 - 5\,\mathrm e^{-2}$$
2. $1 - 5\,\mathrm e^{-2} \approx 0{,}323$.
3. Povprečje: $\int_0^\infty4s^3\mathrm e^{-2s}\,\mathrm ds = 4 \cdot \frac{3!}{2^4} = \frac{3}{2}$, torej $1{,}5 \cdot 52{,}92 \approx 79{,}4$ (v pikometrih).
4. V $\mathrm{He^+}$ se vse razdalje skrčijo za $Z = 2$: $r_{\max} = a/2 \approx 26{,}5\,\mathrm{pm}$.
5. Odgovor: elektron je znotraj najverjetnejše razdalje le z verjetnostjo $32\,\%$, v povprečju je $79\,\mathrm{pm}$ daleč. Porazdelitev ima dolg rep navzven, zato povprečje in vrh nista enaka.

### Primer 2: orbitala $2\mathrm p_x$

Kemiki pogosto rišejo realne orbitale. Kotni del orbitale $2\mathrm p_x$ je $Y_x = \sqrt{\frac{3}{4\pi}}\sin\vartheta\cos\varphi$. (a) Katere vrednosti da meritev $L_z$ in s kolikšno verjetnostjo? (b) Kaj da meritev $L^2$ in kaj meritev $L_x$? (c) Kolikšna je verjetnost, da je elektron v enem od stožcev s kotom $45^\circ$ okrog pozitivne ali negativne osi $x$?

**Podatki:** $Y_x = \sqrt{\frac{3}{4\pi}}\sin\vartheta\cos\varphi$, $Y_{1,\pm1} = \mp\sqrt{\frac{3}{8\pi}}\sin\vartheta\,\mathrm e^{\pm\mathrm i\varphi}$
**Iščemo:** izidi za $L_z$, $L^2$, $L_x$; verjetnost $P$

:::formula
$Y = \sum_mc_mY_{1m}$, izid $\hbar m$ ima verjetnost $\lvert c_m\rvert^2$
:::

**Rešitev:**

1. (a) Kosinus zapišemo z eksponentnima funkcijama, $\cos\varphi = \frac{1}{2}(\mathrm e^{\mathrm i\varphi} + \mathrm e^{-\mathrm i\varphi})$, ker sta to lastni funkciji $\hat L_z$. Dobimo
   $$Y_x = \frac{1}{\sqrt 2}\left(Y_{1,-1} - Y_{11}\right)$$
2. Izida sta $+\hbar$ in $-\hbar$, vsak z verjetnostjo $\frac{1}{2}$. Povprečje je nič, izid $0$ pa se ne pojavi nikoli.
3. (b) Oba člena imata $l = 1$, zato je $L^2$ zanesljivo $2\hbar^2$. Orbitala je oblike $x\,f(r)$. Operator $\hat L_x = \hat y\hat p_z - \hat z\hat p_y$ odvaja le po $y$ in $z$, na $f(r)$ pa vrtenje ne vpliva. Zato je $\hat L_xY_x = 0$ in izid je zanesljivo $0$.
4. (c) Kot $\beta$ merimo od osi $x$; gostota je $\frac{3}{4\pi}\cos^2\beta$. Za oba stožca skupaj:
   $$P = 2\cdot2\pi\cdot\frac{3}{4\pi}\int_0^{\pi/4}\cos^2\beta\sin\beta\,\mathrm d\beta = 1 - \cos^345^\circ \approx 0{,}646$$
5. Odgovor: $L_z$ je $\pm\hbar$ z enakima verjetnostma, $L^2 = 2\hbar^2$, $L_x = 0$. V stožcih je elektron z verjetnostjo $65\,\%$, čeprav zavzameta le $29\,\%$ vseh smeri. Orbitala $2\mathrm p_x$ torej nima določenega $m$; ima ga pa orbitala $2\mathrm p_z$, ki je kar $m = 0$.

### Primer 3 (izpitna raven): črta, ki je izdala devterij

Urey je s sodelavci konec leta 1931 devterij odkril po šibkih črtah tik ob vodikovih. (a) Izračunaj ionizacijski energiji $\mathrm H$ in $\mathrm D$. (b) Izračunaj valovni dolžini prehoda $3 \to 2$ v vakuumu in razmik med njima. (c) V plinu je tudi $\mathrm{He^+}$; za prehod $6 \to 4$ da ista formula v vakuumu $656{,}202\,\mathrm{nm}$. Kolikšno ločljivost $\lambda/\Delta\lambda$ potrebuje spektrometer, da loči vse tri črte? (d) Med katerimi podlupinami poteka prehod $3 \to 2$?

**Podatki:** $m_p = 1836{,}153\,m_e$, $m_d = 3670{,}483\,m_e$, $R_\infty = 1{,}0973732 \cdot 10^7\,\mathrm{m^{-1}}$
**Iščemo:** $E_{\mathrm i}$, $\lambda_{\mathrm H}$, $\lambda_{\mathrm D}$, ločljivost, dovoljeni prehodi

:::formula
$E_{\mathrm i} = hcR_\infty\,\dfrac{\mu}{m_e}$, $\quad \lambda = \dfrac{36}{5R_\infty}\,\dfrac{m_e}{\mu}$, $\quad \dfrac{\mu}{m_e} = \dfrac{1}{1 + m_e/M}$
:::

**Rešitev:**

1. Razmerji sta $\mu_{\mathrm H}/m_e = \dfrac{1836{,}153}{1837{,}153} \approx 0{,}9994557$ in $\mu_{\mathrm D}/m_e = \dfrac{3670{,}483}{3671{,}483} \approx 0{,}9997276$.
2. (a) $13{,}60569 \cdot 0{,}9994557 \approx 13{,}59828$ za $\mathrm H$ in $13{,}60569 \cdot 0{,}9997276 \approx 13{,}60198$ za $\mathrm D$ (v $\mathrm{eV}$). Razlika je $3{,}7\,\mathrm{meV}$.
3. (b) Ker je $\frac{1}{4} - \frac{1}{9} = \frac{5}{36}$, je osnovna vrednost $\dfrac{36}{5R_\infty} \approx 656{,}1123\,\mathrm{nm}$.
4. Delimo z razmerjema mas: $\lambda_{\mathrm H} \approx 656{,}470\,\mathrm{nm}$ in $\lambda_{\mathrm D} \approx 656{,}291\,\mathrm{nm}$. Razmik je $0{,}179\,\mathrm{nm}$, črta $\mathrm D$ ima krajšo valovno dolžino.
5. (c) Najbližji par sta $\mathrm D$ in $\mathrm{He^+}$, razmaknjena za $0{,}089\,\mathrm{nm}$. Potrebna ločljivost je približno $656/0{,}089 \approx 7{,}4 \cdot 10^3$.
6. (d) Po pravilu $\Delta l = \pm1$ so dovoljeni $3\mathrm s \to 2\mathrm p$, $3\mathrm p \to 2\mathrm s$ in $3\mathrm d \to 2\mathrm p$.
7. Odgovor: energiji sta $13{,}598$ in $13{,}602\,\mathrm{eV}$, črti pri $656{,}470$ in $656{,}291\,\mathrm{nm}$, ločljivost vsaj približno $7400$. V zraku izmerijo $656{,}280$ in $656{,}101\,\mathrm{nm}$: razmik je enak, obe vrednosti pa sta manjši predvsem zato, ker je valovna dolžina v zraku deljena z lomnim količnikom.

### Primer 4 – zdaj ti: težji nadomestek elektrona

V mionskem vodiku proton veže negativni mion z maso $206{,}768\,m_e$ namesto elektrona. Kolikšna je najverjetnejša razdalja v osnovnem stanju in kolikšna je energija fotona pri prehodu $2\mathrm p \to 1\mathrm s$?

**Podatki:** $m_\mu = 206{,}768\,m_e$, $m_p = 1836{,}153\,m_e$, $a_0 = 52917{,}7\,\mathrm{fm}$, $hcR_\infty = 13{,}60569\,\mathrm{eV}$
**Iščemo:** $a$, $\Delta E$

:::formula
$a = a_0\,\dfrac{m_e}{\mu}$, $\quad \Delta E = \dfrac{3}{4}\,hcR_\infty\,\dfrac{\mu}{m_e}$
:::

**Rešitev:**

1. Masa miona glede na proton ni zanemarljiva, zato najprej reducirana masa: $\dfrac{\mu}{m_e} = \dfrac{206{,}768 \cdot 1836{,}153}{206{,}768 + 1836{,}153} \approx 185{,}84$.
2. Naprej sam: izračunaj $a$ in $\Delta E$ ter primerjaj $a$ s polmerom protona, $0{,}84\,\mathrm{fm}$.

:::premisli
V mionskem vodiku je reducirana masa $185{,}84\,m_e$. Kolikšna je najverjetnejša razdalja miona od protona v osnovnem stanju in kolikšna je energija fotona pri $2\mathrm p \to 1\mathrm s$, če je pri neskončno težkem jedru in elektronu $a_0 = 52\,917{,}7\,\mathrm{fm}$ in ionizacijska energija $13{,}60569\,\mathrm{eV}$? Zakaj je tak atom primeren za merjenje velikosti protona?
---
$a = 52\,917{,}7/185{,}84 \approx 284{,}7$ (v $\mathrm{fm}$) in $\Delta E = 0{,}75 \cdot 13{,}60569 \cdot 185{,}84 \approx 1896$ (v $\mathrm{eV}$); izmerjena vrednost je $1898\,\mathrm{eV}$. Foton je rentgenski. Mion je v povprečju $186$-krat bliže protonu, zato je verjetnost, da je znotraj njega, približno $186^3 \approx 6 \cdot 10^6$-krat večja kot pri elektronu. Končna velikost protona tako opazneje premakne stanja $\mathrm s$.
:::

## Pogoste napake

- **»Elektron kroži okrog jedra kot planet.«** V osnovnem stanju je $L^2 = 0$, gostota je krogelno simetrična in se s časom ne spreminja. Tira ni v nobenem stacionarnem stanju.
- **»Če je $l = 0$, elektron pade v jedro.«** Za to ni potrebna centrifugalna sila. Tesneje stisnjena valovna funkcija bi imela večjo kinetično energijo; najmanjša vsota kinetične in potencialne je pri razsežnosti $a$.
- **Velikost namesto projekcije.** $\sqrt{l(l + 1)}\,\hbar$ je velikost, $\hbar m$ projekcija. Največja projekcija je $l\hbar$ in je pri $l > 0$ manjša od velikosti.
- **»Najverjetnejša razdalja je tam, kjer je $\lvert\psi\rvert^2$ največja.«** Pri vprašanju o razdalji štejejo cele lupine, zato iščemo maksimum $r^2\lvert R\rvert^2$.
- **»Orbitali $2\mathrm s$ in $2\mathrm p$ imata v vseh atomih enako energijo.«** To velja za potencial $1/r$ v tem približku. V atomu z več elektroni efektivni potencial ni tak in energija je odvisna tudi od $l$.

## Povzetek

- **Komutatorji:** $[\hat L_x, \hat L_y] = \mathrm i\hbar\hat L_z$, $[\hat L^2, \hat L_z] = 0$; določeni sta velikost in ena komponenta.
- **Lastne vrednosti:** $\hbar^2l(l + 1)$ in $\hbar m$, $m = -l, \dots, l$. Komutatorji dopuščajo tudi polcele $l$, gibanje v prostoru le cele.
- **Sferne harmonike** $Y_{lm}$ so skupne lastne funkcije, parnost je $(-1)^l$.
- **Radialna enačba** za $u = rR$ ima efektivni potencial s členom $\frac{\hbar^2l(l + 1)}{2\mu r^2}$.
- **Energije** sledijo iz pogoja, da se vrsta konča:

$$E_n = -hcR_\infty\,\frac{\mu}{m_e}\,\frac{Z^2}{n^2}$$

- **Kvantna števila:** $l = 0, \dots, n - 1$; degeneracija je $n^2$, s spinom $2n^2$.
- **Radialna gostota** $P(r) = r^2\lvert R\rvert^2$; v $1\mathrm s$ je vrh pri $a/Z$, povprečje pri $\frac{3}{2}\,\frac{a}{Z}$.
- **Izotopi** premaknejo črte prek reducirane mase.
- **Izbirna pravila:** $\Delta l = \pm1$, $\Delta m = 0, \pm1$, ker so $x$, $y$, $z$ sestavljeni iz harmonik z $l = 1$.

## Za izpit

Znati moraš povedati:

- izračun komutatorja $[\hat L_x, \hat L_y]$ in njegov pomen;
- celoten dokaz z lestvičnima operatorjema za spekter $\hat L^2$ in $\hat L_z$ ter zakaj je $l$ pri gibanju v prostoru celo število;
- separacijo v centralnem potencialu in radialno enačbo za $u$;
- izpeljavo energij vodika: obnašanje na robovih, rekurzija, zakaj se vrsta konča;
- degeneracijo, najverjetnejšo in povprečno razdaljo, vpliv $Z$ in $\mu$;
- izbirni pravili in razlog zanju.

### Naloga 1

Atom tritija je v osnovnem stanju. Jedro razpade z $\beta^-$ v $\mathrm{^3He}$, izsevani elektron pa atom zapusti tako hitro, da se valovna funkcija preostalega elektrona medtem ne spremeni. Odriv in maso jedra zanemari. (a) S kolikšno verjetnostjo je nastali ion $\mathrm{He^+}$ v osnovnem stanju? (b) S kolikšno v $2\mathrm s$ in s kolikšno v $2\mathrm p$? (c) Izračunaj pričakovano vrednost elektronske energije tik po razpadu in jo primerjaj z osnovnim stanjem $\mathrm{He^+}$.

**Rešitev:**

1. (a) Naboj jedra se spremeni z $Z = 1$ na $Z = 2$. Dolžino merimo v enotah $a$. Pred razpadom je $u = 2r\,\mathrm e^{-r}$, osnovno stanje iona je $u_1 = 2 \cdot 2^{3/2}\,r\,\mathrm e^{-2r}$.
2. Kotna dela sta enaka, zato je prekrivanje
   $$c_1 = 4 \cdot 2^{3/2}\int_0^\infty r^2\mathrm e^{-3r}\,\mathrm dr = 4 \cdot 2^{3/2} \cdot \frac{2}{27} = \frac{16\sqrt 2}{27}$$
3. Verjetnost je $c_1^2 = \dfrac{512}{729} \approx 0{,}702$.
4. (b) Za $2\mathrm s$ iona je $u_2 = 2r(1 - r)\,\mathrm e^{-r}$. Prekrivanje je
   $$c_2 = 4\int_0^\infty r^2(1 - r)\,\mathrm e^{-2r}\,\mathrm dr = 4\left(\frac{2}{8} - \frac{6}{16}\right) = -\frac{1}{2}$$
   in verjetnost $\frac{1}{4}$.
5. Stanje $2\mathrm p$ ima $l = 1$, začetno $l = 0$. Sferni harmoniki sta ortogonalni, zato je verjetnost nič.
6. (c) Kinetična energija ostane $+13{,}6\,\mathrm{eV}$. Potencialna je bila $-27{,}2\,\mathrm{eV}$, z dvojnim nabojem pa je $-54{,}4\,\mathrm{eV}$. Vsota je $-40{,}8\,\mathrm{eV}$.
7. Odgovor: $70{,}2\,\%$ ionov je v osnovnem stanju, $25\,\%$ v $2\mathrm s$, noben v $2\mathrm p$; preostalih $4{,}8\,\%$ je v višjih stanjih $\mathrm s$ ali ioniziranih. Povprečna energija je za $13{,}6\,\mathrm{eV}$ nad osnovnim stanjem $\mathrm{He^+}$ ($-54{,}4\,\mathrm{eV}$).

### Naloga 2

Atom vodika je v stanju $2\mathrm p$ z $m = 1$. (a) Z lestvičnima operatorjema zapiši matriko $\hat L_x$ v bazi $Y_{11}, Y_{10}, Y_{1,-1}$ in poišči njene lastne vrednosti. (b) S kolikšnimi verjetnostmi dobimo posamezne izide pri meritvi $L_x$? (c) Preveri, da neenačba $\sigma_{L_x}\sigma_{L_y} \ge \frac{\hbar}{2}\lvert\langle L_z\rangle\rvert$ velja. (d) Meritev $L_x$ je dala $0$. Takoj zatem izmerimo $L_z$. Kaj dobimo?

**Rešitev:**

1. (a) $\hat L_x = \frac{1}{2}(\hat L_+ + \hat L_-)$. Pri $l = 1$ je koren v formuli za vsak dovoljeni korak $\sqrt 2$, zato je
   $$\hat L_x = \frac{\hbar}{\sqrt 2}\begin{pmatrix}0 & 1 & 0\\ 1 & 0 & 1\\ 0 & 1 & 0\end{pmatrix}$$
2. Karakteristična enačba za $\lambda$ v enotah $\hbar$ je $-\lambda^3 + \lambda = 0$, torej $\lambda = 1, 0, -1$. Isti izidi kot za $L_z$, saj os $z$ ni nič posebnega.
3. Normirani lastni vektorji so $\frac{1}{2}(1, \sqrt 2, 1)$ za $+\hbar$, $\frac{1}{\sqrt 2}(1, 0, -1)$ za $0$ in $\frac{1}{2}(1, -\sqrt 2, 1)$ za $-\hbar$.
4. (b) Stanje je $(1, 0, 0)$. Kvadrati prvih komponent so verjetnosti: $\frac{1}{4}$, $\frac{1}{2}$, $\frac{1}{4}$.
5. (c) $\langle L_x\rangle = 0$ in $\langle L_x^2\rangle = \left(\frac{1}{4} + \frac{1}{4}\right)\hbar^2 = \frac{1}{2}\hbar^2$; za $L_y$ je zaradi simetrije okrog osi $z$ enako. Zmnožek odklonov je $\frac{1}{2}\hbar^2$, desna stran neenačbe prav tako. Velja enačaj.
6. (d) Po meritvi je stanje $\frac{1}{\sqrt 2}(1, 0, -1)$. Meritev $L_z$ da $+\hbar$ ali $-\hbar$, vsako z verjetnostjo $\frac{1}{2}$, vrednosti $0$ pa nikoli.
7. Odgovor: izidi za $L_x$ so $\hbar, 0, -\hbar$ z verjetnostmi $\frac{1}{4}, \frac{1}{2}, \frac{1}{4}$. Prvotna vrednost $L_z = \hbar$ se po meritvi $L_x$ izgubi.

### Naloga 3

a) Iz $[\hat x, \hat p_x] = \mathrm i\hbar$ izpelji $[\hat L_x, \hat L_y]$. b) Dokaži, da je pri lastni vrednosti $\hbar^2\lambda$ operatorja $\hat L^2$ število $m$ omejeno in da je $\lambda = l(l + 1)$, kjer je $l$ največji $m$. c) Zakaj se mora potenčna vrsta v radialni enačbi vodika končati? d) Utemelji, ali drži: »V centralnem potencialu je energija odvisna samo od $n$.«

**Rešitev:**

1. a) Različne koordinate in gibalne količine komutirajo. Od štirih členov v $[\hat y\hat p_z - \hat z\hat p_y, \hat z\hat p_x - \hat x\hat p_z]$ ostaneta $\hat y\hat p_x[\hat p_z, \hat z] = -\mathrm i\hbar\hat y\hat p_x$ in $\hat x\hat p_y[\hat z, \hat p_z] = \mathrm i\hbar\hat x\hat p_y$. Vsota je $\mathrm i\hbar\hat L_z$.
2. b) Za normirano $Y$ je kvadrat norme $\hat L_\pm Y$ enak $\int Y^*\hat L_\mp\hat L_\pm Y\,\mathrm d\Omega = \hbar^2(\lambda - m^2 \mp m)$, kjer je $\mathrm d\Omega = \sin\vartheta\,\mathrm d\vartheta\,\mathrm d\varphi$. Norma ni negativna, torej je $m^2 + \lvert m\rvert \le \lambda$ in $m$ je omejen.
3. Pri največjem $m = l$ funkcija $\hat L_+Y$ ne more imeti vrednosti $l + 1$, zato je nič. Iz $\lambda - l^2 - l = 0$ sledi trditev.
4. c) Če se ne konča, je $c_{k+1}/c_k \approx 2/k$, zato $w$ raste skoraj tako hitro kot $\mathrm e^{2\rho}$ in $u = \rho^{l+1}\mathrm e^{-\rho}w$ raste čez vse meje. Tako stanje se ne da normirati.
5. d) Trditev ne drži za splošen centralni potencial. Efektivni potencial vsebuje $l$, zato je na splošno od njega odvisna tudi energija. Od $l$ ni odvisna pri $1/r$, če stanja štejemo z $n = N + l + 1$. Pri natrijevem atomu imata zunanji elektron v $3\mathrm s$ in elektron v $3\mathrm p$ različni energiji; prehod med njima je rumena natrijeva svetloba.

## Drugače: Korak za korakom s številkami

Zgradimo radialno funkcijo stanja $3\mathrm s$ iz rekurzije. Za $l = 0$ je

$$c_{k+1} = \frac{2(k + 1) - \rho_0}{(k + 1)(k + 2)}\,c_k$$

Pri $n = 3$ je $\rho_0 = 6$ in $\rho = \frac{r}{3a}$. Začnemo s $c_0 = 1$.

1. $c_1 = \dfrac{2 - 6}{1 \cdot 2} = -2$.
2. $c_2 = \dfrac{4 - 6}{2 \cdot 3} \cdot (-2) = \dfrac{2}{3}$.
3. $c_3 = \dfrac{6 - 6}{3 \cdot 4} \cdot \dfrac{2}{3} = 0$; od tod naprej so vsi nič.

Polinom je $w = 1 - 2\rho + \frac{2}{3}\rho^2$. Ničli sta pri $\rho = \frac{3 \pm \sqrt 3}{2}$, torej pri $r \approx 1{,}90\,a$ in $r \approx 7{,}10\,a$. Dva radialna vozla, kot pove $n - l - 1 = 2$.

Kaj pa, če energijo zgrešimo le malo? Vzemimo $\rho_0 = 5{,}9$. Koeficienti so $1$; $-1{,}95$; $0{,}6175$; $0{,}00515$; $0{,}00054$; … Četrti ni nič in za njim jih pride neskončno. Primerjajmo $u = \rho\,\mathrm e^{-\rho}w$:

| $\rho$ | $u$ pri $\rho_0 = 6$ | $u$ pri $\rho_0 = 5{,}9$ |
|---|---|---|
| $2$ | $-0{,}090$ | $-0{,}102$ |
| $5$ | $0{,}258$ | $0{,}284$ |
| $10$ | $0{,}022$ | $0{,}354$ |
| $15$ | $0{,}0006$ | $10{,}8$ |

Do $\rho = 5$ sta funkciji podobni, potem druga pobegne. Tako deluje tudi numerično iskanje energij: energijo popravljamo, dokler se rep ne umiri.

## Drugače: Bolj natančno

**Zakaj $\Delta l = \pm1$.** Za sferne harmonike velja

$$\cos\vartheta\,Y_{lm} = A_{l+1,m}Y_{l+1,m} + A_{lm}Y_{l-1,m}$$

$$A_{lm} = \sqrt{\frac{l^2 - m^2}{4l^2 - 1}}$$

Pri $l = 0$ drugega člena ni. Preizkus: $\cos\vartheta\,Y_{00} = \frac{1}{\sqrt{4\pi}}\cos\vartheta = \frac{1}{\sqrt 3}Y_{10}$ in $A_{10} = \frac{1}{\sqrt 3}$. Za $z = r\cos\vartheta$ je integral z $Y_{l'm'}^*$ zato neničelen le pri $l' = l \pm 1$ in $m' = m$. Da $\Delta l$ ne more biti sod, sledi že iz parnosti: $\vec r$ pri zrcaljenju spremeni predznak, zato morata imeti stanji nasprotno parnost.

**Od kod degeneracija po $l$.** V Keplerjevem problemu se ohranja vektor, ki kaže proti pericentru; tir se zato ne suče. Ustrezni operator pri vodiku komutira s $\hat H$ in povezuje stanja z različnimi $l$ pri istem $n$. Majhen popravek potenciala to simetrijo pokvari, krogelna simetrija pa ostane.

**Česa ta model ne vsebuje.** Relativistični popravek kinetične energije in sklopitev spina s tirno vrtilno količino razcepita nivoje v **fino strukturo**, v vodiku pri $n = 2$ za nekaj $10^{-5}\,\mathrm{eV}$. Sklopitev s spinom protona da še manjšo **hiperfino strukturo**. Zato se izračunana $\lambda_{\mathrm H}$ iz Primera 3 od izmerjene razlikuje za približno $0{,}01\,\mathrm{nm}$, razmik med $\mathrm H$ in $\mathrm D$ pa je skoraj natančen: popravek je pri obeh izotopih skoraj enak.

**Pogoj $u(0) = 0$.** Pri $l = 0$ bi enačbo za $r > 0$ rešila tudi funkcija z $u(0) \neq 0$, ki se celo da normirati. Potem je $\psi \propto 1/r$ in njen Laplaceov operator vsebuje v izhodišču dodatni točkasti člen, ki ga v Schrödingerjevi enačbi nič ne izravna. Zato ni rešitev v celem prostoru.

## Drugače: Uporaba v stroki

**Astronomija.** Prehod $3 \to 2$ da rdečo svetlobo meglic, v katerih zvezde ionizirajo vodik. Iz premika črte določijo hitrost plina vzdolž smeri opazovanja. Količino devterija merijo predvsem z ultravijoličnimi črtami, ki jih $\mathrm H$ in $\mathrm D$ v hladnem plinu absorbirata iz stanja $n = 1$.

**Analiza izotopov.** V fuzijskih napravah iz jakosti črt $\mathrm H$, $\mathrm D$ in $\mathrm T$ okrog $656\,\mathrm{nm}$ ocenjujejo sestavo plazme. Potrebujejo spektrometer z ločljivostjo iz Primera 3 ali boljšo.

**Računska kemija.** Kotni deli osnovnih funkcij, s katerimi programi računajo molekule, so navadno realne kombinacije sfernih harmonik. Radialni del največkrat sestavijo iz Gaussovih funkcij, ker so integrali med različnimi jedri z njimi mnogo lažji.

**Polprevodniki.** Elektron in vrzel se lahko vežeta v **eksciton**, ki ima v preprostem modelu nivoje $1/n^2$. V mnogih polprevodnikih sta efektivni masi majhni in kristal privlak zasenči, zato je polmer namesto $0{,}05\,\mathrm{nm}$ pogosto nekaj nanometrov, vezavna energija pa le nekaj do nekaj deset milielektronvoltov.

## Preveri se

? Katera trditev o vodikovem atomu v približku te lekcije je pravilna?
- V osnovnem stanju je velikost vrtilne količine zaradi gibanja okrog jedra $\hbar$.
~ To je Bohrova predpostavka. Račun da l = 0, torej nič.
- Pri $n = 3$ lahko $l$ zavzame vrednosti $1$, $2$ in $3$.
~ Najmanjši l je 0 in največji n − 1, torej 0, 1 in 2.
+ Pri $n = 3$ ima atom brez upoštevanja spina devet linearno neodvisnih stanj z isto energijo.
- Stanje z $l = 2$ in $m = 2$ ima vse tri komponente vrtilne količine natančno določene.
~ Določeni sta velikost in komponenta z. Drugi dve nista, ker komponente ne komutirajo.
> $1 + 3 + 5 = 9 = 3^2$.

? Graf kaže radialno verjetnostno gostoto elektrona v vodikovem atomu v stanju z $l = 1$. Kolikšna energija je potrebna za ionizacijo atoma iz tega stanja, v elektronvoltih? Za osnovno stanje je $13{,}60\,\mathrm{eV}$.
:::risba graf
opis: Radialna verjetnostna gostota v odvisnosti od razdalje. Krivulja ima manjši vrh pri 3, ničlo pri 6 in večji vrh pri 12, nato pada.
x: 0 .. 26 | 2 | r/a
y: 0 .. 0,12 | 0,02 | P(r) · a
f: 0,014632*x^4*(1-x/6)^2*exp(-2*x/3) | modra debelo
:::
= 1,51 | 0,02
~ 3,40 | Iz enega vozla si sklepal n = 2. Pri l = 1 je n = 1 + 1 + 1 = 3.
~ 4,53 | Delil si z n; energija pada s kvadratom glavnega kvantnega števila.
~ 0,85 | Vzel si n = 4. Ničla pri r = 0 ni radialni vozel.
> En vozel pomeni $n - l - 1 = 1$, torej $n = 3$ in $13{,}60/9 \approx 1{,}51\,\mathrm{eV}$.

? Študent išče najverjetnejšo razdaljo elektrona od jedra v osnovnem stanju vodika: »(1) Valovna funkcija je sorazmerna z $\mathrm e^{-r/a}$. (2) Verjetnostna gostota za razdaljo je zato sorazmerna z $\mathrm e^{-2r/a}$. (3) Ta funkcija pada, največja je pri najmanjšem $r$. (4) Najverjetnejša razdalja je $0$.« Kje je napaka?
- V koraku (1): v osnovnem stanju je eksponent $-r/(2a)$.
~ Tak eksponent ima stanje z n = 2.
+ V koraku (2): manjka faktor $r^2$ zaradi prostornine krogelne lupine.
- V koraku (3): funkcija $\mathrm e^{-2r/a}$ ima vrh pri $r = a$.
~ Eksponentna funkcija sama vrha nima; vrh nastane šele z r².
- Napake ni, elektron je najverjetneje v jedru.
~ V jedru je največja gostota na enoto prostornine, ne verjetnost za razdaljo.
> Pravilno je $P(r) \propto r^2\mathrm e^{-2r/a}$ z vrhom pri $r = a$.

? Razvrsti prehode od najkrajše do najdaljše valovne dolžine izsevane svetlobe.
1. $\mathrm{He^+}$, $2 \to 1$
2. $\mathrm H$, $2 \to 1$
3. $\mathrm{He^+}$, $3 \to 2$
4. $\mathrm H$, $3 \to 2$
5. $\mathrm H$, $4 \to 3$
> Energije v enotah $13{,}6\,\mathrm{eV}$ so $3$; $0{,}75$; $0{,}556$; $0{,}139$ in $0{,}049$. Naboj $Z = 2$ energijo štirikrat poveča.

? Med zvezdo in teleskopom je hladen oblak atomarnega vodika. V njegovem absorpcijskem spektru so močne črte v ultravijoličnem, črte pri $656\,\mathrm{nm}$ pa skoraj ni. Zakaj?
- Ker je prehod $2 \to 3$ po izbirnih pravilih prepovedan.
~ Dovoljen je, na primer iz 2p v 3d. V vročih atmosferah zvezd ga v absorpciji vidimo.
- Ker ima foton pri $656\,\mathrm{nm}$ premalo energije, da bi ga katerikoli vodikov atom absorbiral.
~ Atom v stanju n = 2 ga absorbira. Vprašanje je, koliko takih atomov je.
+ Ker so v hladnem oblaku skoraj vsi atomi v $n = 1$, od koder absorpcija zahteva ultravijolični foton.
- Ker oblak svetlobo pri $656\,\mathrm{nm}$ sproti izseva v isti smeri.
~ Brez absorpcije ni česa izsevati, sevanje pa bi šlo v vse smeri.
> Nivo $n = 2$ je $10{,}2\,\mathrm{eV}$ nad osnovnim, kar je pri nizki temperaturi skoraj nedosegljivo.

:::simboli
\vec L | vektor vrtilne količine | \vec L = \vec r \times \vec p | J\,s
\hat L_x, \hat L_y, \hat L_z | operatorji komponent vrtilne količine | \hat L_z = \hat x\hat p_y - \hat y\hat p_x | J\,s
\hat L | operator vrtilne količine | \hat L^2 = \hat L_x^2 + \hat L_y^2 + \hat L_z^2 | J\,s
\hat L_\pm, \hat L_\mp, \hat L_+, \hat L_- | operatorja zviševanja in zniževanja | \hat L_\pm = \hat L_x \pm \mathrm i\hat L_y | J\,s
L_x, L_y, L_z | komponente vrtilne količine | | J\,s
\hat x, \hat y, \hat z | operatorji koordinat | | m
\hat p_x, \hat p_y, \hat p_z | operatorji komponent gibalne količine | \hat p_x = -\mathrm i\hbar\frac{\partial}{\partial x} | kg\,m/s
\hat H | Hamiltonov operator | | J
Y_{lm} | sferna harmonika | | –
Y_{l,m\pm1}, Y_{l+1,m}, Y_{l-1,m}, Y_{l'm'} | sosednje sferne harmonike | | –
Y_{1,-1}, Y_{11}, Y_{1m} | sferne harmonike z $l = 1$ | | –
Y_x | kotni del orbitale $p_x$ | | –
Y | kotni del valovne funkcije | | –
l | tirno kvantno število | | –
m | magnetno kvantno število | | –
n | glavno kvantno število | n = N + l + 1 | –
n_1, n_2 | glavni kvantni števili spodnjega in zgornjega nivoja | | –
k | zaporedna številka člena vrste | | –
\vartheta | kot od osi z | | –
\varphi | kot okrog osi z | | –
\beta | kot od osi x | | –
\delta_{ll'}, \delta_{mm'} | 1 pri enakih indeksih, sicer 0 | | –
r | razdalja med delcema | | m
\psi | valovna funkcija | \psi = R\,Y_{lm} | m^{-3/2}
R | radialni del valovne funkcije | | m^{-3/2}
u | pomožna radialna funkcija | u = r\,R | m^{-1/2}
V | potencialna energija | V = -\frac{Ze_0^2}{4\pi\varepsilon_0r} | J
V_{\mathrm{ef}} | efektivni potencial | V_{\mathrm{ef}} = V + \frac{\hbar^2l(l + 1)}{2\mu r^2} | J
E | energija | | J
E_n | energija n-tega nivoja | E_n = -hcR_\infty\frac{\mu}{m_e}\frac{Z^2}{n^2} | J
E_{\mathrm i} | ionizacijska energija | | eV
\Delta E | energija fotona | | eV
\mu | reducirana masa | \mu = \frac{m_eM}{m_e + M} | kg
m_e | masa elektrona | | kg
M | masa jedra | | kg
Z | vrstno število jedra | | –
a | dolžina, po kateri merimo atom | a = \frac{4\pi\varepsilon_0\hbar^2}{\mu e_0^2} | m
a_0 | Bohrov polmer | a_0 = \frac{4\pi\varepsilon_0\hbar^2}{m_ee_0^2} | m
e_0 | osnovni naboj | | C
\varepsilon_0 | influenčna konstanta | | A\,s\,V^{-1}\,m^{-1}
\hbar | reducirana Planckova konstanta | \hbar = \frac{h}{2\pi} | J\,s
h | Planckova konstanta | | J\,s
c | hitrost svetlobe | | m/s
R_\infty | Rydbergova konstanta | | m^{-1}
\lambda | valovna dolžina | | m | v dokazu lestvice: lastna vrednost brez enote
\kappa | konstanta pojemanja | \kappa = \frac{\sqrt{-2\mu E}}{\hbar} | m^{-1}
\rho | brezrazsežna razdalja | \rho = \kappa r | –
\rho_0 | parameter energije | \rho_0 = \frac{2Z}{\kappa a} | –
w | polinomski del radialne funkcije | w = \sum_kc_k\rho^k | –
c_k, c_{k+1} | koeficienta vrste | | –
c_m | koeficient v razvoju po harmonikah | | –
c_1, c_2 | prekrivanji s stanjema iona | | –
s | razdalja v enotah a | s = \frac{Zr}{a} | –
P | verjetnost ali radialna verjetnostna gostota | P(r) = r^2\lvert R\rvert^2 | | gostota ima enoto $\mathrm{m^{-1}}$
A_{lm}, A_{l+1,m} | koeficienta pri množenju s kosinusom | A_{lm} = \sqrt{\frac{l^2 - m^2}{4l^2 - 1}} | –
\sigma_{L_x}, \sigma_{L_y} | standardna odklona komponent | | J\,s
i | imaginarna enota | | –
e | osnova naravnih logaritmov | | –
d | znak za odvajanje ali integriranje | |
:::

<<RACUN
odvod: -(2*x^2+2*x+1)*exp(-2*x) | x | 4*x^2*exp(-2*x)
odvod: (1-2*x)*exp(-2*x)/exp(-x) | x | (2*x-3)*exp(-x)
vrednost: 1-5*exp(-2) | 0.3233
vrednost: 1.5*52.9177 | 79.4
vrednost: 52.9177/2 | 26.46
vrednost: 1-(sqrt(2)/2)^3 | 0.6464
vrednost: 1-sqrt(2)/2 | 0.2929
vrednost: 1836.15267/1837.15267 | 0.9994557
vrednost: 3670.48297/3671.48297 | 0.9997276
vrednost: 13.605693*0.9994557 | 13.59829
vrednost: 13.605693*0.9997276 | 13.60199
vrednost: 36/(5*1.0973732)*100 | 656.112
vrednost: 656.1123/0.9994557 | 656.470
vrednost: 656.1123/0.9997276 | 656.291
vrednost: 1/(4*1.0973732*0.99986293*(1/16-1/36))*100 | 656.202
vrednost: 656.4696-656.2910 | 0.1786
vrednost: 656.2/(656.2910-656.2022) | 7390
vrednost: 206.76828*1836.15267/(206.76828+1836.15267) | 185.84
vrednost: 52917.72/185.8408 | 284.7
vrednost: 0.75*13.605693*185.8408 | 1896
vrednost: 185.84^3/10^6 | 6.42
vrednost: (16*sqrt(2)/27)^2 | 0.7023
enako: 4*(2/8-6/16) | -1/2
vrednost: 1-512/729-1/4 | 0.0477
vrednost: 13.6-54.4 | -40.8
enako: 4*6/16 | 3/2
vrednost: 3*(3+sqrt(3))/2 | 7.098
vrednost: 3*(3-sqrt(3))/2 | 1.902
vrednost: (4-5.9)/6*(2-5.9)/2 | 0.6175
vrednost: (6-5.9)/12*0.6175 | 0.005146
vrednost: 2*exp(-2)*(1-4+8/3) | -0.0902
vrednost: 5*exp(-5)*(1-10+50/3) | 0.2583
vrednost: 13.6/9 | 1.511
vrednost: 64/(729*6) | 0.014632
enako: 4*(1/4-1/9) | 5/9
odvod: x^2*exp(-x) | x | (2*x-x^2)*exp(-x)
>>
