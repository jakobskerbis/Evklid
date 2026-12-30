---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

**Uganka za začetek.** Na pladnju ležita dva kosa pice. Prvi je iz pice, razrezane na $8$ enakih kosov, zato ima pri konici kot $45^\circ$. Drugi je iz pice, razrezane na $12$ kosov, s kotom $30^\circ$. Položiš ju drugega ob drugega in dobiš izsek s kotom $75^\circ$.

Koliko je $\sin 75^\circ$, če poznaš le vrednosti za $45^\circ$ in $30^\circ$? Prvi namig, ki se ponuja: sešteješ, $\sin 45^\circ + \sin 30^\circ$. Poskusi, preden bereš naprej.

Dobiš $\dfrac{\sqrt{2}}{2} + \dfrac{1}{2} \approx 1{,}207$. To ne more biti res, saj sinus nikoli ne preseže $1$. Sinus vsote torej **ni** vsota sinusov.

Kako se potem »sestavi«? Odgovor dajo **adicijski izreki** (lat. *additio* = seštevanje). Z njimi izračunaš točne vrednosti za kote, ki jih ni v tabeli, poenostaviš zapletene izraze in kasneje rešuješ trigonometrijske enačbe. Pomagajo tudi pri zasukih: v Primeru 3 izračunaš, kam se premakne skodelica na vrtljivem krožniku mikrovalovne pečice.

## Razlaga

**1. Iskanje vzorca.** Vzemimo nekaj parov kotov, pri katerih $\sin(\alpha + \beta)$ poznamo, in preizkusimo dve ideji. Prva je naivna vsota sinusov. Druga je »križni« izraz $\sin\alpha\cos\beta + \cos\alpha\sin\beta$, v katerem se sinus enega kota pomnoži s kosinusom drugega.

| $\alpha + \beta$ | križni | $\sin(\alpha+\beta)$ |
|---|---|---|
| $30^\circ + 60^\circ$ | $1$ | $1$ |
| $30^\circ + 30^\circ$ | $0{,}866$ | $0{,}866$ |
| $60^\circ + 90^\circ$ | $0{,}5$ | $0{,}5$ |
| $45^\circ + 30^\circ$ | $0{,}966$ | $0{,}966$ |

Vsota sinusov se ne ujema nikjer: za iste pare kotov da $1{,}366$; $1$; $1{,}866$ in $1{,}207$. Križni izraz se ujema v vsaki vrstici. To ni naključje, temveč pravilo, ki velja za vse kote.

**2. Sinus vsote.** Pravilo se imenuje adicijski izrek za sinus:

$$\sin(\alpha + \beta) = \sin\alpha\cos\beta + \cos\alpha\sin\beta$$

Zapomniš si ga kot »sin-kos plus kos-sin«.

:::premisli
Napovej s formulo, koliko je $\sin(90^\circ + \beta)$ za poljuben kot $\beta$. Kateri znani funkciji je enak?
---
$\sin 90^\circ\cos\beta + \cos 90^\circ\sin\beta = 1 \cdot \cos\beta + 0 \cdot \sin\beta = \cos\beta$. Graf sinusa, premaknjen za $90^\circ$ v levo, je ravno graf kosinusa.
:::

**3. Kosinus vsote.** Pri kosinusu se v vsakem produktu množita enaki funkciji (kosinus s kosinusom, sinus s sinusom), med členoma pa je **minus**:

$$\cos(\alpha + \beta) = \cos\alpha\cos\beta - \sin\alpha\sin\beta$$

Preizkus z $\alpha = 30^\circ$, $\beta = 60^\circ$: $\cos 30^\circ \cos 60^\circ - \sin 30^\circ \sin 60^\circ = \dfrac{\sqrt{3}}{4} - \dfrac{\sqrt{3}}{4} = 0$, in res je $\cos 90^\circ = 0$. S plusom bi dobili $\dfrac{\sqrt{3}}{2} \approx 0{,}866$, kar je napačno.

**4. Razlika kotov.** Točka na enotski krožnici za kot $-\beta$ je zrcalna slika točke za $\beta$ čez os $x$. Zato je $\cos(-\beta) = \cos\beta$ in $\sin(-\beta) = -\sin\beta$. Ko v obe formuli vstavimo $-\beta$, se obrnejo le predznaki med členoma:

$$\sin(\alpha - \beta) = \sin\alpha\cos\beta - \cos\alpha\sin\beta$$

$$\cos(\alpha - \beta) = \cos\alpha\cos\beta + \sin\alpha\sin\beta$$

Iz $\tan = \dfrac{\sin}{\cos}$ sledi še izrek za tangens. V ulomku $\dfrac{\sin(\alpha \pm \beta)}{\cos(\alpha \pm \beta)}$ razpišemo števec in imenovalec ter oba delimo s $\cos\alpha\cos\beta$:

$$\tan(\alpha \pm \beta) = \frac{\tan\alpha \pm \tan\beta}{1 \mp \tan\alpha\tan\beta}$$

Zgornji znaki veljajo za vsoto, spodnji za razliko.

V simulaciji spodaj (»Adicijski izreki«) nastavi $\alpha = 45^\circ$ in $\beta = 30^\circ$. Opazuj, kako se produkta seštejeta v $\sin 75^\circ$ in da se rezultat ujema s koordinato točke na krožnici. Nato nastavi $\beta$ enako $\alpha$: pod formulami se pokažeta izraza za dvojni kot.

**5. Dvojni kot.** Če je $\beta = \alpha$, iz vsote dobimo **dvojni kot** $2\alpha$:

$$\sin 2\alpha = 2\sin\alpha\cos\alpha$$

$$\cos 2\alpha = \cos^2\alpha - \sin^2\alpha$$

Z zvezo $\sin^2\alpha + \cos^2\alpha = 1$ ima kosinus dvojnega kota še dve obliki. Izbereš tisto, ki vsebuje funkcijo, ki jo poznaš:

