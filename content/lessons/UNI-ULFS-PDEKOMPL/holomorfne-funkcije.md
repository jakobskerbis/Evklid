---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V merilnem laboratoriju umerjajo senzor. Program ima vgrajeno funkcijo $f(x) = e^x$ in potrebuje njen odvod pri $x = 1$. Točna vrednost je $e = 2{,}718281828\ldots$ Programer uporabi diferenčni količnik in pričakuje, da bo z manjšim korakom $h$ rezultat boljši. Računalnik z dvojno natančnostjo vrne:

| $h$ | $\frac{f(1+h)-f(1)}{h}$ | $\frac{\operatorname{Im}f(1+ih)}{h}$ |
|---|---|---|
| $10^{-5}$ | $2{,}718295$ | $2{,}718282$ |
| $10^{-12}$ | $2{,}718714$ | $2{,}718282$ |
| $10^{-15}$ | $3{,}108624$ | $2{,}718282$ |

V drugem stolpcu odštevamo skoraj enaki števili, zato se pri majhnem $h$ izgubijo veljavne števke. Tretji stolpec naredi nekaj nenavadnega: stopi za $h$ v **imaginarno** smer in prebere imaginarni del. Odštevanja ni, napake skoraj ni.

Zakaj odvod v realni smeri dobimo s korakom v imaginarni? In zakaj trik odpove, če program kje uporabi absolutno vrednost? Odgovor je v lastnosti, ki jo imajo $e^z$, $\sin z$ in polinomi, $|z|$ pa ne.

## Razlaga

**1. En primer do konca.** Vzemimo $f(z) = z^2$ in število $z = x + iy$. Naredimo majhen korak $h$ v realno smer in enako dolg korak v imaginarno smer:

$$\frac{(z+h)^2 - z^2}{h} = 2z + h$$

$$\frac{(z+ih)^2 - z^2}{ih} = 2z + ih$$

Ko gre $h$ proti $0$, dasta obe smeri isto število $2z$. Zdaj enako poskusimo s konjugiranjem, $f(z) = \bar z$. V realni smeri dobimo $\frac hh = 1$, v imaginarni pa $\frac{-ih}{ih} = -1$. Smeri se ne strinjata in smiselnega odvoda ni, čeprav je funkcija povsem gladka preslikava ravnine.

**2. Limita in zveznost.** Pišimo $f(z) = u(x, y) + i\,v(x, y)$, kjer sta $u$ in $v$ realni funkciji. Funkcija naj bo definirana v okolici točke $z_0$, razen morda v $z_0$.

**Definicija.** $\lim_{z \to z_0}f(z) = w$, če za vsak $\varepsilon > 0$ obstaja $\delta > 0$, da iz $0 < |z - z_0| < \delta$ sledi $|f(z) - w| < \varepsilon$. Funkcija je **zvezna** v $z_0$, če je tam definirana in je limita enaka $f(z_0)$.

Absolutna vrednost tu meri razdaljo v ravnini, zato se $z$ lahko približuje z vseh strani in po poljubni krivulji. Limita obstaja natanko tedaj, ko obstajata limiti $u$ in $v$. Če dve poti dasta različni vrednosti, limite ni.

**3. Odvod.**

**Definicija.** Funkcija $f$ je v $z_0$ **kompleksno odvedljiva**, če obstaja limita

$$f'(z_0) = \lim_{\Delta z \to 0}\frac{f(z_0 + \Delta z) - f(z_0)}{\Delta z}$$

Funkcija je **holomorfna na odprti množici** $D$, če je odvedljiva v vsaki točki množice $D$. Holomorfna je **v točki**, če je holomorfna na neki okolici te točke. Funkcija, holomorfna na vsej ravnini $\mathbb C$, je **cela**.

Pravila za vsoto, produkt, količnik in kompozitum so enaka kot pri realnem odvodu, z enakimi dokazi. Zato so polinomi cele funkcije, racionalne funkcije pa so holomorfne povsod, kjer imenovalec ni nič.

:::premisli
V programu za umerjanje nastopa $|x|^2$. Za realna števila je to isto kot $x^2$. Napovej, kaj vrne trik $\frac{\operatorname{Im}f(3+ih)}{h}$ za $f(z) = |z|^2$ in kaj za $f(z) = z^2$.
---
Za $z^2$ je $(3+ih)^2 = 9 - h^2 + 6ih$, trik vrne pravilnih $6$. Za $|z|^2$ dobimo $9 + h^2$. Imaginarnega dela ni, zato program brez opozorila vrne $0$. Funkciji se ujemata na realni osi, v ravnini pa ne.
:::

Realna in imaginarna smer sta le dve od neskončno mnogih. Spodaj izberi funkcijo, zavrti smer koraka in ga nato krajšaj: opazuj, ali se količniki vseh smeri zberejo v eni točki.

