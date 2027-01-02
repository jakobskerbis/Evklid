---
izvirnik: 43716f35659c
stanje: preverjeno
demo: urejanje
avtor: AI
---

## Zakaj se tega učimo

In the first half of the 19th century Augustin-Louis Cauchy was writing an analysis textbook for the students of the École Polytechnique in Paris. He wanted to prove everything rigorously, so he needed an estimate for the sum of products $a_1 b_1 + a_2 b_2 + \dots + a_n b_n$. He found one: it bounds the sum of products by the two sums of squares. Later Viktor Bunyakovsky and Hermann Amandus Schwarz developed the same idea for integrals, so today we speak of the Cauchy–Schwarz inequality. The Russian mathematician Pafnuty Chebyshev proved a related estimate for averages of products. In the 20th century G. H. Hardy, J. E. Littlewood and George Pólya collected estimates of this kind in the book *Inequalities*, where the rearrangement inequality also has its place.

All three inequalities grow out of a question that every board game player asks. You have tokens worth $2$, $5$ and $8$ points and three squares that multiply the points by $1$, $2$ and $3$. Which token do you put where? Your feeling says: the largest token on the largest multiplier. This feeling is correct, and its proof is the key to many competition problems about inequalities.

## Razlaga

**1. A product is a rectangle.** A token with the value $a$ on a square with the multiplier $b$ brings $a \cdot b$ points. This is the area of a rectangle with width $a$ and height $b$. The total number of points is the total area of three rectangles.

:::risba skica
opis: Two rows of three rectangles with widths 2, 5 and 8. In the top row the heights are 1, 2 and 3, and the total area is 36. In the bottom row the heights are 3, 2 and 1, and the total area is 24.
območje: 0; 0 .. 17; 10
enota: 18
pravokotnik: 0; 5,5 .. 2; 6,5 | modra
pravokotnik: 2,5; 5,5 .. 7,5; 7,5 | modra
pravokotnik: 8; 5,5 .. 16; 8,5 | modra
napis: 1; 6 | 2·1 | sredina
napis: 5; 6,5 | 5·2 | sredina
napis: 12; 7 | 8·3 | sredina
napis: 0; 9,5 | same order: 36 | desno
pravokotnik: 0; 0,5 .. 2; 3,5 | oranžna
pravokotnik: 2,5; 0,5 .. 7,5; 2,5 | oranžna
pravokotnik: 8; 0,5 .. 16; 1,5 | oranžna
napis: 1; 2 | 2·3 | sredina
napis: 5; 1,5 | 5·2 | sredina
napis: 12; 1 | 8·1 | sredina
napis: 8; 4 | opposite order: 24 | desno
podnapis: At the top the wide rectangle gets the greatest height, at the bottom the smallest.
:::

In the top row the widest rectangle gets the greatest height and the total area is the largest. In the bottom row it is exactly the other way round. The table shows all six arrangements:

| token $2$ | token $5$ | token $8$ | points |
|---|---|---|---|
| $\times 1$ | $\times 2$ | $\times 3$ | $36$ |
| $\times 1$ | $\times 3$ | $\times 2$ | $33$ |
| $\times 2$ | $\times 1$ | $\times 3$ | $33$ |
| $\times 2$ | $\times 3$ | $\times 1$ | $27$ |
| $\times 3$ | $\times 1$ | $\times 2$ | $27$ |
| $\times 3$ | $\times 2$ | $\times 1$ | $24$ |

**2. Swapping two heights.** Why is the top arrangement the best? Take two rectangles, with widths $a_i < a_j$, and two heights $b_i < b_j$. If the narrower one gets the lower height and the wider one the greater height, the area is larger than when they are crossed over. The difference is exactly the area of one small rectangle:

$$(a_j b_j + a_i b_i) - (a_i b_j + a_j b_i) = (a_j - a_i)(b_j - b_i)$$

Both brackets are positive, so the difference is positive. Every swap that corrects a “wrong” pair increases the sum.

