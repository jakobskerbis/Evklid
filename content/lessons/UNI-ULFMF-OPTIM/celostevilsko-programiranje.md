---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Na kolokviju iz optimizacije dobiš tole nalogo. Sklad ima $140$ enot denarja (enota je $100\,000$ €) in pet projektov. Vsakega lahko financira v celoti ali pa sploh ne.

| projekt | strošek | NSV |
|---|---|---|
| A | $70$ | $18$ |
| B | $80$ | $18$ |
| C | $20$ | $4$ |
| D | $70$ | $13$ |
| E | $40$ | $7$ |

NSV je neto sedanja vrednost, torej prispevek projekta k premoženju sklada. *Izberi projekte z največjo skupno NSV in dokaži, da boljše izbire ni.*

Prva misel je jemati po donosnosti na vloženo enoto: A, potem C, nazadnje E (B in D v preostanek proračuna ne gresta). To da $18 + 4 + 7 = 29$. Je to največ? Linearno programiranje tu odpove, saj bi z veseljem kupilo sedem osmin projekta B. Preveriti vseh $2^5 = 32$ izbir še gre, pri $60$ projektih pa jih je več kot $10^{18}$.

Potrebujemo postopek, ki večino izbir izloči, ne da bi si jih ogledal, in na koncu še vedno jamči optimum. Nalogo bomo z njim rešili v Primeru 3.

## Razlaga

**1. Celoštevilski linearni program.** Mizarstvo izdeluje omare ($x$) in mize ($y$). Omara potrebuje $5$ ur na stroju CNC in $3$ plošče, miza $3$ ure in $5$ plošč. Na voljo je $21$ ur in $27$ plošč. Omara prinese $3$, miza $2$ stotaka dobička. Polovice omare nihče ne kupi, zato:
$$z = 3x + 2y \to \max$$
$$5x + 3y \le 21, \qquad 3x + 5y \le 27$$
$$x, y \ge 0, \qquad x, y \in \mathbb{Z}$$

**Definicija.** **Celoštevilski linearni program** (CLP) je linearni program z dodatno zahtevo, da so spremenljivke cela števila. Če to velja le za nekatere, je program **mešan**. Če smejo spremenljivke zavzeti le vrednosti $0$ in $1$, je **binaren**: $1$ pomeni »da«, $0$ pomeni »ne«.

*Hiter preizkus:* kakšen je program iz uvoda? (Binaren, s petimi spremenljivkami in eno omejitvijo.)

**2. Linearna sprostitev.** Zahtevo po celih številih za hip izpustimo.

**Definicija.** **Linearna sprostitev** (relaksacija) celoštevilskega programa je linearni program z isto namensko funkcijo in istimi neenačbami, brez zahteve $x, y \in \mathbb{Z}$.

:::risba graf
opis: Štirikotnik z oglišči (0, 0), (4,2; 0), (1,5; 4,5) in (0; 5,4). V njem in na robu je 19 celih točk. Označeni sta optimum sprostitve (1,5; 4,5) in cela točka (3, 2), ki leži na robu.
x: 0 .. 6 | 1 | x
y: 0 .. 6 | 1 | y
enako: da
lik: 0; 0 -> 4,2; 0 -> 1,5; 4,5 -> 0; 5,4 | modra ozadje
f: 6,75-1,5*x | siva črtkano | 0,6 .. 4,5
točka: 0; 0
točka: 0; 1
točka: 0; 2
točka: 0; 3
točka: 0; 4
točka: 0; 5
točka: 1; 0
točka: 1; 1
točka: 1; 2
točka: 1; 3
točka: 1; 4
točka: 2; 0
točka: 2; 1
točka: 2; 2
točka: 2; 3
točka: 3; 0
točka: 3; 1
točka: 4; 0
točka: 3; 2 | (3, 2) | desno | oranžna
točka: 1,5; 4,5 | (1,5; 4,5) | nad desno | rdeča
podnapis: Pike so celoštevilske rešitve, lik je območje sprostitve, črtkana je nivojnica z = 13,5
:::

Dopustne rešitve CLP so pike, dopustno območje sprostitve pa ves štirikotnik. Mejni premici se sekata v $(1{,}5; 4{,}5)$, kjer je vrednost
$$z = 3 \cdot 1{,}5 + 2 \cdot 4{,}5 = 13{,}5$$
V sosednjih ogliščih $(4{,}2; 0)$ in $(0; 5{,}4)$ dobimo le $12{,}6$ in $10{,}8$, zato je to optimum sprostitve.

**Izrek (meja iz sprostitve).** Naj bo $z^*$ optimalna vrednost maksimizacijskega CLP, $\bar z$ pa optimalna vrednost njegove linearne sprostitve, kadar obstajata. Potem:
(a) $z^* \le \bar z$;
(b) če je kakšna optimalna rešitev sprostitve celoštevilska, je optimalna tudi za CLP;
(c) če sprostitev nima dopustne rešitve, je nima niti CLP.

**Dokaz.** Vsaka dopustna rešitev CLP zadošča istim neenačbam, torej je dopustna tudi za sprostitev. Maksimum po večji množici ni manjši od maksimuma po njeni podmnožici, kar je (a); podmnožica prazne množice je prazna, kar je (c). Pri (b) je celoštevilska rešitev z vrednostjo $\bar z$ dopustna za CLP, zato je $z^* \ge \bar z$; skupaj z (a) velja enakost. $\square$

Pri minimizaciji se neenakost obrne: sprostitev da **spodnjo** mejo.

Če so vse spremenljivke cele in imajo v $z$ cele koeficiente, je tudi $z^*$ celo število. Mejo smemo tedaj zaokrožiti navzdol: iz $\bar z = 13{,}5$ sledi $z^* \le 13$.

*Hiter preizkus:* ali smemo mejo $13{,}5$ zaokrožiti, če miza prinese $2{,}4$ stotaka? (Ne: $z$ potem ni nujno celo število.)

**3. Zakaj ne kar zaokrožimo?** Okoli točke $(1{,}5; 4{,}5)$ so štiri cele točke. Točke $(2, 4)$, $(1, 5)$ in $(2, 5)$ kršijo omejitve. Ostane $(1, 4)$ z $z = 11$. Na sliki pa je tudi $(3, 2)$ z $z = 13$, ki sploh ni soseda.

Pri tem programu zaokroževanje izgubi $200$ € od možnih $1300$ €. Pri drugih je lahko nedopusten prav vsak zaokrožen približek.

