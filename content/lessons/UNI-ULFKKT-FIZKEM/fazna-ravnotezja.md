---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

»Infuzijsko raztopino steriliziramo pri $121\,^\circ\mathrm{C}$. Voda vre pri $100\,^\circ\mathrm{C}$, torej je v steklenički med sterilizacijo samo še para,« pred vajami razlaga kolega. Drugi mu ugovarja, da je steklenička po postopku še vedno polna. Kdo ima prav in kaj je v stavku narobe?

Oba govorita o temperaturi, nobeden pa ne omeni **tlaka**. Prav ta odloči, ali je voda pri dani temperaturi tekoča. Farmacevt z njim suši občutljiva cepiva pri $-40\,^\circ\mathrm{C}$, kemik v rotacijskem uparjalniku odstrani topilo, ne da bi uničil izvleček, metalurg pa mora vedeti, zakaj mu iz medenine v vakuumski peči izginja cink. Do konca razlage boš trditev o steklenički ovrgel s številkami.

## Razlaga

### Kaj štejemo za fazo

**Definicija.** Faza je del sistema, ki je povsod enak po kemijski sestavi in fizikalnem stanju ter je od drugih delov ločen z mejo. Deset kock ledu v vodi so dve fazi, ne enajst: vse kocke so ista faza. Plini se pri običajnih tlakih vedno zmešajo v eno samo fazo.

**Definicija.** Število komponent $C$ je najmanjše število neodvisnih snovi, s katerimi opišemo sestavo vseh faz. Pri čisti vodi je $C = 1$, pri raztopini kuhinjske soli $C = 2$.

### Trije poskusi z isto snovjo

Vzemi led pri $-20\,^\circ\mathrm{C}$ in ga počasi segrevaj pri treh različnih stalnih tlakih.

| Tlak | Kaj se zgodi |
|---|---|
| $101\,\mathrm{kPa}$ | tali se pri $0\,^\circ\mathrm{C}$, vre pri $100\,^\circ\mathrm{C}$ |
| $205\,\mathrm{kPa}$ | tali se pri $0\,^\circ\mathrm{C}$, vre pri $121\,^\circ\mathrm{C}$ |
| $0{,}1\,\mathrm{kPa}$ | tekočine ni, pri $-20\,^\circ\mathrm{C}$ led prehaja naravnost v paro |

Tališče se skoraj ne premakne, vrelišče močno. Pod določenim tlakom pa tekočina sploh izgine iz zgodbe. Vse poskuse zberemo na eni sliki, **faznem diagramu**: vsaka točka je par $(T, p)$, področja povedo, katera faza je stabilna.

:::risba graf
opis: Fazni diagram vode. Vodoravno je temperatura od −60 do 160 °C, navpično tlak v kilopascalih v logaritemskem merilu od 0,001 do 1000. Levo zgoraj je led, desno zgoraj voda, spodaj para. Krivulje sublimacije, izparevanja in taljenja se srečajo v trojni točki pri 0,01 °C in 0,61 kPa. Na krivulji izparevanja sta označeni 100 °C pri 101 kPa in 121 °C pri 205 kPa.
x: -60 .. 160 | 20 | T [°C]
y: -3 .. 3 | 1 | p [kPa]
oznake: ne
oznakax: -40 | −40
oznakax: 0 | 0
oznakax: 40 | 40
oznakax: 100 | 100
oznakay: -2 | 0,01
oznakay: -1 | 0,1
oznakay: 1 | 10
oznakay: 2 | 100
oznakay: 3 | 1000
f: -0,2135 - 2669*(1/(x+273,15) - 1/273,16) | oranžna debelo | -60 .. 0
f: -0,2135 - 2262*(1/(x+273,15) - 1/273,16) | modra debelo | 0 .. 150
črta: 0; -0,2135 -> 0; 3 | siva debelo
točka: 0; -0,2135 | trojna točka | pod desno
točka: 100; 2,006 | 100 °C | pod desno
točka: 121; 2,312 | 121 °C | nad levo
napis: -30; 1,5 | LED | sredina
napis: 45; 2 | VODA | sredina
napis: 100; -1,5 | PARA | sredina
podnapis: Voda: tlak je v logaritemskem merilu
:::

### Koliko količin lahko izbiraš

Opazuj zdaj, koliko svobode imaš na različnih mestih slike.

- V področju tekočine lahko malo spremeniš $T$ in $p$, pa ostane tekočina: **dve** prosti izbiri.
- Na krivulji, kjer sta v stiku dve fazi, z izbiro $T$ že določiš $p$: **ena** izbira.
- V trojni točki so hkrati tri faze, temperatura in tlak pa sta natanko določena: **nobene** izbire.

Vsaka dodatna faza ti vzame eno prostost. Vzorec ima ime.

**Izrek (Gibbsovo fazno pravilo).** V sistemu s $C$ komponentami in $P$ fazami v ravnotežju, brez kemijskih reakcij med komponentami in samo s prostorninskim delom, je število prostostnih stopenj

$$F = C - P + 2.$$

**Dokaz.** Stanje opišemo s $T$, $p$ in sestavo vsake faze. Sestavo ene faze poda $C - 1$ množinskih deležev, saj je njihova vsota $1$. Spremenljivk je torej $2 + P(C - 1)$. V ravnotežju ima vsaka komponenta v vseh fazah enak kemijski potencial (to dokažemo v naslednjem razdelku), kar da $P - 1$ enačb na komponento, skupaj $C(P - 1)$. Razlika je

$$2 + P(C - 1) - C(P - 1) = C - P + 2.$$

Če je tlak predpisan, npr. ker je posoda odprta, izgubimo eno izbiro in ostane $C - P + 1$. Zraka nad vzorcem tedaj ne štejemo ne med faze ne med komponente.

### Zakaj meja sploh obstaja

Že veš, da se pri stalnih $T$ in $p$ Gibbsova energija $G$ spontano zmanjšuje. Za čisto snov je kemijski potencial $\mu$ kar Gibbsova energija enega mola.

**Izrek.** Fazi $\alpha$ in $\beta$ sta pri danih $T$ in $p$ v ravnotežju natanko tedaj, ko je $\mu^\alpha = \mu^\beta$.

**Dokaz.** Iz $\alpha$ v $\beta$ naj preide $\mathrm{d}n$ molov snovi. Sprememba je

