---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Podjetje ima dva strežnika z isto vsebino. Vsak je nedosegljiv $10\,\%$ časa. Kolikšen del časa stran ne dela, ker sta nedosegljiva **oba**?

V drugi stavbi robot vstavlja zatič v podolgovato režo. V poročilu o meritvah piše, da je odklon napake v smeri $x$ enak $0{,}2\,\mathrm{mm}$ in v smeri $y$ prav tako $0{,}2\,\mathrm{mm}$. Kolikokrat bo zatič zgrešil režo, ki leži poševno?

Vprašanji sta z različnih področij, manjka pa jima isti podatek. O vsaki količini posebej vemo vse, kar potrebujemo. Ne vemo, kako nastopata **skupaj**. Pri strežnikih je pravilni odgovor lahko $0\,\%$, $1\,\%$ ali $10\,\%$, pri robotu pa sta mogoča dva stroja z enakima poročiloma in zelo različnim deležem izmeta. (Števila v lekciji so izmišljena.)

## Razlaga

### Enaka robova, različna sredina

Naj bo $X = 1$, če prvi strežnik stoji (je nedosegljiv), in $X = 0$, če dela. Enako pomeni $Y$ za drugega. V postavitvi A ima vsak strežnik svoje napajanje:

| A | $Y=0$ | $Y=1$ | vsota |
|---|---|---|---|
| $X=0$ | 0,81 | 0,09 | **0,90** |
| $X=1$ | 0,09 | 0,01 | **0,10** |
| vsota | **0,90** | **0,10** | 1 |

V postavitvi B sta priključena na isto napajanje:

| B | $Y=0$ | $Y=1$ | vsota |
|---|---|---|---|
| $X=0$ | 0,88 | 0,02 | **0,90** |
| $X=1$ | 0,02 | 0,08 | **0,10** |
| vsota | **0,90** | **0,10** | 1 |

Vsote ob robovih so enake, notranjost ni. V postavitvi A stran stoji $1\,\%$ časa, v B kar $8\,\%$. Iz notranjosti robove izračunamo, iz robov notranjosti v splošnem ne moremo. Zato par $(X, Y)$ obravnavamo kot en sam predmet.

:::premisli
Dva strežnika sta vsak zase nedosegljiva $10\,\%$ časa. V postavitvi A sta oba hkrati nedosegljiva $1\,\%$ časa, v postavitvi B $8\,\%$. V kateri postavitvi je pričakovano število nedosegljivih strežnikov večje?
---
V obeh je enako, $0{,}1 + 0{,}1 = 0{,}2$, ker je pričakovana vrednost vsote vsota pričakovanih vrednosti ne glede na odvisnost. Razlikuje se disperzija: v B so izpadi redkejši, a pogosteje dvojni. Povprečje torej tveganja hkratnega izpada ne pokaže.
:::

### Slučajni vektor in skupna porazdelitev

**Definicija.** Če so $X_1, \dots, X_n$ slučajne spremenljivke na istem verjetnostnem prostoru, je $(X_1, \dots, X_n)$ **slučajni vektor**. **Skupna porazdelitvena funkcija** para $(X, Y)$ je

$$F(x, y) = P(X \le x,\ Y \le y).$$

Porazdelitev posamezne komponente je **robna porazdelitev**.

**Diskretni vektor** opišemo s tabelo $p_{ij} = P(X = x_i, Y = y_j)$. Števila so nenegativna, njihova vsota je $1$. Robni verjetnosti sta vsoti vrstice in stolpca:

$$P(X = x_i) = \sum_j p_{ij}$$

$$P(Y = y_j) = \sum_i p_{ij}$$

**Zvezni vektor** ima **skupno gostoto** $f \ge 0$. Verjetnost, da par pade v območje $A$, je prostornina pod ploskvijo $z = f(x, y)$ nad tem območjem:

$$P\big((X, Y) \in A\big) = \iint_A f(x, y)\,dx\,dy$$

Celotna prostornina je $1$.

**Izrek (robni gostoti).** Če ima $(X, Y)$ skupno gostoto $f$, sta tudi $X$ in $Y$ zvezni, z gostotama

$$f_X(x) = \int_{-\infty}^{\infty} f(x, y)\,dy$$

$$f_Y(y) = \int_{-\infty}^{\infty} f(x, y)\,dx$$

**Dokaz.** Dogodek $X \le x$ pomeni, da je par v polravnini levo od $x$. Zato je $P(X \le x) = \int_{-\infty}^{x}\left(\int_{-\infty}^{\infty} f(u, y)\,dy\right)du$. Funkcija v oklepaju je torej gostota spremenljivke $X$. Za $Y$ zamenjamo vlogi. ∎

### Zgled: napaka na silicijevi rezini

Drobec prahu pade na okroglo silicijevo rezino. Polmer rezine vzamemo za enoto, središče za izhodišče. Vsa mesta so enako verjetna, zato je gostota konstantna: $f(x, y) = \frac{1}{\pi}$ na krogu in $0$ zunaj njega.

:::risba graf
opis: Krog s polmerom 1, rezina. Pri x = {s} je narisana navpična tetiva, dolga {2*sqrt(1-s*s):.2}. Dolžina tetive, deljena s številom π, je robna gostota pri tem x. V aplikaciji se lega tetive spreminja z drsnikom.
x: -1,2 .. 1,2 | 0,4 | x
y: -1,2 .. 1,2 | 0,4 | y
enako: da
drsnik: s | -0,95 .. 0,95 | 0,05 | 0,6 | lega tetive x
krog: 0; 0 | 1 | modra
črta: s; -sqrt(1-s^2) -> s; sqrt(1-s^2) | oranžna debelo
točka: s; 0 | x = {s} | levo
podnapis: Pri x = {s} je tetiva dolga {2*sqrt(1-s*s):.2}
:::

Robno gostoto dobimo tako, da pri danem $x$ seštejemo vse vzdolž tetive:

$$f_X(x) = \frac{2\sqrt{1 - x^2}}{\pi}, \quad |x| \le 1.$$

Čeprav je skupna gostota enakomerna, robna ni. Blizu $x = 0$ je tetiva dolga, na robu se skrči v točko.

### Pogojna porazdelitev

Kaj vemo o $Y$, ko izmerimo $X$? V tabeli vzamemo ustrezno vrstico in jo delimo z njeno vsoto, da je skupna verjetnost spet $1$. Pri gostoti naredimo isto s prerezom.

**Definicija.** Če je $P(X = x_i) > 0$ oziroma $f_X(x) > 0$, sta **pogojna verjetnost** in **pogojna gostota**

$$P(Y = y_j \mid X = x_i) = \frac{p_{ij}}{P(X = x_i)}$$

$$f_{Y\mid X}(y \mid x) = \frac{f(x, y)}{f_X(x)}$$

V postavitvi A je $P(Y = 1 \mid X = 1) = 0{,}01/0{,}10 = 0{,}1$: izpad prvega strežnika o drugem ne pove ničesar. V B je $0{,}08/0{,}10 = 0{,}8$.

Na rezini je pri znanem $x$ gostota $f_{Y\mid X}$ enaka $\frac{1}{2\sqrt{1 - x^2}}$ na tetivi. Lega vzdolž tetive je torej enakomerno porazdeljena, dolžina tetive pa je odvisna od $x$.

