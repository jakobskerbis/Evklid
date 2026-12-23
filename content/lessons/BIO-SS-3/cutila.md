---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Na začetku 19. stoletja se je angleški zdravnik in fizik Thomas Young vprašal: kako oko loči na tisoče odtenkov? Za vsak odtenek svoje vrste čutnic (celic, ki zaznajo svetlobo) na vsaki točki mrežnice ne bi bilo prostora. Young je predlagal drzno rešitev: v očesu so le **tri vrste** čutnic za barve, vse druge barve pa nastanejo v naši zaznavi iz razmerja med njimi. Šele več kot sto petdeset let pozneje so z meritvami posameznih barvnih čutnic pokazali, da ima prav.

Njegovo zamisel danes nosiš v žepu. Ko v trgovini primerjaš televizorje, si zaslon oglej pod povečevalnim steklom: sestavljen je le iz rdečih, zelenih in modrih točk, rumene ni nobene. Zaslon izkorišča zgradbo tvojih čutil. Kdor jo razume, ve tudi, katera očala kupiti v drogeriji in zakaj pes sliši piščalko, ki je ti ne.

## Razlaga

**1. Pot od dražljaja do zaznave.** Vsak signal iz okolja gre po tej verigi:

1. **dražljaj**: sprememba v okolju ali telesu (svetloba, zvok, pritisk, snov, toplota);
2. **čutnica** (receptorska celica) ga pretvori v spremembo membranskega potenciala, **receptorski potencial**;
3. če ta doseže prag, senzorični nevron sproži **akcijske potenciale**;
4. **živec** jih odnese v osrednje živčevje;
5. v **skorji velikih možganov** nastane **zaznava**: svetloba, ton, bolečina.

**Čutilo** je organ s čutnicami in pomožnimi deli (leča, bobnič). Vsaka čutnica je najbolj občutljiva za svoj **primerni dražljaj**:

| vrsta čutnic | primerni dražljaj | primer |
|---|---|---|
| fotoreceptorji | svetloba | paličice, čepki v mrežnici |
| mehanoreceptorji | pritisk, nihanje, gib | čutnice v polžu, Pacinijeva telesca v koži (pritisk, tresljaji) |
| kemoreceptorji | raztopljene snovi ali snovi v zraku | brbončice, vohalne čutnice |
| termoreceptorji | toplota, mraz | receptorji v koži |

Posebna skupina so **receptorji za bolečino**, ki jih vzdraži poškodba tkiva.

:::premisli
Iz lekcije o živčni celici veš, da je akcijski potencial vedno enako velik (vse ali nič). Kako potem možgani vedo, ali breskev v trgovini stisneš rahlo ali močno?
---
Iz **frekvence** akcijskih potencialov: močnejši dražljaj povzroči večji receptorski potencial in ta več impulzov v sekundi. Pomaga tudi število vzdraženih čutnic.
:::

Moč dražljaja je torej zapisana v **frekvenci** $f$. Če v času $t$ pride $N$ impulzov, je

$$f = \frac{N}{t}$$

Enota je hertz, $1\,\mathrm{Hz}$ je en impulz na sekundo. Ob dolgem, nespremenjenem dražljaju frekvenca pade: čutnice se **prilagodijo**. Zato vonja peke ob vhodu v trgovino kmalu ne opaziš več.

**2. Oko.** Sliko očesa beri od leve proti desni, v smeri svetlobe.

:::risba skica
opis: Prerez očesa od strani. Svetloba pride z leve. Najprej gre skozi izbočeno roženico, nato skozi zenico in lečo. Žarki se zberejo v rumeni pegi na mrežnici zadaj. Nekoliko niže iz zrkla izstopa vidni živec; to mesto je slepa pega.
območje: 0; 0 .. 12; 7
enota: 25
krog: 6,5; 3,5 | 2,6 | modra
črta: 4,3; 5,0 -> 3,6; 3,5 -> 4,3; 2,0 | debelo
lik: 4,7; 3,5 -> 5,1; 4,4 -> 5,5; 3,5 -> 5,1; 2,6 | oranžna
črta: 0,3; 4,6 -> 3,7; 4,3 -> 5,1; 4,0 -> 9,1; 3,5 | črtkano
črta: 0,3; 2,4 -> 3,7; 2,7 -> 5,1; 3,0 -> 9,1; 3,5 | črtkano
pravokotnik: 8,8; 2,1 .. 11,8; 2,7 | siva
točka: 9,1; 3,5 | | desno
napis: 1,5; 5,3 | svetloba | sredina
napis: 3,4; 5,7 | roženica | sredina
napis: 5,1; 2,0 | leča | sredina
napis: 8,6; 5,8 | mrežnica | sredina
napis: 10,5; 4,2 | rumena pega | sredina
napis: 7,3; 1,5 | slepa pega | sredina
napis: 10,3; 1,5 | vidni živec | sredina
:::

