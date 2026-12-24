---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V laboratoriju za trdnost natezajo palico iz visokotrdne aluminijeve zlitine. Pri petih raztezkih odčitajo napetost v materialu, torej silo na enoto preseka:

| raztezek $x$ (v tisočinkah) | napetost $y$ (MPa) |
|---|---|
| 1 | 72 |
| 2 | 138 |
| 3 | 213 |
| 4 | 279 |
| 5 | 352 |

Konstruktorja zanima napetost pri raztezku $6$, ki ga niso izmerili. Sodelavec predlaga: »Skozi pet točk gre natanko en polinom četrte stopnje. Ker zadene vse meritve, je najboljši možni model.« Njegov polinom napove $482\,\mathrm{MPa}$. Neobremenjeni palici pri raztezku $0$ pa pripiše napetost $67\,\mathrm{MPa}$, kar je nesmisel.

Navadna premica gre blizu vseh petih meritev, čeprav nobene ne zadene točno. Pri $6$ napove $421{,}1\,\mathrm{MPa}$, pri $0$ pa $0{,}5\,\mathrm{MPa}$. Zakaj je model, ki podatke zgreši, boljši od modela, ki jih zadene? Odgovor loči dve nalogi, ki ju srečaš pri vsaki tabeli števil: **interpolacijo** in **aproksimacijo**.

## Razlaga

**Kje se sodelavec zmoti.** Meritev ni prava vrednost, ampak prava vrednost z majhno napako. Kdor zahteva, da krivulja zadene vse točke, zahteva tudi, da posnema vse napake.

:::risba graf
opis: Pet meritev napetosti pri raztezkih od 1 do 5. Polna premica gre tik ob vseh točkah in pri 6 doseže 421. Črtkani polinom četrte stopnje gre skozi vse točke, pri 0 ima vrednost 67, pri 6 pa 482.
x: 0 .. 6,5 | 1 | x
y: 0 .. 500 | 100 | y (MPa)
f: 70,1*x + 0,5 | modra debelo | 0 .. 6
f: 17/12*x^4 - 103/6*x^3 + 865/12*x^2 - 154/3*x + 67 | rdeča črtkano | 0 .. 6
točka: 1; 72 | | nad
točka: 2; 138 | | nad
točka: 3; 213 | | nad
točka: 4; 279 | | nad
točka: 5; 352 | | nad
napis: 5,5; 465 | polinom | levo
napis: 5,2; 330 | premica | desno
podnapis: Med meritvami sta si modela blizu, zunaj njih, kjer ju nič ne drži, se razideta.
:::

**Dve nalogi, dve definiciji.** Dane so točke $(x_i, y_i)$ z različnimi $x_i$, ki jim pravimo **vozli**.

- **Definicija.** *Interpolacija* je iskanje funkcije $p$ iz izbrane družine, za katero velja $p(x_i) = y_i$ v vseh vozlih.
- **Definicija.** *Aproksimacija* je iskanje funkcije iz izbrane družine, ki se podatkom po izbranem merilu najbolj prilega; skozi točke ji ni treba iti.

Interpoliramo, kadar so vrednosti zanesljive: vrednosti iz standarda, tabelirana funkcija, natančno znani položaji. Aproksimiramo, kadar so podatki šumni in jih je več, kot ima model neznanih koeficientov. Računanje znotraj območja vozlov je interpolacija v ožjem pomenu, zunaj njega pa **ekstrapolacija**, ki je vedno tvegana.

**Najpreprostejša interpolacija: premica med sosedoma.** Za jeklo v požaru standard podaja faktor $k_y$. Ta pove, kolikšen del trdnosti, ki jo ima jeklo pri sobni temperaturi, še ostane:

| temperatura (°C) | $k_y$ |
|---|---|
| 500 | 0,78 |
| 600 | 0,47 |
| 700 | 0,23 |

Pri $550\,^\circ\mathrm{C}$, natanko na sredini med prvima vozloma, je po premici $k_y = \frac{0{,}78 + 0{,}47}{2} = 0{,}625$. Isti račun lahko preberemo drugače: vsaka od obeh vrednosti prispeva s svojo **utežjo**, tu z $\frac{1}{2}$ in $\frac{1}{2}$. Bliže ko smo vozlu, večja je njegova utež. Premica skozi $(x_0, y_0)$ in $(x_1, y_1)$ je zato

$$p(x) = y_0 \cdot \frac{x - x_1}{x_0 - x_1} + y_1 \cdot \frac{x - x_0}{x_1 - x_0}$$

Prvi ulomek je v $x_0$ enak $1$, v $x_1$ pa $0$. Drugi se obnaša ravno obratno.

**Lagrangeova ideja: enako za več vozlov.** Za vsak vozel poiščemo polinom, ki je v njem $1$, v vseh drugih pa $0$. Ničle dobimo z množenjem faktorjev $(x - x_j)$, vrednost $1$ pa z deljenjem. Za $n+1$ vozlov $x_0, \dots, x_n$ je **Lagrangeov bazni polinom**

$$L_i(x) = \prod_{j \ne i} \frac{x - x_j}{x_i - x_j}$$

Znak $\prod$ pomeni zmnožek po vseh $j$ od $0$ do $n$ razen $j = i$. Interpolacijski polinom je potem vsota vrednosti, pomnoženih z utežmi:

$$p(x) = \sum_{i=0}^{n} y_i L_i(x)$$

**Izrek (obstoj in enoličnost).** Naj bodo $x_0, \dots, x_n$ paroma različna števila in $y_0, \dots, y_n$ poljubna. Potem obstaja natanko en polinom $p$ stopnje največ $n$, za katerega je $p(x_i) = y_i$ za vse $i$.

**Dokaz.** *Obstoj.* Vsak $L_i$ je zmnožek $n$ linearnih faktorjev, zato ima $p$ stopnjo največ $n$. V vozlu $x_k$ so vsi $L_i$ z $i \ne k$ enaki $0$, $L_k$ pa je $1$, torej $p(x_k) = y_k$. *Enoličnost.* Če bi bila taka polinoma $p$ in $q$, bi imela razlika $p - q$ stopnjo največ $n$ in $n+1$ različnih ničel. Neničelni polinom stopnje največ $n$ ima največ $n$ ničel, zato je $p - q = 0$. $\square$

Pogoj »različni vozli« je nujen: pri enakih vozlih bi v imenovalcu dobili nič. »Največ $n$« je prav tako natančno povedano, saj gre skozi tri točke na isti premici polinom stopnje največ $1$ in ne $2$.

