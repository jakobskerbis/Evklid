---
izvirnik: 2d2a04f66ef3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the checkout there are three items costing €$17$, €$28$ and €$39$. The shop assistant knows that the amount will end in a four before she has finished calculating it. She adds only the last digits: $7 + 8 + 9 = 24$. And indeed, $17 + 28 + 39 = 84$.

You have to pay the next instalment for your phone in $100$ days, and today is Monday. On which day of the week does the payment fall? Whole weeks do not change the day, so only the remainder counts: $100 = 14 \cdot 7 + 2$. The payment will be on a Wednesday.

In both cases we threw away the large numbers and calculated only with remainders: once on division by $10$, the other time by $7$. Congruences are the notation for this kind of calculation. In competitions you use them to find the last digit of an enormous power, or to prove that an equation has no integer solutions without testing number after number.

## Razlaga

Let us start with one purchase: $23$ boxes at €$47$ each. The amount is €$23 \cdot 47 = 1081$ and it ends in $1$. $3 \cdot 7 = 21$ also ends in $1$. This is no coincidence. Let us split $23 = 20 + 3$ and $47 = 40 + 7$:

$$23 \cdot 47 = 20 \cdot 40 + 20 \cdot 7 + 3 \cdot 40 + 3 \cdot 7$$

The first three terms are divisible by $10$, so only $3 \cdot 7$ decides the last digit.

**Definition.** Let $m$ be a natural number, the **modulus**. The integers $a$ and $b$ are **congruent modulo** $m$ if $m$ divides the difference $a - b$. We write

$$a \equiv b \pmod{m}$$

This means the same as: $a$ and $b$ leave the same remainder when divided by $m$. Example: $47 \equiv 12 \pmod{5}$, because $5 \mid 35$; both numbers leave the remainder $2$.

For negative numbers the remainder is always between $0$ and $m - 1$. Because $-13 = 5 \cdot (-3) + 2$, we have $-13 \equiv 2 \pmod{5}$.

**Rules for calculating.** We generalise from the purchase: if $a \equiv b \pmod{m}$ and $c \equiv d \pmod{m}$, then modulo $m$ we have

$$a + c \equiv b + d$$

$$a \cdot c \equiv b \cdot d$$

and for every natural number $n$ also $a^n \equiv b^n$. The reason for the product: $ac - bd = a(c - d) + d(a - b)$, and both terms are divisible by $m$. The same is true for subtraction. So we can add, subtract, multiply and raise congruences to powers like equations.

:::premisli
We have $2 \cdot 3 \equiv 2 \cdot 8 \pmod{10}$, because $6$ and $16$ both end in $6$. May we divide both sides by $2$?
---
No: $3 \not\equiv 8 \pmod{10}$. We may divide by $k$ only if $D(k, m) = 1$. Otherwise the modulus is divided too: from $ka \equiv kb \pmod{m}$ it follows that $a \equiv b \pmod{\frac{m}{D(k, m)}}$, here $3 \equiv 8 \pmod{5}$.
:::

**Remainders of powers.** We are interested in the last digit of the number $7^{222}$. We calculate powers modulo $10$ and keep only the remainder each time:

| $n$ | $7^n$ | remainder on division by $10$ |
|---|---|---|
| $1$ | $7$ | $7$ |
| $2$ | $49$ | $9$ |
| $3$ | $343$ | $3$ |
| $4$ | $2401$ | $1$ |
| $5$ | $16807$ | $7$ |

Because $7^4 \equiv 1 \pmod{10}$, we have $7^{n+4} = 7^n \cdot 7^4 \equiv 7^n$. The remainders repeat with the **period** $4$. So we divide the exponent by $4$: $222 = 4 \cdot 55 + 2$, therefore $7^{222} \equiv 7^2 \equiv 9 \pmod{10}$.

This repetition is not special to seven. There are only $m$ possible remainders, and each one depends only on the one before. Sooner or later a remainder repeats, and from then on everything repeats.