:::premisli
In the arrangement with $36$ points you swap only the multipliers of the tokens $5$ and $8$. How many points do you lose? Predict with the difference rectangle, then check in the table.
---
You lose $(8 - 5)(3 - 2) = 3$ points, so $33$ remain. The table confirms this in the second row.
:::

**3. The rearrangement inequality.** Two sequences are **similarly ordered** if the larger term of the first is matched with the larger term of the second, and **oppositely ordered** if it is matched with the smaller one. Let $a_1 \le a_2 \le \dots \le a_n$ and $b_1 \le b_2 \le \dots \le b_n$, and let the numbers $c_1, \dots, c_n$ be the same numbers $b_i$ in any order. Since we can correct every wrong pair with a swap, we have:

$$a_1 c_1 + \dots + a_n c_n \le a_1 b_1 + \dots + a_n b_n$$

$$a_1 c_1 + \dots + a_n c_n \ge a_1 b_n + \dots + a_n b_1$$

Similarly ordered sequences give the largest sum, oppositely ordered ones the smallest. The numbers may also be negative; all that matters is that you first put both sequences in order.

A quick use: the sequence $(a, b, c)$ is always similarly ordered with itself, no matter which number is the largest. The triple $(b, c, a)$ is another arrangement of the same numbers. So $a \cdot a + b \cdot b + c \cdot c \ge a \cdot b + b \cdot c + c \cdot a$, that is, $a^2 + b^2 + c^2 \ge ab + bc + ca$ for all real numbers.

**4. Chebyshev: all the arrangements at once.** Take $a = (1, 2, 3)$ and $b = (4, 5, 6)$ and shift the terms of $b$ cyclically:

| arrangement of $b$ | sum of products |
|---|---|
| $4, 5, 6$ | $1 \cdot 4 + 2 \cdot 5 + 3 \cdot 6 = 32$ |
| $5, 6, 4$ | $1 \cdot 5 + 2 \cdot 6 + 3 \cdot 4 = 29$ |
| $6, 4, 5$ | $1 \cdot 6 + 2 \cdot 4 + 3 \cdot 5 = 29$ |

The sum of all three rows is $90 = (1 + 2 + 3)(4 + 5 + 6)$: over the three rows each $a_i$ is multiplied by each $b_j$ exactly once. Every row is at most $32$, so $90 \le 3 \cdot 32 = 96$. The same reasoning for $n$ similarly ordered terms gives **Chebyshev's inequality**:

$$(a_1 + \dots + a_n)(b_1 + \dots + b_n) \le n(a_1 b_1 + \dots + a_n b_n)$$

In words: the average of the products is at least the product of the averages.

:::premisli
What holds if the sequences are oppositely ordered? Why does the inequality then reverse?
---
Then the given arrangement is the smallest of all, so every row of the cyclic table is at least as large as it. We get $n(a_1 b_1 + \dots + a_n b_n) \le (a_1 + \dots + a_n)(b_1 + \dots + b_n)$.
:::

**5. Cauchy–Schwarz: lengths instead of order.** For $n = 2$ imagine $(a_1, a_2)$ and $(b_1, b_2)$ as arrows in the plane. The sum $a_1 b_1 + a_2 b_2$ is the dot product and never exceeds the product of the lengths. The length of the arrow $(a_1, a_2)$ is $\sqrt{a_1^2 + a_2^2}$, so after squaring our claim is $(a_1 b_1 + a_2 b_2)^2 \le (a_1^2 + a_2^2)(b_1^2 + b_2^2)$. Algebraically this is expressed by Lagrange's identity:

$$(a_1^2 + a_2^2)(b_1^2 + b_2^2) - (a_1 b_1 + a_2 b_2)^2 = (a_1 b_2 - a_2 b_1)^2$$

The right-hand side is a square, so it is not negative. For any $n$ we have the **Cauchy–Schwarz inequality**:

$$(a_1 b_1 + \dots + a_n b_n)^2 \le (a_1^2 + \dots + a_n^2)(b_1^2 + \dots + b_n^2)$$

