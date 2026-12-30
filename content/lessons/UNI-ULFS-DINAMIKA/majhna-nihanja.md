---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V toplarni stojita druga ob drugi enaki črpalki, vsaka na svojih vzmetnih podstavkih. Povezuje ju kratek kos cevi. Obe sta izklopljeni. Vzdrževalec sunkovito odmakne črpalko A in jo spusti. Kaj bo počela črpalka B, ki se je ni nihče dotaknil?

Preden bereš naprej, napovej. Potem poskusi doma: na vodoravno napeto vrvico obesi dve enako dolgi nihali in zanihaj samo eno.

Zgodi se nekaj nenavadnega. Črpalka A niha vse manj in po dobri polovici sekunde skoraj obstane, čeprav trenja skoraj ni. Takrat z vso silo niha B. Nato se gibanje vrne k A. Merilnik na ohišju pokaže še eno presenečenje: dve frekvenci namesto ene, $7{,}96\,\mathrm{Hz}$ in $8{,}75\,\mathrm{Hz}$. Črpalki sta enaki, od kod torej dve? (Zgled je izmišljen, števila so izračunana iz podatkov v razlagi.)

Isto vprašanje si zastavi konstrukter stiskalnice, ki išče nevarne vrtljaje, in fizik, ki iz spektra bere nihanja molekule.

## Razlaga

### Trije načini, kako začeti

Vsaka črpalka ima maso $m = 400\,\mathrm{kg}$ in vzmeti s skupnim koeficientom $k = 1{,}00\,\mathrm{MN/m}$. Cev deluje kot vzmet s koeficientom $k_v = 0{,}105\,\mathrm{MN/m}$. Odmika $x_A$ in $x_B$ merimo od ravnovesnih leg, gibanje je vodoravno, dušenje zanemarimo.

:::risba skica
opis: Dve enaki masi A in B v vrsti med stenama. Vsaka je s steno na svoji strani povezana z vzmetjo k, med seboj pa ju povezuje vzmet k z indeksom v. Odmika črpalk sta pozitivna v desno.
območje: 0; 0 .. 330; 115
črta: 5; 15 -> 5; 85 | debelo
črta: 325; 15 -> 325; 85 | debelo
črta: 5; 45 -> 15; 45 -> 20; 55 -> 30; 35 -> 40; 55 -> 50; 35 -> 55; 45 -> 65; 45
pravokotnik: 65; 20 .. 125; 70 | modra
napis: 95; 45 | A | sredina
črta: 125; 45 -> 140; 45 -> 145; 55 -> 155; 35 -> 165; 55 -> 175; 35 -> 185; 55 -> 190; 45 -> 205; 45
pravokotnik: 205; 20 .. 265; 70 | oranžna
napis: 235; 45 | B | sredina
črta: 265; 45 -> 275; 45 -> 280; 55 -> 290; 35 -> 300; 55 -> 310; 35 -> 315; 45 -> 325; 45
napis: 35; 72 | k | sredina
napis: 165; 72 | k_v | sredina
napis: 295; 72 | k | sredina
puščica: 75; 84 -> 118; 84
napis: 95; 100 | x_A | sredina
puščica: 215; 84 -> 258; 84
napis: 235; 100 | x_B | sredina
:::

Newtonov zakon za vsako maso posebej:

$$m\ddot x_A = -kx_A - k_v(x_A - x_B)$$

$$m\ddot x_B = -kx_B - k_v(x_B - x_A)$$

Enačbi sta **sklopljeni**: v vsaki nastopata oba odmika. Preizkusimo tri začetke, vsakič spustimo brez hitrosti.

**Obe enako, $x_A = x_B$.** Razdalja med črpalkama se ne spremeni, cev se ne deformira. Kot bi je ne bilo: $m\ddot x_A = -kx_A$. Obe nihata sočasno s krožno frekvenco $\omega_1 = \sqrt{k/m} = 50\,\mathrm{s^{-1}}$.

**Obe nasprotno, $x_B = -x_A$.** Cev se deformira za dvojni odmik, zato je $m\ddot x_A = -(k + 2k_v)x_A$. Obe nihata s $\omega_2 = \sqrt{(k + 2k_v)/m} = 55\,\mathrm{s^{-1}}$, ves čas v nasprotnih smereh.

**Samo A, $x_A = x_0$, $x_B = 0$.** To je natanko polovica prvega začetka in polovica drugega. Enačbi sta linearni, zato se rešitvi seštejeta:

$$x_A = \frac{x_0}{2}\left(\cos\omega_1t + \cos\omega_2t\right)$$

$$x_B = \frac{x_0}{2}\left(\cos\omega_1t - \cos\omega_2t\right)$$

Prva dva začetka imata skupno lastnost: *razmerje odmikov ostane ves čas enako in vse niha z eno frekvenco*. Tretji je nima. V njem nihata oba vzorca hkrati, počasi prihajata iz koraka in gibanje se seli.

:::risba graf
opis: Odmika črpalk A (zgoraj) in B (spodaj) v 1,4 sekunde po tem, ko odmaknemo samo A. Pri razmerju {p} med koeficientoma cevi in podstavka se nihanje črpalke A zmanjša skoraj do nič, takrat je nihanje B največje, nato se vrne. V aplikaciji se razmerje koeficientov spreminja z drsnikom.
x: 0 .. 1,4 | 0,2 | t [s]
y: -2,8 .. 2,8 | 1,4 | odmik
višina: 270
oznake: ne
oznakay: 1,4 | A
oznakay: -1,4 | B
oznakax: 0,0 | 0
oznakax: 0,2 | 0,2
oznakax: 0,4 | 0,4
oznakax: 0,6 | 0,6
oznakax: 0,8 | 0,8
oznakax: 1,0 | 1,0
oznakax: 1,2 | 1,2
oznakax: 1,4 | 1,4
drsnik: p | 0 .. 0,3 | 0,015 | 0,105 | razmerje togosti cevi in podstavka
f: 1,4 + 0,6*(cos(50*x) + cos(50*sqrt(1 + 2*p)*x)) | modra
f: -1,4 + 0,6*(cos(50*x) - cos(50*sqrt(1 + 2*p)*x)) | oranžna
podnapis: Selitev nihanja, razmerje togosti {p}
:::

Po formuli za vsoto kosinusov je $x_A = x_0\cos\frac{(\omega_2 - \omega_1)t}{2}\cos\frac{(\omega_1 + \omega_2)t}{2}$. Prvi, počasni faktor je prvič nič ob času

$$t_p = \frac{\pi}{\omega_2 - \omega_1} = \frac{\pi}{5\,\mathrm{s^{-1}}} \approx 0{,}63\,\mathrm{s}.$$

Pojav se imenuje **utripanje**. V aplikaciji drsnik premakni proti $0$: šibkejša ko je vez, počasnejša je selitev, a pri enakih črpalkah je še vedno popolna. Šele pri $0$, brez vezi, je ni več.

:::premisli
Dve enaki črpalki na vzmetnih podstavkih povezuje prožna cev in nihanje se v celoti seli med njima. Črpalko B nato postavimo na mehkejše podstavke. Ali bo črpalka A po sunku še vedno skoraj obstala?
---
Ne. Popolna selitev zahteva, da se črpalki ujemata v lastni frekvenci, ki bi jo imela vsaka ob mirujoči drugi. Gibanje A je vsota dveh nihanj z različnima frekvencama. Pri mehkejših podstavkih B ti nihanji nista več enako močni, zato se nikoli ne izničita. Primer: podstavki A imajo koeficient $1{,}00\,\mathrm{MN/m}$, cev $0{,}105\,\mathrm{MN/m}$. Če koeficient podstavkov B zmanjšamo z $1{,}00$ na $0{,}80\,\mathrm{MN/m}$, amplituda A pade le na približno $69\,\%$ začetne.
:::

### Od poljubnega sistema do vzmeti

Kaj imajo črpalka, nihalo in molekula skupnega? Pri majhnih odmikih se vsi obnašajo kot masa na vzmeti. Vzemimo najprej eno samo koordinato $q$ (dolžino ali kot).

