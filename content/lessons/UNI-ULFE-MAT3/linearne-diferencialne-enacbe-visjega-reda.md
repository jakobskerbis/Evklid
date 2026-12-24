---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Ojačevalnik zadrži izhodno napetost pri miru z **negativno povratno zvezo**: izhod se z nasprotnim predznakom vrne na vhod in vsak odmik popravi. V zanki so še RC-členi (upornik in kondenzator), ki signal zakasnijo. Vzemimo člene s časovno konstanto $RC = 1\,\mathrm{ms}$, ločene s sledilniki napetosti (vezji, ki napetost prenesejo, ne da bi obremenila prejšnji člen).

Uganka: v zanki sta najprej **dva** člena, nato **trije**. Ojačenje zanke $K$ večamo, torej popravljamo vedno močneje. Kdaj začne vezje samo od sebe nihati? Zapiši si napoved, preden bereš naprej.

Odgovor je nenavaden. Pri dveh členih vsak odmik zamre, tudi če je $K$ milijon. Pri treh pa je že pri $K = 8$ konec miru: vezje trajno niha s frekvenco okoli $276\,\mathrm{Hz}$, pri večjem $K$ nihanje celo narašča. Močnejši popravek je torej pokvaril tisto, kar naj bi popravljal. Tako delujejo RC-oscilatorji, enako pa lahko nehote zaniha regulator motorja.

Dva člena opiše enačba drugega reda, tri člene enačba **tretjega** reda. Enačbo prvega reda $y' = ay$ že znaš rešiti, njena rešitev je $Ce^{at}$. Iz tega kamenčka bomo sestavili rešitve enačb poljubnega reda in na koncu uganko razrešili z računom.

## Razlaga

**1. Od verige členov do ene enačbe.** Naj bodo $u_1$, $u_2$, $u_3$ odmiki napetosti na treh kondenzatorjih, čas $t$ pa merimo v milisekundah. RC-člen z vhodom $v$ in izhodom $u$ ustreza enačbi $u' + u = v$. V zanki je vhod prvega člena $-Ku_3$, vhod vsakega naslednjega pa izhod prejšnjega:

$$u_1' + u_1 = -Ku_3$$

$$u_2' + u_2 = u_1$$

$$u_3' + u_3 = u_2$$

Označimo odvajanje z $D$. Potem je $u_2 = (D+1)u_3$ in $u_1 = (D+1)^2u_3$. Vstavimo v prvo enačbo in pišimo $y = u_3$: dobimo $(D+1)^3y = -Ky$, razpisano

$$y''' + 3y'' + 3y' + (1+K)\,y = 0.$$

Vsak člen, ki hrani energijo, je red povečal za ena. *Preizkus:* kateri red bi dala zanka s petimi členi? Petega.

**Definicija.** **Linearna diferencialna enačba reda $n$** je enačba

$$\begin{aligned} y^{(n)} &+ a_{n-1}(t)\,y^{(n-1)} + \cdots \\ &+ a_1(t)\,y' + a_0(t)\,y = f(t). \end{aligned}$$

Koeficienti $a_i$ in desna stran $f$ so dane zvezne funkcije na intervalu $I$. Če je $f = 0$ na vsem $I$, je enačba **homogena**, sicer **nehomogena**. Levo stran krajše pišemo $L[y]$. Če so $a_i$ števila, ima enačba **konstantne koeficiente**.

Neznanka in njeni odvodi nastopajo samo s prvo potenco in se med seboj ne množijo. Enačba $y''' + t^2y = \sin t$ je zato linearna, $y'' + \sin y = 0$ pa ne.

**2. Koliko podatkov določa rešitev?** Za tri kondenzatorje moramo poznati tri začetne napetosti. Zanje je enakovredno poznati $y(0)$, $y'(0)$ in $y''(0)$.

**Izrek (obstoj in enoličnost).** Naj bodo $a_0, \ldots, a_{n-1}$ in $f$ zvezne na intervalu $I$ ter $t_0 \in I$. Za poljubna števila $b_0, \ldots, b_{n-1}$ obstaja natanko ena rešitev na celem $I$, ki izpolnjuje $y(t_0) = b_0$, $y'(t_0) = b_1$, …, $y^{(n-1)}(t_0) = b_{n-1}$.

Pomembna posledica: homogena enačba z vsemi začetnimi vrednostmi enakimi nič ima samo rešitev $y = 0$. *Preizkus:* enačba tretjega reda ima $y(0) = 0$ in $y'(0) = 0$. Je $y = 0$? Ni nujno, manjka podatek o $y''(0)$.

**3. Seštevanje rešitev.** Odvod vsote je vsota odvodov, konstanto pa smemo izpostaviti. Zato je $L[C_1y_1 + C_2y_2] = C_1L[y_1] + C_2L[y_2]$. Če sta $y_1$ in $y_2$ rešitvi homogene enačbe, je rešitev tudi vsaka njuna **linearna kombinacija**. To je načelo **superpozicije**.

Funkcije $y_1, \ldots, y_n$ so na $I$ **linearno neodvisne**, če je $C_1y_1 + \cdots + C_ny_n = 0$ na vsem $I$ samo pri $C_1 = \cdots = C_n = 0$. Nobena torej ni odveč.

**Izrek (zgradba homogene rešitve).** Rešitve homogene enačbe reda $n$ z zveznimi koeficienti tvorijo vektorski prostor razsežnosti $n$. Če so $y_1, \ldots, y_n$ linearno neodvisne rešitve, je splošna rešitev

$$y_h = C_1y_1 + C_2y_2 + \cdots + C_ny_n.$$

**Dokaz.** Naj bo $y_i$ rešitev, ki ima v $t_0$ $(i-1)$-ti odvod enak $1$, druge začetne vrednosti pa $0$ (obstaja po izreku o obstoju). Če je $y$ poljubna rešitev z začetnimi vrednostmi $b_0, \ldots, b_{n-1}$, ima $z = b_0y_1 + \cdots + b_{n-1}y_n$ iste začetne vrednosti. Po enoličnosti je $y = z$, torej te rešitve razpenjajo ves prostor. So tudi neodvisne: če je $C_1y_1 + \cdots + C_ny_n = 0$, so vse začetne vrednosti te kombinacije nič, te pa so ravno $C_1, \ldots, C_n$. Baza ima $n$ elementov, zato je tudi vsakih $n$ neodvisnih rešitev baza. $\square$

**4. Test neodvisnosti.** Za tri rešitve (za $n$ enako, z $n$ vrsticami) sestavimo **determinanto Wronskega**:

$$W = \begin{vmatrix} y_1 & y_2 & y_3 \\ y_1' & y_2' & y_3' \\ y_1'' & y_2'' & y_3'' \end{vmatrix}$$

**Izrek.** Rešitve $y_1, \ldots, y_n$ iste homogene enačbe z zveznimi koeficienti so linearno neodvisne natanko tedaj, ko je $W(t) \neq 0$ za vsak $t \in I$. Determinanta je bodisi povsod nič bodisi nikjer.

**Dokaz.** Če je $W(t_0) = 0$ v neki točki, ima homogeni linearni sistem s to matriko neničelno rešitev $C_1, \ldots, C_n$. Kombinacija $y = C_1y_1 + \cdots + C_ny_n$ ima zato v $t_0$ same ničelne začetne vrednosti in je po enoličnosti $y = 0$. Rešitve so odvisne. Obratno, če so odvisne, ista netrivialna kombinacija velja tudi za odvode, zato so stolpci odvisni in je $W = 0$ povsod. $\square$

*Preizkus:* za $1$, $\cos t$, $\sin t$ v točki $t = 0$ dobimo $W = 1$. So neodvisne.

:::premisli
Funkciji $t$ in $\sin t$ sta linearno neodvisni, njuna determinanta $W = t\cos t - \sin t$ pa je pri $t = 0$ enaka nič. Zakaj to ni v nasprotju z izrekom?
---
Izrek govori o rešitvah **iste** homogene enačbe z zveznimi koeficienti, katere red je enak številu funkcij. Funkciji $t$ in $\sin t$ torej na intervalu, ki vsebuje $0$, ne moreta biti rešitvi iste take enačbe drugega reda. Lahko pa sta rešitvi enačbe višjega reda.
:::

**5. Konstantni koeficienti: poskusimo eksponentno funkcijo.** Vsak odvod funkcije $e^{\lambda t}$ prinese le faktor $\lambda$. Zato je

$$L[e^{\lambda t}] = P(\lambda)\,e^{\lambda t},$$

kjer je $P(\lambda) = \lambda^n + a_{n-1}\lambda^{n-1} + \cdots + a_0$ **karakteristični polinom**. Ker eksponentna funkcija ni nikoli nič, je $e^{\lambda t}$ rešitev homogene enačbe natanko tedaj, ko velja **karakteristična enačba** $P(\lambda) = 0$. Diferencialna enačba se je spremenila v algebrsko.

Ničel je, štetih z večkratnostjo, natanko $n$. Vsaka prispeva svoj del baze:

| Ničla | Rešitve v bazi |
|---|---|
| enojna realna $\lambda$ | $e^{\lambda t}$ |
| $m$-kratna realna $\lambda$ | $e^{\lambda t}$, $te^{\lambda t}$, …, $t^{m-1}e^{\lambda t}$ |
| enojni par $\alpha \pm i\beta$ | $e^{\alpha t}\cos\beta t$, $e^{\alpha t}\sin\beta t$ |
| $m$-kratni par $\alpha \pm i\beta$ | zgornji par, krat $1$, $t$, …, $t^{m-1}$ |

Vrstica s parom sledi iz Eulerjeve formule: realni in imaginarni del rešitve $e^{(\alpha+i\beta)t}$ sta pri realnih koeficientih tudi sama rešitvi. *Preizkus:* $\lambda^2(\lambda+5) = 0$ da bazo $1$, $t$, $e^{-5t}$.

**6. Od kod faktor $t$?** Trikrat enaka ničla da samo eno eksponentno funkcijo, potrebujemo pa tri rešitve. Pomaga **pravilo premika**:

$$P(D)\left[e^{\lambda t}u\right] = e^{\lambda t}\,P(D+\lambda)[u].$$

**Izpeljava.** Po pravilu za odvod produkta je $D[e^{\lambda t}u] = e^{\lambda t}(D + \lambda)u$. Ponovimo $k$-krat: $D^k[e^{\lambda t}u] = e^{\lambda t}(D+\lambda)^ku$. Pomnožimo s koeficienti in seštejemo. $\square$

Naj bo $\lambda_0$ $m$-kratna ničla, torej $P(\lambda) = Q(\lambda)(\lambda - \lambda_0)^m$. Potem je $P(D)[e^{\lambda_0t}u] = e^{\lambda_0t}Q(D+\lambda_0)D^m[u]$. Za $u = 1, t, \ldots, t^{m-1}$ je $D^mu = 0$, zato so vse te funkcije, pomnožene z $e^{\lambda_0t}$, res rešitve.

So rešitve iz tabele tudi neodvisne? Pri treh različnih ničlah to pove determinanta Wronskega, saj noben faktor ni nič:

$$\begin{aligned} W = {} & e^{(\lambda_1+\lambda_2+\lambda_3)t}(\lambda_2-\lambda_1) \\ & \cdot (\lambda_3-\lambda_1)(\lambda_3-\lambda_2). \end{aligned}$$

Splošno vzemimo kombinacijo, ki je enaka $0$, in nanjo delujmo s faktorji $(D-\lambda_j)^{m_j}$ vseh ničel razen ene. Členi teh ničel izginejo. Polinom ob preostali funkciji $e^{\lambda t}$ ohrani stopnjo, ker ga vsak faktor spremeni v $(D+\lambda-\lambda_j)$ in je $\lambda \neq \lambda_j$. Rezultat je $0$, zato je moral biti ta polinom nič že na začetku. To velja za vsako ničlo, torej so vse konstante enake $0$.

Pri paru $\alpha \pm i\beta$ to velja za $e^{(\alpha+i\beta)t}$ in $e^{(\alpha-i\beta)t}$. Funkciji s kosinusom in sinusom sta njuna polovična vsota in razlika, deljena z $2i$. Iz njiju lahko obe eksponentni funkciji spet sestavimo, zato se neodvisnost ohrani. $\square$

**7. Rešitev uganke.** Karakteristična enačba zanke s tremi členi je $(\lambda+1)^3 = -K$. Pišimo $K = \kappa^3$. Ničle so

$$\lambda_1 = -1-\kappa$$

$$\lambda_{2,3} = -1+\frac{\kappa}{2} \pm i\,\frac{\sqrt3}{2}\kappa.$$

Realni del para je negativen za $\kappa < 2$, torej za $K < 8$. Pri $K = 8$ se polinom razstavi:

$$\lambda^3 + 3\lambda^2 + 3\lambda + 9 = (\lambda+3)(\lambda^2+3).$$

