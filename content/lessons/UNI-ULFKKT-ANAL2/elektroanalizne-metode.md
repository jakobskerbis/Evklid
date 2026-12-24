---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Sanitarna inženirka potopi elektrodo v vrtino s podtalnico in z voltmetra prebere, ali nitrat z okoliških njiv presega mejo za pitno vodo. Biokemik meri napetost na membrani mirujoče mišične celice in dobi skoraj $-90\,\mathrm{mV}$, čeprav celica nima nobene baterije.

Na prvi pogled ju ne druži nič. V resnici oba opazujeta isto: **membrano, ki prepušča skoraj samo eno vrsto ionov**, z različnima koncentracijama teh ionov na obeh straneh. Celica ima znotraj približno $140\,\mathrm{mmol/L}$ kalija, zunaj $5\,\mathrm{mmol/L}$. Inženirka ima znotraj elektrode znano raztopino nitrata, zunaj podtalnico. Napetost v obeh primerih opiše ista enačba.

Pri spektrometriji je koncentracijo izdala svetloba, tu jo izda napetost. **Elektroanalizne metode** iz napetosti, toka ali naboja določijo, koliko snovi je v raztopini. Najpogostejša med njimi je potenciometrija; vanjo spada vsak pH-meter.

## Razlaga

**1. En primer do konca: nitrat v podtalnici.** Nitratno elektrodo in referenčno elektrodo potopimo po vrsti v tri standarde in zapišemo koncentracijo $\mathrm{NO_3^-}$ in napetost pri $25\,^\circ\mathrm{C}$:

| $c$ [mol/L] | $\log c$ | $E$ [mV] |
|---|---|---|
| $1{,}0 \cdot 10^{-4}$ | $-4$ | $256{,}8$ |
| $1{,}0 \cdot 10^{-3}$ | $-3$ | $197{,}6$ |
| $1{,}0 \cdot 10^{-2}$ | $-2$ | $138{,}4$ |

Koncentracija se vsakič *pomnoži* z $10$, napetost pa se vsakič *zmanjša za enako*, za $59{,}2\,\mathrm{mV}$. Napetost je torej linearna funkcija logaritma koncentracije:

$$E = 20{,}0\,\mathrm{mV} - 59{,}2\,\mathrm{mV} \cdot \log c$$

Podtalnica pokaže $210{,}0\,\mathrm{mV}$. Od tod je

$$\log c = \frac{20{,}0 - 210{,}0}{59{,}2} = -3{,}209$$

in $c = 6{,}17 \cdot 10^{-4}\,\mathrm{mol/L}$. Z molsko maso $62{,}00\,\mathrm{g/mol}$ je to $38{,}3\,\mathrm{mg/L}$, pod mejo $50\,\mathrm{mg/L}$. Nalogo smo rešili, ne da bi vedeli, od kod $59{,}2\,\mathrm{mV}$. To je naslednje vprašanje.

:::premisli
Kalijeva elektroda se odziva na kation $\mathrm{K^+}$. Napovej: ali njena napetost ob desetkratnem povečanju koncentracije naraste ali pade in približno za koliko?
---
Naraste za približno $59\,\mathrm{mV}$. Velikost koraka je pri enkrat nabitih ionih enaka, predznak pa je obraten, ker nosi kation nasproten naboj kot nitrat.
:::

**2. Kaj sploh merimo.** Napetosti ene same elektrode se ne da izmeriti, vedno merimo razliko med dvema.

**Definicija.** **Potenciometrija** je določanje aktivnosti ionov iz napetosti galvanskega člena, izmerjene pri zanemarljivem toku. **Indikatorska elektroda** je tista, katere potencial je odvisen od aktivnosti merjenega iona. **Referenčna elektroda** ima med meritvijo stalen, znan potencial, neodvisen od sestave vzorca.

$$E_\text{člen} = E_\text{ind} - E_\text{ref} + E_\text{j}$$

:::risba skica
opis: Merilni člen. V čaši z vzorcem stojita dve elektrodi: levo referenčna, desno indikatorska. Povezani sta z voltmetrom nad čašo, skozi katerega teče zanemarljiv tok.
območje: 0; 0 .. 16; 12
enota: 19
pravokotnik: 1; 0,5 .. 15; 6 | modra | ozadje
črta: 1; 7 -> 1; 0,5 -> 15; 0,5 -> 15; 7 | siva | debelo
pravokotnik: 3,6; 2 .. 4,8; 8 | siva
pravokotnik: 11,2; 2 .. 12,4; 8 | oranžna
črta: 4,2; 8 -> 4,2; 10,5 -> 6,8; 10,5 | siva
črta: 11,8; 8 -> 11,8; 10,5 -> 9,2; 10,5 | siva
krog: 8; 10,5 | 1,2 | siva
napis: 8; 10,5 | V | sredina
napis: 8; 8,6 | tok ≈ 0 | sredina
napis: 4,2; 1,3 | referenčna | sredina
napis: 11,8; 1,3 | indikatorska | sredina
napis: 8; 4 | vzorec | sredina
:::

$E_\text{j}$ je **difuzijski potencial** na stiku dveh raztopin (solni mostiček). Navadno meri nekaj milivoltov in ga ne poznamo natančno; to je glavni razlog, da elektrode umerjamo s standardi. Tok mora biti zanemarljiv (voltmeter z velikim uporom), ker bi sicer reakcija na elektrodah spremenila koncentracije, na notranjem uporu člena pa bi nastal padec napetosti.

Običajni referenčni elektrodi sta srebrova/srebrokloridna ($\mathrm{Ag/AgCl}$ v nasičenem $\mathrm{KCl}$, $0{,}197\,\mathrm{V}$ proti standardni vodikovi elektrodi) in nasičena kalomelova ($0{,}241\,\mathrm{V}$).

