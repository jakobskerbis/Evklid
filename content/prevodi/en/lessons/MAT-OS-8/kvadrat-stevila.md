---
izvirnik: 8573e5898f19
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Lana and Tim are baking. The recipe is written for a square baking tin with a side of $15\,\text{cm}$, but at home they have a tin with a side of $30\,\text{cm}$. Tim says: “The side is twice as long, so let's double the recipe.”

Is he right? The dough covers the bottom of the tin, so what counts is the area of the bottom, not the side. The small tin has a bottom of $15 \cdot 15$ square centimetres, the large one $30 \cdot 30$. The product of a number with itself is called the **square of the number**. Once you can calculate it and estimate it quickly, you can check Tim's claim in one line. You will also need squares for square roots, Pythagoras' theorem and all areas.

## Razlaga

We build up the topic in small steps. After each step there is a short check: solve it in your head, and only then look at the solution in brackets.

**Step 1: what a square is.** The square of the number $a$ is the product of the number with itself:

$$a^2 = a \cdot a$$

We read it as “$a$ squared”. This is a power with base $a$ and exponent $2$. The name comes from geometry: a square with side $a$ has area $a \cdot a$.

Now we can judge Tim's claim. $15^2 = 225$ and $30^2 = 900$, so the bottom of the large tin is $900 : 225 = 4$ times as large. The recipe must be multiplied by four, not doubled. When you double the side, both the length **and** the width double, so the area becomes $2 \cdot 2 = 4$ times as large.

*Preizkus:* What is $8^2$? (Rešitev: $8 \cdot 8 = 64$, not $16$.)

**Step 2: perfect squares.** The squares of natural numbers are called **perfect squares**. Know them by heart, because they support all your estimates:

| $n$ | $n^2$ | $n$ | $n^2$ |
|---|---|---|---|
| $1$ | $1$ | $9$ | $81$ |
| $2$ | $4$ | $10$ | $100$ |
| $3$ | $9$ | $11$ | $121$ |
| $4$ | $16$ | $12$ | $144$ |
| $5$ | $25$ | $13$ | $169$ |
| $6$ | $36$ | $14$ | $196$ |
| $7$ | $49$ | $15$ | $225$ |
| $8$ | $64$ | $20$ | $400$ |

*Preizkus:* Is $150$ a perfect square? (Rešitev: no, it lies between $12^2 = 144$ and $13^2 = 169$.)

**Step 3: a negative base.** The product of two negative numbers is positive, so $(-4)^2 = (-4) \cdot (-4) = 16$. The numbers $4$ and $-4$ have the same square. A square is never negative: $a^2 \ge 0$ for every number $a$.

*Preizkus:* What is $(-7)^2$? (Rešitev: $49$.)

**Step 4: the brackets decide.** Without brackets, only the number directly before the exponent is squared. So $-4^2 = -(4 \cdot 4) = -16$, while $(-4)^2$ is $16$.

:::premisli
A classmate claims that $-3^2$ and $(-3)^2$ have the same value, because “the minus is in front of the three either way”. Predict both values and explain why they differ.
---
$(-3)^2 = 9$, because we square the whole number $-3$. In $-3^2$ the exponent applies only to $3$: first $3^2 = 9$, then the minus, so $-9$. A power takes priority over the sign in front of it.
:::

**Step 5: fractions and decimals.** With a fraction we square the numerator and the denominator: $\left(\dfrac{2}{3}\right)^2 = \dfrac{2 \cdot 2}{3 \cdot 3} = \dfrac{4}{9}$. With a decimal number we first multiply without the decimal point, then count the decimal places. The square has twice as many as the base: $(0.3)^2 = 0.09$, because $3 \cdot 3 = 9$ and there are two decimal places.

*Preizkus:* What is $(0.5)^2$? (Rešitev: $0.25$.)

:::premisli
Is the square of a number always greater than the number? Before you answer, try $3$, $1$ and $0.5$.
---
No. $3^2 = 9$ is more than $3$; $1^2 = 1$ is equal to $1$; but $(0.5)^2 = 0.25$ is less than $0.5$. Multiplying by $0.5$ means taking a half, so the number gets smaller. The square is greater than the number only if the number is greater than $1$ or negative.
:::

