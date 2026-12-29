---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Curek zraka udari pravokotno ob ravno steno in se razdeli na levo in desno. V modelu brez viskoznosti tok opišeta dve funkciji: potencial $\varphi(x, y)$, katerega gradient je hitrost, in tokovna funkcija $\psi(x, y)$, ki je vzdolž tokovnic konstantna. Obe lahko spravimo v eno samo kompleksno funkcijo $F = \varphi + i\psi$.

Kolega pri projektu trdi: »Kompleksna funkcija je samo par dveh realnih. Vzamem $\varphi = x^2 - y^2$ in $\psi = x^2 + y^2$. Oba sta polinoma, torej je $F$ lepo odvedljiva in tok je pravi.«

Preizkusimo ga v točki $(2, 1)$. Tokovnica mora teči v smeri hitrosti, to je v smeri gradienta $\varphi$. Gradient $\psi$ je na tokovnico pravokoten, zato morata biti gradienta pravokotna med seboj. Pri njem sta $(4, -2)$ in $(4, 2)$, skalarni produkt pa je $16 - 4 = 12$, ne $0$. Njegove »tokovnice« torej ne sledijo hitrosti.

Polinoma sta gladka, par pa vseeno ni dober. Med $\varphi$ in $\psi$ mora veljati še neka zveza. Odkrili jo bomo, ko bomo vprašali, kaj sploh pomeni odvod po kompleksni spremenljivki. Ista zveza ureja stacionarno temperaturo v plošči in električni potencial v prostoru brez naboja.

## Razlaga

**1. Funkcija kot par.** Pišemo $z = x + iy$ in $f(z) = u(x, y) + i\,v(x, y)$. Realni funkciji $u$ in $v$ sta **realni del** in **imaginarni del** funkcije $f$. Pri kvadriranju dobimo
$$z^2 = (x + iy)^2 = x^2 - y^2 + 2ixy,$$
torej $u = x^2 - y^2$ in $v = 2xy$.

*Hiter preizkus:* koliko sta $u$ in $v$ pri $z = 2 + i$? ($u = 3$ in $v = 4$, saj je $(2 + i)^2 = 3 + 4i$.)

**2. Kompleksni odvod.** **Definicija.** Naj bo $f$ definirana v okolici točke $z_0$. Če obstaja končna limita
$$f'(z_0) = \lim_{h \to 0} \frac{f(z_0 + h) - f(z_0)}{h},$$
je $f$ v $z_0$ **kompleksno odvedljiva**. Tu je $h$ kompleksno število. V ničlo se lahko približuje iz katerekoli smeri, limita pa mora biti pri vseh načinih približevanja ista. V tem je vsa razlika do realnega odvoda.

**Definicija.** Funkcija je **holomorfna na odprti množici** $D$, če je kompleksno odvedljiva v vsaki točki $D$. **Holomorfna v točki** $z_0$ je, če je odvedljiva v neki celi okolici točke $z_0$. Funkcija, ki je holomorfna na vsej ravnini $\mathbb{C}$, je **cela**.

Dokazi pravil za vsoto, produkt, kvocient in kompozitum so enaki kot v realnem, zato je $(z^n)' = n z^{n-1}$. Polinomi so cele funkcije, racionalne funkcije pa so holomorfne povsod, kjer imenovalec ni nič.

Za $f(z) = \bar z$ je diferenčni kvocient $\frac{\bar h}{h}$. Pri realnem $h$ je enak $1$, pri čisto imaginarnem pa $-1$. Limite ni v nobeni točki.

*Hiter preizkus:* ali je $\operatorname{Re} z$ kje kompleksno odvedljiva? (Ne. Kvocient $\frac{\operatorname{Re} h}{h}$ je pri realnem $h$ enak $1$, pri imaginarnem pa $0$.)

**3. Cauchy-Riemannovi enačbi.** Delna odvoda označimo z indeksom, na primer $u_x = \frac{\partial u}{\partial x}$.

**Izrek (potrebni pogoj).** Če je $f = u + iv$ kompleksno odvedljiva v $z_0$, potem v tej točki obstajajo parcialni odvodi $u$ in $v$ ter velja
$$u_x = v_y, \qquad u_y = -v_x.$$

**Dokaz.** Limita je iz vseh smeri ista, zato jo izračunamo po dveh. Pri realnem $h = s$ se spreminja le $x$:
$$f'(z_0) = u_x + i\,v_x.$$
Pri $h = is$ se spreminja le $y$. Ker je $\frac1i = -i$, dobimo
$$f'(z_0) = \frac{1}{i}\,(u_y + i\,v_y) = v_y - i\,u_y.$$
Izraza sta enaka, zato se ujemata realna in imaginarna dela: $u_x = v_y$ in $v_x = -u_y$. $\square$

**Izrek (zadostni pogoj).** Če imata $u$ in $v$ v okolici $z_0$ parcialne odvode prvega reda, ki so v $z_0$ zvezni, in če v $z_0$ veljata Cauchy-Riemannovi enačbi, potem je $f$ v $z_0$ kompleksno odvedljiva in $f'(z_0) = u_x + i\,v_x$.

**Dokaz.** Zaradi zveznosti parcialnih odvodov sta $u$ in $v$ v $z_0$ diferenciabilni. Za $h = s + it$ je zato prirastek $f$ enak
$$\Delta f = (u_x + i v_x)\,s + (u_y + i v_y)\,t + o(|h|).$$
Po enačbah je $u_y + i v_y = -v_x + i u_x = i\,(u_x + i v_x)$. Torej je
$$\Delta f = (u_x + i v_x)(s + it) + o(|h|).$$
Delimo s $h$ in pošljemo $h \to 0$. Ostane $u_x + i v_x$. $\square$

