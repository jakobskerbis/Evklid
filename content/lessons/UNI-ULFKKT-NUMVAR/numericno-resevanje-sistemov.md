---
stanje: osnutek
avtor: AI
---

## Zakaj se tega učimo

Na odvodu lakirnice merilnik hlapov topil beleži dva signala. Prvi kanal zazna aceton in toluen enako močno, drugi je na toluen malenkost občutljivejši. Če sta koncentraciji $x$ (aceton) in $y$ (toluen) v gramih na kubični meter, velja

$$\begin{cases} x + y = s_1 \\ x + 1{,}01\,y = s_2 \end{cases}$$

V ponedeljek so odčitali $s_1 = 2{,}00$ in $s_2 = 2{,}01$, torej $x = 1$ in $y = 1$. Uro pozneje je bil prvi signal enak, drugi pa $2{,}02$. Izračun zdaj pravi $x = 0$ in $y = 2$: acetona ni več, toluena je dvakrat toliko. V lakirnici se ni spremenilo nič, signal se je premaknil za pol odstotka.

Merilnik ni pokvarjen in tudi v računu ni napake. S srednješolskim izločanjem neznank tega ne pojasniš, ker ti pove le rešitev, ne pa, koliko ji smeš zaupati. Pri modelih s tisoči neznank se pridruži še drugo vprašanje: kako do rešitve priti dovolj hitro. V tej lekciji sestavimo orodji za oboje, **LU razcep** in **iterativne metode**, ter **število občutljivosti**, ki razkrije skrivnost lakirnice.

## Razlaga

**1. Od bilance do matrike.** Tri proizvodne hale so povezane s prezračevalnimi kanali. V vsaki izhlapeva topilo. V ustaljenem stanju v halo vstopi toliko topila, kolikor ga z zrakom odteče. Pretoke merimo v tisoč kubičnih metrih na uro, koncentracije $c_1, c_2, c_3$ v miligramih na kubični meter, vire v gramih na uro. Bilance treh hal so:

$$\begin{cases} 4c_1 - c_2 = 160 \\ -2c_1 + 4{,}5c_2 - c_3 = 50 \\ -2c_2 + 4{,}5c_3 = 55 \end{cases}$$

Druga vrstica pove: iz hale 2 odteka $4{,}5$ enote zraka, iz hale 1 vanjo pritekata $2$ enoti, iz hale 3 pa $1$. Koeficiente zložimo v matriko $A$, vire v desno stran $b$ in sistem zapišemo kot $Ax = b$. Oznaka $a_{ij}$ pomeni koeficient v $i$-ti vrstici in $j$-tem stolpcu.

*Preizkus:* kaj pomeni $a_{13} = 0$? Iz hale 3 zrak ne teče neposredno v halo 1.

**2. Trikotni sistem je lahek.** Če so pod diagonalo same ničle, ima zadnja enačba eno samo neznanko. Izračunaš jo, vstaviš v predzadnjo in tako naprej proti vrhu. To je **obratno vstavljanje**. Pri spodnje trikotni matriki začneš zgoraj in postopku rečemo **direktno vstavljanje**. Za $n$ neznank potrebuješ približno $n^2$ računskih operacij, kar je za računalnik malenkost.

*Preizkus:* katero neznanko najprej dobiš iz zgornje trikotnega sistema? Zadnjo.

**3. Do trikotnika z eliminacijo.** Pri halah od druge vrstice odštejemo $\ell_{21} = \frac{-2}{4} = -0{,}5$-kratnik prve. Nova druga vrstica je $(0;\ 4;\ -1)$. Nato od tretje odštejemo $\ell_{32} = \frac{-2}{4} = -0{,}5$-kratnik nove druge in dobimo $(0;\ 0;\ 4)$. Število, s katerim delimo (tu obakrat $4$), je **pivot**. Ostane zgornje trikotna matrika

$$U = \begin{pmatrix} 4 & -1 & 0 \\ 0 & 4 & -1 \\ 0 & 0 & 4 \end{pmatrix}$$

Množitelje običajno pozabimo. Tokrat jih shranimo na mesta, kjer so naredili ničle, na diagonalo pa zapišemo enice:

$$L = \begin{pmatrix} 1 & 0 & 0 \\ -0{,}5 & 1 & 0 \\ 0 & -0{,}5 & 1 \end{pmatrix}$$

Zmnoži $L$ in $U$: dobiš natanko prvotno matriko $A$. Množenje z $L$ namreč prišteje nazaj vse, kar je eliminacija odštela.

*Preizkus:* kako iz zmnožka dobiš $a_{22}$? Kot $-0{,}5 \cdot (-1) + 1 \cdot 4 = 4{,}5$.

**4. LU razcep.**

**Definicija.** LU razcep kvadratne matrike $A$ je zapis $A = LU$, kjer je $L$ spodnje trikotna z enicami na diagonali, $U$ pa zgornje trikotna matrika.

Sistem $Ax = b$ postane $L(Ux) = b$. Rešimo ga v dveh lahkih korakih:

$$Ly = b, \qquad Ux = y$$

Za hale: $y_1 = 160$, $y_2 = 50 + 0{,}5 \cdot 160 = 130$, $y_3 = 55 + 0{,}5 \cdot 130 = 120$. Od spodaj navzgor sledi $c_3 = \frac{120}{4} = 30$, $c_2 = \frac{130 + 30}{4} = 40$ in $c_1 = \frac{160 + 40}{4} = 50$ miligramov na kubični meter.

Kaj smo pridobili v primerjavi z navadno eliminacijo? Razcep stane približno $\frac{2}{3}n^3$ operacij, vsaka desna stran potem le še približno $2n^2$. Pri tisoč neznankah je to okoli $670$ milijonov proti $2$ milijonoma.

*Preizkus:* v hali 2 zamenjajo lepilo in vir se poveča. Kaj moraš izračunati znova? Samo $y$ in $x$; matriki $L$ in $U$ ostaneta.

**5. Kdaj razcep obstaja.** Naj bo $D_k$ determinanta zgornjega levega bloka velikosti $k \times k$ (vodilna glavna poddeterminanta).

**Izrek.** Naj bo $A$ obrnljiva matrika velikosti $n \times n$. LU razcep z enicami na diagonali $L$ obstaja natanko tedaj, ko je $D_k \ne 0$ za vse $k = 1, \dots, n$. Tedaj je en sam.

**Dokaz.** *Pogoj je potreben.* Če je $A = LU$, enaka zveza velja za zgornje leve bloke. Determinanta trikotne matrike je zmnožek diagonale, zato je $D_k = u_{11}u_{22}\cdots u_{kk}$. Ker je $A$ obrnljiva, noben $u_{ii}$ ni $0$ in tudi $D_k \ne 0$.