:::skica kompleksni-odvod/smeri
opis: Interaktivna skica diferenčnega količnika v točki 2 + i. Na začetku je izbrana funkcija z na kvadrat in korak 0,5 v realni smeri; količnik je 4,5 + 2i, v imaginarni smeri 4 + 2,5i. Učenec spreminja funkcijo, smer in dolžino koraka. Pri z na kvadrat se krog količnikov skrči v 4 + 2i, pri konjugiranju ostane krog s polmerom 1, pri kvadratu absolutne vrednosti gre realna smer proti 4, imaginarna pa proti −2i.
:::

**4. Cauchy-Riemannovi enačbi.** Primerjavo dveh smeri zapišimo za splošno funkcijo. Korak v realno smer spremeni le $x$, korak v imaginarno le $y$:

$$f'(z_0) = u_x + i\,v_x$$

$$f'(z_0) = \frac{u_y + i\,v_y}{i} = v_y - i\,u_y$$

Realna in imaginarna dela se morata ujemati.

**Izrek.** Naj bo $f = u + iv$ definirana v okolici točke $z_0 = x_0 + iy_0$. Funkcija $f$ je v $z_0$ kompleksno odvedljiva natanko tedaj, ko sta $u$ in $v$ v $(x_0, y_0)$ diferenciabilni in tam velja

$$u_x = v_y,\qquad u_y = -v_x$$

Tedaj je $f'(z_0) = u_x + i\,v_x$.

**Dokaz.** ($\Rightarrow$) Naj bo $f'(z_0) = a + ib$. Definicija odvoda pove

$$\Delta f = (a + ib)\Delta z + r(\Delta z)$$

kjer je $\Delta f = f(z_0 + \Delta z) - f(z_0)$ in gre $\frac{|r(\Delta z)|}{|\Delta z|}$ proti $0$. Z $\Delta z = \Delta x + i\Delta y$ ločimo dela:

- sprememba $u$ je $a\,\Delta x - b\,\Delta y$ in majhen ostanek;
- sprememba $v$ je $b\,\Delta x + a\,\Delta y$ in majhen ostanek.

To je ravno diferenciabilnost, koeficienti pa so parcialni odvodi: $u_x = a = v_y$ in $u_y = -b = -v_x$.

($\Leftarrow$) Pišimo $a = u_x = v_y$ in $b = v_x = -u_y$. Zaradi diferenciabilnosti veljata zgornji alineji. Drugo pomnožimo z $i$ in prištejemo prvi: sprememba $f$ je $(a + ib)\Delta z$ in ostanek, ki je majhen v primerjavi z $|\Delta z|$. Delimo z $\Delta z$ in dobimo $f'(z_0) = a + ib$. $\blacksquare$

Za uporabo je najbolj priročen zadosten pogoj: če so $u_x, u_y, v_x, v_y$ na odprti množici **zvezni** in enačbi tam veljata, je $f$ na njej holomorfna. Zgolj veljavnost enačb v eni točki brez diferenciabilnosti ne zadošča (glej Nalogo 2 v razdelku Za izpit).

**5. Kaj odvod naredi s sliko.** Blizu $z_0$ je $f(z_0 + \Delta z) \approx f(z_0) + f'(z_0)\Delta z$. Množenje s kompleksnim številom je razteg za $|f'(z_0)|$ in zasuk za $\arg f'(z_0)$. Če je $f'(z_0) \neq 0$, se zato koti med krivuljami ohranijo. Taki preslikavi rečemo **konformna** v $z_0$.

Pri $z^2$ je $u = x^2 - y^2$ in $v = 2xy$. Nivojnice $u$ in $v$ so praslike navpičnic in vodoravnic, zato se sekajo pravokotno:

:::risba graf
opis: Prvi kvadrant z dvema družinama krivulj. Polne krivulje so nivojnice u = x² − y² z vrednostmi 1, 3 in 5, črtkane so hiperbole v = 2xy z vrednostmi 2, 4 in 6. V točki (2, 1) se krivulji u = 3 in v = 4 sekata pod pravim kotom.
x: 0 .. 4 | 1 | x
y: 0 .. 3 | 1 | y
enako: da
f: sqrt(x^2-1) | modra | 1 .. 3,16
f: sqrt(x^2-3) | modra debelo | 1,7321 .. 3,46
f: sqrt(x^2-5) | modra | 2,2361 .. 3,74
f: 1/x | oranžna črtkano | 0,34 .. 4
f: 2/x | oranžna črtkano debelo | 0,67 .. 4
f: 3/x | oranžna črtkano | 1 .. 4
točka: 2; 1 | 2 + i | desno
podnapis: Polno: u = 1, 3, 5. Črtkano: v = 2, 4, 6. Presečišča so pravokotna.
:::

**6. Zveza z Laplaceovo enačbo.** Naj bo $f = u + iv$ holomorfna. Pokazati se da, da je potem poljubnokrat odvedljiva, zato smemo Cauchy-Riemannovi enačbi odvajati in zamenjati vrstni red odvodov:

$$u_{xx} + u_{yy} = (v_y)_x + (-v_x)_y = 0$$

Enako velja za $v$. Realni in imaginarni del sta **harmonični** funkciji. Funkciji $v$ rečemo **harmonična konjugiranka** funkcije $u$.

