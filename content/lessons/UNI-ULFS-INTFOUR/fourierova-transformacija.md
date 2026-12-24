---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Uganka iz merilnice. Šibka stalna napetost senzorja je prekrita z brumom omrežja: prišteje se ji nihanje s frekvenco $50\,\mathrm{Hz}$, torej s periodo $20\,\mathrm{ms}$. Vsako vrednost zato nadomestiš s povprečjem čez časovno okno, ki drsi vzdolž signala. Okno $20\,\mathrm{ms}$ brum odstrani popolnoma. Kolega predlaga okno $30\,\mathrm{ms}$: »Daljše povprečje, še bolj gladko.« Kaj se bo zgodilo z brumom?

Preden bereš naprej, izberi: (A) tudi izgine; (B) ostane, a je manjši; (C) ostane in je povrhu **obrnjen**, tako da so vrhovi tam, kjer so bile doline.

Pravilen je (C), a iz samega časovnega poteka to težko uganeš. V jeziku frekvenc je odgovor ena vrstica. Isti jezik uporabljajo telekomunikacije, ko določajo, koliko frekvenčnega pasu porabi bit, astronomi pri širini spektralnih črt in strojniki, ko z udarcem kladiva preizkušajo konstrukcijo. Orodje se imenuje **Fourierova transformacija**. Fourierovo vrsto za periodične signale že poznaš; zdaj isto zamisel razširimo na signale, ki se ne ponavljajo.

## Razlaga

**1. Štirje poskusi in vzorec.** Brum zapišemo kot $\cos\omega t$ in ga povprečimo čez okno dolžine $T$ s sredino v $t$:

$$\frac1T\int_{t - T/2}^{t + T/2}\cos\omega\tau\,d\tau = \frac{\sin(\omega T/2)}{\omega T/2}\cos\omega t.$$

Račun je kratek: primitivna funkcija je $\frac{\sin\omega\tau}{\omega}$, razlika sinusov pa da $2\sin\frac{\omega T}{2}\cos\omega t$. Za $50\,\mathrm{Hz}$ je $\frac{\omega T}{2} = 50\pi T$ in dobimo:

| Okno $T$ | $\frac{\omega T}{2}$ | Faktor |
|---|---|---|
| $10\,\mathrm{ms}$ | $\frac{\pi}{2}$ | $0{,}637$ |
| $20\,\mathrm{ms}$ | $\pi$ | $0$ |
| $30\,\mathrm{ms}$ | $\frac{3\pi}{2}$ | $-0{,}212$ |
| $40\,\mathrm{ms}$ | $2\pi$ | $0$ |

Dve stvari sta vredni pozornosti. Frekvenca se ni spremenila; nihanje se je le pomnožilo s številom. To število je odvisno samo od okna in frekvence, ne od časa. Pri $30\,\mathrm{ms}$ je negativno, zato je ostanek obrnjen. Postavi sredino okna na vrh bruma: okno poleg vrha zajame še obe sosednji dolini. Ena se z vrhom izniči, druga ostane, zato je povprečje negativno.

Preveri na skici. Okno najprej premikaj po času in opazuj, kako se barvni ploščini izničujeta. Nato poišči dolžino med $20$ in $40\,\mathrm{ms}$, pri kateri je obrnjeni ostanek največji.

:::skica okno-povprecja/brum
opis: Interaktivna skica. Zgoraj je brum s periodo 20 ms in osenčeno okno, ki ga učenec premika po času; pod njim je potek povprečja. Drugi graf kaže faktor v odvisnosti od dolžine okna. Začetno okno je dolgo 10 ms s sredino pri 0, faktor je 0,637. Z drsnikom se dolžina okna spreminja od 1 do 60 ms: pri 20, 40 in 60 ms je faktor 0, pri 30 ms je −0,212, največji obrnjeni ostanek pa je pri približno 28,6 ms, kjer je faktor −0,217.
:::

Faktor lahko zapišemo enotno. Če je $h(\tau)$ utež okna (tu $\frac1T$ znotraj in $0$ zunaj), je faktor pri frekvenci $\omega$ enak $\int h(\tau)e^{-i\omega\tau}\,d\tau$. Ta integral si zasluži ime.

**2. Definicija.** Funkcija $f$ naj bo **absolutno integrabilna**, torej $\int_{-\infty}^\infty|f(t)|\,dt < \infty$. Pišemo $f \in L^1$.

**Definicija.** **Fourierova transformiranka** funkcije $f \in L^1$ je

$$F(\omega) = \int_{-\infty}^\infty f(t)e^{-i\omega t}\,dt, \qquad \omega \in \mathbb{R}.$$

Pišemo $F = \mathcal{F}\{f\}$. Kadar je $f$ signal v času, imenujemo $F$ njegov **spekter**, $|F|$ **amplitudni spekter**, $\arg F$ **fazni spekter** in $|F|^2$ **energijski spekter**. Krožna frekvenca $\omega$ in frekvenca $\nu$ v hertzih sta povezani z $\omega = 2\pi\nu$.

**Izrek (osnovne lastnosti).** Če je $f \in L^1$, potem $F(\omega)$ obstaja za vsak realen $\omega$, je zvezna in omejena, $|F(\omega)| \le \int_{-\infty}^\infty|f(t)|\,dt$, ter gre proti $0$, ko $\omega \to \pm\infty$ (Riemann-Lebesgueova lema).

**Dokaz ocene.** Ker je $|e^{-i\omega t}| = 1$, je

$$|F(\omega)| \le \int|f(t)||e^{-i\omega t}|\,dt = \int|f(t)|\,dt.$$

Integral zato absolutno konvergira pri vsakem $\omega$. $\square$

Od kod povezava z vrsto? Koeficient periodične funkcije je $\gamma_n = \frac1T\int_{-T/2}^{T/2}f e^{-in\omega_0t}\,dt$, torej za signal, ki je nič zunaj ene periode, kar $\gamma_n = \frac1TF(n\omega_0)$. Ko perioda raste, se harmoniki zgostijo z razmikom $\omega_0 = \frac{2\pi}{T}$ in vsota $\sum\gamma_ne^{in\omega_0t}$ postane Riemannova vsota za integral. To je pot do inverza:

**Izrek (inverzna formula).** Naj bo $f \in L^1$ odsekoma gladka na vsakem omejenem intervalu. Potem je za vsak $t$

$$\lim_{W \to \infty}\frac{1}{2\pi}\int_{-W}^{W}F(\omega)e^{i\omega t}\,d\omega = \frac{f(t^-) + f(t^+)}{2}.$$

Če je $f$ zvezna in tudi $F \in L^1$, je $f(t) = \frac{1}{2\pi}\int_{-\infty}^\infty F(\omega)e^{i\omega t}\,d\omega$ za vsak $t$. Zvezni funkciji z enakima spektroma sta zato enaki.

**3. Kratek signal, širok spekter.** Vzemimo pravokotni sunek višine $1$ na $[-a, a]$. Njegov spekter je

$$F(\omega) = \int_{-a}^{a}e^{-i\omega t}\,dt = \frac{2\sin a\omega}{\omega},$$

$$F(0) = 2a.$$

Primerjaj tri širine:

| $a$ | trajanje $2a$ | $F(0)$ | prva ničla |
|---|---|---|---|
| $\frac12$ | $1$ | $1$ | $2\pi$ |
| $1$ | $2$ | $2$ | $\pi$ |
| $2$ | $4$ | $4$ | $\frac{\pi}{2}$ |

