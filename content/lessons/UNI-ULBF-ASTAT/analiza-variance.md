---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Najprej uganka. Rastlinjak preizkusi sedem substratov za vzgojo sadik. V resnici so vsi enako dobri, a tega nihče ne ve. Agronom primerja višino sadik za vsak par substratov s $t$-testom pri stopnji značilnosti $5\,\%$. Kolikšna je verjetnost, da bo našel vsaj eno »značilno« razliko? Zapiši svojo oceno, preden bereš naprej.

Mnogi rečejo $5\,\%$. Parov pa je $\binom{7}{2} = 21$. Če bi bili testi neodvisni, bi bila verjetnost vsaj enega lažnega odkritja $1 - 0{,}95^{21} = 0{,}66$. Ker si pari delijo iste podatke, testi niso neodvisni; pri velikih vzorcih je prava vrednost okoli $0{,}44$. Agronom torej skoraj v vsakem drugem takem poskusu odkrije razliko, ki je ni, in rastlinjak po nepotrebnem kupuje dražji substrat.

V isto past se ujame mikrobiolog s šestimi antibiotiki, ekolog z osmimi vzorčnimi mesti ob reki ali analitik, ki primerja pet oglasov. Potrebujemo en sam test za vprašanje »so vsa povprečja enaka?« in šele nato nadzorovano primerjavo parov. Prvo opravi **analiza variance** (ANOVA), drugo **post-hoc primerjave**.

## Razlaga

**1. Podatki in vprašanje.** Rastlinjak vzame $15$ enakih semen paradižnika, vsako v svojem loncu, in jih naključno razdeli na tri skupine po pet. Vsaka skupina dobi drug substrat: A, B ali C. Po štirih tednih izmeri višino sadik v centimetrih.

| | višine petih sadik [cm] | povprečje |
|---|---|---|
| A | 10, 12, 11, 13, 14 | 12 |
| B | 14, 15, 13, 17, 16 | 15 |
| C | 11, 13, 12, 15, 14 | 13 |

Spremenljivka, po kateri ločimo skupine (substrat), je **faktor**, njene vrednosti A, B, C so **ravni**. Število skupin označimo s $k$, velikost $i$-te skupine z $n_i$, število vseh meritev z $N = n_1 + \dots + n_k$. Meritev $y_{ij}$ je $j$-ta meritev v $i$-ti skupini, $\bar y_i$ je povprečje skupine, $\bar y$ povprečje vseh meritev.

**Definicija.** Model **enosmerne analize variance** je

$$Y_{ij} = \mu_i + \varepsilon_{ij},$$

kjer je $\mu_i$ neznano pričakovano povprečje $i$-te skupine, $\varepsilon_{ij}$ pa slučajni odklon. Preverjamo domnevi

- $H_0\colon \mu_1 = \mu_2 = \dots = \mu_k$ (faktor nima učinka na povprečje),
- $H_1$: vsaj dve povprečji $\mu_i$ se razlikujeta.

*Hitro preverjanje:* ali $H_1$ trdi, da so vsa tri povprečja različna? Ne. Dovolj je, da eno odstopa.

**2. Dva vira razpršenosti.** Vzorčna povprečja $12$, $15$ in $13$ niso enaka. To samo po sebi ne pove nič, saj bi se razlikovala tudi pri treh enakih substratih. Vprašanje je, ali se razlikujejo *bolj*, kot bi pričakovali zaradi naključnega nihanja med sadikami. Nihanje vidimo znotraj skupin, kjer imajo vse sadike isti substrat.

:::risba graf
opis: Točkovni prikaz višine v treh skupinah po pet sadik, v centimetrih. A: 10 do 14, povprečje 12. B: 13 do 17, povprečje 15. C: 11 do 15, povprečje 13. Vodoravne črte so povprečja skupin, črtkana črta je skupno povprečje 13,3.
x: 0 .. 4 | 1 | substrat
y: 8 .. 19 | 2 | višina [cm]
oznake: ne
oznakax: 1 | A
oznakax: 2 | B
oznakax: 3 | C
oznakay: 10 | 10
oznakay: 12 | 12
oznakay: 15 | 15
oznakay: 17 | 17
črta: 0,2; 13,333 -> 3,8; 13,333 | siva črtkano
črta: 0,7; 12 -> 1,3; 12 | oranžna debelo
črta: 1,7; 15 -> 2,3; 15 | oranžna debelo
črta: 2,7; 13 -> 3,3; 13 | oranžna debelo
točka: 1; 10 | | desno | modra
točka: 1; 11 | | desno | modra
točka: 1; 12 | | desno | modra
točka: 1; 13 | | desno | modra
točka: 1; 14 | | desno | modra
točka: 2; 13 | | desno | modra
točka: 2; 14 | | desno | modra
točka: 2; 15 | | desno | modra
točka: 2; 16 | | desno | modra
točka: 2; 17 | | desno | modra
točka: 3; 11 | | desno | modra
točka: 3; 12 | | desno | modra
točka: 3; 13 | | desno | modra
točka: 3; 14 | | desno | modra
točka: 3; 15 | | desno | modra
podnapis: Črtkano je skupno povprečje, debele črte so povprečja skupin
:::

Odklon meritve od skupnega povprečja razdelimo na dva dela:

$$y_{ij} - \bar y = (\bar y_i - \bar y) + (y_{ij} - \bar y_i).$$

Prvi del pove, koliko odstopa skupina, drugi, koliko odstopa sadika od svoje skupine. Kvadrate seštejemo po vseh meritvah.

**Definicija.** **Vsota kvadratov med skupinami**, **znotraj skupin** in **skupna vsota kvadratov** so

$$\mathrm{SS}_B = \sum_{i=1}^k n_i(\bar y_i - \bar y)^2,$$

$$\mathrm{SS}_W = \sum_{i=1}^k\sum_{j=1}^{n_i}(y_{ij} - \bar y_i)^2,$$

$$\mathrm{SS}_T = \sum_{i=1}^k\sum_{j=1}^{n_i}(y_{ij} - \bar y)^2.$$

Oznake so iz angleščine: *sum of squares*, *between*, *within*, *total*.

**Izrek (razcep vsote kvadratov).** Za poljubne podatke, razdeljene v skupine, velja $\mathrm{SS}_T = \mathrm{SS}_B + \mathrm{SS}_W$.

**Dokaz.** Zgornji razcep odklona kvadriramo in seštejemo. Kvadrata obeh delov dasta $\mathrm{SS}_B$ in $\mathrm{SS}_W$. Mešani člen je $2\sum_i(\bar y_i - \bar y)\sum_j(y_{ij} - \bar y_i)$. Notranja vsota je v vsaki skupini nič, ker je vsota odklonov od lastnega povprečja vedno nič. Mešani člen zato izgine. $\square$

Skupno povprečje višin je $\bar y = \frac{200}{15} = 13{,}33$. Vsaka skupina ima vsoto kvadratov odklonov $10$, zato je $\mathrm{SS}_W = 30$. Med skupinami dobimo

$$\mathrm{SS}_B = 5(1{,}778 + 2{,}778 + 0{,}111) = 23{,}33.$$

*Hitro preverjanje:* kolikšna je $\mathrm{SS}_T$? Seštejemo: $23{,}33 + 30 = 53{,}33$.

**3. Od vsot do ocen variance.** Vsota kvadratov raste s številom členov, zato jo delimo s **prostostnimi stopnjami**. Med skupinami jih je $k - 1$ (odkloni $k$ povprečij imajo eno zvezo), znotraj skupin $N - k$ (vsaka skupina izgubi eno zaradi svojega povprečja). Skupaj jih je $N - 1$. Količnika sta **srednja kvadrata**:

$$\mathrm{MS}_B = \frac{\mathrm{SS}_B}{k - 1}, \qquad \mathrm{MS}_W = \frac{\mathrm{SS}_W}{N - k}.$$

Kaj ocenjujeta? Naj imajo odkloni $\varepsilon_{ij}$ pričakovano vrednost $0$, isto varianco $\sigma^2$ in naj bodo neodvisni.

**Izrek.** Tedaj je $E(\mathrm{MS}_W) = \sigma^2$. Pri enako velikih skupinah ($n_i = n$) je

$$E(\mathrm{MS}_B) = \sigma^2 + \frac{n}{k - 1}\sum_{i=1}^k(\mu_i - \mu)^2,$$

kjer je $\mu = \frac1k\sum_{i=1}^k\mu_i$ povprečje vseh $\mu_i$.

**Izpeljava.** Vzorčna varianca $s_i^2$ je nepristranska cenilka za $\sigma^2$, zato je $E\left((n_i - 1)s_i^2\right) = (n_i - 1)\sigma^2$. Vsota po skupinah da $E(\mathrm{SS}_W) = (N - k)\sigma^2$. Povprečja $\bar Y_i$ so neodvisna, z varianco $\frac{\sigma^2}{n}$ in pričakovanimi vrednostmi $\mu_i$. Vsota kvadratov njihovih odklonov od skupnega povprečja ima zato pričakovano vrednost $(k - 1)\frac{\sigma^2}{n} + \sum_i(\mu_i - \mu)^2$. Pomnožimo z $n$ in delimo s $k - 1$. $\square$

To je jedro metode. Imenovalec vedno oceni samo naključno nihanje. Števec oceni isto, če $H_0$ velja, sicer pa je v povprečju večji. Povprečja torej primerjamo tako, da primerjamo dve oceni variance; od tod ime.

**4. Testna statistika $F$.**

**Izrek.** Naj bodo $\varepsilon_{ij}$ neodvisni in porazdeljeni normalno $N(0, \sigma)$ z istim $\sigma$ v vseh skupinah. Če velja $H_0$, ima

$$F = \frac{\mathrm{MS}_B}{\mathrm{MS}_W}$$

**Fisherjevo porazdelitev** $F(k - 1,\, N - k)$, to je porazdelitev količnika dveh neodvisnih ocen iste variance s $k - 1$ in $N - k$ prostostnimi stopnjami.

$H_0$ zavrnemo, če je $F$ prevelik, torej pri $F \geq F_{k-1,\,N-k;\,1-\alpha}$. Test je vedno **desnostranski**: razlike med povprečji, navzgor ali navzdol, števec samo povečajo.

Za naše sadike je $\mathrm{MS}_B = \frac{23{,}33}{2} = 11{,}67$ in $\mathrm{MS}_W = \frac{30}{12} = 2{,}5$. Rezultate zberemo v **tabelo ANOVA**:

| vir | SS | prostostne stopnje | MS |
|---|---|---|---|
| med skupinami | 23,33 | 2 | 11,67 |
| znotraj skupin | 30,00 | 12 | 2,50 |
| skupaj | 53,33 | 14 | |

Statistika je $F = \frac{11{,}67}{2{,}5} = 4{,}67$, kritična vrednost pri $\alpha = 0{,}05$ pa $F_{2,\,12;\,0{,}95} = 3{,}89$. Ker je $4{,}67 > 3{,}89$, $H_0$ zavrnemo ($p = 0{,}032$).

:::risba graf
opis: Gostota porazdelitve F z 2 in 12 prostostnimi stopnjami pada od 1 proti 0. Navpična črta je pri F = {a:.1}; ploščina pod krivuljo desno od nje je p-vrednost {exp(-6*ln(1+a/6)):.3}. V aplikaciji drsnik premika črto.
x: 0 .. 7 | 1 | F
y: 0 .. 1,1 | 0,2 | gostota
drsnik: a | 0 .. 6 | 0,1 | 3,9 | izračunani F
f: (1+x/6)^(-7) | modra debelo | 0 .. 7
črta: a; 0 -> a; 0,75 | oranžna črtkano
napis: 3,6; 0,95 | F = {a:.1}, p = {(1+a/6)^(-6):.3} | sredina
podnapis: Desno od črte leži ploščina p; pri F okoli 3,9 je p okoli 0,05
:::

:::premisli
V drugem rastlinjaku so povprečja skupin spet $12$, $15$ in $13$, vsaka skupina ima spet pet sadik, a so odkloni znotraj skupin trikrat večji. Napovej, kaj se zgodi s $F$ in s sklepom.
---
Vsote kvadratov znotraj skupin se povečajo devetkrat, $\mathrm{MS}_W = 22{,}5$, števec ostane $11{,}67$. Zato je $F = 0{,}52$ in $H_0$ ne zavrnemo. Enake razlike povprečij se zdaj izgubijo v naključnem nihanju.
:::

V skici preizkusi vsak vir razpršenosti posebej. Najprej pusti povprečja pri miru in povečuj raztros, dokler $F$ ne pade pod kritično vrednost. Nato raztros vrni na začetni, premakni C navzdol do $9$ in opazuj, kateri od srednjih kvadratov se odzove.

:::skica variance/dva-vira
opis: Interaktivna skica. Tri skupine po pet sadik s povprečji 12, 15 in 13 cm: srednji kvadrat med skupinami je 11,67, znotraj skupin 2,50, F je 4,67 in p 0,032. Učenec premika povprečja skupin in raztros. Pri trikratnem raztrosu ostane števec enak, F pade na 0,52.
:::

**5. Predpostavke in kako jih preverimo.** Izrek velja le ob treh predpostavkah. Preverjamo jih na **rezidualih** $e_{ij} = y_{ij} - \bar y_i$, ne na surovih podatkih: ti imajo lahko več vrhov samo zato, ker se povprečja razlikujejo.

| predpostavka | preverjanje | če ne velja |
|---|---|---|
| neodvisnost meritev | načrt poskusa, naključna razporeditev | nov načrt ali drug model |
| normalnost odklonov | Q–Q graf rezidualov, Shapiro–Wilkov test | transformacija, Kruskal–Wallisov test |
| enake variance | graf rezidualov, Levenov test | Welcheva ANOVA, transformacija |

Na Q–Q grafu ležijo normalni reziduali približno na premici. Pri Shapiro–Wilkovem in Levenovem testu majhen $p$ opozori, da predpostavka ne velja. Welcheva ANOVA je različica testa, ki enakih varianc ne zahteva.

Najnevarnejša je kršitev neodvisnosti. Če ekolog iz istega jezera vzame deset vzorcev vode, nima desetih ponovitev »jezera«, ampak eno, izmerjeno desetkrat. Temu rečemo **psevdoreplikacija**; $\mathrm{MS}_W$ je premajhen in $F$ prevelik.

Na zmerno nenormalnost je test pri večjih in enako velikih skupinah precej neobčutljiv, saj so povprečja po centralnem limitnem izreku približno normalna. Za enakost varianc je uporabno hitro pravilo: največji vzorčni standardni odklon naj ne bo več kot dvakrat večji od najmanjšega. Pri koncentracijah in številu bakterijskih kolonij razpršenost pogosto raste s povprečjem; takrat pomaga logaritmiranje podatkov.

**6. Post-hoc primerjave.** Zavrnjena $H_0$ pove, da niso vsa povprečja enaka, ne pa, katera se razlikujejo. Pri $k$ skupinah je $m = \binom k2$ parov. **Družinska napaka** je verjetnost, da med $m$ testi naredimo vsaj eno napako 1. vrste. Prav ta je v uvodni uganki zrasla na $0{,}44$.