Ničli $\pm i\sqrt3$ pomenita nihanje, ki ne zamre. Perioda je $2\pi/\sqrt3 \approx 3{,}63\,\mathrm{ms}$. Pri dveh členih je $(\lambda+1)^2 = -K$, zato $\lambda = -1 \pm i\sqrt K$. Realni del je $-1$ pri vsakem $K$: močnejša zanka niha hitreje, zamira pa enako hitro.

:::risba graf
opis: Nihajoči del odziva zanke s tremi členi. Vodoravno je čas od 0 do 10 ms, navpično odmik napetosti. V aplikaciji drsnik spreminja k, tretji koren ojačenja K. Izbrano je k = {k}, torej K = {k*k*k:.2}. Pod k = 2 nihanje zamira, pri k = 2 ima stalno amplitudo 1, nad 2 narašča.
x: 0 .. 10 | 2 | t [ms]
y: -3 .. 3 | 1 | y
drsnik: k | 1 .. 2,2 | 0,1 | 2 | tretji koren ojačenja
f: e^((k/2-1)*x)*cos(0,8660254*k*x) | modra
podnapis: Nihajoči del rešitve pri k = {k}, torej K = {k*k*k:.2}
:::

V aplikaciji premakni drsnik z $1{,}8$ na $2{,}2$ in opazuj ovojnico: od zamiranja do naraščanja je le majhen korak.

**8. Stabilnost.** Homogena enačba s konstantnimi koeficienti je **asimptotsko stabilna**, če gredo vse njene rešitve proti $0$, ko gre $t \to \infty$. To velja natanko tedaj, ko imajo **vse** ničle negativen realni del, saj $t^je^{\alpha t} \to 0$ natanko pri $\alpha < 0$. Za tretji red ni treba računati ničel. Hurwitzev kriterij pravi: polinom $\lambda^3 + a\lambda^2 + b\lambda + c$ z realnimi koeficienti ima vse ničle v levi polravnini natanko tedaj, ko je $a > 0$, $c > 0$ in $ab > c$. Pri naši zanki to da $9 > 1 + K$, torej spet $K < 8$.

Na naslednji skici v aplikaciji ničle premikaš ti, enačba in odziv pa jim sledita. Poišči enačbo, ki ima same pozitivne koeficiente, njen odziv pa vseeno narašča.

:::skica nicle/ravnina
opis: Interaktivna skica. Levo je kompleksna ravnina s tremi ničlami, desno odziv y od 0 do 10 ms po sunku (začetne vrednosti 0, 0 in 6). Na začetku je ojačenje zanke 1: ničle so −2 in −0,5 ± 0,87i, enačba ima koeficiente 3, 3 in 2, odziv zamre. Učenec premika realno ničlo in konjugirani par; ko par prestopi imaginarno os, odziv narašča. Pri ojačenju 8 so ničle −3 in ±1,73i, nihanje je trajno.
:::

:::premisli
Pri enačbi drugega reda $y'' + ay' + by = 0$ zadošča, da sta $a$ in $b$ pozitivna. Zakaj pri tretjem redu sami pozitivni koeficienti niso dovolj? Pomagaj si z zanko pri $K = 26$.
---
Pri $K = 26$ so koeficienti $3$, $3$ in $27$ pozitivni, a $3 \cdot 3 = 9$ je manj kot $27$. Pozitivni koeficienti preprečijo le pozitivne realne ničle: vsota pozitivnih členov ne more biti nič. Kompleksnega para z majhnim pozitivnim realnim delom ne preprečijo, ker ga lahko »skrije« dovolj negativna realna ničla.
:::

**9. Desna stran: ena partikularna rešitev zadošča.** Če sta $y$ in $y_p$ rešitvi enačbe $L[y] = f$, je $L[y - y_p] = f - f = 0$. Razlika torej reši homogeno enačbo.

**Izrek.** Splošna rešitev nehomogene enačbe je $y = y_h + y_p$, kjer je $y_p$ katerakoli **partikularna** (ena sama) rešitev.

Za $f(t) = q(t)e^{\mu t}$, kjer je $q$ polinom, in za konstantne koeficiente uporabimo **metodo nedoločenih koeficientov**. Nastavek je

$$y_p = t^s\,Q(t)\,e^{\mu t}.$$

Polinom $Q$ ima isto stopnjo kot $q$ in neznane koeficiente, $s$ pa je večkratnost števila $\mu$ kot ničle polinoma $P$ (če ni ničla, je $s = 0$). Za desno stran $e^{\alpha t}\cos\beta t$ ali $e^{\alpha t}\sin\beta t$ preverimo $\mu = \alpha + i\beta$, v nastavek pa vedno zapišemo sinus **in** kosinus. Primer $s > 0$ imenujemo **resonanca**.

Za čisto eksponentno desno stran $f = Be^{\mu t}$ sledi iz pravila premika kratka formula:

$$y_p = \frac{B\,t^s\,e^{\mu t}}{P^{(s)}(\mu)}.$$

Res: vodilni neničelni člen Taylorjevega razvoja $P(D+\mu)$ je $\frac{P^{(s)}(\mu)}{s!}D^s$, in $D^s[t^s] = s!$, višji odvodi pa so nič. *Preizkus:* pri $y''' + y' = 5$ je $\mu = 0$ enojna ničla in $P'(0) = 1$, zato $y_p = 5t$. Res je $y_p' = 5$.

**10. Kadar nastavka ni.** Za $f = 1/\cos t$ ali za spremenljive koeficiente uporabimo **variacijo konstant**. V $y_h$ konstante nadomestimo s funkcijami $C_i(t)$ in zahtevamo (pri $n = 3$):

$$C_1'y_1 + C_2'y_2 + C_3'y_3 = 0$$

$$C_1'y_1' + C_2'y_2' + C_3'y_3' = 0$$

$$C_1'y_1'' + C_2'y_2'' + C_3'y_3'' = f$$

Prva pogoja poskrbita, da se $y'$ in $y''$ odvajata, kot da so $C_i$ konstante. V $y'''$ tako ostane le en dodaten člen, ki ga tretji pogoj izenači z $f$. Determinanta sistema je $W \neq 0$, zato so $C_i'$ enolično določeni. Vodilni koeficient enačbe mora biti prej $1$.

## Rešeni primeri

### Primer 1: servopogon po sunku

Servopogon robotske roke drži zasuk pri želeni vrednosti. Odmik zasuka $\varphi$ (v radianih, čas v sekundah) ustreza enačbi $\varphi''' + 6\varphi'' + 11\varphi' + 6\varphi = 0$. Ob $t = 0$ je roka v pravi legi in miruje, zaradi sunka toka v navitju pa ima kotni pospešek $2\,\mathrm{rad/s^2}$. Poišči $\varphi(t)$ in največji odmik.

**Podatki:** $\varphi(0) = 0$, $\varphi'(0) = 0$, $\varphi''(0) = 2\,\mathrm{rad/s^2}$, enačba $\varphi''' + 6\varphi'' + 11\varphi' + 6\varphi = 0$
**Iščemo:** $\varphi(t)$ in $\varphi_{\max}$