:::premisli
Program ima vse koeficiente v omejitvah pozitivne in vse omejitve oblike $\le$, spremenljivke so nenegativne. Kaj lahko zagotovo poveš o zaokroževanju optimuma sprostitve navzdol?
---
Navzdol zaokrožena rešitev je dopustna, saj manjše vrednosti spremenljivk zmanjšajo leve strani, nenegativnost pa se ohrani. Optimalna ni nujno: pri mizarstvu da $11$ namesto $13$. Pri omejitvah oblike $\ge$ ali $=$ odpade tudi dopustnost.
:::

**4. Vejitev.** V optimumu sprostitve je $x = 1{,}5$. V nobeni celoštevilski rešitvi $x$ ne leži strogo med $1$ in $2$, zato nalogo razdelimo na dva **podproblema**: v enem dodamo $x \le 1$, v drugem $x \ge 2$. Splošno pri $x_j = v \notin \mathbb{Z}$ vejimo v
$$x_j \le \lfloor v \rfloor \quad \text{ali} \quad x_j \ge \lfloor v \rfloor + 1$$

Vsaka celoštevilska rešitev pristane v natanko enem podproblemu, torej nobene ne izgubimo. Točka $(1{,}5; 4{,}5)$ pa ni v nobenem. Izrezali smo del območja, v katerem celih točk ni.

*Hiter preizkus:* kako vejimo pri $y = \frac{11}{3}$? (Na $y \le 3$ in $y \ge 4$.)

**5. Omejevanje.** Najboljšo doslej najdeno celoštevilsko rešitev imenujemo **trenutni rekord**, njeno vrednost označimo z $z_r$. Podproblem **zapremo**, torej ga ne vejimo več, v enem od treh primerov:

- **nedopustnost**: sprostitev podproblema nima rešitve;
- **celoštevilskost**: optimum sprostitve je celoštevilski; če je boljši od rekorda, postane novi rekord;
- **meja**: meja podproblema ni boljša od rekorda, $\bar z \le z_r$.

Tretji razlog je srce metode. Podproblem z mejo $12{,}6$ lahko vsebuje več celih točk, a če že poznamo rešitev z vrednostjo $13$, nas nobena od njih ne zanima.

**6. Celoten postopek na mizarstvu.** Med odprtimi podproblemi izberemo tistega z najvišjo mejo. Optimum podproblema je pogosto tam, kjer novi pogoj seka eno od omejitev: pri $x = 1$ iz $3 \cdot 1 + 5y = 27$ dobimo $y = \frac{24}{5}$.

| podproblem | optimum | meja $\bar z$ |
|---|---|---|
| $P_0$: začetni | $(\frac{3}{2}, \frac{9}{2})$ | $13{,}5$ |
| $P_1$: $x \le 1$ | $(1, \frac{24}{5})$ | $12{,}6$ |
| $P_2$: $x \ge 2$ | $(2, \frac{11}{3})$ | $13{,}33$ |
| $P_3$: $P_2$, $y \le 3$ | $(\frac{12}{5}, 3)$ | $13{,}2$ |
| $P_4$: $P_2$, $y \ge 4$ | ni rešitve | – |
| $P_5$: $P_3$, $x \le 2$ | $(2, 3)$ | $12$ |
| $P_6$: $P_3$, $x \ge 3$ | $(3, 2)$ | $13$ |

:::risba skica
opis: Drevo podproblemov. Koren P₀ z mejo 13,5 ima levega otroka P₁ (x ≤ 1, meja 12,6) in desnega P₂ (x ≥ 2, meja 13,33). P₂ ima otroka P₃ (y ≤ 3, meja 13,2) in P₄ (y ≥ 4, prazen). P₃ ima otroka P₅ (x ≤ 2, vrednost 12) in P₆ (x ≥ 3, vrednost 13).
območje: -0,6; -0,9 .. 8,2; 6,8
enota: 34
črta: 3; 6 -> 1; 4
napis: 1,25; 5,1 | x ≤ 1 | sredina
črta: 3; 6 -> 5; 4
napis: 4,75; 5,1 | x ≥ 2 | sredina
črta: 5; 4 -> 3,4; 2
napis: 3,45; 3,1 | y ≤ 3 | sredina
črta: 5; 4 -> 6,6; 2
napis: 6,55; 3,1 | y ≥ 4 | sredina
črta: 3,4; 2 -> 1,6; 0
napis: 1,75; 1,1 | x ≤ 2 | sredina
črta: 3,4; 2 -> 5,2; 0
napis: 5,05; 1,1 | x ≥ 3 | sredina
točka: 3; 6 | P_0: 13,5 | nad
točka: 1; 4 | P_1: 12,6 | pod
točka: 5; 4 | P_2: 13,33 | desno
točka: 3,4; 2 | P_3: 13,2 | desno
točka: 6,6; 2 | P_4: prazno | pod
točka: 1,6; 0 | P_5: 12 | pod
točka: 5,2; 0 | P_6: 13, rekord | pod
podnapis: Drevo vejitve: ob vozliščih so meje, ob vejah dodani pogoji
:::

$P_4$ zapremo zaradi nedopustnosti: že $x = 2$ in $y = 4$ zahtevata $22$ ur. $P_6$ je celoštevilski in da rekord $z_r = 13$. $P_5$ je celoštevilski, a slabši. $P_1$ zapremo zaradi meje, saj je $12{,}6 \le 13$. Odprtih podproblemov ni več, zato je $(3, 2)$ optimum: tri omare, dve mizi, $1300$ €.

Velikost drevesa je odvisna od vrstnega reda. V skici najprej ponovi vejitve iz tabele: rešiš $7$ podproblemov. Nato začni znova in koren veji po $y$ ali pa pred $P_2$ razveji $P_1$. Optimum ostane isti, drevo pa zraste, ker dober rekord najdeš pozneje.

:::skica mizarski-rez/vejitev
opis: Interaktivna skica. Območje sprostitve mizarstva z optimumom (1,5; 4,5) in mejo 13,5. Učenec izbere podproblem v drevesu in vejo po x ali y; pas brez celih točk se izreže, v drevesu se pojavita podproblema z mejama. Po tabeli je rešenih 7 podproblemov, ob slabši izbiri 9, 11 ali 13.
:::

:::premisli
Mizarstvo išče največji $z = 3x + 2y$ v celih številih, sprostitev v korenu da mejo $13{,}5$. Kaj bi se spremenilo, če bi dopustno točko $(3, 2)$ poznali že pred začetkom, na primer iz izkušenj delavnice?
---
Končali bi pri korenu. Meja $13{,}5$ se zaokroži na $13$, rekord je $13$, torej boljše rešitve ni. Dober začetni rekord drevo pogosto močno zmanjša, zato ga reševalniki iščejo s hitrimi približnimi metodami.
:::

