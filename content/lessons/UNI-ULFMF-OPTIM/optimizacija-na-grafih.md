---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Gozdarka načrtuje odvoz lesa: od sečišča do tovarne vodi več cest, vsaka ima svojo ceno prevoza. Skrbnik omrežja usmerja podatke: med strežnikoma je več povezav, vsaka ima zakasnitev. Na papirju narišeta isto: pike, puščice med njimi in ob vsaki puščici število.

Možnih poti je lahko ogromno. Pri $20$ zaporednih razcepih z dvema možnostma jih je $2^{20}$, več kot milijon. Dobri algoritmi najdejo najboljšo brez naštevanja in zraven **dokažejo**, da boljše ni.

Tri vprašanja bomo rešili: kako najceneje od točke do točke (**najkrajša pot**), kako najceneje povezati vse točke (**najcenejše vpeto drevo**) in koliko največ gre skozi omrežje (**največji pretok**).

## Razlaga

### Primer: najcenejši odvoz lesa

Les s sečišča S vozimo v tovarno T prek križišč A, B in C. Ceste so enosmerne, število ob puščici je cena prevoza v evrih na kubični meter.

:::risba skica
opis: Usmerjen graf s petimi vozlišči. Povezave in cene: S do A 4, S do B 1, B do A 2, A do C 1, B do C 5, A do T 6, C do T 3.
območje: -0,5; -0,6 .. 6,5; 3,6
enota: 42
puščica: 0,2; 1,65 -> 1,8; 2,85 | | nad | modra
puščica: 0,2; 1,35 -> 1,8; 0,15 | | pod | modra
puščica: 2; 0,25 -> 2; 2,75 | | levo | modra
puščica: 2,15; 2,8 -> 3,85; 0,2 | | nad | modra
puščica: 2,25; 0 -> 3,75; 0 | | pod | modra
puščica: 2,2; 2,95 -> 5,8; 1,6 | | nad | modra
puščica: 4,2; 0,1 -> 5,8; 1,35 | | pod | modra
točka: 0; 1,5 | S | levo
točka: 2; 3 | A | nad
točka: 2; 0 | B | pod
točka: 4; 0 | C | pod
točka: 6; 1,5 | T | desno
napis: 0,8; 2,5 | 4 | sredina
napis: 0,8; 0,5 | 1 | sredina
napis: 1,75; 1,5 | 2 | sredina
napis: 3,3; 1,6 | 1 | sredina
napis: 3; -0,3 | 5 | sredina
napis: 4,1; 2,6 | 6 | sredina
napis: 5,2; 0,5 | 3 | sredina
podnapis: Ceste in cene prevoza po njih
:::

Pot z najmanj odseki, S–A–T, stane $4 + 6 = 10$. Je najcenejša? Vsakemu kraju pripišimo najnižjo doslej znano ceno $D$. Nato ponavljamo: med še odprtimi vozlišči **zapremo** tisto z najmanjšim $D$ in preverimo, ali prek njega ceneje pridemo do sosedov.

| Zapremo | $D$ za A, B | $D$ za C, T |
|---|---|---|
| S ($0$) | $4, 1$ | $\infty, \infty$ |
| B ($1$) | $3, 1$ | $6, \infty$ |
| A ($3$) | $3, 1$ | $4, 9$ |
| C ($4$) | $3, 1$ | $4, 7$ |
| T ($7$) | $3, 1$ | $4, 7$ |

Ko na primer zapremo B, se A poceni s $4$ na $1 + 2 = 3$. Najcenejša pot je S–B–A–C–T s ceno $7$ evrov na kubični meter, čeprav ima največ odsekov.

### Posplošimo: Dijkstrov algoritem

**Definicija.** *Usmerjen graf* $G = (V, E)$ sestavljajo končna množica vozlišč $V$ in množica povezav $E$, urejenih parov $uv$ različnih vozlišč. Pri *neusmerjenem* grafu vrstni red v paru ni pomemben. *Utež* $w(uv)$ je realno število ob povezavi. *Pot* je zaporedje različnih vozlišč, v katerem sta sosednji povezani; njena dolžina je vsota uteži. *Razdalja* $d(s, v)$ je dolžina najkrajše poti od $s$ do $v$, ali $\infty$, če poti ni.

**Dijkstrov algoritem.** Začni z $D(s) = 0$ in $D(v) = \infty$ za druga vozlišča. Dokler obstaja odprto vozlišče s končnim $D$: zapri vozlišče $u$ z najmanjšim $D(u)$ in za vsako povezavo $uv$ do odprtega $v$ postavi

$$D(v) = \min\{D(v),\ D(u) + w(uv)\}.$$

Zapomni si predhodnika, prek katerega je $D(v)$ nazadnje padel; od cilja nazaj po predhodnikih prebereš pot. Vozlišča, ki ostanejo odprta, iz $s$ niso dosegljiva.