**Definicija.** Konservativen sistem ima **ravnovesno lego** $q_0$, kjer je $V'(q_0) = 0$. Lega je **stabilna**, če majhna motnja povzroči le majhne odmike; za to zadošča, da ima potencialna energija $V$ tam strogi minimum.

Naj bo odmik $u = q - q_0$. Razvijemo $V$ v Taylorjevo vrsto. Konstanta ne vpliva na gibanje, linearni člen je v ravnovesju nič, zato je prvi pomemben člen praviloma kvadratni:

$$V \approx V(q_0) + \tfrac{1}{2}V''(q_0)\,u^2.$$

Kinetična energija ima obliko $T = \frac{1}{2}m_e\dot u^2$, kjer efektivno maso $m_e$ vzamemo v ravnovesni legi. Če je $V''(q_0) > 0$, je to harmonični oscilator s frekvenco

$$\omega = \sqrt{\frac{V''(q_0)}{m_e}}.$$

Pri nihalu z maso $m$ in dolžino $l$ je $V = mgl(1 - \cos\theta)$, torej $V''(0) = mgl$. Ker je $m_e = ml^2$, dobimo znani $\omega = \sqrt{g/l}$.

Kako majhna so »majhna« nihanja? Prvi zanemarjeni člen podaljša nihajni čas nihala za delež približno $\theta_0^2/16$. Pri amplitudi $20^\circ = 0{,}349\,\mathrm{rad}$ je to manj kot $0{,}8\,\%$.

### Več koordinat: matriki namesto števil

Lego sistema z $n$ **prostostnimi stopnjami** opiše $n$ neodvisnih koordinat. Odmike od ravnovesja zložimo v stolpec $\mathbf q$. Pri majhnih odmikih sta obe energiji kvadratni:

$$T = \tfrac{1}{2}\dot{\mathbf q}^{\mathsf T}\mathbf M\dot{\mathbf q}, \qquad V = \tfrac{1}{2}\mathbf q^{\mathsf T}\mathbf K\mathbf q.$$

**Masna matrika** $\mathbf M$ in **togostna matrika** $\mathbf K$ sta simetrični. $\mathbf M$ je pozitivno definitna: $\mathbf a^{\mathsf T}\mathbf M\mathbf a > 0$ za vsak realen $\mathbf a \neq \mathbf 0$, saj ima vsako gibanje pozitivno kinetično energijo. Gibalne enačbe so

$$\mathbf M\ddot{\mathbf q} + \mathbf K\mathbf q = \mathbf 0.$$

Pri vzmetnih sistemih jih dobimo kar iz Newtonovih zakonov, splošna izpeljava je v razdelku »Bolj natančno«. Za črpalki je

$$\mathbf M = \begin{pmatrix} m & 0 \\ 0 & m \end{pmatrix}$$

$$\mathbf K = \begin{pmatrix} k + k_v & -k_v \\ -k_v & k + k_v \end{pmatrix}$$

Stolpec matrike $\mathbf K$ beremo tako: prvo koordinato premaknemo za enoto, druge zadržimo in zapišemo sile, ki so za to potrebne. Če se mase gibljejo vzdolž iste premice in so koordinate njihovi odmiki, po diagonali seštejemo togosti vseh vzmeti, ki se te mase dotikajo, zunaj diagonale je negativna togost povezovalne vzmeti.

### Lastni načini

**Definicija.** **Lastni način** (lastno nihanje) je gibanje $\mathbf q(t) = \mathbf a\cos(\omega t + \varphi)$ z $\mathbf a \neq \mathbf 0$: vse koordinate nihajo z isto **lastno krožno frekvenco** $\omega$ in v stalnem razmerju, ki ga določa **oblika** $\mathbf a$.

Nastavek dvakrat odvajamo, $\ddot{\mathbf q} = -\omega^2\mathbf q$, in vstavimo v gibalno enačbo:

$$(\mathbf K - \omega^2\mathbf M)\,\mathbf a = \mathbf 0.$$

Neničelna rešitev obstaja natanko tedaj, ko je matrika v oklepaju singularna. To da **frekvenčno enačbo**

$$\det(\mathbf K - \omega^2\mathbf M) = 0,$$

polinom stopnje $n$ za $\lambda = \omega^2$. Za vsako rešitev iz homogenega sistema določimo obliko. Ta je določena le do faktorja; velikost izberejo začetni pogoji.

**Izrek.** Naj bo $\mathbf M$ simetrična in pozitivno definitna, $\mathbf K$ simetrična, obe realni. Potem:

1. vse lastne vrednosti $\lambda$ so realne; če je $\mathbf a^{\mathsf T}\mathbf K\mathbf a \ge 0$ za vsak realen $\mathbf a$, so tudi nenegativne;
2. obliki z različnima lastnima vrednostma sta **ortogonalni glede na maso**, $\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_s = 0$;
3. obstaja $n$ linearno neodvisnih oblik, ki jih lahko izberemo paroma ortogonalne glede na maso.

**Dokaz.** (1) Naj bo $\mathbf K\mathbf a = \lambda\mathbf M\mathbf a$, kjer sta $\lambda$ in $\mathbf a$ morda kompleksna. Pomnožimo z leve z $\mathbf a^*$ (konjugirano in transponirano) in dobimo

$$\lambda = \frac{\mathbf a^*\mathbf K\mathbf a}{\mathbf a^*\mathbf M\mathbf a}.$$

Pri realnih simetričnih matrikah sta števec in imenovalec realna, imenovalec je pozitiven. Zato je $\lambda$ realna in smemo izbrati realen $\mathbf a$. Če števec ni nikoli negativen, je $\lambda \ge 0$.

(2) Enačbo $\mathbf K\mathbf a_r = \lambda_r\mathbf M\mathbf a_r$ pomnožimo z $\mathbf a_s^{\mathsf T}$, enačbo za $\mathbf a_s$ pa z $\mathbf a_r^{\mathsf T}$. Zaradi simetrije sta levi strani enaki, prav tako $\mathbf a_s^{\mathsf T}\mathbf M\mathbf a_r = \mathbf a_r^{\mathsf T}\mathbf M\mathbf a_s$. Odštejemo in ostane $(\lambda_r - \lambda_s)\,\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_s = 0$. Ker je $\lambda_r \neq \lambda_s$, je drugi faktor nič.

(3) $\mathbf M$ razcepimo po Choleskem, $\mathbf M = \mathbf L\mathbf L^{\mathsf T}$. S spremenljivko $\mathbf b = \mathbf L^{\mathsf T}\mathbf a$ dobimo običajen problem $\mathbf L^{-1}\mathbf K\mathbf L^{-\mathsf T}\mathbf b = \lambda\mathbf b$ s simetrično matriko, ta pa ima ortogonalno bazo lastnih vektorjev. ∎

Ortogonalnost omogoči, da poljubno gibanje razstavimo. Zapišemo $\mathbf q(t) = \sum_r \eta_r(t)\,\mathbf a_r$ in gibalno enačbo pomnožimo z $\mathbf a_s^{\mathsf T}$. Preživi samo člen $r = s$:

$$\ddot\eta_s + \omega_s^2\eta_s = 0.$$

**Normalne koordinate** $\eta_s$ torej nihajo neodvisno druga od druge in si energije ne izmenjujejo. Začetni vrednosti dobimo s projekcijo:

$$\eta_s(0) = \frac{\mathbf a_s^{\mathsf T}\mathbf M\,\mathbf q(0)}{\mathbf a_s^{\mathsf T}\mathbf M\,\mathbf a_s},$$

za $\dot\eta_s(0)$ v števec vstavimo $\dot{\mathbf q}(0)$. Pri črpalkah si energijo izmenjujeta *masi*, *načina* pa nikoli. To je odgovor na uganko iz uvoda.

V skici je isto gibanje zapisano dvakrat: po črpalkah in po načinih. Najprej napovej: odmakneš A za $10\,\mathrm{mm}$, B v isto smer za $5\,\mathrm{mm}$. Ali bo A med nihanjem spet skoraj obstala in kateri način dobi več energije? Nato črpalki povleci v to lego, ju spusti in opazuj oba energijska trakova. Na koncu spremeni še togost cevi: kaj se zgodi s časom selitve?

