---
izvirnik: ed693455437d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You have an app on your phone that beeps when a satellite passes over your town. Satellite A passes over every $90$ minutes, satellite B every $120$ minutes. At $20.00$ both beep at the same time. When will they beep together again?

This is a problem about the **lowest common multiple**, which you know from school. In a competition, though, the numbers are not so friendly. When will two planets that orbit a star in $84$ and $90$ days be aligned again? How many divisors does $360$ have? What is the smallest number with exactly $12$ divisors? By listing you would need half an hour, but with **prime factorisation** two minutes. This lesson shows how.

## Razlaga

**The old way: listing.** For the satellites we write down the multiples of both numbers:

- $90$: $90, 180, 270, 360, \dots$
- $120$: $120, 240, 360, \dots$

The first common one is $360$. The satellites will beep together again after $360$ minutes, that is after $6$ hours, at $2.00$ in the morning. For small numbers this way is perfectly good.

For the planets with $84$ and $90$ days, however, we would have to list $15$ multiples of the number $84$ before we got to a common one. With four-digit numbers listing is out of the question. We need a way that does not grow with the number.

**The new way: factorisation.** A **prime number** is a natural number with exactly two divisors, $1$ and itself: $2, 3, 5, 7, 11, 13, \dots$ The number $1$ has only one divisor, so it is **not** a prime number. Every natural number greater than $1$ can be written as a product of primes in only one way (the order does not count). We call this **prime factorisation**:

- $90 = 2 \cdot 45 = 2 \cdot 3 \cdot 15 = 2 \cdot 3^2 \cdot 5$
- $120 = 2 \cdot 60 = 2^2 \cdot 30 = 2^3 \cdot 3 \cdot 5$

In the simulation below, “Prime factorisation”, factorise $360$ several times with the button “Factorise differently”. The tree is different every time, but in the end the prime factors are always the same: $2^3 \cdot 3^2 \cdot 5$.

**The first difference: D and v without listing.** We write $D(a, b)$ for the highest common factor (HCF) and $v(a, b)$ for the lowest common multiple (LCM) of the numbers $a$ and $b$. We put the factorisations of the two numbers one below the other. For every prime factor we compare the powers:

| | $2$ | $3$ | $5$ |
|---|---|---|---|
| $90$ | $2^1$ | $3^2$ | $5^1$ |
| $120$ | $2^3$ | $3^1$ | $5^1$ |
| $D$: smaller power | $2^1$ | $3^1$ | $5^1$ |
| $v$: larger power | $2^3$ | $3^2$ | $5^1$ |

A common factor can contain only as many twos as **both** numbers have, so we take the smaller power: $D(90, 120) = 2 \cdot 3 \cdot 5 = 30$. A common multiple must contain enough twos for **each** of the numbers, so we take the larger one: $v(90, 120) = 2^3 \cdot 3^2 \cdot 5 = 360$. The same result as by listing, except that we went straight to the goal.

The table shows you something else: for every prime factor one power goes into $D$ and the other into $v$. That is why $D \cdot v = a \cdot b$. Indeed: $30 \cdot 360 = 10800$ and $90 \cdot 120 = 10800$. If two numbers have no common prime factors, we call them **coprime**. Then $D = 1$ and $v = a \cdot b$.

**The second difference: the number of divisors.** The old way is to look for pairs. The divisors of the number $36$ come in pairs whose product is $36$: $1 \cdot 36$, $2 \cdot 18$, $3 \cdot 12$, $4 \cdot 9$ and $6 \cdot 6$. Each pair is a rectangle made of $36$ small squares. There are $9$ divisors.

:::premisli
Why does $36$ have an odd number of divisors, while $35$ has an even number? Predict before you go on.
---
Divisors come in pairs that multiply to give the number. For $36$ one of the pairs is $6 \cdot 6$, which gives only one divisor, so the number of divisors is odd. For $35$ ($1 \cdot 35$, $5 \cdot 7$) all the pairs consist of two different numbers. Exactly the perfect squares have an odd number of divisors.
:::

In the simulation below, “Divisors as rectangles”, set the number to $36$ and then to $35$. Notice that a square appears among the rectangles for $36$, but not for $35$.

The new way uses the factorisation. Let us take $72 = 2^3 \cdot 3^2$. Every divisor has the form $2^i \cdot 3^j$, where $i$ is one of the numbers $0, 1, 2, 3$ and $j$ is one of the numbers $0, 1, 2$. We arrange them in a table:

| | $3^0$ | $3^1$ | $3^2$ |
|---|---|---|---|
| $2^0$ | $1$ | $3$ | $9$ |
| $2^1$ | $2$ | $6$ | $18$ |
| $2^2$ | $4$ | $12$ | $36$ |
| $2^3$ | $8$ | $24$ | $72$ |