**7. Ali se postopek konča?**

**Izrek.** Naj bodo vse spremenljivke celoštevilske in naj bo vsaka z omejitvami navzgor in navzdol omejena. Potem se vejitev in omejevanje konča po končno mnogo korakih. Vrne optimalno rešitev ali pa ugotovi, da dopustne ni.

**Dokaz.** *Končnost.* Naj ima $x_j$ cele meje $l_j \le x_j \le u_j$. Vejitev po $x_j$ v vsakem podproblemu skrajša interval vsaj za $1$. Na vsaki poti od korena je zato največ $\sum_j (u_j - l_j)$ vejitev, drevo je končne globine in ima končno vozlišč. Ko so vsi intervali dolgi $0$, je sprostitev nedopustna ali celoštevilska, torej vozlišče zapremo.
*Pravilnost.* Vejitev ne izgubi nobene celoštevilske rešitve. Zaprto vozlišče ne vsebuje rešitve, ki bi bila boljša od končnega rekorda: pri nedopustnosti je sploh ni, pri celoštevilskosti je najboljša upoštevana, pri meji to pove izrek o sprostitvi. Ko odprtih vozlišč ni, je rekord optimalen. $\square$

**8. Vmesni rezultat z jamstvom.** Pri velikih nalogah postopek pogosto ustavimo prej. Tudi tedaj vemo, kako blizu smo: $z^*$ leži med rekordom $z_r$ in najvišjo mejo $z_m$ še odprtih vozlišč. (Če odprtih vozlišč ni več, je $z_m = z_r$.) **Relativna vrzel** je
$$g = \frac{z_m - z_r}{z_r}, \qquad z_r > 0$$
Pri vrzeli $2\,\%$ je optimum kvečjemu $2\,\%$ nad najdeno rešitvijo.

**9. Binarne spremenljivke govorijo o odločitvah.** Naj bodo $u, v \in \{0, 1\}$ odločitve.

- Največ ena od obeh: $u + v \le 1$.
- $u$ je dovoljena le skupaj z $v$: $u \le v$.
- Zagonski strošek $F$ plačamo le, če izdelujemo ($0 \le x \le M$): v dobiček zapišemo $-Fu$ in dodamo $x \le Mu$.

Pri $u = 0$ zadnja neenačba izsili $x = 0$, pri $u = 1$ pa ne prepove ničesar novega, če je $M$ res zgornja meja za $x$.

*Hiter preizkus:* kako zapišemo, da izberemo natanko dva od štirih projektov? (Vsota štirih binarnih spremenljivk je $2$.)

## Rešeni primeri

### Primer 1: hlodovina na tovornjakih

Žaga mora v enem dnevu s sečišča pripeljati $118\,\mathrm{t}$ hlodovine. Velik tovornjak odpelje $25\,\mathrm{t}$ in stane $300$ €, majhen odpelje $10\,\mathrm{t}$ in stane $140$ €. Obeh vrst lahko najame poljubno mnogo, tovornjaki pa niso nujno polni. Določi najcenejši prevoz in dokaži, da je najcenejši.

**Podatki:** $25x + 10y \ge 118$; cena $300x + 140y$; $x, y$ nenegativni celi števili
**Iščemo:** optimalna $x$ in $y$ ter najmanjšo ceno

:::formula
$$C = 300x + 140y \to \min$$
pri minimizaciji je vrednost sprostitve spodnja meja: $\bar C \le C^*$
:::

**Rešitev:**

1. Tona z velikim tovornjakom stane $300 : 25 = 12$ €, z majhnim $140 : 10 = 14$ €. Sprostitev zato vzame samo velike: $x = 118 : 25 = 4{,}72$, cena je $4{,}72 \cdot 300 = 1416$ €.
2. Vejimo po $x$. Pri $x \ge 5$ je najceneje $x = 5$, $y = 0$, cena je $1500$ €. To je prvi rekord.
3. Pri $x \le 4$ sprostitev vzame $x = 4$ in $y = 1{,}8$, meja je $1200 + 140 \cdot 1{,}8 = 1452$ €. Ker je manj od $1500$ €, vejimo naprej po $y$.
4. $x \le 4$, $y \le 1$: največ $4 \cdot 25 + 10 = 110\,\mathrm{t}$, nedopustno.
5. $x \le 4$, $y \ge 2$: sprostitev da $x = 98 : 25 = 3{,}92$ in mejo $1176 + 280 = 1456$ €. Spet vejimo po $x$.
6. Pri $x = 4$ je optimum $(4, 2)$: $120\,\mathrm{t}$ za $1200 + 280 = 1480$ €, nov rekord. Pri $x \le 3$ sprostitev s točko $(3; 4{,}3)$ da mejo $900 + 602 = 1502$ €, kar je nad rekordom, zato vejo zapremo.
7. Odgovor: štirje veliki in dva majhna tovornjaka za $1480$ €. Navzgor zaokrožena sprostitev ($5$ velikih) bi stala $20$ € več.

### Primer 2: izbira sečišč

Gozdarsko podjetje izbira sečišča. Ravninsko ($x$) zaposli stroj za sečnjo $5$ dni in ekipo sekačev $2$ dni ter prinese $4$ tisoč €. Strmo ($y$) zahteva $3$ dni stroja in $6$ dni ekipe ter prinese $7$ tisoč €. Stroj je na voljo $19$ dni, ekipa $10$ dni. Ponujenih sečišč obeh vrst je dovolj, vsako pa podjetje prevzame v celoti. Določi najboljšo izbiro z vejitvijo in omejevanjem.

**Podatki:** $5x + 3y \le 19$, $2x + 6y \le 10$, $x, y \ge 0$ celi; dobiček $4x + 7y$ (v tisoč €)
**Iščemo:** $x$, $y$ in največji dobiček

:::formula
$$z = 4x + 7y \to \max$$
vozlišče zapremo, če je nedopustno, celoštevilsko ali če je $\lfloor \bar z \rfloor \le z_r$
:::

**Rešitev:**