:::premisli
Sešteješ vse Lagrangeove bazne polinome za iste vozle. Kaj dobiš? Namig: kateri podatki $y_i$ dajo ravno to vsoto?
---
Konstanto $1$. Vsota vseh $L_i(x)$ je interpolacijski polinom za podatke $y_i = 1$. Te podatke interpolira tudi konstanta $1$ in po izreku je interpolacijski polinom en sam. Uteži se torej vedno seštejejo v $1$, čeprav je katera lahko negativna.
:::

**Kako velika je napaka interpolacije?** Zdaj naj bodo $y_i = f(x_i)$ točne vrednosti neke funkcije $f$.

**Izrek (napaka interpolacije).** Naj bo $f$ na $[a;\ b]$ $(n+1)$-krat zvezno odvedljiva in naj vsi vozli ležijo v $[a;\ b]$. Za vsak $x \in [a;\ b]$ obstaja $\xi \in [a;\ b]$, da velja

$$f(x) - p(x) = \frac{f^{(n+1)}(\xi)}{(n+1)!}\,\omega(x)$$

kjer je

$$\omega(x) = (x - x_0)(x - x_1) \cdots (x - x_n)$$

**Dokaz.** V vozlih sta obe strani $0$. Če $x$ ni vozel, izberemo konstanto $K$ tako, da je $f(x) - p(x) = K\,\omega(x)$. Funkcija $g(t) = f(t) - p(t) - K\,\omega(t)$ ima potem vsaj $n + 2$ ničel: vse vozle in $x$. Rolleov izrek pravi, da ima odvod med dvema ničlama funkcije vsaj eno ničlo. Zato ima $g'$ vsaj $n+1$ ničel, $g''$ vsaj $n$ in tako naprej do $g^{(n+1)}$, ki ima vsaj eno ničlo $\xi$. Polinom $p$ po $n+1$ odvajanjih izgine, od $\omega$ pa ostane $(n+1)!$. Iz $0 = f^{(n+1)}(\xi) - K (n+1)!$ izrazimo $K$. $\square$

Za premico med sosednjima vozloma v razmiku $h$ je $|\omega(x)|$ največji na sredini in meri $\frac{h^2}{4}$. Če je $|f''(x)| \le M_2$, sledi ocena, ki jo uporabljajo sestavljavci tabel:

$$|f(x) - p(x)| \le \frac{M_2 h^2}{8}$$

Dvakrat gostejša tabela ima štirikrat manjšo napako.

**Več vozlov ni vedno bolje.** Višji odvodi lahko z $n$ zelo hitro naraščajo. Znan zgled je Rungejeva funkcija $\frac{1}{1 + 25x^2}$ na $[-1;\ 1]$ z enako razmaknjenimi vozli. V tabeli sta največji napaki polinoma stopnje $n$ in lomljene črte skozi iste vozle:

| $n$ | polinom | lomljena črta |
|---|---|---|
| 4 | 0,44 | 0,18 |
| 8 | 1,05 | 0,064 |
| 16 | 14,4 | 0,054 |

Polinom visoke stopnje ob robovih divje zaniha, čeprav so podatki povsem točni. Zato v praksi raje uporabimo po kosih nizke stopnje: lomljeno črto ali zlepek (gladko sestavljene polinome tretje stopnje).

**Aproksimacija: katera premica je najboljša?** Vrnimo se k šumnim podatkom. Izberemo premico $y = c_0 + c_1 x$ in za vsako od $N$ meritev izračunamo **ostanek**, to je navpično odstopanje meritve od premice:

$$r_i = y_i - (c_0 + c_1 x_i)$$

Vsota ostankov ni dobro merilo, ker se pozitivni in negativni odštejejo. **Metoda najmanjših kvadratov** zato izbere tista $c_0$ in $c_1$, pri katerih je najmanjša vsota kvadratov

$$S(c_0, c_1) = \sum_{i=1}^{N} (y_i - c_0 - c_1 x_i)^2$$

Pri obremenilnem preizkusu nosilca so pri silah $1$, $2$, $3$ in $4\,\mathrm{kN}$ izmerili povese $2$, $3$, $5$ in $6\,\mathrm{mm}$. Na risbi so ostanki navpične črtice med točkami in premico.

:::risba graf
opis: Štiri meritve povesa (1, 2), (2, 3), (3, 5), (4, 6) in premica y = a + bx z začetnima vrednostma a = 1 in b = 1. Navpične črtice so ostanki. V aplikaciji a in b spreminjaš z drsnikoma; vsota kvadratov S je najmanjša, 0,2, pri a = 0,5 in b = 1,4.
x: 0 .. 5 | 1 | sila (kN)
y: 0 .. 8 | 1 | poves (mm)
drsnik: a | -1 .. 2 | 0,1 | 1 | začetna vrednost premice
drsnik: b | 0,5 .. 2 | 0,1 | 1 | naklon premice
f: a + b*x | modra
črta: 1; 2 -> 1; a + b | rdeča debelo
črta: 2; 3 -> 2; a + 2*b | rdeča debelo
črta: 3; 5 -> 3; a + 3*b | rdeča debelo
črta: 4; 6 -> 4; a + 4*b | rdeča debelo
točka: 1; 2 | | nad
točka: 2; 3 | | nad
točka: 3; 5 | | nad
točka: 4; 6 | | nad
podnapis: a = {a}, b = {b}, vsota kvadratov S = {30*b*b + 20*a*b + 4*a*a - 94*b - 32*a + 74}
:::

V aplikaciji premikaj drsnika in poskusi vsoto $S$ spraviti čim niže. Pri $a = 1$, $b = 1$ je $S = 2$. Nižje od $0{,}2$ ne boš prišel, in to le z eno samo premico.

**Izpeljava normalnih enačb.** V najmanjši vrednosti morata biti oba parcialna odvoda (odvod po enem koeficientu, drugi miruje) enaka $0$:

- po $c_0$: $-2\sum (y_i - c_0 - c_1 x_i) = 0$,
- po $c_1$: $-2\sum x_i (y_i - c_0 - c_1 x_i) = 0$.

Delimo z $-2$ in uredimo. Nastane sistem dveh linearnih enačb, **normalni sistem**:

$$N c_0 + c_1 \sum x_i = \sum y_i$$

$$c_0 \sum x_i + c_1 \sum x_i^2 = \sum x_i y_i$$

