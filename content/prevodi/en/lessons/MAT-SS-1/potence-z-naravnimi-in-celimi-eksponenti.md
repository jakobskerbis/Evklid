---
izvirnik: 0d4b3dfa63f7
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A knockout tennis tournament starts with $128$ players. After each round half of them remain: $64$, $32$, … $2$ in the final, and one winner at the end. How many rounds do they play? Since $128 = 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2$, there are seven rounds, one for each two.

Another game: you throw a die three times in a row. Each throw has $6$ outcomes, so altogether there are $6 \cdot 6 \cdot 6 = 216$ possible sequences.

The situations look different, since in the first the number of players decreases, while in the second the number of outcomes grows. But both hide the same thing: a product of equal factors. We write such a product more briefly as a **power**. With powers we also write very large and very small numbers, for example the distance to the Sun $1.5 \cdot 10^{11}\,\text{m}$ and the diameter of an atom, approximately $10^{-10}\,\text{m}$.

## Razlaga

We first try out each rule below on one concrete calculation, and only then write it down in general.

**1. A power with a natural exponent.** In the tournament we wrote seven equal factors $2$ more briefly as $2^7 = 128$, and with the die $6^3 = 216$. In the same way we write a product of any number of equal factors:

$$a^n = \underbrace{a \cdot a \cdot \ldots \cdot a}_{n\ \text{factors}}$$

The number $a$ is the **base**, the natural number $n$ is the **exponent**, and the result is the **value of the power**. We read “$a$ to the power of $n$”. In particular $a^1 = a$. Examples: $2^5 = 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 = 32$, $\left(\dfrac{2}{3}\right)^3 = \dfrac{2}{3} \cdot \dfrac{2}{3} \cdot \dfrac{2}{3} = \dfrac{8}{27}$ and $0.1^2 = 0.1 \cdot 0.1 = 0.01$.

**2. The sign of a power.** The sign of the value of a power is determined by the base and the exponent:

- positive base, any exponent: the power is positive, e.g. $2^3 = 8$;
- negative base, even exponent: the power is positive, e.g. $(-2)^4 = 16$;
- negative base, odd exponent: the power is negative, e.g. $(-2)^3 = -8$.

Watch out for brackets. In $(-2)^4$ the base is $-2$ and the result is $16$. In $-2^4$ we raise only the number $2$ to the power, and the minus is the sign of the result: $-2^4 = -(2^4) = -16$. The order of operations is: brackets, powers, multiplication and division, and finally addition and subtraction. For example $3 + 2 \cdot 4^2 = 3 + 2 \cdot 16 = 35$.

:::premisli
What are $(-1)^{2025}$ and $-1^{2026}$? Predict without calculating.
---
Both are $-1$. In $(-1)^{2025}$ the base is negative and the exponent odd. In $-1^{2026}$ there are no brackets: we raise only $1$ to the power and get $1$, while the minus stays in front of the result.
:::

**3. Rules for natural exponents.** Let us first calculate one example, $2^3 \cdot 2^2$. The first power has three factors, the second two, so together there are five: $(2 \cdot 2 \cdot 2) \cdot (2 \cdot 2) = 2^5$. The exponents were added. We derive the other rules in a similar way. For $a \neq 0$, $b \neq 0$ and natural numbers $m$ and $n$ we have:

- **multiplying powers with the same base**: $a^m \cdot a^n = a^{m+n}$, e.g. $3^4 \cdot 3^2 = 3^6$;
- **dividing powers with the same base** ($m > n$): $a^m : a^n = a^{m-n}$, e.g. $5^7 : 5^4 = 5^3$;
- **power of a power**: $(a^m)^n = a^{m \cdot n}$, e.g. $(2^3)^2 = 2^6$;
- **power of a product**: $(a \cdot b)^n = a^n \cdot b^n$, e.g. $(2 \cdot 5)^3 = 2^3 \cdot 5^3$;
- **power of a quotient**: $\left(\dfrac{a}{b}\right)^n = \dfrac{a^n}{b^n}$, e.g. $\left(\dfrac{3}{2}\right)^2 = \dfrac{9}{4}$.

The rules for multiplication and division hold only when the powers have the **same base**. If the bases are not equal, we first write them as powers of the same base, for example $4 = 2^2$, $8 = 2^3$, $9 = 3^2$, $27 = 3^3$. There is no such rule for the sum and difference of powers: in general we cannot write $a^m + a^n$ as a single power, and $(a + b)^n$ is in general not equal to $a^n + b^n$.

