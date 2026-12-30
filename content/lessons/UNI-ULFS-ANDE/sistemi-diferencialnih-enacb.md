---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Podjetji A in B sta druga drugi glavni kupec. Naj $x$ in $y$ pomenita, za koliko milijonov evrov letni prihodki enega in drugega odstopajo od načrta. Vsako podjetje zase je zgled umirjenosti: brez partnerja bi odstopanje izginjalo po zakonu $x' = -x$ oziroma $y' = -y$ (čas je v letih). Ker pa A prodaja B in obratno, uspeh enega poveča naročila pri drugem:

$$x' = -x + 2y$$

$$y' = 2x - y$$

Danes je A nad načrtom za $3$ milijone, B le za $1$ milijon. Kaj pričakuješ čez pet let? Se bosta odstopanji umirili, saj se vsako zase umirja? Bo A obdržal trikratno prednost?

Obe naravni napovedi sta napačni. Odstopanji **naraščata**, prednost podjetja A pa skoraj izgine: po enem letu sta vrednosti $5{,}49$ in $5{,}39$, po dveh letih se ujemata že na dve decimalki. Umirjena dela sta skupaj sestavila neumirjeno celoto.

Take povezave srečaš povsod, kjer se več količin spreminja hkrati: pri zaporednih bazenih čistilne naprave, sklopljenih masah v stroju, planetih ali parametrih modela med učenjem. Enačbe ne moremo rešiti vsake posebej, ker v prvi nastopa neznanka druge. Reševali jih bomo skupaj, kot **sistem**.

## Razlaga

**1. Trije poskusi.** Preden iščemo pravilo, preizkusimo tri različne začetke zgornjega sistema.

*Poskus 1: enak začetek $(1, 1)$.* Če je $y = x$, obe enačbi povesta isto: $x' = -x + 2x = x$. Odstopanji ostaneta enaki in rasteta kot $e^t$.

*Poskus 2: nasproten začetek $(1, -1)$.* Če je $y = -x$, obe enačbi povesta $x' = -x - 2x = -3x$. Odstopanji ostaneta nasprotni in hitro izginjata kot $e^{-3t}$.

*Poskus 3: začetek $(3, 1)$.* Ta ne sodi v nobeno od obeh skupin, je pa njuna vsota: $(3, 1) = 2\cdot(1, 1) + 1\cdot(1, -1)$. Preverimo, ali smemo sešteti tudi rešitvi:

$$x = 2e^t + e^{-3t}$$

$$y = 2e^t - e^{-3t}$$

Odvod prve je $2e^t - 3e^{-3t}$, izraz $-x + 2y$ pa da isto. Tudi druga enačba se izide.

| $t$ [leta] | $x$ | $y$ |
|---|---|---|
| $0$ | $3{,}00$ | $1{,}00$ |
| $0{,}5$ | $3{,}52$ | $3{,}07$ |
| $1$ | $5{,}49$ | $5{,}39$ |
| $2$ | $14{,}78$ | $14{,}78$ |

:::risba graf
opis: Ravnina z osema x in y. Črtkani premici y = x in y = −x sta posebni smeri. Pot z začetkom (3, 1) se najprej hitro približa premici y = x, nato ob njej odhaja desno gor proti (4,99; 4,85). Zrcalna pot se začne v (1, 3) in se isti premici približa z druge strani.
x: -1 .. 5 | 1 | x
y: -1 .. 5 | 1 | y
enako: da
črta: -1; -1 -> 5; 5 | siva črtkano
črta: -1; 1 -> 1; -1 | siva črtkano
črta: 3,00; 1,00 -> 2,96; 1,29 -> 2,95; 1,56 -> 2,98; 1,81 -> 3,03; 2,06 -> 3,11; 2,29 -> 3,21; 2,53 -> 3,33; 2,76 -> 3,47; 3,00 -> 3,63; 3,23 -> 3,81; 3,48 -> 4,01; 3,73 -> 4,22; 3,99 -> 4,46; 4,27 -> 4,71; 4,55 -> 4,99; 4,85 | modra debelo
črta: 1,00; 3,00 -> 1,29; 2,96 -> 1,56; 2,95 -> 1,81; 2,98 -> 2,06; 3,03 -> 2,29; 3,11 -> 2,53; 3,21 -> 2,76; 3,33 -> 3,00; 3,47 -> 3,23; 3,63 -> 3,48; 3,81 -> 3,73; 4,01 -> 3,99; 4,22 -> 4,27; 4,46 -> 4,55; 4,71 -> 4,85; 4,99 | oranžna
točka: 3; 1 | (3, 1) | desno | modra
točka: 1; 3 | (1, 3) | levo | oranžna
:::

Ravnini z osema $x$ in $y$ rečemo **fazna ravnina**, krivulji, po kateri potuje točka $(x(t), y(t))$, pa **trajektorija**.

Vzorec: obstajata dve posebni smeri. Če začneš na njiju, na njiju ostaneš, vsota obeh gibanj pa opiše vse drugo. V aplikaciji to preizkusi: pusti začetek $(3, 1)$ in povečuj čas. Kateri del se daljša in kateri krajša? Nato poišči začetek, pri katerem se umirita obe odstopanji.

:::skica dve-smeri/razstavitev
opis: Interaktivna skica. Fazna ravnina podjetij A in B; učenec premika začetek (na začetku (3, 1)) in čas (na začetku 0,3 leta). Začetek se razstavi na dela ob (1, 1) in ob (1, −1). Prvi zraste z 2 na 2,70, drugi se skrči z 1 na 0,41, vsota je točka (3,11; 2,29) na trajektoriji. Obe odstopanji se umirita samo, če je začetek na premici y = −x.
:::

Zdaj posebni smeri poimenujmo.

:::premisli
Kaj bi se zgodilo, če bi podjetji začeli v $(-2, 1)$? Bosta odstopanji na koncu pozitivni ali negativni? Razstavi začetek na obe posebni smeri.
---
Iz $a(1, 1) + b(1, -1) = (-2, 1)$ dobimo $a = -\frac12$, $b = -\frac32$. Del z $e^{-3t}$ izgine, ostane $-\frac12e^t$. Obe odstopanji sta na koncu negativni, čeprav je B začel nad načrtom. Odloča predznak vsote $x + y$ na začetku.
:::

**2. Matrični zapis.** Neznanki zložimo v vektor, koeficiente v tabelo števil oziroma **matriko**. Vrstica matrike krat stolpec da desno stran ustrezne enačbe:

$$\begin{pmatrix} x' \\ y' \end{pmatrix} = \begin{pmatrix} -1 & 2 \\ 2 & -1 \end{pmatrix}\begin{pmatrix} x \\ y \end{pmatrix}.$$

**Definicija.** **Linearni sistem** diferencialnih enačb prvega reda je