Proof: if all the $a_i$ are equal to $0$, both sides are equal to $0$. Otherwise take the function $f(x) = (a_1 x - b_1)^2 + \dots + (a_n x - b_n)^2$, which is never negative. When you expand the squares, this is a quadratic function $Ax^2 + Bx + C$ with $A = a_1^2 + \dots + a_n^2 > 0$, $B = -2(a_1 b_1 + \dots + a_n b_n)$ and $C = b_1^2 + \dots + b_n^2$. A function without negative values does not have two different zeros, so $B^2 - 4AC \le 0$; after dividing by $4$ this is exactly the inequality above. Equality holds when the sequences are **proportional**: $b_i = t a_i$ for some number $t$.

**6. Engel's form.** If in Cauchy–Schwarz you take $a_i = \frac{x_i}{\sqrt{y_i}}$ and $b_i = \sqrt{y_i}$, with positive $y_i$, then $a_i b_i = x_i$, $a_i^2 = \frac{x_i^2}{y_i}$ and $b_i^2 = y_i$. You get the form that we use most often in competitions:

$$\frac{x_1^2}{y_1} + \dots + \frac{x_n^2}{y_n} \ge \frac{(x_1 + \dots + x_n)^2}{y_1 + \dots + y_n}$$

Equality holds when the quotients $\frac{x_i}{y_i}$ are all equal.

Try it yourself in the simulation below, “Rearrangement inequality and Cauchy–Schwarz”: the rectangles have widths $1$, $2$, $4$ and $7$, and you swap the heights by clicking two tiles. Order the heights so that the sum is the largest, and then the smallest. Notice: the largest sum is $70$, the smallest $42$, and the square of the sum of products never exceeds $5180$.

## Rešeni primeri

### Example 1 (easier): a token with a minus sign

A game board has four squares with the multipliers $1$, $2$, $3$ and $4$. A player has tokens worth $3$, $-2$, $5$ and $1$ points. She places one token on each square. What is the greatest and what is the smallest number of points she can get?

**Podatki:** multipliers $1, 2, 3, 4$; tokens $3, -2, 5, 1$
**Iščemo:** the largest and the smallest sum of products

:::formula
The rearrangement inequality: similarly ordered sequences give the largest sum, oppositely ordered ones the smallest.
:::

**Rešitev:**

1. We put the tokens in order: $-2 < 1 < 3 < 5$. Without ordering we do not know which pair is the “right” one.
2. Largest: similarly ordered, $-2 \cdot 1 + 1 \cdot 2 + 3 \cdot 3 + 5 \cdot 4 = 29$.
3. Smallest: oppositely ordered, $(-2) \cdot 4 + 1 \cdot 3 + 3 \cdot 2 + 5 \cdot 1 = 6$.
4. Answer: the player gets at most $29$ and at least $6$ points. For the largest sum the negative token goes on the smallest multiplier, because it does the least damage there.

### Example 2: the smallest sum of squares

The real numbers $x$, $y$, $z$ satisfy $x + 2y + 2z = 9$. What is the smallest possible value of $x^2 + y^2 + z^2$, and when do we reach it?

**Podatki:** $x + 2y + 2z = 9$; $x, y, z$ real
**Iščemo:** the smallest value of $x^2 + y^2 + z^2$ and the corresponding $x, y, z$

:::formula
$(a_1 b_1 + a_2 b_2 + a_3 b_3)^2 \le (a_1^2 + a_2^2 + a_3^2)(b_1^2 + b_2^2 + b_3^2)$, equality for $b_i = t a_i$
:::

**Rešitev:**

