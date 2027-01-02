---
stanje: osnutek
avtor: AI
---

## Zakaj se tega učimo

Naloga, kakršna bi lahko bila na izpitu: hladilnik za cepiva nadzira silicijeva dioda. Skoznjo ves čas teče tok $1{,}00\,\mathrm{mA}$, merimo pa napetost na njej. Pri $25\,\mathrm{^\circ C}$ je napetost $0{,}650\,\mathrm V$. Kolikšna bo pri $5\,\mathrm{^\circ C}$? (Podatki so izmišljeni.)

V priročniku najdeš enačbo diode:

$$I = I_s\left(\mathrm e^{e_0U/(k_BT)} - 1\right)$$

Hiter sklep se ponuja sam. Če sta $I$ in $I_s$ stalna, mora biti stalno tudi razmerje $U/T$. Napetost bi se torej ob ohladitvi zmanjšala na $0{,}606\,\mathrm V$.

V resnici naraste, na približno $0{,}69\,\mathrm V$. Enačba je pravilna, račun tudi. Kje je torej napaka? Odgovoril boš v Primeru 4. Prej moramo vedeti, od kod ta enačba.

## Razlaga

### Poišči vzorec

Dioda ima priključka **anodo** (A) in **katodo** (K). Napetost $U$ šteje pozitivno, če je anoda na višjem potencialu. To je **prevodna smer**, nasprotna je **zaporna**.

:::risba skica
opis: Simbol diode. Trikotnik kaže od anode A na levi proti katodi K na desni in se dotika navpične črtice. Tok I teče od anode proti katodi, napetost U je pozitivna, če je plus na anodi.
območje: 0; -1,5 .. 7; 1,5
enota: 44
črta: 0,8; 0 -> 2,8; 0
lik: 2,8; 0,7 -> 4; 0 -> 2,8; -0,7 | modra
črta: 4; -0,7 -> 4; 0,7 | debelo
črta: 4; 0 -> 6,2; 0
napis: 0,4; 0 | A | sredina
napis: 6,6; 0 | K | sredina
puščica: 1; 0,6 -> 2,1; 0,6 | I | nad | oranžna
napis: 2; -1,2 | + | sredina
napis: 3,4; -1,2 | U | sredina
napis: 4,8; -1,2 | − | sredina
podnapis: Simbol diode: tok zlahka teče od A proti K.
:::

Vrednosti so izračunane za našo diodo pri $25\,\mathrm{^\circ C}$:

| tok | napetost |
|---|---|
| $10\,\mathrm{\mu A}$ | $0{,}532\,\mathrm V$ |
| $100\,\mathrm{\mu A}$ | $0{,}591\,\mathrm V$ |
| $1\,\mathrm{mA}$ | $0{,}650\,\mathrm V$ |
| $10\,\mathrm{mA}$ | $0{,}709\,\mathrm V$ |

Pri uporu bi desetkrat večji tok pomenil desetkrat večjo napetost. Tu napetost ob vsakem *množenju* toka z $10$ zraste za *enak korak*, približno $59\,\mathrm{mV}$. Tok je torej eksponentna funkcija napetosti. Ko napetost obrnemo, ostane le neznaten tok. Obe lastnosti nastaneta na stiku dveh polprevodnikov.

### Spoj p-n

V polprevodniku tipa n so gibljivi večinoma elektroni, v tipu p vrzeli. Za vsakim nosilcem ostane negiben ion primesi: v tipu n pozitiven, v tipu p negativen. (Od kod elektroni in vrzeli, razlaga lekcija *Molekule in trdna snov*, zakaj vrzel deluje kot pozitiven naboj, pa *Pasovna struktura*.)

Na stiku elektroni prehajajo v tip p, vrzeli v tip n. Tam se združijo z večinskimi nosilci. Ob stiku ostanejo nepokriti ioni, ki ustvarijo električno polje od n proti p. To polje nadaljnje prehajanje zavira.

**Definicija.** **Osiromašena plast** je območje ob stiku, v katerem je gibljivih nosilcev zelo malo. Razlika potencialov čez njo v ravnovesju je **vgrajena napetost** $U_0$.

**Izpeljava.** V ravnovesju je gostota elektronov po Boltzmannu sorazmerna z $\mathrm e^{e_0\varphi/(k_BT)}$, kjer je $\varphi$ potencial. Na strani n je gostota $N_D$, na strani p $n_i^2/N_A$. Razmerje teh gostot da

$$U_0 = \frac{k_BT}{e_0}\,\ln\frac{N_AN_D}{n_i^2}$$

Veljati mora $n_i \ll N_A, N_D$, primesi morajo biti ionizirane in njihovi gostoti ne preveliki.

*Preizkus:* za silicij z $N_A = 10^{17}$, $N_D = 10^{16}$, $n_i = 10^{10}\,\mathrm{cm^{-3}}$ pri $300\,\mathrm K$ je $U_0 \approx 0{,}77\,\mathrm V$.

:::premisli
V diodi, ki ni priključena na vir, je vgrajena napetost približno $0{,}8\,\mathrm V$. Z voltmetrom na njenih priključkih izmeriš $0$. Ali bi lahko dioda v temi poganjala žarnico? Kam je šla vgrajena napetost?
---
Ne bi je mogla. Dioda je v termičnem ravnovesju in iz njega ne moremo ves čas dobivati dela. Tudi na stikih polprevodnika s kovinskima žicama nastanejo razlike potencialov. V sklenjenem krogu pri enaki temperaturi se vse skupaj seštejejo v nič.
:::

### Od ravnovesja do Shockleyjeve enačbe

Zunanja napetost $U$ v prevodni smeri zmanjša razliko potencialov na $U_0 - U$. Ovira je nižja, zato več nosilcev prestopi na drugo stran, kjer so v manjšini. Ob robu plasti se njihova gostota poveča za faktor $\mathrm e^{e_0U/(k_BT)}$.

