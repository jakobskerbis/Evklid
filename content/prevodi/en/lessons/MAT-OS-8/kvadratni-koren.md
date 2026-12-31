---
izvirnik: 688dceb0cb43
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Maja and her family are planning a hike around a nature reserve. On the map the reserve has the shape of a square. The legend says only: area $49\,\text{km}^2$. Her father asks: “How many kilometres will we walk if we go round once?”

For the perimeter Maja needs the side. But she knows only the area. On the map there is a grid of squares with a side of $1\,\text{km}$. Maja counts that the reserve is $7$ squares wide and checks: $7 \cdot 7 = 49$. The way round is $4 \cdot 7 = 28$ kilometres long.

The neighbouring reserve measures $50\,\text{km}^2$. Here counting fails: no square made of whole little squares has exactly $50$ of them. How long is its side? The answer is given by the **square root**. You will need it whenever you want to find a length from an area, and soon also for Pythagoras' theorem.

## Razlaga

**1. A square made of little squares.** You can arrange $16$ equal little squares into a square in only one way: $4$ rows of $4$.

:::risba mreža
opis: A square made of 16 equal little squares: 4 rows with 4 little squares in each. The side of the square is 4 little squares long.
vrstic: 4
stolpcev: 4
spodaj: 4 little squares
desno: 4 rows
:::

The side is $4$ little squares long, because $4 \cdot 4 = 16$. From the area we got the side. We did not divide by $2$ or by $4$. We were looking for the number that, **multiplied by itself**, gives the area.

**2. A table of areas and sides.** If you lengthen the side by one little square at a time, you get the areas you know from the lesson on the square of a number:

| area | side | area | side |
|---|---|---|---|
| 1 | 1 | 81 | 9 |
| 4 | 2 | 100 | 10 |
| 9 | 3 | 121 | 11 |
| 16 | 4 | 144 | 12 |
| 25 | 5 | 169 | 13 |
| 36 | 6 | 196 | 14 |
| 49 | 7 | 225 | 15 |
| 64 | 8 | | |

The numbers in the “area” columns are **perfect squares**: their side is a natural number. Now read the table from the area to the side.

:::premisli
A square with area $4$ has side $2$. What is the side of a square with area $400$, which is $100$ times as large? How many times as long has the side become? Predict before you check.
---
The side is $20$, because $20 \cdot 20 = 400$. It has become only $10$ times as long, since $10 \cdot 10 = 100$. The area grows much faster than the side.
:::

**3. The root sign.** Only now do we introduce the symbol. We write the side of a square with area $a$ as $\sqrt{a}$ and read it as “the square root of $a$”. The number under the root sign is the **radicand**, and calculating a root is called **taking the square root**.

$$\sqrt{a} = b \ \text{ means } \ b^2 = a, \quad a \ge 0,\ b \ge 0$$

So $\sqrt{49} = 7$, because $7^2 = 49$. Taking the square root and squaring undo each other: $\left(\sqrt{a}\right)^2 = a$.

Two restrictions:

- The square root of a negative number does not exist. The square of every number is $\ge 0$, so no number squared gives $-9$. There is no square with area $-9$ either.
- $\sqrt{16}$ is only $4$, not “$\pm 4$”. It is true that $(-4)^2 = 16$, but the sign $\sqrt{\ }$ always means a non-negative number, just as a side is always positive.

**4. Decimal numbers.** $\sqrt{0.25} = 0.5$, because $0.5 \cdot 0.5 = 0.25$. The radicand has two decimal places, the root one. So $\sqrt{0.49} = 0.7$ and not $0.07$.

**5. Between two squares.** The number $50$ is not in the table. Put the areas and the sides on two parallel number lines:

:::risba skica
opis: Two parallel number lines. At the top the area from 49 to 64 with the point 50 just to the right of 49. At the bottom the side from 7 to 8 with a point marked with a question mark just to the right of 7, below the point 50. Dashed lines connect 49 with 7 and 64 with 8.
območje: 0; -0,9 .. 10; 2,9
napis: 0,1; 2 | area | desno
napis: 0,1; 0 | side | desno
črta: 2,7; 2 -> 9,7; 2
črta: 2,7; 0 -> 9,7; 0
črta: 3; 2 -> 3; 0 | siva črtkano
črta: 9,4; 2 -> 9,4; 0 | siva črtkano
črta: 3; 1,85 -> 3; 2,15
črta: 9,4; 1,85 -> 9,4; 2,15
črta: 3; -0,15 -> 3; 0,15
črta: 9,4; -0,15 -> 9,4; 0,15
napis: 3; 2,1 | 49 | nad
napis: 9,4; 2,1 | 64 | nad
napis: 3; -0,1 | 7 | pod
napis: 9,4; -0,1 | 8 | pod
točka: 3,4267; 2 | 50 | pod | oranžna
točka: 3,4548; 0 | ? | nad | oranžna
:::

Since $49 < 50 < 64$, the side is between $7$ and $8$. Since $50$ is right next to $49$, the side is only slightly more than $7$. In general: if $n^2 < a < (n+1)^2$, then $n < \sqrt{a} < n + 1$. This is an **estimate without a calculator**.

You can estimate more precisely by trying numbers. $7.1^2 = 50.41$ is already too much and $7^2 = 49$ too little, so $7 < \sqrt{50} < 7.1$. The decimals of the root $\sqrt{50}$ never end, so we write $\sqrt{50} \approx 7.1$.

In the simulation below (“Square root and approximations”) set the area to $50$ and click “Zoom in (+1 decimal place)” twice. Watch how the section of the line in which the side lies shrinks to a tenth each time.

:::premisli
Without a calculator: is $\sqrt{60}$ greater or less than $7.5$? First guess, then check by squaring.
---
Greater. $7.5^2 = 56.25$, which is less than $60$. A square with side $7.5$ is too small, so $\sqrt{60} > 7.5$ (approximately $7.7$).
:::

**6. Simplifying a square root.** Cut the reserve with area $50\,\text{km}^2$ into a $5 \times 5$ grid of smaller squares. Each has an area of $50 : 25 = 2$, so a side of $\sqrt{2}$. The side of the large square is made up of $5$ such sides:

$$\sqrt{50} = \sqrt{25 \cdot 2} = \sqrt{25} \cdot \sqrt{2} = 5\sqrt{2}$$

We call this **simplifying a square root**: we take a perfect square out of the radicand. The rule is $\sqrt{a \cdot b} = \sqrt{a} \cdot \sqrt{b}$ for $a, b \ge 0$. We take out the **largest** perfect square, otherwise the work is not finished.

There is no such rule for a sum: $\sqrt{9 + 16} = \sqrt{25} = 5$, but $\sqrt{9} + \sqrt{16}$ is $7$.

## Rešeni primeri

### Example 1 (easier): a park on a map

On a city map a square park has an area of $2500\,\text{m}^2$. How many metres do you walk if you go along one of its sides?

**Podatki:** the park is a square, area $S = 2500\,\text{m}^2$
**Iščemo:** the length of the side $a$

:::formula
$a = \sqrt{S}$
:::

**Rešitev:**

1. We factorise into perfect squares: $2500 = 25 \cdot 100$. So $\sqrt{2500} = 5 \cdot 10 = 50$.
2. We check by squaring: $50 \cdot 50 = 2500$. ✓
3. Answer: along one side of the park you walk $50\,\text{m}$.

### Example 2: simplifying a square root

Simplify $\sqrt{72}$.

**Podatki:** the radicand $72$
**Iščemo:** the form $b\sqrt{c}$ in which $c$ no longer has a perfect square greater than $1$ as a factor

:::formula
$\sqrt{a \cdot b} = \sqrt{a} \cdot \sqrt{b}$ for $a, b \ge 0$
:::

**Rešitev:**

