---
izvirnik: 9c30dbf8b237
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

*(Higher Level) The Matura tests Gaussian elimination and systems of linear inequalities only at the Higher Level.*

Scene one: after a basketball game the coach reads out the statistics. The team scored $30$ baskets and $58$ points in all. There were twice as many two-point baskets as successful free throws. How many three-pointers were there?

Scene two: the same coach is putting together a weekly plan. She has at most $10$ hours in total. There must be more running than strength training, and at least $2$ hours of strength training. How many hours of each can she plan?

At first sight these are two different questions. In fact they have the same core: **several conditions must hold at the same time**. For the game the conditions are equations and there is a single answer. For the plan the conditions are inequalities and the answers fill a whole piece of the plane. You will learn both tools here.

## Razlaga

**1. One system from start to finish.** Let $x$ be the number of three-pointers, $y$ the number of two-point baskets and $z$ the number of free throws. From the statistics we write:

$$\begin{cases} x + y + z = 30 & (1)\\ 3x + 2y + z = 58 & (2)\\ y - 2z = 0 & (3) \end{cases}$$

We remove the unknowns one by one.

- We remove $x$ from (2): we subtract three times (1) from it. We get $-y - 2z = -32$, and after multiplying by $-1$, $y + 2z = 32$. This is the new (2).
- Equation (3) already has no $x$. We also remove $y$: we subtract the new (2) from (3). We get $-4z = -32$.

The system now has a **triangular form**: the last equation has one unknown, the second-to-last two, the first three. In the array of coefficients there are only zeros below the diagonal:

| $x$ | $y$ | $z$ | right-hand side |
|---|---|---|---|
| $1$ | $1$ | $1$ | $30$ |
| $0$ | $1$ | $2$ | $32$ |
| $0$ | $0$ | $-4$ | $-32$ |

Now we go from the bottom up (**back substitution**): $z = 8$, then $y = 32 - 2 \cdot 8 = 16$, then $x = 30 - 16 - 8 = 6$. Check in the original equations: $6 + 16 + 8 = 30$, $3 \cdot 6 + 2 \cdot 16 + 8 = 58$, $16 - 2 \cdot 8 = 0$. The team made $6$ three-pointers.

**2. Gaussian elimination.** We generalise what we did to any system of three linear equations in three unknowns:

1. Put an equation that contains $x$ in first place (it is easiest with coefficient $1$ or $-1$).
2. Use the first equation to remove $x$ from the second and third.
3. Use the new second equation to remove $y$ from the third.
4. Calculate $z$ from the last equation, then substitute upwards.
5. Check in the **original** equations.

The allowed steps are: changing the order of the equations, multiplying a whole equation by a number other than $0$, and adding a multiple of one equation to another. These are **equivalent transformations**: the set of solutions stays the same.

:::premisli
Suppose that in the third step $y$ and $z$ disappear at the same time and you are left with $0 = 7$. What does this say about the system?
---
The system has no solution. No triple $(x, y, z)$ makes $0$ equal to $7$, and equivalent transformations do not lose solutions. You saw the same with two parallel lines ($0 = 2$).
:::

**3. When the last unknown disappears.** Take the system

$$\begin{cases} x + y + z = 3\\ x + 2y + 3z = 5\\ 2x + 3y + 4z = 9 \end{cases}$$

We subtract the first from the second, and twice the first from the third: we get $y + 2z = 2$ and $y + 2z = 3$. The difference of these two is $0 = 1$, which is not true. **The system has no solution.**

If the right-hand side of the third equation were $8$ instead of $9$, we would get $y + 2z = 2$ twice and at the end $0 = 0$. This row is always true, so it determines nothing. **There are infinitely many solutions.** We choose one unknown freely, $z = t$, and express the other two: $y = 2 - 2t$, $x = 3 - y - z = 1 + t$. For $t = 0$ we get $(1, 2, 0)$, and for $t = 1$ we get $(2, 0, 1)$; both triples pass the check.

**4. A system of inequalities in one unknown.** We solve each inequality separately. The solution of the system is the numbers that satisfy **all** the inequalities, that is, the **intersection** of the intervals. For $x \ge -1$ and $x < 3$ this is $[-1, 3)$:

:::risba premica
opis: Number line from −3 to 5. The interval from −1 to 3 is marked in bold. At −1 there is a filled dot (−1 is a solution), at 3 an open dot (3 is not a solution).
od: -3
do: 5
interval: -1 .. 3 | intersection
točka: -1 | | modra
točka: 3 | | prazna
:::

If the intervals do not overlap, the system has no solution.

In the simulation below (“Solutions of inequalities as intervals”) choose ∩ and set the interval A from $-1$ to $3$ (left endpoint included, right one not). Then slowly move the slider “B from” to the right and watch at which value the intersection becomes the empty set. Why does this happen already at $3$? ($3$ does not belong to $A$, because the right endpoint is not included.)

**5. An inequality in two unknowns.** The line $y = 2$ divides the plane into two parts. The points with $y > 2$ are above it, the points with $y < 2$ below it. Each part is called a **half-plane**, and the line is its **boundary**. In general: the solution of the inequality $ax + by < c$ ($a$ and $b$ are not both $0$) is the half-plane bounded by the line $ax + by = c$.

Which half-plane we take is decided by a **test point** that is not on the line, preferably $(0, 0)$. If it satisfies the inequality, the solution is the half-plane with this point, otherwise the other one. We draw the boundary as a **solid** line for $\le$ or $\ge$ (points on the boundary are solutions), and as a **dashed** line for $<$ or $>$ (they are not solutions).

:::premisli
Does the point $(0, 0)$ lie in the half-plane $2x + 3y > 6$? What do you conclude from this about the solution?
---
It does not: $0 > 6$ is not true. The solution is the half-plane that does not contain the origin, that is, the one above the line $2x + 3y = 6$. The boundary is dashed, because the inequality is strict.
:::

**6. A system of inequalities in two unknowns.** Each inequality gives a half-plane. The solution of the system is their **intersection**: the region that is shaded in all of them at once. Often it is a triangle or another polygon. At the end we choose a point in the interior and substitute it into all the inequalities; this is the check.

## Rešeni primeri

### Example 1 (easier): a system of inequalities in one unknown

Solve the system of inequalities $3x - 2 \le 10$ and $5 - 2x < 9$ and draw the solution on a number line.

**Podatki:** inequalities $3x - 2 \le 10$ and $5 - 2x < 9$
**Iščemo:** the set of all $x$ that satisfy both

:::formula
The solution of the system is the intersection of the solutions of the individual inequalities. When dividing by a negative number, the sign reverses.
:::

**Rešitev:**

1. The first: $3x \le 12$, so $x \le 4$ (we divide by the positive $3$, the sign stays).
2. The second: $-2x < 4$. We divide by $-2$, so the sign reverses: $x > -2$.
3. Intersection: the numbers greater than $-2$ and at the same time at most $4$.

:::risba premica
opis: Number line from −4 to 6. The interval from −2 to 4 is marked in bold. At −2 there is an open dot, at 4 a filled dot.
od: -4
do: 6
interval: -2 .. 4 | solution
točka: -2 | | prazna
točka: 4 | | modra
:::

4. Check with $x = 0$: $-2 \le 10$ and $5 < 9$, both are true.
5. Answer: the solution is the interval $(-2, 4]$.

### Example 2: Gaussian elimination

Solve the system using Gaussian elimination and check the result.

$$\begin{cases} x + y + z = 6 & (1)\\ 2x - y + z = 3 & (2)\\ x + 2y - z = 2 & (3) \end{cases}$$

**Podatki:** three linear equations with the unknowns $x$, $y$, $z$
**Iščemo:** the triple $(x, y, z)$

:::formula
Remove $x$ from (2) and (3), then $y$ from the third; substitute back from $z$ towards $x$.
:::

**Rešitev:**