**Izrek (Shockleyjeva enačba).** Če veljajo spodnje predpostavke, je v ustaljenem stanju

$$I = I_s\left(\mathrm e^{U/U_T} - 1\right), \qquad U_T = \frac{k_BT}{e_0}$$

$U_T$ je **termična napetost**, pri $25\,\mathrm{^\circ C}$ je $25{,}7\,\mathrm{mV}$. $I_s$ je **nasičeni tok**.

Predpostavke:

1. vsa zunanja napetost je na osiromašeni plasti, v preostalem polprevodniku padca ni;
2. vbrizganih nosilcev je mnogo manj kot večinskih;
3. v osiromašeni plasti se pari ne združujejo in ne nastajajo;
4. ni preboja in na diodo ne sije svetloba.

**Izpeljava.** Oglejmo si elektrone v tipu p. V ravnovesju jih je $n_i^2/N_A$. Ob robu plasti je presežek

$$\Delta n = \frac{n_i^2}{N_A}\left(\mathrm e^{U/U_T} - 1\right)$$

Od tam difundirajo stran in se združujejo z vrzelmi. Presežek pada na difuzijski razdalji $L_n$, zato je gostota toka $e_0D_n\Delta n/L_n$, kjer je $D_n$ difuzijska konstanta. Enako velja za vrzeli v tipu n. Obe količini sta sorazmerni z istim oklepajem. Pri dovolj debeli diodi s presekom $S$ zato dobimo

$$I_s = e_0S\,n_i^2\left(\frac{D_n}{L_nN_A} + \frac{D_p}{L_pN_D}\right)$$

$\blacksquare$

Zapomni si: $I_s$ je sorazmeren z $n_i^2$. Ta pa je močno odvisen od temperature. To je ključ uganke.

Dve meji enačbe: pri $U \gg U_T$ enico zanemarimo, pri $U \ll -U_T$ ostane $I \approx -I_s$. Naša dioda ima $I_s \approx 1{,}0\cdot10^{-14}\,\mathrm A$. V pravi silicijevi diodi je zaporni tok navadno večji, ker tretja predpostavka ni izpolnjena.

Spodaj je graf iste diode pri različnih temperaturah. Preden premakneš drsnik, napovej, v katero stran se bo premaknila krivulja ob segrevanju.

:::risba graf
opis: Tok skozi diodo v odvisnosti od napetosti pri temperaturi {T} stopinj Celzija. Do približno 0,5 volta toka skoraj ni, nato strmo naraste. Pri 25 stopinjah je tok 1 miliamper pri 0,65 volta. Pri višji temperaturi se krivulja premakne v levo.
x: 0 .. 1 | 0,2 | U (V)
y: 0 .. 10 | 2 | I (mA)
drsnik: T | -15 .. 85 | 10 | 25 | temperatura v stopinjah Celzija
f: min(40; ((T+273,15)/298,15)^3*exp((x-1,12)/(0,0000861733*(T+273,15))+18,2932)) | modra debelo
podnapis: Ista dioda pri {T} °C
:::

### Delovna točka in majhen signal

Dioda je v vezju z virom $U_1$ in uporom $R$. Kirchhoffov zakon $U_1 = RI + U$ in enačba diode določita **delovno točko** $(U, I)$. Rešimo ju z zaporednimi približki: ugani $U$, izračunaj $I$ iz zanke, popravi $U$ iz logaritma. Konvergira hitro, ker se $U$ s tokom komaj spreminja.

Od tod pogosti **model s stalnim padcem**: silicijeva dioda prevaja pri približno $0{,}7\,\mathrm V$, pod tem ne. Ocena je dobra, kadar so druge napetosti mnogo večje od napake, ki je reda $0{,}1\,\mathrm V$.

Kaj pa majhna sprememba okoli delovne točke? Odvajajmo:

$$\frac{\mathrm dI}{\mathrm dU} = \frac{I_s}{U_T}\,\mathrm e^{U/U_T} = \frac{I + I_s}{U_T}$$

**Definicija.** **Diferencialna upornost** diode v delovni točki je

$$r_d = \frac{\mathrm dU}{\mathrm dI} = \frac{U_T}{I + I_s} \approx \frac{U_T}{I}$$

Približek velja v prevodni smeri pri $I \gg I_s$. Za signal z amplitudo, mnogo manjšo od $U_T$, diodo nadomestimo z uporom $r_d$. Pri visokih frekvencah moramo dodati še kapacitivnost spoja. Pri $1\,\mathrm{mA}$ je $r_d \approx 26\,\Omega$, razmerje $U/I$ pa $650\,\Omega$. Ti dve števili pomenita različni stvari.

### Usmernik

Medicinska črpalka potrebuje enosmerno napetost, omrežje daje izmenično. Ena dioda prepusti le pozitivne polovice (**polvalni usmernik**). Štiri diode v mostičnem vezju tok vsake polovice usmerijo skozi breme v isto smer (**polnovalni usmernik**). Tok gre vsakokrat skozi dve diodi, zato je vrh na bremenu

$$U_v = \sqrt2\,U_{ef} - 2U_d$$

$U_{ef}$ je efektivna napetost na vhodu mostiča, $U_d \approx 0{,}7\,\mathrm V$ padec na eni diodi.

Vzporedno z bremenom vežemo **gladilni kondenzator**. Ob vrhu se napolni, nato ga breme s tokom $I_b$ prazni do naslednjega vrha. Pri polnovalnem usmerniku je vrhov $2f$ na sekundo. Če je valovitost $\Delta U$ majhna glede na $U_v$, čas polnjenja zanemarimo in iz $C\Delta U = I_bt$ dobimo

$$\Delta U \approx \frac{I_b}{2fC}$$

Pri polvalnem je dvakrat večja. Ker je čas praznjenja malo precenjen, je ocena varna.