:::premisli
Predict the last digit of the number $7^{100}$. The exponent $100$ leaves the remainder $0$ when divided by $4$.
---
The last digit is $1$. The remainder $0$ corresponds to the last term of the period, not the first: $7^{100} = (7^4)^{25} \equiv 1^{25} = 1 \pmod{10}$.
:::

In the simulation below, “Modular arithmetic”, set the modulus $m = 12$ and the step $b = 8$, and then $b = 5$. The sequence starts at $a$ and adds $b$ each time. First predict how many points on the circle it visits, then check: with the step $8$ it visits $3$ of them, because $D(8, 12) = 4$ and $\frac{12}{4} = 3$; with the step $5$ it visits all $12$.

**Quadratic residues.** The remainders that squares of integers leave when divided by $m$ are the **quadratic residues** modulo $m$. Because $x^2 \equiv r^2$ follows from $x \equiv r$, it is enough to square the remainders $0, 1, \ldots, m - 1$:

| modulus | quadratic residues | never given by a square |
|---|---|---|
| $3$ | $0, 1$ | $2$ |
| $4$ | $0, 1$ | $2, 3$ |
| $8$ | $0, 1, 4$ | $2, 3, 5, 6, 7$ |
| $10$ | $0, 1, 4, 5, 6, 9$ | $2, 3, 7, 8$ |

From the last row: a perfect square never ends in $2$, $3$, $7$ or $8$. From the row for $4$: a sum of two squares leaves the remainder $0$, $1$ or $2$, never $3$. This is the most common competition trick: we look at an equation modulo a suitable number and show that the two sides cannot match.

## Rešeni primeri

### First example: the last digit of a bill

A bill lists $38$ items at €$57$ and $19$ items at €$23$. In which digit does the amount end? Do not calculate the whole amount.

**Podatki:** $38$ items at €$57$, $19$ items at €$23$
**Iščemo:** the last digit of the amount, that is, the remainder on division by $10$

:::formula
Modulo $m$: $a \equiv b$, $c \equiv d$ give $ac \equiv bd$ and $a + c \equiv b + d$.
:::

**Rešitev:**

1. Modulo $10$ we replace every number with its last digit: $38 \equiv 8$, $57 \equiv 7$, $19 \equiv 9$, $23 \equiv 3$.
2. The first product: $8 \cdot 7 = 56$, remainder $6$.
3. The second product: $9 \cdot 3 = 27$, remainder $7$.
4. The sum: $6 + 7 = 13$, remainder $3$.
5. Check with the whole amount: $38 \cdot 57 + 19 \cdot 23 = 2166 + 437 = 2603$.
6. Answer: the amount ends in $3$.

### Second example: a payment day after an enormous number of days

Today is Monday. Which day of the week will it be in $2^{100}$ days?

**Podatki:** today is Monday, in $2^{100}$ days, a week has $7$ days
**Iščemo:** the day of the week, so the remainder of $2^{100}$ when divided by $7$

:::formula
If $a^p \equiv 1 \pmod{m}$, then $a^{pk + s} \equiv a^s \pmod{m}$.
:::

**Rešitev:**

1. The first powers modulo $7$: $2^1 = 2$, $2^2 = 4$, $2^3 = 8 \equiv 1$.
2. The period is $3$, because $2^3 \equiv 1 \pmod{7}$.
3. We divide the exponent by the period: $100 = 3 \cdot 33 + 1$.
4. $2^{100} = (2^3)^{33} \cdot 2 \equiv 1^{33} \cdot 2 = 2 \pmod{7}$.
5. Two days after Monday is Wednesday.
6. Answer: in $2^{100}$ days it will be Wednesday.

### Third example (harder): the sum of three squares

Prove that the sum of the squares of three consecutive integers is never a perfect square.

**Podatki:** consecutive integers $n - 1$, $n$, $n + 1$
**Iščemo:** a proof that $(n - 1)^2 + n^2 + (n + 1)^2$ is not the square of an integer