$$\mathrm{d}G = (\mu^\beta - \mu^\alpha)\,\mathrm{d}n.$$

Če potenciala nista enaka, lahko s prehodom v pravo smer $G$ še zmanjšamo, zato ravnotežja ni. Če sta enaka, je $\mathrm{d}G = 0$ za vsak $\mathrm{d}n$.

Stabilna je torej faza z **najmanjšim** $\mu$. Iz $\mathrm{d}\mu = -S_\mathrm{m}\,\mathrm{d}T + V_\mathrm{m}\,\mathrm{d}p$ preberemo, da $\mu$ z rastočo temperaturo pada z naklonom $-S_\mathrm{m}$. Entropija se s temperaturo le počasi spreminja, zato so črte skoraj premice. Najmanjšo molsko entropijo ima trdnina, največjo plin; zato je premica trdnine najbolj položna, premica plina pa najbolj strma.

:::skica trojna-tocka/voda
opis: Interaktivna skica. Zgoraj so padajoče črte kemijskega potenciala ledu, vode in pare, spodaj fazni diagram vode z isto temperaturno osjo. Učenec vleče točko po faznem diagramu; začne pri 25 °C in 101 kPa, kjer je najnižja črta vode. Ko niža tlak, se črta pare spušča, vrelišče se bliža tališču, pri 0,61 kPa se vse tri črte sekajo v trojni točki. Pri 0,1 kPa led sublimira pri −20 °C.
:::

V aplikaciji povleci točko na spodnjem diagramu navzdol, torej nižaj tlak. Premica pare se spušča, njeno presečišče s premico vode pa se bliža tališču. Pri $0{,}61\,\mathrm{kPa}$ se vse tri premice sekajo v eni točki: to je trojna točka. Še nižje premica tekočine ni nikjer najnižja, zato led **sublimira**, preide naravnost v paro. Pri $0{,}1\,\mathrm{kPa}$ se to zgodi pri $-20\,^\circ\mathrm{C}$, kot v tretjem poskusu.

:::premisli
Led in voda sta skoraj nestisljiva, zato povečanje tlaka dvigne njuni premici za $V_\mathrm{m}\Delta p$. Led ima večjo molsko prostornino od vode. Napovej, kam se premakne tališče ledu pod velikim tlakom.
---
Premica ledu se dvigne bolj kot premica vode, zato se presečišče pomakne v levo: tališče se **zniža** (pri navadnem ledu do približno $200\,\mathrm{MPa}$). Pri večini snovi je trdnina gostejša od tekočine in se tališče s tlakom zviša.
:::

### Kako strma je meja

Točka naj drsi po meji med $\alpha$ in $\beta$. Ker potenciala ostaneta enaka, sta enaki tudi njuni spremembi.

**Izpeljava (Clapeyronova enačba).** Iz $\mathrm{d}\mu^\alpha = \mathrm{d}\mu^\beta$ sledi $-S^\alpha\,\mathrm{d}T + V^\alpha\,\mathrm{d}p = -S^\beta\,\mathrm{d}T + V^\beta\,\mathrm{d}p$ (molske količine). Uredimo v $\mathrm{d}p/\mathrm{d}T = \Delta_\mathrm{tr}S/\Delta_\mathrm{tr}V$. Prehod v ravnotežju je reverzibilen, zato je $\Delta_\mathrm{tr}S = \Delta_\mathrm{tr}H/T$ in

$$\frac{\mathrm{d}p}{\mathrm{d}T} = \frac{\Delta_\mathrm{tr}H}{T\,\Delta_\mathrm{tr}V}.$$

Enačba je **natančna** in velja za vsako mejo med dvema fazama čiste snovi; oznaka tr pomeni prehod. Preverimo led: $\Delta_\mathrm{fus}H = 6010\,\mathrm{J/mol}$, prostornina pa se pri taljenju zmanjša za $1{,}63\,\mathrm{cm^3/mol}$. Naklon je

$$\frac{6010}{273{,}15 \cdot (-1{,}63 \cdot 10^{-6})} = -1{,}35 \cdot 10^{7}\,\mathrm{Pa/K}.$$

Za znižanje tališča za en kelvin potrebuješ kar $135\,\mathrm{bar}$. Zato je siva črta na diagramu videti navpična.

### Vzorec v parnih tlakih

**Parni tlak** je tlak pare, ki je v ravnotežju s tekočino ali trdnino. Pri vodi so izmerili:

| $T$ [°C] | $p$ [kPa] | $\ln(p/\mathrm{kPa})$ |
|---|---|---|
| $20$ | $2{,}34$ | $0{,}850$ |
| $40$ | $7{,}38$ | $1{,}999$ |
| $60$ | $19{,}9$ | $2{,}991$ |
| $80$ | $47{,}4$ | $3{,}859$ |
| $100$ | $101{,}3$ | $4{,}618$ |

Prvih $20$ stopinj poveča tlak $3{,}2$-krat, zadnjih le $2{,}1$-krat. Rast torej ni niti premica niti čista eksponentna funkcija temperature. Poskusi pa deliti prirastek $\ln p$ s spremembo $1/T$: dobiš $-5272$; $-5174$; $-5106$ in $-5004\,\mathrm{K}$. Skoraj ista številka! $\ln p$ je približno linearna funkcija $1/T$.

**Izpeljava (Clausius-Clapeyronova enačba).** Razlog skriva Clapeyronova enačba, ko je ena faza para. Potrebujemo tri predpostavke:

1. prostornina tekočine (ali trdnine) je zanemarljiva proti prostornini pare,
2. para je idealni plin, $V_\mathrm{m} = RT/p$,
3. $\Delta_\mathrm{vap}H$ je v izbranem območju stalna.

Prvi dve dasta $\mathrm{d}p/\mathrm{d}T = p\,\Delta_\mathrm{vap}H/(RT^2)$ oziroma

$$\frac{\mathrm{d}\ln p}{\mathrm{d}T} = \frac{\Delta_\mathrm{vap}H}{RT^2}.$$

S tretjo integriramo:

$$\ln\frac{p_2}{p_1} = -\frac{\Delta_\mathrm{vap}H}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)$$

