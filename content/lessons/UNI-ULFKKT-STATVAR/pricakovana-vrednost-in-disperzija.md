---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Energetsko podjetje ima manjšo sončno in vetrno elektrarno. Pet dni zapored zapiše oddano energijo v megavatnih urah (MWh):

| Dan | sonce | veter | skupaj |
|---|---|---|---|
| 1 | 8 | 3 | 11 |
| 2 | 2 | 7 | 9 |
| 3 | 6 | 6 | 12 |
| 4 | 4 | 6 | 10 |
| 5 | 10 | 3 | 13 |

Povprečji sta 6 in 5, povprečje vsote je 11. Tu ni presenečenja. Čudno pa je nihanje: sonce niha med 2 in 10, veter med 3 in 7, skupna energija pa samo med 9 in 13. Vsota je mirnejša od sončne elektrarne, ki je njen del.

Porazdelitev vsake spremenljivke posebej tega ne pojasni. Potrebujemo tri števila: eno za središče, eno za razpršenost in eno za to, kako dve količini nihata **skupaj**. Z njimi oceniš povprečni strošek okvar, šum v vezju, zanesljivost meritve ali tveganje naložbe.

## Razlaga

### Središče: pričakovana vrednost

Varnostni izklop ustavi stroj, ko zazna nevarnost. Naj bo $X$ število izklopov na dan z verjetnostmi 0,5 (nobeden), 0,3 (eden), 0,15 (dva) in 0,05 (trije). V 100 dneh pričakujemo približno 50 dni brez izklopa, 30 dni z enim, 15 z dvema in 5 s tremi. To je skupaj $30 + 30 + 15 = 75$ izklopov, torej 0,75 na dan. Isto število dobimo, če vsako vrednost pomnožimo z njeno verjetnostjo in seštejemo.

**Definicija.** Pričakovana vrednost diskretne oziroma zvezne slučajne spremenljivke je

$$E(X) = \sum_k x_k\, P(X = x_k)$$

$$E(X) = \int_{-\infty}^{\infty} x\, f(x)\, dx$$

če vrsta oziroma integral absolutno konvergira. Sicer $E(X)$ ne obstaja.

Pričakovana vrednost je težišče porazdelitve. Ni nujno mogoč izid: 0,75 izklopa se ne zgodi nikoli.

Za funkcijo spremenljivke ne potrebujemo nove porazdelitve. Vrednosti preslikamo, verjetnosti pustimo:

$$E(g(X)) = \sum_k g(x_k)\, P(X = x_k)$$

:::premisli
Ali je pri izklopih stroja $E(X^2)$ enako kvadratu števila $0{,}75$? Najprej napovej, nato izračunaj.
---
Ne:

$$\begin{aligned}E(X^2) &= 0{,}3 \cdot 1 + 0{,}15 \cdot 4 \\ &\quad + 0{,}05 \cdot 9 = 1{,}35\end{aligned}$$

Kvadrat pričakovane vrednosti pa je $0{,}5625$. Kvadriranje večjim vrednostim poveča vpliv, zato vrstnega reda (najprej kvadrat ali najprej povprečje) ne smemo zamenjati.
:::

### Pravilo, ki velja vedno: linearnost

Pri elektrarnah je $6 + 5 = 11$, čeprav veter večinoma piha prav takrat, ko sonca ni. Odvisnost povprečja vsote ne pokvari.

**Izrek (linearnost).** Če $E(X)$ in $E(Y)$ obstajata, za vsa števila $a$, $b$, $c$ velja

$$E(aX + bY + c) = a\,E(X) + b\,E(Y) + c$$

Neodvisnost **ni** potrebna.

**Dokaz** (diskretni primer). Naj bo $p_{ij} = P(X = x_i, Y = y_j)$. Potem je pričakovana vrednost enaka $\sum_{i,j} (a x_i + b y_j + c)\,p_{ij}$. Vsoto razdelimo na tri. V prvi seštejemo najprej po $j$ in dobimo $\sum_j p_{ij} = P(X = x_i)$, zato je prva vsota $a\,E(X)$. Enako je druga $b\,E(Y)$. Tretja je $c$, ker je vsota vseh $p_{ij}$ enaka 1. $\blacksquare$

### Razpršenost: disperzija

Dva strežnika imata enak povprečni odzivni čas, 5 ms. Prvi odgovori v 4, 5 ali 6 ms, drugi v 1, 5 ali 9 ms (vsi časi so enako verjetni). Navadni odmiki od 5 se pri obeh izničijo: $-1 + 0 + 1 = 0$ in $-4 + 0 + 4 = 0$. Če jih kvadriramo, se razlika pokaže: povprečje kvadratov je pri prvem $\frac{2}{3}$, pri drugem $\frac{32}{3}$.

**Definicija.** Disperzija (varianca) in standardni odklon sta

$$D(X) = E\big((X - E(X))^2\big)$$

$$\sigma(X) = \sqrt{D(X)}$$

če pričakovana vrednost $E(X^2)$ obstaja. Disperzija ima kvadrat enote (ms²), standardni odklon pa isto enoto kot $X$.

**Izpeljava** računske oblike. Označimo $\mu = E(X)$. Po linearnosti je

