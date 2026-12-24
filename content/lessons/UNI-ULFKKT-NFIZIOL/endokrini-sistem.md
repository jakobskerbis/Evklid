---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Bolnico zebe, utrujena je in se redi, čeprav je malo. V izvidu piše: hormon **TSH**, ki spodbuja ščitnico, $45\,\mathrm{mU/L}$. Običajno je med $0{,}4$ in $4{,}0\,\mathrm{mU/L}$.

Ugibaj, preden bereš naprej: ali njena ščitnica dela preveč ali premalo? Spodbude ima vsaj desetkrat preveč, zato se zdi, da mora delati na vso moč. Zdravnica pa ji predpiše tablete s ščitničnim hormonom, ker ga ima **premalo**.

Izvida ne razumeš iz enega števila, ampak iz zanke, v kateri žleze merijo druga drugo. To zanko bomo sestavili po kosih. Ista logika potem razloži inzulin, kalcij pri kravi po telitvi in nevarnost nenadne prekinitve zdravljenja s kortikosteroidi.

## Razlaga

### 1. Hormon in tarčna celica

**Definicija.** **Hormon** je signalna molekula, ki jo celice izločijo v kri in ki v majhni koncentraciji spremeni delovanje oddaljenih celic z ustreznim receptorjem. Celica s takim receptorjem je **tarčna celica**.

**Endokrina žleza** (žleza z notranjim izločanjem) nima izvodila in izloča v medceličnino, od koder gre hormon v kri. **Eksokrina** žleza, npr. slinavka, izloča po izvodilu na površino. Trebušna slinavka je oboje. **Parakrini** signal deluje le na sosednje celice, **nevrohormon** pa v kri izloči nevron.

*Kontrola: kri raznese hormon povsod. Zakaj se ne odzovejo vse celice?* Ker nimajo vse receptorja zanj.

### 2. Kemijska zgradba napove obnašanje

| | Vodotopni | Lipofilni |
|---|---|---|
| Primeri | peptidi (inzulin), adrenalin | steroidi (kortizol), T₃ in T₄ |
| Receptor | na membrani | v celici |
| Učinek | hiter: spremeni obstoječe beljakovine | počasen: spremeni prepis genov |
| V krvi | večinoma prosti | večinoma vezani na beljakovine |
| Zaloga | v mešičkih | steroidi je nimajo |

Vodotopni hormon membrane ne preide, zato signal v celico prenesejo sekundarni sporočevalci (npr. cAMP, $\mathrm{Ca^{2+}}$) ali encimska aktivnost receptorja. Lipofilni hormon se veže na znotrajcelični receptor, ki deluje kot transkripcijski dejavnik. Tabela je pravilo z izjemami: inzulin na primer vpliva tudi na prepis, steroidi imajo tudi nekaj hitrih učinkov.

Ščitnična hormona izhajata iz aminokisline tirozina, vendar se obnašata kot lipofilna; v celico ju spravijo prenašalke. Aktiven je predvsem **T₃**. **T₄** je v krvi predvsem zaloga, iz katere tkiva z odcepom enega joda naredijo T₃.

*Kontrola: kaj deluje hitreje, adrenalin ali kortizol?* Adrenalin, ker ne čaka na nove beljakovine.

### 3. Koliko hormona je v krvi

Žleza izloča hormon s stalno hitrostjo $S$ v porazdelitveni prostornini $V$. Odstranjevanje (jetra, ledvice) naj bo prvega reda s konstanto $k$. Potem velja

$$\frac{dc}{dt} = \frac{S}{V} - k\,c$$

V **stacionarnem stanju** se koncentracija ne spreminja, zato je odvod nič in

$$c_{ss} = \frac{S}{k\,V}$$

Konstanto dobimo iz razpolovnega časa: $k = \ln 2 / t_{1/2}$. Če je na začetku $c = 0$, je rešitev enačbe

$$c = c_{ss}\,(1 - 2^{-t/t_{1/2}})$$

Koncentracija je torej odvisna od izločanja **in** od odstranjevanja. Inzulin z razpolovnim časom okoli $5$ minut se hitro prilagaja, T₄ z okoli $7$ dnevi pa skoraj ne niha.

*Kontrola: jetra začnejo hormon odstranjevati pol počasneje, $S$ in $V$ ostaneta enaka. Kaj se zgodi s $c_{ss}$?* Podvoji se.

### 4. Hipotalamus in hipofiza

**Hipotalamus** je del možganov, ki poveže živčevje s hormoni. Pod njim visi **hipofiza** z dvema različnima režnjema.

**Nevrohipofiza** (zadnji reženj) je podaljšek živčevja. Hormona nastaneta v hipotalamusu, potujeta po aksonih in se iz zadnjega režnja le sprostita:

- **ADH** (vazopresin) poveča vračanje vode v zbiralcih ledvic;
- **oksitocin** krči maternico in iztisne mleko iz mešičkov mlečne žleze.