:::formula
$P(\lambda) = 0$, pri treh enojnih ničlah $\varphi = C_1e^{\lambda_1t} + C_2e^{\lambda_2t} + C_3e^{\lambda_3t}$
:::

**Rešitev:**

1. Celoštevilske ničle iščemo med delitelji števila $6$. Velja

   $$P(-1) = -1 + 6 - 11 + 6 = 0.$$
2. Delimo z $\lambda + 1$ in razstavimo:

   $$P(\lambda) = (\lambda+1)(\lambda+2)(\lambda+3).$$

   Ničle so $-1$, $-2$ in $-3$.
3. Začetni pogoji dajo $C_1 + C_2 + C_3 = 0$, $-C_1 - 2C_2 - 3C_3 = 0$ in $C_1 + 4C_2 + 9C_3 = 2$. Rešitev sistema je $C_1 = 1$, $C_2 = -2$, $C_3 = 1$.
4. Zato je $\varphi = e^{-t} - 2e^{-2t} + e^{-3t}$, kar je enako $e^{-t}(1-e^{-t})^2$.
5. Za maksimum vpeljemo $q = e^{-t}$: funkcija $q(1-q)^2$ ima odvod $(1-q)(1-3q)$. V notranjosti je ničla $q = \frac13$, torej $t = \ln 3 \approx 1{,}10\,\mathrm{s}$.
6. Največji odmik je

   $$\varphi_{\max} = \frac13 \cdot \left(\frac23\right)^2 = \frac{4}{27} \approx 0{,}148.$$

7. Odgovor: roka se odmakne največ za $0{,}148\,\mathrm{rad}$ (okoli $8{,}5^\circ$) po $1{,}10\,\mathrm{s}$, nato se vrne brez nihanja.

### Primer 2: stopnica skozi tri filtre

Po podatkovni liniji pride stopnica: vhodna napetost ob $t = 0$ skoči z $0$ na $6\,\mathrm{V}$. Sprejemnik jo gladi s tremi enakimi RC-členi ($RC = 1\,\mathrm{ms}$), ločenimi s sledilniki. Vsi kondenzatorji so na začetku prazni. Kolikšna je izhodna napetost po $3\,\mathrm{ms}$?

**Podatki:** vhod $6\,\mathrm{V}$, trije členi z $RC = 1\,\mathrm{ms}$, $u(0) = u'(0) = u''(0) = 0$
**Iščemo:** $u(t)$ in $u(3\,\mathrm{ms})$

:::formula
$(D+1)^3u = 6$; trojna ničla da $e^{\lambda t}(C_1 + C_2t + C_3t^2)$
:::

**Rešitev:**

1. Enačba (čas v ms, napetost v V) je $u''' + 3u'' + 3u' + u = 6$. Karakteristična enačba $(\lambda+1)^3 = 0$ ima trojno ničlo $-1$.
2. Število $\mu = 0$ ni ničla, zato je nastavek konstanta: $u_p = 6$.
3. Splošna rešitev je

   $$u = 6 + e^{-t}(C_1 + C_2t + C_3t^2).$$
4. Iz $u(0) = 0$ sledi $C_1 = -6$. Pogoj $u'(0) = C_2 - C_1 = 0$ da $C_2 = -6$.
5. Pogoj $u''(0) = C_1 - 2C_2 + 2C_3 = 0$ da $C_3 = -3$.
6. Torej je

   $$u = 6 - 6e^{-t}\left(1 + t + \frac{t^2}{2}\right).$$

   Pri $t = 3$ je oklepaj $1 + 3 + 4{,}5 = 8{,}5$, zato je $u \approx 3{,}46\,\mathrm{V}$.
7. Odgovor: po $3\,\mathrm{ms}$ je na izhodu $3{,}46\,\mathrm{V}$. En sam člen bi takrat dosegel že $6(1-e^{-3}) \approx 5{,}70\,\mathrm{V}$, zato veriga filtrov omeji hitrost prenosa.

### Primer 3: napajalnik z LC-filtrom (izpitna raven)

Usmernik napaja vezje z napetostjo $v(t) = 2 + 2{,}5e^{-t}$ (v voltih, čas v ms). Za njim je LC-filter brez izgub z $L = 25\,\mathrm{mH}$ in $C = 10\,\mathrm{\mu F}$, za sledilnikom pa RC-člen z $RC = 1\,\mathrm{ms}$. Na začetku je vse brez energije. Določi izhodno napetost $u(t)$ in povej, kaj ostane po dolgem času.

**Podatki:** $v = 2 + 2{,}5e^{-t}$, $L = 25\,\mathrm{mH}$, $C = 10\,\mathrm{\mu F}$, $RC = 1\,\mathrm{ms}$, $u(0) = u'(0) = u''(0) = 0$
**Iščemo:** $u(t)$ in obnašanje za velike $t$

:::formula
LC-filter: $w'' + \omega_0^2w = \omega_0^2v$, $\omega_0^2 = \frac{1}{LC}$; RC-člen: $u' + u = w$; resonančni nastavek $Ate^{-t}$
:::

**Rešitev:**

1. Velja $LC = 2{,}5 \cdot 10^{-7}\,\mathrm{s^2}$, zato je $\omega_0^2 = 4 \cdot 10^6\,\mathrm{s^{-2}}$. V milisekundah je to $\omega_0^2 = 4$.
2. Iz $w = (D+1)u$ sledi $(D^2+4)(D+1)u = 4v$, torej

   $$u''' + u'' + 4u' + 4u = 8 + 10e^{-t}.$$
3. Ničle so $-1$ in $\pm 2i$, zato je

   $$u_h = C_1e^{-t} + C_2\cos 2t + C_3\sin 2t.$$
4. Desno stran razdelimo (superpozicija). Za $8$ je nastavek konstanta: $4A_0 = 8$, torej $A_0 = 2$.
5. Pri $10e^{-t}$ je $\mu = -1$ enojna ničla: resonanca. Nastavek je $Ate^{-t}$. Ker je $P'(\lambda) = 3\lambda^2 + 2\lambda + 4$, dobimo $P'(-1) = 3 - 2 + 4 = 5$ in $A = \frac{10}{5} = 2$.
6. Splošna rešitev je

   $$\begin{aligned} u = {} & 2 + 2te^{-t} + C_1e^{-t} \\ & + C_2\cos 2t + C_3\sin 2t. \end{aligned}$$

   **Šele zdaj** uporabimo začetne pogoje.
