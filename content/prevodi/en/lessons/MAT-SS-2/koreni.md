---
izvirnik: f1668f871e0c
stanje: preverjeno
demo: koren
avtor: AI
---

## Zakaj se tega učimo

Take a square sheet of origami paper or a square ceramic tile and measure its side and diagonal with a ruler. A sheet with side $15\,\text{cm}$ has a diagonal of about $21.2\,\text{cm}$. A tile with side $20\,\text{cm}$ has a diagonal of about $28.3\,\text{cm}$. Divide the diagonal by the side: both times you get about $1.41$.

By Pythagoras' theorem, the diagonal of the sheet is $\sqrt{15^2 + 15^2} = \sqrt{450}\,\text{cm}$ long. So why is $\sqrt{450}$ exactly $15$ times as large as $\sqrt{2} \approx 1.41$? The answer is a rule for calculating with roots that you will discover for yourself below. With it, a carpenter or tiler turns $\sqrt{450}$ into $15\sqrt{2}$ and estimates the length in their head.

You will also learn about **simplifying roots** and **rationalising**. You will need them for quadratic equations, for diagonals and heights in geometry, and for distances in the coordinate system.

## Razlaga

**1. Square root.** For $a \ge 0$, $\sqrt{a}$ is the **non-negative** number whose square is $a$. The condition $a \ge 0$ is necessary: in the real numbers, the square root of a negative number does not exist. We have

$$\left(\sqrt{a}\right)^2 = a \quad (a \ge 0), \qquad \sqrt{x^2} = |x| \quad (x \in \mathbb{R}).$$

So $\sqrt{(-3)^2} = \sqrt{9} = 3 = |-3|$ and not $-3$.

**2. The nth root.** For a natural number $n \ge 2$, $\sqrt[n]{a}$ is the number $b$ for which $b^n = a$. The number $n$ is the **index** of the root, and the number $a$ under the root is the **radicand**. When $n$ is **even**, we must have $a \ge 0$, and by convention the root is non-negative. When $n$ is **odd**, the root is also defined for negative $a$: $\sqrt[3]{-27} = -3$, because $(-3)^3 = -27$. The root $\sqrt[3]{a}$ is called the cube root.

**3. Discover the pattern.** Calculate the product of the roots in two ways: first each root separately, then one root of the product.

| Product | Separately | One root |
|---|---|---|
| $\sqrt{4} \cdot \sqrt{9}$ | $2 \cdot 3$ | $\sqrt{36}$ |
| $\sqrt{4} \cdot \sqrt{25}$ | $2 \cdot 5$ | $\sqrt{100}$ |
| $\sqrt{2} \cdot \sqrt{225}$ | $1.414 \cdot 15$ | $\sqrt{450}$ |

You get the same each time: $6$ in the first row, $10$ in the second, and in the last row both expressions are about $21.21$. The last row is the diagonal of the sheet from the introduction: $\sqrt{450} = \sqrt{225} \cdot \sqrt{2} = 15\sqrt{2}$.

**Rules for calculating.** The pattern holds in general. For $a, b \ge 0$ (and $b > 0$ when dividing), the following hold:

- $\sqrt{a \cdot b} = \sqrt{a} \cdot \sqrt{b}$, example: $\sqrt{3} \cdot \sqrt{12} = \sqrt{36} = 6$;
- $\sqrt{\dfrac{a}{b}} = \dfrac{\sqrt{a}}{\sqrt{b}}$, example: $\sqrt{\dfrac{25}{4}} = \dfrac{5}{2}$;
- $\sqrt[n]{a \cdot b} = \sqrt[n]{a} \cdot \sqrt[n]{b}$, example: $\sqrt[3]{2} \cdot \sqrt[3]{4} = \sqrt[3]{8} = 2$;
- $\sqrt[m]{\sqrt[n]{a}} = \sqrt[m \cdot n]{a}$, example: $\sqrt{\sqrt{16}} = \sqrt[4]{16} = 2$.

:::premisli
Does the pattern hold for a sum too? Predict whether $\sqrt{9} + \sqrt{16}$ is equal to $\sqrt{9 + 16}$, then calculate.
---
It does not: $\sqrt{9} + \sqrt{16} = 3 + 4 = 7$, $\sqrt{9 + 16} = \sqrt{25} = 5$. That is also why the diagonal of the sheet is not $15 + 15 = 30\,\text{cm}$ but $\sqrt{15^2 + 15^2} \approx 21.2\,\text{cm}$.
:::

There is no rule for addition: **$\sqrt{a + b} \ne \sqrt{a} + \sqrt{b}$**.

**Estimating a root.** If $a$ is not a perfect square, we estimate the root between two integers. Since $4^2 = 16$ and $5^2 = 25$, we have $4 < \sqrt{20} < 5$. Since $4.4^2 = 19.36$ and $4.5^2 = 20.25$, we have, more precisely, $4.4 < \sqrt{20} < 4.5$. This lets you check quickly whether the result of a calculation makes sense.

In the simulation below (“Square root and approximations”), set the area to $50$ and press “Get closer” a few times. Notice that the approximation $7.07$ agrees with $5\sqrt{2} \approx 5 \cdot 1.414$, since $50 = 25 \cdot 2$.

**4. Addition and subtraction.** We can add only **like roots**: terms with the same index and the same radicand. We add them like like terms in algebraic expressions: $2\sqrt{3} + 5\sqrt{3} = 7\sqrt{3}$. The terms $2\sqrt{3}$ and $3\sqrt{5}$ cannot be combined.

**5. Simplifying roots.** We look for the largest perfect square that is a factor of the number under the root and “take it out”:

$$\sqrt{a^2 \cdot b} = a\sqrt{b} \quad (a \ge 0,\ b \ge 0).$$

