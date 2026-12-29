---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V farmacevtskem obratu generator čiste pare vsako uro pretvori $100\,\mathrm{kg}$ prečiščene vode pri $20\,^\circ\mathrm{C}$ v nasičeno paro pri $5\,\mathrm{bar}$; para nato sterilizira posode in cevovode. Kolega izračuna potrebno moč grelnika: »Posoda je toga, mešala ni, torej ni dela. Po prvem zakonu je toplota enaka spremembi notranje energije.« Iz parnih tabel vzame $\Delta u = 2476{,}8\,\mathrm{kJ/kg}$ in dobi $68{,}8\,\mathrm{kW}$. Skrbno izoliran generator pa porablja $74{,}0\,\mathrm{kW}$.

Merilnik ni pokvarjen in prvi zakon velja. Kolega je pravilo za **zaprto** posodo uporabil za napravo, skozi katero snov **teče**. Poiskali bomo manjkajočih $5{,}2\,\mathrm{kW}$ in izpeljali bilanco, s katero računamo prenosnike toplote, turbine, kompresorje, sušilnike in reaktorje.

## Razlaga

### Od zaprtega k odprtemu sistemu

Prvi zakon že poznaš za zaprt sistem. Dogovor o predznakih v tej lekciji: toplota $Q$ in delo $W$ sta pozitivna, kadar ju sistem **prejme**. (V strojništvu delo pogosto štejejo kot pozitivno, kadar ga sistem odda; tedaj se predznak pri delu obrne.)

**Definicija.** **Zaprt sistem** s okolico izmenjuje energijo, snovi pa ne. **Odprt sistem** izmenjuje oboje.

Za zaprt sistem, ki miruje, je $Q + W = \Delta U$. Pri odprtem se spremenita dve stvari:

1. Snov, ki vstopi, prinese svojo energijo: notranjo $u$, kinetično $v^2/2$ in potencialno $gz$ (vse na kilogram).
2. Okolica mora snov v sistem **potisniti**, sistem pa jo mora na izstopu **iztisniti**. To je delo, tudi če v napravi ni nobene gredi.

Druge točke kolega ni upošteval.

:::risba skica
opis: Odprt sistem s stacionarnim tokom. V škatlo z leve vstopa masni tok z entalpijo h₁, hitrostjo v₁ in višino z₁, desno izstopa z vrednostmi h₂, v₂, z₂. Od spodaj v sistem vstopa toplotni tok, od zgoraj tehnična moč po gredi. Črtkana črta je meja sistema.
območje: 0; 0 .. 330; 200
pravokotnik: 118; 65 .. 212; 135 | modra
napis: 165; 108 | odprt
napis: 165; 90 | sistem
puščica: 5; 100 -> 118; 100
napis: 50; 114 | ṁ
napis: 50; 84 | h₁, v₁, z₁
puščica: 212; 100 -> 325; 100
napis: 280; 114 | ṁ
napis: 280; 84 | h₂, v₂, z₂
puščica: 165; 8 -> 165; 65
napis: 173; 18 | toplotni tok | desno
puščica: 165; 192 -> 165; 135
napis: 173; 184 | tehnična moč | desno
črta: 100; 48 -> 230; 48 -> 230; 152 -> 100; 152 -> 100; 48 | siva črtkano
:::

### Tlačno delo in entalpija

**Izpeljava.** Skozi vstopni presek s ploščino $A$ pri tlaku $p$ potiskamo delček snovi z maso $\delta m$. Sila okoliške tekočine je $pA$. Da delček vstopi, ga premakne za njegovo dolžino $\delta l$ in opravi delo

$$pA\,\delta l = p\,\delta V = p\hat V\,\delta m,$$

kjer je $\hat V$ **specifična prostornina** ($\mathrm{m^3/kg}$). Na kilogram vstopne snovi torej pride **tlačno delo** (delo toka) $p\hat V$. Na izstopu enako velik izraz z izstopnimi vrednostmi pomeni delo, ki ga sistem odda. Ker $u$ in $p\hat V$ s tokom potujeta skupaj, ju združimo.

**Definicija.** **Specifična entalpija** je

$$h = u + p\hat V.$$

Enota je $\mathrm{J/kg}$. Entalpija je veličina stanja, ker so take $u$, $p$ in $\hat V$. V toku ima nazoren pomen: energija, ki jo kilogram tekočine nosi s seboj (brez kinetične in potencialne), skupaj z delom, s katerim ga potisnemo čez mejo.

Zdaj lahko preverimo kolega. Za nasičeno paro pri $5\,\mathrm{bar}$ je $\hat V = 0{,}3748\,\mathrm{m^3/kg}$ in $p\hat V = 500\,\mathrm{kPa} \cdot 0{,}3748\,\mathrm{m^3/kg} \approx 187{,}4\,\mathrm{kJ/kg}$; pri vodi je ta člen le okoli $0{,}5\,\mathrm{kJ/kg}$. Na $100\,\mathrm{kg/h}$ znese razlika približno $5{,}2\,\mathrm{kW}$. To je moč, s katero para na izstopu odriva paro pred seboj.

V skici izvleci kilogram pare iz generatorja in opazuj, kako raste ploščina pod silo. Nato zamenjaj tlak: najprej napovej, ali bo delo pri $10\,\mathrm{bar}$ dvakrat tolikšno kot pri $5\,\mathrm{bar}$.

:::skica tlacno-delo/para
opis: Interaktivna skica. Kilogram nasičene pare pri 5 bar izteka iz generatorja v cev s presekom 100 cm² in odriva paro pred seboj s silo 5 kN na poti 37,5 m, kar je 187 kJ dela. Učenec premika čelo pare in izbira tlak 2, 5 ali 10 bar. Stolpca primerjata toploto z upoštevanim tlačnim delom in kolegov račun samo z notranjo energijo.
:::

Pri $10\,\mathrm{bar}$ je sila dvakrat večja, pot pa skoraj za polovico krajša, zato se tlačno delo poveča le s $187$ na $194\,\mathrm{kJ/kg}$. Kolegov primanjkljaj torej ni posebnost izbranega tlaka: pri 2, 5 in 10 barih mu manjka približno $5\,\mathrm{kW}$.

### Energijska bilanca odprtega sistema

**Izrek.** Naj bodo v vsakem vstopnem in izstopnem preseku lastnosti toka enakomerne, druge oblike energije (električna v polju, jedrska, površinska) pa zanemarljive. Za energijo $E$ snovi v sistemu velja

$$\frac{\mathrm{d}E}{\mathrm{d}t} = \dot Q + \dot W_t + \sum_\mathrm{vst}\dot m\,e_t - \sum_\mathrm{izst}\dot m\,e_t,$$

$$e_t = h + \frac{v^2}{2} + gz.$$

Tu je $\dot Q$ toplotni tok v sistem, $\dot W_t$ pa **tehnična moč**: vse delo razen tlačnega dela tokov na časovno enoto, na primer moč gredi. Pri togi posodi drugega mehanskega dela na meji ni.