Njegova rešitev je

$$c_1 = \frac{N \sum x_i y_i - \sum x_i \sum y_i}{N \sum x_i^2 - \left(\sum x_i\right)^2}$$

$$c_0 = \frac{\sum y_i - c_1 \sum x_i}{N}$$

**Izrek (najboljša premica).** Če sta vsaj dva od $x_1, \dots, x_N$ različna, ima $S$ natanko en minimum, in sicer v edini rešitvi normalnega sistema.

**Dokaz.** Označimo s $\bar{x}$ povprečje števil $x_i$. Imenovalec je $N\sum x_i^2 - (\sum x_i)^2 = N \sum (x_i - \bar{x})^2$ in je pozitiven, ker vsi $x_i$ niso enaki. Sistem ima torej natanko eno rešitev. Njeni ostanki po normalnih enačbah ustrezajo pogojema $\sum r_i = 0$ in $\sum x_i r_i = 0$. Vzemimo katerokoli drugo premico s koeficientoma $c_0 + \alpha$ in $c_1 + \beta$. Njena vsota kvadratov je

$$S' = \sum (r_i - \alpha - \beta x_i)^2 = \sum r_i^2 + \sum (\alpha + \beta x_i)^2$$

ker mešana člena $-2\alpha\sum r_i$ in $-2\beta\sum x_i r_i$ odpadeta. Vsota je večja od $\sum r_i^2$, razen če je $\alpha + \beta x_i = 0$ za vse $i$. Pri dveh različnih $x_i$ je to mogoče le za $\alpha = \beta = 0$. $\square$

Prvo normalno enačbo delimo z $N$ in dobimo $c_0 + c_1\bar{x} = \bar{y}$. To je uporaben preizkus: najboljša premica vedno gre skozi točko povprečij $(\bar{x}, \bar{y})$.

:::premisli
Kolikšen je najmanjši $S$, če premico po najmanjših kvadratih prilagodiš samo dvema točkama z različnima $x$? Kaj ti to pove o razmerju med interpolacijo in aproksimacijo?
---
$S = 0$. Skozi dve točki gre premica točno, zato sta oba ostanka nič. Interpolacija je mejni primer aproksimacije, ko ima model toliko koeficientov, kot je točk. Ničelna vsota kvadratov torej ne dokazuje dobrega modela, lahko pomeni le, da ima model preveč svobode.
:::

**Koliko napaka ene meritve premakne napoved?** Vrnimo se k palici. Vrednost Lagrangeovega polinoma pri $6$ je vsota meritev, pomnoženih z utežmi $L_i(6)$, to je z $1$, $-5$, $10$, $-10$ in $5$. Tudi napoved premice je v meritvah linearna, njene uteži pri $6$ pa so le $-0{,}4$; $-0{,}1$; $0{,}2$; $0{,}5$ in $0{,}8$. Najprej napovej, za koliko se premakneta napovedi, če je meritev pri raztezku $3$ za $10\,\mathrm{MPa}$ prevelika. Nato jo premakni z drsnikom in poskusi še s preostalimi štirimi.

:::skica napaka-meritve/palica
opis: Interaktivna skica. Pet meritev napetosti iz uvoda, polinom četrte stopnje skozi vse točke in premica najmanjših kvadratov; pri raztezku 6 napovesta 482 in 421,1 MPa. Učenec izbere meritev in ji z drsnikom doda napako do 10 MPa. Če je meritev pri raztezku 3 prevelika za 10 MPa, se napoved polinoma poveča za 100 MPa, napoved premice pa le za 2 MPa.
:::

Premica napako ene meritve porazdeli med vse, polinom jo pri raztezku $6$ poveča do desetkrat.

**Drugi modeli.** Za parabolo $y = c_0 + c_1 x + c_2 x^2$ po istem postopku dobimo tri enačbe za tri koeficiente: ostanke pomnožimo z $1$, $x_i$ in $x_i^2$, vsaka vsota mora biti $0$. Sistem je še vedno linearen, zato ga rešiš z Gaussovo eliminacijo.

Splošno: model $c_0\varphi_0(x) + \dots + c_m\varphi_m(x)$ določa matrika $\Phi$, ki ima v $i$-ti vrstici vrednosti $\varphi_0(x_i), \dots, \varphi_m(x_i)$. Normalni sistem je potem

$$\Phi^T\Phi\,c = \Phi^T y$$

Če so stolpci matrike $\Phi$ linearno neodvisni, ima natanko eno rešitev. Matrika $\Phi^T\Phi$ je lahko slabo pogojena (majhna napaka v podatkih močno spremeni rešitev), zato programi pri višjih stopnjah raje uporabijo razcep $\Phi = QR$ (stolpci $Q$ so ortonormirani, $R$ je zgornje trikotna) in rešijo $Rc = Q^T y$.

Eksponentni model $y = A e^{bx}$ v koeficientih ni linearen. Pomaga logaritem, saj velja $\ln y = \ln A + b x$. Točkam $(x_i, \ln y_i)$ prilagodimo premico. Temu pravimo **linearizacija**. Pri tem ne zmanjšujemo več kvadratov ostankov za $y$, ampak za $\ln y$, zato je rezultat nekoliko drugačen kot pri neposrednem prilagajanju.

| | interpolacija | kvadrati |
|---|---|---|
| točke | zadene vse | gre blizu |
| podatki | točni | šumni |
| koeficienti | kot točk | manj |
| tveganje | nihanje | napačna družina |

## Rešeni primeri

### Primer 1: jeklen nosilec v požaru (lažji)

Požarni inženir potrebuje faktor zmanjšanja trdnosti jekla $k_y$ pri $540\,^\circ\mathrm{C}$. Standard daje $0{,}78$ pri $500\,^\circ\mathrm{C}$ in $0{,}47$ pri $600\,^\circ\mathrm{C}$, vmes pa predpisuje linearno interpolacijo. Pri kateri temperaturi pade faktor na $0{,}60$, kolikor nosilec še potrebuje, da ne odpove?

**Podatki:** $x_0 = 500\,^\circ\mathrm{C}$, $y_0 = 0{,}78$, $x_1 = 600\,^\circ\mathrm{C}$, $y_1 = 0{,}47$, iskani temperaturi ustreza $k_y = 0{,}60$
**Iščemo:** $k_y$ pri $540\,^\circ\mathrm{C}$ in temperaturo, pri kateri je $k_y = 0{,}60$

