---
izvirnik: a2e8aaf6349e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Open the calculator on your phone, type $2$ and press $\sqrt{\phantom{x}}$. The screen shows $1.414213562$. Now copy this number and multiply it by itself. You get $1.99999999894\ldots$, and not exactly $2$.

Did the calculator make a mistake? No. The screen has only ten digits, while the number $\sqrt{2}$ has infinitely many decimals that never start to repeat. Such a number is not a fraction. We call it **irrational**.

You meet such numbers often. A square phone sticker with an area of $2\,\text{cm}^2$ has a side of $\sqrt{2}\,\text{cm}$. A round clock has a circumference in which $\pi$ appears. We will find out how to recognise irrational numbers, where they lie on the number line and why together with fractions they form the **real numbers**.

## Razlaga

**1. Rational numbers.** A number is **rational** if we can write it as a fraction $\dfrac{m}{n}$, where $m$ is an integer and $n$ is a natural number. We denote the set of rational numbers by $\mathbb{Q}$. It includes the natural numbers ($5 = \dfrac{5}{1}$), the integers ($-3 = \dfrac{-3}{1}$), fractions, terminating decimals ($0.75 = \dfrac{3}{4}$) and infinite **recurring** decimals ($0.333\ldots = \dfrac{1}{3}$).

*Hitra preizkušnja:* is $-1.5$ rational? (Yes, $-1.5 = \dfrac{-3}{2}$.)

**2. Irrational numbers.** A number is **irrational** if it **cannot** be written as a fraction. Its decimal form is infinite and **non-recurring**: no pattern of digits repeats for ever. Examples: $\sqrt{2} = 1.41421356\ldots$, $\sqrt{3} = 1.7320508\ldots$, $\pi = 3.14159265\ldots$

*Hitra preizkušnja:* is $0.121212\ldots$ irrational? (No, the pattern $12$ repeats, so it is recurring.)

:::premisli
On a phone screen $\dfrac{1}{7} \approx 0.1428571429$ and $\sqrt{2} \approx 1.414213562$ are almost equally long. Why is the first number rational and the second not?
---
In $\dfrac{1}{7}$ the group of digits $142857$ repeats for ever; the screen has only rounded the number. In $\sqrt{2}$ no pattern repeats beyond the screen either. The type of a number is not decided by how long it is on the screen, but by whether its decimal form is recurring.
:::

**3. When is a root irrational?** Let $n$ be a natural number. If $n$ is a perfect square ($1$, $4$, $9$, $16$, $25$, …), then $\sqrt{n}$ is a natural number, for example $\sqrt{16} = 4$. If $n$ is not a perfect square, $\sqrt{n}$ is irrational, for example $\sqrt{2}$, $\sqrt{7}$, $\sqrt{10}$.

*Hitra preizkušnja:* is $\sqrt{36}$ irrational? (No, $\sqrt{36} = 6$.)

**4. Real numbers.** The rational and irrational numbers together form the **real numbers**, denoted by $\mathbb{R}$. Each set is contained in the next:

$$\mathbb{N} \subset \mathbb{Z} \subset \mathbb{Q} \subset \mathbb{R}$$

| set | symbol | examples |
|---|---|---|
| natural | $\mathbb{N}$ | $1$, $7$, $\sqrt{9}$ |
| integers | $\mathbb{Z}$ | $-3$, $0$, $7$ |
| rational | $\mathbb{Q}$ | $\dfrac{2}{3}$; $-1.5$; $0.333\ldots$ |
| real | $\mathbb{R}$ | all of the above and $\sqrt{2}$, $\pi$, $-\sqrt{5}$ |

The irrational numbers are in $\mathbb{R}$, but not in $\mathbb{Q}$.

*Hitra preizkušnja:* is every integer real? (Yes, $\mathbb{Z} \subset \mathbb{R}$.)

