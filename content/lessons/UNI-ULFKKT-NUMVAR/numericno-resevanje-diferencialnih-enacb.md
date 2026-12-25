---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Izpitna naloga: *V bazenu čistilne naprave je na začetku $10\,\mathrm{mg/L}$ amonija. Bakterije ga razgrajujejo po enačbi*

$$c' = -\frac{6c}{2 + c}$$

*kjer je $c$ koncentracija v miligramih na liter in $t$ čas v urah. Kolikšna je koncentracija po dveh urah? Napaka naj bo manjša od $0{,}01\,\mathrm{mg/L}$.*

Enačba pove, da pri veliki koncentraciji bakterije delajo skoraj s polno hitrostjo, pri majhni pa jim zmanjkuje hrane. Spremenljivki lahko ločiš, a po integriranju dobiš

$$c + 2\ln c = 10 + 2\ln 10 - 6t$$

in $c$ ostane ujet hkrati v logaritmu in zunaj njega. Predpisa $c(t)$ z osnovnimi funkcijami ni. Če pritok odplake niha po izmerjenih podatkih, odpove že integriranje.

Kljub temu veš nekaj zelo uporabnega: v vsakem trenutku znaš izračunati, **kako hitro** se koncentracija spreminja. Iz same hitrosti bomo korak za korakom zgradili rešitev, na koncu pa nalogo rešili in dokazali, da je natančnost dosežena.

## Razlaga

**1. Začetni problem.** Iščemo funkcijo $y(t)$, za katero poznamo predpis za odvod in eno vrednost:

$$y' = f(t, y), \qquad y(t_0) = y_0$$

Število $f(t, y)$ je naklon rešitve, ki gre skozi točko $(t;\ y)$. Desna stran torej vsaki točki ravnine pripiše smer, začetni pogoj pa izbere, po kateri krivulji gremo.

**Izrek (obstoj in enoličnost).** Naj bo $f$ zvezna na pasu $t_0 \le t \le T$, $y \in \mathbb{R}$, in naj obstaja konstanta $L$, da velja **Lipschitzev pogoj**

$$|f(t, y) - f(t, z)| \le L\,|y - z|$$

za vse $t$ iz intervala in vse $y, z$. Tedaj ima začetni problem na $[t_0;\ T]$ natanko eno rešitev.

Pogoj omeji, kako hitro se naklon spreminja z $y$. Če je $f$ odvedljiva po $y$ in je $\left|\frac{\partial f}{\partial y}\right| \le L$, je izpolnjen.

*Preizkus:* koliko je $L$ pri $f(t, y) = -0{,}5y$? $0{,}5$.

**2. Eulerjeva metoda: sledi tangenti.** V hali se po razlitju topila koncentracija hlapov zaradi prezračevanja zmanjšuje po enačbi $y' = -0{,}5y$, začetna vrednost je $8\,\mathrm{mg/m^3}$, čas teče v urah. Na začetku je naklon $-0{,}5 \cdot 8 = -4$. Če bi ostal enak eno uro, bi koncentracija padla na $8 - 4 = 4$. Tam izmerimo nov naklon, $-2$, in nadaljujemo do $4 - 2 = 2$.

Izberemo **korak** $h$, čase $t_n = t_0 + nh$ in približke $y_n \approx y(t_n)$. Predpis je

$$y_{n+1} = y_n + h\,f(t_n, y_n)$$

Prava rešitev je $y(t) = 8e^{-0{,}5t}$ in po dveh urah znaša $2{,}943$. Euler s korakom $1$ je dal $2$. Lomljena črta je prenizko, ker naklon med korakom ne ostane enak: hlapi se redčijo vse počasneje, mi pa smo celo uro padali z začetno hitrostjo.

:::risba graf
opis: Padajoča krivulja 8e na −0,5t in Eulerjeva lomljena črta s štirimi koraki dolžine {h} iz točke (0; 8). Črta leži pod krivuljo. V aplikaciji drsnik spreminja korak h.
x: 0 .. 4,5 | 1 | t [h]
y: 0 .. 9 | 1 | y
drsnik: h | 0,2 .. 1 | 0,1 | 1 | dolžina koraka h
f: 8*exp(-0,5*x) | modra
črta: 0; 8 -> h; 8*(1-0,5*h) -> 2*h; 8*(1-0,5*h)^2 -> 3*h; 8*(1-0,5*h)^3 -> 4*h; 8*(1-0,5*h)^4 | oranžna debelo
točka: h; 8*(1-0,5*h) | y_1 | pod levo | polno
točka: 2*h; 8*(1-0,5*h)^2 | y_2 | pod levo | polno
podnapis: Polna krivulja je prava rešitev, lomljena črta so štirje Eulerjevi koraki, h = {h}
:::

*Preizkus:* koliko je $y_3$ pri $h = 1$? $2 + 1 \cdot (-1) = 1$.

**3. Kako velika je napaka.** Ločimo dve napaki. **Lokalna** nastane v enem koraku, če začnemo na pravi rešitvi. **Globalna** je razlika $e_n = |y_n - y(t_n)|$ po vseh korakih. Lokalno napako preberemo iz Taylorjeve formule:

$$\begin{aligned} y(t_{n+1}) = {} & y(t_n) + h\,f(t_n, y(t_n)) \\ & + \frac{h^2}{2}y''(\xi_n) \end{aligned}$$

Prva dva člena sta Eulerjev korak, zato je lokalna napaka reda $h^2$. Do končnega časa naredimo približno $\frac{T - t_0}{h}$ korakov in ena potenca $h$ se izgubi.

**Izrek (konvergenca Eulerjeve metode).** Naj $f$ izpolnjuje Lipschitzev pogoj s konstanto $L > 0$, naj bo rešitev $y$ dvakrat zvezno odvedljiva in $|y''| \le M$ na $[t_0;\ T]$. Če je $y_0$ točen, za vse $t_n \le T$ velja

$$e_n \le \frac{hM}{2L}\bigl(e^{L(t_n - t_0)} - 1\bigr)$$

