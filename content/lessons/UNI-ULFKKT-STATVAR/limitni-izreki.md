---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Konec 17. stoletja je Jakob Bernoulli naletel na težavo, ki je kocke in karte niso poznale. Pri kocki verjetnost preštejemo iz simetrije. Kolikšna pa je verjetnost, da bo človek dočakal 60 let? Tu simetrije ni, ostane le štetje primerov. Zavarovalnice in državni uradi so prav take številke potrebovali. Bernoulli je zato hotel **dokazati**, da se delež v dolgem nizu opazovanj res približa neznani verjetnosti. Dokaz je izšel leta 1713, po njegovi smrti.

Abraham de Moivre se je nato vprašal natančneje: kako veliko je tipično odstopanje? Pri računanju binomskih verjetnosti za veliko poskusov je našel zvonasto krivuljo.

Odgovora danes uporabljajo povsod, kjer sklepamo iz ponavljanja: pri meritvi toka v vezju, deležu okuženih živali, obremenitvi strežnika in alarmu za sevanje. Prvi pove, zakaj povprečje deluje, drugi, koliko mu smemo zaupati.

## Razlaga

### En primer do konca: čas padanja

Študentka z ročno štoparico meri čas padanja kroglice. Pravi čas $\mu$ je neznan. Ena meritev ima pričakovano vrednost $\mu$ in standardni odklon $\sigma = 0{,}2\,\mathrm{s}$. Meritve so neodvisne. Koliko jih potrebuje, da bo povprečje z verjetnostjo vsaj 0,95 od $\mu$ odstopalo manj kot $0{,}1\,\mathrm{s}$?

**Prvi korak: povprečje niha manj.** Za povprečje $\bar X_n$ meritev $X_1, \dots, X_n$ iz pravil za pričakovano vrednost in disperzijo sledi

$$E(\bar X_n) = \mu$$

$$D(\bar X_n) = \frac{n\sigma^2}{n^2} = \frac{\sigma^2}{n}$$

$$\sigma(\bar X_n) = \frac{\sigma}{\sqrt{n}}$$

| $n$ meritev | odklon povprečja |
|---|---|
| 1 | 0,2 s |
| 4 | 0,1 s |
| 25 | 0,04 s |
| 100 | 0,02 s |

:::premisli
Študentka ima 25 meritev in bi rada negotovost povprečja razpolovila. Sošolec predlaga, naj število meritev podvoji. Zakaj to ne zadošča in koliko jih mora zares še dodati?
---
Še 75. Odklon pada s korenom iz $n$, zato polovična negotovost zahteva štirikrat toliko meritev, skupaj 100. Podvojitev na 50 bi odklon zmanjšala le za faktor $\sqrt{2}$.
:::

**Drugi korak: od odklona do verjetnosti.** O obliki porazdelitve ne vemo ničesar. Kljub temu lahko verjetnost velikega odstopanja omejimo.

**Izrek (neenakost Čebiševa).** Če ima $Y$ pričakovano vrednost in končno disperzijo, za vsak $\varepsilon > 0$ velja

$$P(|Y - E(Y)| \ge \varepsilon) \le \frac{D(Y)}{\varepsilon^2}$$

**Dokaz.** Naj bo $I = 1$, če je $|Y - E(Y)| \ge \varepsilon$, in $I = 0$ sicer. Vedno velja $\varepsilon^2 I \le (Y - E(Y))^2$: pri $I = 1$ po definiciji dogodka, pri $I = 0$ zato, ker kvadrat ni negativen. Vzamemo pričakovani vrednosti obeh strani in dobimo $\varepsilon^2 P(|Y - E(Y)| \ge \varepsilon) \le D(Y)$. $\blacksquare$

**Tretji korak: vstavimo.** Za štoparico je $D(\bar X_n) = \frac{0{,}04}{n}$ in $\varepsilon = 0{,}1$. Verjetnost prevelikega odstopanja je največ $\frac{0{,}04}{0{,}01\,n} = \frac{4}{n}$. Pogoj $\frac{4}{n} \le 0{,}05$ da $n \ge 80$. Osemdeset meritev zagotovo zadošča.

### Posplošitev: zakon velikih števil

Zgornji račun ni vezan na štoparico. Meja $\frac{\sigma^2}{n\varepsilon^2}$ gre pri vsakem $\varepsilon$ proti 0, ko $n$ raste.

**Izrek (šibki zakon velikih števil).** Naj bodo $X_1, X_2, \dots$ neodvisne slučajne spremenljivke z enako pričakovano vrednostjo $\mu$ in enako končno disperzijo $\sigma^2$. Potem za vsak $\varepsilon > 0$ velja

$$\lim_{n \to \infty} P(|\bar X_n - \mu| \ge \varepsilon) = 0$$

Pravimo, da $\bar X_n$ **konvergira k $\mu$ v verjetnosti**.

