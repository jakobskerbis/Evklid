---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Študenta energetike načrtujeta hranilnik za sončno elektrarno. Poleti bi z viškom elektrike razkrojila vodo, pozimi bi vodik v gorivni celici pretvorila nazaj. Eden je prepričan: »Obe napravi delata z isto reakcijo pri $1{,}23\,\mathrm{V}$. Noter $1{,}23$, ven $1{,}23$, torej izgub skoraj ni.«

Podatki s tipskih ploščic pravijo drugače. Celica elektrolizerja potrebuje okoli $1{,}9\,\mathrm{V}$, celica gorivnega člena pri obremenitvi vrne okoli $0{,}65\,\mathrm{V}$. Kam izgine razlika in kaj sploh pomeni številka $1{,}23\,\mathrm{V}$?

Odgovor zahteva dva para nasprotij: reakcija v čaši proti reakciji v členu in člen proti elektrolizi. Iz istih enačb potem izračunaš topnostni produkt soli, aktivnostni koeficient kisline, zmogljivost baterije in račun za elektriko v tovarni aluminija.

## Razlaga

**1. Čaša proti členu.** Cinkov prah stresemo v raztopino $\mathrm{CuSO_4}$. Modra barva izginja, izloča se baker, raztopina se močno segreje. Potem enako reakcijo izvedemo v dveh ločenih posodah:

$$\mathrm{Zn + Cu^{2+} \to Zn^{2+} + Cu}$$

| na $1\,\mathrm{mol}$ Zn (standardno, $25\,^\circ\mathrm{C}$) | v čaši | v členu (skoraj brez toka) |
|---|---|---|
| električno delo | $0$ | $212\,\mathrm{kJ}$ |
| oddana toplota | $219\,\mathrm{kJ}$ | $7\,\mathrm{kJ}$ |

Snovi in razlika entalpij so enake, razlikuje se pot elektronov. V čaši skočijo naravnost s cinka na ion $\mathrm{Cu^{2+}}$. V členu morajo skozi žico in na poti lahko poganjajo motor. Členu iz cinka in bakra pravimo **Daniellov člen**.

**Definicija.** **Galvanski člen** je naprava, v kateri spontana redoks reakcija poteka na dveh prostorsko ločenih elektrodah in daje električni tok. Sestavljajo ga:

- **anoda**, elektroda, na kateri poteka oksidacija;
- **katoda**, elektroda, na kateri poteka redukcija;
- **elektrolit** ob vsaki elektrodi, ki prevaja z ioni;
- **solni most** ali membrana, ki sklene krog z ioni in prepreči mešanje raztopin;
- zunanji vodnik, po katerem gredo elektroni od anode h katodi.

:::risba skica
opis: Galvanski člen iz cinka in bakra. Levo je posoda s cinkovo elektrodo (anoda, negativni pol) v raztopini Zn²⁺, desno posoda z bakrovo elektrodo (katoda, pozitivni pol) v raztopini Cu²⁺. Elektrodi povezuje žica z voltmetrom, elektroni gredo po njej z leve na desno. Raztopini povezuje solni most; anioni gredo po njem proti levi, kationi proti desni.
območje: 0; 0 .. 16; 10,5
enota: 19
pravokotnik: 1; 0,8 .. 6,5; 5,2 | siva
pravokotnik: 9,5; 0,8 .. 15; 5,2 | siva
pravokotnik: 2; 1,6 .. 2,8; 7,4 | modra
pravokotnik: 13,2; 1,6 .. 14; 7,4 | oranžna
črta: 2,4; 7,4 -> 2,4; 9,2 -> 7; 9,2
črta: 9; 9,2 -> 13,6; 9,2 -> 13,6; 7,4
krog: 8; 9,2 | 1 | siva
napis: 8; 9,2 | V
puščica: 3,4; 9,7 -> 6; 9,7 | e⁻ | nad
črta: 5; 2,6 -> 5; 6,6 -> 11; 6,6 -> 11; 2,6 | debelo | siva
puščica: 9,2; 6 -> 7; 6 | anioni | pod
puščica: 8,4; 7,2 -> 10,4; 7,2 | kationi | nad
napis: 3,8; 1,4 | Zn²⁺
napis: 12; 1,4 | Cu²⁺
napis: 0,9; 6,4 | Zn –
napis: 15; 6,4 | Cu +
napis: 3,7; 0,3 | anoda | sredina | siva
napis: 12,3; 0,3 | katoda | sredina | siva
podnapis: Elektroni gredo po žici, ioni po solnem mostu.
:::

Ob anodi nastajajo kationi, zato most tja dovaja anione. Brez njega bi se raztopini v hipu naelektrili in tok bi se ustavil.

**Zapis člena.** Anoda je levo, katoda desno, $|$ je meja med fazama, $||$ solni most: $\mathrm{Zn\,|\,Zn^{2+}\,||\,Cu^{2+}\,|\,Cu}$. Polčleni so več vrst:

| polčlen | primer zapisa |
|---|---|
| kovina in njen ion | $\mathrm{Cu^{2+}\,|\,Cu}$ |
| plinski | $\mathrm{H^+\,|\,H_2\,|\,Pt}$ |
| redoks par v raztopini | $\mathrm{Fe^{3+}, Fe^{2+}\,|\,Pt}$ |
| kovina in težko topna sol | $\mathrm{Cl^-\,|\,AgCl\,|\,Ag}$ |

Platina v plinskem in redoks polčlenu samo prevaja in katalizira.

**2. Standardna celična napetost.** Potenciala ene same elektrode ne moremo izmeriti, voltmeter vedno pokaže razliko. Zato vse primerjamo s **standardno vodikovo elektrodo**: platino v raztopini z $a(\mathrm{H^+}) = 1$ obliva vodik pri $1\,\mathrm{bar}$. Po dogovoru ji pripišemo $E^\circ = 0$. **Standardna celična napetost** je napetost člena brez toka, ko imajo vse snovi aktivnost $1$:

$$E^\circ = E^\circ_\text{katode} - E^\circ_\text{anode}$$

Oba potenciala vzamemo za zapis v smeri *redukcije*. Potrebovali bomo tele vrednosti:

| redukcija | $E^\circ$ [V] |
|---|---|
| $\mathrm{O_2 + 4\,H^+ + 4\,e^- \to 2\,H_2O}$ | $+1{,}23$ |
| $\mathrm{Ag^+ + e^- \to Ag}$ | $+0{,}80$ |
| $\mathrm{O_2 + 2\,H_2O + 4\,e^- \to 4\,OH^-}$ | $+0{,}40$ |
| $\mathrm{Cu^{2+} + 2\,e^- \to Cu}$ | $+0{,}34$ |
| $\mathrm{AgCl + e^- \to Ag + Cl^-}$ | $+0{,}22$ |
| $\mathrm{Zn^{2+} + 2\,e^- \to Zn}$ | $-0{,}76$ |
| $\mathrm{Na^+ + e^- \to Na}$ | $-2{,}71$ |

**Izrek.** Pri stalnih $T$ in $p$ ter reverzibilnem delovanju (tok gre proti nič) velja

$$\Delta_\mathrm{r}G = -zFE$$

kjer je $z$ število izmenjanih elektronov v zapisani reakciji, $F = 96\,485\,\mathrm{C/mol}$.

**Dokaz.** Pri stalnih $T$ in $p$ je $-\Delta_\mathrm{r}G$ največje neekspanzijsko delo na mol reakcije, doseženo pri reverzibilni poti. Tu je to delo električno: skozi napetost $E$ steče naboj $zF$, člen opravi delo $zFE$. Torej je $-\Delta_\mathrm{r}G = zFE$. $\blacksquare$

Preverimo na tabeli iz točke 1. Daniellov člen ima $E^\circ = 0{,}34 - (-0{,}76) = 1{,}10\,\mathrm{V}$ in $z = 2$, zato da na mol cinka delo
$$zFE^\circ = 2 \cdot 96\,485 \cdot 1{,}10 = 212\,000\,\mathrm{J} = 212\,\mathrm{kJ}$$

Reakcija v zapisani smeri je spontana natanko tedaj, ko je $E > 0$. Če enačbo pomnožimo z $2$, se podvojita $\Delta_\mathrm{r}G$ in $z$, $E$ pa ostane. Ko teče tok, delovanje ni več reverzibilno in opravljeno delo je manjše od $zFE$.

**3. Standardni proti dejanskemu: Nernstova enačba.** Med praznjenjem se koncentracije spreminjajo, $E^\circ$ pa ne. Iz $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$ z vstavljanjem $\Delta_\mathrm{r}G = -zFE$ in deljenjem z $-zF$ dobimo **Nernstovo enačbo**:

$$E = E^\circ - \frac{RT}{zF}\ln Q$$

Pri $25\,^\circ\mathrm{C}$:

$$E = E^\circ - \frac{0{,}0592\,\mathrm{V}}{z}\log Q$$

$Q$ je reakcijski kvocient, zapisan z **aktivnostmi**. Za ion je $a = \gamma c/c^\circ$ s $c^\circ = 1\,\mathrm{mol/L}$; aktivnostni koeficient $\gamma$ gre v zelo razredčeni raztopini proti $1$. Za plin vzamemo $p/p^\circ$ s $p^\circ = 1\,\mathrm{bar}$, za čisto trdno snov in topilo $1$. Enačba velja brez toka in z zanemarljivim potencialom na stiku raztopin.

Uporabna je tudi za en polčlen, zapisan kot redukcija. Kisikova elektroda pri $p(\mathrm{O_2}) = 1\,\mathrm{bar}$ ima potencial $E = 1{,}23\,\mathrm{V} - 0{,}0592\,\mathrm{V} \cdot \mathrm{pH}$. Pri vodikovi je odvisnost od pH enaka, zato se v razliki izniči: napetost člena vodik–kisik od pH ni odvisna.

V ravnotežju sta $E = 0$ in $Q = K$, zato je

$$\log K = \frac{zE^\circ}{0{,}0592\,\mathrm{V}}$$

:::premisli
Obe elektrodi sta bakreni, v levi posodi je $0{,}010\,\mathrm{mol/L}$ $\mathrm{Cu^{2+}}$, v desni $1{,}0\,\mathrm{mol/L}$. $E^\circ$ je $0$. Napovej: ali voltmeter pokaže nič? Katera elektroda se tanjša?
---
Ne pokaže nič, ampak $0{,}059\,\mathrm{V}$. Narava izenačuje koncentraciji: v razredčeni raztopini se baker raztaplja (leva elektroda je anoda in se tanjša), v koncentrirani se izloča. Ker je $Q = 0{,}010/1{,}0$, je $\log Q = -2$ in
$$E = 0 - 0{,}0296 \cdot (-2) = 0{,}059\,\mathrm{V}$$
:::

Takemu členu pravimo **koncentracijski člen**. Poganja ga samo razlika koncentracij.

**4. Kaj pove temperatura.** Ker je $\Delta_\mathrm{r}S = -(\partial \Delta_\mathrm{r}G/\partial T)_p$, sledi z vstavljanjem $\Delta_\mathrm{r}G = -zFE$:

$$\Delta_\mathrm{r}S = zF\left(\frac{\partial E}{\partial T}\right)_p$$

Nato je $\Delta_\mathrm{r}H = \Delta_\mathrm{r}G + T\Delta_\mathrm{r}S$. Z voltmetrom in termometrom torej določimo $\Delta_\mathrm{r}G$, $\Delta_\mathrm{r}S$ in $\Delta_\mathrm{r}H$ brez kalorimetra. Pri nastanku tekoče vode iz plinov je $\Delta_\mathrm{r}S^\circ = -163{,}3\,\mathrm{J/(mol\,K)}$, zato $E^\circ$ pada za $0{,}85\,\mathrm{mV}$ na kelvin.

**5. Člen proti elektrolizi.** **Elektroliza** je redoks reakcija, ki jo v nespontano smer poganja zunanji vir napetosti.

| | galvanski člen | elektroliza |
|---|---|---|
| $\Delta_\mathrm{r}G$ reakcije | $< 0$ | $> 0$ |
| energija | kemijska → električna | električna → kemijska |
| anoda (oksidacija) | negativni pol | pozitivni pol |
| katoda (redukcija) | pozitivni pol | negativni pol |

Oksidacija ostane na anodi v obeh. Obrne se le predznak pola, ker elektrone zdaj z anode vleče vir.

Člen lahko z dovolj močnim virom tudi obrnemo. V skici povečuj $U$ od $0$ prek $1{,}10\,\mathrm{V}$ in spremljaj cinkovo elektrodo; najprej napovej, kdaj postane katoda.