Zdaj lahko ocenimo kolegov par: $u_x = 2x$, $v_y = 2y$, $u_y = -2y$, $-v_x = -2x$. Enačbi veljata samo na premici $x = y$. Okoli nobene točke na njej ni kroga, v katerem bi veljali povsod. Njegova $F$ ni holomorfna v nobeni točki. Pravi par za isti potencial je $\psi = 2xy$, to je $F = z^2$.

:::premisli
Funkcija $f(z) = |z|^2 = x^2 + y^2$ je realna in zelo gladka. Kje je kompleksno odvedljiva in kje holomorfna? Najprej napovej, nato preveri s Cauchy-Riemannovima enačbama.
---
Tu je $u = x^2 + y^2$ in $v = 0$. Enačbi zahtevata $2x = 0$ in $2y = 0$, torej veljata le v $z = 0$. Parcialni odvodi so zvezni, zato je $f$ v $0$ odvedljiva in $f'(0) = 0$. Holomorfna pa ni nikjer, niti v $0$, ker v nobeni okolici ničle ni odvedljiva povsod.
:::

**4. Kaj odvod naredi s sliko.** Blizu $z_0$ je $f(z_0 + h) \approx f(z_0) + f'(z_0)\,h$. Množenje s kompleksnim številom $f'(z_0) \ne 0$ majhen vektor $h$ raztegne za faktor $|f'(z_0)|$ in zavrti za kot $\arg f'(z_0)$. Vse vektorje v točki zavrti enako, zato se koti med krivuljami ohranijo. Taka preslikava je **konformna**. Kjer je $f'(z_0) = 0$, sklep odpove: $z^2$ v točki $0$ kote podvoji.

Oglej si to na drobnem kvadratku s črko F okoli točke $z_0 = 2 + i$. Skica najprej kaže $z^2$: tam je odvod $4 + 2i$, zato je slika kvadratka povečana in zavrtena. Primerjaj sliki modre stranice (korak v desno) in oranžne (korak navzgor): med njima je še vedno pravi kot.

Preden izbereš drugo funkcijo, napovej: kam bosta kazali modra in oranžna stranica pri $\bar z$ in kam pri $|z|^2$? Bo črka F še berljiva? Nato preveri z gumboma. Nazadnje izberi spet $z^2$ in kvadratek povleci proti točki $0$, kjer je odvod $0$.

:::skica kvadratek-in-slika/kvadratek
opis: Interaktivna skica. Levo je v ravnini z kvadratek s stranico 0,5 in črko F okoli točke 2 + i, desno njegova slika v istem merilu. Učenec izbere funkcijo in vleče kvadratek. Pri z² je slika okoli 3 + 4i skoraj kvadrat, zavrten za 26,6° in raztegnjen s faktorjem 4,47. Pri konjugiranem z je enako velik, a prezrcaljen. Pri kvadratu absolutne vrednosti se splošči v daljico na realni osi.
:::

Pri $z^2$ je slika zunaj okolice ničle skoraj kvadratek, zavrten in povečan, pri $\bar z$ prezrcaljen, pri $|z|^2$ sploščen v daljico. Od teh treh funkcij je holomorfna samo $z^2$.

Vodoravnice $v = d$ in navpičnice $u = c$ se v ravnini $w = u + iv$ sekajo pravokotno. Če je $f' \ne 0$, se zato pravokotno sekajo tudi krivulje $u(x, y) = c$ in $v(x, y) = d$ v ravnini $z$. Pri toku so to **ekvipotenciale** in **tokovnice**.

:::risba graf
opis: Prvi kvadrant ravnine z za funkcijo z². Polna krivulja je ekvipotenciala x² − y² = {c}, črtkana je tokovnica 2xy = {d}. Sekata se pravokotno v točki ({sqrt((c+sqrt(c*c+d*d))/2):.2}; {d/(2*sqrt((c+sqrt(c*c+d*d))/2)):.2}). V aplikaciji c in d spreminjata drsnika.
x: 0 .. 4 | 1 | x
y: 0 .. 4 | 1 | y
enako: da
drsnik: c | 0 .. 5 | 1 | 3 | vrednost potenciala c
drsnik: d | 1 .. 6 | 1 | 4 | vrednost tokovne funkcije d
f: sqrt(x^2-c) | modra debelo
f: d/(2*x) | oranžna črtkano | 0,1 .. 4
točka: sqrt((c+sqrt(c^2+d^2))/2); d/(2*sqrt((c+sqrt(c^2+d^2))/2)) | z | desno
podnapis: Polna: x² − y² = {c}. Črtkana: 2xy = {d}. V presečišču je z² = {c} + {d}i.
:::

Premikaj drsnika in opazuj kot v presečišču: ostane pravi. Presečišče je hkrati kvadratni koren števila $c + di$ iz prvega kvadranta. Pri $c = 3$, $d = 4$ je to $2 + i$.

*Hiter preizkus:* za kolikšen kot $z^2$ zavrti majhen vektor v točki $z_0 = i$? (Odvod je $2i$, zato za $90^\circ$; dolžino podvoji.)

**5. Harmonične funkcije.** **Definicija.** Realna funkcija $u$ z zveznimi drugimi parcialnimi odvodi je na odprti množici **harmonična**, če tam reši Laplaceovo enačbo
$$u_{xx} + u_{yy} = 0.$$

**Izrek.** Realni in imaginarni del holomorfne funkcije sta harmonični funkciji.

**Dokaz.** Uporabimo dejstvo, ki ga tu ne dokazujemo: holomorfna funkcija ima odvode vseh redov, zato so drugi parcialni odvodi $u$ in $v$ zvezni. Prvo enačbo odvajamo po $x$, drugo po $y$:
$$u_{xx} = v_{yx}, \qquad u_{yy} = -v_{xy}.$$
Mešana odvoda sta enaka, zato je vsota $0$. Za $v$ ravnamo enako. $\square$

