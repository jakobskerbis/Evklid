---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Biologi v šestih gozdovih, od A do F, vzorčijo isto vrsto hrošča, ki ne leti. Zanima jih, kako močno se populacije genetsko razlikujejo od tiste v gozdu A. Pričakovali so: dlje po zraku, večja razlika. V tabeli sta zračna razdalja in genska razlika do gozda A (poenostavljeni, izmišljeni podatki):

| gozd | razdalja [km] | razlika |
|---|---|---|
| B | $3{,}0$ | $0{,}021$ |
| C | $4{,}0$ | $0{,}012$ |
| D | $6{,}3$ | $0{,}045$ |
| E | $6{,}0$ | $0{,}050$ |
| F | $8{,}0$ | $0{,}061$ |

Najbližji gozd B ni najbolj podoben, E pa je bližje kot D in kljub temu bolj različen. Ravnilo na zemljevidu podatkov ne pojasni.

Hrošč ne hodi po ravni črti. Skozi strnjen gozd gre zlahka, čez cesto in njivo težko. Pokrajina je zanj **omrežje** prehodov z različno ceno. Na takem omrežju se postavijo tri vprašanja: katera pot je najcenejša, s katerimi prehodi najceneje povežemo vse gozdove in koliko osebkov lahko sploh prehaja. Ista tri vprašanja zastavljajo načrtovalci vodovodov, gozdnih cest in računalniških omrežij.

## Razlaga

**1. Uteženo omrežje.**

**Definicija.** **Utežen graf** je graf $G = (V, E)$ s funkcijo $w\colon E \to \mathbb{R}$, ki vsaki povezavi $e$ priredi **utež** $w(e)$: dolžino, ceno ali čas. Številu vozlišč rečemo $n$, številu povezav $m$. **Dolžina poti** je vsota uteži njenih povezav. **Razdalja** $d(s, v)$ je dolžina najkrajše poti od $s$ do $v$; če poti ni, pišemo $d(s, v) = \infty$.

Naš graf ima uteži »cena prehoda« (večje je težje). Vozlišča so narisana približno tam, kjer so gozdovi:

:::risba skica
opis: Graf šestih gozdov: A levo, B zgoraj levo, C spodaj levo, D zgoraj desno, E spodaj desno, F desno. Povezave: AB 7, AC 3, BC 2, BD 6, CE 9, DE 2, DF 8, EF 3.
območje: -0,7; -0,9 .. 8,7; 5
enota: 31
črta: 0; 2 -> 2; 4,2
napis: 0,73; 3,34 | 7 | sredina
črta: 0; 2 -> 3,5; 0
napis: 1,57; 0,69 | 3 | sredina
črta: 2; 4,2 -> 3,5; 0
napis: 3,09; 2,22 | 2 | sredina
črta: 2; 4,2 -> 6; 4
napis: 4,02; 4,46 | 6 | sredina
črta: 3,5; 0 -> 5,8; 0,6
napis: 4,74; -0,05 | 9 | sredina
črta: 6; 4 -> 5,8; 0,6
napis: 5,54; 2,32 | 2 | sredina
črta: 6; 4 -> 8; 2
napis: 7,25; 3,25 | 8 | sredina
črta: 5,8; 0,6 -> 8; 2
napis: 7,09; 1 | 3 | sredina
točka: 0; 2 | A | levo
točka: 2; 4,2 | B | nad
točka: 3,5; 0 | C | pod
točka: 6; 4 | D | nad
točka: 5,8; 0,6 | E | pod
točka: 8; 2 | F | desno
podnapis: Omrežje prehodov med gozdovi; števila so cene
:::

*Hiter preizkus:* koliko stane pot A–C–E? ($3 + 9 = 12$.)

**2. Kosi najkrajše poti so najkrajši.**

**Trditev.** Naj graf nima ciklov z negativno dolžino. Če gre najkrajša pot od $s$ do $v$ skozi $u$, je njen del od $s$ do $u$ najkrajša pot od $s$ do $u$.

**Dokaz.** Če bi obstajal krajši del od $s$ do $u$, bi ga vstavili namesto starega in dobili krajši sprehod od $s$ do $v$ (**sprehod** sme vozlišča ponavljati, pot ne). Iz sprehoda lahko odstranimo cikle; ker nobeden nima negativne dolžine, se dolžina ne poveča. Dobimo krajšo pot, kar je protislovje. $\square$

Razdalj zato ni treba iskati za vsako pot posebej: gradimo jih iz že znanih.

**3. Dijkstrov algoritem.** Vsako vozlišče nosi začasno razdaljo $D(v)$: na začetku $D(s) = 0$, drugod $\infty$. Ponavljamo:

1. med neobdelanimi vozlišči izberemo $u$ z najmanjšo vrednostjo $D(u)$ in ga **fiksiramo**;
2. za vsakega neobdelanega soseda $v$ poskusimo prek $u$:
$$D(v) \leftarrow \min\{D(v),\ D(u) + w(uv)\}$$

Drugi korak imenujemo **sprostitev povezave** (relaksacija); z linearno sprostitvijo ima skupno le ime. Iz gozda A:

| fiksiramo | $D$ | popravimo |
|---|---|---|
| A | $0$ | B: $7$, C: $3$ |
| C | $3$ | B: $5$, E: $12$ |
| B | $5$ | D: $11$ |
| D | $11$ | F: $19$ |
| E | $12$ | F: $15$ |
| F | $15$ | – |

Razdalje do C, B, D, E, F so $3, 5, 11, 12, 15$. Primerjaj z gensko razliko v istem vrstnem redu: $0{,}012$; $0{,}021$; $0{,}045$; $0{,}050$; $0{,}061$. Vrstni red se ujema, razmerje je povsod približno $0{,}004$ na enoto cene. Uganka iz uvoda je pojasnjena z modelom; da so ovire res vzrok, bi morali biologi preveriti posebej.

*Hiter preizkus:* po kateri poti pridemo do F? (Nazaj po popravkih: F iz E, E iz C, C iz A.)

**Izrek.** Če so vse uteži nenegativne, ima vsako vozlišče ob fiksiranju pravo razdaljo, $D(u) = d(s, u)$.

**Dokaz.** Indukcija po vrstnem redu fiksiranja; za $s$ velja. Naj bodo vsa prej fiksirana vozlišča pravilna in fiksiramo $u$ s končnim $D(u)$. Vzemimo poljubno pot od $s$ do $u$ in na njej prvo nefiksirano vozlišče $y$, pred njim fiksirano $x$. Ob fiksiranju $x$ smo sprostili povezavo $xy$, zato je $D(y) \le d(s, x) + w(xy)$, kar ni več od dolžine poti do $y$. Preostanek poti ni negativen, torej je celotna pot dolga vsaj $D(y)$. Ker smo izbrali $u$ in ne $y$, je $D(y) \ge D(u)$. Nobena pot torej ni krajša od $D(u)$, vrednost $D(u)$ pa je dolžina neke dejanske poti. $\square$

