---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Dva neodvisna delca, tri stanja z enako energijo. Kolikšna je verjetnost, da sta oba v *istem* stanju? Ugibaj, preden bereš naprej.

Če sta delca razločljiva, je razporeditev $3 \cdot 3 = 9$ in odgovor je $\frac{1}{3}$. Pri dveh enakih atomih $\mathrm{^{87}Rb}$ je odgovor $\frac{1}{2}$. Pri dveh elektronih z enako usmerjenim spinom je $0$. Med delci ni nobene sile, pa se eni »iščejo« in drugi »izogibajo«.

Učinek ni majhen. Zaradi njega se bela pritlikavka, zvezda z maso Sonca in velikostjo Zemlje, ne sesede, čeprav v njej ni več jedrskega zlivanja. V Primeru 3 bomo izračunali, kaj jo drži pokonci.

## Razlaga

### Štetje, ki spremeni vse

V lekciji o spinu smo spoznali dve vrsti enakih delcev. **Fermioni** (polcel spin: elektroni, protoni, nevtroni, atomi $\mathrm{^3He}$) so v posameznem enodelčnem stanju največ po eden. **Bozoni** (cel spin: fotoni, atomi $\mathrm{^4He}$ in $\mathrm{^{87}Rb}$) so lahko v istem stanju v poljubnem številu. Enodelčno stanje tu vključuje spin.

Enakih delcev ne moremo oštevilčiti. Mikrostanje zato v celoti določa *seznam zasedenosti*: koliko delcev je v vsakem stanju. Za dva delca in tri stanja:

| delci | mikrostanj | oba skupaj |
|---|---|---|
| razločljivi | $9$ | $3/9$ |
| bozoni | $6$ | $3/6$ |
| fermioni | $3$ | $0$ |

*Preizkus:* dva bozona in dve stanji? Zasedenosti so $(2, 0)$, $(1, 1)$ in $(0, 2)$, torej $3$ mikrostanja.

### Kdaj štetje opazimo

Če je stanj mnogo več kot delcev, se dva skoraj nikoli ne srečata in razlika izgine. Dostopnih stanj je približno $V/\lambda^3$, kjer je $\lambda = h/\sqrt{2\pi mk_BT}$ termična valovna dolžina iz prejšnje lekcije. Odloča torej število $n\lambda^3$ s številsko gostoto $n = N/V$:

| plin | $n\lambda^3$ |
|---|---|
| argon, $298\,\mathrm K$, $1\,\mathrm{bar}$ | $10^{-7}$ |
| tekoči $\mathrm{^4He}$, $2{,}18\,\mathrm K$ | $4{,}5$ |
| elektroni v bakru, $300\,\mathrm K$ | $6{,}8 \cdot 10^3$ |

Plin, pri katerem $n\lambda^3$ ni majhen proti $1$, je **degeneriran** (beseda tu nima zveze z degeneracijo nivoja). Elektroni v kovini so torej degenerirani že v sobi, ker imajo majhno maso in so gosti.

### Eno stanje kot sistem

Mikrostanje je zdaj seznam zasedenosti, ne seznam delcev. Vsota $Z$ se zato ne razcepi po delcih, razcepimo pa jo lahko po *stanjih*. Vzemimo eno samo enodelčno stanje z energijo $\varepsilon$ za sistem, vse drugo je rezervoar. Izmenjujeta energijo *in delce*.

Ko rezervoar odda $N$ delcev in energijo $E$, se število njegovih mikrostanj pomnoži z $\mathrm e^{-(E - \mu N)/(k_BT)}$. To da razvoj entropije, pri katerem smo upoštevali, da je $\left(\frac{\partial S}{\partial N}\right)_{E, V} = -\frac{\mu}{T}$. Utež mikrostanja je torej $\mathrm e^{-\beta(E - \mu N)}$, vsoti uteži pravimo **velekanonična vsota** $Z_{\mathrm v}$. V našem sistemu je $E = N\varepsilon$.

**Izrek.** V ravnovesju pri temperaturi $T$ in kemijskem potencialu $\mu$ je povprečno število neodvisnih enakih delcev v enem stanju z energijo $\varepsilon$

$$\bar n = \frac{1}{\mathrm e^{(\varepsilon - \mu)/(k_BT)} \pm 1}$$

Znak $+$ velja za fermione (**Fermi-Diracova porazdelitev**), $-$ za bozone (**Bose-Einsteinova porazdelitev**). Pri bozonih mora biti $\mu$ manjši od najnižje energije stanja.

**Izpeljava.** Naj bo $q = \mathrm e^{-\beta(\varepsilon - \mu)}$. Fermioni imajo $N = 0$ ali $1$:

$$Z_{\mathrm v} = 1 + q, \qquad \bar n = \frac{q}{1 + q}$$

Pri bozonih je $N = 0, 1, 2, \dots$ Geometrijska vrsta konvergira le za $q < 1$, torej $\mu < \varepsilon$:

$$Z_{\mathrm v} = \frac{1}{1 - q}, \qquad \bar n = q\,\frac{\mathrm d\ln Z_{\mathrm v}}{\mathrm dq} = \frac{q}{1 - q}$$

Ulomka delimo s $q$. $\blacksquare$

Ko je $\mathrm e^{(\varepsilon - \mu)/(k_BT)} \gg 1$, enica ni pomembna in obe porazdelitvi preideta v Boltzmannovo $\bar n \approx \mathrm e^{-(\varepsilon - \mu)/(k_BT)}$.

:::risba graf
opis: Povprečna zasedenost stanja v odvisnosti od energije, merjene od kemijskega potenciala v enotah kT. Fermi-Diracova krivulja pada od 1 proti 0 in ima pri kemijskem potencialu vrednost 0,5. Bose-Einsteinova je definirana le desno od kemijskega potenciala in tam ob približevanju neomejeno raste. Boltzmannova, črtkana, leži med njima. Pri 3 kT se vse tri skoraj zlijejo.
x: -4 .. 4 | 1 | (ε − μ)/kT
y: 0 .. 3 | 0,5 | zasedenost
f: 1/(exp(x)+1) | modra debelo
f: 1/(exp(x)-1) | oranžna debelo | 0,29 .. 4
f: exp(-x) | siva črtkano | -1,09 .. 4
napis: -2,6; 1,15 | fermioni | sredina
napis: 1,5; 2,3 | bozoni | sredina
napis: -2,3; 2,3 | Boltzmann | sredina
podnapis: Tri porazdelitve, razlika je pri nizkih energijah
:::

*Preizkus:* fermionsko stanje z $\varepsilon = \mu$? $\bar n = \frac{1}{1 + 1} = \frac{1}{2}$ pri vsaki $T > 0$.

:::premisli
Zasedenost stanja je pri Fermi-Diracovi porazdelitvi povsod manjša od Boltzmannove z istim kemijskim potencialom, pri Bose-Einsteinovi pa večja. Kako to sledi iz tega, katera števila delcev v stanju so dovoljena?
---
Boltzmannova vrednost je utež $q$ stanja z enim delcem, razmeroma na prazno stanje. Fermionom prepovemo $2, 3, \dots$ delcev, bozonom pa jih dovolimo s polno utežjo $q^2, q^3, \dots$ Pri fermionih se zato $q$ deli z $1 + q$, pri bozonih z $1 - q$. Ko je $q$ majhen, so večkratne zasedenosti tako ali tako redke in razlika izgine.
:::

