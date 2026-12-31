---
izvirnik: b4f71b2b43cf
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A drummer repeats a pattern $12$ beats long, and a bass player a pattern $18$ beats long. Both start on the first beat. When do they start their patterns together again? After $36$ beats, because $36$ is the smallest number that is a multiple of both lengths.

Elsewhere two strings sound with the frequencies $440\,\mathrm{Hz}$ and $660\,\mathrm{Hz}$. The combined sound repeats with the frequency $220\,\mathrm{Hz}$: this is the largest number that divides both frequencies ($440 = 2 \cdot 220$, $660 = 3 \cdot 220$). The ear often hears this tone as the fundamental, although no string is playing it.

Rhythm and pitch seem to be different things. In the first situation we are looking for the lowest common multiple, in the second for the highest common factor. Both questions are about divisibility. In competitions this idea hides in problems about fractions, equations with integers and remainders. The main tools are the Euclidean algorithm and Bézout's identity.

## Razlaga

**1. Notation.** An integer $a$ **divides** an integer $b$ (we write $a \mid b$) if $b = k \cdot a$ for some integer $k$. So $7 \mid 21$, but not $7 \mid 20$.

The **highest common factor** (HCF) $D(a, b)$ is the largest natural number that divides $a$ and $b$. The **lowest common multiple** (LCM) $v(a, b)$ is the smallest natural number that is divisible by $a$ and $b$. Two numbers are **coprime** if $D(a, b) = 1$.

The first useful property: if $d \mid a$ and $d \mid b$, then $d$ also divides every number of the form $ax + by$ with integers $x$ and $y$. The reason: $a = d \cdot k$ and $b = d \cdot l$ for some integers $k$ and $l$, so $ax + by = d(kx + ly)$.

**2. One example all the way through.** Let us find $D(1071, 462)$ without factorising the numbers into primes. We divide with a remainder:

$$1071 = 2 \cdot 462 + 147$$

Every common factor of $1071$ and $462$ also divides $147 = 1071 - 2 \cdot 462$. The reverse is true too: every common factor of $462$ and $147$ divides $1071 = 2 \cdot 462 + 147$. So the pair $(1071, 462)$ has exactly the same common factors as the pair $(462, 147)$, and therefore also the same $D$. The smaller pair is easier, so we repeat the procedure:

| dividend | divisor | quotient | remainder |
|---|---|---|---|
| $1071$ | $462$ | $2$ | $147$ |
| $462$ | $147$ | $3$ | $21$ |
| $147$ | $21$ | $7$ | $0$ |

When the remainder is $0$, we have $21 \mid 147$, so $D(147, 21) = 21$. Therefore $D(1071, 462) = 21$.

:::premisli
Can it happen that such a procedure never reaches the remainder $0$? Why?
---
No. Every remainder is smaller than its divisor, so the remainders strictly decrease ($147 > 21 > 0$). A strictly decreasing sequence of non-negative integers cannot be infinite, so after finitely many steps we reach the remainder $0$.
:::

**3. In general: the Euclidean algorithm.** For natural numbers $a \geq b$ we write $a = qb + r$, where $q$ is the **quotient** and $r$ the **remainder**, $0 \leq r < b$. The reasoning above proves

$$D(a, b) = D(b, r)$$

We replace the pair $(a, b)$ with the pair $(b, r)$ and repeat. The **last non-zero remainder** is $D(a, b)$. If the very first remainder is $0$, then $D(a, b) = b$.

In the simulation “Euclidean algorithm” below, set $a = 55$ and $b = 34$. The largest possible squares are cut off the rectangle $55 \times 34$ one after another: the number of equal squares is the quotient, and the side of the last squares is $D(a, b)$. Count the steps: almost all the quotients are $1$, so there are many steps even though the numbers are small.

**4. Back up the table: Bézout's identity.** From the second row we express the last non-zero remainder, and from the first the remainder $147$:

$$21 = 462 - 3 \cdot 147$$

$$147 = 1071 - 2 \cdot 462$$

We substitute the second into the first and collect like terms:

$$21 = 462 - 3 \cdot (1071 - 2 \cdot 462) = 7 \cdot 462 - 3 \cdot 1071$$

We have written the number $21$ as $1071x + 462y$ with the integers $x = -3$ and $y = 7$. The expression $ax + by$ is called an **integer linear combination** of the numbers $a$ and $b$.

