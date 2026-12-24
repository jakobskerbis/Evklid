---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Izpitno vprašanje, ki ga zdaj še ne moreš rešiti:

*Enoletno deklico po virozi, med katero skoraj ni jedla, zaspano pripeljejo na urgenco. Glukoza v krvi je $1{,}7\,\mathrm{mmol/L}$ (normalno nad $3{,}5$). Prostih maščobnih kislin je veliko, ketonskih teles nenavadno malo. V krvi najdejo oktanoilkarnitin, spojino z osmimi ogljiki v verigi. Kateri encim ne dela, koliko energije celica izgubi in zakaj je padla prav glukoza?*

Dojenčkov z okvaro tega encima je približno eden na petnajst tisoč. Presejalni test iz pete jo odkrije, zdravljenje pa je preprosto: otrok ne sme dolgo stradati. Da boš odgovor znal izpeljati, moraš vedeti, kako celica maščobno kislino razreže, kaj nastane iz kosov in kako jo iz istih kosov spet sestavi.

Iste poti odločajo o ketozi krav molznic, kalitvi sončnice, donosu mikrobnega olja in delovanju lojnic. V Primeru 4 se vrnemo k deklici.

## Razlaga

Gradimo po majhnih korakih. Po vsakem je kratek preizkus; če nanj ne znaš odgovoriti, preberi korak še enkrat.

**1. Iz zaloge v kri.** Maščobno tkivo hrani **triacilglicerole**: tri maščobne kisline, zaestrene z glicerolom. Gram maščobe da okoli $37\,\mathrm{kJ}$, gram ogljikovih hidratov okoli $17$. Ogljiki v maščobi so namreč bolj reducirani, poleg tega se maščoba shranjuje brez vode.

Med stradanjem glukagon in adrenalin prek cAMP in proteinske kinaze A sprožita **lipolizo**: lipaze odcepijo maščobne kisline. Te po krvi potujejo vezane na albumin. Glicerol gre v jetra, kjer iz njega nastane glukoza. Inzulin lipolizo zavira.

*Preizkus:* kateri del triacilglicerola lahko postane glukoza? (Glicerol.)

**2. Aktivacija.** V citosolu acil-CoA-sintetaza maščobno kislino veže na koencim A:
$$\begin{gathered}\mathrm{R{-}COOH + CoA + ATP}\\ \mathrm{\to R{-}CO{-}CoA + AMP + PP_i}\end{gathered}$$
Pirofosfat se takoj razcepi, zato je korak nepovraten. ATP pri tem razpade do AMP. Da iz AMP spet nastane ADP, je potreben še en ATP, zato štejemo **strošek dveh ATP**.

*Preizkus:* ali se strošek poveča pri daljši verigi? (Ne, aktivacija je ena sama.)

**3. Skozi membrano.** Dolgoverižni acil-CoA ne prehaja notranje mitohondrijske membrane. **Karnitinski čolniček** ga prenese v treh korakih: karnitin-palmitoiltransferaza 1 (CPT1) na zunanji strani prestavi acil s CoA na karnitin, translokaza acilkarnitin zamenja za prosti karnitin, CPT2 v matriksu acil vrne na CoA.

CPT1 je glavna kontrolna točka razgradnje. Zavira jo **malonil-CoA**, prvi intermediat sinteze. Kisline z do približno $12$ ogljiki lahko vstopijo tudi brez čolnička.

*Preizkus:* kaj se nabira v citosolu, če karnitina primanjkuje? (Dolgoverižni acil-CoA, iz katerega spet nastajajo triacilgliceroli.)

**4. En krog β-oksidacije.**

**Definicija.** **β-oksidacija** je ponavljajoče se zaporedje štirih reakcij v mitohondrijskem matriksu, ki oksidira ogljik β (C3) acil-CoA in od karboksilnega konca odcepi acetil-CoA. Veriga se pri vsakem krogu skrajša za dva ogljika.

| Korak | Encim | Nastane |
|---|---|---|
| 1. oksidacija | acil-CoA-dehidrogenaza | *trans*-Δ²-enoil-CoA, $\mathrm{FADH_2}$ |
| 2. adicija vode | enoil-CoA-hidrataza | L-3-hidroksiacil-CoA |
| 3. oksidacija | 3-hidroksiacil-CoA-dehidrogenaza | 3-ketoacil-CoA, NADH |
| 4. tioliza | tiolaza | acetil-CoA in krajši acil-CoA |

Prvi trije koraki ponovijo logiko citratnega cikla od sukcinata do oksaloacetata: dvojna vez, voda, keto skupina. Nova keto skupina oslabi vez med C2 in C3, zato jo lahko CoA v četrtem koraku prereže.

Prvi korak opravljajo različni encimi za različno dolge verige: za zelo dolge, srednje dolge (okoli $6$ do $10$ C) in kratke. To si zapomni za deklico.

*Preizkus:* kateri koraki dajo elektrone dihalni verigi? (Prvi in tretji.)

**5. Koliko rezov?** Palmitinska kislina ima $16$ ogljikov.

:::risba skica
opis: Cikcakasta veriga 16 ogljikov palmitoil-CoA. Desno je C1, vezan na CoA, levo C16. Sedem črtkanih navpičnih črt, oštevilčenih od 1 do 7 od desne proti levi, reže verigo na osem kosov po dva ogljika.
območje: 0; 0 .. 330; 130
črta: 10; 60 -> 30; 75 -> 50; 60 -> 70; 75 -> 90; 60 -> 110; 75 -> 130; 60 -> 150; 75 -> 170; 60 -> 190; 75 -> 210; 60 -> 230; 75 -> 250; 60 -> 270; 75 -> 290; 60 -> 310; 75 | debelo
črta: 280; 45 -> 280; 92 | oranžna črtkano
črta: 240; 45 -> 240; 92 | oranžna črtkano
črta: 200; 45 -> 200; 92 | oranžna črtkano
črta: 160; 45 -> 160; 92 | oranžna črtkano
črta: 120; 45 -> 120; 92 | oranžna črtkano
črta: 80; 45 -> 80; 92 | oranžna črtkano
črta: 40; 45 -> 40; 92 | oranžna črtkano
napis: 280; 104 | 1
napis: 240; 104 | 2
napis: 200; 104 | 3
napis: 160; 104 | 4
napis: 120; 104 | 5
napis: 80; 104 | 6
napis: 40; 104 | 7
napis: 14; 38 | C16
napis: 296; 38 | C1 (CoA)
napis: 160; 14 | 7 rezov, 8 acetil-CoA
:::

