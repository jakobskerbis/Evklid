---
izvirnik: 08f477870154
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle to begin with. For $25!$, the product of all the natural numbers from $1$ to $25$, the calculator on your phone displays only $1.551121004 \cdot 10^{25}$. The number has $26$ digits, but the screen shows ten of them. How many zeros does $25!$ end in?

Have a go before you read on. Hint: each zero at the end comes from one pair $2 \cdot 5$. Is the answer $2$, because there are only two multiples of the number $10$ up to $25$? Or $5$, because that is how many multiples of the number $5$ there are? You will find the solution in the explanation.

Competition problems like to disguise this question: the highest power of the number $12$ that divides $50!$; the smallest $n$ for which $243$ divides $7^n - 1$. The core is always the same. We are not interested in *whether* a prime divides a number but *how many times*.

## Razlaga

**1. From “does it divide” to “how many times does it divide”.** With divisibility you asked whether $2 \mid 40$. The answer is yes or no. Now we ask for more: how many times in a row can we halve $40$? $40 \to 20 \to 10 \to 5$, so three times.

This number is called the **exponent of the prime** $p$ in the number $n$ or the **$p$-adic valuation**, written $v_p(n)$. It is the largest $k$ for which $p^k \mid n$. You can read it straight from the factorisation as the exponent: $40 = 2^3 \cdot 5$, so $v_2(40) = 3$ and $v_5(40) = 1$. If $p \nmid n$, then $v_p(n) = 0$.

| $n$ | factorisation | does $2 \mid n$? | $v_2(n)$ |
|---|---|---|---|
| $40$ | $2^3 \cdot 5$ | yes | $3$ |
| $45$ | $3^2 \cdot 5$ | no | $0$ |
| $96$ | $2^5 \cdot 3$ | yes | $5$ |
| $1024$ | $2^{10}$ | yes | $10$ |

The “does” column separates only $45$ from the others. The $v_2$ column tells all four numbers apart. A phone calculates in binary: $96 = 1100000_2$ ends in five zeros, because $v_2(96) = 5$. In decimal notation each zero needs one factor $2$ and one factor $5$, so the number of zeros at the end is $\min(v_2(n), v_5(n))$.

**2. Rules for calculating.** In multiplication the exponents in the factorisation add up:

$$v_p(ab) = v_p(a) + v_p(b)$$

The rule reminds us of the logarithm, except that it counts only the factors $p$. There is no such rule for a sum. We have only $v_p(a + b) \ge \min(v_p(a), v_p(b))$, with equality when the exponents are different.

The link with what you already know: $a \mid b$ exactly when $v_p(a) \le v_p(b)$ for every prime $p$. For the highest common factor $D(a, b)$ you take the smaller exponent of each prime, and for the lowest common multiple $v(a, b)$ (do not confuse it with $v_p$) the larger one.

:::premisli
We have $v_2(40) = 3$ and $v_2(24) = 3$. Predict $v_2(40 + 24)$. Can it really be simply $3$?
---
It is not: $40 + 24 = 64 = 2^6$, so $v_2(64) = 6$. When the exponents are equal, the sum can “even out”: $2^3 \cdot 5 + 2^3 \cdot 3 = 2^3 \cdot 8$. So for a sum only the lower bound is guaranteed.
:::

**3. Legendre's formula.** First some notation: $\lfloor x \rfloor$ is the **integer part** (floor), the largest integer that is not greater than $x$, for example $\lfloor 7.8 \rfloor = 7$. The number $\lfloor n/m \rfloor$ tells us how many multiples of $m$ there are between $1$ and $n$.

The old way for $v_5(25!)$: factorise every factor from $1$ to $25$ and add up the fives. It works, but it is long. The new way counts in layers. Each multiple of $5$ contributes one five, and there are $\lfloor 25/5 \rfloor = 5$ of them. Each multiple of $25$ contributes a second one as well, and there are $\lfloor 25/25 \rfloor = 1$ of them. Altogether $6$.

For a prime $p$ and a natural number $n$ we have **Legendre's formula**:

$$v_p(n!) = \left\lfloor \frac{n}{p} \right\rfloor + \left\lfloor \frac{n}{p^2} \right\rfloor + \left\lfloor \frac{n}{p^3} \right\rfloor + \dots$$

The sum stops when $p^k > n$; after that all the terms are $0$.

