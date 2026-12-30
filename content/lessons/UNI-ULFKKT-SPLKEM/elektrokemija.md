---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Elektrolizer, ki dela pri napetosti $1{,}40\,\mathrm{V}$, bi za vodik porabil manj električne energije, kot je ta vodik ob zgorevanju odda kot toploto. Razmerje je kar $1{,}48/1{,}40 = 106\,\%$. Pa vendar ni to noben perpetuum mobile: manjkajoči del energije bi celica vzela iz okolice kot toploto in se pri tem ohlajala. Od kod ta čudna meja $1{,}48\,\mathrm{V}$, zakaj razcep vode termodinamsko zahteva le $1{,}23\,\mathrm{V}$ in zakaj prave naprave pri običajnih temperaturah vseeno delajo nekje med $1{,}7$ in $2{,}0\,\mathrm{V}$?

Od teh treh števil je odvisna cena zelenega vodika. Isti račun pa pove tudi, koliko cinka varuje jekleni steber vetrnice v morju, kako iz odpadne vode dobimo nazaj baker in kako iz napetosti izmerimo topnostni produkt soli, ki je v vodi skoraj netopna. Oksidacijska števila in urejanje redoks enačb že poznaš; tu jih povežemo z napetostjo, energijo in maso.

## Razlaga

### 1. Ena naprava, dve smeri

Na sliki je ista celica dvakrat. Levi elektrodi dovajamo ali odvajamo vodik, desni kisik, med njima je membrana, ki prepušča ione $\mathrm{H^+}$, elektronov pa ne.

:::risba skica
opis: Zgoraj gorivna celica: na levi elektrodi vodik oddaja elektrone, to je anoda in negativni pol. Elektroni gredo po žici skozi breme na desno elektrodo, kjer kisik sprejema elektrone, to je katoda in pozitivni pol. Ioni H⁺ gredo skozi membrano od leve proti desni. Spodaj elektrolizer: vir potiska elektrone od desne elektrode proti levi. Na levi nastaja vodik, to je katoda in negativni pol, na desni nastaja kisik, to je anoda in pozitivni pol. Ioni H⁺ gredo skozi membrano od desne proti levi.
območje: 0; -1,6 .. 16; 17,6
napis: 8; 17 | Gorivna celica (galvanski člen) | sredina
pravokotnik: 4,5; 10 .. 5,5; 13 | siva polno
pravokotnik: 10,5; 10 .. 11,5; 13 | siva polno
pravokotnik: 7,4; 10 .. 8,6; 13 | modra
črta: 5; 13 -> 5; 14,5 -> 11; 14,5 -> 11; 13
krog: 8; 14,5 | 1,1 | ozadje
napis: 8; 14,5 | breme | sredina
puščica: 5,1; 15 -> 6,7; 15 | e⁻ | nad
puščica: 5,9; 11 -> 10,1; 11 | H⁺ | nad
napis: 4,2; 12,3 | anoda (−) | levo
napis: 11,8; 12,3 | katoda (+) | desno
napis: 4; 9 | H₂ → 2 H⁺ + 2 e⁻ | sredina
napis: 11,8; 9 | ½ O₂ + 2 H⁺ + 2 e⁻ → H₂O | sredina
napis: 8; 7,2 | Elektrolizer (elektrolizna celica) | sredina
pravokotnik: 4,5; 0,2 .. 5,5; 3,2 | siva polno
pravokotnik: 10,5; 0,2 .. 11,5; 3,2 | siva polno
pravokotnik: 7,4; 0,2 .. 8,6; 3,2 | modra
črta: 5; 3,2 -> 5; 4,7 -> 11; 4,7 -> 11; 3,2
krog: 8; 4,7 | 1,1 | ozadje
napis: 8; 4,7 | vir | sredina
puščica: 6,7; 5,2 -> 5,1; 5,2 | e⁻ | nad
puščica: 10,1; 1,2 -> 5,9; 1,2 | H⁺ | nad
napis: 4,2; 2,5 | katoda (−) | levo
napis: 11,8; 2,5 | anoda (+) | desno
napis: 4; -0,8 | 2 H⁺ + 2 e⁻ → H₂ | sredina
napis: 11,8; -0,8 | H₂O → ½ O₂ + 2 H⁺ + 2 e⁻ | sredina
podnapis: Predznaka polov ostaneta enaka, imeni anoda in katoda pa se zamenjata.
:::

**Definicija.** **Anoda** je elektroda, na kateri poteka oksidacija, **katoda** elektroda, na kateri poteka redukcija. Definicija velja v obeh napravah. Predznak pola v njej ne nastopa, zato ga je treba določiti posebej: v galvanskem členu je anoda negativni pol, v elektrolizni celici pozitivni.

**Definicija.** **Galvanski člen** je naprava, v kateri spontana redoks reakcija poganja električni tok po zunanjem krogu. **Elektrolizna celica** je naprava, v kateri zunanji vir poganja reakcijo, ki v tej smeri sama ne bi potekla.

Galvanski člen torej potrebuje:

- dva **polčlena**, to je dve elektrodi v stiku z oksidirano in reducirano obliko svojega para;
- zunanji vodnik za elektrone;
- ionski stik (solni most ali membrano), ki sklene krog in prepreči kopičenje naboja;
- ločena reaktanta, da elektroni ne preidejo neposredno z enega na drugega.

Člen zapišemo z anodo na levi: $\mathrm{Zn(s)\,|\,Zn^{2+}(aq)\,||\,Cu^{2+}(aq)\,|\,Cu(s)}$. Ena črta je meja med fazama, dvojna je solni most. Kadar noben član para ni kovina, dodamo inertno elektrodo: $\mathrm{Pt\,|\,H_2(g)\,|\,H^+(aq)}$.

### 2. Lestvica potencialov

Potenciala ene same elektrode ne moremo izmeriti, ker voltmeter vedno pokaže razliko dveh. Zato izberemo skupno ničlo.

**Definicija.** **Standardni elektrodni potencial** $E^\circ$ para je standardna napetost člena, v katerem je leva elektroda standardna vodikova, desna pa elektroda tega para. Standardno stanje pomeni aktivnost $1$ za raztopljene snovi in tlak $1\,\mathrm{bar}$ za pline (idealno obnašanje). **Aktivnost** je »učinkovita« koncentracija brez enote; v razredčeni raztopini je približno enaka $c/(1\,\mathrm{mol/L})$. Podatki spodaj so za $25\,^\circ\mathrm{C}$.