Zadnji rez razdeli štiri ogljike na dva acetil-CoA, zato je rezov eden manj kot kosov:
$$\begin{gathered}\mathrm{palmitoil\text{-}CoA + 7\,CoA + 7\,FAD}\\ \mathrm{+\, 7\,NAD^+ + 7\,H_2O}\\ \mathrm{\to 8\,acetil\text{-}CoA + 7\,FADH_2}\\ \mathrm{+\, 7\,NADH + 7\,H^+}\end{gathered}$$

**Pravilo (bilanca).** Popolna oksidacija proste, nasičene maščobne kisline s sodim številom ogljikov $n$ da
$$N_\text{ATP} = 7n - 6$$

**Izpeljava.** Krogov je $\frac{n}{2} - 1$, vsak da $1{,}5$ ATP iz $\mathrm{FADH_2}$ in $2{,}5$ iz NADH, skupaj $4$. Acetil-CoA je $\frac{n}{2}$, vsak da v citratnem ciklu $10$ ATP. Odštejemo $2$ za aktivacijo:
$$N_\text{ATP} = 4\left(\frac{n}{2} - 1\right) + 10 \cdot \frac{n}{2} - 2 = 7n - 6$$

Pravilo velja ob razmerjih P/O $2{,}5$ in $1{,}5$. Palmitat da $7 \cdot 16 - 6 = 106$ ATP.

Verigo zdaj razreži sam. Prvi rez prinese $14$ ATP. Napovej, koliko jih prinese zadnji, in preveri z drsnikom.

:::skica rezanje-verige/bilanca
opis: Interaktivna skica. Palmitoil-CoA s 16 ogljiki režemo od karboksilnega konca, stolpci kažejo skupni izkupiček ATP. Pred prvim rezom je −2 zaradi aktivacije, po prvem rezu 12, vsak nadaljnji rez doda 14. Zadnji, sedmi rez doda 24, ker nastaneta dva acetil-CoA hkrati, skupaj 106. Izbrati je mogoče tudi verigi z 12 in 18 ogljiki.
:::

:::premisli
Mišica pri vsakem krogu porabi eno molekulo vode, celotna oksidacija maščobe pa vodo sprošča. Od kod pride?
---
Iz dihalne verige. NADH in $\mathrm{FADH_2}$ oddata elektrone kisiku in nastane voda. Teh je mnogo več kot porabljenih molekul pri adiciji. Kamela in kitova mladica tako del vode dobita iz maščobe.
:::

**6. Dvojne vezi in liho število ogljikov.** Naravne dvojne vezi so *cis* in pogosto na napačnem mestu, encimi pa zahtevajo *trans*-Δ².

- Pri dvojni vezi na **lihem** ogljiku (Δ⁹ v oleinski kislini) enoil-CoA-izomeraza premakne vez v *trans*-Δ². Prvi korak tega kroga odpade in z njim en $\mathrm{FADH_2}$: $-1{,}5$ ATP.
- Pri dvojni vezi na **sodem** ogljiku (Δ¹² v linolni kislini) je potrebna še 2,4-dienoil-CoA-reduktaza, ki porabi en NADPH. Štejemo ga kot NADH: $-2{,}5$ ATP.
- **Liho število** ogljikov: na koncu ostane **propionil-CoA** (3 C). Karboksilaza z biotinom in ATP ga podaljša, mutaza z vitaminom $\mathrm{B_{12}}$ pa pretvori v sukcinil-CoA. Ta vstopi v citratni cikel in *lahko* postane glukoza.

*Preizkus:* koliko ATP da oleinska kislina (18 C, Δ⁹)? (Stearinska $7 \cdot 18 - 6 = 120$, oleinska $120 - 1{,}5 = 118{,}5$.)

**7. Ketonska telesa.** Med stradanjem jetra porabljajo oksaloacetat za glukoneogenezo. Acetil-CoA iz β-oksidacije nastaja hitreje, kot ga lahko sprejme citratni cikel. Jetrni mitohondriji ga zato pretvorijo v topno gorivo za druge organe.

**Definicija.** **Ketonska telesa** so acetoacetat, 3-hidroksibutirat in aceton. Prva dva sta goriva, aceton nastane s spontano dekarboksilacijo acetoacetata in se izdiha.

Nastanek (**ketogeneza**, jetrni matriks):

1. dva acetil-CoA → acetoacetil-CoA (tiolaza);
2. + acetil-CoA → 3-hidroksi-3-metilglutaril-CoA, krajše HMG-CoA (**HMG-CoA-sintaza**, uravnavani korak);
3. HMG-CoA → acetoacetat + acetil-CoA (HMG-CoA-liaza);
4. acetoacetat + NADH ⇌ 3-hidroksibutirat + $\mathrm{NAD^+}$.

Neto se za en acetoacetat porabita dva acetil-CoA, dve molekuli CoA pa se sprostita. Jetra tako rešijo tudi pomanjkanje prostega CoA.

Poraba (mišica, srce, ledvica, možgani): 3-hidroksibutirat se oksidira v acetoacetat, ta dobi CoA od sukcinil-CoA (encim **tioforaza**), tiolaza ga nato razreže v dva acetil-CoA. Ker sukcinil-CoA tokrat ne da GTP, je cena en ATP. **Jetra nimajo tioforaze**, zato ketonska telesa lahko le izvažajo.

*Preizkus:* koliko ATP da en 3-hidroksibutirat? ($2{,}5 + 2 \cdot 10 - 1 = 21{,}5$.)