:::skica clen-in-elektroliza/obrat
opis: Interaktivna skica. Člen cink–baker z napetostjo 1,10 V je vezan nasproti nastavljivemu viru, na začetku je U = 0,60 V. Učenec spreminja U: pod 1,10 V je cink anoda in se tanjša, pri 1,10 V tok ne teče, nad 1,10 V je cink katoda in se debeli. Pri 0 V gre vseh 219 kJ na mol cinka v toploto, pri 1,10 V je delo 212 kJ in toplota 7 kJ.
:::

:::premisli
Skozi vodno raztopino $\mathrm{NaCl}$ poženemo tok. Kaj pričakuješ na katodi: natrij ali kaj drugega? Pomisli, kaj vse je v raztopini.
---
Vodik. Voda se reducira ($\mathrm{2\,H_2O + 2\,e^- \to H_2 + 2\,OH^-}$) pri precej višjem potencialu kot $\mathrm{Na^+}$: pri pH $7$ je to $-0{,}41\,\mathrm{V}$ proti $-2{,}71\,\mathrm{V}$. Za natrij moraš elektrolizirati *talino*, v kateri vode ni.
:::

Splošno: na katodi se najprej reducira snov z najvišjim potencialom, na anodi se oksidira snov z najnižjim. V vodnih raztopinah zato vedno tekmuje voda. Iz njih ne dobimo $\mathrm{Na}$, $\mathrm{Mg}$ in $\mathrm{Al}$, iz raztopine nitrata ali sulfata pa na inertni anodi izhaja $\mathrm{O_2}$.

Izid lahko obrne kinetika. **Prenapetost** $\eta$ je dodatna napetost, ki požene elektrodno reakcijo z opazno hitrostjo. Za kisik je velika, zato iz koncentrirane raztopine $\mathrm{NaCl}$ na anodi izhaja klor, čeprav ima kisikova reakcija nižji ravnotežni potencial. Napetost elektrolizerja je

$$U = |E| + |\eta_\text{a}| + |\eta_\text{k}| + IR$$

Člen pa enake izgube *odšteje* od $E$. Tu je napaka študenta iz uvoda: $1{,}23\,\mathrm{V}$ velja le brez toka. Pri obratovanju elektrolizer plača več, gorivna celica vrne manj.

**6. Koliko snovi: Faradayev zakon.** Napetost pove, *ali* reakcija gre, naboj pa, *koliko* snovi se pretvori.

**Izrek (Faraday).** Pri elektrodni reakciji z $z$ elektroni na delec in tokovnim izkoristkom $\eta_I$ (delež naboja, ki ga porabi ta reakcija) je množina pretvorjene snovi

$$n = \frac{\eta_I\,I\,t}{zF}$$

**Izpeljava.** Pri stalnem toku steče naboj $It$, to je $It/F$ molov elektronov. Za reakcijo jih gre delež $\eta_I$, za en delec jih potrebujemo $z$. Masa je $m = nM$. $\blacksquare$

Sledita obe klasični obliki: masa je sorazmerna z nabojem, pri istem naboju pa se masi dveh snovi razlikujeta v razmerju $M/z$. Zakon velja enako za elektrolizo in člen: masa cinka določi zmogljivost baterije v $\mathrm{mAh}$ ($1\,\mathrm{mAh} = 3{,}6\,\mathrm{C}$). Porabljena električna energija je $W = UIt$.

## Rešeni primeri

### Primer 1 (lažji): cink–zrak

Baterija za slušni aparat izkorišča oksidacijo cinka s kisikom iz zraka. Polreakciji, zapisani kot redukciji, sta $\mathrm{ZnO + H_2O + 2\,e^- \to Zn + 2\,OH^-}$ ($-1{,}26\,\mathrm{V}$) in $\mathrm{O_2 + 2\,H_2O + 4\,e^- \to 4\,OH^-}$ ($+0{,}40\,\mathrm{V}$). Zapiši celotno reakcijo, izračunaj $E^\circ$ in $\Delta_\mathrm{r}G^\circ$.

**Podatki:** $E^\circ(\mathrm{ZnO/Zn}) = -1{,}26\,\mathrm{V}$, $E^\circ(\mathrm{O_2/OH^-}) = +0{,}40\,\mathrm{V}$, $F = 96\,485\,\mathrm{C/mol}$
**Iščemo:** enačbo, $E^\circ$, $\Delta_\mathrm{r}G^\circ$

:::formula
$E^\circ = E^\circ_\text{katode} - E^\circ_\text{anode}$; $\quad \Delta_\mathrm{r}G^\circ = -zFE^\circ$
:::

**Rešitev:**

1. Višji potencial ima kisik, zato je katoda; cink je anoda.
2. Cinkovo polreakcijo obrnemo in pomnožimo z $2$, da oddanih elektronov ustreza štirim sprejetim. Voda in $\mathrm{OH^-}$ se okrajšata: $\mathrm{2\,Zn + O_2 \to 2\,ZnO}$, $z = 4$.
3. Potencialov ne množimo:
$$E^\circ = 0{,}40 - (-1{,}26) = 1{,}66\,\mathrm{V}$$
4. Reakcijska Gibbsova energija:
$$\Delta_\mathrm{r}G^\circ = -4 \cdot 96\,485 \cdot 1{,}66 = -6{,}41 \cdot 10^5\,\mathrm{J/mol} = -641\,\mathrm{kJ/mol}$$
5. Odgovor: $\mathrm{2\,Zn + O_2 \to 2\,ZnO}$, $E^\circ = 1{,}66\,\mathrm{V}$, $\Delta_\mathrm{r}G^\circ = -641\,\mathrm{kJ/mol}$ zapisane reakcije.

### Primer 2: ali se splača višji tlak

Gorivna celica dela pri $25\,^\circ\mathrm{C}$ z $p(\mathrm{H_2}) = 2{,}5\,\mathrm{bar}$ in $p(\mathrm{O_2}) = 0{,}50\,\mathrm{bar}$; nastaja tekoča voda. Kolikšna je ravnotežna napetost? Pri obremenitvi izmerimo $0{,}65\,\mathrm{V}$. Kolikšen del reakcijske entalpije dobimo kot elektriko?

