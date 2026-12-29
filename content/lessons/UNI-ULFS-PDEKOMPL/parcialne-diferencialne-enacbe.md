---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Povprečna dnevna temperatura površja je najnižja sredi januarja, najvišja sredi julija. Načrtovalec toplotne črpalke vrta v tla in ga zanima, kaj se dogaja globlje. Pred branjem ugani: v katerem mesecu so tla najhladnejša na globini $7\,\mathrm{m}$?

Odgovor je presenetljiv: približno **julija**. Zima s površja potuje navzdol tako počasi, da do te globine pride šele poleti, vmes pa skoraj v celoti oslabi. (Račun velja za vlažna, homogena tla in je v Primeru 4.)

Temperatura tu ni funkcija ene spremenljivke. Odvisna je od globine **in** časa, zakon narave pa poveže odvoda po obeh. Taki enačbi pravimo parcialna diferencialna enačba. Ista enačba opiše širjenje onesnaževala v tleh, njena sorodnica pa tlačni (vodni) udar v dovodni cevi elektrarne.

## Razlaga

### Od bilance do toplotne enačbe

Vzemimo palico s presekom $S$ in izoliranim plaščem. Naj bo $u(x, t)$ temperatura na mestu $x$ ob času $t$. Notranja energija kosa dolžine $\Delta x$ se spreminja le zaradi toplotnega toka skozi oba prereza:

$$\rho c_pS\,\Delta x\,\frac{\partial u}{\partial t} \approx S\left(j(x) - j(x + \Delta x)\right)$$

Delimo s $S\,\Delta x$ in pošljemo $\Delta x$ proti nič, nato vstavimo Fourierov zakon $j = -\lambda\frac{\partial u}{\partial x}$. Pri stalnih $\rho$, $c_p$, $\lambda$ in brez virov ostane **toplotna** ali **difuzijska enačba**:

$$\frac{\partial u}{\partial t} = a\,\frac{\partial^2u}{\partial x^2}$$

Tu je $a = \frac{\lambda}{\rho c_p}$ **temperaturna prevodnost** v $\mathrm{m^2/s}$. Za koncentracijo raztopljene snovi velja ista enačba, le da namesto $a$ stoji **difuzijski koeficient** $D$.

*Preizkus: profil je v nekem trenutku navzdol odprta parabola. Se palica tam greje ali hladi?* Drugi odvod je negativen, zato se hladi.

### Struna in valovna enačba

Struna z dolžinsko gostoto $\mu$ je napeta s silo $F$ in se malo odmika, $u(x, t)$. Na kos $\Delta x$ prečno deluje razlika navpičnih komponent sile, pri majhnih naklonih $F\frac{\partial u}{\partial x}$ na vsakem koncu. Newtonov zakon da

$$\frac{\partial^2u}{\partial t^2} = c^2\,\frac{\partial^2u}{\partial x^2}, \quad c = \sqrt{\frac{F}{\mu}}$$

To je **valovna enačba**. Enako obliko imajo enačbe za vzdolžne valove v palici ($c = \sqrt{E/\rho}$), tlak v cevi in napetost na vodu brez izgub.

*Preizkus: kako ukrivljenost vpliva na struno?* Pri toploti določa **hitrost** spreminjanja, pri struni **pospešek**. Zato struna ravno lego preleti, sinusna grba temperature med hladnima koncema pa se posede brez nihanja.

### Ko se nič več ne spreminja

V ravnini ima toplotna enačba na desni $a\left(\frac{\partial^2u}{\partial x^2} + \frac{\partial^2u}{\partial y^2}\right)$. V stacionarnem stanju je levi del nič in ostane **Laplaceova enačba**

$$\frac{\partial^2u}{\partial x^2} + \frac{\partial^2u}{\partial y^2} = 0$$

Zadošča ji stacionarna temperatura, električni potencial v praznem prostoru in tlačna višina pri ustaljenem toku podtalnice v homogeni zemljini, ki v vse smeri enako prepušča vodo. Njene dvakrat zvezno odvedljive rešitve so **harmonične funkcije**.

### Red, linearnost in tip

Odvode krajše pišemo z indeksi: $u_t$, $u_{xx}$, $u_{xy}$.

**Definicija.** **Red** enačbe je red najvišjega odvoda. Enačba je **linearna**, če je oblike $\mathcal L u = f$, kjer za operator velja $\mathcal L(\alpha u + \beta v) = \alpha\mathcal Lu + \beta\mathcal Lv$, in **homogena**, če je še $f = 0$. Pri toplotni enačbi je $\mathcal Lu = u_t - au_{xx}$. **Klasična rešitev** ima vse odvode, ki nastopajo, zvezne in enačbi zadošča v vsaki točki območja.

Pri homogeni linearni enačbi so vsota rešitev in njihovi večkratniki spet rešitve. To je **superpozicija**; na njej stoji vse, kar sledi.

**Definicija.** Enačba $Au_{xx} + 2Bu_{xy} + Cu_{yy} + \dots = 0$, kjer so izpuščeni členi nižjega reda, je v dani točki

- **hiperbolična**, če je $B^2 - AC > 0$,
- **parabolična**, če je $B^2 - AC = 0$ in niso vsi trije koeficienti nič,
- **eliptična**, če je $B^2 - AC < 0$.

V enačbah s časom ima $t$ vlogo druge spremenljivke.

| enačba | tip | motnje |
|---|---|---|
| valovna | hiperbolična | potujejo |
| toplotna | parabolična | se zgladijo |
| Laplaceova | eliptična | časa ni |

*Preizkus: katerega tipa je $u_{xx} + 4u_{xy} + u_{yy} = 0$?* $B = 2$, torej $4 - 1 = 3 > 0$, hiperbolična.

### Kateri podatki določijo rešitev

Splošna rešitev navadne diferencialne enačbe vsebuje proste konstante, tu pa kar proste funkcije. Zato dodamo:

- **začetni pogoj**: pri toplotni enačbi profil $u(x, 0)$, pri valovni odmik $u(x, 0)$ in hitrost $u_t(x, 0)$;
- **robne pogoje** na obeh koncih: predpisana vrednost (**Dirichlet**), predpisan odvod, torej tok (**Neumann**), ali njuna kombinacija, na primer prestop toplote v zrak (**Robin**).

Izoliran konec palice pomeni $u_x = 0$, konec v ledeni vodi pa $u = 0\,^\circ\mathrm{C}$, če se površina kovine skoraj povsem prilagodi vodi.

**Definicija (Hadamard).** Naloga je **dobro postavljena**, če (1) rešitev obstaja, (2) je ena sama in (3) je zvezno odvisna od podatkov: majhna napaka podatkov povzroči majhno napako rešitve. Kaj je majhno, pove izbrana mera, na primer največje odstopanje.

Dobro postavljene so pri običajnih zahtevah o gladkosti toplotna enačba z enim začetnim pogojem in enim pogojem na vsakem robu, valovna z dvema začetnima in enim pogojem na vsakem robu ter Laplaceova z Dirichletovim pogojem po vsem robu omejenega območja. Če je po vsem robu predpisan le tok, je rešitev Laplaceove enačbe določena do konstante, skupni tok skozi rob pa mora biti nič.