Obratno: na enostavno povezanem območju (odprta povezana množica brez lukenj) ima vsaka harmonična $u$ harmonično konjugiranko, določeno do realne konstante. Poiščemo jo z integriranjem enačb $v_y = u_x$ in $v_x = -u_y$. Kandidat, ki ni harmoničen, ni realni del nobene holomorfne funkcije.

**7. Eksponentna funkcija.** Realno eksponentno funkcijo razširimo z Eulerjevo formulo:

$$e^z = e^x(\cos y + i\sin y)$$

Tu je $u = e^x\cos y$, $v = e^x\sin y$. Odvodi so zvezni, $u_x = v_y = e^x\cos y$ in $u_y = -v_x = -e^x\sin y$. Zato je $e^z$ cela in $(e^z)' = u_x + iv_x = e^z$.

Od realne podeduje pravilo $e^{z+w} = e^ze^w$ in to, da ni nikoli $0$, saj je $|e^z| = e^x$. Nova lastnost je **periodičnost**: $e^{z + 2\pi i} = e^z$.

**8. Trigonometrične funkcije.** Iz Eulerjeve formule sledi, kako kosinus in sinus razširimo na $\mathbb C$:

$$\cos z = \frac{e^{iz} + e^{-iz}}2$$

$$\sin z = \frac{e^{iz} - e^{-iz}}{2i}$$

Obe funkciji sta celi, $(\sin z)' = \cos z$ in $(\cos z)' = -\sin z$. Adicijski izreki in $\sin^2z + \cos^2z = 1$ ostanejo.

Enako razširimo hiperbolični funkciji, $\cosh z = \frac{e^z + e^{-z}}2$ in $\sinh z = \frac{e^z - e^{-z}}2$. Tudi ti sta celi. Iz definicij sledi $\cos(iy) = \cosh y$ in $\sin(iy) = i\sinh y$. Adicijski izrek za $\sin(x + iy)$ zato da

$$\sin z = \sin x\cosh y + i\cos x\sinh y$$

:::premisli
Za realni $x$ je $|\sin x| \leq 1$. Ali meja velja tudi za $\sin(10i)$? Oceni velikost iz definicije.
---
Ne velja. $\sin(10i) = \frac{e^{-10} - e^{10}}{2i} = i\sinh10$, kar je po velikosti približno $11\,000$. Eksponenta $\pm iz$ postaneta v imaginarni smeri realna, zato funkcija raste eksponentno.
:::

**9. Logaritem.** Enačbo $e^w = z$ za $z \neq 0$ rešimo z $w = a + ib$: iz $e^a = |z|$ in $b = \arg z$ dobimo neskončno mnogo rešitev, ki se razlikujejo za večkratnike $2\pi i$. **Glavna vrednost** izbere eno:

$$\operatorname{Log}z = \ln|z| + i\operatorname{Arg}z$$

Pri tem je $-\pi < \operatorname{Arg}z \leq \pi$. Vse rešitve so $\log z = \operatorname{Log}z + 2k\pi i$, $k \in \mathbb Z$.

Na negativni realni osi $\operatorname{Arg}$ skoči za $2\pi$, zato $\operatorname{Log}$ tam ni zvezen. Holomorfen je na $\mathbb C \setminus (-\infty, 0]$. Tam je zvezen inverz funkcije $e^w$, katere odvod ni nikoli nič, zato je

$$(\operatorname{Log}z)' = \frac1{e^{\operatorname{Log}z}} = \frac1z$$

Splošno potenco definiramo z $z^\alpha = e^{\alpha\log z}$, glavno vrednost z $\operatorname{Log}$. Pri celem $\alpha$ je vrednost ena, pri $\alpha = \frac1n$ jih je $n$ (za $z \neq 0$).

Tabela povzame, kje so funkcije holomorfne (»prerezana« pomeni brez $(-\infty, 0]$).

| Funkcija | Območje | Odvod |
|---|---|---|
| $z^n$, $n \in \mathbb N$ | $\mathbb C$ | $nz^{n-1}$ |
| $e^z$ | $\mathbb C$ | $e^z$ |
| $\sin z$ | $\mathbb C$ | $\cos z$ |
| $\cos z$ | $\mathbb C$ | $-\sin z$ |
| $\operatorname{Log}z$ | prerezana $\mathbb C$ | $\frac1z$ |
| $\bar z$, $\lvert z\rvert$ | nikjer | – |

**10. Nazaj v laboratorij.** Naj bo $f$ holomorfna v okolici realne točke $x$ in na realni osi realna. Potem je $f(x + ih) \approx f(x) + ih\,f'(x)$, kjer sta $f(x)$ in $f'(x)$ realna. Imaginarni del je približno $h\,f'(x)$. Ko ga delimo s $h$, dobimo tretji stolpec tabele.

## Rešeni primeri

### Primer 1: kje je funkcija odvedljiva

Program za obdelavo slik točko $(x, y)$ zapiše kot $z = x + iy$ in uporabi preslikavi $f(z) = (x^2 - y^2 + 3x) + i(2xy + 3y)$ in $g(z) = x^2 + iy^2$. Kje sta odvedljivi in kje holomorfni?

