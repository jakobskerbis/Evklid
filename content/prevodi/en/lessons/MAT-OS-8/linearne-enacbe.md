---
izvirnik: 295b982456ca
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First situation. On the map the route from the car park to the mountain hut is $30\,\text{km}$ long. You travel the first $6\,\text{km}$ by gondola and divide the rest into $3$ equally long daily stages. How many kilometres do you walk per day?

Second situation. For a trip by train a family pays $30\,\text{€}$ altogether: $3$ identical tickets and $6\,\text{€}$ for parking at the station. How much does one ticket cost?

The problems look different: the first is about kilometres, the second about euros. But when you denote the unknown number by $x$, both are described by the **same equation**:

$$3x + 6 = 30$$

If you can solve it, you answer both questions at once. With the same method you can also solve equations where guessing no longer helps, for example $2(x - 3) - 4 = 5x + 2(1 - x)$. And with a **check** you can find out for yourself whether the solution is right, without the answers at the back of the book.

## Razlaga

**1. A tempting shortcut.** Jan solves the equation $3x + 6 = 30$ in one go: “I divide by $3$ and get $x + 6 = 10$, so $x = 4$.” It looks quick and clever. Let us check: $3 \cdot 4 + 6 = 18$, but the right-hand side is $30$. The solution is not right.

Where did it go wrong? Jan divided only the term $3x$ by $3$, but not the number $6$. When we divide a side of an equation, we divide the **whole** side: $(3x + 6) : 3 = x + 2$.

:::premisli
What equation would Jan get if he correctly divided the whole left-hand side and the whole right-hand side by $3$? What is $x$ then?
---
$x + 2 = 10$, so $x = 8$. Check: $3 \cdot 8 + 6 = 30$. ✓ A daily stage is $8\,\text{km}$ long, and a ticket costs $8\,\text{€}$.
:::

**2. An equation as a pair of scales.** Imagine scales in balance. On the left pan there are $3$ identical bags, each weighing $x$, and another $6$ weights of $1\,\text{kg}$. On the right pan there are $30$ weights. The balance is kept if we do the same to **both pans**:

- we add or subtract the same number or the same term with $x$ on both sides,
- we multiply or divide both sides by the same number that is not $0$.

Such steps are called **equivalent transformations**: the equation changes, the solution stays the same. On the scales we take $6$ weights off both pans and $3x = 24$ remains. Then we divide the contents of both pans into $3$ equal parts: $x = 8$.

**3. What a linear equation is.** An equation in which the unknown $x$ appears only to the first power (no $x^2$ and no $x$ in a denominator) is called a **linear equation**. The **solution** of an equation is the number that turns the equation into a true equality. The equation $3x + 6 = 30$ is linear, and its solution is $8$.

**4. A second shortcut: “move it across the equals sign”.** You often hear: “Move the number to the other side and change its sign.” So from $x + 4 = 9$ you get $x = 9 - 4 = 5$. This is just a short way of writing the subtraction of $4$ on both sides. If you forget where the rule comes from, you soon write $x = 9 + 4$. That is why in the solutions we always say what we do to both sides.

**5. The formal method.** With more demanding equations we always follow the same steps:

1. Expand the brackets: multiply every term in the brackets by the factor outside.
2. Combine like terms on each side separately.
3. Get the terms with $x$ onto one side and the numbers onto the other (add or subtract on both sides).
4. Divide both sides by the coefficient of $x$.
5. Do a check.

**6. The check.** Substitute the solution into the **original** equation. Calculate the left-hand side and the right-hand side separately. If they are equal, the solution is right. If they are not, there is a mistake somewhere in the method, even if every step looks correct.

In the simulation below (“Solving equations with scales”) solve the equation with the buttons. Then use the “test x =” slider to set the number you got. The scales balance only for the right solution; for any other $x$ they tip. This is a check on the scales.

:::premisli
Neža solved an equation and got $x = 3$. She did the check in the intermediate equation from the second step, and it works. Does this make it certain that $x = 3$ is the solution of the original equation? Why?
---
It is not certain. If she made a mistake already in the first step, the intermediate equation is wrong and $x = 3$ solves only that one. A check in the original equation checks all the steps at once.
:::

