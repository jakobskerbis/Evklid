---
izvirnik: 373a1229036d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The weather app on your phone shows the forecast for seven days, and then the days of the week repeat. Today is Saturday. Which day of the week will it be in $3^{100}$ days?

The number $3^{100}$ has $48$ digits. You do not need a calculator, because you are interested only in the remainder on division by $7$. In competitions there are many such questions: the last digit of an enormous power, the remainder of $2^{2026}$ when divided by $11$, a proof that every number of the form $n^{13} - n$ is divisible by $2730$. You solve all of them with two theorems about powers and the concept of order.

## Razlaga

**Watch the pattern.** Let us calculate the remainders of the first six powers of the numbers $2$, $3$ and $6$ on division by $7$. The table contains the remainders, not the powers themselves. You get each remainder by multiplying the previous one by the base and taking the remainder again.

| $k$ | $2^k$ | $3^k$ | $6^k$ |
|---|---|---|---|
| 1 | 2 | 3 | 6 |
| 2 | 4 | 2 | 1 |
| 3 | 1 | 6 | 6 |
| 4 | 2 | 4 | 1 |
| 5 | 4 | 5 | 6 |
| 6 | 1 | 1 | 1 |

The last row contains only ones. When the remainder reaches $1$, the sequence starts again. For $3$ all the remainders from $1$ to $6$ have their turn before that.

:::premisli
So which day will it be in $3^{100}$ days? Predict, then check.
---
Because $3^6 \equiv 1 \pmod 7$, the remainders repeat with the period $6$. We have $100 = 16 \cdot 6 + 4$, so $3^{100} \equiv 3^4 \equiv 4 \pmod 7$. Four days on from Saturday: it will be Wednesday.
:::

