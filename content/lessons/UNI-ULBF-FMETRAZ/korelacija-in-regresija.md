---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Na suhem pobočju raste bukov sestoj. Iz debel izvrtamo tanke izvrtke in pod lupo izmerimo širine letnic. Vremenska postaja v dolini ima za ista leta zapisane poletne padavine. V mokrih poletjih so letnice večinoma širše, a ne vedno: neko leto z več dežja je dalo ožjo letnico kot bolj suho.

Gozdar ima zdaj tri vprašanja. Kako močno sta padavine in prirast povezana? Za koliko se letnica v povprečju razširi, če pade $100\,\mathrm{mm}$ dežja več? In ali bi tak vzorec lahko nastal tudi po naključju?

Na prvo odgovori **korelacija**, na drugo **regresija**, na tretje preizkus domneve. Ista orodja uporabi geolog pri poroznosti in globini kamnine ali zdravnik pri odmerku in odzivu. Vsakič na isti enoti izmerimo dve količini.

## Razlaga

**1. Najprej slika.** Izmišljeni, a smiselni podatki za sedem let (urejeni po padavinah):

| padavine $x$ [mm] | širina letnice $y$ [mm] |
|---|---|
| 150 | 1,4 |
| 200 | 1,4 |
| 250 | 2,2 |
| 300 | 1,8 |
| 350 | 2,4 |
| 400 | 2,0 |
| 450 | 2,8 |

Vsako leto je ena točka. Taki sliki pravimo **razsevni diagram**.

:::risba graf
opis: Razsevni diagram sedmih let. Vodoravno poletne padavine od 150 do 450 mm, navpično širina letnice od 1,4 do 2,8 mm. Črtkani črti sta povprečji, 300 mm in 2,0 mm, in razdelita sliko na štiri dele. Večina točk je levo spodaj ali desno zgoraj, ena je levo zgoraj.
x: 100 .. 500 | 100 | padavine [mm]
y: 1 .. 3 | 0,5 | letnica [mm]
črta: 300; 1 -> 300; 3 | siva črtkano
črta: 100; 2 -> 500; 2 | siva črtkano
točka: 150; 1,4 | | desno | modra
točka: 200; 1,4 | | desno | modra
točka: 250; 2,2 | | desno | modra
točka: 300; 1,8 | | desno | modra
točka: 350; 2,4 | | desno | modra
točka: 400; 2 | | desno | modra
točka: 450; 2,8 | | desno | modra
napis: 460; 2,2 | + | sredina
napis: 140; 1,8 | + | sredina
napis: 140; 2,2 | − | sredina
napis: 460; 1,8 | − | sredina
podnapis: Črtkani črti sta povprečji; znaka + in − povesta predznak produkta odklonov
:::

Črti povprečij $\bar x = 300$ in $\bar y = 2{,}0$ razdelita sliko na štiri polja. Desno zgoraj sta oba odklona od povprečja pozitivna, levo spodaj oba negativna: njun produkt je obakrat pozitiven. V drugih dveh poljih je negativen. Če prevladajo točke v poljih s plusom, količini rasteta skupaj. To zajamejo vsote

$$S_{xy} = \sum_{i=1}^n (x_i - \bar x)(y_i - \bar y),$$

$$S_{xx} = \sum_{i=1}^n (x_i - \bar x)^2, \qquad S_{yy} = \sum_{i=1}^n (y_i - \bar y)^2.$$

Pri letnicah je $S_{xy} = 280$, $S_{xx} = 70\,000$ in $S_{yy} = 1{,}6$ (v $\mathrm{mm}^2$).

**2. Pearsonov koeficient.** Vsota $S_{xy}$ je odvisna od enot in števila meritev. Zato jo delimo z razpršenostjo obeh količin.

**Definicija.** Če niso vsi $x_i$ enaki in niso vsi $y_i$ enaki, je **Pearsonov korelacijski koeficient**

$$r = \frac{S_{xy}}{\sqrt{S_{xx}\,S_{yy}}}.$$

**Izrek.** Velja $-1 \leq r \leq 1$. Vrednost $r = 1$ ali $r = -1$ dobimo natanko tedaj, ko vse točke ležijo na isti premici (rastoči oziroma padajoči).

**Dokaz.** Za vsako realno število $t$ je

$$q(t) = \sum\bigl(t(x_i - \bar x) - (y_i - \bar y)\bigr)^2 \geq 0.$$

Po kvadriranju je $q(t) = S_{xx}t^2 - 2S_{xy}t + S_{yy}$. Kvadratna funkcija z $S_{xx} > 0$ ni nikjer negativna, zato njena diskriminanta ni pozitivna: $4S_{xy}^2 - 4S_{xx}S_{yy} \leq 0$. Torej je $r^2 \leq 1$. Enakost velja natanko tedaj, ko ima $q$ ničlo $t_0$. Tedaj je vsak kvadrat nič, torej $y_i - \bar y = t_0(x_i - \bar x)$ za vse $i$; predznak $t_0$ je predznak $S_{xy}$. $\square$

Za letnice dobimo

$$r = \frac{280}{\sqrt{70\,000 \cdot 1{,}6}} = 0{,}84.$$

Povezanost je močna in pozitivna. Koeficient $r$ nima enote in se ne spremeni, če padavine zapišemo v centimetrih. Meri pa le **linearno** povezanost: pri točkah na simetrični paraboli je lahko $r = 0$, čeprav $x$ natančno določa $y$.

**3. Spearmanov koeficient.** Včasih podatki niso meritve, ampak stopnje (ocena osutosti krošnje, jakost bolečine), ali pa ena skrajna vrednost preglasi vse druge. Tedaj meritve zamenjamo z **rangi**: najmanjša dobi rang $1$, naslednja $2$ in tako naprej. Enake vrednosti dobijo povprečje rangov, ki bi jih zasedle.

**Definicija.** **Spearmanov koeficient** $r_s$ je Pearsonov koeficient, izračunan iz rangov.

Če enakih vrednosti ni in je $d_i$ razlika rangov $i$-te enote, velja krajša formula

$$r_s = 1 - \frac{6\sum d_i^2}{n(n^2 - 1)}.$$