Naklon premice je $-\Delta_\mathrm{vap}H/R$. Iz izmerjenih $-5272$ do $-5004\,\mathrm{K}$ tako dobimo od $43{,}8$ do $41{,}6\,\mathrm{kJ/mol}$: izparilna entalpija vode s temperaturo rahlo pada, zato točke niso povsem na premici. Oblika je ista kot pri van 't Hoffovi enačbi, in to ni naključje, saj je za $\mathrm{H_2O(l) \rightleftharpoons H_2O(g)}$ konstanta ravnotežja kar $K = p/p^\circ$. Za sublimacijo uporabimo isto enačbo s $\Delta_\mathrm{sub}H$.

:::premisli
Zakaj je v trojni točki krivulja sublimacije vedno bolj strma od krivulje izparevanja?
---
Entalpija je funkcija stanja: pot trdnina → plin je enaka poti trdnina → tekočina → plin. V trojni točki zato velja $\Delta_\mathrm{sub}H = \Delta_\mathrm{fus}H + \Delta_\mathrm{vap}H$. Talilna entalpija je pozitivna, torej je sublimacijska večja. Obe krivulji imata tam isti $T$ in skoraj enako spremembo prostornine $RT/p$, zato je po Clapeyronovi enačbi večji tudi naklon.
:::

### Kaj je vrelišče in kdo ima prav

Tekočina **izhlapeva** s površine pri vsaki temperaturi, dokler para nad njo ni nasičena. **Vre** šele, ko njen parni tlak doseže zunanji tlak; takrat lahko mehurčki pare obstanejo v notranjosti. **Normalno vrelišče** je temperatura, pri kateri je parni tlak $101{,}325\,\mathrm{kPa}$. Vrelišče brez podatka o tlaku je nedokončan stavek.

Kolegova napaka je zdaj očitna: $100\,^\circ\mathrm{C}$ velja le pri normalnem tlaku. Avtoklav, tlačna posoda za sterilizacijo, je napolnjen z nasičeno paro pri približno $205\,\mathrm{kPa}$. Ta točka leži natanko na krivulji izparevanja, zato lahko voda pri $121\,^\circ\mathrm{C}$ ostane tekoča. V steklenički z malo zraka je tlak celo večji od parnega in raztopina sploh ne vre.

Krivulja izparevanja se na zgornjem koncu ustavi v **kritični točki** (za vodo $374\,^\circ\mathrm{C}$ in $22{,}1\,\mathrm{MPa}$). Tam se gostoti tekočine in pare izenačita, meja med njima izgine. Nad kritično temperaturo in tlakom govorimo o **nadkritični tekočini**.

## Rešeni primeri

### Primer 1 (lažji): tlak v avtoklavu

Kolikšen mora biti tlak nasičene pare, da sterilizacija poteka pri $121\,^\circ\mathrm{C}$? Normalno vrelišče vode je $100\,^\circ\mathrm{C}$, izparilna entalpija $40{,}7\,\mathrm{kJ/mol}$. Koliko tedaj pokaže manometer, ki meri nadtlak glede na okolico ($101{,}3\,\mathrm{kPa}$)?

**Podatki:** $T_1 = 373{,}15\,\mathrm{K}$, $p_1 = 101{,}3\,\mathrm{kPa}$, $T_2 = 394{,}15\,\mathrm{K}$, $\Delta_\mathrm{vap}H = 40\,700\,\mathrm{J/mol}$
**Iščemo:** tlak $p_2$ in nadtlak

:::formula
$\ln\dfrac{p_2}{p_1} = \dfrac{\Delta_\mathrm{vap}H}{R}\left(\dfrac{1}{T_1} - \dfrac{1}{T_2}\right)$
:::

**Rešitev:**

1. Ker je $T_2 > T_1$, je razlika v tem vrstnem redu pozitivna:

$$\frac{1}{373{,}15} - \frac{1}{394{,}15} = 1{,}428 \cdot 10^{-4}\,\mathrm{K^{-1}}$$

2. Pomnožimo z $\Delta_\mathrm{vap}H/R$:

$$\ln\frac{p_2}{p_1} = \frac{40\,700}{8{,}314} \cdot 1{,}428 \cdot 10^{-4} = 0{,}699$$

3. $p_2 = 101{,}3 \cdot e^{0{,}699} = 203{,}8\,\mathrm{kPa}$, nadtlak je $203{,}8 - 101{,}3 = 102{,}5\,\mathrm{kPa}$.
4. Odgovor: potreben je tlak $204\,\mathrm{kPa}$, manometer pokaže približno $1\,\mathrm{bar}$. V tabelah najdemo $205\,\mathrm{kPa}$, približek je torej zelo dober.

### Primer 2: topilo iz rastlinskega izvlečka

Kemik je zdravilno snov izlužil z etanolom, a nad $40\,^\circ\mathrm{C}$ snov razpada. V rotacijskem uparjalniku, kjer se bučka vrti pod znižanim tlakom, nastavi $10{,}0\,\mathrm{kPa}$. Pri kateri temperaturi etanol vre? Normalno vrelišče je $78{,}3\,^\circ\mathrm{C}$, $\Delta_\mathrm{vap}H = 38{,}6\,\mathrm{kJ/mol}$.

**Podatki:** $T_1 = 351{,}45\,\mathrm{K}$, $p_1 = 101{,}3\,\mathrm{kPa}$, $p_2 = 10{,}0\,\mathrm{kPa}$, $\Delta_\mathrm{vap}H = 38\,600\,\mathrm{J/mol}$
**Iščemo:** vrelišče $T_2$

:::formula
$\dfrac{1}{T_2} = \dfrac{1}{T_1} - \dfrac{R}{\Delta_\mathrm{vap}H}\ln\dfrac{p_2}{p_1}$
:::

**Rešitev:**

1. $\ln\dfrac{10{,}0}{101{,}3} = -2{,}316$; negativno, ker tlak nižamo.
2. Popravek obratne temperature:

$$\frac{8{,}314}{38\,600} \cdot 2{,}316 = 4{,}988 \cdot 10^{-4}\,\mathrm{K^{-1}}$$