Example: $\sqrt{72} = \sqrt{36 \cdot 2} = 6\sqrt{2}$. With unknowns: $\sqrt{18a^3} = \sqrt{9a^2 \cdot 2a} = 3a\sqrt{2a}$ for $a \ge 0$. With a cube root we look for perfect cubes (third powers of natural numbers): $\sqrt[3]{54} = \sqrt[3]{27 \cdot 2} = 3\sqrt[3]{2}$. Conversely, we can bring a factor under the root: $3\sqrt{2} = \sqrt{9 \cdot 2} = \sqrt{18}$ (if the factor is not negative).

**6. Rationalising the denominator.** **Rationalising** the denominator means rewriting the fraction so that there is no root in the denominator. Such a fraction is easier to calculate with and to estimate, because instead of dividing by a root we only multiply. We multiply the numerator and denominator by the same expression, so that the value stays the same.

- The denominator is a single root: $\dfrac{a}{\sqrt{b}} = \dfrac{a \cdot \sqrt{b}}{\sqrt{b} \cdot \sqrt{b}} = \dfrac{a\sqrt{b}}{b}$.
- The denominator is a sum or difference of two terms with a root: we multiply the numerator and denominator by the **conjugate expression** (the same two terms with the opposite sign between them), because of the difference of two squares
$$\left(\sqrt{a} + \sqrt{b}\right)\left(\sqrt{a} - \sqrt{b}\right) = a - b.$$

So $\dfrac{1}{\sqrt{a} - \sqrt{b}} = \dfrac{\sqrt{a} + \sqrt{b}}{a - b}$ for $a \ne b$.

This is allowed because we are multiplying the fraction by $1$, for example by $\dfrac{\sqrt{b}}{\sqrt{b}}$. The conjugate expression also works when only one of the terms is a root: $\dfrac{3}{2 + \sqrt{3}} = \dfrac{3\left(2 - \sqrt{3}\right)}{4 - 3} = 6 - 3\sqrt{3}$. Check: the left-hand side is $\dfrac{3}{3.732} \approx 0.804$, the right-hand side $6 - 5.196 = 0.804$.

:::premisli
By what do you multiply the numerator and denominator of $\dfrac{1}{\sqrt[3]{2}}$ so that there is no longer a root in the denominator? Hint: a perfect cube must appear under the cube root.
---
By $\sqrt[3]{4}$, because $\sqrt[3]{2} \cdot \sqrt[3]{4} = \sqrt[3]{8} = 2$. So $\dfrac{1}{\sqrt[3]{2}} = \dfrac{\sqrt[3]{4}}{2}$. Multiplying by $\sqrt[3]{2}$ is not enough, because $\sqrt[3]{2} \cdot \sqrt[3]{2} = \sqrt[3]{4}$ is still a root.
:::

**7. Constructing square roots.** The square root of a natural number that is not a perfect square is irrational: $\sqrt{2}$, $\sqrt{3}$, $\sqrt{5}$, $\sqrt{13}$ (the proof is similar to the one for $\sqrt{2}$ in the section “More precisely”). Their decimals never end, yet we can still draw a line segment of such a length exactly, with a ruler and compasses. Pythagoras' theorem helps.

- **A root as a hypotenuse.** Shorter sides $p$ and $q$ give the hypotenuse $\sqrt{p^2 + q^2}$. Shorter sides $1$ and $1$ give $\sqrt{2}$, shorter sides $1$ and $2$ give $\sqrt{5}$, shorter sides $2$ and $3$ give $\sqrt{13}$.
- **Spiral.** On the hypotenuse $\sqrt{n}$ we place a perpendicular side $1$. The new hypotenuse is $\sqrt{n + 1}$, since $\left(\sqrt{n}\right)^2 + 1^2 = n + 1$. In this way we get in turn $\sqrt{2}$, $\sqrt{3}$, $\sqrt{4} = 2$, $\sqrt{5}$ and so on (drawing).
- **A root as a shorter side.** Hypotenuse $h$ and shorter side $p$ give the other shorter side $\sqrt{h^2 - p^2}$. Hypotenuse $2$ and shorter side $1$ give $\sqrt{3}$.

:::risba skica
opis: A snail-shaped spiral made of four right-angled triangles with a common vertex O. The first has both shorter sides of length 1. Each one after that has the hypotenuse of the previous one as one shorter side; the other one, of length 1, is perpendicular to it. The hypotenuses from O measure in turn √2, √3, 2 and √5; the length is written at the outer endpoint of each.
območje: -2,1; -0,4 .. 1,6; 2,3
enota: 80
lik: 0; 0 -> 1; 0 -> 1; 1 | modra
lik: 0; 0 -> 1; 1 -> 0,293; 1,707 | modra
lik: 0; 0 -> 0,293; 1,707 -> -0,693; 1,876 | modra
lik: 0; 0 -> -0,693; 1,876 -> -1,631; 1,53 | modra
pravikot: 1; 0 | 0; 0 | 1; 1
pravikot: 1; 1 | 0; 0 | 0,293; 1,707
pravikot: 0,293; 1,707 | 0; 0 | -0,693; 1,876
pravikot: -0,693; 1,876 | 0; 0 | -1,631; 1,53
točka: 0; 0 | O | pod
napis: 0,5; 0 | 1 | pod
napis: 1; 0,5 | 1 | desno
točka: 1; 1 | √2 | desno
točka: 0,293; 1,707 | √3 | nad desno
točka: -0,693; 1,876 | 2 | nad
točka: -1,631; 1,53 | √5 | levo
:::

We transfer the length we have drawn to the number line: we put the compass point at $0$ and mark off the hypotenuse. This gives the point $\sqrt{5}$ between $2$ and $3$, exactly, without rounding.

**8. Cube roots and nth roots with a calculator.** We work out cube roots of perfect cubes in our heads. Remember the cubes $1$, $8$, $27$, $64$, $125$, $216$, $343$, $512$, $729$, $1000$. With them, $\sqrt[3]{343} = 7$, $\sqrt[3]{-64} = -4$, $\sqrt[3]{0.008} = 0.2$ (because $0.2^3 = 0.008$) and $\sqrt[3]{\dfrac{27}{125}} = \dfrac{3}{5}$.