**Izrek (Bonferroni).** Če vsakega od $m$ testov opravimo pri stopnji značilnosti $\frac{\alpha}{m}$, je družinska napaka največ $\alpha$, tudi če testi niso neodvisni.

**Dokaz.** Naj bo $A_l$ dogodek, da $l$-ti test zavrne resnično ničelno domnevo; $P(A_l) \leq \frac{\alpha}{m}$. Verjetnost unije ni večja od vsote verjetnosti, zato je $P(A_1 \cup \dots \cup A_m) \leq m \cdot \frac{\alpha}{m} = \alpha$. $\square$

Za par skupin $i$, $j$ uporabimo statistiko

$$t = \frac{\bar y_i - \bar y_j}{\sqrt{\mathrm{MS}_W\left(\frac{1}{n_i} + \frac{1}{n_j}\right)}}$$

z $N - k$ prostostnimi stopnjami. Varianco ocenimo iz *vseh* skupin, ne le iz dveh; ocena je zato zanesljivejša.

Za primerjavo *vseh* parov je natančnejši **Tukeyjev test** (HSD, angl. *honestly significant difference*). Pri enako velikih skupinah in istih predpostavkah kot pri ANOVA je par značilno različen, če je $|\bar y_i - \bar y_j|$ vsaj

$$\mathrm{HSD} = q_{k,\,N-k;\,1-\alpha}\sqrt{\frac{\mathrm{MS}_W}{n}}.$$

Kvantil $q$ studentiziranega razpona preberemo iz tabele. Studentizirani razpon je razlika med *največjim* in *najmanjšim* od $k$ povprečij, deljena s $\sqrt{\mathrm{MS}_W/n}$. Ker meja velja že za najbolj oddaljeni par, je družinska napaka vseh parov skupaj največ $\alpha$ (natanko $\alpha$, kadar so vsa $\mu_i$ enaka). Pri sadikah je $q_{3,\,12;\,0{,}95} = 3{,}77$ in $\mathrm{HSD} = 3{,}77\sqrt{2{,}5/5} = 2{,}67$. Razlike so $3$ (B − A), $2$ (B − C) in $1$ (C − A). Značilno se razlikujeta le B in A.

:::premisli
C se značilno ne razlikuje ne od A ne od B, A in B pa se med seboj razlikujeta. Je to protislovje?
---
Ni. »Ni značilno« ne pomeni »je enako«, ampak le, da podatki razlike ne dokazujejo. C leži vmes in ga ne moremo zanesljivo uvrstiti k nobeni strani.
:::

**7. Velikost učinka.** Pri velikem $N$ postane značilna tudi nepomembna razlika. Zato poročamo še $\eta^2 = \frac{\mathrm{SS}_B}{\mathrm{SS}_T}$, delež razpršenosti, ki ga pojasni faktor. Pri sadikah je $\eta^2 = \frac{23{,}33}{53{,}33} = 0{,}44$.

**8. Brez normalnosti: Kruskal–Wallisov test.** Če je vzorec majhen in reziduali očitno niso normalni, meritve zamenjamo z njihovimi **rangi**: vseh $N$ vrednosti uredimo po velikosti in oštevilčimo, enake vrednosti dobijo povprečni rang. Naj bo $R_i$ vsota rangov v $i$-ti skupini. Domneva $H_0$ pravi, da vse skupine izhajajo iz iste porazdelitve; preverjamo jo s statistiko

$$H = \frac{12}{N(N + 1)}\sum_{i=1}^k \frac{R_i^2}{n_i} - 3(N + 1).$$

Ob $H_0$ ima $H$ približno porazdelitev hi-kvadrat s $k - 1$ prostostnimi stopnjami, zavrnemo pri velikih vrednostih. Pri sadikah so vsote rangov $25$ (A), $58{,}5$ (B) in $36{,}5$ (C), zato je $H = \frac{12}{15 \cdot 16} \cdot \frac{5379{,}5}{5} - 48 = 5{,}80$. Kritična vrednost hi-kvadrat je $5{,}99$ ($p = 0{,}055$), torej po tem približku $H_0$ ne zavrnemo, čeprav jo je ANOVA.

Približek pa je zanesljiv šele pri večjih skupinah; pri petih meritvah na skupino je grob. Takrat preštejemo vse razporeditve istih rangov v tri skupine po pet: $H \geq 5{,}80$ ima le $4{,}4\,\%$ razporeditev. Ta **natančni** (permutacijski) test $H_0$ pri $\alpha = 0{,}05$ zavrne. Pri majhnih vzorcih zato zahtevamo natančno $p$-vrednost, ob njej pa povemo, da je izid tik ob meji. Pri veliko enakih vrednostih programi $H$ še nekoliko povečajo s popravkom za vezane range (tu na $5{,}91$).

Rangi zavržejo del informacije; test potrebuje manj predpostavk, a pri normalnih podatkih nekoliko težje odkrije razliko.

**9. Dva faktorja in interakcija.** Višina sadike je odvisna od gnojila *in* od svetlobe. Če raziskujemo oba hkrati in v vsaki kombinaciji ravni zberemo $n \geq 2$ meritev, naredimo **dvosmerno analizo variance**. Prvi faktor ima $a$ ravni, drugi $b$. Pričakovano povprečje kombinacije razstavimo:

$$\mu_{ij} = \mu + \tau_i + \beta_j + \gamma_{ij}.$$

Tu sta $\tau_i$ in $\beta_j$ **glavna učinka** ravni prvega in drugega faktorja, $\gamma_{ij}$ pa je **interakcija**: del, ki ga vsota glavnih učinkov ne pojasni. Učinki se po vsakem indeksu seštejejo v nič. Interakcije ni natanko tedaj, ko je učinek enega faktorja enak pri vseh ravneh drugega. Predpostavke so iste kot prej.

Primer z $n = 5$ sadikami v vsaki od štirih kombinacij in $\mathrm{SS}_W = 64$ (povprečja v centimetrih):

| | brez gnojila | z gnojilom | povprečje |
|---|---|---|---|
| senca | 10 | 11 | 10,5 |
| svetloba | 12 | 17 | 14,5 |
| povprečje | 11 | 14 | 12,5 |

Gnojilo v senci doda $1\,\mathrm{cm}$, na svetlobi $5\,\mathrm{cm}$, kar kaže na interakcijo. Skupna vsota kvadratov se zdaj razcepi na štiri dele: svetloba, gnojilo, interakcija in ostanek znotraj kombinacij. Prvi trije so:

- svetloba: $10(2^2 + 2^2) = 80$ (v vsaki vrstici je $10$ sadik, odklon od $12{,}5$ je $2$),
- gnojilo: $10(1{,}5^2 + 1{,}5^2) = 45$,
- interakcija: $5 \cdot 4 \cdot 1^2 = 20$, ker je v vsaki kombinaciji $|10 - 10{,}5 - 11 + 12{,}5| = 1$ in enako drugod.

Prostostnih stopenj je po vrsti $a - 1 = 1$, $b - 1 = 1$ in $(a - 1)(b - 1) = 1$, znotraj kombinacij $ab(n - 1) = 16$. Ker je $\mathrm{MS}_W = \frac{64}{16} = 4$, so statistike $F$ enake $\frac{80}{4} = 20$, $\frac{45}{4} = 11{,}25$ in $\frac{20}{4} = 5$. Vse presegajo $F_{1,\,16;\,0{,}95} = 4{,}49$.

Interakcijo vedno preberemo prvo. Ker je značilna, stavek »gnojilo doda $3\,\mathrm{cm}$« zavaja: to je le povprečje dveh zelo različnih učinkov. Pravilno poročamo učinek gnojila posebej v senci in posebej na svetlobi. Na grafu povprečij se interakcija pokaže kot nevzporedni črti.

