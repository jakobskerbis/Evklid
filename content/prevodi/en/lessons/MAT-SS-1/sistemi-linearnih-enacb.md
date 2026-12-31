---
izvirnik: 314408126be0
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Find an outdoor thermometer with two scales, in degrees Celsius and in degrees Fahrenheit (there are many of these on balconies), or read a weather forecast in both units. Write down a few pairs: $0\,°\text{C}$ is $32\,°\text{F}$, $10\,°\text{C}$ is $50\,°\text{F}$, $20\,°\text{C}$ is $68\,°\text{F}$. The number in °F is always larger here. Is there a temperature at which both scales show **the same number**?

From the pairs you notice a pattern: every $10\,°\text{C}$ brings $18\,°\text{F}$ more, so each degree Celsius brings $1.8\,°\text{F}$, and it starts at $32\,°\text{F}$. So $y = 1.8x + 32$, where $x$ is the temperature in °C and $y$ in °F. We are looking for a pair for which $y = x$ also holds. Two equations that must hold **at the same time** form a **system of two linear equations in two unknowns**. Such systems appear wherever you look for two quantities from two pieces of data: with mixtures, prices, speeds, with the intersection of two lines and later in physics and chemistry.

## Razlaga

**1. Looking for a pair that satisfies both equations.** Let us take the equations $x + y = 6$ and $y = 2x$. Each has many solutions, so for a few values of $x$ let us calculate $y$ from each one separately:

| $x$ | $y$ from $x + y = 6$ | $y$ from $y = 2x$ |
|---|---|---|
| $0$ | $6$ | $0$ |
| $1$ | $5$ | $2$ |
| $2$ | $4$ | $4$ |
| $3$ | $3$ | $6$ |

In the column for $x + y = 6$ the value of $y$ falls, in the column for $y = 2x$ it rises. Only at $x = 2$ do they agree: the pair $(2, 4)$ satisfies both equations. We call such a pair the **solution of the system**. The general form of a system is

$$\begin{cases} a_1x + b_1y = c_1 \\ a_2x + b_2y = c_2 \end{cases}$$

where $a_1, b_1, c_1, a_2, b_2, c_2$ are known numbers. The **solution of the system** is an ordered pair of numbers $(x, y)$ that satisfies the first and the second equation at the same time. A single equation has infinitely many solutions, whereas a system usually has exactly one.

**2. Graphical method.** The pairs in each column lie on a line, because every linear equation in two unknowns (if $a$ and $b$ are not both $0$) is the equation of a line. The common pair is the point that lies on both lines. So:

- from each equation we express $y$ (if it is not already isolated), e.g. $x + y = 6$ becomes $y = 6 - x$,
- we draw both lines (two points each are enough; for accuracy we take three),
- the solution of the system is the coordinates of the **intersection** of the lines, because the intersection is the only point that lies on both lines.

The graphical method is easy to picture, but it is not always exact: if the intersection has non-integer coordinates, we can only estimate it from the drawing. So we always do a **check** by substituting into both equations.

**3. Substitution method.** In the table we actually already knew $y$ from the second equation: $y = 2x$. If we **substitute** this expression for $y$ in the first equation, we get $x + 2x = 6$, so $3x = 6$ and $x = 2$, then $y = 2 \cdot 2 = 4$. No table and no drawing. The method:

1. From one equation we express one unknown (preferably one with coefficient $1$ or $-1$, so that there is no division).
2. We substitute the expression into the *other* equation. This gives an equation in one unknown.
3. We solve it.
4. We substitute the solution into the expression for the other unknown and calculate it as well.
5. We check in both original equations.

:::premisli
At what temperature do the two scales from the introduction show the same number? Predict whether it is above or below the freezing point of water, then solve the system $y = 1.8x + 32$, $y = x$ by substitution.
---
Below freezing. We substitute $y = x$ into the first equation: $x = 1.8x + 32$, so $-0.8x = 32$ and $x = -40$. At $-40\,°\text{C}$ the thermometer also shows $-40\,°\text{F}$. It gets this cold in winter in Siberia, for example.
:::