$$\vec x\,'(t) = A(t)\,\vec x(t) + \vec f(t),$$

kjer je $\vec x = (x_1, \ldots, x_n)$ vektor neznanih funkcij, $A(t)$ matrika $n \times n$ in $\vec f$ dana vektorska funkcija. Če je $\vec f = \vec 0$, je sistem **homogen**. **Začetni problem** doda pogoj $\vec x(t_0) = \vec x_0$.

**Izrek (obstoj in enoličnost).** Če so vsi elementi $A(t)$ in $\vec f(t)$ zvezni na intervalu $I$ in je $t_0 \in I$, ima začetni problem za vsak $\vec x_0$ natanko eno rešitev, definirano na celem $I$.

Zato potrebujemo natanko $n$ začetnih podatkov, enega za vsako neznanko. Pri konstantni matriki in konstantni desni strani iz enoličnosti sledi še, da se različne trajektorije v fazni ravnini ne sekajo.

**3. Zgradba rešitev.** Vsota rešitev homogenega sistema in njihov večkratnik sta spet rešitvi, ker sta odvajanje in množenje z matriko linearni.

**Izrek.** Naj bodo $\vec x_1(t), \ldots, \vec x_n(t)$ rešitve homogenega sistema z zveznimi koeficienti na $I$. Če so vektorji $\vec x_1(t_0), \ldots, \vec x_n(t_0)$ linearno neodvisni v eni točki $t_0$, so neodvisni v vsaki točki, splošna rešitev pa je $\vec x = C_1\vec x_1 + \cdots + C_n\vec x_n$.

**Dokaz.** Recimo, da so vektorji v neki točki $t_1$ odvisni: $\sum C_i\vec x_i(t_1) = \vec 0$, ne vsi $C_i$ nič. Vsota $\sum C_i\vec x_i(t)$ je rešitev, ki je v $t_1$ enaka $\vec 0$. Taka je tudi ničelna rešitev, zato je po enoličnosti vsota nič povsod, tudi v $t_0$. To je protislovje. Za drugi del vzemimo poljubno rešitev $\vec x$. Ker $n$ neodvisnih vektorjev razpenja $\mathbb{R}^n$, lahko $\vec x(t_0)$ zapišemo kot $\sum C_i\vec x_i(t_0)$. Po enoličnosti velja enakost za vse $t$. $\square$

Matrika $\Phi(t)$, ki ima te rešitve za stolpce, je **fundamentalna matrika**. Splošna rešitev je potem $\Phi(t)\vec C$.

**4. Posebne smeri dobijo ime.** Pri konstantni $A$ poskusimo z rešitvijo, ki ostane na eni smeri: $\vec x = \vec v\,e^{\lambda t}$, $\vec v \neq \vec 0$. Vstavimo in krajšamo $e^{\lambda t}$:

$$A\vec v = \lambda\vec v.$$

**Definicija.** Število $\lambda$ je **lastna vrednost** matrike $A$, neničelni vektor $\vec v$ pa njen **lastni vektor**, če velja $A\vec v = \lambda\vec v$.

Matrika lastni vektor le raztegne. Enačba $(A - \lambda I)\vec v = \vec 0$ ima neničelno rešitev natanko tedaj, ko je $\det(A - \lambda I) = 0$. Za matriko $2 \times 2$ z elementi $a, b$ v prvi in $c, d$ v drugi vrstici je to

$$\lambda^2 - (a+d)\lambda + (ad - bc) = 0.$$

Vsota $a + d$ je **sled**, $ad - bc$ pa **determinanta**. Pri podjetjih je sled $-2$ in determinanta $-3$, zato $\lambda^2 + 2\lambda - 3 = (\lambda-1)(\lambda+3)$. Dobimo ravno $1$ in $-3$ iz poskusov.

**Izrek.** Če ima $A$ $n$ linearno neodvisnih lastnih vektorjev $\vec v_1, \ldots, \vec v_n$ z lastnimi vrednostmi $\lambda_1, \ldots, \lambda_n$, je splošna rešitev homogenega sistema

$$\vec x = C_1\vec v_1e^{\lambda_1t} + \cdots + C_n\vec v_ne^{\lambda_nt}.$$

To sledi iz prejšnjega izreka: vsak člen je rešitev, pri $t = 0$ pa dobimo neodvisne vektorje $\vec v_i$. Pogoj je gotovo izpolnjen, če so vse lastne vrednosti različne.

**5. Kompleksni par.** Pri $\lambda = \alpha \pm i\beta$ vzamemo lastni vektor $\vec v = \vec p + i\vec q$ za $\alpha + i\beta$. Realni in imaginarni del rešitve $\vec v\,e^{\lambda t}$ sta realni rešitvi:

$$\vec x_1 = e^{\alpha t}(\vec p\cos\beta t - \vec q\sin\beta t)$$

$$\vec x_2 = e^{\alpha t}(\vec p\sin\beta t + \vec q\cos\beta t)$$

**6. Dvojna lastna vrednost z eno samo smerjo.** Pri matriki $2 \times 2$ takrat manjka druga rešitev. Poiščemo jo v obliki

$$\vec x_2 = e^{\lambda t}(t\vec v + \vec w)$$

$$(A - \lambda I)\vec w = \vec v$$

Preverimo: $\vec x_2\,' = e^{\lambda t}(\lambda t\vec v + \lambda\vec w + \vec v)$, na drugi strani pa je $A\vec x_2 = e^{\lambda t}(\lambda t\vec v + A\vec w)$. Izraza sta enaka natanko tedaj, ko je $A\vec w = \lambda\vec w + \vec v$.

**7. Enačba višjega reda je sistem v preobleki.** Pri nihalu $y'' + py' + qy = f(t)$ stanje določata lega in hitrost. Vzemimo ju za neznanki: $x_1 = y$, $x_2 = y'$. Potem je $x_1' = x_2$, iz enačbe pa sledi $x_2' = -qx_1 - px_2 + f$. V splošnem naredimo enako z vsemi odvodi do reda $n-1$.

**Izrek (prevedba).** Enačba $y^{(n)} + a_{n-1}y^{(n-1)} + \cdots + a_0y = f(t)$ je z $x_1 = y$, $x_2 = y'$, …, $x_n = y^{(n-1)}$ enakovredna sistemu

$$x_1' = x_2$$

$$x_2' = x_3$$

in tako naprej do zadnje enačbe

$$\begin{aligned} x_n' = {} & -a_0x_1 - a_1x_2 - \cdots \\ & - a_{n-1}x_n + f(t). \end{aligned}$$

**Dokaz.** Če $y$ reši enačbo, tako definirane funkcije po konstrukciji rešijo sistem. Obratno: prvih $n-1$ enačb pove, da je $x_2 = x_1'$, $x_3 = x_1''$, …, $x_n = x_1^{(n-1)}$. Zadnja enačba je potem ravno prvotna enačba za $y = x_1$. $\square$

