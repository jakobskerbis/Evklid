---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Naredi preprosto meritev. En dan si na listek na kuhinjskem pultu zapisuj vsak kozarec vode, čaja ali soka, ki ga popiješ. En kozarec ima približno $2\,\mathrm{dL}$. Zraven zapiši, kolikokrat greš na stranišče in kakšne barve je seč: svetel kot limonada ali temen kot čaj. Naslednji dan poješ za kosilo zelo slano juho ali pico in meritev ponoviš.

Večina učencev opazi dvoje. Popiješ več kot liter tekočine, pa vendar ne nabrekneš kot balon. Po slani hrani si bolj žejen, seča pa je manj in je temnejši.

Kdo v telesu odloča, koliko vode obdrži in koliko je odda? To so ledvice. Če nehajo delovati, se v krvi v nekaj dneh naberejo strupene snovi. Zato je dobro vedeti, kako ledvice delajo in kako jim pomagamo, ko odpovedo.

## Razlaga

**Izločanje ni iztrebljanje.** Iz lekcije o prebavilih veš, da skozi danko odide blato. To so ostanki hrane, ki jih telo ni prebavilo. Nikoli niso bili v krvi, zato temu rečemo **iztrebljanje**.

**Izločanje** je nekaj drugega. Telo odstrani snovi, ki so nastale v celicah in so prišle v kri. Ena od njih je **sečnina**, glavna odpadna snov v seču. Nastane v jetrih, ko telo razgradi beljakovine, ki jih ne potrebuje.

Organom, ki izločajo, pravimo **izločala**:

| Izločalo | Kaj izloča | Od kod |
|---|---|---|
| pljuča | ogljikov dioksid, vodna para | kri |
| koža | znoj: voda, soli, malo sečnine | kri |
| ledvice | seč: sečnina, odvečna voda, soli | kri |

Preden odpreš simulacijo spodaj »Kaj izločajo ledvice, pljuča in koža«, napovej, katero izločalo bo dobilo največ kartic. Nato razvrsti vseh šest snovi in preveri napoved.

**Sečila.** Ledvici sta dve, fižolaste oblike in veliki kot pest. Ležita ob hrbtenici pod spodnjimi rebri. Kri pride vanju po ledvični arteriji, očiščena odteče po ledvični veni. Seč teče iz vsake ledvice po tanki cevi, **sečevodu**, v **sečni mehur**. Ko se mehur napolni, ga izprazniš skozi **sečnico**.

:::risba skica
opis: Sečila od spredaj. Zgoraj levo in desno sta ledvici. Iz vsake vodi navzdol tanka cev, sečevod, v sečni mehur na sredini spodaj. Iz mehurja vodi navzdol sečnica.
območje: 0; 0 .. 9; 8
enota: 34
krog: 2; 6 | 1 | rdeča
krog: 7; 6 | 1 | rdeča
napis: 2; 6 | ledvica | sredina
napis: 7; 6 | ledvica | sredina
črta: 2,3; 5,05 -> 4,1; 2,8 | modra
črta: 6,7; 5,05 -> 4,9; 2,8 | modra
krog: 4,5; 2 | 0,9 | oranžna
napis: 5,5; 2 | sečni mehur | desno
črta: 4,5; 1,1 -> 4,5; 0,2 | zelena
napis: 2,9; 3,8 | sečevod | levo
napis: 4,7; 0,6 | sečnica | desno
:::

**Nefron.** V vsaki ledvici je okoli milijon drobnih enot, **nefronov**. Nefron ima dva dela: klobčič kapilar (ledvično telesce) in dolg **ledvični kanalček**. Seč v njem nastane v dveh korakih.

**1. korak: precejanje.** Pomisli na cedilo, s katerim odcediš testenine. Voda steče skozi, testenine ostanejo. V klobčiču kapilar krvni tlak potiska krvno plazmo skozi zelo tanke stene. Skozi gredo vse majhne snovi: voda, glukoza, soli in sečnina. Krvničke in beljakovine so prevelike in ostanejo v krvi. Tekočini, ki se precedi, rečemo **prvotni seč**. Nastane ga okoli $180\,\mathrm{L}$ na dan.

