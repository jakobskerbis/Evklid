---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Skladatelji so dolgo pisali tempo le z besedami, na primer *Allegro* (hitro) ali *Adagio* (počasi). Vsak glasbenik si jih je razlagal po svoje. Ista skladba je zato v enem mestu zvenela hitreje kot v drugem.

V začetku 19. stoletja je Johann Nepomuk Mälzel izdelal in prodajal **metronom**: napravo, ki enakomerno tiktaka. Beethoven je bil med prvimi skladatelji, ki so v note zapisali število udarcev na minuto. Srce metronoma je nihalo z utežjo, ki jo lahko premikaš po palici in s tem nastaviš tempo.

Ideja je starejša. Galileo Galilei je opazil, da nihalo pri majhnih odmikih za en nihaj potrebuje enako dolgo, ne glede na to, kako daleč ga odmakneš. Kasneje je Christiaan Huygens na tem zgradil prvo natančno nihalno uro.

Kaj torej določa, kako hitro nekaj niha? Odgovor potrebuješ za metronom, za uro, za strune in glasbene vilice, pa tudi za razumevanje zvoka in valovanja v naslednjih lekcijah.

## Razlaga

**1. En primer do konca.** Utež z maso $0{,}4\,\mathrm{kg}$ obesimo na vzmet s koeficientom $k = 40\,\mathrm{N/m}$. Utež obvisi v **ravnovesni legi**, kjer se teža in sila vzmeti izenačita. Potegnemo jo $5\,\mathrm{cm}$ navzdol in spustimo. Utež niha gor in dol okoli ravnovesne lege.

Opis nihanja potrebuje nekaj izrazov:

- **odmik** $x$ je oddaljenost od ravnovesne lege;
- **amplituda** $x_0$ je največji odmik, tu $5\,\mathrm{cm}$;
- **nihajni čas** $t_0$ je čas enega celega nihaja, od spodnje lege do zgornje in nazaj;
- **frekvenca** $\nu = \dfrac{1}{t_0}$ pove, koliko nihajev naredi v sekundi.

S štoparico izmerimo $10$ nihajev v $6{,}3\,\mathrm{s}$. En nihaj torej traja $t_0 = 0{,}63\,\mathrm{s}$, frekvenca je približno $1{,}6\,\mathrm{Hz}$.

Zakaj se utež vrača? Ko jo odmakneš iz ravnovesne lege, se sila vzmeti in teža ne izenačita več. Njuna rezultanta vedno kaže proti ravnovesni legi in je sorazmerna z odmikom: $F = k x$. Zato odmik merimo od ravnovesne lege.

| Lega uteži | Rezultanta sil | Hitrost |
|---|---|---|
| spodaj, $5\,\mathrm{cm}$ | $2\,\mathrm{N}$ gor | $0$ |
| ravnovesna, $x = 0$ | $0$ | največja |
| zgoraj, $5\,\mathrm{cm}$ | $2\,\mathrm{N}$ dol | $0$ |

V skrajni legi je sila največja, hitrost pa nič. Skozi ravnovesno lego utež šine z največjo hitrostjo, ker jo je sila do tja ves čas pospeševala.

**2. Spreminjamo en podatek naenkrat.** Utež zamenjamo z dvakrat težjo, $0{,}8\,\mathrm{kg}$. Izmerimo $t_0 = 0{,}89\,\mathrm{s}$. Nihajni čas se ni podvojil, povečal se je približno $1{,}41$-krat, to je $\sqrt{2}$-krat. Trša vzmet (večji $k$) pa nihajni čas skrajša.

:::premisli
Utež spet obesimo na prvo vzmet, a jo tokrat potegnemo $10\,\mathrm{cm}$ navzdol. Napovej: ali bo nihajni čas daljši, krajši ali enak?
---
Enak. Pri dvakrat večjem odmiku je sila dvakrat večja, zato utež dvakrat daljšo pot prepotuje z dvakrat večjo hitrostjo. Čas nihaja se ne spremeni. Zato metronom tiktaka enakomerno, tudi ko nihanje počasi pojema.
:::

**3. Posplošitev.** Iz takih meritev (in iz Newtonovega zakona) dobimo nihajni čas nihala na vzmeti:

$$t_0 = 2\pi\sqrt{\frac{m}{k}}$$

Preverimo na našem primeru: $t_0 = 2\pi\sqrt{\dfrac{0{,}4}{40}} \approx 0{,}628\,\mathrm{s}$, kar se ujema z meritvijo. Masa je v števcu: težja utež niha počasneje. Koeficient vzmeti je v imenovalcu: trša vzmet niha hitreje. Amplitude v enačbi ni.

Graf odmika v odvisnosti od časa je kosinusna krivulja. Takemu nihanju pravimo **harmonično nihanje**.