## Rešeni primeri

### Primer 1: nitrat na štirih odsekih reke (lažji)

Na štirih odsekih reke so ob šestih naključno izbranih dneh izmerili koncentracijo nitrata (vsak odsek ob svojih dneh, skupaj $24$ neodvisnih meritev). Program je izpisal $\mathrm{SS}_T = 200$ in $\mathrm{SS}_W = 120$, oboje v $(\mathrm{mg/L})^2$. Dopolni tabelo ANOVA in odloči pri $\alpha = 0{,}05$; kritična vrednost je $F_{3,\,20;\,0{,}95} = 3{,}10$.

**Podatki:** $k = 4$, $n = 6$, $N = 24$, $\mathrm{SS}_T = 200$, $\mathrm{SS}_W = 120$, kritična vrednost $3{,}10$
**Iščemo:** $\mathrm{SS}_B$, srednja kvadrata, $F$ in odločitev

:::formula
$\mathrm{SS}_B = \mathrm{SS}_T - \mathrm{SS}_W$, $F = \frac{\mathrm{SS}_B/(k - 1)}{\mathrm{SS}_W/(N - k)}$
:::

**Rešitev:**

1. Razcep vsote kvadratov: $\mathrm{SS}_B = 200 - 120 = 80$.
2. Prostostne stopnje: $k - 1 = 3$ in $N - k = 20$; vsota $23$ je res $N - 1$.
3. Srednja kvadrata: $\mathrm{MS}_B = \frac{80}{3} = 26{,}67$ in $\mathrm{MS}_W = \frac{120}{20} = 6$.
4. Statistika: $F = \frac{26{,}67}{6} = 4{,}44$.
5. Ker je $4{,}44 > 3{,}10$, $H_0$ zavrnemo.
6. Odgovor: povprečna koncentracija nitrata ni na vseh odsekih enaka. Kateri odseki se razlikujejo, ta test še ne pove.

### Primer 2: antibiotiki in inhibicijska cona

Mikrobiolog preizkuša tri antibiotike. Vsak disk z antibiotikom položi na svojo ploščo z bakterijo in izmeri premer **inhibicijske cone** (kroga okoli diska, kjer bakterija ne raste) v milimetrih. Nekaj plošč je bilo okuženih, zato skupine niso enako velike.

- A: 15, 17, 16
- B: 19, 18, 20, 19
- C: 16, 17, 15, 18, 14

Ali se povprečni premeri razlikujejo ($\alpha = 0{,}05$, $F_{2,\,9;\,0{,}95} = 4{,}26$)?

**Podatki:** zgornje meritve, $n_A = 3$, $n_B = 4$, $n_C = 5$, kritična vrednost $4{,}26$
**Iščemo:** $F$ in odločitev o $H_0\colon \mu_A = \mu_B = \mu_C$

:::formula
$\mathrm{SS}_B = \sum n_i(\bar y_i - \bar y)^2$, $\mathrm{SS}_W = \sum\sum(y_{ij} - \bar y_i)^2$, $F = \frac{\mathrm{MS}_B}{\mathrm{MS}_W}$
:::

**Rešitev:**

1. Povprečja: $\bar y_A = \frac{48}{3} = 16$, $\bar y_B = \frac{76}{4} = 19$, $\bar y_C = \frac{80}{5} = 16$.
2. Skupno povprečje je tehtano z velikostmi skupin: $\bar y = \frac{48 + 76 + 80}{12} = 17$. Povprečje treh povprečij bi bilo tu napačno, ker skupine niso enako velike.
3. Med skupinami:

   $$\mathrm{SS}_B = 3 \cdot (-1)^2 + 4 \cdot 2^2 + 5 \cdot (-1)^2 = 24.$$

4. Znotraj skupin: v A je vsota $1 + 1 + 0 = 2$, v B $0 + 1 + 1 + 0 = 2$, v C $0 + 1 + 1 + 4 + 4 = 10$; skupaj $\mathrm{SS}_W = 14$.
5. Srednja kvadrata: $\mathrm{MS}_B = \frac{24}{2} = 12$ in $\mathrm{MS}_W = \frac{14}{9} = 1{,}56$.
6. Statistika: $F = \frac{12 \cdot 9}{14} = 7{,}71$. Ker je $7{,}71 > 4{,}26$, $H_0$ zavrnemo ($p = 0{,}011$).
7. Odgovor: vsaj en antibiotik ima drugačen povprečni premer cone. Podatki kažejo na B, kar bi potrdili s post-hoc primerjavo.

### Primer 3: koliko dušika se splača (raven izpita)

Agronomi so pšenico gnojili s štirimi odmerki dušika, vsakega na šestih naključno izbranih parcelah. Pridelek (v $\mathrm{t/ha}$):

| odmerek [kg/ha] | povprečje | standardni odklon |
|---|---|---|
| 0 | 5,0 | 0,50 |
| 60 | 6,4 | 0,60 |
| 120 | 7,2 | 0,55 |
| 180 | 7,4 | 0,45 |

(a) Presodi, ali je predpostavka o enakih variancah sprejemljiva. (b) Izvedi ANOVA pri $\alpha = 0{,}05$ ($F_{3,\,20;\,0{,}95} = 3{,}10$). (c) S Tukeyjevim testom ($q_{4,\,20;\,0{,}95} = 3{,}96$) ugotovi, kateri odmerki se razlikujejo. (d) Tona pšenice prinese $200\,€$, kilogram dušika stane $1{,}2\,€$. Kateri odmerek ima po vzorčnih povprečjih največji prihodek po odbitku gnojila?

**Podatki:** $k = 4$, $n = 6$, $N = 24$, povprečja in odkloni iz tabele, $F_{3,\,20;\,0{,}95} = 3{,}10$, $q_{4,\,20;\,0{,}95} = 3{,}96$, cena $200\,€/\mathrm t$, dušik $1{,}2\,€/\mathrm{kg}$
**Iščemo:** presojo varianc, $F$, značilne pare, najdonosnejši odmerek

:::formula
$\mathrm{SS}_W = (n - 1)\sum s_i^2$, $\mathrm{SS}_B = n\sum(\bar y_i - \bar y)^2$, $\mathrm{HSD} = q\sqrt{\frac{\mathrm{MS}_W}{n}}$
:::

**Rešitev:**

1. (a) Največji in najmanjši odklon sta v razmerju $\frac{0{,}60}{0{,}45} = 1{,}33$, kar je manj kot $2$. Predpostavka je sprejemljiva.
2. (b) Znotraj skupin:

   $$\mathrm{SS}_W = 5(0{,}25 + 0{,}36 + 0{,}3025 + 0{,}2025) = 5 \cdot 1{,}115 = 5{,}575,$$

   zato je $\mathrm{MS}_W = \frac{5{,}575}{20} = 0{,}279$.
3. Skupine so enako velike, zato je $\bar y = \frac{5{,}0 + 6{,}4 + 7{,}2 + 7{,}4}{4} = 6{,}5$.
4. Med skupinami:

   $$\mathrm{SS}_B = 6(2{,}25 + 0{,}01 + 0{,}49 + 0{,}81) = 6 \cdot 3{,}56 = 21{,}36$$

   in $\mathrm{MS}_B = \frac{21{,}36}{3} = 7{,}12$.
5. $F = \frac{7{,}12}{0{,}27875} = 25{,}5$, precej več kot $3{,}10$. $H_0$ zavrnemo: odmerek vpliva na pridelek.
6. (c) Meja je

   $$\mathrm{HSD} = 3{,}96\sqrt{\frac{0{,}27875}{6}} = 0{,}85\,\mathrm{t/ha}$$