**Dokaz.** Energija sistema se v kratkem času $\delta t$ spremeni zaradi prejete toplote $\dot Q\,\delta t$, tehničnega dela $\dot W_t\,\delta t$ in tokov. Vsak vstopni tok prinese $\dot m\,\delta t\,(u + v^2/2 + gz)$, okolica pa ob tem na sistemu opravi še tlačno delo $\dot m\,\delta t\,p\hat V$. Vsota je $\dot m\,\delta t\,(h + v^2/2 + gz)$. Pri izstopnih tokovih je vse enako, le z minusom. Seštejemo, delimo z $\delta t$ in vzamemo limito $\delta t \to 0$. ∎

**Posledica (stacionarno stanje, en vstop in en izstop).** Leva stran je $0$, snovna bilanca da $\dot m_1 = \dot m_2 = \dot m$, zato je

$$\dot Q + \dot W_t = \dot m\left[\Delta h + \frac{\Delta(v^2)}{2} + g\,\Delta z\right],$$

kjer $\Delta$ pomeni izstop minus vstop, $\Delta(v^2) = v_2^2 - v_1^2$.

Primerjaj stari in novi zapis:

| | Zaprt | Odprt |
|---|---|---|
| veličina | $\Delta U$ | $\dot m\,\Delta h$ |
| primerja | čas | kraj |
| delo | vse | tehnično |

Stolpec »Zaprt« velja za mirujoč sistem ($Q + W = \Delta U$), stolpec »Odprt« za stacionaren tok z zanemarljivima spremembama kinetične in potencialne energije ($\dot Q + \dot W_t = \dot m\,\Delta h$). Pri zaprtem $\Delta$ pomeni konec minus začetek (dva trenutka), pri odprtem izstop minus vstop (dve mesti).

Entalpijo si srečal že pri zaprtem sistemu: pri stalnem tlaku in samo prostorninskem delu je $Q = \Delta H$. Oznaka je ista, razlog drugačen. Tam mora biti tlak stalen, v odprtem sistemu pa ne: entalpija v bilanci nastopa zaradi tlačnega dela na vstopu in izstopu, tudi kadar je $p_1 \neq p_2$.

### Kdaj smemo zanemariti hitrost in višino

Vodo segrejemo za $1\,\mathrm{K}$ s približno $4{,}19\,\mathrm{kJ/kg}$. Ista energija kilogram vode iz mirovanja pospeši na hitrost

$$v = \sqrt{2 \cdot 4190}\,\mathrm{m/s} \approx 92\,\mathrm{m/s}$$

ali ga dvigne za

$$\Delta z = \frac{4190}{9{,}81}\,\mathrm{m} \approx 427\,\mathrm{m}.$$

V prenosniku toplote, kjer se temperatura spremeni za deset kelvinov, sta zato običajni hitrost in višina nepomembni. Pri šobah, turbinah in črpalkah za velike višine pa to presodimo s številkami. Pazi na enote: $v^2/2$ dobiš v $\mathrm{J/kg}$, tabele dajo $h$ v $\mathrm{kJ/kg}$.

### Ista bilanca, različne naprave

Vrstice veljajo za stacionarno stanje z zanemarljivima spremembama kinetične in potencialne energije:

| Naprava | Bilanca |
|---|---|
| grelnik, hladilnik | $\dot Q = \dot m\,\Delta h$ |
| kompresor, turbina | $\dot W_t = \dot m\,\Delta h$ |
| dušilni ventil | $h_2 = h_1$ |

V grelniku ni tehničnega dela, kompresor in turbino smo privzeli kot toplotno izolirana, v dušilnem ventilu ni ne toplote ne tehničnega dela. Enako kot ventil obravnavamo izoliran mešalnik, le da je tokov več:

$$\sum_\mathrm{vst}\dot m\,h = \sum_\mathrm{izst}\dot m\,h.$$

V dvocevnem prenosniku toplote postavimo mejo okoli *obeh* tokov: če je navzven izoliran, topli tok odda toliko, kolikor hladni prejme.

:::premisli
Nasičeno paro s $5\,\mathrm{bar}$ ($h = 2748\,\mathrm{kJ/kg}$) v izoliranem redukcijskem ventilu dušimo na $2\,\mathrm{bar}$. Pri $2\,\mathrm{bar}$ ima nasičena para ($120\,^\circ\mathrm{C}$) $h = 2706\,\mathrm{kJ/kg}$, para pri $150\,^\circ\mathrm{C}$ pa $2769\,\mathrm{kJ/kg}$. Ali se del pare v ventilu utekočini?
---
Ne. Entalpija ostane $2748\,\mathrm{kJ/kg}$, kar je več kot pri nasičeni pari z $2\,\mathrm{bar}$. Za ventilom je zato para pregreta: z linearno interpolacijo dobiš približno $140\,^\circ\mathrm{C}$. Temperatura se zniža s $152$ na $140\,^\circ\mathrm{C}$, vendar je nad vreliščem pri novem tlaku.
:::

### Kako izračunamo entalpijo toka

Absolutne vrednosti $h$ ne poznamo, izračunamo le razliko glede na **referenčno stanje**, ki mu pripišemo $h = 0$. Za tekočino, trdnino ali idealni plin brez fazne spremembe in s stalno specifično toplotno kapaciteto $c_p$ je

$$h(T) = c_p\,(T - T_\mathrm{ref}).$$

Pri idealnem plinu to velja pri poljubnem tlaku, pri tekočini in trdnini pa kot dober približek, dokler so spremembe tlaka zmerne. Če se $c_p$ s temperaturo opazno spreminja, vzamemo integral $\int_{T_\mathrm{ref}}^{T}c_p\,\mathrm{d}T'$ ali povprečno vrednost na tem intervalu.

Pri fazni spremembi dodamo talilno ali izparilno entalpijo. Ker je $h$ veličina stanja, si pot od vstopa do izstopa izberemo sami: segrej tekočino do vrelišča, izpari jo, segrej paro.

**Izrek.** V stacionarnem stanju brez kemijske reakcije izbira referenčnih stanj ne vpliva na $\dot Q + \dot W_t$, če za isto snov v vseh tokovih uporabimo isto referenčno stanje.

**Dokaz.** Sprememba reference sestavine $i$ prišteje njeni entalpiji povsod isto konstanto $a_i$. Razlika izstop minus vstop se spremeni za $\sum_i a_i(\sum_\mathrm{izst}\dot m_i - \sum_\mathrm{vst}\dot m_i)$. Snovna bilanca vsake sestavine pove, da je oklepaj enak nič. ∎

Zato je snovna bilanca prvi korak energijske in zato ne smeš mešati tabel z različnima referencama za isto snov.

### Ko v toku poteka reakcija

Reaktanti in produkti so različne snovi, zato se konstante ne pokrajšajo. Z $\bar h_i$ označimo molsko entalpijo snovi $i$ glede na *isto snov* pri $25\,^\circ\mathrm{C}$.

Entalpijo mešanja zanemarimo. Da bodo različne snovi primerljive, vsaki $\bar h_i$ prištejemo **tvorbeno entalpijo** $\Delta_\mathrm{tv}H_i$: spremembo entalpije, ko mol snovi pri $25\,^\circ\mathrm{C}$ nastane iz elementov.