Now the puzzle. The number of twos in $25!$ is $12 + 6 + 3 + 1 = 22$, of fives $5 + 1 = 6$. You can make the pair $2 \cdot 5$ only six times, so $25!$ ends in $6$ zeros. In every $n!$ there are at least as many twos as fives, so the number of zeros at the end of $n!$ is simply $v_5(n!)$.

In the simulation below, “Legendre's formula: the exponent of a prime in $n!$”, choose $p = 5$ and move $n$ from $24$ to $25$. Notice: the box $25$ gets two dots, and the sum jumps by $2$, not by $1$.

:::premisli
Why must you not use Legendre's formula to calculate the highest power of the number $6$ that divides $12!$ by substituting $p = 6$?
---
The formula would give $\lfloor 12/6 \rfloor = 2$, but the correct answer is $5$. The factors $2$ and $3$ in the number $6$ can come from different numbers, for example $2$ from $4$ and $3$ from $9$. Correct: $v_2(12!) = 6 + 3 + 1 = 10$ and $v_3(12!) = 4 + 1 = 5$, so the highest power is $6^5$.
:::

**4. The lifting the exponent lemma (LTE).** Congruences tell us that $3 \mid 4^n - 1$, because $4 \equiv 1 \pmod 3$. But they do not tell us with which power of three. The table shows this:

| $n$ | $4^n - 1$ | $v_3(n)$ | $v_3(4^n - 1)$ |
|---|---|---|---|
| $1$ | $3$ | $0$ | $1$ |
| $2$ | $15$ | $0$ | $1$ |
| $3$ | $63$ | $1$ | $2$ |
| $9$ | $262\,143$ | $2$ | $3$ |

The last column is always larger than the third by $1$, and $1$ is exactly $v_3(4 - 1)$. The general rule is the **lifting the exponent lemma** (LTE). Let $p$ be an **odd** prime, $a \ne b$, $p \mid a - b$, $p \nmid a$ and $p \nmid b$. Then for every natural number $n$ we have

$$v_p(a^n - b^n) = v_p(a - b) + v_p(n)$$

Why? We factorise $a^n - b^n = (a - b)(a^{n-1} + a^{n-2}b + \dots + b^{n-1})$. Because $a \equiv b \pmod p$, the second bracket is congruent to $n a^{n-1}$ modulo $p$. If $p \nmid n$, it contributes no $p$. When $n = p$ it contributes exactly one; this is shown by a calculation modulo $p^2$, where we need $p$ to be odd. From these two steps you build the formula for every $n$.

For $p = 2$ it is different. For odd $a$, $b$ (where $a \ne \pm b$) and even $n$ we have

$$v_2(a^n - b^n) = v_2(a - b) + v_2(a + b) + v_2(n) - 1$$

For odd $n$, however, $v_2(a^n - b^n) = v_2(a - b)$. Always check the conditions: for $2^n - 1$ and $p = 3$ LTE does not apply, because $3 \nmid 2 - 1$.

## Rešeni primeri

### Example 1: zeros in binary notation

A computer writes $100!$ in binary. How many zeros does it end in?

**Podatki:** the number $100!$, notation in base $2$, the prime $p = 2$
**Iščemo:** the number of zeros at the end, that is $v_2(100!)$

:::formula
$v_2(n!) = \left\lfloor \frac{n}{2} \right\rfloor + \left\lfloor \frac{n}{4} \right\rfloor + \left\lfloor \frac{n}{8} \right\rfloor + \dots$
:::

**Rešitev:**

1. Each zero at the end of the binary notation is one factor $2$, so we are looking for $v_2(100!)$.
2. Layers: $\lfloor 100/2 \rfloor = 50$, $\lfloor 100/4 \rfloor = 25$, $\lfloor 100/8 \rfloor = 12$, $\lfloor 100/16 \rfloor = 6$, $\lfloor 100/32 \rfloor = 3$, $\lfloor 100/64 \rfloor = 1$.
3. Because $128 > 100$, the next terms are $0$.
4. We add up: $50 + 25 + 12 + 6 + 3 + 1 = 97$.
5. Answer: the binary notation of $100!$ ends in $97$ zeros.

### Example 2: a base that is not a prime

Find the largest natural number $k$ such that $12^k \mid 50!$.

**Podatki:** $n = 50$, base $12 = 2^2 \cdot 3$
**Iščemo:** the largest $k$

:::formula
$12^k \mid 50!$ exactly when $2k \le v_2(50!)$ and $k \le v_3(50!)$
:::

**Rešitev:**

