---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Vzemi kalkulator in seštevaj $1 - x^2 + x^4 - x^6 + \dots$ Za $|x| < 1$ je to geometrijska vrsta z vsoto $\frac{1}{1 + x^2}$. Pri $x = 0{,}5$ se delne vsote hitro ustalijo pri $0{,}8$. Pri $x = 2$ pa dobiš $1, -3, 13, -51, \dots$, čeprav je vrednost funkcije tam čisto navadnih $0{,}2$.

Nariši graf $\frac{1}{1 + x^2}$: gladek hrib brez luknje, brez skoka, brez pola. Kaj se torej zgodi pri $x = 1$, da vrsta odpove? Poskusi najti krivca, preden bereš naprej.

Na realni osi ga ne boš našel. Imenovalec $1 + z^2$ je nič pri $z = i$ in $z = -i$, ki sta od izhodišča oddaljena natanko $1$. Funkcija na realni osi čuti točki, ki na njej ne ležita.

Ta pogled se bogato obrestuje. Integral funkcije $\frac{\cos x}{1 + x^2}$ po vsej realni osi je $\frac{\pi}{e}$, čeprav primitivne funkcije ne znamo zapisati z elementarnimi. Vso informacijo o integralu nosi eno samo število pri točki $i$. Z istim orodjem izračunamo vzgon na krilo, tresenje stroja in ploščino spektralne črte.

## Razlaga

**1. Integral po krivulji.** Naj bo $C$ odsekoma gladka krivulja z zapisom $z(t)$, $\alpha \le t \le \beta$. Tedaj je
$$\int_C f(z)\,dz = \int_\alpha^\beta f(z(t))\,z'(t)\,dt.$$
Pri sklenjeni krivulji pišemo $\oint$. Sklenjena krivulja je **enostavna**, če same sebe ne seka. **Pozitivna** smer je tista, pri kateri je notranjost na levi, torej nasprotna urnemu kazalcu.

Najpomembnejši integral je po krožnici $z = a + re^{it}$, $0 \le t \le 2\pi$, za celo število $n$. Ker je $z' = ire^{it}$, dobimo
$$\oint (z - a)^n\,dz = i r^{n+1}\int_0^{2\pi} e^{i(n+1)t}\,dt.$$
Za $n \ne -1$ je integral periodičnega $e^{i(n+1)t}$ po celih periodah $0$. Za $n = -1$ integriramo $1$ in dobimo $2\pi i$:
$$\oint \frac{dz}{z - a} = 2\pi i.$$
Izmed vseh celih potenc preživi le ena, polmer pa izgine.

*Hiter preizkus:* koliko je $\oint \frac{dz}{z^2}$ po enotski krožnici? ($0$, saj je $n = -2$.)

**2. Cauchyjev izrek.** **Izrek.** Če je $f$ holomorfna na enostavni sklenjeni krivulji $C$ in povsod v njeni notranjosti, je
$$\oint_C f(z)\,dz = 0.$$

**Izpeljava** (za zvezen $f'$). Z $f = u + iv$ je $f\,dz = (u\,dx - v\,dy) + i(v\,dx + u\,dy)$. Greenova formula da ploskovna integrala funkcij $-v_x - u_y$ in $u_x - v_y$. Obe sta po Cauchy-Riemannovih enačbah nič. $\square$

Posledica: sklenjeno krivuljo smemo zvezno premikati in vrednost integrala se ne spremeni, dokler med premikanjem ne prečkamo točke, kjer $f$ ni holomorfna.

*Hiter preizkus:* koliko je $\oint \frac{dz}{z - 3}$ po krožnici $|z| = 2$? ($0$: točka $3$ leži zunaj.)

**3. Laurentova vrsta.** Okoli točke, kjer $f$ ni definirana, Taylorjeve vrste ni. Pomagajo negativne potence.

**Izrek (Laurent).** Naj bo $f$ holomorfna na kolobarju $r < |z - a| < R$, kjer je $0 \le r < R \le \infty$. Potem je tam
$$f(z) = \sum_{n=-\infty}^{\infty} c_n (z - a)^n.$$
Koeficienti so v tem kolobarju enolično določeni,
$$c_n = \frac{1}{2\pi i}\oint \frac{f(z)}{(z - a)^{n+1}}\,dz,$$
kjer integriramo po krožnici okoli $a$, ki leži v kolobarju, v pozitivni smeri. Členi z $n < 0$ so **glavni del**, ostali **regularni del**.

V praksi integralov za $c_n$ skoraj nikoli ne računamo. Uporabimo znane vrste, najpogosteje geometrijsko $\frac{1}{1 - q} = 1 + q + q^2 + \dots$ za $|q| < 1$.

Vzemimo $f(z) = \frac{1}{z(1 - z)}$ in $a = 0$. Slabi točki sta $0$ in $1$, zato imamo dva kolobarja. V notranjem, $0 < |z| < 1$, je $q = z$:
$$f(z) = \frac1z + 1 + z + z^2 + \dots$$
V zunanjem, $|z| > 1$, je $|z|$ prevelik, zato izpostavimo $-z$ in vzamemo $q = \frac1z$:
$$f(z) = -\frac{1}{z^2}\cdot\frac{1}{1 - \frac1z} = -\frac{1}{z^2} - \frac{1}{z^3} - \dots$$
Ista funkcija ima tu v različnih kolobarjih različni vrsti. Vedno povej, v katerem računaš.

:::risba skica
opis: Kompleksna ravnina s točkama 0 in 1, kjer funkcija ni definirana. Skozi točko 1 gre krožnica s polmerom 1. V notranjem kolobarju med 0 in krožnico velja ena vrsta, zunaj krožnice druga.
območje: -2,3; -1,8 .. 2,5; 1,9
enota: 58
puščica: -2,2; 0 -> 2,4; 0
napis: 2,25; 0,25 | Re | sredina
puščica: 0; -1,7 -> 0; 1,8
napis: 0,3; 1,75 | Im | sredina
krog: 0; 0 | 1 | modra
točka: 0; 0 | 0 | desno pod | rdeča
točka: 1; 0 | 1 | desno pod | rdeča
napis: -0,5; 0,45 | A | sredina
napis: -1,5; 1,2 | B | sredina
podnapis: A: 0 < |z| < 1. B: |z| > 1. V vsakem velja druga vrsta.
:::

*Hiter preizkus:* na katerem kolobarju okoli $0$, ki se začne pri $0$, velja Laurentova vrsta za $\frac{1}{z(z - 5)}$? (Na $0 < |z| < 5$.)

**4. Singularnosti.** **Definicija.** Točka $a$ je **izolirana singularnost**, če je $f$ holomorfna na $0 < |z - a| < R$ za neki $R > 0$, v $a$ pa ni holomorfna ali ni definirana. Vrsto preberemo iz glavnega dela Laurentove vrste v tem kolobarju tik okoli $a$. Zgledi v tabeli imajo singularnost v $0$.

| vrsta | glavni del | zgled |
|---|---|---|
| odpravljiva | prazen | $\frac{\sin z}{z}$ |
| pol stopnje $m$ | do $(z-a)^{-m}$ | $\frac{\cos z}{z^2}$ |
| bistvena | neskončen | $e^{1/z}$ |

Pri polu stopnje $m$ je $c_{-m} \ne 0$, vsi koeficienti z nižjim indeksom pa so $0$. V zgledu je $m = 2$.

Odpravljivo singularnost popravimo tako, da funkciji v $a$ priredimo vrednost $c_0$. V polu gre $|f(z)| \to \infty$. V bistveni singularnosti limite ni, niti neskončne: $e^{1/z}$ gre proti $\infty$, če se ničli približujemo po pozitivni realni osi, in proti $0$, če se ji po negativni.

:::premisli
Študent pravi, da ima $\frac{e^z - 1}{z^3}$ v $0$ pol tretje stopnje, ker je v imenovalcu $z^3$. Kaj je spregledal in katere stopnje je pol v resnici?
---
Tudi števec je v $0$ enak nič: $e^z - 1 = z + \frac{z^2}{2} + \frac{z^3}{6} + \dots$ Po deljenju ostane $\frac{1}{z^2} + \frac{1}{2z} + \frac16 + \dots$ Pol je druge stopnje. Stopnja ničle v števcu se odšteje od stopnje ničle v imenovalcu.
:::

**5. Residuum.** **Definicija.** Residuum funkcije $f$ v izolirani singularnosti $a$ je koeficient pri $\frac{1}{z - a}$ v Laurentovi vrsti na $0 < |z - a| < R$:
$$\operatorname{Res}(f, a) = c_{-1}.$$
To je edini člen, ki preživi integriranje po majhni krožnici okoli $a$. Integral je zato $2\pi i\,c_{-1}$.

Računamo ga po vrsti singularnosti.

- **Pol 1. stopnje:** $\operatorname{Res}(f, a) = \lim_{z \to a}(z - a)f(z)$.
- **Kvocient** $f = \frac{p}{q}$, kjer sta $p$ in $q$ holomorfni v $a$, $q(a) = 0$ in $q'(a) \ne 0$: $\operatorname{Res}(f, a) = \frac{p(a)}{q'(a)}$.
- **Pol stopnje $m$:**
$$\operatorname{Res}(f, a) = \lim_{z \to a}\frac{g^{(m-1)}(z)}{(m-1)!}, \qquad g(z) = (z - a)^m f(z).$$
- **Bistvena singularnost:** razvijemo v vrsto in preberemo $c_{-1}$.