**3. Nernstova enačba.** **Izrek.** Za polreakcijo $\mathrm{Ox} + n\,\mathrm{e^-} \rightleftharpoons \mathrm{Red}$, ki je v ravnotežju pri temperaturi $T$, velja

$$E = E^\circ - \frac{RT}{nF} \ln \frac{a_\text{red}}{a_\text{ox}}$$

**Izpeljava.** Prosta entalpija reakcije je $\Delta G = \Delta G^\circ + RT \ln Q$, kjer je $Q = a_\text{red}/a_\text{ox}$. Največje električno delo je $\Delta G = -nFE$, pri standardnih pogojih $\Delta G^\circ = -nFE^\circ$. Vstavimo in delimo z $-nF$. $\square$

Aktivnosti nastopajo s stehiometrijskimi eksponenti, čista trdna snov ima $a = 1$. Pri $25\,^\circ\mathrm{C}$ prehod na desetiški logaritem da faktor $RT\ln 10/F = 0{,}05916\,\mathrm{V}$. To je naših $59{,}2\,\mathrm{mV}$. Faktor je sorazmeren s temperaturo: pri $37\,^\circ\mathrm{C}$ znaša $61{,}5\,\mathrm{mV}$.

**4. Kovinske elektrode.**

- *Prve vrste:* kovina v raztopini svojih ionov, npr. $\mathrm{Cu/Cu^{2+}}$: $E = E^\circ + \frac{0{,}05916}{2}\log a(\mathrm{Cu^{2+}})$.
- *Druge vrste:* kovina, prevlečena s svojo slabo topno soljo. $\mathrm{Ag/AgCl}$ se odziva na $\mathrm{Cl^-}$: $E = E^\circ - 0{,}05916\log a(\mathrm{Cl^-})$. V nasičenem $\mathrm{KCl}$ je $a(\mathrm{Cl^-})$ stalna, zato je potencial stalen.
- *Inertna (Pt):* samo prevaja elektrone in kaže razmerje oblik, npr. $\mathrm{Fe^{3+}/Fe^{2+}}$.

**5. Ionoselektivne elektrode (ISE).** Tu ni prenosa elektronov. Membrana loči vzorec od notranje raztopine in prepušča (ali veže) predvsem en ion z nabojem $z$. **Izpeljava.** Elektrokemijski potencial iona sešteje vpliv aktivnosti ($RT\ln a$) in vpliv električnega potenciala $\varphi$ na naboj ($zF\varphi$). Ion prehaja, dokler se ta vsota na obeh straneh ne izenači:

$$RT\ln a_\text{zun} + zF\varphi_\text{zun} = RT\ln a_\text{not} + zF\varphi_\text{not}$$

Od tod je membranski potencial

$$\varphi_\text{not} - \varphi_\text{zun} = \frac{RT}{zF}\ln\frac{a_\text{zun}}{a_\text{not}}$$

V elektrodi je $a_\text{not}$ stalna, zato jo skupaj z referenčnimi potenciali spravimo v konstanto $K$. $\square$ Pri $25\,^\circ\mathrm{C}$:

$$E = K + \frac{0{,}05916\,\mathrm{V}}{z}\log a$$

Naboj $z$ vključuje predznak: za $\mathrm{NO_3^-}$ in $\mathrm{F^-}$ je $z = -1$ in napetost z aktivnostjo pada, za $\mathrm{Ca^{2+}}$ je korak na dekado le $+29{,}6\,\mathrm{mV}$. Za mišično celico pri $37\,^\circ\mathrm{C}$ ista formula da $61{,}5\,\mathrm{mV}\cdot\log(5/140) = -89\,\mathrm{mV}$: vprašanje iz uvoda je rešeno.

Preizkusi na skici: izberi ion, povečaj aktivnost v vzorcu $10$-krat in primerjaj korak napetosti pri vseh treh ionih. Začetna točka je nitrat v podtalnici iz 1. točke.

:::skica membrana-elektrode/napetost
opis: Interaktivna skica. Membrana loči vzorec od notranje raztopine z aktivnostjo 0,001. Začetek je nitrat z aktivnostjo 0,000617, napetost membrane +12,4 mV. Študent izbere nitrat, kalij ali kalcij in spreminja aktivnost v vzorcu; ob desetkratnem povečanju se napetost spremeni za −59,2 mV, +59,2 mV oziroma +29,6 mV.
:::

| ion | membrana |
|---|---|
| $\mathrm{H^+}$ | tanko steklo |
| $\mathrm{F^-}$ | kristal $\mathrm{LaF_3}$ |
| $\mathrm{K^+}$ | PVC z nosilcem valinomicinom |
| $\mathrm{Ca^{2+}}$ | PVC z nosilcem |
| $\mathrm{NO_3^-}$ | PVC z izmenjevalcem |

S fluoridno elektrodo pregledujejo pitno vodo in zobne paste, s kalijevo kri, z nitratno vodo, tla in zelenjavo.

**Steklena elektroda** je ISE za $\mathrm{H^+}$. Ker je $\text{pH} = -\log a(\mathrm{H^+})$, je $E = K - 0{,}05916\,\mathrm{V}\cdot\text{pH}$. Umerimo jo z vsaj dvema pufroma, ki oklepata pH vzorca.

**6. Selektivnost ni popolna.** Motilni ion $j$ prispeva po **Nikolski-Eisenmanovi enačbi**

$$E = K + S\log\left(a_i + K_{ij}\,a_j^{z_i/z_j}\right)$$

$S$ je naklon (teoretično $0{,}05916\,\mathrm{V}/z_i$), $K_{ij}$ pa **selektivnostni koeficient**: čim manjši je, tem manj ion $j$ moti. $K_{ij} = 10^{-3}$ pri enakih nabojih pomeni, da je elektroda za $i$ tisočkrat bolj občutljiva kot za $j$.

