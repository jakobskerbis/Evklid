---
izvirnik: 521e001abcbe
stanje: preverjeno
demo: graf
avtor: AI
---

## Zakaj se tega učimo

In the 17th century the English mathematicians John Wallis and Isaac Newton were looking for a way to calculate with roots as simply as with powers. Wallis thought about powers with negative and fractional exponents, and Newton wrote roots as powers in his calculations, for example $a^{\frac{1}{2}}$ instead of $\sqrt{a}$. This notation has survived to this day.

Today you also meet it in medicine. To work out the dose of some medicines, doctors need the patient's body surface area, which they calculate as a power with the exponent $\frac{1}{2}$. Vets estimate a dog's daily energy requirement at rest with the expression $70 \cdot M^{\frac{3}{4}}$, where $M$ is the mass in kilograms. What does the exponent $\frac{3}{4}$ mean, and how do you calculate it without a calculator? The answer lies in the connection between powers and roots, which you already know.

## Razlaga

**1. A ladder of powers.** The number $16$ is $16^1$, and the number $1$ is $16^0$. From the exponent $0$ to the exponent $1$ the value is multiplied by $16$. Let's divide this path into four equal steps, where each step multiplies the value by the same factor. Since $2 \cdot 2 \cdot 2 \cdot 2 = 16$, this factor is $2$:

| exponent | power | value |
|---|---|---|
| $0$ | $16^0$ | $1$ |
| $\frac{1}{4}$ | $16^{\frac{1}{4}}$ | $2$ |
| $\frac{1}{2}$ | $16^{\frac{1}{2}}$ | $4$ |
| $\frac{3}{4}$ | $16^{\frac{3}{4}}$ | $8$ |
| $1$ | $16^1$ | $16$ |

The exponent grows by $\frac{1}{4}$, and the value doubles each time. In the middle of the ladder we have $4 = \sqrt{16}$, on the first rung $2 = \sqrt[4]{16}$, and on the third $8 = \left(\sqrt[4]{16}\right)^3$. So the fraction in the exponent tells you which root to take and to which power to raise it.

:::premisli
Continue the ladder in both directions: what is $16^{\frac{5}{4}}$ and what is $16^{-\frac{1}{4}}$?
---
A step up multiplies by $2$: $16^{\frac{5}{4}} = 16 \cdot 2 = 32$. A step down from $16^0 = 1$ divides by $2$: $16^{-\frac{1}{4}} = \frac{1}{2}$.
:::

**2. Revision of the rules for powers.** For $a, b \ne 0$ and integers $m, n$ we have:

$$a^m \cdot a^n = a^{m+n}, \qquad a^m : a^n = a^{m-n}, \qquad \left(a^m\right)^n = a^{m \cdot n},$$
$$(a \cdot b)^n = a^n \cdot b^n, \qquad a^0 = 1, \qquad a^{-n} = \frac{1}{a^n}.$$

**3. What should $a^{\frac{1}{2}}$ mean?** We want the rules to hold for fractions in the exponent too. If the rule $\left(a^m\right)^n = a^{m \cdot n}$ holds, then

$$\left(a^{\frac{1}{2}}\right)^2 = a^{\frac{1}{2} \cdot 2} = a^1 = a.$$

So the number $a^{\frac{1}{2}}$ is the number whose square is $a$. This is exactly $\sqrt{a}$. The same is true of the $n$-th root: since $\left(a^{\frac{1}{n}}\right)^n = a$ must hold, $a^{\frac{1}{n}} = \sqrt[n]{a}$.

**4. Definition.** We write the ladder with symbols. Let $a > 0$, let $m$ be an integer and $n$ a natural number ($n \ge 2$). Then

$$a^{\frac{m}{n}} = \sqrt[n]{a^m} = \left(\sqrt[n]{a}\right)^m.$$

The denominator of the fraction tells you the **degree of the root**, and the numerator the **exponent of the power**. Both forms on the right give the same number. In mental calculation it is usually easier to take the root first and then raise to the power, because the numbers are smaller: $8^{\frac{2}{3}} = \left(\sqrt[3]{8}\right)^2 = 2^2 = 4$.

For the base $0$ and a positive exponent, $0^{\frac{m}{n}} = 0$.

:::premisli
Is $0.25^{\frac{1}{2}}$ greater or less than $0.25$? Predict, then calculate.
---
Greater: $0.25^{\frac{1}{2}} = \sqrt{0.25} = 0.5$. For a base between $0$ and $1$ the root makes the number larger, because $0.5 \cdot 0.5 = 0.25$ is less than $0.5$.
:::