7. Brez gnojenja je pridelek od vseh odmerkov nižji za vsaj $1{,}4$, kar je značilno. Med $60$ in $180$ je razlika $1{,}0$, tudi značilna. Razliki $0{,}8$ (med $60$ in $120$) in $0{,}2$ (med $120$ in $180$) nista.
8. (d) Prihodek po odbitku gnojila v evrih na hektar: $200 \cdot 5{,}0 = 1000$; $200 \cdot 6{,}4 - 1{,}2 \cdot 60 = 1208$; $200 \cdot 7{,}2 - 1{,}2 \cdot 120 = 1296$; $200 \cdot 7{,}4 - 1{,}2 \cdot 180 = 1264$.
9. Odgovor: po povprečjih je najdonosnejši odmerek $120\,\mathrm{kg/ha}$. Dodatnih $60\,\mathrm{kg}$ (s $120$ na $180$) ne prinese dokazanega povečanja pridelka, stane pa $72\,€$ na hektar. Prednost pred $60\,\mathrm{kg/ha}$ statistično ni potrjena.

### Primer 4: zdaj ti – raba travnikov in število vrst

Ekolog primerja število rastlinskih vrst na popisnih ploskvah pri štirih načinih rabe travnika. ANOVA je dala $p = 0{,}002$. Nato je za vseh šest parov izračunal $p$-vrednosti $t$-testov s skupnim $\mathrm{MS}_W$: $0{,}0009$; $0{,}0070$; $0{,}0120$; $0{,}0410$; $0{,}2100$; $0{,}6400$. Kateri pari so značilni pri družinski napaki $0{,}05$ po Bonferroniju? Koliko bi jih razglasil brez popravka?

**Podatki:** $k = 4$, šest $p$-vrednosti iz besedila, $\alpha = 0{,}05$
**Iščemo:** število značilnih parov s popravkom in brez njega

:::formula
$m = \binom k2$, par je značilen, če je $p \leq \frac{\alpha}{m}$
:::

**Rešitev:**

1. Število parov je $m = \frac{4 \cdot 3}{2} = 6$, kar se ujema s številom $p$-vrednosti.
2. Popravljena meja je $\frac{0{,}05}{6} = 0{,}0083$.
3. Primerjaj $p$-vrednosti z obema mejama:

:::premisli
Koliko parov je značilnih s popravkom in koliko brez njega?
---
S popravkom dva ($0{,}0009$ in $0{,}0070$), brez njega štirje. Para s $p = 0{,}0120$ in $0{,}0410$ brez popravka razglasimo za različna, a pri šestih testih za to nimamo dovolj trdnega dokaza.
:::

## Pogoste napake

- **»Namesto ANOVA naredim vse $t$-teste pri $5\,\%$.«** Vsak test zase ima res $5\,\%$ možnosti za lažno odkritje, vsi skupaj pa precej več. Najprej ANOVA, nato post-hoc primerjave s popravkom.
- **»$H_0$ je zavrnjena, torej so vsa povprečja različna.«** Zavrnitev pove le, da vsaj eno odstopa. Za posamezne pare potrebuješ post-hoc test.
- **Zamenjane prostostne stopnje.** Znotraj skupin jih je $N - k$, ne $N - 1$ in ne $n - 1$. Preizkus: $(k - 1) + (N - k) = N - 1$.
- **Normalnost, preverjena na vseh podatkih skupaj.** Mešanica skupin z različnimi povprečji ni normalna, tudi če je vsaka skupina zase. Preverjaj reziduale.
- **»Neznačilno pomeni enako.«** Velik $p$ lahko pomeni samo majhen vzorec ali veliko nihanje. Zapiši: »razlike nismo dokazali«.

## Povzetek

- **Enosmerna ANOVA** z enim testom preveri $H_0\colon \mu_1 = \dots = \mu_k$; $H_1$: vsaj dve povprečji se razlikujeta.
- **Razcep:** skupna razpršenost je vsota tiste med skupinami in tiste znotraj njih,
$$\mathrm{SS}_T = \mathrm{SS}_B + \mathrm{SS}_W.$$
- **Statistika** ima ob $H_0$ porazdelitev $F(k - 1, N - k)$; zavrnemo pri velikih vrednostih:
$$F = \frac{\mathrm{SS}_B/(k - 1)}{\mathrm{SS}_W/(N - k)}.$$
- **Predpostavke:** neodvisnost, normalnost odklonov, enake variance; preverjamo na rezidualih.
- **Post-hoc:** po zavrnitvi pare primerjamo z nadzorom družinske napake: Bonferroni (meja $\frac{\alpha}{m}$) ali Tukey (HSD).
- **Velikost učinka** $\eta^2$ je delež pojasnjene razpršenosti.
- **Kruskal–Wallisov test** primerja skupine po rangih, kadar normalnost ne velja.
- **Dvosmerna ANOVA** loči glavna učinka dveh faktorjev in interakcijo; najprej preberemo interakcijo.

## Za izpit

Znati moraš povedati:

- model, obe domnevi in vse tri predpostavke enosmerne ANOVA,
- razcep vsote kvadratov z dokazom, da mešani člen izgine,
- pričakovani vrednosti srednjih kvadratov in zakaj je test desnostranski,
- porazdelitev statistike $F$ ob $H_0$ s prostostnimi stopnjami,
- kaj je družinska napaka, Bonferronijev popravek z dokazom in idejo Tukeyjevega testa,
- kako preverimo predpostavke in kaj storimo, če ne veljajo (tudi idejo Kruskal–Wallisovega testa),
- kaj je interakcija v dvosmerni ANOVA in zakaj jo preberemo pred glavnima učinkoma.

### Naloga 1: trije sevi kvasovk

Biotehnologi primerjajo koncentracijo etanola (v $\mathrm{g/L}$) po fermentaciji s tremi sevi kvasovk. Iz neodvisnih fermentacij so ohranili le povzetke; vsota kvadratov vseh $25$ meritev je $\sum\sum y_{ij}^2 = 12223$.

| sev | število fermentacij | vsota meritev |
|---|---|---|
| A | 8 | 160 |
| B | 10 | 240 |
| C | 7 | 147 |

(a) Izvedi ANOVA pri $\alpha = 0{,}05$ ($F_{2,\,22;\,0{,}95} = 3{,}44$). (b) Izračunaj $\eta^2$. (c) Z Bonferronijevim popravkom primerjaj vse pare; kvantil za tri dvostranske teste pri $22$ prostostnih stopnjah je $t^* = 2{,}59$. (d) Zapiši Bonferronijev interval zaupanja za $\mu_B - \mu_A$.

**Rešitev:**

1. Povprečja: $\bar y_A = \frac{160}{8} = 20$, $\bar y_B = \frac{240}{10} = 24$, $\bar y_C = \frac{147}{7} = 21$. Vsota vseh meritev je $160 + 240 + 147 = 547$.
2. (a) Iz definicij z množenjem sledi

   $$\mathrm{SS}_W = \sum\sum y_{ij}^2 - \sum n_i\bar y_i^2.$$

   Tu je

   $$\sum n_i\bar y_i^2 = 8 \cdot 400 + 10 \cdot 576 + 7 \cdot 441 = 12047,$$

   zato je

   $$\mathrm{SS}_W = 12223 - 12047 = 176$$

3. Podobno je

   $$\mathrm{SS}_B = \sum n_i\bar y_i^2 - N\bar y^2 = 12047 - \frac{547^2}{25} = 78{,}64.$$

