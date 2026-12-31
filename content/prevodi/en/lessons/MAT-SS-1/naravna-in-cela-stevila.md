---
izvirnik: 6c4c826177d8
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First a puzzle from nature. In the forests of North America there live cicadas that spend almost their whole life underground. One species comes to the surface exactly every $13$ years, another every $17$ years. In $2024$ both species appeared at the same time. In which year will they do so again? Try it before you read on.

If you counted in steps of $13$ and of $17$, you were looking for a common multiple. The solution, and the reason why prime numbers benefit the cicadas, are in the explanation.

You know divisibility, prime numbers, the highest common factor (HCF), written $D$, and the lowest common multiple (LCM), written $v$, from primary school, and the language of sets from the previous topic. Now we build up this knowledge more precisely, with division with remainder and the Euclidean algorithm, which finds $D$ quickly even for large numbers. You need divisibility when simplifying fractions, with repeating events and when paying online: encryption is based on the fact that the product of two large primes is very hard to factorise.

## Razlaga

**1. Natural numbers.** We write the set of natural numbers as $\mathbb{N} = \{1, 2, 3, \dots\}$, and with zero as $\mathbb{N}_0 = \{0, 1, 2, 3, \dots\}$. The sum and product of two natural numbers are again natural numbers, but the difference not always: $3 - 5$ is not a natural number. With natural numbers we **count** (there are $28$ students in the class) and put things in **order** ($3$rd place in a race).

*Preveri:* Is $0$ a natural number? (No, $0 \in \mathbb{N}_0$, $0 \notin \mathbb{N}$.)

**2. Integers.** The set of integers is $\mathbb{Z} = \{\dots, -3, -2, -1, 0, 1, 2, 3, \dots\}$ and we have $\mathbb{N} \subset \mathbb{N}_0 \subset \mathbb{Z}$.

We introduce the integers for two reasons. The computational reason: in $\mathbb{N}$ subtraction does not always work; the equation $x + 5 = 3$ has no natural solution, but in $\mathbb{Z}$ it has the solution $x = -2$. The practical reason: we measure many quantities in two directions from a chosen zero. A temperature of $-6\,°\text{C}$ is below freezing point, an account balance of $-40$ euros is a debt, floor $-2$ of a garage is below the ground floor, and the surface of the Dead Sea lies approximately $430\,\text{m}$ below sea level (an altitude of $-430\,\text{m}$).

Every integer $a$ has an opposite number $-a$, for which $a + (-a) = 0$. The **absolute value** $|a|$ is the distance of the number $a$ from $0$ on the number line, for example $|-5| = 5$. On the **number line** we choose the point $0$ and a unit. We mark positive numbers to the right and negative numbers to the left. Opposite numbers lie on different sides of zero, equally far from it:

:::risba premica
opis: A number line with the integers from −6 to 6. The points −4 and 4 are marked. Arcs from 0 show that both are 4 units away from 0, −4 to the left and 4 to the right.
od: -6
do: 6
točka: -4 | | modra
točka: 4 | | modra
skok: 0 -> -4 | 4 units
skok: 0 -> 4 | 4 units
:::

Of two integers, the greater is the one that lies further to the right, so $-5 < -2$. In $\mathbb{Z}$ we can always add, subtract and multiply, but not always divide ($7 : 2$ is not an integer). Subtraction is the addition of the opposite number: $a - (-b) = a + b$. The product of two numbers with the same sign is positive, and with different signs negative.

*Preveri:* What is $|-7| + (-7)$? ($7 + (-7) = 0$.)

**Laws of arithmetic operations.** For all integers $a$, $b$ and $c$ (and so also for natural numbers) we have:

- the commutative law (commutativity): $a + b = b + a$ and $a \cdot b = b \cdot a$,
- the associative law (associativity): $(a + b) + c = a + (b + c)$ and $(a \cdot b) \cdot c = a \cdot (b \cdot c)$,
- identity elements: $a + 0 = a$ and $a \cdot 1 = a$,
- the **distributive law** (distributivity), which connects addition and multiplication: $a \cdot (b + c) = a \cdot b + a \cdot c$.

We justify the laws with examples. The dots in a rectangle with $3$ rows of $4$ dots each can also be counted by columns: $4$ columns of $3$ dots. So $3 \cdot 4 = 4 \cdot 3$. We cut a $6 \times 13$ rectangle into $6 \times 10$ and $6 \times 3$, so $6 \cdot 13 = 6 \cdot 10 + 6 \cdot 3 = 78$. It works out in the same way with negative numbers: $(-7) + 12 = 12 + (-7) = 5$, $\big((-2) \cdot 5\big) \cdot 7 = -70 = (-2) \cdot (5 \cdot 7)$ and $(-4) \cdot (10 + 3) = -40 + (-12) = -52 = (-4) \cdot 13$.

Subtraction and division are neither commutative nor associative. For each claim one counterexample is enough: $5 - 3 = 2$, but $3 - 5 = -2$; $8 : 2 = 4$, but $2 : 8$ is not an integer; $(10 - 4) - 3 = 3$, but $10 - (4 - 3) = 9$; $(24 : 4) : 2 = 3$, but $24 : (4 : 2) = 12$. That is why we prefer to write a difference as a sum with the opposite number, for which the laws hold: $10 - 4 - 3 = 10 + (-4) + (-3)$.