**Izpeljava.** Iz snovne bilance je $\dot n_{i,\mathrm{izst}} - \dot n_{i,\mathrm{vst}} = \nu_i\dot\xi$, kjer je $\dot\xi$ doseg reakcije na časovno enoto, $\nu_i$ pa stehiometrijski koeficient (reaktanti negativni). Tvorbene entalpije v razliki izstop − vstop zato dajo $\dot\xi\sum_i\nu_i\Delta_\mathrm{tv}H_i = \dot\xi\,\Delta_\mathrm{r}H$, kjer je $\Delta_\mathrm{r}H$ reakcijska entalpija pri $25\,^\circ\mathrm{C}$. Dobimo

$$\dot Q + \dot W_t = \sum_\mathrm{izst}\dot n_i\bar h_i - \sum_\mathrm{vst}\dot n_i\bar h_i + \dot\xi\,\Delta_\mathrm{r}H.$$

Eksotermna reakcija ima $\Delta_\mathrm{r}H < 0$: če naj izstopni tok ostane pri isti temperaturi kot vstopni, je $\dot Q$ (brez dela) negativen in reaktor hladimo.

:::premisli
V izolirano posodo z mešalom, ki vodi oddaja $2\,\mathrm{kW}$, teče $1\,\mathrm{kg/s}$ vode in prav toliko je odteka. Se voda opazno segreje? In če pretok ustavimo?
---
S pretokom se segreje za $\Delta T = 2/(1 \cdot 4{,}19) \approx 0{,}5\,\mathrm{K}$, ker energijo sproti odnaša tok. Brez pretoka stacionarnega stanja v izolirani posodi ni: akumulacija je $2\,\mathrm{kW}$ in temperatura ves čas narašča. Ista moč, drugačen člen bilance.
:::

### Postopek

(1) Nariši shemo in mejo; reši snovno bilanco. (2) Presodi: odprt ali zaprt, stacionaren ali ne. (3) Črtaj člene, ki so nič ali zanemarljivi, in povej, zakaj. (4) Izberi referenčna stanja in določi $h$ vsakega toka (tabela ali $c_p$ in fazne spremembe). (5) Izračunaj neznani člen v enotnih enotah. (6) Preveri predznak: ali se res segreva tisto, kar prejema energijo?

## Rešeni primeri

### Primer 1 (lažji)

Vodo za injekcije hranijo pri $80\,^\circ\mathrm{C}$, na polnilni liniji pa jo potrebujejo pri $25\,^\circ\mathrm{C}$. V izoliranem prenosniku toplote ohladijo $1200\,\mathrm{kg/h}$ te vode s hladilno vodo, ki se segreje s $6$ na $12\,^\circ\mathrm{C}$. Kolikšen toplotni tok se prenese in koliko hladilne vode potrebujejo?

**Podatki:** $\dot m_1 = 1200\,\mathrm{kg/h}$, $T_1 = 80\,^\circ\mathrm{C}$, $T_2 = 25\,^\circ\mathrm{C}$, hladilna voda s $6$ na $12\,^\circ\mathrm{C}$, $c_p = 4{,}19\,\mathrm{kJ/(kg\,K)}$ za oba tokova
**Iščemo:** preneseni toplotni tok $\Phi$ in tok hladilne vode $\dot m_h$

:::formula
$\Phi = \dot m_1c_p(T_1 - T_2) = \dot m_hc_p\,\Delta T_h$
:::

**Rešitev:**

1. Meja okoli tople vode: dela ni, hitrost in višina sta zanemarljivi, zato je oddani tok
   $$\Phi = \frac{1200}{3600} \cdot 4{,}19 \cdot 55\,\mathrm{kW} \approx 76{,}8\,\mathrm{kW}$$
2. Meja okoli celega prenosnika: navzven je izoliran, zato hladilna voda prejme prav toliko.
3. Ker je $c_p$ pri obeh tokovih isti, se pokrajša:
   $$\dot m_h = 1200 \cdot \frac{55}{6}\,\mathrm{kg/h} = 11\,000\,\mathrm{kg/h}$$
4. Odgovor: prenese se približno $77\,\mathrm{kW}$, hladilne vode potrebujejo $11\,000\,\mathrm{kg/h}$. Tok je velik, ker se sme segreti le za $6\,\mathrm{K}$.

### Primer 2

V živilskem obratu paradižnikovo kašo segrevajo z neposrednim vbrizgom pare. Dotok je $2000\,\mathrm{kg/h}$ kaše pri $20\,^\circ\mathrm{C}$ s $6{,}0\,\%$ suhe snovi, para je nasičena pri $3\,\mathrm{bar}$ ($h_p = 2724{,}9\,\mathrm{kJ/kg}$) in se v kaši vsa utekočini. Izstop naj ima $85\,^\circ\mathrm{C}$. Mešalnik je izoliran, entalpijo mešanja zanemari. Koliko pare je potrebno in kolikšen je končni delež suhe snovi?

**Podatki:** $\dot m_k = 2000\,\mathrm{kg/h}$, $w_k = 0{,}060$, $c_{p,k} = 4{,}0\,\mathrm{kJ/(kg\,K)}$, $T_1 = 20\,^\circ\mathrm{C}$, $T_2 = 85\,^\circ\mathrm{C}$, $h_p = 2724{,}9\,\mathrm{kJ/kg}$, voda pri $85\,^\circ\mathrm{C}$: $h_v = 356{,}0\,\mathrm{kJ/kg}$ (parne tabele)
**Iščemo:** tok pare $\dot m_p$, končni delež $w$

:::formula
$\dot m_kc_{p,k}(T_2 - T_1) = \dot m_p(h_p - h_v)$, $w = \dfrac{\dot m_kw_k}{\dot m_k + \dot m_p}$
:::

**Rešitev:**

1. Adiabatno mešanje: kar kaša prejme, para odda. Para se utekoči in ohladi do $85\,^\circ\mathrm{C}$, zato kilogram odda $2724{,}9 - 356{,}0 = 2368{,}9\,\mathrm{kJ}$. Obe entalpiji sta iz istih tabel, torej z isto referenco.
2. Kaša potrebuje $2000 \cdot 4{,}0 \cdot 65 = 520\,000\,\mathrm{kJ/h}$.
3. Para:
   $$\dot m_p = \frac{520\,000}{2368{,}9}\,\mathrm{kg/h} \approx 220\,\mathrm{kg/h}$$
4. Snovna bilanca suhe snovi: $w = 120/2220 \approx 0{,}054$.
5. Odgovor: potrebujejo približno $220\,\mathrm{kg/h}$ pare, kaša pa se razredči s $6{,}0\,\%$ na $5{,}4\,\%$ suhe snovi. To vodo je treba pozneje izpariti ali jo upoštevati v recepturi.

### Primer 3 (težji)

