---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Kilogram vode z $90\,^\circ\mathrm{C}$ in kilogram vode z $10\,^\circ\mathrm{C}$ zmešamo v loncu: oba končata pri $50\,^\circ\mathrm{C}$. Nato isti količini pošljemo druga mimo druge po dolgi dvojni cevi, vsako s svoje strani. Hladna voda lahko izstopi z $80\,^\circ\mathrm{C}$, topla pa z $20\,^\circ\mathrm{C}$. Hladna je na koncu **toplejša** od tople in noben zakon termodinamike ni kršen.

Ta na videz nemogoči izid vsak dan izkorišča mlekarna. Pasterizator mora mleko segreti s $4\,^\circ\mathrm{C}$ na $72\,^\circ\mathrm{C}$ in ga takoj spet ohladiti. V regeneratorju, delu naprave, kjer vroče pasterizirano mleko greje dotekajoče hladno, se vrne $95\,\%$ te toplote. Hladno mleko pride iz njega že s $68{,}6\,^\circ\mathrm{C}$, grelnik doda le zadnje $3{,}4\,\mathrm{K}$. Cena za to je velika površina plošč. Kako velika, pove ena sama količina: **logaritemska srednja temperaturna razlika**.

## Razlaga

### En primer do konca: dvojna cev v laboratoriju

Naprava za vajo je sestavljena iz dveh soosnih cevi. Po notranji teče topla voda, po kolobarju okrog nje hladna, v nasprotni smeri. Ko se termometri umirijo, odčitamo:

| Tok | Pretok | Vstop | Izstop |
|---|---|---|---|
| topla | $0{,}050\,\mathrm{kg/s}$ | $60\,^\circ\mathrm{C}$ | $40\,^\circ\mathrm{C}$ |
| hladna | $0{,}100\,\mathrm{kg/s}$ | $15\,^\circ\mathrm{C}$ | $25\,^\circ\mathrm{C}$ |

Najprej bilanca. Topla voda odda $0{,}050 \cdot 4180 \cdot 20\,\mathrm{W} = 4180\,\mathrm{W}$, hladna sprejme $0{,}100 \cdot 4180 \cdot 10\,\mathrm{W} = 4180\,\mathrm{W}$. Števili se ujemata, zato so izgube v okolico zanemarljive.

Iz lekcije o prestopu toplote poznaš $\Phi = UA\,\Delta T$, kjer je $U$ toplotna prehodnost stene z obema prestopoma. Za to cev je $U = 1100\,\mathrm{W/(m^2\,K)}$. Kolikšna je potem njena površina? Zatakne se pri $\Delta T$. Na toplem koncu, kjer topla voda vstopa in hladna izstopa, je razlika $60 - 25 = 35\,\mathrm{K}$. Na drugem koncu je $40 - 15 = 25\,\mathrm{K}$. Vmes je vsakič drugačna.

Cev zato v mislih razrežemo na pet odsekov, od katerih vsak prenese petino toka, $836\,\mathrm{W}$. Topla voda se v vsakem ohladi za $4\,\mathrm{K}$, hladna segreje za $2\,\mathrm{K}$, razlika se torej od odseka do odseka spremeni za $2\,\mathrm{K}$. V sredinah odsekov je $34$, $32$, $30$, $28$ in $26\,\mathrm{K}$.

| Odsek | $\Delta T$ v K | $A_i = 836/(1100\,\Delta T)$ v $\mathrm{m^2}$ |
|---|---|---|
| 1 | $34$ | $0{,}0224$ |
| 2 | $32$ | $0{,}0238$ |
| 3 | $30$ | $0{,}0253$ |
| 4 | $28$ | $0{,}0271$ |
| 5 | $26$ | $0{,}0292$ |

Vsota je približno $0{,}128\,\mathrm{m^2}$. Odseki niso enaki: kjer je razlika manjša, je za isti tok potrebne več površine. Če bi hoteli isto površino dobiti z eno samo »srednjo« razliko, bi morala biti

$$\Delta T_\mathrm{sr} = 4180/(1100 \cdot 0{,}128)\,\mathrm{K} \approx 29{,}7\,\mathrm{K}$$

To je malo **manj** od aritmetične sredine $30\,\mathrm{K}$, ker odseki z majhno razliko zavzamejo več cevi.

:::risba graf
opis: Protitok. Vodoravno je delež površine od 0 do 1, navpično temperatura. Topla voda se od leve proti desni ohladi s 60 °C na 40 °C. Hladna teče od desne proti levi in se segreje s 15 °C na 25 °C. Razlika je levo 35 K, desno 25 K.
x: 0 .. 1 | 0,2 | delež površine
y: 0 .. 70 | 10 | T [°C]
f: -10 + 70*exp(-0,33647*x) | oranžna debelo | 0 .. 1
f: -10 + 35*exp(-0,33647*x) | modra debelo | 0 .. 1
puščica: 0,45; 57 -> 0,65; 53,5 | topla | nad | oranžna
puščica: 0,65; 13,5 -> 0,45; 15,5 | hladna | pod | modra
črta: 0,02; 25 -> 0,02; 59 | siva črtkano
napis: 0,04; 35 | 35 K | desno
črta: 0,98; 15,5 -> 0,98; 40 | siva črtkano
napis: 0,96; 33 | 25 K | levo
podnapis: Protitok v laboratorijski dvojni cevi
:::

### Vrste prenosnikov in tokov

Primer nas je že opremil s pojmi, ki jih zdaj samo še natančno poimenujemo.

**Definicija.** **Toplotni prenosnik** (rekuperator v širšem pomenu) je naprava, v kateri toplota prehaja med tekočinama skozi steno, ne da bi se tekočini mešali. Pri **sotoku** tečeta tekočini vzdolž stene v isto smer, pri **protitoku** v nasprotno, pri **križnem toku** pravokotno druga na drugo.

Po zgradbi ločimo tri pogoste vrste. **Dvojna cev** je preprosta in ima malo površine. **Plaščno-cevni prenosnik** je snop cevi v skupnem plašču; prenese visoke tlake. **Ploščni prenosnik** je sklad tankih narebrenih plošč; ima velik $U$ in ga je mogoče razstaviti ter očistiti, zato je običajen v živilstvu.

Označimo toplo tekočino z indeksom $\mathrm{t}$, hladno s $\mathrm{h}$, vstop z $1$, izstop z $2$. Zmnožek $C = \dot{m}c_p$ je **toplotna kapaciteta toka** v $\mathrm{W/K}$: pove, koliko vatov spremeni temperaturo toka za en kelvin.

$$\Phi = C_\mathrm{t}\,(T_\mathrm{t1} - T_\mathrm{t2})$$

$$\Phi = C_\mathrm{h}\,(T_\mathrm{h2} - T_\mathrm{h1})$$

To je bilanca. Velja za vsak prenosnik brez izgub, ne pove pa nič o velikosti. Velikost doda šele enačba za prenos.

### Od petih odsekov do logaritma

Pet odsekov nadomestimo z neskončno tankimi. Privzamemo pogoje:

1. stanje je stacionarno, izgub v okolico ni;
2. prehodnost $U$ je vzdolž stene stalna;
3. $c_p$ obeh tekočin je stalen (ali pa tekočina pri stalni temperaturi kondenzira oziroma vre);
4. tekočini tečeta v čistem sotoku ali čistem protitoku, prevod vzdolž toka je zanemarljiv.

**Izrek.** Pri teh pogojih je

$$\Phi = UA\,\Delta T_\mathrm{ln}, \qquad \Delta T_\mathrm{ln} = \frac{\Delta T_1 - \Delta T_2}{\ln(\Delta T_1/\Delta T_2)},$$

kjer sta $\Delta T_1$ in $\Delta T_2$ razliki med toplo in hladno tekočino na enem in na drugem **koncu prenosnika**. Količina $\Delta T_\mathrm{ln}$ je **logaritemska srednja temperaturna razlika**. Če je $\Delta T_1 = \Delta T_2$, je $\Delta T_\mathrm{ln} = \Delta T_1$.

