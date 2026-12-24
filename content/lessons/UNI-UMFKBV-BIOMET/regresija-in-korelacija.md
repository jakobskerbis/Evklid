---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Agronom vse poletje spremlja rast koruze. Vsak teden bi rad vedel, kolikšna je masa nadzemnega dela rastline. Če jo požanje in stehta, dobi natančen odgovor, a naslednji teden te rastline ni več. Višino pa z merilno palico izmeri v nekaj sekundah in rastlina raste naprej.

Zato na nekaj rastlinah izmeri oboje, višino in maso, ter poišče premico, ki iz prve napove drugo. Potem ga čakajo tri zahtevna vprašanja. Koliko gramov pomeni en centimeter višine? Kolikšen del razlik v masi višina sploh razloži? Za koliko se napoved lahko zmoti?

Enako nalogo ima elektrotehnik, ki umerja senzor, ali informatik, ki iz števila zahtevkov napoveduje obremenitev strežnika. V tej temi bomo račun gradili ob štirih mikavnih, a napačnih sklepih, ker prav ti pokvarijo največ poročil.

## Razlaga

**1. Mikavna misel: »Bolj strma premica pomeni močnejšo povezanost.«** Izmišljene, a smiselne meritve petih rastlin koruze (sveža masa nadzemnega dela):

| višina $x$ [cm] | masa $y$ [g] |
|---|---|
| 120 | 400 |
| 140 | 480 |
| 160 | 560 |
| 180 | 580 |
| 200 | 680 |

Dva agronoma obdelata iste meritve. Prvi pusti maso v gramih in dobi premico z naklonom $3{,}3$. Drugi jo zapiše v kilogramih in dobi naklon $0{,}0033$. Rastline so iste, povezanost je ista, »strmina« pa je tisočkrat manjša.

Naklon torej pove, *za koliko* se spremeni $y$, in ima enoto. Za vprašanje, *kako tesno* se točke držijo premice, potrebujemo drugo količino, brez enote. Obe zgradimo iz kovariance.

**2. Kovarianca.** Začnimo pri slučajnih spremenljivkah, saj so meritve njihove vrednosti. $E$ je pričakovana vrednost, $V$ varianca, $\sigma_X = \sqrt{V(X)}$ standardni odklon.

**Definicija.** Naj imata $X$ in $Y$ končni varianci. Njuna **kovarianca** je

$$\mathrm{Cov}(X, Y) = E\bigl((X - E(X))(Y - E(Y))\bigr).$$

Pozitivna je, če se $X$ in $Y$ večinoma hkrati odklonita v isto smer, negativna, če v nasprotni. Za računanje je priročnejši zapis

$$\mathrm{Cov}(X, Y) = E(XY) - E(X)E(Y).$$

**Izpeljava.** Oklepaja zmnožimo in upoštevamo linearnost $E$:

$$E(XY) - E(X)E(Y) - E(X)E(Y) + E(X)E(Y).$$

Zadnja dva člena se uničita. $\square$

Iz definicije sledi $\mathrm{Cov}(X, X) = V(X)$. Dodana konstanta ne vpliva na odklone, množitelj pa gre pred kovarianco:

$$\mathrm{Cov}(aX + c,\, bY + d) = ab\,\mathrm{Cov}(X, Y).$$

:::premisli
Upora iz istega koluta vežemo zaporedno. Če je prvi nad nazivno vrednostjo, je večinoma tudi drugi. Bo razpršenost skupne upornosti večja, enaka ali manjša kot pri uporih, izbranih neodvisno? Napovej in utemelji, nato preveri v nadaljevanju.
---
Večja. Odklona imata pogosto isti predznak in se seštejeta, namesto da bi se delno izničila. Primer: če je vsaka varianca $1\,\Omega^2$ in kovarianca $0{,}5\,\Omega^2$, je varianca vsote $3\,\Omega^2$ namesto $2\,\Omega^2$.
:::

**Izrek (varianca vsote).** Če imata $X$ in $Y$ končni varianci, je

$$V(X + Y) = V(X) + V(Y) + 2\,\mathrm{Cov}(X, Y).$$

**Dokaz.** Odklon vsote je vsota odklonov $U + W$, kjer je $U = X - E(X)$ in $W = Y - E(Y)$. Velja

$$E\bigl((U + W)^2\bigr) = E(U^2) + E(W^2) + 2E(UW),$$

to pa so ravno zapisani členi. $\square$

**3. Koeficient korelacije.** Kovarianca višine in mase ima enoto $\mathrm{cm \cdot g}$, zato njene velikosti ne znamo presoditi. Delimo jo s standardnima odklonoma.

**Definicija.** Če je $\sigma_X > 0$ in $\sigma_Y > 0$, je **koeficient korelacije**

$$\rho = \frac{\mathrm{Cov}(X, Y)}{\sigma_X\sigma_Y}.$$

**Izrek.** Velja $-1 \leq \rho \leq 1$. Enakost $|\rho| = 1$ velja natanko tedaj, ko je z verjetnostjo $1$ $Y = \alpha + \beta X$ za neki števili $\alpha$ in $\beta \neq 0$.

**Dokaz.** Vzemimo $X' = \frac{X}{\sigma_X}$ in $Y' = \frac{Y}{\sigma_Y}$. Obe imata varianco $1$, njuna kovarianca je $\rho$. Varianca ni nikoli negativna, zato je

$$0 \leq V(X' + Y') = 2 + 2\rho,$$

$$0 \leq V(X' - Y') = 2 - 2\rho.$$

Prva neenakost da $\rho \geq -1$, druga $\rho \leq 1$. Pri $\rho = 1$ je $V(X' - Y') = 0$, torej je $X' - Y'$ konstanta in $Y$ linearna funkcija $X$; pri $\rho = -1$ sklepamo enako z vsoto. Obratno je pri $Y = \alpha + \beta X$ kovarianca $\beta\sigma_X^2$, zato je $\rho = \frac{\beta}{|\beta|} = \pm 1$. $\square$