:::formula
The quadratic residues modulo $3$ are $0$ and $1$.
:::

**Rešitev:**

1. We simplify the sum (the double products $-2n$ and $+2n$ cancel): $(n - 1)^2 + n^2 + (n + 1)^2 = 3n^2 + 2$.
2. The expression has the term $3n^2$, so the modulus $3$ is a natural choice: $3n^2 + 2 \equiv 2 \pmod{3}$ for every $n$.
3. The square of an integer leaves the remainder $0$ or $1$ modulo $3$: $0^2 = 0$, $1^2 = 1$, $2^2 = 4 \equiv 1$.
4. The sum has the remainder $2$, but a square never does, so the sum cannot be a square.
5. Answer: the sum of the squares of three consecutive integers is never a perfect square (for $n = 1, 2, 3, 4$ we get $5$, $14$, $29$, $50$).

### Fourth example – your turn

Does the equation $x^2 - 5y = 3$ have any solution in integers?

**Podatki:** the equation $x^2 - 5y = 3$, $x$ and $y$ are integers
**Iščemo:** whether a solution exists

:::formula
We write the equation modulo $5$; the term $5y$ is divisible by $5$.
:::

**Rešitev:**

1. We rearrange: $x^2 = 5y + 3$, so $x^2 \equiv 3 \pmod{5}$ must hold.
2. We need to check whether $3$ is a quadratic residue modulo $5$. It is enough to square the remainders $0, 1, 2, 3, 4$.
3. Square them and decide before you look at the solution:

:::premisli
What are the quadratic residues modulo $5$, and what does this say about the equation?
---
$0^2 = 0$, $1^2 = 1$, $2^2 = 4$, $3^2 = 9 \equiv 4$, $4^2 = 16 \equiv 1$. The quadratic residues are $0$, $1$ and $4$; the remainder $3$ is not among them. The equation has no integer solutions.
:::

## Pogoste napake

- **Cancelling as if it were an equation.** From $6x \equiv 6y \pmod{9}$ someone concludes $x \equiv y \pmod{9}$. A counterexample: $x = 0$, $y = 3$ ($6 \cdot 0 = 0$ and $6 \cdot 3 = 18$ are both divisible by $9$, but $0 \not\equiv 3 \pmod{9}$). Because $D(6, 9) = 3$, the correct conclusion is $x \equiv y \pmod{3}$.
- **The exponent reduced by the modulus.** For $2^{10}$ modulo $7$ someone takes $10 \equiv 3$ and gets $2^3 \equiv 1$. Wrong: we reduce the exponent by the **period** of the powers, here $3$. Because $10 = 3 \cdot 3 + 1$, we have $2^{10} \equiv 2$; indeed $1024 = 7 \cdot 146 + 2$.
- **Remainder zero in the exponent.** For $7^{100}$ we have $100 = 4 \cdot 25 + 0$, but someone takes the first term of the period and says $7$. The remainder $0$ corresponds to the last term of the period: $7^{100} \equiv 7^4 \equiv 1$.
- **A negative remainder.** The remainder of $-13$ when divided by $5$ is not $-3$ and not $3$ but $2$, because it must be between $0$ and $4$: $-13 = 5 \cdot (-3) + 2$.
- **Testing only a few numbers.** Anyone who checks only $x = 1, 2, 3$ for $x^2 \equiv 3 \pmod{5}$ does not yet have a proof. Only going through **all** the remainders $0, \ldots, m - 1$ is a proof.

## Povzetek

