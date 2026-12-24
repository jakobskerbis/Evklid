---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V kanalu prezračevalne naprave senzor meri temperaturo zraka, po njej pa regulator krmili električni grelnik. Zrak se zdaj malo segreje, zdaj malo ohladi, včasih v nekaj sekundah. Senzor je v laboratoriju umerjen brezhibno. Pri stalni temperaturi kaže točno, v kanalu pa izmeri premajhno nihanje.

Kriva ni umeritev, temveč hitrost. Počasnim spremembam senzor sledi, hitre pa zgladi in pokaže z zamudo. Kolikšen del signala izgubimo pri posamezni frekvenci, pove **frekvenčni odziv**. Z istim orodjem inženir določi, katere tone prepusti ojačevalnik in koliko smemo povečati ojačenje regulatorja, preden se zanka zaniha.

## Razlaga

### Mikavna napaka: »umerjen senzor kaže prav«

Senzor temperature s časovno konstanto $\tau$ opisuje enačba $\tau\dot y + y = u$, kjer je $u$ prava temperatura, $y$ pa prikazana. V mirovanju je $\dot y = 0$ in $y = u$: umeritev je popolna. Naj zdaj temperatura niha kot $u = \sin\omega t$, in sicer tako hitro, da je $\omega\tau = 1$.

:::risba graf
opis: Dve sinusni krivulji z isto periodo. Vhod ima amplitudo 1. Izhod, narisan črtkano, ima amplitudo 0,71 in vsak vrh doseže za osmino periode pozneje.
x: 0 .. 12 | 2 | ωt [rad]
y: -1,2 .. 1,4 | 0,4 | u, y
f: sin(x) | modra
f: 0,7071*sin(x-pi/4) | oranžna črtkano
napis: 1,6; 1,05 | vhod u | nad | modra
napis: 4; 0,65 | izhod y | desno | oranžna
podnapis: Ustaljeni odziv senzorja pri ωτ = 1
:::

Frekvenca je ostala ista, spremenila sta se samo **amplituda** in **faza**. Umeritev pri stalni vrednosti torej opiše le eno točko, frekvenco nič. Za druge potrebujemo dve števili na frekvenco, obe pa se skrivata v prenosni funkciji.

**Definicija.** Naj bo $G(s)$ prenosna funkcija linearnega časovno nespremenljivega sistema. Njen **frekvenčni odziv** je kompleksna funkcija $G(j\omega)$, ki jo dobimo z $s = j\omega$, $\omega \geq 0$. Število $|G(j\omega)|$ je **amplitudno razmerje**, kot $\varphi(\omega) = \arg G(j\omega)$ pa **fazni zamik**.

**Izrek (ustaljeni sinusni odziv).** Naj bo $G = \frac{B}{A}$ racionalna funkcija z realnimi koeficienti, stopnja $B$ naj ne presega stopnje $A$, vse ničle polinoma $A$ pa naj imajo negativen realni del (sistem je asimptotično stabilen). Pri vhodu $u = U\sin\omega t$ se odziv ne glede na začetne pogoje približuje funkciji

$$y_u(t) = |G(j\omega)|\,U\sin(\omega t + \varphi(\omega))$$

**Dokaz.** Zaradi linearnosti vzemimo $U = 1$ in vhod $e^{j\omega t}$ s transformom $\frac{1}{s - j\omega}$. Ker $j\omega$ ni ničla polinoma $A$, lahko razstavimo

$$\frac{G(s)}{s - j\omega} = \frac{G(j\omega)}{s - j\omega} + \frac{R(s)}{A(s)}$$

Tu je $R(s) = \frac{B(s) - G(j\omega)A(s)}{s - j\omega}$. Števec ima pri $s = j\omega$ ničlo, zato je $R$ polinom, njegova stopnja pa je manjša od stopnje $A$. Drugi ulomek ustreza vsoti členov $t^k e^{pt}$, kjer so $p$ ničle $A$. Ker je $\operatorname{Re}p < 0$, vsi zamrejo. Enako zamre prispevek začetnih pogojev, saj ima isti imenovalec. Ostane $G(j\omega)e^{j\omega t} = |G(j\omega)|e^{j(\omega t + \varphi)}$. Koeficienti so realni, zato je odziv na $\sin\omega t$ imaginarni del tega izraza. $\blacksquare$

Pogoj stabilnosti ni okras. Pri nestabilnem sistemu $G(j\omega)$ sicer lahko izračunamo, a prehodni pojav raste in ustaljenega nihanja ni.

### Člen prvega reda

Za senzor je $G(s) = \frac{1}{1 + s\tau}$, zato

$$|G(j\omega)| = \frac{1}{\sqrt{1 + \omega^2\tau^2}}$$

$$\varphi(\omega) = -\arctan\omega\tau$$

:::premisli
Fazni zamik se s frekvenco povečuje. Ali se povečuje tudi zamuda v sekundah, torej čas med vrhom temperature in vrhom prikaza?
---
Ne, zmanjšuje se. Zamuda je $\frac{\arctan\omega\tau}{\omega}$. Pri nizkih frekvencah je skoraj enaka $\tau$, pri visokih pa gre proti nič, saj kot ne preseže $90^\circ$, perioda pa je vedno krajša. Večji fazni kot pomeni večji *delež periode*, ne nujno daljšega časa.
:::

### Bodejev diagram

Frekvence, ki nas zanimajo, obsegajo več velikostnih razredov, zato vzamemo logaritemsko merilo.

**Definicija.** **Bodejev diagram** sestavljata dva grafa nad logaritemsko osjo $\omega$: **amplitudni** prikazuje

$$L_{dB}(\omega) = 20\log|G(j\omega)|$$

v **decibelih** (dB), **fazni** pa $\varphi(\omega)$. **Dekada** je razpon frekvenc v razmerju $1 : 10$.

Tako $20\,\mathrm{dB}$ pomeni desetkratno ojačenje, $0\,\mathrm{dB}$ enako amplitudo in $-20\,\mathrm{dB}$ desetino. Logaritem ima še eno prednost. Pri produktu $G = G_1G_2$ se amplitudi množita in fazi seštejeta, na diagramu pa se **seštejeta oba grafa**. Zapleten sistem zato sestavimo iz osnovnih členov.

Člen prvega reda ima dve skrajnosti. Pri $\omega\tau \ll 1$ je amplituda $0\,\mathrm{dB}$. Pri $\omega\tau \gg 1$ je približno $-20\log\omega\tau$, kar je premica z naklonom $-20\,\mathrm{dB}$ na dekado. Asimptoti se sekata pri **lomni frekvenci** $\omega = \frac1\tau$, kjer je prava vrednost $-10\log2 \approx -3{,}01\,\mathrm{dB}$ in faza $-45^\circ$.