**Podatki:** $E^\circ = 1{,}229\,\mathrm{V}$, $p(\mathrm{H_2}) = 2{,}5\,\mathrm{bar}$, $p(\mathrm{O_2}) = 0{,}50\,\mathrm{bar}$, $U = 0{,}65\,\mathrm{V}$, $\Delta_\mathrm{r}H^\circ = -285{,}8\,\mathrm{kJ/mol}$ za $\mathrm{H_2 + \tfrac{1}{2}\,O_2 \to H_2O}$, $z = 2$
**Iščemo:** $E$ in izkoristek $\eta_\text{en}$

:::formula
$E = E^\circ - \dfrac{0{,}0592\,\mathrm{V}}{z}\log Q$; $\quad \eta_\text{en} = \dfrac{zFU}{|\Delta_\mathrm{r}H^\circ|}$
:::

**Rešitev:**

1. Voda je čista tekočina, zato nastopata v $Q$ le tlaka; $\log Q = -0{,}247$, ker je
$$Q = \frac{1}{2{,}5 \cdot \sqrt{0{,}50}} = 0{,}566$$
2. Ravnotežna napetost:
$$E = 1{,}229 + 0{,}0296 \cdot 0{,}247 = 1{,}236\,\mathrm{V}$$
3. Izkoristek (števec je opravljeno delo na mol vodika):
$$\eta_\text{en} = \frac{2 \cdot 96\,485 \cdot 0{,}65}{285\,800} = 0{,}439$$
4. Odgovor: ravnotežna napetost je $1{,}236\,\mathrm{V}$, izkoristek $44\,\%$. Tlak napetost zviša le za $7\,\mathrm{mV}$, ker je v logaritmu; izgube zaradi toka so približno osemdesetkrat večje.

### Primer 3 (izpitna raven): račun za vodik

Elektrolizer ima $60$ zaporedno vezanih celic, vsaka pri $1{,}90\,\mathrm{V}$. Skoznje $10{,}0\,\mathrm{h}$ teče tok $2000\,\mathrm{A}$, tokovni izkoristek je $98\,\%$. Izračunaj maso vodika in porabo energije na kilogram. Kolikšen del vložene elektrike vrne hranilnik iz uvoda, če gorivna celica porabi ves vodik in dela pri $0{,}65\,\mathrm{V}$?

**Podatki:** $N = 60$, $U = 1{,}90\,\mathrm{V}$, $I = 2000\,\mathrm{A}$, $t = 10{,}0\,\mathrm{h}$, $\eta_I = 0{,}98$, $z = 2$, $M(\mathrm{H_2}) = 2{,}016\,\mathrm{g/mol}$, $U_\text{gc} = 0{,}65\,\mathrm{V}$
**Iščemo:** $m(\mathrm{H_2})$, $W/m$ in povratni izkoristek

:::formula
$m = N \cdot \dfrac{\eta_I\,I\,t}{zF} \cdot M$; $\quad W = N\,U\,I\,t$
:::

**Rešitev:**

1. Čas v sekundah: $t = 10{,}0 \cdot 3600 = 36\,000\,\mathrm{s}$. Pri zaporedni vezavi gre skozi vsako celico isti tok, zato množimo z $N$.
2. Množina vodika:
$$n(\mathrm{H_2}) = 60 \cdot \frac{0{,}98 \cdot 2000 \cdot 36\,000}{2 \cdot 96\,485} = 2{,}194 \cdot 10^4\,\mathrm{mol}$$
3. Masa vodika:
$$m = 2{,}194 \cdot 10^4 \cdot 2{,}016\,\mathrm{g} = 4{,}42 \cdot 10^4\,\mathrm{g} = 44{,}2\,\mathrm{kg}$$
4. Porabljena energija (čas pustimo v urah, da dobimo $\mathrm{Wh}$):
$$W = 60 \cdot 1{,}90 \cdot 2000 \cdot 10{,}0 = 2{,}28 \cdot 10^6\,\mathrm{Wh} = 2280\,\mathrm{kWh}$$
5. Na kilogram: $2280/44{,}2 = 51{,}6\,\mathrm{kWh/kg}$.
6. Vsak mol vodika vrne delo $zF \cdot 0{,}65\,\mathrm{V}$, zanj pa smo vložili $zF \cdot 1{,}90\,\mathrm{V}/0{,}98$. Povratni izkoristek je
$$\frac{0{,}65 \cdot 0{,}98}{1{,}90} = 0{,}335$$
7. Odgovor: nastane $44{,}2\,\mathrm{kg}$ vodika pri $51{,}6\,\mathrm{kWh/kg}$. Hranilnik vrne tretjino elektrike, dve tretjini se spremenita v toploto.

### Primer 4 – zdaj ti: dve kopeli, isti tok

Kopeli z $\mathrm{AgNO_3}$ in $\mathrm{CuSO_4}$ sta vezani zaporedno. V prvi se na katodi izloči $2{,}158\,\mathrm{g}$ srebra. Koliko bakra se izloči v drugi in koliko časa je tekel tok $0{,}500\,\mathrm{A}$?

**Podatki:** $m(\mathrm{Ag}) = 2{,}158\,\mathrm{g}$, $M(\mathrm{Ag}) = 107{,}87\,\mathrm{g/mol}$, $M(\mathrm{Cu}) = 63{,}55\,\mathrm{g/mol}$, $I = 0{,}500\,\mathrm{A}$, tokovni izkoristek $100\,\%$
**Iščemo:** $m(\mathrm{Cu})$ in $t$

:::formula
$n(\mathrm{e^-}) = z \cdot \dfrac{m}{M}$; $\quad t = \dfrac{n(\mathrm{e^-})\,F}{I}$
:::

**Rešitev:**

1. Za en $\mathrm{Ag^+}$ gre en elektron:
$$n(\mathrm{e^-}) = \frac{2{,}158}{107{,}87} = 0{,}02001\,\mathrm{mol}$$
2. Zadnja koraka izračunaj sam.

:::premisli
Kaj je enako v obeh kopelih, kaj pa ne? Izračunaj maso bakra in čas.
---
Enaka je množina elektronov, ne množina kovine. Baker potrebuje dva:
$$m(\mathrm{Cu}) = \frac{0{,}02001}{2} \cdot 63{,}55 = 0{,}636\,\mathrm{g}$$
Čas je dobra ura:
$$t = \frac{0{,}02001 \cdot 96\,485}{0{,}500} = 3861\,\mathrm{s}$$
:::