- $a \equiv b \pmod{m}$ means $m \mid a - b$, so the same remainder on division by $m$; the remainder is always between $0$ and $m - 1$.
- We can add, subtract, multiply and raise to powers congruences with the same modulus. We may divide by $k$ only if $D(k, m) = 1$; otherwise the modulus is reduced to $\frac{m}{D(k, m)}$.
- From some term onwards the remainders of powers repeat with the **period** $p$, and if $D(a, m) = 1$ right from the start. If $a^p \equiv 1$, we divide the exponent by $p$; the remainder $0$ corresponds to $a^p$.
- Quadratic residues: modulo $3$ and $4$ only $0, 1$; modulo $8$ only $0, 1, 4$; a square does not end in $2, 3, 7, 8$.
- An equation has no integer solutions if modulo some number the two sides have no remainder in common.

## Drugače: Z analogijo

Imagine that you have only €$5$ notes in your wallet. Whatever part of a price you cannot cover with notes you pay in coins. For €$47$ you give nine notes and €$2$ in coins, for €$12$ two notes and again €$2$. The prices are “congruent modulo $5$”: you pay the same amount in coins.

When you buy two things, the coins are added together, and any extra ones are exchanged for a note again. So for a sum it is enough to add the remainders. The notes are the “unimportant part” that a congruence throws away.

The hand of a clock does the same: after $12$ hours it is back in the same place. A clock is the modulus $12$, a week the modulus $7$, the last digit the modulus $10$.

## Drugače: Bolj natančno

**Residue classes.** The relation $\equiv \pmod{m}$ is reflexive, symmetric and transitive. So the integers split into $m$ **residue classes** $\{0, 1, \ldots, m - 1\}$, and each contains the numbers with the same remainder. The rules for calculating say that a sum and a product do not depend on the choice of the representative of a class.

**The inverse element.** If $D(a, m) = 1$, then by Bézout's identity there exist integers $x$ and $y$ such that $ax + my = 1$. Modulo $m$ this gives $ax \equiv 1$: the number $x$ is the **inverse element** of the number $a$. We multiply the congruence $ak \equiv al$ by it and get $k \equiv l$. That is why cancelling a number coprime to the modulus is allowed.

**Periodicity of powers.** If $D(a, m) = 1$, all the powers $a^n$ are coprime to $m$. There are finitely many remainders, so $a^i \equiv a^j$ for some $i < j$. We cancel $a^i$ and get $a^{j - i} \equiv 1$: the sequence returns to $1$. If $a$ and $m$ are not coprime, the repetition may start only later (modulo $8$: $2, 4, 0, 0, \ldots$).

## Preveri se

? Two items cost €$47$ and €$12$. The shop assistant says: “$47 \equiv 12 \pmod{5}$.” Which explanation of his claim is correct?
- When divided by $5$, $47$ and $12$ have the same quotient.
~ The quotients are $9$ and $2$. It is the remainder that is the same, not the quotient.
- The difference between the prices is exactly €$5$.
~ The difference is €$35$. A congruence requires the difference to be a multiple of $5$, not exactly $5$.
+ The number $5$ divides the difference $47 - 12 = 35$, so the prices leave the same remainder $2$ when divided by $5$.
> By definition $a \equiv b \pmod{m}$ exactly when $m \mid a - b$. Both prices leave the remainder $2$.

? We have $6x \equiv 6y \pmod{9}$. What happens if we divide both sides by $6$ but leave the modulus as $9$?
- We get the correct congruence $x \equiv y \pmod{9}$.
~ A counterexample: $x = 0$, $y = 3$ satisfy it, but $0 \not\equiv 3 \pmod{9}$. You may cancel only a number that is coprime to the modulus.
+ The conclusion can be wrong; the correct one is $x \equiv y \pmod{3}$, because $D(6, 9) = 3$.
- Nothing special happens, because $6$ and $9$ are both divisible by $3$.
~ Precisely because $6$ and $9$ have the common factor $3$, the modulus is reduced to $\frac{9}{3} = 3$ when we cancel.
> From $ka \equiv kb \pmod{m}$ it follows only that $a \equiv b \pmod{\frac{m}{D(k, m)}}$, here $\frac{9}{3} = 3$.