1. Koren: premici se sekata v $(3{,}5; 0{,}5)$, kjer je $\bar z = 14 + 3{,}5 = 17{,}5$. Preostali oglišči sta slabši. V $(3{,}8; 0)$ je vrednost $15{,}2$. V $(0, \frac{5}{3})$ je približno $11{,}67$.
2. Vejimo po $x$. Pri $x \ge 4$ bi stroj potreboval vsaj $20$ dni: nedopustno.
3. Pri $x \le 3$ omejuje ekipa: $y = (10 - 6) : 6 = \frac{2}{3}$. Meja je $12 + \frac{14}{3} = \frac{50}{3} \approx 16{,}67$, zaokroženo $16$.
4. Vejimo po $y$. Pri $y \ge 1$ ostane ekipi največ $4$ dni za ravninska sečišča, torej $x \le 2$. Optimum sprostitve je $(2, 1)$ z $z = 8 + 7 = 15$: celoštevilski, rekord $15$.
5. Pri $y \le 0$ je optimum $(3, 0)$ z $z = 12$, slabše od rekorda.
6. Odgovor: dve ravninski in eno strmo sečišče, $15$ tisoč €. Zaokroževanje korena navzdol bi dalo $(3, 0)$ in le $12$ tisoč €.

### Primer 3: naloga iz uvoda

Sklad ima $140$ enot denarja. Projekti A, B, C, D, E stanejo $70, 80, 20, 70, 40$ in imajo NSV $18, 18, 4, 13, 7$. Izberi projekte z največjo skupno NSV in dokaži optimalnost.

**Podatki:** stroški in NSV zgoraj, proračun $140$; $x_1, \ldots, x_5 \in \{0, 1\}$ za projekte od A do E
**Iščemo:** optimalno izbiro in dokaz

:::formula
$$\sum_{j=1}^{5} c_jx_j \le 140, \qquad z = \sum_{j=1}^{5} n_jx_j \to \max$$
sprostitev $0 \le x_j \le 1$ rešimo tako, da jemljemo po padajočem količniku $\frac{n_j}{c_j}$ in zadnji projekt vzamemo delno
:::

**Rešitev:**

1. *Zakaj je pravilo za sprostitev pravo?* Če bi imel projekt z večjim količnikom še prostor, projekt z manjšim pa delež, bi s prestavitvijo iste vsote denarja NSV povečali.
2. Količniki so po vrsti približno $0{,}257$; $0{,}225$; $0{,}2$; $0{,}186$; $0{,}175$, projekti so torej že urejeni.
3. **Koren.** A v celoti ($70$), za B ostane $70$ od $80$: $x_2 = \frac{7}{8}$. Meja je $18 + \frac{7}{8} \cdot 18 = 33{,}75$, zaokroženo $33$. Vejimo po B.
4. **B izbran.** Ostane $60$, za A je to $\frac{6}{7}$: meja $18 + \frac{6}{7} \cdot 18 \approx 33{,}43$, zaokroženo $33$.
5. **B zavrnjen.** A in C stanejo $90$, za D ostane $50$ od $70$: meja $22 + \frac{5}{7} \cdot 13 \approx 31{,}29$, zaokroženo $31$.
6. Najvišjo mejo ima veja z B, zato jo delimo po A. *B in A*: $150 > 140$, nedopustno. *B brez A*: B, C in $\frac{4}{7}$ projekta D, meja $22 + \frac{4}{7} \cdot 13 \approx 29{,}43$, zaokroženo $29$.
7. Zdaj ima najvišjo mejo veja brez B. Delimo jo po D. *Brez B, z D*: ostane $70$, ravno za A. Rešitev A in D je celoštevilska, $z = 18 + 13 = 31$. To je rekord.
8. *Brez B in D*: A, C, E, strošek $130$, $z = 29$, slabše od rekorda.
9. Odprta je še veja *B brez A* z mejo $29$, ki je zaradi $29 \le 31$ zaprta. Odprtih vozlišč ni.
10. Odgovor: sklad financira A in D z NSV $31$, to je $3{,}1$ milijona €, in porabi ves proračun. Izbira po donosnosti je dala le $29$. Namesto $32$ izbir smo pregledali $7$ vozlišč.

### Primer 4: zdaj ti

Tovarna pohištva razmišlja o dveh serijah. Stoli: zagon $900$ €, $25$ € dobička na kos, največ $60$ kosov, $2$ uri na kos. Mizice: zagon $300$ €, $40$ € na kos, največ $20$ kosov, $4$ ure na kos. Na voljo je $120$ ur. Katere serije naj zažene?

**Podatki:** $x$ stolov, $y$ mizic (celi števili, $x, y \ge 0$); $u, v \in \{0, 1\}$ povesta, ali serijo zaženemo
**Iščemo:** optimalni proizvodni načrt

:::formula
$$z = 25x + 40y - 900u - 300v \to \max$$
$$2x + 4y \le 120, \qquad x \le 60u, \qquad y \le 20v$$
:::

**Rešitev:**

1. V optimumu sprostitve sta $u$ in $v$ najmanjša možna: $u = \frac{x}{60}$ in $v = \frac{y}{20}$. Zagon stolov tako stane $15$ € na kos, zagon mizic tudi $15$ € na kos, zato je $z = 10x + 25y$.
2. Ura dela prinese pri stolih $5$ €, pri mizicah $6{,}25$ €. Najprej torej $y = 20$ ($80$ ur), nato $x = 20$ ($40$ ur). Meja je $200 + 500 = 700$ €, pri tem je $v = 1$ in $u = \frac{1}{3}$.
3. Vejimo po $u$. Pri $u = 0$ je $x = 0$, $y = 20$, $v = 1$: celoštevilsko, $z = 800 - 300 = 500$ €. Rekord.
4. Dokončaj sam: reši vejo $u = 1$ in odloči.

:::premisli
Tovarna ima $120$ ur. Stol prinese $25$ € in vzame $2$ uri (največ $60$ kosov), mizica $40$ € in $4$ ure (največ $20$ kosov). Zagon stolov stane $900$ €, mizic $300$ €. Samo mizice dajo $500$ €. Koliko da veja $u = 1$, v kateri zaženemo stole, in kaj tovarna izbere?
---
Pri $u = 1$ je zagon stolov plačan, sprostitev je $z = 25x + 25y - 900$. Ura pri stolih zdaj prinese $12{,}5$ €, pri mizicah $6{,}25$ €, zato $x = 60$ porabi vseh $120$ ur in $y = 0$, $v = 0$. Vrednost je $1500 - 900 = 600$ €, rešitev je celoštevilska in boljša od $500$ €. Tovarna zažene samo stole. Zaokrožitev $u = \frac{1}{3}$ na $1$ pri istem načrtu ($20$ stolov, $20$ mizic) bi prinesla le $500 + 800 - 1200 = 100$ €.
:::

## Pogoste napake