:::premisli
Why is $(-1) \cdot (-1) = 1$? Calculate $(-1) \cdot \big(1 + (-1)\big)$ in two ways.
---
Since $1 + (-1) = 0$, the expression is equal to $0$. By the distributive law it is equal to $(-1) \cdot 1 + (-1) \cdot (-1) = -1 + (-1) \cdot (-1)$. From $-1 + (-1) \cdot (-1) = 0$ it follows that $(-1) \cdot (-1) = 1$. So the rule “minus times minus is plus” is a consequence of the laws.
:::

**3. Divisibility.** An integer $a \neq 0$ **divides** an integer $b$, written $a \mid b$, if there is an integer $k$ such that $b = k \cdot a$. We also say that $a$ is a *divisor* of the number $b$ and that $b$ is a *multiple* of the number $a$. For example $4 \mid 28$, because $28 = 7 \cdot 4$, and $-3 \mid 12$, because $12 = (-4) \cdot (-3)$, whereas $7 \nmid 30$. The following properties hold:

- $1 \mid b$ for every $b$, and $a \mid a$ and $a \mid 0$ for every $a \neq 0$,
- if $a \mid b$ and $a \mid c$, then $a \mid (b + c)$ and $a \mid (b - c)$ (from $b = ka$ and $c = la$ it follows that $b \pm c = (k \pm l)a$),
- if $a \mid b$ and $b \mid c$, then $a \mid c$.

*Preveri:* Is it true that $-6 \mid 18$? (Yes, $18 = (-3) \cdot (-6)$.)

**4. Divisibility tests.**

| Divisor | Test and example |
|---|---|
| $2$ | the last digit is $0, 2, 4, 6$ or $8$; e.g. $1\,358$ |
| $3$ | the sum of the digits is divisible by $3$; e.g. $4\,521$ ($4+5+2+1=12$) |
| $4$ | the last two digits form a number divisible by $4$; e.g. $7\,316$ ($16 = 4 \cdot 4$) |
| $5$ | the last digit is $0$ or $5$; e.g. $2\,045$ |
| $6$ | divisible by $2$ and by $3$; e.g. $1\,332$ |
| $8$ | the last three digits form a number divisible by $8$; e.g. $5\,120$ ($120 = 8 \cdot 15$) |
| $9$ | the sum of the digits is divisible by $9$; e.g. $6\,354$ ($6+3+5+4=18$) |
| $10$ | the last digit is $0$; e.g. $830$ |

:::premisli
Why is it enough to look at the last two digits for divisibility by $4$?
---
We split the number into hundreds and the rest: $7\,316 = 73 \cdot 100 + 16$. Since $100 = 25 \cdot 4$, the part with the hundreds is always divisible by $4$. So divisibility depends only on the last two digits. For $8$ the reason is $1\,000 = 125 \cdot 8$.
:::

If the numbers $m$ and $n$ are coprime (they have no common positive factor except $1$) and both divide $b$, then their product $m \cdot n$ also divides $b$. So a number is divisible by $6$ if it is divisible by $2$ and by $3$, and by $36$ if it is divisible by $4$ and by $9$. For numbers that are not coprime this does not hold: $2$ and $4$ divide $12$, but the number $8$ does not.

**5. Division with remainder.** For an integer $a$ and a natural number $b$ there are uniquely determined integers $q$ (the quotient) and $r$ (the remainder) such that

$$a = q \cdot b + r, \qquad 0 \le r < b.$$

For example $47 = 9 \cdot 5 + 2$ and $-17 = (-4) \cdot 5 + 3$. The number $b$ divides $a$ exactly when the remainder is $r = 0$.

*Preveri:* What is the remainder when $-9$ is divided by $4$? ($-9 = (-3) \cdot 4 + 3$, the remainder is $3$.)

**6. Prime numbers and factorisation.** A natural number $p > 1$ is a **prime number** if it has exactly two positive divisors, $1$ and $p$. A natural number greater than $1$ that is not prime is **composite**. The number $1$ is neither prime nor composite. The number $2$ is the only even prime. The primes up to $50$ are: $2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47$.

You check whether $n$ is prime by trying to divide by the primes $p$ for which $p^2 \le n$. This is because if $n = a \cdot b$ with $1 < a \le b$, then $a^2 \le a \cdot b = n$. So a composite number has a divisor $a$ with $a^2 \le n$, and every prime factor of the number $a$ is also such a divisor.

**The fundamental theorem of arithmetic:** every natural number $n > 1$ is a product of primes, and in only one way (up to the order of the factors). For example $360 = 2 \cdot 2 \cdot 2 \cdot 3 \cdot 3 \cdot 5 = 2^3 \cdot 3^2 \cdot 5$. There are infinitely many primes.

*Preveri:* Is $97$ a prime number? (Yes: it is not divisible by $2$, $3$, $5$ and $7$, and for the next prime $11^2 = 121 > 97$.)

**7. Highest common factor and lowest common multiple.** The highest common factor (HCF) $D(a, b)$ is the greatest natural number that divides $a$ and $b$. The lowest common multiple (LCM) $v(a, b)$ is the smallest natural number that is divisible by $a$ and $b$. In the language of sets: $D(a, b)$ is the greatest element of the intersection of the sets of divisors, and $v(a, b)$ the smallest element of the intersection of the sets of natural multiples. If $D(a, b) = 1$, the numbers are **coprime**.

From the prime factorisation you get:

- $D(a, b)$ is the product of the prime factors that appear in *both* numbers, each with the *smaller* exponent,
- $v(a, b)$ is the product of *all* the prime factors that appear in at least one number, each with the *larger* exponent,
- (Higher Level) for natural numbers $a$ and $b$ we have $D(a, b) \cdot v(a, b) = a \cdot b$.

Now you can solve the cicada puzzle. The numbers $13$ and $17$ are different primes, so they are coprime and $v(13, 17) = 13 \cdot 17 = 221$. Both species appear at the same time again in the year $2024 + 221 = 2245$.

:::premisli
Suppose that a predator of cicadas appears in large numbers every $4$ years. Predict: how often would it meet cicadas with a cycle of $16$ years, and how often those with a cycle of $17$ years?
---
The coincidence repeats after $v$ of the two cycles. Since $4 \mid 16$, we have $v(4, 16) = 16$: the predator would be there every time the cicadas appeared. Since $4$ and $17$ are coprime, $v(4, 17) = 68$: the predator would catch only every fourth appearance. So a prime cycle rarely coincides with shorter cycles. This is one of the explanations given by biologists, but it has not been conclusively confirmed.
:::

**8. The Euclidean algorithm (Higher Level).** If $a = q \cdot b + r$, then $D(a, b) = D(b, r)$: every common factor of the numbers $a$ and $b$ also divides $r = a - q \cdot b$ (the proof is in the section “More precisely”). So we repeat division with remainder until we get the remainder $0$. The last remainder that is not $0$ is $D(a, b)$. For example: $48 = 2 \cdot 18 + 12$, $18 = 1 \cdot 12 + 6$, $12 = 2 \cdot 6 + 0$, so $D(48, 18) = 6$. If the remainder is $0$ already at the first division, then $D(a, b) = b$.

In the simulation below (“The Euclidean algorithm with squares”) set $a = 48$ and $b = 18$. From the $48 \times 18$ rectangle two squares with side $18$ are cut off, then one with side $12$ and finally two with side $6$. Notice: the side of the last square is $D(48, 18) = 6$.

*Preveri:* What is $D(35, 21)$? ($35 = 1 \cdot 21 + 14$, $21 = 1 \cdot 14 + 7$, $14 = 2 \cdot 7 + 0$, so $7$.)

## Rešeni primeri

### Example 1 (easier)

Using the divisibility tests, find out by which of the numbers $2$, $3$, $4$, $5$ and $9$ the number $4\,536$ is divisible.

**Podatki:** the number $4\,536$; we test the divisors $2$, $3$, $4$, $5$ and $9$
**Iščemo:** which of the numbers $2$, $3$, $4$, $5$, $9$ divide the number $4\,536$

:::formula
Tests: by $2$ (last digit even), by $5$ (last digit $0$ or $5$), by $3$ or by $9$ (sum of the digits divisible by $3$ or by $9$ respectively), by $4$ (the last two digits form a number divisible by $4$).
:::

**Rešitev:**

1. The last digit is $6$. It is even, so the number is divisible by $2$. It is not $0$ or $5$, so it is not divisible by $5$.
2. The sum of the digits is $4 + 5 + 3 + 6 = 18$. The number $18$ is divisible by $3$ and by $9$, so $4\,536$ is also divisible by $3$ and by $9$.
3. The last two digits form the number $36 = 4 \cdot 9$, so $4\,536$ is divisible by $4$.
4. Answer: the number $4\,536$ is divisible by $2$, $3$, $4$ and $9$, but not by $5$. Since $4$ and $9$ are coprime, it is also divisible by $36$: $4\,536 = 36 \cdot 126$.

### Example 2 (medium)

Determine $D(252, 420)$ and $v(252, 420)$ using prime factorisation. Check the result with the relation $D(a, b) \cdot v(a, b) = a \cdot b$.

**Podatki:** $a = 252$, $b = 420$
**Iščemo:** $D(252, 420)$ and $v(252, 420)$

:::formula
$D$: common prime factors with the smaller exponent. $v$: all prime factors with the larger exponent. Check: $D(a, b) \cdot v(a, b) = a \cdot b$.
:::

**Rešitev:**

1. Factorisation of the first number: $252 = 2 \cdot 126 = 2 \cdot 2 \cdot 63 = 2 \cdot 2 \cdot 3 \cdot 3 \cdot 7 = 2^2 \cdot 3^2 \cdot 7$.
2. Factorisation of the second number: $420 = 2 \cdot 210 = 2 \cdot 2 \cdot 105 = 2 \cdot 2 \cdot 3 \cdot 5 \cdot 7 = 2^2 \cdot 3 \cdot 5 \cdot 7$.
3. Highest common factor: the common prime factors are $2$, $3$ and $7$. The smaller exponent is $2$ for $2$, $1$ for $3$ and $1$ for $7$. So $D = 2^2 \cdot 3 \cdot 7 = 4 \cdot 3 \cdot 7 = 84$.
4. Lowest common multiple: we take all the prime factors with the larger exponent, which are $2^2$, $3^2$, $5$ and $7$. So $v = 4 \cdot 9 \cdot 5 \cdot 7 = 1\,260$.
5. Check: $D \cdot v = 84 \cdot 1\,260 = 105\,840$ and $a \cdot b = 252 \cdot 420 = 105\,840$. The products are equal.
6. Answer: $D(252, 420) = 84$ and $v(252, 420) = 1\,260$.