**Step 6: estimating.** You catch a number that is not in the table between two known squares. For $27^2$: since $20 < 27 < 30$, we have $400 < 27^2 < 900$. Since $27$ is closer to $30$, the square will be closer to $900$; the exact value is $729$. Or you can round the base: $48^2 \approx 50^2 = 2500$. The true result, $2304$, is slightly smaller, because $48 < 50$. It works the same way with decimal numbers: $(6.8)^2$ is slightly less than $7^2 = 49$, exactly $46.24$.

In the simulation below (Square of a number with area) set the number to $23$. The square $23 \times 23$ is cut into a square $20 \times 20$, a square $3 \times 3$ and rectangles $20 \times 3$. Count the rectangles: there are two, so $23^2 = 400 + 60 + 60 + 9 = 529$.

*Preizkus:* Estimate $31^2$. (Rešitev: slightly more than $30^2 = 900$; exactly $961$.)

**Step 7: the last digit.** The last digit of a square depends only on the last digit of the base:

| base ends in | square ends in | base ends in | square ends in |
|---|---|---|---|
| $0$ | $0$ | $5$ | $5$ |
| $1$ | $1$ | $6$ | $6$ |
| $2$ | $4$ | $7$ | $9$ |
| $3$ | $9$ | $8$ | $4$ |
| $4$ | $6$ | $9$ | $1$ |

The square of a natural number never ends in $2$, $3$, $7$ or $8$. So the number $1237$ cannot be a perfect square.

*Preizkus:* Which digit does $38^2$ end in? (Rešitev: in $4$, because $8 \cdot 8 = 64$.)

## Rešeni primeri

### Example 1 (easier): three squares with a minus

Calculate $9^2$, $(-6)^2$ and $-6^2$.

**Podatki:** the expressions $9^2$, $(-6)^2$ and $-6^2$
**Iščemo:** the value of each expression

:::formula
$a^2 = a \cdot a$; the exponent applies only to what stands directly before it.
:::

**Rešitev:**

1. $9^2 = 9 \cdot 9 = 81$.
2. $(-6)^2 = (-6) \cdot (-6) = 36$, because the product of two negative numbers is positive.
3. $-6^2 = -(6 \cdot 6) = -36$, because the exponent applies only to $6$, and the minus stays in front of it.
4. Answer: the values are $81$, $36$ and $-36$.

### Example 2: a fraction and a decimal number

Calculate $\left(\dfrac{3}{5}\right)^2$ and $(1.2)^2$.

**Podatki:** the expressions $\left(\dfrac{3}{5}\right)^2$ and $(1.2)^2$
**Iščemo:** the values of both squares

:::formula
$\left(\dfrac{a}{b}\right)^2 = \dfrac{a^2}{b^2}$; the square of a decimal number has twice as many decimal places as the base.
:::

**Rešitev:**

1. The fraction: $\left(\dfrac{3}{5}\right)^2 = \dfrac{3^2}{5^2} = \dfrac{9}{25}$, because when multiplying fractions we multiply numerator by numerator and denominator by denominator.
2. The decimal number without the decimal point: $12 \cdot 12 = 144$.
3. The base $1.2$ has one decimal place, the square two: $(1.2)^2 = 1.44$.
4. An estimate as a check: $1.2$ is slightly more than $1$, so the square must be slightly more than $1$. It agrees.
5. Answer: $\left(\dfrac{3}{5}\right)^2 = \dfrac{9}{25}$ and $(1.2)^2 = 1.44$.

### Example 3 (harder): a larger tin for brownies

A brownie recipe is for a square tin with a side of $20\,\text{cm}$ and needs $200\,\text{g}$ of chocolate. You have a tin with a side of $23\,\text{cm}$. How many times as much batter do you need, and how much chocolate, if the brownies are to be equally thick?

**Podatki:** side of the small tin $a_1 = 20\,\text{cm}$, side of your tin $a_2 = 23\,\text{cm}$, chocolate in the recipe $200\,\text{g}$
**Iščemo:** the ratio of the areas of the bottoms $\dfrac{p_2}{p_1}$ and the mass of chocolate for the larger tin

:::formula
$p = a^2$

ratio of the areas $= \dfrac{p_2}{p_1}$
:::

**Rešitev:**