:::skica dve-crpalki/cev
opis: Interaktivna skica. Učenec izbere začetna odmika črpalk A in B in togost cevi; isto gibanje vidi po črpalkah in po načinih, vsakič z energijskim trakom. Na začetku je A odmaknjena za 10 mm, B miruje: prvi način ima ves čas 25,0 J, drugi 30,3 J, med črpalkama pa se energija seli in po 0,63 s je A skoraj brez nje. Pri odmikih 10 in 5 mm dobi prvi način 56,3 J, drugi 7,6 J, amplituda A pade le na 5 mm.
:::

Če je $\omega_s = 0$, enačba da $\eta_s = \eta_s(0) + \dot\eta_s(0)\,t$: gibanje poteka brez povračilne sile, ker se vzmeti pri njem ne deformirajo. Tak je na primer prosti zasuk cele gredi v ležajih.

:::premisli
Masi $m_A = 2\,\mathrm{kg}$ in $m_B = 1\,\mathrm{kg}$ sta povezani z vzmetmi. Merilna skupina poroča o njunih lastnih načinih: pri nižji lastni frekvenci sta odmika v razmerju $1 : 1$, pri višji v razmerju $1 : (-1)$. Zakaj v poročilu nekaj ni v redu, če dušenja skoraj ni?
---
Obliki z različnima frekvencama morata biti ortogonalni glede na maso. Tu pa je $2 \cdot 1 \cdot 1 + 1 \cdot 1 \cdot (-1) = 1$, kar ni nič. Pri prvi obliki $1 : 1$ mora biti druga $1 : (-2)$: lažja masa niha z dvakrat večjo amplitudo. Tako preverjanje je v praksi običajen preizkus meritve.
:::

### Postopek

(1) Izberi koordinate, merjene od ravnovesne lege. (2) Zapiši $\mathbf M$ in $\mathbf K$; preveri simetrijo. (3) Reši $\det(\mathbf K - \omega^2\mathbf M) = 0$. (4) Za vsako $\omega_r^2$ poišči obliko. (5) Preveri ortogonalnost glede na maso. (6) Iz začetnih pogojev določi normalne koordinate.

## Rešeni primeri

### Primer 1 (lažji): sklopljeni nihali

V predavalnici visita enaki nihali: lahki palici dolžine $l = 0{,}80\,\mathrm{m}$ s kroglicama mase $m = 0{,}50\,\mathrm{kg}$. Na razdalji $h = 0{,}40\,\mathrm{m}$ pod obesiščema ju povezuje lahka vodoravna vzmet s $k = 2{,}0\,\mathrm{N/m}$, ki je v ravnovesju neraztegnjena. Določi lastni krožni frekvenci in čas, v katerem se nihanje z enega nihala prvič preseli na drugega. Vzemi $g = 9{,}81\,\mathrm{m/s^2}$.

**Podatki:** $l = 0{,}80\,\mathrm{m}$, $m = 0{,}50\,\mathrm{kg}$, $h = 0{,}40\,\mathrm{m}$, $k = 2{,}0\,\mathrm{N/m}$, $g = 9{,}81\,\mathrm{m/s^2}$
**Iščemo:** $\omega_1$, $\omega_2$, čas selitve $t_p$

:::formula
$ml^2\ddot\theta_1 = -mgl\,\theta_1 - kh^2(\theta_1 - \theta_2)$ in simetrično za $\theta_2$; $\quad t_p = \dfrac{\pi}{\omega_2 - \omega_1}$
:::

**Rešitev:**

1. Vzmet se pri majhnih kotih raztegne za $h(\theta_1 - \theta_2)$, njena sila ima ročico $h$. Od tod faktor $h^2$ v enačbi navorov.
2. Nihali sta enaki, zato sta obliki $(1; 1)$ in $(1; -1)$, kot pri črpalkah.
3. Sočasno nihanje vzmeti ne raztegne: $\omega_1^2 = g/l = 9{,}81/0{,}80 = 12{,}2625$, torej $\omega_1 \approx 3{,}502\,\mathrm{s^{-1}}$.
4. Pri nasprotnem nihanju je $\theta_2 = -\theta_1$, vzmet se raztegne za dvojni $h\theta_1$, zato je $\omega_2^2 = \dfrac{g}{l} + \dfrac{2kh^2}{ml^2}$. Dodatek je $\dfrac{2 \cdot 2{,}0 \cdot 0{,}16}{0{,}50 \cdot 0{,}64} = 2{,}0$, zato je $\omega_2 = \sqrt{14{,}2625} \approx 3{,}777\,\mathrm{s^{-1}}$.
5. Razlika je $0{,}2748\,\mathrm{s^{-1}}$ in $t_p = \pi/0{,}2748 \approx 11{,}4\,\mathrm{s}$.
6. Odgovor: lastni frekvenci sta $3{,}50\,\mathrm{s^{-1}}$ in $3{,}78\,\mathrm{s^{-1}}$. Nihanje se preseli v približno $11{,}4\,\mathrm{s}$, to je v približno šestih nihajih in pol.

### Primer 2: dušilnik nihanja na ventilatorju

Odsesovalni ventilator v lakirnici ima z ohišjem maso $m_1 = 240\,\mathrm{kg}$ in stoji na vzmeteh s $k_1 = 2{,}40\,\mathrm{MN/m}$. Vrti se s krožno frekvenco $\Omega = 100\,\mathrm{s^{-1}}$ ($955$ vrtljajev na minuto) in močno trese, ker deluje natanko v resonanci. Nanj na vzmeti s $k_2 = 0{,}20\,\mathrm{MN/m}$ pritrdijo dodatno maso $m_2 = 20\,\mathrm{kg}$. (a) Določi lastni frekvenci in obliki novega sistema. (b) Neuravnotežen rotor deluje na ventilator s silo $F_0\cos\Omega t$, $F_0 = 500\,\mathrm{N}$. S kolikšnima amplitudama ustaljeno nihata masi? Upoštevamo samo navpično gibanje in zanemarimo dušenje.

**Podatki:** $m_1 = 240\,\mathrm{kg}$, $m_2 = 20\,\mathrm{kg}$, $k_1 = 2{,}40\,\mathrm{MN/m}$, $k_2 = 0{,}20\,\mathrm{MN/m}$, $\Omega = 100\,\mathrm{s^{-1}}$, $F_0 = 500\,\mathrm{N}$
**Iščemo:** $\omega_1$, $\omega_2$, obliki, amplitudi $a_1$ in $a_2$

:::formula
$\det(\mathbf K - \omega^2\mathbf M) = 0$; pri vsiljenem nihanju $(\mathbf K - \Omega^2\mathbf M)\,\mathbf a = \mathbf F$
:::

**Rešitev:**

1. Ventilatorja se dotikata obe vzmeti, dodatne mase le ena. Zato je $K_{11} = k_1 + k_2 = 2{,}60\,\mathrm{MN/m}$, $K_{12} = -0{,}20\,\mathrm{MN/m}$ in $K_{22} = 0{,}20\,\mathrm{MN/m}$.
2. Zaradi lepših števil uvedemo $z = \omega^2/\Omega^2$. V enotah $\mathrm{MN/m}$ je $m_1\Omega^2 = 2{,}40$ in $m_2\Omega^2 = 0{,}20$.
3. (a) Frekvenčna enačba: $(2{,}6 - 2{,}4z)(0{,}2 - 0{,}2z) - 0{,}2^2 = 0$. Uredimo jo v $z^2 - \frac{25}{12}z + 1 = 0$ z rešitvama $z_1 = \frac{3}{4}$ in $z_2 = \frac{4}{3}$.
4. Lastni frekvenci: $\omega_1 = 100\sqrt{0{,}75} \approx 86{,}6\,\mathrm{s^{-1}}$ in $\omega_2 = 100\sqrt{4/3} \approx 115{,}5\,\mathrm{s^{-1}}$.
5. Obliki iz druge vrstice, $(0{,}2 - 0{,}2z)a_2 = 0{,}2a_1$: pri $z_1$ je $a_2 = 4a_1$, pri $z_2$ je $a_2 = -3a_1$. Preizkus: $240 \cdot 1 \cdot 1 + 20 \cdot 4 \cdot (-3) = 0$.
6. (b) Ustaljeno nihanje ima frekvenco sile, zato vstavimo $\mathbf q = \mathbf a\cos\Omega t$ in dobimo $(\mathbf K - \Omega^2\mathbf M)\,\mathbf a = \mathbf F$. Pri $z = 1$ je druga vrstica $-0{,}2a_1 + 0 \cdot a_2 = 0$, zato je $a_1 = 0$. Prva vrstica da $-k_2a_2 = F_0$, torej $a_2 = -500/200\,000 = -0{,}0025$ (v metrih).
7. Odgovor: ventilator v tem modelu obstane, dodatna masa pa niha z amplitudo $2{,}5\,\mathrm{mm}$ in prek vzmeti ves čas uravnoveša silo rotorja. Cena sta dve novi resonanci, pri približno $827$ in $1103$ vrtljajih na minuto. Rešitev je zato dobra pri stalnih vrtljajih.

