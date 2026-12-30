---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Na skoraj gladek žičnat obroč s polmerom $10\,\mathrm{cm}$ nataknemo kroglico. Obroč stoji pokonci, motor ga vrti okoli navpičnega premera. Vrtljaje počasi povečujemo in vsakič počakamo, da šibko dušenje kroglico umiri glede na obroč. Bi pričakoval, da se začne kroglica dvigati takoj, ko se obroč zavrti? Račun pokaže drugače:

| vrtljaji na minuto | kot od dna |
|---|---|
| $90$ | $0^\circ$ |
| $100$ | $27^\circ$ |
| $120$ | $52^\circ$ |

Do nekaj manj kot $95$ vrtljajev kroglica ostane na dnu, šele nato se začne dvigati. Še bolj čudno: težka in lahka kroglica se ustavita na istem mestu. (Od kod ti koti, sledi v razlagi.)

Z Newtonovim zakonom bi morali v treh razsežnostih slediti neznani sili žice. Joseph-Louis Lagrange je pokazal, da za gibanje te sile ni treba poznati. Dovolj sta dve energiji.

## Razlaga

### Koliko števil potrebuje slika

:::risba skica
opis: Navpičen obroč s polmerom R in središčem S. Skozi središče teče navpična os, okoli katere se obroč vrti s kotno hitrostjo ω. Kroglica K je na obroču desno spodaj, daljica od središča do nje je za kot θ odklonjena od smeri navzdol.
območje: -1,7; -1,5 .. 1,7; 1,6
enota: 90
krog: 0; 0 | 1 | modra debelo
črta: 0; -1,35 -> 0; 1,4 | siva črtkano
črta: 0; 0 -> 0,783; -0,622 | oranžna
točka: 0; 0 | S | levo
točka: 0,783; -0,622 | K | desno
napis: 0,5; -0,2 | R | sredina
napis: 0,2; -0,42 | θ | sredina
napis: 0,25; 1,35 | ω | sredina
podnapis: Lego kroglice na vrtečem se obroču pove en sam kot
:::

Lego proste kroglice opišejo tri števila. Žica dve odvzame: razdalja od središča je $R$, ravnina obroča je ob času $t$ zasukana za $\omega t$. Ostane **eno** število, kot $\theta$.

**Definicija.** Vez je **holonomna**, če se omejitev da zapisati kot enačba med koordinatami in časom, $f(\mathbf r_1, \dots, \mathbf r_N, t) = 0$. Pri $k$ neodvisnih takih enačbah ima sistem $N$ točkastih teles

$$n = 3N - k$$

**prostostnih stopenj**. **Posplošene koordinate** $q_1, \dots, q_n$ so neodvisna števila, ki ob vsakem času določijo lego vseh teles, $\mathbf r_i = \mathbf r_i(q_1, \dots, q_n, t)$. Odvodi $\dot q_j$ so **posplošene hitrosti**.

Kolut, ki se po ravnini kotali brez zdrsa in zavija, ima vez med *hitrostmi*, ki se je ne da integrirati. Taka vez je **neholonomna**; spodnji postopek zanjo brez dopolnila ne velja.

### Premik, pri katerem žica molči

**Virtualni premik** je namišljen, z vezmi skladen premik ob nespremenjenem času:

$$\delta\mathbf r_i = \sum_{j}\frac{\partial\mathbf r_i}{\partial q_j}\,\delta q_j$$

**Definicija.** Vezi so **idealne**, če je skupno virtualno delo sil vezi nič. Take so gladka podlaga, lahka neraztegljiva vrv, tog spoj in kotaljenje brez zdrsa po togi podlagi.

:::premisli
Kroglica se giblje po gladkem obroču, ki ga motor vrti okoli navpičnega premera. Med gibanjem stran od osi ji žica v resnici povečuje energijo. Zakaj smemo silo žice pri virtualnem delu kljub temu izpustiti?
---
Virtualni premik naredimo ob zamrznjenem času, torej pri mirujočem obroču. Kaže vzdolž žice in je pravokoten na njeno silo. Pravi premik vsebuje še premik skupaj z obročem; na tem delu poti žica opravlja delo, energijo zanj da motor.
:::

### Od Newtona do Lagrangea

