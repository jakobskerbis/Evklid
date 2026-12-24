---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Isti podatki so shranjeni na dveh diskih. Vsak od njiju v petih letih odpove z verjetnostjo $0{,}1$. V računalniškem centru dva napajalnika oskrbujeta isti strežnik in tudi vsak od njiju odpove z verjetnostjo $0{,}1$. Obakrat nas zanima isto: kolikšna je verjetnost, da odpovesta **oba**?

Če odpovedi nimata nič skupnega, je odgovor $0{,}1 \cdot 0{,}1 = 0{,}01$. Če imata diska isto serijsko napako ali oba napajalnika uniči isti udar strele, je lahko tudi $0{,}1$, torej desetkrat več. O vsakem delu posebej vemo vse, o sistemu pa premalo.

Manjka podatek o tem, kako se količini obnašata **skupaj**. Nosi ga slučajni vektor.

## Razlaga

### Plošča z utežmi

Spletna storitev teče na dveh strežnikih. $X$ je število izpadov prvega v enem mesecu (0, 1 ali 2), $Y$ število izpadov drugega (0 ali 1). Dolgoletni dnevniki dajo verjetnosti parov. Predstavljaj si jih kot krožne uteži na plošči: vodoravno beremo $X$, navpično $Y$, ploščina kroga je sorazmerna z verjetnostjo, vse uteži skupaj tehtajo 1.

:::risba skica
opis: Dve plošči z utežmi za X = 0, 1, 2 in Y = 0, 1. Leva plošča A: v vrstici Y = 0 so uteži 0,40; 0,15; 0,05, v vrstici Y = 1 uteži 0,10; 0,15; 0,15. Desna plošča B: v vrstici Y = 0 so uteži 0,30; 0,18; 0,12, v vrstici Y = 1 uteži 0,20; 0,12; 0,08.
območje: -0,3; -0,2 .. 7,9; 3,6
enota: 36
napis: 2; 3,3 | plošča A | sredina | debelo
napis: 6; 3,3 | plošča B | sredina | debelo
krog: 1; 1 | 0,42 | modra polno
krog: 2; 1 | 0,26 | modra polno
krog: 3; 1 | 0,15 | modra polno
krog: 1; 2,3 | 0,21 | modra polno
krog: 2; 2,3 | 0,26 | modra polno
krog: 3; 2,3 | 0,26 | modra polno
krog: 5; 1 | 0,36 | oranžna polno
krog: 6; 1 | 0,28 | oranžna polno
krog: 7; 1 | 0,23 | oranžna polno
krog: 5; 2,3 | 0,30 | oranžna polno
krog: 6; 2,3 | 0,23 | oranžna polno
krog: 7; 2,3 | 0,19 | oranžna polno
napis: 0,1; 1 | Y=0 | sredina
napis: 0,1; 2,3 | Y=1 | sredina
napis: 1; 0,2 | X=0 | sredina
napis: 2; 0,2 | X=1 | sredina
napis: 3; 0,2 | X=2 | sredina
napis: 5; 0,2 | X=0 | sredina
napis: 6; 0,2 | X=1 | sredina
napis: 7; 0,2 | X=2 | sredina
podnapis: Plošči z enakimi vsotami vrstic in stolpcev, a različno razporejenimi utežmi
:::

Ploščo A zapišemo s tabelo in ji na rob dodamo vsote:

| | $Y = 0$ | $Y = 1$ | vsota |
|---|---|---|---|
| $X = 0$ | 0,40 | 0,10 | **0,50** |
| $X = 1$ | 0,15 | 0,15 | **0,30** |
| $X = 2$ | 0,05 | 0,15 | **0,20** |
| vsota | **0,60** | **0,40** | 1 |

Zadnji stolpec je porazdelitev samega $X$, spodnja vrstica porazdelitev samega $Y$. Ker stojita na robu tabele, jima rečemo **robni porazdelitvi**.

:::premisli
Denimo, da poznaš samo krepke robne vsote. Najmanj koliko od šestih notranjih verjetnosti moraš še izmeriti, da lahko izračunaš preostale?
---
Dve. V vsaki vrstici zadošča ena, ker drugo da vsota vrstice; v zadnji vrstici pa obe določita vsoti stolpcev. V splošni tabeli z $r$ vrsticami in $s$ stolpci jih je prostih $(r-1)(s-1)$. Prav zato je mogoče, da imata plošči A in B enake robove.
:::

### Skupna porazdelitev

**Definicija.** Naj bosta $X$ in $Y$ slučajni spremenljivki na istem verjetnostnem prostoru. Par $(X, Y)$ je **slučajni vektor**, njegova **skupna porazdelitvena funkcija** je

$$F(x, y) = P(X \le x,\ Y \le y)$$

za vse $x, y \in \mathbb{R}$. Vejica v oklepaju pomeni »in hkrati«. Na sliki je $F(x,y)$ teža vseh uteži levo in spodaj od točke $(x, y)$, vključno z robom. Na plošči A je $F(1, 0) = 0{,}40 + 0{,}15 = 0{,}55$. Enako definiramo vektor $(X_1, \dots, X_n)$ z $n$ komponentami.

Težo pravokotnika dobimo z odštevanjem dveh pasov; vogal, ki smo ga odšteli dvakrat, enkrat prištejemo. Za $a < b$ in $c < d$ je

$$\begin{aligned} &P(a < X \le b,\ c < Y \le d) \\ &\quad = F(b,d) - F(a,d) \\ &\qquad - F(b,c) + F(a,c). \end{aligned}$$

Robni porazdelitveni funkciji dobimo, ko drugi komponenti pustimo vse možnosti:

$$F_X(x) = \lim_{y \to \infty} F(x, y)$$
$$F_Y(y) = \lim_{x \to \infty} F(x, y).$$

**Diskretni vektor** ima končno ali števno mnogo vrednosti $(x_i, y_j)$ z verjetnostmi $p_{ij} = P(X = x_i, Y = y_j)$. Te so nenegativne in imajo vsoto 1. Robni verjetnosti sta

$$P(X = x_i) = \sum_j p_{ij}$$
$$P(Y = y_j) = \sum_i p_{ij}.$$

