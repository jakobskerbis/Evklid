---
izvirnik: 2e187a585f69
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A class is going on a trip by minibus. The minibus has $9$ seats, and the driver and the teacher are already sitting in it. How many pupils can still get in?

On another day the same class is walking along a mountain trail. On the map they have already covered $4\,\text{km}$, and before dark they would like to walk at most $10\,\text{km}$ altogether. How many whole kilometres can they still walk?

The two situations look different: in one we count people, in the other kilometres. But the same idea is hidden in both. Both have an **upper limit** that we must not go over, and both have **more than one** correct answer. $7$ pupils can sit in the minibus, but so can $5$ or $1$. In mathematics we call a condition like this an **inequality**.

## Razlaga

**1. A tempting shortcut.** We write the minibus problem like this: $x$ is the number of pupils, and together with the driver and the teacher there are $x + 2$ people in the minibus, which is at most $9$. Many people would write the condition as the equation $x + 2 = 9$, work out $x = 7$ and stop. Is this really the only answer? Let us check some numbers:

| $x$ (pupils) | $x + 2$ (all the people) | Is it at most $9$? |
|---|---|---|
| $3$ | $5$ | yes |
| $5$ | $7$ | yes |
| $7$ | $9$ | yes, exactly $9$ |
| $8$ | $10$ | no, one seat short |

The number $7$ is not the only answer, it is just the **largest**. The equation gave us the boundary, not all the answers.

**2. An inequality and its solutions.** We write the condition “at most $9$” with the sign $\le$ (less than or equal to):

$$x + 2 \le 9$$

We call a statement like this an **inequality**: two expressions are connected by a comparison sign instead of $=$. A **solution** of an inequality is any number that makes the inequality true. All the solutions together form the **solution set**. Here we look for them among the **natural numbers** $1, 2, 3, \dots$ The number $0$ is not a natural number, so we do not write it.

For the minibus, the solution set is $\{1, 2, 3, 4, 5, 6, 7\}$.

**3. The four signs.** The words in the problem tell you which sign to choose:

| Sign | We read | In the text |
|---|---|---|
| $<$ | is less than | fewer than, less than |
| $\le$ | is less than or equal to | at most |
| $>$ | is greater than | more than |
| $\ge$ | is greater than or equal to | at least |

With $\le$ and $\ge$ the boundary **is** one of the solutions, with $<$ and $>$ it is not.

:::premisli
Suppose the minibus had a sign saying “fewer than $9$ people”. Would $7$ pupils still be a solution? Predict, then check.
---
No. Now the condition is $x + 2 < 9$. For $x = 7$ we get $9 < 9$, which is not true. The solutions are $1, 2, 3, 4, 5, 6$.
:::

**4. The second trap: solutions are not always below the boundary.** Once we have found the boundary, we still have to work out which side the solutions are on. For $x + 3 > 10$ the boundary is $7$ (because $7 + 3 = 10$). Anyone who automatically looks for solutions below the boundary gets it wrong: $5 + 3 = 8$, and $8 > 10$ is not true. The correct side is above the boundary: $8 + 3 = 11 > 10$.

**5. A procedure in four steps.**

1. **Boundary.** Replace the sign with $=$ and solve the equation as you already know how.
2. **Side.** Put in one number that is less than the boundary. If the inequality is true, the solutions are below the boundary, otherwise above it.
3. **The boundary itself.** With $\le$ and $\ge$ include it, with $<$ and $>$ do not.
4. **Notation.** List the natural numbers. If there are infinitely many, write the beginning and three dots.

On the number line it looks like this. For $x + 2 \le 9$ a filled circle (●) means a solution, and an empty one (○) a number that is not a solution:

:::risba premica
opis: A number line from 1 to 9 for the inequality x + 2 ≤ 9. The numbers from 1 to 7 have a filled circle (they are solutions), 8 and 9 have an empty circle (they are not solutions).
od: 1
do: 9
točka: 1
točka: 2
točka: 3
točka: 4
točka: 5
točka: 6
točka: 7
točka: 8 | | prazna
točka: 9 | | prazna
:::

In the simulation below, “Inequality on the number line”, set $a = 1$, $b = 2$, the sign $\le$ and $c = 8$ to get $x + 2 \le 8$. Move “test x” from $5$ to $7$ and read when the display changes from “is a solution” to “is not a solution”. The line also shows the numbers between the whole ones, but we read only the natural ones.

**6. Finitely or infinitely many.** If the solutions are below the boundary, there are finitely many among the natural numbers, because we stop at $1$. If they are above the boundary, there are infinitely many.

:::premisli
Does the inequality $x + 3 > 10$ have a largest solution? Why?
---
No. For every solution, the next number is also a solution, because $x + 3$ is even greater. So we write $\{8, 9, 10, \dots\}$.
:::

## Rešeni primeri

### Example 1 (easier): less than

Find all the natural-number solutions of the inequality $x + 5 < 12$.

**Podatki:** the inequality $x + 5 < 12$, we look for solutions among the natural numbers
**Iščemo:** the solution set

