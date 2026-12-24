---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Začnimo z izpitno nalogo, ki je zdaj še ne moreš rešiti.

*V hladilnici je $200$ ton jabolk. Ventilator ves čas dovaja svež zrak. Ponoči za osem ur zmanjka elektrike: ventilator se ustavi, komora se ogreje. Zjutraj tok spet steče in čez nekaj ur sta temperatura in sestava zraka taki kot prej. Upravljavec vseeno pravi, da bodo jabolka do konca tedna premehka za prodajo. Izračunaj, koliko časa so bila nad nevarno mejo, in utemelji, zakaj vrnitev elektrike zorenja ni ustavila.*

Manjka ti ime snovi, ki se je nabrala v zraku, in njena biokemija. To je etilen, plinast rastlinski hormon. Isti nabor signalov odloča tudi, kam raste korenina, kdaj seme vzkali in kdaj list ob suši zapre reže. Odgovor te čaka v Primeru 3.

## Razlaga

### Kaj je rastlinski hormon

**Definicija.** Rastlinski hormon (fitohormon) je majhna organska molekula, ki jo rastlina izdela sama in ki že v zelo nizki koncentraciji (pogosto pod $1\,\mathrm{\mu mol/L}$) prek receptorja uravnava rast, razvoj ali odziv na okolje. Za razliko od živalskih hormonov nima posebne žleze: nastaja v mnogih tkivih in lahko deluje na mestu nastanka ali daleč stran.

Učinek je odvisen od treh stvari: koncentracije, občutljivosti tkiva in razmerja do drugih hormonov. Zato stavek »hormon X povzroči Y« brez tkiva in koncentracije ne pove dovolj.

**Hitro preveri.** Je saharoza hormon? Ne: v floemu je je veliko in je predvsem hrana, čeprav lahko tudi signalizira.

### Avksini: smer in podaljševanje

Glavni naravni avksin je **indol-3-ocetna kislina (IAA)**. Nastaja predvsem v mladih listih in vršičkih iz triptofana: aminotransferaza TAA1 naredi indol-3-piruvat, encim YUCCA pa IAA.

**Kisla rast.** Avksin v nekaj minutah poveča delovanje $\mathrm{H^+}$-ATPaze v plazmalemi. Ta črpalka je majhen električni generator: z energijo ATP potiska protone v celično steno (**apoplast**). Tam pH pade, beljakovine **ekspanzini** zrahljajo vezi med celulozo in hemicelulozami, turgor pa steno raztegne. Hkrati se membrana hiperpolarizira, kar poganja vstop $\mathrm{K^+}$ in vzdržuje turgor.

**Izražanje genov.** Avksin deluje kot molekulsko lepilo med receptorjem **TIR1** in represorjem **Aux/IAA**. TIR1 je del ubikvitin-ligaze: represor se označi z ubikvitinom in razgradi v proteasomu, transkripcijski dejavniki ARF pa so sproščeni.

**Hitro preveri.** Ali avksin gen aktivira neposredno? Ne, odstrani njegov represor.

### Ionska past: zakaj avksin potuje le v eno smer

IAA je šibka kislina s $\mathrm{p}K_a \approx 4{,}75$. Nevtralna oblika HA prehaja membrano, anion $\mathrm{A^-}$ skoraj ne.

:::risba skica
opis: Dve sosednji celici druga nad drugo, med njima celična stena. V steni je pH 5,5 in del avksina je v nevtralni obliki HA, ki vstopi v spodnjo celico. V citosolu je pH 7,0, zato HA razpade na anion in proton. Anion lahko izstopi le skozi prenašalke PIN na spodnji strani celice, zato avksin teče navzdol.
območje: 0; 0 .. 20; 14
pravokotnik: 3; 9 .. 17; 13,6 | zelena
pravokotnik: 3; 1 .. 17; 6 | zelena
napis: 7; 12,4 | citosol, pH 7,0 | sredina
napis: 10; 10,9 | A^- | sredina
puščica: 10; 10,2 -> 10; 8,2
napis: 13,2; 9,8 | PIN | sredina
napis: 4,2; 7,5 | stena, pH 5,5 | sredina
napis: 10; 7,5 | HA | sredina
puščica: 10; 6,9 -> 10; 5
napis: 10; 4,2 | HA → A^- + H^+ | sredina
puščica: 10; 3,4 -> 10; 0,2
napis: 13,2; 1,8 | PIN | sredina
:::

**Izrek (ionska past).** Naj membrano prehaja samo HA, naj bo $\mathrm{p}K_a$ na obeh straneh enak in naj bo doseženo ravnotežje, torej $[\mathrm{HA}]_n = [\mathrm{HA}]_z$ (n znotraj, z zunaj). Potem je razmerje skupnih koncentracij

$$R = \frac{1 + 10^{\mathrm{pH}_n - \mathrm{p}K_a}}{1 + 10^{\mathrm{pH}_z - \mathrm{p}K_a}}$$

**Izpeljava.** Iz Henderson-Hasselbalchove enačbe je $[\mathrm{A^-}] = [\mathrm{HA}] \cdot 10^{\mathrm{pH} - \mathrm{p}K_a}$. Skupna koncentracija na eni strani je $[\mathrm{HA}] + [\mathrm{A^-}] = [\mathrm{HA}]\,(1 + 10^{\mathrm{pH} - \mathrm{p}K_a})$. Skupni koncentraciji delimo; ker je $[\mathrm{HA}]$ na obeh straneh enaka, se okrajša. $\blacksquare$

