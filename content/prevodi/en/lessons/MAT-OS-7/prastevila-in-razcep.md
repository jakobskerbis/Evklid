---
izvirnik: ef307fd95bed
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Tjaša is helping the PE teacher on sports day. There are $84$ pupils on the playing field. She has to divide them into teams of equal size, and nobody may be left without a team. A team should have from $5$ to $15$ players. Which sizes are possible?

Tjaša could simply try numbers at random: $5$ each? $8$ each? $10$ each? It is quicker if she knows which “building blocks” the number $84$ is made of. These building blocks are **prime numbers**. Once she writes the number as a product of primes, she sees all the possible team sizes at once.

The next year $89$ pupils come to sports day. This time Tjaša cannot find any team size, except one single team with everyone or “teams” of one pupil each. By the end of the lesson you will understand why the number $89$ is so stubborn.

You will soon need prime factorisation: for the highest common factor (HCF), for the lowest common multiple (LCM) and for simplifying fractions.

## Razlaga

**A tempting mistake: “An odd number is a prime number.”** At first Tjaša thinks: $84$ is even, so it can be divided, and $89$ is odd, so it cannot. This idea is wrong. The number $9$ is odd, yet $9 = 3 \cdot 3$. $15 = 3 \cdot 5$ and $21 = 3 \cdot 7$ are also odd numbers that can be divided. Being odd only tells us that a number is not divisible by $2$.

**What a prime number really is.** A **divisor** of a number is a number by which we can divide it without a remainder. A natural number greater than $1$ is a **prime number** if it has exactly two divisors: $1$ and itself. The first prime numbers are $2, 3, 5, 7, 11, 13, 17, 19, 23, 29$. The number $2$ is the only even prime number.

A number greater than $1$ that is not prime is a **composite number**. It has at least three divisors. The number $1$ is neither prime nor composite, because it has only one divisor.

:::premisli
Is $51$ a prime number? Predict, then check with the digit sum.
---
It is not. The digit sum is $5 + 1 = 6$, which is divisible by $3$. So $51$ is also divisible by $3$: $51 = 3 \cdot 17$.
:::

**How to check whether a number is prime.** We try dividing by the prime numbers in order: $2, 3, 5, 7, \dots$ Divisibility rules help: by $2$ if the last digit is even; by $3$ if the digit sum is divisible by $3$; by $5$ if the last digit is $0$ or $5$. There is no simple rule for $7$, so we just divide.

For $89$: it is not even, the digit sum $17$ is not divisible by $3$, it does not end in $0$ or $5$, and dividing by $7$ leaves a remainder of $5$.

:::premisli
For $89$ we tried $2$, $3$, $5$ and $7$. Why do we not need to try $11$, $13$ and larger primes too?
---
If $89$ were a product of two numbers that are both at least $11$, the product would be at least $11 \cdot 11 = 121$, which is more than $89$. So at least one factor would have to be smaller than $11$, and we have already tried those. So $89$ is a prime number.
:::

The rule for all numbers: we try dividing only by those primes $p$ for which $p \cdot p$ is at most as large as the number.

**A second mistake: “Every way of writing a number as a multiplication is a prime factorisation.”** $84 = 4 \cdot 21$ is a correct calculation, but it is not yet a prime factorisation. Neither $4$ nor $21$ is prime. A **prime factorisation** is a number written as a product of prime numbers only. We call these primes **prime factors**. Every composite number has a prime factorisation.

**Method.** We divide the number by the smallest prime by which it is divisible. We divide by the same prime as long as we can, then move on to the next one. We stop at $1$. For $84$ it looks like this:

| Number | Divide by | Result |
|---|---|---|
| $84$ | $2$ | $42$ |
| $42$ | $2$ | $21$ |
| $21$ | $3$ | $7$ |
| $7$ | $7$ | $1$ |

The prime factors are in the middle column: $84 = 2 \cdot 2 \cdot 3 \cdot 7$. We write equal factors in a shorter way with a **power**: $2 \cdot 2 = 2^2$, so $84 = 2^2 \cdot 3 \cdot 7$. The small raised number tells us how many times the factor is repeated.