- **»Optimum sprostitve zaokrožim in končam.«** Zaokrožena točka je lahko nedopustna ali daleč od optimuma. V mizarstvu je najboljša sosednja točka vredna $11$, optimum $13$. Zaokroževanje kvečjemu ponudi začetni rekord, ki ga je treba preveriti v omejitvah.
- **»Našel sem celoštevilsko rešitev, torej je konec.«** Celoštevilska rešitev zapre le svoje vozlišče. Končaš, ko so vsa ostala zaprta zaradi meje, nedopustnosti ali celoštevilskosti.
- **Obrnjena meja pri minimizaciji.** Pri iskanju najcenejše rešitve sprostitev da spodnjo mejo in vozlišče zapreš, ko je $\bar C \ge C_r$. Tudi zaokroževanje se obrne: pri celih cenah smeš mejo zaokrožiti navzgor.
- **Mejo zaokrožim, čeprav vrednosti niso cele.** Iz $\bar z = 13{,}5$ sledi $z^* \le 13$ le, če je $z$ v vsaki dopustni rešitvi celo število. Pri dobičku $2{,}4$ na kos ali v mešanem programu tega ne smeš.
- **Vejitev, ki pusti luknjo ali prekrivanje.** Pri $x = 2{,}4$ sta veji $x \le 2$ in $x \ge 3$. Veja $x \ge 2$ namesto $x \ge 3$ še vedno vsebuje $x = 2{,}4$, zato ne napreduješ. Veji $x \le 1$ in $x \ge 3$ pa izgubita vse rešitve z $x = 2$.

## Povzetek

- **CLP** je linearni program s celoštevilskimi spremenljivkami; v binarnem so vrednosti $0$ in $1$.
- **Linearna sprostitev** izpusti celoštevilskost. Pri maksimumu da zgornjo, pri minimumu spodnjo mejo:

$$z^* \le \bar z \quad \text{(maksimum)}$$

- **Vejitev:** pri $x_j = v \notin \mathbb{Z}$ dodamo $x_j \le \lfloor v \rfloor$ ali $x_j \ge \lfloor v \rfloor + 1$; nobena cela rešitev se ne izgubi.
- **Vozlišče zapremo**, če je nedopustno, če ima celoštevilski optimum ali če njegova meja ni boljša od rekorda.
- **Konec** je, ko ni odprtih vozlišč. Pri omejenih celih spremenljivkah je postopek končen.
- Če so vrednosti $z$ cele, mejo pri maksimumu zaokrožimo navzdol.
- **Zagonski strošek:** $-Fu$ v namenski funkciji in $x \le Mu$, $u \in \{0, 1\}$.

## Za izpit

Znati moraš povedati:

- definicijo CLP, mešanega in binarnega programa ter linearne sprostitve;
- izrek o meji iz sprostitve (vse tri trditve) z dokazom, za maksimum in za minimum;
- pravilo vejitve in utemeljitev, da ne izgubimo nobene rešitve;
- tri razloge za zaprtje vozlišča in kdaj smemo mejo zaokrožiti;
- izrek o končnosti in pravilnosti s pogojem omejenosti in dokazom;
- modeliranje zagonskih stroškov in logičnih pogojev z binarnimi spremenljivkami.

### Naloga 1

Podatkovni center kupuje strežnike. Tip A zasede $4$ enote v omari in porabi $5\,\mathrm{kW}$, tip B zasede $6$ enot in porabi $3\,\mathrm{kW}$. Na voljo je $36$ enot in $26\,\mathrm{kW}$. Strežnik A obdela $7$, strežnik B pa $5$ tisoč zahtevkov na sekundo. (a) Z vejitvijo in omejevanjem določi nakup z največjo zmogljivostjo. (b) Center dobi $1\,\mathrm{kW}$ več moči. Za koliko zraste optimum sprostitve in za koliko optimum celoštevilskega programa?

**Rešitev:**

1. Model: $z = 7x + 5y \to \max$, $4x + 6y \le 36$, $5x + 3y \le 26$, $x, y \ge 0$ celi. Vrednosti $z$ so cele.
2. $P_0$: iz obeh enačb sledi $x = \frac{8}{3}$, $y = \frac{38}{9}$ in $\bar z = \frac{358}{9} \approx 39{,}78$. Oglišči $(5{,}2; 0)$ in $(0, 6)$ dasta $36{,}4$ in $30$. Vejimo po $x$.
3. $P_1$, $x \le 2$: omejuje prostor, $y = \frac{14}{3}$, $\bar z = \frac{112}{3} \approx 37{,}33$, zaokroženo $37$.
4. $P_2$, $x \ge 3$: omejuje moč, $x = 3$, $y = \frac{11}{3}$, $\bar z = \frac{118}{3} \approx 39{,}33$. Meja je višja, zato vejimo tu, po $y$.
5. $P_3$, $x \ge 3$ in $y \le 3$: $x = \frac{17}{5}$, $\bar z = \frac{194}{5} = 38{,}8$. $P_4$, $x \ge 3$ in $y \ge 4$: moč vsaj $15 + 12 = 27\,\mathrm{kW}$, nedopustno.
6. $P_3$ delimo po $x$. $P_5$, $x = 3$: $(3, 3)$ z $z = 36$. $P_6$, $x \ge 4$: $x = 4$, $y = 2$, $z = 38$, celoštevilsko, rekord.
7. $P_5$ je slabši, $P_1$ ima mejo $37 \le 38$. Vsa vozlišča so zaprta. Center kupi $4$ strežnike A in $2$ strežnika B, zmogljivost je $38$ tisoč zahtevkov na sekundo.
8. (b) Pri $27\,\mathrm{kW}$ se premici $4x + 6y = 36$ in $5x + 3y = 27$ sekata v $(3, 4)$, $\bar z = 21 + 20 = 41$. Optimum sprostitve je celoštevilski, zato je optimum tudi za CLP; vejitev ni potrebna.
9. Sprostitev zraste za $41 - \frac{358}{9} = \frac{11}{9} \approx 1{,}22$, celoštevilski optimum pa za $41 - 38 = 3$. Senčna cena sprostitve torej ne pove, koliko je dodatni kilovat vreden pri celih strežnikih.

### Naloga 2

Natančno navedi izrek o meji iz linearne sprostitve za **minimizacijski** CLP in ga dokaži. Nato za vsako trditev utemelji, ali drži:
(a) Če ima sprostitev dopustno rešitev, jo ima tudi CLP.
(b) V maksimizacijskem CLP so vse spremenljivke cele, koeficienti v $z$ pa celi. Rekord je $57$, najvišja meja odprtih vozlišč $57{,}9$. Rekord je optimalen.
(c) Če sprostitvi dodamo neenačbo, ki je ne krši nobena celoštevilska dopustna rešitev, se optimum CLP ne spremeni, meja pa se ne poslabša.