**Izpeljava.** Naj $\varphi$ pomeni tok, ki se prenese od prvega konca do izbranega mesta; na celem prenosniku naraste od $0$ do $\Phi$.

1. Ker sta kapaciteti tokov stalni, se temperatura vsake tekočine spreminja premo sorazmerno s $\varphi$. Tudi njuna razlika $\Delta T$ je zato linearna funkcija $\varphi$ z naklonom

$$\frac{\mathrm{d}(\Delta T)}{\mathrm{d}\varphi} = \frac{\Delta T_2 - \Delta T_1}{\Phi}.$$

2. Skozi košček površine $\mathrm{d}A$ preide $\mathrm{d}\varphi = U\,\Delta T\,\mathrm{d}A$.
3. Vstavimo v prvi korak in ločimo spremenljivki:

$$\frac{\mathrm{d}(\Delta T)}{\Delta T} = \frac{\Delta T_2 - \Delta T_1}{\Phi}\,U\,\mathrm{d}A.$$

4. Integriramo po vsej površini:

   $$\ln(\Delta T_2/\Delta T_1) = (\Delta T_2 - \Delta T_1)\,UA/\Phi$$

5. Izrazimo $\Phi$ in obrnemo oba predznaka, kar da izrek. ∎

V izpeljavi nismo nikjer uporabili smeri toka. Vzrok je korak 1: v sotoku in v protitoku je $\Delta T$ linearna v $\varphi$. Smer določi samo, **kateri temperaturi se srečata na istem koncu**.

Za laboratorijsko cev je

$$\Delta T_\mathrm{ln} = (35 - 25)/\ln(35/25) \approx 29{,}72\,\mathrm{K}$$

in

$$A = 4180/(1100 \cdot 29{,}72)\,\mathrm{m^2} \approx 0{,}128\,\mathrm{m^2}$$

Pet odsekov je dalo praktično isto.

:::premisli
Izrek primer $\Delta T_1 = \Delta T_2$ obravnava posebej. Vstavi v formulo razliki iz regeneratorja v uvodu ($3{,}4\,\mathrm{K}$ in $3{,}4\,\mathrm{K}$): zakaj je posebna obravnava potrebna? Nato iz koraka 1 izpeljave utemelji vrednost, ki jo navaja izrek.
---
Formula da $0/0$, torej ničesar. Izpeljava pa pove vse: naklon v koraku 1 je $0$, zato je $\Delta T$ povsod enaka in srednja razlika je kar $3{,}4\,\mathrm{K}$. Isto dobimo z limito. Do tega pride pri protitoku z enakima kapacitetama tokov.
:::

### Sotok ali protitok

Isto cev priključimo tako, da obe vodi vstopita na istem koncu, in zahtevamo iste vstopne in izstopne temperature. Na vstopu je razlika $60 - 15 = 45\,\mathrm{K}$, na izstopu $40 - 25 = 15\,\mathrm{K}$. Zato je

$$\Delta T_\mathrm{ln} = (45 - 15)/\ln(45/15) \approx 27{,}31\,\mathrm{K}$$

in potrebna površina $0{,}139\,\mathrm{m^2}$, devet odstotkov več.

:::risba graf
opis: Sotok pri istih temperaturah. Obe tekočini vstopita levo. Topla se ohladi s 60 °C na 40 °C, hladna segreje s 15 °C na 25 °C. Krivulji se približujeta druga drugi; razlika je levo 45 K, desno 15 K. Črtkana vodoravna črta pri 30 °C je temperatura, ki bi jo obe dosegli v neskončno dolgi cevi.
x: 0 .. 1 | 0,2 | delež površine
y: 0 .. 70 | 10 | T [°C]
f: 30 + 30*exp(-1,09861*x) | oranžna debelo | 0 .. 1
f: 30 - 15*exp(-1,09861*x) | modra debelo | 0 .. 1
črta: 0; 30 -> 1; 30 | siva črtkano
puščica: 0,4; 56 -> 0,6; 52 | topla | nad | oranžna
puščica: 0,4; 12,5 -> 0,6; 14,5 | hladna | pod | modra
napis: 0,03; 38 | 45 K | desno
napis: 0,97; 34 | 15 K | levo
podnapis: Sotok pri istih vstopnih in izstopnih temperaturah
:::

Kaj pa, če pri istih vstopih cev podaljšamo na štirikratno površino? Napovej, v katerem načinu bo hladna voda na izstopu toplejša od tople, nato preizkusi.

:::skica prenosnik/smer
opis: Interaktivna skica. Laboratorijska dvojna cev: topla voda 0,050 kg/s vstopi s 60 °C, hladna 0,100 kg/s s 15 °C, prehodnost je 1100 W/(m² K). Na začetku je protitok s površino 0,128 m², topla izstopi s 40 °C, hladna s 25 °C, logaritemska srednja razlika je 29,7 K, tok 4,18 kW. Učenec spreminja površino in preklaplja med protitokom in sotokom. Pri štirikratni površini hladna voda v protitoku izstopi s 34,1 °C, topla z 21,7 °C; v sotoku se obe le približata 30 °C, temperaturi mešanice, in hladna ostane hladnejša.
:::

V sotoku se temperaturi bližata skupni vrednosti, zato hladna tekočina na izstopu **nikoli ne preseže** tople. V protitoku izstopajoča hladna tekočina sreča toplo ob njenem vstopu, zato ta omejitev odpade.

**Izrek.** Pri istih vstopnih in izstopnih temperaturah, za katere sta mogoča oba načina, je $\Delta T_\mathrm{ln}$ v protitoku večja kot v sotoku, če se spremenita temperaturi obeh tekočin. Če se ena ne spreminja (kondenzacija, vrenje), sta enaki. Dokaz je v razdelku Za izpit.

Sotok kljub temu ni brez pomena. Stena ima v njem najbolj izenačeno temperaturo, hladna tekočina pa nikjer ne pride v stik z zelo vročo steno. To izkoristijo pri snoveh, ki se zažgejo.

:::premisli
V prenosniku na eni strani kondenzira para pri $120\,^\circ\mathrm{C}$, na drugi se segreva voda. Sodelavec želi zamenjati priključka vode, da bi »dobil protitok« in večji toplotni tok. Primerjaj razliki na obeh koncih pred zamenjavo in po njej ter povej, za koliko se bo tok povečal.
---
Nič. Para ima vzdolž vse površine isto temperaturo, zato sta razliki na koncih v obeh primerih isti, le zamenjani. $\Delta T_\mathrm{ln}$ se ob zamenjavi $\Delta T_1$ in $\Delta T_2$ ne spremeni.
:::

### Obloge in popravek za zapletene tokove

Med obratovanjem se na steni nabirajo vodni kamen, usedline in mikrobne prevleke. Vsaka obloga je dodaten zaporeden upor. S **faktorjem mašenja** $R_f$ (enota $\mathrm{m^2\,K/W}$) to zapišemo za tanko steno debeline $d$ kot

$$\frac{1}{U} = \frac{1}{\alpha_\mathrm{t}} + R_{f,\mathrm{t}} + \frac{d}{\lambda_\mathrm{s}} + R_{f,\mathrm{h}} + \frac{1}{\alpha_\mathrm{h}}.$$

Pri križnem toku in pri plaščno-cevnem prenosniku z več prehodi tok ni niti čisti sotok niti čisti protitok. Tedaj izračunamo $\Delta T_\mathrm{ln}$ **za protitok** in jo pomnožimo s popravnim faktorjem $F \le 1$ iz diagramov: $\Phi = UAF\,\Delta T_\mathrm{ln}$. Dobro izbrana izvedba ima $F$ nad $0{,}8$.

### Postopek