Na skici najprej napovej, kaj se zgodi z avksinom v celici, če se protonska črpalka ustavi; nato premakni drsnik proti pH $7{,}0$.

:::skica avksin/ionska-past
opis: Interaktivna skica celične stene in citosola s pikami za molekule avksina. V steni je vedno 5 pik. Na začetku je pH stene 5,5 in pH citosola 7,0: v steni je nevtralnih 15 odstotkov molekul, v citosolu pa se nabere 27-krat več avksina, skoraj ves kot anion. Učenec spreminja pH stene od 5,0 do 7,0. Pri pH 5,0 je razmerje 64, pri pH 7,0, ko črpalka stoji, pa 1: past izgine.
:::

Avksin se torej nabira v citosolu. Ven gre le skozi prenašalke **PIN**; te sedijo na eni strani celice, zato je tok usmerjen. To je **polarni transport**. V steblu teče od vršička proti koreninam (bazipetalno). Ko svetloba ali težnost prenašalke premesti, se avksin nabere na eni strani organa:

- **fototropizem:** na senčni strani stebla ga je več, ta raste hitreje, steblo se ukrivi k svetlobi;
- **gravitropizem:** v ležeči rastlini se nabere spodaj; steblo se ukrivi navzgor, korenina navzdol.

Razlaga razlike je v **optimumu**: korenina ima najboljšo koncentracijo tisočkrat in več nižjo od stebla, zato jo količina, ki steblo pospeši, zavre.

Avksin iz vršička tudi zavira stranske brste (**vršna prevlada**), spodbuja stranske in nadomestne korenine, prevodna tkiva ter razvoj ploda. Sintetični 2,4-D v velikem odmerku ubija dvokaličnice in je herbicid.

:::premisli
Izrežeš kos vrbove veje in ga v vlažnem zraku obesiš narobe obrnjenega. Napovej, na katerem koncu bodo pognale korenine.
---
Na koncu, ki je bil na drevesu spodaj, čeprav je zdaj zgoraj. Prenašalke PIN ostanejo na istih straneh celic, zato avksin še vedno teče proti prvotnemu spodnjemu koncu in se tam nabere. Polarnost je lastnost tkiva, ne posledica težnosti. Zato potaknjence obračamo prav.
:::

### Citokinini: delitev in mladost

**Citokinini** so derivati adenina s stransko verigo na dušiku N⁶; naravni je npr. **zeatin**. Encim IPT pripne izoprenoidno verigo na ADP ali ATP. Veliko jih nastane v koreninskih vršičkih, od koder gredo s ksilemom navzgor.

Signal teče po fosfatih: receptorska histidin-kinaza (AHK) preda fosfat prenašalcu AHP, ta v jedru regulatorju ARR, ki prižge gene. Citokinini spodbujajo delitev celic, rast stranskih brstov, nastanek poganjkov in kloroplastov ter **zadržijo staranje** listov.

V tkivni kulturi odloča *razmerje* med avksinom in citokininom (Skoog in Miller, 1957):

| Avksin : citokinin | Kaj zraste iz kalusa |
|---|---|
| visoko | korenine |
| uravnoteženo | neorganiziran kalus |
| nizko | poganjki |

**Hitro preveri.** Če podvojiš oba hormona, se razmerje ne spremeni, zato pričakuješ podoben tip organa (dokler koncentraciji nista škodljivi).

### Giberelini: višina in kalitev

**Giberelini (GA)** so diterpenoidi. Nastanejo iz geranilgeranil-difosfata prek *ent*-kaurena; dejavni so le nekateri, npr. $\mathrm{GA_1}$, $\mathrm{GA_3}$ in $\mathrm{GA_4}$. Podaljšujejo členke stebla (internodije, dele med dvema kolencema), spodbujajo kalitev, pri mnogih rastlinah cvetenje, večajo jagode grozdja brez pečk.

Tudi tu je ključ represor. Beljakovine **DELLA** zavirajo rast. Giberelin se veže na receptor **GID1**, kompleks prime DELLA, ubikvitin-ligaza jo označi, proteasom razgradi, rast steče.

V kalečem ječmenu kalček odda giberelin v **alevronsko plast**. Ta izdela α-amilazo, ki razgradi škrob endosperma v sladkorje. Na tem stoji slajenje v pivovarni in del proizvodnje bioetanola.

**Hitro preveri.** Rastlina brez DELLA je visoka tudi brez giberelina, ker zavore sploh ni.

### Abscizinska kislina: suša in mirovanje

**Abscizinska kislina (ABA)** je seskviterpenoid s 15 ogljiki, a ne nastane neposredno iz C₁₅-predhodnika, temveč s cepitvijo karotenoidov (C₄₀); ključni encim je NCED. Ob suši se njena koncentracija v listu lahko poveča večdesetkrat.

ABA se veže na receptor **PYR/PYL**, ta zavre fosfatazo **PP2C**, zato se kinaza **SnRK2** aktivira. V celici zapiralki sledi električni dogodek:

1. SnRK2 odpre anionski kanal SLAC1; $\mathrm{Cl^-}$ in malat odtekata, membrana se **depolarizira**.
2. Depolarizacija odpre kanale, skozi katere izteka $\mathrm{K^+}$.
3. Celica izgubi topljence, voda jim sledi, turgor pade, reža se zapre.