**Izpeljava.** Newtonove zakone $m_i\ddot{\mathbf r}_i = \mathbf F_i + \mathbf F_i^{\mathrm{vez}}$ pomnožimo skalarno z $\delta\mathbf r_i$ in seštejemo. Sile idealnih vezi odpadejo (**d'Alembertovo načelo**):

$$\sum_i\left(\mathbf F_i - m_i\ddot{\mathbf r}_i\right)\cdot\delta\mathbf r_i = 0$$

Sile dajo $\sum_j Q_j\,\delta q_j$ s **posplošeno silo** $Q_j = \sum_i\mathbf F_i\cdot\frac{\partial\mathbf r_i}{\partial q_j}$. Pri drugem členu potrebujemo zvezi

$$\frac{\partial\dot{\mathbf r}_i}{\partial\dot q_j} = \frac{\partial\mathbf r_i}{\partial q_j}$$

$$\frac{\mathrm d}{\mathrm dt}\frac{\partial\mathbf r_i}{\partial q_j} = \frac{\partial\dot{\mathbf r}_i}{\partial q_j}$$

Prvo preberemo iz $\dot{\mathbf r}_i = \sum_j\frac{\partial\mathbf r_i}{\partial q_j}\dot q_j + \frac{\partial\mathbf r_i}{\partial t}$, druga sledi iz enakosti mešanih odvodov. Zato je

$$\ddot{\mathbf r}_i\cdot\frac{\partial\mathbf r_i}{\partial q_j} = \frac{\mathrm d}{\mathrm dt}\left(\dot{\mathbf r}_i\cdot\frac{\partial\dot{\mathbf r}_i}{\partial\dot q_j}\right) - \dot{\mathbf r}_i\cdot\frac{\partial\dot{\mathbf r}_i}{\partial q_j}$$

Pomnožimo z $m_i$, seštejemo in prepoznamo odvoda kinetične energije $T$:

$$\sum_j\left(\frac{\mathrm d}{\mathrm dt}\frac{\partial T}{\partial\dot q_j} - \frac{\partial T}{\partial q_j} - Q_j\right)\delta q_j = 0$$

Premiki $\delta q_j$ so neodvisni, zato je vsak oklepaj nič. Če je $Q_j = -\partial V/\partial q_j$ in $V(q, t)$ ni odvisna od hitrosti, dobimo:

**Izrek (Lagrangeove enačbe).** Naj bodo vezi holonomne in idealne, koordinate neodvisne, druge sile pa naj imajo potencialno energijo $V(q, t)$. Z **Lagrangeovo funkcijo** $L = T - V$ velja za vsak $j$

$$\frac{\mathrm d}{\mathrm dt}\frac{\partial L}{\partial\dot q_j} - \frac{\partial L}{\partial q_j} = 0$$

Hitrosti v $T$ morajo biti merjene v **inercialnem** sistemu. Sile brez potenciala ostanejo na desni kot $Q_j$.

### Obroč, zdaj z dvema energijama

Hitrosti $R\dot\theta$ in $\omega R\sin\theta$ sta pravokotni:

$$L = \tfrac{1}{2}mR^2\dot\theta^2 + \tfrac{1}{2}mR^2\omega^2\sin^2\theta + mgR\cos\theta$$

$$\ddot\theta = \sin\theta\left(\omega^2\cos\theta - \frac{g}{R}\right)$$

Druga vrstica je Lagrangeova enačba za $\theta$, deljena z $mR^2$. Kroglica miruje na dnu, na vrhu in, če je $\omega^2R > g$, pri $\cos\theta_0 = \frac{g}{\omega^2R}$. Desna stran, pomnožena z $mR^2$, je enaka $-\frac{\mathrm dV_{\mathrm{ef}}}{\mathrm d\theta}$. Kroglica se torej giblje, kot bi bil obroč pri miru in bi imela **efektivno potencialno energijo**

$$V_{\mathrm{ef}} = -mgR\cos\theta - \tfrac{1}{2}mR^2\omega^2\sin^2\theta$$

:::risba graf
opis: Efektivna potencialna energija kroglice, deljena z mgR, v odvisnosti od kota θ pri razmerju ω²R/g = {p}. Pri razmerju do 1 ima krivulja eno dolino na dnu obroča. Pri večjem razmerju je na dnu grbina, na vsaki strani pa ena dolina; pri 1,6 sta dolini pri približno 51 stopinjah.
x: -120 .. 120 | 30 | θ [°]
y: -1,8 .. 0,6 | 0,3 | V/(mgR)
drsnik: p | 0 .. 3 | 0,1 | 1,6 | razmerje ω²R/g
f: -cos(0,01745329*x) - 0,5*p*sin(0,01745329*x)^2 | modra debelo
podnapis: Efektivna potencialna energija pri ω²R/g = {p}
:::

Dolina krivulje je stabilna lega: po majhnem odmiku kroglica ostane blizu nje, ob dušenju pa se vanjo vrne. Grbina je nestabilna. Prehod med eno in dvema dolinama je pri $\omega_k = \sqrt{g/R}$. Za $R = 0{,}10\,\mathrm{m}$ je to $9{,}90\,\mathrm{s^{-1}}$ oziroma $94{,}6$ vrtljaja na minuto. Pri $120$ vrtljajih je $\cos\theta_0 = 0{,}621$ in $\theta_0 = 51{,}6^\circ$.

Spodaj krivuljo povežemo s kroglico na obroču. Najprej napovej, kje se kroglica umiri pri $140$ vrtljajih na minuto, in obroč zavrti. Nato vrtljaje počasi zmanjšuj in opazuj, kaj se zgodi z dolinama in s kroglico, ko greš pod $95$.

:::skica kroglica-na-obrocu/dolini
opis: Interaktivna skica. Levo je navpičen obroč s polmerom 10 cm in kroglico, desno njena efektivna potencialna energija. Učenec izbere vrtljaje, na začetku 140 na minuto, napove kot in obroč zavrti. Do 94,6 vrtljaja ima krivulja eno dolino na dnu obroča, nad to mejo dve; pri 100 vrtljajih sta pri 27 stopinjah levo in desno, pri 120 pri 52, pri 140 pri 63. Kroglica se umiri v eni od njiju.
:::

### Kaj se ohranja

**Definicija.** $p_j = \frac{\partial L}{\partial\dot q_j}$ je **posplošeni impulz**. Koordinata je **ciklična**, če $L$ ni odvisna od nje.

**Izrek.** Če na desni strani Lagrangeove enačbe ni dodatne sile $Q_j$, se impulz ciklične koordinate ohranja. **Dokaz.** $\dot p_j = \frac{\partial L}{\partial q_j} = 0$. $\blacksquare$

**Izrek.** Če $L$ ni eksplicitno odvisna od časa in dodatnih sil $Q_j$ ni, se ohranja **energijska funkcija**

$$h = \sum_j\dot q_j\frac{\partial L}{\partial\dot q_j} - L$$

**Dokaz.** Po verižnem pravilu je

$$\frac{\mathrm dL}{\mathrm dt} = \sum_j\left(\frac{\partial L}{\partial q_j}\dot q_j + p_j\ddot q_j\right) + \frac{\partial L}{\partial t}$$

Zaradi Lagrangeovih enačb je $\frac{\partial L}{\partial q_j} = \dot p_j$, zato je oklepaj enak $\frac{\mathrm d}{\mathrm dt}(p_j\dot q_j)$. Prenesemo ga na drugo stran in ostane $\frac{\mathrm dh}{\mathrm dt} = -\frac{\partial L}{\partial t}$. $\blacksquare$

Če zveze $\mathbf r_i(q)$ ne vsebujejo časa in $V$ ni odvisna od hitrosti, je $h = T + V$. Tedaj je namreč $T$ kvadratna v hitrostih, zato je $\sum_j\dot q_j\frac{\partial T}{\partial\dot q_j} = 2T$ in $h = 2T - (T - V)$. Pri obroču z motorjem zveza vsebuje čas in $h$ ni enaka energiji: $T + V = h + mR^2\omega^2\sin^2\theta$. Ko se kroglica oddaljuje od osi, energija $T + V$ raste; prirastek prispeva motor.

:::premisli
Nihalo ima Lagrangeovo funkcijo $L$, odvisno od $\theta$ in $\dot\theta$. Sošolec jo pomnoži z $2$ in ji prišteje še $5\dot\theta$. Ali bo dobil napačno gibanje?
---
Ne. Faktor $2$ se krajša, odvod dodatka po $\dot\theta$ je konstanta $5$, njen časovni odvod pa je nič. Splošno smemo $L$ prišteti časovni odvod poljubne funkcije koordinat in časa.
:::

### Ko silo vezi vendarle potrebujemo

Obdržimo odvečne koordinate in vezi $f_a(q, t) = 0$ pustimo zapisane posebej. Premiki $\delta q_j$ zdaj niso več neodvisni, zadoščajo zvezam $\sum_j\frac{\partial f_a}{\partial q_j}\,\delta q_j = 0$. Vsako pomnožimo s poljubnim številom $\lambda_a$ (**Lagrangeov množitelj**) in jo odštejemo od d'Alembertove vsote.

Vsaka vez naredi en premik odvisen od drugih. Množitelje izberemo tako, da so koeficienti pri teh odvisnih premikih enaki nič. Preostali premiki so neodvisni, zato so tudi njihovi koeficienti nič. Za vsak $j$ torej velja

$$\frac{\mathrm d}{\mathrm dt}\frac{\partial L}{\partial\dot q_j} - \frac{\partial L}{\partial q_j} = \sum_a\lambda_a\frac{\partial f_a}{\partial q_j}$$

Desna stran je posplošena sila vezi. Neznanke so koordinate in množitelji, enačbe pa Lagrangeove in enačbe vezi.

Zgled je nihalo na vrvi z vezjo $r - l = 0$. V $L = \frac{1}{2}m(\dot r^2 + r^2\dot\theta^2) + mgr\cos\theta$ pustimo $r$ spremenljiv in zapišemo enačbo zanj: $m\ddot r - mr\dot\theta^2 - mg\cos\theta = \lambda$. Šele zdaj vstavimo $r = l$ in dobimo $\lambda = -m(l\dot\theta^2 + g\cos\theta)$, silo v vrvi; negativni predznak pove, da kaže proti obesišču.

### Postopek

(1) Preštej prostostne stopnje in izberi koordinate. (2) Zapiši lege glede na inercialni sistem in jih odvajaj. (3) Sestavi $T$, $V$ in $L$. (4) Poišči ciklične koordinate in preveri, ali $L$ vsebuje čas. (5) Šele nato zapiši preostale Lagrangeove enačbe. (6) Rezultat preizkusi v znanem limitnem primeru.

## Rešeni primeri

### Primer 1 (lažji): koliko tehta škripec

V laboratoriju z Atwoodovim padalom merijo težni pospešek. Čez škripec s polmerom $r = 4{,}0\,\mathrm{cm}$ in vztrajnostnim momentom $J = 4{,}0 \cdot 10^{-5}\,\mathrm{kg\,m^2}$ teče lahka vrv, ki ne spodrsava. Na njej visita uteži $m_1 = 0{,}210\,\mathrm{kg}$ in $m_2 = 0{,}200\,\mathrm{kg}$. Senzor izmeri pospešek $a = 0{,}226\,\mathrm{m/s^2}$. Trenje v ležaju zanemari. Kolikšen $g$ sledi iz meritve in kolikšnega bi dobili, če bi na škripec pozabili?

**Podatki:** $m_1 = 0{,}210\,\mathrm{kg}$, $m_2 = 0{,}200\,\mathrm{kg}$, $r = 0{,}040\,\mathrm{m}$, $J = 4{,}0 \cdot 10^{-5}\,\mathrm{kg\,m^2}$, $a = 0{,}226\,\mathrm{m/s^2}$
**Iščemo:** $g$ s škripcem in brez njega

:::formula
$L = \frac{1}{2}\left(m_1 + m_2 + \dfrac{J}{r^2}\right)\dot x^2 + (m_1 - m_2)gx$
:::

**Rešitev:**

1. Vrv je neraztegljiva in ne spodrsava, zato zadošča ena koordinata: $x$ naj bo pot uteži $m_1$ navzdol. Druga utež se dvigne za $x$, škripec se vrti s kotno hitrostjo $\dot x/r$.
2. Kinetična energija škripca je $\frac{1}{2}J\dot x^2/r^2$. Obnaša se kot dodatna masa $J/r^2 = \dfrac{4{,}0 \cdot 10^{-5}}{0{,}040^2} = 0{,}025$ (v $\mathrm{kg}$).
3. Lagrangeova enačba je $\left(m_1 + m_2 + \dfrac{J}{r^2}\right)\ddot x = (m_1 - m_2)g$. Sil v vrvi ni bilo treba omeniti.
4. Izrazimo $g$: $\dfrac{0{,}226 \cdot 0{,}435}{0{,}010} \approx 9{,}83$ (v $\mathrm{m/s^2}$).
5. Brez škripca bi bilo $\dfrac{0{,}226 \cdot 0{,}410}{0{,}010} \approx 9{,}27$ (v $\mathrm{m/s^2}$).
6. Odgovor: meritev da $9{,}83\,\mathrm{m/s^2}$. Kdor na škripec pozabi, dobi $9{,}27\,\mathrm{m/s^2}$, skoraj $6\,\%$ premalo.

### Primer 2: klada na vozičku, ki uhaja

Na gladki vodoravni progi miruje voziček z maso $M = 2{,}0\,\mathrm{kg}$. Na njem je gladka klančina z naklonom $\alpha = 30^\circ$, na njej miruje klada z maso $m = 0{,}50\,\mathrm{kg}$. Klado spustimo in po klančini zdrsne za $d = 0{,}40\,\mathrm{m}$. S kolikšnim pospeškom se giblje voziček, koliko časa klada drsi in za koliko se voziček medtem premakne?

**Podatki:** $M = 2{,}0\,\mathrm{kg}$, $m = 0{,}50\,\mathrm{kg}$, $\alpha = 30^\circ$, $d = 0{,}40\,\mathrm{m}$, $g = 9{,}81\,\mathrm{m/s^2}$
**Iščemo:** $\ddot X$, čas $t$, premik vozička $\Delta X$

:::risba skica
opis: Voziček s klančino na vodoravni progi. Klančina se spušča v desno pod kotom α, na njej je klada m. Koordinata X meri lego vozička od stalne točke na progi, koordinata s pa pot klade navzdol po klančini.
območje: -0,4; -0,7 .. 4,4; 2,6
enota: 58
črta: -0,3; -0,2 -> 4,3; -0,2 | siva
lik: 0,6; 0 -> 3,6; 0 -> 0,6; 1,732 | modra
krog: 1,1; -0,1 | 0,1 | siva
krog: 3,1; -0,1 | 0,1 | siva
lik: 1,1; 1,443 -> 1,533; 1,193 -> 1,683; 1,453 -> 1,25; 1,703 | oranžna
napis: 1,39; 1,448 | m | sredina
napis: 1,2; 0,6 | M | sredina
napis: 2,85; 0,2 | α | sredina
puščica: 1,95; 1,3 -> 2,6; 0,925 | s | nad desno
puščica: -0,3; -0,45 -> 0,6; -0,45 | X | pod
podnapis: X merimo od tal, s pa vzdolž klančine
:::

:::formula
$L = \frac{1}{2}(M + m)\dot X^2 + m\dot X\dot s\cos\alpha$ $+ \frac{1}{2}m\dot s^2 + mgs\sin\alpha$
:::

**Rešitev:**

1. Koordinati sta $X$ (lega vozička) in $s$ (pot klade po klančini, navzdol v desno). Glede na **tla** ima klada vodoravno hitrost $\dot X + \dot s\cos\alpha$ in navpično $\dot s\sin\alpha$. Vsota kvadratov da mešani člen $2\dot X\dot s\cos\alpha$.
2. $X$ v $L$ ne nastopa, je ciklična. Njen impulz $(M + m)\dot X + m\dot s\cos\alpha$ se ohranja in je enak nič, ker je sistem miroval. To je vodoravna gibalna količina.
3. Enačba za $s$ je $\ddot s + \ddot X\cos\alpha = g\sin\alpha$. Vstavimo $\ddot X = -\dfrac{m\cos\alpha}{M + m}\,\ddot s$ in dobimo
   $$\ddot s = \frac{(M + m)g\sin\alpha}{M + m\sin^2\alpha}$$
4. Številsko je $\dfrac{2{,}5 \cdot 9{,}81 \cdot 0{,}5}{2{,}0 + 0{,}5 \cdot 0{,}25} \approx 5{,}77$ (v $\mathrm{m/s^2}$). Na negibni klančini bi bilo $4{,}905\,\mathrm{m/s^2}$; to dobimo tudi iz formule, ko gre $M$ proti neskončno.
5. Pospešek vozička je $-\dfrac{0{,}5 \cdot 0{,}8660 \cdot 5{,}771}{2{,}5} \approx -1{,}00$ (v $\mathrm{m/s^2}$).
6. Čas je $t = \sqrt{2d/\ddot s} = \sqrt{0{,}80/5{,}771} \approx 0{,}372\,\mathrm{s}$.
7. Premik dobimo kar iz ohranjenega impulza: $\Delta X = -\dfrac{m d\cos\alpha}{M + m} = -\dfrac{0{,}5 \cdot 0{,}40 \cdot 0{,}8660}{2{,}5} \approx -0{,}069$ (v metrih).
8. Odgovor: voziček pospešuje z $1{,}00\,\mathrm{m/s^2}$ v levo, klada drsi $0{,}37\,\mathrm{s}$, voziček se premakne za $6{,}9\,\mathrm{cm}$. Premik ni odvisen od $g$.

### Primer 3 (izpitna raven): plošček na mizi, utež pod njo

Plošček z maso $m_1 = 0{,}30\,\mathrm{kg}$ drsi po gladki vodoravni mizi. Lahka vrv teče od njega skozi gladko luknjico v mizi do uteži $m_2 = 0{,}20\,\mathrm{kg}$, ki visi in se giblje samo navpično. Vrv ostane napeta. (a) Zapiši $L$ in ohranjeni količini. (b) S kolikšno hitrostjo mora plošček krožiti na razdalji $r_0 = 0{,}40\,\mathrm{m}$? (c) Na tej razdalji ga poženemo pravokotno na vrv z $v_0 = 2{,}64\,\mathrm{m/s}$. Do katere največje razdalje seže? (d) Krožeči plošček iz (b) rahlo sunemo proti luknjici. S kolikšnim nihajnim časom niha razdalja $r$?

**Podatki:** $m_1 = 0{,}30\,\mathrm{kg}$, $m_2 = 0{,}20\,\mathrm{kg}$, $r_0 = 0{,}40\,\mathrm{m}$, $v_0 = 2{,}64\,\mathrm{m/s}$, $g = 9{,}81\,\mathrm{m/s^2}$
**Iščemo:** $L$, hitrost kroženja $v_k$, največja razdalja $r_m$, nihajni čas $t_r$

:::formula
$L = \frac{1}{2}(m_1 + m_2)\dot r^2 + \frac{1}{2}m_1r^2\dot\varphi^2 - m_2gr$
:::

**Rešitev:**

1. (a) Telesi imata $6$ koordinat, vezi so štiri: plošček je na mizi, utež na navpičnici (dve enačbi), dolžina vrvi je stalna. Ostaneta $r$ in $\varphi$. Ko se $r$ poveča, se utež dvigne za enako, od tod člen $-m_2gr$ in skupna masa pri $\dot r^2$.
2. $\varphi$ je ciklična, zato se ohranja $\Gamma = m_1r^2\dot\varphi$, vrtilna količina. $L$ ne vsebuje časa in zveze z legami prav tako ne, zato se ohranja tudi energija $T + V$.
3. Enačba za $r$ je $(m_1 + m_2)\ddot r = m_1r\dot\varphi^2 - m_2g$.
4. (b) Pri kroženju je $\ddot r = 0$, torej $m_1v_k^2/r_0 = m_2g$. Hitrost je $v_k = \sqrt{\dfrac{0{,}20 \cdot 9{,}81 \cdot 0{,}40}{0{,}30}} \approx 1{,}62\,\mathrm{m/s}$.
5. (c) V skrajni legi je $\dot r = 0$, hitrost pa zaradi ohranjene $\Gamma$ enaka $v_0r_0/r$. Energijska enačba je $\frac{1}{2}m_1v_0^2\left(1 - \dfrac{r_0^2}{r^2}\right) = m_2g(r - r_0)$.
6. Delimo z $r - r_0$ (rešitev $r = r_0$ je začetna lega) in uredimo v $m_2gr^2 - \frac{1}{2}m_1v_0^2(r + r_0) = 0$, številsko $1{,}962r^2 - 1{,}0454r - 0{,}4182 = 0$. Pozitivna rešitev je $r_m \approx 0{,}80\,\mathrm{m}$.
7. (d) V enačbo iz koraka 3 vstavimo $\dot\varphi = \Gamma/(m_1r^2)$ in dobimo $(m_1 + m_2)\ddot r = \dfrac{\Gamma^2}{m_1r^3} - m_2g$. Sunek proti luknjici $\Gamma$ ne spremeni.
8. Za majhen odmik $u = r - r_0$ desno stran razvijemo. V ravnovesju je $\Gamma^2/(m_1r_0^3) = m_2g$, odvod prvega člena je $-3m_2g/r_0$, zato je $\ddot u = -\omega_r^2u$ z
   $$\omega_r^2 = \frac{3m_2g}{(m_1 + m_2)r_0}$$
9. Številsko je $\omega_r^2 = \dfrac{3 \cdot 0{,}20 \cdot 9{,}81}{0{,}50 \cdot 0{,}40} = 29{,}43$ (v $\mathrm{s^{-2}}$) in $t_r = 2\pi/\sqrt{29{,}43} \approx 1{,}16\,\mathrm{s}$.
10. Odgovor: plošček kroži z $1{,}62\,\mathrm{m/s}$. Pri $2{,}64\,\mathrm{m/s}$ seže do $0{,}80\,\mathrm{m}$. Razdalja niha z nihajnim časom $1{,}16\,\mathrm{s}$, obhod pa traja $1{,}55\,\mathrm{s}$, zato se tir po enem obhodu ne sklene.

:::risba graf
opis: Efektivna potencialna energija ploščka in uteži pri začetni hitrosti 2,64 m/s v odvisnosti od razdalje r. Krivulja ima minimum pri približno 0,55 m. Vodoravna črtkana črta pri 1,83 J je celotna energija; krivuljo seka pri 0,40 m in pri 0,80 m, kjer se plošček obrne.
x: 0,3 .. 1 | 0,1 | r [m]
y: 1,2 .. 2,6 | 0,2 | energija [J]
f: 0,16727/x^2 + 1,962*x | modra debelo
f: 1,8302 | oranžna črtkano
točka: 0,4; 1,8302 | 0,40 m | nad desno
točka: 0,8; 1,8302 | 0,80 m | nad levo
podnapis: Razdalja r se giblje v dolini med 0,40 m in 0,80 m
:::

### Primer 4 – zdaj ti: nihalo kot merilnik pospeška

V vagonu visi nihalo, kroglica na lahki palici dolžine $l = 1{,}20\,\mathrm{m}$. Vlak na ravni progi spelje s stalnim pospeškom $a$. Nihalo se umiri v legi, odklonjeni za $7{,}0^\circ$ od navpičnice, nasproti smeri vožnje. Določi $a$ in nihajni čas majhnih nihanj okoli te lege.

**Podatki:** $l = 1{,}20\,\mathrm{m}$, odklon $7{,}0^\circ$, $g = 9{,}81\,\mathrm{m/s^2}$
**Iščemo:** $a$, nihajni čas $t_0$

:::formula
glede na tla: $x = \frac{1}{2}at^2 + l\sin\theta$, $\quad y = -l\cos\theta$
:::

**Rešitev:**

1. Prostostna stopnja je ena, kot $\theta$, pozitiven v smeri vožnje. Vez vsebuje čas, ker obesišče potuje.
2. Hitrosti glede na tla sta $\dot x = at + l\dot\theta\cos\theta$ in $\dot y = l\dot\theta\sin\theta$, zato je
   $$L = \tfrac{1}{2}ml^2\dot\theta^2 + mlat\dot\theta\cos\theta + \tfrac{1}{2}ma^2t^2 + mgl\cos\theta$$
3. Odvod $\frac{\partial L}{\partial\dot\theta} = ml^2\dot\theta + mlat\cos\theta$ odvajamo še po času. Člena z $mlat\dot\theta\sin\theta$ se v Lagrangeovi enačbi uničita in ostane $l\ddot\theta = -g\sin\theta - a\cos\theta$.
4. Naprej sam: iz ravnovesja določi $a$, nato enačbo razvij okoli ravnovesne lege.

:::premisli
Nihalo visi v vagonu, ki spelje s stalnim pospeškom $a$. Kot $\theta$ merimo od navpičnice, pozitiven je v smeri vožnje. Enačba gibanja je $l\ddot\theta = -g\sin\theta - a\cos\theta$. Nihalo z $l = 1{,}20\,\mathrm{m}$ se umiri pri $\theta_0 = -7{,}0^\circ$, $g = 9{,}81\,\mathrm{m/s^2}$. Kolikšna sta $a$ in nihajni čas majhnih nihanj okoli te lege?
---
V ravnovesju je $\tan\theta_0 = -a/g$, zato je $a = 9{,}81 \cdot \tan 7{,}0^\circ \approx 1{,}20\,\mathrm{m/s^2}$. Desno stran odvajamo po $\theta$ pri $\theta_0$: $-(g\cos\theta_0 - a\sin\theta_0) = -\sqrt{g^2 + a^2}$. Nihalo torej niha, kot bi bil težni pospešek $\sqrt{9{,}81^2 + 1{,}20^2} \approx 9{,}88\,\mathrm{m/s^2}$. Nihajni čas je $2\pi\sqrt{1{,}20/9{,}88} \approx 2{,}19\,\mathrm{s}$, malenkost manj kot v mirujočem vagonu ($2{,}20\,\mathrm{s}$).
:::

## Pogoste napake

- **Hitrost, merjena v pospešenem sistemu.** V Primeru 2 je mamljivo zapisati $T = \frac{1}{2}M\dot X^2 + \frac{1}{2}m\dot s^2$, ker klada po klančini drsi s hitrostjo $\dot s$. To je njena hitrost glede na voziček. Lege zapiši glede na tla in jih šele nato odvajaj.
- **»$L$ je energija, torej se ohranja.«** $L = T - V$ se praviloma spreminja. Ohranja se $h$, če $L$ ne vsebuje časa, pa še ta ni nujno enaka $T + V$.
- **Popoln odvod, narejen na pol.** V odvodu $\frac{\mathrm d}{\mathrm dt}(mr^2\dot\varphi)$ je poleg $mr^2\ddot\varphi$ tudi člen $2mr\dot r\dot\varphi$. Operator $\frac{\mathrm d}{\mathrm dt}$ odvaja vse, kar je odvisno od časa, tudi koordinate.
- **Vez, vstavljena prezgodaj.** Kdor v $L$ takoj zapiše $r = l$, dobi pravilno gibanje, sile v vrvi pa iz tega $L$ ne more več prebrati. Za silo obdrži $r$ in uporabi množitelj.
- **Ciklična koordinata pomeni stalno hitrost.** Ohranja se *impulz*. Pri ploščku na mizi je $\Gamma = m_1r^2\dot\varphi$ stalna, $\dot\varphi$ pa se spreminja z $r$.

## Povzetek

- **Prostostne stopnje:** $n = 3N - k$, toliko je posplošenih koordinat.
- **Lagrangeova enačba** z $L = T - V$ v inercialnem sistemu:

$$\frac{\mathrm d}{\mathrm dt}\frac{\partial L}{\partial\dot q_j} - \frac{\partial L}{\partial q_j} = 0$$

- **Ciklična koordinata:** njen impulz $p_j$ se ohranja.
- **Energijska funkcija** $h$ se ohranja, če $L$ ni eksplicitno odvisna od časa.
- **Lagrangeov množitelj** da silo vezi.

## Za izpit

Znati moraš povedati:

- kaj so holonomna vez, prostostna stopnja, posplošena koordinata in idealna vez;
- izpeljavo Lagrangeovih enačb iz d'Alembertovega načela, s pogoji za vezi in sile;
- definicijo posplošenega impulza in dokaz, da se impulz ciklične koordinate ohranja;
- definicijo energijske funkcije $h$, dokaz njenega ohranjanja in pogoja, pri katerih je $h = T + V$;
- kako z Lagrangeovimi množitelji dobiš silo vezi.

### Naloga 1

Tanek obroč s polmerom $R = 0{,}20\,\mathrm{m}$ se lahko prosto vrti okoli navpičnega premera; njegov vztrajnostni moment okoli te osi je $J = 2{,}0 \cdot 10^{-3}\,\mathrm{kg\,m^2}$. Po njem brez trenja drsi kroglica z maso $m = 0{,}050\,\mathrm{kg}$. Na začetku je kroglica na vrhu, obroč se vrti s kotno hitrostjo $\omega_0 = 10\,\mathrm{s^{-1}}$, motorja ni. Neznaten sunek kroglico premakne z vrha. (a) Zapiši $L$ in ohranjeni količini. (b) Kolikšni sta kotna hitrost obroča in hitrost kroglice glede na obroč, ko gre kroglica skozi višino središča? (c) Kolikšna bi bila slednja, če bi motor vzdrževal $\omega = 10\,\mathrm{s^{-1}}$, in koliko dela bi do tja opravil? Vzemi $g = 9{,}81\,\mathrm{m/s^2}$.

**Rešitev:**

1. (a) Prostostni stopnji sta dve: kot $\theta$ od dna in zasuk obroča $\varphi$. Lagrangeova funkcija je $L = \frac{1}{2}J\dot\varphi^2 + \frac{1}{2}mR^2(\dot\theta^2 + \dot\varphi^2\sin^2\theta) + mgR\cos\theta$.
2. $\varphi$ je ciklična, zato se ohranja $p_\varphi = (J + mR^2\sin^2\theta)\dot\varphi$. Vezi ne vsebujejo časa, zato se ohranja tudi energija $T + V$.
3. (b) Na vrhu je $\sin\theta = 0$, v višini središča je $\sin\theta = 1$. Ker je $mR^2 = 0{,}050 \cdot 0{,}20^2 = 0{,}0020$ (v $\mathrm{kg\,m^2}$), torej enako $J$, se kotna hitrost prepolovi: $\dot\varphi = 5{,}0\,\mathrm{s^{-1}}$.
4. Kroglica se spusti za $R$. Energija da $\frac{1}{2}m(R\dot\theta)^2 = \frac{1}{2}J\omega_0^2 + mgR - \frac{1}{2}(J + mR^2)\dot\varphi^2$.
5. Desna stran je $0{,}1000 + 0{,}0981 - 0{,}0500 = 0{,}1481$ (v $\mathrm{J}$), zato je $R\dot\theta = \sqrt{2 \cdot 0{,}1481/0{,}050} \approx 2{,}43\,\mathrm{m/s}$.
6. (c) Z motorjem je $\varphi = \omega t$ vez s časom, ena prostostna stopnja odpade. Ohranja se $h = \frac{1}{2}mR^2\dot\theta^2 - \frac{1}{2}mR^2\omega^2\sin^2\theta - mgR\cos\theta$.
7. Med vrhom in višino središča sledi $(R\dot\theta)^2 = R^2\omega^2 + 2gR = 4{,}0 + 3{,}924 = 7{,}924$ (v $\mathrm{m^2/s^2}$) in $R\dot\theta \approx 2{,}81\,\mathrm{m/s}$.
8. Energija kroglice je $h + mR^2\omega^2\sin^2\theta$. Od vrha do višine središča naraste za $0{,}0020 \cdot 10^2 = 0{,}20$ (v $\mathrm{J}$), toliko dela opravi motor.
9. Odgovor: prosti obroč se upočasni na $5{,}0\,\mathrm{s^{-1}}$, kroglica ima glede nanj $2{,}43\,\mathrm{m/s}$. Z motorjem bi imela $2{,}81\,\mathrm{m/s}$, motor bi opravil $0{,}20\,\mathrm{J}$ dela.

### Naloga 2

Kamenček miruje na vrhu gladke polkrogle s polmerom $R = 1{,}50\,\mathrm{m}$, ki je z ravno ploskvijo pritrjena na vodoravna tla. Neznaten sunek ga premakne. Z Lagrangeovim množiteljem določi silo podlage v odvisnosti od kota $\theta$ od navpičnice, kot in hitrost, pri katerih kamenček polkroglo zapusti, in razdaljo od središča polkrogle, na kateri pade na tla. Vzemi $g = 9{,}81\,\mathrm{m/s^2}$.

**Rešitev:**

1. Obdržimo obe koordinati, $r$ in $\theta$, vez je $f = r - R = 0$. Lagrangeova funkcija je $L = \frac{1}{2}m(\dot r^2 + r^2\dot\theta^2) - mgr\cos\theta$.
2. Enačba za $r$ je $m\ddot r - mr\dot\theta^2 + mg\cos\theta = \lambda$. Zdaj vstavimo vez, $r = R$ in $\ddot r = 0$: $\lambda = mg\cos\theta - mR\dot\theta^2$. Ker je $\partial f/\partial r = 1$, je $\lambda$ kar sila podlage v smeri navzven.
3. Podlaga miruje in je gladka, zato se energija ohranja: $\frac{1}{2}R\dot\theta^2 = g(1 - \cos\theta)$. Sledi
   $$\lambda = mg(3\cos\theta - 2)$$
4. Podlaga lahko kamenček le odriva, zato velja vez do $\lambda = 0$. To je pri $\cos\theta = \frac{2}{3}$, torej $\theta \approx 48{,}2^\circ$. Hitrost je tam $v = \sqrt{2gR/3} = \sqrt{9{,}81} \approx 3{,}13\,\mathrm{m/s}$.
5. Naprej leti prosto. Začetna lega je $x_0 = R\sin\theta \approx 1{,}118\,\mathrm{m}$ in $y_0 = R\cos\theta = 1{,}00\,\mathrm{m}$. Hitrost kaže po tangenti: vodoravno $v\cos\theta \approx 2{,}088\,\mathrm{m/s}$, navzdol $v\sin\theta \approx 2{,}335\,\mathrm{m/s}$.
6. Čas do tal je pozitivna rešitev enačbe $4{,}905t^2 + 2{,}335t - 1{,}00 = 0$, to je $t \approx 0{,}272\,\mathrm{s}$.
7. Razdalja je $1{,}118 + 2{,}088 \cdot 0{,}2724 \approx 1{,}69$ (v metrih).
8. Odgovor: sila podlage je $mg(3\cos\theta - 2)$, kamenček odleti pri $48{,}2^\circ$ s hitrostjo $3{,}13\,\mathrm{m/s}$ in pade $1{,}69\,\mathrm{m}$ od središča, $19\,\mathrm{cm}$ od roba polkrogle.

### Naloga 3

a) Navedi d'Alembertovo načelo in iz njega izpelji Lagrangeove enačbe za sistem z eno prostostno stopnjo. b) Dokaži, da $L$ in $L' = L + \dfrac{\mathrm dF(q, t)}{\mathrm dt}$ dasta isto enačbo gibanja. c) Utemelji, ali drži: »Če se ohranja energijska funkcija $h$, se ohranja tudi mehanska energija $T + V$.«