V parno turbino priteka $12{,}0\,\mathrm{kg/s}$ pare pri $40\,\mathrm{bar}$ in $400\,^\circ\mathrm{C}$ ($h_1 = 3214{,}4\,\mathrm{kJ/kg}$) s hitrostjo $50\,\mathrm{m/s}$. Izteka mokra para pri $0{,}10\,\mathrm{bar}$ s suhostjo $0{,}90$ (masni delež nasičene pare) in hitrostjo $150\,\mathrm{m/s}$. Pri tem tlaku ima vrela voda $h' = 191{,}8\,\mathrm{kJ/kg}$, izparilna entalpija je $\Delta h_\mathrm{izp} = 2392{,}1\,\mathrm{kJ/kg}$. Ohišje oddaja okolici $120\,\mathrm{kW}$ toplote. Višinsko razliko zanemari. a) Kolikšno moč daje gred? b) V kondenzatorju se para pri istem tlaku vsa utekočini do vrele vode. Koliko hladilne vode potrebujemo, če se sme segreti za $10\,\mathrm{K}$? Kinetično energijo pri b) zanemari.

**Podatki:** $\dot m = 12{,}0\,\mathrm{kg/s}$, $h_1 = 3214{,}4\,\mathrm{kJ/kg}$, $v_1 = 50\,\mathrm{m/s}$, $v_2 = 150\,\mathrm{m/s}$, $x = 0{,}90$, $h' = 191{,}8\,\mathrm{kJ/kg}$, $\Delta h_\mathrm{izp} = 2392{,}1\,\mathrm{kJ/kg}$, $\dot Q = -120\,\mathrm{kW}$, $\Delta T_h = 10\,\mathrm{K}$, $c_p = 4{,}19\,\mathrm{kJ/(kg\,K)}$
**Iščemo:** tehnično moč $\dot W_t$, tok hladilne vode $\dot m_h$

:::formula
$\dot Q + \dot W_t = \dot m\left[h_2 - h_1 + \dfrac{v_2^2 - v_1^2}{2}\right]$, $h_2 = h' + x\,\Delta h_\mathrm{izp}$
:::

**Rešitev:**

1. Izstopna entalpija je utežena po masi obeh faz:
   $$h_2 = 191{,}8 + 0{,}90 \cdot 2392{,}1 \approx 2344{,}7\,\mathrm{kJ/kg}$$
2. Sprememba entalpije: $2344{,}7 - 3214{,}4 = -869{,}7\,\mathrm{kJ/kg}$.
3. Sprememba kinetične energije: $(150^2 - 50^2)/2 = 10\,000\,\mathrm{J/kg}$, torej $+10{,}0\,\mathrm{kJ/kg}$.
4. Desna stran bilance:
   $$12{,}0 \cdot (-869{,}7 + 10{,}0)\,\mathrm{kW} \approx -10\,316\,\mathrm{kW}$$
5. Tehnična moč: $\dot W_t = -10\,316 + 120 = -10\,196\,\mathrm{kW}$. Negativen predznak pomeni, da turbina moč *odda*.
6. b) Kondenzator, meja okoli pare: $\dot Q = 12{,}0 \cdot (191{,}8 - 2344{,}7) \approx -25\,835\,\mathrm{kW}$.
7. Hladilna voda:
   $$\dot m_h = \frac{25\,835}{4{,}19 \cdot 10}\,\mathrm{kg/s} \approx 617\,\mathrm{kg/s}$$
8. Odgovor: a) gred daje približno $10{,}2\,\mathrm{MW}$; sprememba kinetične energije in toplotne izgube jo zmanjšajo vsaka za približno $1\,\%$. b) Potrebnih je približno $617\,\mathrm{kg/s}$ hladilne vode: v kondenzatorju odteče dvainpolkrat toliko energije, kot je da gred.

### Primer 4 – zdaj ti

Pri polkontinuirnem litju aluminija priteka $0{,}50\,\mathrm{kg/s}$ taline pri $700\,^\circ\mathrm{C}$, palica zapušča hlajeno območje pri $100\,^\circ\mathrm{C}$. Aluminij se strjuje pri $660\,^\circ\mathrm{C}$. Hladilna voda se segreje za $20\,\mathrm{K}$, ne izpareva, druge izgube zanemari. Obravnavaj ustaljeno litje. Koliko vode potrebujemo?

**Podatki:** $\dot m = 0{,}50\,\mathrm{kg/s}$, $c_{p,l} = 1{,}18\,\mathrm{kJ/(kg\,K)}$ (talina), $c_{p,s} = 1{,}07\,\mathrm{kJ/(kg\,K)}$ (povprečje za trdno), $\Delta h_\mathrm{tal} = 397\,\mathrm{kJ/kg}$, voda $c_p = 4{,}19\,\mathrm{kJ/(kg\,K)}$, $\Delta T_h = 20\,\mathrm{K}$
**Iščemo:** tok hladilne vode $\dot m_h$

:::formula
$-\Delta h = c_{p,l}(T_1 - T_t) + \Delta h_\mathrm{tal} + c_{p,s}(T_t - T_2)$, $\dot m_hc_p\,\Delta T_h = -\dot m\,\Delta h$
:::

**Rešitev:**

1. Pot izberemo skozi tališče. Hlajenje taline: $1{,}18 \cdot 40 = 47{,}2\,\mathrm{kJ/kg}$.
2. Strjevanje odda $397\,\mathrm{kJ/kg}$.
3. Hlajenje trdnega: $1{,}07 \cdot 560 = 599{,}2\,\mathrm{kJ/kg}$.
4. Zdaj ti: izračunaj oddani toplotni tok in tok vode.

:::premisli
Kolikšen je $\dot m_h$? Kolikšen del toplote bi izpustil, če bi pozabil na strjevanje?
---
Skupaj $47{,}2 + 397 + 599{,}2 \approx 1043\,\mathrm{kJ/kg}$, toplotni tok $0{,}50 \cdot 1043{,}4 = 521{,}7\,\mathrm{kW}$. Vode je $521{,}7/(4{,}19 \cdot 20) \approx 6{,}2\,\mathrm{kg/s}$. Strjevanje prispeva $397/1043 \approx 38\,\%$; brez njega bi bilo hlajenje močno poddimenzionirano.
:::

## Pogoste napake

- **Notranja energija namesto entalpije.** »V posodi ni gredi, torej ni dela« spregleda tlačno delo na vstopu in izstopu. Za stacionaren tok uporabi $\Delta h$. Pri tekočinah z majhno spremembo tlaka je razlika drobna, pri uparjanju in plinih pa ne.
- **Kilojouli in jouli.** $h$ iz tabel je v $\mathrm{kJ/kg}$, $v^2/2$ in $gz$ v $\mathrm{J/kg}$. Brez deljenja s $1000$ bi v Primeru 3 kinetični člen znašal $10\,000$ namesto $10$ in bi »požrl« vso moč.
- **Pozabljena fazna sprememba.** Kdor paro hladi samo s $c_p\Delta T$, izpusti izparilno entalpijo, ki je pri vodi okoli $2000\,\mathrm{kJ/kg}$. Pot do izstopa naj gre skozi vrelišče oziroma tališče.
- **Različni referenci.** Entalpija pare iz tabel (referenca voda pri $0\,^\circ\mathrm{C}$) in entalpija vode, računana od $25\,^\circ\mathrm{C}$, se ne smeta odšteti. Za isto snov uporabi eno referenco.
- **Povprečje temperatur pri mešanju.** Temperatura zmesi je povprečje, uteženo s produktom $\dot mc_p$, in to le brez faznih sprememb, reakcij in izgub.

