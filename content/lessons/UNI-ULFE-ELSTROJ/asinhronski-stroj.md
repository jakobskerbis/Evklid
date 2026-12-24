---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V črpališču toplarne stoji motor, priključen na trifazno omrežje $400\,\mathrm{V}$, $50\,\mathrm{Hz}$. Njegovo rotorsko navitje je sklenjeno samo vase; z omrežjem ni povezano. Vzdrževalec ga postopoma obremenjuje ter meri vrtilno frekvenco in frekvenco toka v rotorju:

| Navor | Vrtilna frekvenca | Frekvenca v rotorju |
|---|---|---|
| $33{,}5\,\mathrm{N\,m}$ | $1485\,\mathrm{min^{-1}}$ | $0{,}5\,\mathrm{Hz}$ |
| $66{,}2\,\mathrm{N\,m}$ | $1470\,\mathrm{min^{-1}}$ | $1{,}0\,\mathrm{Hz}$ |
| $97{,}1\,\mathrm{N\,m}$ | $1455\,\mathrm{min^{-1}}$ | $1{,}5\,\mathrm{Hz}$ |

Z znanjem o enosmernem motorju teh podatkov ne pojasnimo. Od kod tok v navitju, ki ga nihče ne napaja? Zakaj ima ravno $0{,}5\,\mathrm{Hz}$ in ne $50\,\mathrm{Hz}$? In zakaj se motor pri $260\,\mathrm{N\,m}$ nenadoma ustavi, namesto da bi se le še malo upočasnil?

Asinhronski motorji poganjajo večino industrijskih črpalk, ventilatorjev in kompresorjev. Kdor razume to tabelo, zna izbrati motor, napovedati njegov zagon in oceniti izgube.

## Razlaga

### Gradnik 1: polje, ki se vrti

V statorju so tri enaka navitja, v prostoru zamaknjena za $120^\circ$. Napajamo jih s tokovi, ki so za $120^\circ$ zamaknjeni v času. Vsako navitje zase ustvari polje, ki samo utripa vzdolž svoje osi. Skupaj naredijo nekaj novega.

Spodaj so prispevki faz a, b in c pri $\omega t = 60^\circ$. Tokovi so takrat $0{,}5$; $0{,}5$ in $-1$ amplitude.

:::risba skica
opis: Seštevanje polj treh faz pri kotu 60 stopinj. Prispevek faze a je dolg 0,5 in kaže vodoravno desno. Nanj je pripet prispevek faze b, dolg 0,5, pod kotom 120 stopinj. Nanj je pripet prispevek faze c, dolg 1, pod kotom 60 stopinj. Vsota je puščica dolžine 1,5 pod kotom 60 stopinj; zaradi preglednosti je narisana vzporedno ob prispevku c.
območje: -1,5; -1 .. 5,5; 6
puščica: 0; 0 -> 2; 0 | a: 0,5 | pod | modra
puščica: 2; 0 -> 1; 1,732 | b: 0,5 | desno | oranžna
puščica: 1; 1,732 -> 3; 5,196 | c: 1 | desno | zelena
puščica: -0,43; 0,25 -> 2,57; 5,446 | vsota 1,5 | levo | rdeča debelo
podnapis: Vsota polj pri ωt = 60°: dolžina 1,5 amplitude ene faze, smer 60° (vsota je narisana malo ob strani)
:::

**Izrek (vrtilno magnetno polje).** Naj bodo navitja simetrična, tokovi simetrični in sinusni, polje vsakega navitja pa naj bo po obodu zračne reže porazdeljeno sinusno z amplitudo $\hat B$. Potem je skupna gostota polja pri kotu $\theta$

$$B(\theta, t) = \tfrac{3}{2}\hat B \cos(\omega t - \theta)$$

To je val s stalno amplitudo, ki se vrti s kotno hitrostjo $\omega$.

**Dokaz.** Faza $k = 0, 1, 2$ prispeva $\hat B\cos(\omega t - k\gamma)\cos(\theta - k\gamma)$, kjer je $\gamma = 120^\circ$. Produkt kosinusov razstavimo:

$$B_k = \tfrac{\hat B}{2}\cos(\omega t - \theta) + \tfrac{\hat B}{2}\cos(\omega t + \theta - 2k\gamma)$$

Prvi člen je v vseh treh fazah enak, zato da trikratnik. Drugi členi so med seboj zamaknjeni za $240^\circ$, zato je njihova vsota nič. Ostane $\tfrac{3}{2}\hat B\cos(\omega t - \theta)$. $\blacksquare$

Navitje lahko po obodu ustvari tudi več parov polov. Pri $p$ polovih parih se polje v eni periodi zavrti le za $1/p$ obrata. **Sinhronska vrtilna frekvenca** je

$$n_s = \frac{f}{p}$$

V vrtljajih na minuto je to $60 f/p$. Pri $50\,\mathrm{Hz}$ dobimo $3000$, $1500$, $1000$ in $750\,\mathrm{min^{-1}}$ za $p = 1, 2, 3, 4$. Pripadajoča kotna hitrost je $\Omega_s = 2\pi n_s$.

*Preizkus:* koliko polovih parov ima motor iz uvodne tabele? (Dva: vrti se malo pod $1500\,\mathrm{min^{-1}}$.)

:::premisli
Električar pri priklopu črpalke zamenja dva od treh faznih vodnikov. Napoved: kaj se zgodi z vrtilnim poljem?
---
Polje se vrti v nasprotno smer. Z zamenjavo b in c se obrne časovno zaporedje tokov, prostorska lega navitij pa ostane. V dokazu se zato ohrani člen $\cos(\omega t + \theta)$, člen $\cos(\omega t - \theta)$ pa izgine. Tako obračamo smer trifaznih motorjev.
:::