**Zvezni vektor** namesto posameznih uteži nosi pesek, raztresen po ravnini. **Skupna gostota** $f(x, y) \ge 0$ je višina peska nad točko, verjetnost območja $A$ pa prostornina nad njim:

$$P\big((X, Y) \in A\big) = \iint_A f(x, y)\,dx\,dy$$
$$\iint_{\mathbb{R}^2} f(x,y)\,dx\,dy = 1$$

Robno gostoto dobimo, ko ves pesek nad navpičnico pri izbranem $x$ »zmetemo« na os $x$. Vsoto torej zamenja integral:

$$f_X(x) = \int_{-\infty}^{\infty} f(x, y)\,dy$$
$$f_Y(y) = \int_{-\infty}^{\infty} f(x, y)\,dx.$$

### Dva zahtevka v isti sekundi

V isti sekundi na strežnik na slepo in neodvisno prideta dva zahtevka. Naj bo $X$ čas poznejšega, $Y$ čas zgodnejšega (v sekundah od začetka). Vedno je $0 \le Y \le X \le 1$, zato pesek leži samo na trikotniku. Neurejena časa sta enakomerno porazdeljena po kvadratu; ob preimenovanju v zgodnejšega in poznejšega kvadrat prepognemo po diagonali. Višina se podvoji: $f(x, y) = 2$ na trikotniku in $0$ drugje.

:::risba graf
opis: Trikotnik z oglišči (0, 0), (1, 0) in (1, 1), na katerem je gostota 2. Navpična črta pri x = 0,6 v trikotniku sega od y = 0 do y = 0,6.
x: -0,1 .. 1,2 | 0,5 | x
y: -0,1 .. 1,2 | 0,5 | y
enako: da
lik: 0; 0 -> 1; 0 -> 1; 1 | modra
črta: 0,6; 0 -> 0,6; 0,6 | oranžna debelo
napis: 0,8; 0,35 | f = 2 | sredina
napis: 0,35; 0,75 | f = 0 | sredina
podnapis: Pri izbranem x integriramo po y od 0 do x
:::

Oranžna črta pokaže meji: pri danem $x$ teče $y$ od $0$ do $x$, pri danem $y$ pa $x$ od $y$ do $1$. Zato je

$$f_X(x) = \int_0^x 2\,dy = 2x, \qquad 0 \le x \le 1,$$
$$f_Y(y) = \int_y^1 2\,dx = 2(1-y), \qquad 0 \le y \le 1.$$

Čeprav je skupna gostota konstantna, robni nista: dolge navpičnice naberejo več peska.

### Kdaj ena količina o drugi ne pove ničesar

Primerjaj stolpca plošče B. V vsaki vrstici je razmerje med utežema za $Y = 0$ in $Y = 1$ enako $3 : 2$. Če izveš $X$, se napoved za $Y$ ne spremeni. Na plošči A pa je razmerje pri $X = 0$ enako $4 : 1$, pri $X = 2$ le $1 : 3$.

**Definicija.** $X$ in $Y$ sta **neodvisni**, če za vse $x, y \in \mathbb{R}$ velja

$$F(x, y) = F_X(x)\,F_Y(y).$$

Komponente $X_1, \dots, X_n$ so neodvisne, če je njihova skupna porazdelitvena funkcija za vse argumente produkt vseh $n$ robnih.

**Izrek (diskretni primer).** Diskretni $X$ in $Y$ sta neodvisni natanko tedaj, ko je za **vse** pare $i, j$

$$P(X = x_i,\ Y = y_j) = P(X = x_i)\,P(Y = y_j).$$

**Dokaz.** ($\Leftarrow$) Seštejemo po vseh $x_i \le x$ in $y_j \le y$. Dvojna vsota produktov razpade na produkt vsot, torej $F(x,y) = F_X(x) F_Y(y)$. ($\Rightarrow$) Formula za pravokotnik in definicija dasta za $a < x_i$, $c < y_j$

$$\begin{aligned} &P(a < X \le x_i,\ c < Y \le y_j) \\ &\quad = \big(F_X(x_i) - F_X(a)\big) \\ &\qquad \cdot \big(F_Y(y_j) - F_Y(c)\big). \end{aligned}$$

Ko gresta $a \to x_i$ in $c \to y_j$ od spodaj, se pravokotnik skrči v točko (verjetnost je zvezna na padajočem zaporedju dogodkov). Leva stran gre proti $P(X = x_i, Y = y_j)$, desna proti produktu robnih verjetnosti. $\blacksquare$

**Izrek (zvezni primer).** Naj ima $(X, Y)$ gostoto. $X$ in $Y$ sta neodvisni natanko tedaj, ko je $f_X(x)\,f_Y(y)$ skupna gostota, torej ko je $f(x, y) = f_X(x)\,f_Y(y)$ povsod, razen morda na množici s ploščino 0.

**Dokaz.** Če enakost velja, integral po $(-\infty, x] \times (-\infty, y]$ razpade na produkt $F_X(x) F_Y(y)$. Obratno: če je $F = F_X F_Y$, imata gostoti $f$ in $f_X f_Y$ enak integral po vsakem pravokotniku, zato se razlikujeta kvečjemu na množici s ploščino 0. $\blacksquare$

Od tod hitra preizkusa za **odvisnost**:

- v tabeli zadošča ena celica, ki ni produkt svojih robov (na A je $0{,}40 \ne 0{,}50 \cdot 0{,}60 = 0{,}30$);
- če območje, kjer je gostota pozitivna, ni pravokotno (natančneje: ni produkt množice na osi $x$ in množice na osi $y$), sta spremenljivki odvisni. Pri dveh zahtevkih, kjer je območje trikotnik, je $f(0{,}2;\, 0{,}8) = 0$, produkt robnih gostot pa $0{,}4 \cdot 0{,}4 = 0{,}16$; enako je v okolici te točke.

### Ena številka za skupno nihanje

V točki $(E(X), E(Y))$ ploščo razdelimo na štiri kvadrante. V desnem zgornjem in levem spodnjem imata odmika od pričakovanih vrednosti enak predznak, v drugih dveh nasprotnega. Kovarianca stehta, katera stran prevlada.

**Definicija.** Če imata $X$ in $Y$ končni disperziji, je njuna **kovarianca**

