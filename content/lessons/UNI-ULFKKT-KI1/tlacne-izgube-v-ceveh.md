---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Uganka iz kemijskega obrata. Reaktor, v katerem se pri reakciji sprošča toplota, hladi voda, ki jo črpalka poganja po $100\,\mathrm{m}$ jeklene cevi. Pretok mora biti $5\,\mathrm{L/s}$. Na voljo sta cev z notranjim premerom $50\,\mathrm{mm}$ in cev s premerom $100\,\mathrm{mm}$. Kolikokrat manjšo moč porabi črpalka za trenje v debelejši cevi? Zapiši svojo oceno, preden bereš naprej.

Večina reče dvakrat ali štirikrat. Račun pokaže drugače: v tanjši cevi gre za trenje okoli $708\,\mathrm{W}$, v debelejši okoli $22\,\mathrm{W}$. Razmerje je približno **32**.

Bernoullijeva enačba tega ne pojasni, saj trenja sploh ne pozna. Po njej bi bil v vodoravni cevi s stalnim presekom tlak povsod enak in črpalka ne bi imela dela. Ta lekcija doda manjkajoči člen. Z njim projektant izbere premer vodovoda, moč obtočne črpalke, neto padec hidroelektrarne ali tlak na požarnem hidrantu.

## Razlaga

### Kaj pokažejo številke

Voda z $20\,^\circ\mathrm{C}$ teče po vodoravni jekleni cevi. Tabela kaže, kolikšna razlika tlakov $\Delta p$ je potrebna, da jo poganja s povprečno hitrostjo $v$ (v prejšnji lekciji $\bar v$).

| $L$; $D$ | $v$ [m/s] | $\Delta p$ [kPa] |
|---|---|---|
| A: $10\,\mathrm{m}$; $50\,\mathrm{mm}$ | $1{,}0$ | $2{,}41$ |
| B: $20\,\mathrm{m}$; $50\,\mathrm{mm}$ | $1{,}0$ | $4{,}83$ |
| C: $10\,\mathrm{m}$; $50\,\mathrm{mm}$ | $2{,}0$ | $8{,}92$ |
| D: $10\,\mathrm{m}$; $100\,\mathrm{mm}$ | $1{,}0$ | $1{,}02$ |

Vsako vrstico primerjaj z A in poišči vzorec:

- Dvakrat daljša cev: izguba je **natanko dvakratna**. Vsak meter cevi vzame enako.
- Dvakratna hitrost: izguba je $3{,}7$-kratna, torej **skoraj** $2^2 = 4$.
- Dvojni premer pri isti hitrosti: izguba je $2{,}4$-krat manjša, torej **malo več** kot dvakrat.

Vzorec je $\Delta p \propto \dfrac{L}{D}\,v^2$, le da ni popoln. Odstopanji »skoraj« in »malo več« bo prevzel en sam brezdimenzijski faktor, ki se s hitrostjo in premerom počasi spreminja.

### Darcy-Weisbachova enačba

**Definicija.** *Darcyjev koeficient trenja* $f$ je brezdimenzijsko število, ki pove, kolikšna je strižna napetost na steni $\tau_\mathrm{s}$ v primerjavi z dinamičnim tlakom:

$$f = \frac{8\tau_\mathrm{s}}{\rho v^2}$$

**Izrek (Darcy-Weisbach).** Pri stacionarnem, polno razvitem toku nestisljive tekočine v ravni okrogli cevi s stalnim premerom $D$ je zaradi trenja na dolžini $L$ izguba tlaka

$$\Delta p_\mathrm{tr} = f\,\frac{L}{D}\,\frac{\rho v^2}{2}$$

*Stacionaren* pomeni, da se tok s časom ne spreminja; *polno razvit*, da je profil hitrosti vzdolž cevi povsod enak.

**Izpeljava.** Opazujmo valj tekočine, ki zapolni vodoravno cev z dolžino $L$. Ker se profil hitrosti ne spreminja, se gibalna količina tekočine ohranja in je vsota sil enaka nič. Naprej potiska razlika tlakov na preseku $\pi D^2/4$, nazaj vleče strižna napetost na plašču $\pi D L$:

$$\Delta p_\mathrm{tr}\,\frac{\pi D^2}{4} = \tau_\mathrm{s}\,\pi D L$$

Od tod je $\Delta p_\mathrm{tr} = \dfrac{4\tau_\mathrm{s}L}{D}$. Iz definicije vstavimo $\tau_\mathrm{s} = \dfrac{f\rho v^2}{8}$ in dobimo izrek. Izpeljava nikjer ne zahteva laminarnega toka, zato enačba velja **za laminarni in turbulentni tok**; razlika se skriva v $f$.

Izgubo pogosto zapišemo kot višino stolpca pretakane tekočine, **izgubo višine**:

$$h_\mathrm{tr} = \frac{\Delta p_\mathrm{tr}}{\rho g} = f\,\frac{L}{D}\,\frac{v^2}{2g}$$

Pozor pri virih: nekateri uporabljajo *Fanningov* koeficient, ki je četrtina Darcyjevega. Prepoznaš ga po laminarni formuli $16/\mathrm{Re}$ namesto $64/\mathrm{Re}$.

### Od česa je odvisen koeficient trenja

**Izrek (laminarni tok).** Pri polno razvitem laminarnem toku newtonske tekočine v okrogli cevi ($\mathrm{Re} < 2100$) je $f$ odvisen samo od Reynoldsovega števila:

$$f = \frac{64}{\mathrm{Re}}$$

**Dokaz.** Hagen-Poiseuillov zakon pravi $\Delta p = \dfrac{32\mu L v}{D^2}$. Izenačimo ga z Darcy-Weisbachovo enačbo in izrazimo $f$:

$$f = \frac{32\mu L v}{D^2}\cdot\frac{D}{L}\cdot\frac{2}{\rho v^2} = \frac{64\mu}{\rho v D}$$

Ulomek $\dfrac{\mu}{\rho v D}$ je ravno $1/\mathrm{Re}$. Laminarna izguba je zato sorazmerna z $v$, ne z $v^2$: eno potenco hitrosti pokrajša $f$.

V turbulentnem toku vrtinci segajo skoraj do stene in zadevajo ob njene izbokline. Zato šteje še **hrapavost** $\varepsilon$, značilna višina izboklin. Odloča razmerje $\varepsilon/D$, *relativna hrapavost*.

| Notranja stena | $\varepsilon$ [mm] |
|---|---|
| plastika, vlečen baker | $0{,}0015$ |
| novo jeklo | $0{,}05$ |
| pocinkano jeklo | $0{,}15$ |
| beton | $0{,}3$ do $3$ |

Za $\mathrm{Re} > 4000$ velja izkustvena **Colebrookova enačba**

$$\frac{1}{\sqrt f} = -2\log_{10}\left(\frac{\varepsilon/D}{3{,}7} + \frac{2{,}51}{\mathrm{Re}\sqrt f}\right)$$

V njej $f$ nastopa na obeh straneh, zato jo rešujemo s poskušanjem. Na roke je priročnejši **Swamee-Jainov približek**, ki se od nje razlikuje za največ nekaj odstotkov ($5000 < \mathrm{Re} < 10^8$, $10^{-6} < \varepsilon/D < 10^{-2}$):