Acetoacetat in 3-hidroksibutirat sta aniona kislin. Ob pomanjkanju inzulina se lipoliza in ketogeneza ne ustavita, zato koncentracija ketonskih teles preseže zmogljivost pufrov in nastane **ketoacidoza**. Pri običajnem stradanju tega ni: ketoni sprožijo nekaj inzulina, ta pa lipolizo zavre.

**8. Sinteza ni obratna razgradnja.** Kadar je glukoze dovolj, jetra in maščobno tkivo gradita maščobne kisline v citosolu. Snov za gradnjo, acetil-CoA, je v mitohondriju in ne more ven. Zato potuje kot **citrat**: v citosolu ga ATP-citrat-liaza ob porabi enega ATP razcepi v acetil-CoA in oksaloacetat.

Prvi pravi korak sinteze je tudi glavna kontrolna točka. **Acetil-CoA-karboksilaza** (ACC, koencim biotin) izvede
$$\begin{gathered}\mathrm{acetil\text{-}CoA + CO_2 + ATP}\\ \mathrm{\to malonil\text{-}CoA + ADP + P_i}\end{gathered}$$
(vir ogljika je hidrogenkarbonat). Nato velik encimski kompleks, **sintaza maščobnih kislin**, na verigo v vsakem krogu doda dva ogljika v štirih korakih: kondenzacija (odcepi se $\mathrm{CO_2}$), redukcija, odcep vode, redukcija. Obe redukciji porabita NADPH. Kondenzacijo poganja prav izguba $\mathrm{CO_2}$; zato se je splačalo prej porabiti ATP.

Za palmitat (sedem krogov; voda in protoni so izpuščeni):
$$\begin{gathered}\mathrm{8\,acetil\text{-}CoA + 7\,ATP + 14\,NADPH}\\ \mathrm{\to palmitat + 8\,CoA + 7\,ADP}\\ \mathrm{+\, 7\,P_i + 14\,NADP^+}\end{gathered}$$

*Preizkus:* zakaj je malonil-CoA sedem in ne osem? (Prvi acetil je začetek verige in se ne karboksilira.)

| | β-oksidacija | Sinteza |
|---|---|---|
| Kje (živali) | matriks | citosol |
| Nosilec verige | CoA | prenašalni protein ACP |
| Elektroni | FAD, $\mathrm{NAD^+}$ | NADPH |
| Kos | acetil-CoA | malonil-CoA |
| 3-hidroksi oblika | L | D |

Rastline maščobne kisline gradijo v plastidih, razgrajujejo pa jih v peroksisomih, ki jim v semenih pravimo glioksisomi.

**9. Eno stikalo za obe poti.**

**Pravilo (vzajemno uravnavanje).** Ko je ACC aktivna, nastaja malonil-CoA, ki je hkrati gradnik sinteze *in* zaviralec CPT1. Zato v isti celici sinteza in razgradnja ne tečeta hkrati s polno hitrostjo.

- Inzulin sproži defosforilacijo ACC: aktivna, sinteza teče.
- Glukagon in AMP-aktivirana kinaza (senzor pomanjkanja energije) povzročita fosforilacijo ACC: neaktivna, CPT1 je sproščena.
- Citrat ACC aktivira, palmitoil-CoA jo zavira.

:::premisli
Mišica za rezervo skoraj ne sintetizira maščobnih kislin, a vseeno vsebuje obliko ACC. Čemu ji služi malonil-CoA?
---
Kot signal. Po obroku malonil-CoA v mišici zavre CPT1, zato mišica pokuri glukozo in maščobo prihrani. Med naporom AMP-aktivirana kinaza ACC ugasne, malonil-CoA pade in maščobne kisline spet vstopajo v mitohondrij.
:::

**10. Holesterol iz istega gradnika.** Acetil-CoA v citosolu ni le snov za maščobne kisline. Jetra iz njega gradijo tudi **holesterol**, sestavino živalskih membran ter izhodno snov za žolčne kisline in steroidne hormone. Vitamin D nastane v koži iz njegovega neposrednega predhodnika.

1. Trije acetil-CoA → HMG-CoA, po enakih reakcijah kot pri ketogenezi, le da v citosolu.
2. HMG-CoA + $2$ NADPH → mevalonat (6 C). Encim **HMG-CoA-reduktaza** določa hitrost cele poti.
3. Mevalonat ob porabi treh ATP izgubi $\mathrm{CO_2}$; nastane izopentenil-pirofosfat (5 C).
4. Šest takih enot se poveže v skvalen (30 C), ta se zapre v obroče in po odcepu treh ogljikov nastane holesterol (27 C).

Reduktazo uravnavajo podobni signali kot ACC. Glukagon in AMP-aktivirana kinaza jo zavreta s fosforilacijo, inzulin jo spodbudi. Kadar je v celici dovolj holesterola, nastaja manj encima, obstoječi pa se hitreje razgradi.

Zdravila **statini** zasedejo aktivno mesto reduktaze. V jetrnih celicah zato holesterola primanjkuje. Odzovejo se z več receptorji za LDL, delce, ki holesterol prenašajo po krvi, in ga tako poberejo iz krvi.

Holesterola ne znamo razgraditi do $\mathrm{CO_2}$, zato ga ne štejemo med goriva. Izloča se z žolčem, delno predelan v žolčne kisline.

*Preizkus:* koliko acetil-CoA porabi en holesterol? (Šest enot po tri, torej $18$.)

## Rešeni primeri

### Primer 1: kokosovo olje na etiketi

Živilska tehnologinja primerja gorivo v energijski ploščici. Glavna maščobna kislina kokosovega olja je lavrinska ($\mathrm{C_{12}H_{24}O_2}$). Koliko ATP da njena popolna oksidacija in kolikokrat več ATP da gram te kisline kot gram glukoze?

**Podatki:** $n = 12$, nasičena; $M_\text{l} = 200{,}3\,\mathrm{g/mol}$; glukoza $M_\text{g} = 180{,}2\,\mathrm{g/mol}$ in $32$ ATP na molekulo; P/O $2{,}5$ in $1{,}5$, acetil-CoA $10$ ATP
**Iščemo:** ATP na molekulo in razmerje ATP na gram