1. (2) $- 2 \cdot$ (1): $-3y - z = -9$. In the first equation $x$ has coefficient $1$, so the subtraction is simple.
2. (3) $-$ (1): $y - 2z = -4$.
3. We swap the new equations so that the coefficient of $y$ is $1$: $y - 2z = -4$ and $-3y - z = -9$.
4. We add three times the first to the second: $-7z = -21$, so $z = 3$.
5. Back: $y = -4 + 2 \cdot 3 = 2$, $x = 6 - 2 - 3 = 1$.
6. Check: $1 + 2 + 3 = 6$, $2 \cdot 1 - 2 + 3 = 3$, $1 + 2 \cdot 2 - 3 = 2$.
7. Answer: the solution is $(x, y, z) = (1, 2, 3)$.

### Example 3 (harder): the coach's plan

The coach plans $x$ hours of running and $y$ hours of strength training per week. She has at most $10$ hours in total, there must be more running than strength training, and at least $2$ hours of strength training. Draw the region of all possible plans. Does a plan with $4$ hours of running and $4$ hours of strength training work? What is the largest whole number of hours of strength training she can plan?

**Podatki:** $x + y \le 10$, $y < x$, $y \ge 2$
**Iščemo:** the region of solutions, a check of the point $(4, 4)$ and the largest whole $y$

:::formula
Each inequality is a half-plane; the boundary is solid for $\le$, $\ge$ and dashed for $<$, $>$. The solution is the intersection.
:::

**Rešitev:**

1. Boundaries: $y = 2$ (solid), $y = x$ (dashed), $x + y = 10$ (solid).
2. Test points: $(0, 0)$ gives $0 \le 10$, so the region below the line $x + y = 10$. For $y < x$ we take $(1, 0)$: $0 < 1$, so below the line $y = x$. For $y \ge 2$ the region is above the line.
3. Vertices: $y = 2$ and $x + y = 10$ intersect at $(8, 2)$; $y = x$ and $x + y = 10$ at $(5, 5)$; $y = 2$ and $y = x$ at $(2, 2)$. The vertices on the dashed boundary are not solutions.

:::risba graf
opis: Coordinate system, x is hours of running from 0 to 10, y hours of strength training from 0 to 8. Solid line y = 2, solid line x + y = 10 and dashed line y = x. The region of solutions is a triangle with vertices (2, 2), (8, 2) and (5, 5); its side on the line y = x is dashed. The point T(5, 3) lies in the triangle, the point (4, 4) lies on the dashed boundary.
x: 0 .. 10 | 1 | x
y: 0 .. 8 | 1 | y
enako: da
f: 2 | modra
f: 10 - x | oranžna | 2 .. 10
f: x | rdeča črtkano | 0 .. 2
f: x | rdeča črtkano | 5 .. 8
lik: 2; 2 -> 8; 2 -> 5; 5 | zelena črtkano
črta: 2; 2 -> 8; 2 | modra
črta: 8; 2 -> 5; 5 | oranžna
točka: 5; 3 | T(5, 3) | desno
točka: 4; 4 | (4, 4) | levo
napis: 9; 1,5 | y = 2 | sredina | modra
napis: 3; 7,6 | x + y = 10 | desno | oranžna
napis: 7,2; 7,6 | y = x | levo | rdeča
:::

4. Check with $T(5, 3)$: $5 + 3 = 8 \le 10$, $3 < 5$, $3 \ge 2$. Everything is true, so the region is correct.
5. The plan $(4, 4)$: $4 < 4$ is not true, the point is on the dashed boundary. It does not work.
6. The largest $y$: at $y = 5$ we would need $x > 5$ and $x \le 5$, which is impossible. At $y = 4$, $x = 5$ and $x = 6$ work.
7. Answer: the region is the triangle in the drawing without the dashed side; the plan $(4, 4)$ does not work; the maximum is $4$ hours of strength training (for example with $5$ or $6$ hours of running).

### Example 4: your turn

Solve the system $x - y + z = 1$, $2x + y - z = 5$, $4x - y + z = 7$.

**Podatki:** three linear equations with the unknowns $x$, $y$, $z$
**Iščemo:** all solutions

:::formula
Gaussian elimination; a row $0 = c$ with $c \neq 0$ means that there is no solution; a row $0 = 0$ without such a row means infinitely many solutions.
:::

**Rešitev:**

1. The second minus twice the first: $3y - 3z = 3$, so $y - z = 1$.
2. The third minus four times the first: $3y - 3z = 3$, so again $y - z = 1$.
3. Subtract the new second equation from the new third, interpret the row you get and write down the solution:

:::premisli
What do you get and what is the solution?
---
You get $0 = 0$, so there are infinitely many solutions. We choose $z = t$: $y = 1 + t$ and $x = 1 + y - z = 2$. The solutions are $(2, 1 + t, t)$ for every real $t$; for example $(2, 1, 0)$ and $(2, 2, 1)$. Check with $(2, 1, 0)$: $2 - 1 + 0 = 1$, $4 + 1 - 0 = 5$, $8 - 1 + 0 = 7$.
:::

## Pogoste napake

- **The right-hand side is forgotten.** In (2) $- 3 \cdot$ (1) someone multiplies only the left-hand side by $3$. An equation is a whole: three times the first is $3x + 3y + 3z = 90$, and we subtract everything, including $90$.
- **Eliminating with the wrong equation.** When $x$ has already been removed from the second and third, someone removes $y$ from the third using the first equation. This brings $x$ back. For the second round use the new second equation, which has no $x$.
- **“$0 = 0$ means that the solution is $0$.”** The row $0 = 0$ says nothing about the unknowns; if there is no row $0 = c$ with $c \neq 0$, it means infinitely many solutions. There is no solution when we get $0 = c$ where $c \neq 0$.
- **Union instead of intersection.** For $x > -2$ and $x \le 4$ the solution is not “all numbers”. The system requires both conditions at once, so we take the intersection $(-2, 4]$.
- **Guessing the half-plane, guessing the boundary.** In $2x - y > 4$ the sign $>$ does not mean “above the line” (express $y$ and the sign reverses). Always use a test point. The boundary for $<$ and $>$ is dashed, because its points are not solutions.

## Povzetek

**Gaussian elimination:**

- Use equivalent transformations to bring the system into **triangular form**: remove $x$ from the 2nd and 3rd equations, then $y$ from the 3rd.
- Then substitute back from $z$ to $x$ and check.
- A row $0 = c$ ($c \neq 0$): the system has **no solution**.
- A row $0 = 0$ (and no row $0 = c$ with $c \neq 0$): **infinitely many solutions**; we choose one unknown as the parameter $t$.

**Inequalities:**

- **System of inequalities in one unknown:** solve each one; the solution is the intersection of the intervals (number line).
- **Inequality in two unknowns:** the solution is a half-plane with the boundary $ax + by = c$ ($a$ and $b$ are not both $0$).
- You choose the side of the half-plane with a test point.
- We draw the boundary solid for $\le$, $\ge$ and dashed for $<$, $>$.
- **System of inequalities in two unknowns:** the solution is the intersection of the half-planes; check with a point in the interior.

## Ponovitev

**Formule**
- Triangular form: remove $x$ from the 2nd and 3rd equations, then $y$ from the 3rd (learn by heart)
- $0 = c$, $c \ne 0$: no solution; otherwise $0 = 0$: infinitely many solutions (learn by heart)
- System of inequalities: the solution is the intersection (learn by heart)
- $ax + by = c$ is the boundary; $\le$, $\ge$ solid, $<$, $>$ dashed (learn by heart)

**Postopek**
1. Use equivalent transformations to bring the system into triangular form.
2. Substitute back from $z$ to $x$ and check.
3. For inequalities in one unknown, solve each one and take the intersection of the intervals.
4. With two unknowns, draw the boundary and choose the side with a test point.
5. Check the intersection of the half-planes with a point in the interior.

**Pazi na**
- Multiply the whole equation, including the right-hand side.
- For the second round use the new second equation, which no longer has $x$.
- Do not guess the half-plane from the sign: always use a test point.

## Za maturo

### Question 1 (Higher Level): shorter structured question, 7 marks, Paper 1 (no calculator)

The following system of equations is given

$$\begin{cases} x + y + 2z = 6 & (1)\\ 2x - y + z = 9 & (2)\\ 3x + 2y - z = 5 & (3) \end{cases}$$

a) Solve the system using Gaussian elimination and check the result. (4 marks)
b) We replace the third equation with the equation $3x + 3z = 15$, and the first two stay. Show that the new system has infinitely many solutions, and write all the solutions using a parameter. (3 marks)

