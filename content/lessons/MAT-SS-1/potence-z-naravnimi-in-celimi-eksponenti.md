---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Na teniškem turnirju na izpadanje začne $128$ igralcev. Po vsakem krogu ostane polovica: $64$, $32$, … v finalu $2$, na koncu en zmagovalec. Koliko krogov odigrajo? Ker je $128 = 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2$, je krogov sedem, za vsako dvojko eden.

Druga igra: igralno kocko vržeš trikrat zapored. Vsak met ima $6$ izidov, zato je vseh možnih zaporedij $6 \cdot 6 \cdot 6 = 216$.

Situaciji sta videti različni, saj se v prvi število igralcev manjša, v drugi število izidov raste. Obe pa skrivata isto: zmnožek enakih faktorjev. Tak zmnožek zapišemo krajše kot **potenco**. S potencami zapišemo tudi zelo velika in zelo majhna števila, na primer razdaljo do Sonca $1{,}5 \cdot 10^{11}\,\text{m}$ in premer atoma približno $10^{-10}\,\text{m}$.

## Razlaga

Vsako pravilo spodaj najprej preizkusimo na enem konkretnem računu, šele nato ga zapišemo splošno.

**1. Potenca z naravnim eksponentom.** Na turnirju smo sedem enakih faktorjev $2$ zapisali krajše kot $2^7 = 128$, pri kocki pa $6^3 = 216$. Enako zapišemo zmnožek poljubno mnogo enakih faktorjev:

$$a^n = \underbrace{a \cdot a \cdot \ldots \cdot a}_{n\ \text{faktorjev}}$$

Število $a$ je **osnova**, naravno število $n$ je **eksponent**, rezultat pa je **vrednost potence**. Beremo »$a$ na $n$«. Posebej velja $a^1 = a$. Primeri: $2^5 = 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 = 32$, $\left(\dfrac{2}{3}\right)^3 = \dfrac{2}{3} \cdot \dfrac{2}{3} \cdot \dfrac{2}{3} = \dfrac{8}{27}$ in $0{,}1^2 = 0{,}1 \cdot 0{,}1 = 0{,}01$.

**2. Predznak potence.** Predznak vrednosti potence določita osnova in eksponent:

- pozitivna osnova, poljuben eksponent: potenca je pozitivna, npr. $2^3 = 8$;
- negativna osnova, sod eksponent: potenca je pozitivna, npr. $(-2)^4 = 16$;
- negativna osnova, lih eksponent: potenca je negativna, npr. $(-2)^3 = -8$.

Pazi na oklepaje. Pri $(-2)^4$ je osnova $-2$ in rezultat je $16$. Pri $-2^4$ potenciramo samo število $2$, minus pa je predznak rezultata: $-2^4 = -(2^4) = -16$. Vrstni red računskih operacij je: oklepaji, potenciranje, množenje in deljenje, nazadnje seštevanje in odštevanje. Na primer $3 + 2 \cdot 4^2 = 3 + 2 \cdot 16 = 35$.

:::premisli
Koliko sta $(-1)^{2025}$ in $-1^{2026}$? Napovej brez računanja.
---
Obe sta $-1$. Pri $(-1)^{2025}$ je osnova negativna, eksponent pa lih. Pri $-1^{2026}$ ni oklepaja: potenciramo samo $1$ in dobimo $1$, minus pa ostane pred rezultatom.
:::

**3. Pravila za naravne eksponente.** Izračunajmo najprej en primer, $2^3 \cdot 2^2$. Prva potenca ima tri faktorje, druga dva, skupaj jih je pet: $(2 \cdot 2 \cdot 2) \cdot (2 \cdot 2) = 2^5$. Eksponenta sta se seštela. Na podoben način izpeljemo ostala pravila. Za $a \neq 0$, $b \neq 0$ ter naravni števili $m$ in $n$ velja:

- **množenje potenc z isto osnovo**: $a^m \cdot a^n = a^{m+n}$, npr. $3^4 \cdot 3^2 = 3^6$;
- **deljenje potenc z isto osnovo** ($m > n$): $a^m : a^n = a^{m-n}$, npr. $5^7 : 5^4 = 5^3$;
- **potenca potence**: $(a^m)^n = a^{m \cdot n}$, npr. $(2^3)^2 = 2^6$;
- **potenca zmnožka**: $(a \cdot b)^n = a^n \cdot b^n$, npr. $(2 \cdot 5)^3 = 2^3 \cdot 5^3$;
- **potenca količnika**: $\left(\dfrac{a}{b}\right)^n = \dfrac{a^n}{b^n}$, npr. $\left(\dfrac{3}{2}\right)^2 = \dfrac{9}{4}$.

Pravili za množenje in deljenje veljata samo, kadar imata potenci **isto osnovo**. Če osnovi nista enaki, ju najprej zapišemo kot potenci iste osnove, na primer $4 = 2^2$, $8 = 2^3$, $9 = 3^2$, $27 = 3^3$. Za vsoto in razliko potenc takega pravila ni: $a^m + a^n$ v splošnem ne moremo zapisati kot eno potenco, $(a + b)^n$ pa v splošnem ni enako $a^n + b^n$.