:::formula
$N_\text{ATP} = 4\left(\dfrac{n}{2} - 1\right) + 10 \cdot \dfrac{n}{2} - 2$
:::

**Rešitev:**

1. Krogov je $\frac{12}{2} - 1 = 5$, ker zadnji krog da dva acetil-CoA hkrati.
2. Iz krogov: $5 \cdot 4 = 20$ ATP. Iz šestih acetil-CoA: $6 \cdot 10 = 60$ ATP.
3. Odštejemo aktivacijo: $20 + 60 - 2 = 78$ ATP. Preizkus s pravilom: $7 \cdot 12 - 6 = 78$.
4. Na gram: lavrinska $78/200{,}3 \approx 0{,}389$, glukoza $32/180{,}2 \approx 0{,}178\,\mathrm{mol}$ ATP.
5. Razmerje: $0{,}389/0{,}178 \approx 2{,}2$.
6. Odgovor: ena molekula da $78$ ATP; gram lavrinske kisline da približno $2{,}2$-krat toliko ATP kot gram glukoze. To se ujema z razmerjem energijskih vrednosti na etiketi, $37 : 17 \approx 2{,}2$.

### Primer 2: krava molznica po telitvi

Krava v prvih tednih po telitvi z mlekom odda več energije, kot je poje. Mobilizira maščobo, veterinar pa v krvi izmeri $1{,}8\,\mathrm{mmol/L}$ 3-hidroksibutirata (nad $1{,}2$ govorimo o subklinični ketozi). Računajmo, da jetra palmitat pretvorijo samo v 3-hidroksibutirat, mišice pa ga v celoti oksidirajo. Koliko ATP na palmitat dobijo jetra in koliko mišice? Kolikšna je izguba v primerjavi z neposredno oksidacijo?

**Podatki:** palmitat $n = 16$; krog $4$ ATP; aktivacija $2$ ATP; 3-hidroksibutirat nastane iz $2$ acetil-CoA in $1$ NADH ($2{,}5$ ATP); njegova oksidacija da $21{,}5$ ATP; neposredna oksidacija $106$ ATP
**Iščemo:** ATP v jetrih, ATP v mišicah, razliko

:::formula
$N_\text{jetra} = 7 \cdot 4 - 2 - 2{,}5 \cdot N_\text{HB}$, $\quad N_\text{mišice} = 21{,}5 \cdot N_\text{HB}$
:::

**Rešitev:**

1. Sedem krogov da $8$ acetil-CoA, torej $N_\text{HB} = 8 : 2 = 4$ molekule 3-hidroksibutirata.
2. Jetra: $7 \cdot 4 - 2 = 26$ ATP iz krogov po aktivaciji. Redukcija štirih acetoacetatov porabi $4$ NADH: $4 \cdot 2{,}5 = 10$. Ostane $26 - 10 = 16$ ATP.
3. Mišice: $4 \cdot 21{,}5 = 86$ ATP.
4. Skupaj $16 + 86 = 102$ ATP. Razlika $106 - 102 = 4$ ATP je cena štirih aktivacij s tioforazo.
5. Odgovor: jetra dobijo $16$, mišice $86$ ATP; ovinek stane le $4$ ATP, manj kot $4\,\%$. Zato je ketogeneza dober način izvoza energije. Nevarna postane šele, ko nastajanje preseže porabo. Pri kravi del 3-hidroksibutirata izvira tudi iz butirata, ki nastane v vampu.

### Primer 3: olje iz kvasovke

V bioreaktorju kvasovka *Yarrowia lipolytica* iz glukoze dela olje za biogoriva in krmo. Izračunaj največji teoretični donos palmitinske kisline na gram glukoze. Privzemi: acetil-CoA nastane iz glukoze prek piruvata in se izvozi kot citrat; ves NADPH nastane v pentozafosfatni poti, ki ob popolni oksidaciji glukoze da $12$ NADPH in porabi $1$ ATP; oksaloacetat se v mitohondrij vrača kot malat in s tem prenese elektrone citosolnega NADH. Ali proces potrebuje dodatno glukozo za ATP?

**Podatki:** palmitat: $8$ acetil-CoA, $7$ ATP (ACC), $14$ NADPH; izvoz: $1$ ATP na citrat; glikoliza: $2$ ATP, $2$ NADH na glukozo; piruvat-dehidrogenaza: $2$ NADH na glukozo; NADH $2{,}5$ ATP; $M_\text{p} = 256{,}4$, $M_\text{g} = 180{,}2\,\mathrm{g/mol}$
**Iščemo:** molov glukoze na mol palmitata, donos $Y$ v g/g, bilanco ATP

:::formula
$n_\text{g} = n_\text{ogljik} + n_\text{NADPH}$, $\quad Y = \dfrac{M_\text{p}}{n_\text{g} \cdot M_\text{g}}$
:::

**Rešitev:**

1. Ogljik: ena glukoza da dva piruvata in dva acetil-CoA (ostala dva ogljika uideta kot $\mathrm{CO_2}$). Za $8$ acetil-CoA je potrebno $8 : 2 = 4$ mol glukoze.
2. NADPH: $14 : 12 \approx 1{,}167$ mol glukoze.
3. Skupaj $n_\text{g} = 4 + 1{,}167 = 5{,}167$ mol glukoze na mol palmitata.
4. Donos:
   $$Y = \dfrac{256{,}4}{5{,}167 \cdot 180{,}2} \approx 0{,}275\,\mathrm{g/g}.$$
