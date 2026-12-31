---
izvirnik: 29ef1356fbb8
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

*(Higher Level) The Matura tests integration by parts and integration by splitting into partial fractions only at Higher Level.*

In 1569 the Flemish cartographer Gerardus Mercator published a map of the world on which a route with a constant compass bearing is a straight line. A sailor could simply read off the course with a ruler. For the map to preserve angles, Mercator had to space the parallels further and further apart towards the poles.

How far from the equator must each parallel be? Accurate tables were later calculated by the English mathematician Edward Wright: he added up a very large number of small pieces, minute by minute of latitude. Today we would say that he was calculating an integral. In the 17th century it turned out that this integral has a simple form with a logarithm. In the proof published by Isaac Barrow in 1670, the key step is splitting a fraction into two simpler ones, **partial fractions**.

This is one of the two methods in this lesson. The other, **integration by parts** (also known by its Latin name *per partes*), is the rule for the derivative of a product read backwards. Both solve integrals where the basic table fails.

## Razlaga

**1. A tempting shortcut.** We integrate a sum term by term. Can we treat a product in the same way? Let us try with $\int x\,e^x\,dx$:

$\int x\,dx \cdot \int e^x\,dx = \frac{x^2}{2}\,e^x$ (wrong).

Check by differentiating with the product rule: $\left(\frac{x^2}{2}\,e^x\right)' = x\,e^x + \frac{x^2}{2}\,e^x$. We got one term too many. The integral of a product is **not** the product of the integrals, just as the derivative of a product is not the product of the derivatives.

**2. The repair: the product rule backwards.** For functions $u$ and $v$

$$(u\,v)' = u'\,v + u\,v'$$

Let us integrate both sides: $u\,v = \int u'\,v\,dx + \int u\,v'\,dx$. When we make the second integral the subject, we get the formula for **integration by parts**:

$$\int u\,v'\,dx = u\,v - \int u'\,v\,dx$$

We replace the integral of a product with another integral. The method pays off when the new integral is easier than the original one.

**3. The first integral to the end.** For $\int x\,e^x\,dx$ we choose $u = x$ and $v' = e^x$. Then $u' = 1$ and $v = e^x$:

$$\int x\,e^x\,dx = x\,e^x - \int e^x\,dx = x\,e^x - e^x + C$$

Check: $(x\,e^x - e^x)' = e^x + x\,e^x - e^x = x\,e^x$. Correct.

In the simulation below (“Family of antiderivatives”) choose a function and move the slider C. Notice that the graph of the antiderivative only shifts up or down, while its gradient at every point stays equal to $f(x)$. That is why we write every result, including those from integration by parts, with $+ C$.

**4. How to choose $u$.** For $u$ take the part that becomes simpler when differentiated: a polynomial (its degree goes down) or $\ln x$ (it becomes $\frac{1}{x}$). For $v'$ take the part that you know how to integrate and that does not get more complicated: $e^x$, $\sin x$, $\cos x$.

:::premisli
What would happen with $\int x\,e^x\,dx$ if you chose the other way round, $u = e^x$ and $v' = x$? Predict before you calculate.
---
You would get $v = \frac{x^2}{2}$ and $\int x\,e^x\,dx = \frac{x^2}{2}\,e^x - \int \frac{x^2}{2}\,e^x\,dx$. The equality is correct, but the new integral has a higher power of $x$ than the original one, so it is harder. The choice of $u$ decides whether the calculation moves towards the end or away from it.
:::

**5. A hidden product.** There is no rule in the table for $\int \ln x\,dx$. We write it as $\int \ln x \cdot 1\,dx$ and choose $u = \ln x$, $v' = 1$. Then $u' = \frac{1}{x}$ and $v = x$:

$$\int \ln x\,dx = x \ln x - \int x \cdot \frac{1}{x}\,dx = x \ln x - x + C$$

**6. Two steps.** For $\int x^2\,e^x\,dx$ the $x^2$ is reduced to $2x$ after the first step, and you solve the new integral $\int 2x\,e^x\,dx$ by parts once more. This is what happens in Example 4.

**7. Another tempting shortcut.** With fractions this suggests itself: $\int \frac{dx}{x^2 - 1} = \ln\lvert x^2 - 1\rvert + C$ (wrong). The derivative of the right-hand side is $\frac{2x}{x^2 - 1}$, not $\frac{1}{x^2 - 1}$. You get the logarithm of the denominator only when the numerator is the derivative of the denominator.