:::premisli
Krvi imaš le okoli $5\,\mathrm{L}$, prvotnega seča pa nastane $180\,\mathrm{L}$ na dan. Napovej: kaj bi se zgodilo, če bi ves prvotni seč odtekel v mehur?
---
V eni uri bi izgubil okoli $7{,}5\,\mathrm{L}$ tekočine ($180 : 24$), torej več, kot imaš vse krvi. Že v prvi uri bi se življenjsko nevarno izsušil, z vodo pa bi izgubil tudi vso glukozo. Zato mora ledvica skoraj vse vrniti v kri.
:::

**2. korak: vsrkavanje nazaj.** Ta korak že poznaš iz tankega črevesa. Tam celice vsrkajo hranilne snovi iz prebavljene hrane v kri. V ledvičnem kanalčku se zgodi podobno: celice stene kanalčka vrnejo v kri vso glukozo, skoraj vso vodo in toliko soli, kolikor jih telo potrebuje. Sečnina večinoma ostane v kanalčku.

Razlika je ena sama: v črevesu snov pride v kri prvič, v ledvici se vrača. Kar ostane v kanalčku, je **končni seč**, okoli $1{,}5\,\mathrm{L}$ na dan. Iz kanalčkov se zbira v **ledvičnem mehu**, votlem delu na notranji strani ledvice, in od tam odteče v sečevod.

V simulaciji spodaj »3D: Nefron« sledi rumenim kapljicam od klobčiča kapilar (v modelu »Glomerul«) po kanalčku naprej. Nato v simulaciji »3D: Ledvica« vklopi »Prerez« ter poišči ledvični meh in sečevod, po katerem seč zapusti ledvico.

| Snov | Kri | Prvotni seč | Končni seč |
|---|---|---|---|
| krvničke | da | ne | ne |
| beljakovine | da | ne | ne |
| glukoza | da | da | ne |
| voda, soli | da | da | manj |
| sečnina | da | da | da |

**Notranje okolje.** Celice obdaja tekočina, ki jo prinaša kri. Rečemo ji **notranje okolje**. V njej morata biti količini vode in soli skoraj vedno enaki, tako kot mora biti telesna temperatura okoli $37\,^\circ\mathrm{C}$, da delajo encimi. Ledvice to uravnavajo tako, da vrnejo v kri več ali manj vode in soli.

Če veliko piješ, ledvice vrnejo manj vode: seča je veliko in je svetel. Po slani juhi je v krvi preveč soli. Postaneš žejen, ledvice obdržijo vodo in izločijo odvečno sol: seča je malo in je temen. Vzdrževanju stalnega notranjega okolja s tujko rečemo **homeostaza**.

Vodo telo dobi s pijačo, s hrano in pri celičnem dihanju. Izgubi jo s sečem, z znojem, z izdihanim zrakom in malo z blatom. Ledvice so edini del te tehtnice, ki ga telo lahko natančno nastavi.

:::premisli
Kuhar cel popoldan stoji ob vročem štedilniku in se močno poti, pije pa toliko kot sicer. Kakšen bo njegov seč in zakaj?
---
Manj ga bo in bo temnejši. Koža je izgubila veliko vode, zato ledvice v kanalčkih vrnejo v kri več vode kot običajno. Sečnina in soli so raztopljene v manj vode.
:::

**Dializa.** Ledvice lahko zaradi bolezni odpovedo, npr. pri dolgotrajni sladkorni bolezni ali previsokem krvnem tlaku. Takrat se v krvi kopičijo sečnina, soli in voda. Telo oteka, človek se počasi zastruplja.

Pomaga **dializa**, ki ji pravimo tudi umetna ledvica. Kri teče iz žile po cevki v aparat. Tam teče ob tanki opni z drobnimi luknjicami. Na drugi strani opne teče raztopina za dializo, ki ima soli in glukozo kot zdrava kri, sečnine pa nima.