5. Poraba ATP: $8$ (izvoz) $+ 7$ (ACC) $+ 1{,}167$ (pentozafosfatna pot) $= 16{,}17$. Glikoliza jih da $4 \cdot 2 = 8$.
6. NADH: $8$ iz glikolize (z malatom vstopijo v mitohondrij) in $8$ iz piruvat-dehidrogenaze, torej $16 \cdot 2{,}5 = 40$ ATP. Bilanca: $8 + 40 - 16{,}17 \approx +31{,}8$ ATP.
7. Preizkus ogljika: noter $5{,}167 \cdot 6 = 31$ C; ven $16$ v palmitatu, $8$ kot $\mathrm{CO_2}$ iz piruvat-dehidrogenaze in $7$ iz pentozafosfatne poti, skupaj $31$.
8. Odgovor: največ okoli $0{,}275\,\mathrm{g}$ palmitinske kisline na gram glukoze, torej vsaj $363\,\mathrm{kg}$ glukoze za $100\,\mathrm{kg}$. ATP ne omejuje, saj ga nastane presežek. Omejujeta ogljik in NADPH, zato biotehnologi iščejo cenejši vir NADPH.

### Primer 4: zdaj ti (deklica iz uvoda)

Encim, ki oksidira srednje dolge verige, ne dela. Privzemi, da se palmitat normalno krajša, dokler ne ostane oktanoil-CoA (8 C), potem pa se razgradnja ustavi. Koliko ATP na palmitat celica dobi in kolikšen delež je to? Zakaj sta nizka tako glukoza kot raven ketonskih teles?

**Podatki:** palmitat 16 C, ustavitev pri 8 C; krog $4$ ATP, acetil-CoA $10$ ATP, aktivacija $2$ ATP; popolna oksidacija $106$ ATP
**Iščemo:** ATP do ustavitve, delež, razlago izvidov

:::formula
$N = 4 \cdot (\text{število krogov}) + 10 \cdot (\text{število acetil-CoA}) - 2$
:::

**Rešitev:**

1. Od $16$ do $8$ ogljikov so štirje krogi, vsak odcepi en acetil-CoA. Tu zadnjega »dvojnega« reza ni, zato so acetil-CoA štirje in ne pet.
2. Kopiči se oktanoil-CoA. Celica acil prestavi na karnitin, da sprosti CoA, in oktanoilkarnitin uide v kri. Ta izvid pokaže na **acil-CoA-dehidrogenazo srednje dolgih verig** (okvaro označujemo s kratico MCAD).
3. Dokončaj sam: izračunaj ATP in razloži glukozo ter ketone.

:::premisli
Koliko ATP nastane in zakaj je glukoza nizka?
---
$4 \cdot 4 + 4 \cdot 10 - 2 = 54$ ATP, torej $54/106 \approx 51\,\%$. V resnici je še manj, ker ujeti CoA zavira tudi druge korake. Acetil-CoA primanjkuje, zato nastane malo ketonskih teles. Glukoneogenezi manjkajo ATP, NADH in acetil-CoA, ki aktivira piruvat-karboksilazo; hkrati tkiva brez maščob in ketonov porabijo več glukoze. Ukrep: takoj glukoza, naprej pa redni obroki brez dolgega stradanja in brez pripravkov s srednjeverižnimi maščobami.
:::

## Pogoste napake

- **Osem krogov za osem acetil-CoA.** Zadnji rez da dva kosa naenkrat, zato je krogov $\frac{n}{2} - 1$. Kdor šteje osem krogov, pri palmitatu dobi $4$ ATP preveč.
- **Aktivacija stane en ATP.** Porabi se res ena molekula, a do AMP. Obnova AMP v ADP porabi še eno, zato odštej $2$.
- **»Iz maščobe nastane glukoza.«** Acetil-CoA v ciklu izgubi dva ogljika kot $\mathrm{CO_2}$, preden nastane oksaloacetat, zato neto glukoze ni. Izjeme so glicerol, propionil-CoA in organizmi z glioksilatnim ciklom.
- **»Sinteza je obrnjena β-oksidacija.«** Razlikujejo se prostor, nosilec, prenašalec elektronov in gradnik. Prav zato ju celica lahko uravnava ločeno.
- **Ketoza in ketoacidoza sta isto.** Med stradanjem je ketonskih teles nekaj $\mathrm{mmol/L}$ in pH ostane blizu normalnega. Pri ketoacidozi ni zavore inzulina, koncentracije so večkrat višje in pH pade.

## Povzetek

- **Aktivacija** maščobne kisline stane $2$ ATP; v mitohondrij jo spravi karnitin (CPT1).
- **β-oksidacija**: oksidacija (FAD), voda, oksidacija ($\mathrm{NAD^+}$), tioliza; krog da $4$ ATP in acetil-CoA.
- Nasičena kislina s sodim $n$ da:

$$N_\text{ATP} = 7n - 6$$

- **Dvojna vez** zmanjša izkupiček; liha veriga da propionil-CoA in s tem možnost za glukozo.
- **Ketonska telesa** nastajajo v jetrih, porabljajo jih drugi organi; jetra nimajo tioforaze.
- **Sinteza** teče v citosolu z malonil-CoA in NADPH. Palmitat porabi $8$ acetil-CoA, $7$ ATP in $14$ NADPH.
- **Malonil-CoA** je stikalo: gradi maščobo in zavira CPT1.
- Inzulin vklopi ACC, glukagon in AMP-aktivirana kinaza jo izklopita.
- **Holesterol** nastaja v citosolu iz $18$ acetil-CoA; hitrost določa HMG-CoA-reduktaza, ki jo zavirajo statini.

## Za izpit

Znati moraš povedati:

- definicijo β-oksidacije, štiri korake z encimi in produkti ter vlogo karnitinskega čolnička;
- izpeljavo bilance $N_\text{ATP} = 7n - 6$ s pogoji in popravke za dvojne vezi in liho verigo;
- nastanek in porabo ketonskih teles ter zakaj jih jetra ne porabljajo;
- pot acetil-CoA v citosol, reakcijo ACC, štiri korake sintaze in porabo za palmitat;
- vzajemno uravnavanje z malonil-CoA in hormoni;
- pot od acetil-CoA do holesterola, njen uravnavani encim in delovanje statinov.

### Naloga 1