### Primer 3 (izpitna raven): kompresor na dveh vzmeteh

Batni kompresor z maso $m = 1000\,\mathrm{kg}$ obravnavamo kot togo telo. Vztrajnostni moment okoli vodoravne osi skozi težišče, pravokotne na sliko, je $J = 640\,\mathrm{kg\,m^2}$. Stoji na navpičnih vzmeteh, $1{,}00\,\mathrm{m}$ levo in $1{,}00\,\mathrm{m}$ desno od težišča, s $k_L = 224\,\mathrm{kN/m}$ in $k_D = 416\,\mathrm{kN/m}$. (a) Zapiši $\mathbf M$ in $\mathbf K$ za navpični odmik težišča $y$ in majhen zasuk $\varphi$. (b) Določi lastni frekvenci in točko, ki pri posameznem načinu miruje. (c) Kompresor naj bi se vrtel s $320$ vrtljaji na minuto. Presodi.

**Podatki:** $m = 1000\,\mathrm{kg}$, $J = 640\,\mathrm{kg\,m^2}$, vzmeti pri $x = -1{,}00\,\mathrm{m}$ in $x = 1{,}00\,\mathrm{m}$, $k_L = 224\,\mathrm{kN/m}$, $k_D = 416\,\mathrm{kN/m}$, $n = 320\,\mathrm{min^{-1}}$
**Iščemo:** $\mathbf M$, $\mathbf K$, $\omega_1$, $\omega_2$, vozlišči (mirujoči točki) $x_1$ in $x_2$

:::formula
odmik točke pri $x$: $y + x\varphi$; $\quad V = \frac{1}{2}k_L(y - \varphi)^2 + \frac{1}{2}k_D(y + \varphi)^2$ ($x$ v metrih)
:::

**Rešitev:**

1. (a) Kinetična energija je $\frac{1}{2}m\dot y^2 + \frac{1}{2}J\dot\varphi^2$, zato je $\mathbf M$ diagonalna z elementoma $m$ in $J$.
2. Kvadrata v $V$ razpišemo in preberemo, v enotah $\mathrm{kN}$ in $\mathrm{m}$: $K_{11} = 224 + 416 = 640$, $K_{12} = 416 - 224 = 192$, $K_{22} = 224 + 416 = 640$. Navpično gibanje in zibanje sta sklopljena, ker vzmeti nista enako togi.
3. (b) Z maso v tonah in $\lambda = \omega^2$ je frekvenčna enačba $(640 - \lambda)(640 - 0{,}64\lambda) - 192^2 = 0$. Uredimo in delimo z $0{,}64$: $\lambda^2 - 1640\lambda + 582\,400 = 0$.
4. Diskriminanta je $1640^2 - 4 \cdot 582\,400 = 360\,000$, zato je $\lambda = (1640 \pm 600)/2$, torej $520$ in $1120$ (v $\mathrm{s^{-2}}$).
5. Frekvenci: $\omega_1 = \sqrt{520} \approx 22{,}8\,\mathrm{s^{-1}}$ in $\omega_2 = \sqrt{1120} \approx 33{,}5\,\mathrm{s^{-1}}$.
6. Obliki iz prve vrstice, $(640 - \lambda)y + 192\varphi = 0$: pri $\lambda_1$ je $y = -1{,}6\varphi$, pri $\lambda_2$ je $y = 0{,}4\varphi$ ($y$ v metrih).
7. Miruje točka z $y + x\varphi = 0$. Vozlišči sta $x_1 = 1{,}6\,\mathrm{m}$ (desno od desne vzmeti) in $x_2 = -0{,}4\,\mathrm{m}$. Preizkus ortogonalnosti: $1000 \cdot (-1{,}6) \cdot 0{,}4 + 640 = 0$.
8. (c) Drugi lastni frekvenci ustreza $\dfrac{60 \cdot 33{,}466}{2\pi} \approx 319{,}6$ vrtljaja na minuto, kar je skoraj natanko obratovalna hitrost.
9. Odgovor: lastni frekvenci sta $22{,}8\,\mathrm{s^{-1}}$ in $33{,}5\,\mathrm{s^{-1}}$. Pri $320\,\mathrm{min^{-1}}$ bi stroj vzbujal drugi način v resonanci, zato je treba spremeniti vrtljaje ali vzmeti. Priključek, ki ga moti predvsem navpično gibanje, je pri tem načinu najbolje postaviti v vozlišče, $0{,}4\,\mathrm{m}$ levo od težišča.

:::risba skica
opis: Obliki obeh lastnih načinov kompresorja. Vodoravna črtkana črta je ravnovesna lega od leve vzmeti pri −1 m do desne pri 1 m. Prvi način, označen z 1, je položna premica z vozliščem pri 1,6 m, desno od desne vzmeti. Drugi način, označen z 2, je strma premica z vozliščem pri −0,4 m.
območje: -1,8; -1,3 .. 2,4; 1,5
enota: 72
črta: -1,6; 0 -> 2,1; 0 | siva črtkano
črta: -1; 0,975 -> 1; 0,225 | modra debelo
črta: 1; 0,225 -> 1,6; 0 | modra črtkano
črta: -1; -0,36 -> 1; 0,84 | oranžna debelo
točka: 1,6; 0 | 1,6 m | pod
točka: -0,4; 0 | −0,4 m | nad levo
točka: 0; 0 | T | pod
napis: -1; 1,16 | način 1 | sredina
napis: 1,1; 1 | način 2 | sredina
napis: -1; -0,95 | leva vzmet | sredina
napis: 1; -0,95 | desna vzmet | sredina
črta: -1; -0,75 -> -1; -0,42 | siva
črta: 1; -0,75 -> 1; -0,08 | siva
podnapis: Vozlišče je točka, ki pri načinu miruje
:::

### Primer 4 – zdaj ti: turbina in generator na skupni gredi

Rotorja turbine in generatorja sta na dolgi gredi, ki se v ležajih prosto vrti. Vztrajnostna momenta sta $J_1 = 600\,\mathrm{kg\,m^2}$ in $J_2 = 300\,\mathrm{kg\,m^2}$, torzijska togost gredi med njima je $k_t = 2{,}0\,\mathrm{MN\,m/rad}$. Določi obe lastni frekvenci in obliko torzijskega nihanja.

**Podatki:** $J_1 = 600\,\mathrm{kg\,m^2}$, $J_2 = 300\,\mathrm{kg\,m^2}$, $k_t = 2{,}0 \cdot 10^6\,\mathrm{N\,m/rad}$
**Iščemo:** $\omega_1$, $\omega_2$, razmerje kotov $\theta_1 : \theta_2$, lego vozlišča

:::formula
$J_1\ddot\theta_1 = -k_t(\theta_1 - \theta_2)$, $\quad J_2\ddot\theta_2 = -k_t(\theta_2 - \theta_1)$
:::

**Rešitev:**