Obratno: na enostavno povezanem območju (povezanem in brez lukenj) ima vsaka harmonična $u$ **harmonično konjugiranko** $v$, da je $u + iv$ holomorfna. Določena je do realne konstante. Poiščemo jo z integriranjem Cauchy-Riemannovih enačb, kot v primeru 2.

*Hiter preizkus:* je lahko $x^2 + y^2$ realni del holomorfne funkcije? (Ne, vsota drugih odvodov je $4$.)

**6. Eksponentna funkcija.** Definiramo
$$e^z = e^x(\cos y + i \sin y).$$
Tu je $u = e^x \cos y$ in $v = e^x \sin y$. Enačbi veljata povsod: $u_x = e^x \cos y = v_y$ in $u_y = -e^x \sin y = -v_x$. Zato je $e^z$ cela in $(e^z)' = u_x + i v_x = e^z$. Velja še $e^{z + w} = e^z e^w$.

Iz definicije preberemo $|e^z| = e^x$, torej $e^z$ nima ničel. Kot $y$ se ponovi na $2\pi$, zato ima $e^z$ periodo $2\pi i$.

*Hiter preizkus:* koliko je $e^{i\pi}$? ($-1$.)

**7. Sinus in kosinus.** Eulerjevo formulo razširimo na vse $z$:
$$\cos z = \frac{e^{iz} + e^{-iz}}{2}, \qquad \sin z = \frac{e^{iz} - e^{-iz}}{2i}.$$
Funkciji sta celi, $(\sin z)' = \cos z$, $(\cos z)' = -\sin z$ in $\sin^2 z + \cos^2 z = 1$. Razstavljen sinus je
$$\sin(x + iy) = \sin x \cosh y + i \cos x \sinh y.$$

:::premisli
V realnem je $|\cos x| \le 1$. Iz $\sin^2 z + \cos^2 z = 1$ bi kdo sklepal, da je tudi $|\cos z| \le 1$ za vsak kompleksen $z$. Kje se sklep podre? Preizkusi $z = iy$.
---
Dobimo $\cos(iy) = \frac{e^{-y} + e^{y}}{2} = \cosh y$, kar raste prek vseh meja. Kvadrata kompleksnih števil nista nujno nenegativna, zato vsota $1$ ne omeji posameznega člena: $\sin^2(iy) = -\sinh^2 y$.
:::

**8. Logaritem in potenca.** Za $z \ne 0$ iščemo vse $w$, za katere je $e^w = z$. Iz $|e^w| = e^{\operatorname{Re} w}$ sledi
$$\ln z = \ln|z| + i(\arg z + 2k\pi), \qquad k \in \mathbb{Z}.$$
Rešitev je neskončno mnogo. **Glavna vrednost** $\operatorname{Ln} z$ vzame argument $\operatorname{Arg} z \in (-\pi, \pi]$. Holomorfna je na ravnini brez poltraka $(-\infty, 0]$, tam je $(\operatorname{Ln} z)' = \frac1z$. Čez poltrak argument skoči za $2\pi$.

Splošna potenca je za $z \ne 0$ določena kot $z^a = e^{a \ln z}$ in ima lahko več vrednosti. Glavno dobimo z $\operatorname{Ln}$. Pri celem $a$ je vrednost ena sama.

Kje so funkcije holomorfne:

| funkcija | območje | posebnost |
|---|---|---|
| $e^z$ | $\mathbb{C}$ | perioda $2\pi i$ |
| $\sin z$, $\cos z$ | $\mathbb{C}$ | nista omejeni |
| $\frac1z$ | $\mathbb{C} \setminus \{0\}$ | brez $z = 0$ |
| $\operatorname{Ln} z$ | $\mathbb{C} \setminus (-\infty, 0]$ | skok $2\pi i$ |

*Hiter preizkus:* koliko je $\operatorname{Ln}(-1)$? ($i\pi$, saj je $|-1| = 1$ in $\operatorname{Arg}(-1) = \pi$.)

## Rešeni primeri

### Primer 1 (lažji): curek ob steni

Zrak teče proti steni $y = 0$ in zavzema polravnino $y > 0$. V modelu nestisljivega toka brez viskoznosti in vrtincev blizu točke zastoja velja $F(z) = k z^2$ s $k = 15\,\mathrm{s^{-1}}$. Preveri, da je $F$ holomorfna, in poišči hitrost v točki $x = 0{,}02\,\mathrm{m}$, $y = 0{,}01\,\mathrm{m}$.

**Podatki:** $F(z) = k z^2$, $k = 15\,\mathrm{s^{-1}}$, $z = (0{,}02 + 0{,}01i)\,\mathrm{m}$, hitrost je gradient potenciala $\varphi = \operatorname{Re} F$
**Iščemo:** komponenti hitrosti $v_x$, $v_y$ in velikost $|\vec v|$

:::formula
$F'(z) = \varphi_x + i\,\psi_x = \varphi_x - i\,\varphi_y = v_x - i\,v_y$
:::

**Rešitev:**

1. Dela sta $\varphi = k(x^2 - y^2)$ in $\psi = 2kxy$.
2. Cauchy-Riemannovi enačbi: $\varphi_x = 2kx = \psi_y$ in $\varphi_y = -2ky = -\psi_x$. Odvodi so zvezni, zato je $F$ cela.
3. Odvod je $F'(z) = 2kz$. V dani točki: $2 \cdot 15 \cdot 0{,}02 = 0{,}6$ in $2 \cdot 15 \cdot 0{,}01 = 0{,}3$, torej $F' = (0{,}6 + 0{,}3i)\,\mathrm{m/s}$.
4. Ker je $F' = v_x - i\,v_y$, je $v_x = 0{,}6\,\mathrm{m/s}$ in $v_y = -0{,}3\,\mathrm{m/s}$. Predznak je smiseln: zrak se spušča proti steni in odteka vstran.
5. Velikost: $|\vec v| = |F'| = \sqrt{0{,}6^2 + 0{,}3^2} \approx 0{,}67\,\mathrm{m/s}$.
6. Odgovor: zrak se v tej točki giblje s hitrostjo približno $0{,}67\,\mathrm{m/s}$, desno in proti steni.