*Pogoj zadošča.* Prvi pivot je $D_1 = a_{11} \ne 0$. Denimo, da je uspelo prvih $k - 1$ korakov eliminacije. Prištevanje večkratnikov zgornjih vrstic determinant $D_k$ ne spremeni, zato je $k$-ti pivot enak

$$u_{kk} = \frac{D_k}{D_{k-1}}$$

To ni nič in eliminacija se nadaljuje do konca. Množitelji sestavijo $L$.

*Enoličnost.* Iz $L_1U_1 = L_2U_2$ sledi $L_2^{-1}L_1 = U_2U_1^{-1}$. Leva stran je spodnje trikotna z enicami na diagonali, desna zgornje trikotna. Obe sta zato enaki identiteti in razcepa se ujemata. $\blacksquare$

*Preizkus:* ali ima $\begin{pmatrix} 0 & 1 \\ 1 & 1 \end{pmatrix}$ LU razcep? Ne, ker je $D_1 = 0$, čeprav je matrika obrnljiva.

**6. Pivotiranje.** Ničelni pivot ustavi račun, zelo majhen pa ga tiho pokvari. Vzemimo sistem $0{,}0001x + y = 1$ in $x + y = 2$ ter računajmo na tri veljavna mesta. Množitelj je $10\,000$. V drugi vrstici ostane $-9999y = -9998$, zaokroženo $-10\,000y = -10\,000$, zato $y = 1$. Iz prve vrstice potem sledi $x = 0$. Prava rešitev je blizu $x = 1$, $y = 1$!

Kriv je velik množitelj: ko prvo vrstico pomnožimo z $10\,000$, se podatki druge vrstice pri zaokroževanju izgubijo. Zato pred vsakim korakom v stolpcu poiščemo po absolutni vrednosti največji element in njegovo vrstico zamenjamo na vrh. To je **delno pivotiranje**; vsi množitelji so tedaj po absolutni vrednosti največ $1$. Zamenjave zapiše permutacijska matrika $P$, to je identiteta s premešanimi vrsticami:

$$PA = LU$$

**Izrek.** Za vsako obrnljivo matriko $A$ obstaja permutacijska matrika $P$, da ima $PA$ LU razcep. Razlog: če bi bili na nekem koraku v stolpcu od pivotnega mesta navzdol same ničle, bi bila determinanta $0$ in $A$ ne bi bila obrnljiva.

:::premisli
V zgornjem sistemu zamenjaj vrstici in znova računaj na tri veljavna mesta. Zakaj se zdaj podatki ne izgubijo?
---
Množitelj je $0{,}0001$. Od druge vrstice odštejemo zelo majhen večkratnik prve: $0{,}9999y = 0{,}9998$, zaokroženo $y = 1$, nato $x = 2 - 1 = 1$. Majhen množitelj podatke komaj popravi, velik jih prekrije.
:::

**7. Koliko smeš zaupati rešitvi.** Velikost vektorja merimo z največjo absolutno vrednostjo komponente, $\lVert x\rVert = \max_i |x_i|$. Pripadajoča norma matrike je največja vsota absolutnih vrednosti v vrstici:

$$\lVert A\rVert = \max_i \sum_{j=1}^{n} |a_{ij}|$$

Zanju velja $\lVert Ax\rVert \le \lVert A\rVert\,\lVert x\rVert$.

**Definicija.** **Število občutljivosti** obrnljive matrike je

$$\kappa(A) = \lVert A\rVert\,\lVert A^{-1}\rVert$$

**Izrek.** Naj bo $A$ obrnljiva, $Ax = b$, $b \ne 0$ in $A(x + \delta x) = b + \delta b$. Tedaj je

$$\frac{\lVert\delta x\rVert}{\lVert x\rVert} \le \kappa(A)\,\frac{\lVert\delta b\rVert}{\lVert b\rVert}$$

**Dokaz.** Enačbi odštejemo: $A\,\delta x = \delta b$, torej $\delta x = A^{-1}\delta b$ in $\lVert\delta x\rVert \le \lVert A^{-1}\rVert\,\lVert\delta b\rVert$. Iz $b = Ax$ sledi $\lVert b\rVert \le \lVert A\rVert\,\lVert x\rVert$, kar da $\frac{1}{\lVert x\rVert} \le \frac{\lVert A\rVert}{\lVert b\rVert}$. Neenakosti zmnožimo. $\blacksquare$

Vrnimo se v lakirnico. Velja

$$A^{-1} = \begin{pmatrix} 101 & -100 \\ -100 & 100 \end{pmatrix}$$

zato je $\kappa(A) = 2{,}01 \cdot 201 = 404{,}01$. Relativna sprememba signala je $\frac{0{,}01}{2{,}01} \approx 0{,}005$, meja za spremembo rezultata pa približno $404 \cdot 0{,}005 \approx 2$, torej $200\,\%$. Dejanska sprememba je bila $100\,\%$. Premici, ki ju sistem predstavlja, sta skoraj vzporedni in presečišče zdrsne daleč, čim eno malo premakneš. Takemu sistemu rečemo **slabo pogojen**.

:::risba graf
opis: Dve skoraj vzporedni premici signalov: x + y = 2 in x + 1,01y = b. V aplikaciji drsnik spreminja signal b od 2 do 2,02; izbrano je b = {b}, presečišče je pri x = {2-100*(b-2)} in y = {100*(b-2)}.
x: -0,5 .. 2,5 | 0,5 | x
y: -0,5 .. 2,5 | 0,5 | y
drsnik: b | 2 .. 2,02 | 0,001 | 2,01 | drugi signal merilnika
f: 2-x | modra
f: (b-x)/1,01 | oranžna črtkano
točka: 2-100*(b-2); 100*(b-2) | presečišče | desno | polno
podnapis: Drugi signal je {b:.3}, presečišče ({2-100*(b-2):.1}; {100*(b-2):.1})
:::

V aplikaciji premakni drsnik za en sam korak, torej za tisočinko. Premici na pogled ostaneta na mestu, presečišče pa se premakne za desetino.

*Preizkus:* bi natančnejši računalnik pomagal? Ne, napaka prihaja iz meritve. Pomaga drugi kanal, ki topili bolje loči.

**8. Iterativne metode.** V velikih modelih ima vsaka enačba le nekaj neničelnih koeficientov; taki matriki rečemo **redka**. LU razcep ničle zapolni s števili in pomnilnika zmanjka. Druga pot je izboljševanje približka, podobno kot pri Newtonovi metodi. Iz $i$-te enačbe izrazimo $i$-to neznanko in na desno vstavimo stari približek. To je **Jacobijeva metoda**:

$$x_i^{(k+1)} = \frac{1}{a_{ii}}\Bigl(b_i - \sum_{j \ne i} a_{ij}x_j^{(k)}\Bigr)$$