:::risba skica
opis: Navpična lestvica standardnih potencialov v voltih. Od spodaj navzgor: Zn²⁺/Zn −0,76; Fe²⁺/Fe −0,44; Ni²⁺/Ni −0,26; H⁺/H₂ 0,00; Cu²⁺/Cu +0,34; Ag⁺/Ag +0,80; O₂, H⁺/H₂O +1,23. Desno je označena razdalja med cinkom in bakrom, 1,10 V.
območje: 0; 0 .. 13; 12,6
puščica: 4; 0,3 -> 4; 12,3
napis: 3,7; 12,1 | E° / V | levo
črta: 3,8; 1,2 -> 4,2; 1,2
napis: 3,6; 1,2 | −0,76 | levo
napis: 4,5; 1,2 | Zn²⁺ + 2 e⁻ ⇌ Zn | desno
črta: 3,8; 2,8 -> 4,2; 2,8
napis: 3,6; 2,8 | −0,44 | levo
napis: 4,5; 2,8 | Fe²⁺ + 2 e⁻ ⇌ Fe | desno
črta: 3,8; 3,7 -> 4,2; 3,7
napis: 3,6; 3,7 | −0,26 | levo
napis: 4,5; 3,7 | Ni²⁺ + 2 e⁻ ⇌ Ni | desno
črta: 3,8; 5 -> 4,2; 5
napis: 3,6; 5 | 0,00 | levo
napis: 4,5; 5 | 2 H⁺ + 2 e⁻ ⇌ H₂ | desno
črta: 3,8; 6,7 -> 4,2; 6,7
napis: 3,6; 6,7 | +0,34 | levo
napis: 4,5; 6,7 | Cu²⁺ + 2 e⁻ ⇌ Cu | desno
črta: 3,8; 9 -> 4,2; 9
napis: 3,6; 9 | +0,80 | levo
napis: 4,5; 9 | Ag⁺ + e⁻ ⇌ Ag | desno
črta: 3,8; 11,15 -> 4,2; 11,15
napis: 3,6; 11,15 | +1,23 | levo
napis: 4,5; 11,15 | O₂ + 4 H⁺ + 4 e⁻ ⇌ 2 H₂O | desno
puščica: 10,2; 1,2 -> 10,2; 6,7 | | | oranžna debelo
napis: 10,5; 4,2 | 1,10 V | desno
podnapis: Standardna napetost člena je razdalja med prečkama.
:::

Višje na lestvici so pari z močnejšim oksidantom, nižje pari z močnejšim reducentom. Razdaljo med prečkama preberemo kot napetost:

$$E^\circ_{\text{člena}} = E^\circ_{\text{katode}} - E^\circ_{\text{anode}}$$

Oba potenciala vzamemo iz tabele kot **redukcijska**, ne da bi jima obračali predznak ali ju množili s koeficienti. Minus v enačbi poskrbi za to, da ena polreakcija teče obratno.

### 3. Napetost je energija na naboj

**Izrek.** V reakciji naj se po zapisani enačbi prenese skupaj $z$ molov elektronov. Pri stalnih $T$ in $p$ velja

$$\Delta_\mathrm{r}G = -zFE$$

kjer je $\Delta_\mathrm{r}G$ sprememba Gibbsove energije na mol zapisane reakcije, $F = 96\,485\,\mathrm{C/mol}$ Faradayeva konstanta, $E$ pa napetost člena, skozi katerega tok (skoraj) ne teče.

**Izpeljava.** Največje delo, ki ga sistem pri stalnih $T$ in $p$ lahko odda poleg prostorninskega, je $-\Delta_\mathrm{r}G$. Doseže ga pri reverzibilnem delovanju. V členu je to električno delo: naboj $zF$ steče skozi razliko potencialov $E$, torej $zFE = -\Delta_\mathrm{r}G$.

Sklep: če je $E > 0$, je $\Delta_\mathrm{r}G < 0$ in reakcija v zapisani smeri lahko poteče spontano. Kako hitro, iz tega ne izvemo.

**Temperatura.** Ker je pri stalnem tlaku $(\partial \Delta_\mathrm{r}G/\partial T)_p = -\Delta_\mathrm{r}S$, sledi

$$\left(\frac{\partial E}{\partial T}\right)_p = \frac{\Delta_\mathrm{r}S}{zF}$$

Zdaj lahko razložimo števili iz uvoda. Za $\mathrm{H_2 + \tfrac12\,O_2 \to H_2O(l)}$ pri $25\,^\circ\mathrm{C}$ je $\Delta_\mathrm{r}G^\circ = -237{,}1$ in $\Delta_\mathrm{r}H^\circ = -285{,}8\,\mathrm{kJ/mol}$, $z = 2$:

$$\frac{237\,100}{2 \cdot 96\,485} = 1{,}23$$

$$\frac{285\,800}{2 \cdot 96\,485} = 1{,}48$$

Obe števili sta v voltih. Pri $1{,}23\,\mathrm{V}$ elektrika dovede ravno $\Delta_\mathrm{r}G^\circ$ za razcep vode, preostanek do entalpije pa mora celica dobiti kot toploto iz okolice. Pri **termonevtralni napetosti** $1{,}48\,\mathrm{V}$ vso entalpijo dovede elektrika. Med obema napetostma se elektrolizer hladi, nad $1{,}48\,\mathrm{V}$ se greje.

V skici začni pri gorivni celici in napetost počasi dviguj čez obe meji. Opazuj, kdaj se obrneta reakcija in toplota in kdaj samo toplota.

:::skica vodikova-celica/napetost
opis: Interaktivna skica. Učenec spreminja napetost iste vodikove celice od 0,5 do 2,0 V; na začetku je 0,70 V in celica je gorivna, na mol vodika odda 135 kJ elektrike in 151 kJ toplote. Nad 1,23 V se elektroni in ioni H⁺ obrnejo, anoda in katoda zamenjata imeni, celica je elektrolizer in jemlje toploto. Nad 1,48 V elektrolizer toploto oddaja; pri 1,85 V prejme 357 kJ elektrike in odda 71 kJ toplote.
:::

:::premisli
Gorivna celica na vodik in kisik daje pri $80\,^\circ\mathrm{C}$ drugačno standardno napetost kot pri $25\,^\circ\mathrm{C}$. Večjo ali manjšo, če nastaja tekoča voda? Sklepaj iz števila molov plina.
---
Manjšo. Plina ($1{,}5\,\mathrm{mol}$) izgineta v tekočino, zato je $\Delta_\mathrm{r}S^\circ < 0$ in $E^\circ$ s temperaturo pada, za okoli $0{,}85\,\mathrm{mV}$ na kelvin. Vroče celice kljub temu pogosto delajo bolje, ker so pri višji temperaturi reakcije na elektrodah hitrejše.
:::

### 4. Nernstova enačba

Baterija, ki se prazni, spreminja sestavo svojih raztopin. Sestavo opiše **reakcijski kvocient** $Q_\mathrm{r}$: enak ulomek kot v konstanti ravnotežja $K$, le da vanj vstavimo trenutne vrednosti. Kako je od njega odvisna napetost, pokaže premica.

:::risba graf
opis: Napetost člena E v odvisnosti od desetiškega logaritma reakcijskega kvocienta Q pri 25 °C. Premica se začne pri standardni napetosti {a} V, ko je log Q enak 0, in pada z naklonom 0,0592/{n} V na dekado. Kjer seka vodoravno os, je člen v ravnotežju in Q je enak K. V aplikaciji drsnika spreminjata standardno napetost in število elektronov.
x: 0 .. 40 | 10 | log Q
y: -1 .. 2 | 0,5 | E / V
drsnik: a | 0,2 .. 1,5 | 0,1 | 1,1 | standardna napetost v voltih
drsnik: n | 1 .. 4 | 1 | 2 | število elektronov z
f: a - 0,0592/n*x | modra debelo
točka: 0; a | E° | desno nad
točka: n*a/0,0592; 0 | log K | pod levo
podnapis: E° = {a} V, z = {n}: ravnotežje pri log K = {n*a/0,0592:.1}
:::