**4. Ničta potenca.** Za $a \neq 0$ definiramo $a^0 = 1$. Zakaj prav tako? Pravilo za deljenje želimo ohraniti tudi za enaka eksponenta: $a^3 : a^3 = a^{3-3} = a^0$. Količnik dveh enakih števil pa je $1$, zato mora biti $a^0 = 1$. Na turnirju to pomeni: po sedmih krogih ostane $2^7 : 2^7 = 2^0 = 1$ igralec, zmagovalec. Torej $7^0 = 1$, $(-4)^0 = 1$ in $\left(\dfrac{2}{3}\right)^0 = 1$. Izraz $0^0$ ni definiran.

**5. Negativni eksponent.** Za $a \neq 0$ in naravno število $n$ definiramo

$$a^{-n} = \frac{1}{a^n}.$$

Razlog: izračunajmo $a^2 : a^5$. Po pravilu za deljenje je rezultat $a^{2-5} = a^{-3}$. Če pa ulomek $\dfrac{a \cdot a}{a \cdot a \cdot a \cdot a \cdot a}$ skrajšamo, dobimo $\dfrac{1}{a^3}$. Obe poti se ujemata, če je $a^{-3} = \dfrac{1}{a^3}$. Negativni eksponent torej **ne naredi števila negativnega**, ampak vzame obratno vrednost. Posebej je $a^{-1} = \dfrac{1}{a}$ obratna vrednost števila $a$. Primeri: $2^{-3} = \dfrac{1}{8}$, $10^{-2} = \dfrac{1}{100} = 0{,}01$ in $(-2)^{-3} = \dfrac{1}{(-2)^3} = -\dfrac{1}{8}$.

Tabela nadaljuje vzorec s turnirja: vsak korak navzdol po eksponentu vrednost razpolovi.

| $n$ | $2^n$ |
|---|---|
| $3$ | $8$ |
| $2$ | $4$ |
| $1$ | $2$ |
| $0$ | $1$ |
| $-1$ | $\dfrac{1}{2}$ |
| $-2$ | $\dfrac{1}{4}$ |
| $-3$ | $\dfrac{1}{8}$ |

V simulaciji spodaj »Potence s celimi eksponenti« nastavi osnovo $2$ in eksponent premikaj od $4$ do $-3$. Opazuj, da se vrednost na vsakem koraku razpolovi, a nikoli ne postane $0$ ali negativna.

:::premisli
Kaj je večje, $10^{-3}$ ali $10^{-6}$? Napovej, nato utemelji.
---
$10^{-3} = \dfrac{1}{1000} = 0{,}001$ je večje od $10^{-6} = \dfrac{1}{1\,000\,000}$. Večji imenovalec da manjši ulomek, zato pri osnovi $10$ bolj negativen eksponent pomeni manjše število.
:::

Pri ulomku osnovo obrnemo, ker je obratna vrednost ulomka $\dfrac{a}{b}$ prav ulomek $\dfrac{b}{a}$: $\left(\dfrac{a}{b}\right)^{-n} = \left(\dfrac{b}{a}\right)^n$, na primer $\left(\dfrac{2}{3}\right)^{-2} = \left(\dfrac{3}{2}\right)^2 = \dfrac{9}{4}$. Faktor z negativnim eksponentom lahko prestaviš iz števca v imenovalec (ali obratno), če eksponentu spremeniš predznak: $\dfrac{1}{a^{-n}} = a^n$ in $\dfrac{a^{-n}}{b^{-m}} = \dfrac{b^m}{a^n}$.

**6. Vsa pravila za cele eksponente.** Z ničto potenco in negativnimi eksponenti je potenca $a^n$ definirana za vsako celo število $n$ (pri $a \neq 0$). Vsa pravila iz tretje točke zdaj veljajo za poljubna cela eksponenta $m$ in $n$. Rezultat deljenja tako lahko zapišemo tudi, ko je $m < n$: $5^4 : 5^7 = 5^{-3} = \dfrac{1}{125}$. Pa še en primer: $3^5 \cdot 3^{-7} = 3^{5-7} = 3^{-2} = \dfrac{1}{9}$.

**7. Potence števila 10 in znanstveni zapis.** Potence števila $10$ so zelo preproste: $10^3 = 1000$ (tri ničle), $10^{-3} = \dfrac{1}{1000} = 0{,}001$ (tri decimalna mesta). **Znanstveni zapis** števila je oblika

$$a \cdot 10^n, \qquad 1 \le a < 10, \quad n \in \mathbb{Z}.$$

Na primer $3\,500\,000 = 3{,}5 \cdot 10^6$ in $0{,}00042 = 4{,}2 \cdot 10^{-4}$. Pri množenju ločeno množimo števila in ločeno potence števila $10$: $(3 \cdot 10^5) \cdot (2 \cdot 10^{-2}) = 6 \cdot 10^3$. Če dobimo $a \ge 10$, popravimo zapis: $12 \cdot 10^3 = 1{,}2 \cdot 10^4$.