V semenu ABA vzdržuje **mirovanje** (dormanco) in sproži nastanek zaščitnih beljakovin LEA. Kalitev je zato odvisna od razmerja ABA proti GA. Ime zavaja: odpadanje listov uravnava predvsem etilen.

### Etilen: plin, ki zori

**Etilen** $\mathrm{C_2H_4}$ nastane iz metionina prek S-adenozilmetionina (SAM). Encim **ACC-sintaza** (ACS) iz SAM naredi ACC (1-aminociklopropan-1-karboksilno kislino); to je običajno najpočasnejši korak. **ACC-oksidaza** (ACO) nato porabi kisik in askorbat, ki prispeva dva vodika:

$$\mathrm{C_4H_7NO_2 + O_2 + 2\,[H] \to C_2H_4 + CO_2 + HCN + 2\,H_2O}$$

Strupeni HCN celica takoj pretvori v β-cianoalanin. Ker je potreben kisik, sadje hranijo pri znižanem $\mathrm{O_2}$.

Signalna pot je obrnjena. Receptor (npr. **ETR1**) je dejaven *brez* etilena: drži kinazo CTR1 prižgano in ta zavira odziv. Ko se etilen veže na bakrov ion v receptorju, ga izklopi; EIN2 in EIN3 prižgeta gene.

:::premisli
Mutirani receptor ETR1 ne more vezati etilena, sicer pa deluje. Kako se rastlina odzove na etilen in zakaj zadošča že en mutirani alel?
---
Ne odzove se: takega receptorja etilen ne more izklopiti, zato CTR1 ostane prižgan in odziv zavrt. Mutacija je dominantna, saj mutirani receptor zavira naprej tudi ob izklopljenih normalnih. Paradižnik s tako mutacijo ne dozori pravilno.
:::

Etilen pospešuje zorenje, staranje in **odpadanje** listov in plodov, v poplavljenih koreninah nastanek zračnih prostorov, pri kalčkih v temi pa **trojni odziv**: krajše in debelejše steblo ter izrazitejši kaveljček. **Klimakterijski plodovi** (jabolko, banana, paradižnik) med zorenjem močno povečajo dihanje, etilen pa pri njih pospeši lastno nastajanje. To je **avtokataliza**. Neklimakterijski (grozdje, jagoda, citrusi) tega skoka nimajo.

### Kdo s kom in proti komu

| Odločitev | Spodbuja | Zavira |
|---|---|---|
| kalitev | GA | ABA |
| rast stranskega brsta | citokinin | avksin |
| odpadanje lista | etilen | avksin |
| odprtost rež | citokinin (šibkeje) | ABA |
| zorenje jabolka | etilen | avksin |

Skupni vzorec štirih od petih poti: hormon odziva ne »prižge« neposredno, ampak **odstrani zavoro** (Aux/IAA, DELLA, PP2C, dejavni receptor etilena). Izjema je citokinin, ki svoj receptor vklopi. Poleg petih klasičnih skupin rastline uporabljajo še brasinosteroide, jasmonate, salicilno kislino in strigolaktone.

## Rešeni primeri

### Primer 1: gojišče pod LED-svetilkami

Laboratorij razmnožuje orhideje v komori z LED-osvetlitvijo. Gojišče ima $1{,}0\,\mathrm{mg/L}$ citokinina BAP ($225{,}3\,\mathrm{g/mol}$) in $0{,}10\,\mathrm{mg/L}$ avksina NAA ($186{,}2\,\mathrm{g/mol}$). Kaj pričakuješ iz kalusa?

**Podatki:** $\gamma_B = 1{,}0\,\mathrm{mg/L}$, $\gamma_N = 0{,}10\,\mathrm{mg/L}$, $M_B = 225{,}3\,\mathrm{g/mol}$, $M_N = 186{,}2\,\mathrm{g/mol}$
**Iščemo:** molsko razmerje citokinin : avksin in tip organa

:::formula
$c = \dfrac{\gamma}{M}$
:::

**Rešitev:**

1. BAP: $\dfrac{1{,}0}{225{,}3} \approx 0{,}00444\,\mathrm{mmol/L}$, torej $4{,}44\,\mathrm{\mu mol/L}$.
2. NAA: $\dfrac{0{,}10}{186{,}2} \approx 0{,}000537\,\mathrm{mmol/L}$, torej $0{,}537\,\mathrm{\mu mol/L}$.
3. Razmerje: $\dfrac{4{,}44}{0{,}537} \approx 8{,}3$ v korist citokinina. Primerjamo množine, ker se na receptor vežejo molekule, ne miligrami.
4. Odgovor: prevladuje citokinin, zato pričakujemo poganjke. Za ukoreninjenje jih prestavimo na gojišče z več avksina.

### Primer 2: kako močna je ionska past

V steni je pH $5{,}5$, v citosolu $7{,}0$, $\mathrm{p}K_a$ IAA je $4{,}75$. (a) Kolikšen delež IAA je v steni v nevtralni obliki? (b) Kolikokrat se IAA nabere v citosolu? (c) Strup ustavi $\mathrm{H^+}$-ATPazo in pH stene naraste na $7{,}0$. Kaj se zgodi z razmerjem?

