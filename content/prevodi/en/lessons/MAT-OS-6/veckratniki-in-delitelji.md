---
izvirnik: 798a6018547b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nika is putting together a rhythm for the school band in a music app on her phone. A verse of the song lasts $24$ beats (the pulses you count while listening). The app divides it into **bars**, and every bar has the same number of beats. If the last bar is incomplete, the app reports an error. How many beats can a bar have so that the verse divides with no remainder?

At the same time Nika has to set the bass drum, which hits on every fourth beat. On which beats will she hear it? The first question is answered by the **divisors** of the number $24$, the second by the **multiples** of the number $4$. At the end Nika will tune the bass guitar too, and there a short way of writing a product, the **power**, will come in handy.

## Razlaga

**1. Drum hits on a line.** Let us draw the beats of the verse on a number line. The drum starts at $0$ and jumps forward by $4$ beats each time:

:::risba premica
opis: A number line from 0 to 24 with marks at every 4 units. Six equal jumps of 4: from 0 to 4, to 8, to 12, to 16, to 20 and to 24. The drum hits on these numbers.
od: 0
do: 24
oznake: 4
skok: 0 -> 4
skok: 4 -> 8
skok: 8 -> 12
skok: 12 -> 16
skok: 16 -> 20
skok: 20 -> 24
:::

The drum hits on beats $4, 8, 12, 16, 20, 24$. These are the numbers from the $4$ times table: $4 \cdot 1$, $4 \cdot 2$, $4 \cdot 3$ and so on. We call them the **multiples** of the number $4$.

If the song were longer, the drum would keep jumping without end. So there are **infinitely many** multiples. The smallest multiple of $4$ is $4$ itself.

:::premisli
Does the drum hit on beat $30$? Predict by looking at the jumps, then check by dividing.
---
No. $30 : 4 = 7$, remainder $2$. The jumps land on $28$ and then on $32$, and they skip beat $30$. A number is a multiple of $4$ only if dividing it by $4$ leaves no remainder.
:::

**2. Bars as rectangles.** Now let us arrange the $24$ beats in rows, where each row is one bar. With $4$ beats in a bar we get $6$ rows:

:::risba mreža
opis: A rectangle made of 24 squares: 6 rows of 4 squares. Each row is a bar with 4 beats.
vrstic: 6
stolpcev: 4
spodaj: 4 beats in a bar
desno: 6 bars
:::

The rectangle works out because $24 = 4 \cdot 6$. You can make other rectangles from $24$ squares too. Each one gives one pair:

| beats in a bar | bars | written as |
|---|---|---|
| $1$ or $24$ | $24$ or $1$ | $24 = 1 \cdot 24$ |
| $2$ or $12$ | $12$ or $2$ | $24 = 2 \cdot 12$ |
| $3$ or $8$ | $8$ or $3$ | $24 = 3 \cdot 8$ |
| $4$ or $6$ | $6$ or $4$ | $24 = 4 \cdot 6$ |

It does not work with $5$ beats in a bar: $24 : 5 = 4$, remainder $4$, so the last bar would be incomplete. The numbers that divide $24$ with no remainder are the **divisors** of $24$. There are **finitely many** of them: they always include $1$ and the number itself, and none of them is greater than the number.

In the simulation below (“Divisors as rectangles”), set the number to $24$, then to $13$. Notice: you can arrange $24$ into several rectangles, but $13$ only into one row, because its only divisors are $1$ and $13$.

**3. One equality, two names.** The statement $24 = 4 \cdot 6$ says two things at once: $24$ is a multiple of $4$, and $4$ is a divisor of $24$. You get multiples by multiplying, so they are not smaller than the number. You get divisors by dividing, so they are not greater than the number.

**4. Writing it with symbols.** The number $a$ is a multiple of the number $b$ if $a = b \cdot n$ for some natural number $n$. Then $b$ is a divisor of $a$. We denote the set of multiples by $V$ and the set of divisors by $D$:

$$V_4 = \{4, 8, 12, 16, 20, 24, \dots\}$$

$$D_{24} = \{1, 2, 3, 4, 6, 8, 12, 24\}$$

**5. How to find all the divisors.** Divisors come in pairs, like the sides of a rectangle. Try $1, 2, 3, \dots$ and for every division that works out, write down both factors. For $36$:

$$36 = 1 \cdot 36 = 2 \cdot 18 = 3 \cdot 12 = 4 \cdot 9 = 6 \cdot 6$$

The number $5$ does not divide $36$ (remainder $1$). At $6 \cdot 6$ the factors meet, so you stop. Larger candidates would only give pairs you already have, for example $9 \cdot 4$. So: $D_{36} = \{1, 2, 3, 4, 6, 9, 12, 18, 36\}$.