**Podatki:** $f$: $u = x^2 - y^2 + 3x$, $v = 2xy + 3y$; $g$: $u = x^2$, $v = y^2$
**Iščemo:** točke odvedljivosti, območje holomorfnosti, odvod

:::formula
$u_x = v_y$, $\quad u_y = -v_x$, $\quad f' = u_x + iv_x$
:::

**Rešitev:**

1. Parcialni odvodi so pri obeh polinomi, torej zvezni. Zato odločata le Cauchy-Riemannovi enačbi.
2. Za $f$: $u_x = 2x + 3 = v_y$ in $u_y = -2y = -v_x$. Enačbi veljata povsod.
3. Odvod je $f' = 2x + 3 + 2iy$, torej $2z + 3$. V resnici je $f(z) = z^2 + 3z$.
4. Za $g$: $u_x = 2x$, $v_y = 2y$, $u_y = v_x = 0$. Prva enačba velja le na premici $y = x$.
5. Odgovor: $f$ je cela. Funkcija $g$ je odvedljiva samo v točkah premice $y = x$ in ni holomorfna nikjer, ker premica ne vsebuje nobene okolice.

### Primer 2: pol digitalnega filtra

Merilni signal vzorčimo na $T = 0{,}010\,\mathrm{s}$. Digitalni filter ima pol v $z_0 = 0{,}5i$; pol je točka, v kateri imenovalec prenosne funkcije filtra postane nič. Kompleksna krožna frekvenca $s$ opisuje isti odziv $e^{st}$ v zveznem času, zveza je $z = e^{sT}$. Poišči vse $s$, ki dajo ta pol, in tistega z $|\operatorname{Im}s| < \frac\pi T$.

**Podatki:** $T = 0{,}010\,\mathrm{s}$, $e^{sT} = 0{,}5i$
**Iščemo:** vse $s$ in glavno vrednost

:::formula
$sT = \ln|z_0| + i(\operatorname{Arg}z_0 + 2k\pi)$, $\quad k \in \mathbb Z$
:::

**Rešitev:**

1. Število $0{,}5i$ ima absolutno vrednost $0{,}5$ in glavni argument $\frac\pi2$.
2. Zato je $sT = \ln0{,}5 + i\left(\frac\pi2 + 2k\pi\right)$.
3. Realni del: $\frac{\ln0{,}5}{0{,}010} \approx -69{,}3$ (v $\mathrm{s^{-1}}$). Je negativen, odziv izzveni.
4. Imaginarni del: $\frac{\pi/2 + 2k\pi}{0{,}010} \approx 157 + 628k$ (v $\mathrm{s^{-1}}$).
5. Meja je $\frac\pi T \approx 314\,\mathrm{s^{-1}}$, ustreza le $k = 0$.
6. Odgovor (v $\mathrm{s^{-1}}$): $s \approx -69{,}3 + (157 + 628k)i$, glavna vrednost je $-69{,}3 + 157i$. Zaradi periodičnosti $e^z$ iz vzorcev ne ločimo frekvenc, ki se razlikujejo za $628\,\mathrm{s^{-1}}$.

### Primer 3: funkcija iz realnega dela (izpitna raven)

Dana je $u(x, y) = x^3 + axy^2 - 2y$. (a) Za katero realno število $a$ je $u$ realni del cele funkcije? (b) Poišči to funkcijo, če je $f(0) = i$, in jo izrazi z $z$. (c) Kako $f$ blizu točke $1 + i$ zasuka in raztegne majhne like?

**Podatki:** $u = x^3 + axy^2 - 2y$, $f(0) = i$, točka $1 + i$
**Iščemo:** $a$, $f(z)$, $|f'(1+i)|$ in $\arg f'(1+i)$

:::formula
$u_{xx} + u_{yy} = 0$, $\quad v_y = u_x$, $\quad v_x = -u_y$
:::

**Rešitev:**

1. (a) $u_{xx} + u_{yy} = 6x + 2ax$. To je nič za vsak $x$ le pri $a = -3$.
2. (b) Iz $v_y = u_x = 3x^2 - 3y^2$ z integriranjem po $y$ dobimo $v = 3x^2y - y^3 + c(x)$. »Konstanta« je lahko odvisna od $x$.
3. Druga enačba: $v_x = 6xy + c'(x)$ mora biti enako $-u_y = 6xy + 2$. Zato je $c(x) = 2x + C$.
4. Zdaj je $u = x^3 - 3xy^2 - 2y$ in $v = 3x^2y - y^3 + 2x + C$. V $u + iv$ prepoznamo $z^3$ in $2iz = -2y + 2ix$, torej $f(z) = z^3 + 2iz + iC$.
5. Pogoj $f(0) = i$ da $C = 1$.
6. (c) $f'(z) = 3z^2 + 2i$ in $(1+i)^2 = 2i$, zato je $f'(1+i) = 8i$.
7. Odgovor: $a = -3$, $f(z) = z^3 + 2iz + i$. Majhne like blizu $1 + i$ osemkrat poveča in zasuka za $90^\circ$ v pozitivni smeri.