(1) Iz bilance določi $\Phi$ in manjkajočo temperaturo ali pretok. (2) Skiciraj oba toka in na vsak konec prenosnika zapiši obe temperaturi. (3) Izračunaj $\Delta T_1$, $\Delta T_2$ in $\Delta T_\mathrm{ln}$. (4) Določi $U$ iz prestopnosti, stene in oblog. (5) Izračunaj $A = \Phi/(U\Delta T_\mathrm{ln})$. (6) Preveri: $\Delta T_\mathrm{ln}$ mora ležati med obema končnima razlikama in biti pod njuno aritmetično sredino.

## Rešeni primeri

### Primer 1 (lažji): hladilnik kalilnega olja

V kalilnici žareče jeklene dele potapljajo v olje, ki se pri tem greje. Olje ($1{,}2\,\mathrm{kg/s}$, $c_p = 2000\,\mathrm{J/(kg\,K)}$) hladimo z $90\,^\circ\mathrm{C}$ na $50\,^\circ\mathrm{C}$ z vodo, ki se v protitoku segreje z $20\,^\circ\mathrm{C}$ na $40\,^\circ\mathrm{C}$. Prehodnost je $350\,\mathrm{W/(m^2\,K)}$. Kolikšna površina je potrebna?

**Podatki:** $\dot{m}_t = 1{,}2\,\mathrm{kg/s}$, $c_p = 2000\,\mathrm{J/(kg\,K)}$, $T_\mathrm{t1} = 90\,^\circ\mathrm{C}$, $T_\mathrm{t2} = 50\,^\circ\mathrm{C}$, $T_\mathrm{h1} = 20\,^\circ\mathrm{C}$, $T_\mathrm{h2} = 40\,^\circ\mathrm{C}$, $U = 350\,\mathrm{W/(m^2\,K)}$, protitok
**Iščemo:** površino $A$

:::formula
$\Phi = \dot{m}_tc_p\,(T_\mathrm{t1} - T_\mathrm{t2})$, $\Delta T_\mathrm{ln} = \dfrac{\Delta T_1 - \Delta T_2}{\ln(\Delta T_1/\Delta T_2)}$, $A = \Phi/(U\Delta T_\mathrm{ln})$
:::

**Rešitev:**

1. Olje odda

   $$\Phi = 1{,}2 \cdot 2000 \cdot 40\,\mathrm{W} = 96\,000\,\mathrm{W}$$

2. V protitoku vstopajoče olje sreča izstopajočo vodo: $\Delta T_1 = 90 - 40 = 50\,\mathrm{K}$. Na drugem koncu je $\Delta T_2 = 50 - 20 = 30\,\mathrm{K}$.
3. Srednja razlika:

   $$\Delta T_\mathrm{ln} = (50 - 30)/\ln(50/30) \approx 39{,}2\,\mathrm{K}$$

   To je malo pod aritmetično sredino $40\,\mathrm{K}$.

4. Odgovor:

   $$A = 96\,000/(350 \cdot 39{,}15)\,\mathrm{m^2} \approx 7{,}0\,\mathrm{m^2}$$

### Primer 2: segrevanje vode s paro

V kotlovnici se $0{,}50\,\mathrm{kg/s}$ vode segreva z $20\,^\circ\mathrm{C}$ na $80\,^\circ\mathrm{C}$ v cevi z zunanjim premerom $25\,\mathrm{mm}$. Na zunanji strani kondenzira nasičena para pri $120\,^\circ\mathrm{C}$, ki pri kondenzaciji odda $2{,}20\,\mathrm{MJ/kg}$. Prehodnost glede na zunanjo ploščino je $1500\,\mathrm{W/(m^2\,K)}$, $c_p$ vode je $4180\,\mathrm{J/(kg\,K)}$. Kako dolga mora biti cev in koliko pare porabimo na uro?

**Podatki:** $\dot{m}_h = 0{,}50\,\mathrm{kg/s}$, $c_p = 4180\,\mathrm{J/(kg\,K)}$, $T_\mathrm{h1} = 20\,^\circ\mathrm{C}$, $T_\mathrm{h2} = 80\,^\circ\mathrm{C}$, $T_\mathrm{t} = 120\,^\circ\mathrm{C}$ (stalna), $q_i = 2{,}20 \cdot 10^6\,\mathrm{J/kg}$, $D = 0{,}025\,\mathrm{m}$, $U = 1500\,\mathrm{W/(m^2\,K)}$
**Iščemo:** dolžino cevi $L$ in porabo pare

:::formula
$\Phi = \dot{m}_hc_p\,(T_\mathrm{h2} - T_\mathrm{h1})$, $A = \Phi/(U\Delta T_\mathrm{ln})$, $L = A/(\pi D)$, $\dot{m}_p = \Phi/q_i$
:::

**Rešitev:**

1. Toplotni tok:

   $$\Phi = 0{,}50 \cdot 4180 \cdot 60\,\mathrm{W} = 125\,400\,\mathrm{W}$$

2. Para je povsod pri $120\,^\circ\mathrm{C}$, zato $\Delta T_1 = 120 - 20 = 100\,\mathrm{K}$ in $\Delta T_2 = 120 - 80 = 40\,\mathrm{K}$. Smer toka vode ni pomembna.
3. Srednja razlika:

   $$\Delta T_\mathrm{ln} = (100 - 40)/\ln(100/40) \approx 65{,}5\,\mathrm{K}$$

   Aritmetična sredina $70\,\mathrm{K}$ bi dala prekratko cev.

4. Površina:

   $$A = 125\,400/(1500 \cdot 65{,}48)\,\mathrm{m^2} \approx 1{,}277\,\mathrm{m^2}$$

5. Dolžina:

   $$L = 1{,}277/(\pi \cdot 0{,}025)\,\mathrm{m} \approx 16{,}3\,\mathrm{m}$$

6. Para:

   $$\dot{m}_p = 125\,400/(2{,}20 \cdot 10^6)\,\mathrm{kg/s} = 0{,}0570\,\mathrm{kg/s}$$

   To je približno $205\,\mathrm{kg}$ na uro.

7. Odgovor: potrebujemo $16{,}3\,\mathrm{m}$ cevi (zvite v več prehodov) in $205\,\mathrm{kg}$ pare na uro.

### Primer 3 (težji): hlajenje toluena

Toluen (vnetljivo organsko topilo, $c_p = 1850\,\mathrm{J/(kg\,K)}$) s pretokom $2{,}0\,\mathrm{kg/s}$ hladimo s $95\,^\circ\mathrm{C}$ na $45\,^\circ\mathrm{C}$ v plaščno-cevnem prenosniku z enim prehodom in čistim protitokom. Hladilna voda ($4180\,\mathrm{J/(kg\,K)}$) se segreje z $18\,^\circ\mathrm{C}$ na $38\,^\circ\mathrm{C}$. Prestopnosti sta $900\,\mathrm{W/(m^2\,K)}$ na strani toluena in $3000\,\mathrm{W/(m^2\,K)}$ na strani vode, faktor mašenja je na vsaki strani $2{,}0 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$. Jeklena stena je debela $2{,}0\,\mathrm{mm}$ ($50\,\mathrm{W/(m\,K)}$); računaj jo kot ravno.
a) Določi pretok vode, prehodnost, površino in število cevi dolžine $4{,}0\,\mathrm{m}$ s premerom $25\,\mathrm{mm}$.
b) Kolikšna površina bi zadoščala za povsem čist prenosnik?
c) Kolikšno površino bi zahteval sotok?
d) Zaradi varčevanja z vodo naj izstopa pri $50\,^\circ\mathrm{C}$. Ali je to mogoče v sotoku? Kolikšna je površina v protitoku pri istem $U$?