:::formula
$p(x) = y_0 \cdot \frac{x - x_1}{x_0 - x_1} + y_1 \cdot \frac{x - x_0}{x_1 - x_0}$
:::

**Rešitev:**

1. Utež prvega vozla: $\frac{540 - 600}{500 - 600} = 0{,}6$. Utež drugega: $\frac{540 - 500}{600 - 500} = 0{,}4$. Vsota je $1$, kot mora biti.
2. Vrednosti pomnožimo z utežema in seštejemo:
   $$p(540) = 0{,}78 \cdot 0{,}6 + 0{,}47 \cdot 0{,}4 = 0{,}656$$
3. Na $100\,^\circ\mathrm{C}$ se faktor zmanjša za $0{,}78 - 0{,}47 = 0{,}31$. Od $0{,}78$ do $0{,}60$ manjka $0{,}18$, zato je potreben prirastek temperature $100 \cdot \frac{0{,}18}{0{,}31} \approx 58{,}1$.
4. Odgovor: pri $540\,^\circ\mathrm{C}$ ostane $65{,}6\,\%$ trdnosti, vrednost $0{,}60$ pa je dosežena pri približno $558\,^\circ\mathrm{C}$.

### Primer 2: krivulja donosnosti obveznic

Analitik ima za državne obveznice donosnosti do dospetja (letni donos, če obveznico obdržiš do izplačila): $2{,}0\,\%$ za $1$ leto, $2{,}4\,\%$ za $2$ leti in $3{,}0\,\%$ za $5$ let. Oceni donosnost za $3$ leta z Lagrangeovim polinomom skozi vse tri točke. Preveri še, kaj isti polinom napove za $15$ let.

**Podatki:** $x_0 = 1$, $x_1 = 2$, $x_2 = 5$ (leta); $y_0 = 2{,}0$, $y_1 = 2{,}4$, $y_2 = 3{,}0$ (v odstotkih)
**Iščemo:** $p(3)$ in $p(15)$

:::formula
$p(x) = y_0 L_0(x) + y_1 L_1(x) + y_2 L_2(x)$, kjer je $L_i(x) = \prod_{j \ne i} \frac{x - x_j}{x_i - x_j}$
:::

**Rešitev:**

1. Bazni polinomi v $x = 3$:
   $L_0(3) = \frac{(3-2)(3-5)}{(1-2)(1-5)} = -\frac{1}{2}$, $L_1(3) = \frac{(3-1)(3-5)}{(2-1)(2-5)} = \frac{4}{3}$, $L_2(3) = \frac{(3-1)(3-2)}{(5-1)(5-2)} = \frac{1}{6}$.
2. Preizkus uteži: $-\frac{1}{2} + \frac{4}{3} + \frac{1}{6} = 1$.
3. Prispevki treh vozlov so $2{,}0 \cdot \left(-\frac{1}{2}\right) = -1$; $2{,}4 \cdot \frac{4}{3} = 3{,}2$ in $3{,}0 \cdot \frac{1}{6} = 0{,}5$. Skupaj:
   $$p(3) = -1 + 3{,}2 + 0{,}5 = 2{,}7$$
4. Pri $15$ letih so uteži ogromne: $L_0(15) = \frac{13 \cdot 10}{4} = 32{,}5$, $L_1(15) = -\frac{14 \cdot 10}{3} = -\frac{140}{3}$, $L_2(15) = \frac{14 \cdot 13}{12} = \frac{91}{6}$.
5. Prispevki so $2{,}0 \cdot 32{,}5 = 65$; $-2{,}4 \cdot \frac{140}{3} = -112$ in $3{,}0 \cdot \frac{91}{6} = 45{,}5$. Skupaj:
   $$p(15) = 65 - 112 + 45{,}5 = -1{,}5$$
6. Odgovor: za $3$ leta je ocena $2{,}7\,\%$, kar je smiselno med $2{,}4\,\%$ in $3{,}0\,\%$. Napoved $-1{,}5\,\%$ za $15$ let je posledica ekstrapolacije in je ne smemo uporabiti.

### Primer 3: časovna konstanta izpraznjevanja kondenzatorja (izpitna raven)

Kondenzator se prazni skozi upornik $R = 100\,\mathrm{k\Omega}$. Napetost pada po zakonu $U = U_0 e^{-t/\tau}$, kjer je $\tau = RC$ časovna konstanta (čas, v katerem napetost pade na približno $37\,\%$). Osciloskop pokaže:

| $t$ (s) | $U$ (V) |
|---|---|
| 0 | 10,1 |
| 2 | 6,4 |
| 4 | 4,3 |
| 6 | 2,8 |

Z linearizacijo in metodo najmanjših kvadratov določi $U_0$, $\tau$ in kapacitivnost $C$. Nato napovej napetost pri $t = 3\,\mathrm{s}$.

**Podatki:** štirje pari $(t_i, U_i)$ iz tabele, $N = 4$, $R = 100\,\mathrm{k\Omega} = 10^5\,\Omega$
**Iščemo:** $U_0$, $\tau$, $C$, $U(3\,\mathrm{s})$

:::formula
$\ln U = c_0 + c_1 t$, kjer je $c_0 = \ln U_0$ in $c_1 = -\frac{1}{\tau}$; koeficienta dobimo iz normalnega sistema, $C = \frac{\tau}{R}$
:::

**Rešitev:**

1. Logaritmiramo, ker je model šele nato linearen v koeficientih. Vrednosti $z_i = \ln U_i$ so $2{,}313$; $1{,}856$; $1{,}459$; $1{,}030$.
2. Vsote: $\sum t_i = 12$, $\sum t_i^2 = 56$ in $\sum z_i = 6{,}658$.
3. Zmnožki $t_i z_i$ so $0$; $3{,}712$; $5{,}836$; $6{,}180$, zato je $\sum t_i z_i = 15{,}728$.
4. Naklon:
   $$c_1 = \frac{4 \cdot 15{,}728 - 12 \cdot 6{,}658}{4 \cdot 56 - 12^2} = \frac{-16{,}984}{80} = -0{,}2123$$
