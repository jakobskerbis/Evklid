---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Majhna baterija AAA tehta okoli $11\,\mathrm{g}$, velika baterija D več kot desetkrat toliko. Obe imata napetost $1{,}5\,\mathrm{V}$. Litijeva baterija v telefonu ima $3{,}7\,\mathrm{V}$, avtomobilski akumulator $12\,\mathrm{V}$, sestavljen iz šestih celic po $2\,\mathrm{V}$. Velikost torej ne odloča o napetosti. Kaj potem?

Podobno uganko pozna klepar. Če bakren žleb pritrdi z jeklenimi žeblji, žeblji v nekaj letih razpadejo, čeprav bi v suhem stali desetletja. Baker in železo sta v dežju sestavila majhno baterijo, ki »poje« železo.

Odgovor na obe vprašanji je **standardni elektrodni potencial**. Z njim napoveš napetost člena, izbereš kovino za zaščito pred rjo in izračunaš, kolikšno napetost potrebuješ za pobakrenje ali pokromanje.

## Razlaga

**Staro: reakcija v čaši.** Iz prejšnje lekcije poznaš reakcijo cinka z bakrovimi ioni:

$$\mathrm{Zn + Cu^{2+} \rightarrow Zn^{2+} + Cu}$$

Cinkova ploščica v raztopini bakrove soli se prevleče z bakrom, raztopina se malo segreje. Elektroni preskočijo s cinka na bakrove ione neposredno, na mestu stika. Energija reakcije se sprosti kot toplota.

**Novo: ločeni polreakciji.** Cink postavimo v raztopino cinkove soli, baker v raztopino bakrove soli, vsakega v svojo čašo. Kovini povežemo z žico, raztopini pa s **solnim mostom** (cevka z raztopino soli, npr. $\mathrm{KNO_3}$). Reakcija je ista, elektroni pa zdaj ne morejo preskočiti neposredno. Do bakrovih ionov pridejo le po žici, in to je električni tok. Tako napravo imenujemo **galvanski člen**.

:::risba skica
opis: Galvanski člen. Levo čaša z raztopino in cinkovo elektrodo, označeno kot anoda in negativni pol. Desno čaša z bakrovo elektrodo, označeno kot katoda in pozitivni pol. Elektrodi povezuje žica z voltmetrom, puščica nad žico kaže tok elektronov od cinka proti bakru. Čaši povezuje solni most.
območje: 0; -1 .. 10; 7,5
enota: 28
pravokotnik: 0,5; 0,5 .. 3,5; 3,5 | oranžna ozadje
pravokotnik: 6,5; 0,5 .. 9,5; 3,5 | modra ozadje
črta: 0,5; 4,5 -> 0,5; 0,5 -> 3,5; 0,5 -> 3,5; 4,5
črta: 6,5; 4,5 -> 6,5; 0,5 -> 9,5; 0,5 -> 9,5; 4,5
pravokotnik: 1,7; 1 .. 2,3; 5,2 | siva polno
pravokotnik: 7,7; 1 .. 8,3; 5,2 | siva polno
črta: 3; 2,5 -> 3; 4,9 -> 7; 4,9 -> 7; 2,5 | debelo
napis: 5; 4,4 | solni most | pod
črta: 2; 5,2 -> 2; 6,2 -> 4,55; 6,2
črta: 5,45; 6,2 -> 8; 6,2 -> 8; 5,2
krog: 5; 6,2 | 0,45
napis: 5; 6,2 | V | sredina
puščica: 2,6; 6,9 -> 4,2; 6,9 | e⁻ | nad
napis: 2; -0,5 | Zn: anoda (−) | sredina
napis: 8; -0,5 | Cu: katoda (+) | sredina
:::

Na **anodi** poteka oksidacija: $\mathrm{Zn \rightarrow Zn^{2+} + 2\,e^-}$. Cink odda elektrone, ti se na njem nabirajo, zato je anoda negativni pol. Na **katodi** poteka redukcija: $\mathrm{Cu^{2+} + 2\,e^- \rightarrow Cu}$. Elektrode imenujemo po polreakciji, ne po predznaku. Solni most z gibanjem ionov sklene krog in skrbi, da nobena raztopina ne postane nabita.

:::premisli
Cinkovo ploščico zamenjamo z dvakrat večjo. Kaj se pri členu spremeni in kaj ostane enako?
---
Napetost ostane enaka. Odvisna je od tega, kako rad cink odda elektrone v primerjavi z bakrom, ne od količine. Večja elektroda le dlje zdrži in da več toka. Zato imata baterija AAA in D enako napetost.
:::

**Standardni potencial.** Oksidirano in reducirano obliko iste snovi imenujemo **redoks par** in ju pišemo s poševnico, npr. $\mathrm{Cu^{2+}/Cu}$. Kako rad kateri par sprejema elektrone, merimo vedno proti istemu »ničelnemu« členu: vodikovi elektrodi, ki ji pripišemo $0\,\mathrm{V}$. Merimo pri standardnih pogojih: koncentracija ionov $1\,\mathrm{mol/L}$, $25\,\mathrm{°C}$ in tlak $100\,\mathrm{kPa}$. Izmerjeno napetost polreakcije, zapisane kot redukcija, imenujemo **standardni elektrodni potencial** $E^\circ$.