:::formula
The boundary is the solution of the equation $x + 5 = 12$. The sign $<$ does not include the boundary.
:::

**Rešitev:**

1. Boundary: $x = 12 - 5 = 7$, because subtraction is the inverse of addition.
2. Side: for $x = 1$ we have $1 + 5 = 6 < 12$, true. The solutions are below the boundary.
3. The boundary itself: $7 + 5 = 12 < 12$ is not true, so $7$ is not a solution. The last solution is $6$, because $6 + 5 = 11 < 12$.
4. Answer: the solution set is $\{1, 2, 3, 4, 5, 6\}$.

### Example 2: at least

A coach has already stopped $4$ times on its way to the seaside. The guide says there will be at least $7$ stops altogether. How many stops are still ahead of them? Write an inequality and find the natural-number solutions.

**Podatki:** stops already made: $4$, all the stops: at least $7$
**Iščemo:** the number of remaining stops $x$

:::formula
“At least” means $\ge$: $x + 4 \ge 7$
:::

**Rešitev:**

1. Boundary: $x = 7 - 4 = 3$.
2. Side: for $x = 1$ we have $1 + 4 = 5$, and $5 \ge 7$ is not true. The solutions are above the boundary.
3. The boundary itself: $3 + 4 = 7 \ge 7$ is true, because the sign $\ge$ allows equality. The number $3$ is a solution.
4. Answer: at least $3$ stops are still ahead of them, and the solution set is $\{3, 4, 5, \dots\}$.

### Example 3 (harder): cycling to the sea

A group of cyclists ride $25\,\text{km}$ every day. On the map, the route to the sea is $110\,\text{km}$ long. What is the smallest number of days they need to ride the whole route?

**Podatki:** $25\,\text{km}$ per day, route $110\,\text{km}$, the number of days is a natural number
**Iščemo:** the smallest number of days $x$

:::formula
In $x$ days they ride $25 \cdot x$ kilometres, and this must be at least the length of the route: $25 \cdot x \ge 110$
:::

**Rešitev:**

1. Boundary: $x = 110 : 25 = 4.4$. The boundary is not a natural number, so we have to treat it carefully.
2. Let us check the natural numbers next to the boundary: $25 \cdot 4 = 100$, and $100 \ge 110$ is not true. $25 \cdot 5 = 125$, and $125 \ge 110$ is true.
3. The solutions are above the boundary: $\{5, 6, 7, \dots\}$. We have to round up, because after $4$ days there would still be $10\,\text{km}$ left.
4. Answer: the cyclists need at least $5$ days.

### Example 4: your turn

Jakob will split a route into $3$ equal days. He does not want to walk more than $8\,\text{km}$ a day. How long (in whole kilometres) can the whole route be?

**Podatki:** $3$ equal days, at most $8\,\text{km}$ per day
**Iščemo:** the possible route lengths $x$ in kilometres

:::formula
Each day he walks $x : 3$ kilometres: $x : 3 \le 8$
:::

**Rešitev:**

1. Boundary: from $x : 3 = 8$ we get $x = 8 \cdot 3 = 24$, because multiplication is the inverse of division.
2. Side: for $x = 3$ we have $3 : 3 = 1 \le 8$, true. The solutions are below the boundary.
3. Decide about the boundary and write the solution set yourself, then check:

:::premisli
Is $24$ a solution? What is the solution set?
---
It is, because $24 : 3 = 8 \le 8$. The route can be from $1$ to $24\,\text{km}$ long: $\{1, 2, 3, \dots, 24\}$. The longest route measures $24\,\text{km}$.
:::

## Pogoste napake

- **Just one solution.** A pupil solves the inequality as an equation and writes $x = 7$. But $7$ is only the boundary, and $5$ or $3$ also satisfy the condition. After working out the boundary, always write all the numbers on the correct side.
- **The boundary with $<$ and $\le$.** For $x + 2 < 9$ a pupil also writes $7$, because it came out of the calculation. With the sign $<$ the boundary is not included, because $9 < 9$ is not true. Always put the boundary in and check.
- **The wrong side.** For $x + 3 > 10$ a pupil lists $1, 2, \dots, 6$, being used to solutions below the boundary. The sign $>$ calls for greater values. Put in one number below the boundary and see whether the inequality is true.
- **Rounding down.** For $25 \cdot x \ge 110$ a pupil turns $4.4$ into $4$. But $25 \cdot 4 = 100$ is too little. When the boundary is not a natural number, check both neighbouring natural numbers.
- **Zero among the solutions.** For $x + 5 < 12$ a pupil starts with $0$. Zero is not a natural number, so the solution set starts with $1$.

## Povzetek

- An inequality connects two expressions with the sign $<$, $\le$, $>$ or $\ge$; “at most” is $\le$, “at least” is $\ge$.
- A solution is any number that makes the inequality true. There can be several solutions or infinitely many.
- Procedure: you get the boundary from an equation, you find the side with one test, and with $\le$ and $\ge$ the boundary is included.
- If the boundary is not a natural number, check both neighbouring natural numbers.
- The natural numbers are $1, 2, 3, \dots$; zero is not one of them. You write infinitely many solutions with the beginning and three dots.