S kopico (prednostno vrsto) algoritem potrebuje $O((n + m)\log n)$ korakov.

**4. Negativne uteži.** Dokaz uporabi nenegativnost v stavku o preostanku poti. Brez nje algoritem lahko odpove. Pri usmerjenih povezavah $s \to a$ z utežjo $2$, $s \to b$ s $3$ in $b \to a$ z $-2$ Dijkstra fiksira $a$ z vrednostjo $2$, prava razdalja pa je $3 - 2 = 1$. (V neusmerjenem grafu je že ena negativna povezava negativni cikel: gremo po njej tja in nazaj.)

**Bellman–Fordov algoritem** zato ne fiksira ničesar: v vsakem krogu sprosti *vse* povezave. Po $n - 1$ krogih so razdalje prave, če iz $s$ ni dosegljiv noben cikel z negativno dolžino, saj ima najkrajša pot največ $n - 1$ povezav. Če se v $n$-tem krogu še kaj zmanjša, tak cikel obstaja. Cena je $O(nm)$.

:::premisli
Kaj bi pomenila »najkrajša pot«, če bi lahko prišel do cikla z negativno dolžino in z njega nadaljeval do cilja?
---
Z vsakim obhodom cikla bi bil sprehod krajši, zato najkrajšega sprehoda ni: razdalja bi bila $-\infty$. Pri menjavi valut bi tak cikel pomenil, da z vsakim krogom zaslužiš. Prav to izkoristi Naloga 3 v razdelku »Za izpit«.
:::

**5. Najcenejše vpeto drevo.** Zdaj ne potujemo, ampak gradimo. Zavod za varstvo narave bi rad uredil prehode za živali tako, da bodo vsi gozdovi povezani, skupna cena pa najmanjša.

**Definicija.** **Vpeto drevo** povezanega grafa $G$ je drevo, ki vsebuje vsa vozlišča in uporablja le povezave iz $G$; ima $n - 1$ povezav. **Najcenejše vpeto drevo** (MST) ima med vsemi najmanjšo vsoto uteži.

Zakaj drevo? Če so uteži pozitivne in bi izbrane povezave vsebovale cikel, bi eno povezavo cikla lahko izpustili. Vozlišča bi ostala povezana, cena pa bi padla.

**Prerez** $(S, V \setminus S)$ je razdelitev vozlišč na dva neprazna dela. Povezava ga **prečka**, če ima po eno krajišče v vsakem delu.

**Izrek (prerezna lastnost).** Naj bo $A$ množica povezav, ki je vsebovana v nekem najcenejšem vpetem drevesu, in $(S, V \setminus S)$ prerez, ki ga nobena povezava iz $A$ ne prečka. Naj bo $e$ najlažja povezava, ki prečka ta prerez. Potem je tudi $A \cup \{e\}$ vsebovana v nekem najcenejšem vpetem drevesu.

**Dokaz.** Naj bo $T$ najcenejše vpeto drevo, ki vsebuje $A$. Če vsebuje $e = uv$, smo končali. Sicer pot od $u$ do $v$ v $T$ nekje prečka prerez, denimo s povezavo $f$. Ta ni v $A$ in velja $w(e) \le w(f)$. Če iz $T$ odstranimo $f$, razpade na dva dela, $u$ in $v$ pa sta v različnih. Povezava $e$ ju spet združi, zato je $T' = T - f + e$ vpeto drevo. Njegova cena je $w(T) - w(f) + w(e) \le w(T)$, torej je najcenejše in vsebuje $A \cup \{e\}$. $\square$

Iz izreka dobimo dva požrešna algoritma:

- **Kruskal:** povezave uredi po uteži; vsako dodaj, če z že izbranimi ne sklene cikla. Največ dela je z urejanjem, $O(m \log m)$.
- **Prim:** začni v enem vozlišču; vsakič dodaj najlažjo povezavo, ki vodi iz zgrajenega dela ven.

Pri Primu je prerez kar zgrajeni del. Pri Kruskalu je $S$ kos, v katerem leži eno krajišče dodane povezave: lažje povezave iz tega kosa ven bi algoritem že dodal.

Na gozdovih Kruskal vzame BC ($2$), DE ($2$), AC ($3$), EF ($3$) in BD ($6$). Skupaj
$$2 + 2 + 3 + 3 + 6 = 16$$
Izbranih je pet povezav, zato je drevo končano. Naslednja po vrsti, AB ($7$), bi že sklenila cikel.

:::premisli
V najcenejšem vpetem drevesu šestih gozdov gre pot od A do F prek C, B, D in E, prehodi po vrsti stanejo $3$, $2$, $6$, $2$ in $3$. V celem grafu obstaja cenejša pot A–C–E–F. Koliko stane pot po drevesu in zakaj drevo ne vsebuje najcenejše poti?
---
Stane $3 + 2 + 6 + 2 + 3 = 16$, najkrajša pot pa $15$. Drevo zmanjšuje skupno ceno vseh povezav, ne razdalje med izbranima vozliščema. Povezava CE ($9$) skrajša pot do E, a je za drevo predraga.
:::

**6. Pretok.** Tretje vprašanje: koliko lahko po omrežju spravimo hkrati?

**Definicija.** **Pretočno omrežje** je usmerjen graf z izvorom $s$, ponorom $t$ in **kapacitetami** $c(e) \ge 0$. **Pretok** $f$ je funkcija na povezavah, za katero velja:
(i) $0 \le f(e) \le c(e)$ za vsako povezavo;
(ii) v vsakem vozlišču razen $s$ in $t$ je vsota pritokov enaka vsoti odtokov.
**Velikost pretoka** $|f|$ je odtok iz $s$, zmanjšan za pritok v $s$.

Omejitev v vozlišču (na primer zmogljivost skladišča) prevedemo na povezavo: vozlišče razcepimo na vhod in izhod in ju povežemo s povezavo te kapacitete. Več izvorov priključimo na en skupni izvor, več ponorov na en skupni ponor.