:::risba graf
opis: Amplitudni Bodejev diagram člena prvega reda. Na vodoravni osi je produkt omega krat tau od 0,01 do 100 v logaritemskem merilu, na navpični amplituda od 5 do −40 decibelov. Črtkana asimptota je pri 0 decibelih do vrednosti 1, nato pada za 20 decibelov na dekado. Prava krivulja poteka pod lomom in je pri vrednosti 1 na −3 decibelih.
x: -2 .. 2 | 1 | ωτ
y: -45 .. 10 | 10 | amplituda [dB]
oznake: ne
oznakax: -2 | 0,01
oznakax: -1 | 0,1
oznakax: 0 | 1
oznakax: 1 | 10
oznakax: 2 | 100
oznakay: 0 | 0
oznakay: -20 | −20
oznakay: -40 | −40
f: -10*ln(1+exp(4,60517*x))/2,302585 | modra
črta: -2; 0 -> 0; 0 -> 2; -40 | oranžna črtkano
točka: 0; -3,01 | −3 dB | pod levo
podnapis: Prava krivulja in asimptoti (črtkano)
:::

:::risba graf
opis: Fazni Bodejev diagram člena prvega reda. Faza je pri majhnih vrednostih omega krat tau blizu 0 stopinj, pri 1 je −45 stopinj, pri 100 je blizu −90 stopinj.
x: -2 .. 2 | 1 | ωτ
y: -100 .. 10 | 45 | faza [°]
oznake: ne
oznakax: -2 | 0,01
oznakax: -1 | 0,1
oznakax: 0 | 1
oznakax: 1 | 10
oznakax: 2 | 100
oznakay: 0 | 0
oznakay: -45 | −45
oznakay: -90 | −90
f: -arctan(exp(2,302585*x))*180/pi | modra
točka: 0; -45 | −45° | desno
podnapis: Faza se obrne v približno dveh dekadah
:::

Osnovni členi so:

| Člen | Naklon amplitude | Faza |
|---|---|---|
| $K > 0$ | $0$ | $0^\circ$ |
| $\frac1s$ | $-20$ dB/dek. | $-90^\circ$ |
| $\frac{1}{1+s\tau}$ | po lomu $-20$ | $0$ do $-90^\circ$ |
| $1+s\tau$ | po lomu $+20$ | $0$ do $90^\circ$ |
| drugi red | po lomu $-40$ | $0$ do $-180^\circ$ |

### Pasovna širina

**Definicija.** Pri sistemu, ki prepušča nizke frekvence, je **pasovna širina** $\omega_B$ najmanjša frekvenca, pri kateri amplitudno razmerje pade na $\frac{|G(0)|}{\sqrt2}$, torej za $3\,\mathrm{dB}$. V hercih je $f_B = \frac{\omega_B}{2\pi}$. Če sistem prepušča pas med **spodnjo** in **zgornjo mejno frekvenco** $f_1$ in $f_2$ (pri obeh je amplituda $3\,\mathrm{dB}$ pod tisto v pasu), je $B = f_2 - f_1$.

Amplituda $\frac{1}{\sqrt2}$ pomeni polovično moč, saj je moč sorazmerna s kvadratom. Za člen prvega reda je $\omega_B = \frac1\tau$.

**Povezava s hitrostjo.** Odziv na enotsko stopnico je $1 - e^{-t/\tau}$. Vrednost $0{,}1$ doseže pri $\tau\ln\frac{10}{9}$, vrednost $0{,}9$ pri $\tau\ln10$. **Čas vzpona** $t_r$ je razlika, $\tau\ln9$, zato

$$t_r f_B = \frac{\ln 9}{2\pi} \approx 0{,}35$$

Širši pas pomeni hitrejši odziv, prepusti pa tudi več hitrega šuma.

### Člen drugega reda in resonanca

$$G(s) = \frac{\omega_n^2}{s^2 + 2\zeta\omega_n s + \omega_n^2}$$

Tu je $\omega_n$ lastna frekvenca, $\zeta > 0$ pa dušenje. Z $x = \frac{\omega^2}{\omega_n^2}$ je

$$|G|^2 = \frac{1}{(1 - x)^2 + 4\zeta^2x}$$

**Izpeljava vrha.** Odvod imenovalca po $x$ je $-2(1 - x) + 4\zeta^2$ in je nič pri $x = 1 - 2\zeta^2$. Ta vrednost je pozitivna le za $\zeta < \frac{1}{\sqrt2}$. Imenovalec je tam $4\zeta^2(1 - \zeta^2)$. Resonančna frekvenca in vrh sta zato

$$\omega_r = \omega_n\sqrt{1 - 2\zeta^2}$$

$$M_r = \frac{1}{2\zeta\sqrt{1 - \zeta^2}}$$

Pri $\zeta \geq \frac{1}{\sqrt2}$ vrha ni in amplituda ves čas pada. Faza je pri $\omega_n$ vedno $-90^\circ$.

### Nyquistov diagram

**Definicija.** **Nyquistov diagram** je krivulja, ki jo v kompleksni ravnini opiše točka $G(j\omega)$, ko gre $\omega$ od $0$ do $\infty$. Razdalja točke od izhodišča je amplitudno razmerje, njen kot pa faza. Del za negativne $\omega$ je zrcalna slika čez realno os, ker je $G(-j\omega) = \overline{G(j\omega)}$.

Frekvenca na krivulji ni vidna, zato označimo nekaj točk in smer.

**Trditev.** Diagram člena $\frac{1}{1 + s\tau}$ je spodnja polkrožnica s središčem $\frac12$ in polmerom $\frac12$.

**Dokaz.** Od $G$ odštejmo središče: $\frac{1}{1 + j\omega\tau} - \frac12 = \frac12\cdot\frac{1 - j\omega\tau}{1 + j\omega\tau}$. Števec in imenovalec sta si konjugirana, zato ima ulomek absolutno vrednost $1$, razdalja do središča pa je $\frac12$. Imaginarni del $G$ je za $\omega > 0$ negativen. $\blacksquare$

:::risba graf
opis: Nyquistov diagram člena prvega reda. Spodnja polkrožnica se začne v točki 1 na realni osi pri frekvenci 0, gre skozi točko 0,5 minus 0,5 j pri omega krat tau enako 1 in konča v izhodišču.
x: -0,2 .. 1,3 | 0,5 | Re
y: -0,8 .. 0,3 | 0,5 | Im
enako: da
f: -sqrt(max(0; 0,25-(x-0,5)^2)) | modra | 0 .. 1
točka: 1; 0 | ω = 0 | nad
točka: 0,5; -0,5 | ωτ = 1 | pod
točka: 0; 0 | ω → ∞ | nad desno
puščica: 0,87; -0,336 -> 0,8; -0,4
podnapis: Krivulja teče v smeri urnega kazalca
:::