Bolnik po operaciji prebavil dva tedna skoraj ne je. Njegova jetra na dan izločijo $150\,\mathrm{g}$ 3-hidroksibutirata ($M = 104{,}1\,\mathrm{g/mol}$), ki ga možgani in mišice v celoti oksidirajo. (a) Koliko gramov palmitinske kisline ($256{,}4\,\mathrm{g/mol}$) jetra za to porabijo na dan? (b) Koliko molov ATP pri tem dobijo jetra in koliko druga tkiva? (c) Koliko glukoze ($32$ ATP, $180{,}2\,\mathrm{g/mol}$) bi druga tkiva sicer morala oksidirati? (d) Koliko telesnih beljakovin to prihrani, če je za $1\,\mathrm{g}$ glukoze potrebnih okoli $1{,}75\,\mathrm{g}$ beljakovin?

**Rešitev:**

1. Množina 3-hidroksibutirata: $150/104{,}1 \approx 1{,}441\,\mathrm{mol}$.
2. En palmitat da $8$ acetil-CoA in s tem $4$ molekule 3-hidroksibutirata, zato je potrebno $1{,}441/4 \approx 0{,}360\,\mathrm{mol}$ palmitata.
3. (a) Masa: $0{,}3602 \cdot 256{,}4 \approx 92{,}4\,\mathrm{g}$.
4. (b) Jetra: na palmitat $7 \cdot 4 - 2 - 4 \cdot 2{,}5 = 16$ ATP, torej $0{,}3602 \cdot 16 \approx 5{,}8\,\mathrm{mol}$. Druga tkiva: $1{,}441 \cdot 21{,}5 \approx 31{,}0\,\mathrm{mol}$.
5. (c) Glukoza: $31{,}0/32 \approx 0{,}968\,\mathrm{mol}$, kar je $0{,}968 \cdot 180{,}2 \approx 174\,\mathrm{g}$.
6. (d) Beljakovine: $174 \cdot 1{,}75 \approx 305\,\mathrm{g}$ na dan.
7. Odgovor: jetra porabijo okoli $92\,\mathrm{g}$ palmitinske kisline, sama dobijo $5{,}8\,\mathrm{mol}$ ATP, drugim tkivom dajo $31\,\mathrm{mol}$. To nadomesti okoli $174\,\mathrm{g}$ glukoze in do $305\,\mathrm{g}$ beljakovin. Ocena je zgornja meja, ker mišice lahko oksidirajo tudi maščobne kisline. Pove pa, zakaj človek brez ketonskih teles stradanja ne bi dolgo preživel: razgradil bi lastne mišice.

### Naloga 2

Natančno opiši reakcijo acetil-CoA-karboksilaze in njeno uravnavanje. Utemelji, zakaj v jetrni celici sinteza in β-oksidacija ne tečeta hkrati. Nato napovej učinka zdravila, ki ACC v jetrih zavre (preizkušajo ga pri zamaščenosti jeter).

**Rešitev:**

1. Reakcija: acetil-CoA + hidrogenkarbonat + ATP → malonil-CoA + ADP + $\mathrm{P_i}$. Biotin najprej ob porabi ATP sprejme karboksilno skupino in jo nato prenese na acetil-CoA. Korak je nepovraten in prvi, ki je namenjen samo sintezi maščobnih kislin.
2. Aktivirata ga citrat (znak obilja acetil-CoA) in inzulin prek defosforilacije. Zavirata ga palmitoil-CoA (končni produkt) in fosforilacija, ki jo spodbujata glukagon in AMP-aktivirana kinaza.
3. Produkt malonil-CoA zavre CPT1. Ko sinteza teče, nove verige ne morejo v mitohondrij, zato jih celica ne razgradi sproti.
4. V obratni smeri: ob nizkem malonil-CoA sinteza nima gradnika, CPT1 pa je sproščena. Isti metabolit torej poti preklopi nasprotno. Brez tega bi krožni proces samo porabljal ATP.
5. Zdravilo: malonil-CoA pade, zato se hkrati zmanjša sinteza in poveča β-oksidacija. Maščoba v jetrih se zmanjša po obeh poteh. Ker nastane več acetil-CoA, lahko narastejo tudi ketonska telesa.
6. Možen stranski učinek: malonil-CoA je potreben tudi za podaljševanje večkrat nenasičenih kislin. Kadar teh primanjkuje, jetra sproščajo več triacilglicerolov v kri.

### Naloga 3

Sončnično seme med kalitvijo še nima zelenih listov, sadiko pa gradi iz olja. Glavna kislina je linolna (18 C, *cis*-Δ⁹,Δ¹², $M = 280{,}4\,\mathrm{g/mol}$). (a) Koliko ATP da popolna oksidacija linolne kisline v človeški mišici po obroku s sončničnim oljem? (b) V semenu se acetil-CoA prek glioksilatnega cikla pretvori v sladkor: iz štirih acetil-CoA nastane ena glukoza. Koliko gramov glukoze da $1\,\mathrm{g}$ linolne kisline? (c) Zakaj tega človek ne zmore, krava pa iz nekaj odstotkov mlečnih kislin s $17$ ogljiki vseeno lahko dobi glukozo?

**Rešitev:**

1. (a) Nasičena kislina z $18$ C: $7 \cdot 18 - 6 = 120$ ATP.
2. Po treh krogih postane Δ⁹ *cis*-Δ³. Izomeraza jo premakne v *trans*-Δ², prvi korak odpade: $-1{,}5$ ATP.
3. Po naslednjem krogu postane Δ¹² *cis*-Δ⁴. Dehidrogenaza naredi še *trans*-Δ² (ta $\mathrm{FADH_2}$ nastane), dienoil-CoA-reduktaza porabi NADPH: $-2{,}5$ ATP. Izomeraza nato vez premakne na pravo mesto.
4. Skupaj $120 - 1{,}5 - 2{,}5 = 116$ ATP.
5. (b) $18$ C da $9$ acetil-CoA, torej $9/4 = 2{,}25$ mol glukoze na mol kisline.
6. Masa:
   $$\dfrac{2{,}25 \cdot 180{,}2}{280{,}4} \approx 1{,}45\,\mathrm{g}$$
   glukoze na gram. Masa naraste, ker se v molekulo vgradi kisik; suha snov kalečega semena zato lahko začasno zraste.