### Primer 4: zdaj ti

Za realne $x$ enačba $\cos x = 2$ nima rešitve. Poišči vse kompleksne rešitve enačbe $\cos z = 2$.

**Podatki:** $\cos z = 2$
**Iščemo:** vse $z \in \mathbb C$

:::formula
$\cos z = \dfrac{e^{iz} + e^{-iz}}2$
:::

**Rešitev:**

1. Naj bo $w = e^{iz}$. Enačba $w + \frac1w = 4$ da $w^2 - 4w + 1 = 0$.
2. Rešitvi sta $w = 2 \pm \sqrt3$, obe pozitivni. Njun produkt je $1$, zato je $\ln(2 - \sqrt3) = -\ln(2 + \sqrt3)$.
3. Logaritmiraj in izrazi $z$:

:::premisli
Kaj dobiš za $z$? Pazi na vse vrednosti logaritma.
---
$iz = \pm\ln(2 + \sqrt3) + 2k\pi i$, zato je $z = 2k\pi \mp i\ln(2 + \sqrt3)$, $k \in \mathbb Z$. Ker sta možna oba predznaka: $z \approx 2k\pi \pm 1{,}317i$.
:::

## Pogoste napake

- **»Odvedljiva v točki, torej tam holomorfna.«** Funkcija $x^2 + iy^2$ je v $0$ odvedljiva, holomorfna pa ni, ker v nobeni okolici ni odvedljiva povsod. Vedno preveri okolico.
- **»$u$ in $v$ sta gladki, torej je $f$ holomorfna.«** Pri $\bar z$ sta $u = x$ in $v = -y$ polinoma, a je $u_x = 1$, $v_y = -1$. Manjka povezava med $u$ in $v$.
- **Zamenjan minus.** Pravilno je $u_y = -v_x$. Preizkusi na $f(z) = z^2$: $u_y = -2y$, $v_x = 2y$.
- **Integracijska konstanta brez odvisnosti od $x$.** Pri integriranju po $y$ dodaj $c(x)$, sicer izgubiš člene, kot je $2x$ v primeru 3.
- **Pravila za realni logaritem.** $\operatorname{Log}(zw) = \operatorname{Log}z + \operatorname{Log}w$ velja le do večkratnika $2\pi i$, ker vsota argumentov lahko preseže $\pi$.

## Povzetek

- **Kompleksni odvod** je limita količnika, ki mora biti enaka iz vseh smeri.
- **Holomorfna** funkcija je odvedljiva v vsaki točki odprte množice; **cela** je holomorfna na $\mathbb C$.
- **Cauchy-Riemannovi enačbi** ob diferenciabilnosti $u$ in $v$ odločata o odvedljivosti:

$$u_x = v_y,\qquad u_y = -v_x$$

- **Odvod**: $f' = u_x + iv_x$; blizu točke je zasuk in razteg.
- $u$ in $v$ holomorfne funkcije sta **harmonični**.
- $e^z$ je cela, brez ničel in s **periodo** $2\pi i$.
- $\sin z$ in $\cos z$ sta celi, a na $\mathbb C$ **neomejeni**.
- **Glavni logaritem** je holomorfen na $\mathbb C \setminus (-\infty, 0]$:

$$\operatorname{Log}z = \ln|z| + i\operatorname{Arg}z$$

## Za izpit

Znati moraš povedati:

- definicije limite, kompleksnega odvoda, holomorfne in cele funkcije;
- izrek o Cauchy-Riemannovih enačbah s pogojem diferenciabilnosti in dokazom v obe smeri;
- zakaj sta $u$ in $v$ harmonični in kdaj harmonična konjugiranka obstaja;
- definicije $e^z$, $\sin z$, $\cos z$, $\operatorname{Log}z$, $z^\alpha$ ter območja holomorfnosti;
- geometrijski pomen odvoda.

### Naloga 1

(a) Poišči vse dvakrat zvezno odvedljive funkcije $\varphi$, definirane za $t > 0$, za katere je $u(x, y) = \varphi(x^2 + y^2)$ harmonična na $\mathbb C \setminus \{0\}$. (b) Določi vse funkcije, holomorfne na $\mathbb C \setminus (-\infty, 0]$, katerih realni del je $u$. (c) Ali za nekonstantno $u$ obstaja taka funkcija na $\mathbb C \setminus \{0\}$?

**Rešitev:**