### Neodvisnost

**Definicija.** $X$ in $Y$ sta **neodvisni**, če je $F(x, y) = F_X(x)\,F_Y(y)$ za vse $x$, $y$. Tu sta $F_X$ in $F_Y$ porazdelitveni funkciji komponent.

**Izrek.** (a) Diskretni $X$ in $Y$ sta neodvisni natanko tedaj, ko je $p_{ij} = P(X = x_i)\,P(Y = y_j)$ za **vsak** par $i$, $j$. (b) Če ima $(X, Y)$ skupno gostoto, sta neodvisni natanko tedaj, ko je

$$f(x, y) = f_X(x)\,f_Y(y)$$

povsod, razen morda na množici s ploščino $0$.

**Dokaz (b).** Če enakost velja, integral po $(-\infty, x] \times (-\infty, y]$ razpade na produkt $F_X(x)\,F_Y(y)$. Obratno: če je $F = F_XF_Y$, je tudi $f_X(x)f_Y(y)$ gostota istega vektorja. Gostota je določena do množice s ploščino $0$ natančno, zato se funkciji ujemata. ∎

Robnih gostot pogosto niti ni treba izračunati.

**Izrek (razcep).** Če je $f(x, y) = g(x)\,h(y)$ za **vse** $(x, y) \in \mathbb{R}^2$, kjer sta $g, h \ge 0$, sta $X$ in $Y$ neodvisni.

**Dokaz.** Naj bo $c_1 = \int g(x)\,dx$ in $c_2 = \int h(y)\,dy$. Ker je integral gostote $1$, je $c_1c_2 = 1$. Robni gostoti sta $f_X = c_2\,g$ in $f_Y = c_1\,h$. Njun produkt je $c_1c_2\,g\,h = f$. ∎

Beseda »vse« je pomembna. Formula $\frac{1}{\pi}$ na rezini se zdi kot produkt dveh konstant, vendar velja samo v krogu. V vogalu, na primer pri $(0{,}9; 0{,}9)$ in v okolici, je $f = 0$, produkt $f_X(x)f_Y(y)$ pa je pozitiven. Zato sta koordinati drobca **odvisni**. Hiter preizkus: če je območje, kjer je $f > 0$, na primer krog ali trikotnik s poševno stranico, spremenljivki nista neodvisni. Pravokotnik s stranicama, vzporednima osema, neodvisnost dopušča, a je še ne zagotavlja.

### Kovariančna matrika

Spomnimo se: kovarianca je $K(X, Y) = E(XY) - E(X)E(Y)$, disperzija pa $D(X) = K(X, X)$. Pri vektorju potrebujemo še pričakovano vrednost funkcije obeh komponent. Če integral absolutno konvergira, je

$$E(g(X, Y)) = \iint g(x, y)\,f(x, y)\,dx\,dy$$

V diskretnem primeru integral nadomesti vsota $\sum_{i,j} g(x_i, y_j)\,p_{ij}$, z istim pogojem.

**Definicija.** Naj imajo komponente stolpca $\mathbf X = (X_1, \dots, X_n)^{\mathsf T}$ disperzijo. **Kovariančna matrika** $\mathbf\Sigma$ ima elemente $\Sigma_{ij} = K(X_i, X_j)$. Na diagonali so disperzije, matrika je simetrična.

**Izrek (linearna preslikava).** Za matriko števil $\mathbf A$ in stolpec $\mathbf b$ ima $\mathbf Y = \mathbf A\mathbf X + \mathbf b$ pričakovano vrednost $\mathbf A\,E(\mathbf X) + \mathbf b$ in kovariančno matriko

$$\mathbf\Sigma_Y = \mathbf A\,\mathbf\Sigma\,\mathbf A^{\mathsf T}$$

**Dokaz.** Prvi del je linearnost po vrsticah. Naj bo $\mathbf U = \mathbf X - E(\mathbf X)$ stolpec odmikov; tedaj je $\mathbf\Sigma = E(\mathbf U\mathbf U^{\mathsf T})$. Odmik vektorja $\mathbf Y$ je $\mathbf A\mathbf U$, zato je njegova kovariančna matrika $E(\mathbf A\mathbf U\mathbf U^{\mathsf T}\mathbf A^{\mathsf T}) = \mathbf A\,\mathbf\Sigma\,\mathbf A^{\mathsf T}$. ∎

Če je $\mathbf A$ ena sama vrstica $\mathbf a^{\mathsf T}$, dobimo $D(\mathbf a^{\mathsf T}\mathbf X) = \mathbf a^{\mathsf T}\mathbf\Sigma\,\mathbf a \ge 0$. To velja za vsak stolpec števil $\mathbf a$; pravimo, da je kovariančna matrika **pozitivno semidefinitna**. Simetrična tabela števil brez te lastnosti zato ne more biti kovariančna matrika.

### Kaj meri korelacijski koeficient

Korelacijski koeficient $\rho = K(X, Y)/(\sigma_X\sigma_Y)$ že poznamo kot kovarianco brez enot. Tu dobi natančen pomen: pove, kako dobro lahko $Y$ napovemo s premico $aX + b$.

**Izrek (najboljša linearna napoved).** Naj bo $D(X) > 0$ in $D(Y) > 0$. Povprečna kvadratna napaka $E\big((Y - aX - b)^2\big)$ je najmanjša pri

$$a = \frac{K(X, Y)}{D(X)}, \qquad b = E(Y) - a\,E(X)$$

in je tedaj enaka $D(Y)\,(1 - \rho^2)$.

**Dokaz.** Za napako $W = Y - aX - b$ je $E(W^2) = D(W) + \big(E(W)\big)^2$. Drugi člen z izbiro $b$ postane $0$, na prvega $b$ ne vpliva. Prvi člen dopolnimo do kvadrata:

$$D(W) = D(X)\left(a - \frac{K}{D(X)}\right)^2 + D(Y) - \frac{K^2}{D(X)}$$

kjer je $K = K(X, Y)$. Najmanjši je, ko je oklepaj $0$. Ostane $D(Y) - K^2/D(X) = D(Y)(1 - \rho^2)$. ∎

Napaka ni negativna, zato takoj sledi $|\rho| \le 1$. Pri $|\rho| = 1$ je napaka $0$: tedaj je $Y = aX + b$ z verjetnostjo $1$. Pri $\rho = 0$ premica ne pomaga nič; najboljša linearna napoved je kar $E(Y)$. Morda pa pomaga krivulja: če je $X$ standardno normalna in $Y = X^2$, je $\rho = 0$, krivulja $y = x^2$ pa $Y$ napove brez napake. Na rezini je zaradi simetrije $K(X, Y) = 0$ in tudi krivulja ne pomaga, saj je sredina vsake tetive pri $y = 0$. Koordinati sta vseeno odvisni: $x$ določa, kako dolga je tetiva.