$$\cos 2\alpha = 1 - 2\sin^2\alpha = 2\cos^2\alpha - 1$$

Za tangens velja $\tan 2\alpha = \dfrac{2\tan\alpha}{1 - \tan^2\alpha}$.

:::premisli
Za $\alpha = 60^\circ$ je $2\sin\alpha \approx 1{,}732$, $\sin 120^\circ$ pa le $0{,}866$. Zakaj je $\sin 2\alpha$ za ostre kote vedno manjši od $2\sin\alpha$?
---
Ker je $\sin 2\alpha = 2\sin\alpha \cdot \cos\alpha$ in je za ostri kot $0 < \cos\alpha < 1$. Množenje s številom, manjšim od $1$, zmanjša pozitivno vrednost. Enakost bi veljala le pri $\cos\alpha = 1$ ali $\sin\alpha = 0$.
:::

**6. Preoblikovanje izrazov.** Izreki delujejo v obe smeri. Izraz $2\sin x\cos x$ lahko zapišeš krajše kot $\sin 2x$, izraz $\cos^2 x - \sin^2 x$ pa kot $\cos 2x$. Pri poenostavljanju iščeš prav takšne vzorce in jih zamenjaš s krajšim zapisom.

**7. Polovični koti (višja raven).** Ker je $\alpha$ dvojni kot kota $\frac{\alpha}{2}$, iz točke 5 sledi $\cos\alpha = 1 - 2\sin^2\frac{\alpha}{2} = 2\cos^2\frac{\alpha}{2} - 1$. Izrazimo kvadrata:

$$\sin^2\frac{\alpha}{2} = \frac{1 - \cos\alpha}{2}$$

$$\cos^2\frac{\alpha}{2} = \frac{1 + \cos\alpha}{2}$$

Pri korenjenju dobimo $\pm$; predznak določi kvadrant kota $\frac{\alpha}{2}$, ne kota $\alpha$.

**8. Vsota v produkt (višja raven).** Seštejemo izreka za $\sin(u + v)$ in $\sin(u - v)$ in dobimo $\sin(u + v) + \sin(u - v) = 2\sin u\cos v$. Označimo $\alpha = u + v$ in $\beta = u - v$, torej $u = \frac{\alpha + \beta}{2}$ in $v = \frac{\alpha - \beta}{2}$:

$$\sin\alpha + \sin\beta = 2\sin\frac{\alpha + \beta}{2}\cos\frac{\alpha - \beta}{2}$$

Podobno dobimo še:

$$\sin\alpha - \sin\beta = 2\cos\frac{\alpha + \beta}{2}\sin\frac{\alpha - \beta}{2}$$

$$\cos\alpha + \cos\beta = 2\cos\frac{\alpha + \beta}{2}\cos\frac{\alpha - \beta}{2}$$

$$\cos\alpha - \cos\beta = -2\sin\frac{\alpha + \beta}{2}\sin\frac{\alpha - \beta}{2}$$

Tako vsoto razstavimo na produkt (**faktorizacija**), brano nazaj pa produkt na vsoto. Preizkus: $\sin 75^\circ + \sin 15^\circ = 2\sin 45^\circ\cos 30^\circ = \frac{\sqrt{6}}{2} \approx 1{,}225$.

## Rešeni primeri

### Primer 1 (lažji): točna vrednost

Izračunaj točno vrednost $\cos 15^\circ$.

**Podatki:** kot $15^\circ = 45^\circ - 30^\circ$; znane vrednosti $\sin 45^\circ = \cos 45^\circ = \dfrac{\sqrt{2}}{2}$, $\sin 30^\circ = \dfrac{1}{2}$, $\cos 30^\circ = \dfrac{\sqrt{3}}{2}$
**Iščemo:** $\cos 15^\circ$

:::formula
$\cos(\alpha - \beta) = \cos\alpha\cos\beta + \sin\alpha\sin\beta$
:::

**Rešitev:**

1. Kot razstavimo na kota iz tabele: $15^\circ = 45^\circ - 30^\circ$.
2. Vstavimo: $\cos 15^\circ = \dfrac{\sqrt{2}}{2} \cdot \dfrac{\sqrt{3}}{2} + \dfrac{\sqrt{2}}{2} \cdot \dfrac{1}{2}$. Pri razliki je pri kosinusu plus.
3. Zmnožimo: $\cos 15^\circ = \dfrac{\sqrt{6}}{4} + \dfrac{\sqrt{2}}{4} = \dfrac{\sqrt{6} + \sqrt{2}}{4}$.
4. Preverba s kalkulatorjem: $\dfrac{\sqrt{6} + \sqrt{2}}{4} \approx 0{,}966$, kar je enako $\cos 15^\circ$.
5. Odgovor: $\cos 15^\circ = \dfrac{\sqrt{6} + \sqrt{2}}{4} \approx 0{,}966$. Je enak $\sin 75^\circ$ iz uganke, saj se kota dopolnjujeta do $90^\circ$ in velja $\cos x = \sin(90^\circ - x)$.

### Primer 2: dvojni kot

Za kot $\alpha$ v drugem kvadrantu ($90^\circ < \alpha < 180^\circ$) velja $\sin\alpha = \dfrac{3}{5}$. Izračunaj $\sin 2\alpha$ in $\cos 2\alpha$.

**Podatki:** $\sin\alpha = \dfrac{3}{5}$, $90^\circ < \alpha < 180^\circ$
**Iščemo:** $\sin 2\alpha$, $\cos 2\alpha$

:::formula
$\sin 2\alpha = 2\sin\alpha\cos\alpha$, $\quad \cos 2\alpha = 1 - 2\sin^2\alpha$, $\quad \cos\alpha = \pm\sqrt{1 - \sin^2\alpha}$
:::

**Rešitev:**

