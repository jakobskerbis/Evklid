---
izvirnik: faa5054fe6a7
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First, two puzzles, without any theory yet. Write down your answers before you read on.

**Puzzle A.** On a summer evening two fireflies are flashing above a meadow. The first lights up every $4$ seconds, the second every $6$ seconds. They have just lit up at the same time. In how many seconds will they light up together again?

**Puzzle B.** $12$ yellow and $18$ white tulips have grown in a garden. You want to use them all to make as many identical bunches as possible: each should have the same number of yellow flowers and the same number of white ones, and no flower should be left over. How many bunches do you make?

The puzzles are similar, but they ask opposite things. In the first you are looking for the **smallest** number that you can divide into fours and into sixes. In the second you are looking for the **largest** number by which you can divide both $12$ and $18$. We call these the lowest common multiple (LCM) and the highest common factor (HCF). They will soon save you work with fractions: with one you simplify a fraction in a single step, with the other you find the lowest common denominator.

## Razlaga

We will build up the concepts piece by piece. After each piece there is a short question; answer it before you go on.

**1. Divisor.** The number $d$ is a **divisor** (factor) of the number $a$ if dividing $a$ by $d$ leaves no remainder. We write all the divisors of a number as a set, for example $D(12)=\{1, 2, 3, 4, 6, 12\}$. There are always finitely many divisors.

*Preveri:* Is $7$ a divisor of $42$? *(Yes, $42:7=6$.)*

**2. Multiple.** A number is a **multiple** of $a$ if you get it as $a\cdot 1$, $a\cdot 2$, $a\cdot 3$ … The multiples of $4$ are $4, 8, 12, 16, \dots$ There are infinitely many of them.

*Preveri:* Is $54$ a multiple of $6$? *(Yes, $6\cdot 9=54$.)*

**3. Highest common factor.** A number that divides both $a$ and $b$ is their **common factor**. We call the largest one the **highest common factor** (HCF) and write it $D(a, b)$.

Puzzle B: the number of bunches must divide both $12$ and $18$, otherwise a flower would be left over. From $D(12)=\{1, 2, 3, 4, 6, 12\}$ and $D(18)=\{1, 2, 3, 6, 9, 18\}$ the common ones are $1, 2, 3, 6$. So $D(12, 18)=6$: you make $6$ bunches, each with $2$ yellow and $3$ white tulips.

*Preveri:* What is $D(8, 12)$? *(The common factors are $1, 2, 4$, so $4$.)*

**4. Lowest common multiple.** A number that is a multiple of both $a$ and $b$ is their **common multiple**. We call the smallest one (greater than $0$) the **lowest common multiple** (LCM) and write it $v(a, b)$.

Puzzle A: the first firefly flashes at $4, 8, 12, 16, 20, 24$ s, the second at $6, 12, 18, 24$ s. They first coincide at $12$ s, so $v(4, 6)=12$.

:::premisli
After $12$ seconds, when do the fireflies next light up together? Predict without writing lists.
---
At $24$ seconds. All the common multiples are multiples of the lowest one: $12, 24, 36, \dots$
:::

**5. Coprime numbers.** If $D(a, b)=1$, the numbers are **coprime**: no common number except $1$ divides them. Example: $D(8, 15)=1$, although neither of them is a prime number.

*Preveri:* Are $9$ and $16$ coprime? *(Yes, the divisors $3$ and $9$ do not divide $16$.)*

**6. Prime factors for larger numbers.** With large numbers, listing takes a long time. It is quicker with the prime factorisation that you already know: $60=2^2\cdot 3\cdot 5$ and $84=2^2\cdot 3\cdot 7$. We arrange the prime factors in a table:

| prime factor | in $60$ | in $84$ | taken by $D$ / taken by $v$ |
|---|---|---|---|
| $2$ | $2^2$ | $2^2$ | $2^2$ / $2^2$ |
| $3$ | $3$ | $3$ | $3$ / $3$ |
| $5$ | $5$ | none | nothing / $5$ |
| $7$ | none | $7$ | nothing / $7$ |

- **$D(a, b)$:** only the prime factors that are in *both* numbers, each with the *smaller* power. $D(60, 84)=2^2\cdot 3=12$.
- **$v(a, b)$:** *all* the prime factors from at least one of the numbers, each with the *larger* power. $v(60, 84)=2^2\cdot 3\cdot 5\cdot 7=420$.

:::premisli
Why does $D(60, 84)$ not take the prime factor $5$, while $v(60, 84)$ has to?
---
$D$ must divide both numbers, but $84$ is not divisible by $5$. $v$ must be a multiple of both, so it must contain all the prime factors of $60$, including $5$.
:::

