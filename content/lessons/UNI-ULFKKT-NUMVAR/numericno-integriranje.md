---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Strojnik nateza jekleno žico in vsak milimeter zapiše silo v kilonewtonih. Zanima ga energija, ki jo žica vpije. Varnostna inženirka v lakirnici vsako uro zapiše koncentracijo hlapov topila v miligramih na kubični meter. Zanima jo odmerek, ki ga je delavec prejel. Po naključju imata v zvezku ista števila (levo raztezek oziroma čas, desno sila oziroma koncentracija):

| mm ali h | kN ali $\mathrm{mg/m^3}$ |
|---|---|
| 0 | 0 |
| 1 | 6 |
| 2 | 10 |
| 3 | 12 |
| 4 | 12 |

Problema sta z matematičnega vidika isti: ploščina pod krivuljo, torej integral. Pri žici so enote $\mathrm{kN \cdot mm} = \mathrm{J}$, v lakirnici $\mathrm{mg \cdot h/m^3}$.

Pravilo »poišči primitivno funkcijo in vstavi meji« tu odpove, ker funkcije sploh nimaš, imaš le pet odčitkov. Odpove pa tudi pri nekaterih povsem znanih funkcijah: $e^{-x^2}$ nima primitivne funkcije, ki bi jo lahko zapisal z elementarnimi funkcijami. V obeh primerih integral izračunaš numerično. Koliko mu lahko zaupaš, pove **ocena napake**.

## Razlaga

**Mamljiva bližnjica.** Najhitreje bi bilo vzeti povprečje odčitkov in ga pomnožiti z dolžino intervala: $\frac{0 + 6 + 10 + 12 + 12}{5} \cdot 4 = 32$. Kaj je narobe? Odčitkov je pet, pasov med njimi pa samo štirje. Povprečje vsakemu odčitku pripiše enako širok pas, čeprav prvi in zadnji odčitek mejita le na *en* pas, vsi drugi pa na dva. Robna odčitka zato dobita preveliko težo.

Popravek je preprost: robna odčitka štejemo s polovično težo in delimo na štiri pasove, $1 \cdot \left(\frac{0}{2} + 6 + 10 + 12 + \frac{12}{2}\right) = 34$. S tem smo že odkrili trapezno pravilo.

**Dogovor o oznakah.** Interval $[a;\ b]$ razdelimo na $n$ enako širokih pasov. **Korak** je

$$h = \frac{b - a}{n}$$

točke delitve so $x_i = a + i h$ za $i = 0, 1, \dots, n$, vrednosti funkcije v njih pa $y_i = f(x_i)$. Vrednosti je torej $n + 1$.

**Definicija.** *Kvadraturna formula* je približek za $\int_a^b f(x)\,dx$, ki je utežena vsota vrednosti $y_i$. Njena *napaka* je razlika med integralom in približkom.

**Trapezno pravilo.** V vsakem pasu krivuljo nadomestimo s premico skozi krajišči, torej z linearno interpolacijo. Lik pod premico je trapez s ploščino $h \cdot \frac{y_i + y_{i+1}}{2}$. Ko seštejemo vse trapeze, se notranje vrednosti pojavijo dvakrat, robni enkrat:

$$T_n = h\left(\frac{y_0 + y_n}{2} + y_1 + y_2 + \dots + y_{n-1}\right)$$

Naših pet odčitkov leži na krivulji $f(x) = 7x - x^2$. Skozi iste točke gre sicer še veliko drugih krivulj. Da bomo lahko preverjali napako, privzemimo, da ta opisuje silo tudi med odčitki. Potem poznamo pravo vrednost, $\int_0^4 (7x - x^2)\,dx = \frac{104}{3} \approx 34{,}67$.

:::risba graf
opis: Krivulja sile v odvisnosti od raztezka gre skozi točke (0, 0), (1, 6), (2, 10), (3, 12) in (4, 12). Pod njo je osenčen lik iz n trapezov, na začetku iz dveh z oglišči v 0, 2 in 4. Trapezi ostanejo pod krivuljo. V aplikaciji n spreminjaš z drsnikom od 1 do 8.
x: 0 .. 4,5 | 1 | raztezek (mm)
y: 0 .. 14 | 2 | sila (kN)
drsnik: n | 1 .. 8 | 1 | 2 | število pasov n
lik: 0; 0 -> min(4/n, 4); 7*min(4/n, 4) - min(4/n, 4)^2 -> min(8/n, 4); 7*min(8/n, 4) - min(8/n, 4)^2 -> min(12/n, 4); 7*min(12/n, 4) - min(12/n, 4)^2 -> min(16/n, 4); 7*min(16/n, 4) - min(16/n, 4)^2 -> min(20/n, 4); 7*min(20/n, 4) - min(20/n, 4)^2 -> min(24/n, 4); 7*min(24/n, 4) - min(24/n, 4)^2 -> min(28/n, 4); 7*min(28/n, 4) - min(28/n, 4)^2 -> 4; 12 -> 4; 0 | oranžna
f: 7*x - x*x | modra debelo | 0 .. 4
podnapis: Pasov: {n}. Trapezno pravilo da {104/3 - 32/(3*n*n):.2}, prava ploščina je 34,67.
:::

V aplikaciji premikaj drsnik: pri $n = 2$ dobiš $32$, pri $n = 4$ pa $34$. Vrzel med trapezi in krivuljo se ob podvojitvi števila pasov zmanjša na četrtino.

:::premisli
Trapezi na risbi ostanejo pod krivuljo pri vsakem $n$. Pri kakšni krivulji bo trapezno pravilo zagotovo dalo preveliko vrednost, ne glede na $n$?
---
Pri konveksni (ukrivljeni navzgor, $f'' > 0$), na primer $x^2$. Tetiva konveksne krivulje leži nad njo, zato je vsak trapez prevelik. Na risbi je $f'' = -2 < 0$, krivulja je konkavna in tetive so pod njo. Če ima $f''$ na vsem intervalu enak predznak, ta torej pove, v katero smer se motiš.
:::