**4. Mikavna misel: »Korelacija je nič, torej sta neodvisni.«** V eno smer sklep drži.

**Izrek.** Neodvisni spremenljivki s končnima variancama sta **nekorelirani**: $\mathrm{Cov}(X, Y) = 0$.

**Dokaz.** Pri neodvisnih spremenljivkah je $E(XY) = E(X)E(Y)$. $\square$

Obrat ne velja. Naj $X$ zavzame vrednosti $-1, 0, 1$, vsako z verjetnostjo $\frac13$, in naj bo $Y = X^2$. Potem je $E(X) = 0$ in $E(XY) = E(X^3) = 0$, zato je $\mathrm{Cov}(X, Y) = 0$. Vendar $X$ natančno določa $Y$. Korelacija ne vidi zveze, ki enkrat pada in drugič enako raste. (Izjema: če sta $X$ in $Y$ *skupaj* normalno porazdeljeni, iz $\rho = 0$ sledi neodvisnost.)

**5. Najboljša linearna napoved.** Želimo napovedati $Y$ z izrazom $\alpha + \beta X$ in meriti napako s povprečnim kvadratom.

**Izrek.** Naj bo $V(X) > 0$ in $V(Y) > 0$. Vrednost $E\bigl((Y - \alpha - \beta X)^2\bigr)$ je najmanjša natanko pri

$$\beta = \frac{\mathrm{Cov}(X, Y)}{V(X)}, \qquad \alpha = E(Y) - \beta E(X),$$

in najmanjša vrednost je $V(Y)(1 - \rho^2)$.

**Dokaz.** Za $Z = Y - \alpha - \beta X$ je $E(Z^2) = V(Z) + E(Z)^2$. Drugi člen je z izbiro $\alpha$ enak nič, prvi od $\alpha$ ni odvisen. Krajše pišimo $C = \mathrm{Cov}(X, Y)$ in dopolnimo do kvadrata:

$$V(Z) = V(Y) - 2\beta C + \beta^2V(X),$$

$$V(Z) = V(X)\left(\beta - \frac{C}{V(X)}\right)^2 + V(Y) - \frac{C^2}{V(X)}.$$

Kvadrat je nič natanko pri $\beta = \frac{C}{V(X)}$. Ostane $V(Y) - \frac{C^2}{V(X)} = V(Y)(1 - \rho^2)$. $\square$

**6. Od verjetnosti do meritev.** Za $n$ izmerjenih parov nadomestimo pričakovane vrednosti s povprečji. **Vzorčna kovarianca** in **vzorčni koeficient korelacije** sta

$$s_{xy} = \frac{1}{n - 1}\sum_{i=1}^n(x_i - \bar x)(y_i - \bar y),$$

$$r = \frac{s_{xy}}{s_xs_y},$$

kjer sta $s_x$ in $s_y$ vzorčna standardna odklona. **Regresijska premica** $\hat y = a + bx$ ima

$$b = \frac{s_{xy}}{s_x^2} = r\,\frac{s_y}{s_x}, \qquad a = \bar y - b\bar x.$$

To je premica z najmanjšo vsoto kvadratov navpičnih odklonov $\sum(y_i - \hat y_i)^2$. Izrek iz 5. točke namreč uporabimo za poskus, v katerem vsak izmerjeni par izberemo z verjetnostjo $\frac1n$; faktorja $\frac1n$ in $\frac{1}{n-1}$ se v ulomku krajšata.

Pri koruzi je $\bar x = 160$, $\bar y = 540$. Vsote odklonov označimo z veliko črko: $S_{xx} = \sum(x_i - \bar x)^2 = 4000$, $S_{xy} = \sum(x_i - \bar x)(y_i - \bar y) = 13\,200$, $S_{yy} = \sum(y_i - \bar y)^2 = 44\,800$. Zato je

$$b = \frac{13\,200}{4000} = 3{,}3, \qquad a = 540 - 3{,}3 \cdot 160 = 12,$$

$$r = \frac{13\,200}{\sqrt{4000 \cdot 44\,800}} = 0{,}986.$$

**7. Mikavna misel: »$r = 0{,}7$ pomeni, da je pojasnjenih $70\,\%$.«** Izrek o najboljši napovedi pove drugače: brez $X$ je napaka $V(Y)$, z njim $V(Y)(1 - \rho^2)$. Zmanjša se za delež $\rho^2$.

**Definicija.** **Determinacijski koeficient** je delež razpršenosti $y$, ki ga pojasni regresijska premica:

$$r^2 = 1 - \frac{\sum(y_i - \hat y_i)^2}{\sum(y_i - \bar y)^2}.$$

Pri $r = 0{,}7$ je pojasnjenih le $49\,\%$ razpršenosti. Pri koruzi je $r^2 = 0{,}972$: višina pojasni $97\,\%$ razpršenosti mase. Oba agronoma z začetka dobita isti $r$ in isti $r^2$.

**8. Mikavna misel: »Premico lahko kar obrnemo.«** Tokrat presodi najprej sam.

:::premisli
Premica $\hat y = 12 + 3{,}3x$ napove maso iz višine. Nekdo iz nje izrazi $x$ in rezultat razglasi za regresijsko premico, ki napove višino iz mase. Ali je to res ista premica? Pomisli, katere odklone smo zmanjševali.
---
Ni. Zmanjševali smo navpične odklone (v gramih), pri napovedi višine pa bi morali vodoravne (v centimetrih). Naklon nove regresije je $\frac{s_{xy}}{s_y^2} = \frac{13\,200}{44\,800} = 0{,}295$, obrnjena stara premica pa ima $\frac{1}{3{,}3} = 0{,}303$. Ujemata se le, če vse točke ležijo na premici.
:::

Naj bo $b_{yx}$ naklon za napoved $y$ iz $x$ in $b_{xy}$ za napoved $x$ iz $y$. Njun produkt je

$$b_{yx}\,b_{xy} = \frac{s_{xy}^2}{s_x^2s_y^2} = r^2.$$

Obe premici gresta skozi $(\bar x, \bar y)$. Čim šibkejša je povezanost, tem bolj se razpreta.

