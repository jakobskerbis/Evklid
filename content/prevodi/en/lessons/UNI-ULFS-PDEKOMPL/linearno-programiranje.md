---
izvirnik: f7294e128d46
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

For a charity stall at the faculty you are baking trays of pizza and trays of apple pie. You have $6\,\mathrm{kg}$ of flour and the oven for $10$ hours. A tray of pizza uses $1\,\mathrm{kg}$ of flour and $2$ hours of the oven and brings in €$5$ of profit. A tray of pie uses $1\,\mathrm{kg}$ of flour and $1$ hour of the oven and brings in €$3$. How much of each do you bake?

The first reflex: pizza brings in more, so only pizza. The oven allows $5$ trays, that is €$25$. Only pies: there is flour for $6$ trays, that is €$18$. But a mixture of $4$ pizzas and $2$ pies uses all the flour and all the oven time and brings in €$26$. The winner is a mixture that no one would choose at first glance.

With two products you can guess. With thirty dishes, twenty ingredients and three shifts of cooks you no longer can. Linear programming solves this systematically. In constrained optimisation you looked for an extremum with equations by means of Lagrange multipliers. Here the constraints are **inequalities** and the function is linear, so its gradient has the same direction everywhere and is nowhere equal to zero. The optimum must therefore lie on the boundary.

## Razlaga

**1. The model.** The variables are $x$ (trays of pizza) and $y$ (trays of pie). We want the largest profit; this is the **objective function**
$$z = 5x + 3y \to \max.$$
Constraints:
$$x + y \le 6 \ \ \text{(flour)}, \qquad 2x + y \le 10 \ \ \text{(oven)}, \qquad x, y \ge 0.$$
A **linear program** is the search for the largest or smallest value of a linear function subject to linear inequalities or equations. Products of variables and powers are not allowed.

*Hiter preizkus:* is the condition $xy \le 8$ allowed? (No, $xy$ is not linear.)

**2. The feasible region.** Each inequality determines a half-plane. The intersection of all of them is the **feasible region**, here a convex quadrilateral. Its vertices are the intersections of the boundary lines:

| vertex | where | $z$ |
|---|---|---|
| $(0, 0)$ | origin | $0$ |
| $(5, 0)$ | oven and $y = 0$ | $25$ |
| $(4, 2)$ | flour and oven | $26$ |
| $(0, 6)$ | flour and $x = 0$ | $18$ |

*Hiter preizkus:* is the point $(5, 1)$ feasible? (No: $2 \cdot 5 + 1 = 11$, and the oven has only $10$ hours.)

**3. Graphical solution.** The sets $5x + 3y = c$ are parallel lines, **level lines**. As $c$ increases, they move in the direction of the gradient $(5, 3)$, to the right and upwards. We are looking for the last level line that still touches the region. For a convex polygon this contact is always at a vertex, or along a whole edge if the level line is parallel to the edge. Here it is $(4, 2)$ with $z = 26$.

:::premisli
The profit on a pie rises from €$3$ to €$5$, while pizza stays at €$5$. Where will the optimum be now? Predict before you calculate.
---
The level lines $5x + 5y = c$ are parallel to the flour edge $x + y = 6$. The whole edge from $(4, 2)$ to $(0, 6)$ is optimal, with $z = 30$ everywhere. The optimum is no longer unique, but the vertices are still among the optimal points.
:::

**4. The simplex method.** With more than three variables drawing is out of the question. The simplex method imitates the picture algebraically: it starts at a vertex and walks along edges to a neighbouring vertex with a larger $z$, until there is no better neighbour.

We turn the inequalities into equations with **slack variables** (how much flour or time is left):
$$s_1 = 6 - x - y, \qquad s_2 = 10 - 2x - y, \qquad s_1, s_2 \ge 0.$$
The variables on the left are **basic**, those on the right are **non-basic** and equal $0$ at the current vertex. We start at $(0, 0)$: $s_1 = 6$, $s_2 = 10$, $z = 0$. This form is called a dictionary. A simplex tableau contains the same coefficients, only arranged in rows.

A step of the method has two rules:

- **entering**: in the $z$ row choose a non-basic variable with a positive coefficient (usually the largest); increasing it increases $z$;
- **leaving**: increase it until some basic variable falls to $0$. The **smallest quotient** decides: for each basic variable divide its constant term by the coefficient with which the entering variable reduces it.

When all the non-basic variables in the $z$ row have a coefficient $\le 0$, we are at the optimum.

*Hiter preizkus:* why the smallest quotient? (With a larger one some basic variable would become negative and we would leave the feasible region.)

**5. Duality.** A pastry shop would like to buy all your flour and oven time. It offers a price $u$ for a kilogram of flour and $v$ for an hour of the oven. You sell only if the resources for each product bring in at least as much as the product itself:
$$u + 2v \ge 5 \ \ \text{(pizza)}, \qquad u + v \ge 3 \ \ \text{(pie)}, \qquad u, v \ge 0.$$
The pastry shop pays as little as possible: $w = 6u + 10v \to \min$. This is the **dual problem**. Max becomes min, $\le$ becomes $\ge$, the right-hand sides and the coefficients of the function swap roles, and the constraint matrix is transposed.

For every feasible pair $z \le w$ (**weak duality**). At the optimum they are equal (**strong duality**). The optimal $u$ and $v$ are the **shadow prices**: by how much the largest profit increases if you get one more unit of a resource. This is exactly the role of a Lagrange multiplier.

:::premisli
If you had $100\,\mathrm{kg}$ of flour and still $10$ hours of the oven, would the shadow price of flour still be positive?
---
No. The oven would allow at most $5$ pizzas or $10$ pies, and you would use at most $10\,\mathrm{kg}$ of flour. Some would remain unused, so an extra kilogram brings in nothing: $u = 0$. The shadow price is positive only for a resource that you use up completely.
:::

*Hiter preizkus:* how many dual constraints does a problem with $30$ dishes have? (Thirty, one for each primal variable.)

## Rešeni primeri

### Example 1 (easier): the cheapest snack for the ski slope

For a day on the ski slope you buy oat flakes and yoghurt. A portion of oat flakes has $4\,\mathrm{g}$ of protein and $200\,\mathrm{kcal}$ and costs €$0.50$. A portion of yoghurt has $12\,\mathrm{g}$ of protein and $100\,\mathrm{kcal}$ and costs €$1$. You need at least $36\,\mathrm{g}$ of protein and at least $800\,\mathrm{kcal}$. How much of each do you buy to pay the least?

**Podatki:** oat flakes ($4\,\mathrm{g}$; $200\,\mathrm{kcal}$; €$0.50$), yoghurt ($12\,\mathrm{g}$; $100\,\mathrm{kcal}$; €$1$), requirement ($\ge 36\,\mathrm{g}$; $\ge 800\,\mathrm{kcal}$)
**Iščemo:** the number of portions $x$ (oat flakes), $y$ (yoghurt) and the lowest price $c$

:::formula
$c = 0.5x + y \to \min$ subject to $4x + 12y \ge 36$, $200x + 100y \ge 800$, $x, y \ge 0$; the optimum is at a vertex
:::

**Rešitev:**

1. We simplify the constraints (dividing by $4$ and $100$): $x + 3y \ge 9$ and $2x + y \ge 8$.
2. Everything above both lines is feasible. The region is unbounded, but for $x, y \ge 0$ the price is bounded below by $0$, so a minimum exists.
3. The vertices: $(0, 8)$ on the $y$-axis, $(9, 0)$ on the $x$-axis and the intersection of the lines.
4. The intersection: from $x = 9 - 3y$ it follows that $18 - 6y + y = 8$, so $y = 2$ and $x = 3$.
5. The prices at the vertices: $(0, 8)$ gives €$8$, $(9, 0)$ gives $0.5 \cdot 9 = 4.5$ euros, $(3, 2)$ gives $0.5 \cdot 3 + 2 = 3.5$ euros.
6. Check: $4 \cdot 3 + 12 \cdot 2 = 36$ and $200 \cdot 3 + 100 \cdot 2 = 800$, both requirements are met exactly.
7. Answer: you buy $3$ portions of oat flakes and $2$ of yoghurt for €$3.50$.