Meja $|\rho| \le 1$ velja za vsak par z disperzijama, ne pove pa, ali jo dani robni porazdelitvi sploh lahko dosežeta. V skici sta spet strežnika iz uvoda. Izpad drugega premikaš tako, da vsak še vedno stoji $10\,\%$ časa; spreminja se le, koliko se izpada prekrivata. Najprej napovej: ali $\rho$ doseže $-1$, ko izpada povsem razmakneš? Povprečno število izpadlih strežnikov se med premikanjem ne spremeni. V kateri skrajni legi pa je disperzija tega števila večja in zakaj? Nato preizkusi obe skrajni legi in opazuj tabelo.

:::skica dva-izpada/prekrivanje
opis: Interaktivna skica. Prvi strežnik stoji 10 % časa, drugi 10 % ali 30 %; učenec spreminja, koliko časa stojita oba hkrati, robni verjetnosti pa ostaneta enaki. Na začetku sta strežnika neodvisna: oba stojita 1 % časa, ρ je 0, disperzija števila izpadlih je 0,18. Pri prekrivanju 8 % je ρ približno 0,78 in disperzija 0,32. Pri robovih 10 % in 10 % gre ρ od −0,11 do 1, pri 10 % in 30 % od −0,22 do 0,51. Povprečno število izpadlih je ves čas isto.
:::

### Dvorazsežna normalna porazdelitev

**Definicija.** Naj bo $\sigma_X, \sigma_Y > 0$, $|\rho| < 1$ in $u = \frac{x - \mu_X}{\sigma_X}$, $v = \frac{y - \mu_Y}{\sigma_Y}$. Vektor $(X, Y)$ je **dvorazsežno normalen**, če ima gostoto

$$f(x, y) = \frac{1}{2\pi\sigma_X\sigma_Y\sqrt{1 - \rho^2}}\;e^{-q/2}$$

$$q = \frac{u^2 - 2\rho uv + v^2}{1 - \rho^2}$$

Robni porazdelitvi sta $N(\mu_X, \sigma_X)$ in $N(\mu_Y, \sigma_Y)$, parameter $\rho$ je korelacijski koeficient. Obrnljiva linearna preslikava tak vektor spet preslika v normalnega. (Tega tu ne dokazujemo.) Točke z enako gostoto ležijo na elipsah.

:::risba graf
opis: Elipsa enake gostote pri standardiziranem normalnem vektorju s korelacijo ρ = {r}. Elipsa se pri vsakem ρ dotika stranic kvadrata od −2 do 2. Pri ρ = 0 je krog, pri velikem ρ ozka vzdolž diagonale. Premica skozi izhodišče z naklonom ρ je najboljša linearna napoved. V aplikaciji se ρ spreminja z drsnikom.
x: -3 .. 3 | 1 | u
y: -3 .. 3 | 1 | v
enako: da
drsnik: r | -0,95 .. 0,95 | 0,05 | 0,75 | korelacijski koeficient ρ
pravokotnik: -2; -2 .. 2; 2 | siva črtkano
f: r*x + sqrt((1-r^2)*(4-x^2)) | modra debelo | -2 .. 2
f: r*x - sqrt((1-r^2)*(4-x^2)) | modra debelo | -2 .. 2
f: r*x | oranžna črtkano | -2 .. 2
podnapis: Elipsa q = 4 pri ρ = {r}; črtkana premica je napoved
:::

V aplikaciji premakni $\rho$ od $0$ proti $0{,}95$ in opazuj kvadrat. Elipsa se ga dotika pri vsakem $\rho$: robni porazdelitvi se ne spremenita, čeprav se vektor povsem preoblikuje. To je zvezna različica obeh tabel z začetka.

**Izrek.** Komponenti dvorazsežno normalnega vektorja sta neodvisni natanko tedaj, ko je $\rho = 0$.

**Dokaz.** Pri $\rho = 0$ je $q = u^2 + v^2$, zato gostota razpade na produkt funkcije $x$ in funkcije $y$ na vsej ravnini. Po izreku o razcepu sta komponenti neodvisni. Obratno iz neodvisnosti sledi $K(X, Y) = 0$, torej $\rho = 0$. ∎

:::premisli
Napaki dveh senzorjev sta vsaka zase porazdeljeni normalno in imata korelacijski koeficient $0$. Inženir sklepa, da sta neodvisni. Kateri podatek mu manjka?
---
Vedeti mora, da je normalen **vektor** obeh napak, ne le vsaka napaka posebej. Primer: $X$ je standardno normalna, predznak $S = \pm 1$ določi met kovanca in $Y = SX$. Tudi $Y$ je standardno normalna, kovarianca je $0$, vendar je $|Y| = |X|$, kar je zelo močna odvisnost.
:::

## Rešeni primeri

### Primer 1 (lažji): dvakrat poslani bit

Oddajnik pošlje bit $X$, ki je $0$ ali $1$ z enako verjetnostjo. Zaradi motenj ga pošlje dvakrat. Vsaka kopija se neodvisno od druge pokvari z verjetnostjo $0{,}1$. Sprejemnik prešteje prejete enice, $Y$. Določi skupno porazdelitev, robno porazdelitev $Y$, verjetnosti $P(X = 1 \mid Y = 2)$ in $P(X = 1 \mid Y = 1)$ ter korelacijski koeficient.

**Podatki:** $P(X = 0) = P(X = 1) = 0{,}5$, verjetnost napake kopije $0{,}1$, dve kopiji
**Iščemo:** tabelo $p_{ij}$, porazdelitev $Y$, obe pogojni verjetnosti, $\rho(X, Y)$

:::formula
$P(X = x, Y = y) = P(X = x)\,P(Y = y \mid X = x)$

$\rho = \dfrac{E(XY) - E(X)E(Y)}{\sqrt{D(X)\,D(Y)}}$
:::

**Rešitev:**

1. Pri $X = 1$ je $Y$ binomska z $n = 2$ in $p = 0{,}9$: vrednosti $0$, $1$, $2$ imajo verjetnosti $0{,}01$; $0{,}18$; $0{,}81$. Pri $X = 0$ je vrstni red obrnjen.
2. Vsako vrstico pomnožimo z $0{,}5$:

   | | $Y=0$ | $Y=1$ | $Y=2$ |
   |---|---|---|---|
   | $X=0$ | 0,405 | 0,09 | 0,005 |
   | $X=1$ | 0,005 | 0,09 | 0,405 |

3. Vsote stolpcev so $0{,}41$; $0{,}18$; $0{,}41$.
4. $P(X = 1 \mid Y = 2) = 0{,}405/0{,}41 \approx 0{,}988$ in $P(X = 1 \mid Y = 1) = 0{,}09/0{,}18 = 0{,}5$. Ena enica o poslanem bitu ne pove ničesar.
5. Pričakovane vrednosti: $E(X) = 0{,}5$, $E(Y) = 0{,}18 + 2 \cdot 0{,}41 = 1$, $E(XY) = 0{,}09 + 2 \cdot 0{,}405 = 0{,}9$. Zato je $K(X, Y) = 0{,}9 - 0{,}5 = 0{,}4$.
6. Disperziji: $D(X) = 0{,}25$ in $D(Y) = 0{,}18 + 4 \cdot 0{,}41 - 1 = 0{,}82$.
7. $\rho = 0{,}4/\sqrt{0{,}25 \cdot 0{,}82} \approx 0{,}883$.
8. Odgovor: dve prejeti enici pomenita poslano enico z verjetnostjo $98{,}8\,\%$. Bit in število enic sta odvisna, $\rho \approx 0{,}88$. Pri $Y = 1$ sprejemnik napako zazna, ne more pa je popraviti.