### Primer 2: toplotni tok v jekleni plošči

Tanka jeklena plošča je na obeh ploskvah izolirana, v njej ni virov toplote, stanje je stacionarno, toplotna prevodnost pa je povsod $\lambda = 50\,\mathrm{W/(m\,K)}$. Na opazovanem delu je temperatura v °C
$$T(x, y) = 40 + 3x^2 - 3y^2 + 4xy,$$
kjer sta $x$ in $y$ v decimetrih. Poišči funkcijo $S$, katere nivojnice so črte toplotnega toka, in gostoto toplotnega toka v točki $(1, 1)$.

**Podatki:** $T = 40 + 3x^2 - 3y^2 + 4xy$ (°C; $x$, $y$ v dm), $\lambda = 50\,\mathrm{W/(m\,K)}$, točka $(1, 1)$
**Iščemo:** harmonično konjugiranko $S$, funkcijo $f(z) = T + iS$ in velikost gostote toka $q$

:::formula
$S_y = T_x$, $\quad S_x = -T_y$, $\quad q = \lambda\,|\nabla T| = \lambda\,|f'(z)|$
:::

**Rešitev:**

1. Preverimo harmoničnost: $T_{xx} + T_{yy} = 6 - 6 = 0$. Konjugiranka obstaja, ker ravnina nima lukenj.
2. Iz $S_y = T_x = 6x + 4y$ z integriranjem po $y$ dobimo $S = 6xy + 2y^2 + g(x)$. »Konstanta« je lahko odvisna od $x$.
3. Druga enačba: $S_x = 6y + g'(x)$ mora biti $-T_y = 6y - 4x$. Torej je $g'(x) = -4x$ in $g(x) = -2x^2 + C$.
4. Izberemo $C = 0$: $S = 6xy + 2y^2 - 2x^2$.
5. Zapišemo z $z$. Na realni osi ($y = 0$) je $f = 40 + 3x^2 - 2ix^2$, zato poskusimo $f(z) = 40 + (3 - 2i)z^2$. Razčlenitev potrdi oba dela.
6. Odvod: $f'(z) = 2(3 - 2i)z$. V točki $z = 1 + i$ je $f' = 10 + 2i$.
7. Velikost gradienta: $|f'| = \sqrt{10^2 + 2^2} = \sqrt{104} \approx 10{,}2$ kelvina na decimeter, to je $102\,\mathrm{K/m}$.
8. Gostota toka: $q = 50 \cdot 102 = 5100\,\mathrm{W/m^2}$.
9. Odgovor: črte toplotnega toka so krivulje $6xy + 2y^2 - 2x^2 = \text{konst.}$, gostota toka v $(1, 1)$ je približno $5{,}1\,\mathrm{kW/m^2}$. Teče v smeri $-\nabla T = (-10, 2)$, proti hladnejšemu.

### Primer 3 (težji): potencial brez naboja

Fizik v brezdimenzijskih enotah modelira električni potencial v ravninskem območju brez naboja z nastavkom
$$u(x, y) = e^{ax}\cos 3y + x^3 + b\,x y^2, \qquad a > 0.$$
Določi $a$ in $b$, poišči holomorfno funkcijo $f$ z realnim delom $u$ in vrednostjo $f(0) = 1 + 2i$ ter reši enačbo $f(z) - z^3 = -8 + 2i$.

**Podatki:** $u = e^{ax}\cos 3y + x^3 + bxy^2$, $a > 0$, $f(0) = 1 + 2i$
**Iščemo:** $a$, $b$, $f(z)$ in vse rešitve enačbe

:::formula
$u_{xx} + u_{yy} = 0$, $\quad v_y = u_x$, $\quad v_x = -u_y$, $\quad \ln w = \ln|w| + i(\arg w + 2k\pi)$
:::

**Rešitev:**

1. V območju brez naboja je potencial harmoničen. Izračunamo $u_{xx} + u_{yy} = (a^2 - 9)\,e^{ax}\cos 3y + (6 + 2b)\,x$.
2. Vsota je povsod enaka $0$ natanko tedaj, ko je $a^2 = 9$ in $6 + 2b = 0$. Zaradi $a > 0$ je $a = 3$, poleg tega je $b = -3$.
3. $v_y = u_x = 3e^{3x}\cos 3y + 3x^2 - 3y^2$, zato je $v = e^{3x}\sin 3y + 3x^2 y - y^3 + g(x)$.
4. $v_x = 3e^{3x}\sin 3y + 6xy + g'(x)$, hkrati je $-u_y = 3e^{3x}\sin 3y + 6xy$. Zato je $g' = 0$ in $g = C$.
5. Sestavimo: $e^{3x}(\cos 3y + i \sin 3y) = e^{3z}$ in $x^3 - 3xy^2 + i(3x^2y - y^3) = z^3$. Torej je $f(z) = e^{3z} + z^3 + iC$.
6. Pogoj $f(0) = 1 + iC = 1 + 2i$ da $C = 2$ in $f(z) = e^{3z} + z^3 + 2i$.
7. Enačba se poenostavi v $e^{3z} = -8$. Reši jo sam.

:::premisli
Poišči vse $z$, za katere je $e^{3z} = -8$. Koliko jih leži v pasu $0 \le \operatorname{Im} z < 2\pi$?
---
$3z = \ln 8 + i(\pi + 2k\pi)$. Ker je $\ln 8 = 3 \ln 2$, je $z = \ln 2 + \frac{(2k+1)\pi}{3}\,i$, $k \in \mathbb{Z}$. V pasu so tri: imaginarni deli so $\frac{\pi}{3}$, $\pi$ in $\frac{5\pi}{3}$. Realna enačba $e^{3x} = -8$ rešitve nima.
:::