$$K(X, Y) = E\big((X - E(X))(Y - E(Y))\big)$$
$$K(X, Y) = E(XY) - E(X)\,E(Y)$$

Druga oblika sledi iz linearnosti: zmnožimo oklepaja, srednja člena in zadnji dajo $-2E(X)E(Y) + E(X)E(Y)$. Pri tem v diskretnem in v zveznem primeru velja

$$E(XY) = \sum_{i,j} x_i y_j\, p_{ij}$$
$$E(XY) = \iint xy\,f(x,y)\,dx\,dy$$

Na plošči A prispevata le celici z $Y = 1$ in $X \ge 1$: $E(XY) = 0{,}15 + 2 \cdot 0{,}15 = 0{,}45$. Ker je $E(X) = 0{,}7$ in $E(Y) = 0{,}4$, je $K = 0{,}45 - 0{,}28 = 0{,}17$. Izpadi se radi pojavijo skupaj.

Iz definicije z množenjem dobimo še $K(X, X) = D(X)$ in za poljubni števili $a, b$

$$D(aX + bY) = a^2 D(X) + b^2 D(Y) + 2ab\,K(X, Y).$$

Kovarianca je odvisna od enot. Zato jo delimo s standardnima odklonoma.

**Definicija.** Če je $D(X) > 0$ in $D(Y) > 0$ (obe končni), je **korelacijski koeficient**

$$\rho(X, Y) = \frac{K(X, Y)}{\sigma(X)\,\sigma(Y)}.$$

Za ploščo A je $D(X) = 1{,}1 - 0{,}49 = 0{,}61$ in $D(Y) = 0{,}4 - 0{,}16 = 0{,}24$, torej $\rho = \frac{0{,}17}{\sqrt{0{,}61 \cdot 0{,}24}} \approx 0{,}44$.

**Izrek.** Velja $-1 \le \rho(X, Y) \le 1$. Enakost $|\rho| = 1$ velja natanko tedaj, ko obstajata števili $a \ne 0$ in $b$, da je $Y = aX + b$ z verjetnostjo 1; predznak $\rho$ je tedaj predznak $a$.

**Dokaz.** Vzemimo standardizirani spremenljivki $U = \frac{X - E(X)}{\sigma(X)}$ in $V = \frac{Y - E(Y)}{\sigma(Y)}$. Zanju je $D(U) = D(V) = 1$ in $K(U, V) = \rho$. Disperzija ni negativna, zato

$$0 \le D(V \mp U) = 2 \mp 2\rho,$$

kar da $\rho \le 1$ in $\rho \ge -1$. Če je $\rho = 1$, je $D(V - U) = 0$. Spremenljivka z disperzijo 0 je z verjetnostjo 1 enaka svoji pričakovani vrednosti, tu 0. Torej je $V = U$, kar je linearna zveza s pozitivnim $a = \sigma(Y)/\sigma(X)$. Pri $\rho = -1$ enako sklepamo iz $D(V + U) = 0$. Obratno, če je $Y = aX + b$, je $K(X, Y) = a D(X)$ in $\sigma(Y) = |a| \sigma(X)$, zato $\rho = a/|a|$. $\blacksquare$

### Neodvisnost in nekoreliranost

**Izrek.** Če sta $X$ in $Y$ neodvisni in imata končni disperziji, je $K(X, Y) = 0$; če sta disperziji tudi pozitivni, je $\rho = 0$.

**Dokaz.** V diskretnem primeru je

$$E(XY) = \sum_{i,j} x_i y_j\, P(X = x_i)\, P(Y = y_j),$$

kar razpade na $E(X)\,E(Y)$. V zveznem primeru vsoti zamenjamo z integraloma. $\blacksquare$

Spremenljivkama s $K(X, Y) = 0$ rečemo **nekorelirani**.

:::premisli
Digitalni oddajnik v vsakem taktu pošlje eno od štirih točk ravnine: 1 desno, 1 levo, 1 nad ali 1 pod izhodiščem, vsako z verjetnostjo $\frac{1}{4}$. $X$ in $Y$ sta koordinati poslane točke. Napovej: je kovarianca pozitivna, negativna ali 0? Sta koordinati neodvisni?
---
Možne točke so $(1, 0)$, $(-1, 0)$, $(0, 1)$ in $(0, -1)$. Vedno je $XY = 0$, tudi $E(X) = E(Y) = 0$, zato je kovarianca 0. Neodvisna pa nista: $P(X = 0, Y = 0) = 0$, produkt robnih verjetnosti pa je $\frac{1}{2} \cdot \frac{1}{2} = \frac{1}{4}$. Če izveš $X = 1$, zagotovo veš, da je $Y = 0$.
:::

Obrat izreka torej ne velja: $\rho$ meri samo **linearno** povezanost.

Zdaj premikaj uteži sam. Robovi plošče A so pribiti, prosti ostaneta le dve verjetnosti. Najprej napovej, koliko plošč s temi robovi ima kovarianco 0: samo plošča B ali tudi katera druga? Nato z drsnikoma išči $K = 0$ in vsakič poglej, ali se uteži ujemajo s črtkanimi krogi.

:::skica skupna-porazdelitev/utezi
opis: Interaktivna skica. Plošča s šestimi utežmi in stalnimi robnimi verjetnostmi 0,50; 0,30; 0,20 za X in 0,60; 0,40 za Y. Na začetku kaže ploščo A s kovarianco 0,17 in korelacijskim koeficientom 0,44; črtkani krogi so uteži ob neodvisnosti (plošča B). Drsnika spreminjata verjetnosti parov (0, 1) in (1, 1), druge se prilagodijo. Kovarianca 0 nastane tudi pri 0,16 in 0,20, čeprav uteži niso produkti robov.
:::

## Rešeni primeri

### Primer 1: napake na tiskanem vezju

$X$ je število hladnih spajk na vezju, $Y$ število okvarjenih elementov. Skupne verjetnosti so v tabeli, ena manjka.

| | $Y = 0$ | $Y = 1$ |
|---|---|---|
| $X = 0$ | 0,42 | 0,18 |
| $X = 1$ | 0,21 | 0,09 |
| $X = 2$ | 0,07 | $q$ |

Določi $q$ in robni porazdelitvi, preveri neodvisnost in izračunaj verjetnost, da ima vezje največ eno napako.