**There is only one prime factorisation.** Miha starts differently: $84 = 6 \cdot 14$, then $6 = 2 \cdot 3$ and $14 = 2 \cdot 7$. He gets the same prime factors $2, 2, 3, 7$, only in a different order. Whatever the start, the prime factorisation is always the same (apart from the order).

In the simulation below, “Prime factorisation”, set $360$ and press “Factorise differently” several times. Watch: the tree is different every time, but the coloured circles at the ends of the branches are always the same primes.

**What the prime factorisation tells Tjaša.** Every divisor of the number $84$ greater than $1$ is a product of some of its prime factors (or just one of them). From $2, 2, 3, 7$ she builds sizes between $5$ and $15$: $2 \cdot 3 = 6$, $7$, $2 \cdot 2 \cdot 3 = 12$ and $2 \cdot 7 = 14$. The number $89$, however, is prime, so it only has the divisors $1$ and $89$.

## Rešeni primeri

### Example 1 (easier): the minutes of a football match

A football match lasts $90$ minutes. Write the number $90$ as a product of prime factors.

**Podatki:** the number $90$
**Iščemo:** the prime factorisation of $90$

:::formula
Divide by the smallest prime by which the number is divisible until you get $1$. The prime factors are all the numbers you divided by.
:::

**Rešitev:**

1. $90$ is even, so we divide by $2$: $90 : 2 = 45$.
2. $45$ is odd; the digit sum $4 + 5 = 9$ is divisible by $3$: $45 : 3 = 15$.
3. $15$ is also divisible by $3$, because $1 + 5 = 6$: $15 : 3 = 5$.
4. $5$ is prime: $5 : 5 = 1$. We stop here.
5. We check by multiplying: $2 \cdot 3 \cdot 3 \cdot 5 = 90$.

The prime factorisation is $90 = 2 \cdot 3^2 \cdot 5$.

### Example 2: a race number

In a city run the runner Ema has the race number $119$. She says that it is a prime number, because it cannot be divided by $2$, by $3$ or by $5$. Is she right? If not, write $119$ as a product of prime factors.

**Podatki:** the number $119$; not divisible by $2$, $3$ and $5$
**Iščemo:** whether $119$ is prime; if not, its prime factorisation

:::formula
Divide by the primes $p$ in order as long as $p \cdot p$ is at most as large as the number. If none of them divides the number, it is prime.
:::

**Rešitev:**

1. Up to which prime do we have to try? $11 \cdot 11 = 121$, which is more than $119$. It is enough to try $2$, $3$, $5$ and $7$.
2. The number is not divisible by $2$, $3$ and $5$; the digit sum is $1 + 1 + 9 = 11$, so it is indeed not divisible by $3$.
3. That leaves $7$, for which there is no rule, so we divide: $119 : 7 = 17$. The division leaves no remainder.
4. $17$ is prime, so the factorisation is finished: $7 \cdot 17 = 119$.

Ema is not right. The number $119$ is composite, and its prime factorisation is $119 = 7 \cdot 17$.

### Example 3 (harder): balls in nets

A coach has $126$ tennis balls. He wants to put them into nets so that every net has the same number of balls, from $10$ to $20$. No ball may be left over. How many balls can there be in one net?

**Podatki:** $126$ balls; the same number of balls in every net, from $10$ to $20$; no remainder
**Iščemo:** the possible numbers of balls in one net

:::formula
The number of balls in a net must be a divisor of the number $126$. Every divisor greater than $1$ is a product of some of the prime factors of the number.
:::

**Rešitev:**

1. We factorise $126$: $126 : 2 = 63$, $63 : 3 = 21$, $21 : 3 = 7$, $7 : 7 = 1$.
2. So $126 = 2 \cdot 3^2 \cdot 7$, and the prime factors are $2, 3, 3, 7$.
3. From them we build products between $10$ and $20$: $2 \cdot 7 = 14$ and $2 \cdot 3 \cdot 3 = 18$. The other products are too small (for example $3 \cdot 3 = 9$) or too large ($3 \cdot 7 = 21$).
4. We check: $126 : 14 = 9$ and $126 : 18 = 7$.

There can be $14$ balls in one net (he needs $9$ nets) or $18$ balls (he needs $7$ nets).

### Example 4: your turn

There are $168$ players at a chess tournament. Write $168$ as a product of prime factors.

**Podatki:** the number $168$
**Iščemo:** the prime factorisation of $168$

