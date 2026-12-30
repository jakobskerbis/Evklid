---
izvirnik: 7952b584033b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a shop you buy three identical exercise books and one pencil for €1.20. You pay €7.20. How much does one exercise book cost? You can probably work this out in your head: from €7.20 you subtract the pencil and divide the rest into three parts, so an exercise book costs €2. But when the data are more tangled (ages that change with time, sides that depend on one another), guessing no longer works.

You already know how to solve linear equations. Now you will learn the other, often harder part: how to **set up** an equation from a text. This is the bridge between mathematics and the real world. Engineers, economists and physicists translate descriptions into equations every day.

## Razlaga

**1. From words to expressions.** A word problem is a story in which one number is unknown. We denote this number by a letter, most often $x$, and call it the **unknown**. We write the other quantities in the story as **expressions** that contain $x$.

Let us say Ana has $x$ euros. The table shows how to translate phrases into expressions:

| Text | Expression for Bor |
|---|---|
| Bor has $5$ euros more than Ana. | $x + 5$ |
| Bor has $5$ euros less than Ana. | $x - 5$ |
| Bor has three times as much as Ana. | $3x$ |
| Bor has half as much as Ana. | $\dfrac{x}{2}$ |

Watch the difference: “$3$ more” means adding ($x + 3$), while “three times as much” (in everyday speech also “three times more”) means multiplying ($3x$).

:::premisli
Bor has $5$ euros less than Ana, who has $x$ euros. A classmate writes $5 - x$. Why is this not right?
---
You have to take $5$ away from Ana's money, so $x - 5$. The expression $5 - x$ means that you take Ana's money away from $5$. If Ana has $20$ euros, Bor has $15$ euros, but the expression $5 - 20$ gives $-15$.
:::

**2. From expressions to an equation.** An equation appears when you find a sentence in the text that says two quantities are **equal**. You can often recognise such sentences by the words “is”, “we get”, “together they have”, “measures”. You write this sentence with an equals sign.

Example: “Ana and Bor have $36$ euros together. Bor has three times as much as Ana.” The expressions are $x$ (Ana) and $3x$ (Bor). The equality comes from the sentence “together they have $36$”:

$$x + 3x = 36$$

We used one condition from the text (“three times as much”) for the expression $3x$ and the other (“$36$ together”) for the equation.

**3. The method in six steps.**

1. Read the text and work out what you are looking for.
2. Choose the unknown and write down what it means, e.g. $x$ … Ana's money in euros.
3. Express the other quantities with $x$.
4. Find the equality and write the equation.
5. Solve the equation.
6. Check **against the text** and answer in a full sentence.

In our example: $4x = 36$, so $x = 9$. Ana has $9$ euros and Bor $27$ euros. Check: $9 + 27 = 36$ and $27 = 3 \cdot 9$. Both conditions in the text hold.

We check against the text, not only in the equation. If you set up the equation wrongly, its solution will pass a check in that same equation, but it will not satisfy the text.

:::premisli
In a problem about the number of pupils in a class you get $x = 24.5$. What does this mean?
---
The number of pupils must be a natural number, so $24.5$ is not a sensible answer. Most likely you made a mistake when setting up or solving the equation, so check every step. If everything is right, the problem has no solution. The solution of the equation must always fit the meaning in the text too.
:::

**4. Experiments in the simulation.** In the simulation below (“From text to equation”) choose “Sum of two numbers” and set “x (hidden)” to $9$, “how many times” to $3$ and “how much more” to $0$. You get the problem about Ana and Bor with the sum $36$. Before you look at the equation below the bar, write it yourself. Then set “how much more” to $4$. Notice: a piece of $4$ appears on the bar and the term $+\,4$ in the equation ($4x + 4 = 40$), but the number of bars $x$ stays $4$.

## Rešeni primeri

### Example 1 (easier)

I am thinking of a number. If I triple it and add $7$ to the result, I get $34$. Which number am I thinking of?

**Podatki:** we triple the number, then add $7$; the result is $34$
**Iščemo:** the number thought of, $x$

:::formula
We write the operations in the same order as in the text: $3x + 7 = 34$
:::

**Rešitev:**