1. (a) Naj bo $t = x^2 + y^2$. Verižno pravilo da $u_x = 2x\varphi'$ in $u_{xx} = 2\varphi' + 4x^2\varphi''$, za $y$ enako.
2. Vsota je $4t\varphi'' + 4\varphi' = 4(t\varphi')'$. Zato je $t\varphi' = A$ in $\varphi(t) = A\ln t + B$ z realnima $A$, $B$.
3. (b) Torej $u = 2A\ln|z| + B$. Funkcija $2A\operatorname{Log}z + B$ je na prerezani ravnini holomorfna in ima ta realni del.
4. Razlika dveh takih funkcij ima realni del $0$. Po Cauchy-Riemannovih enačbah ima imaginarni del oba parcialna odvoda nič, območje je povezano, zato je razlika imaginarna konstanta. Vse rešitve: $f(z) = 2A\operatorname{Log}z + B + iC$, $C \in \mathbb R$.
5. (c) Ne. Zožitev take funkcije na prerezano ravnino bi bila po (b) enaka $2A\operatorname{Log}z + B + iC$ z $A \neq 0$. Ta pri prehodu čez negativno os skoči za $4\pi Ai$, zato je ni mogoče zvezno razširiti.
6. Odgovor: $\varphi = A\ln t + B$; na ravnini brez izhodišča nekonstantna $u$ nima harmonične konjugiranke. Območje ima luknjo, zato izrek o obstoju ne velja.

### Naloga 2

Naj bo $f(z) = \frac{\bar z^2}z$ za $z \neq 0$ in $f(0) = 0$. (a) Dokaži, da je $f$ v $0$ zvezna. (b) Pokaži, da v $0$ veljata Cauchy-Riemannovi enačbi. (c) Utemelji, ali je $f$ v $0$ odvedljiva, in pojasni, zakaj to ni v nasprotju z izrekom.

**Rešitev:**

1. (a) $|f(z)| = \frac{|z|^2}{|z|} = |z|$, kar gre proti $0 = f(0)$. V definiciji zadošča $\delta = \varepsilon$.
2. (b) Na realni osi je $f(x) = x$, torej $u(x, 0) = x$, $v(x, 0) = 0$. Zato je v izhodišču $u_x = 1$, $v_x = 0$.
3. Na imaginarni osi je $f(iy) = \frac{(-iy)^2}{iy} = \frac{-y^2}{iy} = iy$, torej $u(0, y) = 0$, $v(0, y) = y$. Zato je $u_y = 0$, $v_y = 1$. Enačbi veljata.
4. (c) Diferenčni količnik v $0$ je $\frac{f(z)}z = \frac{\bar z^2}{z^2}$. Na realni osi je $1$. Na premici $z = t(1+i)$ je $\frac{(1-i)^2}{(1+i)^2} = \frac{-2i}{2i} = -1$.
5. Limite ni, zato $f$ v $0$ ni odvedljiva.
6. Izrek poleg enačb zahteva, da sta $u$ in $v$ diferenciabilni. Tu nista: parcialni odvodi bi za spremembo $f$ napovedali približek $z$, v smeri $1 + i$ pa je dejanska vrednost $f(z) = -z$.

### Naloga 3

Naj bo $D$ območje (odprta povezana množica) in $f = u + iv$ holomorfna na $D$. (a) Natančno navedi Cauchy-Riemannovi enačbi in obrazec za $f'$. (b) Dokaži: če je $|f|$ na $D$ konstantna, je $f$ konstantna. (c) Dokaži, da ima $\sin z$ samo realne ničle.

**Rešitev:**

1. (a) V vsaki točki $D$ sta $u$ in $v$ diferenciabilni, $u_x = v_y$, $u_y = -v_x$ in $f' = u_x + iv_x$.
2. (b) Naj bo $u^2 + v^2 = c$. Če je $c = 0$, je $f = 0$. Naj bo $c > 0$. Odvajamo po $x$ in po $y$ ter delimo z $2$: $uu_x + vv_x = 0$ in $uu_y + vv_y = 0$.
3. V drugo vstavimo Cauchy-Riemannovi enačbi: $-uv_x + vu_x = 0$. Imamo homogen sistem za $u_x$ in $v_x$:

   $$uu_x + vv_x = 0$$

   $$vu_x - uv_x = 0$$

4. Determinanta je $-u^2 - v^2 = -c \neq 0$, zato je $u_x = v_x = 0$. Potem sta tudi $u_y = v_y = 0$.
5. Na povezani odprti množici funkciji z ničelnima parcialnima odvodoma nista odvisni od točke: poljubni točki povežemo z lomljenko iz vodoravnih in navpičnih daljic. Torej je $f$ konstantna. $\blacksquare$
6. (c) Enačba $\sin z = 0$ pomeni $e^{iz} = e^{-iz}$, torej $e^{2iz} = 1$. Vse vrednosti logaritma števila $1$ so $2k\pi i$, zato je $2iz = 2k\pi i$ in $z = k\pi$. Vse ničle so realne. $\blacksquare$

## Drugače: Z analogijo

Splošna gladka preslikava ravnine je kot raztegljiva folija: v okolici točke jo lahko v eno smer potegneš bolj kot v drugo, jo zasučeš ali prezrcališ. Majhen krogec postane elipsa. Za opis potrebuješ štiri neodvisna števila $u_x, u_y, v_x, v_y$.

Holomorfna funkcija je kot povečava na fotokopirnem stroju, v katerega list položiš zasukan: vse smeri se raztegnejo enako in se zasučejo za isti kot. Zadoščata dve števili, povečava in kot, ki ju nosi $f'(z_0)$. Cauchy-Riemannovi enačbi sta natanko pogoja, ki iz štirih števil naredita dve. Konjugiranje $\bar z$ je zrcalo: razdalje ohrani, usmerjenost obrne, zato ni holomorfno.