**Bézout's identity.** For integers $a$ and $b$ that are not both $0$ there exist integers $x$ and $y$ such that

$$ax + by = D(a, b)$$

We find the numbers $x$ and $y$ with the Euclidean algorithm, read from the bottom up.

:::premisli
Are there integers $x$ and $y$ such that $1071x + 462y = 10$? And what about $1071x + 462y = 42$?
---
For $10$ no: by point 1 the left-hand side is always divisible by $21$, but $10$ is not. For $42$ yes: we multiply the equality $1071 \cdot (-3) + 462 \cdot 7 = 21$ by $2$ and get $x = -6$, $y = 14$.
:::

**5. Properties that we use in competitions.**

- The integer linear combinations of the numbers $a$ and $b$ are exactly the multiples of the number $D(a, b)$. The equation $ax + by = c$ has integer solutions exactly when $D(a, b) \mid c$.
- Every common factor of the numbers $a$ and $b$ divides $D(a, b)$. It is not merely less than or equal to it, it divides it.
- For a natural number $k$ we have $D(ka, kb) = k \cdot D(a, b)$. The numbers $\frac{a}{D(a, b)}$ and $\frac{b}{D(a, b)}$ are coprime.
- **Euclid's lemma:** if $a \mid bc$ and $D(a, b) = 1$, then $a \mid c$. We multiply the equality $ax + by = 1$ by $c$: $c = acx + bcy$. The first term is clearly divisible by $a$, and the second because $a \mid bc$.
- For natural numbers $a$ and $b$ we have $D(a, b) \cdot v(a, b) = a \cdot b$. This gives us $v$ without factorising.

## Rešeni primeri

### Example 1 (easier): two rhythms

A drummer hits the bass drum every $18$ beats, and a percussionist the cymbal every $24$ beats. Both hit on beat $0$. On which beat do they next hit together? How many times do they hit together in the beats from $1$ to $360$?

**Podatki:** the drummer's interval is $18$ beats, the percussionist's interval $24$ beats, a common start on beat $0$, we observe the beats from $1$ to $360$
**Iščemo:** the first common beat and the number of common hits

:::formula
$D(a, b) \cdot v(a, b) = a \cdot b$, and $D$ with the Euclidean algorithm.
:::

**Rešitev:**

1. Euclidean algorithm: $24 = 1 \cdot 18 + 6$ and $18 = 3 \cdot 6 + 0$, so $D(18, 24) = 6$.
2. The common beats are common multiples of the two intervals. The lowest is $v(18, 24) = \dfrac{18 \cdot 24}{6} = 72$.
3. The common hits are on the beats $72, 144, 216, 288, 360$. There are $\dfrac{360}{72} = 5$ of them.
4. Answer: they next hit together on beat $72$, and five times in the beats from $1$ to $360$.

### Example 2: Bézout coefficients

Find $D(252, 198)$ and integers $x$, $y$ such that $252x + 198y = D(252, 198)$.

**Podatki:** $a = 252$, $b = 198$
**Iščemo:** $D(252, 198)$ and the integers $x$ and $y$

:::formula
$a = qb + r$, $D(a, b) = D(b, r)$, then substituting the remainders from the bottom up.
:::

**Rešitev:**

1. $252 = 1 \cdot 198 + 54$
2. $198 = 3 \cdot 54 + 36$
3. $54 = 1 \cdot 36 + 18$
4. $36 = 2 \cdot 18 + 0$, so $D(252, 198) = 18$ (the last non-zero remainder).
5. From step 3: $18 = 54 - 36$. From step 2 we substitute $36 = 198 - 3 \cdot 54$, so that only $54$ and $198$ remain: $18 = 4 \cdot 54 - 198$.
6. From step 1 we substitute $54 = 252 - 198$: $18 = 4 \cdot 252 - 5 \cdot 198$.
7. Check: $4 \cdot 252 - 5 \cdot 198 = 1008 - 990 = 18$.
8. Answer: $D(252, 198) = 18$, for example $x = 4$ and $y = -5$.

### Example 3 (harder): a piece made of phrases

A composer puts together a piece using only phrases of $7$ beats and phrases of $12$ beats. The piece must last exactly $100$ beats. How many phrases of each kind does he use?

**Podatki:** phrase A has $7$ beats, phrase B has $12$ beats, $100$ beats altogether, the numbers of phrases are non-negative integers
**Iščemo:** the number of phrases A ($x$) and phrases B ($y$)