Presečišče z navpično osjo je $E^\circ$, z vodoravno $\log K$. Povečaj $z$: premica postane položnejša, ravnotežje se odmakne.

**Izrek (Nernstova enačba).** Za celično reakcijo z reakcijskim kvocientom $Q_\mathrm{r}$ pri temperaturi $T$ je napetost brez toka

$$E = E^\circ - \frac{RT}{zF}\ln Q_\mathrm{r}$$

**Izpeljava.** V $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q_\mathrm{r}$ vstavimo $\Delta_\mathrm{r}G = -zFE$ in $\Delta_\mathrm{r}G^\circ = -zFE^\circ$ ter delimo z $-zF$. $\blacksquare$

Pri $25\,^\circ\mathrm{C}$ je $RT\ln 10/F = 0{,}0592\,\mathrm{V}$, zato

$$E = E^\circ - \frac{0{,}0592\,\mathrm{V}}{z}\log Q_\mathrm{r}$$

Pogoji, ki jih na izpitu radi izpustimo: v $Q_\mathrm{r}$ so aktivnosti (v razredčenih raztopinah jih približamo s $c/(1\,\mathrm{mol/L})$, pri plinih s $p/(1\,\mathrm{bar})$), čiste trdne snovi in topilo štejejo $1$, faktor $0{,}0592$ velja pri $25\,^\circ\mathrm{C}$, potencial na stiku raztopin pa smo zanemarili. Enačba velja tudi za posamezno elektrodo, če polreakcijo zapišemo kot redukcijo.

**Ravnotežje.** Ko je $E = 0$, je $Q_\mathrm{r} = K$ in

$$\log K = \frac{zE^\circ}{0{,}0592\,\mathrm{V}}$$

Člen, ki se je izpraznil do ravnotežja, ima $E = 0$; njegov $E^\circ$ se ni spremenil.

**Koncentracijski člen.** Elektrodi sta enaki, raztopini pa ne. Tedaj je $E^\circ = 0$ in napetost prihaja samo iz razlike koncentracij. Za $\mathrm{Cu\,|\,Cu^{2+}}(c_1)\,||\,\mathrm{Cu^{2+}}(c_2)\,|\,\mathrm{Cu}$ je

$$E = \frac{0{,}0592\,\mathrm{V}}{2}\log\frac{c_2}{c_1}$$

Anoda je v bolj razredčeni raztopini: tam se baker raztaplja, v bolj koncentrirani se izloča, koncentraciji se izenačujeta. Podobno na jeklu pod vodno kapljo nastane razlika v dostopu kisika; mesta z manj kisika postanejo anodna in tam jeklo korodira.

:::premisli
V bakrovem koncentracijskem členu obe raztopini desetkrat razredčiš. Kaj se zgodi z napetostjo (idealne raztopine)?
---
Nič. Odvisna je od razmerja $c_2/c_1$, ki ostane enako. Spremeni se količina naboja, ki jo člen lahko odda, in notranja upornost, ker je ionov manj.
:::

### 5. Elektroliza: koliko voltov je res potrebnih

Najmanjša napetost za elektrolizo je po velikosti enaka napetosti člena, ki bi ga poganjala obratna reakcija. Ko teče tok, potrebujemo več:

$$U = E_{\mathrm{rev}} + \eta_\mathrm{a} + \eta_\mathrm{k} + IR_\Omega$$

$E_{\mathrm{rev}}$ je **reverzibilna napetost** pri danih koncentracijah, $\eta_\mathrm{a}$ in $\eta_\mathrm{k}$ sta velikosti **prenapetosti** na anodi in katodi (dodatna napetost, ki požene reakcijo in dovod snovi z želeno hitrostjo), $IR_\Omega$ je izguba na upornosti celice. Pri galvanskem členu iste izgube napetost zmanjšajo.

Če je na elektrodi možnih več reakcij, odločajo potenciali pri dejanskih koncentracijah **skupaj s prenapetostmi**. Na katodi ima prednost redukcija, ki steče pri višjem (bolj pozitivnem) potencialu, na anodi oksidacija, ki steče pri nižjem. V koncentrirani raztopini $\mathrm{NaCl}$ na primernih anodah prevladuje klor, čeprav ima kisik nižji $E^\circ$: prenapetost za razvijanje kisika je tam precej večja.

### 6. Faradayev zakon

**Izrek.** Skozi elektrodo teče stalen tok, preneseni naboj je $q = It$. Če reakcija za en delec produkta potrebuje $z$ elektronov in zanjo gre delež $\varepsilon$ vsega naboja, nastane

$$m = \varepsilon\,\frac{I\,t\,M}{z\,F}$$

**Izpeljava.** Množina elektronov je $n(\mathrm{e^-}) = It/F$, produktu pripade $\varepsilon\,n(\mathrm{e^-})$, na en mol produkta gre $z$ molov elektronov, masa je $m = nM$. $\blacksquare$

Delež $\varepsilon$ je **tokovni izkoristek**. Manjši od $1$ je, kadar del naboja porabi stranska reakcija, denimo razvijanje vodika. Napetost v zakonu ne nastopa: vpliva na porabljeno **energijo** $W = Uq$, ne na maso pri danem naboju.

## Rešeni primeri

### Primer 1 (lažji)

Na jekleni steber vetrnice v morju pritrdijo cinkove bloke. a) Za model vzemi člen iz elektrod $\mathrm{Zn^{2+}/Zn}$ in $\mathrm{Fe^{2+}/Fe}$ v standardnem stanju. Zapiši ga, izračunaj $E^\circ$, $\Delta_\mathrm{r}G^\circ$ in $K$ pri $25\,^\circ\mathrm{C}$. b) Kaj bi se zgodilo pri poškodovani prevleki iz kositra?

**Podatki:** $E^\circ(\mathrm{Zn^{2+}/Zn}) = -0{,}76\,\mathrm{V}$, $E^\circ(\mathrm{Fe^{2+}/Fe}) = -0{,}44\,\mathrm{V}$, $E^\circ(\mathrm{Sn^{2+}/Sn}) = -0{,}14\,\mathrm{V}$, $T = 298\,\mathrm{K}$, $F = 96\,485\,\mathrm{C/mol}$
**Iščemo:** zapis člena, $E^\circ$, $\Delta_\mathrm{r}G^\circ$, $K$; vlogo železa ob kositru

:::formula
$E^\circ_{\text{člena}} = E^\circ_{\text{katode}} - E^\circ_{\text{anode}}$

$\Delta_\mathrm{r}G^\circ = -zFE^\circ$