1. We must not use Legendre's formula for $12$, because it is not a prime. The factorisation gives $v_2(12^k) = 2k$ and $v_3(12^k) = k$.
2. $v_2(50!) = 25 + 12 + 6 + 3 + 1 = 47$.
3. $v_3(50!) = 16 + 5 + 1 = 22$.
4. From $2k \le 47$ it follows that $k \le 23$, and from the threes that $k \le 22$.
5. Both conditions must hold, so the stricter one decides: $k = 22$.
6. Answer: the largest $k$ is $22$. The threes are the bottleneck, although there are more than twice as many twos.

### Example 3: the reverse question with LTE

For which smallest natural number $n$ is $7^n - 1$ divisible by $3^5 = 243$?

**Podatki:** $a = 7$, $b = 1$, $p = 3$, condition $v_3(7^n - 1) \ge 5$
**Iščemo:** the smallest $n$

:::formula
$v_p(a^n - b^n) = v_p(a - b) + v_p(n)$ if $p$ is odd, $a \ne b$, $p \mid a - b$ and $p \nmid ab$
:::

**Rešitev:**

1. Conditions: $3$ is odd, $7 - 1 = 6$ is divisible by $3$, $3 \nmid 7$ and $3 \nmid 1$. We may use LTE.
2. $v_3(7 - 1) = v_3(6) = 1$, so $v_3(7^n - 1) = 1 + v_3(n)$ for every $n$.
3. The condition $1 + v_3(n) \ge 5$ means $v_3(n) \ge 4$, so $81 \mid n$.
4. The smallest such $n$ is $81$. For $n = 27$ we have $v_3(7^{27} - 1) = 1 + 3 = 4$, which is not enough.
5. Answer: $n = 81$. Without LTE you would calculate the remainders of the powers of the number $7$ modulo $243$; with LTE a few lines are enough.

### Example 4 – your turn

Is $3^{64} - 1$ divisible by $2^{10} = 1024$? What is the highest power of two that divides it?

**Podatki:** $a = 3$, $b = 1$, $n = 64$, $p = 2$
**Iščemo:** $v_2(3^{64} - 1)$ and whether it is at least $10$

:::formula
$v_2(a^n - b^n) = v_2(a - b) + v_2(a + b) + v_2(n) - 1$ for odd $a$, $b$ ($a \ne \pm b$) and even $n$
:::

**Rešitev:**

1. The prime is $2$, so we take the form for $p = 2$: $3$ and $1$ are odd, $64$ is even.
2. $v_2(3 - 1) = 1$, $v_2(3 + 1) = 2$, $v_2(64) = 6$.
3. Add up and answer for yourself.

:::premisli
What is $v_2(3^{64} - 1)$? Does $1024 \mid 3^{64} - 1$? And what would you get if you took the basic form of LTE by mistake?
---
$v_2(3^{64} - 1) = 1 + 2 + 6 - 1 = 8$. The number is divisible by $2^8 = 256$ but not by $1024$. Anyone who forgets the term $v_2(a + b) - 1$ gets the wrong $7$.
:::

## Pogoste napake

- **Only the first layer.** Wrong: “$v_5(25!) = 25 : 5 = 5$, so $5$ zeros.” The number $25$ brings two fives, but you count it once. Correction: keep adding $\lfloor n/p^k \rfloor$ as long as $p^k \le n$; $25!$ has $6$ zeros.
- **Zeros by dividing by $10$.** Wrong: “$100!$ has $100 : 10 = 10$ zeros.” It is not only the multiples of $10$ that give zeros: $4 \cdot 25 = 100$ already brings two. Correction: count the fives, $v_5(100!) = 20 + 4 = 24$.
- **Legendre for a composite base.** Wrong: “$12^k \mid 50!$ for $k = \lfloor 50/12 \rfloor + \lfloor 50/144 \rfloor = 4$.” The factors $2$ and $3$ come from different numbers. Correction: factorise the base and take the strictest condition (Example 2 gives $22$).
- **The valuation of a sum as for a product.** Wrong: “$v_2(40 + 24) = v_2(40) + v_2(24) = 6$, because this is always true.” Here it works out by chance; for $v_2(8 + 8)$ you would get the wrong $6$ instead of $4$. For a sum only the lower bound with the minimum holds.
- **LTE without the conditions.** Wrong: the basic form for $p = 2$, e.g. “$v_2(7^{16} - 1) = 1 + 4 = 5$”; the correct one is $1 + 3 + 4 - 1 = 7$. Or LTE for $v_3(2^n - 1)$, where $3 \nmid 2 - 1$. Correction: first check the conditions, and for $p = 2$ and even $n$ add $v_2(a + b) - 1$.

