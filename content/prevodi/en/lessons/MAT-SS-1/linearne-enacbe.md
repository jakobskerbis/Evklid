---
izvirnik: 5fddf56acfc4
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An experiment to try at home: put an empty bowl on the kitchen scales and place three eggs in it. Suppose the scales show $430\,\text{g}$ and the empty bowl weighs $250\,\text{g}$. How much does one egg weigh if the eggs are all equally heavy? Without weighing it separately, you reason: together the eggs weigh $430 - 250 = 180\,\text{g}$, so one weighs $60\,\text{g}$.

In fact you have solved the equation $3x + 250 = 430$. Such equations are called **linear equations**. You will learn to solve them also with fractions (recipes are full of halves and thirds) and with a **parameter**, a letter that we do not know in advance.

Linear equations appear wherever something changes at a constant rate: the cost of a taxi, the monthly cost of a phone, travelling time. You will need this knowledge later on too, as solving linear equations is the basis for inequalities, systems of equations and later for quadratic equations. The parameter is the first step towards real algebra: instead of one equation you solve a whole “class” of equations at once.

## Razlaga

**First observe.** Three weighings from the kitchen, each written as an equation. In each one we did the same thing on both sides:

- $x + 250 = 430$: we subtract $250$, leaving $x = 180$;
- $3x = 180$: we divide by $3$, leaving $x = 60$;
- $3x + 250 = 430$: we subtract $250$, then divide by $3$, leaving $x = 60$.

Do you notice the pattern? Each time we isolate the unknown by “removing” the terms around it, always on both sides at once. Just before the last step the equation has the form “a number times $x$ is a number”.

In the simulation below (“Linear equations”) remove the same number of weights from both pans of the balance and notice that it stays in equilibrium. Then take a weight from one side only: the balance is upset and the equation no longer holds.

**1. Expression and equation, variable and unknown.** Compare $3x + 250$ and $3x + 250 = 430$. The first is an **expression**: numbers and letters connected by arithmetic operations, without an equals sign. An expression claims nothing. It only tells you how to calculate a new number from the number $x$. The second is an **equation**: two expressions connected by an equals sign. An equation is the statement “the left-hand side is equal to the right-hand side”. For a given $x$ it is true or false. This equation holds for one value of $x$ and not for others:

| $x$ | $3x + 250$ | equation |
|---|---|---|
| $50$ | $400$ | does not hold |
| $60$ | $430$ | holds |
| $70$ | $460$ | does not hold |

In an expression $x$ is a **variable**: you can substitute any number and each time you get a value of the expression. In an equation the same letter is an **unknown**: we are looking for those numbers for which the equation is true. These numbers are the **solutions** of the equation; here the only solution is $x = 60$. So the equation asks for which $x$ the expression on the left has the value $430$.

You also notice the difference when calculating:

- We **simplify** an expression or calculate its value. The value must not change for any $x$, so we may replace an expression only with an equal expression: $2(x + 3) = 2x + 6$.
- We **solve** an equation. We only have to preserve its solutions, so we may change both sides in the same way (point 3). We may divide the equation $4x + 6 = 10$ by $2$: the equation $2x + 3 = 5$ has the same solution $x = 1$. But we may not “divide” the expression $4x + 6$ “by $2$”, since $2x + 3$ is not an equal expression: at $x = 1$ the first has the value $10$, the second $5$.

An equation that is true for every $x$, for example $2(x + 3) = 2x + 6$, is an **identity**. It tells us that the expressions on the two sides are equal. The equation $x + 1 = x$, on the other hand, is not true for any $x$, so it has no solution (point 5).

**2. What a linear equation is.** A linear equation in one unknown $x$ is an equation that can be brought by equivalent transformations to the form

$$ax = b,$$

where $a$ and $b$ are numbers. The unknown appears only to the first power ($x$, not $x^2$ and not $\frac{1}{x}$).

**3. Equivalent transformations.** The solution of an equation stays the same if:

- we add or subtract the same number or expression on both sides,
- we multiply or divide both sides by the same number **different from $0$**,
- we expand brackets and simplify one side on its own.

An equation is like a balance: whatever we do on one side, we must also do on the other.