:::risba graf
opis: Polnovalno usmerjena napetost 50 hercev z vrhom 15,6 volta v štiridesetih milisekundah, črtkano. Polna črta je napetost na kondenzatorju: od vsakega vrha se počasi spušča za približno 1,2 volta do 14,4 volta, nato se ob naslednjem naraščanju znova napolni.
x: 0 .. 40 | 10 | t (ms)
y: 0 .. 18 | 3 | U (V)
f: max(0; 16,97*abs(sin(0,314159*x))-1,4) | siva črtkano
f: max(16,97*abs(sin(0,314159*x))-1,4; 15,57-0,1333*(x-5)) | modra debelo | 5 .. 14,5
f: max(16,97*abs(sin(0,314159*x))-1,4; 15,57-0,1333*(x-15)) | modra debelo | 14,5 .. 24,5
f: max(16,97*abs(sin(0,314159*x))-1,4; 15,57-0,1333*(x-25)) | modra debelo | 24,5 .. 34,5
f: max(16,97*abs(sin(0,314159*x))-1,4; 15,57-0,1333*(x-35)) | modra debelo | 34,5 .. 40
podnapis: Črtkano brez kondenzatorja, polno s kondenzatorjem 1500 µF pri 0,20 A
:::

:::premisli
Gladilni kondenzator povečamo na desetkratno kapacitivnost, breme ostane enako. Valovitost se zmanjša. Kaj se zgodi s trajanjem polnjenja in z največjim tokom skozi diode?
---
Napetost na kondenzatorju pade manj, zato diode prevajajo le zelo blizu vrha: čas polnjenja se skrajša. Naboj, ki ga breme porabi v polovici periode, ostane enak. Priteči mora v krajšem času, zato je tok skozi diode večji. Prevelik kondenzator obremeni diode in transformator.
:::

### Preboj in Zenerjeva dioda

V zaporni smeri tok pri neki napetosti nenadoma naraste. To je **preboj**. Povzročita ga lahko dva mehanizma:

- **Zenerjev pojav:** elektroni tunelirajo skozi zelo tanko plast. Prevladuje pri močno dopiranih diodah s prebojno napetostjo pod približno $5\,\mathrm V$.
- **Plazovita ionizacija:** pospešen elektron izbije nov par, ta naslednjega. Prevladuje nad približno $7\,\mathrm V$.

Preboj diode ne uniči, če z uporom omejimo tok in s tem segrevanje.

**Definicija.** **Zenerjeva dioda** je dioda, namenjena delu v preboju. Blizu delovne točke jo opišemo z napetostjo $U_Z$ in majhno diferencialno upornostjo $r_Z$.

Vežemo jo vzporedno z bremenom, pred obema je upor $R$. Ko se vhod spremeni za $\Delta U_1$, se izhod le za

$$\Delta U_2 = \Delta U_1\,\frac{r_Z}{R + r_Z}$$

To je delilnik za majhne spremembe; breme naj bo mnogo večje od $r_Z$. Vezje deluje le, dokler skozi diodo ves čas teče dovolj toka.

## Rešeni primeri

Podatki o vezjih so izmišljeni. Dioda D ima $U = 0{,}650\,\mathrm V$ pri $1{,}00\,\mathrm{mA}$ in $25\,\mathrm{^\circ C}$; $U_T = 25{,}69\,\mathrm{mV}$.

### Primer 1 (lažji): delovna točka in motnja

Dioda D je prek upora $2{,}70\,\mathrm{k\Omega}$ priključena na $3{,}30\,\mathrm V$. Kolikšna sta tok in napetost? Na napajanju je motnja z amplitudo $10\,\mathrm{mV}$. Koliko je ostane na diodi?

**Podatki:** $U_1 = 3{,}30\,\mathrm V$, $R = 2{,}70\,\mathrm{k\Omega}$, motnja $u_1 = 10\,\mathrm{mV}$, $I_1 = 1{,}00\,\mathrm{mA}$, $U(I_1) = 0{,}650\,\mathrm V$, $U_T = 25{,}69\,\mathrm{mV}$
**Iščemo:** $I$, $U$, motnjo na diodi $u_2$

:::formula
$I = \dfrac{U_1 - U}{R}$, $\quad U = U(I_1) + U_T\ln\dfrac{I}{I_1}$, $\quad r_d = \dfrac{U_T}{I}$
:::

**Rešitev:**

1. Začnemo z $U = 0{,}650\,\mathrm V$: $I = \dfrac{3{,}30 - 0{,}650}{2{,}70} \approx 0{,}981$ (v $\mathrm{mA}$).
2. Popravek: $U = 0{,}650 + 0{,}02569\cdot\ln 0{,}981 \approx 0{,}6495$ (v $\mathrm V$). Tok se na tri mesta ne spremeni več.
3. $r_d = \dfrac{25{,}69}{0{,}981} \approx 26{,}2$ (v $\Omega$).
4. Za motnjo je vezje delilnik: $u_2 = 10\cdot\dfrac{26{,}2}{2700 + 26{,}2} \approx 0{,}096$ (v $\mathrm{mV}$).
5. Odgovor: $0{,}98\,\mathrm{mA}$ in $0{,}65\,\mathrm V$, motnja se zmanjša stokrat. Ker je $0{,}1\,\mathrm{mV} \ll U_T$, je linearni model upravičen.

### Primer 2: napajalnik za črpalko

Infuzijska črpalka potrebuje $0{,}20\,\mathrm A$. Transformator daje $12\,\mathrm V$ efektivno pri $50\,\mathrm{Hz}$, sledi polnovalni mostič. Valovitost naj bo največ $1{,}5\,\mathrm V$. Kolikšen kondenzator je potreben? Kolikšna je najmanjša napetost na bremenu? Katero zaporno napetost mora prenesti vsaka dioda?