**5. A negative exponent.** As with integer exponents, we have

$$a^{-\frac{m}{n}} = \frac{1}{a^{\frac{m}{n}}}.$$

For example $25^{-\frac{1}{2}} = \dfrac{1}{\sqrt{25}} = \dfrac{1}{5}$. A negative exponent does not mean a negative result, but a reciprocal.

**6. Why do we require $a > 0$?** A fraction can be written in several ways: $\dfrac{1}{3} = \dfrac{2}{6}$. For a positive base this causes no problems. For a negative base, however, we would get a contradiction: with the first form we would have $(-8)^{\frac{1}{3}} = \sqrt[3]{-8} = -2$, and with the second $(-8)^{\frac{2}{6}} = \sqrt[6]{(-8)^2} = \sqrt[6]{64} = 2$. This is why we do not use powers with a rational exponent and a negative base. The cube root $\sqrt[3]{-8} = -2$ does of course exist; we just do not write it as a power.

**7. The rules still hold.** For $a, b > 0$ and rational numbers $r, s$ the same rules hold as for integer exponents:

| Rule | Example |
|---|---|
| $a^r \cdot a^s = a^{r+s}$ | $a^{\frac{1}{2}} \cdot a^{\frac{1}{3}} = a^{\frac{5}{6}}$ |
| $a^r : a^s = a^{r-s}$ | $a^{\frac{3}{4}} : a^{\frac{1}{4}} = a^{\frac{1}{2}}$ |
| $\left(a^r\right)^s = a^{r \cdot s}$ | $\left(a^{\frac{2}{3}}\right)^{\frac{3}{4}} = a^{\frac{1}{2}}$ |
| $(a \cdot b)^r = a^r \cdot b^r$ | $(4x)^{\frac{1}{2}} = 2x^{\frac{1}{2}}$ |
| $\left(\dfrac{a}{b}\right)^r = \dfrac{a^r}{b^r}$ | $\left(\dfrac{8}{27}\right)^{\frac{1}{3}} = \dfrac{2}{3}$ |

**8. Converting between roots and powers.** The procedure is always the same: we rewrite the root as a power, use the rules for powers and, if we wish, write the result with a root again. This also gives us the rules for roots that you met earlier, for example $\sqrt[m]{\sqrt[n]{a}} = \left(a^{\frac{1}{n}}\right)^{\frac{1}{m}} = a^{\frac{1}{mn}} = \sqrt[mn]{a}$. What is new is that we can multiply roots of **different degrees**: $\sqrt{a} \cdot \sqrt[3]{a} = a^{\frac{1}{2}+\frac{1}{3}} = a^{\frac{5}{6}} = \sqrt[6]{a^5}$.

## Rešeni primeri

### Example 1 (easier)

Calculate the values of the powers: a) $27^{\frac{2}{3}}$, b) $16^{-\frac{3}{4}}$, c) $\left(\dfrac{4}{9}\right)^{\frac{3}{2}}$.

**Podatki:** the powers $27^{\frac{2}{3}}$, $16^{-\frac{3}{4}}$ and $\left(\dfrac{4}{9}\right)^{\frac{3}{2}}$
**Iščemo:** the value of each power

:::formula
$a^{\frac{m}{n}} = \left(\sqrt[n]{a}\right)^m$ and $\;a^{-r} = \dfrac{1}{a^r}$
:::

**Rešitev:**

1. a) $27^{\frac{2}{3}} = \left(\sqrt[3]{27}\right)^2 = 3^2 = 9$.
2. b) First the negative exponent: $16^{-\frac{3}{4}} = \dfrac{1}{16^{\frac{3}{4}}}$. Then $16^{\frac{3}{4}} = \left(\sqrt[4]{16}\right)^3 = 2^3 = 8$. So $16^{-\frac{3}{4}} = \dfrac{1}{8}$.
3. c) We raise the numerator and the denominator to the power: $\left(\dfrac{4}{9}\right)^{\frac{3}{2}} = \dfrac{\left(\sqrt{4}\right)^3}{\left(\sqrt{9}\right)^3} = \dfrac{2^3}{3^3} = \dfrac{8}{27}$.
4. Answer: $27^{\frac{2}{3}} = 9$, $16^{-\frac{3}{4}} = \dfrac{1}{8}$ and $\left(\dfrac{4}{9}\right)^{\frac{3}{2}} = \dfrac{8}{27}$.

### Example 2 (medium)

Simplify the expression $\dfrac{\sqrt{a} \cdot \sqrt[3]{a^2}}{\sqrt[4]{a^3}}$ for $a > 0$ and write the result with a root.