:::risba skica
opis: Usmerjeno omrežje s štirimi vozlišči. Povezave in kapacitete: s v a 3, s v b 2, a v b 3, a v t 2, b v t 3.
območje: -0,8; -0,9 .. 6,8; 4,9
enota: 40
puščica: 0,23; 2,16 -> 2,77; 3,84
napis: 1,3; 3,3 | 3 | sredina
puščica: 0,23; 1,84 -> 2,77; 0,16
napis: 1,3; 0,7 | 2 | sredina
puščica: 3; 3,72 -> 3; 0,28
napis: 3,36; 2 | 3 | sredina
puščica: 3,23; 3,84 -> 5,77; 2,16
napis: 4,7; 3,3 | 2 | sredina
puščica: 3,23; 0,16 -> 5,77; 1,84
napis: 4,7; 0,7 | 3 | sredina
točka: 0; 2 | s | levo
točka: 3; 4 | a | nad
točka: 3; 0 | b | pod
točka: 6; 2 | t | desno
podnapis: Pretočno omrežje; števila so kapacitete
:::

Začnimo naivno in pošljimo $3$ enote po poti $s \to a \to b \to t$. Povezavi $s \to a$ in $b \to t$ sta zdaj **zasičeni**. Iz $s$ lahko pošljemo še $2$ enoti v $b$, a naprej ne gre. Smo pri največjem pretoku? Nismo: dve enoti iz $a$ bi lahko šli naravnost v $t$ in v $b$ naredili prostor.

Popravljanje opiše **rezidualno omrežje**. Za vsako povezavo $u \to v$ ima:

- povezavo naprej $u \to v$ s kapaciteto $c(uv) - f(uv)$, če je pozitivna;
- povezavo nazaj $v \to u$ s kapaciteto $f(uv)$, če je pozitivna: toliko pretoka lahko prekličemo.

Pot od $s$ do $t$ v rezidualnem omrežju je **povečujoča pot**. Tu je $s \to b \to a \to t$ z najmanjšo kapaciteto $\min\{2, 3, 2\} = 2$. Po njej se pretok $a \to b$ zmanjša s $3$ na $1$, velikost pa zraste na $5$. **Ford–Fulkersonov algoritem** to ponavlja, dokler povečujoča pot obstaja.

*Hiter preizkus:* ali je $5$ največ? (Da: iz $s$ lahko odteče največ $3 + 2 = 5$.)

**7. Najmanjši prerez.** Pravkar smo pretok omejili z ozkim grlom. To velja splošno.

**Definicija.** **Prerez $s$–$t$** je množica vozlišč $S$, ki vsebuje $s$, ne pa $t$. Njegova **kapaciteta** $c(S)$ je vsota kapacitet povezav, ki vodijo iz $S$ ven. Povezav, ki vodijo v $S$, ne štejemo.

**Lema.** Za vsak pretok $f$ in vsak prerez $S$ je $|f| \le c(S)$.

**Dokaz.** Seštejemo ohranitev pretoka po vozliščih iz $S$. Prispevki povezav znotraj $S$ se izničijo, zato je $|f|$ enak pretoku iz $S$, zmanjšanemu za pretok v $S$. Prvi je največ $c(S)$, drugi vsaj $0$. $\square$

**Izrek (največji pretok = najmanjši prerez).** Za pretok $f$ so enakovredne trditve: (1) $f$ je največji; (2) povečujoče poti ni; (3) obstaja prerez $S$ z $|f| = c(S)$.

**Dokaz.** (1)⇒(2): povečujoča pot bi pretok povečala. (2)⇒(3): naj bo $S$ množica vozlišč, dosegljivih iz $s$ v rezidualnem omrežju; $t$ ni v njej. Vsaka povezava iz $S$ ven je zasičena, vsaka v $S$ pa ima pretok $0$, sicer bi bilo dosegljivo še kakšno vozlišče. Zato je $|f| = c(S)$. (3)⇒(1): po lemi noben pretok ne preseže $c(S)$. $\square$

Če so kapacitete cela števila in začnemo s pretokom $0$, vsaka povečujoča pot doda celo število, vsaj $1$. Algoritem se zato konča, največji pretok, ki ga najde, pa ima na povezavah cele vrednosti.

**8. Povezava s celoštevilskim programiranjem.** Največji pretok je linearni program: spremenljivke so $f(e)$, omejitve pa (i) in (ii). Pri celih kapacitetah ima celoštevilsko optimalno rešitev brez vejitve in omejevanja. Tudi najkrajšo pot z nenegativnimi utežmi lahko zapišemo kot pošiljanje ene enote od $s$ do $t$ z najmanjšo ceno. Graf nam torej prihrani drevo podproblemov.

## Rešeni primeri

### Primer 1: tovornjak iz gozda

Tovornjak s hlodovino vozi od sečišča S do žage Ž prek križišč A, B in C. Časi vožnje v minutah so: S–A $20$, S–B $8$, A–B $9$, A–C $7$, B–C $19$, C–Ž $10$, A–Ž $15$. Ceste so dvosmerne, čas je v obe smeri enak. Poišči najhitrejšo pot.

**Podatki:** $5$ vozlišč, $7$ cest z danimi časi, vsi so pozitivni
**Iščemo:** najkrajši čas od S do Ž in pot

:::formula
$$D(v) \leftarrow \min\{D(v),\ D(u) + w(uv)\}$$
vsakič fiksiramo neobdelano vozlišče z najmanjšim $D$
:::

**Rešitev:**

1. Fiksiramo S ($0$): $D(A) = 20$, $D(B) = 8$.
2. Fiksiramo B ($8$): do A prek B je $8 + 9 = 17$, kar je manj od $20$. Do C je $8 + 19 = 27$.
3. Fiksiramo A ($17$): do C je $17 + 7 = 24 < 27$, do Ž je $17 + 15 = 32$.
4. Fiksiramo C ($24$): do Ž bi bilo $24 + 10 = 34$, kar ni bolje od $32$.
5. Fiksiramo Ž ($32$). Pot preberemo nazaj po zadnjih popravkih: Ž iz A, A iz B, B iz S.
6. Odgovor: najhitrejša pot je S–B–A–Ž in traja $32$ minut. Neposredna cesta S–A je počasnejša od ovinka čez B, saj $20 > 17$.

### Primer 2: optični kabli

Univerza povezuje šest stavb z optičnim omrežjem. Cene možnih odsekov v tisoč € so na sliki. (a) Poišči najcenejše omrežje, ki poveže vse stavbe. (b) Odsek B–D mora biti v omrežju, ker bo v isti jarek položen še vodovod. Kolikšna je zdaj najmanjša cena?