:::formula
$7x + 12y = 100$; first Bézout for $7$ and $12$, then all the solutions $x = x_0 + 12t$, $y = y_0 - 7t$.
:::

**Rešitev:**

1. Euclidean algorithm: $12 = 1 \cdot 7 + 5$, $7 = 1 \cdot 5 + 2$, $5 = 2 \cdot 2 + 1$. So $D(7, 12) = 1$ and $1 \mid 100$, which means that solutions exist.
2. Backwards: $1 = 5 - 2 \cdot 2 = 5 - 2 \cdot (7 - 5) = 3 \cdot 5 - 2 \cdot 7 = 3 \cdot (12 - 7) - 2 \cdot 7$, so $7 \cdot (-5) + 12 \cdot 3 = 1$.
3. We multiply by $100$: $7 \cdot (-500) + 12 \cdot 300 = 100$. This is one integer solution, but it makes no sense because $x$ is negative.
4. If we increase $x$ by $12$ and decrease $y$ by $7$, the sum does not change ($7 \cdot 12 = 12 \cdot 7$). So the solutions also include $x = -500 + 12t$, $y = 300 - 7t$ for every integer $t$. There are no others: if we subtract $7 \cdot (-500) + 12 \cdot 300 = 100$ from $7x + 12y = 100$, we get $7(x + 500) = 12(300 - y)$; from this and $D(7, 12) = 1$ it follows by Euclid's lemma that $12 \mid x + 500$.
5. The conditions $x \geq 0$ and $y \geq 0$ give $t \geq \frac{500}{12} \approx 41.7$ and $t \leq \frac{300}{7} \approx 42.9$. The only integer $t$ is $42$.
6. $x = -500 + 12 \cdot 42 = 4$ and $y = 300 - 7 \cdot 42 = 6$. Check: $7 \cdot 4 + 12 \cdot 6 = 28 + 72 = 100$.
7. Answer: the composer uses $4$ phrases of $7$ beats and $6$ phrases of $12$ beats; there is no other possibility.

### Example 4: your turn

Prove that the fraction $\dfrac{5n + 3}{3n + 2}$ is in its lowest terms for every natural number $n$.

**Podatki:** numerator $5n + 3$, denominator $3n + 2$, $n$ is a natural number
**Iščemo:** a proof that $D(5n + 3, 3n + 2) = 1$

:::formula
If $d \mid a$ and $d \mid b$, then $d \mid ax + by$.
:::

**Rešitev:**

1. Let $d$ be a common factor of the numerator and the denominator. Then $d$ divides every linear combination of them.
2. We choose coefficients for which $n$ cancels out: we multiply the numerator by $3$ and the denominator by $5$.
3. Work out the combination yourself and draw a conclusion, then check:

:::premisli
What is $3(5n + 3) - 5(3n + 2)$, and what does this say about $d$?
---
$3(5n + 3) - 5(3n + 2) = 15n + 9 - 15n - 10 = -1$. So $d \mid -1$, and therefore $d = 1$. The numerator and the denominator are coprime, so the fraction is in its lowest terms.
:::

## Pogoste napake

- **D is the last remainder or the last quotient.** For $147 = 7 \cdot 21 + 0$ someone writes $D = 0$ or $D = 7$. The remainder $0$ only says that the algorithm has finished. $D$ is the last **non-zero** remainder, here $21$.
- **The Bézout coefficients are unique and positive.** From $7 \cdot (-5) + 12 \cdot 3 = 1$ we get infinitely many pairs: we increase $x$ by $12$ and decrease $y$ by $7$. For natural numbers $a$ and $b$ at least one coefficient is negative or $0$, otherwise we would have $ax + by \geq a + b > D(a, b)$.
- **“If $d \mid ab$, then $d \mid a$ or $d \mid b$.”** Among the numbers $d > 1$ this always holds only for primes. A counterexample: $6 \mid 4 \cdot 9$, but $6 \nmid 4$ and $6 \nmid 9$. Correctly: Euclid's lemma requires $D(d, a) = 1$.
- **$D \cdot v = $ the product for three numbers as well.** For $2$, $4$, $6$ we have $D = 2$ and $v = 12$, so $D \cdot v = 24$, but the product is $48$. In general the relation holds only for two numbers.
- **The equation $ax + by = c$ always has integer solutions.** For $6x + 9y = 10$ the left-hand side is always divisible by $3$, but the right-hand side is not. First check whether $D(a, b) \mid c$.