**Dokaz.** Eulerjev predpis odštejemo od Taylorjeve formule in uporabimo Lipschitzev pogoj:

$$e_{n+1} \le (1 + hL)\,e_n + \frac{h^2M}{2}$$

Stara napaka se torej pomnoži z $1 + hL$, prišteje pa se nova lokalna. Ker je $e_0 = 0$, po $n$ korakih dobimo geometrijsko vsoto

$$e_n \le \frac{h^2M}{2} \cdot \frac{(1 + hL)^n - 1}{hL}$$

Upoštevamo še $1 + hL \le e^{hL}$ in $nh = t_n - t_0$. $\blacksquare$

**Definicija.** Metoda ima **red** $p$, če je $p$ največje število, za katero je pri vsaki dovolj gladki $f$ globalna napaka pri kratkih korakih največ $Ch^p$; $C$ ni odvisen od $h$. Eulerjeva metoda ima red $1$.

:::premisli
Eulerjeva napaka pri $h = 0{,}1$ je približno $0{,}08$. Koliko korakov več potrebuješ za eno dodatno pravilno decimalko in zakaj je to slaba novica?
---
Napaka je sorazmerna s $h$, zato mora biti korak desetkrat krajši, korakov pa desetkrat več. Za šest decimalk bi jih potreboval milijone, z njimi pa bi rasla tudi vsota zaokrožitvenih napak.
:::

**4. Boljši naklon: Heunova metoda.** Eulerjev korak uporabi samo naklon na začetku. Na koncu koraka je naklon drugačen, zato vzemimo povprečje obeh. Prave vrednosti na koncu ne poznamo, zato jo napovemo z Eulerjem:

$$k_1 = f(t_n, y_n)$$

$$k_2 = f(t_n + h,\ y_n + hk_1)$$

$$y_{n+1} = y_n + \frac{h}{2}(k_1 + k_2)$$

Pri hlapih s $h = 1$ je $k_1 = -4$, napoved $4$, $k_2 = -2$, povprečje $-3$ in $y_1 = 5$. Prava vrednost je $4{,}852$; Euler je dal $4$. Heunova metoda ustreza trapeznemu pravilu za integral, njen red je $2$.

*Preizkus:* koliko je $y_2$? $k_1 = -2{,}5$, napoved $2{,}5$, $k_2 = -1{,}25$, zato $y_2 = 5 - 1{,}875 = 3{,}125$.

**5. Zakaj ravno povprečje.** Vzemimo splošni predpis z dvema naklonoma: $k_1 = f(t_n, y_n)$, $k_2 = f(t_n + ah,\ y_n + ahk_1)$ in $y_{n+1} = y_n + h(b_1k_1 + b_2k_2)$.

**Izpeljava.** Naj bo $f$ dvakrat zvezno odvedljiva, korak pa začnimo na pravi rešitvi, $y_n = y(t_n)$. Vrednosti v tej točki pišemo brez argumentov. Odvod rešitve po verižnem pravilu je $y'' = f_t + f_yf$, kjer sta $f_t$ in $f_y$ parcialna odvoda. Zato je prava rešitev

$$\begin{aligned} y(t_{n+1}) = {} & y + hf + \frac{h^2}{2}(f_t + f_yf) \\ & + O(h^3) \end{aligned}$$

Razvijemo še $k_2 = f + ah(f_t + f_yf) + O(h^2)$ in vstavimo:

$$\begin{aligned} y_{n+1} = {} & y + h(b_1 + b_2)f \\ & + h^2ab_2(f_t + f_yf) + O(h^3) \end{aligned}$$

Izraza se za vse take $f$ ujemata do vključno člena s $h^2$ natanko tedaj, ko je

$$b_1 + b_2 = 1, \qquad ab_2 = \frac{1}{2}$$

Heunova metoda je izbira $a = 1$, $b_1 = b_2 = \frac{1}{2}$. Pri $a = \frac{1}{2}$, $b_1 = 0$ in $b_2 = 1$ dobimo **metodo srednje točke**, ki uporabi naklon na sredini koraka. Obe spadata med metode **Runge-Kutta**: naklon izračunajo v več točkah znotraj koraka in ga uteženo povprečijo.

*Preizkus:* ali ima predpis z $b_1 = b_2 = \frac{1}{2}$ in $a = \frac{1}{2}$ red $2$? Ne, ker je $ab_2 = \frac{1}{4}$.

**6. Klasična metoda Runge-Kutta reda 4 (RK4).** Štirje nakloni: na začetku, dvakrat na sredini in na koncu.

$$k_1 = f(t_n, y_n)$$

$$k_2 = f\bigl(t_n + \tfrac{h}{2},\ y_n + \tfrac{h}{2}k_1\bigr)$$

$$k_3 = f\bigl(t_n + \tfrac{h}{2},\ y_n + \tfrac{h}{2}k_2\bigr)$$

$$k_4 = f(t_n + h,\ y_n + hk_3)$$

$$y_{n+1} = y_n + \frac{h}{6}(k_1 + 2k_2 + 2k_3 + k_4)$$

Uteži $1, 2, 2, 1$ niso naključne. Če je $f$ odvisna samo od $t$, sta srednja naklona enaka in dobimo Simpsonovo pravilo z utežmi $1, 4, 1$. Pri hlapih s $h = 1$ so nakloni $-4$; $-3$; $-3{,}25$ in $-2{,}375$, zato je $y_1 \approx 4{,}8542$. Prava vrednost je $4{,}8522$. Globalne napake po dveh urah so:

| $h$ | Euler | Heun | RK4 |
|---|---|---|---|
| $1$ | $0{,}94$ | $0{,}18$ | $0{,}0023$ |
| $0{,}5$ | $0{,}41$ | $0{,}037$ | $0{,}00012$ |
| $0{,}25$ | $0{,}19$ | $0{,}0084$ | $0{,}0000066$ |

Ko korak razpolovimo, se napaka zmanjša približno $2$-krat, $4$-krat oziroma $16$-krat, kar je $2^p$.

*Preizkus:* koliko izračunov $f$ stane en korak RK4? Štiri. Kljub temu RK4 z enim samim korakom na uro premaga Eulerja s štirimi.