### Kemijski potencial določa število delcev

$\mu$ ni poljuben: v zaprti posodi ga določa zahteva, da je vsota zasedenosti enaka $N$. Za veliko posodo vsoto nadomesti integral z **gostoto stanj** $g(\varepsilon)$. Na prostornino $h^3$ faznega prostora pride $2s + 1$ stanj ($s$ je spin), zato za delce z $\varepsilon = \frac{p^2}{2m}$ velja

$$g(\varepsilon) = (2s + 1)\,\frac{V}{4\pi^2}\left(\frac{2m}{\hbar^2}\right)^{3/2}\sqrt\varepsilon$$

$$N = \int_0^\infty g(\varepsilon)\,\bar n(\varepsilon)\,\mathrm d\varepsilon$$

Gostoto stanj za elektrone ($s = \frac{1}{2}$) smo izpeljali v lekciji o molekulah in trdni snovi.

### Fermijev plin: tlak brez toplote

Pri $T \to 0$ postane Fermi-Diracova porazdelitev stopnica. Vsa stanja do **Fermijeve energije** $\varepsilon_F = \mu(T = 0)$ so polna, višja prazna. Za elektrone je, kot že vemo,

$$\varepsilon_F = \frac{\hbar^2}{2m}\left(3\pi^2n\right)^{2/3}$$

Energijo dobimo z istim integralom, le z dodatnim faktorjem $\varepsilon$. Ker je $g \propto \sqrt\varepsilon$, je povprečje $\int\varepsilon^{3/2}\mathrm d\varepsilon \big/ \int\varepsilon^{1/2}\mathrm d\varepsilon = \frac{3}{5}\varepsilon_F$:

$$U = \frac{3}{5}N\varepsilon_F$$

$$p = -\frac{\partial U}{\partial V} = \frac{2}{5}n\varepsilon_F$$

Drugo vrstico da $\varepsilon_F \propto V^{-2/3}$. To je **degeneracijski tlak**. Ostane tudi pri absolutni ničli, ker Paulijevo načelo delcem ne dovoli, da bi vsi zasedli najnižja stanja.

Merilo za »hladno« je **Fermijeva temperatura** $T_F = \varepsilon_F/k_B$. V bakru je približno $8 \cdot 10^4\,\mathrm K$, zato je kovina tudi pri tališču skoraj pri absolutni ničli.

**Toplotna kapaciteta.** Klasično bi vsak prevodni elektron prispeval $\frac{3}{2}k_B$. V resnici toploto sprejmejo le tisti, ki so od $\varepsilon_F$ oddaljeni približno $k_BT$; globlje ležeči nad sabo nimajo praznih stanj. Delež prvih je reda $T/T_F$, vsak pridobi približno $k_BT$, torej $U - U_0 \sim Nk_BT^2/T_F$. Natančen račun (»Bolj natančno«) za $T \ll T_F$ da

$$C_V = \frac{\pi^2}{2}\,Nk_B\,\frac{T}{T_F}$$

### Bozonski plin: ko vzbujenih stanj zmanjka

Bozoni naj imajo spin $0$ in najnižjo energijo $0$, zato je $\mu < 0$. Najprej štejmo delce v vzbujenih stanjih. S $\zeta = \mathrm e^{\mu/(k_BT)} < 1$ porazdelitev razvijemo v geometrijsko vrsto:

$$\bar n = \sum_{j=1}^\infty\zeta^j\,\mathrm e^{-j\varepsilon/(k_BT)}$$

Vsak člen je Boltzmannov faktor pri temperaturi $T/j$. Integral takega faktorja že poznamo, to je $V/\lambda^3$, pri temperaturi $T/j$ torej $V/(\lambda^3j^{3/2})$. Zato je število delcev v vzbujenih stanjih

$$N_{\mathrm{vzb}} = \frac{V}{\lambda^3}\sum_{j=1}^\infty\frac{\zeta^j}{j^{3/2}} \le 2{,}612\,\frac{V}{\lambda^3}$$

Največja vrednost je pri $\zeta \to 1$, saj je $\sum j^{-3/2} \approx 2{,}612$. Vzbujena stanja lahko torej sprejmejo le *omejeno* število delcev. Kam gredo drugi?

**Izrek (Bose-Einsteinova kondenzacija).** Naj bo $N$ neodvisnih bozonov s spinom $0$ in maso $m$ v veliki posodi prostornine $V$ brez zunanjega polja. Pod temperaturo

$$T_c = \frac{2\pi\hbar^2}{mk_B}\left(\frac{n}{2{,}612}\right)^{2/3}$$

je v osnovnem stanju makroskopsko število delcev:

$$\frac{N_0}{N} = 1 - \left(\frac{T}{T_c}\right)^{3/2}$$

**Dokaz.** $T_c$ je temperatura, pri kateri je $2{,}612\,V/\lambda^3 = N$, torej $n\lambda^3 = 2{,}612$. Pod njo je meja za vzbujena stanja $N(T/T_c)^{3/2}$, ker je $\lambda^{-3} \propto T^{3/2}$. Preostali so lahko le v osnovnem stanju. Integral ga izpusti, ker je $g(0) = 0$. Posamezno vzbujeno stanje z energijo $\varepsilon$ ima kvečjemu $k_BT/\varepsilon$ delcev. Pri najnižjih je $\varepsilon \propto V^{-2/3}$, to število torej raste le kot $V^{2/3}$ in je v veliki posodi zanemarljivo proti $N \propto V$. Integral zato vzbujena stanja opiše prav. Da osnovno stanje sprejme $N_0$ delcev, zadošča $\mu \approx -k_BT/N_0$, kar je praktično nič, zato je $\zeta \approx 1$. $\blacksquare$

:::risba graf
opis: Delež bozonov v osnovnem stanju v odvisnosti od temperature, deljene s kritično. Pri temperaturi 0 je delež 1, pri polovici kritične 0,65, pri kritični in nad njo 0.
x: 0 .. 1,4 | 0,2 | T/T_c
y: 0 .. 1,1 | 0,2 | N₀/N
f: 1-x^1,5 | modra debelo | 0 .. 1
črta: 1; 0 -> 1,4; 0 | modra debelo
točka: 0,5; 0,646 | (0,5; 0,65) | desno
podnapis: Delež kondenzata v idealnem plinu v posodi
:::

V veliki posodi se kondenzacija začne, ko je $k_BT$ še mnogo večji od razmika do prvega vzbujenega stanja, in to brez privlačnih sil.

:::premisli
Tekoči helij $\mathrm{^4He}$ postane supertekoč pri $2{,}18\,\mathrm K$. Atomi $\mathrm{^3He}$ so lažji in imajo pri isti temperaturi celo večjo termično valovno dolžino, pa ta tekočina pri $2\,\mathrm K$ ni supertekoča. Zakaj?
---
Atom $\mathrm{^4He}$ ima sodo število delcev s spinom $\frac{1}{2}$ (dva protona, dva nevtrona, dva elektrona) in je bozon. $\mathrm{^3He}$ jih ima pet in je fermion: v istem stanju je lahko le en atom, zato se tak plin ne more kondenzirati. Tekočina postane supertekoča šele pri nekaj tisočinkah kelvina, ko se atomi povežejo v pare, ki se obnašajo podobno kot bozoni.
:::