In the simulation below (“D and v with a Venn diagram”), set $a=60$ and $b=84$. The common prime factors are in the overlap of the circles, and their product is $D$. All the prime factors in both circles together give $v$. Then set $b=77$ and watch: the overlap is empty, so the numbers are coprime.

**7. Use with fractions.** In the fraction $\frac{12}{18}$, $12$ is the numerator and $18$ is the denominator. We **simplify** a fraction when we divide the numerator and the denominator by the same number; the value stays the same. If we divide by $D(12, 18)=6$, we get to the end in a single step: $\frac{12}{18}=\frac{2}{3}$.

We add two fractions when they have the same denominator. The lowest common denominator is the $v$ of the denominators: for $\frac{1}{4}+\frac{1}{6}$ it is $v(4, 6)=12$, which is the answer to the firefly puzzle. We get $\frac{3}{12}+\frac{2}{12}=\frac{5}{12}$. You will practise both thoroughly in the lessons on simplifying and adding fractions.

*Preveri:* Simplify $\frac{8}{12}$ completely. *($D(8, 12)=4$, so $\frac{2}{3}$.)*

**8. Word problems.** Before you calculate, ask yourself:

- am I dividing something into **equal** parts, groups or pieces, as large or as many as possible? This is $D$;
- am I waiting for two repeating events to happen **at the same time** again? This is $v$.

*Preveri:* We empty two rain gauges every $3$ and every $5$ days. To find when we empty them on the same day again, do you use $D$ or $v$? *($v$.)*

## Rešeni primeri

### Example 1: listing

Find $D(16, 24)$ and $v(16, 24)$.

**Podatki:** the numbers $16$ and $24$
**Iščemo:** $D(16, 24)$ and $v(16, 24)$

:::formula
$D(a, b)$ = the largest element of the intersection of $D(a)$ and $D(b)$; $v(a, b)$ = the first common multiple
:::

**Rešitev:**

1. Divisors: $D(16)=\{1, 2, 4, 8, 16\}$, $D(24)=\{1, 2, 3, 4, 6, 8, 12, 24\}$.
2. The common factors are $1, 2, 4, 8$. The largest is $8$, so $D(16, 24)=8$.
3. We write multiples until a common one appears: for $16$ they are $16, 32, 48$, for $24$ they are $24, 48$.
4. The first common one is $48$, so $v(16, 24)=48$.
5. Does it make sense? $D$ is not greater than the smaller number ($8\le 16$), and $v$ is not less than the larger one ($48\ge 24$).
6. Answer: $D(16, 24)=8$ and $v(16, 24)=48$.

### Example 2: prime factors and fractions

a) Find $D(72, 108)$ and $v(72, 108)$. b) Simplify $\dfrac{72}{108}$. c) Work out $\dfrac{5}{72}+\dfrac{7}{108}$.

**Podatki:** the numbers $72$ and $108$, the fractions $\dfrac{5}{72}$ and $\dfrac{7}{108}$
**Iščemo:** $D$, $v$, the simplified fraction and the sum

:::formula
$D$: common prime factors with the smaller power; $v$: all the prime factors with the larger power
:::

**Rešitev:**

1. Factorisation: $72=2^3\cdot 3^2$ (because $8\cdot 9=72$) and $108=2^2\cdot 3^3$ (because $4\cdot 27=108$).
2. $D$ takes the smaller powers: $D(72, 108)=2^2\cdot 3^2=4\cdot 9=36$.
3. $v$ takes the larger powers: $v(72, 108)=2^3\cdot 3^3=8\cdot 27=216$.
4. Check: $72:36=2$, $108:36=3$, $216:72=3$, $216:108=2$, all with no remainder.
5. b) We divide by $D=36$ to get to the end in a single step: $\dfrac{72}{108}=\dfrac{72:36}{108:36}=\dfrac{2}{3}$.
6. c) The lowest common denominator is $v=216$. We write equivalent fractions: $\dfrac{5}{72}=\dfrac{15}{216}$ (because $216:72=3$) and $\dfrac{7}{108}=\dfrac{14}{216}$ (because $216:108=2$).
7. We add the numerators: $\dfrac{15}{216}+\dfrac{14}{216}=\dfrac{29}{216}$. We cannot simplify, because $29$ is a prime number and does not divide $216$.
8. Answer: $D=36$, $v=216$, $\dfrac{72}{108}=\dfrac{2}{3}$, the sum is $\dfrac{29}{216}$.

### Example 3: saplings by a stream