**Adenohipofiza** (sprednji reženj) svoje hormone izdeluje sama. Ukaze dobi s sproščevalnimi in zaviralnimi hormoni hipotalamusa po kratkem **portalnem krvnem obtoku**, zato zadoščajo majhne količine.

| Hipotalamus | Adenohipofiza | Tarča |
|---|---|---|
| TRH + | TSH | ščitnica |
| CRH + | ACTH | skorja nadledvične žleze |
| GnRH + | LH, FSH | spolne žleze |
| GHRH +, somatostatin − | rastni hormon | jetra, kost, mišica |
| dopamin − | prolaktin | mlečna žleza |

*Kontrola: poškodba prekine pecelj med hipotalamusom in hipofizo. Kateri hormon iz tabele se poveča?* Prolaktin, ker ga hipotalamus pretežno zavira.

### 5. Povratna zanka

Os hipotalamus–hipofiza–ščitnica je tristopenjska. Končni hormon zavira obe zgornji stopnji.

:::risba skica
opis: Trije okvirji drug pod drugim: hipotalamus, adenohipofiza in ščitnica. Puščica navzdol od hipotalamusa do adenohipofize ima oznako TRH plus, od adenohipofize do ščitnice TSH plus. Iz ščitnice gre črta T₃ in T₄ na desno in navzgor ter se s puščicama vrne k adenohipofizi in hipotalamusu, obakrat z oznako minus.
območje: 0; 0 .. 20; 16
pravokotnik: 2; 13 .. 12; 15,4 | modra
napis: 7; 14,2 | hipotalamus | sredina
pravokotnik: 2; 7,5 .. 12; 9,9 | modra
napis: 7; 8,7 | adenohipofiza | sredina
pravokotnik: 2; 2 .. 12; 4,4 | zelena
napis: 7; 3,2 | ščitnica | sredina
puščica: 7; 13 -> 7; 9,9
napis: 4,6; 11,4 | TRH + | sredina
puščica: 7; 7,5 -> 7; 4,4
napis: 4,6; 5,9 | TSH + | sredina
črta: 12; 3,2 -> 17; 3,2 -> 17; 14,2 | rdeča črtkano
puščica: 17; 14,2 -> 12; 14,2 | rdeča
puščica: 17; 8,7 -> 12; 8,7 | rdeča
napis: 14,5; 15 | − | sredina
napis: 14,5; 9,5 | − | sredina
napis: 15; 2 | T_3, T_4 | sredina
podnapis: Plus pomeni spodbuja, minus zavira
:::

**Definicija.** Pri **negativni povratni zanki** odziv zmanjša odmik, ki ga je sprožil. Pri **pozitivni** ga poveča: oksitocin krči maternico, pritisk ploda na maternični vrat pa sproži še več oksitocina, dokler porod zanke ne prekine.

Zdaj je izvid iz uvoda razumljiv. Ščitnica odpoveduje, T₄ pade, zavora na hipofizi popusti in TSH naraste. Visok TSH je **odgovor** na pomanjkanje, ne dokaz pretiranega dela.

Kaj pa, če oslabi hipofiza? V aplikaciji najprej zmanjšaj zmogljivost ščitnice, jo vrni na $100\,\%$ in nato zmanjšaj še zmogljivost hipofize. Pred vsakim premikom napovej, kam se bo premaknil bolnik na grafu.

:::skica os-scitnice/okvara
opis: Interaktivna skica. Graf TSH proti T₄ s črto ščitnice in črto hipofize; sekata se pri 16 pmol/L in 2 mU/L, kar je zdrav človek. Učenec z drsnikoma spreminja zmogljivost obeh žlez. Ščitnica pri desetini zmogljivosti da T₄ 9,0 in TSH 11,2, hipofiza pri desetini pa T₄ 9,0 in TSH le 1,1.
:::

V obeh primerih T₄ pade. TSH pove, kje je okvara: pri oslabeli ščitnici je visok, pri oslabeli hipofizi ne. Zapomni si smeri, ne števil, ker je odziv hipofize v skici poenostavljen.

Kako dobro zanka popravlja? Naj motnja brez uravnavanja premakne količino za $D$. **Ojačenje zanke** $G$ je razmerje med popravkom in odmikom, ki kljub popravku ostane.

**Izrek.** Če je popravek sorazmeren s preostalim odmikom $e$ (popravek $-G\,e$, $G > 0$ stalen) in je sistem v novem stacionarnem stanju, je

$$e = \frac{D}{1 + G}$$

**Izpeljava.** Preostali odmik je vsota motnje in popravka: $e = D - G\,e$. Zato je $e\,(1 + G) = D$ in delimo z $1 + G > 0$. $\blacksquare$

Takšna zanka odmik zmanjša, a ga pri končnem $G$ ne izniči: brez odmika ne bi bilo popravka.

:::premisli
Bolnik več mesecev jemlje velik odmerek prednizolona, ki deluje kot kortizol. Nadledvični žlezi sta bili zdravi. Zakaj je nevarno, če tablete naenkrat opusti?
---
Zdravilo zavira CRH in ACTH. Skorja nadledvične žleze se brez ACTH skrči (atrofira). Po nenadni prekinitvi ni ne zdravila ne dovolj lastnega kortizola, os pa si opomore šele v tednih ali mesecih. Odmerek se zato znižuje postopoma, po navodilih zdravnika.
:::