**Izrek (napaka trapeznega pravila).** Naj bo $f$ dvakrat zvezno odvedljiva na $[a;\ b]$. Potem obstaja $\xi \in [a;\ b]$, da je

$$\int_a^b f(x)\,dx - T_n = -\frac{b - a}{12}\,h^2 f''(\xi)$$

Če je $|f''(x)| \le M_2$ na $[a;\ b]$, sledi ocena

$$\left|\int_a^b f(x)\,dx - T_n\right| \le \frac{(b-a)\,M_2}{12}\,h^2$$

**Dokaz.** Za en pas $[x_i;\ x_{i+1}]$ uporabimo formulo za napako linearne interpolacije:

$$f(x) - p(x) = \frac{1}{2} f''(\xi_x)(x - x_i)(x - x_{i+1})$$

Zmnožek oklepajev na pasu ni nikoli pozitiven, njegov integral pa je $-\frac{h^3}{6}$. Naj bosta $m$ in $M$ najmanjša in največja vrednost $f''$ na $[a;\ b]$. Napaka $E_i$ na enem pasu zato leži med $-\frac{M h^3}{12}$ in $-\frac{m h^3}{12}$. Seštejemo $n$ pasov in upoštevamo $nh = b - a$: celotna napaka $E$ leži med $-\frac{(b-a)h^2}{12} M$ in $-\frac{(b-a)h^2}{12} m$. Število $-\frac{12E}{(b-a)h^2}$ je torej med $m$ in $M$. Ker je $f''$ zvezna, to vrednost v neki točki $\xi$ zavzame. $\square$

Preizkus na žici: $f'' = -2$, $b - a = 4$, $h = 1$, zato formula napove napako $\frac{4}{12} \cdot 2 = \frac{2}{3}$. Res je $\frac{104}{3} - 34 = \frac{2}{3}$.

**Simpsonovo pravilo: namesto premice parabola.** Vzemimo dva sosednja pasova in ju premaknimo tako, da je sredina v $0$. Skozi točke $(-h, y_0)$, $(0, y_1)$ in $(h, y_2)$ potegnemo parabolo $p(x) = Ax^2 + Bx + C$.

*Izpeljava.* Integral parabole od $-h$ do $h$ je $\frac{2Ah^3}{3} + 2Ch$, saj lihi člen odpade. Iz točk preberemo $C = y_1$ in $y_0 + y_2 = 2Ah^2 + 2C$, torej $2Ah^2 = y_0 - 2y_1 + y_2$. Vstavimo:

$$\int_{-h}^{h} p(x)\,dx = \frac{h}{3}(y_0 + 4y_1 + y_2)$$

Za ves interval potrebujemo pare pasov, zato mora biti $n$ **sodo število**. Ko pare seštejemo, dobimo sestavljeno Simpsonovo pravilo:

$$S_n = \frac{h}{3}\left(y_0 + 4y_1 + 2y_2 + 4y_3 + \dots + 4y_{n-1} + y_n\right)$$

Uteži so po vrsti

$$1, 4, 2, 4, \dots, 4, 1$$

Lihi indeksi dobijo $4$, notranji sodi $2$, robova $1$.

Pri žici je

$$S_4 = \frac{1}{3}(0 + 24 + 20 + 48 + 12) = \frac{104}{3}$$

To je natančna vrednost, saj je krivulja sama parabola.

**Izrek (napaka Simpsonovega pravila).** Naj bo $f$ štirikrat zvezno odvedljiva na $[a;\ b]$ in $n$ sod. Potem obstaja $\xi \in [a;\ b]$, da je

$$\int_a^b f(x)\,dx - S_n = -\frac{b - a}{180}\,h^4 f^{(4)}(\xi)$$

Če je $|f^{(4)}(x)| \le M_4$, je napaka po absolutni vrednosti največ

$$\frac{(b-a)\,M_4}{180}\,h^4$$

Dokaz je v razdelku »Bolj natančno«. Posledica je presenetljiva: četrti odvod polinoma tretje stopnje je $0$, zato je Simpsonovo pravilo natančno za vse polinome do tretje stopnje, čeprav uporablja le parabole. Trapezno pravilo je natančno le do prve stopnje.

**Red metode.** Pri dovolj gladki funkciji in majhnem koraku je trapezna napaka približno sorazmerna s $h^2$ (drugi red), Simpsonova s $h^4$ (četrti red). Ko korak razpoloviš, se prva zmanjša približno $4$-krat, druga $16$-krat. Velikosti napak (brez predznaka) za $\int_0^1 e^x\,dx = e - 1$ to potrdijo:

| $n$ | napaka $T_n$ | napaka $S_n$ |
|---|---|---|
| 2 | $3{,}6 \cdot 10^{-2}$ | $5{,}8 \cdot 10^{-4}$ |
| 4 | $8{,}9 \cdot 10^{-3}$ | $3{,}7 \cdot 10^{-5}$ |
| 8 | $2{,}2 \cdot 10^{-3}$ | $2{,}3 \cdot 10^{-6}$ |

Pri istih vrednostih funkcije je Simpson praviloma veliko natančnejši, če je funkcija dovolj gladka in korak dovolj majhen.

V aplikaciji razpolavljaj korak in opazuj obe napaki. Najprej izberi gladko funkcijo $t e^{-t}$, ki opisuje moč pri gorenju zaboja, nato $\sqrt{x}$, ki ima pri $0$ neomejen odvod. Preveri, ali faktorja $4$ in $16$ še držita.

:::skica pasovi-in-red/napaka
opis: Interaktivna skica. Krivulja moči pri gorenju zaboja od 0 do 2 minut, pod njo štirje trapezi in dve paraboli. Trapezi se zmotijo za 0,023, parabole za 0,00095 MW·min. Na drugem grafu sta napaki v logaritemskem merilu. Učenec spreminja število pasov od 1 do 32: ob razpolovitvi koraka se napaka trapezov zmanjša približno 4-krat, napaka parabol približno 16-krat, pri funkciji √x pa obe le približno 3-krat.
:::