### Stabilnost zaprte zanke

Imejmo negativno povratno zanko s **prenosno funkcijo odprte zanke** $L(s)$, torej produktom vseh členov v krogu. Prenosna funkcija zaprte zanke ima imenovalec $1 + L(s)$. Mikavno je sklepati: »če so vsi členi stabilni, je stabilna tudi zanka«. Ni res, ker povratni signal lahko zaostane za pol periode in napako okrepi. Odloča točka $-1$: tam je $1 + L = 0$.

**Izrek (Nyquistov kriterij).** Naj bo $L = \frac BA$, stopnja $B$ manjša od stopnje $A$, brez krajšanja nestabilnih polov. Naj $L$ nima polov na imaginarni osi in naj krivulja $L(j\omega)$, $-\infty < \omega < \infty$, ne gre skozi $-1$. Označimo:

- $P$ – število polov $L$ z $\operatorname{Re}s > 0$,
- $N$ – število obhodov krivulje okoli točke $-1$ **v smeri urnega kazalca** (nasprotni obhod šteje $-1$).

Potem je število polov zaprte zanke z $\operatorname{Re}s > 0$ enako

$$Z = N + P$$

Zanka je asimptotično stabilna natanko tedaj, ko je $Z = 0$.

**Dokaz.** Funkcija $F = 1 + L = \frac{A + B}{A}$ ima ničle v polih zaprte zanke, pole pa v polih odprte. Desno polravnino obkrožimo v smeri urnega kazalca: po imaginarni osi in po zelo velikem polkrogu. Po načelu argumenta $F$ pri tem izhodišče obkroži $(Z - P)$-krat v isti smeri. Na velikem polkrogu je $L \to 0$ in $F \to 1$, zato ta del k obhodom ne prispeva. Obhodi $F$ okoli $0$ so isti kot obhodi $L$ okoli $-1$, torej $N = Z - P$. $\blacksquare$

Če ima $L$ pol v $s = 0$ (integrator), ga obidemo po majhnem polkrogu na desni strani in ga ne štejemo v $P$. V diagramu se ta polkrog preslika v zelo velik lok v desni polravnini.

**Rezervi.** Naj bo $P = 0$ in naj krivulja enkrat seka enotsko krožnico in enkrat negativno realno os. Pri **presečni frekvenci** $\omega_c$ je $|L| = 1$, pri $\omega_\pi$ je faza $-180^\circ$. **Fazna rezerva** (fazni razloček) in **ojačevalna rezerva** (amplitudni razloček) sta

$$\varphi_r = 180^\circ + \arg L(j\omega_c)$$

$$K_r = \frac{1}{|L(j\omega_\pi)|}$$

Zanka je v tem primeru stabilna, če je $\varphi_r > 0$ in $K_r > 1$. Rezervi beremo tudi z Bodejevega diagrama: fazno pri prehodu skozi $0\,\mathrm{dB}$, ojačevalno (v dB) kot razdaljo pod $0\,\mathrm{dB}$ pri fazi $-180^\circ$.

:::premisli
Merilnik v zanki pošilja podatke s stalno zakasnitvijo $T$: $y(t) = u(t - T)$. Kako to spremeni Bodejev in Nyquistov diagram zanke?
---
Sinus se zakasni za kot $\omega T$, amplituda ostane enaka. Prenosna funkcija člena je $e^{-sT}$. Amplitudni diagram se ne spremeni, fazni se zniža za $\omega T$, vsaka točka Nyquistove krivulje pa se zavrti okoli izhodišča v smeri urnega kazalca. Presečna frekvenca $\omega_c$ je ista, zato je zanka na meji, ko je $\omega_cT = \varphi_r$ (v radianih).
:::

Spodnja zanka ima integrator in dva člena prvega reda, $P = 0$. Najprej povečuj $K$ in opazuj, kdaj krivulja objame točko $-1$. Nato vrni $K$ na $3$ in dodajaj zakasnitev.

:::skica nyquistova-zanka/rezervi
opis: Interaktivna skica. Levo je Nyquistov diagram odprte zanke K / (s (1 + 0,5s) (1 + 0,1s)), desno odziv zaprte zanke na enotsko stopnico; čas je v minutah. Na začetku je K = 3 brez zakasnitve: fazna rezerva je 32,7 stopinje, ojačevalna 4, odziv zaniha in se umiri. Učenec spreminja ojačenje od 1 do 16 in zakasnitev od 0 do 0,6 minute. Brez zakasnitve gre krivulja skozi točko −1 pri K = 12 in odziv niha brez zamiranja, pri večjem K nihanje raste. Pri K = 3 je zanka na meji pri zakasnitvi 0,28 minute.
:::

## Rešeni primeri

### Primer 1: termometer v prezračevalnem kanalu

Termometer s časovno konstanto $2{,}0\,\mathrm{s}$ in točno umeritvijo meri dovodni zrak. Električni grelnik se izmenično vklaplja in izklaplja, zato temperatura zraka približno sinusno niha okoli $15\,\mathrm{^\circ C}$ z amplitudo $1{,}5\,\mathrm{^\circ C}$ in frekvenco $0{,}10\,\mathrm{Hz}$. Kaj kaže v ustaljenem stanju, za koliko sekund zamuja in kolikšna je njegova pasovna širina?

**Podatki:** $\tau = 2{,}0\,\mathrm{s}$, $U = 1{,}5\,\mathrm{^\circ C}$, $f = 0{,}10\,\mathrm{Hz}$, srednja vrednost $15\,\mathrm{^\circ C}$
**Iščemo:** amplitudo $Y$, zamudo $t_z$, pasovno širino $f_B$

:::formula
$$Y = \frac{U}{\sqrt{1 + \omega^2\tau^2}}$$

$$t_z = \frac{\arctan\omega\tau}{\omega}$$

$$f_B = \frac{1}{2\pi\tau}$$
:::

**Rešitev:**

1. $\omega = 2\pi f = 0{,}628\,\mathrm{rad/s}$, zato je $\omega\tau = 1{,}257$.
2. Amplitudno razmerje in amplituda prikaza:

   $$\frac{1}{\sqrt{1 + 1{,}257^2}} = 0{,}623$$

   $$Y = 0{,}623 \cdot 1{,}5\,\mathrm{^\circ C} = 0{,}93\,\mathrm{^\circ C}$$