**4. Elimination method (opposite coefficients).** Add the left-hand sides and the right-hand sides of the equations $x + y = 9$ and $x - y = 3$: you get $2x = 12$. The unknown $y$ has disappeared, because $+y$ and $-y$ together make $0$. From $x = 6$ it follows that $y = 3$.

But for $3x + y = 7$ and $x + y = 3$ the sum $4x + 2y = 10$ does not help. So we first multiply the second equation by $-1$: $-x - y = -3$. Now we have $+y$ and $-y$, the sum gives $2x = 4$, so $x = 2$ and $y = 1$. The pattern: an unknown is eliminated when it has **opposite coefficients** in the two equations. The method:

1. We arrange the equations in the form $ax + by = c$.
2. We multiply one or both equations by a number other than $0$ (every term, including the right-hand side!), so that the same unknown has **opposite coefficients**, e.g. $+6x$ and $-6x$.
3. We add the equations. This unknown is eliminated.
4. We solve the equation in one unknown.
5. We substitute the value obtained into either of the original equations and calculate the other unknown.
6. Check.

:::premisli
Why are we allowed to add equations at all? Does this not change the solution of the system?
---
It does not. For the solution $(x, y)$ both equations are true equalities of numbers. If we add equal numbers to equal numbers, we get an equality again. So the solution of the system also satisfies the sum of the equations.
:::

The substitution and elimination methods are equivalent: both give the same solution. Substitution is practical when an unknown is already isolated in one of the equations (e.g. $y = 2x - 1$), elimination when the equations are in the form $ax + by = c$.

**5. How many solutions does a system have?** In the simulation “System of two equations graphically” below, the lines are $y = k_1x + n_1$ and $y = k_2x + n_2$. Set $k_1 = k_2$, then change $n_2$. Before you move the slider, predict: how many points do the lines have in common when $n_1 \ne n_2$ and how many when $n_1 = n_2$? Two lines in a plane are in exactly one of three positions, so three cases are possible:

- the lines **intersect**: exactly one solution; in the calculation we get a definite value for $x$ and for $y$;
- the lines **are parallel**: no solution; in the calculation we get a contradiction, e.g. $0 = 5$;
- the lines **coincide**: infinitely many solutions; in the calculation we get an equality that is always true, e.g. $0 = 0$.

An example of parallel lines: $x + y = 3$ and $2x + 2y = 8$. If we multiply the first by $-2$ and add, we get $0 = 2$, which is impossible, so there is no solution. An example of coinciding lines: $x + y = 3$ and $2x + 2y = 6$. The second equation is just twice the first, so we get $0 = 0$ and every pair $(x, 3 - x)$ is a solution.

**6. Equivalent transformations.** The solutions of a system do not change if we multiply one equation by a number other than $0$, or if we replace one equation with the sum of both equations (and keep the other one). The elimination method is based on this.

## Rešeni primeri

### Example 1 (easier)

Solve the system of equations $y = x + 1$ and $x + y = 5$ graphically.

**Podatki:** first equation $y = x + 1$, second equation $x + y = 5$

**Iščemo:** the pair $(x, y)$ that satisfies both equations (the intersection of the lines)

:::formula
The solution of the system is the coordinates of the intersection of the lines given by the equations.
:::

**Rešitev:**

1. From the second equation we express $y$: $y = 5 - x$.
2. Table of points for the first line $y = x + 1$: at $x = 0$ we have $y = 1$, at $x = 2$ we have $y = 3$, at $x = 3$ we have $y = 4$.
3. Table of points for the second line $y = 5 - x$: at $x = 0$ we have $y = 5$, at $x = 2$ we have $y = 3$, at $x = 5$ we have $y = 0$.
4. We draw both lines. The first rises, the second falls, so they intersect. The point shared by both tables and the intersection in the drawing is $(2, 3)$: at $x = 2$ we have $x + 1 = 3$ and $5 - x = 3$.
5. Check: $y = x + 1$ gives $3 = 2 + 1$, which is true. $x + y = 5$ gives $2 + 3 = 5$, which is true.
6. Answer: the solution of the system is $x = 2$, $y = 3$, that is, the pair $(2, 3)$.