**Dokaz.** Zaradi neodvisnosti je $D(\bar X_n) = \frac{\sigma^2}{n}$. Po neenakosti Čebiševa je

$$0 \le P(|\bar X_n - \mu| \ge \varepsilon) \le \frac{\sigma^2}{n\varepsilon^2}$$

Desna stran gre proti 0, zato gre proti 0 tudi verjetnost. $\blacksquare$

**Posledica (Bernoulli).** Poskus neodvisno ponavljamo, dogodek $A$ ima vsakič verjetnost $p$. Naj bo $X_i = 1$ ob dogodku $A$ v $i$-tem poskusu in 0 sicer. Potem je $\mu = p$, povprečje pa je **relativna frekvenca** $\frac{S_n}{n}$, kjer je $S_n = X_1 + \dots + X_n$ število uspehov. Relativna frekvenca v verjetnosti konvergira k $p$. To je Bernoulli iskal.

:::premisli
Detektor je v prvih 10 poskusih zaznal 10 delcev, čeprav je verjetnost zaznave $0{,}5$. Zakaj zakon velikih števil ne pomeni, da bo zdaj nekaj časa zaznaval manj?
---
Poskusi so neodvisni in detektor nima spomina. Presežek 5 zaznav se ne popravi, ampak razvodeni: po naslednjih 1000 poskusih je pričakovani delež $\frac{510}{1010} \approx 0{,}505$. Izravnava se delež, ne število.
:::

### Oblika nihanja: centralni limitni izrek

Čebišev ne pozna oblike porazdelitve, zato je previden. Poglejmo, kakšna oblika nastane pri seštevanju. Napaka zaokroževanja na zaslonu merilnika je enakomerna. Seštejmo takih napak eno, dve ali veliko in vsoto standardizirajmo (odštejemo pričakovano vrednost, delimo z odklonom):

:::risba graf
opis: Tri gostote standardiziranih vsot. Pri eni napaki je gostota vodoravna črta na višini 0,29 med −1,73 in 1,73. Pri dveh je trikotnik z vrhom 0,41 nad 0 in ogliščema pri −2,45 in 2,45. Normalna krivulja je zvonasta, z vrhom 0,40, in se trikotniku že dobro prilega.
x: -4 .. 4 | 1 | z
y: 0 .. 0,5 | 0,1 | gostota
črta: -1,7321; 0 -> -1,7321; 0,2887 -> 1,7321; 0,2887 -> 1,7321; 0 | siva
črta: -2,4495; 0 -> 0; 0,4082 -> 2,4495; 0 | oranžna črtkano
f: 0,39894*exp(-x^2/2) | modra debelo
napis: -2,5; 0,29 | n = 1 | sredina | siva
napis: 1,7; 0,42 | n = 2 (črtkano) | sredina | oranžna
napis: 2,9; 0,12 | normalna | sredina | modra
podnapis: Standardizirana vsota ene in dveh napak ter normalna krivulja
:::

Ena napaka je ploščata, dve dasta trikotnik, z več členi se vsota normalni krivulji še bolj približa. Presenetljivo je, da se to zgodi skoraj ne glede na začetno obliko.

**Izrek (centralni limitni izrek, CLI).** Naj bodo $X_1, X_2, \dots$ neodvisne in **enako porazdeljene** s pričakovano vrednostjo $\mu$ in končno disperzijo $\sigma^2 > 0$. Za vsako realno število $z$ velja

$$\lim_{n \to \infty} P\left(\frac{S_n - n\mu}{\sigma\sqrt{n}} \le z\right) = \Phi(z)$$

kjer je $\Phi$ porazdelitvena funkcija standardne normalne porazdelitve. Pravimo, da standardizirana vsota **konvergira v porazdelitvi** (dokaz je skiciran v »Bolj natančno«).

V praksi za dovolj velik $n$ uporabimo približka (v oklepaju sta pričakovana vrednost in standardni odklon)

$$S_n \approx N(n\mu,\ \sigma\sqrt{n})$$

$$\bar X_n \approx N\left(\mu,\ \frac{\sigma}{\sqrt{n}}\right)$$

**Kdaj je $n$ dovolj velik?** Splošne meje ni. Pogosto vodilo je $n \ge 30$; pri simetričnih porazdelitvah, ki ne dajejo redkih velikih odstopanj, pogosto zadošča manj, pri močno nesimetričnih navadno potrebujemo več. Za binomsko porazdelitev (de Moivre–Laplaceov izrek) navadno zahtevamo $np \ge 10$ in $n(1-p) \ge 10$.

Močno nesimetričen je na primer čas, v katerem strežnik obdela en zahtevek: eksponenten, s pričakovano vrednostjo in odklonom 2 ms. V skici povečuj $n$ in primerjaj grafa. Prvi kaže, kam gre povprečje, drugi pa, kakšne oblike je njegovo nihanje.