Sečnina zato z **difuzijo** prehaja iz krvi v raztopino, tako kot kisik v pljučnih mešičkih prehaja iz zraka v kri. Enako odidejo odvečne soli, ker jih je v bolnikovi krvi več kot v raztopini. Aparat odvzame tudi odvečno vodo. Krvničke in beljakovine ostanejo v krvi. Očiščena kri se vrne v telo.

Dializa ledvic ne pozdravi, samo nadomesti njihovo delo. Bolnik jo potrebuje navadno trikrat na teden po približno štiri ure. Druga možnost je **presaditev** ledvice darovalca. Z eno zdravo ledvico človek živi povsem normalno.

Ledvicam pomagaš, če piješ dovolj vode, ješ manj slano in seča ne zadržuješ predolgo.

## Rešeni primeri

### Primer 1: koliko se precedi v enem dnevu

Ledvice v eni minuti precedijo $125\,\mathrm{mL}$ prvotnega seča. To je pol kuhinjske merice. Koliko litrov prvotnega seča nastane v enem dnevu?

**Podatki:** $V_1 = 125\,\mathrm{mL}$ v eni minuti, en dan ima $n = 24 \cdot 60 = 1440$ minut
**Iščemo:** prvotni seč v enem dnevu $V_\mathrm{p}$

:::formula
$V_\mathrm{p} = n \cdot V_1$
:::

**Rešitev:**

1. Vsako minuto se precedi enako, zato pomnožimo s številom minut: $V_\mathrm{p} = 1440 \cdot 125\,\mathrm{mL} = 180\,000\,\mathrm{mL}$.
2. V litru je $1000\,\mathrm{mL}$, zato delimo s $1000$: $180\,000\,\mathrm{mL} = 180\,\mathrm{L}$.
3. Odgovor: v enem dnevu nastane $180\,\mathrm{L}$ prvotnega seča, kar je kot $18$ velikih loncev po $10\,\mathrm{L}$.

### Primer 2: koliko se vrne v kri

Iz $180\,\mathrm{L}$ prvotnega seča nastane v enem dnevu $1{,}5\,\mathrm{L}$ končnega seča. Koliko tekočine se vrne v kri? Kolikšen delež prvotnega seča je to?

**Podatki:** $V_\mathrm{p} = 180\,\mathrm{L}$, $V_\mathrm{k} = 1{,}5\,\mathrm{L}$
**Iščemo:** vrnjeno tekočino $V_\mathrm{v}$ in njen delež $d$

:::formula
$V_\mathrm{v} = V_\mathrm{p} - V_\mathrm{k}$, nato $d = \dfrac{V_\mathrm{v}}{V_\mathrm{p}} \cdot 100\,\%$
:::

**Rešitev:**

1. Vse, kar ni odteklo kot končni seč, se je vrnilo v kri: $V_\mathrm{v} = 180\,\mathrm{L} - 1{,}5\,\mathrm{L} = 178{,}5\,\mathrm{L}$.
2. Delež dobimo, če vrnjeno delimo s celoto:

$$d = \frac{178{,}5}{180} \cdot 100\,\% \approx 99{,}2\,\%$$

3. Odgovor: v kri se vrne $178{,}5\,\mathrm{L}$, to je okoli $99{,}2\,\%$ prvotnega seča. Izloči se manj kot $1\,\%$.

### Primer 3: kuhar v vroči kuhinji

Kuhar v poletnem dnevu dobi vodo iz treh virov: popije $2{,}0\,\mathrm{L}$, s hrano dobi $0{,}8\,\mathrm{L}$, pri celičnem dihanju nastane $0{,}3\,\mathrm{L}$. Z izdihanim zrakom izgubi $0{,}4\,\mathrm{L}$, z znojem ob štedilniku $1{,}6\,\mathrm{L}$, z blatom $0{,}1\,\mathrm{L}$. Koliko seča morajo izločiti ledvice, da ostane količina vode v telesu enaka?

**Podatki:** pijača $2{,}0\,\mathrm{L}$, hrana $0{,}8\,\mathrm{L}$, celično dihanje $0{,}3\,\mathrm{L}$; izdihan zrak $0{,}4\,\mathrm{L}$, znoj $1{,}6\,\mathrm{L}$, blato $0{,}1\,\mathrm{L}$
**Iščemo:** seč $V_\mathrm{s}$