**Podatki:** $U_{ef} = 12\,\mathrm V$, $f = 50\,\mathrm{Hz}$, $I_b = 0{,}20\,\mathrm A$, $\Delta U = 1{,}5\,\mathrm V$, $U_d = 0{,}7\,\mathrm V$
**Iščemo:** $C$, najmanjšo napetost, zaporno napetost

:::formula
$U_v = \sqrt2\,U_{ef} - 2U_d$, $\quad C = \dfrac{I_b}{2f\Delta U}$
:::

**Rešitev:**

1. Vrh: $U_v = 1{,}4142\cdot12 - 1{,}4 \approx 15{,}57$ (v $\mathrm V$).
2. $C = \dfrac{0{,}20}{100\cdot1{,}5} \approx 0{,}00133$ (v $\mathrm F$). Izberemo naslednjo standardno vrednost, $1500\,\mathrm{\mu F}$.
3. Z njo je $\Delta U \approx \dfrac{0{,}20}{100\cdot0{,}0015} \approx 1{,}33$ (v $\mathrm V$) in najmanjša napetost $15{,}57 - 1{,}33 = 14{,}24$ (v $\mathrm V$).
4. Ko ena dioda prevaja, je na sosednji, zaprti, vhodna napetost brez enega padca: $16{,}97 - 0{,}7 = 16{,}27$ (v $\mathrm V$).
5. Odgovor: $1500\,\mathrm{\mu F}$, vsaj $14{,}2\,\mathrm V$, diode morajo prenesti $16{,}3\,\mathrm V$. V praksi vzamemo rezervo, ker se omrežna napetost spreminja.

### Primer 3 (izpitna raven): referenca za merilnik

Vhodna napetost niha med $13{,}9$ in $15{,}6\,\mathrm V$. Zenerjeva dioda z $U_Z = 6{,}2\,\mathrm V$ in $r_Z = 7\,\Omega$ naj napaja merilnik, ki jemlje od $0$ do $20\,\mathrm{mA}$. Skozi diodo mora teči vsaj $5\,\mathrm{mA}$. (a) Kolikšen sme biti upor $R$? (b) Kolikšno moč mora prenesti dioda pri $R = 300\,\Omega$? (c) Za koliko se pri stalnem toku bremena spremeni izhod, ko gre vhod z ene meje na drugo? (d) Za koliko se izhod spremeni, če pri stalnem vhodu vključimo polno breme?

**Podatki:** $U_1$ od $13{,}9$ do $15{,}6\,\mathrm V$, $U_Z = 6{,}2\,\mathrm V$, $r_Z = 7\,\Omega$, $I_b$ od $0$ do $20\,\mathrm{mA}$, $I_Z \ge 5\,\mathrm{mA}$
**Iščemo:** največji $R$, moč $P_Z$, spremembi izhoda

:::formula
$U_1 = U_Z + R(I_Z + I_b)$, $\quad P_Z = U_ZI_Z$, $\quad \Delta U_2 = \Delta U_1\dfrac{r_Z}{R + r_Z}$
:::

**Rešitev:**

1. (a) Najslabši primer je najnižji vhod *in* največje breme: $R \le \dfrac{13{,}9 - 6{,}2}{0{,}025} = 308$ (v $\Omega$).
2. (b) Zdaj je najslabši primer obraten, najvišji vhod brez bremena: $I_Z = \dfrac{15{,}6 - 6{,}2}{300} \approx 0{,}0313$ (v $\mathrm A$).
3. $P_Z = 6{,}2\cdot0{,}0313 \approx 0{,}194$ (v $\mathrm W$).
4. (c) $\Delta U_2 = 1{,}7\cdot\dfrac{7}{307} \approx 0{,}039$ (v $\mathrm V$).
5. (d) Po Theveninu ima vezje za spremembe notranjo upornost $\dfrac{300\cdot7}{307} \approx 6{,}84$ (v $\Omega$). Izhod pade za $0{,}020\cdot6{,}84 \approx 0{,}137$ (v $\mathrm V$).
6. Odgovor: največ $308\,\Omega$; $0{,}19\,\mathrm W$; $39\,\mathrm{mV}$; $0{,}14\,\mathrm V$. Referenca bolje prenaša nihanje vhoda kot nihanje bremena. Za natančno merjenje jo zato ločimo z ojačevalnikom.

### Primer 4 – zdaj ti: termometer z začetka

Skozi diodo D teče stalen tok $1{,}00\,\mathrm{mA}$. Kolikšna je napetost pri $5\,\mathrm{^\circ C}$? Reža silicija je $E_g = 1{,}12\,\mathrm{eV}$; njeno odvisnost od temperature in temperaturno odvisnost drugih količin zanemari.

**Podatki:** $T_0 = 298{,}15\,\mathrm K$, $U(T_0) = 0{,}650\,\mathrm V$, $T = 278{,}15\,\mathrm K$, $E_g/e_0 = 1{,}12\,\mathrm V$
**Iščemo:** $U(T)$

:::formula
$I_s \propto n_i^2 \propto T^3\,\mathrm e^{-E_g/(k_BT)}$, $\quad I \approx I_s\,\mathrm e^{e_0U/(k_BT)}$
:::

**Rešitev:**

1. Napaka hitrega sklepa: $I_s$ ni stalen, saj je sorazmeren z $n_i^2$. Ob ohladitvi se močno zmanjša.
2. Tok je zato $I = BT^3\,\mathrm e^{(e_0U - E_g)/(k_BT)}$, kjer je $B$ konstanta diode.
3. Tok je pri obeh temperaturah enak. Izenačimo logaritma in izrazimo $U$:
   $$U(T) = \frac{E_g}{e_0}\left(1 - \frac{T}{T_0}\right) + U(T_0)\,\frac{T}{T_0} - \frac{3k_BT}{e_0}\ln\frac{T}{T_0}$$
4. Naprej sam: vstavi številke. Zadnji člen je $0{,}005\,\mathrm V$.