**Podatki:** pet verjetnosti v tabeli
**Iščemo:** $q$, robni porazdelitvi, neodvisnost, $P(X + Y \le 1)$

:::formula
$\sum_{i,j} p_{ij} = 1$; neodvisnost: $p_{ij} = P(X = x_i)\,P(Y = y_j)$ za vse $i, j$
:::

**Rešitev:**

1. Vsota vseh verjetnosti je 1, zato $q = 1 - 0{,}97 = 0{,}03$.
2. Vsote vrstic: $P(X = 0) = 0{,}6$; $P(X = 1) = 0{,}3$; $P(X = 2) = 0{,}1$. Vsoti stolpcev: $P(Y = 0) = 0{,}7$; $P(Y = 1) = 0{,}3$.
3. Preverimo vse celice, ker ena sama ujemajoča ni dovolj: $0{,}6 \cdot 0{,}7 = 0{,}42$; $0{,}6 \cdot 0{,}3 = 0{,}18$; $0{,}3 \cdot 0{,}7 = 0{,}21$; $0{,}3 \cdot 0{,}3 = 0{,}09$; $0{,}1 \cdot 0{,}7 = 0{,}07$; $0{,}1 \cdot 0{,}3 = 0{,}03$. Vse se ujemajo.
4. Pogoju $X + Y \le 1$ ustrezajo pari $(0,0)$, $(0,1)$, $(1,0)$: $0{,}42 + 0{,}18 + 0{,}21 = 0{,}81$.
5. Odgovor: $q = 0{,}03$, števili napak sta neodvisni, največ eno napako ima $81\,\%$ vezij.

### Primer 2: obremenitvi dveh procesorskih jeder

Obremenitvi dveh jeder procesorja (delež zmogljivosti) imata skupno gostoto $f(x, y) = c(x + y)$ za $0 \le x \le 1$, $0 \le y \le 1$ in $0$ drugje. Določi $c$, robni gostoti in korelacijski koeficient. Sta obremenitvi neodvisni?

**Podatki:** $f(x, y) = c(x+y)$ na enotskem kvadratu
**Iščemo:** $c$, $f_X$, $f_Y$, $\rho(X, Y)$, neodvisnost

:::formula
$\iint f\,dx\,dy = 1$, $f_X(x) = \int f(x,y)\,dy$, $\rho = \dfrac{E(XY) - E(X)E(Y)}{\sigma(X)\,\sigma(Y)}$
:::

**Rešitev:**

1. $\int_0^1 (x + y)\,dy = x + \frac{1}{2}$, integral tega po $x$ od 0 do 1 je $\frac{1}{2} + \frac{1}{2} = 1$. Zato je $c = 1$.
2. Prvi integral je že robna gostota: $f_X(x) = x + \frac{1}{2}$. Zaradi simetrije je $f_Y(y) = y + \frac{1}{2}$.
3. V točki $(0, 0)$ je $f = 0$, produkt robnih pa $\frac{1}{4}$. Funkciji sta tam zvezni, zato se razlikujeta v celi okolici in obremenitvi sta odvisni.
4. Pričakovani vrednosti $X$ in $X^2$ sta
$$E(X) = \int_0^1 x\left(x + \tfrac{1}{2}\right)dx = \frac{1}{3} + \frac{1}{4} = \frac{7}{12}$$
$$E(X^2) = \frac{1}{4} + \frac{1}{6} = \frac{5}{12}$$
5. $D(X) = \frac{5}{12} - \frac{49}{144} = \frac{11}{144}$, enako za $Y$.
6. Integriramo po kvadratu:
$$E(XY) = \iint (x^2 y + x y^2)\,dx\,dy$$
$$E(XY) = \frac{1}{6} + \frac{1}{6} = \frac{1}{3}$$
Zato je $K = \frac{1}{3} - \frac{49}{144} = -\frac{1}{144}$.
7. Odgovor: $c = 1$, $\rho = -\frac{1}{11} \approx -0{,}09$. Obremenitvi sta odvisni, a skoraj nekorelirani.

### Primer 3: okvari napajalnika

Napajalnik strežnika ob okvari takoj zamenjajo z enakim novim. $Y$ je čas (v letih) do prve okvare, $X$ čas do druge, oba merjena od začetka. Skupna gostota je $f(x, y) = c\,e^{-x/2}$ za $0 < y < x$ in $0$ drugje. (a) Določi $c$. (b) Poišči robni gostoti in presodi neodvisnost. (c) Izračunaj $P(X \le 6)$. (d) Izračunaj $\rho(X, Y)$.

**Podatki:** $f(x, y) = c\,e^{-x/2}$ na območju $0 < y < x$
**Iščemo:** $c$, $f_X$, $f_Y$, $P(X \le 6)$, $\rho$

:::formula
$\int_0^\infty x^n e^{-x/2}\,dx = n!\,2^{n+1}$ (večkratna integracija po delih)
:::

**Rešitev:**

1. Najprej integriramo po $y$, ker gostota od njega ni odvisna: $\int_0^x c\,e^{-x/2}\,dy = c\,x\,e^{-x/2}$. Integral po $x$ je $4c$, zato $c = \frac{1}{4}$.
2. Robna gostota za $X$ je $f_X(x) = \frac{x}{4}\,e^{-x/2}$, $x > 0$.
3. Pri danem $y$ teče $x$ od $y$ naprej, zato je za $y > 0$
$$f_Y(y) = \int_y^\infty \frac{1}{4} e^{-x/2}\,dx = \frac{1}{2} e^{-y/2}$$
To je eksponentna porazdelitev s parametrom $\frac{1}{2}$.
4. Območje $y < x$ ni pravokotno, zato sta časa odvisna.
5. Integriramo po delih:
$$P(X \le 6) = \int_0^6 \frac{x}{4} e^{-x/2}\,dx$$
$$P(X \le 6) = 1 - 4e^{-3} \approx 0{,}80$$
6. $E(X) = \frac{1}{4} \cdot 16 = 4$, $E(X^2) = \frac{1}{4} \cdot 96 = 24$, torej $D(X) = 24 - 16 = 8$. Za eksponentno $Y$ je $E(Y) = 2$ in $D(Y) = 4$.
7. Notranji integral je $\int_0^x y\,dy = \frac{x^2}{2}$, zato
$$E(XY) = \int_0^\infty \frac{x}{4} e^{-x/2} \cdot \frac{x^2}{2}\,dx$$
$$E(XY) = \frac{1}{8}\int_0^\infty x^3 e^{-x/2}\,dx = \frac{96}{8} = 12$$
8. $K = 12 - 4 \cdot 2 = 4$ in $\rho = \frac{4}{\sqrt{8 \cdot 4}} = \frac{1}{\sqrt{2}} \approx 0{,}71$.
9. Odgovor: v šestih letih pride do druge okvare z verjetnostjo približno $0{,}80$; časa sta močno pozitivno korelirana, saj je čakanje na prvo okvaro del čakanja na drugo.