**7. Ocena napake brez prave rešitve.** Račun ponovimo s polovičnim korakom. Če je $E$ napaka natančnejšega rezultata $y_{h/2}$, ima grobi rezultat $y_h$ napako približno $2^pE$. Razlika rezultatov je zato približno $(2^p - 1)E$ in

$$E \approx \frac{|y_h - y_{h/2}|}{2^p - 1}$$

Pri RK4 delimo s $15$. Ocena je zanesljiva, ko je korak že tako majhen, da se napake res zmanjšujejo za faktor $2^p$.

*Preizkus:* RK4 da $5{,}30$ in s polovičnim korakom $5{,}15$. Ocenjena napaka? $\frac{0{,}15}{15} = 0{,}01$.

**8. Stabilnost.** Preizkusna enačba je $y' = -\lambda y$ z $\lambda > 0$, rešitev pojema proti $0$. Eulerjev korak da

$$y_{n+1} = (1 - h\lambda)\,y_n$$

Približki pojemajo natanko tedaj, ko je $|1 - h\lambda| < 1$, torej

$$h < \frac{2}{\lambda}$$

Pri daljšem koraku približki menjajo predznak in rastejo, čeprav prava rešitev mirno ugaša. To ni zaokroževanje, temveč lastnost metode.

Mejo ima tudi vsaka druga metoda, ki smo jo spoznali. Pri Heunovi je enaka kot pri Eulerjevi, pri RK4 je korak lahko do približno $\frac{2{,}785}{\lambda}$. V aplikaciji podaljšuj korak in opazuj, katera metoda odpove prva in ali se pobeg vedno začne z menjavanjem predznaka.

:::skica stabilnost-koraka/metode
opis: Interaktivna skica. Prava rešitev 8e na −0,5t pojema proti 0, ob njej so približki treh metod. Na začetku je korak 1 ura in vse tri metode pojemajo. Učenec podaljšuje korak do 6,5 ure. Eulerjeva metoda nad 2 urama menja predznak in nad 4 urami raste, Heunova nad 4 urami raste brez menjave predznaka, RK4 začne rasti šele nad približno 5,57 ure.
:::

Sistem, v katerem nekaj ugasne v mikrosekundah, zanima pa nas dogajanje v urah, je **tog**. Najhitrejši pojav vsiljuje drobne korake še dolgo potem, ko je izginil. Pomaga **implicitna Eulerjeva metoda**, ki naklon vzame na koncu koraka:

$$y_{n+1} = y_n + h\,f(t_{n+1}, y_{n+1})$$

Pri preizkusni enačbi je $y_{n+1} = \frac{y_n}{1 + h\lambda}$, kar pojema pri vsakem $h > 0$. Cena: na vsakem koraku je treba rešiti enačbo za $y_{n+1}$, pri nelinearni $f$ običajno z Newtonovo metodo.

:::premisli
Pri $\lambda = 0{,}5$ na uro vzameš Eulerjev korak $h = 5$ ur. Kaj se zgodi z $8\,\mathrm{mg/m^3}$ hlapov in kaj bi iz tega sklepal nepreviden inženir?
---
Faktor je $1 - 2{,}5 = -1{,}5$, zato dobimo $8;\ -12;\ 18;\ -27$. Negativna koncentracija takoj izda napako. Pri bolj zapletenem modelu bi kdo rast lahko pripisal pojavu namesto predolgemu koraku.
:::

**9. Sistemi in enačbe višjega reda.** Vsi predpisi veljajo tudi, če je $y$ vektor; vse komponente računamo hkrati iz istih starih vrednosti. Enačbo drugega reda prevedemo na sistem z novo neznanko. Za nihalo na vzmeti $x'' = -4x$ uvedemo hitrost $v = x'$ in dobimo $x' = v$, $v' = -4x$.

*Preizkus:* koliko začetnih vrednosti potrebuješ? Dve, lego in hitrost.

## Rešeni primeri

### Primer 1: polnjenje kondenzatorja

Kondenzator prek upornika priključimo na vir $4\,\mathrm{V}$. Zmnožek upornosti in kapacitivnosti je $2\,\mathrm{s}$, zato za napetost na kondenzatorju velja $u' = \frac{4 - u}{2}$. Na začetku je prazen. S tremi Eulerjevimi koraki oceni napetost po $3\,\mathrm{s}$ in izračunaj napako.

**Podatki:** $f(t, u) = \frac{4 - u}{2}$, $u_0 = 0$, $h = 1\,\mathrm{s}$; prava rešitev $u(t) = 4\,(1 - e^{-0{,}5t})$
**Iščemo:** $u_3$ in napako $e_3$

:::formula
$u_{n+1} = u_n + h\,f(t_n, u_n)$
:::

**Rešitev:**

1. $u_1 = 0 + 1 \cdot \frac{4 - 0}{2} = 2$.
2. $u_2 = 2 + \frac{4 - 2}{2} = 3$.
3. $u_3 = 3 + \frac{4 - 3}{2} = 3{,}5$.
4. Prava vrednost je $4\,(1 - e^{-1{,}5}) \approx 3{,}107$, zato je $e_3 \approx 3{,}5 - 3{,}107 = 0{,}393$.
5. Odgovor: Euler napove $3{,}5\,\mathrm{V}$, približno $0{,}39\,\mathrm{V}$ preveč. Tangenta tu leži nad krivuljo, ker se polnjenje upočasnjuje.

### Primer 2: jeklo v peči, ki se segreva

Jeklen vzorec je v peči za toplotno obdelavo. Temperaturi peči in vzorca merimo od sobne naprej. Peč se segreva enakomerno za $200\,\mathrm{K}$ na uro, vzorec ji sledi po enačbi $T' = 0{,}5\,(200t - T)$, $T(0) = 0$. Izračunaj temperaturo po dveh urah z Eulerjevo in Heunovo metodo s korakom $1$ uro. Primerjaj s pravo vrednostjo $147{,}2\,\mathrm{K}$.