The repair is **splitting into partial fractions**. We factorise the denominator, $x^2 - 1 = (x - 1)(x + 1)$, and look for numbers $A$ and $B$ such that

$$\frac{1}{x^2 - 1} = \frac{A}{x - 1} + \frac{B}{x + 1}$$

We multiply by $(x - 1)(x + 1)$ and get $1 = A(x + 1) + B(x - 1)$. For $x = 1$ we are left with $1 = 2A$, so $A = \frac{1}{2}$. For $x = -1$ we are left with $1 = -2B$, so $B = -\frac{1}{2}$. Each partial fraction integrates to a logarithm:

$$\int \frac{dx}{x^2 - 1} = \frac{1}{2} \ln\lvert x - 1\rvert - \frac{1}{2} \ln\lvert x + 1\rvert + C$$

The formula holds on every interval that does not contain $1$ or $-1$.

Use the table to help you; $k$ and $a$ are real numbers:

| fraction | antiderivative |
|---|---|
| $\frac{1}{x - a}$ | $\ln\lvert x - a\rvert$ |
| $\frac{k}{x - a}$ | $k \ln\lvert x - a\rvert$ |
| $\frac{1}{a - x}$ | $-\ln\lvert a - x\rvert$ |

Watch the minus in the last row: it comes from the new variable $t = a - x$, $dt = -dx$.

**8. Division first.** The splitting above works when the degree of the numerator is less than the degree of the denominator.

:::premisli
Why can the form $\frac{A}{x - 1} + \frac{B}{x + 1}$ never equal $\frac{x^2 + 1}{x^2 - 1}$, whatever you choose for $A$ and $B$?
---
For very large $x$ the sum $\frac{A}{x - 1} + \frac{B}{x + 1}$ tends to $0$, while the fraction $\frac{x^2 + 1}{x^2 - 1}$ tends to $1$. When the numerator and denominator have the same degree, a polynomial part is “hiding” in the fraction, and we first separate it by division.
:::

We write the numerator as $(x^2 - 1) + 2$, so division gives $\frac{x^2 + 1}{x^2 - 1} = 1 + \frac{2}{x^2 - 1}$. The splitting of the remainder is twice the splitting from point 7: $\frac{2}{x^2 - 1} = \frac{1}{x - 1} - \frac{1}{x + 1}$. So

$$\int \frac{x^2 + 1}{x^2 - 1}\,dx = x + \ln\lvert x - 1\rvert - \ln\lvert x + 1\rvert + C$$

Whatever the method, the same holds as before: you check every result by differentiating.

## Rešeni primeri

### Example 1 (easier): a polynomial times sine

Calculate $\int x \sin x\,dx$.

**Podatki:** integrand $x \sin x$
**Iščemo:** the indefinite integral $\int x \sin x\,dx$

:::formula
$\int u\,v'\,dx = u\,v - \int u'\,v\,dx$
:::

**Rešitev:**

1. We choose $u = x$ (it becomes $1$ when differentiated) and $v' = \sin x$.
2. Then $u' = 1$ and $v = -\cos x$, because $(-\cos x)' = \sin x$.
3. We substitute: $\int x \sin x\,dx = -x \cos x - \int (-\cos x)\,dx = -x \cos x + \int \cos x\,dx$.
4. The last integral is in the table: $\int \cos x\,dx = \sin x + C$.
5. Check: $(-x \cos x + \sin x)' = -\cos x + x \sin x + \cos x = x \sin x$.
6. Answer: $\int x \sin x\,dx = -x \cos x + \sin x + C$.

### Example 2: a fraction with two linear factors

Calculate $\int \frac{x + 5}{x^2 + x - 2}\,dx$.

**Podatki:** integrand $\frac{x + 5}{x^2 + x - 2}$; the degree of the numerator is $1$, the degree of the denominator $2$
**Iščemo:** the indefinite integral

:::formula
$\frac{x + 5}{(x - 1)(x + 2)} = \frac{A}{x - 1} + \frac{B}{x + 2}$, then $\int \frac{k}{x - a}\,dx = k \ln\lvert x - a\rvert + C$
:::

**Rešitev:**

