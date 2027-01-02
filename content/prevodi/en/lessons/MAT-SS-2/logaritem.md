---
izvirnik: f7c7bed9eb47
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In summer, the algae on a pond double the area they cover every week. Today they cover $1\,\text{m}^2$, so in $x$ weeks they will cover $2^x\,\text{m}^2$. When will they cover $5\,\text{m}^2$? We have to solve the equation $2^x = 5$.

Here everything you know from exponential equations fails: you cannot write the number $5$ as a power of $2$, so equating the bases does not work. Does the equation have a solution at all?

The algae do not care about that. After two weeks they cover $4\,\text{m}^2$, after three $8\,\text{m}^2$, and in between the area grows without jumps. So somewhere between the second and third week they cover exactly $5\,\text{m}^2$; the graph of $y = 2^x$ really does cross the line $y = 5$ between $x = 2$ and $x = 3$. This number needs a name and a notation: we call it a **logarithm** and write $\log_2 5$.

A logarithm answers the question: **“To what power must I raise the base to get a given number?”** In nature you meet it in the acidity of rain (pH), the strength of earthquakes and the loudness of thunder (decibels). Once you know the **rules for calculating** and the **change of base**, you will also be able to work out this number.

## Razlaga

**1. Definition.** Let $a > 0$, $a \ne 1$ and $b > 0$. The **logarithm** of the number $b$ to base $a$ is the exponent to which we must raise $a$ to get $b$:

$$\log_a b = x \iff a^x = b.$$

The number $a$ is called the **base**, and the number $b$ the **argument**. For example, $\log_2 32 = 5$, because $2^5 = 32$, and $\log_3 \dfrac{1}{9} = -2$, because $3^{-2} = \dfrac{1}{9}$. So a logarithm is an **exponent**; remember this, because everything else follows from it.

**2. Conditions.** The base must be positive and different from $1$. When $a \le 0$ the power $a^x$ is not a real number for all real $x$ (for example $(-4)^{\frac{1}{2}} = \sqrt{-4}$), and when $a = 1$ we have $1^x = 1$ for every $x$, so $1^x = 5$ has no solution. The argument must be **positive**, because $a^x > 0$ for every $x$. The expressions $\log_2 0$, $\log_2 (-4)$ and $\log_1 5$ are not defined. The logarithm itself, however, can be negative, zero or positive.

**3. Special values and basic relations.** It follows directly from the definition that:

$$\log_a 1 = 0, \qquad \log_a a = 1, \qquad \log_a a^x = x, \qquad a^{\log_a b} = b.$$

The last two relations say that raising the base $a$ to a power and taking the logarithm to base $a$ “cancel” each other out.

**4. Special bases.** A logarithm to base $10$ is called a **common logarithm** and is written without the base: $\log b = \log_{10} b$. We have $\log 1000 = 3$, $\log 1 = 0$, $\log 0.01 = -2$. A logarithm to base $\mathrm{e} \approx 2.718$ is a **natural logarithm**, written $\ln b = \log_{\mathrm{e}} b$. For these two bases every pocket calculator has the keys “log” and “ln”.

:::premisli
Predict without a calculator: is $\log_2 5$ closer to $2$ or to $3$?
---
Closer to $2$. Halfway between $2$ and $3$ the power would be $2^{2.5} = \sqrt{32} \approx 5.66$, which is already more than $5$. So $\log_2 5 < 2.5$.
:::

**5. Rules for calculating: put them next to the rules for powers.** A logarithm is an exponent, so each rule for powers with the same base gives a rule for logarithms. For $a > 0$, $a \ne 1$, $x, y > 0$ and a real number $n$ (for a root, $n$ is a natural number, $n \ge 2$):

- $a^u \cdot a^v = a^{u+v}$, so $\log_a (xy) = \log_a x + \log_a y$;
- $\dfrac{a^u}{a^v} = a^{u-v}$, so $\log_a \dfrac{x}{y} = \log_a x - \log_a y$;
- $\left(a^u\right)^n = a^{nu}$, so $\log_a x^n = n \cdot \log_a x$;
- $\sqrt[n]{a^u} = a^{\frac{u}{n}}$, so $\log_a \sqrt[n]{x} = \dfrac{1}{n} \log_a x$.

Examples in the same order: $\log_2 (4 \cdot 8) = 2 + 3 = 5$, $\;\log 50 - \log 5 = \log 10 = 1$, $\;\log_3 9^5 = 5 \cdot 2 = 10$, $\;\log_2 \sqrt{8} = \dfrac{3}{2}$.

Compare the pairs. With powers you can see the exponents $u$ and $v$, because they stand at the top right of the base. With logarithms they are hidden: $u = \log_a x$, $v = \log_a y$. The rule is the same; only each operation drops one level lower with logarithms. Multiplying numbers becomes adding logarithms, dividing becomes subtracting, and raising to a power becomes multiplying by the exponent.

Proof of the first rule: let $u = \log_a x$ and $v = \log_a y$, so $x = a^u$, $y = a^v$. Then $x \cdot y = a^{u+v}$, and by definition $\log_a (xy) = u + v$.

We use the rules in both directions: we **expand** an expression (write the logarithm of a product as a sum) or **combine** it (write a sum of logarithms as one logarithm).

:::premisli
Why is there no rule for $\log_a (x + y)$? Hint: can you write the sum $a^u + a^v$ as one power?
---
You cannot: $2^1 + 2^3 = 10$, and you do not get the exponent for $10$ ($\log_2 10 \approx 3.32$) from $1$ and $3$ with any simple calculation. Because there is no rule for a sum of powers, there is none for the logarithm of a sum either. For example, $\log 20 \approx 1.30$, $\log 10 + \log 10 = 2$.
:::

**6. Change of base (Higher Level).** We can express a logarithm to base $a$ using logarithms to any other base $c$ ($c > 0$, $c \ne 1$):

$$\log_a b = \frac{\log_c b}{\log_c a}.$$

Derivation: let $x = \log_a b$, so $a^x = b$. We take logarithms to base $c$ of both sides and use the rule for a power: $x \cdot \log_c a = \log_c b$. We divide by $\log_c a$ (which is not $0$, because $a \ne 1$) and get the formula.

Compare this with exponential equations: there we wrote both sides with the **same base**. Here, however, we replace a logarithm with an awkward base by the quotient of two logarithms to a **base we choose ourselves**. Most often we take $c = 10$ or $c = \mathrm{e}$:

$$\log_a b = \frac{\log b}{\log a} = \frac{\ln b}{\ln a}.$$