**Podatki:** the expression $\dfrac{\sqrt{a} \cdot \sqrt[3]{a^2}}{\sqrt[4]{a^3}}$, the condition $a > 0$
**Iščemo:** the expression in the form of a single root

:::formula
$\sqrt[n]{a^m} = a^{\frac{m}{n}}$, $\;a^r \cdot a^s = a^{r+s}$, $\;a^r : a^s = a^{r-s}$
:::

**Rešitev:**

1. We write the roots as powers: $\sqrt{a} = a^{\frac{1}{2}}$, $\sqrt[3]{a^2} = a^{\frac{2}{3}}$, $\sqrt[4]{a^3} = a^{\frac{3}{4}}$.
2. The exponent of the result: $\dfrac{1}{2} + \dfrac{2}{3} - \dfrac{3}{4}$. The common denominator is $12$: $\dfrac{6}{12} + \dfrac{8}{12} - \dfrac{9}{12} = \dfrac{5}{12}$.
3. The expression equals $a^{\frac{5}{12}} = \sqrt[12]{a^5}$.
4. Check for $a = 2$: $\dfrac{1.4142 \cdot 1.5874}{1.6818} \approx 1.3348$ and $2^{\frac{5}{12}} \approx 1.3348$.
5. Answer: the expression equals $\sqrt[12]{a^5}$.

### Example 3 (harder): energy at rest

Vets estimate an animal's daily energy requirement at rest with the expression $P = 70 \cdot M^{\frac{3}{4}}$, where $M$ is the mass in kilograms and $P$ is in kilocalories per day. Calculate $P$ for a dog with a mass of $16\,\mathrm{kg}$ and for an animal with a mass of $81\,\mathrm{kg}$. How many times as much energy does the heavier animal need, and how many times as heavy is it?

**Podatki:** $P = 70 \cdot M^{\frac{3}{4}}$ ($P$ in $\mathrm{kcal/day}$, $M$ in $\mathrm{kg}$), $M_1 = 16\,\mathrm{kg}$, $M_2 = 81\,\mathrm{kg}$
**Iščemo:** $P_1$, $P_2$, the ratio $\dfrac{P_2}{P_1}$ and the ratio of the masses $\dfrac{M_2}{M_1}$

:::formula
$P = 70 \cdot M^{\frac{3}{4}}$ and $\;a^{\frac{m}{n}} = \left(\sqrt[n]{a}\right)^m$
:::

**Rešitev:**

1. We take the root first, because the numbers are smaller: $\sqrt[4]{16} = 2$, so $16^{\frac{3}{4}} = 2^3 = 8$.
2. Energy for the dog: $P_1 = 70 \cdot 8 = 560$, that is, $560\,\mathrm{kcal/day}$.
3. Likewise for the heavier animal: $\sqrt[4]{81} = 3$, so $81^{\frac{3}{4}} = 3^3 = 27$ and $P_2 = 70 \cdot 27 = 1890$, that is, $1890\,\mathrm{kcal/day}$.
4. Ratio of the energies: $\dfrac{1890}{560} = 3.375$; ratio of the masses: $\dfrac{81}{16} = 5.0625$.
5. Answer: the dog needs about $560\,\mathrm{kcal}$ per day, the heavier animal $1890\,\mathrm{kcal}$. The heavier animal is about $5$ times as heavy, but it needs only about $3.4$ times as much energy. This is why we do not simply calculate food portions in proportion to mass.

### Example 4: your turn

Simplify the expression $\left(\dfrac{x^{\frac{3}{4}} \cdot y^{-\frac{1}{2}}}{x^{-\frac{1}{4}} \cdot y^{\frac{1}{6}}}\right)^{\frac{3}{2}}$ for $x, y > 0$. Then calculate its value for $x = 4$ and $y = 8$.

**Podatki:** the expression $\left(\dfrac{x^{\frac{3}{4}} \cdot y^{-\frac{1}{2}}}{x^{-\frac{1}{4}} \cdot y^{\frac{1}{6}}}\right)^{\frac{3}{2}}$, the condition $x, y > 0$, the values $x = 4$, $y = 8$
**Iščemo:** the simplified expression and its value

:::formula
$a^r : a^s = a^{r-s}$, $\;(a^r)^s = a^{r \cdot s}$, $\;(a \cdot b)^r = a^r \cdot b^r$
:::

**Rešitev:**