## Povzetek

- **Tlačno delo** $p\hat V$ potisne kilogram snovi čez mejo.
- **Entalpija** ga združi z notranjo energijo:

$$h = u + p\hat V$$

- **Stacionarna bilanca** z enim vstopom in izstopom:

$$\dot Q + \dot W_t = \dot m\left[\Delta h + \frac{\Delta(v^2)}{2} + g\,\Delta z\right]$$

- $\dot Q$ in $\dot W_t$ sta pozitivna, kadar ju sistem **prejme**.
- **Dušenje** brez toplote in pri zanemarljivi spremembi hitrosti ohranja $h$, ne nujno $T$.
- **Entalpija toka** brez fazne spremembe in pri stalnem $c_p$:

$$h = c_p(T - T_\mathrm{ref})$$

- **Fazna sprememba** doda talilno ali izparilno entalpijo.
- **Reakcija** doda na izstopni strani člen $\dot\xi\,\Delta_\mathrm{r}H$.
- Pred energijsko bilanco reši snovno.

## Za izpit

Znati moraš povedati:

- razliko med zaprtim in odprtim sistemom ter med tlačnim in tehničnim delom;
- izpeljavo tlačnega dela $p\hat V$ in definicijo specifične entalpije;
- energijsko bilanco odprtega sistema z vsemi členi, predznaki in izpeljavo;
- kako iz nje dobiš bilance grelnika, turbine, dušilnega ventila in mešalnika ter s katerimi privzetki;
- zakaj izbira reference brez reakcije ne vpliva na rezultat (dokaz) in kako vključimo reakcijsko entalpijo.

### Naloga 1

V kontinuirni fermentor priteka $1000\,\mathrm{kg/h}$ raztopine glukoze pri $20\,^\circ\mathrm{C}$. Pri $32\,^\circ\mathrm{C}$ reagira $135\,\mathrm{kg/h}$ glukoze ($M = 180{,}16\,\mathrm{g/mol}$) po enačbi $\mathrm{C_6H_{12}O_6} \to 2\,\mathrm{C_2H_5OH} + 2\,\mathrm{CO_2}$. Tvorbene entalpije pri $25\,^\circ\mathrm{C}$ so v $\mathrm{kJ/mol}$: glukoza(aq) $-1262{,}2$; etanol(aq) $-288{,}3$; $\mathrm{CO_2}$(g) $-393{,}5$. Mešalo oddaja vsebini $2{,}0\,\mathrm{kW}$. Specifična toplotna kapaciteta dotoka je $3{,}8\,\mathrm{kJ/(kg\,K)}$, vsi iztoki imajo $32\,^\circ\mathrm{C}$. Zanemari rast biomase, izhlapevanje, izgube skozi stene in odvisnost reakcijske entalpije od temperature. Kolikšno hladilno moč potrebuje fermentor? Kolikšna bi bila pri enaki hitrosti reakcije v šaržnem fermentorju pri stalnih $32\,^\circ\mathrm{C}$? Do katere temperature bi se kontinuirni dotok v ustaljenem stanju segrel brez hlajenja, če bi kvasovke delale enako?

**Rešitev:**

1. Reakcijska entalpija:
   $$\Delta_\mathrm{r}H = 2 \cdot (-288{,}3) + 2 \cdot (-393{,}5) + 1262{,}2 = -101{,}4\,\mathrm{kJ/mol}$$
2. Doseg: $\dot\xi = 135/180{,}16 \approx 0{,}7493\,\mathrm{kmol/h}$. Reakcija sprošča $0{,}7493 \cdot 101\,400/3600 \approx 21{,}11\,\mathrm{kW}$.
3. Izberemo pot: dotok najprej segrejemo na $32\,^\circ\mathrm{C}$, nato reagira pri tej temperaturi. Segrevanje porabi $1000 \cdot 3{,}8 \cdot 12/3600 \approx 12{,}67\,\mathrm{kW}$.
4. Bilanca $\dot Q + \dot W_t = 12{,}67 - 21{,}11$ z $\dot W_t = 2{,}0\,\mathrm{kW}$ da
   $$\dot Q = 12{,}67 - 21{,}11 - 2{,}0 \approx -10{,}4\,\mathrm{kW}$$
5. Šaržno ni hladnega dotoka, ki bi porabljal toploto. Odvajati je treba reakcijsko toploto in moč mešala: $21{,}11 + 2{,}0 \approx 23{,}1\,\mathrm{kW}$. (Pri stalnem tlaku nastali $\mathrm{CO_2}$ odriva okolico, zato tudi tu računamo z entalpijo.)
6. Brez hlajenja se ves presežek porabi za segrevanje dotoka: $\Delta T = 23{,}11 \cdot 3600/(1000 \cdot 3{,}8) \approx 21{,}9\,\mathrm{K}$, torej približno do $41{,}9\,^\circ\mathrm{C}$. Toplotna kapaciteta produktov je pri tem ocenjena s kapaciteto dotoka.
7. Odgovor: kontinuirni fermentor potrebuje približno $10\,\mathrm{kW}$ hlajenja, šaržni pri enaki hitrosti reakcije približno $23\,\mathrm{kW}$. Več kot polovico sproščene energije v kontinuirnem prevzame hladen dotok; hlajenje je še vedno potrebno, da ostane temperatura pri $32\,^\circ\mathrm{C}$.

### Naloga 2

a) Izpelji energijsko bilanco odprtega sistema iz prvega zakona; pojasni, od kod entalpija. b) Dokaži, da se pri dušenju ohranja entalpija, in naštej privzetke. c) Utemelji, ali drži: »Pri dušenju ni ne toplote ne tehničnega dela, zato se ohranjata notranja energija in temperatura.«

**Rešitev:**

1. a) V času $\delta t$ sistem prejme $\dot Q\,\delta t$ in $\dot W_t\,\delta t$. Vstopni delček $\delta m$ prinese $\delta m(u + v^2/2 + gz)$. Da vstopi, okolica s silo $pA$ na poti $\delta l$ opravi delo $pA\,\delta l = p\hat V\delta m$. Vsota vsebuje $u + p\hat V = h$. Izstopni tokovi prispevajo enak izraz z minusom.
2. Po deljenju z $\delta t$ je $\mathrm{d}E/\mathrm{d}t = \dot Q + \dot W_t + \sum_\mathrm{vst}\dot m(h + v^2/2 + gz) - \sum_\mathrm{izst}\dot m(h + v^2/2 + gz)$.
3. b) Privzetki: stacionarno stanje, en vstop in izstop, $\dot Q = 0$, $\dot W_t = 0$, zanemarljivi spremembi $v^2/2$ in $gz$. Tedaj ostane $0 = \dot m(h_1 - h_2)$ in $h_2 = h_1$.
4. c) V splošnem ne drži. Iz $h_1 = h_2$ sledi $u_2 - u_1 = p_1\hat V_1 - p_2\hat V_2$; notranja energija ostane enaka le, če je produkt $p\hat V$ pred ventilom in za njim enak.
5. Za idealni plin je $p\hat V = RT/M$ in $h$ odvisna samo od $T$, zato so $h$, $T$ in $u$ vsi nespremenjeni. Pri realnem plinu se temperatura lahko spremeni: $\mathrm{CO_2}$ se pri dušenju s sobne temperature ohladi, vodik pa se pri zmernih tlakih malo segreje (Joule-Thomsonov pojav).