1. We choose $(a_1, a_2, a_3) = (1, 2, 2)$ and $(b_1, b_2, b_3) = (x, y, z)$, so that the sum on the left is exactly the given condition.
2. Cauchy–Schwarz: $9^2 \le (1 + 4 + 4)(x^2 + y^2 + z^2)$, so $81 \le 9(x^2 + y^2 + z^2)$.
3. We divide by $9$: $x^2 + y^2 + z^2 \ge 9$.
4. Equality: $(x, y, z) = t(1, 2, 2)$. We substitute into the condition: $t + 4t + 4t = 9$, so $t = 1$.
5. Check: the condition $1 + 2 \cdot 2 + 2 \cdot 2 = 9$ holds, and the sum of squares is $1^2 + 2^2 + 2^2 = 9$.
6. Answer: the smallest value is $9$, and we reach it for $x = 1$, $y = 2$, $z = 2$.

### Example 3 (harder): distributing training

A triathlete has $12$ hours of training a week. She divides them among running ($h_1$ hours), cycling ($h_2$ hours) and swimming ($h_3$ hours). Her coach uses a simple model of fatigue $U = h_1^2 + \frac{h_2^2}{2} + \frac{h_3^2}{3}$: each additional hour is more tiring than the one before, and swimming puts the least strain on the joints. How should she divide the hours so that her fatigue is the smallest, and how large is it then?

**Podatki:** $h_1 + h_2 + h_3 = 12\,\mathrm{h}$; $U = h_1^2 + \frac{h_2^2}{2} + \frac{h_3^2}{3}$; $h_1, h_2, h_3 > 0$
**Iščemo:** the smallest fatigue $U$ and the hours $h_1, h_2, h_3$

:::formula
Engel's form: $\dfrac{x_1^2}{y_1} + \dfrac{x_2^2}{y_2} + \dfrac{x_3^2}{y_3} \ge \dfrac{(x_1 + x_2 + x_3)^2}{y_1 + y_2 + y_3}$, equality when the $\dfrac{x_i}{y_i}$ are equal
:::

**Rešitev:**

1. We write the first term as a fraction: $h_1^2 = \frac{h_1^2}{1}$. Now $x_i = h_i$ and $y_i = 1, 2, 3$.
2. Engel: $U \ge \frac{(h_1 + h_2 + h_3)^2}{1 + 2 + 3} = \frac{144}{6} = 24$.
3. Equality: $\frac{h_1}{1} = \frac{h_2}{2} = \frac{h_3}{3} = k$, so $h_1 = k$, $h_2 = 2k$, $h_3 = 3k$.
4. From $k + 2k + 3k = 12$ it follows that $k = 2$, so $h_1 = 2$, $h_2 = 4$, $h_3 = 6$.
5. Check: $2^2 + \frac{4^2}{2} + \frac{6^2}{3} = 4 + 8 + 12 = 24$.
6. Answer: the smallest fatigue is $24$, with $2\,\mathrm{h}$ of running, $4\,\mathrm{h}$ of cycling and $6\,\mathrm{h}$ of swimming. The discipline that is less tiring gets more hours.

### Example 4: your turn

The positive numbers $a$, $b$, $c$ have the sum $3$. Prove that $a^3 + b^3 + c^3 \ge a^2 + b^2 + c^2$.

**Podatki:** $a, b, c > 0$; $a + b + c = 3$
**Iščemo:** a proof of the inequality $a^3 + b^3 + c^3 \ge a^2 + b^2 + c^2$

:::formula
Chebyshev for $n = 3$: $(a_1 + a_2 + a_3)(b_1 + b_2 + b_3) \le 3(a_1 b_1 + a_2 b_2 + a_3 b_3)$ for similarly ordered sequences
:::

**Rešitev:**

1. We write $a^3 = a \cdot a^2$. The sequences $(a, b, c)$ and $(a^2, b^2, c^2)$ are similarly ordered, because squaring is increasing for positive numbers.
2. Chebyshev: $(a + b + c)(a^2 + b^2 + c^2) \le 3(a^3 + b^3 + c^3)$.
3. Finish it yourself: use $a + b + c = 3$ and find out when equality holds.

:::premisli
How does the proof end?
---
The left-hand side is $3(a^2 + b^2 + c^2)$, so after dividing by $3$ we get $a^2 + b^2 + c^2 \le a^3 + b^3 + c^3$. Equality holds for $a = b = c = 1$, when all the terms are equal.
:::