**Rešitev:**

1. a) (2) $- 2 \cdot$ (1): $-3y - 3z = -3$, so $y + z = 1$.
2. a) (3) $- 3 \cdot$ (1): $-y - 7z = -13$, so $y + 7z = 13$.
3. a) We subtract the first new equation from the second: $6z = 12$. The system has the triangular form $x + y + 2z = 6$, $y + z = 1$, $6z = 12$.
4. a) Back substitution: $z = 2$, $y = 1 - 2 = -1$, $x = 6 - (-1) - 2 \cdot 2 = 3$.
5. a) Check: $3 - 1 + 4 = 6$, $6 + 1 + 2 = 9$, $9 - 2 - 2 = 5$.
6. b) The first step stays the same: (2) $- 2 \cdot$ (1) gives $y + z = 1$.
7. b) The new third $- 3 \cdot$ (1): $3x + 3z - 3x - 3y - 6z = 15 - 18$, so $-3y - 3z = -3$, or again $y + z = 1$.
8. b) The difference of the two new equations is $0 = 0$, which is always true, so the system has infinitely many solutions.
9. b) We choose $z = t$: $y = 1 - t$ and $x = 6 - y - 2z = 6 - (1 - t) - 2t = 5 - t$.
10. b) Check in the new third equation: $3(5 - t) + 3t = 15$.
11. Answer: a) $(x, y, z) = (3, -1, 2)$; b) the solutions are $(5 - t, 1 - t, t)$ for every real $t$ (at $t = 2$ we get the triple from a).

**Točkovanje:** a) 1 mark for the equations $y + z = 1$ and $y + 7z = 13$ ($x$ removed), 1 mark for the triangular form or $6z = 12$, 1 mark for $z = 2$ and $y = -1$, 1 mark for $x = 3$; b) 1 mark for the repeated equation $y + z = 1$, 1 mark for the row $0 = 0$ and the conclusion that there are infinitely many solutions, 1 mark for writing the solutions $(5 - t, 1 - t, t)$.

### Question 2 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

For a charity stall, students prepare $x$ trays of pastries and $y$ trays of sandwiches. At most $9$ trays fit on the stall. A tray of pastries takes $2$ hours of work and a tray of sandwiches $1$ hour, and they have at most $14$ hours available. They must prepare at least $2$ trays of sandwiches, and more than zero trays of pastries.

a) Write a system of inequalities for $x$ and $y$ that describes these conditions. (2 marks)
b) In a coordinate system draw the region of solutions of the system. Mark which boundaries are solid and which are dashed. (3 marks)
c) Calculate the coordinates of the vertices of the region. Which vertices are not solutions of the system? (2 marks)
d) Can they prepare $5$ trays of pastries and $3$ trays of sandwiches? What is the largest number of trays of sandwiches they can prepare if they bake $4$ trays of pastries? (3 marks)

**Rešitev:**

1. a) Trays: $x + y \le 9$. Hours of work: $2x + y \le 14$.
2. a) Sandwiches: $y \ge 2$. Pastries: $x > 0$.
3. b) The boundaries are the lines $x + y = 9$ (through $(0, 9)$ and $(9, 0)$), $2x + y = 14$ (through $(7, 0)$ and $(6, 2)$), $y = 2$ and $x = 0$. The first three are solid (inequalities $\le$ and $\ge$), the boundary $x = 0$ is dashed (inequality $>$).
4. b) The test point $(0, 0)$ satisfies the inequalities $x + y \le 9$ and $2x + y \le 14$, so these are the half-planes below the lines. The inequality $y \ge 2$ is satisfied by the points above the line $y = 2$, and the inequality $x > 0$ by the points to the right of the $y$-axis.
5. b) The region of solutions is the intersection: a quadrilateral between the $y$-axis, the line $y = 2$ and the lines $2x + y = 14$ and $x + y = 9$.