Svetlobo najbolj lomi prozorna, izbočena **roženica**. Za njo je **šarenica**, obarvan obroč z odprtino, **zenico**, ki se v temi razširi, na svetlobi zoži. **Leča** sliko natančno izostri. Notranjost zrkla zapolnjuje prozorna **steklovina**. Slika nastane na **mrežnici**, kjer so čutnice. Je pomanjšana in obrnjena na glavo.

Mrežnica ima dve vrsti fotoreceptorjev:

| | paličice | čepki |
|---|---|---|
| število | okoli 120 milijonov | okoli 6 milijonov |
| delujejo | že pri šibki svetlobi | le pri močnejši svetlobi |
| barve | ne ločijo | tri vrste: ločijo barve |
| kje | po vsej mrežnici, razen v sredini rumene pege | največ v rumeni pegi |

Paličic je okoli $20$-krat več kot čepkov. **Rumena pega** je mesto najostrejšega vida: tam so samo čepki, tesno skupaj. **Slepa pega** je mesto, kjer vidni živec zapusti oko; tam čutnic ni.

V simulaciji spodaj »3D: Oko« vklopi »Prerez« in pojdi po poti svetlobe od roženice do mrežnice. Nato v simulaciji »3D: Mrežnica pod povečavo« izberi »Zunaj rumene pege« in »Jamica rumene pege« ter primerjaj, katere fotoreceptorje vidiš.

Tri vrste čepkov, ki jih je napovedal Young, se najbolj vzdražijo pri modri, zeleni oziroma rdeči svetlobi. Rumena luč vzdraži »rdeče« in »zelene« čepke. Enako jih vzdražita rdeča in zelena točka zaslona skupaj, zato vidiš rumeno.

**Akomodacija** je izostritev na različne razdalje. Za pogled na daleč je leča sploščena. Ko pogledaš od blizu, se skrči **ciliarna mišica** okoli leče, leča se izboči in svetlobo lomi močneje. Kako močno leča lomi, merimo z **lomnostjo** $D$ v **dioptrijah** ($1\,\mathrm{dpt} = 1\,\mathrm{m^{-1}}$). Oko, ki je izostreno na daleč, mora za predmet na razdalji $d$ dodati lomnost

$$D = \frac{1}{d}$$

Najmanjša razdalja, na katero oko še izostri, je **bližnja točka**. Pri dvajsetletniku je okoli $10\,\mathrm{cm}$, torej leča doda do $\dfrac{1}{0{,}1\,\mathrm{m}} = 10\,\mathrm{dpt}$. S starostjo leča otrdi in bližnja točka se oddalji.

**3. Uho.** Zvok gre skozi tri dele ušesa:

1. **zunanje uho**: uhelj ga ujame, sluhovod vodi do **bobniča**, ki zaniha;
2. **srednje uho**: tri **slušne koščice** (kladivce, nakovalce, stremence) prenesejo nihanje na **ovalno okence**; **Evstahijeva cev** povezuje srednje uho z žrelom in izenači tlak na obeh straneh bobniča;
3. **notranje uho**: v **polžu** zaniha tekočina in upogne dlačice čutnic v **Cortijevem organu**; čutnice vzdražijo vlakna **slušnega živca**.

Človek sliši od okoli $20\,\mathrm{Hz}$ do $20\,\mathrm{kHz}$; visoke tone zaznajo čutnice na začetku polža, nizke na koncu.

V notranjem ušesu je tudi **ravnotežni organ**. Trije **polkrožni kanali** v treh ravninah zaznajo vrtenje glave, ker tekočina v njih zaostaja in upogne dlačice čutnic. **Mešiček** in **vrečica** zaznata lego glave in pospešek, saj na čutnice pritiskajo drobni kristali, **otoliti**.