### Example 2 (medium)

Use the substitution method to solve the system $2x + y = 11$ and $3x - 2y = 6$.

**Podatki:** first equation $2x + y = 11$, second equation $3x - 2y = 6$

**Iščemo:** the numbers $x$ and $y$ that satisfy both equations

:::formula
From one equation we express an unknown (e.g. $y = 11 - 2x$) and substitute it into the other equation.
:::

**Rešitev:**

1. From the first equation we express $y$: $y = 11 - 2x$.
2. We substitute into the second equation: $3x - 2(11 - 2x) = 6$.
3. We expand the bracket: $3x - 22 + 4x = 6$, so $7x - 22 = 6$.
4. $7x = 28$, hence $x = 4$.
5. We substitute into the expression for $y$: $y = 11 - 2 \cdot 4 = 11 - 8 = 3$.
6. Check: $2 \cdot 4 + 3 = 11$ is true, $3 \cdot 4 - 2 \cdot 3 = 12 - 6 = 6$ is true.
7. Answer: $x = 4$, $y = 3$.

### Example 3 (harder)

On a meadow by a river a conservationist counts storks and roe deer. Altogether they have $14$ heads and $44$ legs. How many storks and how many deer are there?

**Podatki:** number of heads $14$, number of legs $44$; a stork has $2$ legs, a deer $4$

**Iščemo:** number of storks $x$ and number of deer $y$

:::formula
System: $x + y = 14$ (heads) and $2x + 4y = 44$ (legs). We multiply the first equation by $-2$ to get opposite coefficients of $x$.
:::

**Rešitev:**

1. Each animal has one head, so $x + y = 14$. The storks contribute $2x$ legs, the deer $4y$, so $2x + 4y = 44$.
2. We multiply the first equation by $-2$ (all terms): $-2x - 2y = -28$.
3. We add the equations, $x$ is eliminated: $2y = 16$, so $y = 8$.
4. Your turn: calculate $x$ as well and check with the legs.

:::premisli
How many storks are there? Do the legs really add up?
---
From $x + 8 = 14$ it follows that $x = 6$. Check: $2 \cdot 6 + 4 \cdot 8 = 12 + 32 = 44$ legs, which is correct. Answer: there are $6$ storks and $8$ deer on the meadow.
:::

## Pogoste napake

- **You multiply only part of the equation.** If you multiply the equation $5x - 4y = -3$ by $2$ and write $10x - 4y = -3$, you have multiplied only the first term. Reason: you forgot that we multiply *both sides* of the equation, so every term. Correct: $10x - 8y = -6$.
- **Wrong sign when subtracting equations.** When subtracting $(6x + 4y) - (5x - 4y)$ you often write $x + 0y$, but the correct result is $x + 8y$, because you subtract the negative term too. Reason: a minus in front of a bracket changes the sign of every term. So it is better to multiply by a negative number and **add** the equations.
- **You substitute into the same equation from which you expressed the unknown.** If you take $y = 2x - 1$ and substitute it back into the same equation, you get $0 = 0$ and learn nothing. Reason: the expression already contains all the information of the first equation. Correct: substitute the expressed unknown into the *other* equation.
- **You calculate only one unknown.** The solution of the system is a pair $(x, y)$. Once you have $x$, you must calculate $y$ as well and finally check that the pair satisfies *both* equations. Checking in only one equation is not enough.
- **You read the drawing only approximately.** With the graphical method you can mistake the point $(2.1, 2.9)$ for $(2, 3)$. Reason: we do not draw the lines perfectly accurately. So always substitute the solution you read off into both equations.

## Povzetek

**A system of two linear equations:**

$$a_1x + b_1y = c_1$$