:::risba graf
opis: Coordinate system, x is the number of trays of pastries from 0 to 10, y the number of trays of sandwiches from 0 to 10. Solid lines x + y = 9, 2x + y = 14 and y = 2. The region of solutions is a quadrilateral with vertices (0, 2), (6, 2), (5, 4) and (0, 9); its side on the y-axis is dashed, the other three are solid. The point (5, 3) lies in the quadrilateral.
x: 0 .. 10 | 1 | x
y: 0 .. 10 | 1 | y
enako: da
f: 9 - x | modra | 0 .. 9
f: 14 - 2*x | oranžna | 2 .. 7
f: 2 | rdeča
lik: 0; 2 -> 6; 2 -> 5; 4 -> 0; 9 | zelena črtkano
črta: 0; 2 -> 6; 2 | rdeča
črta: 6; 2 -> 5; 4 | oranžna
črta: 5; 4 -> 0; 9 | modra
črta: 0; 2 -> 0; 9 | zelena črtkano debelo
točka: 5; 3 | (5, 3) | levo
napis: 6,6; 3,4 | x + y = 9 | desno | modra
napis: 2,3; 9,6 | 2x + y = 14 | desno | oranžna
napis: 8,5; 2,5 | y = 2 | sredina | rdeča
:::

6. c) $x + y = 9$ and $2x + y = 14$: we subtract, $x = 5$, $y = 4$; vertex $(5, 4)$.
7. c) $2x + y = 14$ and $y = 2$ give $(6, 2)$; $y = 2$ and $x = 0$ give $(0, 2)$; $x + y = 9$ and $x = 0$ give $(0, 9)$.
8. c) The vertices $(0, 2)$ and $(0, 9)$ lie on the dashed boundary $x = 0$, so they are not solutions.
9. d) The point $(5, 3)$: $5 + 3 = 8 \le 9$, $10 + 3 = 13 \le 14$, $3 \ge 2$, $5 > 0$. Everything is true, so such a plan is possible.
10. d) At $x = 4$: $4 + y \le 9$ gives $y \le 5$, $8 + y \le 14$ gives $y \le 6$. Both hold at the same time for $y \le 5$; the condition $y \ge 2$ is met.
11. Answer: the vertices are $(0, 2)$, $(6, 2)$, $(5, 4)$ and $(0, 9)$, where $(0, 2)$ and $(0, 9)$ are not solutions; a plan with $5$ trays of pastries and $3$ trays of sandwiches is possible; with $4$ trays of pastries they can prepare at most $5$ trays of sandwiches.

**Točkovanje:** a) 1 mark for $x + y \le 9$ and $2x + y \le 14$, 1 mark for $y \ge 2$ and $x > 0$; b) 1 mark for correctly drawn boundaries with the correct type of line, 1 mark for correctly chosen half-planes, 1 mark for the marked intersection; c) 1 mark for the vertex $(5, 4)$, 1 mark for the other three vertices and the statement that $(0, 2)$ and $(0, 9)$ are not solutions; d) 1 mark for checking the point $(5, 3)$, 1 mark for the conditions $y \le 5$ and $y \le 6$, 1 mark for the answer $5$ trays.

### Oral question 1

:::premisli
(Higher Level) Describe Gaussian elimination for a system of three linear equations in three unknowns and list the allowed transformations.
---
We use equivalent transformations to bring the system into triangular form. With the first equation we remove $x$ from the second and third, then with the new second equation we remove $y$ from the third. From the last equation we calculate $z$, then by back substitution also $y$ and $x$. The allowed transformations are changing the order of the equations, multiplying an equation by a number other than $0$, and adding a multiple of one equation to another. These transformations do not change the set of solutions, and at the end we check in the original equations.
:::

### Oral question 2

:::premisli
(Higher Level) In Gaussian elimination, how do we recognise that a system has no solution or has infinitely many solutions? Explain geometrically as well.
---
If during the elimination we get a row $0 = c$ with $c \ne 0$, the system has no solution, because no triple satisfies this equality. If there is no contradictory row but we get a row $0 = 0$, this row adds no condition and the system has infinitely many solutions. We then choose one unknown as the parameter $t$ and express the other two in terms of it (if there are two such rows, there are two parameters). Geometrically, each equation in three unknowns determines a plane in space. Three planes can have one common point, no common point or a common line (if they coincide, even the whole plane), which corresponds to one solution, no solution and infinitely many solutions.
:::