1. Vsi elementi matrike $\mathbf K$ imajo velikost $k_t$, zunaj diagonale so negativni. Determinanta $\mathbf K$ je nič, zato pričakujemo $\omega_1 = 0$: gred se zasuče kot celota, $(1; 1)$.
2. Frekvenčna enačba $(k_t - J_1\lambda)(k_t - J_2\lambda) - k_t^2 = 0$ se poenostavi v $\lambda\left[J_1J_2\lambda - k_t(J_1 + J_2)\right] = 0$.
3. Naprej sam: izračunaj neničelno frekvenco, iz ortogonalnosti določi obliko in povej, kje na gredi je točka, ki pri torzijskem nihanju miruje glede na enakomerno vrtenje.

:::premisli
Rotorja z vztrajnostnima momentoma $J_1 = 600\,\mathrm{kg\,m^2}$ in $J_2 = 300\,\mathrm{kg\,m^2}$ povezuje enakomerna gred s torzijsko togostjo $k_t = 2{,}0\,\mathrm{MN\,m/rad}$, ki se v ležajih prosto vrti. Kolikšna je frekvenca torzijskega nihanja in kje na gredi je vozlišče, točka, ki pri tem nihanju miruje?
---
$\omega_2^2 = k_t\left(\frac{1}{J_1} + \frac{1}{J_2}\right) = \frac{2{,}0 \cdot 10^6}{200} = 10^4\,\mathrm{s^{-2}}$, torej $\omega_2 = 100\,\mathrm{s^{-1}}$ oziroma $15{,}9\,\mathrm{Hz}$. Ortogonalnost z obliko $(1; 1)$ zahteva $600\theta_1 + 300\theta_2 = 0$, zato je $\theta_1 : \theta_2 = 1 : (-2)$. Zasuk se vzdolž enakomerne gredi spreminja linearno, zato je vozlišče na tretjini gredi od turbine: bliže rotorju z večjim vztrajnostnim momentom.
:::

## Pogoste napake

- **»Vsaka masa ima svojo lastno frekvenco.«** Pri dveh enakih črpalkah se zdi, da frekvenca pripada črpalki. Lastna frekvenca pripada *načinu*, torej celotnemu sistemu. V gibanju ene mase se praviloma pojavijo vse frekvence.
- **Ortogonalnost brez mase.** Kdor preverja $\mathbf a_1^{\mathsf T}\mathbf a_2 = 0$, bo pravilno rešitev zavrgel: v Primeru 2 je $1 \cdot 1 + 4 \cdot (-3) = -11$. Med obliki sodi $\mathbf M$. Brez nje pogoj v splošnem velja le, če je $\mathbf M$ večkratnik enotske matrike.
- **Napačen predznak sklopitve.** Pri obeh masah nekateri zapišejo silo $-k_v(x_A - x_B)$. Tedaj matrika $\mathbf K$ ni simetrična in tretji Newtonov zakon ne velja. Silo na B določi razlika $x_B - x_A$.
- **»Začetni odmik ene mase je lastni način.«** Oblika $(1; 0)$ ustreza enačbi $(\mathbf K - \omega^2\mathbf M)\mathbf a = \mathbf 0$ pri diagonalni matriki $\mathbf M$ samo, če je $K_{21} = 0$, torej če masi nista sklopljeni.
- **Linearizacija zunaj ravnovesja.** Če koordinate meriš od neraztegnjene vzmeti namesto od ravnovesne lege, v enačbah ostanejo konstantni členi (teža) in nastavek s kosinusom jim ne zadosti.

## Povzetek

- **Majhna nihanja** opisujemo z odmiki od stabilne ravnovesne lege; energiji sta tedaj kvadratni:

$$\mathbf M\ddot{\mathbf q} + \mathbf K\mathbf q = \mathbf 0$$

- **Lastni način** je nihanje vseh koordinat z isto frekvenco in v stalnem razmerju.
- **Lastne frekvence** so rešitve frekvenčne enačbe:

$$\det(\mathbf K - \omega^2\mathbf M) = 0$$

- **Ortogonalnost:** obliki z različnima frekvencama zadoščata $\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_s = 0$.
- **Superpozicija:** splošno gibanje je vsota lastnih načinov; normalne koordinate nihajo neodvisno.
- **Utripanje** enakih sklopljenih nihal: energija se prvič preseli po času

$$t_p = \frac{\pi}{\omega_2 - \omega_1}$$

- **Frekvenca nič** pomeni gibanje brez povračilne sile, na primer prosti zasuk cele gredi.

## Za izpit

Znati moraš povedati:

- kdaj je ravnovesna lega stabilna in kako iz $V''$ dobiš frekvenco majhnih nihanj;
- definicijo lastnega načina in izpeljavo frekvenčne enačbe;
- izrek o lastnih vrednostih in ortogonalnosti s pogoji za $\mathbf M$ in $\mathbf K$ ter dokaz prvih dveh točk;
- kako iz začetnih pogojev določiš normalne koordinate;
- izpeljavo načinov in časa selitve za enaki sklopljeni nihali;
- pomen načina s frekvenco nič.

### Naloga 1

Žerjav miruje. Na vrvi dolžine $l_1 = 5{,}0\,\mathrm{m}$ visi kavelj s škripcem, $m_1 = 200\,\mathrm{kg}$, pod njim na jeklenici dolžine $l_2 = 3{,}0\,\mathrm{m}$ breme, $m_2 = 600\,\mathrm{kg}$. Kavelj in breme sta točkasti telesi, vrvi lahki, $g = 9{,}81\,\mathrm{m/s^2}$. (a) Za majhna vodoravna odmika $x_1$ (kavelj) in $x_2$ (breme) izpelji gibalni enačbi. (b) Določi lastna nihajna časa in obliki. (c) Žerjavist nihanje bremena oceni z enim nihalom dolžine $8{,}0\,\mathrm{m}$. Kolikšna je napaka in kaj pri tem spregleda?

**Rešitev:**

1. (a) Pri majhnih kotih sta sili vrvi v prvem redu enaki statičnima: zgornja nosi $S_1 = (m_1 + m_2)g$, spodnja $S_2 = m_2g$. Naklona sta $x_1/l_1$ in $(x_2 - x_1)/l_2$.
2. Vodoravni sili dasta $m_1\ddot x_1 = -(m_1 + m_2)g\dfrac{x_1}{l_1} + m_2g\dfrac{x_2 - x_1}{l_2}$ in $m_2\ddot x_2 = -m_2g\dfrac{x_2 - x_1}{l_2}$.
3. (b) Vstavimo nastavek in označimo $u = \omega^2l_2/g$. Ker je $(m_1 + m_2)/m_1 = 4$, $m_2/m_1 = 3$ in $l_2/l_1 = 0{,}6$, dobimo sistem $(4 \cdot 0{,}6 + 3 - u)x_1 - 3x_2 = 0$ in $-x_1 + (1 - u)x_2 = 0$.
4. Frekvenčna enačba je $(5{,}4 - u)(1 - u) - 3 = 0$, torej $u^2 - 6{,}4u + 2{,}4 = 0$ z rešitvama $u_1 = 0{,}4$ in $u_2 = 6$.
5. Iz $\omega^2 = ug/l_2$: $\omega_1^2 = 0{,}4 \cdot 9{,}81/3{,}0 = 1{,}308$ in $\omega_2^2 = 6 \cdot 9{,}81/3{,}0 = 19{,}62$ (v $\mathrm{s^{-2}}$).
6. Nihajna časa: $t_1 = 2\pi/\sqrt{1{,}308} \approx 5{,}49\,\mathrm{s}$ in $t_2 = 2\pi/\sqrt{19{,}62} \approx 1{,}42\,\mathrm{s}$.
7. Obliki iz $x_1 = (1 - u)x_2$: $(0{,}6; 1)$ in $(-5; 1)$. Preizkus: $200 \cdot 0{,}6 \cdot (-5) + 600 \cdot 1 \cdot 1 = 0$.
8. (c) Eno nihalo da $2\pi\sqrt{8{,}0/9{,}81} \approx 5{,}67\,\mathrm{s}$, približno $3\,\%$ preveč.
9. Odgovor: nihajna časa sta $5{,}49\,\mathrm{s}$ in $1{,}42\,\mathrm{s}$. Ocena z enim nihalom je za počasno nihanje dobra, spregleda pa hitri način, pri katerem kavelj niha s petkrat večjo amplitudo kot breme in v nasprotni smeri.