### Gradnik 2: rotor mora zaostajati

Rotor je bodisi kletka iz palic, ki jih na koncih povezujeta obroča, bodisi navitje, speljano na drsne obroče. V obeh primerih je sklenjen. Vrtilno polje seka njegove vodnike, v njih inducira napetost in požene tok. Na vodnike s tokom deluje v polju sila. Po Lenzovem pravilu ta vleče rotor za poljem, ker se tako zmanjša relativna hitrost, ki je tok povzročila.

**Definicija.** **Slip** je relativni zaostanek rotorja z vrtilno frekvenco $n$ za poljem:

$$s = \frac{n_s - n}{n_s}$$

Iz definicije sledi $n = n_s(1 - s)$. Mirujoči rotor ima $s = 1$, rotor v sinhronizmu $s = 0$. Polje prehiteva rotor za $n_s - n = s n_s$, zato je frekvenca napetosti in tokov v rotorju

$$f_2 = p\,(n_s - n) = s f$$

Drugo vprašanje iz uvoda je s tem rešeno: pri $1485\,\mathrm{min^{-1}}$ je $s = 0{,}01$ in $f_2 = 0{,}5\,\mathrm{Hz}$. Tudi tokovi v rotorju ustvarijo vrtilno polje. Glede na rotor se vrti s $s n_s$, glede na stator pa z $n + s n_s = n_s$. Polji statorja in rotorja torej druga glede na drugo mirujeta, zato je navor enakomeren.

*Preizkus:* kolikšna je $f_2$ v trenutku vklopa? ($50\,\mathrm{Hz}$, ker je $s = 1$. Motor je takrat transformator s kratko sklenjenim sekundarjem.)

### Gradnik 3: kam gre moč

Stator iz omrežja sprejme $P_1$. Nekaj je izgubi v bakru in železu, preostanek pride skozi zračno režo na rotor. To je **moč vrtilnega polja** $P_\delta$.

**Izrek (delitev moči).** Če zanemarimo izgube v železu rotorja, se moč vrtilnega polja razdeli v razmerju slipa:

$$P_{\mathrm{Cu2}} = s P_\delta, \qquad P_{\mathrm{meh}} = (1 - s) P_\delta$$

**Dokaz.** Polje deluje na rotor z elektromagnetnim navorom $M$. Polje se vrti s $\Omega_s$, zato prenaša moč $P_\delta = M\Omega_s$. Rotor se vrti z $\Omega = (1 - s)\Omega_s$, zato je mehanska moč $M\Omega = (1 - s)P_\delta$. Razlika $sP_\delta$ se lahko porabi samo za segrevanje rotorskega navitja. $\blacksquare$

Od tod je tudi uporabna zveza $M = P_\delta/\Omega_s$. Slip ni le mera zaostanka, ampak kar delež moči, ki greje rotor. Zato so nazivni slipi majhni, pogosto od $1$ do $5\,\%$.

*Preizkus:* v rotor pride $10\,\mathrm{kW}$ pri $s = 0{,}04$. Koliko ga greje? ($0{,}4\,\mathrm{kW}$.)

### Gradnik 4: navorna karakteristika

V mirujočem rotorju bi polje induciralo napetost $E_2$. Pri slipu $s$ se zaradi manjše relativne hitrosti inducira le $sE_2$. V enakem razmerju se zmanjša tudi stresana reaktanca rotorja, saj je sorazmerna s frekvenco: iz $X_2$ v mirovanju postane $sX_2$. Upornost $R_2$ ostane ista. Tok je torej

$$I_2 = \frac{sE_2}{\sqrt{R_2^2 + (sX_2)^2}} = \frac{E_2}{\sqrt{(R_2/s)^2 + X_2^2}}$$

Desni zapis pove: vrteči se rotor je za stator isto kot mirujoči z upornostjo $R_2/s$. Zato velja nadomestno vezje transformatorja. Privzemimo:

- upornost statorja je zanemarljiva;
- magnetilna veja je priključena neposredno na sponke;
- parametri so stalni (brez nasičenja in izrivanja toka).

Rotorske količine preračunamo na stator (označimo jih s črtico), obe stresani reaktanci pa združimo v $X$. S fazno napetostjo $U$ je

$$I_2' = \frac{U}{\sqrt{(R_2'/s)^2 + X^2}}$$

**Izpeljava.** Moč vrtilnega polja je moč na upornosti $R_2'/s$ v treh fazah, $P_\delta = 3 I_2'^2 R_2'/s$. Delimo z $\Omega_s$:

$$M = \frac{3U^2}{\Omega_s} \cdot \frac{R_2'/s}{(R_2'/s)^2 + X^2}$$

Vpeljemo $r = R_2'/s$ in ulomek krajšamo z $r$:

$$\frac{r}{r^2 + X^2} = \frac{1}{r + X^2/r}$$

Za $r > 0$ je ta izraz največji, ko je imenovalec najmanjši. Ker je $r + X^2/r \ge 2X$ z enakostjo pri $r = X$, sta **omahni slip** in **omahni navor**