## Pogoste napake

- **»$u$ in $v$ sta gladki, torej je $f$ holomorfna.«** Gladkost zagotovi odvedljivost v realnem smislu. Kompleksni odvod zahteva še povezavo med $u$ in $v$. Popravek: preveri obe Cauchy-Riemannovi enačbi, kot pri kolegovem paru.
- **»Enačbi veljata v točki, torej je $f$ tam holomorfna.«** Pri $|z|^2$ veljata v $0$, a okoli ničle ne. Popravek: za holomorfnost potrebuješ celo odprto okolico, ne točke ali premice.
- **Izgubljen minus.** Kdor uporabi $u_y = v_x$, zavrne celo $z^2$, ki je zagotovo odvedljiva. Popravek: enačbi preskusi na $z^2$, kjer je $u_y = -2y$ in $v_x = 2y$.
- **Integracijska konstanta kot število.** Pri integriranju $v_y$ po $y$ je »konstanta« funkcija $g(x)$. Brez nje bi v primeru 2 izgubil člen $-2x^2$.
- **Realne navade pri elementarnih funkcijah.** Trditve $|\cos z| \le 1$, »$e^z = -8$ nima rešitve« in »logaritem je en sam« so v $\mathbb{C}$ napačne. Popravek: vrni se k definicijam z $e^z$ in upoštevaj periodo $2\pi i$.

## Povzetek

- **Kompleksni odvod** je limita $\frac{f(z_0+h) - f(z_0)}{h}$, enaka za vse načine $h \to 0$ v $\mathbb{C}$.
- **Holomorfna** funkcija je odvedljiva v vsaki točki odprte množice.
- **Cauchy-Riemannovi enačbi** sta potrebni:

$$u_x = v_y, \qquad u_y = -v_x$$

- Če so parcialni odvodi še zvezni, enačbi za odvedljivost **zadoščata** in $f' = u_x + i v_x$.
- Realni in imaginarni del holomorfne funkcije sta **harmonična**; krivulje $u = c$ in $v = d$ se pri $f' \ne 0$ sekajo pravokotno.
- **Eksponentna funkcija** ima periodo $2\pi i$ in nima ničel; $\sin z$ in $\cos z$ sta neomejena.
- **Logaritem** ima neskončno vrednosti:

$$\ln z = \ln|z| + i(\arg z + 2k\pi)$$

## Za izpit

Znati moraš povedati:
- definicijo kompleksnega odvoda in razliko med »odvedljiva v točki« in »holomorfna v točki«;
- Cauchy-Riemannovi enačbi kot potrebni pogoj, z dokazom po dveh smereh;
- zadostni pogoj z zveznimi parcialnimi odvodi in njegov dokaz;
- dokaz, da sta $u$ in $v$ harmonični, ter postopek za harmonično konjugiranko;
- definicije $e^z$, $\sin z$, $\cos z$, $\ln z$ in $\operatorname{Ln} z$ z območji holomorfnosti;
- zakaj holomorfna preslikava ohranja kote, kjer je $f' \ne 0$.

### Naloga 1

Zrak z gostoto $\rho = 1{,}2\,\mathrm{kg/m^3}$ priteka s hitrostjo $U = 10\,\mathrm{m/s}$ pravokotno na dolg valj s polmerom $R$. V modelu nestisljivega toka brez viskoznosti in brez cirkulacije je za $|z| \ge R$ kompleksni potencial
$$F(z) = U\left(z + \frac{R^2}{z}\right).$$
(a) Pokaži, da je $F$ holomorfna zunaj valja in da je površina valja tokovnica. (b) Izračunaj velikost hitrosti na površini v točki $z = Re^{i\theta}$ in poišči točki zastoja. (c) Za koliko se tlak na vrhu valja razlikuje od tlaka daleč pred njim? (d) Pri katerih kotih $\theta$ je hitrost na površini enaka $U$?

**Rešitev:**

1. (a) $F$ je vsota polinoma in funkcije $\frac{UR^2}{z}$, ki je holomorfna za $z \ne 0$. Točka $0$ leži v valju, zato je $F$ zunaj njega holomorfna.
2. V polarnem zapisu $z = re^{i\theta}$ je $\frac{1}{z} = \frac1r(\cos\theta - i\sin\theta)$. Imaginarni del je zato $\psi = U\left(r - \frac{R^2}{r}\right)\sin\theta$.
3. Pri $r = R$ je $\psi = 0$ za vsak $\theta$. Tokovna funkcija je na površini konstantna, torej je površina tokovnica in zrak ne teče skoznjo.
4. (b) $F'(z) = U\left(1 - \frac{R^2}{z^2}\right)$, na površini $F' = U(1 - e^{-2i\theta})$.
5. Izpostavimo $e^{-i\theta}$: $1 - e^{-2i\theta} = e^{-i\theta}(e^{i\theta} - e^{-i\theta}) = 2i\,e^{-i\theta}\sin\theta$. Zato je $|\vec v| = |F'| = 2U|\sin\theta|$.
6. Hitrost je $0$ pri $\theta = 0$ in $\theta = \pi$. Točki zastoja sta $z = R$ in $z = -R$.
7. (c) Na vrhu je $\theta = \frac{\pi}{2}$ in $|\vec v| = 2 \cdot 10 = 20\,\mathrm{m/s}$. Bernoullijeva enačba (višinsko razliko zanemarimo): $p - p_\infty = \frac{\rho}{2}\left(U^2 - 4U^2\right) = -\frac32 \rho U^2$.
8. $p - p_\infty = -1{,}5 \cdot 1{,}2 \cdot 10^2 = -180\,\mathrm{Pa}$. Odgovor: tlak na vrhu je za $180\,\mathrm{Pa}$ nižji.
9. (d) $2|\sin\theta| = 1$ da $\theta = 30^\circ, 150^\circ, 210^\circ, 330^\circ$. V teh točkah je tlak v modelu enak $p_\infty$.
10. Omejitev modela: za resničnim valjem se tok odlepi, zato izračunani tlak ob zadnji strani ne velja.