**8. Postopek poenostavljanja.** Zapomni si zaporedje korakov: (1) vse osnove zapiši kot potence iste osnove, (2) uporabi pravili za potenco potence in potenco zmnožka, (3) pri množenju eksponente seštej, pri deljenju odštej, (4) po potrebi rezultat zapiši brez negativnih eksponentov, (5) preizkusi z majhnim številom.

## Rešeni primeri

### Primer 1 (lažji)

Izračunaj vrednosti potenc $(-2)^3$, $-2^4$, $4^{-2}$ in $\left(\dfrac{2}{3}\right)^{-2}$.

**Podatki:** osnove in eksponenti: $(-2)^3$, $-2^4$, $4^{-2}$, $\left(\dfrac{2}{3}\right)^{-2}$
**Iščemo:** vrednosti vseh štirih potenc

:::formula
$a^n = a \cdot a \cdot \ldots \cdot a$ ($n$ faktorjev), $a^{-n} = \dfrac{1}{a^n}$, $\left(\dfrac{a}{b}\right)^{-n} = \left(\dfrac{b}{a}\right)^n$
:::

**Rešitev:**

1. $(-2)^3 = (-2) \cdot (-2) \cdot (-2) = 4 \cdot (-2) = -8$. Osnova je negativna, eksponent lih, zato je rezultat negativen.
2. Pri $-2^4$ potenciramo samo število $2$: $-2^4 = -(2 \cdot 2 \cdot 2 \cdot 2) = -16$.
3. $4^{-2} = \dfrac{1}{4^2} = \dfrac{1}{16}$.
4. $\left(\dfrac{2}{3}\right)^{-2} = \left(\dfrac{3}{2}\right)^2 = \dfrac{3^2}{2^2} = \dfrac{9}{4}$.
5. Odgovor: $(-2)^3 = -8$, $-2^4 = -16$, $4^{-2} = \dfrac{1}{16}$ in $\left(\dfrac{2}{3}\right)^{-2} = \dfrac{9}{4}$.

### Primer 2 (srednji)

Poenostavi in izračunaj vrednost izraza $\dfrac{9^2 \cdot 3^{-3}}{27^{-1}}$.

**Podatki:** števec $9^2 \cdot 3^{-3}$, imenovalec $27^{-1}$; osnove $9$, $3$ in $27$, eksponenti $2$, $-3$ in $-1$
**Iščemo:** vrednost izraza

:::formula
$(a^m)^n = a^{m \cdot n}$, $a^m \cdot a^n = a^{m+n}$, $a^m : a^n = a^{m-n}$
:::

**Rešitev:**

1. Vse osnove zapišemo kot potence števila $3$: $9 = 3^2$ in $27 = 3^3$.
2. Potenca potence: $9^2 = (3^2)^2 = 3^4$ in $27^{-1} = (3^3)^{-1} = 3^{-3}$.
3. Števec: $3^4 \cdot 3^{-3} = 3^{4 + (-3)} = 3^1$.
4. Izraz je zdaj $3^1 : 3^{-3} = 3^{1 - (-3)} = 3^4 = 81$.
5. Preizkus brez pravil: $9^2 = 81$ in $3^{-3} = \dfrac{1}{27}$, zato je števec $81 \cdot \dfrac{1}{27} = 3$. Imenovalec je $27^{-1} = \dfrac{1}{27}$ in $3 : \dfrac{1}{27} = 3 \cdot 27 = 81$.
6. Odgovor: vrednost izraza je $81$.

### Primer 3 (teniške žogice)

Na velikem teniškem turnirju porabijo približno $5{,}5 \cdot 10^4$ žogic. Ena žogica ima maso približno $5{,}8 \cdot 10^{-2}\,\text{kg}$. Kolikšna je skupna masa vseh žogic? Rezultat zapiši v znanstvenem zapisu in v tonah.

**Podatki:** število žogic $N = 5{,}5 \cdot 10^4$, masa ene žogice $m_0 = 5{,}8 \cdot 10^{-2}\,\text{kg}$
**Iščemo:** skupno maso $M$

:::formula
$M = N \cdot m_0$ in $10^m \cdot 10^n = 10^{m+n}$
:::

**Rešitev:**

1. Skupna masa je število žogic, pomnoženo z maso ene žogice: $M = 5{,}5 \cdot 10^4 \cdot 5{,}8 \cdot 10^{-2}\,\text{kg}$.
2. Ker smemo faktorje preurediti, zmnožimo najprej števili: $5{,}5 \cdot 5{,}8 = 31{,}9$.
3. Potenci imata isto osnovo, zato eksponenta seštejemo: $10^{4} \cdot 10^{-2} = 10^{4 + (-2)} = 10^{2}$. Dobimo $M = 31{,}9 \cdot 10^2\,\text{kg}$.
4. Ker je $31{,}9 \ge 10$, zapis popravimo: $31{,}9 = 3{,}19 \cdot 10^1$, zato je $M = 3{,}19 \cdot 10^3\,\text{kg}$.
5. Ker je $10^3\,\text{kg} = 1\,\text{t}$, je $M = 3{,}19\,\text{t}$.
6. Odgovor: podatki imajo dve veljavni mesti, zato žogice skupaj tehtajo približno $3{,}2 \cdot 10^3\,\text{kg}$, to je okoli $3{,}2$ tone.