**Gauss-Seidlova metoda** uporabi isti predpis, le da novo vrednost vstavi takoj, ko jo ima. Za hale iz začetka $(0;\ 0;\ 0)$ dobimo:

| korak | Jacobi | Gauss-Seidel |
|---|---|---|
| 1 | $40{,}0;\ 11{,}1;\ 12{,}2$ | $40{,}0;\ 28{,}9;\ 25{,}1$ |
| 3 | $47{,}9;\ 33{,}9;\ 26{,}3$ | $49{,}4;\ 39{,}5;\ 29{,}8$ |
| 6 | $49{,}7;\ 39{,}6;\ 29{,}4$ | $50{,}0;\ 40{,}0;\ 30{,}0$ |

*Preizkus:* koliko je $c_2$ v prvem Gauss-Seidlovem koraku? $\frac{50 + 2 \cdot 40 + 0}{4{,}5} \approx 28{,}9$, ker že upoštevamo $c_1 = 40$.

**9. Kdaj približki konvergirajo.** Matrika je **strogo diagonalno dominantna**, če je v vsaki vrstici absolutna vrednost diagonalnega elementa večja od vsote absolutnih vrednosti preostalih.

**Izrek.** Če je $A$ strogo diagonalno dominantna, ima sistem $Ax = b$ natanko eno rešitev, Jacobijeva in Gauss-Seidlova metoda pa konvergirata k njej iz vsakega začetnega približka. Za napako $e_k = \lVert x^{(k)} - x\rVert$ velja $e_{k+1} \le q\,e_k$, kjer je

$$q = \max_i \frac{1}{|a_{ii}|}\sum_{j \ne i}|a_{ij}| < 1$$

**Dokaz za Jacobijevo metodo.** Če je $Az = 0$ in je $|z_i|$ največja komponenta, iz $i$-te enačbe sledi $|z_i| \le q\,|z_i|$, torej $z = 0$. Sistem ima zato natanko eno rešitev $x$. Zanjo velja isti predpis z $x$ na obeh straneh. Predpisa odštejemo:

$$x_i^{(k+1)} - x_i = -\frac{1}{a_{ii}}\sum_{j \ne i}a_{ij}\bigl(x_j^{(k)} - x_j\bigr)$$

Vsaka razlika v vsoti je po absolutni vrednosti največ $e_k$, zato je leva stran največ $q\,e_k$. Sledi $e_k \le q^k e_0$, kar gre proti $0$. $\blacksquare$

Prave rešitve med računanjem ne poznamo, poznamo pa razliko zaporednih približkov $d = \lVert x^{(k+1)} - x^{(k)}\rVert$. Ker je $e_k \le e_{k+1} + d$, iz $e_{k+1} \le q\,e_k$ dobimo uporabno oceno

$$e_{k+1} \le \frac{q}{1-q}\,d$$

:::premisli
Hale imajo razmerja $\frac{1}{4}$, $\frac{3}{4{,}5}$ in $\frac{2}{4{,}5}$. Koliko je $q$? Če se zadnja približka razlikujeta za $0{,}01$, ali je napaka gotovo pod $0{,}01$?
---
Največje razmerje je $q = \frac{3}{4{,}5} = \frac{2}{3}$. Ocena da $\frac{q}{1-q} \cdot 0{,}01 = 2 \cdot 0{,}01 = 0{,}02$, zato napaka pod $0{,}01$ ni zagotovljena. Majhna sprememba med korakoma lahko pomeni tudi počasno približevanje.
:::

## Rešeni primeri

### Primer 1: dve šarži iz enega razcepa

Livarna aluminiju dodaja predzlitini, to je zlitini z veliko vsebnostjo dodatka. Kilogram predzlitine A vsebuje $20\,\mathrm{g}$ magnezija in $40\,\mathrm{g}$ bakra, kilogram predzlitine B $30\,\mathrm{g}$ magnezija in $110\,\mathrm{g}$ bakra. Prva šarža potrebuje $130\,\mathrm{g}$ magnezija in $410\,\mathrm{g}$ bakra, druga $120\,\mathrm{g}$ in $340\,\mathrm{g}$. Koliko kilogramov vsake predzlitine gre v posamezno šaržo?

**Podatki:** v enotah po $10\,\mathrm{g}$: $A = \begin{pmatrix} 2 & 3 \\ 4 & 11 \end{pmatrix}$, prva desna stran $(13;\ 41)$, druga $(12;\ 34)$
**Iščemo:** masi $x_1$ (A) in $x_2$ (B) v kilogramih za obe šarži

:::formula
$A = LU$, nato $Ly = b$ in $Ux = y$
:::

**Rešitev:**

1. Množitelj $\ell_{21} = \frac{4}{2} = 2$, novi element $u_{22} = 11 - 2 \cdot 3 = 5$. Zato je $L = \begin{pmatrix} 1 & 0 \\ 2 & 1 \end{pmatrix}$ in $U = \begin{pmatrix} 2 & 3 \\ 0 & 5 \end{pmatrix}$.
2. Prva šarža, navzdol: $y_1 = 13$, $y_2 = 41 - 2 \cdot 13 = 15$. Navzgor: $x_2 = \frac{15}{5} = 3$, $x_1 = \frac{13 - 3 \cdot 3}{2} = 2$.
3. Druga šarža uporabi isti matriki, ker se sestava predzlitin ni spremenila: $y_1 = 12$, $y_2 = 34 - 2 \cdot 12 = 10$, $x_2 = \frac{10}{5} = 2$, $x_1 = \frac{12 - 3 \cdot 2}{2} = 3$.
4. Preizkus prve šarže za baker: $4 \cdot 2 + 11 \cdot 3 = 41$.
5. Odgovor: prva šarža potrebuje $2\,\mathrm{kg}$ predzlitine A in $3\,\mathrm{kg}$ B, druga $3\,\mathrm{kg}$ A in $2\,\mathrm{kg}$ B.

### Primer 2: temperatura v nosilni plošči

Tanko jekleno ploščo modeliramo z mrežo točk. V ustaljenem stanju je temperatura notranje točke povprečje temperatur štirih sosednjih. Točka 1 ima robne sosede $100$, $50$ in $50\,\mathrm{°C}$, točka 2 pa $50$, $50$ in $0\,\mathrm{°C}$; četrti sosed vsake je druga notranja točka. Iz začetka $(0;\ 0)$ naredi tri korake Jacobijeve in dva koraka Gauss-Seidlove metode. Oceni napako tretjega Jacobijevega približka.

**Podatki:** $4T_1 - T_2 = 200$, $-T_1 + 4T_2 = 100$, začetek $T_1 = T_2 = 0$ (v $\mathrm{°C}$)
**Iščemo:** približke in oceno napake $e_3$