7. (c) Glioksilatni cikel z izocitrat-liazo in malat-sintazo obide koraka, v katerih se sprosti $\mathrm{CO_2}$. Človek teh encimov nima, zato se ogljika acetila izgubita, preden bi nastal neto oksaloacetat.
8. Kislina s $17$ C da sedem acetil-CoA in en propionil-CoA ($7 \cdot 2 + 3 = 17$). Propionil-CoA postane sukcinil-CoA in nato oksaloacetat; dva taka data eno glukozo. Isto pot krava uporablja za propionat iz vampa, ki je njen glavni vir glukoze.
9. Odgovor: $116$ ATP; okoli $1{,}45\,\mathrm{g}$ glukoze; človek nima glioksilatnega cikla, liha veriga pa vstopi v cikel kot sukcinil-CoA.

## Drugače: Na sliki

Obe poti nariši v isto celico in poišči edino mesto, kjer se vidita.

:::risba skica
opis: Shema jetrne celice. Vodoravni pas je notranja mitohondrijska membrana, zgoraj citosol, spodaj matriks. Levo gre acil-CoA iz citosola skozi CPT1 v matriks, kjer β-oksidacija naredi acetil-CoA. Desno gre citrat iz matriksa v citosol, kjer nastane malonil-CoA in iz njega palmitat. Črtkana puščica od malonil-CoA do CPT1 pomeni zaviranje.
območje: 0; 0 .. 330; 240
pravokotnik: 0; 98 .. 330; 118 | siva
napis: 60; 214 | acil-CoA
puščica: 60; 202 -> 60; 124 | | | modra
pravokotnik: 35; 94 .. 85; 122 | ozadje
napis: 60; 108 | CPT1
puščica: 60; 92 -> 60; 74 | | | modra
napis: 60; 62 | β-oksidacija
puščica: 60; 50 -> 60; 32 | | | modra
napis: 60; 20 | acetil-CoA
puščica: 102; 20 -> 194; 20
napis: 225; 20 | citrat
puščica: 225; 32 -> 225; 130 | | | zelena
napis: 225; 140 | citrat
puščica: 225; 151 -> 225; 166 | | | zelena
napis: 225; 177 | malonil-CoA
puščica: 225; 188 -> 225; 203 | | | zelena
napis: 225; 214 | palmitat
puščica: 184; 172 -> 88; 126 | | | rdeča črtkano
napis: 128; 166 | zavira
napis: 292; 156 | citosol
napis: 292; 62 | matriks
:::

Sledi z očmi trem prizorom:

1. **Po obroku.** Citrata je veliko, desni tok teče navzgor v palmitat. Malonil-CoA s črtkano puščico zapre CPT1, leva stran miruje.
2. **Ponoči.** Glukagon ugasne ACC. Črtkana puščica izgine, CPT1 se odpre, levi tok teče v acetil-CoA.
3. **Po dveh dneh brez hrane.** Levi tok je tako močan, da acetil-CoA preseže zmogljivost cikla. Citrata skoraj ni, ker manjka oksaloacetata. Presežek gre v ketonska telesa.

## Drugače: Uporaba v stroki

- **Presejanje novorojencev.** Iz kaplje krvi s pete masni spektrometer izmeri acilkarnitine različnih dolžin. Dolžina, ki se kopiči, pove, kateri encim ne dela.
- **Reja živine.** Prosta maščobna kislina in 3-hidroksibutirat v krvi pokažeta energijski primanjkljaj črede, še preden pade količina mleka. Živali dajo propilenglikol, iz katerega v jetrih nastane glukoza.
- **Farmacija.** Zaviralci prenašalca SGLT2 z urinom odstranjujejo glukozo in znižajo inzulin. Redko sprožijo ketoacidozo ob skoraj normalni glukozi, zato farmacevt bolnika opozori na slabost in hitro dihanje.
- **Nega kože.** Lojnice same sintetizirajo maščobne kisline za loj. Zaviranje ACC v koži so preizkušali kot pristop k zdravljenju aken.
- **Rastline.** Nekateri herbicidi zavirajo plastidno ACC trav. Širokolistne rastline imajo večinoma drugačno obliko encima in škropljenje preživijo.

## Drugače: Bolj natančno

**Zakaj razgradnja uporablja FAD in ne $\mathrm{NAD^+}$ v prvem koraku.** Odvzem vodikov nasičeni verigi ($\mathrm{CH_2{-}CH_2}$ v $\mathrm{CH{=}CH}$) sprosti premalo energije za redukcijo $\mathrm{NAD^+}$. Vezani FAD ima bolj pozitiven potencial in elektrone sprejme. Preda jih prenašalcu ETF, ta pa ubikinonu, torej mimo kompleksa I. Od tod $1{,}5$ namesto $2{,}5$ ATP.

**Peroksisomi.** Verige z več kot $20$ ogljiki se začnejo krajšati v peroksisomih. Tam acil-CoA-oksidaza elektrone prenese neposredno na kisik, nastane $\mathrm{H_2O_2}$, energija prvega koraka se izgubi kot toplota. Tako dela tudi β-oksidacija v rastlinah, zato naša bilanca $7n - 6$ zanje ne velja.

**Dva ločena HMG-CoA.** V jetrnem matriksu HMG-CoA vodi v ketonska telesa, v citosolu v mevalonat. Statini zavirajo le citosolno pot, zato ketogeneze neposredno ne ustavijo.

**Vir NADPH pri živalih.** Kadar se oksaloacetat v citosolu prek malata pretvori v piruvat, jabolčni encim da en NADPH na izvoženi citrat. Osem citratov pokrije osem od štirinajstih NADPH, šest jih prispeva pentozafosfatna pot. Vračanje piruvata v oksaloacetat pa stane en ATP na molekulo.

## Preveri se