:::skica povprecja/oblika
opis: Interaktivna skica z dvema grafoma gostote povprečja n eksponentnih časov s pričakovano vrednostjo 2 ms. Učenec spreminja n od 1 do 100. V milisekundah se krivulja zoži okrog 2, odklon pade z 2 ms na 0,2 ms. V standardnih odklonih širina ostane enaka, nesimetrična krivulja pa se približa normalni. Ploščina desno od 1,5 odklona je pri n = 1 enaka 0,082, pri n = 100 pa 0,072; pod normalno krivuljo je 0,067.
:::

**Popravek za zveznost.** Binomska spremenljivka $X$ zavzame le cela števila, normalna pa vsa. Stolpec pri celem številu $k$ sega od $k - 0{,}5$ do $k + 0{,}5$, zato

$$P(X \ge k) \approx 1 - \Phi\left(\frac{k - 0{,}5 - np}{\sqrt{np(1-p)}}\right)$$

**Nazaj k štoparici.** S CLI zahtevamo $1{,}96 \cdot \frac{0{,}2}{\sqrt{n}} \le 0{,}1$, ker je $\Phi(1{,}96) = 0{,}975$ in zunaj na vsaki strani ostane 0,025. Dobimo $\sqrt{n} \ge 3{,}92$ in $n \ge 15{,}4$, torej 16 meritev namesto 80. Ker je 16 malo, je to le ocena: velja, če je porazdelitev povprečja že dovolj blizu normalni. Samo simetrija napak tega ne zagotovi. Čebišev take predpostavke ne potrebuje, zato je 80 dokazana meja, 16 pa ne.

## Rešeni primeri

Vrednosti: $\Phi(1{,}19) = 0{,}8830$; $\Phi(1{,}5) = 0{,}9332$; $\Phi(1{,}96) = 0{,}975$; $\Phi(2) = 0{,}9772$.

### Primer 1: povprečje sto meritev toka

Tokovni senzor v napajalniku je šumen: ena meritev toka ima pričakovano vrednost $\mu$ in standardni odklon $0{,}5\,\mathrm{mA}$. Tok neodvisno izmerimo 100-krat. S kolikšno verjetnostjo je povprečje od $\mu$ oddaljeno manj kot $0{,}1\,\mathrm{mA}$?

**Podatki:** $\sigma = 0{,}5\,\mathrm{mA}$, $n = 100$, meja odstopanja $\varepsilon = 0{,}1\,\mathrm{mA}$
**Iščemo:** $P(|\bar X_n - \mu| < \varepsilon)$

:::formula
$z = \frac{\varepsilon}{\sigma/\sqrt{n}}$

$P(|\bar X_n - \mu| < \varepsilon) \approx 2\Phi(z) - 1$
:::

**Rešitev:**

1. Odklon povprečja je $\frac{0{,}5}{\sqrt{100}} = 0{,}05$ (v mA).
2. Meja je oddaljena $z = \frac{0{,}1}{0{,}05} = 2$ odklona.
3. Normalna krivulja je simetrična, zato $2 \cdot 0{,}9772 - 1 = 0{,}9544$.
4. Odgovor: verjetnost je približno 0,954.

### Primer 2: kopičenje napak zaokroževanja

Banka obračuna obresti na 300 računih in vsak znesek zaokroži na cel cent. Program nato zaokrožene zneske sešteje. Napake zaokroževanja so neodvisne in enakomerne na $[-0{,}5; 0{,}5]$ centa. S kolikšno verjetnostjo se vsota od točne razlikuje za več kot 10 centov?

**Podatki:** $n = 300$, napaka $X_i$ enakomerna na $[-0{,}5; 0{,}5]$ centa, meja 10 centov
**Iščemo:** $P(|S_n| > 10)$

:::formula
Enakomerna: $\mu = \frac{a+b}{2}$, $\sigma^2 = \frac{(b-a)^2}{12}$

$S_n \approx N(n\mu, \sigma\sqrt{n})$
:::

**Rešitev:**

1. Ena napaka ima $\mu = 0$ in $\sigma^2 = \frac{1}{12}$ (interval je dolg 1).
2. Pri neodvisnih se disperzije seštejejo: $D(S_n) = \frac{300}{12} = 25$, odklon vsote je 5 centov.
3. $z = \frac{10}{5} = 2$. Upoštevamo oba repa: $2 \cdot (1 - 0{,}9772) = 0{,}0456$.
4. Odgovor: verjetnost je približno 0,046. V najslabšem primeru bi bila napaka 150 centov, a je to praktično nemogoče.

### Primer 3: okuženi klopi (raven izpita)

Biologi na travniku naberejo klope in z molekularnim testom ugotavljajo, kateri nosijo borelijo (bakterijo, ki povzroča lymsko boreliozo). Vsak klop je neodvisno okužen z verjetnostjo $p$.

a) Naj bo $p = 0{,}2$. S kolikšno verjetnostjo je med 400 klopi vsaj 90 okuženih?

