---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Lara plava $200\,\mathrm{m}$ prosto za klub. Na zadnji dolžini ji vedno zmanjka zraka, zato začne zajemati zrak čisto plitvo in na vsak zamah. Trener ji reče: »Dihaj redkeje, a globlje.« Prijateljica iz ekipe se ne strinja: »Če vdihneš pogosteje, dobiš več zraka. Zrak je zrak.«

Lara mora pred državnim prvenstvom izbrati, komu bo verjela. Odgovor ni stvar okusa, ampak računa in zgradbe pljuč. Ko ga boš razumel, boš vedel tudi, zakaj se na višinskih pripravah zadihaš hitreje, zakaj kadilci težko tečejo in kako dihajo ribe.

## Razlaga

**Larin primer najprej.** Pri vsakem vdihu vdihneš določeno prostornino zraka. To je **dihalna prostornina** $V_\mathrm{d}$; v mirovanju je okoli $0{,}5\,\mathrm{L}$. Število vdihov na minuto je **frekvenca dihanja** $f$. Njun zmnožek je **minutna ventilacija**, prostornina zraka, ki jo vdihneš v eni minuti:

$$V_\mathrm{min} = f \cdot V_\mathrm{d}$$

Lara oba načina najprej preizkusi pri lahkotnem plavanju:

- plitvo in pogosto: $f = 30$ na minuto, $V_\mathrm{d} = 0{,}5\,\mathrm{L}$, torej $V_\mathrm{min} = 30 \cdot 0{,}5 = 15\,\mathrm{L/min}$;
- globoko in redkeje: $f = 15$ na minuto, $V_\mathrm{d} = 1\,\mathrm{L}$, torej $V_\mathrm{min} = 15 \cdot 1 = 15\,\mathrm{L/min}$.

Prijateljica bi rekla: izenačeno. A zadnji del vsakega vdiha ostane v nosu, žrelu, sapniku in sapnicah. Tam ni izmenjave plinov. Ta prostornina je **mrtvi prostor** $V_\mathrm{mp}$, okoli $0{,}15\,\mathrm{L}$. Do pljučnih mehurčkov pride le razlika $V_\mathrm{d} - V_\mathrm{mp}$ pri vsakem vdihu. To je **ventilacija pljučnih mehurčkov**:

$$V_\mathrm{A} = f \cdot (V_\mathrm{d} - V_\mathrm{mp})$$

- plitvo: $V_\mathrm{A} = 30 \cdot 0{,}35 = 10{,}5\,\mathrm{L/min}$;
- globoko: $V_\mathrm{A} = 15 \cdot 0{,}85 = 12{,}75\,\mathrm{L/min}$.

:::risba stolpci
opis: Stolpca kažeta ventilacijo pljučnih mehurčkov v litrih na minuto. Plitvo in pogosto dihanje: 10,5. Globoko in redkeje: 12,75. Minutna ventilacija je pri obeh 15 litrov na minuto.
podnapis: Enaka minutna ventilacija, različno svežega zraka v mehurčkih
os: L/min v mehurčkih
korak: 5
stolpec: plitvo in pogosto | 10,5
stolpec: globoko in redkeje | 12,75
:::

Trener ima prav. Pri globokem dihanju gre manjši delež vsakega vdiha v mrtvi prostor, zato v mehurčke pride več svežega zraka.

:::premisli
Kaj bi se zgodilo, če bi Lara v paniki dihala $60$-krat na minuto po samo $0{,}2\,\mathrm{L}$? Napovej, preden računaš.
---
Minutna ventilacija bi bila $12\,\mathrm{L/min}$, kar ni zelo malo. A v mehurčke bi prišlo le $60 \cdot 0{,}05 = 3\,\mathrm{L/min}$. Skoraj ves zrak bi le nihal sem in tja po mrtvem prostoru.
:::

**Kako zrak pride v pljuča.** Izmenjavi zraka v pljučih rečemo **ventilacija**. Pljuča nimajo mišic, ki bi jih raztegnile, in se sama ne napihnejo. Pri vdihu se **prepona**, mišica pod pljuči, skrči in splošči. Zunanje medrebrne mišice dvignejo rebra. Prostornina prsne votline se poveča, pljuča se raztegnejo z njo, tlak v njih pade pod zunanji zračni tlak in zrak vdre. Pri mirnem izdihu se mišice le sprostijo; prožna pljuča se skrčijo, tlak naraste nad zunanjega in zrak izstopi. Pri naporu, na primer pri Larinem šprintu, izdih pospešijo notranje medrebrne in trebušne mišice.