### Lestvica s 57 delci

Izrek velja za zelo velik plin. V skici je delcev le $57$, zato lahko vsakega narišemo. So v kocki z robom $L$, valovanje se na nasprotnih stenah ujema. Stanja imajo energije $\varepsilon_1(n_x^2 + n_y^2 + n_z^2)$ s celimi $n_x$, $n_y$, $n_z$, kjer je $\varepsilon_1 = \frac{h^2}{2mL^2}$. Na najnižji prečki je eno stanje, na naslednjih $6$, $12$, $8$, $6$ in $24$. Za $T_c$ vzamemo vrednost iz izreka, torej za zelo velik plin z enako gostoto.

Preden vsako nalogo poženeš, napovej izid:

- Bozone ohladi na polovico $T_c$. Koliko jih bo v najnižjem stanju? Primerjaj z enačbo iz izreka.
- Fermione z enakim spinom ohladi skoraj do absolutne ničle. Do katere prečke segajo?
- Bozone pri stalni temperaturi stisni. Kaj se zgodi s $T_c$?

:::skica lestvica-delcev/lestvica
opis: Interaktivna skica. Lestvica stanj v kocki s 57 delci; učenec izbere bozone ali fermione, napove razporeditev in jih ohladi ali stisne. Pri polovici kritične temperature je v najnižjem stanju povprečno 47,7 od 57 bozonov, to je 84 %; zelo velik plin bi jih imel 65 %. Pri 57 delcih delež raste postopno in je pri kritični temperaturi že 43 %, pri zelo velikem plinu se rast začne ostro. Fermioni pri absolutni ničli napolnijo vsa stanja do energije 5 enot, energija na delec je 3,47 enote. Pri stiskanju se prečke razmaknejo in točka potuje po isti krivulji kot pri ohlajanju.
:::

### Fotoni: bozoni brez stalnega števila

Stene votline fotone vpijajo in sevajo, zato njihovo število ni predpisano. Ravnovesje ga izbere tako, da je prosta energija najmanjša: $\mu = \frac{\partial F}{\partial N} = 0$. Povprečna energija načina s krožno frekvenco $\omega$ je tedaj $\hbar\omega\,\bar n$, brez ničelne energije:

$$\langle E\rangle = \frac{\hbar\omega}{\mathrm e^{\hbar\omega/(k_BT)} - 1}$$

To je jedro Planckovega zakona iz lekcije o sevanju. Pri ohlajanju votline ti fotoni ne kondenzirajo: preprosto jih je manj. Pri energiji $\varepsilon = pc$ in dveh polarizacijah dobimo z isto vrsto kot prej

$$n_\gamma = \frac{1}{\pi^2}\left(\frac{k_BT}{\hbar c}\right)^3\int_0^\infty\frac{x^2\,\mathrm dx}{\mathrm e^x - 1}$$

Integral je $\sum_j 2/j^3 \approx 2{,}404$.

## Rešeni primeri

V primerih so $k_B = 1{,}380649 \cdot 10^{-23}\,\mathrm{J/K} = 8{,}61733 \cdot 10^{-5}\,\mathrm{eV/K}$, $\hbar = 1{,}054572 \cdot 10^{-34}\,\mathrm{J\,s}$, $m_e = 9{,}10938 \cdot 10^{-31}\,\mathrm{kg}$, $\mathrm u = 1{,}66054 \cdot 10^{-27}\,\mathrm{kg}$ in $c = 2{,}99792 \cdot 10^8\,\mathrm{m/s}$.

### Primer 1 (lažji): kako ostra je Fermijeva meja

Kolikšna je zasedenost stanja $0{,}10\,\mathrm{eV}$ nad kemijskim potencialom elektronov v bakru pri $300\,\mathrm K$? Na kako širokem pasu energij pade zasedenost z $0{,}9$ na $0{,}1$ in kolikšen del $\varepsilon_F = 7{,}04\,\mathrm{eV}$ je to?

**Podatki:** $\varepsilon - \mu = 0{,}10\,\mathrm{eV}$, $T = 300\,\mathrm K$, $\varepsilon_F = 7{,}04\,\mathrm{eV}$
**Iščemo:** $\bar n$, širina pasu

:::formula
$\bar n = \dfrac{1}{\mathrm e^{(\varepsilon - \mu)/(k_BT)} + 1}$
:::

**Rešitev:**

1. $k_BT = 8{,}61733 \cdot 10^{-5} \cdot 300 \approx 0{,}025852$ (v $\mathrm{eV}$).
2. $\bar n = \dfrac{1}{\mathrm e^{0{,}10/0{,}025852} + 1} = \dfrac{1}{\mathrm e^{3{,}868} + 1} \approx 0{,}0205$.
3. Iz $\bar n = 0{,}1$ sledi $\mathrm e^{(\varepsilon - \mu)/(k_BT)} = 9$, iz $\bar n = 0{,}9$ pa $\frac{1}{9}$. Širina je $2k_BT\ln 9 = 2 \cdot 0{,}025852 \cdot 2{,}1972 \approx 0{,}1136$ (v $\mathrm{eV}$).
4. Odgovor: zasedenost je $2\,\%$, prehod je širok $0{,}11\,\mathrm{eV}$, to je $1{,}6\,\%$ Fermijeve energije. Skoraj vsi elektroni segrevanja ne opazijo.

### Primer 2: ali je tekoči helij kondenzat

Tekoči $\mathrm{^4He}$ ima ob prehodu v supertekoče stanje pri $2{,}177\,\mathrm K$ gostoto $146{,}0\,\mathrm{kg/m^3}$. Izračunaj $T_c$ idealnega bozonskega plina z enako gostoto in delež kondenzata v njem pri $2{,}00\,\mathrm K$.

**Podatki:** $\varrho = 146{,}0\,\mathrm{kg/m^3}$, $m = 4{,}0026\,\mathrm u$, $T = 2{,}00\,\mathrm K$
**Iščemo:** $T_c$, $N_0/N$

:::formula
$T_c = \dfrac{2\pi\hbar^2}{mk_B}\left(\dfrac{n}{2{,}612}\right)^{2/3}$, $\quad \dfrac{N_0}{N} = 1 - \left(\dfrac{T}{T_c}\right)^{3/2}$
:::

**Rešitev:**

1. $m = 4{,}0026 \cdot 1{,}66054 \cdot 10^{-27} \approx 6{,}6465 \cdot 10^{-27}$ (v $\mathrm{kg}$), $n = \dfrac{146{,}0}{6{,}6465 \cdot 10^{-27}} \approx 2{,}1966 \cdot 10^{28}$ (v $\mathrm{m^{-3}}$).
2. $\left(\dfrac{2{,}1966 \cdot 10^{28}}{2{,}612}\right)^{2/3} \approx 4{,}136 \cdot 10^{18}$ (v $\mathrm{m^{-2}}$).
3. Prvi faktor: $2\pi\hbar^2 \approx 6{,}9877 \cdot 10^{-68}$ in $mk_B \approx 9{,}1765 \cdot 10^{-50}$ (v enotah SI), zato
   $$T_c = \frac{6{,}9877 \cdot 10^{-68}}{9{,}1765 \cdot 10^{-50}} \cdot 4{,}136 \cdot 10^{18} \approx 3{,}15\,\mathrm{K}$$