b) Zdaj $p$ ni znan. Najmanj koliko klopov moramo pregledati, da se relativna frekvenca z verjetnostjo vsaj 0,95 od $p$ razlikuje za največ 0,02, ne glede na $p$? Primerjaj oceni CLI in Čebiševa.

**Podatki:** a) $n = 400$, $p = 0{,}2$, $k = 90$; b) $\varepsilon = 0{,}02$, verjetnost vsaj $0{,}95$, $p$ neznan
**Iščemo:** a) $P(X \ge 90)$; b) najmanjši $n$

:::formula
$z = \frac{k - 0{,}5 - np}{\sqrt{np(1-p)}}$

$n \ge \frac{1{,}96^2\,p(1-p)}{\varepsilon^2}$ in $p(1-p) \le \frac{1}{4}$
:::

**Rešitev:**

1. a) $np = 400 \cdot 0{,}2 = 80$ in $n(1-p) = 320$, oboje je več kot 10, zato normalni približek smemo uporabiti.
2. Odklon je $\sqrt{400 \cdot 0{,}2 \cdot 0{,}8} = 8$.
3. S popravkom za zveznost: $z = \frac{89{,}5 - 80}{8} \approx 1{,}19$.
4. Iskana verjetnost je
   $$\begin{aligned}P(X \ge 90) &\approx 1 - 0{,}8830 \\ &= 0{,}117\end{aligned}$$
   (natančna binomska vrednost je 0,118).
5. b) Funkcija $p(1-p)$ ima maksimum $\frac{1}{4}$ pri $p = \frac{1}{2}$. Kdor vzame ta najslabši primer, ima po normalnem približku dovolj velik vzorec pri vsakem $p$.
6. CLI: pri $p = \frac{1}{2}$ je odklon deleža $\frac{1}{2\sqrt{n}}$. Zahtevamo
   $$1{,}96 \cdot \frac{1}{2\sqrt{n}} \le 0{,}02$$
   torej $\sqrt{n} \ge \frac{1{,}96}{0{,}04} = 49$ in $n \ge 49^2 = 2401$.
7. Čebišev: $\frac{1}{4n \cdot 0{,}02^2} \le 0{,}05$ da $n \ge \frac{1}{4 \cdot 0{,}0004 \cdot 0{,}05} = 12500$.
8. Odgovor: a) približno 0,117; b) po CLI 2401 klopov, po Čebiševu 12 500. Čebiševa meja je dokazana za vsak $n$, ocena CLI je približek.

### Primer 4: zdaj ti

Strežnik obdeluje zahtevke enega za drugim. Časi obdelave so neodvisni in eksponentni s pričakovano vrednostjo 2 ms. S kolikšno verjetnostjo obdelava 100 zahtevkov traja več kot 230 ms?

**Podatki:** $E(X_i) = 2\,\mathrm{ms}$, eksponentna porazdelitev, $n = 100$, meja 230 ms
**Iščemo:** $P(S_n > 230)$

:::formula
Eksponentna: $\sigma = \mu$

$z = \frac{s - n\mu}{\sigma\sqrt{n}}$
:::

**Rešitev:**

1. Pri eksponentni porazdelitvi je odklon enak pričakovani vrednosti, torej $\sigma = 2\,\mathrm{ms}$.
2. Vsota ima pričakovano vrednost $100 \cdot 2 = 200$ in odklon $2 \cdot \sqrt{100} = 20$ (v ms).
3. Standardiziraj mejo in odčitaj verjetnost:

:::premisli
Kolikšna je verjetnost? Ali potrebuješ popravek za zveznost?
---
Meja je pri $z = \frac{230 - 200}{20} = 1{,}5$, zato

$$\begin{aligned}P(S_n > 230) &\approx 1 - 0{,}9332 \\ &= 0{,}0668\end{aligned}$$

Popravka ni, ker je čas zvezna količina.
:::

## Pogoste napake

- **»Izravnava mora priti.«** Po nizu neuspehov kdo pričakuje več uspehov, ker naj bi se delež popravil. Zakon velikih števil govori o deležu pri velikem $n$, ne o naslednjem poskusu.
- **Deljenje z $n$ namesto s $\sqrt{n}$.** Disperzija povprečja je $\frac{\sigma^2}{n}$, zato je odklon $\frac{\sigma}{\sqrt{n}}$. Za desetkrat manjši odklon potrebuješ stokrat več meritev.
- **»Pri velikem $n$ so podatki normalni.«** Posamezni podatki obdržijo svojo porazdelitev. Normalna postaja porazdelitev **vsote** oziroma **povprečja**.
- **Zamenjava vsote in povprečja.** Odklon vsote je $\sigma\sqrt{n}$ in raste, odklon povprečja pada. Pred računom zapiši, katero količino standardiziraš.
- **Uporaba brez pogojev.** Povprečje meritev z istim zamikom ničle se ne približa pravi vrednosti, ampak zamaknjeni. Več ponovitev sistematične napake ne odpravi.