$\log K = \dfrac{zE^\circ}{0{,}0592\,\mathrm{V}}$
:::

**Rešitev:**

1. Cink ima nižji potencial, zato je anoda: $\mathrm{Zn\,|\,Zn^{2+}\,||\,Fe^{2+}\,|\,Fe}$, reakcija $\mathrm{Zn + Fe^{2+} \to Zn^{2+} + Fe}$, $z = 2$.
2. $E^\circ = -0{,}44 - (-0{,}76) = 0{,}32\,\mathrm{V}$ (potencial katode minus potencial anode).
3. $\Delta_\mathrm{r}G^\circ = -2 \cdot 96\,485 \cdot 0{,}32 = -61\,750\,\mathrm{J/mol}$, torej okoli $-62\,\mathrm{kJ/mol}$.
4. $\log K = \dfrac{2 \cdot 0{,}32}{0{,}0592} = 10{,}8$, zato je $K \approx 6 \cdot 10^{10}$.
5. b) Kositer ima višji potencial od železa, zato v paru $\mathrm{Fe/Sn}$ železo postane anoda, $E^\circ = -0{,}14 - (-0{,}44) = 0{,}30\,\mathrm{V}$.
6. Odgovor: ob cinku je jeklo katoda in ostane zaščiteno, dokler je cinka dovolj in je z jeklom električno povezan. Ob kositru se na poškodovanem mestu raztaplja jeklo. V morju je katodna reakcija običajno redukcija kisika, potenciali pa niso standardni, zato model pove smer, ne dejanske napetosti.

### Primer 2

V obratu za galvanizacijo $500\,\mathrm{L}$ izpiralne vode vsebuje $0{,}0200\,\mathrm{mol/L}$ $\mathrm{Cu^{2+}}$. Baker izločajo na katodi $4{,}00\,\mathrm{h}$ s tokom $150\,\mathrm{A}$; povprečni tokovni izkoristek je $85{,}0\,\%$. Koliko bakra dobijo in kolikšna je njegova koncentracija v vodi na koncu?

**Podatki:** $V = 500\,\mathrm{L}$ (stalna), $c_0 = 0{,}0200\,\mathrm{mol/L}$, $I = 150\,\mathrm{A}$, $t = 4{,}00\,\mathrm{h}$, $\varepsilon = 0{,}850$, $M(\mathrm{Cu}) = 63{,}55\,\mathrm{g/mol}$, $F = 96\,485\,\mathrm{C/mol}$
**Iščemo:** maso $m(\mathrm{Cu})$ in končno koncentracijo $\mathrm{Cu^{2+}}$

:::formula
$n(\mathrm{Cu}) = \varepsilon\,\dfrac{I\,t}{z\,F}, \qquad m = nM$
:::

**Rešitev:**

1. $\mathrm{Cu^{2+} + 2\,e^- \to Cu}$, torej $z = 2$.
2. Naboj, s časom v sekundah: $q = 150 \cdot 4{,}00 \cdot 3600 = 2{,}16 \cdot 10^6\,\mathrm{C}$.
3. Vsi elektroni: $n(\mathrm{e^-}) = \dfrac{2{,}16 \cdot 10^6}{96\,485} = 22{,}39\,\mathrm{mol}$. Bakru jih pripade $0{,}850 \cdot 22{,}39 = 19{,}03\,\mathrm{mol}$.
4. $n(\mathrm{Cu}) = 19{,}03/2 = 9{,}51\,\mathrm{mol}$. V vodi ga je bilo $500 \cdot 0{,}0200 = 10{,}0\,\mathrm{mol}$, zato je rezultat mogoč.
5. $m = 9{,}514 \cdot 63{,}55 = 605\,\mathrm{g}$.
6. Ostane $10{,}0 - 9{,}514 = 0{,}486\,\mathrm{mol}$, to je $0{,}486/500 = 9{,}7 \cdot 10^{-4}\,\mathrm{mol/L}$ oziroma okoli $62\,\mathrm{mg/L}$.
7. Odgovor: dobijo približno $605\,\mathrm{g}$ bakra, v vodi ga ostane okoli $62\,\mathrm{mg/L}$. Za izpust je to še preveč, zato sledi dodatno čiščenje, na primer ionska izmenjava.

### Primer 3 (izpitna raven)

Laboratorij preverja srebrove elektrode za biosenzorje. Sestavijo člen $\mathrm{Ag\,|\,AgCl(s)\,|\,Cl^-\,||\,Ag^+\,|\,Ag}$. Levo je koncentracija $\mathrm{Cl^-}$ $0{,}100\,\mathrm{mol/L}$, desno je koncentracija $\mathrm{Ag^+}$ $0{,}0100\,\mathrm{mol/L}$. Pri $25\,^\circ\mathrm{C}$ izmerijo $E = 0{,}399\,\mathrm{V}$. Izračunaj topnostni produkt $\mathrm{AgCl}$ in standardni potencial para $\mathrm{AgCl/Ag}$. Koncentracije vzemi za aktivnosti.

**Podatki:** $E = 0{,}399\,\mathrm{V}$, $[\mathrm{Cl^-}] = 0{,}100\,\mathrm{mol/L}$ (levo), $[\mathrm{Ag^+}]_\mathrm{D} = 0{,}0100\,\mathrm{mol/L}$ (desno), $E^\circ(\mathrm{Ag^+/Ag}) = +0{,}80\,\mathrm{V}$, $T = 298\,\mathrm{K}$
**Iščemo:** $K_\mathrm{sp}(\mathrm{AgCl})$ in $E^\circ(\mathrm{AgCl/Ag})$

:::formula
$E = 0{,}0592\,\mathrm{V} \cdot \log\dfrac{[\mathrm{Ag^+}]_\mathrm{D}}{[\mathrm{Ag^+}]_\mathrm{L}}$

$K_\mathrm{sp} = [\mathrm{Ag^+}]_\mathrm{L}\,[\mathrm{Cl^-}]$
:::

**Rešitev:**

1. Obe elektrodi sta srebro v ravnotežju z ioni $\mathrm{Ag^+}$, zato gre za koncentracijski člen z $E^\circ = 0$ in $z = 1$. Levo je $\mathrm{Ag^+}$ zelo malo, kolikor ga dopušča obarjanje.
2. $\log\dfrac{[\mathrm{Ag^+}]_\mathrm{D}}{[\mathrm{Ag^+}]_\mathrm{L}} = \dfrac{0{,}399}{0{,}0592} = 6{,}74$.
3. $[\mathrm{Ag^+}]_\mathrm{L} = 0{,}0100 \cdot 10^{-6{,}74} = 1{,}82 \cdot 10^{-9}\,\mathrm{mol/L}$.
4. $K_\mathrm{sp} = 1{,}82 \cdot 10^{-9} \cdot 0{,}100 = 1{,}8 \cdot 10^{-10}$ (ravnotežje ob trdnem $\mathrm{AgCl}$).
5. Potencial para $\mathrm{AgCl/Ag}$ je potencial srebra, ko je $[\mathrm{Cl^-}] = 1\,\mathrm{mol/L}$. Tedaj je $[\mathrm{Ag^+}] = K_\mathrm{sp}$ in
 $E^\circ(\mathrm{AgCl/Ag}) = 0{,}80 + 0{,}0592 \cdot \log(1{,}8 \cdot 10^{-10}) = 0{,}22\,\mathrm{V}$.