$$f = \frac{0{,}25}{\left[\log_{10}\left(\dfrac{\varepsilon/D}{3{,}7} + \dfrac{5{,}74}{\mathrm{Re}^{0{,}9}}\right)\right]^2}$$

Za hidravlično **gladko** cev in $4000 < \mathrm{Re} < 10^5$ zadošča še krajša Blasiusova formula $f = \dfrac{0{,}316}{\mathrm{Re}^{0{,}25}}$. Vse to združi **Moodyjev diagram**. V spodnji sliki je Reynoldsovo število na logaritemski osi; v aplikaciji z drsnikom spreminjaš relativno hrapavost.

:::risba graf
opis: Moodyjev diagram. Vodoravna os je Re od 10³ do 10⁷ v logaritemskem merilu, navpična koeficient trenja f. Laminarna krivulja 64/Re strmo pada do f = 0,03 pri Re = 2100. Turbulentna krivulja za gladko cev pada do 0,008. Krivulja za relativno hrapavost {r} se pri velikem Re zravna.
x: 3 .. 7 | 1 | Re
y: 0 .. 0,07 | 0,01 | f
oznake: ne
višina: 230
oznakax: 3 | 10^3
oznakax: 4 | 10^4
oznakax: 5 | 10^5
oznakax: 6 | 10^6
oznakax: 7 | 10^7
oznakay: 0 | 0
oznakay: 0,02 | 0,02
oznakay: 0,04 | 0,04
oznakay: 0,06 | 0,06
drsnik: r | 0,001 .. 0,01 | 0,001 | 0,002 | relativna hrapavost ε/D
f: 64/10^x | oranžna debelo | 3 .. 3,322
f: 0,25/(log(5,74/10^(0,9*x)))^2 | siva črtkano | 3,602 .. 7
f: 0,25/(log(r/3,7+5,74/10^(0,9*x)))^2 | modra debelo | 3,602 .. 7
napis: 3,25; 0,052 | laminarno 64/Re | desno
napis: 5,1; 0,009 | gladka cev | sredina
napis: 5,8; 0,03 | ε/D = {r} | sredina
podnapis: Moodyjev diagram; polna turbulentna krivulja velja za ε/D = {r}
:::

Iz diagrama preberemo tri območja:

1. **Laminarno**: samo Re, hrapavost nima vpliva.
2. **Vmesno turbulentno**: vplivata Re in $\varepsilon/D$; $f$ s hitrostjo počasi pada. Od tod tisti »skoraj« v tabeli.
3. **Popolnoma hrapavo**: krivulja je vodoravna, šteje le $\varepsilon/D$. Šele tu je $\Delta p_\mathrm{tr}$ natanko sorazmeren z $v^2$.

Med $\mathrm{Re} = 2100$ in $4000$ je tok nezanesljiv in $f$ ni enolično določen; projektant se temu območju izogne ali računa s turbulentno vrednostjo.

:::premisli
Po stari jekleni cevi teče zelo viskozen sirup z $\mathrm{Re} = 300$. Vzdrževalec predlaga, da bi cev zaradi manjšega trenja zamenjali z enako široko, a zglajeno. Koliko bi pridobili in s čim bi izgubo zares zmanjšali?
---
Skoraj nič. V laminarnem toku je $f = 64/\mathrm{Re}$ in hrapavost v formuli ne nastopa: ob steni je počasna plast, ki izbokline prekrije. Pomagala bi širša cev ali segrevanje sirupa, ki zmanjša viskoznost.
:::

### Lokalne izgube

Koleno, ventil, zožitev ali vstop v cev tok odtrgajo od stene. Nastanejo vrtinci, njihova energija pa se spremeni v notranjo energijo tekočine. Tudi te izgube so v turbulentnem toku skoraj sorazmerne z $v^2$.

**Definicija.** *Koeficient lokalne izgube* $K$ (tudi $\zeta$ ali $\xi$) je razmerje med dodatno izgubo tlaka v elementu in dinamičnim tlakom:

$$\Delta p_\mathrm{lok} = K\,\frac{\rho v^2}{2}$$

| Element | $K$ |
|---|---|
| oster vstop v cev | $0{,}5$ |
| koleno $90^\circ$ | $0{,}9$ |
| odprt krogelni ventil | $0{,}1$ do $0{,}2$ |
| izstop v posodo | $1{,}0$ |

Vrednosti v tabeli so značilne za turbulentni tok; izmerjene so in se med izdelovalci razlikujejo. Namesto $K$ katalog včasih navede **ekvivalentno dolžino** $L_\mathrm{e} = KD/f$: toliko metrov ravne cevi povzroči enako izgubo.

**Izrek (Borda-Carnot).** Pri nenadni razširitvi s preseka $A_1$ na $A_2$ v turbulentnem toku je izguba

$$\Delta p_\mathrm{lok} = \frac{\rho(v_1 - v_2)^2}{2}$$

**Dokaz.** Predpostavimo ravna profila hitrosti in tlak $p_1$ po vsej razširjeni steni takoj za robom, trenje na kratkem odseku zanemarimo. Izrek o gibalni količini za tekočino med robom in presekom 2 da

$$(p_1 - p_2)A_2 = \rho A_2 v_2(v_2 - v_1)$$

Izguba je razlika celotnih tlakov: $\Delta p_\mathrm{lok} = p_1 - p_2 + \dfrac{\rho(v_1^2 - v_2^2)}{2}$. Vstavimo $p_1 - p_2 = \rho v_2^2 - \rho v_1 v_2$ in dobimo $\dfrac{\rho}{2}(v_1^2 - 2v_1v_2 + v_2^2)$, kar je popolni kvadrat. Za izstop v veliko posodo je $v_2 = 0$ in $K = 1$: izgubi se vsa kinetična energija.

### Posplošena Bernoullijeva enačba

Vse izgube med točkama 1 in 2 zberemo v $h_\mathrm{izg}$. Črpalka tekočini doda višino $h_\mathrm{č}$, turbina odvzame $h_\mathrm{t}$:

$$H_1 + h_\mathrm{č} = H_2 + h_\mathrm{t} + h_\mathrm{izg}$$

Tu je $H$ celotna višina, vsota tlačne, hitrostne in geodetske višine v točki:

$$H = \frac{p}{\rho g} + \frac{v^2}{2g} + z$$

Pri stalnem premeru je

$$h_\mathrm{izg} = \left(f\,\frac{L}{D} + \sum K\right)\frac{v^2}{2g}$$

Enačba velja za stacionaren tok nestisljive tekočine; $v$ je povprečna hitrost v turbulentnem toku (za laminarni tok glej »Bolj natančno«). Če se premer spremeni, izračunaj izgube za vsak odsek posebej z njegovo hitrostjo. Moč, ki jo mora dovajati motor črpalke z izkoristkom $\eta$, je

$$P = \frac{\rho g Q h_\mathrm{č}}{\eta}$$

### Razrešitev uganke

Pretok je predpisan, hitrost ne. Iz kontinuitetne enačbe je $v = \dfrac{4Q}{\pi D^2}$, zato

$$\Delta p_\mathrm{tr} = \frac{8 f L \rho Q^2}{\pi^2 D^5}$$