Produkt trajanja in prve ničle je vedno $2\pi$. Kar v času stisneš, se po frekvenci raztegne.

:::risba graf
opis: Spekter pravokotnega sunka višine 1 na intervalu od −a do a, pri a = {a}. V sredini je visok vrh 2a, levo in desno se izmenjujejo vse nižji valovi. V aplikaciji polovično trajanje a spreminjaš z drsnikom: večji a da višji in ožji osrednji vrh.
x: -10 .. 10 | 2 | ω
y: -2 .. 6 | 1 | F
drsnik: a | 0,5 .. 3 | 0,25 | 1 | polovično trajanje a
f: 2*sin(a*x)/x | modra
točka: pi/a; 0 | prva ničla | nad desno
podnapis: Spekter sunka s polovičnim trajanjem a = {a}
:::

:::premisli
Telekomunikacijski kanal pošilja bite kot pravokotne sunke. Hitrost prenosa želiš podvojiti, zato vsak sunek skrajšaš na polovico. Napovej, kaj se zgodi s frekvenčnim pasom do prve ničle in z vrednostjo $F(0)$, če višina sunka ostane ista.
---
Pas se podvoji, saj je produkt trajanja in prve ničle stalen. $F(0)$ se razpolovi: enaka je ploščini sunka $\int f\,dt$. Hitrejši prenos torej ne pride zastonj, plačaš ga s širšim pasom.
:::

**4. Eksponentni zgledi.** Naj bo $a > 0$. Za enostranski signal $f(t) = e^{-at}$ pri $t \ge 0$ in $0$ sicer dobimo

$$F(\omega) = \int_0^\infty e^{-(a + i\omega)t}\,dt = \frac{1}{a + i\omega}.$$

Pri dvostranskem $e^{-a|t|}$ se prišteje še zrcalna polovica: $\frac{1}{a + i\omega} + \frac{1}{a - i\omega} = \frac{2a}{a^2 + \omega^2}$. Prvi spekter je kompleksen, ker signal ni simetričen. Drugi je realen in sod, ker je takšen tudi signal.

**5. Pravila računanja.** Naj bosta $f, g \in L^1$ s transformirankama $F$ in $G$.

| Signal | Spekter | Ime |
|---|---|---|
| $\alpha f + \beta g$ | $\alpha F + \beta G$ | linearnost |
| $f(t - t_0)$ | $e^{-i\omega t_0}F(\omega)$ | zakasnitev |
| $e^{i\omega_1t}f(t)$ | $F(\omega - \omega_1)$ | modulacija |
| $f(ct)$, $c \ne 0$ | $\frac{1}{\lvert c\rvert}F\left(\frac{\omega}{c}\right)$ | raztezanje |
| $f'(t)$ | $i\omega F(\omega)$ | odvod |

**Izpeljava zakasnitve.** S substitucijo $\tau = t - t_0$ je

$$\int f(t - t_0)e^{-i\omega t}\,dt = e^{-i\omega t_0}\int f(\tau)e^{-i\omega\tau}\,d\tau.$$

Ker ima $e^{-i\omega t_0}$ absolutno vrednost $1$, zakasnitev spremeni samo fazo; amplitudni spekter ne ve, **kdaj** se je signal zgodil.

**Izrek (transformiranka odvoda).** Če je $f$ zvezna in odsekoma gladka ter sta $f, f' \in L^1$, je $\mathcal{F}\{f'\} = i\omega F(\omega)$.

**Dokaz.** Ker je $f' \in L^1$, ima $f(t) = f(0) + \int_0^tf'$ limiti pri $t \to \pm\infty$. Ker je tudi $f \in L^1$, sta obe limiti $0$. Integracija po delih zato nima robnih členov: $\int f'e^{-i\omega t}\,dt = i\omega\int fe^{-i\omega t}\,dt$. $\square$

**6. Konvolucija.** Drseče povprečje iz uganke je poseben primer širše operacije: vsaka izhodna vrednost je utežena vsota vhodnih.

**Definicija.** **Konvolucija** funkcij $f, g \in L^1$ je

$$(f * g)(t) = \int_{-\infty}^\infty f(\tau)g(t - \tau)\,d\tau.$$

Preberi jo takole: drugo funkcijo zrcališ, zamakneš za $t$, pomnožiš s prvo in izračunaš ploščino. Pri dveh enakih pravokotnikih širine $1$ in višine $1$ je ta ploščina dolžina prekrivanja, torej $1 - |t|$ za $|t| \le 1$ in $0$ sicer. Iz dveh sunkov s skoki nastane zvezen trikotnik.

:::risba graf
opis: Črtkan pravokotni sunek višine 1 od −0,5 do 0,5 in njegova konvolucija s samim seboj: trikotnik od −1 do 1 z vrhom 1 v točki 0.
x: -2 .. 2 | 0,5 | t
y: 0 .. 1,5 | 0,5
črta: -2; 0 -> -0,5; 0 -> -0,5; 1 -> 0,5; 1 -> 0,5; 0 -> 2; 0 | siva črtkano
črta: -2; 0 -> -1; 0 -> 0; 1 -> 1; 0 -> 2; 0 | modra debelo
napis: 0,55; 0,9 | sunek | desno
napis: 0,85; 0,3 | konvolucija | desno
:::

Kaj se zgodi s spektri? Poskusimo na znanem paru. Odziv $e^{-at}$ ($t \ge 0$) konvoluiramo s samim seboj: za $t \ge 0$ je $\int_0^te^{-a\tau}e^{-a(t-\tau)}\,d\tau = te^{-at}$. Njegov spekter je $\int_0^\infty te^{-(a+i\omega)t}\,dt = \frac{1}{(a + i\omega)^2}$, ravno kvadrat prvotnega. Vzorec velja splošno.

**Izrek (o konvoluciji).** Če sta $f, g \in L^1$, je tudi $f * g \in L^1$ in velja

$$\mathcal{F}\{f * g\} = F(\omega) \cdot G(\omega).$$

**Dokaz.** Integral

$$\iint|f(\tau)||g(t - \tau)|\,dt\,d\tau = \int|f|\,d\tau \cdot \int|g|\,dt$$

je končen. Zato $(f * g)(t)$ obstaja za skoraj vsak $t$, $f * g$ je v $L^1$ in po Fubinijevem izreku smemo zamenjati vrstni red integracije:

$$\int\left(\int f(\tau)g(t - \tau)\,d\tau\right)e^{-i\omega t}\,dt = \int f(\tau)\left(\int g(t - \tau)e^{-i\omega t}\,dt\right)d\tau.$$

Notranji integral je po pravilu o zakasnitvi $e^{-i\omega\tau}G(\omega)$. Ostane

$$G(\omega)\int f(\tau)e^{-i\omega\tau}\,d\tau = F(\omega)G(\omega). \quad \square$$

Naprava, ki je linearna in se s časom ne spreminja, deluje prav tako: izhod je konvolucija vhoda s funkcijo $h$, ki jo imenujemo **impulzni odziv**, v spektru pa se vhod pomnoži s $H = \mathcal{F}\{h\}$, **frekvenčnim odzivom**. Filtriranje je množenje.

**7. Parsevalova enakost.** Poskus: za $f = e^{-|t|}$ je $\int f^2\,dt = 2\int_0^\infty e^{-2t}\,dt = 1$. V spektru je $\int_{-\infty}^\infty\frac{4}{(1 + \omega^2)^2}\,d\omega = 4 \cdot \frac{\pi}{2} = 2\pi$. Številki se razlikujeta natanko za faktor $2\pi$.