6. Odgovor: $K_\mathrm{sp} \approx 1{,}8 \cdot 10^{-10}$ in $E^\circ(\mathrm{AgCl/Ag}) \approx +0{,}22\,\mathrm{V}$. Koncentracijo, ki je s tehtanjem ne bi zaznali, smo dobili iz napetosti, ki se zlahka izmeri.

### Primer 4 – zdaj ti

Elektrolizer z zelenim vodikom oskrbuje polnilnico avtobusov. Koliko električne energije porabi za $1{,}00\,\mathrm{kg}$ vodika pri napetosti celice $1{,}85\,\mathrm{V}$ in tokovnem izkoristku $100\,\%$?

**Podatki:** $m = 1{,}00\,\mathrm{kg}$, $M(\mathrm{H_2}) = 2{,}016\,\mathrm{g/mol}$, $U = 1{,}85\,\mathrm{V}$, $\varepsilon = 1$, termonevtralna napetost $1{,}48\,\mathrm{V}$, $F = 96\,485\,\mathrm{C/mol}$
**Iščemo:** energijo $W$ v $\mathrm{kWh}$ in izkoristek glede na entalpijo zgorevanja vodika

:::formula
$q = zF\,\dfrac{m}{M}, \qquad W = Uq$
:::

**Rešitev:**

1. $n(\mathrm{H_2}) = 1000/2{,}016 = 496{,}0\,\mathrm{mol}$; za vsako molekulo gresta $2$ elektrona.
2. $q = 2 \cdot 96\,485 \cdot 496{,}0 = 9{,}57 \cdot 10^7\,\mathrm{C}$.
3. Izračunaj energijo in jo pretvori ($1\,\mathrm{kWh} = 3{,}6 \cdot 10^6\,\mathrm{J}$), nato jo primerjaj z energijo pri termonevtralni napetosti.

:::premisli
Elektrolizer dela pri $1{,}85\,\mathrm{V}$ brez izgub toka; za $1{,}00\,\mathrm{kg}$ vodika potrebuje naboj $9{,}57 \cdot 10^7\,\mathrm{C}$. Koliko kilovatnih ur porabi in kolikšen je izkoristek glede na termonevtralno napetost $1{,}48\,\mathrm{V}$?
---
$W = 1{,}85 \cdot 9{,}57 \cdot 10^7 = 1{,}77 \cdot 10^8\,\mathrm{J}$, to je približno $49\,\mathrm{kWh}$.

Naboj je v obeh primerih enak, zato je izkoristek kar razmerje napetosti: $1{,}48/1{,}85 = 0{,}80$, torej $80\,\%$. Preostalih $20\,\%$ se sprosti kot toplota v celici. Črpalke, hlajenje in stiskanje vodika tu niso všteti.
:::

## Pogoste napake

- **»Anoda je negativna.«** To velja v galvanskem členu. Pri elektrolizi je anoda priključena na pozitivni pol vira. Zanesljivo je le pravilo oksidacija na anodi.
- **Predznak obrnemo dvakrat.** Kdor potencial anode najprej obrne in ga nato še odšteje, za $\mathrm{Zn/Fe}$ dobi $-0{,}44 - 0{,}76 = -1{,}20\,\mathrm{V}$. Uporabi redukcijska potenciala in odštej enkrat.
- **Množenje $E^\circ$ s koeficientom.** Pri $\mathrm{2\,Ag^+ + 2\,e^- \to 2\,Ag}$ se podvojita $\Delta_\mathrm{r}G^\circ$ in $z$, njuno razmerje pa ostane enako, zato je $E^\circ$ še vedno $0{,}80\,\mathrm{V}$.
- **»V ravnotežju je $E^\circ = 0$.«** Nič je $E$. Standardna napetost je pri dani temperaturi konstanta reakcije in je povezana s $K$.
- **Večja napetost naj bi pomenila več produkta.** Maso določa naboj. Napetost odloča, ali reakcija steče in koliko energije plačamo; tok poveča le posredno.

## Povzetek

- **Anoda** je kraj oksidacije, **katoda** kraj redukcije, v členu in pri elektrolizi.
- **Standardna napetost:** oba potenciala sta redukcijska.

$$E^\circ_{\text{člena}} = E^\circ_{\text{katode}} - E^\circ_{\text{anode}}$$

- **Energija:** $\Delta_\mathrm{r}G = -zFE$; pri $E > 0$ je reakcija spontana.
- **Nernstova enačba** pri $25\,^\circ\mathrm{C}$:

$$E = E^\circ - \frac{0{,}0592\,\mathrm{V}}{z}\log Q_\mathrm{r}$$

- **Ravnotežje:** $E = 0$ in $\log K = zE^\circ/0{,}0592\,\mathrm{V}$.
- **Koncentracijski člen** ima $E^\circ = 0$; pri kovini v raztopini njenih ionov je anoda v bolj razredčeni raztopini.
- **Elektroliza** potrebuje reverzibilno napetost, prenapetosti in $IR_\Omega$.
- **Faradayev zakon** (tokovni izkoristek $\varepsilon$):

$$m = \varepsilon\,\frac{I\,t\,M}{z\,F}$$

## Za izpit

Znati moraš povedati:

- definicije anode, katode, galvanskega člena, elektrolizne celice in standardnega elektrodnega potenciala;
- izpeljavo $\Delta_\mathrm{r}G = -zFE$ in temperaturne odvisnosti napetosti;
- Nernstovo enačbo s pogoji in izpeljavo ter zvezo med $E^\circ$ in $K$;
- zakaj ima koncentracijski člen napetost, čeprav je $E^\circ = 0$;
- iz česa je sestavljena napetost pri elektrolizi in kaj je prenapetost;
- Faradayev zakon s tokovnim izkoristkom.

### Naloga 1

Gorivna celica v hišnem sistemu za shranjevanje energije deluje po reakciji $\mathrm{H_2(g) + \tfrac12\,O_2(g) \to H_2O(l)}$. Pri $25\,^\circ\mathrm{C}$ je $\Delta_\mathrm{r}H^\circ = -285{,}83\,\mathrm{kJ/mol}$ in $\Delta_\mathrm{r}S^\circ = -163{,}34\,\mathrm{J\,mol^{-1}\,K^{-1}}$; vzemi, da se med $25$ in $80\,^\circ\mathrm{C}$ ne spreminjata. a) Izračunaj $E^\circ$ pri $25$ in $80\,^\circ\mathrm{C}$. b) Kolikšna je napetost brez toka pri $80\,^\circ\mathrm{C}$, če je $p(\mathrm{H_2}) = 2{,}00\,\mathrm{bar}$ in $p(\mathrm{O_2}) = 0{,}42\,\mathrm{bar}$? c) Pri obremenitvi daje celica $100\,\mathrm{A}$ pri $0{,}70\,\mathrm{V}$. Koliko vodika porabi na uro, kolikšni sta električna moč in toplota, ki jo je treba odvajati?