Na skici napovej, preden premakneš drsnik: rastline z enako višino naj se po masi vse bolj razlikujejo. Katera od premic se bo zasukala?

:::skica dve-premici/razpiranje
opis: Interaktivna skica. Pet rastlin koruze, visokih od 120 do 200 cm, in dve regresijski premici skozi točko povprečij (160 cm, 540 g). Na začetku je naklon za napoved mase iz višine 3,3 g/cm, r je 0,986, r² je 0,972, premici se skoraj prekrivata. Drsnik povečuje odklone mase od prve premice do osemkratnih. Prva premica ostane ves čas ista, r in r² padata, premica za napoved višine iz mase pa se od nje razpira. Pri šestkratnih odklonih je r približno 0,70, pojasnjena pa je le polovica razpršenosti.
:::

**9. Koliko zaupati naklonu in napovedi.** Drugih pet rastlin bi dalo malo drugačno premico. Vzemimo model $Y_i = \beta_0 + \beta_1x_i + \varepsilon_i$, kjer so $x_i$ znane vrednosti (ne vse enake), odkloni $\varepsilon_i$ pa neodvisni, s pričakovano vrednostjo $0$ in enako varianco $\sigma^2$.

**Izrek.** Tedaj je $E(b) = \beta_1$ in $V(b) = \frac{\sigma^2}{S_{xx}}$.

**Dokaz.** Ker je $\sum(x_i - \bar x) = 0$, je $b = \frac{1}{S_{xx}}\sum(x_i - \bar x)Y_i$. Vstavimo model: člen z $\beta_0$ odpade, člen z $\beta_1$ da $\beta_1$, zato je

$$b = \beta_1 + \frac{1}{S_{xx}}\sum(x_i - \bar x)\varepsilon_i.$$

Pričakovana vrednost vsote je $0$. Zaradi neodvisnosti se variance seštejejo: $\frac{1}{S_{xx}^2}\sum(x_i - \bar x)^2\sigma^2 = \frac{\sigma^2}{S_{xx}}$. $\square$

Praktičen nauk: naklon določimo natančneje, če $x$ izberemo široko narazen.

Neznani $\sigma$ ocenimo z odkloni od premice; dve prostostni stopnji porabimo za $a$ in $b$:

$$s = \sqrt{\frac{\sum(y_i - \hat y_i)^2}{n - 2}}.$$

Če so odkloni še normalno porazdeljeni, sta **interval zaupanja za naklon** in **napovedni interval** za eno novo meritev pri $x_0$ s stopnjo $1 - \alpha$

$$b \pm t^*\frac{s}{\sqrt{S_{xx}}},$$

$$\hat y_0 \pm t^*s\sqrt{1 + \frac1n + \frac{(x_0 - \bar x)^2}{S_{xx}}},$$

kjer je $t^* = t_{n-2;\,1-\alpha/2}$ in $\hat y_0 = a + bx_0$. Enica pod korenom je razpršenost nove meritve same; ne izgine niti pri zelo velikem $n$.

:::risba graf
opis: Pet rastlin z regresijsko premico 12 + 3,3x in črtkanima mejama 95-odstotnega napovednega intervala. Pas je najožji pri povprečni višini 160 cm, kjer sega približno 71 g nad in pod premico, na robovih pa 82 g.
x: 110 .. 210 | 20 | višina [cm]
y: 250 .. 850 | 100 | masa [g]
f: 12 + 3,3*x | oranžna debelo | 120 .. 200
f: 12 + 3,3*x + 64,69*sqrt(1,2 + (x - 160)^2/4000) | siva črtkano | 120 .. 200
f: 12 + 3,3*x - 64,69*sqrt(1,2 + (x - 160)^2/4000) | siva črtkano | 120 .. 200
točka: 120; 400 | | desno | modra
točka: 140; 480 | | desno | modra
točka: 160; 560 | | desno | modra
točka: 180; 580 | | desno | modra
točka: 200; 680 | | desno | modra
podnapis: Polna črta je premica, črtkani črti sta meji napovednega intervala
:::

Pri koruzi je vsota kvadratov odklonov $1240$, zato je

$$s = \sqrt{\frac{1240}{3}} = 20{,}3\,\mathrm{g}.$$

Pri $95\,\%$ zaupanju je $t^* = 3{,}182$. Za rastlino, visoko $170\,\mathrm{cm}$, napovemo maso $573\,\mathrm{g}$, napovedni interval pa je $573 \pm 72\,\mathrm{g}$. V poročilu zato za eno rastlino navedemo razpon, ne le sredine. Pas velja samo med $120$ in $200\,\mathrm{cm}$, kjer imamo meritve.

## Rešeni primeri

Podatki v primerih, nalogah in vprašanjih so zgledni.

### Primer 1: izpadi spletne storitve (lažji)

Za vsak teden preštejejo izpade spletne storitve: $X$ je število izpadov podatkovne zbirke, $Y$ število izpadov spletnega strežnika. Verjetnosti $P(X = x, Y = y)$ so:

| | $Y = 0$ | $Y = 1$ | $Y = 2$ |
|---|---|---|---|
| $X = 0$ | 0,4 | 0,1 | 0 |
| $X = 1$ | 0,1 | 0,2 | 0,2 |

Izračunaj $\mathrm{Cov}(X, Y)$, $\rho$ in $V(X + Y)$.

**Podatki:** tabela skupne porazdelitve
**Iščemo:** $\mathrm{Cov}(X, Y)$, $\rho$, $V(X + Y)$

:::formula
$\mathrm{Cov}(X, Y) = E(XY) - E(X)E(Y)$, $\rho = \frac{\mathrm{Cov}(X, Y)}{\sigma_X\sigma_Y}$
:::

**Rešitev:**