### Separacija spremenljivk

Rešimo $u_t = au_{xx}$ na $0 < x < L$ z $u(0, t) = u(L, t) = 0$ in $u(x, 0) = f(x)$.

**Izpeljava.** Najprej iščemo le rešitve oblike $u = X(x)T(t)$. Vstavimo in delimo z $aXT$:

$$\frac{T'(t)}{aT(t)} = \frac{X''(x)}{X(x)}$$

Leva stran je odvisna samo od $t$, desna samo od $x$. Obe sta zato enaki isti konstanti $\kappa$.

Robna pogoja dasta $X(0) = X(L) = 0$. Enačbo $X'' = \kappa X$ pomnožimo z $X$ in integriramo; po integraciji po delih, kjer robni člen zaradi $X(0) = X(L) = 0$ odpade, je

$$-\int_0^L X'(x)^2\,\mathrm dx = \kappa\int_0^L X(x)^2\,\mathrm dx$$

Za neničelno $X$ je $\kappa < 0$, saj bi $\kappa = 0$ pomenilo $X' = 0$ in zaradi robu $X = 0$. Pišemo $\kappa = -k^2$. Rešitev $X = \sin kx$ izpolni pogoj $X(L) = 0$ le pri

$$k_n = \frac{n\pi}{L}, \quad n = 1, 2, 3, \dots$$

Enačba za $T$ da $T = e^{-ak_n^2t}$. Dobljene rešitve pomnožimo s koeficienti $b_n$ in seštejemo:

$$u(x, t) = \sum_{n=1}^\infty b_n\sin\frac{n\pi x}{L}\,e^{-a(n\pi/L)^2t}$$

Pri $t = 0$ je to sinusna Fourierova vrsta začetnega profila, zato je

$$b_n = \frac2L\int_0^L f(x)\sin\frac{n\pi x}{L}\,\mathrm dx$$

$\blacksquare$

**Izrek.** Če je $f$ zvezna in odsekoma zvezno odvedljiva ter $f(0) = f(L) = 0$, je vsota te vrste zvezna za $t \ge 0$, za $t > 0$ neskončnokrat odvedljiva in reši nalogo.

**Dokaz (jedro).** Tedaj $\sum|b_n|$ konvergira, zato Weierstrassov kriterij da enakomerno konvergenco za $t \ge 0$. Pri $t \ge t_0 > 0$ členi odvodov dobijo potence $n$, a jih eksponentna funkcija $e^{-a(n\pi/L)^2t_0}$ preglasi. Vrsto smemo členoma odvajati, vsak člen pa enačbi zadošča. $\blacksquare$

Ključ slike je $n^2$ v eksponentu. Drobni detajli profila izginejo hitro, najdlje vztraja prvi sinus, če je $b_1 \ne 0$. Pri enotni začetni temperaturi $1$ in robovih na $0$ je videti tako:

:::risba graf
opis: Temperaturni profil plošče, ki ima na začetku povsod temperaturo 1, robova pa 0. Vodoravno je lega x/L od 0 do 1, navpično temperatura. Izbran je čas at/L² = {s}. Pri 0,01 je sredina še ploska in blizu 1, pri 0,05 je na sredini približno 0,77 in profil že podoben sinusu, pri 0,2 približno 0,18.
x: 0 .. 1 | 0,2 | x/L
y: 0 .. 1,2 | 0,2 | temperatura
drsnik: s | 0,01 .. 0,3 | 0,01 | 0,05 | brezrazsežni čas at/L²
f: 1,27324*(sin(3,14159*x)*exp(-9,8696*s) + sin(9,42478*x)*exp(-88,8264*s)/3 + sin(15,70796*x)*exp(-246,740*s)/5 + sin(21,99115*x)*exp(-483,611*s)/7 + sin(28,27433*x)*exp(-799,438*s)/9) | oranžna debelo
podnapis: Ohlajanje plošče pri at/L² = {s}
:::

*Preizkus: ploščo zamenjamo z dvakrat debelejšo. Koliko časa potrebuje do istega profila?* Nastopa le $at/L^2$, torej štirikrat toliko.

**Drugi robovi.** Pri obeh izoliranih koncih dobimo kosinuse in dodatno stalno rešitev; ta je povprečna temperatura, ki se ohrani. Če sta robova na različnih stalnih temperaturah, od $u$ najprej odštejemo stacionarno rešitev. Razlika ima homogena robova in separacija steče.

:::premisli
Kuhar želi iz današnjega temperaturnega profila mesa izračunati, kakšen je bil profil pred eno uro. V rešitev toplotne enačbe, vrsto s členi $b_n\sin\frac{n\pi x}{L}\,e^{-a(n\pi/L)^2t}$, vstavi $t = -1\,\mathrm h$. Zakaj že drobna merilna napaka pokvari rezultat?
---
Pri negativnem času se eksponenti obrnejo. Člen z $n = 10$ se poveča za faktor $e^{100\,a(\pi/L)^2|t|}$, stokrat večji eksponent kot pri prvem členu. Nevidna valovitost v meritvi zato preraste pravi profil. Rešitev ni zvezno odvisna od podatkov: obratna toplotna naloga je slabo postavljena.
:::

### Val brez vrste: d'Alembert

Pri neomejeni struni gre brez separacije. Vpeljemo $\xi = x + ct$ in $\eta = x - ct$. Po verižnem pravilu je

$$u_{tt} - c^2u_{xx} = -4c^2u_{\xi\eta}$$

Enačba $u_{\xi\eta} = 0$ pove, da je $u$ vsota funkcije $\xi$ in funkcije $\eta$:

$$u(x, t) = G(x + ct) + F_1(x - ct)$$

Prvi del se brez spremembe oblike pomika v levo, drugi v desno.

**Izrek (d'Alembert).** Naj bo $\varphi$ dvakrat in $\psi$ enkrat zvezno odvedljiva na vsej osi. Naloga $u_{tt} = c^2u_{xx}$, $u(x, 0) = \varphi(x)$, $u_t(x, 0) = \psi(x)$ ima natanko eno klasično rešitev

$$u(x, t) = \frac{\varphi(x - ct) + \varphi(x + ct)}{2} + \frac{1}{2c}\int_{x-ct}^{x+ct}\psi(s)\,\mathrm ds$$

**Dokaz.** Začetna pogoja sta $G + F_1 = \varphi$ in $c(G' - F_1') = \psi$. Drugega integriramo, $G - F_1 = \frac1c\int_0^x\psi\,\mathrm ds + C$, izrazimo $G$ in $F_1$ ter vstavimo $x \pm ct$. Konstanta $C$ se uniči. Ker je vsaka rešitev vsota $G$ in $F_1$, druge rešitve ni. $\blacksquare$

:::risba graf
opis: Neomejena struna, ki jo na začetku v obliki zvona dvignemo za 1 in spustimo. Prikazan je premik ct = {s}. Od premika približno 2 naprej sta to dva ločena zvona z višino približno 0,5, eden se pomika v levo in drugi v desno; pri manjših premikih se še prekrivata. Modra polna krivulja je struna, siva črtkana začetna lega.
x: -6 .. 6 | 2 | x
y: 0 .. 1,2 | 0,2 | odmik
drsnik: s | 0 .. 4 | 0,25 | 3 | prepotovana razdalja ct
f: exp(-x^2) | siva črtkano
f: 0,5*exp(-(x-s)^2) + 0,5*exp(-(x+s)^2) | modra debelo
podnapis: Začetni odmik razpade na polovici, ct = {s}
:::

Vrednost v točki $(x, t)$ je odvisna le od podatkov na intervalu $[x - ct, x + ct]$. Motnja se torej širi s **končno** hitrostjo. Na pritrjenem koncu se val odbije **obrnjen**, na prostem koncu neobrnjen; to izpolni pogoj $u = 0$ oziroma $u_x = 0$.

Isti začetni profil zdaj poženimo skozi toplotno in valovno enačbo. Najprej napovej, kaj se zgodi z vogali v palici in kaj na struni. Nato zamenjaj pogoja na koncih in nariši še svoj profil.

:::skica vogali-in-val/profil
opis: Interaktivna skica. Levo je temperatura palice, desno odmik strune, obakrat z enakim začetnim profilom, na začetku trikotnikom z vrhom pri 0,3 dolžine in višino 0,9. Učenec napove usodo vogalov in požene obe enačbi. V palici vogal izgine takoj in profil se izravna. Na struni se vogal razcepi na dva, ki potujeta v nasprotnih smereh in se odbijata na koncih; ko val prepotuje dve dolžini strune, je začetni profil spet tak kot na začetku. Pogoja na koncih je mogoče zamenjati, profil pa narisati.
:::

### Najtoplejše je na začetku ali na robu

**Izrek (princip maksimuma).** Naj bo $u$ zvezna na $0 \le x \le L$, $0 \le t \le \tau$ in naj za $0 < x < L$, $0 < t \le \tau$ zadošča $u_t = au_{xx}$. Potem svojo največjo vrednost doseže pri $t = 0$ ali na robu $x = 0$ oziroma $x = L$.

**Dokaz.** Naj bo $M$ največja vrednost $u$ na tem delu roba in $w = u - \varepsilon t$ z $\varepsilon > 0$. Velja $w_t - aw_{xx} = -\varepsilon < 0$. Če bi $w$ maksimum dosegla v notranji točki ali pri $t = \tau$, bi bilo tam $w_t \ge 0$ in $w_{xx} \le 0$, torej $w_t - aw_{xx} \ge 0$, kar je protislovje. Zato je $w \le M$ povsod in $u \le M + \varepsilon\tau$. Ko gre $\varepsilon$ proti nič, sledi $u \le M$. $\blacksquare$

**Posledica.** Rešitvi z istimi začetnimi in robnimi podatki sta enaki: izrek uporabimo za njuno razliko in za nasprotno razliko, ki imata na robu vrednost $0$. Če se podatki razlikujejo za največ $\delta$, se za največ $\delta$ razlikujeta tudi rešitvi.

Enak princip velja za Laplaceovo enačbo na omejenem območju: maksimum in minimum sta na robu. Za valovno enačbo ne velja; pri strunah enoličnost sledi iz ohranjene energije (Naloga 3).

:::premisli
Stacionarna temperatura v plošči brez virov zadošča Laplaceovi enačbi. Merilnik v notranjosti kaže $70\,^\circ\mathrm{C}$, na robu so vse temperature med $20\,^\circ\mathrm{C}$ in $60\,^\circ\mathrm{C}$. Kaj sklepaš?
---
Vsaj ena predpostavka ne drži. V stacionarnem stanju brez virov notranjost ne more biti toplejša od najtoplejšega roba. Morda je v plošči vir toplote, stanje še ni ustaljeno ali pa merilnik kaže narobe.
:::

## Rešeni primeri

### Primer 1 (lažji): palica med ledenima kopelma

Aluminijasta palica dolžine $L = 0{,}20\,\mathrm{m}$ ima izoliran plašč, krajišči sta ves čas na $0\,^\circ\mathrm{C}$. Na začetku je temperatura v $^\circ\mathrm{C}$ enaka $f(x) = 60\sin\frac{\pi x}{L} + 20\sin\frac{3\pi x}{L}$. Za aluminij je $a = 9{,}7 \cdot 10^{-5}\,\mathrm{m^2/s}$. Zapiši $u(x, t)$ in izračunaj temperaturo na sredini na začetku in po $30\,\mathrm{s}$.

**Podatki:** $L = 0{,}20\,\mathrm{m}$, $a = 9{,}7 \cdot 10^{-5}\,\mathrm{m^2/s}$, $b_1 = 60$, $b_3 = 20$, $t = 30\,\mathrm{s}$
**Iščemo:** $u(x, t)$, temperaturi na sredini

:::formula
$u = \displaystyle\sum b_n\sin\frac{n\pi x}{L}\,e^{-a(n\pi/L)^2t}$
:::

**Rešitev:**

1. Začetni profil je že končna sinusna vrsta. Integrirati ni treba: $b_1 = 60$, $b_3 = 20$, drugi koeficienti so nič.
2. Na sredini je $\sin\frac{\pi}{2} = 1$ in $\sin\frac{3\pi}{2} = -1$. Na začetku je tam $60 - 20 = 40$ stopinj.
3. Eksponent prvega člena pri $t = 30\,\mathrm{s}$ je $\dfrac{9{,}7 \cdot 10^{-5} \cdot \pi^2 \cdot 30}{0{,}20^2} \approx 0{,}718$. Pri tretjem je devetkrat večji, $6{,}46$.
4. Sredina: $60e^{-0{,}718} - 20e^{-6{,}46} \approx 29{,}26 - 0{,}03 \approx 29{,}2$.
5. Odgovor: sredina se ohladi s $40\,^\circ\mathrm{C}$ na približno $29\,^\circ\mathrm{C}$. Tretji člen je po pol minute zanemarljiv, profil je skoraj čisti sinus.

### Primer 2: tlačni udar v dovodni cevi

Po dovodni cevi hidroelektrarne dolžine $L = 600\,\mathrm{m}$ teče voda s hitrostjo $v_0 = 2{,}5\,\mathrm{m/s}$. Dolžina in hitrost sta izbrani vrednosti. Turbinski ventil na spodnjem koncu se zapre skoraj v trenutku. Tlačni val v cevi potuje s $c = 1000\,\mathrm{m/s}$, gostota vode je $\rho = 1000\,\mathrm{kg/m^3}$. Trenje zanemarimo. Za odstopanje tlaka $p$ od začetnega in hitrost $v$ velja $\rho v_t = -p_x$ in $p_t = -\rho c^2v_x$. Za koliko naraste tlak ob ventilu in po kolikšnem času ga razbremeni odboj od jezera?

**Podatki:** $L = 600\,\mathrm{m}$, $v_0 = 2{,}5\,\mathrm{m/s}$, $c = 1000\,\mathrm{m/s}$, $\rho = 1000\,\mathrm{kg/m^3}$
**Iščemo:** skok tlaka $\Delta p$, čas $t_o$

:::formula
$p = G(x + ct)$, $\quad v = v_0 - \dfrac{G(x + ct)}{\rho c}$
:::

**Rešitev:**

1. Prvo enačbo odvajamo po $x$, drugo po $t$. Mešana odvoda $v$ se uničita in ostane $p_{tt} = c^2p_{xx}$, valovna enačba.
2. Os $x$ naj teče od jezera ($x = 0$) do ventila ($x = L$). Po zaprtju se motnja širi proti jezeru, zato je $p = G(x + ct)$. Iz $\rho v_t = -G'$ dobimo zvezo v formuli.
3. Ob zaprtem ventilu je $v = 0$, torej $\Delta p = \rho cv_0 = 1000 \cdot 1000 \cdot 2{,}5 = 2{,}5 \cdot 10^6$ (v $\mathrm{Pa}$).
4. Ob jezeru je tlak stalen, $p = 0$. Odbiti val je zato $F_1 = -\Delta p$. Ob ventil se vrne po poti $2L$: $t_o = 2 \cdot 600/1000 = 1{,}2\,\mathrm{s}$.
5. Odgovor: tlak naraste za $2{,}5\,\mathrm{MPa}$ ($25$ barov), razbremenitev pride po $1{,}2\,\mathrm{s}$. Če pretok zmanjšujemo enakomerno in dlje kot $1{,}2\,\mathrm{s}$, odboj doseže ventil, preden je zaprt, in največji skok je manjši.

### Primer 3 (izpitna raven): glinena pregrada pod odlagališčem

Pod odlagališčem je nasičena plast gline debeline $L = 0{,}60\,\mathrm{m}$ (izbrana vrednost), pod njo neprepustna folija. Izcedna voda na vrhu vzdržuje stalno koncentracijo klorida $C_0$, na začetku ga v glini ni. Voda miruje, klorid se širi le z difuzijo z $D = 5{,}0 \cdot 10^{-10}\,\mathrm{m^2/s}$. Določi koncentracijo $u(x, t)$ in čas, v katerem doseže ob foliji polovico $C_0$.

**Podatki:** $L = 0{,}60\,\mathrm{m}$, $D = 5{,}0 \cdot 10^{-10}\,\mathrm{m^2/s}$, $u(0, t) = C_0$, $u_x(L, t) = 0$, $u(x, 0) = 0$
**Iščemo:** $u(x, t)$, čas $t_{1/2}$

:::formula
$u = C_0 + w$, $\quad w = X(x)T(t)$, $\quad X(0) = 0$, $\quad X'(L) = 0$
:::

**Rešitev:**

1. Rob na vrhu ni homogen. Stacionarna rešitev je $C_0$, zato vpeljemo $w = u - C_0$ z $w(0, t) = 0$, $w_x(L, t) = 0$ in $w(x, 0) = -C_0$.
2. Separacija da $X = \sin kx$. Pogoj $X'(L) = 0$ pomeni $\cos kL = 0$, torej $k_n = \dfrac{(2n - 1)\pi}{2L}$. Vstavljanje $n\pi/L$ bi bila tu napaka.
3. Te funkcije so na $[0, L]$ ortogonalne in $\int_0^L\sin^2k_nx\,\mathrm dx = \frac L2$. Koeficient je
   $$b_n = -\frac{2C_0}{L}\int_0^L\sin k_nx\,\mathrm dx = -\frac{2C_0}{Lk_n} = -\frac{4C_0}{(2n - 1)\pi}$$
4. Rešitev:
   $$\frac{u}{C_0} = 1 - \sum_{n=1}^\infty\frac{4\sin(k_nx)}{(2n - 1)\pi}\,e^{-Dk_n^2t}$$
5. Ob foliji je $\sin k_nL = (-1)^{n+1}$, vrsta je alternirajoča. Obdržimo prvi člen: $1 - \frac4\pi e^{-D\pi^2t/(4L^2)} = \frac12$, od koder je $e^{-D\pi^2t/(4L^2)} = \frac\pi8$.
6. Čas je $t_{1/2} = \dfrac{4L^2}{\pi^2D}\ln\dfrac8\pi = \dfrac{4 \cdot 0{,}60^2}{\pi^2 \cdot 5{,}0 \cdot 10^{-10}} \cdot 0{,}9347 \approx 2{,}73 \cdot 10^8$ (v $\mathrm{s}$).
7. Preverimo zanemaritev: drugi člen je $\frac{4}{3\pi}\left(\frac\pi8\right)^9 \approx 0{,}0001$. Pri tem času je prvi člen dovolj.
8. Odgovor: polovico $C_0$ doseže po približno $8{,}6$ leta. Dvakrat debelejša plast bi zdržala štirikrat dlje, okoli $35$ let. Vezave na glino in toka vode nismo upoštevali.

### Primer 4 – zdaj ti: kako globoko seže zima

Temperatura površja se spreminja kot $u(0, t) = \bar u + A_0\cos\omega t$ s povprečjem $\bar u = 9\,^\circ\mathrm{C}$ in amplitudo $A_0 = 12\,^\circ\mathrm{C}$ (izbrani vrednosti), perioda je eno leto. Tla imajo $a = 5{,}0 \cdot 10^{-7}\,\mathrm{m^2/s}$. Globoko v tleh temperatura ostaja omejena. Poišči ustaljeno periodično rešitev, najmanjšo globino vodovodne cevi, na kateri ne pade pod $0\,^\circ\mathrm{C}$, in globino, na kateri je letni potek ravno obrnjen.

**Podatki:** $\bar u = 9\,^\circ\mathrm{C}$, $A_0 = 12\,^\circ\mathrm{C}$, $a = 5{,}0 \cdot 10^{-7}\,\mathrm{m^2/s}$, perioda $3{,}156 \cdot 10^7\,\mathrm{s}$
**Iščemo:** $u(z, t)$, globina cevi $z_c$, globina obrata $z_o$

:::formula
nastavek: $u = \bar u + A_0e^{-kz}\cos(\omega t - kz)$
:::

**Rešitev:**

1. Označimo $E_z = A_0e^{-kz}$ in $\theta = \omega t - kz$. Odvod po času je $u_t = -\omega E_z\sin\theta$.
2. Dvakratni odvod po $z$ da $u_{zz} = -2k^2E_z\sin\theta$. Enačba $u_t = au_{zz}$ je izpolnjena, če je $\omega = 2ak^2$, torej $k = \sqrt{\frac{\omega}{2a}}$. Rešitev z $e^{+kz}$ izločimo, ker v globini ni omejena.
3. Krožna frekvenca je $\omega = 2\pi/(3{,}156 \cdot 10^7) \approx 1{,}991 \cdot 10^{-7}$ (v $\mathrm{s^{-1}}$).
4. Vdorna globina, na kateri amplituda pade na $\frac1e$ vrednosti s površja, je $\frac1k = \sqrt{\dfrac{2 \cdot 5{,}0 \cdot 10^{-7}}{1{,}991 \cdot 10^{-7}}} \approx 2{,}24$ (v metrih).
5. Naprej sam: izračunaj obe globini.

:::premisli
Letni temperaturni val v tleh je $u = 9 + 12e^{-kz}\cos(\omega t - kz)$ v $^\circ\mathrm{C}$, vdorna globina je $1/k = 2{,}24\,\mathrm{m}$. Na kateri globini temperatura nikoli ne pade pod $0\,^\circ\mathrm{C}$ in kje je letni potek obrnjen?
---
Najnižja vrednost na globini $z$ je $9 - 12e^{-kz}$. Nič je pri $kz = \ln\frac{12}{9}$, torej $z_c = 2{,}24 \cdot 0{,}2877 \approx 0{,}64\,\mathrm{m}$. Potek je obrnjen, ko je zamik $kz = \pi$: $z_o = 2{,}24\pi \approx 7{,}0\,\mathrm{m}$. Tam je najhladneje julija, amplituda pa je le še $12e^{-\pi} \approx 0{,}5\,^\circ\mathrm{C}$. Dnevnih mrazov, snega in zmrzovanja vode v tleh račun ne upošteva.
:::

## Pogoste napake

- **Isti $k_n$ za vsak rob.** Vrednosti $\frac{n\pi}{L}$ pripadajo robovoma $u = 0$ na obeh koncih. Pri enem izoliranem koncu so $\frac{(2n-1)\pi}{2L}$. Določi jih iz robnih pogojev naloge.
- **Separacija pri nehomogenem robu.** Pogoj $u(0, t) = C_0$ se ne prenese na posamezen $X$, ker bi vsota členov dala vsoto konstant. Najprej odštej stacionarno rešitev.
- **Valovna enačba z enim začetnim pogojem.** Je drugega reda po času, zato poleg lege potrebuje začetno hitrost. Spuščena struna ima $u_t(x, 0) = 0$; tudi to je podatek.
- **»Začetni profil opiše že člen z $n = 1$.«** En člen vrste se z začetnim profilom ujema le, če je ta čisti sinus. Druge profile sestavi cela vrsta.
- **Valovno razmišljanje o toploti.** Toplotna motnja nima hitrosti $c$. Globina prodora raste kot $\sqrt{at}$, zato dvakrat daljša pot vzame štirikrat več časa.

## Povzetek

- **Toplotna (difuzijska) enačba** je parabolična, razlike se gladijo:

$$u_t = au_{xx}$$

- **Valovna enačba** je hiperbolična, motnja potuje s $c$:

$$u_{tt} = c^2u_{xx}$$

- **Laplaceova enačba** je eliptična in opiše ravnovesje: $u_{xx} + u_{yy} = 0$.
- **Dobro postavljena naloga:** rešitev obstaja, je ena sama in zvezno odvisna od podatkov.
- **Separacija:** $u = XT$, robova določita $k_n$, začetni pogoj koeficiente. Pri $u(0,t) = u(L,t) = 0$:

$$u = \sum_{n=1}^\infty b_n\sin\frac{n\pi x}{L}\,e^{-a(n\pi/L)^2t}$$

- **Nehomogen rob:** najprej odštej stacionarno rešitev.
- **D'Alembert:** rešitev valovne enačbe je vsota vala v levo in vala v desno.
- **Princip maksimuma** velja za toplotno in Laplaceovo enačbo, od tod enoličnost.

## Za izpit

Znati moraš povedati:

- izpeljavo toplotne in valovne enačbe s predpostavkami;
- razvrstitev linearnih enačb drugega reda po predznaku $B^2 - AC$;
- Dirichletov, Neumannov in Robinov pogoj ter Hadamardovo definicijo dobro postavljene naloge;
- celotno separacijo spremenljivk, z utemeljitvijo, zakaj je separacijska konstanta negativna;
- d'Alembertovo formulo s pogoji in izpeljavo;
- princip maksimuma z dokazom in sklep o enoličnosti.

### Naloga 1

Dolg betonski nosilec ima pravokoten presek $0 \le x \le L$, $0 \le y \le H$ s $H = \frac L2$. Zgornja ploskev je na $60\,^\circ\mathrm{C}$, druge tri na $20\,^\circ\mathrm{C}$. (a) Poišči stacionarno temperaturo. (b) Izračunaj temperaturo v središču preseka na desetinko stopinje. (c) Kolikšna je v središču, če je presek kvadraten? Odgovori brez vrste. (d) Ali je kje v notranjosti lahko topleje kot $60\,^\circ\mathrm{C}$?

**Rešitev:**

1. (a) Vpeljemo $u = 20 + w$. Tedaj je $w_{xx} + w_{yy} = 0$, na treh stranicah $w = 0$, zgoraj $w = 40$.
2. Nastavek $w = X(x)Y(y)$ da $X'' = -k^2X$ in $Y'' = k^2Y$. Robova $x = 0$ in $x = L$ določita $k_n = \frac{n\pi}{L}$ in $X = \sin k_nx$, spodnji rob pa $Y = \sinh k_ny$.
3. Zgornji pogoj je $40 = \sum_nB_n\sinh(k_nH)\sin k_nx$. Sinusna vrsta konstante $40$ ima koeficiente $\frac{160}{n\pi}$ pri lihih $n$ in $0$ pri sodih, zato je
   $$w = \sum_{n\ \text{lih}}\frac{160}{n\pi}\,\frac{\sinh k_ny}{\sinh k_nH}\,\sin k_nx$$
4. (b) V središču je $y = \frac H2$. Ker je $\sinh2s = 2\sinh s\cosh s$, je kvocient enak $\frac{1}{2\cosh(k_nH/2)}$ s $k_nH/2 = \frac{n\pi}{4}$.
5. Členi za $n = 1, 3, 5, 7$ so $19{,}224$; $-1{,}595$; $0{,}201$; $-0{,}030$. Vsota je $17{,}80$, naslednji člen je pod $0{,}01$. Središče ima $37{,}8\,^\circ\mathrm{C}$.
6. (c) Pri kvadratu seštejmo štiri naloge, v katerih je po vrsti vsaka stranica na $w = 40$, druge na $0$. Vsota ima $w = 40$ po vsem robu, zato je zaradi enoličnosti povsod $40$. Središče ima po simetriji v vseh štirih nalogah isto vrednost, torej $40/4 = 10$. Temperatura je $30\,^\circ\mathrm{C}$.
7. (d) Ne. Po principu maksimuma je največja vrednost na robu. Skok temperature v zgornjih vogalih sklepa ne pokvari, če zahtevamo omejeno rešitev.
8. Odgovor: v središču je $37{,}8\,^\circ\mathrm{C}$, pri kvadratnem preseku $30{,}0\,^\circ\mathrm{C}$, nikjer v notranjosti nad $60\,^\circ\mathrm{C}$.

### Naloga 2

Jeklena palica dolžine $L = 2{,}0\,\mathrm{m}$ je pri $x = 0$ vpeta, na prostem koncu jo vlečemo tako, da je v njej natezna napetost $\sigma_0 = 100\,\mathrm{MPa}$ (dolžina in napetost sta izbrani vrednosti). Ob $t = 0$ vlečna sila v trenutku izgine. Vzdolžni odmik $u$ zadošča $u_{tt} = c^2u_{xx}$ s $c = \sqrt{E/\rho}$, $E = 210\,\mathrm{GPa}$, $\rho = 7850\,\mathrm{kg/m^3}$, napetost je $\sigma = Eu_x$. Dušenje zanemari. (a) Zapiši začetna in robna pogoja. (b) Poišči $u(x, t)$ kot vrsto. (c) Izračunaj nihajni čas in frekvenco. (d) Kdaj se napetost ob vpetju prvič spremeni in kolikšna je takrat?

**Rešitev:**

1. (a) $u(0, t) = 0$, $u_x(L, t) = 0$ (prost konec, brez napetosti), $u(x, 0) = \epsilon x$ z $\epsilon = \sigma_0/E$, $u_t(x, 0) = 0$.
2. (b) Robova dasta $X_n = \sin k_nx$ s $k_n = \frac{(2n-1)\pi}{2L}$. Časovna enačba $T'' = -c^2k_n^2T$ in mirovanje na začetku dasta $T_n = \cos ck_nt$.
3. Koeficient dobimo z integracijo po delih; člen na robu odpade, ker je $\cos k_nL = 0$:
   $$b_n = \frac{2\epsilon}{L}\int_0^Lx\sin k_nx\,\mathrm dx = \frac{2\epsilon}{L}\,\frac{\sin k_nL}{k_n^2} = \frac{8\epsilon L(-1)^{n+1}}{(2n-1)^2\pi^2}$$
4. Rešitev:
   $$u = \sum_{n=1}^\infty b_n\sin(k_nx)\cos(ck_nt)$$
5. (c) $c = \sqrt{210 \cdot 10^9/7850} \approx 5172$ (v $\mathrm{m/s}$). Najdaljši nihajni čas ima $n = 1$: $t_1 = 4L/c = 8{,}0/5172 \approx 1{,}55 \cdot 10^{-3}$ (v $\mathrm{s}$), frekvenca je $647\,\mathrm{Hz}$. Frekvence drugih členov so lihi večkratniki te, zato je gibanje periodično s $t_1$.
6. (d) Od prostega konca potuje razbremenilni val napetosti $-\sigma_0$ s hitrostjo $c$ in do vpetja pride po $L/c = 2{,}0/5172 \approx 3{,}87 \cdot 10^{-4}$ (v $\mathrm{s}$).
7. Na vpetju se odmik odbije obrnjen, njegov odvod $u_x$ pa z istim predznakom. Napetost je zato $\sigma_0 - 2\sigma_0 = -\sigma_0$.
8. Isto da vrsta: $u_x(0, t) = \epsilon\sum\frac{4(-1)^{n+1}}{(2n-1)\pi}\cos ck_nt$ je pravokotni val, ki skače med $\epsilon$ in $-\epsilon$. Ker ima $u_x$ skoke, je to posplošena in ne klasična rešitev.
9. Odgovor: nihajni čas je $1{,}55\,\mathrm{ms}$. Po $0{,}39\,\mathrm{ms}$ se nateg $100\,\mathrm{MPa}$ ob vpetju v trenutku spremeni v tlak $100\,\mathrm{MPa}$. Zato je pretrgana vlečna palica nevarna tudi za svoje sidrišče.

### Naloga 3

a) Določi tip enačbe $u_{xx} + 2u_{xy} - 3u_{yy} = 0$ in poišči njeno splošno rešitev. b) Naj bo $u$ dvakrat zvezno odvedljiva rešitev $u_{tt} = c^2u_{xx}$ na $0 \le x \le L$ z $u(0, t) = u(L, t) = 0$. Dokaži, da se ohranja $\mathcal E(t) = \frac12\int_0^L(u_t^2 + c^2u_x^2)\,\mathrm dx$, in iz tega izpelji enoličnost. c) Utemelji, ali drži: »Toplotna enačba je dobro postavljena tudi, če namesto začetnega predpišemo končni profil.«