**4. The zero power.** For $a \neq 0$ we define $a^0 = 1$. Why exactly this? We want to keep the rule for division for equal exponents too: $a^3 : a^3 = a^{3-3} = a^0$. But the quotient of two equal numbers is $1$, so $a^0 = 1$ must hold. In the tournament this means: after seven rounds $2^7 : 2^7 = 2^0 = 1$ player remains, the winner. So $7^0 = 1$, $(-4)^0 = 1$ and $\left(\dfrac{2}{3}\right)^0 = 1$. The expression $0^0$ is not defined.

**5. Negative exponent.** For $a \neq 0$ and a natural number $n$ we define

$$a^{-n} = \frac{1}{a^n}.$$

The reason: let us calculate $a^2 : a^5$. By the rule for division the result is $a^{2-5} = a^{-3}$. But if we cancel the fraction $\dfrac{a \cdot a}{a \cdot a \cdot a \cdot a \cdot a}$, we get $\dfrac{1}{a^3}$. The two ways agree if $a^{-3} = \dfrac{1}{a^3}$. So a negative exponent **does not make the number negative**, but takes the reciprocal. In particular $a^{-1} = \dfrac{1}{a}$ is the reciprocal of the number $a$. Examples: $2^{-3} = \dfrac{1}{8}$, $10^{-2} = \dfrac{1}{100} = 0.01$ and $(-2)^{-3} = \dfrac{1}{(-2)^3} = -\dfrac{1}{8}$.

The table continues the pattern from the tournament: each step down in the exponent halves the value.

| $n$ | $2^n$ |
|---|---|
| $3$ | $8$ |
| $2$ | $4$ |
| $1$ | $2$ |
| $0$ | $1$ |
| $-1$ | $\dfrac{1}{2}$ |
| $-2$ | $\dfrac{1}{4}$ |
| $-3$ | $\dfrac{1}{8}$ |

In the simulation below (“Powers with integer exponents”) set the base to $2$ and move the exponent from $4$ to $-3$. Notice that the value is halved at each step, but never becomes $0$ or negative.

:::premisli
Which is greater, $10^{-3}$ or $10^{-6}$? Predict, then justify.
---
$10^{-3} = \dfrac{1}{1000} = 0.001$ is greater than $10^{-6} = \dfrac{1}{1\,000\,000}$. A larger denominator gives a smaller fraction, so with base $10$ a more negative exponent means a smaller number.
:::

With a fraction we turn the base upside down, because the reciprocal of the fraction $\dfrac{a}{b}$ is precisely the fraction $\dfrac{b}{a}$: $\left(\dfrac{a}{b}\right)^{-n} = \left(\dfrac{b}{a}\right)^n$, for example $\left(\dfrac{2}{3}\right)^{-2} = \left(\dfrac{3}{2}\right)^2 = \dfrac{9}{4}$. You can move a factor with a negative exponent from the numerator to the denominator (or the other way round) if you change the sign of the exponent: $\dfrac{1}{a^{-n}} = a^n$ and $\dfrac{a^{-n}}{b^{-m}} = \dfrac{b^m}{a^n}$.

**6. All the rules for integer exponents.** With the zero power and negative exponents, the power $a^n$ is defined for every integer $n$ (for $a \neq 0$). All the rules from point three now hold for any integer exponents $m$ and $n$. So we can write the result of a division also when $m < n$: $5^4 : 5^7 = 5^{-3} = \dfrac{1}{125}$. One more example: $3^5 \cdot 3^{-7} = 3^{5-7} = 3^{-2} = \dfrac{1}{9}$.

**7. Powers of 10 and standard form.** Powers of the number $10$ are very simple: $10^3 = 1000$ (three zeros), $10^{-3} = \dfrac{1}{1000} = 0.001$ (three decimal places). **Standard form** (scientific notation) of a number is the form

$$a \cdot 10^n, \qquad 1 \le a < 10, \quad n \in \mathbb{Z}.$$

For example $3\,500\,000 = 3.5 \cdot 10^6$ and $0.00042 = 4.2 \cdot 10^{-4}$. When multiplying, we multiply the numbers separately and the powers of $10$ separately: $(3 \cdot 10^5) \cdot (2 \cdot 10^{-2}) = 6 \cdot 10^3$. If we get $a \ge 10$, we correct the form: $12 \cdot 10^3 = 1.2 \cdot 10^4$.