**Rešitev:**

1. a) Načelo: pri idealnih vezeh je $\sum_i(\mathbf F_i - m_i\ddot{\mathbf r}_i)\cdot\delta\mathbf r_i = 0$ za vsak virtualni premik. Pri eni koordinati je $\delta\mathbf r_i = \frac{\partial\mathbf r_i}{\partial q}\delta q$.
2. Prvi člen da $Q\,\delta q$ s $Q = \sum_i\mathbf F_i\cdot\frac{\partial\mathbf r_i}{\partial q}$. V drugem uporabimo $\frac{\partial\dot{\mathbf r}_i}{\partial\dot q} = \frac{\partial\mathbf r_i}{\partial q}$ in $\frac{\mathrm d}{\mathrm dt}\frac{\partial\mathbf r_i}{\partial q} = \frac{\partial\dot{\mathbf r}_i}{\partial q}$, zato je enak $\left(\frac{\mathrm d}{\mathrm dt}\frac{\partial T}{\partial\dot q} - \frac{\partial T}{\partial q}\right)\delta q$.
3. $\delta q$ je poljuben, zato je $\frac{\mathrm d}{\mathrm dt}\frac{\partial T}{\partial\dot q} - \frac{\partial T}{\partial q} = Q$. Pri $Q = -\frac{\partial V}{\partial q}$ in $V(q, t)$ je to Lagrangeova enačba za $L = T - V$.
4. b) Dodatek je $D = \frac{\partial F}{\partial q}\dot q + \frac{\partial F}{\partial t}$. Njegov odvod po $\dot q$ je $\frac{\partial F}{\partial q}$.
5. Časovni odvod tega je $\frac{\partial^2F}{\partial q^2}\dot q + \frac{\partial^2F}{\partial t\,\partial q}$. Enako je $\frac{\partial D}{\partial q}$, saj sta mešana odvoda gladke funkcije enaka. Prispevek dodatka k Lagrangeovi enačbi je zato nič.
6. c) Trditev ne drži. Pri obroču, ki ga motor vrti s stalno $\omega$, $L$ ne vsebuje časa in se $h$ ohranja, energija $T + V = h + mR^2\omega^2\sin^2\theta$ pa se spreminja s $\theta$. Sklep velja, če zveze $\mathbf r_i(q)$ ne vsebujejo časa in $V$ ni odvisna od hitrosti, ker je takrat $h = T + V$.

