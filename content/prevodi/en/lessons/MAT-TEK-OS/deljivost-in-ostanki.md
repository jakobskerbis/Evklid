---
izvirnik: bc54b1ae2be8
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a bookshop Luka buys $9$ identical exercise books. The shop assistant looks at the screen and says: “€$47.35$ altogether.” Luka does not reach for a calculator, yet he knows straight away that the amount is wrong. Somebody made a mistake when typing it in.

How did he notice so quickly? The amount in cents is $4735$. If the $9$ exercise books are identical, the total price must be divisible by $9$. Luka added up the digits: $4 + 7 + 3 + 5 = 19$. The sum $19$ is not divisible by $9$, so $4735$ is not either. The correct amount could be, for example, €$47.34$, which is $9$ exercise books at €$5.26$ each.

Shortcuts like this are at the heart of many competition problems. You have to find out whether an enormous number is divisible by $3$ or $11$, which digit is missing on a bill, or what the last digit of $7^{2026}$ is. You never work such numbers out in full, but you can watch their **remainders**.

## Razlaga

**Coins in rolls.** A cashier has $23$ coins of €$1$ and packs them into rolls of $5$. On the number line we step in fives:

:::risba premica
opis: A number line from 0 to 25. Four arcs are steps of five: from 0 to 5, to 10, to 15 and to 20. The point 23 lies 3 to the right of 20.
od: 0
do: 25
oznake: 5
skok: 0 -> 5 | 5
skok: 5 -> 10 | 5
skok: 10 -> 15 | 5
skok: 15 -> 20 | 5
točka: 23 | 23 | oranžna
:::

There are $4$ full rolls, and from $20$ to $23$ there are $3$ coins left over. We write $23 = 4 \cdot 5 + 3$. The number $5$ is the **divisor**, $4$ is the **quotient** and $3$ is the **remainder**. The remainder is always smaller than the divisor: if $5$ or more coins were left, we would fill another roll.

If the remainder is $0$, we say that the number is **divisible** by the divisor. The number $20$ is divisible by $5$, but the number $23$ is not.

**Remainders go round in a cycle.** Let us write the numbers in a table with four columns. Each column contains the numbers with the same remainder when divided by $4$:

| remainder $0$ | remainder $1$ | remainder $2$ | remainder $3$ |
|---|---|---|---|
| $0$ | $1$ | $2$ | $3$ |
| $4$ | $5$ | $6$ | $7$ |
| $8$ | $9$ | $10$ | $11$ |
| $12$ | $13$ | $14$ | $15$ |

When we go down one row in a column, we add $4$ and the remainder does not change. So when dividing by $4$ there are only four possible remainders, $0$, $1$, $2$ and $3$, which repeat in a cycle.

**The remainder of a sum and of a product.** Ana buys three things for €$17$, €$23$ and €$38$. She pays with as many €$5$ notes as possible, and the rest with €$1$ coins. How many coins does she use? This is the remainder of the sum when divided by $5$.

She does not need to add up the prices. Each price has its own remainder: $17$ gives $2$, $23$ gives $3$, $38$ gives $3$. The remainders together: $2 + 3 + 3 = 8$, which gives a remainder of $3$ when divided by $5$. Indeed: $17 + 23 + 38 = 78$ and $78 = 15 \cdot 5 + 3$.

The same holds for a product. For $13$ things at €$27$ each we take the remainders $3$ and $2$: $3 \cdot 2 = 6$, and this gives the remainder $1$. Let us check: $13 \cdot 27 = 351$ and $351 = 70 \cdot 5 + 1$.

The rule is simple: in a sum and in a product you may replace each number with its remainder. The full rolls do not affect how many coins are left over.

:::premisli
Without multiplying: what is the last digit of $99 \cdot 101$? The last digit is the remainder when dividing by $10$.
---
It is $9$. The remainders when dividing by $10$ are $9$ and $1$, $9 \cdot 1 = 9$. Indeed $99 \cdot 101 = 9999$.
:::

**Where the divisibility rules come from.** We split the number by place value: $4735 = 4 \cdot 1000 + 7 \cdot 100 + 3 \cdot 10 + 5$.

- Tens, hundreds and thousands are divisible by $10$, and therefore also by $2$ and by $5$. So the remainder for $2$, $5$ and $10$ depends only on the **last digit**.
- The number $100$ is divisible by $4$ and by $25$, so for these two divisors the **last two digits** count. The number $1000$ is divisible by $8$, so for $8$ the **last three digits** count.
- For $9$ and $3$ a table of remainders helps us:

| place | value | remainder for $9$ |
|---|---|---|
| thousands | $1000 = 999 + 1$ | $1$ |
| hundreds | $100 = 99 + 1$ | $1$ |
| tens | $10 = 9 + 1$ | $1$ |
| ones | $1$ | $1$ |