### Primer 2: robot in poševna reža

Napaka vstavljanja $(X, Y)$ je dvorazsežno normalna s povprečjem $0$. Oba robota imata $\sigma_X = \sigma_Y = 0{,}2\,\mathrm{mm}$. Pri robotu A je $K(X, Y) = 0$, pri robotu B $0{,}03\,\mathrm{mm^2}$. Reža je podolgovata v smeri $(1, 1)$, pravokotno nanjo sme zatič odstopati največ $0{,}2\,\mathrm{mm}$. Vzdolž reže je prostora dovolj. Kolikšen delež zatičev gre v režo?

**Podatki:** $D(X) = D(Y) = 0{,}04\,\mathrm{mm^2}$, $K_A = 0$, $K_B = 0{,}03\,\mathrm{mm^2}$, dovoljeni odmik $0{,}2\,\mathrm{mm}$
**Iščemo:** $P(|U| \le 0{,}2\,\mathrm{mm})$ za odmik $U$ pravokotno na režo

:::formula
$U = \dfrac{X - Y}{\sqrt 2}$, $V = \dfrac{X + Y}{\sqrt 2}$, $\mathbf\Sigma_{UV} = \mathbf A\,\mathbf\Sigma\,\mathbf A^{\mathsf T}$
:::

**Rešitev:**

1. Vektor $\frac{1}{\sqrt 2}(1, -1)$ je pravokoten na režo in ima dolžino $1$, zato je $U$ res razdalja od osi reže (s predznakom). Vrstici matrike $\mathbf A$ sta $\frac{1}{\sqrt 2}(1, -1)$ in $\frac{1}{\sqrt 2}(1, 1)$.
2. Robot B, v enotah $0{,}01\,\mathrm{mm^2}$:
   $$\frac{1}{2}\begin{pmatrix} 1 & -1 \\ 1 & 1 \end{pmatrix}\begin{pmatrix} 4 & 3 \\ 3 & 4 \end{pmatrix}\begin{pmatrix} 1 & 1 \\ -1 & 1 \end{pmatrix} = \begin{pmatrix} 1 & 0 \\ 0 & 7 \end{pmatrix}$$
3. Torej je $D(U) = 0{,}01\,\mathrm{mm^2}$ in $\sigma_U = 0{,}1\,\mathrm{mm}$. Vzdolž reže je odklon $\sqrt{0{,}07} \approx 0{,}265\,\mathrm{mm}$.
4. Robot A: $\mathbf\Sigma$ je $0{,}04$-kratnik enotske matrike, zato je po zasuku enaka in $\sigma_U = 0{,}2\,\mathrm{mm}$.
5. $U$ je normalna, ker obrnljiva linearna preslikava normalni vektor preslika v normalnega. Pri B je meja $2\sigma_U$, zato je verjetnost $2\Phi(2) - 1 \approx 0{,}954$. Pri A je meja $1\sigma_U$, verjetnost je $2\Phi(1) - 1 \approx 0{,}683$.
6. Odgovor: robot B zadene v $95{,}4\,\%$ primerov, robot A v $68{,}3\,\%$, čeprav imata po oseh enako natančnost. Pri reži, zasukani za $90^\circ$, bi bil B slabši od A, ker bi bil pravokotno nanjo odklon $0{,}265\,\mathrm{mm}$.

### Primer 3 (izpitna raven): prva in druga zahteva

Strežnik beleži čas $X$ prve in čas $Y$ druge zahteve, merjeno v minutah od zagona. Skupna gostota je $f(x, y) = c\,e^{-2y}$ za $0 < x < y$ in $0$ drugod. (a) Določi $c$. (b) Izračunaj robni gostoti in presodi neodvisnost. (c) Izračunaj $\rho(X, Y)$. (d) Kolikšna je verjetnost, da med zahtevama mine več kot minuta?

**Podatki:** $f(x, y) = c\,e^{-2y}$ na območju $0 < x < y$, čas v minutah
**Iščemo:** $c$, $f_X$, $f_Y$, $\rho(X, Y)$, $P(Y - X > 1)$

:::formula
$f_X(x) = \int f(x, y)\,dy$, $\quad \iint f(x, y)\,dx\,dy = 1$

$\int_0^\infty y^m e^{-2y}\,dy = \dfrac{m!}{2^{m+1}}$
:::

:::risba graf
opis: Območje 0 < x < y je neskončen klin med navpično osjo in premico y = x. Pri x = 1 je narisan navpičen poltrak navzgor od točke (1, 1): po njem integriramo za robno gostoto X. Pri y = 2 je narisana vodoravna daljica od 0 do 2: po njej integriramo za robno gostoto Y.
x: 0 .. 3 | 1 | x
y: 0 .. 3 | 1 | y
enako: da
lik: 0; 0 -> 3; 3 -> 0; 3 | modra
f: x | modra debelo
puščica: 1; 1 -> 1; 2,9 | | desno | oranžna debelo
črta: 0; 2 -> 2; 2 | zelena debelo
napis: 1,1; 2,6 | po y | desno
napis: 0,5; 1,8 | po x | sredina
napis: 2,1; 1,6 | y = x | desno
podnapis: Meje integracije na območju 0 < x < y
:::

**Rešitev:**

1. (a) Pri danem $y$ gre $x$ od $0$ do $y$, zato je $\int_0^\infty c\,y\,e^{-2y}\,dy = \frac{c}{4} = 1$ in $c = 4$.
2. (b) Pri danem $x$ gre $y$ od $x$ naprej:
   $$f_X(x) = \int_x^\infty 4e^{-2y}\,dy = 2e^{-2x}, \quad x > 0$$
3. Pri danem $y$ je integrand konstanten na daljici dolžine $y$: $f_Y(y) = 4y\,e^{-2y}$ za $y > 0$.
4. Spremenljivki sta odvisni. Izraz $4e^{-2y}$ je sicer videti kot produkt, a velja samo nad premico $y = x$; pod njo je $f = 0$, robni gostoti pa sta pozitivni.
5. (c) $X$ je eksponentna z $\lambda = 2$, zato je $E(X) = \frac{1}{2}$ in $D(X) = \frac{1}{4}$.
6. $E(Y) = \int_0^\infty 4y^2e^{-2y}\,dy = 1$ in $E(Y^2) = \int_0^\infty 4y^3e^{-2y}\,dy = \frac{3}{2}$, torej $D(Y) = \frac{1}{2}$.
7. Najprej integriramo po $x$: $E(XY) = \int_0^\infty 4y\,e^{-2y} \cdot \frac{y^2}{2}\,dy = \int_0^\infty 2y^3e^{-2y}\,dy = \frac{3}{4}$. Zato je $K(X, Y) = \frac{3}{4} - \frac{1}{2} = \frac{1}{4}$.
8. $\rho = \dfrac{1/4}{\sqrt{1/4 \cdot 1/2}} = \dfrac{1}{\sqrt 2} \approx 0{,}707$.
9. (d) Pogoj je $y > x + 1$:
   $$P(Y - X > 1) = \int_0^\infty 2e^{-2(x + 1)}\,dx = e^{-2} \approx 0{,}135$$