1. Division is not needed, because the degree of the numerator is lower.
2. Factorising the denominator: $x^2 + x - 2 = (x - 1)(x + 2)$, because the zeros are $1$ and $-2$ (check: $1 + 1 - 2 = 0$ and $4 - 2 - 2 = 0$).
3. We multiply the form by the denominator: $x + 5 = A(x + 2) + B(x - 1)$.
4. For $x = 1$: $6 = 3A$, so $A = 2$. For $x = -2$: $3 = -3B$, so $B = -1$.
5. We integrate term by term: $\int \frac{2}{x - 1}\,dx - \int \frac{1}{x + 2}\,dx = 2\ln\lvert x - 1\rvert - \ln\lvert x + 2\rvert + C$.
6. Check: the derivative is $\frac{2}{x - 1} - \frac{1}{x + 2}$; over a common denominator the numerator is $2(x + 2) - (x - 1) = x + 5$.
7. Answer: $\int \frac{x + 5}{x^2 + x - 2}\,dx = 2\ln\lvert x - 1\rvert - \ln\lvert x + 2\rvert + C$.

### Example 3 (harder): a parallel on Mercator's map

On a Mercator map drawn to the scale of a globe with radius $R = 10\,\mathrm{cm}$, the parallel at latitude $\varphi$ is at a distance $y = R \cdot F(\sin\varphi)$ from the equator. Here $F$ is the antiderivative of $\frac{1}{1 - s^2}$ for which $F(0) = 0$. How far from the equator is the $46^\circ$ parallel (approximately Ljubljana) on the map? Compare it with the length of the arc from the equator to this parallel on the globe.

**Podatki:** $R = 10\,\mathrm{cm}$, $\varphi = 46^\circ$, $y = R \cdot F(\sin\varphi)$, $F'(s) = \frac{1}{1 - s^2}$, $F(0) = 0$
**Iščemo:** the function $F$, the distance $y$ on the map, the arc on the globe

:::formula
$\frac{1}{1 - s^2} = \frac{A}{1 - s} + \frac{B}{1 + s}$; $\int \frac{ds}{1 - s} = -\ln\lvert 1 - s\rvert + C$; arc $= R \cdot \varphi$ ($\varphi$ in radians)
:::

**Rešitev:**

1. Denominator: $1 - s^2 = (1 - s)(1 + s)$.
2. We multiply the form by the denominator: $1 = A(1 + s) + B(1 - s)$. For $s = 1$: $A = \frac{1}{2}$; for $s = -1$: $B = \frac{1}{2}$.
3. We integrate, taking care with the minus: $F(s) = -\frac{1}{2}\ln\lvert 1 - s\rvert + \frac{1}{2}\ln\lvert 1 + s\rvert + C$, which we combine into $F(s) = \frac{1}{2}\ln\left\lvert\frac{1 + s}{1 - s}\right\rvert + C$.
4. The condition $F(0) = 0$: $\frac{1}{2}\ln 1 + C = C$, so $C = 0$.
5. We substitute $s = \sin 46^\circ \approx 0.7193$; the fraction is $\frac{1 + \sin 46^\circ}{1 - \sin 46^\circ} \approx 6.126$.
6. On the map: $y = 10\,\mathrm{cm} \cdot \frac{1}{2}\ln 6.126 \approx 9.06\,\mathrm{cm}$.
7. On the globe: $46^\circ = \frac{46\pi}{180} \approx 0.8029$, arc $= 10\,\mathrm{cm} \cdot 0.8029 \approx 8.03\,\mathrm{cm}$.
8. Answer: on the map the $46^\circ$ parallel is $9.06\,\mathrm{cm}$ from the equator, but on the globe only $8.03\,\mathrm{cm}$. The map spaces the parallels further apart towards the poles, which is why Greenland and other northern territories look larger on it than they are.

### Example 4: your turn – by parts twice

Calculate $\int x^2\,e^x\,dx$.

**Podatki:** integrand $x^2\,e^x$; from before $\int x\,e^x\,dx = x\,e^x - e^x + C$
**Iščemo:** the indefinite integral

:::formula
$\int u\,v'\,dx = u\,v - \int u'\,v\,dx$, twice in a row
:::

**Rešitev:**

1. We choose $u = x^2$, $v' = e^x$, so $u' = 2x$ and $v = e^x$.
2. $\int x^2\,e^x\,dx = x^2\,e^x - \int 2x\,e^x\,dx = x^2\,e^x - 2\int x\,e^x\,dx$.
3. Finish it yourself: substitute the known $\int x\,e^x\,dx$, watch the bracket and check the result by differentiating.