So each digit contributes just itself to the remainder. The remainder of a number when divided by $9$ is equal to the remainder of its **digit sum**. Because $9$ is divisible by $3$, the same holds for $3$. This is Luka's trick from the introduction.

- For $11$ we have $10 = 11 - 1$: a ten is $1$ less than a multiple of $11$, a hundred $100 = 99 + 1$ is $1$ more, a thousand $1000 = 1001 - 1$ is again $1$ less. So we alternately add and subtract the digits, from the last to the first. For $9284$: $4 - 8 + 2 - 9 = -11$, which is divisible by $11$. Indeed $9284 = 844 \cdot 11$.

**Composite divisors.** A number is divisible by $6$ if it is divisible by $2$ and by $3$. It is divisible by $36$ if it is divisible by $4$ and by $9$. For this the two divisors must be **coprime**, that is, with no common factor greater than $1$.

:::premisli
A number is divisible by $2$ and by $4$. Is it therefore certainly divisible by $8$? If not, find a counterexample.
---
No. An example is $12$: it is divisible by $2$ and by $4$, but not by $8$. The numbers $2$ and $4$ are not coprime. Every multiple of $4$ is already even, so the condition “divisible by $2$” adds nothing new.
:::

**The last digit of a power.** The last digit is the remainder when dividing by $10$. By the rule for products, the last digit of a power depends only on the last digit of the base. The powers of $7$ in order:

| $n$ | $7^n$ | last digit |
|---|---|---|
| $1$ | $7$ | $7$ |
| $2$ | $49$ | $9$ |
| $3$ | $343$ | $3$ |
| $4$ | $2401$ | $1$ |
| $5$ | $16807$ | $7$ |

When the digit $1$ appears, the cycle starts again. The last digits run in a cycle of length $4$: $7, 9, 3, 1$.

In the simulation below, “Remainders of powers and the last digit”, set the modulus (this is the divisor) to $m = 10$ and the base to $a = 7$. Watch how the lines close into a cycle of four remainders. Then also try $a = 4$ and $a = 5$. For $4$ the cycle has a length of only $2$, and for $5$ the last digit does not change at all.

**And finally the notation.** Mathematicians write $a \equiv b \pmod{m}$ and read “$a$ is congruent to $b$ modulo $m$”. This only means that $a$ and $b$ give the same remainder when divided by $m$. For example $23 \equiv 3 \pmod{5}$ and $7^5 \equiv 7 \pmod{10}$.

## Rešeni primeri

### Example 1 (easier): coins in rolls

There are $4528$ coins of $1$ cent in the till. We pack them into rolls of $9$ coins. How many coins are left over?

**Podatki:** number of coins $4528$, $9$ coins in a roll
**Iščemo:** the remainder when $4528$ is divided by $9$

:::formula
The remainder when dividing by $9$ is equal to the remainder of the digit sum when dividing by $9$.
:::

**Rešitev:**

1. We add up the digits, because each place contributes only its own digit: $4 + 5 + 2 + 8 = 19$.
2. We repeat the procedure on $19$: $1 + 9 = 10$, and once more: $1 + 0 = 1$.
3. We check by multiplying: $9 \cdot 503 = 4527$, which is $1$ short of $4528$.
4. Answer: $1$ coin is left over.

### Example 2: the last digit of a sum of powers

What is the last digit of the number $2^{2026} + 3^{2026}$?

**Podatki:** bases $2$ and $3$, exponent $2026$
**Iščemo:** the last digit of the sum

:::formula
The last digits of powers run in a cycle. The position in the cycle is determined by the remainder when the exponent is divided by the length of the cycle.
:::

**Rešitev:**

1. The last digits of the powers of $2$: $2, 4, 8, 6$, then $2$ again. The cycle has length $4$.
2. The last digits of the powers of $3$: $3, 9, 7, 1$, then $3$ again. This cycle also has length $4$.
3. We split the exponent into whole cycles: $2026 = 4 \cdot 506 + 2$. After $506$ full cycles we are at the second position in the cycle.
4. At the second position there is the digit $4$ for $2^n$, and the digit $9$ for $3^n$.
5. The last digit of the sum is the last digit of the number $4 + 9 = 13$, so $3$.
6. Answer: the number $2^{2026} + 3^{2026}$ ends in $3$.

### Example 3 (harder): erased digits on a bill

A school buys $36$ identical rucksacks. Two digits on the bill have been erased. What is left is €$2\square7\square$, and the amount is a whole number of euros. One rucksack costs more than €$70$. How much does one rucksack cost?

**Podatki:** $36$ identical rucksacks, amount €$\overline{2a7b}$, price of a rucksack greater than €$70$
**Iščemo:** the digits $a$ and $b$ and the price of one rucksack