:::risba skica
opis: Šest stavb in devet odsekov s cenami v tisoč evrih: AB 6, AC 4, BC 5, BD 9, CD 7, CE 8, DE 3, DF 10, EF 6.
območje: -0,7; -0,9 .. 8,1; 4,8
enota: 35
črta: 0; 4 -> 3; 4
napis: 1,5; 4,36 | 6 | sredina
črta: 0; 4 -> 1,5; 1,6
napis: 0,44; 2,61 | 4 | sredina
črta: 3; 4 -> 1,5; 1,6
napis: 1,94; 2,99 | 5 | sredina
črta: 3; 4 -> 5; 2,4
napis: 4,22; 3,48 | 9 | sredina
črta: 1,5; 1,6 -> 5; 2,4
napis: 3,52; 2,43 | 7 | sredina
črta: 1,5; 1,6 -> 3,8; 0
napis: 2,44; 0,5 | 8 | sredina
črta: 5; 2,4 -> 3,8; 0
napis: 4,08; 1,36 | 3 | sredina
črta: 5; 2,4 -> 7,4; 0,8
napis: 6,4; 1,9 | 10 | sredina
črta: 3,8; 0 -> 7,4; 0,8
napis: 5,68; 0,05 | 6 | sredina
točka: 0; 4 | A | nad
točka: 3; 4 | B | nad
točka: 1,5; 1,6 | C | levo
točka: 5; 2,4 | D | nad desno
točka: 3,8; 0 | E | pod
točka: 7,4; 0,8 | F | desno
podnapis: Možni odseki in cene v tisoč €
:::

**Podatki:** $6$ stavb, $9$ odsekov: DE $3$, AC $4$, BC $5$, AB $6$, EF $6$, CD $7$, CE $8$, BD $9$, DF $10$
**Iščemo:** najcenejše vpeto drevo in najcenejše vpeto drevo, ki vsebuje BD

:::formula
Kruskal: odseke jemljemo po naraščajoči ceni in izpustimo tiste, ki sklenejo cikel; končamo pri $n - 1$ odsekih
:::

**Rešitev:**

1. Vzamemo DE ($3$), AC ($4$) in BC ($5$).
2. AB ($6$) bi sklenil cikel A–B–C, izpustimo ga. EF ($6$) vzamemo.
3. CD ($7$) združi dela $\{A, B, C\}$ in $\{D, E, F\}$. Izbranih je $5 = n - 1$ odsekov, drevo je končano.
4. Cena je $3 + 4 + 5 + 6 + 7 = 25$ tisoč €.
5. (b) BD izberemo vnaprej in Kruskalov postopek nadaljujemo pri $A = \{BD\}$: DE, AC, BC, EF. CD bi zdaj sklenil cikel B–C–D, zato odpade.
6. Cena je $9 + 3 + 4 + 5 + 6 = 27$ tisoč €. Isto dobimo z zamenjavo: drevesu iz (a) dodamo BD in iz nastalega cikla B–C–D odstranimo najdražji drugi odsek CD, torej $25 + 9 - 7 = 27$.
7. Odgovor: (a) $25$ tisoč €; (b) $27$ tisoč €, zahteva torej stane $2$ tisoč €.

### Primer 3: vodovod

Vodarna V oskrbuje mesto M prek razdelilnih postaj A, B, C in D. Največji pretoki cevi v litrih na sekundo so na sliki; črpalke zmorejo vsak pretok do teh mej, izgub ni. (a) Kolikšen je največji pretok v mesto? (b) Dokaži, da večji ni mogoč. (c) Zakupimo lahko povečavo ene same cevi. Katere cevi pridejo v poštev?

:::skica vodovod-prerez/pretok
opis: Interaktivna skica vodovoda. Cevi in kapacitete v litrih na sekundo: V v A 8, V v B 7, B v A 2, A v C 6, A v D 5, B v D 6, C v M 7, D v M 8. Na začetku po ceveh ne teče nič. Učenec izbira postaje na poti od V do M, tudi proti smeri cevi, v kateri že teče voda, in pošilja vodo. Ko poti ni več, se pokaže prerez.
:::

V skici najprej pošlji vodo po poti V–A–D–M, nato išči naprej, dokler gre. Opazuj trenutek, ko poti v smeri cevi zmanjka, pretok pa še ni največji. Šele nato preberi rešitev.

**Podatki:** kapacitete VA $8$, VB $7$, BA $2$, AC $6$, AD $5$, BD $6$, CM $7$, DM $8$ (L/s)
**Iščemo:** največji pretok, najmanjši prerez, cevi, katerih povečava pomaga

:::formula
$$\max_f |f| = \min_S c(S)$$
po povečujoči poti pošljemo najmanjšo rezidualno kapaciteto na njej
:::

**Rešitev:**

1. V–A–D–M: $\min\{8, 5, 8\} = 5$. Skupaj $5$; cev AD je zasičena.
2. V–B–D–M: $\min\{7, 6, 3\} = 3$. Skupaj $8$; cev DM je zasičena.
3. V–A–C–M: $\min\{3, 6, 7\} = 3$. Skupaj $11$; cev VA je zasičena.
4. Še vedno gre tudi V–B–A–C–M, a po njej le $2$. Več doda pot V–B–D–A–C–M: na odseku od D do A gremo *nazaj* po cevi AD, to pomeni, da del vode iz A preusmerimo v C. Rezidualne kapacitete so $4, 3, 5, 3, 4$, najmanjša je $3$. Skupaj $14$.
5. Končni pretoki: VA $8$, VB $6$, BA $0$, AC $6$, AD $2$, BD $6$, CM $6$, DM $8$. Preizkus v A: priteče $8$, odteče $6 + 2$. V D: priteče $2 + 6$, odteče $8$.
6. (b) V rezidualnem omrežju iz V dosežemo B (ostane $1$), od tam A (ostane $2$), od tam D (ostane $3$). Naprej ne gre: AC in DM sta zasičeni. Prerez $S = \{V, A, B, D\}$ ima kapaciteto
$$c(S) = c(AC) + c(DM) = 6 + 8 = 14$$
Po lemi noben pretok ne preseže $14\,\mathrm{L/s}$.
7. (c) Povečava pomaga le, če cev prečka vsak najmanjši prerez. Vsi drugi prerezi imajo kapaciteto vsaj $15$, zato je najmanjši en sam in v poštev prideta cevi AC in DM. Z vsako od njiju dosežemo največ $15$, saj je $c(\{V\}) = 8 + 7 = 15$.
8. Odgovor: (a) $14\,\mathrm{L/s}$; (b) prerez $\{V, A, B, D\}$; (c) AC ali DM, dobiček je največ $1\,\mathrm{L/s}$.

### Primer 4: zdaj ti

V mizarski delavnici so štirje delavci in štirje stroji. Delavec 1 zna delati na žagi, delavec 2 na žagi in brusilki, delavec 3 na brusilki, delavec 4 na brusilki, stroju CNC in v lakirnici. Vsak dela največ na enem stroju, na vsakem stroju je največ eden. Koliko delavcev lahko dela hkrati?

**Podatki:** možni pari: $1$–žaga, $2$–žaga, $2$–brusilka, $3$–brusilka, $4$–brusilka, $4$–CNC, $4$–lakirnica
**Iščemo:** največje prirejanje delavcev strojem