1. Estimate: $20 < 23 < 25$, so $23^2$ is between $400$ and $625$.
2. Calculating in parts: $23^2 = 23 \cdot 20 + 23 \cdot 3 = 460 + 69 = 529$, so $p_2 = 529\,\text{cm}^2$. The last digit agrees: $3 \cdot 3 = 9$.
3. The small tin: $p_1 = 20^2\,\text{cm}^2 = 400\,\text{cm}^2$.
4. The ratio: $\dfrac{529}{400} \approx 1.32$. You need approximately $1.3$ times as much batter.
5. Chocolate: $200\,\text{g} \cdot 1.3 = 260\,\text{g}$.
6. Answer: you need approximately $1.3$ times as much batter and about $260\,\text{g}$ of chocolate. The side is only $3\,\text{cm}$ longer, but the bottom is $129\,\text{cm}^2$ larger.

### Example 4: your turn – a chopping board

A square chopping board has a side of $2.9\,\text{dm}$. First estimate its area, then calculate it.

**Podatki:** $a = 2.9\,\text{dm}$
**Iščemo:** the area $p$, first an estimate, then the exact value

:::formula
$p = a^2$
:::

**Rešitev:**

1. Estimate: $2.9$ is slightly less than $3$, so $p$ will be slightly less than $3^2 = 9\,\text{dm}^2$.
2. Multiplying without the decimal point: $29 \cdot 29 = 841$.
3. Your turn: put in the decimal point and compare the result with the estimate.

:::premisli
What is $(2.9)^2$?
---
$2.9$ has one decimal place, the square two: $(2.9)^2 = 8.41$, so $p = 8.41\,\text{dm}^2$. This is slightly less than $9$, as the estimate predicted.
:::

## Pogoste napake

- **Squaring as multiplying by $2$.** A pupil calculates $7^2 = 14$, thinking that “$2$ means times two”. The exponent tells us how many times the base is a factor in the product: $7^2 = 7 \cdot 7 = 49$.
- **A minus without brackets.** A pupil writes $(-5)^2 = -25$ or $-5^2 = 25$. In $(-5)^2$ we square the whole negative number and get $25$; in $-5^2$ only $5$ is squared, and the result is $-25$.
- **The decimal point.** A pupil writes $(0.4)^2 = 1.6$ or $0.016$, because they do not count the decimal places. The square has twice as many decimal places as the base: $0.16$. An estimate helps: the square of a number between $0$ and $1$ is less than that number.
- **“Twice the side, twice the area.”** This is what Tim thought. Both the length and the width double, so the area is four times as large: $30^2 = 900 = 4 \cdot 225$.
- **Squaring a sum in parts.** $(3 + 4)^2 = 3^2 + 4^2 = 25$ is wrong. First work out the brackets: $7^2 = 49$. To make the square $7 \times 7$, two rectangles $3 \times 4$ are missing, and indeed $25 + 24 = 49$.

## Povzetek

- The square of a number: $a^2 = a \cdot a$; a square with side $a$ has area $a^2$.
- A square is never negative; $(-a)^2 = a^2$, but $-a^2$ is negative for $a \ne 0$: $(-4)^2 = 16$, $-4^2 = -16$.
- The square of a fraction: $\left(\dfrac{a}{b}\right)^2 = \dfrac{a^2}{b^2}$; the square of a decimal number has twice as many decimal places.
- The square of a number between $0$ and $1$ is less than the number.
- Twice the side gives four times the area.
- We estimate a square by catching the base between two round numbers or by rounding it.
- A perfect square does not end in $2$, $3$, $7$ or $8$.

## Drugače: Na sliki

On squared paper draw a square with a side of $4$ little squares. It holds $4$ rows of $4$ little squares, $16$ altogether. So $4^2 = 16$; the name “square” for numbers comes from exactly this picture.

For $5^2$ you add one row and one column to the square $4 \times 4$. The added part is shaped like the letter L and contains $4 + 4 + 1 = 9$ little squares, so $5^2 = 16 + 9 = 25$. Each next L is larger by $2$ little squares, so squares are sums of consecutive odd numbers:

$$1,\quad 1+3,\quad 1+3+5,\quad 1+3+5+7,\ \dots$$

The picture also shows why a square grows quickly. If you double the side, four of the old squares fit into the new one, not two. So from $3^2 = 9$ you get $6^2 = 36 = 4 \cdot 9$.

## Drugače: Bolj natančno

**Why is a square always non-negative?** If $a > 0$, the product of two positive numbers is positive. If $a < 0$, the product of two negative numbers is positive. If $a = 0$, then $0^2 = 0$. In all cases $a^2 \ge 0$.

**Why is $(-a)^2 = a^2$?** Because $(-a) \cdot (-a) = a \cdot a$: minus times minus is plus.