1. Robni porazdelitvi: $P(X = 1) = 0{,}5$; $P(Y = 1) = 0{,}3$; $P(Y = 2) = 0{,}2$.
2. Pričakovani vrednosti: $E(X) = 0{,}5$ in $E(Y) = 0{,}3 + 2 \cdot 0{,}2 = 0{,}7$.
3. K $E(XY)$ prispevata le polji z $X = 1$ in $Y > 0$:

   $$E(XY) = 1 \cdot 0{,}2 + 2 \cdot 0{,}2 = 0{,}6.$$

4. Kovarianca:

   $$\mathrm{Cov}(X, Y) = 0{,}6 - 0{,}5 \cdot 0{,}7 = 0{,}25.$$

5. Varianci: $V(X) = 0{,}5 - 0{,}5^2 = 0{,}25$. Ker je $E(Y^2) = 0{,}3 + 4 \cdot 0{,}2 = 1{,}1$, je $V(Y) = 1{,}1 - 0{,}7^2 = 0{,}61$.
6. Korelacija:

   $$\rho = \frac{0{,}25}{\sqrt{0{,}25 \cdot 0{,}61}} = 0{,}64.$$

7. Varianca vsote:

   $$V(X + Y) = 0{,}25 + 0{,}61 + 2 \cdot 0{,}25 = 1{,}36.$$

8. Odgovor: izpadi zbirke in strežnika se večinoma pojavljajo v istih tednih ($\rho = 0{,}64$), zato ima skupno število izpadov večjo varianco ($1{,}36$), kot bi jo imelo pri neodvisnih izpadih ($0{,}86$).

### Primer 2: dušik in pšenica

Na štirih parcelah so pšenici dali različne odmerke dušika $x$ in izmerili pridelek zrnja $y$.

| dušik [kg/ha] | pridelek [t/ha] |
|---|---|
| 0 | 4,1 |
| 50 | 5,3 |
| 100 | 6,3 |
| 150 | 7,1 |

Izračunaj premico in determinacijski koeficient, razloži naklon in presodi napoved pri $400\,\mathrm{kg/ha}$.

**Podatki:** $n = 4$ pari iz tabele
**Iščemo:** $a$, $b$, $r^2$, presoja napovedi

:::formula
$b = \frac{S_{xy}}{S_{xx}}$, $a = \bar y - b\bar x$, $r^2 = \frac{S_{xy}^2}{S_{xx}S_{yy}}$
:::

**Rešitev:**

1. Povprečji: $\bar x = 75\,\mathrm{kg/ha}$, $\bar y = \frac{22{,}8}{4} = 5{,}7\,\mathrm{t/ha}$.
2. Odkloni $x$: $-75; -25; 25; 75$. Odkloni $y$: $-1{,}6;\ -0{,}4;\ 0{,}6;\ 1{,}4$.
3. Vsote:

   $$S_{xx} = 2 \cdot 75^2 + 2 \cdot 25^2 = 12\,500,$$

   $$S_{xy} = 120 + 10 + 15 + 105 = 250,$$

   $$S_{yy} = 2{,}56 + 0{,}16 + 0{,}36 + 1{,}96 = 5{,}04.$$

4. Premica: $b = \frac{250}{12\,500} = 0{,}02$ in $a = 5{,}7 - 0{,}02 \cdot 75 = 4{,}2$.
5. Determinacija:

   $$r^2 = \frac{250^2}{12\,500 \cdot 5{,}04} = 0{,}992.$$

6. Pri $400\,\mathrm{kg/ha}$ bi premica dala $4{,}2 + 0{,}02 \cdot 400 = 12{,}2\,\mathrm{t/ha}$. Odmerek je daleč zunaj poskusa. Odkloni od premice $-0{,}1;\ 0{,}1;\ 0{,}1;\ -0{,}1$ že nakazujejo, da se rast umirja.
7. Odgovor: $\hat y = 4{,}2 + 0{,}02x$. V območju poskusa vsak dodatni kilogram dušika v povprečju prinese $0{,}02\,\mathrm{t} = 20\,\mathrm{kg}$ zrnja. Napoved pri $400\,\mathrm{kg/ha}$ ni upravičena.

### Primer 3: umerjanje merilnika sile (raven izpita, zadnji korak ti)

Merilnik sile obremenijo z desetimi znanimi silami $x$ (od $0{,}5$ do $9{,}5\,\mathrm{kN}$) in odčitajo napetost $y$ (v $\mathrm{mV}$). Dobijo

$$\sum x = 50, \qquad \sum y = 100{,}5,$$

$$\sum x^2 = 330, \qquad \sum xy = 658{,}5,$$

$$\sum y^2 = 1314{,}545.$$

Proizvajalec navaja občutljivost $2\,\mathrm{mV/kN}$. (a) Določi premico in $r^2$. (b) Zapiši $95\,\%$ interval zaupanja za občutljivost in presodi navedbo. (c) Zapiši $95\,\%$ napovedni interval za odčitek pri $8\,\mathrm{kN}$. (d) Naslednji dan merilnik pokaže $14{,}0\,\mathrm{mV}$. Oceni silo. ($t_{8;\,0{,}975} = 2{,}306$)

**Podatki:** $n = 10$, pet vsot, kvantil $2{,}306$, $x_0 = 8\,\mathrm{kN}$, $y = 14{,}0\,\mathrm{mV}$
**Iščemo:** $a$, $b$, $r^2$, oba intervala, sila

:::formula
$S_{xy} = \sum xy - n\bar x\bar y$, $b \pm t^*\frac{s}{\sqrt{S_{xx}}}$, $\hat y_0 \pm t^*s\sqrt{1 + \frac1n + \frac{(x_0 - \bar x)^2}{S_{xx}}}$
:::

**Rešitev:**

1. Povprečji sta $\bar x = 5$ in $\bar y = 10{,}05$. Vsote odklonov:

   $$S_{xx} = 330 - 10 \cdot 5^2 = 80,$$

   $$S_{xy} = 658{,}5 - 10 \cdot 5 \cdot 10{,}05 = 156,$$

   $$S_{yy} = 1314{,}545 - 10 \cdot 10{,}05^2 = 304{,}52.$$