5. Začetna vrednost: $c_0 = \frac{6{,}658 + 0{,}2123 \cdot 12}{4} = 2{,}3014$.
6. Vrnemo se k prvotnim količinam: $U_0 = e^{2{,}3014} \approx 9{,}99\,\mathrm{V}$ in $\tau = \frac{1}{0{,}2123} \approx 4{,}71\,\mathrm{s}$.
7. $C = \frac{4{,}71\,\mathrm{s}}{10^5\,\Omega} = 4{,}71 \cdot 10^{-5}\,\mathrm{F}$, torej približno $47\,\mathrm{\mu F}$, kar je običajna standardna vrednost.
8. Pri $3\,\mathrm{s}$ je eksponent $2{,}3014 - 0{,}2123 \cdot 3 = 1{,}6645$, zato $U = e^{1{,}6645} \approx 5{,}28\,\mathrm{V}$. Točka leži med meritvami.
9. Odgovor: $U_0 \approx 9{,}99\,\mathrm{V}$, $\tau \approx 4{,}71\,\mathrm{s}$, $C \approx 47\,\mathrm{\mu F}$ in $U(3\,\mathrm{s}) \approx 5{,}28\,\mathrm{V}$.

### Primer 4 – zdaj ti

Meter dolgo jekleno palico segrevajo in merijo njen podaljšek. Pri segretju za $10$; $20$; $30$ in $40\,\mathrm{K}$ namerijo $0{,}13$; $0{,}23$; $0{,}37$ in $0{,}47\,\mathrm{mm}$. Iz naklona najboljše premice določi temperaturni koeficient dolžinskega raztezka (relativni podaljšek na kelvin).

**Podatki:** $x_i = 10$; $20$; $30$; $40$ (K), $y_i = 0{,}13$; $0{,}23$; $0{,}37$; $0{,}47$ (mm), $N = 4$, dolžina $1\,\mathrm{m} = 1000\,\mathrm{mm}$
**Iščemo:** naklon $c_1$ in koeficient raztezka $\frac{c_1}{1000\,\mathrm{mm}}$

:::formula
$c_1 = \frac{N \sum x_i y_i - \sum x_i \sum y_i}{N \sum x_i^2 - (\sum x_i)^2}$
:::

**Rešitev:**

1. Vsote: $\sum x_i = 100$, $\sum y_i = 1{,}20$, $\sum x_i^2 = 3000$.
2. Zmnožki $x_i y_i$ so $1{,}3$; $4{,}6$; $11{,}1$; $18{,}8$, zato je $\sum x_i y_i = 35{,}8$.
3. Zadnja koraka sta tvoja: izračunaj naklon in ga deli z dolžino palice.

:::premisli
Kolikšna sta $c_1$ in koeficient raztezka?
---
Naklon je

$$c_1 = \frac{4 \cdot 35{,}8 - 100 \cdot 1{,}20}{4 \cdot 3000 - 100^2} = \frac{23{,}2}{2000} = 0{,}0116$$

torej $0{,}0116\,\mathrm{mm/K}$. Deljeno s $1000\,\mathrm{mm}$ je to $1{,}16 \cdot 10^{-5}\,\mathrm{K^{-1}}$, za konstrukcijsko jeklo pričakovano (okoli $1{,}2 \cdot 10^{-5}\,\mathrm{K^{-1}}$).
:::

## Pogoste napake

- **»Krivulja, ki zadene vse točke, je najboljša.«** Pri šumnih meritvah s tem prilagodiš model napakam. Vprašaj se, ali so vrednosti točne. Če niso, izberi model z manj koeficienti, kot je točk.
- **Zamenjana vozla v imenovalcu.** V $L_i$ je v imenovalcu vedno $x_i - x_j$, torej najprej »svoj« vozel. Kdor zapiše $x_j - x_i$, dobi pri lihem številu faktorjev napačen predznak. Preizkus: vsota vseh uteži mora biti $1$.
- **Zamenjava $\sum x_i^2$ in $(\sum x_i)^2$.** Pri $x = 1$; $2$; $3$; $4$ je prvo $30$, drugo $100$. Prvo pomeni »kvadriraj, nato seštej«, drugo »seštej, nato kvadriraj«.
- **Zaupanje v ekstrapolacijo.** Ocena napake vsebuje $\omega(x)$, ki zunaj vozlov hitro naraste. Dobro ujemanje na merjenem območju ne pove ničesar o obnašanju zunaj njega.
- **Pozabljena vrnitev iz logaritma.** Pri linearizaciji je $c_0 = \ln U_0$ in ne $U_0$. Rezultat $2{,}30\,\mathrm{V}$ namesto $9{,}99\,\mathrm{V}$ bi moral zbuditi sum že ob pogledu na prvo meritev.

## Povzetek

- **Interpolacija** zadene vse točke; primerna je za točne podatke.
- **Aproksimacija** gre blizu točk; primerna je za šumne meritve.
- **Lagrangeov polinom** je vsota vrednosti z utežmi:

$$p(x) = \sum_{i=0}^{n} y_i L_i(x)$$

- Skozi $n+1$ točk z različnimi $x_i$ gre natanko en polinom stopnje največ $n$.
- **Napaka linearne interpolacije** je največ $\frac{M_2 h^2}{8}$.
- Visoka stopnja in ekstrapolacija sta tvegani.
- **Najmanjši kvadrati** zmanjšajo $S = \sum r_i^2$; naklon premice je

$$c_1 = \frac{N \sum x_i y_i - \sum x_i \sum y_i}{N \sum x_i^2 - \left(\sum x_i\right)^2}$$

- **Linearizacija:** $y = A e^{bx}$ postane $\ln y = \ln A + bx$.

## Za izpit

Znati moraš povedati:

- definiciji interpolacije in aproksimacije ter kdaj izberemo katero;
- izrek o obstoju in enoličnosti interpolacijskega polinoma z dokazom;
- formulo za napako interpolacije s pogoji in dokazom ter oceno $\frac{M_2 h^2}{8}$ za linearni primer;
- zakaj višja stopnja pri enako razmaknjenih vozlih napake ne zmanjša nujno (Rungejev pojav);
- izpeljavo normalnega sistema in dokaz, da njegova rešitev res da najmanjšo vsoto kvadratov.

### Naloga 1

Krmilnik v merilni napravi nima vgrajene funkcije $\ln x$, zato njene vrednosti na $[1;\ 3]$ računa iz tabele. (a) Zapiši Lagrangeov polinom druge stopnje z vozli $1$, $2$, $3$ in izračunaj približek za $\ln 1{,}5$. (b) S formulo za napako oceni največjo možno napako v $x = 1{,}5$ in jo primerjaj z dejansko; $\ln 2 = 0{,}693147$, $\ln 3 = 1{,}098612$, $\ln 1{,}5 = 0{,}405465$. (c) Najmanj koliko enako širokih podintervalov mora imeti tabela, da ocena za linearno interpolacijo zagotovi napako največ $10^{-4}$?