**Rešitev:**

1. a) Pri $298{,}15\,\mathrm{K}$: $\Delta_\mathrm{r}G^\circ = -285\,830 + 298{,}15 \cdot 163{,}34 = -237\,130\,\mathrm{J/mol}$, $z = 2$.
2. $E^\circ = \dfrac{237\,130}{2 \cdot 96\,485} = 1{,}229\,\mathrm{V}$.
3. Pri $353{,}15\,\mathrm{K}$: $\Delta_\mathrm{r}G^\circ = -285\,830 + 353{,}15 \cdot 163{,}34 = -228\,146\,\mathrm{J/mol}$.
4. $E^\circ = \dfrac{228\,146}{2 \cdot 96\,485} = 1{,}182\,\mathrm{V}$.
5. b) Tekoča voda šteje $1$, zato je $Q_\mathrm{r} = \dfrac{1}{2{,}00 \cdot \sqrt{0{,}42}} = 0{,}7715$. Faktor $0{,}0592$ pri $80\,^\circ\mathrm{C}$ ne velja, računamo z $RT/(zF)$:
 $\dfrac{RT}{zF} = \dfrac{8{,}314 \cdot 353{,}15}{2 \cdot 96\,485} = 0{,}01522\,\mathrm{V}$.
6. $E = 1{,}182 - 0{,}01522 \cdot \ln 0{,}7715 = 1{,}186\,\mathrm{V}$. Tlak napetost dvigne le za okoli $4\,\mathrm{mV}$.
7. c) $n(\mathrm{H_2}) = \dfrac{100 \cdot 3600}{2 \cdot 96\,485} = 1{,}866\,\mathrm{mol}$ na uro, to je $1{,}866 \cdot 2{,}016 = 3{,}76\,\mathrm{g}$ na uro.
8. Električna moč: $0{,}70 \cdot 100 = 70\,\mathrm{W}$. Vsa sproščena entalpija na sekundo: $\dfrac{1{,}866 \cdot 285\,830}{3600} = 148\,\mathrm{W}$. Toplota: $148 - 70 = 78\,\mathrm{W}$.
9. Odgovor: $E^\circ$ je $1{,}229$ oziroma $1{,}182\,\mathrm{V}$, napetost brez toka $1{,}186\,\mathrm{V}$; celica porabi $3{,}76\,\mathrm{g}$ vodika na uro, odda $70\,\mathrm{W}$ elektrike in okoli $78\,\mathrm{W}$ toplote, ki lahko ogreva vodo v hiši.

### Naloga 2

a) Izpelji Nernstovo enačbo iz $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q_\mathrm{r}$. b) Dokaži, da se napetost $E$ ne spremeni, če celično reakcijo pomnožimo s številom $k > 0$, čeprav se $Q_\mathrm{r}$ spremeni. c) Za člen $\mathrm{M\,|\,M}^{z+}(c_1)\,||\,\mathrm{M}^{z+}(c_2)\,|\,\mathrm{M}$ izpelji napetost in utemelji, kdaj je leva elektroda anoda. d) Utemelji, ali drži: »Člen, ki je dosegel ravnotežje, ima $E^\circ = 0$.«

**Rešitev:**

1. a) Vstavimo $\Delta_\mathrm{r}G = -zFE$ in $\Delta_\mathrm{r}G^\circ = -zFE^\circ$: $-zFE = -zFE^\circ + RT\ln Q_\mathrm{r}$. Delimo z $-zF$ in dobimo $E = E^\circ - \frac{RT}{zF}\ln Q_\mathrm{r}$.
2. b) Vsi koeficienti so $k$-krat večji, zato je novi kvocient $Q_\mathrm{r}^k$, število elektronov $kz$, standardna napetost pa enaka, ker je $E^\circ = -k\Delta_\mathrm{r}G^\circ/(kzF)$.
3. Popravek je $\dfrac{RT}{kzF}\ln Q_\mathrm{r}^k = \dfrac{RT}{kzF} \cdot k\ln Q_\mathrm{r} = \dfrac{RT}{zF}\ln Q_\mathrm{r}$. Oba člena sta nespremenjena, torej tudi $E$.
4. c) Anoda levo: $\mathrm{M \to M}^{z+}(c_1) + z\,\mathrm{e^-}$, katoda desno: $\mathrm{M}^{z+}(c_2) + z\,\mathrm{e^-} \to \mathrm{M}$. Skupaj $\mathrm{M}^{z+}(c_2) \to \mathrm{M}^{z+}(c_1)$, $Q_\mathrm{r} = c_1/c_2$.
5. Elektrodi sta enaki, zato je $E^\circ = 0$ in $E = \dfrac{RT}{zF}\ln\dfrac{c_2}{c_1}$. Reakcija spontano teče v zapisani smeri, ko je $E > 0$, torej ko je $c_1 < c_2$: anoda je v bolj razredčeni raztopini.
6. d) Ne drži. V ravnotežju je $\Delta_\mathrm{r}G = 0$, zato je $E = 0$ in $Q_\mathrm{r} = K$. Iz tega sledi $E^\circ = \frac{RT}{zF}\ln K$, kar je nič le v posebnem primeru $K = 1$.

### Naloga 3

Odpadna kopel ($200\,\mathrm{L}$, $25\,^\circ\mathrm{C}$) vsebuje $\mathrm{Cu^{2+}}$ in $\mathrm{Ni^{2+}}$, vsakega $0{,}050\,\mathrm{mol/L}$, sulfat in kislino; pH ves čas vzdržujejo pri $1{,}00$. Na inertni anodi nastaja kisik pri $1\,\mathrm{bar}$. Potenciale vzemi z lestvice v razdelku 2, koncentracije za aktivnosti. a) Kolikšna je najmanjša napetost, pri kateri se začne izločati baker? b) Kolikšen je ravnotežni potencial bakrove elektrode, ko je izločenega $99{,}99\,\%$ bakra, in ali se tedaj že lahko izloča nikelj? c) Ali lahko pri tem pH nikelj izločimo brez termodinamsko možnega razvijanja vodika ($1\,\mathrm{bar}$)? d) Kako dolgo traja izločanje bakra pri $200\,\mathrm{A}$ in tokovnem izkoristku $90\,\%$?

**Rešitev:**