This is also how we work out the number from the beginning: $\log_2 5 = \dfrac{\log 5}{\log 2} \approx \dfrac{0.69897}{0.30103} \approx 2.3219$. Test: $2^{2.3219} \approx 5.000$. So the algae cover $5\,\text{m}^2$ after about $2.32$ weeks, which is after about $16$ days. The solution does exist, and with a calculator you can work it out to several decimal places.

Another consequence of the formula is the relation $\log_a b \cdot \log_b a = 1$, for example $\log_2 8 \cdot \log_8 2 = 3 \cdot \dfrac{1}{3} = 1$.

**7. Calculating with the natural logarithm.** All the relations from blocks 3 and 5 hold for $\ln$; only the base is $\mathrm{e}$:

$$\ln 1 = 0, \qquad \ln \mathrm{e} = 1, \qquad \ln \mathrm{e}^x = x, \qquad \mathrm{e}^{\ln b} = b.$$

For example, $\ln \mathrm{e}^5 = 5$, $\;\ln \dfrac{1}{\mathrm{e}^2} = -2$ and $\mathrm{e}^{\ln 7} = 7$. We solve the equation $\mathrm{e}^x = b$ in one step, $x = \ln b$: from $\mathrm{e}^x = 20$ it follows that $x = \ln 20 \approx 3.00$. For an equation with another base, for example $3^x = 20$, we take $\ln$ of both sides: $x \ln 3 = \ln 20$, so $x = \dfrac{\ln 20}{\ln 3} \approx 2.73$.

**8. The logarithmic scale (Higher Level).** On an ordinary axis, equally spaced marks have the same **difference** ($0, 1, 2, 3$), while on a **logarithmic scale** they have the same **quotient** ($1, 10, 100, 1000$). The gap between neighbouring marks is a **decade**. The number $b$ lies $\log b$ decades to the right of the mark $1$: the mark $2$ at $\log 2 \approx 0.30$ of a decade (not at one ninth), the mark $5$ at $\log 5 \approx 0.70$ of a decade.

:::risba premica
opis: A logarithmic scale from 1 to 100. The main marks 1, 10 and 100 are equally spaced; the distance between neighbouring marks is one decade. The intermediate marks 2, 3 and 5 lie 0.30, 0.48 and 0.70 of a decade to the right of the mark 1, and the marks 20, 30 and 50 lie equally far to the right of the mark 10. The orange point halfway between 10 and 100 belongs to the number of about 31.6.
od: 0
do: 2
korak: 1
oznake: ne
oznaka: 0 | 1
oznaka: 0,301 | 2
oznaka: 0,477 | 3
oznaka: 0,699 | 5
oznaka: 1 | 10
oznaka: 1,301 | 20
oznaka: 1,477 | 30
oznaka: 1,699 | 50
oznaka: 2 | 100
točka: 1,5 | ≈ 31,6 | oranžna
podnapis: On a logarithmic scale, numbers with the same quotient are equally spaced
:::

A point that lies $t$ decades to the right of the mark $10^n$ belongs to the number $10^{n + t}$. The midpoint between $10$ and $100$ is therefore $10^{1.5} \approx 31.6$, not $55$. We read the axis of a graph with a logarithmic scale in the same way: we measure the distance of the point from the last main mark in decades and raise 10 to that power. Such an axis is useful when the data span several orders of magnitude.

**9. Building a logarithmic model (Higher Level).** A relationship is logarithmic when, every time $x$ is **multiplied** by the same factor, $y$ **changes by the same step**. (In an exponential relationship, the same step in $x$ multiplies $y$ by the same factor.) The model is

$$y = A + B \log x.$$

Procedure: check that equal quotients give equal differences; calculate $A$ and $B$ from two data points; check the model with a third. This is how pH arises: when $c$ becomes ten times as large, the pH falls by $1$, and at $c = 1\,\text{mol/L}$ it is $0$, so $B = -1$ and $A = 0$. On a graph with a logarithmic horizontal axis, the model is a **straight line**.

## Rešeni primeri

### Example 1 (easier)

Use the definition to work out: a) $\log_2 32$, b) $\log_3 \dfrac{1}{9}$, c) $\log_4 8$, d) $\log 0.001$.

**Podatki:** the logarithms $\log_2 32$, $\log_3 \dfrac{1}{9}$, $\log_4 8$ and $\log 0.001$ (common)
**Iščemo:** the value of each logarithm

:::formula
$\log_a b = x \iff a^x = b$; $\;\dfrac{1}{a^n} = a^{-n}$, $\;a^{\frac{m}{n}} = \sqrt[n]{a^m}$
:::

**Rešitev:**

1. a) We are looking for $x$ such that $2^x = 32$. Since $32 = 2^5$, we have $\log_2 32 = 5$.
2. b) We are looking for $x$ such that $3^x = \dfrac{1}{9}$. Since $\dfrac{1}{9} = 3^{-2}$, we have $\log_3 \dfrac{1}{9} = -2$.
3. c) We are looking for $x$ such that $4^x = 8$. We write both numbers as powers of $2$: $2^{2x} = 2^3$, so $2x = 3$ and $x = \dfrac{3}{2}$. Test: $4^{\frac{3}{2}} = \left(\sqrt{4}\right)^3 = 2^3 = 8$.
4. d) We are looking for $x$ such that $10^x = 0.001 = \dfrac{1}{1000} = 10^{-3}$, so $\log 0.001 = -3$.
5. Answer: $\log_2 32 = 5$, $\log_3 \dfrac{1}{9} = -2$, $\log_4 8 = \dfrac{3}{2}$ and $\log 0.001 = -3$.

### Example 2 (medium)

Work out without a calculator: a) $\log_6 9 + \log_6 4$, b) $2\log_3 6 - \log_3 4$.

**Podatki:** the expressions $\log_6 9 + \log_6 4$ and $2\log_3 6 - \log_3 4$
**Iščemo:** the value of each expression

:::formula
$\log_a x + \log_a y = \log_a (xy)$, $\;\log_a x - \log_a y = \log_a \dfrac{x}{y}$, $\;n \log_a x = \log_a x^n$
:::

**Rešitev:**

1. a) The individual logarithms are not “nice” numbers, but their sum is: $\log_6 9 + \log_6 4 = \log_6 (9 \cdot 4) = \log_6 36$.
2. Since $6^2 = 36$, we have $\log_6 36 = 2$.
3. b) First we move the coefficient $2$ into the exponent: $2\log_3 6 = \log_3 6^2 = \log_3 36$.
4. Then we use the rule for a difference: $\log_3 36 - \log_3 4 = \log_3 \dfrac{36}{4} = \log_3 9 = 2$.
5. Check with a calculator: $\log_6 9 \approx 1.2263$ and $\log_6 4 \approx 0.7737$, and the sum is $2.0000$.
6. Answer: the value of both expressions is $2$.