When the radicand is not a perfect cube, we use a calculator. The keys are labelled differently on different calculators (the second function is reached with SHIFT or 2nd), but they all do the same thing:

- the cube root key $\sqrt[3]{\square}$: $\sqrt[3]{50} \approx 3.684$;
- the $n$th root key $\sqrt[\square]{\square}$: first you type the index, then the radicand, for example $\sqrt[5]{200} \approx 2.885$;
- a power with exponent $\frac{1}{n}$ (we have $a^{\frac{1}{n}} = \sqrt[n]{a}$; more in the lesson on powers with rational exponents): you type the root $\sqrt[5]{200}$ as `200 ^ (1 ÷ 5)`. The brackets are essential; without them the calculator works out $200^1 : 5 = 40$.

An odd root of a negative number is real: $\sqrt[3]{-20} \approx -2.714$. Some calculators report an error for the power $(-20)^{1/3}$; in that case work out $-\sqrt[3]{20}$. The calculator rejects an even root of a negative number with an error, because it is not real.

Always check the calculator's result: by raising to the power ($3.684^3 \approx 50.0$) and by estimating ($27 < 50 < 64$, so $\sqrt[3]{50}$ is between $3$ and $4$).

## Rešeni primeri

### Example 1 (easier)

Simplify the expression $\sqrt{50} + \sqrt{18} - \sqrt{8}$.

**Podatki:** the expression $\sqrt{50} + \sqrt{18} - \sqrt{8}$ is given (no further numerical data)
**Iščemo:** the simplest possible form of the expression

:::formula
$\sqrt{a^2 \cdot b} = a\sqrt{b}$ and $\;p\sqrt{b} + q\sqrt{b} = (p + q)\sqrt{b}$
:::

**Rešitev:**

1. We simplify each root: $\sqrt{50} = \sqrt{25 \cdot 2} = 5\sqrt{2}$, $\sqrt{18} = \sqrt{9 \cdot 2} = 3\sqrt{2}$, $\sqrt{8} = \sqrt{4 \cdot 2} = 2\sqrt{2}$.
2. Now we have like roots: $5\sqrt{2} + 3\sqrt{2} - 2\sqrt{2} = (5 + 3 - 2)\sqrt{2} = 6\sqrt{2}$.
3. Check: $\sqrt{50} + \sqrt{18} - \sqrt{8} \approx 7.0711 + 4.2426 - 2.8284 = 8.4853$ and $6\sqrt{2} \approx 8.4853$.
4. Answer: the expression is equal to $6\sqrt{2}$.

### Example 2 (medium)

Rationalise the denominator and simplify: a) $\dfrac{6}{\sqrt{3}}$, b) $\dfrac{10}{\sqrt{7} - \sqrt{2}}$.

**Podatki:** the fractions $\dfrac{6}{\sqrt{3}}$ and $\dfrac{10}{\sqrt{7} - \sqrt{2}}$
**Iščemo:** equal fractions without a root in the denominator

:::formula
$\dfrac{a}{\sqrt{b}} = \dfrac{a\sqrt{b}}{b}$ and $\;\left(\sqrt{a} - \sqrt{b}\right)\left(\sqrt{a} + \sqrt{b}\right) = a - b$
:::

**Rešitev:**

1. a) We multiply the numerator and denominator by $\sqrt{3}$: $\dfrac{6}{\sqrt{3}} = \dfrac{6\sqrt{3}}{\sqrt{3} \cdot \sqrt{3}} = \dfrac{6\sqrt{3}}{3} = 2\sqrt{3}$.
2. b) The conjugate expression of the denominator is $\sqrt{7} + \sqrt{2}$. We multiply the numerator and denominator by it:
$$\frac{10}{\sqrt{7} - \sqrt{2}} \cdot \frac{\sqrt{7} + \sqrt{2}}{\sqrt{7} + \sqrt{2}} = \frac{10\left(\sqrt{7} + \sqrt{2}\right)}{7 - 2}.$$
3. The denominator is $7 - 2 = 5$, so the result is $\dfrac{10\left(\sqrt{7} + \sqrt{2}\right)}{5} = 2\left(\sqrt{7} + \sqrt{2}\right) = 2\sqrt{7} + 2\sqrt{2}$.
4. Check: $\dfrac{10}{2.6458 - 1.4142} \approx 8.120$ and $2 \cdot 2.6458 + 2 \cdot 1.4142 \approx 8.120$.
5. Answer: a) $2\sqrt{3}$, b) $2\sqrt{7} + 2\sqrt{2}$.

### Example 3: tiles along a wall

A tiler has square tiles with an area of $50\,\text{cm}^2$. He lays them in one row, without joints, along a wall that is $1\,\text{m}$ long. How many whole tiles fit in the row, and how much space is left?

**Podatki:** area of a tile $S = 50\,\text{cm}^2$, length of the wall $d = 1\,\text{m} = 100\,\text{cm}$, the tiles are square, there are no joints
**Iščemo:** the number of whole tiles and the space left along the wall

:::formula
$s = \sqrt{S}$, $\;\sqrt{a^2 \cdot b} = a\sqrt{b}$ and $\;\dfrac{a}{\sqrt{b}} = \dfrac{a\sqrt{b}}{b}$
:::

**Rešitev:**

1. A square with area $S$ has side $\sqrt{S}$: $s = \sqrt{50} = \sqrt{25 \cdot 2} = 5\sqrt{2}\,\text{cm} \approx 7.07\,\text{cm}$.
2. The number of tiles is the length of the wall divided by the side: $\dfrac{100}{5\sqrt{2}} = \dfrac{20}{\sqrt{2}}$.
3. We rationalise, so that we multiply instead of dividing by a root: $\dfrac{20}{\sqrt{2}} = \dfrac{20\sqrt{2}}{2} = 10\sqrt{2} \approx 14.14$.
4. There are $14$ whole tiles. They take up $14 \cdot 5\sqrt{2} = 70\sqrt{2} \approx 98.99\,\text{cm}$.
5. This leaves $100 - 70\sqrt{2} \approx 1.01\,\text{cm}$.
6. Answer: $14$ whole tiles fit in the row. At the end about $1\,\text{cm}$ is left, which is filled with a cut piece of tile.