2. (a) Naklon in začetna vrednost sta

   $$b = \frac{156}{80} = 1{,}95\,\mathrm{mV/kN},$$

   $$a = 10{,}05 - 1{,}95 \cdot 5 = 0{,}3\,\mathrm{mV}.$$

   Determinacija je $r^2 = \frac{156^2}{80 \cdot 304{,}52} = 0{,}999$.

3. (b) Nepojasnjena vsota kvadratov je

   $$S_{yy} - bS_{xy} = 304{,}52 - 304{,}2 = 0{,}32,$$

   zato je

   $$s = \sqrt{\frac{0{,}32}{8}} = 0{,}2\,\mathrm{mV}.$$

4. Polovica širine intervala za naklon:

   $$2{,}306 \cdot \frac{0{,}2}{\sqrt{80}} = 0{,}052.$$

   Interval je $[1{,}898;\ 2{,}002]\,\mathrm{mV/kN}$. Vrednost $2$ je ravno še v njem, zato navedbe ne moremo ovreči.
5. (c) Napoved je $0{,}3 + 1{,}95 \cdot 8 = 15{,}9\,\mathrm{mV}$, polovica širine pa

   $$2{,}306 \cdot 0{,}2\sqrt{1 + 0{,}1 + \tfrac{9}{80}} = 0{,}51.$$

   Odčitek pričakujemo med $15{,}4$ in $16{,}4\,\mathrm{mV}$.
6. (d) Naredi sam. Pomisli tudi, ali tu smeš premico obrniti: katera količina je imela pri umerjanju slučajni odklon?

:::premisli
Kolikšna je sila pri odčitku $14{,}0\,\mathrm{mV}$ in zakaj je tukaj obračanje premice upravičeno?
---
Iz $14{,}0 = 0{,}3 + 1{,}95x$ sledi $x = \frac{13{,}7}{1{,}95} = 7{,}03\,\mathrm{kN}$. Sile pri umerjanju smo izbrali sami in so znane, slučajni odklon ima le napetost. Zato je pravilen model »napetost iz sile«, ki ga rešimo po $x$. Premica za napoved $x$ iz $y$ bi bila odvisna od tega, katere sile smo izbrali.
:::

## Pogoste napake

- **Presoja moči po naklonu.** Naklon $3{,}3$ in $0{,}0033$ sta lahko isti podatki v drugih enotah. Moč linearne povezanosti povesta $r$ in $r^2$.
- **Iz $\rho = 0$ sklepati na neodvisnost.** Drži samo obratna smer. Protiprimer $Y = X^2$ pri simetričnem $X$ si zapomni za izpit.
- **Brati $r$ kot odstotek.** Pri $r = 0{,}5$ je pojasnjena četrtina razpršenosti, ne polovica. Prav tako $r^2 = 0{,}9$ ne pomeni, da $90\,\%$ točk leži na premici.
- **Seštevanje varianc brez kovariance.** $V(X + Y) = V(X) + V(Y)$ velja le pri nekoreliranih spremenljivkah.
- **Zamenjava intervalov.** Interval zaupanja za naklon opisuje premico, napovedni interval eno novo meritev. Za presojo posamezne rastline potrebuješ drugega.

## Povzetek

- **Kovarianca** meri skupno odklanjanje:
$$\mathrm{Cov}(X, Y) = E(XY) - E(X)E(Y).$$
- **Varianca vsote** ima dodatni člen $2\,\mathrm{Cov}(X, Y)$.
- **Koeficient korelacije** je brez enote, med $-1$ in $1$:
$$\rho = \frac{\mathrm{Cov}(X, Y)}{\sigma_X\sigma_Y}.$$
- **Neodvisnost** da $\rho = 0$, obratno pa ne velja.
- **Regresijska premica** napove $y$ iz $x$:
$$b = \frac{s_{xy}}{s_x^2}, \qquad a = \bar y - b\bar x.$$
- **Determinacija** $r^2$ je delež razpršenosti $y$, ki ga pojasni premica.
- **Smer** je pomembna: naklona obeh regresij imata produkt $r^2$.
- **Naklon** ima standardno napako $\frac{s}{\sqrt{S_{xx}}}$; napovedni interval je najožji pri $\bar x$.

## Za izpit

Znati moraš povedati:

- definicijo kovariance, računsko obliko in varianco vsote z dokazom,
- dokaz, da je $|\rho| \leq 1$, in kdaj velja enakost,
- zakaj neodvisni spremenljivki nista korelirani, in protiprimer za obrat,
- najboljšo linearno napoved z dokazom in pomen determinacije,
- pričakovano vrednost in varianco naklona s predpostavkami,
- razliko med intervalom zaupanja in napovednim intervalom.

### Naloga 1: trdnost žitnih stebel

Na $27$ steblih pšenice so izmerili premer $x$ (v $\mathrm{mm}$) in upogibno silo ob zlomu $y$ (v $\mathrm{N}$). Povzetki: $\bar x = 4{,}0$, $\bar y = 12$, $s_x = 0{,}5$, $s_y = 3$, $s_{xy} = 1{,}2$. (a) Izračunaj $r$, $r^2$ in premico za napoved sile. (b) Zapiši $95\,\%$ interval zaupanja za naklon ($t_{25;\,0{,}975} = 2{,}060$). (c) Žlahtnitelj išče povprečni premer stebel, ki se zlomijo pri $15\,\mathrm{N}$. Izračunaj ga pravilno in primerjaj z obračanjem premice iz (a).

**Rešitev:**

1. (a) $r = \frac{1{,}2}{0{,}5 \cdot 3} = 0{,}8$ in $r^2 = 0{,}64$. Naklon je $b = \frac{1{,}2}{0{,}5^2} = 4{,}8\,\mathrm{N/mm}$, začetna vrednost $a = 12 - 4{,}8 \cdot 4 = -7{,}2\,\mathrm{N}$.
2. (b) Skupna vsota kvadratov je $S_{yy} = 26 \cdot 3^2 = 234$. Nepojasnjeni del je $(1 - 0{,}64) \cdot 234 = 84{,}24$, zato je

   $$s = \sqrt{\frac{84{,}24}{25}} = 1{,}836\,\mathrm{N}.$$