:::premisli
Why may we not multiply both sides by $0$? What would happen to the equation $x + 250 = 430$?
---
We would get $0 = 0$, which holds for every $x$. The new equation would have different solutions (all numbers) from the original one (only $180$), so this is not an equivalent transformation.
:::

**4. The solving procedure.**

1. Expand the brackets.
2. If there are fractions in the equation, multiply all the terms by a common denominator to get rid of them.
3. Move the terms with the unknown to one side and the others to the other side.
4. Simplify to get the form $ax = b$.
5. Divide by $a$ (if $a \ne 0$).
6. **Check** by substituting into the original equation.

**5. How many solutions does the equation $ax = b$ have?**

- If $a \neq 0$: exactly one solution, $x = \dfrac{b}{a}$.
- If $a = 0$ and $b \neq 0$: the equation $0 \cdot x = b$ **has no solution** (e.g. $0 = 4$ is not true).
- If $a = 0$ and $b = 0$: the equation $0 \cdot x = 0$ holds for **every real number**; the solution set is $\mathbb{R}$.

:::premisli
Predict before you calculate: how many solutions does the equation $2x + 3 = 2x + 5$ have?
---
None. When we subtract $2x$ on both sides, $3 = 5$ remains, which is not true. This is the form $0 \cdot x = 2$: the left-hand side is smaller than the right-hand side by $2$ for every $x$.
:::

**6. Equations with a parameter (Higher level).** Sometimes, besides $x$, another letter appears in an equation, e.g. $a$ or $m$, which stands for some arbitrary but fixed number. We call this letter a **parameter**. For each value of the parameter we get a different equation, so we usually write the solution as a formula and distinguish cases.

Example: $mx + 1 = 3x + 5$. We move the terms with $x$ to the left: $mx - 3x = 5 - 1$, so $(m-3)x = 4$.

- If $m \neq 3$, we divide by $m - 3$: $x = \dfrac{4}{m-3}$.
- If $m = 3$, we get $0 \cdot x = 4$, which does not hold. The equation has no solution.

With a parameter we **never divide by an expression that could be $0$** without treating that case separately.

## Rešeni primeri

### Example 1: brackets

Solve the equation $3(x-2) + 5 = 2x + 7$.

**Podatki:** the equation $3(x-2) + 5 = 2x + 7$
**Iščemo:** the unknown $x$

:::formula
Equivalent transformations to the form $ax = b$, then $x = \dfrac{b}{a}$ for $a \ne 0$
:::

**Rešitev:**

1. We expand the bracket. We multiply every term in the bracket by $3$: $3x - 6 + 5 = 2x + 7$.
2. We simplify the left-hand side: $3x - 1 = 2x + 7$.
3. We move the terms with $x$ to the left and the numbers to the right. We subtract $2x$ and add $1$: $3x - 2x = 7 + 1$.
4. We simplify: $x = 8$.
5. We check. Left-hand side: $3 \cdot (8-2) + 5 = 18 + 5 = 23$. Right-hand side: $2 \cdot 8 + 7 = 23$. ✓
6. Answer: the solution of the equation is $x = 8$.

### Example 2: fractions

Solve the equation $\dfrac{x+1}{2} - \dfrac{2x-1}{3} = 1$.

**Podatki:** the equation $\dfrac{x+1}{2} - \dfrac{2x-1}{3} = 1$, denominators $2$ and $3$
**Iščemo:** the unknown $x$

:::formula
We multiply all the terms by a common denominator (here $6$), then solve as an equation without fractions.
:::

**Rešitev:**

1. The common denominator is $6$. We multiply every term, including the $1$ on the right, by $6$:
$$6 \cdot \frac{x+1}{2} - 6 \cdot \frac{2x-1}{3} = 6 \cdot 1.$$
2. We cancel: $3(x+1) - 2(2x-1) = 6$. The fractions are gone, but we have brackets.
3. We expand the brackets. Careful: there is a minus in front of the second bracket, so we multiply it by $-2$: $3x + 3 - 4x + 2 = 6$.
4. We simplify: $-x + 5 = 6$.
5. We subtract $5$: $-x = 1$. We multiply by $-1$: $x = -1$.
6. We check. $\dfrac{-1+1}{2} - \dfrac{2\cdot(-1)-1}{3} = \dfrac{0}{2} - \dfrac{-3}{3} = 0 + 1 = 1$. ✓
7. Answer: the solution of the equation is $x = -1$.