1. First we tidy up the fraction in the brackets; when dividing, we subtract the exponents. For $x$: $\dfrac{3}{4} - \left(-\dfrac{1}{4}\right) = \dfrac{4}{4} = 1$. For $y$: $-\dfrac{1}{2} - \dfrac{1}{6} = -\dfrac{3}{6} - \dfrac{1}{6} = -\dfrac{2}{3}$.
2. So in the brackets we have $x^1 \cdot y^{-\frac{2}{3}}$.
3. We raise to the power $\dfrac{3}{2}$: $x^{1 \cdot \frac{3}{2}} \cdot y^{-\frac{2}{3} \cdot \frac{3}{2}} = x^{\frac{3}{2}} \cdot y^{-1} = \dfrac{x^{\frac{3}{2}}}{y}$.
4. With a root: $x^{\frac{3}{2}} = x^{1 + \frac{1}{2}} = x\sqrt{x}$, so the expression equals $\dfrac{x\sqrt{x}}{y}$.
5. Your turn: substitute $x = 4$ and $y = 8$ into the simplified expression.

:::premisli
What is the value of the expression for $x = 4$ and $y = 8$?
---
$\dfrac{4 \cdot \sqrt{4}}{8} = \dfrac{4 \cdot 2}{8} = 1$. Check in the original expression: the numerator is $4^{\frac{3}{4}} \cdot 8^{-\frac{1}{2}} \approx 2.8284 \cdot 0.3536 \approx 1.000$, the denominator is $4^{-\frac{1}{4}} \cdot 8^{\frac{1}{6}} \approx 0.7071 \cdot 1.4142 \approx 1.000$, the fraction is $1$ and $1^{\frac{3}{2}} = 1$. The expression equals $\dfrac{x\sqrt{x}}{y}$ and has the value $1$.
:::

## Pogoste napake

- **The fraction in the exponent treated as division.** $8^{\frac{1}{3}} = \dfrac{8}{3}$ is wrong. The exponent $\dfrac{1}{3}$ means the cube root, so $8^{\frac{1}{3}} = \sqrt[3]{8} = 2$.
- **A negative exponent treated as a negative number.** $25^{-\frac{1}{2}} = -5$ is not true. The minus in the exponent means the reciprocal: $25^{-\frac{1}{2}} = \dfrac{1}{25^{\frac{1}{2}}} = \dfrac{1}{5}$. A power with a positive base is always positive.
- **The numerator and denominator swapped.** $a^{\frac{2}{3}} = \sqrt{a^3}$ is wrong. The denominator is the degree of the root, the numerator is the exponent: $a^{\frac{2}{3}} = \sqrt[3]{a^2}$. Test with $a = 8$: $\sqrt[3]{64} = 4$, but $\sqrt{512} \approx 22.6$.
- **Adding powers as if multiplying them.** $a^{\frac{1}{2}} + a^{\frac{1}{3}} = a^{\frac{5}{6}}$ is not true. We add exponents only when **multiplying** powers with the same base. For the sum $\sqrt{a} + \sqrt[3]{a}$ there is no rule that would write it as a single power with the base $a$.
- **A negative base.** The expression $(-27)^{\frac{1}{3}}$ is not defined, because writing it with a different fraction, for example $(-27)^{\frac{2}{6}}$, would give a different result. When you need the cube root of a negative number, write it with a root: $\sqrt[3]{-27} = -3$.

## Povzetek

**Definition** for $a > 0$, $m \in \mathbb{Z}$, $n \in \mathbb{N}$, $n \ge 2$:

$$a^{\frac{m}{n}} = \sqrt[n]{a^m} = \left(\sqrt[n]{a}\right)^m$$

In particular:

$$a^{\frac{1}{n}} = \sqrt[n]{a}, \quad a^{\frac{1}{2}} = \sqrt{a}$$

- The **denominator** of the exponent is the degree of the root, the **numerator** is the exponent of the power.
- A **negative exponent** means the reciprocal:

$$a^{-\frac{m}{n}} = \frac{1}{a^{\frac{m}{n}}}$$

- The base must be positive (with the base $0$, the exponent must be positive).
- We do not write powers with a negative base and a rational exponent.

**Rules:**

$$a^r a^s = a^{r+s}, \quad a^r : a^s = a^{r-s}$$

$$(a^r)^s = a^{rs}, \quad (ab)^r = a^r b^r$$

- Convert roots into powers, use the rules and write the result back with a root.

## Ponovitev

