---
izvirnik: 5e44da3f3b3d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A kitchen riddle. Grandma has dried $738$ plums. She has $9$ identical jars and wants to put the same number of plums in each, with none left over. Will it work out?

Do not divide. Try to guess with just one hint: $7 + 3 + 8 = 18$.

If you said “yes”, you are right: $82$ plums go into each jar. But how can the sum of the digits tell us anything about division? By the end of this lesson you will be able to tell for $2$, $3$, $5$, $9$ and $10$ whether the division works out, just by looking at the digits. This comes in handy when you share biscuits among trays, eggs among boxes, or adapt a recipe for more people.

## Razlaga

We build the rules one after another. After each one there is a short check with the answer.

**1. Divisible, multiple.** The number $a$ is **divisible** by the number $b$ if the division $a : b$ leaves no remainder. Example: $18 : 6 = 3$, there is no remainder, so $18$ is divisible by $6$. We also say that $18$ is a **multiple** of $6$. But in $20 : 6 = 3$ there are $2$ left over, so $20$ is not divisible by $6$.

*Preizkus:* you put $24$ eggs into boxes of $6$. Is any egg left over? *Odgovor: no, $24 : 6 = 4$, so $24$ is divisible by $6$.*

**2. Even and odd numbers.** When you lay the table, you put forks and knives in pairs. If there are $8$ items, you get $4$ pairs. With $7$ items one is left on its own. Numbers that can be split into pairs (are divisible by $2$) are **even**: $0, 2, 4, 6, 8, 10, \dots$ The others are **odd**: $1, 3, 5, 7, 9, \dots$ The number $0$ is even too, because $0 : 2 = 0$ without a remainder.

*Preizkus:* is $15$ even or odd? *Odgovor: odd, one item is left without a pair.*

**3. Divisibility by 10.** Every ten is divisible by $10$, and so is every hundred and every thousand. The number $4\,370 = 4\,000 + 300 + 70$ is therefore divisible by $10$. But in $4\,373$ there are $3$ ones left over. The rule: a number is divisible by $10$ if it **ends in $0$**.

**4. Divisibility by 5 and by 2.** Because $10 = 2 \cdot 5$, all tens are also divisible by $5$ and by $2$. Only the **last digit** decides about divisibility:

| divisible by | the last digit must be | example |
|---|---|---|
| $10$ | $0$ | $570$ |
| $5$ | $0$ or $5$ | $265$, $340$ |
| $2$ | $0, 2, 4, 6$ or $8$ (even) | $3\,478$ |

*Preizkus:* is $575$ divisible by $5$? By $10$? *Odgovor: by $5$ yes (it ends in $5$), by $10$ no.*

In the simulation below (“Divisibility rules in the hundred square”) set the slider “divisible by” to $5$, then to $10$. Look at the coloured squares: in both cases they form vertical columns, because only the last digit decides.

:::premisli
A number is divisible by $2$ and also by $5$. Predict: is it certainly divisible by $10$?
---
Yes. Divisible by $2$ means an even last digit; divisible by $5$ means a last digit of $0$ or $5$. Only $0$ meets both conditions at once, and that is exactly the rule for $10$.
:::

**5. Divisibility by 3.** Here the last digit does not help: $13$ is not divisible by $3$ but $33$ is, even though both end in $3$. What helps is the **digit sum**, that is, the sum of all the digits of the number. The rule: a number is divisible by $3$ if the sum of its digits is divisible by $3$. Example: for $1\,245$ the sum is $1 + 2 + 4 + 5 = 12$, $12$ is divisible by $3$, so $1\,245$ is divisible too.

*Preizkus:* is $72$ divisible by $3$? *Odgovor: yes, $7 + 2 = 9$, and $9$ is divisible by $3$.*

:::premisli
Why can't we look at just the last digit for divisibility by $3$, as we do for $5$?
---
Because $10$ is not divisible by $3$. So tens are not “safe”: each one leaves a remainder of $1$ when divided by $3$. We have to count up these remainders, and that is exactly what the digit sum does.
:::