## Pogoste napake

- **The sum in the given order is the largest.** Anyone who multiplies $a_1 b_1 + \dots$ simply in the order in which the numbers are given gets some sum, not the largest one. The rearrangement inequality is about *ordered* sequences: first put both in order, then pair them up.
- **The forgotten condition about ordering.** Chebyshev's inequality and the conclusion “$a$ and $a^2$ are similarly ordered” require the sequences really to be similarly ordered. For negative numbers this is not true: $a^3 + b^3 \ge a^2 b + a b^2$ does not hold for $a = -1$, $b = 0$. Check the signs.
- **The wrong condition for equality.** With Cauchy–Schwarz many people immediately take $x = y = z$. Equality holds for proportional sequences, $b_i = t a_i$; for $t \ne 0$ the equality $x = y$ is correct only if the corresponding $a_i$ are also equal. Without a check the bound may not be reached at all.
- **A missing square.** The inequality $a_1 b_1 + \dots + a_n b_n \le (a_1^2 + \dots)(b_1^2 + \dots)$ without a square on the left is not Cauchy–Schwarz, and it is false for small numbers. On the left is the square of the sum, on the right the product of the sums of squares.
- **Engel with a negative denominator.** Engel's form holds only for positive $y_i$. With a negative denominator the conclusion fails: for $x_1 = x_2 = 1$, $y_1 = 2$, $y_2 = -1$ the left-hand side is $-\frac{1}{2}$ and the right-hand side is $4$.

## Povzetek

- Rearrangement inequality: similarly ordered sequences give the largest sum of products, oppositely ordered ones the smallest. Proof: swapping a pair changes the sum by $(a_j - a_i)(b_j - b_i)$.
- Chebyshev: for similarly ordered sequences $(a_1 + \dots + a_n)(b_1 + \dots + b_n) \le n(a_1 b_1 + \dots + a_n b_n)$; for oppositely ordered ones it reverses.
- Cauchy–Schwarz: $(a_1 b_1 + \dots + a_n b_n)^2 \le (a_1^2 + \dots + a_n^2)(b_1^2 + \dots + b_n^2)$, equality for proportional sequences.
- Engel's form: $\sum \frac{x_i^2}{y_i} \ge \frac{(\sum x_i)^2}{\sum y_i}$ for positive $y_i$.
- When looking for the smallest or largest value, always find the case of equality as well and check it.

## Drugače: Z analogijo

Cauchy–Schwarz is like the shadow of a stick. You light a stick of length $|a| = \sqrt{a_1^2 + \dots + a_n^2}$ with the sun; its shadow on the ground in the direction $b$ is at most as long as the stick. The dot product $a_1 b_1 + \dots + a_n b_n$ is the length of the shadow multiplied by the length $|b|$, so it does not exceed $|a| \cdot |b|$. The shadow is as long as the stick only when the stick lies in the direction $b$; this is the condition of proportionality.

The rearrangement inequality is like pairing people up by height at a dance school. If you put the tallest man with the tallest woman and so on, the sum of the “matches” is the largest. You can swap any pair that is crossed over, and you only gain by it.

## Drugače: Iz vsakdanjega življenja

In a shop you have three coupons for $10\,\%$, $20\,\%$ and $30\,\%$ off, and in your basket there are items costing €$15$, €$40$ and €$80$. One coupon goes on each item. You give the biggest coupon to the most expensive item: you save $0.3 \cdot 80 + 0.2 \cdot 40 + 0.1 \cdot 15 = 33.5$ euros. If you handed out the coupons the other way round, you would save only $0.1 \cdot 80 + 0.2 \cdot 40 + 0.3 \cdot 15 = 20.5$ euros. This is the rearrangement inequality at the checkout.

Chebyshev hides in training: if you train for more hours on the days when you are better rested, the average effect is better than if you spread the hours evenly or put them on bad days.

## Preveri se