**Rešitev:**

1. (a) Ker je $\ln 1 = 0$, prvi člen odpade. Ostane

   $$p(x) = \ln 2 \cdot L_1(x) + \ln 3 \cdot L_2(x)$$

   z $L_1(x) = -(x-1)(x-3)$ in $L_2(x) = \frac{1}{2}(x-1)(x-2)$.

2. Uteži:

   $$L_1(1{,}5) = -0{,}5 \cdot (-1{,}5) = 0{,}75$$

   in

   $$L_2(1{,}5) = \frac{0{,}5 \cdot (-0{,}5)}{2} = -0{,}125$$

3. Člena sta $0{,}75 \cdot 0{,}693147 \approx 0{,}519860$ in $0{,}125 \cdot 1{,}098612 \approx 0{,}137327$. Njuna razlika da $p(1{,}5) \approx 0{,}382534$.
4. (b) Za $n = 2$ potrebujemo tretji odvod: $f'''(x) = \frac{2}{x^3}$. Na $[1;\ 3]$ pada, zato je $|f'''(x)| \le 2$.
5. V formuli za napako je

   $$|\omega(1{,}5)| = 0{,}5 \cdot 0{,}5 \cdot 1{,}5 = 0{,}375$$

   torej je napaka največ $\frac{2}{6} \cdot 0{,}375 = 0{,}125$.

6. Dejanska napaka je

   $$0{,}405465 - 0{,}382534 = 0{,}022931$$

   Ocena velja, je pa previdna, saj je vzela najslabši možni $\xi$.

7. (c) $f''(x) = -\frac{1}{x^2}$, zato je $M_2 = 1$. Pogoj $\frac{h^2}{8} \le 10^{-4}$ da $h \le \sqrt{8 \cdot 10^{-4}} \approx 0{,}02828$.
8. Število podintervalov je vsaj $\frac{2}{0{,}02828} \approx 70{,}7$, torej $71$.
9. Odgovor: $\ln 1{,}5 \approx 0{,}3825$ z napako $0{,}023$ (ocena $0{,}125$); tabela potrebuje $71$ podintervalov oziroma $72$ vrednosti.

### Naloga 2

Kamera snema navpični met žoge. Višino odčitajo na petih posnetkih v razmiku $0{,}1\,\mathrm{s}$; čas štejejo od srednjega posnetka v korakih $x = \frac{t}{0{,}1\,\mathrm{s}}$:

| $x$ | višina $y$ (m) |
|---|---|
| $-2$ | 0,99 |
| $-1$ | 1,15 |
| $0$ | 1,20 |
| $1$ | 1,16 |
| $2$ | 1,02 |

(a) Za model $y = c_0 + c_1 x + c_2 x^2$ zapiši normalni sistem in ga reši. (b) Iz $c_2$ določi težni pospešek. (c) Določi vsoto kvadratov ostankov in utemelji, zakaj premica za te podatke ni primerna.

**Rešitev:**

1. (a) Zahtevamo $\sum r_i = 0$, $\sum x_i r_i = 0$ in $\sum x_i^2 r_i = 0$. Zaradi simetričnih $x_i$ sta $\sum x_i = 0$ in $\sum x_i^3 = 0$; poleg tega je $\sum x_i^2 = 10$ in $\sum x_i^4 = 34$.
2. Desne strani: $\sum y_i = 5{,}52$; $\sum x_i y_i = 0{,}07$; $\sum x_i^2 y_i = 10{,}35$.
3. Normalni sistem: enačba $5c_0 + 10c_2 = 5{,}52$, enačba $10c_1 = 0{,}07$ in enačba $10c_0 + 34c_2 = 10{,}35$.
4. Iz druge je $c_1 = 0{,}007$. Od tretje odštejemo dvakratnik prve in dobimo enačbo $14c_2 = -0{,}69$, zato $c_2 \approx -0{,}04929$. Nato je $c_0 = \frac{5{,}52 + 0{,}4929}{5} \approx 1{,}2026$.
5. (b) Pri metu je $y = y_0 + v_0 t - \frac{1}{2} g t^2$. Ker je $t = 0{,}1\,x$ (v sekundah), je $c_2 = -\frac{1}{2} g \cdot 0{,}01$, torej $g = -200\,c_2 \approx 9{,}86\,\mathrm{m/s^2}$.
6. (c) Ostanki so približno $-0{,}0014$; $0{,}0037$; $-0{,}0026$; $-0{,}0003$; $0{,}0006$ (m). Vsota njihovih kvadratov je $S \approx 2{,}3 \cdot 10^{-5}\,\mathrm{m^2}$.
7. Najboljša premica ima pri teh simetričnih $x_i$ koeficienta $c_0 = \frac{5{,}52}{5} = 1{,}104$ in $c_1 = 0{,}007$. Njeni ostanki so $-0{,}100$; $0{,}053$; $0{,}096$; $0{,}049$; $-0{,}098$, vsota kvadratov pa $0{,}034\,\mathrm{m^2}$, približno $1500$-krat večja.
8. Ostanki premice niso razpršeni naključno, ampak imajo lok: minus na robovih, plus v sredini. To je znak napačne družine funkcij.
9. Odgovor:

   $$y \approx 1{,}2026 + 0{,}007x - 0{,}0493x^2$$

   $g \approx 9{,}86\,\mathrm{m/s^2}$, kar je $0{,}5\,\%$ nad tabelirano vrednostjo $9{,}81\,\mathrm{m/s^2}$.

### Naloga 3

Podatkovna analitičarka napoveduje porabo pomnilnika strežnika iz osmih dnevnih meritev. Uporabi polinom sedme stopnje in poroča: »Vsota kvadratov ostankov je $0$, zato je model popoln.« (a) Natančno navedi izrek, iz katerega sledi, da je $S = 0$ zagotovljen vnaprej, in ga dokaži. (b) Utemelji, ali je njen sklep pravilen, in predlagaj boljši preizkus.

**Rešitev:**