**6. Power: a short way of writing a product.** The A string on a bass guitar vibrates $55$ times per second; we say $55$ hertz ($\mathrm{Hz}$). A note that is **an octave higher** vibrates twice as fast. Nika goes up by octaves:

| octaves higher | frequency in Hz | written as |
|---|---|---|
| $1$ | $110$ | $55 \cdot 2$ |
| $2$ | $220$ | $55 \cdot 2 \cdot 2$ |
| $3$ | $440$ | $55 \cdot 2 \cdot 2 \cdot 2$ |

The note $440\,\mathrm{Hz}$ is the note of a tuning fork, which we use to tune instruments. We write the product of equal factors $2 \cdot 2 \cdot 2$ more briefly as $2^3$, so $440 = 55 \cdot 2^3$. In general:

$$a^n = \underbrace{a \cdot a \cdot \ldots \cdot a}_{n \text{ factors}}$$

The number $a$ is the **base**, and $n$ is the **exponent**, which tells you how many equal factors we multiply. We read $2^3$ as “two to the power of three”; $a^2$ is also called the square of $a$, and $a^3$ its cube. We have $a^1 = a$. A million, which has six zeros, is $10^6$.

The exponent is not a factor: $2^3 = 2 \cdot 2 \cdot 2 = 8$, not $2 \cdot 3 = 6$. You work out a power **before multiplication**. The order is: brackets, powers, multiplication and division, addition and subtraction. So $3 \cdot 2^3 = 3 \cdot 8 = 24$, while $(3 \cdot 2)^3$ is $6^3 = 216$.

:::premisli
Lana claims that $2^5$ and $5^2$ are equal, because both contain the same two numbers. Is she right? Predict, then work it out.
---
No. $2^5 = 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 = 32$, $5^2 = 5 \cdot 5 = 25$. The base and the exponent have different roles, so you must not swap them. Among different natural numbers it works for only one pair: $2^4 = 4^2 = 16$.
:::

## Rešeni primeri

### Example 1: multiples and divisors

Write the first six multiples of $7$ and all the divisors of $28$.

**Podatki:** the number $7$ (first six multiples), the number $28$ (all the divisors)
**Iščemo:** the first six elements of the set $V_7$ and the set $D_{28}$

:::formula
Multiples of $b$: $b \cdot 1,\ b \cdot 2,\ b \cdot 3,\ \dots$; we look for the divisors of $a$ as pairs $a = b \cdot c$.
:::

**Rešitev:**

1. We multiply $7$ by $1, 2, 3, 4, 5, 6$, because the multiples of a number come from its times table: $7, 14, 21, 28, 35, 42$.
2. We look for the divisors of $28$ in pairs: $28 = 1 \cdot 28 = 2 \cdot 14 = 4 \cdot 7$.
3. The numbers $3$ and $5$ do not divide $28$ (remainders $1$ and $3$), and neither does $6$. Divisors greater than $6$ have a partner less than $6$, and we already have these pairs ($7$ with $4$, $14$ with $2$, $28$ with $1$). So we stop.
4. Answer: $V_7 = \{7, 14, 21, 28, 35, 42, \dots\}$ and $D_{28} = \{1, 2, 4, 7, 14, 28\}$. The number $28$ is a multiple of $7$, and at the same time $7$ is a divisor of $28$.

### Example 2: powers

a) Write the product $7 \cdot 7 \cdot 7 \cdot 7$ as a power and work it out. b) Work out $2^5$, $5^2$ and $3 \cdot 2^3$.

**Podatki:** a) the product $7 \cdot 7 \cdot 7 \cdot 7$; b) the expressions $2^5$, $5^2$ and $3 \cdot 2^3$
**Iščemo:** a) the product written as a power and its value; b) the values of the three expressions

:::formula
$a^n$ is the product of $n$ equal factors $a$; we work out a power before multiplication.
:::

**Rešitev:**

1. a) The factor $7$ occurs four times, so the base is $7$ and the exponent $4$: $7 \cdot 7 \cdot 7 \cdot 7 = 7^4$.
2. a) We multiply step by step: $7 \cdot 7 = 49$, $49 \cdot 7 = 343$, $343 \cdot 7 = 2\,401$.
3. b) $2^5 = 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 = 32$ and $5^2 = 5 \cdot 5 = 25$, so $2^5 \ne 5^2$.
4. b) In $3 \cdot 2^3$ the power comes first: $2^3 = 8$, then $3 \cdot 8 = 24$.
5. Answer: a) $7^4 = 2\,401$; b) $32$; $25$ and $24$.

### Example 3: a choir

A choir has $36$ singers. The conductor wants to arrange them in rows of equal length so that nobody is left over. Each row should have at least $3$ and at most $12$ singers. How many singers can there be in a row, and how many rows are there?