10. Odgovor: $c = 4$, spremenljivki sta odvisni, $\rho \approx 0{,}71$, več kot minuta med zahtevama mine z verjetnostjo $13{,}5\,\%$. Kontrola: $K(X, Y) = D(X)$, kar pričakujemo, če je drugi čas vsota prvega in neodvisnega razmika.

### Primer 4 – zdaj ti: signal in šum

Signal $X$ (napetost) ima $E(X) = 0$ in $D(X) = 9\,\mathrm{V^2}$. Prišteje se mu šum $N$, neodvisen od signala, z $E(N) = 0$ in $D(N) = 3\,\mathrm{V^2}$. Izmerimo $Y = X + N$. Poišči najboljšo linearno napoved signala iz meritve in njeno napako.

**Podatki:** $E(X) = E(N) = 0$, $D(X) = 9\,\mathrm{V^2}$, $D(N) = 3\,\mathrm{V^2}$, $K(X, N) = 0$, $Y = X + N$
**Iščemo:** $\rho(X, Y)$, faktor $a$ v napovedi $aY$, povprečno kvadratno napako

:::formula
$a = \dfrac{K(X, Y)}{D(Y)}$, napaka $D(X)(1 - \rho^2)$ (tokrat napovedujemo $X$ iz $Y$)
:::

**Rešitev:**

1. $K(X, Y) = K(X, X) + K(X, N) = 9\,\mathrm{V^2}$, ker je kovarianca linearna v vsaki spremenljivki.
2. Zaradi neodvisnosti je $D(Y) = 9 + 3 = 12\,\mathrm{V^2}$.
3. Naprej sam: izračunaj $\rho$, faktor $a$ in napako.

:::premisli
Signal $X$ ima disperzijo $9\,\mathrm{V^2}$, neodvisni šum $N$ disperzijo $3\,\mathrm{V^2}$, oba imata povprečje $0$. Izmerimo $Y = X + N$. Ali je $Y$ sam najboljša linearna ocena signala?
---
Ne. Faktor je $a = 9/12 = 0{,}75$, najboljša linearna ocena je $0{,}75\,Y$. Korelacijski koeficient je $9/\sqrt{9 \cdot 12} \approx 0{,}866$, napaka $9 \cdot (1 - 0{,}75) = 2{,}25\,\mathrm{V^2}$. Če bi vzeli kar $Y$, bi bila napaka enaka disperziji šuma, $3\,\mathrm{V^2}$. Velike izmerjene vrednosti so deloma posledica šuma, zato jih nekoliko zmanjšamo.
:::

## Pogoste napake

- **Skupna porazdelitev kot produkt robnih.** Kdor zapiše $0{,}1 \cdot 0{,}1 = 0{,}01$ za hkratni izpad, je predpostavil neodvisnost. Pri skupnem napajanju je verjetnost $0{,}08$. Produkt smeš uporabiti šele, ko neodvisnost poznaš ali utemeljiš.
- **Pozabljeno območje.** $f(x, y) = 4e^{-2y}$ za $0 < x < y$ ni oblike $g(x)h(y)$ na vsej ravnini. Območje sodi k formuli; najprej ga nariši.
- **Napačne meje.** Pri $f_X$ integriramo po $y$, meje pa so lahko odvisne od $x$. Če v rezultatu za $f_X(x)$ ostane $y$, je napačna meja ali spremenljivka integracije.
- **Iz $\rho = 0$ v neodvisnost.** Sklep velja za dvorazsežno normalen vektor. Pri drobcu na rezini je $\rho = 0$, koordinati pa sta odvisni.
- **Velika kovarianca kot močna povezanost.** Če pri eni od količin metre zamenjaš z milimetri, se kovarianca poveča tisočkrat, povezanost pa ostane enaka. Primerjaj $\rho$.

## Povzetek

- **Skupna porazdelitev** vektorja določa robni porazdelitvi; obratno v splošnem ne velja.
- **Robna gostota** je integral skupne po drugi spremenljivki:

$$f_X(x) = \int_{-\infty}^{\infty} f(x, y)\,dy$$

- **Pogojna gostota** je prerez, deljen z robno gostoto:

$$f_{Y\mid X}(y \mid x) = \frac{f(x, y)}{f_X(x)}$$

- **Neodvisnost** pomeni, da je skupna gostota produkt robnih na vsej ravnini.
- **Kovariančna matrika** se pri linearni preslikavi spremeni v

$$\mathbf\Sigma_Y = \mathbf A\,\mathbf\Sigma\,\mathbf A^{\mathsf T}$$

- **Korelacijski koeficient** meri linearno napovedljivost; najmanjša povprečna kvadratna napaka je $D(Y)(1 - \rho^2)$.
- **Nekoreliranost** iz neodvisnosti sledi (če disperziji obstajata), obrat pa v splošnem ne velja.
- Pri **dvorazsežno normalnem** vektorju sta $\rho = 0$ in neodvisnost enakovredna.

## Za izpit

Znati moraš povedati:

- definicije slučajnega vektorja, skupne, robne in pogojne porazdelitve (diskretno in zvezno);
- definicijo neodvisnosti ter izrek o razcepu z dokazom in vlogo območja;
- definicijo kovariančne matrike in izpeljavo $\mathbf A\mathbf\Sigma\mathbf A^{\mathsf T}$;
- izrek o najboljši linearni napovedi z dokazom in posledico $|\rho| \le 1$;
- gostoto dvorazsežne normalne porazdelitve in dokaz, da iz $\rho = 0$ sledi neodvisnost;
- protiprimer: nekorelirani, a odvisni spremenljivki.

### Naloga 1

Opravili na procesorju porabita deleža časa $X$ in $Y$, preostanek je prost. Skupna gostota je $f(x, y) = c\,xy$ za $x > 0$, $y > 0$, $x + y < 1$ in $0$ drugod. (a) Določi $c$ in robni gostoti. Ali sta $X$ in $Y$ neodvisni? (b) Izračunaj $\rho(X, Y)$. (c) Poišči gostoto skupne obremenitve $S = X + Y$ in $P(S > 0{,}9)$. (d) Z rezultatom iz (c) preveri kovarianco.

**Rešitev:**

1. (a) $\int_0^{1-x} xy\,dy = \frac{x(1-x)^2}{2}$ in $\int_0^1 \frac{x(1-x)^2}{2}\,dx = \frac{1}{24}$, zato je $c = 24$.
2. Robna gostota je $f_X(x) = 12x(1-x)^2$ za $0 < x < 1$. Zaradi simetrije je $f_Y(y) = 12y(1-y)^2$.
3. Območje je trikotnik s poševno stranico: v točkah z $x + y > 1$ znotraj enotskega kvadrata je $f = 0$, produkt robnih pa pozitiven. Spremenljivki sta odvisni.
4. (b) $E(X) = \int_0^1 12x^2(1-x)^2\,dx = \frac{2}{5}$ in $E(X^2) = \int_0^1 12x^3(1-x)^2\,dx = \frac{1}{5}$. Zato je $D(X) = \frac{1}{5} - \frac{4}{25} = \frac{1}{25}$, enako za $Y$.
5. $E(XY) = \iint 24x^2y^2\,dx\,dy = \int_0^1 8x^2(1-x)^3\,dx = \frac{2}{15}$.
6. $K(X, Y) = \frac{2}{15} - \frac{4}{25} = -\frac{2}{75}$ in $\rho = -\frac{2}{75} \cdot 25 = -\frac{2}{3}$. Negativna je pričakovano: če eno opravilo vzame več, ostane drugemu manj.
7. (c) Naj bo $0 < s < 1$. Pri danem $x$ gre $y$ od $0$ do $s - x$, integral po $y$ je $12x(s - x)^2$. Zato je
   $$P(S \le s) = \int_0^s 12x(s - x)^2\,dx = s^4$$
   Gostota je $f_S(s) = 4s^3$ na $(0, 1)$. $P(S > 0{,}9) = 1 - 0{,}9^4 \approx 0{,}344$.