:::formula
izvor $s$ povežemo z vsakim delavcem, vsak stroj s ponorom $t$, pare usmerimo od delavca k stroju; vse kapacitete so $1$
:::

**Rešitev:**

1. Celoštevilski pretok velikosti $k$ ustreza prirejanju $k$ delavcev: skozi vsakega delavca in vsak stroj teče največ $1$ enota.
2. Pošljemo $1$ → žaga, $2$ → brusilka, $4$ → CNC. Pretok je $3$.
3. Delavec $3$ zna le na brusilko, ki je zasedena. V rezidualnem omrežju gremo $s \to 3 \to$ brusilka $\to 2 \to$ žaga $\to 1$ in se ustavimo.
4. Dokončaj sam: zapiši množico $S$ dosegljivih vozlišč in kapaciteto prereza.

:::premisli
Delavec 1 zna delati na žagi, 2 na žagi in brusilki, 3 na brusilki, 4 na brusilki, stroju CNC in v lakirnici. Kateri prerez v omrežju delavcev in strojev dokaže, da štirje ne morejo delati hkrati, in kaj pove o delavnici?
---
$S = \{s, 1, 2, 3, \text{žaga}, \text{brusilka}\}$. Iz $S$ vodijo ven povezave $s \to 4$, žaga $\to t$ in brusilka $\to t$, zato je kapaciteta $3$ in pretok $3$ je največji. Vsebinsko: delavci $1$, $2$ in $3$ znajo skupaj le na dva stroja, zato eden od njih ostane brez dela. Pomaga usposobitev enega od njih za CNC ali lakirnico.
:::

## Pogoste napake

- **Dijkstra pri negativnih utežeh.** »Vsem utežem prištejem dovolj veliko konstanto in uporabim Dijkstro.« To spremeni nalogo: pot s tremi povezavami dobi trikratni pribitek, pot z eno povezavo enkratnega. Uporabi Bellman–Fordov algoritem.
- **Drevo zamenjam z najkrajšimi potmi.** Najcenejše vpeto drevo ima najmanjšo skupno ceno, poti v njem pa niso nujno najkrajše. Pri gozdovih je pot A–F v drevesu dolga $16$, najkrajša $15$.
- **»Povečujoče poti naprej ni, torej je pretok največji.«** Pozabljene so povezave nazaj. Pretok $3$ v majhnem omrežju se je zdel končan, rezidualna pot čez $b \to a$ pa ga je dvignila na $5$.
- **V kapaciteto prereza štejem povezave v obe smeri.** Šteješ le tiste iz $S$ ven. V Primeru 3 cev BA leži znotraj $S$ in ne šteje, pri $S = \{V, A\}$ pa vodi v $S$ in prav tako ne šteje.
- **Vsaka zasičena cev je ozko grlo.** V Primeru 3 sta zasičeni tudi VA in BD, a njuna povečava ne pomaga, ker ne prečkata najmanjšega prereza.

## Povzetek

- **Dijkstra** fiksira vozlišče z najmanjšo začasno razdaljo in sprosti njegove povezave; pogoj so nenegativne uteži:

$$D(v) \leftarrow \min\{D(v),\ D(u) + w(uv)\}$$

- **Bellman–Ford** dopušča negativne uteži; zmanjšanje v $n$-tem krogu razkrije dosegljiv negativni cikel.
- **Najcenejše vpeto drevo** poveže vsa vozlišča z $n - 1$ povezavami in najmanjšo skupno utežjo.
- **Kruskal** jemlje povezave po uteži brez ciklov, **Prim** širi eno drevo; oba utemelji prerezna lastnost.
- **Ford–Fulkerson** povečuje pretok po poteh v rezidualnem omrežju, tudi nazaj.
- **Največji pretok je enak najmanjšemu prerezu:**

$$\max_f |f| = \min_S c(S)$$

- Pri celih kapacitetah obstaja največji pretok s celimi vrednostmi.

## Za izpit

Znati moraš povedati:

- definicije razdalje, najcenejšega vpetega drevesa, pretoka, prereza in rezidualnega omrežja;
- Dijkstrov algoritem s pogojem in dokazom pravilnosti ter primer, ko pri negativni uteži odpove;
- prerezno lastnost z dokazom in razlago, zakaj iz nje sledita Kruskal in Prim;
- lemo $|f| \le c(S)$ in izrek o največjem pretoku in najmanjšem prerezu z dokazom;
- zakaj ima pretok s celimi kapacitetami celoštevilsko optimalno rešitev.

### Naloga 1

Iz gozdov $G_1$ in $G_2$ vozijo sekance prek skladišč $S_1$ in $S_2$ v toplarni $T_1$ in $T_2$. Tedensko je v $G_1$ na voljo $60\,\mathrm{t}$, v $G_2$ $50\,\mathrm{t}$; vsaka toplarna porabi največ $50\,\mathrm{t}$. Zmogljivosti prevozov v tonah na teden:

| iz | v $S_1$ | v $S_2$ |
|---|---|---|
| $G_1$ | $40$ | $30$ |
| $G_2$ | $20$ | $40$ |

| iz | v $T_1$ | v $T_2$ |
|---|---|---|
| $S_1$ | $30$ | $25$ |
| $S_2$ | $20$ | $35$ |

Skladišče $S_1$ lahko na teden pretovori $45\,\mathrm{t}$, $S_2$ pa $50\,\mathrm{t}$. (a) Zapiši nalogo kot problem največjega pretoka. (b) Poišči največjo tedensko dobavo in dokaži, da je največja. (c) $S_1$ razširijo na $55\,\mathrm{t}$. Za koliko se dobava poveča in zakaj ne za $10\,\mathrm{t}$?

**Rešitev:**