**8. Procedure for simplifying.** Remember the sequence of steps: (1) write all the bases as powers of the same base, (2) use the rules for a power of a power and a power of a product, (3) add the exponents when multiplying, subtract them when dividing, (4) if necessary, write the result without negative exponents, (5) check with a small number.

## Rešeni primeri

### Example 1 (easier)

Calculate the values of the powers $(-2)^3$, $-2^4$, $4^{-2}$ and $\left(\dfrac{2}{3}\right)^{-2}$.

**Podatki:** the bases and exponents: $(-2)^3$, $-2^4$, $4^{-2}$, $\left(\dfrac{2}{3}\right)^{-2}$
**Iščemo:** the values of all four powers

:::formula
$a^n = a \cdot a \cdot \ldots \cdot a$ ($n$ factors), $a^{-n} = \dfrac{1}{a^n}$, $\left(\dfrac{a}{b}\right)^{-n} = \left(\dfrac{b}{a}\right)^n$
:::

**Rešitev:**

1. $(-2)^3 = (-2) \cdot (-2) \cdot (-2) = 4 \cdot (-2) = -8$. The base is negative and the exponent odd, so the result is negative.
2. In $-2^4$ we raise only the number $2$ to the power: $-2^4 = -(2 \cdot 2 \cdot 2 \cdot 2) = -16$.
3. $4^{-2} = \dfrac{1}{4^2} = \dfrac{1}{16}$.
4. $\left(\dfrac{2}{3}\right)^{-2} = \left(\dfrac{3}{2}\right)^2 = \dfrac{3^2}{2^2} = \dfrac{9}{4}$.
5. Answer: $(-2)^3 = -8$, $-2^4 = -16$, $4^{-2} = \dfrac{1}{16}$ and $\left(\dfrac{2}{3}\right)^{-2} = \dfrac{9}{4}$.

### Example 2 (medium)

Simplify and calculate the value of the expression $\dfrac{9^2 \cdot 3^{-3}}{27^{-1}}$.

**Podatki:** numerator $9^2 \cdot 3^{-3}$, denominator $27^{-1}$; bases $9$, $3$ and $27$, exponents $2$, $-3$ and $-1$
**Iščemo:** the value of the expression

:::formula
$(a^m)^n = a^{m \cdot n}$, $a^m \cdot a^n = a^{m+n}$, $a^m : a^n = a^{m-n}$
:::

**Rešitev:**

1. We write all the bases as powers of the number $3$: $9 = 3^2$ and $27 = 3^3$.
2. Power of a power: $9^2 = (3^2)^2 = 3^4$ and $27^{-1} = (3^3)^{-1} = 3^{-3}$.
3. Numerator: $3^4 \cdot 3^{-3} = 3^{4 + (-3)} = 3^1$.
4. The expression is now $3^1 : 3^{-3} = 3^{1 - (-3)} = 3^4 = 81$.
5. Check without the rules: $9^2 = 81$ and $3^{-3} = \dfrac{1}{27}$, so the numerator is $81 \cdot \dfrac{1}{27} = 3$. The denominator is $27^{-1} = \dfrac{1}{27}$ and $3 : \dfrac{1}{27} = 3 \cdot 27 = 81$.
6. Answer: the value of the expression is $81$.

### Example 3 (tennis balls)

At a big tennis tournament approximately $5.5 \cdot 10^4$ balls are used. One ball has a mass of approximately $5.8 \cdot 10^{-2}\,\text{kg}$. What is the total mass of all the balls? Write the result in standard form and in tonnes.

**Podatki:** number of balls $N = 5.5 \cdot 10^4$, mass of one ball $m_0 = 5.8 \cdot 10^{-2}\,\text{kg}$
**Iščemo:** the total mass $M$

:::formula
$M = N \cdot m_0$ and $10^m \cdot 10^n = 10^{m+n}$
:::

**Rešitev:**

1. The total mass is the number of balls multiplied by the mass of one ball: $M = 5.5 \cdot 10^4 \cdot 5.8 \cdot 10^{-2}\,\text{kg}$.
2. Since we may rearrange the factors, we first multiply the numbers: $5.5 \cdot 5.8 = 31.9$.
3. The powers have the same base, so we add the exponents: $10^{4} \cdot 10^{-2} = 10^{4 + (-2)} = 10^{2}$. We get $M = 31.9 \cdot 10^2\,\text{kg}$.
4. Since $31.9 \ge 10$, we correct the form: $31.9 = 3.19 \cdot 10^1$, so $M = 3.19 \cdot 10^3\,\text{kg}$.
5. Since $10^3\,\text{kg} = 1\,\text{t}$, we have $M = 3.19\,\text{t}$.
6. Answer: the data have two significant figures, so the balls together weigh approximately $3.2 \cdot 10^3\,\text{kg}$, which is about $3.2$ tonnes.