**Rešitev:**

1. Izrek: naj bo $C^*$ optimalna vrednost minimizacijskega CLP, $\bar C$ pa optimalna vrednost njegove sprostitve, kadar obstajata. Potem je $\bar C \le C^*$; če je optimalna rešitev sprostitve celoštevilska, je optimalna za CLP; če je sprostitev nedopustna, je nedopusten tudi CLP.
2. Dokaz: dopustna množica $S$ programa CLP je podmnožica dopustne množice $R$ sprostitve. Minimum po večji množici $R$ ni večji od minimuma po $S$, torej $\bar C \le C^*$. Če je $R$ prazna, je prazna tudi $S$. Celoštevilski optimum sprostitve leži v $S$, zato je $C^* \le \bar C$ in velja enakost.
3. (a) Ne drži. Pogoja $1 \le 4x \le 3$ dopuščata $x = \frac{1}{2}$, celega $x$ pa ni.
4. (b) Drži. Vrednost vsake dopustne rešitve je celo število. Boljša rešitev bi imela vrednost vsaj $58$, to pa presega mejo $57{,}9$.
5. (c) Drži. Dopustna množica CLP ostane ista, zato je isti tudi optimum. Dopustna množica sprostitve se kvečjemu zmanjša, zato $\bar z$ pri maksimumu ne zraste (pri minimumu $\bar C$ ne pade). Taki neenačbi pravimo **rez**.

### Naloga 3

Podjetje oskrbuje štiri toplarne z lesnimi sekanci. Skladišče lahko odpre na treh mestih; letni stroški odprtja so $F_1 = 10$, $F_2 = 12$, $F_3 = 8$ tisoč €. Stroški prevoza celotne potrebe toplarne iz posameznega skladišča (v tisoč €) so:

| skladišče | $T_1$, $T_2$ | $T_3$, $T_4$ |
|---|---|---|
| $1$ | $2$, $3$ | $8$, $9$ |
| $2$ | $7$, $4$ | $3$, $5$ |
| $3$ | $9$, $8$ | $4$, $2$ |

(a) Zapiši mešani celoštevilski model. (b) Poišči optimum. (c) Omejitve »iz zaprtega skladišča ne vozimo« lahko zapišemo posamično, $x_{ij} \le y_i$, ali združeno, $\sum_j x_{ij} \le 4y_i$. Pokaži, da za cele $y_i$ povesta isto, in izračunaj mejo, ki jo da sprostitev z združenimi omejitvami.

**Rešitev:**

1. (a) Naj bo $y_i \in \{0, 1\}$ odločitev o odprtju in $x_{ij} \ge 0$ delež potrebe toplarne $j$ iz skladišča $i$. Minimiziramo $\sum_i F_iy_i + \sum_{i,j} c_{ij}x_{ij}$ pri $\sum_i x_{ij} = 1$ za vsak $j$ in $x_{ij} \le y_i$ za vse $i, j$.
2. (b) Pri izbranih skladiščih vsaka toplarna vzame najcenejše odprto. Eno skladišče: $10 + 22 = 32$, $12 + 19 = 31$, $8 + 23 = 31$.
3. Dve skladišči: $\{1, 2\}$ da $22 + 13 = 35$, $\{1, 3\}$ da $18 + 11 = 29$, $\{2, 3\}$ da $20 + 16 = 36$. Vsa tri: $30 + 10 = 40$.
4. Optimum: odpremo skladišči $1$ in $3$; prvo oskrbuje $T_1$ in $T_2$, tretje $T_3$ in $T_4$. Strošek je $29$ tisoč € na leto.
5. (c) Pri $y_i = 0$ oba zapisa izsilita $x_{ij} = 0$ za vse $j$. Pri $y_i = 1$ ne omejita ničesar, saj je vsak $x_{ij} \le 1$ in so toplarne štiri. Za cele $y_i$ sta torej enakovredna.
6. V sprostitvi z združenimi omejitvami je najceneje $y_i = \frac{1}{4}\sum_j x_{ij}$ (to je največ $1$). Vsaka toplarna tako plača $c_{ij} + \frac{F_i}{4}$ in izbere najcenejše skladišče.
7. Doplačila $\frac{F_i}{4}$ so $2{,}5$; $3$; $2$. Najmanjše vsote so za $T_1$: $2 + 2{,}5 = 4{,}5$, za $T_2$: $3 + 2{,}5 = 5{,}5$, za $T_3$: $3 + 3 = 4 + 2 = 6$, za $T_4$: $2 + 2 = 4$. Meja je $4{,}5 + 5{,}5 + 6 + 4 = 20$.
8. Meja $20$ je daleč od $29$, zato bi vejili še dolgo. Posamične omejitve dajo sprostitev z vrednostjo natanko $29$: po šibki dualnosti jo potrdijo cene $v = (8, 7, 6, 8)$ za toplarne. Njihova vsota je $29$, presežki $\sum_j \max(0; v_j - c_{ij})$ pa so $10$, $10$ in $8$ in ne presežejo $F_i$. Več omejitev tu pomeni boljšo mejo.

## Drugače: Na sliki

Predstavljaj si rešetko pik in čeznjo položen prozoren mnogokotnik. Linearni program išče najvišjo točko mnogokotnika, celoštevilski pa najvišjo *piko* v njem.

Vejitev po $x$ iz mnogokotnika izreže navpičen pas med dvema stolpcema pik. V pasu ni nobene pike, je pa v njem dosedanje najvišje oglišče.

:::risba graf
opis: Isti štirikotnik, razdeljen na dva kosa: levi ima x največ 1, desni x vsaj 2. Pas med njima je prazen in vsebuje samo točko (1,5; 4,5). Desno je cela točka (3, 2).
x: 0 .. 6 | 1 | x
y: 0 .. 6 | 1 | y
enako: da
lik: 0; 0 -> 1; 0 -> 1; 4,8 -> 0; 5,4 | modra ozadje
lik: 2; 0 -> 4,2; 0 -> 2; 3,67 | zelena ozadje
črta: 1; 0 -> 1; 6 | črtkano
črta: 2; 0 -> 2; 6 | črtkano
napis: 0,5; 5,65 | P_1 | sredina
napis: 2,45; 3,7 | P_2 | sredina
točka: 0; 0
točka: 0; 1
točka: 0; 2
točka: 0; 3
točka: 0; 4
točka: 0; 5
točka: 1; 0
točka: 1; 1
točka: 1; 2
točka: 1; 3
točka: 1; 4
točka: 2; 0
točka: 2; 1
točka: 2; 2
točka: 2; 3
točka: 3; 0
točka: 3; 1
točka: 4; 0
točka: 3; 2 | (3, 2) | desno | oranžna
točka: 1,5; 4,5
napis: 2,95; 4,5 | (1,5; 4,5) | sredina | rdeča
podnapis: Po vejitvi: levo x ≤ 1, desno x ≥ 2, v pasu med njima ni celih točk
:::