:::premisli
Dioda ima pri $298{,}15\,\mathrm K$ napetost $0{,}650\,\mathrm V$. Pri $278{,}15\,\mathrm K$ k njej prispevajo trije členi: $1{,}12\,(1 - T/T_0)$, $0{,}650\,T/T_0$ in $0{,}005$, vsi v voltih. Kolikšna je napetost in za koliko se spremeni na kelvin? Kateri člen je hiter sklep spregledal?
---
Razmerje temperatur je $0{,}9329$. Dobimo $0{,}075 + 0{,}606 + 0{,}005 \approx 0{,}687$ V. Napetost ob ohladitvi za 20 K naraste za 37 mV, to je približno 1,8 mV na kelvin. Spregledan je bil predvsem prvi člen, ki izvira iz energijske reže. Običajno navajajo okoli 2 mV na kelvin. Termometer je zato dobro umeriti pri dveh temperaturah.
:::

## Pogoste napake

- **»Dioda začne prevajati natanko pri $0{,}7\,\mathrm V$.«** Praga ni, krivulja je eksponentna. Padec je odvisen od toka: pri $10\,\mathrm{\mu A}$ je naša dioda pri $0{,}53\,\mathrm V$.
- **$U/I$ namesto $\mathrm dU/\mathrm dI$.** Za majhen signal je pomemben naklon. Pri $1\,\mathrm{mA}$ je to $26\,\Omega$, ne $650\,\Omega$.
- **»Temperatura nastopa le v eksponentu $U/U_T$.«** Močneje deluje prek $I_s$, zato napetost pri stalnem toku s segrevanjem *pada*.
- **En padec v mostiču.** Tok gre skozi dve diodi zaporedoma.
- **Zenerjeva dioda brez upora.** Tok v preboju omejuje le zunanje vezje.

## Povzetek

- **Spoj p-n** ima osiromašeno plast in vgrajeno napetost $U_0$, ki je voltmeter ne pokaže.
- **Shockleyjeva enačba:**

$$I = I_s\left(\mathrm e^{U/U_T} - 1\right), \qquad U_T = \frac{k_BT}{e_0}$$

- Desetkrat večji tok pomeni pri sobni temperaturi približno $59\,\mathrm{mV}$ več.
- **Diferencialna upornost:** $r_d \approx \dfrac{U_T}{I}$, za signale, mnogo manjše od $U_T$.
- **Temperatura:** $I_s \propto n_i^2$, zato pri stalnem toku napetost silicijeve diode pada za približno $2\,\mathrm{mV/K}$.
- **Polnovalni usmernik** s kondenzatorjem ima valovitost

$$\Delta U \approx \frac{I_b}{2fC}$$

- **Zenerjeva dioda** v preboju drži skoraj stalno napetost; spremembe zmanjša delilnik $\dfrac{r_Z}{R + r_Z}$.

## Za izpit

Znati moraš povedati:

- nastanek osiromašene plasti in izpeljavo vgrajene napetosti;
- Shockleyjevo enačbo s štirimi predpostavkami in zakaj je $I_s \propto n_i^2$;
- izpeljavo $r_d$ in pogoj za majhen signal;
- delovanje polvalnega in polnovalnega usmernika ter oceno valovitosti;
- oba mehanizma preboja in stabilizator z Zenerjevo diodo;
- zakaj napetost diode pri stalnem toku s temperaturo pada.

### Naloga 1

Z diodo pri $25{,}0\,\mathrm{^\circ C}$ želiš izmeriti Boltzmannovo konstanto. Izmeriš tri točke (podatki so izmišljeni): $1{,}00\,\mathrm{\mu A}$ pri $0{,}4725\,\mathrm V$; $100\,\mathrm{\mu A}$ pri $0{,}5908\,\mathrm V$ in $50{,}0\,\mathrm{mA}$ pri $0{,}7905\,\mathrm V$. (a) Iz prvih dveh določi $k_B$, če poznaš $e_0 = 1{,}6022\cdot10^{-19}\,\mathrm C$. (b) Vsako napetost poznaš na $0{,}2\,\mathrm{mV}$, temperaturo na $0{,}5\,\mathrm K$, napaki tokov sta zanemarljivi. Kolikšna je negotovost? (c) Tretja točka ne leži na isti premici v pologaritemskem grafu. Pripiši odstopanje zaporedni upornosti $R_s$ in jo izračunaj. (d) Zakaj $k_B$ ne računaš iz druge in tretje točke?

**Rešitev:**

1. (a) Pri $I \gg I_s$ je $U = U_T\ln\frac{I}{I_s}$. Razlika dveh točk je $U_T\ln\frac{I_2}{I_1}$, torej $U_T = \dfrac{0{,}5908 - 0{,}4725}{\ln 100} \approx 0{,}02569$ (v $\mathrm V$).
2. $k_B = \dfrac{e_0U_T}{T} = \dfrac{1{,}6022\cdot10^{-19}\cdot0{,}02569}{298{,}15} \approx 1{,}380\cdot10^{-23}$ (v $\mathrm{J/K}$).
3. (b) Razlika napetosti je $118{,}3\,\mathrm{mV}$ z napako $0{,}2\cdot\sqrt2 \approx 0{,}28$ (v $\mathrm{mV}$), to je $0{,}24\,\%$. Temperatura prispeva $\frac{0{,}5}{298} \approx 0{,}17\,\%$. Skupaj $\sqrt{0{,}24^2 + 0{,}17^2} \approx 0{,}29$ (v odstotkih).
4. (c) Brez upornosti bi bilo $U = 0{,}5908 + 0{,}02569\cdot\ln 500 \approx 0{,}7505$ (v $\mathrm V$). Presežek $0{,}0400\,\mathrm V$ je $R_sI$, zato $R_s = \dfrac{0{,}0400}{0{,}0500} \approx 0{,}80$ (v $\Omega$).
5. (d) Padec na $R_s$ bi štel k naklonu. Dobil bi $U_T = \dfrac{0{,}7905 - 0{,}5908}{\ln 500} \approx 0{,}0321$ (v $\mathrm V$), kar je $25\,\%$ preveč. Velik tok poleg tega diodo segreje.
6. Odgovor: $k_B = (1{,}380 \pm 0{,}004)\cdot10^{-23}\,\mathrm{J/K}$, $R_s \approx 0{,}8\,\Omega$. Prej je treba preveriti, da je graf $\ln I$ proti $U$ res premica z naklonom $1/U_T$ (glej *Bolj natančno*).