**Izpeljava.** Rangi obeh količin so števila $1, \dots, n$, zato imata obe vsoti kvadratov odklonov isto vrednost $S = \frac{n(n^2 - 1)}{12}$, povprečji rangov pa sta enaki. Zato je $\sum d_i^2 = S + S - 2S r_s$. Izrazimo $r_s = 1 - \frac{\sum d_i^2}{2S}$ in vstavimo $S$.

:::premisli
Alge v jezeru vsak dan podvojijo maso. Šest dni zapored izmerimo $2, 4, 8, 16, 32, 64$ gramov. Napovej: kateri od koeficientov $r$ in $r_s$ (masa glede na dan) bo natanko $1$ in kateri ne? Zakaj?
---
Rangi dni in rangi mas so isti, $1$ do $6$, zato je $r_s = 1$. Točke ne ležijo na premici, zato je $r < 1$; račun da $0{,}91$. Spearmanov koeficient torej meri, kako **monotona** je povezanost, Pearsonov, kako **linearna** je.
:::

**4. Linearni model.** Korelacija obravnava količini enakovredno. Pri regresiji izberemo smer: $x$ je **pojasnjevalna**, $y$ **odvisna** spremenljivka.

**Definicija.** Model **enostavne linearne regresije** je

$$Y_i = \beta_0 + \beta_1 x_i + \varepsilon_i,$$

kjer sta $\beta_0$ in $\beta_1$ neznani števili, $\varepsilon_i$ pa slučajni odkloni. Zanje predpostavimo: pričakovana vrednost je $0$, varianca $\sigma^2$ je pri vseh $x$ enaka, odkloni so neodvisni in (za preizkuse) normalno porazdeljeni.

Premico $\hat y = a + bx$, ki oceni model, izberemo z **metodo najmanjših kvadratov**. **Ostanek** (rezidual) je navpična razlika med meritvijo in premico, $e_i = y_i - \hat y_i$. Iščemo $a$ in $b$, pri katerih je vsota $\mathrm{SSE} = \sum e_i^2$ najmanjša.

Poskusi najprej na oko. Vsak ostanek je stranica kvadrata, vsota ploščin je $\mathrm{SSE}$. Napovej, ali bo najboljša premica šla skozi prvo in zadnjo točko, nato jo z ročajema nastavi:

:::skica najmanjsi-kvadrati/premica
opis: Interaktivna skica. Razsevni diagram sedmih let in premica z dvema ročajema, pri 110 mm in 490 mm padavin. Na vsakem ostanku je narisan kvadrat. Začetna premica je vodoravna pri povprečju 2,0 mm, vsota kvadratov ostankov je 1,60. Ko učenec premika ročaja, se izpisujejo vsota kvadratov, vsota ostankov in delež pojasnjene razpršenosti. Najmanjša vsota je 0,48, ko je levi ročaj pri 1,24 mm in desni pri 2,76 mm; premica skozi prvo in zadnjo točko da 0,58.
:::

**Izrek.** Če niso vsi $x_i$ enaki, je takšna premica ena sama:

$$b = \frac{S_{xy}}{S_{xx}}, \qquad a = \bar y - b\bar x.$$

**Izpeljava.** Naj bo $Q(a, b) = \sum(y_i - a - bx_i)^2$. Parcialna odvoda izenačimo z nič in dobimo **normalni enačbi**

$$\sum(y_i - a - bx_i) = 0,$$

$$\sum x_i(y_i - a - bx_i) = 0.$$

Iz prve sledi $a = \bar y - b\bar x$. Vstavimo v drugo: $\sum x_i\bigl((y_i - \bar y) - b(x_i - \bar x)\bigr) = 0$. Ker je vsota odklonov nič, smemo $x_i$ zamenjati z $x_i - \bar x$, kar da $S_{xy} - bS_{xx} = 0$. Matrika drugih odvodov ima element $2n > 0$ in determinanto $4nS_{xx} > 0$, zato je to minimum; $Q$ je kvadratna funkcija, torej je edini. $\square$

Normalni enačbi povesta še: vsota ostankov je $0$ in $\sum x_i e_i = 0$.

Pri letnicah je $b = \frac{280}{70\,000} = 0{,}004$ in $a = 2 - 0{,}004 \cdot 300 = 0{,}8$:

$$\hat y = 0{,}8 + 0{,}004x.$$

Njena vsota $\mathrm{SSE}$ je $0{,}48$; premica skozi prvo in zadnjo točko ima večjo, $0{,}58$.

:::risba graf
opis: Isti razsevni diagram z regresijsko premico, ki gre skozi točki (150; 1,4) in (450; 2,6). Navpične črtkane daljice od točk do premice so ostanki; največja sta 0,4 pri 250 mm in −0,4 pri 400 mm.
x: 100 .. 500 | 100 | padavine [mm]
y: 1 .. 3 | 0,5 | letnica [mm]
f: 0,8 + 0,004*x | oranžna debelo | 120 .. 480
črta: 200; 1,4 -> 200; 1,6 | rdeča črtkano
črta: 250; 2,2 -> 250; 1,8 | rdeča črtkano
črta: 300; 1,8 -> 300; 2 | rdeča črtkano
črta: 350; 2,4 -> 350; 2,2 | rdeča črtkano
črta: 400; 2 -> 400; 2,4 | rdeča črtkano
črta: 450; 2,8 -> 450; 2,6 | rdeča črtkano
točka: 150; 1,4 | | desno | modra
točka: 200; 1,4 | | desno | modra
točka: 250; 2,2 | 0,4 | nad | modra
točka: 300; 1,8 | | desno | modra
točka: 350; 2,4 | | desno | modra
točka: 400; 2 | −0,4 | pod | modra
točka: 450; 2,8 | | desno | modra
podnapis: Črtkane navpične daljice so ostanki
:::

**5. Analiza variance regresije.** Naj bo $\mathrm{SSR} = \sum(\hat y_i - \bar y)^2$ razpršenost napovedi.

**Izrek.** Za premico najmanjših kvadratov velja

$$S_{yy} = \mathrm{SSR} + \mathrm{SSE}, \qquad \mathrm{SSR} = b\,S_{xy}.$$

**Dokaz.** Zapišemo $y_i - \bar y = (\hat y_i - \bar y) + e_i$ in kvadriramo. Ker je $\hat y_i - \bar y = b(x_i - \bar x)$, je mešani člen $2b\sum(x_i - \bar x)e_i$. Po normalnih enačbah je nič. Poleg tega je $\mathrm{SSR} = b^2S_{xx} = bS_{xy}$. $\square$