### 6. Ščitnica, nadledvična žleza in rastni hormon

**Ščitnica** iz krvi črpa jodid in ga veže na tirozine beljakovine tiroglobulin; iz nje se nato odcepita T₄ in T₃. Hormona povečata bazalno presnovo, nastajanje toplote in občutljivost srca za adrenalin, nujna pa sta tudi za razvoj možganov. Če joda manjka, T₄ pade, TSH naraste in žleza pod njegovim vplivom zraste: nastane **golša**.

**Nadledvična žleza** sta dejansko dve žlezi v eni. **Skorja** izdeluje steroide iz holesterola:

- **aldosteron**: v ledvicah zadržuje $\mathrm{Na^+}$ in pospeši izločanje $\mathrm{K^+}$; poganjata ga predvsem angiotenzin II (nastaja ob nizkem krvnem tlaku) in visok $\mathrm{K^+}$, ACTH le malo;
- **kortizol**: poganja ga ACTH; poveča glukoneogenezo in razgradnjo mišičnih beljakovin, zavira vnetje; zjutraj je visok, ponoči nizek;
- šibki **androgeni**.

**Sredica** na ukaz simpatika izloča adrenalin in manj noradrenalina: srce bije hitreje, iz glikogena se sprošča glukoza.

**Rastni hormon** deluje neposredno (razgradnja maščob, manjša poraba glukoze v tkivih) in prek **IGF-1**, ki nastaja predvsem v jetrih in pospeši rast kosti. IGF-1 hipofizo zavira. Presežek pred zaprtjem rastnih ploščic povzroči gigantizem, po njem akromegalijo: kosti se debelijo, ne daljšajo.

*Kontrola: katera skupina hormonov skorje ob odpovedi hipofize najmanj trpi?* Aldosteron, ker ga vodita angiotenzin II in kalij.

### 7. Inzulin in glukoza

Otočki trebušne slinavke merijo glukozo sami, brez hipofize. V celici **β** poteka veriga:

1. glukoza vstopi in se razgradi, ATP naraste;
2. ATP zapre kanale $\mathrm{K_{ATP}}$, zato kalij ne izteka in se membrana depolarizira;
3. odprejo se napetostni kanali za $\mathrm{Ca^{2+}}$;
4. kalcij sproži eksocitozo mešičkov z inzulinom.

Inzulin nastane iz proinzulina, ki se razreže na inzulin in **C-peptid**. V kri se zato sprostita v enakih množinah.

Inzulinski receptor je encim (tirozin-kinaza), ki fosfat pripne na tirozine beljakovin. V mišici in maščevju njegov signal premakne prenašalke **GLUT4** iz mešičkov v membrano. V jetrih spodbudi sintezo glikogena in zavre glukoneogenezo; jetra glukozo privzemajo prek GLUT2, ki inzulina ne potrebuje.

| Proces | Inzulin | Glukagon |
|---|---|---|
| izloča ga | celica β | celica α |
| glikogen v jetrih | nastaja | se razgrajuje |
| glukoneogeneza | manj | več |
| maščobe | se nalagajo | razgradnja v jetrih, ketoni |
| glukoza v krvi | pade | naraste |

Na strani glukagona so ob nizki glukozi še adrenalin, kortizol in rastni hormon. Znižuje jo v bistvu le inzulin, zato njegove izgube nič ne nadomesti.

**Sladkorna bolezen tipa 1**: imunski sistem uniči celice β, inzulina skoraj ni. **Tip 2**: tkiva so nanj slabše odzivna (**inzulinska rezistenca**), celice β pa odpora ne zmorejo več izravnati; inzulin je sprva lahko celo povišan.

:::premisli
Sulfonilsečnine so zdravila, ki zaprejo kanale $\mathrm{K_{ATP}}$ v celici β. Napovej, ali znižajo glukozo pri tipu 1 in pri tipu 2.
---
Pri tipu 2 da: zaprt kanal sproži depolarizacijo in izločanje tudi brez dodatnega ATP. Pri tipu 1 celic β skoraj ni, zato zdravilo nima na kaj delovati. Nevarnost pri tipu 2 je hipoglikemija, ker je izločanje manj odvisno od glukoze.
:::

### 8. Kalcij

Kalcij v krvni plazmi je pri človeku med približno $2{,}2$ in $2{,}6\,\mathrm{mmol/L}$. Uravnavajo ga trije hormoni:

- **PTH** iz obščitnic se izloči ob nizkem $\mathrm{Ca^{2+}}$. Sprosti kalcij iz kosti, v ledvicah poveča njegovo vračanje, pospeši izločanje fosfata in aktivira vitamin D.
- **Kalcitriol** (aktivni vitamin D) poveča absorpcijo kalcija in fosfata v črevesu.
- **Kalcitonin** iz celic C ščitnice zavira razgradnjo kosti; pri odraslem človeku je njegov pomen majhen.