### Example 4: your turn

Calculate and simplify: $\dfrac{\sqrt{3} + \sqrt{2}}{\sqrt{3} - \sqrt{2}} - \dfrac{\sqrt{3} - \sqrt{2}}{\sqrt{3} + \sqrt{2}}$.

**Podatki:** the expression $\dfrac{\sqrt{3} + \sqrt{2}}{\sqrt{3} - \sqrt{2}} - \dfrac{\sqrt{3} - \sqrt{2}}{\sqrt{3} + \sqrt{2}}$ is given (no further numerical data)
**Iščemo:** the value of the expression in its simplest form

:::formula
$\left(\sqrt{a} \pm \sqrt{b}\right)^2 = a \pm 2\sqrt{ab} + b$ and $\;\left(\sqrt{a} - \sqrt{b}\right)\left(\sqrt{a} + \sqrt{b}\right) = a - b$
:::

**Rešitev:**

1. We multiply the numerator and denominator of the first fraction by $\sqrt{3} + \sqrt{2}$: the denominator is $3 - 2 = 1$, and the numerator is $\left(\sqrt{3} + \sqrt{2}\right)^2 = 3 + 2\sqrt{6} + 2 = 5 + 2\sqrt{6}$. So the first fraction is $5 + 2\sqrt{6}$.
2. Do the second fraction yourself, in the same way, with $\sqrt{3} - \sqrt{2}$. Then subtract the two results and check with approximations:

:::premisli
What do you get for the second fraction, and what for the whole expression?
---
The second fraction: the denominator is $3 - 2 = 1$, the numerator $\left(\sqrt{3} - \sqrt{2}\right)^2 = 3 - 2\sqrt{6} + 2 = 5 - 2\sqrt{6}$. The difference: $\left(5 + 2\sqrt{6}\right) - \left(5 - 2\sqrt{6}\right) = 4\sqrt{6}$. Check: the first fraction is about $9.899$, the second $0.101$, the difference $9.798$, and $4\sqrt{6} \approx 9.798$.
:::

### Example 5: constructing roots

With a ruler, a set square and compasses, draw line segments of length $\sqrt{13}\,\text{cm}$ and $\sqrt{7}\,\text{cm}$.

**Podatki:** lengths $\sqrt{13}\,\text{cm}$ and $\sqrt{7}\,\text{cm}$; tools: ruler, set square (for the right angle) and compasses
**Iščemo:** the construction of both line segments

:::formula
A hypotenuse with shorter sides $p$ and $q$ measures $\sqrt{p^2 + q^2}$; a shorter side with hypotenuse $h$ and other shorter side $p$ measures $\sqrt{h^2 - p^2}$.
:::

**Rešitev:**

1. We write the number $13$ as a sum of squares: $13 = 4 + 9 = 2^2 + 3^2$. So $\sqrt{13}$ is the hypotenuse of a triangle with shorter sides $2\,\text{cm}$ and $3\,\text{cm}$.
2. Draw a line segment of $3\,\text{cm}$, use the set square to draw a perpendicular at one endpoint, and mark off $2\,\text{cm}$ on it. The segment joining the free endpoints measures $\sqrt{13}\,\text{cm} \approx 3.61\,\text{cm}$.
3. The number $7$ is not a sum of two squares of integers, but it is a difference: $7 = 16 - 9 = 4^2 - 3^2$. So $\sqrt{7}$ is a shorter side of a triangle with hypotenuse $4\,\text{cm}$ and other shorter side $3\,\text{cm}$.
4. Draw a line segment of $3\,\text{cm}$ and a perpendicular at one endpoint. Open the compasses to $4\,\text{cm}$, put the point at the other endpoint of the segment and draw an arc across the perpendicular. The part of the perpendicular up to the mark measures $\sqrt{16 - 9} = \sqrt{7}\,\text{cm} \approx 2.65\,\text{cm}$.
5. Answer: $\sqrt{13}$ is the hypotenuse of a triangle with shorter sides $2$ and $3$, $\sqrt{7}$ is a shorter side of a triangle with hypotenuse $4$ and other shorter side $3$ (in centimetres). With a ruler you measure about $3.6\,\text{cm}$ and $2.6\,\text{cm}$.

### Example 6: in your head and with a calculator

a) Work out $\sqrt[3]{-0.125}$ and $\sqrt[3]{\dfrac{8}{27}}$ in your head. b) Use a calculator to work out $\sqrt[3]{-20}$ and $\sqrt[4]{500}$ to three decimal places and check the results. c) An investment in a fund grows by $30\,\%$ in $5$ years. Each year it is multiplied by the same factor $q$. What is $q$?

**Podatki:** radicands $-0.125$; $\dfrac{8}{27}$; $-20$ and $500$; growth of the investment by $30\,\%$ (factor $1.3$) in $5$ years
**Iščemo:** the values of the roots and the yearly factor $q$

:::formula
$b = \sqrt[n]{a}$ means $b^n = a$; on the calculator, the key $\sqrt[\square]{\square}$ or a power with exponent $\frac{1}{n}$
:::

**Rešitev:**