**5. The number line.** To every real number there corresponds exactly one point on the number line, and to every point exactly one real number. The irrational numbers fill all the “holes” between the fractions. We first estimate the position with two integers: since $1^2 = 1 < 2 < 4 = 2^2$, we have $1 < \sqrt{2} < 2$.

:::premisli
Predict: does $-\sqrt{5}$ lie to the left or to the right of $-2$?
---
To the left. Since $4 < 5 < 9$, $\sqrt{5}$ is between $2$ and $3$, approximately $2.24$. The opposite number $-\sqrt{5} \approx -2.24$ is its mirror image across $0$, so it lies to the left of $-2$.
:::

:::risba premica
opis: A number line from −3 to 4 with the points −√5 (approximately −2.24, slightly to the left of −2), 0.5, √2 (approximately 1.41) and π (approximately 3.14).
od: -3
do: 4
točka: -2,2361 | −√5
točka: 0,5 | 0,5
točka: 1,4142 | √2
točka: 3,1416 | π
:::

In the simulation below, “Real numbers: where does the number belong?”, first click $\sqrt{9}$, then $\sqrt{2}$. Watch in which set the point appears and where it lies on the line. Notice that $\sqrt{9}$ is in the smallest set, while $\sqrt{2}$ is only in $\mathbb{R}$.

**6. Approximations.** We cannot write an irrational number with all its decimals, so we write an approximation with the sign $\approx$ (“approximately equal to”): $\sqrt{2} \approx 1.41$. We improve the approximation by squaring our trial values:

| trial | square | comparison with $2$ |
|---|---|---|
| $1.4$ | $1.96$ | too small |
| $1.5$ | $2.25$ | too large |
| $1.41$ | $1.9881$ | too small |
| $1.42$ | $2.0164$ | too large |

So $1.41 < \sqrt{2} < 1.42$. You can continue the procedure, but it never ends with a square of exactly $2$.

*Hitra preizkušnja:* is it correct to write $\sqrt{2} = 1.41$? (No, the correct way is $\sqrt{2} \approx 1.41$.)

## Rešeni primeri

### Example 1: sorting numbers

Which of the numbers $7$; $-3$; $0.5$; $\sqrt{9}$; $\sqrt{7}$; $\pi$; $\sqrt{\dfrac{16}{25}}$ are rational and which are irrational?

**Podatki:** the numbers $7$; $-3$; $0.5$; $\sqrt{9}$; $\sqrt{7}$; $\pi$; $\sqrt{\dfrac{16}{25}}$
**Iščemo:** which are rational and which irrational

:::formula
A rational number is one that we can write as $\dfrac{m}{n}$. The root of a natural number is rational only if that number is a perfect square.
:::

**Rešitev:**

1. $7 = \dfrac{7}{1}$ and $-3 = \dfrac{-3}{1}$ are rational, because they are integers.
2. $0.5 = \dfrac{1}{2}$ is rational, because it is a terminating decimal.
3. $\sqrt{9} = 3$, because $3^2 = 9$. So a root does not necessarily mean an irrational number.
4. $\sqrt{7}$ is irrational, because $7$ is not a perfect square: $2^2 = 4$ and $3^2 = 9$.
5. $\pi$ is irrational; this is a known fact, its decimals do not repeat.
6. $\sqrt{\dfrac{16}{25}} = \dfrac{4}{5}$, because $\left(\dfrac{4}{5}\right)^2 = \dfrac{16}{25}$. This is a fraction, so a rational number.
7. Answer: only $\sqrt{7}$ and $\pi$ are irrational, all the other numbers are rational. All of them are real.

### Example 2: position on the number line

Between which two consecutive integers do $\sqrt{50}$ and $-\sqrt{20}$ lie? Which integer is each of them closer to?

**Podatki:** the numbers $\sqrt{50}$ and $-\sqrt{20}$
**Iščemo:** the two neighbouring integers and the closer integer for each