Ostaneta dva manjša kosa, vsak s svojim najvišjim ogliščem. Ti oglišči sta nižji ali enako visoki, zato meja z globino drevesa nikoli ne raste. Nekje v kosih se oglišče naposled ujame s piko: to je rekord. Vsak kos, ki v celoti leži pod višino te pike ali na njej, odložimo, ne da bi pike v njem prešteli.

## Drugače: Uporaba v stroki

- **Finance.** Izbor projektov pri omejenem proračunu, najmanjši lot (količina, pod katero se ne trguje) pri nakupu obveznic in omejitev števila naložb v portfelju so celoštevilski pogoji. Zapišemo jih z binarnimi spremenljivkami kot v Primeru 4.
- **Gozdarstvo.** Pri načrtu sečenj binarna spremenljivka pove, ali sestoj posekamo v danem obdobju. Pogoj $x_i + x_j \le 1$ prepreči, da bi v istem obdobju posekali sosednja sestoja in ustvarili preveliko poseko.
- **Lesarstvo.** Pri razrezu plošč štejemo, kolikokrat uporabimo posamezen vzorec razreza. Cilj je najmanjše število porabljenih plošč, vzorci pa se ponovijo celo število krat.
- **Računalništvo.** Reševalniki, kot so CPLEX, Gurobi, HiGHS in CBC, združujejo vejitev in omejevanje z rezi in s hitrim iskanjem začetnih rešitev. V izpisu ves čas kažejo rekord, mejo in vrzel (*gap*).

## Drugače: Bolj natančno

**Rezi.** Mizarstvu dodajmo neenačbo, ki jo izpeljemo iz omejitev. Prvo pomnožimo z $\frac{9}{16}$, drugo z $\frac{1}{16}$ in seštejemo: dobimo $3x + 2y \le 13{,}5$. Za cele $x, y$ je leva stran cela, torej velja celo $3x + 2y \le 13$. Ta **Chvátal–Gomoryjev rez** izloči točko $(1{,}5; 4{,}5)$, celih točk pa nobene. Metoda, ki reze dodaja v vozliščih drevesa, se imenuje *branch and cut*.

**Kdaj vejitev ni potrebna.** Matrika je **popolnoma unimodularna**, če ima vsaka njena kvadratna podmatrika determinanto $-1$, $0$ ali $1$. Če je taka matrika $A$ in je vektor $b$ celoštevilski, so vsa oglišča območja $Ax \le b$, $x \ge 0$ celoštevilska: oglišče po Cramerjevem pravilu izračunamo z deljenjem z determinanto $\pm 1$. Tak je na primer problem največjega pretoka v omrežju.

**Zahtevnost.** Celoštevilsko programiranje je v splošnem NP-težko in drevo lahko raste eksponentno. Naj bo $n$ lih in omejitev $2x_1 + \cdots + 2x_n = n$ z binarnimi $x_j$. Celoštevilske rešitve ni, ker je leva stran soda. Dokler pa je določenih največ $\frac{n-1}{2}$ spremenljivk, je sprostitev še dopustna, zato mora vejitev do globine vsaj $\frac{n+1}{2}$. Drevo ima vsaj $2^{(n+1)/2}$ listov.

**Omejenost ni okras.** Pri pogoju $2x - 2y = 1$ z nenegativnima celima $x, y$ rešitve ni. Ker sta $x$ in $y$ navzgor neomejena, se vejitev nikoli ne ustavi. Pri $\min x$ so optimumi sprostitev po vrsti $(0{,}5; 0)$; $(1; 0{,}5)$; $(1{,}5; 1)$ in tako brez konca.

## Preveri se

? Na sliki je drevo za maksimizacijski program s samimi celimi spremenljivkami in celimi koeficienti v $z$. Števila so meje sprostitev, v vozlišču C je sprostitev dala celoštevilsko rešitev. Rekord je 38. Koliko listov (A, B, C, D) moramo še vejiti?
:::risba skica
opis: Drevo s korenom z mejo 41,7. Levi otrok ima mejo 39,2 in lista A z mejo 38,9 in C s celoštevilsko rešitvijo 38. Desni otrok ima mejo 40,9 in lista B z mejo 40,5 in D z mejo 37,1.
območje: -0,6; -0,9 .. 8; 4,8
enota: 34
črta: 3,5; 4 -> 1,5; 2
črta: 3,5; 4 -> 5,5; 2
črta: 1,5; 2 -> 0,4; 0
črta: 1,5; 2 -> 2,6; 0
črta: 5,5; 2 -> 4,6; 0
črta: 5,5; 2 -> 6,7; 0
točka: 3,5; 4 | 41,7 | nad
točka: 1,5; 2 | 39,2 | levo
točka: 5,5; 2 | 40,9 | desno
točka: 0,4; 0 | A: 38,9 | pod
točka: 2,6; 0 | C: 38 | pod
točka: 4,6; 0 | B: 40,5 | pod
točka: 6,7; 0 | D: 37,1 | pod
podnapis: Meje sprostitev v drevesu; C je celoštevilska rešitev
:::
= 1
~ 2 | Mejo v A zaokroži navzdol: 38,9 pomeni največ 38, to pa ni boljše od rekorda.
~ 3 | Vozlišče D zapre že meja 37,1, ki je pod rekordom 38, vozlišče A pa zaokrožena meja 38.
~ 4 | List C je celoštevilski in zato zaprt; pri ostalih primerjaj mejo z rekordom.
> Vejimo le B: $40{,}5$ dopušča vrednosti $39$ in $40$. A ima zaokroženo mejo $38$, D $37$, C pa je celoštevilski.

? Reševalnik pri načrtu naložb po eni uri izpiše najboljšo najdeno rešitev 47,2 milijona € in zgornjo mejo 48,6 milijona €. Kolikšna je relativna vrzel glede na najdeno rešitev v odstotkih? Vpiši na dve decimalki.
= 2,97 % | 0,03
~ 2,88 % | Delil si z zgornjo mejo; vprašanje zahteva delež glede na najdeno rešitev.
~ 1,4 % | To je razlika v milijonih €, ne delež.
> $\frac{48{,}6 - 47{,}2}{47{,}2} \approx 0{,}0297$. Optimum je kvečjemu približno $3\,\%$ nad najdeno rešitvijo.