**Formule**
- $a^{\frac{m}{n}} = \sqrt[n]{a^m} = \left(\sqrt[n]{a}\right)^m$, $a > 0$ (learn by heart)
- $a^{-\frac{m}{n}} = \dfrac{1}{a^{\frac{m}{n}}}$ (learn by heart)
- $a^r a^s = a^{r+s}$, $\;a^r : a^s = a^{r-s}$ (learn by heart)
- $(a^r)^s = a^{rs}$, $\;(ab)^r = a^r b^r$ (learn by heart)

**Postopek**
1. Convert roots into powers: the denominator is the degree of the root.
2. Use the rules for powers with the same base.
3. Write a negative exponent as a reciprocal.
4. Write the result back with a root.
5. With a negative base, stay with the root: $\sqrt[3]{-27} = -3$, not $(-27)^{\frac{1}{3}}$.

**Pazi na**
- A fraction in the exponent is not division: $8^{\frac{1}{3}} = \sqrt[3]{8} = 2$.
- A negative exponent gives the reciprocal: $25^{-\frac{1}{2}} = \dfrac{1}{5}$.
- The denominator is the degree of the root: $a^{\frac{2}{3}} = \sqrt[3]{a^2}$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Write the expression $\sqrt[3]{2} \cdot \sqrt[4]{8}$ as a power of the number $2$ with a rational exponent. Then write it as the product of an integer and a root.

**Rešitev:**

1. We write the roots as powers: $\sqrt[3]{2} = 2^{\frac{1}{3}}$ and $\sqrt[4]{8} = \sqrt[4]{2^3} = 2^{\frac{3}{4}}$.
2. When multiplying powers with the same base, we add the exponents: $\dfrac{1}{3} + \dfrac{3}{4} = \dfrac{4}{12} + \dfrac{9}{12} = \dfrac{13}{12}$, so the expression equals $2^{\frac{13}{12}}$.
3. Since $\dfrac{13}{12} = 1 + \dfrac{1}{12}$, $2^{\frac{13}{12}} = 2^1 \cdot 2^{\frac{1}{12}} = 2\sqrt[12]{2}$.
4. Answer: $\sqrt[3]{2} \cdot \sqrt[4]{8} = 2^{\frac{13}{12}} = 2\sqrt[12]{2}$.

**Točkovanje:** 1 mark for writing both roots as powers of the number $2$, 1 mark for $2^{\frac{13}{12}}$, 1 mark for $2\sqrt[12]{2}$.

### Question 2: shorter structured question, 6 marks, Paper 2 (with a calculator)

We estimate the heart rate of a mammal at rest with the model $f = 240 \cdot M^{-\frac{1}{4}}$, where $M$ is the mass of the animal in kilograms and $f$ is the heart rate in beats per minute.

a) Calculate the heart rate of a cat with a mass of $4\,\mathrm{kg}$. Round the result to a whole number. (2 marks)
b) According to the model, what is the mass of an animal with a heart rate of $50$ beats per minute? Round the result to the nearest kilogram. (2 marks)
c) According to the model, by what percentage is the heart rate of an animal with ten times the mass lower than the heart rate of the lighter animal? Round the result to a tenth of a per cent. (2 marks)

**Rešitev:**

1. a) $4^{-\frac{1}{4}} = \dfrac{1}{\sqrt[4]{4}} = \dfrac{1}{\sqrt{2}} \approx 0.70711$, so $f = 240 \cdot 4^{-\frac{1}{4}} \approx 169.706$, that is, about $170$ beats per minute.
2. b) From $240 \cdot M^{-\frac{1}{4}} = 50$ we get $M^{-\frac{1}{4}} = \dfrac{50}{240}$, so $M^{\frac{1}{4}} = \dfrac{240}{50} = 4.8$.
3. b) We raise to the power $4$: $M = 4.8^4 = 530.8416$, that is, about $531\,\mathrm{kg}$.
4. c) The ratio of the heart rates for the masses $10M$ and $M$: $\dfrac{240 \cdot (10M)^{-\frac{1}{4}}}{240 \cdot M^{-\frac{1}{4}}} = 10^{-\frac{1}{4}} \approx 0.56234$.
5. c) The heart rate falls by a fraction of $1 - 0.56234 = 0.43766$, that is, by about $43.8\,\%$.
6. Answer: the cat has a heart rate of about $170$ beats per minute; an animal with a heart rate of $50$ has a mass of about $531\,\mathrm{kg}$; with ten times the mass, the heart rate is lower by about $43.8\,\%$.