:::formula
Divide by the smallest possible prime until you get $1$.
:::

**Rešitev:**

1. $168 : 2 = 84$, because $168$ is even.
2. $84 : 2 = 42$ and $42 : 2 = 21$; both numbers are even.
3. $21$ is odd. Continue yourself: which prime do you divide by, what do you get and what is the prime factorisation?

:::premisli
How does it continue, and what is the prime factorisation of $168$?
---
$21 : 3 = 7$ and $7 : 7 = 1$. We divided three times by $2$, once by $3$ and once by $7$, so $168 = 2^3 \cdot 3 \cdot 7$. Check: $8 \cdot 3 \cdot 7 = 168$.
:::

## Pogoste napake

- **“Odd means prime.”** A pupil says that $21$ is prime because it is not even. Being odd only rules out the divisor $2$. Try $3$, $5$, $7$ too: $21 = 3 \cdot 7$.
- **“The number $1$ is prime.”** It seems that $1$ is divisible only by $1$ and by itself. But this is one and the same divisor, and a prime number has exactly two. So $1$ is not prime.
- **Stopping too soon.** A pupil checks only $2$, $3$ and $5$ and declares $91$ or $119$ to be prime. You have to try all the primes $p$ for which $p \cdot p$ is at most as large as the number, so $7$ as well: $91 = 7 \cdot 13$.
- **An unfinished factorisation.** $84 = 4 \cdot 21$ is not a prime factorisation, because $4$ and $21$ are not prime. Keep splitting until all the factors are prime.
- **Reading a power wrongly.** A pupil reads $2^3$ as $2 \cdot 3 = 6$. The power $2^3$ means $2 \cdot 2 \cdot 2 = 8$. Always check the factorisation by multiplying.

## Povzetek

- A prime number is a natural number greater than $1$ with exactly two divisors: $1$ and itself. The first ones are $2, 3, 5, 7, 11, 13$.
- $1$ is not prime; $2$ is the only even prime number. An odd number is not necessarily prime.
- Is a number prime? Divide by the primes $p$ as long as $p \cdot p$ is at most as large as the number.
- Prime factorisation: divide by the smallest possible prime until you get $1$. There is only one prime factorisation (apart from the order).
- We write equal factors with a power: $84 = 2^2 \cdot 3 \cdot 7$. Check the result by multiplying.
- Every divisor of a number greater than $1$ is a product of some of its prime factors.

## Drugače: Kot zgodba

Jan and Lara are playing a card game. On every card there is a prime number: $2$, $3$, $5$, $7$ and so on, and there are plenty of each. Anyone who wants to “buy” a number must lay down cards whose product is that number.

Lara wants to buy $60$. She lays down $2$ and $30$. “There is no card $30$,” says Jan, “$30$ is not prime.” Lara replaces $30$ with the cards $2$, $3$ and $5$. Now $2, 2, 3, 5$ are on the table, and indeed: $2 \cdot 2 \cdot 3 \cdot 5 = 60$.

Jan buys the same number in his own way. He starts with $3$ and $20$, then replaces $20$ with $2$, $2$ and $5$. When they compare their cards, they find that both hands have the same four cards. However many times they try, they always get $2, 2, 3, 5$. Every number has its own single “hand” of cards.

Then Lara suggests adding a card $1$. Jan laughs: “With it you could make every hand longer for ever, $1 \cdot 1 \cdot 2 \cdot 2 \cdot 3 \cdot 5$ is still $60$.” That is why there is no card $1$ in the game, just as $1$ is not a prime number.

At the end Lara tries to buy $13$. She needs just one card, $13$. There is no other way, because $13$ is prime.

## Drugače: Korak za korakom s številkami

The prime factorisation of $1\,260$, row by row. The last column tells you why we chose this divisor.

| Number | Divide by | Result | Why |
|---|---|---|---|
| $1\,260$ | $2$ | $630$ | even |
| $630$ | $2$ | $315$ | even |
| $315$ | $3$ | $105$ | $3 + 1 + 5 = 9$ |
| $105$ | $3$ | $35$ | $1 + 0 + 5 = 6$ |
| $35$ | $5$ | $7$ | ends in $5$ |
| $7$ | $7$ | $1$ | prime |