1. a) Katoda na začetku: $E(\mathrm{Cu}) = 0{,}34 + \dfrac{0{,}0592}{2}\log 0{,}050 = 0{,}301\,\mathrm{V}$.
2. Anoda: za $\mathrm{O_2 + 4\,H^+ + 4\,e^- \rightleftharpoons 2\,H_2O}$ je $z = 4$ in $Q_\mathrm{r} = 1/[\mathrm{H^+}]^4$, zato je $E = 1{,}23 - 0{,}0592 \cdot \mathrm{pH} = 1{,}171\,\mathrm{V}$.
3. Najmanjša napetost: $1{,}171 - 0{,}301 = 0{,}87\,\mathrm{V}$. Dejanska je večja zaradi prenapetosti in upornosti.
4. b) Ostane $0{,}050 \cdot 10^{-4} = 5{,}0 \cdot 10^{-6}\,\mathrm{mol/L}$: $E(\mathrm{Cu}) = 0{,}34 + \dfrac{0{,}0592}{2}\log(5{,}0 \cdot 10^{-6}) = 0{,}183\,\mathrm{V}$.
5. Nikelj: $E(\mathrm{Ni}) = -0{,}26 + \dfrac{0{,}0592}{2}\log 0{,}050 = -0{,}299\,\mathrm{V}$. Katoda pri $0{,}18\,\mathrm{V}$ je skoraj $0{,}5\,\mathrm{V}$ višje, zato se nikelj ne izloča. Ločitev je mogoča, če potencial katode nadzorujemo med tema vrednostma.
6. c) Vodik: $E(\mathrm{H^+/H_2}) = -0{,}0592 \cdot 1{,}00 = -0{,}059\,\mathrm{V}$. To je višje od $-0{,}299\,\mathrm{V}$, zato je pri potencialu za nikelj razvijanje vodika že termodinamsko mogoče. V kolikšni meri res poteka, določa prenapetost; z višjim pH se potencial vodika zniža.
7. d) $n(\mathrm{Cu}) = 200 \cdot 0{,}050 = 10{,}0\,\mathrm{mol}$ (razlika do $99{,}99\,\%$ je zanemarljiva).
8. $t = \dfrac{2 \cdot 96\,485 \cdot 10{,}0}{0{,}90 \cdot 200} = 10\,721\,\mathrm{s}$, kar je približno $2{,}98\,\mathrm{h}$.
9. Odgovor: potrebujemo vsaj $0{,}87\,\mathrm{V}$; baker se skoraj ves izloči pred nikljem; pri $\mathrm{pH} = 1$ nikelj spremlja možnost razvijanja vodika; izločanje bakra traja okoli $3$ ure. Proti koncu bi moral obrat tok zmanjšati, ker dotok redkih ionov $\mathrm{Cu^{2+}}$ do katode omejuje hitrost.

## Drugače: Z analogijo

**Črpalna elektrarna.** Zgornje in spodnje jezero sta elektrodi, višinska razlika je napetost, prostornina vode je naboj. Ko voda teče navzdol skozi turbino, imamo galvanski člen; ko jo črpalka potiska nazaj, elektrolizo. Energija je višina krat količina vode, tako kot je $W = Uq$. Večje jezero ne pomeni večje višine, zato velika baterija iste vrste nima večje napetosti.

**Gladini se približujeta.** Med praznjenjem zgornja gladina pada, spodnja raste. Razlika se manjša in ko je nič, turbina obstane. To je Nernstova enačba v sliki: $E^\circ$ je dogovorjena začetna razlika, popravek s $Q_\mathrm{r}$ opiše, kako daleč smo že od nje. Primerjava ima mejo: gladina pada enakomerno z iztočeno vodo, napetost pa logaritemsko, zato ostane dolgo skoraj enaka in se na koncu hitro zniža.

**Trenje v ceveh.** Črpalka mora vodo dvigniti višje, kot je jezero, ker premaguje še upor. Turbina iz istega razloga dobi manj od polne višine. Prenapetosti in $IR_\Omega$ zato elektrolizi napetost dodajo, členu pa jo vzamejo.

## Drugače: Uporaba v stroki

**Energetika.** Razlika med $1{,}23$ in dejanskimi $1{,}7$ do $2{,}0\,\mathrm{V}$ je denar: vsaka desetinka volta pomeni okoli $2{,}7\,\mathrm{kWh}$ več za kilogram vodika. Katalizatorji zmanjšujejo prenapetost, tanke membrane upornost. Višja temperatura pomaga dvojno, ker zniža tudi reverzibilno napetost.

**Kemijsko inženirstvo.** Kloralkalna elektroliza $\mathrm{2\,NaCl + 2\,H_2O \to Cl_2 + H_2 + 2\,NaOH}$ potrebuje za kilogram klora $2F \cdot 1000/70{,}90 = 2{,}72 \cdot 10^6\,\mathrm{C}$. Pri približno $3\,\mathrm{V}$ je to okoli $2{,}3\,\mathrm{kWh}$.

**Inženirstvo materialov.** Pri eloksiranju je aluminij anoda in na njem zraste zaščitna plast $\mathrm{Al_2O_3}$. Galvanske kovinske prevleke nastajajo na katodi, njihovo povprečno debelino nastavijo z nabojem. Načrtovalec konstrukcije se izogiba stiku dveh kovin z zelo različnima potencialoma v vlagi, še posebej majhni anodi ob veliki katodi.

**Laboratorijska biomedicina in farmacija.** V merilniku glukoze encim iz molekule glukoze prenese dva elektrona na elektrodo, iz naboja ali toka pa naprava določi koncentracijo: $1\,\mathrm{nmol}$ glukoze ustreza $2 \cdot 10^{-9} \cdot 96\,485 = 1{,}93 \cdot 10^{-4}\,\mathrm{C}$. Srčne spodbujevalnike pogosto napaja litijeva baterija; za zmogljivost $1\,\mathrm{Ah}$ po Faradayevem zakonu zadošča $3600 \cdot 6{,}94/96\,485 = 0{,}26\,\mathrm{g}$ litija.

## Preveri se

? V elektrolizerju za vodo se na eni od elektrod razvija kisik. Katera elektroda je to in na kateri pol vira je priključena?
- anoda, na negativni pol
~ Ime je pravo, predznak pa si prenesel iz galvanskega člena. Vir mora vodi elektrone odvzemati, to pa naredi pozitivni pol.
- katoda, na pozitivni pol
~ Pol je pravi, vendar kisik nastane z oksidacijo vode, oksidacija pa po definiciji poteka na anodi.
+ anoda, na pozitivni pol
- katoda, na negativni pol
~ To je elektroda, na kateri nastaja vodik: tam ioni $\mathrm{H^+}$ elektrone sprejemajo.
> $\mathrm{2\,H_2O \to O_2 + 4\,H^+ + 4\,e^-}$ je oksidacija, torej anoda. Elektroni odtekajo proti pozitivnemu polu vira.

? Razvrsti kovine od najmočnejšega do najšibkejšega reducenta v standardnem stanju. Pomagaj si z lestvico potencialov.
1. cink
2. železo
3. nikelj
4. baker
5. srebro
> Nižji redukcijski potencial pomeni, da kovina laže odda elektrone: $-0{,}76$; $-0{,}44$; $-0{,}26$; $+0{,}34$; $+0{,}80\,\mathrm{V}$.