**Rešitev:**

1. a) $A = 1$, $B = 1$, $C = -3$, zato je $B^2 - AC = 1 + 3 = 4 > 0$: hiperbolična.
2. Operator razstavimo: $\left(\partial_x + 3\partial_y\right)\left(\partial_x - \partial_y\right)u = 0$. Prvi faktor izniči funkcije $y - 3x$, drugi funkcije $y + x$.
3. Z novima spremenljivkama $\xi = y - 3x$ in $\eta = y + x$ enačba postane $u_{\xi\eta} = 0$, zato je splošna rešitev $u = F_1(y - 3x) + G(y + x)$ s poljubnima dvakrat zvezno odvedljivima funkcijama.
4. b) Odvajamo pod integralom: $\mathcal E' = \int_0^L(u_tu_{tt} + c^2u_xu_{xt})\,\mathrm dx$. Vstavimo $u_{tt} = c^2u_{xx}$ in dobimo $\mathcal E' = c^2\int_0^L(u_tu_x)_x\,\mathrm dx = c^2\left[u_tu_x\right]_0^L$.
5. Na robu je $u = 0$ ob vsakem času, zato je $u_t = 0$ in $\mathcal E' = 0$.
6. Razlika $w$ dveh rešitev z istimi podatki ima $w(x, 0) = 0$ in $w_t(x, 0) = 0$, torej $\mathcal E(0) = 0$. Zato je $\mathcal E(t) = 0$. Integrand je zvezen in nenegativen, zato sta $w_t$ in $w_x$ povsod nič. $w$ je konstanta, zaradi roba $0$.
7. c) Ne drži. Funkcija $u = \varepsilon e^{-a(n\pi/L)^2(t - \tau)}\sin\frac{n\pi x}{L}$ reši toplotno enačbo z ničelnima robovoma, ob $t = \tau$ ima amplitudo $\varepsilon$.
8. Ob $t = 0$ je njena amplituda $\varepsilon e^{a(n\pi/L)^2\tau}$, ki z $n$ raste čez vse meje, čeprav je končni podatek poljubno majhen. Zvezne odvisnosti od podatkov ni. Poleg tega za splošen končni profil rešitev niti ne obstaja, saj je $u$ za $t > 0$ neskončnokrat odvedljiva.