Pri $n = 2$ ima matrika vrstici $(0, 1)$ in $(-q, -p)$, sled $-p$ in determinanto $q$. Lastne vrednosti rešijo $\lambda^2 + p\lambda + q = 0$: to je karakteristična enačba, ki jo že poznaš. Lastni vektor za $\lambda$ je $(1, \lambda)$, saj je pri $y = e^{\lambda t}$ odvod $\lambda$-krat večji.

Prevedba deluje tudi za **nelinearne** enačbe. Nihalo $\varphi'' = -\frac{g}{l}\sin\varphi$ postane $x_1' = x_2$, $x_2' = -\frac{g}{l}\sin x_1$. Večina računalniških reševalnikov zahteva prav to obliko.

*Obratna pot* je **eliminacija**: iz prve enačbe sistema $2 \times 2$ izrazimo $y$ (če je $b \neq 0$), ga vstavimo v drugo in dobimo enačbo drugega reda za $x$.

:::premisli
Dve masi na vzmeteh opišeta dve enačbi drugega reda. Koliko enačb prvega reda ima enakovreden sistem in zakaj ne samo dveh?
---
Štiri. Stanje vsake mase določata lega **in** hitrost, zato potrebujemo dve novi neznanki na maso. Z dvema legama samima prihodnosti ne moreš napovedati: ista lega se lahko nadaljuje v levo ali v desno.
:::

**8. Nehomogeni sistem.** Tako kot pri eni enačbi je $\vec x = \vec x_h + \vec x_p$.

- Če je $\vec f = \vec b$ konstanta in $\det A \neq 0$, je partikularna rešitev **ravnovesje** $\vec x^*$, kjer je $A\vec x^* + \vec b = \vec 0$.
- Če je $\vec f = \vec g\,e^{\mu t}$ in $\mu$ **ni** lastna vrednost, vzamemo $\vec x_p = \vec w\,e^{\mu t}$ in dobimo $(A - \mu I)\vec w = -\vec g$.
- V splošnem velja **variacija konstant**. Nastavek $\Phi(t)\vec C(t)$ da $\Phi'\vec C + \Phi\vec C\,' = A\Phi\vec C + \vec f$. Ker je $\Phi' = A\Phi$, ostane $\Phi\vec C\,' = \vec f$, torej

$$\vec x_p = \Phi(t)\int \Phi^{-1}(t)\vec f(t)\,dt.$$

**9. Kam gre rešitev?** Ravnovesje $\vec 0$ homogenega sistema s konstantno matriko je **asimptotsko stabilno**, če gredo vse rešitve proti njemu. To velja natanko tedaj, ko imajo vse lastne vrednosti negativen realni del. Za $2 \times 2$ je pogoj preprost: sled $< 0$ in determinanta $> 0$.

| Lastne vrednosti | Fazni portret |
|---|---|
| realni, $\lambda_1\lambda_2 > 0$ | vozel |
| realni, $\lambda_1\lambda_2 < 0$ | sedlo |
| $\alpha \pm i\beta$, $\alpha \neq 0$ | spirala |
| $\pm i\beta$ | središče |

**Fazni portret** je slika značilnih trajektorij. Pri vozlu se rešitve ravnovesju bližajo ali od njega bežijo brez kroženja, pri spirali ob tem krožijo. Sedlo je vedno nestabilno. Pri središču so trajektorije sklenjene krivulje. Podjetji iz uvoda imata sedlo: ena smer se umirja, druga beži. Ker je determinanta $-3$ negativna, negativna sled ne pomaga.

## Rešeni primeri

### Primer 1: blažilnik kot sistem

Masa $2\,\mathrm{kg}$ v stroju je na vzmeti $600\,\mathrm{N/m}$ in blažilniku $80\,\mathrm{N\,s/m}$. Nanjo deluje stalna sila $30\,\mathrm{N}$. Na začetku je odmaknjena za $0{,}02\,\mathrm{m}$ in miruje. Prevedi enačbo gibanja na sistem, določi lastne vrednosti in ravnovesno lego.

**Podatki:** $m = 2\,\mathrm{kg}$, $k = 600\,\mathrm{N/m}$, $c = 80\,\mathrm{N\,s/m}$, $F = 30\,\mathrm{N}$, $y(0) = 0{,}02\,\mathrm{m}$, $y'(0) = 0$
**Iščemo:** sistem z začetnim pogojem, lastne vrednosti, ravnovesje

:::formula
$my'' + cy' + ky = F$; $x_1 = y$, $x_2 = y'$
:::

**Rešitev:**

1. Najprej delimo z maso, da je vodilni koeficient $1$: $y'' + 40y' + 300y = 15$.
2. Novi neznanki sta $x_1 = y$ (lega) in $x_2 = y'$ (hitrost). Dobimo $x_1' = x_2$ in $x_2' = -300x_1 - 40x_2 + 15$.
3. Začetni pogoj je $x_1(0) = 0{,}02$, $x_2(0) = 0$.
4. Sled je $-40$, determinanta $300$:

   $$\begin{aligned} & \lambda^2 + 40\lambda + 300 \\ & = (\lambda+10)(\lambda+30). \end{aligned}$$

   Lastni vrednosti sta $-10\,\mathrm{s^{-1}}$ in $-30\,\mathrm{s^{-1}}$.
5. V ravnovesju sta oba odvoda nič: $x_2 = 0$ in $x_1 = \frac{15}{300} = 0{,}05\,\mathrm{m}$.
6. Odgovor: masa se brez nihanja (realni negativni lastni vrednosti, stabilen vozel) približa legi $5\,\mathrm{cm}$.

### Primer 2: dva bazena čistilne naprave

V bazen 1 ($1000\,\mathrm{m^3}$) priteka $2000\,\mathrm{m^3}$ vode na dan z $5\,\mathrm{g/m^3}$ nitrata. Iz njega teče $3000\,\mathrm{m^3}$ na dan v bazen 2 ($1500\,\mathrm{m^3}$). Od tam se $1000\,\mathrm{m^3}$ na dan vrača v bazen 1, $2000\,\mathrm{m^3}$ pa odteka v reko. V bazenu 2 bakterije ustvarijo še $6\,\mathrm{kg}$ nitrata na dan. Po okvari sta koncentraciji $9$ in $8\,\mathrm{g/m^3}$. Kako se spreminjata in kdaj je v reki največ nitrata?

**Podatki:** $V_1 = 1000\,\mathrm{m^3}$, $V_2 = 1500\,\mathrm{m^3}$, pretoki $2000$, $3000$ in $1000\,\mathrm{m^3}$ na dan, dotok $5\,\mathrm{g/m^3}$, nastajanje $6000\,\mathrm{g}$ na dan, $c_1(0) = 9$, $c_2(0) = 8\,\mathrm{g/m^3}$
**Iščemo:** $c_1(t)$, $c_2(t)$ in čas največje $c_2$