? Graf shematsko kaže krvne koncentracije odraslega med popolnim stradanjem. Po koliko dneh 3-hidroksibutirat prvič preseže glukozo?
:::risba graf
opis: Dve krivulji v mmol/L v odvisnosti od dni stradanja. Polna črta, glukoza: 5 na začetku, 4,2 prvi dan, 3,6 tretji dan in naprej. Črtkana črta, 3-hidroksibutirat: 0,1 na začetku, 0,4 prvi dan, 1,6 drugi dan, 3,6 četrti dan, 5 osmi dan. Črti se sekata četrti dan.
x: 0 .. 8 | 1 | čas [dni]
y: 0 .. 6 | 1 | c [mmol/L]
črta: 0; 5 -> 1; 4,2 -> 3; 3,6 -> 8; 3,6 | modra
črta: 0; 0,1 -> 1; 0,4 -> 2; 1,6 -> 4; 3,6 -> 8; 5 | oranžna črtkano
napis: 6,8; 3,2 | glukoza
napis: 5,6; 5,1 | 3-hidroksibutirat
:::
= 4 | 0,3
~ 3 | Tretji dan se glukoza ustali, ketonska telesa pa so še pod njo.
~ 3,6 | To je koncentracija v presečišču (navpična os). Čas odčitaš na vodoravni osi.
~ 8 | Osmi dan je 3-hidroksibutirat najvišji na grafu. Glukozo je presegel že prej.
> Črti se sekata pri $4$ dneh in $3{,}6\,\mathrm{mmol/L}$. Glukoza se ustali, ker jo možgani delno nadomestijo s ketonskimi telesi.

? Oceni, koliko ATP da popolna oksidacija arahidinske kisline iz arašidovega olja ($20$ C, nasičena).
= 134 | 1
~ 138 | Štel si deset krogov. Krogov je $20/2 - 1 = 9$, ker zadnji rez da dva acetil-CoA.
~ 136 | Pozabil si odšteti aktivacijo, ki stane dva ATP.
~ 98 | To je samo ATP iz desetih acetil-CoA po aktivaciji. Manjkajo NADH in $\mathrm{FADH_2}$ iz devetih krogov.
> $9 \cdot 4 + 10 \cdot 10 - 2 = 134$, enako kot $7 \cdot 20 - 6$.

? Zakaj jetra ketonskih teles, ki jih sama naredijo, ne porabijo za energijo?
- Ker ketonska telesa ne morejo v mitohondrije.
~ V jetrnih mitohondrijih celo nastanejo, v mitohondrije drugih tkiv pa brez težav vstopijo.
+ Ker nimajo tioforaze, ki bi acetoacetat spet aktivirala s CoA.
- Ker jetra med stradanjem energije ne potrebujejo.
~ Potrebujejo je veliko, predvsem za glukoneogenezo. Dobijo jo iz β-oksidacije.
> Brez prenosa CoA s sukcinil-CoA acetoacetat ne postane acetoacetil-CoA. Zato ga jetra izvozijo in ne nastane prazen krog.

? Izolirani mitohondriji popolnoma razgradijo nasičeno maščobno kislino s sodim številom ogljikov. V samih krogih β-oksidacije nastane natanko $6$ molekul $\mathrm{FADH_2}$. Koliko ogljikov ima kislina?
= 14
~ 12 | Šest krogov si množil z dva. Zadnji krog da dva acetil-CoA, zato je kosov sedem.
~ 6 | To je število krogov, ne ogljikov.
> En $\mathrm{FADH_2}$ na krog pomeni $6$ krogov in $7$ acetil-CoA, torej $7 \cdot 2 = 14$ ogljikov (miristinska kislina).

? Krema proti aknam v celicah lojnic zavre acetil-CoA-karboksilazo. Kaj pričakuješ v teh celicah?
- Manj sinteze in manj β-oksidacije, ker sta poti povezani.
~ Povezani sta nasprotno: malonil-CoA eno omogoča, drugo zavira.
- Več sinteze, ker se acetil-CoA ne porablja za malonil-CoA.
~ Acetil-CoA se v verigo lahko vgradi le kot malonil-CoA. Brez njega sinteza zastane.
+ Manj sinteze maščobnih kislin in lažji vstop acilov v mitohondrije.
> Malonil-CoA pade. Sintaza ostane brez gradnika, CPT1 pa brez zaviralca, zato nastane manj loja.

:::simboli
N | število molekul ATP na molekulo goriva (indeks HB: število 3-hidroksibutiratov) | N_\text{ATP} = 7n - 6 | – | nasičena veriga s sodim $n$
n | število ogljikov v verigi (z indeksom: množina snovi) | | – | $n_\text{g}$ je glukoza na mol palmitata
M | molska masa | | g/mol
Y | donos produkta na maso glukoze | Y = \frac{M_\text{p}}{n_\text{g} \cdot M_\text{g}} | g/g
:::

<<RACUN
enako: 4*(n/2-1)+10*n/2-2 | 7*n-6
vrednost: 7*16-6 | 106
vrednost: 120-1.5-2.5 | 116
vrednost: 5*4+6*10-2 | 78
vrednost: 78/200.3/(32/180.2) | 2.19
vrednost: 2.5+2*10-1 | 21.5
vrednost: 7*4-2-4*2.5 | 16
vrednost: 16+4*21.5 | 102
vrednost: 4+14/12 | 5.167
vrednost: 256.4/(5.1667*180.2) | 0.275
vrednost: 100/0.27539 | 363
vrednost: 8+40-(8+7+14/12) | 31.8
vrednost: 4*4+4*10-2 | 54
vrednost: 150/104.1/4*256.4 | 92.4
vrednost: 150/104.1*21.5 | 31.0
vrednost: 150/104.1*21.5/32*180.2 | 174
vrednost: 2.25*180.2/280.4 | 1.45
vrednost: 9*4+10*10-2 | 134
molska: C12H24O2 | 200.3
molska: C16H32O2 | 256.4
molska: C18H32O2 | 280.4
molska: C4H8O3 | 104.1
>>