**Why is a sum of odd numbers a square?** From the square $n \times n$ we get a square with side $n + 1$ by adding a row of $n$ little squares, a column of $n$ little squares and one corner square:

$$(n+1)^2 = n^2 + 2n + 1$$

For $n = 4$: $5^2 = 16 + 9 = 25$. Since $2n + 1$ is always an odd number, $n^2$ is the sum of the first $n$ odd numbers.

**Why does a square not end in $2$, $3$, $7$ or $8$?** The last digit of the product $a \cdot a$ depends only on the last digit of the number $a$, because the tens and the hundreds contribute nothing to the ones. You try all ten possibilities (the table in the explanation) and get only the last digits $0$, $1$, $4$, $5$, $6$ and $9$.

## Preveri se

? Which statement is correct?
- $(-6)^2 = -36$
~ The product of two negative numbers is positive: $(-6) \cdot (-6) = 36$.
- $(0.2)^2 = 0.4$
~ This is $0.2 \cdot 2$. The square is $0.2 \cdot 0.2 = 0.04$, with two decimal places.
- $-3^2 = 9$
~ Without brackets only $3$ is squared and the minus stays: $-3^2 = -9$.
+ $(-3)^2 = 3^2$
> $(-3)^2 = (-3) \cdot (-3) = 9$ and $3^2 = 9$. Opposite numbers have the same square.

? What is $\left(\dfrac{3}{4}\right)^2$?
+ $\dfrac{9}{16}$
- $\dfrac{6}{8}$
~ You multiplied the numerator and the denominator by $2$. Squaring means multiplying by itself: $3 \cdot 3$ and $4 \cdot 4$.
- $\dfrac{9}{4}$
~ You must square the denominator too, because we multiply the fraction by the fraction.
- $\dfrac{3}{16}$
~ You must square the numerator too, not only the denominator.
> $\left(\dfrac{3}{4}\right)^2 = \dfrac{3 \cdot 3}{4 \cdot 4} = \dfrac{9}{16}$.

? Ana calculated: $(0.7)^2 = 0.7 \cdot 0.7 = 4.9$. Where is the mistake?
- There is no mistake, the calculation is correct.
~ The square of a number between $0$ and $1$ is less than the number, but $4.9$ is greater than $0.7$. The result cannot be correct.
- In the first step: $0.7 \cdot 2 = 1.4$ is correct.
~ The first step is correct. $a^2$ means $a \cdot a$, not $a \cdot 2$.
+ In the last step: the square must have two decimal places, $0.49$.
- In the last step: $0.049$ is correct.
~ There are twice as many decimal places as in the base, so two, not three.
> $7 \cdot 7 = 49$; since $0.7$ has one decimal place, the square has two: $(0.7)^2 = 0.49$.

? Compare the numbers $0.9$ and $(0.9)^2$.
+ $(0.9)^2 < 0.9$
- $(0.9)^2 > 0.9$
~ Among positive numbers, squaring increases only those greater than $1$. Multiplying by $0.9$ takes less than the whole.
- $(0.9)^2 = 0.9$
~ They are equal only for the numbers $0$ and $1$. $(0.9)^2 = 0.81$.
> $(0.9)^2 = 0.81$, which is less than $0.90$. Taking $0.9$ of something means taking less than the whole.

? A square cake tin has a side of $19\,\text{cm}$. Which estimate of the area of the bottom is the best?
- approximately $40\,\text{cm}^2$
~ This is $2 \cdot 20$. Squaring is not multiplying by $2$ but by itself.
- approximately $80\,\text{cm}^2$
~ This is $4 \cdot 20$, an estimate of the perimeter in $\text{cm}$, not of the area.
+ slightly less than $400\,\text{cm}^2$
- approximately $4000\,\text{cm}^2$
~ $20 \cdot 20 = 400$, not $4000$: one zero too many.
> $19$ is slightly less than $20$, so $19^2$ is slightly less than $20^2 = 400$. Exactly: $19^2 = 361\,\text{cm}^2$.

:::simboli
a | the number we square | | | a² = a · a; in p = a², the side of the square
b | denominator of a fraction | | | b ≠ 0
n | natural number | | | (n + 1)² = n² + 2n + 1
p | area of a square | p = a^2 |
a_1 | side of the small tin | |
a_2 | side of the larger tin | |
p_1 | area of the bottom of the small tin | p_1 = a_1^2 |
p_2 | area of the bottom of the larger tin | p_2 = a_2^2 | | ratio of the areas p₂ : p₁
:::