**Podatki:** $f(t, T) = 100t - 0{,}5T$, $T_0 = 0$, $h = 1$ ura
**Iščemo:** $T_2$ po obeh metodah in napaki

:::formula
$k_1 = f(t_n, T_n)$, $k_2 = f(t_n + h, T_n + hk_1)$, $T_{n+1} = T_n + \frac{h}{2}(k_1 + k_2)$
:::

**Rešitev:**

1. Euler: $T_1 = 0 + 0 = 0$, ker sta na začetku peč in vzorec enako topla. Nato $T_2 = 0 + (100 \cdot 1 - 0) = 100$.
2. Heun, prvi korak: $k_1 = 0$, napoved $0$, $k_2 = 100 \cdot 1 - 0 = 100$, zato $T_1 = \frac{0 + 100}{2} = 50$.
3. Drugi korak: $k_1 = 100 - 0{,}5 \cdot 50 = 75$, napoved $50 + 75 = 125$. Pazi na čas: $k_2$ računamo pri $t = 2$, torej $k_2 = 200 - 0{,}5 \cdot 125 = 137{,}5$.
4. $T_2 = 50 + \frac{75 + 137{,}5}{2} = 156{,}25$.
5. Prava vrednost na dve decimalki je $147{,}15$. Napaki: Euler $147{,}15 - 100 = 47{,}15$, Heun $156{,}25 - 147{,}15 = 9{,}10$.
6. Odgovor: Euler da $100\,\mathrm{K}$, Heun $156\,\mathrm{K}$ nad sobno temperaturo. Heun je petkrat natančnejši za dvakrat več računanja naklonov.

### Primer 3: bazen čistilne naprave (izpitna raven)

Vrnimo se k uvodni nalogi: $c' = -\frac{6c}{2 + c}$, $c(0) = 10\,\mathrm{mg/L}$. (a) Naredi en korak RK4 s $h = 1$ ura. (b) Računalnik po dveh urah s korakom $1$ da $1{,}6458$, s korakom $0{,}5$ pa $1{,}6303$. Oceni napako drugega rezultata. (c) Izpelji zvezo med $c$ in $t$ ter z njo preveri rezultat.

**Podatki:** $f(c) = -\frac{6c}{2 + c}$, $c_0 = 10$, čas v urah, dovoljena napaka $0{,}01$
**Iščemo:** $c_1$ pri $h = 1$, oceno napake pri $h = 0{,}5$ in preizkus

:::formula
$c_{n+1} = c_n + \frac{h}{6}(k_1 + 2k_2 + 2k_3 + k_4)$, $E \approx \frac{|c_h - c_{h/2}|}{15}$
:::

**Rešitev:**

1. (a) $k_1 = -\frac{6 \cdot 10}{12} = -5$.
2. Sredina: $10 - 0{,}5 \cdot 5 = 7{,}5$, zato $k_2 = -\frac{45}{9{,}5} \approx -4{,}7368$.
3. Popravljena sredina: $10 - 0{,}5 \cdot 4{,}7368 = 7{,}6316$, zato $k_3 = -\frac{6 \cdot 7{,}6316}{9{,}6316} \approx -4{,}7541$.
4. Konec: $10 - 4{,}7541 = 5{,}2459$, zato $k_4 = -\frac{6 \cdot 5{,}2459}{7{,}2459} \approx -4{,}3439$.
5. Utežena vsota: $k_1 + k_4 \approx -9{,}3439$ in $2\,(k_2 + k_3) \approx -18{,}9818$, skupaj $-28{,}3257$. Zato je $c_1 \approx 10 - \frac{28{,}3257}{6} \approx 5{,}279$.
6. (b) $E \approx \frac{1{,}6458 - 1{,}6303}{15} \approx 0{,}001$, kar je desetkrat manj od dovoljenega.
7. (c) Ločimo spremenljivki: $\left(\frac{2}{c} + 1\right)dc = -6\,dt$. Integriramo od začetka: $2\ln\frac{c}{10} + c - 10 = -6t$.
8. Pri $t = 2$ dobimo enačbo $c + 2\ln c = 2\ln 10 - 2$; desna stran je približno $2{,}6052$. Newtonova metoda da $c \approx 1{,}6291$. Razlika do $1{,}6303$ je $0{,}0012$, ocena je bila torej poštena.
9. Odgovor: po dveh urah je v bazenu približno $1{,}63\,\mathrm{mg/L}$ amonija, napaka je zagotovo pod $0{,}01\,\mathrm{mg/L}$. Uvodna naloga je rešena.

### Primer 4: zdaj ti

Prašni delec pada v mirnem zraku. Zaradi upora velja $v' = 9{,}81 - \frac{v}{0{,}05}$, kjer je $v$ hitrost v metrih na sekundo in $t$ čas v sekundah. Kolikšen sme biti Eulerjev korak, da račun ostane stabilen? Naredi dva koraka s $h = 0{,}02\,\mathrm{s}$ iz mirovanja.

**Podatki:** $f(t, v) = 9{,}81 - 20v$, $v_0 = 0$, $h = 0{,}02\,\mathrm{s}$
**Iščemo:** največji dovoljeni korak, $v_1$ in $v_2$

:::formula
$h < \frac{2}{\lambda}$, $v_{n+1} = v_n + h\,f(t_n, v_n)$
:::

**Rešitev:**

1. Odmik od končne hitrosti pojema z $\lambda = \frac{1}{0{,}05} = 20$ na sekundo. Zato mora biti $h < \frac{2}{20} = 0{,}1\,\mathrm{s}$.
2. Prvi korak: $v_1 = 0{,}02 \cdot 9{,}81 = 0{,}1962$. Drugega naredi sam.

:::premisli
Izračunaj $v_2$ in končno hitrost, pri kateri je $v' = 0$. Kaj bi se zgodilo pri $h = 0{,}12\,\mathrm{s}$?
---
Naklon $9{,}81 - 20 \cdot 0{,}1962$ je $5{,}886$, prirastek $0{,}02 \cdot 5{,}886 \approx 0{,}118$. Vsota da $v_2 \approx 0{,}314\,\mathrm{m/s}$. Končna hitrost je $\frac{9{,}81}{20} \approx 0{,}49\,\mathrm{m/s}$. Pri $h = 0{,}12\,\mathrm{s}$ je faktor $1 - 2{,}4 = -1{,}4$: hitrost bi nihala okoli končne z vse večjimi odmiki.
:::

