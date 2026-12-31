---
izvirnik: 3ae3159ce586
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Two stories from a trip:

- On holiday Ana is buying tickets: $3$ € each for the city bus, $5$ € each for the train. Altogether she spends exactly $31$ €. How many tickets of each kind did she buy?
- Miha is putting together a circular walk on a map of hiking trails. The sections between the huts are $3\,\mathrm{km}$ or $5\,\mathrm{km}$ long, and he wants to walk exactly $31\,\mathrm{km}$. How many sections of each length should he choose?

The stories are different, but the calculation is the same: we are looking for numbers $x$ and $y$ for which $3x + 5y = 31$. One equation with two unknowns usually has infinitely many solutions. But here we cannot buy $2.5$ tickets or walk $-1$ sections. It is precisely this restriction, that the solutions are **integers**, that turns an indeterminate problem into a puzzle that can be solved. There are many such problems in competitions, and you tackle all of them with the same tools: **setting limits** and **trying values**.

## Razlaga

**First let us solve Ana's problem completely.** Let $x$ be the number of bus tickets and $y$ the number of train tickets. Both numbers are integers and non-negative.

Ana cannot buy many train tickets: on their own they already cost $5y$ €, and this must not exceed $31$, so $y$ is at most $6$. For each $y$ from $0$ to $6$ we calculate how much money is left for the bus and check whether it is a multiple of $3$:

| $y$ | left over $31 - 5y$ | divisible by $3$? | $x$ |
|---|---|---|---|
| $0$ | $31$ | no | – |
| $1$ | $26$ | no | – |
| $2$ | $21$ | yes | $7$ |
| $3$ | $16$ | no | – |
| $4$ | $11$ | no | – |
| $5$ | $6$ | yes | $2$ |
| $6$ | $1$ | no | – |

There are two solutions: $7$ bus and $2$ train tickets, or $2$ bus and $5$ train tickets. We check both: $21 + 10 = 31$ and $6 + 25 = 31$.

**Now let us generalise what we did.** An equation for which we look only for integer solutions is called a **Diophantine equation** (after the Greek mathematician Diophantus). The procedure has three steps.

*Setting limits.* The unknowns are non-negative, so no term on the left-hand side may exceed the right-hand side. From $5y \le 31$ it follows that $y \le 6$. In this way infinitely many possibilities become a finite list.

*Trying values.* You go through the list in order. Choose the unknown with the **larger coefficient**, because it has fewer possibilities: for $y$ there are $7$, while for $x$ there would be $11$ (from $0$ to $10$).

*Shortening the list with remainders.* You can see from the table that $31 - 5y$ is divisible by $3$ only for every third $y$. This is no coincidence: as $y$ increases, the remainders when dividing by $3$ repeat in a cycle of length $3$. Once you find the first solution, you get the next one without trying values.

:::premisli
Compare the solutions $(7, 2)$ and $(2, 5)$: by how much does $x$ change, and by how much $y$? Why does the amount not change, and is there a third solution?
---
$5 \cdot 3 = 15$ and $3 \cdot 5 = 15$: both bundles cost $15$ €. From the solution $(7, 2)$ you take away $5$ bus tickets and add $3$ train tickets, and you get $(2, 5)$. Another such step would give $x = -3$, which is not allowed, so there are no other solutions.
:::

**When there is no solution at all.** Take $6x + 9y = 31$. Both terms on the left-hand side are divisible by $3$, so the sum is divisible by $3$ too. But the number $31$ is not divisible by $3$. The equation has no integer solution, not even a negative one, and there is no need to try values at all. So in every problem ask yourself first: do the coefficients have a common divisor that does not divide the right-hand side?

In the simulation below, “Integer solutions of the equation ax + by = c”, set $a = 6$ and $b = 9$, then slowly change $c$. Watch for which $c$ integer points appear on the line and what these numbers have in common.

:::premisli
Does $6x + 9y = 30$ have any non-negative integer solution? Predict before you calculate.
---
It does. Now $3$ divides $30$ too, so we may divide the equation by $3$: $2x + 3y = 10$. The solutions are $x = 5$, $y = 0$ and $x = 2$, $y = 2$.
:::

## Rešeni primeri

### Example 1 (easier): boats to the island