### Primer 4 – zdaj ti

Poenostavi izraz $\left(\dfrac{2a^3b^{-2}}{a^{-1}b}\right)^{-2}$ in ga zapiši brez negativnih eksponentov. Velja $a \neq 0$ in $b \neq 0$.

**Podatki:** izraz $\left(\dfrac{2a^3b^{-2}}{a^{-1}b}\right)^{-2}$, pogoja $a \neq 0$ in $b \neq 0$
**Iščemo:** enostavnejši izraz brez negativnih eksponentov

:::formula
$a^m : a^n = a^{m-n}$, $(a \cdot b)^n = a^n \cdot b^n$, $(a^m)^n = a^{m \cdot n}$, $a^{-n} = \dfrac{1}{a^n}$
:::

**Rešitev:**

1. Najprej poenostavimo ulomek v oklepaju, vsako osnovo posebej. Število $2$ ostane. Za $a$ je $a^3 : a^{-1} = a^{3 - (-1)} = a^4$. Za $b$ je $b^{-2} : b^1 = b^{-2-1} = b^{-3}$. Oklepaj je enak $2a^4b^{-3}$.
2. Potenco $-2$ uporabimo na vsakem faktorju: $(2a^4b^{-3})^{-2} = 2^{-2} \cdot (a^4)^{-2} \cdot (b^{-3})^{-2}$.
3. Izračunaj vse tri potence, zapiši rezultat brez negativnih eksponentov in ga preizkusi za $a = 1$, $b = 2$.

:::premisli
Kaj dobiš in ali se preizkus ujema?
---
$2^{-2} = \dfrac{1}{4}$, $(a^4)^{-2} = a^{-8}$ in $(b^{-3})^{-2} = b^6$, torej $\dfrac{1}{4} \cdot a^{-8} \cdot b^6 = \dfrac{b^6}{4a^8}$. Preizkus za $a = 1$, $b = 2$: oklepaj je $\dfrac{2 \cdot 2^{-2}}{2} = \dfrac{1}{4}$ in $\left(\dfrac{1}{4}\right)^{-2} = 16$, rezultat pa $\dfrac{2^6}{4} = \dfrac{64}{4} = 16$.
:::

## Pogoste napake

- **Minus in oklepaj: »$-3^2 = 9$«.** Razlog: minus pred potenco ni del osnove, če ni oklepaja, potenciranje pa je na vrsti pred predznakom minus. Pravilno: $-3^2 = -(3 \cdot 3) = -9$, medtem ko je $(-3)^2 = (-3) \cdot (-3) = 9$.
- **Seštevanje in množenje eksponentov zamenjaš: »$2^3 \cdot 2^4 = 2^{12}$« ali »$2^3 \cdot 2^4 = 4^7$«.** Razlog: pri $2^3 \cdot 2^4$ imaš skupaj $3 + 4 = 7$ faktorjev dvojk, osnova pa ostane $2$. Pravilno: $2^3 \cdot 2^4 = 2^7 = 128$. Eksponente množiš samo pri potenci potence: $(2^3)^4 = 2^{12}$.
- **Potenca vsote: »$(a + b)^n = a^n + b^n$«.** Razlog: pravilo velja za zmnožek, za vsoto ne. Preizkus s številkami: $(2 + 3)^2 = 25$, vendar $2^2 + 3^2 = 13$. Pravilno: najprej izračunaj vsoto v oklepaju in jo šele nato potenciraj. Kako vsoto v oklepaju razviješ, se naučiš v naslednji temi.
- **Negativni eksponent da negativno število: »$2^{-3} = -8$« ali »$2^{-3} = -\dfrac{1}{8}$«.** Razlog: negativni eksponent pomeni obratno vrednost, predznaka rezultata ne spremeni. Pravilno: $2^{-3} = \dfrac{1}{2^3} = \dfrac{1}{8}$. Ničta potenca prav tako ni $0$: $5^0 = 1$.
- **Eksponent velja za več, kot mora: »$3 \cdot 2^2 = 6^2$« ali »$2a^{-3} = \dfrac{1}{2a^3}$«.** Razlog: eksponent se nanaša samo na osnovo tik pred njim. Pravilno: $3 \cdot 2^2 = 3 \cdot 4 = 12$, medtem ko je $6^2 = 36$. In $2a^{-3} = 2 \cdot \dfrac{1}{a^3} = \dfrac{2}{a^3}$.

## Povzetek

**Potenca** $a^n$ je zmnožek $n$ faktorjev $a$; $a$ je **osnova**, $n$ **eksponent**.

- Negativna osnova in lih eksponent dasta negativen rezultat.
- $-2^4 \neq (-2)^4$.

**Za $a, b \neq 0$:**

$$a^0 = 1 \qquad a^{-n} = \dfrac{1}{a^n}$$

$$\left(\dfrac{a}{b}\right)^{-n} = \left(\dfrac{b}{a}\right)^n$$

- Negativni eksponent pomeni obratno vrednost, ne negativnega števila.

**Isti osnovi** (eksponente seštevamo oziroma odštevamo):