*Kontrola: zakaj je koristno, da PTH hkrati izloča fosfat?* Fosfat veže kalcij; če bi se kopičil, bi prosti $\mathrm{Ca^{2+}}$ spet padel.

## Rešeni primeri

### Primer 1: trije izvidi

Referenčni območji sta TSH $0{,}4$–$4{,}0\,\mathrm{mU/L}$ in prosti T₄ $10$–$22\,\mathrm{pmol/L}$. Kje je okvara pri vsakem bolniku?

**Podatki:** A: TSH $45$, T₄ $6$; B: TSH $0{,}01$, T₄ $48$; C: TSH $0{,}3$, T₄ $6$ (enote kot zgoraj)
**Iščemo:** mesto okvare

:::formula
Zdrava hipofiza se odzove nasprotno od T₄: nizek T₄ da visok TSH, visok T₄ nizek TSH.
:::

**Rešitev:**

1. A: T₄ je nizek, TSH visok. Hipofiza se odziva pravilno, ščitnica ne: **primarna hipotiroza** (premalo ščitničnih hormonov zaradi same ščitnice).
2. B: T₄ je visok, TSH skoraj nič. Hipofiza zavira pravilno, ščitnica pa izloča mimo njenega nadzora: primarna hipertiroza.
3. C: T₄ je nizek, TSH pa ni visok, čeprav bi moral biti. Okvara je nad ščitnico, v hipofizi ali hipotalamusu: **centralna** hipotiroza.
4. Odgovor: pri A in B je okvarjena ščitnica, pri C hipofiza ali hipotalamus.

### Primer 2: kdaj ponoviti preiskavo

Bolnik brez ščitnice začne jemati T₄. Dnevno se ga absorbira $80\,\mathrm{\mu g}$. Kolikšna bo stacionarna koncentracija skupnega T₄ in kolikšen delež je dosežen po $6$ tednih?

**Podatki:** $80\,\mathrm{\mu g}$ na dan, $M = 777\,\mathrm{g/mol}$, $t_{1/2} = 7$ dni, $V = 10\,\mathrm{L}$, začetna koncentracija $0$
**Iščemo:** $c_{ss}$ in delež po $42$ dneh

:::formula
$c_{ss} = \dfrac{S}{k\,V}$, $\quad k = \dfrac{\ln 2}{t_{1/2}}$, $\quad \dfrac{c}{c_{ss}} = 1 - 2^{-t/t_{1/2}}$
:::

**Rešitev:**

1. Na dan pride v kri $103\,\mathrm{nmol}$ hormona:

$$S = \frac{80\,\mathrm{\mu g}}{777\,\mathrm{g/mol}} \approx 0{,}103\,\mathrm{\mu mol}$$

2. Konstanta: $k = 0{,}693/7 \approx 0{,}0990$ na dan.
3. Dnevne odmerke obravnavamo kot enakomeren dotok, ker je razpolovni čas veliko daljši od enega dne:

$$c_{ss} = \frac{103}{0{,}0990 \cdot 10} \approx 104\,\mathrm{nmol/L}$$

4. $42$ dni je $6$ razpolovnih časov, zato je delež $1 - 2^{-6} \approx 0{,}984$.
5. Odgovor: okoli $104\,\mathrm{nmol/L}$; po $6$ tednih je doseženih $98\,\%$. Prej bi izmerili premalo.

### Primer 3: od kod inzulin?

Nezavestnega moškega ($70\,\mathrm{kg}$) pripeljejo z glukozo $1{,}9\,\mathrm{mmol/L}$. Inzulin je $600\,\mathrm{pmol/L}$, C-peptid $60\,\mathrm{pmol/L}$. (a) Kolikšno razmerje C-peptid : inzulin pričakuješ, če inzulin izloča trebušna slinavka? (b) Od kod je inzulin? (c) Najmanj koliko gramov glukoze dvigne koncentracijo na $5{,}9\,\mathrm{mmol/L}$?

**Podatki:** $t_{1/2}$ inzulina $5\,\mathrm{min}$, C-peptida $30\,\mathrm{min}$; enaka $S$ in približno enaka $V$; glukoza se porazdeli v $0{,}20\,\mathrm{L/kg}$, $M = 180\,\mathrm{g/mol}$
**Iščemo:** razmerje, vir inzulina, masa glukoze

:::formula
$c_{ss} = \dfrac{S\,t_{1/2}}{V \ln 2}$, $\quad m = \Delta c \cdot V \cdot M$
:::

**Rešitev:**