:::risba graf
opis: Graf odmika x v centimetrih v odvisnosti od časa t v sekundah za utež na vzmeti s k = 40 N/m in amplitudo 5 cm. Krivulja je kosinusna, začne pri 5 cm. V aplikaciji maso spreminjaš z drsnikom; izbrano je m = {m} kg.
x: 0 .. 2 | 0,5 | t [s]
y: -6 .. 6 | 2 | x [cm]
drsnik: m | 0,1 .. 1,6 | 0,1 | 0,4 | masa uteži v kg
f: 5*cos(x*sqrt(40/m)) | modra
podnapis: Utež z maso m = {m} kg na vzmeti s k = 40 N/m
:::

Premakni drsnik na $1{,}6\,\mathrm{kg}$, to je štirikrat več kot $0{,}4\,\mathrm{kg}$. Nihajev v dveh sekundah je pol manj: štirikratna masa pomeni dvakrat daljši nihajni čas.

**4. Matematično nihalo.** Majhna utež na dolgi, lahki vrvici je **matematično nihalo**. Tu uteži ne vleče nazaj vzmet, ampak komponenta teže, ki kaže vzdolž loka proti najnižji legi. Pri majhnih odmikih (do okoli $10°$) velja:

$$t_0 = 2\pi\sqrt{\frac{l}{g}}$$

Tu je $l$ dolžina nihala, $g = 9{,}81\,\mathrm{m/s^2}$ pa težni pospešek. Mase v enačbi ni. Nihalo z dolžino $1\,\mathrm{m}$ ima nihajni čas okoli $2{,}0\,\mathrm{s}$, zato vsako sekundo preide iz ene skrajne lege v drugo.

:::premisli
Pri nihalu na vzmeti težja utež niha počasneje, pri matematičnem nihalu pa masa ne vpliva. Zakaj je razlika?
---
Pri vzmeti je sila, ki vleče nazaj, odvisna le od vzmeti ($F = kx$); težjo utež enaka sila pospeši manj. Pri matematičnem nihalu silo, ki vleče nazaj, da teža. Dvakrat težja utež ima dvakrat večjo težo, a tudi dvakrat večjo maso, ki jo mora ta sila pospeševati, zato ostane pospešek enak.
:::

**5. Energija.** Ko utež potegneš v skrajno lego, opraviš delo. Vzmet ga shrani kot **prožnostno energijo**. Pri spustu se ta pretvarja v **kinetično energijo**. V ravnovesni legi je vsa energija kinetična, v drugi skrajni legi spet vsa prožnostna. Brez trenja je celotna energija stalna:

$$W = \frac{1}{2} k x_0^2$$

To je prožnostna energija v skrajni legi. Ista energija je v ravnovesni legi vsa kinetična:

$$W = \frac{1}{2} m v_0^2$$

Tu je $v_0$ največja hitrost, ki jo ima utež v ravnovesni legi. Za naš primer je $W = 0{,}05\,\mathrm{J}$ in $v_0 = 0{,}5\,\mathrm{m/s}$. Pri viseči uteži je v $W$ že upoštevana tudi teža, ker odmik merimo od ravnovesne lege. Pri matematičnem nihalu se na enak način pretakata potencialna in kinetična energija.

**Energija nitnega nihala.** Pri nitnem (matematičnem) nihalu je potencialna energija težnostna. Ko utež odmakneš za kot $\varphi_0$, se dvigne nad najnižjo lego za višino

$$h = l(1 - \cos\varphi_0)$$

V skrajni legi je energija nihanja $W = mgh$, vsa potencialna. V najnižji legi je vsa kinetična. Iz enačbe $mgh = \dfrac{1}{2} m v_0^2$ se masa pokrajša:

$$v_0 = \sqrt{2gh}$$

Ta račun velja pri vsakem odmiku, ne le pri majhnem.

V resnici trenje in upor zraka energijo počasi odvzemata. Amplituda se manjša, nihanje je **dušeno**. Zvok glasbenih vilic zato pojema. Metronom pa dobiva energijo iz navite vzmeti, zato tiktaka naprej.

**6. Odmik, hitrost in pospešek s časom.** Za račun potrebuješ **krožno frekvenco** $\omega = \dfrac{2\pi}{t_0}$. Na maturitetni prilogi so zveze zapisane takole:

$$x = x_0 \sin\omega t$$

$$v = \omega x_0 \cos\omega t$$

$$a = -\omega^2 x_0 \sin\omega t$$

Kot $\omega t$ je v radianih, zato računalo nastavi na RAD. Zapis s sinusom velja, ko čas štejemo od trenutka, ko gre utež skozi ravnovesno lego v pozitivni smeri. Graf v točki 3 je kosinusni, $x = x_0 \cos\omega t$, ker smo tam čas šteli od skrajne lege. Oba zapisa opisujeta isto nihanje, razlikuje se le začetek štetja časa. Na maturi računaj z obliko s priloge, razen če naloga pove, da je utež ob $t = 0$ v skrajni legi.