1. The unknown: $x$ … the number thought of. Why: this is exactly the number we are looking for.
2. “I triple it” gives $3x$, “I add $7$” gives $3x + 7$. Why: we follow the order in the text.
3. “I get $34$” is the equality: $3x + 7 = 34$.
4. We subtract $7$ from both sides: $3x = 27$. We divide by $3$: $x = 9$.
5. Check against the text: $9 \cdot 3 = 27$ and $27 + 7 = 34$. It is right.
6. Answer: I am thinking of the number $9$.

### Example 2 (medium)

The perimeter of a rectangle is $54\,\text{cm}$. The length is $7\,\text{cm}$ longer than the width. How long are the sides?

**Podatki:** $o = 54\,\text{cm}$, the length $a$ is $7\,\text{cm}$ longer than the width $b$
**Iščemo:** the length $a$ and the width $b$

:::formula
Perimeter of a rectangle: $o = 2a + 2b$
:::

**Rešitev:**

1. The unknown: $x$ … the width in cm. Why the width: we can then easily express the length, $a = x + 7$.
2. The perimeter is the sum of all four sides, so: $2(x + 7) + 2x = 54$.
3. We expand the brackets: $2x + 14 + 2x = 54$. We combine like terms: $4x + 14 = 54$.
4. We subtract $14$: $4x = 40$. We divide by $4$: $x = 10$.
5. The width is $10\,\text{cm}$, the length $10 + 7 = 17\,\text{cm}$. Why this step: the problem asks for both sides.
6. Check: $17 - 10 = 7$ and $2 \cdot 17 + 2 \cdot 10 = 54$. Both conditions hold.
7. Answer: the rectangle is $17\,\text{cm}$ long and $10\,\text{cm}$ wide.

### Example 3 (harder)

A father is three times as old as his son. In $12$ years he will be only twice as old as his son. How old are they today?

**Podatki:** today the father is $3$ times as old as the son; in $12$ years he will be $2$ times as old; time $12$ years
**Iščemo:** the son's and the father's age today

:::formula
In $t$ years **each** is $t$ years older. The condition in $12$ years: (father $+ 12$) $= 2 \cdot$ (son $+ 12$)
:::

**Rešitev:**

1. The unknown: $x$ … the son's age today in years. The father is $3x$ years old today.
2. We arrange the ages in a table. Why: this way we do not forget that both get older.

| | today | in 12 years |
|---|---|---|
| son | $x$ | $x + 12$ |
| father | $3x$ | $3x + 12$ |

3. The second condition applies to the right-hand column: $3x + 12 = 2(x + 12)$. The brackets are necessary, because we double the son's whole age.
4. We expand the brackets: $3x + 12 = 2x + 24$.
5. We subtract $2x$ and $12$: $x = 12$. The father is $3 \cdot 12 = 36$ years old.
6. Check against the text: today $36 = 3 \cdot 12$. In $12$ years the father will be $48$ and the son $24$ years old, and $48 = 2 \cdot 24$. It is right.
7. Answer: the son is $12$ years old, the father $36$ years old.

### Example 4: now you

The sum of three consecutive natural numbers is $72$. Which numbers are they? (**Consecutive** natural numbers follow each other without gaps, for example $7$, $8$, $9$.)

**Podatki:** three consecutive natural numbers, their sum is $72$
**Iščemo:** all three numbers

:::formula
Consecutive numbers: $x$, $\;x + 1$, $\;x + 2$
:::

**Rešitev:**

1. The unknown: $x$ … the smallest number. The next two are $x + 1$ and $x + 2$, because consecutive numbers differ by $1$.
2. Equation: $x + (x + 1) + (x + 2) = 72$, after combining $3x + 3 = 72$.
3. Solve the equation yourself and write down all three numbers.

:::premisli
Which three numbers do you get?
---
$3x = 69$, $x = 23$. The numbers are $23$, $24$ and $25$. Check: $23 + 24 + 25 = 72$.
:::

## Pogoste napake