3. Nižjemu vrelišču ustreza večja obratna vrednost, zato popravek prištejemo k $1/T_1$. V enotah $10^{-3}\,\mathrm{K^{-1}}$ je $2{,}8454 + 0{,}4988 = 3{,}3442$.
4. $T_2 = 299\,\mathrm{K}$, to je $26\,^\circ\mathrm{C}$.
5. Odgovor: etanol vre pri približno $26\,^\circ\mathrm{C}$, varno pod $40\,^\circ\mathrm{C}$. Izmerjena vrednost je nekaj stopinj višja, ker izparilna entalpija na tako širokem območju ni stalna.

### Primer 3 (izpitna raven): cink v vakuumski peči

Parni tlak cinka opišeta enačbi (tlak v $\mathrm{Pa}$, $T$ v $\mathrm{K}$):

- nad trdnim cinkom $\ln p = 24{,}86 - 15\,120/T$,
- nad tekočim cinkom $\ln p = 23{,}59 - 14\,240/T$.

Poišči trojno točko, vse tri entalpije prehodov, talilno entropijo in normalno vrelišče. Nato oceni, ali se trdni cink pri $400\,^\circ\mathrm{C}$ v peči s tlakom $1\,\mathrm{Pa}$ ohrani.

**Podatki:** enačbi za $\ln p$, $R = 8{,}314\,\mathrm{J\,mol^{-1}\,K^{-1}}$, normalni tlak $101\,300\,\mathrm{Pa}$, peč $T = 673{,}15\,\mathrm{K}$ in $1\,\mathrm{Pa}$
**Iščemo:** $T_3$, $p_3$, $\Delta_\mathrm{sub}H$, $\Delta_\mathrm{vap}H$, $\Delta_\mathrm{fus}H$, $\Delta_\mathrm{fus}S$, normalno vrelišče, stabilno fazo v peči

:::formula
V trojni točki sta parna tlaka enaka; naklon $\ln p$ proti $1/T$ je $-\Delta H/R$; $\Delta_\mathrm{fus}H = \Delta_\mathrm{sub}H - \Delta_\mathrm{vap}H$
:::

**Rešitev:**

1. V trojni točki so v ravnotežju vse tri faze, zato enačbi izenačimo. Dobimo $T_3 = 880/1{,}27 = 692{,}9\,\mathrm{K}$ ($419{,}8\,^\circ\mathrm{C}$):

$$24{,}86 - 23{,}59 = \frac{15\,120 - 14\,240}{T_3}$$

2. Vstavimo v prvo enačbo in dobimo $p_3 = 21\,\mathrm{Pa}$:

$$\ln p_3 = 24{,}86 - \frac{15\,120}{692{,}9} = 3{,}039$$

3. Naklona pomnožimo z $R$. Rezultata sta $125{,}7$ in $118{,}4\,\mathrm{kJ/mol}$:

$$\Delta_\mathrm{sub}H = 15\,120 \cdot 8{,}314 = 125\,708\,\mathrm{J/mol}$$

$$\Delta_\mathrm{vap}H = 14\,240 \cdot 8{,}314 = 118\,391\,\mathrm{J/mol}$$

4. Razlika je talilna entalpija, količnik s $T_3$ pa talilna entropija:

$$\Delta_\mathrm{fus}H = 125{,}7 - 118{,}4 = 7{,}3\,\mathrm{kJ/mol}$$

$$\Delta_\mathrm{fus}S = \frac{7316}{692{,}9} = 10{,}6\,\mathrm{J\,mol^{-1}\,K^{-1}}$$

5. Pri vrelišču ($907\,^\circ\mathrm{C}$) je $\ln p$ enak $\ln 101\,300 = 11{,}526$:

$$T = \frac{14\,240}{23{,}59 - 11{,}526} = 1180\,\mathrm{K}$$

6. Pri $673{,}15\,\mathrm{K}$, pod tališčem, vzamemo enačbo za trdnino: $\ln p = 24{,}86 - 22{,}46 = 2{,}40$ in $p = 11\,\mathrm{Pa}$. Tlak v peči je manjši, zato je stabilna para.
7. Odgovor: trojna točka je pri $692{,}9\,\mathrm{K}$ in $21\,\mathrm{Pa}$, vrelišče pri $1180\,\mathrm{K}$. V peči cink sublimira, še preden se stali. Medenina, zlitina bakra in cinka, zato v vakuumu ob površini izgublja cink; pomaga zaščitni plin.

### Primer 4 – zdaj ti: sušenje zamrznjenega encima

Encim, ki v raztopini hitro propade, posušijo z **liofilizacijo**: raztopino zamrznejo in led odstranijo s sublimacijo. Vzorec je pri $-40\,^\circ\mathrm{C}$. Kolikšen je največji tlak vodne pare v komori, pri katerem led še sublimira? Ledu pripišemo lastnosti čiste vode.

**Podatki:** trojna točka $T_1 = 273{,}16\,\mathrm{K}$, $p_1 = 611{,}7\,\mathrm{Pa}$; $T_2 = 233{,}15\,\mathrm{K}$; $\Delta_\mathrm{sub}H = 51{,}1\,\mathrm{kJ/mol}$
**Iščemo:** parni tlak ledu $p_2$ pri $-40\,^\circ\mathrm{C}$

:::formula
$\ln\dfrac{p_2}{p_1} = -\dfrac{\Delta_\mathrm{sub}H}{R}\left(\dfrac{1}{T_2} - \dfrac{1}{T_1}\right)$
:::

**Rešitev:**

1. Uporabimo sublimacijsko entalpijo, ker tekočine v procesu ni.
2. Razlika obratnih temperatur:

$$\frac{1}{233{,}15} - \frac{1}{273{,}16} = 6{,}282 \cdot 10^{-4}\,\mathrm{K^{-1}}$$

3. Izračunaj logaritem in tlak ter pojasni, kaj se zgodi, če črpalka odpove.

:::premisli
Kolikšen je $p_2$ in kaj sledi ob odpovedi črpalke?
---
Ker je $51\,100/8{,}314 = 6146$, dobimo

$$\ln\frac{p_2}{p_1} = -6146 \cdot 6{,}282 \cdot 10^{-4} = -3{,}861$$

in $p_2 = 611{,}7 \cdot e^{-3{,}861} = 12{,}9\,\mathrm{Pa}$. Ko tlak pare v komori naraste do te vrednosti, se sublimacija ustavi. Če se vzorec nato še ogreje nad $0\,^\circ\mathrm{C}$ pri tlaku nad $612\,\mathrm{Pa}$, se stali in encim je spet v raztopini.
:::