## Povzetek

- $v_p(n)$ is the largest $k$ with $p^k \mid n$, so the exponent of $p$ in the factorisation. We have $v_p(ab) = v_p(a) + v_p(b)$; for a sum only $v_p(a + b) \ge \min(v_p(a), v_p(b))$.
- Zeros at the end of decimal notation: $\min(v_2, v_5)$; for $n!$ simply $v_5(n!)$. Binary zeros: $v_2$.
- Legendre's formula (only for a prime $p$): $v_p(n!) = \lfloor n/p \rfloor + \lfloor n/p^2 \rfloor + \dots$
- Factorise a composite base; the largest $k$ is determined by the strictest condition.
- LTE for odd $p$, $a \ne b$, $p \mid a - b$, $p \nmid ab$: $v_p(a^n - b^n) = v_p(a - b) + v_p(n)$. For $p = 2$, even $n$ and $a \ne \pm b$ add $v_2(a + b) - 1$.

## Drugače: Na sliki

Above each multiple of the number $5$ up to $25$ we stack as many cubes as the $v_5$ of that number:

:::risba stolpci
opis: A column diagram. Above each of the numbers 5, 10, 15, 20 there is one cube, above the number 25 there are two. Altogether 6 cubes.
os: v₅(k)
korak: 1
stolpec: 5 | 1
stolpec: 10 | 1
stolpec: 15 | 1
stolpec: 20 | 1
stolpec: 25 | 2
:::

You can count the cubes in two ways. By columns: you factorise each number separately, which is the old way. By rows: the bottom row has $5$ cubes, that is $\lfloor 25/5 \rfloor$; the second row has $1$ cube, that is $\lfloor 25/25 \rfloor$. Counting by rows is Legendre's formula. The number $125$ would reach into the third row.

## Drugače: Iz vsakdanjega življenja

A photo on a phone is $4096$ pixels wide. How many times can you halve it so that the number of pixels is always an integer? $4096 = 2^{12}$, so $12$ times: this is $v_2(4096)$.

A video has $1920 \times 1080$ pixels. Halves: $960 \times 540$, $480 \times 270$, $240 \times 135$. It does not go any further, because $135$ is odd. The width would withstand $7$ halvings ($1920 = 2^7 \cdot 15$), the height only $3$ ($1080 = 2^3 \cdot 135$). The smaller one decides, as with $12^k$ in Example 2: both conditions must hold at the same time.

## Preveri se

? Which statement is true for every prime $p$ and natural numbers $a$, $b$?
- $v_p(a + b) = v_p(a) + v_p(b)$
~ Adding the exponents holds for a product, not for a sum. Already $v_2(1 + 1) = 1$, while the right-hand side is $0$.
+ $v_p(ab) = v_p(a) + v_p(b)$
- $v_p(n)$ is the number of different primes that divide $n$.
~ That is a different concept. $v_p(n)$ counts how many times one single prime $p$ appears.
- Legendre's formula also holds if $p$ is a composite number.
~ It does not: the factors of a composite number can come from different numbers, e.g. for $6$ and $12!$.
> In multiplication the exponents in the factorisation add up, so $v_p(ab) = v_p(a) + v_p(b)$.

? The columns show $v_2(k)$ for $k = 1, 2, \dots, 8$. Read off $v_2(8!)$ from the drawing.
:::risba stolpci
opis: A column diagram for the numbers from 1 to 8. Heights of the columns: 1 has 0, 2 has 1, 3 has 0, 4 has 2, 5 has 0, 6 has 1, 7 has 0, 8 has 3.
os: v₂(k)
korak: 1
stolpec: 1 | 0
stolpec: 2 | 1
stolpec: 3 | 0
stolpec: 4 | 2
stolpec: 5 | 0
stolpec: 6 | 1
stolpec: 7 | 0
stolpec: 8 | 3
:::
= 7
~ 4 | You counted only the even numbers (the first layer, $\lfloor 8/2 \rfloor$). The number $4$ brings two twos, and $8$ brings three.
~ 6 | You forgot the third layer: $8$ is divisible by $2^3$, which adds another $\lfloor 8/8 \rfloor = 1$.
> The sum of the heights: $0 + 1 + 0 + 2 + 0 + 1 + 0 + 3 = 7$. By Legendre: $\lfloor 8/2 \rfloor + \lfloor 8/4 \rfloor + \lfloor 8/8 \rfloor = 4 + 2 + 1 = 7$.