## Pogoste napake

- **»Anoda je vedno negativna.«** V členu to drži, zato se zdi splošno. Pri elektrolizi je anoda pozitivna. Zanesljiva je le definicija: anoda je kraj oksidacije.
- **»Voda se pri $1{,}23\,\mathrm{V}$ že razkraja s polno močjo.«** To je ravnotežna napetost, pri kateri je tok nič. Za tok prištej prenapetosti in $IR$.
- **Obrnjen $Q$ pri polčlenu.** Za $\mathrm{Cu^{2+} + 2\,e^- \to Cu}$ je $Q = 1/a(\mathrm{Cu^{2+}})$. Razredčenje potencial *zniža*. Kdor vstavi $a$ namesto $1/a$, dobi zvišanje.
- **Vsak ion v raztopini se izloči.** Študent vidi $\mathrm{Na^+}$ in napove natrij, na vodo pa pozabi. Zapiši vse možne reakcije in primerjaj potenciale.
- **Pozabljen $z$ v Faradayevem zakonu.** Naboj najprej pretvori v množino *elektronov*, šele nato v množino snovi.

## Povzetek

- **Galvanski člen** pretvarja kemijsko energijo v električno; **elektroliza** obratno.
- **Anoda** je vedno oksidacija, **katoda** redukcija; predznaka polov sta pri elektrolizi obrnjena.
- **Standardna napetost** (potenciala redukcije):
$$E^\circ = E^\circ_\text{katode} - E^\circ_\text{anode}$$
- **Delo in spontanost:** $E > 0$ pomeni $\Delta_\mathrm{r}G < 0$:
$$\Delta_\mathrm{r}G = -zFE$$
- **Nernstova enačba** velja brez toka:
$$E = E^\circ - \frac{RT}{zF}\ln Q$$
- **Ravnotežje:** $E = 0$, $Q = K$, $\log K = zE^\circ/0{,}0592\,\mathrm{V}$ pri $25\,^\circ\mathrm{C}$.
- **Temperatura:** $\Delta_\mathrm{r}S = zF(\partial E/\partial T)_p$.
- **Obratovanje:** elektrolizer potrebuje več kot $|E|$, člen daje manj (prenapetost, $IR$).
- **Faradayev zakon:**
$$n = \frac{\eta_I\,I\,t}{zF}$$

## Za izpit

Znati moraš povedati:

- zgradbo galvanskega člena, vlogo vsakega dela, zapis člena in vrste polčlenov;
- definicijo standardne celične napetosti in standardne vodikove elektrode;
- dokaz $\Delta_\mathrm{r}G = -zFE$ s pogoji (stalna $T$ in $p$, reverzibilno) in izpeljavo Nernstove enačbe;
- zveze med $E$, $K$, $\Delta_\mathrm{r}S$ in $\Delta_\mathrm{r}H$;
- razliko med členom in elektrolizo, vrstni red reakcij v vodni raztopini in vlogo prenapetosti;
- Faradayev zakon z izpeljavo in tokovnim izkoristkom.

### Naloga 1

Člen $\mathrm{Pt\,|\,H_2\,|\,HCl\,|\,AgCl\,|\,Ag}$ s tlakom vodika $1\,\mathrm{bar}$ in koncentracijo $\mathrm{HCl}$ $0{,}0100\,\mathrm{mol/L}$ ima pri $25\,^\circ\mathrm{C}$ napetost $0{,}4642\,\mathrm{V}$. Podatki: $E^\circ(\mathrm{AgCl/Ag}) = 0{,}2223\,\mathrm{V}$ s temperaturnim koeficientom standardne napetosti člena $-6{,}5 \cdot 10^{-4}\,\mathrm{V/K}$, $E^\circ(\mathrm{Ag^+/Ag}) = 0{,}7996\,\mathrm{V}$; računaj z $0{,}05916\,\mathrm{V}$. (a) Zapiši reakcijo za en elektron. (b) Določi srednji aktivnostni koeficient $\gamma_\pm$, če je $a(\mathrm{H^+})\,a(\mathrm{Cl^-}) = \gamma_\pm^2 (c/c^\circ)^2$. (c) Izračunaj $\Delta_\mathrm{r}G^\circ$, $\Delta_\mathrm{r}S^\circ$ in $\Delta_\mathrm{r}H^\circ$. (d) Izračunaj topnostni produkt $\mathrm{AgCl}$.

**Rešitev:**

1. (a) Anoda: $\mathrm{\tfrac{1}{2}\,H_2 \to H^+ + e^-}$, katoda: $\mathrm{AgCl + e^- \to Ag + Cl^-}$. Solnega mostu ni, ker obe elektrodi stojita v isti raztopini. Za $z = 1$ je skupaj
$$\mathrm{\tfrac{1}{2}\,H_2 + AgCl \to Ag + H^+ + Cl^-}$$
2. (b) Trdni snovi in vodik pri $1\,\mathrm{bar}$ imajo aktivnost $1$, zato je $Q = a(\mathrm{H^+})\,a(\mathrm{Cl^-})$.
3. Iz Nernstove enačbe izrazimo $\log Q = (E^\circ - E)/0{,}05916\,\mathrm{V}$ in dobimo $Q = 8{,}15 \cdot 10^{-5}$:
$$\log Q = \frac{0{,}2223 - 0{,}4642}{0{,}05916} = -4{,}089$$
4. Ker je $Q = \gamma_\pm^2 (c/c^\circ)^2$, sledi
$$\gamma_\pm = \sqrt{\frac{8{,}15 \cdot 10^{-5}}{1{,}00 \cdot 10^{-4}}} = 0{,}903$$
5. (c) Gibbsova energija:
$$\Delta_\mathrm{r}G^\circ = -96\,485 \cdot 0{,}2223 = -2{,}145 \cdot 10^4\,\mathrm{J/mol} = -21{,}45\,\mathrm{kJ/mol}$$
6. Entropija iz temperaturnega koeficienta:
$$\Delta_\mathrm{r}S^\circ = 96\,485 \cdot (-6{,}5 \cdot 10^{-4}) = -62{,}7\,\mathrm{J/(mol\,K)}$$
7. Entalpija $\Delta_\mathrm{r}G^\circ + T\Delta_\mathrm{r}S^\circ$, entropija v $\mathrm{kJ/(mol\,K)}$:
$$\Delta_\mathrm{r}H^\circ = -21{,}45 + 298{,}15 \cdot (-0{,}0627) = -40{,}1\,\mathrm{kJ/mol}$$
8. (d) Raztapljanje $\mathrm{AgCl \to Ag^+ + Cl^-}$ sestavimo iz redukcije $\mathrm{AgCl}$ (katoda) in oksidacije srebra (anoda):
$$E^\circ = 0{,}2223 - 0{,}7996 = -0{,}5773\,\mathrm{V}$$
9. Topnostni produkt je $K_\text{sp} = 1{,}7 \cdot 10^{-10}$, ker je
$$\log K_\text{sp} = \frac{-0{,}5773}{0{,}05916} = -9{,}76$$
10. Odgovor: $\gamma_\pm = 0{,}903$; $\Delta_\mathrm{r}G^\circ = -21{,}45\,\mathrm{kJ/mol}$, $\Delta_\mathrm{r}S^\circ = -62{,}7\,\mathrm{J/(mol\,K)}$, $\Delta_\mathrm{r}H^\circ = -40{,}1\,\mathrm{kJ/mol}$; $K_\text{sp} = 1{,}7 \cdot 10^{-10}$.