## Pogoste napake

- **Pozabljen korak $h$.** Kdo zapiše $y_{n+1} = y_n + f(t_n, y_n)$. Pri $h = 1$ se napaka skrije, sicer je rezultat napačen. Naklon je sprememba na enoto časa, zato ga vedno pomnožiš s korakom.
- **$k_2$ pri starem času.** Pri Heunovi metodi študent popravi $y$, v $f$ pa pusti $t_n$. V Primeru 2 bi v drugem koraku dobil $100 - 62{,}5 = 37{,}5$ namesto $137{,}5$. Premakneta se obe spremenljivki.
- **V sistemu uporabi že novo vrednost.** Najprej izračuna novi $x$ in ga takoj vstavi v enačbo za $v$. To je pri Gauss-Seidlovi metodi zaželeno, tu pa dobiš drugo metodo z drugačnimi lastnostmi. Vse naklone izračunaj iz starih vrednosti.
- **»Majhen korak je vedno boljši.«** Do neke meje res. Potem prevladajo zaokrožitvene napake in čas računanja. Namesto milijona Eulerjevih korakov izberi metodo višjega reda.
- **»RK4 je natančna, zato je stabilna pri vsakem koraku.«** Red govori o majhnih $h$. Pri $y' = -\lambda y$ mora biti tudi pri RK4 korak pod približno $\frac{2{,}8}{\lambda}$.

## Povzetek

- **Začetni problem** je $y' = f(t, y)$ z $y(t_0) = y_0$; $f$ pove naklon v vsaki točki.
- **Eulerjeva metoda** sledi tangenti in ima red $1$:

$$y_{n+1} = y_n + h\,f(t_n, y_n)$$

- **Heunova metoda** (red $2$) povpreči naklona na začetku in na napovedanem koncu koraka.
- **RK4** (red $4$) uteži štiri naklone:

$$y_{n+1} = y_n + \frac{h}{6}(k_1 + 2k_2 + 2k_3 + k_4)$$

- **Red** $p$: ob razpolovitvi koraka se napaka zmanjša približno $2^p$-krat.
- **Ocena napake** natančnejšega rezultata je razlika rezultatov s $h$ in $\frac{h}{2}$, deljena z $2^p - 1$.
- **Stabilnost** Eulerja pri $y' = -\lambda y$ zahteva $h < \frac{2}{\lambda}$; za toge probleme uporabimo implicitne metode.
- Enačbo višjega reda prevedemo na sistem enačb prvega reda.

## Za izpit

Znati moraš povedati:

- izrek o obstoju in enoličnosti rešitve z Lipschitzevim pogojem;
- izpeljavo Eulerjeve metode iz Taylorjeve formule ter razliko med lokalno in globalno napako;
- izrek o konvergenci Eulerjeve metode s pogoji in dokazom;
- izpeljavo pogojev $b_1 + b_2 = 1$ in $ab_2 = \frac{1}{2}$ za metode reda $2$;
- predpis RK4, njegov red in zvezo s Simpsonovim pravilom;
- pogoj stabilnosti eksplicitne in implicitne Eulerjeve metode ter pojem togosti.

### Naloga 1

Jedra A razpadajo v radioaktivna jedra B, ta pa v stabilna jedra. Števili jeder v bilijonih označimo z $x$ in $y$, čas merimo v urah. Velja $x' = -x$, $y' = x - 0{,}5y$, $x(0) = 10$, $y(0) = 0$. (a) S Heunovo metodo in korakom $0{,}5$ izračunaj približka po eni uri. (b) Preveri, da je prava rešitev $x = 10e^{-t}$, $y = 20\,(e^{-0{,}5t} - e^{-t})$, in določi napako za $y$. (c) Oceni, koliko korakov do ene ure potrebuješ za napako pod $0{,}01$.

**Rešitev:**

1. (a) Prvi korak: v točki $(10;\ 0)$ sta naklona $-10$ in $10$. Napoved je $(10 - 5;\ 0 + 5) = (5;\ 5)$.
2. Naklona v napovedi: $-5$ in $5 - 0{,}5 \cdot 5 = 2{,}5$. Povprečji sta $-7{,}5$ in $6{,}25$, zato je $x_1 = 10 - 0{,}5 \cdot 7{,}5 = 6{,}25$ in $y_1 = 0{,}5 \cdot 6{,}25 = 3{,}125$.
3. Drugi korak: naklona sta $-6{,}25$ in $6{,}25 - 0{,}5 \cdot 3{,}125 = 4{,}6875$. Napoved je $(3{,}125;\ 5{,}46875)$.
4. Naklona v napovedi: prvi je $-3{,}125$, drugi $3{,}125 - 2{,}734375$, torej $0{,}390625$.
5. Povprečji sta $-4{,}6875$ in $2{,}5390625$. Pomnožimo ju s korakom $0{,}5$ in dobimo $x_2 = 6{,}25 - 2{,}34375 \approx 3{,}906$ ter $y_2 \approx 3{,}125 + 1{,}2695 \approx 4{,}395$.
6. (b) Za $x$ je očitno $x' = -x$. Leva stran druge enačbe je $y' = -10e^{-0{,}5t} + 20e^{-t}$. Desna stran je $10e^{-t} - 10e^{-0{,}5t} + 10e^{-t}$, kar je enako. Tudi začetni vrednosti se ujemata.
7. Prava vrednost $20\,(e^{-0{,}5} - e^{-1})$ je približno $4{,}773$, zato je napaka približno $0{,}378$.
8. (c) Red je $2$, zato je napaka približno $0{,}378 \cdot \left(\frac{h}{0{,}5}\right)^2$. Iz pogoja, da je to manj od $0{,}01$, sledi $h < 0{,}5\sqrt{\frac{0{,}01}{0{,}378}} \approx 0{,}0813$, zato mora biti $\frac{1}{h}$ večje od približno $12{,}3$.
9. Odgovor: po eni uri dobimo približno $3{,}91$ bilijona jeder A in $4{,}39$ bilijona jeder B z napako $0{,}38$ pri B. Za napako pod $0{,}01$ zadošča po oceni $13$ korakov.