:::premisli
Imaš šest odčitkov v enakih razmikih. Zakaj Simpsonovega pravila ne moreš uporabiti na vsem intervalu in kako bi si pomagal?
---
Šest odčitkov pomeni pet pasov, liho število, pasov pa ne moreš razdeliti v pare. Na prvih štirih pasovih uporabi Simpsonovo pravilo, zadnjega dodaj s trapeznim. Najprej torej vedno preštej pasove, ne točk.
:::

**Ocena napake brez odvodov.** Pri meritvah odvodov ne poznaš. Pomagaš si z dvema izračunoma, s korakom $h$ in s $\frac{h}{2}$. Označimo integral z $I$. Če je funkcija dovolj gladka in korak dovolj majhen, je

- $I - T_n \approx K h^2$,
- $I - T_{2n} \approx K \frac{h^2}{4}$, torej četrtina prve napake.

Ko enačbi odštejemo, dobimo $T_{2n} - T_n \approx \frac{3}{4} K h^2$. To je trikratnik napake, ki je še ostala v $T_{2n}$. Sledi **Rungejeva ocena**:

$$I - T_{2n} \approx \frac{T_{2n} - T_n}{3}$$

Pri Simpsonovem pravilu je razmerje napak $16$, zato v imenovalcu stoji $16 - 1$:

$$I - S_{2n} \approx \frac{S_{2n} - S_n}{15}$$

Oceno lahko prišteješ k $T_{2n}$ in dobiš boljši približek. Temu pravimo Richardsonova ekstrapolacija. Boljši približek je kar Simpsonov, saj velja

$$S_{2n} = \frac{4T_{2n} - T_n}{3}$$

**Meritve z neenakim korakom.** Formuli za $T_n$ in $S_n$ zahtevata enako široke pasove. Če so razmiki različni, seštej trapeze vsakega posebej, $\frac{y_i + y_{i+1}}{2}(x_{i+1} - x_i)$. Pri močno šumnih podatkih faktorja $4$ in $16$ ne držita več, ker prevlada napaka meritev.

## Rešeni primeri

### Primer 1: poraba električne energije (lažji)

Merilnik v delavnici vsake pol ure zapiše električno moč: $1{,}2$; $2{,}0$; $3{,}6$; $2{,}8$ in $1{,}6\,\mathrm{kW}$. S trapeznim pravilom oceni porabljeno energijo v dveh urah in povprečno moč.

**Podatki:** $y_0 = 1{,}2$, $y_1 = 2{,}0$, $y_2 = 3{,}6$, $y_3 = 2{,}8$, $y_4 = 1{,}6$ (v kW), $h = 0{,}5\,\mathrm{h}$, $n = 4$
**Iščemo:** energijo $W = \int_0^2 P(t)\,dt$ in povprečno moč

:::formula
$T_n = h\left(\frac{y_0 + y_n}{2} + y_1 + \dots + y_{n-1}\right)$
:::

**Rešitev:**

1. Robna odčitka štejemo polovično, ker mejita le na en pas: $\frac{1{,}2 + 1{,}6}{2} = 1{,}4$.
2. Notranji odčitki: $2{,}0 + 3{,}6 + 2{,}8 = 8{,}4$.
3. $T_4 = 0{,}5 \cdot (1{,}4 + 8{,}4) = 4{,}9$. Enota je $\mathrm{kW \cdot h}$, torej kilovatna ura.
4. Povprečna moč je energija, deljena s časom: $\frac{4{,}9}{2} = 2{,}45$.
5. Odgovor: delavnica porabi približno $4{,}9\,\mathrm{kWh}$, povprečna moč je $2{,}45\,\mathrm{kW}$.

### Primer 2: verjetnost dnevne spremembe tečaja

V preprostem finančnem modelu so dnevne spremembe tečaja delnice porazdeljene normalno (zvonasta krivulja) okoli $0$. Verjetnost, da tečaj zraste za največ en standardni odklon (običajni razpon nihanja), je

$$P = \frac{1}{\sqrt{2\pi}} \int_0^1 e^{-z^2/2}\,dz$$

Ta funkcija nima elementarne primitivne funkcije. Izračunaj $P$ s Simpsonovim pravilom in $n = 4$.

**Podatki:** $f(z) = e^{-z^2/2}$, $a = 0$, $b = 1$, $n = 4$ (sodo), $\frac{1}{\sqrt{2\pi}} \approx 0{,}398942$
**Iščemo:** verjetnost $P$

:::formula
$S_4 = \frac{h}{3}(y_0 + 4y_1 + 2y_2 + 4y_3 + y_4)$
:::

**Rešitev:**

1. Korak: $h = \frac{1 - 0}{4} = 0{,}25$.
2. Vrednosti pri $0$; $0{,}25$; $0{,}5$; $0{,}75$; $1$ so $1$; $0{,}969233$; $0{,}882497$; $0{,}754840$; $0{,}606531$.
3. Lihi indeksi:
   $$4 \cdot (0{,}969233 + 0{,}754840) = 6{,}896292$$
   Sodi notranji indeks: $2 \cdot 0{,}882497 = 1{,}764994$.
4. Prištejemo robni vrednosti:
   $$6{,}896292 + 1{,}764994 + 1 + 0{,}606531 = 10{,}267817$$
   Sledi $S_4 = \frac{0{,}25}{3} \cdot 10{,}267817 \approx 0{,}855651$.
5. Pomnožimo s faktorjem pred integralom $0{,}398942$: $P \approx 0{,}34136$.
6. Odgovor: verjetnost je približno $34{,}1\,\%$. Točna vrednost je $0{,}341345$, zato se motimo šele na peti decimalki.

### Primer 3: raztezek palice s spremenljivim presekom (izpitna raven)