:::premisli
What do you get?
---
$\int x^2\,e^x\,dx = x^2\,e^x - 2(x\,e^x - e^x) + C = (x^2 - 2x + 2)\,e^x + C$. Check: the derivative is $(2x - 2)\,e^x + (x^2 - 2x + 2)\,e^x = x^2\,e^x$. Anyone who forgets the bracket gets $-2e^x$ instead of $+2e^x$, and the check fails.
:::

## Pogoste napake

- **“The integral of a product is the product of the integrals.”** $\int x\,e^x\,dx \ne \frac{x^2}{2}\,e^x$: the derivative of the right-hand side has the extra term $\frac{x^2}{2}\,e^x$. For a product use integration by parts (or a substitution, if one factor is the derivative of the inner function of the other).
- **The wrong choice of $u$.** With $u = e^x$ and $v' = x$ the power of $x$ increases and the new integral is harder. For $u$ choose a polynomial or $\ln x$, because they become simpler when differentiated.
- **Lost minuses.** For $v' = \sin x$ we have $v = -\cos x$, not $\cos x$. There is a minus in front of the new integral, and with two steps it applies to the whole bracket. And $\int \frac{dx}{1 - x} = -\ln\lvert 1 - x\rvert + C$, because the derivative of the inner function $1 - x$ is $-1$.
- **“The integral of a fraction is the logarithm of the denominator.”** $\int \frac{dx}{x^2 - 1}$ is not $\ln\lvert x^2 - 1\rvert + C$, because the derivative $2x$ is not in the numerator. First split into partial fractions, then integrate each one separately.
- **Splitting without division.** If the degree of the numerator is equal to or greater than the degree of the denominator, the form $\frac{A}{x - a} + \frac{B}{x - b}$ cannot work. First divide the polynomials, then split the remainder.

## Povzetek

- The integral of a product is not the product of the integrals.
- Always check the result by differentiating.

**Integration by parts** (comes from the product rule for derivatives):

$$\int u\,v'\,dx = u\,v - \int u'\,v\,dx$$

- For $u$ choose the part that becomes simpler when differentiated (a polynomial, $\ln x$).
- For $v'$ choose the part that you know how to integrate ($e^x$, $\sin x$, $\cos x$, also $1$).

$$\int x\,e^x\,dx = (x - 1)e^x + C$$

$$\int x \sin x\,dx = -x\cos x + \sin x + C$$

$$\int \ln x\,dx = x\ln x - x + C$$

- For $x^2$ integrate by parts twice.

**Rational function:**

- If the degree of the numerator is at least as large as the degree of the denominator, divide first.
- Factorise the denominator into different linear factors and write $\frac{A}{x - a} + \frac{B}{x - b}$.
- You get $A$ and $B$ by substituting the zeros of the denominator.

$$\int \frac{k}{x - a}\,dx = k\ln\lvert x - a\rvert + C$$

- For $\frac{1}{a - x}$, however, a minus appears.

## Ponovitev

**Formule**
- $\int u\,v'\,dx = u\,v - \int u'\,v\,dx$ (formula sheet, Higher Level)
- $\int \ln x\,dx = x\ln x - x + C$ (learn by heart)
- Form: $\frac{A}{x - a} + \frac{B}{x - b}$ (learn by heart)
- $\int \frac{k}{x - a}\,dx = k\ln\lvert x - a\rvert + C$ on an interval that does not contain $a$ (learn by heart)

**Postopek**
1. By parts: for $u$ choose a polynomial or $\ln x$, and for $v'$ choose $e^x$, $\sin x$, $\cos x$ or $1$.
2. Calculate $u'$ and $v$ and substitute into the formula.
3. Rational function: if the degree of the numerator is not less than the degree of the denominator, divide first.
4. Factorise the denominator, and get $A$ and $B$ by substituting the zeros of the denominator.
5. Integrate each fraction separately and check the result by differentiating.

**Pazi na**
- The integral of a product is not the product of the integrals: integrate by parts.
- For $v' = \sin x$ we have $v = -\cos x$; the minus in front of the new integral applies to the whole bracket.
- $\int \frac{dx}{x^2 - 1}$ is not $\ln\lvert x^2 - 1\rvert + C$: first split into partial fractions.

## Za maturo

### Question 1 (Higher Level): shorter structured question, 6 marks, Paper 1 (no calculator)

Calculate both integrals using integration by parts.