:::risba graf
opis: Grafi odmika, hitrosti in pospeška za eno nihanje, vsak deljen s svojo največjo vrednostjo, za utež z ω = 10 na sekundo, nihajni čas 0,63 s. Odmik x/x₀ je sinus in začne pri 0 navzgor. Hitrost v/v₀ je kosinus in začne pri 1, za četrt nihaja pred odmikom. Pospešek a/a₀ je zrcalna slika odmika: začne pri 0 navzdol.
x: 0 .. 1,3 | 0,2 | t [s]
y: -1,4 .. 1,4 | 0,5 | delež največje vrednosti
f: sin(10*x) | modra | 0 .. 1,3
f: cos(10*x) | oranžna črtkano | 0 .. 1,3
f: -sin(10*x) | rdeča debelo | 0 .. 1,3
napis: 0,16; 1 | x/x₀ | nad | modra
napis: 0,02; 1 | v/v₀ | nad desno | oranžna
napis: 0,16; -1 | a/a₀ | pod | rdeča
podnapis: Modro odmik, oranžno črtkano hitrost, rdeče debelo pospešek
:::

Največja hitrost je $v_0 = \omega x_0$, največji pospešek $a_0 = \omega^2 x_0$. Z grafov razbereš:

- v skrajni legi je hitrost nič, pospešek pa največji in kaže proti ravnovesni legi;
- v ravnovesni legi je hitrost največja, pospešek pa nič;
- graf hitrosti je za četrt nihaja pred grafom odmika, graf pospeška je zrcalna slika grafa odmika: $a = -\omega^2 x$.

**Od kod $\omega^2 = \dfrac{k}{m}$.** Če upoštevamo smer, je rezultanta sil $F = -kx$: minus pove, da kaže proti ravnovesni legi. Newtonov zakon da enačbo $ma = -kx$. Vanjo vstavimo $a = -\omega^2 x$ in dobimo enačbo $m\omega^2 x = kx$. Odmik se pokrajša in ostane:

$$\omega^2 = \frac{k}{m}$$

Ker je $t_0 = \dfrac{2\pi}{\omega}$, od tod sledi $t_0 = 2\pi\sqrt{\dfrac{m}{k}}$ iz točke 3. Za utež iz točke 1 je $\omega = 10\,\mathrm{s^{-1}}$.

## Rešeni primeri

### Primer 1: utež na vrvici kot metronom

Učitelj glasbe obesi majhno utež na vrvico dolžine $80\,\mathrm{cm}$ in jo rahlo odmakne. Kolikšen je nihajni čas in kolikšna frekvenca?

**Podatki:** $l = 80\,\mathrm{cm}$, $g = 9{,}81\,\mathrm{m/s^2}$, majhen odmik
**Iščemo:** nihajni čas $t_0$ in frekvenco $\nu$

:::formula
$t_0 = 2\pi\sqrt{\dfrac{l}{g}}$, nato $\nu = \dfrac{1}{t_0}$
:::

**Rešitev:**

1. Dolžino pretvorimo v metre, da se enote ujemajo z $g$: $l = 0{,}8\,\mathrm{m}$.
2. $t_0 = 2\pi\sqrt{\dfrac{0{,}8\,\mathrm{m}}{9{,}81\,\mathrm{m/s^2}}} \approx 1{,}79\,\mathrm{s}$.
3. $\nu = \dfrac{1}{1{,}79\,\mathrm{s}} \approx 0{,}56\,\mathrm{Hz}$.
4. Odgovor: nihalo naredi en nihaj v $1{,}79\,\mathrm{s}$, frekvenca je $0{,}56\,\mathrm{Hz}$.

### Primer 2: energija uteži na vzmeti

Utež z maso $0{,}25\,\mathrm{kg}$ niha na vzmeti s koeficientom $100\,\mathrm{N/m}$ z amplitudo $4\,\mathrm{cm}$. Kolikšna je energija nihanja in kolikšna je največja hitrost uteži?

**Podatki:** $m = 0{,}25\,\mathrm{kg}$, $k = 100\,\mathrm{N/m}$, $x_0 = 4\,\mathrm{cm}$
**Iščemo:** energijo $W$ in največjo hitrost $v_0$

:::formula
$W = \dfrac{1}{2} k x_0^2$, nato iz $W = \dfrac{1}{2} m v_0^2$ izrazimo $v_0 = \sqrt{\dfrac{2W}{m}}$
:::

**Rešitev:**