## Drugače: Z analogijo

Strojevodja in geodet opisujeta isti vlak. Geodet zapisuje tri koordinate in mora za vsako vedeti, s kolikšno silo tirnice potiskajo vlak vstran. Strojevodji zadošča eno število, **kilometer proge**. Ovinki so skriti v zvezi med kilometrom in lego, sila tirnic vstran pa ga pri vožnji ne zanima, ker velikosti hitrosti ne spreminja. Kilometer proge je posplošena koordinata.

Ni treba, da je koordinata dolžina. Lahko je zasuk kolesa ali čas, ki bi ga porabil pešec. Lagrangeova enačba ima pri vsaki izbiri isto obliko. Newtonova je nima: v kotih se pojavijo dodatni členi, ki si jih je treba zapomniti. Tukaj jih naredi odvajanje samo.

Vzdrževalca proge pa zanima natanko tisto, kar strojevodja izpusti: s kolikšno silo vlak pritiska na tirnice. Zato mora dovoliti, vsaj v mislih, da bi se vlak premaknil iz proge, in vprašati, kaj ga zadrži. To je vloga **Lagrangeovega množitelja**.

Kje se analogija ustavi? Če progo samo premikamo, na primer vlakec na vrteči se plošči, tirnice vlaku lahko dodajajo energijo. Strojevodja še vedno potrebuje eno število, a energija $T + V$ se v splošnem ne ohranja več.