## Pogoste napake

- **»Voda ne more biti tekoča nad $100\,^\circ\mathrm{C}$.«** Vrelišče ni stalna lastnost snovi, ampak je vezano na tlak. Pri $205\,\mathrm{kPa}$ je $121\,^\circ\mathrm{C}$.
- **Celzijeve stopinje v $1/T$.** Enačba je izpeljana iz $V_\mathrm{m} = RT/p$, kjer je $T$ absolutna. S stopinjami Celzija dobiš tlake, napačne za več velikostnih redov.
- **Zamenjan vrstni red temperatur.** Pred oklepajem je minus, v oklepaju pa najprej $1/T_2$. Preizkus: pri višji temperaturi mora biti parni tlak večji. Če ni, si izgubil predznak.
- **Clausius-Clapeyronova enačba za taljenje.** Pri taljenju ni pare, zato predpostavki 1 in 2 ne veljata. Za mejo med trdnino in tekočino uporabi Clapeyronovo enačbo.
- **»Vsaka snov se pri segrevanju najprej stali.«** Če je zunanji tlak pod tlakom trojne točke, tekočega območja ni. Suhi led, trdni $\mathrm{CO_2}$, ima trojno točko pri $5{,}2\,\mathrm{bar}$, zato na zraku sublimira.

## Povzetek

- **Ravnotežje faz:** $\mu^\alpha = \mu^\beta$; stabilna je faza z najmanjšim $\mu$.
- **Fazno pravilo** šteje prostostne stopnje:

$$F = C - P + 2$$

- **Čista snov:** področje $F = 2$, meja $F = 1$, trojna točka $F = 0$.
- **Clapeyronova enačba** je natančna za vsako mejo:

$$\frac{\mathrm{d}p}{\mathrm{d}T} = \frac{\Delta_\mathrm{tr}H}{T\,\Delta_\mathrm{tr}V}$$

- **Clausius-Clapeyronova enačba** velja za prehod v paro (idealna para, zanemarjena prostornina tekočine, stalna entalpija):

$$\ln\frac{p_2}{p_1} = -\frac{\Delta_\mathrm{vap}H}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)$$

- **Vrelišče** je temperatura, pri kateri je parni tlak enak zunanjemu.
- **V trojni točki** je $\Delta_\mathrm{sub}H = \Delta_\mathrm{fus}H + \Delta_\mathrm{vap}H$.

## Za izpit

Znati moraš povedati:

- definicije faze, komponente, parnega tlaka, normalnega vrelišča, trojne in kritične točke;
- pogoj $\mu^\alpha = \mu^\beta$ z dokazom;
- Gibbsovo fazno pravilo s pogoji in dokazom (spremenljivke minus enačbe);
- izpeljavo Clapeyronove enačbe in tri predpostavke, ki vodijo do Clausius-Clapeyronove;
- zakaj je pri vodi meja led–voda nagnjena v levo.

### Naloga 1

Iz sušilnika odteka dušik, pri $20\,^\circ\mathrm{C}$ nasičen s hlapi acetona. Vsako uro odteče $1000\,\mathrm{mol}$ dušika, skupni tlak je $101{,}3\,\mathrm{kPa}$. Parni tlak acetona je $24{,}6\,\mathrm{kPa}$ pri $20\,^\circ\mathrm{C}$ in $56{,}2\,\mathrm{kPa}$ pri $40\,^\circ\mathrm{C}$. (a) Določi $\Delta_\mathrm{vap}H$ in normalno vrelišče. (b) Kolikšen delež acetona se utekočini v hladilniku pri $-20\,^\circ\mathrm{C}$, če plin izstopa nasičen in pri istem skupnem tlaku? (c) Koliko kilogramov je to na uro ($M = 58{,}08\,\mathrm{g/mol}$) in koliko toplote odda samo utekočinjanje? Hlapi naj bodo idealni plin, $\Delta_\mathrm{vap}H$ stalna.

**Rešitev:**

1. (a) Razlika obratnih temperatur je $2{,}179 \cdot 10^{-4}\,\mathrm{K^{-1}}$, $\ln(56{,}2/24{,}6)$ pa $0{,}8262$. Zato je

$$\Delta_\mathrm{vap}H = \frac{8{,}314 \cdot 0{,}8262}{2{,}179 \cdot 10^{-4}} = 3{,}15 \cdot 10^{4}\,\mathrm{J/mol}$$

2. Vrelišče je pri $329\,\mathrm{K}$ ($56\,^\circ\mathrm{C}$):

$$\frac{1}{T} = \frac{1}{293{,}15} - \frac{8{,}314}{31\,500}\ln\frac{101{,}3}{24{,}6} = 3{,}038 \cdot 10^{-3}\,\mathrm{K^{-1}}$$

3. (b) Med $-20$ in $20\,^\circ\mathrm{C}$ je razlika obratnih temperatur $5{,}390 \cdot 10^{-4}\,\mathrm{K^{-1}}$. Zato je $\ln(p/24{,}6) = -2{,}042$ in $p = 3{,}19\,\mathrm{kPa}$.
4. Dušik se ne utekočini, zato je primerna osnova. Razmerje množin je enako razmerju parcialnih tlakov. Na $1000\,\mathrm{mol}$ dušika vstopi $n_1$ in izstopi $n_2$ molov acetona:

$$n_1 = 1000 \cdot \frac{24{,}6}{101{,}3 - 24{,}6} = 321\,\mathrm{mol}$$

$$n_2 = 1000 \cdot \frac{3{,}19}{101{,}3 - 3{,}19} = 32{,}5\,\mathrm{mol}$$

5. Utekočini se $288\,\mathrm{mol}$, to je $288/321 = 0{,}90$.
6. (c) Masa je $288 \cdot 0{,}058\,08 = 16{,}7\,\mathrm{kg}$. Toplota, ki jo sistem prejme, je $-288 \cdot 31{,}5 = -9{,}1 \cdot 10^{3}\,\mathrm{kJ}$.
7. Odgovor: $\Delta_\mathrm{vap}H = 31{,}5\,\mathrm{kJ/mol}$, vrelišče $56\,^\circ\mathrm{C}$; hladilnik vrne $90\,\%$ acetona, $16{,}7\,\mathrm{kg}$ na uro, in mora samo za utekočinjanje odvesti $9{,}1\,\mathrm{MJ}$ na uro.