? Člen $\mathrm{Cu\,|\,Cu^{2+}}(0{,}010\,\mathrm{M})\,||\,\mathrm{Cu^{2+}}(0{,}10\,\mathrm{M})\,|\,\mathrm{Cu}$ ima majhno napetost. Kaj se zgodi, če v **levo** raztopino dodaš snov, ki ione $\mathrm{Cu^{2+}}$ močno veže v kompleks?
+ Napetost se poveča.
- Napetost se zmanjša.
~ Manj ionov ne pomeni manjše napetosti. Šteje razmerje koncentracij in to se je s tem povečalo.
- Napetost ostane enaka, ker je $E^\circ = 0$.
~ $E^\circ$ res ostane nič, dejanska napetost pa je $E = \frac{0{,}0592}{2}\log(c_2/c_1)$ in je odvisna od koncentracij.
- Člen neha delovati, ker sta elektrodi enaki.
~ Enaki elektrodi sta značilnost koncentracijskega člena. Poganja ga razlika v koncentraciji, ne razlika v kovini.
> Prostih ionov $\mathrm{Cu^{2+}}$ je levo manj, $c_2/c_1$ naraste in z njim $E$. Baker na levi se še laže raztaplja.

? Graf kaže napetost nekega člena pri $25\,^\circ\mathrm{C}$ v odvisnosti od $\log Q_\mathrm{r}$. Koliko elektronov $z$ se prenese v celični reakciji?
:::risba graf
opis: Padajoča premica napetosti E v voltih v odvisnosti od desetiškega logaritma reakcijskega kvocienta. Gre skozi točki (0; 0,60) in (20; 0,304).
x: 0 .. 40 | 10 | log Q
y: 0 .. 0,8 | 0,2 | E / V
f: 0,6 - 0,0148*x | modra debelo
točka: 0; 0,6 | (0; 0,60) | desno nad
točka: 20; 0,304 | (20; 0,304) | desno nad
:::
= 4 | 0
~ 2 | Naklon je $-0{,}0148\,\mathrm{V}$; pri $z = 2$ bi bil dvakrat bolj strm, $-0{,}0296\,\mathrm{V}$.
~ 1 | Pri $z = 1$ bi napetost na dekado padla za $0{,}0592\,\mathrm{V}$. Izračunaj, za koliko pade tu.
> Naklon je $(0{,}304 - 0{,}60)/20 = -0{,}0148\,\mathrm{V}$. Ker je enak $-0{,}0592\,\mathrm{V}/z$, je $z = 0{,}0592/0{,}0148 = 4$.

? Cinkova anoda na podvodnem cevovodu $30$ dni oddaja stalen tok $0{,}50\,\mathrm{A}$. Koliko gramov cinka se pri tem raztopi, če gre ves naboj za reakcijo $\mathrm{Zn \to Zn^{2+} + 2\,e^-}$? ($M = 65{,}38\,\mathrm{g/mol}$, $F = 96\,485\,\mathrm{C/mol}$)
= 439 g | 2
~ 878 | Pozabil si deliti z $z = 2$: vsak atom cinka odda dva elektrona.
~ 18,3 | Dneve si pretvoril v sekunde, kot da bi imeli po eno uro. Dan ima $24 \cdot 3600\,\mathrm{s}$.
> $q = 0{,}50 \cdot 30 \cdot 86\,400 = 1{,}296 \cdot 10^6\,\mathrm{C}$, $n(\mathrm{e^-}) = 13{,}43\,\mathrm{mol}$, $n(\mathrm{Zn}) = 6{,}716\,\mathrm{mol}$, $m = 439\,\mathrm{g}$.

<<RACUN
vrednost: 237100/(2*96485) | 1.23
vrednost: 285800/(2*96485) | 1.48
vrednost: 2*96485*0.32 | 61750.4
vrednost: 2*0.32/0.0592 | 10.8
vrednost: 150*4*3600/96485 | 22.39
vrednost: 0.85*150*4*3600*63.55/(2*96485) | 605
vrednost: (10-9.514)/500*63.55*1000 | 61.8
vrednost: 0.399/0.0592 | 6.74
vrednost: 0.01*10^(-6.74)*0.1 | 1.82*10^(-10)
vrednost: 0.80+0.0592*ln(1.8*10^(-10))/ln(10) | 0.22
vrednost: 1.85*2*96485*1000/2.016/3600000 | 49.2
vrednost: (285830-298.15*163.34)/(2*96485) | 1.229
vrednost: (285830-353.15*163.34)/(2*96485) | 1.182
vrednost: 1.182+8.314*353.15/(2*96485)*ln(2*sqrt(0.42)) | 1.186
vrednost: 100*3600/(2*96485)*2.016 | 3.76
vrednost: 1.866*285830/3600-70 | 78
vrednost: 0.34+0.0592/2*ln(0.05)/ln(10) | 0.301
vrednost: 1.23-0.0592-0.301 | 0.87
vrednost: 0.34+0.0592/2*ln(5*10^(-6))/ln(10) | 0.183
vrednost: -0.26+0.0592/2*ln(0.05)/ln(10) | -0.299
vrednost: 2*96485*10/(0.9*200) | 10720.6
vrednost: 0.5*30*86400*65.38/(2*96485) | 439
kemija: 2 NaCl + 2 H2O -> Cl2 + H2 + 2 NaOH
>>

:::simboli
E | napetost člena (elektrodni potencial) | E = E^\circ - \frac{RT}{zF}\ln Q_\mathrm{r} | V | E° standardna; E°(člena) = E°(katode) − E°(anode)
E_{\mathrm{rev}} | reverzibilna napetost | | V | pri danih koncentracijah
\Delta_\mathrm{r} | sprememba pri reakciji (reakcijska količina) | | | na mol zapisane reakcije
G | Gibbsova energija | | J/mol | ΔᵣG = −zFE
S | entropija | | J\,mol^{-1}\,K^{-1}
z | število prenesenih elektronov | | –
F | Faradayeva konstanta | | C/mol | $96\,485$
R | splošna plinska konstanta | | J\,mol^{-1}\,K^{-1} | $8{,}314$
T | absolutna temperatura | | K
p | tlak | | bar
Q_\mathrm{r} | reakcijski kvocient | | – | zapisan z aktivnostmi
K | konstanta ravnotežja | \log K = \frac{zE^\circ}{0{,}0592\,\mathrm{V}} | –
c_1, c_2 | koncentraciji v levem in desnem polčlenu | | mol/L
U | napetost na celici, skozi katero teče tok | U = E_{\mathrm{rev}} + \eta_\mathrm{a} + \eta_\mathrm{k} + IR_\Omega | V
\eta_\mathrm{a} | velikost anodne prenapetosti | | V
\eta_\mathrm{k} | velikost katodne prenapetosti | | V
R_\Omega | notranja upornost celice | | \Omega
I | električni tok | | A
t | čas | | s
q | naboj | q = It | C
W | električna energija | W = Uq | J
\varepsilon | tokovni izkoristek | | – | delež naboja za želeno reakcijo
m | masa produkta | m = \varepsilon\frac{ItM}{zF} | g
M | molska masa | | g/mol
n | množina snovi | n = \frac{m}{M} | mol
V | prostornina raztopine | | L
c_0 | začetna koncentracija | | mol/L
K_\mathrm{sp} | topnostni produkt | | –
:::