**Pot zraka.** Nosna votlina zrak ogreje, navlaži in očisti. Sledijo žrelo, grlo s poklopcem, ki ob požiranju zapre sapnik, nato **sapnik**, ki ga odprtega držijo hrustančni obročki. Sapnik se razcepi v dve **sapnici**, ti pa se razvejita v vse tanjše **bronhiole**. Sluz in migetalke na stenah lovijo prah in bakterije in jih pomikajo navzgor. Na koncu najtanjših bronhiolov so **pljučni mehurčki** (alveoli).

V simulaciji spodaj »3D: Pljuča« vklopi »Prerez« in sledi sapniku do sapnic (v modelu »Bronhiji«) in njihovih vej. V simulaciji »3D: Pljučni mešički« (mešiček je drugo ime za mehurček) poišči žilo, po kateri kri priteče do mehurčkov, in žilo, po kateri odteče.

**Izmenjava plinov z difuzijo.** Plin v mešanici ima svoj **delni tlak**: tisti del skupnega tlaka, ki pripada temu plinu. Kisika je v zraku $21\,\%$, zato je njegov delni tlak $21\,\%$ zračnega tlaka. Plin difundira tja, kjer je njegov delni tlak nižji. Celice ne porabljajo energije, da bi ga črpale.

| Plin | V mehurčku | V krvi, ki priteče v pljuča | Smer difuzije |
|---|---|---|---|
| kisik | $13{,}3\,\mathrm{kPa}$ | $5{,}3\,\mathrm{kPa}$ | iz mehurčka v kri |
| ogljikov dioksid | $5{,}3\,\mathrm{kPa}$ | $6{,}1\,\mathrm{kPa}$ | iz krvi v mehurček |

V mehurčku je delni tlak kisika nižji kot v zunanjem zraku (tam okoli $21\,\mathrm{kPa}$), ker se svež zrak tam meša z zrakom, ki je ostal od prejšnjega izdiha, kri pa kisik sproti odnaša.

Ogljikov dioksid nastaja v celicah pri celičnem dihanju, s krvjo pripotuje v pljuča in ga izdihnemo. Kisik se v krvi veže na hemoglobin v rdečih krvničkah in potuje do celic.

**Zakaj so pljuča narejena iz mehurčkov.** Difuzija je hitrejša, če je površina $A$ velika, razlika delnih tlakov $\Delta p$ velika in pregrada debeline $d$ tanka:

$$J \propto \frac{A \cdot \Delta p}{d}$$

Tu je $J$ hitrost difuzije (koliko plina preide v sekundi). Pljuča imajo okoli $300$ milijonov mehurčkov s skupno površino okoli $70\,\mathrm{m^2}$, skoraj kot pol odbojkarskega igrišča. Steno mehurčka in kapilare sestavlja le po en sloj ploščatih celic, skupaj okoli $0{,}5\,\mathrm{\mu m}$. Površina je vlažna, da se plini raztopijo. Razliko delnih tlakov ohranjata ventilacija, ki prinaša svež zrak, in kri, ki kisik sproti odnaša.

**Škrge in vzdušnice.** Ribe dihajo s **škrgami**: tankimi, s kapilarami prepredenimi škržnimi lističi. Voda ima v enaki prostornini okoli $30$-krat manj kisika kot zrak, zato škrge izkoristijo **protitok**: kri v lističih teče v nasprotni smeri kot voda. Tako ima voda ob vsej dolžini lističa malo več kisika kot kri in difuzija ne zastane.

Žuželke imajo **vzdušnice** (traheje), sistem razvejanih cevk, ki se odpirajo na površju z **dihalnicami**. Kisik po njih pride naravnost do celic, brez krvi. Dvoživke dihajo s pljuči in s kožo, deževnik samo s kožo, zato morajo imeti vlažno kožo. V simulaciji spodaj »Dihalni organi živali« razvrsti živali po dihalnih organih. Opazi, da so vsi dihalni organi tanki, vlažni in z veliko površino.

:::premisli
Riba na kopnem se zaduši, čeprav je v zraku veliko več kisika kot v vodi. Zakaj?
---
Brez vode, ki jih nosi, se tanki škržni lističi zlepijo in posušijo. Površina za difuzijo se skrči na majhen del, suha površina pa plinov ne raztaplja.
:::