### Naloga 2

Tri enaka korita vibracijskega transporterja, vsako z maso $m = 50\,\mathrm{kg}$, so v vrsti povezana s štirimi enakimi vzmetmi s $k = 20\,\mathrm{kN/m}$: stena, korito 1, korito 2, korito 3, stena. Mirujoči sistem dobi udarec, po katerem ima korito 1 hitrost $v_0 = 0{,}40\,\mathrm{m/s}$, drugi dve mirujeta. (a) Poišči lastne frekvence in oblike. (b) Zapiši $x_2(t)$ s številskimi amplitudami. (c) Kako se energija udarca porazdeli med načine? (d) Zakaj dušilnik, vezan med steno in korito 2, drugega načina ne duši?

**Rešitev:**

1. (a) Matrika $\mathbf K$ ima na diagonali $2k$, ob njej $-k$, v vogalih $0$. Z $\mu = m\omega^2/k$ je frekvenčna enačba $(2 - \mu)\left[(2 - \mu)^2 - 2\right] = 0$.
2. Rešitve so $\mu = 2 - \sqrt{2}$, $\mu = 2$ in $\mu = 2 + \sqrt{2}$. Ker je $k/m = 400\,\mathrm{s^{-2}}$, so frekvence $\omega_1 \approx 15{,}3\,\mathrm{s^{-1}}$, $\omega_2 \approx 28{,}3\,\mathrm{s^{-1}}$ in $\omega_3 \approx 37{,}0\,\mathrm{s^{-1}}$.
3. Prva vrstica, $(2 - \mu)a_1 = a_2$, in tretja, $(2 - \mu)a_3 = a_2$, dasta oblike $(1; \sqrt{2}; 1)$, $(1; 0; -1)$ in $(1; -\sqrt{2}; 1)$.
4. (b) Začetni odmiki so nič, hitrosti $(v_0; 0; 0)$. Pri projekciji so imenovalci $\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_r$ po vrsti $4m$, $2m$, $4m$, števec je vsakič $mv_0$. Sledi $\dot\eta_1(0) = v_0/4$, $\dot\eta_2(0) = v_0/2$, $\dot\eta_3(0) = v_0/4$.
5. Vsaka normalna koordinata je $\eta_r = \dfrac{\dot\eta_r(0)}{\omega_r}\sin\omega_rt$. Za srednje korito je
   $$x_2 = \frac{\sqrt{2}\,v_0}{4}\left(\frac{\sin\omega_1t}{\omega_1} - \frac{\sin\omega_3t}{\omega_3}\right).$$
6. Faktor pred oklepajem je $0{,}1414\,\mathrm{m/s}$, zato sta amplitudi $0{,}1414/15{,}31 \approx 0{,}00924$ in $0{,}1414/36{,}96 \approx 0{,}00383$ (v metrih). Torej $x_2 \approx 9{,}24\,\mathrm{mm}\,\sin\omega_1t$ $-\ 3{,}83\,\mathrm{mm}\,\sin\omega_3t$.
7. (c) Vsa energija je $\frac{1}{2} \cdot 50 \cdot 0{,}40^2 = 4{,}0\,\mathrm{J}$. Načinu pripada $\frac{1}{2}\left(\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_r\right)\dot\eta_r(0)^2$, kar da $1{,}0$; $2{,}0$ in $1{,}0\,\mathrm{J}$. Vsota se ujema.
8. (d) V drugem načinu korito 2 miruje. Dušilnik deluje s silo, sorazmerno hitrosti, ta pa je tam ves čas nič.
9. Odgovor: frekvence so $15{,}3$; $28{,}3$ in $37{,}0\,\mathrm{s^{-1}}$, srednje korito niha le s prvo in tretjo. Polovico energije prevzame drugi način, ki ga je treba dušiti na koritu 1 ali 3.

### Naloga 3

a) Natančno navedi izrek o lastnih vrednostih in oblikah problema $\mathbf K\mathbf a = \lambda\mathbf M\mathbf a$ ter dokaži ortogonalnost. b) Pri dveh masah, $m_1 = 2\,\mathrm{kg}$ in $m_2 = 1\,\mathrm{kg}$, so izmerili obliki $(1; 1)$ pri $\omega_1^2 = 100\,\mathrm{s^{-2}}$ in $(1; -2)$ pri $\omega_2^2 = 400\,\mathrm{s^{-2}}$. Preveri, ali sta združljivi, in izračunaj $\mathbf K$. c) Utemelji, ali drži: »Če je v ravnovesju $V''(q_0) = 0$, ravnovesje ni stabilno.«

**Rešitev:**

1. a) Izrek: če sta $\mathbf M$ in $\mathbf K$ realni simetrični in je $\mathbf M$ pozitivno definitna, so lastne vrednosti realne, obliki z različnima lastnima vrednostma sta ortogonalni glede na $\mathbf M$ in obstaja $n$ linearno neodvisnih oblik.
2. Dokaz: iz $\mathbf K\mathbf a_r = \lambda_r\mathbf M\mathbf a_r$ in $\mathbf K\mathbf a_s = \lambda_s\mathbf M\mathbf a_s$ zaradi simetrije sledi $\lambda_r\mathbf a_s^{\mathsf T}\mathbf M\mathbf a_r = \mathbf a_s^{\mathsf T}\mathbf K\mathbf a_r = \lambda_s\mathbf a_s^{\mathsf T}\mathbf M\mathbf a_r$. Pri $\lambda_r \neq \lambda_s$ je zato $\mathbf a_s^{\mathsf T}\mathbf M\mathbf a_r = 0$.
3. b) Združljivost: $2 \cdot 1 \cdot 1 + 1 \cdot 1 \cdot (-2) = 0$. Obliki sta ortogonalni glede na maso.
4. Prva oblika zahteva $\mathbf K(1; 1)^{\mathsf T} = 100\,(2; 1)^{\mathsf T} = (200; 100)^{\mathsf T}$, druga $\mathbf K(1; -2)^{\mathsf T} = 400\,(2; -2)^{\mathsf T} = (800; -800)^{\mathsf T}$.
5. Prva vrstica: $K_{11} + K_{12} = 200$ in $K_{11} - 2K_{12} = 800$, torej $K_{12} = -200$ in $K_{11} = 400$. Druga vrstica: $K_{21} + K_{22} = 100$ in $K_{21} - 2K_{22} = -800$, torej $K_{22} = 300$ in $K_{21} = -200$ (vse v $\mathrm{N/m}$).
6. Matrika je simetrična, kot mora biti: sklopitvena vzmet ima $200\,\mathrm{N/m}$, do stene pa vodita vzmeti z $200$ in $100\,\mathrm{N/m}$.
7. c) Trditev ne drži. Pri $V = cq^4$ s $c > 0$ je v $q_0 = 0$ drugi odvod nič, a ima $V$ tam strogi minimum, zato je lega stabilna. Le formula za $\omega$ odpove: nihanje ni harmonično in nihajni čas je odvisen od amplitude. Pri $V = -cq^4$ je drugi odvod prav tako nič, lega pa je nestabilna. O stabilnosti tu odločijo višji členi.

## Drugače: Korak za korakom s številkami

Najnižjo frekvenco lahko najdemo brez determinante, z ugibanjem, ki se samo popravlja. Vzemimo žerjav iz Naloge 1: kavelj $200\,\mathrm{kg}$ na $5\,\mathrm{m}$, breme $600\,\mathrm{kg}$ še $3\,\mathrm{m}$ niže.

Pri nihanju z obliko $(x_1; x_2)$ na masi delujeta vztrajnostni sili, sorazmerni $m_1x_1$ in $m_2x_2$. Izračunamo, kako bi se vrvi odklonili, če bi ti sili delovali mirno, in dobimo boljšo obliko. Odklon kavlja je sorazmeren $5(200x_1 + 600x_2)/800$, breme se odmakne še za $3x_2$.