Isti potek lahko vidiš kot širjenje: cene naj bodo časi, iz S spustimo črnilo v vse povezave hkrati. Najprej napovej vrstni red, v katerem se vozlišča obarvajo; nato premikaj čas in poišči ceno povezave B → A, pri kateri ovinek prek B ni več boljši od neposredne povezave S → A.

:::skica najkrajsa-pot/crnilo
opis: Interaktivna skica. Graf iz primera (S–A 4, S–B 1, B–A 2, A–C 1, B–C 5, A–T 6, C–T 3), črnilo teče iz S. Učenec premika čas od 0 do 8 in ceno povezave B–A od 0 do 5. Začetni čas je 2. Pri ceni 2 se vozlišča obarvajo ob časih S 0, B 1, A 3, C 4, T 7, kar so njihove razdalje.
:::

:::premisli
Na odseku B → A tovornjak pelje še tuj, dobro plačan tovor, zato je »cena« odseka negativna. Vzemi samo povezave S → A ($2$), S → B ($3$) in B → A ($-2$). Kaj vrne algoritem za A in kaj je res?
---
Najprej zapre S, nato A z $D = 2$ in ga ne popravi več. Prek B pa pridemo do A za $3 - 2 = 1$. Zapiranje je varno le, če nadaljevanje poti cene ne more znižati.
:::

**Izrek.** Če je $w(uv) \ge 0$ za vsako povezavo, ob zapiranju vsakega vozlišča $u$ velja $D(u) = d(s, u)$.

**Dokaz.** Indukcija po vrstnem redu zapiranja. Za $s$ velja, saj je $d(s, s) = 0$. Naj bo $R$ množica prej zaprtih vozlišč in $u$ naslednje. Število $D(u)$ je dolžina neke poti, zato $D(u) \ge d(s, u)$. Vzemimo poljubno pot $P$ od $s$ do $u$ in njeno prvo povezavo $xy$, ki zapusti $R$ ($x \in R$, $y \notin R$). Začetek poti do $x$ je dolg vsaj $d(s, x) = D(x)$, preostanek za $y$ pa vsaj $0$. Zato je

$$w(P) \ge D(x) + w(xy) \ge D(y).$$

Drugi neenačaj velja, ker smo ob zapiranju $x$ povezavo $xy$ upoštevali. Ker smo $u$ izbrali kot najmanjšega, je še $D(y) \ge D(u)$. Nobena pot torej ni krajša od $D(u)$. $\square$

**Negativne uteži.** V *sprehodu* se smejo vozlišča ponoviti; *cikel* je sklenjen sprehod, ki se vrne v začetno vozlišče, druga vozlišča obišče največ enkrat in nobene povezave ne ponovi. Če iz $s$ ni dosegljiv noben cikel z negativno vsoto, je med najkrajšimi sprehodi do vsakega dosegljivega vozlišča pot, ta pa ima največ $|V| - 1$ povezav. **Bellman-Fordov algoritem** zato v $|V| - 1$ krogih popravi vse povezave: $D_k(v)$ je najmanjše od $D_{k-1}(v)$ in vseh $D_{k-1}(u) + w(uv)$. Po $k$ krogih je $D_k(v)$ najmanjša dolžina med sprehodi z največ $k$ povezavami. Če se kaj spremeni še v krogu $|V|$, obstaja dosegljiv negativen cikel in najkrajšega sprehoda do nekaterih vozlišč ni.

### Povežimo vse: najcenejše vpeto drevo

Drugo vprašanje je iz oskrbe z vodo: črpališče P mora oskrbeti naselja G, M, N in K. Možni vodi v kilometrih: GM $2$, PG $3$, PM $4$, NK $4$, MK $5$, MN $6$, GK $7$. Voda sme teči prek drugega naselja. Na ciklu bi bil en vod odveč.

**Definicija.** *Drevo* je povezan graf brez ciklov. *Vpeto drevo* povezanega neusmerjenega grafa $G$ je drevo, ki vsebuje vsa vozlišča in le povezave iz $G$; ima natanko $|V| - 1$ povezav. *Najcenejše (minimalno) vpeto drevo* ima med njimi najmanjšo vsoto uteži.

**Kruskalov algoritem.** Povezave uredi po naraščajoči uteži. Po vrsti dodaj vsako, ki z že izbranimi ne sklene cikla.

Pri vodovodu: GM ($2$) da, PG ($3$) da, PM ($4$) ne, ker sklene cikel P–G–M, NK ($4$) da, MK ($5$) da. Štiri povezave za pet vozlišč zadoščajo; dolžina je $2 + 3 + 4 + 5 = 14\,\mathrm{km}$.