## Povzetek

- **Povprečje** $n$ neodvisnih meritev ima pričakovano vrednost $\mu$ in odklon $\frac{\sigma}{\sqrt{n}}$.
- **Neenakost Čebiševa** velja za vsako porazdelitev s končno disperzijo:
$$P(|Y - E(Y)| \ge \varepsilon) \le \frac{D(Y)}{\varepsilon^2}$$
- **Zakon velikih števil:** $\bar X_n$ v verjetnosti konvergira k $\mu$, relativna frekvenca pa k $p$.
- **Centralni limitni izrek:** za neodvisne, enako porazdeljene spremenljivke s končno pozitivno disperzijo je pri velikem $n$
$$S_n \approx N(n\mu,\ \sigma\sqrt{n})$$
- **Popravek za zveznost:** pri celoštevilskih spremenljivkah mejo premakni za 0,5.
- **Sistematične napake** ponavljanje ne odpravi.

## Za izpit

Znati moraš povedati:

- neenakost Čebiševa s pogoji in dokazom;
- šibki zakon velikih števil s pogoji in dokazom ter Bernoullijevo posledico;
- centralni limitni izrek s pogoji (neodvisnost, enaka porazdelitev, $0 < \sigma^2 < \infty$);
- razliko: zakon pove, **kam** gre povprečje, CLI pa, **kako** okrog tega niha;
- kdaj in zakaj uporabiš popravek za zveznost.

### Naloga 1

Varnostni inženir nastavlja detektor sevanja na vhodu v zbirni center odpadnih kovin. Zaradi naravnega ozadja detektor šteje Poissonovo število sunkov, povprečno 4 na sekundo. Skrit šibek vir doda povprečno 0,5 sunka na sekundo.

a) Merimo 100 s. Najmanj pri koliko sunkih $c$ naj se sproži alarm, da je verjetnost lažnega alarma (brez vira) največ 0,01? Uporabi popravek za zveznost.

b) S kolikšno verjetnostjo ta alarm odkrije vir?

c) Koliko časa moramo meriti, da je verjetnost lažnega alarma 0,01 in verjetnost odkritja 0,95? Popravek zanemari.

Vrednosti: $\Phi(2{,}326) = 0{,}99$; $\Phi(1{,}645) = 0{,}95$; $\Phi(0{,}12) = 0{,}5478$.

**Rešitev:**

1. Število sunkov v 100 s je vsota 100 neodvisnih Poissonovih števil po 1 s, zato velja CLI. Pri Poissonovi porazdelitvi sta pričakovana vrednost in disperzija enaki.
2. a) Brez vira je pričakovana vrednost $4 \cdot 100 = 400$, odklon $\sqrt{400} = 20$. Zahteva: $\frac{c - 0{,}5 - 400}{20} \ge 2{,}326$.
3. Sledi
   $$\begin{aligned}c &\ge 400{,}5 + 20 \cdot 2{,}326 \\ &= 447{,}02\end{aligned}$$
   Najmanjše celo število je $c = 448$.
4. b) Z virom je pričakovana vrednost $4{,}5 \cdot 100 = 450$, odklon $\sqrt{450} \approx 21{,}21$. Meja s popravkom, $448 - 0{,}5$, je pri $z = \frac{447{,}5 - 450}{21{,}21} \approx -0{,}12$. Verjetnost odkritja je
   $$\begin{aligned}1 - \Phi(-0{,}12) &= \Phi(0{,}12) \\ &\approx 0{,}548\end{aligned}$$
5. c) V času $t$ sekund mora meja ležati 2,326 odklona nad povprečjem ozadja in 1,645 odklona pod povprečjem z virom. Ista meja je torej hkrati $4t + 2{,}326\sqrt{4t}$ (lažni alarm) in $4{,}5t - 1{,}645\sqrt{4{,}5t}$ (odkritje).
6. Izenačimo in delimo s $\sqrt{t}$:
   $$\begin{aligned}0{,}5\sqrt{t} &= 2{,}326 \cdot 2 \\ &\quad + 1{,}645 \cdot \sqrt{4{,}5} \\ &\approx 8{,}142\end{aligned}$$
7. Dobimo $\sqrt{t} \approx 16{,}28$ in $t \approx 265$ s.
8. Odgovor: alarm pri 448 sunkih odkrije vir le v približno 55 % primerov; za zanesljivo odkritje merimo približno 265 s.

### Naloga 2

Natančno navedi šibki zakon velikih števil in ga dokaži iz neenakosti Čebiševa. Pokaži, kje v dokazu uporabiš neodvisnost, in povej, ali jo lahko oslabiš. Nato ga uporabi: koncentracija nitrata v rečni vodi ima v enem vzorcu standardni odklon 3 mg/L. Koliko neodvisnih vzorcev po Čebiševu zadošča, da je verjetnost odstopanja povprečja za vsaj 1 mg/L največ 0,05?