a) Calculate $\int (2x + 1)\,e^x\,dx$. (3 marks)

b) Calculate $\int x\ln x\,dx$ for $x > 0$. (3 marks)

**Rešitev:**

1. a) We choose $u = 2x + 1$, because it becomes simpler when differentiated, and $v' = e^x$. Then $u' = 2$ and $v = e^x$.
2. a) $\int (2x + 1)\,e^x\,dx = (2x + 1)\,e^x - \int 2e^x\,dx = (2x + 1)\,e^x - 2e^x + C = (2x - 1)\,e^x + C$.
3. a) Check: $\bigl((2x - 1)\,e^x\bigr)' = 2e^x + (2x - 1)\,e^x = (2x + 1)\,e^x$.
4. b) We choose $u = \ln x$, because it simplifies to $\frac{1}{x}$ when differentiated, and $v' = x$. Then $u' = \frac{1}{x}$ and $v = \frac{x^2}{2}$.
5. b) $\int x\ln x\,dx = \frac{x^2}{2}\ln x - \int \frac{x^2}{2} \cdot \frac{1}{x}\,dx = \frac{x^2}{2}\ln x - \int \frac{x}{2}\,dx$.
6. b) Since $\int \frac{x}{2}\,dx = \frac{x^2}{4}$, we have $\int x\ln x\,dx = \frac{x^2}{2}\ln x - \frac{x^2}{4} + C$.
7. Answer: a) $\int (2x + 1)\,e^x\,dx = (2x - 1)\,e^x + C$; b) $\int x\ln x\,dx = \frac{x^2}{2}\ln x - \frac{x^2}{4} + C$.

**Točkovanje:** a) 1 mark for the choice $u = 2x + 1$, $v' = e^x$ and for $u' = 2$, $v = e^x$, 1 mark for correct substitution into the formula for integration by parts, 1 mark for the result with the constant $C$; b) 1 mark for the choice $u = \ln x$, $v' = x$ and for $u'$ and $v$, 1 mark for $\frac{x^2}{2}\ln x - \int \frac{x}{2}\,dx$, 1 mark for the result with the constant $C$.

### Question 2 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The function $f(x) = \dfrac{x^2 + x - 4}{x^2 - 2x - 3}$ is given.

a) Write down the domain of the function $f$ and show that $f(x) = 1 + \dfrac{3x - 1}{x^2 - 2x - 3}$. (2 marks)

b) Split the fraction $\dfrac{3x - 1}{x^2 - 2x - 3}$ into partial fractions. (3 marks)

c) Calculate $\int f(x)\,dx$. (3 marks)

d) On the interval $(3, \infty)$ find the antiderivative $G$ of the function $f$ for which $G(4) = 4$. (2 marks)

**Rešitev:**

1. a) We factorise the denominator: $x^2 - 2x - 3 = (x - 3)(x + 1)$, so $D_f = \mathbb{R} \setminus \{-1, 3\}$.
2. a) The degrees of the numerator and denominator are equal, so we first divide: $x^2 + x - 4 = (x^2 - 2x - 3) + (3x - 1)$, so $f(x) = 1 + \dfrac{3x - 1}{x^2 - 2x - 3}$.
3. b) We multiply the form $\dfrac{3x - 1}{(x - 3)(x + 1)} = \dfrac{A}{x - 3} + \dfrac{B}{x + 1}$ by the denominator: $3x - 1 = A(x + 1) + B(x - 3)$.
4. b) For $x = 3$: $8 = 4A$, so $A = 2$. For $x = -1$: $-4 = -4B$, so $B = 1$.
5. b) $\dfrac{3x - 1}{x^2 - 2x - 3} = \dfrac{2}{x - 3} + \dfrac{1}{x + 1}$.
6. c) $\int f(x)\,dx = \int \left(1 + \dfrac{2}{x - 3} + \dfrac{1}{x + 1}\right) dx = x + 2\ln\lvert x - 3\rvert + \ln\lvert x + 1\rvert + C$.
7. d) On the interval $(3, \infty)$ both $x - 3$ and $x + 1$ are positive, so $G(x) = x + 2\ln(x - 3) + \ln(x + 1) + C$.
8. d) $G(4) = 4 + 2\ln 1 + \ln 5 + C = 4 + \ln 5 + C$; from $G(4) = 4$ it follows that $C = -\ln 5$.
9. Answer: a) $D_f = \mathbb{R} \setminus \{-1, 3\}$; b) $\dfrac{2}{x - 3} + \dfrac{1}{x + 1}$; c) $x + 2\ln\lvert x - 3\rvert + \ln\lvert x + 1\rvert + C$; d) $G(x) = x + 2\ln(x - 3) + \ln(x + 1) - \ln 5$.