### Naloga 3

Plinski kotel naj ogrevalni vodi oddaja $30{,}0\,\mathrm{kW}$. Metan zgoreva popolno; dimni plini na mol metana vsebujejo $1{,}00\,\mathrm{mol}$ $\mathrm{CO_2}$; $2{,}00\,\mathrm{mol}$ vodne pare; $0{,}56\,\mathrm{mol}$ $\mathrm{O_2}$ in $9{,}63\,\mathrm{mol}$ $\mathrm{N_2}$. Plin in zrak vstopata pri $25\,^\circ\mathrm{C}$, dimni plini odhajajo pri $180\,^\circ\mathrm{C}$, voda se ne kondenzira. Reakcijska entalpija pri $25\,^\circ\mathrm{C}$ z vodo v plinastem stanju je $-802{,}3\,\mathrm{kJ/mol}$. Povprečne molske toplotne kapacitete v $\mathrm{J/(mol\,K)}$ so: $\mathrm{CO_2}$ $40$; $\mathrm{H_2O}$ $34$; $\mathrm{O_2}$ $30$; $\mathrm{N_2}$ $29$. Izgube skozi ohišje zanemari. Izračunaj porabo metana in izkoristek kotla glede na $802{,}3\,\mathrm{kJ/mol}$. Zakaj kondenzacijski kotel po tej definiciji lahko preseže $100\,\%$?

**Rešitev:**

1. Referenca je $25\,^\circ\mathrm{C}$, zato imata plin in zrak na vstopu $\bar h = 0$. Računamo na $1\,\mathrm{mol}$ $\mathrm{CH_4}$.
2. Toplotna kapaciteta dimnih plinov: $1 \cdot 40 + 2 \cdot 34 + 0{,}56 \cdot 30 + 9{,}63 \cdot 29 \approx 404\,\mathrm{J/K}$.
3. Plini odnesejo $0{,}404 \cdot 155 \approx 62{,}6\,\mathrm{kJ}$.
4. Bilanca (dela ni): $Q = 62{,}6 - 802{,}3 = -739{,}7\,\mathrm{kJ}$ na mol metana; kotel to odda vodi.
5. Poraba:
   $$\dot n(\mathrm{CH_4}) = \frac{30{,}0}{739{,}7}\,\mathrm{mol/s} \approx 0{,}0406\,\mathrm{mol/s}$$
   To je približno $0{,}65\,\mathrm{g/s}$.
6. Izkoristek: $739{,}7/802{,}3 \approx 0{,}922$.
7. Odgovor: kotel porabi približno $0{,}041\,\mathrm{mol/s}$ metana, izkoristek je približno $92\,\%$. Vrednost $802{,}3\,\mathrm{kJ/mol}$ predpostavlja, da voda odide kot para. Če se del pare v kotlu utekočini, se sprosti še izparilna entalpija, ki v imenovalcu ni upoštevana. Izkoristek zato lahko preseže $100\,\%$, ne da bi kršil ohranitev energije.

## Drugače: Na sliki

Pot vode v generatorju čiste pare iz uvoda, pri stalnem tlaku $5\,\mathrm{bar}$:

:::risba graf
opis: Temperatura vode v odvisnosti od specifične entalpije pri 5 bar. Od točke 84 kJ/kg in 20 °C črta skoraj premo raste do 640 kJ/kg in 152 °C, kjer voda zavre. Nato je do 2748 kJ/kg vodoravna pri 152 °C: voda se uparja.
x: 0 .. 3000 | 500 | h [kJ/kg]
y: 0 .. 200 | 50 | T [°C]
črta: 84; 20 -> 640; 152 -> 2748; 152 | modra debelo
točka: 84; 20 | vstop | desno
točka: 640; 152 | vrela voda | nad
točka: 2748; 152 | para | nad
napis: 760; 85 | segrevanje: 556 kJ/kg | desno
napis: 1000; 135 | uparjanje: 2108 kJ/kg | desno
podnapis: Vodoravna razdalja je energija, ki jo dovedemo kilogramu vode
:::

Vodoravno razdaljo med vstopom in izstopom pomnoži z masnim tokom in dobiš moč: $2664 \cdot 100/3600 \approx 74\,\mathrm{kW}$. Skoraj štiri petine poti so uparjanje, pri katerem se termometer ne premakne. Kolegova pot bi se končala prej, pri $u$ namesto pri $h$; manjkajoči del $187\,\mathrm{kJ/kg}$ je tlačno delo.

## Drugače: Uporaba v stroki

**Medicinska tehnika.** Grelnik infuzije segreva tekočino med pretakanjem v žilo. Ustaljena bilanca $P = \dot mc_p(T_2 - T_1)$ pove, da pri omejeni moči izstopna temperatura z večjim pretokom pada. Regulator medtem prepreči, da bi pri majhnem pretoku presegla nastavljenih $37\,^\circ\mathrm{C}$.

:::risba graf
opis: Izstopna temperatura infuzije v odvisnosti od pretoka v mililitrih na minuto pri največji moči grelnika {p} W in vstopni temperaturi 10 °C. Pri majhnih pretokih regulator drži 37 °C, ko moč ni več zadostna, temperatura z večanjem pretoka pada. V aplikaciji se moč spreminja z drsnikom.
x: 0 .. 250 | 50 | pretok [mL/min]
y: 0 .. 45 | 10 | izstop [°C]
drsnik: p | 50 .. 300 | 25 | 150 | največja moč grelnika v W
f: min(37; 10+60*p/(4.19*x)) | modra debelo | 5 .. 250
črta: 0; 37 -> 250; 37 | siva črtkano
podnapis: Izstopna temperatura infuzije pri največji moči {p} W
:::

Pri $150\,\mathrm{W}$ se koleno pojavi pri približno $80\,\mathrm{mL/min}$. Pri hitrem nadomeščanju tekočine je zato pomembna največja moč naprave, ne le nastavljena temperatura.

**Biotehnologija in živilstvo.** Pri pasterizaciji mleka vroče pasterizirano mleko v prenosniku segreva hladno surovo mleko. Na meji celotne naprave regenerirana toplota ne nastopa, podobno kot recikel v snovni bilanci. Zunanji grelnik pokrije le razliko.

**Tehniška varnost.** Pri eksotermni reakciji v pretočnem reaktorju je bilanca enačba varnosti. Če hlajenje odpove, energija ostane v akumulacijskem členu, temperatura raste, z njo pa navadno tudi hitrost reakcije. Zato varnostna analiza oceni največji adiabatni dvig temperature: vso reakcijsko toploto deli s toplotno kapaciteto vsebine.

**Strojništvo.** Moč kompresorja, hladilni učinek uparjalnika v toplotni črpalki in oddana toplota kondenzatorja so razlike entalpij med točkami krožnega procesa. Ekspanzijski ventil na diagramu tlak – entalpija je navpičnica, ker je $h_2 = h_1$.