**Bolezni dihal.** Pri **astmi** se bronhioli zaradi vnetja in krča mišic zožijo, zato pride v mehurčke manj zraka. Pri **pljučnici** mehurčke zalije tekočina; pregrada postane debelejša. Pri **pljučnem emfizemu**, najpogosteje zaradi kajenja, se stene mehurčkov trgajo in zlivajo v večje mehove, zato se površina zmanjša. Kajenje ohromi migetalke in povzroča kronični bronhitis in raka pljuč. Okužbe dihal, kot so prehlad, gripa ali tuberkuloza, povzročajo virusi in bakterije.

## Rešeni primeri

### Primer 1: košarkar v mirovanju in na tekmi

Košarkar v mirovanju vdihne $12$-krat na minuto po $0{,}5\,\mathrm{L}$. V zadnji četrtini tekme vdihne $40$-krat na minuto po $2{,}5\,\mathrm{L}$. Kolikšna je minutna ventilacija v obeh primerih in kolikokrat se poveča?

**Podatki:** mirovanje $f_1 = 12\,\mathrm{min^{-1}}$, $V_\mathrm{d1} = 0{,}5\,\mathrm{L}$; tekma $f_2 = 40\,\mathrm{min^{-1}}$, $V_\mathrm{d2} = 2{,}5\,\mathrm{L}$
**Iščemo:** $V_\mathrm{min}$ v obeh primerih in njuno razmerje

:::formula
$V_\mathrm{min} = f \cdot V_\mathrm{d}$
:::

**Rešitev:**

1. Mirovanje: $V_\mathrm{min,1} = 12 \cdot 0{,}5 = 6\,\mathrm{L/min}$.
2. Tekma: $V_\mathrm{min,2} = 40 \cdot 2{,}5 = 100\,\mathrm{L/min}$.
3. Razmerje: $\dfrac{100}{6} \approx 16{,}7$.
4. Odgovor: minutna ventilacija naraste s $6$ na $100\,\mathrm{L/min}$, okoli $17$-krat. Poveča se tako frekvenca kot globina vdiha.

### Primer 2: nekdanji kapetan z emfizemom

Nekdanji kapetan nogometne ekipe je kadil. Zaradi emfizema se mu je površina mehurčkov zmanjšala s $70\,\mathrm{m^2}$ na $28\,\mathrm{m^2}$. Na kolikšen del prvotne se zmanjša hitrost difuzije kisika, če razlika delnih tlakov in debelina pregrade ostaneta enaki?

**Podatki:** $A_1 = 70\,\mathrm{m^2}$, $A_2 = 28\,\mathrm{m^2}$; $\Delta p$ in $d$ se ne spremenita
**Iščemo:** razmerje $\dfrac{J_2}{J_1}$

:::formula
Pri enakih $\Delta p$ in $d$ je hitrost difuzije sorazmerna s površino: $\dfrac{J_2}{J_1} = \dfrac{A_2}{A_1}$
:::

**Rešitev:**

1. $\Delta p$ in $d$ sta enaka, zato se v razmerju krajšata.
2. $\dfrac{J_2}{J_1} = \dfrac{28}{70} = 0{,}4$.
3. Odgovor: v sekundi preide le $40\,\%$ toliko kisika kot prej. Zato se pri teku zadiha že po nekaj korakih, čeprav vdihuje enak zrak.

### Primer 3: višinske priprave

Lara gre na višinske priprave na okoli $2000\,\mathrm{m}$, kjer je zračni tlak $80\,\mathrm{kPa}$; doma ob morju je $101{,}3\,\mathrm{kPa}$. Kisika je v zraku povsod $21\,\%$. Kolikšen je delni tlak kisika doma in na višini? Doma v mirovanju vdihne $6\,\mathrm{L}$ zraka na minuto. Koliko zraka na minuto mora vdihniti na višini, da dobi enako količino kisika?

**Podatki:** $p_1 = 101{,}3\,\mathrm{kPa}$, $p_2 = 80\,\mathrm{kPa}$, delež kisika $21\,\%$, $V_1 = 6\,\mathrm{L/min}$
**Iščemo:** delna tlaka kisika in minutno ventilacijo $V_2$ na višini

:::formula
$p_{\mathrm{O_2}} = 0{,}21 \cdot p$; količina kisika v litru zraka je sorazmerna s tlakom, zato $V_2 = V_1 \cdot \dfrac{p_1}{p_2}$
:::

**Rešitev:**