**Izrek (Parseval).** Če je $f \in L^1$ in $\int|f|^2\,dt < \infty$, potem velja

$$\int_{-\infty}^\infty|f(t)|^2\,dt = \frac{1}{2\pi}\int_{-\infty}^\infty|F(\omega)|^2\,d\omega.$$

**Dokaz** (za zvezno $f$, pri kateri je tudi $F \in L^1$). Konjugirana inverzna formula je $\overline{f(t)} = \frac{1}{2\pi}\int\overline{F(\omega)}e^{-i\omega t}\,d\omega$. Vstavimo jo v $\int f\overline f\,dt$ in zamenjamo vrstni red, kar dopušča Fubini, ker sta $f$ in $F$ absolutno integrabilni:

$$\int f(t)\overline{f(t)}\,dt = \frac{1}{2\pi}\int\overline{F(\omega)}\left(\int f(t)e^{-i\omega t}\,dt\right)d\omega,$$

$$\int f(t)\overline{f(t)}\,dt = \frac{1}{2\pi}\int|F(\omega)|^2\,d\omega. \quad \square$$

Levo stran imenujemo **energija** signala. Enakost pove, da je $\frac{1}{2\pi}|F(\omega)|^2$ gostota energije po krožni frekvenci. Pri $e^{-|t|}$ na pas $|\omega| \le 1$ odpade $\frac12 + \frac1\pi = 0{,}818$, torej $82\,\%$ energije.

:::premisli
Signal zakasniš za $5\,\mathrm{ms}$ in mu obrneš predznak. Ali se njegova energija, porazdeljena po frekvencah, kaj spremeni? Odgovori brez računanja integrala.
---
Ne. Zakasnitev pomnoži $F$ s številom absolutne vrednosti $1$, obrat predznaka z $-1$. $|F(\omega)|^2$ ostane isti pri vsaki frekvenci. Iz samega energijskega spektra zato signala ne moreš enolično obnoviti: manjka faza.
:::

**8. Parcialna enačba postane navadna.** Pravilo za odvod ima še večjo korist kot filtriranje. Naj bo $w(x, t)$ temperaturna razlika do okolice v dolgi tanki, bočno izolirani palici, $D > 0$ temperaturna prevodnost snovi in $f$ začetna razporeditev:

$$\frac{\partial w}{\partial t} = D\,\frac{\partial^2w}{\partial x^2},$$

$$w(x, 0) = f(x), \quad x \in \mathbb{R},\ t > 0.$$

Transformiramo po **kraju** $x$, čas je ob tem parameter. Privzamemo, da so $f$ in za vsak $t > 0$ tudi $w$, $w_x$, $w_{xx}$ v $L^1$, da smemo po $t$ odvajati pod integralom in da gre $\int|w(x, t) - f(x)|\,dx$ proti $0$, ko $t \to 0^+$ (zato gre $\hat w(\omega, t)$ proti $F(\omega)$). Dva odvoda po $x$ dasta faktor $(i\omega)^2 = -\omega^2$, zato pri vsakem $\omega$ ostane navadna diferencialna enačba prvega reda:

$$\frac{\partial\hat w}{\partial t} = -D\omega^2\hat w, \quad \hat w(\omega, 0) = F(\omega).$$

Od tod sledi

$$\hat w(\omega, t) = F(\omega)e^{-D\omega^2t}.$$

Že iz spektra vidiš, kaj se dogaja: ostre podrobnosti (velik $\omega$) izginejo prve, $\hat w(0, t) = F(0)$ pa se ne spreminja, torej se toplota ohrani. Nazaj pridemo z izrekom o konvoluciji. Faktor $e^{-\sigma^2\omega^2/2}$ je spekter Gaussovega profila $\frac{1}{\sigma\sqrt{2\pi}}e^{-x^2/(2\sigma^2)}$ (izpeljava je v Nalogi 3), tu pa je $\sigma^2 = 2Dt$:

$$w(x, t) = \frac{1}{\sqrt{4\pi Dt}}\int_{-\infty}^\infty f(\xi)\,e^{-\frac{(x - \xi)^2}{4Dt}}\,d\xi.$$

Rešitev je uteženo drseče povprečje začetne temperature z oknom, ki se s časom širi. Postopek velja za linearne enačbe s konstantnimi koeficienti na vsej premici: transformiraj po $x$, reši navadno enačbo po $t$, vrni se s konvolucijo.

**9. Uganka v eni vrstici.** Okno $T$ ima frekvenčni odziv $H(\omega) = \frac{\sin(\omega T/2)}{\omega T/2}$. Ničle ima natanko tam, kjer je $T$ celo število period, med njimi pa menja predznak. Okno $30\,\mathrm{ms}$ obsega poldrugo periodo, zato pusti $21\,\%$ bruma z obrnjenim predznakom. Merilniki zato izberejo $20\,\mathrm{ms}$ ali večkratnik, ne kar »čim več«.

## Rešeni primeri

### Primer 1 (lažji): nizkoprepustni filter

Preprost filter iz upora in kondenzatorja ima impulzni odziv $h(t) = \frac{1}{\tau_0}e^{-t/\tau_0}$ za $t \ge 0$ in $0$ sicer, s časovno konstanto $\tau_0 = 2{,}0\,\mathrm{ms}$. Kolikšen delež amplitude prepusti pri $50\,\mathrm{Hz}$ in za koliko zakasni to nihanje?

**Podatki:** $h(t) = \frac{1}{\tau_0}e^{-t/\tau_0}$ za $t \ge 0$, $\tau_0 = 2{,}0\,\mathrm{ms}$, $\nu = 50\,\mathrm{Hz}$
**Iščemo:** $H(\omega)$, $|H|$ pri $50\,\mathrm{Hz}$ in zakasnitev $\Delta t$

:::formula
$\mathcal{F}\{e^{-at},\ t \ge 0\} = \frac{1}{a + i\omega}$; $\omega = 2\pi\nu$; zakasnitev je $\Delta t = -\frac{\arg H}{\omega}$
:::

**Rešitev:**

1. Uporabimo znani par z $a = \frac{1}{\tau_0}$ in linearnost: $H(\omega) = \frac{1}{\tau_0} \cdot \frac{1}{1/\tau_0 + i\omega} = \frac{1}{1 + i\omega\tau_0}$.
2. Pri $50\,\mathrm{Hz}$ je $\omega = 100\pi\,\mathrm{s^{-1}}$ in $\omega\tau_0 = 100\pi \cdot 0{,}002 = 0{,}628$.
3. Absolutna vrednost: $|H| = \frac{1}{\sqrt{1 + 0{,}628^2}} = 0{,}847$.
4. Faza je

   $$\arg H = -\arctan 0{,}628 = -0{,}561.$$

   Predznak minus pomeni zaostajanje.
5. Zakasnitev: $\Delta t = \frac{0{,}561}{100\pi} = 0{,}00179\,\mathrm{s}$.
6. Odgovor: filter prepusti $85\,\%$ amplitude bruma in ga zakasni za $1{,}8\,\mathrm{ms}$. Za odstranitev bruma je drseče povprečje čez $20\,\mathrm{ms}$ precej boljša izbira.

### Primer 2: spekter enega bita

Oddajnik pošlje bit kot pravokotni sunek višine $3\,\mathrm{V}$, ki traja od $t = 2\,\mathrm{\mu s}$ do $t = 6\,\mathrm{\mu s}$. Določi spekter, frekvenco prve ničle v kilohertzih in $\int_{-\infty}^\infty\frac{\sin^22\omega}{\omega^2}\,d\omega$.