1. Najprej kosinus: $\cos^2\alpha = 1 - \dfrac{9}{25} = \dfrac{16}{25}$, torej $|\cos\alpha| = \dfrac{4}{5}$.
2. V drugem kvadrantu je kosinus negativen, zato $\cos\alpha = -\dfrac{4}{5}$.
3. $\sin 2\alpha = 2 \cdot \dfrac{3}{5} \cdot \left(-\dfrac{4}{5}\right) = -\dfrac{24}{25} = -0{,}96$.
4. Za $\cos 2\alpha$ vzamemo obliko s sinusom, ker je sinus dan: $\cos 2\alpha = 1 - 2 \cdot \dfrac{9}{25} = \dfrac{7}{25} = 0{,}28$.
5. Preverba: $\sin^2 2\alpha + \cos^2 2\alpha = \dfrac{576}{625} + \dfrac{49}{625} = 1$. ✓
6. Odgovor: $\sin 2\alpha = -0{,}96$ in $\cos 2\alpha = 0{,}28$. Kot $2\alpha$ leži v četrtem kvadrantu.

### Primer 3 (težji): krožnik v mikrovalovni pečici

Skodelica stoji na vrtljivem krožniku mikrovalovne pečice, $12\,\text{cm}$ od središča. Središče je izhodišče koordinatnega sistema. Na začetku je skodelica v točki $(9{,}6\,\text{cm};\ 7{,}2\,\text{cm})$. Krožnik se zavrti za $30^\circ$ v pozitivni smeri. Kje je skodelica zdaj?

**Podatki:** polmer $r = 12\,\text{cm}$, začetna lega $x_0 = 9{,}6\,\text{cm}$, $y_0 = 7{,}2\,\text{cm}$, zasuk $\beta = 30^\circ$
**Iščemo:** novi koordinati $x$ in $y$

:::formula
Točka na krožnici s polmerom $r$ pri kotu $\varphi$: $(r\cos\varphi,\ r\sin\varphi)$. Po zasuku je kot $\alpha + \beta$, zato

$x = r(\cos\alpha\cos\beta - \sin\alpha\sin\beta)$

$y = r(\sin\alpha\cos\beta + \cos\alpha\sin\beta)$
:::

**Rešitev:**

1. Kota $\alpha$ ne potrebujemo, le njegov sinus in kosinus. Koordinati delimo s polmerom: $\cos\alpha = \dfrac{9{,}6}{12} = 0{,}8$, $\sin\alpha = \dfrac{7{,}2}{12} = 0{,}6$.
2. Kosinus vsote: $\cos(\alpha + 30^\circ) = 0{,}8 \cdot \dfrac{\sqrt{3}}{2} - 0{,}6 \cdot \dfrac{1}{2} \approx 0{,}6928 - 0{,}3 = 0{,}3928$.
3. Sinus vsote: $\sin(\alpha + 30^\circ) = 0{,}6 \cdot \dfrac{\sqrt{3}}{2} + 0{,}8 \cdot \dfrac{1}{2} \approx 0{,}5196 + 0{,}4 = 0{,}9196$.
4. Pomnožimo s polmerom: $x \approx 12\,\text{cm} \cdot 0{,}3928 \approx 4{,}71\,\text{cm}$, $y \approx 12\,\text{cm} \cdot 0{,}9196 \approx 11{,}04\,\text{cm}$.
5. Preverba: razdalja od središča mora ostati $12\,\text{cm}$. Res je $\sqrt{4{,}71^2 + 11{,}04^2} \approx 12{,}0$.
6. Odgovor: skodelica je po zasuku v točki približno $(4{,}71\,\text{cm};\ 11{,}04\,\text{cm})$.

### Primer 4 – zdaj ti: poenostavi izraz

Poenostavi izraz $\dfrac{\sin 2\alpha}{1 + \cos 2\alpha}$ (za kote, pri katerih imenovalec ni $0$).

**Podatki:** izraz $\dfrac{\sin 2\alpha}{1 + \cos 2\alpha}$
**Iščemo:** krajši zapis izraza

:::formula
$\sin 2\alpha = 2\sin\alpha\cos\alpha$, $\quad \cos 2\alpha = 2\cos^2\alpha - 1$
:::

**Rešitev:**

1. V imenovalcu izberemo obliko $2\cos^2\alpha - 1$, da se enici izničita: $1 + \cos 2\alpha = 1 + 2\cos^2\alpha - 1 = 2\cos^2\alpha$.
2. Števec zapišemo kot $2\sin\alpha\cos\alpha$.
3. Okrajšaj ulomek sam, nato preveri:

:::premisli
Kaj ostane od $\dfrac{2\sin\alpha\cos\alpha}{2\cos^2\alpha}$?
---
Krajšamo $2\cos\alpha$ in ostane $\dfrac{\sin\alpha}{\cos\alpha} = \tan\alpha$. Preizkus z $\alpha = 30^\circ$: $\dfrac{\sin 60^\circ}{1 + \cos 60^\circ} \approx \dfrac{0{,}866}{1{,}5} \approx 0{,}577 \approx \tan 30^\circ$.
:::

### Primer 5 (višja raven): polovični kot

Za kot $\alpha$, $180^\circ < \alpha < 270^\circ$, velja $\cos\alpha = -\dfrac{7}{25}$. Izračunaj $\sin\dfrac{\alpha}{2}$ in $\cos\dfrac{\alpha}{2}$.

**Podatki:** $\cos\alpha = -\dfrac{7}{25}$, $180^\circ < \alpha < 270^\circ$
**Iščemo:** $\sin\dfrac{\alpha}{2}$, $\cos\dfrac{\alpha}{2}$

:::formula
$\sin^2\dfrac{\alpha}{2} = \dfrac{1 - \cos\alpha}{2}$, $\quad \cos^2\dfrac{\alpha}{2} = \dfrac{1 + \cos\alpha}{2}$
:::

**Rešitev:**