1. a) $(-0.5)^3 = -0.125$, so $\sqrt[3]{-0.125} = -0.5$. Since $2^3 = 8$ and $3^3 = 27$, we have $\sqrt[3]{\dfrac{8}{27}} = \dfrac{2}{3}$.
2. b) The calculator gives $\sqrt[3]{-20} \approx -2.714$. Check: $(-2.714)^3 \approx -19.99$, and the estimate: $-27 < -20 < -8$, so the root is between $-3$ and $-2$.
3. b) With the $n$th root key (first $4$, then $500$) we get $\sqrt[4]{500} \approx 4.729$. Check: $4.729^4 \approx 500.1$; since $4^4 = 256$ and $5^4 = 625$, the root is between $4$ and $5$.
4. c) In five years the investment is multiplied by $q^5$, so we have the equation $q^5 = 1.3$ and $q = \sqrt[5]{1.3} \approx 1.0539$.
5. Answer: a) $-0.5$ and $\dfrac{2}{3}$; b) $\sqrt[3]{-20} \approx -2.714$ and $\sqrt[4]{500} \approx 4.729$; c) $q \approx 1.054$. The investment grows by about $5.4\,\%$ each year, not by $30\,\% : 5 = 6\,\%$.

## Pogoste napake

- **The root of a sum as a sum of roots.** Writing $\sqrt{a + b} = \sqrt{a} + \sqrt{b}$ is wrong, because the rule holds only for a product and a quotient. If there is a sum under the root, you must not split it. Test: $\sqrt{9 + 16} = 5 \ne 7$.
- **$\sqrt{x^2} = x$.** This holds only for $x \ge 0$. For $x = -3$ we have $\sqrt{(-3)^2} = 3$. Correct: $\sqrt{x^2} = |x|$.
- **Adding different roots.** $2\sqrt{3} + 3\sqrt{5} = 5\sqrt{8}$ is not true. We add only terms with the same number under the root. Simplify the roots first, and only then decide whether they are like roots.
- **The wrong factor when rationalising.** With $\dfrac{1}{\sqrt{5} - \sqrt{2}}$ you must not multiply the numerator and denominator by $\sqrt{5} - \sqrt{2}$, because you get $\left(\sqrt{5} - \sqrt{2}\right)^2 = 7 - 2\sqrt{10}$, which still contains a root. You must use the expression with the opposite sign, $\sqrt{5} + \sqrt{2}$, to get $5 - 2 = 3$.
- **Simplifying a root only halfway.** $\sqrt{72} = 2\sqrt{18}$ is true but is not the final form, because $18$ still contains the perfect square $9$. You must take out the *largest* perfect square: $72 = 36 \cdot 2$, so $\sqrt{72} = 6\sqrt{2}$.

## Povzetek

- $\sqrt{a}$ is defined for $a \ge 0$ and is non-negative.

$$\left(\sqrt{a}\right)^2 = a, \quad \sqrt{x^2} = |x|$$

**Rules** for $a, b \ge 0$ (with a fraction, $b > 0$):

$$\sqrt{ab} = \sqrt{a}\,\sqrt{b}$$

$$\sqrt{\frac{a}{b}} = \frac{\sqrt{a}}{\sqrt{b}}$$

There is no rule for a sum:

$$\sqrt{a + b} \ne \sqrt{a} + \sqrt{b}$$

- An **even root** of a negative number is not real; an **odd** one is: $\sqrt[3]{-8} = -2$.

**You add only like roots:**

$$p\sqrt{b} + q\sqrt{b} = (p + q)\sqrt{b}$$

**Simplifying roots** ($a, b \ge 0$); you must take out the largest perfect square:

$$\sqrt{a^2 b} = a\sqrt{b}$$

**Rationalising:**

$$\frac{a}{\sqrt{b}} = \frac{a\sqrt{b}}{b}$$

**Conjugate expression:**

$$\left(\sqrt{a} - \sqrt{b}\right)\left(\sqrt{a} + \sqrt{b}\right) = a - b$$

- You construct the line segment $\sqrt{n}$ with Pythagoras' theorem: as a hypotenuse $\sqrt{p^2 + q^2}$ or as a shorter side $\sqrt{h^2 - p^2}$.
- On a calculator: the $n$th root key or the power $a^{1/n}$ with the exponent in brackets; check the result by raising to the power.

## Ponovitev

**Formule**
- $\sqrt{x^2} = |x|$, $\;\left(\sqrt{a}\right)^2 = a$ (learn by heart)
- $\sqrt{ab} = \sqrt{a}\sqrt{b}$, $\;\sqrt{\dfrac{a}{b}} = \dfrac{\sqrt{a}}{\sqrt{b}}$ for $a, b \ge 0$ (with a fraction, $b > 0$) (learn by heart)
- $p\sqrt{b} + q\sqrt{b} = (p + q)\sqrt{b}$ (learn by heart)
- $\sqrt{a^2 b} = a\sqrt{b}$ for $a, b \ge 0$ (learn by heart)
- $\dfrac{a}{\sqrt{b}} = \dfrac{a\sqrt{b}}{b}$ (learn by heart)
- $\left(\sqrt{a} - \sqrt{b}\right)\left(\sqrt{a} + \sqrt{b}\right) = a - b$ (learn by heart)

**Postopek**
1. Simplify the roots: take out the largest perfect square.
2. Add like roots.
3. Rationalise the denominator: multiply the numerator and denominator by the root or by the conjugate expression.
4. Check the result by raising to the power or on a calculator.

**Pazi na**
- $\sqrt{a + b} \ne \sqrt{a} + \sqrt{b}$: the rule holds only for a product and a quotient.
- You add only roots with the same number under the root; simplify the roots first.
- With $\sqrt{a} - \sqrt{b}$ in the denominator, multiply the numerator and denominator by $\sqrt{a} + \sqrt{b}$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Calculate and write the result as simply as possible: $\sqrt{48} + \dfrac{9}{\sqrt{3}} - \sqrt{75}$.

**Rešitev:**

1. We simplify the roots: $\sqrt{48} = \sqrt{16 \cdot 3} = 4\sqrt{3}$ and $\sqrt{75} = \sqrt{25 \cdot 3} = 5\sqrt{3}$.
2. We rationalise: $\dfrac{9}{\sqrt{3}} = \dfrac{9\sqrt{3}}{3} = 3\sqrt{3}$.
3. We add the like roots: $4\sqrt{3} + 3\sqrt{3} - 5\sqrt{3} = 2\sqrt{3}$.
4. Answer: $2\sqrt{3}$.