### Example 3 (harder)

It is known that $\log 2 \approx 0.3010$ and $\log 3 \approx 0.4771$. Without the “log” key on the calculator, work out a) $\log 72$ and b) $\log_6 24$. Round result b) to three decimal places.

**Podatki:** $\log 2 \approx 0.3010$, $\log 3 \approx 0.4771$; the expressions $\log 72$ and $\log_6 24$; we round to three decimal places
**Iščemo:** the approximate values of $\log 72$ and $\log_6 24$

:::formula
$\log (xy) = \log x + \log y$, $\;\log x^n = n \log x$, $\;\log_a b = \dfrac{\log b}{\log a}$
:::

**Rešitev:**

1. a) We factorise the number $72$ into primes: $72 = 8 \cdot 9 = 2^3 \cdot 3^2$.
2. $\log 72 = \log 2^3 + \log 3^2 = 3\log 2 + 2\log 3 \approx 3 \cdot 0.3010 + 2 \cdot 0.4771 = 0.9030 + 0.9542 = 1.8572$.
3. b) Change to the common logarithm: $\log_6 24 = \dfrac{\log 24}{\log 6}$.
4. We factorise: $24 = 2^3 \cdot 3$ and $6 = 2 \cdot 3$. So $\log 24 = 3\log 2 + \log 3 \approx 0.9030 + 0.4771 = 1.3801$ and $\log 6 = \log 2 + \log 3 \approx 0.7781$.
5. $\log_6 24 \approx \dfrac{1.3801}{0.7781} \approx 1.7737$, rounded $1.774$.
6. Does it make sense? $6^1 = 6$ and $6^2 = 36$, and the number $24$ lies in between, so $\log_6 24$ must be between $1$ and $2$. It fits.
7. Answer: $\log 72 \approx 1.857$ and $\log_6 24 \approx 1.774$.

### Example 4: your turn – pressure in the atmosphere

Air pressure falls with altitude: for every kilometre of altitude it decreases to about $88\,\%$ of its previous value. At ground level it is $1013\,\text{hPa}$, so at an altitude of $h$ (in km) the pressure is about $p = 1013 \cdot 0.88^h$ hectopascals. Meteorologists draw special charts for the layer with a pressure of $500\,\text{hPa}$. At what altitude is this layer?

**Podatki:** pressure at ground level $p_0 = 1013\,\text{hPa}$, factor $0.88$ per kilometre, the pressure we are looking for $p = 500\,\text{hPa}$
**Iščemo:** the altitude $h$ in kilometres

:::formula
$p = p_0 \cdot 0.88^h$; $\;a^x = b \iff x = \log_a b$; $\;\log_a b = \dfrac{\log b}{\log a}$
:::

**Rešitev:**

1. Equation: $1013 \cdot 0.88^h = 500$. We divide by $1013$: $0.88^h = \dfrac{500}{1013} \approx 0.4936$.
2. By definition, $h = \log_{0.88} 0.4936$. There is no such key, so we change to the common logarithm: $h = \dfrac{\log 0.4936}{\log 0.88}$.
3. Your turn: work out the quotient to two decimal places and check that it makes sense.

:::premisli
At what altitude is the layer with a pressure of $500\,\text{hPa}$?
---
$\log 0.4936 \approx -0.3066$ and $\log 0.88 \approx -0.0555$. Both logarithms are negative (the arguments are less than $1$), and the quotient is positive: $h \approx 5.52$. Does it make sense? $0.88^5 \approx 0.53$ and $0.88^6 \approx 0.46$, and the value we want, $0.4936$, lies in between, so $h$ is between $5$ and $6$. Answer: the layer with a pressure of $500\,\text{hPa}$ is at an altitude of about $5.5\,\text{km}$.
:::

### Example 5: the natural logarithm

Work out without a calculator a) $\ln \mathrm{e}^3 + \ln \dfrac{1}{\mathrm{e}}$ and b) $\mathrm{e}^{2\ln 3}$. With a calculator, solve c) the equation $\mathrm{e}^{2x - 1} = 5$; round the result to two decimal places.

**Podatki:** the expressions $\ln \mathrm{e}^3 + \ln \dfrac{1}{\mathrm{e}}$ and $\mathrm{e}^{2\ln 3}$; the equation $\mathrm{e}^{2x - 1} = 5$; we round to two decimal places
**Iščemo:** the values of the expressions and the solution $x$

:::formula
$\ln \mathrm{e}^x = x$, $\;\mathrm{e}^{\ln b} = b$, $\;n \ln x = \ln x^n$; $\;\mathrm{e}^x = b \iff x = \ln b$
:::

**Rešitev:**

1. a) $\ln \mathrm{e}^3 = 3$ and $\ln \dfrac{1}{\mathrm{e}} = \ln \mathrm{e}^{-1} = -1$, and the sum is $3 - 1 = 2$.
2. b) We move the coefficient $2$ into the exponent: $2\ln 3 = \ln 3^2 = \ln 9$.
3. b) So $\mathrm{e}^{2\ln 3} = \mathrm{e}^{\ln 9} = 9$.
4. c) By definition, $2x - 1 = \ln 5$, so $x = \dfrac{1 + \ln 5}{2}$.
5. c) With a calculator: $\ln 5 \approx 1.6094$ and $x \approx \dfrac{2.6094}{2} \approx 1.3047$, rounded $1.30$.
6. Test: $2 \cdot 1.3047 - 1 = 1.6094$ and $\mathrm{e}^{1.6094} \approx 5.000$.
7. Answer: a) $2$; b) $9$; c) $x \approx 1.30$.

### Example 6 (Higher Level): walking speed in cities

The table shows made-up data on the average walking speed of pedestrians in four cities:

| inhabitants $P$ | speed $v$ [m/s] |
|---|---|
| $1000$ | $1.10$ |
| $10\,000$ | $1.25$ |
| $100\,000$ | $1.40$ |
| $1\,000\,000$ | $1.55$ |

a) Build a model for $v$ as a function of $P$. b) What is $v$ in a city with $300\,000$ inhabitants? c) The horizontal axis of the graph is logarithmic. City M lies $0.3$ of a decade to the right of the mark $10^4$. How many inhabitants does it have, and what is $v$ there?