Pri približno stalnem $f$ je izguba **obratno sorazmerna s peto potenco premera**: ena potenca pride iz $L/D$, štiri iz $v^2$. Dvojni premer torej pomeni $2^5 = 32$-krat manjšo izgubo.

Pogoj o stalnem $f$ ni nedolžen. V skici spreminjaj premer najprej pri vodi, nato pri repičnem olju iz Primera 1, in primerjaj, kolikokrat se moč zmanjša, ko greš s $50$ na $100\,\mathrm{mm}$.

:::skica premer-cevi/cev
opis: Interaktivna skica. Po 100 m jeklene cevi teče 5 L/s; učenec spreminja premer od 40 do 120 mm in tekočino. Voda: pri 50 mm je moč za trenje 708 W, pri 100 mm 22 W, torej 32-krat manjša. Repično olje: pri 50 mm 978 W, pri 100 mm 61 W, le 16-krat manjša, ker je tok laminaren.
:::

V laminarnem toku je $f = 64/\mathrm{Re}$ sorazmeren z $D$ (pri stalnem $Q$ je $\mathrm{Re} \propto 1/D$), zato od pete potence ostane četrta: olju dvojni premer zmanjša izgubo $2^4 = 16$-krat.

:::premisli
Ker reakcija po novem sprošča več toplote, potrebuje isti reaktor dvojni pretok hladilne vode; cev ostane ista. Za oceno vzemi, da je tok v popolnoma hrapavem območju. Kolikokrat se poveča moč, ki jo tekočina porabi za trenje?
---
Osemkrat. Izguba tlaka naraste s kvadratom pretoka, torej štirikrat. Moč je $P = Q\,\Delta p$, zato se zraven podvoji še $Q$: $2 \cdot 4 = 8$.
:::

## Rešeni primeri

### Primer 1: rastlinsko olje v polnilnici

V živilskem obratu črpajo repično olje iz rezervoarja do polnilne linije skozi $15\,\mathrm{m}$ vodoravne gladke cevi z notranjim premerom $40\,\mathrm{mm}$. Olje ima gostoto $915\,\mathrm{kg/m^3}$ in viskoznost $60\,\mathrm{mPa\cdot s}$, teče pa s povprečno hitrostjo $0{,}80\,\mathrm{m/s}$. Kolikšna je izguba tlaka zaradi trenja?

**Podatki:** $L = 15\,\mathrm{m}$, $D = 0{,}040\,\mathrm{m}$, $\rho = 915\,\mathrm{kg/m^3}$, $\mu = 0{,}060\,\mathrm{Pa\cdot s}$, $v = 0{,}80\,\mathrm{m/s}$
**Iščemo:** izgubo tlaka $\Delta p_\mathrm{tr}$

:::formula
$\mathrm{Re} = \dfrac{\rho v D}{\mu}$, laminarno $f = \dfrac{64}{\mathrm{Re}}$, nato $\Delta p_\mathrm{tr} = f\,\dfrac{L}{D}\,\dfrac{\rho v^2}{2}$
:::

**Rešitev:**

1. Najprej režim, ker določa formulo za $f$: $\mathrm{Re} = \dfrac{915 \cdot 0{,}80 \cdot 0{,}040}{0{,}060} = 488$. Tok je laminaren.
2. Koeficient trenja: $f = \dfrac{64}{488} \approx 0{,}1311$.
3. Dinamični tlak:

$$\dfrac{\rho v^2}{2} = \dfrac{915 \cdot 0{,}80^2}{2}\,\mathrm{Pa} = 292{,}8\,\mathrm{Pa}$$

4. Izguba:

$$\begin{aligned}\Delta p_\mathrm{tr} &= 0{,}1311 \cdot \dfrac{15}{0{,}040} \cdot 292{,}8\,\mathrm{Pa} \\ &\approx 1{,}44 \cdot 10^4\,\mathrm{Pa}\end{aligned}$$

5. Kontrola s Hagen-Poiseuillovim zakonom:

$$\begin{aligned}&\dfrac{32 \cdot 0{,}060 \cdot 15 \cdot 0{,}80}{0{,}040^2}\,\mathrm{Pa} \\ &\quad = 14\,400\,\mathrm{Pa}\end{aligned}$$

Poti se ujemata.

6. Odgovor: zaradi trenja se tlak zmanjša za približno $14{,}4\,\mathrm{kPa}$.

### Primer 2: obtočna črpalka za ogrevanje stavbe

Po zaprtem ogrevalnem krogu večstanovanjske stavbe kroži voda s temperaturo $60\,^\circ\mathrm{C}$ ($\rho = 983\,\mathrm{kg/m^3}$, $\mu = 0{,}467\,\mathrm{mPa\cdot s}$) s pretokom $1{,}2\,\mathrm{L/s}$. Jeklena cev ($\varepsilon = 0{,}05\,\mathrm{mm}$) ima notranji premer $40\,\mathrm{mm}$ in skupno dolžino $80\,\mathrm{m}$. V krogu so 6 kolen ($K = 0{,}9$), 2 krogelna ventila ($K = 0{,}2$) in regulacijski ventil ($K = 4{,}0$). Najvišji radiator je $12\,\mathrm{m}$ nad črpalko. Kolikšno razliko tlakov in električno moč potrebuje črpalka z izkoristkom $0{,}60$?

**Podatki:** $\rho = 983\,\mathrm{kg/m^3}$, $\mu = 4{,}67 \cdot 10^{-4}\,\mathrm{Pa\cdot s}$, $Q = 1{,}2 \cdot 10^{-3}\,\mathrm{m^3/s}$, $\varepsilon = 0{,}05\,\mathrm{mm}$, $D = 0{,}040\,\mathrm{m}$, $L = 80\,\mathrm{m}$, $K$: $6 \times 0{,}9$; $2 \times 0{,}2$; $4{,}0$; višina $12\,\mathrm{m}$, $\eta = 0{,}60$
**Iščemo:** razliko tlakov $\Delta p$ in moč $P$

:::formula
$\Delta p = \left(f\,\dfrac{L}{D} + \sum K\right)\dfrac{\rho v^2}{2}$, $\quad P = \dfrac{Q\,\Delta p}{\eta}$
:::

**Rešitev:**

1. V zaprtem krogu se voda vrne na isto višino, zato se člena z višino izničita in podatek $12\,\mathrm{m}$ ne vpliva. Črpalka premaguje samo izgube.
2. Hitrost:

$$\begin{aligned}v &= \dfrac{4 \cdot 1{,}2 \cdot 10^{-3}}{\pi \cdot 0{,}040^2}\,\mathrm{m/s} \\ &\approx 0{,}955\,\mathrm{m/s}\end{aligned}$$

3. Režim: $\mathrm{Re} = \dfrac{983 \cdot 0{,}955 \cdot 0{,}040}{4{,}67 \cdot 10^{-4}} \approx 8{,}04 \cdot 10^4$, turbulentno.
4. Relativna hrapavost je $\dfrac{\varepsilon}{D} = \dfrac{0{,}05}{40} = 0{,}00125$. Vstavimo jo v Swamee-Jainov približek:

$$\begin{aligned}f &= \frac{0{,}25}{\left[\log_{10}\left(\dfrac{0{,}00125}{3{,}7} + \dfrac{5{,}74}{80\,400^{0{,}9}}\right)\right]^2} \\ &\approx 0{,}0236\end{aligned}$$

5. Trenje:

$$f\,\dfrac{L}{D} = 0{,}02363 \cdot \dfrac{80}{0{,}040} \approx 47{,}3$$

Lokalno: $\sum K = 6 \cdot 0{,}9 + 2 \cdot 0{,}2 + 4{,}0 = 9{,}8$.

6. Dinamični tlak:

$$\dfrac{983 \cdot 0{,}955^2}{2}\,\mathrm{Pa} \approx 448\,\mathrm{Pa}$$

7. Skupaj:

$$\begin{aligned}\Delta p &= (47{,}3 + 9{,}8) \cdot 448\,\mathrm{Pa} \\ &\approx 2{,}56 \cdot 10^4\,\mathrm{Pa}\end{aligned}$$

8. Moč:

$$\begin{aligned}P &= \dfrac{1{,}2 \cdot 10^{-3} \cdot 2{,}56 \cdot 10^4}{0{,}60}\,\mathrm{W} \\ &\approx 51\,\mathrm{W}\end{aligned}$$

9. Odgovor: črpalka mora ustvariti približno $25{,}6\,\mathrm{kPa}$ in potrebuje okoli $51\,\mathrm{W}$; lokalne izgube prispevajo slabo petino.

### Primer 3: tlačni cevovod male hidroelektrarne

Od zajetja do turbine vodi jeklen cevovod z dolžino $400\,\mathrm{m}$, notranjim premerom $0{,}40\,\mathrm{m}$ in hrapavostjo $0{,}10\,\mathrm{mm}$. Bruto padec, to je višinska razlika med gladinama zajetja in odtočnega kanala, je $60\,\mathrm{m}$. Pretok je $0{,}20\,\mathrm{m^3/s}$, kinematična viskoznost vode $1{,}31 \cdot 10^{-6}\,\mathrm{m^2/s}$, gostota $1000\,\mathrm{kg/m^3}$. Lokalni koeficienti so: vstop $0{,}5$, tri blaga kolena po $0{,}2$, loputa $0{,}2$ in izstop v kanal $1{,}0$. Izkoristek agregata je $0{,}85$. (a) Kolikšna je izguba višine? (b) Kolikšna je električna moč? (c) Koliko bi pridobili s premerom $0{,}50\,\mathrm{m}$?

**Podatki:** $L = 400\,\mathrm{m}$, $D = 0{,}40\,\mathrm{m}$, $\varepsilon = 0{,}10\,\mathrm{mm}$, $z_1 - z_2 = 60\,\mathrm{m}$, $Q = 0{,}20\,\mathrm{m^3/s}$, $\nu = 1{,}31 \cdot 10^{-6}\,\mathrm{m^2/s}$, $\rho = 1000\,\mathrm{kg/m^3}$, $K$: $0{,}5$; $3 \times 0{,}2$; $0{,}2$; $1{,}0$; $\eta = 0{,}85$; drugi premer $0{,}50\,\mathrm{m}$
**Iščemo:** $h_\mathrm{izg}$, $P$ in moč pri večjem premeru

:::formula
$h_\mathrm{t} = z_1 - z_2 - h_\mathrm{izg}$, $\quad h_\mathrm{izg} = \left(f\,\dfrac{L}{D} + \sum K\right)\dfrac{v^2}{2g}$, $\quad P = \eta\rho g Q h_\mathrm{t}$
:::

**Rešitev:**

1. Točki izberemo na obeh gladinah: tam je tlak zračni, hitrost pa zanemarljiva. Od Bernoullijeve enačbe ostane $z_1 - z_2 = h_\mathrm{t} + h_\mathrm{izg}$.
2. Hitrost:

$$v = \dfrac{4 \cdot 0{,}20}{\pi \cdot 0{,}40^2}\,\mathrm{m/s} \approx 1{,}592\,\mathrm{m/s}$$

3. $\mathrm{Re} = \dfrac{vD}{\nu} = \dfrac{1{,}592 \cdot 0{,}40}{1{,}31 \cdot 10^{-6}} \approx 4{,}86 \cdot 10^5$ in $\dfrac{\varepsilon}{D} = \dfrac{0{,}10}{400} = 0{,}00025$, zato po Swamee-Jainu $f \approx 0{,}0160$.
4. Seštejemo: $f\,\dfrac{L}{D} \approx 0{,}0160 \cdot 1000 = 16{,}0$ in $\sum K = 0{,}5 + 0{,}6 + 0{,}2 + 1{,}0 = 2{,}3$.
5. Hitrostna višina:

$$\dfrac{v^2}{2g} = \dfrac{1{,}592^2}{2 \cdot 9{,}81}\,\mathrm{m} \approx 0{,}129\,\mathrm{m}$$

6. (a) $h_\mathrm{izg} = (16{,}0 + 2{,}3) \cdot 0{,}129\,\mathrm{m} \approx 2{,}36\,\mathrm{m}$, kar je $3{,}9\,\%$ bruto padca.
7. (b) Neto padec je $h_\mathrm{t} = 60 - 2{,}36 = 57{,}64\,\mathrm{m}$. Moč: $P = 0{,}85 \cdot 1000 \cdot 9{,}81 \cdot 0{,}20 \cdot 57{,}64\,\mathrm{W} \approx 9{,}61 \cdot 10^4\,\mathrm{W}$.
8. (c) Pri $D = 0{,}50\,\mathrm{m}$ je $v \approx 1{,}019\,\mathrm{m/s}$, $\mathrm{Re} \approx 3{,}89 \cdot 10^5$, $f \approx 0{,}0159$, zato $h_\mathrm{izg} = (12{,}7 + 2{,}3) \cdot 0{,}0529\,\mathrm{m} \approx 0{,}79\,\mathrm{m}$.
9. Nova moč je $P = 0{,}85 \cdot 1000 \cdot 9{,}81 \cdot 0{,}20 \cdot 59{,}21\,\mathrm{W} \approx 9{,}87 \cdot 10^4\,\mathrm{W}$.
10. Odgovor: izguba je $2{,}36\,\mathrm{m}$, moč $96{,}1\,\mathrm{kW}$. Širša cev bi dodala približno $2{,}6\,\mathrm{kW}$; ali se izplača, odločita cena cevi in število obratovalnih ur.

### Primer 4: zdaj ti – hlajenje laboratorijskega reaktorja

Stekleni reaktor v laboratoriju hladi mešanica vode in glikola iz hladilnika ($\rho = 1050\,\mathrm{kg/m^3}$, $\mu = 2{,}5\,\mathrm{mPa\cdot s}$). Teče s hitrostjo $1{,}2\,\mathrm{m/s}$ po $8{,}0\,\mathrm{m}$ gladke cevke z notranjim premerom $16\,\mathrm{mm}$. Določi izgubo tlaka zaradi trenja.

**Podatki:** $\rho = 1050\,\mathrm{kg/m^3}$, $\mu = 2{,}5 \cdot 10^{-3}\,\mathrm{Pa\cdot s}$, $v = 1{,}2\,\mathrm{m/s}$, $L = 8{,}0\,\mathrm{m}$, $D = 0{,}016\,\mathrm{m}$
**Iščemo:** $\Delta p_\mathrm{tr}$