A tourist group of $23$ people is travelling to an island by boat. There are boats with $4$ seats and boats with $3$ seats. All the hired boats must be full. In how many ways can they choose the boats?

**Podatki:** $23$ people; a boat with $4$ seats (four-seater); a boat with $3$ seats (three-seater); all seats taken
**Iščemo:** all possible pairs (number of four-seaters $x$, number of three-seaters $y$)

:::formula
$4x + 3y = 23$, $x, y$ integers and non-negative
:::

**Rešitev:**

1. We set a limit: $4x \le 23$, so $x$ is at most $5$. We try $x = 0, 1, \dots, 5$.
2. That leaves $23 - 4x$ people for the three-seaters: $23, 19, 15, 11, 7, 3$.
3. Only $15$ (for $x = 2$) and $3$ (for $x = 5$) are divisible by $3$. So $y = 5$ or $y = 1$ respectively.
4. We check: $8 + 15 = 23$ and $20 + 3 = 23$.
5. Answer: in two ways, $2$ four-seaters and $5$ three-seaters, or $5$ four-seaters and $1$ three-seater.

### Example 2: cable-car tickets

A group of day trippers paid $65$ € for the cable car. An adult ticket costs $7$ €, a child ticket $4$ €. There were more children than adults. How many adults and how many children were there?

**Podatki:** adult $7$ €, child $4$ €; altogether $65$ €; more children than adults
**Iščemo:** the number of adults $x$ and children $y$

:::formula
$7x + 4y = 65$; $65 - 7x$ must be divisible by $4$
:::

**Rešitev:**

1. We set a limit: $7x \le 65$, so $x$ is at most $9$.
2. Instead of ten trials we use remainders when dividing by $4$. Because $65 - 7x$ must be divisible by $4$, $65$ and $7x$ must give the same remainder. The number $65$ gives the remainder $1$, and $7x = 4x + 3x$ gives the same remainder as $3x$.
3. We need $3x$ with the remainder $1$ for $4$: $3 \cdot 1 = 3$, $3 \cdot 2 = 6$ (remainder $2$), $3 \cdot 3 = 9$ (remainder $1$). $x = 3$ fits, and then every fourth one: $x = 3$ or $x = 7$.
4. For $x = 3$: $4y = 65 - 21 = 44$, $y = 11$. For $x = 7$: $4y = 65 - 49 = 16$, $y = 4$.
5. The condition “more children than adults” is met only by the first solution: $11 > 3$, whereas $4 < 7$.
6. Answer: $3$ adults and $11$ children.

### Example 3 (harder): a park on the map

On a map with a grid of small squares a park is a rectangle with sides of $x$ and $y$ squares (integers). The number of squares in the park is equal to the number of sides of squares on its boundary. What can the dimensions of the park be?

**Podatki:** a rectangle of $x \times y$ squares; $x, y$ natural numbers; number of squares $=$ number of unit sides on the boundary
**Iščemo:** all pairs $x$, $y$

:::formula
There are $x \cdot y$ squares and $2x + 2y$ sides on the boundary; the equation $xy = 2x + 2y$
:::

**Rešitev:**

1. The rectangle $x \times y$ is the same as $y \times x$, so we may take $x \le y$.
2. We set a limit: because $x \le y$, $2x + 2y \le 4y$. So $xy \le 4y$ and, after dividing by $y$: $x \le 4$.
3. We try $x = 1, 2, 3, 4$ in $xy = 2x + 2y$.
4. $x = 1$: $y = 2 + 2y$, which gives $y = -2$, not allowed. $x = 2$: $2y = 4 + 2y$, which gives $0 = 4$, impossible.
5. $x = 3$: $3y = 6 + 2y$, so $y = 6$. We check: $3 \cdot 6 = 18$ and $6 + 12 = 18$.
6. $x = 4$: $4y = 8 + 2y$, so $y = 4$. We check: $4 \cdot 4 = 16$ and $8 + 8 = 16$.
7. Answer: the park measures $3 \times 6$ or $4 \times 4$ squares.

### Example 4 – now you: a cycling tour

A cycling tour of Slovenia is $500\,\mathrm{km}$ long. It is made up of short stages of $40\,\mathrm{km}$ and long ones of $55\,\mathrm{km}$. How many short stages and how many long stages are there?