### Naloga 2

Izpelji Nernstovo enačbo in navedi vse pogoje. Nato dokaži: če se polreakciji z $z_1$ in $z_2$ elektroni seštejeta v tretjo *polreakcijo*, je $E_3^\circ = (z_1E_1^\circ + z_2E_2^\circ)/(z_1 + z_2)$. Iz $E^\circ(\mathrm{Cu^{2+}/Cu^+}) = 0{,}15\,\mathrm{V}$ in $E^\circ(\mathrm{Cu^+/Cu}) = 0{,}52\,\mathrm{V}$ izračunaj $E^\circ(\mathrm{Cu^{2+}/Cu})$ in utemelji, ali je ion $\mathrm{Cu^+}$ v vodni raztopini obstojen.

**Rešitev:**

1. Pogoji: stalna $T$ in $p$, tok nič (reverzibilno), aktivnosti v $Q$, zanemarljiv stični potencial.
2. Pri stalnih $T$ in $p$ je $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$. Reverzibilno električno delo da $\Delta_\mathrm{r}G = -zFE$, v standardnem stanju $\Delta_\mathrm{r}G^\circ = -zFE^\circ$. Vstavimo in delimo z $-zF$:
$$E = E^\circ - \frac{RT}{zF}\ln Q$$
3. $\Delta_\mathrm{r}G^\circ$ je funkcija stanja, zato se pri seštevanju reakcij sešteje: $-z_3FE_3^\circ = -z_1FE_1^\circ - z_2FE_2^\circ$. Tretja polreakcija ima $z_3 = z_1 + z_2$ elektronov, delimo z $-z_3F$ in dobimo trditev. $\blacksquare$
4. Za $z_1 = z_2 = 1$ dobimo
$$E^\circ(\mathrm{Cu^{2+}/Cu}) = \frac{0{,}15 + 0{,}52}{2} = 0{,}335\,\mathrm{V}$$
5. Disproporcionacija $\mathrm{2\,Cu^+ \to Cu^{2+} + Cu}$: katoda je par $\mathrm{Cu^+/Cu}$, anoda $\mathrm{Cu^{2+}/Cu^+}$. Tu se elektroni okrajšajo, zato potenciala samo odštejemo: $E^\circ = 0{,}52 - 0{,}15 = 0{,}37\,\mathrm{V}$, $z = 1$.
6. Konstanta je $K = 1{,}8 \cdot 10^6$, ker je
$$\log K = \frac{0{,}37}{0{,}0592} = 6{,}25$$
7. Odgovor: $E^\circ(\mathrm{Cu^{2+}/Cu}) = 0{,}335\,\mathrm{V}$; prosti $\mathrm{Cu^+}$ v vodi ni obstojen, razpade v $\mathrm{Cu^{2+}}$ in $\mathrm{Cu}$. Ohrani se le v težko topnih soleh in kompleksih, kjer je njegova aktivnost zelo majhna.

### Naloga 3

V celici svinčevega akumulatorja poteka reakcija z $z = 2$:

$$\mathrm{Pb + PbO_2 + 2\,H_2SO_4 \to 2\,PbSO_4 + 2\,H_2O}$$

Celica vsebuje $0{,}90\,\mathrm{L}$ raztopine $\mathrm{H_2SO_4}$ s koncentracijo $5{,}0\,\mathrm{mol/L}$. Iz nje odvzamemo $60\,\mathrm{Ah}$. Izračunaj maso porabljenega svinca ($M = 207{,}2\,\mathrm{g/mol}$) in končno koncentracijo kisline (prostornina se ne spremeni). Zakaj lahko z merjenjem gostote elektrolita oceniš napolnjenost?

**Rešitev:**

1. Naboj je $60 \cdot 3600 = 2{,}16 \cdot 10^5\,\mathrm{C}$, torej
$$n(\mathrm{e^-}) = \frac{2{,}16 \cdot 10^5}{96\,485} = 2{,}239\,\mathrm{mol}$$
2. Na anodi en atom $\mathrm{Pb}$ odda dva elektrona:
$$m(\mathrm{Pb}) = \frac{2{,}239}{2} \cdot 207{,}2 = 232\,\mathrm{g}$$
3. Za dva elektrona se porabita dve molekuli kisline, torej $n(\mathrm{H_2SO_4}) = 2{,}239\,\mathrm{mol}$.
4. Ostane:
$$n = 5{,}0 \cdot 0{,}90 - 2{,}239 = 2{,}261\,\mathrm{mol}$$
$$c = \frac{2{,}261}{0{,}90} = 2{,}5\,\mathrm{mol/L}$$
5. Kislina je reaktant: med praznjenjem se porablja, nastaja voda, zato gostota pada približno sorazmerno z odvzetim nabojem. Po Nernstovi enačbi pada tudi napetost.
6. Odgovor: porabi se $232\,\mathrm{g}$ svinca, koncentracija kisline pade s $5{,}0$ na $2{,}5\,\mathrm{mol/L}$.

## Drugače: Na sliki

Na vodoravni osi je gostota toka, na navpični napetost ene celice vodik–kisik.