$$\begin{aligned}&E(X^2 - 2\mu X + \mu^2) \\ &\quad = E(X^2) - 2\mu \cdot \mu + \mu^2\end{aligned}$$

torej

$$D(X) = E(X^2) - \big(E(X)\big)^2$$

**Izrek.** $D(X) \ge 0$ in

$$D(aX + b) = a^2\, D(X)$$

**Dokaz.** Odmik spremenljivke $aX + b$ od njene pričakovane vrednosti je $a(X - \mu)$, ker se $b$ odšteje. Kvadrat odmika dobi faktor $a^2$. $\blacksquare$

Premik torej razpršenosti ne spremeni, faktor $a$ pa standardni odklon pomnoži z $|a|$.

### Skupno nihanje: kovarianca

Vrnimo se k elektrarnama. Vseh pet dni naj ima enako težo $\frac{1}{5}$.

:::risba graf
opis: Pet točk (sonce; veter): (8; 3), (2; 7), (6; 6), (4; 6), (10; 3). Črtkani črti kažeta povprečji 6 in 5. Točke padajo od leve zgoraj proti desni spodaj.
x: 0 .. 12 | 2 | sonce
y: 0 .. 9 | 1 | veter
črta: 6; 0 -> 6; 9 | siva črtkano
črta: 0; 5 -> 12; 5 | siva črtkano
točka: 8; 3 | dan 1 | levo
točka: 2; 7 | dan 2 | nad
točka: 6; 6 | dan 3 | desno
točka: 4; 6 | dan 4 | nad
točka: 10; 3 | dan 5 | pod
podnapis: Dnevna energija sonca in vetra (v MWh); črtkani črti sta povprečji
:::

Kadar je sonce nad povprečjem, je veter večinoma pod njim. Produkt obeh odmikov je takrat negativen. Povprečni produkt odmikov zato meri, ali količini nihata v isto ali v nasprotno smer.

**Definicija.** Če imata $X$ in $Y$ disperzijo, je njuna kovarianca

$$K(X, Y) = E\big((X - E(X))(Y - E(Y))\big)$$

Z linearnostjo (oklepaja zmnožimo) dobimo računsko obliko

$$K(X, Y) = E(XY) - E(X)\,E(Y)$$

Velja $K(X, X) = D(X)$, $K(X, Y) = K(Y, X)$ in $K(aX + b, cY + d) = ac\,K(X, Y)$.

**Izrek (disperzija vsote).** Če imata $X$ in $Y$ disperzijo, je

$$\begin{aligned}D(aX + bY) ={} & a^2 D(X) + b^2 D(Y) \\ & + 2ab\,K(X, Y)\end{aligned}$$

**Dokaz.** Označimo odmika $U = X - E(X)$ in $V = Y - E(Y)$. Odmik spremenljivke $aX + bY$ je $aU + bV$. Njegov kvadrat je $a^2U^2 + 2ab\,UV + b^2V^2$, pričakovana vrednost pa po linearnosti da trditev. $\blacksquare$

Za elektrarni sta disperziji 8 (sonce) in $2{,}8$ (veter), kovarianca je $-4{,}4$. Disperzija vsote je $8 + 2{,}8 - 2 \cdot 4{,}4 = 2$. Uganka je rešena: negativna kovarianca izniči večino nihanja.

Kaj pa, če isti veter piha na druge dni? V skici zamenjaj bloke vetra med dnevi. Bodi pozoren, kaj ostane enako in kaj se spremeni.

:::skica elektrarni/dnevi
opis: Interaktivna skica. Stolpci kažejo skupno energijo za pet dni, 11, 9, 12, 10 in 13 MWh: spodaj je sonce, na njem blok vetra. Učenec bloke vetra prestavlja med dnevi. Povprečje vsote ostane 11, disperziji sonca in vetra ostaneta 8 in 2,8. Kovarianca se spreminja od −4,4 (dnevi iz tabele) do 4,4 (največ vetra ob največ sonca), disperzija vsote pa od 2 do 19,6.
:::

**Izrek (neodvisnost).** Če sta $X$ in $Y$ neodvisni in imata pričakovani vrednosti, je $E(XY) = E(X)\,E(Y)$. Zato je $K(X, Y) = 0$ in, če disperziji obstajata, $D(X + Y) = D(X) + D(Y)$.

**Dokaz** (diskretni primer). Zaradi neodvisnosti je $p_{ij} = P(X = x_i)\,P(Y = y_j)$, zato dvojna vsota $\sum_{i,j} x_i y_j\, p_{ij}$ razpade na produkt dveh vsot. $\blacksquare$

**Obrat ne velja.** Naj $X$ zavzame $-1$, $0$, $1$ z verjetnostjo $\frac{1}{3}$ in naj bo $Y = X^2$. Potem je $E(X) = 0$ in $E(XY) = E(X^3) = 0$, torej je kovarianca 0. Vendar $X$ povsem določa $Y$. Takima spremenljivkama rečemo **nekorelirani**, neodvisni pa nista.