1. Ugibamo $(1; 1)$. Odklona sta $5 \cdot 800/800 = 5$ in $5 + 3 = 8$. Nova oblika je $(0{,}625; 1)$.
2. Iz nje: $5 \cdot 725/800 \approx 4{,}531$ in $7{,}531$. Oblika je $(0{,}6017; 1)$.
3. Še enkrat: $4{,}502$ in $7{,}502$. Oblika je $(0{,}6001; 1)$.

Oblika se ustali pri $(0{,}6; 1)$. Lastni način je torej oblika, ki jo lastne vztrajnostne sile natanko poustvarijo. Zadnje število da tudi frekvenco. Pravi odklon bremena je $7{,}502\,\omega_1^2/g$ in mora biti enak začetnemu $1$, zato je $\omega_1^2 \approx g/7{,}502 \approx 1{,}308\,\mathrm{s^{-2}}$. Postopek se v splošnem ustali pri najnižjem načinu, če ga začetna oblika vsaj malo vsebuje. Tukaj je hiter, ker sta $\omega_1^2$ in $\omega_2^2$ v razmerju $1 : 15$.

## Drugače: Uporaba v stroki

**Strojništvo.** Pri razvoju stroja pogosto izvedejo modalno analizo: konstrukcijo na več mestih opremijo s pospeškomeri, udarijo z merilnim kladivom in iz odzivov določijo frekvence in oblike. Obratovalne vrtljaje nato po možnosti izberejo dovolj daleč od lastnih frekvenc. Senzor ali dušilnik v vozlišču načina tega načina ne zazna oziroma ne duši.

**Energetika.** Gred s turbinskimi stopnjami in generatorjem ima več torzijskih načinov. Pri kratkem stiku blizu generatorja navor na rotor zaniha z omrežno frekvenco, pri nesimetričnem stiku tudi z dvojno. V omrežju s $50\,\mathrm{Hz}$ zato projektant preveri, da torzijske frekvence niso blizu $50\,\mathrm{Hz}$ in $100\,\mathrm{Hz}$.

**Mehatronika.** Prožen člen med motorjem in robotsko roko je sistem iz Primera 4: dva vztrajnostna momenta in vzmet. Regulator, ki je prehiter glede na frekvenco takega načina, ga lahko vzbudi.

**Fizika molekul.** Atomi v molekuli nihajo okoli minimuma potencialne energije. Molekula ima načine s frekvenco nič (premik in vrtenje celote), ostali načini pa so vibracije. Mnoge od njih zaznata infrardeča in ramanska spektroskopija, nekaterih zaradi simetrije molekule ne zazna nobena.

## Drugače: Bolj natančno

**Od kod splošna oblika gibalnih enačb.** Naj bo sistem konservativen, vezi pa naj omejujejo le lego (holonomne vezi) in naj bodo neodvisne od časa. Kinetična energija je $T = \frac{1}{2}\sum_{i,j}m_{ij}(\mathbf q)\dot q_i\dot q_j$. Lagrangeeve enačbe

$$\frac{\mathrm d}{\mathrm dt}\frac{\partial T}{\partial\dot q_i} - \frac{\partial T}{\partial q_i} + \frac{\partial V}{\partial q_i} = 0$$

razvijemo do prvega reda v odmikih in hitrostih. Koeficiente $m_{ij}(\mathbf q)$ smemo nadomestiti z vrednostmi v ravnovesju, $M_{ij} = m_{ij}(\mathbf 0)$, ker bi popravki dali produkte majhnih količin. Iz istega razloga odpade $\partial T/\partial q_i$. Iz razvoja $V$ ostane $K_{ij} = \partial^2V/\partial q_i\partial q_j$ v ravnovesju. Dobimo $\mathbf M\ddot{\mathbf q} + \mathbf K\mathbf q = \mathbf 0$; simetrija $\mathbf K$ je posledica enakosti mešanih odvodov.

**Rayleighov kvocient.** Za poljuben realen $\mathbf a \neq \mathbf 0$ definiramo

$$R(\mathbf a) = \frac{\mathbf a^{\mathsf T}\mathbf K\mathbf a}{\mathbf a^{\mathsf T}\mathbf M\mathbf a}.$$

Zapišimo $\mathbf a = \sum_r c_r\mathbf a_r$ z oblikami, za katere je $\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_r = 1$. Zaradi ortogonalnosti je $R = \sum_r c_r^2\omega_r^2/\sum_r c_r^2$, torej uteženo povprečje kvadratov lastnih frekvenc. Zato vsaka ugibana oblika da zgornjo mejo za $\omega_1^2$, enakost velja pri pravi obliki.

Pri ventilatorju iz Primera 2 je prava oblika prvega načina $(1; 4)$. Če ugibamo $(1; 3)$, je $R = 3{,}2 \cdot 10^6/420 \approx 7619\,\mathrm{s^{-2}}$ in $\omega \approx 87{,}3\,\mathrm{s^{-1}}$ namesto $86{,}6\,\mathrm{s^{-1}}$. Razmerje odmikov je zgrešeno za četrtino, frekvenca za manj kot odstotek, ker je napaka $R$ drugega reda v napaki oblike.

## Preveri se

? Enaki sklopljeni nihali na začetku mirujeta, prvo odmaknemo in spustimo. Graf kaže odmik prvega nihala. Nižja lastna krožna frekvenca je $3{,}00\,\mathrm{s^{-1}}$. Kolikšna je višja, v $\mathrm{s^{-1}}$?
:::risba graf
opis: Nihanje prvega nihala v 9 sekundah. Amplituda se od začetne vrednosti 1 zmanjša na nič ob času 4 sekunde in spet naraste na 1 pri 8 sekundah.
x: 0 .. 9 | 1 | t [s]
y: -1,2 .. 1,2 | 0,5 | x/x₀
f: cos(0,3927*x)*cos(3,3927*x) | modra debelo
f: abs(cos(0,3927*x)) | siva črtkano
f: -abs(cos(0,3927*x)) | siva črtkano
:::
= 3,79 | 0,03
~ 4,57 | Iz 4 sekund si računal 2π/4; do prvega zastoja se fazi razideta za π, ne za 2π.
~ 3,39 | To je povprečje obeh frekvenc, s katerim nihanje poteka pod ovojnico.
~ 2,21 | Razliko si odštel; dana je nižja frekvenca.
> Ob prvem zastoju je $(\omega_2 - \omega_1)t = \pi$. Zato je $\omega_2 = 3{,}00 + \pi/4 \approx 3{,}79\,\mathrm{s^{-1}}$.

? Katera trditev drži za poljuben nedušen sistem s simetrično matriko $\mathbf K$ in simetrično, pozitivno definitno matriko $\mathbf M$?
- Vsaka masa niha s svojo lastno frekvenco.
~ Frekvenca pripada načinu, pri katerem se praviloma giblje več mas hkrati.
+ Obliki $\mathbf a_1$ in $\mathbf a_2$ z različnima lastnima vrednostma zadoščata $\mathbf a_1^{\mathsf T}\mathbf M\mathbf a_2 = 0$.
- Obliki z različnima lastnima vrednostma zadoščata $\mathbf a_1^{\mathsf T}\mathbf a_2 = 0$.
~ Pri različnih masah to v splošnem ne velja; v produkt sodi masna matrika.
- Vse lastne frekvence so različne od nič.
~ Prosta gred z dvema rotorjema ima tudi način s frekvenco nič.
> Ortogonalnost glede na maso sledi iz simetrije obeh matrik in različnih lastnih vrednosti.

? Študent za črpalki z masama $m$, podstavkoma $k$ in povezavo $k_v$ piše: (1) $m\ddot x_A = -kx_A - k_v(x_A - x_B)$, (2) $m\ddot x_B = -kx_B - k_v(x_A - x_B)$, (3) nastavek $\mathbf a\cos\omega t$, (4) determinanto enači z nič. V katerem koraku je prva napaka?
- V koraku (1), ker bi morala biti sila cevi pozitivna.
~ Če je $x_A > x_B$, cev vleče A nazaj, v negativno smer; predznak je pravilen.
+ V koraku (2), ker mora biti sila cevi na B nasprotna sili na A.
- V koraku (3), ker imata masi različni frekvenci.
~ Pri lastnem načinu nihata obe masi z isto frekvenco, zato je nastavek pravilen.
- V koraku (4), ker se enači z nič matrika, ne determinanta.
~ Neničelna oblika obstaja natanko tedaj, ko je determinanta enaka nič.
> Pravilno je $m\ddot x_B = -kx_B - k_v(x_B - x_A)$. Znak napake je tudi nesimetrična matrika $\mathbf K$.