| polreakcija (redukcija) | $E^\circ$ [V] |
|---|---|
| $\mathrm{Mg^{2+} + 2\,e^- \rightarrow Mg}$ | $-2{,}37$ |
| $\mathrm{Zn^{2+} + 2\,e^- \rightarrow Zn}$ | $-0{,}76$ |
| $\mathrm{Fe^{2+} + 2\,e^- \rightarrow Fe}$ | $-0{,}44$ |
| $\mathrm{Ni^{2+} + 2\,e^- \rightarrow Ni}$ | $-0{,}25$ |
| $\mathrm{2\,H^+ + 2\,e^- \rightarrow H_2}$ | $0{,}00$ |
| $\mathrm{Cu^{2+} + 2\,e^- \rightarrow Cu}$ | $+0{,}34$ |
| $\mathrm{Ag^+ + e^- \rightarrow Ag}$ | $+0{,}80$ |
| $\mathrm{O_2 + 4\,H^+ + 4\,e^- \rightarrow 2\,H_2O}$ | $+1{,}23$ |
| $\mathrm{Cl_2 + 2\,e^- \rightarrow 2\,Cl^-}$ | $+1{,}36$ |

Bolj pozitiven $E^\circ$ pomeni, da par rad sprejema elektrone (močan oksidant). Bolj negativen pomeni, da kovina rada oddaja elektrone (močan reducent). V členu je zato katoda par z višjim $E^\circ$, anoda par z nižjim. Napetost je razlika:

$$E^\circ_\text{člen} = E^\circ_\text{katoda} - E^\circ_\text{anoda}$$

Za cink in baker: $0{,}34 - (-0{,}76) = 1{,}10$, torej $1{,}10\,\mathrm{V}$. Napetost pravilno sestavljenega člena je vedno pozitivna. Ob drugih koncentracijah se nekoliko spremeni, kar opisuje Nernstova enačba.

**Baterije, akumulatorji in gorivne celice.** Vsak prenosni vir toka je galvanski člen: ima anodo, katodo in elektrolit med njima. Ločijo se po tem, ali jih lahko znova napolnimo in od kod dobijo snovi za reakcijo.

*Alkalna baterija* (AAA, AA, D): anoda je cinkov prah, katoda manganov(IV) oksid $\mathrm{MnO_2}$, elektrolit je pasta kalijevega hidroksida. Napetost je $1{,}5\,\mathrm{V}$. Ko se cink porabi, je baterija prazna in je ne moremo znova napolniti.

*Svinčev akumulator* (avto): anoda je svinec, katoda svinčev(IV) oksid $\mathrm{PbO_2}$, elektrolit raztopina žveplove(VI) kisline. Pri praznjenju na obeh elektrodah nastaja svinčev(II) sulfat. Anoda (−):

$$\mathrm{Pb + SO_4^{2-} \rightarrow PbSO_4 + 2\,e^-}$$

Katoda (+):

$$\mathrm{PbO_2 + 4\,H^+ + SO_4^{2-} + 2\,e^-}$$

$$\mathrm{\rightarrow PbSO_4 + 2\,H_2O}$$

Skupaj:

$$\mathrm{Pb + PbO_2 + 2\,H_2SO_4}$$

$$\mathrm{\rightarrow 2\,PbSO_4 + 2\,H_2O}$$

Kislina se porablja, nastaja voda, zato gostota elektrolita med praznjenjem pada; po gostoti serviser oceni, koliko je akumulator še poln. Ena celica da $2\,\mathrm{V}$, šest zaporedno vezanih $12\,\mathrm{V}$. Pri polnjenju vir poganja obratno reakcijo: akumulator je takrat elektrolizna celica.

*Gorivna celica*: snovi za reakcijo, gorivo in kisik, se sproti dovajajo, zato celica deluje, dokler ju dovajamo. V vodikovi gorivni celici s kislim elektrolitom se na anodi (−) oksidira vodik:

$$\mathrm{H_2 \rightarrow 2\,H^+ + 2\,e^-}$$

Na katodi (+) se reducira kisik:

$$\mathrm{O_2 + 4\,H^+ + 4\,e^- \rightarrow 2\,H_2O}$$

Skupna reakcija je $\mathrm{2\,H_2 + O_2 \rightarrow 2\,H_2O}$, napetost iz tabele $1{,}23 - 0{,}00 = 1{,}23$, torej $1{,}23\,\mathrm{V}$. Edini produkt je voda. Take celice poganjajo vodikove avtomobile in so dajale elektriko vesoljskim ladjam.

**Obratno: elektroliza.** Zdaj primerjaj člen z njegovim nasprotjem. Če na elektrodi priključimo zunanji vir, lahko elektrone porinemo v smer, v katero sami ne bi šli. Taka reakcija se ne zgodi sama od sebe (je nespontana), poganja jo energija vira. To je **elektroliza**.

| | galvanski člen | elektroliza |
|---|---|---|
| reakcija | poteka sama | jo poganja vir |
| energija | kemijska → električna | električna → kemijska |
| anoda | oksidacija, pol (−) | oksidacija, pol (+) |
| katoda | redukcija, pol (+) | redukcija, pol (−) |