### Oral question 3

:::premisli
(Higher Level) Explain how we solve a system of linear inequalities in two unknowns graphically, and justify the use of a test point.
---
Each inequality $ax + by < c$ in which $a$ and $b$ are not both $0$ has as its solution a half-plane bounded by the line $ax + by = c$. We draw the boundary solid for $\le$ or $\ge$ and dashed for $<$ or $>$, because the points on the boundary are solutions only for a non-strict inequality. We choose the side of the half-plane with a test point that is not on the line. The expression $ax + by - c$ has the same sign on the whole half-plane, since it could change sign only on the line. The solution of the system is the intersection of all the half-planes, which we check with a point in the interior.
:::

## Drugače: Z analogijo

Gaussian elimination is like going down a staircase and climbing back up. On the way down you leave one unknown behind on each step: the first equation has three, the second two, the third one. At the bottom the calculation is very simple. Then you go up, and to each step you bring what you already know.

A system of inequalities is like several sieves in a row at the entrance to a hall. The first sieve lets through only those with a ticket, the second only those with the right year of birth, the third only club members. In the hall there are only those who passed **all** the sieves. This is the intersection.

## Drugače: Bolj natančno

Why does Gaussian elimination not lose or add solutions? If a triple satisfies equations (1) and (2), it also satisfies (2) $- k \cdot$ (1). Conversely: from (1) and the new (2) we get back the old (2) $=$ new (2) $+ k \cdot$ (1). So the old and the new system have the same set of solutions.

Geometrically, each linear equation in three unknowns describes a plane in space. The solution of the system is a common point of the three planes. The planes can intersect at one point (one solution), have no common point (a row $0 = c$) or have a common line (a row $0 = 0$, solutions with one parameter); if all three coincide, the whole plane is common (two parameters).

The test point works because the expression $ax + by - c$ has the same sign on the whole half-plane. To change sign it would have to reach $0$ on the way, and that happens only on the line.

## Preveri se

? Which system is already in triangular form?
- $x + y + z = 4$, $2x + y = 3$, $x - z = 1$
~ Every equation still has $x$, so the last one does not contain just one unknown.
+ $x + y + z = 4$, $y - z = 1$, $2z = 6$
- $x = 1$, $x + y = 3$, $x + y + z = 6$
~ This system can be solved quickly too, but the form is reversed: Gaussian elimination ends with only $z$ in the last equation.
- $x + y = 4$, $y + z = 1$, $x + z = 6$
~ Every equation has two unknowns and none has only $z$; this is not yet triangular form.
> In triangular form the last equation has one unknown, the second-to-last two, the first three. From $2z = 6$ it follows at once that $z = 3$.

? Put the steps of Gaussian elimination in order.
1. Put an equation with $x$ in first place, preferably with coefficient $1$.
2. Use the first equation to remove $x$ from the second and third.
3. Use the new second equation to remove $y$ from the third.
4. Calculate $z$ from the last equation and substitute upwards.
5. Check in the original equations.
> First the triangular form, then back substitution from $z$ to $x$, and at the end the check.

? The drawing shows the region of solutions of the system $y \ge 1$, $y < x$, $x \le 5$. What happens if we replace the inequality $y < x$ with $y \le x$?
:::risba graf
opis: Coordinate system from 0 to 6 on both axes. Solid line y = 1, solid vertical line x = 5 and dashed line y = x. The region of solutions is a triangle with vertices (1, 1), (5, 1) and (5, 5); the side on the line y = x is dashed. The point (3, 3) lies on the dashed side.
x: 0 .. 6 | 1 | x
y: 0 .. 6 | 1 | y
enako: da
f: 1 | modra
črta: 5; 0 -> 5; 6 | oranžna
f: x | rdeča črtkano | 0 .. 1
f: x | rdeča črtkano | 5 .. 6
lik: 1; 1 -> 5; 1 -> 5; 5 | zelena črtkano
črta: 1; 1 -> 5; 1 | modra
črta: 5; 1 -> 5; 5 | oranžna
točka: 3; 3 | (3, 3) | levo
napis: 5,5; 1,5 | y = 1 | sredina | modra
napis: 5; 0,5 | x = 5 | levo | oranžna
napis: 2; 3,5 | y = x | levo | rdeča
:::
- The region moves to the other side of the line $y = x$.
~ The side is determined by the direction of the inequality (“less than”), and this stays the same; the equals sign affects only the boundary. The test point $(3, 1)$ satisfies both.
+ The triangle stays the same, the dashed side becomes solid and the points on it, e.g. $(3, 3)$, become solutions.
- Nothing changes, because boundary points are not important.
~ They are important: for $\le$ the point $(3, 3)$ is a solution, for $<$ it is not.
- The solution becomes the whole half-plane $y \le x$.
~ The other two conditions still hold; the solution is the intersection of all three.
> For $\le$ the points on the line $y = x$ are solutions, so we draw the boundary solid. The side of the half-plane stays the same.

