---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V sestoju je 300 smrek. Premer debla na višini $1{,}3\,\mathrm{m}$ nad tlemi (prsni premer) izmeriš v nekaj sekundah, za višino pa potrebuješ višinomer, pogled na vrh in nekaj minut. Popisovalka zato pri vseh drevesih izmeri premer, višino pa le pri osmih:

| Premer [cm] | Višina [m] |
|---|---|
| 18 | 16 |
| 22 | 19 |
| 26 | 20 |
| 30 | 23 |
| 34 | 25 |
| 38 | 26 |
| 42 | 28 |
| 46 | 27 |

Kako visoka je smreka s premerom $40\,\mathrm{cm}$? Povprečje višin, $23\,\mathrm{m}$, je slab odgovor, saj velja za vse premere skupaj. Podatek o premeru je v tabeli, opisne statistike posamezne spremenljivke pa ga ne znajo uporabiti.

(Vsi podatki v tej lekciji so izmišljeni, da se dajo računati na roke. Velikosti so smiselne, sklepov o pravih gozdovih, potokih ali ljudeh pa iz njih ne delaj.)

## Razlaga

### Od dveh skupin do oblaka točk

Z znanim orodjem bi drevesa razdelili na tanka in debela ter primerjali povprečji: $19{,}5\,\mathrm{m}$ in $26{,}5\,\mathrm{m}$. Razlika je jasna, vendar smo drevesi s premeroma $18$ in $30\,\mathrm{cm}$ obravnavali enako, drevesi s $30$ in $34\,\mathrm{cm}$ pa kot različni. Meja med skupinama je naša izbira, ne lastnost gozda.

Namesto skupin narišemo **razsevni grafikon**: vsaka enota (drevo, vzorec, bolnik) je ena točka, na vodoravni osi je spremenljivka $x$, na navpični $y$.

:::risba graf
opis: Razsevni grafikon osmih smrek, premer od 18 do 46 cm in višina od 16 do 28 m. Točke se dvigajo od leve spodaj proti desni zgoraj in ležijo blizu premice. Zadnja točka, 46 cm in 27 m, je nižja od predzadnje.
x: 14 .. 50 | 4 | premer [cm]
y: 12 .. 32 | 4 | višina [m]
točka: 18; 16
točka: 22; 19
točka: 26; 20
točka: 30; 23
točka: 34; 25
točka: 38; 26
točka: 42; 28
točka: 46; 27
podnapis: Osem smrek (izmišljeni podatki)
:::

Preden karkoli izračunaš, na grafikonu preberi:

1. **Smer.** Ali $y$ z naraščajočim $x$ v povprečju raste ali pada?
2. **Oblika.** Ali se točke zbirajo okoli premice, krivulje ali v več gručah?
3. **Raztros.** Kako daleč od te črte so in ali je raztros povsod podoben?
4. **Posebneži.** Ali katera točka izstopa? Najprej preveri zapis in enoto, nato drevo.
5. **Razpon.** Pri katerih $x$ sploh imaš podatke? Tu od $18$ do $46\,\mathrm{cm}$.

### Pearsonov korelacijski koeficient

Pri kontingenčni tabeli smo merili povezanost dveh opisnih spremenljivk. Pri številskih gledamo, ali sta odmika od povprečij pri isti enoti istega predznaka. Označimo

$$S_{xy} = \sum_{i=1}^{n}(x_i - \bar x)(y_i - \bar y)$$

$$S_{xx} = \sum_{i=1}^{n}(x_i - \bar x)^2, \qquad S_{yy} = \sum_{i=1}^{n}(y_i - \bar y)^2$$

**Definicija.** Če je $S_{xx} > 0$ in $S_{yy} > 0$, je **Pearsonov korelacijski koeficient** vzorca

$$r = \frac{S_{xy}}{\sqrt{S_{xx}\,S_{yy}}}$$

Pri smrekah je $\bar x = 32$, $\bar y = 23$, $S_{xx} = 672$, $S_{yy} = 128$ in $S_{xy} = 284$, zato je $r = 284/\sqrt{672 \cdot 128} \approx 0{,}968$.

Lastnosti: $r$ nima enote in leži med $-1$ in $1$ (dokaz sledi). Če $x$ in $y$ zamenjaš, ostane enak. Ostane enak tudi, če centimetre pretvoriš v milimetre. Predznak pove smer, velikost pa, kako tesno se točke držijo **premice**.

Zato $r \approx 0$ ne pomeni »ni povezave«, temveč »ni linearnega trenda«. Rast rastlin je na primer pogosto največja pri srednji vlažnosti tal; če je krivulja simetrična grba in so izbrane vlažnosti simetrične okoli njenega vrha, je $r = 0$.

**Spearmanov koeficient** $r_S$ je Pearsonov koeficient **rangov**: vsako vrednost nadomestimo z njenim mestom po velikosti. Meri, ali $y$ z $x$ dosledno raste ali pada, tudi če po krivulji. Posamezna skrajna vrednost nanj praviloma vpliva manj. Če enakih vrednosti ni in je $d_i$ razlika rangov pri isti enoti, je

$$r_S = 1 - \frac{6\sum d_i^2}{n(n^2 - 1)}$$

### Premica skozi oblak

Korelacija pove, kako tesna je zveza, ne pa, kolikšno višino pričakujemo. Za to potrebujemo premico $\hat y = b_0 + b_1x$. Strešica pomeni napovedano vrednost.

**Definicija.** **Ostanek** je razlika med izmerjeno in napovedano vrednostjo, $e_i = y_i - \hat y_i$. **Regresijska premica** po metodi najmanjših kvadratov je premica z najmanjšo vsoto

$$\mathrm{SSE} = \sum_{i=1}^{n}(y_i - b_0 - b_1x_i)^2$$

:::risba graf
opis: Osem smrek in premica skozi povprečno točko (32; 23) z naklonom {k} m/cm. Navpične črtice od točk do premice so ostanki. Vsota njihovih kvadratov je {128-568*k+672*k*k:.1}. V aplikaciji se naklon spreminja z drsnikom; vsota je najmanjša pri naklonu približno 0,42.
x: 14 .. 50 | 4 | premer [cm]
y: 12 .. 34 | 4 | višina [m]
drsnik: k | 0,2 .. 0,7 | 0,02 | 0,3 | naklon v m/cm
f: 23 + k*(x-32) | modra debelo
črta: 18; 16 -> 18; 23 - 14*k | oranžna
črta: 22; 19 -> 22; 23 - 10*k | oranžna
črta: 26; 20 -> 26; 23 - 6*k | oranžna
črta: 30; 23 -> 30; 23 - 2*k | oranžna
črta: 34; 25 -> 34; 23 + 2*k | oranžna
črta: 38; 26 -> 38; 23 + 6*k | oranžna
črta: 42; 28 -> 42; 23 + 10*k | oranžna
črta: 46; 27 -> 46; 23 + 14*k | oranžna
točka: 18; 16
točka: 22; 19
točka: 26; 20
točka: 30; 23
točka: 34; 25
točka: 38; 26
točka: 42; 28
točka: 46; 27
podnapis: Naklon {k} m/cm, vsota kvadratov ostankov {128-568*k+672*k*k:.1}
:::

V aplikaciji premikaj naklon in išči najmanjšo vsoto, nato preveri z izrekom.