**Točkovanje:** a) 1 mark for substituting into the model and the value $4^{-\frac{1}{4}}$, 1 mark for $170$ beats per minute; b) 1 mark for $M^{\frac{1}{4}} = 4.8$ (or $M^{-\frac{1}{4}} = \frac{5}{24}$), 1 mark for $M \approx 531\,\mathrm{kg}$; c) 1 mark for the ratio $10^{-\frac{1}{4}}$, 1 mark for the decrease of $43.8\,\%$.

### Oral question 1

:::premisli
How is the power $a^{\frac{m}{n}}$ with a rational exponent defined, and why is $a^{\frac{1}{n}} = \sqrt[n]{a}$?
---
For $a > 0$, an integer $m$ and a natural number $n \ge 2$ we have $a^{\frac{m}{n}} = \sqrt[n]{a^m} = \left(\sqrt[n]{a}\right)^m$. The denominator of the exponent is the degree of the root, and the numerator is the exponent of the power. We choose the definition so that the rule $\left(a^r\right)^s = a^{r \cdot s}$ continues to hold. From it, it follows that $\left(a^{\frac{1}{n}}\right)^n = a^1 = a$, so $a^{\frac{1}{n}}$ is the positive number whose $n$-th power is $a$, that is, $\sqrt[n]{a}$.
:::

### Oral question 2

:::premisli
Give an example that shows why we do not define powers with a rational exponent and a negative base.
---
The fraction $\frac{1}{3}$ can also be written as $\frac{2}{6}$. For the base $-8$ the first form would give $(-8)^{\frac{1}{3}} = \sqrt[3]{-8} = -2$, and the second $(-8)^{\frac{2}{6}} = \sqrt[6]{(-8)^2} = \sqrt[6]{64} = 2$. The same power would have two different values, so for a rational exponent we require a positive base. The cube root $\sqrt[3]{-8} = -2$ exists; we just do not write it as a power.
:::

### Oral question 3

:::premisli
Prove that for $a > 0$ and rational numbers $r$ and $s$ we have $a^r \cdot a^s = a^{r+s}$.
---
We write the fractions with a common denominator: $r = \frac{p}{n}$ and $s = \frac{q}{n}$, where $p$ and $q$ are integers and $n$ is a natural number. The number $c = a^r \cdot a^s$ is positive. By the rules for integer exponents, $c^n = \left(a^{\frac{p}{n}}\right)^n \cdot \left(a^{\frac{q}{n}}\right)^n = a^p \cdot a^q = a^{p+q}$. So $c$ is the positive $n$-th root of the number $a^{p+q}$, that is, $c = a^{\frac{p+q}{n}} = a^{r+s}$.
:::

## Drugače: Z analogijo

An image editing program enlarges a picture $8$ times with one click. What would “a third of a click” be? A smaller click such that three in a row give the same as one whole click. If a third of a click enlarges by the factor $q$, then $q \cdot q \cdot q = 8$ must hold, so $q = 2 = 8^{\frac{1}{3}}$. Two thirds of a click enlarge by $2 \cdot 2 = 4 = 8^{\frac{2}{3}}$.

The minus in the exponent is a click backwards: $8^{-\frac{1}{3}}$ shrinks the picture to half its size, but does not make it “negative”. And why are the factors always positive? Enlarging by the factor $-2$ makes no sense, just as a power with a rational exponent makes no sense for a negative base.

## Drugače: Na sliki

Draw the graphs of the functions $y = x^{\frac{1}{2}}$, $y = x^1$ and $y = x^{\frac{3}{2}}$ for $x \ge 0$. Some values:

| $x$ | $\sqrt{x}$ | $x^1$ | $x\sqrt{x}$ |
|---|---|---|---|
| $0$ | $0$ | $0$ | $0$ |
| $1$ | $1$ | $1$ | $1$ |
| $4$ | $2$ | $4$ | $8$ |
| $9$ | $3$ | $9$ | $27$ |

All three graphs pass through the points $(0, 0)$ and $(1, 1)$, because $1^r = 1$ for every exponent. For $x > 1$ the larger the exponent, the higher the graph. Between $0$ and $1$ it is exactly the opposite: there $\sqrt{x}$ is above the line $y = x$, and $x\sqrt{x}$ is below it. With an exponent between $0$ and $1$ the graph grows more and more slowly and bends downwards, while with an exponent above $1$ it grows faster and faster. The line $y = x$ separates these two groups. In the interactive simulation below, move the exponent and observe how the graph changes continuously from one shape into another.

## Drugače: Iz vsakdanjega življenja