**Podatki:** $\mathrm{pH}_z = 5{,}5$, $\mathrm{pH}_n = 7{,}0$, $\mathrm{p}K_a = 4{,}75$
**Iščemo:** delež $x$ nevtralne oblike zunaj in razmerje $R$ pred zastrupitvijo in po njej

:::formula
$x = \dfrac{1}{1 + 10^{\mathrm{pH}_z - \mathrm{p}K_a}}$, $\quad R = \dfrac{1 + 10^{\mathrm{pH}_n - \mathrm{p}K_a}}{1 + 10^{\mathrm{pH}_z - \mathrm{p}K_a}}$
:::

**Rešitev:**

1. Zunaj: $1 + 10^{0{,}75} \approx 6{,}62$, zato je $x = \dfrac{1}{6{,}62} \approx 0{,}151$.
2. Znotraj: $1 + 10^{2{,}25} \approx 178{,}8$.
3. $R = \dfrac{178{,}8}{6{,}62} \approx 27$.
4. Po zastrupitvi sta pH enaka, zato sta števec in imenovalec enaka in je $R = 1$.
5. Odgovor: nevtralne oblike je v steni $15\,\%$, avksin se v citosolu nabere $27$-krat. Brez protonske črpalke past izgine, z njo pa pogon polarnega transporta.

### Primer 3: izpad elektrike v hladilnici

Zdaj reši nalogo iz uvoda. V komori je $800\,\mathrm{m^3}$ zraka in $200\,\mathrm{t}$ jabolk, ki pri $1\,^\circ\mathrm{C}$ oddajajo $0{,}50\,\mathrm{\mu L}$ etilena na kilogram na uro. (a) S kolikšnim tokom svežega zraka ohranjaš $0{,}50\,\mathrm{\mu L/L}$? (b) Med osemurnim izpadom zračenja ni, zaradi ogrevanja pa računaj s trikratnim oddajanjem. Kolikšna je koncentracija na koncu? (c) Koliko časa so jabolka skupno nad $1{,}0\,\mathrm{\mu L/L}$, če se po vrnitvi toka takoj vzpostavi začetno stanje oddajanja in zračenja? Računaj, da se zorenje nepovratno sproži po $10\,\mathrm{h}$ nad to mejo. Oddajanje, trikratno povečanje in $10\,\mathrm{h}$ so modelski podatki: v resnici so odvisni od sorte, zrelosti in temperature. Meja okoli $1\,\mathrm{\mu L/L}$ je običajno priporočilo za skladiščenje jabolk.

**Podatki:** $V = 800\,\mathrm{m^3} = 8{,}0 \cdot 10^5\,\mathrm{L}$, $m = 2{,}0 \cdot 10^5\,\mathrm{kg}$, oddajanje $0{,}50\,\mathrm{\mu L\,kg^{-1}\,h^{-1}}$, izpad $8\,\mathrm{h}$, meja $1{,}0\,\mathrm{\mu L/L}$
**Iščemo:** tok $Q$, koncentracijo po izpadu, skupni čas nad mejo

:::formula
$V\,\dfrac{dc}{dt} = q - Q\,c$, $\quad c_s = \dfrac{q}{Q}$

$c(t) = c_s + (c_0 - c_s)\,e^{-Qt/V}$
:::

**Rešitev:**

1. Vsa jabolka oddajo:

   $$q = 0{,}50 \cdot 2{,}0 \cdot 10^5 = 1{,}0 \cdot 10^5\,\mathrm{\mu L/h}$$
2. (a) V ustaljenem stanju je $q = Q c_s$, zato:

   $$Q = \frac{1{,}0 \cdot 10^5}{0{,}50} = 2{,}0 \cdot 10^5\,\mathrm{L/h}$$

   To je $200\,\mathrm{m^3/h}$.
3. (b) Pri $Q = 0$ koncentracija raste enakomerno: $\dfrac{3 \cdot 1{,}0 \cdot 10^5}{8{,}0 \cdot 10^5} = 0{,}375\,\mathrm{\mu L/L}$ na uro.
4. Po osmih urah: $0{,}50 + 0{,}375 \cdot 8 = 3{,}5\,\mathrm{\mu L/L}$.
5. (c) Meja je dosežena po $\dfrac{1{,}0 - 0{,}50}{0{,}375} \approx 1{,}33\,\mathrm{h}$, zato so med izpadom nad njo $6{,}67\,\mathrm{h}$.
6. Po vrnitvi toka: $1{,}0 = 0{,}50 + 3{,}0\,e^{-t/4}$, ker je $\dfrac{V}{Q} = \dfrac{800}{200} = 4\,\mathrm{h}$. Sledi $t = 4\,\ln 6 \approx 7{,}17\,\mathrm{h}$.
7. Skupaj $6{,}67 + 7{,}17 \approx 13{,}8\,\mathrm{h}$.
8. Odgovor: jabolka so bila nad mejo okoli $14\,\mathrm{h}$, torej dlje od $10\,\mathrm{h}$ in več kot polovico tega časa že po vrnitvi elektrike. Medtem je stekla avtokataliza: etilen je v plodovih povečal nastajanje ACS in ACO, zato jabolka zdaj sama vzdržujejo signal. Zračenje odstrani plin iz komore, ne pa novih encimov iz celic.

### Primer 4: zdaj ti