1. Iz $180^\circ < \alpha < 270^\circ$ sledi $90^\circ < \dfrac{\alpha}{2} < 135^\circ$. V drugem kvadrantu je sinus pozitiven, kosinus negativen.
2. $\sin^2\dfrac{\alpha}{2} = \dfrac{1 + \frac{7}{25}}{2} = \dfrac{16}{25}$, zato $\sin\dfrac{\alpha}{2} = \dfrac{4}{5}$.
3. $\cos^2\dfrac{\alpha}{2} = \dfrac{1 - \frac{7}{25}}{2} = \dfrac{9}{25}$, zato $\cos\dfrac{\alpha}{2} = -\dfrac{3}{5}$.
4. Preverba: $\cos^2\dfrac{\alpha}{2} - \sin^2\dfrac{\alpha}{2} = \dfrac{9}{25} - \dfrac{16}{25} = -\dfrac{7}{25}$. ✓
5. Odgovor: $\sin\dfrac{\alpha}{2} = 0{,}8$ in $\cos\dfrac{\alpha}{2} = -0{,}6$.

## Pogoste napake

- **»Sinus vsote je vsota sinusov.«** Zapis $\sin(\alpha + \beta) = \sin\alpha + \sin\beta$ je videti kot razčlenjevanje oklepaja. Sinus pa ni množenje s številom, zato oklepaja ne smeš »razčleniti«. Že $\sin 45^\circ + \sin 30^\circ > 1$ pokaže, da je to nemogoče. Uporabi križni izraz.
- **Napačen predznak pri kosinusu.** Kdor si zapomni, da je pri sinusu vsote plus, rad napiše plus tudi pri kosinusu. Pri kosinusu je predznak ravno obrnjen: pri vsoti minus, pri razliki plus. Preveri s $\cos(30^\circ + 60^\circ) = 0$.
- **$\sin 2\alpha = 2\sin\alpha$.** Dvojka pred kotom ni dvojka pred funkcijo. Pravilno je $2\sin\alpha\cos\alpha$, kar je za ostre kote vedno manj kot $2\sin\alpha$.
- **$\cos 2\alpha = \cos^2\alpha + \sin^2\alpha$.** Ta izraz je vedno $1$, zato ne more biti $\cos 2\alpha$. Med kvadratoma je minus.
- **Predznak pozabljen pri korenjenju.** Iz $\sin\alpha$ dobiš $|\cos\alpha|$, predznak pa določi kvadrant. V Primeru 2 bi s $\cos\alpha = +\frac{4}{5}$ dobil $\sin 2\alpha = +0{,}96$, kar je napačno.

## Povzetek

**Adicijski izreki:**

$$\sin(\alpha \pm \beta) = \sin\alpha\cos\beta \pm \cos\alpha\sin\beta$$

$$\cos(\alpha \pm \beta) = \cos\alpha\cos\beta \mp \sin\alpha\sin\beta$$

$$\tan(\alpha \pm \beta) = \dfrac{\tan\alpha \pm \tan\beta}{1 \mp \tan\alpha\tan\beta}$$

- Pri kosinusu se predznak obrne ($\mp$).
- Izreki veljajo v obe smeri: z njimi razstaviš kot ali pa izraz zložiš v krajši zapis.
- **Pazi:** $\sin(\alpha + \beta) \neq \sin\alpha + \sin\beta$ in $\sin 2\alpha \neq 2\sin\alpha$.

**Dvojni kot:**

$$\sin 2\alpha = 2\sin\alpha\cos\alpha$$

$$\cos 2\alpha = \cos^2\alpha - \sin^2\alpha$$

$$\cos 2\alpha = 1 - 2\sin^2\alpha = 2\cos^2\alpha - 1$$

**Polovični kot** (višja raven):

$$\sin^2\frac{\alpha}{2} = \frac{1 - \cos\alpha}{2}$$

$$\cos^2\frac{\alpha}{2} = \frac{1 + \cos\alpha}{2}$$

- Predznak določiš po kvadrantu kota $\frac{\alpha}{2}$.

**Vsota v produkt** (višja raven):

$$\sin\alpha + \sin\beta = 2\sin\frac{\alpha + \beta}{2}\cos\frac{\alpha - \beta}{2}$$

- Podobno za ostale tri.

## Ponovitev

**Formule**
- $\sin(\alpha \pm \beta) = \sin\alpha\cos\beta \pm \cos\alpha\sin\beta$ (priloga)
- $\cos(\alpha \pm \beta) = \cos\alpha\cos\beta \mp \sin\alpha\sin\beta$ (priloga)
- $\tan(\alpha \pm \beta) = \frac{\tan\alpha \pm \tan\beta}{1 \mp \tan\alpha\tan\beta}$ (priloga)
- $\sin 2\alpha = 2\sin\alpha\cos\alpha$ (na pamet)
- $\cos 2\alpha = \cos^2\alpha - \sin^2\alpha$ (na pamet)
- (višja raven) $\sin^2\frac{\alpha}{2} = \frac{1 - \cos\alpha}{2}$, $\cos^2\frac{\alpha}{2} = \frac{1 + \cos\alpha}{2}$ (priloga)

**Postopek**
1. Kot razstavi na znana kota, na primer $75^\circ = 45^\circ + 30^\circ$.
2. Manjkajočo funkcijo izračunaj iz $\sin^2\alpha + \cos^2\alpha = 1$.
3. Predznak korena določi po kvadrantu kota.
4. Vstavi v pravi izrek in poenostavi.
5. Preveri s preprostim kotom ali z računalom.

**Pazi na**
- $\sin(\alpha + \beta) \ne \sin\alpha + \sin\beta$: uporabi križni izraz.
- Pri kosinusu se predznak obrne: pri vsoti minus, pri razliki plus.
- $\sin 2\alpha = 2\sin\alpha\cos\alpha$, ne $2\sin\alpha$.

## Za maturo

### Naloga 1: kratka naloga, 3 točke, pola 1 (brez računala)