## Drugače: Na sliki

Drugi odvod si predstavljaj kot primerjavo s sosedoma. Za majhen korak $h$ je

$$u_{xx} \approx \frac{2}{h^2}\left(\frac{u(x - h) + u(x + h)}{2} - u(x)\right)$$

V oklepaju je **povprečje sosedov minus jaz**. Tri enačbe so trije načini, kako se nanj odzoveš.

:::risba skica
opis: Tri točke na krivulji v enakih razmikih. Leva soseda je na višini 1, desna na višini 2, srednja na višini 2,4. Črtkana tetiva med sosedama ima na sredini višino 1,5. Puščica od srednje točke kaže navzdol k tetivi: srednja točka je nad povprečjem sosedov.
območje: -0,6; -0,3 .. 4,6; 3
enota: 54
črta: -0,3; 0 -> 4,4; 0 | siva
črta: 0,5; 1 -> 3,5; 2 | siva črtkano
črta: 0,5; 1 -> 0,5; 0 | siva črtkano
črta: 2; 1,5 -> 2; 0 | siva črtkano
črta: 3,5; 2 -> 3,5; 0 | siva črtkano
puščica: 2; 2,3 -> 2; 1,6 | | desno | oranžna debelo
točka: 0,5; 1 | sosed | nad
točka: 3,5; 2 | sosed | nad
točka: 2; 2,4 | jaz | nad
točka: 2; 1,5
napis: 2,75; 1,2 | povprečje | sredina
podnapis: Točka nad povprečjem sosedov ima negativen drugi odvod
:::

