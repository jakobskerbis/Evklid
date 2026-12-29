---
stanje: osnutek
avtor: AI
---

TODO: nedokončana lekcija, ni še za objavo. Preverjevalnik še ni bil zagnan.

## Zakaj se tega učimo

Na gladek žičnat obroč s polmerom $10\,\mathrm{cm}$ nataknemo kroglico. Obroč stoji pokonci, motor ga vrti okoli navpičnega premera. Vrtljaje počasi povečujemo in vsakič počakamo, da se kroglica umiri. Napovej, kako visoko zleze pri $90$, $100$ in $120$ vrtljajih na minuto.

| vrtljaji na minuto | kot od dna |
|---|---|
| $90$ | $0^\circ$ |
| $100$ | $27^\circ$ |
| $120$ | $52^\circ$ |

Do nekaj manj kot $95$ vrtljajev kroglica ostane na dnu, šele nato se začne dvigati. Še bolj čudno: težka in lahka kroglica se ustavita na istem mestu. (Kote smo izračunali, račun sledi.)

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

Kroglica miruje na dnu, na vrhu in, če je $\omega^2R > g$, pri $\cos\theta_0 = \frac{g}{\omega^2R}$. Giblje se, kot bi imela **efektivno potencialno energijo**

$$V_{\mathrm{ef}} = -mgR\cos\theta - \tfrac{1}{2}mR^2\omega^2\sin^2\theta$$

:::risba graf
opis: Efektivna potencialna energija kroglice, deljena z mgR, v odvisnosti od kota θ pri razmerju ω²R/g = {p}. Pri razmerju do 1 ima krivulja eno dolino na dnu obroča. Pri večjem razmerju je na dnu grbina, na vsaki strani pa ena dolina; pri 1,6 sta dolini pri približno 51 stopinjah.
x: -120 .. 120 | 30 | θ [°]
y: -1,8 .. 0,6 | 0,3 | V/(mgR)
drsnik: p | 0 .. 3 | 0,1 | 1,6 | razmerje ω²R/g
f: -cos(0,01745329*x) - 0,5*p*sin(0,01745329*x)^2 | modra debelo
podnapis: Efektivna potencialna energija pri ω²R/g = {p}
:::

Prehod je pri $\omega_k = \sqrt{g/R}$. Za $R = 0{,}10\,\mathrm{m}$ je to $9{,}90\,\mathrm{s^{-1}}$ oziroma $94{,}6$ vrtljaja na minuto. Pri $120$ vrtljajih je $\cos\theta_0 = 0{,}621$ in $\theta_0 = 51{,}6^\circ$.

### Kaj se ohranja

**Definicija.** $p_j = \frac{\partial L}{\partial\dot q_j}$ je **posplošeni impulz**. Koordinata je **ciklična**, če $L$ ni odvisna od nje. **Izrek.** Impulz ciklične koordinate se ohranja. **Dokaz.** $\dot p_j = \frac{\partial L}{\partial q_j} = 0$. $\blacksquare$

**Izrek.** Če $L$ ni eksplicitno odvisna od časa, se ohranja **energijska funkcija**

$$h = \sum_j\dot q_j\frac{\partial L}{\partial\dot q_j} - L$$

**Dokaz.** V $\frac{\mathrm dL}{\mathrm dt}$ zamenjamo $\frac{\partial L}{\partial q_j}$ z $\dot p_j$ in dobimo $\frac{\mathrm dh}{\mathrm dt} = -\frac{\partial L}{\partial t}$. $\blacksquare$

Če zveze $\mathbf r_i(q)$ ne vsebujejo časa in $V$ ni odvisna od hitrosti, je $h = T + V$. Pri obroču to ne velja: $E = h + mR^2\omega^2\sin^2\theta$, razliko plača motor.

:::premisli
Nihalo ima Lagrangeovo funkcijo $L$, odvisno od $\theta$ in $\dot\theta$. Sošolec jo pomnoži z $2$ in ji prišteje še $5\dot\theta$. Ali bo dobil napačno gibanje?
---
Ne. Faktor $2$ se krajša, odvod dodatka po $\dot\theta$ je konstanta $5$, njen časovni odvod pa je nič. Splošno smemo $L$ prišteti časovni odvod poljubne funkcije koordinat in časa.
:::

### Ko silo vezi vendarle potrebujemo

Obdržimo odvečne koordinate in vezi $f_a(q, t) = 0$ dodamo z **Lagrangeovimi množitelji** $\lambda_a$; desna stran je posplošena sila vezi:

$$\frac{\mathrm d}{\mathrm dt}\frac{\partial L}{\partial\dot q_j} - \frac{\partial L}{\partial q_j} = \sum_a\lambda_a\frac{\partial f_a}{\partial q_j}$$