:::formula
$V_\mathrm{s} = V_\mathrm{pre} - V_\mathrm{dr}$ (prejeta voda minus voda, ki odide po drugih poteh)
:::

**Rešitev:**

1. Seštejemo vso prejeto vodo: $V_\mathrm{pre} = 2{,}0\,\mathrm{L} + 0{,}8\,\mathrm{L} + 0{,}3\,\mathrm{L} = 3{,}1\,\mathrm{L}$.
2. Seštejemo vodo, ki odide mimo ledvic: $V_\mathrm{dr} = 0{,}4\,\mathrm{L} + 1{,}6\,\mathrm{L} + 0{,}1\,\mathrm{L} = 2{,}1\,\mathrm{L}$.
3. Izračunaj sam, koliko ostane za seč, in razmisli, kakšne barve bo. Nato preveri:

:::premisli
Koliko je $V_\mathrm{s}$ in kakšen je seč?
---
$V_\mathrm{s} = 3{,}1\,\mathrm{L} - 2{,}1\,\mathrm{L} = 1{,}0\,\mathrm{L}$. To je manj kot običajnih $1{,}5\,\mathrm{L}$, zato je seč temnejši: ledvice so vrnile v kri več vode, sečnina pa je raztopljena v manj vode.
:::

## Pogoste napake

- **»Tudi blato je izločanje.«** Učenec misli, da je vse, kar zapusti telo, izločeno. Blato so neprebavljeni ostanki, ki nikoli niso bili v krvi, zato je to iztrebljanje. Izločamo le snovi, ki so nastale v celicah in prišle v kri.
- **»Ledvice precedijo samo odpadne snovi.«** Zdi se logično, da filter spusti le smeti. A precedijo se vse majhne snovi, tudi glukoza in voda. Koristne se nato v kanalčkih vrnejo v kri.
- **»Pijača gre naravnost iz želodca v mehur.«** Med želodcem in mehurjem ni cevi. Voda se v črevesu vsrka v kri, šele iz krvi jo ledvice precedijo v seč.
- **»Dializa ozdravi ledvice.«** Aparat le očisti kri za nekaj dni. Ledvice ostanejo bolne, zato je treba dializo ponavljati ali presaditi ledvico.

## Povzetek

- Izločanje: telo odstrani snovi, ki so nastale v celicah in prišle v kri. Izločala so ledvice (seč), pljuča (ogljikov dioksid, vodna para) in koža (znoj). Blato je iztrebljanje.
- Sečila: ledvici → sečevoda → sečni mehur → sečnica. Sečnina nastane v jetrih pri razgradnji beljakovin.
- Nefron: v klobčiču kapilar se precedi prvotni seč (okoli $180\,\mathrm{L}$ na dan), v kanalčku se v kri vrnejo glukoza, skoraj vsa voda in potrebne soli. Ostane okoli $1{,}5\,\mathrm{L}$ končnega seča.
- Ledvice vzdržujejo stalno notranje okolje: uravnavajo vodo in soli v krvi. Malo vode ali veliko soli pomeni malo temnega seča.
- Dializa: kri teče ob opni, sečnina z difuzijo preide v raztopino. Nadomesti ledvice, ne pozdravi jih; druga možnost je presaditev.

## Drugače: Na sliki

Nefron si nariši kot cev z dvema postajama:

:::risba skica
opis: Shema nefrona. Kri priteče v klobčič kapilar na levi. Iz klobčiča gre v kanalček prvotni seč, 180 L na dan. Iz kanalčka kažejo puščice navzdol, nazaj v kri: glukoza, voda in soli. Na koncu kanalčka odteče končni seč, 1,5 L na dan.
območje: 0; 0 .. 10; 7
enota: 30
krog: 1,5; 5 | 0,9 | rdeča
napis: 1,5; 6,1 | klobčič kapilar | nad
črta: 2,4; 5 -> 8,5; 5 -> 8,5; 1 | modra
napis: 5,4; 5,2 | prvotni seč 180 L/dan | nad
puščica: 3,8; 4,8 -> 3,8; 3 | | | oranžna
puščica: 5,3; 4,8 -> 5,3; 3 | | | oranžna
puščica: 6,8; 4,8 -> 6,8; 3 | | | oranžna
napis: 5,1; 2,4 | glukoza, voda, soli nazaj v kri | pod
napis: 8,3; 0,6 | končni seč 1,5 L/dan | levo
:::