**7. Aktivnost ali koncentracija?** Elektroda čuti aktivnost $a = \gamma c$ (računamo s številsko vrednostjo glede na $1\,\mathrm{mol/L}$). Aktivnostni koeficient $\gamma$ je odvisen od ionske moči. Če imajo standardi in vzorec enako ionsko moč, je $\gamma$ povsod enak in se skrije v konstanto; takrat smemo v enačbo pisati $c$. Zato pri fluoridu vsem raztopinam dodamo **TISAB**: elektrolit za stalno ionsko moč, pufer s pH okoli $5$ do $5{,}5$ in kompleksant, ki sprosti $\mathrm{F^-}$ iz kompleksov z $\mathrm{Al^{3+}}$ in $\mathrm{Fe^{3+}}$.

:::premisli
Zakaj pri fluoridu pH ne sme biti ne prenizek ne previsok?
---
V kislem nastaja $\mathrm{HF}$, ki ga elektroda ne zazna, zato je rezultat prenizek. V bazičnem je preveč $\mathrm{OH^-}$, ki je po velikosti in naboju podoben fluoridu in moti na membrani $\mathrm{LaF_3}$: rezultat je previsok.
:::

Včasih s standardi ne moremo posnemati vsega, kar je v vzorcu poleg merjenega iona (**matrice**). Tedaj uporabimo **standardni dodatek**: izmerimo napetost vzorca, vanj dodamo znano majhno množino standarda in izmerimo znova. Matrica je obakrat skoraj enaka, zato sta enaka tudi $K$ in $\gamma$ in pri odštevanju odpadeta (Primer 3).

**8. Kje je potenciometrija med drugimi metodami.**

- **Potenciometrija** meri napetost pri $I \approx 0$ (pH, ISE, titracije).
- **Kulometrija** meri naboj $Q$. Množina snovi je $Q/(nF)$, kjer je $n$ število izmenjanih elektronov (sledovi vode po Karlu Fischerju).
- **Voltametrija** meri tok v odvisnosti od napetosti (kovine v sledovih).
- **Konduktometrija** meri prevodnost raztopine (čistost vode).

**Potenciometrična titracija** uporabi elektrodo le za iskanje skoka napetosti. Točna vrednost $K$ tam ni pomembna, zato je natančnejša od neposredne meritve.

## Rešeni primeri

### Primer 1 (lažji): baker v odtoku iz vinograda

Bakreno žico potopimo v vodo, ki odteka iz vinograda po škropljenju z bakrovim pripravkom. Aktivnost $\mathrm{Cu^{2+}}$ je $2{,}5 \cdot 10^{-4}$. Kolikšno napetost pokaže voltmeter proti elektrodi $\mathrm{Ag/AgCl}$ pri $25\,^\circ\mathrm{C}$? Difuzijski potencial zanemari.

**Podatki:** $E^\circ(\mathrm{Cu^{2+}/Cu}) = 0{,}340\,\mathrm{V}$, $a = 2{,}5 \cdot 10^{-4}$, $n = 2$, $E_\text{ref} = 0{,}197\,\mathrm{V}$
**Iščemo:** $E_\text{člen}$

:::formula
$E_\text{ind} = E^\circ + \dfrac{0{,}05916\,\mathrm{V}}{n}\log a$, nato $E_\text{člen} = E_\text{ind} - E_\text{ref}$
:::

**Rešitev:**

1. Baker je trdna snov z $a = 1$, zato v logaritmu ostane samo aktivnost ionov: $\log(2{,}5 \cdot 10^{-4}) = -3{,}602$.
2. Naklon za dvakrat nabit ion je $0{,}05916/2 = 0{,}02958$, v voltih na dekado. Potencial žice, v voltih:
   $$E_\text{ind} = 0{,}340 + 0{,}02958 \cdot (-3{,}602) = 0{,}2335$$
3. Voltmeter kaže razliko do referenčne elektrode, v voltih:
   $$E_\text{člen} = 0{,}2335 - 0{,}197 = 0{,}0365$$
4. Odgovor: voltmeter pokaže približno $36{,}5\,\mathrm{mV}$.

### Primer 2: pH morske vode

Oceani vpijajo $\mathrm{CO_2}$ in se počasi zakisajo, zato pH morja spremljajo z umerjeno stekleno elektrodo. V pufru s pH $7{,}00$ pokaže $-2{,}1\,\mathrm{mV}$, v pufru s pH $10{,}01$ pa $-176{,}7\,\mathrm{mV}$. V vzorcu odčitamo $-66{,}5\,\mathrm{mV}$. Določi naklon elektrode, ga primerjaj s teoretičnim in izračunaj pH.

**Podatki:** $(7{,}00;\,-2{,}1\,\mathrm{mV})$; $(10{,}01;\,-176{,}7\,\mathrm{mV})$; $E_x = -66{,}5\,\mathrm{mV}$; $25\,^\circ\mathrm{C}$
**Iščemo:** naklon $S$ in $\text{pH}_x$

:::formula
$S = \dfrac{E_2 - E_1}{\text{pH}_2 - \text{pH}_1}$, $\text{pH}_x = \text{pH}_1 + \dfrac{E_x - E_1}{S}$
:::

**Rešitev:**

1. Naklon premice skozi točki obeh pufrov, v milivoltih na enoto pH:
   $$S = \dfrac{-176{,}7 - (-2{,}1)}{10{,}01 - 7{,}00} = -58{,}01$$
2. Primerjava s teoretičnim naklonom: $58{,}01/59{,}16 = 0{,}981$. Elektroda ima $98\,\%$ teoretičnega odziva; če bi ta padel pod približno $95\,\%$, bi jo očistili ali zamenjali.
3. Od prvega pufra se premaknemo po premici:
   $$\text{pH}_x = 7{,}00 + \dfrac{-66{,}5 + 2{,}1}{-58{,}01} = 7{,}00 + 1{,}11 = 8{,}11$$