- **Reversed subtraction.** You write “Bor has $5$ less than Ana” as $5 - x$. This is wrong, because we take $5$ away from Ana's amount, not the other way round. Correction: $x - 5$. Check with a number: if Ana has $20$, Bor must have $15$.
- **You mix up “3 more” and “three times as much”.** You write $3x$ instead of $x + 3$ or the other way round. “More” or “less” means adding or subtracting, “times” means multiplying. Correction: check the expression with a number.
- **Missing brackets.** You write “we decrease a number by $4$ and double the result” as $2x - 4$. That way you double first and only then subtract. Correction: $2(x - 4)$; the brackets keep the order in the text. The same applies to ages: $2(x + 12)$ is correct, not $2x + 12$.
- **You add the time to only one person.** With ages you write $3x + 12 = 2x$, as if the son did not get older. In $12$ years everyone is $12$ years older. Correction: a table “today, in $t$ years” for each person.
- **The answer is only $x$.** When you get $x = 10$, you write only the width, although the problem asks for both sides. Correction: read the question once more and use $x$ to calculate all the quantities you are asked for.

## Povzetek

- The unknown ($x$) is the quantity we are looking for; always write down what it means and in which unit.
- “$a$ more / less” means $x + a$ / $x - a$; “$a$ times as much” means $a \cdot x$.
- When an operation applies to the whole result, use brackets: $2(x - 4)$.
- You use one condition from the text to express the other quantities and the other one for the equation.
- Method: unknown, expressions, equation, solution, check against the text, answer in a sentence.
- With ages, in $t$ years everyone gets $t$ years older.
- The solution must make sense (a natural number of people, a positive length).

## Drugače: Na sliki

You can picture quantities as **bars** of equal length. One bar stands for the unknown $x$.

:::risba skica
opis: Bars of equal length, each stands for x. Ana has one bar, Bor three bars, together there are four bars, which measure 36.
območje: 0; 0 .. 9; 3,3
napis: 0,1; 2,7 | Ana: | desno
napis: 0,1; 1,65 | Bor: | desno
napis: 0,1; 0,6 | Together: | desno
pravokotnik: 2; 2,35 .. 3; 3,05
pravokotnik: 2; 1,3 .. 3; 2 | oranžna
pravokotnik: 3; 1,3 .. 4; 2 | oranžna
pravokotnik: 4; 1,3 .. 5; 2 | oranžna
pravokotnik: 2; 0,25 .. 3; 0,95
pravokotnik: 3; 0,25 .. 4; 0,95 | oranžna
pravokotnik: 4; 0,25 .. 5; 0,95 | oranžna
pravokotnik: 5; 0,25 .. 6; 0,95 | oranžna
napis: 2,5; 2,7 | x
napis: 2,5; 1,65 | x
napis: 3,5; 1,65 | x
napis: 4,5; 1,65 | x
napis: 2,5; 0,6 | x
napis: 3,5; 0,6 | x
napis: 4,5; 0,6 | x
napis: 5,5; 0,6 | x
napis: 6,1; 0,6 | = 36 | desno | debelo
:::

Bor has three times as much as Ana, so he has three bars. Together there are four bars, which measure $36$. So one bar is $36 : 4 = 9$. This is exactly the equation $4x = 36$.

For the rectangle in Example 2, draw both sides as bars. The length is a bar $x$ and an extra piece $7$. The perimeter is made up of four bars $x$ and two pieces $7$, which is $4x + 14 = 54$. The picture helps you not to forget any part.

## Drugače: Iz vsakdanjega življenja

A taxi charges €3 when you get in and €1.20 for each kilometre travelled. You paid €15 for a ride. How many kilometres did you travel?

Think of it like a bill in a shop. Part of the amount is fixed (€3), and part depends on the kilometres. If you denote the number of kilometres by $x$, the price is

$$3 + 1.2x = 15$$

You subtract the fixed part: $1.2x = 12$, then divide: $x = 10$. You travelled $10\,\text{km}$.

Such equations are hidden in many bills: a phone subscription and a price per minute, pool admission and a price per hour, delivery and a price per item. One part is always fixed, the other grows with the unknown.

## Drugače: Korak za korakom s številkami

If you do not know how to start, “discover” the equation by trying numbers. Take the rectangle in Example 2 (the length is $7\,\text{cm}$ longer than the width) and try a few widths:

| width $b$ | length $a$ | perimeter $o$ |
|---|---|---|
| $8$ | $15$ | $46$ |
| $9$ | $16$ | $50$ |
| $10$ | $17$ | $54$ |

How did you calculate the perimeter? The same way each time: $2 \cdot (b + 7) + 2 \cdot b$. When you replace the width by $x$, you get the expression $2(x + 7) + 2x$, and since the perimeter must be $54$, you get the equation.