:::formula
$T_1 = \frac{200 + T_2}{4}$, $T_2 = \frac{100 + T_1}{4}$, ocena $e_{k+1} \le \frac{q}{1-q}\,d$
:::

**Rešitev:**

1. Konvergenca je zagotovljena, ker je $4 > 1$ v obeh vrsticah; $q = \frac{1}{4}$.
2. Jacobi, prvi korak: $T_1 = \frac{200}{4} = 50$, $T_2 = \frac{100}{4} = 25$.
3. Drugi korak iz para $(50;\ 25)$: $T_1 = \frac{225}{4} = 56{,}25$, $T_2 = \frac{150}{4} = 37{,}5$.
4. Tretji korak: $T_1 = \frac{237{,}5}{4} = 59{,}375$, $T_2 = \frac{156{,}25}{4} = 39{,}0625$.
5. Zadnji spremembi sta $3{,}125$ in $1{,}5625$, zato je $d = 3{,}125$. Ker je $\frac{q}{1-q} = \frac{1}{3}$, je $e_3 \le \frac{3{,}125}{3} \approx 1{,}04$.
6. Gauss-Seidel: $T_1 = 50$, $T_2 = \frac{100 + 50}{4} = 37{,}5$, nato $T_1 = \frac{237{,}5}{4} = 59{,}375$, $T_2 = \frac{159{,}375}{4} \approx 39{,}84$.
7. Prava rešitev je $T_1 = 60$, $T_2 = 40$. Napaka Jacobijevega približka je $40 - 39{,}0625 = 0{,}9375$, kar je res pod oceno.
8. Odgovor: po treh Jacobijevih korakih dobimo približno $59{,}4\,\mathrm{°C}$ in $39{,}1\,\mathrm{°C}$ z napako največ $1{,}04\,\mathrm{°C}$; Gauss-Seidel je že po dveh korakih natančnejši.

### Primer 3: vezje z dvema viroma (izpitna raven)

V enosmernem vezju tok $I_1$ teče skozi upornik $4\,\Omega$ in se v vozlišču razdeli na $I_2$ skozi upornik $2\,\Omega$ in $I_3$ skozi upornik $4\,\Omega$. Kirchhoffova zakona (vsota tokov v vozlišču, vsota napetosti v zanki) dasta sistem spodaj. (a) Poišči razcep $PA = LU$ z delnim pivotiranjem. (b) Izračunaj tokove. (c) Drugi vir izklopimo, zato je tretja desna stran $0$. Izračunaj nove tokove brez ponovnega razcepa. (d) Izračunaj $\det A$ in povej, ali bi razcep obstajal tudi brez zamenjav.

$$\begin{cases} I_1 - I_2 - I_3 = 0 \\ 4I_1 + 2I_2 = 24 \\ -2I_2 + 4I_3 = 8 \end{cases}$$

**Podatki:** $A = \begin{pmatrix} 1 & -1 & -1 \\ 4 & 2 & 0 \\ 0 & -2 & 4 \end{pmatrix}$, $b = (0;\ 24;\ 8)$, nato $b' = (0;\ 24;\ 0)$; tokovi v amperih, napetosti v voltih
**Iščemo:** $P$, $L$, $U$, tokove v obeh primerih in $\det A$

:::formula
$PA = LU$, $Ly = Pb$, $Ux = y$; $\det A = (-1)^s\,u_{11}u_{22}u_{33}$, kjer je $s$ število zamenjav
:::

**Rešitev:**

1. V prvem stolpcu je največji element $4$, zato zamenjamo prvi dve vrstici. Množitelj za vrstico $(1;\ -1;\ -1)$ je $\frac{1}{4}$, ostane $(0;\ -1{,}5;\ -1)$. Vrstica $(0;\ -2;\ 4)$ ima množitelj $0$.
2. V drugem stolpcu primerjamo $1{,}5$ in $2$. Večji je $2$, zato zamenjamo drugo in tretjo vrstico, **skupaj z že shranjenima množiteljema**. Novi množitelj je $\frac{-1{,}5}{-2} = 0{,}75$, zadnji pivot pa $-1 - 0{,}75 \cdot 4 = -4$.
3. Vrstni red vrstic je zdaj 2, 3, 1. Dobimo

$$L = \begin{pmatrix} 1 & 0 & 0 \\ 0 & 1 & 0 \\ 0{,}25 & 0{,}75 & 1 \end{pmatrix}, \qquad U = \begin{pmatrix} 4 & 2 & 0 \\ 0 & -2 & 4 \\ 0 & 0 & -4 \end{pmatrix}$$

4. (b) Desno stran premešamo enako: $Pb = (24;\ 8;\ 0)$. Navzdol: $y_1 = 24$, $y_2 = 8$, $y_3 = 0 - 0{,}25 \cdot 24 - 0{,}75 \cdot 8 = -12$.
5. Navzgor: $I_3 = \frac{-12}{-4} = 3$, $I_2 = \frac{8 - 4 \cdot 3}{-2} = 2$, $I_1 = \frac{24 - 2 \cdot 2}{4} = 5$. Preizkus v vozlišču: $5 - 2 - 3 = 0$.
6. (c) $Pb' = (24;\ 0;\ 0)$, zato $y_3 = -0{,}25 \cdot 24 = -6$. Sledi $I_3 = \frac{-6}{-4} = 1{,}5$, $I_2 = \frac{0 - 4 \cdot 1{,}5}{-2} = 3$, $I_1 = \frac{24 - 2 \cdot 3}{4} = 4{,}5$.
7. (d) Zamenjavi sta dve, zato je $\det A = 4 \cdot (-2) \cdot (-4) = 32$. Vodilne poddeterminante prvotne matrike so $D_1 = 1$, $D_2 = 1 \cdot 2 - (-1) \cdot 4 = 6$ in $D_3 = 32$. Nobena ni $0$, zato razcep obstaja tudi brez zamenjav; pivotiranje je tu zaradi natančnosti.
8. Odgovor: z obema viroma so tokovi $5$, $2$ in $3\,\mathrm{A}$, brez drugega vira $4{,}5$; $3$ in $1{,}5\,\mathrm{A}$.

### Primer 4: zdaj ti

Finančni analitik želi z dvema naložbama posnemati izplačilo tretje. V ugodnem scenariju enota prve naložbe izplača $2$, enota druge $1$ evro, v neugodnem pa $2$ in $1{,}1$ evra. Ciljni izplačili pozna z relativno napako največ $0{,}1\,\%$. Kolikšna je lahko relativna napaka izračunanih količin?