**Definicija.** Delež $R^2 = \frac{\mathrm{SSR}}{S_{yy}}$ je **determinacijski koeficient**: delež razpršenosti $y$, ki ga pojasni premica. Pri enostavni linearni regresiji je

$$R^2 = \frac{S_{xy}^2}{S_{xx}S_{yy}} = r^2.$$

Pri letnicah je $\mathrm{SSR} = 0{,}004 \cdot 280 = 1{,}12$ in $\mathrm{SSE} = 1{,}6 - 1{,}12 = 0{,}48$.

| vir | vsota | prostostne stopnje | srednji kvadrat |
|---|---|---|---|
| regresija | 1,12 | $1$ | 1,12 |
| ostanki | 0,48 | $n - 2 = 5$ | 0,096 |
| skupaj | 1,60 | $n - 1 = 6$ | |

Ostanki izgubijo dve stopnji, ker smo ocenili $a$ in $b$. Srednji kvadrat ostankov $\mathrm{MSE} = \frac{\mathrm{SSE}}{n - 2}$ ocenjuje $\sigma^2$. Domnevo $H_0\colon \beta_1 = 0$ preizkusimo s statistiko

$$F = \frac{\mathrm{SSR}}{\mathrm{MSE}}, \qquad t = \frac{b}{\sqrt{\mathrm{MSE}/S_{xx}}}.$$

Ob $H_0$ in vseh predpostavkah modela ima $F$ porazdelitev $F(1, n - 2)$, $t$ pa Studentovo z $n - 2$ prostostnimi stopnjami. Testa sta enakovredna: $t^2 = \frac{b^2S_{xx}}{\mathrm{MSE}} = F$. Isti $t$ dobimo tudi iz korelacije:

$$t = \frac{r\sqrt{n - 2}}{\sqrt{1 - r^2}}.$$

Pri letnicah je $F = \frac{1{,}12}{0{,}096} = 11{,}67$. Mejna vrednost pri $\alpha = 0{,}05$ je $F_{1,\,5;\,0{,}95} = 6{,}61$, zato $H_0$ zavrnemo ($p = 0{,}019$).

Pravimo, da je povezanost **statistično značilna**: če bi bil pravi naklon $\beta_1$ nič, bi tako velik ali večji $F$ dobili le v približno $2\,\%$ takih vzorcev. O tem, kako močna ali pomembna je povezanost, značilnost sama ne pove ničesar.

**6. Kaj povedo ostanki.** Preden testu verjamemo, narišemo ostanke glede na napovedi $\hat y$.

Na sliki so ostanki treh različnih regresij.

:::risba graf
opis: Tri slike ostankov glede na napoved. A: točke so brez reda nad in pod ničlo. B: ostanki so najprej pozitivni, na sredini negativni, na koncu spet pozitivni. C: ostanki so levo blizu ničle, proti desni pa vedno dlje od nje, nad njo in pod njo.
x: 0 .. 12 | 1 | napoved
y: -2,4 .. 2,8 | 1 | ostanek
oznake: ne
oznakay: 0 | 0
črta: 0; 0 -> 12; 0 | siva črtkano
črta: 4; -2,4 -> 4; 2,8 | siva
črta: 8; -2,4 -> 8; 2,8 | siva
napis: 0,6; 2,4 | A | sredina | debelo
napis: 4,6; 2,4 | B | sredina | debelo
napis: 8,6; 2,4 | C | sredina | debelo
točka: 0,5; 0,6 | | desno | modra
točka: 1; -0,9 | | desno | modra
točka: 1,5; 1,1 | | desno | modra
točka: 2; -0,2 | | desno | modra
točka: 2,5; -1,1 | | desno | modra
točka: 3; 0,9 | | desno | modra
točka: 3,5; -0,4 | | desno | modra
točka: 4,5; 1,6 | | desno | modra
točka: 5; 0,3 | | desno | modra
točka: 5,5; -0,8 | | desno | modra
točka: 6; -1,2 | | desno | modra
točka: 6,5; -0,9 | | desno | modra
točka: 7; 0,1 | | desno | modra
točka: 7,5; 1,5 | | desno | modra
točka: 8,5; 0,1 | | desno | modra
točka: 9; -0,2 | | desno | modra
točka: 9,5; 0,5 | | desno | modra
točka: 10; -0,8 | | desno | modra
točka: 10,5; 1,2 | | desno | modra
točka: 11; -1,6 | | desno | modra
točka: 11,5; 1,9 | | desno | modra
:::

:::premisli
Pri kateri regresiji na sliki linearnemu modelu lahko zaupaš? Kaj je narobe pri drugih dveh?
---
Zaupamo A: ostanki so brez vzorca in povsod enako razpršeni. V B je lok: zveza je ukrivljena, premica ni pravi model, čeprav je $R^2$ lahko velik. V C se razpršenost povečuje, zato varianca ni konstantna in standardne napake so napačne.
:::

Neodvisnosti s te slike ne vidimo vedno. Letnice zaporednih let istega drevesa so si podobne, zato ostanke narišemo še po času.

**7. Nelinearna regresija.** Kadar je zveza ukrivljena, izberemo model, ki izhaja iz narave pojava. Nekatere **lineariziramo** z naravnim logaritmom:

| model | po logaritmiranju | premica v |
|---|---|---|
| $y = Ae^{kx}$ | $\ln y = \ln A + kx$ | $(x, \ln y)$ |
| $y = Ax^k$ | $\ln y = \ln A + k\ln x$ | $(\ln x, \ln y)$ |

Pogoj je $y > 0$, pri potenčnem modelu tudi $x > 0$. Linearizacija je ustrezna, kadar so odkloni množilni (približno enak *odstotek* pri malih in velikih vrednostih). Če so odkloni povsod enako veliki v enotah $y$, je boljša **prava nelinearna regresija**: računalnik neposredno poišče parametra, ki dasta najmanjšo $\sum(y_i - f(x_i))^2$. Rešuje jo po korakih, zato potrebuje začetna približka; dobra da prav linearizacija. Rezultata obeh poti nista povsem enaka, ker ne zmanjšujeta iste vsote. Pazi še pri vračanju iz logaritma: $e^{\widehat{\ln y}}$ oceni mediano $y$ pri danem $x$; povprečje je pri množilnih odklonih nekoliko večje.