1. Doma: $p_{\mathrm{O_2}} = 0{,}21 \cdot 101{,}3 \approx 21{,}3\,\mathrm{kPa}$.
2. Na višini: $p_{\mathrm{O_2}} = 0{,}21 \cdot 80 = 16{,}8\,\mathrm{kPa}$. Delež kisika je enak, a zračni tlak je za okoli $21\,\%$ nižji, zato je tudi kisika v vsakem litru zraka toliko manj. (Da sta oba odstotka $21$, je naključje.)
3. Za enako količino kisika mora vdihniti več zraka: $V_2 = 6 \cdot \dfrac{101{,}3}{80} \approx 7{,}6\,\mathrm{L/min}$.
4. Odgovor: delni tlak kisika pade z $21{,}3$ na $16{,}8\,\mathrm{kPa}$, zato mora Lara na višini vdihniti okoli $7{,}6\,\mathrm{L}$ zraka na minuto. Zato se tam zadiha hitreje.

### Primer 4: zdaj ti

Potapljač z dihalko diha $20$-krat na minuto po $0{,}6\,\mathrm{L}$. Njegov mrtvi prostor je $0{,}15\,\mathrm{L}$, dihalka doda še $0{,}15\,\mathrm{L}$. Koliko svežega zraka pride v mehurčke brez dihalke in koliko z njo?

**Podatki:** $f = 20\,\mathrm{min^{-1}}$, $V_\mathrm{d} = 0{,}6\,\mathrm{L}$, mrtvi prostor $0{,}15\,\mathrm{L}$, dihalka $0{,}15\,\mathrm{L}$
**Iščemo:** $V_\mathrm{A}$ brez dihalke in z njo

:::formula
$V_\mathrm{A} = f \cdot (V_\mathrm{d} - V_\mathrm{mp})$
:::

**Rešitev:**

1. Brez dihalke: $V_\mathrm{A} = 20 \cdot 0{,}45 = 9\,\mathrm{L/min}$.
2. Dihalka je podaljšek dihalnih poti, zato se prišteje mrtvemu prostoru: $V_\mathrm{mp} = 0{,}15 + 0{,}15 = 0{,}3\,\mathrm{L}$.
3. Izračunaj $V_\mathrm{A}$ z dihalko in premisli, kako naj potapljač diha.

:::premisli
Koliko je $V_\mathrm{A}$ z dihalko in kaj mora potapljač spremeniti?
---
$V_\mathrm{A} = 20 \cdot 0{,}3 = 6\,\mathrm{L/min}$, za tretjino manj kot brez dihalke. Dihati mora globlje, ker se tako mrtvi prostor manj pozna.
:::

## Pogoste napake

- **»Pogostejše dihanje je vedno boljše.«** Pri vsakem vdihu gre okoli $0{,}15\,\mathrm{L}$ v mrtvi prostor. Pri plitkem dihanju je to velik del vdiha. Pravilno: šteje $V_\mathrm{A} = f \cdot (V_\mathrm{d} - V_\mathrm{mp})$, ne le $f$.
- **Mrtvi prostor odšteješ samo enkrat.** Kdor izračuna $V_\mathrm{min}$ in od njega odšteje $0{,}15\,\mathrm{L}$, pozabi, da se mrtvi prostor napolni pri vsakem vdihu. Odšteješ ga od $V_\mathrm{d}$, šele nato množiš s $f$.
- **»Pljuča sama vsrkajo zrak.«** Pljuča nimajo mišic, ki bi jih raztegnile. Prepona in medrebrne mišice povečajo prostornino prsne votline, tlak pade in zrak vdre zaradi razlike tlakov.
- **»Kri kisik aktivno črpa iz mehurčkov.«** Kisik preide z difuzijo, ker je njegov delni tlak v mehurčku večji kot v krvi. Celice za to ne porabijo energije.
- **»V pljučih se kisik spremeni v ogljikov dioksid.«** Ogljikov dioksid nastane v celicah pri celičnem dihanju. Izdihani zrak vsebuje še okoli $16\,\%$ kisika.

## Povzetek

- Ventilacija: pri vdihu se prepona in zunanje medrebrne mišice skrčijo, prostornina prsne votline naraste, tlak pade, zrak vdre. Mirni izdih je pasiven.
- $V_\mathrm{min} = f \cdot V_\mathrm{d}$; do mehurčkov pride $V_\mathrm{A} = f \cdot (V_\mathrm{d} - V_\mathrm{mp})$, mrtvi prostor je okoli $0{,}15\,\mathrm{L}$. Globlje dihanje je učinkovitejše od plitkega.
- Pot zraka: nos, žrelo, grlo, sapnik, sapnici, bronhioli, pljučni mehurčki.
- Plini se izmenjujejo z difuzijo od višjega k nižjemu delnemu tlaku. Hitrost: $J \propto \dfrac{A \cdot \Delta p}{d}$. Mehurčki dajo okoli $70\,\mathrm{m^2}$ površine in tanko, vlažno pregrado.
- Škrge izkoriščajo protitok vode in krvi; vzdušnice žuželk vodijo zrak naravnost do celic.
- Bolezni: astma zoži bronhiole, pljučnica odebeli pregrado, emfizem zmanjša površino; kajenje škodi migetalkam in povzroča raka.