? Three of these inequalities hold for **all** real numbers, one does not. Which is the odd one out?
- $(ac + bd)^2 \le (a^2 + b^2)(c^2 + d^2)$
~ This is Cauchy–Schwarz for $n = 2$ and holds for all real numbers, including negative ones.
- $a^2 + b^2 + c^2 \ge ab + bc + ca$
~ This follows from the rearrangement inequality, which holds for any real numbers; the sequence $(a, b, c)$ is always similarly ordered with itself.
+ $a^3 + b^3 \ge a^2 b + a b^2$
- $(a + b + c)^2 \le 3(a^2 + b^2 + c^2)$
~ This is Cauchy–Schwarz with $(1, 1, 1)$ and $(a, b, c)$; it holds for all real numbers.
> For $a = -1$, $b = 0$ the left-hand side is $-1$ and the right-hand side $0$. The difference of the two sides is $(a + b)(a - b)^2$, so the inequality holds exactly when $a + b \ge 0$ or $a = b$. For non-negative numbers the rearrangement inequality already gives it, because then $(a, b)$ and $(a^2, b^2)$ are similarly ordered.

? The real numbers satisfy $2x + 3y + 6z = 14$. What is the smallest possible value of $x^2 + y^2 + z^2$?
= 4 | 0.01
~ 196 | This is $14^2$. You still have to divide by $2^2 + 3^2 + 6^2 = 49$.
~ 2 | This is the smallest distance $\sqrt{x^2 + y^2 + z^2}$, not the sum of squares.
~ 0.29 | You forgot to square $14$: the left-hand side of Cauchy–Schwarz is the square of the sum.
> $14^2 \le 49(x^2 + y^2 + z^2)$, so $x^2 + y^2 + z^2 \ge 4$. Equality for $(x, y, z) = t(2, 3, 6)$ with $t = \frac{2}{7}$.

? The picture shows rectangles with widths $1$, $3$ and $5$ and heights $2$, $6$ and $4$. What happens to the total area if you swap the heights of the second and third rectangles, and why?
:::risba skica
opis: Three rectangles on a common base line. The first is 1 wide and 2 high, the second 3 wide and 6 high, the third 5 wide and 4 high.
območje: 0; 0 .. 11; 7
enota: 25
pravokotnik: 0,5; 0,5 .. 1,5; 2,5 | modra
pravokotnik: 2; 0,5 .. 5; 6,5 | modra
pravokotnik: 5,5; 0,5 .. 10,5; 4,5 | modra
napis: 1; 1,5 | 1·2 | sredina
napis: 3,5; 3,5 | 3·6 | sredina
napis: 8; 2,5 | 5·4 | sredina
:::
- It stays the same, because in a swap the area is only redistributed.
~ The area is not constant: it depends on which width gets which height. Check: $40$ before the swap, $44$ after it.
+ It increases by $4$, because now the wider rectangle gets the greater height.
- It decreases by $4$, because the greater height moves to the right-hand part.
~ Moving to the right does not matter; what matters is that the greater height moves to the greater width, which increases the sum.
> Before the swap it is $1 \cdot 2 + 3 \cdot 6 + 5 \cdot 4 = 40$, after it $1 \cdot 2 + 3 \cdot 4 + 5 \cdot 6 = 44$. The difference is $(5 - 3)(6 - 4) = 4$.

? We are looking for the smallest value of $\frac{1}{x} + \frac{4}{y}$ for positive $x$, $y$ with $x + y = 1$. Which step of the solution is wrong?
1) $\frac{1}{x} + \frac{4}{y} = \frac{1^2}{x} + \frac{2^2}{y}$.
2) Engel's form: $\frac{1^2}{x} + \frac{2^2}{y} \ge \frac{(1 + 2)^2}{x + y} = 9$.
3) Equality holds for $x = y$, so for $x = y = \frac{1}{2}$.
4) So the smallest value is $9$.
- Step 1)
~ This is written correctly: $4 = 2^2$. It is exactly this form that makes it possible to use Engel's form.
- Step 2)
~ Engel's form is used correctly: $x, y > 0$, the numerators $1$ and $2$, $(1 + 2)^2 = 9$.
+ Step 3)
- Step 4)
~ The bound $9$ really is the smallest value, because it is reached, just not at the point from step 3.
> Equality holds for $\frac{1}{x} = \frac{2}{y}$, so $y = 2x$: $x = \frac{1}{3}$, $y = \frac{2}{3}$, where the value is $3 + 6 = 9$. For $x = y = \frac{1}{2}$ you get $2 + 8 = 10$.