**Točkovanje:** a) 1 mark for factorising the denominator and for the domain, 1 mark for the division; b) 1 mark for the form and the equation $3x - 1 = A(x + 1) + B(x - 3)$, 1 mark for $A = 2$, 1 mark for $B = 1$; c) 1 mark for the term $x$, 1 mark for $2\ln\lvert x - 3\rvert$, 1 mark for $\ln\lvert x + 1\rvert$ and the constant $C$; d) 1 mark for $G(4) = 4 + \ln 5 + C$, 1 mark for $C = -\ln 5$ and writing down the function $G$.

### Oral question 1

:::premisli
(Higher Level) Derive the formula for integration by parts and explain how you choose the function $u$.
---
We start from the product rule for derivatives $(uv)' = u'v + uv'$. When we integrate both sides, we get $uv = \int u'v\,dx + \int uv'\,dx$, from which we obtain $\int uv'\,dx = uv - \int u'v\,dx$. For $u$ we choose the factor that becomes simpler when differentiated, for example a polynomial or $\ln x$. For $v'$ we choose the factor that we know how to integrate, for example $e^x$, $\sin x$ or $\cos x$. The choice is good if the new integral $\int u'v\,dx$ is easier than the original one.
:::

### Oral question 2

:::premisli
(Higher Level) Describe the procedure for integrating a rational function by splitting it into partial fractions, and demonstrate it on the integral $\int \frac{dx}{x(x + 1)}$.
---
If the degree of the numerator is not less than the degree of the denominator, we first divide the polynomials and split only the remainder. We factorise the denominator into linear factors; if these are two different factors $x - a$ and $x - b$, we write the fraction as a sum of partial fractions $\frac{A}{x - a} + \frac{B}{x - b}$. We get the coefficients $A$ and $B$ by multiplying the equality by the denominator and substituting the zeros of the denominator. For $\frac{1}{x(x + 1)}$ we get $1 = A(x + 1) + Bx$, so $A = 1$ and $B = -1$. Each partial fraction integrates to a logarithm: $\int \frac{dx}{x(x + 1)} = \ln\lvert x\rvert - \ln\lvert x + 1\rvert + C$.
:::

### Oral question 3

:::premisli
(Higher Level) Give an example of an integral that we calculate by parts even though the integrand is not written as a product, and explain the procedure.
---
Such an example is $\int \ln x\,dx$ for $x > 0$, which we write as $\int \ln x \cdot 1\,dx$. We choose $u = \ln x$ and $v' = 1$, so $u' = \frac{1}{x}$ and $v = x$. By the formula for integration by parts $\int \ln x\,dx = x\ln x - \int x \cdot \frac{1}{x}\,dx = x\ln x - x + C$.
:::

## Drugače: Kot zgodba

A traveller arrives at a border with a banknote that nobody accepts in the new country: this is the integral $\int u\,v'\,dx$. At the “by parts” exchange office she gets two things: cash $u\,v$, which she can spend straight away, and a new banknote $\int u'\,v\,dx$. The exchange pays off only if the new banknote is easier to spend than the old one.

For $\int x\,e^x\,dx$ the exchange office takes $x$ and gives back $1$; there is no trouble with $e^x$, since it does not change when integrated. The new banknote $\int e^x\,dx$ is accepted everywhere. For $\int x^2\,e^x\,dx$ she has to exchange twice: $x^2$ becomes $2x$, then $2$. But anyone who brings the wrong part to the exchange office ($u = e^x$) gets back $\frac{x^2}{2}$, a banknote that is harder than the first.

For $\int \ln x\,dx$ the traveller does not have a pair at all. The clerk lends her an invisible $1$, which becomes $x$, and $\ln x$ turns into $\frac{1}{x}$. Together they give $1$, the easiest banknote of all.

## Drugače: Korak za korakom s številkami

You can also check every result with numbers, without symbolic differentiation.