### Example 4: now it's your turn

Simplify the expression $\left(\dfrac{2a^3b^{-2}}{a^{-1}b}\right)^{-2}$ and write it without negative exponents. We have $a \neq 0$ and $b \neq 0$.

**Podatki:** the expression $\left(\dfrac{2a^3b^{-2}}{a^{-1}b}\right)^{-2}$, the conditions $a \neq 0$ and $b \neq 0$
**Iščemo:** a simpler expression without negative exponents

:::formula
$a^m : a^n = a^{m-n}$, $(a \cdot b)^n = a^n \cdot b^n$, $(a^m)^n = a^{m \cdot n}$, $a^{-n} = \dfrac{1}{a^n}$
:::

**Rešitev:**

1. First we simplify the fraction in the brackets, each base separately. The number $2$ stays. For $a$ we have $a^3 : a^{-1} = a^{3 - (-1)} = a^4$. For $b$ we have $b^{-2} : b^1 = b^{-2-1} = b^{-3}$. The bracket is equal to $2a^4b^{-3}$.
2. We apply the power $-2$ to each factor: $(2a^4b^{-3})^{-2} = 2^{-2} \cdot (a^4)^{-2} \cdot (b^{-3})^{-2}$.
3. Calculate all three powers, write the result without negative exponents and check it for $a = 1$, $b = 2$.

:::premisli
What do you get, and does the check agree?
---
$2^{-2} = \dfrac{1}{4}$, $(a^4)^{-2} = a^{-8}$ and $(b^{-3})^{-2} = b^6$, so $\dfrac{1}{4} \cdot a^{-8} \cdot b^6 = \dfrac{b^6}{4a^8}$. Check for $a = 1$, $b = 2$: the bracket is $\dfrac{2 \cdot 2^{-2}}{2} = \dfrac{1}{4}$ and $\left(\dfrac{1}{4}\right)^{-2} = 16$, while the result is $\dfrac{2^6}{4} = \dfrac{64}{4} = 16$.
:::

## Pogoste napake

- **The minus and the brackets: “$-3^2 = 9$”.** Reason: the minus in front of a power is not part of the base if there are no brackets, and raising to a power comes before the minus sign. Correct: $-3^2 = -(3 \cdot 3) = -9$, whereas $(-3)^2 = (-3) \cdot (-3) = 9$.
- **You mix up adding and multiplying exponents: “$2^3 \cdot 2^4 = 2^{12}$” or “$2^3 \cdot 2^4 = 4^7$”.** Reason: in $2^3 \cdot 2^4$ you have $3 + 4 = 7$ factors of two altogether, and the base stays $2$. Correct: $2^3 \cdot 2^4 = 2^7 = 128$. You multiply exponents only with a power of a power: $(2^3)^4 = 2^{12}$.
- **The power of a sum: “$(a + b)^n = a^n + b^n$”.** Reason: the rule holds for a product, not for a sum. Check with numbers: $(2 + 3)^2 = 25$, but $2^2 + 3^2 = 13$. Correct: first calculate the sum in the brackets and only then raise it to the power. You will learn how to expand a sum in brackets in the next topic.
- **A negative exponent gives a negative number: “$2^{-3} = -8$” or “$2^{-3} = -\dfrac{1}{8}$”.** Reason: a negative exponent means the reciprocal; it does not change the sign of the result. Correct: $2^{-3} = \dfrac{1}{2^3} = \dfrac{1}{8}$. The zero power is not $0$ either: $5^0 = 1$.
- **The exponent is applied to more than it should be: “$3 \cdot 2^2 = 6^2$” or “$2a^{-3} = \dfrac{1}{2a^3}$”.** Reason: an exponent refers only to the base directly in front of it. Correct: $3 \cdot 2^2 = 3 \cdot 4 = 12$, whereas $6^2 = 36$. And $2a^{-3} = 2 \cdot \dfrac{1}{a^3} = \dfrac{2}{a^3}$.

## Povzetek

A **power** $a^n$ is a product of $n$ factors $a$; $a$ is the **base**, $n$ the **exponent**.