Brez uporabe računala izračunajte natančno vrednost $\tan 75^\circ$. Rezultat zapišite brez korena v imenovalcu.

**Rešitev:**

1. Kot razstavimo na kota iz tabele: $75^\circ = 45^\circ + 30^\circ$, kjer je $\tan 45^\circ = 1$ in $\tan 30^\circ = \frac{\sqrt3}{3}$.
2. Adicijski izrek za tangens: $\tan 75^\circ = \dfrac{1 + \frac{\sqrt3}{3}}{1 - 1 \cdot \frac{\sqrt3}{3}} = \dfrac{3 + \sqrt3}{3 - \sqrt3}$, ko števec in imenovalec pomnožimo s $3$.
3. Imenovalec racionaliziramo z razširitvijo s $3 + \sqrt3$: $\dfrac{(3 + \sqrt3)^2}{(3 - \sqrt3)(3 + \sqrt3)} = \dfrac{9 + 6\sqrt3 + 3}{9 - 3} = \dfrac{12 + 6\sqrt3}{6} = 2 + \sqrt3$.
4. Odgovor: $\tan 75^\circ = 2 + \sqrt3$.

**Točkovanje:** 1 točka za razstavitev $75^\circ = 45^\circ + 30^\circ$ in pravilno zapisan adicijski izrek za tangens, 1 točka za vstavljene vrednosti $\tan 45^\circ = 1$ in $\tan 30^\circ = \frac{\sqrt3}{3}$, 1 točka za racionaliziran rezultat $2 + \sqrt3$.

### Naloga 2: krajša strukturirana naloga, 8 točk, pola 1 (brez računala)

Kota $\alpha$ in $\beta$ sta ostra. Velja $\cos\alpha = \frac{7}{25}$ in $\tan\beta = \frac43$.

a) Izračunajte $\sin\alpha$, $\sin\beta$ in $\cos\beta$. (2 točki)
b) Izračunajte $\sin(\alpha + \beta)$ in $\cos(\alpha + \beta)$. (2 točki)
c) Utemeljite, ali je kot $\alpha + \beta$ oster ali top. (1 točka)
d) Izračunajte $\sin 2\beta$ in $\cos 2\beta$ ter pokažite, da je $\alpha + 2\beta = 180^\circ$. (3 točke)

**Rešitev:**

1. a) $\sin^2\alpha = 1 - \frac{49}{625} = \frac{576}{625}$. Kot $\alpha$ je oster, zato je $\sin\alpha = \frac{24}{25}$.
2. a) Iz pogoja $\tan\beta = \frac43$ dobimo enačbo $\sin\beta = \frac43\cos\beta$. Vstavimo v $\sin^2\beta + \cos^2\beta = 1$: $\frac{16}{9}\cos^2\beta + \cos^2\beta = \frac{25}{9}\cos^2\beta = 1$, torej $\cos^2\beta = \frac{9}{25}$. Kot $\beta$ je oster, zato je $\cos\beta = \frac35$ in $\sin\beta = \frac43 \cdot \frac35 = \frac45$.
3. b) $\sin(\alpha + \beta) = \frac{24}{25} \cdot \frac35 + \frac{7}{25} \cdot \frac45 = \frac{72 + 28}{125} = \frac{100}{125} = \frac45$.
4. b) $\cos(\alpha + \beta) = \frac{7}{25} \cdot \frac35 - \frac{24}{25} \cdot \frac45 = \frac{21 - 96}{125} = -\frac{75}{125} = -\frac35$.
5. c) Vsota dveh ostrih kotov leži med $0^\circ$ in $180^\circ$. Na tem intervalu je kosinus negativen samo pri topih kotih, zato je $\alpha + \beta$ topi kot.
6. d) $\sin 2\beta = 2 \cdot \frac45 \cdot \frac35 = \frac{24}{25}$ in $\cos 2\beta = \cos^2\beta - \sin^2\beta = \frac{9}{25} - \frac{16}{25} = -\frac{7}{25}$.
7. d) Po adicijskem izreku: $\cos(\alpha + 2\beta) = \cos\alpha\cos 2\beta - \sin\alpha\sin 2\beta = \frac{7}{25} \cdot \left(-\frac{7}{25}\right) - \frac{24}{25} \cdot \frac{24}{25} = -\frac{49 + 576}{625} = -1$.
8. d) Ker je $0^\circ < \alpha < 90^\circ$ in $0^\circ < 2\beta < 180^\circ$, je $0^\circ < \alpha + 2\beta < 270^\circ$. Na tem intervalu ima kosinus vrednost $-1$ samo pri $180^\circ$, zato je $\alpha + 2\beta = 180^\circ$.
9. Odgovor: a) $\sin\alpha = \frac{24}{25}$, $\sin\beta = \frac45$, $\cos\beta = \frac35$; b) $\sin(\alpha + \beta) = \frac45$, $\cos(\alpha + \beta) = -\frac35$; c) kot $\alpha + \beta$ je top; d) $\sin 2\beta = \frac{24}{25}$, $\cos 2\beta = -\frac{7}{25}$ in $\alpha + 2\beta = 180^\circ$.

**Točkovanje:** a) 1 točka za $\sin\alpha = \frac{24}{25}$, 1 točka za $\cos\beta = \frac35$ in $\sin\beta = \frac45$; b) 1 točka za $\sin(\alpha + \beta) = \frac45$, 1 točka za $\cos(\alpha + \beta) = -\frac35$; c) 1 točka za sklep, da je kot top, z utemeljitvijo z negativnim kosinusom; d) 1 točka za $\sin 2\beta$ in $\cos 2\beta$, 1 točka za $\cos(\alpha + 2\beta) = -1$ (ali enakovreden izračun), 1 točka za sklep z utemeljitvijo, v katerem intervalu leži $\alpha + 2\beta$.

### Naloga 3 (višja raven): strukturirana naloga, 10 točk, pola 1 (brez računala)