There are $4$ rows, because the prime factor 2 has the exponent $3$ and we also count the exponent $0$. There are $3$ columns. The number of divisors is $4 \cdot 3 = 12$. In general: if $n = p^a \cdot q^b \cdot r^c$, then $n$ has exactly $(a + 1)(b + 1)(c + 1)$ divisors.

:::premisli
Which number has more divisors: $128 = 2^7$ or $210 = 2 \cdot 3 \cdot 5 \cdot 7$? Predict, then count with the formula.
---
The number $210$ has more. The number $128$ has $7 + 1 = 8$ divisors, while $210$ has $2 \cdot 2 \cdot 2 \cdot 2 = 16$. Many different prime factors bring more divisors than a single large power.
:::

**The third difference: is a number prime.** The old way would be to divide by all the smaller numbers. But divisors come in pairs, and in every pair the smaller divisor is at most $\sqrt{n}$. So it is enough to try the primes up to $\sqrt{n}$. For $91$ we have $\sqrt{91} \approx 9.5$, so we try $2$, $3$, $5$ and $7$. Since $91 = 7 \cdot 13$, the number $91$ is not prime, although at first sight it looks like one.

## Rešeni primeri

### Example 1 (easier): parts of a circle on a star chart

An astronomer is making a rotating star chart. She wants to divide the edge of the chart, a full angle of $360°$, into equal parts that measure whole degrees. A single part of $360°$ also counts. How many possibilities does she have?

**Podatki:** full angle $360°$, the parts are equal and measure whole degrees
**Iščemo:** the number of possible divisions, that is the number of divisors of the number $360$

:::formula
If $n = p^a \cdot q^b \cdot r^c$, then $n$ has exactly $(a + 1)(b + 1)(c + 1)$ divisors.
:::

**Rešitev:**

1. The number of parts must divide $360$, otherwise a part does not measure whole degrees. So we are looking for the number of divisors.
2. Factorisation: $360 = 2^3 \cdot 3^2 \cdot 5$.
3. For every prime factor we add $1$, because the exponent in a divisor can also be $0$: $(3 + 1)(2 + 1)(1 + 1) = 24$.
4. Answer: the astronomer has $24$ possibilities, from one part of $360°$ to $360$ parts of $1°$.

### Example 2: the alignment of planets

Two planets orbit a star in the same direction. The first completes one orbit in $84$ days, the second in $90$ days. Today both are on the same line with the star, on the same side. After how many days will they be like this again for the first time? What is $D(84, 90)$?

**Podatki:** orbital period of the first planet $84$ days, of the second $90$ days, they orbit in the same direction, today they are aligned
**Iščemo:** $v(84, 90)$ in days and $D(84, 90)$

:::formula
$D$: every common prime factor with the smaller power. $v$: every prime factor with the larger power. Check: $D \cdot v = a \cdot b$.
:::

**Rešitev:**

1. The factorisations: $84 = 2^2 \cdot 3 \cdot 7$ and $90 = 2 \cdot 3^2 \cdot 5$.
2. $D$ takes only the common prime factors $2$ and $3$ with the smaller powers: $D = 2 \cdot 3 = 6$.
3. $v$ takes all the prime factors with the larger powers: $v = 2^2 \cdot 3^2 \cdot 5 \cdot 7 = 1260$.
4. Check: $6 \cdot 1260 = 7560$ and $84 \cdot 90 = 7560$. They match.
5. By then the first planet makes $1260 : 84 = 15$ orbits, the second $1260 : 90 = 14$.
6. Answer: the planets will be aligned again after $1260$ days. We also have $D(84, 90) = 6$.

### Example 3 (harder): a crew with twelve arrangements

The commander of a space station wants a crew that she can divide into teams of equal size in exactly $12$ ways. One team with everybody and teams of one person each also count. What is the smallest number of people the crew must have?

**Podatki:** the number of people has exactly $12$ divisors, we are looking for the smallest such number
**Iščemo:** the smallest natural number with exactly $12$ divisors

:::formula
The number of divisors is $(a + 1)(b + 1)(c + 1)\cdots$. We give the larger exponents to the smaller primes.
:::

**Rešitev:**

1. We turn the formula round: we write $12$ as a product of factors greater than $1$. The possibilities are $12$, $6 \cdot 2$, $4 \cdot 3$ and $3 \cdot 2 \cdot 2$.
2. Each factor is an exponent plus $1$. To make the number as small as possible, the smallest prime $2$ gets the largest exponent, $3$ the next one, and so on.
3. $12$: exponent $11$, number $2^{11} = 2048$.
4. $6 \cdot 2$: exponents $5$ and $1$, number $2^5 \cdot 3 = 96$.
5. $4 \cdot 3$: exponents $3$ and $2$, number $2^3 \cdot 3^2 = 72$.
6. $3 \cdot 2 \cdot 2$: exponents $2$, $1$, $1$, number $2^2 \cdot 3 \cdot 5 = 60$.
7. The smallest of them is $60$. Check: $(2 + 1)(1 + 1)(1 + 1) = 12$.
8. Answer: the crew must have at least $60$ people.