**Rešitev:**

1. Izrek: če so $X_1, X_2, \dots$ neodvisne z enako pričakovano vrednostjo $\mu$ in enako končno disperzijo $\sigma^2$, gre $P(|\bar X_n - \mu| \ge \varepsilon)$ proti 0 za vsak $\varepsilon > 0$.
2. Po linearnosti je $E(\bar X_n) = \mu$; tu neodvisnosti ne potrebujemo.
3. Pri disperziji neodvisnost izniči kovariance: $D(\bar X_n) = \frac{1}{n^2} \cdot n\sigma^2 = \frac{\sigma^2}{n}$.
4. Neenakost Čebiševa za $Y = \bar X_n$ da mejo $\frac{\sigma^2}{n\varepsilon^2}$, ki gre pri stalnem $\varepsilon$ proti 0. $\blacksquare$
5. Neodvisnost smo uporabili samo v točki 3, zato zadošča, da so spremenljivke paroma nekorelirane.
6. Za reko mora veljati $\frac{3^2}{n \cdot 1^2} \le 0{,}05$, torej $n \ge \frac{9}{0{,}05} = 180$ vzorcev.
7. Vzorci, vzeti v isti uri, imajo pozitivne kovariance. Disperzija povprečja je tedaj večja od $\frac{\sigma^2}{n}$ in 180 vzorcev lahko ne zadošča.

### Naloga 3

Generator naključnih bitov za šifrirne ključe neodvisno vrača 0 in 1, vsakega z verjetnostjo $\frac{1}{2}$. Naj bo $S_n$ število enic med $n$ biti. Utemelji, ali je pravilna trditev: »Ko $n$ raste, gre verjetnost, da se $S_n$ od $\frac{n}{2}$ razlikuje za največ 5, proti 1.«

**Rešitev:**

1. Trditev je napačna. Zakon velikih števil govori o odstopanju deleža $\frac{S_n}{n}$ od $\frac{1}{2}$, ne o odstopanju števila.
2. Disperzija števila enic je $n \cdot \frac{1}{2} \cdot \frac{1}{2} = \frac{n}{4}$, zato je odklon $\frac{\sqrt{n}}{2}$ in raste čez vse meje.
3. Odstopanje 5 je $5 : \frac{\sqrt{n}}{2} = \frac{10}{\sqrt{n}}$ odklona, kar gre proti 0. Naj bo $\delta > 0$ poljuben. Ko je $\frac{10}{\sqrt{n}} \le \delta$, je iskana verjetnost največ verjetnost, da standardizirana vsota leži na $[-\delta, \delta]$. Ta gre po CLI proti $2\Phi(\delta) - 1$.
4. Število $2\Phi(\delta) - 1$ je pri majhnem $\delta$ poljubno blizu 0, zato gre iskana verjetnost proti **0**, ne proti 1.

## Drugače: Z analogijo

Predstavljaj si človeka v gosti megli. Vsako sekundo vrže kovanec in stopi korak levo ali korak desno.

- **Lega** po $n$ korakih je vsota $S_n$. Človek se počasi oddaljuje od izhodišča, a ne za $n$ korakov, ker se jih večina izniči. Tipična oddaljenost je $\sqrt{n}$: po 100 korakih okrog 10, po 10 000 okrog 100.
- **Povprečni korak** je $\frac{S_n}{n}$. Po 100 korakih je tipično velik 0,1, po 10 000 le še 0,01. Gre proti 0, in to je zakon velikih števil.
- **Množica ljudi.** Naj iz iste točke krene tisoč ljudi. Po dolgem času jih je največ blizu izhodišča, proti robovom vedno manj. Obris množice je zvon, in to je centralni limitni izrek.

Megla razloži tudi »izravnavo«: človek, ki je zašel 10 korakov v desno, ne ve, kje je izhodišče, in ga nič ne vleče nazaj. Enako naključno gibanje molekul opazimo kot difuzijo.

Analogija ima mejo: koraki morajo biti neodvisni in brez prednostne smeri. Če veter vse potiska v desno, se povprečni korak približa povprečnemu zanosu vetra, ne 0. Tako deluje sistematična napaka.

## Drugače: Uporaba v stroki

- **Mikrobiologija.** Število kolonij (skupkov bakterij, ki zrastejo vsak iz ene celice) na gojitveni plošči je Poissonovo. Pri 100 preštetih kolonijah je relativni odklon $\frac{1}{\sqrt{100}} = 10\,\%$, zato seštejemo več plošč.
- **Elektronika.** Osciloskop, ki riše napetost v odvisnosti od časa, povpreči ponovitve istega signala. Pri 16 ponovitvah se neodvisni šum zmanjša na četrtino.
- **Zavarovalništvo.** Z več neodvisnimi policami se povprečna škoda ustali. Ob poplavi škode niso neodvisne, zato izrek tam ne pomaga.