:::risba graf
opis: A graph with a logarithmic horizontal axis P: the marks 10³, 10⁴, 10⁵ and 10⁶ inhabitants are equally spaced. The vertical axis shows the walking speed in metres per second from 0.9 to 1.7. The four measured points (10³, 1.10), (10⁴, 1.25), (10⁵, 1.40) and (10⁶, 1.55) lie on the same straight line. The orange point M lies 0.3 of a decade to the right of the mark 10⁴, on the line at a speed of about 1.3; dashed lines connect it to both axes.
x: 2,5 .. 6,5 | 1 | P
y: 0,9 .. 1,7 | 0,1 | v
oznake: ne
oznakax: 3 | 10^3
oznakax: 4 | 10^4
oznakax: 5 | 10^5
oznakax: 6 | 10^6
oznakay: 1 | 1,0
oznakay: 1,2 | 1,2
oznakay: 1,4 | 1,4
oznakay: 1,6 | 1,6
f: 0.65 + 0.15*x | modra
točka: 3; 1,1
točka: 4; 1,25
točka: 5; 1,4
točka: 6; 1,55
črta: 4,3; 0,9 -> 4,3; 1,295 -> 2,5; 1,295 | oranžna črtkano
točka: 4,3; 1,295 | M | nad levo | oranžna
podnapis: Walking speed in m/s; the horizontal axis has a logarithmic scale
:::

**Podatki:** a table of four pairs $(P, v)$; $P = 300\,000$; M lies $0.3$ of a decade to the right of the mark $10^4$
**Iščemo:** a) the model $v(P)$, b) $v(300\,000)$, c) $P$ and $v$ for city M

:::formula
$v = A + B \log P$; a point $t$ decades to the right of the mark $10^n$ belongs to the number $10^{n + t}$
:::

**Rešitev:**

1. a) When $P$ is multiplied by $10$, $v$ increases by $0.15\,\mathrm{m/s}$: equal quotient, equal difference. So the model is $v = A + B \log P$.
2. a) From the first two rows: $A + 3B = 1.10$ and $A + 4B = 1.25$. We subtract: $B = 0.15$, then $A = 1.10 - 0.45 = 0.65$.
3. a) Test with the last row: $0.65 + 0.15 \cdot 6 = 1.55$. The model is $v = 0.65 + 0.15 \log P$ (in $\mathrm{m/s}$).
4. b) $\log 300\,000 \approx 5.4771$, so $v \approx 0.65 + 0.15 \cdot 5.4771 \approx 1.47\,\mathrm{m/s}$.
5. c) M lies at $\log P = 4 + 0.3 = 4.3$, so $P = 10^{4.3} \approx 19\,953$, about $20\,000$ inhabitants (since $\log 2 \approx 0.30$, this is a factor of $2$ above $10^4$).
6. c) The points lie on a straight line because $v$ is a linear function of $\log P$. At M we have $v = 0.65 + 0.15 \cdot 4.3 \approx 1.3\,\mathrm{m/s}$.
7. Answer: a) $v = 0.65 + 0.15 \log P$; b) about $1.47\,\mathrm{m/s}$; c) about $20\,000$ inhabitants and a speed of about $1.3\,\mathrm{m/s}$.

## Pogoste napake

- **The logarithm of a sum.** $\log (x + y) = \log x + \log y$ is not true. The rule for a sum of logarithms is about a **product**: $\log x + \log y = \log (xy)$. Test: $\log (10 + 10) = \log 20 \approx 1.30$, $\log 10 + \log 10 = 2$. There is no special rule for the logarithm of a sum.
- **The quotient of logarithms instead of the logarithm of a quotient.** $\dfrac{\log x}{\log y}$ is not equal to $\log \dfrac{x}{y}$. By the change of base, the first expression is $\log_y x$, while the second is $\log x - \log y$. Example: $\dfrac{\log 100}{\log 10} = 2$, but $\log \dfrac{100}{10} = 1$.
- **Swapping the numerator and denominator in the change of base (Higher Level).** $\log_2 8 = \dfrac{\log 2}{\log 8} = \dfrac{1}{3}$ is wrong. The argument goes into the numerator and the base into the denominator: $\log_2 8 = \dfrac{\log 8}{\log 2} = 3$. A quick check that it makes sense: $2^3 = 8$.
- **The square of a logarithm and the logarithm of a square.** $\left(\log x\right)^2$ is not the same as $\log x^2$. The rule $\log x^2 = 2\log x$ holds only when the exponent is on the argument. For $x = 1000$: $\left(\log 1000\right)^2 = 9$, $\log 1000^2 = 6$.
- **The logarithm of zero or of a negative number.** $\log_2 0 = 0$ or $\log_3 (-9) = -2$ is not true. The argument must be positive, because no power with a positive base is $0$ or negative. Also be careful: $\log_a 1 = 0$, not $1$, because $a^0 = 1$.

## Povzetek

**Definition** ($a > 0$, $a \ne 1$, $b > 0$):

$$\log_a b = x \iff a^x = b$$

- **A logarithm is an exponent.**

$$\log_a 1 = 0, \quad \log_a a = 1$$

$$\log_a a^x = x, \quad a^{\log_a b} = b$$

- **Common**: $\log b = \log_{10} b$.
- **Natural**: $\ln b = \log_{\mathrm{e}} b$.

**Rules:**

$$\log_a (xy) = \log_a x + \log_a y$$

$$\log_a \frac{x}{y} = \log_a x - \log_a y$$

$$\log_a x^n = n \log_a x$$

$$\log_a \sqrt[n]{x} = \frac{1}{n}\log_a x$$

- There is no rule for the logarithm of a sum or a difference.

**Change of base** (Higher Level):

$$\log_a b = \frac{\log_c b}{\log_c a} = \frac{\log b}{\log a}$$

## Ponovitev

**Formule**
- $\log_a b = x \iff a^x = b$; $a > 0$, $a \ne 1$, $b > 0$ (learn by heart)
- $\log_a 1 = 0$, $\;\log_a a = 1$, $\;a^{\log_a b} = b$ (learn by heart)
- $\log_a (xy) = \log_a x + \log_a y$ (learn by heart)
- $\log_a \dfrac{x}{y} = \log_a x - \log_a y$ (learn by heart)
- $\log_a x^n = n \log_a x$ (learn by heart)
- (Higher Level) change of base: $\log_a b = \dfrac{\log_c b}{\log_c a}$ (formula sheet, Higher Level)