## Drugače: Z analogijo

- **Ventilacija kot brizga.** Zapri konec brizge s prstom in povleci bat: prostornina se poveča, tlak v brizgi pade. Ko prst odmakneš, zrak vdre. Bat je prepona, brizga prsna votlina. Pljuča bata ne vlečejo, zrak potisne zunanji tlak.
- **Mrtvi prostor kot dolga slamica.** Če piješ skozi zelo dolgo slamico in srkaš le malo, sok sploh ne pride do ust. Pri plitkem vdihu je enako: svež zrak napolni le cevi.
- **Protitok kot dva tekoča trakova.** Po enem se v eno smer peljejo koši, polni žog (voda s kisikom), po drugem v nasprotno smer prazni koši (kri). Vsak prazen koš na poti sreča vse bolj polne koše, zato lahko na vsakem mestu prejme še kakšno žogo. Če bi trakova tekla v isto smer, bi se koša hitro izenačila pri polovici in podajanje bi se ustavilo.

## Drugače: Bolj natančno

Zvezo $J \propto \dfrac{A \cdot \Delta p}{d}$ imenujemo Fickov zakon difuzije. Zapis kaže, da lahko telo izmenjavo poveča na tri načine: več površine (razvejana pljuča, škržni lističi), večja razlika delnih tlakov (ventilacija in pretok krvi) in tanjša pregrada.

Dihanje uravnava dihalni center v podaljšani hrbtenjači. Ne odziva se toliko na pomanjkanje kisika, ampak predvsem na preveč ogljikovega dioksida v krvi. Zato je hiperventilacija pred potopom na dah nevarna: potapljač izdiha veliko ogljikovega dioksida, zato pod vodo dolgo ne čuti potrebe po dihanju. Kisik medtem pade tako nizko, da lahko izgubi zavest, še preden ga dihalni center opozori.

Ptice imajo poleg pljuč **zračne vreče**. Zrak skozi pljuča teče v eni smeri, tudi med izdihom, zato je ob kapilarah ves čas svež zrak in se ne meša s starim. Tako lahko ptice letijo tudi na višinah, kjer človek komaj diha. Ribe s protitokom iz vode izkoristijo do okoli $80\,\%$ kisika, človek iz vdihanega zraka le okoli četrtino.

## Preveri se

? Katera žival ne sodi zraven, ker kisika do celic ne prenaša s krvjo?
- postrv
~ Postrv kisik sprejme v škrgah, do celic ga nato prenese kri.
- žaba
~ Žaba diha s pljuči in s kožo, a kisik v obeh primerih odnese kri.
+ kobilica
- deževnik
~ Deževnik diha skozi kožo, kisik pa nato po telesu raznaša kri.
> Kobilica ima vzdušnice, cevke, ki vodijo zrak naravnost do celic. Kri pri žuželkah kisika skoraj ne prenaša.

? Plavalec v mirovanju vdihne $16$-krat na minuto po $0{,}5\,\mathrm{L}$. Kolikšna je njegova minutna ventilacija?
- $16{,}5\,\mathrm{L/min}$
~ Frekvenco in dihalno prostornino si seštel. Minutna ventilacija je njun zmnožek.
+ $8\,\mathrm{L/min}$
- $32\,\mathrm{L/min}$
~ Delil si $16$ z $0{,}5$. Prostornina vsakega vdiha se pomnoži s številom vdihov.
> $V_\mathrm{min} = f \cdot V_\mathrm{d} = 16 \cdot 0{,}5 = 8\,\mathrm{L/min}$.

? Prepona se skrči in splošči. Kaj neposredno sledi?
- Tlak v pljučih naraste in potisne zrak noter.
~ Zrak teče od višjega k nižjemu tlaku. Če bi tlak v pljučih narasel, bi zrak šel ven.
+ Prostornina prsne votline se poveča, tlak v pljučih pade pod zunanji in zrak vdre.
- Pljuča se aktivno raztegnejo in posrkajo zrak.
~ Pljuča nimajo mišic, ki bi jih raztegnile. Raztegnejo se, ker se poveča prostornina prsne votline.
> Krčenje prepone poveča prostornino, zato tlak v pljučih pade pod zračni tlak in zrak vdre.