### Naloga 2

Banka zneske obrestuje zvezno z letno stopnjo $5\,\%$, torej $G' = 0{,}05G$, $G(0) = 10\,000$ evrov. (a) Natančno navedi in dokaži izrek o globalni napaki Eulerjeve metode. (b) Pokaži, da Eulerjeva metoda s korakom eno leto pomeni navadno letno obrestovanje. (c) Primerjaj oceno iz izreka z dejansko napako po desetih letih.

**Rešitev:**

1. (a) Pogoji: $f$ je Lipschitzeva v drugi spremenljivki s konstanto $L > 0$, rešitev je dvakrat zvezno odvedljiva z $|y''| \le M$, začetna vrednost je točna. Trditev: $e_n \le \frac{hM}{2L}(e^{L(t_n - t_0)} - 1)$.
2. Dokaz: po Taylorjevi formuli je $y(t_{n+1})$ vsota Eulerjevega koraka $y(t_n) + hf(t_n, y(t_n))$ in ostanka $\frac{h^2}{2}y''(\xi_n)$. Odštejemo Eulerjev korak in ocenimo $e_{n+1} \le e_n + hL\,e_n + \frac{h^2M}{2}$.
3. Z indukcijo iz $e_0 = 0$ sledi $e_n \le \frac{h^2M}{2}\,S$, kjer je $S$ geometrijska vsota potenc $(1 + hL)^j$ za $j = 0, \dots, n - 1$. Velja $S = \frac{(1 + hL)^n - 1}{hL}$. Zato je $e_n \le \frac{hM}{2L}((1 + hL)^n - 1)$.
4. Ker je $1 + hL \le e^{hL}$, je $(1 + hL)^n \le e^{nhL} = e^{L(t_n - t_0)}$ in dokaz je končan.
5. (b) Iz $G_{n+1} = G_n + 0{,}05G_n$ sledi $G_{n+1} = 1{,}05G_n$. To je letni pripis obresti, zato je $G_{10} = 10\,000 \cdot 1{,}05^{10}$, približno $16\,288{,}95$ evra.
6. (c) Prava vrednost je $10\,000\,e^{0{,}5} \approx 16\,487{,}21$, dejanska napaka (iz nezaokroženih vrednosti) torej približno $198{,}27$ evra.
7. Konstanti: $L = 0{,}05$, $G'' = 0{,}05^2G$, zato je $M = 0{,}05^2\,G(10) \approx 41{,}22$. Ocena je $\frac{41{,}22}{0{,}1}(e^{0{,}5} - 1) \approx 267{,}4$ evra.
8. Odgovor: dejanska napaka $198{,}27$ evra je pod mejo $267{,}4$ evra; ocena velja in je istega velikostnega reda.

### Naloga 3

Digitalni krmilnik računa odziv grelnika po modelu $y' = -50y$, čas je v sekundah, korak vzorčenja pa $h = 0{,}05\,\mathrm{s}$. (a) Izpelji faktor, s katerim eksplicitna Eulerjeva, Heunova in implicitna Eulerjeva metoda pomnožijo $y_n$. (b) Utemelji, katera je pri tem koraku uporabna. (c) Dokaži, da je Heunova metoda pri $y' = -\lambda y$, $\lambda > 0$, stabilna natanko za $h < \frac{2}{\lambda}$.

**Rešitev:**

1. (a) Pišimo $z = h\lambda$. Eksplicitni Euler: $y_{n+1} = y_n - zy_n$, faktor je $1 - z$.
2. Heun: $k_1 = -\lambda y_n$, $k_2 = -\lambda(1 - z)y_n$. Zato je $y_{n+1} = y_n - \frac{z}{2}(2 - z)y_n$, faktor je $1 - z + \frac{z^2}{2}$.
3. Implicitni Euler: $y_{n+1} = y_n - zy_{n+1}$, faktor je $\frac{1}{1 + z}$.
4. (b) Tu je $z = 50 \cdot 0{,}05 = 2{,}5$. Faktorji so $1 - 2{,}5 = -1{,}5$, nato $1 - 2{,}5 + 3{,}125 = 1{,}625$ in $\frac{1}{3{,}5} \approx 0{,}286$. Le zadnji je po absolutni vrednosti manjši od $1$.
5. (c) $1 - z + \frac{z^2}{2} = \frac{1}{2}(z - 1)^2 + \frac{1}{2}$ je vedno pozitivno, zato zadošča pogoj $1 - z + \frac{z^2}{2} < 1$.
6. Ta je enakovreden $z\left(\frac{z}{2} - 1\right) < 0$. Ker je $z > 0$, je to natanko $z < 2$, torej $h < \frac{2}{\lambda}$.
7. Odgovor: uporabna je implicitna metoda. Heunova je pri kratkih korakih praviloma natančnejša od Eulerjeve, meja stabilnosti pa je pri obeh enaka, tu $0{,}04\,\mathrm{s}$.

## Drugače: Na sliki

Za hlape v hali nariši napako proti številu korakov, oboje v logaritemskem merilu. Vsaka metoda postane skoraj ravna črta, njen naklon pa pokaže red.

:::risba graf
opis: Tri padajoče črte napake po dveh urah. Vodoravno je število razpolovitev koraka od 0 do 4, navpično desetiški logaritem napake. Euler pade od −0,03 do −1,33, Heun od −0,74 do −3,31, RK4 od −2,63 do −7,62.
x: 0 .. 5 | 1 | število razpolovitev koraka
y: -8 .. 1 | 1 | log napake
črta: 0; -0,03 -> 1; -0,39 -> 2; -0,71 -> 3; -1,02 -> 4; -1,33 | oranžna debelo
črta: 0; -0,74 -> 1; -1,43 -> 2; -2,07 -> 3; -2,70 -> 4; -3,31 | modra črtkano
črta: 0; -2,63 -> 1; -3,93 -> 2; -5,18 -> 3; -6,40 -> 4; -7,62 | zelena debelo
napis: 4; -1,33 | Euler | desno
napis: 4; -3,31 | Heun | desno
napis: 4; -7,62 | RK4 | desno
podnapis: Bolj strma črta pomeni višji red metode
:::