- **Toplota:** premikam se **proti** povprečju, hitreje, če sem dlje od njega. Grbe se posedejo.
- **Struna:** k povprečju me vleče **sila**. Pridobim hitrost in ga preletim, zato nihamo.
- **Laplace:** sem že na povprečju. Nihče ni višji od vseh sosedov, zato vrha v notranjosti ni.

Zadnja misel je hkrati računski postopek. Na mreži vsako notranjo vrednost večkrat zamenjamo s povprečjem štirih sosed; vrednosti se ustalijo pri približni rešitvi Laplaceove enačbe.

## Drugače: Uporaba v stroki

**Energetika in strojništvo.** Pri zagonu parnih turbin je hitrost segrevanja omejena. V debeli steni se temperatura izravnava s časom reda $L^2/a$, prehiter zagon ustvari velike gradiente in toplotne napetosti. Pri izbiri časa zapiranja ventilov na cevovodih je izhodišče čas $2L/c$.

**Vodarstvo in okolje.** Ustaljen tok podtalnice pod pregrado v homogeni zemljini sledi Laplaceovi enačbi za tlačno višino: vodotesna temeljna plošča je Neumannov rob, dno jezera Dirichletov. Difuzijska enačba z dodanim členom za tok vode opiše oblak onesnaženja v reki.