**Postopek**
1. Check the conditions: the base is positive and different from $1$, the argument is positive.
2. If possible, write the logarithm as an exponent: $a^x = b$.
3. Combine sums and differences of logarithms to the same base into one logarithm.
4. Move the exponent of the argument in front of the logarithm.
5. With different bases, use the change of base (Higher Level).

**Pazi na**
- $\log (x + y) \ne \log x + \log y$ (in general): there is no rule for a sum.
- $\dfrac{\log x}{\log y}$ is not $\log \dfrac{x}{y}$ but $\log_y x$.
- $\left(\log x\right)^2 \ne \log x^2$ (in general): only the exponent of the argument goes in front of the logarithm.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Without a calculator, work out the value of the expression $\log_2 24 + \log_2 \dfrac{2}{3} - \log_5 \sqrt{5}$.

**Rešitev:**

1. We combine the logarithms to base $2$: $\log_2 24 + \log_2 \dfrac{2}{3} = \log_2 \left(24 \cdot \dfrac{2}{3}\right) = \log_2 16 = 4$.
2. Since $\sqrt{5} = 5^{\frac{1}{2}}$, we have $\log_5 \sqrt{5} = \dfrac{1}{2}$.
3. The value of the expression is $4 - \dfrac{1}{2} = \dfrac{7}{2}$.
4. Answer: the value of the expression is $\dfrac{7}{2}$.

**Točkovanje:** 1 mark for combining into $\log_2 16$ (or $\log_2 16 = 4$); 1 mark for $\log_5 \sqrt{5} = \dfrac{1}{2}$; 1 mark for the result $\dfrac{7}{2}$.

### Question 2: shorter structured question, 8 marks, Paper 2 (with a calculator)

We calculate the loudness of a sound $L$ in decibels with the formula $L = 10 \log \dfrac{I}{I_0}$, where $I$ is the sound intensity in $\mathrm{W/m^2}$ and $I_0 = 10^{-12}\,\mathrm{W/m^2}$ is the sound intensity at the threshold of hearing.

a) What is the loudness of a conversation with intensity $I = 10^{-6}\,\mathrm{W/m^2}$? (2 marks)
b) What is the loudness of a vacuum cleaner with intensity $I = 3.2 \cdot 10^{-5}\,\mathrm{W/m^2}$? Round the result to a tenth of a decibel. (2 marks)
c) What is the intensity of a sound with a loudness of $85\,\mathrm{dB}$? Give the result to three significant figures. (2 marks)
d) By how many decibels does the loudness increase if we increase the sound intensity by a factor of $5$? Round the result to a tenth of a decibel. (2 marks)

**Rešitev:**

1. a) $\dfrac{I}{I_0} = \dfrac{10^{-6}}{10^{-12}} = 10^6$, so $L = 10 \log 10^6 = 10 \cdot 6 = 60\,\mathrm{dB}$.
2. b) $\dfrac{I}{I_0} = \dfrac{3.2 \cdot 10^{-5}}{10^{-12}} = 3.2 \cdot 10^7$.
3. b) $L = 10 \log \left(3.2 \cdot 10^7\right) = 10 \left(\log 3.2 + 7\right) \approx 10 \cdot 7.50515 \approx 75.05$, rounded $75.1\,\mathrm{dB}$.
4. c) From $10 \log \dfrac{I}{I_0} = 85$ it follows that $\log \dfrac{I}{I_0} = 8.5$, and by the definition of the logarithm $\dfrac{I}{I_0} = 10^{8.5}$.
5. c) $I = 10^{-12} \cdot 10^{8.5} = 10^{-3.5} \approx 3.162 \cdot 10^{-4}$, rounded $3.16 \cdot 10^{-4}\,\mathrm{W/m^2}$.
6. d) At the intensity $5I$ the loudness is $10 \log \dfrac{5I}{I_0} = 10 \log 5 + 10 \log \dfrac{I}{I_0}$, which is $10 \log 5$ more than before.
7. d) $10 \log 5 \approx 10 \cdot 0.69897 \approx 6.99$, rounded $7.0\,\mathrm{dB}$, regardless of the initial intensity.
8. Answer: a) $60\,\mathrm{dB}$; b) $75.1\,\mathrm{dB}$; c) $3.16 \cdot 10^{-4}\,\mathrm{W/m^2}$; d) by about $7.0\,\mathrm{dB}$.

**Točkovanje:** a) 1 mark for $\dfrac{I}{I_0} = 10^6$; 1 mark for $60\,\mathrm{dB}$; b) 1 mark for substituting the ratio $3.2 \cdot 10^7$; 1 mark for $75.1\,\mathrm{dB}$; c) 1 mark for $\dfrac{I}{I_0} = 10^{8.5}$; 1 mark for $3.16 \cdot 10^{-4}\,\mathrm{W/m^2}$; d) 1 mark for using the rule for the logarithm of a product (the difference $10 \log 5$); 1 mark for $7.0\,\mathrm{dB}$.

### Question 3 (Higher Level): structured question, 11 marks, Paper 1 (no calculator)

Let $r = \log_2 3$.

a) Express $\log_2 18$ and $\log_2 \dfrac{9}{16}$ in terms of $r$. (2 marks)
b) Express $\log_3 2$ and $\log_{18} 12$ in terms of $r$. (3 marks)
c) Express $\log_8 \sqrt{27}$ in terms of $r$. (2 marks)
d) Show that $\log_2 3 \cdot \log_3 4 \cdot \log_4 5 \cdot \log_5 6 \cdot \log_6 7 \cdot \log_7 8 = 3$. (2 marks)
e) On a logarithmic scale, the mark of every number greater than $1$ lies as many centimetres to the right of the mark of the number $1$ as its logarithm to base $2$. Express in terms of $r$ where the marks of the numbers $3$ and $12$ lie, and find out which number has its mark exactly halfway between them. (2 marks)

**Rešitev:**