4. Odgovor: pH vzorca je $8{,}11$. Leži med pufroma, zato premice nismo podaljševali čez umerjeno območje.

### Primer 3 (izpitna raven): fluorid s standardnim dodatkom

$50{,}0\,\mathrm{mL}$ izvirske vode zmešamo s $50{,}0\,\mathrm{mL}$ TISAB. Fluoridna elektroda pokaže $112{,}4\,\mathrm{mV}$. Dodamo $1{,}00\,\mathrm{mL}$ standarda $\mathrm{NaF}$ s koncentracijo $1{,}00 \cdot 10^{-2}\,\mathrm{mol/L}$; napetost pade na $76{,}7\,\mathrm{mV}$. Naklon elektrode je $-58{,}5\,\mathrm{mV}$ na dekado. (a) Kolikšna je masna koncentracija fluorida v vodi ($M = 19{,}00\,\mathrm{g/mol}$)? Meja za pitno vodo je $1{,}5\,\mathrm{mg/L}$. (b) Do katerega pH v merjeni raztopini $\mathrm{OH^-}$ povzroči največ $1\,\%$ napake, če je $K_{\mathrm{F,OH}} = 0{,}10$?

**Podatki:** $V = 100{,}0\,\mathrm{mL}$, $V_\text{s} = 1{,}00\,\mathrm{mL}$, $c_\text{s} = 1{,}00 \cdot 10^{-2}\,\mathrm{mol/L}$, $E_1 = 112{,}4\,\mathrm{mV}$, $E_2 = 76{,}7\,\mathrm{mV}$, $S = -58{,}5\,\mathrm{mV}$, $K_{\mathrm{F,OH}} = 0{,}10$
**Iščemo:** masno koncentracijo fluorida v vodi; največji pH

:::formula
$E_1 = K + S\log c_x$

$E_2 = K + S\log\dfrac{c_x V + c_\text{s}V_\text{s}}{V + V_\text{s}}$

Napaka zaradi $\mathrm{OH^-}$: $K_{\mathrm{F,OH}}\,c(\mathrm{OH^-}) \le 0{,}01\,c_x$
:::

**Rešitev:**

1. Enačbi odštejemo, da neznani $K$ odpade, in dobimo razmerje koncentracij po dodatku in pred njim:
   $$q = 10^{(E_2-E_1)/S}$$
   $$q = 10^{-35{,}7/(-58{,}5)} = 10^{0{,}61026} = 4{,}076$$
2. Množina po dodatku je $c_x V + c_\text{s}V_\text{s} = q\,c_x\,(V + V_\text{s})$. Izrazimo neznanko:
   $$c_x = \dfrac{c_\text{s}V_\text{s}}{q\,(V + V_\text{s}) - V}$$
3. Prostornini v mililitrih se krajšata, rezultat je v $\mathrm{mol/L}$:
   $$c_x = \dfrac{1{,}00 \cdot 10^{-2} \cdot 1{,}00}{4{,}076 \cdot 101{,}0 - 100{,}0} = 3{,}21 \cdot 10^{-5}$$
4. TISAB je vodo razredčil na polovico, zato je v vodi dvakrat več, v $\mathrm{mol/L}$:
   $$2 \cdot 3{,}21 \cdot 10^{-5} = 6{,}42 \cdot 10^{-5}$$
   Množimo z $M$ in s $1000$, da dobimo $\mathrm{mg/L}$:
   $$6{,}42 \cdot 10^{-5} \cdot 19{,}00 \cdot 1000 = 1{,}22$$
5. (b) Iz pogoja za napako dobimo zgornjo mejo, v $\mathrm{mol/L}$:
   $$c(\mathrm{OH^-}) \le \dfrac{0{,}01 \cdot 3{,}21 \cdot 10^{-5}}{0{,}10} = 3{,}21 \cdot 10^{-6}$$
   Zato je $\text{pOH} \ge 5{,}49$ in $\text{pH} \le 8{,}51$.
6. Odgovor: voda vsebuje $1{,}22\,\mathrm{mg/L}$ fluorida, kar je pod mejo. $\mathrm{OH^-}$ ne moti do pH $8{,}5$; TISAB drži pH precej niže.

### Primer 4 – zdaj ti: kalij v serumu

Kalijeva elektroda pri $37\,^\circ\mathrm{C}$ v serumu pokaže za $2{,}9\,\mathrm{mV}$ več kot v standardu s $4{,}00\,\mathrm{mmol/L}$ $\mathrm{K^+}$ in enako ionsko močjo. Naklon je $61{,}5\,\mathrm{mV}$ na dekado. Kolikšna je koncentracija kalija?

**Podatki:** $E_x - E_\text{st} = 2{,}9\,\mathrm{mV}$, $c_\text{st} = 4{,}00\,\mathrm{mmol/L}$, $S = 61{,}5\,\mathrm{mV}$
**Iščemo:** $c_x$

:::formula
$E_x - E_\text{st} = S\log\dfrac{c_x}{c_\text{st}}$
:::

**Rešitev:**

1. Ker merimo razliko do standarda, konstanta $K$ odpade.
2. Izrazimo logaritem:
   $$\log\dfrac{c_x}{c_\text{st}} = \dfrac{2{,}9}{61{,}5} = 0{,}0472$$
3. Dokončaj: izračunaj razmerje in $c_x$.

:::premisli
Kolikšna je koncentracija kalija?
---
Razmerje je $10^{0{,}0472} = 1{,}115$, zato je $c_x = 4{,}00 \cdot 1{,}115 = 4{,}46$, v $\mathrm{mmol/L}$. Vrednost je v običajnem območju (približno $3{,}5$ do $5{,}1\,\mathrm{mmol/L}$). Že $3\,\mathrm{mV}$ pomeni razliko $12\,\%$.
:::

## Pogoste napake