Napetost vira mora biti vsaj tolikšna, kot bi jo dal člen iz istih snovi v obratni smeri. Pri elektrolizi raztopine $\mathrm{CuCl_2}$ nastajata baker in klor. Sama od sebe bi tekla obratna reakcija, člen s katodo $\mathrm{Cl_2/Cl^-}$ in anodo $\mathrm{Cu^{2+}/Cu}$, zato je najmanjša napetost $1{,}36 - 0{,}34 = 1{,}02$, torej $1{,}02\,\mathrm{V}$. V praksi potrebujemo nekaj več, okoli $1{,}4\,\mathrm{V}$.

:::premisli
Pri elektrolizi raztopine $\mathrm{CuCl_2}$ se baker izloča na eni elektrodi. Ali je ta elektroda priključena na pozitivni ali negativni pol vira? Zakaj?
---
Na negativni. Ioni $\mathrm{Cu^{2+}}$ morajo za nastanek bakra sprejeti elektrone (redukcija), elektrone pa jim da negativni pol. Ta elektroda je katoda.
:::

V simulaciji spodaj »Galvanski člen in elektroliza« najprej sestavi člen z največjo napetostjo. Nato preklopi na elektrolizo $\mathrm{CuCl_2}$ in napetost vira počasi zmanjšuj. Opazi, pod katero napetostjo se baker preneha izločati. Pri elektrolizi vode, ki jo v šoli pokažejo v Hofmannovem aparatu (treh povezanih steklenih ceveh), nastajata vodik na katodi in kisik na anodi, vodika dvakrat več po prostornini.

**Elektroliza taline.** V talini natrijevega klorida (nad $801\,^\circ\mathrm{C}$) so le ioni $\mathrm{Na^+}$ in $\mathrm{Cl^-}$. Kationi potujejo h katodi (−), anioni k anodi (+). Katoda:

$$\mathrm{Na^+ + e^- \rightarrow Na}$$

Anoda:

$$\mathrm{2\,Cl^- \rightarrow Cl_2 + 2\,e^-}$$

Skupaj: $\mathrm{2\,NaCl(l) \rightarrow 2\,Na(l) + Cl_2(g)}$. Tako v industriji pridobivajo natrij.

**Elektroliza vodne raztopine.** V raztopini so poleg ionov soli še molekule vode, ki se lahko tudi reducirajo ali oksidirajo. Na katodi se reducira delec, ki laže sprejme elektrone (višji $E^\circ$). Ioni zelo reaktivnih kovin, na primer $\mathrm{K^+}$ ($-2{,}93\,\mathrm{V}$) in $\mathrm{Na^+}$ ($-2{,}71\,\mathrm{V}$), sprejemajo elektrone veliko teže kot voda ($-0{,}83\,\mathrm{V}$). Zato se na katodi reducira voda:

$$\mathrm{2\,H_2O + 2\,e^- \rightarrow H_2 + 2\,OH^-}$$

Ioni $\mathrm{Cu^{2+}}$ in $\mathrm{Ag^+}$ imajo višji potencial kot voda, zato se izločijo kot kovina (kot pri $\mathrm{CuCl_2}$).

Na anodi se oksidira delec, ki laže odda elektrone (nižji $E^\circ$). Jodidni ioni ($E^\circ(\mathrm{I_2/I^-}) = +0{,}54\,\mathrm{V}$) oddajo elektrone laže kot voda ($+1{,}23\,\mathrm{V}$). Ioni $\mathrm{NO_3^-}$ in $\mathrm{SO_4^{2-}}$ se ne oksidirajo, zato se ob njih oksidira voda:

$$\mathrm{2\,H_2O \rightarrow O_2 + 4\,H^+ + 4\,e^-}$$

Pri elektrolizi raztopine kalijevega jodida torej na katodi nastajata vodik in ioni $\mathrm{OH^-}$ (fenolftalein ob katodi pordeči), na anodi pa jod (raztopina ob anodi porjavi):

$$\mathrm{2\,I^- \rightarrow I_2 + 2\,e^-}$$

Pri raztopini $\mathrm{NaNO_3}$ ali $\mathrm{H_2SO_4}$ razpada le voda: na katodi nastaja vodik, na anodi kisik, kot v Hofmannovem aparatu. V slanici (koncentrirani raztopini $\mathrm{NaCl}$) se na anodi kljub višjemu potencialu ($E^\circ(\mathrm{Cl_2/Cl^-}) = +1{,}36\,\mathrm{V}$) izloča klor, ker kisik na elektrodah nastaja zelo počasi.

**Koliko snovi nastane: Faradayev zakon.** Vsak ion na elektrodi sprejme ali odda točno določeno število elektronov: $\mathrm{Cu^{2+}}$ dva, $\mathrm{Ag^+}$ enega. To število označimo z $z$. Koliko elektronov steče skozi celico, pove naboj $Q = I \cdot t$: tok v amperih, čas v sekundah, naboj v coulombih. En mol elektronov nosi naboj $96\,500\,\mathrm{C}$; to je **Faradayeva konstanta** $F = 96\,500\,\mathrm{C/mol}$. Množina elektronov je $\dfrac{Q}{F}$, množina izločene snovi $z$-krat manjša, masa pa $m = n \cdot M$. Skupaj:

$$m = \frac{M \cdot I \cdot t}{z \cdot F}$$

To je **Faradayev zakon**: masa snovi, ki se izloči na elektrodi, je sorazmerna naboju, ki steče skozi celico. Iz iste zveze izračunaš tudi čas, tok ali množino, pri plinu pa še prostornino ($V = n \cdot V_m$).

## Rešeni primeri

### Primer 1: člen iz cinka in bakra

V šolski delavnici potopimo cinkovo ploščico v raztopino $\mathrm{ZnSO_4}$, bakreno pa v raztopino $\mathrm{CuSO_4}$, obe s koncentracijo $1\,\mathrm{mol/L}$. Povežemo ju s solnim mostom in voltmetrom. Katera kovina je anoda in kolikšno napetost pokaže voltmeter?

**Podatki:** $E^\circ(\mathrm{Zn^{2+}/Zn}) = -0{,}76\,\mathrm{V}$, $E^\circ(\mathrm{Cu^{2+}/Cu}) = +0{,}34\,\mathrm{V}$, standardni pogoji
**Iščemo:** anodo in napetost $E^\circ_\text{člen}$

:::formula
$E^\circ_\text{člen} = E^\circ_\text{katoda} - E^\circ_\text{anoda}$
:::

**Rešitev:**

1. Nižji potencial ima cink ($-0{,}76\,\mathrm{V}$), zato rad odda elektrone: cink je anoda, baker katoda.
2. $E^\circ_\text{člen} = 0{,}34 - (-0{,}76) = 1{,}10$, torej $1{,}10\,\mathrm{V}$.
3. Odgovor: anoda je cink (negativni pol), voltmeter pokaže $1{,}10\,\mathrm{V}$.

### Primer 2: pobakrenje ključa z elektrolizo

Jeklen ključ želimo prevleči z bakrom. Potopimo ga v raztopino $\mathrm{CuCl_2}$, druga elektroda je grafitna palčica. Na kateri pol vira priključimo ključ in kolikšna je najmanjša napetost vira?

**Podatki:** $E^\circ(\mathrm{Cu^{2+}/Cu}) = +0{,}34\,\mathrm{V}$, $E^\circ(\mathrm{Cl_2/Cl^-}) = +1{,}36\,\mathrm{V}$
**Iščemo:** pol za ključ in najmanjšo napetost $U_\text{min}$

:::formula
$U_\text{min} = E^\circ(\mathrm{Cl_2/Cl^-}) - E^\circ(\mathrm{Cu^{2+}/Cu})$
:::

**Rešitev:**

1. Baker nastane z redukcijo $\mathrm{Cu^{2+} + 2\,e^- \rightarrow Cu}$. Redukcija poteka na katodi, ki je pri elektrolizi negativni pol. Ključ priključimo na (−).
2. Na grafitni anodi (+) se oksidirajo kloridni ioni: $\mathrm{2\,Cl^- \rightarrow Cl_2 + 2\,e^-}$.
3. Sama od sebe bi tekla obratna reakcija, klor bi oksidiral baker z napetostjo $1{,}36 - 0{,}34 = 1{,}02$, torej $1{,}02\,\mathrm{V}$. Vir mora to napetost premagati.
4. Odgovor: ključ na negativni pol, vir z vsaj $1{,}02\,\mathrm{V}$ (v praksi nekaj več). Ker nastaja klor, delamo v zračenem prostoru. Tanka, slabo oprijeta plast bakra nastane na jeklu že brez vira, ker ima železo nižji $E^\circ$ kot baker; enakomerno prevleko da šele elektroliza.

### Primer 3: katera kovina je to

Klepar najde ploščo neznane kovine M. Iz nje in raztopine njenih ionov $\mathrm{M^{2+}}$ sestavimo polčlen, ga povežemo z bakrenim polčlenom in izmerimo $0{,}59\,\mathrm{V}$. Pozitivni pol je baker. Katera kovina je to? Kolikšno napetost bi dala v členu s cinkom?

**Podatki:** $E^\circ_\text{člen} = 0{,}59\,\mathrm{V}$, katoda baker z $E^\circ = +0{,}34\,\mathrm{V}$, $E^\circ(\mathrm{Zn^{2+}/Zn}) = -0{,}76\,\mathrm{V}$, tabela potencialov
**Iščemo:** $E^\circ$ neznane kovine in napetost člena s cinkom

:::formula
$E^\circ_\text{anoda} = E^\circ_\text{katoda} - E^\circ_\text{člen}$
:::

**Rešitev:**

1. Baker je pozitivni pol, torej katoda. Neznana kovina je anoda.
2. $E^\circ_\text{anoda} = 0{,}34 - 0{,}59 = -0{,}25$, torej $-0{,}25\,\mathrm{V}$.
3. V tabeli ima ta potencial nikelj.
4. V členu s cinkom ima nikelj višji potencial, zato je zdaj on katoda: $-0{,}25 - (-0{,}76) = 0{,}51$, torej $0{,}51\,\mathrm{V}$.
5. Odgovor: kovina je nikelj; v členu s cinkom je katoda, napetost je $0{,}51\,\mathrm{V}$. Ista kovina je lahko anoda ali katoda, odvisno od para.