**Podatki:** $\dot{m}_t = 2{,}0\,\mathrm{kg/s}$, $c_{p,\mathrm{t}} = 1850\,\mathrm{J/(kg\,K)}$, $c_{p,\mathrm{h}} = 4180\,\mathrm{J/(kg\,K)}$, $T_\mathrm{t1} = 95\,^\circ\mathrm{C}$, $T_\mathrm{t2} = 45\,^\circ\mathrm{C}$, $T_\mathrm{h1} = 18\,^\circ\mathrm{C}$, $T_\mathrm{h2} = 38\,^\circ\mathrm{C}$ (v d) $50\,^\circ\mathrm{C}$), $\alpha_\mathrm{t} = 900\,\mathrm{W/(m^2\,K)}$, $\alpha_\mathrm{h} = 3000\,\mathrm{W/(m^2\,K)}$, $R_f = 2{,}0 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$ (dvakrat), $d = 0{,}0020\,\mathrm{m}$, $\lambda_\mathrm{s} = 50\,\mathrm{W/(m\,K)}$, cev $D = 0{,}025\,\mathrm{m}$, $L = 4{,}0\,\mathrm{m}$
**Iščemo:** $\dot{m}_h$, $U$, $A$, število cevi $N$, površine za b), c) in d)

:::formula
$$\dfrac{1}{U} = \dfrac{1}{\alpha_\mathrm{t}} + 2R_f + \dfrac{d}{\lambda_\mathrm{s}} + \dfrac{1}{\alpha_\mathrm{h}}$$

$A = \Phi/(U\Delta T_\mathrm{ln})$, $N = A/(\pi DL)$
:::

**Rešitev:**

1. a) Toplotni tok:

   $$\Phi = 2{,}0 \cdot 1850 \cdot 50\,\mathrm{W} = 185\,000\,\mathrm{W}$$

   Pretok vode:

   $$\dot{m}_h = 185\,000/(4180 \cdot 20)\,\mathrm{kg/s} \approx 2{,}21\,\mathrm{kg/s}$$

2. Upori na kvadratni meter:

   $$1/900 + 2 \cdot 0{,}00020 + 0{,}0020/50 + 1/3000 \approx 0{,}001884\,\mathrm{m^2\,K/W}$$

   zato $U \approx 531\,\mathrm{W/(m^2\,K)}$.

3. Konca protitoka:

   $$\Delta T_1 = 95 - 38 = 57\,\mathrm{K}$$

   $$\Delta T_2 = 45 - 18 = 27\,\mathrm{K}$$

   $$\Delta T_\mathrm{ln} = (57 - 27)/\ln(57/27) \approx 40{,}15\,\mathrm{K}$$

4. Površina:

   $$A = 185\,000/(530{,}7 \cdot 40{,}15)\,\mathrm{m^2} \approx 8{,}68\,\mathrm{m^2}$$

5. Ena cev ima $\pi \cdot 0{,}025 \cdot 4{,}0 \approx 0{,}3142\,\mathrm{m^2}$, zato $N = 8{,}68/0{,}3142 \approx 27{,}6$. Zaokrožimo navzgor na $28$ cevi.
6. b) Brez oblog ostane upor

   $$0{,}001884 - 0{,}00040 = 0{,}001484\,\mathrm{m^2\,K/W}$$

   Prehodnost je $674\,\mathrm{W/(m^2\,K)}$ in površina

   $$185\,000 \cdot 0{,}001484/40{,}15 \approx 6{,}84\,\mathrm{m^2}$$

   Obloge zahtevajo $27\,\%$ dodatne površine.

7. c) V sotoku:

   $$\Delta T_1 = 95 - 18 = 77\,\mathrm{K}$$

   $$\Delta T_2 = 45 - 38 = 7\,\mathrm{K}$$

   $$\Delta T_\mathrm{ln} = (77 - 7)/\ln(77/7) \approx 29{,}2\,\mathrm{K}$$

   Površina je

   $$A = 185\,000/(530{,}7 \cdot 29{,}19)\,\mathrm{m^2} \approx 11{,}9\,\mathrm{m^2}$$

8. d) V sotoku ni mogoče: voda bi izstopila pri $50\,^\circ\mathrm{C}$, toplejša od toluena s $45\,^\circ\mathrm{C}$. V protitoku sta razliki $95 - 50 = 45\,\mathrm{K}$ in $45 - 18 = 27\,\mathrm{K}$.
9. Srednja razlika:

   $$\Delta T_\mathrm{ln} = (45 - 27)/\ln(45/27) \approx 35{,}2\,\mathrm{K}$$

   zato

   $$A = 185\,000/(530{,}7 \cdot 35{,}24)\,\mathrm{m^2} \approx 9{,}89\,\mathrm{m^2}$$

   Pretok vode pade na

   $$185\,000/(4180 \cdot 32)\,\mathrm{kg/s} \approx 1{,}38\,\mathrm{kg/s}$$

10. Odgovor: potrebujemo $2{,}2\,\mathrm{kg/s}$ vode in $28$ cevi; čist prenosnik bi imel $6{,}8\,\mathrm{m^2}$, sotok $11{,}9\,\mathrm{m^2}$. Za $14\,\%$ več površine prihranimo $37{,}5\,\%$ vode, a le v protitoku. (Pri manjšem pretoku vode bi se $U$ nekoliko zmanjšal, zato je zadnja površina spodnja ocena.)

### Primer 4 – zdaj ti: stekleni hladilnik pri destilaciji

V steklenem hladilniku pri destilaciji kondenzirajo hlapi etanola pri $78\,^\circ\mathrm{C}$. Skozi plašč teče $0{,}020\,\mathrm{kg/s}$ vode ($4180\,\mathrm{J/(kg\,K)}$), ki se segreje s $15\,^\circ\mathrm{C}$ na $20\,^\circ\mathrm{C}$. Hladilna površina je $0{,}020\,\mathrm{m^2}$. Določi prehodnost.

**Podatki:** $T_\mathrm{t} = 78\,^\circ\mathrm{C}$ (stalna), $\dot{m}_h = 0{,}020\,\mathrm{kg/s}$, $c_p = 4180\,\mathrm{J/(kg\,K)}$, $T_\mathrm{h1} = 15\,^\circ\mathrm{C}$, $T_\mathrm{h2} = 20\,^\circ\mathrm{C}$, $A = 0{,}020\,\mathrm{m^2}$
**Iščemo:** prehodnost $U$

:::formula
$U = \dfrac{\Phi}{A\,\Delta T_\mathrm{ln}}$
:::

**Rešitev:**

1. Toplotni tok:

   $$\Phi = 0{,}020 \cdot 4180 \cdot 5\,\mathrm{W} = 418\,\mathrm{W}$$

2. Razliki na koncih: $78 - 15 = 63\,\mathrm{K}$ in $78 - 20 = 58\,\mathrm{K}$.
3. Zdaj ti: izračunaj $\Delta T_\mathrm{ln}$ in $U$.

:::premisli
Kolikšna sta $\Delta T_\mathrm{ln}$ in $U$? Ali bi tu smel vzeti aritmetično sredino?
---
$$\Delta T_\mathrm{ln} = (63 - 58)/\ln(63/58) \approx 60{,}47\,\mathrm{K}$$

in

$$U = 418/(0{,}020 \cdot 60{,}47) \approx 346\,\mathrm{W/(m^2\,K)}$$

Aritmetična sredina je $60{,}5\,\mathrm{K}$, razlika je manjša od desetinke odstotka. Kadar sta končni razliki skoraj enaki, je napaka zanemarljiva; pri razmerju $2$ je približno $4\,\%$, pri $10$ že $41\,\%$.
:::

## Pogoste napake

- **Razlika vstop minus izstop iste tekočine.** Kdor za $\Delta T_1$ vzame $T_\mathrm{t1} - T_\mathrm{t2}$, meša bilanco in prenos. V bilanci nastopa sprememba **ene** tekočine, v $\Delta T_\mathrm{ln}$ razlika **med tekočinama** na istem mestu.
- **Protitok, izračunan kot sotok.** Od vstopne temperature tople tekočine se po navadi odšteje vstopna temperatura hladne, ker sta zapisani skupaj. V protitoku sta ti na nasprotnih koncih. Pomaga skica s puščicama.
- **Aritmetična sredina za vsak primer.** Vedno je prevelika ali enaka, zato da premajhen prenosnik. Napaka ni na varni strani.
- **»Hladna tekočina ne more biti toplejša od tople.«** Velja za sotok in za mešanje. V protitoku velja le za tekočini na istem mestu cevi, za izstopa na nasprotnih koncih pa ne.
- **Pozabljene obloge.** Prenosnik, izračunan s čistim $U$, dosega načrtovano moč le prve tedne. Faktor mašenja vključimo že pri načrtovanju.