1. a) $\log_2 18 = \log_2 (2 \cdot 3^2) = \log_2 2 + 2\log_2 3 = 1 + 2r$.
2. a) $\log_2 \dfrac{9}{16} = \log_2 3^2 - \log_2 2^4 = 2r - 4$.
3. b) By changing to base $2$: $\log_3 2 = \dfrac{\log_2 2}{\log_2 3} = \dfrac{1}{r}$.
4. b) $\log_{18} 12 = \dfrac{\log_2 12}{\log_2 18} = \dfrac{\log_2 (2^2 \cdot 3)}{1 + 2r} = \dfrac{2 + r}{1 + 2r}$, where we took the denominator from a).
5. c) $\sqrt{27} = 3^{\frac{3}{2}}$ and $8 = 2^3$, so $\log_8 \sqrt{27} = \dfrac{\log_2 3^{\frac{3}{2}}}{\log_2 8} = \dfrac{\frac{3}{2}r}{3} = \dfrac{r}{2}$.
6. d) We write each factor with common logarithms: $\log_k (k + 1) = \dfrac{\log (k + 1)}{\log k}$ for $k = 2, 3, \ldots, 7$.
7. d) The product is $\dfrac{\log 3}{\log 2} \cdot \dfrac{\log 4}{\log 3} \cdot \dfrac{\log 5}{\log 4} \cdot \dfrac{\log 6}{\log 5} \cdot \dfrac{\log 7}{\log 6} \cdot \dfrac{\log 8}{\log 7}$. Each numerator cancels with the denominator of the next factor.
8. d) This leaves $\dfrac{\log 8}{\log 2} = \log_2 8 = 3$, which is what we wanted to show.
9. e) The mark of the number $3$ lies $\log_2 3 = r$ centimetres to the right of the mark of the number $1$, and the mark of the number $12$ lies $\log_2 12 = 2 + r$ centimetres to the right (as in b)).
10. e) The midpoint between the marks lies $\dfrac{r + (2 + r)}{2} = 1 + r$ centimetres to the right of the mark of the number $1$. Since $1 + r = \log_2 2 + \log_2 3 = \log_2 6$, the mark there is that of the number $6$, not of the arithmetic mean $\dfrac{3 + 12}{2} = 7.5$.
11. Answer: a) $1 + 2r$ and $2r - 4$; b) $\dfrac{1}{r}$ and $\dfrac{2 + r}{1 + 2r}$; c) $\dfrac{r}{2}$; d) the product equals $3$; e) the marks lie $r$ and $2 + r$ centimetres to the right of the mark of the number $1$, and halfway between them is the mark of the number $6$.

**Točkovanje:** a) 1 mark for $1 + 2r$; 1 mark for $2r - 4$; b) 1 mark for $\log_3 2 = \dfrac{1}{r}$; 1 mark for the change of base $\log_{18} 12 = \dfrac{\log_2 12}{\log_2 18}$; 1 mark for $\dfrac{2 + r}{1 + 2r}$; c) 1 mark for changing to base $2$ with $\log_2 \sqrt{27} = \dfrac{3}{2}r$; 1 mark for $\dfrac{r}{2}$; d) 1 mark for writing the factors by changing to a common base; 1 mark for cancelling to $\log_2 8 = 3$; e) 1 mark for the positions $r$ and $2 + r$; 1 mark for the number $6$ with the justification $1 + r = \log_2 6$.

### Oral question 1

:::premisli
Define the logarithm of a number $b$ to base $a$ and state the conditions that $a$ and $b$ must satisfy.
---
The logarithm of a number $b$ to base $a$ is the exponent $x$ to which we must raise $a$ to get $b$: $\log_a b = x \iff a^x = b$. The base must be positive and different from $1$. The argument $b$ must be positive, because a power with a positive base is always positive. The logarithm itself can be any real number.
:::

### Oral question 2

:::premisli
Prove the rule for the logarithm of a product $\log_a (xy) = \log_a x + \log_a y$ for positive numbers $x$ and $y$.
---
Let $u = \log_a x$ and $v = \log_a y$. By the definition of the logarithm, $x = a^u$ and $y = a^v$. By the rule for multiplying powers with the same base, $xy = a^u \cdot a^v = a^{u+v}$. By the definition of the logarithm, therefore, $\log_a (xy) = u + v = \log_a x + \log_a y$.
:::

### Oral question 3

:::premisli
(Higher Level) Derive the change of base formula for logarithms and explain why we need it with a calculator.
---
Let $x = \log_a b$, so $a^x = b$. We take logarithms of both sides to a new base $c$, where $c > 0$ and $c \ne 1$, and by the rule for the logarithm of a power we get $x \cdot \log_c a = \log_c b$. Since $a \ne 1$, we have $\log_c a \ne 0$, so we may divide and get $\log_a b = \dfrac{\log_c b}{\log_c a}$. A calculator usually has only the common and natural logarithms, so we use this formula to work out a logarithm to any base.
:::

## Drugače: Na sliki

Draw a table of powers of $2$ and read it in both directions:

| exponent $x$ | power $2^x$ |
|---|---|
| $-2$ | $\frac{1}{4}$ |
| $-1$ | $\frac{1}{2}$ |
| $0$ | $1$ |
| $1$ | $2$ |
| $2$ | $4$ |
| $3$ | $8$ |
| $4$ | $16$ |
| $5$ | $32$ |

If you read from left to right, you raise to a power. If you read from right to left, you take the logarithm: to the left of $16$ is the exponent $4$, so $\log_2 16 = 4$. The number $5$ is missing from the right-hand column; it lies between $4$ and $8$, so $\log_2 5$ is between $2$ and $3$.

You can do the same on the graph of the function $y = 2^x$: instead of going vertically from the $x$-axis to the curve, you go from the $y$-axis (at the height $5$) horizontally to the curve and then vertically down to the $x$-axis. The x-coordinate you read, about $2.32$, is $\log_2 5$. If you reflect the graph in the line $y = x$, the bisector of the first and third quadrants, you get a curve from which you can read logarithms vertically. The interactive simulation below (“The logarithm as an inverse function”) shows this.

## Drugače: Iz vsakdanjega življenja

**Acidity (pH).** Chemists describe the acidity of a solution with the number $\mathrm{pH} = -\log c$, where $c$ is the amount concentration of oxonium ions $\mathrm{H_3O^+}$ in $\text{mol/L}$. At $c = 0.001\,\text{mol/L} = 10^{-3}\,\text{mol/L}$ we have $\mathrm{pH} = -(-3) = 3$, similar to vinegar. Pure water has $c = 10^{-7}\,\text{mol/L}$ and $\mathrm{pH} = 7$. Even clean rain is slightly acidic ($\mathrm{pH} \approx 5.6$), and acid rain has an even lower pH. Because the scale is logarithmic, a solution with $\mathrm{pH} = 3$ is **ten times** as acidic as a solution with $\mathrm{pH} = 4$, not just a little more.

**Decibels.** We calculate the loudness of a sound in decibels with $L = 10 \log \dfrac{I}{I_0}$, where $I$ is the sound intensity and $I_0$ is the intensity at the threshold of hearing. If you double the intensity (for example, two identical loudspeakers instead of one), the loudness increases by $10 \log 2 \approx 3\,\text{dB}$; it does not double. The rule for the logarithm of a product is at work here: $\log \dfrac{2I}{I_0} = \log 2 + \log \dfrac{I}{I_0}$.