### Primer 4: koliko bakra dobi ključ

Ključ iz primera 2 pobakrimo s tokom $0{,}50\,\mathrm{A}$, ki teče $30\,\mathrm{min}$. Koliko bakra se izloči na ključu? Koliko časa bi moral teči tok, da bi se izločil $1{,}00\,\mathrm{g}$ bakra?

**Podatki:** $I = 0{,}50\,\mathrm{A}$, $t = 30\,\mathrm{min} = 1800\,\mathrm{s}$, $M(\mathrm{Cu}) = 63{,}55\,\mathrm{g/mol}$, $z = 2$ (ker $\mathrm{Cu^{2+} + 2\,e^- \rightarrow Cu}$), $F = 96\,500\,\mathrm{C/mol}$; za drugo vprašanje $m = 1{,}00\,\mathrm{g}$
**Iščemo:** maso bakra $m$; čas $t$ za $1{,}00\,\mathrm{g}$ bakra

:::formula
$m = \dfrac{M \cdot I \cdot t}{z \cdot F}$, torej $t = \dfrac{m \cdot z \cdot F}{M \cdot I}$
:::

**Rešitev:**

1. Naboj: $Q = 0{,}50 \cdot 1800 = 900$, torej $900\,\mathrm{C}$.
2. Množina elektronov: $n(e^-) = \dfrac{900}{96\,500} \approx 0{,}009326$, torej $0{,}009326\,\mathrm{mol}$.
3. Vsak ion $\mathrm{Cu^{2+}}$ sprejme dva elektrona, zato je bakra pol manj:

   $$n(\mathrm{Cu}) = \frac{0{,}009326}{2}$$

   $$n(\mathrm{Cu}) = 0{,}004663\,\mathrm{mol}$$
4. Masa bakra:

   $$m = 0{,}004663 \cdot 63{,}55$$

   $$m \approx 0{,}296\,\mathrm{g}$$
5. Čas za $1{,}00\,\mathrm{g}$ bakra:

   $$t = \frac{1{,}00 \cdot 2 \cdot 96\,500}{63{,}55 \cdot 0{,}50} \approx 6074\,\mathrm{s}$$
6. Odgovor: v pol ure se na ključu izloči $0{,}296\,\mathrm{g}$ bakra. Za $1{,}00\,\mathrm{g}$ bi moral tok teči $6074\,\mathrm{s}$, približno $101\,\mathrm{min}$.

### Primer 5: zdaj ti

Ograja je iz pocinkanega jekla. Na mestu, kjer je cinkova plast opraskana, se v dežju stikata cink in železo. Katera kovina je anoda in kolikšna je napetost takega člena?

**Podatki:** $E^\circ(\mathrm{Zn^{2+}/Zn}) = -0{,}76\,\mathrm{V}$, $E^\circ(\mathrm{Fe^{2+}/Fe}) = -0{,}44\,\mathrm{V}$
**Iščemo:** anodo in $E^\circ_\text{člen}$

:::formula
$E^\circ_\text{člen} = E^\circ_\text{katoda} - E^\circ_\text{anoda}$
:::

**Rešitev:**

1. Primerjaj potenciala: nižjega ima cink.
2. Določi katodo, izračunaj napetost in premisli, katera kovina se raztaplja.

:::premisli
Katera kovina je anoda, kolikšna je napetost in katera kovina se raztaplja?
---
Cink je anoda, železo katoda: $E^\circ_\text{člen} = -0{,}44 - (-0{,}76) = 0{,}32\,\mathrm{V}$. Raztaplja (oksidira) se cink, železo ostane zaščiteno, dokler je cinka dovolj.
:::

## Pogoste napake

- **»Anoda je vedno negativna.«** To velja samo za galvanski člen. Pri elektrolizi je anoda priključena na (+). Zanesljivo pravilo je drugo: na anodi je vedno oksidacija, na katodi vedno redukcija.
- **Odštevanje v napačnem vrstnem redu ali seštevanje.** Za cink in baker $-0{,}76 - 0{,}34$ da negativno število, $-0{,}76 + 0{,}34$ pa $-0{,}42$. Obe sta napačni. Od potenciala katode (višjega) odšteješ potencial anode.
- **Potencial pomnožen s koeficientom.** Pri členu cinka in srebra polreakcijo srebra pomnožimo z $2$, potenciala pa ne: $0{,}80 - (-0{,}76) = 1{,}56\,\mathrm{V}$, ne $2{,}36\,\mathrm{V}$. $E^\circ$ pove, kako rad par sprejema elektrone, ne koliko jih je.
- **Večja elektroda, večja napetost.** Velikost vpliva na to, koliko časa člen deluje, napetost pa je odvisna od snovi.
- **Elektroliza steče pri vsaki napetosti.** Vir mora premagati vsaj napetost obratnega člena, sicer se na elektrodah nič ne izloča.

## Povzetek