### Example 2: the simplex method for the stall

Solve the stall problem with the simplex method: $z = 5x + 3y \to \max$ subject to $x + y \le 6$ (flour in kg), $2x + y \le 10$ (oven in hours), $x, y \ge 0$.

**Podatki:** profit on pizza €$5$, on pie €$3$; flour $6\,\mathrm{kg}$, oven $10$ hours; pizza uses $1\,\mathrm{kg}$ and $2$ hours, pie $1\,\mathrm{kg}$ and $1$ hour
**Iščemo:** the optimal $x$, $y$ and the largest $z$

:::formula
Dictionary: $s_1 = 6 - x - y$, $s_2 = 10 - 2x - y$, $z = 5x + 3y$. A variable with a positive coefficient in $z$ enters; the one with the smallest quotient leaves.
:::

**Rešitev:**

1. $x$ enters (coefficient $5$). The limits: $s_1 \ge 0$ gives $x \le 6$, $s_2 \ge 0$ gives $x \le 5$. The smaller is $5$, so $s_2$ leaves.
2. From the equation for $s_2$: $x = 5 - \tfrac12 y - \tfrac12 s_2$.
3. We substitute: $s_1 = 1 - \tfrac12 y + \tfrac12 s_2$ and $z = 25 + \tfrac12 y - \tfrac52 s_2$. We are at the vertex $(5, 0)$ with $z = 25$.
4. The coefficient of $y$ is still positive, so $y$ enters. The limits: $s_1$ gives $y \le 2$, $x$ gives $y \le 10$. $s_1$ leaves.
5. From $s_1$: $y = 2 - 2s_1 + s_2$; then $x = 4 + s_1 - s_2$.
6. The $z$ row: $z = 25 + \tfrac12(2 - 2s_1 + s_2) - \tfrac52 s_2 = 26 - s_1 - 2s_2$.
7. Both coefficients are negative: optimum. The non-basic $s_1 = s_2 = 0$ give $x = 4$, $y = 2$.
8. Answer: you bake $4$ trays of pizza and $2$ trays of pie for €$26$ of profit. The method went along the edges $(0, 0) \to (5, 0) \to (4, 2)$.

### Example 3 (harder): is it worth buying?

A neighbour offers an extra kilogram of flour for €$1.50$ or an extra hour in their oven, also for €$1.50$. What is worth buying?

**Podatki:** the problem from Example 2; optimum $x = 4$, $y = 2$, $z = 26$ euros; price of flour $1.50$ €/kg, price of an oven hour $1.50$ €/h
**Iščemo:** the shadow prices $u$, $v$ and a decision for each offer

:::formula
Dual: $w = 6u + 10v \to \min$ subject to $u + 2v \ge 5$, $u + v \ge 3$, $u, v \ge 0$. If $x > 0$ (or $y > 0$), the corresponding dual constraint is satisfied with equality.
:::

**Rešitev:**

1. At the optimum $x = 4 > 0$ and $y = 2 > 0$, so both dual constraints are equalities: $u + 2v = 5$, $u + v = 3$.
2. We subtract: $v = 2$, then $u = 1$. The row $z = 26 - s_1 - 2s_2$ from Example 2 shows the same: the shadow prices are the coefficients of $s_1$ and $s_2$ with the opposite sign.
3. Check of strong duality: $6 \cdot 1 + 10 \cdot 2 = 26$, the same as $z$.
4. Flour: an extra kilogram brings in €$1$ and costs €$1.50$. It is not worth it.
5. Do the last step yourself: is an oven hour worth it?

:::premisli
Is an oven hour worth it? Decide, then check by solving the problem again with $11$ hours.
---
An hour brings in $v = 2$ euros and costs €$1.50$, so it is worth it, and the net profit is €$0.50$. Check: with $2x + y \le 11$ and $x + y \le 6$ the new vertex is $(5, 1)$ and $z = 25 + 3 = 28 = 26 + 2$.
:::

## Pogoste napake