1. Amplituda v metrih: $x_0 = 0{,}04\,\mathrm{m}$.
2. V skrajni legi je vsa energija prožnostna: $W = \dfrac{1}{2} \cdot 100\,\mathrm{N/m} \cdot (0{,}04\,\mathrm{m})^2 = 0{,}08\,\mathrm{J}$.
3. V ravnovesni legi je vsa energija kinetična: $v_0 = \sqrt{\dfrac{2 \cdot 0{,}08\,\mathrm{J}}{0{,}25\,\mathrm{kg}}} = 0{,}8\,\mathrm{m/s}$.
4. Odgovor: energija nihanja je $0{,}08\,\mathrm{J}$, utež skozi ravnovesno lego šine s hitrostjo $0{,}8\,\mathrm{m/s}$.

### Primer 3: dolžina nihala za izbrani tempo

Za vajo bobnarja želimo preprost metronom z matematičnim nihalom. Udarec naj se sliši vsakič, ko je utež v skrajni legi. Kako dolgo mora biti nihalo za tempo $120$ udarcev na minuto?

**Podatki:** $120$ udarcev v $60\,\mathrm{s}$, udarec v vsaki skrajni legi, $g = 9{,}81\,\mathrm{m/s^2}$
**Iščemo:** dolžino nihala $l$

:::formula
iz $t_0 = 2\pi\sqrt{\dfrac{l}{g}}$ izrazimo $l = \dfrac{g\, t_0^2}{4\pi^2}$
:::

**Rešitev:**

1. Dva udarca na sekundo pomenita $0{,}5\,\mathrm{s}$ med udarcema.
2. Med dvema udarcema utež preide iz ene skrajne lege v drugo, to je pol nihaja. Cel nihaj traja dvakrat dlje: $t_0 = 1\,\mathrm{s}$.
3. Enačbo kvadriramo in izrazimo $l$: $l = \dfrac{g\, t_0^2}{4\pi^2}$.
4. Vstavi podatke sam, nato preveri:

:::premisli
Kolikšna je dolžina $l$? Kako bi jo moral spremeniti za dvakrat počasnejši tempo, $60$ udarcev na minuto?
---
$l = \dfrac{9{,}81\,\mathrm{m/s^2} \cdot (1\,\mathrm{s})^2}{4\pi^2} \approx 0{,}248\,\mathrm{m}$, torej okoli $25\,\mathrm{cm}$. Za dvakrat počasnejši tempo mora biti nihajni čas dvakrat daljši, dolžina pa štirikrat večja: okoli $0{,}99\,\mathrm{m}$.
:::

### Primer 4: odmik, hitrost in pospešek ob danem času

Utež z maso $0{,}4\,\mathrm{kg}$ niha na vzmeti s koeficientom $40\,\mathrm{N/m}$ z amplitudo $5\,\mathrm{cm}$. Ob $t = 0$ gre skozi ravnovesno lego navzgor (pozitivna smer). Kolikšni so odmik, hitrost in pospešek ob $t = 0{,}2\,\mathrm{s}$?

**Podatki:** $m = 0{,}4\,\mathrm{kg}$, $k = 40\,\mathrm{N/m}$, $x_0 = 5\,\mathrm{cm}$, $t = 0{,}2\,\mathrm{s}$, ob $t = 0$ ravnovesna lega
**Iščemo:** odmik $x$, hitrost $v$ in pospešek $a$ ob $t = 0{,}2\,\mathrm{s}$

:::formula
$\omega = \sqrt{\dfrac{k}{m}}$, nato $x = x_0 \sin\omega t$, $v = \omega x_0 \cos\omega t$ in $a = -\omega^2 x_0 \sin\omega t$
:::

**Rešitev:**

1. $\omega = \sqrt{\dfrac{40\,\mathrm{N/m}}{0{,}4\,\mathrm{kg}}} = 10\,\mathrm{s^{-1}}$, zato je $\omega t = 2$ (v radianih).
2. $x = 0{,}05\,\mathrm{m} \cdot \sin 2 \approx 0{,}045\,\mathrm{m}$.
3. Največja hitrost je $v_0 = \omega x_0 = 0{,}5\,\mathrm{m/s}$.
4. $v = 0{,}5\,\mathrm{m/s} \cdot \cos 2$, to je $v \approx -0{,}21\,\mathrm{m/s}$.
5. Največji pospešek je $a_0 = \omega^2 x_0 = 5\,\mathrm{m/s^2}$.
6. $a = -5\,\mathrm{m/s^2} \cdot \sin 2$, to je $a \approx -4{,}5\,\mathrm{m/s^2}$.
7. Odgovor: utež je $4{,}5\,\mathrm{cm}$ nad ravnovesno lego in se že vrača navzdol s hitrostjo $0{,}21\,\mathrm{m/s}$. Pospešek $4{,}5\,\mathrm{m/s^2}$ kaže navzdol, proti ravnovesni legi.