7. $u(0) = 0$: $2 + C_1 + C_2 = 0$. $u'(0) = 0$: $2 - C_1 + 2C_3 = 0$. $u''(0) = 0$: $-4 + C_1 - 4C_2 = 0$.
8. Iz prve in tretje enačbe je $C_2 = -1{,}2$ in $C_1 = -0{,}8$, iz druge $C_3 = -1{,}4$.
9. Odgovor:

   $$\begin{aligned} u = {} & 2 + (2t - 0{,}8)e^{-t} \\ & - 1{,}2\cos 2t - 1{,}4\sin 2t. \end{aligned}$$

   Po dolgem času ostane $2\,\mathrm{V}$ in nihanje z amplitudo $\sqrt{1{,}2^2 + 1{,}4^2} \approx 1{,}84\,\mathrm{V}$. Resonančni člen zamre, ker je $te^{-t} \to 0$; nihanje pa ostane, ker filter nima dušenja.

### Primer 4 – zdaj ti: enačba iz izmerjenega odziva

Pri **identifikaciji** v avtomatiki iz meritve sklepamo na enačbo procesa. V prostem odzivu neznanega procesa (čas v s) so prepoznali člena $te^{-2t}$ in $\cos 3t$. Katera homogena enačba najnižjega reda z realnimi konstantnimi koeficienti in vodilnim koeficientom $1$ ima obe rešitvi?

**Podatki:** rešitvi $te^{-2t}$ in $\cos 3t$, realni koeficienti
**Iščemo:** enačbo najnižjega reda

:::formula
Člen $t^{m-1}e^{\lambda t}$ zahteva vsaj $m$-kratno ničlo; $\cos\beta t$ zahteva par $\pm i\beta$
:::

**Rešitev:**

1. Člen $te^{-2t}$ zahteva dvojno ničlo $-2$, torej faktor $(\lambda+2)^2$.
2. Člen $\cos 3t$ zahteva par $\pm 3i$, torej faktor $\lambda^2 + 9$.
3. Zmnoži faktorja in polinom prevedi v diferencialno enačbo:

:::premisli
Kakšna je iskana enačba in koliko začetnih pogojev potrebuje?
---
Produkt $(\lambda^2 + 4\lambda + 4)(\lambda^2 + 9)$ je

$$\lambda^4 + 4\lambda^3 + 13\lambda^2 + 36\lambda + 36,$$

zato je enačba

$$y^{(4)} + 4y''' + 13y'' + 36y' + 36y = 0.$$

Je četrtega reda in potrebuje štiri začetne pogoje.
:::

## Pogoste napake

- **Pozabljen faktor $t$ pri večkratni ničli.** Iz $(\lambda+1)^3 = 0$ nekdo zapiše $C_1e^{-t} + C_2e^{-t} + C_3e^{-t}$. To je v resnici ena sama konstanta krat $e^{-t}$, zato treh začetnih pogojev ne more izpolniti. Pravilno je $(C_1 + C_2t + C_3t^2)e^{-t}$.
- **Nastavek, ki že reši homogeno enačbo.** Pri $\mu = -1$ in ničli $-1$ nastavek $Ae^{-t}$ da na levi $0$ in protislovje $0 = 10$. Najprej izračunaj ničle, nato izberi nastavek in ga po potrebi pomnoži s $t^s$.
- **Konstante, določene prezgodaj.** Začetni pogoji veljajo za celotni $y$, ne za $y_h$. Če jih vstaviš v $y_h$ in nato prišteješ $y_p$, vsota pogojev ne izpolnjuje več.
- **»Pozitivni koeficienti pomenijo stabilnost.«** To drži pri prvem in drugem redu. Pri tretjem moraš preveriti še $ab > c$.
- **Samo kosinus v nastavku.** Za $f = \cos t$ člen $y'$ ustvari sinus. Nastavek brez $\sin t$ zato praviloma ne more izravnati obeh strani.

## Povzetek

- **Splošna rešitev** linearne enačbe je $y = y_h + y_p$; homogeni del ima $n$ prostih konstant.
- **Karakteristična enačba** nastane iz nastavka $e^{\lambda t}$:

$$P(\lambda) = 0$$

- **$m$-kratna ničla** prispeva $e^{\lambda t}, te^{\lambda t}, \ldots, t^{m-1}e^{\lambda t}$.
- **Par $\alpha \pm i\beta$** prispeva $e^{\alpha t}\cos\beta t$ in $e^{\alpha t}\sin\beta t$.
- **Neodvisnost** rešitev preveri determinanta Wronskega: $W \neq 0$.
- **Nastavek** za desno stran $q(t)e^{\mu t}$ je $t^sQ(t)e^{\mu t}$; $s$ je večkratnost ničle $\mu$.
- **Variacija konstant** deluje za vsako zvezno desno stran, če poznamo $y_h$.
- **Stabilnost:** vse ničle imajo negativen realni del.

## Za izpit

Znati moraš povedati:

- definicijo linearne enačbe reda $n$ ter homogene in nehomogene enačbe;
- izrek o obstoju in enoličnosti z obema pogojema: zvezni koeficienti in zvezna desna stran;
- izrek o razsežnosti prostora rešitev z dokazom;
- izrek o determinanti Wronskega in zakaj velja le za rešitve iste enačbe;
- izpeljavo pravila premika in rešitev pri $m$-kratni ničli;
- pravilo za resonančni nastavek in pogoje za variacijo konstant.

### Naloga 1

Na intervalu $\left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$ reši začetni problem

$$y''' + y' = \frac{1}{\cos t},$$

$y(0) = 1$, $y'(0) = 0$, $y''(0) = 0$. Izračunaj še $y\left(\frac{\pi}{3}\right)$ na tri decimalke.

**Rešitev:**

1. Iz $\lambda^3 + \lambda = \lambda(\lambda^2+1)$ dobimo ničle $0$ in $\pm i$. Baza je $1$, $\cos t$, $\sin t$.
2. Nastavka za tako desno stran ni, zato uporabimo variacijo konstant. Pogoji so

   $$C_1' + C_2'\cos t + C_3'\sin t = 0$$

   $$-C_2'\sin t + C_3'\cos t = 0$$

   $$-C_2'\cos t - C_3'\sin t = \frac{1}{\cos t}$$