A forester has $48$ beech saplings and $60$ spruce saplings. He wants to plant them by a stream in as many identical clusters as possible, with the same number of beeches and the same number of spruces in each. He has to use all the saplings. How many clusters does he make and what is in each one?

**Podatki:** $48$ beeches, $60$ spruces, as many identical clusters as possible, no sapling left over
**Iščemo:** the number of clusters and what one cluster contains

:::formula
number of clusters $=D(48, 60)$
:::

**Rešitev:**

1. We are dividing into equal parts and want as many parts as possible, so this is the highest common factor.
2. Factorisation: $48=2^4\cdot 3$, $60=2^2\cdot 3\cdot 5$.
3. The smaller powers of the common prime factors are $2^2$ and $3$; there is no five in $48$, so we do not take it. $D(48, 60)=2^2\cdot 3=12$.
4. In each cluster there are $48:12=4$ beeches and $60:12=5$ spruces.
5. Check: $12\cdot 4=48$ and $12\cdot 5=60$.
6. Answer: the forester makes $12$ clusters, with $4$ beeches and $5$ spruces in each.

### Example 4: your turn – weather stations

A weather station in a valley sends data every $15$ minutes, a station on a hill every $20$ minutes. At 6.00 they sent data at the same time. At what time do they next send data at the same time?

**Podatki:** valley every $15$ min, hill every $20$ min, together at 6.00
**Iščemo:** the next time when they send at the same time

:::formula
time until the next joint sending $=v(15, 20)$
:::

**Rešitev:**

1. The two events repeat and we are waiting for them to happen at the same time again, so we are looking for $v$.
2. Factorisation: $15=3\cdot 5$ and $20=2^2\cdot 5$.
3. Take all the prime factors with the larger power, work out $v$ and add the time to 6.00.

:::premisli
What is $v(15, 20)$, and at what time do the stations next send at the same time?
---
$v(15, 20)=2^2\cdot 3\cdot 5=60$. In $60$ minutes, so at 7.00. Check: $60:15=4$ and $60:20=3$.
:::

## Pogoste napake

- **Mixing up $D$ and $v$.** For $D(12, 18)$ a pupil writes $36$, because “highest” suggests a large number. But a factor cannot be greater than the number it divides. Correction: $D(a, b)$ is at most as large as the smaller number, $v(a, b)$ at least as large as the larger one.
- **The wrong choice of prime factors.** For $v(12, 30)$ a pupil takes only the common prime factors and gets $2\cdot 3=6$. This is the procedure for $D$; the number $6$ is not even a multiple of $12$. Correction: for $v$ you take all the prime factors with the larger power, $2^2\cdot 3\cdot 5=60$.
- **The first common factor you find.** A pupil notices that $6$ divides both $24$ and $36$, and stops. A fraction simplified by $6$ has to be simplified once more. Correction: go through all the common factors or use prime factors; $D(24, 36)=12$.
- **“The product is always the lowest common multiple.”** The product is indeed a common multiple, but it is the lowest only for coprime numbers. For $4$ and $6$ we have $4\cdot 6=24$, but $v(4, 6)$ is $12$. Correction: first check whether the numbers have common prime factors.
- **The wrong concept in a word problem.** For the bunches a pupil works out $v$, because “there are two numbers in the problem”. Correction: you are dividing into equal parts, so $D$; you are waiting for the next joint event, so $v$.

## Povzetek

- $D(a, b)$ is the largest number that divides both $a$ and $b$. $v(a, b)$ is the smallest number that is a multiple of both.
- With prime factors: $D$ takes the common prime factors with the smaller exponent, $v$ takes all the prime factors with the larger exponent.
- Two numbers are coprime if $D(a, b) = 1$.
- We simplify a fraction completely by dividing the numerator and the denominator by their $D$.
- The lowest common denominator for adding and subtracting (completely simplified) fractions is the $v$ of the denominators.
- Word problems: “equal groups, as large as possible” means $D$, “at the same time again” means $v$.

## Drugače: Na sliki

Imagine a rectangle $18\,\text{cm}$ long and $12\,\text{cm}$ wide. You want to cover it with square tiles without gaps and without cutting. The side of a tile must divide both $18$ and $12$, so it must be a common factor. The largest possible tile has the side $D(12, 18) = 6\,\text{cm}$. You need $18 : 6 = 3$ tiles in a row and $12 : 6 = 2$ rows, $6$ tiles altogether.