## Drugače: Bolj natančno

**Skica dokaza CLI.** Predpostavimo, da **momentno rodovna funkcija** $M(t) = E(e^{tY})$ standardizirane spremenljivke $Y = \frac{X_i - \mu}{\sigma}$ obstaja v okolici 0. Ker je $E(Y) = 0$ in $E(Y^2) = 1$, je njen razvoj $M(t) = 1 + \frac{t^2}{2} + o(t^2)$. Funkcija standardizirane vsote je zaradi neodvisnosti produkt $n$ enakih faktorjev:

$$\left(M\left(\frac{t}{\sqrt{n}}\right)\right)^n = \left(1 + \frac{t^2}{2n} + o\left(\frac{1}{n}\right)\right)^n \to e^{t^2/2}$$

Limita je momentno rodovna funkcija standardne normalne porazdelitve. Izrek o zveznosti pove, da zato konvergirajo tudi porazdelitvene funkcije. Splošni dokaz uporabi karakteristične funkcije, ki vedno obstajajo.

**Hitrost.** Če obstaja $E(|X_i - \mu|^3)$, je napaka normalnega približka največ reda $\frac{1}{\sqrt{n}}$ (Berry–Esseenova neenakost). Meja raste z razmerjem $\frac{E(|X_i - \mu|^3)}{\sigma^3}$, ki je pri močno nesimetričnih porazdelitvah veliko, zato splošno vodilo $n \ge 30$ ni jamstvo.

**Krepki zakon.** Za neodvisne, enako porazdeljene spremenljivke s pričakovano vrednostjo $\mu$ velja celo $P(\lim \bar X_n = \mu) = 1$. Disperzija za to ni potrebna, pričakovana vrednost pa je.

**Ko odpove vse.** Cauchyjeva porazdelitev nima pričakovane vrednosti. Povprečje $n$ takih neodvisnih meritev ima natanko isto porazdelitev kot ena sama, zato ponavljanje ne pomaga.

## Preveri se

? Katera od naštetih količin **ne** sodi med druge, ker njena porazdelitev ni približno normalna?
- vsota pik pri 200 metih kocke
~ To je vsota 200 neodvisnih, enako porazdeljenih števil s končno disperzijo, zato velja CLI.
- povprečje 100 eksponentnih časov med razpadi
~ Posamezni čas ni normalen, povprečje stotih pa že približno je.
+ čas do prvega razpada, če ga izmerimo enkrat
- število zaznanih fotonov med 1000, če je verjetnost zaznave 0,3
~ To je vsota 1000 indikatorjev; $np = 300$ in $n(1-p) = 700$ sta dovolj velika.
> En sam čas ni vsota veliko prispevkov. Ostane eksponentno porazdeljen in močno nesimetričen.

? Ena meritev razdalje ima standardni odklon 0,6 mm. Najmanj koliko neodvisnih meritev potrebuješ, da bo odklon povprečja največ 0,05 mm?
= 144
~ 12 | To je $\sqrt{n}$. Razmerje $0{,}6 : 0{,}05 = 12$ moraš še kvadrirati.
~ 4 | Razmerje 12 si korenil ($\sqrt{12} \approx 3{,}5$) namesto kvadriral. Neznanka $n$ je pod korenom, zato enačbo kvadriramo.
> $\sqrt{n} \ge \frac{0{,}6}{0{,}05} = 12$, torej $n \ge 144$.

? Krivulji kažeta gostoti odstopanja povprečja $d = \bar X_n - \mu$ za dve seriji meritev z istim merilnikom. Zakaj je krivulja B ožja od krivulje A?
:::risba graf
opis: Dve zvonasti krivulji s središčem pri 0; vodoravna os d je odstopanje povprečja od prave vrednosti. Krivulja A je širša, črtkana, z vrhom 0,4. Krivulja B je dvakrat ožja, polna, z vrhom 0,8.
x: -4 .. 4 | 1 | d
y: 0 .. 1 | 0,2 | gostota
f: 0,39894*exp(-x^2/2) | oranžna črtkano
f: 0,79788*exp(-2*x^2) | modra debelo
napis: 2,1; 0,2 | A | sredina | oranžna
napis: 0,9; 0,7 | B | sredina | modra
:::
- Serija B ima dvakrat več meritev.
~ Dvakrat več meritev zoži krivuljo le za faktor $\sqrt{2} \approx 1{,}4$, ne za 2.
+ Serija B ima štirikrat več meritev.
- Posamezne meritve v seriji B so natančnejše, ker jih je več.
~ Merilnik je isti, zato je odklon posamezne meritve enak. Manjši je le odklon povprečja.
> Vrh B je dvakrat višji, krivulja dvakrat ožja. Odklon $\frac{\sigma}{\sqrt{n}}$ se razpolovi, ko je $n$ štirikrat večji.