## Povzetek

- $a \mid b$ means $b = ka$ for an integer $k$. If $d$ divides $a$ and $b$, it also divides every $ax + by$.
- Euclidean algorithm: $a = qb + r$, $D(a, b) = D(b, r)$; the last non-zero remainder is $D(a, b)$ (if the very first remainder is $0$, then $D(a, b) = b$).
- Bézout: there exist integers $x$, $y$ with $ax + by = D(a, b)$; we find them by substituting the remainders from the bottom up.
- $ax + by = c$ has integer solutions exactly when $D(a, b) \mid c$; all the solutions: $x = x_0 + \frac{b}{d}t$, $y = y_0 - \frac{a}{d}t$, where $d = D(a, b)$.
- Euclid's lemma: $a \mid bc$ and $D(a, b) = 1$ give $a \mid c$. For two natural numbers $D \cdot v = a \cdot b$.

## Drugače: Z analogijo

On a keyboard there are $12$ semitones in an octave. Imagine that you may shift a melody only by a fifth ($7$ semitones) or by an octave ($12$ semitones), up or down. Can you raise a note by a single semitone?

Yes: $7$ fifths up and $4$ octaves down give $7 \cdot 7 - 12 \cdot 4 = 1$ semitone. This is Bézout's identity for $7$ and $12$, because $D(7, 12) = 1$. With fifths and octaves you can reach every note.

If you could shift only by a major third ($4$ semitones) and an octave, you would reach only the shifts $4x + 12y$, so only multiples of $D(4, 12) = 4$. From the note C you get only to E, G sharp and C again. Two “steps” reach exactly the multiples of their highest common factor.

## Drugače: Bolj natančno

**A proof of Bézout's identity without the algorithm.** Let $S$ be the set of all positive numbers of the form $ax + by$ with integers $x$, $y$. It is not empty (it contains $|a|$ or $|b|$), so it has a smallest element $s = ax_0 + by_0$.

We divide $a$ by $s$: $a = qs + r$, $0 \leq r < s$. Then $r = a(1 - qx_0) + b(-qy_0)$ is again of the form $ax + by$. If $r > 0$, it would be in $S$ and smaller than $s$, which is impossible. So $r = 0$ and $s \mid a$. In the same way $s \mid b$.

The number $s$ is a common factor, so $s \leq D(a, b)$. Because $D(a, b)$ divides $a$ and $b$, it also divides $s$, so $D(a, b) \leq s$. It follows that $s = D(a, b)$.

**All the solutions.** Let $d = D(a, b)$ and let $(x_0, y_0)$ be one solution of the equation $ax + by = c$. If $(x, y)$ is another, we subtract: $a(x - x_0) = -b(y - y_0)$. We divide by $d$; the numbers $\frac{a}{d}$ and $\frac{b}{d}$ are coprime, so by Euclid's lemma $\frac{b}{d} \mid x - x_0$. We get exactly the solutions $x = x_0 + \frac{b}{d}t$, $y = y_0 - \frac{a}{d}t$.

**More numbers.** $D(a, b, c) = D(D(a, b), c)$; Bézout's identity also holds for three numbers: $ax + by + cz = D(a, b, c)$.

## Preveri se

? Rhythms of lengths $4$ and $9$ beats are “coprime”, because $D(4, 9) = 1$. What does this mean?
- The numbers $4$ and $9$ are primes.
~ Neither of them is a prime. They are coprime because they have no common factor greater than $1$.
+ Their only common natural factor is $1$, so the rhythms coincide again only after $v(4, 9) = 36$ beats.
- After the start the rhythms never coincide again.
~ They do coincide, after $v(4, 9) = \frac{4 \cdot 9}{1} = 36$ beats. Being coprime only says that this happens as late as possible.
> $D(4, 9) = 1$, so $v(4, 9) = 4 \cdot 9 = 36$: the rhythms coincide only after the product of the two lengths.

? Put in order the steps for finding integers $x$, $y$ such that $ax + by = D(a, b)$.
1. We divide with a remainder $a = qb + r$ and repeat with the pair $(b, r)$ until the remainder is $0$.
2. The last non-zero remainder is $D(a, b)$ (if the very first remainder is $0$, it is $b$).
3. From the last equation but one we express $D(a, b)$ with the dividend and the divisor of that row.
4. We substitute the remainders from higher rows one after another until only $a$ and $b$ are left.
5. We check whether $ax + by$ really equals $D(a, b)$.
> The algorithm goes down to the remainder $0$, and we get the Bézout coefficients by going back up through the rows.