$$a^m \cdot a^n = a^{m+n}$$

$$a^m : a^n = a^{m-n}$$

**Potenca potence** (eksponente množimo):

$$(a^m)^n = a^{m \cdot n}$$

**Potenca zmnožka in količnika:**

$$(a \cdot b)^n = a^n \cdot b^n$$

$$\left(\dfrac{a}{b}\right)^n = \dfrac{a^n}{b^n}$$

- Za vsoto takega pravila ni: v splošnem je $(a + b)^n \neq a^n + b^n$.
- Pravila veljajo za vsa cela števila $m$ in $n$; osnove morajo biti različne od $0$.
- Izraz $0^0$ ni definiran.
- **Znanstveni zapis**: $a \cdot 10^n$ z $1 \le a < 10$ in celim $n$.

## Ponovitev

**Formule**
- $a^m \cdot a^n = a^{m+n}$, $a^m : a^n = a^{m-n}$ (na pamet)
- $(a^m)^n = a^{m \cdot n}$ (na pamet)
- $(a \cdot b)^n = a^n \cdot b^n$, $\left(\frac{a}{b}\right)^n = \frac{a^n}{b^n}$ (na pamet)
- $a^0 = 1$ in $a^{-n} = \frac{1}{a^n}$ za $a \neq 0$ (na pamet)
- $\left(\frac{a}{b}\right)^{-n} = \left(\frac{b}{a}\right)^n$ (na pamet)
- znanstveni zapis: $a \cdot 10^n$ z $1 \le a < 10$ (na pamet)

**Postopek**
1. Vse osnove zapiši kot potence iste osnove.
2. Uporabi pravili za potenco potence in potenco zmnožka.
3. Pri množenju eksponente seštej, pri deljenju odštej.
4. Rezultat zapiši brez negativnih eksponentov.
5. Preizkusi z majhnim številom.

**Pazi na**
- Minus brez oklepaja ni del osnove: $-3^2 = -9$, $(-3)^2 = 9$.
- Pri množenju eksponente seštevaš, množiš jih le pri potenci potence: $2^3 \cdot 2^4 = 2^7$.
- Negativni eksponent da obratno vrednost, ne negativnega števila: $2^{-3} = \frac{1}{8}$.

## Za maturo

### Naloga 1: kratka naloga, 3 točke, pola 1 (brez računala)

Poenostavite izraz $\dfrac{(x^{-2}y^3)^2 \cdot x^5}{(xy^{-1})^3}$ in rezultat zapišite brez negativnih eksponentov. Velja $x \neq 0$ in $y \neq 0$.

**Rešitev:**

1. Števec: po pravilih za potenco zmnožka in potenco potence je $(x^{-2}y^3)^2 = x^{-4}y^6$, zato je števec $x^{-4}y^6 \cdot x^5 = x^{-4+5}y^6 = xy^6$.
2. Imenovalec: $(xy^{-1})^3 = x^3y^{-3}$.
3. Deljenje potenc z isto osnovo: $\dfrac{xy^6}{x^3y^{-3}} = x^{1-3}y^{6-(-3)} = x^{-2}y^9$.
4. Brez negativnih eksponentov: $x^{-2}y^9 = \dfrac{y^9}{x^2}$.
5. Preizkus pri $x = 1$, $y = 2$: izvirni izraz je $\dfrac{8^2 \cdot 1}{\left(\frac{1}{2}\right)^3} = 64 \cdot 8 = 512$, rezultat pa $2^9 = 512$.
6. Odgovor: $\dfrac{(x^{-2}y^3)^2 \cdot x^5}{(xy^{-1})^3} = \dfrac{y^9}{x^2}$.

**Točkovanje:** 1 točka za pravilno potenciranje obeh oklepajev ($x^{-4}y^6$ in $x^3y^{-3}$), 1 točka za pravilno seštevanje in odštevanje eksponentov ($x^{-2}y^9$), 1 točka za rezultat $\dfrac{y^9}{x^2}$ brez negativnih eksponentov.

### Naloga 2: krajša strukturirana naloga, 6 točk, pola 2 (z računalom)

Odrasel človek ima približno $5{,}2\,\text{L}$ krvi. V $1\,\text{mm}^3$ krvi je povprečno $4{,}8 \cdot 10^6$ rdečih krvničk, premer ene krvničke pa je približno $7{,}6 \cdot 10^{-6}\,\text{m}$. Pri računanju uporabljajte nezaokrožene vmesne rezultate.

a) Prostornino krvi $V$ izrazite v kubičnih milimetrih in jo zapišite v znanstvenem zapisu. (2 točki)
b) Izračunajte število rdečih krvničk $K$ v krvi tega človeka. Rezultat zapišite v znanstvenem zapisu, število pred potenco zaokrožite na eno decimalno mesto. (2 točki)
c) Krvničke postavimo v vrsto eno ob drugo. Izračunajte dolžino vrste $s$ v kilometrih (v znanstvenem zapisu, na eno decimalno mesto) in ugotovite, kolikokrat je vrsta daljša od obsega Zemlje, ki meri približno $4{,}0 \cdot 10^4\,\text{km}$. Razmerje zaokrožite na celo število. (2 točki)