:::formula
$f = \dfrac{0{,}316}{\mathrm{Re}^{0{,}25}}$ za gladko cev, nato $\Delta p_\mathrm{tr} = f\,\dfrac{L}{D}\,\dfrac{\rho v^2}{2}$
:::

**Rešitev:**

1. $\mathrm{Re} = \dfrac{1050 \cdot 1{,}2 \cdot 0{,}016}{2{,}5 \cdot 10^{-3}} = 8064$, torej turbulentno in v območju Blasiusove formule.
2. Dinamični tlak je $\dfrac{1050 \cdot 1{,}2^2}{2}\,\mathrm{Pa} = 756\,\mathrm{Pa}$.
3. Koeficient trenja in izgubo dokončaj sam.

:::premisli
Kolikšna sta $f$ in $\Delta p_\mathrm{tr}$?
---
$f = \dfrac{0{,}316}{8064^{0{,}25}} \approx 0{,}0333$ in $\Delta p_\mathrm{tr} = 0{,}0333 \cdot \dfrac{8{,}0}{0{,}016} \cdot 756\,\mathrm{Pa} \approx 12{,}6\,\mathrm{kPa}$. Priključki in hladilni plašč reaktorja bi dodali še lokalne izgube, ki so v takih krogih pogosto večje od trenja.
:::

## Pogoste napake

- **»Dvakrat širša cev, dvakrat manjša izguba.«** V enačbi je res $L/D$, vendar se pri istem pretoku spremeni tudi hitrost. Ta v $v^2$ prinese še $D^{-4}$. Pri predpisanem pretoku razmišljaj z $D^5$.
- **Formula $64/\mathrm{Re}$ za vsak tok.** Pri $\mathrm{Re} = 60\,000$ bi dala $f \approx 0{,}001$, skoraj dvajsetkrat premalo. Velja samo za laminarni tok, zato je prvi korak vedno izračun Re.
- **Zamenjan koeficient.** Fanningov $f$ iz tuje tabele, vstavljen v Darcy-Weisbachovo enačbo, da štirikrat premajhno izgubo. Preveri laminarno formulo v viru: $64/\mathrm{Re}$ je Darcyjev, $16/\mathrm{Re}$ Fanningov.
- **»Razlika tlakov je isto kot izguba.«** To drži le v vodoravni cevi s stalnim premerom brez črpalke. V cevi, ki se dviga, tlak pada tudi zaradi višine, v razširitvi pa lahko kljub izgubi celo naraste (Naloga 3).
- **Višina v zaprtem krogu.** Kdor v Primeru 2 prišteje $12\,\mathrm{m}$, izbere veliko premočno črpalko. Kar voda pridobi pri spuščanju, pokrije dvig.

## Povzetek

- **Darcy-Weisbachova enačba** velja za laminarni in turbulentni tok:

$$\Delta p_\mathrm{tr} = f\,\frac{L}{D}\,\frac{\rho v^2}{2}$$

- **Laminarno** ($\mathrm{Re} < 2100$): $f = 64/\mathrm{Re}$, hrapavost ne vpliva.
- **Turbulentno** ($\mathrm{Re} > 4000$): $f$ je odvisen od Re in $\varepsilon/D$ (Colebrook, Swamee-Jain, Moodyjev diagram); v popolnoma hrapavem območju le od $\varepsilon/D$.
- **Lokalna izguba** v kolenu, ventilu ali vstopu: $\Delta p_\mathrm{lok} = K\rho v^2/2$.
- **Skupna izguba višine** gre v posplošeno Bernoullijevo enačbo:

$$h_\mathrm{izg} = \left(f\,\frac{L}{D} + \sum K\right)\frac{v^2}{2g}$$

- Pri danem pretoku in stalnem $f$ je izguba zaradi trenja sorazmerna s $Q^2/D^5$.

## Za izpit

Znati moraš povedati:

- Definicijo Darcyjevega koeficienta trenja in Darcy-Weisbachovo enačbo s pogoji: stacionaren, polno razvit tok nestisljive tekočine v ravni cevi s stalnim premerom.
- Izpeljavo enačbe iz ravnovesja tlačnih in strižnih sil ter dokaz, da je v laminarnem toku $f = 64/\mathrm{Re}$.
- Tri območja Moodyjevega diagrama in od česa je v vsakem odvisen $f$.
- Definiciji koeficienta lokalne izgube in ekvivalentne dolžine; Borda-Carnotov izrek z dokazom.
- Posplošeno Bernoullijevo enačbo s črpalko, turbino in izgubami; pomen vsakega člena.

### Naloga 1

Požarni bazen napaja iztok za gasilsko vozilo po pocinkanem cevovodu z dolžino $300\,\mathrm{m}$, premerom $150\,\mathrm{mm}$ in hrapavostjo $0{,}15\,\mathrm{mm}$. Gladina bazena je $8{,}0\,\mathrm{m}$ nad iztokom, kjer voda prosto izteka v zrak. Lokalni koeficienti: vstop $0{,}5$, štiri kolena po $0{,}9$, zasun $0{,}2$. Za vodo vzemi $\rho = 998\,\mathrm{kg/m^3}$ in $\nu = 1{,}0 \cdot 10^{-6}\,\mathrm{m^2/s}$. (a) Kolikšen pretok da cevovod brez črpalke? (b) Kolikšno višino in električno moč potrebuje črpalka z izkoristkom $0{,}70$, da se pretok podvoji?

**Rešitev:**

1. Bernoullijeva enačba med gladino in curkom ($p_1 = p_2$, $v_1 \approx 0$): $H = \left(1 + f\,\dfrac{L}{D} + \sum K\right)\dfrac{v^2}{2g}$, kjer je $H = 8{,}0\,\mathrm{m}$, enica pa je kinetična energija curka.
2. Stalnice: $\dfrac{L}{D} = \dfrac{300}{0{,}150} = 2000$ in $1 + \sum K = 1 + 0{,}5 + 3{,}6 + 0{,}2 = 5{,}3$.
3. Neznana sta $v$ in $f$, zato računamo s ponavljanjem. Začnemo v popolnoma hrapavem območju z $\varepsilon/D = 0{,}001$: $f_0 = \dfrac{0{,}25}{[\log_{10}(0{,}001/3{,}7)]^2} \approx 0{,}0196$.
4. Prvi približek: $v = \sqrt{\dfrac{2 \cdot 9{,}81 \cdot 8{,}0}{0{,}0196 \cdot 2000 + 5{,}3}}\,\mathrm{m/s} \approx 1{,}88\,\mathrm{m/s}$, $\mathrm{Re} \approx 2{,}82 \cdot 10^5$, nov $f \approx 0{,}0208$.
5. Drugi približek: $v = \sqrt{\dfrac{156{,}96}{0{,}0208 \cdot 2000 + 5{,}3}}\,\mathrm{m/s} \approx 1{,}83\,\mathrm{m/s}$, $\mathrm{Re} \approx 2{,}74 \cdot 10^5$, $f \approx 0{,}0208$. Vrednost se ne spremeni več.
6. (a) $Q = \dfrac{\pi \cdot 0{,}150^2}{4} \cdot 1{,}828\,\mathrm{m^3/s} \approx 0{,}0323\,\mathrm{m^3/s}$, torej $32{,}3\,\mathrm{L/s}$.
7. (b) Pri dvojnem pretoku je $v = 3{,}656\,\mathrm{m/s}$, $\mathrm{Re} \approx 5{,}48 \cdot 10^5$ in $f \approx 0{,}0203$.
8. Potrebna višina:

$$\begin{aligned}&\left(0{,}0203 \cdot 2000 + 5{,}3\right) \cdot \dfrac{3{,}656^2}{2 \cdot 9{,}81}\,\mathrm{m} \\ &\quad \approx 31{,}3\,\mathrm{m}\end{aligned}$$

9. Bazen prispeva $8{,}0\,\mathrm{m}$, črpalka preostanek: $h_\mathrm{č} \approx 23{,}3\,\mathrm{m}$.
10. Moč:

$$\begin{aligned}P &= \dfrac{998 \cdot 9{,}81 \cdot 0{,}0646 \cdot 23{,}3}{0{,}70}\,\mathrm{W} \\ &\approx 2{,}1 \cdot 10^4\,\mathrm{W}\end{aligned}$$

11. Odgovor: brez črpalke teče $32{,}3\,\mathrm{L/s}$. Za dvojni pretok potrebujemo črpalko z višino okoli $23{,}3\,\mathrm{m}$ in močjo okoli $21\,\mathrm{kW}$.

### Naloga 2

Natančno navedi Darcy-Weisbachovo enačbo s pogoji in jo izpelji. Dokaži, da je v laminarnem toku $f = 64/\mathrm{Re}$. Nato utemelji, ali drži trditev vodje gradbišča: »Če iz gradbene jame črpamo dvakrat več, se izguba v cevi vedno podvoji.« Obravnavaj vodo v popolnoma hrapavi cevi in gosto bentonitno zmes (suspenzijo gline za oporo izkopa), ki jo za to nalogo obravnavaj kot newtonsko tekočino v laminarnem toku.

**Rešitev:**

1. Pogoji: stacionaren, polno razvit tok nestisljive tekočine v ravni okrogli cevi s stalnim $D$. Trditev: $\Delta p_\mathrm{tr} = f\,\dfrac{L}{D}\,\dfrac{\rho v^2}{2}$, kjer je $f = \dfrac{8\tau_\mathrm{s}}{\rho v^2}$.
2. Polno razvit tok nima pospeška, zato je vsota sil na vodoravni valj tekočine nič: $\Delta p_\mathrm{tr}\,\dfrac{\pi D^2}{4} = \tau_\mathrm{s}\pi D L$, torej $\Delta p_\mathrm{tr} = \dfrac{4\tau_\mathrm{s} L}{D}$.
3. Vstavimo $\tau_\mathrm{s} = \dfrac{f\rho v^2}{8}$ in dobimo trditev.
4. Laminarno velja še $\Delta p_\mathrm{tr} = \dfrac{32\mu L v}{D^2}$. Izenačimo in izrazimo: $f = \dfrac{64\mu}{\rho v D} = \dfrac{64}{\mathrm{Re}}$.
5. Voda v popolnoma hrapavi cevi: $f$ je odvisen le od $\varepsilon/D$, ki se ne spremeni. Izguba je sorazmerna s $Q^2$ in se **početveri**.
6. Laminarna zmes: $\Delta p_\mathrm{tr} \propto \mu L v/D^2$, torej se z dvojnim pretokom izguba **podvoji**, dokler je tudi pri novem pretoku $\mathrm{Re} < 2100$.
7. Odgovor: trditev v splošnem ne drži. Velja za laminarni tok, v hrapavi turbulentni cevi je faktor 4, v vmesnem turbulentnem območju pa nekaj manj kot 4.

### Naloga 3

V cevni reaktor (cev, v kateri med pretokom poteka kemijska reakcija) teče raztopina z gostoto $1000\,\mathrm{kg/m^3}$. Dovodna cev s premerom $50\,\mathrm{mm}$ se nenadoma razširi v reaktorsko cev s premerom $100\,\mathrm{mm}$; hitrost v dovodni cevi je $3{,}0\,\mathrm{m/s}$, tok je turbulenten. Manometer za razširitvijo kaže višji tlak kot pred njo, zato tehnik sklepa, da izgube ni. Izračunaj izgubo in spremembo tlaka ter sklep presodi.

**Rešitev:**

1. Kontinuiteta:

$$\begin{aligned}v_2 &= v_1\left(\dfrac{D_1}{D_2}\right)^2 \\ &= 3{,}0 \cdot \left(\dfrac{50}{100}\right)^2\,\mathrm{m/s} \\ &= 0{,}75\,\mathrm{m/s}\end{aligned}$$

2. Borda-Carnotova izguba:

$$\begin{aligned}\Delta p_\mathrm{lok} &= \dfrac{1000 \cdot (3{,}0 - 0{,}75)^2}{2}\,\mathrm{Pa} \\ &\approx 2531\,\mathrm{Pa}\end{aligned}$$

3. Brez izgube bi se tlak dvignil za $\dfrac{1000 \cdot (3{,}0^2 - 0{,}75^2)}{2}\,\mathrm{Pa} \approx 4219\,\mathrm{Pa}$, ker se tekočina upočasni.
4. Dejanski dvig: $p_2 - p_1 = 4219 - 2531 = 1688\,\mathrm{Pa}$.
5. Kontrola iz gibalne količine:

$$\begin{aligned}\rho v_2(v_1 - v_2) &= 1000 \cdot 0{,}75 \cdot 2{,}25\,\mathrm{Pa} \\ &= 1687{,}5\,\mathrm{Pa}\end{aligned}$$

Ujema se.

6. Odgovor: tlak res naraste za okoli $1{,}69\,\mathrm{kPa}$, kljub temu se izgubi $2{,}53\,\mathrm{kPa}$. Sklep je napačen: izgubo kaže celotni tlak $p + \rho v^2/2$, ne statični tlak na manometru.

## Drugače: Uporaba v stroki

**Gospodarni premer.** Širša cev je dražja, a zmanjša račun za elektriko. Projektanti vodovodov in hladilnih krogov seštejejo oba stroška za vso življenjsko dobo in poiščejo najmanjšo vsoto. Za vodo v črpalnih sistemih je rezultat pogosto hitrost okoli $1$ do $2\,\mathrm{m/s}$.

**Regulacija črpalk.** Priprt ventil pretok zmanjša tako, da poveča $K$, presežna energija pa v vrtincih le segreje vodo. Frekvenčni pretvornik namesto tega upočasni motor. Ker moč trenja pada približno s tretjo potenco pretoka, to pri obtočnih črpalkah prihrani veliko energije.

**Živilstvo.** Viskozne izdelke, kot sta čokoladna masa in sirup, črpajo segrete in po kratkih, širokih ceveh. V laminarnem toku nižja viskoznost neposredno zmanjša izgubo in s tem obremenitev tesnil.

**Požarna varnost.** Hidrantno omrežje preverjajo pri polnem pretoku. Pri zaprtem hidrantu manometer kaže le hidrostatični tlak; staro, z oblogami zoženo cev razkrije šele padec tlaka med odvzemom.