**7. When $x$ disappears.** Sometimes the terms with $x$ cancel out completely during the transformation.

- A true equality remains, for example $5 = 5$: every number is a solution, the equation has **infinitely many solutions**.
- A false equality remains, for example $3 = 7$: the equation **has no solution**.

## Rešeni primeri

### Example 1 (easier): a taxi ride

A taxi from the airport charges $5\,\text{€}$ for the start of the ride and $3\,\text{€}$ for each kilometre. The ride to the hotel cost $20\,\text{€}$. The number of kilometres travelled, $x$, is described by the equation $3x + 5 = 20$. How long was the ride?

**Podatki:** starting price $5\,\text{€}$, $3\,\text{€}$ per kilometre, total $20\,\text{€}$; equation $3x + 5 = 20$
**Iščemo:** the number of kilometres $x$

:::formula
We do the same on both sides: first we subtract $5$, then we divide by the coefficient $3$.
:::

**Rešitev:**

1. We subtract $5$ from both sides so that the term with $x$ is left on its own: $3x = 20 - 5 = 15$.
2. We divide both sides by $3$: $x = 15 : 3 = 5$.
3. Check in the original equation: left $3 \cdot 5 + 5 = 20$, right $20$. ✓
4. Answer: the ride was $5\,\text{km}$ long.

### Example 2: the unknown on both sides

Solve the equation $5x - 7 = 2x + 8$ and do a check.

**Podatki:** the equation $5x - 7 = 2x + 8$
**Iščemo:** the solution $x$ and a check

:::formula
The terms with $x$ onto one side, the numbers onto the other, then divide both sides by the coefficient of $x$.
:::

**Rešitev:**

1. We subtract $2x$ from both sides so that the terms with $x$ are only on the left: $3x - 7 = 8$.
2. We add $7$ to both sides so that the number is only on the right: $3x = 15$.
3. We divide both sides by $3$: $x = 5$.
4. Check: left $5 \cdot 5 - 7 = 18$, right $2 \cdot 5 + 8 = 18$. ✓
5. Answer: the solution is $x = 5$.

### Example 3 (harder): when two expressions have the same value

For which number $x$ do the expressions $2(x - 3) - 4$ and $5x + 2(1 - x)$ have the same value? Check the solution.

**Podatki:** the expressions $2(x - 3) - 4$ and $5x + 2(1 - x)$
**Iščemo:** the number $x$ for which the values of the expressions are equal

:::formula
We set the expressions equal: $2(x - 3) - 4 = 5x + 2(1 - x)$.

Then: brackets, like terms, $x$ onto one side, division by the coefficient, check.
:::

**Rešitev:**

1. We expand the brackets, multiplying every term: $2x - 6 - 4 = 5x + 2 - 2x$.
2. We combine like terms on each side: $2x - 10 = 3x + 2$.
3. We subtract $3x$ from both sides: $-x - 10 = 2$.
4. We add $10$ to both sides: $-x = 12$.
5. We multiply both sides by $-1$ to get rid of the minus: $x = -12$.
6. Check. Left: $2 \cdot (-15) - 4 = -34$. Right: $5 \cdot (-12) + 2 \cdot 13 = -60 + 26 = -34$. ✓
7. Answer: the expressions have the same value for $x = -12$; both are then equal to $-34$.

### Example 4: your turn

Solve the equation $4(x + 2) = 2x + 20$ and do a check.

**Podatki:** the equation $4(x + 2) = 2x + 20$
**Iščemo:** the solution $x$ and a check

:::formula
The brackets, the terms with $x$ onto one side, division by the coefficient, a check in the original equation.
:::

**Rešitev:**

1. We expand the brackets: $4x + 8 = 2x + 20$.
2. We subtract $2x$ and $8$ from both sides: $2x = 12$.
3. Do the last step and the check yourself, then compare:

:::premisli
What is $x$? What does the check show?
---
$x = 12 : 2 = 6$. Check: left $4 \cdot (6 + 2) = 32$, right $2 \cdot 6 + 20 = 32$. ✓
:::

## Pogoste napake

- **You divide only one term.** From $3x + 6 = 30$ it does not follow that $x + 6 = 10$. You must divide the whole side. It is easier to subtract $6$ first and only then divide: $3x = 24$, $x = 8$.
- **You do not finish expanding the brackets.** $2(x - 3)$ is $2x - 6$, not $2x - 3$. You multiply every term in the brackets by $2$.
- **Wrong sign when moving a term.** From $x + 4 = 9$ it does not follow that $x = 9 + 4$. “Moving” is really subtracting $4$ on both sides: $x = 9 - 4 = 5$.
- **You lose the minus in $-x = 12$.** The solution is $x = -12$, not $x = 12$. Multiply both sides by $-1$.
- **A check in the changed equation.** Such a check misses a mistake from an early step. Always substitute the solution into the original equation.

## Povzetek

- A linear equation has the unknown only to the first power. A solution is a number that turns the equation into a true equality.
- Equivalent transformations: add, subtract, multiply or divide by the same number on both sides (not by $0$). The solution stays the same.
- Always divide and multiply the whole side, not just one term.
- Method: brackets, like terms, $x$ onto one side and numbers onto the other, division by the coefficient of $x$.
- “Moving across the equals sign” is a short way of writing the same step on both sides; that is why the sign changes.
- Check: substitute the solution into the original equation and calculate the left-hand and right-hand sides separately.
- If $x$ disappears: a true equality means infinitely many solutions, a false one means there is no solution.

## Drugače: Kot zgodba

In a mountain hut Mina and her grandfather found an old pair of scales with two pans. On the left they put $2$ identical backpacks and $5$ one-kilogram weights, and on the right one such backpack and $9$ weights. The scales came to rest in balance. “How much does one backpack weigh?” asked Mina.

Her grandfather took one backpack off each pan. The scales did not move: on the left were a backpack and $5$ weights, on the right $9$ weights. “And now the weights,” he said, and took $5$ weights off both pans. On the left only the backpack was left, on the right $4$ weights. So one backpack weighs $4\,\text{kg}$.

As a check Mina put everything back: left $2 \cdot 4 + 5 = 13$, right $4 + 9 = 13$. Balance. Her grandfather smiled: “If we had taken weights off only one pan, the scales would have tipped. And your answer would have been wrong before you even said it.”

In the language of equations this is $2x + 5 = x + 9$, then $x + 5 = 9$ and finally $x = 4$.

## Drugače: Korak za korakom s številkami

Solve $\dfrac{x}{2} + 3 = \dfrac{x}{4} + 5$.

| Step | What we do | Result |
|---|---|---|
| 1 | We get rid of the fractions: we multiply both sides by $4$ (the common denominator) | $4 \cdot \dfrac{x}{2} + 4 \cdot 3 = 4 \cdot \dfrac{x}{4} + 4 \cdot 5$ |
| 2 | We calculate | $2x + 12 = x + 20$ |
| 3 | We subtract $x$ from both sides | $x + 12 = 20$ |
| 4 | We subtract $12$ from both sides | $x = 8$ |
| 5 | Check, left-hand side | $\dfrac{8}{2} + 3 = 4 + 3 = 7$ |
| 6 | Check, right-hand side | $\dfrac{8}{4} + 5 = 2 + 5 = 7$ |

Both sides are $7$, so $x = 8$ is the solution.

Note: we must multiply every term by $4$, including the one without a fraction.

## Drugače: Bolj natančno

Why are we allowed to do the same on both sides? If two numbers are equal, they are also equal after we add the same number $c$ to both: from $A = B$ it follows that $A + c = B + c$. The same is true for multiplication: from $A = B$ it follows that $A \cdot c = B \cdot c$.

We do not lose a solution this way, because every step also works **backwards**. We undo adding $c$ by subtracting $c$, and multiplying by $c \ne 0$ by dividing by $c$. So the equations before and after the step have the same solutions. This is exactly why we require $c \ne 0$: multiplying by $0$ would turn every equation into $0 = 0$, and we cannot undo that step.