**Astrofizika.** Fotoni skozi notranjost Sonca prenašajo energijo podobno kot difuzija, z zelo počasnim uhajanjem. Nihanja površja so lastni načini valovnih enačb v krogli; iz njihovih frekvenc sklepajo o notranjosti.

**Meritve materialov.** Pri bliskovni metodi eno stran tanke ploščice segreje kratek sunek svetlobe, na drugi merijo čas do polovice končnega dviga temperature. Iz rešitve toplotne enačbe z izoliranima robovoma sledi $a$.

## Drugače: Bolj natančno

**Toplota na vsej osi.** Namesto vrste po $n$ nastopi integral po krožnem valovnem številu $k$. Naj bo $\hat u(k, t)$ Fourierova transformiranka $u$ po $x$. Drugi odvod postane množenje z $-k^2$, zato je $\hat u_t = -ak^2\hat u$ in $\hat u = \hat f(k)e^{-ak^2t}$. Produktu ustreza konvolucija. Za omejeno zvezno $f$ in $t > 0$ je

$$u(x, t) = \frac{1}{\sqrt{4\pi at}}\int_{-\infty}^\infty f(s)\,e^{-(x-s)^2/(4at)}\,\mathrm ds$$

Zvon pod integralom ima širino reda $\sqrt{at}$. Če je $f \ge 0$ in ni povsod nič, je $u > 0$ povsod takoj po začetku. V modelu se vpliv širi neskončno hitro, a je daleč stran neizmerljivo majhen. Omejenost je pomembna: brez omejitve rasti rešitev na vsej osi ni enolična.