3. $S_{xx} = 26 \cdot 0{,}5^2 = 6{,}5$. Standardna napaka naklona je

   $$\frac{1{,}836}{\sqrt{6{,}5}} = 0{,}72.$$

   Polovica širine intervala je $2{,}060 \cdot 0{,}72 = 1{,}48$, zato je interval $[3{,}32;\ 6{,}28]\,\mathrm{N/mm}$. Ničle ne vsebuje, zato je povezanost statistično značilna pri $\alpha = 0{,}05$.
4. (c) Zdaj napovedujemo $x$ iz $y$, obe količini pa sta slučajni. Naklon je $\frac{s_{xy}}{s_y^2} = \frac{1{,}2}{9} = 0{,}133\,\mathrm{mm/N}$, zato je

   $$\hat x = 4 + \frac{1{,}2}{9}(15 - 12) = 4{,}4\,\mathrm{mm}.$$

5. Obračanje da $x = \frac{15 + 7{,}2}{4{,}8} = 4{,}625\,\mathrm{mm}$, kar je preveč. Razmerje odklonov od povprečja je $\frac{0{,}4}{0{,}625} = 0{,}64 = r^2$.
6. Odgovor: pričakovani premer je $4{,}4\,\mathrm{mm}$. Premer pojasni $64\,\%$ razpršenosti sile.

### Naloga 2: zvezna porazdelitev

Slučajni vektor $(X, Y)$ ima gostoto $f(x, y) = x + y$ za $0 \leq x \leq 1$ in $0 \leq y \leq 1$, drugod $0$. Izračunaj (a) kovarianco in $\rho$, (b) najboljšo linearno napoved $Y$ iz $X$, (c) delež variance, ki ga pojasni.

**Rešitev:**

1. (a) Pričakovana vrednost je

   $$E(X) = \int_0^1\!\!\int_0^1 x(x + y)\,dy\,dx = \frac13 + \frac14 = \frac{7}{12}.$$

   Zaradi simetrije gostote je tudi $E(Y) = \frac{7}{12}$.
2. Podobno je $E(X^2) = \frac14 + \frac16 = \frac{5}{12}$, zato je

   $$V(X) = V(Y) = \frac{5}{12} - \frac{49}{144} = \frac{11}{144}.$$

3. Mešani moment je

   $$E(XY) = \int_0^1\!\!\int_0^1 (x^2y + xy^2)\,dy\,dx = \frac16 + \frac16 = \frac13.$$

4. Kovarianca je $\frac13 - \frac{49}{144} = -\frac{1}{144}$. Ker je $\sigma_X\sigma_Y = \frac{11}{144}$, je $\rho = -\frac{1}{11}$.
5. (b) $\beta = -\frac{1}{144} : \frac{11}{144} = -\frac{1}{11}$ in

   $$\alpha = \frac{7}{12} + \frac{1}{11} \cdot \frac{7}{12} = \frac{7}{11}.$$

   Napoved je $\frac{7}{11} - \frac{x}{11}$.
6. (c) $\rho^2 = \frac{1}{121} = 0{,}008$.
7. Odgovor: $X$ in $Y$ sta odvisni (gostota ni produkt robnih gostot), a linearna napoved pojasni manj kot $1\,\%$ variance.

### Naloga 3: teorija

(a) Natančno navedi in dokaži izrek o vrednostih $\rho$. (b) Naj bo $X$ standardno normalna in $Y = X^2$. Utemelji, ali sta $X$ in $Y$ nekorelirani in ali sta neodvisni. (c) Dva šuma $X$ in $Y$ imata isto varianco. Dokaži, da sta $X + Y$ in $X - Y$ nekorelirani.

**Rešitev:**

1. (a) Pogoj: $X$ in $Y$ imata končni in pozitivni varianci. Trditev: $-1 \leq \rho \leq 1$, enakost natanko tedaj, ko je $Y$ z verjetnostjo $1$ linearna funkcija $X$ z neničelnim naklonom.
2. Dokaz: velja

   $$V\left(\frac{X}{\sigma_X} \pm \frac{Y}{\sigma_Y}\right) = 2 \pm 2\rho \geq 0.$$

   Če je ena od varianc nič, je ustrezna kombinacija konstantna, torej je zveza linearna. Obrat preverimo z vstavljanjem $Y = \alpha + \beta X$.
3. (b) Zaradi simetrije gostote je $E(X) = 0$ in $E(X^3) = 0$. Zato je

   $$\mathrm{Cov}(X, X^2) = E(X^3) - E(X)E(X^2) = 0,$$

   torej sta nekorelirani.
4. Nista neodvisni: $P(|X| < 1 \text{ in } Y > 1) = 0$, čeprav sta verjetnosti obeh dogodkov pozitivni.
5. (c) Kovarianco razčlenimo po linearnosti:

   $$\mathrm{Cov}(X + Y, X - Y) = V(X) - V(Y) = 0.$$

   Mešana člena $-\mathrm{Cov}(X, Y)$ in $+\mathrm{Cov}(Y, X)$ se uničita, ker je kovarianca simetrična.
6. Odgovor: v (b) sta spremenljivki nekorelirani, a odvisni; v (c) trditev velja ne glede na to, kako sta $X$ in $Y$ povezani.

## Drugače: Uporaba v stroki

- **Elektronika:** pri nekoreliranih napetostnih šumih se seštejejo variance. Dva enaka taka šuma dasta $\sqrt2$-krat večji efektivni šum, ne dvakratnega.
- **Obdelava signalov:** zakasnitev odmeva določijo tako, da prejeti signal premikajo glede na poslanega in poiščejo zamik z največjo korelacijo.
- **Agronomija:** pri poskusih z gnojili naklon v linearnem delu pove prirast pridelka na kilogram hranila. Pri večjih odmerkih je zveza ukrivljena, zato uporabijo kvadratni model ali model s platojem.
- **Žlahtnjenje:** naklon regresije potomcev na povprečje staršev je ocena dednostnega deleža (heritabilnosti) lastnosti.
- **Informatika:** linearna regresija je osnovni model strojnega učenja; determinacijski koeficient na novih podatkih pokaže, ali model res napoveduje.