## Drugače: Uporaba v stroki

**Robotika.** Lego robotske roke podajo koti v sklepih. Iz $T$ in $V$ sledi enačba, ki pove, kolikšne navore morajo dati motorji za želeno gibanje; sile v ležajih v njej ne nastopajo. Mešani členi hitrosti pojasnijo, zakaj hiter zamah enega sklepa sune drugega.

**Računalniška kemija.** Pri simulaciji vode vezi O–H nihajo tako hitro, da bi zahtevale zelo kratek časovni korak. Pogosto jih zato obravnavajo kot vezi s stalno dolžino. Postopek SHAKE po vsakem koraku poišče Lagrangeove množitelje, pri katerih so dolžine spet pravilne.

**Merilna tehnika.** V mikromehanskem žiroskopu niha drobna masa. V sistemu, ki se vrti skupaj s čipom, da $L$, zapisana s hitrostmi glede na inercialni sistem, člen, ki poveže nihanji v dveh pravokotnih smereh. Nihanje v drugi smeri je merilo za kotno hitrost.

**Fizika.** Isti postopek, uporabljen na poljih namesto na koordinatah, da Maxwellove enačbe. Teorije osnovnih delcev običajno zapišejo kar z Lagrangeovo funkcijo.

## Drugače: Bolj natančno