1. Pri enakih $S$ in $V$ se vse razen razpolovnih časov okrajša, zato je razmerje $30/5 = 6$.
2. Jetra odstranijo velik del inzulina, še preden pride v splošni obtok, C-peptida pa skoraj ne. Pravo razmerje je zato kvečjemu še večje.
3. Izmerjeno razmerje je $60/600 = 0{,}10$, torej vsaj $60$-krat premajhno.
4. Nizka glukoza bi morala izločanje zavreti. Nizek C-peptid kaže, da celice β res mirujejo: inzulin je bil vbrizgan.
5. Prostornina: $V = 0{,}20 \cdot 70 = 14\,\mathrm{L}$; potrebna množina: $4{,}0 \cdot 14 = 56\,\mathrm{mmol}$.
6. Masa: $m = 0{,}056 \cdot 180 \approx 10\,\mathrm{g}$.
7. Odgovor: (a) vsaj $6$; (b) inzulin je od zunaj; (c) najmanj $10\,\mathrm{g}$. V resnici je treba več, ker inzulin glukozo medtem še potiska v celice.

### Primer 4 – zdaj ti: krava po telitvi

Krava ($600\,\mathrm{kg}$) ima $0{,}050\,\mathrm{L}$ plazme na kilogram, v njej $2{,}5\,\mathrm{mmol/L}$ kalcija ($M = 40{,}1\,\mathrm{g/mol}$). Prvi dan da $10\,\mathrm{L}$ kolostruma z $2{,}1\,\mathrm{g}$ kalcija na liter. Kolikokrat mora ta dan obnoviti ves kalcij plazme?

**Podatki:** $m = 600\,\mathrm{kg}$; $0{,}050\,\mathrm{L/kg}$; $2{,}5\,\mathrm{mmol/L}$; $M = 40{,}1\,\mathrm{g/mol}$; $10\,\mathrm{L}$; $2{,}1\,\mathrm{g/L}$
**Iščemo:** razmerje med kalcijem v kolostrumu in v plazmi

:::formula
$m_{\mathrm{Ca}} = c \cdot V \cdot M$
:::

**Rešitev:**

1. Plazma: $0{,}050 \cdot 600 = 30\,\mathrm{L}$, v njej $2{,}5 \cdot 30 = 75\,\mathrm{mmol}$ kalcija.
2. Masa: $0{,}075 \cdot 40{,}1 \approx 3{,}0\,\mathrm{g}$.
3. Dokončaj sam in napovej, kateri hormon mora narasti.

:::premisli
Kolikšno je razmerje in kaj se zgodi, če se hormonski odziv zakasni?
---
V kolostrumu je $10 \cdot 2{,}1 = 21\,\mathrm{g}$, torej $21/3{,}0 = 7$-krat toliko kot v plazmi. Narasti morata PTH in nato kalcitriol. Če se odziv zakasni, kalcij pade in krava ne more vstati: to je **poporodna pareza** (mlečna mrzlica).
:::

## Pogoste napake

- **»Visok TSH pomeni, da ščitnica dela preveč.«** TSH je ukaz, ne izdelek ščitnice. Pri okvari ščitnice je visok prav zato, ker T₄ manjka. Vedno preberi oba.
- **»ADH in oksitocin nastaneta v zadnjem režnju hipofize.«** Od tam se le sprostita; nastaneta v nevronih hipotalamusa.
- **»Višja koncentracija pomeni večje izločanje.«** Enako jo zviša počasnejše odstranjevanje, ker je $c_{ss} = S/(kV)$.
- **»Sladkorna bolezen vedno pomeni premalo inzulina v krvi.«** Pri tipu 2 je lahko povišan, a za odporna tkiva še vedno nezadosten.

## Povzetek

- **Hormon** potuje po krvi in deluje le na celice z receptorjem. Vodotopni delujejo prek membrane in hitro, lipofilni prek prepisa genov in počasi.
- **Stacionarna koncentracija** je odvisna od izločanja in odstranjevanja:

$$c_{ss} = \frac{S}{k\,V}$$

- **Nevrohipofiza** sprošča ADH in oksitocin iz hipotalamusa, **adenohipofiza** izdeluje TSH, ACTH, LH, FSH, rastni hormon in prolaktin.
- **Negativna zanka** odmik zmanjša na $D/(1+G)$. Pri okvari ščitnice sta T₄ in TSH premaknjena nasprotno.
- **Skorja** nadledvične žleze izdeluje aldosteron, kortizol in androgene, **sredica** adrenalin.
- **Inzulin** zniža glukozo (GLUT4, glikogen); glukagon, adrenalin, kortizol in rastni hormon jo zvišajo.
- **PTH** zviša kalcij in zniža fosfat, **kalcitriol** poveča absorpcijo obeh.

## Za izpit

Znati moraš povedati:

- definicije: hormon, tarčna celica, endokrina in eksokrina žleza, nevrohormon, negativna in pozitivna zanka;
- razlike med vodotopnimi in lipofilnimi hormoni z razlago hitrosti učinka;
- hormone hipotalamusa ter obeh režnjev hipofize s tarčami;
- izpeljavo $c_{ss} = S/(kV)$ in $e = D/(1+G)$ s pogoji;
- verigo izločanja inzulina, učinke inzulina in glukagona ter razliko med tipoma 1 in 2;
- uravnavanje kalcija s PTH, kalcitriolom in kalcitoninom.

### Naloga 1