- Levo, v klobčiču, je velik pretok: kot da bi ves lonec juhe zlil skozi cedilo.
- Puščice navzdol so vsrkavanje nazaj: skoraj vse se vrne v kri.
- Desno spodaj odteče le majhen ostanek, končni seč.

Glukoza se pri puščicah navzdol vrne v kri vsa. Zato je zdrav seč brez glukoze. Če je glukoze v krvi preveč, kot pri nezdravljeni sladkorni bolezni, je kanalček ne zmore vrniti vse in pojavi se v seču.

## Drugače: Iz vsakdanjega življenja

Pomisli na pospravljanje kuhinjskega predala, v katerem se je nabralo vsega. Najhitreje gre tako, da ves predal streseš na mizo. To je precejanje: na mizo pride vse, dobro in slabo.

Nato po vrsti vračaš v predal, kar še rabiš: žlice, odpirač, škarje. To je vsrkavanje nazaj. Na mizi ostanejo stari računi in polomljena vžigalica, ki gredo v smeti. To je končni seč.

Ledvice delajo enako, le da predal stresejo velikokrat na dan. Krvne plazme imaš okoli $3\,\mathrm{L}$, precedi pa se je $180\,\mathrm{L}$ na dan, torej vsa plazma okoli $60$-krat.

Barva seča je zato tvoj domači merilnik. Zjutraj je seč temnejši, ker ponoči nisi pil. Svetlo rumen seč čez dan pomeni, da piješ dovolj.

## Preveri se

? Na sliki so sečila. Po katerem delu teče seč iz ledvice v mehur?
:::risba skica
opis: Sečila od spredaj z oznakami. A je ledvica zgoraj levo. B je tanka cev, ki vodi iz ledvice navzdol. C je okrogel organ na sredini spodaj. D je cev, ki vodi iz C navzdol iz telesa.
območje: 0; 0 .. 9; 8
enota: 34
krog: 2; 6 | 1 | rdeča
krog: 7; 6 | 1 | rdeča
napis: 2; 6 | A | sredina
črta: 2,3; 5,05 -> 4,1; 2,8 | modra
črta: 6,7; 5,05 -> 4,9; 2,8 | modra
krog: 4,5; 2 | 0,9 | oranžna
napis: 4,5; 2 | C | sredina
črta: 4,5; 1,1 -> 4,5; 0,2 | zelena
napis: 2,9; 3,8 | B | levo
napis: 4,7; 0,6 | D | desno
:::
- A
~ A je ledvica, kjer seč nastane. Po njej seč ne teče do mehurja.
+ B
- C
~ C je sečni mehur, kamor seč priteče in se tam zbira.
- D
~ D je sečnica, ki vodi seč iz mehurja ven iz telesa, ne v mehur.
> B je sečevod: tanka cev, ki vodi seč iz ledvice v sečni mehur (C). Iz mehurja ga sečnica (D) vodi ven.

? Skozi ledvice steče okoli $1\,\mathrm{L}$ krvi na minuto, vse krvi pa je okoli $5\,\mathrm{L}$. Oceni, kolikokrat na dan gre vsa kri skozi ledvice.
= 288 | 30
~ 1440 | To so litri krvi, ki v enem dnevu stečejo skozi ledvice. Deliti moraš še s $5\,\mathrm{L}$.
~ 12 | To je v eni uri ($60 : 5$). Dan ima $1440$ minut.
~ 7200 | Pomnožil si s $5$. S količino vse krvi moraš deliti.
> V enem dnevu steče skozi ledvice $1440 \cdot 1\,\mathrm{L} = 1440\,\mathrm{L}$ krvi. To je $1440 : 5 = 288$, torej skoraj $300$-krat vsa kri.