**Podatki:** short stage $40\,\mathrm{km}$; long stage $55\,\mathrm{km}$; altogether $500\,\mathrm{km}$
**Iščemo:** the number of short stages $x$ and long stages $y$

:::formula
$40x + 55y = 500$, after dividing by $5$: $8x + 11y = 100$
:::

**Rešitev:**

1. All three numbers are divisible by $5$, so we divide the equation: $8x + 11y = 100$.
2. We set a limit: $11y \le 100$, so $y$ is at most $9$.
3. Parity: $8x$ and $100$ are even, so $11y$ must be even too, and therefore $y$ as well. That leaves $y = 0, 2, 4, 6, 8$.
4. Try it yourself: for which even $y$ is $100 - 11y$ divisible by $8$?

:::premisli
Which $y$ fits, and how many stages of each kind are there?
---
The values of $100 - 11y$ are $100, 78, 56, 34, 12$. Only $56$ for $y = 4$ is divisible by $8$, so $x = 7$. The tour has $7$ short and $4$ long stages: $280 + 220 = 500$.
:::

## Pogoste napake

- **A “solution” that is not whole or is negative.** The pair $x = 2.5$, $y = 4.7$ does give $3x + 5y = 31$, but half a ticket does not exist. For every solution check whether the numbers are integers and whether the text allows them (there are no negative people).
- **Stopping at the first solution.** A Diophantine equation often has several solutions. The problem is solved only when you have gone through all the possibilities up to the limit, or used the exchange step to show that there are no others.
- **The wrong limit.** From $5y \le 31$ it follows that $y \le 6$, not $y < 6$. Anyone who leaves out the end value may lose a solution, such as $x = 5$ for $4x + 3y = 23$ (Example 1).
- **Overlooking a condition in the text.** “At least one ticket of each kind”, “more children than adults” or “all the boats full” rule out some solutions. Read the conditions at the start and once more at the end.
- **Overlooking a common divisor.** Anyone who starts trying values for $6x + 9y = 31$ is wasting time. If a common divisor of the coefficients does not divide the right-hand side, there is no solution.

## Povzetek

- Diophantine equation: we look only for integer (often non-negative) solutions, e.g. a number of tickets.
- Setting limits: from non-negativity you get a limit, e.g. $5y \le 31$ gives $y \le 6$.
- Trying values: go through the unknown with the larger coefficient; remainders and parity shorten the list.
- For $ax + by = c$ the solutions repeat: $x$ decreases by $b$ and $y$ increases by $a$, or the other way round (if $a$ and $b$ have no common divisor greater than $1$).
- If a common divisor of $a$ and $b$ does not divide $c$, there is no solution.
- With $xy$ in the equation, put the unknowns in order ($x \le y$) and get a limit for the smaller one from this.
- At the end check all the conditions in the text.

## Drugače: Z analogijo

Imagine an exchange counter at a railway station. For $5$ bus tickets at $3$ € each it gives you, at no extra charge, $3$ train tickets at $5$ € each, since both are worth $15$ €. If you have one basket of tickets worth $31$ €, you can get all the others by exchanging:

- $(7, 2)$ → you exchange $5$ bus tickets for $3$ train tickets → $(2, 5)$;
- the next exchange would require another $5$ bus tickets, but you have only $2$.

The same holds on the map: $5$ sections of $3\,\mathrm{km}$ are just as long as $3$ sections of $5\,\mathrm{km}$. You get a route of the same length by exchanging one bundle for the other. Once you find one solution, finding the rest is just a matter of counting the exchanges that the “counter” allows.

## Drugače: Bolj natančno

Let $D$ be the highest common factor (HCF) of the numbers $a$ and $b$. The equation $ax + by = c$ has integer solutions exactly when $D$ divides $c$. If $(x_0, y_0)$ is one solution, then all the solutions are
$$x = x_0 + \frac{b}{D}\,t, \qquad y = y_0 - \frac{a}{D}\,t,$$
where $t$ is any integer. If $a$, $b$ and $c$ are positive, the condition $x \ge 0$, $y \ge 0$ limits $t$ to finitely many values. For $D = 1$ the number of non-negative solutions is then approximately $\dfrac{c}{ab}$, so for $3x + 5y = 31$ approximately $2$.