4. $\dfrac{N_0}{N} = 1 - \left(\dfrac{2{,}00}{3{,}15}\right)^{3/2} \approx 0{,}49$.
5. Odgovor: $T_c \approx 3{,}15\,\mathrm K$, delež $49\,\%$. Izmerjeni prehod je pri $2{,}18\,\mathrm K$: red velikosti je pravi, natančnega ujemanja pa ne moremo pričakovati. Atomi v tekočini se dotikajo in močno vplivajo drug na drugega, model pa sile zanemari.

### Primer 3 (izpitna raven): kaj drži belo pritlikavko

Model bele pritlikavke ima maso Sonca $1{,}989 \cdot 10^{30}\,\mathrm{kg}$ in polmer Zemlje $6{,}378 \cdot 10^6\,\mathrm m$. Računamo s povprečno gostoto. Snov je popolnoma ionizirana, na en elektron prideta dva nukleona, temperatura v notranjosti je $10^7\,\mathrm K$. (a) Izračunaj $n$ in $\varepsilon_F$. (b) Je elektronski plin degeneriran? (c) Oceni degeneracijski tlak in ga primerjaj s tlakom jeder $\mathrm{^4He}$. (d) Preveri, ali smemo uporabiti nerelativistični izraz.

**Podatki:** $M = 1{,}989 \cdot 10^{30}\,\mathrm{kg}$, $r = 6{,}378 \cdot 10^6\,\mathrm m$, $T = 10^7\,\mathrm K$, $2\,\mathrm u$ na elektron
**Iščemo:** $n$, $\varepsilon_F$, $p$, razmerje $p_F/(m_ec)$

:::formula
$n = \dfrac{\varrho}{2\,\mathrm u}$, $\quad p_F = \hbar(3\pi^2n)^{1/3}$, $\quad \varepsilon_F = \dfrac{p_F^2}{2m_e}$, $\quad p = \dfrac{2}{5}n\varepsilon_F$
:::

**Rešitev:**

1. (a) $V = \dfrac{4\pi}{3} \cdot (6{,}378 \cdot 10^6)^3 \approx 1{,}0868 \cdot 10^{21}$ (v $\mathrm{m^3}$), $\varrho = \dfrac{1{,}989 \cdot 10^{30}}{1{,}0868 \cdot 10^{21}} \approx 1{,}830 \cdot 10^9$ (v $\mathrm{kg/m^3}$).
2. $n = \dfrac{1{,}830 \cdot 10^9}{2 \cdot 1{,}66054 \cdot 10^{-27}} \approx 5{,}51 \cdot 10^{35}$ (v $\mathrm{m^{-3}}$).
3. $p_F = 1{,}054572 \cdot 10^{-34} \cdot (3\pi^2 \cdot 5{,}51 \cdot 10^{35})^{1/3} \approx 2{,}675 \cdot 10^{-22}$ (v $\mathrm{kg\,m/s}$).
4. $\varepsilon_F = \dfrac{(2{,}675 \cdot 10^{-22})^2}{2 \cdot 9{,}10938 \cdot 10^{-31}} \approx 3{,}93 \cdot 10^{-14}$ (v $\mathrm J$), torej približno $245\,\mathrm{keV}$.
5. (b) $k_BT \approx 0{,}86\,\mathrm{keV}$, skoraj tristokrat manj. Plin je močno degeneriran: pri deset milijonih kelvinov je »hladen«.
6. (c) Elektroni: $p = \frac{2}{5} \cdot 5{,}51 \cdot 10^{35} \cdot 3{,}93 \cdot 10^{-14} \approx 8{,}7 \cdot 10^{21}$ (v $\mathrm{Pa}$). Jeder $\mathrm{^4He}$ je pol manj kot elektronov, njihov klasični tlak je $\dfrac{n}{2}k_BT \approx 3{,}8 \cdot 10^{19}\,\mathrm{Pa}$, manj kot stotina.
7. (d) $m_ec \approx 2{,}731 \cdot 10^{-22}\,\mathrm{kg\,m/s}$, zato je $\dfrac{p_F}{m_ec} = \dfrac{2{,}675}{2{,}731} \approx 0{,}98$. Elektroni so že relativistični. Pravilna kinetična energija na meji je $\sqrt{p_F^2c^2 + m_e^2c^4} - m_ec^2 \approx 204\,\mathrm{keV}$, naša vrednost je za petino prevelika. Tudi tlak smo precenili, in sicer za skoraj tretjino. Jedra so mnogo težja in ostanejo nerelativistična.
8. Odgovor: zvezdo drži tlak elektronov, ki ga določa gostota in ne temperatura. Zato se bela pritlikavka lahko ohlaja, ne da bi se sesedla. Nerelativistični račun da pravi red velikosti, za natančen model ni dovolj dober.

### Primer 4 – zdaj ti: fotoni prasevanja

Prasevanje ima spekter črnega telesa pri $2{,}73\,\mathrm K$. Koliko njegovih fotonov je v kubičnem centimetru?

**Podatki:** $T = 2{,}73\,\mathrm K$, $\mu = 0$
**Iščemo:** $n_\gamma$

:::formula
$n_\gamma = \dfrac{2{,}404}{\pi^2}\left(\dfrac{k_BT}{\hbar c}\right)^3$
:::

**Rešitev:**

1. $k_BT \approx 3{,}7692 \cdot 10^{-23}\,\mathrm J$ in $\hbar c \approx 3{,}1615 \cdot 10^{-26}\,\mathrm{J\,m}$, zato je $\dfrac{k_BT}{\hbar c} = \dfrac{3{,}7692 \cdot 10^{-23}}{3{,}1615 \cdot 10^{-26}} \approx 1192$ (v $\mathrm{m^{-1}}$).
2. Naprej sam: kub, faktor in pretvorba v $\mathrm{cm^{-3}}$.

:::premisli
Prasevanje pri $2{,}73\,\mathrm K$ ima $\frac{k_BT}{\hbar c} \approx 1192\,\mathrm{m^{-1}}$. Koliko fotonov je v kubičnem centimetru? Koliko bi jih bilo pri dvakrat višji temperaturi?
---
$n_\gamma = \frac{2{,}404}{\pi^2} \cdot 1192^3 \approx 4{,}13 \cdot 10^8\,\mathrm{m^{-3}}$, torej približno $413$ v kubičnem centimetru. Število raste s $T^3$, zato bi jih bilo osemkrat več, približno $3300$.
:::

## Pogoste napake

- **»Fermi-Diracova porazdelitev pove, koliko elektronov ima energijo $\varepsilon$.«** Pove zasedenost *enega stanja*. Število delcev dobiš šele z množenjem z gostoto stanj.
- **»Fermioni se zaradi tlaka odbijajo.«** V modelu sile med njimi ni. Tlak je posledica tega, da morajo zasesti stanja z veliko gibalno količino.
- **$\varepsilon_F \propto n$.** V treh razsežnostih za nerelativistične delce velja $n^{2/3}$; pri osemkratni gostoti je $\varepsilon_F$ štirikrat večja.
- **Kondenzat kot kapljica.** Pri Bose-Einsteinovi kondenzaciji se v posodi brez polja delci ne zberejo na enem kraju. Zberejo se v istem stanju, torej pri isti gibalni količini.
- **$\mu = 0$ za vse bozone.** To velja za fotone v votlini. Pri atomih je njihovo število stalno, $\mu$ je negativen in se ničli praktično približa šele pod $T_c$.