? The picture shows a “clock” with the remainders on division by $6$. We start at $0$ and jump $4$ forward each time. How many different remainders do we visit?
:::risba skica
opis: A circle with six points labelled 0 to 5 clockwise, with 0 at the top. Arrows lead from 0 to 4, from 4 to 2 and from 2 back to 0. Points 1, 3 and 5 have no arrows.
območje: 0; 0 .. 6; 6
enota: 40
krog: 3; 3 | 2 | siva
puščica: 3; 5 -> 1,268; 2 | | | modra
puščica: 1,268; 2 -> 4,732; 2 | | | modra
puščica: 4,732; 2 -> 3; 5 | | | modra
točka: 3; 5 | 0 | nad
točka: 4,732; 4 | 1 | desno
točka: 4,732; 2 | 2 | desno
točka: 3; 1 | 3 | pod
točka: 1,268; 2 | 4 | levo
točka: 1,268; 4 | 5 | levo
:::
= 3
~ 6 | We would visit all the remainders only if the step and the modulus were coprime. Here $D(4, 6) = 2$.
~ 2 | This is $D(4, 6)$. We visit $\frac{6}{2} = 3$ remainders: $0$, $4$ and $2$.
> The sequence $0, 4, 8 \equiv 2, 12 \equiv 0$ returns to the start after three steps: $\frac{6}{D(4, 6)} = 3$.

? Order the powers by their last digit, from the smallest to the largest.
1. $3^{100}$
2. $3^{41}$
3. $3^{203}$
4. $3^{50}$
> The remainders of the powers $3^n$ on division by $10$ are $3, 9, 7, 1$ and repeat with the period $4$. The exponents $100$, $41$, $203$ and $50$ leave the remainders $0$, $1$, $3$ and $2$ when divided by $4$, so the last digits are $1$, $3$, $7$ and $9$.

? Which remainder on division by $4$ does the sum of the squares of two integers never leave? Enter the remainder.
= 3
~ 2 | The remainder $2$ is possible: $1^2 + 1^2 = 2$.
~ 1 | The remainder $1$ is possible: $1^2 + 0^2 = 1$.
> A square leaves the remainder $0$ or $1$ modulo $4$, so the sum of two leaves $0$, $1$ or $2$, never $3$.

<<RACUN
vrednost: 17 + 28 + 39 | 84
vrednost: mod(100, 7) | 2
vrednost: 23*47 | 1081
vrednost: mod(-13, 5) | 2
vrednost: mod(7^222, 10) | 9
vrednost: mod(7^100, 10) | 1
vrednost: 38*57 + 19*23 | 2603
vrednost: mod(38*57 + 19*23, 10) | 3
vrednost: mod(2^100, 7) | 2
enako: (n-1)^2 + n^2 + (n+1)^2 | 3*n^2 + 2
vrednost: 3*4^2 + 2 | 50
vrednost: mod(2^2, 5) | 4
vrednost: mod(3^2, 5) | 4
vrednost: mod(4^2, 5) | 1
vrednost: mod(2^10, 7) | 2
vrednost: 7*146 + 2 | 1024
vrednost: mod(3^100, 10) | 1
vrednost: mod(3^41, 10) | 3
vrednost: mod(3^203, 10) | 7
vrednost: mod(3^50, 10) | 9
vrednost: 47 - 12 | 35
vrednost: 6/gcd(4, 6) | 3
vrednost: 12/gcd(8, 12) | 3
>>

:::simboli
a, b | the integers we compare; in the simulation the start $a$ and the step $b$ | | 
c, d | the second pair of congruent numbers | | 
m | modulus | | | a natural number
n | natural exponent; in the third example the middle one of the three numbers | | 
k | integer: the factor we cancel; in $a^{pk + s}$ the quotient when the exponent is divided by the period | | 
r | remainder on division by $m$ | | | $0 \leq r \leq m - 1$
p | period of the remainders of powers | | | $a^p \equiv 1 \pmod{m}$
s | remainder when the exponent is divided by the period | | 
x, y | integer unknowns | | 
:::