8. (d) $E(S) = \int_0^1 4s^4\,ds = \frac{4}{5}$, $E(S^2) = \int_0^1 4s^5\,ds = \frac{2}{3}$, torej $D(S) = \frac{2}{3} - \frac{16}{25} = \frac{2}{75}$. Po izreku o disperziji vsote je $D(S) = \frac{2}{25} - \frac{4}{75} = \frac{2}{75}$. Ujema se.
9. Odgovor: $c = 24$, $\rho = -\frac{2}{3}$, obremenitev preseže $90\,\%$ z verjetnostjo približno $0{,}34$.

### Naloga 2

a) Natančno navedi in dokaži izrek o razcepu skupne gostote. b) Vektor ima gostoto $f(x, y) = 8xy$ za $0 < x < y < 1$. Študent trdi: »$8xy$ je produkt $8x$ in $y$, zato sta spremenljivki neodvisni.« Presodi. c) Utemelji, ali drži: »Če sta $X$ in $Y$ normalni in nekorelirani, sta neodvisni.«

**Rešitev:**

1. a) Izrek: če obstajata $g, h \ge 0$, da je $f(x, y) = g(x)h(y)$ za vse $(x, y) \in \mathbb{R}^2$ (do množice s ploščino $0$), sta $X$ in $Y$ neodvisni.
2. Dokaz: $c_1 = \int g$, $c_2 = \int h$. Iz $\iint f = 1$ sledi $c_1c_2 = 1$. Robni gostoti sta $f_X = c_2g$, $f_Y = c_1h$, zato je $f_Xf_Y = c_1c_2\,gh = f$. Integracija po $(-\infty, x] \times (-\infty, y]$ da $F(x, y) = F_X(x)F_Y(y)$.
3. b) Trditev je napačna, ker razcep ne velja na vsej ravnini. Robni gostoti sta $f_X(x) = \int_x^1 8xy\,dy = 4x(1 - x^2)$ in $f_Y(y) = \int_0^y 8xy\,dx = 4y^3$ na $(0, 1)$. V okolici točke $(0{,}8; 0{,}5)$ je $f = 0$, produkt $f_Xf_Y$ pa pozitiven. Spremenljivki sta odvisni.
4. c) Ne drži. Naj bo $X \sim N(0, 1)$ in $S$ neodvisen predznak, $P(S = 1) = P(S = -1) = \frac{1}{2}$. Za $Y = SX$ je zaradi simetrije $P(Y \le y) = \frac{1}{2}P(X \le y) + \frac{1}{2}P(-X \le y) = \Phi(y)$, torej je $Y \sim N(0, 1)$.
5. Kovarianca: $E(XY) = E(SX^2) = E(S)E(X^2) = 0$, torej $\rho = 0$.
6. Odvisnost: $P(|X| \le 1, |Y| > 1) = 0$, ker je $|Y| = |X|$, produkt verjetnosti pa ni $0$. Izrek zahteva, da je dvorazsežno normalen vektor. Tu ni: $X + Y$ je $0$ z verjetnostjo $\frac{1}{2}$, kar pri skupni gostoti ne bi bilo mogoče.

### Naloga 3

a) Izpelji kovariančno matriko vektorja $\mathbf A\mathbf X + \mathbf b$ in dokaži, da je vsaka kovariančna matrika pozitivno semidefinitna. b) Kateri od matrik sta lahko kovariančni?

$$\mathbf\Sigma_1 = \begin{pmatrix} 4 & -3 \\ -3 & 9 \end{pmatrix}, \quad \mathbf\Sigma_2 = \begin{pmatrix} 4 & 7 \\ 7 & 9 \end{pmatrix}$$

c) Za vektor z matriko $\mathbf\Sigma_1$ poišči število $a$, pri katerem je $W = Y - aX$ nekoreliran z $X$, in izračunaj $D(W)$. Kdaj sta $W$ in $X$ tudi neodvisna?

**Rešitev:**

1. a) Naj bo $\mathbf U = \mathbf X - E(\mathbf X)$. Odmik vektorja $\mathbf A\mathbf X + \mathbf b$ je $\mathbf A\mathbf U$. Po linearnosti je $E(\mathbf A\mathbf U\mathbf U^{\mathsf T}\mathbf A^{\mathsf T}) = \mathbf A\,E(\mathbf U\mathbf U^{\mathsf T})\,\mathbf A^{\mathsf T} = \mathbf A\mathbf\Sigma\mathbf A^{\mathsf T}$.
2. Za $\mathbf A = \mathbf a^{\mathsf T}$ je rezultat število $D(\mathbf a^{\mathsf T}\mathbf X) = \mathbf a^{\mathsf T}\mathbf\Sigma\mathbf a$. Disperzija ni negativna, zato je $\mathbf\Sigma$ pozitivno semidefinitna.
3. b) Determinanta $\mathbf\Sigma_1$ je $4 \cdot 9 - 9 = 27 > 0$, tudi diagonala je pozitivna. Matrika je pozitivno definitna in je lahko kovariančna; $\rho = -3/\sqrt{4 \cdot 9} = -\frac{1}{2}$.
4. Pri $\mathbf\Sigma_2$ je determinanta $36 - 49 = -13 < 0$. Dobili bi $\rho = \frac{7}{6} > 1$, zato ne more biti kovariančna. Isto pokaže disperzija: za $\mathbf a = (-3, 2)^{\mathsf T}$ bi bila $36 - 84 + 36 = -12$.
5. c) $K(W, X) = K(X, Y) - aD(X) = -3 - 4a = 0$, zato je $a = -\frac{3}{4}$. To je koeficient najboljše linearne napovedi.
6. $D(W) = D(Y)(1 - \rho^2) = 9 \cdot \frac{3}{4} = 6{,}75$.
7. Neodvisnost iz nekoreliranosti sledi, če je $(X, Y)$ dvorazsežno normalen: tedaj je tak tudi $(X, W)$, ker je preslikava obrnljiva.

## Drugače: Z analogijo

**Predmet in senci.** Predmet osvetlimo od spredaj in od strani. Na dveh stenah dobimo dve senci. Iz predmeta senci določimo, iz senc predmeta ne: valj in kocka lahko na obe steni vržeta enak kvadrat. Skupna porazdelitev je predmet, robni sta senci. Inženir, ki v poročilu prebere le odklona po oseh, je videl senci.