## Drugače: Kot zgodba

Remember the hikers from the introduction. They have already walked $4\,\text{km}$, and they want to walk at most $10\,\text{km}$ altogether.

Nika says: “Another $6\,\text{km}$ and we are there.” Luka replies: “It could also be just $2\,\text{km}$ to the viewpoint, and we would still be below the limit.” They are both right. Nika found the boundary, and Luka noticed that shorter walks are allowed too.

The teacher shows the options on the map: $1, 2, 3, 4, 5$ or $6\,\text{km}$. With $7\,\text{km}$ they would walk $11\,\text{km}$ altogether, and that is too much. The story is written as the inequality $x + 4 \le 10$ with the solutions $\{1, 2, 3, 4, 5, 6\}$.

## Drugače: Korak za korakom s številkami

Let us solve $x + 6 \le 10$ and check the result with a table.

1. Boundary: $x = 10 - 6 = 4$.
2. Natural numbers up to and including $4$: $1, 2, 3, 4$.
3. A check in a table, including values outside the solutions:

| $x$ | $x + 6$ | Is $x + 6 \le 10$? |
|---|---|---|
| $1$ | $7$ | yes |
| $3$ | $9$ | yes |
| $4$ | $10$ | yes (it is equal) |
| $5$ | $11$ | no |
| $8$ | $14$ | no |

The table confirms it: the solutions are $\{1, 2, 3, 4\}$. Always do the check at the boundary: for $4$ it is still true, for $5$ it no longer is.

## Preveri se

? There is a road sign: “Vehicle height at most $3\,\text{m}$.” Which statement gives the condition for the vehicle height $v$ in metres?
- $v < 3$
~ “At most” also allows exactly $3\,\text{m}$, but the sign $<$ does not include the boundary.
+ $v \le 3$
- $v \ge 3$
~ The sign $\ge$ means “at least”. That would let through only vehicles that are $3\,\text{m}$ high or more.
- $v = 3$
~ That would let through only vehicles that are exactly $3\,\text{m}$ high. The condition has more than one solution.
> “At most” means less than or equal to, so $v \le 3$. All vehicles up to and including $3\,\text{m}$ may pass.

? Order the inequalities by the number of natural-number solutions, from fewest to most: A: $x + 3 < 7$, B: $x + 3 \le 7$, C: $x + 3 > 7$.
+ A, B, C
- B, A, C
~ The sign $\le$ includes the boundary, so B has one solution more than A, not fewer.
- C, A, B
~ For C the solutions are above the boundary and there are infinitely many, not the fewest.
- A, C, B
~ C has no last solution, so it has more solutions than any inequality with finitely many solutions.
> The boundary is $4$ in all of them. A: $\{1, 2, 3\}$, B: $\{1, 2, 3, 4\}$, C: $\{5, 6, 7, \dots\}$, which is infinitely many.

? What happens to the solution set of the inequality $x + 2 \le 9$ if we replace the sign $\le$ with $<$?
- It stays the same.
~ The boundary is indeed still $7$, but with the sign $<$ it is no longer included.
+ It loses the number $7$.
- The number $8$ is added.
~ For $8$ we have $8 + 2 = 10$, which is not less than $9$. The sign $<$ is stricter, not looser.
- There are now infinitely many solutions.
~ The solutions are still below the boundary, so there are finitely many.
> For $x + 2 < 9$ the number $7$ is no longer a solution, because $9 < 9$ is not true. The solutions are $\{1, 2, 3, 4, 5, 6\}$.

? What is the largest natural number that solves the inequality $4 \cdot x < 30$?
- $8$
~ You rounded the boundary $7.5$ up, but $4 \cdot 8 = 32$ is not less than $30$.
- $7.5$
~ $7.5$ is the boundary, but it is not a natural number and it is not a solution either, because $4 \cdot 7.5 = 30$.
+ $7$
- $26$
~ You subtracted $4$, but $x$ is multiplied by $4$, so the inverse operation is division.
> Boundary: $30 : 4 = 7.5$. Let us check the neighbouring natural numbers: $4 \cdot 7 = 28 < 30$ is true, $4 \cdot 8 = 32 < 30$ is not true.

? A coach travels $60\,\text{km}$ every hour. It is $270\,\text{km}$ to Vienna. What is the smallest number of whole hours it must drive to reach its destination?
- $4$
~ In $4$ hours it travels $60 \cdot 4 = 240\,\text{km}$, which is too little. You must not round the boundary $4.5$ down.
+ $5$
- $4.5$
~ The question asks for whole hours, and $4.5$ is only the boundary.
- $210$
~ You subtracted $60$ from $270$. As the kilometres are multiplied by the hours, you get the boundary by dividing.
> The inequality is $60 \cdot x \ge 270$, the boundary $270 : 60 = 4.5$. The first natural number above the boundary is $5$: $60 \cdot 5 = 300 \ge 270$.

:::simboli
x | unknown | | | an inequality is usually solved by more than one number
:::