:::formula
$36 = 4 \cdot 9$, the numbers $4$ and $9$ are coprime. The amount must be divisible by $4$ (last two digits) and by $9$ (digit sum).
:::

**Rešitev:**

1. First the condition for $4$, because it involves only one unknown: $\overline{7b}$ must be divisible by $4$. Among the numbers from $70$ to $79$ these are only $72$ and $76$, so $b = 2$ or $b = 6$.
2. For $b = 2$ the digit sum is $2 + a + 7 + 2 = 11 + a$. It is divisible by $9$ only for $a = 7$. The amount is €$2772$.
3. For $b = 6$ the digit sum is $2 + a + 7 + 6 = 15 + a$. It is divisible by $9$ only for $a = 3$. The amount is €$2376$.
4. The prices: $2772 : 36 = 77$ and $2376 : 36 = 66$.
5. A rucksack costs more than €$70$, so the second amount is ruled out.
6. Answer: the bill shows €$2772$, and one rucksack costs €$77$.

### Example 4: your turn

What remainder does the product $2026 \cdot 2027 \cdot 2028$ give when divided by $9$?

**Podatki:** factors $2026$, $2027$, $2028$, divisor $9$
**Iščemo:** the remainder of the product when divided by $9$

:::formula
In a product you may replace each factor with its remainder; you get the remainder for $9$ from the digit sum.
:::

**Rešitev:**

1. The digit sum of $2026$ is $10$, the remainder is $1$.
2. For $2027$ the digit sum is $11$, the remainder $2$. For $2028$ the sum is $12$, the remainder $3$.
3. Now multiply the remainders and finish it yourself.

:::premisli
What is the remainder of the product $2026 \cdot 2027 \cdot 2028$ when divided by $9$?
---
$1 \cdot 2 \cdot 3 = 6$; because $6$ is less than $9$, this is already the remainder. The remainder is $6$.
:::

## Pogoste napake

- **The digit sum for every divisor.** “The digit sum of $13$ is $4$, so $13$ is divisible by $4$.” The digit-sum trick works only for $3$ and $9$, because only for them does $10$ give the remainder $1$. For $4$ look at the last two digits.
- **Only the last digit for $4$.** “The number $14$ ends in $4$, so it is divisible by $4$.” The last digit is enough only for $2$, $5$ and $10$. For $4$ the number formed by the last two digits decides: $14$ is not divisible by $4$, and neither is $114$, but $124$ is.
- **Multiplying divisors that are not coprime.** “Divisible by $4$ and by $6$, so divisible by $24$.” The number $12$ is divisible by $4$ and by $6$, but not by $24$. The rule “divisible by both, so by the product” holds only for coprime divisors, for example $3$ and $8$.
- **Remainder $0$ in the cycle of powers.** “$100 = 4 \cdot 25 + 0$, the remainder is $0$, so the last digit of $2^{100}$ is the first in the cycle, $2$.” The remainder $0$ means that we have finished a whole cycle and are at the **last** position. The correct last digit is $6$.
- **A cycle of powers with the wrong length.** A student takes the remainder of the exponent when divided by $10$, because “it is about the last digit”. The length of the cycle depends on the base (for $7$ it is $4$, for $4$ it is $2$). Always write out a few powers first and find when they repeat.

## Povzetek

- When dividing by $d$, the remainder is one of the numbers $0, 1, \dots, d - 1$. A number is divisible by $d$ if the remainder is $0$.
- In a sum and in a product you may replace each number with its remainder.
- Rules: $2$, $5$, $10$ last digit; $4$, $25$ last two; $8$ last three; $3$, $9$ digit sum (gives the remainder too); $11$ alternating digit sum.
- Check divisibility by a composite number with coprime factors: $6 = 2 \cdot 3$, $36 = 4 \cdot 9$, $72 = 8 \cdot 9$.
- The last digit is the remainder for $10$. The last digits of powers run in a cycle (for $2$, $3$, $7$, $8$ of length $4$). Divide the exponent by the length of the cycle; the remainder $0$ means the last position in the cycle.
- The notation $a \equiv b \pmod{m}$ means: $a$ and $b$ give the same remainder when divided by $m$.

## Drugače: Z analogijo

Remainders work like the days of the week. Today is Monday. What day will it be in $100$ days?

Nobody counts a hundred days on their fingers. Every $7$ days it is Monday again, so full weeks do not count. Because $100 = 14 \cdot 7 + 2$, the day is the same as in $2$ days: Wednesday.

Here we did exactly what we do with remainders:

- The day of the week is the remainder when dividing by $7$; at $0$ we are back at Monday.
- “In $100$ days” and “in $2$ days” are the same thing to a calendar, just as $100$ and $2$ have the same remainder.
- The last digit of a power is like a clock hand that keeps going round the same dial. For $7^n$ the dial has only four marks: $7, 9, 3, 1$.