:::formula
Masna bilanca: $V\,c' = $ dotok mase $-$ odtok mase $+$ nastajanje; nato $\vec c = \vec c^* + C_1\vec v_1e^{\lambda_1t} + C_2\vec v_2e^{\lambda_2t}$
:::

**Rešitev:**

1. Bilanca prvega bazena:

   $$\begin{aligned} 1000c_1' = {} & 2000 \cdot 5 \\ & + 1000c_2 \\ & - 3000c_1, \end{aligned}$$

   torej $c_1' = -3c_1 + c_2 + 10$.
2. Bilanca drugega:

   $$\begin{aligned} 1500c_2' = {} & 3000c_1 - 3000c_2 \\ & + 6000, \end{aligned}$$

   torej $c_2' = 2c_1 - 2c_2 + 4$.
3. Ravnovesje: iz druge enačbe je $c_2 = c_1 + 2$, iz prve $2c_1 = 12$. Dobimo $c_1^* = 6$ in $c_2^* = 8$.
4. Sled je $-5$, determinanta $6 - 2 = 4$:

   $$\begin{aligned} & \lambda^2 + 5\lambda + 4 \\ & = (\lambda+1)(\lambda+4). \end{aligned}$$

   Lastni vrednosti sta $-1$ in $-4$ na dan.
5. Za $\lambda = -1$: $-2v_1 + v_2 = 0$, vektor $(1, 2)$. Za $\lambda = -4$: $v_1 + v_2 = 0$, vektor $(1, -1)$.
6. Začetni **odmik od ravnovesja** je

   $$\begin{aligned} (3, 0) = {} & 1\cdot(1, 2) \\ & + 2\cdot(1, -1). \end{aligned}$$

   Zato je $c_1 = 6 + e^{-t} + 2e^{-4t}$ in $c_2 = 8 + 2e^{-t} - 2e^{-4t}$.
7. $c_2' = -2e^{-t} + 8e^{-4t} = 0$ da $e^{3t} = 4$, torej $t = \frac{\ln 4}{3} \approx 0{,}462$ dneva, približno $11$ ur. Takrat je $c_2 \approx 8{,}94\,\mathrm{g/m^3}$.
8. Odgovor: koncentraciji se vrneta na $6$ in $8\,\mathrm{g/m^3}$. Koncentracija v drugem bazenu je na začetku že enaka ravnovesni, a vseeno naraste do $8{,}94\,\mathrm{g/m^3}$, ker onesnaženje pride z zamudo.

### Primer 3: hlajenje reaktorja (izpitna raven)

V reaktorju se zaradi reakcije, ki oddaja toploto, vsako odstopanje temperature $x$ samo povečuje. Hladilni ventil ga popravlja: njegov učinek $y$ sledi temperaturi z zamudo. Oba merimo v kelvinih, čas v minutah. Po zagonu deluje še motnja $e^{-2t}$:

$$x' = x - 2y + e^{-2t}$$

$$y' = 5x - 5y$$

Na začetku je $x = 3$, ventil je zaprt, $y = 0$. Poišči rešitev in ugotovi, ali hlajenje reaktor umiri.

**Podatki:** zgornji sistem, $x(0) = 3\,\mathrm{K}$, $y(0) = 0$
**Iščemo:** $x(t)$, $y(t)$ in stabilnost

:::formula
$\det(A - \lambda I) = 0$; pri $\lambda = \alpha + i\beta$ in $\vec v = \vec p + i\vec q$ realni rešitvi iz točke 5; $\vec x_p = \vec w\,e^{-2t}$
:::

**Rešitev:**

1. Sled je $1 - 5 = -4$, determinanta $-5 + 10 = 5$. Iz $\lambda^2 + 4\lambda + 5 = 0$ sledi $\lambda = -2 \pm i$. Realni del je negativen, zato je sistem s hlajenjem stabilen. Brez ventila bi veljalo $x' = x + e^{-2t}$ in temperatura bi pobegnila.
2. Lastni vektor za $-2 + i$: iz $(3 - i)v_1 - 2v_2 = 0$ vzamemo $\vec v = (2, 3 - i)$. Torej $\vec p = (2, 3)$ in $\vec q = (0, -1)$.
3. Realni rešitvi sta

   $$\begin{aligned} \vec x_1 = e^{-2t}(& 2\cos t,  \\ & 3\cos t + \sin t) \end{aligned}$$

   $$\begin{aligned} \vec x_2 = e^{-2t}(& 2\sin t,  \\ & 3\sin t - \cos t) \end{aligned}$$
4. Število $-2$ ni lastna vrednost (ta je $-2 \pm i$), zato zadošča $\vec x_p = (w_1, w_2)e^{-2t}$. Vstavimo: $3w_1 - 2w_2 = -1$ in $5w_1 - 3w_2 = 0$.
5. Rešitev tega sistema je $w_1 = 3$, $w_2 = 5$.
6. Začetni pogoj uporabimo na celotni rešitvi: $2C_1 + 3 = 3$ da $C_1 = 0$. Iz $3C_1 - C_2 + 5 = 0$ sledi $C_2 = 5$.
7. Dobimo

   $$x = (3 + 10\sin t)e^{-2t}$$

   $$\begin{aligned} y = (& 5 + 15\sin t \\ & - 5\cos t)e^{-2t} \end{aligned}$$
8. Preizkus v $t = 0$: iz enačbe je $x'(0) = 3 - 0 + 1 = 4$, iz rešitve $10 - 6 = 4$.
9. Odgovor: temperatura najprej še naraste (na okoli $3{,}34\,\mathrm{K}$ po $0{,}19$ minute, ker ventil zamuja), nato gresta obe količini proti nič. Hlajenje reaktor umiri.

### Primer 4 – zdaj ti: najstrmejši spust

Pri učenju modela iščemo parametra $x$, $y$, ki dasta najmanjšo napako $E = x^2 + xy + y^2$. **Najstrmejši spust** ju premika v smeri najhitrejšega padanja: $x' = -\frac{\partial E}{\partial x}$, $y' = -\frac{\partial E}{\partial y}$. Znak $\frac{\partial E}{\partial x}$ pomeni odvod po $x$, pri katerem $y$ obravnavamo kot konstanto. Začnemo v $(4, 0)$. Po kateri smeri se bližamo minimumu $(0, 0)$?

**Podatki:** $E = x^2 + xy + y^2$, $x(0) = 4$, $y(0) = 0$, čas brez enote
**Iščemo:** $x(t)$, $y(t)$ in smer približevanja

:::formula
$x' = -2x - y$, $y' = -x - 2y$; $\vec x = C_1\vec v_1e^{\lambda_1t} + C_2\vec v_2e^{\lambda_2t}$
:::

**Rešitev:**