4. Srednja kvadrata: $\mathrm{MS}_B = \frac{78{,}64}{2} = 39{,}32$ in $\mathrm{MS}_W = \frac{176}{22} = 8$.
5. $F = \frac{39{,}32}{8} = 4{,}92 > 3{,}44$, zato $H_0$ zavrnemo ($p = 0{,}017$).
6. (b) $\eta^2 = \frac{78{,}64}{78{,}64 + 176} = 0{,}31$: sev pojasni slabo tretjino razpršenosti.
7. (c) B in A:

   $$t = \frac{4}{\sqrt{8\left(\frac18 + \frac1{10}\right)}} = 2{,}98,$$

   kar je več kot $2{,}59$.
8. B in C:

   $$t = \frac{3}{\sqrt{8\left(\frac1{10} + \frac17\right)}} = 2{,}15$$

   C in A:

   $$t = \frac{1}{\sqrt{8\left(\frac18 + \frac17\right)}} = 0{,}68$$

   Oba sta pod mejo.
9. (d) Standardna napaka razlike je $\sqrt{8\left(1/8 + 1/10\right)} = 1{,}34$, polovica širine $2{,}59 \cdot 1{,}34 = 3{,}47$. Interval je $4 \pm 3{,}47$, torej $[0{,}53;\; 7{,}47]\,\mathrm{g/L}$.
10. Odgovor: dokazano se razlikujeta samo seva B in A. Interval ne vsebuje ničle, kar se ujema s testom.

### Naloga 2: teorija ob vzorcih iz jezer

Ekolog primerja koncentracijo fosforja v jezerih s tremi vrstami rabe okoliških zemljišč. (a) Natančno navedi model in predpostavke enosmerne ANOVA ter domnevi. (b) Dokaži $\mathrm{SS}_T = \mathrm{SS}_B + \mathrm{SS}_W$. (c) Pokaži, da je $\mathrm{MS}_W$ nepristranska cenilka za $\sigma^2$ ne glede na to, ali $H_0$ velja. (d) Ekolog je v vsaki skupini izbral dve jezeri in v vsakem odvzel deset vzorcev. V tabelo je zapisal $N - k = 57$ prostostnih stopenj. Utemelji, ali je to prav.

**Rešitev:**

1. (a) $Y_{ij} = \mu_i + \varepsilon_{ij}$, $i = 1, \dots, k$, $j = 1, \dots, n_i$; odkloni $\varepsilon_{ij}$ so neodvisni, normalno porazdeljeni, s pričakovano vrednostjo $0$ in isto varianco $\sigma^2$. $H_0\colon \mu_1 = \dots = \mu_k$; $H_1$: vsaj dve povprečji se razlikujeta.
2. (b) Zapišemo

   $$y_{ij} - \bar y = (\bar y_i - \bar y) + (y_{ij} - \bar y_i),$$

   kvadriramo in seštejemo po $j$ in $i$.
3. Prvi kvadrat ni odvisen od $j$, zato da $\sum_i n_i(\bar y_i - \bar y)^2 = \mathrm{SS}_B$. Drugi da $\mathrm{SS}_W$.
4. Mešani člen je

   $$2\sum_i(\bar y_i - \bar y)\left(\sum_j y_{ij} - n_i\bar y_i\right).$$

   Oklepaj je nič po definiciji povprečja, zato trditev velja.
5. (c) V $i$-ti skupini so meritve neodvisne z varianco $\sigma^2$, zato je $E(s_i^2) = \sigma^2$, kjer je $s_i^2 = \frac{1}{n_i - 1}\sum_j(y_{ij} - \bar y_i)^2$.
6. Ker je

   $$\mathrm{SS}_W = \sum_i(n_i - 1)s_i^2,$$

   je

   $$E(\mathrm{SS}_W) = \sigma^2\sum_i(n_i - 1) = (N - k)\sigma^2$$

   Delimo z $N - k$ in dobimo $E(\mathrm{MS}_W) = \sigma^2$. Vrednosti $\mu_i$ nismo nikjer uporabili.
7. (d) Ni prav. Vzorci iz istega jezera so si podobni, torej niso neodvisni. Raba zemljišča deluje na jezero, zato je ponovitev jezero, ne vzorec vode.
8. Za test najprej izračunamo povprečje vsakega jezera. Ostane $N = 6$ vrednosti in $N - k = 3$ prostostne stopnje.
9. Odgovor: vrednost $57$ je psevdoreplikacija; tak test bi prepogosto odkril razliko, ki je ni.

### Naloga 3: dve gojišči

(a) Dokaži, da je pri $k = 2$ skupinah enake velikosti $n$ statistika $F$ enaka $t^2$, kjer je $t$ statistika dvostranskega $t$-testa s skupno oceno variance. (b) Mikrobiolog primerja premer kolonij na dveh gojiščih, na vsakem pri petih neodvisnih ploščah (v $\mathrm{mm}$): povprečji sta $12$ in $15$, v vsaki skupini je vsota kvadratov odklonov $10$. Izračunaj $t$ in $F$ ter odloči pri $\alpha = 0{,}05$ ($t_{8;\,0{,}975} = 2{,}306$). (c) Zakaj sta dvostranski $t$-test in desnostranski $F$-test tu enakovredna?

**Rešitev:**

1. (a) Pri enakih skupinah je $\bar y = \frac{\bar y_1 + \bar y_2}{2}$. Odklona povprečij sta zato $\pm\frac{d}{2}$, kjer je $d = \bar y_1 - \bar y_2$.
2. Zato je

   $$\mathrm{SS}_B = n\left(\frac{d^2}{4} + \frac{d^2}{4}\right) = \frac{n d^2}{2}$$

   Ker je $k - 1 = 1$, je to tudi $\mathrm{MS}_B$.
3. Skupna ocena variance v $t$-testu je $s_p^2 = \frac{\mathrm{SS}_W}{2n - 2} = \mathrm{MS}_W$, saj je $N - k = 2n - 2$.
4. Zato je

   $$t^2 = \frac{d^2}{s_p^2 \cdot \frac2n} = \frac{n d^2}{2\,\mathrm{MS}_W} = \frac{\mathrm{MS}_B}{\mathrm{MS}_W} = F.$$

5. (b) $\mathrm{MS}_W = \frac{10 + 10}{8} = 2{,}5$. Potem je $|t| = \frac{3}{\sqrt{2{,}5 \cdot 0{,}4}} = 3$ in $F = \frac{5 \cdot 9}{2 \cdot 2{,}5} = 9 = 3^2$.
6. $3 > 2{,}306$, zato $H_0$ zavrnemo. Enako da $F$: kritična vrednost je $2{,}306^2 = 5{,}32$ in $9 > 5{,}32$.
7. (c) Pogoj $|t| \geq c$ je isto kot $t^2 \geq c^2$. Velik pozitivni in velik negativni $t$ se preslikata v isti desni rep porazdelitve $F$, zato je $F_{1,\,\nu;\,1-\alpha} = t_{\nu;\,1-\alpha/2}^2$.
8. Odgovor: povprečna premera se značilno razlikujeta ($t = \pm 3$, $F = 9$); testa vedno odločita enako.

## Drugače: Na sliki

Dva poskusa s sadikami imata *enaka* povprečja skupin. Razlikuje se samo razpršenost.