- A negative base and an odd exponent give a negative result.
- $-2^4 \neq (-2)^4$.

**For $a, b \neq 0$:**

$$a^0 = 1 \qquad a^{-n} = \dfrac{1}{a^n}$$

$$\left(\dfrac{a}{b}\right)^{-n} = \left(\dfrac{b}{a}\right)^n$$

- A negative exponent means the reciprocal, not a negative number.

**Same base** (we add or subtract the exponents):

$$a^m \cdot a^n = a^{m+n}$$

$$a^m : a^n = a^{m-n}$$

**Power of a power** (we multiply the exponents):

$$(a^m)^n = a^{m \cdot n}$$

**Power of a product and of a quotient:**

$$(a \cdot b)^n = a^n \cdot b^n$$

$$\left(\dfrac{a}{b}\right)^n = \dfrac{a^n}{b^n}$$

- There is no such rule for a sum: in general $(a + b)^n \neq a^n + b^n$.
- The rules hold for all integers $m$ and $n$; the bases must be different from $0$.
- The expression $0^0$ is not defined.
- **Standard form**: $a \cdot 10^n$ with $1 \le a < 10$ and an integer $n$.

## Ponovitev

**Formule**
- $a^m \cdot a^n = a^{m+n}$, $a^m : a^n = a^{m-n}$ (learn by heart)
- $(a^m)^n = a^{m \cdot n}$ (learn by heart)
- $(a \cdot b)^n = a^n \cdot b^n$, $\left(\frac{a}{b}\right)^n = \frac{a^n}{b^n}$ (learn by heart)
- $a^0 = 1$ and $a^{-n} = \frac{1}{a^n}$ for $a \neq 0$ (learn by heart)
- $\left(\frac{a}{b}\right)^{-n} = \left(\frac{b}{a}\right)^n$ (learn by heart)
- standard form: $a \cdot 10^n$ with $1 \le a < 10$ (learn by heart)

**Postopek**
1. Write all the bases as powers of the same base.
2. Use the rules for a power of a power and a power of a product.
3. Add the exponents when multiplying, subtract them when dividing.
4. Write the result without negative exponents.
5. Check with a small number.

**Pazi na**
- A minus without brackets is not part of the base: $-3^2 = -9$, $(-3)^2 = 9$.
- When multiplying you add the exponents; you multiply them only with a power of a power: $2^3 \cdot 2^4 = 2^7$.
- A negative exponent gives the reciprocal, not a negative number: $2^{-3} = \frac{1}{8}$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Simplify the expression $\dfrac{(x^{-2}y^3)^2 \cdot x^5}{(xy^{-1})^3}$ and write the result without negative exponents. We have $x \neq 0$ and $y \neq 0$.

**Rešitev:**

1. Numerator: by the rules for a power of a product and a power of a power, $(x^{-2}y^3)^2 = x^{-4}y^6$, so the numerator is $x^{-4}y^6 \cdot x^5 = x^{-4+5}y^6 = xy^6$.
2. Denominator: $(xy^{-1})^3 = x^3y^{-3}$.
3. Dividing powers with the same base: $\dfrac{xy^6}{x^3y^{-3}} = x^{1-3}y^{6-(-3)} = x^{-2}y^9$.
4. Without negative exponents: $x^{-2}y^9 = \dfrac{y^9}{x^2}$.
5. Check for $x = 1$, $y = 2$: the original expression is $\dfrac{8^2 \cdot 1}{\left(\frac{1}{2}\right)^3} = 64 \cdot 8 = 512$, and the result $2^9 = 512$.
6. Answer: $\dfrac{(x^{-2}y^3)^2 \cdot x^5}{(xy^{-1})^3} = \dfrac{y^9}{x^2}$.

**Točkovanje:** 1 mark for correctly raising both brackets to their powers ($x^{-4}y^6$ and $x^3y^{-3}$), 1 mark for correctly adding and subtracting the exponents ($x^{-2}y^9$), 1 mark for the result $\dfrac{y^9}{x^2}$ without negative exponents.

### Question 2: shorter structured question, 6 marks, Paper 2 (with calculator)

An adult has approximately $5.2\,\text{L}$ of blood. In $1\,\text{mm}^3$ of blood there are on average $4.8 \cdot 10^6$ red blood cells, and the diameter of one cell is approximately $7.6 \cdot 10^{-6}\,\text{m}$. Use unrounded intermediate results in your calculations.