### Example 3 (Higher level): a parameter

Solve the equation $ax + 3 = x + a + 2$ for the unknown $x$. The parameter $a$ is a real number.

**Podatki:** the equation $ax + 3 = x + a + 2$, the parameter $a \in \mathbb{R}$
**Iščemo:** the solution $x$ for each value of the parameter $a$

:::formula
$(a-1)x = b$: for $a - 1 \ne 0$ we have $x = \dfrac{b}{a-1}$; we treat the case $a - 1 = 0$ separately.
:::

**Rešitev:**

1. We move the terms with $x$ to the left and the rest to the right: $ax - x = a + 2 - 3$.
2. On the left we take out the common factor $x$, on the right we simplify: $(a-1)x = a - 1$.
3. We distinguish two cases, because when dividing by $a-1$ we could be dividing by $0$.
4. **Case $a \neq 1$:** we divide by $a - 1$ and get $x = \dfrac{a-1}{a-1} = 1$.
5. **Case $a = 1$:** the equation becomes $0 \cdot x = 0$, which holds for every $x$. Every real number is a solution.
6. We check with values. For $a = 2$: $2x + 3 = x + 4$ gives $x = 1$. ✓ For $a = 1$: $x + 3 = x + 3$ really does hold for every $x$. ✓
7. **Odgovor:** for $a \neq 1$ we have $x = 1$; for $a = 1$ every real number is a solution.

### Example 4: now it's your turn, milk in the kitchen

You use a third of the milk in a bottle for pancakes and half of it for a pudding. $150\,\text{ml}$ is left in the bottle. How much milk was there in the full bottle?

**Podatki:** for pancakes $\dfrac{1}{3}$ of the milk, for the pudding $\dfrac{1}{2}$ of the milk, $150\,\text{ml}$ is left
**Iščemo:** the initial amount of milk $x$ (in ml)

:::formula
Remainder = total − used: $x - \dfrac{x}{3} - \dfrac{x}{2} = 150$; we get rid of the fractions with the common denominator $6$.
:::

**Rešitev:**

1. The unknown is the whole bottle, so we denote it by $x$; the parts used are $\dfrac{x}{3}$ and $\dfrac{x}{2}$.
2. The equation: $x - \dfrac{x}{3} - \dfrac{x}{2} = 150$, because we subtract both used parts from the whole.
3. We multiply every term by $6$, including the $150$ on the right: $6x - 2x - 3x = 900$.
4. Simplify the left-hand side, calculate $x$ and do a check.

:::premisli
How much milk was there in the bottle?
---
$6x - 2x - 3x = x$, so $x = 900\,\text{ml}$. Check: $900 - 300 - 450 = 150$. There was $900\,\text{ml}$ of milk in the bottle.
:::

## Pogoste napake

- **The sign in front of a bracket.** “$-(2x-1) = -2x - 1$.” Wrong: the minus changes the sign of *both* terms. Fix: $-(2x-1) = -2x + 1$. In the fraction $-\dfrac{2x-1}{3}$ the numerator is in brackets, so after multiplying by $6$ we get $-2(2x-1)$.
- **Forgetting to multiply the terms without a fraction.** “In $\dfrac{x}{2} + \dfrac{x}{3} = 5$ I multiply only the fractions by $6$: $3x + 2x = 5$.” Wrong: the balance stays in equilibrium only if you multiply *every* term. Fix: $3x + 2x = 30$.
- **Moving a term without changing its sign.** “From $5x - 7 = 3x + 9$ it follows that $2x = 9 - 7$.” Wrong: we remove $-7$ by adding $7$ on both sides. Fix: $2x = 9 + 7 = 16$.
- **Dividing by $0$ with a parameter (Higher level).** “$(a-1)x = a-1$, so always $x = 1$.” Wrong: for $a = 1$ you would be dividing by $0$. Fix: solve the case $a = 1$ separately; there every $x$ works.
- **Wrong conclusion from $0 \cdot x = b$.** “$0 \cdot x = 6$, so $x = 0$.” Wrong: $0 \cdot x$ is always $0$, never $6$. Fix: if $b \neq 0$, there is no solution; if $b = 0$, all numbers are solutions.