:::premisli
Napaki $X$ in $Y$ dveh merilnikov gladine reke sta neodvisni, z disperzijama 9 in 16 mm². Zanima nas razlika gladin. Zakaj je $D(X - Y)$ enaka 25 in ne $-7$?
---
Pri $a = 1$, $b = -1$ se $b$ kvadrira: $D(X - Y) = D(X) + D(Y) = 25$. Tudi vsebinsko: negotovost odštete meritve se ne izniči, ampak doda svoje nihanje. Negativna disperzija sploh ni mogoča.
:::

Kovarianca je odvisna od enot. Merilo brez enote je **korelacijski koeficient**, za katerega vedno velja $-1 \le \rho \le 1$ (pri $\sigma(X), \sigma(Y) > 0$):

$$\rho(X, Y) = \frac{K(X, Y)}{\sigma(X)\,\sigma(Y)}$$

### Znane porazdelitve

| Porazdelitev | $E(X)$ | $D(X)$ |
|---|---|---|
| binomska $(n, p)$ | $np$ | $np(1-p)$ |
| Poissonova $(\lambda)$ | $\lambda$ | $\lambda$ |
| enakomerna $[a, b]$ | $\frac{a+b}{2}$ | $\frac{(b-a)^2}{12}$ |
| eksponentna $(\lambda)$ | $\frac{1}{\lambda}$ | $\frac{1}{\lambda^2}$ |
| normalna $(\mu, \sigma)$ | $\mu$ | $\sigma^2$ |

**Izpeljava za binomsko.** Zapišemo $X = I_1 + \dots + I_n$, kjer je **indikator** $I_i = 1$ ob uspehu v $i$-tem poskusu in $0$ sicer. Velja $E(I_i) = p$. Ker je $I_i^2 = I_i$, je $D(I_i) = p - p^2 = p(1-p)$. Pričakovane vrednosti seštejemo zaradi linearnosti, disperzije zaradi neodvisnosti.

## Rešeni primeri

### Primer 1: strošek varnostnih izklopov

Stroj iz razlage ima na dan 0, 1, 2 ali 3 varnostne izklope z verjetnostmi 0,5; 0,3; 0,15; 0,05. Dnevni pregled zaščite stane 50 €, vsak izklop zaradi zastoja še 200 €. Kolikšna sta pričakovani dnevni strošek in njegov standardni odklon?

**Podatki:** $P(X=0) = 0{,}5$, $P(X=1) = 0{,}3$, $P(X=2) = 0{,}15$, $P(X=3) = 0{,}05$; strošek $S = 200X + 50$ (v €)
**Iščemo:** $E(S)$ in $\sigma(S)$

:::formula
$E(aX+b) = a\,E(X) + b$

$D(aX+b) = a^2 D(X)$
:::

**Rešitev:**

1. Pričakovano število izklopov:
   $$\begin{aligned}E(X) &= 0{,}3 \cdot 1 + 0{,}15 \cdot 2 \\ &\quad + 0{,}05 \cdot 3 = 0{,}75\end{aligned}$$
2. Iz $E(X^2) = 1{,}35$ sledi $D(X) = 1{,}35 - 0{,}75^2 = 0{,}7875$.
3. Po linearnosti je $E(S) = 200 \cdot 0{,}75 + 50 = 200$.
4. Stalnih 50 € ne niha, zato $D(S) = 200^2 \cdot 0{,}7875 = 31500$ in $\sigma(S) = \sqrt{31500} \approx 177{,}5$.
5. Odgovor: pričakovani strošek je 200 € na dan, standardni odklon približno 177,5 €.

### Primer 2: koliko serij gojišča pripraviti

Mikrobiološki laboratorij vsako jutro pripravi sveže gojišče (hranilno podlago, na kateri zrastejo bakterije iz vzorca). Serija stane 20 €, analiza z njo prinese 50 €, neporabljene serije zvečer zavržejo. Število naročenih analiz $X$ je 1, 2, 3 ali 4 z verjetnostmi 0,2; 0,4; 0,3; 0,1. Pripravijo lahko 2 ali 3 serije. Kaj je bolje?

**Podatki:** strošek serije 20 €, prihodek analize 50 €; $P(X=1) = 0{,}2$, $P(X=2) = 0{,}4$, $P(X=3) = 0{,}3$, $P(X=4) = 0{,}1$; število serij $n = 2$ ali $n = 3$
**Iščemo:** pričakovani dobiček in disperzijo dobička $Z_n$ za obe možnosti

:::formula
$Z_n = 50 \cdot \min(X, n) - 20n$

$D(Z) = E(Z^2) - \big(E(Z)\big)^2$
:::

**Rešitev:**

1. Pri $n = 2$ je dobiček 10 € (ena analiza, verjetnost 0,2) ali 60 € (dve naročili ali več, verjetnost 0,8):
   $$\begin{aligned}E(Z_2) &= 0{,}2 \cdot 10 + 0{,}8 \cdot 60 \\ &= 50\end{aligned}$$
2. Pri $n = 3$ je dobiček $-10$ €, 40 € ali 90 € (ena, dve, vsaj tri analize) z verjetnostmi 0,2; 0,4; 0,4:
   $$\begin{aligned}E(Z_3) &= 0{,}2 \cdot (-10) + 0{,}4 \cdot 40 \\ &\quad + 0{,}4 \cdot 90 \\ &= 50\end{aligned}$$