a) Express the volume of blood $V$ in cubic millimetres and write it in standard form. (2 marks)
b) Calculate the number of red blood cells $K$ in this person's blood. Write the result in standard form, rounding the number in front of the power to one decimal place. (2 marks)
c) We place the blood cells in a row, one next to another. Calculate the length of the row $s$ in kilometres (in standard form, to one decimal place) and find how many times longer the row is than the circumference of the Earth, which measures approximately $4.0 \cdot 10^4\,\text{km}$. Round the ratio to a whole number. (2 marks)

**Rešitev:**

1. a) $1\,\text{L} = 1\,\text{dm}^3$ and $1\,\text{dm} = 10^2\,\text{mm}$, so $1\,\text{dm}^3 = (10^2)^3\,\text{mm}^3 = 10^6\,\text{mm}^3$.
2. a) $V = 5.2\,\text{dm}^3 = 5.2 \cdot 10^6\,\text{mm}^3$.
3. b) $K = 5.2 \cdot 10^6 \cdot 4.8 \cdot 10^6 = (5.2 \cdot 4.8) \cdot 10^{6+6} = 24.96 \cdot 10^{12}$.
4. b) We correct the form: $24.96 \cdot 10^{12} = 2.496 \cdot 10^{13} \approx 2.5 \cdot 10^{13}$.
5. c) $s = K \cdot d = 2.496 \cdot 10^{13} \cdot 7.6 \cdot 10^{-6}\,\text{m} = 18.9696 \cdot 10^{7}\,\text{m} = 1.89696 \cdot 10^{8}\,\text{m}$, where $d$ is the diameter of a blood cell.
6. c) Since $1\,\text{km} = 10^3\,\text{m}$, we have $s = 1.89696 \cdot 10^{5}\,\text{km} \approx 1.9 \cdot 10^5\,\text{km}$.
7. c) The ratio: $\dfrac{1.89696 \cdot 10^5}{4.0 \cdot 10^4} = 4.7424 \approx 5$.
8. Answer: $V = 5.2 \cdot 10^6\,\text{mm}^3$, $K \approx 2.5 \cdot 10^{13}$, $s \approx 1.9 \cdot 10^5\,\text{km}$; the row is approximately five times as long as the circumference of the Earth.

**Točkovanje:** a) 1 mark for the conversion $1\,\text{dm}^3 = 10^6\,\text{mm}^3$, 1 mark for $V = 5.2 \cdot 10^6\,\text{mm}^3$; b) 1 mark for the product with the exponents added ($24.96 \cdot 10^{12}$), 1 mark for the correct standard form $2.5 \cdot 10^{13}$; c) 1 mark for $s \approx 1.9 \cdot 10^5\,\text{km}$, 1 mark for the ratio $5$.

### Oral question 1

:::premisli
Why do we define $a^0 = 1$ and $a^{-n} = \dfrac{1}{a^n}$ for $a \neq 0$, and why can we not do this for $a = 0$?
---
We define the zero power and the negative exponent so that the rules for calculating with powers also hold for integer exponents. From $a^n : a^n = a^{n-n} = a^0$ and from the fact that the quotient of two equal numbers is equal to $1$, it follows that $a^0 = 1$. From $a^n \cdot a^{-n} = a^0 = 1$ it follows that $a^{-n}$ is the reciprocal of the power $a^n$, so $a^{-n} = \dfrac{1}{a^n}$. For $a = 0$ both arguments would require division by $0$, so the expressions $0^0$ and $0^{-n}$ are not defined.
:::

### Oral question 2

:::premisli
Justify the rule for multiplying powers with the same base and natural exponents, and explain why there is no similar rule for a sum of powers.
---
The power $a^m$ is a product of $m$ factors $a$, and the power $a^n$ a product of $n$ factors $a$. So in the product $a^m \cdot a^n$ there are altogether $m + n$ equal factors $a$, that is, $a^m \cdot a^n = a^{m+n}$. In the sum $a^m + a^n$ we do not combine factors but add two numbers, so in general we cannot write the sum as a single power. Likewise the power of a sum is in general not the sum of the powers, for example $(1 + 1)^2 = 4$, $1^2 + 1^2 = 2$.
:::

### Oral question 3