**Točkovanje:** 1 mark for simplifying both roots, 1 mark for rationalising $\dfrac{9}{\sqrt{3}} = 3\sqrt{3}$, 1 mark for the result $2\sqrt{3}$.

### Question 2: shorter structured question, 6 marks, Paper 2 (with a calculator)

A cube has volume $V = 128\,\text{cm}^3$.

a) Write down an equation for the edge $c$ of the cube and use it to express $c$ exactly, with a simplified cube root. (2 marks)
b) Calculate the edge $c$ and the diagonal of a face of the cube $D = c\sqrt{2}$. Round the results to two decimal places. (2 marks)
c) Calculate the exact volume of a cube whose edge has length $D$, and then round it to whole cubic centimetres. (2 marks)

**Rešitev:**

1. a) $c^3 = 128$. The exponent $3$ is odd, so the equation has exactly one real solution $c = \sqrt[3]{128}$.
2. a) $128 = 64 \cdot 2 = 4^3 \cdot 2$, so $c = \sqrt[3]{4^3 \cdot 2} = 4\sqrt[3]{2}\,\text{cm}$.
3. b) With a calculator (the $n$th root key or the power $128^{1/3}$): $c \approx 5.039684$, so $c \approx 5.04\,\text{cm}$.
4. b) $D = c\sqrt{2} = 4\sqrt[3]{2} \cdot \sqrt{2} \approx 7.127190$, so $D \approx 7.13\,\text{cm}$.
5. c) $D^3 = \left(c\sqrt{2}\right)^3 = c^3 \cdot \left(\sqrt{2}\right)^3 = 128 \cdot 2\sqrt{2} = 256\sqrt{2}\,\text{cm}^3$.
6. c) $256\sqrt{2} \approx 362.0387$, so about $362\,\text{cm}^3$.
7. Answer: $c = 4\sqrt[3]{2}\,\text{cm} \approx 5.04\,\text{cm}$; $D \approx 7.13\,\text{cm}$; the volume of the larger cube is $256\sqrt{2}\,\text{cm}^3 \approx 362\,\text{cm}^3$.

**Točkovanje:** a) 1 mark for the equation $c^3 = 128$, 1 mark for $c = 4\sqrt[3]{2}\,\text{cm}$; b) 1 mark for $c \approx 5.04\,\text{cm}$ and 1 mark for $D \approx 7.13\,\text{cm}$; c) 1 mark for the exact value $256\sqrt{2}\,\text{cm}^3$ and 1 mark for the rounded value $362\,\text{cm}^3$.

### Oral question 1

:::premisli
Under what conditions does the $n$th root of a real number $a$ exist, and how many real solutions does the equation $x^n = a$ have?
---
When the index $n$ is even, $\sqrt[n]{a}$ is defined only for $a \ge 0$ and is non-negative by convention. So for even $n$ the equation $x^n = a$ has two solutions $\pm\sqrt[n]{a}$ if $a > 0$, one solution $0$ if $a = 0$, and no real solution if $a < 0$. When $n$ is odd, $\sqrt[n]{a}$ is defined for every real number $a$, including negative ones. For odd $n$ the equation $x^n = a$ has exactly one real solution $x = \sqrt[n]{a}$.
:::

### Oral question 2

:::premisli
What does it mean to rationalise the denominator of a fraction, and how do we do it when the denominator is a difference of two square roots?
---
Rationalising the denominator means rewriting the fraction as an equal fraction that has no root in the denominator. We multiply the numerator and the denominator by the same expression, so the value of the fraction does not change. With the denominator $\sqrt{a} - \sqrt{b}$ we use the conjugate expression $\sqrt{a} + \sqrt{b}$. By the difference of two squares, $\left(\sqrt{a} - \sqrt{b}\right)\left(\sqrt{a} + \sqrt{b}\right) = a - b$, which no longer contains a root.
:::

### Oral question 3

:::premisli
Prove that the number $\sqrt{2}$ is irrational, that is, that it cannot be written as a fraction.
---
Suppose the opposite, that $\sqrt{2} = \frac{p}{q}$, where $p$ and $q$ are coprime natural numbers. Squaring gives $p^2 = 2q^2$, so $p^2$ is an even number, and $p$ is even too, since the square of an odd number is odd. We write $p = 2r$ and get $4r^2 = 2q^2$, that is $q^2 = 2r^2$, so $q$ is even as well. The numbers $p$ and $q$ are then both even, which contradicts the assumption that they are coprime, so $\sqrt{2}$ is not a rational number.
:::

## Drugače: Na sliki

The square root is the **side length of a square** with a given area. A square with side $1\,\text{cm}$ has area $1\,\text{cm}^2$, and by Pythagoras' theorem its diagonal is $\sqrt{2}\,\text{cm}$ long. A square with area $2\,\text{cm}^2$ has side $\sqrt{2}\,\text{cm} \approx 1.41\,\text{cm}$.

We can see the rule for a product on a rectangle with sides $\sqrt{2}$ and $\sqrt{3}$: its area is $\sqrt{2} \cdot \sqrt{3}$, which equals the area of a square with side $\sqrt{6}$. So $\sqrt{2}\sqrt{3} = \sqrt{6}$. With $\sqrt{6} \approx 2.449$ you can also check this: $1.414 \cdot 1.732 \approx 2.449$.

The graph of the function $y = \sqrt{x}$ lies in the first quadrant. It starts at the origin and then rises more and more slowly. Some points:

| $x$ | $y = \sqrt{x}$ |
|---|---|
| $0$ | $0$ |
| $1$ | $1$ |
| $4$ | $2$ |
| $9$ | $3$ |
| $16$ | $4$ |

For negative $x$ there is no graph, since the root of a negative number is not real. You can try out the graph in the simulation below (“Graphs of root functions”).

## Drugače: Kot zgodba