## Povzetek

- **Povprečna zasedenost** enega stanja, $+$ fermioni, $-$ bozoni:

$$\bar n = \frac{1}{\mathrm e^{(\varepsilon - \mu)/(k_BT)} \pm 1}$$

- **Klasična meja:** pri $n\lambda^3 \ll 1$ obe preideta v Boltzmannovo.
- **Kemijski potencial** določa pogoj, da je vsota zasedenosti enaka $N$.
- **Fermijev plin** ima energijo in tlak tudi pri $T = 0$:

$$p = \frac{2}{5}n\varepsilon_F$$

- **Toplotna kapaciteta** hladnega Fermijevega plina raste linearno:

$$C_V = \frac{\pi^2}{2}Nk_B\frac{T}{T_F}$$

- **Bose-Einsteinova kondenzacija** nastopi pri $n\lambda^3 = 2{,}612$, pod $T_c$ je

$$\frac{N_0}{N} = 1 - \left(\frac{T}{T_c}\right)^{3/2}$$

- **Fotoni** v votlini imajo $\mu = 0$, zato njihovo število raste s $T^3$.

## Za izpit

Znati moraš povedati:

- izpeljavo obeh porazdelitev iz velekanonične vsote enega stanja in pogoj za $\mu$ pri bozonih;
- pogoj za klasično mejo in pomen $n\lambda^3$;
- izpeljavo $U = \frac{3}{5}N\varepsilon_F$ in $p = \frac{2}{5}n\varepsilon_F$;
- zakaj je $C_V$ elektronov sorazmerna s $T$ in mnogo manjša od klasične;
- izpeljavo $T_c$ in deleža kondenzata s predpostavkami;
- zakaj je za fotone $\mu = 0$.

### Naloga 1

Kalij ima gostoto $862\,\mathrm{kg/m^3}$, molsko maso $39{,}098\,\mathrm{g/mol}$ in en prevodni elektron na atom. (a) Izračunaj $\varepsilon_F$ in $T_F$. (b) Napovej koeficient $\gamma$ v molski toplotni kapaciteti elektronov $C = \gamma T$ in ga primerjaj z izmerjenim $1{,}97\,\mathrm{mJ/(mol\,K^2)}$. (c) Kolikšen del klasične vrednosti $\frac{3}{2}R$ prispevajo elektroni pri $300\,\mathrm K$? $R = 8{,}31446\,\mathrm{J/(mol\,K)}$, $N_A = 6{,}02214 \cdot 10^{23}\,\mathrm{mol^{-1}}$.

**Rešitev:**

1. (a) $n = \dfrac{862 \cdot 6{,}02214 \cdot 10^{23}}{0{,}039098} \approx 1{,}3277 \cdot 10^{28}$ (v $\mathrm{m^{-3}}$).
2. $k_F = (3\pi^2 \cdot 1{,}3277 \cdot 10^{28})^{1/3} \approx 7{,}325 \cdot 10^9$ (v $\mathrm{m^{-1}}$), $\hbar k_F \approx 7{,}725 \cdot 10^{-25}\,\mathrm{kg\,m/s}$ in $\varepsilon_F = \dfrac{(7{,}725 \cdot 10^{-25})^2}{2 \cdot 9{,}10938 \cdot 10^{-31}} \approx 3{,}275 \cdot 10^{-19}$ (v $\mathrm J$).
3. To je $2{,}04\,\mathrm{eV}$, $T_F = \dfrac{3{,}275 \cdot 10^{-19}}{1{,}380649 \cdot 10^{-23}} \approx 2{,}37 \cdot 10^4$ (v $\mathrm K$).
4. (b) $\gamma = \dfrac{\pi^2R}{2T_F} = \dfrac{\pi^2 \cdot 8{,}31446}{2 \cdot 2{,}37 \cdot 10^4} \approx 1{,}73 \cdot 10^{-3}$ (v $\mathrm{J/(mol\,K^2)}$). Izmerjena vrednost je za približno $14\,\%$ večja: elektroni v kristalu niso povsem prosti.
5. (c) $C = 1{,}73 \cdot 10^{-3} \cdot 300 \approx 0{,}52$ (v $\mathrm{J/(mol\,K)}$), klasično pa $12{,}47\,\mathrm{J/(mol\,K)}$. Razmerje je $4{,}2\,\%$.
6. Odgovor: $\varepsilon_F = 2{,}04\,\mathrm{eV}$, $T_F = 2{,}37 \cdot 10^4\,\mathrm K$, $\gamma = 1{,}73\,\mathrm{mJ/(mol\,K^2)}$, delež $4{,}2\,\%$. Zato pri sobni temperaturi v toplotni kapaciteti kovine prispevek elektronov komaj opazimo.

### Naloga 2

Delci z maso $m$ se prosto gibljejo v ravnini s ploščino $A$. (a) Pokaži, da je gostota stanj za spin $\frac{1}{2}$ stalna. (b) Izpelji točen $\mu(T)$ za fermione s ploskovno gostoto $n_2$. (c) Izračunaj $\varepsilon_F$ in $\mu$ pri $300\,\mathrm K$ za $m = 0{,}070\,m_e$ in $n_2 = 3{,}0 \cdot 10^{15}\,\mathrm{m^{-2}}$ (izmišljeni podatki za plast v tranzistorju). (d) Pokaži, da bozoni s spinom $0$ v taki ravnini pri $T > 0$ ne kondenzirajo.

**Rešitev:**

1. (a) Stanj z gibalno količino do $p$ je $2 \cdot \frac{A\pi p^2}{h^2}$. Ker je $p^2 = 2m\varepsilon$, je to $\frac{Am\varepsilon}{\pi\hbar^2}$, odvod po $\varepsilon$ je $g = \frac{Am}{\pi\hbar^2}$.
2. (b) Pri $T = 0$ je $n_2 = \frac{m\varepsilon_F}{\pi\hbar^2}$. Pri $T > 0$ je $\int_0^\infty\frac{\mathrm d\varepsilon}{\mathrm e^{\beta(\varepsilon - \mu)} + 1} = k_BT\ln\left(1 + \mathrm e^{\mu/(k_BT)}\right)$. Oboje izenačimo:
   $$\mu = k_BT\ln\left(\mathrm e^{\varepsilon_F/(k_BT)} - 1\right)$$