3. Prvo in tretjo enačbo seštejemo: $C_1' = \frac{1}{\cos t}$.
4. Iz druge je $C_3' = C_2'\tan t$. Vstavimo v tretjo:

   $$-C_2'\left(\cos t + \frac{\sin^2 t}{\cos t}\right) = \frac{1}{\cos t}.$$

   Oklepaj je $\frac{1}{\cos t}$, zato je $C_2' = -1$ in $C_3' = -\tan t$.
5. Integriramo (na danem intervalu je $\cos t > 0$). Dobimo $C_2 = -t$, $C_3 = \ln\cos t$ in

   $$C_1 = \ln\left(\frac{1}{\cos t} + \tan t\right).$$
6. Partikularna rešitev je

   $$\begin{aligned} y_p = {} & \ln\left(\frac{1}{\cos t} + \tan t\right) \\ & - t\cos t + \sin t\,\ln\cos t. \end{aligned}$$
7. Vsi $C_i(0)$ so $0$. Zaradi pogojev variacije je zato tudi $y_p(0) = y_p'(0) = y_p''(0) = 0$. Začetne pogoje izpolni že konstanta $1$.
8. Odgovor: $y = 1 + y_p$, torej

   $$\begin{aligned} y = {} & 1 + \ln\left(\frac{1}{\cos t} + \tan t\right) \\ & - t\cos t + \sin t\,\ln\cos t. \end{aligned}$$

   Pri $t = \frac{\pi}{3}$ je

   $$1 + \ln(2+\sqrt3) - \frac{\pi}{6} - \frac{\sqrt3}{2}\ln 2 \approx 1{,}193.$$

### Naloga 2

Načrtuješ oscilator s **štirimi** enakimi RC-členi ($RC = 1\,\mathrm{ms}$, ločeni s sledilniki) in negativno povratno zvezo z ojačenjem $K > 0$. Za izhodno napetost velja $(D+1)^4y = -Ky$. (a) Določi najmanjši $K$, pri katerem se nihanje obdrži, in njegovo frekvenco. (b) Zapiši splošno rešitev pri tem $K$. (c) Dokaži, da pri manjšem $K$ vsaka rešitev zamre.

**Rešitev:**

1. Karakteristična enačba je $(\lambda+1)^4 = -K$. Pišimo $K = \kappa^4$, $\kappa > 0$. Četrti koreni števila $-1$ so $\frac{\pm1 \pm i}{\sqrt2}$, zato je $\lambda = -1 + \kappa\,\frac{\pm1 \pm i}{\sqrt2}$.
2. Realna dela sta $-1 + \frac{\kappa}{\sqrt2}$ in $-1 - \frac{\kappa}{\sqrt2}$. Večji je enak nič pri $\kappa = \sqrt2$, torej pri $K = 4$.
3. Takrat so ničle $\pm i$ in $-2 \pm i$. Preverimo: produkt $(\lambda^2+1)(\lambda^2+4\lambda+5)$ je

   $$\lambda^4 + 4\lambda^3 + 6\lambda^2 + 4\lambda + 5,$$

   kar je res $(\lambda+1)^4 + 4$.
4. (a) Krožna frekvenca je $1\,\mathrm{rad/ms}$, torej $1000\,\mathrm{s^{-1}}$. Frekvenca je $\frac{1000}{2\pi} \approx 159\,\mathrm{Hz}$.
5. (b) Splošna rešitev je

   $$\begin{aligned} y = {} & C_1\cos t + C_2\sin t \\ & + e^{-2t}(C_3\cos t + C_4\sin t). \end{aligned}$$
6. (c) Za $0 < K < 4$ je $\kappa < \sqrt2$, zato sta oba realna dela negativna. Ničle so štiri različne, splošna rešitev je vsota členov $e^{\alpha t}\cos\beta t$ in $e^{\alpha t}\sin\beta t$ z $\alpha < 0$. Vsak je po absolutni vrednosti največ $e^{\alpha t}$, ta pa gre proti $0$. Zato gre proti $0$ tudi vsaka rešitev.
7. Odgovor: potrebujemo $K = 4$, vezje niha s približno $159\,\mathrm{Hz}$. Štirje členi zanihajo prej kot trije, ki potrebujejo $K = 8$.

### Naloga 3

Analizator signalov v telekomunikacijskem sprejemniku zazna komponenti $t$ in $\sin t$. (a) Natančno navedi in dokaži izrek o determinanti Wronskega za $n$ rešitev homogene enačbe. (b) Utemelji, ali sta komponenti lahko rešitvi iste homogene enačbe drugega reda z zveznimi koeficienti na $\mathbb{R}$. (c) Poišči enačbo najnižjega reda s konstantnimi realnimi koeficienti, ki ima obe za rešitvi.

**Rešitev:**

1. (a) Trditev: če so $a_0, \ldots, a_{n-1}$ zvezne na $I$ in so $y_1, \ldots, y_n$ rešitve homogene enačbe reda $n$, so linearno neodvisne natanko tedaj, ko je $W(t) \neq 0$ za vsak $t \in I$.
2. Dokaz v prvo smer s protislovjem. Naj bo $W(t_0) = 0$. Potem obstajajo $C_i$, ne vsi nič, da ima $y = \sum C_iy_i$ v $t_0$ vse začetne vrednosti $0$. Po izreku o enoličnosti je $y = 0$ na $I$, torej so rešitve odvisne.
3. Druga smer: če so odvisne, velja $\sum C_iy_i = 0$ na $I$ z neničelnim naborom $C_i$. Enakost $(n-1)$-krat odvajamo. Stolpci determinante so odvisni v vsakem $t$, zato je $W = 0$ povsod.
4. (b) $W = t\cos t - \sin t$ je pri $t = 0$ enaka $0$, pri $t = \pi$ pa $-\pi$. Za rešitvi iste enačbe drugega reda bi morala biti povsod nič ali nikjer. Odgovor je zato: ne.
5. (c) Rešitev $t$ zahteva dvojno ničlo $0$, rešitev $\sin t$ pa par $\pm i$. Polinom je $\lambda^2(\lambda^2+1) = \lambda^4 + \lambda^2$.
6. Odgovor: enačba je $y^{(4)} + y'' = 0$.

## Drugače: Na sliki

Vsako ničlo karakterističnega polinoma nariši kot točko v kompleksni ravnini. Leva polovica pomeni zamiranje, desna naraščanje, oddaljenost od realne osi pa hitrost nihanja.