**Načelo stacionarne akcije.** Do istih enačb pridemo brez sil. Med vsemi gladkimi potmi $q(t)$, ki se ob časih $t_1$ in $t_2$ začnejo in končajo v istih legah, so dejanske natanko tiste, pri katerih je **akcija**

$$S = \int_{t_1}^{t_2}L(q, \dot q, t)\,\mathrm dt$$

stacionarna. Pot spremenimo za $\delta q(t)$, ki je na krajiščih nič, in drugi člen integriramo po delih:

$$\delta S = \int_{t_1}^{t_2}\left(\frac{\partial L}{\partial q} - \frac{\mathrm d}{\mathrm dt}\frac{\partial L}{\partial\dot q}\right)\delta q\,\mathrm dt$$

Ker je $\delta q$ poljubna, mora biti oklepaj nič. Akcija ni nujno najmanjša, zadošča, da se v prvem redu ne spremeni. Od tod je takoj jasno, zakaj dodatek $\frac{\mathrm dF}{\mathrm dt}$ ne vpliva na gibanje: akciji prišteje le razliko vrednosti $F$ na krajiščih.

**Izrek Noetherjeve.** Naj se $L$ pri premiku koordinat $q_j \to q_j + \epsilon K_j(q)$ v prvem redu po $\epsilon$ ne spremeni. Potem se ohranja $\sum_jp_jK_j$. Dokaz je ena vrstica: časovni odvod te vsote je $\sum_j(\dot p_jK_j + p_j\dot K_j)$, kar je po Lagrangeovih enačbah ravno sprememba $L$, deljena z $\epsilon$. Simetrija za premik da gibalno količino, simetrija za zasuk vrtilno količino. Ciklična koordinata je poseben primer s $K_j = 1$ za eno koordinato.