Jeklena palica dolžine $L = 1\,\mathrm{m}$ se od enega konca do drugega enakomerno širi: presek na razdalji $x$ je $A(x) = A_0\left(1 + \frac{x}{L}\right)$, $A_0 = 200\,\mathrm{mm^2}$. Natezamo jo s silo $F = 40\,\mathrm{kN}$, modul elastičnosti (togost materiala) je $E = 200\,\mathrm{GPa}$. Podaljšek je $\Delta L = \int_0^L \frac{F}{E A(x)}\,dx$. Koliko pasov zagotavlja napako podaljška največ $10^{-4}\,\mathrm{mm}$ pri trapeznem in koliko pri Simpsonovem pravilu? Izračunaj $\Delta L$ s Simpsonovim pravilom.

**Podatki:** $L = 1\,\mathrm{m}$, $A_0 = 200\,\mathrm{mm^2} = 2 \cdot 10^{-4}\,\mathrm{m^2}$, $F = 4 \cdot 10^4\,\mathrm{N}$, $E = 2 \cdot 10^{11}\,\mathrm{Pa}$, dovoljena napaka $10^{-4}\,\mathrm{mm}$
**Iščemo:** potrebni $n$ za obe pravili in $\Delta L$

:::formula
Pogoja: $\frac{(b-a) M_2}{12} h^2 \le 10^{-4}$ (trapezno) in $\frac{(b-a) M_4}{180} h^4 \le 10^{-4}$ (Simpson), kjer je $h = \frac{b-a}{n}$
:::

**Rešitev:**

1. Uvedemo $u = \frac{x}{L}$, da se znebimo enot: $\Delta L = \frac{FL}{E A_0} \int_0^1 \frac{du}{1+u}$.
2. Faktor pred integralom: $\frac{4 \cdot 10^4 \cdot 1}{2 \cdot 10^{11} \cdot 2 \cdot 10^{-4}} = 10^{-3}$ (m), torej $1\,\mathrm{mm}$. Integral mora zato imeti napako največ $10^{-4}$.
3. Odvodi funkcije $f(u) = \frac{1}{1+u}$: $f''(u) = \frac{2}{(1+u)^3}$ in $f^{(4)}(u) = \frac{24}{(1+u)^5}$. Oba na $[0;\ 1]$ padata, zato največjo vrednost dosežeta pri $u = 0$: $M_2 = 2$, $M_4 = 24$.
4. Trapezno: $\frac{2}{12 n^2} \le 10^{-4}$ da $n^2 \ge 1666{,}7$, torej $n \ge 40{,}8$. Vzamemo $n = 41$.
5. Simpson: $\frac{24}{180 n^4} \le 10^{-4}$ da $n^4 \ge 1333{,}3$, torej $n \ge 6{,}04$. Ker mora biti $n$ sod in $6$ ne zadošča ($6^4 = 1296$), vzamemo $n = 8$.
6. Za $n = 8$ je $h = 0{,}125$. Vsota lihih vrednosti: $\frac{8}{9} + \frac{8}{11} + \frac{8}{13} + \frac{8}{15} \approx 2{,}764880$. Vsota notranjih sodih: $\frac{8}{10} + \frac{8}{12} + \frac{8}{14} \approx 2{,}038095$.
7. Z utežema $4$ in $2$ dobimo $11{,}059520$ in $4{,}076190$, z robnima vrednostma $1$ in $0{,}5$ skupaj $16{,}635710$. Zato je
   $$S_8 = \frac{0{,}125}{3} \cdot 16{,}635710 \approx 0{,}693155$$
8. Odgovor: po oceni napake zahtevano natančnost zagotavlja $41$ pasov pri trapeznem in $8$ pri Simpsonovem pravilu. V resnici bi jih lahko zadoščalo že manj, ker ocena vzame najslabši možni odvod. Podaljšek je $\Delta L \approx 0{,}6932\,\mathrm{mm}$. Točna vrednost je $\ln 2 \approx 0{,}693147$ milimetra, napaka je krepko pod dovoljeno.

### Primer 4 – zdaj ti

V laboratoriju za varnost vozil preskusni voziček z maso nekaj deset kilogramov zadene odbojnik. Senzor meri silo med prvimi $8\,\mathrm{ms}$: ob časih $0$; $2$; $4$; $6$; $8\,\mathrm{ms}$ kaže $0$; $5$; $8$; $9$; $8\,\mathrm{kN}$. Sunek sile (integral sile po času) pove, za koliko se je spremenila gibalna količina vozička. Izračunaj $T_2$ in $T_4$, nato oceni napako $T_4$ in izboljšaj rezultat.

**Podatki:** $y_i = 0$; $5$; $8$; $9$; $8$ (kN), korak $2\,\mathrm{ms}$ za $T_4$ in $4\,\mathrm{ms}$ za $T_2$
**Iščemo:** $T_2$, $T_4$, oceno napake in izboljšani sunek sile

:::formula
$I - T_{2n} \approx \frac{T_{2n} - T_n}{3}$
:::

**Rešitev:**

1. S korakom $4\,\mathrm{ms}$ uporabimo samo prvi, srednji in zadnji odčitek: $T_2 = 4 \cdot \left(\frac{0 + 8}{2} + 8\right) = 48$.
2. S korakom $2\,\mathrm{ms}$ uporabimo vse:
   $$T_4 = 2 \cdot (4 + 5 + 8 + 9) = 52$$
3. Enota je $\mathrm{kN \cdot ms} = \mathrm{N \cdot s}$, ker se tisoč in tisočina pokrajšata.
4. Oceno napake in izboljšano vrednost izračunaj sam, nato preveri:

:::premisli
Kolikšna je Rungejeva ocena napake $T_4$ in kolikšen je izboljšani sunek sile?
---
Ocena napake je $\frac{52 - 48}{3} \approx 1{,}33$. Izboljšani sunek je $52 + 1{,}33 = 53{,}33$, torej približno $53{,}3\,\mathrm{N \cdot s}$. Enako da Simpson: utežena vsota je $0 + 20 + 16 + 36 + 8 = 80$ in $S_4 = \frac{2}{3} \cdot 80 \approx 53{,}33$.
:::

## Pogoste napake