**Music.** On a piano, an octave is divided into $12$ semitones. A note that is an octave higher has twice the frequency. Since all semitones are equal steps, the frequency is multiplied at each semitone by the same factor $q$, for which $q^{12} = 2$. So $q = 2^{\frac{1}{12}} = \sqrt[12]{2} \approx 1.0595$. If the note A has a frequency of $440\,\text{Hz}$, the note a semitone higher has a frequency of about $440\,\text{Hz} \cdot 1.0595 \approx 466.2\,\text{Hz}$. A fifth is $7$ semitones, so the ratio of the frequencies is $2^{\frac{7}{12}} \approx 1.498$, which is very close to the ratio $\dfrac{3}{2}$ that the ear perceives as harmonious.

**Planets.** By Kepler's third law, the square of a planet's orbital period (in years) equals the cube of its average distance from the Sun (in astronomical units): $T^2 = a^3$. From this, $a = T^{\frac{2}{3}}$. Mars orbits the Sun in $1.88$ years, so its distance from the Sun is about $1.88^{\frac{2}{3}} \approx 1.52$ astronomical units.

## Drugače: Korak za korakom s številkami

**Calculate $32^{-\frac{3}{5}}$.**

1. The minus in the exponent means the reciprocal: $32^{-\frac{3}{5}} = \dfrac{1}{32^{\frac{3}{5}}}$.
2. The denominator of the fraction in the exponent is $5$, so we need the fifth root: $\sqrt[5]{32} = 2$, because $2^5 = 32$.
3. The numerator is $3$, so we cube the result of the root: $2^3 = 8$.
4. So $32^{\frac{3}{5}} = 8$ and $32^{-\frac{3}{5}} = \dfrac{1}{8} = 0.125$.

**Write $\sqrt[3]{x} \cdot \sqrt[6]{x}$ with a single root ($x > 0$).**

1. We convert to powers: $x^{\frac{1}{3}} \cdot x^{\frac{1}{6}}$.
2. When multiplying, we add the exponents: $\dfrac{1}{3} + \dfrac{1}{6} = \dfrac{2}{6} + \dfrac{1}{6} = \dfrac{3}{6} = \dfrac{1}{2}$.
3. The result is $x^{\frac{1}{2}} = \sqrt{x}$.
4. Check for $x = 64$: $\sqrt[3]{64} \cdot \sqrt[6]{64} = 4 \cdot 2 = 8$ and $\sqrt{64} = 8$.

## Drugače: Bolj natančno

**The definition is sound.** Since the same fraction can be written as $\dfrac{m}{n}$ or $\dfrac{mk}{nk}$, we must check that both forms give the same number. For $a > 0$ let $b = \sqrt[n]{a^m}$, so $b > 0$ and $b^n = a^m$. Then $b^{nk} = \left(b^n\right)^k = a^{mk}$, so $b$ is also the positive $nk$-th root of the number $a^{mk}$, that is, $\sqrt[nk]{a^{mk}} = b$. For a negative base this reasoning fails, because an even root cannot be negative, as we saw with $(-8)^{\frac{2}{6}}$.

**The rule for the product of powers.** Let $r = \dfrac{p}{n}$ and $s = \dfrac{q}{n}$ (fractions can always be written with a common denominator). The number $c = a^r \cdot a^s$ is positive and we have $c^n = \left(a^{\frac{p}{n}}\right)^n \cdot \left(a^{\frac{q}{n}}\right)^n = a^p \cdot a^q = a^{p+q}$. So $c = \sqrt[n]{a^{p+q}} = a^{\frac{p+q}{n}} = a^{r+s}$. We prove the other rules in a similar way.

**What about irrational exponents?** We can understand the power $2^{\sqrt{2}}$ as the number that is approximated more and more closely by the powers $2^{1.4}$, $2^{1.41}$, $2^{1.414}$, … with rational exponents. We deal with this in detail when we study the exponential function.

## Preveri se

? Which expression is **not** equal to $\sqrt[4]{a^3}$ for $a > 0$?
- $a^{\frac{3}{4}}$
~ This is equal: the degree of the root $4$ goes into the denominator, the exponent $3$ into the numerator.
- $\left(\sqrt[4]{a}\right)^3$
~ This is equal: we can take the root and raise to the power in any order.
- $a^{\frac{6}{8}}$
~ This is equal, because $\frac{6}{8} = \frac{3}{4}$; an equivalent fraction in the exponent gives the same power.
+ $a^{\frac{4}{3}}$
> In $a^{\frac{4}{3}}$ the numerator and denominator are swapped: this is $\sqrt[3]{a^4}$. The denominator of the exponent is the degree of the root.