**6. Divisibility by 9.** The rule is the same as for $3$, only with $9$: a number is divisible by $9$ if the digit sum is divisible by $9$. For Grandma's plums $7 + 3 + 8 = 18 = 2 \cdot 9$, so $738$ is divisible by $9$.

Every number divisible by $9$ is also divisible by $3$, because $9 = 3 \cdot 3$. The reverse is not true: $12$ is divisible by $3$ but not by $9$.

*Preizkus:* is $1\,236$ divisible by $9$? *Odgovor: the sum is $12$, which is not divisible by $9$, so no. But it is divisible by $3$.*

## Rešeni primeri

### Example 1 (easier): bags of fruit and nuts

A school canteen kitchen receives $348$ apples, $1\,275$ walnuts and $4\,090$ hazelnuts. Which quantities can it pack with nothing left over into bags of $2$, of $5$ and of $10$?

**Podatki:** quantities $348$, $1\,275$ and $4\,090$; bag sizes $2$, $5$ and $10$
**Iščemo:** which quantities are divisible by $2$, by $5$ and by $10$

:::formula
For $2$, $5$ and $10$ only the last digit decides: even for $2$, $0$ or $5$ for $5$, $0$ for $10$.
:::

**Rešitev:**

1. $348$ ends in $8$, which is even. It is divisible by $2$ but not by $5$ or $10$, because it does not end in $0$ or $5$.
2. $1\,275$ ends in $5$. It is divisible by $5$, not by $2$ (the last digit is odd) and not by $10$ (it is not $0$).
3. $4\,090$ ends in $0$, so it is divisible by $2$, by $5$ and by $10$.
4. Answer: the apples go into bags of $2$, the walnuts into bags of $5$, the hazelnuts into bags of $2$, $5$ or $10$.

### Example 2: biscuits in boxes

A bakery has baked three batches of biscuits: $5\,241$, $7\,326$ and $4\,805$ pieces. Which batches can it pack into boxes of $3$, and which into boxes of $9$?

**Podatki:** batches of $5\,241$, $7\,326$ and $4\,805$ biscuits; boxes of $3$ and of $9$
**Iščemo:** which numbers are divisible by $3$ and which by $9$

:::formula
Divisible by $3$ (by $9$) if the digit sum is divisible by $3$ (by $9$).
:::

**Rešitev:**

1. $5\,241$: $5 + 2 + 4 + 1 = 12$. $12$ is divisible by $3$ but not by $9$. The batch goes into boxes of $3$, not of $9$.
2. $7\,326$: $7 + 3 + 2 + 6 = 18$. $18$ is divisible by $3$ and by $9$. The batch goes into both kinds of box.
3. $4\,805$: $4 + 8 + 0 + 5 = 17$. $17$ is divisible neither by $3$ nor by $9$.
4. Check for the second batch: $9 \cdot 814 = 7\,326$, so the division $7\,326 : 9 = 814$ really does work out.
5. Answer: the first and second batches go into boxes of $3$, only the second into boxes of $9$.

### Example 3 (harder): a smudged order

On a note with an order for doughnuts the last digit is smudged: $47*$. The cook knows two things: the doughnuts were put on trays of $3$ with none left over, and the number of doughnuts is even. How many doughnuts were ordered?

**Podatki:** the number $47*$, divisible by $3$, even
**Iščemo:** the digit $*$ and the number of doughnuts

:::formula
Divisible by $3$: digit sum divisible by $3$. Even: last digit even.
:::

**Rešitev:**

1. Sum of the known digits: $4 + 7 = 11$. The whole sum is $11 + *$.
2. The multiples of $3$ between $11$ and $20$ are $12$, $15$ and $18$. Larger sums are not possible, because $*$ is a single digit (at most $9$).
3. So $*$ can be $1$, $4$ or $7$, since $11 + 1 = 12$, $11 + 4 = 15$ and $11 + 7 = 18$.
4. Of the digits $1$, $4$ and $7$ only $4$ is even.
5. Check: $3 \cdot 158 = 474$, so $474$ really is divisible by $3$.
6. Answer: $474$ doughnuts were ordered.