### Example 4: your turn

For two different natural numbers $a$ and $b$ we have $D(a, b) = 12$ and $v(a, b) = 72$. Neither of them is equal to $12$ or $72$. Which numbers are they?

**Podatki:** $D(a, b) = 12$, $v(a, b) = 72$, $a \ne b$, $a$ and $b$ are not $12$ or $72$
**Iščemo:** the numbers $a$ and $b$

:::formula
$D$ has the smaller and $v$ the larger power of every prime factor. For every prime factor one number has the power from $D$ and the other the power from $v$.
:::

**Rešitev:**

1. The factorisations: $12 = 2^2 \cdot 3$ and $72 = 2^3 \cdot 3^2$.
2. For the prime two, one number has $2^2$ and the other $2^3$. For the prime three, one number has $3^1$ and the other $3^2$.
3. If the same number has both smaller powers, we get the pair $12$ and $72$, which the problem rules out. Put together the other pair yourself.

:::premisli
Which are the numbers $a$ and $b$?
---
One number gets $2^2$ and $3^2$, the other $2^3$ and $3^1$: they are $36$ and $24$. Check: $D(24, 36) = 12$, $v(24, 36) = 72$ and $24 \cdot 36 = 12 \cdot 72$.
:::

## Pogoste napake

- **The forgotten $+1$.** “$72 = 2^3 \cdot 3^2$, so it has $3 \cdot 2 = 6$ divisors.” The exponent in a divisor can also be $0$ (the divisor $1$ contains no twos), so the exponent of the prime factor 2 has $4$ possibilities, not $3$. Correct: $4 \cdot 3 = 12$.
- **Adding instead of multiplying.** “$(3 + 1) + (2 + 1) = 7$ divisors.” Every possibility for the two can be combined with every possibility for the three, so this is a table with $4$ rows and $3$ columns, not a line of $7$ cells.
- **Counting $1$ as a prime.** Anyone who counts $1$ as a prime gets the factorisation “$12 = 1 \cdot 2^2 \cdot 3$” and adds an extra factor when counting the divisors. The number $1$ has a single divisor, so it is not prime and we do not write it in the factorisation.
- **“$v$ is always the product.”** “$v(84, 90) = 84 \cdot 90 = 7560$.” This is a common multiple, but not the lowest one. The product is equal to $v$ only for coprime numbers. Otherwise $v = \dfrac{a \cdot b}{D}$, in our case $1260$.
- **Trying only $2$, $3$ and $5$.** “$91$ is not even, its digit sum is $10$, it does not end in $5$, so it is prime.” You must try all the primes up to $\sqrt{91}$, so $7$ too, and indeed $91 = 7 \cdot 13$.

## Povzetek

- A prime number has exactly two divisors. $1$ is not a prime. Every number greater than $1$ has only one prime factorisation.
- $D$: common prime factors with the smaller power. $v$: all prime factors with the larger power. We have $D \cdot v = a \cdot b$; for coprime numbers $D = 1$ and $v = a \cdot b$.
- If $n = p^a \cdot q^b \cdot r^c$, then $n$ has exactly $(a + 1)(b + 1)(c + 1)$ divisors.
- Divisors come in pairs with the product $n$; only perfect squares have an odd number of divisors.
- Is $n$ a prime: try the primes up to $\sqrt{n}$.
- The smallest number with a given number of divisors: split the number of divisors into factors and give the largest exponent to the prime $2$.

## Drugače: Na sliki

Picture a factorisation as a bag of beads, with one prime written on each bead:

- $90$: beads $2$, $3$, $3$, $5$
- $120$: beads $2$, $2$, $2$, $3$, $5$

Draw two overlapping circles. Into the overlap you put the beads that both bags have: $2$, $3$ and $5$. On the left $3$ is left over, on the right $2$ and $2$.

- **The overlap** is $D$: $2 \cdot 3 \cdot 5 = 30$.
- **All the beads in the picture** (the overlap and both left-over parts) are $v$: $2 \cdot 3 \cdot 5 \cdot 3 \cdot 2 \cdot 2 = 360$.

The number of divisors you can see as rectangles. From $n$ identical small squares make all the rectangles you can (turning one round does not count). Each rectangle brings two divisors, the length and the width. Only a square brings one.

## Drugače: Iz vsakdanjega življenja