## Povzetek

- An **expression** claims nothing; for a given $x$ it only has a value; in it $x$ is a **variable**.
- An **equation** is the statement that two expressions are equal; for a given $x$ it is true or false.
- In an equation $x$ is an **unknown**: we are looking for the values of $x$ for which it is true.
- We bring a **linear equation** to $ax = b$ by equivalent transformations.

**Postopek:**

1. Expand the brackets.
2. Get rid of fractions (multiply by a common denominator).
3. Collect the terms with $x$ on one side and simplify.
4. Divide by $a$ and check.

**Solutions of the equation $ax = b$:**

| case | solution |
|:-:|:-:|
| $a \neq 0$ | $x = \dfrac{b}{a}$ |
| $a = 0$, $b \neq 0$ | no solution |
| $a = 0$, $b = 0$ | every $x \in \mathbb{R}$ |

- (Higher level) For an equation with a parameter we consider the cases when the coefficient of $x$ is equal to $0$ and when it is not.
- Always check the solution by substitution.

## Ponovitev

**Formule**
- $ax = b$, $a \ne 0$: $x = \frac{b}{a}$ (learn by heart)
- $a = 0$, $b \ne 0$: no solution (learn by heart)
- $a = 0$, $b = 0$: every $x \in \mathbb{R}$ is a solution (learn by heart)
- $-(2x - 1) = -2x + 1$ (learn by heart)

**Postopek**
1. Expand the brackets.
2. Get rid of fractions: multiply every term by a common denominator.
3. Collect the terms with $x$ on one side and the numbers on the other.
4. Simplify to $ax = b$ and divide by $a$.
5. Check by substituting into the original equation.

**Pazi na**
- A minus in front of a bracket changes the sign of both terms.
- Multiply every term by the common denominator, including those without a fraction.
- You move a term by adding or subtracting it on both sides: $-7$ becomes $+7$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Solve the equation $\dfrac{x - 3}{4} - \dfrac{2x + 1}{6} = \dfrac{x}{3} - 3$.

**Rešitev:**

1. The common denominator of the numbers $4$, $6$ and $3$ is $12$. We multiply every term, including $-3$, by $12$: $3(x - 3) - 2(2x + 1) = 4x - 36$.
2. We expand the brackets; the minus in front of the second bracket changes the sign of both terms: $3x - 9 - 4x - 2 = 4x - 36$, so $-x - 11 = 4x - 36$.
3. We rearrange: $-5x = -25$, so $x = 5$.
4. Check: the left-hand side is $\dfrac{2}{4} - \dfrac{11}{6} = \dfrac{3}{6} - \dfrac{11}{6} = -\dfrac{4}{3}$, the right-hand side $\dfrac{5}{3} - 3 = -\dfrac{4}{3}$.
5. Answer: $x = 5$.

**Točkovanje:** 1 mark for an equation without fractions (every term multiplied), 1 mark for correctly expanded brackets, 1 mark for $x = 5$.

### Question 2: shorter structured question, 6 marks, Paper 1 (no calculator)

Provider A charges a monthly fee of $8.40\,\text{€}$ and $0.035\,\text{€}$ for each minute of calls, while provider B charges a monthly fee of $5.20\,\text{€}$ and $0.06\,\text{€}$ per minute. Let $x$ denote the number of minutes of calls in a month.

a) Write down an equation from which you can calculate for how many minutes of calls the monthly bills with the two providers are equal, and solve it. (3 marks)
b) How many euros is the monthly bill in that case? (1 mark)
c) The monthly bill with provider A was $17.85\,\text{€}$. How many minutes of calls were there in that month? (2 marks)

**Rešitev:**