$$a_2x + b_2y = c_2$$

- The **solution** is a pair $(x, y)$ that satisfies both equations.
- **Graphically**: each equation is a line, the solution is the intersection.
- **Substitution**: express one unknown, substitute into the other equation, solve, then calculate the other unknown.
- **Elimination**: multiply (all terms) to get $+k$ and $-k$ for the same unknown, add, solve, substitute back.

| Lines | Solution |
|:-:|:-:|
| intersect | one |
| are parallel | none |
| coincide | infinitely many |

- For parallel lines the calculation gives an impossible equality, e.g. $0 = 2$; for coinciding lines $0 = 0$.
- Always do a **check**: substitute the solution into both original equations.

## Ponovitev

**Formule**
- $\begin{cases} a_1x + b_1y = c_1 \\ a_2x + b_2y = c_2 \end{cases}$, the solution is the pair $(x, y)$ (learn by heart)
- substitution: express $y = \ldots$ and substitute into the other equation (learn by heart)
- opposite coefficients $k$ and $-k$: add the equations (learn by heart)
- $0 = 2$: no solution, the lines are parallel (learn by heart)
- $0 = 0$: infinitely many solutions, the lines coincide (learn by heart)

**Postopek**
1. Choose a method: substitution or elimination.
2. Multiply an equation (all terms) to get $k$ and $-k$.
3. Add the equations and solve the equation in one unknown.
4. Substitute back and calculate the other unknown.
5. Check in both original equations.

**Pazi na**
- Multiply every term: $5x - 4y = -3$ times $2$ is $10x - 8y = -6$.
- Subtracting changes the sign of all terms: it is better to multiply by a negative number and add.
- Substitute the expressed unknown into the other equation, not into the same one.

## Za maturo

### Task 1: short question, 3 marks, Paper 1 (no calculator)

Solve the system of equations $4x - 3y = 5$ and $2x + 5y = 9$.

**Rešitev:**

1. We multiply the second equation by $-2$: $-4x - 10y = -18$.
2. We add it to the first equation, $x$ is eliminated: $-13y = -13$, so $y = 1$.
3. We substitute into the first equation: $4x - 3 = 5$, so $4x = 8$ and $x = 2$.
4. Check: $4 \cdot 2 - 3 \cdot 1 = 5$ and $2 \cdot 2 + 5 \cdot 1 = 9$.
5. Answer: $(x, y) = (2, 1)$.

**Točkovanje:** 1 mark for an equation in one unknown ($-13y = -13$ or equivalent), 1 mark for $y = 1$, 1 mark for $x = 2$.

### Task 2: shorter structured question, 6 marks, Paper 2 (with a calculator)

At a school event $236$ tickets were sold. A student ticket cost $3.50\,\text{€}$ and an adult ticket $6.80\,\text{€}$. The total takings were $1103.20\,\text{€}$.

a) Let $x$ be the number of student tickets sold and $y$ the number of adult tickets. Write a system of equations that describes the data. (2 marks)
b) Solve the system and state how many tickets of each kind were sold. (2 marks)
c) What proportion of the takings came from adult tickets? Give the result as a percentage, rounded to one decimal place. (2 marks)

**Rešitev:**

1. a) Number of tickets: $x + y = 236$.
2. a) Takings: $3.5x + 6.8y = 1103.2$.
3. b) From the first equation $x = 236 - y$; we substitute into the second: $3.5(236 - y) + 6.8y = 1103.2$, so $826 + 3.3y = 1103.2$.
4. b) $3.3y = 277.2$, so $y = 84$ and $x = 236 - 84 = 152$.
5. b) Check: $3.5 \cdot 152 + 6.8 \cdot 84 = 532 + 571.2 = 1103.2$.
6. c) The adult tickets brought in $6.8 \cdot 84 = 571.20\,\text{€}$.
7. c) Proportion: $\dfrac{571.2}{1103.2} \approx 0.51777$, so about $51.8\,\%$.
8. Answer: $152$ student tickets and $84$ adult tickets were sold; the adult tickets brought in about $51.8\,\%$ of the takings.