### Primer 4: zdaj ti – rezerva napajalnika

Moč $R$, ki jo zmore napajalnik malega računalnika, ima pričakovano vrednost 50 W in standardni odklon 5 W. Porabi procesorja $S$ in grafične enote $T$ imata pričakovani vrednosti 20 in 12 W, odklona 3 in 4 W ter $\rho(S, T) = 0{,}25$. $R$ je neodvisna od vektorja $(S, T)$. Kolikšna sta pričakovana vrednost in standardni odklon rezerve $Z = R - S - T$?

**Podatki:** $\sigma(R) = 5$, $\sigma(S) = 3$, $\sigma(T) = 4$ (v vatih), $\rho(S, T) = 0{,}25$
**Iščemo:** $E(Z)$, $\sigma(Z)$

:::formula
$D(R - (S+T)) = D(R) + D(S + T)$, ker je $R$ neodvisna od $(S, T)$; $K(S, T) = \rho\,\sigma(S)\,\sigma(T)$
:::

**Rešitev:**

1. Pričakovana vrednost je linearna:
$$E(Z) = 50 - 20 - 12 = 18\,\mathrm{W}$$
2. Kovarianca porab je
$$K(S, T) = 0{,}25 \cdot 3 \cdot 4 = 3\,\mathrm{W^2}$$
3. Dokončaj sam:

:::premisli
Kolikšna sta $D(S + T)$ in $\sigma(Z)$? Ali bi bil odklon rezerve brez upoštevanja korelacije precenjen ali podcenjen?
---
$$D(S + T) = 9 + 16 + 2 \cdot 3 = 31$$
Zato je $D(Z) = 25 + 31 = 56\,\mathrm{W^2}$ in $\sigma(Z) \approx 7{,}5\,\mathrm{W}$. Brez korelacije bi dobili $\sqrt{50} \approx 7{,}1\,\mathrm{W}$: tveganje preobremenitve bi podcenili.
:::

## Pogoste napake

- **»Iz robnih porazdelitev dobim skupno z množenjem.«** To je dovoljeno le pri neodvisnih spremenljivkah. Plošči A in B imata enake robove, a različno notranjost. Neodvisnost mora biti dana ali dokazana.
- **»Kovarianca je 0, torej sta neodvisni.«** Kovarianca vidi samo linearni del zveze. Oddajnik s štirimi točkami ima $K = 0$, pa vendar $X = 1$ natanko določi $Y = 0$. Neodvisnost preveri na celotni porazdelitvi.
- **»Gostota je produkt funkcije $x$ in funkcije $y$, torej sta neodvisni.«** Pri $f(x, y) = 8xy$ na $0 < y < x < 1$ to ne drži, ker odvisnost skriva območje. Razcep mora veljati na vsej ravnini, skupaj z ničlami.
- **Meje kar od 0 do 1.** Robna gostota pri dveh zahtevkih ni $\int_0^1 2\,dy = 2$, saj je nad diagonalo gostota 0. Nariši območje in navpičnico skozi izbrani $x$.
- **»Večja kovarianca pomeni močnejšo zvezo.«** V milimetrih je kovarianca dveh dolžin milijonkrat večja kot v metrih. Moč linearne zveze primerjaj z $\rho$.

## Povzetek

- **Slučajni vektor** $(X, Y)$ opiše skupna porazdelitev:
$$F(x, y) = P(X \le x, Y \le y)$$
- **Robno porazdelitev** dobimo s seštevanjem po drugi spremenljivki, v zveznem primeru z integriranjem:
$$f_X(x) = \int_{-\infty}^{\infty} f(x, y)\,dy$$
- **Neodvisnost** pomeni, da je skupna porazdelitev produkt robnih, za vse vrednosti.
- **Kovarianca** meri skupno nihanje:
$$K(X, Y) = E(XY) - E(X)E(Y)$$
- **Korelacijski koeficient** je brez enote, med $-1$ in $1$; skrajni vrednosti pomenita linearno zvezo:
$$\rho = \frac{K(X, Y)}{\sigma(X)\sigma(Y)}$$
- Iz neodvisnosti sledi $K = 0$, **obrat ne velja**.

## Za izpit

Znati moraš povedati:

- definicijo skupne porazdelitvene funkcije in formulo za verjetnost pravokotnika;
- kako iz skupne porazdelitve dobiš robni (diskretno in zvezno) in zakaj obratno ne gre;
- definicijo neodvisnosti ter dokaz kriterija s $p_{ij}$;
- definicijo $K$ in $\rho$ s pogoji o disperzijah;
- izrek $|\rho| \le 1$ z dokazom in pogojem za enakost;
- dokaz, da neodvisnost da nekoreliranost, in protiprimer za obrat.

### Naloga 1

Vektor $(X, Y)$ ima gostoto $f(x, y) = c\,xy$ za $0 < y < x < 1$ in $0$ drugje. (a) Določi $c$ in robni gostoti. (b) Ali sta $X$ in $Y$ neodvisni? (c) Izračunaj $P(X + Y \le 1)$. (d) Izračunaj $\rho(X, Y)$.

**Rešitev:**