:::risba graf
opis: Levo prvi poskus: v skupinah A, B, C so točke tesno ob povprečjih 12, 15 in 13 (razpon 4). Desno drugi poskus z istimi povprečji, a točke segajo 6 enot nad in pod povprečje, zato se skupine močno prekrivajo.
x: 0 .. 8 | 1 | skupina
y: 5 .. 23 | 5 | višina [cm]
oznake: ne
oznakax: 1 | A
oznakax: 2 | B
oznakax: 3 | C
oznakax: 5 | A
oznakax: 6 | B
oznakax: 7 | C
oznakay: 12 | 12
oznakay: 15 | 15
črta: 4; 5 -> 4; 23 | siva
črta: 0,7; 12 -> 1,3; 12 | oranžna debelo
črta: 1,7; 15 -> 2,3; 15 | oranžna debelo
črta: 2,7; 13 -> 3,3; 13 | oranžna debelo
črta: 4,7; 12 -> 5,3; 12 | oranžna debelo
črta: 5,7; 15 -> 6,3; 15 | oranžna debelo
črta: 6,7; 13 -> 7,3; 13 | oranžna debelo
črta: 1; 10 -> 1; 14 | modra
črta: 2; 13 -> 2; 17 | modra
črta: 3; 11 -> 3; 15 | modra
črta: 5; 6 -> 5; 18 | modra
črta: 6; 9 -> 6; 21 | modra
črta: 7; 7 -> 7; 19 | modra
napis: 2; 21,8 | F = 4,67 | sredina
napis: 6; 22,2 | F = 0,52 | sredina
podnapis: Navpične črte kažejo razpon meritev, debele vodoravne povprečja
:::

Debele črte so levo in desno enako visoko. Navpični razponi so levo kratki in razlika med A in B je primerljiva z njimi. Desno so tako dolgi, da bi se debele črte zlahka premaknile, če bi vzgojili drugih pet sadik. $F$ je razmerje med tem, kako narazen so debele črte, in tem, kako dolgi so razponi.

## Drugače: Uporaba v stroki

- **Kmetijstvo.** Metodo je Ronald Fisher razvil za poljske poskuse z gnojili in sortami. Rezultate še danes označijo s črkami: povprečji z isto črko se značilno ne razlikujeta.
- **Mikrobiologija in biotehnologija.** Primerjajo seve, gojišča in temperature. Števila kolonij (CFU, enote, ki tvorijo kolonije) pred analizo logaritmirajo, ker razpršenost raste s povprečjem.
- **Ekologija in vodarstvo.** Primerjajo habitate, vzorčna mesta ali postopke čiščenja vode. Največ pozornosti zahteva načrt: prava ponovitev je ploskev ali jezero, ne vzorec iz iste posode.
- **Ekonomija.** Trije oglasi ali cene, naključno dodeljeni kupcem, so enosmerna ANOVA. Za odločitev nato primerjajo še pričakovani dobiček, ne samo $p$-vrednosti.

## Drugače: Bolj natančno

**Od kod porazdelitev $F$.** Če so meritve normalne, je $\frac{(n_i - 1)s_i^2}{\sigma^2}$ porazdeljena po hi-kvadrat z $n_i - 1$ prostostnimi stopnjami. Vsota neodvisnih hi-kvadratov je hi-kvadrat s sešteto prostostjo, zato ima $\frac{\mathrm{SS}_W}{\sigma^2}$ $N - k$ prostostnih stopenj. Ob $H_0$ ima $\frac{\mathrm{SS}_B}{\sigma^2}$ porazdelitev hi-kvadrat s $k - 1$ stopnjami. Pri normalnih podatkih sta povprečje in varianca vzorca neodvisna, zato sta neodvisni tudi vsoti kvadratov (Cochranov izrek). Neznani $\sigma^2$ se v količniku pokrajša.

**Geometrijski pogled.** Vse meritve zložimo v vektor v $\mathbb R^N$. Skupna povprečja, skupinski odkloni in reziduali so njegove projekcije na tri med seboj pravokotne podprostore z razsežnostmi $1$, $k - 1$ in $N - k$. Razcep vsote kvadratov je Pitagorov izrek, prostostne stopnje so razsežnosti.

**Povezava z regresijo.** ANOVA je linearni model, v katerem so napovedne spremenljivke kazalci pripadnosti skupini (vrednosti $0$ ali $1$). Tedaj je $\eta^2$ isto kot determinacijski koeficient $R^2$.

## Preveri se

? ANOVA za pet sort paradižnika da $p = 0{,}004$ pri $\alpha = 0{,}05$. Katera trditev je pravilna?
- Povprečni pridelki vseh petih sort se med seboj razlikujejo.
~ $H_1$ pravi samo, da se razlikujeta vsaj dve povprečji. Štiri sorte so lahko enake.
- Verjetnost, da so povprečja enaka, je $0{,}4\,\%$.
~ $p$ je verjetnost takih ali še bolj skrajnih podatkov, če $H_0$ velja, ne verjetnost domneve $H_0$.
+ Vsaj dve sorti imata različen povprečni pridelek; kateri, povedo post-hoc primerjave.
> $p \leq \alpha$, zato $H_0$ zavrnemo. ANOVA ne pove, kateri par se razlikuje.

? V poskusu s $4$ gojišči, na vsakem po $5$ neodvisnih plošč, dobijo $\mathrm{SS}_B = 54$ in $\mathrm{SS}_W = 48$. Izračunaj $F$.
= 6 | 0,05
~ 1,125 | Delil si vsoti kvadratov, ne srednjih kvadratov. Vsako najprej deli s prostostnimi stopnjami.
~ 4,5 | Števec si delil s $k = 4$ namesto s $k - 1 = 3$.
~ 7,125 | Imenovalec si delil z $N - 1 = 19$; znotraj skupin je $N - k = 16$ prostostnih stopenj.
> $\mathrm{MS}_B = \frac{54}{3} = 18$, $\mathrm{MS}_W = \frac{48}{16} = 3$, $F = \frac{18}{3} = 6$.

? Študent primerja štiri vrste filtrov za vodo po $12$ meritev. Zapiše: (1) $k - 1 = 3$; (2) $N - k = 44$; (3) $F$ je značilen, zato normalnost preverim na vseh $48$ meritvah skupaj; (4) pare primerjam s Tukeyjevim testom. V katerem koraku je napaka?
- V koraku 2: prostostnih stopenj znotraj skupin je $47$.
~ $47$ je $N - 1$, torej za vse skupaj. Znotraj skupin je $48 - 4 = 44$, kot je zapisal.
+ V koraku 3: normalnost preverjamo na rezidualih, ne na združenih surovih podatkih.
- V koraku 4: po ANOVA parov ne smemo več primerjati.
~ Prav po zavrnjeni $H_0$ so primerjave parov smiselne; Tukeyjev test nadzira družinsko napako.
> Združeni podatki iz skupin z različnimi povprečji niso normalni, čeprav predpostavka velja. Predpostavko preverimo, preden $F$ razlagamo.

? Na sliki sta poskusa P in R, vsak s tremi skupinami po pet meritev. Pike so povprečja skupin, navpične črte razponi meritev. V katerem poskusu je $F$ večji?
:::risba graf
opis: Poskus P (levo): povprečja 4, 6 in 8, razpon meritev vsake skupine sega 1 enoto nad in pod povprečje. Poskus R (desno): povprečja 4, 6 in 8, razpon sega 3 enote nad in pod povprečje.
x: 0 .. 8 | 1 | skupina
y: 0 .. 12 | 2 | meritev
oznake: ne
oznakay: 4 | 4
oznakay: 6 | 6
oznakay: 8 | 8
črta: 4; 0 -> 4; 12 | siva
črta: 1; 3 -> 1; 5 | modra
črta: 2; 5 -> 2; 7 | modra
črta: 3; 7 -> 3; 9 | modra
črta: 5; 1 -> 5; 7 | modra
črta: 6; 3 -> 6; 9 | modra
črta: 7; 5 -> 7; 11 | modra
točka: 1; 4 | | desno | oranžna
točka: 2; 6 | | desno | oranžna
točka: 3; 8 | | desno | oranžna
točka: 5; 4 | | desno | oranžna
točka: 6; 6 | | desno | oranžna
točka: 7; 8 | | desno | oranžna
napis: 0,6; 11 | P | sredina | debelo
napis: 4,6; 11 | R | sredina | debelo
:::
+ V poskusu P.
- V poskusu R.
~ Večja razpršenost znotraj skupin poveča imenovalec $\mathrm{MS}_W$ in s tem zmanjša $F$.
- V obeh enak, ker so povprečja enaka.
~ Enaka povprečja dajo enak števec $\mathrm{MS}_B$. Imenovalec pa je v R večji.
> Povprečja in velikosti skupin so enaki, zato je $\mathrm{MS}_B$ enak. V P so meritve bližje povprečjem, $\mathrm{MS}_W$ je manjši in $F$ večji.