1. Sled je $-4$, determinanta $4 - 1 = 3$, zato je

   $$\begin{aligned} & \lambda^2 + 4\lambda + 3 \\ & = (\lambda+1)(\lambda+3). \end{aligned}$$
2. Za $\lambda = -1$ je $\vec v_1 = (1, -1)$, za $\lambda = -3$ je $\vec v_2 = (1, 1)$.
3. Določi konstanti in presodi, kateri člen ostane zadnji:

:::premisli
Kakšna je rešitev in po kateri smeri pride točka v minimum?
---
$C_1 + C_2 = 4$ in $-C_1 + C_2 = 0$, torej $C_1 = C_2 = 2$. Rešitev je $x = 2e^{-t} + 2e^{-3t}$, $y = -2e^{-t} + 2e^{-3t}$. Člen z $e^{-3t}$ izgine prej, zato se točka minimumu približa vzdolž $(1, -1)$. To je smer, v kateri je $E$ najbolj položna; prav taka smer upočasni učenje.
:::

## Pogoste napake

- **Vsaka enačba zase.** Nekdo iz $x' = -x + 2y$ zapiše $x = Ce^{-t} + 2y$, kot da bi bil $y$ konstanta. Neznanki se spreminjata hkrati, zato ju rešujemo skupaj z lastnimi vektorji ali eliminacijo.
- **Stabilnost po diagonali.** Negativna števila na diagonali še ne pomenijo umirjanja. Uvodni sistem ima na diagonali $-1$ in $-1$, a lastno vrednost $1$. Preveri sled **in** determinanto.
- **Prevedba brez deljenja.** Pri $2y'' + 8y' + 6y = 10$ moraš najprej deliti z $2$. Predpis za zadnjo vrstico velja le pri vodilnem koeficientu $1$; vsi koeficienti dobijo nasprotni predznak.
- **Začetni pogoj brez ravnovesja.** Konstante $C_i$ opisujejo odmik od partikularne rešitve. V Primeru 2 zato razstavimo $(3, 0)$, ne $(9, 8)$.
- **Skalarna konstanta $C$ pri vektorju.** Lastni vektor smeš pomnožiti s številom, ne smeš pa vsake komponente s svojo konstanto. Sistem dveh enačb ima dve konstanti, ne štirih.

## Povzetek

- **Linearni sistem** zapišemo z matriko:

$$\vec x\,' = A\vec x + \vec f$$

- **Začetni pogoj** ima toliko podatkov, kolikor je neznank.
- **Lastni vektor** je smer, na kateri rešitev ostane; **lastna vrednost** pove hitrost rasti.
- **Splošna homogena rešitev** pri $n$ neodvisnih lastnih vektorjih je vsota členov $C_i\vec v_ie^{\lambda_it}$.
- **Kompleksni par** $\alpha \pm i\beta$ da spiralo ali sklenjeno krivuljo.
- **Prevedba** enačbe reda $n$: neznanke so $y, y', \ldots, y^{(n-1)}$.
- **Nehomogeni sistem:** prištej eno partikularno rešitev, npr. ravnovesje.
- **Stabilnost:** vsi realni deli so negativni; pri $2 \times 2$ sled $< 0$ in determinanta $> 0$.

## Za izpit

Znati moraš povedati:

- definicijo linearnega sistema in začetnega problema;
- izrek o obstoju in enoličnosti s pogojem zveznosti;
- izrek o splošni rešitvi iz $n$ neodvisnih rešitev, z dokazom;
- prevedbo enačbe reda $n$ na sistem in dokaz enakovrednosti;
- zakaj je $\vec v\,e^{\lambda t}$ rešitev natanko tedaj, ko je $A\vec v = \lambda\vec v$;
- izpeljavo variacije konstant s fundamentalno matriko.

### Naloga 1

Dva vozička z masama po $1\,\mathrm{kg}$ sta v vrsti. Prvi je z vzmetjo $300\,\mathrm{N/m}$ pritrjen na steno, z drugim ga povezuje vzmet $200\,\mathrm{N/m}$. Trenja ni. Odmika od ravnovesja sta $x$ in $y$. Prvi voziček odmaknemo za $5\,\mathrm{cm}$, drugega držimo v ravnovesni legi, nato oba hkrati spustimo iz mirovanja. (a) Zapiši enačbi gibanja in ju prevedi na sistem prvega reda. (b) Poišči lastni krožni frekvenci. (c) Določi $x(t)$ in $y(t)$.

**Rešitev:**

1. (a) Na prvi voziček delujeta sili $-300x$ in $200(y - x)$, na drugega $-200(y - x)$. Zato je $x'' = -500x + 200y$ in $y'' = 200x - 200y$.
2. Z $x_1 = x$, $x_2 = x'$, $x_3 = y$, $x_4 = y'$ dobimo $x_1' = x_2$, $x_2' = -500x_1 + 200x_3$, $x_3' = x_4$, $x_4' = 200x_1 - 200x_3$. Začetni pogoj je $(5, 0, 0, 0)$ v centimetrih in sekundah.
3. (b) Iščemo nihanje, pri katerem oba vozička nihata enako: $(x, y) = \vec v\cos\omega t$. Vstavimo: $-\omega^2\vec v = M\vec v$, kjer ima $M$ vrstici $(-500, 200)$ in $(200, -200)$. Število $\mu = -\omega^2$ je torej lastna vrednost matrike $M$.
4. Sled je $-700$, determinanta $60000$:

   $$\begin{aligned} & \mu^2 + 700\mu + 60000 \\ & = (\mu+100)(\mu+600). \end{aligned}$$

   Dobimo $\omega_1 = 10\,\mathrm{s^{-1}}$ in $\omega_2 = \sqrt{600} \approx 24{,}5\,\mathrm{s^{-1}}$.
5. Za $\mu = -100$: $-400v_1 + 200v_2 = 0$, vektor $(1, 2)$. Za $\mu = -600$: $100v_1 + 200v_2 = 0$, vektor $(2, -1)$.
6. (c) Ker je začetna hitrost nič, sinusnih členov ni. Iz $a(1, 2) + b(2, -1) = (5, 0)$ dobimo $a = 1$, $b = 2$.
7. Odgovor (v cm): $x = \cos 10t + 4\cos(24{,}5t)$ in $y = 2\cos 10t - 2\cos(24{,}5t)$. Počasno nihanje premika vozička v isto smer, hitro v nasprotni. Sistem štirih enačb ima lastne vrednosti $\pm 10i$ in $\pm i\sqrt{600}$.

### Naloga 2