### Example 4 – your turn

There are $3*5$ sugar cubes in the pantry; the middle digit has been rubbed out. The cubes can be shared among $9$ cups with none left over. Which digit is missing, and how many cubes go into each cup?

**Podatki:** the number $3*5$, divisible by $9$; $9$ cups
**Iščemo:** the digit $*$ and the number of cubes in a cup

:::formula
Divisible by $9$: digit sum divisible by $9$.
:::

**Rešitev:**

1. Sum of the known digits: $3 + 5 = 8$. The whole sum is $8 + *$.
2. The nearest multiple of $9$ is $9$; the next one, $18$, would require $* = 10$, which is not a digit.
3. Find $*$ and calculate how many cubes go into a cup, then check:

:::premisli
Which digit is $*$, and how many cubes are in each cup?
---
$* = 1$, because $8 + 1 = 9$. There are $315$ cubes and $315 : 9 = 35$, since $9 \cdot 35 = 315$. $35$ cubes go into each cup.
:::

## Pogoste napake

- **Digit sum for 2, 5 or 10.** If you add $2 + 5 = 7$ for $25$ and conclude that $25$ is not divisible by $5$, you are mistaken. For these divisors only the last digit counts, because the tens are already divisible.
- **Last digit for 3.** “$1\,243$ ends in $3$, so it is divisible by $3$.” It is not: the digit sum is $10$, and that is not divisible by $3$. For $3$ and $9$ add up all the digits.
- **Mixing up 5 and 10.** $45$ ends in $5$, so it is divisible by $5$ but not by $10$. For $10$ the last digit must be $0$.
- **Concluding 9 from 3.** “The digit sum $12$ is divisible by $3$, so the number is divisible by $9$ too.” Not true: $12$ is not divisible by $9$. Only the reverse holds: $3$ follows from $9$.
- **Zero is not even.** The number $0$ is even, because $0 : 2 = 0$ without a remainder.

## Povzetek

- A number is divisible by $b$ if division by $b$ leaves no remainder; such a number is a multiple of $b$.
- Even numbers are divisible by $2$ and end in $0, 2, 4, 6, 8$; odd numbers end in $1, 3, 5, 7, 9$. The number $0$ is even too.
- By $2$: last digit even. By $5$: last digit $0$ or $5$. By $10$: last digit $0$.
- By $3$: digit sum divisible by $3$. By $9$: digit sum divisible by $9$.
- Divisible by $9$ also means divisible by $3$; divisible by $10$ also means divisible by $2$ and by $5$. The reverse is not always true.

## Drugače: Na sliki

Imagine a hundred square: the numbers from $1$ to $100$ in rows of ten.

:::risba mreža
opis: The first three rows of the hundred square: the numbers from 1 to 30, ten in each row. In the first row are 1 to 10, in the second 11 to 20, in the third 21 to 30.
vrstic: 3
stolpcev: 10
številke: da
:::

The multiples of $10$ are all in the last column. The multiples of $5$ are in the fifth and the last column. The even numbers fill every second column. The pattern is upright, because the last digit does not change within a column.

The multiples of $9$, however, form a slanting line: $9, 18, 27, 36, \dots$ Up to $81$ they move one square to the left in each new row. Up to $90$ they all have a digit sum of $9$. The multiples of $3$ form several slanting lines like this. That is why for $3$ and $9$ we look not at the column but at the digit sum.

## Drugače: Bolj natančno

**Why only the last digit counts for 2, 5 and 10.** We split every number into tens and ones, for example $3\,478 = 3\,470 + 8$. The part $3\,470$ is a multiple of $10$, so it is divisible by $2$, by $5$ and by $10$. Only the last digit $8$ is left to decide.

**Why the digit sum counts for 3 and 9.** The numbers $10$, $100$, $1\,000$ are $1$ more than $9$, $99$, $999$, which are all divisible by $9$ (and by $3$). Let us take $348$ and use the distributive law:

$$348 = 3 \cdot 100 + 4 \cdot 10 + 8$$

$$= 3 \cdot (99 + 1) + 4 \cdot (9 + 1) + 8$$

$$= \underbrace{3 \cdot 99 + 4 \cdot 9}_{\text{divisible by } 9} + \underbrace{(3 + 4 + 8)}_{\text{digit sum}}$$

The first part is $297 + 36 = 333$ and is divisible by $9$. So divisibility by $9$ (or by $3$) is decided only by the digit sum $3 + 4 + 8 = 15$. Because $15$ is divisible by $3$ but not by $9$, $348$ is divisible by $3$ ($348 : 3 = 116$) but not by $9$.

## Preveri se

? Which statement is correct?
- Every number divisible by $3$ is also divisible by $9$.
~ It is the reverse that holds. $12$ is divisible by $3$ but not by $9$.
+ A number that ends in $0$ is divisible by $2$, by $5$ and by $10$.
- The number $0$ is odd.
~ $0 : 2 = 0$ without a remainder, so $0$ is even.
- A number is divisible by $3$ if it ends in $3$.
~ For $3$ the last digit does not decide: $13$ is not divisible by $3$. Add up all the digits.
> If a number ends in $0$, it is a multiple of $10$, and $10$ is divisible by $2$ and by $5$.

? Which digit must you put in place of $*$ so that the number $52*$ is divisible by $9$?
- $7$
~ $7$ is the sum of the known digits $5 + 2$. We are looking for the digit that brings this sum up to a multiple of $9$.
- $9$
~ For $9$ the last digit does not decide. The sum $5 + 2 + 9 = 16$ is not divisible by $9$.
+ $2$
- $5$
~ The sum $5 + 2 + 5 = 12$ is divisible by $3$ but not by $9$. You mixed up the rules for $3$ and $9$.
> The sum of the known digits is $5 + 2 = 7$. It is $2$ short of $9$, so $* = 2$. Check: $9 \cdot 58 = 522$.

? Nik wrote: “The number $1\,243$ ends in $3$, so it is divisible by $3$.” Where is the mistake?
- There is no mistake, the conclusion is correct.
~ Check with the digit sum: $1 + 2 + 4 + 3 = 10$, which is not divisible by $3$.
+ For $3$ it is not the last digit that decides but the digit sum, and that is $10$.
- The only mistake is that the number is odd.
~ An odd number can be divisible by $3$, for example $15$. Whether it is even does not matter here.
> For $3$ we add up all the digits: $1 + 2 + 4 + 3 = 10$. Because $10$ is not divisible by $3$, neither is $1\,243$.

? Compare the numbers $2\,340$ and $2\,345$. What is true?
- Both are divisible by $10$.
~ For $10$ the last digit must be $0$. $2\,345$ ends in $5$.
- Both are even.
~ Only $2\,340$ has an even last digit. $2\,345$ ends in the odd digit $5$.
+ Both are divisible by $5$, but only $2\,340$ is divisible by $10$.
> Both end in $0$ or $5$, so they are divisible by $5$. For $10$ you need the last digit $0$, which only $2\,340$ has.

? For dessert you have $135$ strawberries and $9$ guests. Can each guest get the same number of strawberries with none left over?
- No, because $135$ does not end in $9$.
~ For $9$ we look not at the last digit but at the digit sum.
- No, because $135$ is an odd number.
~ An odd number can be divisible by $9$; being even only tells you whether it is divisible by $2$.
+ Yes, each gets $15$ strawberries.
- Yes, each gets $45$ strawberries.
~ That is $135 : 3$. There are $9$ guests, so divide by $9$, not by $3$.
> The digit sum is $1 + 3 + 5 = 9$, so $135$ is divisible by $9$: $135 : 9 = 15$.

:::simboli
a | the number we divide (dividend) | | | it is divisible by $b$ if $a : b$ leaves no remainder
b | the number we divide by (divisor) | | | $a$ is a multiple of $b$
:::