Dan je izraz $E(\alpha) = \sin 3\alpha - \sin\alpha$.

a) Izraz $E(\alpha)$ zapišite kot produkt. (2 točki)
b) Določite vse kote $\alpha \in [0^\circ, 180^\circ]$, za katere je $E(\alpha) = 0$. (3 točke)
c) S formulo za polovični kot izračunajte natančno vrednost $\sin 22{,}5^\circ$, nato še natančno vrednost $E(22{,}5^\circ)$. (3 točke)
d) Pokažite, da za vsak kot $\alpha$ velja $E(\alpha) = 2\sin\alpha - 4\sin^3\alpha$. (2 točki)

**Rešitev:**

1. a) Uporabimo razčlenitev razlike sinusov v produkt: $\sin 3\alpha - \sin\alpha = 2\cos\frac{3\alpha + \alpha}{2}\sin\frac{3\alpha - \alpha}{2}$.
2. a) Torej je $E(\alpha) = 2\cos 2\alpha\sin\alpha$.
3. b) Produkt je enak $0$, kadar je $\sin\alpha = 0$ ali $\cos 2\alpha = 0$.
4. b) Na intervalu $[0^\circ, 180^\circ]$ je $\sin\alpha = 0$ pri $\alpha = 0^\circ$ in $\alpha = 180^\circ$.
5. b) Za $\alpha \in [0^\circ, 180^\circ]$ je $2\alpha \in [0^\circ, 360^\circ]$. Kosinus je tam enak $0$ pri $2\alpha = 90^\circ$ in $2\alpha = 270^\circ$, torej pri $\alpha = 45^\circ$ in $\alpha = 135^\circ$.
6. c) Ker je $22{,}5^\circ = \frac{45^\circ}{2}$, velja $\sin^2 22{,}5^\circ = \dfrac{1 - \cos 45^\circ}{2} = \dfrac{1 - \frac{\sqrt2}{2}}{2} = \dfrac{2 - \sqrt2}{4}$.
7. c) Kot $22{,}5^\circ$ leži v I. kvadrantu, zato je sinus pozitiven: $\sin 22{,}5^\circ = \dfrac{\sqrt{2 - \sqrt2}}{2}$.
8. c) Iz zapisa v a): $E(22{,}5^\circ) = 2\cos 45^\circ \sin 22{,}5^\circ = 2 \cdot \dfrac{\sqrt2}{2} \cdot \dfrac{\sqrt{2 - \sqrt2}}{2} = \dfrac{\sqrt{2(2 - \sqrt2)}}{2} = \dfrac{\sqrt{4 - 2\sqrt2}}{2}$.
9. d) V produkt iz a) vstavimo $\cos 2\alpha = 1 - 2\sin^2\alpha$: $E(\alpha) = 2\sin\alpha\,(1 - 2\sin^2\alpha) = 2\sin\alpha - 4\sin^3\alpha$.
10. Odgovor: a) $E(\alpha) = 2\cos 2\alpha\sin\alpha$; b) $\alpha \in \{0^\circ, 45^\circ, 135^\circ, 180^\circ\}$; c) $\sin 22{,}5^\circ = \frac{\sqrt{2 - \sqrt2}}{2}$, $E(22{,}5^\circ) = \frac{\sqrt{4 - 2\sqrt2}}{2}$; d) enakost velja.

**Točkovanje:** a) 1 točka za uporabo formule za razliko sinusov; 1 točka za $E(\alpha) = 2\cos 2\alpha\sin\alpha$. b) 1 točka za pogoj $\sin\alpha = 0$ ali $\cos 2\alpha = 0$; 1 točka za $0^\circ$ in $180^\circ$; 1 točka za $45^\circ$ in $135^\circ$. c) 1 točka za vstavitev v formulo za polovični kot; 1 točka za $\sin 22{,}5^\circ = \frac{\sqrt{2 - \sqrt2}}{2}$ z utemeljenim predznakom; 1 točka za $E(22{,}5^\circ) = \frac{\sqrt{4 - 2\sqrt2}}{2}$ (ali enakovreden zapis). d) 1 točka za uporabo $\cos 2\alpha = 1 - 2\sin^2\alpha$; 1 točka za končni zapis.

### Ustno vprašanje 1

:::premisli
Povej adicijska izreka za sinus in kosinus vsote dveh kotov ter iz njiju izpelji izreka za razliko kotov.
---
Za poljubna kota velja $\sin(\alpha + \beta) = \sin\alpha\cos\beta + \cos\alpha\sin\beta$ in $\cos(\alpha + \beta) = \cos\alpha\cos\beta - \sin\alpha\sin\beta$. Razliko zapišemo kot vsoto $\alpha - \beta = \alpha + (-\beta)$. Točka na enotski krožnici za kot $-\beta$ je zrcalna slika točke za kot $\beta$ čez os $x$, zato je $\cos(-\beta) = \cos\beta$ in $\sin(-\beta) = -\sin\beta$. Ko to vstavimo v izreka za vsoto, dobimo $\sin(\alpha - \beta) = \sin\alpha\cos\beta - \cos\alpha\sin\beta$ in $\cos(\alpha - \beta) = \cos\alpha\cos\beta + \sin\alpha\sin\beta$.
:::

### Ustno vprašanje 2

:::premisli
Izpelji formuli za sinus in kosinus dvojnega kota ter zapiši še drugi dve obliki kosinusa dvojnega kota.
---
Dvojni kot je vsota $2\alpha = \alpha + \alpha$, zato v adicijska izreka vstavimo $\beta = \alpha$. Iz izreka za sinus vsote dobimo $\sin 2\alpha = \sin\alpha\cos\alpha + \cos\alpha\sin\alpha = 2\sin\alpha\cos\alpha$. Iz izreka za kosinus vsote dobimo $\cos 2\alpha = \cos^2\alpha - \sin^2\alpha$. Z zvezo $\sin^2\alpha + \cos^2\alpha = 1$ nadomestimo enega od kvadratov in dobimo še $\cos 2\alpha = 1 - 2\sin^2\alpha$ in $\cos 2\alpha = 2\cos^2\alpha - 1$.
:::