? (no calculator) Solve the system $x + y + z = 4$, $x + 2y + 3z = 9$, $x - y + 2z = 4$. What is $z$?
= 2 | 0
~ 3.6 | In the second minus the first you subtracted only the left-hand sides; on the right we have $9 - 4 = 5$.
~ 2.8 | In the third minus the first you forgot to subtract the right-hand sides; on the right we have $4 - 4 = 0$.
~ 1 | This is $x$ (or $y$). The question asks for $z$.
> The second minus the first: $y + 2z = 5$. The third minus the first: $-2y + z = 0$. We add twice the new second to the new third: $5z = 10$, $z = 2$; then $y = 1$, $x = 1$.

? How many integers solve the system $2x + 1 > -5$ and $4 - x \ge 1$?
= 6 | 0
~ 7 | You also count $-3$, but with $x > -3$ it is not a solution.
~ 5 | You left out $3$, but with $x \le 3$ it is a solution.
> $2x > -6$ gives $x > -3$; $-x \ge -3$ gives $x \le 3$ (the sign reverses). The intersection is $(-3, 3]$: the integers $-2, -1, 0, 1, 2, 3$, so $6$.

:::simboli
x | first unknown (for the game the number of three-pointers, in the plan the hours of running) | |
y | second unknown (for the game two-point baskets, in the plan the hours of strength training) | |
z | third unknown (for the game free throws) | |
t | parameter (a freely chosen real number) | | | when there are infinitely many solutions
a, b | coefficients of $x$ and $y$ in the inequality | |
c | right-hand side of the inequality | |
:::

<<RACUN
resi: x+y+z=30, 3*x+2*y+z=58, y-2*z=0 | x, y, z | x=6, y=16, z=8
resi: x+y+z=3, x+2*y+3*z=5, 2*x+3*y+4*z=9 | x, y, z | none
enako: 2*(1+t)+3*(2-2*t)+4*t | 8
neenacba: 3*x-2<=10 | x | (-oo, 4]
neenacba: 5-2*x<9 | x | (-2, oo)
resi: x+y+z=6, 2*x-y+z=3, x+2*y-z=2 | x, y, z | x=1, y=2, z=3
resi: y=2, x+y=10 | x, y | x=8, y=2
resi: y=x, x+y=10 | x, y | x=5, y=5
enako: 2-(1+t)+t | 1
enako: 2*2+(1+t)-t | 5
enako: 4*2-(1+t)+t | 7
resi: x+y+z=4, x+2*y+3*z=9, x-y+2*z=4 | x, y, z | x=1, y=1, z=2
neenacba: 2*x+1>-5 | x | (-3, oo)
neenacba: 4-x>=1 | x | (-oo, 3]
resi: x+y+2*z=6, 2*x-y+z=9, 3*x+2*y-z=5 | x, y, z | x=3, y=-1, z=2
resi: y+z=1, y+7*z=13 | y, z | y=-1, z=2
enako: (5-t)+(1-t)+2*t | 6
enako: 2*(5-t)-(1-t)+t | 9
enako: 3*(5-t)+3*t | 15
resi: x+y=9, 2*x+y=14 | x, y | x=5, y=4
resi: 2*x+y=14, y=2 | x, y | x=6, y=2
neenacba: 4+y<=9 | y | (-oo, 5]
neenacba: 8+y<=14 | y | (-oo, 6]
>>