- **»Dvakrat večja koncentracija da dvakrat večjo napetost.«** To velja za absorbanco. Tu je linearna zveza z *logaritmom*: podvojitev pri $z = 1$ prinese le $59{,}2 \cdot \log 2 = 17{,}8\,\mathrm{mV}$.
- **Pozabljen naboj iona.** Kdor za $\mathrm{Ca^{2+}}$ vzame naklon $59\,\mathrm{mV}$, iz spremembe $59{,}2\,\mathrm{mV}$ sklepa na $10$-kratno povečanje aktivnosti, v resnici je $100$-kratno. Naklon deli z $z$, pri anionih upoštevaj minus.
- **»Elektroda meri koncentracijo.«** Meri aktivnost prostega iona. Kompleksiranega ali protoniranega ne vidi. Izenači ionsko moč in dodaj kompleksant.
- **Referenčna elektroda s predznakom plus.** Napetost člena je $E_\text{ind} - E_\text{ref}$. Pri pretvorbi na vodikovo lestvico zato $E_\text{ref}$ *prišteješ* izmerjeni vrednosti.
- **»Selektivna pomeni, da drugih ionov ne zazna.«** Če je motilnega iona veliko, moti tudi majhen $K_{ij}$. Odločilen je produkt $K_{ij}\,a_j^{z_i/z_j}$ v primerjavi z $a_i$.

## Povzetek

- **Potenciometrija** meri napetost med indikatorsko in referenčno elektrodo pri zanemarljivem toku.
- **Napetost člena:** $E_\text{člen} = E_\text{ind} - E_\text{ref} + E_\text{j}$.
- **Nernstova enačba** za polreakcijo:

$$E = E^\circ - \frac{RT}{nF}\ln\frac{a_\text{red}}{a_\text{ox}}$$

- **Ionoselektivna elektroda** pri $25\,^\circ\mathrm{C}$:

$$E = K + \frac{0{,}05916\,\mathrm{V}}{z}\log a$$

- **Naklon na dekado:** $+59{,}2\,\mathrm{mV}$ za $z = +1$; $-59{,}2\,\mathrm{mV}$ za $z = -1$; $+29{,}6\,\mathrm{mV}$ za $z = +2$.
- **Steklena elektroda** je ISE za $\mathrm{H^+}$; umerimo jo z dvema pufroma.
- **Motnje** opiše selektivnostni koeficient $K_{ij}$; prispevek je $K_{ij}\,a_j^{z_i/z_j}$.
- **Elektroda čuti aktivnost;** s TISAB izenačimo ionsko moč in pH ter sprostimo $\mathrm{F^-}$ iz kompleksov.
- **Standardni dodatek** izloči neznani $K$ in vpliv matrice.

## Za izpit

Znati moraš povedati:

- definicije potenciometrije, indikatorske in referenčne elektrode ter zakaj merimo pri $I \approx 0$;
- Nernstovo enačbo z izpeljavo iz $\Delta G$ in pomenom vseh količin;
- razliko med elektrodami prve in druge vrste, inertno elektrodo in ISE;
- izpeljavo membranskega potenciala iz enakosti elektrokemijskih potencialov;
- Nikolski-Eisenmanovo enačbo in pomen $K_{ij}$;
- vlogo TISAB ter prednost standardnega dodatka.

### Naloga 1

Nitratna elektroda pokaže v standardih $1{,}00 \cdot 10^{-4}$ in $1{,}00 \cdot 10^{-2}\,\mathrm{mol/L}$ (brez klorida, enaka ionska moč) $254{,}0\,\mathrm{mV}$ in $138{,}0\,\mathrm{mV}$. V obalni vrtini, kamor vdira morska voda, odčitamo $200{,}4\,\mathrm{mV}$. Voda vsebuje $2{,}0 \cdot 10^{-2}\,\mathrm{mol/L}$ klorida, $K_{\mathrm{NO_3,Cl}} = 5{,}0 \cdot 10^{-3}$. (a) Določi naklon in konstanto. (b) Izračunaj navidezno in popravljeno masno koncentracijo nitrata ($M = 62{,}00\,\mathrm{g/mol}$). (c) Ali ob negotovosti napetosti $\pm 1{,}0\,\mathrm{mV}$ zanesljivo trdiš, da meja $50\,\mathrm{mg/L}$ ni presežena?

**Rešitev:**

1. (a) Med standardoma sta dve dekadi, zato je naklon v milivoltih na dekado
   $$S = \dfrac{138{,}0 - 254{,}0}{2} = -58{,}0$$
2. Konstanto dobimo iz prvega standarda, kjer je $\log c = -4$, v milivoltih:
   $$K = 254{,}0 - (-58{,}0) \cdot (-4) = 22{,}0$$
3. (b) Navidezna koncentracija je celoten izraz v logaritmu:
   $$\log c' = \dfrac{200{,}4 - 22{,}0}{-58{,}0} = -3{,}0759$$
   Zato je $c' = 8{,}40 \cdot 10^{-4}\,\mathrm{mol/L}$, to je $52{,}1\,\mathrm{mg/L}$.
4. Oba iona imata $z = -1$, zato klorid prispeva, v $\mathrm{mol/L}$:
   $$5{,}0 \cdot 10^{-3} \cdot 2{,}0 \cdot 10^{-2} = 1{,}0 \cdot 10^{-4}$$
5. Ta prispevek odštejemo, v $\mathrm{mol/L}$:
   $$c = 8{,}40 \cdot 10^{-4} - 1{,}0 \cdot 10^{-4} = 7{,}40 \cdot 10^{-4}$$
   To je $45{,}9\,\mathrm{mg/L}$.