**4. Zaznavanje v možganih.** Vsi živci prinašajo enake akcijske potenciale. Kaj zaznaš, odloči **mesto v skorji**, kamor signal pride: vid v zatilnem režnju, sluh v senčnem, dotik v temenskem. Možgani sliko obrnejo pokonci, iz slik obeh očes ocenijo globino in zapolnijo slepo pego. Ker sliko razlagajo po izkušnjah, nas optične prevare zavedejo.

:::premisli
Če zapreš oko in s prstom rahlo pritisneš ob rob veke, zagledaš svetlo liso. Zakaj zaznaš svetlobo in ne pritiska?
---
Pritisk vzdraži čutnice v mrežnici, te pa sprožijo akcijske potenciale v vidnem živcu. Ti pridejo v vidno skorjo v zatilnem režnju, ki vsak signal razloži kot svetlobo. Zaznava je odvisna od tega, kam signal pride, ne od tega, kaj ga je sprožilo.
:::

**5. Čutila drugih živali.** Mnoge živali zaznajo dražljaje, ki jih mi ne:

| žival | čutilo | kaj zazna |
|---|---|---|
| čebela | sestavljeno oko iz omatidijev | tudi ultravijolično svetlobo |
| klopotača | jamice s termoreceptorji med očesom in nosnico | infrardeče sevanje toplega plena |
| netopir | uho, oglašanje | odmev ultrazvoka (eholokacija) |
| ribe | pobočnica | tokove in tlačne valove v vodi |
| morski pes | Lorenzinijeve ampule | šibko električno polje plena |

Pes sliši tudi tone nad $20\,\mathrm{kHz}$. Vsaka vrsta zaznava tisti del okolja, ki je pomemben za njeno preživetje.

**6. Evolucija očesa.** Charles Darwin je v knjigi *O nastanku vrst* priznal, da se zdi nemogoče, da bi tako popolno oko nastalo postopoma. Nato je pokazal, da pri današnjih živalih najdemo vmesne stopnje, ki vsaka koristi svojemu nosilcu:

1. **svetločutna pega**: plast čutnic na površini loči svetlo od temnega;
2. **čašasto oko**: pega se ugrezne v jamico, zato žival ugotovi tudi smer svetlobe (planarija);
3. **oko z ozko odprtino**: jamica je globoka, odprtina majhna, nastane šibka slika (navtilus);
4. **oko z lečo**: leča zbere veliko svetlobe v ostro sliko (vretenčarji, glavonožci).

Oko hobotnice je podobno našemu, a je nastalo neodvisno; njene čutnice so obrnjene proti svetlobi. Pri nas živčna vlakna potekajo pred čutnicami in morajo na enem mestu skozi mrežnico ven, zato imamo slepo pego; pri hobotnici izstopajo za čutnicami, zato je nima. Žuželke so razvile drugo rešitev, sestavljeno oko.

## Rešeni primeri

### Primer 1: zrela breskev

V trgovini preverjaš, ali je breskev zrela. Ob rahlem stisku receptor za pritisk v prstu pošlje $15$ impulzov v $0{,}5\,\mathrm{s}$, ob močnem $60$ v enakem času. Kolikšni sta frekvenci in kolikokrat je druga večja?

**Podatki:** $N_1 = 15$, $N_2 = 60$, $t = 0{,}5\,\mathrm{s}$
**Iščemo:** frekvenci $f_1$, $f_2$ in razmerje $\dfrac{f_2}{f_1}$

:::formula
$f = \dfrac{N}{t}$
:::

**Rešitev:**

1. Rahel stisk: $f_1 = \dfrac{15}{0{,}5\,\mathrm{s}} = 30\,\mathrm{Hz}$.
2. Močan stisk: $f_2 = \dfrac{60}{0{,}5\,\mathrm{s}} = 120\,\mathrm{Hz}$.
3. Razmerje: $\dfrac{120\,\mathrm{Hz}}{30\,\mathrm{Hz}} = 4$.
4. Odgovor: frekvenci sta $30\,\mathrm{Hz}$ in $120\,\mathrm{Hz}$; pri močnem stisku pride štirikrat več impulzov v sekundi, vsak pa je enako velik.

### Primer 2: zakaj srednje uho ojača zvok

Tekočino v polžu je težje zanihati kot zrak. Bobnič ima uporabno površino okoli $55\,\mathrm{mm^2}$, ovalno okence okoli $3{,}2\,\mathrm{mm^2}$. Koščice prenesejo silo z velike na majhno površino, zato tlak naraste v razmerju površin; kot vzvod silo še povečajo $1{,}3$-krat. Kolikokrat je tlak na ovalnem okencu večji kot na bobniču?