1. We claim that $F(x) = (x - 1)\,e^x$ is an antiderivative of $f(x) = x\,e^x$. Then the gradient of $F$ at $x = 1$ must equal $f(1) = e \approx 2.718$.
2. We calculate $F$ a little to the left and to the right: $F(1.01) = 0.01 \cdot e^{1.01} \approx 0.02746$, $F(0.99) = -0.01 \cdot e^{0.99} \approx -0.02691$.
3. Gradient of the secant: $\frac{0.02746 + 0.02691}{0.02} \approx 2.72$. This agrees with $e$.
4. We check the splitting from Example 2 at $x = 3$. Left: $\frac{3 + 5}{9 + 3 - 2} = \frac{8}{10} = 0.8$.
5. Right: $\frac{2}{3 - 1} - \frac{1}{3 + 2} = 1 - 0.2 = 0.8$. The values agree.
6. If the numbers in the check do not agree, the mistake is in $A$, $B$ or in a sign.

## Preveri se

? Put the steps for integrating a rational function with different linear factors in the denominator in order.
1. Compare the degrees of the numerator and denominator; if the numerator does not have a lower degree, divide the polynomials.
2. Factorise the denominator into linear factors.
3. Write the form with partial fractions and find $A$ and $B$.
4. Integrate each partial fraction to a logarithm.
5. Check the result by differentiating.
> Division comes first, because the form works only when the numerator has a lower degree. Factorising the denominator determines the form, the coefficients give you the logarithms, and the check catches sign errors.

? Three of these integrals are solved by parts, one is not (a substitution is enough for it). Which is the odd one out?
- $\int x\,e^x\,dx$
~ This is typical integration by parts: $u = x$ simplifies to $1$ when differentiated.
- $\int \ln x\,dx$
~ You do not see a product, but it is hidden: $\ln x \cdot 1$ with $u = \ln x$ and $v' = 1$.
+ $\int 2x\,e^{x^2}\,dx$
- $\int x^2 \cos x\,dx$
~ It needs two steps by parts ($x^2 \to 2x \to 2$), but it is still integration by parts.
> For $\int 2x\,e^{x^2}\,dx$, $2x$ is the derivative of the inner function $x^2$. With $t = x^2$, $dt = 2x\,dx$ you get $\int e^t\,dt = e^{x^2} + C$.

? (no calculator) We have $\frac{3x + 1}{(x - 1)(x + 1)} = \frac{A}{x - 1} + \frac{B}{x + 1}$. What is $A$?
= 2 | 0
~ 1 | That is $B$: for $x = -1$ you get $-2 = -2B$. For $A$ substitute $x = 1$.
~ 4 | That is only the numerator at $x = 1$. From $3x + 1 = A(x + 1) + B(x - 1)$ at $x = 1$ it follows that $4 = 2A$.
> We multiply by the denominator: $3x + 1 = A(x + 1) + B(x - 1)$. For $x = 1$ we have $4 = 2A$, so $A = 2$ (and for $x = -1$ we have $B = 1$).

? For $\int x\,e^x\,dx$ someone chooses $u = e^x$ and $v' = x$. What is the consequence of this choice?
- The result is wrong, $\frac{x^2}{2}\,e^x + C$.
~ That is the “product of the integrals” shortcut. The formula for integration by parts gives a correct equality for every choice; the only question is whether the new integral is easier.
+ The new integral $\int \frac{x^2}{2}\,e^x\,dx$ is harder than the original one, so the calculation does not reach the end.
- The calculation is shorter, because $e^x$ is its own derivative.
~ It is true that $e^x$ does not change when differentiated, but $x$ grows into $\frac{x^2}{2}$ when integrated. The integral becomes harder, not easier.
> Integration by parts pays off when $u$ becomes simpler on differentiation. With $u = x$ you get $u' = 1$ and the easy integral $\int e^x\,dx$.

? A student calculated $\int \frac{2}{1 - x^2}\,dx$ in four steps. Enter the number of the step that contains the mistake.

| step | working |
|---|---|
| 1 | $1 - x^2 = (1 - x)(1 + x)$ |
| 2 | $\frac{2}{1 - x^2} = \frac{1}{1 - x} + \frac{1}{1 + x}$ |
| 3 | $\int \frac{dx}{1 - x} = \ln\lvert 1 - x\rvert + C$ |
| 4 | $\ln\lvert 1 - x\rvert + \ln\lvert 1 + x\rvert + C$ |