Meja analogije: kopirni stroj povečuje povsod enako, pri holomorfni funkciji pa se povečava in kot od točke do točke spreminjata. Pri $f'(z_0) = 0$ slika odpove. Funkcija $z^2$ v izhodišču kote podvoji.

## Drugače: Bolj natančno

**Wirtingerjeva odvoda.** Z $x = \frac{z + \bar z}2$ in $y = \frac{z - \bar z}{2i}$ definiramo

$$\frac{\partial f}{\partial\bar z} = \frac12(f_x + if_y)$$

Če vstavimo $f = u + iv$, dobimo $\frac12\left[(u_x - v_y) + i(v_x + u_y)\right]$. Cauchy-Riemannovi enačbi se torej združita v eno: $\frac{\partial f}{\partial\bar z} = 0$. Holomorfna funkcija »ni odvisna od $\bar z$«. Zato $|z|^2 = z\bar z$ ni holomorfna: njen odvod po $\bar z$ je $z$, ki je nič le v izhodišču.

**Matrika.** Jacobijeva matrika realne preslikave $(x, y) \mapsto (u, v)$ ima pri holomorfni funkciji obliko $\begin{pmatrix}a&-b\\b&a\end{pmatrix}$ z determinanto $a^2 + b^2 = |f'|^2$. Ploščine se zato povečajo za faktor $|f'|^2$.

**Napaka trika.** Taylorjeva vrsta da $\frac{\operatorname{Im}f(x+ih)}h = f'(x) - \frac{h^2}6f'''(x) + \cdots$ Pri $h = 10^{-12}$ je drugi člen daleč pod natančnostjo računalnika.

## Drugače: Uporaba v stroki

- **Elektrotehnika in mehatronika.** Prenosna funkcija $H(s) = \frac1{1 + s\tau}$ je holomorfna povsod razen v polu $s = -\frac1\tau$. Lega polov pove, ali je sistem stabilen.
- **Tokovi in polja.** Pri ravninskem toku idealne tekočine je $u$ potencial, $v$ pa tokovna funkcija. Pravokotni družini krivulj sta ekvipotencialne črte in tokovnice.
- **Strojništvo in letalstvo.** Kompleksni korak se uporablja pri optimizaciji oblik, na primer kril in lopatic, kjer so potrebni zelo natančni odvodi.

## Preveri se

? Tri od naštetih funkcij so cele, ena ne sodi mednje. Katera?
- $z^3 - 2iz$
~ Polinom s kompleksnimi koeficienti je cela funkcija; $i$ v koeficientu ničesar ne pokvari.
- $e^{-z^2}$
~ Kompozitum celih funkcij $e^w$ in $w = -z^2$ je cela funkcija.
+ $z + \bar z$
- $\sin(iz)$
~ Sinus je cela funkcija tudi za imaginarne argumente, neomejenost tega ne spremeni.
> $z + \bar z = 2x$ je realna funkcija z $u_x = 2$ in $v_y = 0$, zato ni odvedljiva nikjer.

? Skica kaže, kako holomorfna funkcija $f = u + iv$ preslika majhen korak iz točke $z_0$. Mrežni kvadratek je na obeh delih enako velik. Iz nje odčitaj $f'(z_0)$ in vpiši vrednost $u_y$ v točki $z_0$.
:::risba skica
opis: Levo je v ravnini z puščica iz z₀, dolga 1 kvadratek, usmerjena vodoravno desno. Desno je v ravnini w njena slika, puščica iz f(z₀), dolga 2 kvadratka, usmerjena navpično navzgor.
območje: 0; 0 .. 9; 4
enota: 32
mreža: da
puščica: 1; 1 -> 2; 1 | Δz | pod | modra
točka: 1; 1 | z_0 | levo
puščica: 7; 1 -> 7; 3 | Δw | desno | oranžna
točka: 7; 1 | f(z_0) | pod
napis: 1,5; 3,5 | ravnina z | sredina
napis: 7; 3,5 | ravnina w | sredina
:::
= -2 | 0
~ 2 | To je $v_x$. Druga Cauchy-Riemannova enačba ima minus: $u_y = -v_x$.
~ 0 | To je $u_x$, realni del odvoda. Vprašanje sprašuje po odvodu $u$ po $y$.
> Korak se podvoji in zasuka za $90^\circ$, zato je $f'(z_0) = 2i = u_x + iv_x$. Torej $v_x = 2$ in $u_y = -2$.