- Galvanski člen loči polreakciji redoks reakcije; elektroni gredo po žici, solni most sklene krog. Kemijska energija se spremeni v električno.
- Anoda: oksidacija. Katoda: redukcija. V galvanskem členu je anoda (−), pri elektrolizi (+).
- Standardni elektrodni potencial $E^\circ$ je napetost polreakcije (redukcije) proti vodikovi elektrodi ($0\,\mathrm{V}$) pri $1\,\mathrm{mol/L}$, $25\,\mathrm{°C}$ in $100\,\mathrm{kPa}$.
- Višji $E^\circ$: rad sprejema elektrone, katoda. Nižji: rad oddaja, anoda.
- Napetost člena: $E^\circ_\text{člen} = E^\circ_\text{katoda} - E^\circ_\text{anoda}$; Zn in Cu dasta $1{,}10\,\mathrm{V}$. Koeficienti in velikost elektrod nanjo ne vplivajo.
- Elektroliza poganja nespontano reakcijo z zunanjim virom; najmanjša napetost je enaka napetosti obratnega člena ($\mathrm{CuCl_2}$: $1{,}02\,\mathrm{V}$).
- V vodni raztopini se na katodi namesto $\mathrm{K^+}$ ali $\mathrm{Na^+}$ reducira voda ($\mathrm{H_2}$ in $\mathrm{OH^-}$); $\mathrm{I^-}$ se oksidira v $\mathrm{I_2}$, ob $\mathrm{NO_3^-}$ in $\mathrm{SO_4^{2-}}$ se oksidira voda v $\mathrm{O_2}$.
- **Faradayev zakon**: $m = \dfrac{M \cdot I \cdot t}{z \cdot F}$, $F = 96\,500\,\mathrm{C/mol}$.

## Drugače: Na sliki

Potenciale postavi na premico in si jo predstavljaj kot klanec, ki se spušča od leve proti desni:

:::risba premica
opis: Premica standardnih potencialov od −2,5 do 1 volta. Točke: magnezij pri −2,37, cink pri −0,76, vodik pri 0, baker pri 0,34, srebro pri 0,80. Lok od cinka do bakra je označen z 1,10 V.
od: -2,5
do: 1
korak: 0,5
oznake: 1
točka: -2,37 | Mg
točka: -0,76 | Zn
točka: 0 | H_2
točka: 0,34 | Cu
točka: 0,8 | Ag
skok: -0,76 -> 0,34 | 1,10 V
podnapis: Elektroni gredo od leve točke k desni; razdalja je napetost člena.
:::

Elektroni v členu sami od sebe tečejo od leve točke (anoda) proti desni (katoda), kot voda teče po klancu navzdol. Napetost je razdalja med točkama. Magnezij in srebro sta najdlje narazen, zato bi njun člen dal največjo napetost na sliki. Pri elektrolizi vir elektrone potiska v obratni smeri, »navkreber«.

## Drugače: Iz vsakdanjega življenja

- **Bojler.** V jeklenem kotlu je magnezijeva palica. Magnezij ima veliko nižji potencial kot železo, zato je anoda in se počasi raztaplja namesto kotla. Serviser jo po nekaj letih zamenja.
- **Streha in žlebovi.** Baker in jeklo ne smeta biti v neposrednem stiku. Jeklo bi bilo anoda in bi hitro zarjavelo. Klepar zato uporablja bakrene ali nerjavne žeblje.
- **Pocinkana ograja.** Cink varuje jeklo tudi tam, kjer je opraskan, ker je anoda on.
- **Avtomobilski akumulator.** Ob zagonu motorja deluje kot galvanski člen. Med vožnjo ga alternator polni: takrat je elektrolizna celica in reakcija teče nazaj.
- **Pokromane pipe in pozlačen nakit.** Tanka plast kovine nastane z elektrolizo, predmet je katoda.

## Preveri se

? Katera vrstica pravilno opiše elektrolizo?
- anoda (−) z oksidacijo, katoda (+) z redukcijo
~ To so predznaki galvanskega člena. Pri elektrolizi vir zamenja pola.
+ anoda (+) z oksidacijo, katoda (−) z redukcijo
- anoda (+) z redukcijo, katoda (−) z oksidacijo
~ Na anodi je vedno oksidacija, na katodi vedno redukcija, tudi pri elektrolizi.
> Ime elektrode pove polreakcijo (anoda: oksidacija), predznak pa je pri elektrolizi obraten kot v galvanskem členu.

? Oceni napetost člena iz magnezija in bakra.
- okoli $2{,}0\,\mathrm{V}$
~ Tako dobiš, če potenciala sešteješ: $-2{,}37 + 0{,}34$. Napetost je razlika.
- okoli $1{,}1\,\mathrm{V}$
~ $1{,}10\,\mathrm{V}$ velja za cink in baker. Napetost je odvisna od obeh kovin, ne le od bakra.
+ okoli $2{,}7\,\mathrm{V}$
> $E^\circ_\text{člen} = 0{,}34 - (-2{,}37) = 2{,}71\,\mathrm{V}$; magnezij je anoda.