- **Povprečje odčitkov krat dolžina.** Pri $n + 1$ odčitkih je pasov le $n$. Navadno povprečje robnima odčitkoma pripiše polno težo namesto polovične. Pravilno »povprečje« je $\frac{T_n}{b - a}$.
- **Zamenjava števila točk in pasov.** Kdor pri petih odčitkih vzame $n = 5$, dobi napačen korak. Zapiši točke na črto in preštej presledke med njimi.
- **Simpson z lihim $n$.** Uteži $1, 4, 2, 4, \dots$ se pri lihem številu pasov ne iztečejo v $4, 1$. Rezultat je videti razumno, a je napačen. Pred računom preveri, ali je $n$ sod.
- **V oceno vstavljen odvod v napačni točki.** $M_2$ in $M_4$ sta največji absolutni vrednosti na *vsem* intervalu, ne vrednost v krajišču, ki je pri roki. Preveri, ali odvod raste ali pada.
- **»Manjši korak vedno pomaga za faktor 4 ali 16.«** To velja le za gladke funkcije. Pri $\sqrt{x}$ v okolici $0$ odvodi niso omejeni, pri šumnih meritvah pa napako določa šum.

## Povzetek

- **Korak** je $h = \frac{b-a}{n}$; pasov je $n$, vrednosti $n + 1$.
- **Trapezno pravilo** sešteje trapeze:

$$T_n = h\left(\frac{y_0 + y_n}{2} + y_1 + \dots + y_{n-1}\right)$$

- **Simpsonovo pravilo** uporablja parabole, $n$ mora biti sod:

$$S_n = \frac{h}{3}\left(y_0 + 4y_1 + 2y_2 + \dots + 4y_{n-1} + y_n\right)$$

- **Napaka trapeznega** je največ $\frac{(b-a)M_2}{12}h^2$.
- **Napaka Simpsonovega** je največ $\frac{(b-a)M_4}{180}h^4$.
- Polovični korak zmanjša napako približno $4$-krat (trapezno) oziroma $16$-krat (Simpson), če je funkcija gladka.
- **Rungejeva ocena** brez odvodov:

$$I - T_{2n} \approx \frac{T_{2n} - T_n}{3}$$

## Za izpit

Znati moraš povedati:

- izpeljavo trapeznega pravila iz linearne interpolacije in Simpsonovega iz parabole skozi tri točke;
- izreka o napaki obeh pravil z vsemi pogoji (dvakrat oziroma štirikrat zvezno odvedljiva funkcija, sod $n$ pri Simpsonu);
- dokaz izreka o napaki trapeznega pravila;
- do katere stopnje polinomov je posamezno pravilo natančno in zakaj;
- izpeljavo Rungejeve ocene napake in kdaj ji ne smemo zaupati.

### Naloga 1

Hitrost sproščanja toplote pri gorenju zaboja opišemo s funkcijo $f(t) = t e^{-t}$ (v MW), čas $t$ je v minutah. Sproščena energija v prvih dveh minutah je $I = \int_0^2 t e^{-t}\,dt$. (a) Izračunaj $T_4$ in $S_4$. (b) Z izrekoma oceni obe napaki. (c) Izračunaj $I$ natančno, primerjaj dejanski napaki z ocenama in energijo izrazi v megajoulih. (d) Najmanj koliko pasov mora biti, da ocena iz izreka zagotovi napako Simpsonovega pravila največ $10^{-6}$?

**Rešitev:**

1. (a) $h = 0{,}5$. Vrednosti pri $0$; $0{,}5$; $1$; $1{,}5$; $2$ so $0$; $0{,}303265$; $0{,}367879$; $0{,}334695$; $0{,}270671$.
2. Seštejemo polovico robne vsote in notranje vrednosti:
   $$0{,}135336 + 1{,}005839 = 1{,}141175$$
   Torej je $T_4 = 0{,}5 \cdot 1{,}141175 \approx 0{,}57059$.
3. Lihi vrednosti z utežjo $4$ dasta $2{,}551840$. Sredinska vrednost da $2 \cdot 0{,}367879 = 0{,}735758$, robova pa $0{,}270671$. Skupaj je $3{,}558269$, zato je
   $$S_4 = \frac{0{,}5}{3} \cdot 3{,}558269 \approx 0{,}593045$$
4. (b) Odvajamo: $f'(t) = (1 - t)e^{-t}$, $f''(t) = (t - 2)e^{-t}$, $f'''(t) = (3 - t)e^{-t}$, $f^{(4)}(t) = (t - 4)e^{-t}$.
5. Na $[0;\ 2]$ je $|f''(t)| = (2 - t)e^{-t}$ zmnožek dveh nenegativnih padajočih funkcij, zato je največji pri $t = 0$: $M_2 = 2$. Enako je $|f^{(4)}(t)| = (4 - t)e^{-t}$ in $M_4 = 4$.
6. Oceni: trapezna $\frac{2 \cdot 2}{12} \cdot 0{,}5^2 \approx 0{,}0833$, Simpsonova $\frac{2 \cdot 4}{180} \cdot 0{,}5^4 \approx 0{,}00278$.
7. (c) Integracija po delih da primitivno funkcijo $-(t + 1)e^{-t}$, zato $I = 1 - 3e^{-2} \approx 0{,}593994$.
8. Dejanski napaki: $I - T_4 \approx 0{,}0234$ in $I - S_4 \approx 0{,}00095$. Obe sta manjši od ocen.
9. Ker je $1\,\mathrm{MW \cdot min} = 60\,\mathrm{MJ}$, je energija $60 \cdot 0{,}593994 \approx 35{,}6\,\mathrm{MJ}$.
10. (d) $h = \frac{2}{n}$, zato je pogoj $\frac{8}{180} \cdot \frac{16}{n^4} \le 10^{-6}$ oziroma $n^4 \ge 711111$. Ker je $29^4 = 707281$ premalo in mora biti $n$ sod, je $n = 30$.
11. Odgovor: $T_4 \approx 0{,}5706$, $S_4 \approx 0{,}5930$, energija je približno $35{,}6\,\mathrm{MJ}$; za napako $10^{-6}$ zadošča $30$ pasov.