### Example 3 (harder)

Foresters are going to plant spruce saplings in a clearing. If they arrange them in rows of $4$, of $5$ or of $6$, they have $3$ saplings left over each time. There are at least $100$ saplings. What is the least number of saplings they can have?

**Podatki:** rows of $4$, $5$ or $6$ saplings; $3$ saplings left over each time; number of saplings $n \ge 100$
**Iščemo:** the least such number of saplings $n$

:::formula
If $n = q \cdot d + 3$, then $d \mid (n - 3)$. So the number $n - 3$ is a multiple of the number $v(4, 5, 6)$.
:::

**Rešitev:**

1. When dividing by $4$, $5$ and $6$ the remainder is $3$, so $n = q_1 \cdot 4 + 3 = q_2 \cdot 5 + 3 = q_3 \cdot 6 + 3$. So the numbers $4$, $5$ and $6$ divide $n - 3$.
2. Lowest common multiple: $4 = 2^2$, $5$ and $6 = 2 \cdot 3$. We take all the prime factors with the largest exponents: $v(4, 5, 6) = 2^2 \cdot 3 \cdot 5 = 60$.
3. Every common multiple is a multiple of the number $60$, so $n - 3 = 60k$ and $n = 60k + 3$.
4. There are at least $100$ saplings, so $60k + 3 \ge 100$ and $60k \ge 97$, which gives $k \ge 2$. For $k = 1$ there would be $63$ saplings, which is too few, while for $k = 2$ we have $n = 123$.
5. We check: $123 = 30 \cdot 4 + 3$, $123 = 24 \cdot 5 + 3$, $123 = 20 \cdot 6 + 3$.
6. Answer: the foresters have at least $123$ saplings.

### Example 4 (Higher Level): your turn

Using the Euclidean algorithm determine $D(1071, 462)$, and then also $v(1071, 462)$.

**Podatki:** $a = 1\,071$, $b = 462$
**Iščemo:** $D(1071, 462)$ and $v(1071, 462)$

:::formula
$D(a, b) = D(b, r)$, where $a = q \cdot b + r$; then $v = \dfrac{a \cdot b}{D}$
:::

**Rešitev:**

1. $1\,071 = 2 \cdot 462 + 147$, because $2 \cdot 462 = 924$ and $1\,071 - 924 = 147$. We continue with $462$ and $147$.
2. $462 = 3 \cdot 147 + 21$, because $3 \cdot 147 = 441$. We continue with $147$ and $21$.
3. Do the last step yourself, read off $D$ and calculate $v$ as well.

:::premisli
What are $D(1071, 462)$ and $v(1071, 462)$?
---
$147 = 7 \cdot 21 + 0$, so $D(1071, 462) = 21$. Indeed $1\,071 = 21 \cdot 51$ and $462 = 21 \cdot 22$. Since $1\,071 : 21 = 51$, we have $v = \dfrac{1\,071 \cdot 462}{21} = 51 \cdot 462 = 23\,562$.
:::

### Example 5: Clever calculation with the laws

Without a calculator, calculate $A = (-25) \cdot 37 \cdot 4$, $B = (-38) + 57 + (-62) + 43$ and $C = (-19) \cdot 99$. At each step state the law you use.

**Podatki:** $A = (-25) \cdot 37 \cdot 4$, $B = (-38) + 57 + (-62) + 43$, $C = (-19) \cdot 99$
**Iščemo:** the values of $A$, $B$ and $C$ and the laws used

:::formula
$a + b = b + a$, $\; a \cdot b = b \cdot a$, $\; (a + b) + c = a + (b + c)$, $\; (a \cdot b) \cdot c = a \cdot (b \cdot c)$, $\; a \cdot (b + c) = a \cdot b + a \cdot c$
:::

**Rešitev:**

1. $A$: using the commutative law we swap the factors $37$ and $4$, and using the associative law we first multiply $(-25) \cdot 4$: $A = \big((-25) \cdot 4\big) \cdot 37 = (-100) \cdot 37 = -3\,700$.
2. $B$: using the commutative and associative laws of addition we group the terms into round numbers: $B = \big((-38) + (-62)\big) + (57 + 43) = -100 + 100 = 0$.
3. $C$: we write $99 = 100 + (-1)$ and use the distributive law: $C = (-19) \cdot 100 + (-19) \cdot (-1) = -1\,900 + 19 = -1\,881$.
4. Answer: $A = -3\,700$, $B = 0$ and $C = -1\,881$.

## Pogoste napake

- **“The number 1 is prime” and “all odd numbers are prime”.** Reason: a prime number must have exactly two positive divisors; the number $1$ has only one divisor, and the number $9$ has three ($1$, $3$ and $9$). Correct: count the divisors. The odd numbers $9$, $15$ and $21$ are composite.
- **A wrongly combined test.** You conclude: “$12$ is divisible by $2$ and by $4$, so it is also divisible by $8$.” Reason: you can use the product only for coprime divisors, but the numbers $2$ and $4$ are not coprime. Correct: for $8$ use the test with the last three digits; $12 : 8$ is not an integer.
- **Exponents mixed up in $D$ and $v$.** For $D$ you take the larger exponent, or for $v$ you leave out a prime factor that is in only one of the numbers. Reason: $D$ must not be greater than either of the numbers, and $v$ must not be smaller than either. Correct: $D$ from the common prime factors with the *smaller* exponent, $v$ from *all* the prime factors with the *larger* exponent. At the end check that $D \cdot v = a \cdot b$.
- **Wrong sign when subtracting a negative number.** You calculate $-3 - (-5) = -8$. Reason: subtracting a negative number is adding the opposite number. Correct: $-3 - (-5) = -3 + 5 = 2$.
- **A negative remainder or a remainder greater than the divisor.** You write $47 = 8 \cdot 5 + 7$ or $-17 = (-3) \cdot 5 - 2$. Reason: the remainder must lie in the range $0 \le r < b$. Correct: $47 = 9 \cdot 5 + 2$ and $-17 = (-4) \cdot 5 + 3$.