- **Bus and train.** A bus leaves the station every $12$ minutes, a train every $18$ minutes, and at $7.00$ they leave together. They leave together again after $v(12, 18) = 36$ minutes. The factorisations $2^2 \cdot 3$ and $2 \cdot 3^2$ give the answer without listing.
- **Cutting ribbon.** You have a ribbon $90\,\text{cm}$ long and a ribbon $120\,\text{cm}$ long. You cut both into pieces of equal length with nothing left over. The longest possible piece is $D(90, 120) = 30\,\text{cm}$ long.
- **A class photograph.** The students stand in a rectangle. If there are $24$ students in the class ($2^3 \cdot 3$, so $4 \cdot 2 = 8$ divisors), there are $4$ rectangular arrangements: $1 \times 24$, $2 \times 12$, $3 \times 8$, $4 \times 6$. With $23$ students (a prime) only one long row is left.

## Preveri se

? We make rectangles from $20$ identical small squares; turning one round does not count. Which list is complete?
- $2 \times 10$, $4 \times 5$
~ The rectangle $1 \times 20$ is missing. $1$ and $20$ are also divisors of the number $20$.
+ $1 \times 20$, $2 \times 10$, $4 \times 5$
- $1 \times 20$, $2 \times 10$
~ $4 \times 5$ is missing. For $20 = 2^2 \cdot 5$ the exponent of the two can also be $2$, not only $0$ or $1$.
> The number $20 = 2^2 \cdot 5$ has $3 \cdot 2 = 6$ divisors, which form $3$ pairs: $1 \cdot 20$, $2 \cdot 10$ and $4 \cdot 5$. Each pair is one rectangle.

? You are checking whether $221$ is a prime. Up to which prime do you have to try?
- Up to $110$, because that is about half of the number $221$.
~ This is too much work. If $221$ had a divisor greater than $\sqrt{221}$, its partner would be smaller than $\sqrt{221}$ and you would have found it already.
+ Up to $13$, because $\sqrt{221}$ is between $14$ and $15$.
- Only up to $5$, because we know the rules for $2$, $3$ and $5$.
~ The divisibility rules are handy, but they are not enough. In fact $221 = 13 \cdot 17$.
> Since $14^2 = 196$ and $15^2 = 225$, the root $\sqrt{221}$ is between $14$ and $15$. You have to try the primes up to $13$. At $13$ you find $221 = 13 \cdot 17$.

? Why does the number $49$ have an odd number of divisors?
- Because $49$ is an odd number.
~ It does not matter that the number is odd: $15$ is odd but has $4$ divisors ($1$, $3$, $5$, $15$).
- Because $7$ is a prime.
~ $35 = 5 \cdot 7$ also has only prime factors, yet it has $4$ divisors. What decides is whether the number is a square.
+ Because $49 = 7 \cdot 7$, and the pair $7 \cdot 7$ brings only one divisor.
> Divisors come in pairs with the product $49$: $1 \cdot 49$ and $7 \cdot 7$. The second pair brings only $7$, so the divisors are $1$, $7$ and $49$. Exactly the perfect squares have an odd number of divisors.

? A number has the factorisation $2^a \cdot 3$ and exactly $8$ divisors. Which number is it?
- $48$
~ For $48 = 2^4 \cdot 3$ the number of divisors is $(4 + 1)(1 + 1) = 10$. You forgot to add $1$ for the two.
- $96$
~ You get this if you add with the exponents: $(5 + 1) + (1 + 1) = 8$. The correct way is to multiply; $96$ has $12$ divisors.
+ $24$
> We have $(a + 1)(1 + 1) = 8$, so $a + 1 = 4$ and $a = 3$. The number is $2^3 \cdot 3 = 24$, and its divisors are $1, 2, 3, 4, 6, 8, 12, 24$.

? In a model of a space station two gear wheels with $12$ and $18$ teeth touch. After how many turns of the smaller wheel do the same two teeth touch again for the first time?
- After $2$ turns
~ $2$ turns are made by the larger wheel. The smaller one has to turn more times.
+ After $3$ turns
- After $6$ turns
~ $6$ is $D(12, 18)$. Here, however, we are looking for the first common number of teeth that go past, so $v$.
- After $18$ turns
~ You took the product $12 \cdot 18 = 216$ as the common multiple. The numbers are not coprime, so $v$ is smaller.
> $v(12, 18) = 36$ teeth must go past the point of contact. The smaller wheel turns $36 : 12 = 3$ times and the larger one $36 : 18 = 2$ times.

:::simboli
n | a natural number | n = p^a \cdot q^b \cdot r^c | |
p, q, r | different primes (the prime factors of the number n) | | |
a, b, c | the exponents of the prime factors | | | for D and v, a and b are the given natural numbers
D | the highest common factor (HCF) | | |
v | the lowest common multiple (LCM) | | | D · v = a · b
:::