1. The perfect squares greater than $1$ that divide $72$ are $4$, $9$ and $36$. We take the largest: $72 = 36 \cdot 2$.
2. We split the root into two roots: $\sqrt{72} = \sqrt{36} \cdot \sqrt{2}$.
3. We take the root of the perfect square: $\sqrt{36} = 6$, so $\sqrt{72} = 6\sqrt{2}$.
4. We check by squaring: $6^2 \cdot 2 = 36 \cdot 2 = 72$. ✓
5. Answer: $\sqrt{72} = 6\sqrt{2}$.

With a smaller square you would get $\sqrt{72} = 2\sqrt{18}$. This is not wrong, but it is not finished: $18$ still has the factor $9$.

### Example 3 (harder): the way round the reserve

The reserve next to Maja's is a square with an area of $50\,\text{km}^2$. Without a calculator, estimate its side to one decimal place. Then estimate how long the way round it is.

**Podatki:** the reserve is a square, $S = 50\,\text{km}^2$, calculation without a calculator
**Iščemo:** the side $a$ to one decimal place and the perimeter $o$

:::formula
$a = \sqrt{S}$; if $n^2 < S < (n+1)^2$, then $n < \sqrt{S} < n+1$

Perimeter of a square: $o = 4a$
:::

**Rešitev:**

1. The neighbouring perfect squares are $7^2 = 49$ and $8^2 = 64$. Since $49 < 50 < 64$, we have $7 < a < 8$.
2. $50$ is very close to $49$, so we try $7.1$: $7.1^2 = 50.41$, which is more than $50$. So $7 < a < 7.1$.
3. For rounding we check the middle: $7.05^2 = 49.7025$, which is less than $50$. The side is longer than $7.05$, so $a \approx 7.1\,\text{km}$.
4. The perimeter is between $4 \cdot 7.05 = 28.2$ and $4 \cdot 7.1 = 28.4$ kilometres.
5. Answer: the side measures approximately $7.1\,\text{km}$ and the way round approximately $28\,\text{km}$. It is only slightly longer than for the reserve with an area of $49\,\text{km}^2$.

### Example 4: your turn

A square rest area next to a motorway has an area of $300\,\text{m}^2$ on the plan. Without a calculator, estimate the length of its side to one decimal place.

**Podatki:** the rest area is a square, $S = 300\,\text{m}^2$, without a calculator
**Iščemo:** the side $a$ to one decimal place

:::formula
$a = \sqrt{S}$; if $n^2 < S < (n+1)^2$, then $n < \sqrt{S} < n+1$
:::

**Rešitev:**

1. $17^2 = 289$ and $18^2 = 324$. Since $289 < 300 < 324$, we have $17 < a < 18$, closer to $17$.
2. Square $17.3$ and $17.4$, then also the middle $17.35$. Calculate it yourself, then check:

:::premisli
Between which two numbers with one decimal place does $a$ lie? What is $a$ rounded to one decimal place?
---
$17.3^2 = 299.29 < 300$ and $17.4^2 = 302.76 > 300$, so $17.3 < a < 17.4$. Since $17.35^2 = 301.0225 > 300$, $a$ is less than $17.35$, so $a \approx 17.3\,\text{m}$.
:::

## Pogoste napake

- **You confuse the root with division.** $\sqrt{36}$ is not $18$. You are looking for the number that, multiplied **by itself**, gives $36$: this is $6$. Similarly: if the area becomes $4$ times as large, the side does not become $4$ times as long but $2$ times as long.
- **You split the root of a sum.** $\sqrt{36 + 64}$ is not $6 + 8$. The rule $\sqrt{a \cdot b} = \sqrt{a} \cdot \sqrt{b}$ holds for a product, not for a sum. First add: $\sqrt{100} = 10$.
- **You count the decimal places wrongly.** $\sqrt{0.49}$ is not $0.07$, because $0.07^2 = 0.0049$. If the root comes out exactly, it has half as many decimal places as the radicand: $0.7$.
- **Simplifying the root is left unfinished.** $\sqrt{48} = 2\sqrt{12}$ is not yet the final form, because $12 = 4 \cdot 3$. Take out the largest perfect square straight away: $\sqrt{48} = \sqrt{16 \cdot 3} = 4\sqrt{3}$.
- **The $\pm$ sign and a negative radicand.** $\sqrt{16} = 4$, not $\pm 4$. And $\sqrt{-16}$ does not exist, because no square is negative.