1. a) The bill with provider A is $8.40 + 0.035x$ and with provider B $5.20 + 0.06x$ (in euros).
2. a) The equation: $8.40 + 0.035x = 5.20 + 0.06x$.
3. a) We rearrange: $8.40 - 5.20 = 0.06x - 0.035x$, so $3.20 = 0.025x$ and $x = \dfrac{3.20}{0.025} = \dfrac{3200}{25} = 128$.
4. b) $8.40 + 0.035 \cdot 128 = 8.40 + 4.48 = 12.88\,\text{€}$. Check with provider B: $5.20 + 0.06 \cdot 128 = 5.20 + 7.68 = 12.88$.
5. c) $8.40 + 0.035x = 17.85$, so $0.035x = 9.45$ and $x = \dfrac{9.45}{0.035} = \dfrac{9450}{35} = 270$.
6. Answer: a) the bills are equal for $128$ minutes of calls; b) the bill is then $12.88\,\text{€}$; c) there were $270$ minutes of calls in that month.

**Točkovanje:** a) 1 mark for the expressions for both bills, 1 mark for the equation, 1 mark for $x = 128$; b) 1 mark for $12.88\,\text{€}$; c) 1 mark for the equation $8.40 + 0.035x = 17.85$; 1 mark for $270$ minutes.

### Question 3 (Higher level): structured question, 10 marks, Paper 1 (no calculator)

Consider the equation $\dfrac{mx + 2}{2} - \dfrac{m + 3}{3} = \dfrac{4 - x}{2} - \dfrac{m}{3}$ with the unknown $x$ and the real parameter $m$.

a) Solve the equation for $m = 3$. (1 mark)
b) Solve the equation for all values of the parameter $m$. (4 marks)
c) For which values of $m$ is the solution of the equation a negative number? Justify. (2 marks)
d) For which integer values of $m$ is the solution of the equation an integer? Write down all such $m$. (3 marks)

**Rešitev:**

1. a) For $m = 3$ the equation is $\dfrac{3x + 2}{2} - 2 = \dfrac{4 - x}{2} - 1$. We multiply by $2$: $3x + 2 - 4 = 4 - x - 2$, so $4x = 4$ and $x = 1$.
2. b) We multiply by $6$: $3(mx + 2) - 2(m + 3) = 3(4 - x) - 2m$, so $3mx + 6 - 2m - 6 = 12 - 3x - 2m$.
3. b) We collect the terms with $x$ on the left, and the terms $-2m$ on the two sides cancel out: $3mx + 3x = 12$, so $3(m + 1)x = 12$ and $(m + 1)x = 4$.
4. b) We may divide by $m + 1$ only if it is not equal to $0$. For $m \neq -1$ we have $x = \dfrac{4}{m + 1}$. Check for $m = 3$: $\dfrac{4}{4} = 1$, the same as in a).
5. b) For $m = -1$ we get $0 \cdot x = 4$, which does not hold for any $x$: the equation has no solution.
6. c) The solution exists only for $m \neq -1$ and is $\dfrac{4}{m + 1}$. The numerator $4$ is positive, so the fraction is negative exactly when the denominator is negative: $m + 1 < 0$, so $m < -1$.
7. d) For an integer $m \neq -1$, $m + 1$ is an integer different from $0$. The quotient $\dfrac{4}{m + 1}$ is an integer exactly when $m + 1$ is a divisor of $4$: $m + 1 \in \{-4, -2, -1, 1, 2, 4\}$.
8. d) So $m \in \{-5, -3, -2, 0, 1, 3\}$; the corresponding solutions are, in order, $x = -1$, $-2$, $-4$, $4$, $2$ and $1$.
9. Answer: a) $x = 1$; b) for $m \neq -1$ we have $x = \dfrac{4}{m + 1}$, for $m = -1$ the equation has no solution; c) for $m < -1$, that is, $m \in (-\infty, -1)$; d) for $m \in \{-5, -3, -2, 0, 1, 3\}$.

**Točkovanje:** a) 1 mark for $x = 1$; b) 1 mark for an equation without fractions, 1 mark for $(m + 1)x = 4$, 1 mark for $x = \dfrac{4}{m + 1}$ when $m \neq -1$, 1 mark for finding that there is no solution for $m = -1$; c) 1 mark for the justification using the sign of the denominator, 1 mark for $m < -1$; d) 1 mark for finding that $m + 1$ must be a divisor of $4$, 1 mark for all six divisors, 1 mark for $m \in \{-5, -3, -2, 0, 1, 3\}$.