**Rešitev:**

1. a) $1\,\text{L} = 1\,\text{dm}^3$ in $1\,\text{dm} = 10^2\,\text{mm}$, zato je $1\,\text{dm}^3 = (10^2)^3\,\text{mm}^3 = 10^6\,\text{mm}^3$.
2. a) $V = 5{,}2\,\text{dm}^3 = 5{,}2 \cdot 10^6\,\text{mm}^3$.
3. b) $K = 5{,}2 \cdot 10^6 \cdot 4{,}8 \cdot 10^6 = (5{,}2 \cdot 4{,}8) \cdot 10^{6+6} = 24{,}96 \cdot 10^{12}$.
4. b) Popravimo zapis: $24{,}96 \cdot 10^{12} = 2{,}496 \cdot 10^{13} \approx 2{,}5 \cdot 10^{13}$.
5. c) $s = K \cdot d = 2{,}496 \cdot 10^{13} \cdot 7{,}6 \cdot 10^{-6}\,\text{m} = 18{,}9696 \cdot 10^{7}\,\text{m} = 1{,}89696 \cdot 10^{8}\,\text{m}$, kjer je $d$ premer krvničke.
6. c) Ker je $1\,\text{km} = 10^3\,\text{m}$, je $s = 1{,}89696 \cdot 10^{5}\,\text{km} \approx 1{,}9 \cdot 10^5\,\text{km}$.
7. c) Razmerje: $\dfrac{1{,}89696 \cdot 10^5}{4{,}0 \cdot 10^4} = 4{,}7424 \approx 5$.
8. Odgovor: $V = 5{,}2 \cdot 10^6\,\text{mm}^3$, $K \approx 2{,}5 \cdot 10^{13}$, $s \approx 1{,}9 \cdot 10^5\,\text{km}$; vrsta je približno petkrat daljša od obsega Zemlje.

**Točkovanje:** a) 1 točka za pretvorbo $1\,\text{dm}^3 = 10^6\,\text{mm}^3$, 1 točka za $V = 5{,}2 \cdot 10^6\,\text{mm}^3$; b) 1 točka za zmnožek s seštetima eksponentoma ($24{,}96 \cdot 10^{12}$), 1 točka za pravilen znanstveni zapis $2{,}5 \cdot 10^{13}$; c) 1 točka za $s \approx 1{,}9 \cdot 10^5\,\text{km}$, 1 točka za razmerje $5$.

### Ustno vprašanje 1

:::premisli
Zakaj za $a \neq 0$ definiramo $a^0 = 1$ in $a^{-n} = \dfrac{1}{a^n}$ in zakaj tega ne moremo narediti pri $a = 0$?
---
Ničto potenco in negativni eksponent definiramo tako, da pravila za računanje s potencami veljajo tudi za cele eksponente. Iz $a^n : a^n = a^{n-n} = a^0$ in iz tega, da je količnik dveh enakih števil enak $1$, sledi $a^0 = 1$. Iz $a^n \cdot a^{-n} = a^0 = 1$ sledi, da je $a^{-n}$ obratna vrednost potence $a^n$, torej $a^{-n} = \dfrac{1}{a^n}$. Pri $a = 0$ bi oba premisleka zahtevala deljenje z $0$, zato izraza $0^0$ in $0^{-n}$ nista definirana.
:::

### Ustno vprašanje 2

:::premisli
Utemelji pravilo za množenje potenc z isto osnovo in naravnima eksponentoma ter pojasni, zakaj podobnega pravila za vsoto potenc ni.
---
Potenca $a^m$ je zmnožek $m$ faktorjev $a$, potenca $a^n$ pa zmnožek $n$ faktorjev $a$. V zmnožku $a^m \cdot a^n$ je zato skupaj $m + n$ enakih faktorjev $a$, torej $a^m \cdot a^n = a^{m+n}$. Pri vsoti $a^m + a^n$ faktorjev ne združujemo, ampak seštevamo dve števili, zato vsote v splošnem ne moremo zapisati kot ene potence. Prav tako potenca vsote v splošnem ni vsota potenc, na primer $(1 + 1)^2 = 4$, $1^2 + 1^2 = 2$.
:::

### Ustno vprašanje 3

:::premisli
Navedi primer, ki pokaže, da izraza $(-a)^n$ in $-a^n$ nista vedno enaka, in pojasni, od česa je odvisen predznak potence z negativno osnovo.
---
Pri $(-2)^4$ je osnova $-2$ in vrednost je $16$, pri $-2^4$ pa potenciramo le število $2$ in dobimo $-16$. Potenciranje ima prednost pred predznakom minus, zato brez oklepaja minus ni del osnove. Potenca negativne osnove je pozitivna, če je eksponent sod, in negativna, če je eksponent lih. Pri lihem eksponentu sta izraza enaka, na primer $(-2)^3 = -2^3 = -8$.
:::

## Drugače: Z analogijo