1. (a) Izrek: za paroma različne $x_0, \dots, x_n$ in poljubne $y_0, \dots, y_n$ obstaja natanko en polinom stopnje največ $n$, za katerega velja $p(x_i) = y_i$ za vse $i$.
2. Obstoj: $p(x) = \sum y_i L_i(x)$ ima stopnjo največ $n$. Ker je $L_i(x_k) = 0$ za $k \ne i$ in $L_k(x_k) = 1$, je $p(x_k) = y_k$.
3. Enoličnost: razlika dveh takih polinomov ima stopnjo največ $n$ in vsaj $n + 1$ ničel, torej je ničelni polinom.
4. Osem dni so različni vozli, zato je $n = 7$ in polinom sedme stopnje zadene vseh osem meritev. Vsi ostanki so $0$, *ne glede na to, kakšne so vrednosti* $y_i$.
5. (b) Sklep je napačen. Tudi za osem naključnih števil bi dobila $S = 0$, zato ta vrednost o kakovosti modela ne pove ničesar.
6. Boljši preizkus: del meritev odloži, model prilagodi preostalim in primerja napovedi z odloženimi. Izbere družino z malo koeficienti, na primer premico, in pogleda, ali so ostanki naključno razpršeni.
7. Odgovor: $S = 0$ je posledica izreka o interpolaciji in ne dokaz dobrega modela; veljavnost napovedi pokažejo le podatki, ki jih model ni videl.

## Drugače: Uporaba v stroki

- **Požarna varnost.** Trdnost jekla, prevodnost izolacije in dovoljene obremenitve so v standardih podane v tabelah. Program za požarno analizo vmesne vrednosti linearno interpolira.
- **Senzorika in elektronika.** Umerjanje merilnika tlaka pomeni, da pri znanih tlakih odčitaš napetost in po najmanjših kvadratih določiš premico. Naklon je občutljivost senzorja.
- **Finance.** Donosnosti med trgovanimi ročnostmi se interpolirajo po kosih. Občutljivost delnice na gibanje trga (koeficient beta) pa je naklon premice najmanjših kvadratov skozi pare »donos trga, donos delnice«.
- **Računalništvo.** Povečava slike interpolira barve med sosednjimi slikovnimi pikami. V strojnem učenju napaki iz uvoda rečejo prekomerno prilagajanje (angl. *overfitting*).

## Drugače: Korak za korakom s številkami

Najboljša premica za poves nosilca iz razlage, zapisana kot preglednica:

| $x$ | $y$ | $x^2$ | $xy$ |
|---|---|---|---|
| 1 | 2 | 1 | 2 |
| 2 | 3 | 4 | 6 |
| 3 | 5 | 9 | 15 |
| 4 | 6 | 16 | 24 |
| **10** | **16** | **30** | **47** |

Zadnja vrstica so vsote. Od tu naprej so samo še štirje računi:

1. Števec: $4 \cdot 47 - 10 \cdot 16 = 28$.
2. Imenovalec: $4 \cdot 30 - 10^2 = 20$.
3. Naklon: $c_1 = \frac{28}{20} = 1{,}4$ (milimetra na kilonewton).
4. Začetna vrednost: $c_0 = \frac{16 - 1{,}4 \cdot 10}{4} = 0{,}5$ (mm).

Preveri z ostanki. Premica napove $1{,}9$; $3{,}3$; $4{,}7$; $6{,}1$. Ostanki so $0{,}1$; $-0{,}3$; $0{,}3$; $-0{,}1$. Njihova vsota je $0$, vsota kvadratov pa $0{,}01 + 0{,}09 + 0{,}09 + 0{,}01 = 0{,}2$. Točka povprečij $(2{,}5; 4)$ leži na premici, saj je $0{,}5 + 1{,}4 \cdot 2{,}5 = 4$.

## Preveri se

? Tri od teh trditev o Lagrangeovih baznih polinomih $L_i(x)$ so vedno resnične. Katera je vsiljivka?
- V svojem vozlu ima $L_i$ vrednost $1$.
~ To velja vedno: v $x_i$ sta števec in imenovalec vsakega faktorja enaka.
- V vseh drugih vozlih ima $L_i$ vrednost $0$.
~ To velja vedno: v vozlu $x_j$ je faktor $x - x_j$ enak nič.
+ Povsod med vozli je vrednost $L_i$ med $0$ in $1$.
- Vsota vseh $L_i(x)$ je za vsak $x$ enaka $1$.
~ To velja vedno: vsota interpolira podatke, ki so vsi enaki $1$, torej je konstanta $1$.
> Omejitev na vrednosti med $0$ in $1$ velja samo pri dveh vozlih. Že pri treh je lahko utež negativna, na primer $L_0(3) = -\frac{1}{2}$ v Primeru 2.

? Krmilnik robotske roke pozna lego $y$ (v cm) ob treh časih $x$ (v s). Vozle odčitaj z grafa in z Lagrangeovim polinomom druge stopnje izračunaj lego pri $x = 2$.
:::risba graf
opis: Trije vozli na grafu lege v odvisnosti od časa: pri času 0 je lega 2, pri času 1 je lega 5, pri času 3 je lega 5.
x: 0 .. 4 | 1 | čas (s)
y: 0 .. 7 | 1 | lega (cm)
točka: 0; 2 | | desno | modra
točka: 1; 5 | | nad | modra
točka: 3; 5 | | nad | modra
:::
= 6 cm | 0,05
~ 5 | To je linearna interpolacija med zadnjima vozloma. Prvi vozel pove, da se pot ukrivlja, zato ga mora račun upoštevati.
~ 7,33 | Pri $L_0(2)$ si izgubil minus: $(2-1)(2-3)$ je $-1$, zato je $L_0(2) = -\frac{1}{3}$.
> $L_0(2) = -\frac{1}{3}$, $L_1(2) = 1$, $L_2(2) = \frac{1}{3}$, zato je $p(2) = -\frac{2}{3} + 5 + \frac{5}{3} = 6$.

? Pri umerjanju senzorja si eno od desetih meritev pomotoma zapisal desetkrat preveliko. Zakaj se premica najmanjših kvadratov zaradi nje močno premakne?
- Ker mora premica iti skozi vse točke, tudi skozi napačno.
~ To velja za interpolacijo. Premica najmanjših kvadratov v splošnem ne gre skozi nobeno točko.
+ Ker se ostanki kvadrirajo, zato en velik ostanek prevlada v vsoti $S$.
- Ker metoda največjim vrednostim $y$ že vnaprej pripiše večjo utež.
~ Vsem meritvam pripiše enako utež. Prevlada nastane šele zaradi kvadriranja velikega odstopanja.
> Desetkrat večji ostanek prispeva k $S$ stokrat več. Metoda ga zmanjša tako, da premico potegne proti napačni točki. Zato pred prilagajanjem vedno nariši podatke.