**Izrek.** Če je $S_{xx} > 0$, je SSE najmanjša natanko pri

$$b_1 = \frac{S_{xy}}{S_{xx}}, \qquad b_0 = \bar y - b_1\bar x$$

Pri $S_{yy} > 0$ je najmanjša vrednost $\mathrm{SSE} = S_{yy}(1 - r^2)$.

**Dokaz.** Zapišimo $u_i = x_i - \bar x$, $v_i = y_i - \bar y$ in $c = \bar y - b_0 - b_1\bar x$. Ostanek je $v_i - b_1u_i + c$. Vsoti $\sum u_i$ in $\sum v_i$ sta $0$, zato po kvadriranju dobimo

$$\mathrm{SSE} = S_{yy} - 2b_1S_{xy} + b_1^2S_{xx} + nc^2$$

Zadnji člen je najmanjši pri $c = 0$, torej gre premica skozi točko $(\bar x, \bar y)$. Ostalo dopolnimo do kvadrata:

$$\mathrm{SSE} = S_{xx}\left(b_1 - \frac{S_{xy}}{S_{xx}}\right)^2 + S_{yy} - \frac{S_{xy}^2}{S_{xx}}$$

Oklepaj je $0$ pri navedenem $b_1$. Preostanek je $S_{yy}(1 - r^2)$. ∎

Iz izreka preberemo še dvoje. Vsota kvadratov ni negativna, zato je $|r| \le 1$; enakost velja natanko tedaj, ko vse točke ležijo na poševni premici. Število $r^2$ pa je delež, za katerega se vsota kvadratov zmanjša, če namesto povprečja $\bar y$ uporabimo premico. Imenuje se **determinacijski koeficient** in ga pogosto pišemo $R^2$.

Pri smrekah je $b_1 = 284/672 \approx 0{,}423$ in $b_0 = 23 - 0{,}4226 \cdot 32 \approx 9{,}48$:

$$\hat y = 9{,}48 + 0{,}423\,x$$

($x$ v centimetrih, $\hat y$ v metrih). Za $40\,\mathrm{cm}$ napovemo približno $26{,}4\,\mathrm{m}$.

**Kako preberemo koeficienta.** Naklon ima enoto: drevesi, ki se v premeru razlikujeta za $1\,\mathrm{cm}$, se v višini *v povprečju* razlikujeta za $0{,}42\,\mathrm{m}$. O tem, za koliko bo *isto* drevo zraslo, ko se bo odebelilo za centimeter, enkratna meritev osmih različnih dreves ne pove neposredno. Začetna vrednost $9{,}48\,\mathrm{m}$ bi bila višina drevesa s premerom nič. To je zunaj podatkov in nima pomena; premico samo postavi na pravo višino.

| | Korelacija | Regresija |
|---|---|---|
| vlogi | enaki | različni |
| rezultat | $r$ | premica |
| enota | ne | da |
| pove | kako tesno | koliko |

Pri regresiji $y$ napovedujemo iz $x$, zato vlog ne smemo zamenjati. Zveza med rezultatoma je $b_1 = r\,\sqrt{S_{yy}/S_{xx}}$.

### Kako negotova je premica

Drugih osem smrek bi dalo malo drugačno premico. Da negotovost izračunamo, potrebujemo model:

$$Y_i = \beta_0 + \beta_1x_i + \varepsilon_i$$

Grški črki sta neznana koeficienta populacije, $b_0$ in $b_1$ sta njuni oceni. Predpostavimo:

- povprečje $y$ se z $x$ spreminja **linearno**;
- odmiki $\varepsilon_i$ so med seboj **neodvisni**;
- njihova pričakovana vrednost je $0$, standardni odklon $\sigma$ pa pri vseh $x$ **enak**;
- odmiki so **normalni** (za sklepe o naklonu pomembno predvsem pri majhnem $n$, za napoved ene enote pri vsakem).

$\sigma$ ocenimo s **standardnim odklonom ostankov**. Delimo z $n - 2$, ker smo iz podatkov ocenili dva koeficienta:

$$s = \sqrt{\frac{\mathrm{SSE}}{n - 2}}$$

**Izrek.** Pri prvih treh predpostavkah je $E(b_1) = \beta_1$ in $D(b_1) = \sigma^2/S_{xx}$. Če veljajo vse štiri, ima $(b_1 - \beta_1)/\mathrm{SE}(b_1)$ Studentovo porazdelitev z $n - 2$ prostostnimi stopnjami, kjer je **standardna napaka** naklona

$$\mathrm{SE}(b_1) = \frac{s}{\sqrt{S_{xx}}}$$

**Izpeljava prvega dela.** Ker je $\sum u_i = 0$, je $b_1 = \sum u_iY_i/S_{xx}$. V to vstavimo model: konstanta $\beta_0$ odpade, $\sum u_ix_i = S_{xx}$, zato je $b_1 = \beta_1 + \sum u_i\varepsilon_i/S_{xx}$. Pričakovana vrednost drugega člena je $0$. Odmiki so neodvisni, zato se disperzije seštejejo: $\sigma^2\sum u_i^2/S_{xx}^2 = \sigma^2/S_{xx}$. Drugi del izreka navedemo brez dokaza. ∎

Interval zaupanja za naklon je $b_1 \pm t_{n-2}\,\mathrm{SE}(b_1)$; tu $t_{n-2}$ pomeni kvantil za izbrano zaupanje, pri $95\,\%$ torej $t_{n-2;\,0{,}975}$. Domnevo $H_0\colon \beta_1 = 0$ (»linearnega trenda ni«) preizkusimo s $t = b_1/\mathrm{SE}(b_1)$. Zavrnemo jo, če je $|t|$ večji od kvantila $t_{n-2}$; pri $\alpha = 0{,}05$ je to $t_{n-2;\,0{,}975}$.

Pri smrekah je $\mathrm{SSE} = 128 - 284^2/672 \approx 7{,}98$, $s = \sqrt{7{,}98/6} \approx 1{,}15\,\mathrm{m}$ in $\mathrm{SE}(b_1) = 1{,}153/\sqrt{672} \approx 0{,}0445$. Kvantil je $t_{6;\,0{,}975} = 2{,}447$, zato je $95$-odstotni interval za naklon $0{,}423 \pm 0{,}109$, torej od $0{,}31$ do $0{,}53\,\mathrm{m/cm}$.

:::premisli
Dve skupini v istem sestoju izmerita po 20 smrek. Prva izbere premere od 28 do 36 cm, druga od 15 do 55 cm. Raztros višin okoli iste premice je pri obeh enak. Katera skupina bo naklon določila natančneje in kateri bo praviloma večji korelacijski koeficient?
---
Obakrat druga. Njeni premeri so bolj razpršeni, zato je vsota kvadratov njihovih odmikov od povprečja, $S_{xx}$, večja in standardna napaka $s/\sqrt{S_{xx}}$ manjša. Večji je tudi del razlik v višini, ki ga pojasni premica, zato je $r$ praviloma večji. Koeficient $r$ torej ni lastnost drevesne vrste, odvisen je tudi od razpona, ki smo ga izbrali. Pogoj je, da zveza po vsem širšem razponu ostane linearna.
:::

### Dva različna pasova

Pri izbranem $x_0$ lahko sprašujemo dvoje. Kolikšno je **povprečje** višin vseh dreves s tem premerom? In kolikšna bo višina **enega** novega drevesa? Napoved je ista, negotovost ne:

$$\hat y_0 \pm t_{n-2}\,s\sqrt{\frac{1}{n} + \frac{(x_0 - \bar x)^2}{S_{xx}}}$$

$$\hat y_0 \pm t_{n-2}\,s\sqrt{1 + \frac{1}{n} + \frac{(x_0 - \bar x)^2}{S_{xx}}}$$

Prvi je **interval zaupanja za povprečje**, drugi **napovedni interval**. Enica pod korenom je lastni raztros novega drevesa. Z večjim vzorcem se prvi interval oža proti nič, drugi ne pade pod približno $\pm 2\sigma$.

:::risba graf
opis: Regresijska premica za osem smrek z dvema pasovoma med 18 in 46 cm. Ožji pas, črtkan, je 95-odstotni interval zaupanja za povprečje: pri 32 cm je polovična širina 1,0 m, na robovih 1,8 m. Širši pas, siv, je napovedni interval za eno drevo: polovična širina je od 3,0 do 3,4 m. Vse točke so v širšem pasu.
x: 14 .. 50 | 4 | premer [cm]
y: 12 .. 34 | 4 | višina [m]
f: 9,476 + 0,42262*x | modra debelo | 18 .. 46
f: 9,476 + 0,42262*x + 2,821*sqrt(0,125 + (x-32)^2/672) | oranžna črtkano | 18 .. 46
f: 9,476 + 0,42262*x - 2,821*sqrt(0,125 + (x-32)^2/672) | oranžna črtkano | 18 .. 46
f: 9,476 + 0,42262*x + 2,821*sqrt(1,125 + (x-32)^2/672) | siva | 18 .. 46
f: 9,476 + 0,42262*x - 2,821*sqrt(1,125 + (x-32)^2/672) | siva | 18 .. 46
točka: 18; 16
točka: 22; 19
točka: 26; 20
točka: 30; 23
točka: 34; 25
točka: 38; 26
točka: 42; 28
točka: 46; 27
podnapis: Črtkano: povprečje dreves; sivo: eno novo drevo
:::

Za $x_0 = 40\,\mathrm{cm}$ dobimo $26{,}4 \pm 1{,}3\,\mathrm{m}$ za povprečje in $26{,}4 \pm 3{,}1\,\mathrm{m}$ za posamezno smreko. Oba pasova sta najožja pri $\bar x$.

### Ostanki pokažejo, kar premica skrije

Ostanke narišemo proti $x$. Če je model primeren, vidimo vodoraven oblak brez vzorca.

:::risba graf
opis: Ostanki osmih smrek proti premeru. Od leve proti desni so −1,1; 0,2; −0,5; 0,8; 1,2; 0,5; 0,8 in −1,9 m. Na obeh koncih so negativni, v sredini večinoma pozitivni.
x: 14 .. 50 | 4 | premer [cm]
y: -3 .. 3 | 1 | ostanek [m]
črta: 14; 0 -> 50; 0 | siva
točka: 18; -1,08
točka: 22; 0,23
točka: 26; -0,46
točka: 30; 0,85
točka: 34; 1,15
točka: 38; 0,46
točka: 42; 0,77
točka: 46; -1,92
podnapis: Ostanki premice za smreke
:::

Konca sta spodaj, sredina zgoraj: to je lahko sled ukrivljenosti. Osem dreves je za sodbo premalo, a namig je smiseln, ker se višinska rast debelih dreves umiri, debelitev pa nadaljuje. Lijak, ki se odpira proti desni, bi opozoril na neenak raztros. Včasih pomaga **transformacija**: zveza $y = Cx^p$ (pri $C, x > 0$) postane z logaritmiranjem premica, $\log y = \log C + p\log x$.

### Pasti terenskih podatkov

**Združene skupine.** Na vsakem od dveh rastišč smo izbrali tri ploskve ter na vsaki izmerili gostoto dreves in njihov povprečni premer.

:::risba graf
opis: Šest ploskev. Revno rastišče: gostote 4, 5, 6 sto dreves na hektar in premeri 20, 18, 16 cm. Rodovitno rastišče: gostote 8, 9, 10 in premeri 30, 28, 26 cm. V vsaki skupini premer z gostoto pada, skupna črtkana premica pa raste.
x: 3 .. 11 | 1 | gostota [100/ha]
y: 12 .. 34 | 4 | premer [cm]
f: 10 + 13/7*x | siva črtkano | 3 .. 11
črta: 4; 20 -> 6; 16 | oranžna
črta: 8; 30 -> 10; 26 | modra
točka: 4; 20
točka: 5; 18
točka: 6; 16
točka: 8; 30
točka: 9; 28
točka: 10; 26
napis: 5,2; 14 | revno | sredina
napis: 9,4; 32 | rodovitno | sredina
napis: 3,3; 24 | vse skupaj | desno
črta: 5; 23,2 -> 6; 21,4 | siva
podnapis: Skupni trend je nasproten trendu na vsakem rastišču
:::

:::premisli
Na revnem in na rodovitnem rastišču imajo gostejši sestoji tanjša drevesa ($r = -1$ na vsakem). Ko združimo vse ploskve, dobimo $r \approx 0{,}76$. Od kod pozitivna korelacija in katero število bi uporabil pri odločanju o redčenju?
---
Rodovitnost je **moteča spremenljivka**: na teh ploskvah je na boljšem rastišču dreves več in so tudi debelejša. Skupni $r$ zato meri predvsem razliko med rastiščema. Pri redčenju ostanemo na istem rastišču, zato je pomembnejši odnos znotraj rastišča. Pojavu, pri katerem se smer ob združitvi obrne, pravimo Simpsonov paradoks.
:::

**Povezane meritve.** Deset vej istega drevesa ni deset neodvisnih dreves. Podobno velja za sosednje točke na transektu ali več pregledov istega bolnika. Če jih štejemo kot neodvisne, je standardna napaka navadno prenizka. Analiziraj povprečje drevesa ali uporabi model, ki povezanost upošteva.

**Vzročnost.** Tudi tesna korelacija je lahko posledica obratne smeri ali skupnega vzroka. Močnejši sklep omogoči poskus, v katerem $x$ določimo mi, enotam pa ga dodelimo naključno.

## Rešeni primeri

### Primer 1 (lažji): gostota in trdnost lesa

Pet preskušancev smrekovega lesa ima gostote $380$; $410$; $440$; $470$; $500\,\mathrm{kg/m^3}$ in upogibne trdnosti $62$; $70$; $71$; $80$; $82\,\mathrm{MPa}$. Izračunaj $r$ in regresijsko premico. Koliko napoveš pri $450\,\mathrm{kg/m^3}$?

**Podatki:** $x$: $380$; $410$; $440$; $470$; $500$ (kg/m³), $y$: $62$; $70$; $71$; $80$; $82$ (MPa), $n = 5$, $x_0 = 450\,\mathrm{kg/m^3}$
**Iščemo:** $r$, $b_1$, $b_0$, $\hat y_0$

:::formula
$r = \dfrac{S_{xy}}{\sqrt{S_{xx}S_{yy}}}$, $\quad b_1 = \dfrac{S_{xy}}{S_{xx}}$, $\quad b_0 = \bar y - b_1\bar x$
:::

**Rešitev:**