Na začetku je korak $1$ ura. Vsaka razpolovitev Eulerju prinese približno $0{,}3$ decimalke, Heunu $0{,}6$, metodi RK4 pa $1{,}2$. Če si napisal svoj program, nariši tak graf: napačen naklon skoraj vedno razkrije napako v kodi.

## Drugače: Uporaba v stroki

- **Strojništvo.** Nihanje podvozja opišejo enačbe drugega reda za vsako maso; program jih prevede v sistem in rešuje s spremenljivim korakom.
- **Elektrotehnika.** Vezja imajo časovne konstante od nanosekund do sekund. Taka vezja so toga, zato simulatorji praviloma uporabljajo implicitne metode.
- **Okolje.** Modeli kakovosti zraka računajo reakcije, od katerih nekatere trajajo delčke sekunde, druge dneve.
- **Požarna varnost.** Model požara v prostoru po korakih računa temperaturo in debelino plasti dima ter iz njiju čas za umik.

## Drugače: Bolj natančno

Pri $y' = -\lambda y$ en korak metode pomnoži $y_n$ s **funkcijo stabilnosti** $R(z)$, kjer je $z = h\lambda$. Pri RK4 je

$$R(z) = 1 - z + \frac{z^2}{2} - \frac{z^3}{6} + \frac{z^4}{24}$$

To so natanko členi Taylorjeve vrste za $e^{-z}$ do četrte potence; prvi manjkajoči je $-\frac{z^5}{120}$. Lokalna napaka je zato reda $h^5$, globalna pa $h^4$. Pogoj $|R(z)| < 1$ velja za $0 < z < 2{,}785$.

V programih korak izbira računalnik. **Vgnezdeni par** iz istih naklonov izračuna rezultata reda $4$ in $5$; njuna razlika oceni lokalno napako. Če je prevelika, korak zavrne in ga skrajša, če je zelo majhna, ga podaljša. Pri bazenu čistilne naprave bi bili koraki dolgi na začetku, ko je hitrost skoraj stalna, in krajši, ko se naklon hitro spreminja.

Lipschitzev pogoj ni le tehnična podrobnost. Pri $y' = 2\sqrt{|y|}$, $y(0) = 0$, ni izpolnjen in rešitvi sta tako $y = 0$ kot $y = t^2$ za $t \ge 0$. Eulerjeva metoda iz $0$ nikoli ne odide, zato druge rešitve sploh ne opazi.

## Preveri se

? Ozon v tiskarni po izklopu naprav razpada. Slika kaže Eulerjevo lomljeno črto za koncentracijo. S kolikšnim naklonom (v miligramih na kubični meter na uro) je metoda računala v **drugem** koraku?
:::risba graf
opis: Eulerjeva lomljena črta skozi točke (0; 10), (2; 6) in (4; 3,6). Vodoravno je čas v urah, navpično koncentracija v miligramih na kubični meter.
x: 0 .. 5 | 1 | t [h]
y: 0 .. 11 | 1 | c
črta: 0; 10 -> 2; 6 -> 4; 3,6 | modra debelo
točka: 0; 10 | (0; 10) | nad desno | polno
točka: 2; 6 | (2; 6) | nad desno | polno
točka: 4; 3,6 | (4; 3,6) | nad desno | polno
:::
= -1,2 | 0,05
~ -2 | To je naklon prvega koraka, od $10$ do $6$ v dveh urah.
~ -2,4 | To je sprememba koncentracije. Deliti jo moraš še s korakom $h = 2$.
~ 1,2 | Koncentracija pada, zato je naklon negativen.
> Naklon drugega koraka je $\frac{3{,}6 - 6}{4 - 2} = -1{,}2$.

? Strojnik nihanje gredi izračuna z RK4 in korakom $0{,}2\,\mathrm{ms}$; napaka je približno $0{,}0032\,\mathrm{mm}$. Oceni napako v milimetrih pri koraku $0{,}1\,\mathrm{ms}$.
= 0,0002 | 0,00002
~ 0,0016 | Tako bi bilo pri metodi reda $1$. RK4 ima red $4$.
~ 0,0008 | Računal si z redom $2$ ali pa si $2^4$ zamenjal s $4$.
> Napaka se zmanjša približno $2^4 = 16$-krat: $\frac{0{,}0032}{16} = 0{,}0002$.

? Vroč ulitek se ohlaja, najprej hitro in nato vse počasneje. Zakaj Eulerjeva metoda (s kratkim, stabilnim korakom) napove prenizko temperaturo?
- Ker računalnik pri množenju s $h$ zaokrožuje navzdol.
~ Zaokroževanje je pri običajnih korakih zanemarljivo in nima stalne smeri. Glavna je napaka metode.
+ Ker ves korak uporablja začetni naklon, ta pa je strmejši od poznejših.
- Ker metoda ne upošteva začetne temperature.
~ Začetna vrednost je prva točka računa, brez nje metoda ne more začeti.
> Krivulja je konveksna, zato tangenta leži pod njo in vsak korak pristane prenizko.

? Pri praznjenju kondenzatorja velja $u' = -\lambda u$. Eulerjeva metoda s korakom $h = 0{,}5\,\mathrm{s}$ je izpisala $10$; $-5$; $2{,}5$. Kolikšen je $\lambda$ (na sekundo)?
= 3 | 0
~ 1 | Spregledal si predznak: faktor je $-0{,}5$, ne $0{,}5$.
~ 1,5 | To je zmnožek $h\lambda$. Deliti ga moraš še s $h = 0{,}5$.
> Faktor je $1 - 0{,}5\lambda = -0{,}5$, torej $\lambda = \frac{1{,}5}{0{,}5} = 3$. Račun je stabilen ($h < \frac{2}{3}$), a nihanje je izmišljeno.