We use logarithms wherever quantities differ by many orders of magnitude, because they compress them onto a clear scale.

## Drugače: Korak za korakom s številkami

**Expand $\log_a \dfrac{x^3 \sqrt{y}}{z^2}$ for $x, y, z > 0$.**

1. Quotient: $\log_a \left(x^3 \sqrt{y}\right) - \log_a z^2$.
2. Product in the numerator: $\log_a x^3 + \log_a \sqrt{y} - \log_a z^2$.
3. Powers: $\sqrt{y} = y^{\frac{1}{2}}$, so we get $3\log_a x + \dfrac{1}{2}\log_a y - 2\log_a z$.

**Work out $\log_3 20$ with a calculator (Higher Level).**

1. If the calculator has only “log” and “ln”, we use the change of base: $\log_3 20 = \dfrac{\log 20}{\log 3}$.
2. $\log 20 \approx 1.30103$ and $\log 3 \approx 0.47712$.
3. We divide: $\dfrac{1.30103}{0.47712} \approx 2.7268$.
4. We check that it makes sense: $3^2 = 9 < 20 < 27 = 3^3$, so the result must be between $2$ and $3$.
5. With the natural logarithm we get the same: $\dfrac{\ln 20}{\ln 3} \approx \dfrac{2.99573}{1.09861} \approx 2.7268$.

## Drugače: Bolj natančno

**The logarithm is well defined.** For $a > 0$, $a \ne 1$ the function $x \mapsto a^x$ is strictly monotonic and its range is the interval $(0, \infty)$. So for every $b > 0$ there is **exactly one** $x$ such that $a^x = b$. This is the number we denote by $\log_a b$. Existence is guaranteed by the range, and uniqueness by monotonicity. For $a = 1$ the equation $1^x = b$ would be solvable only when $b = 1$, and then with any $x$, so the base $1$ is not allowed.

**Proof of the rule for a power.** Let $u = \log_a x$, so $x = a^u$. Then $x^n = \left(a^u\right)^n = a^{nu}$, so $\log_a x^n = nu = n\log_a x$. We get the rule for a quotient from the rules for a product and a power: $\log_a \dfrac{x}{y} = \log_a \left(x \cdot y^{-1}\right) = \log_a x - \log_a y$.

**Consequences of the change of base (Higher Level).** If we take $c = b$ in the formula (for $b \ne 1$), we get $\log_a b = \dfrac{1}{\log_b a}$. We also have $\log_{a^k} b = \dfrac{1}{k}\log_a b$, for example $\log_4 8 = \dfrac{1}{2}\log_2 8 = \dfrac{3}{2}$, which agrees with Example 1. Because logarithms to base $a$ are proportional to logarithms to base $c$ ($\log_a b = \dfrac{1}{\log_c a} \cdot \log_c b$ for every $b > 0$), a single base is enough on a calculator.

## Preveri se

? Which statement is true for all $x, y > 0$?
- $\log (x + y) = \log x + \log y$
~ The rule for a sum of logarithms is about a product. There is no rule for the logarithm of a sum: $\log 20 \approx 1.30$, $\log 10 + \log 10 = 2$.
+ $\log (xy) = \log x + \log y$
- $\dfrac{\log x}{\log y} = \log \dfrac{x}{y}$
~ By the change of base, the quotient of logarithms is $\log_y x$, not the logarithm of the quotient: $\dfrac{\log 100}{\log 10} = 2$, $\log 10 = 1$.
- $(\log x)^2 = 2\log x$
~ You may move the exponent in front of the logarithm only if it is on the argument: $\log x^2 = 2\log x$. For $x = 1000$ we have $(\log x)^2 = 9$, $2\log x = 6$.
> The logarithm of a product is the sum of the logarithms, because the exponents are added when powers with the same base are multiplied.

? What is $\log_2 12 - \log_2 3$?
- $\log_2 9$
~ A difference of logarithms is not the logarithm of the difference $12 - 3$ but the logarithm of the quotient.
+ $2$
- $4$
~ $\dfrac{12}{3} = 4$ is the argument. You still have to take the logarithm: $\log_2 4 = 2$.
- $\log_2 36$
~ You multiplied the arguments; that is right for a sum of logarithms, not for a difference.
> A difference of logarithms is the logarithm of the quotient: $\log_2 \dfrac{12}{3} = \log_2 4 = 2$.

? A classmate calculated (incorrectly): $\log_3 (9 \cdot 27) = \log_3 9 \cdot \log_3 27 = 2 \cdot 3 = 6$. Where is the mistake?
- $\log_3 27$ is not $3$
~ It is: $3^3 = 27$. The mistake is already in the first step.
+ the logarithm of a product is the sum of the logarithms, the correct result is $2 + 3 = 5$
- there is no mistake, the result is $6$
~ Check: $3^6 = 729$, $9 \cdot 27 = 243 = 3^5$. The result $6$ is wrong.
- the mistake is in $2 \cdot 3$, the correct calculation is $2^3 = 8$
~ We do not raise logarithms to the power of each other. The problem is not in the arithmetic but in the wrong rule.
> $\log_3 (9 \cdot 27) = \log_3 9 + \log_3 27 = 2 + 3 = 5$; indeed $3^5 = 243 = 9 \cdot 27$.

? Compare $\log_2 7$ and $\log_3 7$. Which is true?
+ $\log_2 7 > \log_3 7$
- $\log_2 7 < \log_3 7$
~ A larger base does not mean a larger logarithm. You have to raise a larger base to a smaller power to get the same number.
- they are equal, because the argument is the same
~ The logarithm also depends on the base: $\log_2 4 = 2$, $\log_4 4 = 1$.
- they cannot be compared without a calculator
~ It is enough to estimate: $2^2 < 7 < 2^3$ and $3^1 < 7 < 3^2$.
> $\log_2 7$ is between $2$ and $3$, while $\log_3 7$ is between $1$ and $2$. Change of base: $\log_2 7 \approx 2.807$, $\log_3 7 \approx 1.771$.