In the simulation below (“Remainders of powers: Fermat's little theorem”) set the modulus to $11$ and try several bases from $2$ to $10$. Watch how every sequence returns to $1$ at the tenth step at the latest.

**Fermat's little theorem.** Let $p$ be a prime and $a$ an integer that is not divisible by $p$. Then

$$a^{p-1} \equiv 1 \pmod{p}$$

If we multiply both sides by $a$, we get a version that holds for every integer $a$, including multiples of $p$:

$$a^{p} \equiv a \pmod{p}$$

**Why the theorem is true.** Multiply the remainders $1, 2, 3, 4, 5, 6$ by $3$ and take the remainders on division by $7$. You get $3, 6, 2, 5, 1, 4$: the same remainders in a different order. So the two products are equal modulo $7$: $3^6 \cdot 6! \equiv 6! \pmod 7$. The number $6!$ is coprime to $7$, so we may cancel it, and what remains is $3^6 \equiv 1$. The same reasoning works for every prime $p$ and every $a$ that $p$ does not divide.

**The order of a number.** In the table $2$ returns to $1$ already at $k = 3$, and the number $6$ at $k = 2$. Let $a$ and $n$ be coprime numbers. The smallest natural $k$ for which $a^k \equiv 1 \pmod n$ is called the **order** of the number $a$ modulo $n$. We write $\mathrm{ord}_n(a)$. Modulo $7$ the order of $2$ is $3$, the order of $3$ is $6$, and the order of $6$ is $2$.

The order is the length of the cycle of remainders. So $a^m \equiv 1 \pmod n$ exactly when the order divides $m$. From Fermat's little theorem it follows: if $p$ is a prime and $p \nmid a$, the order of $a$ modulo $p$ divides $p - 1$.

:::premisli
Can any number have the order $4$ modulo $11$? Justify your answer without calculating.
---
No. The order divides $11 - 1 = 10$, and the divisors of $10$ are $1$, $2$, $5$ and $10$. The number $4$ is not among them.
:::

**And what if the modulus is not a prime?** The last digit is the remainder on division by $10$. We have $3^4 = 81 \equiv 1 \pmod{10}$, but the exponent $9 = 10 - 1$ does not work: $3^9 \equiv 3 \pmod{10}$. The right exponent is the number of remainders that are coprime to the modulus. For $10$ these are $1, 3, 7, 9$, so four of them.

**Euler's function** $\varphi(n)$ tells us how many numbers between $1$ and $n$ are coprime to $n$. For a prime $\varphi(p) = p - 1$. For a power of a prime $\varphi(p^k) = p^k - p^{k-1}$, and for coprime numbers $m$ and $n$ we have $\varphi(mn) = \varphi(m)\,\varphi(n)$. This gives the general rule, where the product runs over all the different primes $q$ that divide $n$:

$$\varphi(n) = n \prod_{q \mid n} \left(1 - \frac{1}{q}\right)$$

For example $100 = 2^2 \cdot 5^2$, so $\varphi(100) = 100 \cdot \frac{1}{2} \cdot \frac{4}{5} = 40$.

**Euler's theorem.** If $a$ and $n$ are coprime, that is $D(a, n) = 1$, then

$$a^{\varphi(n)} \equiv 1 \pmod{n}$$

The proof is the same as above, except that you multiply only the remainders coprime to $n$. Fermat's little theorem is the special case $n = p$.

**Use.** When $D(a, n) = 1$, you may subtract any multiple of $\varphi(n)$, or better still of the order, from the exponent. In this way you replace an enormous exponent with its small remainder on division by $\varphi(n)$ or by the order.

## Rešeni primeri

### Example 1 (easier)

What is the remainder of the number $2^{2025}$ when divided by $11$?

**Podatki:** base $a = 2$, exponent $2025$, modulus $p = 11$ (a prime)
**Iščemo:** the remainder $2^{2025} \bmod 11$

:::formula
Fermat's little theorem: $a^{p-1} \equiv 1 \pmod p$ if $p \nmid a$
:::

**Rešitev:**

1. The number $11$ is a prime and does not divide $2$, so $2^{10} \equiv 1 \pmod{11}$.
2. We divide the exponent by $10$: $2025 = 202 \cdot 10 + 5$.
3. So $2^{2025} = (2^{10})^{202} \cdot 2^5 \equiv 1 \cdot 32 \pmod{11}$.
4. $32 = 2 \cdot 11 + 10$, the remainder is $10$.
5. Answer: $2^{2025}$ leaves the remainder $10$ when divided by $11$.

### Example 2

In a nutrient solution the number of bacteria triples every hour. We start with one bacterium. What are the last two digits of the number of bacteria after $2026$ hours (if the growth lasted that long)?

**Podatki:** the number of bacteria after $2026$ hours is $3^{2026}$, and the last two digits are the remainder on division by $100$
**Iščemo:** $3^{2026} \bmod 100$

:::formula
Euler's theorem: $a^{\varphi(n)} \equiv 1 \pmod n$ if $D(a, n) = 1$; $\varphi(100) = 40$
:::

**Rešitev:**

1. $D(3, 100) = 1$, so we may use Euler's theorem. Because $\varphi(100) = 40$, we have $3^{40} \equiv 1 \pmod{100}$.
2. $2026 = 50 \cdot 40 + 26$, so $3^{2026} \equiv 3^{26} \pmod{100}$.
3. $3^{10} = 59049 \equiv 49 \pmod{100}$.
4. $3^{20} \equiv 49^2 = 2401 \equiv 1 \pmod{100}$. So the order of $3$ divides $20$. Every smaller divisor of $20$ divides $4$ or $10$, but $3^4 = 81$ and $3^{10}$ do not leave the remainder $1$. So the order is $20$, which is smaller than $\varphi(100) = 40$.
5. $3^{26} = 3^{20} \cdot 3^6 \equiv 3^6 = 729 \equiv 29 \pmod{100}$.
6. Answer: the number of bacteria would end in $29$.

### Example 3 (harder)

Prove that the number $n^{13} - n$ is divisible by $2730$ for every integer $n$.

**Podatki:** $2730 = 2 \cdot 3 \cdot 5 \cdot 7 \cdot 13$, $n$ is any integer
**Iščemo:** a proof that $2730 \mid n^{13} - n$

:::formula
$a^{p-1} \equiv 1 \pmod p$ if $p \nmid a$; from $(p-1) \mid 12$ it follows that $n^{12} \equiv 1 \pmod p$
:::

**Rešitev:**

1. Factorisation: $2730 = 2 \cdot 3 \cdot 5 \cdot 7 \cdot 13$. These primes are different, so it is enough to show that each of them divides $n^{13} - n$.
2. For these primes $p - 1$ is, in order, $1, 2, 4, 6, 12$. All these numbers divide $12$.
3. If $p \nmid n$, then $n^{p-1} \equiv 1 \pmod p$. Because $(p - 1) \mid 12$, it follows that $n^{12} \equiv 1$ and therefore $n^{13} \equiv n \pmod p$.
4. If $p \mid n$, then $n^{13}$ and $n$ are both divisible by $p$, so $p \mid n^{13} - n$.
5. All five primes divide $n^{13} - n$. Because they are different, their product $2730$ divides it too. Check for $n = 2$: $2^{13} - 2 = 8190 = 3 \cdot 2730$.
6. Answer: $2730 \mid n^{13} - n$ for every integer $n$.

### Example 4 – your turn

For which natural numbers $n$ is $2^n - 1$ divisible by $7$? Is $2^n + 1$ ever divisible by $7$?

**Podatki:** modulus $7$, base $2$
**Iščemo:** all $n$ with $7 \mid 2^n - 1$ and the answer for $2^n + 1$

:::formula
$a^m \equiv 1 \pmod p$ exactly when $\mathrm{ord}_p(a) \mid m$
:::

**Rešitev:**

1. The remainders of the powers of $2$ on division by $7$ are $2, 4, 1, 2, 4, 1, \ldots$, so $\mathrm{ord}_7(2) = 3$.
2. $7 \mid 2^n - 1$ means $2^n \equiv 1 \pmod 7$. Finish it yourself.

:::premisli
Which $n$ satisfy the first condition, and what is true for $2^n + 1$?
---
The first condition holds exactly when $3 \mid n$. For $7 \mid 2^n + 1$ we would need $2^n \equiv 6 \pmod 7$, but the only remainders are $1$, $2$ and $4$. So $2^n + 1$ is never divisible by $7$.
:::

## Pogoste napake

- **Fermat's little theorem with a composite modulus.** “$2^8 \equiv 1 \pmod 9$, because $9 - 1 = 8$.” In fact $2^8 = 256 \equiv 4 \pmod 9$. The theorem guarantees the exponent $p - 1$ only for a prime $p$. For the modulus $9$ use $\varphi(9) = 6$: $2^6 = 64 \equiv 1 \pmod 9$.
- **The exponent reduced by the wrong modulus.** For $3^{100} \bmod 7$ someone takes $100 \bmod 7 = 2$ and gets $3^2 \equiv 2$. The exponent repeats with the period $p - 1 = 6$ (or the order), not with the period $7$. Correctly: $100 \bmod 6 = 4$, result $4$.
- **The forgotten condition of being coprime.** For $a = 14$ and $p = 7$ every power of $14$ is divisible by $7$, so the remainder is $0$, never $1$. The theorem requires $p \nmid a$ or $D(a, n) = 1$ respectively.
- **“The order is always $p - 1$.”** The order only divides $p - 1$. Modulo $7$, $2$ has the order $3$ and $6$ the order $2$.
- **The wrong $\varphi$.** $\varphi(n) = n - 1$ holds only for primes. Also $\varphi(4) \neq \varphi(2) \cdot \varphi(2)$, because $2$ and $2$ are not coprime: the correct value is $\varphi(4) = 2$.

## Povzetek

- Fermat's little theorem: if $p$ is a prime and $p \nmid a$, then $a^{p-1} \equiv 1 \pmod p$; for every $a$ we have $a^p \equiv a \pmod p$.
- Euler's function $\varphi(n)$ counts the numbers from $1$ to $n$ that are coprime to $n$; $\varphi(n) = n \prod (1 - 1/q)$ over the primes $q \mid n$.
- Euler's theorem: when $D(a, n) = 1$, we have $a^{\varphi(n)} \equiv 1 \pmod n$.
- When $D(a, n) = 1$, the order $\mathrm{ord}_n(a)$ is the smallest $k > 0$ with $a^k \equiv 1$. We have $a^m \equiv 1$ exactly when the order divides $m$; the order divides $\varphi(n)$.
- When $D(a, n) = 1$, replace a large exponent with its remainder on division by the order or by $\varphi(n)$, never by the modulus.

## Drugače: Korak za korakom s številkami

The recipe applied to the problem “the remainder of $7^{2026}$ when divided by $12$”:

1. Check that the numbers are coprime: $D(7, 12) = 1$, so we may use the theorem.
2. Calculate $\varphi(12) = 12 \cdot \frac{1}{2} \cdot \frac{2}{3} = 4$. The coprime remainders are $1, 5, 7, 11$.
3. Find the order, because it may be smaller: $7^2 = 49 = 4 \cdot 12 + 1$, so $\mathrm{ord}_{12}(7) = 2$.
4. Reduce the exponent: $2026$ is even, so $7^{2026} = (7^2)^{1013} \equiv 1$.
5. The remainder is $1$. Check with a smaller even exponent: $7^4 = 2401 = 200 \cdot 12 + 1$.

## Drugače: Kot zgodba

By a pond six water lilies labelled $1, 2, 3, 4, 5, 6$ lie in a circle. A frog has a rule: it multiplies the number of its lily by $3$ and jumps to the lily whose number is the remainder of this product on division by $7$.

It starts at $1$ and jumps: $1 \to 3 \to 2 \to 6 \to 4 \to 5 \to 1$. After six jumps it is home and has visited all the lilies. Another frog multiplies by $2$: $1 \to 2 \to 4 \to 1$. It gets home after only three jumps, but it never visits the lilies $3$, $5$ and $6$.

The number of jumps to get home is the order. Whatever the rule (multiply by $a$, where $7 \nmid a$), every frog gets home after a number of jumps that divides $6$. So after six jumps they are all home: this is Fermat's little theorem.

## Preveri se

? Why does $a^{6} \equiv 1 \pmod 7$ not hold for $a = 14$ and $p = 7$?
- Because $14$ is not a prime.
~ It is the modulus $p$ that must be a prime; the base $a$ can be any integer that $p$ does not divide.
+ Because $7$ divides $14$, so every power of $14$ is divisible by $7$ and the remainder is $0$.
- Because $14$ is greater than $7$.
~ The size of the base plays no role: $15^6 \equiv 1 \pmod 7$, because $15 \equiv 1$.
> The theorem requires $p \nmid a$. For $14 \equiv 0 \pmod 7$ we have $14^6 \equiv 0$.

? The picture shows the cycle of remainders of the powers of $5$ on division by $13$: each arrow means “multiply by $5$ and take the remainder”. Read off the order from the picture and calculate the remainder of $5^{2027}$ when divided by $13$.
:::risba skica
opis: Four remainders in a circle, connected by clockwise arrows. At the top 5, on the right 12, at the bottom 8, on the left 1. Arrows: from 5 to 12, from 12 to 8, from 8 to 1 and from 1 back to 5. Next to each arrow it says times 5.
območje: 0; 0 .. 6; 6
enota: 40
točka: 3; 5 | 5 | nad | modra
točka: 5; 3 | 12 | desno | modra
točka: 3; 1 | 8 | pod | modra
točka: 1; 3 | 1 | levo | modra
puščica: 3,4; 4,6 -> 4,6; 3,4 | · 5 | desno | puščica
puščica: 4,6; 2,6 -> 3,4; 1,4 | · 5 | desno | puščica
puščica: 2,6; 1,4 -> 1,4; 2,6 | · 5 | levo | puščica
puščica: 1,4; 3,4 -> 2,6; 4,6 | · 5 | levo | puščica
:::
= 8
~ 1 | You reduced the exponent modulo $13$ ($2027 \equiv 12$). The cycle has the length $4$, so take $2027 \bmod 4$.
~ 12 | You shifted the count: $5^1 = 5$ is the first step, and $5^3$ is the third remainder in the cycle.
> The cycle $5 \to 12 \to 8 \to 1$ has the length $4$, so $\mathrm{ord}_{13}(5) = 4$. Because $2027 = 506 \cdot 4 + 3$, we have $5^{2027} \equiv 5^3 \equiv 8 \pmod{13}$.

? Which order can no number have modulo $13$?
- $3$
~ $3$ divides $12$; the number $3$, for example, has this order, because $3^3 = 27 \equiv 1 \pmod{13}$.
+ $5$
- $12$
~ $12 = p - 1$ is the largest possible order; the number $2$, for example, has it.
- $6$
~ $6$ divides $12$; the number $4$, for example, has this order.
> The order divides $\varphi(13) = 12$. The divisors of $12$ are $1, 2, 3, 4, 6, 12$; the number $5$ is not among them.

? What percentage of the numbers from $1$ to $3\,000\,000$ are coprime to $30$? Estimate with $\varphi$ to one decimal place.
= 26.7 % | 0.1
~ 96.7 | You used $\varphi(30) = 29$, as if $30$ were a prime.
~ 73.3 | This is the proportion of numbers that are not coprime to $30$.
> $\varphi(30) = 30 \cdot \frac{1}{2} \cdot \frac{2}{3} \cdot \frac{4}{5} = 8$. In every block of $30$ consecutive numbers $8$ are coprime to $30$, so the proportion is $\frac{8}{30} \approx 26.7\,\%$.

? What is the remainder of the number $3^{2^{100}}$ when divided by $7$?
= 4
~ 2 | You reduced the exponent $2^{100}$ modulo $7$. You have to reduce it by the order $6$.
~ 3 | You used $2^{100} \equiv 1 \pmod 6$, as if Euler's theorem applied, but $2$ and $6$ are not coprime.
> $\mathrm{ord}_7(3) = 6$, so we need $2^{100} \bmod 6$. The number $2^{100}$ is even and leaves the remainder $1$ when divided by $3$ (an even exponent), so $2^{100} \equiv 4 \pmod 6$. It follows that $3^{2^{100}} \equiv 3^4 = 81 \equiv 4 \pmod 7$.

<<RACUN
vrednost: Mod(3^100, 7) | 4
vrednost: Mod(3^9, 10) | 3
vrednost: Mod(2^8, 9) | 4
vrednost: Mod(2^6, 9) | 1
vrednost: 100*(1/2)*(4/5) | 40
vrednost: Mod(2^2025, 11) | 10
vrednost: Mod(3^10, 100) | 49
vrednost: Mod(3^20, 100) | 1
vrednost: Mod(3^2026, 100) | 29
vrednost: Mod(2^13-2, 2730) | 0
vrednost: Mod(7^2026, 12) | 1
vrednost: Mod(5^2027, 13) | 8
vrednost: 30*(1/2)*(2/3)*(4/5) | 8
vrednost: 8/30*100 | 26.7
vrednost: Mod(2^100, 6) | 4
vrednost: Mod(3^4, 7) | 4
>>

:::simboli
a | base of the power (an integer) | | | in the theorems coprime to the modulus
p | prime (modulus) | | |
n | modulus (a natural number) | | | in Examples 3 and 4 the unknown number in the problem
q | prime that divides $n$ | | |
k | exponent; the smallest $k > 0$ with $a^k \equiv 1$ is the order | | |
m | exponent | | |
\varphi | Euler's function $\varphi(n)$: the number of remainders coprime to $n$ | \varphi(n) = n \prod_{q \mid n} \left(1 - \frac{1}{q}\right) | |
\mathrm{ord} | order of the number $a$ modulo $n$ | | | the smallest $k > 0$ with $a^k \equiv 1$
D | highest common factor, $D(a, n)$ | | |
:::