**Podatki:** $S_\mathrm{b} = 55\,\mathrm{mm^2}$, $S_\mathrm{o} = 3{,}2\,\mathrm{mm^2}$, $r = 1{,}3$
**Iščemo:** skupno ojačitev tlaka $K$

:::formula
$k = \dfrac{S_\mathrm{b}}{S_\mathrm{o}}$ in $K = k \cdot r$
:::

**Rešitev:**

1. Ista sila na manjši površini da večji tlak: $k = \dfrac{55\,\mathrm{mm^2}}{3{,}2\,\mathrm{mm^2}} \approx 17{,}2$.
2. Vzvod koščic doda svoje: $K = 17{,}2 \cdot 1{,}3 \approx 22{,}4$.
3. Odgovor: tlak na ovalnem okencu je okoli $22$-krat večji; brez tega bi se večina zvoka od tekočine odbila.

### Primer 3: očala za branje (zdaj ti)

Babica v drogeriji izbira očala za branje; na stojalu so od $+1{,}0\,\mathrm{dpt}$ do $+3{,}5\,\mathrm{dpt}$ v korakih po $0{,}5\,\mathrm{dpt}$. Na daleč vidi dobro, njena bližnja točka pa je $1{,}0\,\mathrm{m}$. Cene želi brati na $25\,\mathrm{cm}$. Katera očala naj vzame?

**Podatki:** $d = 25\,\mathrm{cm} = 0{,}25\,\mathrm{m}$, bližnja točka $d_\mathrm{b} = 1{,}0\,\mathrm{m}$, očala od $+1{,}0\,\mathrm{dpt}$ do $+3{,}5\,\mathrm{dpt}$
**Iščemo:** lomnost očal $D_\mathrm{o}$

:::formula
$D_\mathrm{p} = \dfrac{1}{d}$, $D_\mathrm{a} = \dfrac{1}{d_\mathrm{b}}$, $D_\mathrm{o} = D_\mathrm{p} - D_\mathrm{a}$
:::

**Rešitev:**

1. Za branje na $0{,}25\,\mathrm{m}$ mora oko dodati $D_\mathrm{p} = \dfrac{1}{0{,}25\,\mathrm{m}} = 4\,\mathrm{dpt}$.
2. Njena leča zmore le še toliko, kot ustreza bližnji točki: $D_\mathrm{a} = \dfrac{1}{1{,}0\,\mathrm{m}} = 1\,\mathrm{dpt}$.
3. Razliko morajo dodati očala. Izračunaj jo sam in izberi očala s stojala.

:::premisli
Kolikšna je lomnost očal in zakaj jih babica potrebuje, čeprav na daleč vidi dobro?
---
$D_\mathrm{o} = 4\,\mathrm{dpt} - 1\,\mathrm{dpt} = 3\,\mathrm{dpt}$, torej vzame očala $+3{,}0\,\mathrm{dpt}$. Na daleč leča ne rabi dodatne lomnosti, za bližino pa se otrdela leča ne more več dovolj izbočiti.
:::

## Pogoste napake

- **Večji dražljaj, večji impulz?** Ne. Akcijski potencial je vedno enako velik. Močnejši dražljaj pomeni več impulzov v sekundi in več vzdraženih čutnic.
- **»Vidimo z očmi.«** Oko svetlobo le pretvori v akcijske potenciale. Sliko, barve in globino sestavijo možgani; slika na mrežnici je celo obrnjena.
- **Paličice in čepki zamenjani.** Ker so čepki redkejši, jih imajo nekateri za »nočne«. Obratno je: paličice delujejo v mraku, a barv ne ločijo; čepki ločijo barve pri močnejši svetlobi.
- **»Svetlobo lomi samo leča in starejšim se oko skrajša.«** Največ lomi roženica, leča lomnost prilagaja. Pri starejših leča otrdi, zato ne vidijo od blizu.
- **»Polkrožni kanali so del sluha.«** Zaznavajo vrtenje glave; zvok zaznajo čutnice v polžu.

## Povzetek