## Povzetek

- **Bilanca** brez izgub, $C = \dot{m}c_p$:

  $$\Phi = C_\mathrm{t}(T_\mathrm{t1} - T_\mathrm{t2}) = C_\mathrm{h}(T_\mathrm{h2} - T_\mathrm{h1})$$

- **Enačba prenosa** z logaritemsko srednjo temperaturno razliko:

$$\Phi = UA\,\Delta T_\mathrm{ln}$$

$$\Delta T_\mathrm{ln} = \frac{\Delta T_1 - \Delta T_2}{\ln(\Delta T_1/\Delta T_2)}$$

- $\Delta T_1$ in $\Delta T_2$ sta razliki **med tekočinama** na obeh koncih prenosnika; če sta enaki, je $\Delta T_\mathrm{ln}$ kar ta vrednost.
- Pogoji: stacionarno, brez izgub, stalna $U$ in $c_p$, čisti sotok ali protitok.
- $\Delta T_\mathrm{ln}$ ni nikoli večja od aritmetične sredine.
- **Protitok** ima pri istih temperaturah večjo $\Delta T_\mathrm{ln}$; le v njem lahko hladna tekočina izstopi toplejša od izstopajoče tople.
- **Obloge** dodajo zaporedna upora $R_f$ in zmanjšajo $U$; zapletene tokove popravi faktor $F \le 1$.

## Za izpit

Znati moraš povedati:

- definicije toplotnega prenosnika, sotoka, protitoka in križnega toka ter potek temperatur v prvih dveh;
- enačbi bilance in enačbo prenosa ter razliko med njima;
- izpeljavo logaritemske srednje temperaturne razlike z vsemi štirimi pogoji;
- vrednost $\Delta T_\mathrm{ln}$ pri enakih končnih razlikah z utemeljitvijo;
- zakaj je pri istih temperaturah protitok ugodnejši in kdaj sta načina enakovredna;
- pomen faktorja mašenja $R_f$ in popravnega faktorja $F$.

### Naloga 1: vračanje toplote iz pralne linije

Iz pralne linije v tovarni odteka $0{,}50\,\mathrm{kg/s}$ odpadne vode z $80\,^\circ\mathrm{C}$. V protitočnem prenosniku s površino $2{,}0\,\mathrm{m^2}$ z njo grejemo $0{,}80\,\mathrm{kg/s}$ sveže vode z $12\,^\circ\mathrm{C}$. Prehodnost čistega prenosnika je $1250\,\mathrm{W/(m^2\,K)}$, za obe vodi je $c_p = 4180\,\mathrm{J/(kg\,K)}$.
a) Določi prenesen tok in obe izstopni temperaturi. Preveri rezultat z $\Delta T_\mathrm{ln}$.
b) Zaradi oblog pade $U$ na $900\,\mathrm{W/(m^2\,K)}$. Kolikšna sta tok in faktor mašenja?
c) Linija deluje $4000$ ur na leto, toplota stane $0{,}08\,€$ za kilovatno uro. Koliko stanejo obloge na leto?

**Rešitev:**

1. a) Kapaciteti tokov:

   $$C_\mathrm{t} = 0{,}50 \cdot 4180 = 2090\,\mathrm{W/K}$$

   $$C_\mathrm{h} = 0{,}80 \cdot 4180 = 3344\,\mathrm{W/K}$$

   Izstopnih temperatur ne poznamo, zato ju izrazimo s $\Phi$.

2. Na vstopu tople vode je (v kelvinih)

   $$\Delta T_1 = T_\mathrm{t1} - T_\mathrm{h2} = 68 - \Phi/C_\mathrm{h}$$

   na izstopu

   $$\Delta T_2 = T_\mathrm{t2} - T_\mathrm{h1} = 68 - \Phi/C_\mathrm{t}$$

3. Odštejemo:

   $$\Delta T_1 - \Delta T_2 = \Phi\,(1/C_\mathrm{t} - 1/C_\mathrm{h})$$

   Vstavimo v $\Phi = UA\Delta T_\mathrm{ln}$; tok $\Phi$ se krajša in ostane

   $$\ln(\Delta T_1/\Delta T_2) = UA\,(1/C_\mathrm{t} - 1/C_\mathrm{h})$$

4. Izračunamo:

   $$UA = 1250 \cdot 2{,}0 = 2500\,\mathrm{W/K}$$

   Desna stran je

   $$2500 \cdot (1/2090 - 1/3344) \approx 0{,}4486$$

   zato je

   $$\Delta T_2/\Delta T_1 = \mathrm{e}^{-0{,}4486} \approx 0{,}6385$$

   Razmerje označimo z $E$.

5. Iz $68 - \Phi/C_\mathrm{t} = E\,(68 - \Phi/C_\mathrm{h})$ sledi

   $$\Phi = \dfrac{68\,(1 - E)}{1/C_\mathrm{t} - E/C_\mathrm{h}}$$

   Številsko je $\Phi \approx 85{,}5\,\mathrm{kW}$.

6. Izstopa:

   $$T_\mathrm{t2} = 80 - 85\,490/2090 \approx 39{,}1\,^\circ\mathrm{C}$$

   in

   $$T_\mathrm{h2} = 12 + 85\,490/3344 \approx 37{,}6\,^\circ\mathrm{C}$$

7. Preverba: razliki sta $42{,}4\,\mathrm{K}$ in $27{,}1\,\mathrm{K}$, $\Delta T_\mathrm{ln} \approx 34{,}2\,\mathrm{K}$, zmnožek $2500 \cdot 34{,}2 = 85\,500\,\mathrm{W}$ se ujema.
8. b) $UA = 900 \cdot 2{,}0 = 1800\,\mathrm{W/K}$, $E = \mathrm{e}^{-0{,}3230} \approx 0{,}7240$ in po isti formuli $\Phi \approx 71{,}6\,\mathrm{kW}$.
9. Faktor mašenja (obeh strani skupaj):

   $$R_f = 1/900 - 1/1250 \approx 3{,}1 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$$

10. c) Izgubljeni tok je $85{,}5 - 71{,}6 = 13{,}9\,\mathrm{kW}$, na leto približno $13{,}9 \cdot 4000 = 55\,600\,\mathrm{kWh}$, kar stane okoli $4400\,€$.
11. Odgovor: čist prenosnik vrne $85{,}5\,\mathrm{kW}$, voda izstopi pri $37{,}6\,^\circ\mathrm{C}$. Prehodnost je zaradi oblog padla za $28\,\%$, tok pa le za $16\,\%$, ker se je hkrati povečala $\Delta T_\mathrm{ln}$. Čiščenje se izplača, če stane manj kot $4400\,€$ na leto.

### Naloga 2: izpeljava

Natančno navedi pogoje in izpelji $\Phi = UA\,\Delta T_\mathrm{ln}$ za sotok, tako da izhajaš iz bilanc za obe tekočini na površini $\mathrm{d}A$. Pokaži, da je v sotoku v neskončno velikem prenosniku izstopna temperatura obeh tekočin enaka temperaturi mešanice.

**Rešitev:**