? Zakaj galvanski člen brez solnega mostu ne daje toka?
- Ker po solnem mostu tečejo elektroni iz ene čaše v drugo.
~ Elektroni tečejo samo po žici. Po mostu se premikajo ioni.
+ Ker se brez gibanja ionov raztopini naelektrita in krog ni sklenjen.
- Ker se brez mostu raztopini ne moreta pomešati.
~ Mešanja raztopin si ne želimo: bakrovi ioni bi prišli do cinka in elektroni bi preskočili neposredno, brez toka po žici.
> Ob anodi nastajajo pozitivni ioni, ob katodi jih zmanjkuje. Ioni iz mostu naboj izenačijo in sklenejo krog.

? Člen iz srebra (katoda, $+0{,}80\,\mathrm{V}$) in neznane kovine da $1{,}24\,\mathrm{V}$. Katera kovina je to?
- baker
~ Baker s srebrom da le $0{,}80 - 0{,}34 = 0{,}46\,\mathrm{V}$. Za $1{,}24\,\mathrm{V}$ mora imeti anoda negativen potencial: $E^\circ_\text{anoda} = E^\circ_\text{katoda} - E^\circ_\text{člen}$.
- cink
~ Cink s srebrom da $0{,}80 - (-0{,}76) = 1{,}56\,\mathrm{V}$, kar je preveč.
+ železo
- nikelj
~ Nikelj s srebrom da $0{,}80 - (-0{,}25) = 1{,}05\,\mathrm{V}$, kar je premalo.
> $E^\circ_\text{anoda} = 0{,}80 - 1{,}24 = -0{,}44\,\mathrm{V}$, kar je potencial železa.

? Zakaj ima jeklen bojler v notranjosti magnezijevo palico?
- Magnezij ima višji potencial kot železo, zato elektrone potegne iz jekla.
~ Magnezij ima nižji potencial ($-2{,}37\,\mathrm{V}$ proti $-0{,}44\,\mathrm{V}$). Elektrone oddaja, ne jemlje.
- Magnezij se reducira in na jeklu ustvari zaščitno plast.
~ Magnezij v tem členu ne sprejema elektronov. Je anoda in se oksidira.
+ Magnezij je anoda in se oksidira namesto železa, ki je katoda.
- Magnezij poveča napetost in tako hitreje segreje vodo.
~ Vodo segreva električni grelec. Palica le varuje kotel pred rjo.
> Kovina z nižjim $E^\circ$ je v členu anoda in se raztaplja. Ko se magnezij porabi, ga zamenjajo, sicer začne rjaveti kotel.

? Galvanski člen sestavimo iz niklja ($E^\circ(\mathrm{Ni^{2+}/Ni}) = -0{,}25\,\mathrm{V}$) in srebra ($E^\circ(\mathrm{Ag^+/Ag}) = +0{,}80\,\mathrm{V}$). Kolikšna je njegova standardna napetost v voltih?
= 1,05 V | 0,01
~ 0,55 | Potenciala si seštel. Napetost je razlika $E^\circ_\text{katoda} - E^\circ_\text{anoda} = 0{,}80 - (-0{,}25)$.
~ 1,85 | Potencial srebra si pomnožil s koeficientom $2$ iz enačbe. Standardnih potencialov ne množimo s koeficienti.
> Srebro ima višji potencial in je katoda, nikelj je anoda: $E^\circ_\text{člen} = 0{,}80\,\mathrm{V} - (-0{,}25\,\mathrm{V}) = 1{,}05\,\mathrm{V}$.

? Galvanski člen s cinkovo anodo ($E^\circ = -0{,}76\,\mathrm{V}$) ima standardno napetost $1{,}56\,\mathrm{V}$. Kolikšen je standardni potencial katode v voltih?
= 0,80 V | 0,01
~ 2,32 | Anodni potencial si odštel. Iz $E^\circ_\text{člen} = E^\circ_\text{katoda} - E^\circ_\text{anoda}$ sledi $E^\circ_\text{katoda} = E^\circ_\text{člen} + E^\circ_\text{anoda} = 1{,}56 + (-0{,}76)$.
~ -2,32 | Napetost člena je razlika potencialov, katoda ima višji potencial od anode.
> $E^\circ_\text{katoda} = E^\circ_\text{člen} + E^\circ_\text{anoda} = 1{,}56\,\mathrm{V} - 0{,}76\,\mathrm{V} = 0{,}80\,\mathrm{V}$. To je srebro.

? Kateri par polreakcij poteka pri elektrolizi vodne raztopine kalijevega jodida?
- katoda: $\mathrm{K^+ + e^- \rightarrow K}$; anoda: $\mathrm{2\,I^- \rightarrow I_2 + 2\,e^-}$
~ Tako bi bilo pri elektrolizi taline KI, kjer vode ni. V raztopini voda ($-0{,}83\,\mathrm{V}$) sprejema elektrone veliko laže kot $\mathrm{K^+}$ ($-2{,}93\,\mathrm{V}$).
+ katoda: $\mathrm{2\,H_2O + 2\,e^- \rightarrow H_2 + 2\,OH^-}$; anoda: $\mathrm{2\,I^- \rightarrow I_2 + 2\,e^-}$
- katoda: $\mathrm{2\,H_2O + 2\,e^- \rightarrow H_2 + 2\,OH^-}$; anoda: $\mathrm{2\,H_2O \rightarrow O_2 + 4\,H^+ + 4\,e^-}$
~ Tako je pri raztopini $\mathrm{NaNO_3}$. Jodidni ioni ($+0{,}54\,\mathrm{V}$) oddajo elektrone laže kot voda ($+1{,}23\,\mathrm{V}$), zato na anodi nastaja jod.
- katoda: $\mathrm{2\,I^- \rightarrow I_2 + 2\,e^-}$; anoda: $\mathrm{2\,H_2O + 2\,e^- \rightarrow H_2 + 2\,OH^-}$
~ Polreakciji sta zamenjani. Na katodi je vedno redukcija (sprejem elektronov), na anodi oksidacija.
> Na katodi se reducira voda, ker $\mathrm{K^+}$ elektrone sprejema veliko teže. Na anodi se oksidirajo jodidni ioni, ker elektrone oddajo laže kot voda. Ob katodi nastaja vodik in raztopina postane bazična, ob anodi nastaja rjav jod.