Celica zapiralka ima v citosolu $300\,\mathrm{mmol/L}$ $\mathrm{K^+}$, zunaj ga je $10\,\mathrm{mmol/L}$ ($25\,^\circ\mathrm{C}$). Pred sušo je membranski potencial $-150\,\mathrm{mV}$, po delovanju ABA $-50\,\mathrm{mV}$. V katero smer teče $\mathrm{K^+}$ v obeh primerih in kaj naredi reža?

**Podatki:** $c_n = 300\,\mathrm{mmol/L}$, $c_z = 10\,\mathrm{mmol/L}$, $U_1 = -150\,\mathrm{mV}$, $U_2 = -50\,\mathrm{mV}$
**Iščemo:** ravnotežni potencial $E_K$, smer toka $\mathrm{K^+}$ in stanje reže

:::formula
$E_K = 59{,}2\,\mathrm{mV} \cdot \log\dfrac{c_z}{c_n}$; $\mathrm{K^+}$ teče v celico, če je $U < E_K$, in iz nje, če je $U > E_K$
:::

**Rešitev:**

1. Ravnotežni potencial:

   $$E_K = 59{,}2 \cdot \log\frac{10}{300} \approx -87{,}4\,\mathrm{mV}$$
2. Primerjaj $U_1$ in $U_2$ z $E_K$ ter sklepaj o turgorju.

:::premisli
Kam teče kalij pred delovanjem ABA in po njem?
---
Pred sušo je $-150 < -87{,}4$, zato $\mathrm{K^+}$ vstopa, voda mu sledi, reža je odprta. Po ABA je $-50 > -87{,}4$, zato $\mathrm{K^+}$ izteka, turgor pade in reža se zapre. ABA torej kalija ne črpa, ampak z depolarizacijo obrne smer pasivnega toka.
:::

## Pogoste napake

- **»Več avksina pomeni več rasti.«** Krivulja ima optimum. Količina, ki pospeši steblo, korenino zavre.
- **»Avksin se nabere na osvetljeni strani in jo pospeši.«** Rastlina bi se ukrivila stran od svetlobe. Avksina je več na senčni strani.
- **»Abscizinska kislina odmeče liste.«** Zavede ime. Abscizijo uravnavata etilen in padec avksina; ABA zapira reže in vzdržuje mirovanje.
- **»Etilen vklopi svoj receptor.«** Tako delujejo mnogi živalski receptorji. ETR1 je dejaven brez etilena, vezava ga izklopi.
- **»Giberelin razgradi škrob.«** Hormon ni encim. Giberelin sproži izdelavo α-amilaze, škrob razgradi ona.

## Povzetek

- **Avksin (IAA)** nastane iz triptofana; kisla rast, tropizmi, vršna prevlada, korenine.
- **Ionska past** in prenašalke PIN dajo polarni transport:

$$R = \frac{1 + 10^{\mathrm{pH}_n - \mathrm{p}K_a}}{1 + 10^{\mathrm{pH}_z - \mathrm{p}K_a}}$$

- **Citokinini** so derivati adenina; delitev, poganjki, zadržano staranje.
- **Giberelini** razgradijo represor DELLA; dolgi členki, kalitev, α-amilaza.
- **ABA** nastane iz karotenoidov; PYR/PYL zavre PP2C, SnRK2 sproži zaprtje rež; mirovanje semen.
- **Etilen** nastane po poti metionin, SAM, ACC; izklopi receptor ETR1; zorenje, odpadanje, avtokataliza.
- **Razmerja** odločajo: avksin proti citokininu za organ, GA proti ABA za kalitev.

## Za izpit

Znati moraš povedati:

- definicijo rastlinskega hormona in predhodnike petih skupin (triptofan, adenin, geranilgeranil-difosfat, karotenoidi, metionin);
- teorijo kisle rasti in izpeljavo ionske pasti z vsemi pogoji;
- signalne poti: TIR1 in Aux/IAA, AHK in ARR, GID1 in DELLA, PYR/PYL in PP2C, ETR1 in CTR1;
- zaporedje dogodkov pri zapiranju listne reže;
- korake sinteze etilena in razliko med klimakterijskimi in neklimakterijskimi plodovi;
- nasprotja in sodelovanje hormonov pri kalitvi, brstih, odpadanju in v tkivni kulturi.

### Naloga 1

V hladilnici ($V = 8{,}0 \cdot 10^5\,\mathrm{L}$) jabolka že zorijo, zato je oddajanje etilena odvisno od njegove koncentracije: $q = q_0 + s\,c$, kjer je $q_0 = 1{,}0 \cdot 10^5\,\mathrm{\mu L/h}$ in $s = 1{,}2 \cdot 10^5\,\mathrm{L/h}$ (modelska podatka). Zračimo s $Q = 3{,}2 \cdot 10^5\,\mathrm{L/h}$. (a) Izpelji pogoj, da se koncentracija ustali, in izračunaj ustaljeno vrednost. (b) Kolikšna je po $8\,\mathrm{h}$ brez zračenja pri nespremenjeni temperaturi? (c) Ogretim jabolkom se $q_0$ in $s$ potrojita. Ali stari tok zadošča? Kolikšen tok ohrani prejšnjo ustaljeno vrednost in kolikokrat več moči potrebuje isti ventilator, če je moč sorazmerna s $Q^3$?

**Rešitev:**