**Podatki:** $36$ singers, rows of equal length, from $3$ to $12$ singers in a row
**Iščemo:** the possible number of singers in a row and the number of rows

:::formula
The number of singers in a row must be a divisor of $36$; the number of rows is the quotient $36 : (\text{singers in a row})$.
:::

**Rešitev:**

1. The number in a row must be a divisor of $36$, otherwise the last row would be incomplete.
2. The divisors in pairs: $36 = 1 \cdot 36 = 2 \cdot 18 = 3 \cdot 12 = 4 \cdot 9 = 6 \cdot 6$, so $D_{36} = \{1, 2, 3, 4, 6, 9, 12, 18, 36\}$.
3. The divisors from $3$ to $12$ are $3, 4, 6, 9, 12$.
4. For each one work out the number of rows as well, then check:

:::premisli
How many rows are there with $3$, $4$, $6$, $9$ and $12$ singers in a row? Predict the answer from the pairs in step 2 without dividing, then check.
---
$36 : 3 = 12$, $36 : 4 = 9$, $36 : 6 = 6$, $36 : 9 = 4$, $36 : 12 = 3$. The choir can stand in $12$, $9$, $6$, $4$ or $3$ rows. The number of rows is always the partner from the pair.
:::

## Pogoste napake

- **Forgetting $1$ and the number itself.** For $20$ someone writes $\{2, 4, 5, 10\}$, because $1$ and $20$ seem “too easy”. But $20 : 1 = 20$ and $20 : 20 = 1$ both work out exactly. Correct: $D_{20} = \{1, 2, 4, 5, 10, 20\}$.
- **Mixing up multiples and divisors.** “The multiples of $6$ are $1, 2, 3, 6$.” These are the divisors, which you get by dividing. You get multiples by multiplying, and they are not smaller than the number: $6, 12, 18, \dots$
- **A forgotten partner.** For $36$ someone finds $1, 2, 3, 4, 6$ and stops. Every divisor has a partner: from $36 = 4 \cdot 9$ it follows that $9$ is a divisor too. With every division, write down the quotient as well.
- **The exponent as a factor.** “$2^3 = 2 \cdot 3 = 6$.” The exponent tells you how many equal factors to write: $2^3 = 2 \cdot 2 \cdot 2 = 8$.
- **The power after the multiplication.** “$3 \cdot 2^3 = 6^3 = 216$.” The power comes before the multiplication: $3 \cdot 2^3 = 3 \cdot 8 = 24$. You multiply first only if the product is in brackets.

## Povzetek

- The multiples of $b$ are $b \cdot 1, b \cdot 2, b \cdot 3, \dots$ (the set $V_b$); there are infinitely many, and the smallest is $b$.
- The divisors of $a$ are the numbers that divide $a$ with no remainder (the set $D_a$); there are finitely many, and they always include $1$ and $a$.
- From $a = b \cdot n$ it follows that $a$ is a multiple of $b$ and $b$ is a divisor of $a$.
- You look for divisors in pairs until the factors meet: $36 = 1 \cdot 36 = 2 \cdot 18 = 3 \cdot 12 = 4 \cdot 9 = 6 \cdot 6$.
- The power $a^n$ is the product of $n$ equal factors $a$ (base $a$, exponent $n$); $2^3 = 8$, not $6$; $2^5 \ne 5^2$.
- Order: brackets, powers, multiplication and division, addition and subtraction.

## Drugače: Z analogijo

**Multiples are like steps on paving stones.** If you always step on every third stone, you step on $3, 6, 9, 12, \dots$ You never step on stone $10$, because $10$ is not a multiple of $3$.

**Divisors are like cutting a ribbon.** You cut a ribbon $24\,\mathrm{cm}$ long into equal pieces of a whole number of centimetres. The pieces can be $1, 2, 3, 4, 6, 8, 12$ or $24\,\mathrm{cm}$ long, and these are the divisors of $24$. With pieces of $5\,\mathrm{cm}$ there would be $4\,\mathrm{cm}$ left over.

**An exponent is like a repeat sign in sheet music.** A repeat sign tells you how many times to play the same part, so it does not have to be written several times. An exponent tells you how many times to write the same factor: $2^5$ means five factors $2$, so $2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 = 32$.

## Drugače: Iz vsakdanjega življenja

**Paying.** If you only have $20$ € notes, you can pay $20$ €, $40$ €, $60$ € … These are the multiples of $20$. You cannot pay $70$ € with them without getting change.

**Fair sharing.** You can share $24$ sweets with no remainder between $2, 3, 4, 6, 8, 12$ or $24$ children, because these are divisors of $24$. It does not work with $5$ children: $24 : 5 = 4$, remainder $4$.