1. Integral gostote mora biti 1:
$$\int_0^1 \int_0^x c\,xy\,dy\,dx = c\int_0^1 \frac{x^3}{2}\,dx = \frac{c}{8}$$
Zato je $c = 8$.
2. Robni gostoti sta za $0 < x < 1$ in $0 < y < 1$
$$f_X(x) = \int_0^x 8xy\,dy = 4x^3$$
$$f_Y(y) = \int_y^1 8xy\,dx = 4y(1 - y^2)$$
3. Nista neodvisni: na trikotniku $0 < x < y < 1$ je $f = 0$, produkt $f_X f_Y$ pa pozitiven.
4. Pogoja $y < x$ in $x \le 1 - y$ sta hkrati mogoča le za $y < \frac{1}{2}$. Pri takem $y$ teče $x$ od $y$ do $1 - y$:
$$\begin{aligned} \int_y^{1-y} 8xy\,dx &= 4y\big((1-y)^2 - y^2\big) \\ &= 4y(1 - 2y) \end{aligned}$$
5. To integriramo še po $y$:
$$P(X + Y \le 1) = \int_0^{1/2} (4y - 8y^2)\,dy$$
$$P(X + Y \le 1) = \frac{1}{2} - \frac{1}{3} = \frac{1}{6}$$
6. $E(X) = \int_0^1 4x^4\,dx = \frac{4}{5}$ in $E(X^2) = \frac{2}{3}$, zato $D(X) = \frac{2}{3} - \frac{16}{25} = \frac{2}{75}$.
7. $E(Y) = 4\left(\frac{1}{3} - \frac{1}{5}\right) = \frac{8}{15}$ in $E(Y^2) = 4\left(\frac{1}{4} - \frac{1}{6}\right) = \frac{1}{3}$, zato $D(Y) = \frac{1}{3} - \frac{64}{225} = \frac{11}{225}$.
8. Pričakovana vrednost produkta je
$$E(XY) = \int_0^1 \int_0^x 8x^2y^2\,dy\,dx$$
$$E(XY) = \frac{8}{3}\int_0^1 x^5\,dx = \frac{4}{9}$$
Zato je $K = \frac{4}{9} - \frac{32}{75} = \frac{4}{225}$.
9. Produkt standardnih odklonov je
$$\sigma(X)\,\sigma(Y) = \sqrt{\frac{2}{75} \cdot \frac{11}{225}} = \frac{\sqrt{66}}{225}$$
Zato je $\rho = \frac{4}{\sqrt{66}} \approx 0{,}49$.

### Naloga 2

V škatli so 4 upori, 3 kondenzatorji in 2 diodi. Na slepo hkrati vzamemo 2 elementa. $X$ je število uporov, $Y$ število kondenzatorjev med njima. Zapiši skupno porazdelitev, robni porazdelitvi in izračunaj $\rho(X, Y)$. Pojasni predznak.

**Rešitev:**

1. Vseh izborov je $\binom{9}{2} = 36$. Za par $(i, j)$ jih je $\binom{4}{i}\binom{3}{j}\binom{2}{2-i-j}$. V tabeli so števila izborov (deli s 36):

| | $Y=0$ | $Y=1$ | $Y=2$ |
|---|---|---|---|
| $X=0$ | 1 | 6 | 3 |
| $X=1$ | 8 | 12 | 0 |
| $X=2$ | 6 | 0 | 0 |

2. Robni porazdelitvi: $X$ zavzame 0, 1, 2 z verjetnostmi $\frac{10}{36}$, $\frac{20}{36}$, $\frac{6}{36}$; $Y$ pa z verjetnostmi $\frac{15}{36}$, $\frac{18}{36}$, $\frac{3}{36}$.
3. $E(X) = \frac{32}{36} = \frac{8}{9}$, $E(X^2) = \frac{44}{36} = \frac{11}{9}$, $D(X) = \frac{11}{9} - \frac{64}{81} = \frac{35}{81}$.
4. $E(Y) = \frac{24}{36} = \frac{2}{3}$, $E(Y^2) = \frac{30}{36} = \frac{5}{6}$, $D(Y) = \frac{5}{6} - \frac{4}{9} = \frac{7}{18}$.
5. Produkt $XY$ ni 0 le pri $(1, 1)$: $E(XY) = \frac{12}{36} = \frac{1}{3}$, zato $K = \frac{1}{3} - \frac{16}{27} = -\frac{7}{27}$.
6. Kovarianco delimo s produktom odklonov:
$$\rho = -\frac{7}{27} : \sqrt{\frac{35}{81} \cdot \frac{7}{18}}$$
$$\rho = -\sqrt{\frac{2}{5}} \approx -0{,}63$$
Predznak je negativen, ker imamo le dve mesti: vsak vzeti upor zasede mesto, ki bi ga lahko dobil kondenzator.

### Naloga 3

(a) Definiraj nekoreliranost in dokaži, da sta neodvisni diskretni spremenljivki s končnima disperzijama nekorelirani. (b) Utemelji, ali velja obrat, če $X$ in $Y$ zavzameta samo vrednosti 0 in 1 (na primer »disk dela« in »disk odpove«).

**Rešitev:**

1. (a) $X$ in $Y$ sta nekorelirani, če je $K(X, Y) = 0$, torej
$$E(XY) - E(X)\,E(Y) = 0$$
2. Zaradi neodvisnosti je $p_{ij} = P(X = x_i)P(Y = y_j)$, zato
$$E(XY) = \sum_i x_i P(X = x_i) \sum_j y_j P(Y = y_j)$$
$$E(XY) = E(X)\,E(Y)$$
Vsoti konvergirata absolutno, ker sta disperziji končni, zato smemo vrstni red seštevanja menjati. Sledi $K(X,Y) = 0$.
3. (b) Tu obrat **velja**. Pišimo $a = P(X = 1)$, $b = P(Y = 1)$. Ker je $XY = 1$ samo pri $X = Y = 1$, je $E(XY) = P(X = 1, Y = 1)$, poleg tega $E(X) = a$ in $E(Y) = b$.
4. Iz $K = 0$ sledi $P(X = 1, Y = 1) = ab$. Preostale celice določijo robovi:
$$\begin{aligned} P(X = 1, Y = 0) &= a - ab \\ &= a(1 - b) \end{aligned}$$
$$\begin{aligned} P(X = 0, Y = 1) &= b - ab \\ &= (1-a)b \end{aligned}$$
$$\begin{aligned} P(X = 0, Y = 0) &= 1 - a - b + ab \\ &= (1-a)(1-b) \end{aligned}$$
5. Vse štiri celice so produkti robnih verjetnosti, torej sta $X$ in $Y$ neodvisni. Pri več vrednostih sklep odpove, kot pokaže oddajnik s štirimi točkami: tam je prostih celic več, enačba $K = 0$ pa ena sama.