## Povzetek

- $\sqrt{a}$ is the side of a square with area $a$: $\sqrt{a} = b$ means $b^2 = a$, where $a \ge 0$ and $b \ge 0$.
- The perfect squares up to $15^2 = 225$ have natural-number roots; know them by heart.
- The square root of a negative number does not exist. $\sqrt{16} = 4$, not $\pm 4$.
- Decimal places: $\sqrt{0.49} = 0.7$; a root that comes out exactly has half as many decimal places as the radicand.
- An estimate without a calculator: if $n^2 < a < (n+1)^2$, then $n < \sqrt{a} < n+1$. You find the decimals by squaring trial values.
- Simplifying a square root: $\sqrt{a \cdot b} = \sqrt{a} \cdot \sqrt{b}$; take out the largest perfect square, e.g. $\sqrt{72} = 6\sqrt{2}$.
- The rule does not hold for a sum: $\sqrt{9 + 16} = 5$, not $7$.

## Drugače: Z analogijo

Squaring and taking the square root are like driving there and back along the same road. Squaring takes you from the town “side $7$” to the town “area $49$”. Taking the square root is the drive back: from $49$ you return to $7$. In the same way subtraction undoes addition.

Think of estimating a root as a game of “higher or lower”. A friend is thinking of $\sqrt{50}$. You say “$7$?” and he answers: “Higher, $7^2 = 49$ is too little.” You say “$8$?”: “Lower, $64$ is too much.” Then you try $7.1$: “Lower, $50.41$ is too much.” Each time your friend just squares your guess and compares it with $50$. With every round the range narrows and you catch the hidden number more and more precisely.

## Drugače: Iz vsakdanjega življenja

You want to tile a square terrace with an area of $64\,\text{m}^2$. How long is the side? You are looking for $\sqrt{64} = 8\,\text{m}$.

A square garden has an area of $200\,\text{m}^2$. You estimate the side like this: $14^2 = 196$ and $15^2 = 225$, so the side is slightly over $14\,\text{m}$. This is enough to know how much fence to buy: the perimeter is a little more than $4 \cdot 14 = 56\,\text{m}$.

When a gardener doubles the area of a square flower bed, she does not need twice as much fence. The side becomes only approximately $1.4$ times as long, because $1.4^2 = 1.96$, which is almost $2$.

## Drugače: Korak za korakom s številkami

A recipe for simplifying a square root, using $\sqrt{180}$ as an example:

1. Break the radicand down into prime factors: $180 = 2 \cdot 2 \cdot 3 \cdot 3 \cdot 5 = 2^2 \cdot 3^2 \cdot 5$.
2. Find pairs of equal factors: the pair $2 \cdot 2$ and the pair $3 \cdot 3$.
3. One factor comes out of each pair: $2$ and $3$. The factor $5$ has no pair.
4. Multiply what came out: $2 \cdot 3 = 6$. Under the root $5$ remains.
5. Result: $\sqrt{180} = 6\sqrt{5}$.
6. Check: $6^2 \cdot 5 = 36 \cdot 5 = 180$. ✓

## Drugače: Bolj natančno

The rule $\sqrt{a \cdot b} = \sqrt{a} \cdot \sqrt{b}$ for $a, b \ge 0$ follows from the definition of the root. Let $x = \sqrt{a}$ and $y = \sqrt{b}$, so $x^2 = a$ and $y^2 = b$. Then

$$(x \cdot y)^2 = x^2 \cdot y^2 = a \cdot b.$$

The number $x \cdot y$ is non-negative and its square is $a \cdot b$, so by definition $x \cdot y = \sqrt{a \cdot b}$.