- **“Take the most profitable product.”** Only pizza gives €$25$ instead of €$26$. The mistake is that you look at the profit per tray and not at the use of the resource that runs out first. Remedy: compare the vertices or use the simplex method.
- **The wrong leaving variable.** Anyone who chooses the larger quotient ($x = 6$) when $x$ enters gets $s_2 = 10 - 12 = -2$, so an infeasible plan. Remedy: always the smallest quotient, and only in the rows where increasing the entering variable really does reduce the basic one.
- **Stopping too early.** At $z = 25 + \tfrac12 y - \tfrac52 s_2$ it seems that we have finished, because the vertex looks nice. But the coefficient of $y$ is positive, so there is an even better vertex. Remedy: in maximisation you finish only when all the coefficients of the non-basic variables are $\le 0$.
- **A dual without transposing.** It is wrong to write $u + v \ge 5$, i.e. to copy the first row. Correct: one dual constraint for each primal variable, with the coefficients from its *column*: for pizza $u + 2v \ge 5$.
- **The shadow price holds without limit.** An extra $100\,\mathrm{kg}$ of flour does not bring in €$100$. The shadow price of €$1$ holds only until the active constraint changes; here up to $10\,\mathrm{kg}$ of flour, when pies take up the whole oven.

## Povzetek

- Linear program: a linear function $\to$ max or min subject to linear constraints; the feasible region is a convex polyhedron.
- If an optimum exists, it is attained at a vertex (possibly also on a whole edge).
- Graphical solution (2 variables): draw the half-planes, find the vertices, move the level line or compare $z$ at the vertices.
- Simplex method: slack variables, entering with a positive coefficient in $z$, leaving with the smallest quotient, the end when all the coefficients are $\le 0$.
- The dual of the problem $\max c^\top x$, $Ax \le b$, $x \ge 0$ is $\min b^\top y$, $A^\top y \ge c$, $y \ge 0$; $z \le w$, at the optimum $z = w$.
- The optimal dual variables are the shadow prices of the resources (like Lagrange multipliers); an unused resource has the shadow price $0$.

## Za izpit

You must be able to give:
- the definition of a linear program, of the feasible region and of a level line, and a justification of why the optimum, if it exists, is attained at a vertex (or on a whole edge);
- the course of the simplex method: slack variables, basic and non-basic variables, the entering rule, the leaving rule with the smallest quotient (with a justification) and the condition for the optimum;
- how you write the dual $\min b^\top y$, $A^\top y \ge c$, $y \ge 0$ for the problem $\max c^\top x$, $Ax \le b$, $x \ge 0$;
- the weak and strong duality theorems with all their assumptions, and the proof of weak duality;
- the complementary slackness conditions and how you use them to obtain the solution of one problem from the solution of the other;
- the meaning of the shadow price and why it holds only until the active constraint changes.

### Task 1

A workshop makes batches of flanges ($x_1$), shafts ($x_2$) and bushings ($x_3$). A batch of flanges occupies the lathe for $3$ hours, the milling machine for $1$ hour and the grinding machine for $1$ hour. A batch of shafts occupies the lathe for $3$ hours, the milling machine for $3$ hours and the grinding machine for $4$ hours. A batch of bushings occupies each machine for $1$ hour. Each week $14$ hours of the lathe, $8$ hours of the milling machine and $16$ hours of the grinding machine are free. A batch of flanges brings in €$400$, a batch of shafts €$500$ and a batch of bushings €$200$ of profit. Fractions of batches are allowed too. (a) Use the simplex method (the variable with the largest coefficient enters) to find the plan with the largest profit. (b) Write down the dual problem, read the shadow prices from the final dictionary and check strong duality. (c) A neighbouring company offers an extra lathe hour for €$80$ and an extra hour of the grinding machine for €$10$. What is worth it? What would the profit on a batch of shafts have to be at least for it to make sense to produce them?

**Rešitev:**