### Oral question 1

:::premisli
Explain the difference between an expression and an equation and between a variable and an unknown, using the examples $2x + 3$ and $2x + 3 = 11$.
---
The expression $2x + 3$ is a calculation written down that gives some number for each value of the variable $x$, but it claims nothing. The equation $2x + 3 = 11$ is the statement that two expressions are equal, and it is true for some values of $x$ and false for others. In the expression $x$ is a variable, which can take any value. In the equation $x$ is an unknown: we are looking for the values for which the equation holds; here this is $x = 4$.
:::

### Oral question 2

:::premisli
How many solutions can a linear equation $ax = b$ have? State the conditions for all the cases and justify them.
---
If $a \neq 0$, we divide both sides by $a$ and get exactly one solution $x = \dfrac{b}{a}$. If $a = 0$, the left-hand side is equal to $0$ for every $x$, so the equation becomes $0 = b$. For $a = 0$ and $b \neq 0$ this equality does not hold, so the equation has no solution. For $a = 0$ and $b = 0$ the equality holds for every $x$, so every real number is a solution.
:::

### Oral question 3

:::premisli
(Higher level) Give an example of a linear equation with a parameter that has infinitely many solutions for one value of the parameter and none for another, and discuss it.
---
An example is the equation $(m^2 - 1)x = m - 1$ with the parameter $m$, in which $m^2 - 1 = (m - 1)(m + 1)$. For $m \neq 1$ and $m \neq -1$ we may divide and get $x = \dfrac{1}{m + 1}$. For $m = 1$ we get $0 \cdot x = 0$, so every real number is a solution. For $m = -1$ we get $0 \cdot x = -2$, so there is no solution. We distinguish the cases because we may not divide by an expression that can be equal to $0$.
:::

## Drugače: Na sliki

You can think of the equation $3x - 1 = 2x + 7$ as a question: for which $x$ do the lines $y = 3x - 1$ and $y = 2x + 7$ have the same value? The solution is the x-coordinate of the **intersection** of these two lines. In our case it is $x = 8$. At that point both lines have the value $y = 3 \cdot 8 - 1 = 23$ and $y = 2 \cdot 8 + 7 = 23$.

A particularly simple example is the equation $ax + b = 0$. Its solution is the **zero** of the linear function $f(x) = ax + b$, that is, the point where the graph crosses the $x$-axis. For example, $2x - 4 = 0$ gives $x = 2$, and the graph of the function $y = 2x - 4$ crosses the $x$-axis at the point $(2, 0)$.

With a parameter, the picture explains the cases too. If the lines are parallel and different, they do not intersect (no solution). If they are the same line, they coincide everywhere (infinitely many solutions). In all other cases they intersect at one point.

## Drugače: Kot zgodba

Grandma is baking biscuits and says to Maja: “On the scales there is a tray with four equal lumps of dough and another $100\,\text{g}$ of sugar. Altogether it is $900\,\text{g}$. The tray weighs $200\,\text{g}$. How much does one lump weigh?”

Maja first disregards everything that is not dough. In her mind she takes the tray and the sugar off the scales, so she subtracts $200$ and $100$ from $900$: $600\,\text{g}$ remains. This is the weight of four lumps, so one weighs $150\,\text{g}$. As an equation: $4x + 300 = 900$, $4x = 600$, $x = 150$.

The next day Grandma uses a different tray but does not say how much it weighs. “Let's say it weighs $p$ grams,” says Maja. Then $4x + p + 100 = 900$ and $x = \dfrac{800 - p}{4}$. This is an equation with a parameter: for each tray she gets a different lump. But when Grandma says that the tray weighs $800\,\text{g}$, Maja sees that $x = 0$: there is no dough on the tray at all. So the parameter tells you when the problem makes sense.

## Drugače: Korak za korakom s številkami

Solve the equation $\dfrac{2x-1}{4} = \dfrac{x+2}{3}$.