Za račun na papir vzamemo položnejši odziv hipofize kot v skici, zato se števila od skice razlikujejo, smeri pa ne. V tem modelu osi je $H$ koncentracija TSH in $T$ koncentracija T₄. Ščitnica daje $T = gH$, hipofiza se odziva po zvezi $H = A/T$, kjer je $A = 32\,\mathrm{pmol\,mU/L^2}$. Pri zdravem je $g = 8\,\mathrm{pmol/mU}$. (a) Izračunaj $T$ in $H$ pri zdravem. (b) Bolezen zmanjša $g$ na četrtino. Izračunaj novi vrednosti in primerjaj $T$ z vrednostjo, če bi $H$ ostal nespremenjen. (c) Tablete prispevajo stalnih $D$, tako da je $T = gH + D$. Kolikšen $D$ bolniku vrne zdravi $T$? (d) Isti $D$ pomotoma jemlje zdrav človek. Kolikšen je njegov $T$ in koliko prispeva lastna ščitnica?

**Rešitev:**

1. Združimo enačbi: če je $T = gA/T$, je $T^2 = gA$ in $T = \sqrt{gA}$ (koncentracija je pozitivna).
2. (a) $T = \sqrt{8 \cdot 32} = 16\,\mathrm{pmol/L}$ in $H = 32/16 = 2\,\mathrm{mU/L}$.
3. (b) $g = 2\,\mathrm{pmol/mU}$, zato je $T = \sqrt{2 \cdot 32} = 8\,\mathrm{pmol/L}$ in $H = 32/8 = 4\,\mathrm{mU/L}$. Brez odziva hipofize bi bil $T = 2 \cdot 2 = 4\,\mathrm{pmol/L}$.
4. (c) Pri $T = 16$ je $H = 2$, zato ščitnica da $2 \cdot 2 = 4\,\mathrm{pmol/L}$. Manjka $D = 16 - 4 = 12\,\mathrm{pmol/L}$.
5. (d) Velja enačba $T = 8 \cdot 32/T + 12$, torej $T^2 - 12T - 256 = 0$.
6. Pozitivna rešitev:

$$T = 6 + \sqrt{36 + 256} \approx 23{,}1\,\mathrm{pmol/L}$$

7. Lastna ščitnica prispeva $23{,}1 - 12 = 11{,}1\,\mathrm{pmol/L}$ namesto $16$.
8. Odgovor: (a) $16\,\mathrm{pmol/L}$ in $2\,\mathrm{mU/L}$; (b) $8\,\mathrm{pmol/L}$ in $4\,\mathrm{mU/L}$, brez zanke $4\,\mathrm{pmol/L}$; (c) $12\,\mathrm{pmol/L}$; (d) $23{,}1\,\mathrm{pmol/L}$, od tega $11{,}1$ lastnih. Tablete se ne prištejejo k $16$, ker zavrejo TSH.

### Naloga 2

(a) Natančno navedi pogoje in izpelji, kolikšen odmik ostane v negativni zanki z ojačenjem $G$. (b) Motnja bi brez uravnavanja zvišala glukozo za $10\,\mathrm{mmol/L}$, zares jo zviša za $1{,}5\,\mathrm{mmol/L}$. Izračunaj $G$. (c) Utemelji, ali lahko takšna zanka odmik povsem odpravi.

**Rešitev:**

1. (a) Pogoji: popravek je sorazmeren s preostalim odmikom ($-G\,e$), $G > 0$ je stalen, sistem je v stacionarnem stanju.
2. Iz $e = D - G\,e$ sledi $e = D/(1+G)$.
3. (b) Popravek je $10 - 1{,}5 = 8{,}5\,\mathrm{mmol/L}$, zato je $G = 8{,}5/1{,}5 \approx 5{,}7$.
4. (c) Ne. Pri $e = 0$ bi bil popravek $0$, motnja pa bi ostala, kar je protislovje za $D \neq 0$. Odmik je pri velikem $G$ poljubno majhen, nič pa ni.
5. Odgovor: $e = D/(1+G)$, $G \approx 5{,}7$; sorazmerna zanka odmika ne odpravi.

### Naloga 3

Utemelji, ali trditev drži. (a) Pri okvari obščitnic s prevelikim izločanjem PTH sta v krvi visoka kalcij in fosfat. (b) Okvara celic β prizadene samo mišice in maščevje, ker je GLUT4 le tam. (c) Tumor skorje nadledvične žleze, ki izloča kortizol, zniža ACTH.

**Rešitev:**

1. (a) Ne drži. PTH kalcij zviša, fosfat pa pri zdravih ledvicah izloča, zato je fosfat nizek ali na spodnji meji.
2. (b) Ne drži. Brez inzulina jetra ne zavrejo glukoneogeneze in razgradnje glikogena, maščevje sprošča maščobne kisline, jetra iz njih delajo ketone.
3. (c) Drži. Kortizol zavira CRH in ACTH, tumor pa ACTH ne potrebuje. Zdravi del skorje zato atrofira.
4. Odgovor: (a) ne, (b) ne, (c) da.