1. Povprečji: $\bar x = 440$, $\bar y = 73$. Odmiki $x$ so $-60$, $-30$, $0$, $30$, $60$, odmiki $y$ pa $-11$, $-3$, $-2$, $7$, $9$. Vsaka vrsta se sešteje v $0$, kar je dobra kontrola.
2. $S_{xx} = 3600 + 900 + 0 + 900 + 3600 = 9000$.
3. $S_{yy} = 121 + 9 + 4 + 49 + 81 = 264$.
4. $S_{xy} = 660 + 90 + 0 + 210 + 540 = 1500$.
5. $r = 1500/\sqrt{9000 \cdot 264} \approx 0{,}973$.
6. $b_1 = 1500/9000 \approx 0{,}167$ (MPa na kg/m³), $b_0 = 73 - 440/6 \approx -0{,}33\,\mathrm{MPa}$.
7. $\hat y_0 = 73 + \frac{1}{6} \cdot (450 - 440) \approx 74{,}7\,\mathrm{MPa}$, ker gre premica skozi $(\bar x, \bar y)$.
8. Odgovor: zveza je v vzorcu tesna in naraščajoča, pri $450\,\mathrm{kg/m^3}$ napovemo približno $74{,}7\,\mathrm{MPa}$. Majhen naklon $0{,}167$ ne pomeni šibke zveze; njegova velikost je odvisna od enot.

### Primer 2: svinec v potoku

Pod opuščenim rudnikom vzorčijo sediment potoka:

| Razdalja [km] | Svinec [mg/kg] |
|---|---|
| 0,5 | 820 |
| 1 | 460 |
| 2 | 250 |
| 4 | 140 |
| 8 | 150 |
| 16 | 60 |

Pearsonov koeficient je $-0{,}69$. Izračunaj Spearmanov koeficient in pojasni razliko. Kako bi zvezo opisal s premico?

**Podatki:** $n = 6$ parov iz tabele, $r = -0{,}69$; za $\log_{10}$ obeh količin: povprečji $0{,}4515$ in $2{,}3458$, $S_{xx} = 1{,}586$, $S_{xy} = -1{,}112$, $S_{yy} = 0{,}817$
**Iščemo:** $r_S$, primerno transformacijo in napoved

:::formula
$r_S = 1 - \dfrac{6\sum d_i^2}{n(n^2 - 1)}$, $\quad y = Cx^p \Rightarrow \log y = \log C + p\log x$
:::

**Rešitev:**

1. Rangi razdalje so $1$, $2$, $3$, $4$, $5$, $6$. Rangi svinca od najmanjšega so $6$, $5$, $4$, $2$, $3$, $1$.
2. Razlike so $-5$, $-3$, $-1$, $2$, $2$, $5$, zato je $\sum d_i^2 = 25 + 9 + 1 + 4 + 4 + 25 = 68$.
3. $r_S = 1 - \dfrac{6 \cdot 68}{6 \cdot 35} \approx -0{,}943$.
4. Svinec z razdaljo skoraj dosledno pada, a ne po premici: najprej strmo, nato počasi. Range to ne moti, Pearsonov koeficient pa meri odstopanje od premice.
5. Po logaritmiranju je $r = -1{,}112/\sqrt{1{,}586 \cdot 0{,}817} \approx -0{,}977$. Eksponent je $p = -1{,}112/1{,}586 \approx -0{,}70$.
6. $\log_{10}C = 2{,}3458 + 0{,}701 \cdot 0{,}4515 \approx 2{,}662$, zato je $C \approx 460$ in $\hat y \approx 460\,x^{-0{,}70}$ ($x$ v km, $\hat y$ v mg/kg).
7. Odgovor: $r_S \approx -0{,}94$; zvezo bolje opiše potenčna funkcija. Ob podvojeni razdalji se napovedana vsebnost pomnoži z $2^{-0{,}70} \approx 0{,}62$, torej se zmanjša za približno $38\,\%$.

### Primer 3 (izpitna raven): rastna doba bukve

Na $12$ ploskvah med $300$ in $1500\,\mathrm{m}$ nadmorske višine so določili dolžino rastne dobe bukve (dnevi od olistanja do rumenenja). Višina $x$ je v stotinah metrov. Povzetek: $\bar x = 9{,}0$, $\bar y = 152$, $S_{xx} = 160$, $S_{yy} = 2000$, $S_{xy} = -512$. (a) Izračunaj $r$ in premico. (b) Določi $95$-odstotni interval zaupanja za naklon in preizkusi $H_0\colon \beta_1 = 0$. (c) Za ploskev na $1200\,\mathrm{m}$ izračunaj napovedni interval. (d) Ali smeš napovedati rastno dobo na $2300\,\mathrm{m}$?

**Podatki:** $n = 12$, $\bar x = 9{,}0$, $\bar y = 152$, $S_{xx} = 160$, $S_{yy} = 2000$, $S_{xy} = -512$, $x_0 = 12$, $t_{10;\,0{,}975} = 2{,}228$
**Iščemo:** $r$, $b_0$, $b_1$, interval za $\beta_1$, izid preizkusa, napovedni interval pri $x_0$

:::formula
$\mathrm{SSE} = S_{yy} - \dfrac{S_{xy}^2}{S_{xx}}$, $\quad s = \sqrt{\dfrac{\mathrm{SSE}}{n-2}}$, $\quad \mathrm{SE}(b_1) = \dfrac{s}{\sqrt{S_{xx}}}$

$\hat y_0 \pm t_{n-2}\,s\sqrt{1 + \dfrac{1}{n} + \dfrac{(x_0 - \bar x)^2}{S_{xx}}}$
:::

**Rešitev:**

1. (a) $r = -512/\sqrt{160 \cdot 2000} \approx -0{,}905$.
2. $b_1 = -512/160 = -3{,}2$ in $b_0 = 152 + 3{,}2 \cdot 9 = 180{,}8$. Na vsakih $100\,\mathrm{m}$ višje je rastna doba v povprečju $3{,}2$ dneva krajša.
3. (b) $\mathrm{SSE} = 2000 - 512^2/160 = 361{,}6$, zato je $s = \sqrt{361{,}6/10} \approx 6{,}01$ dneva.
4. $\mathrm{SE}(b_1) = 6{,}013/\sqrt{160} \approx 0{,}475$. Interval je $-3{,}2 \pm 2{,}228 \cdot 0{,}4754$, torej $-3{,}2 \pm 1{,}06$: od $-4{,}26$ do $-2{,}14$ dneva na $100\,\mathrm{m}$.
5. $t = -3{,}2/0{,}4754 \approx -6{,}73$. Ker je $|t| > 2{,}228$, $H_0$ zavrnemo pri $\alpha = 0{,}05$. Isto pove interval, ki ne vsebuje $0$.
6. (c) $\hat y_0 = 180{,}8 - 3{,}2 \cdot 12 = 142{,}4$ dneva. Koren je $\sqrt{1 + 1/12 + 9/160} \approx 1{,}0675$, polovična širina $2{,}228 \cdot 6{,}013 \cdot 1{,}0675 \approx 14{,}3$ dneva.
7. (d) Ne. Podatki segajo do $1500\,\mathrm{m}$. Ali se linearni trend nadaljuje, iz njih ne vemo, poleg tega bukev na taki višini morda sploh ne raste.
8. Odgovor: $\hat y = 180{,}8 - 3{,}2x$, $r \approx -0{,}91$, naklon je značilno različen od nič. Za posamezno ploskev na $1200\,\mathrm{m}$ napovemo od $128$ do $157$ dni.