**Izpeljava** zadnje formule za pol: $(z-a)^m f(z) = c_{-m} + c_{-m+1}(z-a) + \dots + c_{-1}(z-a)^{m-1} + \dots$ Po $m - 1$ odvajanjih prvi členi izginejo, $c_{-1}$ dobi faktor $(m-1)!$, višji členi pa gredo v limiti proti $0$. Formula za kvocient sledi iz $\frac{(z-a)\,p(z)}{q(z) - q(a)} \to \frac{p(a)}{q'(a)}$.

*Hiter preizkus:* koliko je residuum $\frac{1}{z^2 + 1}$ v $i$? ($\frac{1}{2i} = -\frac{i}{2}$.)

**6. Izrek o residuih.** **Izrek.** Naj bo $C$ enostavna sklenjena odsekoma gladka krivulja, obhojena v pozitivni smeri. Naj bo $f$ holomorfna na $C$ in v njeni notranjosti, razen v končno mnogo singularnostih $a_1, \dots, a_N$ v notranjosti. Potem je
$$\oint_C f(z)\,dz = 2\pi i\sum_{k=1}^{N}\operatorname{Res}(f, a_k).$$

**Dokaz.** Okoli vsake $a_k$ narišemo tako majhno krožnico $C_k$, da vse ležijo v notranjosti $C$ in se njihovi krogi ne sekajo. Med $C$ in krožnicami je $f$ holomorfna. To območje z rezi razdelimo na dele brez lukenj in na vsakem uporabimo Cauchyjev izrek. Po rezih gremo dvakrat v nasprotnih smereh, zato se prispevki odštejejo. Ostane
$$\oint_C f\,dz = \sum_{k=1}^{N}\oint_{C_k} f\,dz.$$
Na $C_k$ Laurentovo vrsto integriramo členoma, kar smemo, ker na krožnici konvergira enakomerno. Po 1. točki ostane $2\pi i\operatorname{Res}(f, a_k)$. $\square$

Izrek preizkusi na sliki. Funkcija $w(z) = \frac{5z - 7}{i(z - 1)(z - 2)}$ ima pola $1$ in $2$ z residuumoma $\frac2i$ in $\frac3i$ (izračun je v primeru 1). Pot je gumica, pola sta žeblja. Najprej napovej, kaj bo z integralom, nato gumico raztegni navzgor in navzdol, ne da bi prečkal žebelj. Potem napovej, kolikšen bo integral okoli obeh polov, in desni ročaj potegni čez pol $2$. Nazadnje pritisni »Samo okoli 2« in gumico spet raztegni navzgor.

:::skica gumica-in-poli/gumica
opis: Interaktivna skica. Sklenjena pot je gumica okoli žebljev, polov 1 in 2 z residuumoma 2/i in 3/i. Na začetku je to krožnica s polmerom 1,5 okoli 0: objame samo pol 1 in integral je 4π. Učenec vleče štiri ročaje na gumici ali premakne celo gumico. Oblika in dolžina se spreminjata, integral pa ostane enak, dokler gumica ne prečka pola: okoli obeh polov je 10π, samo okoli pola 2 je 6π, brez polov 0. Graf kaže, kako se integral nabira po poti.
:::

Oblika gumice vpliva samo na to, kje na poti se integral nabira, ne pa na končno vrednost. Ko objame še pol $2$, se ta poveča za $2\pi i\cdot\frac3i = 6\pi$.

:::premisli
Integral $\oint \frac{dz}{z^2 + 1}$ po krožnici $|z| = 2$ je $0$. Ali iz tega sledi, da je funkcija v krogu holomorfna? Izračunaj residuuma v obeh polih.
---
Ne sledi. V krogu sta pola $i$ in $-i$ z residuumoma $\frac{1}{2i}$ in $-\frac{1}{2i}$. Njuna vsota je $0$, zato se prispevka izničita. Cauchyjev izrek ne velja v obratno smer, če preveriš samo eno krivuljo. Po krožnici, ki objame le $i$, bi dobil $\pi$.
:::

**7. Realni integrali.** Realni integral dopolnimo do sklenjene poti v kompleksni ravnini. Pri integralu po vsej osi vzamemo daljico $[-M, M]$ in nad njo polkrožnico $z = Me^{it}$, $0 \le t \le \pi$, ki ji rečemo **lok**.

:::risba skica
opis: Sklenjena pot v zgornji polravnini. Od točke −M do M gre po realni osi, nato po polkrožnici nazaj v −M. V notranjosti je pol i, pod osjo je pol −i, ki ga pot ne objame.
območje: -2,6; -1,5 .. 2,6; 2,6
enota: 58
puščica: -2,5; 0 -> 2,5; 0
puščica: 0; -1,4 -> 0; 2,5
črta: -2; 0 -> 2; 0 | modra debelo
črta: 2; 0 -> 1,989; 0,209 -> 1,956; 0,416 -> 1,902; 0,618 -> 1,827; 0,813 -> 1,732; 1 -> 1,618; 1,176 -> 1,486; 1,338 -> 1,338; 1,486 -> 1,176; 1,618 -> 1; 1,732 -> 0,813; 1,827 -> 0,618; 1,902 -> 0,416; 1,956 -> 0,209; 1,989 -> 0; 2 -> -0,209; 1,989 -> -0,416; 1,956 -> -0,618; 1,902 -> -0,813; 1,827 -> -1; 1,732 -> -1,176; 1,618 -> -1,338; 1,486 -> -1,486; 1,338 -> -1,618; 1,176 -> -1,732; 1 -> -1,827; 0,813 -> -1,902; 0,618 -> -1,956; 0,416 -> -1,989; 0,209 -> -2; 0 | modra debelo
puščica: 1,486; 1,338 -> 1,338; 1,486 | | desno | modra
puščica: -1,3; 0 -> -0,8; 0 | | nad | modra
točka: 0; 1 | i | desno | rdeča
točka: 0; -1 | −i | desno | rdeča
napis: -2; -0,3 | −M | sredina
napis: 2; -0,3 | M | sredina
podnapis: Pot objame samo pole v zgornji polravnini.
:::

**Izrek.** Naj bosta $P$ in $Q$ polinoma brez skupnih ničel, $\deg Q \ge \deg P + 2$, in naj $Q$ nima realnih ničel. Potem je
$$\int_{-\infty}^{\infty}\frac{P(x)}{Q(x)}\,dx = 2\pi i\sum_{\operatorname{Im} a_k > 0}\operatorname{Res}\left(\frac{P}{Q}, a_k\right).$$

**Dokaz.** Za dovolj velik $M$ pot objame vse pole zgornje polravnine. Na loku je $\left|\frac{P}{Q}\right| \le \frac{K}{M^2}$ za neko konstanto $K$, dolžina loka je $\pi M$. Prispevek loka je zato po absolutni vrednosti največ $\frac{\pi K}{M}$, kar gre proti $0$. $\square$

**Integral z nihanjem.** Naj $Q$ spet nima realnih ničel in naj bo $\omega > 0$. Če je $\deg Q \ge \deg P + 1$, tudi integral
$$\int_{-\infty}^{\infty}\frac{P(x)}{Q(x)}\,e^{i\omega x}\,dx$$
izračunamo z residuumi v zgornji polravnini, le da ti pripadajo funkciji $\frac{P}{Q}\,e^{i\omega z}$. Pri razliki stopenj vsaj $2$ lok izgine z isto oceno, ker je v zgornji polravnini $|e^{i\omega z}| = e^{-\omega \operatorname{Im} z} \le 1$. Pri razliki stopenj $1$ je potrebna natančnejša ocena, Jordanova lema (»Bolj natančno«). Integral s kosinusom dobimo kot realni del, če imata $P$ in $Q$ realne koeficiente.

Tako dobimo integral iz uvoda. Funkcija $\frac{e^{iz}}{1 + z^2}$ ima v $i$ residuum $\frac{e^{-1}}{2i}$, zato je
$$\int_{-\infty}^{\infty}\frac{\cos x}{1 + x^2}\,dx = 2\pi i\cdot\frac{e^{-1}}{2i} = \frac{\pi}{e}.$$

**Integral od $0$ do $2\pi$.** Racionalno funkcijo kosinusa in sinusa z zamenjavo $z = e^{i\theta}$ prevedemo na integral po enotski krožnici:
$$\cos\theta = \frac12\left(z + \frac1z\right), \quad \sin\theta = \frac{1}{2i}\left(z - \frac1z\right), \quad d\theta = \frac{dz}{iz}.$$
Štejejo poli z $|z| < 1$, na sami krožnici polov ne sme biti.

*Hiter preizkus:* izračunaj $\int_{-\infty}^{\infty}\frac{dx}{1 + x^2}$ z residuumom v $i$. ($2\pi i\cdot\frac{1}{2i} = \pi$, enako kot z arkus tangensom.)

## Rešeni primeri

### Primer 1 (lažji): dva vrtinca

V ravninskem modelu toka ima kompleksna hitrost $w = v_x - i\,v_y$ (v m/s, $z$ v metrih) obliko
$$w(z) = \frac{5z - 7}{i(z - 1)(z - 2)}.$$
V točkah $1$ in $2$ sta vrtinca. Izračunaj cirkulacijo $\Gamma = \operatorname{Re}\oint w\,dz$ po krožnicah $|z| = 1{,}5$ in $|z| = 3$.

**Podatki:** $w(z) = \frac{5z - 7}{i(z - 1)(z - 2)}$, krožnici $|z| = 1{,}5$ in $|z| = 3$ v pozitivni smeri
**Iščemo:** cirkulaciji $\Gamma_1$ in $\Gamma_2$

:::formula
$\oint_C w\,dz = 2\pi i\sum\operatorname{Res}(w, a_k)$, $\quad \operatorname{Res}(w, a) = \lim_{z \to a}(z - a)\,w(z)$
:::

**Rešitev:**

1. Pola prve stopnje sta $1$ in $2$, saj števec tam ni $0$.
2. $\operatorname{Res}(w, 1) = \frac{5 - 7}{i(1 - 2)} = \frac{2}{i}$ in $\operatorname{Res}(w, 2) = \frac{10 - 7}{i(2 - 1)} = \frac{3}{i}$.
3. Krožnica $|z| = 1{,}5$ objame samo pol $1$: integral je $2\pi i\cdot\frac{2}{i} = 4\pi$.
4. Krožnica $|z| = 3$ objame oba: integral je $2\pi i\cdot\frac{5}{i} = 10\pi$.
5. Odgovor: $\Gamma_1 = 4\pi \approx 12{,}6\,\mathrm{m^2/s}$ in $\Gamma_2 = 10\pi \approx 31{,}4\,\mathrm{m^2/s}$. Imaginarni del je $0$, zato skozi krožnici ni neto pretoka.

### Primer 2: povprečna oddaljenost kometa

Komet se giblje po elipsi z veliko polosjo $a = 10\,\mathrm{au}$ in ekscentričnostjo $e = 0{,}6$. Oddaljenost od Sonca je $r = \frac{p}{1 + e\cos\theta}$, kjer je $p = a(1 - e^2)$ in $\theta$ kot od prisončja. Izračunaj povprečje $r$ po kotu.

**Podatki:** $a = 10\,\mathrm{au}$, $e = 0{,}6$, $r = \frac{p}{1 + e\cos\theta}$, $p = a(1 - e^2)$
**Iščemo:** $\bar r = \frac{1}{2\pi}\int_0^{2\pi} r\,d\theta$

:::formula
$z = e^{i\theta}$, $\quad \cos\theta = \frac12\left(z + \frac1z\right)$, $\quad d\theta = \frac{dz}{iz}$
:::

**Rešitev:**

1. $p = 10 \cdot (1 - 0{,}36) = 6{,}4\,\mathrm{au}$. Potrebujemo $I = \int_0^{2\pi}\frac{d\theta}{1 + 0{,}6\cos\theta}$.
2. Po zamenjavi se $z$ v imenovalcu pokrajša z $\frac1z$ iz kosinusa:
$$I = \oint_{|z|=1}\frac{dz}{i\,(0{,}3z^2 + z + 0{,}3)}.$$
3. Ničli imenovalca: $z = \frac{-1 \pm \sqrt{1 - 0{,}36}}{0{,}6} = \frac{-1 \pm 0{,}8}{0{,}6}$, to sta $-\frac13$ in $-3$. V enotskem krogu je samo $-\frac13$.
4. Residuum funkcije $\frac{1}{0{,}3z^2 + z + 0{,}3}$ po formuli za kvocient: odvod imenovalca $0{,}6z + 1$ je v $-\frac13$ enak $0{,}8$, residuum je $\frac{1}{0{,}8} = 1{,}25$.
5. $I = \frac{1}{i}\cdot 2\pi i\cdot 1{,}25 = 2{,}5\pi$.
6. $\bar r = \frac{6{,}4 \cdot 2{,}5\pi}{2\pi} = 8\,\mathrm{au}$.
7. Odgovor: povprečje po kotu je $8\,\mathrm{au}$, enako mali polosi $a\sqrt{1 - e^2}$. Povprečje po času je večje, ker je komet daleč od Sonca počasnejši in tam preživi več časa.

### Primer 3 (težji): tresenje stroja

Stroj na vzmetenju se odziva po enačbi $\ddot x + 2\dot x + 5x = a(t)$ (enote SI). Tu je $x$ odmik stroja glede na podlago, $a$ pa pospešek podlage, ki se naključno trese; predznak pospeška na $\sigma$ ne vpliva. Spektralna gostota pospeška podlage je v modelu za vse krožne frekvence $\omega \in \mathbb{R}$ konstantna, $S_0 = 4 \cdot 10^{-5}\,\mathrm{m^2/s^3}$. Srednji kvadrat odmika je
$$\sigma^2 = S_0\int_{-\infty}^{\infty}\frac{d\omega}{(\omega^2 - 5)^2 + 4\omega^2}.$$
Izračunaj efektivni odmik $\sigma$.

**Podatki:** $S_0 = 4 \cdot 10^{-5}\,\mathrm{m^2/s^3}$, imenovalec $Q(\omega) = (\omega^2 - 5)^2 + 4\omega^2$
**Iščemo:** integral $I$ in $\sigma = \sqrt{S_0 I}$

:::formula
$I = 2\pi i\sum_{\operatorname{Im} a_k > 0}\operatorname{Res}\left(\frac1Q, a_k\right)$, $\quad \operatorname{Res}\left(\frac1Q, a\right) = \frac{1}{Q'(a)}$
:::

**Rešitev:**

1. Razstavimo: $Q = (\omega^2 - 5 - 2i\omega)(\omega^2 - 5 + 2i\omega)$. Prvi faktor je $0$ pri $\omega = i \pm 2$, drugi pri $\omega = -i \pm 2$.
2. Realnih ničel ni, stopnja imenovalca je $4$, števca $0$. Pogoji izreka so izpolnjeni.
3. V zgornji polravnini sta $2 + i$ in $-2 + i$, oba pola prve stopnje.
4. $Q = \omega^4 - 6\omega^2 + 25$, zato je $Q' = 4\omega(\omega^2 - 3)$.
5. Pri $\omega = 2 + i$ je $\omega^2 = 3 + 4i$, torej $Q' = 4(2 + i)\cdot 4i = 16(-1 + 2i)$. Residuum je $\frac{1}{16(-1 + 2i)} = \frac{-1 - 2i}{80}$.
6. Pri $\omega = -2 + i$ je $\omega^2 = 3 - 4i$, torej $Q' = 4(-2 + i)\cdot(-4i) = 16(1 + 2i)$. Residuum je $\frac{1 - 2i}{80}$.
7. Vsota residuumov je $-\frac{4i}{80} = -\frac{i}{20}$. Realna dela sta se izničila. Zadnja koraka naredi sam.

:::premisli
Naj bo $I = \int_{-\infty}^{\infty}\frac{d\omega}{(\omega^2 - 5)^2 + 4\omega^2}$. Vsota residuumov integranda v zgornji polravnini je $-\frac{i}{20}$. Najprej povej, ali je $I$ lahko negativen ali kompleksen. Nato izračunaj $I$ in efektivni odmik stroja $\sigma = \sqrt{S_0 I}$ pri $S_0 = 4 \cdot 10^{-5}\,\mathrm{m^2/s^3}$.
---
$I = 2\pi i\cdot\left(-\frac{i}{20}\right) = \frac{\pi}{10} \approx 0{,}314$. Biti mora realen in pozitiven, ker je integrand na realni osi realen in pozitiven. Nato je $\sigma^2 = 4 \cdot 10^{-5}\cdot 0{,}314 \approx 1{,}26 \cdot 10^{-5}\,\mathrm{m^2}$ in $\sigma \approx 3{,}5 \cdot 10^{-3}\,\mathrm{m} = 3{,}5\,\mathrm{mm}$.
:::

## Pogoste napake

- **Šteti pole, ki jih krivulja ne objame.** Pri $\frac{1}{1 + x^2}$ vsota residuumov po obeh polih da $0$, kar je za pozitivno funkcijo nemogoče. Popravek: najprej nariši pot in označi pole v notranjosti.
- **Stopnja pola samo iz imenovalca.** $\frac{\sin z}{z}$ v $0$ nima pola, ker je tudi števec $0$. Popravek: razvij števec ali primerjaj stopnji ničel.
- **Residuum iz napačnega kolobarja.** V vrsti za $\frac{1}{z(1-z)}$ na $|z| > 1$ člena $\frac1z$ ni, residuum v $0$ pa je $1$. Popravek: za residuum v $a$ velja vrsta tik okoli $a$.
- **Kosinus v zgornji polravnini.** $\cos z$ tam raste kot $e^{\operatorname{Im} z}$, zato lok ne izgine. Popravek: računaj z $e^{iz}$ in na koncu vzemi realni del.
- **Pozabljen faktor ali smer.** Vsota residuumov še ni integral, manjka $2\pi i$. Pri obhodu v smeri urnega kazalca se spremeni še predznak.

## Povzetek

- **Laurentova vrsta** na kolobarju ima tudi negativne potence; v drugem kolobarju je lahko drugačna.
- **Izolirana singularnost** je odpravljiva (brez glavnega dela), pol stopnje $m$ ali bistvena (neskončen glavni del).
- **Residuum** je koeficient $c_{-1}$ v vrsti tik okoli singularnosti.
- V polu prve stopnje $f = \frac pq$ z $q'(a) \ne 0$ je

$$\operatorname{Res}(f, a) = \frac{p(a)}{q'(a)}$$

- **Izrek o residuih** (pozitivna smer, singularnosti samo v notranjosti):

$$\oint_C f(z)\,dz = 2\pi i\sum_{k=1}^{N}\operatorname{Res}(f, a_k)$$

- **Integral po realni osi** racionalne funkcije brez realnih polov: polkrožnica in zgornji poli, če je $\deg Q \ge \deg P + 2$.
- **S kosinusom** računaj prek $e^{i\omega z}$, $\omega > 0$; **od $0$ do $2\pi$** uporabi $z = e^{i\theta}$.

## Za izpit

Znati moraš povedati:
- izračun $\oint (z - a)^n\,dz$ in zakaj ostane samo $n = -1$;
- izrek o Laurentovi vrsti: kolobar, enoličnost, formula za $c_n$;
- definicije izolirane singularnosti, treh vrst in stopnje pola, z zgledi;
- definicijo residuuma in izpeljavo formule za pol stopnje $m$;
- izrek o residuih z vsemi predpostavkami in dokazom;
- oceno na polkrožnici, ki opraviči izračun integrala racionalne funkcije.

### Naloga 1

Vrteči se navpični valj (Flettnerjev rotor) poganja ladjo z bočnim vetrom. V modelu nestisljivega toka brez viskoznosti ima kompleksna hitrost zunaj valja s polmerom $R$ obliko
$$w(z) = U - \frac{UR^2}{z^2} + \frac{\Gamma}{2\pi i\,z}.$$
Sila na meter višine je po Blasiusovi formuli $F_x - i\,F_y = \frac{i\rho}{2}\oint w^2\,dz$, po krožnici $|z| = R$ v pozitivni smeri. (a) Določi vrsto singularnosti $w^2$ v $0$ in residuum. (b) Izpelji silo. (c) Izračunaj jo za $U = 10\,\mathrm{m/s}$, $\rho = 1{,}2\,\mathrm{kg/m^3}$, $\Gamma = -150\,\mathrm{m^2/s}$ (vrtenje v smeri urnega kazalca) in višino $20\,\mathrm{m}$.

**Rešitev:**

1. (a) Označimo $B = \frac{\Gamma}{2\pi i}$. Potem je $w = U + \frac{B}{z} - \frac{UR^2}{z^2}$.
2. Kvadriramo: najnižja potenca je $\frac{U^2R^4}{z^4}$, zato ima $w^2$ pri $U \ne 0$ v $0$ pol četrte stopnje.
3. Zapis je že končna Laurentova vrsta. Člen $\frac1z$ nastane samo iz produkta $U$ in $\frac Bz$, dvakrat. Residuum je $2UB = \frac{U\Gamma}{\pi i}$. Formula s tretjim odvodom bi dala isto, a z več dela.
4. (b) $\oint w^2\,dz = 2\pi i\cdot\frac{U\Gamma}{\pi i} = 2U\Gamma$.
5. $F_x - iF_y = \frac{i\rho}{2}\cdot 2U\Gamma = i\rho U\Gamma$. Primerjava delov: $F_x = 0$ in $F_y = -\rho U\Gamma$.
6. Polmera v rezultatu ni in upora v smeri vetra v tem modelu tudi ne.
7. (c) $F_y = -1{,}2 \cdot 10 \cdot (-150) = 1800\,\mathrm{N/m}$.
8. Za $20\,\mathrm{m}$ višine: $1800 \cdot 20 = 36000\,\mathrm{N} = 36\,\mathrm{kN}$, pravokotno na veter.
9. Odgovor: idealni model napove $36\,\mathrm{kN}$. Zanemari viskoznost in tok čez konca valja, zato je to le ocena, dejanska sila je praviloma manjša.

### Naloga 2

(a) Natančno navedi izrek o residuih in ga dokaži s pomočjo Cauchyjevega izreka. (b) Sošolec na $|z| > 1$ razvije $\frac{1}{z(1 - z)} = -\frac{1}{z^2} - \frac{1}{z^3} - \dots$ in sklepa: »Člena $\frac1z$ ni, zato je $\operatorname{Res}(f, 0) = 0$.« Utemelji, kaj je narobe in kaj mu njegova vrsta v resnici pove. (c) Izračunaj $\oint_{|z|=1} z^2 e^{1/z}\,dz$ in pojasni, zakaj formula za pol tu odpove.

**Rešitev:**

1. (a) Izrek: $C$ je enostavna sklenjena odsekoma gladka krivulja v pozitivni smeri; $f$ je holomorfna na $C$ in v notranjosti, razen v končno mnogo točkah $a_1, \dots, a_N$ notranjosti. Potem je $\oint_C f\,dz = 2\pi i\sum\operatorname{Res}(f, a_k)$.
2. Dokaz: okoli $a_k$ izberemo majhne ločene krožnice $C_k$ znotraj $C$. Območje med njimi in $C$ z rezi razdelimo na dele brez lukenj, na vsakem je integral $0$. Prispevki rezov se izničijo, zato je $\oint_C f\,dz = \sum\oint_{C_k} f\,dz$.
3. Na $C_k$ je $f = \sum c_n(z - a_k)^n$, konvergenca je enakomerna, zato integriramo členoma. Ker je $\oint(z - a_k)^n dz = 0$ za $n \ne -1$ in $2\pi i$ za $n = -1$, je $\oint_{C_k} f\,dz = 2\pi i\operatorname{Res}(f, a_k)$. $\square$
4. (b) Residuum v $0$ je koeficient vrste na $0 < |z| < 1$. Tam je $f = \frac1z + 1 + z + \dots$, torej $\operatorname{Res}(f, 0) = 1$.
5. Odsotni člen na $|z| > 1$ pove, da je $\oint f\,dz = 0$ po krožnicah s polmerom več kot $1$. Te objamejo oba pola: $\operatorname{Res}(f, 0) + \operatorname{Res}(f, 1) = 1 + (-1) = 0$. Drugi residuum je $\frac{1}{1 - 2z}$ pri $z = 1$, to je $-1$.
6. (c) $z^2 e^{1/z} = z^2 + z + \frac{1}{2!} + \frac{1}{3!\,z} + \frac{1}{4!\,z^2} + \dots$ Residuum je $\frac{1}{3!} = \frac16$.
7. Integral je $2\pi i\cdot\frac16 = \frac{\pi i}{3}$.
8. Glavni del je neskončen, singularnost je bistvena. Nobena potenca $z^m$ ga ne odpravi, zato stopnja $m$, ki jo zahteva formula za pol, ne obstaja.

### Naloga 3

Pri vetrni elektrarni nihanje moči okoli povprečja opišemo s poenostavljenim spektrom $S(\omega) = \frac{S_0}{(1 + \omega^2)^2}$, kjer je $\omega$ krožna frekvenca v enotah $\mathrm{rad/s}$, $S_0 > 0$. Avtokorelacija pri zamiku $t$ (v sekundah) je
$$R(t) = \int_{-\infty}^{\infty} S(\omega)\cos(\omega t)\,d\omega.$$
(a) Izračunaj $R(t)$ za $t \ge 0$ in utemelji, zakaj lok ne prispeva. (b) Za koliko odstotkov je $R(2)$ manjša od $R(0)$? (c) Kolikšna je $R(t)$ za $t < 0$?

**Rešitev:**

1. (a) Ker je $S$ realna, je $R(t) = \operatorname{Re}\int S(\omega)e^{i\omega t}\,d\omega$. V zgornji polravnini ima $f(z) = \frac{e^{izt}}{(1 + z^2)^2}$ en sam pol, $z = i$, druge stopnje.
2. Lok polmera $M > 1$: za $t \ge 0$ je $|e^{izt}| = e^{-t\operatorname{Im} z} \le 1$ in $|1 + z^2| \ge M^2 - 1$. Prispevek je največ $\frac{\pi M}{(M^2 - 1)^2} \to 0$.
3. Residuum: $(z - i)^2 f(z) = \frac{e^{izt}}{(z + i)^2}$. Odvod po $z$ je
$$\frac{it\,e^{izt}}{(z + i)^2} - \frac{2e^{izt}}{(z + i)^3}.$$
4. Vstavimo $z = i$: $(2i)^2 = -4$ in $(2i)^3 = -8i$. Dobimo $e^{-t}\left(-\frac{it}{4} + \frac{1}{4i}\right) = -\frac{i}{4}(1 + t)e^{-t}$.
5. Integral je $2\pi i\cdot\left(-\frac i4\right)(1 + t)e^{-t} = \frac{\pi}{2}(1 + t)e^{-t}$, torej
$$R(t) = \frac{\pi S_0}{2}(1 + t)e^{-t}.$$
6. (b) $\frac{R(2)}{R(0)} = 3e^{-2} \approx 0{,}406$. Odgovor: manjša je za približno $59\,\%$.
7. (c) Kosinus je sod, zato je $R(-t) = R(t)$. Za $t < 0$ je $R(t) = \frac{\pi S_0}{2}(1 + |t|)e^{-|t|}$. Z eksponentno funkcijo in zgornjim lokom tu ne bi šlo, ker $|e^{izt}|$ za $t < 0$ v zgornji polravnini raste.

## Drugače: Na sliki

Kompleksna ravnina je lesena plošča, singularnosti so žeblji, krivulja je gumica. Gumico lahko poljubno raztezaš in premikaš, integral ostane enak, dokler ne skoči čez žebelj.

Gumica brez žebljev se skrči v točko: integral je $0$. Če objame žeblje, jo zategneš, da ostanejo majhne zanke okoli posameznih žebljev, povezane z dvojnimi nitmi. Po niti greš tja in nazaj, zato nit ne prispeva. Vsaka zanka odčita število na svojem žeblju, residuum, pomnoženo z $2\pi i$.

Tudi uganka z začetka je na tej sliki. Vrsta za $\frac{1}{1 + z^2}$ okoli $0$ konvergira v krogu, ki raste, dokler ne zadene najbližjih žebljev $i$ in $-i$. Zato je polmer konvergence $1$ v vseh smereh, tudi vzdolž realne osi.

## Drugače: Uporaba v stroki

**Fizika.** Lomni količnik in absorpcija snovi nista neodvisna: povezujeta ju integrala, izpeljana z residui (Kramers-Kronigovi zvezi). Pri dušenem nihalu lega pola odzivne funkcije pove lastno frekvenco in dušenje.

**Strojništvo in regulacije.** Inverzna Laplaceova transformacija racionalne prenosne funkcije $H(s)$, pri kateri je stopnja imenovalca večja od stopnje števca, je za $t > 0$ vsota residuumov $H(s)e^{st}$. Vsak pol $s_k$ prispeva člen z $e^{s_k t}$. Če imajo vsi poli negativen realni del, odziv na sunek zamre.

**Energetika.** Pri osamljenem profilu lopatice vetrnice je sila vzgona v ravninskem idealnem modelu pri dani gostoti in hitrosti zraka odvisna le od cirkulacije, torej od residuuma, ne pa še od podrobnosti oblike. Oblika in vpadni kot vplivata posredno, prek cirkulacije.

**Astrofizika.** Spektralna črta, ki jo razširijo trki med atomi, je v modelu Lorentzova krivulja. Njena ploščina je po izreku o residuih sorazmerna z višino in s širino.

**Računalništvo.** Fibonaccijeva števila so koeficienti Taylorjeve vrste za $\frac{1}{1 - z - z^2}$ okoli $0$. Pol, ki je izhodišču najbližji, leži v $\frac{\sqrt5 - 1}{2} \approx 0{,}618$. Zato števila rastejo približno kot potence obratne vrednosti $1{,}618$. Tako ocenjujejo tudi rast števila korakov algoritma.

## Drugače: Bolj natančno

**Jordanova lema.** Naj bo $\omega > 0$ in naj bo največja vrednost $|g|$ na polkrožnici s polmerom $M$ v zgornji polravnini enaka $\mu_M$, pri čemer $\mu_M \to 0$. Potem gre integral $g(z)e^{i\omega z}$ po polkrožnici proti $0$. Razlog: na $[0, \frac\pi2]$ je $\sin t \ge \frac{2t}{\pi}$, zato je
$$\int_0^{\pi} e^{-\omega M\sin t}\,M\,dt \le \frac{\pi}{\omega}.$$
Prispevek loka je največ $\frac{\pi\mu_M}{\omega}$. Zato pri eksponentni funkciji zadošča že $\deg Q \ge \deg P + 1$. Pri razliki stopenj natanko $1$ integral konvergira, a ne absolutno.

**Pol prve stopnje na realni osi.** Integral v običajnem smislu ne obstaja, lahko pa obstaja glavna vrednost po Cauchyju. Pol obidemo z majhno polkrožnico. Pri obhodu nad polom, v smeri urnega kazalca, ta v limiti prispeva $-\pi i\operatorname{Res}(f, a)$, torej polovico celega kroga z negativnim predznakom. Tako dobimo $\int_{-\infty}^{\infty}\frac{\sin x}{x}\,dx = \pi$.

**Residuum v neskončnosti.** Če ima $f$ v $\mathbb{C}$ le končno mnogo singularnosti, vpeljemo $\operatorname{Res}(f, \infty) = -c_{-1}$, kjer je $c_{-1}$ koeficient vrste na $|z| > \varrho$ zunaj vseh singularnosti. Vsota vseh residuumov, vključno s tem, je $0$. To prihrani delo, kadar krivulja objame veliko polov.

**Neizolirane singularnosti.** $\frac{1}{\sin(1/z)}$ ima pole v $\frac{1}{k\pi}$, $k \ne 0$, ki se kopičijo v $0$. Točka $0$ zato ni izolirana, residuuma v njej ne definiramo.

## Preveri se

? Kaj je residuum funkcije $f$ v izolirani singularnosti $a$?
- vrednost integrala $f$ po majhni krožnici okoli $a$
~ Ta integral je $2\pi i\operatorname{Res}(f, a)$. Residuum je brez faktorja $2\pi i$.
- limita $\lim_{z \to a}(z - a)f(z)$ pri vsaki vrsti singularnosti
~ To velja pri polu prve stopnje (in da $0$ pri odpravljivi). Pri polu višje stopnje ta limita ni končna.
+ koeficient pri $\frac{1}{z - a}$ v Laurentovi vrsti na kolobarju $0 < |z - a| < R$
- koeficient pri $\frac{1}{z - a}$ v Laurentovi vrsti na poljubnem kolobarju okoli $a$
~ V bolj oddaljenem kolobarju so znotraj še druge singularnosti in koeficient je lahko drugačen, kot pri $\frac{1}{z(1-z)}$.
> Definicija uporablja vrsto tik okoli $a$. Zato je residuum lastnost te ene točke.

? Slika kaže krožnico $|z| = 2$ v pozitivni smeri in edine tri singularnosti funkcije $f$ z njihovimi residuumi. Integral po krožnici zapišemo kot $\oint f(z)\,dz = k\pi i$. Koliko je $k$?
:::risba skica
opis: Krožnica s središčem 0 in polmerom 2. Singularnost P pri 1 ima residuum 3, singularnost Q pri −1 + i ima residuum −0,5, singularnost S pri 3 ima residuum 4.
območje: -2,4; -2,3 .. 4; 2,5
enota: 48
puščica: -2,3; 0 -> 3,9; 0
puščica: 0; -2,2 -> 0; 2,4
krog: 0; 0 | 2 | modra debelo
puščica: 1,5; 1,323 -> 1,323; 1,5 | | desno | modra
točka: 1; 0 | P | pod | rdeča
točka: -1; 1 | Q | levo | rdeča
točka: 3; 0 | S | pod | rdeča
napis: 1; 0,35 | 3 | sredina
napis: -1; 0,6 | −0,5 | sredina
napis: 3; 0,35 | 4 | sredina
podnapis: Število ob točki je residuum.
:::
= 5 | 0,01
~ 2,5 | To je vsota residuumov v krogu. Pomnožiti jo moraš še z $2\pi i$.
~ 13 | Prištel si tudi singularnost S, ki leži zunaj krožnice.
~ 7 | Pri Q si spregledal negativni predznak.
> Znotraj sta P in Q, ker je $|-1 + i| = \sqrt2 < 2$. Vsota je $3 - 0{,}5 = 2{,}5$, integral pa $2\pi i\cdot 2{,}5 = 5\pi i$.

? Študent računa $\int_{-\infty}^{\infty}\frac{\cos x}{x^2 + 4}\,dx$: »(1) $f(z) = \frac{\cos z}{z^2 + 4}$ ima v zgornji polravnini pol $2i$. (2) Residuum je $\frac{\cos 2i}{4i}$. (3) Lok izgine, ker je v imenovalcu $z^2$. (4) Integral je $\frac{\pi}{2}\cosh 2 \approx 5{,}9$.« Kje je napaka?
- v koraku 1
~ Ničli imenovalca sta $\pm 2i$, v zgornji polravnini je res samo $2i$.
- v koraku 2
~ Formula $\frac{p(a)}{q'(a)}$ je uporabljena prav: $q'(2i) = 4i$.
+ v koraku 3
> $|\cos z|$ na loku raste približno kot $\frac12 e^{\operatorname{Im} z}$, zato lok ne izgine. Z $e^{iz}$ dobimo $\frac{\pi}{2}e^{-2} \approx 0{,}21$. Rezultat $5{,}9$ je nemogoč že zato, ker je integral največ $\int\frac{dx}{x^2 + 4} = \frac\pi2$.

? Razvrsti funkcije po singularnosti v točki $0$: najprej odpravljiva, nato poli z naraščajočo stopnjo, na koncu bistvena.
1. $\frac{\sin z}{z}$
2. $\frac{e^z - 1}{z^2}$
3. $\frac{\cos z}{z^2}$
4. $\frac{e^z}{z^3}$
5. $e^{1/z}$
> Pri drugi se ena ničla števca pokrajša, ostane pol prve stopnje. Kosinus in eksponentna funkcija v $0$ nista $0$, zato sta tam pola druge in tretje stopnje. $e^{1/z}$ ima neskončen glavni del.

? Fizičarka z istim spektrometrom meri svetlobo istega atomskega prehoda iz dveh vzorcev plina, A in B. Plin lastne svetlobe skoraj ne absorbira, zato je ploščina črte sorazmerna s številom vzbujenih atomov. Črti sta oblike $L(x) = \frac{h w^2}{x^2 + w^2}$, kjer je $x$ odmik frekvence v GHz. Pri A je $h = 10$ in $w = 1\,\mathrm{GHz}$, pri B $h = 5$ in $w = 3\,\mathrm{GHz}$. V katerem vzorcu je vzbujenih atomov več?
- V A, ker ima dvakrat višjo črto.
~ Višina ni ploščina. Črta B je trikrat širša.
+ V B, ker je ploščina $\pi h w$, torej $15\pi$ proti $10\pi$.
- V B, in sicer $4{,}5$-krat več, ker je ploščina sorazmerna s $h w^2$.
~ V števcu je res $w^2$, a residuum v $iw$ ima v imenovalcu $2iw$, zato se en $w$ pokrajša.
- V obeh enako, ker je integral po vsej osi v vsakem primeru $\pi$.
~ Vrednost $\pi$ poznaš od $\frac{1}{1 + x^2}$, kjer je $h = w = 1$. V splošnem je odvisna od produkta $hw$.
> $\operatorname{Res}(L, iw) = \frac{hw^2}{2iw} = \frac{hw}{2i}$, zato je ploščina $2\pi i\cdot\frac{hw}{2i} = \pi h w$.

<<RACUN
vrednost: 1-4+16-64 | -51
vrednost: 1/(1+0.5^2) | 0.8
integral: 1/(1+x^2) | x | -oo | oo | pi
integral: cos(x)/(1+x^2) | x | -oo | oo | pi*exp(-1)
vrednost: 4*pi | 12.6
vrednost: 10*pi | 31.4
resi: 0.3*x^2+x+0.3=0 | x | -1/3, -3
vrednost: 6.4*2.5/2 | 8
enako: (x^2-5)^2+4*x^2 | x^4-6*x^2+25
odvod: x^4-6*x^2+25 | x | 4*x*(x^2-3)
integral: 1/((x^2-5)^2+4*x^2) | x | -oo | oo | pi/10
vrednost: 1000*sqrt(4*10^-5*pi/10) | 3.5
vrednost: 1.2*10*150*20 | 36000
integral: 1/(1+x^2)^2 | x | -oo | oo | pi/2
vrednost: 3*e^(-2) | 0.406
resi: 1-x-x^2=0 | x | (-1-sqrt(5))/2, (sqrt(5)-1)/2
vrednost: 2/(sqrt(5)-1) | 1.618
vrednost: pi/2*e^(-2) | 0.21
integral: 5*9/(x^2+9) | x | -oo | oo | 15*pi
>>

:::simboli
z | kompleksna spremenljivka | z = x + iy
i | imaginarna enota | i^2 = -1
f | kompleksna funkcija
C | sklenjena krivulja integriranja | | | v pozitivni smeri
C_k | majhna krožnica okoli $a_k$
\alpha, \beta | začetna in končna vrednost parametra
t | parameter krivulje | | | v nalogi 3 časovni zamik v sekundah
z' | odvod parametrizacije
a | singularnost ali središče razvoja | | | v primeru 2 velika polos, v primeru 3 pospešek podlage
a_k | posamezna singularnost
r | polmer krožnice | | | v izreku notranji polmer, v primeru 2 oddaljenost od Sonca
R | zunanji polmer kolobarja | | | v nalogi 1 polmer valja, v nalogi 3 avtokorelacija
n | celoštevilski eksponent
c_n | koeficient Laurentove vrste | c_n = \frac{1}{2\pi i}\oint \frac{f(z)}{(z-a)^{n+1}}\,dz
c_{-1} | koeficient pri $\frac{1}{z-a}$, residuum
m | stopnja pola
N | število singularnosti v notranjosti
k | zaporedna številka singularnosti
p | števec kvocienta | | | v primeru 2 parameter elipse
q | imenovalec kvocienta
P | polinom v števcu
Q | polinom v imenovalcu
x | realna spremenljivka
\omega | krožna frekvenca | | rad/s
\theta | polarni kot
e | osnova naravnega logaritma | | | v primeru 2 ekscentričnost elipse
w | kompleksna hitrost | w = v_x - i\,v_y | m/s
\Gamma | cirkulacija | | m^2/s | pozitivna nasprotno urnemu kazalcu
U | hitrost vetra | | m/s
\sigma | efektivni odmik | \sigma = \sqrt{S_0 I} | m
S_0 | spektralna gostota | | m^2/s^3 | v nalogi 3 faktor spektra moči
S | spekter nihanja moči
I | vrednost integrala
M | polmer polkrožnice
g | pomožna funkcija | g(z) = (z - a)^m f(z) | | v Jordanovi lemi funkcija pod integralom
d | diferencial
:::