? We know that $D(a, b) = d$. What happens to the highest common factor if we multiply both numbers by $5$?
- It stays $d$.
~ The new numbers have the common factor $5d$, which is greater than $d$. The highest common factor increases.
- It becomes $25d$.
~ The factor $5$ is in both numbers, but it counts once in the common factor. The product $5a \cdot 5b$ would indeed increase $25$ times, but $D$ does not.
+ It becomes $5d$.
> $D(5a, 5b) = 5 \cdot D(a, b)$: all the remainders in the Euclidean algorithm are multiplied by $5$, including the last non-zero one.

? We cut a $10 \times 4$ rectangle into the largest possible squares, as the picture shows. Read off $D(10, 4)$.
:::risba skica
opis: A rectangle 10 wide and 4 high. On the left there are two 4 by 4 squares, on the right a 2 by 4 strip is left, which is cut into two 2 by 2 squares.
območje: 0; 0 .. 10; 4
enota: 28
pravokotnik: 0; 0 .. 4; 4 | modra
pravokotnik: 4; 0 .. 8; 4 | modra
pravokotnik: 8; 0 .. 10; 2 | oranžna
pravokotnik: 8; 2 .. 10; 4 | oranžna
napis: 2; 2 | 4 × 4 | sredina
napis: 6; 2 | 4 × 4 | sredina
napis: 9; 1 | 2 × 2 | sredina
napis: 9; 3 | 2 × 2 | sredina
:::
= 2
~ 4 | This is the side of the first squares ($10 = 2 \cdot 4 + 2$). The algorithm does not end there yet, because a strip of width $2$ is left.
~ 0 | The remainder $0$ says that the cutting is finished. $D$ is the side of the smallest squares.
> $10 = 2 \cdot 4 + 2$, $4 = 2 \cdot 2 + 0$. The smallest squares have side $2$, so $D(10, 4) = 2$.

? Two patterns repeat every $84$ and $120$ beats. After how many beats do they first start together again? Calculate $v(84, 120)$.
= 840
~ 10080 | This is the product $84 \cdot 120$. Because the numbers are not coprime, you have to divide it by $D(84, 120) = 12$.
~ 12 | This is $D(84, 120)$, the highest common factor. You are looking for the lowest common multiple.
> $120 = 1 \cdot 84 + 36$, $84 = 2 \cdot 36 + 12$, $36 = 3 \cdot 12$, so $D = 12$ and $v = \frac{84 \cdot 120}{12} = 840$.

<<RACUN
vrednost: lcm(12, 18) | 36
vrednost: gcd(440, 660) | 220
vrednost: gcd(1071, 462) | 21
vrednost: 7*462 - 3*1071 | 21
vrednost: 1071*(-6) + 462*14 | 42
vrednost: gcd(18, 24) | 6
vrednost: lcm(18, 24) | 72
vrednost: 360/72 | 5
vrednost: gcd(252, 198) | 18
vrednost: 4*252 - 5*198 | 18
vrednost: 7*(-5) + 12*3 | 1
vrednost: -500 + 12*42 | 4
vrednost: 300 - 7*42 | 6
vrednost: 7*4 + 12*6 | 100
enako: 3*(5*n + 3) - 5*(3*n + 2) | -1
vrednost: 7*7 - 12*4 | 1
vrednost: lcm(4, 9) | 36
vrednost: gcd(10, 4) | 2
vrednost: gcd(84, 120) | 12
vrednost: lcm(84, 120) | 840
>>

:::simboli
a, b | integers whose common factors we are looking for | | 
q | quotient in division with a remainder | | 
r | remainder in division with a remainder | r = a - qb | | $0 \leq r < b$
D | highest common factor | | | $D(a, b)$
v | lowest common multiple | v(a, b) = \frac{ab}{D(a, b)} | | for natural numbers $a$, $b$
x, y | integer coefficients of the linear combination | | 
x_0, y_0 | one known solution of the equation | | 
t | any integer (the parameter of the solutions) | | 
c | right-hand side of the equation $ax + by = c$ | | 
d | common factor of the numbers $a$ and $b$; in the formula for all the solutions the highest one, $d = D(a, b)$ | | 
k | integer by which we multiply (for example in $b = ka$) | | 
n | natural number in the fraction | | 
:::