Trgovec spreminja ceno glede na zalogo. Naj bo $s$ odmik zaloge, $p$ odmik cene od ravnovesja (brez enot, čas v tednih). Višja cena zmanjša prodajo, zato zaloga raste: $s' = p$. Trgovec se odzove s $p' = -4s - ap$, kjer je $a \geq 0$ odziv na hitrost spreminjanja zaloge. (a) Prevedi sistem na enačbo drugega reda za $s$. (b) Za vsak $a \geq 0$ opiši obnašanje. (c) Za $a = 4$ reši sistem z $s(0) = 1$, $p(0) = 0$ z lastnimi vektorji.

**Rešitev:**

1. (a) Prvo enačbo odvajamo in vstavimo drugo: $s'' = p' = -4s - ap$. Ker je $p = s'$, je $s'' = -4s - as'$, torej $s'' + as' + 4s = 0$.
2. (b) Sled je $-a$, determinanta $4$, zato $\lambda = \frac{-a \pm \sqrt{a^2-16}}{2}$. Pri $a = 0$ je $\lambda = \pm 2i$: središče, zaloga in cena nihata brez konca s periodo $\pi$ tednov.
3. Pri $0 < a < 4$ je realni del $-\frac{a}{2}$ negativen: stabilna spirala, dušeno nihanje. Pri $a = 4$ je $\lambda = -2$ dvojna: vozel je stabilen, nihanja ni več. Pri $a > 4$ sta lastni vrednosti realni, različni in negativni: stabilen vozel brez nihanja.
4. (c) Pri $a = 4$ ima $A$ vrstici $(0, 1)$ in $(-4, -4)$, zato ima $A + 2I$ vrstici $(2, 1)$ in $(-4, -2)$. Za $\lambda = -2$ rešimo $2v_1 + v_2 = 0$. Edina smer je $\vec v = (1, -2)$, ker matrika $A + 2I$ ni ničelna.
5. Iščemo $\vec w$ z $(A + 2I)\vec w = \vec v$: $2w_1 + w_2 = 1$ in $-4w_1 - 2w_2 = -2$. Vzamemo $\vec w = (0, 1)$.
6. Splošna rešitev je $e^{-2t}\left[C_1\vec v + C_2(t\vec v + \vec w)\right]$. Pri $t = 0$ je $C_1 = 1$ in $-2C_1 + C_2 = 0$, torej $C_2 = 2$.
7. Odgovor: $s = (1 + 2t)e^{-2t}$ in $p = -4te^{-2t}$. Preizkus:

   $$\begin{aligned} s' &= 2e^{-2t} - 2(1+2t)e^{-2t} \\ &= -4te^{-2t} = p. \end{aligned}$$

### Naloga 3

Pri simulaciji leta sonde program sprejme le sisteme prvega reda. (a) Natančno navedi in dokaži izrek o prevedbi enačbe reda $n$ na sistem. (b) Dokaži, da je pri konstantnih koeficientih in $f = 0$ število $\lambda$ lastna vrednost dobljene matrike natanko tedaj, ko je $\lambda^n + a_{n-1}\lambda^{n-1} + \cdots + a_0 = 0$. (c) Prevedi enačbo $r'' = -\frac{k}{r^2}$ za navpično oddaljevanje sonde od planeta. Je sistem linearen?

**Rešitev:**

1. (a) Trditev: funkcija $y$ reši enačbo

   $$\begin{aligned} y^{(n)} &+ a_{n-1}y^{(n-1)} \\ &+ \cdots + a_0y = f \end{aligned}$$

   natanko tedaj, ko vektor $\vec x$ s komponentami $x_i = y^{(i-1)}$ reši sistem $x_i' = x_{i+1}$ za $i < n$ in

   $$\begin{aligned} x_n' = {} & -a_0x_1 - \cdots \\ & - a_{n-1}x_n + f. \end{aligned}$$
2. V prvo smer enačbe $x_i' = x_{i+1}$ veljajo po definiciji, zadnja pa je preurejena prvotna enačba. V drugo smer iz prvih $n-1$ enačb zaporedoma dobimo $x_{i+1} = x_1^{(i)}$; zadnja enačba je potem prvotna enačba za $y = x_1$.
3. (b) Naj bo $A\vec v = \lambda\vec v$. Prvih $n-1$ vrstic da $v_2 = \lambda v_1$, $v_3 = \lambda^2v_1$, …, $v_n = \lambda^{n-1}v_1$. Če bi bil $v_1 = 0$, bi bil $\vec v = \vec 0$, kar ni dovoljeno. Zato smemo vzeti $v_1 = 1$.
4. Zadnja vrstica pove

   $$\begin{aligned} & -a_0 - a_1\lambda - \cdots \\ & - a_{n-1}\lambda^{n-1} = \lambda^n, \end{aligned}$$

   kar je iskana enačba. Obratno: če $\lambda$ reši to enačbo, vektor $(1, \lambda, \ldots, \lambda^{n-1})$ izpolni vse vrstice in je lastni vektor.
5. (c) Z $x_1 = r$, $x_2 = r'$ dobimo $x_1' = x_2$ in $x_2' = -\frac{k}{x_1^2}$.
6. Odgovor: sistem ni linearen, ker neznanka $x_1$ nastopa v imenovalcu. Prevedba vseeno velja, metoda lastnih vektorjev pa ne.

## Drugače: Korak za korakom s številkami

Kako sistem rešuje računalnik? Vzemimo dušeno nihalo $s'' + 2s' + 5s = 0$, $s(0) = 1$, $s'(0) = 0$. Prevedemo ga: $s' = p$, $p' = -5s - 2p$. **Eulerjeva metoda** v vsakem koraku $h = 0{,}1$ vzame trenutno hitrost spreminjanja in naredi raven korak.

1. V $t = 0$ je $s = 1$, $p = 0$. Hitrosti sta $s' = 0$ in $p' = -5$.
2. Nova $s = 1 + 0{,}1 \cdot 0 = 1$, nova $p = 0 + 0{,}1 \cdot (-5) = -0{,}5$.
3. Zdaj je $s' = -0{,}5$ in

   $$\begin{aligned} p' &= -5 \cdot 1 - 2 \cdot (-0{,}5) \\ &= -4. \end{aligned}$$

   Obe hitrosti izračunaj iz **starih** vrednosti.
4. Nova $s$ in nova $p$ sta

   $$s = 1 + 0{,}1 \cdot (-0{,}5) = 0{,}95$$

   $$\begin{aligned} p &= -0{,}5 + 0{,}1 \cdot (-4) \\ &= -0{,}9 \end{aligned}$$

| $t$ | $s$ Euler | $s$ točno |
|---|---|---|
| $0{,}1$ | $1{,}000$ | $0{,}977$ |
| $0{,}2$ | $0{,}950$ | $0{,}914$ |
| $0{,}3$ | $0{,}860$ | $0{,}821$ |
| $0{,}4$ | $0{,}741$ | $0{,}707$ |