? Podjetje primerja tri oglase. Povprečni zaslužek na dan je $310\,€$ (A), $340\,€$ (B) in $325\,€$ (C). ANOVA zavrne $H_0$, Tukeyjev $\mathrm{HSD}$ je $20\,€$. Kaj naj analitik poroča?
- B je dokazano boljši od A in od C.
~ Razlika B − C je $15\,€$, manj kot $20\,€$, zato prednost pred C ni dokazana.
- Nobena razlika ni dokazana, ker C ne odstopa.
~ Razlika B − A je $30\,€$, več kot $\mathrm{HSD}$, torej je ta par značilen.
- Oglas C je enak oglasoma A in B.
~ Neznačilna razlika ne dokazuje enakosti; podatkov je lahko le premalo.
+ B je dokazano boljši od A; za C podatki ne zadoščajo.
> Primerjamo razlike s $\mathrm{HSD} = 20\,€$: $30 > 20$ je značilna, $15 < 20$ ni.

:::simboli
Y_{ij}, y_{ij} | $j$-ta meritev v $i$-ti skupini | Y_{ij} = \mu_i + \varepsilon_{ij} | | velika črka: slučajna spremenljivka, mala: izmerjena vrednost
\mu_i | pričakovano povprečje $i$-te skupine | |
\mu | povprečje vseh $\mu_i$ | \mu = \frac1k\sum_{i=1}^k\mu_i |
\varepsilon_{ij} | slučajni odklon meritve | |
\bar y_i | vzorčno povprečje $i$-te skupine | |
\bar y | povprečje vseh meritev | |
\bar y_j | vzorčno povprečje $j$-te skupine | |
k | število skupin | | –
n_i, n_j | velikost skupine | | –
n | velikost vsake skupine, če so enake | | –
N | število vseh meritev | N = n_1 + \dots + n_k | –
i | zaporedna številka skupine | | –
j | zaporedna številka meritve v skupini | | – | pri primerjavi parov druga skupina
\mathrm{SS}_B | vsota kvadratov med skupinami | \mathrm{SS}_B = \sum_{i=1}^k n_i(\bar y_i - \bar y)^2 |
\mathrm{SS}_W | vsota kvadratov znotraj skupin | |
\mathrm{SS}_T | skupna vsota kvadratov | \mathrm{SS}_T = \mathrm{SS}_B + \mathrm{SS}_W |
\mathrm{MS}_B | srednji kvadrat med skupinami | \mathrm{MS}_B = \frac{\mathrm{SS}_B}{k - 1} |
\mathrm{MS}_W | srednji kvadrat znotraj skupin (ocena variance) | \mathrm{MS}_W = \frac{\mathrm{SS}_W}{N - k} |
\sigma | standardni odklon slučajnega odklona | | | enak v vseh skupinah
E | pričakovana vrednost | |
F | testna statistika analize variance | F = \frac{\mathrm{MS}_B}{\mathrm{MS}_W} | –
s_i | vzorčni standardni odklon $i$-te skupine | |
\mathrm{HSD} | najmanjša značilna razlika po Tukeyju | \mathrm{HSD} = q\sqrt{\frac{\mathrm{MS}_W}{n}} |
q | kvantil studentiziranega razpona | | – | iz tabele
\alpha | stopnja značilnosti | | –
t | statistika $t$-testa | | –
d | razlika povprečij dveh skupin | d = \bar y_1 - \bar y_2 |
s_p | skupni vzorčni standardni odklon dveh skupin | |
m | število primerjanih parov | m = \frac{k(k - 1)}{2} | –
p | $p$-vrednost | | –
R_i | vsota rangov v $i$-ti skupini | | –
H | statistika Kruskal–Wallisovega testa | H = \frac{12}{N(N + 1)}\sum_{i=1}^k \frac{R_i^2}{n_i} - 3(N + 1) | –
a, b | števili ravni prvega in drugega faktorja | | –
\mu_{ij} | pričakovano povprečje kombinacije ravni | \mu_{ij} = \mu + \tau_i + \beta_j + \gamma_{ij} |
\tau_i | glavni učinek $i$-te ravni prvega faktorja | |
\beta_j | glavni učinek $j$-te ravni drugega faktorja | |
\gamma_{ij} | interakcija | |
:::

<<RACUN
vrednost: 7*6/2 | 21
vrednost: 1-0.95^21 | 0.66
vrednost: 5*((12-40/3)^2+(15-40/3)^2+(13-40/3)^2) | 23.33
vrednost: (70/3/2)/(30/12) | 4.67
vrednost: (1+2*4.6667/12)^(-6) | 0.032
vrednost: 3.77*sqrt(2.5/5) | 2.67
vrednost: 23.33/53.33 | 0.44
vrednost: (80/3)/(120/20) | 4.44
vrednost: 3*(16-17)^2+4*(19-17)^2+5*(16-17)^2 | 24
vrednost: (24/2)/(14/9) | 7.71
vrednost: 5*(0.5^2+0.6^2+0.55^2+0.45^2) | 5.575
vrednost: 6*((5-6.5)^2+(6.4-6.5)^2+(7.2-6.5)^2+(7.4-6.5)^2) | 21.36
vrednost: (21.36/3)/(5.575/20) | 25.5
vrednost: 3.96*sqrt(0.27875/6) | 0.85
vrednost: 200*7.2-1.2*120 | 1296
vrednost: 200*7.4-1.2*180 | 1264
vrednost: 0.05/6 | 0.0083
vrednost: 160^2/8+240^2/10+147^2/7-547^2/25 | 78.64
vrednost: (78.64/2)/(176/22) | 4.92
vrednost: 78.64/(78.64+176) | 0.31
vrednost: 4/sqrt(8*(1/8+1/10)) | 2.98
vrednost: 3/sqrt(8*(1/10+1/7)) | 2.15
vrednost: 1/sqrt(8*(1/8+1/7)) | 0.68
vrednost: 2.59*sqrt(8*(1/8+1/10)) | 3.47
vrednost: 3/sqrt(2.5*(1/5+1/5)) | 3
vrednost: (5*3^2/2)/2.5 | 9
vrednost: 2.306^2 | 5.32
vrednost: (54/3)/(48/16) | 6
vrednost: 25^2+58.5^2+36.5^2 | 5379.5
vrednost: 12/(15*16)*(25^2+58.5^2+36.5^2)/5-48 | 5.80
vrednost: exp(-5.795/2) | 0.055
vrednost: 5.795/(1-(3*(2^3-2)+2*(3^3-3))/(15^3-15)) | 5.91
vrednost: 10*(2^2+2^2) | 80
vrednost: 10*(1.5^2+1.5^2) | 45
vrednost: 5*((10-10.5-11+12.5)^2+(11-10.5-14+12.5)^2+(12-14.5-11+12.5)^2+(17-14.5-14+12.5)^2) | 20
vrednost: 80/(64/16) | 20
vrednost: 45/(64/16) | 11.25
vrednost: 20/(64/16) | 5
>>