You can also solve the equation in Example 3 by factorising. From $xy - 2x - 2y = 0$, adding $4$ to both sides, you get:
$$(x - 2)(y - 2) = 4.$$
The product of two integers is $4$: the possibilities are $1 \cdot 4$, $2 \cdot 2$, $4 \cdot 1$ (negative pairs give $x \le 1$ or $y \le 1$, which does not fit). You get $(3, 6)$, $(4, 4)$, $(6, 3)$. Try this trick whenever an equation contains $xy$, $x$ and $y$.

## Preveri se

? Ana buys tickets at $3$ € and $5$ € and spends $31$ €, so $3x + 5y = 31$. Which pair is a solution of the problem?
- $x = 2.5$, $y = 4.7$
~ It satisfies the equation, but you cannot buy half tickets. In a Diophantine problem only integers count.
- $x = 12$, $y = -1$
~ $36 - 5 = 31$ is true, but a negative number of tickets makes no sense. The text requires non-negative numbers.
+ $x = 2$, $y = 5$
- $x = 5$, $y = 3$
~ $15 + 15 = 30$, not $31$. Check every pair by substituting.
> $3 \cdot 2 + 5 \cdot 5 = 6 + 25 = 31$, and both numbers are integers and non-negative.

? Put the equations in order of the number of non-negative integer solutions, from fewest to most: A: $6x + 9y = 31$, B: $3x + 5y = 31$, C: $x + y = 4$.
+ A, B, C
- B, A, C
~ A has no solution: the left-hand side is divisible by $3$, but $31$ is not. Larger coefficients do not mean more solutions.
- C, B, A
~ This is the reverse order. For $x + y = 4$ every $x$ from $0$ to $4$ fits, which is $5$ solutions.
- A, C, B
~ B has only $2$ solutions, C has $5$. When the coefficients are $1$, every trial succeeds.
> A: $0$ solutions, B: $2$ solutions, C: $5$ solutions.

? What happens to the number of non-negative solutions if in $3x + 5y = 31$ you increase the right-hand side by $15$ (to $3x + 5y = 46$)?
- It stays the same.
~ The extra $15$ € makes one more exchange of $5$ bus tickets for $3$ train tickets possible.
+ It increases by $1$.
- It doubles.
~ $46$ is not twice $31$, and the number of solutions grows only slowly with the amount, by one for every $15$ €.
- It increases by $15$.
~ $15$ is the cost of one bundle, not the number of new solutions. One bundle brings one new solution.
> The solutions are $(12, 2)$, $(7, 5)$, $(2, 8)$: three instead of two.

? A hostel has rooms with $4$ beds and rooms with $6$ beds. A group of $38$ travellers fills all the beds in the chosen rooms. In how many ways can they choose the rooms?
- $1$
~ You stopped at the first solution. Check every $y$ up to the limit.
- $2$
~ You probably left out the last possibility $y = 5$, $x = 2$. From $6y \le 38$ it follows that $y \le 6$, so check every $y$ up to $6$.
+ $3$
- $6$
~ $6$ is the limit for the number of six-bed rooms, not the number of solutions. Not every $y$ gives a whole $x$.
> $4x + 6y = 38$, that is, $2x + 3y = 19$. $y$ must be odd: $y = 1, 3, 5$ gives $x = 8, 5, 2$.

? A hiking trail is $66\,\mathrm{km}$ long and is made up of stages of $5\,\mathrm{km}$ and $8\,\mathrm{km}$. What is the smallest number of stages it can have?
+ $9$
- $12$
~ This is the first solution found ($10$ short and $2$ long). Check the others too: with more long stages there are fewer of them.
- $8$
~ $66 : 8$ rounds to $8$, but $8 \cdot 8 = 64$, not $66$. The solution must give exactly $66$.
> $5x + 8y = 66$ has the solutions $(10, 2)$ and $(2, 7)$. The second has $2 + 7 = 9$ stages.

:::simboli
x, y | integer unknowns | | | in Ana's example, the numbers of bus and train tickets
x_0, y_0 | one known solution of the equation | | |
a, b | coefficients of the equation ax + by = c | | |
D | highest common factor (HCF) of the numbers a and b | | | solutions exist exactly when D divides c
t | any integer (parameter) | | |
:::