**Podatki:** $A = \begin{pmatrix} 2 & 1 \\ 2 & 1{,}1 \end{pmatrix}$, $\frac{\lVert\delta b\rVert}{\lVert b\rVert} \le 0{,}001$
**Iščemo:** zgornjo mejo za $\frac{\lVert\delta x\rVert}{\lVert x\rVert}$

:::formula
$\kappa(A) = \lVert A\rVert\,\lVert A^{-1}\rVert$, relativna napaka rešitve je največ $\kappa(A)$-kratnik relativne napake podatkov
:::

**Rešitev:**

1. $\det A = 2 \cdot 1{,}1 - 1 \cdot 2 = 0{,}2$, zato je $A^{-1} = \begin{pmatrix} 5{,}5 & -5 \\ -10 & 10 \end{pmatrix}$.
2. Vsoti absolutnih vrednosti v vrsticah $A$ sta $3$ in $3{,}1$. Zadnja dva koraka naredi sam.

:::premisli
Izračunaj $\lVert A^{-1}\rVert$ in $\kappa(A)$ ter napiši odgovor analitiku.
---
$\lVert A^{-1}\rVert = 10 + 10 = 20$, zato je $\kappa(A) = 3{,}1 \cdot 20 = 62$. Napaka je največ $62 \cdot 0{,}1\,\% = 6{,}2\,\%$. Izplačili naložb sta si preveč podobni, zato se drobna napaka cilja močno ojača.
:::

## Pogoste napake

- **»Matriko obrnem in pomnožim z desno stranjo.«** Na papirju je $x = A^{-1}b$ pravilno. Numerično pa izračun celotnega inverza stane približno trikrat več kot razcep in navadno prinese več zaokrožitvenih napak. Razcepi in dvakrat vstavi.
- **Zamenjava vrstic brez desne strani.** Po pivotiranju kdo reši $Ly = b$ namesto $Ly = Pb$ in dobi rešitev drugega sistema. Vsaka zamenjava velja za vrstico v $A$, shranjene množitelje in $b$.
- **Predznak množitelja v $L$.** Kdor vrstico »prišteje s $-2$«, v $L$ zapiše $-2$. V $L$ gre število, s katerim si **odštel** večkratnik, torej $2$. Preizkus: zmnožek $LU$ mora vrniti $A$.
- **»Majhen ostanek pomeni majhno napako.«** Približek $(0;\ 2)$ v ponedeljkovem sistemu lakirnice zgreši desno stran le za $0{,}01$, prava rešitev pa je $(1;\ 1)$. Med ostankom in napako stoji $\kappa(A)$.
- **»Brez diagonalne dominantnosti metoda divergira.«** Pogoj je zadosten, ne potreben. Če ni izpolnjen, konvergence le ne moreš obljubiti s tem izrekom. Včasih zadošča že zamenjava vrstnega reda enačb.

## Povzetek

- **LU razcep** je zapis $A = LU$: $L$ hrani množitelje eliminacije in ima na diagonali enice, $U$ je zgornje trikotna.
- Sistem rešimo z dvema vstavljanjema:

$$Ly = b, \qquad Ux = y$$

- Razcep stane približno $\frac{2}{3}n^3$ operacij, vsaka nova desna stran približno $2n^2$.
- Za obrnljivo $A$ razcep brez zamenjav obstaja natanko tedaj, ko so vse vodilne poddeterminante $D_k \ne 0$.
- **Delno pivotiranje** postavi na vrh največji element stolpca in da $PA = LU$; vedno uspe za obrnljivo matriko.
- **Število občutljivosti** $\kappa(A) = \lVert A\rVert\,\lVert A^{-1}\rVert$ pove, kolikokrat se lahko ojača relativna napaka podatkov.
- **Jacobijeva** metoda vstavlja stare vrednosti, **Gauss-Seidlova** sproti nove.
- Pri strogo diagonalno dominantni matriki obe konvergirata iz vsakega začetka; napaka se vsak korak pomnoži z največ $q < 1$.

## Za izpit

Znati moraš povedati:

- definicijo LU razcepa in reševanje sistema z njim, skupaj s številom operacij;
- izrek o obstoju in enoličnosti LU razcepa za obrnljive matrike z dokazom;
- zakaj in kako delno pivotiramo ter kaj pomeni $PA = LU$;
- definicijo števila občutljivosti in dokaz ocene $\frac{\lVert\delta x\rVert}{\lVert x\rVert} \le \kappa(A)\frac{\lVert\delta b\rVert}{\lVert b\rVert}$;
- predpisa Jacobijeve in Gauss-Seidlove metode;
- izrek o konvergenci pri strogi diagonalni dominantnosti z dokazom za Jacobijevo metodo in oceno napake z $\frac{q}{1-q}$.

### Naloga 1

Trije deli stroja ležijo v vrsti. Sosednja dela povezuje vzmet s togostjo $1\,\mathrm{kN/mm}$, na ogrodje pa so pritrjeni z vzmetmi $3$, $2$ in $3\,\mathrm{kN/mm}$. Nanje delujejo sile $2$, $4$ in $10\,\mathrm{kN}$ v isti smeri. Odmiki $x_1, x_2, x_3$ v milimetrih ustrezajo sistemu z matriko $A = \begin{pmatrix} 4 & -1 & 0 \\ -1 & 4 & -1 \\ 0 & -1 & 4 \end{pmatrix}$ in desno stranjo $b = (2;\ 4;\ 10)$. (a) Poišči LU razcep in odmike. (b) Naredi dva koraka Gauss-Seidlove metode iz $(0;\ 0;\ 0)$. (c) Utemelji, da Jacobijeva metoda konvergira. Izpelji oceno $e_k \le \frac{q^k}{1-q}\lVert x^{(1)} - x^{(0)}\rVert$ in z njo določi število korakov, ki iz ničelnega začetka zagotovi napako pod $10^{-3}\,\mathrm{mm}$.

**Rešitev:**