3. Fazni kot je $51{,}5^\circ = 0{,}899\,\mathrm{rad}$. Zamuda: $t_z = \frac{0{,}899}{0{,}628}\,\mathrm{s} = 1{,}43\,\mathrm{s}$.
4. Srednja vrednost ima frekvenco nič, zato ostane nespremenjena.
5. Pasovna širina je $f_B = \frac{1}{2\pi \cdot 2{,}0\,\mathrm{s}} = 0{,}080\,\mathrm{Hz}$. Nihanje je zunaj nje, zato je izguba večja od $3\,\mathrm{dB}$.
6. Odgovor: termometer niha med $14{,}07$ in $15{,}93\,\mathrm{^\circ C}$ in zamuja $1{,}43\,\mathrm{s}$.

### Primer 2: ojačevalnik mikrofona za merjenje hrupa

Ojačevalnik ima spodnjo mejno frekvenco $20\,\mathrm{Hz}$ (vhodni kondenzator) in zgornjo $20\,\mathrm{kHz}$. S $\omega_1 = 2\pi f_1$ in $\omega_2 = 2\pi f_2$ je

$$G(s) = \frac{K\frac{s}{\omega_1}}{\left(1 + \frac{s}{\omega_1}\right)\left(1 + \frac{s}{\omega_2}\right)}$$

Opiši asimptotični amplitudni diagram. Kolikšna je izhodna amplituda pri vhodu $2{,}0\,\mathrm{mV}$ s frekvenco $2{,}0\,\mathrm{Hz}$ (počasno nihanje tlaka zaradi vetra)?

**Podatki:** $K = 100$, $f_1 = 20\,\mathrm{Hz}$, $f_2 = 20\,\mathrm{kHz}$, $U = 2{,}0\,\mathrm{mV}$, $f = 2{,}0\,\mathrm{Hz}$
**Iščemo:** naklone in ravni, pasovno širino $B$, amplitudo $Y$

:::formula
Pod $f_1$ vpliva zgornja meja zanemarljivo:

$$|G| = K\frac{f/f_1}{\sqrt{1 + (f/f_1)^2}}$$
:::

**Rešitev:**

1. V pasu med $f_1$ in $f_2$ je $|G| \approx K$, torej $20\log100 = 40\,\mathrm{dB}$.
2. Pod $20\,\mathrm{Hz}$ ostane člen $\frac{s}{\omega_1}$, zato graf raste za $20\,\mathrm{dB}$ na dekado. Nad $20\,\mathrm{kHz}$ pada z istim naklonom.
3. Mejni frekvenci sta tri dekade narazen in druga na drugo skoraj ne vplivata:

   $$B = 20\,000\,\mathrm{Hz} - 20\,\mathrm{Hz} = 19\,980\,\mathrm{Hz}$$

4. Frekvenca $2\,\mathrm{Hz}$ je dekado pod lomom, asimptota da $40 - 20 = 20\,\mathrm{dB}$, torej desetkratno ojačenje.
5. Daleč od loma je asimptota dovolj dobra. Natančno:

   $$|G| = \frac{100 \cdot 0{,}1}{\sqrt{1 + 0{,}1^2}} = 9{,}95$$

6. Odgovor: $Y = 9{,}95 \cdot 2{,}0\,\mathrm{mV} = 19{,}9\,\mathrm{mV}$; zvok v pasu bi bil ojačen na $200\,\mathrm{mV}$.

### Primer 3: gladina v zadrževalniku (izpitna raven)

Zapornica uravnava gladino zadrževalnika pred hidroelektrarno. Zadrževalnik je integrator, pogon zapornice in merilnik pa sta člena prvega reda. Čas merimo v minutah:

$$L(s) = \frac{K}{s(1 + 0{,}5s)(1 + 0{,}1s)}$$

(a) Pri katerih $K > 0$ je zaprta zanka stabilna? (b) Določi obe rezervi pri $K = 3$. (c) Kolikšno zakasnitev prenosa podatkov zanka pri tem še prenese?

**Podatki:** $L(s)$, časovni konstanti $0{,}5\,\mathrm{min}$ in $0{,}1\,\mathrm{min}$, $K = 3\,\mathrm{min^{-1}}$ v (b) in (c)
**Iščemo:** mejo za $K$, $K_r$, $\varphi_r$, največjo zakasnitev $T_m$

:::formula
$$\varphi(\omega) = -90^\circ - \arctan0{,}5\omega - \arctan0{,}1\omega$$

$$K_r = \frac{1}{|L(j\omega_\pi)|}$$

$$\varphi_r = 180^\circ + \varphi(\omega_c)$$

$$T_m = \frac{\varphi_r}{\omega_c}$$
:::

**Rešitev:**

1. Faza je $-180^\circ$, ko je vsota arkus tangensov $90^\circ$. Tedaj je produkt argumentov $1$: $0{,}5\omega \cdot 0{,}1\omega = 1$, zato $\omega_\pi = \sqrt{20} = 4{,}47\,\mathrm{rad/min}$.
2. Imenovalec je $j\omega(1 - 0{,}05\omega^2) - 0{,}6\omega^2$. Pri $\omega_\pi$ prvi člen izgine: $L(j\omega_\pi) = -\frac{K}{0{,}6 \cdot 20} = -\frac{K}{12}$.
3. (a) $P = 0$, saj integrator obidemo. Krivulja seka negativno realno os samo enkrat. Točke $-1$ ne obkroži, če je $\frac{K}{12} < 1$, torej $0 < K < 12$.
4. (b) $K_r = \frac{12}{3} = 4$, v decibelih $20\log4 = 12{,}0\,\mathrm{dB}$.
5. Presečna frekvenca reši enačbo

   $$\omega\sqrt{1 + 0{,}25\omega^2}\sqrt{1 + 0{,}01\omega^2} = 3$$

   Leva stran narašča. S poskušanjem pri $\omega = 2{,}05$ dobimo $2{,}997$, zato je $\omega_c \approx 2{,}05\,\mathrm{rad/min}$.
6. Kota sta $45{,}7^\circ$ in $11{,}6^\circ$, zato je

   $$\varphi_r = 90^\circ - 45{,}7^\circ - 11{,}6^\circ = 32{,}7^\circ$$

7. (c) $32{,}7^\circ = 0{,}571\,\mathrm{rad}$ in $T_m = \frac{0{,}571}{2{,}05}\,\mathrm{min} = 0{,}28\,\mathrm{min}$.
8. Odgovor: zanka je stabilna za $0 < K < 12\,\mathrm{min^{-1}}$. Pri $K = 3\,\mathrm{min^{-1}}$ sta rezervi $4$ in $32{,}7^\circ$, prenese pa manj kot $17\,\mathrm{s}$ zakasnitve.