? Program računa odvod z $\frac{\operatorname{Im}f(x+ih)}h$. Ko v kodi $x^2$ zamenjamo z $|x|^2$, za vsak realni $x$ vrne $0$. Kaj je vzrok?
- Korak $h$ je premajhen, zato se izgubijo veljavne števke.
~ Pri tem triku ne odštevamo skoraj enakih števil. Rezultat je $0$ pri vsakem $h$.
+ Funkcija $|z|^2$ ima samo realne vrednosti in v okolici realne točke ni holomorfna.
- Funkcija $|x|^2$ na realni osi ni odvedljiva.
~ Na realni osi je $|x|^2 = x^2$ z odvodom $2x$. Težava nastane zunaj osi.
- Funkcija $|z|^2$ ni zvezna.
~ Je zvezna povsod, a zveznost za ta trik ne zadošča.
> Trik sloni na $f(x+ih) \approx f(x) + ih\,f'(x)$, kar velja za holomorfno funkcijo. Pri $|z|^2$ je imaginarni del vedno $0$.

? Kje v izpeljavi je prva napaka? (1) $1 = (-1)(-1)$. (2) $\operatorname{Log}1 = \operatorname{Log}(-1) + \operatorname{Log}(-1)$. (3) $\operatorname{Log}(-1) = i\pi$. (4) Zato je $0 = 2\pi i$.
- V koraku 1.
~ Produkt je pravilen tudi v kompleksnih številih.
+ V koraku 2.
- V koraku 3.
~ $\ln|-1| = 0$ in $\operatorname{Arg}(-1) = \pi$, zato je vrednost pravilna.
- V koraku 4.
~ To je pravilen sklep iz korakov 2 in 3; protislovje izvira od prej.
> Vsota argumentov $\pi + \pi = 2\pi$ ni glavni argument. Pravilo za glavni logaritem velja le do večkratnika $2\pi i$.

? Razvrsti korake pri iskanju holomorfne funkcije $f$ z danim realnim delom $u$ in dano vrednostjo $f(0)$.
1. Preveri, da je $u_{xx} + u_{yy} = 0$.
2. Integriraj $v_y = u_x$ po $y$ in dodaj neznano funkcijo $c(x)$.
3. Iz $v_x = -u_y$ določi $c'(x)$.
4. Integriraj $c'(x)$, da ostane ena neznana realna konstanta.
5. Konstanto določi iz vrednosti $f(0)$.
> Brez harmoničnosti $f$ ne obstaja, zato je preizkus prvi. Funkcijo $c(x)$ lahko določi šele druga enačba, številsko konstanto pa šele dodatni pogoj.

<<RACUN
vrednost: e | 2.718282
enako: (x+i*y)^2 | x^2-y^2+2*i*x*y
enako: (x+i*y)^2+3*(x+i*y) | x^2-y^2+3*x+i*(2*x*y+3*y)
vrednost: ln(0.5)/0.010 | -69.3
vrednost: pi/2/0.010 | 157.1
vrednost: 2*pi/0.010 | 628.3
odvod: x^3-3*x*y^2-2*y | x | 3*x^2-3*y^2
odvod: x^3-3*x*y^2-2*y | y | -6*x*y-2
odvod: 3*x^2*y-y^3+2*x+1 | x | 6*x*y+2
odvod: 3*x^2*y-y^3+2*x+1 | y | 3*x^2-3*y^2
enako: (x+i*y)^3+2*i*(x+i*y)+i | x^3-3*x*y^2-2*y+i*(3*x^2*y-y^3+2*x+1)
enako: 3*(1+i)^2+2*i | 8*i
resi: w^2-4*w+1=0 | w | 2-sqrt(3), 2+sqrt(3)
vrednost: ln(2+sqrt(3)) | 1.317
vrednost: (e^10-e^(-10))/2 | 11013.2
odvod: e^x*cos(y) | y | -e^x*sin(y)
enako: (1-i)^2/(1+i)^2 | -1
enako: ((2+i+1/2)^2-(2+i)^2)*2 | 9/2+2*i
>>

:::simboli
z | kompleksna spremenljivka | z = x + iy |
x | realni del števila $z$ | x = \operatorname{Re}z |
y | imaginarni del števila $z$ | y = \operatorname{Im}z |
i | imaginarna enota | i^2 = -1 |
f | kompleksna funkcija | f = u + iv |
f' | kompleksni odvod | f' = u_x + iv_x |
u | realni del funkcije | u = \operatorname{Re}f |
v | imaginarni del funkcije | v = \operatorname{Im}f |
u_x, u_y | parcialna odvoda realnega dela | |
v_x, v_y | parcialna odvoda imaginarnega dela | |
u_{xx}, u_{yy} | druga parcialna odvoda realnega dela | |
f_x, f_y | parcialna odvoda funkcije $f$ | f_x = u_x + iv_x |
z_0 | točka, v kateri računamo odvod | | | v primeru 2 pol filtra
\Delta z | sprememba spremenljivke | \Delta z = \Delta x + i\Delta y |
h | korak (realno število) | |
\Delta f | sprememba funkcije | \Delta f = f(z_0 + \Delta z) - f(z_0) |
r | ostanek linearnega približka | |
a, b | realni in imaginarni del odvoda | f'(z_0) = a + ib | | v primeru 3 je $a$ parameter
\bar z | konjugirano število | \bar z = x - iy |
e | osnova naravnih logaritmov | |
s | kompleksna krožna frekvenca | z = e^{sT} | s^{-1}
T | čas med vzorcema | | s
k | celo število | k \in \mathbb Z |
:::
