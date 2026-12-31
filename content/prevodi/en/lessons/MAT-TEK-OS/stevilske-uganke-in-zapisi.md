---
izvirnik: afeb3dac0f01
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Do a short experiment with a pencil. Copy three daily maximum temperatures from the weather forecast, for example $31$, $27$ and $42$ (a hot day in the desert). Swap the digits of each one and subtract the smaller number from the larger:

- $31 - 13 = 18$,
- $72 - 27 = 45$,
- $42 - 24 = 18$.

All the differences are divisible by $9$. Try it with your own numbers too. Is this a coincidence? No. The reason is that the digit $3$ in the number $31$ does not mean three but thirty.

In competitions there are many problems that seem to call for guessing: letters instead of digits, mysterious numbers with reversed digits, long sequences where they ask for the hundredth term. All of them can be solved with a few tools: the **place value of digits**, **reasoning by columns** and **looking for a pattern**. Once you master them, a short, reliable calculation replaces guessing.

## Razlaga

**1. A digit and its value.** The number $\overline{ab}$ is written with two digits: $a$ is the tens digit and $b$ the units digit. The bar over the letters tells us that this is not the product $a \cdot b$ but the way the number is written. Its value is

$$\overline{ab} = 10a + b, \qquad \overline{abc} = 100a + 10b + c.$$

So $\overline{47} = 40 + 7$, not $4 \cdot 7$ and not $4 + 7$.

*Hitri preizkus:* write $\overline{x5}$ using place values. *(Odgovor: $10x + 5$.)*

**2. Reversed digits.** Now you can explain the experiment from the introduction. If you swap the digits, you get $\overline{ba} = 10b + a$. The difference is

$$\overline{ab} - \overline{ba} = (10a + b) - (10b + a) = 9a - 9b = 9(a - b).$$

So the difference is always nine times the difference of the digits. You can even read off from it by how much the digits differ: for $45$ we have $a - b = 5$.

*Hitri preizkus:* the difference between a number and the reversed number is $63$. By how much do the digits differ? *(Odgovor: by $7$.)*

:::premisli
What do you predict for three-digit numbers: by what is the difference $\overline{abc} - \overline{cba}$ always divisible? Test it on $852$.
---
It is divisible by $99$. We have $\overline{abc} - \overline{cba} = 99a - 99c = 99(a - c)$, because the middle digit cancels out. Example: $852 - 258 = 594$, which is $99 \cdot 6$.
:::

**3. Cryptograms.** A **cryptogram** is a calculation in which the digits are replaced by letters. The rules are always the same: the same letter means the same digit, different letters mean different digits, and the first digit of a multi-digit number is not $0$. You solve it column by column, as in written addition, with two observations:

- When adding two numbers, the **carry** into the next column is at most $1$, because $9 + 9 + 1 = 19$.
- If the sum has one more digit than the two numbers added, its first digit is $1$.

Writing with place values helps too: the whole cryptogram becomes one equation with digits.

*Hitri preizkus:* in $\mathrm{A} + \mathrm{A} = \mathrm{BC}$ the number $\mathrm{BC}$ has two digits. Which digit is $\mathrm{B}$? *(Odgovor: $1$, because $\mathrm{A} + \mathrm{A}$ is at most $18$.)*

**4. Sequences with a constant difference.** At a mountain station they measure $12\,\mathrm{cm}$ of snow on the morning of the first day, then every day another $3\,\mathrm{cm}$ falls and nothing melts.

| day $n$ | snow [cm] | additions |
|---|---|---|
| $1$ | $12$ | $0$ |
| $2$ | $15$ | $1$ |
| $3$ | $18$ | $2$ |
| $4$ | $21$ | $3$ |

By day $n$ there have been $n - 1$ additions of $3\,\mathrm{cm}$, so the $n$-th term is $12 + 3(n - 1)$. Careful: there are $n - 1$ additions, not $n$, because on the first day there had not yet been any.

*Hitri preizkus:* how much snow is there on day $10$? *(Odgovor: $12 + 27 = 39\,\mathrm{cm}$.)*

:::premisli
By this rule, will there ever be exactly $100\,\mathrm{cm}$ of snow? Answer without calculating day by day: what do all the terms have in common?
---
No. All the terms are $12$ plus a multiple of $3$, so they leave the remainder $0$ when divided by $3$. Since $100 - 12 = 88$ and $88$ is not divisible by $3$, $100$ is not a term of the sequence either. On day $30$ there is $99\,\mathrm{cm}$, and on the next day already $102\,\mathrm{cm}$.
:::