### Primer 4 – zdaj ti: eno drevo

K osmim smrekam iz uvoda dodaš deveto, s premerom $68\,\mathrm{cm}$ in višino $14\,\mathrm{m}$. Kaj se zgodi z $r$?

**Podatki:** osem smrek z $\bar x = 32$, $\bar y = 23$, $S_{xx} = 672$, $S_{yy} = 128$, $S_{xy} = 284$; nova točka $(68; 14)$
**Iščemo:** nova $\bar x$, $\bar y$ in $r$

:::formula
$S_{xy} = \sum x_iy_i - n\,\bar x\,\bar y$, $\quad S_{xx} = \sum x_i^2 - n\,\bar x^2$
:::

**Rešitev:**

1. Novi povprečji: $\bar x = (256 + 68)/9 = 36$ in $\bar y = (184 + 14)/9 = 22$.
2. Iz starih vsot dobimo $\sum x_iy_i = 284 + 8 \cdot 32 \cdot 23 = 6172$ in $\sum x_i^2 = 672 + 8 \cdot 32^2 = 8864$.
3. Novi vrednosti: $S_{xx} = 8864 + 68^2 - 9 \cdot 36^2 = 1824$ in podobno $S_{yy} = 200$.
4. Naprej sam: izračunaj $S_{xy}$ in $r$. Nato razmisli, kaj bi s tem drevesom naredil.

:::premisli
Osem smrek ima med premerom in višino korelacijo $0{,}97$. Dodamo deveto, zelo debelo ($68\,\mathrm{cm}$) in le $14\,\mathrm{m}$ visoko; korelacija pade skoraj na nič. Ali smemo to drevo izbrisati?
---
$S_{xy} = 6172 + 68 \cdot 14 - 9 \cdot 36 \cdot 22 = -4$, zato je $r = -4/\sqrt{1824 \cdot 200} \approx -0{,}007$. Ena točka daleč od $\bar x$ lahko premico močno pritegne. Brisanje samo zato, ker točka kvari rezultat, ni dopustno. Preveri zapis in drevo. Če je vrh odlomljen, naša vprašanja pa zadevajo nepoškodovana drevesa, ga lahko izločimo s pravilom, ki velja za vsa drevesa, in to v poročilu navedemo. Sicer poročamo oba izračuna.
:::

V skici deveto smreko premikaš po razsevnem grafikonu, premica prvotnih osmih pa ostane narisana. Najprej napovej: kaj bi se zgodilo z naklonom in z $r$, če bi bila smreka, visoka $14\,\mathrm{m}$, debela le $32\,\mathrm{cm}$, torej ravno toliko kot povprečna? Nato jo postavi tja in jo pri isti višini počasi vleci proti $68\,\mathrm{cm}$. Primerjaj še, kako se odzove Spearmanov koeficient.

:::skica deveta-smreka/vzvod
opis: Interaktivna skica. Razsevni grafikon osmih smrek s prvotno premico in deveta smreka, ki jo učenec premika. Na začetku je deveta v povprečni točki, 32 cm in 23 m: premici se ujemata, r je 0,968, naklon 0,423. Pri 32 cm in 14 m se premica le spusti, naklon ostane 0,423, r pade na 0,775. Pri 68 cm in 14 m je premica skoraj vodoravna, r je −0,007, Spearmanov koeficient pa 0,383.
:::

## Pogoste napake

- **»$r = 0{,}9$ je strma premica.«** Strmino pove $b_1$, ki je odvisen od enot. Točke tik ob skoraj vodoravni premici imajo lahko $r$ blizu $1$.
- **»$r = 0{,}5$ pojasni polovico.«** Delež pove $r^2 = 0{,}25$, torej četrtina.
- **Majhna $p$-vrednost kot močna zveza.** Pri $n = 400$ je pri $\alpha = 0{,}05$ značilen že $|r| \approx 0{,}10$, ki pojasni $1\,\%$ razlik. Vedno poročaj $r$ ali $b_1$ z intervalom in $n$.
- **Interval za povprečje namesto za eno drevo.** Ožji pas ne zajame $95\,\%$ dreves. Za posamezno enoto uporabi napovednega, z enico pod korenom.
- **Ekstrapolacija.** Premica smrek pri $x = 0$ napove $9{,}5\,\mathrm{m}$ visoko drevo brez debla. Napoveduj znotraj izmerjenega razpona.

## Povzetek

- **Razsevni grafikon** pride pred računom: smer, oblika, raztros, posebneži, razpon.
- **Pearsonov koeficient** meri tesnost linearne zveze, od $-1$ do $1$:

$$r = \frac{S_{xy}}{\sqrt{S_{xx}S_{yy}}}$$

- **Spearmanov koeficient** je Pearsonov koeficient rangov; zazna tudi ukrivljen, a dosleden trend.
- **Regresijska premica** ima najmanjšo vsoto kvadratov ostankov in gre skozi $(\bar x, \bar y)$:

$$b_1 = \frac{S_{xy}}{S_{xx}}, \qquad b_0 = \bar y - b_1\bar x$$

- **Determinacijski koeficient** $r^2$ je delež vsote kvadratov, ki ga pojasni premica.
- **Negotovost naklona** je manjša pri manjšem raztrosu in širšem razponu $x$:

$$\mathrm{SE}(b_1) = \frac{s}{\sqrt{S_{xx}}}$$

- **Napovedni interval** za eno enoto je širši od intervala za povprečje.
- **Korelacija** sama ne dokaže vzroka.

## Za izpit

Znati moraš povedati:

- definiciji Pearsonovega in Spearmanovega koeficienta ter kdaj uporabiš katerega;
- izrek o regresijski premici z dokazom in iz njega $|r| \le 1$ ter pomen $r^2$;
- predpostavke linearnega modela in kako jih preveriš z ostanki;
- izpeljavo $D(b_1) = \sigma^2/S_{xx}$ in posledico za načrt vzorčenja;
- razliko med intervalom zaupanja za povprečje in napovednim intervalom;
- vsaj tri razloge, zakaj korelacija v terenskih podatkih zavaja.

### Naloga 1

V vrtini so na sedmih globinah izmerili poroznost glinavca. Globina $x$ je v stotinah metrov: $1$, $2$, $3$, $4$, $5$, $6$, $7$; poroznost $y$ v odstotkih: $34$, $31$, $30$, $26$, $25$, $21$, $22$. (a) Izračunaj regresijsko premico, $r$ in delež pojasnjene variabilnosti. (b) Določi $95$-odstotni interval zaupanja za naklon ($t_{5;\,0{,}975} = 2{,}571$). (c) Za globino $450\,\mathrm{m}$ izračunaj interval zaupanja za povprečje in napovedni interval. (d) Pri kateri globini premica napove poroznost $0$? Presodi.

**Rešitev:**