1. Bilanca, v kateri izpostavimo $c$:

   $$V\,\frac{dc}{dt} = q_0 + s\,c - Q\,c = q_0 - (Q - s)\,c$$
2. Če je $Q > s$, ima enačba rešitev, ki se približuje $c_s = \dfrac{q_0}{Q - s}$. Če je $Q \le s$, je desna stran pri $c \ge 0$ vedno pozitivna in koncentracija raste brez meje. Pogoj je torej $Q > s$.
3. (a) Ustaljena vrednost:

   $$c_s = \frac{1{,}0 \cdot 10^5}{3{,}2 \cdot 10^5 - 1{,}2 \cdot 10^5} = 0{,}50\,\mathrm{\mu L/L}$$
4. (b) Pri $Q = 0$ je rešitev $c(t) = \left(c_s + \dfrac{q_0}{s}\right)e^{st/V} - \dfrac{q_0}{s}$.
5. $\dfrac{q_0}{s} = \dfrac{1{,}0}{1{,}2} \approx 0{,}833\,\mathrm{\mu L/L}$ in $\dfrac{s\,t}{V} = \dfrac{1{,}2 \cdot 8}{8{,}0} = 1{,}2$.
6. Vstavimo:

   $$c = 1{,}333 \cdot e^{1{,}2} - 0{,}833 \approx 3{,}59\,\mathrm{\mu L/L}$$
7. (c) Novi $s$ je $3{,}6 \cdot 10^5\,\mathrm{L/h}$, več od $Q$. Stari tok ne zadošča: koncentracija bi rasla kljub delujočemu ventilatorju.
8. Potrebni tok je $Q = s + \dfrac{q_0}{c_s}$:

   $$Q = 3{,}6 \cdot 10^5 + \frac{3{,}0 \cdot 10^5}{0{,}50} = 9{,}6 \cdot 10^5\,\mathrm{L/h}$$
9. To je $\dfrac{9{,}6}{3{,}2} = 3$-krat več, moč pa $3^3 = 27$-krat večja.
10. Odgovor: (a) $Q > s$, $0{,}50\,\mathrm{\mu L/L}$; (b) približno $3{,}6\,\mathrm{\mu L/L}$; (c) ne; potrebnih je $960\,\mathrm{m^3/h}$ in $27$-krat večja moč. Ceneje je sadje ohladiti ali receptorje zasesti z zaviralcem 1-MCP.

### Naloga 2

Natančno opiši pot od giberelina do rasti stebla. Imaš tri pritlikave rastline: (1) brez encima za sintezo *ent*-kaurena, (2) brez receptorja GID1, (3) z beljakovino DELLA, ki je GID1 ne prime. Utemelji, katera po škropljenju z $\mathrm{GA_3}$ zraste, in napovej višino dvojnega mutanta, ki nima ne *ent*-kaurena ne beljakovin DELLA. Kako ločiš rastlini 2 in 3 s križanjem z divjim tipom?

**Rešitev:**

1. Giberelin se veže na GID1; kompleks GID1–GA prime DELLA; ubikvitin-ligaza SCF doda ubikvitin; proteasom DELLA razgradi; geni za podaljševanje se izražajo.
2. Rastlina 1: pot je cela, manjka le hormon. $\mathrm{GA_3}$ jo podaljša.
3. Rastlina 2: hormon nima receptorja, DELLA ostane. Ne odzove se.
4. Rastlina 3: receptor hormon veže, a zavore ne odstrani. Ne odzove se.
5. Dvojni mutant: hormona ni, a tudi zavore ni, zato je visok. DELLA deluje v poti za hormonom, zato prevlada učinek njene izgube (epistaza).
6. Križanje: izguba receptorja je recesivna, saj en delujoč alel GID1 zadošča, zato so potomci visoki. Odporna DELLA zavira tudi ob normalni, zato je mutacija (delno) dominantna in so potomci nižji.
7. Odgovor: zraste le rastlina 1; dvojni mutant je visok; potomci rastline 2 so visoki, rastline 3 pritlikavi ali srednje visoki. Mutacija vrste 3 je v nizkih pšenicah zelene revolucije: kratko steblo pod težkim klasom ne poleže.

## Drugače: Na sliki

:::risba graf
opis: Dve krivulji intenzivnosti dihanja ploda v desetih dneh po obiranju. Klimakterijski plod začne pri približno 20, okoli šestega dne doseže vrh 70 in nato upade. Neklimakterijski plod začne pri 25 in počasi pada do 15, brez vrha.
x: 0 .. 10 | 1 | dnevi po obiranju
y: 0 .. 80 | 10 | dihanje (relativno)
f: 20+50*exp(-(x-6)^2/2) | oranžna debelo
f: 25-x | modra črtkano
napis: 6; 75 | jabolko | sredina
napis: 2; 30 | grozdje | sredina
podnapis: Shematski potek dihanja: polna črta klimakterijski, črtkana neklimakterijski plod
:::

Na strmem delu polne črte etilen poganja lasten nastanek. Pred tem delom lahko zorenje še zadržiš s hlajenjem, zračenjem ali 1-MCP; ko se črta začne strmo dvigati, je odločitev padla. Grozdje takega praga nima, zato po obiranju ne postane slajše.

## Drugače: Bolj natančno