**5. Repeating patterns.** The phases of the Moon, the tides and the seasons repeat in a cycle. If a pattern has length $k$, the $n$-th term is the same as the term in the place given by the remainder of $n$ when divided by $k$. Careful: the remainder $0$ means the **last** place in the cycle, not the first, because the $k$-th term already gives it.

*Hitri preizkus:* a pattern goes red, blue, green, red, blue, green … What colour is term $30$? *(Odgovor: $30$ is divisible by $3$, the remainder is $0$, so it is green.)*

## Rešeni primeri

### Example 1 (easier): the weather on an island

On an island the weather repeats in a four-day cycle: sun, sun, cloud, rain. 1 May is the first day of the cycle (sun). What will the weather be on 31 May, and how many rainy days will there be in May?

**Podatki:** a cycle of length $4$: sun, sun, cloud, rain; 1 May is in place 1 of the cycle; May has $31$ days
**Iščemo:** the weather on 31 May and the number of rainy days in May

:::formula
The place of day $n$ in the cycle is the remainder of $n$ when divided by $4$ (the remainder $0$ means place 4).
:::

**Rešitev:**

1. 1 May is in place 1, 2 May in place 2 …, so day $n$ is in the place given by the remainder of $n$ when divided by $4$.
2. $31 = 7 \cdot 4 + 3$, the remainder is $3$, so place 3: cloud.
3. Rain is in place 4, that is, at the remainder $0$. The rainy days are multiples of $4$: $4, 8, \dots, 28$.
4. There are $28 : 4 = 7$ such days; the next multiple, $32$, is greater than $31$, so it is already in June.
5. Answer: it will be cloudy on 31 May; there will be $7$ rainy days in May.

### Example 2: a flock with a mystery number

An ornithologist counted a two-digit number of birds in a flock. When he wrote the digits in reverse order, he got a number that is greater by $27$. The sum of the digits is $11$. How many birds are in the flock?

**Podatki:** the number $\overline{ab}$; $\overline{ba} - \overline{ab} = 27$; $a + b = 11$
**Iščemo:** the number $\overline{ab}$

:::formula
$\overline{ba} - \overline{ab} = 9(b - a)$
:::

**Rešitev:**

1. With place values: $\overline{ba} - \overline{ab} = 9(b - a) = 27$, so $b - a = 3$.
2. From $a + b = 11$ and $b - a = 3$: if we add the two equations, we get $2b = 14$, so $b = 7$.
3. Then $a = 11 - 7 = 4$.
4. We check: $74 - 47 = 27$, the sum of the digits is $4 + 7 = 11$.
5. Answer: there are $47$ birds in the flock.

### Example 3 (harder): a cryptogram about ice

Solve the cryptogram $\overline{\mathrm{LE}} + \overline{\mathrm{EL}} = \overline{\mathrm{DLD}}$. (The Slovenian word *led* means ice.) Different letters mean different digits, and a first digit is not $0$.

**Podatki:** $\overline{\mathrm{LE}} + \overline{\mathrm{EL}} = \overline{\mathrm{DLD}}$; different letters, different digits; $\mathrm{L}, \mathrm{E}, \mathrm{D} \neq 0$ (they are all first digits)
**Iščemo:** the digits $\mathrm{L}$, $\mathrm{E}$, $\mathrm{D}$

:::formula
$\overline{xy} = 10x + y$, $\overline{xyz} = 100x + 10y + z$; the sum of two different two-digit numbers is at most $99 + 98$.
:::

**Rešitev:**

1. Because $\mathrm{L} \neq \mathrm{E}$, the two numbers added are different. The sum of two different two-digit numbers is at most $99 + 98 = 197$. So the three-digit sum starts with $1$: $\mathrm{D} = 1$.
2. The left-hand side with place values: $(10\mathrm{L} + \mathrm{E}) + (10\mathrm{E} + \mathrm{L}) = 11\mathrm{L} + 11\mathrm{E}$.
3. The right-hand side: $\overline{1\mathrm{L}1} = 100 + 10\mathrm{L} + 1 = 101 + 10\mathrm{L}$.
4. We set both sides equal and subtract $10\mathrm{L}$. What is left: the sum $\mathrm{L} + 11\mathrm{E}$ must be $101$.
5. Because $\mathrm{L}$ is a digit (at most $9$), $11\mathrm{E}$ must be at least $92$. The only possibility is $\mathrm{E} = 9$, because $11 \cdot 9 = 99$, while $11 \cdot 8 = 88$ is too little.
6. So $\mathrm{L} = 101 - 99 = 2$.
7. We check: $29 + 92 = 121$, and the digits $2$, $9$, $1$ are different.
8. Answer: $\mathrm{L} = 2$, $\mathrm{E} = 9$, $\mathrm{D} = 1$; the calculation is $29 + 92 = 121$.