:::risba skica
opis: Kompleksna ravnina z ničlami zanke s tremi RC-členi. Ko K raste od 0, se tri ničle iz točke −1 razidejo po treh poltrakih. Ena gre levo po realni osi, dve poševno desno pod kotom 60 stopinj. Pri K = 8 sta poševni ničli na imaginarni osi v točkah 1,73i in −1,73i, tretja je v −3.
območje: -5; -3,2 .. 2,8; 3,2
enota: 38
puščica: -4,8; 0 -> 2,2; 0 | Re | pod | siva
puščica: 0; -3 -> 0; 3 | Im | desno | siva
puščica: -1; 0 -> -4,3; 0 | | nad | modra
puščica: -1; 0 -> 0,5; 2,598 | | nad | modra
puščica: -1; 0 -> 0,5; -2,598 | | nad | modra
točka: -1; 0 | K = 0 | pod | siva
točka: -3; 0 | K = 8 | nad | rdeča
točka: 0; 1,732 | K = 8 | desno | rdeča
točka: 0; -1,732 | K = 8 | desno | rdeča
napis: -3,2; 2,4 | zamira | sredina
napis: 1,5; 0,6 | narašča | sredina
:::

Pri dveh členih se ničli iz $-1$ premikata navpično gor in dol, zato imaginarne osi nikoli ne dosežeta. Pri treh sta dva od poltrakov nagnjena desno in prečkata os. Slika tako razloži uganko z začetka brez formul za rešitve. Načrtovalci regulacij jo imenujejo **diagram lege korenov**.

## Drugače: Uporaba v stroki

- **Telekomunikacije.** Butterworthov nizkoprepustni filter tretjega reda ima normiran polinom $\lambda^3 + 2\lambda^2 + 2\lambda + 1 = (\lambda+1)(\lambda^2+\lambda+1)$. Vse ničle ležijo v levi polravnini, enakomerno razporejene po krožnici s polmerom $1$. Prav ta razporeditev da najbolj raven prepustni pas.
- **Energetika.** Zveza med turbino, regulatorjem in generatorjem je sistem višjega reda. Preveliko ojačenje regulatorja frekvence povzroči nihanje moči v omrežju, čeprav je vsak del zase stabilen.
- **Mehatronika.** Navitje motorja, vrtilna hitrost in zasuk prispevajo vsak po en red. Načrtovalec izbere ojačenja tako, da ničle pristanejo na želenih mestih, kot v Primeru 1.
- **Elektronika.** Ojačevalnikom namerno dodajo počasen člen (frekvenčna kompenzacija), da ničle ne uidejo v desno polravnino.

## Drugače: Bolj natančno

**Povezava z Laplaceovo transformacijo.** Pri ničelnih začetnih pogojih preslika enačbo $P(D)y = f$ v $P(s)Y(s) = F(s)$. Prenosna funkcija je zato $H(s) = \frac{1}{P(s)}$: ničle karakterističnega polinoma so natanko njeni **poli**. Po obratni transformaciji dobimo konvolucijo

$$y(t) = \int_0^t g(t-\tau)f(\tau)\,d\tau.$$

Impulzni odziv $g$ je rešitev homogene enačbe z $g(0) = \cdots = g^{(n-2)}(0) = 0$ in $g^{(n-1)}(0) = 1$. Pri treh RC-členih je $g = \frac{t^2}{2}e^{-t}$. Formula deluje za vsako zvezno desno stran in je variacija konstant v zgoščeni obliki.

**Liouvillova formula.** Za $n$ rešitev homogene enačbe velja $W' = -a_{n-1}(t)W$, torej

$$W(t) = W(t_0)\,e^{-\int_{t_0}^{t}a_{n-1}(\tau)\,d\tau}.$$

Eksponentna funkcija ni nikoli nič, kar še enkrat pokaže, da je $W$ bodisi povsod nič bodisi nikjer.

**Koliko ojačenja prenese $n$ členov?** Za $n \geq 3$ enakih členov je meja $K = \frac{1}{\cos^n(\pi/n)}$. Za $n = 3$ da $8$, za $n = 4$ da $4$, z večanjem $n$ pa se bliža $1$. Pri $n = 2$ je $\cos\frac{\pi}{2} = 0$, zato končne meje ni.

## Preveri se

? Homogena enačba petega reda ima zvezne koeficiente na $\mathbb{R}$. Katera trditev je pravilna?
- Vsakih pet njenih rešitev tvori bazo prostora rešitev.
~ Rešitve morajo biti linearno neodvisne. Rešitve $y_1, 2y_1, 3y_1, \ldots$ ne tvorijo baze.
+ Prostor njenih rešitev ima razsežnost $5$, eno rešitev določi pet začetnih vrednosti v isti točki.
- Rešitev je enolično določena z vrednostjo $y(0)$.
~ To velja pri prvem redu. Pri petem potrebuješ še $y'(0)$, $y''(0)$, $y'''(0)$ in $y^{(4)}(0)$.
> Red enačbe je enak razsežnosti prostora rešitev in številu začetnih pogojev.