Pri nihalu z vezjo $r - l = 0$ dobimo $\lambda = -m(l\dot\theta^2 + g\cos\theta)$, silo v vrvi proti obesišču.

## Rešeni primeri

TODO, števila so izračunana z node ($g = 9{,}81$):

- Primer 1, Atwoodovo padalo s škripcem: $m_1 = 0{,}210$, $m_2 = 0{,}200\,\mathrm{kg}$, $r = 4{,}0\,\mathrm{cm}$, $J = 4{,}0 \cdot 10^{-5}\,\mathrm{kg\,m^2}$, izmerjen $a = 0{,}226$; $g = 9{,}83$, brez škripca $9{,}27$.
- Primer 2, klada na gladkem vozičku: $M = 2{,}0$, $m = 0{,}50\,\mathrm{kg}$, $30^\circ$, pot $0{,}40\,\mathrm{m}$; pospešek vozička $1{,}00$, premik $6{,}9\,\mathrm{cm}$; $X$ je ciklična.
- Primer 3, plošček na mizi z utežjo pod njo: $m_1 = 0{,}30$, $m_2 = 0{,}20\,\mathrm{kg}$, $r_0 = 0{,}40\,\mathrm{m}$; kroži z $1{,}62\,\mathrm{m/s}$; pri $2{,}64\,\mathrm{m/s}$ seže do $0{,}80\,\mathrm{m}$; radialni nihajni čas $1{,}16\,\mathrm{s}$, obhod $1{,}55\,\mathrm{s}$.
- Primer 4 – zdaj ti, nihalo v pospešenem vagonu: $l\ddot\theta = -g\sin\theta - a\cos\theta$; $7{,}0^\circ$ da $a = 1{,}20$.

## Pogoste napake

- **Hitrost, merjena v pospešenem sistemu.** Lege zapiši glede na tla in jih šele nato odvajaj.
- **»$L$ je energija.«** $L = T - V$ se praviloma spreminja; ohranja se $h$, če $L$ ne vsebuje časa.
- **Popoln odvod, narejen na pol.** V odvodu $mr^2\dot\varphi$ po času je tudi člen $2mr\dot r\dot\varphi$.
- **Vez, vstavljena prezgodaj.** Kdor v $L$ takoj zapiše $r = l$, sile v vrvi ne more več izračunati.

## Povzetek

- **Prostostne stopnje:** $n = 3N - k$, toliko je posplošenih koordinat.
- **Lagrangeova enačba** z $L = T - V$ v inercialnem sistemu:

$$\frac{\mathrm d}{\mathrm dt}\frac{\partial L}{\partial\dot q_j} - \frac{\partial L}{\partial q_j} = 0$$

- **Ciklična koordinata:** njen impulz $p_j$ se ohranja.
- **Energijska funkcija** $h$ se ohranja, če $L$ ni eksplicitno odvisna od časa.
- **Lagrangeov množitelj** da silo vezi.

## Za izpit

TODO, števila so izračunana:

- Naloga 1, prosti obroč brez motorja: $R = 0{,}20\,\mathrm{m}$, $J = 2{,}0 \cdot 10^{-3}\,\mathrm{kg\,m^2}$, $m = 0{,}050\,\mathrm{kg}$, na vrhu $10\,\mathrm{s^{-1}}$; v višini središča $5{,}0\,\mathrm{s^{-1}}$ in $2{,}43\,\mathrm{m/s}$; z motorjem $2{,}81\,\mathrm{m/s}$.
- Naloga 2, zdrs s polkrogle $R = 1{,}50\,\mathrm{m}$ z množiteljem: $\lambda = mg(3\cos\theta - 2)$, $48{,}2^\circ$, $3{,}13\,\mathrm{m/s}$, pade $1{,}69\,\mathrm{m}$ od središča.
- Naloga 3, teorija: izpeljava, dodatek $\mathrm dF/\mathrm dt$, »če se ohranja $h$, se ohranja energija« (ne drži).

## Drugače: Z analogijo

TODO: strojevodja (kilometer proge) in geodet; vzdrževalec proge = množitelj, vrtljiva plošča = vez s časom.

## Drugače: Uporaba v stroki

TODO: robotika, molekulska dinamika (SHAKE), mikromehanski žiroskop. V »Bolj natančno«: načelo stacionarne akcije, izrek Noetherjeve, naboj v polju.

## Preveri se

TODO: 5 vprašanj (neholonomna vez; razvrsti po prostostnih stopnjah 1, 2, 3, 5, 6; obroč s 5 cm pri 120 vrtljajih ostane na dnu; graf z minimumom pri 60°, R = 20 cm, 9,90; ciklični kot, 18). TODO: simboli, RACUN, miselni vzorec.