### Naloga 2

Natančno navedi izrek o napaki sestavljenega trapeznega pravila in ga dokaži. Nato pokaži, da za konveksno, dvakrat zvezno odvedljivo funkcijo velja $T_n \ge \int_a^b f(x)\,dx$.

**Rešitev:**

1. Izrek: če je $f$ dvakrat zvezno odvedljiva na $[a;\ b]$ in $h = \frac{b-a}{n}$, obstaja $\xi \in [a;\ b]$, da je napaka $E = \int_a^b f(x)\,dx - T_n$ enaka $-\frac{b-a}{12}h^2 f''(\xi)$.
2. Naj bo $p$ premica skozi krajišči pasu $[x_i;\ x_{i+1}]$. Po izreku o napaki interpolacije je na njem
   $$f(x) - p(x) = \frac{1}{2}f''(\xi_x)(x - x_i)(x - x_{i+1})$$
3. Vpeljemo $s = x - x_i$ in integriramo zmnožek oklepajev:
   $$\int_0^h s(s - h)\,ds = \frac{h^3}{3} - \frac{h^3}{2} = -\frac{h^3}{6}$$
   Funkcija pod integralom ne spremeni predznaka.
4. Naj bo $m \le f'' \le M$ na $[a;\ b]$, kjer sta $m$ in $M$ doseženi vrednosti. Napaka enega pasu je med $-\frac{Mh^3}{12}$ in $-\frac{mh^3}{12}$.
5. Seštejemo $n$ pasov in upoštevamo $nh = b - a$:
   $$-\frac{(b-a)h^2}{12}M \le E \le -\frac{(b-a)h^2}{12}m$$
6. Število $-\frac{12E}{(b-a)h^2}$ leži med $m$ in $M$. Zvezna funkcija $f''$ zavzame vse vmesne vrednosti, zato je enako $f''(\xi)$ za neki $\xi$. S tem je izrek dokazan.
7. Za konveksno funkcijo je $f''(x) \ge 0$ povsod, zato je $E = -\frac{b-a}{12}h^2 f''(\xi) \le 0$.
8. Odgovor: $\int_a^b f(x)\,dx \le T_n$; pri konveksni funkciji trapezno pravilo integrala nikoli ne podceni.

### Naloga 3

Zaslon svetlosti ne kodira linearno: pri korekciji gama z eksponentom $\frac{1}{2}$ se svetlost $x \in [0;\ 1]$ shrani kot $\sqrt{x}$. Povprečna shranjena vrednost enakomernega prehoda od črne do bele je $I = \int_0^1 \sqrt{x}\,dx$. Program z vedno manjšim korakom dobi $T_2 = 0{,}60355$, $T_4 = 0{,}64328$ in $T_8 = 0{,}65813$. (a) Izračunaj napake in ugotovi, za kolikšen faktor se zmanjšajo ob razpolovitvi koraka. (b) Utemelji, ali je to v nasprotju z izrekom o napaki. (c) Predlagaj zamenjavo spremenljivke, ki težavo odpravi, in izračunaj $S_2$.

**Rešitev:**

1. (a) Točna vrednost je $I = \frac{2}{3} \approx 0{,}66667$. Napake so $0{,}06312$; $0{,}02339$; $0{,}00854$.
2. Faktorja: $\frac{0{,}06312}{0{,}02339} \approx 2{,}70$ in $\frac{0{,}02339}{0{,}00854} \approx 2{,}74$. Pri drugem redu bi pričakovali približno $4$.
3. (b) Za $f(x) = \sqrt{x}$ je $f''(x) = -\frac{1}{4x\sqrt{x}}$. Ko gre $x$ proti $0$, gre $|f''(x)|$ čez vse meje.
4. Funkcija torej na $[0;\ 1]$ ni dvakrat zvezno odvedljiva in $M_2$ ne obstaja. Pogoj izreka ni izpolnjen, zato izrek o tem primeru ne pove ničesar. Nasprotja ni.
5. Iz istega razloga Rungejeva ocena z imenovalcem $3$ tu napako podceni: da $\frac{0{,}65813 - 0{,}64328}{3} \approx 0{,}005$, prava napaka pa je $0{,}0085$.
6. (c) Vzamemo $x = u^2$, $dx = 2u\,du$. Dobimo $I = \int_0^1 u \cdot 2u\,du = \int_0^1 2u^2\,du$. Nova funkcija je polinom.
7. $S_2 = \frac{0{,}5}{3}(0 + 4 \cdot 0{,}5 + 2) = \frac{2}{3}$, kar je natančno, ker je Simpsonovo pravilo natančno do tretje stopnje.
8. Odgovor: napaka se zmanjša le približno $2{,}7$-krat, ker drugi odvod ob $0$ ni omejen; po zamenjavi $x = u^2$ Simpson z dvema pasovoma da točno vrednost $\frac{2}{3}$.

## Drugače: Uporaba v stroki

- **Varstvo pri delu.** Izpostavljenost plinu ali hrupu je integral po času. Merilnik na delavčevem ovratniku shranjuje odčitke, program jih sešteje po trapeznem pravilu in odmerek primerja z dovoljenim. Ker so razmiki včasih neenaki, sešteva pas za pasom.
- **Strojništvo.** Ploščina pod krivuljo sile v odvisnosti od raztezka je energija, ki jo preizkušanec vpije do loma. Preizkuševalni stroj zapiše več tisoč točk, zato zadošča trapezno pravilo.
- **Elektrotehnika.** Pametni števec iz vzorcev moči računa energijo, merilnik v električnem vozilu pa iz vzorcev toka naboj baterije. Majhna stalna napaka toka se pri dolgem integriranju nabira, zato se ocena naboja občasno popravi.
- **Finance.** Opcija je pravica do poznejšega nakupa ali prodaje po vnaprej določeni ceni. Njena vrednost je pričakovano izplačilo, preračunano na današnji dan, torej integral izplačila, pomnoženega z gostoto verjetnosti. Graf izplačila ima prelom, zato integral tam razdelijo na dva dela, da ostane vsak kos gladek.
- **Zvok in slika.** Glasnost odseka posnetka določa povprečje kvadrata signala, izračunano iz vzorcev, ki so že od začetka v enakih razmikih.