### Example 4: your turn – a weather diary

A weather forecaster numbered the pages of his diary from $1$ onwards and wrote exactly $270$ digits in doing so. How many pages does the diary have?

**Podatki:** the pages are numbered $1, 2, 3, \dots$; $270$ digits written in total
**Iščemo:** the number of pages

:::formula
There are $9$ one-digit pages and $90$ two-digit ones (from $10$ to $99$); each three-digit page uses $3$ digits.
:::

**Rešitev:**

1. Pages from $1$ to $9$ use $9$ digits.
2. There are $90$ pages from $10$ to $99$, and they use $90 \cdot 2 = 180$ digits. Up to page $99$ that makes $9 + 180 = 189$ digits.
3. That leaves $270 - 189 = 81$ digits for the three-digit pages.
4. Work it out yourself: how many three-digit pages are there, and which is the last one?

:::premisli
How many three-digit pages use $81$ digits, and which number is the last?
---
$81 : 3 = 27$ three-digit pages. The first is $100$, so the last is $99 + 27 = 126$ (not $100 + 27$). The diary has $126$ pages.
:::

## Pogoste napake

- **Reading the digits as a product or a sum.** “$\overline{ab}$ is $a \cdot b$” or “$a + b$” forgets about places. The tens digit is worth ten times as much: $\overline{ab} = 10a + b$. Writing with place values turns every puzzle with reversed digits into an equation.
- **The remainder $0$ as the first place.** Anyone who thinks that the remainder $0$ means the start of the cycle is one place out. You get the remainder $0$ at $4$, $8$, $12$ …, and these days are the last in a cycle of length $4$.
- **A forgotten carry.** In a cryptogram someone writes $\mathrm{A} + \mathrm{B} = \mathrm{C}$ in a column even though $1$ came over from the column on the right. Every column can have a carry of $0$ or $1$; check both possibilities.
- **Forgotten conditions.** A solution in which two letters have the same digit or a number starts with $0$ is not a solution. At the end always check all the rules and the whole calculation, not just one column.
- **One too few when counting.** From $100$ to $126$ there are not $26$ numbers but $126 - 100 + 1 = 27$. Both ends count.

## Povzetek

- $\overline{ab} = 10a + b$, $\overline{abc} = 100a + 10b + c$; the bar means the digits as written, not a product.
- $\overline{ab} - \overline{ba} = 9(a - b)$ and $\overline{abc} - \overline{cba} = 99(a - c)$.
- Cryptogram: same letter, same digit; different letters, different digits; the first digit is not $0$. The carry in a sum of two numbers is at most $1$; a longer sum starts with $1$.
- A sequence with a constant difference $d$: the $n$-th term is the first term $+ (n - 1)d$.
- A repeating pattern of length $k$: you get the place from the remainder on division by $k$; the remainder $0$ is the last place.
- Numbers from $m$ to $n$: there are $n - m + 1$ of them.

## Drugače: Na sliki

Imagine place values as compartments: the left one holds the tens and the right one the ones.

```
   tens   | ones               tens   | ones
    4     |   7    = 47        7     |   4    = 74
 4 · 10   | 7 · 1              7 · 10 | 4 · 1
```

When you swap the digits, the tens compartment has $7$ instead of $4$, so $3$ units more, while the ones compartment has $3$ units fewer. Each such unit moves from the ones to the tens and grows from $1$ to $10$, so it gains $9$. That is why $74 - 47 = 3 \cdot 9 = 27$.

As for the cryptogram $\overline{\mathrm{LE}} + \overline{\mathrm{EL}}$, draw it as a written addition with the carry above the columns:

```
   carry:   1  1
               L  E          2  9
            +  E  L       +  9  2
            -------       -------
            D  L  D       1  2  1
```

First ask yourself what is in the leftmost column: only the carry falls there, so $\mathrm{D} = 1$.

## Drugače: Bolj natančno

We can write every natural number with place values:
$$\overline{a_k \dots a_1 a_0} = a_k \cdot 10^k + \dots + a_1 \cdot 10 + a_0.$$

Since $10 = 9 + 1$, every power of $10$ leaves the remainder $1$ when divided by $9$. So a number and the sum of its digits leave the same remainder when divided by $9$. It follows that:

- every shuffling of the digits preserves the remainder on division by $9$, so the difference between a number and the shuffled number is always divisible by $9$ (not only for reversed digits);
- when a three-digit number is reversed, the middle digit does not move, so we even get divisibility by $99$.