? V modelu smoga ena reakcija ugasne v tisočinki sekunde, zanima pa te koncentracija po enem dnevu. RK4 s korakom ene minute izpiše ogromna števila. Kaj storiš?
- Obdržiš korak in računaš na več decimalk.
~ Težava ni v zaokroževanju. Metoda je pri tem koraku nestabilna tudi s točnim računom.
- Zamenjaš RK4 z Eulerjevo metodo, ker je preprostejša.
~ Eulerjeva meja stabilnosti je še strožja: $h < \frac{2}{\lambda}$ namesto približno $\frac{2{,}8}{\lambda}$.
+ Uporabiš implicitno metodo, ki je stabilna tudi pri dolgih korakih.
- Hitro reakcijo in vse njene produkte izbrišeš iz modela.
~ S tem spremeniš problem. Produkti hitre reakcije lahko vplivajo na počasni del.
> Problem je tog. Implicitna metoda korak prilagodi počasnemu dogajanju, cena je reševanje enačb na vsakem koraku.

:::simboli
y | iskana funkcija (v 2. točki koncentracija hlapov) | y' = f(t, y) | | v Nalogi 1 število jeder B
y' | odvod iskane funkcije (naklon) | y' = f(t, y) | |
y'' | drugi odvod rešitve | y'' = f_t + f_y f | |
t | čas | | h | v Primerih 1 in 4 v sekundah
t_0 | začetni čas | | |
t_n | čas po $n$ korakih | t_n = t_0 + nh | |
t_{n+1} | čas na koncu koraka | t_{n+1} = t_n + h | |
y_0 | začetna vrednost | y(t_0) = y_0 | |
y_n | približek po $n$ korakih | y_n \approx y(t_n) | |
y_{n+1} | naslednji približek | y_{n+1} = y_n + h\,f(t_n, y_n) | |
z | druga vrednost funkcije; pri stabilnosti zmnožek | z = h\lambda | |
f | desna stran enačbe | f(t, y) = y' | |
f_t | parcialni odvod $f$ po času | | |
f_y | parcialni odvod $f$ po $y$ | | |
h | dolžina koraka | h = t_{n+1} - t_n | |
n | številka koraka | | – |
L | Lipschitzeva konstanta | | |
M | zgornja meja za $\lvert y''\rvert$ | | |
\xi_n | točka med $t_n$ in $t_{n+1}$ | | |
e_n | globalna napaka po $n$ korakih | e_n = \lvert y_n - y(t_n)\rvert | |
e_{n+1} | globalna napaka po naslednjem koraku | | |
e | Eulerjevo število | e \approx 2{,}718 | – |
p | red metode | | – | Euler $1$, Heun $2$, RK4 $4$
E | ocena napake natančnejšega rezultata | E \approx \frac{\lvert y_h - y_{h/2}\rvert}{2^p - 1} | |
y_h, y_{h/2} | rezultata s korakom $h$ in $\frac{h}{2}$ | | |
a | delež koraka, kjer računamo $k_2$ | ab_2 = \frac{1}{2} | – |
b_1, b_2 | uteži naklonov | b_1 + b_2 = 1 | – |
O | ostanek reda, zapisanega v oklepaju | | |
k_1 | naklon na začetku koraka | k_1 = f(t_n, y_n) | |
k_2 | drugi naklon (Heun na koncu, RK4 na sredini) | | |
k_3 | popravljeni naklon na sredini | | |
k_4 | naklon na koncu koraka | k_4 = f(t_n + h, y_n + hk_3) | |
\lambda | hitrost pojemanja | y' = -\lambda y | |
c | koncentracija amonija | c' = -\frac{6c}{2+c} | mg/L |
c' | hitrost spreminjanja koncentracije | | |
c_n, c_{n+1} | zaporedna približka koncentracije | | mg/L |
c_h, c_{h/2} | rezultata s korakom $h$ in $\frac{h}{2}$ | | mg/L |
u_n, u_{n+1} | zaporedna približka napetosti | | V |
T | konec časovnega intervala | | | v Primeru 2 temperatura vzorca (K)
u | napetost na kondenzatorju | u' = \frac{4-u}{2} | V |
v | hitrost | v = x' | m/s |
x | odmik nihala | x'' = -4x | | v Nalogi 1 število jeder A
G | znesek na računu | G' = 0{,}05G | € |
T_n, T_{n+1} | zaporedna približka temperature | | K |
v_n, v_{n+1} | zaporedna približka hitrosti | | m/s |
R | funkcija stabilnosti | y_{n+1} = R(z)\,y_n | – |
:::

<<RACUN
vrednost: 8*exp(-1) | 2.943
vrednost: 8*exp(-0.5) | 4.8522
vrednost: 8+(-4-2*3-2*3.25-2.375)/6 | 4.8542
vrednost: 4*(1-exp(-1.5)) | 3.107
vrednost: 400*exp(-1) | 147.15
vrednost: 156.25-400*exp(-1) | 9.10
odvod: 200*t-400+400*exp(-t/2) | t | 100*t-(200*t-400+400*exp(-t/2))/2
vrednost: 10+(-5-2*4.7368-2*4.7541-4.3439)/6 | 5.279
vrednost: 2*ln(10)-2 | 2.6052
vrednost: 1.6291+2*ln(1.6291) | 2.6052
odvod: 2*ln(c/10)+c-10 | c | (2+c)/c
vrednost: 0.1962+0.02*(9.81-20*0.1962) | 0.31392
odvod: 20*(exp(-t/2)-exp(-t)) | t | 10*exp(-t)-10*(exp(-t/2)-exp(-t))
vrednost: 20*(exp(-0.5)-exp(-1)) | 4.773
vrednost: 10000*1.05^10 | 16288.95
vrednost: 10000*exp(0.5) | 16487.21
vrednost: 10000*exp(0.5)-10000*1.05^10 | 198.27
neenacba: 1-z+z^2/2<1 | z | (0, 2)
resi: 1-0.5*x=-0.5 | x | 3
>>