3. (c) $m \approx 6{,}377 \cdot 10^{-32}\,\mathrm{kg}$ in $\pi\hbar^2 \approx 3{,}4938 \cdot 10^{-68}\,\mathrm{J^2\,s^2}$, zato je $\varepsilon_F = \dfrac{3{,}4938 \cdot 10^{-68} \cdot 3{,}0 \cdot 10^{15}}{6{,}377 \cdot 10^{-32}} \approx 1{,}644 \cdot 10^{-21}$ (v $\mathrm J$), torej $10{,}26\,\mathrm{meV}$.
4. $k_BT = 25{,}85\,\mathrm{meV}$, razmerje je $\dfrac{10{,}26}{25{,}85} \approx 0{,}3969$ in $\mu = 25{,}85 \cdot \ln(\mathrm e^{0{,}3969} - 1) \approx -18{,}6$ (v $\mathrm{meV}$).
5. (d) Za bozone je $g$ pol manjša. Število v vzbujenih stanjih je sorazmerno z $-\ln\left(1 - \mathrm e^{\mu/(k_BT)}\right)$, faktor pred logaritmom je $\frac{A}{\lambda^2}$. Ko gre $\mu \to 0$, raste brez meje. Pri stalni ploskovni gostoti iz tega sledi $1 - \mathrm e^{\mu/(k_BT)} = \mathrm e^{-n_2\lambda^2}$. V osnovnem stanju je zato $\mathrm e^{n_2\lambda^2} - 1$ delcev. To število ni odvisno od $A$, delež gre v veliki ravnini proti nič.
6. Odgovor: $\varepsilon_F = 10{,}3\,\mathrm{meV}$, $\mu(300\,\mathrm K) = -18{,}6\,\mathrm{meV}$. Negativen $\mu$ pove, da je plin pri sobni temperaturi že blizu klasičnega; pri nekaj kelvinih je $\mu \approx \varepsilon_F$.

### Naloga 3

a) Izpelji povprečno zasedenost za fermione in bozone. b) Pokaži, da za razredčen plin s spinom $0$ velja $\mathrm e^{\mu/(k_BT)} \approx n\lambda^3$. c) Utemelji, ali drži: »Pri dovolj nizki temperaturi v vsakem plinu vsi delci preidejo v najnižje enodelčno stanje.«

**Rešitev:**

1. a) Utež zasedenosti $N$ je $q^N$, $q = \mathrm e^{-\beta(\varepsilon - \mu)}$. Fermioni: $\bar n = \frac{0 \cdot 1 + 1 \cdot q}{1 + q}$. Bozoni: $Z_{\mathrm v} = \sum q^N = \frac{1}{1 - q}$ za $q < 1$, $\bar n = \frac{\sum Nq^N}{Z_{\mathrm v}} = \frac{q/(1 - q)^2}{1/(1 - q)} = \frac{q}{1 - q}$. Delimo s $q$ in dobimo $\frac{1}{q^{-1} \pm 1}$.
2. b) Za razredčen plin je $\bar n \approx \mathrm e^{\mu/(k_BT)}\,\mathrm e^{-\varepsilon/(k_BT)}$. Vsota po stanjih da $N \approx \mathrm e^{\mu/(k_BT)}\,\frac{V}{\lambda^3}$, od tod trditev. Približek je upravičen, če je $n\lambda^3 \ll 1$; potem je $\mu < 0$.
3. c) Ne drži. Fermionov je v enem stanju največ eden, zato pri $T \to 0$ zasedejo $N$ najnižjih stanj do $\varepsilon_F$. Fotonom število pri ohlajanju pada proti nič. Trditev velja za idealni plin bozonov s stalnim številom in enim samim najnižjim stanjem, pri $T \to 0$.

## Drugače: Na sliki

Šest delcev in lestvica enako razmaknjenih stanj, najnižja skupna energija. Levo so bozoni, desno fermioni z enakim spinom:

:::risba skica
opis: Dve lestvici s stanji z energijami od 0 do 6 enot. Levo je vseh šest bozonov v najnižjem stanju z energijo 0. Desno je po en fermion v vsakem stanju od 0 do 5, stanje 6 je prazno. Med stanjema 5 in 6 je črtkana Fermijeva meja.
območje: -0,8; -1,3 .. 8,4; 6,7
enota: 33
črta: 0; 0 -> 3,2; 0 | siva
črta: 0; 1 -> 3,2; 1 | siva
črta: 0; 2 -> 3,2; 2 | siva
črta: 0; 3 -> 3,2; 3 | siva
črta: 0; 4 -> 3,2; 4 | siva
črta: 0; 5 -> 3,2; 5 | siva
črta: 0; 6 -> 3,2; 6 | siva
črta: 4,6; 0 -> 7,8; 0 | siva
črta: 4,6; 1 -> 7,8; 1 | siva
črta: 4,6; 2 -> 7,8; 2 | siva
črta: 4,6; 3 -> 7,8; 3 | siva
črta: 4,6; 4 -> 7,8; 4 | siva
črta: 4,6; 5 -> 7,8; 5 | siva
črta: 4,6; 6 -> 7,8; 6 | siva
krog: 0,35; 0 | 0,2 | oranžna polno
krog: 0,85; 0 | 0,2 | oranžna polno
krog: 1,35; 0 | 0,2 | oranžna polno
krog: 1,85; 0 | 0,2 | oranžna polno
krog: 2,35; 0 | 0,2 | oranžna polno
krog: 2,85; 0 | 0,2 | oranžna polno
krog: 6,2; 0 | 0,2 | modra polno
krog: 6,2; 1 | 0,2 | modra polno
krog: 6,2; 2 | 0,2 | modra polno
krog: 6,2; 3 | 0,2 | modra polno
krog: 6,2; 4 | 0,2 | modra polno
krog: 6,2; 5 | 0,2 | modra polno
črta: 4,4; 5,5 -> 8; 5,5 | modra črtkano
napis: 1,6; -0,9 | bozoni | sredina
napis: 6,2; -0,9 | fermioni | sredina
podnapis: Osnovno stanje: energija 0 levo, 15 desno
:::

Bozoni imajo skupno energijo $0$. Fermioni imajo $0 + 1 + 2 + 3 + 4 + 5 = 15$ enot, čeprav ni ne toplote ne sil. Ko posodo stisneš, se prečke razmaknejo in energija zraste: to je degeneracijski tlak. Zdaj desni lestvici dodaj malo toplote, manj kot dve enoti. Premaknejo se lahko le delci pri vrhu, vsi drugi imajo nad sabo zasedeno prečko.

## Drugače: Bolj natančno

**Sommerfeldov razvoj.** Naj bo $T \ll T_F$ in $\phi(\varepsilon)$ blizu $\mu$ gladka. Odvod $-\bar n'(\varepsilon)$ je ozek simetričen vrh s ploščino $1$ in povprečjem $\langle(\varepsilon - \mu)^2\rangle = \frac{\pi^2}{3}(k_BT)^2$. Integracija po delih zato da

$$\int_0^\infty\phi\,\bar n\,\mathrm d\varepsilon \approx \int_0^\mu\phi\,\mathrm d\varepsilon + \frac{\pi^2}{6}(k_BT)^2\phi'(\mu)$$

S $\phi = g$ in stalnim $N$ dobimo $\mu \approx \varepsilon_F\left[1 - \frac{\pi^2}{12}\left(\frac{T}{T_F}\right)^2\right]$. S $\phi = \varepsilon g$ in tem premikom ostane $U - U_0 = \frac{\pi^2}{6}(k_BT)^2g(\varepsilon_F)$. Ker je $g(\varepsilon_F) = \frac{3N}{2\varepsilon_F}$, je $C_V = \frac{\pi^2}{2}Nk_B\frac{T}{T_F}$.