1. (a) Dodamo izvor $s$ s povezavama v $G_1$ ($60$) in $G_2$ ($50$) ter ponor $t$ s povezavama iz $T_1$ in $T_2$ (po $50$). Omejitev vozlišča prevedemo na povezavo: $S_1$ razcepimo na vhod $S_1'$ in izhod $S_1''$ s povezavo kapacitete $45$, enako $S_2$ s kapaciteto $50$.
2. (b) Dopusten pretok: $G_1S_1 = 40$, $G_1S_2 = 20$, $G_2S_1 = 5$, $G_2S_2 = 30$; $S_1T_1 = 30$, $S_1T_2 = 15$, $S_2T_1 = 20$, $S_2T_2 = 30$.
3. Preizkus: skozi $S_1$ gre $40 + 5 = 30 + 15 = 45$, skozi $S_2$ gre $20 + 30 = 20 + 30 = 50$. Toplarni dobita $30 + 20 = 50$ in $15 + 30 = 45$, gozdova dasta $60$ in $35$. Vse meje so spoštovane, velikost je $95$.
4. Prerez $S = \{s, G_1, G_2, S_1', S_2'\}$: iz njega vodita le povezavi skozi skladišči, $c(S) = 45 + 50 = 95$. Po lemi je $95\,\mathrm{t}$ največ.
5. (c) Pri novi zmogljivosti ima ta prerez kapaciteto $105$, prerez pred ponorom pa le $50 + 50 = 100$. Dobava zato ne preseže $100$.
6. Vrednost $100$ dosežemo z $G_1S_1 = 40$, $G_1S_2 = 20$, $G_2S_1 = 10$, $G_2S_2 = 30$ in $S_1T_1 = 30$, $S_1T_2 = 20$, $S_2T_1 = 20$, $S_2T_2 = 30$.
7. Odgovor: dobava zraste za $5\,\mathrm{t}$ na teden. Ozko grlo se s skladišč premakne na porabo toplarn; že razširitev na $50\,\mathrm{t}$ bi dala isto.

### Naloga 2

Natančno navedi in dokaži prerezno lastnost najcenejšega vpetega drevesa. Nato za povezan graf z realnimi utežmi utemelji, ali drži:
(a) Če vsem utežem prištejemo isto konstanto, ostane najcenejše vpeto drevo najcenejše.
(b) Če vsem utežem prištejemo isto pozitivno konstanto, ostane najkrajša pot najkrajša.
(c) Povezava z najmanjšo utežjo v grafu je v nekem najcenejšem vpetem drevesu.

**Rešitev:**

1. Izrek: če je $A$ vsebovana v nekem najcenejšem vpetem drevesu, prereza $(S, V \setminus S)$ ne prečka nobena povezava iz $A$ in je $e$ najlažja povezava čez prerez, je $A \cup \{e\}$ vsebovana v nekem najcenejšem vpetem drevesu.
2. Dokaz: naj $T \supseteq A$ ne vsebuje $e = uv$. Pot med $u$ in $v$ v $T$ prečka prerez s povezavo $f \notin A$, $w(f) \ge w(e)$. Drevo $T - f + e$ je vpeto, vsebuje $A \cup \{e\}$ in ni dražje od $T$.
3. (a) Drži. Vsako vpeto drevo ima $n - 1$ povezav, zato se vse cene spremenijo za isto vrednost $(n - 1)k$, vrstni red cen pa ostane.
4. (b) Ne drži. Naj med $s$ in $t$ vodita pot s tremi povezavami z utežjo $1$ in neposredna povezava z utežjo $4$. Najkrajša je prva, $3 < 4$. Ko povsod prištejemo $1$, je prva dolga $6$, druga $5$.
5. (c) Drži. Naj bo $e = uv$ najlažja povezava. Vzamemo $A = \emptyset$ in $S = \{u\}$. Prerez prečka $e$, ki je najlažja med vsemi, torej tudi med tistimi čez prerez. Po izreku je v nekem najcenejšem vpetem drevesu.

### Naloga 3

Borzni posrednik vidi tečaje (za $1$ enoto prve valute dobiš toliko druge): EUR → USD $1{,}10$; USD → CHF $0{,}90$; CHF → EUR $1{,}03$; EUR → CHF $0{,}97$. (a) Pokaži, kako vprašanje, ali se da z zaporedjem menjav brez tveganja zaslužiti, prevedeš na iskanje cikla z negativno dolžino. (b) Z Bellman–Fordovim algoritmom ugotovi, ali tak cikel obstaja. (c) Pri vsaki menjavi se plača provizija v deležu $p$ zneska. Pri katerem $p$ zaslužek izgine?

**Rešitev:**

1. (a) Cikel menjav s tečaji $r_1, \ldots, r_k$ prinese dobiček natanko tedaj, ko je $r_1r_2 \cdots r_k > 1$. Z logaritmom dobimo $\sum \ln r_i > 0$. Utež povezave naj bo $w = -\ln r$; dobičkonosen cikel je potem cikel z negativno vsoto.
2. (b) Uteži: EUR → USD $-0{,}0953$; USD → CHF $0{,}1054$; CHF → EUR $-0{,}0296$; EUR → CHF $0{,}0305$.
3. Začnemo v EUR z $D = 0$ in povezave sproščamo v vrstnem redu iz naloge. Prvi krog: $D(\text{USD}) = -0{,}0953$, nato
$$D(\text{CHF}) = -0{,}0953 + 0{,}1054 = 0{,}0101$$
$$D(\text{EUR}) = 0{,}0101 - 0{,}0296 = -0{,}0195$$
Neposredna menjava EUR → CHF da $-0{,}0195 + 0{,}0305 = 0{,}0110$, kar ni bolje.
4. Razdalja do začetka je negativna: sprehod iz EUR nazaj v EUR ima negativno dolžino. Vrednosti se zato zmanjšujejo v vsakem krogu, tudi v tretjem ($n = 3$), kar potrdi negativni cikel.
5. Cikel je EUR → USD → CHF → EUR z zmnožkom $1{,}10 \cdot 0{,}90 \cdot 1{,}03 = 1{,}0197$. Vsak krog prinese $1{,}97\,\%$.
6. (c) Po treh provizijah je faktor $1{,}0197(1 - p)^3$. Meja je pri $(1 - p)^3 = \frac{1}{1{,}0197}$, torej $p \approx 0{,}0065$.
7. Odgovor: priložnost obstaja, a že provizija okoli $0{,}65\,\%$ na menjavo jo izniči.

## Drugače: Na sliki

Isti gozdovi, dve drevesi. Prvo je najcenejše vpeto drevo: skupna cena $16$.

:::risba skica
opis: Graf gozdov, debelo so narisane povezave najcenejšega vpetega drevesa: AC, BC, BD, DE in EF, skupaj 16. Druge so črtkane.
območje: -0,7; -0,9 .. 8,7; 5
enota: 31
črta: 0; 2 -> 2; 4,2 | siva črtkano
napis: 0,73; 3,34 | 7 | sredina
črta: 0; 2 -> 3,5; 0 | debelo
napis: 1,57; 0,69 | 3 | sredina
črta: 2; 4,2 -> 3,5; 0 | debelo
napis: 3,09; 2,22 | 2 | sredina
črta: 2; 4,2 -> 6; 4 | debelo
napis: 4,02; 4,46 | 6 | sredina
črta: 3,5; 0 -> 5,8; 0,6 | siva črtkano
napis: 4,74; -0,05 | 9 | sredina
črta: 6; 4 -> 5,8; 0,6 | debelo
napis: 5,54; 2,32 | 2 | sredina
črta: 6; 4 -> 8; 2 | siva črtkano
napis: 7,25; 3,25 | 8 | sredina
črta: 5,8; 0,6 -> 8; 2 | debelo
napis: 7,09; 1 | 3 | sredina
točka: 0; 2 | A | levo
točka: 2; 4,2 | B | nad
točka: 3,5; 0 | C | pod
točka: 6; 4 | D | nad
točka: 5,8; 0,6 | E | pod
točka: 8; 2 | F | desno
podnapis: Najcenejše vpeto drevo (polne črte)
:::