:::risba graf
opis: Modelni graf napetosti celice v odvisnosti od gostote toka od 0 do 1 ampera na kvadratni centimeter. Vodoravna črta je ravnotežna napetost 1,23 V. Zgornja krivulja, elektrolizer, od nje najprej strmo in nato počasneje narašča do približno 1,9 V. Spodnja krivulja, gorivna celica, enako pada do približno 0,5 V.
x: 0 .. 1 | 0,2 | j [A/cm²]
y: 0 .. 2,4 | 0,4 | U [V]
f: 1,23 | siva črtkano
f: 1,23+0,06*ln(1+x/0,0001)+0,15*x | rdeča
f: 1,23-0,06*ln(1+x/0,0001)-0,15*x | modra
napis: 0,6; 2,12 | elektrolizer | sredina
napis: 0,6; 1,36 | brez toka: 1,23 V | sredina
napis: 0,6; 0,38 | gorivna celica | sredina
podnapis: Modelni krivulji: bolj ko obremenimo celico, dlje je napetost od 1,23 V.
:::

Navpična razdalja med krivuljama pri izbranem toku je izguba enega kroga polnjenja in praznjenja. Skrajno levo se krivulji stikata: tam bi bil izkoristek popoln, a naprava ne bi delala ničesar. Strmi začetek je prenapetost zaradi počasne elektrodne reakcije (zmanjša jo katalizator), položnejši del je predvsem upor membrane in stikov. Večja površina elektrod pri istem toku zmanjša gostoto toka in te potisne v levo.

## Drugače: Uporaba v stroki

**Aluminij.** Iz vodne raztopine ga ne dobimo, zato elektrolizirajo $\mathrm{Al_2O_3}$, raztopljen v talini kriolita pri okoli $960\,^\circ\mathrm{C}$. Pri $4{,}2\,\mathrm{V}$ in tokovnem izkoristku $95\,\%$ gre za kilogram kovine $\dfrac{4{,}2 \cdot 3 \cdot 96\,485}{0{,}95 \cdot 0{,}02698 \cdot 3{,}6 \cdot 10^6} = 13{,}2\,\mathrm{kWh}$. Tri elektrone na atom plača vsak kilogram, zato je recikliranje tako ugodno.

**Rafinacija bakra.** Surovi baker je anoda, čisti katoda. $E^\circ$ člena je nič, zato zadošča nekaj desetink volta. Cink in železo gresta v raztopino in tam ostaneta, srebro in zlato se ne oksidirata in padeta v anodno blato.

**Membranski potencial.** Celična membrana, prepustna za $\mathrm{K^+}$, je koncentracijski člen. Pri $37\,^\circ\mathrm{C}$ je faktor $61{,}5\,\mathrm{mV}$. Če je znotraj $140$ in zunaj $5\,\mathrm{mmol/L}$ $\mathrm{K^+}$, je ravnotežni potencial notranjosti $-61{,}5 \cdot \log 28 = -89\,\mathrm{mV}$. Na istem načelu deluje steklena elektroda pH-metra: njena napetost se pri $25\,^\circ\mathrm{C}$ spremeni za $59\,\mathrm{mV}$ na enoto pH.

## Preveri se

? Graf kaže napetost Daniellovega člena ($z = 2$, $25\,^\circ\mathrm{C}$) v odvisnosti od $\log Q$. Katera trditev je pravilna?
:::risba graf
opis: Premica napetosti E v odvisnosti od log Q. Pri log Q = 0 je E = 1,10 V, napetost enakomerno pada in doseže nič pri log Q približno 37.
x: 0 .. 50 | 10 | log Q
y: 0 .. 1,2 | 0,2 | E [V]
f: 1,1-0,0296*x | modra | 0 .. 37,16
točka: 0; 1,1 | 1,10 V | desno
točka: 37,16; 0 | A | nad
:::
- V točki A je člen v standardnem stanju.
~ V standardnem stanju je $Q = 1$, torej $\log Q = 0$. To je levi konec premice.
+ V točki A je člen v ravnotežju in $\log K \approx 37$.
- Napetost bi pri $z = 1$ padala počasneje.
~ Naklon je $-0{,}0592\,\mathrm{V}/z$. Manjši $z$ pomeni *strmejšo* premico.
- Ko se člen prazni, se $E^\circ$ manjša proti nič.
~ $E^\circ$ je stalna (presečišče z navpično osjo). Manjša se dejanska napetost $E$, ker raste $Q$.
> Pri $E = 0$ je $Q = K$. Odčitek $37$ se ujema z $\log K = 2 \cdot 1{,}10/0{,}0592 = 37{,}2$.

? Gumbna baterija cink–zrak vsebuje $0{,}50\,\mathrm{g}$ cinka ($M = 65{,}38\,\mathrm{g/mol}$), ki se v celoti oksidira v $\mathrm{Zn^{2+}}$. Kolikšna je njena zmogljivost v $\mathrm{mAh}$ ($1\,\mathrm{mAh} = 3{,}6\,\mathrm{C}$)?
= 410 mAh | 2
~ 205 | Računal si z enim elektronom. Vsak atom cinka odda dva.
~ 1476 | To je naboj v kulonih; deli ga še s $3{,}6$.
> $n(\mathrm{Zn}) = 0{,}50/65{,}38 = 7{,}65 \cdot 10^{-3}\,\mathrm{mol}$, naboj $2 \cdot 7{,}65 \cdot 10^{-3} \cdot 96\,485 = 1476\,\mathrm{C}$, to je $410\,\mathrm{mAh}$.

? Študent računa potencial bakrove elektrode v raztopini z $0{,}0010\,\mathrm{mol/L}$ $\mathrm{Cu^{2+}}$: »$E = 0{,}34 - 0{,}0296 \cdot \log 0{,}0010 = 0{,}43\,\mathrm{V}$.« Kje je napaka?
- Faktor bi moral biti $0{,}0592$, ker je v raztopini samo en ion.
~ Delimo s številom elektronov, ne ionov. Za $\mathrm{Cu^{2+}}$ je $z = 2$, faktor $0{,}0296$ je pravilen.
+ Za redukcijo je $Q = 1/[\mathrm{Cu^{2+}}]$; pravilno je $0{,}25\,\mathrm{V}$.
- Napake ni: manj ionov pomeni višji potencial.
~ Ravno obratno. Če reaktanta redukcije zmanjka, je redukcija manj ugodna in potencial nižji.
- Uporabiti bi moral naravni logaritem.
~ Z $\ln$ gre faktor $RT/F = 0{,}0257\,\mathrm{V}$. Faktor $0{,}0592$ že vsebuje pretvorbo v desetiški logaritem.
> Baker je produkt z aktivnostjo $1$, ion reaktant: $E = 0{,}34 - 0{,}0296 \cdot \log 1000 = 0{,}25\,\mathrm{V}$.