### Primer 5: energija gugalnice

Otrok z maso $20\,\mathrm{kg}$ se guga na gugalnici z vrvmi dolžine $2{,}5\,\mathrm{m}$. V skrajni legi sta vrvi odklonjeni za $30°$ od navpičnice. Kolikšna je energija nihanja in kolikšna hitrost v najnižji legi? Trenje zanemari.

**Podatki:** $m = 20\,\mathrm{kg}$, $l = 2{,}5\,\mathrm{m}$, $\varphi_0 = 30°$, $g = 9{,}81\,\mathrm{m/s^2}$
**Iščemo:** energijo nihanja $W$ in hitrost $v_0$ v najnižji legi

:::formula
$h = l(1 - \cos\varphi_0)$, $W = mgh$ in $v_0 = \sqrt{2gh}$
:::

**Rešitev:**

1. Dvig v skrajni legi: $1 - \cos 30° \approx 0{,}134$.
2. $h = 2{,}5\,\mathrm{m} \cdot 0{,}134 = 0{,}335\,\mathrm{m}$.
3. Energija: $W = 20 \cdot 9{,}81 \cdot 0{,}335\,\mathrm{J}$, to je približno $65{,}7\,\mathrm{J}$.
4. V najnižji legi je vsa energija kinetična: $v_0 = \sqrt{2gh}$.
5. $v_0 = \sqrt{2 \cdot 9{,}81 \cdot 0{,}335}\,\mathrm{m/s}$, to je približno $2{,}56\,\mathrm{m/s}$.
6. Odgovor: energija nihanja je $65{,}7\,\mathrm{J}$, v najnižji legi ima otrok hitrost $2{,}56\,\mathrm{m/s}$. Pri $30°$ nihanje ni več povsem harmonično, ohranitev energije pa velja pri vsakem odmiku.

## Pogoste napake

- **»Težja utež na vrvici niha počasneje.«** To velja pri vzmeti, ne pri matematičnem nihalu. Pri matematičnem nihalu nihajni čas določata le $l$ in $g$.
- **»Večji odmik, daljši nihaj.«** Pri večjem odmiku je tudi sila večja, zato utež hitreje prepotuje daljšo pot. Pri majhnih odmikih je nihajni čas od amplitude neodvisen.
- **Zamenjana $m$ in $k$ pod korenom.** Če računaš $2\pi\sqrt{\dfrac{k}{m}}$, dobiš nesmiselno dolg čas. Preveri smisel: težja utež mora nihati počasneje, torej je $m$ v števcu.
- **Pol nihaja namesto celega.** Pot od ene skrajne lege do druge je pol nihaja. Nihajni čas je čas, da se utež vrne v isto lego in se giblje v isto smer.
- **Amplituda v centimetrih ali brez kvadrata.** V $W = \dfrac{1}{2} k x_0^2$ vstavi $x_0$ v metrih in ga kvadriraj; sicer je energija povsem napačna, s centimetri kar $10\,000$-krat prevelika.

## Povzetek

- Nihanje je gibanje sem in tja okoli ravnovesne lege. Opisujejo ga odmik $x$, amplituda $x_0$, nihajni čas $t_0$ in frekvenca $\nu = \dfrac{1}{t_0}$.
- Sila, ki vleče nazaj, je sorazmerna z odmikom ($F = kx$); tako nihanje je harmonično, graf $x(t)$ je kosinusna krivulja.
- Nihalo na vzmeti: $t_0 = 2\pi\sqrt{\dfrac{m}{k}}$. Težja utež niha počasneje, trša vzmet hitreje.
- Matematično nihalo pri majhnih odmikih: $t_0 = 2\pi\sqrt{\dfrac{l}{g}}$; masa in amplituda ne vplivata. Štirikrat daljše nihalo ima dvakrat daljši nihajni čas.
- Energija se pretaka med prožnostno (potencialno) in kinetično: $W = \dfrac{1}{2} k x_0^2 = \dfrac{1}{2} m v_0^2$. Trenje nihanje duši.
- Priloga: $x = x_0 \sin\omega t$, $v = \omega x_0 \cos\omega t$, $a = -\omega^2 x_0 \sin\omega t$; iz $ma = -kx$ sledi $\omega^2 = \dfrac{k}{m}$.
- Nitno nihalo: dvig $h = l(1 - \cos\varphi_0)$, hitrost v najnižji legi $v_0 = \sqrt{2gh}$.
- Uporaba: metronom, nihalna ura, glasbene vilice.

## Drugače: Z analogijo

Iz prejšnje lekcije poznaš nihajni krog s kondenzatorjem in tuljavo. Utež na vzmeti je njegov mehanski dvojček:

| Utež na vzmeti | Nihajni krog |
|---|---|
| odmik $x$ | naboj $Q$ |
| hitrost $v$ | tok $I$ |
| masa $m$ | induktivnost $L$ |
| koeficient $k$ | $\dfrac{1}{C}$ |
| prožnostna energija | električna energija |
| kinetična energija | magnetna energija |
| $t_0 = 2\pi\sqrt{\dfrac{m}{k}}$ | $t_0 = 2\pi\sqrt{LC}$ |

Ko je kondenzator poln, tok ne teče, tako kot utež v skrajni legi miruje. Ko je kondenzator prazen, je tok največji, tako kot je hitrost uteži največja v ravnovesni legi. Masa se upira spremembi hitrosti tako, kot se tuljava upira spremembi toka. Upor žic duši nihajni krog, trenje duši utež na vzmeti.

## Drugače: Bolj natančno

**Krožna frekvenca.** Odmik pri harmoničnem nihanju je $x = x_0 \cos(\omega t)$ (čas štejemo od skrajne lege, točka 6), kjer je $\omega = \dfrac{2\pi}{t_0}$ krožna frekvenca. Za nihalo na vzmeti je $\omega = \sqrt{\dfrac{k}{m}}$. Največja hitrost je $v_0 = \omega x_0$, največji pospešek $a_0 = \omega^2 x_0$.

Za utež iz razlage je $\omega = 10\,\mathrm{s^{-1}}$. Največja hitrost je $10 \cdot 0{,}05 = 0{,}5\,\mathrm{m/s}$, enako kot iz energije. Največji pospešek je $10^2 \cdot 0{,}05 = 5\,\mathrm{m/s^2}$, enako kot iz sile $2\,\mathrm{N}$ na $0{,}4\,\mathrm{kg}$.

**Kako majhen je »majhen odmik«.** Pri matematičnem nihalu je sila, ki vleče nazaj, $mg\sin\varphi$. Le pri majhnih kotih je $\sin\varphi$ približno sorazmeren s kotom in je nihanje harmonično. Pri večjih odmikih je nihajni čas nekoliko daljši:

| Amplituda | Nihajni čas je daljši za |
|---|---|
| $10°$ | $0{,}2\,\%$ |
| $30°$ | $1{,}7\,\%$ |
| $60°$ | $7{,}3\,\%$ |

Ura z nihalom, ki niha z $10°$ namesto z $1°$, bi na dan zaostala skoraj tri minute. Zato imajo nihalne ure majhne odmike.

**Zvok.** Krak glasbenih vilic za ton A niha s frekvenco $440\,\mathrm{Hz}$, njegov nihajni čas je približno $2{,}27\,\mathrm{ms}$. Višina tona je določena s frekvenco, glasnost z amplitudo. Ker je nihanje skoraj harmonično, ostane ton enako visok, tudi ko pojema.

## Preveri se

? Tri od teh sprememb spremenijo nihajni čas uteži na vzmeti. Katera je izjema?
- Utež zamenjamo s težjo.
~ Masa je v enačbi $t_0 = 2\pi\sqrt{\dfrac{m}{k}}$, težja utež niha počasneje.
- Vzmet zamenjamo s tršo.
~ Koeficient $k$ je v enačbi; trša vzmet nihanje pospeši.
+ Utež na začetku potegnemo dlje od ravnovesne lege.
- Vzmet zamenjamo z mehkejšo.
~ Mehkejša vzmet ima manjši $k$, zato je nihajni čas daljši.
> Amplitude v enačbi ni: pri večjem odmiku je sila večja, utež gre hitreje po daljši poti.

? Utež z maso $0{,}5\,\mathrm{kg}$ niha na vzmeti s koeficientom $50\,\mathrm{N/m}$. Kolikšen je nihajni čas?
- $62{,}8\,\mathrm{s}$
~ Pod korenom si zamenjal $m$ in $k$. Težja utež niha počasneje, zato je masa v števcu.
- $0{,}1\,\mathrm{s}$
~ To je le koren. Pozabil si pomnožiti z $2\pi$.
+ $0{,}63\,\mathrm{s}$
> $t_0 = 2\pi\sqrt{\dfrac{0{,}5\,\mathrm{kg}}{50\,\mathrm{N/m}}} = 2\pi \cdot 0{,}1\,\mathrm{s} \approx 0{,}63\,\mathrm{s}$.

? Nihalna ura s kovinskim nihalom v poletni vročini zaostaja. Kaj je vzrok?
- Toplejši zrak bolj zavira nihalo, zato je nihanje počasnejše.
~ Upor zraka zmanjšuje amplitudo, nihajnega časa pa skoraj ne spremeni.
+ Kovinska palica se segreje in podaljša, daljše nihalo ima daljši nihajni čas.
- Utež se segreje in postane težja, zato niha počasneje.
~ Masa se pri segrevanju ne spremeni, pri matematičnem nihalu pa tudi ne vpliva na nihajni čas.
> $t_0 = 2\pi\sqrt{\dfrac{l}{g}}$: večji $l$ pomeni daljši nihaj, zato ura naredi manj nihajev na dan in zaostaja.