| Step | What we do | Result |
|---|---|---|
| 1 | The common denominator is $12$. We multiply both sides by $12$. | $12 \cdot \dfrac{2x-1}{4} = 12 \cdot \dfrac{x+2}{3}$ |
| 2 | We cancel. | $3(2x-1) = 4(x+2)$ |
| 3 | We expand the brackets. | $6x - 3 = 4x + 8$ |
| 4 | We subtract $4x$ and add $3$. | $6x - 4x = 8 + 3$ |
| 5 | We simplify. | $2x = 11$ |
| 6 | We divide by $2$. | $x = \dfrac{11}{2} = 5.5$ |

We check: the left-hand side is $\dfrac{2 \cdot 5.5 - 1}{4} = \dfrac{10}{4} = 2.5$, the right-hand side is $\dfrac{5.5 + 2}{3} = \dfrac{7.5}{3} = 2.5$. ✓

## Drugače: Bolj natančno

Why may we multiply or divide an equation by the same number, provided it is not $0$? If $A = B$ holds, then $kA = kB$ also holds for every $k$. This is obvious. Conversely, if $kA = kB$ holds and $k \neq 0$, we can divide both sides by $k$ and get $A = B$. So the equations are **equivalent**: they have the same solutions. If $k = 0$, we get $0 = 0$ regardless of $A$ and $B$, so we would lose all the information and get “solutions” that were not there before.

(Higher level) That is why, with a parameter, we may not divide by an expression that can be $0$. In the equation $(a-1)x = a-1$, dividing by the expression $a - 1$ is an equivalent transformation only if $a - 1 \neq 0$. The case $a = 1$ has to be solved separately, directly from the equation.

In general, we solve the equation $ax = b$ as follows.

- If $a \neq 0$, the equation has exactly one solution $x = \dfrac{b}{a}$. We check: $a \cdot \dfrac{b}{a} = b$. ✓
- If $a = 0$, the left-hand side is equal to $0$ for every $x$. So the equation is true for all $x$ if $b = 0$, and for no $x$ if $b \neq 0$.

## Preveri se

? (no calculator) The expression $5x - 2$ has the value $18$ at $x = 4$. For which $x$ does it have the value $33$? Enter the solution of the equation $5x - 2 = 33$.
= 7 | 0
~ 163 | You substituted the number $33$ for $x$ and calculated the value of the expression. In the equation $x$ is an unknown: you are looking for the $x$ at which the expression is equal to $33$.
~ 6.2 | When moving $-2$ you did not change the sign: $5x = 33 - 2$. Correct is $5x = 33 + 2$.
> We add $2$: $5x = 35$, so $x = 7$. Check: $5 \cdot 7 - 2 = 33$. The expression has a value at every $x$, but the equation is true only at $x = 7$.

? Solve the equation $5x - 7 = 3x + 9$.
- $x = 1$
~ When moving $-7$ you did not change the sign: $2x = 9 - 7$. Correct is $2x = 9 + 7$.
+ $x = 8$
- $x = -8$
~ Wrong sign in the last step. From $2x = 16$ a positive $x$ follows.
> We collect the terms with $x$ on the left: $5x - 3x = 9 + 7$, so $2x = 16$ and $x = 8$. We get the answer $x = 1$ if we wrongly subtract $7$ ($9 - 7 = 2$), and the answer $x = -8$ if we wrongly reverse the sign.

? (no calculator) Solve the equation $\dfrac{x}{2} + \dfrac{x}{3} = 5$. Enter the solution $x$.
= 6 | 0
~ 1 | You multiplied only the fractions by $6$, but not the $5$ on the right. You have to multiply every term.
~ 30 | You stopped at $5x = 30$. At the end you divide by the coefficient $5$.
> We multiply by $6$: $3x + 2x = 30$, so $5x = 30$ and $x = 6$. If we forget to multiply the right-hand side, we get $x = 1$. If we do not divide by $5$, we get $30$.

? (Higher level) For which value of the parameter $a$ does the equation $ax - 2 = 4 + 2x$ have no solution?
- $a = 0$
~ For $a = 0$ we get $-2 = 4 + 2x$, which has the solution $x = -3$. You have to look at the coefficient of $x$, not just at $a$.
- $a = 6$
~ $6$ is the right-hand side $b$, not the condition. There is no solution when the coefficient of $x$ is equal to $0$.
+ $a = 2$
- $a = -2$
~ You moved the term $2x$ without changing its sign: $(a+2)x$. Correct is $(a-2)x = 6$.
> We transform the equation: $ax - 2x = 6$, so $(a-2)x = 6$. For $a = 2$ we get $0 \cdot x = 6$, which never holds. For every other $a$ the solution is $x = \dfrac{6}{a-2}$.