### Ustno vprašanje 3

:::premisli
(višja raven) Izpelji formulo, s katero vsoto $\sin\alpha + \sin\beta$ zapišemo kot produkt.
---
Zapišemo adicijska izreka $\sin(u + v) = \sin u\cos v + \cos u\sin v$ in $\sin(u - v) = \sin u\cos v - \cos u\sin v$. Ko ju seštejemo, se člena s $\cos u\sin v$ izničita, zato je $\sin(u + v) + \sin(u - v) = 2\sin u\cos v$. Označimo $\alpha = u + v$ in $\beta = u - v$; od tod je $u = \frac{\alpha + \beta}{2}$ in $v = \frac{\alpha - \beta}{2}$. Tako dobimo $\sin\alpha + \sin\beta = 2\sin\frac{\alpha + \beta}{2}\cos\frac{\alpha - \beta}{2}$.
:::

## Drugače: Korak za korakom s številkami

Izračunajmo $\sin 105^\circ$ brez kalkulatorja.

1. Razstavi kot na kota iz tabele: $105^\circ = 60^\circ + 45^\circ$.
2. Izpiši vrednosti: $\sin 60^\circ = \frac{\sqrt{3}}{2}$, $\cos 60^\circ = \frac{1}{2}$, $\sin 45^\circ = \cos 45^\circ = \frac{\sqrt{2}}{2}$.
3. Izberi izrek: vsota, sinus, torej »sin-kos plus kos-sin«.
4. Vstavi: $\frac{\sqrt{3}}{2} \cdot \frac{\sqrt{2}}{2} + \frac{1}{2} \cdot \frac{\sqrt{2}}{2} = \frac{\sqrt{6} + \sqrt{2}}{4}$.
5. Preveri smiselnost: $\frac{\sqrt{6} + \sqrt{2}}{4} \approx 0{,}966$. To je enako kot $\sin 75^\circ$, kar se ujema, saj je $\sin(180^\circ - x) = \sin x$.

Še preizkus treh oblik za $\cos 2\alpha$ pri $\alpha = 30^\circ$, kjer mora priti $\cos 60^\circ = 0{,}5$:

- $\cos^2 30^\circ - \sin^2 30^\circ = 0{,}75 - 0{,}25 = 0{,}5$
- $1 - 2\sin^2 30^\circ = 1 - 0{,}5 = 0{,}5$
- $2\cos^2 30^\circ - 1 = 1{,}5 - 1 = 0{,}5$

## Drugače: Kot zgodba

Slaščičarka Tina okrasi torto na vrtljivem podstavku. Na rob torte postavi jagodo in podstavek zavrti za kot $\alpha$. Jagoda je zdaj »$\cos\alpha$ v desno in $\sin\alpha$ navzgor« od središča (če je polmer torte $1$).

Nato podstavek zavrti še za $\beta$. Vajenec Luka pravi: »Višina je zdaj $\sin\alpha + \sin\beta$.« Tina se nasmehne: »Potem bi jagoda pri dveh zasukih za $60^\circ$ zletela s torte, na višino $1{,}73$.«

Tina razloži drugače. Premik jagode razdeli na dva dela: »desni del« $\cos\alpha$ in »zgornji del« $\sin\alpha$. Ob drugem zasuku se zavrtita oba dela. Desni del se nagne navzgor in prispeva k višini $\cos\alpha \cdot \sin\beta$. Zgornji del se nagne in od njegove višine ostane $\sin\alpha \cdot \cos\beta$. Skupaj:

višina $= \sin\alpha\cos\beta + \cos\alpha\sin\beta$.

Luka preveri z $\alpha = \beta = 60^\circ$: $2 \cdot \frac{\sqrt{3}}{2} \cdot \frac{1}{2} = \frac{\sqrt{3}}{2} = \sin 120^\circ \approx 0{,}866$. Jagoda ostane na torti.

## Preveri se

? Katera enakost velja za vse kote $\alpha$ in $\beta$?
- $\sin(\alpha + \beta) = \sin\alpha + \sin\beta$
~ Sinus ni množenje s številom, oklepaja ne smeš razčleniti. Za $45^\circ$ in $30^\circ$ bi dobil več kot $1$.
+ $\cos(\alpha + \beta) = \cos\alpha\cos\beta - \sin\alpha\sin\beta$
- $\cos(\alpha - \beta) = \cos\alpha\cos\beta - \sin\alpha\sin\beta$
~ Pri kosinusu se predznak obrne: pri razliki je plus. Preveri z $\alpha = \beta$: dobiti moraš $\cos 0^\circ = 1$.
- $\sin 2\alpha = 2\sin\alpha$
~ Dvojka pred kotom ni dvojka pred funkcijo: $\sin 2\alpha = 2\sin\alpha\cos\alpha$.
> Pri kosinusu vsote ostaneta skupaj enaki funkciji, med členoma je minus. Preizkus: $\cos(30^\circ + 60^\circ) = 0$.

? (brez računala) Za kot $\alpha$ velja $\sin\alpha = 0{,}6$ in $\cos\alpha = 0{,}8$. Koliko je $\sin 2\alpha$? Vpiši decimalno število.
= 0,96 | 0,001
~ 1,2 | To je $2\sin\alpha$. Pozabil si na faktor $\cos\alpha$.
~ 0,48 | To je le $\sin\alpha\cos\alpha$, manjka dvojka.
~ 0,28 | To je $\cos 2\alpha = 0{,}64 - 0{,}36$, ne sinus dvojnega kota.
> $\sin 2\alpha = 2 \cdot 0{,}6 \cdot 0{,}8 = 0{,}96$.