1. (a) $\ell_{21} = -\frac{1}{4}$ in $u_{22} = 4 - \frac{1}{4} = \frac{15}{4}$. Nato $\ell_{32} = \frac{-1}{15/4} = -\frac{4}{15}$ in $u_{33} = 4 - \frac{4}{15} = \frac{56}{15}$.
2. Element $\ell_{31}$ je $0$, nad diagonalo $U$ pa ostaneta $-1$ in $-1$.
3. Navzdol: $y_1 = 2$, $y_2 = 4 + \frac{1}{4} \cdot 2 = 4{,}5$, $y_3 = 10 + \frac{4}{15} \cdot 4{,}5 = 11{,}2$.
4. Navzgor: $x_3 = 11{,}2 \cdot \frac{15}{56} = 3$, $x_2 = (4{,}5 + 3) \cdot \frac{4}{15} = 2$, $x_1 = \frac{2 + 2}{4} = 1$.
5. (b) Prvi korak: $x_1 = \frac{2}{4} = 0{,}5$, $x_2 = \frac{4 + 0{,}5 + 0}{4} = 1{,}125$, $x_3 = \frac{10 + 1{,}125}{4} = 2{,}78125$.
6. Drugi korak: $x_1 = \frac{2 + 1{,}125}{4} = 0{,}78125$, $x_2 = \frac{4 + 0{,}78125 + 2{,}78125}{4} = 1{,}890625$, $x_3 = \frac{10 + 1{,}890625}{4} \approx 2{,}9727$.
7. (c) Velja $4 > 1$, $4 > 2$ in $4 > 1$, zato je matrika strogo diagonalno dominantna in metoda konvergira. Največje razmerje je $q = \frac{2}{4} = 0{,}5$.
8. Izpeljava: $e_0 \le \lVert x^{(0)} - x^{(1)}\rVert + e_1 \le \lVert x^{(1)} - x^{(0)}\rVert + q\,e_0$, zato $e_0 \le \frac{1}{1-q}\lVert x^{(1)} - x^{(0)}\rVert$. Upoštevamo še $e_k \le q^k e_0$.
9. Prvi Jacobijev približek je $(0{,}5;\ 1;\ 2{,}5)$, zato je norma razlike $2{,}5$. Zahtevamo $5 \cdot 0{,}5^k < 10^{-3}$, torej $2^k > 5000$. Ker je $2^{12} = 4096$ in $2^{13} = 8192$, zadošča $k = 13$.
10. Odgovor: odmiki so $1$, $2$ in $3\,\mathrm{mm}$; po dveh Gauss-Seidlovih korakih je največja napaka približno $0{,}22\,\mathrm{mm}$, Jacobijeva metoda pa zahtevano natančnost zagotovo doseže v $13$ korakih.

### Naloga 2

Programer v knjižnico za linearno algebro doda funkcijo, ki brez zamenjav vrstic izračuna LU razcep. (a) Natančno navedi in dokaži izrek o obstoju in enoličnosti razcepa, ki ga mora zapisati v dokumentacijo. (b) Uporabnik pošlje matriko $\begin{pmatrix} 0 & 1 \\ 1 & 1 \end{pmatrix}$. Utemelji, ali je napaka v matriki ali v postopku, in predlagaj popravek.

**Rešitev:**

1. (a) Izrek: obrnljiva matrika $A$ velikosti $n \times n$ ima razcep $A = LU$ z enicami na diagonali $L$ natanko tedaj, ko je $D_k \ne 0$ za vse $k = 1, \dots, n$. Razcep je tedaj en sam.
2. Potrebnost: za zgornje leve bloke velja $A_k = L_kU_k$ in $\det L_k = 1$, zato je $D_k = u_{11}\cdots u_{kk}$. Ker je $\det A = u_{11}\cdots u_{nn} \ne 0$, je tudi vsak $D_k \ne 0$.
3. Zadostnost z indukcijo: $a_{11} = D_1 \ne 0$, zato je prvi korak mogoč. Po $k - 1$ korakih se $D_k$ ni spremenil in je enak $u_{11}\cdots u_{k-1,k-1}$, pomnoženo s $k$-tim pivotom. Pivot je zato $\frac{D_k}{D_{k-1}} \ne 0$ in korak je mogoč.
4. Enoličnost: iz $L_1U_1 = L_2U_2$ dobimo $L_2^{-1}L_1 = U_2U_1^{-1}$. Matrika, ki je hkrati spodnje trikotna z enicami in zgornje trikotna, je identiteta. Zato $L_1 = L_2$ in $U_1 = U_2$.
5. (b) Determinanta matrike je $0 \cdot 1 - 1 \cdot 1 = -1 \ne 0$, zato je obrnljiva in vsak sistem z njo ima natanko eno rešitev. Ker je $D_1 = 0$, razcep brez zamenjav po izreku ne obstaja.
6. Po zamenjavi vrstic nastane $PA = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$, kar je že zgornje trikotno; $L$ je identiteta.
7. Odgovor: matrika je v redu, postopek pa premalo splošen. Funkcija naj uporablja delno pivotiranje in vrne še $P$.

### Naloga 3

(a) Definiraj število občutljivosti in dokaži oceno za vpliv napake desne strani. (b) Laboratorij za varstvo pri delu trdi: »Naš izračun koncentracij $(0;\ 2)$ je dober, saj enačbi $x + y = 2$ in $x + 1{,}01y = 2{,}01$ zgreši za največ $0{,}01$.« Presodi trditev z računom. (c) Fizik ima dva popolnoma neodvisna senzorja z matriko $B = \begin{pmatrix} 0{,}01 & 0 \\ 0 & 0{,}01 \end{pmatrix}$ in pravi: »Determinanta je skoraj nič, zato je sistem slabo pogojen.« Ima prav?

**Rešitev:**

1. (a) $\kappa(A) = \lVert A\rVert\,\lVert A^{-1}\rVert$ za obrnljivo $A$. Naj bo $Ax = b \ne 0$ in $A(x + \delta x) = b + \delta b$.
2. Odštejemo: $\delta x = A^{-1}\delta b$, torej $\lVert\delta x\rVert \le \lVert A^{-1}\rVert\,\lVert\delta b\rVert$. Iz $\lVert b\rVert \le \lVert A\rVert\,\lVert x\rVert$ sledi $\frac{1}{\lVert x\rVert} \le \frac{\lVert A\rVert}{\lVert b\rVert}$. Zmnožek da $\frac{\lVert\delta x\rVert}{\lVert x\rVert} \le \kappa(A)\frac{\lVert\delta b\rVert}{\lVert b\rVert}$.
3. (b) Ostanek je $r = b - A\hat{x} = (2 - 2;\ 2{,}01 - 2{,}02) = (0;\ -0{,}01)$, torej je res majhen. Prava rešitev pa je $(1;\ 1)$, zato je relativna napaka izračuna $\frac{1}{1} = 1$, to je $100\,\%$.
4. Razlog je $\kappa(A) = 404{,}01$. Ostanek je sprememba desne strani, zato ocena dovoljuje relativno napako do $404{,}01 \cdot \frac{0{,}01}{2{,}01} = 2{,}01$.
5. (c) $\lVert B\rVert = 0{,}01$ in $\lVert B^{-1}\rVert = 100$, zato je $\kappa(B) = 0{,}01 \cdot 100 = 1$. To je najmanjša mogoča vrednost, saj je $1 = \lVert BB^{-1}\rVert \le \kappa(B)$.
6. Odgovor: laboratorij se moti, ker majhen ostanek pri velikem $\kappa$ ne pove veliko. Moti se tudi fizik: determinanta $0{,}0001$ je posledica merskih enot, sistem pa je odlično pogojen.