1. We measure the profit in hundreds of euros: $z = 4x_1 + 5x_2 + 2x_3 \to \max$. The initial dictionary: $s_1 = 14 - 3x_1 - 3x_2 - x_3$, $s_2 = 8 - x_1 - 3x_2 - x_3$, $s_3 = 16 - x_1 - 4x_2 - x_3$.
2. $x_2$ enters (coefficient $5$). The quotients: $\tfrac{14}{3}$ for $s_1$, $\tfrac{8}{3}$ for $s_2$, $\tfrac{16}{4} = 4$ for $s_3$. The smallest is $\tfrac83$, so $s_2$ leaves: $x_2 = \tfrac83 - \tfrac13 x_1 - \tfrac13 x_3 - \tfrac13 s_2$.
3. We substitute: $s_1 = 6 - 2x_1 + s_2$, $s_3 = \tfrac{16}{3} + \tfrac13 x_1 + \tfrac13 x_3 + \tfrac43 s_2$, $z = \tfrac{40}{3} + \tfrac73 x_1 + \tfrac13 x_3 - \tfrac53 s_2$.
4. $x_1$ enters (coefficient $\tfrac73$). It reduces only $s_1$ and $x_2$: the quotients are $\tfrac62 = 3$ and $\tfrac{8/3}{1/3} = 8$. $s_1$ leaves: $x_1 = 3 - \tfrac12 s_1 + \tfrac12 s_2$.
5. We substitute: $x_2 = \tfrac53 - \tfrac13 x_3 + \tfrac16 s_1 - \tfrac12 s_2$, $s_3 = \tfrac{19}{3} + \tfrac13 x_3 - \tfrac16 s_1 + \tfrac32 s_2$, $z = \tfrac{61}{3} + \tfrac13 x_3 - \tfrac76 s_1 - \tfrac12 s_2$.
6. The coefficient of $x_3$ is still positive, so $x_3$ enters. It reduces only $x_2$, and the quotient is $\tfrac{5/3}{1/3} = 5$. $x_2$ leaves: $x_3 = 5 - 3x_2 + \tfrac12 s_1 - \tfrac32 s_2$.
7. The final dictionary: $x_1 = 3 - \tfrac12 s_1 + \tfrac12 s_2$, $x_3 = 5 - 3x_2 + \tfrac12 s_1 - \tfrac32 s_2$, $s_3 = 8 - x_2 + s_2$, $z = 22 - x_2 - s_1 - s_2$. All the coefficients in the $z$ row are negative: optimum.
8. Answer (a): $x_1 = 3$, $x_2 = 0$, $x_3 = 5$, $z = 22$, so €$2200$ per week. Check: lathe $3 \cdot 3 + 5 = 14$, milling machine $3 + 5 = 8$, grinding machine $3 + 5 = 8 \le 16$ ($s_3 = 8$ hours are left). The shafts entered in the first step and left again in the third.
9. Dual: $w = 14y_1 + 8y_2 + 16y_3 \to \min$ subject to $3y_1 + y_2 + y_3 \ge 4$, $3y_1 + 3y_2 + 4y_3 \ge 5$, $y_1 + y_2 + y_3 \ge 2$, $y_1, y_2, y_3 \ge 0$.
10. The shadow prices are the coefficients of $s_1$, $s_2$, $s_3$ in the $z$ row with the opposite sign: $y_1 = 1$, $y_2 = 1$, $y_3 = 0$ ($s_3$ is basic, the grinding machine is not fully occupied). The dual constraints: $3 + 1 + 0 = 4$, $3 + 3 + 0 = 6 \ge 5$, $1 + 1 + 0 = 2$.
11. Answer (b): $w = 14 \cdot 1 + 8 \cdot 1 + 16 \cdot 0 = 22 = z$, so strong duality holds. Complementary slackness works out too: there is equality for flanges and bushings ($x_1, x_3 > 0$), while for shafts the surplus is $1$ and $x_2 = 0$.
12. A lathe hour brings in $y_1 = 1$, that is €$100$, and costs €$80$: it is worth it, and the net profit is €$20$. Check with $15$ hours: in the dictionary we set $s_1 = -1$ and obtain $x_1 = 3.5$, $x_3 = 4.5$, $z = 4 \cdot 3.5 + 2 \cdot 4.5 = 23$.
13. An hour of the grinding machine brings in $y_3 = 0$ euros, since $8$ hours already remain unused. It is not worth it at any price.
14. Answer (c): you buy the lathe hour, but not the hour of the grinding machine. A batch of shafts uses resources worth $3y_1 + 3y_2 + 4y_3 = 6$, that is €$600$. With a smaller profit the shafts stay outside the plan; at exactly €$600$ the coefficient of $x_2$ in the $z$ row equals $0$ and the optimum does not change with shafts, and only above €$600$ do the shafts increase it.

