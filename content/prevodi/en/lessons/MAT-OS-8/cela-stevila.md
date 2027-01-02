---
izvirnik: db3af98fe390
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Your classmate Žan went with his uncle to the building site of a block of flats. On the plan he saw height markings: ground floor $0\,\text{m}$, basement $-3\,\text{m}$, garage $-6\,\text{m}$, roof $9\,\text{m}$. At school he claims: “The garage is higher than the basement, because $6$ is more than $3$.”

Is Žan right? Builders, bricklayers and carpenters have to read numbers below zero without a mistake, otherwise the stairs from the basement would lead the wrong way. By the end of the lesson you will be able to judge Žan's claim yourself.

## Razlaga

We build up the topic piece by piece. After each piece there is a short check, with the answer in brackets.

**1. Integers.** On a building site, height is measured from the ground floor. Whatever is above it has a positive marking, whatever is below it a negative one. The ground floor is marked $0$.

The natural numbers $1, 2, 3, \dots$, the number $0$ and the negative numbers $-1, -2, -3, \dots$ together make up the **integers**:

$$\mathbb{Z} = \{\dots, -2, -1, 0, 1, 2, \dots\}$$

Numbers greater than $0$ are **positive**, and numbers less than $0$ are **negative**. The number $0$ is neither positive nor negative.

*Preizkus:* Is $-3$ an integer? *(Yes, a negative integer.)*

**2. The number line.** On a line we choose a point for $0$ and the length of one step, the **unit**. We mark positive numbers to the right of $0$ and negative ones to the left. The step between neighbouring numbers is the same everywhere.

:::risba premica
opis: A number line with integers from −6 to 3. The marks are equally spaced; negative numbers are to the left of 0, positive ones to the right.
od: -6
do: 3
:::

A building plan is the same line, just stood upright: right means up, left means down. Of two numbers, the **greater is the one that lies further to the right**. That is why $-2 > -5$.

*Preizkus:* Which number is greater, $-1$ or $-4$? *($-1$, because it lies further to the right.)*

:::premisli
The garage is at $-6\,\text{m}$, the basement at $-3\,\text{m}$. Which lies higher? Predict, then find both numbers on the line above.
---
The basement. The number $-3$ lies to the right of $-6$, so $-3 > -6$. Žan is wrong: the garage is $3\,\text{m}$ below the basement.
:::

**3. Opposite numbers.** The first floor is $3\,\text{m}$ above the ground floor, the basement $3\,\text{m}$ below it. The numbers $3$ and $-3$ are **opposite numbers**: they lie at the same distance from $0$ but on opposite sides. We write the opposite of the number $a$ as $-a$.

- The opposite of $7$ is $-7$.
- The opposite of $-4$ is $4$, since $-(-4) = 4$.
- The opposite of $0$ is $0$.

A number and its opposite have the sum $0$: $a + (-a) = 0$.

*Preizkus:* Which number is the opposite of $-9$? *($9$.)*

**4. Absolute value.** A worker carries a bucket from the basement at $-3\,\text{m}$ to the ground floor and raises it by $3\,\text{m}$. From the first floor at $3\,\text{m}$ he lowers it to the ground floor, also by $3\,\text{m}$. The distance from zero is $3$ both times.

The **absolute value** of the number $a$, written $|a|$, is the distance of the number $a$ from $0$ on the number line. A distance is never negative, so $|a| \ge 0$.

Examples: $|5| = 5$, $|-5| = 5$, $|0| = 0$. Opposite numbers have the same absolute value: $|a| = |-a|$.

*Preizkus:* What is $|-6|$? *($6$.)*

In the simulation below (“Integers on the number line”) switch on “show the opposite number and the absolute value”. Move the “first number” slider from $4$ to $-4$. Notice: the point jumps to the other side of zero, but the absolute value stays $4$.

**5. Comparing.** Three rules sum up everything we have seen on the line:

| Numbers | The greater is | Example |
|---|---|---|
| with different signs | the positive one | $2 > -8$ |
| both positive | the one with the larger $\lvert a \rvert$ | $7 > 3$ |
| both negative | the one with the **smaller** $\lvert a \rvert$ | $-3 > -7$ |

:::premisli
Why is the greater of two negative numbers the one with the smaller absolute value?
---
A smaller absolute value means that the number is closer to zero. A negative number that is closer to zero lies further to the right, so it is greater. That is why the basement at $-3\,\text{m}$ is higher than the garage at $-6\,\text{m}$.
:::

*Preizkus:* Is $0 > -100$ true? *(Yes, every negative number is less than $0$.)*

## Rešeni primeri

### Example 1 (easier): ordering

Put the numbers $3$, $-6$, $0$, $-1$, $5$ in order from the smallest to the largest.