**8. Interpretacija.** Popoln odgovor za letnice: v opazovanih letih je letnica na vsakih dodatnih $100\,\mathrm{mm}$ poletnih padavin v povprečju širša za $0{,}4\,\mathrm{mm}$; padavine pojasnijo $70\,\%$ razpršenosti širin; povezanost je statistično značilna.

Česa ne smemo reči:

- *Da je dež dokazani vzrok.* Mokra poletja so tudi hladnejša. Taki tretji količini, ki vpliva na obe, pravimo **moteča spremenljivka**. Vzročnost podpre šele poskus z naključno dodelitvijo ali dodatno znanje o mehanizmu.
- *Da velja tudi pri $900\,\mathrm{mm}$.* Napoved zunaj izmerjenega območja je **ekstrapolacija**.
- *Da pri $0\,\mathrm{mm}$ zraste $0{,}8\,\mathrm{mm}$.* Začetna vrednost $a$ ima pomen le, če je $x = 0$ blizu podatkov.

## Rešeni primeri

Podatki v primerih, nalogah in vprašanjih so zgledni.

### Primer 1: temperatura in nadmorska višina (lažji)

Pet postaj na istem pobočju ima povprečne letne temperature:

| višina $x$ [m] | temperatura $y$ [°C] |
|---|---|
| 200 | 11,4 |
| 500 | 9,0 |
| 800 | 7,8 |
| 1100 | 6,8 |
| 1400 | 5,0 |

Izračunaj $r$ in regresijsko premico, razloži naklon in napovej temperaturo na $1000\,\mathrm{m}$.

**Podatki:** $n = 5$ parov iz tabele
**Iščemo:** $r$, $a$, $b$, $\hat y(1000)$

:::formula
$r = \frac{S_{xy}}{\sqrt{S_{xx}S_{yy}}}$, $b = \frac{S_{xy}}{S_{xx}}$, $a = \bar y - b\bar x$
:::

**Rešitev:**

1. Povprečji: $\bar x = 800\,\mathrm{m}$ in $\bar y = \frac{40}{5} = 8\,\mathrm{°C}$.
2. Odkloni $x$: $-600; -300; 0; 300; 600$. Odkloni $y$: $3{,}4;\ 1{,}0;\ -0{,}2;\ -1{,}2;\ -3{,}0$.
3. Vsote:

   $$S_{xx} = 2 \cdot 600^2 + 2 \cdot 300^2 = 900\,000,$$

   $$S_{xy} = -2040 - 300 + 0 - 360 - 1800 = -4500,$$

   $$S_{yy} = 11{,}56 + 1 + 0{,}04 + 1{,}44 + 9 = 23{,}04.$$

4. Korelacija:

   $$r = \frac{-4500}{\sqrt{900\,000 \cdot 23{,}04}} = -0{,}988.$$

5. Premica: $b = \frac{-4500}{900\,000} = -0{,}005$ in $a = 8 + 0{,}005 \cdot 800 = 12$.
6. Napoved: $12 - 0{,}005 \cdot 1000 = 7$. Višina je znotraj območja podatkov.
7. Odgovor: povezanost je zelo močna in padajoča ($r = -0{,}988$). Na vsakih $100\,\mathrm{m}$ višine je v povprečju za $0{,}5\,\mathrm{°C}$ hladneje; na $1000\,\mathrm{m}$ napovemo $7\,\mathrm{°C}$.

### Primer 2: bolečina in vnetje

Sedem bolnikov oceni bolečino na lestvici od $0$ do $10$. V krvi jim izmerijo še CRP, kazalnik vnetja (v $\mathrm{mg/L}$).

| bolečina | CRP [mg/L] |
|---|---|
| 1 | 4 |
| 2 | 3 |
| 3 | 12 |
| 4 | 8 |
| 6 | 25 |
| 7 | 40 |
| 9 | 210 |

Izberi ustrezen koeficient, ga izračunaj in preizkusi pri $\alpha = 0{,}05$. Mejna vrednost za $|r_s|$ pri $n = 7$ (dvostransko) je $0{,}786$.

**Podatki:** $7$ parov iz tabele, $\alpha = 0{,}05$, meja $0{,}786$
**Iščemo:** koeficient in odločitev

:::formula
$r_s = 1 - \frac{6\sum d_i^2}{n(n^2 - 1)}$
:::

**Rešitev:**

1. Izberemo Spearmanov koeficient: ocena bolečine je stopnja (razmik $1 \to 2$ ni nujno enak razmiku $6 \to 7$), vrednost $210$ pa močno odstopa.
2. Rangi bolečine so $1, 2, 3, 4, 5, 6, 7$, rangi CRP pa $2, 1, 4, 3, 5, 6, 7$. Enakih vrednosti ni, zato krajša formula velja.
3. Razlike rangov so $\pm 1$ pri prvih štirih bolnikih in $0$ pri ostalih, torej je $\sum d_i^2 = 4$.
4. Koeficient:

   $$r_s = 1 - \frac{6 \cdot 4}{7 \cdot 48} = 0{,}93.$$

5. $0{,}93 > 0{,}786$, zato zavrnemo $H_0$, da povezanosti ni.
6. Odgovor: bolniki z močnejšo bolečino imajo večinoma višji CRP ($r_s = 0{,}93$, $p < 0{,}05$). Pearsonov $r$ bi bil $0{,}79$; če bi zadnji CRP namesto $210$ znašal $2100$, bi padel na $0{,}69$, $r_s$ pa bi ostal enak.

### Primer 3: masa drevesa iz premera (raven izpita, zadnji korak ti)

Podrli so $12$ bukev s premeri od $10$ do $50\,\mathrm{cm}$ ter izmerili prsni premer $d$ (v $\mathrm{cm}$) in suho maso nadzemnega dela $B$ (v $\mathrm{kg}$). Model je $B = A d^k$. Za $u = \ln d$ in $v = \ln B$ so vsote:

$$\sum u = 38{,}4, \qquad \sum v = 66{,}96,$$

$$\sum u^2 = 125{,}38, \qquad \sum v^2 = 388{,}4368,$$

$$\sum uv = 220{,}272.$$

(a) Oceni $k$ in $A$. (b) Izračunaj $R^2$. (c) Preizkusi $H_0\colon k = 2$ (masa sorazmerna s presekom debla) pri $\alpha = 0{,}05$; $t_{10;\,0{,}975} = 2{,}228$. (d) Napovej maso bukve s premerom $30\,\mathrm{cm}$.