Predstavljaj si stolpnico, v kateri je v vsakem nadstropju zapisana potenca števila $10$. V pritličju (nadstropje $0$) piše $10^0 = 1$. Vsako nadstropje navzgor pomnoži z $10$, zato v 3. nadstropju piše $10^3 = 1000$. Vsako nadstropje navzdol, v klet, deli z $10$, zato v 2. kleti (nadstropje $-2$) piše $10^{-2} = 0{,}01$.

- **Množenje je vožnja navzgor.** Iz 3. nadstropja se pelješ 2 nadstropji gor in prideš v 5.: $10^{3} \cdot 10^{2} = 10^{5}$. Eksponenta se seštejeta, ker se seštejeta poti.
- **Deljenje je vožnja navzdol.** Iz 5. nadstropja se pelješ 7 nadstropij dol in prideš v 2. klet: $10^5 : 10^7 = 10^{-2}$.
- **Potenca potence so enake vožnje.** $(10^2)^3$ pomeni trikrat po 2 nadstropji gor, skupaj $2 \cdot 3 = 6$ nadstropij: $10^6$.
- **Klet ni negativno število.** Tudi v kleti so zapisana pozitivna števila, le manjša od $1$.

Analogija ima mejo: vsota $10^2 + 10^3 = 1100$ ni nobena vožnja, zato tudi ni ena potenca števila $10$.

## Drugače: Korak za korakom s številkami

Poenostavimo izraz $\dfrac{(2^{-1})^3 \cdot 4^2}{2^{-5}}$ po korakih in vsak korak preverimo.

| Korak | Kaj naredim | Rezultat |
|---|---|---|
| 1 | Izberem skupno osnovo $2$ in zapišem $4 = 2^2$ | $\dfrac{(2^{-1})^3 \cdot (2^2)^2}{2^{-5}}$ |
| 2 | Potenca potence: eksponente zmnožim | $\dfrac{2^{-3} \cdot 2^{4}}{2^{-5}}$ |
| 3 | Števec: eksponente seštejem, $-3 + 4 = 1$ | $\dfrac{2^{1}}{2^{-5}}$ |
| 4 | Deljenje: eksponente odštejem, $1 - (-5) = 6$ | $2^{6}$ |
| 5 | Izračunam potenco | $2^6 = 64$ |

Preizkus brez pravil: $(2^{-1})^3 = \left(\dfrac{1}{2}\right)^3 = \dfrac{1}{8}$ in $4^2 = 16$, zato je števec $\dfrac{16}{8} = 2$. Imenovalec je $2^{-5} = \dfrac{1}{32}$. Količnik je $2 : \dfrac{1}{32} = 2 \cdot 32 = 64$. Rezultata se ujemata.

Najpogostejša past je četrti korak: odštevanje negativnega eksponenta je prištevanje. Zato je $1 - (-5) = 6$ in ne $-4$. Kadar v izrazu nastopa črka, jo za preizkus nadomestiš z majhnim številom, na primer $a = 2$, in primerjaš vrednost izraza pred poenostavitvijo in po njej.

## Drugače: Bolj natančno

**Definicija po korakih.** Potenco z naravnim eksponentom določimo rekurzivno: $a^1 = a$ in $a^{n+1} = a^n \cdot a$. Iz definicije sledi pravilo za množenje: $a^m$ ima $m$ faktorjev, $a^n$ jih ima $n$, zmnožek pa $m + n$. Pravilo $(a \cdot b)^n = a^n \cdot b^n$ sledi iz tega, da pri množenju faktorje lahko poljubno preurejamo in združujemo: v zmnožku $n$ parov $a \cdot b$ prestavimo vse $a$ naprej in vse $b$ nazaj.

**Ničta potenca in negativni eksponent nista izrek, ampak dogovor.** Dogovorimo se tako, da pravila ostanejo v veljavi. Če naj velja $a^n \cdot a^0 = a^{n+0} = a^n$, mora biti $a^0 = 1$. Če naj velja $a^n \cdot a^{-n} = a^0 = 1$, je $a^{-n}$ obratna vrednost potence $a^n$, torej $\dfrac{1}{a^n}$. Pri $a = 0$ ta dogovor odpove: $0^{-1}$ bi bilo $\dfrac{1}{0}$, deljenje z ničlo pa ni mogoče. Izraz $0^0$ je še bolj zapleten, saj bi po pravilu $a^0 = 1$ moral biti $1$, po pravilu $0^n = 0$ pa $0$, zato mu v tej temi ne pripišemo vrednosti.

**Predznak.** Splošno je $(-a)^n = (-1)^n \cdot a^n$, kjer je $(-1)^n$ enak $1$ pri sodem in $-1$ pri lihem $n$.

**Rast in padanje.** Pri osnovi $a > 1$ večji eksponent pomeni večjo potenco: $2^{-3} < 2^2$, saj je $\dfrac{1}{8} < 4$. Pri osnovi $0 < a < 1$ je ravno obratno: $\left(\dfrac{1}{2}\right)^{-3} = 8$ je večje od $\left(\dfrac{1}{2}\right)^2 = \dfrac{1}{4}$. V tej temi imamo samo cele eksponente. Potence z ulomki v eksponentu so posebna, kasnejša snov.

## Preveri se