? Nina računa $\cos 75^\circ$. (1) $75^\circ = 45^\circ + 30^\circ$. (2) $\cos 75^\circ = \cos 45^\circ\cos 30^\circ + \sin 45^\circ\sin 30^\circ$. (3) Rezultat: $\dfrac{\sqrt{6} + \sqrt{2}}{4} \approx 0{,}966$. Kje je napaka?
- V koraku 1.
~ Razstavitev je pravilna, $45^\circ + 30^\circ$ je res $75^\circ$.
+ V koraku 2.
- V koraku 3.
~ Račun v koraku 3 je pravilen za izraz iz koraka 2. Napaka je nastala prej.
- Nikjer, rešitev je pravilna.
~ Kosinus pada, zato mora biti $\cos 75^\circ$ manjši od $\cos 60^\circ = 0{,}5$. Rezultat $0{,}966$ je prevelik.
> Pri kosinusu vsote je minus: $\cos 75^\circ = \dfrac{\sqrt{6} - \sqrt{2}}{4} \approx 0{,}259$.

? Primerjaj $\sin 2\alpha$ in $2\sin\alpha$ za ostri kot $\alpha$ ($0^\circ < \alpha < 90^\circ$).
+ $\sin 2\alpha$ je vedno manjši.
- Sta enaka.
~ To bi veljalo, če bi bil $\sin 2\alpha = 2\sin\alpha$. Pravilno je $2\sin\alpha\cos\alpha$.
- $\sin 2\alpha$ je vedno večji.
~ Faktor $\cos\alpha$ je za ostri kot manjši od $1$, zato produkt zmanjša.
- Odvisno od kota: včasih je večji eden, včasih drugi.
~ Za vse ostre kote velja $0 < \cos\alpha < 1$, zato je odnos vedno enak.
> $\sin 2\alpha = 2\sin\alpha \cdot \cos\alpha$ in $0 < \cos\alpha < 1$, zato je $\sin 2\alpha < 2\sin\alpha$.

? Skodelica je na krožniku mikrovalovne pečice v točki $(10\,\text{cm};\ 0)$. Krožnik se zavrti za $45^\circ$ in nato še za $30^\circ$ v pozitivni smeri. Kolikšna je zdaj koordinata $y$ skodelice? Vpiši jo v centimetrih, zaokroženo na dve decimalki.
= 9,66 cm | 0,01
~ 12,07 | To je $10\,\text{cm} \cdot (\sin 45^\circ + \sin 30^\circ)$. Koordinata $y$ bi bila večja od razdalje skodelice od središča ($10\,\text{cm}$), kar ni mogoče.
~ 2,59 | To je $10\,\text{cm} \cdot \sin 15^\circ$. Kota zasukov se seštejeta, ne odštejeta.
> Skupni zasuk je $75^\circ$, zato $y = 10\,\text{cm} \cdot \sin 75^\circ = 10\,\text{cm} \cdot \dfrac{\sqrt{6} + \sqrt{2}}{4} \approx 9{,}66\,\text{cm}$.

<<RACUN
enako: sin(a/2)^2 | (1-cos(a))/2
enako: cos(a/2)^2 | (1+cos(a))/2
enako: sin(a)+sin(b) | 2*sin((a+b)/2)*cos((a-b)/2)
enako: sin(a)-sin(b) | 2*cos((a+b)/2)*sin((a-b)/2)
enako: cos(a)+cos(b) | 2*cos((a+b)/2)*cos((a-b)/2)
enako: cos(a)-cos(b) | -2*sin((a+b)/2)*sin((a-b)/2)
vrednost: sin(75°)+sin(15°) | 1.225
vrednost: sin(pi-atan(4/3)) | 0.8
vrednost: cos(pi-atan(4/3)) | -0.6
vrednost: cos(2*(pi-atan(4/3))) | -0.28
vrednost: tan(75°) | 2+sqrt(3)
vrednost: (1+sqrt(3)/3)/(1-sqrt(3)/3) | 2+sqrt(3)
vrednost: (3+sqrt(3))^2/((3-sqrt(3))*(3+sqrt(3))) | 2+sqrt(3)
vrednost: sin(acos(7/25)) | 24/25
vrednost: cos(atan(4/3)) | 3/5
vrednost: sin(atan(4/3)) | 4/5
vrednost: sin(acos(7/25)+atan(4/3)) | 4/5
vrednost: cos(acos(7/25)+atan(4/3)) | -3/5
vrednost: sin(2*atan(4/3)) | 24/25
vrednost: cos(2*atan(4/3)) | -7/25
vrednost: (7/25)*(-7/25)-(24/25)*(24/25) | -1
vrednost: (acos(7/25)+2*atan(4/3))*180/pi | 180
enako: sin(3*a)-sin(a) | 2*cos(2*a)*sin(a)
enako: sin(3*a)-sin(a) | 2*sin(a)-4*sin(a)^3
vrednost: sin(22.5°) | sqrt(2-sqrt(2))/2
vrednost: sin(3*22.5°)-sin(22.5°) | sqrt(4-2*sqrt(2))/2
vrednost: sin(3*45°)-sin(45°) | 0
vrednost: sin(3*135°)-sin(135°) | 0
>>

:::simboli
\alpha | prvi kot (začetni kot) | |
\beta | drugi kot (zasuk) | |
r | polmer krožnika (razdalja skodelice od središča) | | cm
\varphi | kot točke na krožnici | |
x | koordinata $x$ skodelice po zasuku | x = r\cos(\alpha + \beta) | cm | v izrazih, kot je $\sin 2x$, je $x$ kot
y | koordinata $y$ skodelice po zasuku | y = r\sin(\alpha + \beta) | cm
u | pomožni kot (polovica vsote) | u = \frac{\alpha + \beta}{2} |
v | pomožni kot (polovica razlike) | v = \frac{\alpha - \beta}{2} |
E | izraz v Nalogi 3 za maturo | E(\alpha) = \sin 3\alpha - \sin\alpha |
:::