**Točkovanje:** a) 1 mark for the equation for the number of tickets, 1 mark for the equation for the takings; b) 1 mark for an equation in one unknown (or an equivalent elimination step), 1 mark for $x = 152$ and $y = 84$; c) 1 mark for $571.20\,\text{€}$; 1 mark for $51.8\,\%$.

### Task 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

A system of equations with parameters $m$ and $p$ is given:

$$\begin{cases} 2x - y = 3 \\ mx + 2y = p \end{cases}$$

a) Solve the system for $m = 3$ and $p = 1$. (2 marks)
b) Show that the equation $(m + 4)x = p + 6$ follows from the system, and find for which values of $m$ the system has exactly one solution. (3 marks)
c) Let $m = -4$. For which value of $p$ does the system have infinitely many solutions? Write down all the solutions in this case. How many solutions does the system have for other values of $p$? (3 marks)
d) In the same coordinate system draw the lines given by the equations of the system for $m = -4$ and $p = 2$. Use the drawing to explain how many solutions the system has. (2 marks)

**Rešitev:**

1. a) For $m = 3$ and $p = 1$ the second equation is $3x + 2y = 1$. From the first equation we express $y = 2x - 3$ and substitute: $3x + 4x - 6 = 1$, so $7x = 7$ and $x = 1$.
2. a) $y = 2 \cdot 1 - 3 = -1$. Check: $3 \cdot 1 + 2 \cdot (-1) = 1$. The solution is $(1, -1)$.
3. b) We multiply the first equation by $2$: $4x - 2y = 6$. We add it to the second equation, $y$ is eliminated: $(m + 4)x = p + 6$.
4. b) If $m + 4 \ne 0$, then $x = \dfrac{p + 6}{m + 4}$ is uniquely determined, and from the first equation so is $y = 2x - 3$. The system has exactly one solution for every $m \ne -4$ (for any $p$).
5. b) Geometrically: the first line has gradient $2$, the second $-\dfrac{m}{2}$; these differ exactly when $m \ne -4$, and then the lines intersect.
6. c) For $m = -4$ we get $0 \cdot x = p + 6$. This equation holds for every $x$ exactly when $p = -6$.
7. c) For $p = -6$ the second equation is $-4x + 2y = -6$, which is $-2$ times the first; the equations describe the same line. The solutions are all pairs $(t, 2t - 3)$, where $t$ is any real number.
8. c) For $m = -4$ and $p \ne -6$ we get the contradiction $0 = p + 6 \ne 0$, so the system has no solution.
9. d) The lines are $y = 2x - 3$ (through the points $(0, -3)$ and $(2, 1)$) and, from $-4x + 2y = 2$, the line $y = 2x + 1$ (through the points $(0, 1)$ and $(1, 3)$).
10. d) Both have gradient $2$, but they cross the $y$-axis at different points, so they are parallel and distinct. They have no point in common, so the system has no solution.
11. Answer: a) $(1, -1)$; b) exactly one solution for $m \ne -4$; c) for $p = -6$ infinitely many solutions $(t, 2t - 3)$, $t \in \mathbb{R}$, for $p \ne -6$ none; d) parallel lines, the system has no solution.

**Točkovanje:** a) 1 mark for $x = 1$, 1 mark for $y = -1$; b) 1 mark for deriving the equation $(m + 4)x = p + 6$, 1 mark for explaining that for $m + 4 \ne 0$ there is one solution, 1 mark for the answer $m \ne -4$; c) 1 mark for $p = -6$, 1 mark for writing the solutions $(t, 2t - 3)$, 1 mark for finding that for $p \ne -6$ there is no solution; d) 1 mark for correctly drawn lines, 1 mark for the conclusion that the lines are parallel and the system has no solution.

### Oral question 1