**The fast growth of powers.** You fold a sheet of paper: after one fold there are $2$ layers, after two $4$, after three $8$, after four $16 = 2^4$. A chessboard has $8$ rows of $8$ squares, so $8^2 = 64$ squares.

## Preveri se

? Three of these numbers are divisors of $20$, one does not belong. Which one?
- $1$
~ Perhaps $1$ seems “too easy” to be a divisor. But $20 : 1 = 20$ with no remainder; $1$ divides every number.
- $5$
~ Perhaps it confuses you that $5$ is odd and $20$ is even. An odd number can divide an even one: $20 = 5 \cdot 4$.
- $20$
~ Every number divides itself: $20 : 20 = 1$.
+ $40$
> $D_{20} = \{1, 2, 4, 5, 10, 20\}$. The number $40 = 20 \cdot 2$ is a multiple of $20$, not a divisor.

? A bass drum hits on the beats where the jumps on the line land. The first hit is at the first landing. On which beat is the **ninth** hit?
:::risba premica
opis: A number line from 0 to 18 with marks at every 3 units. Six equal jumps of 3: from 0 to 3, to 6, to 9, to 12, to 15 and to 18.
od: 0
do: 18
oznake: 3
skok: 0 -> 3
skok: 3 -> 6
skok: 6 -> 9
skok: 9 -> 12
skok: 12 -> 15
skok: 15 -> 18
:::
= 27
~ 12 | You added $3$ to nine. The hits are multiples of $3$, so you multiply: $3 \cdot 9$.
~ 24 | This is the eighth hit, $3 \cdot 8$. The ninth is one jump further.
~ 30 | This is the tenth hit, $3 \cdot 10$.
> The jumps are $3$ long, and the hits are at the multiples of $3$: the ninth is on beat $3 \cdot 9 = 27$.

? The frequency of a note is $55 \cdot 2^3\,\mathrm{Hz}$. You increase the exponent by $1$. What happens to the frequency?
- It increases by $1\,\mathrm{Hz}$.
~ The exponent is not something you add: a larger exponent means one more factor, not one more unit.
- It increases by $2\,\mathrm{Hz}$.
~ You added the base $2$. An extra factor $2$ means multiplying by $2$.
+ It doubles: the note is an octave higher.
> $55 \cdot 2^4 = 55 \cdot 16 = 880$, which is twice $440$. One more factor $2$ doubles the value.

? Lana works out $5 + 2 \cdot 3^2$. Step 1: $3^2 = 9$. Step 2: $5 + 2 = 7$. Step 3: $7 \cdot 9 = 63$. Which step is wrong?
- Step 1
~ $3^2 = 3 \cdot 3 = 9$ is correct. The wrong version would be $3 \cdot 2 = 6$.
+ Step 2
- Step 3
~ $7 \cdot 9 = 63$ is worked out correctly, but the mistake was made one step earlier.
- All the steps are correct.
~ Adding before multiplying breaks the order of operations.
> After the power comes multiplication, and only then addition: $2 \cdot 9 = 18$, then $5 + 18 = 23$.

? Put the steps for finding all the divisors of $30$ in order.
1. Try $1$: $30 = 1 \cdot 30$, write down $1$ and $30$.
2. Try $2$ and $3$: write down the pairs $2 \cdot 15$ and $3 \cdot 10$.
3. Try $4$: the remainder is $2$, so $4$ is not a divisor.
4. Try $5$: write down the pair $5 \cdot 6$.
5. The next candidate $6$ is already a partner, so stop: $D_{30} = \{1, 2, 3, 5, 6, 10, 15, 30\}$.
> You try candidates from the smallest upwards and write down whole pairs. When you reach a number that is already a partner, you have found them all.

:::simboli
V_4, V_7 | set of multiples of a number | | | $V_4$: the multiples of $4$
D_{24}, D_{28}, D_{36} | set of divisors of a number | | | $D_{24}$: the divisors of $24$
a | number (a multiple), in a power the base | a = b \cdot n | | in $a^n$ the base of the power
b | a divisor of $a$ | | | $a : b$ works out with no remainder
c | the other divisor in the pair | | | in $a = b \cdot c$
n | natural number; in a power the exponent | | | the number of equal factors
:::

<<RACUN
vrednost: 7*6 | 42
vrednost: 4*6 | 24
vrednost: 7^4 | 2401
vrednost: 2^5 | 32
vrednost: 5^2 | 25
vrednost: 3*2^3 | 24
vrednost: (3*2)^3 | 216
vrednost: 55*2^3 | 440
vrednost: 55*2^4 | 880
vrednost: 36/3 | 12
vrednost: 36/4 | 9
vrednost: 36/9 | 4
vrednost: 36/12 | 3
vrednost: 3*9 | 27
vrednost: 5+2*3^2 | 23
vrednost: 2^4 | 16
>>