**Podatki:** $n = 12$, pet vsot, $\alpha = 0{,}05$, kvantil $2{,}228$
**Iščemo:** $k$, $A$, $R^2$, odločitev, $B(30\,\mathrm{cm})$

:::formula
$\ln B = \ln A + k\ln d$, $S_{uv} = \sum uv - \frac{\sum u\sum v}{n}$, $t = \frac{k - 2}{\sqrt{\mathrm{MSE}/S_{uu}}}$
:::

**Rešitev:**

1. Logaritmiranje da premico med $u$ in $v$. Vsote odklonov:

   $$S_{uu} = 125{,}38 - \frac{38{,}4^2}{12} = 2{,}5,$$

   $$S_{uv} = 220{,}272 - \frac{38{,}4 \cdot 66{,}96}{12} = 6,$$

   $$S_{vv} = 388{,}4368 - \frac{66{,}96^2}{12} = 14{,}8.$$

2. (a) Naklon je $k = \frac{6}{2{,}5} = 2{,}4$. Povprečji sta $\bar u = 3{,}2$ in $\bar v = 5{,}58$, zato je

   $$\ln A = 5{,}58 - 2{,}4 \cdot 3{,}2 = -2{,}1$$

   in $A = e^{-2{,}1} = 0{,}122$.
3. (b) $\mathrm{SSR} = 2{,}4 \cdot 6 = 14{,}4$, zato je $R^2 = \frac{14{,}4}{14{,}8} = 0{,}973$. To je delež razpršenosti *logaritma* mase.
4. (c) $\mathrm{SSE} = 14{,}8 - 14{,}4 = 0{,}4$ in $\mathrm{MSE} = \frac{0{,}4}{10} = 0{,}04$. Zdaj ne preizkušamo vrednosti $0$, ampak $2$:

   $$t = \frac{2{,}4 - 2}{\sqrt{0{,}04/2{,}5}} = 3{,}16.$$

5. $3{,}16 > 2{,}228$, zato $H_0$ zavrnemo: masa raste hitreje kot presek. To je razumljivo, saj so debelejša drevesa tudi višja.
6. (d) Naredi sam: izračunaj $\ln B$ pri $d = 30\,\mathrm{cm}$ in se vrni k masi.

:::premisli
Kolikšno maso napove model pri $d = 30\,\mathrm{cm}$? Ali smeš isto formulo uporabiti pri premeru $90\,\mathrm{cm}$?
---
Ker je $\ln 30 = 3{,}401$, je

$$\ln B = -2{,}1 + 2{,}4 \cdot 3{,}401 = 6{,}06.$$

Zato je (z nezaokroženim logaritmom) $B \approx 430\,\mathrm{kg}$. To je ocena mediane: približno polovica bukev s tem premerom je lažja, polovica težja. Pri $90\,\mathrm{cm}$ bi ekstrapolirali daleč čez največji izmerjeni premer, zato napovedi ne bi smeli zaupati.
:::

## Pogoste napake

- **»$r = 0$, torej povezanosti ni.«** Koeficient $r$ zazna le linearni del. Najprej nariši razsevni diagram; pri loku ali obliki U je $r$ lahko nič kljub močni zvezi.
- **»Velik $R^2$ potrjuje, da je model pravi.«** Tudi ukrivljena zveza ima lahko $R^2$ nad $0{,}9$. O obliki odločajo ostanki, ne $R^2$.
- **»Povezanost je značilna, torej $x$ povzroča $y$.«** Test izključi le naključje kot verjetno razlago. Ostanejo obratna smer, moteča spremenljivka in način izbire vzorca.
- **Deljenje $\mathrm{SSE}$ z $n - 1$.** Pri enem povprečju izgubimo eno prostostno stopnjo, pri premici ocenimo dve števili, zato delimo z $n - 2$.
- **Kratka Spearmanova formula pri enakih vrednostih.** Izpeljana je za range brez ponovitev. Če se vrednosti ponavljajo, izračunaj Pearsonov $r$ iz povprečnih rangov.

## Povzetek

- **Pearsonov** koeficient meri linearno povezanost:
$$r = \frac{S_{xy}}{\sqrt{S_{xx}S_{yy}}}.$$
- **Spearmanov** $r_s$ je Pearsonov iz rangov; meri monotonost, primeren je za stopnje in osamelce.
- **Regresijska premica** ima najmanjšo vsoto kvadratov ostankov:
$$b = \frac{S_{xy}}{S_{xx}}, \qquad a = \bar y - b\bar x.$$
- **Razcep:** $S_{yy} = \mathrm{SSR} + \mathrm{SSE}$; delež $R^2 = r^2$ je pojasnjena razpršenost.
- **Test** domneve $\beta_1 = 0$ ima $n - 2$ prostostnih stopenj:
$$F = \frac{\mathrm{SSR}}{\mathrm{SSE}/(n - 2)} = t^2.$$
- **Ostanki** brez vzorca podpirajo model; lok pomeni ukrivljenost, lijak neenako varianco.
- **Nelinearni model** lineariziramo z logaritmom ali ga prilagodimo neposredno.
- **Interpretacija:** naklon z enoto, brez vzročnosti in brez ekstrapolacije.

## Za izpit

Znati moraš povedati:

- definicijo $r$ in dokaz, da je $|r| \leq 1$, s pogojem za enakost,
- definicijo $r_s$, kratko formulo z izpeljavo in kdaj velja,
- model linearne regresije z vsemi štirimi predpostavkami,
- izpeljavo $a$ in $b$ iz normalnih enačb,
- razcep vsote kvadratov z dokazom, tabelo analize variance in zakaj je $R^2 = r^2$,
- razliko med linearizacijo in pravo nelinearno regresijo.

### Naloga 1: poroznost sedimenta

V vrtini so na petih globinah izmerili poroznost glinastega sedimenta (delež por v prostornini).

| globina $z$ [km] | poroznost $\varphi$ [%] | $\ln\varphi$ |
|---|---|---|
| 0 | 48 | 3,871 |
| 1 | 31 | 3,434 |
| 2 | 19 | 2,944 |
| 3 | 11 | 2,398 |
| 4 | 7 | 1,946 |