**Primov algoritem** namesto tega širi eno drevo: začne v poljubnem vozlišču in vsakič doda najcenejšo povezavo, ki vodi iz drevesa ven. Iz P dobi PG, GM, MK, KN, torej isto drevo.

Oba algoritma sta *požrešna*: vsakič vzameta trenutno najcenejšo dovoljeno povezavo in izbire ne popravljata. Zakaj to tu uspe? *Prerez* $(S, V \setminus S)$ je razdelitev vozlišč na neprazna dela; povezava ga *prečka*, če ima krajišči na različnih straneh.

**Izrek (o prerezu).** Naj bo $F$ podmnožica povezav nekega najcenejšega vpetega drevesa $T$ in naj nobena povezava iz $F$ ne prečka prereza $(S, V \setminus S)$. Če je $e$ najcenejša povezava, ki ga prečka, je tudi $F \cup \{e\}$ vsebovana v nekem najcenejšem vpetem drevesu.

**Dokaz.** Če je $e \in T$, je dokazano. Sicer graf $T \cup \{e\}$ vsebuje natanko en cikel, ta pa gre skozi $e$. Cikel, ki prečka prerez, ga prečka vsaj dvakrat, zato je na njem še povezava $f \in T$, ki prečka prerez; torej $f \notin F$ in $w(e) \le w(f)$. Če v $T$ zamenjamo $f$ z $e$, dobimo spet vpeto drevo $T'$ in