1. Read the middle column: $2, 2, 3, 3, 5, 7$.
2. Combine equal factors with a power: $1\,260 = 2^2 \cdot 3^2 \cdot 5 \cdot 7$.
3. Check by multiplying: $4 \cdot 9 = 36$, $36 \cdot 5 = 180$, $180 \cdot 7 = 1\,260$.

The order of the rules is always the same: first $2$ as long as it works, then $3$, then $5$, then $7$, $11$ and so on.

## Preveri se

? Which of the numbers $2$, $17$, $23$, $27$ is not prime?
- $2$
~ $2$ is even, but its only divisors are $1$ and $2$. It is the only even prime number.
- $23$
~ $23$ is not divisible by $2$, $3$ or $5$, and $5 \cdot 5 = 25$ is already more than $23$. So it is prime.
+ $27$
- $17$
~ The only divisors of $17$ are $1$ and $17$, so it is prime.
> $27 = 3 \cdot 3 \cdot 3$ is a composite number. The other three are prime. Careful: $27$ is odd, but it is still not prime.

? Which of these is the prime factorisation of $150$?
- $2 \cdot 75$
~ $75$ is not prime ($75 = 3 \cdot 5 \cdot 5$), so the factorisation is not finished yet.
- $2 \cdot 3 \cdot 25$
~ $25 = 5 \cdot 5$ is not prime. The factorisation must contain only prime factors.
+ $2 \cdot 3 \cdot 5^2$
- $2 \cdot 3^2 \cdot 5$
~ This gives $2 \cdot 9 \cdot 5 = 90$. You put the power on the wrong factor; check by multiplying.
> $150 : 2 = 75$, $75 : 3 = 25$, $25 : 5 = 5$, $5 : 5 = 1$. So $150 = 2 \cdot 3 \cdot 5^2$.

? The prime factors of a number are $2$, $3$, $3$ and $5$. What is therefore certainly true?
- The number is odd, because three of the four prime factors are odd.
~ A single factor $2$ is enough to make the product even. The number is even.
- The number is divisible by $4$.
~ To be divisible by $4 = 2 \cdot 2$ it would need two factors $2$, but there is only one in the factorisation.
+ The number is divisible by $18$.
- The number is divisible by $7$.
~ If $7$ is not among the prime factors, the number is not divisible by $7$. There is only one factorisation, so there are no other prime factors.
> $18 = 2 \cdot 3 \cdot 3$, and all these factors are in the factorisation. The number is $90$, and $90 : 18 = 5$.

? Žan is checking whether $91$ is prime. (1) $91$ is not even, so it is not divisible by $2$. (2) $9 + 1 = 10$, so it is not divisible by $3$. (3) It does not end in $0$ or $5$, so it is not divisible by $5$. (4) So $91$ is prime. Which step is wrong?
- Step (1)
~ An odd number is indeed not divisible by $2$; this step is right.
- Step (2)
~ The digit sum $10$ is not divisible by $3$, so $91$ is indeed not divisible by $3$.
- Step (3)
~ The rule for $5$ is used correctly.
+ Step (4)
> Because $7 \cdot 7 = 49$ is less than $91$, Žan must also try $7$. And indeed: $91 = 7 \cdot 13$, so $91$ is not prime.

? There are $72$ players at a volleyball tournament. The organiser wants teams of equal size with $6$ to $10$ players and nobody left over. Which team sizes are possible? ($72 = 2^3 \cdot 3^2$)
- Only $6$ and $9$
~ You forgot $2 \cdot 2 \cdot 2 = 8$. The power $2^3$ means three factors $2$.
+ $6$, $8$ and $9$
- $6$, $7$, $8$, $9$ and $10$
~ $7$ and $10 = 2 \cdot 5$ are not products of prime factors of $72$, so dividing leaves a remainder.
- None, because $72$ is even.
~ Being even does not prevent division, quite the opposite: $72$ has many divisors.
> From $2, 2, 2, 3, 3$ we get $6 = 2 \cdot 3$, $8 = 2 \cdot 2 \cdot 2$ and $9 = 3 \cdot 3$. Indeed: $72 : 6 = 12$, $72 : 8 = 9$, $72 : 9 = 8$.

:::simboli
p | prime number | | | we divide as long as p · p is at most as large as the number
:::