(a) Prilagodi premico $\hat\varphi = a + bz$ in izračunaj $R^2$. (b) Izračunaj ostanke in jih presodi. (c) Prilagodi model $\varphi = \varphi_0e^{-cz}$ z linearizacijo. (d) Modela primerjaj z vsoto kvadratov ostankov v isti enoti in z napovedjo pri $5\,\mathrm{km}$.

**Rešitev:**

1. (a) Povprečji sta $\bar z = 2$ in $\bar\varphi = \frac{116}{5} = 23{,}2$, vsota kvadratov pa je

   $$S_{zz} = 4 + 1 + 0 + 1 + 4 = 10.$$

   Ker je vsota odklonov $z$ nič, je

   $$S_{z\varphi} = -2 \cdot 48 - 31 + 11 + 2 \cdot 7 = -102.$$

2. $b = \frac{-102}{10} = -10{,}2$ in $a = 23{,}2 + 10{,}2 \cdot 2 = 43{,}6$. Vsota kvadratov odklonov poroznosti je

   $$S_{\varphi\varphi} = 3796 - \frac{116^2}{5} = 1104{,}8.$$

   Zato je

   $$R^2 = \frac{102^2}{10 \cdot 1104{,}8} = 0{,}94.$$

3. (b) Ostanki so $4{,}4;\ -2{,}4;\ -4{,}2;\ -2{,}0;\ 4{,}2$. Predznaki $+\,-\,-\,-\,+$ tvorijo lok, zato premica kljub velikemu $R^2$ ni pravi model.
4. (c) Povprečje logaritmov je $\frac{14{,}593}{5} = 2{,}919$. Podobno kot prej je

   $$S_{z\ln\varphi} = -2 \cdot 3{,}871 - 3{,}434 + 2{,}398 + 2 \cdot 1{,}946 = -4{,}886.$$

   Naklon je $-0{,}489$, torej $c = 0{,}489\,\mathrm{km^{-1}}$. Začetna vrednost je $2{,}919 + 0{,}489 \cdot 2 = 3{,}897$; z nezaokroženimi vrednostmi dobimo $3{,}896$ in $\varphi_0 = e^{3{,}896} = 49{,}2\,\%$.
5. (d) Eksponentni model napove $49{,}2;\ 30{,}2;\ 18{,}5;\ 11{,}4;\ 7{,}0$ (v $\%$). Vsota kvadratov ostankov je približno $2{,}5$, pri premici pa

   $$4{,}4^2 + 2{,}4^2 + 4{,}2^2 + 2^2 + 4{,}2^2 = 64{,}4.$$

6. Pri $5\,\mathrm{km}$ da premica $43{,}6 - 10{,}2 \cdot 5 = -7{,}4\,\%$, kar je nemogoče. Eksponentni model da $4{,}3\,\%$, a tudi to je ekstrapolacija.
7. Odgovor: ustreznejši je model $\varphi = 49{,}2\,\% \cdot e^{-0{,}489z}$ ($z$ v kilometrih).

### Naloga 2: teorija

(a) Natančno navedi model enostavne linearne regresije in predpostavke. (b) Izpelji normalni enačbi. (c) Dokaži, da premica vedno poteka skozi točko $(\bar x, \bar y)$ in da je vsota ostankov nič. (d) Raziskovalec pri istih podatkih zamenja vlogi $x$ in $y$. Utemelji, ali se spremenijo $r$, $R^2$ in naklon.

**Rešitev:**

1. (a) $Y_i = \beta_0 + \beta_1x_i + \varepsilon_i$ za $i = 1, \dots, n$; $x_i$ so znane vrednosti, ne vse enake. Odkloni imajo pričakovano vrednost $0$, isto varianco $\sigma^2$, so neodvisni in normalno porazdeljeni.
2. (b) $Q(a, b) = \sum(y_i - a - bx_i)^2$. Odvoda sta

   $$\frac{\partial Q}{\partial a} = -2\sum(y_i - a - bx_i),$$

   $$\frac{\partial Q}{\partial b} = -2\sum x_i(y_i - a - bx_i).$$

   Izenačimo ju z nič in delimo z $-2$.
3. (c) Prva normalna enačba je natanko $\sum e_i = 0$. Delimo jo z $n$ in dobimo $\bar y = a + b\bar x$, torej točka povprečij leži na premici.
4. (d) V formuli za $r$ nastopata $x$ in $y$ simetrično, zato $r$ in $R^2 = r^2$ ostaneta enaka.
5. Naklon je zdaj $b' = \frac{S_{xy}}{S_{yy}}$ namesto $\frac{S_{xy}}{S_{xx}}$. Velja $b\,b' = r^2$, zato je $b' = \frac1b$ le, če so vse točke na premici.
6. Odgovor: $r$ in $R^2$ se ne spremenita, naklon pa se, ker zdaj zmanjšujemo odklone v drugi smeri.

### Naloga 3: nepopoln izpis programa

Biologinja je na $20$ ploskvah primerjala delež odmrlega lesa in število vrst hroščev. Program izpiše naklon $b = 0{,}5$ vrste na odstotno točko, $\mathrm{SSR} = 90$ in $S_{yy} = 450$. (a) Dopolni tabelo analize variance in odloči pri $\alpha = 0{,}05$ ($F_{1,\,18;\,0{,}95} = 4{,}41$). (b) Določi $r$. (c) V poročilu piše: »Model je značilen, zato dobro napove število vrst na posamezni ploskvi.« Presodi trditev.

**Rešitev:**

1. (a) $\mathrm{SSE} = 450 - 90 = 360$ z $20 - 2 = 18$ prostostnimi stopnjami, zato je $\mathrm{MSE} = \frac{360}{18} = 20$.
2. $F = \frac{90}{20} = 4{,}5 > 4{,}41$, torej $H_0\colon \beta_1 = 0$ zavrnemo, a komaj.
3. (b) $R^2 = \frac{90}{450} = 0{,}2$. Naklon je pozitiven, zato je $r = +\sqrt{0{,}2} = 0{,}45$.
4. (c) Trditev ne drži. Značilnost pove le, da bi bil tak ali bolj strm naklon pri $\beta_1 = 0$ malo verjeten. Kakovost napovedi pove razpršenost ostankov: $80\,\%$ razpršenosti ostane nepojasnjene, tipičen odklon je $\sqrt{20} = 4{,}5$ vrste.
5. Odgovor: povezanost je statistično značilna, za napoved na eni ploskvi pa je prešibka.