? Find the mistake in the solution: “$v_2(7^{16} - 1)$: by LTE it is $v_2(7 - 1) + v_2(16) = 1 + 4 = 5$.”
- There is no mistake, the result is $5$.
~ The basic form of LTE holds only for an odd prime. For $p = 2$ a term is missing.
+ For $p = 2$ and even $n$ the term $v_2(7 + 1) - 1 = 2$ is missing; the correct result is $7$.
- LTE does not apply here at all, because $2 \nmid 7$.
~ The condition is $p \mid a - b$, not $p \mid a$. Indeed $2 \mid 7 - 1$, and odd $a$ and $b$ are exactly what is required.
> For odd $a$, $b$ and even $n$: $v_2(a^n - b^n) = v_2(a - b) + v_2(a + b) + v_2(n) - 1 = 1 + 3 + 4 - 1 = 7$.

? Compare the numbers $A = 10^9 - 1$ (nine nines) and $B = 10^6 - 1$ (six nines). Which is divisible by a higher power of the number $3$?
- They are equal, because $v_3(10 - 1) = 2$ for both.
~ You forgot the term $v_3(n)$: the exponent $9$ brings two threes, the exponent $6$ only one.
- $A$, because $v_3(A) = 9$ and $v_3(B) = 6$: each nine gives a three.
~ Digits are not factors: $999\,999$ has six nines, but only $v_3 = 3$.
+ $A$, because $v_3(A) = 4$ and $v_3(B) = 3$.
> LTE for $p = 3$, $a = 10$, $b = 1$: $v_3(10^n - 1) = v_3(9) + v_3(n) = 2 + v_3(n)$. For $n = 9$ you get $4$, and for $n = 6$ you get $3$.

? There are $30$ apps on the screen of a phone. The number of all arrangements is $30!$. How many zeros does this number end in?
- $3$
~ This is $30 : 10$. The zeros come from the pairs $2 \cdot 5$, not only from the multiples of $10$.
- $6$
~ Only the first layer has been counted. The number $25$ brings two fives.
+ $7$
- $26$
~ This is $v_2(30!)$. There are more twos than fives, so the fives determine the number of zeros.
> $v_5(30!) = \lfloor 30/5 \rfloor + \lfloor 30/25 \rfloor = 6 + 1 = 7$, while the number of twos is $26$, so there are $7$ zeros.

<<RACUN
vrednost: floor(25/5)+floor(25/25) | 6
vrednost: floor(25/2)+floor(25/4)+floor(25/8)+floor(25/16) | 22
vrednost: floor(100/2)+floor(100/4)+floor(100/8)+floor(100/16)+floor(100/32)+floor(100/64) | 97
vrednost: mod(factorial(100)/2^97, 2) | 1
vrednost: floor(50/2)+floor(50/4)+floor(50/8)+floor(50/16)+floor(50/32) | 47
vrednost: floor(50/3)+floor(50/9)+floor(50/27) | 22
vrednost: mod(factorial(50), 12^22) | 0
vrednost: floor(12/2)+floor(12/4)+floor(12/8) | 10
vrednost: floor(12/3)+floor(12/9) | 5
vrednost: mod(7^81-1, 3^5) | 0
vrednost: mod(7^27-1, 3^5) | 162
vrednost: mod(3^64-1, 2^10) | 256
vrednost: mod(7^16-1, 2^8) | 128
vrednost: mod(10^9-1, 3^5) | 81
vrednost: mod(10^6-1, 3^4) | 54
vrednost: floor(30/5)+floor(30/25) | 7
vrednost: floor(30/2)+floor(30/4)+floor(30/8)+floor(30/16) | 26
vrednost: floor(8/2)+floor(8/4)+floor(8/8) | 7
vrednost: 4^9-1 | 262143
vrednost: mod(4^9-1, 3^4) | 27
vrednost: floor(100/5)+floor(100/25) | 24
>>

:::simboli
v_p | exponent of the prime $p$ ($p$-adic valuation) | | | $v_p(n)$: the largest $k$ such that $p^k$ divides $n$
v_2 | exponent of two | | | $v_2(n)$: zeros at the end of the binary notation of $n$
v_3 | exponent of three | | |
v_5 | exponent of five | | | $v_5(n!)$: zeros at the end of the decimal notation of $n!$
p | prime | | |
n | natural number (for $n!$ the upper limit of the product) | | |
a, b | integers | | |
k | exponent of a power | | |
:::