:::formula
If $k^2 < x < (k + 1)^2$, then $k < \sqrt{x} < k + 1$.
:::

**Rešitev:**

1. For $\sqrt{50}$: $7^2 = 49$ and $8^2 = 64$, so $49 < 50 < 64$ and therefore $7 < \sqrt{50} < 8$.
2. The number $50$ is very close to $49$, so $\sqrt{50}$ is close to $7$. We check: $7.07^2 = 49.9849$ and $7.08^2 = 50.1264$, so $\sqrt{50} \approx 7.07$.
3. For $\sqrt{20}$: $4^2 = 16$ and $5^2 = 25$, so $4 < \sqrt{20} < 5$. Since $4.47^2 = 19.9809$ and $4.48^2 = 20.0704$, we have $\sqrt{20} \approx 4.47$.
4. The opposite number is the mirror image across $0$: $-5 < -\sqrt{20} < -4$, approximately at $-4.47$.
5. Answer: $\sqrt{50}$ lies between $7$ and $8$, closer to $7$; $-\sqrt{20}$ lies between $-5$ and $-4$, closer to $-4$.

### Example 3: the screen of a smartwatch

A smartwatch has a square screen with an area of $10\,\text{cm}^2$. Three friends guess the length of its side: Ana says $3.1\,\text{cm}$, Bor $\pi\,\text{cm}$, Cene $\dfrac{22}{7}\,\text{cm}$. Put the true side and all three guesses in order of size. Who is closest?

**Podatki:** $S = 10\,\text{cm}^2$, the guesses $3.1\,\text{cm}$, $\pi\,\text{cm}$, $\dfrac{22}{7}\,\text{cm}$
**Iščemo:** the side $a$, the order of the numbers and the best guess

:::formula
$a = \sqrt{S}$
:::

**Rešitev:**

1. The side of a square is the root of its area: $a = \sqrt{10}\,\text{cm}$. Since $10$ is not a perfect square, this is an irrational number.
2. An approximation: $3.16^2 = 9.9856$ and $3.17^2 = 10.0489$, so $3.16 < \sqrt{10} < 3.17$; more precisely $\sqrt{10} \approx 3.162$.
3. We write the guesses as decimals: $3.1$; $\pi \approx 3.1416$; $\dfrac{22}{7} = 3.142857\ldots$
4. In order of size: $3.1 < \pi < \dfrac{22}{7} < \sqrt{10}$.
5. The closest to $\sqrt{10}$ is the largest guess, $\dfrac{22}{7}$: the difference is only approximately $0.02\,\text{cm}$.
6. Answer: the side measures $\sqrt{10}\,\text{cm} \approx 3.16\,\text{cm}$; Cene is closest. By the way: $\dfrac{22}{7}$ is only an approximation of $\pi$, since $\pi$ is irrational.

### Example 4: your turn

A photo app creates a square picture. Can the picture have exactly $2\,250\,000$ pixels? And exactly $2\,000\,000$ pixels?

**Podatki:** $S_1 = 2\,250\,000$ pixels, $S_2 = 2\,000\,000$ pixels, square shape
**Iščemo:** whether the side in pixels is a natural number

:::formula
$a = \sqrt{S}$; $a$ is a natural number only if $S$ is a perfect square.
:::

**Rešitev:**

1. The side must have a whole number of pixels, so $\sqrt{S}$ must be a natural number.
2. $1500^2 = 2\,250\,000$, so the first picture is possible: $1500 \times 1500$ pixels.
3. Your turn: between which two consecutive squares does $2\,000\,000$ lie? Hint: try $1414$ and $1415$. What does this tell you about $\sqrt{2\,000\,000}$?

:::premisli
What do you get?
---
$1414^2 = 1\,999\,396$ and $1415^2 = 2\,002\,225$, so $1414 < \sqrt{2\,000\,000} < 1415$. The number $2\,000\,000$ is not a perfect square, $\sqrt{2\,000\,000} \approx 1414.2$ is irrational. There is no square picture with exactly $2\,000\,000$ pixels; the app takes, for example, $1414 \times 1414$ pixels.
:::