? A bowl weighs $248\,\text{g}$, and with four equal apples it weighs $1052\,\text{g}$. Approximately how much does one apple weigh?
- approximately $260\,\text{g}$
~ You forgot to subtract the bowl: $1052 : 4 = 263$. First remove the bowl from both sides.
+ approximately $200\,\text{g}$
- approximately $325\,\text{g}$
~ You added the bowl instead of subtracting it: $(1052 + 248) : 4 = 325$. When you move a term, its sign changes.
- approximately $800\,\text{g}$
~ These are all four apples ($1052 - 248 = 804$). You still have to divide by $4$.
> The equation $4x + 248 = 1052$ gives $4x = 804$ and $x = 201$. One apple weighs approximately $200\,\text{g}$.

? (Higher level) Why may we not simply divide the equation $(a-1)x = a - 1$ by $a - 1$?
- Because $a$ is not a known number, so we may not calculate with it.
~ We may calculate with a parameter just as with a number. The only problem is when the expression is equal to $0$.
+ Because for $a = 1$ the expression $a - 1$ is equal to $0$, and we may not divide by $0$.
- Because we would get $x = 1$, which is never a solution.
~ For $a \ne 1$, $x = 1$ really is the solution. Only the special case $a = 1$ is missing.
> Dividing by $a - 1$ is an equivalent transformation only for $a \ne 1$. For $a = 1$ we get $0 \cdot x = 0$, which holds for every $x$.

:::simboli
x | unknown | | | in an expression (point 1 of the explanation) a variable
a | coefficient of the unknown | | | for a ≠ 0 the solution is x = b/a; in Example 3 and in the questions $a$ is a parameter
b | known number on the right-hand side | | |
m | parameter | | | an arbitrary but fixed number
p | weight of the tray (the parameter in the story) | | g |
:::

<<RACUN
resi: (x-3)/4-(2*x+1)/6=x/3-3 | x | 5
resi: 3*(x-3)-2*(2*x+1)=4*x-36 | x | 5
vrednost: 2/4-11/6 | -4/3
vrednost: 5/3-3 | -4/3
resi: 8.4+0.035*x=5.2+0.06*x | x | 128
vrednost: 8.4+0.035*128 | 12.88
vrednost: 5.2+0.06*128 | 12.88
resi: 8.4+0.035*x=17.85 | x | 270
resi: (3*x+2)/2-2=(4-x)/2-1 | x | 1
enako: 3*(m*x+2)-2*(m+3)-(3*(4-x)-2*m) | 3*(m+1)*x-12
enako: (m*x+2)/2-(m+3)/3-((4-x)/2-m/3) | (m+1)*x/2-2
enako: (m*(4/(m+1))+2)/2-(m+3)/3-((4-4/(m+1))/2-m/3) | 0
resi: (-x+2)/2-2/3=(4-x)/2+1/3 | x | none
neenacba: m+1<0 | m | (-oo, -1)
vrednost: 4/(-5+1) | -1
vrednost: 4/(-3+1) | -2
vrednost: 4/(-2+1) | -4
vrednost: 4/(0+1) | 4
vrednost: 4/(1+1) | 2
vrednost: 4/(3+1) | 1
resi: 2*x+3=11 | x | 4
enako: (m-1)/(m^2-1) | 1/(m+1)
vrednost: 3*50+250 | 400
vrednost: 3*60+250 | 430
vrednost: 3*70+250 | 460
resi: 3*x+250=430 | x | 60
enako: 2*(x+3) | 2*x+6
resi: 4*x+6=10 | x | 1
resi: 2*x+3=5 | x | 1
vrednost: 4*1+6 | 10
vrednost: 2*1+3 | 5
vrednost: 5*4-2 | 18
resi: 5*x-2=33 | x | 7
vrednost: 5*33-2 | 163
resi: 5*x=33-2 | x | 31/5
resi: x/2+x/3=5 | x | 6
>>