? Put in order the steps for finding the smallest value of $x^2 + y^2 + z^2$ under a linear condition with Cauchy–Schwarz.
1. Write the condition as a sum of products $a_1 x + a_2 y + a_3 z$.
2. Use the Cauchy–Schwarz inequality for $(a_1, a_2, a_3)$ and $(x, y, z)$.
3. Substitute the known sum and express the lower bound.
4. From $(x, y, z) = t(a_1, a_2, a_3)$ and the condition calculate $t$.
5. Check the point and write down the smallest value.
> First you prepare the form, then you estimate, and finally you show that the bound is reached. Without the last two steps the bound may not be the smallest value.

<<RACUN
vrednost: -2*1+1*2+3*3+5*4 | 29
vrednost: (-2)*4+1*3+3*2+5*1 | 6
vrednost: 2*1+5*2+8*3 | 36
vrednost: 2*3+5*2+8*1 | 24
enako: (a1^2+a2^2)*(b1^2+b2^2)-(a1*b1+a2*b2)^2 | (a1*b2-a2*b1)^2
enako: (aj*bj+ai*bi)-(ai*bj+aj*bi) | (aj-ai)*(bj-bi)
vrednost: 9^2/(1^2+2^2+2^2) | 9
resi: t+4*t+4*t=9 | t | 1
vrednost: 12^2/(1+2+3) | 24
resi: k+2*k+3*k=12 | k | 2
vrednost: 2^2+4^2/2+6^2/3 | 24
vrednost: 14^2/(2^2+3^2+6^2) | 4
vrednost: 1*2+3*4+5*6-(1*2+3*6+5*4) | 4
vrednost: 1/(1/3)+4/(2/3) | 9
vrednost: 1/(1/2)+4/(1/2) | 10
vrednost: 0.3*80+0.2*40+0.1*15 | 33.5
vrednost: 0.1*80+0.2*40+0.3*15 | 20.5
vrednost: 3*(1*4+2*5+3*6) | 96
vrednost: (1+2+3)*(4+5+6) | 90
vrednost: 2*1+5*3+8*2 | 33
vrednost: 2*2+5*1+8*3 | 33
vrednost: 2*2+5*3+8*1 | 27
vrednost: 2*3+5*1+8*2 | 27
vrednost: 1*2+2*3+4*5+7*6 | 70
vrednost: 1*6+2*5+4*3+7*2 | 42
vrednost: (1^2+2^2+4^2+7^2)*(2^2+3^2+5^2+6^2) | 5180
enako: a^3+b^3-a^2*b-a*b^2 | (a+b)*(a-b)^2
vrednost: 1^2/2+1^2/(-1) | -1/2
vrednost: (1+1)^2/(2-1) | 4
>>

:::simboli
a_i, a_j | terms of the first sequence (widths of the rectangles) | |
b_i, b_j | terms of the second sequence (heights of the rectangles) | |
a_1, a_2, a_3 | terms of the first sequence | |
b_1, b_2, b_3 | terms of the second sequence | |
a_n, b_n | last terms of the sequences (the largest in ordered sequences) | |
c_1, c_n | the numbers $b_i$ in any order | |
n | number of terms of the sequence | |
x_i, x_1, x_2, x_3, x_n | numbers that are squared in the numerators of Engel's form | |
y_i, y_1, y_2, y_3, y_n | positive denominators in Engel's form | | | $y_i > 0$
t | constant of proportionality | b_i = t a_i | | condition for equality
:::