Točna rešitev je $s = e^{-t}\left(\cos 2t + \frac12\sin 2t\right)$. Pri desetkrat manjšem koraku dobimo v $t = 0{,}4$ že $0{,}710$. Brez prevedbe na sistem metoda ne bi vedela, kako napredovati, saj enačba sama pove le pospešek.

## Drugače: Uporaba v stroki

- **Strojništvo.** Lastne vrednosti modela vozila ali obdelovalnega stroja povejo, pri katerih frekvencah konstrukcija zaniha. Načrtovalec jih odmakne od frekvence motorja.
- **Vodarstvo.** Verige jezer in bazenov so linearni sistemi kot v Primeru 2. Najpočasnejša lastna vrednost pove, kako dolgo okolje čuti izpust.
- **Finance.** Povezani obrestni meri ali tečaja, ki ju trg vleče proti dolgoročnemu povprečju, imata v povprečju enako obliko kot bazena.
- **Bioinformatika.** Količini glasniške RNA in beljakovine (prepis gena in njegov produkt) sestavljata sistem dveh enačb: RNA beljakovino ustvarja, obe pa razpadata.
- **Astrofizika.** Gibanje $N$ teles v prostoru je sistem $6N$ enačb prvega reda: tri lege in tri hitrosti na telo.

## Drugače: Bolj natančno

**Matrična eksponentna funkcija.** Enačba $x' = ax$ ima rešitev $e^{at}x_0$. Za konstantno matriko velja povsem enaka formula, če eksponentno funkcijo definiramo z vrsto

$$e^{At} = I + At + \frac{A^2t^2}{2!} + \frac{A^3t^3}{3!} + \cdots$$

Vrsta konvergira za vsako matriko in vsak $t$. Členoma odvajamo in dobimo $(e^{At})' = Ae^{At}$, zato je $\vec x = e^{At}\vec x_0$ rešitev začetnega problema. Matrika $e^{At}$ je fundamentalna matrika, ki je pri $t = 0$ enaka $I$.

Variacija konstant dobi obliko

$$\vec x(t) = e^{At}\vec x_0 + \int_0^t e^{A(t-\tau)}\vec f(\tau)\,d\tau.$$

**Opozorilo.** Pravilo $e^{A+B} = e^Ae^B$ zanesljivo velja, kadar matriki komutirata, $AB = BA$, sicer pa praviloma ne. Zato pri spremenljivi matriki $A(t)$ rešitev praviloma **ni** $e^{\int A(t)\,dt}\vec x_0$, čeprav to pri eni sami enačbi drži.

**Zakaj sled in determinanta zadoščata?** Pri $2 \times 2$ je sled vsota, determinanta pa produkt lastnih vrednosti. Pri realnih lastnih vrednostih pozitiven produkt pomeni isti predznak, negativna vsota pa, da je ta predznak minus. Pri paru $\alpha \pm i\beta$ je produkt $\alpha^2 + \beta^2$ vedno pozitiven, vsota je $2\alpha$ in odloča o stabilnosti.

## Preveri se

? Katera trditev o prevedbi enačbe $y^{(4)} + 3y'' + y = \sin t$ na sistem prvega reda je pravilna?
- Dobimo sistem dveh enačb, ker v enačbi nastopata le $y$ in $y''$ ob četrtem odvodu.
~ Število enačb določa red, ne število členov. Manjkajoči odvodi imajo le koeficient $0$.
+ Dobimo sistem štirih enačb, začetni pogoj pa so $y$, $y'$, $y''$ in $y'''$ v isti točki.
- Prevedba ni mogoča, ker enačba ni homogena.
~ Desna stran $\sin t$ se samo prišteje v zadnji vrstici.
> Neznanke so $x_1 = y$, $x_2 = y'$, $x_3 = y''$, $x_4 = y'''$, zadnja enačba je $x_4' = -x_1 - 3x_3 + \sin t$.

? V tkivu rasteta dva tipa celic, ki prehajata drug v drugega: $x' = x + 2y$, $y' = 3x + 2y$ ($x$, $y$ v milijonih, začetni vrednosti pozitivni). Proti kateri vrednosti gre razmerje $\frac{y}{x}$ po dolgem času? Vpiši decimalno število.
= 1,5 | 0,01
~ 0,67 | To je obrnjeno razmerje $\frac{x}{y}$.
~ -1 | To je razmerje pri lastni vrednosti $-1$, katere člen izgine. Odloča večja lastna vrednost $4$.
> $\lambda^2 - 3\lambda - 4 = (\lambda-4)(\lambda+1)$. Za $\lambda = 4$ je $-3x + 2y = 0$, torej $\frac{y}{x} = \frac32$. Člen z $e^{4t}$ prevlada.

? Študent prevede $2y'' + 6y' + 4y = 8$. (1) $x_1 = y$, $x_2 = y'$. (2) $x_1' = x_2$. (3) $x_2' = -4x_1 - 6x_2 + 8$. Kje je napaka?
- V koraku (1): drugi neznanki bi morali biti $y'$ in $y''$.
~ Stanje pri drugem redu sta $y$ in $y'$. Odvod $y''$ se izrazi iz enačbe.
- V koraku (2): moralo bi biti $x_1' = -x_2$.
~ Po definiciji je $x_1' = y' = x_2$, predznak je plus.
+ V koraku (3): pred branjem koeficientov ni delil z $2$.
> Najprej $y'' + 3y' + 2y = 4$, nato $x_2' = -2x_1 - 3x_2 + 4$.

? Slika kaže trajektoriji dveh nihal v fazni ravnini (vodoravno odmik, navpično hitrost). Katera primerjava je pravilna?
:::risba graf
opis: Dve trajektoriji okoli izhodišča. Krivulja A je sklenjena krožnica s polmerom 3. Krivulja B se začne v isti točki (3, 0) in se v zavojih približuje izhodišču.
x: -4 .. 4 | 1 | odmik
y: -4 .. 4 | 1 | hitrost
enako: da
krog: 0; 0 | 3 | oranžna črtkano
črta: 3,00; 0,00 -> 2,89; -0,80 -> 2,57; -1,47 -> 2,08; -1,97 -> 1,48; -2,29 -> 0,81; -2,42 -> 0,14; -2,35 -> -0,49; -2,11 -> -1,03; -1,73 -> -1,45; -1,26 -> -1,73; -0,73 -> -1,85; -0,18 -> -1,83; 0,33 -> -1,68; 0,78 -> -1,41; 1,13 -> -1,05; 1,37 -> -0,65; 1,49 -> -0,23; 1,49 -> 0,17; 1,37 -> 0,53; 1,17 -> 0,82; 0,89 -> 1,02; 0,57 -> 1,13; 0,23 -> 1,15; -0,10 -> 1,08; -0,39 -> 0,94; -0,63 -> 0,74; -0,81 -> 0,49; -0,91 -> 0,23; -0,93 -> -0,02; -0,88 -> -0,25; -0,77 -> -0,45; -0,62 -> -0,60; -0,42 -> -0,69; -0,22 -> -0,72; -0,01 -> -0,69; 0,18 -> -0,62; 0,34 -> -0,50; 0,47 -> -0,36; 0,55 -> -0,20; 0,58 -> -0,04; 0,56 -> 0,11; 0,51 -> 0,24; 0,42 -> 0,34; 0,31 -> 0,41; 0,18 -> 0,44; 0,05 | modra
točka: 3; 0 | začetek | levo nad
napis: -2,4; 2,6 | A | sredina | oranžna
napis: -1,3; 0,4 | B | sredina | modra
:::
- A ima realni lastni vrednosti, B kompleksni.
~ Kroženje okoli izhodišča vedno pomeni kompleksni par. Realni lastni vrednosti ne dasta sklenjene krivulje.
+ A ima lastni vrednosti $\pm i\beta$, B pa $\alpha \pm i\beta$ z $\alpha < 0$.
- Obe imata $\alpha < 0$, B samo niha hitreje.
~ Pri $\alpha < 0$ bi se tudi A bližala izhodišču. A se vrača na isto krivuljo, zato je $\alpha = 0$.
> Realni del odloča o približevanju, imaginarni o vrtenju. A je nedušeno nihalo, B dušeno.