## Drugače: Bolj natančno

**Polnjenje posode.** Bilanca z akumulacijo pojasni, zakaj se jeklenka pri hitrem polnjenju segreje. V togo, izolirano in na začetku izpraznjeno posodo priteka idealni plin s temperaturo $T_v$ iz cevovoda s stalnim tlakom. Toplote in tehničnega dela ni, iztoka ni, kinetično energijo v cevovodu zanemarimo:

$$\frac{\mathrm{d}(mu)}{\mathrm{d}t} = \dot m\,h_v.$$

Ker je $h_v$ stalna, integracija da $m\,u_k = m\,h_v$, torej $u_k = h_v$. Pri stalnih toplotnih kapacitetah in referenci $u = 0$ pri absolutni ničli je $c_VT_k = c_pT_v$ in

$$T_k = \frac{c_p}{c_V}\,T_v.$$

Za zrak ($c_p/c_V \approx 1{,}4$) z $293\,\mathrm{K}$ dobimo približno $410\,\mathrm{K}$, okoli $137\,^\circ\mathrm{C}$. Resnična jeklenka se segreje manj, ker del energije prevzame stena; model je zgornja ocena za izpraznjeno posodo. Dvig temperature je posledica tlačnega dela, s katerim plin v cevovodu potiska polnitev v posodo.

**Segrevanje premešane posode.** Posoda s stalno maso $m$ in pretokom $\dot m$ ima bilanco $mc_p\,\mathrm{d}T/\mathrm{d}t = \dot mc_p(T_v - T) + \dot Q$ (tekočina, popolno mešanje). Temperatura se eksponentno približuje vrednosti $T_v + \dot Q/(\dot mc_p)$ s časovno konstanto $m/\dot m$, enako kot koncentracija v premešanem prostoru.

**Bernoullijeva enačba.** Pri stacionarnem toku nestisljive tekočine brez trenja, toplote in tehničnega dela ostane $u$ nespremenjena, zato bilanca preide v $p/\rho + v^2/2 + gz = $ konst. Trenje del mehanske energije spremeni v notranjo; energijska bilanca še vedno velja, Bernoullijeva v tej obliki pa ne.

## Preveri se

? Zrak (idealni plin) teče skozi izoliran dušilni ventil, tlak pade s $6$ na $1\,\mathrm{bar}$, sprememba kinetične energije je zanemarljiva. Katera trditev drži?
- Zrak se ohladi, ker se razširi in pri tem opravi delo na gredi.
~ V ventilu gredi ni in tehnično delo je nič. Razširitev brez oddanega tehničnega dela idealnega plina ne ohladi.
- Entalpija se zmanjša sorazmerno s tlakom.
~ Entalpija idealnega plina je odvisna samo od temperature, iz bilance pa sledi $h_2 = h_1$.
+ Entalpija in temperatura ostaneta enaki, specifična prostornina se poveča šestkrat.
> Bilanca da $h_2 = h_1$, za idealni plin to pomeni $T_2 = T_1$. Pri stalni temperaturi je $p\hat V$ stalen, zato je prostornina pri šestkrat manjšem tlaku šestkrat večja.

? Shema kaže izoliran mešalnik dveh tokov vode. Kolikšna je izstopna temperatura (računaj s stalnim $c_p$)?
:::risba skica
opis: Mešalnik. Z leve zgoraj vstopa tok vode 2 kg/s pri 80 °C, z leve spodaj 3 kg/s pri 20 °C. Desno izstopa zmes, njena temperatura je neznana.
območje: 0; 0 .. 330; 150
pravokotnik: 130; 30 .. 210; 120 | modra
napis: 170; 75 | mešalnik
puščica: 5; 100 -> 130; 100
napis: 66; 114 | 2 kg/s, 80 °C
puščica: 5; 48 -> 130; 48
napis: 66; 62 | 3 kg/s, 20 °C
puščica: 210; 75 -> 325; 75
napis: 268; 89 | T = ?
:::
= 44 °C | 0,5
~ 50 | To je navadno povprečje. Hladnega toka je več, zato je zmes bliže $20\,^\circ\mathrm{C}$.
~ 56 | Uteži si zamenjal: tok $2\,\mathrm{kg/s}$ ima $80\,^\circ\mathrm{C}$, tok $3\,\mathrm{kg/s}$ pa $20\,^\circ\mathrm{C}$.
~ 100 | Temperatur se ne sešteva. Izstop leži med obema vstopoma.
> $T = (2 \cdot 80 + 3 \cdot 20)/5 = 44\,^\circ\mathrm{C}$. $c_p$ se pokrajša.

? Kompresor stiska $0{,}50\,\mathrm{kg/s}$ zraka ($c_p = 1{,}005$, $c_V = 0{,}718\,\mathrm{kJ/(kg\,K)}$); zrak se segreje z $20$ na $110\,^\circ\mathrm{C}$, okolici se odda $5\,\mathrm{kW}$ toplote. Kje je napaka v rešitvi?
- 1. korak: stanje je stacionarno, zato je akumulacija nič.
~ Ta korak je v redu. Kompresor v ustaljenem obratovanju energije ne kopiči.
- 2. korak: $\dot Q = -5\,\mathrm{kW}$, ker sistem toploto odda.
~ Predznak je pravilen: po našem dogovoru je $\dot Q$ pozitiven, kadar ga sistem prejme.
+ 3. korak: energija zraka se poveča za $0{,}50 \cdot 0{,}718 \cdot 90 \approx 32{,}3\,\mathrm{kW}$.
- 4. korak: moč gredi je povečanje energije toka plus $5\,\mathrm{kW}$.
~ Zveza $\dot W_t = \dot m\,\Delta h - \dot Q$ je pravilna; napačna je številka, ki pride vanjo iz prejšnjega koraka.
> Za tok potrebujemo $\Delta h = c_p\Delta T$, ne $\Delta u = c_V\Delta T$. Pravilno: $0{,}50 \cdot 1{,}005 \cdot 90 \approx 45{,}2\,\mathrm{kW}$ in $\dot W_t \approx 50{,}2\,\mathrm{kW}$.

? Primerjaj, koliko energije potrebuje $1\,\mathrm{kg}$ vode za naslednje spremembe. Razvrsti jih od najmanjše do največje.
1. dvig za $10\,\mathrm{m}$
2. pospešitev iz mirovanja na $20\,\mathrm{m/s}$
3. segretje za $1\,\mathrm{K}$
4. uparjanje pri $100\,^\circ\mathrm{C}$
> Po vrsti: približno $0{,}1$; $0{,}2$; $4{,}2$ in $2256\,\mathrm{kJ}$. Zato v prenosnikih toplote hitrost in višino navadno zanemarimo, fazne spremembe pa ne.