Drugo sestavljajo najkrajše poti iz A, kot jih je našel Dijkstra. Skupna cena je $3 + 2 + 6 + 9 + 3 = 23$, zato pa je vsak gozd do A povezan najceneje.

:::risba skica
opis: Graf gozdov, debelo so narisane najkrajše poti iz A: povezave AC, BC, BD, CE in EF, skupaj 23. Druge so črtkane.
območje: -0,7; -0,9 .. 8,7; 5
enota: 31
črta: 0; 2 -> 2; 4,2 | siva črtkano
napis: 0,73; 3,34 | 7 | sredina
črta: 0; 2 -> 3,5; 0 | debelo
napis: 1,57; 0,69 | 3 | sredina
črta: 2; 4,2 -> 3,5; 0 | debelo
napis: 3,09; 2,22 | 2 | sredina
črta: 2; 4,2 -> 6; 4 | debelo
napis: 4,02; 4,46 | 6 | sredina
črta: 3,5; 0 -> 5,8; 0,6 | debelo
napis: 4,74; -0,05 | 9 | sredina
črta: 6; 4 -> 5,8; 0,6 | siva črtkano
napis: 5,54; 2,32 | 2 | sredina
črta: 6; 4 -> 8; 2 | siva črtkano
napis: 7,25; 3,25 | 8 | sredina
črta: 5,8; 0,6 -> 8; 2 | debelo
napis: 7,09; 1 | 3 | sredina
točka: 0; 2 | A | levo
točka: 2; 4,2 | B | nad
točka: 3,5; 0 | C | pod
točka: 6; 4 | D | nad
točka: 5,8; 0,6 | E | pod
točka: 8; 2 | F | desno
podnapis: Drevo najkrajših poti iz A (polne črte)
:::

Razlikujeta se v eni povezavi: DE ali CE. Graditelj izbere prvo sliko, hrošč, ki gre iz A v F, drugo.

Pretok si predstavljaj kot vodo v ceveh. Čez pokrajino potegni črto, ki loči izvir od mesta. Vsa voda mora čez njo, zato je ne more teči več, kot dovolijo cevi, ki črto prečkajo. Izrek pravi, da se pri najožji taki črti voda in meja natanko ujameta.

## Drugače: Uporaba v stroki

- **Varstvo narave.** Ekologi iz karte rabe tal izračunajo najcenejše poti med zaplatami habitata in tam predlagajo ekodukte (zelene mostove za živali čez cesto). Najmanjši prerez pokaže najmanjši nabor prehodov, katerih izguba bi zaplati ločila.
- **Gozdarstvo.** Kje potegniti gozdne ceste, da bodo sečišča povezana z malo gradnje, je sorodno vpetemu drevesu. Če smemo dodajati nova križišča, dobimo težji Steinerjev problem.
- **Vodarstvo.** S prerezi ocenimo, koliko vode omrežje prenese ob izpadu cevi. Podrobni izračun upošteva še tlake in upor cevi, zato je pretočni model le zgornja ocena.
- **Računalništvo.** Usmerjevalni protokol OSPF v vsakem usmerjevalniku požene Dijkstrov algoritem, starejši RIP pa temelji na Bellman–Fordovi zamisli.
- **Finance.** Iskanje arbitraže (zaslužka brez tveganja) med valutami je iskanje negativnega cikla iz Naloge 3.

## Drugače: Bolj natančno

**Kdaj Ford–Fulkerson odpove.** Pri iracionalnih kapacitetah se z nespretno izbiro poti lahko nikoli ne konča. Tudi pri celih je lahko počasen: če je v majhnem omrežju srednja povezava široka $1$, ostale pa $1000$, lahko poti izmenično tečejo naprej in nazaj čez sredino in vsaka doda le $1$, skupaj $2000$ korakov. **Edmonds–Karpov algoritem** vsakič izbere povečujočo pot z najmanj povezavami. Potem zadošča $O(nm)$ povečav, skupaj $O(nm^2)$, ne glede na kapacitete.

**Dualnost.** Izrek o pretoku in prerezu je krepka dualnost linearnega programiranja. Dual največjega pretoka vsakemu vozlišču priredi število $\pi_v$ z $\pi_s = 1$ in $\pi_t = 0$, vsaki povezavi pa ceno $y_{uv} \ge \pi_u - \pi_v$, $y_{uv} \ge 0$. Minimiziramo
$$\sum_{uv} c(uv)\,y_{uv}$$
Matrika omejitev je popolnoma unimodularna, zato obstaja optimum z vrednostmi $0$ in $1$: vozlišča z $\pi_v = 1$ tvorijo najmanjši prerez.

**Enoličnost drevesa.** Če so vse uteži različne, je najcenejše vpeto drevo eno samo. Naj bosta $T_1 \ne T_2$ najcenejši in $e$ najlažja povezava, ki je le v enem, denimo v $T_1$. Dodamo jo v $T_2$; na nastalem ciklu je povezava $f$, ki je ni v $T_1$. Zato je $w(f) > w(e)$ in zamenjava $T_2$ poceni, kar je protislovje.

**Kje je meja lahkih nalog.** Najkrajša pot, vpeto drevo in pretok imajo hitre algoritme. Trgovski potnik (najkrajši obhod skozi vsa vozlišča), najdaljša pot in Steinerjevo drevo so NP-težki; tam se vrnemo k vejitvi in omejevanju.

## Preveri se