? Ključavnica na omarici v garderobi ima $4$ kolesca, vsako s števkami od $0$ do $9$. Vseh kombinacij je $10^4$. Kaj v tem zapisu pove eksponent $4$?
- Koliko števk je na vsakem kolescu.
~ To pove osnova $10$: vsako kolesce da $10$ možnosti.
+ Koliko enakih faktorjev $10$ zmnožimo, torej koliko je kolesc.
- Koliko je vseh kombinacij.
~ Število vseh kombinacij je vrednost potence, $10^4 = 10\,000$, ne eksponent.
- S katerim številom pomnožimo $10$.
~ $10^4$ ni $10 \cdot 4 = 40$. Eksponent pove število enakih faktorjev.
> Eksponent šteje enake faktorje: $10^4 = 10 \cdot 10 \cdot 10 \cdot 10$, en faktor za vsako kolesce.

? Uredi od najmanjšega do največjega: $2^{-3}$, $2^0$, $(-2)^3$, $-2^2$.
- $2^{-3} < (-2)^3 < -2^2 < 2^0$
~ Negativni eksponent ne da negativnega števila: $2^{-3} = \dfrac{1}{8} > 0$.
- $(-2)^3 < 2^{-3} < 2^0 < -2^2$
~ Brez oklepaja potenciramo samo $2$, zato je $-2^2 = -4$, ne $4$.
- $(-2)^3 < -2^2 < 2^0 < 2^{-3}$
~ Ničta potenca ni $0$: $2^0 = 1$, kar je več od $\dfrac{1}{8}$.
+ $(-2)^3 < -2^2 < 2^{-3} < 2^0$
> $(-2)^3 = -8$, $-2^2 = -4$, $2^{-3} = \dfrac{1}{8}$ in $2^0 = 1$.

? Turnir na izpadanje z $2^n$ igralci ($n \ge 2$) ima $n$ krogov. Kaj se zgodi s številom igralcev, če turnir podaljšamo za en krog, da je igralcev $2^{n+1}$?
- Poveča se za $1$.
~ Za $1$ se poveča eksponent, ne vrednost: $2^{n+1}$ ni $2^n + 1$.
+ Podvoji se.
- Poveča se za $2$.
~ $2^{n+1} = 2^n \cdot 2$: dodani faktor $2$ množi, ne prišteva.
- Kvadrira se.
~ Kvadrat bi bil $(2^n)^2 = 2^{2n}$: eksponent bi se podvojil, ne povečal za $1$.
> $2^{n+1} = 2^n \cdot 2$, torej je igralcev dvakrat več, na primer $128$ namesto $64$.

? (brez računala) Koliko je $\left(\dfrac{2}{5}\right)^{-2}$? Vpiši kot decimalno število.
= 6,25 | 0,001
~ 0,16 | Pozabiš obrniti ulomek: $\dfrac{4}{25} = 0{,}16$. Negativni eksponent pomeni obratno vrednost.
~ -0,16 | Negativni eksponent ne naredi rezultata negativnega, ulomek pa je treba obrniti.
~ 2,5 | Ulomek si obrnil, $\dfrac{5}{2} = 2{,}5$, a pozabil kvadrirati.
> $\left(\dfrac{2}{5}\right)^{-2} = \left(\dfrac{5}{2}\right)^2 = \dfrac{25}{4} = 6{,}25$.

? (brez računala) Koliko je $\dfrac{2^3 \cdot 2^{-5}}{2^{-4}}$?
= 4 | 0
~ 0,016 | To je $2^{-6} = \dfrac{1}{64} \approx 0{,}016$. Pri deljenju odšteješ $-4$, kar je prištevanje: $-2 - (-4) = 2$, ne $-6$.
~ -4 | Negativni eksponenti ne dajo negativnega rezultata: potenca pozitivne osnove je vedno pozitivna.
> Števec: $2^{3 + (-5)} = 2^{-2}$. Deljenje: $2^{-2 - (-4)} = 2^2 = 4$.

<<RACUN
enako: (x^(-2)*y^3)^2*x^5 | x*y^6
enako: (x*y^(-1))^3 | x^3/y^3
enako: (x^(-2)*y^3)^2*x^5/(x*y^(-1))^3 | y^9/x^2
vrednost: (8^2*1)/(1/2)^3 | 512
vrednost: 5.2*4.8 | 24.96
vrednost: 5.2*10^6*4.8*10^6 | 2.496*10^13
vrednost: 2.496*10^13*7.6*10^(-6) | 1.89696*10^8
vrednost: 1.89696*10^5/(4.0*10^4) | 4.7424
>>

:::simboli
a | osnova potence | | | v znanstvenem zapisu število z $1 \le a < 10$
b | osnova druge potence | | |
n | eksponent | | | naravno ali celo število
m | eksponent druge potence | | |
N | število žogic | | – |
m_0 | masa ene žogice | | kg |
M | skupna masa žogic | M = N \cdot m_0 | kg |
V | prostornina krvi | | mm^3 |
K | število rdečih krvničk | | – |
d | premer rdeče krvničke | | m |
s | dolžina vrste krvničk | s = K \cdot d | m | v odgovoru pretvorjena v km
x, y | spremenljivki v izrazu s potencami | | | različni od 0
:::