? Trgovec popravlja ceno samo po odmiku zaloge: $s' = p$, $p' = -4s$. Zaloga in cena že mesece nihata z enako amplitudo. Kaj naj spremeni, da se bosta umirili?
- Na zalogo naj se odzove močneje, npr. $p' = -9s$.
~ Lastni vrednosti sta potem $\pm3i$: nihanje je le hitrejše, zamira pa še vedno ne.
- Na zalogo naj se odzove šibkeje, npr. $p' = -s$.
~ Lastni vrednosti sta $\pm i$: nihanje je počasnejše, a še vedno nedušeno.
+ Odzove naj se tudi na hitrost spreminjanja zaloge, npr. $p' = -4s - 2p$.
> Sled mora biti negativna. Člen $-2p$ da sled $-2$ in determinanto $4$, zato $\lambda = -1 \pm i\sqrt3$ in nihanje zamre.

<<RACUN
resi: x^2+2*x-3=0 | x | -3, 1
resi: a+b=-2, a-b=1 | a, b | a=-1/2, b=-3/2
vrednost: 2*e+e^(-3) | 5.49
vrednost: 2*e-e^(-3) | 5.39
resi: x^2+40*x+300=0 | x | -30, -10
resi: -3*x+y+10=0, 2*x-2*y+4=0 | x, y | x=6, y=8
resi: x^2+5*x+4=0 | x | -4, -1
vrednost: ln(4)/3 | 0.462
vrednost: 8+2*4^(-1/3)-2*4^(-4/3) | 8.94
resi: 3*a-2*b=-1, 5*a-3*b=0 | a, b | a=3, b=5
odvod: (3+10*sin(t))*e^(-2*t) | t | (3+10*sin(t))*e^(-2*t)-2*(5+15*sin(t)-5*cos(t))*e^(-2*t)+e^(-2*t)
odvod: (5+15*sin(t)-5*cos(t))*e^(-2*t) | t | 5*(3+10*sin(t))*e^(-2*t)-5*(5+15*sin(t)-5*cos(t))*e^(-2*t)
odvod: 2*e^(-t)+2*e^(-3*t) | t | -2*(2*e^(-t)+2*e^(-3*t))-(-2*e^(-t)+2*e^(-3*t))
resi: x^2+700*x+60000=0 | x | -600, -100
resi: a+2*b=5, 2*a-b=0 | a, b | a=1, b=2
odvod: (1+2*t)*e^(-2*t) | t | -4*t*e^(-2*t)
odvod: -4*t*e^(-2*t) | t | -4*(1+2*t)*e^(-2*t)+16*t*e^(-2*t)
vrednost: e^(-0.4)*(cos(0.8)+sin(0.8)/2) | 0.707
resi: x^2-3*x-4=0 | x | -1, 4
>>

:::simboli
x, y | neznani funkciji sistema | | | pomen in enota sta v vsakem primeru opisana
t | čas | | |
x_1, x_2, x_3, x_n | komponente vektorja neznank | | | pri prevedbi: funkcija in njeni odvodi
\vec x | vektor neznanih funkcij | | |
\vec x_1, \vec x_2 | posamezni rešitvi homogenega sistema | | |
\vec x_0 | začetni vektor | \vec x(0) = \vec x_0 | |
\vec x_p | partikularna rešitev sistema | | |
A | matrika koeficientov | | |
\vec f, f | dana desna stran | | |
n | število neznank oziroma red enačbe | | – |
\lambda, \lambda_1, \lambda_2, \lambda_n | lastna vrednost matrike | \det(A - \lambda I) = 0 | |
\vec v, \vec v_1, \vec v_2, \vec v_n | lastni vektor | A\vec v = \lambda\vec v | |
C_1, C_2, C_n | konstante splošne rešitve | | |
a, b, c, d | elementi matrike $2 \times 2$ | | | v Primeru 1 je $c$ koeficient dušenja v N s/m, v Nalogi 2 je $a$ odziv na hitrost spreminjanja zaloge
c_1, c_2 | koncentraciji nitrata v bazenih | | g/m^3 |
\omega, \omega_1, \omega_2 | krožna frekvenca | \omega^2 = -\mu | s^{-1} |
I | enotska matrika | | |
\alpha | realni del lastne vrednosti | | |
\beta | imaginarni del lastne vrednosti | | |
\vec p, \vec q | realni in imaginarni del lastnega vektorja | \vec v = \vec p + i\vec q | |
\vec w | dodatni vektor pri dvojni lastni vrednosti | (A - \lambda I)\vec w = \vec v | | v Primeru 3 vektor nastavka
a_0, a_1, a_{n-1} | koeficienti enačbe višjega reda | | |
s | odmik zaloge ali nihala | | | v nalogi o trgovcu in pri Eulerjevi metodi
p | odmik cene ali hitrost nihala | p = s' | | v razlagi koeficient enačbe drugega reda
\mu | lastna vrednost matrike $M$ (Naloga 1) | \mu = -\omega^2 | s^{-2} | v razlagi eksponent desne strani
\Phi | fundamentalna matrika | \Phi' = A\Phi | |
\vec c | vektor koncentracij v bazenih | | g/m^3 | zvezdica označuje ravnovesje
V | prostornina bazena | | m^3 |
m | masa | | kg |
k | koeficient vzmeti | | N/m | v Nalogi 3 konstanta privlačnosti planeta
F | stalna sila | | N |
E | napaka modela | E = x^2 + xy + y^2 | |
\tau | integracijska spremenljivka | | |
e | osnova naravnega logaritma | | – |
i | imaginarna enota | i^2 = -1 | – |
:::