## Drugače: Na sliki

Dva človeka popijeta raztopino s $75\,\mathrm{g}$ glukoze. Preden prebereš razlago, ugotovi, katera krivulja pripada človeku s sladkorno boleznijo in po čem si to videl.

:::risba graf
opis: Shematski potek glukoze v krvi 180 minut po zaužitju 75 g glukoze. Polna krivulja zdravega začne pri 5, doseže vrh 8,2 pri 40 minutah in je pri 120 minutah 6,3 mmol/L. Črtkana krivulja človeka s sladkorno boleznijo začne pri 8, doseže vrh 15 pri 80 minutah in je pri 120 minutah še 14,4 mmol/L.
x: 0 .. 180 | 30 | čas (min)
y: 0 .. 18 | 3 | glukoza (mmol/L)
f: 5+3,2*(x/40)*exp(1-x/40) | modra debelo
f: 8+7*(x/80)*exp(1-x/80) | oranžna debelo črtkano
napis: 60; 6 | A | sredina
napis: 80; 16,3 | B | sredina
podnapis: Shematski potek obremenitve z glukozo: A polna, B črtkana krivulja
:::

Krivulja B ima sladkorno bolezen. Že na začetku je visoka (jetra ponoči izdelujejo preveč glukoze), vrh je višji in kasnejši, vrnitev počasna. Po dveh urah je pri A $6{,}3$, pri B $14{,}4\,\mathrm{mmol/L}$; diagnostična meja je $11{,}1\,\mathrm{mmol/L}$. Pri A strmina po vrhu kaže negativno zanko: več glukoze, več inzulina, hitrejši privzem.

## Drugače: Bolj natančno

- **TSH je zelo občutljiv.** Pri ljudeh je zveza med T₄ in TSH približno logaritemska: majhna sprememba prostega T₄ TSH spremeni večkratno. Zato TSH zazna okvaro ščitnice, ko je T₄ še v referenčnem območju.
- **Izločanje je sunkovito.** GnRH mora prihajati v sunkih. Stalna prisotnost njegovih receptorjev ne spodbuja, ampak jih izklopi in LH ter FSH padeta.
- **Zanka lahko zamenja predznak.** Estradiol večino cikla zavira LH. Ko je pred ovulacijo dovolj dolgo visok, začne LH spodbujati; nastane sunek LH, ki sproži ovulacijo.

## Drugače: Uporaba v stroki

- **Dentalna medicina.** Lokalnemu anestetiku pogosto dodajo adrenalin: skrči žile, zato anestetik dlje ostane na mestu, krvavitve pa je manj. Pred posegom je pomemben podatek o dolgotrajnem jemanju kortikosteroidov.
- **Reja živali.** Dotik vimena sproži oksitocin in s tem iztis mleka. Pri prestrašeni kravi ali v neznanem okolju možgani sproščanje oksitocina zavrejo in mleko ostane v mešičkih.
- **Biotehnologija.** Človeški inzulin izdelujejo rekombinantne bakterije in kvasovke. Spremenjene aminokisline v analogih pospešijo ali podaljšajo njegov učinek.
- **Zoologija.** Ščitnična hormona pri žabjih paglavcih sprožita preobrazbo. Pri žuželkah levitev sproži ekdizon, juvenilni hormon pa določa, ali bo sledila nova ličinka.

## Preveri se

? Katera trditev je pravilna?
- TSH nastaja v ščitnici in zavira hipofizo.
~ TSH je hormon adenohipofize. Hipofizo zavirata T₃ in T₄.
+ ADH nastaja v hipotalamusu, v kri pa se sprosti v nevrohipofizi.
- Kortizol izloča sredica nadledvične žleze.
~ Kortizol je steroid skorje. Sredica izloča adrenalin in noradrenalin.
- Glukagon izločajo celice β, kadar je glukoza visoka.
~ Glukagon izločajo celice α ob nizki glukozi; celice β izločajo inzulin.
> Nevroni hipotalamusa ADH naredijo in ga po aksonih pošljejo v zadnji reženj.

? Po odstranitvi tumorja je izločanje kortizola prenehalo, odstranjevanje je prvega reda. Z grafa odčitaj razpolovni čas in izračunaj, koliko minut po začetku bo koncentracija $50\,\mathrm{nmol/L}$.
:::risba graf
opis: Koncentracija kortizola v odvisnosti od časa. Krivulja začne pri 800 nmol/L, pri 90 minutah je 400 in pri 180 minutah 200 nmol/L.
x: 0 .. 180 | 30 | čas (min)
y: 0 .. 800 | 100 | c (nmol/L)
f: 800*exp(-0,0077016*x) | modra debelo
:::
= 360 min | 340 do 380
~ 90 | To je razpolovni čas: po 90 minutah je koncentracija šele 400 nmol/L.
~ 270 | Po treh razpolovnih časih je 100 nmol/L; potreben je še eden.
~ 1440 | Koncentracija je res 16-krat manjša, a to so 4 razpolovitve, ne 16.
> Razpolovni čas je $90\,\mathrm{min}$. Ker je $800/50 = 16 = 2^4$, potrebujemo $4 \cdot 90 = 360\,\mathrm{min}$.