### Task 2

State precisely the weak duality theorem for the pair $\max c^\top x$, $Ax \le b$, $x \ge 0$ and $\min b^\top y$, $A^\top y \ge c$, $y \ge 0$, and prove it. Derive the consequence: if $c^\top x^* = b^\top y^*$ holds for feasible $x^*$ and $y^*$, both are optimal. Use the consequence, without the simplex method, to justify that $(4, 2)$ is the optimum for the stall: $z = 5x + 3y \to \max$ subject to $x + y \le 6$, $2x + y \le 10$, $x, y \ge 0$.

**Rešitev:**

1. Theorem: if $x$ is feasible for the primal ($Ax \le b$, $x \ge 0$) and $y$ is feasible for the dual ($A^\top y \ge c$, $y \ge 0$), then $c^\top x \le b^\top y$.
2. Proof, first part: since $c \le A^\top y$ componentwise and $x \ge 0$, we have $c^\top x \le (A^\top y)^\top x = y^\top A x$. It is essential that $x$ is non-negative, otherwise the inequality would be reversed by the multiplication.
3. Proof, second part: since $Ax \le b$ componentwise and $y \ge 0$, we have $y^\top A x \le y^\top b = b^\top y$. Together $c^\top x \le b^\top y$.
4. Consequence: let $x$ be any feasible vector of the primal. By the theorem $c^\top x \le b^\top y^* = c^\top x^*$, so no feasible point is better than $x^*$. The same goes for every feasible $y$: $b^\top y \ge c^\top x^* = b^\top y^*$, so $y^*$ is optimal for the dual.
5. The stall: $(4, 2)$ is feasible, because $4 + 2 = 6 \le 6$ and $2 \cdot 4 + 2 = 10 \le 10$; $z = 5 \cdot 4 + 3 \cdot 2 = 26$.
6. The dual is $w = 6u + 10v \to \min$ subject to $u + 2v \ge 5$, $u + v \ge 3$, $u, v \ge 0$. The pair $u = 1$, $v = 2$ is feasible: $1 + 2 \cdot 2 = 5$ and $1 + 2 = 3$; $w = 6 \cdot 1 + 10 \cdot 2 = 26$.
7. Answer: since $z = w = 26$ at feasible points, by the consequence $(4, 2)$ is the optimum of the primal and $(1, 2)$ the optimum of the dual. A feasible dual point with the same value is a certificate of optimality that you can check without solving the problem again.

### Task 3

A foundry adds bags of three additives to a melt. A bag of additive A contains $2\,\mathrm{kg}$ of manganese and $2\,\mathrm{kg}$ of silicon and costs €$10$. A bag of additive B contains $2\,\mathrm{kg}$ of manganese and $3\,\mathrm{kg}$ of silicon and costs €$11$. A bag of additive C contains $1\,\mathrm{kg}$ of manganese and $3\,\mathrm{kg}$ of silicon and costs €$10$. The melt needs at least $16\,\mathrm{kg}$ of manganese and at least $18\,\mathrm{kg}$ of silicon. The problem has three variables, so you cannot draw it. Write down the dual, solve it graphically and use complementary slackness to determine the cheapest mixture.

**Rešitev:**