? Učenec računa energijo uteži z maso $0{,}2\,\mathrm{kg}$ na vzmeti s $k = 80\,\mathrm{N/m}$ pri amplitudi $5\,\mathrm{cm}$. Korak 1: $x_0 = 0{,}05\,\mathrm{m}$. Korak 2: $W = \dfrac{1}{2} \cdot 80 \cdot 0{,}05 = 2\,\mathrm{J}$. Korak 3: $v_0 = \sqrt{\dfrac{2W}{m}}$. Kateri korak je napačen?
- Korak 1
~ Pretvorba je pravilna: $5\,\mathrm{cm} = 0{,}05\,\mathrm{m}$.
+ Korak 2
- Korak 3
~ Zveza za največjo hitrost je pravilna, napačna je le energija, ki jo vanjo vstavi.
- Noben, vsi koraki so pravilni.
~ Amplituda v formuli za energijo je kvadrirana, učenec pa je ni kvadriral.
> Pravilno je $W = \dfrac{1}{2} \cdot 80 \cdot 0{,}05^2 = 0{,}1\,\mathrm{J}$ in nato $v_0 = 1\,\mathrm{m/s}$.

? Na gugalnici se je gugal otrok. Na isto gugalnico sede njegov oče, ki je trikrat težji, in se guga z majhnimi odmiki. Kaj se zgodi z nihajnim časom?
- Postane daljši, ker je oče težji.
~ Težja oseba ima večjo težo, ki jo vrača proti najnižji legi, a tudi večjo maso; pospešek ostane enak.
- Postane krajši, ker večja teža močneje vleče navzdol.
~ Večja teža mora pospeševati tudi večjo maso; učinka se izničita.
+ Ostane približno enak, ker dolžina vrvi ostane enaka.
> Gugalnica je približno matematično nihalo: $t_0 = 2\pi\sqrt{\dfrac{l}{g}}$ je odvisen le od dolžine in $g$, ne od mase.

? Kolikšen je nihajni čas matematičnega nihala z dolžino $2{,}25\,\mathrm{m}$ pri majhnih odmikih? Vzemi $g = 9{,}81\,\mathrm{m/s^2}$. (Na stotinko sekunde.)
= 3,01 s | 0,02
~ 0,48 | Pozabil si pomnožiti z $2\pi$.
~ 1,44 | Pozabil si koreniti: $t_0 = 2\pi\sqrt{\dfrac{l}{g}}$.
> $t_0 = 2\pi\sqrt{\dfrac{2{,}25\,\mathrm{m}}{9{,}81\,\mathrm{m/s^2}}} \approx 2\pi \cdot 0{,}479\,\mathrm{s} \approx 3{,}01\,\mathrm{s}$.

? Utež z maso $0{,}40\,\mathrm{kg}$ niha na vzmeti z amplitudo $10\,\mathrm{cm}$. Skozi ravnovesno lego gre s hitrostjo $1{,}0\,\mathrm{m/s}$. Kolikšen je koeficient vzmeti?
= 40 N/m | 0,5
~ 4 | Amplitudo moraš kvadrirati: $k = \dfrac{m v_0^2}{x_0^2}$.
~ 0,004 | Amplitudo moraš vstaviti v metrih: $10\,\mathrm{cm} = 0{,}10\,\mathrm{m}$.
> Energija se ohranja: $\dfrac{1}{2} k x_0^2 = \dfrac{1}{2} m v_0^2$, zato $k = \dfrac{m v_0^2}{x_0^2} = \dfrac{0{,}40\,\mathrm{kg} \cdot (1{,}0\,\mathrm{m/s})^2}{(0{,}10\,\mathrm{m})^2} = 40\,\mathrm{N/m}$.

? Graf kaže odmik uteži na vzmeti, $x = x_0 \sin\omega t$. V kateri označeni točki je hitrost po velikosti največja, pospešek pa nič?
:::risba graf
opis: Graf odmika x v centimetrih v odvisnosti od časa t v sekundah. Sinusna krivulja z amplitudo 4 cm in nihajnim časom 0,8 s začne pri 0. Točka A je pri t = 0,2 s na vrhu (4 cm), točka B pri t = 0,4 s na osi (0 cm), točka C pri t = 0,6 s na dnu (−4 cm).
x: 0 .. 0,8 | 0,2 | t [s]
y: -5 .. 5 | 2 | x [cm]
f: 4*sin(7,854*x) | modra
točka: 0,2; 4 | A | nad
točka: 0,4; 0 | B | desno
točka: 0,6; -4 | C | pod
:::
- A
~ A je skrajna lega: utež za hip miruje, pospešek pa je tam največji.
+ B
- C
~ Tudi C je skrajna lega: hitrost je nič, pospešek je največji in kaže navzgor.
- V nobeni, pospešek nikoli ni nič.
~ Ob prehodu skozi ravnovesno lego je rezultanta sil nič, zato je nič tudi pospešek ($a = -\omega^2 x$).
> V B gre utež skozi ravnovesno lego: $x = 0$, zato je $a = 0$, hitrost pa je največja (graf je tam najbolj strm).