? Reševalci bolniku z veliko izgubo krvi hitro dovajajo infuzijo, $120\,\mathrm{mL/min}$ ($2{,}0\,\mathrm{g/s}$, $c_p \approx 4{,}19\,\mathrm{J/(g\,K)}$) z začetno temperaturo $10\,^\circ\mathrm{C}$. Grelnik ima največjo moč $200\,\mathrm{W}$ in je nastavljen na $37\,^\circ\mathrm{C}$, izgube so zanemarljive. S kolikšno temperaturo tekočina izstopa v ustaljenem stanju?
- $37\,^\circ\mathrm{C}$, ker je tako nastavljen regulator
~ Regulator more zahtevati le največjo moč. Za $37\,^\circ\mathrm{C}$ bi pri tem pretoku potreboval $2{,}0 \cdot 4{,}19 \cdot 27 \approx 226\,\mathrm{W}$.
+ približno $34\,^\circ\mathrm{C}$
- približno $24\,^\circ\mathrm{C}$
~ Izračunal si samo segretje $\Delta T \approx 24\,\mathrm{K}$; prišteti je treba začetnih $10\,^\circ\mathrm{C}$.
> $\Delta T = 200/(2{,}0 \cdot 4{,}19) \approx 23{,}9\,\mathrm{K}$, zato $T_2 \approx 33{,}9\,^\circ\mathrm{C}$. Pri večjem pretoku bi bila izstopna temperatura še nižja.

<<RACUN
vrednost: (2560.7-83.9)*100/3600 | 68.8
vrednost: (2748.1-84.4)*100/3600 | 73.99
vrednost: 500*0.3748 | 187.4
vrednost: sqrt(2*4190) | 91.5
vrednost: 4190/9.81 | 427.1
vrednost: 120.2+(2748.1-2706.2)/(2769.1-2706.2)*(150-120.2) | 140.1
vrednost: 1200/3600*4.19*55 | 76.8
vrednost: 1200*55/6 | 11000
vrednost: 2000*4.0*65/2368.9 | 219.5
vrednost: 120/2220 | 0.0541
vrednost: 191.8+0.9*2392.1 | 2344.7
vrednost: 12*(2344.69-3214.4+10)+120 | -10196.5
vrednost: 12*(2344.69-191.8)/41.9 | 616.6
vrednost: 1.18*40+397+1.07*560 | 1043.4
vrednost: 521.7/(4.19*20) | 6.23
kemija: C6H12O6 -> 2 C2H5OH + 2 CO2
vrednost: 2*(-288.3)+2*(-393.5)+1262.2 | -101.4
vrednost: 135/180.16*101400/3600 | 21.11
vrednost: 3800*12/3600-21.11-2 | -10.44
vrednost: 23.11*3600/3800 | 21.9
kemija: CH4 + 2 O2 -> CO2 + 2 H2O
vrednost: (40+2*34+0.56*30+9.63*29)*0.155 | 62.6
vrednost: 30/739.7 | 0.0406
vrednost: 739.7/802.3 | 0.922
vrednost: 1.4*293 | 410.2
vrednost: 150*60/(4.19*27) | 79.6
vrednost: (2*80+3*20)/5 | 44
vrednost: 0.5*1.005*90+5 | 50.2
vrednost: 10+200/(2*4.19) | 33.9
>>

:::simboli
Q | toplota, ki jo sistem prejme | | J | negativna, če jo odda
W | delo, ki ga sistem prejme | | J | negativno, če ga odda
U | notranja energija | | J
\Delta U | sprememba notranje energije | \Delta U = Q + W | J | zaprt sistem, ki miruje
\Delta H | sprememba entalpije zaprtega sistema | | J
E | celotna energija snovi v sistemu | | J
t | čas | | s
\dot Q | toplotni tok v sistem | | W
\dot W_t | tehnična moč, ki jo sistem prejme | | W | brez tlačnega dela tokov
\dot m | masni tok | | kg/s
m | masa snovi v posodi | | kg
e_t | specifična energija toka s tlačnim delom | e_t = h + \frac{v^2}{2} + gz | J/kg
h, h_1, h_2 | specifična entalpija | h = u + p\hat V | J/kg | tabele: kJ/kg
u | specifična notranja energija | | J/kg
p | tlak | | Pa
\hat V | specifična prostornina | \hat V = \frac{1}{\rho} | m^3/kg
A | ploščina preseka | | m^2
\delta | zelo majhna količina (delčka ali časa) | | | $\delta m$: masa delčka, $\delta l$: njegova dolžina
l | dolžina | | m
V | prostornina | | m^3
v, v_1, v_2 | hitrost toka | | m/s
g | težni pospešek | | m/s^2
z | višina | | m
\Delta z | višinska razlika | | m
\Delta h | sprememba specifične entalpije (izstop − vstop) | \Delta h = h_2 - h_1 | J/kg
c_p | specifična toplotna kapaciteta pri stalnem tlaku | | J/(kg\,K)
c_V | specifična toplotna kapaciteta pri stalni prostornini | | J/(kg\,K)
T, T_1, T_2 | temperatura | | K | tudi v °C
T_\mathrm{ref} | referenčna temperatura | | K
T_t | temperatura tališča | | K
\Phi | preneseni toplotni tok | | W
\dot m_1, \dot m_2 | masni tok na vstopu in izstopu | | kg/s | Primer 1: $\dot m_1$ je tok tople vode
\dot m_h | tok hladilne vode | | kg/s
\Delta T_h | segretje hladilne vode | | K
\dot m_k | tok kaše | | kg/h
\dot m_p | tok pare | | kg/h
c_{p,k} | specifična toplotna kapaciteta kaše | | kJ/(kg\,K)
c_{p,l}, c_{p,s} | specifična toplotna kapaciteta taline in trdnega aluminija | | kJ/(kg\,K)
h_p | specifična entalpija pare | | kJ/kg
h_v | specifična entalpija na vstopu oziroma vode | | kJ/kg | Primer 2: voda; polnjenje posode: plin v cevovodu
w | masni delež suhe snovi v zmesi | | –
w_k | masni delež suhe snovi v kaši | | –
x | suhost pare | | – | masni delež nasičene pare
h' | specifična entalpija vrele vode | | kJ/kg
\Delta h_\mathrm{izp} | specifična izparilna entalpija | | kJ/kg
\Delta h_\mathrm{tal} | specifična talilna entalpija | | kJ/kg
\bar h_i | molska entalpija snovi $i$ glede na 25 °C | | kJ/mol
\dot n_i | množinski tok snovi $i$ | | mol/s
\dot n | množinski tok | | mol/s
\dot\xi | doseg reakcije na časovno enoto | | mol/s
\Delta_\mathrm{r} | sprememba pri reakciji | | | $\Delta_\mathrm{r}H$: reakcijska entalpija v kJ/mol
H | entalpija | | J | v $\Delta_\mathrm{r}H$ in $\Delta_\mathrm{tv}H$ molska, kJ/mol
\Delta_\mathrm{tv} | sprememba pri nastanku snovi iz elementov | | | $\Delta_\mathrm{tv}H$: tvorbena entalpija v kJ/mol
\nu_i | stehiometrijski koeficient | | –
T_v | temperatura vstopnega plina ali tekočine | | K
T_k | končna temperatura v posodi | T_k = \frac{c_p}{c_V}T_v | K
\rho | gostota | | kg/m^3
P | moč grelnika | P = \dot mc_p(T_2 - T_1) | W
:::