? Zakaj smemo pri $y = \frac{11}{3}$ program nadomestiti s podproblemoma $y \le 3$ in $y \ge 4$, čeprav s tem izločimo optimum sprostitve?
- Ker optimum sprostitve nikoli ni uporaben.
~ Uporaben je: njegova vrednost je meja. Ni pa dopustna rešitev celoštevilskega programa.
+ Ker ima vsaka celoštevilska rešitev bodisi $y \le 3$ bodisi $y \ge 4$, izločeni pas pa celih vrednosti nima.
- Ker je optimalna celoštevilska rešitev vedno ena od točk $y = 3$ ali $y = 4$.
~ Ni res: optimum je lahko daleč od optimuma sprostitve. V mizarstvu je bil v podproblemu $y \le 3$ pri $y = 2$.
- Ker se vrednost sprostitve pri tem ne spremeni.
~ Vrednost se v podproblemih praviloma zmanjša ali ostane enaka; prav manjše meje omogočijo zapiranje.
> Vejitev razdeli množico celoštevilskih rešitev na dva dela in nobene ne izgubi.

? V minimizacijskem programu z izključno celimi vrednostmi stroškov ima vozlišče spodnjo mejo 128,3. Kolikšna je največja vrednost trenutnega rekorda, pri kateri smemo vozlišče zapreti?
= 129
~ 128 | Pri minimizaciji mejo zaokrožimo navzgor: rešitev v vozlišču stane vsaj 129.
~ 130 | Pri rekordu 130 bi vozlišče lahko skrivalo boljšo rešitev z vrednostjo 129.
> Rešitve v vozlišču stanejo vsaj $129$. Pri rekordu $129$ ali manj zato v njem ni boljše.

? Lekarniška veriga odloča, ali odpre skladišče ($u \in \{0, 1\}$). Iz njega lahko pošlje $x$ palet, največ $60$. Katera omejitev poskrbi, da iz neodprtega skladišča ne pošlje ničesar, odprtega pa dodatno ne omeji?
- $x \ge 60u$
~ Odprto skladišče bi moralo poslati vsaj $60$ palet, zaprto pa bi smelo poslati karkoli.
- $u \le 60x$
~ To pove, da skladišča brez pošiljk ni dovoljeno odpreti; pošiljke iz zaprtega skladišča ne prepreči.
+ $x \le 60u$
- $x + u \le 60$
~ Pri $u = 0$ dovoli kar $60$ palet, torej odločitve o odprtju ne poveže s pošiljkami.
> Pri $u = 0$ sledi $x \le 0$, pri $u = 1$ pa $x \le 60$, kar že velja.

:::simboli
x, y | celoštevilski spremenljivki | | | npr. število omar in miz
z | vrednost namenske funkcije | | | $z^*$ je optimum CLP; v mizarstvu v stotakih €
\bar z, \bar C | optimalna vrednost linearne sprostitve | | | zgornja meja pri maksimumu, spodnja pri minimumu
z_r | vrednost trenutnega rekorda | | | najboljša najdena celoštevilska rešitev
z_m | najvišja meja odprtih vozlišč | | |
g | relativna vrzel | g = \frac{z_m - z_r}{z_r} | – |
x_j | $j$-ta spremenljivka | | | pri projektih $0$ ali $1$
v | necela vrednost spremenljivke oziroma odločitev o drugi seriji | | | v Primeru 4 je $v \in \{0, 1\}$
u | binarna odločitev o zagonu | | | $1$ pomeni da, $0$ ne
C | cena prevoza | C = 300x + 140y | € | $C^*$ je najmanjša
c_j | strošek $j$-tega projekta | | | enota je $100\,000$ €
n_j | neto sedanja vrednost $j$-tega projekta | | | enota je $100\,000$ €
j | zaporedna številka spremenljivke | | |
P_0 | začetni problem (koren drevesa) | | | podproblemi so $P_1, P_2, \ldots$
F | zagonski strošek | | € |
M | zgornja meja za $x$ | | |
:::

<<RACUN
resi: 5*x+3*y=21, 3*x+5*y=27 | x, y | x=3/2, y=9/2
vrednost: 3*1.5+2*4.5 | 13.5
vrednost: 3*21/5 | 12.6
vrednost: 2*27/5 | 10.8
resi: 5*2+3*y=21 | y | 11/3
enako: 3*2+2*11/3 | 40/3
resi: 5*x+3*3=21 | x | 12/5
enako: 3*12/5+2*3 | 66/5
resi: 3*1+5*y=27 | y | 24/5
enako: 3*1+2*24/5 | 63/5
enako: 3*3+2*2 | 13
enako: 3*2+2*3 | 12
vrednost: 118/25*300 | 1416
vrednost: 300*4+140*1.8 | 1452
enako: 300*4+140*2 | 1480
vrednost: 300*98/25+140*2 | 1456
vrednost: 300*3+140*4.3 | 1502
resi: 5*x+3*y=19, 2*x+6*y=10 | x, y | x=7/2, y=1/2
vrednost: 4*3.5+7*0.5 | 17.5
vrednost: 4*3.8 | 15.2
enako: 4*3+7*2/3 | 50/3
enako: 4*2+7*1 | 15
vrednost: 18+7/8*18 | 33.75
vrednost: 18+6/7*18 | 33.43
vrednost: 22+5/7*13 | 31.29
vrednost: 22+4/7*13 | 29.43
enako: 18+13 | 31
enako: 10*20+25*20 | 700
enako: 40*20-300 | 500
enako: 25*60-900 | 600
enako: 25*20+40*20-1200 | 100
resi: 4*x+6*y=36, 5*x+3*y=26 | x, y | x=8/3, y=38/9
enako: 7*8/3+5*38/9 | 358/9
enako: 7*2+5*14/3 | 112/3
enako: 7*3+5*11/3 | 118/3
enako: 7*17/5+5*3 | 194/5
enako: 7*4+5*2 | 38
resi: 4*x+6*y=36, 5*x+3*y=27 | x, y | x=3, y=4
enako: 41-358/9 | 11/9
enako: 10+8+2+3+4+2 | 29
vrednost: 4.5+5.5+6+4 | 20
enako: 9/16*(5*x+3*y)+1/16*(3*x+5*y) | 3*x+2*y
vrednost: 9/16*21+1/16*27 | 13.5
vrednost: (48.6-47.2)/47.2 | 0.0297
>>