1. Primal: $c = 10x_1 + 11x_2 + 10x_3 \to \min$ subject to $2x_1 + 2x_2 + x_3 \ge 16$ (manganese), $2x_1 + 3x_2 + 3x_3 \ge 18$ (silicon), $x_1, x_2, x_3 \ge 0$.
2. The dual has two variables, $u$ (the value of a kilogram of manganese) and $v$ (the value of a kilogram of silicon): $w = 16u + 18v \to \max$ subject to $2u + 2v \le 10$ (A), $2u + 3v \le 11$ (B), $u + 3v \le 10$ (C), $u, v \ge 0$.
3. The vertices of the feasible region of the dual: $(0, 0)$, $(5, 0)$ (A and $v = 0$), $(4, 1)$ (A and B), $(1, 3)$ (B and C), $(0, \tfrac{10}{3})$ (C and $u = 0$). The intersection of A and B: we subtract and obtain $v = 1$, then $u = 4$. The intersection of B and C: we subtract and obtain $u = 1$, then $v = 3$.
4. The values of $w$: $0$; $16 \cdot 5 = 80$; $16 \cdot 4 + 18 \cdot 1 = 82$; $16 \cdot 1 + 18 \cdot 3 = 70$; $18 \cdot \tfrac{10}{3} = 60$. The largest is $82$ at the point $u = 4$, $v = 1$.
5. Complementary slackness, dual constraints: A and B are equalities, but for C we have $4 + 3 \cdot 1 = 7 < 10$. A bag of C costs more than its manganese and silicon are worth, so $x_3 = 0$.
6. Complementary slackness, primal constraints: $u > 0$ and $v > 0$, so both primal constraints are equalities: $2x_1 + 2x_2 = 16$ and $2x_1 + 3x_2 = 18$.
7. We subtract: $x_2 = 2$, then $x_1 = 6$.
8. Check: the price $10 \cdot 6 + 11 \cdot 2 = 82$, the same as $w$, so by strong duality the solution is optimal.
9. Answer: the foundry adds $6$ bags of additive A and $2$ bags of additive B for €$82$ and does not buy additive C. One more kilogram of required manganese would make the mixture €$4$ more expensive, one more kilogram of silicon €$1$.

## Drugače: Na sliki

Draw the $x$-axis (pizzas) and the $y$-axis (pies). The flour line goes from $(6, 0)$ to $(0, 6)$, the oven line from $(5, 0)$ to $(0, 10)$. The region below both lines in the first quadrant is feasible: a quadrilateral with the vertices $(0, 0)$, $(5, 0)$, $(4, 2)$, $(0, 6)$.

From the origin draw the arrow of the gradient $(5, 3)$. The level lines are perpendicular to it. Slide a ruler in the direction of the arrow: the last point that is still in the quadrilateral is $(4, 2)$.

In this picture the simplex method does not slide through the interior but jumps along the perimeter. From $(0, 0)$ it goes along the $x$-axis to $(5, 0)$, where the oven stops it. Then it goes up along the oven edge to $(4, 2)$, where the flour stops it as well. Each jump is one entering and one leaving.

## Drugače: Bolj natančno