## Drugače: Z analogijo

Skupna porazdelitev je telo, robni porazdelitvi sta njegovi senci. Prva luč sveti vzdolž ene osi, druga vzdolž druge. Iz telesa vedno dobiš obe senci. Iz senc telesa praviloma ne moreš obnoviti, ker imata lahko valj in kocka v dveh smereh enaki, kvadratni senci.

Neodvisnost je izjema: če veš, da je telo »zmnoženo« iz senc, ju zadošča poznati. Korelacijski koeficient pa je podatek o tem, kako poševno in kako tanko telo leži med osema. Tanka poševna palica ima $\rho$ blizu $1$ ali $-1$. Krog in obroč imata $\rho = 0$, čeprav obroč očitno skriva pravilo.

Kje primerjava odpove? Senca pove le obris, robna porazdelitev pa tudi, koliko snovi se je v vsaki točki nabralo.

## Drugače: Uporaba v stroki

- **Elektroenergetika.** Proizvodnja bližnjih sončnih elektrarn je močno pozitivno korelirana, ker jih zasenči isti oblak. Zato skupna moč niha bolj, kot bi ob neodvisnosti, in upravljavec omrežja potrebuje več rezerve, tudi če je vsaka elektrarna zase opisana brezhibno.
- **Elektrotehnika.** Šum na dveh vodnikih kabla je močno koreliran, ker ga povzroča ista motnja. Diferencialni sprejemnik vzame razliko napetosti; pri enakih odklonih je $D(X - Y) = 2\sigma^2(1 - \rho)$, kar je pri $\rho$ blizu 1 skoraj nič.
- **Računalništvo.** Dve kopiji podatkov na diskih iz iste serije v isti omari nista neodvisni. Računi z množenjem verjetnosti zato obljubijo previsoko zanesljivost.
- **Strojno učenje.** Med stotinami značilk poiščejo pare z $|\rho|$ blizu 1 in eno izločijo, ker skoraj nič ne doda. Pare z $\rho \approx 0$ pregledajo še na razsevnem grafu, da ne spregledajo ukrivljene zveze.

## Drugače: Bolj natančno

**Kovariančna matrika.** Za vektor $(X, Y)$ podatke druge stopnje zberemo v simetrični matriki

$$\Sigma = \begin{pmatrix} D(X) & K(X,Y) \\ K(X,Y) & D(Y) \end{pmatrix}.$$

Ker je $D(aX + bY) \ge 0$ za vsa $a, b$, je pozitivno semidefinitna. Njena determinanta je $D(X)D(Y)(1 - \rho^2) \ge 0$, kar je druga pot do $|\rho| \le 1$.

**Dvorazsežna normalna porazdelitev.** V standardizirani obliki (pričakovani vrednosti 0, disperziji 1, $|\rho| < 1$) je gostota

$$f(x, y) = \frac{1}{2\pi\sqrt{1 - \rho^2}}\, e^{-\frac{x^2 - 2\rho xy + y^2}{2(1 - \rho^2)}}.$$

Pri $\rho = 0$ razpade na produkt dveh standardnih normalnih gostot. Zato za **skupno normalni** vektor nekoreliranost pomeni neodvisnost. Pogoj je pomemben: samo to, da sta $X$ in $Y$ vsaka zase normalni, ne zadošča.

## Preveri se

? O spremenljivkah $X$ in $Y$ z istega poskusa želiš dokazati, da sta neodvisni. Kateri podatek za to zadošča?
- Njun korelacijski koeficient je 0.
~ To pove le, da ni linearne povezanosti. Oddajnik s štirimi točkami ima $\rho = 0$, pa sta koordinati odvisni.
+ Skupna porazdelitvena funkcija je za vse $x$, $y$ enaka $F_X(x)\,F_Y(y)$.
- V eni celici tabele je skupna verjetnost enaka produktu robnih.
~ Enakost mora veljati v vseh celicah. Ena sama se lahko ujame po naključju.
- Robni porazdelitvi sta enaki.
~ Enaki robni porazdelitvi ne povesta ničesar o skupni. Tudi $X$ in $Y = X$ imata enaki robni, a sta povsem odvisni.
> To je definicija neodvisnosti. V tabeli jo preverimo z vsemi $p_{ij}$, pri gostoti s produktom robnih gostot.

? Naj bosta $X$ in $W$ neodvisni z enako pozitivno disperzijo. Razvrsti pare po korelacijskem koeficientu od najmanjšega do največjega.
1. $X$ in $5 - 0{,}1X$
2. $X$ in $W - X$
3. $X$ in $W$
4. $X$ in $X + W$
5. $X$ in $100X$
> Vrednosti so $-1$; $-\frac{1}{\sqrt{2}}$; $0$; $\frac{1}{\sqrt{2}}$ in $1$. Faktorja $0{,}1$ in $100$ ne spremenita moči linearne zveze, odloča samo predznak.

? Napetosti na izhodih dveh senzorjev meriš v voltih in dobiš $K = 0{,}02\,\mathrm{V^2}$ in $\rho = 0{,}6$. Kaj se zgodi, če obe napetosti zapišeš v milivoltih?
- Obe vrednosti se povečata za faktor $1000$.
~ Kovarianca vsebuje produkt obeh spremenljivk, zato se faktor pojavi dvakrat. Koeficient $\rho$ pa je brez enote.
- Kovarianca ostane enaka, $\rho$ se poveča.
~ Ravno obratno: kovarianca ima enoto (produkt enot), $\rho$ je nima.
+ Kovarianca se poveča za faktor $10^6$, $\rho$ ostane enak.
- Obe vrednosti ostaneta enaki, ker sta senzorja ista.
~ Senzorja sta ista, kovarianca pa je odvisna od izbranih enot.
> Velja $K(1000X, 1000Y) = 10^6\,K(X, Y)$. Oba odklona se povečata za $1000$, zato se v $\rho$ faktorja pokrajšata.