## Drugače: Korak za korakom s številkami

Energija žice iz uvoda z obema praviloma. Vrednosti množimo z utežmi in seštejemo:

| $i$ | $y_i$ | utež v $T_4$ | utež v $S_4$ |
|---|---|---|---|
| 0 | 0 | 1/2 | 1 |
| 1 | 6 | 1 | 4 |
| 2 | 10 | 1 | 2 |
| 3 | 12 | 1 | 4 |
| 4 | 12 | 1/2 | 1 |

1. Pasov je $n = 4$, korak je $h = \frac{4 - 0}{4} = 1$.
2. Trapezna vsota: $0 + 6 + 10 + 12 + 6 = 34$. Krat $h$ je to $T_4 = 34$, torej $34\,\mathrm{J}$.
3. Simpsonova vsota: $0 + 24 + 20 + 48 + 12 = 104$. Krat $\frac{h}{3}$ je to $S_4 \approx 34{,}67$, torej $34{,}67\,\mathrm{J}$.
4. Preizkus uteži: pri konstantni funkciji mora vsako pravilo dati dolžino intervala. Trapezne uteži: $\frac{1}{2} + 1 + 1 + 1 + \frac{1}{2} = 4$. Simpsonove: $\frac{1 + 4 + 2 + 4 + 1}{3} = 4$.
5. Ocena napake: s korakom $2$ je $T_2 = 2 \cdot \left(\frac{0 + 12}{2} + 10\right) = 32$, zato je Rungejeva ocena $\frac{34 - 32}{3} \approx 0{,}67$. Prišteta k $T_4$ da ravno Simpsonovo vrednost.

Za delavca v lakirnici isti račun pomeni odmerek $34{,}67\,\mathrm{mg \cdot h/m^3}$ oziroma povprečno koncentracijo $\frac{34{,}67}{4} \approx 8{,}67$ miligrama na kubični meter.

## Drugače: Bolj natančno

Zakaj ima Simpsonovo pravilo četrti in ne tretjega reda? Vzemimo en par pasov $[-h;\ h]$. Integral $\int_{-h}^{h} x^3\,dx$ je $0$, Simpsonova vsota $\frac{h}{3}(-h^3 + 0 + h^3)$ pa tudi. Kubični člen se torej zaradi simetrije izniči.

Naj bo $q$ polinom stopnje največ $3$, ki se z $f$ ujema v $-h$, $0$ in $h$, v $0$ pa ima enak tudi odvod. Kot pri napaki interpolacije z Rolleovim izrekom (ničla v $0$ šteje dvojno) dobimo

$$f(x) - q(x) = \frac{f^{(4)}(\xi_x)}{24}\,x^2 (x^2 - h^2)$$

Zmnožek $x^2(x^2 - h^2)$ na $[-h;\ h]$ ni pozitiven, njegov integral je $\frac{2h^5}{5} - \frac{2h^5}{3} = -\frac{4h^5}{15}$. Ker je Simpsonovo pravilo za $q$ natančno in ima $q$ v treh točkah enake vrednosti kot $f$, je napaka na paru pasov

$$-\frac{1}{24} \cdot \frac{4h^5}{15} f^{(4)}(\xi) = -\frac{h^5}{90} f^{(4)}(\xi)$$

Parov je $\frac{n}{2}$. Seštejemo jih po istem premisleku kot pri trapeznem pravilu in iz $nh = b - a$ dobimo faktor $\frac{b-a}{180}h^4$.

## Preveri se

? Tehnik pri šestih zaporednih urah zapiše koncentracijo plina ($6$ odčitkov, enaki razmiki) in uporabi trapezno pravilo. Kaj v njegovem računu pomeni $n$?
- Število odčitkov, torej $6$.
~ Odčitkov je $n + 1$. Kdor vzame $n = 6$, dobi prekratek korak.
+ Število pasov med odčitki, torej $5$.
- Število notranjih odčitkov, torej $4$.
~ Notranjih odčitkov je $n - 1$. V formuli imajo polno utež, vendar $n$ šteje pasove.
> Med šestimi točkami je pet presledkov. Korak je $h = \frac{b-a}{n}$, kjer je $n$ število pasov.

? Integral $\int_0^1 \frac{dx}{1+x}$ izračunamo na štiri načine. Brez natančnega računa, samo z ocenama napake, razvrsti približke od največje do najmanjše napake.
1. $T_2$
2. $T_4$
3. $S_2$
4. $S_4$
> Z $M_2 = 2$ in $M_4 = 24$ so ocene približno $0{,}042$; $0{,}010$; $0{,}0083$ in $0{,}0005$. Dejanske napake ($0{,}015$; $0{,}0039$; $0{,}0013$; $0{,}0001$) so v istem vrstnem redu.

? Funkcija je zelo gladka. Kaj se zgodi z napako Simpsonovega pravila, če korak zmanjšamo na tretjino?
- Zmanjša se približno $3$-krat.
~ Tako bi bilo, če bi bila napaka sorazmerna s $h$. Pri Simpsonu je sorazmerna s $h^4$.
- Zmanjša se približno $9$-krat.
~ To velja za trapezno pravilo, kjer je napaka sorazmerna s $h^2$.
- Zmanjša se približno $16$-krat.
~ Faktor $16$ velja za razpolovitev koraka, $2^4$. Tu korak delimo s $3$.
+ Zmanjša se približno $81$-krat.
> Napaka je sorazmerna s $h^4$, zato je faktor $3^4 = 81$.