3. Pričakovani vrednosti sta enaki, zato odloči tveganje:
   $$\begin{aligned}D(Z_2) &= 0{,}2 \cdot 100 + 0{,}8 \cdot 3600 \\ &\quad - 50^2 = 400\end{aligned}$$
4. Pri treh serijah je
   $$\begin{aligned}D(Z_3) &= 0{,}2 \cdot 100 + 0{,}4 \cdot 1600 \\ &\quad + 0{,}4 \cdot 8100 - 50^2 \\ &= 1400\end{aligned}$$
5. Odgovor: obe možnosti prineseta povprečno 50 €. Pri dveh serijah je standardni odklon 20 €, pri treh približno 37,4 €, zato previden laboratorij pripravi dve.

### Primer 3: dve naložbi (raven izpita)

Vlagatelj izbira med dvema skladoma. Njuna letna donosa $X$ in $Y$ (v %) imata skupno porazdelitev:

| | $Y=0$ | $Y=2$ | $Y=4$ |
|---|---|---|---|
| $X=1$ | 0,1 | 0,1 | 0,3 |
| $X=3$ | 0,2 | 0,2 | 0,1 |

Izračunaj kovarianco in korelacijski koeficient. Kolikšen delež $w$ denarja vložimo v $X$ (ostanek v $Y$), da je disperzija donosa najmanjša?

**Podatki:** tabela verjetnosti $P(X = x, Y = y)$; donos $Z = wX + (1-w)Y$, $0 \le w \le 1$
**Iščemo:** $K(X,Y)$, $\rho(X,Y)$ in $w$ z najmanjšo $D(Z)$

:::formula
$K(X,Y) = E(XY) - E(X)E(Y)$

$D(Z) = w^2 D(X) + (1-w)^2 D(Y) + 2w(1-w)K(X,Y)$
:::

**Rešitev:**

1. Robni porazdelitvi sta vsoti vrstic in stolpcev: $X$ je 1 ali 3 z verjetnostma 0,5 in 0,5; $Y$ je 0, 2, 4 z verjetnostmi 0,3; 0,3; 0,4.
2. Za $X$ dobimo
   $$E(X) = 0{,}5 \cdot 1 + 0{,}5 \cdot 3 = 2$$
   $$\begin{aligned}D(X) &= 0{,}5 \cdot 1 + 0{,}5 \cdot 9 - 2^2 \\ &= 1\end{aligned}$$
3. Za $Y$ dobimo
   $$E(Y) = 0{,}3 \cdot 2 + 0{,}4 \cdot 4 = 2{,}2$$
   $$\begin{aligned}D(Y) &= 0{,}3 \cdot 4 + 0{,}4 \cdot 16 \\ &\quad - 2{,}2^2 = 2{,}76\end{aligned}$$
4. Produkt zahteva skupno tabelo (celice z $Y = 0$ prispevajo 0):
   $$\begin{aligned}E(XY) &= 0{,}1 \cdot 2 + 0{,}3 \cdot 4 \\ &\quad + 0{,}2 \cdot 6 + 0{,}1 \cdot 12 \\ &= 3{,}8\end{aligned}$$
5. $K(X,Y) = 3{,}8 - 2 \cdot 2{,}2 = -0{,}6$ in $\rho = \frac{-0{,}6}{\sqrt{1 \cdot 2{,}76}} \approx -0{,}36$.
6. Vstavimo v disperzijo in uredimo po $w$:
   $$D(Z) = 4{,}96w^2 - 6{,}72w + 2{,}76$$
7. Odvod $9{,}92w - 6{,}72$ je nič pri $w = \frac{6{,}72}{9{,}92} \approx 0{,}677$. Vodilni koeficient je pozitiven, zato je to minimum.
8. Odgovor: v $X$ vložimo približno 67,7 % denarja. Disperzija je takrat približno 0,48, manj kot pri kateri koli posamezni naložbi (1 in 2,76).

### Primer 4: zdaj ti

Zadrževalnik vode drži 900 m³. Na začetku sušne dobe je zapolnjen z deležem $X$, ki ima gostoto $f(x) = 2x$ na $[0, 1]$ (drugod 0). Rezerva 400 m³ mora ostati za gašenje, zato je za namakanje na voljo $Z = 900X - 400$ kubičnih metrov; negativna vrednost pomeni primanjkljaj. Izračunaj $E(Z)$ in $\sigma(Z)$.

**Podatki:** $f(x) = 2x$ za $0 \le x \le 1$; $Z = 900X - 400$ (v m³)
**Iščemo:** $E(Z)$ in $\sigma(Z)$

:::formula
$E(X^m) = \int_0^1 x^m f(x)\,dx$

$D(X) = E(X^2) - \big(E(X)\big)^2$
:::

**Rešitev:**

1. $E(X) = \int_0^1 2x^2\,dx = \frac{2}{3}$, ker vrednost $x$ utežimo z gostoto.
2. $E(X^2) = \int_0^1 2x^3\,dx = \frac{1}{2}$.
3. Izračunaj $D(X)$, nato preračunaj oboje na prostornino:

:::premisli
Koliko sta $E(Z)$ in $\sigma(Z)$?
---
$D(X) = \frac{1}{2} - \left(\frac{2}{3}\right)^2 = \frac{1}{18}$.

$E(Z) = 900 \cdot \frac{2}{3} - 400 = 200$ in $D(Z) = 900^2 \cdot \frac{1}{18} = 45000$.

Pričakujemo 200 m³ vode za namakanje, standardni odklon pa je $\sqrt{45000} \approx 212{,}1$ m³. Primanjkljaj ni redek: nastane pri $X < \frac{4}{9}$, torej z verjetnostjo $\left(\frac{4}{9}\right)^2 \approx 0{,}20$.
:::

## Pogoste napake

- **Seštevanje standardnih odklonov.** Pri neodvisnih $X$ in $Y$ z odklonoma 3 in 4 kdo zapiše odklon vsote 7, ker se pričakovane vrednosti seštevajo. Seštevajo se disperzije: $9 + 16 = 25$, odklon je 5.
- **Disperzija razlike kot razlika.** Minus pred $Y$ se kvadrira, zato pri neodvisnih $D(X-Y) = D(X) + D(Y)$.
- **Faktor brez kvadrata.** Sklep »dvakrat večji zneski, dvakrat večja disperzija« spregleda, da disperzija meri kvadrate. Pravilno je $D(2X) = 4D(X)$.
- **Iz kovariance 0 v neodvisnost.** Kovarianca zazna le linearno povezanost. Pri $Y = X^2$ iz razlage je 0, spremenljivki pa sta odvisni.
- **Pozabljena dvojka.** V $D(X+Y)$ mešani člen nastopi dvakrat, kot pri kvadratu dvočlenika.

## Povzetek

- **Pričakovana vrednost** je težišče porazdelitve: $E(X) = \sum x_k P(X = x_k)$ oziroma $\int x f(x)\,dx$.
- **Linearnost** velja tudi za odvisne spremenljivke:
$$\begin{aligned}&E(aX+bY+c) \\ &\quad = a\,E(X) + b\,E(Y) + c\end{aligned}$$
- **Disperzija** meri razpršenost, $\sigma = \sqrt{D}$ ima enoto spremenljivke:
$$D(X) = E(X^2) - \big(E(X)\big)^2$$
- **Premik in faktor:** $D(aX+b) = a^2 D(X)$.
- **Kovarianca** meri skupno nihanje:
$$K(X,Y) = E(XY) - E(X)E(Y)$$
- **Disperzija vsote** vsebuje kovarianco:
$$\begin{aligned}D(X+Y) ={} & D(X) + D(Y) \\ & + 2K(X,Y)\end{aligned}$$
- **Neodvisnost** da kovarianco 0; obrat ne velja.

## Za izpit

Znati moraš povedati:

- definicije $E(X)$, $D(X)$, $K(X,Y)$ in $\rho(X,Y)$ s pogoji za obstoj;
- izrek o linearnosti in dokaz, z opombo, da neodvisnost ni potrebna;
- izpeljavo $D(X) = E(X^2) - (E(X))^2$ in $D(aX+b) = a^2D(X)$;
- izrek o disperziji vsote z dokazom;
- zakaj iz neodvisnosti sledi nekoreliranost, in protiprimer za obrat.

### Naloga 1

V skladišču je 10 osebnih detektorjev plina, od tega 3 pokvarjeni. Varnostni inženir naključno izbere 4 detektorje **brez vračanja**. Naj bo $X$ število pokvarjenih med izbranimi. Pregled vseh štirih skupaj stane 10 €, popravilo vsakega pokvarjenega še 30 €. Z indikatorji izračunaj $E(X)$ in $D(X)$ ter pričakovano vrednost in standardni odklon stroška. Primerjaj disperzijo z izbiranjem z vračanjem.

**Rešitev:**

1. Naj bo $I_i = 1$, če je $i$-ti izbrani detektor pokvarjen. Vsako mesto ima enako možnost: $E(I_i) = 0{,}3$. Zato je $E(X) = 4 \cdot 0{,}3 = 1{,}2$, čeprav so indikatorji odvisni.
2. $D(I_i) = 0{,}3 \cdot 0{,}7 = 0{,}21$.
3. Za $i \ne j$ je $E(I_iI_j) = \frac{3}{10} \cdot \frac{2}{9} = \frac{1}{15}$, torej $K(I_i, I_j) = \frac{1}{15} - \frac{9}{100} = -\frac{7}{300}$.
4. Kot pri vsoti dveh spremenljivk k disperzijam prištejemo še kovarianco vsakega para, šteto dvakrat: kot $(i, j)$ in kot $(j, i)$. Takih urejenih parov je $4 \cdot 3 = 12$, zato
   $$\begin{aligned}D(X) &= 4 \cdot 0{,}21 + 12 \cdot \left(-\frac{7}{300}\right) \\ &= 0{,}56\end{aligned}$$
5. Strošek je $S = 30X + 10$: $E(S) = 30 \cdot 1{,}2 + 10 = 46$ in $\sigma(S) = 30 \cdot \sqrt{0{,}56} \approx 22{,}4$.
6. Z vračanjem je $X$ binomska in $D(X) = 4 \cdot 0{,}3 \cdot 0{,}7 = 0{,}84$. Brez vračanja je disperzija manjša, ker vsak najdeni pokvarjeni detektor zmanjša možnost za naslednjega.
7. Odgovor: pričakovani strošek je 46 €, standardni odklon približno 22,4 €.