$$s_{om} = \frac{R_2'}{X}, \qquad M_{om} = \frac{3U^2}{2\Omega_s X}$$

Navor delimo z omahnim in dobimo **Klossovo enačbo**:

$$\frac{M}{M_{om}} = \frac{2}{\dfrac{s}{s_{om}} + \dfrac{s_{om}}{s}}$$

Motor iz uvoda ima $M_{om} \approx 253\,\mathrm{N\,m}$. Breme $260\,\mathrm{N\,m}$ je večje, ravnovesja ni več in rotor se ustavi (**omahne**).

Poskusi sam: motorju povečuj breme in opazuj, kako si slip poišče novo vrednost. Potem znižaj napetost na $80\,\%$ in poišči breme, pri katerem motor omahne zdaj.

:::skica asinhronski/breme
opis: Interaktivna skica. Motor iz uvoda pri bremenu 97 N m se vrti s 1455 vrtljaji na minuto, slip je 3 odstotke, rotor po enem obratu polja zaostane za 10,8 stopinje. Z drsnikom spreminjamo breme od 0 do 280 N m, z gumbom napetost. Nad 253 N m, pri 80 odstotkih napetosti pa nad 162 N m, motor omahne.
:::

V aplikaciji z drsnikom spreminjaj $s_{om}$. Opazuj, kaj se premika in kaj ostane na isti višini.

:::risba graf
opis: Navorna karakteristika: navor, deljen z omahnim, v odvisnosti od relativne vrtilne frekvence n/nₛ od 0 do 1. Pri omahnem slipu {b} doseže vrh 1, nato pade na 0 pri sinhronski vrtilni frekvenci.
x: 0 .. 1,2 | 0,2 | n/nₛ
y: 0 .. 1,2 | 0,2 | M/Mₒₘ
drsnik: b | 0,1 .. 1 | 0,05 | 0,15 | omahni slip
f: 2*(1-x)*b/((1-x)^2+b^2) | modra debelo | 0 .. 1
točka: 1-b; 1 | vrh | nad
podnapis: Navorna karakteristika pri omahnem slipu {b}
:::

:::premisli
Motorju z drsnimi obroči v rotorski krog dodamo upore. Napoved: kaj se zgodi z največjim navorom in kaj z navorom ob zagonu?
---
Največji navor ostane enak, ker v $M_{om}$ ni $R_2'$. Omahni slip pa se poveča, vrh se pomakne proti nižjim vrtljajem. Dokler je $s_{om} < 1$, zagonski navor zato raste, hkrati pa se zmanjša zagonski tok. Cena so večje izgube v rotorskem krogu, če uporov po zagonu ne izklopimo.
:::

Desno od vrha je obratovanje pri stalnem bremenskem navoru **stabilno**: če se rotor malo upočasni, navor motorja naraste in ga spet pospeši. Levo od vrha navor ob upočasnitvi pade in rotor se ustavi. Pri majhnem slipu, $s \ll s_{om}$, je karakteristika skoraj premica, $M \approx 2M_{om}\,s/s_{om}$. To pojasni skoraj enake korake v uvodni tabeli.

### Gradnik 5: trije režimi in zagon

Ista enačba velja tudi zunaj območja $0 < s < 1$:

| Slip | Vrtenje | Režim |
|---|---|---|
| $0 < s < 1$ | počasneje od polja | motor |
| $s < 0$ | hitreje od polja | generator |
| $s > 1$ | v nasprotno smer od polja | zavora |

Moč in navor tu štejemo pozitivno, ko ju stroj prejme oziroma razvije kot motor. Pri $s < 0$ oba zamenjata predznak: pogonski stroj dovaja mehansko moč, delovna moč teče v omrežje. Magnetilni tok pa stroj še vedno jemlje iz omrežja, zato v vseh režimih porablja jalovo moč.

Ob vklopu je $s = 1$ in tok je običajno nekajkrat večji od nazivnega. Omejimo ga tako:

- **Zvezda–trikot.** Navitje, predvideno za vezavo trikot, zaženemo v zvezdi. Napetost na fazi je $\sqrt 3$-krat manjša, navor in omrežni tok pa sta trikrat manjša.
- **Rotorski upori** pri motorju z drsnimi obroči.
- **Frekvenčni pretvornik** spreminja $f$ in s tem $n_s$. Razmerje $U/f$ drži približno stalno, da magnetni pretok ostane enak.

*Preizkus:* za koliko pade omahni navor, če napetost pade na $90\,\%$? (Na $81\,\%$, ker je $M \propto U^2$.)

## Rešeni primeri

### Primer 1 (lažji): napisna ploščica

Motor ventilatorja v kotlovnici ima na ploščici $50\,\mathrm{Hz}$ in $965\,\mathrm{min^{-1}}$. Določi število polovih parov, nazivni slip in frekvenco tokov v rotorju.

**Podatki:** $f = 50\,\mathrm{Hz}$, $n = 965\,\mathrm{min^{-1}}$
**Iščemo:** $p$, $s$, $f_2$

:::formula
$$n_s = \frac{f}{p}$$

$$s = \frac{n_s - n}{n_s}$$

$$f_2 = s f$$
:::

**Rešitev:**

1. Nazivni slip je majhen, zato je $n_s$ prva sinhronska vrtilna frekvenca nad $965\,\mathrm{min^{-1}}$. To je $1000\,\mathrm{min^{-1}}$.
2. Število polovih parov: $p = 3000 / 1000 = 3$.
3. Slip:
$$s = \frac{1000 - 965}{1000} = 0{,}035$$
4. Frekvenca v rotorju: $f_2 = 0{,}035 \cdot 50 = 1{,}75\,\mathrm{Hz}$.
5. Odgovor: motor ima tri polove pare, slip $3{,}5\,\%$ in rotorske tokove s frekvenco $1{,}75\,\mathrm{Hz}$.

### Primer 2: bilanca moči

Štiripolni motor črpalke jemlje iz omrežja $400\,\mathrm{V}$, $50\,\mathrm{Hz}$ tok $29\,\mathrm{A}$ pri $\cos\varphi = 0{,}85$ in se vrti s $1455\,\mathrm{min^{-1}}$. Izgube v bakru statorja so $600\,\mathrm{W}$, v železu $350\,\mathrm{W}$, trenje in ventilacija pa $250\,\mathrm{W}$. Izračunaj navor na gredi in izkoristek.

**Podatki:** $U_L = 400\,\mathrm{V}$, $I = 29\,\mathrm{A}$, $\cos\varphi = 0{,}85$, $f = 50\,\mathrm{Hz}$, $p = 2$, $n = 1455\,\mathrm{min^{-1}}$, $P_{\mathrm{Cu1}} = 600\,\mathrm{W}$, $P_{\mathrm{Fe}} = 350\,\mathrm{W}$, $P_{\mathrm{tr}} = 250\,\mathrm{W}$
**Iščemo:** navor na gredi $M_2$, izkoristek $\eta$

:::formula
$$P_1 = \sqrt 3\,U_L I\cos\varphi$$

$$P_{\mathrm{Cu2}} = s P_\delta$$

$$\eta = \frac{P_2}{P_1}$$

$$M_2 = \frac{P_2}{2\pi n}$$
:::

**Rešitev:**

1. Sprejeta moč:
$$P_1 = \sqrt 3 \cdot 400 \cdot 29 \cdot 0{,}85 \approx 17\,078\,\mathrm{W}$$
2. Moč vrtilnega polja dobimo, ko odštejemo izgube statorja:
$$P_\delta = 17\,078 - 600 - 350 = 16\,128\,\mathrm{W}$$
3. Slip je $s = 45/1500 = 0{,}03$, zato je
$$P_{\mathrm{Cu2}} = 0{,}03 \cdot 16\,128 \approx 484\,\mathrm{W}$$
4. Mehansko moč da razlika. Trenje odštejemo šele zdaj, ker nastane na vrtečem se delu:
$$P_{\mathrm{meh}} = 16\,128 - 484 = 15\,644\,\mathrm{W}$$
$$P_2 = 15\,644 - 250 = 15\,394\,\mathrm{W}$$
5. Izkoristek: $\eta = 15\,394/17\,078 \approx 0{,}901$.
6. Kotna hitrost gredi in navor:
$$2\pi n = 2\pi \cdot \frac{1455}{60} \approx 152{,}4\,\mathrm{s^{-1}}$$
$$M_2 = \frac{15\,394}{152{,}4} \approx 101\,\mathrm{N\,m}$$
7. Odgovor: motor daje na gredi približno $101\,\mathrm{N\,m}$ z izkoristkom $90{,}1\,\%$.

### Primer 3 (težji): upad napetosti

Motor iz uvoda ima $p = 2$ in je vezan v zvezdo, zato je fazna napetost $230\,\mathrm{V}$. Podatki nadomestnega vezja so $R_2' = 0{,}30\,\mathrm{\Omega}$ in $X = 2{,}0\,\mathrm{\Omega}$; upornost statorja, magnetilni tok in trenje zanemari. Izračunaj (a) omahni slip in omahni navor, (b) navor pri $1455\,\mathrm{min^{-1}}$ in ob zagonu, (c) novo vrtilno frekvenco, če breme obdrži navor iz (b), napetost pa pade na $80\,\%$.

**Podatki:** $U = 230\,\mathrm{V}$, $f = 50\,\mathrm{Hz}$, $p = 2$, $R_2' = 0{,}30\,\mathrm{\Omega}$, $X = 2{,}0\,\mathrm{\Omega}$, $n = 1455\,\mathrm{min^{-1}}$, $U' = 0{,}80\,U$
**Iščemo:** $s_{om}$, $M_{om}$, $M$, zagonski navor $M_z$, nova vrtilna frekvenca $n'$

:::formula
$$s_{om} = \frac{R_2'}{X}$$

$$M_{om} = \frac{3U^2}{2\Omega_s X}$$

$$\frac{M}{M_{om}} = \frac{2}{s/s_{om} + s_{om}/s}$$
:::

**Rešitev:**

1. $s_{om} = 0{,}30/2{,}0 = 0{,}15$. Sinhronska kotna hitrost je $\Omega_s = 2\pi \cdot 25 \approx 157{,}1\,\mathrm{s^{-1}}$.
2. Omahni navor:
$$M_{om} = \frac{3 \cdot 230^2}{2 \cdot 157{,}1 \cdot 2{,}0} \approx 252{,}6\,\mathrm{N\,m}$$
3. Pri $1455\,\mathrm{min^{-1}}$ je $s = 0{,}03$, razmerje $s/s_{om} = 0{,}2$:
$$M = 252{,}6 \cdot \frac{2}{0{,}2 + 5} \approx 97{,}1\,\mathrm{N\,m}$$
4. Ob zagonu je $s = 1$:
$$M_z = 252{,}6 \cdot \frac{2}{6{,}667 + 0{,}15} \approx 74{,}1\,\mathrm{N\,m}$$
5. Omahni slip ni odvisen od napetosti, zato se ne spremeni. Omahni navor pade s kvadratom napetosti:
$$M_{om}' = 0{,}80^2 \cdot 252{,}6 \approx 161{,}7\,\mathrm{N\,m}$$
6. Označimo $x = s'/s_{om}$. Iz Klossove enačbe dobimo kvadratno enačbo:
$$x + \frac{1}{x} = \frac{2 \cdot 161{,}7}{97{,}1} \approx 3{,}33$$
$$x^2 - 3{,}33x + 1 = 0$$
7. Rešitvi sta $x \approx 0{,}334$ in $x \approx 2{,}99$. Vzamemo manjšo, ker druga leži na nestabilnem delu.
8. Slip in vrtilna frekvenca:
$$s' = 0{,}334 \cdot 0{,}15 \approx 0{,}050$$
$$n' = 1500 \cdot (1 - 0{,}050) = 1425\,\mathrm{min^{-1}}$$
9. Odgovor: motor se upočasni le na $1425\,\mathrm{min^{-1}}$, a slip in izgube v rotorju narastejo za približno dve tretjini. Pri dolgotrajnem upadu se motor pregreje. Z bremenom $97{,}1\,\mathrm{N\,m}$ tudi pri polni napetosti ne bi stekel, saj je $M_z$ le $74{,}1\,\mathrm{N\,m}$.

### Primer 4 – zdaj ti: zagon z rotorskimi upori

Motor iz Primera 3 mora zagnati breme $200\,\mathrm{N\,m}$. V vsako fazo rotorja prek drsnih obročev dodamo upor. Kolikšna mora biti njegova (na stator preračunana) upornost $R_d'$, da bo zagonski navor največji možen? Ali motor steče?

**Podatki:** $R_2' = 0{,}30\,\mathrm{\Omega}$, $X = 2{,}0\,\mathrm{\Omega}$, $M_{om} = 252{,}6\,\mathrm{N\,m}$, breme $200\,\mathrm{N\,m}$
**Iščemo:** $R_d'$ in novi zagonski navor

:::formula
$$s_{om} = \frac{R_2' + R_d'}{X}$$
:::

**Rešitev:**

1. Navor je največji pri omahnem slipu, ob zagonu pa je $s = 1$. Zahtevamo torej $s_{om} = 1$.
2. Izrazi $R_d'$ in primerjaj navor z bremenom.

:::premisli
Kolikšna je $R_d'$ in ali motor steče?
---
$$R_d' = X - R_2' = 2{,}0 - 0{,}30 = 1{,}70\,\mathrm{\Omega}$$

Zagonski navor je enak omahnemu, $252{,}6\,\mathrm{N\,m}$, kar je več od $200\,\mathrm{N\,m}$. Motor steče; brez uporov je dal le $74{,}1\,\mathrm{N\,m}$.
:::

## Pogoste napake

- **»Slip delim z dejansko vrtilno frekvenco.«** Zdi se naravno primerjati z vrtljaji, ki jih izmerimo. Slip pa je definiran glede na $n_s$; le tako veljata $f_2 = sf$ in $P_{\mathrm{Cu2}} = sP_\delta$.
- **»Neobremenjen motor doseže sinhronsko vrtilno frekvenco.«** Pri $s = 0$ se v rotorju nič ne inducira, zato ni navora. Že trenje zahteva majhen slip.
- **»Večja rotorska upornost zmanjša največji navor.«** Tako bi sklepali iz manjšega toka. V resnici $R_2'$ premakne le lego vrha; višina je odvisna od $U^2$ in $X$.
- **»Navor je sorazmeren z napetostjo.«** Z napetostjo se spremenita tako polje kot rotorski tok, zato je pri istem slipu $M \propto U^2$.
- **»Generator ima pozitiven slip, ker se vrti hitreje.«** Pri $n > n_s$ je števec $n_s - n$ negativen, torej $s < 0$.

## Povzetek

- **Vrtilno magnetno polje** ustvarijo trije tokovi, zamaknjeni za $120^\circ$ v času, v navitjih, zamaknjenih za $120^\circ$ v prostoru.
- **Sinhronska vrtilna frekvenca:** $n_s = f/p$.
- **Slip** je relativni zaostanek rotorja za poljem:

$$s = \frac{n_s - n}{n_s}$$

- Frekvenca tokov v rotorju je $f_2 = sf$.
- V rotorju se v toploto spremeni delež $s$ moči vrtilnega polja: $P_{\mathrm{Cu2}} = sP_\delta$.
- **Omahni navor** je največji navor motorja; raste z $U^2$ in ni odvisen od $R_2'$.
- **Omahni slip** je $s_{om} = R_2'/X$.
- **Klossova enačba** opiše navorno karakteristiko:

$$\frac{M}{M_{om}} = \frac{2}{s/s_{om} + s_{om}/s}$$

- Stroj je motor pri $0 < s < 1$, generator pri $s < 0$ in zavora pri $s > 1$.

## Za izpit

Znati moraš povedati:

- pogoje za vrtilno polje s stalno amplitudo in dokaz s produktom kosinusov;
- definicijo slipa ter izpeljavo $f_2 = sf$;
- zakaj pri sinhronski vrtilni frekvenci ni navora;
- dokaz delitve moči $P_{\mathrm{Cu2}} : P_{\mathrm{meh}} : P_\delta = s : (1 - s) : 1$;
- izpeljavo omahnega slipa, omahnega navora in Klossove enačbe s predpostavkami;
- načine zagona in vpliv $U$, $R_2'$ in $f$ na karakteristiko.

### Naloga 1

Motor kompresorja ima podatke $30\,\mathrm{kW}$, $1470\,\mathrm{min^{-1}}$, $50\,\mathrm{Hz}$, vezava trikot, razmerje $M_{om}/M_N = 2{,}5$. Trenje zanemari in uporabi Klossovo enačbo. (a) Izračunaj nazivni navor in omahni slip. (b) S kolikšno vrtilno frekvenco se vrti pri bremenu $1{,}5\,M_N$? (c) Breme ob zagonu zahteva $0{,}4\,M_N$. Ali motor steče neposredno in ali steče v zvezdi?

**Rešitev:**

1. (a) Kotna hitrost in nazivni navor:
$$\Omega_N = 2\pi \cdot \frac{1470}{60} \approx 153{,}94\,\mathrm{s^{-1}}$$
$$M_N = \frac{30\,000}{153{,}94} \approx 194{,}9\,\mathrm{N\,m}$$
2. Nazivni slip:
$$s_N = \frac{1500 - 1470}{1500} = 0{,}02$$
3. Klossovo enačbo zapišemo za nazivno točko z $y = s_{om}/s_N$. Dobimo $y + 1/y = 2 \cdot 2{,}5 = 5$, torej $y^2 - 5y + 1 = 0$.
4. Večji koren je pravi, ker je nazivna točka na stabilnem delu ($s_{om} > s_N$):
$$y = \frac{5 + \sqrt{21}}{2} \approx 4{,}791$$
5. Omahni slip: $s_{om} = 4{,}791 \cdot 0{,}02 \approx 0{,}0958$.
6. (b) Pri $1{,}5\,M_N$ je $M/M_{om} = 1{,}5/2{,}5 = 0{,}6$. Za $x = s/s_{om}$ velja $x + 1/x = 2/0{,}6 = 10/3$, stabilna rešitev je $x = 1/3$.
7. Slip in vrtilna frekvenca:
$$s = \frac{0{,}0958}{3} \approx 0{,}0319$$
$$n = 1500 \cdot (1 - 0{,}0319) \approx 1452\,\mathrm{min^{-1}}$$
8. (c) Omahni navor je $2{,}5 \cdot 194{,}9 \approx 487{,}2\,\mathrm{N\,m}$. Pri $s = 1$ dobimo
$$M_z = 487{,}2 \cdot \frac{2}{1/0{,}0958 + 0{,}0958} \approx 92{,}5\,\mathrm{N\,m}$$
9. Breme zahteva $0{,}4 \cdot 194{,}9 \approx 78{,}0\,\mathrm{N\,m}$. Neposredno motor steče. V zvezdi je navor trikrat manjši, približno $30{,}8\,\mathrm{N\,m}$, zato ne steče.
10. Odgovor: (a) $194{,}9\,\mathrm{N\,m}$ in $0{,}0958$; (b) $1452\,\mathrm{min^{-1}}$; (c) steče neposredno, v zvezdi ne.

### Naloga 2

Enofazno navitje ustvari polje $B = \hat B\cos\omega t\cos\theta$. Dokaži, da je to vsota dveh vrtilnih polj. Utemelji, zakaj enofazni motor brez pomožnega navitja ne steče sam, ko ga zavrtimo, pa lahko pospešuje naprej. Vsakemu polju pripiši navor po Klossovi enačbi z istima $M_{om}$ in $s_{om} < 1$.

**Rešitev:**

1. Produkt kosinusov razstavimo:
$$B = \tfrac{\hat B}{2}\cos(\omega t - \theta) + \tfrac{\hat B}{2}\cos(\omega t + \theta)$$
To sta polji z enakima amplitudama, ki se vrtita v nasprotnih smereh.
2. Pri vrtilni frekvenci $n$ je slip glede na prvo polje $s = (n_s - n)/n_s$. Drugo se vrti z $-n_s$, zato je slip glede nanj $(n_s + n)/n_s = 2 - s$.
3. Navora delujeta v nasprotnih smereh. Ob mirovanju je $s = 2 - s = 1$, navora sta enaka in vsota je nič. Motor ne steče.
4. Ko ga zavrtimo naprej, je $s < 1$. Prvi navor je večji natanko takrat, ko je
$$\frac{s}{s_{om}} + \frac{s_{om}}{s} < \frac{2 - s}{s_{om}} + \frac{s_{om}}{2 - s}$$
5. Preuredimo in delimo s pozitivnim $2 - 2s$. Ostane pogoj $s(2 - s) > s_{om}^2$.
6. Pri $s = 1$ je leva stran $1 > s_{om}^2$, zato po majhnem zagonu v katerokoli smer rezultanta deluje v smeri vrtenja. Motor pospešuje, dokler rezultanta ne pade na navor bremena. Blizu $s = 0$ pogoj ne velja več, zato sinhronske vrtilne frekvence ne doseže.

## Drugače: Na sliki

Predstavljaj si dva tekača na krožni stezi. Prvi je vrtilno polje in teče vedno enako hitro. Za seboj vleče dolgo vrv. Drugi je rotor in vrv drži v rokah. Vleče ga samo, kadar mu vrv drsi skozi dlani: pri majhnem slipu tem močneje, čim hitreje drsi. Če tečeta enako hitro, vrv ne drsi in vleka izgine. Drsenje ima ceno: dlani se grejejo, kakor se greje rotor.

:::risba skica
opis: Trak moči. Z leve pride moč vrtilnega polja 100 odstotkov. Navzdol se odcepi delež s, ki greje rotor. Desno gre delež 1 minus s kot mehanska moč.
območje: 0; 0 .. 10; 6
puščica: 0,3; 4 -> 3,8; 4 | P_δ | nad | modra debelo
pravokotnik: 3,9; 3 .. 6,1; 5 | siva
napis: 5; 4 | rotor | sredina
puščica: 6,2; 4 -> 9,7; 4 | (1 − s)P_δ | nad | zelena debelo
puščica: 5; 2,9 -> 5; 1 | s·P_δ: toplota | desno | rdeča
:::

Slip določa, kako široka je spodnja veja. Pri $s = 0{,}03$ gre v toploto $3\,\%$, pri $s = 0{,}5$ že polovica. Ob mirujočem rotorju gre vanjo vse.

## Drugače: Uporaba v stroki

- **Črpalke in ventilatorji.** Pri ventilatorju se potrebna moč spreminja približno s tretjo potenco vrtilne frekvence. Pri zmanjšanem pretoku zato pogon s frekvenčnim pretvornikom navadno porabi precej manj energije kot dušenje z loputo.
- **Vetrne elektrarne.** Dvojno napajani asinhronski generator ima stator priključen neposredno na omrežje, rotor pa prek pretvornika, ki prenaša le del moči. Tako se turbina lahko vrti s spremenljivo hitrostjo.
- **Dvigala in vlaki.** Pri spuščanju bremena ali ko pretvornik med zaviranjem zniža frekvenco, rotor prehiti polje in stroj preide v generatorski režim. Energijo vrne v omrežje samo, če pretvornik to omogoča; sicer se navadno porabi v zavornem uporu.
- **Diagnostika.** Počene palice kletke povzročijo v statorskem toku komponente pri frekvencah $(1 \pm 2s)f$. Odkrijemo jih s spektralno analizo toka, brez razstavljanja motorja.

## Drugače: Bolj natančno

Če upornosti statorja $R_1$ ne zanemarimo, v imenovalcu navora stoji $(R_1 + R_2'/s)^2 + X^2$. Z istim postopkom dobimo

$$s_{om} = \pm\frac{R_2'}{\sqrt{R_1^2 + X^2}}$$

Plus velja za motor, minus za generator. Omahni navor je po velikosti v generatorskem režimu večji kot v motorskem, simetrije karakteristike ni več. Neodvisnost omahnega navora od $R_2'$ ostane.

Pri motorjih s kletko tudi $R_2'$ ni stalna. Ob zagonu ima tok v palicah $50\,\mathrm{Hz}$ in ga stresano polje izrine proti zračni reži. Izkoriščeni presek je manjši, upornost večja. Globoke palice in dvojne kletke zato same od sebe dajo velik zagonski navor, pri nazivnem obratovanju z nekaj herci pa majhno upornost in majhne izgube. Klossova enačba s podatki nazivne točke zato zagonski navor takih motorjev navadno podceni.

## Preveri se

? Graf kaže navorno karakteristiko motorja. Kolikšen je njegov omahni slip?
:::risba graf
opis: Navor motorja v odvisnosti od vrtilne frekvence. Krivulja narašča do vrha 100 newtonmetrov pri 800 vrtljajih na minuto, nato strmo pade in pri 1000 vrtljajih na minuto doseže nič.
x: 0 .. 1400 | 200 | n (min⁻¹)
y: 0 .. 120 | 20 | M (N m)
f: 100*2*(1-x/1000)*0,2/((1-x/1000)^2+0,04) | modra debelo | 0 .. 1000
:::
= 0,20 | 0,02
~ 0,80 | To je razmerje $n/n_s$. Slip meri zaostanek, torej $1 - n/n_s$.
~ 0,25 | Zaostanek $200\,\mathrm{min^{-1}}$ si delil z vrtilno frekvenco rotorja namesto s sinhronsko.
> Navor pade na nič pri $n_s = 1000\,\mathrm{min^{-1}}$, vrh je pri $800\,\mathrm{min^{-1}}$: $s_{om} = 200/1000 = 0{,}20$.

? Oceni vrtilno frekvenco ventilatorja z dvopolnim motorjem ($p = 1$) na omrežju $50\,\mathrm{Hz}$, če je slip okoli $3\,\%$. Odgovor vpiši v $\mathrm{min^{-1}}$.
= 2910 | 35
~ 3000 | To je vrtilna frekvenca polja. Rotor mora zaostajati, sicer ni navora.
~ 1455 | Dvopolni motor ima en polov par, ne dveh.
~ 3090 | Rotor motorja za poljem zaostaja, ne prehiteva.
> $n_s = 3000\,\mathrm{min^{-1}}$, $n = 3000 \cdot 0{,}97 = 2910\,\mathrm{min^{-1}}$.

? Zakaj asinhronski motor pri sinhronski vrtilni frekvenci ne razvije navora?
- Ker vrtilno polje statorja takrat izgine.
~ Polje ustvarjajo statorski tokovi in je prisotno pri vsaki vrtilni frekvenci rotorja.
+ Ker se pretok skozi rotorsko navitje ne spreminja in v njem ni induciranega toka.
- Ker so takrat izgube v rotorju največje.
~ Ravno obratno: rotorske izgube so $sP_\delta$, pri $s = 0$ torej nič.
- Ker je takrat rotorska reaktanca največja in tok omeji.
~ Reaktanca rotorja je sorazmerna s frekvenco $sf$, zato je pri sinhronizmu nič, ne največja.
> Rotor in polje se vrtita enako hitro. Brez relativnega gibanja ni inducirane napetosti, brez toka pa ni sile.

? V rotorju štiripolnega motorja na omrežju $50\,\mathrm{Hz}$ izmerimo tok s frekvenco $2\,\mathrm{Hz}$. S kolikšno vrtilno frekvenco (v $\mathrm{min^{-1}}$) se vrti?
= 1440 | 1
~ 1380 | $2\,\mathrm{Hz}$ si pretvoril v $120\,\mathrm{min^{-1}}$ in pozabil deliti s številom polovih parov.
~ 2880 | Sinhronska vrtilna frekvenca štiripolnega motorja je $1500\,\mathrm{min^{-1}}$, ne $3000\,\mathrm{min^{-1}}$.
~ 60 | To je zaostanek rotorja za poljem, ne njegova vrtilna frekvenca.
> $s = 2/50 = 0{,}04$, zato $n = 1500 \cdot 0{,}96 = 1440\,\mathrm{min^{-1}}$.

? Vodna turbina žene štiripolni asinhronski stroj na omrežju $50\,\mathrm{Hz}$ s $1530\,\mathrm{min^{-1}}$. Kaj velja?
- Slip je $0{,}02$, stroj deluje kot motor.
~ Predznak je napačen: $n_s - n = -30\,\mathrm{min^{-1}}$. Rotor polje prehiteva.
- Slip je $-0{,}02$, stroj oddaja v omrežje delovno in jalovo moč.
~ Delovno res oddaja, magnetilni tok pa mora dobiti iz omrežja, zato jalovo moč porablja.
+ Slip je $-0{,}02$, stroj oddaja delovno moč, jalovo pa porablja.
- Slip je $-0{,}02$, stroj deluje kot zavora in jemlje delovno moč iz omrežja.
~ Zavorni režim s sprejemanjem moči iz omrežja je pri $s > 1$, ko se rotor vrti nasproti polju.
> $s = (1500 - 1530)/1500 = -0{,}02$. Pri negativnem slipu je stroj generator, magnetilno jalovo moč pa mu še vedno daje omrežje.

:::simboli
B | gostota magnetnega polja v zračni reži | B = \tfrac{3}{2}\hat B\cos(\omega t - \theta) | T
B_k | prispevek $k$-te faze | | T
\hat B | amplituda polja ene faze | | T
\theta | kot po obodu zračne reže | | rad
\omega | krožna frekvenca omrežja | \omega = 2\pi f | s^{-1}
\gamma | zamik med fazami | | rad | $120^\circ$
k | zaporedna številka faze | | – | 0, 1 ali 2
t | čas | | s
f | frekvenca omrežja | | Hz
f_2 | frekvenca tokov v rotorju | f_2 = s f | Hz
p | število polovih parov | | –
n_s | sinhronska vrtilna frekvenca | n_s = \frac{f}{p} | s^{-1} | pogosto v vrtljajih na minuto
n | vrtilna frekvenca rotorja | n = n_s(1 - s) | s^{-1}
n' | vrtilna frekvenca pri nižji napetosti | | s^{-1}
s | slip | s = \frac{n_s - n}{n_s} | –
s' | slip pri nižji napetosti | | –
s_{om} | omahni slip | s_{om} = \frac{R_2'}{X} | – | slip pri največjem navoru
s_N | nazivni slip | | –
\Omega_s | sinhronska kotna hitrost | \Omega_s = 2\pi n_s | s^{-1}
\Omega | kotna hitrost rotorja | \Omega = (1 - s)\Omega_s | s^{-1}
\Omega_N | nazivna kotna hitrost | | s^{-1}
P_1 | sprejeta električna moč | P_1 = \sqrt 3\,U_L I\cos\varphi | W
P_\delta | moč vrtilnega polja | P_\delta = M\Omega_s | W
P_{\mathrm{Cu1}} | izgube v bakru statorja | | W
P_{\mathrm{Cu2}} | izgube v rotorskem navitju | P_{\mathrm{Cu2}} = sP_\delta | W
P_{\mathrm{Fe}} | izgube v železu | | W
P_{\mathrm{tr}} | izgube zaradi trenja in ventilacije | | W
P_{\mathrm{meh}} | mehanska moč rotorja | P_{\mathrm{meh}} = (1 - s)P_\delta | W
P_2 | moč na gredi | | W
\eta | izkoristek | \eta = \frac{P_2}{P_1} | –
M | elektromagnetni navor | M = \frac{P_\delta}{\Omega_s} | N\,m
M_2 | navor na gredi | M_2 = \frac{P_2}{2\pi n} | N\,m
M_{om}, M_{om}' | omahni navor | M_{om} = \frac{3U^2}{2\Omega_s X} | N\,m | največji navor motorja
M_z | zagonski navor | | N\,m | pri $s = 1$
M_N | nazivni navor | | N\,m
U | fazna napetost | | V
U_L | medfazna napetost | | V
I | linijski tok | | A
\varphi | fazni kot med napetostjo in tokom | | rad
E_2 | inducirana napetost mirujočega rotorja | | V | na fazo
I_2 | rotorski tok | | A
R_2 | upornost rotorske faze | | \Omega
R_2' | rotorska upornost, preračunana na stator | | \Omega
R_d' | dodana rotorska upornost, preračunana na stator | | \Omega
X_2 | stresana reaktanca mirujočega rotorja | | \Omega
X | skupna stresana reaktanca | | \Omega
r | nadomestna rotorska upornost pri slipu $s$ | r = \frac{R_2'}{s} | \Omega
R_1 | upornost statorske faze | | \Omega
x | razmerje slipa in omahnega slipa | x = \frac{s}{s_{om}} | –
y | razmerje omahnega in nazivnega slipa | y = \frac{s_{om}}{s_N} | –
:::

<<RACUN
vrednost: (1000-965)/1000*50 | 1.75
vrednost: sqrt(3)*400*29*0.85 | 17078.0
vrednost: 16128*0.97-250 | 15394.16
vrednost: 15394/(2*pi*1455/60) | 101.03
vrednost: 3*230^2/(2*50*pi*2) | 252.6
vrednost: 252.58*2/(0.2+5) | 97.1
vrednost: 252.6*2/(1/0.15+0.15) | 74.1
vrednost: 0.8^2*252.6 | 161.7
resi: x+1/x=10/3 | x | 1/3, 3
vrednost: 30000/(2*pi*1470/60) | 194.9
vrednost: 0.02*(5+sqrt(21))/2 | 0.0958
vrednost: 1500*(1-0.0958/3) | 1452.1
vrednost: 487.2*2/(1/0.0958+0.0958) | 92.5
enako: cos(a)*cos(b) | (cos(a-b)+cos(a+b))/2
vrednost: 1500*(1-2/50) | 1440
>>