:::risba graf
opis: Nyquistov diagram odprte zanke pri K enako 3. Krivulja pride od spodaj levo, seka enotsko krožnico v točki −0,84 minus 0,54 j, nato negativno realno os v točki −0,25 in konča v izhodišču. Točka −1 leži levo od presečišča z osjo, zato je krivulja ne obkroži.
x: -2 .. 1,2 | 1 | Re
y: -2,4 .. 1,2 | 1 | Im
enako: da
krog: 0; 0 | 1 | siva črtkano
črta: -1,438; -2,328 -> -1,426; -2,257 -> -1,335; -1,807 -> -1,244; -1,461 -> -1,127; -1,111 -> -1,043; -0,91 -> -0,938; -0,7 -> -0,842; -0,541 -> -0,717; -0,368 -> -0,61; -0,249 -> -0,508; -0,155 -> -0,395; -0,073 -> -0,25; 0 -> -0,155; 0,026 -> -0,091; 0,031 -> -0,035; 0,023 -> 0; 0 | modra
točka: -1; 0 | −1 | nad levo | rdeča
točka: -0,842; -0,541 | ω_c | levo
točka: -0,25; 0 | ω_π | nad
podnapis: Krivulja gre desno mimo točke −1
:::

### Primer 4: vitka robotska roka, zdaj ti

Vitka robotska roka drži orodje, njeni sklepi so zavrti. Konica se na silo orodja odziva kot člen drugega reda z lastno frekvenco $2{,}0\,\mathrm{Hz}$ in dušenjem $0{,}10$. Odmik merimo relativno na odmik pri enaki stalni sili, zato je statično ojačenje $1$. Sila orodja niha s frekvenco $1{,}0\,\mathrm{Hz}$. Kolikokrat se odmik poveča glede na počasno obremenitev? Pri kateri frekvenci je najhuje in kolikšen je takrat faktor?

**Podatki:** $f_n = 2{,}0\,\mathrm{Hz}$, $\zeta = 0{,}10$, $f = 1{,}0\,\mathrm{Hz}$
**Iščemo:** $|G|$ pri $1{,}0\,\mathrm{Hz}$, $f_r$, $M_r$

:::formula
$$|G| = \frac{1}{\sqrt{(1 - x)^2 + 4\zeta^2x}}$$

$$x = \frac{f^2}{f_n^2}$$
:::

**Rešitev:**

1. $x = \frac{1^2}{2^2} = 0{,}25$, ker je razmerje krožnih frekvenc enako razmerju navadnih.
2. Vstavimo $x$ in $\zeta$:

   $$|G| = \frac{1}{\sqrt{0{,}75^2 + 4 \cdot 0{,}01 \cdot 0{,}25}} = 1{,}32$$

3. Resonančno frekvenco in vrh izračunaj z obrazcema iz razlage.

:::premisli
Kolikšna sta $f_r$ in $M_r$?
---
$$f_r = 2{,}0\,\mathrm{Hz}\cdot\sqrt{1 - 2 \cdot 0{,}01} = 1{,}98\,\mathrm{Hz}$$

$$M_r = \frac{1}{2 \cdot 0{,}1 \cdot \sqrt{0{,}99}} = 5{,}03$$

Pri $1\,\mathrm{Hz}$ je odmik večji za tretjino, blizu lastne frekvence pa petkrat večji.
:::

## Pogoste napake

- **»$-3\,\mathrm{dB}$ pomeni polovično amplitudo.«** Polovična je moč. Amplituda je $\frac{1}{\sqrt2} \approx 0{,}71$ začetne, polovična amplituda pa je pri $-6\,\mathrm{dB}$.
- **»Dva enaka člena imata skupaj isto pasovno širino.«** Na meji posameznega člena vsak izgubi $3\,\mathrm{dB}$, skupaj torej $6\,\mathrm{dB}$. Skupna pasovna širina je ožja.
- **»V obrazec vstavim frekvenco v hercih.«** V $G(j\omega)$ je $\omega = 2\pi f$ v $\mathrm{rad/s}$. Herce smeš pustiti le v razmerjih, kot je $\frac{f}{f_n}$.
- **»Fazna rezerva je $180^\circ$ minus faza.«** Faza je negativna in jo *prištejemo*: pri $-135^\circ$ je rezerva $45^\circ$, ne $315^\circ$.
- **»Če krivulja ne obkroži $-1$, je zanka stabilna.«** To drži le pri $P = 0$. Nestabilen proces ($P > 0$) zahteva $P$ obhodov v nasprotni smeri urnega kazalca.

## Povzetek

- **Frekvenčni odziv** $G(j\omega)$: stabilen sistem sinusu spremeni samo amplitudo ($|G|$) in fazo ($\arg G$).
- **Bodejev diagram** riše $20\log|G|$ in fazo nad logaritemsko osjo; grafi členov v produktu se seštejejo.
- **Člen prvega reda** ima pri $\omega = \frac1\tau$ amplitudo $-3\,\mathrm{dB}$ in fazo $-45^\circ$, nato pada za $20\,\mathrm{dB}$ na dekado.
- **Pasovna širina** je do meje $-3\,\mathrm{dB}$; za prvi red velja

$$\omega_B = \frac{1}{\tau}$$

- **Resonančni vrh** ima drugi red pri $\zeta < \frac{1}{\sqrt2}$.
- **Nyquistov diagram** je pot točke $G(j\omega)$ v kompleksni ravnini.
- **Nyquistov kriterij**: zaprta zanka je stabilna natanko tedaj, ko je

$$Z = N + P = 0$$

- **Fazna rezerva** se bere pri $|L| = 1$, **ojačevalna** pri fazi $-180^\circ$.

## Za izpit

Znati moraš povedati:

- definicijo frekvenčnega odziva in izrek o ustaljenem sinusnem odzivu z vsemi pogoji ter dokazom;
- kaj prikazuje Bodejev diagram, asimptote osnovnih členov in odstopanje $3\,\mathrm{dB}$ v lomu;
- definicijo pasovne širine in izpeljavo $t_rf_B \approx 0{,}35$ za prvi red;
- izpeljavo resonančne frekvence in vrha člena drugega reda s pogojem za $\zeta$;
- Nyquistov kriterij s pogoji, pomenom $N$, $P$, $Z$ in idejo dokaza;
- definiciji fazne in ojačevalne rezerve ter kdaj zadoščata za sklep o stabilnosti.

### Naloga 1

Merilno verigo za nihanje tlaka v hidravličnem vodu sestavljata dva zaporedna enaka člena $\frac{1}{1 + s\tau}$ (dušilna cevka in filter ojačevalnika). (a) Izrazi pasovno širino verige s $\tau$. (b) Pri $2{,}0\,\mathrm{Hz}$ sme biti amplituda premajhna za največ $5\,\%$. Kolikšna sme biti $\tau$? (c) Za $\tau = 18\,\mathrm{ms}$ izračunaj $f_B$ in fazni zamik pri $2{,}0\,\mathrm{Hz}$.