? The acidity of rain is measured by $\mathrm{pH} = -\log c$, where $c$ is the concentration of oxonium ions. Clean rain has $\mathrm{pH} = 5.6$, and acid rain over a polluted city has $\mathrm{pH} = 4.6$. How many times as large is $c$ in the acid rain?
- larger by $1$, since the pH differs only by $1$
~ The scale is logarithmic: a difference of logarithms of $1$ means a quotient of the numbers of $10$, not a difference of $1$.
- $\dfrac{5.6}{4.6} \approx 1.2$ times
~ You must not divide the pH values, because they are logarithms. You get the quotient of the concentrations from the difference of the logarithms.
+ $10$ times
- $100$ times
~ It would be $100$ times as large if the pH differed by $2$, because $\log 100 = 2$.
> Let $c_1$ be the concentration in the acid rain and $c_2$ in the clean rain: $\log c_1 - \log c_2 = -4.6 + 5.6 = 1$, so $\log \dfrac{c_1}{c_2} = 1$ and $\dfrac{c_1}{c_2} = 10$.

? (no calculator) What is $\ln \mathrm{e}^4 + \mathrm{e}^{\ln 3} - \ln 1$?
= 7 | 0
~ 6 | You used $\ln 1 = 1$. The correct value is $\ln 1 = 0$, because $\mathrm{e}^0 = 1$.
~ 8 | You used $\ln 1 = -1$. The correct value is $\ln 1 = 0$, because $\mathrm{e}^0 = 1$.
> $\ln \mathrm{e}^4 = 4$, $\mathrm{e}^{\ln 3} = 3$ and $\ln 1 = 0$, so the value is $4 + 3 - 0 = 7$.

? (Higher Level) On a logarithmic scale, the marks $1$, $10$, $100$ and $1000$ are $3\,\text{cm}$ apart. A point lies $2.1\,\text{cm}$ to the right of the mark $10$. To which number does it belong? Round the result to a whole number.
= 50 | 1
~ 73 | You read the scale as an ordinary one: $10 + 0.7 \cdot 90 = 73$. On a logarithmic scale, $0.7$ of a decade means a factor of $10^{0.7}$.
~ 1.7 | This is $\log b$; you still have to raise 10 to this power: $10^{1.7}$.
> $2.1\,\text{cm}$ is $\dfrac{2.1}{3} = 0.7$ of a decade. The point lies at $\log b = 1 + 0.7 = 1.7$, so $b = 10^{1.7} \approx 50$.

? (Higher Level) We have $y = A + B \log x$. When $x = 10$, $y = 7$, and when $x = 100$, $y = 11$. What is $y$ when $x = 50$? Round the result to two decimal places.
= 9.80 | 0.01
~ 8.78 | You interpolated linearly in $x$, but the model is linear in $\log x$.
> From $A + B = 7$ and $A + 2B = 11$ it follows that $B = 4$ and $A = 3$. So $y = 3 + 4 \log 50 \approx 3 + 4 \cdot 1.6990 \approx 9.80$.

:::simboli
a | base of the logarithm | | | $a > 0$, $a \ne 1$
b | argument of the logarithm | | | $b > 0$
x | logarithm of the number $b$ (exponent) | x = \log_a b | | in the rules and in the model $y = A + B \log x$ (block 9), any positive number
y | a positive number | | | in the model $y = A + B \log x$ (block 9), the dependent quantity
c | new base | | | $c > 0$, $c \ne 1$; for pH, the concentration of $\mathrm{H_3O^+}$ in mol/L
n | a real number (exponent) | | | for a root, a natural number, $n \ge 2$
m | exponent in a power | | |
u | exponent of a power with base $a$ | u = \log_a x | | 
p | air pressure at altitude $h$ | p = p_0 \cdot 0.88^h | hPa |
p_0 | air pressure at ground level | | hPa | $1013\,\mathrm{hPa}$
h | altitude | | km |
L | loudness of the sound | L = 10 \log \frac{I}{I_0} | dB |
I | sound intensity | | W/m² |
I_0 | sound intensity at the threshold of hearing | | W/m² | $10^{-12}\,\mathrm{W/m^2}$
r | short for $\log_2 3$ (For the Matura, question 3) | r = \log_2 3 | |
k | base of a factor in the product (For the Matura, question 3 d) | | | $k = 2, 3, \ldots, 7$
\mathrm{e} | base of the natural logarithm | | | $\mathrm{e} \approx 2.718$
t | number of decades to the right of a main mark on a logarithmic scale | | |
A, B | parameters of the logarithmic model | y = A + B \log x | |
P | number of inhabitants of the city | | |
v | exponent of a power with base $a$ ($v = \log_a y$); in Example 6, the average walking speed in m/s | | | in Example 6, $v = 0.65 + 0.15 \log P$
:::

<<RACUN
vrednost: 24*2/3 | 16
vrednost: log(24, 2)+log(2/3, 2)-log(sqrt(5), 5) | 7/2
vrednost: 10*log(10^(-6)/10^(-12), 10) | 60
vrednost: 3.2*10^(-5)/10^(-12) | 3.2*10^7
vrednost: 10*log(3.2*10^(-5)/10^(-12), 10) | 75.05
vrednost: 10^(-12)*10^8.5 | 3.162*10^(-4)
vrednost: 10*log(5, 10) | 6.99
enako: log(18, 2) | 1+2*log(3, 2)
enako: log(9/16, 2) | 2*log(3, 2)-4
enako: log(2, 3) | 1/log(3, 2)
enako: log(12, 18) | (2+log(3, 2))/(1+2*log(3, 2))
enako: log(sqrt(27), 8) | log(3, 2)/2
vrednost: log(3, 2)*log(4, 3)*log(5, 4)*log(6, 5)*log(7, 6)*log(8, 7) | 3
enako: log(12, 2) | 2+log(3, 2)
enako: (log(3, 2)+log(12, 2))/2 | log(6, 2)
vrednost: (3+12)/2 | 7.5
vrednost: log(20) | 3.00
resi: 3^x=20 | x | 2.73
vrednost: log(exp(3))+log(1/exp(1)) | 2
vrednost: exp(2*log(3)) | 9
vrednost: (1+log(5))/2 | 1.3047
resi: exp(2*x-1)=5 | x | 1.30
vrednost: log(2, 10) | 0.301
vrednost: log(3, 10) | 0.477
vrednost: log(5, 10) | 0.699
vrednost: 10^1.5 | 31.6
vrednost: 1.25-1.10 | 0.15
vrednost: 1.10-3*0.15 | 0.65
vrednost: 0.65+0.15*log(1000000, 10) | 1.55
vrednost: 0.65+0.15*log(300000, 10) | 1.47
vrednost: 10^4.3 | 19952.6
vrednost: 0.65+0.15*4.3 | 1.295
vrednost: log(exp(4))+exp(log(3))-log(1) | 7
vrednost: 10^(1+2.1/3) | 50.1
vrednost: 3+4*log(50, 10) | 9.80
>>