:::premisli
How many solutions can a system of two linear equations in two unknowns have? Explain using the positions of the lines.
---
Every linear equation in two unknowns in which the coefficients of the unknowns are not both $0$ determines a line in the plane, and a solution of the system is a point common to both lines. If the lines intersect, the system has exactly one solution, which is the intersection. If the lines are parallel and distinct, the system has no solution, and in the calculation we get a contradiction, for example $0 = 2$. If the lines coincide, the system has infinitely many solutions, and in the calculation we get the equality $0 = 0$.
:::

### Oral question 2

:::premisli
Explain why the solution set of a system does not change if we replace one equation with the sum of both equations.
---
We replace the second equation with the sum of both and keep the first. Let the pair $(x, y)$ satisfy both original equations; for this pair both equations are true equalities of numbers. If we add the left-hand sides and the right-hand sides of the equalities, we again get an equality, so the pair also satisfies the sum of the equations and is a solution of the new system. Conversely: if a pair satisfies the first equation and the sum, it also satisfies the difference between the sum and the first equation, and that is the second equation. The old and the new system therefore have the same solution set; the elimination method is based on this.
:::

### Oral question 3

:::premisli
Describe the substitution method for solving a system of two linear equations and say when it is suitable.
---
From one equation we express one unknown, preferably one with coefficient $1$ or $-1$. We substitute the expression into the other equation to get an equation in one unknown, and solve it. We substitute the value obtained into the expression for the other unknown and calculate it. Finally we check in both original equations. The method is suitable mainly when an unknown is already isolated in one of the equations or has coefficient $1$ or $-1$.
:::

## Drugače: Kot zgodba

After a long hike to Velika planina, Tina stops at a mountain hut. At the table by the window she ordered two croissants and one coffee for $5\,\text{€}$, and her friend one croissant and two coffees for $5.50\,\text{€}$. They cannot see an itemised bill, but Tina wants to know how much a croissant costs and how much a coffee costs.

Tina thinks without letters. “If my friend had ordered twice as much, he would have two croissants and four coffees for $11\,\text{€}$.” She compares this with her own order: two croissants and one coffee for $5\,\text{€}$. The number of croissants is the same, but the doubled order has three more coffees. The orders differ by $11 - 5 = 6\,\text{€}$, so three coffees cost $6\,\text{€}$ and one coffee $2\,\text{€}$. Her two croissants then cost $5 - 2 = 3\,\text{€}$, and one croissant $1.50\,\text{€}$.

This is exactly what you do with the elimination method: you “enlarge” an order (multiply an equation) and compare the two orders so that one quantity drops out. Check with the friend: $1.50 + 2 \cdot 2 = 5.50$ is true.

## Drugače: Korak za korakom s številkami

Solve the system $3x + 2y = 7$ and $5x - 4y = -3$ by elimination.

1. We choose to eliminate $y$: the coefficients are $2$ and $-4$. We multiply the first equation by $2$.
2. $2 \cdot (3x + 2y) = 2 \cdot 7$, so $6x + 4y = 14$. We do not change the second equation: $5x - 4y = -3$.
3. For $y$ we now have $+4y$ and $-4y$. We add the equations: $6x + 5x = 11x$, $4y - 4y = 0$, $14 + (-3) = 11$.
4. We get $11x = 11$, so $x = 1$.
5. We substitute into the first original equation: $3 \cdot 1 + 2y = 7$, so $2y = 4$ and $y = 2$.
6. Check in the first equation: $3 + 4 = 7$ is true. In the second: $5 \cdot 1 - 4 \cdot 2 = 5 - 8 = -3$ is true.
7. Answer: $(x, y) = (1, 2)$.

If you had chosen to eliminate $x$, you would have more work (you would have to multiply the first equation by $5$ and the second by $-3$). So always look at the coefficients and choose the unknown for which the multiplication is shortest.

## Preveri se

? Which picture corresponds to a system that has no solution?
- The lines intersect at one point.
~ The intersection is a common point, so it is a solution. Such a system has exactly one solution.
+ The lines are parallel and distinct.
- The lines coincide.
~ When the lines coincide, every point of the line is common, so there are infinitely many solutions.
> A solution is a point on both lines. Distinct parallel lines have no common point, and in the calculation you get a contradiction, e.g. $0 = 2$.