? Utež niha po zvezi $x = x_0 \sin\omega t$ z $x_0 = 8\,\mathrm{cm}$ in $\omega = 5\,\mathrm{s^{-1}}$. Kolikšna je njena hitrost ob $t = 0{,}1\,\mathrm{s}$? (Na stotinko m/s.)
= 0,35 m/s | 0,01
~ 0,40 | Računalo je bilo nastavljeno na stopinje. Kot $\omega t = 0{,}5$ je v radianih.
~ 0,19 | Za hitrost uporabi kosinus: $v = \omega x_0 \cos\omega t$.
> $v = \omega x_0 \cos\omega t = 5\,\mathrm{s^{-1}} \cdot 0{,}08\,\mathrm{m} \cdot \cos 0{,}5 \approx 0{,}35\,\mathrm{m/s}$.

? Ko je utež na vzmeti $4\,\mathrm{cm}$ od ravnovesne lege, ima pospešek $1{,}6\,\mathrm{m/s^2}$. Kolikšen je nihajni čas? Mase in koeficienta vzmeti ne poznaš. (Na stotinko sekunde.)
= 0,99 s | 0,01
~ 9,93 | Odmik vstavi v metrih: $4\,\mathrm{cm} = 0{,}04\,\mathrm{m}$.
~ 0,16 | $\dfrac{a}{x}$ je $\omega^2$, ne $\omega$: najprej koreni.
> Iz $ma = -kx$ sledi $a = -\omega^2 x$, torej $\omega^2 = \dfrac{1{,}6}{0{,}04}\,\mathrm{s^{-2}} = 40\,\mathrm{s^{-2}}$. Nato $\omega \approx 6{,}32\,\mathrm{s^{-1}}$ in $t_0 = \dfrac{2\pi}{\omega} \approx 0{,}99\,\mathrm{s}$.

? Nitno nihalo z dolžino $1{,}2\,\mathrm{m}$ odmaknemo za $20°$ in spustimo. Kolikšna je hitrost uteži v najnižji legi? Vzemi $g = 9{,}81\,\mathrm{m/s^2}$. (Na stotinko m/s.)
= 1,19 m/s | 0,02
~ 4,70 | Dvig je $h = l(1 - \cos\varphi_0)$, ne $l\cos\varphi_0$.
~ 2,84 | Dvig je $h = l(1 - \cos\varphi_0)$, ne $l\sin\varphi_0$.
> $h = 1{,}2\,\mathrm{m} \cdot (1 - \cos 20°) \approx 0{,}072\,\mathrm{m}$, nato $v_0 = \sqrt{2gh} \approx 1{,}19\,\mathrm{m/s}$.

:::simboli
t_0 | nihajni čas | | s | čas enega celega nihaja
t | čas | | s | merjen od izbranega začetka
\nu | frekvenca | \nu = \frac{1}{t_0} | Hz
m | masa uteži | | kg
k | koeficient vzmeti | | N/m
l | dolžina nihala | | m
g | težni pospešek | | m/s^2 | $9{,}81\,\mathrm{m/s^2}$
x | odmik od ravnovesne lege | | m
x_0 | amplituda (največji odmik) | | m
F | sila, ki vleče nazaj | F = k x | N | rezultanta sile vzmeti in teže, kaže proti ravnovesni legi
W | energija nihanja | W = \frac{1}{2} k x_0^2 | J | stalna, če ni trenja
v_0 | največja hitrost | v_0 = \sqrt{\frac{2W}{m}} | m/s | v ravnovesni legi
\omega | krožna frekvenca | \omega = \frac{2\pi}{t_0} | s^{-1} | za nihalo na vzmeti $\omega^2 = \frac{k}{m}$
v | hitrost uteži | v = \omega x_0 \cos\omega t | m/s
a | pospešek uteži | a = -\omega^2 x_0 \sin\omega t | m/s^2 | kaže proti ravnovesni legi
a_0 | največji pospešek | a_0 = \omega^2 x_0 | m/s^2 | v skrajni legi
\varphi_0 | največji odklon nitnega nihala | | ^\circ
h | dvig uteži nad najnižjo lego | h = l(1 - \cos\varphi_0) | m
:::