6. (c) Napaka $1{,}0\,\mathrm{mV}$ pomnoži $c'$ s faktorjem $10^{1/58{,}0} = 1{,}0405$. Najneugodneje je $c'$ enak $1{,}0405 \cdot 52{,}1 = 54{,}2$, v $\mathrm{mg/L}$; po odštetju kloridnega prispevka ($6{,}2\,\mathrm{mg/L}$) ostane $48{,}0\,\mathrm{mg/L}$.
7. Odgovor: navidezno je nitrata $52{,}1\,\mathrm{mg/L}$, v resnici $45{,}9\,\mathrm{mg/L}$. Glede na navedeno negotovost napetosti meja ni presežena, rezerva pa je majhna. Upoštevati bi morali še negotovost $K_{ij}$, zato bi rezultat potrdili z ionsko kromatografijo.

### Naloga 2

Izpelji, kako je potencial elektrode $\mathrm{Ag/AgCl}$ odvisen od aktivnosti klorida, in iz $E^\circ(\mathrm{Ag^+/Ag}) = 0{,}7996\,\mathrm{V}$ ter $E^\circ(\mathrm{AgCl/Ag}) = 0{,}2223\,\mathrm{V}$ izračunaj topnostni produkt $\mathrm{AgCl}$ pri $25\,^\circ\mathrm{C}$. Utemelji, zakaj je ta elektroda primerna kot referenčna.

**Rešitev:**

1. Srebro je v ravnotežju s sledovi $\mathrm{Ag^+}$. Pišimo $s = 0{,}05916\,\mathrm{V}$ in $E^\circ_\mathrm{Ag} = E^\circ(\mathrm{Ag^+/Ag})$:
   $$E = E^\circ_\mathrm{Ag} + s\log a(\mathrm{Ag^+})$$
2. Raztopina je nasičena z $\mathrm{AgCl}$, zato je $a(\mathrm{Ag^+}) = K_\text{sp}/a(\mathrm{Cl^-})$.
3. Vstavimo:
   $$E = E^\circ_\mathrm{Ag} + s\log K_\text{sp} - s\log a(\mathrm{Cl^-})$$
   Prva dva člena sta skupaj $E^\circ(\mathrm{AgCl/Ag})$, ker pri $a(\mathrm{Cl^-}) = 1$ zadnji člen odpade.
4. Iz enakosti $E^\circ(\mathrm{AgCl/Ag}) = E^\circ_\mathrm{Ag} + s\log K_\text{sp}$ izrazimo topnostni produkt:
   $$\log K_\text{sp} = \dfrac{0{,}2223 - 0{,}7996}{0{,}05916} = -9{,}758$$
   Torej je $K_\text{sp} = 1{,}7 \cdot 10^{-10}$.
5. Kot referenčna je primerna, ker v nasičenem $\mathrm{KCl}$ s trdnim $\mathrm{KCl}$ in $\mathrm{AgCl}$ aktivnost klorida ostane stalna tudi ob majhnem toku ali izhlapevanju: presežek trdne soli jo popravi. Reakcija je poleg tega hitra in povratna.

### Naloga 3

Izpelji zvezo med napako napetosti $\Delta E$ in relativno napako koncentracije pri neposredni potenciometriji. Utemelji, ali je metoda primerna za določitev z napako $0{,}1\,\%$.

**Rešitev:**

1. Odvajamo zvezo $E = K + \frac{RT}{zF}\ln c$ po koncentraciji:
   $$\dfrac{\mathrm{d}E}{\mathrm{d}c} = \dfrac{RT}{zF}\cdot\dfrac{1}{c}$$
2. Za majhne napake odvod nadomestimo s kvocientom:
   $$\dfrac{\Delta c}{c} = \dfrac{zF}{RT}\,\Delta E$$
   Relativna napaka ni odvisna od koncentracije.
3. Pri $25\,^\circ\mathrm{C}$ in $\Delta E = 1\,\mathrm{mV}$ je relativna napaka za enkrat nabit ion
   $$\dfrac{\ln 10}{59{,}16} = 0{,}0389$$
   To je $3{,}9\,\%$ za enkrat in $7{,}8\,\%$ za dvakrat nabit ion.
4. Za $0{,}1\,\%$ bi pri $|z| = 1$ potrebovali $\Delta E \approx 0{,}1/3{,}89 = 0{,}026\,\mathrm{mV}$. Že nihanje difuzijskega potenciala je precej večje.
5. Odgovor: neposredna metoda za to ni primerna; uporabimo potenciometrično titracijo, kjer je pomembna prostornina ob skoku napetosti, ne njena točna vrednost.

## Drugače: Z analogijo

Predstavljaj si dvorano in hodnik, med njima pa vrtljiva vrata, skozi katera smejo le ljudje v modrih majicah. V dvorani jih je veliko, na hodniku malo, zato jih na začetku več odide, kot jih pride. Vsak odnese s seboj »naboj«, zato se med prostoroma kopiči privlak, ki jih vleče nazaj. Ko privlak ravno uravnoteži gnečo, sta tokova v obe smeri enaka.

Privlak je napetost, gneča je aktivnost. Za desetkrat večje razmerje gneče je potreben vedno enak dodaten privlak, ne desetkrat večji. Če vsak nosi dvojni naboj, za isto ravnotežje zadošča polovična napetost: to je delitev z $z$. Vrata včasih spustijo skozi tudi koga v vijolični majici; kako pogosto, pove selektivnostni koeficient.

Analogija odpove pri številu prehodov: v resnici membrano prestopi tako malo ionov, da se koncentraciji merljivo ne spremenita.

## Drugače: Uporaba v stroki