:::premisli
Give an example which shows that the expressions $(-a)^n$ and $-a^n$ are not always equal, and explain what the sign of a power with a negative base depends on.
---
In $(-2)^4$ the base is $-2$ and the value is $16$, while in $-2^4$ we raise only the number $2$ to the power and get $-16$. Raising to a power has priority over the minus sign, so without brackets the minus is not part of the base. A power of a negative base is positive if the exponent is even, and negative if the exponent is odd. For an odd exponent the expressions are equal, for example $(-2)^3 = -2^3 = -8$.
:::

## Drugače: Z analogijo

Imagine a tower block in which a power of the number $10$ is written on every floor. On the ground floor (floor $0$) it says $10^0 = 1$. Every floor up multiplies by $10$, so on the 3rd floor it says $10^3 = 1000$. Every floor down, into the basement, divides by $10$, so on the 2nd basement level (floor $-2$) it says $10^{-2} = 0.01$.

- **Multiplication is a ride up.** From the 3rd floor you go 2 floors up and reach the 5th: $10^{3} \cdot 10^{2} = 10^{5}$. The exponents are added because the distances are added.
- **Division is a ride down.** From the 5th floor you go 7 floors down and reach the 2nd basement level: $10^5 : 10^7 = 10^{-2}$.
- **A power of a power is a series of equal rides.** $(10^2)^3$ means three rides of 2 floors up, altogether $2 \cdot 3 = 6$ floors: $10^6$.
- **The basement is not a negative number.** In the basement too the numbers written are positive, only smaller than $1$.

The analogy has a limit: the sum $10^2 + 10^3 = 1100$ is not a ride at all, so it is not a single power of the number $10$ either.

## Drugače: Korak za korakom s številkami

Let us simplify the expression $\dfrac{(2^{-1})^3 \cdot 4^2}{2^{-5}}$ step by step and check each step.

| Step | What I do | Result |
|---|---|---|
| 1 | I choose the common base $2$ and write $4 = 2^2$ | $\dfrac{(2^{-1})^3 \cdot (2^2)^2}{2^{-5}}$ |
| 2 | Power of a power: I multiply the exponents | $\dfrac{2^{-3} \cdot 2^{4}}{2^{-5}}$ |
| 3 | Numerator: I add the exponents, $-3 + 4 = 1$ | $\dfrac{2^{1}}{2^{-5}}$ |
| 4 | Division: I subtract the exponents, $1 - (-5) = 6$ | $2^{6}$ |
| 5 | I calculate the power | $2^6 = 64$ |

Check without the rules: $(2^{-1})^3 = \left(\dfrac{1}{2}\right)^3 = \dfrac{1}{8}$ and $4^2 = 16$, so the numerator is $\dfrac{16}{8} = 2$. The denominator is $2^{-5} = \dfrac{1}{32}$. The quotient is $2 : \dfrac{1}{32} = 2 \cdot 32 = 64$. The results agree.

The most common trap is the fourth step: subtracting a negative exponent is adding. So $1 - (-5) = 6$ and not $-4$. When there is a letter in the expression, replace it with a small number for the check, for example $a = 2$, and compare the value of the expression before and after simplifying.

## Drugače: Bolj natančno

**A step-by-step definition.** We define a power with a natural exponent recursively: $a^1 = a$ and $a^{n+1} = a^n \cdot a$. The rule for multiplication follows from the definition: $a^m$ has $m$ factors, $a^n$ has $n$, and the product $m + n$. The rule $(a \cdot b)^n = a^n \cdot b^n$ follows from the fact that in multiplication we can rearrange and group factors as we like: in the product of $n$ pairs $a \cdot b$ we move all the $a$ to the front and all the $b$ to the back.

**The zero power and the negative exponent are not a theorem but a convention.** We agree on them in such a way that the rules remain valid. If $a^n \cdot a^0 = a^{n+0} = a^n$ is to hold, then $a^0 = 1$ must be true. If $a^n \cdot a^{-n} = a^0 = 1$ is to hold, then $a^{-n}$ is the reciprocal of the power $a^n$, that is, $\dfrac{1}{a^n}$. For $a = 0$ this convention fails: $0^{-1}$ would be $\dfrac{1}{0}$, but division by zero is not possible. The expression $0^0$ is even more complicated, since by the rule $a^0 = 1$ it would have to be $1$, but by the rule $0^n = 0$ it would have to be $0$, so in this topic we do not assign it a value.

**The sign.** In general $(-a)^n = (-1)^n \cdot a^n$, where $(-1)^n$ is equal to $1$ for even and $-1$ for odd $n$.