$$w(T') = w(T) - w(f) + w(e).$$

To ni več od $w(T)$, zato je $T'$ najcenejše in vsebuje $F \cup \{e\}$. $\square$

Pri Kruskalu za $S$ vzamemo vozlišča tistega kosa gozda, v katerem je eno krajišče povezave $e$; cenejše povezave, ki bi ta prerez prečkale, bi bile že izbrane. Pri Primu je $S$ trenutno drevo. Oba algoritma sta pravilna tudi pri negativnih utežeh.

### Koliko gre skozi: največji pretok

**Definicija.** *Omrežje* je usmerjen graf z *izvorom* $s$, *ponorom* $t$ in *kapacitetami* $c(uv) \ge 0$. *Pretok* $f$ vsaki povezavi pripiše število tako, da velja

- omejitev: $0 \le f(uv) \le c(uv)$;
- ohranitev: v vsako vozlišče razen $s$ in $t$ priteče toliko, kolikor odteče.

*Vrednost* $|f|$ je iztok iz $s$, zmanjšan za pritok v $s$.

:::premisli
Povezave s → a, s → b, a → b, a → t in b → t imajo vse kapaciteto $1$. Nekdo pošlje $1$ enoto po poti s–a–b–t. Na vsaki drugi poti od s do t je zdaj vsaj ena povezava že polna. Je pretok $1$ največji?
---
Ne. Po poteh s–a–t in s–b–t gresta skupaj $2$ enoti. Prvo izbiro popravimo: enoto pošljemo po s–b, na a–b pretok **prekličemo** in ga iz a preusmerimo v t. Algoritem zato potrebuje »povezave nazaj«.
:::

**Definicija.** *Residualno omrežje* pretoka $f$ ima za vsako povezavo $uv$ povezavo naprej s kapaciteto $c(uv) - f(uv)$ in povezavo nazaj $vu$ s kapaciteto $f(uv)$; ohranimo le pozitivne. Pot od $s$ do $t$ v njem je *povečujoča pot*.

**Ford-Fulkersonov algoritem.** Začni z $f = 0$. Dokler obstaja povečujoča pot, vzemi njeno najmanjšo residualno kapaciteto $\delta$, povezavam naprej pretok povečaj za $\delta$, povezavam nazaj zmanjšaj za $\delta$.

*$s$–$t$ prerez* je razdelitev $V = S \cup T$ z $s \in S$, $t \in T$. Njegova kapaciteta $c(S, T)$ je vsota kapacitet povezav iz $S$ v $T$; povezav iz $T$ v $S$ **ne štejemo**.

**Lema.** Za vsak pretok $f$ in vsak $s$–$t$ prerez velja $|f| = f(S, T) - f(T, S) \le c(S, T)$, kjer je $f(S, T)$ skupni pretok po povezavah iz $S$ v $T$.

**Dokaz.** Seštejmo »iztok minus pritok« po vozliščih iz $S$. Zaradi ohranitve prispeva le $s$, in sicer $|f|$. Povezave znotraj $S$ se odštejejo, ostane $f(S, T) - f(T, S)$. Prvi člen je največ $c(S, T)$, drugi vsaj $0$. $\square$

**Izrek (največji pretok in najmanjši prerez).** Za pretok $f$ so enakovredne trditve: (1) $f$ je največji; (2) povečujoče poti ni; (3) obstaja prerez z $|f| = c(S, T)$.

**Dokaz.** (1) ⇒ (2): povečujoča pot bi vrednost povečala za $\delta > 0$. (2) ⇒ (3): naj bo $S$ množica vozlišč, dosegljivih iz $s$ v residualnem omrežju; $t$ ni med njimi. Povezava iz $S$ v $T$ je zasičena, sicer bi bil njen konec dosegljiv; povezava iz $T$ v $S$ ima pretok $0$, sicer bi obstajala povezava nazaj. Po lemi je $|f| = c(S, T)$. (3) ⇒ (1): po lemi noben pretok ne preseže $c(S, T)$. $\square$

**Posledica.** Pri celih kapacitetah se vrednost v vsakem koraku poveča vsaj za $1$, zato se algoritem konča in vrne celoštevilski največji pretok.

## Rešeni primeri

### Primer 1 (lažji): gozdne ceste

Šest skladišč lesa A–F želimo povezati z utrjenimi cestami. Cene odsekov v tisoč evrih so: AB $8$, AC $5$, BC $6$, BD $9$, CD $12$, CE $10$, DE $7$, DF $11$, EF $4$. Katere odseke utrdimo?

**Podatki:** $6$ vozlišč, $9$ povezav z zgornjimi cenami
**Iščemo:** najcenejše vpeto drevo in njegovo ceno

:::formula
Kruskal: po naraščajoči uteži dodaj povezavo, če ne sklene cikla; konec pri $|V| - 1$ povezavah
:::

**Rešitev:**

1. Potrebujemo $6 - 1 = 5$ povezav.
2. EF ($4$), AC ($5$), BC ($6$) in DE ($7$) dodamo; nastaneta kosa $\{A, B, C\}$ in $\{D, E, F\}$.
3. AB ($8$) zavrnemo: A in B sta že povezani prek C.
4. BD ($9$) dodamo, ker poveže kosa. To je peta povezava, zato končamo.
5. Cena: $4 + 5 + 6 + 7 + 9 = 31$.
6. Odgovor: utrdimo teh pet odsekov, skupaj za $31$ tisoč evrov.

### Primer 2: pot podatkov

Podatkovni paket potuje od strežnika L do strežnika E po dvosmernih povezavah. Zakasnitve v milisekundah: LA $7$, LB $3$, AB $2$, AC $4$, BC $8$, BD $5$, CD $2$, CE $5$, DE $9$. Poišči najkrajše čase do vseh strežnikov in pot do E.

**Podatki:** neusmerjen graf z zgornjimi utežmi, začetek L
**Iščemo:** $d(L, v)$ za vsa vozlišča, pot do E

:::formula
$D(v) = \min\{D(v),\ D(u) + w(uv)\}$, zapiramo najmanjši $D$
:::

**Rešitev:**

1. Uteži so nenegativne, zato smemo uporabiti Dijkstrov algoritem.
2. Popravki po korakih:

| Zapremo | Novi $D$ |
|---|---|
| L ($0$) | A $7$, B $3$ |
| B ($3$) | A $5$, C $11$, D $8$ |
| A ($5$) | C $9$ |
| D ($8$) | E $17$ |
| C ($9$) | E $14$ |
| E ($14$) | – |

3. Pri D vozlišče C ostane pri $9$, ker je $8 + 2 = 10 > 9$. Predhodnik vozlišča je tisti, ob katerem se je $D$ nazadnje spremenil; od E nazaj so to C, A, B, L.
4. Odgovor: razdalje so B $3$, A $5$, D $8$, C $9$, E $14$ milisekund; pot je L–B–A–C–E ($3 + 2 + 4 + 5 = 14$).

### Primer 3 (težji): vodovodno omrežje

Voda teče od vodohrana s do naselja t. Kapacitete cevi v litrih na sekundo: s→a $8$, s→b $6$, a→c $3$, a→d $5$, b→c $3$, b→d $4$, c→t $7$, d→t $6$. Določi največji pretok in dokaži, da večjega ni.

**Podatki:** omrežje z $8$ cevmi in zgornjimi kapacitetami
**Iščemo:** največji pretok $|f|$ in najmanjši prerez

:::formula
$\delta = $ najmanjša residualna kapaciteta na povečujoči poti; na koncu $|f| = c(S, T)$
:::

**Rešitev:**

1. Povečujemo po poteh; $\delta$ določa najožja povezava:

| Pot | $\delta$ | $\lvert f\rvert$ |
|---|---|---|
| s–b–d–t | $4$ (b→d) | $4$ |
| s–a–d–t | $2$ (d→t) | $6$ |
| s–a–c–t | $3$ (a→c) | $9$ |
| s–b–c–t | $2$ (s→b) | $11$ |

2. Cev s→b je polna, s→a ima še $8 - 5 = 3$ proste. Naprej iz a gre le a→d (prosto $5 - 2 = 3$), a je d→t polna.
3. Uporabimo povezavo nazaj: po b→d tečejo $4$, zato v residualnem omrežju obstaja d→b s kapaciteto $4$. Pot s–a–d–b–c–t ima $\delta = \min\{3, 3, 4, 1, 2\} = 1$ (najožja je b→c, $3 - 2 = 1$). Pretok je $12$.
4. Končni pretok: s→a $6$, s→b $6$, a→c $3$, a→d $3$, b→c $3$, b→d $3$, c→t $6$, d→t $6$.
5. Iz s dosežemo a (prosto $2$), nato d (prosto $2$) in nazaj b. Do c ne pridemo, ker sta a→c in b→c polni, do t pa ne, ker je polna d→t. Torej je $S = \{s, a, b, d\}$, $T = \{c, t\}$.
6. Kapaciteta prereza je $3 + 3 + 6 = 12$, enako kot $|f|$.
7. Odgovor: največji pretok je $12$ litrov na sekundo; prerez iz cevi a→c, b→c in d→t dokazuje, da večjega ni.

### Primer 4 – zdaj ti: katero cev zamenjati

V omrežju iz Primera 3 smemo eno samo cev zamenjati s poljubno široko. Katera zamenjava največ pridobi?

**Podatki:** kapacitete s→a $8$, s→b $6$, a→c $3$, a→d $5$, b→c $3$, b→d $4$, c→t $7$, d→t $6$; največji pretok $12$, najmanjši prerez a→c, b→c, d→t
**Iščemo:** cev in novi največji pretok

:::formula
$|f| \le c(S, T)$ za **vsak** prerez
:::

**Rešitev:**

1. Pomaga lahko le cev iz najmanjšega prereza, sicer ta ostane $12$. Kandidati so a→c, b→c in d→t.
2. Pri razširitvi a→c ali b→c ostane prerez $T = \{t\}$ s kapaciteto $7 + 6 = 13$, torej pridobimo največ $1$.
3. Zdaj ti: razširi d→t. Kateri prerez zdaj omejuje pretok in ali je meja dosegljiva?

:::premisli
Poišči novo mejo in pretok, ki jo doseže.
---
Prerez $S = \{s\}$ ima kapaciteto $8 + 6 = 14$. Dosežemo jo: s→a $8$, s→b $6$, a→c $3$, a→d $5$, b→c $3$, b→d $3$, c→t $6$, d→t $8$. Najbolje je zamenjati d→t (zadošča kapaciteta $8$), pretok zraste z $12$ na $14$ litrov na sekundo.
:::

## Pogoste napake

- **»Najkrajša pot ima najmanj povezav.«** Šteje vsota uteži: pri odvozu lesa so štirje odseki ($7$) cenejši od dveh ($10$).
- **Dijkstra pri negativnih utežeh.** Zaprtega vozlišča ne popravi več. Uporabi Bellman-Fordov algoritem.
- **»Najcenejše vpeto drevo vsebuje najkrajše poti.«** Drevo zmanjša skupno vsoto, ne posameznih razdalj. V trikotniku z utežmi $2$, $2$, $3$ izpusti povezavo $3$, ki je najkrajša pot med svojima krajiščema.
- **Povečevanje le po prostih ceveh naprej.** Tako se lahko ustaviš prezgodaj (v Primeru 3 pri $11$). Upoštevaj povezave nazaj.
- **V kapaciteto prereza prišteješ povezave iz $T$ v $S$.** Te ne omejujejo toka iz $S$ v $T$.

## Povzetek

- **Dijkstra** zapira vozlišča po naraščajoči razdalji; pravilen je pri nenegativnih utežeh.
- **Bellman-Ford** v $|V| - 1$ krogih reši tudi negativne uteži; sprememba v krogu $|V|$ razkrije negativen cikel.
- **Najcenejše vpeto drevo** ima $|V| - 1$ povezav: Kruskal dodaja najcenejše brez cikla, Prim širi eno drevo.
- **Izrek o prerezu**: najcenejša povezava čez prerez je varna izbira.
- **Pretok** spoštuje kapacitete in ohranitev; povečujemo ga po poteh v residualnem omrežju, tudi nazaj.
- **Največji pretok je enak najmanjšemu prerezu**:

$$\max_f |f| = \min_{(S, T)} c(S, T)$$


## Za izpit

Znati moraš povedati:

- Dijkstrov algoritem in dokaz pravilnosti z mestom, kjer rabiš $w \ge 0$;
- Bellman-Fordov algoritem in odkrivanje negativnega cikla;
- izrek o prerezu z dokazom ter algoritma Kruskala in Prima;
- definicije pretoka, vrednosti, residualnega omrežja in $s$–$t$ prereza;
- izrek o največjem pretoku in najmanjšem prerezu z dokazom ter posledico o celoštevilskosti.

### Naloga 1

Prevoznik ima na voljo povezave s cenami v evrih na tono: s→a $4$, s→b $5$, b→a $-3$, a→c $2$, c→b $2$, b→t $4$, c→t $4$ (negativna cena je prihodek). (a) Z Bellman-Fordovim algoritmom poišči najcenejšo pot od s do t in preveri, da negativnega cikla ni. (b) Kaj se zgodi, če cena c→b pade na $0$?

**Rešitev:**

1. (a) Vozlišč je $5$, zato so potrebni $4$ krogi in peti za preverjanje. V vsakem krogu uporabimo vrednosti prejšnjega:

| Krog | $D$ za a, b | $D$ za c, t |
|---|---|---|
| $1$ | $4, 5$ | $\infty, \infty$ |
| $2$ | $2, 5$ | $6, 9$ |
| $3$ | $2, 5$ | $4, 9$ |
| $4$ | $2, 5$ | $4, 8$ |
| $5$ | $2, 5$ | $4, 8$ |

2. V krogu $2$ je $D(a) = 5 - 3 = 2$, $D(c) = 4 + 2 = 6$, $D(t) = 5 + 4 = 9$; v krogu $3$ $D(c) = 2 + 2 = 4$, v krogu $4$ $D(t) = 4 + 4 = 8$.
3. Peti krog ne spremeni ničesar, zato dosegljivega negativnega cikla ni. Edini cikel b–a–c–b ima vsoto $-3 + 2 + 2 = 1 > 0$.
4. Najcenejša je s–b–a–c–t s ceno $5 - 3 + 2 + 4 = 8$.
5. (b) Cikel ima zdaj vsoto $-3 + 2 + 0 = -1$ in je dosegljiv iz s, iz njega pa dosežemo t. Z vsakim obhodom cena sprehoda pade za $1$, zato najcenejšega sprehoda ni; algoritem to javi, ker se vrednosti spreminjajo tudi v petem krogu ($D(a)$ pade z $2$ na $1$).

### Naloga 2

Naj bo $G$ povezan neusmerjen graf s pozitivnimi utežmi. Utemelji ali ovrzi: (a) če vsem utežem prištejemo isto število $k > 0$, ostane najcenejše vpeto drevo najcenejše; (b) enako velja za najkrajšo pot med danima vozliščema; (c) če so vse uteži različne, je najcenejše vpeto drevo eno samo.

**Rešitev:**

1. (a) Drži. Vsako vpeto drevo ima $|V| - 1$ povezav, zato se vsaki vsoti prišteje isto, $k(|V| - 1)$, in vrstni red vsot ostane.
2. (b) Ne drži, ker imajo poti različno število povezav. Protiprimer: x–y stane $3$, x–z in z–y po $1$; najkrajša je pot prek z ($2 < 3$). Pri $k = 2$ stane x–y $5$, prek z pa $3 + 3 = 6$.
3. (c) Drži. Denimo, da sta $T_1 \ne T_2$ najcenejši. Naj bo $e$ najcenejša med povezavami, ki so v natanko enem od njiju, in naj bo $e \in T_1$.
4. $T_2 \cup \{e\}$ ima cikel. Ker je $T_1$ brez ciklov, je na njem povezava $f \notin T_1$, torej $f \in T_2 \setminus T_1$.
5. Po izbiri $e$ in ker so uteži različne, je $w(e) < w(f)$. Drevo $(T_2 \setminus \{f\}) \cup \{e\}$ je vpeto in strogo cenejše od $T_2$, kar je protislovje. $\square$

### Naloga 3

Najkrajšo pot v usmerjenem grafu zapiši kot linearni program. Izpelji njegov dual in z njim dokaži, da je pot S–B–A–C–T s ceno $7$ iz Razlage optimalna. Povezave: SA $4$, SB $1$, BA $2$, AC $1$, BC $5$, AT $6$, CT $3$.

**Rešitev:**

1. Naj bo $x_{uv} \ge 0$ količina, poslana po povezavi $uv$. Iz S pošljemo eno enoto v T: minimiziramo $\sum w(uv)\,x_{uv}$ pri pogoju, da je »iztok minus pritok« enak $1$ v S, $-1$ v T in $0$ drugje. Vsaka pot da dopustno rešitev z vrednostmi $0$ in $1$.
2. Vsakemu vozlišču priredimo prosto dualno spremenljivko; z obrnjenim predznakom jo označimo $y_v$. Dual je: maksimiziraj $y_T - y_S$ pri pogojih $y_v - y_u \le w(uv)$ za vsako povezavo $uv$.
3. Šibka dualnost neposredno: za vsako pot $P$ od S do T seštejemo pogoje po njenih povezavah. Vmesni členi se odštejejo in ostane $w(P) \ge y_T - y_S$.
4. Za $y$ vzamemo razdalje: $y_S = 0$, $y_B = 1$, $y_A = 3$, $y_C = 4$, $y_T = 7$.
5. Preverimo pogoje: SA $3 \le 4$, SB $1 \le 1$, BA $2 \le 2$, AC $1 \le 1$, BC $3 \le 5$, AT $4 \le 6$, CT $3 \le 3$. Vsi držijo.
6. Dualna vrednost je $7 - 0 = 7$, enaka ceni poti, zato je pot optimalna. $\square$

## Drugače: Z analogijo

**Najkrajša pot: razlito črnilo.** Povezave so tanke cevke, utež je čas, ki ga črnilo potrebuje skoznje. Iz s ga spustimo v vse cevke hkrati, kot na skici v Razlagi. Vrstni red, v katerem se vozlišča obarvajo, je vrstni red zapiranja pri Dijkstri.

**Vpeto drevo: otoki in mostovi.** Na začetku je vsako vozlišče svoj otok. Vedno zgradiš najcenejši most med različnima otokoma, mostove znotraj otoka preskočiš.

**Pretok: ozko grlo lijaka.** Skozi lijak ne teče več, kot prepušča njegov najožji presek; v omrežju je to prerez. Povezava nazaj je kot sprememba naročila: vode ne črpamo nazaj, le manj je pošljemo po stari cevi.

## Drugače: Bolj natančno

**Zahtevnost.** Naj bo $n = |V|$ in $m = |E|$. Dijkstrov algoritem z dvojiško kopico porabi $O((n + m)\log n)$ operacij, Bellman-Fordov $O(nm)$, Kruskalov $O(m \log m)$ (urejanje povezav prevlada).

**Izbira povečujoče poti.** Ford-Fulkerson pri celih kapacitetah potrebuje do $|f|$ korakov, kar je lahko zelo veliko. Pri iracionalnih kapacitetah se morda sploh ne konča. Edmonds-Karpova različica vedno vzame povečujočo pot z najmanj povezavami in porabi $O(nm^2)$ operacij pri poljubnih kapacitetah.

**Zakaj linearni program da cela števila.** Matrika, ki ima za vsako povezavo v stolpcu en $1$ in en $-1$, je *totalno unimodularna*: vsaka njena kvadratna poddeterminanta je $0$, $1$ ali $-1$. Pri celih desnih straneh so zato vsa oglišča dopustnega območja celoštevilska in celoštevilsko programiranje ni potrebno.

## Drugače: Uporaba v stroki

**Računalniška omrežja.** Pri usmerjevalnem protokolu OSPF vsak usmerjevalnik pozna zemljevid svojega območja in najcenejše poti izračuna z Dijkstrovim algoritmom. Starejši RIP uporablja porazdeljeno različico Bellman-Fordovega: usmerjevalnik pozna le razdalje, ki mu jih sporočijo sosedi.

**Gozdarstvo.** Pri načrtovanju cest se seštejeta dva stroška. Najcenejše vpeto drevo zmanjša le strošek gradnje; pri velikih količinah lesa se lahko izplača dodatna cesta, ki skrajša odvoz.

**Vodarstvo.** Najmanjši prerez pokaže, katere cevi skupaj omejujejo dobavo. Model je poenostavljen: v resničnem vodovodu pretok določajo tudi tlaki in izgube zaradi trenja, zato inženir rezultat preveri s hidravličnim izračunom.

**Finance.** Valute so vozlišča, menjava po tečaju $r$ je povezava z utežjo $-\ln r$. Negativen cikel pomeni, da je produkt tečajev na njem večji od $1$: z menjavami v krogu bi brez stroškov zaslužili. Odkrije ga Bellman-Fordov algoritem.

## Preveri se

? Pet naselij povežemo s petimi vodi tako, da so vsa med seboj povezana; vsi vodi imajo pozitivno ceno. Kaj zanesljivo velja?
- Omrežje je vpeto drevo.
~ Vpeto drevo na petih vozliščih ima natanko $5 - 1 = 4$ povezave.
+ Omrežje vsebuje cikel in ni najcenejše povezano omrežje.
- Omrežje je najcenejše, če smo vode dodajali po naraščajoči ceni.
~ Kruskal zavrne povezavo, ki sklene cikel.
- Odstranimo lahko kateri koli vod in naselja ostanejo povezana.
~ To velja le za vode na ciklu. Če odstraniš vod zunaj cikla, omrežje razpade.
> Povezan graf s petimi vozlišči in petimi povezavami ima cikel. En vod na njem lahko odstranimo in prihranimo.

? Povezave usmerjenega grafa so s→a $5$, s→b $2$, b→a $1$, a→c $2$, c→d $1$, b→d $7$. V kakšnem vrstnem redu Dijkstrov algoritem iz s zapre vozlišča?
1. s
2. b
3. a
4. c
5. d
> Razdalje so s $0$, b $2$, a $3$ (prek b), c $5$, d $6$ (prek c); zapiramo po naraščajoči razdalji.

? V omrežju je edini najmanjši prerez sestavljen iz cevi a→c in d→t. Zamenjaš cev s→a, ki v tem prerezu ni, z dvakrat širšo. Kaj se zgodi z največjim pretokom?
- Podvoji se.
~ Širši vhod ne pomaga, če je ozko grlo drugje.
- Poveča se za toliko, kolikor se poveča kapaciteta s→a.
~ To bi veljalo kvečjemu, če bi cev prečkala vsak najmanjši prerez.
+ Ostane enak.
- Zmanjša se, ker se ozko grlo prestavi.
~ Stari pretoki so še dopustni, zato se največji ne zmanjša.
> Najmanjši prerez se ni spremenil in še vedno omejuje pretok; stari največji pretok je še dopusten.

? Z risbe preberi uteži (dvosmerne povezave) in določi dolžino najkrajše poti od A do E.
:::risba skica
opis: Neusmerjen graf s petimi vozlišči. Povezave in uteži: A–B 4, A–C 2, B–C 1, B–D 5, C–D 8, D–E 3, C–E 12.
območje: -0,5; -0,6 .. 6,5; 3,6
enota: 42
črta: 0; 1,5 -> 2; 3
črta: 0; 1,5 -> 2; 0
črta: 2; 0 -> 2; 3
črta: 2; 3 -> 4,5; 3
črta: 2; 0 -> 4,5; 3
črta: 4,5; 3 -> 6; 1,5
črta: 2; 0 -> 6; 1,5
točka: 0; 1,5 | A | levo
točka: 2; 3 | B | nad
točka: 2; 0 | C | pod
točka: 4,5; 3 | D | nad
točka: 6; 1,5 | E | desno
napis: 0,8; 2,5 | 4 | sredina
napis: 0,8; 0,5 | 2 | sredina
napis: 1,75; 1,6 | 1 | sredina
napis: 3,2; 3,3 | 5 | sredina
napis: 3,6; 1,5 | 8 | sredina
napis: 5,5; 2,5 | 3 | sredina
napis: 4,2; 0,45 | 12 | sredina
:::
= 11
~ 14 | To je pot z najmanj povezavami, A–C–E; štejejo uteži.
~ 13 | Pot A–C–D–E spregleda, da je D prek B bližje ($3 + 5 = 8$ namesto $10$).
~ 12 | Pot A–B–D–E uporabi neposredno povezavo $4$; prek C prideš do B že za $3$.
> Najkrajša je A–C–B–D–E: $2 + 1 + 5 + 3 = 11$.

? Kapacitete omrežja so s→a $6$, s→b $3$, a→b $1$, a→t $4$, b→t $7$. Kolikšen je največji pretok od s do t?
= 8
~ 9 | Sešteješ kapaciteti iz s ($6 + 3$); iz a pa lahko odteče največ $4 + 1 = 5$.
~ 11 | To je kapaciteta povezav v t; vanj toliko sploh ne priteče.
~ 7 | Pozabil si pot s–a–b–t s kapaciteto $1$.
> Poti s–a–t ($4$), s–b–t ($3$) in s–a–b–t ($1$) dajo $8$. Prerez $S = \{s, a\}$ ima kapaciteto $3 + 1 + 4 = 8$, zato več ne gre.

:::simboli
D | najnižja doslej znana razdalja od začetka | | |
w | utež povezave, pri poti vsota uteži | w(P) = \sum_{uv \in P} w(uv) | |
P | pot | | |
u, v, x, y | vozlišča grafa | | |
V | množica vozlišč | | |
S | množica vozlišč na strani izvora | | |
T | množica vozlišč na strani ponora | | | v dokazu o drevesu: drevo
E | množica povezav | | | v Primeru 2: ciljni strežnik
R | množica prej zaprtih vozlišč | | |
L | začetno vozlišče (strežnik) | | |
d | razdalja (dolžina najkrajše poti) | | |
f | pretok | | |
e | povezava | | |
c | kapaciteta povezave ali prereza | | | pri prerezu le povezave iz $S$ v $T$
\delta | povečanje pretoka | | |
:::

<<RACUN
enako: 1+2+1+3 | 7
enako: 2+3+4+5 | 14
enako: 4+5+6+7+9 | 31
enako: 3+2+4+5 | 14
enako: 4+2+3+2+1 | 12
enako: 3+3+6 | 12
enako: 8+6 | 14
enako: 7+6 | 13
enako: 5-3+2+4 | 8
enako: -3+2+2 | 1
enako: -3+2+0 | -1
enako: 2+1+5+3 | 11
enako: 3+1+4 | 8
enako: 2^20 | 1048576
>>