- **Klinični laboratorij.** Analizator krvi ima v pretočni celici ISE za $\mathrm{Na^+}$, $\mathrm{K^+}$, $\mathrm{Ca^{2+}}$ in $\mathrm{Cl^-}$ ter stekleno elektrodo za pH. Kalcijeva zazna samo prosti $\mathrm{Ca^{2+}}$, ne tistega na albuminu. To je prednost, ker fiziološko deluje prav prosti ion.
- **Farmacija.** Vsebnost učinkovine, ki je šibka baza ali kislina, določijo s potenciometrično titracijo. Barvni indikator bi v obarvani ali nevodni raztopini odpovedal. Vodo v prašku izmerijo po Karlu Fischerju.
- **Živilstvo.** V siru in mesninah določijo sol s titracijo klorida z $\mathrm{AgNO_3}$ in srebrovo elektrodo, pri fermentaciji jogurta pa pH spremljajo neprekinjeno.
- **Nadzor vode in okolja.** Fluorid in amonij merijo z ISE na terenu, brez drage opreme. Kadar je vrednost blizu mejne, rezultat potrdijo v laboratoriju z ionsko kromatografijo (Naloga 1).
- **Kemijska industrija.** Elektroda pH je del krmiljenja nevtralizacije odpadne vode. Ker se zveza $E(\text{pH})$ s časom premika, jo v obratu redno umerjajo s pufri.

## Drugače: Bolj natančno

**Kaj se dogaja v steklu.** Skozi stekleno membrano $\mathrm{H^+}$ ne potuje. Zunanja in notranja površina stekla sta hidratirani plasti, v katerih se $\mathrm{H^+}$ izmenjuje z $\mathrm{Na^+}$. Potencial nastane na vsaki meji posebej, tok skozi suho steklo pa prenašajo ioni $\mathrm{Na^+}$. Zato mora biti steklena elektroda shranjena mokra.

**Meje linearnosti.** Pri zelo bazičnih raztopinah z veliko $\mathrm{Na^+}$ je v Nikolski-Eisenmanovi enačbi drugi člen primerljiv z aktivnostjo $\mathrm{H^+}$: elektroda pokaže prenizek pH (**alkalna napaka**). Pri zelo majhnih koncentracijah merjenega iona graf $E(\log a)$ preide v vodoravnico; presečišče obeh premic določa **mejo zaznave**.

**Aktivnostni koeficient.** V razredčenih raztopinah ga pri $25\,^\circ\mathrm{C}$ oceni Debye-Hücklov zakon $\log\gamma = -0{,}509\,z^2\sqrt{I_\text{m}}$, kjer je $I_\text{m}$ ionska moč v $\mathrm{mol/L}$. Pri $I_\text{m} = 0{,}010\,\mathrm{mol/L}$ je za enkrat nabit ion $\gamma \approx 0{,}89$, za dvakrat nabitega $\approx 0{,}63$. Razlika pojasni, zakaj ionske moči ne smemo prezreti.

## Preveri se

? Pri terenski meritvi nitrata elektroda $\mathrm{Ag/AgCl}$ v nasičenem $\mathrm{KCl}$ v vseh vzorcih ohrani isti potencial, čeprav se sestava vode spreminja. Kakšno vlogo ima?
- Indikatorska elektroda, ker je v stiku z vzorcem.
~ Z vzorcem sta v stiku obe. Indikatorska je tista, katere potencial se z aktivnostjo merjenega iona spreminja.
+ Referenčna elektroda: daje stalno izhodišče, glede na katero merimo indikatorsko.
- Ionoselektivna elektroda za klorid iz vzorca.
~ Klorid, ki določa njen potencial, je v notranji nasičeni raztopini in ne v vzorcu.
> Referenčna elektroda ima stalen potencial, ker je aktivnost $\mathrm{Cl^-}$ v nasičenem $\mathrm{KCl}$ stalna.

? Nitratno elektrodo potopimo v štiri raztopine $\mathrm{NaNO_3}$ z enako ionsko močjo. Razvrsti jih od najnižje do najvišje napetosti.
1. $c = 0{,}020\,\mathrm{mol/L}$
2. $c = 0{,}0050\,\mathrm{mol/L}$
3. raztopina $0{,}020\,\mathrm{mol/L}$, razredčena $20$-krat
4. raztopina $0{,}0050\,\mathrm{mol/L}$, razredčena $50$-krat
> Koncentracije so $0{,}020$; $0{,}0050$; $0{,}0010$ in $0{,}00010\,\mathrm{mol/L}$. Pri anionu napetost z naraščajočo koncentracijo pada, zato ima najbolj koncentrirana raztopina najnižjo napetost.

? Fluorid v vodi z veliko $\mathrm{Al^{3+}}$ izmeriš brez dodatka TISAB. Kaj se zgodi z rezultatom?
- Ostane pravilen, ker $\mathrm{Al^{3+}}$ skozi membrano $\mathrm{LaF_3}$ ne prehaja.
~ Aluminij ne moti na membrani, ampak v raztopini: fluorid veže v komplekse.
- Bo previsok, ker $\mathrm{Al^{3+}}$ poveča ionsko moč.
~ Elektroda zazna le prosti $\mathrm{F^-}$. Tega je zaradi kompleksov manj; večja ionska moč aktivnost navadno še zniža.
+ Bo prenizek, ker elektroda ne zazna fluorida, vezanega v komplekse z aluminijem.
> Kompleksant v TISAB veže $\mathrm{Al^{3+}}$ in sprosti $\mathrm{F^-}$, elektrolit pa izenači ionsko moč.