- Čutnica pretvori primerni dražljaj v receptorski potencial; nad pragom sledijo akcijski potenciali. Moč dražljaja je zapisana v frekvenci $f = \dfrac{N}{t}$. Ob stalnem dražljaju se čutnice prilagodijo.
- Vrste čutnic: foto-, mehano-, kemo-, termoreceptorji in receptorji za bolečino.
- Oko: roženica, šarenica z zenico, leča (akomodacija), steklovina, mrežnica. Paličice za šibko svetlobo, čepki (tri vrste) za barve; v slepi pegi čutnic ni.
- Lomnost v dioptrijah: za razdaljo $d$ mora oko dodati $D = \dfrac{1}{d}$; s starostjo leča otrdi in bližnja točka se oddalji.
- Uho: bobnič, slušne koščice (tlak okoli $22$-krat), ovalno okence, polž s Cortijevim organom. Ravnotežje: polkrožni kanali, mešiček in vrečica.
- Zaznava nastane v skorji; kaj zaznamo, določi mesto, kamor signal pride.
- Druge živali zaznajo UV (čebela), IR (kača), ultrazvok (netopir), električno polje (morski pes).
- Oko je nastalo postopoma (pega, čaša, ozka odprtina, leča); vsaka stopnja je koristna.

## Drugače: Z analogijo

Predstavljaj si trgovino z več blagajnami. Na vsaki je čitalnik, ki prebere črtno kodo in pošlje v računalnik le številke. Računalnik ne vidi jabolk ali mleka, vidi samo številke in podatek, s katere blagajne so prišle.

- **Čitalnik** je čutnica: različne izdelke (dražljaje) pretvori v isto vrsto signala.
- **Številke na kablu** so akcijski potenciali: vsi so si enaki.
- **Računalnik** je skorja: pomen signalu da glede na to, od kod pride.
- **Hitrost piskanja** je frekvenca: več izdelkov v minuti pomeni več piskov, ne glasnejših.

Meja analogije: čutnica ne prebere celega »izdelka«, le eno lastnost, npr. svetlobo ene barve. Celoto sestavijo možgani.

## Drugače: Iz vsakdanjega življenja

- **Ko iz sončne ulice vstopiš v temen kino**, nekaj minut ne vidiš ničesar. Paličice se morajo šele prilagoditi na temo.
- **Majica, ki je pod lučmi v trgovini modra**, je zunaj morda vijoličasta: luči oddajajo drugačno mešanico barv, čepki dobijo drugačno razmerje.
- **Ko se letalo spušča**, ti zamaši ušesa. Tlak v srednjem ušesu je drugačen kot zunaj; ko pogoltneš, Evstahijeva cev tlak izenači.
- **Pri zamašenem nosu** hrana nima okusa, ker večino »okusa« zaznamo z vohom.

## Preveri se

? Tri čutnice so si sorodne, ena ne sodi zraven. Katera?
- čutnice v polžu
~ Te zaznajo nihanje tekočine, mehanski dražljaj.
- čutnice v polkrožnih kanalih
~ Te zaznajo premik tekočine ob vrtenju glave, mehanski dražljaj.
- Pacinijeva telesca v koži
~ Ta zaznajo pritisk in tresljaje, so mehanoreceptorji.
+ čepki v mrežnici
> Čepki so fotoreceptorji, zaznajo svetlobo. Ostali trije so mehanoreceptorji.

? Ko s prstom podrsaš po žametni blazini na polici, receptor za dotik pošlje $45$ impulzov v $0{,}3\,\mathrm{s}$. Kolikšna je frekvenca impulzov?
- $13{,}5\,\mathrm{Hz}$
~ To je $N \cdot t$. Frekvenca je število impulzov, deljeno s časom.
- $45\,\mathrm{Hz}$
~ $45$ impulzov je prišlo v $0{,}3\,\mathrm{s}$, ne v eni sekundi. Deli s časom.
+ $150\,\mathrm{Hz}$
- $0{,}0067\,\mathrm{Hz}$
~ To je $\dfrac{t}{N}$, deljenje v obratni smeri: čas med impulzi, ne frekvenca.
> $f = \dfrac{N}{t} = \dfrac{45}{0{,}3\,\mathrm{s}} = 150\,\mathrm{Hz}$.