**Rešitev:**

1. Amplitudi se množita: $|G| = \frac{1}{1 + \omega^2\tau^2}$.
2. (a) Pogoj $1 + \omega_B^2\tau^2 = \sqrt2$ da

   $$\omega_B = \frac{\sqrt{\sqrt2 - 1}}{\tau} \approx \frac{0{,}644}{\tau}$$

3. (b) Iz $\frac{1}{1 + \omega^2\tau^2} \geq 0{,}95$ sledi

   $$\omega\tau \leq \sqrt{\frac{1}{0{,}95} - 1} = 0{,}2294$$

4. $\omega = 2\pi \cdot 2{,}0\,\mathrm{Hz} = 12{,}57\,\mathrm{rad/s}$, zato $\tau \leq \frac{0{,}2294}{12{,}57}\,\mathrm{s} = 0{,}0183\,\mathrm{s}$.
5. (c) $f_B = \frac{0{,}6436}{2\pi \cdot 0{,}018\,\mathrm{s}} = 5{,}69\,\mathrm{Hz}$.
6. $\omega\tau = 12{,}57 \cdot 0{,}018 = 0{,}226$, zato je $\varphi = -2\arctan0{,}226 = -25{,}5^\circ$.
7. Odgovor: $\tau$ sme biti največ približno $18{,}3\,\mathrm{ms}$. Za $5$-odstotno točnost pri $2\,\mathrm{Hz}$ potrebujemo skoraj trikrat širši pas ($5{,}69\,\mathrm{Hz}$).

### Naloga 2

Kemijski reaktor, v katerem reakcija sprošča toploto, se brez regulacije hlajenja pregreva: ima pol v desni polravnini. Odprta zanka temperaturne regulacije (čas v minutah) je

$$L(s) = \frac{K}{(s - 1)(1 + 0{,}2s)}$$

(a) Z Nyquistovim kriterijem določi, pri katerih $K > 0$ je zaprta zanka stabilna. (b) Rezultat preveri s karakterističnim polinomom. (c) Izračunaj fazno rezervo pri $K = 5$. (d) Kolikšna je največja fazna rezerva, ki jo dosežemo z izbiro $K$?

**Rešitev:**

1. (a) Odprta zanka ima en nestabilen pol, $P = 1$. Imenovalec $(j\omega - 1)(1 + 0{,}2j\omega)$ je enak

   $$-(1 + 0{,}2\omega^2) + 0{,}8j\omega$$

2. Pri $\omega = 0$ je $L = -K$. Za $\omega > 0$ sta realni in imaginarni del negativna, za $\omega \to \infty$ gre $L \to 0$. Krivulja gre od $-K$ pod realno osjo v izhodišče, njena zrcalna polovica pa nad osjo.
3. Celotna krivulja gre pri naraščajočem $\omega$ zgoraj od $0$ do $-K$ in spodaj nazaj, torej v **nasprotni** smeri urnega kazalca. Za $K > 1$ obkroži $-1$: $N = -1$ in $Z = -1 + 1 = 0$. Za $K < 1$ je ne obkroži in $Z = 1$. Stabilna je natanko za $K > 1$.
4. (b) Polinom zaprte zanke $(s - 1)(1 + 0{,}2s) + K$ je enak

   $$0{,}2s^2 + 0{,}8s + (K - 1)$$

   Polinom druge stopnje ima obe ničli v levi polravnini natanko tedaj, ko so vsi koeficienti istega predznaka, torej $K > 1$.
5. (c) Pogoj $|L| = 1$ se z $z = \omega^2$ glasi $(1 + 0{,}2z)^2 + 0{,}64z = 25$. Dobimo $0{,}04z^2 + 1{,}04z - 24 = 0$ in pozitivno rešitev $z = 14{,}73$, zato $\omega_c = 3{,}84\,\mathrm{rad/min}$.
6. Faza $L$ je $-180^\circ + \arctan\frac{0{,}8\omega}{1 + 0{,}2\omega^2}$, zato je

   $$\varphi_r = \arctan\frac{3{,}070}{3{,}946} = 37{,}9^\circ$$

7. (d) Ulomek $\frac{0{,}8\omega}{1 + 0{,}2\omega^2}$ je največji pri $0{,}2\omega^2 = 1$, torej $\omega = \sqrt5$, z vrednostjo $\frac{2}{\sqrt5} = 0{,}894$. Največja rezerva je $\arctan0{,}894 = 41{,}8^\circ$.
8. Dosežemo jo, če je $\omega_c = \sqrt5$: $K = \sqrt{2^2 + 0{,}64 \cdot 5} = 2{,}68$. Odgovor: stabilnost zahteva dovolj *veliko* ojačenje ($K > 1$), pri $K = 5$ je rezerva $37{,}9^\circ$, največja možna pa $41{,}8^\circ$.

### Naloga 3

(a) Natančno navedi izrek o ustaljenem sinusnem odzivu in pojasni, kje dokaz uporabi stabilnost. (b) Dokaži, da je Nyquistov diagram visokoprepustnega člena $\frac{s\tau}{1 + s\tau}$ polkrožnica, in povej katera. (c) Utemelji, ali drži: »Če je $L$ stabilna, stopnja števca manjša od stopnje imenovalca in $|L(j\omega)| < 1$ za vse $\omega$, je zaprta zanka stabilna.«

**Rešitev:**

1. (a) Pogoji: $G$ racionalna z realnimi koeficienti, stopnja števca ne presega stopnje imenovalca, vsi poli z negativnim realnim delom. Sklep: odziv na $U\sin\omega t$ se približuje funkciji

   $$|G(j\omega)|\,U\sin(\omega t + \varphi(\omega))$$

   Stabilnost zagotovi, da členi $t^ke^{pt}$ in vpliv začetnih pogojev zamrejo.
2. (b) Velja $\frac{j\omega\tau}{1 + j\omega\tau} = 1 - \frac{1}{1 + j\omega\tau}$. Naj bo $w = \frac{1}{1 + j\omega\tau}$; vemo, da je $|w - \frac12| = \frac12$.
3. Zato je $|(1 - w) - \frac12| = |\frac12 - w| = \frac12$: ista krožnica. Imaginarni del $w$ je za $\omega > 0$ negativen, imaginarni del $1 - w$ pa pozitiven.
4. Diagram je **zgornja** polkrožnica s središčem $\frac12$ in polmerom $\frac12$, od $0$ (pri $\omega = 0$) do $1$ (pri $\omega \to \infty$). $\blacksquare$
5. (c) Drži. Krivulja leži v notranjosti enotskega kroga, točka $-1$ pa na njegovem robu, zato je krivulja ne more obkrožiti in $N = 0$. Ker je $P = 0$, je $Z = 0$. Pogoj je zadosten, ne pa potreben. Protiprimer je $L = \frac{2}{1 + s}$: ker je $|L(0)| = 2$, pogoj ni izpolnjen. Pol zaprte zanke reši $1 + s + 2 = 0$, torej $s = -3$, in zanka je vseeno stabilna.