1. Pogoji: stacionarno stanje, brez izgub, stalna $U$ in stalni $c_p$ (stalni $C_\mathrm{t}$, $C_\mathrm{h}$), zanemarljiv prevod vzdolž toka, obe tekočini tečeta v isto smer.
2. Bilanci na $\mathrm{d}A$: topla se ohladi, $\mathrm{d}T_\mathrm{t} = -\mathrm{d}\Phi/C_\mathrm{t}$, hladna se segreje, $\mathrm{d}T_\mathrm{h} = \mathrm{d}\Phi/C_\mathrm{h}$.
3. Za $\Delta T = T_\mathrm{t} - T_\mathrm{h}$ je $\mathrm{d}(\Delta T) = -K\,\mathrm{d}\Phi$, kjer je $K = 1/C_\mathrm{t} + 1/C_\mathrm{h}$.
4. Z $\mathrm{d}\Phi = U\Delta T\,\mathrm{d}A$ dobimo $\mathrm{d}(\Delta T)/\Delta T = -KU\,\mathrm{d}A$, po integraciji pa $\ln(\Delta T_2/\Delta T_1) = -KUA$.
5. Celotni bilanci dasta $\Delta T_1 - \Delta T_2 = K\Phi$. Izrazimo $K = (\Delta T_1 - \Delta T_2)/\Phi$, vstavimo in dobimo

   $$\Phi = UA\,(\Delta T_1 - \Delta T_2)/\ln(\Delta T_1/\Delta T_2)$$

6. Neskončen prenosnik: $\Delta T_2 = \Delta T_1\,\mathrm{e}^{-KUA} \to 0$, zato je $T_\mathrm{t2} = T_\mathrm{h2} = T_\mathrm{m}$.
7. Bilanca

   $$C_\mathrm{t}(T_\mathrm{t1} - T_\mathrm{m}) = C_\mathrm{h}(T_\mathrm{m} - T_\mathrm{h1})$$

   da

   $$T_\mathrm{m} = \dfrac{C_\mathrm{t}T_\mathrm{t1} + C_\mathrm{h}T_\mathrm{h1}}{C_\mathrm{t} + C_\mathrm{h}}$$

   kar je ravno temperatura mešanice. Sotok torej ne more prenesti več kot mešanje.

### Naloga 3: varnostni pregled hladilnika

Reakcija oddaja toploto, zato zmes krožno teče skozi zunanji hladilnik. V sotoku se ohladi z $80\,^\circ\mathrm{C}$ na $45\,^\circ\mathrm{C}$, voda se segreje z $10\,^\circ\mathrm{C}$ na $35\,^\circ\mathrm{C}$. Projektant je površino določil z aritmetično sredino razlik.
a) Dokaži, da je $\Delta T_\mathrm{ln}$ vedno manjša od aritmetične sredine, če sta končni razliki različni in pozitivni.
b) Kolikšen delež potrebne površine ima hladilnik? Je ocena na varni strani?
c) Dokaži, da bi bila pri istih štirih temperaturah $\Delta T_\mathrm{ln}$ v protitoku večja, in jo izračunaj.

**Rešitev:**

1. a) Naj bo $a > b > 0$ in $r = a/b > 1$. Dokazujemo

   $$\dfrac{a - b}{\ln(a/b)} < \dfrac{a + b}{2}$$

   kar je enakovredno

   $$\ln r > \dfrac{2(r - 1)}{r + 1}$$

2. Vzemimo

   $$f(r) = \ln r - \dfrac{2(r - 1)}{r + 1}$$

   Velja $f(1) = 0$ in

   $$f'(r) = \dfrac{1}{r} - \dfrac{4}{(r + 1)^2} = \dfrac{(r - 1)^2}{r(r + 1)^2}$$

3. Odvod je za $r > 1$ pozitiven, zato $f$ narašča in je $f(r) > 0$. ∎
4. b) V sotoku sta razliki $80 - 10 = 70\,\mathrm{K}$ in $45 - 35 = 10\,\mathrm{K}$. Aritmetična sredina je $40\,\mathrm{K}$, logaritemska srednja razlika pa

   $$\Delta T_\mathrm{ln} = (70 - 10)/\ln(70/10) \approx 30{,}8\,\mathrm{K}$$

5. Površina je obratno sorazmerna s srednjo razliko, zato ima hladilnik le $30{,}8/40 \approx 77\,\%$ potrebne površine. Ocena ni na varni strani: hladilnik toplote ne bi mogel odvesti in temperatura zmesi bi rasla.
6. c) V sotoku sta razliki $a = T_\mathrm{t1} - T_\mathrm{h1}$ in $b = T_\mathrm{t2} - T_\mathrm{h2}$, v protitoku $a' = T_\mathrm{t1} - T_\mathrm{h2}$ in $b' = T_\mathrm{t2} - T_\mathrm{h1}$. Vsoti sta enaki: $a + b = a' + b'$.
7. Označimo spremembi z $x = T_\mathrm{t1} - T_\mathrm{t2} > 0$ in $y = T_\mathrm{h2} - T_\mathrm{h1} > 0$. Potem je $a - b = x + y$ in $a' - b' = x - y$, zato $|a' - b'| < a - b$. Razliki sta v protitoku manj razmaknjeni.
8. Pri stalni vsoti $S$ zapišemo $a = S(1 + s)/2$, $b = S(1 - s)/2$, kjer je $0 < s < 1$. Tedaj je

   $$\Delta T_\mathrm{ln} = \dfrac{Ss}{\ln\frac{1 + s}{1 - s}}$$

   Ker je

   $$\dfrac{1}{s}\ln\dfrac{1 + s}{1 - s} = 2\left(1 + \dfrac{s^2}{3} + \dfrac{s^4}{5} + \dots\right)$$

   naraščajoča funkcija $s$, $\Delta T_\mathrm{ln}$ z razmikom $s$ pada. Protitok ima manjši $s$, zato večjo $\Delta T_\mathrm{ln}$. ∎

9. Številsko:

   $$a' = 80 - 35 = 45\,\mathrm{K}$$

   $$b' = 45 - 10 = 35\,\mathrm{K}$$

   $$\Delta T_\mathrm{ln} = (45 - 35)/\ln(45/35) \approx 39{,}8\,\mathrm{K}$$

10. Odgovor: hladilnik je skoraj za četrtino premajhen. Najcenejši popravek je zamenjava priključkov vode v protitok; pri istem $U$ bi potem isti površini manjkalo le še pol odstotka.

## Drugače: Z analogijo

Predstavljaj si dve vrsti ljudi, ki si podajajo opeke. Vsak v topli vrsti ima na začetku poln kup, vsak v hladni nobene. Srečata se dva in izravnata kupa, kolikor uspeta, nato gresta naprej.

**Sotok** je, kot da obe vrsti hodita vštric. Isti par je ves čas skupaj. Najprej podajata hitro, ker je razlika velika, nato vse počasneje. V najboljšem primeru imata na koncu oba polovico.

**Protitok** je, kot da vrsti hodita druga mimo druge. Kdor je v hladni vrsti že veliko dobil, sreča nekoga, ki ima še poln kup, in dobi še več. Kdor je v topli vrsti skoraj prazen, sreča nekoga povsem brez opek in odda še zadnje. Nikjer ni velike razlike, a povsod je nekaj razlike. Zato lahko hladna vrsta odide skoraj s polnimi kupi.

Tudi logaritemska sredina ima v tej sliki pomen. Hitrost podajanja je sorazmerna z razliko. Pari z majhno razliko podajajo počasi in za isto število opek potrebujejo daljšo pot, zato imajo v povprečju po poti večjo težo. Povprečje se premakne k manjši vrednosti.

Meja analogije: opeke se štejejo, toplota pa teče zaradi razlike **temperatur**. Pri tekočinah z različnima kapacitetama toka polovica toplote ne pomeni polovične temperature.

## Drugače: Bolj natančno

**Zakaj ravno logaritemska.** Potrebna površina je $A = \dfrac{1}{U}\displaystyle\int_0^\Phi \dfrac{\mathrm{d}\varphi}{\Delta T}$. Srednja razlika je zato $\Phi$, deljen s tem integralom, torej **harmonična sredina** razlike po prenesenem toku. Pet odsekov iz razlage je bilo numerični približek prav tega integrala. Če $U$ ali $c_p$ nista stalna, zaprta formula odpade, integral pa ostane in ga računalnik sešteje po odsekih.