1. $\bar x = 4$, $\bar y = 189/7 = 27$. Odmiki $x$: $-3$ do $3$; odmiki $y$: $7$, $4$, $3$, $-1$, $-2$, $-6$, $-5$.
2. $S_{xx} = 28$, $S_{yy} = 49 + 16 + 9 + 1 + 4 + 36 + 25 = 140$, $S_{xy} = -21 - 8 - 3 + 0 - 2 - 12 - 15 = -61$.
3. (a) $b_1 = -61/28 \approx -2{,}179$, $b_0 = 27 + 4 \cdot 61/28 \approx 35{,}71$. Premica je $\hat y = 35{,}71 - 2{,}179x$.
4. $r = -61/\sqrt{28 \cdot 140} \approx -0{,}974$ in $r^2 \approx 0{,}949$. Premica pojasni $94{,}9\,\%$ vsote kvadratov.
5. (b) $\mathrm{SSE} = 140 - 61^2/28 \approx 7{,}107$, $s = \sqrt{7{,}107/5} \approx 1{,}192$, $\mathrm{SE}(b_1) = 1{,}192/\sqrt{28} \approx 0{,}2253$.
6. Interval je $-2{,}179 \pm 2{,}571 \cdot 0{,}2253$, torej od $-2{,}76$ do $-1{,}60$ odstotne točke na $100\,\mathrm{m}$.
7. (c) $\hat y_0 = 35{,}714 - 2{,}1786 \cdot 4{,}5 \approx 25{,}9$. Za povprečje je koren $\sqrt{1/7 + 0{,}25/28} \approx 0{,}3896$ in polovična širina $2{,}571 \cdot 1{,}192 \cdot 0{,}3896 \approx 1{,}19$.
8. Za posamezno meritev je koren $\sqrt{1 + 1/7 + 0{,}25/28} \approx 1{,}0732$ in polovična širina $2{,}571 \cdot 1{,}192 \cdot 1{,}0732 \approx 3{,}29$.
9. (d) $x = 35{,}714/2{,}1786 \approx 16{,}4$, torej $1640\,\mathrm{m}$. To je ekstrapolacija daleč zunaj razpona. Pod njo bi premica napovedala negativno poroznost, zato linearni model tam ne more veljati; smiselnejša je krivulja, ki se ničli le približuje, na primer eksponentna.
10. Odgovor: poroznost pada za približno $2{,}2$ odstotne točke na $100\,\mathrm{m}$. Na $450\,\mathrm{m}$ pričakujemo povprečje od $24{,}7$ do $27{,}1\,\%$, posamezno meritev pa od $22{,}6$ do $29{,}2\,\%$. Meritve iste vrtine so lahko med seboj odvisne; tedaj so ti intervali navadno preozki.

### Naloga 2

a) Definiraj Pearsonov koeficient vzorca in dokaži, da je $|r| \le 1$. Kdaj velja enakost? b) Pokaži, da je testna statistika za $H_0\colon \beta_1 = 0$ enaka

$$t = \frac{r\sqrt{n - 2}}{\sqrt{1 - r^2}}$$

c) Utemelji, ali drži: »Če je $r = 0$, sta količini nepovezani.«

**Rešitev:**

1. a) Pri $S_{xx}, S_{yy} > 0$ je $r = S_{xy}/\sqrt{S_{xx}S_{yy}}$. Za vsako število $b$ je
   $$0 \le \sum(v_i - bu_i)^2 = S_{yy} - 2bS_{xy} + b^2S_{xx}$$
   kjer sta $u_i$ in $v_i$ odmika od povprečij.
2. Vstavimo $b = S_{xy}/S_{xx}$ in dobimo $0 \le S_{yy} - S_{xy}^2/S_{xx} = S_{yy}(1 - r^2)$. Ker je $S_{yy} > 0$, je $r^2 \le 1$.
3. Enakost velja natanko tedaj, ko je vsota kvadratov $0$, torej $v_i = bu_i$ za vse $i$: točke ležijo na eni premici. Ta ni vodoravna, ker je $S_{yy} > 0$.
4. b) $t = \dfrac{b_1}{s/\sqrt{S_{xx}}}$, kjer je $b_1 = r\sqrt{S_{yy}/S_{xx}}$ in $s = \sqrt{S_{yy}(1 - r^2)/(n - 2)}$. Vstavimo; $S_{xx}$ in $S_{yy}$ se pokrajšata in ostane navedeni izraz (za $|r| < 1$).
5. Preizkusa »naklon je nič« in »korelacija je nič« sta torej isti račun.
6. c) Ne drži. Točke $(-2; 4)$, $(-1; 1)$, $(0; 0)$, $(1; 1)$, $(2; 4)$ ležijo na paraboli $y = x^2$, $y$ je z $x$ povsem določen. Povprečji sta $0$ in $2$, $S_{xy} = -4 + 1 + 0 - 1 + 4 = 0$, zato je $r = 0$. Koeficient zazna linearni trend, ne vsake povezave.

### Naloga 3

V $40$ potokih so izmerili koncentracijo nitrata in prešteli vrste enodnevnic. Dobili so $r = -0{,}42$. V poročilu piše: (1) »Povezava je statistično značilna.« (2) »Nitrat pojasni $42\,\%$ razlik v številu vrst.« (3) »Če nitrat zmanjšamo, se bo število vrst povečalo.« (4) »Ker je $p < 0{,}01$, je povezava močna.« Presodi vsako trditev ($\alpha = 0{,}05$, $t_{38;\,0{,}975} = 2{,}024$, $t_{38;\,0{,}995} = 2{,}712$). Kolikšen $|r|$ je pri $n = 40$ najmanj potreben za značilnost?

**Rešitev:**

1. (1) $t = -0{,}42 \cdot \sqrt{38}/\sqrt{1 - 0{,}42^2} \approx -2{,}85$. Ker je $2{,}85 > 2{,}024$, je povezava značilna, če so potoki neodvisne enote in so predpostavke vsaj približno izpolnjene. Potoki istega porečja morda niso neodvisni.
2. (2) Napačno. Delež je $r^2 = 0{,}42^2 \approx 0{,}18$, torej približno $18\,\%$.
3. (3) Iz teh podatkov ne sledi. Potoki z več nitrata so lahko tudi toplejši, bolj osončeni ali regulirani; vsak od teh dejavnikov lahko vpliva na enodnevnice. Napoved ukrepa zahteva poskus ali primerjavo, ki moteče spremenljivke upošteva.
4. (4) $|t| > 2{,}712$, zato $p < 0{,}01$ drži, sklep pa ne. $p$-vrednost je odvisna tudi od $n$. O moči govorita $r$ in naklon z intervalom.
5. Meja: iz $t = r\sqrt{n-2}/\sqrt{1 - r^2}$ izrazimo $|r| = t/\sqrt{n - 2 + t^2}$, torej $2{,}024/\sqrt{38 + 2{,}024^2} \approx 0{,}31$.
6. Odgovor: pravilna je le trditev (1), s pridržkom neodvisnosti. Pri $n = 40$ je značilen $|r|$, večji od približno $0{,}31$.

## Drugače: Na sliki

**Ostanek je navpična razdalja.** Regresija $y$ po $x$ ne išče premice, ki bi bila točkam najbližja pravokotno, temveč tisto, ki najmanj zgreši v navpični smeri. Vprašanje je namreč: poznam premer, koliko zgrešim višino?

**Isti $r = 0$, povsem jasna zveza.** Prirast rastline pri sedmih stopnjah vlažnosti:

:::risba graf
opis: Sedem točk v obliki obrnjene parabole: vlažnost od 1 do 7, prirast 1, 6, 9, 10, 9, 6, 1. Vodoravna črtkana regresijska premica je pri 6. Pearsonov koeficient je 0, čeprav točke ležijo na krivulji.
x: 0 .. 9 | 1 | vlažnost
y: 0 .. 12 | 2 | prirast
f: 10 - (x-4)^2 | siva | 0,9 .. 7,1
f: 6 | oranžna črtkano | 0 .. 9
točka: 1; 1
točka: 2; 6
točka: 3; 9
točka: 4; 10
točka: 5; 9
točka: 6; 6
točka: 7; 1
podnapis: Točke na krivulji, r = 0 (izmišljeni podatki)
:::

Premica je vodoravna, ker se vzpon na levi in spust na desni izničita. Graf ostankov bi grbo takoj pokazal.

**Vzvod.** Predstavljaj si premico kot desko, podprto v točki $(\bar x, \bar y)$, točke pa kot vzmeti, ki jo vlečejo navpično k sebi. Točka tik ob podpori deske skoraj ne zasuče. Točka daleč na robu ima dolgo ročico; zato je deveta smreka iz Primera 4 premico zasukala skoraj v vodoravno lego.

## Drugače: Uporaba v stroki

**Gozdarstvo.** Zvezo med premerom in višino opisujejo z **višinsko krivuljo**. Ker je po širokem razponu premerov ukrivljena, pogosto uporabijo logaritem premera ali drugo nelinearno funkcijo. Naša premica je uporaben približek v ozkem razponu.

**Lesarstvo.** Trdnosti vgrajenega nosilca ne izmeriš, ne da bi ga porušil. Zato jo ocenijo iz količin, ki lesa ne poškodujejo, na primer gostote ali hitrosti zvoka. Za varnost ni odločilno povprečje, temveč šibki kosi: evropski trdnostni razredi (EN 338) uporabljajo 5. percentil upogibne trdnosti, torej vrednost, pod katero je $5\,\%$ kosov.

**Varstvena biologija.** Število vrst v odvisnosti od površine otoka ali gozdne zaplate pogosto opišejo s potenčno zvezo $S = cA^z$, ki je v logaritmih premica z naklonom $z$.

**Bioinformatika.** Kdor pri $\alpha = 0{,}05$ preizkusi $10\,000$ parov genov, med katerimi povezav sploh ni, pričakuje približno $500$ »značilnih« korelacij. Potreben je popravek za večkratno preizkušanje.

**Medicina.** Dva merilnika krvnega tlaka imata lahko $r = 0{,}99$, čeprav eden vsakič pokaže $10\,\mathrm{mmHg}$ več. Visoka korelacija ni dokaz ujemanja. Ujemanje preverimo z razlikami med parnimi meritvami.

## Drugače: Bolj natančno

**Dve premici.** Če napovedujemo $x$ iz $y$, dobimo naklon $b_1' = S_{xy}/S_{yy}$. Velja $b_1b_1' = r^2$. Premici se ujemata le pri $|r| = 1$. Zato regresije višine po premeru ne smemo preprosto obrniti in z njo ocenjevati premera iz višine.

**Napaka v $x$.** Naš model predpostavlja, da je $x$ znan brez napake. Če ima izmerjeni $x$ naključno napako z disperzijo $\sigma_u^2$, neodvisno od prave vrednosti in od $\varepsilon$, se ocena naklona pri velikem vzorcu približa vrednosti

$$\beta_1\,\frac{\sigma_x^2}{\sigma_x^2 + \sigma_u^2}$$

kjer je $\sigma_x^2$ disperzija pravih vrednosti. Naklon je torej sistematično preblizu ničli; večji vzorec tega ne odpravi, natančnejša meritev $x$ pa.

**Nazaj iz logaritmov.** Če so v modelu $\log y = \log C + p\log x + \varepsilon$ odmiki normalni s povprečjem $0$, funkcija $Cx^p$ napoveduje **mediano** količine $y$, ne povprečja. Povprečje je večje.

## Preveri se

? Z grafa odčitaj, kolikšen je ostanek drevesa T (v metrih, s predznakom).
:::risba graf
opis: Premica, ki gre skozi točki (20; 15) in (40; 25), ter pet točk: (20; 14), (25; 18), (30; 24) z oznako T, (35; 21) in (40; 26). Vodoravno je premer v centimetrih, navpično višina v metrih.
x: 15 .. 45 | 5 | premer [cm]
y: 10 .. 30 | 5 | višina [m]
f: 0,5*x + 5 | modra debelo
točka: 20; 14
točka: 25; 18
točka: 30; 24 | T (30; 24) | nad
točka: 35; 21
točka: 40; 26
:::
= 4 m | 0,3
~ -4 | Ostanek je izmerjeno minus napovedano. Točka nad premico ima pozitiven ostanek.
~ 24 | To je izmerjena višina drevesa T, ne razdalja do premice.
~ 20 | To je napovedana višina pri premeru $30\,\mathrm{cm}$.
> Premica pri $30\,\mathrm{cm}$ napove $20\,\mathrm{m}$, izmerjeno je $24\,\mathrm{m}$. Ostanek je $24 - 20 = 4\,\mathrm{m}$.

? Raziskovalec poroča o regresiji med oddaljenostjo od ceste in glasnostjo ozadja: naklon je negativen, determinacijski koeficient je $0{,}64$. Kolikšen je Pearsonov koeficient? Vpiši kot decimalno število.
= -0,8
~ 0,8 | Koren je pravilen, predznak pa ne: $r$ ima isti predznak kot naklon.
~ 0,64 | To je $r^2$. Za $r$ ga je treba koreniti in dodati predznak naklona.
~ -0,64 | Predznak je pravilen, manjka pa koren.
~ -0,41 | Vrednost si kvadriral namesto korenil.
> $|r| = \sqrt{0{,}64} = 0{,}8$; naklon je negativen, zato je tudi $r$ negativen.

? Iz $20$ dreves si naklon določil s standardno napako $0{,}08\,\mathrm{m/cm}$. Oceni, koliko dreves skupaj potrebuješ za napako $0{,}04\,\mathrm{m/cm}$, če sta porazdelitev premerov in raztros okoli premice enaka.
= 80 | 5
~ 40 | Podvojen vzorec napako zmanjša le za faktor $\sqrt 2$, na približno $0{,}057$.
~ 60 | Toliko dreves moraš še dodati. Vprašanje je po skupnem številu.
~ 160 | Za polovično napako zadošča štirikrat večji $S_{xx}$, ne osemkrat.
> $\mathrm{SE}(b_1) = s/\sqrt{S_{xx}}$. Pri enaki porazdelitvi premerov $S_{xx}$ raste približno sorazmerno z $n$, zato napaka pada kot $1/\sqrt n$. Za polovico potrebuješ štirikrat več dreves.

? Zakaj je napovedni interval za eno drevo širši od intervala zaupanja za povprečno višino dreves z istim premerom?
- Ker pri enem drevesu uporabimo manjši $n$.
~ V obeh formulah je isti $n$, število dreves v vzorcu, iz katerega smo ocenili premico.
- Ker je napovedana višina enega drevesa drugačna od napovedanega povprečja.
~ Središči intervalov sta enaki, $\hat y_0$. Razlikuje se samo širina.
+ Ker poleg negotovosti premice vsebuje še raztros posameznega drevesa okoli nje.
- Ker je za eno drevo potrebna višja stopnja zaupanja.
~ Oba intervala lahko računamo pri istem zaupanju, na primer $95\,\%$, z istim kvantilom.
> Lastni raztros prispeva enico pod korenom. Tudi če bi premico poznali popolnoma, se drevesa z istim premerom po višini razlikujejo.