Zakaj avksin iz celice ne potrebuje neposredno ATP? Za anion sta pomembna koncentracija in napetost. Naj bo razlika pH kot v Primeru 2, membranski potencial $U = -120\,\mathrm{mV}$ (znotraj negativno). Če je HA na obeh straneh enako, je aniona znotraj $10^{1{,}5} \approx 31{,}6$-krat več. Za izstop enega mola $\mathrm{A^-}$ velja:

- koncentracijski del: $-RT\,\ln 31{,}6 \approx -8{,}6\,\mathrm{kJ/mol}$,
- električni del (naboj $-1$, izstop z negativne strani): $-96\,485 \cdot 0{,}120 \approx -11{,}6\,\mathrm{kJ/mol}$.

Skupaj okoli $-20\,\mathrm{kJ/mol}$: izstop skozi PIN je pasiven. Energijo je že prej vložila $\mathrm{H^+}$-ATPaza, ki vzdržuje pH in napetost. To je **kemiosmotski model** polarnega transporta. V resnici vstop pospešuje še prenašalka AUX1, ki z IAA⁻ prenaša protone, nekaj avksina pa črpajo ven prenašalke ABCB, ki ATP porabljajo neposredno.

## Drugače: Uporaba v stroki

- **Sadjarstvo in skladiščenje.** Zaviralec 1-MCP zasede receptorje za etilen in jabolkom podaljša skladiščenje. Obratno banane potujejo zelene, pred prodajo pa jih v zorilnicah izpostavijo etilenu, da dozorijo hkrati.
- **Poljedelstvo.** Klormekvat in trineksapak-etil zavirata sintezo giberelinov. Žito ima zato krajše in trdnejše steblo ter redkeje poleže.
- **Vrtnarstvo.** Prašek za ukoreninjenje potaknjencev vsebuje avksin, najpogosteje indol-3-masleno kislino (IBA), ki je obstojnejša od IAA.
- **Rastlinska biotehnologija.** Bakterija *Agrobacterium tumefaciens* v rastlinsko celico vnese gene za sintezo avksina in citokinina, zato nastane tumor. V laboratoriju te gene zamenjajo z želenimi, rastlino pa iz spremenjenih celic vzgojijo z izbiro razmerja hormonov v gojišču.
- **Molekularna biologija.** V kvasne ali živalske celice vnesejo TIR1, preučevano beljakovino pa označijo z delom Aux/IAA. Ko dodajo avksin, celica to beljakovino hitro razgradi in raziskovalec vidi, kaj brez nje odpove.

## Preveri se

? Graf kaže rast korenine in stebla (v odstotkih spremembe glede na rastlino brez dodanega avksina) pri različnih koncentracijah IAA. Kaj se zgodi pri $10^{-6}\,\mathrm{mol/L}$?
:::risba graf
opis: Vodoravna os je desetiški logaritem koncentracije avksina od −12 do −3, navpična sprememba rasti v odstotkih. Črtkana krivulja korenine ima vrh okoli 40 pri −10, pri −8,5 preseka ničlo in je pri −6 približno −67. Polna krivulja stebla je do −8 pri ničli, pri −6 približno 54 in ima vrh 80 pri −5.
x: 0 .. 9 | 1 | log c
y: -80 .. 100 | 20 | sprememba rasti (%)
oznake: ne
oznakax: 0 | −12
oznakax: 1 | −11
oznakax: 2 | −10
oznakax: 3 | −9
oznakax: 4 | −8
oznakax: 5 | −7
oznakax: 6 | −6
oznakax: 7 | −5
oznakax: 8 | −4
oznakax: 9 | −3
oznakay: -80 | −80
oznakay: -60 | −60
oznakay: -40 | −40
oznakay: -20 | −20
oznakay: 0 | 0
oznakay: 20 | 20
oznakay: 40 | 40
oznakay: 60 | 60
oznakay: 80 | 80
oznakay: 100 | 100
f: 40*exp(-(x-2)^2/1,5)-70/(1+exp(-2*(x-4,5))) | oranžna debelo črtkano
f: 80*exp(-(x-7)^2/2,5) | zelena debelo
napis: 2; 50 | korenina | sredina
napis: 7; 90 | steblo | sredina
:::
- Oba organa rasteta hitreje.
~ Črtkana krivulja korenine je pri $-6$ pod ničlo: rast je zavrta.
+ Steblo raste hitreje, korenina počasneje kot brez dodanega avksina.
- Oba organa sta zavrta.
~ Polna krivulja stebla je pri $-6$ nad ničlo.
- Korenina raste hitreje, steblo se ne odzove.
~ To velja okoli $10^{-10}\,\mathrm{mol/L}$, kjer je vrh korenine.
> Pri $\log c = -6$ je steblo pri približno $+54\,\%$, korenina pri $-67\,\%$. Zato se ležeča korenina ukrivi navzdol, steblo navzgor.

? Oceni, kolikokrat se IAA ($\mathrm{p}K_a = 4{,}75$) zaradi ionske pasti nabere v citosolu s pH $7{,}0$, če je pH stene $5{,}75$. Vpiši razmerje skupnih koncentracij.
= 16,3 | 1,6
~ 1,25 | To je razlika pH. Razmerje dobiš s potenco števila 10.
~ 0,06 | Obrnil si razmerje: v bolj bazičnem citosolu je avksina več.
~ 179 | To je samo števec; deliti moraš še z zunanjo stranjo.
> $R = \dfrac{1 + 10^{2{,}25}}{1 + 10^{1}} = \dfrac{178{,}8}{11} \approx 16{,}3$. Hitra ocena $10^{1{,}25} \approx 17{,}8$ je dovolj blizu.