**Pogojna porazdelitev** je rezina predmeta. Pri neodvisnih spremenljivkah imajo vse rezine po deljenju z njihovo velikostjo enako obliko. Pri odvisnih se oblika od rezine do rezine spreminja.

Kje analogija odpove: senca pove le, ali je na žarku kaj snovi. Robna porazdelitev pa vso verjetnost vzdolž žarka sešteje, podobno kot rentgenska slika.

## Drugače: Uporaba v stroki

**Elektrotehnika.** Motnji na dveh sosednjih vodnikih istega kabla sta pogosto močno korelirani. Diferencialni ojačevalnik meri razliko napetosti: iz $D(X - Y) = D(X) + D(Y) - 2K(X, Y)$ vidimo, da od motnje ostane malo, če sta disperziji skoraj enaki in je $\rho$ blizu $1$.

**Avtomatika in robotika.** Pri združevanju meritev s Kalmanovim filtrom ima negotovost lege obliko kovariančne matrike. V linearnem modelu se ob vsakem premiku preračuna z $\mathbf A\mathbf\Sigma\mathbf A^{\mathsf T}$ in prišteje se ji negotovost premika.

**Računalništvo.** Analiza glavnih komponent poišče lastne vektorje kovariančne matrike. V teh smereh so koordinate nekorelirane, kot sta bili $U$ in $V$ v Primeru 2. Naivni Bayesov klasifikator predpostavi neodvisnost značilk pri danem razredu; račun je zato hiter, predpostavka pa pogosto le približek.

**Simulacije.** Potrebuješ vektor s kovariančno matriko $\mathbf\Sigma$? Generiraj neodvisne standardne normalne $\mathbf Z$, razcepi $\mathbf\Sigma = \mathbf L\mathbf L^{\mathsf T}$ (Cholesky) in vzemi $\mathbf L\mathbf Z$. Njegova kovariančna matrika je $\mathbf L\mathbf I\mathbf L^{\mathsf T} = \mathbf\Sigma$.

## Drugače: Bolj natančno

**Od porazdelitvene funkcije do verjetnosti pravokotnika.** Za $a < b$ in $c < d$ je $P(a < X \le b,\ c < Y \le d)$ enako

$$F(b, d) - F(a, d) - F(b, c) + F(a, c).$$

Pri zadnjem členu je plus, ker smo ga odšteli dvakrat. Kjer je gostota zvezna in mešani odvod obstaja, je $f = \frac{\partial^2F}{\partial x\,\partial y}$.

**Zvezni komponenti, a brez skupne gostote.** Če je $X$ enakomerna na $[0, 1]$ in $Y = X$, sta obe komponenti zvezni. Vektor pa z verjetnostjo $1$ leži na diagonali, ki ima ploščino $0$. Skupna gostota zato ne obstaja.

**Pogojna pričakovana vrednost.** Povprečje pogojne porazdelitve $E(Y \mid X = x)$ je funkcija $x$. Če $E(Y)$ obstaja, velja $E(Y) = E\big(E(Y \mid X)\big)$. Med **vsemi** funkcijami, ne le linearnimi, ima ta napoved najmanjšo povprečno kvadratno napako (če je $E(Y^2) < \infty$). Pri dvorazsežno normalnem vektorju je linearna:

$$E(Y \mid X = x) = \mu_Y + \rho\,\frac{\sigma_Y}{\sigma_X}(x - \mu_X)$$

**Koliko verjetnosti je v elipsi.** Pri dvorazsežno normalnem vektorju je $P(q \le c^2) = 1 - e^{-c^2/2}$, neodvisno od $\rho$. Za elipso na sliki ($c = 2$) dobimo $1 - e^{-2} \approx 0{,}865$, manj kot $0{,}954$, ki ga za odmik do $2\sigma$ poznamo iz ene razsežnosti.

## Preveri se

? Vektor $(X, Y)$ ima na trikotniku s slike konstantno gostoto, drugod je gostota $0$. Kolikšna je verjetnost $P(X < 1)$? Vpiši kot decimalno število.
:::risba graf
opis: Pravokotni trikotnik z oglišči (0; 0), (2; 0) in (2; 1). Pri x = 1 je narisana navpična črtkana črta, ki trikotnik seka do višine 0,5.
x: 0 .. 2,4 | 1 | x
y: 0 .. 1,4 | 0,5 | y
enako: da
lik: 0; 0 -> 2; 0 -> 2; 1 | modra
črta: 1; 0 -> 1; 0,5 | oranžna črtkano debelo
točka: 2; 1 | (2; 1) | nad
:::
= 0,25
~ 0,5 | Razpolovil si širino, ne ploščine. Trikotnik je levo ožji, zato je tam manj verjetnosti.
~ 0,75 | To je verjetnost $P(X > 1)$, desni del trikotnika.
> Ploščina celega trikotnika je $1$, zato je gostota $1$. Levi del je trikotnik s ploščino $\frac{1 \cdot 0{,}5}{2} = 0{,}25$.

? Merilnik v omrežju šteje izgubljene pakete $X$ in ponovne povezave $Y$ v eni minuti; vsaka od količin je $0$, $1$ ali $2$. Kaj pomeni, da sta $X$ in $Y$ neodvisni?
- V eni celici tabele, $(0, 0)$, je verjetnost enaka produktu robnih.
~ Ena celica pri tabeli $3 \times 3$ ne zadošča. Druge celice lahko od produkta odstopajo, vsote vrstic in stolpcev pa se še vedno ujemajo.
- Robni porazdelitvi $X$ in $Y$ sta enaki.
~ Enaka porazdelitev ne pove nič o povezanosti. Strežnika na skupnem napajanju imata enaki robni porazdelitvi in sta odvisna.
+ V vsaki celici tabele je verjetnost enaka produktu vsot njene vrstice in stolpca.
- Kovarianca $K(X, Y)$ je $0$.
~ To je posledica neodvisnosti, ne njen pomen. Kovarianca je lahko $0$ tudi pri odvisnih spremenljivkah.
> Definicija zahteva produkt za vse pare vrednosti. Tedaj ima vsaka vrstica po deljenju z vsoto isto pogojno porazdelitev.

? Kovariančna matrika vektorja $(X, Y)$ ima disperziji $D(X) = 4$, $D(Y) = 9$ in kovarianco $K(X, Y) = 3$. Kolikšna je disperzija $D(2X - Y)$?
= 13
~ 37 | Predznak mešanega člena: $2 \cdot 2 \cdot (-1) \cdot 3 = -12$, ne $+12$.
~ 25 | Izpustil si kovarianco. Samo vsoto $4 \cdot 4 + 9$ dobiš pri nekoreliranih spremenljivkah.
~ 19 | V mešanem členu manjka faktor 2: $2ab\,K$ in ne $ab\,K$.
> $\mathbf a = (2, -1)^{\mathsf T}$: $4 \cdot 4 + 9 - 2 \cdot 2 \cdot 3 = 13$.