? We draw the lines $y = 2x$ and $y = -x + 10$. Approximately where is the intersection?
- near $(7, 3)$
~ The coordinates are swapped. On the first line $y$ is twice as large as $x$.
- near $(10, 0)$
~ This is the zero of the second line. At $x = 10$ the first line is not at height $0$, but at $20$.
+ near $(3, 7)$
> From $2x = -x + 10$ it follows that $x = \dfrac{10}{3} \approx 3.3$ and $y \approx 6.7$. The intersection has non-integer coordinates, so we only estimate it from the drawing.

? In the elimination method, why do we add the equations only once they have opposite coefficients of the same unknown?
- Because otherwise the sum of the equations is no longer a correct equation.
~ The sum of two equations is always correct, but both unknowns remain in it.
+ Because then this unknown cancels when we add, leaving an equation in one unknown.
- Because all the coefficients in the two equations must be equal.
~ Equal coefficients are not needed. It only matters that they are opposite for one unknown, e.g. $+3y$ and $-3y$.
> For $+3y$ and $-3y$ the sum is $0 \cdot y$, so only the other unknown remains. You already know how to solve such an equation.

? (no calculator) The pair $(2, -1)$ is the solution of the system $x + y = 1$ and $3x + by = 8$. What is $b$?
= -2 | 0
~ 2 | Instead of $y = -1$ you substituted $y = 1$: $6 + b = 8$. Watch the sign.
~ -14 | You moved the number $6$ to the other side without changing its sign: $-b = 8 + 6$.
> We substitute $x = 2$ and $y = -1$: $3 \cdot 2 + b \cdot (-1) = 8$, so $6 - b = 8$ and $b = -2$. The first equation is satisfied: $2 + (-1) = 1$.

? (no calculator) On two rainy days a total of $30\,\text{mm}$ of rain fell, on the second day $8\,\text{mm}$ more than on the first. How much fell on the first day?
= 11 mm | 0
~ 19 | That is the amount on the second day. The question asks about the first.
~ 22 | You subtracted $8$ from $30$ and got $2x = 22$, but then forgot to divide by $2$.
~ 15 | You split the total in half, as if the same amount had fallen on both days.
> The system is $x + y = 30$ and $y - x = 8$. We add: $2y = 38$, $y = 19$, then $x = 30 - 19 = 11$. Check: $19 - 11 = 8$ is true.

:::simboli
x, y | unknowns (in Example 3 the numbers of storks and deer) | | |
a_1, b_1, a_2, b_2 | coefficients of the unknowns | | |
c_1, c_2 | right-hand sides of the equations | | |
a, b | coefficients of $x$ and $y$ in the form $ax + by = c$ | | |
c | right-hand side in the form $ax + by = c$ | | |
k_1, k_2 | gradients of the lines in the simulation | | |
n_1, n_2 | y-intercepts of the lines in the simulation | | |
m, p | parameters of the system (real numbers) | | |
t | any real number in the expression for infinitely many solutions | | |
:::

<<RACUN
resi: 4*x-3*y=5, 2*x+5*y=9 | x, y | x=2, y=1
resi: x+y=236, 3.5*x+6.8*y=1103.2 | x, y | x=152, y=84
vrednost: 3.5*236 | 826
vrednost: 6.8*84 | 571.2
vrednost: 571.2/1103.2*100 | 51.78
resi: 2*x-y=3, 3*x+2*y=1 | x, y | x=1, y=-1
enako: 2*(2*x-y)+(m*x+2*y) | (m+4)*x
resi: -m/2=2 | m | -4
enako: 2*t-(2*t-3) | 3
enako: -4*t+2*(2*t-3) | -6
resi: 2*x-y=3, -4*x+2*y=2 | x, y | none
resi: -4*x+2*y=2 | y | 2*x+1
>>