= 3 | 0
~ 2 | Step 2 is correct: over a common denominator the numerator is $(1 + x) + (1 - x) = 2$.
~ 4 | Step 4 only adds what was obtained before. The mistake is made earlier, in integrating one of the fractions.
> The derivative of $\ln\lvert 1 - x\rvert$ is $\frac{-1}{1 - x}$, so $\int \frac{dx}{1 - x} = -\ln\lvert 1 - x\rvert + C$. The correct result is $\ln\lvert 1 + x\rvert - \ln\lvert 1 - x\rvert + C$.

<<RACUN
odvod: x^2/2*exp(x) | x | x*exp(x)+x^2/2*exp(x)
integral: x*exp(x) | x | x*exp(x)-exp(x)
odvod: x*exp(x)-exp(x) | x | x*exp(x)
integral: ln(x) | x | x*ln(x)-x
odvod: x*ln(x)-x | x | ln(x)
odvod: ln(x^2-1) | x | 2*x/(x^2-1)
enako: 1/(x^2-1) | (1/2)/(x-1)-(1/2)/(x+1)
odvod: (1/2)*ln(x-1)-(1/2)*ln(x+1) | x | 1/(x^2-1)
enako: (x^2+1)/(x^2-1) | 1+1/(x-1)-1/(x+1)
odvod: x+ln(x-1)-ln(x+1) | x | (x^2+1)/(x^2-1)
integral: x*sin(x) | x | -x*cos(x)+sin(x)
odvod: -x*cos(x)+sin(x) | x | x*sin(x)
enako: (x+5)/(x^2+x-2) | 2/(x-1)-1/(x+2)
odvod: 2*ln(x-1)-ln(x+2) | x | (x+5)/(x^2+x-2)
enako: 1/(1-s^2) | (1/2)/(1-s)+(1/2)/(1+s)
odvod: (1/2)*ln((1+s)/(1-s)) | s | 1/(1-s^2)
vrednost: 10*(1/2)*ln((1+sin(46°))/(1-sin(46°))) | 9.06
vrednost: 10*46*pi/180 | 8.03
integral: x^2*exp(x) | x | (x^2-2*x+2)*exp(x)
odvod: (x^2-2*x+2)*exp(x) | x | x^2*exp(x)
integral: 2*x*exp(x^2) | x | exp(x^2)
enako: (3*x+1)/((x-1)*(x+1)) | 2/(x-1)+1/(x+1)
enako: 2/(1-x^2) | 1/(1-x)+1/(1+x)
odvod: ln(1+x)-ln(1-x) | x | 2/(1-x^2)
integral: (2*x+1)*exp(x) | x | (2*x-1)*exp(x)
odvod: (2*x-1)*exp(x) | x | (2*x+1)*exp(x)
integral: x*ln(x) | x | x^2/2*ln(x)-x^2/4
enako: x^2+x-4 | (x^2-2*x-3)+(3*x-1)
enako: (x^2+x-4)/(x^2-2*x-3) | 1+(3*x-1)/(x^2-2*x-3)
enako: (3*x-1)/(x^2-2*x-3) | 2/(x-3)+1/(x+1)
integral: (x^2+x-4)/(x^2-2*x-3) | x | x+2*ln(x-3)+ln(x+1)
vrednost: 4+2*ln(4-3)+ln(4+1)-ln(5) | 4
enako: 1/(x*(x+1)) | 1/x-1/(x+1)
integral: 1/(x*(x+1)) | x | ln(x)-ln(x+1)
>>

:::simboli
u | first factor (the one we differentiate) | | | choose the part that becomes simpler when differentiated
v | antiderivative of the second factor | v = \int v'\,dx | | 
u' | derivative of the function $u$ | | | 
v' | second factor (the one we integrate) | | | 
x | variable of integration | | | 
d | symbol for the differential in $dx$ and $ds$ | | | 
e | Euler's number | | – | $e \approx 2.718$
C | constant of integration | | | any real number
A, B | coefficients of the partial fractions | | | you get them by substituting the zeros of the denominator
k | constant in the numerator of a partial fraction | | | 
a | zero of the denominator | | | 
R | radius of the globe at the scale of the map | | cm | 
\varphi | latitude | | ° | 
y | distance of the parallel from the equator on the map | y = R \cdot F(\sin\varphi) | cm | 
F | antiderivative of $\frac{1}{1 - s^2}$ | F(s) = \frac{1}{2}\ln\left\lvert\frac{1 + s}{1 - s}\right\rvert | | $F(0) = 0$
s | sine of the latitude | s = \sin\varphi | – | 
:::