## Drugače: Korak za korakom s številkami

Uganka z začetka, tanjša cev: $Q = 5\,\mathrm{L/s}$, $L = 100\,\mathrm{m}$, $D = 50\,\mathrm{mm}$, voda $\rho = 998\,\mathrm{kg/m^3}$, $\mu = 1{,}0\,\mathrm{mPa\cdot s}$, $\varepsilon = 0{,}05\,\mathrm{mm}$.

1. **Hitrost** iz pretoka:

$$v = \dfrac{4 \cdot 0{,}005}{\pi \cdot 0{,}050^2}\,\mathrm{m/s} \approx 2{,}55\,\mathrm{m/s}$$

2. **Režim**: $\mathrm{Re} = \dfrac{998 \cdot 2{,}546 \cdot 0{,}050}{0{,}0010} \approx 1{,}27 \cdot 10^5$, turbulentno.
3. **Koeficient**: $\varepsilon/D = 0{,}001$ in $f \approx 0{,}0219$.
4. **Izguba**:

$$\Delta p_\mathrm{tr} = 0{,}0219 \cdot 2000 \cdot \dfrac{998 \cdot 2{,}546^2}{2}\,\mathrm{Pa} \approx 1{,}42 \cdot 10^5\,\mathrm{Pa}$$

5. **Moč** za trenje:

$$Q\,\Delta p_\mathrm{tr} = 0{,}005 \cdot 1{,}416 \cdot 10^5\,\mathrm{W} \approx 708\,\mathrm{W}$$

Ponovi s $D = 100\,\mathrm{mm}$: hitrost je štirikrat manjša ($0{,}637\,\mathrm{m/s}$), Re dvakrat manjši, $f \approx 0{,}0218$ skoraj enak. Dobiš $\Delta p_\mathrm{tr} \approx 4{,}40\,\mathrm{kPa}$ in $22\,\mathrm{W}$. Vrstni red **pretok, hitrost, Re, $f$, izguba, moč** ustreza vsaki nalogi z znanim pretokom.

## Drugače: Bolj natančno

**Tri vrste nalog.** Če sta znana $Q$ in $D$, izgubo izračunaš neposredno. Če iščeš $Q$, ponavljaš z $f$ kot v Nalogi 1. Če iščeš $D$, ugibaš premer, izračunaš izgubo in premer popravljaš; na koncu vzameš prvi večji standardni premer.

**Kinetični člen.** Povprečje kubov hitrosti ni enako kubu povprečja, zato natančna enačba vsebuje $\alpha v^2/(2g)$. V turbulentnem toku je $\alpha \approx 1{,}05$ in ga izpustimo, v laminarnem toku v okrogli cevi je $\alpha = 2$.

**Neokrogli preseki.** Za kanal s presekom $A$ in omočenim obsegom $O$ namesto premera vzamemo *hidravlični premer* $D_\mathrm{h} = 4A/O$. V turbulentnem toku je približek dober; v laminarnem se spremeni tudi številka 64, za širok raven kanal je na primer 96.

**Vstopna dolžina.** Izrek zahteva polno razvit tok. Ta se v turbulentnem toku vzpostavi po nekaj deset premerih, v laminarnem šele po približno $0{,}06\,\mathrm{Re}\,D$. V krajših ceveh je izguba večja od izračunane.

**Plini.** Gostota plina se s tlakom spreminja. Enačbo zato uporabimo le, če je izguba majhna v primerjavi z absolutnim tlakom, po praktičnem pravilu do približno $10\,\%$; sicer cev razdelimo na krajše odseke.

## Preveri se

? Katera trditev o Darcyjevem koeficientu trenja $f$ je pravilna?
- V laminarnem toku je večji v bolj hrapavi cevi.
~ Hrapavost vpliva v turbulentnem toku. V laminarnem je $f = 64/\mathrm{Re}$, v tej formuli hrapavosti ni.
- Darcy-Weisbachova enačba velja le za turbulentni tok, zato $f$ v laminarnem ni določen.
~ Enačba sledi iz ravnovesja sil in velja za oba režima. V laminarnem toku je $f = 64/\mathrm{Re}$.
+ V popolnoma hrapavem območju je odvisen samo od relativne hrapavosti.
- S hitrostjo vedno narašča, ker je pri večji hitrosti večja izguba.
~ Izguba raste zaradi $v^2$. Sam $f$ s hitrostjo pada ali v hrapavem območju ostane stalen.
> Pri dovolj velikem Re se krivulje v Moodyjevem diagramu zravnajo: šteje le še $\varepsilon/D$.

? Cevovod za hladilno vodo ima ravni odsek z dolžino $250\,\mathrm{m}$ in notranjim premerom $100\,\mathrm{mm}$. Voda ($\rho = 1000\,\mathrm{kg/m^3}$) teče s hitrostjo $1{,}5\,\mathrm{m/s}$, $f = 0{,}020$. Kolikšna je izguba tlaka v kilopaskalih?
= 56,25 kPa | 0,5
~ 112,5 | Pozabil si na polovico v dinamičnem tlaku $\rho v^2/2$.
~ 14,06 | Računal si s četrtino, kot da bi bil podan Fanningov koeficient. V tej enačbi je $f$ Darcyjev.
~ 37,5 | Hitrosti nisi kvadriral.
> $\Delta p_\mathrm{tr} = 0{,}020 \cdot \dfrac{250}{0{,}100} \cdot \dfrac{1000 \cdot 1{,}5^2}{2}\,\mathrm{Pa} = 56\,250\,\mathrm{Pa} \approx 56\,\mathrm{kPa}$.

? Študent računa izgubo za vodo ($\nu = 1{,}0 \cdot 10^{-6}\,\mathrm{m^2/s}$) s pretokom $2{,}0\,\mathrm{L/s}$ v gladki cevi s premerom $40\,\mathrm{mm}$. **Korak 1:** $v = 1{,}59\,\mathrm{m/s}$. **Korak 2:** $\mathrm{Re} \approx 63\,700$. **Korak 3:** $f = 64/\mathrm{Re} \approx 0{,}0010$. Kje je napaka?
- V koraku 1: v formuli za presek bi moral uporabiti polmer $40\,\mathrm{mm}$.
~ $40\,\mathrm{mm}$ je premer, polmer je $20\,\mathrm{mm}$. Hitrost $1{,}59\,\mathrm{m/s}$ je pravilna.
- V koraku 2: tak tok ima $\mathrm{Re}$ pod $2100$, ker je cev gladka.
~ Gladkost stene na Re ne vpliva. $\mathrm{Re} = vD/\nu$ je izračunan prav.
+ V koraku 3: tok je turbulenten, zato formula $64/\mathrm{Re}$ ne velja.
- Napake ni.
~ Dobljeni $f$ je skoraj dvajsetkrat premajhen. Preveri, v katerem režimu formula velja.
> Pri $\mathrm{Re} \approx 63\,700$ za gladko cev velja Blasius ali Swamee-Jain, ki da $f \approx 0{,}020$.