## Drugače: Iz vsakdanjega življenja

At the till you meet remainders every day.

- **Paying with €$10$ notes.** For an amount of €$87$ you give $8$ notes, and the remainder of €$7$ in coins. This remainder is exactly the last digit. That is why only the last digit matters for divisibility by $10$, $5$ and $2$: the full notes are already “shared out”.
- **Eggs in $6$s.** A shop receives $500$ eggs and packs them in $6$s. The digit sum $5 + 0 + 0 = 5$ gives the remainder $2$ for $3$. The remainder for $6$ must give the same for $3$, so it is $2$ or $5$. The even number $500$ cannot give the odd remainder $5$, so $2$ eggs are left over. Indeed: $6 \cdot 83 = 498$.
- **Checking a bill.** When the till adds up the prices, you can compare the remainder of the sum for $9$ with the remainder you get from the individual prices. If they do not match, there is a mistake somewhere.

## Preveri se

? For which of these divisors do we **not** decide divisibility from the last digit alone?
- $2$
~ For $2$ the last digit is enough, because tens, hundreds … are all divisible by $2$.
- $5$
~ For $5$ the last digit is enough ($0$ or $5$), because $10$ is divisible by $5$.
+ $4$
- $10$
~ For $10$ only the last digit decides: it must be $0$.
> The number $10$ is not divisible by $4$, but $100$ is. So for $4$ the number formed by the last two digits decides. For $2$, $5$ and $10$ the last one is enough.

? What is the last digit of $7^{2026}$?
- $7$
~ This is the first digit in the cycle. We would reach it if the exponent gave the remainder $1$ when divided by $4$.
+ $9$
- $1$
~ The digit $1$ is at the last position of the cycle, which we reach with the remainder $0$. Here the remainder is $2$.
- $3$
~ This is the third digit in the cycle. You probably calculated the remainder of the exponent incorrectly.
> The last digits of the powers of $7$ run in the cycle $7, 9, 3, 1$. Because $2026 = 4 \cdot 506 + 2$, we are at the second position: the last digit is $9$.

? We rearrange the digits of the number $5381$ into $1835$. What happens to the remainder when dividing by $9$?
- It changes, because the new number is different.
~ The number is different, but the digit sum is still $17$. It is the digit sum that determines the remainder for $9$.
+ It stays the same, because the digit sum does not change.
- It stays the same, and the same is true of the remainder when dividing by $4$.
~ For $4$ the last two digits count, and these have changed. $5381$ gives the remainder $1$ for $4$, but $1835$ gives $3$.
> Each place contributes only its own digit to the remainder for $9$, so the order of the digits does not affect the remainder. Both numbers give the remainder $8$.

? Tina is looking for the last digit of the number $2^{100}$. Which step is wrong? (1) The last digits run in the cycle $2, 4, 8, 6$. (2) $100 = 4 \cdot 25$, the remainder is $0$. (3) The remainder $0$ means the first position in the cycle, so the last digit is $2$.
- Step (1)
~ The cycle is correct: $2, 4, 8, 16, 32, \dots$ have the last digits $2, 4, 8, 6, 2, \dots$
- Step (2)
~ The calculation is correct: $100$ is divisible by $4$.
+ Step (3)
- No step is wrong.
~ Check it on a small example: $2^4 = 16$. The exponent $4$ gives the remainder $0$, but the last digit is $6$, not $2$.
> The remainder $0$ means that we have gone through whole cycles and are at the last position of the cycle. The last digit of the number $2^{100}$ is $6$.

? Maja bought $6$ identical T-shirts at a price in whole cents. Which of these amounts can be correct?
- $36.26$ €
~ It is not enough that the amount ends in $6$. The digit sum $3 + 6 + 2 + 6 = 17$ is not divisible by $3$.
+ $27.36$ €
- $33.33$ €
~ The digit sum $12$ is divisible by $3$, but $3333$ is an odd number, so it is not divisible by $2$.
- $23.45$ €
~ The number $2345$ is odd, and the digit sum $14$ is not divisible by $3$. It meets neither of the conditions.
> The amount in cents must be divisible by $6$, so by $2$ and by $3$. The number $2736$ is even, and its digit sum is $18$. One T-shirt costs €$4.56$.

:::simboli
n | exponent of the power | | | for $7^n$ the last digit repeats in a cycle
m | modulus (divisor) | | | in the notation $a \equiv b \pmod{m}$
a, b | integers that we compare by their remainder | | | in the rucksack example, the unknown digits; in the simulation $a$ is the base of the power
d | divisor | | | the remainder is one of the numbers $0, 1, \dots, d - 1$
:::