? Jan in Maja računata ventilacijo mehurčkov pri $f = 16\,\mathrm{min^{-1}}$, $V_\mathrm{d} = 0{,}5\,\mathrm{L}$, $V_\mathrm{mp} = 0{,}15\,\mathrm{L}$. Jan dobi $8 - 0{,}15 = 7{,}85\,\mathrm{L/min}$, Maja $16 \cdot 0{,}35 = 5{,}6\,\mathrm{L/min}$. Kdo ima prav in zakaj?
- Jan, ker je mrtvi prostor en sam in ga odštejemo enkrat.
~ Mrtvi prostor je res en sam, a se z zrakom napolni pri vsakem od $16$ vdihov.
- Nobeden, saj do mehurčkov pride vseh $8\,\mathrm{L/min}$.
~ $8\,\mathrm{L/min}$ je minutna ventilacija. Del vsakega vdiha ostane v dihalnih poteh, kjer ni izmenjave plinov.
+ Maja, ker se mrtvi prostor napolni pri vsakem vdihu.
> Mrtvi prostor se napolni pri vsakem vdihu, zato ga odštejemo od vsakega vdiha: $V_\mathrm{A} = 16 \cdot (0{,}5 - 0{,}15) = 5{,}6\,\mathrm{L/min}$.

? Rokometaš z astmo med tekmo težko diha. Kaj se mu dogaja v pljučih?
- Stene pljučnih mehurčkov se trgajo, zato je površina manjša.
~ To se dogaja pri emfizemu in je trajno. Napad astme mine.
+ Bronhioli se zožijo, zato do mehurčkov pride manj svežega zraka.
- Kri v pljučih ne more več vezati kisika.
~ Kri je pri astmi normalna. Težava je v dihalnih poteh, ki vodijo do mehurčkov.
> Pri astmi se stene bronhiolov vnamejo in mišice v njih skrčijo. Zdravilo iz inhalatorja te mišice sprosti in poti razširi.

<<RACUN
vrednost: 30*0.5 | 15
vrednost: (0.5 - 0.15)*30 | 10.5
vrednost: (1 - 0.15)*15 | 12.75
vrednost: (0.2 - 0.15)*60 | 3
vrednost: 12*0.5 | 6
vrednost: 40*2.5 | 100
vrednost: 100/6 | 16.6667
vrednost: 28/70 | 0.4
vrednost: 0.21*101.3 | 21.273
vrednost: 0.21*80 | 16.8
vrednost: 6*101.3/80 | 7.5975
vrednost: 20*(0.6 - 0.15) | 9
vrednost: 20*(0.6 - 0.3) | 6
vrednost: 16*0.5 | 8
vrednost: 16*(0.5 - 0.15) | 5.6
>>

:::simboli
V_\mathrm{d} | dihalna prostornina (prostornina enega vdiha) | | L
f | frekvenca dihanja | | min^{-1} | število vdihov na minuto
V_\mathrm{min} | minutna ventilacija | V_\mathrm{min} = f \cdot V_\mathrm{d} | L/min
V_\mathrm{mp} | mrtvi prostor | | L | okoli $0{,}15\,\mathrm{L}$
V_\mathrm{A} | ventilacija pljučnih mehurčkov | V_\mathrm{A} = f \cdot (V_\mathrm{d} - V_\mathrm{mp}) | L/min
J | hitrost difuzije | J \propto \dfrac{A \cdot \Delta p}{d} | – | v tej lekciji le kot razmerje
A | površina za izmenjavo plinov | | m^2
\Delta p | razlika delnih tlakov | | kPa
d | debelina pregrade | | \mu m
J_1, J_2 | hitrost difuzije pred boleznijo in po njej | | – | primerjamo le razmerje
A_1, A_2 | površina mehurčkov pred boleznijo in po njej | | m^2
p_{\mathrm{O_2}} | delni tlak kisika | p_{\mathrm{O_2}} = 0{,}21 \cdot p | kPa
p | zračni tlak | | kPa
p_1, p_2 | zračni tlak doma in na višini | | kPa
V_1, V_2 | minutna ventilacija doma in na višini | V_2 = V_1 \cdot \dfrac{p_1}{p_2} | L/min
:::