### Naloga 2

V napajalniku iz Primera 2 je $C = 1500\,\mathrm{\mu F}$. Oceni, kako dolgo v vsaki polovici periode diode prevajajo in kolikšen je povprečni tok skoznje v tem času. Padca na diodah naj bosta stalna, tok bremena stalen, $0{,}20\,\mathrm A$. Vzemi, da prevajanje preneha na vrhu napetosti. Nato oceno valovitosti popravi.

**Rešitev:**

1. Diode začnejo prevajati, ko vhod, zmanjšan za padca, doseže napetost kondenzatorja. Čas merimo od vrha: $16{,}97\cos\omega t - 1{,}4 = 15{,}57 - \Delta U$.
2. Torej je $\cos\omega t = 1 - \dfrac{\Delta U}{16{,}97}$. Za začetek vzamemo $\Delta U = 1{,}33\,\mathrm V$: $\omega t = \arccos 0{,}9216 \approx 0{,}399$.
3. Pri $\omega = 314{,}16\,\mathrm{s^{-1}}$ je $t \approx 1{,}27\,\mathrm{ms}$.
4. Kondenzator se torej prazni le $10 - 1{,}27 = 8{,}73$ (v $\mathrm{ms}$): $\Delta U = \dfrac{0{,}20\cdot0{,}00873}{0{,}0015} \approx 1{,}16$ (v $\mathrm V$).
5. Še en krog da $t \approx 1{,}19\,\mathrm{ms}$ in $\Delta U \approx 1{,}17\,\mathrm V$. Naprej se zaokroženi vrednosti ne spreminjata.
6. Naboj za breme v $10\,\mathrm{ms}$ mora priteči v $1{,}19\,\mathrm{ms}$: $0{,}20\cdot\dfrac{10}{1{,}19} \approx 1{,}68$ (v $\mathrm A$).
7. Odgovor: diode prevajajo $1{,}2\,\mathrm{ms}$, v povprečju $1{,}7\,\mathrm A$, osemkrat toliko kot breme. Valovitost je $1{,}2\,\mathrm V$ in ne $1{,}33\,\mathrm V$.

### Naloga 3

a) Izpelji vgrajeno napetost spoja p-n. b) Navedi predpostavke Shockleyjeve enačbe. Katera odpove pri zelo velikem toku in kako se to pokaže na grafu $\ln I$ proti $U$? c) Utemelji, ali drži: »Dve enaki diodi vzporedno z istim skupnim tokom imata pol manjšo napetost kot ena sama.«

**Rešitev:**

1. a) V ravnovesju je razmerje gostot elektronov na obeh straneh $\frac{N_D}{n_i^2/N_A} = \mathrm e^{e_0U_0/(k_BT)}$. Logaritem da $U_0 = \frac{k_BT}{e_0}\ln\frac{N_AN_D}{n_i^2}$.
2. b) Predpostavke so v razlagi. Pri velikem toku odpove prva, pogosto tudi druga. Del napetosti je na polprevodniku in priključkih, zato se premica ukrivi in leži pod podaljškom.
3. c) Ne drži. Skozi vsako teče polovica toka. Napetost se zmanjša le za $U_T\ln 2 \approx 18\,\mathrm{mV}$, če sta diodi na isti temperaturi. Polovična napetost bi pomenila skoraj ničelni tok.

## Drugače: Korak za korakom s številkami

Kako hitro najdemo delovno točko, če začnemo slabo? Ista dioda D, $3{,}30\,\mathrm V$ in $2{,}70\,\mathrm{k\Omega}$. Začnimo z $U = 0$.

| krog | $I$ (mA) | novi $U$ (V) |
|---|---|---|
| $1$ | $1{,}222$ | $0{,}6552$ |
| $2$ | $0{,}9796$ | $0{,}6495$ |
| $3$ | $0{,}9817$ | $0{,}6495$ |

1. Iz napetosti izračunamo tok: $I = \dfrac{3{,}30 - 0}{2{,}70} \approx 1{,}222$ (v $\mathrm{mA}$).
2. Iz toka izračunamo napetost: $U = 0{,}650 + 0{,}02569\cdot\ln 1{,}222 \approx 0{,}6552$ (v $\mathrm V$).
3. Napaka $0{,}65\,\mathrm V$ se je v enem krogu zmanjšala na $6\,\mathrm{mV}$.
4. Vsak naslednji krog napako zmanjša približno za faktor $\frac{r_d}{R} \approx 0{,}01$.

Obratni vrstni red, iz ugibane napetosti tok po eksponentni enačbi, tu odpove: že $60\,\mathrm{mV}$ napake pomeni desetkrat napačen tok.

## Drugače: Bolj natančno

**Idealnostni faktor.** Nastajanje in združevanje parov v osiromašeni plasti doda tok, ki ga Shockleyjeva enačba ne vsebuje. Opazen je pri majhnih tokovih. Karakteristiko zato pogosto opišemo z

$$I = I_s\left(\mathrm e^{U/(NU_T)} - 1\right)$$

kjer je $N$ idealnostni faktor, v idealni diodi $1$. Iz naklona v Nalogi 1 dobimo zmnožek $Nk_BT$. Dioda meri $k_B$ le, če je v izbranem območju toka $N = 1$.