Standard form: $\max c^\top x$ subject to $Ax \le b$, $x \ge 0$. With the slack variables $s = b - Ax \ge 0$ we obtain a system of equations. A **basic feasible solution** (we choose $m$ basic columns, the other variables are $0$) is exactly a vertex of the polyhedron. There are finitely many of these, so the simplex method terminates if we prevent cycling (e.g. with Bland's rule: among the candidates always choose the smallest index).

**Weak duality.** For feasible $x$ and $y$ we have
$$c^\top x \le (A^\top y)^\top x = y^\top (A x) \le y^\top b.$$
The first inequality follows from $A^\top y \ge c$ and $x \ge 0$, the second from $Ax \le b$ and $y \ge 0$.

**Strong duality.** If the primal has a finite optimum, so does the dual, and the values are equal. **Complementary slackness:** at the optimum $x_j > 0 \Rightarrow$ the $j$-th dual constraint is an equality, and $y_i > 0 \Rightarrow$ the $i$-th primal constraint is an equality. We used this in Example 3.

We convert minimisation to $\max(-c^\top x)$. Constraints with $\ge$ and equations require an initial feasible basis, which we find with the two-phase method or the big-$M$ method.

## Preveri se

? In maximisation the $z$ row is written in terms of the non-basic variables. Which expression tells you that the current vertex is optimal?
- $z = 25 + \tfrac12 y - \tfrac52 s_2$
~ The coefficient of $y$ is positive: if you increase $y$, $z$ increases. The vertex is not optimal yet.
+ $z = 26 - s_1 - 2s_2$
- $z = 0 + 5x + 3y$
~ This is the initial vertex $(0, 0)$. Both coefficients are positive, so there is still a lot to gain.
> All the coefficients of the non-basic variables are $\le 0$, so we cannot increase the value of $z$ by increasing any non-basic variable.

? Why is the optimum of a linear program, if it exists, always attained at a vertex?
+ Because the level lines of a linear function are parallel lines; the last one that touches the convex region meets it at a vertex or along a whole edge.
- Because at a vertex the gradient of $z$ equals $0$.
~ The gradient of a linear function is constant, here $(5, 3)$, and is nowhere $0$. This is why there is no interior extremum.
- Because at a vertex all the constraints are satisfied with equality.
~ At a vertex in the plane only two constraints are active, not all of them. The reason lies in the shape of the level lines, not in the number of active constraints.
> A linear function on a convex polygon attains its largest value on the boundary, more precisely at a vertex.

? A restaurant plans its menu with an LP. The constraints are meat, vegetables and the number of cooks. The shadow price of the constraint on cooks is $0$. What does this mean?
- The cooks cost the restaurant nothing.
~ The shadow price is not a wage. It tells you by how much the optimum would increase with one more unit of the resource.
+ An extra cook does not increase the profit, as a rule because in the optimal plan the cooks are not all fully occupied.
- Without cooks the profit would be the same.
~ The shadow price holds for small changes around the optimum. Without cooks the constraint would become active and the profit would fall.
> Complementary slackness: a dual variable is positive only for a constraint that is satisfied with equality.

? For the stall (optimum €$26$, shadow price of flour $1$ €/kg) you get $6.5\,\mathrm{kg}$ of flour instead of $6\,\mathrm{kg}$. Approximately what is the new largest profit?
- $26$ €
~ At the optimum the flour is completely used up, so every extra kilogram brings something in.
- $28.50$ €
~ This would be the case if half a kilogram went into half a tray of pizza at €$5$. The oven is full, so more pizza means less pie.
+ $26.50$ €
> $26 + 0.5 \cdot 1 = 26.5$ euros. The new optimum is $x = 3.5$, $y = 3$: $17.5 + 9 = 26.5$ euros.

? The profit on a pie stays at €$3$. What must the profit on a tray of pizza be at least for baking only pizzas ($5$ trays) to be optimal?
- $5$ €
~ At €$5$ only pizzas give €$25$, while the mixture $(4, 2)$ gives €$26$.
- $3$ €
~ With equal profit pizza is worse, since it uses twice as much oven time as pie.
+ $6$ €
> With a profit $p$, $(5, 0)$ is optimal when the level line is at least as steep as the oven edge: $\frac{p}{3} \ge 2$, so $p \ge 6$. At $p = 6$: $(5, 0)$ and $(4, 2)$ both give €$30$.

:::simboli
z | value of the objective function (profit) | z = 5x + 3y | | we look for the maximum
x | number of trays of pizza | | | in the general form the vector of variables; in the diet problem portions of oat flakes
y | number of trays of pie | | | in the dual the vector of dual variables; in the diet problem portions of yoghurt
s_1 | slack variable (unused flour) | s_1 = 6 - x - y | | s₁ ≥ 0
s_2 | slack variable (unused oven time) | s_2 = 10 - 2x - y | | s₂ ≥ 0
u | price of a kilogram of flour (dual variable) | | | for the foundry the value of a kilogram of manganese
v | price of an oven hour (dual variable) | | | for the foundry the value of a kilogram of silicon
w | value of the dual objective function | w = 6u + 10v | | z ≤ w, at the optimum z = w
c | coefficients of the objective function (vector) | | | in the diet problem the price of the portions c = 0.5x + y
A | matrix of the coefficients of the constraints
b | vector of the right-hand sides of the constraints
:::