**Učinkovitost in število prenosnih enot.** Kadar izstopnih temperatur ne poznamo, je pripravneje primerjati dejanski tok z največjim možnim. Največjo spremembo $T_\mathrm{t1} - T_\mathrm{h1}$ lahko doživi le tok z manjšo kapaciteto $C_\mathrm{min}$, zato je **učinkovitost** $\varepsilon = \Phi/(C_\mathrm{min}(T_\mathrm{t1} - T_\mathrm{h1}))$. Odvisna je od **števila prenosnih enot** $\mathrm{NTU} = UA/C_\mathrm{min}$ in razmerja $C_r = C_\mathrm{min}/C_\mathrm{max}$. Za protitok velja

$$\varepsilon = \frac{1 - \mathrm{e}^{-\mathrm{NTU}(1 - C_r)}}{1 - C_r\,\mathrm{e}^{-\mathrm{NTU}(1 - C_r)}}.$$

Pri $C_r = 1$ se izraz poenostavi v $\varepsilon = \mathrm{NTU}/(1 + \mathrm{NTU})$. Regenerator s $95\,\%$ vračanjem ima $\varepsilon = 0{,}95$, zato potrebuje $\mathrm{NTU} = 0{,}95/0{,}05 = 19$. Za $90\,\%$ bi zadoščalo $9$: zadnjih pet odstotkov več kot podvoji površino.

**Fazna sprememba znotraj prenosnika.** V uparjalniku se tekočina najprej segreje do vrelišča, nato vre, nazadnje se para pregreva. Temperaturni potek ima tri različne dele, zato ena sama $\Delta T_\mathrm{ln}$ za ves prenosnik ne velja. Računamo vsak del posebej. Tako odkrijemo tudi **najmanjši temperaturni razmik** (angleško *pinch*), ki se rad skrije sredi naprave.

## Drugače: Uporaba v stroki

**Pasterizacija.** Za $10\,000\,\mathrm{kg}$ mleka na uro ($c_p = 3900\,\mathrm{J/(kg\,K)}$) bi segrevanje s $4\,^\circ\mathrm{C}$ na $72\,^\circ\mathrm{C}$ zahtevalo okoli $737\,\mathrm{kW}$. Z regeneracijo grelnik daje le $37\,\mathrm{kW}$. Regenerator prenaša $700\,\mathrm{kW}$ pri razliki $3{,}4\,\mathrm{K}$, kar pri $U = 3500\,\mathrm{W/(m^2\,K)}$ pomeni $59\,\mathrm{m^2}$ plošč. Pasterizirana stran ima višji tlak, da ob razpoki surovo mleko ne more vdreti vanjo.

**Prezračevanje in energetika.** V rekuperatorju stavbe odpadni zrak greje svežega. V termoelektrarni voda pred kotlom teče skozi verigo grelnikov, ki jih napaja para iz turbine; vsak kelvin manjše razlike prihrani gorivo.

**Varnost.** Če cev v hladilniku poči, se tekočini zmešata v smeri padca tlaka. Zato se že pri načrtovanju določi, katera stran ima višji tlak, in na odtoku hladilne vode vgradi zaznavalo topila. Zaprta stran prenosnika potrebuje varnostni ventil, ker segreta ujeta tekočina zelo hitro dvigne tlak.

**Stroški.** Večja površina zviša ceno naprave, a zmanjša porabo energije. Vsota letnega deleža nakupa in stroškov energije ima minimum, ki določi gospodarno $\Delta T$ na koncu prenosnika; pogosto je med $5$ in $20\,\mathrm{K}$.

## Preveri se

? V poročilu o pregledu ploščnega prenosnika piše: »$\Delta T_\mathrm{ln}$ je padla z $12\,\mathrm{K}$ na $8\,\mathrm{K}$.« Kaj ta količina pomeni?
- Za toliko stopinj se je manj ohladila topla tekočina.
~ Ohladitev ene tekočine nastopa v bilanci. $\Delta T_\mathrm{ln}$ primerja obe tekočini med seboj.
- Razlika med vstopno temperaturo tople in vstopno temperaturo hladne tekočine.
~ To je največja razpoložljiva razlika. V protitoku se vstopni temperaturi sploh ne srečata na istem koncu.
+ Srednjo razliko med toplo in hladno tekočino vzdolž prenosnika, ki z $U$ in $A$ da preneseni tok.
- Aritmetično povprečje vseh štirih izmerjenih temperatur.
~ Povprečje štirih temperatur je temperatura, ne razlika, in ne pove, koliko toplote prehaja.
> Po definiciji je $\Delta T_\mathrm{ln} = \Phi/(UA)$ in se izračuna iz razlik med tekočinama na obeh koncih.

? Štirje prenosniki imajo razliki med tekočinama na koncih, kot je zapisano. Razvrsti jih od najmanjše do največje $\Delta T_\mathrm{ln}$.
1. $40\,\mathrm{K}$ in $10\,\mathrm{K}$
2. $70\,\mathrm{K}$ in $10\,\mathrm{K}$
3. $60\,\mathrm{K}$ in $20\,\mathrm{K}$
4. $40\,\mathrm{K}$ in $40\,\mathrm{K}$
> Vrednosti so $21{,}6$; $30{,}8$; $36{,}4$ in $40\,\mathrm{K}$. Zadnji trije imajo isto aritmetično sredino $40\,\mathrm{K}$, a bolj ko sta razliki razmaknjeni, manjša je $\Delta T_\mathrm{ln}$.

? V protitočnem hladilniku olje vedno ohladimo z $90\,^\circ\mathrm{C}$ na $50\,^\circ\mathrm{C}$, voda vstopa z $20\,^\circ\mathrm{C}$ in izstopa s $40\,^\circ\mathrm{C}$. Kaj se zgodi, če pretok vode podvojimo in olje še vedno ohladimo enako?
- Voda še vedno izstopa pri $40\,^\circ\mathrm{C}$, zato se potrebna površina ne spremeni.
~ Toplotni tok je isti, vode pa je dvakrat več. Po bilanci se segreje le za polovico, torej za $10\,\mathrm{K}$.
+ Voda izstopa pri $30\,^\circ\mathrm{C}$, $\Delta T_\mathrm{ln}$ naraste, potrebna površina se zmanjša.
- Voda izstopa pri $30\,^\circ\mathrm{C}$, zato $\Delta T_\mathrm{ln}$ pade in je potrebna večja površina.
~ Hladnejša voda pomeni večjo razliko do olja na toplem koncu, ne manjše: $90 - 30 = 60\,\mathrm{K}$ namesto $50\,\mathrm{K}$.
- Potrebna površina se natanko razpolovi, ker je vode dvakrat več.
~ Površina ni obratno sorazmerna s pretokom. Pretok vpliva prek $\Delta T_\mathrm{ln}$ in $U$, oba se spremenita precej manj.
> Razliki na koncih sta po novem $60$ in $30\,\mathrm{K}$, $\Delta T_\mathrm{ln} \approx 43{,}3\,\mathrm{K}$ namesto $39{,}2\,\mathrm{K}$. Dodatno se zaradi hitrejše vode poveča $U$.