? Na grafu je hitrost dostavnega robota, izmerjena vsako sekundo. Odčitaj vrednosti in s trapeznim pravilom izračunaj prevoženo pot v štirih sekundah (v metrih).
:::risba graf
opis: Pet izmerjenih hitrosti, povezanih z daljicami: ob času 0 je hitrost 2, ob 1 je 5, ob 2 je 6, ob 3 je 4 in ob 4 je 2.
x: 0 .. 5 | 1 | čas (s)
y: 0 .. 7 | 1 | hitrost (m/s)
črta: 0; 2 -> 1; 5 -> 2; 6 -> 3; 4 -> 4; 2 | modra
točka: 0; 2 | | nad | modra
točka: 1; 5 | | nad | modra
točka: 2; 6 | | nad | modra
točka: 3; 4 | | nad | modra
točka: 4; 2 | | nad | modra
:::
= 17 m | 0,05
~ 19 | Robnima hitrostma si dal polno utež. Vsaka meji le na en pas, zato štejeta polovično.
~ 15,2 | To je povprečje petih odčitkov, pomnoženo s $4$. Robna odčitka imata v njem preveliko težo.
~ 17,33 | To je Simpsonovo pravilo, naloga pa zahteva trapezno.
> $T_4 = 1 \cdot \left(\frac{2 + 2}{2} + 5 + 6 + 4\right) = 17$, torej $17\,\mathrm{m}$.

? Program je energijo (v kWh) najprej ocenil s $T_n = 20{,}4$, nato s polovičnim korakom s $T_{2n} = 20{,}1$. Z Rungejevo oceno napake izračunaj izboljšano vrednost energije.
= 20,0 kWh | 0,01
~ 20,2 | Popravek si prištel z napačnim predznakom. Razlika $T_{2n} - T_n$ je negativna, približki padajo.
~ 19,8 | Prištel si celo razliko $T_{2n} - T_n$. Preostala napaka je le njena tretjina.
~ 20,25 | Povprečje obeh vrednosti rezultat poslabša, saj je $T_n$ manj natančen.
> Popravek je $\frac{20{,}1 - 20{,}4}{3} = -0{,}1$, zato je izboljšana vrednost $20{,}1 - 0{,}1 = 20{,}0$.

:::simboli
a, b | meji integracijskega intervala | | |
n | število pasov | n = \frac{b-a}{h} | – | odčitkov je $n+1$
h | korak (širina pasu) | h = \frac{b-a}{n} | |
x | integracijska spremenljivka | | | v primerih raztezek, dolžina …
x_i, x_{i+1} | točki delitve intervala | x_i = a + ih | |
i | zaporedna številka točke | | – |
m, M | najmanjša in največja vrednost $f''$ na intervalu | | |
E, E_i | napaka pravila (skupna, na enem pasu) | E = \int_a^b f(x)\,dx - T_n | | v Primeru 3 je $E$ modul elastičnosti
s | razdalja od levega krajišča pasu | s = x - x_i | |
y_i, y_0, y_1, y_2, y_3, y_4, y_{n-1}, y_n | vrednosti funkcije v točkah delitve | y_i = f(x_i) | |
f | funkcija, ki jo integriramo | | |
p | interpolacijski polinom (premica ali parabola) | | |
q | pomožni polinom stopnje največ $3$ | | |
A, B, C | koeficienti parabole v izpeljavi | | |
T_n, T_{2n}, T_2, T_4 | približek po trapeznem pravilu | | | indeks je število pasov
S_n, S_{2n}, S_2, S_4, S_8 | približek po Simpsonovem pravilu | | | število pasov mora biti sodo
I | točna vrednost integrala | I = \int_a^b f(x)\,dx | |
K | konstanta pri vodilnem členu napake | | |
M_2 | zgornja meja za $\lvert f'' \rvert$ na intervalu | | |
M_4 | zgornja meja za $\lvert f^{(4)} \rvert$ na intervalu | | |
\xi, \xi_x | neka točka v intervalu | | |
P | verjetnost (v Primeru 2) | | – |
z | število standardnih odklonov | | – |
d | znak za diferencial v integralu | | |
e | osnova naravnega logaritma | | – | približno $2{,}718$
\pi | število pi | | – | približno $3{,}14159$
:::

<<RACUN
integral: 7*x-x^2 | x | 0 | 4 | 104/3
vrednost: 0/2+6+10+12+12/2 | 34
vrednost: (0+4*6+2*10+4*12+12)/3 | 34.67
integral: x*(x-h) | x | 0 | h | -h^3/6
integral: a*x^2+b*x+c | x | -h | h | 2*a*h^3/3+2*c*h
integral: x^2*(x^2-h^2) | x | -h | h | -4*h^5/15
vrednost: 0.5*((1.2+1.6)/2+2.0+3.6+2.8) | 4.9
vrednost: (1+4*exp(-1/32)+2*exp(-1/8)+4*exp(-9/32)+exp(-1/2))/12/sqrt(2*pi) | 0.34136
odvod: 2/(1+x)^3 | x | -6/(1+x)^4
vrednost: (1+4*(8/9+8/11+8/13+8/15)+2*(8/10+8/12+8/14)+1/2)/24 | 0.693155
integral: 1/(1+x) | x | 0 | 1 | ln(2)
vrednost: 52+(52-48)/3 | 53.33
integral: x*exp(-x) | x | 0 | 2 | 1-3*exp(-2)
odvod: (1-x)*exp(-x) | x | (x-2)*exp(-x)
odvod: (3-x)*exp(-x) | x | (x-4)*exp(-x)
vrednost: (4*0.5*exp(-0.5)+2*exp(-1)+4*1.5*exp(-1.5)+2*exp(-2))/6 | 0.593045
vrednost: 0.5/3*3.558269 | 0.593045
vrednost: (0.5*exp(-0.5)+exp(-1)+1.5*exp(-1.5)+exp(-2))/2 | 0.57059
integral: sqrt(x) | x | 0 | 1 | 2/3
vrednost: (1/2+sqrt(1/4)+sqrt(1/2)+sqrt(3/4))/4 | 0.64328
vrednost: (2+2)/2+5+6+4 | 17
vrednost: 20.1+(20.1-20.4)/3 | 20
>>