**Vgrajena napetost in Fermijeva energija.** Pred stikom ima tip n Fermijevo energijo višje kot tip p. V ravnovesju se izenačita. Pasovi se na stiku ukrivijo prav za prejšnjo razliko, $e_0U_0$. Zato je v nedegeneriranem polprevodniku $e_0U_0$ manjša od reže.

**Temperatura in preboj.** Zenerjev pojav s segrevanjem nastopi pri nižji napetosti, plazovita ionizacija pri višji. Dioda s $5{,}6\,\mathrm V$ ima spremembo približno $+2\,\mathrm{mV/K}$, navadna dioda v prevodni smeri $-2\,\mathrm{mV/K}$. Zaporedno vezani dasta okoli $6{,}2\,\mathrm V$, skoraj neodvisno od temperature.

## Drugače: Uporaba v stroki

**Pulzni oksimeter.** Skozi prst pošilja rdečo in infrardečo svetlobo in z detektorjem meri, koliko je pride skozi. Hemoglobin svetlobo absorbira različno glede na to, koliko kisika nosi. Primerjava obeh svetlob da nasičenost krvi s kisikom.

**Dioda kot svetilo in kot detektor.** V prevodni smeri se elektroni in vrzeli združujejo; v primerni snovi pri tem nastane svetloba. V zaporni smeri jo lahko zaznavamo: vpadla svetloba ustvarja pare in tok je sorazmeren z močjo svetlobe. Podrobnosti so v lekciji *Detektorji svetlobe*.

## Preveri se

? Katera trditev velja za diodo po Shockleyjevi enačbi pri stalni temperaturi in $U \gg U_T$?
- Tok je sorazmeren z napetostjo.
~ To je Ohmov zakon. Pri diodi je tok eksponentna funkcija napetosti.
+ Če se tok poveča desetkrat, se napetost poveča za stalen korak.
- Pod $0{,}7\,\mathrm V$ je tok natanko nič.
~ Praga ni. Tok je majhen, a pri 0,53 V je v naši diodi že 10 µA.
- V prevodni smeri je tok približno enak $I_s$.
~ To velja v zaporni smeri, tam je tok približno −I_s.
> $U = U_T\ln\frac{I}{I_s}$, zato množenje toka z $10$ prišteje $U_T\ln 10 \approx 59\,\mathrm{mV}$ pri $25\,\mathrm{^\circ C}$.

? Iz grafa (izmišljeni podatki) določi zaporedno upornost diode v ohmih. Polna črta je meritev, črtkana podaljšek začetne premice.
:::risba graf
opis: Napetost na diodi v odvisnosti od logaritma toka. Črtkana premica gre pri 1 miliamperu skozi 0,60 volta, pri 10 miliamperih skozi 0,66 in pri 100 miliamperih skozi 0,72 volta. Polna krivulja se pri majhnih tokovih z njo ujema, pri 100 miliamperih pa je pri 0,92 volta.
x: -2 .. 2 | 1 | tok (mA)
y: 0,4 .. 1 | 0,1 | U (V)
oznake: ne
oznakax: -2 | 0,01
oznakax: -1 | 0,1
oznakax: 0 | 1
oznakax: 1 | 10
oznakax: 2 | 100
oznakay: 0,4 | 0,4
oznakay: 0,6 | 0,6
oznakay: 0,8 | 0,8
oznakay: 1 | 1
f: 0,6+0,06*x | siva črtkano
f: 0,6+0,06*x+0,002*10^x | modra debelo
točka: 2; 0,92 | 0,92 | levo | modra
točka: 2; 0,72 | | desno | siva
napis: 1,7; 0,63 | 0,72 | sredina
:::
= 2,0 Ω | 0,1
~ 9,2 | To je skupna napetost, deljena s tokom. Upošteval naj bi le odstopanje od premice.
~ 7,2 | To je napetost samega spoja, deljena s tokom.
~ 0,26 | To je diferencialna upornost spoja pri 100 mA, ne zaporedna upornost.
> Odstopanje je $0{,}92 - 0{,}72 = 0{,}20$ (v $\mathrm V$) pri $0{,}100\,\mathrm A$, torej $2{,}0\,\Omega$.

? Oceni diferencialno upornost diode pri toku $0{,}50\,\mathrm{mA}$ in sobni temperaturi, v ohmih. Vzemi $U_T = 25{,}7\,\mathrm{mV}$ in idealno diodo.
= 51 Ω | 3
~ 1300 | To je razmerje U/I. Za majhen signal šteje naklon krivulje.
~ 26 | To velja pri 1 mA. Pri polovičnem toku je upornost dvakrat večja.
~ 0,051 | Tok moraš vstaviti v amperih ali napetost in tok oba v tisočinkah.
> $r_d = \dfrac{U_T}{I} = \dfrac{25{,}7}{0{,}50} \approx 51$ (v $\Omega$).

? Skozi silicijevo diodo teče stalen tok. Napetost na njej se je zmanjšala za $20\,\mathrm{mV}$. Kaj se je najverjetneje zgodilo?
- Dioda se je ohladila za približno $10$ kelvinov.
~ Predznak je obraten: ob ohladitvi se I_s zmanjša in za isti tok je potrebna večja napetost.
+ Dioda se je segrela za približno $10$ kelvinov.
- Dioda se je segrela za približno $0{,}8$ kelvina, ker je $k_B/e_0 = 0{,}086\,\mathrm{mV/K}$.
~ S tem količnikom ne dobiš ne velikosti ne predznaka. Pozabil si, da je od temperature odvisen tudi I_s.
- Dioda je v preboju.
~ Preboj nastopi v zaporni smeri pri mnogo večji napetosti.
> Sprememba je približno $-2\,\mathrm{mV/K}$, torej $\frac{-20}{-2} = 10$ (v $\mathrm K$).