## Drugače: Korak za korakom s številkami

Vzemi samo tri točke: $(1; 2)$, $(2; 3)$, $(3; 7)$. Računaj s svinčnikom, vrstico za vrstico.

1. Povprečji sta $2$ in $4$.
2. Odkloni $x$ so $-1, 0, 1$, odkloni $y$ so $-2, -1, 3$.
3. Produkti so $2, 0, 3$, vsota je $5$. Delimo z $n - 1 = 2$: $s_{xy} = 2{,}5$.
4. Kvadrati odklonov $x$ dajo $2$, torej je $s_x^2 = 1$. Kvadrati odklonov $y$ dajo $4 + 1 + 9 = 14$, torej je $s_y^2 = 7$.
5. Naklon je $\frac{2{,}5}{1} = 2{,}5$, začetna vrednost $4 - 2{,}5 \cdot 2 = -1$.
6. Napovedi so $1{,}5;\ 4;\ 6{,}5$, odkloni od njih $0{,}5;\ -1;\ 0{,}5$. Njihova vsota je $0$, kar je dobra kontrola.
7. Vsota kvadratov odklonov je $0{,}25 + 1 + 0{,}25 = 1{,}5$, zato je $r^2 = 1 - \frac{1{,}5}{14} = 0{,}893$.
8. Kontrola po drugi poti: $r = \frac{2{,}5}{\sqrt{1 \cdot 7}} = 0{,}945$ in $0{,}945^2 = 0{,}893$.

Zdaj vse vrednosti $y$ pomnoži z $10$ in ponovi. Naklon bo $25$, $r^2$ pa enak.

## Preveri se

? Spremenljivki $X$ in $Y$ imata pozitivni in končni varianci. Tri izjave povedo isto, ena pove več. Katera je vsiljivka?
- $\mathrm{Cov}(X, Y) = 0$
~ To je isto kot $\rho = 0$, saj je $\rho$ kovarianca, deljena s pozitivnim številom.
- $\rho = 0$
~ To je isto kot ničelna kovarianca.
- $V(X + Y) = V(X) + V(Y)$
~ Razlika med stranema je $2\,\mathrm{Cov}(X, Y)$, zato enakost velja natanko pri ničelni kovarianci.
+ $X$ in $Y$ sta neodvisni.
> Iz neodvisnosti sledijo vse druge tri izjave, iz njih pa neodvisnost ne sledi (primer $Y = X^2$ pri simetričnem $X$).

? Pri istih meritvah je naklon regresije $y$ na $x$ enak $0{,}8$, naklon regresije $x$ na $y$ pa $0{,}45$. Izračunaj koeficient korelacije $r$.
= 0,60 | 0,005
~ 0,36 | To je $r^2$; manjka še koren.
~ 0,625 | To je povprečje naklonov. Povezuje ju produkt.
~ -0,60 | Naklona sta pozitivna, zato je pozitiven tudi $r$.
> $r^2 = 0{,}8 \cdot 0{,}45 = 0{,}36$. Oba naklona sta pozitivna, zato je $r = +0{,}60$.

? Slika kaže višino in maso devetih rastlin. Naslednjič izmerijo le rastline med črtkanima črtama (visoke od $150$ do $170\,\mathrm{cm}$). Kaj se zgodi s koeficientom korelacije in zakaj?
:::risba graf
opis: Devet točk raste od višine 120 cm in mase 423 g do višine 200 cm in mase 672 g z majhnimi odkloni od premice. Navpični črtkani črti sta pri 148 in 172 cm; med njima so tri točke, ki skoraj ne kažejo več jasne rasti: 532, 515 in 558.
x: 110 .. 210 | 20 | višina [cm]
y: 350 .. 750 | 100 | masa [g]
črta: 148; 350 -> 148; 750 | siva črtkano
črta: 172; 350 -> 172; 750 | siva črtkano
točka: 120; 423 | | desno | modra
točka: 130; 421 | | desno | modra
točka: 140; 484 | | desno | modra
točka: 150; 532 | | desno | modra
točka: 160; 515 | | desno | modra
točka: 170; 558 | | desno | modra
točka: 180; 626 | | desno | modra
točka: 190; 629 | | desno | modra
točka: 200; 672 | | desno | modra
:::
- Ostane enak, ker je vrsta rastline ista.
~ Naklon v ozadju je res isti, $r$ pa je odvisen tudi od tega, kako široko so izbrane višine.
+ Zmanjša se, ker višina niha manj, odkloni od premice pa so enako veliki.
- Poveča se, ker so točke bližje skupaj.
~ Bližje so si po višini, od premice pa niso nič manj oddaljene. Zato je pojasnjeni delež manjši.
> Pri vseh devetih točkah je $r = 0{,}98$, pri treh med črtama samo $0{,}60$. Ozek razpon $x$ je pogost vzrok za nizek $r$.

? Študent ima $s_{xy} = 12$, $s_x = 2$ in $s_y = 10$. Zapiše: (1) $b = \frac{12}{4} = 3$; (2) $r = \frac{12}{2 \cdot 10} = 0{,}6$; (3) $r^2 = 0{,}36$; (4) torej $36\,\%$ točk leži na premici. Kateri korak je napačen?
- Korak 1
~ Naklon je $\frac{s_{xy}}{s_x^2}$ in $s_x^2 = 4$, zato je $3$ pravilno.
- Korak 2
~ Kovarianco delimo s produktom standardnih odklonov, $2 \cdot 10 = 20$. Prav.
- Korak 3
~ $0{,}6^2 = 0{,}36$ je pravilen determinacijski koeficient.
+ Korak 4
> Determinacija je delež pojasnjene *razpršenosti* $y$, ne delež točk. Na premici morda ne leži nobena točka.