### Naloga 2

(a) Natančno navedi izrek, da sta Cauchy-Riemannovi enačbi potrebni pogoj, in ga dokaži. (b) Določi vse točke, v katerih je $f(z) = z \operatorname{Re} z$ kompleksno odvedljiva, in ugotovi, kje je holomorfna. (c) Dokaži: če je $f$ holomorfna na povezani odprti množici $D$ in zavzame samo realne vrednosti, je konstantna.

**Rešitev:**

1. (a) Izrek: če je $f = u + iv$ kompleksno odvedljiva v $z_0$, v $z_0$ obstajajo $u_x, u_y, v_x, v_y$ ter velja $u_x = v_y$, $u_y = -v_x$.
2. Dokaz: limita diferenčnega kvocienta obstaja, zato je enaka vzdolž $h = s \in \mathbb{R}$ in vzdolž $h = is$. Prva da $u_x + iv_x$, druga $\frac1i(u_y + iv_y) = v_y - iu_y$. Primerjava realnih in imaginarnih delov da enačbi.
3. (b) $f = (x + iy)x = x^2 + ixy$, torej $u = x^2$ in $v = xy$.
4. Odvodi: $u_x = 2x$, $v_y = x$, $u_y = 0$, $v_x = y$. Enačbi $2x = x$ in $0 = -y$ dasta $x = 0$, $y = 0$.
5. V $z \ne 0$ potrebni pogoj ne velja, zato $f$ tam ni odvedljiva. V $0$ so parcialni odvodi zvezni in enačbi veljata, zato je odvedljiva, $f'(0) = 0$. Preveri neposredno: $\frac{h \operatorname{Re} h}{h} = \operatorname{Re} h \to 0$.
6. Odvedljiva je samo v eni točki, zato ni holomorfna nikjer.
7. (c) Če so vrednosti realne, je $v = 0$ na $D$. Po enačbah je $u_x = v_y = 0$ in $u_y = -v_x = 0$ povsod na $D$.
8. Zato je $u$ konstantna vzdolž vsake vodoravne in navpične daljice v $D$. V povezani odprti množici lahko poljubni točki povežemo z lomljenko iz takih daljic, torej je $u$ konstantna na $D$ in z njo $f$. $\square$
9. Povezanost je potrebna: na dveh ločenih krogih je lahko $f$ na prvem $0$ in na drugem $1$.

### Naloga 3

Svetloba z valovno dolžino $\lambda = 600\,\mathrm{nm}$ (v zraku) pada iz stekla z lomnim količnikom $n_1 = 1{,}5$ na mejo z zrakom ($n_2 = 1$) pod kotom $\alpha$, za katerega je $\sin\alpha = \frac56$. (a) Pokaži, da lomni zakon zahteva $\sin\beta = \frac54$, in poišči vse kompleksne rešitve $\beta$. (b) Izračunaj $\cos\beta$. (c) Polje v zraku je sorazmerno z $e^{ik(x\sin\beta + y\cos\beta)}$, kjer je $k = \frac{2\pi}{\lambda}$ in $y > 0$ oddaljenost od meje. Izberi rešitev, ki z oddaljenostjo pojema, in določi razdaljo, na kateri amplituda pade na $\frac1e$ začetne.

**Rešitev:**

1. (a) $n_1 \sin\alpha = n_2 \sin\beta$ da $\sin\beta = 1{,}5 \cdot \frac56 = 1{,}25$. Realnega kota ni, saj je realni sinus največ $1$: pride do popolnega odboja.
2. Naj bo $w = e^{i\beta}$. Iz $\frac{1}{2i}\left(w - \frac1w\right) = \frac54$ dobimo kvadratno enačbo $w^2 - \frac52 i\,w - 1 = 0$.
3. Diskriminanta je $-\frac{25}{4} + 4 = -\frac94$, zato je $w = \frac12\left(\frac52 i \pm \frac32 i\right)$. Rešitvi sta $w = 2i$ in $w = \frac{i}{2}$.
4. Logaritem: $i\beta = \ln 2 + i\left(\frac\pi2 + 2m\pi\right)$ oziroma $i\beta = -\ln 2 + i\left(\frac\pi2 + 2m\pi\right)$. Delimo z $i$: $\beta = \frac\pi2 + 2m\pi \mp i\ln 2$, $m \in \mathbb{Z}$.
5. (b) $\cos\beta = \frac12\left(w + \frac1w\right)$. Pri $w = 2i$ je $\cos\beta = \frac12\left(2i - \frac{i}{2}\right) = \frac34 i$, pri $w = \frac{i}{2}$ pa $-\frac34 i$. Kontrola: $\frac{25}{16} - \frac{9}{16} = 1$.
6. (c) Pri $\cos\beta = \frac34 i$ je $e^{iky\cos\beta} = e^{-\frac34 ky}$, kar pojema. Druga rešitev bi z oddaljenostjo rasla, zato jo zavržemo.
7. Amplituda pade na $\frac1e$ pri $\frac34 k y = 1$: $y = \frac{4}{3k} = \frac{2\lambda}{3\pi}$.
8. $y = \frac{2 \cdot 600}{3\pi} \approx 127\,\mathrm{nm}$. Odgovor: amplituda polja v zraku pade na $\frac1e$ na razdalji okoli $127\,\mathrm{nm}$. Kompleksni »kot« je zapis valov, ki ob meji eksponentno pojemajo.

## Drugače: Na sliki