**Podatki:** the numbers $3$, $-6$, $0$, $-1$, $5$
**Iščemo:** the order from the smallest to the largest

:::formula
A smaller number lies further to the left. For negative numbers: a larger $|a|$ means a smaller number.
:::

**Rešitev:**

1. The negative numbers $-6$ and $-1$ are less than $0$ and less than the positive ones, so they come first.
2. Since $|-6| = 6$ is more than $|-1| = 1$, $-6$ lies further to the left: $-6 < -1$.
3. The positive numbers: $3 < 5$.
4. We put them together: $-6 < -1 < 0 < 3 < 5$.
5. Answer: the order is $-6$, $-1$, $0$, $3$, $5$.

### Example 2: opposite number and absolute value

Find the opposite number and the absolute value of the numbers $-9$ and $12$.

**Podatki:** the numbers $-9$ and $12$
**Iščemo:** the opposite numbers and the absolute values

:::formula
The opposite of $a$ is $-a$. The absolute value $|a|$ is the distance from $0$.
:::

**Rešitev:**

1. For $-9$: the opposite number is $-(-9) = 9$, because we move to the other side of zero. The distance from zero is $|-9| = 9$.
2. For $12$: the opposite number is $-12$, and the absolute value is $|12| = 12$.
3. We check: $|-9| = |9|$ and $|12| = |-12|$. Opposite numbers really do have the same absolute value.
4. Answer: $-9$ has the opposite number $9$ and the absolute value $9$; $12$ has the opposite number $-12$ and the absolute value $12$.

### Example 3 (harder): a lift on a building site

A construction lift carries material from the garage at a height of $-6\,\text{m}$ to the roof at a height of $9\,\text{m}$. How many metres does it travel in one direction?

**Podatki:** garage $-6\,\text{m}$, roof $9\,\text{m}$, ground floor $0\,\text{m}$
**Iščemo:** the distance between the heights in metres

:::formula
Numbers on opposite sides of zero: distance $= |a| + |b|$
:::

**Rešitev:**

1. The garage is below zero and the roof above it, so the lift passes the ground floor. We divide the journey into two parts.
2. From the garage to the ground floor: $|-6| = 6$, so $6\,\text{m}$.
3. From the ground floor to the roof: $|9| = 9$, so $9\,\text{m}$.
4. Add the two parts yourself, then check:

:::premisli
How many metres does the lift travel from the garage to the roof?
---
$6 + 9 = 15$, so $15\,\text{m}$. You can check by counting steps of $1\,\text{m}$ on the line: from $-6$ to $9$ there are $15$.
:::

## Pogoste napake

- **“$-6$ is more than $-3$, because $6 > 3$.”** This is Žan's mistake: he compares only the digits and forgets the sign. Of negative numbers, the greater is the one closer to zero. Use the line: $-3$ lies to the right of $-6$, so $-3 > -6$.
- **“$|5| = -5$, the absolute value changes the sign.”** Here the absolute value is confused with the opposite number. The absolute value is a distance, and that is never negative: $|5| = 5$.
- **“The opposite of $-3$ is $-3$, since an opposite number is negative.”** The opposite number lies on the other side of zero. So the opposite of $-3$ is positive: $-(-3) = 3$.
- **“$0$ is positive, because it has no minus sign.”** Zero separates the positive and the negative numbers and is neither one nor the other. It is, however, an integer and is its own opposite.
- **“From $-6\,\text{m}$ to $9\,\text{m}$ it is $9 - 6 = 3\,\text{m}$.”** When the numbers are on opposite sides of zero, the way leads across zero. We add the absolute values: $6 + 9 = 15$.

## Povzetek

- Integers $\mathbb{Z}$: the natural numbers, $0$ and the negative numbers $\dots, -2, -1$.
- On the number line the greater number is always further to the right; $0$ is neither positive nor negative.
- The opposite numbers $a$ and $-a$ are equally far from $0$ on opposite sides; $a + (-a) = 0$ and $-(-a) = a$.
- The absolute value $|a|$ is the distance from $0$ and is never negative; $|a| = |-a|$.
- Of two negative numbers, the greater is the one with the smaller absolute value.
- The distance between two numbers on opposite sides of zero is the sum of their absolute values.

## Drugače: Na sliki

A cross-section of the house as shown on the building plan (the heights in metres are on the right):