? Razvrsti korake izračuna intervala zaupanja za naklon od prvega do zadnjega.
1. Izračunamo povprečji $\bar x$ in $\bar y$.
2. Izračunamo vsoti $S_{xx}$ in $S_{xy}$.
3. Izračunamo naklon $b$ in začetno vrednost $a$.
4. Iz odklonov od premice ocenimo $s$.
5. Izračunamo standardno napako naklona $\frac{s}{\sqrt{S_{xx}}}$.
6. Pomnožimo jo s kvantilom $t^*$ in zapišemo interval.
> Vsak korak potrebuje rezultat prejšnjih: brez povprečij ni odklonov, brez premice ni $s$, brez $s$ ni standardne napake.

:::simboli
X, Y | slučajni spremenljivki | |
E | pričakovana vrednost | |
V | varianca | V(X) = E(X^2) - E(X)^2 | | pogosto tudi $D$
\mathrm{Cov} | kovarianca | \mathrm{Cov}(X, Y) = E(XY) - E(X)E(Y) |
\sigma_X, \sigma_Y | standardna odklona spremenljivk | \sigma_X = \sqrt{V(X)} |
\rho | koeficient korelacije slučajnih spremenljivk | \rho = \frac{\mathrm{Cov}(X, Y)}{\sigma_X\sigma_Y} | –
X', Y' | spremenljivki, deljeni s standardnim odklonom | X' = \frac{X}{\sigma_X} | –
\alpha | začetna vrednost najboljše linearne napovedi | \alpha = E(Y) - \beta E(X) | | pri intervalih $1 - \alpha$ stopnja zaupanja
\beta | naklon najboljše linearne napovedi | \beta = \frac{\mathrm{Cov}(X, Y)}{V(X)} |
U, W | odklona od pričakovane vrednosti v dokazu | U = X - E(X) |
Z | napaka linearne napovedi | Z = Y - \alpha - \beta X |
C | krajša oznaka za kovarianco | C = \mathrm{Cov}(X, Y) |
x, x_i | izmerjena vrednost, iz katere napovedujemo | | | pri koruzi višina
y, y_i | izmerjena vrednost, ki jo napovedujemo | | | pri koruzi masa
\bar x, \bar y | povprečji meritev | |
n | število parov meritev | | –
i | zaporedna številka meritve | | –
s_{xy} | vzorčna kovarianca | s_{xy} = \frac{S_{xy}}{n - 1} |
s_x, s_y | vzorčna standardna odklona | s_x = \sqrt{\frac{S_{xx}}{n - 1}} |
S_{xx}, S_{yy} | vsoti kvadratov odklonov | S_{xx} = \sum(x_i - \bar x)^2 |
S_{xy} | vsota produktov odklonov | S_{xy} = \sum(x_i - \bar x)(y_i - \bar y) |
r | vzorčni koeficient korelacije | r = \frac{s_{xy}}{s_xs_y} | – | $r^2$ je determinacijski koeficient
\hat y, \hat y_i | napoved premice | \hat y = a + bx |
\hat x | napoved $x$ iz $y$ | |
a | začetna vrednost premice | a = \bar y - b\bar x | | v pravilih za kovarianco poljubno število
b | naklon premice | b = \frac{s_{xy}}{s_x^2} | | v pravilih za kovarianco poljubno število
c, d | poljubni konstanti | |
b_{yx} | naklon pri napovedi $y$ iz $x$ | |
b_{xy} | naklon pri napovedi $x$ iz $y$ | |
\beta_0, \beta_1 | prava začetna vrednost in pravi naklon | |
\varepsilon_i | slučajni odklon meritve | |
\sigma | standardni odklon slučajnih odklonov | |
s | ocena standardnega odklona okrog premice | s = \sqrt{\frac{\sum(y_i - \hat y_i)^2}{n - 2}} |
t | $t^*$ je kvantil Studentove porazdelitve | t^* = t_{n-2;\,1-\alpha/2} | –
x_0 | vrednost, pri kateri napovedujemo | |
\hat y_0 | napoved pri $x_0$ | \hat y_0 = a + bx_0 |
:::

<<RACUN
vrednost: 13200/4000 | 3.3
vrednost: 540-3.3*160 | 12
vrednost: 13200/sqrt(4000*44800) | 0.986
vrednost: 13200^2/(4000*44800) | 0.972
vrednost: 8^2+6^2+20^2+26^2+8^2 | 1240
vrednost: sqrt(1240/3) | 20.3
vrednost: 12+3.3*170 | 573
vrednost: 3.182*20.33*sqrt(1.2+100/4000) | 71.6
vrednost: 13200/44800 | 0.295
vrednost: 1/3.3 | 0.303
vrednost: 0.6-0.5*0.7 | 0.25
vrednost: 0.25/sqrt(0.25*0.61) | 0.64
vrednost: 0.25+0.61+2*0.25 | 1.36
vrednost: 250/12500 | 0.02
vrednost: 250^2/(12500*5.04) | 0.992
vrednost: 1314.545-10*10.05^2 | 304.52
vrednost: 156/80 | 1.95
vrednost: 156^2/(80*304.52) | 0.999
vrednost: 2.306*0.2/sqrt(80) | 0.052
vrednost: 2.306*0.2*sqrt(1.1+9/80) | 0.51
vrednost: 13.7/1.95 | 7.03
vrednost: 1.2/(0.5*3) | 0.8
vrednost: sqrt(0.36*234/25) | 1.836
vrednost: 1.836/sqrt(6.5) | 0.72
vrednost: 4+1.2/9*3 | 4.4
vrednost: (15+7.2)/4.8 | 4.625
vrednost: 1/3-(7/12)^2 | -1/144
vrednost: 5/12-(7/12)^2 | 11/144
vrednost: 7/12+7/12/11 | 7/11
integral: x*(x+1/2) | x | 0 | 1 | 7/12
vrednost: 1-1.5/14 | 0.893
vrednost: sqrt(0.8*0.45) | 0.6
vrednost: 260/sqrt(200*938) | 0.60
enako: V*(b-C/V)^2-C^2/V | b^2*V-2*b*C
>>