## Drugače: Na sliki

Sistem iz Primera 2 sta dve premici, rešitev je njuno presečišče. Gauss-Seidlova metoda se med njima giblje kot po stopnicah: vodoravno do prve premice (popravi $T_1$), nato navpično do druge (popravi $T_2$).

:::risba graf
opis: Premici 4T₁ − T₂ = 200 in −T₁ + 4T₂ = 100 se sekata v točki (60; 40). Stopnice Gauss-Seidlove metode gredo iz (0; 0) v (50; 0), (50; 37,5), (59,375; 37,5) in (59,375; 39,84).
x: 0 .. 80 | 10 | T₁ [°C]
y: -10 .. 60 | 10 | T₂ [°C]
f: 4*x-200 | modra | 47,5 .. 65
f: (100+x)/4 | zelena
črta: 0; 0 -> 50; 0 -> 50; 37,5 -> 59,375; 37,5 -> 59,375; 39,84375 | oranžna debelo
točka: 0; 0 | začetek | nad desno
točka: 60; 40 | rešitev | desno | polno
podnapis: Vsaka stopnica je popravek ene neznanke
:::

Stopnice so vse krajše, ker je prva premica strma, druga pa položna. To je diagonalna dominantnost v sliki. Če enačbi zamenjaš in iz položne premice računaš $T_1$, iz strme pa $T_2$, gredo stopnice navzven in približki pobegnejo.

Jacobijeva metoda v istem koraku popravi obe koordinati, a obakrat gleda staro točko, zato potrebuje približno dvakrat toliko korakov.

## Drugače: Uporaba v stroki

- **Elektrotehnika.** Program za simulacijo vezij v vsakem časovnem koraku reši sistem za napetosti v vozliščih. Vezava se med računom ne spremeni, zato se pri linearnem vezju s stalnim korakom splača shraniti $L$ in $U$.
- **Strojništvo.** Metoda končnih elementov razreže nosilec na majhne kose in sestavi togostno matriko. Ta je redka; pri milijonih neznank jo pogosto rešujejo iterativno.
- **Računalništvo.** Pomembnost spletne strani je odvisna od pomembnosti strani, ki nanjo kažejo. Tak sistem ima neznank toliko kot strani, zato ga rešujejo s ponavljanjem preprostega koraka.
- **Finance.** Pri izbiri naložb z zelo podobnim gibanjem je matrika slabo pogojena. Majhna sprememba ocenjenih donosov lahko predlagani portfelj obrne na glavo.

## Drugače: Bolj natančno

Matriko razstavimo na $A = M - N$, kjer je $M$ lahko obrnljiva. Iteracija $Mx^{(k+1)} = Nx^{(k)} + b$ ima za napako predpis

$$\varepsilon^{(k+1)} = G\,\varepsilon^{(k)}, \qquad G = M^{-1}N$$

Pri Jacobijevi metodi je $M$ diagonala matrike $A$, pri Gauss-Seidlovi njen spodnji trikotnik skupaj z diagonalo. Metoda konvergira iz vsakega začetka **natanko tedaj**, ko je spektralni radij $\rho(G)$, to je največja absolutna vrednost lastnih vrednosti, manjši od $1$. Norma je vedno vsaj $\rho(G)$, zato je pogoj $\lVert G\rVert = q < 1$ iz našega izreka samo zadosten.

Za hale je Jacobijev $\rho \approx 0{,}458$, precej manj od $q = \frac{2}{3}$. Ocena s $q$ je torej varna, a pesimistična. Pri tridiagonalnih matrikah, kakršna je naša, velja še, da je Gauss-Seidlov spektralni radij kvadrat Jacobijevega: $0{,}458^2 \approx 0{,}21$. Zato en Gauss-Seidlov korak opravi delo dveh Jacobijevih.

## Preveri se

? Slika kaže desetiški logaritem napake dveh iterativnih metod v odvisnosti od števila korakov. Obe premici se nadaljujeta z istim naklonom. Koliko korakov potrebuje metoda A za napako $10^{-6}$?
:::risba graf
opis: Dve padajoči premici iz točke (0; 0). Metoda A gre skozi točki (4; −1) in (12; −3), metoda B skozi točki (4; −2) in (12; −6). Navpična os je desetiški logaritem napake.
x: 0 .. 13 | 2 | korak
y: -7 .. 1 | 1 | log napake
črta: 0; 0 -> 12; -3 | modra debelo
črta: 0; 0 -> 12; -6 | oranžna črtkano
točka: 4; -1 | A | nad desno
točka: 12; -3 | A | nad | polno
točka: 4; -2 | B | pod levo
točka: 12; -6 | B | pod | polno
:::
= 24 | 0
~ 12 | To je število korakov metode B. Metoda A (polna črta) ima po 12 korakih napako šele $10^{-3}$.
~ 6 | Predpostavil si eno decimalko na korak. Metoda A jo pridobi šele v štirih korakih.
> Metoda A v $4$ korakih zmanjša napako za faktor $10$. Za šest takih zmanjšanj potrebuje $6 \cdot 4 = 24$ korakov.

? Geodet v sistem z $\kappa(A) = 250$ vstavi meritve z relativno napako $0{,}2\,\%$. Oceni, kolikšna je lahko največ relativna napaka rešitve. Odgovor vpiši v odstotkih.
= 50 % | 1
~ 0,2 % | Napaka podatkov se ne prenese nespremenjena; ojača se lahko do $\kappa(A)$-krat.
~ 0,5 % | Pri pretvorbi odstotkov si se zmotil za faktor $100$: $250 \cdot 0{,}002 = 0{,}5$, kar je $50\,\%$.
> $\kappa(A)\,\frac{\lVert\delta b\rVert}{\lVert b\rVert} = 250 \cdot 0{,}002 = 0{,}5$, torej do $50\,\%$. To je zgornja meja, dejanska napaka je lahko manjša.

? Zakaj pri računanju z zaokroževanjem v stolpcu izberemo po absolutni vrednosti največji pivot?
- Ker je tako manj računskih operacij.
~ Število operacij eliminacije ostane enako, iskanje pivota jih doda celo nekaj.
+ Ker so potem množitelji po absolutni vrednosti največ $1$ in podatkov drugih vrstic ne prekrijejo.
- Ker se s tem zmanjša $\kappa(A)$ in sistem postane dobro pogojen.
~ Zamenjava vrstic občutljivosti sistema ne spremeni. Pivotiranje prepreči dodatne napake postopka, slabe pogojenosti ne odpravi.
- Ker mora biti $U$ diagonalno dominantna.
~ To je pogoj za konvergenco iterativnih metod in se nanaša na $A$, ne na $U$.
> Pri majhnem pivotu so množitelji ogromni in zaokroževanje izbriše podatke drugih vrstic.