? Dijaki v Hofmannovem aparatu elektrolizirajo vodo z malo žveplove(VI) kisline. Tok $0{,}50\,\mathrm{A}$ teče $965\,\mathrm{s}$. Koliko mililitrov vodika nastane na katodi? Pri pogojih v učilnici je $V_m = 24{,}5\,\mathrm{L/mol}$, $F = 96\,500\,\mathrm{C/mol}$.
= 61,3 mL | 0,5
~ 122,5 | Pozabil si deliti z $z = 2$: za eno molekulo $\mathrm{H_2}$ sta potrebna dva elektrona.
~ 30,6 | To je prostornina kisika na anodi, kjer je $z = 4$. Vodika je dvakrat več.
~ 0,0613 | To je prostornina v litrih. Odgovor vpiši v mililitrih.
> $Q = 0{,}50 \cdot 965 = 482{,}5\,\mathrm{C}$, $n(e^-) = \dfrac{482{,}5}{96\,500} = 0{,}00500\,\mathrm{mol}$. Za molekulo $\mathrm{H_2}$ sta potrebna dva elektrona, zato $n(\mathrm{H_2}) = 0{,}00250\,\mathrm{mol}$ in $V = 0{,}00250 \cdot 24{,}5 \approx 0{,}0613\,\mathrm{L} = 61{,}3\,\mathrm{mL}$.

? Kaj se dogaja v svinčevem akumulatorju, ko poganja zaganjalnik avtomobila?
- Na anodi se svinčev(IV) oksid reducira v svinec.
~ $\mathrm{PbO_2}$ je katoda. Na anodi je oksidacija: svinec se oksidira v $\mathrm{PbSO_4}$.
+ Na obeh elektrodah nastaja $\mathrm{PbSO_4}$, koncentracija žveplove(VI) kisline pada.
- Žveplova(VI) kislina nastaja, zato gostota elektrolita raste.
~ To se dogaja pri polnjenju. Pri praznjenju se kislina porablja in nastaja voda.
- Akumulator deluje kot elektrolizna celica.
~ Med praznjenjem reakcija poteka sama: akumulator je galvanski člen. Elektrolizna celica je med polnjenjem.
> Praznjenje: $\mathrm{Pb + PbO_2 + 2\,H_2SO_4 \rightarrow 2\,PbSO_4 + 2\,H_2O}$. Svinec se oksidira, svinčev(IV) oksid reducira, oba v $\mathrm{PbSO_4}$; kislina se porablja, zato gostota elektrolita pada.

<<RACUN
vrednost: 0.50*1800 | 900
vrednost: 900/96500 | 0.009326
vrednost: 63.55*0.50*1800/(2*96500) | 0.296
vrednost: 1.00*2*96500/(63.55*0.50) | 6074
vrednost: 0.50*965/96500/2*24.5*1000 | 61.3
kemija: 2 NaCl -> 2 Na + Cl2
kemija: Pb + PbO2 + 2 H2SO4 -> 2 PbSO4 + 2 H2O
kemija: 2 H2 + O2 -> 2 H2O
kemija: 2 KI + 2 H2O -> 2 KOH + H2 + I2
molska: Cu | 63.55
>>

:::simboli
E | standardni elektrodni potencial $E^\circ$ (katoda, anoda); z indeksom člen napetost člena | E^\circ_\text{člen} = E^\circ_\text{katoda} - E^\circ_\text{anoda} | V | proti vodikovi elektrodi; Cu: $+0{,}34\,\mathrm{V}$
U_\text{min} | najmanjša napetost vira pri elektrolizi | | V | napetost obratnega člena
m | masa izločene snovi | m = \frac{M \cdot I \cdot t}{z \cdot F} | g |
M | molska masa | | g/mol |
I | električni tok | | A |
t | čas elektrolize | | s | minute pretvori v sekunde
z | število elektronov na delec v polreakciji | | – | za $\mathrm{Cu^{2+}}$ je $z = 2$
F | Faradayeva konstanta | | C/mol | $96\,500\,\mathrm{C/mol}$, naboj enega mola elektronov
Q | električni naboj | Q = I \cdot t | C |
n | množina snovi | n = \frac{m}{M} | mol |
V_m | molska prostornina plina | | L/mol | $24{,}5\,\mathrm{L/mol}$ pri $25\,^\circ\mathrm{C}$ in $101{,}3\,\mathrm{kPa}$
:::