? Skozi štiri zaporedno vezane kopeli steče enak naboj (tokovni izkoristek $100\,\%$). Razvrsti kovine od najmanjše do največje izločene mase. Molske mase v $\mathrm{g/mol}$: Al $26{,}98$; Fe $55{,}85$; Cu $63{,}55$; Ag $107{,}87$.
1. aluminij iz taline z $\mathrm{Al^{3+}}$
2. železo iz raztopine $\mathrm{Fe^{2+}}$
3. baker iz raztopine $\mathrm{Cu^{2+}}$
4. srebro iz raztopine $\mathrm{Ag^+}$
> Pri istem naboju je masa sorazmerna z $M/z$: $9{,}0$; $27{,}9$; $31{,}8$; $107{,}9$.

? Vzdrževalec sončne elektrarne na jeklene nosilce ($E^\circ(\mathrm{Fe^{2+}/Fe}) = -0{,}44\,\mathrm{V}$) v vlažni zemlji prevodno pritrdi bloke cinka ($E^\circ(\mathrm{Zn^{2+}/Zn}) = -0{,}76\,\mathrm{V}$). Kaj se zgodi?
- Cink postane katoda, zato se jeklo ne raztaplja.
~ Jeklo je res zaščiteno, a zato, ker je *ono* katoda. Cink z nižjim potencialom je anoda.
+ Cink se oksidira namesto železa, zato ga je treba sčasoma zamenjati.
- Nastane člen, v katerem jeklo oddaja elektrone cinku in hitreje rjavi.
~ To bi se zgodilo s kovino, ki ima višji potencial, na primer z bakrom.
- Nič, ker ni zunanjega vira napetosti.
~ Zunanji vir potrebuje elektroliza. Dve različni kovini v prevodni vlagi sta galvanski člen.
> Cink ima nižji potencial, zato je anoda in oddaja elektrone; na jeklu poteka redukcija kisika iz vlažne zemlje. To je katodna zaščita z žrtveno anodo.

:::simboli
E | napetost člena (ali potencial polčlena) brez toka | E = E^\circ - \frac{RT}{zF}\ln Q | V | znak $^\circ$: vse aktivnosti so 1
\Delta_\mathrm{r} | sprememba na mol zapisane reakcije | | | $\Delta_\mathrm{r}G = -zFE$; $\Delta_\mathrm{r}S = zF(\partial E/\partial T)_p$
G | Gibbsova energija | | J/mol
S | entropija | | J/(mol\,K)
H | entalpija | | J/mol
z | število izmenjanih elektronov | | –
F | Faradayeva konstanta | | C/mol | $96\,485\,\mathrm{C/mol}$
R | splošna plinska konstanta (v členu $IR$: upor celice) | | J/(mol\,K) | upor ima enoto $\Omega$
T | temperatura | | K
p | tlak | | bar
Q | reakcijski kvocient | | – | zapisan z aktivnostmi
\gamma_\pm | srednji aktivnostni koeficient | | –
c | množinska koncentracija | | mol/L
K | konstanta ravnotežja | \log K = \frac{zE^\circ}{0{,}0592\,\mathrm{V}} | –
U | napetost celice pri obratovanju | | V
\eta_\text{a}, \eta_\text{k} | prenapetost na anodi in katodi | | V
\eta_I | tokovni izkoristek | | – | delež naboja za želeno reakcijo
\eta_\text{en} | energijski izkoristek gorivne celice | \eta_\text{en} = \frac{zFU}{\lvert\Delta_\mathrm{r}H^\circ\rvert} | –
I | električni tok | | A
t | čas | | s
n | množina pretvorjene snovi | n = \frac{\eta_I\,I\,t}{zF} | mol
m | masa snovi | m = n \cdot M | g
M | molska masa | | g/mol
N | število zaporedno vezanih celic | | –
W | električna energija | W = N\,U\,I\,t | J
:::

<<RACUN
kemija: Zn + Cu^2+ -> Zn^2+ + Cu
kemija: 2 Zn + O2 -> 2 ZnO
kemija: Pb + PbO2 + 2 H2SO4 -> 2 PbSO4 + 2 H2O
vrednost: 2*96485*1.10/1000 | 212.3
vrednost: 4*96485*1.66/1000 | 640.7
vrednost: 1/(2.5*sqrt(0.5)) | 0.5657
vrednost: 1.229+0.0296*0.2474 | 1.2363
vrednost: 2*96485*0.65/285800 | 0.4389
vrednost: 60*0.98*2000*36/(2*96485) | 21.939
vrednost: 21939*2.016/1000 | 44.23
vrednost: 60*1.90*2000*10/1000 | 2280
vrednost: 2280/44.23 | 51.55
vrednost: 0.65*0.98/1.90 | 0.3353
vrednost: 2.158/107.87/2*63.55 | 0.6357
vrednost: 2.158/107.87*96.485/0.500 | 3.860
vrednost: 163.3/(2*96485)*1000 | 0.846
vrednost: sqrt(10^(-(0.4642-0.2223)/0.05916)/0.0001) | 0.9027
vrednost: 96485*0.2223/1000 | 21.449
vrednost: 96485*0.00065 | 62.715
vrednost: 21.449+298.15*0.062715 | 40.147
vrednost: 10^((0.2223-0.7996)/0.05916)*10^10 | 1.745
vrednost: (0.15+0.52)/2 | 0.335
vrednost: 10^(0.37/0.0592-6) | 1.778
vrednost: 60*3600/96485/2*207.2 | 231.9
vrednost: (4.5-60*3600/96485)/0.90 | 2.5126
vrednost: 2*0.50/65.38*96485/3.6 | 409.9
vrednost: 4.2*3*96485/(0.95*0.02698*3600000) | 13.175
vrednost: 61.54*ln(28)/ln(10) | 89.06
vrednost: 0.34-0.0296*3 | 0.2512
vrednost: 2*1.10/0.0592 | 37.16
vrednost: 219-2*96485*1.10/1000 | 6.73
>>