**Podatki:** višina $3\,\mathrm{V}$, začetek $2\,\mathrm{\mu s}$, konec $6\,\mathrm{\mu s}$; čas merimo v $\mathrm{\mu s}$, $\omega$ v $\mathrm{\mu s^{-1}}$
**Iščemo:** $F(\omega)$, prvo ničlo $\nu_0$ in vrednost integrala

:::formula
sunek na $[-a, a]$ da $\frac{2\sin a\omega}{\omega}$; $\mathcal{F}\{f(t - t_0)\} = e^{-i\omega t_0}F(\omega)$; $\int|f|^2\,dt = \frac{1}{2\pi}\int|F|^2\,d\omega$
:::

**Rešitev:**

1. Sredina sunka je $t_0 = 4$, polovično trajanje $a = 2$. Zato je to simetrični sunek, zakasnjen za $4\,\mathrm{\mu s}$.
2. Spekter je

   $$F(\omega) = 3e^{-4i\omega} \cdot \frac{2\sin2\omega}{\omega} = \frac{6e^{-4i\omega}\sin2\omega}{\omega}.$$

3. Preizkus pri $\omega \to 0$: $F(0) = 6 \cdot 2 = 12$, enako ploščini $3 \cdot 4 = 12$ v $\mathrm{V\,\mu s}$.
4. Prva ničla: $2\omega = \pi$, torej $\omega = \frac{\pi}{2}\,\mathrm{\mu s^{-1}}$ in

   $$\nu_0 = \frac{\omega}{2\pi} = 0{,}25\,\mathrm{MHz} = 250\,\mathrm{kHz}.$$

   To je obratna vrednost trajanja $4\,\mathrm{\mu s}$.
5. Energija v času: $\int f^2\,dt = 3^2 \cdot 4 = 36$. Faza v $|F|^2$ odpade, zato Parseval da $36 = \frac{1}{2\pi}\int\frac{36\sin^22\omega}{\omega^2}\,d\omega$.
6. Od tod $\int_{-\infty}^\infty\frac{\sin^22\omega}{\omega^2}\,d\omega = 2\pi$.
7. Odgovor: $F(\omega) = \frac{6e^{-4i\omega}\sin2\omega}{\omega}$, prva ničla je pri $250\,\mathrm{kHz}$, integral je $2\pi$. Integrala z elementarno primitivno funkcijo ne bi mogli izračunati.

### Primer 3 (težji): širina spektralne črte

Zvezda oddaja svetlobo določene valovne dolžine, ki jo spektrograf vidi kot razširjeno črto. Naj bo $x$ odmik od sredine črte v nanometrih. Lastni profil črte je $q_1(x) = \frac{a}{\pi(a^2 + x^2)}$ z $a = 0{,}02\,\mathrm{nm}$. Spektrograf ga razmaže: zazna konvolucijo $q_1 * q_2$, kjer je $q_2$ enake oblike z $b = 0{,}05\,\mathrm{nm}$. Določi zaznani profil, njegovo širino na polovični višini in $\int(q_1 * q_2)^2\,dx$.

**Podatki:** $q_1(x) = \frac{a}{\pi(a^2 + x^2)}$, $q_2(x) = \frac{b}{\pi(b^2 + x^2)}$, $a = 0{,}02\,\mathrm{nm}$, $b = 0{,}05\,\mathrm{nm}$
**Iščemo:** $q = q_1 * q_2$, širino na polovični višini in $\int_{-\infty}^\infty q^2\,dx$

:::formula
$\mathcal{F}\{e^{-a|t|}\} = \frac{2a}{a^2 + \omega^2}$; $\mathcal{F}\{f * g\} = FG$; inverzna formula in Parsevalova enakost
:::

**Rešitev:**

1. Neposredna konvolucija zahteva dolg razcep na parcialne ulomke, zato gremo v spekter. Tu ima $x$ vlogo časa.
2. Transformiranke $q_1$ še ne poznamo, poznamo pa par v obratni smeri. Izračunamo inverz funkcije $e^{-a|\omega|}$:

   $$\frac{1}{2\pi}\int e^{-a|\omega|}e^{i\omega x}\,d\omega = \frac{1}{2\pi} \cdot \frac{2a}{a^2 + x^2} = q_1(x).$$

   Integral je isti kot v znanem paru, le vlogi spremenljivk sta zamenjani.
3. Funkciji $q_1$ in $e^{-a|\omega|}$ sta zvezni in absolutno integrabilni, zato velja tudi $\mathcal{F}\{q_1\} = e^{-a|\omega|}$ in enako $\mathcal{F}\{q_2\} = e^{-b|\omega|}$.
4. Izrek o konvoluciji:

   $$\mathcal{F}\{q\} = e^{-a|\omega|}e^{-b|\omega|} = e^{-(a + b)|\omega|}.$$

5. To je transformiranka profila iste oblike s parametrom $a + b = 0{,}07\,\mathrm{nm}$. Zaradi enoličnosti je $q(x) = \frac{0{,}07}{\pi(0{,}07^2 + x^2)}$.
6. Na polovični višini je $x^2 = (a + b)^2$, torej $x = \pm0{,}07$ in širina $2 \cdot 0{,}07 = 0{,}14\,\mathrm{nm}$. Lastna črta ima širino $0{,}04\,\mathrm{nm}$.
7. Parseval:

   $$\int q^2\,dx = \frac{1}{2\pi}\int e^{-2(a+b)|\omega|}\,d\omega = \frac{1}{2\pi} \cdot \frac{1}{a + b}.$$

8. Vstavimo: $\frac{1}{2\pi \cdot 0{,}07} = 2{,}27\,\mathrm{nm^{-1}}$.
9. Odgovor: zaznani profil je spet iste oblike s parametrom $0{,}07\,\mathrm{nm}$ in širino $0{,}14\,\mathrm{nm}$, integral kvadrata je $2{,}27\,\mathrm{nm^{-1}}$. Parametra se seštejeta, zato astronom lastni $a$ dobi tako, da od izmerjenega odšteje instrumentalni $b$.

### Primer 4 – zdaj ti: udarec z merilnim kladivom

Strojnik udari po konstrukciji s kladivom, ki meri silo, in opazuje, katera nihanja vzbudi. Sila je trikotni sunek $p(t) = p_0(1 - |t|/b)$ za $|t| \le b$ in $0$ sicer, kjer sta $p_0 = 2000\,\mathrm{N}$ in $b = 1\,\mathrm{ms}$. Do katere frekvence sunek sploh vzbuja in kolikšen je spekter pri $500\,\mathrm{Hz}$ v primerjavi s $P(0)$?

**Podatki:** $p_0 = 2000\,\mathrm{N}$, $b = 1\,\mathrm{ms} = 0{,}001\,\mathrm{s}$, frekvenca $500\,\mathrm{Hz}$
**Iščemo:** $P(\omega)$, prvo ničlo in razmerje $\frac{P}{P(0)}$ pri $500\,\mathrm{Hz}$

:::formula
trikotnik je konvolucija dveh pravokotnikov širine $b$; $\mathcal{F}\{f * g\} = FG$
:::

**Rešitev:**