Tone, a master carpenter, and Maja, his apprentice, are making a square wooden frame with side $1.2\,\text{m}$ for a flower bed. To keep the frame from going out of shape, they will nail a diagonal lath from corner to corner. Maja measures it with a tape measure and gets about $1.70\,\text{m}$.

“Let's check it by calculation,” says Tone. “By Pythagoras, the diagonal is $\sqrt{1.2^2 + 1.2^2} = \sqrt{2 \cdot 1.2^2}$. The square is a factor, so you take it out of the root: the diagonal is $1.2\sqrt{2} \approx 1.697\,\text{m}$.” Maja's measurement was right to the centimetre.

For another bed they have only a lath that is $1.2\,\text{m}$ long, which is to be exactly the diagonal. What is the side? From the equation $s\sqrt{2} = 1.2$ it follows that $s = \dfrac{1.2}{\sqrt{2}}$. Maja frowns, since she cannot divide by $1.414$ in her head. Tone multiplies the numerator and denominator by $\sqrt{2}$ and gets $\dfrac{1.2\sqrt{2}}{2} = 0.6\sqrt{2}$. Now they only need to multiply: $0.6 \cdot 1.414 \approx 0.85\,\text{m}$.

“That's why we rationalise,” says Tone. “Multiplying is easier than dividing by a root.”

## Drugače: Korak za korakom s številkami

**Simplifying $\sqrt{180}$.**

1. Factorise the number under the root into primes: $180 = 2 \cdot 2 \cdot 3 \cdot 3 \cdot 5 = 2^2 \cdot 3^2 \cdot 5$.
2. Each pair of equal primes comes out of the root as one number: $\sqrt{2^2 \cdot 3^2 \cdot 5} = 2 \cdot 3 \cdot \sqrt{5}$.
3. The result is $6\sqrt{5}$.
4. Check: $\sqrt{180} \approx 13.416$ and $6\sqrt{5} \approx 6 \cdot 2.236 = 13.416$.

**Rationalising $\dfrac{7}{2\sqrt{5}}$.**

1. The denominator contains the root $\sqrt{5}$. We multiply the numerator and denominator by $\sqrt{5}$, not by $2\sqrt{5}$.
2. Numerator: $7 \cdot \sqrt{5} = 7\sqrt{5}$. Denominator: $2\sqrt{5} \cdot \sqrt{5} = 2 \cdot 5 = 10$.
3. Result: $\dfrac{7\sqrt{5}}{10}$.
4. Check: $\dfrac{7}{2 \cdot 2.236} \approx 1.565$ and $\dfrac{7 \cdot 2.236}{10} \approx 1.565$.

**The cube root $\sqrt[3]{54}$.** We find a perfect cube: $54 = 27 \cdot 2$, so $\sqrt[3]{54} = 3\sqrt[3]{2} \approx 3.78$.

## Drugače: Bolj natančno

**Why does the rule for a product hold?** Let $a, b \ge 0$. The number $\sqrt{a}\sqrt{b}$ is non-negative and its square is $\left(\sqrt{a}\sqrt{b}\right)^2 = \sqrt{a}^2 \cdot \sqrt{b}^2 = ab$. But the only non-negative number whose square is $ab$ is, by definition, $\sqrt{ab}$, so $\sqrt{a}\sqrt{b} = \sqrt{ab}$.

**Why is $\sqrt{x^2} = |x|$?** The number $\sqrt{x^2}$ is by definition non-negative and has the square $x^2$. For $x \ge 0$ the number with this property is $x$, and for $x < 0$ it is $-x$. This is exactly the definition of the absolute value.

**Why does the conjugate expression work?** In the product $(u - v)(u + v)$ the mixed terms cancel out and $u^2 - v^2$ remains. If we substitute $u = \sqrt{a}$ and $v = \sqrt{b}$, the squares remove the roots and the rational number $a - b$ remains.

**Why is $\sqrt{2}$ irrational?** Suppose that $\sqrt{2} = \dfrac{p}{q}$ with coprime natural numbers $p$ and $q$ (they have no common factor greater than $1$). Then $p^2 = 2q^2$, so $p^2$ is even, and therefore $p$ is even too. We write $p = 2r$ and get $4r^2 = 2q^2$, that is $q^2 = 2r^2$, and $q$ is even as well. This is a contradiction, since $p$ and $q$ are then not coprime.

## Preveri se

? Which row correctly shows the values of $\sqrt{x}$ for $x = 4$, $9$ and $16$ (in this order)?
- $16$, $81$, $256$
~ These are the squares $x^2$. The root is the reverse: you are looking for the number whose square is $x$.
- $2$; $4.5$; $8$
~ These are the halves $\dfrac{x}{2}$. The root of $9$ is $3$, because $3^2 = 9$.
+ $2$, $3$, $4$
> $2^2 = 4$, $3^2 = 9$ and $4^2 = 16$, so $\sqrt{4} = 2$, $\sqrt{9} = 3$ and $\sqrt{16} = 4$.

? Estimate $5\sqrt{3}$ without a calculator. Between which two consecutive integers does it lie?
- between $3$ and $4$
~ That gives you $\sqrt{15}$: you brought the factor $5$ under the root without squaring it. The correct form is $5\sqrt{3} = \sqrt{25 \cdot 3} = \sqrt{75}$.
- between $6$ and $7$
~ You added: $5 + \sqrt{3} \approx 6.73$. Writing $5\sqrt{3}$ means the product $5 \cdot \sqrt{3}$.
+ between $8$ and $9$
> $5\sqrt{3} = \sqrt{75}$ and $8^2 = 64 < 75 < 81 = 9^2$, so $8 < 5\sqrt{3} < 9$ (more precisely $5\sqrt{3} \approx 8.66$).