For the lowest common multiple, imagine two rows of tiles along a straight line. The tiles in one are $12\,\text{cm}$ long, in the other $18\,\text{cm}$. You lay both rows from the same starting line. The joints between the tiles first line up at $36\,\text{cm}$, so $v(12, 18) = 36$. Up to there you need $3$ tiles of the first kind ($3 \cdot 12 = 36$) and $2$ tiles of the second kind ($2 \cdot 18 = 36$).

## Drugače: Bolj natančno

**The relation between $D$ and $v$.** For any natural numbers $a$ and $b$

$$D(a, b) \cdot v(a, b) = a \cdot b.$$

Why? For each prime factor one number has the exponent $m$ and the other $n$. For $D$ we take the smaller, for $v$ the larger, so $\min(m, n) + \max(m, n) = m + n$. The exponents in the product $D \cdot v$ are therefore the same as in the product $a \cdot b$.

Check: $D(12, 18) \cdot v(12, 18) = 6 \cdot 36 = 216 = 12 \cdot 18$. ✓

A useful trick follows from this: if you know $D$, you can get $v = \dfrac{a \cdot b}{D}$. For coprime numbers ($D = 1$) we have $v(a, b) = a \cdot b$. For example $v(8, 15) = 120$.

**Why is the $v$ of the denominators enough when adding fractions?** When the fractions are completely simplified, the common denominator must be a multiple of both denominators so that we can write equivalent fractions with the same denominator. The smallest such denominator is by definition $v$. Calculating with the lowest denominator means smaller numbers and less simplifying at the end.

## Preveri se

? Which statement is correct?
- $D(a, b)$ can be greater than both numbers.
~ A factor cannot be greater than the number it divides. $D(a, b)$ is at most as large as the smaller number.
+ $v(a, b)$ is at least as large as the larger of the two numbers.
- Coprime numbers are always prime numbers.
~ They are coprime when $D(a, b)=1$. The numbers $8$ and $15$ are coprime, but neither is a prime number.
> Every multiple of a number is equal to the number or greater than it, so $v(a, b)$ is not less than the larger number. E.g. $v(4, 6)=12$.

? What is $D(24, 36)$?
- $6$
~ $6$ does divide both numbers, but it is not the highest common factor: $12$ divides both too.
+ $12$
- $72$
~ That is $v(24, 36)$: you took the larger powers. For $D$ you take the smaller ones.
> $24=2^3\cdot 3$ and $36=2^2\cdot 3^2$. The smaller powers: $D(24, 36)=2^2\cdot 3=12$.

? Jaka worked out: $12=2^2\cdot 3$, $30=2\cdot 3\cdot 5$, so $v(12, 30)=2\cdot 3=6$. Where is the mistake?
- He factorised $30$ incorrectly.
~ The factorisation is correct, $2\cdot 3\cdot 5=30$. The mistake is in the choice of prime factors.
+ He worked out $D$ instead of $v$; the correct answer is $v(12, 30)=2^2\cdot 3\cdot 5=60$.
- The correct result is $12\cdot 30=360$.
~ $360$ is a common multiple, but not the lowest: $60$ is already divisible by $12$ and by $30$.
> For $v$ you take all the prime factors with the larger power. The result $6$ is less than $12$, which is not possible for $v$.

? Which is greater: $v(4, 6)$ or $v(4, 5)$?
- $v(4, 6)$, because $6$ is greater than $5$.
~ A larger number does not necessarily mean a larger $v$. The numbers $4$ and $6$ have the common prime factor $2$, so their $v$ is less than the product.
- They are equal.
~ $v(4, 6)=12$ and $v(4, 5)=20$, so they are not equal.
+ $v(4, 5)$
> $4$ and $5$ are coprime, so $v(4, 5)=4\cdot 5=20$. For $4=2^2$ and $6=2\cdot 3$ we have $v(4, 6)=2^2\cdot 3=12$.

? A gardener has $36$ tulips and $54$ daffodils. She uses them all to make as many identical bunches as possible, with no flower left over. How many bunches does she make?
- $6$
~ $6$ is a common factor, but not the highest. She can make more bunches.
+ $18$
- $108$
~ That is $v(36, 54)$. There cannot be more bunches than tulips; you are dividing into equal parts, so you are looking for $D$.
> $36=2^2\cdot 3^2$, $54=2\cdot 3^3$, $D(36, 54)=2\cdot 3^2=18$. In each bunch there are $2$ tulips and $3$ daffodils.

:::simboli
D | highest common factor (HCF) | | | D(a, b); D(a) is the set of divisors of the number a
v | lowest common multiple (LCM) | | | D(a, b) · v(a, b) = a · b
a, b | natural numbers | |
d | divisor of a number | | | a divided by d leaves no remainder
:::