Notice also: when the width increases by $1$, the perimeter increases by $4$. This is the coefficient $4$ in the equation $4x + 14 = 54$. So trying numbers shows you how the equation comes about; solving the equation is faster, because you do not have to guess.

## Drugače: Bolj natančno

The unknown always has **sensible values**: a number of people is a natural number, a length is positive. A solution of the equation that does not satisfy this is not a solution of the problem.

You can choose any of the quantities you are looking for as the unknown; the result will be the same, but the equation may be harder. For the father and the son take $y$ … the father's age. The son is $\dfrac{y}{3}$ years old, and in $12$ years:

$$y + 12 = 2\left(\frac{y}{3} + 12\right)$$

You expand the brackets: $y + 12 = \dfrac{2y}{3} + 24$, so $\dfrac{y}{3} = 12$ and $y = 36$. You get the same result, but with fractions. So choose as the unknown a quantity that lets you express the others without fractions.

With one unknown you need enough conditions to write one equation. If a condition is missing (for example only “the father is three times as old”), the problem has infinitely many solutions.

## Preveri se

? What do you do at the end, when you have solved the equation from a word problem?
- Nothing more, the solution of the equation is already the answer.
~ The solution $x$ is just a number. Often the problem also asks for other quantities, and the solution must fit the text too.
- I substitute the solution into the equation.
~ If the equation is set up wrongly, a check in it will still succeed. You must check the conditions in the text.
+ I check the solution against the text and answer in a full sentence.
> A check against the text also reveals a mistake in setting up the equation. An answer in a sentence makes sure that you state all the quantities you were asked for.

? We decrease the number $x$ by $4$ and double the result. Which expression describes this?
- $2x - 4$
~ Here you double first and only then subtract. Since we double the result, you need brackets.
+ $2(x - 4)$
- $4 - 2x$
~ You reversed the subtraction. We subtract $4$ from the number, not the other way round.
> First $x - 4$, then we multiply the whole result by $2$: $2(x - 4)$.

? Today a father is $4$ times as old as his son, who is $x$ years old. In $5$ years he will be $3$ times as old. Which equation describes this?
- $4x + 5 = 3x + 5$
~ The brackets are missing: you must take $3$ times the son's whole age in $5$ years, that is $3(x + 5)$.
- $4x = 3(x + 5)$
~ You made only the son older. In $5$ years the father too is $4x + 5$ years old.
+ $4x + 5 = 3(x + 5)$
> In $5$ years both are $5$ years older. The solution is $x = 10$: the son $10$ years, the father $40$ years, and in $5$ years $45 = 3 \cdot 15$.

? I am thinking of a number. If I add $8$ to it and halve the sum, I get $11$. Which number am I thinking of?
- $6$
~ You wrote $\dfrac{x}{2} + 8 = 11$, so you halved first. We halve the sum: $\dfrac{x + 8}{2} = 11$.
- $30$
~ When working backwards you added $8$ instead of subtracting it: $22 + 8$. $22 - 8$ is correct.
+ $14$
> $\dfrac{x + 8}{2} = 11$, so $x + 8 = 22$ and $x = 14$. Check: $14 + 8 = 22$, and half of that is $11$.

? The length of a rectangle is twice its width, and the perimeter is $36\,\text{cm}$. What is the width?
- $9\,\text{cm}$
~ You divided the perimeter by $4$, as if the rectangle were a square. The sides are not equal.
- $12\,\text{cm}$
~ You wrote only two sides in the equation ($x + 2x = 36$), or you gave the length. The perimeter is the sum of all four sides.
+ $6\,\text{cm}$
> Width $x$, length $2x$: $2 \cdot 2x + 2x = 36$, $6x = 36$, $x = 6$. The width is $6\,\text{cm}$ and the length $12\,\text{cm}$.

:::simboli
x | unknown | | | the number we are looking for
y | the father's age (unknown) | | | the son is y/3 years old
o | perimeter of a rectangle | o = 2a + 2b |
a | length of a rectangle | | | in Example 2 it is 7 cm longer than the width; in the summary $a$ is any number
b | width of a rectangle | |
t | number of years (“in t years”) | | | in t years everyone is t years older
:::