? Zakaj v seču zdravega človeka ni glukoze, čeprav je v prvotnem seču?
- Ker se glukoza v klobčiču kapilar sploh ne precedi.
~ Precedijo se vse majhne snovi, tudi glukoza. Zato je v prvotnem seču.
+ Ker jo celice ledvičnega kanalčka vso vrnejo v kri.
- Ker jo v sečnem mehurju razgradijo encimi.
~ V mehurju se seč le zbira, nič se ne razgradi in ne vsrka.
> Glukozo telo potrebuje za energijo. V kanalčku se vsa vsrka nazaj v kri, zato je v končnem seču ni.

? V ledvičnih kanalčkih se v kri vrne $99\,\%$ prvotnega seča. Končnega seča nastane v enem dnevu $1{,}8\,\mathrm{L}$. Koliko litrov prvotnega seča je nastalo?
= 180 L | 1
~ 1,782 | Izračunal si $99\,\%$ od $1{,}8\,\mathrm{L}$. A $1{,}8\,\mathrm{L}$ je tisti $1\,\%$, ki ostane.
~ 18 | $1\,\%$ je $0{,}01$, ne $0{,}1$.
~ 1,818 | Delil si z $0{,}99$. Končni seč je $1\,\%$ prvotnega, zato deliš z $0{,}01$.
> Končni seč je $1\,\%$ prvotnega: $1{,}8\,\mathrm{L} : 0{,}01 = 180\,\mathrm{L}$.

? Pri dializi teče kri ob tanki opni, na drugi strani pa raztopina za dializo. Zakaj ima raztopina enako soli in glukoze kot zdrava kri, sečnine pa nič?
- Da raztopina s krvjo ne bi prišla v stik.
~ Kri in raztopina sta v stiku prek opne, sicer snovi ne bi mogle prehajati.
+ Da z difuzijo iz krvi odide sečnina, glukoza in potrebne soli pa ostanejo.
- Da bi glukoza iz raztopine nahranila ledvice.
~ Dializa ne zdravi ledvic, ki so bolne. Nadomesti njihovo delo, a pri tem jih ne hrani.
- Ker se sečnina v raztopini takoj spremeni v vodo.
~ Sečnina se v raztopini ne spremeni. Odteče z raztopino iz aparata.
> Snov z difuzijo prehaja tja, kjer je je manj. Sečnine v raztopini ni, zato prehaja iz krvi. Glukoze je na obeh straneh enako, zato ostane v krvi. Soli odide le toliko, kolikor jih je v krvi preveč.

<<RACUN
vrednost: 24*60 | 1440
vrednost: 1440*125 | 180000
enote: 180000*mL | 180*L
vrednost: 180/24 | 7.5
vrednost: 180-1.5 | 178.5
vrednost: 178.5/180*100 | 99.2
vrednost: 2.0+0.8+0.3 | 3.1
vrednost: 0.4+1.6+0.1 | 2.1
vrednost: 3.1-2.1 | 1.0
vrednost: 1440*1 | 1440
vrednost: 1440/5 | 288
vrednost: 1.8/0.01 | 180
vrednost: 1.8*0.99 | 1.782
vrednost: 1.8/0.1 | 18
vrednost: 180/3 | 60
>>

:::simboli
V_1 | prvotni seč v eni minuti | | mL
n | število minut v enem dnevu | | –
V_\mathrm{p} | prvotni seč v enem dnevu | V_\mathrm{p} = n \cdot V_1 | L
V_\mathrm{k} | končni seč v enem dnevu | | L
V_\mathrm{v} | tekočina, ki se vrne v kri | V_\mathrm{v} = V_\mathrm{p} - V_\mathrm{k} | L
d | delež vrnjene tekočine | d = \dfrac{V_\mathrm{v}}{V_\mathrm{p}} \cdot 100\,\% | \%
V_\mathrm{pre} | voda, ki jo telo prejme v enem dnevu | | L
V_\mathrm{dr} | voda, ki odide po drugih poteh | | L
V_\mathrm{s} | voda, ki odide s sečem | V_\mathrm{s} = V_\mathrm{pre} - V_\mathrm{dr} | L
:::