**Sila, odvisna od hitrosti.** Magnetna sila nima potencialne energije $V(q, t)$, kljub temu pa obstaja Lagrangeova funkcija. Za delec z nabojem $e$ v poljih s potencialoma $\phi$ in $\mathbf A$ je pri hitrostih, majhnih v primerjavi s svetlobno,

$$L = \tfrac{1}{2}m\mathbf v^2 - e\phi + e\,\mathbf v\cdot\mathbf A$$

Posplošeni impulz je tedaj $\mathbf p = m\mathbf v + e\mathbf A$ in ni enak gibalni količini $m\mathbf v$.

## Preveri se

? Tanek kovanec se pokonci kotali po mizi brez zdrsa in pri tem poljubno zavija. Zakaj je njegova vez neholonomna?
- Ker trenje med kovancem in mizo opravlja delo.
~ Pri kotaljenju brez zdrsa se dotikališče trenutno ne giblje, zato lepenje na togi mizi ne opravlja dela.
+ Ker povezuje hitrosti in je ni mogoče integrirati v enačbo med koordinatami in časom.
- Ker je vez odvisna od časa.
~ Miza miruje. Tudi vez s časom je lahko holonomna, na primer obroč, ki ga vrti motor.
- Ker ima kovanec preveč koordinat.
~ Število koordinat o vrsti vezi ne odloča. Odloča, ali se omejitev da zapisati z legami.
> Kovanec lahko po zaviti poti pripelje na isto mesto z drugačnim zasukom. Zveze med lego in zasukom, ki bi veljala za vsako pot, zato ni.

? Razvrsti sisteme po številu prostostnih stopenj, od najmanjšega do največjega.
1. kroglica na obroču, ki ga motor vrti s stalno kotno hitrostjo
2. dvojno nihalo s togima palicama, ki niha v dani ravnini
3. knjiga, ki drsi po mizi in ves čas leži na isti ploskvi
4. dve točkasti telesi, povezani s togo palico, prosto v prostoru
5. prosto togo telo v prostoru
> Prostostnih stopenj je po vrsti $1$, $2$, $3$ (dve za lego, ena za zasuk), $3 \cdot 2 - 1 = 5$ in $6$ (tri za lego težišča, tri za zasuk).

? Kroglica na obroču s polmerom $10\,\mathrm{cm}$ se pri $120$ vrtljajih na minuto ustali $52^\circ$ od dna. Obroč zamenjamo z dvakrat manjšim, s polmerom $5\,\mathrm{cm}$, vrtljaji ostanejo enaki. Kje se kroglica ustali ob šibkem dušenju?
- Spet pri $52^\circ$, ker je kot odvisen le od vrtljajev.
~ V pogoju $\cos\theta_0 = g/(\omega^2R)$ nastopa tudi polmer. Od mase kot ni odvisen, od polmera pa je.
- Pri približno $26^\circ$, ker je polmer polovičen.
~ Kot ni sorazmeren s polmerom. Najprej preveri, ali enačba za $\cos\theta_0$ sploh ima rešitev.
+ Na dnu, ker je $\omega^2R$ manjši od $g$.
- Pri vrhu, ker je manjši obroč stabilnejši.
~ Vrh je nestabilna ravnovesna lega pri vsaki kotni hitrosti.
> Tu je $\omega^2R \approx 7{,}9\,\mathrm{m/s^2}$, manj kot $g$. Mejna hitrost za ta obroč je približno $134$ vrtljajev na minuto.

? Graf kaže efektivno potencialno energijo kroglice na vrtečem se obroču s polmerom $R = 0{,}20\,\mathrm{m}$. Z grafa odčitaj lego dolin in izračunaj kotno hitrost obroča v $\mathrm{s^{-1}}$. Vzemi $g = 9{,}81\,\mathrm{m/s^2}$.
:::risba graf
opis: Efektivna potencialna energija, deljena z mgR, od −120 do 120 stopinj. Na dnu obroča, pri kotu 0, je grbina z vrednostjo −1. Dolini z vrednostjo −1,25 sta natanko nad oznakama −60 in 60 stopinj.
x: -120 .. 120 | 30 | θ [°]
y: -1,5 .. 0 | 0,25 | V/(mgR)
f: -cos(0,01745329*x) - sin(0,01745329*x)^2 | modra debelo
:::
= 9,90 | 0,05
~ 7,00 | To je $\sqrt{g/R}$, mejna hitrost, pri kateri se kroglica šele začne dvigati; upoštevaj še kot.
~ 98,1 | To je kvadrat kotne hitrosti; manjka še koren.
~ 7,53 | Namesto kosinusa kota si uporabil sinus.
> Dolini sta pri $60^\circ$, zato je $\omega^2 = \dfrac{g}{R\cos 60^\circ} = 98{,}1\,\mathrm{s^{-2}}$ in $\omega \approx 9{,}90\,\mathrm{s^{-1}}$.