### Naloga 2

Natančno navedi in dokaži izrek o disperziji vsote dveh slučajnih spremenljivk. Nato presodi sklep: inženirka na izhodu ojačevalnika izmeri, da je disperzija vsote dveh šumnih napetosti enaka $D(X+Y) = D(X) + D(Y)$, in zapiše, da sta šuma $X$ in $Y$ zato neodvisna.

**Rešitev:**

1. Izrek: če $E(X^2)$ in $E(Y^2)$ obstajata, je
   $$\begin{aligned}D(X+Y) ={} & D(X) + D(Y) \\ & + 2K(X,Y)\end{aligned}$$
2. Dokaz: naj bo $U = X - E(X)$ in $V = Y - E(Y)$. Po linearnosti je $X + Y - E(X+Y) = U + V$.
3. Zato je
   $$\begin{aligned}D(X+Y) &= E((U+V)^2) \\ &= E(U^2) + 2E(UV) \\ &\quad + E(V^2)\end{aligned}$$
   Po definicijah so to $D(X)$, $2K(X,Y)$ in $D(Y)$.
4. Enakost $D(X+Y) = D(X) + D(Y)$ pomeni natanko $K(X,Y) = 0$, torej nekoreliranost.
5. Sklep je napačen: neodvisnost ne sledi. Protiprimer: $X \in \{-1, 0, 1\}$ z verjetnostmi $\frac{1}{3}$ in $Y = X^2$. Kovarianca je 0, vendar je $P(X = 0, Y = 0) = \frac{1}{3}$, produkt $P(X=0)P(Y=0)$ pa $\frac{1}{9}$.

### Naloga 3

Čas do odpovedi napajalnika v strežniku ima gostoto $f(x) = \lambda e^{-\lambda x}$ za $x \ge 0$, $\lambda > 0$. Izpelji pričakovano vrednost in disperzijo. Proizvajalec navaja pričakovani čas do odpovedi 50 000 ur: kolikšen je standardni odklon in kolikšen delež napajalnikov ta čas preživi?

**Rešitev:**

1. Po delih ($u = x$, $dv = \lambda e^{-\lambda x}dx$, $v = -e^{-\lambda x}$): $E(X) = \left[-x e^{-\lambda x}\right]_0^\infty + \int_0^\infty e^{-\lambda x}dx$.
2. Prvi člen je 0, ker eksponentna funkcija prevlada nad $x$. Ostane $E(X) = \frac{1}{\lambda}$.
3. Znova po delih:
   $$\begin{aligned}E(X^2) &= 2\int_0^\infty x e^{-\lambda x}dx \\ &= \frac{2}{\lambda} \cdot E(X) = \frac{2}{\lambda^2}\end{aligned}$$
4. $D(X) = \frac{2}{\lambda^2} - \frac{1}{\lambda^2} = \frac{1}{\lambda^2}$. Standardni odklon je enak pričakovani vrednosti, torej 50 000 ur.
5. Preživi delež $P(X > \frac{1}{\lambda}) = e^{-1} \approx 0{,}368$. Pričakovani čas torej ni zajamčena življenjska doba: dočaka ga le dobra tretjina napajalnikov.

## Drugače: Korak za korakom s številkami

Izračunajmo vse tri količine za elektrarni. Odmika od povprečij 6 in 5 sta $u$ in $v$:

| Dan | $u$ | $v$ | $u \cdot v$ |
|---|---|---|---|
| 1 | 2 | −2 | −4 |
| 2 | −4 | 2 | −8 |
| 3 | 0 | 1 | 0 |
| 4 | −2 | 1 | −2 |
| 5 | 4 | −2 | −8 |

1. Disperzija sonca: $\frac{4 + 16 + 0 + 4 + 16}{5} = 8$.
2. Disperzija vetra: $\frac{4 + 4 + 1 + 1 + 4}{5} = 2{,}8$.
3. Kovarianca: $\frac{-4 - 8 + 0 - 2 - 8}{5} = -4{,}4$.
4. Napoved za vsoto: $8 + 2{,}8 + 2 \cdot (-4{,}4) = 2$.
5. Neposredno: vsote 11, 9, 12, 10, 13 imajo odmike $0$, $-2$, $1$, $-1$, $2$ in disperzijo $\frac{0 + 4 + 1 + 1 + 4}{5} = 2$. Ujema se.
6. Korelacijski koeficient: $\frac{-4{,}4}{\sqrt{8 \cdot 2{,}8}} \approx -0{,}93$, torej močna nasprotna povezanost.

## Drugače: Uporaba v stroki