? Bolnik ima nizek kortizol in visok ACTH. Študent sklepa: (1) Kortizola je premalo. (2) Negativna zavora na hipofizo je zato šibka. (3) ACTH je visok, torej je okvarjena hipofiza. (4) Nadomestiti je treba kortizol. Kje je napaka?
- V koraku 1.
~ Kortizol je po podatkih res nizek.
- V koraku 2.
~ Ta korak je pravilen: manj kortizola manj zavira CRH in ACTH.
+ V koraku 3.
- V koraku 4.
~ Kortizol je treba nadomestiti ne glede na mesto okvare.
> Visok ACTH je pravilen odziv zdrave hipofize. Okvarjena je skorja nadledvične žleze, ki se nanj ne odzove.

? Primerjaj, kako hitro se pokaže učinek, in razvrsti od najhitrejšega do najpočasnejšega.
1. adrenalin v krvi pospeši srce
2. inzulin v krvi zniža glukozo s premikom GLUT4
3. tablete T₄ zvišajo bazalno presnovo bolnika s hipotirozo
> Adrenalin v sekundah spremeni delovanje obstoječih kanalov. Premik prenašalk in padec glukoze trajata minute. T₄ se kopiči in deluje prek prepisa genov, zato traja dneve do tedne.

? Bolnica s ponavljajočimi se ledvičnimi kamni ima kalcij $2{,}9\,\mathrm{mmol/L}$ (visok), nizek fosfat in visok PTH. Ledvice delujejo normalno. Katera razlaga se ujema z vsemi tremi podatki?
- Predoziranje vitamina D.
~ Kalcij bi bil visok, a bi zavrl PTH; fosfat bi bil prej visok kot nizek.
- Odstranjene obščitnice.
~ Brez PTH bi bil kalcij nizek in fosfat visok.
+ Obščitnica izloča PTH, ne da bi jo visok kalcij zavrl.
- Zdrav odziv na pomanjkanje kalcija v hrani.
~ PTH bi bil visok, toda kalcij bi bil nizek ali normalen, ne visok.
> Zdrava obščitnica bi se pri kalciju $2{,}9\,\mathrm{mmol/L}$ skoraj izklopila. Visok PTH ob visokem kalciju pomeni, da je okvara v njej; PTH znižuje tudi fosfat.

:::simboli
c | koncentracija hormona | | mol/L
c_{ss} | stacionarna koncentracija | c_{ss} = \frac{S}{k\,V} | mol/L | izločanje in odstranjevanje sta izenačena
S | hitrost izločanja (dotoka) hormona | | mol/s
V | porazdelitvena prostornina | | L
k | konstanta odstranjevanja prvega reda | k = \frac{\ln 2}{t_{1/2}} | s^{-1}
t | čas | | s
d | znak za odvod (diferencial) | |
t_{1/2} | razpolovni čas | t_{1/2} = \frac{\ln 2}{k} | s
e | preostali odmik | e = \frac{D}{1 + G} | | enota uravnavane količine
D | motnja brez uravnavanja; v Nalogi 1 prispevek tablet | | | enota uravnavane količine
G | ojačenje zanke | G = \frac{D - e}{e} | –
m | masa | m = \Delta c \cdot V \cdot M | g
m_{\mathrm{Ca}} | masa kalcija | m_{\mathrm{Ca}} = c \cdot V \cdot M | g
\Delta c | sprememba koncentracije | | mol/L
M | molska masa | | g/mol
T | koncentracija T₄ v modelu osi | T = g\,H | pmol/L
H | koncentracija TSH v modelu osi | H = \frac{A}{T} | mU/L
g | odzivnost ščitnice na TSH v modelu osi | g = \frac{T}{H} | pmol/mU
A | konstanta odziva hipofize v modelu osi | A = T\,H | pmol mU/L^2
:::

<<RACUN
vrednost: 80/777*1000 | 103.0
vrednost: ln(2)/7 | 0.0990
vrednost: 103/(0.0990*10) | 104.0
vrednost: 1-2^(-6) | 0.984
vrednost: 30/5 | 6
vrednost: 60/600 | 0.10
vrednost: 4.0*0.20*70 | 56
vrednost: 0.056*180 | 10.1
vrednost: 0.050*600*2.5 | 75
vrednost: 0.075*40.1 | 3.0
vrednost: 10*2.1/3.0 | 7
vrednost: sqrt(8*32) | 16
vrednost: sqrt(2*32) | 8
vrednost: 6+sqrt(36+256) | 23.1
vrednost: 8.5/1.5 | 5.7
enako: 10-(10/(1+G))*G | 10/(1+G)
vrednost: 800/2^4 | 50
vrednost: 5+3.2*3*exp(-2) | 6.3
vrednost: 8+7*1.5*exp(-0.5) | 14.4
>>