? Lega okvarjene celice $(X, Y)$ na trikotnem čipu je enakomerno porazdeljena po osenčenem trikotniku (gostota je na njem konstantna). S slike odčitaj mere in izračunaj $P(X \le 2)$.
:::risba graf
opis: Osenčen trikotnik z oglišči (0, 0), (4, 0) in (0, 2). Navpična črtkana črta pri x = 2 sega od osi x do hipotenuze v točki (2, 1).
x: -0,5 .. 4,5 | 1 | x
y: -0,5 .. 2,5 | 1 | y
enako: da
lik: 0; 0 -> 4; 0 -> 0; 2 | modra
črta: 2; 0 -> 2; 1 | oranžna črtkano
:::
= 0,75 | 0,005
~ 0,5 | Polovica dolžine ni polovica ploščine: trikotnik je na levi višji.
~ 0,25 | To je verjetnost desnega dela, torej $P(X > 2)$.
~ 3 | To je ploščina levega dela. Deliti jo moraš s ploščino celega trikotnika, 4, ker je gostota $\frac{1}{4}$.
> Ploščina trikotnika je 4, desno od črte ostane trikotnik s ploščino $\frac{2 \cdot 1}{2} = 1$. Zato je $P(X \le 2) = 1 - \frac{1}{4} = 0{,}75$.

? Senzorja $X$ in $Y$ javita 1 (alarm) ali 0. Velja $P(0,0) = 0{,}5$; $P(0,1) = 0{,}1$; $P(1,0) = 0{,}1$; $P(1,1) = 0{,}3$. Izračunaj kovarianco $K(X, Y)$ na dve decimalki.
= 0,14 | 0,001
~ 0,30 | To je $E(XY)$. Odštej še $E(X)E(Y) = 0{,}4 \cdot 0{,}4$.
~ 0,58 | To je korelacijski koeficient $\frac{0{,}14}{0{,}24}$, ne kovarianca.
~ -0,14 | Odštel si v napačnem vrstnem redu: $K = E(XY) - E(X)E(Y)$.
> Robni verjetnosti alarma sta $0{,}1 + 0{,}3 = 0{,}4$. Zato je $K = 0{,}3 - 0{,}4 \cdot 0{,}4 = 0{,}14$.

:::simboli
X, Y | slučajni spremenljivki, komponenti vektorja | | | pomen in enoto pove posamezen primer
X_1, X_n | komponenti slučajnega vektorja z $n$ komponentami | |
F | skupna porazdelitvena funkcija | F(x,y) = P(X \le x, Y \le y) | –
F_X, F_Y | robni porazdelitveni funkciji | F_X(x) = P(X \le x) | –
f | skupna gostota | | | tudi gostota normalne porazdelitve
f_X, f_Y | robni gostoti | f_X(x) = \int f(x,y)\,dy | 
P | verjetnost | | –
p_{ij} | verjetnost para vrednosti | p_{ij} = P(X = x_i, Y = y_j) | –
x_i, y_j | možni vrednosti spremenljivk $X$ in $Y$ | | 
x, y | vrednosti spremenljivk $X$ in $Y$ | | 
A | območje v ravnini | | 
E | pričakovana vrednost | | | enota spremenljivke
D | disperzija (varianca) | D(X) = E(X^2) - (E(X))^2 | | kvadrat enote spremenljivke
\sigma | standardni odklon | \sigma(X) = \sqrt{D(X)} | | enota spremenljivke
K | kovarianca | K(X,Y) = E(XY) - E(X)E(Y) | | produkt enot obeh spremenljivk
\rho | korelacijski koeficient | \rho = \frac{K(X,Y)}{\sigma(X)\sigma(Y)} | – | med $-1$ in $1$
U, V | standardizirani spremenljivki | U = \frac{X - E(X)}{\sigma(X)} | –
\Sigma | kovariančna matrika | | 
R | moč, ki jo zmore napajalnik | | W
S, T | porabi procesorja in grafične enote | | W
W | slučajna spremenljivka, neodvisna od $X$ | | | v kvizu
Z | rezerva moči | Z = R - S - T | W
q | manjkajoča verjetnost v tabeli | | –
c | normirna konstanta gostote | | | pri pravokotniku spodnja meja za $Y$
a, b, d | poljubna števila (meje, faktorji) | | | v Nalogi 3 sta $a$ in $b$ verjetnosti
n | število komponent oziroma eksponent | | –
i, j | indeksa vrednosti | | –
e | osnova naravnega logaritma | | –
\pi | število pi | | –
:::

<<RACUN
vrednost: 0.15+2*0.15-0.7*0.4 | 0.17
vrednost: 0.17/sqrt(0.61*0.24) | 0.44
vrednost: 1-(0.42+0.18+0.21+0.09+0.07) | 0.03
vrednost: 0.42+0.18+0.21 | 0.81
integral: x*(x+1/2) | x | 0 | 1 | 7/12
integral: x^2*(x+1/2) | x | 0 | 1 | 5/12
enako: 1/3-(7/12)^2 | -1/144
enako: 5/12-(7/12)^2 | 11/144
integral: x*exp(-x/2) | x | 0 | oo | 4
integral: x*exp(-x/2)/4 | x | 0 | 6 | 1-4*exp(-3)
integral: x^3*exp(-x/2)/4 | x | 0 | oo | 24
integral: x^3*exp(-x/2)/8 | x | 0 | oo | 12
integral: exp(-x/2)/4 | x | y | oo | exp(-y/2)/2
enako: 4/sqrt(32) | 1/sqrt(2)
vrednost: sqrt(25+9+16+2*0.25*3*4) | 7.5
integral: 4*y-8*y^2 | y | 0 | 1/2 | 1/6
integral: 8*x^2*x^3/3 | x | 0 | 1 | 4/9
enako: 4/9-4/5*8/15 | 4/225
enako: 2/3-(4/5)^2 | 2/75
enako: 1/3-(8/15)^2 | 11/225
enako: (4/225)/sqrt(2/75*11/225) | 4/sqrt(66)
enako: 1/3-8/9*2/3 | -7/27
enako: 11/9-(8/9)^2 | 35/81
enako: 5/6-(2/3)^2 | 7/18
enako: -(7/27)/sqrt(35/81*7/18) | -sqrt(2/5)
vrednost: 0.3-0.4*0.4 | 0.14
vrednost: 1-1/4 | 0.75
>>