? V bolnišnici ugotovijo: bolniki, ki so prejeli večji odmerek zdravila, so v povprečju okrevali počasneji ($r = 0{,}55$ med odmerkom in trajanjem zdravljenja). Odmerek je določil zdravnik po presoji. Kateri sklep je utemeljen?
- Večji odmerek podaljša zdravljenje, zato ga je treba zmanjšati.
~ To bi bil vzročni sklep iz opazovanja. Odmerki niso bili dodeljeni naključno, zato se skupine lahko razlikujejo še v čem drugem.
- Korelacija $0{,}55$ je prešibka, da bi iz nje karkoli povedali.
~ Velikost $r$ tu ni težava; brez $n$ o zanesljivosti ne moremo soditi. Tudi pri $r = 0{,}95$ bi ostalo isto vprašanje: kdo je dobil večji odmerek?
+ Hudo bolni so morda dobili večji odmerek in so tudi okrevali počasneje; o učinku zdravila ti podatki ne odločijo.
- Zdravilo pojasni $55\,\%$ razlik v trajanju zdravljenja.
~ Delež je $r^2 \approx 0{,}30$, pa tudi ta opisuje povezanost in ne učinka zdravila.
> Teža bolezni je moteča spremenljivka, kot rodovitnost pri združenih rastiščih. Pomaga primerjava bolnikov z enako težo bolezni, še bolje pa naključna dodelitev odmerkov.

<<RACUN
vrednost: (16+19+20+23)/4 | 19.5
vrednost: (25+26+28+27)/4 | 26.5
vrednost: 284/sqrt(672*128) | 0.968
vrednost: 284/672 | 0.4226
vrednost: 23-284/672*32 | 9.476
vrednost: 23+284/672*8 | 26.38
enako: 672*(k-284/672)^2+128-284^2/672 | 128-568*k+672*k^2
vrednost: 128-284^2/672 | 7.976
vrednost: sqrt(7.976/6) | 1.153
vrednost: 1.153/sqrt(672) | 0.0445
vrednost: 2.447*0.04448 | 0.109
vrednost: 2.447*1.153*sqrt(1/8+64/672) | 1.32
vrednost: 2.447*1.153*sqrt(1+1/8+64/672) | 3.12
vrednost: 52/sqrt(28*166) | 0.763
vrednost: 1500/sqrt(9000*264) | 0.973
vrednost: 73-440/6 | -0.333
vrednost: 73+10/6 | 74.67
vrednost: 1-6*68/(6*35) | -0.943
vrednost: -1.112/sqrt(1.586*0.817) | -0.977
vrednost: -1.112/1.586 | -0.701
vrednost: 10^(2.3458+0.7014*0.4515) | 460
vrednost: 2^(-0.7014) | 0.615
vrednost: -512/sqrt(160*2000) | -0.905
vrednost: 2000-512^2/160 | 361.6
vrednost: sqrt(36.16/160) | 0.4754
vrednost: 2.228*0.4754 | 1.059
vrednost: -3.2/0.4754 | -6.73
vrednost: 180.8-3.2*12 | 142.4
vrednost: 2.228*6.0133*sqrt(1+1/12+9/160) | 14.30
vrednost: 8864+68^2-9*36^2 | 1824
vrednost: 128+8*23^2+14^2-9*22^2 | 200
vrednost: 284+8*32*23+68*14-9*36*22 | -4
vrednost: -4/sqrt(1824*200) | -0.0066
vrednost: 1.966/sqrt(398+1.966^2) | 0.098
vrednost: -61/28 | -2.179
vrednost: 27+4*61/28 | 35.71
vrednost: -61/sqrt(28*140) | -0.974
vrednost: 61^2/(28*140) | 0.949
vrednost: 140-61^2/28 | 7.107
vrednost: sqrt(7.1071/5/28) | 0.2253
vrednost: 2.571*0.22531 | 0.579
vrednost: 2.571*1.19224*sqrt(1/7+0.25/28) | 1.19
vrednost: 2.571*1.19224*sqrt(1+1/7+0.25/28) | 3.29
vrednost: 35.714/2.17857 | 16.39
vrednost: -0.42*sqrt(38)/sqrt(1-0.42^2) | -2.853
vrednost: 2.024/sqrt(38+2.024^2) | 0.312
vrednost: 0.55^2 | 0.3025
>>

:::simboli
x, x_i | vrednost pojasnjevalne spremenljivke | | | na primer premer debla
y, y_i | vrednost odvisne spremenljivke | | | na primer višina drevesa
\bar x, \bar y | povprečji | \bar x = \frac{1}{n}\sum x_i |
n | število enot v vzorcu | | –
i | zaporedna številka enote | | –
S_{xx} | vsota kvadratov odmikov $x$ | S_{xx} = \sum(x_i - \bar x)^2 |
S_{yy} | vsota kvadratov odmikov $y$ | S_{yy} = \sum(y_i - \bar y)^2 |
S_{xy} | vsota produktov odmikov | S_{xy} = \sum(x_i - \bar x)(y_i - \bar y) |
r | Pearsonov korelacijski koeficient | r = \frac{S_{xy}}{\sqrt{S_{xx}S_{yy}}} | – | med $-1$ in $1$
r_S | Spearmanov koeficient | r_S = 1 - \frac{6\sum d_i^2}{n(n^2 - 1)} | – | formula velja brez enakih vrednosti
d_i | razlika rangov pri isti enoti | | –
\hat y, \hat y_0 | napovedana vrednost | \hat y = b_0 + b_1x | | enota kot $y$
x_0 | vrednost $x$, pri kateri napovedujemo | |
b_0 | začetna vrednost premice (ocena) | b_0 = \bar y - b_1\bar x | | enota kot $y$
b_1 | naklon premice (ocena) | b_1 = \frac{S_{xy}}{S_{xx}} | | enota $y$ na enoto $x$
\mathrm{SSE} | vsota kvadratov ostankov | \mathrm{SSE} = S_{yy}(1 - r^2) |
c | navpični odmik premice od povprečne točke | c = \bar y - b_0 - b_1\bar x |
Y_i | odvisna spremenljivka v modelu | Y_i = \beta_0 + \beta_1x_i + \varepsilon_i |
\beta_0, \beta_1 | koeficienta populacije | | | neznana
\varepsilon_i | naključni odmik enote od premice populacije | |
s | standardni odklon ostankov | s = \sqrt{\frac{\mathrm{SSE}}{n - 2}} | | enota kot $y$
\mathrm{SE} | standardna napaka | \mathrm{SE}(b_1) = \frac{s}{\sqrt{S_{xx}}} |
t | testna statistika | t = \frac{b_1}{\mathrm{SE}(b_1)} | –
t_{n-2} | kvantil Studentove porazdelitve | | – | pri $95\,\%$ zaupanju kvantil $0{,}975$
C | faktor potenčne zveze | |
p | eksponent potenčne zveze | | –
b | poljuben naklon v dokazu | |
u_i, v_i | odmika od povprečij | u_i = x_i - \bar x | | $v_i = y_i - \bar y$
\sigma_x | standardni odklon pravih vrednosti $x$ | |
\sigma_u | standardni odklon merske napake $x$ | |
:::