1. Naj bo $r$ sunek višine $1$ na $\left[-\frac b2, \frac b2\right]$. Prekrivanje dveh takih sunkov ima dolžino $b - |t|$, zato je $p = \frac{p_0}{b}(r * r)$.
2. Spekter $r$ je $\frac{2\sin(\omega b/2)}{\omega}$, zato je

   $$P(\omega) = \frac{p_0}{b} \cdot \frac{4\sin^2(\omega b/2)}{\omega^2} = p_0b\left(\frac{\sin(\omega b/2)}{\omega b/2}\right)^2.$$

3. Pri $\omega = 0$ je

   $$P(0) = p_0b = 2000 \cdot 0{,}001 = 2\,\mathrm{N\,s}.$$

   To je sunek sile, torej ploščina trikotnika.
4. Upoštevaj $\frac{\omega b}{2} = \pi\nu b$ ter poišči prvo ničlo in vrednost pri $500\,\mathrm{Hz}$.

:::premisli
Kje je prva ničla in kolikšno je razmerje pri $500\,\mathrm{Hz}$? Kaj bi se zgodilo z mehkejšo konico, pri kateri udarec traja dvakrat dlje?
---
Ničla: $\pi\nu b = \pi$, torej $\nu = \frac1b = 1000\,\mathrm{Hz}$. Pri $500\,\mathrm{Hz}$ je $\pi\nu b = \frac\pi2$ in razmerje $\frac{4}{\pi^2} = 0{,}405$, zato je $P = 0{,}81\,\mathrm{N\,s}$. Mehkejša konica da ničlo že pri $500\,\mathrm{Hz}$: počasnejši udarec visokih frekvenc ne vzbudi.
:::

## Pogoste napake

- **»Daljše okno vedno bolj gladi.«** Sklep velja za naključni šum, pri nihanju pa šteje, koliko period okno zajame. Okno $30\,\mathrm{ms}$ je za $50\,\mathrm{Hz}$ slabše od okna $20\,\mathrm{ms}$. Pred izbiro nariši $H(\omega)$ in poišči ničle.
- **Napačen predznak pri zakasnitvi.** Signal $f(t - 3)$ se zgodi pozneje in ima faktor $e^{-3i\omega}$. Študent vidi minus v $t - 3$ in ga »obrne«. Pravilo preveri s substitucijo $\tau = t - t_0$.
- **Spekter produkta kot produkt spektrov.** Produktu spektrov ustreza **konvolucija** signalov, ne njihov produkt. Produkt dveh signalov ima spekter $\frac{1}{2\pi}(F * G)$.
- **Izgubljen faktor $2\pi$.** Tu stoji $\frac{1}{2\pi}$ pri inverzu in v Parsevalovi enakosti. Druge knjige ga postavijo drugam ali uporabijo $\nu$ namesto $\omega$. Preden vzameš par iz tabele, preveri definicijo.
- **Transformiranka funkcije, ki ni v $L^1$.** Integral $\int_{-\infty}^\infty e^{-i\omega t}\,dt$ za konstanto $1$ ne konvergira. Takih signalov ta definicija ne pokrije; potrebuješ razširitev iz razdelka »Bolj natančno« ali Laplaceovo transformacijo.

## Povzetek

- **Fourierova transformiranka** (spekter) absolutno integrabilne funkcije:

$$F(\omega) = \int_{-\infty}^\infty f(t)e^{-i\omega t}\,dt$$

- **Inverz** ima faktor $\frac{1}{2\pi}$ in eksponent $e^{i\omega t}$; v skoku da sredino skoka.
- **Širina**: krajši signal ima širši spekter; sunek trajanja $2a$ ima prvo ničlo pri $\frac{\pi}{a}$.
- **Zakasnitev** za $t_0$ pomnoži spekter z $e^{-i\omega t_0}$; amplituda ostane ista.
- **Odvod** postane množenje z $i\omega$.
- **Konvolucija** $(f * g)(t) = \int f(\tau)g(t - \tau)\,d\tau$ postane produkt spektrov:

$$\mathcal{F}\{f * g\} = F \cdot G$$

- **Toplotna enačba** $w_t = Dw_{xx}$ po transformaciji po $x$ postane navadna, zato je $\hat w = Fe^{-D\omega^2t}$; rešitev je konvolucija začetnega stanja z Gaussovim profilom.
- **Parsevalova enakost** ohranja energijo:

$$\int|f|^2\,dt = \frac{1}{2\pi}\int|F|^2\,d\omega$$

## Za izpit

Znati moraš povedati:

- definicijo transformiranke, pogoj $f \in L^1$ in dokaz ocene $|F(\omega)| \le \int|f|\,dt$,
- inverzno formulo s pogoji in vrednostjo v skoku,
- izpeljavo spektrov pravokotnega sunka, $e^{-at}$ ($t \ge 0$) in $e^{-a|t|}$,
- pravili za zakasnitev in odvod z dokazoma,
- izrek o konvoluciji z dokazom (kje uporabimo Fubinijev izrek),
- Parsevalovo enakost z dokazom in njen pomen za energijo,
- reševanje toplotne enačbe na premici: privzetke, enačbo za spekter in vrnitev s konvolucijo.

### Naloga 1

Robotska roka naj sledi želeni poti $x(t) = e^{-|t|}$ (čas v sekundah, odmik v centimetrih), a prehitri gibi obrabljajo pogon. Zato izberemo dejansko pot $y(t)$, ki minimizira