## Pogoste napake

- **“Every root is irrational.”** The pupil sees the root sign and concludes that the number is irrational. But $\sqrt{16} = 4$ and $\sqrt{0.49} = 0.7$ are rational. First check whether there is a perfect square under the root.
- **“A long or infinite decimal means irrational.”** The decimal $0.333\ldots$ is infinite but recurring, so it is $\dfrac{1}{3}$. A number is irrational only if its decimal form is infinite **and** non-recurring.
- **An approximation instead of the value.** Writing $\pi = 3.14$ and $\sqrt{2} = 1.41$ is wrong, because these are rounded approximations. $\dfrac{22}{7}$ is not $\pi$ either. Write $\pi \approx 3.14$.
- **The wrong position of negative roots.** $-\sqrt{5}$ is not between $2$ and $3$, but is the mirror image across $0$: between $-3$ and $-2$, approximately at $-2.24$.
- **A root confused with a half.** “$\sqrt{70}$ is around $35$”, because the pupil divided by $2$. The root is the number that times itself gives $70$: $8^2 = 64$ and $9^2 = 81$, so $\sqrt{70}$ is between $8$ and $9$.

## Povzetek

- A rational number ($\mathbb{Q}$) can be written as a fraction; its decimal form is terminating or recurring.
- An irrational number cannot be written as a fraction; its decimal form is infinite and non-recurring. Examples: $\sqrt{2}$, $\sqrt{3}$, $\pi$.
- $\sqrt{n}$ for a natural number $n$ is a natural number if $n$ is a perfect square, otherwise it is irrational.
- The rational and irrational numbers together are the real numbers: $\mathbb{N} \subset \mathbb{Z} \subset \mathbb{Q} \subset \mathbb{R}$.
- To every real number there corresponds exactly one point on the number line. We find the position of a root with the two nearest squares; $-\sqrt{a}$ is the mirror image across $0$.
- We write irrational numbers with approximations and the sign $\approx$.

## Drugače: Na sliki

Imagine a number line and a magnifying glass above it.

- Without magnification you see only that the point $\sqrt{2}$ is between $1$ and $2$.
- You magnify the interval between $1$ and $2$ and divide it into ten parts: $1.1$; $1.2$; …; $1.9$. The point $\sqrt{2}$ is between $1.4$ and $1.5$.
- You then magnify the interval between $1.4$ and $1.5$: the point is between $1.41$ and $1.42$.
- You can repeat this without end. Each magnification gives you one more digit, but the point never falls exactly on a mark.

So the point $\sqrt{2}$ on the line **exists**, but we cannot write it as a terminating decimal or a fraction. This is exactly what the word irrational means. It is like zooming in on a photo on your phone: each zoom shows more detail, but the picture never “ends”.

## Drugače: Bolj natančno

**Why is $\sqrt{2}$ not a fraction?** We prove it by contradiction: we assume the opposite and show that this leads to nonsense.

Let us say that $\sqrt{2} = \dfrac{m}{n}$, where the fraction is **in its simplest form**: $m$ and $n$ have no common factor greater than $1$.

1. We square: $2 = \dfrac{m^2}{n^2}$, so $m^2 = 2n^2$. Therefore $m^2$ is an even number.
2. The square of an odd number is odd, so $m$ must be even too. We write $m = 2k$.
3. We substitute: $4k^2 = 2n^2$, and after dividing by $2$, $n^2 = 2k^2$. So $n^2$ is even, and therefore $n$ is too.
4. Both $m$ and $n$ are even and have the common factor $2$. This contradicts the assumption that the fraction is in its simplest form.

The assumption was wrong, so $\sqrt{2}$ is not a rational number. Similar reasoning works for the root of every natural number that is not a perfect square.