? Why do we multiply the numerator and denominator of $\dfrac{1}{\sqrt{5} - \sqrt{2}}$ by $\sqrt{5} + \sqrt{2}$ and not by $\sqrt{5} - \sqrt{2}$?
- Because the denominator simplifies to $\sqrt{7}$.
~ It is wrong to think that $\sqrt{5} + \sqrt{2}$ equals $\sqrt{7}$: a sum of roots is not the root of the sum ($3.65$ versus $2.65$).
+ Because the product with $\sqrt{5} + \sqrt{2}$ gives $5 - 2 = 3$ without a root, while the square $\left(\sqrt{5} - \sqrt{2}\right)^2 = 7 - 2\sqrt{10}$ still has a root.
- Because this increases the value of the fraction and makes it easier to calculate.
~ This does not change the value: we are multiplying the fraction by $\dfrac{\sqrt{5} + \sqrt{2}}{\sqrt{5} + \sqrt{2}} = 1$.
> The conjugate expression gives a difference of two squares, in which the roots disappear: $\dfrac{1}{\sqrt{5} - \sqrt{2}} = \dfrac{\sqrt{5} + \sqrt{2}}{3}$.

? Which root is equal to $3\sqrt{5}$?
- $\sqrt{15}$
~ When you bring the factor in front of the root under the root, you square it: $3 = \sqrt{9}$, not $\sqrt{3}$.
+ $\sqrt{45}$
- $\sqrt{75}$
~ $\sqrt{75} = \sqrt{25 \cdot 3} = 5\sqrt{3}$: you swapped the number in front of the root and the number under it.
> $3\sqrt{5} = \sqrt{9} \cdot \sqrt{5} = \sqrt{45}$. Test by simplifying the root: $\sqrt{45} = \sqrt{9 \cdot 5} = 3\sqrt{5}$.

? A carpenter is making a square board with side $30\,\text{cm}$ for a stool. How long is its diagonal?
- $60\,\text{cm}$
~ The diagonal is not the sum of the sides. By Pythagoras it is $\sqrt{30^2 + 30^2}$, and the root of a sum is not a sum of roots.
- $\sqrt{60}\,\text{cm} \approx 7.7\,\text{cm}$
~ The squares of the sides go under the root, not the sides: $30^2 + 30^2 = 1800$.
+ $30\sqrt{2}\,\text{cm} \approx 42.4\,\text{cm}$
- $900\sqrt{2}\,\text{cm}$
~ You take $\sqrt{900} = 30$ out of the root, not $900$.
> $\sqrt{30^2 + 30^2} = \sqrt{900 \cdot 2} = 30\sqrt{2} \approx 42.4\,\text{cm}$.

? (no calculator) To construct the line segment $\sqrt{n}$, you draw a right-angled triangle with shorter sides $1$ and $4$. Its hypotenuse measures $\sqrt{n}$. What is $n$?
= 17 | 0
~ 5 | You added the two shorter sides, $1 + 4$. By Pythagoras' theorem, the squares of the two shorter sides go under the root.
~ 15 | You subtracted the squares, $16 - 1$. This gives you a shorter side of a triangle with hypotenuse $4$, not the hypotenuse.
> The hypotenuse is $\sqrt{1^2 + 4^2} = \sqrt{17}$, so $n = 17$.

? Use a calculator to work out $\sqrt[5]{300}$ and round the result to two decimal places.
= 3.13
~ 60 | You typed 300 ^ 1 ÷ 5 without brackets, so the calculator worked out $300 : 5$. The exponent $\frac{1}{5}$ must be in brackets.
~ 17.32 | This is the square root $\sqrt{300}$. With the $n$th root key, you first enter the index $5$.
> $\sqrt[5]{300} \approx 3.129$, rounded $3.13$. Check: $3.129^5 \approx 300$, estimate: $3^5 = 243 < 300 < 1024 = 4^5$.

<<RACUN
enako: sqrt(48) | 4*sqrt(3)
enako: sqrt(75) | 5*sqrt(3)
enako: 9/sqrt(3) | 3*sqrt(3)
enako: sqrt(48)+9/sqrt(3)-sqrt(75) | 2*sqrt(3)
resi: c^3=128 | c | 4*2^(1/3)
enako: 128^(1/3) | 4*2^(1/3)
vrednost: 128^(1/3) | 5.04
vrednost: 128^(1/3)*sqrt(2) | 7.13
enako: (4*2^(1/3)*sqrt(2))^3 | 256*sqrt(2)
vrednost: 256*sqrt(2) | 362.04
enako: sqrt(2^2+3^2) | sqrt(13)
enako: sqrt(4^2-3^2) | sqrt(7)
vrednost: sqrt(13) | 3.61
vrednost: sqrt(7) | 2.65
vrednost: 50^(1/3) | 3.684
vrednost: 200^(1/5) | 2.885
vrednost: 300^(1/5) | 3.13
vrednost: 3.129^5 | 299.94
enako: (-1/2)^3 | -1/8
enako: (2/3)^3 | 8/27
vrednost: -(20^(1/3)) | -2.714
vrednost: 500^(1/4) | 4.729
vrednost: 1.3^(1/5) | 1.0539
enako: 1^2+4^2 | 17
>>

:::simboli
a | radicand; when simplifying roots, the factor in front of the root; when rationalising, the numerator of the fraction | | | a ≥ 0 for a square root
n, m | index of the root | | | a natural number, n ≥ 2; when constructing roots (spiral, question), $n$ is the number under the root $\sqrt{n}$
b | radicand (the factor under the root) | | | b > 0 when dividing; in the definition of the $n$th root and in Example 6, the value of the root, $b^n = a$
x | a real number | | | the root of x² is the absolute value of x
p, q | coefficients in front of the same root | | | in the proof that $\sqrt{2}$ is irrational, the numerator and denominator of the fraction; when constructing roots, the two shorter sides; in Example 6, $q$ is the yearly growth factor
h | hypotenuse when constructing a root | | cm |
S | area of a tile | | cm^2 |
s | side of a square | s = \sqrt{S} | cm |
d | length of the wall | | cm |
V | volume of the cube | V = c^3 | cm^3 |
c | edge of the cube | c = \sqrt[3]{V} | cm |
D | diagonal of a face of the cube | D = c\sqrt{2} | cm |
:::