? Plošček na gladki mizi kroži na vrvi, ki teče skozi luknjico v mizi. Pri razdalji $0{,}30\,\mathrm{m}$ ima kotno hitrost $2{,}0\,\mathrm{s^{-1}}$. Vrv počasi potegnemo, da je razdalja $0{,}10\,\mathrm{m}$. Kolikšna je zdaj kotna hitrost, v $\mathrm{s^{-1}}$?
= 18 | 0,1
~ 6 | Predpostavil si, da se ohranja hitrost ali produkt $r\dot\varphi$; ohranja se $mr^2\dot\varphi$.
~ 2 | Ciklična koordinata pomeni stalen impulz, ne stalne kotne hitrosti.
~ 0,22 | Razmerje razdalj si obrnil: ko se razdalja zmanjša, se vrtenje pospeši.
> Kot $\varphi$ je ciklična koordinata tudi, ko dolžino vrvi spreminjamo. Zato je $\dot\varphi = 2{,}0 \cdot (0{,}30/0{,}10)^2 = 18\,\mathrm{s^{-1}}$.

:::simboli
n | število prostostnih stopenj | n = 3N - k | –
N | število točkastih teles | | –
k | število neodvisnih vezi | | –
i, j | zaporedni številki telesa in koordinate | | –
a | pospešek vagona ali uteži | | m/s^2 | v indeksu: številka vezi
L | Lagrangeova funkcija | L = T - V | J
T | kinetična energija | | J | hitrosti glede na inercialni sistem
V | potencialna energija | | J
V_{\mathrm{ef}} | efektivna potencialna energija | | J
t | čas | | s
t_1, t_2 | začetni in končni čas | | s
q, q_j | posplošena koordinata | | | dolžina, kot ali kaj drugega
\dot q, \dot q_j | posplošena hitrost | | | časovni odvod koordinate
\ddot q_j | drugi časovni odvod koordinate | |
\delta | znak za virtualno spremembo | | | ob zamrznjenem času
p_j | posplošeni impulz | p_j = \frac{\partial L}{\partial\dot q_j} |
Q_j | posplošena sila | |
h | energijska funkcija | | J
r_i | krajevni vektor telesa $i$ | | m
F_i | sila na telo $i$ brez sil vezi | | N
m_i | masa telesa $i$ | | kg
m | masa kroglice, klade ali delca | | kg
M | masa vozička | | kg
m_1, m_2 | masi uteži oziroma ploščka in uteži | | kg
f_a | funkcija vezi | f_a(q, t) = 0 |
\lambda_a, \lambda | Lagrangeov množitelj | | | v Nalogi 2 sila podlage
R | polmer obroča ali polkrogle | | m
r | razdalja od središča, v Primeru 1 polmer škripca | | m
\theta | kot od navpičnice | | rad
\dot\theta | kotna hitrost kroglice | | rad/s
\ddot\theta | kotni pospešek | | rad/s^2
\omega | kotna hitrost obroča | | s^{-1}
g | težni pospešek | | m/s^2
J | vztrajnostni moment | | kg\,m^2
x, y | koordinati telesa, v Primeru 1 pot uteži | | m
\dot x | hitrost uteži | | m/s
X | lega vozička | | m
\dot X | hitrost vozička | | m/s
s | pot klade po klančini | | m
\dot s | hitrost klade glede na voziček | | m/s
\ddot s | pospešek klade glede na voziček | | m/s^2
\alpha | naklon klančine | | rad
\dot r | radialna hitrost ploščka | | m/s
\Gamma | vrtilna količina ploščka | \Gamma = m_1r^2\dot\varphi | kg\,m^2/s
\varphi | polarni kot ploščka ali zasuk obroča | | rad
\dot\varphi | kotna hitrost ploščka ali obroča | | rad/s
\omega_r | krožna frekvenca nihanja razdalje | | s^{-1}
r_0 | razdalja pri kroženju | | m
l | dolžina nihala | | m
S | akcija | S = \int_{t_1}^{t_2}L\,\mathrm dt | J\,s
v | hitrost delca | | m/s
e | naboj delca | | A\,s
\phi | električni potencial | | V
A | vektorski potencial | | V\,s/m
d | znak za odvajanje | | | $\frac{\mathrm d}{\mathrm dt}$: odvod po času
:::

<<RACUN
vrednost: sqrt(9.81/0.1) | 9.905
vrednost: sqrt(9.81/0.1)*30/pi | 94.6
vrednost: 9.81/((120*pi/30)^2*0.1) | 0.621
vrednost: acos(9.81/((120*pi/30)^2*0.1))*180/pi | 51.6
vrednost: acos(9.81/((100*pi/30)^2*0.1))*180/pi | 26.5
vrednost: 0.00004/0.04^2 | 0.025
vrednost: 0.226*(0.21+0.2+0.025)/0.01 | 9.831
vrednost: 0.226*0.41/0.01 | 9.266
vrednost: 2.5*9.81*0.5/(2+0.5*0.25) | 5.7706
vrednost: 0.5*cos(pi/6)*5.7706/2.5 | 0.9995
vrednost: sqrt(0.8/5.7706) | 0.3723
vrednost: 0.5*0.4*cos(pi/6)/2.5 | 0.06928
vrednost: sqrt(0.2*9.81*0.4/0.3) | 1.6174
vrednost: (1.04544+sqrt(1.04544^2+4*1.962*0.418176))/(2*1.962) | 0.7994
vrednost: 3*0.2*9.81/(0.5*0.4) | 29.43
vrednost: 2*pi/sqrt(29.43) | 1.158
vrednost: 2*pi*0.4/1.6174 | 1.554
vrednost: 9.81*tan(7*pi/180) | 1.2045
vrednost: 2*pi*sqrt(1.2/sqrt(9.81^2+1.2045^2)) | 2.189
vrednost: 2*pi*sqrt(1.2/9.81) | 2.1975
enako: 0.05*0.2^2 | 0.002
vrednost: 0.002*10/(0.002+0.002) | 5
vrednost: sqrt(2*(0.5*0.002*100+0.05*9.81*0.2-0.5*0.004*25)/0.05) | 2.434
vrednost: sqrt(0.04*100+2*9.81*0.2) | 2.815
vrednost: 0.002*100 | 0.2
vrednost: acos(2/3)*180/pi | 48.19
vrednost: sqrt(2*9.81*1.5/3) | 3.132
vrednost: (-2.3345+sqrt(2.3345^2+4*4.905))/(2*4.905) | 0.2724
vrednost: 1.5*sqrt(5)/3+3.1321*(2/3)*0.2724 | 1.687
vrednost: (120*pi/30)^2*0.05 | 7.896
vrednost: sqrt(9.81/0.05)*30/pi | 133.8
vrednost: sqrt(9.81/(0.2*0.5)) | 9.905
vrednost: 2*(0.3/0.1)^2 | 18
>>