## Preveri se

? Which way of sorting the numbers into a table is correct?
- rational: $0.333\ldots$ | irrational: $\sqrt{16}$, $\pi$
~ $\sqrt{16} = 4$ is a natural number. A root is not always irrational.
+ rational: $\sqrt{16}$, $0.333\ldots$ | irrational: $\sqrt{15}$, $\pi$
- rational: $\sqrt{16}$ | irrational: $0.333\ldots$, $\pi$
~ $0.333\ldots$ has an infinite but recurring decimal form, so it is equal to $\dfrac{1}{3}$.
> $\sqrt{16} = 4$ and $0.333\ldots = \dfrac{1}{3}$ are rational. $15$ is not a perfect square, so $\sqrt{15}$ is irrational, just like $\pi$.

? Estimate: between which two consecutive integers does $\sqrt{70}$ lie?
- between $35$ and $36$
~ You divided the number $70$ by $2$. The root is the number that times itself gives $70$.
- between $7$ and $8$
~ $8^2 = 64$ is still less than $70$, so $\sqrt{70}$ is greater than $8$.
+ between $8$ and $9$
> $8^2 = 64$ and $9^2 = 81$, so $64 < 70 < 81$ and therefore $8 < \sqrt{70} < 9$ (approximately $8.37$).

? Why is $0.333\ldots$ a rational number, but $1.41421356\ldots$ (that is, $\sqrt{2}$) is not?
- Because $\sqrt{2}$ has more decimals.
~ Both decimals are infinite. The type of a number is not decided by the number of decimals.
- Because $0.333\ldots$ is less than $1$.
~ The size does not matter: $5.5$ is also rational, and $\sqrt{0.5}$ is irrational.
+ Because the digits repeat in $0.333\ldots$, but not in the decimal form of $\sqrt{2}$.
> We can write a recurring decimal as a fraction ($0.333\ldots = \dfrac{1}{3}$); we cannot do this with a non-recurring infinite one.

? An irrational number lies on the number line between $6$ and $7$. Which one can it be?
- $\sqrt{50}$
~ $49 < 50 < 64$, so $\sqrt{50}$ is between $7$ and $8$.
- $\sqrt{49}$
~ $\sqrt{49} = 7$ is a natural number, not irrational, and it does not lie between $6$ and $7$.
+ $\sqrt{40}$
- $6.5$
~ $6.5 = \dfrac{13}{2}$ lies between $6$ and $7$, but it is rational.
> $36 < 40 < 49$, so $6 < \sqrt{40} < 7$. Since $40$ is not a perfect square, $\sqrt{40}$ is irrational.

? A square app icon on a screen has an area of $8\,\text{cm}^2$. Which statement about its side is correct?
- The side is $4\,\text{cm}$.
~ You divided the area by $2$. A square with side $4\,\text{cm}$ has an area of $16\,\text{cm}^2$.
- The side is exactly $2.83\,\text{cm}$.
~ $2.83$ is only an approximation: $2.83^2 = 8.0089$, not exactly $8$.
+ The side is $\sqrt{8}\,\text{cm} \approx 2.83\,\text{cm}$ and it is an irrational number.
> The side is $\sqrt{8}\,\text{cm}$. Since $8$ is not a perfect square, this is an irrational number, approximately $2.83\,\text{cm}$.

:::simboli
m | numerator of the fraction | | | an integer
n | denominator of the fraction; in point 3 the natural number under the root | | | a natural number
k | the largest integer less than the root | | | $k < \sqrt{x} < k + 1$; in the proof $m = 2k$
x | the number under the root (radicand) | |
S | area of the square | S = a^2 | cm^2 | in Example 4 in pixels
a | side of the square | a = \sqrt{S} | cm | in Example 4 in pixels
S_1, S_2 | number of pixels of the first and the second picture | | –
:::