## Povzetek

- $\mathbb{N} = \{1, 2, 3, \dots\}$ and $\mathbb{N}_0 = \mathbb{N} \cup \{0\}$.
- $\mathbb{Z} = \{\dots, -2, -1, 0, 1, 2, \dots\}$ and $\mathbb{N} \subset \mathbb{N}_0 \subset \mathbb{Z}$.
- Addition and multiplication are commutative and associative; subtraction and division are not commutative.
- The **distributive law** connects them:

$$a \cdot (b + c) = a \cdot b + a \cdot c$$

- $a \mid b$ means that there is an integer $k$ with $b = k \cdot a$.
- If $a \mid b$ and $a \mid c$, then $a \mid (b \pm c)$.

| divisibility by | look at |
|:-:|:-:|
| $2$, $5$ | the last digit |
| $4$ | the last two digits |
| $8$ | the last three digits |
| $3$, $9$ | the sum of the digits |

- A combined test (e.g. for $6$) holds only for **coprime** divisors.
- **Division with remainder:** $a = q \cdot b + r$ with $0 \le r < b$.
- A **prime number** has exactly two positive divisors; $1$ is not prime.
- Every number $n > 1$ is a product of primes in only one way.
- $D(a, b)$: common prime factors with the smaller exponent.
- $v(a, b)$: all prime factors with the larger exponent.
- (Higher Level) $D(a, b) \cdot v(a, b) = a \cdot b$.
- (Higher Level) **The Euclidean algorithm:** $D(a, b) = D(b, r)$, repeated until the remainder is $0$.

## Ponovitev

**Formule**
- $a \mid b$: there is an integer $k$ with $b = k \cdot a$ (learn by heart)
- $a = q \cdot b + r$ with $0 \le r < b$ (learn by heart)
- tests: $2$, $5$ last digit; $4$ last two; $8$ last three; $3$, $9$ sum of the digits (learn by heart)
- $D(a, b)$: common prime factors with the smaller exponent (learn by heart)
- $v(a, b)$: all prime factors with the larger exponent (learn by heart)
- Higher Level: $D(a, b) \cdot v(a, b) = a \cdot b$ and $D(a, b) = D(b, r)$ (learn by heart)

**Postopek**
1. Factorise both numbers into primes (divide by $2$, $3$, $5$, … using the tests).
2. Write the factorisations with powers.
3. Build $D(a, b)$ and $v(a, b)$ by the rule above.
4. Check: $D \cdot v = a \cdot b$.

**Pazi na**
- $1$ is not prime, and odd numbers are not all prime: $9 = 3 \cdot 3$.
- A combined test holds only for coprime divisors: divisibility by $2$ and $4$ does not imply divisibility by $8$.
- The remainder is between $0$ and $b - 1$: $-17 = (-4) \cdot 5 + 3$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

In the five-digit number $\overline{531x2}$, $x$ is an unknown digit. Determine $x$ so that the number is divisible by $36$. Justify your answer.

**Rešitev:**

1. We have $36 = 4 \cdot 9$, and the numbers $4$ and $9$ are coprime. So the number is divisible by $36$ exactly when it is divisible by $4$ and by $9$.
2. Divisibility by $4$: the last two digits form the number $\overline{x2}$. Of the numbers $02, 12, 22, \dots, 92$, those divisible by $4$ are $12$, $32$, $52$, $72$ and $92$, so $x$ must be an odd digit.
3. Divisibility by $9$: the sum of the digits $5 + 3 + 1 + x + 2 = 11 + x$ must be divisible by $9$. Since $0 \le x \le 9$, this is so only for $11 + x = 18$, that is, $x = 7$. The digit $7$ is odd, so it also satisfies the condition from step 2.
4. Answer: $x = 7$. Indeed $53\,172 = 36 \cdot 1\,477$.

**Točkovanje:** 1 mark for splitting $36 = 4 \cdot 9$ into coprime factors, 1 mark for the correct use of both tests (last two digits, sum of the digits), 1 mark for $x = 7$.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

A rectangular floor measures $336\,\text{cm} \times 210\,\text{cm}$. We want to cover it with equal square tiles without cutting. The side of a tile should be a whole number of centimetres and as large as possible.

a) Factorise the numbers $336$ and $210$ into primes. (2 marks)
b) Determine the largest possible side of a tile and justify why this is the highest common factor. (2 marks)
c) How many such tiles do we need? (1 mark)
d) The shop has only tiles with side $40\,\text{cm}$. Along the longer side of the floor we lay as many whole tiles in a row as possible. Write down the division of the number $336$ by $40$ with remainder, and state how many whole tiles fit in the row and how many centimetres remain uncovered. (2 marks)

**Rešitev:**