:::risba skica
opis: A cross-section of a house with heights in metres. The garage floor is at −6, the basement floor at −3, the ground floor at 0 (at the level of the ground outside), the first floor at +3, the top of the roof at +9. The garage and the basement are underground.
območje: 0; -7 .. 17; 10
pravokotnik: 0; -7 .. 11,5; 0 | siva
pravokotnik: 1; -6 .. 9; 6 | ozadje
lik: 0,4; 6 -> 5; 9 -> 9,6; 6 | oranžna
črta: 1; 3 -> 9; 3
črta: 1; -3 -> 9; -3
črta: 0; 0 -> 11,5; 0 | debelo
napis: 5; 6,9 | roof
napis: 5; 4,5 | first floor
napis: 5; 1,5 | ground floor
napis: 5; -1,5 | basement
napis: 5; -4,5 | garage
črta: 13; -7 -> 13; 10 | puščica
črta: 5; 9 -> 13,3; 9 | črtkano siva
črta: 9; 3 -> 13,3; 3 | črtkano siva
črta: 11,5; 0 -> 13,3; 0 | črtkano siva
črta: 9; -3 -> 13,3; -3 | črtkano siva
črta: 9; -6 -> 13,3; -6 | črtkano siva
napis: 13,3; 9 | +9 m | desno
napis: 13,3; 3 | +3 m | desno
napis: 13,3; 0 | 0 m | desno | debelo
napis: 13,3; -3 | −3 m | desno
napis: 13,3; -6 | −6 m | desno
:::

- Higher means a greater number. The garage is the lowest, so $-6$ is the smallest of these numbers.
- The first floor ($+3$) and the basement ($-3$) are mirror images across the line of the ground floor: these are opposite numbers.
- The absolute value is the height you climb or descend on the stairs from the ground floor to the chosen level, regardless of direction. It is equally far to the basement and to the first floor: $|-3| = |3| = 3$.

## Drugače: Bolj natančno

We define the absolute value by cases:

$$|a| = \begin{cases} a, & a \ge 0 \\ -a, & a < 0 \end{cases}$$

The definition agrees with the distance from zero. If $a < 0$, then $-a > 0$, so $|a|$ really is non-negative. For example, for $a = -6$: $|-6| = -(-6) = 6$.

From the definition it follows that $|a| \ge 0$ for every $a$, that $|a| = 0$ exactly when $a = 0$, and that $|a| = |-a|$.

If $|x| = 5$, we have two solutions, $x = 5$ or $x = -5$, since exactly these two numbers are at a distance of $5$ from zero. The equation $|x| = -2$ has no solution, because a distance cannot be negative.

## Preveri se

? Which statement is correct?
- The number $0$ is positive.
~ $0$ is neither positive nor negative; it separates the two sides of the line.
- An opposite number is always negative.
~ The opposite of $-3$ is $3$, which is positive.
+ The absolute value of a number is never negative.
- $|-3| = -3$
~ The absolute value is the distance from zero, so $|-3| = 3$.
> $|a|$ is the distance from $0$, and a distance cannot be negative.

? What is $|-11| + |4|$?
- $-7$
~ You get this if you calculate $-11 + 4$ and leave out the absolute value.
- $7$
~ This is $11 - 4$. Both absolute values are positive, so you add them.
+ $15$
- $-15$
~ The absolute values are positive, so their sum cannot be negative.
> $|-11| = 11$ and $|4| = 4$, the sum is $11 + 4 = 15$.

? Miha puts the numbers $-2$, $5$, $-8$, $0$ in order from the smallest to the largest: $-2 < -8 < 0 < 5$, “because $2 < 8$”. What is wrong?
+ The negative numbers are swapped: the correct order is $-8 < -2$.
- The number $0$ should come first.
~ $0$ is greater than every negative number, so it comes after $-8$ and $-2$.
- The number $5$ should come before $0$.
~ $5$ is positive, so it is greater than $0$ and comes last.
- Nothing, the solution is correct.
~ Miha compared only the digits. Of negative numbers, the greater is the one closer to zero.
> $-8$ lies to the left of $-2$. Correct: $-8 < -2 < 0 < 5$.

? Compare the numbers $-15$ and $-9$ and their absolute values. What is true?
- $-15 > -9$ and $|-15| > |-9|$
~ For a negative number, a larger absolute value means that it lies further to the left, so it is smaller.
+ $-15 < -9$ and $|-15| > |-9|$
- $-15 < -9$ and $|-15| < |-9|$
~ The first part is correct, but $|-15| = 15$ is more than $|-9| = 9$.
> $-15$ is further from zero than $-9$: it has a larger absolute value and lies further to the left, so it is smaller.

? Builders put up an outside staircase from the bottom of a shaft at a height of $-4\,\text{m}$ to a terrace at a height of $7\,\text{m}$. What height does the staircase cover?
- $3\,\text{m}$
~ This is $7 - 4$. The heights are on opposite sides of zero, so you add the absolute values.
+ $11\,\text{m}$
- $-11\,\text{m}$
~ A height difference, as a distance, is never negative.
> To the ground floor it is $|-4| = 4\,\text{m}$, and from there another $|7| = 7\,\text{m}$; together $4 + 7 = 11\,\text{m}$.

:::simboli
a, b | integers | | | −a is the opposite of the number a
:::