A sequence with a constant difference $d$ and first term $a_1$ has the $n$-th term $a_n = a_1 + (n - 1)d$. A number $m$ is a term of such a sequence exactly when $m - a_1$ is a non-negative multiple of $d$. For a pattern of length $k$ the $n$-th term is equal to the $r$-th, where $r$ is the remainder of $n$ when divided by $k$ (and $r = k$ if the remainder is $0$).

## Preveri se

? Which expression has the value of the three-digit number $\overline{abc}$?
- $a \cdot b \cdot c$
~ The bar over the letters means the number written with these digits, not a product. The digits stand in different places.
- $a + b + c$
~ This is the sum of the digits. The hundreds digit is worth a hundred, not one.
+ $100a + 10b + c$
- $10a + 10b + c$
~ The first digit stands in the hundreds place, so you multiply it by $100$, not by $10$.
> Each place is worth ten times as much as the one to its right: hundreds, tens, ones.

? Roughly how many digits do you write when you write down all the numbers from $1$ to $1000$?
- About $1000$
~ This is the number of numbers, not of digits. Most of the numbers have three digits and use $3$ digits each.
+ About $3000$
- About $4000$
~ Only the number $1000$ has four digits. Most of the numbers have $3$ digits, not $4$.
> Exactly: $9 + 180 + 2700 + 4 = 2893$. Since $900$ of the $1000$ numbers have three digits, the result is close to $3 \cdot 1000$.

? Why is the difference $\overline{ab} - \overline{ba}$ always divisible by $9$?
- Because the sum $\overline{ab} + \overline{ba}$ is also always divisible by $9$.
~ Not true: $31 + 13 = 44$ is not divisible by $9$. The sum is $11(a + b)$, divisible by $11$; it is the difference that is divisible by $9$.
+ Because $(10a + b) - (10b + a) = 9a - 9b = 9(a - b)$.
- Because both numbers are divisible by $9$.
~ The number $31$ is not divisible by $9$, yet $31 - 13 = 18$ is still divisible. Only the difference is divisible.
> With place values, the ones are subtracted from the tens: each digit contributes a multiple of $9$.

? Tulips grow in a row in a flower bed: red, yellow, white, red, yellow, white … Which one in the row is white?
- $100.$
~ $100 = 33 \cdot 3 + 1$, the remainder $1$ is the first place, a red tulip.
- $101.$
~ The remainder $2$ is the second place, yellow. The remainder $0$ means the last place in the cycle, not the first.
+ $102.$
- $103.$
~ $103 = 34 \cdot 3 + 1$, the remainder is $1$, a red tulip.
> White is in place 3 of the cycle, so at the remainder $0$: $102 = 34 \cdot 3$.

? In the cryptogram $\mathrm{A} + \mathrm{A} + \mathrm{A} = \overline{\mathrm{BA}}$, $\mathrm{A}$ and $\mathrm{B}$ are different digits. What is true?
- $\mathrm{A} = 0$, $\mathrm{B} = 0$
~ Different letters must be different digits, and $\overline{\mathrm{BA}}$ must not start with $0$.
- $\mathrm{A} = 6$, $\mathrm{B} = 1$
~ $6 + 6 + 6 = 18$: the first digit matches, but the last is $8$, not $6$. Check the whole calculation, not just one column.
+ $\mathrm{A} = 5$, $\mathrm{B} = 1$
- $\mathrm{A} = 3$, $\mathrm{B} = 9$
~ $3 + 3 + 3 = 9$ has one digit, but $\overline{\mathrm{BA}}$ is a two-digit number.
> With place values: $3\mathrm{A} = 10\mathrm{B} + \mathrm{A}$, so $2\mathrm{A} = 10\mathrm{B}$ and $\mathrm{A} = 5\mathrm{B}$. The only digit is $\mathrm{A} = 5$ with $\mathrm{B} = 1$: $5 + 5 + 5 = 15$.

:::simboli
a | tens digit (hundreds digit in a three-digit number) | | | from 1 to 9
b | units digit (tens digit in a three-digit number) | | | from 0 to 9
c | units digit of a three-digit number | | | from 0 to 9
a_0 | units digit | | |
a_1 | tens digit | | | elsewhere: the first term of a sequence with a constant difference
a_k | digit in the highest place | | | its place has the value 10ᵏ
k | place of the highest digit | | | elsewhere: the length of a repeating pattern
n | number of the term (day) | | | elsewhere: the last number when counting from m to n
x | tens digit (hundreds digit in a three-digit number) | | |
y | units digit (tens digit in a three-digit number) | | |
z | units digit of a three-digit number | | |
:::