1. a) $336 = 2 \cdot 168 = 2 \cdot 2 \cdot 84 = 2 \cdot 2 \cdot 2 \cdot 42 = 2 \cdot 2 \cdot 2 \cdot 2 \cdot 21 = 2^4 \cdot 3 \cdot 7$.
2. a) $210 = 2 \cdot 105 = 2 \cdot 3 \cdot 35 = 2 \cdot 3 \cdot 5 \cdot 7$.
3. b) The side of a tile must divide both sides of the floor without a remainder, so it is a common factor of the numbers $336$ and $210$. Since it should be as large as possible, it is $D(336, 210)$.
4. b) Common prime factors with the smaller exponent: $D(336, 210) = 2 \cdot 3 \cdot 7 = 42$. The side of a tile measures $42\,\text{cm}$.
5. c) Along the longer side there are $336 : 42 = 8$ tiles, along the shorter side $210 : 42 = 5$ tiles. Altogether this is $8 \cdot 5 = 40$ tiles.
6. d) $336 = 8 \cdot 40 + 16$; the remainder $16$ is between $0$ and $40$.
7. Answer: the side of a tile measures at most $42\,\text{cm}$, and we need $40$ tiles. With tiles of side $40\,\text{cm}$, $8$ whole tiles fit in the row and $16\,\text{cm}$ remains uncovered.

**Točkovanje:** a) 1 mark for the factorisation $336 = 2^4 \cdot 3 \cdot 7$, 1 mark for the factorisation $210 = 2 \cdot 3 \cdot 5 \cdot 7$; b) 1 mark for justifying that the side is the highest common factor, 1 mark for $42\,\text{cm}$; c) 1 mark for $40$ tiles; d) 1 mark for writing $336 = 8 \cdot 40 + 16$, 1 mark for the answer ($8$ tiles, $16\,\text{cm}$).

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

Two gearwheels with $154$ and $126$ teeth are in contact. We mark one tooth on each gearwheel. At the start the marked teeth touch. When the gearwheels turn, the same number of teeth on both gearwheels passes through the point of contact.

a) Using the Euclidean algorithm determine $D(154, 126)$. (3 marks)
b) Using the relation $D(a, b) \cdot v(a, b) = a \cdot b$ calculate $v(154, 126)$. (2 marks)
c) After how many revolutions of the larger gearwheel do the marked teeth touch again for the first time? How many revolutions does the smaller gearwheel make by then? (2 marks)
d) We replace the smaller gearwheel with one that has $z$ teeth, where $20 < z < 154$. Determine all the $z$ for which the marked teeth touch again for the first time after exactly $2$ revolutions of the larger gearwheel. (3 marks)

**Rešitev:**

1. a) $154 = 1 \cdot 126 + 28$; we continue with $126$ and $28$.
2. a) $126 = 4 \cdot 28 + 14$, because $4 \cdot 28 = 112$. We continue with $28$ and $14$.
3. a) $28 = 2 \cdot 14 + 0$. The last remainder that is not $0$ is $14$, so $D(154, 126) = 14$.
4. b) $v(154, 126) = \dfrac{154 \cdot 126}{14} = 11 \cdot 126 = 1\,386$.
5. c) The marked teeth touch again when the number of teeth that have passed through the point of contact is a multiple of the number $154$ and of the number $126$. This happens for the first time after $v(154, 126) = 1\,386$ teeth.
6. c) The larger gearwheel makes $1\,386 : 154 = 9$ revolutions and the smaller one $1\,386 : 126 = 11$ revolutions.
7. d) In $2$ revolutions of the larger gearwheel $2 \cdot 154 = 308$ teeth pass through the point of contact. The marked teeth touch again for the first time after these $2$ revolutions exactly when $v(154, z) = 308$.
8. d) The factorisations: $154 = 2 \cdot 7 \cdot 11$ and $308 = 2^2 \cdot 7 \cdot 11$. The number $z$ divides its multiple $v(154, z) = 308$. The factor $2^2$ in $v$ can be contributed only by $z$, because $154$ has only one factor $2$, so $z$ is divisible by $4$.
9. d) The divisors of the number $308$ that are divisible by $4$ are $4$, $28$, $44$ and $308$. The condition $20 < z < 154$ is satisfied by $z = 28 = 2^2 \cdot 7$ and $z = 44 = 2^2 \cdot 11$. Check: $v(154, 28) = 2^2 \cdot 7 \cdot 11 = 308$ and $v(154, 44) = 2^2 \cdot 7 \cdot 11 = 308$.
10. Answer: $D(154, 126) = 14$, $v(154, 126) = 1\,386$; the teeth touch again after $9$ revolutions of the larger and $11$ revolutions of the smaller gearwheel; the new gearwheel has $28$ or $44$ teeth.

**Točkovanje:** a) 1 mark for $154 = 1 \cdot 126 + 28$, 1 mark for the steps $126 = 4 \cdot 28 + 14$ and $28 = 2 \cdot 14 + 0$, 1 mark for $D = 14$; b) 1 mark for setting up $v = \dfrac{154 \cdot 126}{14}$, 1 mark for $1\,386$; c) 1 mark for $9$ revolutions of the larger gearwheel, 1 mark for $11$ revolutions of the smaller; d) 1 mark for the condition $v(154, z) = 308$, 1 mark for the conclusion that $z$ divides $308$ and is divisible by $4$ (or for an equivalent conclusion reached in another way, e.g. from $D(154, z) \cdot 308 = 154 \cdot z$ it follows that $z = 2 \cdot D(154, z)$, then checking the candidates), 1 mark for $z = 28$ and $z = 44$.