? Za meritve $(0, 1)$, $(2, 4)$, $(4, 9)$ študent išče najboljšo premico. V katerem koraku je naredil napako?
- 1. korak: $\sum x_i = 6$, $\sum y_i = 14$, $\sum x_i^2 = 20$, $\sum x_i y_i = 44$
~ Vsote so pravilne: $0 + 4 + 16 = 20$ in $0 + 8 + 36 = 44$.
+ 2. korak: v imenovalec naklona vstavi $3 \cdot 20 - 20 = 40$
- 3. korak: v števec naklona vstavi $3 \cdot 44 - 6 \cdot 14 = 48$
~ Števec $N\sum x_i y_i - \sum x_i \sum y_i$ je izračunan pravilno.
- 4. korak: $c_0$ izračuna kot $\frac{14 - 6 c_1}{3}$
~ Formula je prava: iz prve normalne enačbe sledi $c_0 = \frac{\sum y_i - c_1 \sum x_i}{N}$.
> Od $N \sum x_i^2$ je treba odšteti kvadrat vsote, $6^2 = 36$, in ne vsote kvadratov. Imenovalec je $60 - 36 = 24$, naklon pa $c_1 = \frac{48}{24} = 2$.

? Napetost kondenzatorja pada eksponentno. Razvrsti korake določanja časovne konstante iz meritev.
1. Izmerjene napetosti logaritmiraj.
2. Izračunaj vsote časov, njihovih kvadratov, logaritmov in zmnožkov.
3. Iz normalnega sistema izračunaj naklon $c_1$ in začetno vrednost $c_0$.
4. Vrni se k prvotnemu modelu: $\tau = -\frac{1}{c_1}$ in $U_0 = e^{c_0}$.
5. Napovedi modela primerjaj z izmerjenimi napetostmi.
> Brez logaritma model ni linearen v koeficientih, zato je linearizacija prva. Časovna konstanta sledi šele iz naklona, preverjanje pa potrebuje končni model.

:::simboli
x | neodvisna količina (kjer računamo vrednost) | | | v primerih temperatura, čas, sila …
y | odvisna (izmerjena ali tabelirana) količina | | |
x_i, x_j, x_0, x_1, x_2, x_n | vozli oziroma vrednosti neodvisne količine pri meritvah | | |
y_i, y_0, y_1, y_2, y_n | dane vrednosti v vozlih | | |
p | interpolacijski polinom | p(x) = \sum_{i=0}^{n} y_i L_i(x) | |
L_i, L_0, L_1, L_2 | Lagrangeov bazni polinom (utež vozla) | L_i(x) = \prod_{j \ne i} \frac{x - x_j}{x_i - x_j} | – | v svojem vozlu $1$, v drugih $0$
n | največja stopnja polinoma | | – | vozlov je $n+1$
f | funkcija, ki jo interpoliramo | | |
M_2 | zgornja meja za $|f''|$ | | |
h | razmik med sosednjima vozloma | | |
\xi | neka točka v intervalu $[a;\ b]$ | | | obstaja po Rolleovem izreku
\omega | zmnožek razlik do vozlov | \omega(x) = (x - x_0)(x - x_1) \cdots (x - x_n) | |
N | število meritev | | – |
c_0 | začetna vrednost najboljše premice | c_0 = \frac{\sum y_i - c_1 \sum x_i}{N} | |
c_1 | naklon najboljše premice | | |
c_2 | koeficient pri $x^2$ v kvadratnem modelu | | |
\Phi | matrika vrednosti baznih funkcij v točkah $x_i$ | \Phi^T\Phi\,c = \Phi^T y | |
c | vektor koeficientov modela | \Phi^T\Phi\,c = \Phi^T y | |
T | v potenci: transponirana matrika (vrstice in stolpci zamenjani) | | |
r_i | ostanek (navpično odstopanje meritve) | r_i = y_i - (c_0 + c_1 x_i) | |
S' | vsota kvadratov za drugo premico (v dokazu) | | |
S | vsota kvadratov ostankov | S = \sum r_i^2 | |
\alpha, \beta | spremembi koeficientov premice v dokazu | | |
U | napetost kondenzatorja | U = U_0 e^{-t/\tau} | V
U_0 | začetna napetost | | V
t | čas | | s
\tau | časovna konstanta | \tau = RC | s
R | upor | | \Omega
C | kapacitivnost | C = \frac{\tau}{R} | F
i, j | zaporedni številki vozla ali meritve | | – |
:::

<<RACUN
vrednost: 5*352-10*279+10*213-5*138+72 | 482
vrednost: 5*72-10*138+10*213-5*279+352 | 67
resi: 5*q+15*k=1054, 15*q+55*k=3863 | q, k | q=0.5, k=70.1
vrednost: 70.1*6+0.5 | 421.1
vrednost: 72-5*138+10*223-10*279+5*352 | 582
vrednost: -0.4*72-0.1*138+0.2*223+0.5*279+0.8*352 | 423.1
vrednost: 0.78*0.6+0.47*0.4 | 0.656
vrednost: 500+100*0.18/0.31 | 558.06
vrednost: 2*(-1/2)+2.4*4/3+3/6 | 2.7
vrednost: 2*32.5-2.4*140/3+3*91/6 | -1.5
resi: 4*q+12*k=6.658, 12*q+56*k=15.728 | q, k | q=2.3014, k=-0.2123
vrednost: exp(2.3014) | 9.99
vrednost: 1/0.2123 | 4.71
vrednost: exp(1.6645) | 5.28
resi: 4*q+100*k=1.2, 100*q+3000*k=35.8 | q, k | q=0.01, k=0.0116
vrednost: 0.75*ln(2)-0.125*ln(3) | 0.382534
vrednost: 2/sqrt(8*10^(-4)) | 70.71
odvod: ln(x) | x | 1/x
resi: 5*a+10*c=5.52, 10*b=0.07, 10*a+34*c=10.35 | a, b, c | a=(5.52+6.9/14)/5, b=0.007, c=-0.69/14
vrednost: 200*0.69/14 | 9.86
resi: 4*q+10*k=16, 10*q+30*k=47 | q, k | q=0.5, k=1.4
enako: 2*(x-1)*(x-3)/3+5*x*(x-3)/(-2)+5*x*(x-1)/6 | 2+4*x-x^2
resi: 3*q+6*k=14, 6*q+20*k=44 | q, k | q=2/3, k=2
>>