**Energija in tlak kondenzata.** Z isto vrsto kot za $N_{\mathrm{vzb}}$ dobimo pod $T_c$ energijo $U = \frac{3}{2}k_BT\,\frac{V}{\lambda^3}\sum j^{-5/2}$, kjer je vsota $1{,}341$. Tlak $p = \frac{2U}{3V}$ je odvisen le od temperature. Stiskanje pri stalni $T$ ga ne poveča, le več delcev potisne v osnovno stanje.

**Zakaj ima bela pritlikavka največjo maso.** Tlak, ki uravnoteži gravitacijo, je reda $GM^2/r^4$. Nerelativistični degeneracijski tlak je sorazmeren z $n^{5/3} \propto M^{5/3}/r^5$; izenačitev da $r \propto M^{-1/3}$: težja zvezda je *manjša*. Pri zelo veliki gostoti so elektroni skoraj svetlobno hitri, $\varepsilon \approx pc$, in tlak je sorazmeren z $n^{4/3} \propto M^{4/3}/r^4$. Polmer se pokrajša in ravnovesje je mogoče le pri eni masi. Natančen račun za nevrtečo se zvezdo z dvema nukleonoma na elektron da približno $1{,}4$ mase Sonca.

## Drugače: Uporaba v stroki

**Astrofizika.** Zveza med maso in polmerom iz prejšnjega razdelka je preizkus modela. Pri dvojnih zvezdah maso določimo iz gibanja, polmer iz izseva in temperature. Nevrteče se bele pritlikavke z maso nad približno $1{,}4$ mase Sonca po tem modelu ne morejo obstajati.

**Fizika nizkih temperatur.** Pod nekaj kelvini nihanje kristala zamre hitreje kot linearni prispevek elektronov. Razmerje $C/T$, podaljšano do $T = 0$, da $\gamma$ in s tem oceno gostote stanj pri Fermijevi energiji.

**Hladni atomi.** Leta 1995 so v razredčenih parah $\mathrm{^{87}Rb}$ in $\mathrm{^{23}Na}$ prvič opazili kondenzat. V razredčenem plinu so atomi daleč narazen in sile med njimi manj pomembne, zato se preprosta teorija z meritvami ujema mnogo bolje kot pri tekočem heliju. V pasti pa eksponent ni $\frac{3}{2}$. Pri harmonični pasti v treh razsežnostih je $\varepsilon$ vsota treh energij nihanja, stanj z energijo do $\varepsilon$ je zato sorazmerno $\varepsilon^3$ in $g \propto \varepsilon^2$. Integral za $N_{\mathrm{vzb}}$ tedaj raste s $T^3$ in delež kondenzata je $1 - (T/T_c)^3$.

## Preveri se

? Katera trditev o kemijskem potencialu je pravilna?
- Pri fermionih mora biti pod najnižjo energijo stanja, sicer vsota divergira.
~ To je pogoj za bozone. Vsota za fermione ima le dva člena in ne more divergirati.
+ Pri idealnem plinu atomov s stalnim številom ga določa zahteva, da je vsota zasedenosti enaka $N$.
- Pri vseh bozonih je natanko nič.
~ To velja za fotone v votlini, katerih število ni stalno. Pri atomih je µ negativen.
- Pri fermionih je to energija, nad katero ni nobenega delca.
~ Tako je le pri T = 0. Pri T > 0 je tudi nad µ nekaj zasedenih stanj, pri ε = µ pa je zasedenost ½.
> $N = \sum\bar n(\varepsilon)$ je enačba za $\mu$. Rešitev se spreminja s temperaturo in gostoto.

? Graf kaže zasedenost stanj v kovini pri neki temperaturi (izmišljeni podatki). Kolikšna je energija $k_BT$ v elektronvoltih?
:::risba graf
opis: Fermi-Diracova porazdelitev v odvisnosti od energije v elektronvoltih. Pri 3,0 je zasedenost 0,5, pri 4,0 je 0,12. Črtkani črti označujeta točko pri 4,0.
x: 0 .. 6 | 1 | energija (eV)
y: 0 .. 1,1 | 0,1 | zasedenost
f: 1/(exp((x-3)/0,5)+1) | modra debelo
točka: 3; 0,5 | (3,0; 0,50) | desno
točka: 4; 0,12 | (4,0; 0,12) | desno nad
črta: 4; 0 -> 4; 0,12 | siva črtkano
:::
= 0,50 eV | 0,02
~ 1 | To je razdalja točke od µ. Iz 0,12 sledi, da je ta razdalja 2kT.
~ 0,47 | Uporabil si Boltzmannov faktor. Pri zasedenosti 0,12 enica v imenovalcu že nekaj spremeni.
~ 3 | To je kemijski potencial, kjer je zasedenost ½.
> $\mu = 3{,}0\,\mathrm{eV}$. Iz $\frac{1}{0{,}12} - 1 \approx 7{,}33$ sledi $\frac{1{,}0\,\mathrm{eV}}{k_BT} = \ln 7{,}33 \approx 1{,}99$, zato je $k_BT \approx 0{,}50\,\mathrm{eV}$.

? Študent rešuje: »Hladen nerelativistični elektronski plin stisnemo na osmino prostornine. (1) Gostota se poveča $8$-krat. (2) $\varepsilon_F$ se poveča $4$-krat. (3) Tlak $\frac{2}{5}n\varepsilon_F$ se poveča $4$-krat.« Kje je napaka?
- V koraku 1: število elektronov se pri stiskanju zmanjša.
~ Elektroni ostanejo v posodi, N je stalen, zato n res zraste 8-krat.
- V koraku 2: energija je sorazmerna z gostoto, zato zraste $8$-krat.
~ Velja n na 2/3, 8 na 2/3 pa je 4. Korak je pravilen.
+ V koraku 3: poveča se tudi $n$, zato tlak zraste $32$-krat.
- Napake ni.
~ V izrazu za tlak nastopa poleg ε_F tudi n, tega je študent v zadnjem koraku izpustil.
> $p \propto n\varepsilon_F \propto n^{5/3}$ in $8^{5/3} = 32$.

? Razvrsti pline po $n\lambda^3$, od najbolj klasičnega do najbolj degeneriranega.
1. argon pri $298\,\mathrm K$ in $1\,\mathrm{bar}$
2. oblak $\mathrm{^{87}Rb}$ z $n = 10^{19}\,\mathrm{m^{-3}}$ pri $1\,\mathrm{\mu K}$ (izmišljeni podatki), $\lambda = 0{,}19\,\mathrm{\mu m}$
3. tekoči $\mathrm{^4He}$ pri $2{,}18\,\mathrm K$, $n = 2{,}2 \cdot 10^{28}\,\mathrm{m^{-3}}$, $\lambda = 0{,}59\,\mathrm{nm}$
4. elektroni v bakru pri $300\,\mathrm K$, $n = 8{,}5 \cdot 10^{28}\,\mathrm{m^{-3}}$, $\lambda = 4{,}3\,\mathrm{nm}$
> Vrednosti so približno $10^{-7}$; $0{,}07$; $4{,}5$ in $7 \cdot 10^3$. Nizka temperatura sama ni dovolj, šteje tudi gostota.