**Hadamardov zgled.** Laplaceovo enačbo opremimo z »začetnima« pogojema $u(x, 0) = 0$ in $u_y(x, 0) = \frac1n\sin nx$. Rešitev je

$$u = \frac{1}{n^2}\sin nx\,\sinh ny$$

Ko $n$ raste, gredo podatki proti nič, rešitev pri vsakem $y > 0$ pa ima amplitudo čez vse meje. Eliptična enačba z začetnimi pogoji namesto pogoja po celem robu je zato slabo postavljena.

**Koliko lastnih funkcij je dovolj?** Pri robovih z drugimi pogoji nastopijo druge funkcije $X_n$. Da so ortogonalne in da z njimi razvijemo dovolj splošne začetne profile, zagotavlja Sturm-Liouvillova teorija; običajna Fourierova vrsta je njen poseben primer.

## Preveri se

? Katera trditev je pravilna?
- Valovna enačba na omejeni struni ima z danima začetnim odmikom in robovoma eno samo rešitev.
~ Manjka začetna hitrost. Ista začetna lega z različnimi hitrostmi da različna gibanja.
+ Toplotna enačba je parabolična, njena stacionarna oblika v ravnini pa eliptična.
- Vsota dveh rešitev enačbe $u_t = u_{xx} + 1$ je spet rešitev iste enačbe.
~ Enačba je nehomogena: vsota dveh rešitev zadošča $u_t = u_{xx} + 2$.
- Laplaceova enačba potrebuje začetni pogoj.
~ Časa v njej ni. Rešitev določi pogoj po robu območja.
> Pri toplotni enačbi je $B^2 - AC = 0$, ker drugega odvoda po času ni. Brez časovnega odvoda ostane $u_{xx} + u_{yy} = 0$ z $B^2 - AC = -1$.

? Študent rešuje ohlajanje palice, ki je pri $x = 0$ v ledeni vodi, pri $x = L$ pa izolirana. Kje je prva napaka? (1) Nastavek je $u = X(x)T(t)$. (2) Robova dasta $X(0) = 0$ in $X'(L) = 0$. (3) Zato je $X_n = \sin\frac{n\pi x}{L}$. (4) Časovni del je $T_n = e^{-ak_n^2t}$.
- V koraku (1), ker se spremenljivki pri palici ne dasta ločiti.
~ Enačba je linearna s stalnima koeficientoma, robova sta homogena. Separacija deluje.
- V koraku (2), ker izolacija pomeni $X(L) = 0$.
~ Izolacija pomeni, da toplotnega toka ni, torej je nič odvod, ne temperatura.
+ V koraku (3), ker ta $X_n$ ne izpolni pogoja $X'(L) = 0$.
- V koraku (4), ker bi moral eksponent biti pozitiven.
~ Pozitiven eksponent bi pomenil, da se palica med ledeno vodo in izolacijo sama segreva.
> Odvod $\cos kL$ mora biti nič, zato je $k_n = \frac{(2n-1)\pi}{2L}$. Pri $k = \frac{n\pi}{L}$ je odvod na koncu $\pm k$.

? Graf kaže profil napete strune v obliki trikotnika ob $t = 0$, ko jo iz mirovanja spustimo. Struna je zelo dolga, $c = 2\,\mathrm{m/s}$. Z grafa odčitaj potrebni vrednosti in izračunaj odmik v centimetrih v točki $x = 4\,\mathrm{m}$ ob času $t = 1\,\mathrm{s}$.
:::risba graf
opis: Začetni odmik strune. Med x = −4 in x = 4 metra je trikotnik z vrhom 8 centimetrov pri x = 0, drugje je odmik 0. Pri x = 2 je odmik 4 centimetre, pri x = 6 je nič.
x: -8 .. 8 | 2 | x [m]
y: 0 .. 10 | 2 | odmik [cm]
črta: -8; 0 -> -4; 0 -> 0; 8 -> 4; 0 -> 8; 0 | modra debelo
:::
= 2 | 0,05
~ 4 | To je vrednost v točki $x - ct$; vsak val nosi le polovico začetnega odmika.
~ 0 | Odčital si začetni odmik v $x = 4\,\mathrm{m}$, val pa je medtem že prišel.
~ 1 | Uporabil si premik $1\,\mathrm{m}$; upoštevaj, da je $ct = 2\,\mathrm{m}$.
> $u(4, 1) = \frac12\left(\varphi(2) + \varphi(6)\right) = \frac12(4 + 0) = 2\,\mathrm{cm}$.