? Graf kaže izgubo tlaka v dveh ceveh. V eni teče tekočina laminarno, v drugi turbulentno v popolnoma hrapavem območju. Kaj prebereš z grafa?
:::risba graf
opis: Izguba tlaka v kilopaskalih v odvisnosti od pretoka v litrih na sekundo. Krivulja A je premica skozi točki (2; 8) in (3; 12). Krivulja B je parabola skozi točke (1; 2), (2; 8) in (3; 18). Sekata se pri pretoku 2.
x: 0 .. 4 | 1 | Q [L/s]
y: 0 .. 20 | 4 | Δp [kPa]
f: 4*x | modra | 0 .. 4
f: 2*x^2 | oranžna črtkano | 0 .. 3,1
točka: 1; 2
točka: 2; 8
točka: 3; 18
napis: 3,7; 13 | A | desno
napis: 2,8; 17,5 | B | levo
:::
- Turbulentni tok je A, ker ima pri majhnem pretoku večjo izgubo.
~ O režimu odloča oblika, ne višina. A je premica, kar pomeni sorazmernost s $Q$, torej laminarni tok.
+ Turbulentni tok je B: s trikratnim pretokom izguba naraste devetkrat.
- Turbulentni tok je B: s trikratnim pretokom izguba naraste trikrat.
~ Z grafa preberi $2\,\mathrm{kPa}$ pri $1\,\mathrm{L/s}$ in $18\,\mathrm{kPa}$ pri $3\,\mathrm{L/s}$; razmerje je 9.
> V popolnoma hrapavem območju je $f$ stalen in $\Delta p \propto Q^2$: $18/2 = 9 = 3^2$. Premica A ustreza Hagen-Poiseuillovemu zakonu.

? V vodovodni cevi se je nabral vodni kamen in notranji premer se je z $20\,\mathrm{mm}$ zmanjšal na $16\,\mathrm{mm}$. Kolikokrat se pri istem pretoku poveča izguba zaradi trenja, če se $f$ ne spremeni? Zaokroži na dve decimalki.
= 3,05 | 0,02
~ 1,25 | Upošteval si le $L/D$. Pri istem pretoku se poveča tudi hitrost.
~ 1,56 | To je razmerje hitrosti. V izgubi je hitrost na kvadrat, zraven pride še $1/D$.
~ 2,44 | To je razmerje kvadratov hitrosti; pozabil si še na $D$ v razmerju $L/D$.
> $\Delta p_\mathrm{tr} \propto D^{-5}$, zato je razmerje $(20/16)^5 = 1{,}25^5 \approx 3{,}05$. V resnici je še večje, ker obloga poveča tudi hrapavost.

<<RACUN
vrednost: 915*0.80*0.040/0.060 | 488
vrednost: 64/488*15/0.040*915*0.80^2/2/1000 | 14.4
vrednost: 4*1.2*10^-3/(pi*0.040^2) | 0.955
vrednost: 0.25/(log(0.00125/3.7+5.74/80400^0.9)/log(10))^2 | 0.0236
vrednost: (0.02363*80/0.040+9.8)*983*0.955^2/2/1000 | 25.6
vrednost: 1.2*10^-3*25600/0.60 | 51.2
vrednost: (0.0160*1000+2.3)*1.592^2/(2*9.81) | 2.36
vrednost: 0.85*1000*9.81*0.20*57.64/1000 | 96.1
vrednost: 0.85*1000*9.81*0.20*59.21/1000 | 98.7
vrednost: 0.25/(log(0.00025/3.7+5.74/486000^0.9)/log(10))^2 | 0.0160
vrednost: (0.0159*800+2.3)*1.0186^2/(2*9.81) | 0.79
vrednost: 0.316/8064^0.25*500*756/1000 | 12.6
vrednost: sqrt(156.96/(0.0208*2000+5.3)) | 1.83
vrednost: pi*0.150^2/4*1.828 | 0.0323
vrednost: (0.0203*2000+5.3)*3.656^2/(2*9.81) | 31.3
vrednost: 998*9.81*0.0646*23.3/0.70/1000 | 21.1
enako: (v1-v2)^2/2 | v2^2-v1*v2+(v1^2-v2^2)/2
vrednost: 1000*(3.0-0.75)^2/2/1000 | 2.53
vrednost: 0.0219*2000*998*2.546^2/2/1000 | 141.7
vrednost: 0.020*250/0.100*1000*1.5^2/2 | 56250
vrednost: 1000*0.75*(3.0-0.75) | 1687.5
vrednost: 1050*1.2*0.016/0.0025 | 8064
vrednost: (20/16)^5 | 3.05
>>

:::simboli
\Delta p_\mathrm{tr} | izguba tlaka zaradi trenja | \Delta p_\mathrm{tr} = f\,\frac{L}{D}\,\frac{\rho v^2}{2} | Pa
\Delta p_\mathrm{lok} | lokalna izguba tlaka | \Delta p_\mathrm{lok} = K\,\frac{\rho v^2}{2} | Pa
\Delta p | razlika tlakov, ki pokrije izgube | | Pa
f | Darcyjev koeficient trenja | f = \frac{8\tau_\mathrm{s}}{\rho v^2} | – | laminarno $64/\mathrm{Re}$
\tau_\mathrm{s} | strižna napetost na steni | \tau_\mathrm{s} = \frac{f\rho v^2}{8} | Pa
L | dolžina cevi | | m
D | notranji premer cevi | | m
\rho | gostota tekočine | \rho = \frac{m}{V} | kg/m^3
v | povprečna hitrost toka | v = \frac{4Q}{\pi D^2} | m/s
\mu | dinamična viskoznost | | Pa\,s
\nu | kinematična viskoznost | \nu = \frac{\mu}{\rho} | m^2/s
\mathrm{Re} | Reynoldsovo število | \mathrm{Re} = \frac{\rho v D}{\mu} | –
\varepsilon | hrapavost stene | | m | značilna višina izboklin
K | koeficient lokalne izgube | K = \frac{2\Delta p_\mathrm{lok}}{\rho v^2} | –
h_\mathrm{tr} | izguba višine zaradi trenja | h_\mathrm{tr} = f\,\frac{L}{D}\,\frac{v^2}{2g} | m
h_\mathrm{izg} | skupna izguba višine | h_\mathrm{izg} = \left(f\,\frac{L}{D} + \sum K\right)\frac{v^2}{2g} | m
h_\mathrm{č} | višina, ki jo doda črpalka | | m
h_\mathrm{t} | višina, ki jo odvzame turbina | | m
g | težni pospešek | | m/s^2
Q | prostorninski pretok | Q = \frac{\pi D^2 v}{4} | m^3/s
P | moč črpalke ali turbine | P = \frac{\rho g Q h_\mathrm{č}}{\eta} | W
H, H_1, H_2 | celotna višina v točki | H = \frac{p}{\rho g} + \frac{v^2}{2g} + z | m | v Nalogi 1 višina gladine
p | tlak v točki | | Pa
z | višina točke | | m
\eta | izkoristek | | –
p_1, p_2 | tlak v preseku 1 oziroma 2 | | Pa
v_1, v_2 | hitrost v preseku 1 oziroma 2 | | m/s
z_1, z_2 | višina točke 1 oziroma 2 | | m
A_1, A_2 | presek pred razširitvijo oziroma za njo | | m^2
L_\mathrm{e} | ekvivalentna dolžina lokalne izgube | L_\mathrm{e} = \frac{KD}{f} | m
:::