? V enakomerni optični škatli je razredčen plin bozonov pri $T = 0{,}25\,T_c$ (izmišljen podatek). Kolikšen delež atomov je v osnovnem stanju, če ga opišemo kot idealni plin?
= 0,875 | 0,005
~ 0,125 | To je delež v vzbujenih stanjih. Kondenzat je preostanek.
~ 0,75 | Odštel si T/Tc brez eksponenta 3/2.
~ 0,984 | Uporabil si eksponent 3. V škatli v treh razsežnostih je 3/2.
> $\frac{N_0}{N} = 1 - 0{,}25^{3/2} = 1 - 0{,}125 = 0{,}875$.

:::simboli
\bar n | povprečna zasedenost enega stanja | \bar n = \frac{1}{\mathrm e^{(\varepsilon - \mu)/(k_BT)} \pm 1} | –
Z_{\mathrm v} | velekanonična vsota enega stanja | Z_{\mathrm v} = \sum_N q^N | –
q | utež stanja z enim delcem | q = \mathrm e^{-\beta(\varepsilon - \mu)} | –
\varepsilon | energija enodelčnega stanja | | J
\mu | kemijski potencial | \mu = \left(\frac{\partial F}{\partial N}\right)_{T, V} | J
\varepsilon_F | Fermijeva energija | \varepsilon_F = \frac{\hbar^2}{2m}(3\pi^2n)^{2/3} | J
T_F | Fermijeva temperatura | T_F = \frac{\varepsilon_F}{k_B} | K
p_F | gibalna količina na Fermijevi meji | p_F = \hbar(3\pi^2n)^{1/3} | kg\,m/s
k_F | valovni vektor na Fermijevi meji | k_F = (3\pi^2n)^{1/3} | m^{-1}
g | gostota stanj | g = \frac{\mathrm dN}{\mathrm d\varepsilon} | J^{-1} | število stanj na enoto energije
s | spin delca | | –
N | število delcev | | –
N_{\mathrm{vzb}} | število delcev v vzbujenih stanjih | | –
N_0 | število delcev v osnovnem stanju | | –
n | številska gostota | n = \frac{N}{V} | m^{-3}
n_2 | ploskovna gostota delcev | | m^{-2}
n_\gamma | številska gostota fotonov | n_\gamma = \frac{2{,}404}{\pi^2}\left(\frac{k_BT}{\hbar c}\right)^3 | m^{-3}
\lambda | termična valovna dolžina | \lambda = \frac{h}{\sqrt{2\pi mk_BT}} | m
\zeta | kemijski potencial, zapisan kot utež: potenca z eksponentom $\mu/(k_BT)$ | \zeta = \mathrm e^{\mu/(k_BT)} | –
j | zaporedna številka člena vrste | | –
T_c | temperatura kondenzacije | T_c = \frac{2\pi\hbar^2}{mk_B}\left(\frac{n}{2{,}612}\right)^{2/3} | K
T | temperatura | | K
\beta | obratna temperatura | \beta = \frac{1}{k_BT} | J^{-1}
U, U_0 | notranja energija, pri absolutni ničli | | J
C_V, C | toplotna kapaciteta | C_V = \frac{\partial U}{\partial T} | J/K
\gamma | koeficient elektronske toplotne kapacitete | \gamma = \frac{\pi^2R}{2T_F} | J/(mol\,K^2)
p | tlak; v integralih in gostoti stanj gibalna količina | p = \frac{2}{5}n\varepsilon_F | Pa
V | prostornina | | m^3
A | ploščina ravnine | | m^2
m, m_e | masa delca, elektrona | | kg
u | atomska enota mase | | kg
M | masa zvezde | | kg
r | polmer zvezde | | m
\varrho | gostota snovi | | kg/m^3
E | energija sistema | | J
\omega | krožna frekvenca načina | | s^{-1}
d | znak za diferencial | |
x | brezrazsežna energija | x = \frac{\varepsilon}{k_BT} | –
\phi | gladka funkcija energije | |
c | hitrost svetlobe | | m/s
\hbar | reducirana Planckova konstanta | \hbar = \frac{h}{2\pi} | J\,s
h | Planckova konstanta | | J\,s
k_B | Boltzmannova konstanta | | J/K
R | splošna plinska konstanta | R = N_Ak_B | J/(mol\,K)
N_A | Avogadrova konstanta | | mol^{-1}
G | gravitacijska konstanta | | N\,m^2/kg^2
e | osnova naravnih logaritmov | | –
:::

<<RACUN
vrednost: 8.61733*10^(-5)*300 | 0.025852
vrednost: 1/(exp(0.10/0.025852)+1) | 0.02047
vrednost: 2*0.025852*ln(9) | 0.11361
vrednost: 0.1136/7.04 | 0.01614
vrednost: 146/(4.0026*1.66054)/10 | 2.1966
vrednost: (2.1966*10^28/2.612)^(2/3)/10^18 | 4.1358
vrednost: 2*pi*(1.054572*10^(-34))^2*4.136*10^18/(6.6465*10^(-27)*1.380649*10^(-23)) | 3.149
vrednost: 1-(2/3.149)^(3/2) | 0.4938
vrednost: 4*pi/3*6.378^3/1000 | 1.08678
vrednost: 1.830*10^9/(2*1.66054*10^(-27))/10^35 | 5.510
vrednost: 1.054572*10^(-34)*(3*pi^2*5.51*10^35)^(1/3)*10^22 | 2.6746
vrednost: (2.675*10^(-22))^2/(2*9.10938*10^(-31))*10^14 | 3.9276
vrednost: 3.9276*10^(-14)/(1.602177*10^(-16)) | 245.14
vrednost: 0.4*5.51*3.93 | 8.662
vrednost: 0.47*4.184 | 1.9665
vrednost: 1.97/1.73 | 1.1387
vrednost: 5.51*10^35/2*1.380649*10^(-23)*10^7/10^19 | 3.804
vrednost: 2.675*10^(-22)/(9.10938*10^(-31)*2.99792*10^8) | 0.9795
vrednost: 511*(sqrt(1+0.9795^2)-1) | 204.3
vrednost: 1.380649*2.73/(1.054572*2.99792)*1000 | 1192.2
vrednost: 2.404/pi^2*1192.2^3/10^6 | 412.7
vrednost: 862*6.02214/0.039098/10^5 | 1.3277
vrednost: (3*pi^2*1.3277*10^28)^(1/3)/10^9 | 7.325
vrednost: (1.054572*0.7325)^2/(2*0.910938) | 0.32752
vrednost: 3.275/1.380649 | 2.3721
vrednost: pi^2*8.31446/(2*23721)*1000 | 1.7297
vrednost: 1.73*0.3/12.47 | 0.04162
vrednost: pi*1.054572^2*3/(0.070*9.10938)/10 | 1.6438
vrednost: 25.852*ln(exp(10.26/25.852)-1) | -18.59
vrednost: 1-0.5^1.5 | 0.64645
vrednost: 1-0.25^1.5 | 0.875
vrednost: ln(1/0.12-1) | 1.9924
vrednost: 2*pi*1.054572^2 | 6.9877
vrednost: 6.6465*1.380649 | 9.1765
vrednost: 9.10938*2.99792/10 | 2.7309
vrednost: 1.054572*2.99792 | 3.1615
vrednost: 1.054572*7.325 | 7.7247
vrednost: 8^(5/3) | 32
enako: q/(1+q) | 1/(1/q+1)
enako: q/(1-q) | 1/(1/q-1)
odvod: -ln(1-q) | q | 1/(1-q)
>>