### Naloga 2

Natančno navedi pogoj ravnotežja med dvema fazama čiste snovi in iz njega izpelji Clapeyronovo enačbo. Nato izpelji Clausius-Clapeyronovo enačbo v integrirani obliki in pri vsakem koraku povej, katero predpostavko uporabiš. Kako bi iz meritev parnega tlaka zdravilne učinkovine pri petih temperaturah določil njeno sublimacijsko entalpijo?

**Rešitev:**

1. Pogoj: pri istih $T$ in $p$ je $\mu^\alpha(T, p) = \mu^\beta(T, p)$. Vzdolž meje velja v vsaki točki, zato $\mathrm{d}\mu^\alpha = \mathrm{d}\mu^\beta$.
2. Za čisto snov je $\mathrm{d}\mu = -S_\mathrm{m}\,\mathrm{d}T + V_\mathrm{m}\,\mathrm{d}p$. Vstavimo za obe fazi in dobimo $\Delta_\mathrm{tr}V\,\mathrm{d}p = \Delta_\mathrm{tr}S\,\mathrm{d}T$.
3. V ravnotežju je $\Delta_\mathrm{tr}G = 0$, torej $\Delta_\mathrm{tr}S = \Delta_\mathrm{tr}H/T$. Sledi $\dfrac{\mathrm{d}p}{\mathrm{d}T} = \dfrac{\Delta_\mathrm{tr}H}{T\,\Delta_\mathrm{tr}V}$, brez približkov.
4. Za prehod v paro zanemarimo prostornino kondenzirane faze: $\Delta_\mathrm{tr}V \approx V_\mathrm{m}(\mathrm{g})$.
5. Para je idealna, $V_\mathrm{m}(\mathrm{g}) = RT/p$. Dobimo $\dfrac{1}{p}\dfrac{\mathrm{d}p}{\mathrm{d}T} = \dfrac{\Delta_\mathrm{tr}H}{RT^2}$, leva stran je $\mathrm{d}\ln p/\mathrm{d}T$.
6. Entalpija je stalna, zato integriramo $\int T^{-2}\,\mathrm{d}T = -1/T$: $\ln\dfrac{p_2}{p_1} = -\dfrac{\Delta_\mathrm{tr}H}{R}\left(\dfrac{1}{T_2} - \dfrac{1}{T_1}\right)$.
7. Meritve: narišemo $\ln p$ proti $1/T$ in potegnemo premico skozi vseh pet točk. Sublimacijska entalpija je $-R$ krat naklon. Če točke sistematično odstopajo od premice, entalpija ni stalna ali pa je vmes nastala druga kristalna oblika.

### Naloga 3

(a) Dokaži Gibbsovo fazno pravilo. (b) Celica za umerjanje termometrov vsebuje čisto vodo, led in paro. Utemelji, zakaj je njena temperatura ponovljiva. (c) V laboratoriju pripraviš hladilno kopel iz ledu in kuhinjske soli pri stalnem tlaku. Utemelji, ali se temperatura spreminja, dokler je v njej le led z raztopino, in kaj se zgodi, ko je prisoten še trdni hidrat soli.

**Rešitev:**

1. (a) Spremenljivke: $T$, $p$ in $C - 1$ množinskih deležev v vsaki od $P$ faz, skupaj $2 + P(C - 1)$.
2. Enačbe: enak $\mu$ vsake komponente v vseh fazah da $C(P - 1)$ neodvisnih pogojev. Razlika je $F = C - P + 2$. Pogoji: ravnotežje, brez reakcij, samo prostorninsko delo.
3. (b) $C = 1$ in $P = 3$, zato $F = 1 - 3 + 2 = 0$. Dokler so prisotne vse tri faze, je temperatura $0{,}01\,^\circ\mathrm{C}$ ne glede na količino posamezne faze.
4. (c) $C = 2$. Pri stalnem tlaku je prostosti $C - P + 1$. Led in raztopina sta dve fazi: $2 - 2 + 1 = 1$. Temperatura je zato odvisna od sestave raztopine in se med taljenjem ledu spreminja.
5. S trdnim hidratom so tri faze: $2 - 3 + 1 = 0$. Temperatura je stalna, za to sol približno $-21\,^\circ\mathrm{C}$, dokler katera od faz ne izgine.

## Drugače: Korak za korakom s številkami

V gorski ambulanti na $2860\,\mathrm{m}$ je zračni tlak približno $72\,\mathrm{kPa}$. Pri kateri temperaturi tam vre voda, v kateri bi radi razkužili instrumente?

1. **Izberi znano točko:** $373{,}15\,\mathrm{K}$ in $101{,}3\,\mathrm{kPa}$.
2. **Oceni vnaprej:** tlak je nižji, zato mora biti odgovor pod $100\,^\circ\mathrm{C}$. V tabeli vidiš $47{,}4\,\mathrm{kPa}$ pri $80\,^\circ\mathrm{C}$, torej nekje vmes.
3. **Logaritem razmerja:** $\ln\dfrac{101{,}3}{72} = 0{,}341$.
4. **Pomnoži z $R/\Delta_\mathrm{vap}H$:**

$$\frac{8{,}314}{40\,700} \cdot 0{,}341 = 6{,}97 \cdot 10^{-5}\,\mathrm{K^{-1}}$$

5. **Prištej k $1/T_1$** (vse v $10^{-3}\,\mathrm{K^{-1}}$): $2{,}6799 + 0{,}0697 = 2{,}7496$.
6. **Obrni:** $T = 363{,}7\,\mathrm{K}$, kar je $90{,}5\,^\circ\mathrm{C}$.
7. **Primerjaj z oceno:** med $80$ in $100\,^\circ\mathrm{C}$. Prekuhavanje je zato manj učinkovito kot v dolini; vročo vodo nad to temperaturo dobiš šele v tlačni posodi.

## Drugače: Bolj natančno

**Vpliv drugega plina.** Če nad tekočino pritiska še zrak, ki se v njej skoraj ne raztaplja, se njen $\mu$ poveča za $V_\mathrm{m}\Delta p$, zato se rahlo poveča tudi parni tlak $p$ (idealna para) glede na vrednost $p_0$ brez dodatnega tlaka:

$$\ln\frac{p}{p_0} = \frac{V_\mathrm{m}\,\Delta p}{RT}$$

Pri vodi in dodatnih $9\,\mathrm{bar}$ je to manj kot $1\,\%$.

**Red prehoda.** Pri taljenju in vrenju se $S$ in $V$ skokoma spremenita; to so prehodi **prvega reda** in le zanje Clapeyronova enačba v tej obliki velja. Pri zveznih prehodih, npr. ko se feromagnet nad Curiejevo temperaturo razmagneti, skoka entropije ni in dobimo $0/0$.

**Metastabilna stanja.** Fazni diagram pokaže stabilno fazo, ne hitrosti. Voda se lahko ohladi precej pod $0\,^\circ\mathrm{C}$, preden nastane prvo kristalno jedro.

## Drugače: Uporaba v stroki

- **Farmacija:** ista učinkovina lahko kristalizira v več oblikah (polimorfih). Vsaka je svoja faza s svojim $\mu$; oblika z večjim $\mu$ se hitreje raztaplja, a se lahko sčasoma pretvori v stabilno.
- **Procesna tehnika:** nadkritični $\mathrm{CO_2}$ (nad $31\,^\circ\mathrm{C}$ in $74\,\mathrm{bar}$) izluži kofein; ko tlak spustiš, topilo odide kot plin.
- **Bioinformatika:** simulacije beljakovin napovejo, pri kateri koncentraciji in temperaturi se raztopina loči v dve tekoči fazi. Rezultat preberemo s faznega diagrama kot tu.

## Preveri se

? Suhi led (trdni $\mathrm{CO_2}$) uporabljamo za prevoz zamrznjenih vzorcev. Z diagrama razberi, katera trditev drži.
:::risba graf
opis: Fazni diagram ogljikovega dioksida. Vodoravno je temperatura od −100 do 60 °C, navpično tlak v barih v logaritemskem merilu od 0,1 do 1000. Trojna točka je pri −57 °C in 5,2 bar, kritična točka pri 31 °C in 74 bar. Levo je trdnina, desno zgoraj tekočina, spodaj plin. Točka A je pri −40 °C in približno 30 bar v področju tekočine.
x: -100 .. 60 | 20 | T [°C]
y: -1 .. 3 | 1 | p [bar]
oznake: ne
oznakax: -80 | −80
oznakax: -40 | −40
oznakax: 0 | 0
oznakax: 40 | 40
oznakay: 0 | 1
oznakay: 1 | 10
oznakay: 2 | 100
oznakay: 3 | 1000
f: 0,7143 - 1364*(1/(x+273,15) - 1/216,55) | oranžna debelo | -100 .. -56,6
f: 0,7143 - 867,5*(1/(x+273,15) - 1/216,55) | modra debelo | -56,6 .. 31
črta: -56,6; 0,7143 -> -54,7; 2 -> -50,7; 2,477 -> -36,7; 3 | siva debelo
točka: -56,6; 0,7143 | trojna točka | pod desno
točka: 31; 1,868 | kritična točka | nad
točka: -40; 1,5 | A | desno | zelena
napis: -80; 1,6 | TRDNO | sredina
napis: -24; 2,3 | TEKOČE | sredina
napis: 20; 0,3 | PLIN | sredina
:::
- Pri tlaku $1\,\mathrm{bar}$ se suhi led pri segrevanju najprej stali.
~ Vodoravnica pri $1\,\mathrm{bar}$ ne seka področja tekočine, ker leži pod trojno točko.
+ Pri tlaku $1\,\mathrm{bar}$ suhi led sublimira, tekočina je mogoča šele nad $5{,}2\,\mathrm{bar}$.
- V točki A sta v ravnotežju tekočina in plin.
~ A leži znotraj področja, ne na meji. Tam je stabilna le tekočina in $F = 2$.
- Če iz točke A pri stalni temperaturi nižamo tlak, nastane trdnina.
~ Navpičnica navzdol iz A prečka mejo s plinom, ne s trdnino.
> Trojna točka $\mathrm{CO_2}$ je pri $5{,}2\,\mathrm{bar}$. Pri zračnem tlaku zato obstajata le trdnina in plin, embalaža vzorcev ostane suha.

? V inkubatorju za celične kulture je zrak pri $37\,^\circ\mathrm{C}$ nasičen z vodno paro. Kolikšen je njen parcialni tlak v $\mathrm{kPa}$? Pri $20\,^\circ\mathrm{C}$ je parni tlak vode $2{,}34\,\mathrm{kPa}$, $\Delta_\mathrm{vap}H = 44{,}0\,\mathrm{kJ/mol}$.
= 6,29 kPa | 0,05
~ 0,87 | Predznak: pri višji temperaturi mora biti parni tlak večji, ne manjši.
~ 4,33 | Računal si s premim sorazmerjem v stopinjah Celzija. Parni tlak raste eksponentno z $-1/T$.
~ 2,34 | Entalpijo si vstavil v kilojoulih, zato je eksponent skoraj nič. Pretvori v $44\,000\,\mathrm{J/mol}$.
> $\ln\dfrac{p}{2{,}34} = \dfrac{44\,000}{8{,}314}\left(\dfrac{1}{293{,}15} - \dfrac{1}{310{,}15}\right) = 0{,}990$, zato $p = 2{,}34 \cdot 2{,}69 = 6{,}29\,\mathrm{kPa}$.

? Študentka računa parni tlak etanola pri $25\,^\circ\mathrm{C}$ (normalno vrelišče $78{,}3\,^\circ\mathrm{C}$, $\Delta_\mathrm{vap}H = 38{,}6\,\mathrm{kJ/mol}$). (1) $T_1 = 351{,}45\,\mathrm{K}$, $T_2 = 298{,}15\,\mathrm{K}$. (2) $\ln(p_2/p_1) = \frac{38\,600}{8{,}314}\left(\frac{1}{T_2} - \frac{1}{T_1}\right) = 2{,}36$. (3) $p_2 = 101{,}3 \cdot e^{2{,}36} = 1{,}07 \cdot 10^{3}\,\mathrm{kPa}$. Kje je napaka?
- V koraku (1), ker bi morala temperaturi pustiti v stopinjah Celzija.
~ Pretvorba je pravilna: v $1/T$ spada absolutna temperatura.
+ V koraku (2), kjer manjka minus pred ulomkom.
- V koraku (2), kjer bi morala uporabiti desetiški logaritem.
~ Integral $\mathrm{d}p/p$ da naravni logaritem, zato je $\ln$ pravilen.
- V koraku (3), ker bi morala s potenco deliti $101{,}3$.
~ Če je eksponent pravilen, se množi. Napaka je nastala že prej.
> Pravilno je $\ln(p_2/p_1) = -2{,}36$ in $p_2 = 9{,}5\,\mathrm{kPa}$. Opozorilni znak: pod vreliščem parni tlak ne more preseči normalnega tlaka.