? Z grafa odčitaj končne temperature in izračunaj logaritemsko srednjo temperaturno razliko v kelvinih na eno decimalko.
:::risba graf
opis: Sotok. Vodoravno je delež površine od 0 do 1. Topla tekočina se ohladi z 80 °C levo na 50 °C desno. Hladna tekočina se segreje z 20 °C levo na 40 °C desno. Puščici obeh tokov kažeta v desno.
x: 0 .. 1 | 0,2 | delež površine
y: 0 .. 90 | 10 | T [°C]
f: 44 + 36*exp(-1,791759*x) | oranžna debelo | 0 .. 1
f: 44 - 24*exp(-1,791759*x) | modra debelo | 0 .. 1
puščica: 0,4; 70 -> 0,6; 64 | topla | nad | oranžna
puščica: 0,4; 25 -> 0,6; 29 | hladna | pod | modra
:::
= 27,9 K | 0,2
~ 35,0 | Vzel si aritmetično sredino razlik 60 K in 10 K. Ta da premajhno površino.
~ 34,8 | Računal si kot protitok (razliki 40 K in 30 K). Puščici kažeta v isto smer.
~ 24,7 | Vzel si spremembi vsake tekočine posebej (30 K in 20 K). Potrebuješ razliki med tekočinama na vsakem koncu.
> Levo je $80 - 20 = 60\,\mathrm{K}$, desno $50 - 40 = 10\,\mathrm{K}$. $\Delta T_\mathrm{ln} = 50/\ln 6 \approx 27{,}9\,\mathrm{K}$.

? Vodo za čiščenje živilske linije segrevamo z $20\,^\circ\mathrm{C}$ na $60\,^\circ\mathrm{C}$, pretok je $0{,}35\,\mathrm{kg/s}$, $c_p = 4180\,\mathrm{J/(kg\,K)}$. Greje jo para, ki kondenzira pri $100\,^\circ\mathrm{C}$, prehodnost je $2000\,\mathrm{W/(m^2\,K)}$. Kolikšna je potrebna površina v $\mathrm{m^2}$ na dve decimalki?
= 0,51 m^2 | 0,01
~ 0,49 | Uporabil si aritmetično sredino 60 K namesto logaritemske.
~ 0,73 | Za temperaturno razliko si vzel segretje vode (40 K). V enačbi prenosa nastopa razlika med paro in vodo.
~ 0,37 | Vzel si samo razliko na vstopu vode (80 K), ta pa vzdolž cevi pada.
> $\Phi = 0{,}35 \cdot 4180 \cdot 40\,\mathrm{W} = 58\,520\,\mathrm{W}$, $\Delta T_\mathrm{ln} = (80 - 40)/\ln 2 \approx 57{,}7\,\mathrm{K}$, $A = 58\,520/(2000 \cdot 57{,}7) \approx 0{,}51\,\mathrm{m^2}$.

:::simboli
\Phi | toplotni tok v prenosniku | \Phi = UA\,\Delta T_\mathrm{ln} | W
\varphi | tok, prenesen od prvega konca do izbranega mesta | | W | od 0 do $\Phi$
U | toplotna prehodnost | | W/(m^2\,K)
A | površina za prenos toplote | A = \frac{\Phi}{U\Delta T_\mathrm{ln}} | m^2
\Delta T | razlika med toplo in hladno tekočino | \Delta T = T_\mathrm{t} - T_\mathrm{h} | K | na istem mestu prenosnika
\Delta T_1, \Delta T_2 | razliki med tekočinama na koncih prenosnika | | K
\Delta T_\mathrm{ln} | logaritemska srednja temperaturna razlika | \Delta T_\mathrm{ln} = \frac{\Delta T_1 - \Delta T_2}{\ln(\Delta T_1/\Delta T_2)} | K
T | temperatura | | K
T_\mathrm{t}, T_\mathrm{h} | temperaturi tople in hladne tekočine | | K | tudi v °C
T_\mathrm{t1}, T_\mathrm{t2} | vstopna in izstopna temperatura tople tekočine | | K | tudi v °C
T_\mathrm{h1}, T_\mathrm{h2} | vstopna in izstopna temperatura hladne tekočine | | K | tudi v °C
C_\mathrm{t}, C_\mathrm{h} | toplotna kapaciteta toplega in hladnega toka | C = \dot{m}c_p | W/K
\dot{m}_t, \dot{m}_h | masni pretok tople in hladne tekočine | | kg/s
\dot{m}_p | masni pretok pare | \dot{m}_p = \frac{\Phi}{q_i} | kg/s
c_p | specifična toplota pri stalnem tlaku | | J/(kg\,K)
q_i | specifična toplota kondenzacije | | J/kg
\alpha_\mathrm{t}, \alpha_\mathrm{h} | toplotni prestopnosti na topli in hladni strani | | W/(m^2\,K)
R_f, R_{f,\mathrm{t}}, R_{f,\mathrm{h}} | faktor mašenja (upor obloge) | | m^2\,K/W
d | debelina stene | | m
\lambda_\mathrm{s} | toplotna prevodnost stene | | W/(m\,K)
F | popravni faktor za zapletene tokove | | – | največ 1
D | premer cevi | | m
L | dolžina cevi | L = \frac{A}{\pi D} | m
N | število cevi | N = \frac{A}{\pi DL} | –
C_\mathrm{min}, C_\mathrm{max} | manjša in večja od obeh kapacitet toka | | W/K
\varepsilon | učinkovitost prenosnika | \varepsilon = \frac{\Phi}{C_\mathrm{min}(T_\mathrm{t1} - T_\mathrm{h1})} | –
\mathrm{NTU} | število prenosnih enot | \mathrm{NTU} = \frac{UA}{C_\mathrm{min}} | –
C_r | razmerje kapacitet tokov | C_r = \frac{C_\mathrm{min}}{C_\mathrm{max}} | – | med 0 in 1
E | razmerje temperaturnih razlik na koncih | E = \frac{\Delta T_2}{\Delta T_1} | –
a, b | temperaturni razliki na koncih pri sotoku | | K
a', b' | temperaturni razliki na koncih pri protitoku | | K
r | razmerje razlik na koncih | r = \frac{a}{b} | –
f, f' | pomožna funkcija v dokazu in njen odvod | f(r) = \ln r - \frac{2(r - 1)}{r + 1} | –
S | vsota razlik na koncih | S = a + b | K
s | relativni razmik razlik | s = \frac{a - b}{S} | –
:::

<<RACUN
vrednost: 0.05*4180*20 | 4180
vrednost: 836/1100*(1/34+1/32+1/30+1/28+1/26) | 0.1278
vrednost: 10/ln(35/25) | 29.72
vrednost: 30/ln(3) | 27.31
vrednost: 60-45*(1-exp(-1100*0.512*(1/209-1/418)))/(1/209-exp(-1100*0.512*(1/209-1/418))/418)/209 | 21.7
vrednost: 4180/(1100*27.31) | 0.139
limita: (x-1)/ln(x) | x | 1 | 1
vrednost: 20/ln(5/3) | 39.15
vrednost: 96000/(350*39.15) | 7.0
vrednost: 60/ln(2.5) | 65.48
vrednost: 125400/(1500*65.48*pi*0.025) | 16.3
vrednost: 125400*3600/2200000 | 205.2
vrednost: 1/900+0.0004+0.002/50+1/3000 | 0.001884
vrednost: 30/ln(57/27) | 40.15
vrednost: 185000/(530.7*40.15) | 8.68
vrednost: 185000*0.001484/40.15 | 6.84
vrednost: 185000/(530.7*70/ln(11)) | 11.9
vrednost: 185000/(530.7*18/ln(45/27)) | 9.89
vrednost: 418/(0.02*5/ln(63/58)) | 345.7
vrednost: 2500*(1/2090-1/3344) | 0.4486
vrednost: 68*(1-exp(-0.4486))/(1/2090-exp(-0.4486)/3344)/1000 | 85.5
vrednost: 68*(1-exp(-0.3230))/(1/2090-exp(-0.3230)/3344)/1000 | 71.6
vrednost: 1/900-1/1250 | 0.00031
enako: 1/r-4/(r+1)^2 | (r-1)^2/(r*(r+1)^2)
vrednost: 60/ln(7) | 30.8
vrednost: 10/ln(45/35) | 39.8
vrednost: 40/ln(3) | 36.4
vrednost: 30/ln(4) | 21.6
vrednost: 30/ln(2) | 43.3
vrednost: 50/ln(6) | 27.9
vrednost: 58520*ln(2)/(2000*40) | 0.51
resi: x/(1+x)=0.95 | x | 19
>>