? Odmik hitrosti elektromotorja ustreza enačbi $y''' + 6y'' + 11y' + 6y = 7e^{-t}$. Partikularna rešitev je $y_p = Ate^{-t}$. Vpiši $A$.
= 3,5 | 0,01
~ 7 | Koeficienta nisi delil s $P'(-1)$.
~ 0,29 | Vstavil si $\mu = 1$ namesto $\mu = -1$ in dobil $\frac{7}{24}$. Predznak eksponenta je pomemben.
> $P(-1) = 0$, zato je potreben faktor $t$. $P'(\lambda) = 3\lambda^2 + 12\lambda + 11$, $P'(-1) = 2$ in $A = \frac{7}{2} = 3{,}5$.

? Študent rešuje $y^{(4)} + 8y'' + 16y = 0$. (1) $\lambda^4 + 8\lambda^2 + 16 = 0$. (2) $(\lambda^2+4)^2 = 0$. (3) $\lambda = \pm2i$. (4) $y = C_1\cos 2t + C_2\sin 2t$. Kje je napaka?
- V koraku (2): polinom se ne da tako razstaviti.
~ Razcep je pravilen: $(\lambda^2+4)^2 = \lambda^4 + 8\lambda^2 + 16$.
- V koraku (3): ničli bi morali biti $\pm2$.
~ Iz $\lambda^2 = -4$ sledi $\lambda = \pm2i$. Realni ničli bi dala enačba $\lambda^2 = 4$.
+ V koraku (4): par je dvojen, manjkata člena $t\cos 2t$ in $t\sin 2t$.
> Enačba četrtega reda potrebuje štiri konstante: $y = (C_1 + C_3t)\cos 2t + (C_2 + C_4t)\sin 2t$.

? Na sliki sta odziva dveh verig RC-členov na kratek sunek. Katera krivulja reši $(D+1)^3y = 0$, ne pa tudi $(D+1)^2y = 0$?
:::risba graf
opis: Dve krivulji od t = 0 do 8 ms, obe se začneta v izhodišču. Krivulja A takoj strmo naraste in doseže vrh 0,37 pri t = 1. Krivulja B se začne vodoravno in doseže vrh 0,27 pri t = 2.
x: 0 .. 8 | 1 | t [ms]
y: 0 .. 0,5 | 0,1 | y
f: x*e^(-x) | modra
f: x^2/2*e^(-x) | oranžna črtkano
napis: 1,2; 0,41 | A | sredina | modra
napis: 3,3; 0,25 | B | sredina | oranžna
:::
- Krivulja A, ker hitreje naraste.
~ Hiter začetek pomeni neničelni $y'(0)$. To je $te^{-t}$, ki reši že enačbo drugega reda.
+ Krivulja B, ker se začne z vodoravno tangento.
- Nobena, ker rešitev z ničlo $-1$ lahko samo pada.
~ To velja le za $e^{-t}$. Faktorja $t$ in $t^2$ povzročita, da rešitev najprej naraste.
> A je $te^{-t}$ z vrhom pri $t = 1$, B je $\frac{t^2}{2}e^{-t}$ z vrhom pri $t = 2$. Če bi B rešila enačbo drugega reda, bi bila zaradi $y(0) = y'(0) = 0$ ves čas nič.

? Ojačevalnik s tremi enakimi, ločenimi RC-členi v negativni povratni zvezi ima $K = 10$ in moteče niha. Kateri ukrep nihanje zanesljivo odpravi?
- Ojačenje povečamo na $K = 20$, da zanka odmike močneje popravi.
~ Močnejša zanka ničli potisne še bolj v desno polravnino, nihanje narašča hitreje.
- Dodamo četrti enak RC-člen, da se signal bolj zgladi.
~ Dodaten člen poveča zakasnitev. Meja se zniža z $8$ na $4$.
+ Ojačenje zmanjšamo na $K = 5$.
> Zanka s tremi enakimi členi je stabilna natanko za $K < 8$. Pri $K = 5$ vse ničle ležijo v levi polravnini in odmik zamre.

<<RACUN
enako: (x+3)*(x^2+3) | x^3+3*x^2+3*x+9
enako: (x+1)*(x+2)*(x+3) | x^3+6*x^2+11*x+6
resi: a+b+c=0, -a-2*b-3*c=0, a+4*b+9*c=2 | a, b, c | a=1, b=-2, c=1
enako: e^(-t)*(1-e^(-t))^2 | e^(-t)-2*e^(-2*t)+e^(-3*t)
vrednost: 4/27 | 0.148
vrednost: 6-6*e^(-3)*8.5 | 3.46
vrednost: 6*(1-e^(-3)) | 5.70
enako: (x+1)*(x^2+4) | x^3+x^2+4*x+4
resi: 2+a+b=0, 2-a+2*c=0, -4+a-4*b=0 | a, b, c | a=-4/5, b=-6/5, c=-7/5
vrednost: sqrt(1.2^2+1.4^2) | 1.84
enako: (x+2)^2*(x^2+9) | x^4+4*x^3+13*x^2+36*x+36
odvod: ln(1/cos(t)+tan(t))-t*cos(t)+sin(t)*ln(cos(t)) | t | t*sin(t)+cos(t)*ln(cos(t))
vrednost: 1+ln(2+sqrt(3))-pi/6-sqrt(3)/2*ln(2) | 1.193
enako: (x^2+1)*(x^2+4*x+5) | (x+1)^4+4
vrednost: 1000/(2*pi) | 159.155
vrednost: 1000*sqrt(3)/(2*pi) | 275.664
vrednost: 2*pi/sqrt(3) | 3.63
enako: (x+1)*(x^2+x+1) | x^3+2*x^2+2*x+1
enako: (x^2+4)^2 | x^4+8*x^2+16
>>

:::simboli
y | iskana funkcija (izhodna napetost ali odmik) | | | v vsakem primeru je količina opisana
t | čas | | | v primerih v ms ali s
n | red enačbe | | – |
a_0, a_1, a_{n-1} | koeficienti enačbe | | |
f | desna stran enačbe | | |
L | leva stran enačbe kot linearni operator | L[y] = f | | v Primeru 3 induktivnost v H
C | kapacitivnost kondenzatorja | | F |
e | osnova naravnega logaritma | | – |
i | imaginarna enota | i^2 = -1 | – |
d | znak za diferencial | | |
D | operator odvajanja po času | D[y] = y' | |
u_1, u_2, u_3 | odmiki napetosti na treh kondenzatorjih | | V |
K | ojačenje zanke | K = \kappa^3 | – |
\kappa | koren ojačenja zanke | | – | tretji koren pri treh členih, četrti pri štirih
y_h | splošna rešitev homogene enačbe | y_h = C_1y_1 + \cdots + C_ny_n | |
y_p | partikularna rešitev | L[y_p] = f | |
y_1, y_2, y_3, y_n | rešitve homogene enačbe v bazi | | |
C_1, C_2, C_3, C_n | konstante splošne rešitve | | | pri variaciji konstant so funkcije časa
W | determinanta Wronskega | | |
\lambda | ničla karakterističnega polinoma | P(\lambda) = 0 | |
\lambda_1, \lambda_2, \lambda_3, \lambda_{2,3} | posamezne ničle karakterističnega polinoma | | |
P | karakteristični polinom | | |
u | funkcija ob eksponentnem faktorju ali izhodna napetost | | | v primerih izhodna napetost v V
Q | polinom z neznanimi koeficienti | | | pri dokazu preostali faktor polinoma $P$
s | večkratnost števila $\mu$ kot ničle | | – | pri Laplaceovi transformaciji spremenljivka
\mu | eksponent desne strani | | |
B | koeficient desne strani | f = Be^{\mu t} | |
\varphi | odmik zasuka | | rad |
\omega_0 | lastna krožna frekvenca LC-filtra | \omega_0^2 = \frac{1}{LC} | rad/s |
w | napetost za LC-filtrom | u' + u = w | V |
v | vhodna napetost | | V |
A | koeficient resonančnega nastavka | | |
g | impulzni odziv | | |
\tau | integracijska spremenljivka | | |
t_0 | začetni čas | | |
\alpha | realni del ničle (hitrost zamiranja ali naraščanja) | | |
\beta | imaginarni del ničle (krožna frekvenca) | | |
m | večkratnost ničle | | – |
:::