? Zvečer na parkirišču pred trgovino ne ločiš barv avtomobilov, oblike pa vidiš. Zakaj?
- Paličice ločijo barve, a potrebujejo močno svetlobo.
~ Zamenjal si vlogi: barve ločijo čepki, paličice so občutljive na šibko svetlobo.
- Zenica se v temi zoži, zato do mrežnice pride premalo svetlobe.
~ V temi se zenica razširi, da pride noter čim več svetlobe.
+ V šibki svetlobi delujejo le paličice, ki barv ne ločijo.
- Čepki so samo na robu mrežnice, kamor v mraku ne pade slika.
~ Čepkov je največ v rumeni pegi, v sredini mrežnice.
> Čepki potrebujejo več svetlobe. V mraku delajo le paličice, ki dajo sliko brez barv.

? Otrok se na vrtiljaku pred trgovino hitro vrti, nato se vrtiljak v hipu ustavi. Otroku se še nekaj sekund zdi, da se vrti. Kaj to povzroči?
- Tekočina v polžu še niha in draži čutnice v Cortijevem organu.
~ Polž je del sluha in zaznava zvok. Vrtenje glave zaznajo polkrožni kanali.
+ Tekočina v polkrožnih kanalih se še giblje in upogiba dlačice čutnic.
- Otoliti v mešičku in vrečici pritiskajo na čutnice, ker je glava nagnjena.
~ Otoliti sporočajo lego glave, ta pa je pokonci. Vrtenje zaznajo polkrožni kanali.
- Bobnič še niha in slušne koščice prenašajo nihanje naprej.
~ Bobnič in koščice prenašajo zvok; z zaznavanjem vrtenja nimajo opravka.
> Ko se glava ustavi, se tekočina v polkrožnih kanalih zaradi vztrajnosti še giblje in upogiba dlačice. Čutnice zato še pošiljajo signal »vrtenje«.

? V trgovini za male živali prodajajo piščalko za pse s frekvenco $25\,\mathrm{kHz}$. Lastnik zapiska in ne sliši ničesar, pes pa priteče. Zakaj?
+ Človek sliši do okoli $20\,\mathrm{kHz}$, pes tudi višje tone.
- Piščalka je pretiha, pes pa ima večje uhlje.
~ Ne gre za glasnost, ampak za frekvenco nad mejo človekovega sluha.
- Pes piščalko zavoha, ne sliši.
~ Piščalka oddaja zvok, ne vonja.
- Človekov bobnič je pretrd, da bi zanihal.
~ Bobnič zaniha, a čutnice v polžu tako visokih tonov ne zaznajo.
> $25\,\mathrm{kHz}$ je nad mejo človekovega sluha (ultrazvok), pes pa ga še sliši.

<<RACUN
vrednost: 15/0.5 | 30
vrednost: 60/0.5 | 120
vrednost: 120/30 | 4
vrednost: 55/3.2 | 17.2
vrednost: 17.2*1.3 | 22.4
vrednost: 1/0.25 | 4
vrednost: 1/1.0 | 1
vrednost: 4-1 | 3
vrednost: 1/0.1 | 10
vrednost: 45/0.3 | 150
vrednost: 120/6 | 20
enote: 25*cm | 0.25*m
>>

:::simboli
f | frekvenca impulzov | f = \dfrac{N}{t} | Hz | število impulzov na sekundo
N | število impulzov | | –
t | čas štetja impulzov | | s
f_1, f_2 | frekvenca pri rahlem in močnem stisku | | Hz
N_1, N_2 | število impulzov pri rahlem in močnem stisku | | –
S_\mathrm{b} | površina bobniča | | mm^2
S_\mathrm{o} | površina ovalnega okenca | | mm^2
k | ojačitev zaradi razmerja površin | k = \dfrac{S_\mathrm{b}}{S_\mathrm{o}} | –
r | ojačitev zaradi vzvoda koščic | | –
K | skupna ojačitev tlaka | K = k \cdot r | –
D | lomnost, ki jo mora oko dodati | D = \dfrac{1}{d} | dpt | $1\,\mathrm{dpt} = 1\,\mathrm{m^{-1}}$
d | razdalja predmeta | | m
d_\mathrm{b} | bližnja točka | | m
D_\mathrm{p} | potrebna lomnost za branje | D_\mathrm{p} = \dfrac{1}{d} | dpt
D_\mathrm{a} | lomnost, ki jo leča še doda | D_\mathrm{a} = \dfrac{1}{d_\mathrm{b}} | dpt
D_\mathrm{o} | lomnost očal | D_\mathrm{o} = D_\mathrm{p} - D_\mathrm{a} | dpt
:::