- **Biologija in mikrobiologija.** Pri naključno razporejenih osebkih je število na vzorčno ploskev Poissonovo, zato sta povprečje in disperzija enaka. Če je disperzija precej večja od povprečja, osebki niso razporejeni naključno in enakomerno; pogosto živijo v gručah.
- **Elektronika.** Moč šuma s pričakovano vrednostjo 0 je sorazmerna z disperzijo napetosti. Neodvisnim virom šuma zato seštevamo moči, ne napetosti.
- **Finance.** Standardni odklon donosa je mera tveganja. Razpršitev naložb pomaga najbolj, kadar so kovariance majhne ali negativne.
- **Vodarstvo.** Visoki vodi dveh pritokov po istem dežju imata pozitivno kovarianco. Kdor ju obravnava kot neodvisni, podceni nihanje pretoka pod sotočjem.

## Drugače: Bolj natančno

**Zakaj je $|\rho| \le 1$.** Naj bo $D(Y) > 0$. Za vsako število $t$ je $D(X + tY) \ge 0$, torej $D(X) + 2t\,K(X,Y) + t^2D(Y) \ge 0$. Kvadratna funkcija spremenljivke $t$, ki ni nikjer negativna, nima pozitivne diskriminante: $4K(X,Y)^2 - 4D(X)D(Y) \le 0$. Od tod $|K(X,Y)| \le \sigma(X)\sigma(Y)$. Enakost nastopi natanko tedaj, ko je $X + tY$ za neki $t$ z verjetnostjo 1 konstanta, torej pri linearni zvezi.

**Več členov.** Za poljubne $X_1, \dots, X_n$ z disperzijo velja

$$D\Big(\sum_i X_i\Big) = \sum_i D(X_i) + 2\sum_{i<j} K(X_i, X_j)$$

Za seštevanje disperzij torej zadošča, da so spremenljivke paroma nekorelirane.

**Ko pričakovana vrednost ne obstaja.** Cauchyjeva gostota $\frac{1}{\pi(1+x^2)}$ je simetrična okrog 0, a integral $\int |x| f(x)\,dx$ divergira. Zato $E(X)$ ne obstaja; simetrija sama ne zadošča.

## Preveri se

? S stolpcev odčitaj porazdelitev dnevnega števila $X$ varnostnih incidentov v omrežju in izračunaj $E(X)$. Rezultat zapiši na eno decimalko.
:::risba stolpci
opis: Stolpci verjetnosti za število incidentov: 0 incidentov 0,2; 1 incident 0,3; 2 incidenta 0,4; 3 incidenti 0,1.
stolpec: 0 | 0,2
stolpec: 1 | 0,3
stolpec: 2 | 0,4
stolpec: 3 | 0,1
os: verjetnost
korak: 0,1
:::
= 1,4 | 0,01
~ 1,5 | To je navadno povprečje vrednosti 0, 1, 2, 3. Vsako vrednost moraš utežiti z njeno verjetnostjo.
~ 2 | To je najverjetnejša vrednost (najvišji stolpec), ne težišče porazdelitve.
~ 2,8 | To je $E(X^2)$: vrednosti si kvadriral.
> $E(X) = 0{,}3 \cdot 1 + 0{,}4 \cdot 2 + 0{,}1 \cdot 3 = 1{,}4$.

? Dnevne količine prenesenih podatkov na strežniku so neodvisne, vsaka ima standardni odklon 12 GB. Oceni standardni odklon skupne količine v 100 dneh (v GB).
= 120 | 5
~ 1200 | Seštel si standardne odklone. Pri neodvisnih spremenljivkah se seštevajo disperzije.
~ 14400 | To je disperzija vsote v GB². Za standardni odklon jo še koreni.
~ 12 | Vsota 100 dni niha bolj kot en sam dan.
> Disperzija vsote je $100 \cdot 12^2 = 14400$, njen koren je 120 GB.

? Zakaj smemo sešteti pričakovani energiji sončne in vetrne elektrarne, čeprav sta odvisni?
- Ker sta odvisni spremenljivki vedno nekorelirani.
~ Ni res: pri elektrarnah je kovarianca $-4{,}4$. Poleg tega nekoreliranost za to pravilo ni potrebna.
+ Ker pri seštevanju po skupni tabeli dobimo robni porazdelitvi, ne glede na odvisnost.
- Ker se odmiki v povprečju izničijo le pri negativni kovarianci.
~ Odmiki od pričakovane vrednosti imajo vedno povprečje 0. Predznak kovariance vpliva na disperzijo vsote, ne na njeno pričakovano vrednost.
> V dokazu linearnosti seštejemo $p_{ij}$ po enem indeksu in dobimo robno verjetnost. Neodvisnosti nismo nikjer uporabili.

? Znano je $D(X) = 4$, $D(Y) = 9$ in $D(X+Y) = 7$. Kolikšna je kovarianca $K(X,Y)$?
= -3
~ -6 | To je $2K(X,Y)$. Mešani člen ima faktor 2, zato še deli z 2.
~ 3 | Predznak: vsota niha manj kot $4 + 9 = 13$, zato je kovarianca negativna.
~ 0 | Kovarianca bi bila 0 le, če bi bila disperzija vsote 13.
> $7 = 4 + 9 + 2K(X,Y)$, torej $K(X,Y) = -3$.