## Drugače: Z analogijo

Vsako točko razsevnega diagrama si predstavljaj kot žebelj v steni. Med žebljem in togo palico je napeta vzmet, ki lahko vleče samo navpično. Vse vzmeti so enake. Palico spustimo in počakamo, da se umiri.

- Raztezek vzmeti je ostanek $e_i$, njena energija je sorazmerna z $e_i^2$. Palica se ustavi tam, kjer je skupna energija najmanjša: na premici najmanjših kvadratov.
- Ravnovesje sil pomeni $\sum e_i = 0$, ravnovesje navorov $\sum x_ie_i = 0$. To sta normalni enačbi.
- Žebelj daleč ob strani ima dolgo ročico in palico močno zasuka. Zato ena skrajna točka z velikim odklonom $x$ lahko spremeni naklon; taki točki pravimo **vplivna točka**.
- Koeficient $|r|$ bi povedal, kako blizu palici so žeblji glede na to, kako raztreseni so po višini.

Meja analogije: vzmeti ne vedo nič o normalni porazdelitvi. Za $p$-vrednost potrebujemo še verjetnostni model.

## Drugače: Uporaba v stroki

- **Gozdarstvo:** višino drevesa je težje izmeriti kot premer. Na delu dreves izmerijo oboje, z regresijo dobijo višinsko krivuljo in jo uporabijo za ostala.
- **Dendroklimatologija:** iz zveze med širino letnic in vremenskimi meritvami ocenijo podnebje v času pred prvimi postajami.
- **Lesarstvo:** pri strojnem razvrščanju žaganega lesa izmerijo togost deske brez porušitve in iz regresije sklepajo na trdnost.
- **Geologija:** upadanje poroznosti sedimentov z globino pogosto opišejo z eksponentnim modelom, kot v Nalogi 1.
- **Molekularna biologija:** pri qPCR iz premice med mejnim ciklom in desetiškim logaritmom količine DNA določijo učinkovitost pomnoževanja; naklon okoli $-3{,}32$ pomeni podvojitev v vsakem ciklu.
- **Medicina:** pričakovano pljučno prostornino izračunajo iz regresijske enačbe s starostjo, višino in spolom; bolnikov izvid primerjajo s to napovedjo.

## Preveri se

? Poletne padavine namesto v milimetrih zapišemo v centimetrih, širina letnic ostane v milimetrih. Ena od količin se zato spremeni, druge tri ne. Katera je vsiljivka?
- Pearsonov koeficient $r$
~ V števcu in imenovalcu se pojavi isti faktor in se krajša, zato $r$ ostane enak.
- Spearmanov koeficient $r_s$
~ Vrstni red let po padavinah je isti, zato so tudi rangi in $r_s$ enaki.
+ naklon $b$
- determinacijski koeficient $R^2$
~ $R^2 = r^2$, $r$ pa se pri spremembi enote ne spremeni.
> Naklon ima enoto. $0{,}004\,\mathrm{mm}$ na milimeter dežja je isto kot $0{,}04\,\mathrm{mm}$ na centimeter dežja: število je desetkrat večje.

? Na sliki je pet dreves ob cesti: oddaljenost od ceste in pokritost debla z lišaji. Odčitaj range in izračunaj Spearmanov koeficient $r_s$.
:::risba graf
opis: Pet točk. Pri 10 m je pokritost 4 %, pri 20 m 10 %, pri 30 m 8 %, pri 40 m 18 %, pri 50 m 14 %.
x: 0 .. 60 | 10 | oddaljenost [m]
y: 0 .. 20 | 2 | pokritost [%]
točka: 10; 4 | | desno | modra
točka: 20; 10 | | desno | modra
točka: 30; 8 | | desno | modra
točka: 40; 18 | | desno | modra
točka: 50; 14 | | desno | modra
:::
= 0,80 | 0,005
~ 0,20 | To je $\frac{6 \cdot 4}{5 \cdot 24}$; pozabil si odšteti od $1$.
~ 0,97 | V števcu manjka faktor $6$.
~ 0,82 | To je Pearsonov koeficient iz izmerjenih vrednosti, ne iz rangov.
> Rangi pokritosti so $1, 3, 2, 5, 4$, razlike $0, -1, 1, -1, 1$, vsota kvadratov je $4$. Zato je $r_s = 1 - \frac{24}{120} = 0{,}80$.

? V $30$ gozdnih revirjih je število pasti za lubadarja pozitivno povezano s številom napadenih smrek ($r = 0{,}7$). Katera razlaga povezanosti je najverjetnejša?
- Podatki dokazujejo, da pasti povzročajo napade.
~ Korelacija ne pove smeri. Podatki so opazovalni, pasti niso bile naključno razporejene.
+ Kjer je napadenih več smrek, gozdarji postavijo več pasti.
- Povezanost je pri tako majhnem $r$ samo naključna.
~ Pri $n = 30$ je $t = \frac{0{,}7\sqrt{28}}{\sqrt{0{,}51}} = 5{,}2$, kar je zelo malo verjetno po naključju.
> Vzročna smer je tu verjetno obratna: napadenost je vzrok, število pasti posledica. Iz samega $r$ tega ne vidimo, pomaga poznavanje dela v gozdu.

? Študentka z $n = 12$ pari meritev računa: (1) $b = \frac{30}{50} = 0{,}6$; (2) $\mathrm{SSR} = 0{,}6 \cdot 30 = 18$ in $\mathrm{SSE} = 48 - 18 = 30$; (3) $\mathrm{MSE} = \frac{30}{11} = 2{,}73$; (4) $F = \frac{18}{2{,}73} = 6{,}6$. Dano je $S_{xx} = 50$, $S_{xy} = 30$, $S_{yy} = 48$. V katerem koraku je prva napaka?
- V koraku 1
~ Naklon je $\frac{S_{xy}}{S_{xx}} = \frac{30}{50}$, kot je zapisala.
- V koraku 2
~ $\mathrm{SSR} = bS_{xy}$ in $\mathrm{SSE} = S_{yy} - \mathrm{SSR}$ sta pravilna.
+ V koraku 3
- V koraku 4
~ Postopek $F = \frac{\mathrm{SSR}}{\mathrm{MSE}}$ je pravilen; napačno število je prišlo že iz prejšnjega koraka.
> Ocenili smo $a$ in $b$, zato je prostostnih stopenj $12 - 2 = 10$. Pravilno je $\mathrm{MSE} = 3$ in $F = 6$.