## Drugače: Uporaba v stroki

- **Elektronika.** Osciloskop ima navedeno pasovno širino pri $-3\,\mathrm{dB}$. Iz $t_r \approx \frac{0{,}35}{f_B}$ oceniš najhitrejši rob, ki ga še pokaže: pri $100\,\mathrm{MHz}$ je to okoli $3{,}5\,\mathrm{ns}$.
- **Regulacije.** Pri načrtovanju regulatorja pogosto zahtevajo fazno rezervo med $30^\circ$ in $60^\circ$. Tako zanka ostane stabilna, tudi če se proces nekoliko spremeni.
- **Strojništvo in mehatronika.** Stroj vzbujajo s kladivom ali stresalnikom in izmerijo frekvenčni odziv. Vrhovi pokažejo resonance, ki se jim morajo izogniti vrtljaji pogona.
- **Merjenje tresljajev.** Pospeškomer ima sam resonančni vrh. Zato ga običajno uporabljamo le do približno tretjine njegove resonančne frekvence, kjer je amplitudno razmerje pri majhnem dušenju največ okoli $1{,}12$.

## Drugače: Korak za korakom s številkami

Asimptotični diagram za $G(s) = \frac{50}{s + 5}$, brez računala:

1. **Standardna oblika.** Izpostavi $5$: $G = \frac{10}{1 + s/5}$. Šele zdaj je ojačenje pri nizkih frekvencah vidno: $10$, ne $50$.
2. **Raven.** $20\log10 = 20\,\mathrm{dB}$. Potegni vodoravno črto do loma.
3. **Lom.** $\omega = 5\,\mathrm{rad/s}$.
4. **Naklon.** Desno od loma pada za $20\,\mathrm{dB}$ na dekado: pri $50\,\mathrm{rad/s}$ je $0\,\mathrm{dB}$, pri $500\,\mathrm{rad/s}$ je $-20\,\mathrm{dB}$.
5. **Popravek.** Pri lomu nariši točko $3\,\mathrm{dB}$ nižje, pri $17\,\mathrm{dB}$.
6. **Faza.** $0^\circ$ daleč levo, $-45^\circ$ pri $5\,\mathrm{rad/s}$, $-90^\circ$ daleč desno.
7. **Nyquist iz istih točk.** Začetek v $10$, pri lomu točka $5 - 5j$, konec v $0$: spodnja polkrožnica s polmerom $5$.

## Preveri se

? Člen prvega reda $\frac{1}{1 + s\tau}$ opazujemo pri $\omega = \frac1\tau$. Katera trditev je napačna?
- Faza je $-45^\circ$.
~ To drži: $-\arctan1 = -45^\circ$.
+ Amplituda izhoda je polovica amplitude vhoda.
- Točka na Nyquistovem diagramu je $0{,}5 - 0{,}5j$.
~ To drži: $\frac{1}{1 + j} = \frac{1 - j}{2}$.
- Amplitudni Bodejev diagram je približno $3\,\mathrm{dB}$ pod asimptoto.
~ To drži: prava vrednost je $-3{,}01\,\mathrm{dB}$, asimptota pa $0\,\mathrm{dB}$.
> Amplituda je $\frac{1}{\sqrt2} \approx 0{,}71$ vhodne. Polovična je moč.

? Risba kaže asimptotični amplitudni diagram stabilnega ojačevalnika. Na vhodu je sinus z amplitudo $5\,\mathrm{mV}$ in $\omega = 1000\,\mathrm{rad/s}$. Kolikšna je izhodna amplituda v milivoltih?
:::risba graf
opis: Asimptotični amplitudni diagram. Do 10 radianov na sekundo je raven 20 decibelov, nato premica pada in je pri 100 na 0 decibelih, pri 1000 na −20 decibelih.
x: 0 .. 3 | 1 | ω [rad/s]
y: -25 .. 30 | 10 | amplituda [dB]
oznake: ne
oznakax: 0 | 1
oznakax: 1 | 10
oznakax: 2 | 100
oznakax: 3 | 1000
oznakay: 20 | 20
oznakay: 0 | 0
oznakay: -20 | −20
črta: 0; 20 -> 1; 20 -> 3; -20 | modra debelo
:::
= 0,5 mV | 0,01
~ -100 | Decibele si množil z vhodno amplitudo. Najprej jih pretvori v razmerje: $10^{-20/20} = 0{,}1$.
~ 0,05 | Uporabil si $10\log$, ki velja za moč. Za amplitudo delimo decibele z $20$.
~ 50 | To je izhod pri nizkih frekvencah, kjer je ojačenje $20\,\mathrm{dB}$.
> Pri $1000\,\mathrm{rad/s}$ odčitamo $-20\,\mathrm{dB}$, torej razmerje $0{,}1$. Izhod je $0{,}1 \cdot 5\,\mathrm{mV} = 0{,}5\,\mathrm{mV}$.

? V stabilno zanko ($P = 0$) dodamo člen s čisto zakasnitvijo $T$. Zakaj lahko zanka postane nestabilna?
- Zakasnitev poveča amplitudo odprte zanke pri visokih frekvencah.
~ Amplitudno razmerje zakasnitve je $1$ pri vseh frekvencah.
- Zakasnitev doda pol v desni polravnini, zato je $P = 1$.
~ Funkcija $e^{-sT}$ nima polov, $P$ ostane $0$.
+ Zakasnitev zniža fazo pri $\omega_c$, zato se zmanjša fazna rezerva.
- Zakasnitev zniža presečno frekvenco $\omega_c$ na nič.
~ Amplituda se ne spremeni, zato je $\omega_c$ enaka kot prej.
> Faza se zniža za $\omega T$. Ko je $\omega_cT$ enako fazni rezervi, gre krivulja skozi $-1$.