$$J[y] = \int_{-\infty}^\infty\left((y - x)^2 + \lambda y'^2\right)dt,$$

kjer je $\lambda = 4\,\mathrm{s^2}$.

(a) S Parsevalovo enakostjo pokaži, da je optimalni spekter $Y = \frac{X}{1 + \lambda\omega^2}$. (b) Določi $y(t)$. (c) Izračunaj najmanjšo vrednost $J$ in jo primerjaj s potema $y = x$ in $y = 0$.

**Rešitev:**

1. (a) Odvodu ustreza $i\omega Y$, zato je

   $$J = \frac{1}{2\pi}\int\left(|Y - X|^2 + \lambda\omega^2|Y|^2\right)d\omega.$$

2. $X$ je realna funkcija, ker je $x$ soda. Dopolnitev do kvadrata pri fiksnem $\omega$ da integrand v obliki

   $$(1 + \lambda\omega^2)\left|Y - \frac{X}{1 + \lambda\omega^2}\right|^2 + \frac{\lambda\omega^2}{1 + \lambda\omega^2}X^2.$$

3. Drugi člen od $Y$ ni odvisen, prvi je nenegativen. Najmanjša vrednost nastopi natanko tedaj, ko je prvi člen povsod $0$, torej pri $Y = \frac{X}{1 + \lambda\omega^2}$.
4. (b) $X = \frac{2}{1 + \omega^2}$, zato je $Y = \frac{2}{(1 + \omega^2)(1 + 4\omega^2)}$.
5. Parcialni ulomki v spremenljivki $\omega^2$:

   $$\frac{1}{(1 + \omega^2)(1 + 4\omega^2)} = -\frac13 \cdot \frac{1}{1 + \omega^2} + \frac43 \cdot \frac{1}{1 + 4\omega^2}.$$

6. Inverza: $\frac{2}{1 + \omega^2}$ pripada $e^{-|t|}$. Iz para z $a = \frac12$, ki je $\frac{1}{1/4 + \omega^2} = \frac{4}{1 + 4\omega^2}$, sledi, da $\frac{1}{1 + 4\omega^2}$ pripada $\frac14e^{-|t|/2}$.
7. Seštejemo:

   $$y(t) = -\frac13e^{-|t|} + 2 \cdot \frac43 \cdot \frac14e^{-|t|/2} = \frac23e^{-|t|/2} - \frac13e^{-|t|}.$$

8. Preizkus: $y(0) = \frac23 - \frac13 = \frac13$. Ploščini sta enaki, kot zahteva $Y(0) = X(0)$: $2\left(\frac43 - \frac13\right) = 2$.
9. (c) Najmanjša vrednost je $J_{\min} = \frac{1}{2\pi}\int X\left(X - Y\right)d\omega$, saj je $\frac{\lambda\omega^2}{1 + \lambda\omega^2}X = X - Y$. Ker sta $X$ in $Y$ realni, je to v času $\int x(x - y)\,dt$.
10. Velja $\int x^2\,dt = 1$ in

    $$\int xy\,dt = 2\left(\frac23 \cdot \frac{1}{3/2} - \frac13 \cdot \frac12\right) = 2\left(\frac49 - \frac16\right) = \frac59,$$

    torej $J_{\min} = 1 - \frac59 = \frac49$.
11. Primerjava: za $y = x$ je $J = 4\int x'^2\,dt = 4$, za $y = 0$ je $J = \int x^2\,dt = 1$.
12. Odgovor: optimalna pot je $y = \frac23e^{-|t|/2} - \frac13e^{-|t|}$ s ceno $\frac49$. Oster vrh želene poti nadomesti nižji in zaobljen; odvod $y$ je v $0$ zvezen. Glajenje je nizkoprepustni filter $\frac{1}{1 + \lambda\omega^2}$.

### Naloga 2

Program za obdelavo zvoka doda odmev tako, da posnetek $f$ konvoluira z odzivom dvorane $g$. (a) Natančno navedi in dokaži izrek o konvoluciji. (b) Z njim pokaži, da je $f * g = g * f$ za zvezni omejeni $f, g \in L^1$. (c) Utemelji, ali lahko odmev ustvari frekvenco, ki je v posnetku ni.

**Rešitev:**

1. (a) Izrek: če sta $f, g \in L^1$, potem je $f * g \in L^1$ in $\mathcal{F}\{f * g\}(\omega) = F(\omega)G(\omega)$ za vsak $\omega$.
2. Dokaz:

   $$\iint|f(\tau)g(t - \tau)|\,dt\,d\tau = \int|f(\tau)|\left(\int|g(t - \tau)|\,dt\right)d\tau = \int|f|\,d\tau \cdot \int|g|\,dt < \infty.$$

   Zato je $f * g$ absolutno integrabilna in Fubinijev izrek dovoli zamenjavo vrstnega reda.
3. Zato je

   $$\mathcal{F}\{f * g\} = \int f(\tau)\left(\int g(t - \tau)e^{-i\omega t}\,dt\right)d\tau.$$

   S substitucijo $s = t - \tau$ je notranji integral $e^{-i\omega\tau}G(\omega)$.
4. Ostane

   $$G(\omega)\int f(\tau)e^{-i\omega\tau}\,d\tau = F(\omega)G(\omega). \quad \square$$

5. (b) Množenje števil je komutativno:

   $$\mathcal{F}\{f * g\} = FG = GF = \mathcal{F}\{g * f\}.$$

   Konvoluciji imata isti spekter. Pri zveznih omejenih $f, g \in L^1$ sta obe konvoluciji zvezni, zato sta po enoličnosti enaki v vsaki točki.
6. (c) Če je $F(\omega_1) = 0$, je tudi $F(\omega_1)G(\omega_1) = 0$, ne glede na $G$.
7. Odgovor: konvolucija frekvenc ne ustvari; posamezno frekvenco lahko samo ojača, oslabi ali ji spremeni fazo. Če se v posnetku pojavijo nove frekvence, naprava ni linearna ali pa se s časom spreminja (popačenje).

### Naloga 3

Sliko zvezde vzdolž ene osi opiše profil $f_\sigma(x) = \frac{1}{\sigma\sqrt{2\pi}}e^{-x^2/(2\sigma^2)}$; $x$ merimo v kotnih sekundah (oznaka $″$, $\frac{1}{3600}$ stopinje). (a) Z diferencialno enačbo izpelji $\mathcal{F}\{f_\sigma\} = e^{-\sigma^2\omega^2/2}$; vzemi $\int f_\sigma\,dx = 1$. (b) Ozračje razmaže sliko s $\sigma_1 = 0{,}3″$, optika s $\sigma_2 = 0{,}4″$; skupni profil je konvolucija. Določi skupni $\sigma$ in razmerje med vršno vrednostjo z optično razmazanostjo in brez nje. (c) Laserski impulz segreje ozko progo na dolgi jekleni palici, tako da ima temperaturna razlika obliko Gaussovega profila s $\sigma_0 = 3\,\mathrm{mm}$. Temperaturna prevodnost jekla je $D = 12\,\mathrm{mm^2/s}$. Kdaj se profil razširi na $\sigma = 5\,\mathrm{mm}$ in na kolikšen delež tedaj pade najvišja temperaturna razlika?

**Rešitev:**

1. (a) Odvajamo: $f_\sigma'(x) = -\frac{x}{\sigma^2}f_\sigma(x)$.
2. Leva stran ima transformiranko $i\omega F(\omega)$.
3. Za desno odvajamo $F$ po $\omega$: $F'(\omega) = \int(-ix)f_\sigma e^{-i\omega x}\,dx$, torej je $\mathcal{F}\{xf_\sigma\} = iF'(\omega)$. Odvajanje pod integralom je dovoljeno, ker je $|x|f_\sigma \in L^1$.
4. Enačba: $i\omega F = -\frac{i}{\sigma^2}F'$, torej $F' = -\sigma^2\omega F$.
5. Rešitev je $F(\omega) = F(0)e^{-\sigma^2\omega^2/2}$ in $F(0) = \int f_\sigma\,dx = 1$. $\square$
6. (b) Izrek o konvoluciji: spekter skupnega profila je

   $$e^{-\sigma_1^2\omega^2/2}e^{-\sigma_2^2\omega^2/2} = e^{-(\sigma_1^2 + \sigma_2^2)\omega^2/2}.$$

7. Profil je spet iste oblike s $\sigma = \sqrt{0{,}3^2 + 0{,}4^2} = 0{,}5$, torej $0{,}5″$.
8. Vršna vrednost je $\frac{1}{\sigma\sqrt{2\pi}}$, razmerje zato $\frac{0{,}3}{0{,}5} = 0{,}6$.
9. (c) Iz $\hat w = Fe^{-D\omega^2t}$ in $F(\omega) = F(0)e^{-\sigma_0^2\omega^2/2}$ sledi $\hat w = F(0)e^{-(\sigma_0^2 + 2Dt)\omega^2/2}$. Profil ostane Gaussov, $\sigma^2 = \sigma_0^2 + 2Dt$.
10. Čas je $t = \frac{\sigma^2 - \sigma_0^2}{2D} = \frac{25 - 9}{24} = 0{,}67\,\mathrm{s}$. Ploščina $F(0)$ se ohrani, zato vrh pade v razmerju širin, na $\frac35 = 0{,}6$.
11. Odgovor: skupna razmazanost je $0{,}5″$, vrh pade na $60\,\%$; toplotni profil se na $5\,\mathrm{mm}$ razširi po $0{,}67\,\mathrm{s}$ in ima tedaj $60\,\%$ začetnega vrha. Pri tej obliki se seštevajo **kvadrati** širin, pri profilih iz Primera 3 pa širine same. Oblika profila torej ni nepomembna podrobnost.

## Drugače: Korak za korakom s številkami

Uganko lahko ponoviš na roke. Senzor vsako sekundo zapiše temperaturo, ki niha s periodo štirih meritev: $14, 10, 6, 10, 14, 10, 6, 10, \dots$ Povprečje je $10$, amplituda nihanja $4$.

1. **Okno štirih meritev.** $\frac{14 + 10 + 6 + 10}{4} = 10$. Kjerkoli začneš, je vsota enaka; nihanje izgine.
2. **Okno šestih, začetek pri 14.**

   $$\frac{14 + 10 + 6 + 10 + 14 + 10}{6} = \frac{64}{6} = 10{,}67.$$

3. **Okno šestih, začetek pri 6.** $\frac{6 + 10 + 14 + 10 + 6 + 10}{6} = \frac{56}{6} = 9{,}33$.
4. **Kje je sredina okna?** V 2. koraku okno obsega meritve $0$ do $5$, sredina je pri $2{,}5$. Tam je signal med $6$ in $10$, torej v dolini. Povprečje pa je **nad** $10$. Nihanje se je obrnilo.
5. **Kolikšen je faktor?** Nihanje $4\cos\frac{\pi t}{2}$ ima pri $t = 2{,}5$ vrednost $-2{,}83$, odmik povprečja je $+0{,}67$. Razmerje je $\frac{0{,}667}{-2{,}83} = -0{,}236$.
6. **Primerjava z zveznim računom.** Okno obsega poldrugo periodo, zato zvezni faktor znaša $\frac{\sin1{,}5\pi}{1{,}5\pi} = -0{,}212$. Majhna razlika nastane, ker smo integral nadomestili s šestimi točkami.

Pri računalniški obdelavi signalov je vsota točk namesto integrala pravilo; ustrezna transformacija se imenuje diskretna Fourierova transformacija.

## Drugače: Uporaba v stroki

- **Telekomunikacije.** Modulacija $e^{i\omega_1t}f(t)$ spekter prestavi k nosilni frekvenci $\omega_1$. Več postaj tako deli isti prostor, vsaka v svojem pasu; skrajšanje bitov zahteva širši pas.
- **Merilna elektronika.** Digitalni voltmetri integrirajo čez cele periode omrežja, da se brum izniči. V omrežjih s $60\,\mathrm{Hz}$ je primerno okno $16{,}7\,\mathrm{ms}$, okno $100\,\mathrm{ms}$ pa ustreza obema.
- **Strojništvo.** Razmerje med spektrom odziva in spektrom udarca kladiva je frekvenčni odziv konstrukcije. Njegovi vrhovi pokažejo lastne frekvence, še preden stroj steče.
- **Astronomija in optika.** Slika teleskopa je konvolucija prave slike z razmazanostjo naprave. Z deljenjem spektrov jo delno izostrijo, a tam, kjer je spekter naprave skoraj nič, s tem ojačajo šum.
- **Računalništvo.** Hitra Fourierova transformacija za spekter $n$ točk potrebuje približno $n\log n$ operacij namesto $n^2$. Zato dolge konvolucije računajo kot produkt spektrov.

## Drugače: Bolj natančno

**Razširitev na $L^2$.** Funkcija $\frac{\sin t}{t}$ ni v $L^1$, ima pa končno energijo. Plancherelov izrek pove, da se transformacija z $L^1 \cap L^2$ enolično zvezno razširi na ves $L^2$, tam je obrnljiva in do faktorja $2\pi$ ohranja skalarni produkt: $\int f\overline g\,dt = \frac{1}{2\pi}\int F\overline G\,d\omega$. Parsevalova enakost je primer $g = f$.

**Načelo nedoločenosti.** Obratna zveza širin iz 3. razdelka ima natančno obliko. Če je $\int|f|^2 = 1$ in $\sigma_t$, $\sigma_\omega$ označujeta standardna odklona gostot $|f|^2$ in $\frac{1}{2\pi}|F|^2$, velja $\sigma_t\sigma_\omega \ge \frac12$. Enačaj doseže samo Gaussova oblika. V kvantni mehaniki je to Heisenbergova neenakost za lego in gibalno količino.

**Konstanta in čisti sinus.** Nista v $L^1$ in tudi nimata končne energije. Obravnavamo ju v prostoru posplošenih funkcij, kjer je $\mathcal{F}\{1\} = 2\pi\delta(\omega)$ in ima $e^{i\omega_1t}$ spekter $2\pi\delta(\omega - \omega_1)$; $\delta$ je Diracova delta, zbrana v eni točki. Fourierova vrsta je s tega vidika spekter iz samih osamljenih črt.

**Dogovori.** Z $\nu$ namesto $\omega$ se glasi $\hat f(\nu) = \int f(t)e^{-2\pi i\nu t}\,dt$. Tedaj v inverzu in Parsevalovi enakosti ni nobenega faktorja. Simetrična oblika postavi $\frac{1}{\sqrt{2\pi}}$ pred oba integrala; izrek o konvoluciji potem dobi dodaten faktor $\sqrt{2\pi}$.

## Preveri se

? Katera trditev velja za vsako realno funkcijo $f \in L^1$ in njen spekter $F$?
- $F(\omega)$ je realno število za vsak $\omega$.
~ To velja za sode funkcije. Enostranski $e^{-at}$ ima kompleksen spekter $\frac{1}{a + i\omega}$.
+ $F(0) = \int_{-\infty}^\infty f(t)\,dt$
- $F$ je vedno absolutno integrabilna.
~ Spekter pravokotnega sunka pada kot $\frac{1}{\omega}$ in ni v $L^1$, čeprav je sunek.
- Če signal zakasnimo, se spremeni $|F(\omega)|$.
~ Zakasnitev pomnoži $F$ z $e^{-i\omega t_0}$, ki ima absolutno vrednost $1$; spremeni se samo faza.
> Pri $\omega = 0$ je $e^{-i\omega t} = 1$, zato je $F(0)$ ploščina pod signalom, šteta s predznakom.

? Signal je $f(t) = e^{-2(t - 3)}$ za $t \ge 3$ in $0$ sicer. Študent računa: (1) nezakasnjeni signal $e^{-2t}$ za $t \ge 0$ ima spekter $\frac{1}{2 + i\omega}$; (2) zakasnitev za $3$ da $F(\omega) = \frac{e^{3i\omega}}{2 + i\omega}$; (3) zato je $|F(0)| = \frac12$. Kje je napaka?
- v koraku (1)
~ $\int_0^\infty e^{-(2 + i\omega)t}\,dt = \frac{1}{2 + i\omega}$; korak je pravilen.
+ v koraku (2)
- v koraku (3)
~ Pri $\omega = 0$ je eksponentni faktor $1$, zato vrednost $\frac12$ drži kljub prejšnji napaki.
- napake ni
~ Preveri s substitucijo $\tau = t - 3$: iz $e^{-i\omega(\tau + 3)}$ se izloči $e^{-3i\omega}$.
> Zakasnitev za $t_0$ da faktor $e^{-i\omega t_0}$, torej $F(\omega) = \frac{e^{-3i\omega}}{2 + i\omega}$. Preizkus pri $\omega = 0$ te napake ne odkrije.

? Na sliki sta spektra dveh pravokotnih sunkov z enako ploščino, A (polna črta) in B (črtkana). Kako se razlikujeta trajanji sunkov?
:::risba graf
opis: Dva spektra z enakim vrhom 1 pri ω = 0. Polna krivulja A ima prvi ničli pri −π in π, črtkana krivulja B pri −π/2 in π/2, zato je B ožja.
x: -7 .. 7 | 1 | ω
y: -0,5 .. 1,25 | 0,25 | F
f: sin(x)/x | modra
f: sin(2*x)/(2*x) | oranžna črtkano
točka: 3,1416; 0 | π | nad desno
točka: 1,5708; 0 | π/2 | pod levo
napis: 1,7; 0,65 | A | desno
napis: 0,35; 0,45 | B | levo
:::
- Sunek A traja dvakrat dlje.
~ Širši spekter ne pomeni daljšega signala. Trajanje in širina spektra sta v obratnem razmerju.
+ Sunek B traja dvakrat dlje.
- Trajata enako, ker imata spektra enak vrh.
~ Enak vrh $F(0)$ pomeni enako ploščino sunkov, ne enakega trajanja.
- Sunek B traja štirikrat dlje.
~ Ničli sta pri $\pi$ in $\frac\pi2$, razmerje je $2$, ne $4$.
> Prva ničla je pri $\omega = \frac{2\pi}{\text{trajanje}}$. Za A je trajanje $2$, za B $4$. Zaradi enake ploščine je sunek B polovico nižji.

? Merilnik vibracij motita dve nihanji: omrežni brum s periodo $20\,\mathrm{ms}$ in vrtenje gredi s periodo $12\,\mathrm{ms}$. Kolikšno je najkrajše okno drsečega povprečja, ki popolnoma odstrani obe? Vpiši v milisekundah.
= 60 ms | 0
~ 32 | Seštel si periodi. V $32\,\mathrm{ms}$ ni celo število nihajev ne enega ne drugega.
~ 16 | Povprečje obeh period ne izniči nobenega nihanja.
~ 240 | To okno deluje, ni pa najkrajše; produkt period ni nujno najmanjši skupni večkratnik.
~ 20 | To odstrani brum, vrtenje gredi pa zajame $\frac{20}{12}$ periode in ostane.
> Okno mora vsebovati celo število obeh period. Najmanjši skupni večkratnik $20$ in $12$ je $60$: trije nihaji bruma in pet vrtljajev gredi.

? Dolga izolirana palica se ohlaja po toplotni enačbi. V določenem času se je spekter temperature $\hat w$ pri $\omega = 1\,\mathrm{mm^{-1}}$ zmanjšal na $80\,\%$ začetne vrednosti. Na koliko odstotkov začetne vrednosti se je v istem času zmanjšal pri $\omega = 2\,\mathrm{mm^{-1}}$? Zaokroži na cel odstotek.
= 41 % | 0,5
~ 64 | Eksponent si le podvojil. V $e^{-D\omega^2t}$ nastopa $\omega^2$, zato se početveri.
~ 80 | Delež je odvisen od frekvence: pri večjem $\omega$ spekter pojema hitreje.
~ 20 | Početveril si izgubo $20\,\%$. Početveri se eksponent, zato delež potenciraš.
~ 40 | Razpolovil si delež. Zveza med deležem in $\omega$ ni obratno sorazmerje, ampak $e^{-D\omega^2t}$.
> Pri dvakrat večjem $\omega$ je eksponent $-D\omega^2t$ štirikrat večji, zato je delež $0{,}8^4 \approx 0{,}41$. Ostre podrobnosti izginejo prve.


:::simboli
f | signal, ki ga transformiramo | |
F | spekter (Fourierova transformiranka) signala $f$ | F(\omega) = \int_{-\infty}^\infty f(t)e^{-i\omega t}\,dt |
g | drugi signal | |
G | spekter signala $g$ | |
t | čas | | s
\tau | integracijska spremenljivka (čas) | | s
t_0 | zakasnitev signala | | s
\omega | krožna frekvenca | \omega = 2\pi\nu | s^{-1}
\nu | frekvenca | \nu = \frac{\omega}{2\pi} | Hz
T | dolžina okna; pri vrsti perioda | | s
W | meja integracije po frekvenci | | s^{-1}
a | polovično trajanje sunka; pri eksponentni funkciji hitrost pojemanja | | | pozitivno število
b | v Primeru 3 širina naprave, v Primeru 4 polovično trajanje udarca | |
h | impulzni odziv | |
H | frekvenčni odziv | H = \mathcal{F}\{h\} |
\alpha, \beta | koeficienta linearne kombinacije | |
c | faktor raztezanja časa | | – | različen od $0$
\tau_0 | časovna konstanta filtra | | s
q_1, q_2, q | lastni, instrumentalni in zaznani profil črte | | nm^{-1}
x | kraj vzdolž palice ali slike, odmik od sredine črte; v Nalogi 1 želena pot | |
p | sila udarca | | N
p_0 | največja sila udarca | | N
P | spekter sile udarca | | N\,s
r | pravokotni sunek višine $1$ | |
J | cena poti v Nalogi 1 | |
y | dejanska pot robotske roke | | cm
y' | hitrost robotske roke | | cm/s
w | temperaturna razlika v palici | | K
\hat w | spekter temperature po kraju $x$ | \hat w = F e^{-D\omega^2t} |
D | temperaturna prevodnost | | m^2/s
\xi | integracijska spremenljivka (kraj) | | m
\gamma_n | koeficient Fourierove vrste | |
\lambda | utež za hitrost v ceni | | s^2
X, Y | spektra poti $x$ in $y$ | |
\sigma | parameter širine Gaussovega profila | |
\pi | število pi | | | $\pi \approx 3{,}14$
e | Eulerjevo število | | | $e \approx 2{,}718$
i | imaginarna enota | | | $i^2 = -1$
d | oznaka diferenciala v integralu | |
:::

<<RACUN
enako: sin(pi/2)/(pi/2) | 2/pi
vrednost: 2/pi | 0.637
vrednost: sin(1.5*pi)/(1.5*pi) | -0.212
integral: cos(2*t) | t | -1 | 1 | sin(2)
vrednost: 0.2*pi | 0.628
vrednost: 1/sqrt(1+(0.2*pi)^2) | 0.847
vrednost: atan(0.2*pi) | 0.561
vrednost: atan(0.2*pi)/(100*pi)*1000 | 1.79
integral: 9 | t | 2 | 6 | 36
integral: 4/(1+x^2)^2 | x | -oo | oo | 2*pi
integral: 2*exp(-2*t) | t | 0 | oo | 1
vrednost: 1/2+1/pi | 0.818
vrednost: 1/(2*pi*0.07) | 2.27
vrednost: 4/pi^2 | 0.405
vrednost: 8/pi^2 | 0.81
enako: 1/((1+u)*(1+4*u)) | -1/(3*(1+u))+4/(3*(1+4*u))
integral: 2*exp(-t)*(2/3*exp(-t/2)-1/3*exp(-t)) | t | 0 | oo | 5/9
enako: 1-5/9 | 4/9
integral: 8*exp(-2*t) | t | 0 | oo | 4
odvod: exp(-s^2*w^2/2) | w | -s^2*w*exp(-s^2*w^2/2)
enako: sqrt(0.3^2+0.4^2) | 0.5
vrednost: 64/6 | 10.67
vrednost: 56/6 | 9.33
vrednost: 16/24 | 0.67
vrednost: 0.8^4 | 0.41
vrednost: 4.4934/pi*20 | 28.6
vrednost: sin(4.4934)/4.4934 | -0.217
odvod: exp(-x^2/(4*k*t))/sqrt(t) | x | -x*exp(-x^2/(4*k*t))/(2*k*t*sqrt(t))
>>