### Oral question 1

:::premisli
What does $a \mid b$ mean for integers $a$ and $b$? List the properties of the divisibility relation and justify one of them.
---
For integers $a \neq 0$ and $b$, $a \mid b$ means that there is an integer $k$ such that $b = k \cdot a$. For every $a \neq 0$ we have $a \mid a$ and $a \mid 0$, and the number $1$ divides every integer. If $a \mid b$ and $b \mid c$, then $a \mid c$. If $a \mid b$ and $a \mid c$, then $a \mid (b + c)$, because from $b = k \cdot a$ and $c = l \cdot a$ it follows that $b + c = (k + l) \cdot a$.
:::

### Oral question 2

:::premisli
Prove the theorem that there are infinitely many primes.
---
We prove it by contradiction: suppose there are only finitely many primes, $p_1, p_2, \dots, p_n$. We form the number $N = p_1 \cdot p_2 \cdots p_n + 1$. When divided by each of the primes $p_i$, $N$ gives the remainder $1$, so none of them divides it. Since $N > 1$, $N$ has at least one prime factor, but this is none of the numbers $p_1, \dots, p_n$. This is a contradiction, so there are infinitely many primes.
:::

### Oral question 3

:::premisli
(Higher Level) Describe the Euclidean algorithm for finding the highest common factor and justify why it works.
---
We divide the number $a$ by $b$ with remainder, so that $a = q \cdot b + r$ and $0 \le r < b$, then in the same way we divide $b$ by $r$ and repeat the procedure with the last two numbers. The last remainder that is not equal to $0$ is $D(a, b)$ (if the remainder is $0$ already at the first division, it is simply $b$). The algorithm works because $D(a, b) = D(b, r)$: every common factor of the numbers $a$ and $b$ divides $r = a - q \cdot b$, and every common factor of the numbers $b$ and $r$ divides $a = q \cdot b + r$. The remainders are non-negative and strictly decreasing, so after finitely many steps we get the remainder $0$.
:::

## Drugače: Na sliki

On the number line the natural numbers are to the right of zero, and the opposite numbers to the left, at the same distance from zero. This distance is $|a|$.

Now a Venn diagram for the divisors of the numbers $12$ and $18$. Only in the left circle (divisors of the number $12$) are $4$ and $12$. Only in the right circle (divisors of the number $18$) are $9$ and $18$. In the overlap are the common factors $1, 2, 3, 6$. The greatest element of the overlap is $D(12, 18) = 6$. It is similar with multiples: the multiples of the number $12$ are $12, 24, 36, 48, \dots$, and the multiples of the number $18$ are $18, 36, 54, 72, \dots$ The first common multiple is $36$, so $v(12, 18) = 36$.

## Drugače: Bolj natančno

**Why the Euclidean algorithm works (Higher Level).** Let $a = q \cdot b + r$. Every common factor of the numbers $a$ and $b$ also divides $r = a - q \cdot b$. Every common factor of the numbers $b$ and $r$ also divides $a = q \cdot b + r$. So the numbers $a$, $b$ and the numbers $b$, $r$ have the same common factors, and therefore also the same highest common factor. The remainders decrease, so after finitely many steps we reach $0$.

**There are infinitely many primes.** Suppose there are finitely many: $p_1, p_2, \dots, p_n$. Look at the number $N = p_1 \cdot p_2 \cdots p_n + 1$. When divided by each $p_i$ it gives the remainder $1$, so none of them divides it. But $N > 1$ has some prime factor, which is a prime but is none of $p_1, \dots, p_n$. This is a contradiction.

**The test for $9$.** Since $1\,000 = 999 + 1$, $100 = 99 + 1$ and $10 = 9 + 1$, we have $4\,536 = (4 \cdot 999 + 5 \cdot 99 + 3 \cdot 9) + (4 + 5 + 3 + 6)$. The first bracket is divisible by $9$, so only the sum of the digits decides. The same holds for $3$.

**Why $D \cdot v = a \cdot b$ (Higher Level).** If a prime has exponents $\alpha$ and $\beta$ in $a$ and $b$, it has the smaller of them in $D$ and the larger in $v$. Together they give $\alpha + \beta$, as in the product $a \cdot b$.

## Preveri se

? Which statement is true?
- The number $1$ is prime, because it is divisible only by $1$.
~ A prime number has exactly two positive divisors. The number $1$ has only one.
- The number $91$ is prime, because it is odd and not divisible by $3$.
~ An odd number can be composite: $91 = 7 \cdot 13$. Try all the primes $p$ with $p^2 \le 91$.
- Every number divisible by $2$ and by $4$ is also divisible by $8$.
~ You may take the product of the divisors only for coprime numbers. The number $12$ is divisible by $2$ and by $4$, but not by $8$.
+ The number $59$ is prime.
> The primes $p$ with $p^2 \le 59$ are $2$, $3$, $5$ and $7$. None of them divides $59$, so $59$ is prime.