? Študent računa fazno rezervo za $L(s) = \frac{\sqrt2}{s(1 + s)}$. Kateri korak je napačen?
- 1. korak: $|L(j1)| = \frac{\sqrt2}{1 \cdot \sqrt2} = 1$, zato je $\omega_c = 1\,\mathrm{rad/s}$.
~ Pravilno: $|j| = 1$ in $|1 + j| = \sqrt2$.
- 2. korak: faza pri $\omega_c$ je $-90^\circ - 45^\circ = -135^\circ$.
~ Pravilno: integrator prispeva $-90^\circ$, člen prvega reda pri lomu $-45^\circ$.
+ 3. korak: fazna rezerva je $180^\circ - (-135^\circ) = 315^\circ$.
- 4. korak: polinom zaprte zanke $s^2 + s + \sqrt2$ ima pozitivne koeficiente, zato je zanka stabilna.
~ Pravilno: pri drugi stopnji to zadošča.
> Fazo prištejemo: $\varphi_r = 180^\circ + (-135^\circ) = 45^\circ$.

? Razvrsti korake risanja asimptotičnega amplitudnega Bodejevega diagrama, od prvega do zadnjega.
1. Zapiši $G(s)$ kot produkt konstante, integratorjev in členov oblike $1 + s\tau$.
2. Izračunaj lomne frekvence $\frac1\tau$ in jih uredi po velikosti.
3. Nariši začetni del levo od najnižje lomne frekvence.
4. Pri vsaki lomni frekvenci proti desni spremeni naklon.
5. Ob lomih popravi asimptote za približno $3\,\mathrm{dB}$ v pravo krivuljo.
> Lomne frekvence prebereš šele iz standardne oblike. Naklon se spreminja od leve proti desni, popravek pa potrebuje že narisane asimptote.

<<RACUN
vrednost: 10*ln(2)/ln(10) | 3.01
vrednost: ln(9)/(2*pi) | 0.35
odvod: (1-x)^2+4*a^2*x | x | -2*(1-x)+4*a^2
enako: (2*a^2)^2+4*a^2*(1-2*a^2) | 4*a^2*(1-a^2)
vrednost: 2*pi*0.1*2 | 1.257
vrednost: 1.5/sqrt(1+(0.4*pi)^2) | 0.934
vrednost: arctan(0.4*pi)/(0.2*pi) | 1.43
vrednost: 1/(4*pi) | 0.0796
vrednost: 100*0.1/sqrt(1+0.01) | 9.95
resi: 0.05*x^2=1 | x | -sqrt(20), sqrt(20)
vrednost: 20*ln(4)/ln(10) | 12.04
vrednost: 2.0515*sqrt(1+0.25*2.0515^2)*sqrt(1+0.01*2.0515^2) | 3.000
vrednost: 90-(arctan(0.5*2.0515)+arctan(0.1*2.0515))*180/pi | 32.68
vrednost: 32.68*pi/180/2.0515 | 0.278
vrednost: 1/sqrt(0.75^2+0.01) | 1.32
vrednost: 2*sqrt(0.98) | 1.98
vrednost: 1/(0.2*sqrt(0.99)) | 5.03
vrednost: sqrt(sqrt(2)-1) | 0.6436
vrednost: sqrt(1/0.95-1)/(4*pi) | 0.01826
vrednost: 0.6436/(2*pi*0.018) | 5.69
vrednost: 2*arctan(4*pi*0.018)*180/pi | 25.5
enako: (s-1)*(1+s/5)+K | s^2/5+4*s/5+K-1
vrednost: (-1.04+sqrt(1.04^2+4*0.04*24))/0.08 | 14.73
vrednost: arctan(3.070/3.946)*180/pi | 37.9
vrednost: arctan(2/sqrt(5))*180/pi | 41.8
vrednost: sqrt(4+0.64*5) | 2.68
vrednost: 5*10^(-20/20) | 0.5
>>

:::simboli
G | prenosna funkcija oziroma frekvenčni odziv | | – | enota je izhod na vhod
s | kompleksna spremenljivka Laplaceove transformacije | | s^{-1}
j | imaginarna enota | j^2 = -1 | –
\omega | krožna frekvenca | \omega = 2\pi f | rad/s
f | frekvenca | f = \frac{\omega}{2\pi} | Hz
\varphi | fazni zamik | \varphi = \arg G(j\omega) | ^\circ
U | amplituda vhoda | | 
Y | amplituda izhoda | Y = \lvert G(j\omega)\rvert\,U | 
y_u | ustaljeni odziv | | 
t | čas | | s
A | imenovalec prenosne funkcije | | 
R | ostanek pri razcepu na delne ulomke | | 
\tau | časovna konstanta | | s
L_{dB} | amplituda v decibelih | L_{dB} = 20\log\lvert G(j\omega)\rvert | dB
t_r | čas vzpona od 10 % do 90 % | t_r = \tau\ln9 | s | zveza za prvi red
f_B | pasovna širina v hercih | f_B = \frac{\omega_B}{2\pi} | Hz
f_s, f_z | spodnja in zgornja mejna frekvenca | | Hz
B | pasovna širina $f_z - f_s$; v izrekih števec prenosne funkcije | | 
\omega_B | pasovna širina | | rad/s | meja pri $-3$ dB
\omega_n | lastna frekvenca | | rad/s
f_n | lastna frekvenca v hercih | f_n = \frac{\omega_n}{2\pi} | Hz
\zeta | dušenje | | –
x | kvadrat razmerja frekvenc | x = \frac{\omega^2}{\omega_n^2} | –
\omega_r | resonančna frekvenca | \omega_r = \omega_n\sqrt{1 - 2\zeta^2} | rad/s
M_r | resonančni vrh | M_r = \frac{1}{2\zeta\sqrt{1 - \zeta^2}} | –
L | prenosna funkcija odprte zanke | | –
Z | število nestabilnih polov zaprte zanke | Z = N + P | –
N | število obhodov okoli $-1$ v smeri urnega kazalca | | –
P | število nestabilnih polov odprte zanke | | –
\varphi_r | fazna rezerva | \varphi_r = 180^\circ + \arg L(j\omega_c) | ^\circ
\omega_c | presečna frekvenca, kjer je $\lvert L\rvert = 1$ | | rad/s
K_r | ojačevalna rezerva | K_r = \frac{1}{\lvert L(j\omega_\pi)\rvert} | –
\omega_\pi | frekvenca, kjer je faza $-180^\circ$ | | rad/s
T_m | največja dovoljena zakasnitev | T_m = \frac{\varphi_r}{\omega_c} | s | kot v radianih
t_z | časovna zamuda | t_z = \frac{\arctan\omega\tau}{\omega} | s
K | ojačenje | | 
\omega_1 | spodnja lomna frekvenca | \omega_1 = 2\pi f_1 | rad/s
\omega_2 | zgornja lomna frekvenca | \omega_2 = 2\pi f_2 | rad/s
f_1 | spodnja mejna frekvenca | | Hz
f_2 | zgornja mejna frekvenca | | Hz
:::