? Zakaj se živa meja po striženju vršičkov zgosti?
- Rez poškoduje celice, etilen pa pospeši rast vseh brstov.
~ Etilen iz rane rasti stranskih brstov ne razloži; odločilna je odstranitev vira avksina.
+ Z vršičkom odstranimo vir avksina, ki je zaviral stranske brste, citokinini pa jih zdaj spodbudijo.
- Brez vršička se giberelin ne razgradi več in členki se podaljšajo.
~ Podaljšani členki bi dali redkejšo, ne gostejše rasti.
- Avksin iz vršička se po rezu izlije v brste in jih pospeši.
~ Vir smo odrezali, zato avksina v steblu pod rezom ni več, ampak manj.
> Vršna prevlada popusti, ko odpade tok avksina iz vršička.

? Iz kalusa so v posodi zrasle same korenine. Kakšno je bilo najverjetneje gojišče?
- Brez hormonov, saj korenine rastejo same od sebe.
~ Kalus brez hormonov praviloma preneha rasti ali se ne organizira.
- Z veliko citokinina in malo avksina.
~ To razmerje daje poganjke.
- Z enako mero obeh.
~ Uravnoteženo razmerje ohranja neorganiziran kalus.
+ Z veliko avksina in malo citokinina.
> Sklepamo nazaj po Skoogu in Millerju: korenine kažejo na visoko razmerje avksin : citokinin.

? Obrat za bioetanol dobi ječmen, ki so mu pri luščenju odstranili kalčke. Zrna namočijo, a škrob se ne razgradi. Kateri poseg je najbolj smiseln?
- Dodati abscizinsko kislino, da se začne kalitev.
~ ABA vzdržuje mirovanje in učinek giberelina zavira.
- Dodati avksin, ker razgrajuje škrob.
~ Hormon ni encim, avksin pa α-amilaze v alevronu ne sproži.
+ Dodati $\mathrm{GA_3}$, ki v živi alevronski plasti sproži nastanek α-amilaze.
- Dodati etilen, da zrna dozorijo.
~ Zrno ni klimakterijski plod; manjka signal kalčka, to je giberelin.
> Vir giberelina je kalček. Če ga nadomestimo z dodanim $\mathrm{GA_3}$, alevron izdela amilaze, dokler so njegove celice žive.

:::simboli
R | razmerje skupnih koncentracij avksina (znotraj proti zunaj) | R = \frac{1 + 10^{\mathrm{pH}_n - \mathrm{p}K_a}}{1 + 10^{\mathrm{pH}_z - \mathrm{p}K_a}} | – | v zvezi $RT$ je $R$ splošna plinska konstanta
\mathrm{pH}_n | pH v citosolu (znotraj) | | –
\mathrm{pH}_z | pH v celični steni (zunaj) | | –
\mathrm{p}K_a | negativni logaritem konstante kisline | \mathrm{p}K_a = -\log K_a | – | za IAA 4,75
x | delež nevtralne oblike avksina zunaj | x = \frac{1}{1 + 10^{\mathrm{pH}_z - \mathrm{p}K_a}} | –
\gamma | masna koncentracija hormona | | mg/L
M | molska masa hormona | | g/mol
c | koncentracija (hormona ali etilena) | | \mu L/L | v Primeru 1 v mmol/L
c_s | ustaljena koncentracija etilena | c_s = \frac{q}{Q} | \mu L/L
c_0 | začetna koncentracija etilena | | \mu L/L
c_n | koncentracija kalija v celici | | mmol/L
c_z | koncentracija kalija zunaj celice | | mmol/L
q | oddajanje etilena vseh plodov | | \mu L/h
q_0 | oddajanje etilena brez avtokatalize | | \mu L/h
s | koeficient avtokatalize | | L/h
Q | tok svežega zraka | | L/h
V | prostornina zraka v komori | | L
t | čas | | h
E_K | ravnotežni potencial kalija | E_K = 59{,}2\,\mathrm{mV} \cdot \log\frac{c_z}{c_n} | mV
U | membranski potencial | | mV | znotraj glede na zunaj
:::

<<RACUN
molska: C12H11N5 | 225.3
molska: C12H10O2 | 186.2
vrednost: 4.44/0.537 | 8.3
vrednost: 1/(1+10^(5.5-4.75)) | 0.151
vrednost: (1+10^(7-4.75))/(1+10^(5.5-4.75)) | 27.0
vrednost: (1+10^(7-4.75))/(1+10^(5.75-4.75)) | 16.3
enako: 0.5+0.375*8 | 3.5
vrednost: 4*ln(6) | 7.17
vrednost: 59.2*ln(10/300)/ln(10) | -87.4
enako: 100000/(320000-120000) | 0.5
vrednost: (0.5+1/1.2)*e^1.2-1/1.2 | 3.59
enako: 360000+300000/0.5 | 960000
vrednost: -8.314*298.15*ln(31.6)/1000 | -8.56
vrednost: -96485*0.12/1000 | -11.6
kemija: C4H7NO2 + O2 + C6H8O6 -> C2H4 + CO2 + HCN + C6H6O6 + 2 H2O
>>