? Dve enaki masi $m$ in enake vzmeti $k$ sestavimo na različne načine. Razvrsti gibanja od najnižje do najvišje lastne frekvence.
1. masi z vzmetjo med seboj, brez sten; premikata se skupaj v isto smer
2. stena – masa – masa – stena, tri vzmeti; masi nihata v isto smer
3. masi z vzmetjo med seboj, brez sten; nihata nasprotno
4. stena – masa – masa – stena, tri vzmeti; masi nihata nasprotno
> Kvadrati frekvenc so $0$, $k/m$, $2k/m$ in $3k/m$. Pri nasprotnem nihanju se srednja vzmet deformira za dvojni odmik.

? Ventilator z dodatno maso na vzmeti (kot v Primeru 2) je leta deloval mirno pri $955$ vrtljajih na minuto. Po vgradnji frekvenčnega pretvornika ga poženejo na $1100$ vrtljajev in močno vibrira. Kaj je najverjetnejši vzrok?
- Dodatna masa je zdaj prelahka, zato ne vpliva več na nihanje.
~ Nasprotno, vpliva močno: prav zaradi nje ima sistem dve resonanci namesto ene.
+ Vrtljaji so se približali višji lastni frekvenci sistema ventilatorja in dodatne mase.
- Pri višjih vrtljajih je vibracij vedno več, resonanca tu ni pomembna.
~ Sila neuravnoteženosti res raste s hitrostjo, a z $955$ na $1100$ le za tretjino; tolikšne spremembe ne pojasni.
- Lastna frekvenca ventilatorja se je zaradi hitrejšega vrtenja prepolovila.
~ V tem modelu so lastne frekvence določene z masami in vzmetmi, vrtljaji jih ne spremenijo.
> Sistem z dodatno maso ima resonanci pri približno $827$ in $1103$ vrtljajih na minuto. Dušilnik je uglašen na eno samo obratovalno hitrost.

:::simboli
m | masa | | kg
k | koeficient vzmeti | | N/m
k_v | koeficient povezovalne vzmeti (cevi) | | N/m
x_A, x_B | odmika črpalk A in B | | m | od ravnovesne lege
\ddot x_A, \ddot x_B | pospeška črpalk A in B | | m/s^2
x_0 | začetni odmik | | m
\omega | lastna krožna frekvenca | | s^{-1}
\omega_1, \omega_2, \omega_3 | lastne krožne frekvence načinov | | s^{-1} | $\omega_1$ je najnižja
\omega_s, \omega_r | lastna krožna frekvenca izbranega načina | | s^{-1}
t | čas | | s
t_p | čas prve selitve nihanja | t_p = \frac{\pi}{\omega_2 - \omega_1} | s
q, q_0 | koordinata in njena ravnovesna vrednost | | | krepko: stolpec odmikov
u | odmik od ravnovesne lege | u = q - q_0 | | v Nalogi 1 $u = \omega^2l_2/g$
V | potencialna energija | | J
T | kinetična energija | | J
m_e | efektivna masa | | | v ravnovesni legi
M | masna matrika | | | simetrična, pozitivno definitna
K | togostna matrika | | | simetrična
a | oblika lastnega načina | | | določena do faktorja
a_r, a_s | obliki načinov $r$ in $s$ | | |
F | stolpec amplitud sil | | N
F_0 | amplituda sile rotorja | | N
\lambda | lastna vrednost | \lambda = \omega^2 | s^{-2}
\eta_s, \eta_r | normalna koordinata | | |
\ddot\eta_s | drugi odvod normalne koordinate po času | | |
d | znak za odvajanje | | | $\frac{\mathrm d}{\mathrm dt}$: odvod po času
\varphi | začetna faza, v Primeru 3 zasuk telesa | | rad
l | dolžina nihala | | m
h | razdalja vzmeti od obesišča | | m
g | težni pospešek | | m/s^2
\theta_1, \theta_2 | zasuka nihal ali rotorjev | | rad
\Omega | krožna frekvenca vzbujanja | | s^{-1}
y | navpični odmik težišča | | m
x | vodoravna lega točke glede na težišče | | m
k_L, k_D | koeficienta leve in desne vzmeti | | N/m
\ddot\theta_1, \ddot\theta_2 | kotna pospeška nihal ali rotorjev | | rad/s^2
J | vztrajnostni moment telesa okoli težišča | | kg\,m^2
J_1, J_2 | vztrajnostna momenta rotorjev | | kg\,m^2
k_t | torzijska togost gredi | | N\,m/rad
v_0 | začetna hitrost korita | | m/s
x_2 | odmik srednjega korita | | m
q_i, \dot q_i | koordinata $i$ in njena hitrost | | |
R | Rayleighov kvocient | | s^{-2} | zgornja meja za $\omega_1^2$
:::

<<RACUN
vrednost: sqrt(1000000/400) | 50
vrednost: sqrt((1000000+2*105000)/400) | 55
vrednost: 50/(2*pi) | 7.96
vrednost: 55/(2*pi) | 8.75
vrednost: pi/5 | 0.628
vrednost: 0.1/sqrt(0.1^2+0.105^2) | 0.690
vrednost: 0.349^2/16 | 0.00761
vrednost: 9.81/0.8 | 12.2625
vrednost: 2*2*0.16/(0.5*0.64) | 2
vrednost: sqrt(12.2625) | 3.502
vrednost: sqrt(14.2625) | 3.777
vrednost: pi/(sqrt(14.2625)-sqrt(12.2625)) | 11.43
resi: (2.6-2.4*z)*(0.2-0.2*z)-0.04=0 | z | 3/4, 4/3
vrednost: 100*sqrt(3/4) | 86.60
vrednost: 100*sqrt(4/3) | 115.47
enako: 240*1*1+20*4*(-3) | 0
vrednost: 1000*sqrt(3/4)*6/(2*pi) | 827.0
vrednost: 1000*sqrt(4/3)*6/(2*pi) | 1102.7
resi: (640-x)*(640-0.64*x)-192^2=0 | x | 520, 1120
vrednost: sqrt(520) | 22.80
vrednost: sqrt(1120) | 33.47
vrednost: 60*sqrt(1120)/(2*pi) | 319.6
enako: 1000*(-1.6)*0.4+640 | 0
vrednost: sqrt(2000000*(1/600+1/300)) | 100
vrednost: 100/(2*pi) | 15.92
resi: (5.4-u)*(1-u)-3=0 | u | 0.4, 6
vrednost: 2*pi/sqrt(0.4*9.81/3) | 5.494
vrednost: 2*pi/sqrt(6*9.81/3) | 1.4185
vrednost: 2*pi*sqrt(8/9.81) | 5.674
enako: 200*0.6*(-5)+600 | 0
resi: (2-x)*((2-x)^2-2)=0 | x | 2-sqrt(2), 2, 2+sqrt(2)
vrednost: sqrt(400*(2-sqrt(2))) | 15.307
vrednost: sqrt(800) | 28.284
vrednost: sqrt(400*(2+sqrt(2))) | 36.955
vrednost: 1000*sqrt(2)*0.4/4/sqrt(400*(2-sqrt(2))) | 9.239
vrednost: 1000*sqrt(2)*0.4/4/sqrt(400*(2+sqrt(2))) | 3.827
enako: 0.5*50*0.4^2 | 4
resi: a+b=200, a-2*b=800 | a, b | a=400, b=-200
resi: a+b=100, a-2*b=-800 | a, b | a=-200, b=300
vrednost: 9.81/7.502 | 1.3077
vrednost: (2.6-1.2+1.8)*10^6/(240+20*9) | 7619.0
vrednost: 3+pi/4 | 3.785
>>