? V arhivu simulacije toplotnega toka so ostali le $L = \begin{pmatrix} 1 & 0 \\ 3 & 1 \end{pmatrix}$, $U = \begin{pmatrix} 2 & 1 \\ 0 & 4 \end{pmatrix}$ in rešitev $x = (1;\ 2)$. Kakšna je bila desna stran $b$ sistema $Ax = b$?
- $(4;\ 8)$
~ To je $y = Ux$, vmesni vektor. Pomnožiti ga moraš še z $L$.
+ $(4;\ 20)$
- $(9;\ 20)$
~ Pomnožil si v napačnem vrstnem redu: $U(Lx)$ namesto $L(Ux)$. Množenje matrik ni komutativno.
- $(4;\ -4)$
~ Množitelj si odštel, kot pri direktnem vstavljanju. Ko sestavljaš $b$ nazaj, ga prišteješ.
> $Ux = (2 + 2;\ 8) = (4;\ 8)$, nato $b = L(Ux) = (4;\ 3 \cdot 4 + 8) = (4;\ 20)$.

? Model gibanja dima v predoru ima milijon neznank, v vsaki enačbi pa je le sedem neničelnih koeficientov. Matrika je strogo diagonalno dominantna. Kateri pristop je najbolj smiseln?
- Izračunaš $A^{-1}$ in jo shraniš za vse prihodnje desne strani.
~ Inverz redke matrike je praviloma poln: imel bi bilijon elementov, kar je pri 8 bajtih na število 8 terabajtov.
- Uporabiš LU razcep kot za polno matriko, saj je edini natančen.
~ Za polno matriko bi potreboval približno $7 \cdot 10^{17}$ operacij, natančnost pa je tako ali tako omejena z vhodnimi podatki.
+ Uporabiš iterativno metodo, na primer Gauss-Seidlovo, in ustaviš, ko je ocena napake dovolj majhna.
- Iterativna metoda ne pride v poštev, ker potrebuje začetni približek blizu rešitve.
~ To velja za Newtonovo metodo. Pri strogo diagonalno dominantni matriki je začetek poljuben.
> En korak stane le nekaj milijonov operacij, konvergenco iz vsakega začetka zagotavlja stroga diagonalna dominantnost.

:::simboli
A | matrika sistema | | | koeficienti enačb
a_{ij} | element matrike v vrstici $i$, stolpcu $j$ | | |
a_{ii} | diagonalni element | | |
x | vektor neznank (v uvodu koncentracija acetona) | Ax = b | |
y | vmesni vektor (v uvodu koncentracija toluena) | Ly = b | |
s_1 | signal prvega kanala merilnika | s_1 = x + y | |
s_2 | signal drugega kanala merilnika | s_2 = x + 1{,}01y | |
b | desna stran sistema | | |
b_i | $i$-ta komponenta desne strani | | |
c_1, c_2, c_3 | koncentracije topila v halah | | mg/m^3 |
L | spodnje trikotna matrika množiteljev | A = LU | | na diagonali enice
U | zgornje trikotna matrika | A = LU | |
P | permutacijska matrika | PA = LU | | beleži zamenjave vrstic
D_k | vodilna glavna poddeterminanta velikosti $k$ | | |
D_{k-1} | vodilna glavna poddeterminanta velikosti $k-1$ | | |
u_{kk} | $k$-ti pivot | u_{kk} = \frac{D_k}{D_{k-1}} | |
u_{11}, u_{22}, u_{33} | pivoti na diagonali $U$ | | |
s | število zamenjav vrstic | | – |
n | število neznank | | – |
i | številka vrstice oziroma neznanke | | – |
j | številka stolpca | | – |
\kappa | število občutljivosti | \kappa(A) = \lVert A\rVert\,\lVert A^{-1}\rVert | – | vedno vsaj $1$
A^{-1} | inverzna matrika | | |
\delta x | sprememba rešitve | \delta x = A^{-1}\delta b | |
\delta b | sprememba (napaka) desne strani | | |
x_i | $i$-ta komponenta rešitve | | |
x_j | $j$-ta komponenta rešitve | | |
x_i^{(k+1)} | nova vrednost neznanke $x_i$ | | |
x_j^{(k)} | stara vrednost neznanke $x_j$ | | |
k | številka koraka | | – |
q | faktor zmanjšanja napake | | – | pri konvergenci $q < 1$
e_k | napaka po $k$ korakih | e_k = \lVert x^{(k)} - x\rVert | |
e_{k+1} | napaka po $k+1$ korakih | e_{k+1} \le q\,e_k | |
d | razlika zaporednih približkov | d = \lVert x^{(k+1)} - x^{(k)}\rVert | |
T_1, T_2 | temperaturi notranjih točk plošče | | °C |
I_1, I_2, I_3 | tokovi v vejah vezja | | A |
\varepsilon^{(k)} | vektor napake po $k$ korakih | \varepsilon^{(k)} = x^{(k)} - x | |
\varepsilon^{(k+1)} | vektor napake v naslednjem koraku | \varepsilon^{(k+1)} = G\,\varepsilon^{(k)} | |
G | iteracijska matrika | G = M^{-1}N | |
M | del matrike, ki ga obrnemo | A = M - N | |
N | preostali del matrike | N = M - A | |
:::

<<RACUN
resi: x+y=2, x+1.01*y=2.01 | x, y | x=1, y=1
resi: x+y=2, x+1.01*y=2.02 | x, y | x=0, y=2
resi: 4*x-y=160, -2*x+4.5*y-z=50, -2*y+4.5*z=55 | x, y, z | x=50, y=40, z=30
vrednost: 2.01*201 | 404.01
resi: 2*x+3*y=13, 4*x+11*y=41 | x, y | x=2, y=3
resi: 2*x+3*y=12, 4*x+11*y=34 | x, y | x=3, y=2
resi: 4*x-y=200, -x+4*y=100 | x, y | x=60, y=40
vrednost: 3.125/3 | 1.04
resi: x-y-z=0, 4*x+2*y=24, -2*y+4*z=8 | x, y, z | x=5, y=2, z=3
resi: x-y-z=0, 4*x+2*y=24, -2*y+4*z=0 | x, y, z | x=4.5, y=3, z=1.5
vrednost: 4*(-2)*(-4) | 32
vrednost: 3.1*20 | 62
resi: 4*x-y=2, -x+4*y-z=4, -y+4*z=10 | x, y, z | x=1, y=2, z=3
vrednost: 4-4/15 | 56/15
neenacba: 5000/2^k<1 | k | (log(5000)/log(2), oo)
vrednost: 250*0.002*100 | 50
vrednost: sqrt(2/(4*4.5)+2/(4.5*4.5)) | 0.458
>>