The general equation $ax + b = c$ for $a \ne 0$: we subtract $b$ and get $ax = c - b$, then we divide by $a$:

$$x = \frac{c - b}{a}$$

## Preveri se

? Mojca solves the equation $3x + 5 = 20$ and gets $x = 5$. Then she calculates $3 \cdot 5 + 5 = 20$ and compares it with the right-hand side. What is this last step called?
- an equivalent transformation
~ An equivalent transformation changes the equation, for example subtracts $5$ on both sides. Mojca does not change the equation; she substitutes the solution into it.
+ a check
- combining like terms
~ We combine like terms while solving, for example $5x - 2x = 3x$. Here we are substituting a number.
- expanding brackets
~ There are no brackets in the equation $3x + 5 = 20$.
> A check: we substitute the solution into the original equation and compare the left-hand and right-hand sides.

? In which order do you solve the equation $2(x + 1) + x = 14$?
+ expand the brackets, combine like terms, subtract $2$ from both sides, divide by $3$, check
- divide by $2$, expand the brackets, subtract $1$ from both sides, check
~ You would have to divide the whole left-hand side by $2$, including the term $x$ outside the brackets. This is the mistake “you divide only one term”.
- expand the brackets, divide by $3$, subtract $2$ from both sides, check
~ You left out combining like terms: after expanding the brackets the left-hand side is $2x + 2 + x$, and the coefficient $3$ is not there yet. You divide by the coefficient only when the term with $x$ is on its own on its side.
- check, expand the brackets, combine like terms, divide by $3$
~ The check is the last step: first you need a solution to substitute.
> $2x + 2 + x = 14$, $3x + 2 = 14$, $3x = 12$, $x = 4$. Check: $2 \cdot (4 + 1) + 4 = 14$. ✓

? What happens when you subtract $2x$ from both sides of the equation $2x + 4 = 2x + 9$?
- You get $x = 0$.
~ When $x$ disappears, you must not conclude that $x = 0$. Look at the equality that remains.
- You get a true equality, so there are infinitely many solutions.
~ $4 = 9$ is not true. There would be infinitely many solutions for an equality such as $4 = 4$.
+ You get $4 = 9$, which is not true, so the equation has no solution.
> After subtracting $2x$, $4 = 9$ remains. This equality does not hold for any $x$, so the equation has no solution.

? What is the solution of the equation $4x - 9 = 11$?
- $x = \dfrac{1}{2}$
~ You subtracted $9$ instead of adding it: $4x = 11 - 9 = 2$. You must add $9$ to both sides.
- $x = 20$
~ This is $4x$, not $x$. At the end you must divide both sides by $4$.
+ $x = 5$
- $x = -5$
~ You gave both numbers the wrong sign: $4x = -11 - 9 = -20$. You must add $9$ to both sides.
> We add $9$ to both sides: $4x = 20$, then divide by $4$: $x = 5$. Check: $4 \cdot 5 - 9 = 11$. ✓

? What is the solution of the equation $2(x - 3) = x + 4$?
- $x = 7$
~ You did not finish expanding the brackets: $2x - 3 = x + 4$. The correct form is $2x - 6$.
- $x = -2$
~ You moved $6$ without changing its sign: $x = 4 - 6$. You must add $6$ to both sides.
+ $x = 10$
- $x = \dfrac{10}{3}$
~ You moved the term $x$ with the wrong sign: $2x + x = 10$. You must subtract $x$ from both sides.
> $2x - 6 = x + 4$; we subtract $x$: $x - 6 = 4$; we add $6$: $x = 10$. Check: $2 \cdot (10 - 3) = 14$ and $10 + 4 = 14$. ✓

:::simboli
x | unknown | x = \frac{c - b}{a} | | solution of the equation ax + b = c
a | coefficient of the unknown | | | a ≠ 0
b | constant term on the left-hand side | |
c | right-hand side of the equation | | | in A + c = B + c, any number
:::