? Na sliki je pretočno omrežje s kapacitetami ob povezavah. Kolikšen je največji pretok od $s$ do $t$?
:::risba skica
opis: Usmerjeno omrežje s štirimi vozlišči. Povezave in kapacitete: s v a 7, s v b 3, a v b 2, a v t 4, b v t 8.
območje: -0,8; -0,9 .. 6,8; 4,9
enota: 40
puščica: 0,23; 2,16 -> 2,77; 3,84
napis: 1,3; 3,3 | 7 | sredina
puščica: 0,23; 1,84 -> 2,77; 0,16
napis: 1,3; 0,7 | 3 | sredina
puščica: 3; 3,72 -> 3; 0,28
napis: 3,36; 2 | 2 | sredina
puščica: 3,23; 3,84 -> 5,77; 2,16
napis: 4,7; 3,3 | 4 | sredina
puščica: 3,23; 0,16 -> 5,77; 1,84
napis: 4,7; 0,7 | 8 | sredina
točka: 0; 2 | s | levo
točka: 3; 4 | a | nad
točka: 3; 0 | b | pod
točka: 6; 2 | t | desno
podnapis: Števila so kapacitete
:::
= 9
~ 10 | To je kapaciteta povezav iz s. Povezava s → a lahko prinese 7 enot, naprej iz a pa gre le 2 + 4 = 6.
~ 12 | To je kapaciteta povezav v t; do b lahko pride največ 3 + 2 = 5 enot.
~ 7 | Upošteval si le povezavi s → a → t in s → b → t; po a → b gresta še 2 enoti.
> Prerez $\{s, a\}$ ima kapaciteto $3 + 2 + 4 = 9$. Dosežemo jo s pretoki $6$ in $3$ iz $s$, $2$ po $a \to b$, $4$ in $5$ v $t$.

? Omrežje senzorjev v gozdu ima $m = 30\,000$ možnih povezav. Kruskalov algoritem jih najprej uredi, za kar potrebuje približno $m \log_2 m$ primerjav. Oceni to število v tisočih.
= 446 | 6
~ 134 | Uporabil si desetiški logaritem namesto dvojiškega.
~ 309 | Uporabil si naravni logaritem namesto dvojiškega.
~ 900 000 | To je $m^2$ v tisočih; urejanje z zlivanjem ne primerja vsakega para.
> $\log_2 30\,000 \approx 14{,}87$, zato je primerjav približno $30\,000 \cdot 14{,}87 \approx 446\,000$.

? Zakaj Dijkstrov algoritem pri negativnih utežeh lahko vrne napačno razdaljo?
- Ker z negativnimi števili ne moremo iskati minimuma.
~ Minimum obstaja tudi med negativnimi števili; težava je v sklepu, da je fiksirana razdalja dokončna.
+ Ker vozlišče fiksira, čeprav bi do njega po še neobdelani, zdaj daljši poti pozneje prišli ceneje.
- Ker ima graf z negativno utežjo vedno negativni cikel.
~ Ni res: v usmerjenem grafu z utežmi 2, 3 in −2 iz razlage cikla sploh ni, Dijkstra pa odpove.
- Ker obdela le povezave najcenejšega vpetega drevesa.
~ Dijkstra sprosti vse povezave fiksiranih vozlišč; z vpetim drevesom ni povezan.
> Pri nenegativnih utežeh se pot z nadaljevanjem ne skrajša. Negativna utež to podre.

? Graf je trikotnik s povezavami, ki imajo uteži $5$, $8$ in $w$. Katero je največje celo število $w$, pri katerem je povezava z utežjo $w$ zagotovo v vsakem najcenejšem vpetem drevesu?
= 7
~ 8 | Pri $w = 8$ sta dve enako dragi drevesi in ena od njiju te povezave ne vsebuje.
~ 4 | Ni treba, da je povezava najlažja: drevo trikotnika ima dve povezavi, izpade le najtežja.
~ 12 | Primerjal si z vsoto drugih dveh; to je pogoj za najkrajšo pot, ne za drevo.
> Iz cikla izpade najtežja povezava. Povezava z utežjo $w$ je zagotovo v drevesu, če je strogo lažja od $8$.

? V enem gozdnem območju se pojavi škodljivec, ki se širi po cestah s prevozom lesa. Karantena zapre čim manj cest, da od žarišča do nacionalnega parka ne vodi nobena pot. Kateri problem rešujemo?
- Najkrajšo pot od žarišča do parka.
~ Zaprtje najkrajše poti ne zadošča, če obstajajo druge.
- Najcenejše vpeto drevo cestnega omrežja.
~ Drevo poišče poceni povezanost vseh krajev; tu želimo povezanost prekiniti.
+ Najmanjši prerez med žariščem in parkom, kjer ima vsaka cesta kapaciteto $1$.
- Največji pretok s kapacitetami, enakimi dolžinam cest.
~ Prerez bi tedaj meril skupno dolžino zaprtih cest, ne njihovega števila.
> Kapaciteta prereza je pri enotskih kapacitetah število zaprtih cest. Dvosmerno cesto zapišemo z dvema nasprotnima povezavama, od katerih v prerezu šteje ena.

:::simboli
G | graf | G = (V, E) | | v Nalogi 1 $G_1$, $G_2$ gozdova
V | množica vozlišč | | | v Primeru 3 tudi oznaka vodarne
E | množica povezav | | |
n | število vozlišč | | |
m | število povezav | | |
w | utež povezave | | | cena, dolžina ali čas
d | razdalja $d(s, v)$ | | | dolžina najkrajše poti
D | začasna razdalja vozlišča | | | v grafih tudi ime vozlišča
s, t | izvor in ponor | | |
u, v | vozlišči | | |
S | množica vozlišč na strani izvora | | | določa prerez
T | vpeto drevo | | |
c | kapaciteta povezave ali prereza | | | v Primeru 3 v L/s
f | pretok | | | $|f|$ je njegova velikost
e | povezava | | |
A | množica že izbranih povezav | | | v primerih tudi ime vozlišča
C, M | postaja C in mesto M | | | Primer 3
y_{uv} | dualna spremenljivka povezave | | | v optimumu $1$ na najmanjšem prerezu
\pi_v | dualna spremenljivka vozlišča | | | $1$ na strani izvora, $0$ na strani ponora
p | provizija pri menjavi | | – | delež zneska
r | menjalni tečaj | | – |
:::

<<RACUN
enako: 3+9 | 12
enako: 3+2+6 | 11
enako: 3+9+3 | 15
enako: 3+2+6+2+3 | 16
enako: 3+2+6+9+3 | 23
vrednost: 0.012/3 | 0.004
vrednost: 0.061/15 | 0.0041
enako: 8+9 | 17
enako: 17+7 | 24
enako: 17+15 | 32
enako: 24+10 | 34
enako: 3+4+5+6+7 | 25
enako: 9+3+4+5+6 | 27
enako: 5+3+3+3 | 14
enako: 6+8 | 14
enako: 30+15+20+30 | 95
enako: 30+20+20+30 | 100
vrednost: -ln(1.10) | -0.0953
vrednost: -ln(0.90) | 0.1054
vrednost: -ln(1.03) | -0.0296
vrednost: -ln(0.97) | 0.0305
vrednost: 1.10*0.90*1.03 | 1.0197
vrednost: -ln(1.0197) | -0.0195
vrednost: 1-(1/1.0197)^(1/3) | 0.0065
enako: 3+2+4 | 9
vrednost: 30000*ln(30000)/ln(2)/1000 | 446.18
>>