? (no calculator) What is $D(48, 36)$?
= 12 | 0
~ 6 | $6$ is a common factor, but not the highest: $12$ also divides both numbers.
~ 144 | This is $v(48, 36) = 2^4 \cdot 3^2$: you took the larger exponents. For $D$ you take the smaller ones.
> $48 = 2^4 \cdot 3$ and $36 = 2^2 \cdot 3^2$. The common prime factors with the smaller exponents give $D = 2^2 \cdot 3 = 12$.

? Nika calculated $v(12, 18)$: “$12 = 2^2 \cdot 3$, $18 = 2 \cdot 3^2$, so $v = 2 \cdot 3 = 6$.” Where is the mistake?
- The factorisations are wrong.
~ The factorisations are correct: $2^2 \cdot 3 = 12$ and $2 \cdot 3^2 = 18$.
+ She took the smaller exponents, which is the rule for $D$. Correct is $v = 2^2 \cdot 3^2 = 36$.
- There is no mistake.
~ The number $6$ is smaller than $12$, so it cannot be a multiple of the number $12$. Nika calculated $D(12, 18)$.
> For $v$ we take all the prime factors with the larger exponent: $v = 4 \cdot 9 = 36$. Check: $6 \cdot 36 = 216 = 12 \cdot 18$.

? Compare the remainders on division by $5$ of the number $17$ and of the number $-17$. What is true?
- The remainders are equal, both are $2$.
~ The sign changes the remainder. From $-17 = (-3) \cdot 5 - 2$ you may not take $2$, since here we are subtracting $2$.
- The remainder for $-17$ is $-2$, so it is smaller.
~ The remainder must lie in the range $0 \le r < 5$, so $-2$ is not a remainder.
+ The remainder for $-17$ is $3$ and for $17$ it is $2$, so the first is greater.
> $17 = 3 \cdot 5 + 2$ and $-17 = (-4) \cdot 5 + 3$. The remainders are $2$ and $3$.

? A weather station sends temperature data every $15$ minutes and wind data every $20$ minutes. At 12:00 it sends both at the same time. When does it next send them at the same time?
- At 12:05.
~ $5$ minutes is $D(15, 20)$. When waiting for the next coincidence we are looking for a common multiple, not a divisor.
- At 12:35.
~ $15 + 20 = 35$ is not a multiple of the number $15$, so at 12:35 the temperature is not due.
- At 17:00.
~ $15 \cdot 20 = 300$ minutes is a common multiple, but not the lowest, because $15$ and $20$ are not coprime.
+ At 13:00.
> $15 = 3 \cdot 5$ and $20 = 2^2 \cdot 5$, so $v(15, 20) = 2^2 \cdot 3 \cdot 5 = 60$ minutes, that is, one hour.

? (no calculator) Using the distributive law calculate $(-23) \cdot 101$.
= -2323 | 0
~ -2300 | You multiplied only by $100$. Since $101 = 100 + 1$, add $(-23) \cdot 1$ as well.
~ 2323 | The product of a negative and a positive number is negative.
> $(-23) \cdot 101 = (-23) \cdot 100 + (-23) \cdot 1 = -2\,300 + (-23) = -2\,323$.

<<RACUN
vrednost: (-25)*37*4 | -3700
vrednost: (-38)+57+(-62)+43 | 0
vrednost: (-19)*99 | -1881
vrednost: (-19)*100+(-19)*(-1) | -1881
vrednost: (-23)*101 | -2323
vrednost: 6*10+6*3 | 78
vrednost: (-4)*(10+3) | -52
vrednost: (-2)*(5*7) | -70
vrednost: (-7)+12 | 5
vrednost: 8/2 | 4
vrednost: (10-4)-3 | 3
vrednost: 10-(4-3) | 9
vrednost: (24/4)/2 | 3
vrednost: 24/(4/2) | 12
vrednost: 5+3+1+7+2 | 18
vrednost: 72/4 | 18
vrednost: 53172/36 | 1477
vrednost: 2^4*3*7 | 336
vrednost: 2*3*5*7 | 210
vrednost: gcd(336, 210) | 42
vrednost: (336/42)*(210/42) | 40
vrednost: 8*40+16 | 336
vrednost: 154-1*126 | 28
vrednost: 126-4*28 | 14
vrednost: gcd(154, 126) | 14
vrednost: 154*126/14 | 1386
vrednost: lcm(154, 126) | 1386
vrednost: 1386/154 | 9
vrednost: 1386/126 | 11
vrednost: 2*154 | 308
vrednost: lcm(154, 28) | 308
vrednost: lcm(154, 44) | 308
vrednost: gcd(48, 36) | 12
vrednost: lcm(48, 36) | 144
>>

:::simboli
a | integer; in $a \mid b$ the divisor, in division with remainder the dividend | a = q \cdot b + r | |
b | integer; in $a \mid b$ the multiple, in division with remainder the divisor (natural number) | | |
c | integer (in the laws of arithmetic operations and in divisibility) | | |
q | quotient | | |
r | remainder | | | $0 \le r < b$
D | highest common factor (HCF) | | | $D \cdot v = a \cdot b$
v | lowest common multiple (LCM) | v = \dfrac{a \cdot b}{D} | |
n | natural number; in Example 3 the number of saplings | n = q \cdot d + 3 | | in Example 3 the remainder is $3$ on division by $4$, $5$ and $6$
d | divisor ($4$, $5$ or $6$) | | |
x | unknown digit (For the Matura, Question 1) | | | $0 \le x \le 9$
z | number of teeth of the new gearwheel (For the Matura, Question 3) | | |
:::