Predstavljaj si $f$ kot zemljevid. Na list $z$ narišeš drobno kvadratno mrežo, funkcija pa vsako točko prestavi na list $w$.

Pri holomorfni funkciji z $f' \ne 0$ je drobcen kvadratek na listu $w$ spet skoraj kvadratek: povečan in zavrten. Pri poljubnem gladkem paru $u$, $v$ se lahko razpotegne v paralelogram. Cauchy-Riemannovi enačbi povesta prav to: slika koraka v smeri $y$ je slika koraka v smeri $x$, zavrtena za $90^\circ$ v levo in enako dolga.

Funkcija $\bar z$ kvadratke ohrani kvadratne, a jih prezrcali. Smer vrtenja se obrne, zato $\bar z$ ni holomorfna. Same enake dolžine in pravi koti torej še ne zadoščajo, ohraniti se mora tudi orientacija.

## Drugače: Uporaba v stroki

**Strojništvo in energetika.** Konformna preslikava krog spremeni v profil, podoben letalskemu krilu (preslikava Žukovskega). Tok okoli valja iz naloge 1 se tako prenese na tok okoli profila, ker sestava holomorfnih funkcij ostane holomorfna.

**Mehatronika.** Gibanje robota ali ladje v ravnini lahko vodimo s harmoničnim potencialom: cilj privlači, ovira odbija. Nekonstantna harmonična funkcija v notranjosti območja nima lokalnih ekstremov, zato vozilo zunaj cilja ne obtiči v lokalnem minimumu. Obstane pa lahko v sedlu.

**Računalništvo.** Iteracija holomorfne funkcije $z^2 + c$ nariše Mandelbrotovo množico. Preslikave, ki ohranjajo kote, uporabljajo tudi pri lepljenju tekstur na ploskve, ker se vzorec na majhnem ne popači.

## Drugače: Bolj natančno

**Odvod po $\bar z$.** Vpeljemo $\frac{\partial f}{\partial \bar z} = \frac12\left(f_x + i f_y\right)$. Cauchy-Riemannovi enačbi sta skupaj enakovredni pogoju $\frac{\partial f}{\partial \bar z} = 0$. Neformalno: v zapisu z $z$ in $\bar z$ se $\bar z$ ne pojavi. Zato $z \operatorname{Re} z = \frac12(z^2 + z \bar z)$ ni holomorfna.

**Polarne koordinate.** Za $r > 0$ se enačbi glasita $r\,u_r = v_\theta$ in $u_\theta = -r\,v_r$. Z njima hitro preveriš $\operatorname{Ln} z$: $u = \ln r$, $v = \theta$.

**Enačbi v eni točki brez dodatnega pogoja ne zadoščata.** Vzemimo $f(z) = \frac{z^5}{|z|^4}$ za $z \ne 0$ in $f(0) = 0$. Na realni osi je $f(x) = x$, na imaginarni $f(iy) = iy$. V $0$ je torej $u_x = v_y = 1$ in $u_y = v_x = 0$, enačbi veljata. Pri $h = |h|e^{i\theta}$ pa je $\frac{f(h)}{h} = e^{4i\theta}$. Na osi dobimo $1$, na diagonali $\theta = \frac\pi4$ pa $-1$. Limite kvocienta torej ni in $f$ v $0$ ni odvedljiva. Izreka o zadostnem pogoju to ne krši: parcialni odvodi v $0$ niso zvezni.

**Moč holomorfnosti.** Funkcija, ki je na odprti množici enkrat kompleksno odvedljiva, ima tam odvode vseh redov in je v okolici vsake točke vsota svoje Taylorjeve vrste. V realnem to ne velja: $x|x|$ ima prvi odvod povsod, drugega v $0$ nima.

## Preveri se

? Funkciji $u$ in $v$ imata na odprti množici $D$ zvezne parcialne odvode. Katera trditev je pravilna?
- $f = u + iv$ je na $D$ holomorfna, ker sta $u$ in $v$ gladki.
~ Zvezni parcialni odvodi zagotovijo le realno diferenciabilnost. Protiprimer je $\bar z$.
+ $f = u + iv$ je na $D$ holomorfna natanko tedaj, ko povsod na $D$ velja $u_x = v_y$ in $u_y = -v_x$.
- $f = u + iv$ je na $D$ holomorfna natanko tedaj, ko povsod na $D$ velja $u_x = v_y$ in $u_y = v_x$.
~ V drugi enačbi manjka minus. Pri $z^2$ je $u_y = -2y$ in $v_x = 2y$.
> Potrebni in zadostni pogoj se pri zveznih parcialnih odvodih združita v »natanko tedaj«.

? Na sliki je točka $z_0$. Za kolikšen kot (v stopinjah, med $0$ in $360$, v pozitivni smeri) preslikava $f(z) = z^2$ zavrti majhne vektorje v tej točki?
:::risba skica
opis: Kompleksna ravnina z mrežo. Točka z₀ leži eno enoto levo od izhodišča in eno enoto nad realno osjo.
območje: -2,4; -0,8 .. 1,6; 2
enota: 70
mreža: da
puščica: -2,3; 0 -> 1,4; 0
napis: 1,4; 0,25 | Re | sredina
puščica: 0; -0,7 -> 0; 1,8
napis: 0,3; 1,75 | Im | sredina
točka: 0; 0 | 0 | desno pod
točka: 1; 0 | 1 | pod
točka: 0; 1 | i | desno
točka: -1; 1 | z_0 | levo nad | modra
:::
= 135 | 0,5
~ 270 | To je argument slike $f(z_0) = -2i$, ne odvoda.
~ 45 | Kot $\arctan$ brez upoštevanja kvadranta ni pravi: $f'(z_0)$ leži v drugem kvadrantu.
> $z_0 = -1 + i$, $f'(z_0) = 2z_0 = -2 + 2i$. Njegov argument je $135^\circ$, faktor raztega pa $2\sqrt2$.