? V laboratoriju ima ena meritev mase disperzijo 4 mg². Neodvisni meritvi iste mase označimo $M_1$ in $M_2$. Razvrsti količine od najmanjše do največje disperzije.
1. povprečje $\frac{1}{2}(M_1 + M_2)$
2. ena meritev $M_1$
3. vsota $M_1 + M_2$
4. dvakratnik $2M_1$
> Disperzije so 2, 4, 8 in 16 mg². Vsota dveh neodvisnih meritev ni isto kot dvakratnik ene: pri dvakratniku se ista napaka podvoji, pri vsoti se napaki delno izničita.

:::simboli
X, Y | slučajni spremenljivki | | | pomen in enoto pove posamezen primer
Z | donos mešane naložbe | Z = wX + (1-w)Y | | v Primeru 4 voda za namakanje
Z_n | dobiček pri $n$ pripravljenih serijah | Z_n = 50\min(X,n) - 20n | €
E | pričakovana vrednost | E(X) = \sum_k x_k P(X = x_k) | | enota spremenljivke
D | disperzija (varianca) | D(X) = E(X^2) - (E(X))^2 | | kvadrat enote spremenljivke
\sigma | standardni odklon | \sigma(X) = \sqrt{D(X)} | | enota spremenljivke
\mu | pričakovana vrednost, krajša oznaka | \mu = E(X) | 
K | kovarianca | K(X,Y) = E(XY) - E(X)E(Y) | | produkt enot obeh spremenljivk
S | strošek | S = 200X + 50 | € | v Nalogi 1 je $S = 30X + 10$
I_i | indikator uspeha v $i$-tem poskusu | E(I_i) = p | – | 1 ob uspehu, sicer 0
p | verjetnost uspeha v enem poskusu | | –
M_1, M_2 | neodvisni meritvi iste mase | | mg
U, V | odmika spremenljivk $X$ in $Y$ | U = X - E(X) | | enako $V = Y - E(Y)$
\lambda | parameter eksponentne oziroma Poissonove porazdelitve | | 
e | osnova naravnega logaritma | | –
\rho | korelacijski koeficient | \rho = \frac{K(X,Y)}{\sigma(X)\sigma(Y)} | – | med $-1$ in $1$
P | verjetnost | | –
f | gostota verjetnosti | | 
g | funkcija slučajne spremenljivke | | 
x_k | možna vrednost spremenljivke | | 
x | vrednost spremenljivke $X$ | | 
X_i, X_j | spremenljivki v vsoti več členov | | 
a, b, c, d | poljubna števila (faktorji in premiki) | | 
n | število pripravljenih serij oziroma poskusov | | –
m | potenca v $E(X^m)$ | | –
t | poljubno število v dokazu, da je $\lvert \rho \rvert \le 1$ | | 
w | delež denarja v prvi naložbi | | – | med 0 in 1
k, i, j | indeksi seštevanja | | –
:::

<<RACUN
vrednost: 0.3*1+0.15*4+0.05*9 | 1.35
vrednost: 0.1*2+0.3*4+0.2*6+0.1*12 | 3.8
vrednost: 0.5*1+0.5*9-2^2 | 1
vrednost: 0.3*1+0.15*2+0.05*3 | 0.75
vrednost: 0.3+0.15*4+0.05*9-0.75^2 | 0.7875
vrednost: 200*0.75+50 | 200
vrednost: sqrt(200^2*0.7875) | 177.5
vrednost: 0.2*10+0.8*60 | 50
vrednost: 0.2*(-10)+0.4*40+0.4*90 | 50
vrednost: 0.2*100+0.8*3600-50^2 | 400
vrednost: 0.2*100+0.4*1600+0.4*8100-50^2 | 1400
vrednost: sqrt(1400) | 37.4
vrednost: 0.3*4+0.4*16-2.2^2 | 2.76
vrednost: 0.1*2+0.3*4+0.2*6+0.1*12-2*2.2 | -0.6
vrednost: -0.6/sqrt(2.76) | -0.36
enako: w^2+2.76*(1-w)^2-1.2*w*(1-w) | 4.96*w^2-6.72*w+2.76
odvod: 4.96*w^2-6.72*w+2.76 | w | 9.92*w-6.72
vrednost: 6.72/9.92 | 0.677
vrednost: 2.76-6.72^2/(4*4.96) | 0.48
integral: 2*x^2 | x | 0 | 1 | 2/3
integral: 2*x^3 | x | 0 | 1 | 1/2
enako: 1/2-(2/3)^2 | 1/18
vrednost: 900*2/3-400 | 200
vrednost: sqrt(900^2/18) | 212.1
vrednost: (4/9)^2 | 0.20
vrednost: 4*0.21+12*(3/10*2/9-0.09) | 0.56
vrednost: 30*1.2+10 | 46
vrednost: 30*sqrt(0.56) | 22.4
vrednost: exp(-1) | 0.368
vrednost: (4+16+0+4+16)/5 | 8
vrednost: (4+4+1+1+4)/5 | 2.8
vrednost: (-4-8+0-2-8)/5 | -4.4
vrednost: 8+2.8-2*4.4 | 2
vrednost: -4.4/sqrt(8*2.8) | -0.93
vrednost: 0.3*1+0.4*2+0.1*3 | 1.4
vrednost: sqrt(100*12^2) | 120
resi: 4+9+2*k=7 | k | -3
>>