? Primerjaj sisteme v ravnotežju in jih razvrsti od najmanjšega do največjega števila prostostnih stopenj $F$ (tlak ni predpisan).
1. čista voda v trojni točki
2. tekoči etanol v stiku s svojo paro
3. čista vodna para
4. homogena tekoča zmes etanola in vode
> Po $F = C - P + 2$ dobimo po vrsti $1 - 3 + 2 = 0$, $1 - 2 + 2 = 1$, $1 - 1 + 2 = 2$ in $2 - 1 + 2 = 3$. Pri zmesi poleg $T$ in $p$ izbiraš še sestavo.

? Pri sušenju zamrznjenega antibiotika je tlak vodne pare v komori $1\,\mathrm{kPa}$. Med počasnim segrevanjem se vsebina vial stali in nato speni. Kaj je treba spremeniti? (Led obravnavaj kot čisto vodo.)
- Tlak zvišati, da voda ne bo vrela.
~ S tem preprečiš penjenje, a led se bo še vedno stalil. Cilj je, da tekočine sploh ni.
- Segrevati še počasneje pri istem tlaku.
~ Pri $1\,\mathrm{kPa}$ pot pri vsaki hitrosti pelje skozi področje tekočine; pomembna je lega, ne hitrost.
+ Tlak spustiti pod $0{,}61\,\mathrm{kPa}$, da bo led sublimiral.
- Vzorec zamrzniti pri nižji temperaturi, tlak pa ohraniti.
~ Začetna točka se pomakne levo, vodoravnica pri $1\,\mathrm{kPa}$ pa še vedno seka področje tekočine.
> Trojna točka vode je pri $0{,}61\,\mathrm{kPa}$. Pod tem tlakom tekočega območja ni, zato led pri segrevanju preide neposredno v paro in struktura praška se ohrani.

:::simboli
F | število prostostnih stopenj | F = C - P + 2 | – | koliko intenzivnih količin lahko prosto izbereš
C | število komponent | | –
P | število faz | | –
T | absolutna temperatura | | K
T_1, T_2 | temperaturi dveh točk na isti krivulji | | K
p | tlak ali parni tlak | | kPa
p_1, p_2 | parna tlaka pri temperaturah $T_1$ in $T_2$ | | kPa
p_0 | parni tlak brez dodatnega zunanjega tlaka | | kPa
G | Gibbsova energija | | kJ
\mu | kemijski potencial | | kJ/mol | čista snov: Gibbsova energija enega mola
\alpha, \beta | oznaki dveh faz v stiku | | –
n | množina snovi | | mol
\Delta_\mathrm{tr} | sprememba pri faznem prehodu (na mol) | | | $\Delta_\mathrm{tr}H$: entalpija, $\Delta_\mathrm{tr}V$: prostornina prehoda
\Delta_\mathrm{vap} | sprememba pri izparevanju (na mol) | | | $\Delta_\mathrm{vap}H$: izparilna entalpija
\Delta_\mathrm{sub} | sprememba pri sublimaciji (na mol) | | | v trojni točki vsota talilne in izparilne
\Delta_\mathrm{fus} | sprememba pri taljenju (na mol) | | | $\Delta_\mathrm{fus}H$: talilna entalpija
\Delta | sprememba oziroma razlika | | | $\Delta p$: dodatni zunanji tlak
H | entalpija | | kJ/mol
S | entropija (na mol) | | J\,mol^{-1}\,K^{-1}
V | prostornina | | m^3 | $V^\alpha$ in $\Delta_\mathrm{tr}V$: na mol
V_\mathrm{m} | molska prostornina | V_\mathrm{m} = \frac{V}{n} | m^3/mol
R | splošna plinska konstanta | | J\,mol^{-1}\,K^{-1} | $8{,}314$
:::

<<RACUN
enako: 2+P*(C-1)-C*(P-1) | C-P+2
vrednost: 6010/(273.15*(-1.63e-6)) | -1.35e7
vrednost: 8.314*ln(7.38/2.34)/(1/293.15-1/313.15)/1000 | 43.8
vrednost: 8.314*ln(101.3/47.4)/(1/353.15-1/373.15)/1000 | 41.6
vrednost: 101.3*exp(40700/8.314*(1/373.15-1/394.15)) | 203.8
vrednost: 203.8-101.3 | 102.5
vrednost: 1/(1/351.45+8.314/38600*ln(101.3/10.0)) | 299
resi: 24.86-15120/x=23.59-14240/x | x | 692.9
vrednost: exp(24.86-15120/692.9) | 20.9
vrednost: 15120*8.314/1000 | 125.7
vrednost: 14240*8.314/1000 | 118.4
vrednost: 880*8.314/692.9 | 10.6
vrednost: 14240/(23.59-ln(101300)) | 1180
vrednost: exp(24.86-15120/673.15) | 11.0
vrednost: 611.7*exp(-51100/8.314*(1/233.15-1/273.16)) | 12.9
vrednost: 8.314*ln(56.2/24.6)/(1/293.15-1/313.15)/1000 | 31.5
vrednost: 1/(1/293.15-8.314/31500*ln(101.3/24.6)) | 329
vrednost: 24.6*exp(-31500/8.314*(1/253.15-1/293.15)) | 3.19
vrednost: 1000*24.6/(101.3-24.6)-1000*3.19/(101.3-3.19) | 288
vrednost: 1/(1/373.15+8.314/40700*ln(101.3/72))-273.15 | 90.5
vrednost: 2.34*exp(44000/8.314*(1/293.15-1/310.15)) | 6.29
vrednost: 101.3*exp(-38600/8.314*(1/298.15-1/351.45)) | 9.5
odvod: -H/(R*T) | T | H/(R*T^2)
>>