? Študent obravnava $f(z) = x^2 + i y^2$: »(1) $u_x = 2x$, $v_y = 2y$, $u_y = v_x = 0$. (2) Enačbi veljata natanko na premici $y = x$. (3) Odvodi so zvezni, zato je $f$ na premici odvedljiva. (4) Torej je $f$ na premici holomorfna.« Kateri korak je napačen?
- korak 2
~ Druga enačba velja povsod ($0 = 0$), prva zahteva $2x = 2y$. Premica je pravilno določena.
- korak 3
~ Zvezni parcialni odvodi in veljavni enačbi v točki zadoščajo za odvedljivost v tej točki.
+ korak 4
> Holomorfnost zahteva odvedljivost v odprti okolici. Nobena okolica točke na premici ne leži cela na premici, zato $f$ ni holomorfna nikjer.

? Razvrsti števila po absolutni vrednosti od najmanjšega do največjega.
1. $\sin \pi$
2. $e^{-1 + 5i}$
3. $e^{10i}$
4. $\cos(2i)$
5. $e^{3 + i}$
> Absolutne vrednosti so $0$; $e^{-1} \approx 0{,}37$; $1$; $\cosh 2 \approx 3{,}76$ in $e^3 \approx 20{,}1$. Pri $e^z$ odloča le realni del, kosinus pa v smeri imaginarne osi raste.

? Mehatronik umerja senzorje na tanki, na ploskvah izolirani homogeni plošči brez virov toplote v stacionarnem stanju. Kateri zapis temperature (v °C, koordinati brez enot) je lahko pravi?
- $T = 50 + 10\,e^{-2y}\sin x$
~ Drugi odvod po $y$ prinese faktor $4$, po $x$ pa $-1$. Vsota ni $0$, eksponenta se morata ujemati.
+ $T = 50 + 10\,e^{-y}\sin x$
- $T = 50 + 2x^2 + 2y^2$
~ Funkcija je gladka, a vsota drugih odvodov je $8$. To bi ustrezalo plošči s ponorom toplote.
> Stacionarna temperatura brez virov je harmonična. Tu je $T_{xx} = -10e^{-y}\sin x$ in $T_{yy} = 10e^{-y}\sin x$, vsota je $0$.

<<RACUN
enako: (x^2-y^2)^2+(2*x*y)^2 | (x^2+y^2)^2
vrednost: 2*15*0.02 | 0.6
vrednost: sqrt(0.6^2+0.3^2) | 0.67
odvod: 40+3*x^2-3*y^2+4*x*y | x | 6*x+4*y
odvod: 40+3*x^2-3*y^2+4*x*y | y | -6*y+4*x
odvod: 6*x*y+2*y^2-2*x^2 | x | 6*y-4*x
vrednost: sqrt(104) | 10.2
vrednost: 50*102 | 5100
odvod: e^(3*x)*sin(3*y)+3*x^2*y-y^3 | x | 3*e^(3*x)*sin(3*y)+6*x*y
odvod: e^(3*x)*cos(3*y)+x^3-3*x*y^2 | y | -3*e^(3*x)*sin(3*y)-6*x*y
resi: 6+2*b=0 | b | -3
vrednost: ln(8)-3*ln(2) | 0
vrednost: -1.5*1.2*10^2 | -180
vrednost: 1.5*5/6 | 1.25
vrednost: 1200/(3*pi) | 127.3
vrednost: cosh(2) | 3.76
>>

:::simboli
z | kompleksna spremenljivka | z = x + iy | | pri toku lega točke v ravnini
x | realni del števila $z$
y | imaginarni del števila $z$
i | imaginarna enota | i^2 = -1
e | osnova naravnega logaritma | | | $e \approx 2{,}718$
f | kompleksna funkcija | f = u + iv
u | realni del funkcije $f$
v | imaginarni del funkcije $f$ | | | harmonična konjugiranka $u$
u_x, u_y | parcialna odvoda realnega dela
v_x, v_y | parcialna odvoda imaginarnega dela | | | pri toku komponenti hitrosti
u_{xx}, u_{yy} | druga parcialna odvoda realnega dela
v_{yx}, v_{xy} | mešana odvoda imaginarnega dela
f' | kompleksni odvod | f' = u_x + i v_x
z_0 | točka, v kateri odvajamo
h | kompleksni prirastek | h = s + it
s | realni del prirastka
t | imaginarni del prirastka
\Delta f | prirastek funkcije
o | člen, zanemarljiv proti $\lvert h\rvert$
w | kompleksno število, druga spremenljivka | | | pri logaritmu iskana vrednost, v nalogi 3 $e^{i\beta}$
k | celo število (veja logaritma) | | | v primeru 1 konstanta curka, v nalogi 3 valovno število
F | kompleksni potencial | F = \varphi + i\psi | m^2/s
F' | kompleksna hitrost | F' = v_x - i\,v_y | m/s
\varphi | potencial hitrosti | | m^2/s
\varphi_x, \varphi_y | parcialna odvoda potenciala | | m/s
\psi | tokovna funkcija | | m^2/s | konstantna vzdolž tokovnic
\psi_x | parcialni odvod tokovne funkcije | | m/s
T | temperatura plošče | | {}^\circ C
T_x, T_y | parcialna odvoda temperature | | K/dm
S | harmonična konjugiranka temperature | | K | nivojnice so črte toplotnega toka
S_x, S_y | parcialna odvoda funkcije $S$ | | K/dm
q | gostota toplotnega toka | q = \lambda\,\lvert\nabla T\rvert | W/m^2
\lambda | toplotna prevodnost | | W/(m\,K) | v nalogi 3 valovna dolžina
a | parameter eksponenta v potencialu
b | parameter polinoma v potencialu
U | hitrost pritekajočega zraka | | m/s
R | polmer valja | | m
:::