The estimate is justified too. For non-negative numbers, a greater number gives a greater square. So if $n^2 < a < (n+1)^2$, it must be true that $n < \sqrt{a} < n+1$.

## Preveri se

? Which number does not belong with the others because it is not a perfect square?
- $121$
~ $121 = 11 \cdot 11$, so it is a perfect square. Perhaps you were confused by the fact that it is odd.
- $169$
~ $169 = 13 \cdot 13$. You will find the perfect squares up to $15^2$ in the table in the explanation.
+ $128$
- $196$
~ $196 = 14 \cdot 14$, so it is a perfect square.
> $11^2 = 121$ and $12^2 = 144$, so $128$ lies between two consecutive squares and is not a perfect square. A quick sign: a perfect square never ends in $8$.

? What is $\sqrt{0.49}$?
- $0.07$
~ $0.07^2 = 0.0049$. A root that comes out exactly has half as many decimal places as the radicand, so one.
- $0.245$
~ This is $0.49 : 2$. Taking the square root is not dividing by $2$.
+ $0.7$
- $7$
~ $7^2 = 49$, not $0.49$. You forgot the decimal point.
> $0.7 \cdot 0.7 = 0.49$, so $\sqrt{0.49} = 0.7$.

? The area of a square plot increases from $25\,\text{m}^2$ to $100\,\text{m}^2$, so it becomes $4$ times as large. What happens to the length of the side?
- It becomes $4$ times as long.
~ This would be true if the side grew in the same way as the area. The area is side times side, so the side grows more slowly.
+ It becomes $2$ times as long.
- It increases by $75\,\text{m}$.
~ $75\,\text{m}^2$ is the difference of the areas, not of the sides. The side grows from $5\,\text{m}$ to $10\,\text{m}$.
- It becomes $16$ times as long.
~ $16 = 4^2$: you squared the factor instead of taking its square root.
> $\sqrt{25} = 5$ and $\sqrt{100} = 10$. The side becomes $\sqrt{4} = 2$ times as long.

? Tina calculates like this: (1) $\sqrt{36 + 64} = \sqrt{36} + \sqrt{64}$, (2) $\sqrt{36} + \sqrt{64} = 6 + 8$, (3) $6 + 8 = 14$. Which step is wrong?
- Step (2)
~ $\sqrt{36} = 6$ and $\sqrt{64} = 8$ are correct roots.
- Step (3)
~ $6 + 8 = 14$ is a correct sum. The mistake is earlier.
+ Step (1)
- None, the result is correct.
~ A check by squaring: $14^2 = 196$, not $100$. The result cannot be correct.
> You must not split the root of a sum into a sum of roots. First add: $\sqrt{100} = 10$. Splitting works only for a product.

? A square pitch at a campsite has an area of $90\,\text{m}^2$. Between which two consecutive natural numbers of metres is the length of its side?
- between $8$ and $9$
~ $9^2 = 81$ is still less than $90$, so the side is longer than $9\,\text{m}$.
+ between $9$ and $10$
- between $22$ and $23$
~ $90 : 4 = 22.5$: you divided the area by $4$, as if you were calculating the side from the perimeter. Here you need the root.
- between $45$ and $46$
~ $90 : 2 = 45$: you confused the root with dividing by $2$.
> $9^2 = 81 < 90 < 100 = 10^2$, so the side is between $9\,\text{m}$ and $10\,\text{m}$ (approximately $9.5\,\text{m}$).

:::simboli
a | the number under the root | | | a ≥ 0; in a = √S, the side of the square
b | the square root of the number a | b = \sqrt{a} | | b ≥ 0 and b² = a; in √(a · b), the second number; in b√c, the number in front of the root
c | the number that stays under the root when simplifying | | | in the form b√c
x, y | the square roots of the numbers a and b | | | x = √a, y = √b
S | area of a square | | | the side is √S
n | natural number for estimating a root | | | from n² < S < (n + 1)² it follows that n < √S < n + 1
o | perimeter of a square | o = 4a |
:::