**Growth and decrease.** For a base $a > 1$ a larger exponent means a larger power: $2^{-3} < 2^2$, since $\dfrac{1}{8} < 4$. For a base $0 < a < 1$ it is exactly the opposite: $\left(\dfrac{1}{2}\right)^{-3} = 8$ is greater than $\left(\dfrac{1}{2}\right)^2 = \dfrac{1}{4}$. In this topic we have only integer exponents. Powers with fractions in the exponent are a separate, later topic.

## Preveri se

? The lock on a changing-room locker has $4$ dials, each with the digits from $0$ to $9$. There are $10^4$ combinations altogether. What does the exponent $4$ tell us here?
- How many digits there are on each dial.
~ This is given by the base $10$: each dial gives $10$ possibilities.
+ How many equal factors $10$ we multiply, that is, how many dials there are.
- How many combinations there are altogether.
~ The number of all combinations is the value of the power, $10^4 = 10\,000$, not the exponent.
- By which number we multiply $10$.
~ $10^4$ is not $10 \cdot 4 = 40$. The exponent tells us the number of equal factors.
> The exponent counts equal factors: $10^4 = 10 \cdot 10 \cdot 10 \cdot 10$, one factor for each dial.

? Put in order from smallest to largest: $2^{-3}$, $2^0$, $(-2)^3$, $-2^2$.
- $2^{-3} < (-2)^3 < -2^2 < 2^0$
~ A negative exponent does not give a negative number: $2^{-3} = \dfrac{1}{8} > 0$.
- $(-2)^3 < 2^{-3} < 2^0 < -2^2$
~ Without brackets we raise only $2$ to the power, so $-2^2 = -4$, not $4$.
- $(-2)^3 < -2^2 < 2^0 < 2^{-3}$
~ The zero power is not $0$: $2^0 = 1$, which is more than $\dfrac{1}{8}$.
+ $(-2)^3 < -2^2 < 2^{-3} < 2^0$
> $(-2)^3 = -8$, $-2^2 = -4$, $2^{-3} = \dfrac{1}{8}$ and $2^0 = 1$.

? A knockout tournament with $2^n$ players ($n \ge 2$) has $n$ rounds. What happens to the number of players if we extend the tournament by one round, so that there are $2^{n+1}$ players?
- It increases by $1$.
~ It is the exponent that increases by $1$, not the value: $2^{n+1}$ is not $2^n + 1$.
+ It doubles.
- It increases by $2$.
~ $2^{n+1} = 2^n \cdot 2$: the additional factor $2$ multiplies, it does not add.
- It is squared.
~ The square would be $(2^n)^2 = 2^{2n}$: the exponent would double, not increase by $1$.
> $2^{n+1} = 2^n \cdot 2$, so there are twice as many players, for example $128$ instead of $64$.

? (no calculator) What is $\left(\dfrac{2}{5}\right)^{-2}$? Enter it as a decimal number.
= 6.25 | 0.001
~ 0.16 | You forgot to turn the fraction upside down: $\dfrac{4}{25} = 0.16$. A negative exponent means the reciprocal.
~ -0.16 | A negative exponent does not make the result negative, and the fraction has to be turned upside down.
~ 2.5 | You turned the fraction upside down, $\dfrac{5}{2} = 2.5$, but forgot to square it.
> $\left(\dfrac{2}{5}\right)^{-2} = \left(\dfrac{5}{2}\right)^2 = \dfrac{25}{4} = 6.25$.

? (no calculator) What is $\dfrac{2^3 \cdot 2^{-5}}{2^{-4}}$?
= 4 | 0
~ 0.016 | This is $2^{-6} = \dfrac{1}{64} \approx 0.016$. When dividing you subtract $-4$, which is adding: $-2 - (-4) = 2$, not $-6$.
~ -4 | Negative exponents do not give a negative result: a power of a positive base is always positive.
> Numerator: $2^{3 + (-5)} = 2^{-2}$. Division: $2^{-2 - (-4)} = 2^2 = 4$.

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
a | base of the power | | | in standard form a number with $1 \le a < 10$
b | base of the second power | | |
n | exponent | | | natural number or integer
m | exponent of the second power | | |
N | number of balls | | – |
m_0 | mass of one ball | | kg |
M | total mass of the balls | M = N \cdot m_0 | kg |
V | volume of blood | | mm^3 |
K | number of red blood cells | | – |
d | diameter of a red blood cell | | m |
s | length of the row of blood cells | s = K \cdot d | m | converted to km in the answer
x, y | variables in the expression with powers | | | different from 0
:::