? Razvrsti korake regresijske analize od prvega do zadnjega.
1. Narišemo razsevni diagram in izberemo obliko modela.
2. Z najmanjšimi kvadrati ocenimo $a$ in $b$.
3. Izračunamo ostanke in na sliki preverimo predpostavke.
4. Z F-testom preizkusimo, ali je naklon različen od nič.
5. Rezultat razložimo in napovemo $y$ znotraj izmerjenega območja.
> Ostanke dobimo šele, ko imamo premico. Testu verjamemo šele, ko so predpostavke preverjene, napoved pa je smiselna na koncu.

:::simboli
x_i | vrednost pojasnjevalne spremenljivke pri $i$-ti enoti | | | v uvodnem zgledu padavine v mm
y_i | vrednost odvisne spremenljivke pri $i$-ti enoti | | | v uvodnem zgledu širina letnice v mm
x | pojasnjevalna spremenljivka | |
y | odvisna spremenljivka | |
\bar x, \bar y | povprečji meritev | \bar x = \frac1n\sum x_i |
n | število parov meritev | | –
i | zaporedna številka enote | | –
S_{xy} | vsota produktov odklonov | S_{xy} = \sum(x_i - \bar x)(y_i - \bar y) |
S_{xx} | vsota kvadratov odklonov $x$ | S_{xx} = \sum(x_i - \bar x)^2 |
S_{yy} | vsota kvadratov odklonov $y$ | S_{yy} = \mathrm{SSR} + \mathrm{SSE} |
r | Pearsonov korelacijski koeficient | r = \frac{S_{xy}}{\sqrt{S_{xx}S_{yy}}} | –
r_s | Spearmanov koeficient | r_s = 1 - \frac{6\sum d_i^2}{n(n^2 - 1)} | – | kratka formula velja brez enakih vrednosti
d_i | razlika rangov $i$-te enote | | –
q | pomožna kvadratna funkcija v dokazu | q(t) = S_{xx}t^2 - 2S_{xy}t + S_{yy} |
t | testna statistika za naklon (v dokazu realno število) | t = \frac{b}{\sqrt{\mathrm{MSE}/S_{xx}}} | –
Y_i | odvisna spremenljivka kot slučajna spremenljivka | Y_i = \beta_0 + \beta_1x_i + \varepsilon_i |
\beta_0 | prava začetna vrednost premice | |
\beta_1 | pravi naklon premice | |
\varepsilon_i | slučajni odklon | |
\hat y | napoved premice | \hat y = a + bx |
a | ocenjena začetna vrednost | a = \bar y - b\bar x |
b | ocenjeni naklon | b = \frac{S_{xy}}{S_{xx}} |
Q | vsota kvadratov kot funkcija $a$ in $b$ | Q = \sum(y_i - a - bx_i)^2 |
\mathrm{SSR} | vsota kvadratov regresije | \mathrm{SSR} = b\,S_{xy} |
\mathrm{SSE} | vsota kvadratov ostankov | \mathrm{SSE} = \sum e_i^2 |
\mathrm{MSE} | srednji kvadrat ostankov | \mathrm{MSE} = \frac{\mathrm{SSE}}{n - 2} | | ocenjuje $\sigma^2$
R | oznaka v determinacijskem koeficientu $R^2$ | R^2 = \frac{\mathrm{SSR}}{S_{yy}} | –
F | statistika analize variance | F = \frac{\mathrm{SSR}}{\mathrm{MSE}} | –
u, v | logaritma premera in mase | u = \ln d,\ v = \ln B | –
d | prsni premer drevesa | | cm
B | suha masa nadzemnega dela | B = Ad^k | kg
A | množitelj potenčnega ali eksponentnega modela | |
k | eksponent potenčnega modela | | –
S_{uu}, S_{uv}, S_{vv} | vsote odklonov za logaritme | S_{uv} = \sum uv - \frac{\sum u\sum v}{n} | –
z | globina | | km
\varphi | poroznost | \varphi = \varphi_0e^{-cz} | \% 
\varphi_0 | poroznost na površini | | \%
c | koeficient upadanja poroznosti | | km^{-1}
S_{zz}, S_{z\varphi}, S_{\varphi\varphi}, S_{z\ln\varphi} | vsote odklonov za globino in poroznost | |
:::

<<RACUN
vrednost: 280/sqrt(70000*1.6) | 0.84
vrednost: 280/70000 | 0.004
vrednost: 2-0.004*300 | 0.8
vrednost: 1.12/(0.48/5) | 11.67
vrednost: 0.4^2+0.4^2+4*0.2^2 | 0.48
vrednost: 1.12/1.6 | 0.7
vrednost: 201/sqrt(17.5*2814) | 0.91
vrednost: -4500/sqrt(900000*23.04) | -0.988
vrednost: 12-0.005*1000 | 7
vrednost: 1-6*4/(7*48) | 0.93
vrednost: 125.38-38.4^2/12 | 2.5
vrednost: 220.272-38.4*66.96/12 | 6
vrednost: 388.4368-66.96^2/12 | 14.8
vrednost: 5.58-2.4*3.2 | -2.1
vrednost: exp(-2.1) | 0.122
vrednost: 14.4/14.8 | 0.973
vrednost: 0.4/sqrt(0.04/2.5) | 3.16
vrednost: exp(-2.1+2.4*ln(30)) | 429.6
vrednost: 48^2+31^2+19^2+11^2+7^2-116^2/5 | 1104.8
vrednost: 102^2/(10*1104.8) | 0.94
vrednost: 4.4^2+2.4^2+4.2^2+2^2+4.2^2 | 64.4
vrednost: -2*3.871-3.434+2.398+2*1.946 | -4.886
vrednost: 43.6-10.2*5 | -7.4
vrednost: 49.2*exp(-0.489*5) | 4.3
vrednost: 90/(360/18) | 4.5
vrednost: sqrt(90/450) | 0.45
vrednost: 1-6*4/(5*24) | 0.8
vrednost: 0.7*sqrt(28)/sqrt(1-0.7^2) | 5.2
vrednost: 18/(30/10) | 6
vrednost: -1/log(2,10) | -3.32
enako: (S+S-2*S*r) | 2*S*(1-r)
>>