? V vektorju (dolžina, temperatura) dolžino namesto v metrih zapišemo v milimetrih. Kaj se zgodi s kovarianco in korelacijskim koeficientom?
- Obe količini se povečata tisočkrat.
~ Korelacijski koeficient kovarianco deli s $\sigma_X\sigma_Y$. Tudi $\sigma_X$ je tisočkrat večji, zato se faktor pokrajša.
+ Kovarianca se poveča tisočkrat, korelacijski koeficient ostane enak.
- Kovarianca se poveča milijonkrat, korelacijski koeficient ostane enak.
~ Milijonkrat se poveča disperzija dolžine, ker faktor nastopi v kvadratu. V kovarianci je dolžina le v enem faktorju.
- Nič se ne spremeni, saj gre za iste meritve.
~ Meritve so iste, kovarianca pa ima enoto (prej m·K, zdaj mm·K), zato se njena številska vrednost spremeni.
> $K(1000X, Y) = 1000\,K(X, Y)$ in $\sigma(1000X) = 1000\,\sigma(X)$.

? $X$ in $N$ sta neodvisni z enako pozitivno disperzijo. Razvrsti spremenljivke $Y$ od najmanjšega do največjega korelacijskega koeficienta $\rho(X, Y)$.
1. $Y = -2X + 3$
2. $Y = -X + N$
3. $Y = N$
4. $Y = X + N$
5. $Y = 100X$
> Koeficienti so $-1$; $-0{,}71$; $0$; $0{,}71$; $1$. Velikost $\rho$ ne pove, kako strma je premica, temveč kako natančno $Y$ sledi premici.

<<RACUN
vrednost: 0.08/0.10 | 0.8
integral: 1/pi | y | -sqrt(1-x^2) | sqrt(1-x^2) | 2*sqrt(1-x^2)/pi
integral: 2*sqrt(1-x^2)/pi | x | -1 | 1 | 1
enako: d*(a-k/d)^2+s-k^2/d | s-2*a*k+a^2*d
vrednost: 0.405/0.41 | 0.988
vrednost: 0.09+2*0.405-0.5*1 | 0.4
vrednost: 0.18+4*0.41-1 | 0.82
vrednost: 0.4/sqrt(0.25*0.82) | 0.883
vrednost: (0.04+0.04-2*0.03)/2 | 0.01
vrednost: sqrt((0.04+0.04+2*0.03)/2) | 0.265
integral: 4*exp(-2*y) | x | 0 | y | 4*y*exp(-2*y)
integral: 4*y*exp(-2*y) | y | 0 | oo | 1
integral: 4*y^2*exp(-2*y) | y | 0 | oo | 1
integral: 4*y^3*exp(-2*y) | y | 0 | oo | 3/2
integral: 2*y^3*exp(-2*y) | y | 0 | oo | 3/4
vrednost: 0.25/sqrt(0.25*0.5) | 0.707
integral: 2*exp(-2*(x+1)) | x | 0 | oo | exp(-2)
vrednost: 9/sqrt(9*12) | 0.866
vrednost: 9*(1-0.75) | 2.25
integral: 24*x*y | y | 0 | 1-x | 12*x*(1-x)^2
integral: 12*x*(1-x)^2 | x | 0 | 1 | 1
integral: 12*x^2*(1-x)^2 | x | 0 | 1 | 2/5
integral: 12*x^3*(1-x)^2 | x | 0 | 1 | 1/5
integral: 24*x^2*y^2 | y | 0 | 1-x | 8*x^2*(1-x)^3
integral: 8*x^2*(1-x)^3 | x | 0 | 1 | 2/15
enako: 2/15-4/25 | -2/75
integral: 12*x*(s-x)^2 | x | 0 | s | s^4
enako: 2/3-16/25 | 2/25-4/75
vrednost: 1-0.9^4 | 0.344
integral: 8*x*y | y | x | 1 | 4*x*(1-x^2)
integral: 8*x*y | x | 0 | y | 4*y^3
vrednost: 9*4-2*3*2*7+4*9 | -12
vrednost: 9*(1-0.25) | 6.75
vrednost: 1-exp(-2) | 0.865
vrednost: 4*4+9-2*2*3 | 13
>>

:::simboli
X, Y | slučajni spremenljivki, komponenti vektorja | | | pomen in enoto pove posamezen primer
x, y | vrednosti spremenljivk $X$ in $Y$ | |
F | skupna porazdelitvena funkcija | F(x, y) = P(X \le x, Y \le y) | –
P | verjetnost | | –
A | matrika linearne preslikave | | | v verjetnosti $P((X, Y) \in A)$ je $A$ območje v ravnini
T | oznaka za transponiranje | | | vrstice postanejo stolpci
p_{ij} | skupna verjetnost v tabeli | p_{ij} = P(X = x_i, Y = y_j) | –
x_i | možna vrednost spremenljivke $X$ | |
y_j | možna vrednost spremenljivke $Y$ | |
i, j | zaporedna številka vrstice, stolpca | | –
f | skupna gostota verjetnosti | |
f_X, f_Y | robni gostoti | f_X(x) = \int f(x, y)\,dy |
f_{Y\mid X} | pogojna gostota spremenljivke $Y$ pri znanem $X$ | f_{Y\mid X}(y \mid x) = \frac{f(x, y)}{f_X(x)} |
g | funkcija dveh spremenljivk | |
E | pričakovana vrednost | | | enota spremenljivke
D | disperzija | D(X) = E(X^2) - (E(X))^2 | | kvadrat enote spremenljivke
K | kovarianca | K(X, Y) = E(XY) - E(X)E(Y) | | produkt enot obeh spremenljivk
\Sigma | kovariančna matrika | \Sigma_{ij} = K(X_i, X_j) |
\Sigma_Y | kovariančna matrika preslikanega vektorja | \Sigma_Y = \mathbf A\,\Sigma\,\mathbf A^{\mathsf T} |
\Sigma_{UV} | kovariančna matrika odmikov $U$ in $V$ | | mm^2
\Sigma_1, \Sigma_2 | matriki iz Naloge 3 | |
a | faktor pri linearni napovedi | a = \frac{K(X, Y)}{D(X)} |
b | začetna vrednost pri linearni napovedi | b = E(Y) - a\,E(X) | | v razdelku »Bolj natančno« meja intervala
W | napaka linearne napovedi | W = Y - aX - b |
\rho | korelacijski koeficient | \rho = \frac{K(X, Y)}{\sigma_X\sigma_Y} | – | med $-1$ in $1$
\sigma_X, \sigma_Y | standardna odklona komponent | \sigma_X = \sqrt{D(X)} | | enota spremenljivke
\mu_X, \mu_Y | pričakovani vrednosti komponent | \mu_X = E(X) | | enota spremenljivke
u, v | standardizirani vrednosti | u = \frac{x - \mu_X}{\sigma_X} | –
q | eksponent normalne gostote | q = \frac{u^2 - 2\rho uv + v^2}{1 - \rho^2} | – | konstanten na elipsi
e | osnova naravnega logaritma | | –
\pi | razmerje med obsegom in premerom kroga | | –
U | odmik pravokotno na režo | U = \frac{X - Y}{\sqrt 2} | mm
V | odmik vzdolž reže | V = \frac{X + Y}{\sqrt 2} | mm
c | konstanta v gostoti | | | v razdelku »Bolj natančno« meja intervala
d | zgornja meja intervala za $Y$ | |
m | potenca v integralu | | –
s | vrednost skupne obremenitve | | –
S | skupna obremenitev | S = X + Y | –
:::