? (no calculator) What is $64^{\frac{2}{3}}$?
= 16 | 0
~ 42.7 | This is $64 \cdot \frac{2}{3}$. The exponent $\frac{2}{3}$ is not multiplication by $\frac{2}{3}$; it means the cube root and the square.
~ 8 | $8 = \sqrt{64}$: you took the square root and forgot the numerator $2$ and the degree $3$.
~ 512 | $512 = 64^{\frac{3}{2}}$: the numerator and denominator are swapped.
> $64^{\frac{2}{3}} = \left(\sqrt[3]{64}\right)^2 = 4^2 = 16$. The denominator $3$ is the degree of the root, the numerator $2$ is the exponent.

? In the power $a^{r}$ ($a > 0$) we replace the exponent $r$ with $-r$. What happens to the value?
- The value becomes negative, $-a^r$.
~ The minus in the exponent does not make the number negative; a power with a positive base is always positive.
+ The value becomes the reciprocal, $\dfrac{1}{a^r}$.
- The value does not change.
~ It does change, except when $a = 1$ or $r = 0$: for example $4^{\frac{1}{2}} = 2$, $4^{-\frac{1}{2}} = \frac{1}{2}$.
> We have $a^{-r} = \dfrac{1}{a^r}$, so for example $49^{-\frac{1}{2}} = \dfrac{1}{\sqrt{49}} = \dfrac{1}{7}$.

? Nejc simplified $\sqrt{a} \cdot \sqrt[4]{a}$ for $a > 0$ in three steps. In which one did he make a mistake?
1) $a^{\frac{1}{2}} \cdot a^{\frac{1}{4}}$; 2) we multiply the exponents: $a^{\frac{1}{8}}$; 3) $a^{\frac{1}{8}} = \sqrt[8]{a}$.
- step 1
~ Step 1 is correct: $\sqrt{a} = a^{\frac{1}{2}}$ and $\sqrt[4]{a} = a^{\frac{1}{4}}$.
+ step 2
- step 3
~ Step 3 correctly rewrites $a^{\frac{1}{8}}$ as a root; it is the result of step 2 that is already wrong.
- all the steps are correct
~ Test with $a = 16$: $\sqrt{16} \cdot \sqrt[4]{16} = 4 \cdot 2 = 8$, but $\sqrt[8]{16} = \sqrt{2}$ is not $8$.
> When multiplying powers with the same base, we **add** the exponents: $a^{\frac{1}{2} + \frac{1}{4}} = a^{\frac{3}{4}} = \sqrt[4]{a^3}$. We multiply them when raising a power to a power.

? A patient's body surface area is estimated with the expression $S = \left(\dfrac{h \cdot M}{3600}\right)^{\frac{1}{2}}$, where $h$ is the height in centimetres, $M$ is the mass in kilograms, and $S$ is in $\mathrm{m^2}$. What is $S$ for $h = 162\,\mathrm{cm}$ and $M = 50\,\mathrm{kg}$?
= 1.5 $\mathrm{m^2}$ | 0.01
~ 1.1 | You took the exponent $\frac{1}{2}$ to mean division by $2$, but it means the square root.
~ 2.25 | This is the value in the brackets; you forgot the exponent $\frac{1}{2}$.
~ 5.1 | You squared the value in the brackets; the exponent $\frac{1}{2}$ means a root, not a square.
> $\dfrac{162 \cdot 50}{3600} = \dfrac{8100}{3600} = 2.25$ and $2.25^{\frac{1}{2}} = \sqrt{2.25} = 1.5$, so $S = 1.5\,\mathrm{m^2}$.

:::simboli
a | base of the power | | | $a > 0$ for rational exponents
b | base of the second power | | |
m | numerator of the exponent (the exponent of the power under the root) | | | an integer; in the rules from point 2, an integer exponent
n | denominator of the exponent (the degree of the root) | | | a natural number, $n \ge 2$; in the rules from point 2, an integer exponent
r, s | rational exponents | | |
P | daily energy requirement at rest | P = 70 \cdot M^{\frac{3}{4}} | kcal/day | an estimate for mammals
M | mass (of an animal or a patient) | | kg |
f | heart rate of a mammal at rest | f = 240 \cdot M^{-\frac{1}{4}} | 1/min | a model, beats per minute
:::

<<RACUN
enako: 2^(1/3)*8^(1/4) | 2^(13/12)
enako: 2^(13/12) | 2*2^(1/12)
vrednost: 240*4^(-1/4) | 169.706
vrednost: (240/50)^4 | 530.8416
vrednost: 10^(-1/4) | 0.56234
vrednost: 1-10^(-1/4) | 0.43766
>>