? Napajalnik s polnovalnim usmernikom in kondenzatorjem ima ob stalnem bremenu valovitost $0{,}6\,\mathrm V$. Ena od štirih diod mostiča se prekine. Kaj pričakuješ?
- Nič, ker ostanejo še tri diode.
~ V eni polovici periode tok potrebuje prav prekinjeno diodo in njeno zaporedno partnerko.
- Izhodna napetost je nič, ker je krog prekinjen.
~ Druga polovica periode še vedno teče skozi nedotaknjeni par diod.
- Izhodna napetost se razpolovi, valovitost ostane enaka.
~ Vrh napetosti se skoraj ne spremeni. Spremeni se čas med polnjenji.
+ Vrh ostane skoraj enak, valovitost pa se poveča na približno $1{,}2\,\mathrm V$.
> Vezje postane polvalni usmernik: kondenzator se polni enkrat na periodo namesto dvakrat, zato se prazni dvakrat dlje.

:::simboli
I | tok skozi diodo | I = I_s\left(\mathrm e^{U/U_T} - 1\right) | A
I_s | nasičeni tok | | A
I_1, I_2 | tok v znani oziroma merjeni točki | | A
U | napetost na diodi | U = U_T\ln\left(\frac{I}{I_s} + 1\right) | V
U_T | termična napetost | U_T = \frac{k_BT}{e_0} | V
U_0 | vgrajena napetost | U_0 = \frac{k_BT}{e_0}\ln\frac{N_AN_D}{n_i^2} | V
U_1 | napetost vira | | V
u_1, u_2 | amplituda motnje na viru, na diodi | | V
\Delta U_1, \Delta U_2 | sprememba vhoda, izhoda | | V
U_v | vrh usmerjene napetosti | U_v = \sqrt2\,U_{ef} - 2U_d | V
U_{ef} | efektivna vhodna napetost | | V
U_d | padec na prevodni diodi | | V
\Delta U | valovitost | \Delta U \approx \frac{I_b}{2fC} | V
U_Z | prebojna napetost Zenerjeve diode | | V
I_Z | tok skozi Zenerjevo diodo | | A
P_Z | moč na Zenerjevi diodi | P_Z = U_ZI_Z | W
r_Z | diferencialna upornost v preboju | | \Omega
r_d | diferencialna upornost diode | r_d = \frac{U_T}{I} | \Omega
R, R_s | upornost upora, zaporedna upornost diode | | \Omega
I_b | tok bremena | | A
C | kapacitivnost gladilnega kondenzatorja | | F
f | frekvenca omrežja | | Hz
\omega | krožna frekvenca | \omega = 2\pi f | s^{-1}
t | čas | | s
k_B | Boltzmannova konstanta | | J/K
e_0 | osnovni naboj | | C
T, T_0 | temperatura, temperatura umeritve | | K
E_g | energijska reža | | J
\varphi | električni potencial | | V
n_i | gostota nosilcev v čistem polprevodniku | | m^{-3}
N_A, N_D | gostota akceptorjev, donorjev | | m^{-3}
\Delta n | presežek elektronov ob robu plasti | | m^{-3}
D_n, D_p | difuzijska konstanta elektronov, vrzeli | | m^2/s
L_n, L_p | difuzijska razdalja elektronov, vrzeli | | m
S | presek diode | | m^2
B | konstanta diode v $I_s \propto T^3$ | | A/K^3
N | idealnostni faktor | | –
e | osnova naravnih logaritmov | | –
d | znak za diferencial | |
:::

<<RACUN
vrednost: 8.617333*10^(-5)*298.15*1000 | 25.6926
vrednost: 25.6926*ln(10) | 59.159
vrednost: 0.65*278.15/298.15 | 0.60640
vrednost: 0.650+0.0256926*ln(0.01) | 0.53168
vrednost: 0.650+0.0256926*ln(10) | 0.70916
vrednost: 10^(-3)/exp(0.65/0.0256926)*10^14 | 1.0297
vrednost: 0.025852*ln(10^33/10^20) | 0.77384
vrednost: (3.3-0.65)/2.7 | 0.98148
vrednost: 25.69/0.9817 | 26.169
vrednost: 10*26.17/2726.17 | 0.095996
vrednost: 12*sqrt(2)-1.4 | 15.5706
vrednost: 0.2/(100*1.5) | 0.0013333
vrednost: 0.2/(100*0.0015) | 1.33333
vrednost: (13.9-6.2)/0.025 | 308
vrednost: (15.6-6.2)/300*6.2 | 0.194267
vrednost: 1.7*7/307 | 0.038762
vrednost: 0.02*300*7/307 | 0.13681
vrednost: 1.12*(1-278.15/298.15)+0.65*278.15/298.15-3*8.617333*10^(-5)*278.15*ln(278.15/298.15) | 0.686521
vrednost: (0.5908-0.4725)/ln(100) | 0.0256885
vrednost: 1.6022*10^(-19)*0.0256885/298.15*10^23 | 1.38045
vrednost: sqrt((0.2*sqrt(2)/118.3)^2+(0.5/298.15)^2) | 0.0029204
vrednost: (0.7905-0.5908-0.0256885*ln(500))/0.05 | 0.8011
vrednost: (0.7905-0.5908)/ln(500) | 0.032134
vrednost: acos(1-1.3333/16.97)/(2*pi*50)*1000 | 1.2702
vrednost: 0.2*0.00873/0.0015 | 1.164
vrednost: acos(1-1.1745/16.97)/(2*pi*50)*1000 | 1.1912
vrednost: 0.2*10/1.19 | 1.6807
vrednost: 25.69*ln(2) | 17.807
vrednost: 0.650+0.02569*ln(1.2222) | 0.655155
vrednost: 25.7/0.5 | 51.4
odvod: a*(exp(x/b)-1) | x | a*exp(x/b)/b
>>