? Kalcijeva elektroda ima umeritveno premico na sliki. V vodi iz kraškega izvira pokaže $125\,\mathrm{mV}$. Koliko $\mathrm{mmol/L}$ kalcija vsebuje voda? Vpiši na eno decimalko.
:::risba graf
opis: Umeritvena premica kalcijeve elektrode. Vodoravno je logaritem koncentracije v mol/L od −5 do −1, navpično napetost v mV. Premica narašča; pri napetosti 125 mV ima točko z vodoravno koordinato −2,5.
x: -5 .. -1 | 0,5 | log c
y: 40 .. 180 | 20 | E
f: 28*x + 195 | modra
črta: -5; 125 -> -2,5; 125 -> -2,5; 40 | siva | črtkano
točka: -2,5; 125 | 125 mV | nad levo
podnapis: Napetost E je v mV, koncentracija c v mol/L.
:::
= 3,2 mmol/L | 0,1
~ 2,5 | To je velikost logaritma, ne koncentracija. Izračunaj $10^{-2{,}5}$.
~ 0,0032 | To je koncentracija v $\mathrm{mol/L}$. Pomnoži s $1000$.
> Z grafa je $\log c = -2{,}5$, torej $c = 10^{-2{,}5}\,\mathrm{mol/L} = 3{,}2 \cdot 10^{-3}\,\mathrm{mol/L} = 3{,}2\,\mathrm{mmol/L}$.

? Napetost idealne kalcijeve elektrode pri $25\,^\circ\mathrm{C}$ naraste za $59{,}2\,\mathrm{mV}$. Kolikokrat se je povečala aktivnost $\mathrm{Ca^{2+}}$?
= 100 | 1
~ 10 | To bi veljalo za enkrat nabit ion. Pri $z = 2$ je korak na dekado le $29{,}6\,\mathrm{mV}$.
~ 2 | To je število dekad, torej logaritem razmerja. Razmerje je $10^2$.
> Naklon je $29{,}6\,\mathrm{mV}$ na dekado, $59{,}2/29{,}6 = 2$ dekadi, torej $10^2 = 100$-krat.

:::simboli
E | napetost člena oziroma potencial elektrode | E = K + S\log a | V | E°: standardni potencial (a = 1)
E_\text{člen} | napetost merilnega člena | E_\text{člen} = E_\text{ind} - E_\text{ref} + E_\text{j} | V
E_\text{ind} | potencial indikatorske elektrode | | V
E_\text{ref} | potencial referenčne elektrode | | V | stalen med meritvijo
E_\text{j} | difuzijski potencial na stiku raztopin | | V | navadno nekaj mV
R | splošna plinska konstanta | | J\,mol^{-1}\,K^{-1} | 8,314
T | absolutna temperatura | | K
F | Faradayeva konstanta | | C/mol | 96 485
n | število izmenjanih elektronov | | –
z | naboj iona s predznakom | | –
z_i, z_j | naboj merjenega oziroma motilnega iona | | –
a | aktivnost iona | a = \gamma c | – | glede na 1 mol/L
a_\text{red}, a_\text{ox} | aktivnost reducirane oziroma oksidirane oblike | | –
a_\text{zun}, a_\text{not} | aktivnost iona zunaj oziroma znotraj membrane | | –
a_i, a_j | aktivnost merjenega oziroma motilnega iona | | –
\varphi_\text{zun}, \varphi_\text{not} | električni potencial zunaj oziroma znotraj membrane | | V
K | konstanta elektrode, določena z umeritvijo | | V
S | naklon elektrode na dekado | S = \frac{RT\ln 10}{zF} | V
q | razmerje koncentracij po dodatku standarda in pred njim | q = 10^{(E_2 - E_1)/S} | –
s | faktor pred desetiškim logaritmom pri 25 °C (Naloga 2) | | V | 0,05916 V
K_{ij} | selektivnostni koeficient za motilni ion j | | – | manjši pomeni manj motenj
K_{\mathrm{F,OH}} | selektivnostni koeficient fluoridne elektrode za $\mathrm{OH^-}$ | | –
c | množinska koncentracija merjenega iona | | mol/L
c_x | koncentracija v merjeni raztopini pred dodatkom | c_x = \frac{c_\text{s}V_\text{s}}{q(V + V_\text{s}) - V} | mol/L
c_\text{s} | koncentracija dodanega standarda | | mol/L
c_\text{st} | koncentracija v standardu | | mol/L
V | prostornina merjene raztopine pred dodatkom | | mL
V_\text{s} | prostornina dodanega standarda | | mL
E_1, E_2 | prva in druga izmerjena napetost | | mV
E_x | napetost v vzorcu | | mV
E_\text{st} | napetost v standardu | | mV
\text{pH}_1, \text{pH}_2 | pH prvega oziroma drugega pufra | | –
\text{pH}_x | pH vzorca | | –
:::

<<RACUN
vrednost: 8.314*298.15*ln(10)/96485*1000 | 59.16
vrednost: 8.314*310.15*ln(10)/96485*1000 | 61.5
vrednost: 10^((20.0-210.0)/59.2)*62.00*1000 | 38.3
vrednost: -61.5*ln(5/140)/ln(10) | 89.0
vrednost: 0.340+0.02958*ln(2.5*10^-4)/ln(10)-0.197 | 0.0365
vrednost: (-176.7+2.1)/(10.01-7.00) | -58.01
vrednost: 7.00+(-66.5+2.1)/(-58.01) | 8.11
vrednost: 10^(35.7/58.5) | 4.076
vrednost: 2*0.0100/(4.076*101-100)*19.00*1000 | 1.22
vrednost: 14+ln(0.01*3.21*10^-5/0.10)/ln(10) | 8.51
vrednost: 4.00*10^(2.9/61.5) | 4.46
vrednost: 10^((22.0-200.4)/58.0)*62000 | 52.1
vrednost: (10^((22.0-200.4)/58.0)-1.0*10^-4)*62000 | 45.9
vrednost: (1.0405*10^((22.0-200.4)/58.0)-1.0*10^-4)*62000 | 48.0
vrednost: (0.2223-0.7996)/0.05916 | -9.758
vrednost: 10^(-9.758)*10^10 | 1.7
vrednost: ln(10)/59.16 | 0.0389
vrednost: 10^(-0.509*0.1) | 0.89
vrednost: 10^(-0.509*4*0.1) | 0.63
vrednost: 10^(-2.5)*1000 | 3.2
vrednost: 10^(59.2/29.6) | 100
>>