? Štiri plošče z enotno začetno temperaturo hkrati potopimo v isto hladno kopel, ki površini takoj ohladi. Razvrsti jih po času do istega profila, od najhitrejše do najpočasnejše.
1. debelina $1\,\mathrm{cm}$, $a = 1 \cdot 10^{-5}\,\mathrm{m^2/s}$
2. debelina $4\,\mathrm{cm}$, $a = 1 \cdot 10^{-4}\,\mathrm{m^2/s}$
3. debelina $2\,\mathrm{cm}$, $a = 1 \cdot 10^{-5}\,\mathrm{m^2/s}$
4. debelina $1\,\mathrm{cm}$, $a = 1 \cdot 10^{-6}\,\mathrm{m^2/s}$
> Čas je sorazmeren z $L^2/a$: $10\,\mathrm s$, $16\,\mathrm s$, $40\,\mathrm s$, $100\,\mathrm s$.

? Dovodna cev do turbine je dolga $900\,\mathrm{m}$, tlačni val v njej potuje s $c = 1200\,\mathrm{m/s}$. Vzdrževalec predlaga, da bi zapiralni čas ventila skrajšali s $3\,\mathrm{s}$ na $1\,\mathrm{s}$. Kaj mu odgovoriš, če trenje zanemarimo?
- Največji tlak bo enak, ker je odvisen le od končnega stanja ventila.
~ Odločilno je, ali razbremenilni odboj pride nazaj, preden je ventil zaprt.
- Največji tlak se potroji, ker je čas trikrat krajši.
~ Tlačni skok ne raste čez $\rho cv_0$. Sorazmernosti s časom v tem območju ni.
+ Ventil bi se zaprl pred vrnitvijo odboja, zato bi nastal polni tlačni udar.
- Udar bo manjši, ker traja krajši čas.
~ Tlak določa sprememba hitrosti vode, ki jo val prenese, preden se vrne odboj, ne trajanje.
> Odboj se vrne po $2 \cdot 900/1200 = 1{,}5\,\mathrm{s}$. Zapiranje v $1\,\mathrm{s}$ se konča prej in ob ventilu nastane polni skok $\rho cv_0$. Pri $3\,\mathrm{s}$ odboj skok zmanjša.

:::simboli
u | iskana funkcija: temperatura, koncentracija ali odmik | | | odvisna od naloge
u_t, u_{tt} | prvi in drugi parcialni odvod po času | |
u_x, u_{xx} | prvi in drugi parcialni odvod po $x$ | |
u_y, u_{yy} | prvi in drugi parcialni odvod po $y$ | |
u_{xy} | mešani parcialni odvod | |
u_{\xi\eta} | mešani odvod po novih spremenljivkah | |
x, y | krajevni koordinati | | m
z | globina | | m
t | čas | | s
\Delta x | dolžina majhnega kosa | | m
a | temperaturna prevodnost | a = \frac{\lambda}{\rho c_p} | m^2/s
D | difuzijski koeficient | | m^2/s
\lambda | toplotna prevodnost | | W/(m\,K)
\rho | gostota | | kg/m^3
c_p | specifična toplota | | J/(kg\,K)
S | presek palice | | m^2
j | gostota toplotnega toka | j = -\lambda\frac{\partial u}{\partial x} | W/m^2
c | hitrost valovanja | c = \sqrt{\frac{F}{\mu}} | m/s | za struno
F | sila, ki napenja struno | | N
\mu | dolžinska gostota strune | | kg/m
G, F_1 | vala v levo in v desno | |
\xi, \eta | novi spremenljivki | \xi = x + ct |
\varphi | začetni odmik | |
\psi | začetna hitrost | |
s | integracijska spremenljivka | |
X | krajevni del rešitve | |
T | časovni del rešitve | |
Y | del rešitve, odvisen od $y$ | |
\kappa | separacijska konstanta | \kappa = -k^2 | m^{-2}
k, k_n | krožno valovno število | k_n = \frac{n\pi}{L} | m^{-1} | odvisno od robnih pogojev
n | zaporedna številka člena | | –
L | dolžina palice, cevi ali debelina plasti | | m
H | višina preseka | | m
b_n | koeficient vrste | |
f | začetni profil | |
w | odstopanje od stacionarne rešitve | |
C_0 | koncentracija na vrhu gline | | mol/m^3
p | odstopanje tlaka | | Pa
v | hitrost vode | | m/s
v_0 | začetna hitrost vode | | m/s
\epsilon | relativni raztezek | \epsilon = \frac{\sigma_0}{E} | –
\bar u | povprečna letna temperatura | | {}^\circ C
A_0 | amplituda temperature površja | | {}^\circ C
\omega | krožna frekvenca letnega nihanja | | s^{-1}
h | korak med sosednjima točkama | | m
e | osnova naravnega logaritma | | –
d | znak za odvajanje ali integriranje | |
:::

<<RACUN
vrednost: 9.7*10^(-5)*pi^2*30/0.2^2 | 0.7180
vrednost: 9*9.7*10^(-5)*pi^2*30/0.2^2 | 6.462
vrednost: 60*exp(-0.7180)-20*exp(-6.462) | 29.23
enako: 1000*1000*2.5 | 2500000
enako: 2*600/1000 | 1.2
vrednost: log(8/pi) | 0.9347
vrednost: 4*0.36*log(8/pi)/(pi^2*5)*100 | 2.7275
vrednost: 4*0.36*log(8/pi)/(pi^2*5)*10^10/(3.156*10^7) | 8.642
vrednost: 4/(3*pi)*(pi/8)^9 | 0.0000943
vrednost: 2*pi/3.156*10 | 19.909
vrednost: sqrt(2*5/1.991) | 2.2411
vrednost: 2.24*log(4/3) | 0.6444
vrednost: 2.24*pi | 7.037
vrednost: 12*exp(-pi) | 0.5186
vrednost: 160/pi/(2*cosh(pi/4)) | 19.224
vrednost: -160/(3*pi)/(2*cosh(3*pi/4)) | -1.5947
vrednost: 160/(5*pi)/(2*cosh(5*pi/4)) | 0.2006
vrednost: -160/(7*pi)/(2*cosh(7*pi/4)) | -0.0298
vrednost: sqrt(210*10^9/7850) | 5172.2
vrednost: 8/5172.2*1000 | 1.5467
vrednost: sqrt(210*10^9/7850)/8 | 646.52
vrednost: 2/5172.2*1000 | 0.38668
enako: 2*900/1200 | 1.5
enako: (4+0)/2 | 2
odvod: exp(-k*z)*cos(w*t-k*z) | t | -w*exp(-k*z)*sin(w*t-k*z)
odvod: k*exp(-k*z)*(sin(w*t-k*z)-cos(w*t-k*z)) | z | -2*k^2*exp(-k*z)*sin(w*t-k*z)
>>