? Pri 64 neodvisnih meritvah s $\sigma = 4$ iščemo $P(\bar X_n > \mu + 1)$. V katerem koraku je napaka?
- Korak 1: $E(\bar X_n) = \mu$.
~ Ta korak je pravilen: pričakovana vrednost povprečja je enaka $\mu$ zaradi linearnosti.
+ Korak 2: odklon povprečja je $4 : 64 = 0{,}0625$.
- Korak 3: mejo standardiziramo tako, da odstopanje 1 delimo z odklonom povprečja.
~ Postopek standardizacije je pravilen. Napačno je le število, ki pride iz koraka 2.
- Korak 4: verjetnost je $1 - \Phi(z)$, ker iščemo desni rep.
~ Tudi to drži: $\Phi(z)$ je ploščina levo od $z$, iščemo pa desno.
> Deliti moramo s $\sqrt{64} = 8$: odklon je 0,5, $z = 2$ in verjetnost približno 0,023.

? Razvrsti korake za izračun $P(X \ge k)$ pri binomski porazdelitvi z normalnim približkom.
1. Preveri, da sta $np$ in $n(1-p)$ dovolj velika.
2. Izračunaj pričakovano vrednost $np$ in odklon $\sqrt{np(1-p)}$.
3. Zaradi celih števil premakni mejo na $k - 0{,}5$ in od nje odštej $np$.
4. Razliko deli z odklonom, da dobiš $z$.
5. Odčitaj $\Phi(z)$ in izračunaj $1 - \Phi(z)$.
> Pogoj preverimo pred računom. Popravek naredimo pred deljenjem z odklonom, ker je 0,5 izražena v enotah števila uspehov, ne v odklonih.

:::simboli
X_i, X_1, X_2 | posamezna meritev oziroma člen vsote | | | enoto pove primer
X | število uspehov (binomska spremenljivka) | | –
\bar X_n | povprečje $n$ meritev | \bar X_n = \frac{S_n}{n} | | enota ene meritve
S_n | vsota $n$ meritev | S_n = X_1 + \dots + X_n | | enota ene meritve
Y | slučajna spremenljivka s končno disperzijo | | 
E | pričakovana vrednost | | 
D | disperzija | | | kvadrat enote spremenljivke
\mu | pričakovana vrednost ene meritve | \mu = E(X_i) | 
\sigma | standardni odklon ene meritve | \sigma = \sqrt{D(X_i)} | 
n | število meritev oziroma poskusov | | –
\varepsilon | meja odstopanja | | | ista enota kot meritev
P | verjetnost | | –
c | meja za sprožitev alarma | | –
\Phi | porazdelitvena funkcija standardne normalne porazdelitve | | –
z | standardizirana meja | z = \frac{s - n\mu}{\sigma\sqrt{n}} | – | število odklonov od pričakovane vrednosti
s | meja za vsoto | | 
N | normalna porazdelitev | | | v oklepaju pričakovana vrednost in odklon
p | verjetnost uspeha v enem poskusu | | –
k | celoštevilska meja za število uspehov | | –
a, b | krajišči intervala enakomerne porazdelitve | | 
\delta | poljubno majhno pozitivno število (Naloga 3) | | –
M | momentno rodovna funkcija | M(t) = E(e^{tY}) | –
t | spremenljivka momentno rodovne funkcije | | – | v Nalogi 1 je $t$ čas
o | člen, zanemarljiv v primerjavi z izrazom v oklepaju | | 
e | osnova naravnega logaritma | | –
:::

<<RACUN
resi: 4/n=0.05 | n | 80
vrednost: (1.96*0.2/0.1)^2 | 15.4
vrednost: 510/1010 | 0.505
vrednost: 0.1/(0.5/sqrt(100)) | 2
vrednost: 2*0.9772-1 | 0.9544
vrednost: sqrt(300/12) | 5
vrednost: 2*(1-0.9772) | 0.0456
vrednost: sqrt(400*0.2*0.8) | 8
vrednost: (89.5-80)/8 | 1.19
vrednost: 1-0.8830 | 0.117
vrednost: (1.96/(2*0.02))^2 | 2401
resi: 1/(4*n*0.0004)=0.05 | n | 12500
vrednost: (230-200)/(2*sqrt(100)) | 1.5
vrednost: 1-0.9332 | 0.0668
vrednost: 400.5+20*2.326 | 447.02
vrednost: (447.5-450)/sqrt(450) | -0.12
vrednost: 2.326*2+1.645*sqrt(4.5) | 8.142
vrednost: (2*(2.326*2+1.645*sqrt(4.5)))^2 | 265
vrednost: 3^2/0.05 | 180
vrednost: (0.6/0.05)^2 | 144
vrednost: 1/(4/sqrt(64)) | 2
limita: (1+t^2/(2*n))^n | n | oo | exp(t^2/2)
integral: x^2 | x | -1/2 | 1/2 | 1/12
>>
