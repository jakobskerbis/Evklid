---
izvirnik: f1714ce9a9b7
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You get the following problem in an optimisation midterm. A fund has $140$ units of money (one unit is €$100\,000$) and five projects. It can finance each one either in full or not at all.

| project | cost | NPV |
|---|---|---|
| A | $70$ | $18$ |
| B | $80$ | $18$ |
| C | $20$ | $4$ |
| D | $70$ | $13$ |
| E | $40$ | $7$ |

NPV is the net present value, that is, the project's contribution to the wealth of the fund. *Choose the projects with the largest total NPV and prove that there is no better choice.*

The first idea is to pick by return per unit invested: A, then C, and finally E (B and D do not fit into the remaining budget). This gives $18 + 4 + 7 = 29$. Is that the maximum? Linear programming fails here, because it would happily buy seven eighths of project B. Checking all $2^5 = 32$ choices is still feasible, but with $60$ projects there are more than $10^{18}$ of them.

We need a procedure that eliminates most of the choices without looking at them and still guarantees the optimum at the end. We will use it to solve this problem in Example 3.

## Razlaga

**1. The integer linear program.** A joinery workshop makes wardrobes ($x$) and tables ($y$). A wardrobe needs $5$ hours on the CNC machine and $3$ panels, a table $3$ hours and $5$ panels. There are $21$ hours and $27$ panels available. A wardrobe brings in $3$ hundred euros of profit, a table $2$ hundred. Nobody buys half a wardrobe, so:
$$z = 3x + 2y \to \max$$
$$5x + 3y \le 21, \qquad 3x + 5y \le 27$$
$$x, y \ge 0, \qquad x, y \in \mathbb{Z}$$

**Definition.** An **integer linear program** (ILP) is a linear program with the additional requirement that the variables are integers. If this holds only for some of them, the program is **mixed**. If the variables may take only the values $0$ and $1$, it is **binary**: $1$ means “yes”, $0$ means “no”.

*Hiter preizkus:* what kind of program is the one in the introduction? (Binary, with five variables and one constraint.)

**2. The linear relaxation.** For a moment we drop the requirement for integers.

**Definition.** The **linear relaxation** of an integer program is the linear program with the same objective function and the same inequalities, without the requirement $x, y \in \mathbb{Z}$.

:::risba graf
opis: A quadrilateral with vertices (0, 0), (4.2, 0), (1.5, 4.5) and (0, 5.4). There are 19 integer points inside it and on its boundary. Two points are marked: the optimum of the relaxation (1.5, 4.5) and the integer point (3, 2), which lies on the boundary.
x: 0 .. 6 | 1 | x
y: 0 .. 6 | 1 | y
enako: da
lik: 0; 0 -> 4,2; 0 -> 1,5; 4,5 -> 0; 5,4 | modra ozadje
f: 6,75-1,5*x | siva črtkano | 0,6 .. 4,5
točka: 0; 0
točka: 0; 1
točka: 0; 2
točka: 0; 3
točka: 0; 4
točka: 0; 5
točka: 1; 0
točka: 1; 1
točka: 1; 2
točka: 1; 3
točka: 1; 4
točka: 2; 0
točka: 2; 1
točka: 2; 2
točka: 2; 3
točka: 3; 0
točka: 3; 1
točka: 4; 0
točka: 3; 2 | (3, 2) | desno | oranžna
točka: 1,5; 4,5 | (1,5; 4,5) | nad desno | rdeča
podnapis: The dots are integer solutions, the shape is the region of the relaxation, the dashed line is the level line z = 13.5
:::

The feasible solutions of the ILP are the dots, while the feasible region of the relaxation is the whole quadrilateral. The boundary lines intersect at $(1.5, 4.5)$, where the value is
$$z = 3 \cdot 1.5 + 2 \cdot 4.5 = 13.5$$
At the neighbouring vertices $(4.2, 0)$ and $(0, 5.4)$ we get only $12.6$ and $10.8$, so this is the optimum of the relaxation.

**Theorem (bound from the relaxation).** Let $z^*$ be the optimal value of a maximisation ILP and $\bar z$ the optimal value of its linear relaxation, whenever they exist. Then:
(a) $z^* \le \bar z$;
(b) if some optimal solution of the relaxation is an integer solution, it is also optimal for the ILP;
(c) if the relaxation has no feasible solution, neither does the ILP.

**Proof.** Every feasible solution of the ILP satisfies the same inequalities, so it is also feasible for the relaxation. The maximum over a larger set is not smaller than the maximum over its subset, which is (a); a subset of the empty set is empty, which is (c). In (b) the integer solution with value $\bar z$ is feasible for the ILP, so $z^* \ge \bar z$; together with (a) this gives equality. $\square$

For minimisation the inequality is reversed: the relaxation gives a **lower** bound.

If all the variables are integers and have integer coefficients in $z$, then $z^*$ is an integer too. In that case we may round the bound down: from $\bar z = 13.5$ it follows that $z^* \le 13$.

*Hiter preizkus:* may we round the bound $13.5$ if a table brings in $2.4$ hundred euros? (No: $z$ is then not necessarily an integer.)

**3. Why not simply round?** There are four integer points around the point $(1.5, 4.5)$. The points $(2, 4)$, $(1, 5)$ and $(2, 5)$ violate the constraints. That leaves $(1, 4)$ with $z = 11$. But the picture also shows $(3, 2)$ with $z = 13$, which is not a neighbour at all.

In this program rounding loses €$200$ out of a possible €$1300$. In others, every single rounded approximation can be infeasible.

:::premisli
A program has only positive coefficients in its constraints, all the constraints are of the form $\le$, and the variables are non-negative. What can you say for certain about rounding the optimum of the relaxation down?
---
The solution rounded down is feasible, because smaller values of the variables reduce the left-hand sides, and non-negativity is preserved. It is not necessarily optimal: for the joinery workshop it gives $11$ instead of $13$. With constraints of the form $\ge$ or $=$, feasibility is no longer guaranteed either.
:::

**4. Branching.** At the optimum of the relaxation $x = 1.5$. In no integer solution does $x$ lie strictly between $1$ and $2$, so we split the problem into two **subproblems**: in one we add $x \le 1$, in the other $x \ge 2$. In general, when $x_j = v \notin \mathbb{Z}$, we branch into
$$x_j \le \lfloor v \rfloor \quad \text{or} \quad x_j \ge \lfloor v \rfloor + 1$$

Every integer solution ends up in exactly one subproblem, so we lose none of them. The point $(1.5, 4.5)$, however, is in neither. We have cut out a part of the region that contains no integer points.

*Hiter preizkus:* how do we branch when $y = \frac{11}{3}$? (Into $y \le 3$ and $y \ge 4$.)

**5. Bounding.** The best integer solution found so far is called the **current record** (the incumbent), and we denote its value by $z_r$. We **close** a subproblem, meaning that we no longer branch it, in one of three cases:

- **infeasibility**: the relaxation of the subproblem has no solution;
- **integrality**: the optimum of the relaxation is an integer solution; if it is better than the record, it becomes the new record;
- **bound**: the bound of the subproblem is no better than the record, $\bar z \le z_r$.

The third reason is the heart of the method. A subproblem with bound $12.6$ may contain many integer points, but if we already know a solution with value $13$, none of them is of interest to us.

**6. The whole procedure on the joinery workshop.** Among the open subproblems we choose the one with the highest bound. The optimum of a subproblem is often where the new condition meets one of the constraints: when $x = 1$, the equation $3 \cdot 1 + 5y = 27$ gives $y = \frac{24}{5}$.

| subproblem | optimum | bound $\bar z$ |
|---|---|---|
| $P_0$: initial | $(\frac{3}{2}, \frac{9}{2})$ | $13.5$ |
| $P_1$: $x \le 1$ | $(1, \frac{24}{5})$ | $12.6$ |
| $P_2$: $x \ge 2$ | $(2, \frac{11}{3})$ | $13.33$ |
| $P_3$: $P_2$, $y \le 3$ | $(\frac{12}{5}, 3)$ | $13.2$ |
| $P_4$: $P_2$, $y \ge 4$ | no solution | – |
| $P_5$: $P_3$, $x \le 2$ | $(2, 3)$ | $12$ |
| $P_6$: $P_3$, $x \ge 3$ | $(3, 2)$ | $13$ |

:::risba skica
opis: A tree of subproblems. The root P₀ with bound 13.5 has the left child P₁ (x ≤ 1, bound 12.6) and the right child P₂ (x ≥ 2, bound 13.33). P₂ has the children P₃ (y ≤ 3, bound 13.2) and P₄ (y ≥ 4, empty). P₃ has the children P₅ (x ≤ 2, value 12) and P₆ (x ≥ 3, value 13).
območje: -0,6; -0,9 .. 8,2; 6,8
enota: 34
črta: 3; 6 -> 1; 4
napis: 1,25; 5,1 | x ≤ 1 | sredina
črta: 3; 6 -> 5; 4
napis: 4,75; 5,1 | x ≥ 2 | sredina
črta: 5; 4 -> 3,4; 2
napis: 3,45; 3,1 | y ≤ 3 | sredina
črta: 5; 4 -> 6,6; 2
napis: 6,55; 3,1 | y ≥ 4 | sredina
črta: 3,4; 2 -> 1,6; 0
napis: 1,75; 1,1 | x ≤ 2 | sredina
črta: 3,4; 2 -> 5,2; 0
napis: 5,05; 1,1 | x ≥ 3 | sredina
točka: 3; 6 | P_0: 13,5 | nad
točka: 1; 4 | P_1: 12,6 | pod
točka: 5; 4 | P_2: 13,33 | desno
točka: 3,4; 2 | P_3: 13,2 | desno
točka: 6,6; 2 | P_4: empty | pod
točka: 1,6; 0 | P_5: 12 | pod
točka: 5,2; 0 | P_6: 13, record | pod
podnapis: The branching tree: bounds at the nodes, added conditions along the branches
:::

We close $P_4$ because of infeasibility: $x = 2$ and $y = 4$ alone already require $22$ hours. $P_6$ is an integer solution and gives the record $z_r = 13$. $P_5$ is an integer solution, but a worse one. We close $P_1$ because of its bound, since $12.6 \le 13$. There are no more open subproblems, so $(3, 2)$ is the optimum: three wardrobes, two tables, €$1300$.

The size of the tree depends on the order. In the sketch, first repeat the branchings from the table: you solve $7$ subproblems. Then start again and branch the root on $y$, or branch $P_1$ before $P_2$. The optimum stays the same, but the tree grows, because you find a good record later.

:::skica mizarski-rez/vejitev
opis: Interactive sketch. The region of the relaxation for the joinery workshop with the optimum (1.5, 4.5) and bound 13.5. The student chooses a subproblem in the tree and a branching on x or y; the strip without integer points is cut out, and two subproblems with their bounds appear in the tree. Following the table, 7 subproblems are solved; with a worse choice 9, 11 or 13.
:::

:::premisli
The joinery workshop is looking for the largest $z = 3x + 2y$ in integers, and the relaxation at the root gives the bound $13.5$. What would change if we knew the feasible point $(3, 2)$ before we started, for example from the workshop's experience?
---
We would finish at the root. The bound $13.5$ rounds to $13$ and the record is $13$, so there is no better solution. A good initial record often makes the tree much smaller, which is why solvers look for one with fast approximate methods.
:::

**7. Does the procedure end?**

**Theorem.** Let all the variables be integers and let each be bounded above and below by the constraints. Then branch and bound ends after finitely many steps. It returns an optimal solution or establishes that there is no feasible one.

**Proof.** *Finiteness.* Let $x_j$ have the integer bounds $l_j \le x_j \le u_j$. Branching on $x_j$ shortens the interval by at least $1$ in each subproblem. Every path from the root therefore has at most $\sum_j (u_j - l_j)$ branchings, so the tree has finite depth and finitely many nodes. When all the intervals have length $0$, the relaxation is either infeasible or has an integer solution, so we close the node.
*Correctness.* Branching loses no integer solution. A closed node contains no solution better than the final record: with infeasibility there is none at all, with integrality the best one has been taken into account, and with the bound this is what the relaxation theorem says. When there are no open nodes, the record is optimal. $\square$

**8. An intermediate result with a guarantee.** With large problems we often stop the procedure early. Even then we know how close we are: $z^*$ lies between the record $z_r$ and the highest bound $z_m$ of the nodes that are still open. (If there are no more open nodes, $z_m = z_r$.) The **relative gap** is
$$g = \frac{z_m - z_r}{z_r}, \qquad z_r > 0$$
With a gap of $2\,\%$ the optimum is at most $2\,\%$ above the solution found.

**9. Binary variables speak about decisions.** Let $u, v \in \{0, 1\}$ be decisions.

- At most one of the two: $u + v \le 1$.
- $u$ is allowed only together with $v$: $u \le v$.
- We pay the start-up cost $F$ only if we produce ($0 \le x \le M$): we write $-Fu$ in the profit and add $x \le Mu$.

When $u = 0$, the last inequality forces $x = 0$; when $u = 1$, it forbids nothing new, provided that $M$ really is an upper bound for $x$.

*Hiter preizkus:* how do we write that we choose exactly two out of four projects? (The sum of the four binary variables is $2$.)

## Rešeni primeri

### Example 1: logs on lorries

A sawmill has to bring in $118\,\mathrm{t}$ of logs from a felling site in one day. A large lorry carries $25\,\mathrm{t}$ and costs €$300$, a small one carries $10\,\mathrm{t}$ and costs €$140$. It can hire any number of either kind, and the lorries need not be full. Find the cheapest transport and prove that it is the cheapest.

**Podatki:** $25x + 10y \ge 118$; cost $300x + 140y$; $x, y$ non-negative integers
**Iščemo:** the optimal $x$ and $y$ and the lowest cost

:::formula
$$C = 300x + 140y \to \min$$
for minimisation the value of the relaxation is a lower bound: $\bar C \le C^*$
:::

**Rešitev:**

1. One tonne costs $300 : 25 = 12$ euros by large lorry and $140 : 10 = 14$ euros by small lorry. The relaxation therefore takes only large ones: $x = 118 : 25 = 4.72$, and the cost is $4.72 \cdot 300 = 1416$ euros.
2. We branch on $x$. When $x \ge 5$, the cheapest is $x = 5$, $y = 0$, and the cost is €$1500$. This is the first record.
3. When $x \le 4$, the relaxation takes $x = 4$ and $y = 1.8$, and the bound is $1200 + 140 \cdot 1.8 = 1452$ euros. Since this is less than €$1500$, we branch further on $y$.
4. $x \le 4$, $y \le 1$: at most $4 \cdot 25 + 10 = 110\,\mathrm{t}$, infeasible.
5. $x \le 4$, $y \ge 2$: the relaxation gives $x = 98 : 25 = 3.92$ and the bound $1176 + 280 = 1456$ euros. We branch on $x$ again.
6. When $x = 4$, the optimum is $(4, 2)$: $120\,\mathrm{t}$ for $1200 + 280 = 1480$ euros, a new record. When $x \le 3$, the relaxation with the point $(3, 4.3)$ gives the bound $900 + 602 = 1502$ euros, which is above the record, so we close the branch.
7. Answer: four large lorries and two small ones for €$1480$. The relaxation rounded up ($5$ large ones) would cost €$20$ more.

### Example 2: choosing felling sites

A forestry company is choosing felling sites. A lowland site ($x$) occupies the harvester for $5$ days and the chainsaw crew for $2$ days, and brings in €$4$ thousand. A steep site ($y$) requires $3$ days of the harvester and $6$ days of the crew, and brings in €$7$ thousand. The harvester is available for $19$ days and the crew for $10$ days. There are enough sites of both kinds on offer, and the company takes on each one in full. Find the best choice with branch and bound.

**Podatki:** $5x + 3y \le 19$, $2x + 6y \le 10$, $x, y \ge 0$ integers; profit $4x + 7y$ (in thousands of euros)
**Iščemo:** $x$, $y$ and the largest profit

:::formula
$$z = 4x + 7y \to \max$$
we close a node if it is infeasible, if it has an integer optimum or if $\lfloor \bar z \rfloor \le z_r$
:::

**Rešitev:**

1. Root: the lines intersect at $(3.5, 0.5)$, where $\bar z = 14 + 3.5 = 17.5$. The other vertices are worse. At $(3.8, 0)$ the value is $15.2$. At $(0, \frac{5}{3})$ it is approximately $11.67$.
2. We branch on $x$. When $x \ge 4$, the harvester would need at least $20$ days: infeasible.
3. When $x \le 3$, the crew is the limiting factor: $y = (10 - 6) : 6 = \frac{2}{3}$. The bound is $12 + \frac{14}{3} = \frac{50}{3} \approx 16.67$, rounded to $16$.
4. We branch on $y$. When $y \ge 1$, the crew has at most $4$ days left for lowland sites, so $x \le 2$. The optimum of the relaxation is $(2, 1)$ with $z = 8 + 7 = 15$: an integer solution, record $15$.
5. When $y \le 0$, the optimum is $(3, 0)$ with $z = 12$, worse than the record.
6. Answer: two lowland sites and one steep site, €$15$ thousand. Rounding the root down would give $(3, 0)$ and only €$12$ thousand.

### Example 3: the problem from the introduction

A fund has $140$ units of money. Projects A, B, C, D, E cost $70, 80, 20, 70, 40$ and have NPVs $18, 18, 4, 13, 7$. Choose the projects with the largest total NPV and prove optimality.

**Podatki:** the costs and NPVs above, budget $140$; $x_1, \ldots, x_5 \in \{0, 1\}$ for projects A to E
**Iščemo:** the optimal choice and a proof

:::formula
$$\sum_{j=1}^{5} c_jx_j \le 140, \qquad z = \sum_{j=1}^{5} n_jx_j \to \max$$
we solve the relaxation $0 \le x_j \le 1$ by taking projects in decreasing order of the ratio $\frac{n_j}{c_j}$ and taking the last project partially
:::

**Rešitev:**

1. *Why is the rule right for the relaxation?* If a project with a larger ratio still had room while a project with a smaller one had a share, moving the same amount of money across would increase the NPV.
2. The ratios are, in order, approximately $0.257$; $0.225$; $0.2$; $0.186$; $0.175$, so the projects are already sorted.
3. **Root.** A in full ($70$), which leaves $70$ out of $80$ for B: $x_2 = \frac{7}{8}$. The bound is $18 + \frac{7}{8} \cdot 18 = 33.75$, rounded to $33$. We branch on B.
4. **B chosen.** That leaves $60$, which is $\frac{6}{7}$ of A: bound $18 + \frac{6}{7} \cdot 18 \approx 33.43$, rounded to $33$.
5. **B rejected.** A and C cost $90$, which leaves $50$ out of $70$ for D: bound $22 + \frac{5}{7} \cdot 13 \approx 31.29$, rounded to $31$.
6. The branch with B has the highest bound, so we split it on A. *B and A*: $150 > 140$, infeasible. *B without A*: B, C and $\frac{4}{7}$ of project D, bound $22 + \frac{4}{7} \cdot 13 \approx 29.43$, rounded to $29$.
7. Now the branch without B has the highest bound. We split it on D. *Without B, with D*: $70$ is left, exactly enough for A. The solution A and D is an integer solution, $z = 18 + 13 = 31$. This is the record.
8. *Without B and D*: A, C, E, cost $130$, $z = 29$, worse than the record.
9. One branch is still open, *B without A* with bound $29$, and it is closed because $29 \le 31$. There are no open nodes.
10. Answer: the fund finances A and D with an NPV of $31$, that is, €$3.1$ million, and spends the whole budget. Choosing by return gave only $29$. Instead of $32$ choices we examined $7$ nodes.

### Example 4: your turn

A furniture factory is considering two production runs. Chairs: start-up €$900$, €$25$ of profit per item, at most $60$ items, $2$ hours per item. Coffee tables: start-up €$300$, €$40$ per item, at most $20$ items, $4$ hours per item. There are $120$ hours available. Which runs should it start?

**Podatki:** $x$ chairs, $y$ coffee tables (integers, $x, y \ge 0$); $u, v \in \{0, 1\}$ tell us whether we start each run
**Iščemo:** the optimal production plan

:::formula
$$z = 25x + 40y - 900u - 300v \to \max$$
$$2x + 4y \le 120, \qquad x \le 60u, \qquad y \le 20v$$
:::

**Rešitev:**

1. At the optimum of the relaxation $u$ and $v$ are as small as possible: $u = \frac{x}{60}$ and $v = \frac{y}{20}$. Starting up chairs therefore costs €$15$ per item, and starting up coffee tables also €$15$ per item, so $z = 10x + 25y$.
2. An hour of work brings in €$5$ on chairs and €$6.25$ on coffee tables. So first $y = 20$ ($80$ hours), then $x = 20$ ($40$ hours). The bound is $200 + 500 = 700$ euros, with $v = 1$ and $u = \frac{1}{3}$.
3. We branch on $u$. When $u = 0$, we have $x = 0$, $y = 20$, $v = 1$: an integer solution, $z = 800 - 300 = 500$ euros. Record.
4. Finish it yourself: solve the branch $u = 1$ and decide.

:::premisli
The factory has $120$ hours. A chair brings in €$25$ and takes $2$ hours (at most $60$ items), a coffee table €$40$ and $4$ hours (at most $20$ items). Starting up chairs costs €$900$, coffee tables €$300$. Coffee tables alone give €$500$. How much does the branch $u = 1$ give, in which we start the chairs, and what does the factory choose?
---
When $u = 1$, the start-up of chairs is paid for and the relaxation is $z = 25x + 25y - 900$. An hour on chairs now brings in €$12.5$ and on coffee tables €$6.25$, so $x = 60$ uses up all $120$ hours and $y = 0$, $v = 0$. The value is $1500 - 900 = 600$ euros, and the solution is an integer solution and better than €$500$. The factory starts only the chairs. Rounding $u = \frac{1}{3}$ to $1$ with the same plan ($20$ chairs, $20$ coffee tables) would bring in only $500 + 800 - 1200 = 100$ euros.
:::

## Pogoste napake

- **“I round the optimum of the relaxation and I'm done.”** The rounded point can be infeasible or far from the optimum. In the joinery workshop the best neighbouring point is worth $11$, the optimum $13$. At most, rounding offers an initial record, which has to be checked against the constraints.
- **“I've found an integer solution, so it's over.”** An integer solution closes only its own node. You finish when all the others are closed because of their bound, infeasibility or integrality.
- **Reversed bound in minimisation.** When looking for the cheapest solution, the relaxation gives a lower bound and you close a node when $\bar C \ge C_r$. Rounding is reversed too: with integer costs you may round the bound up.
- **Rounding the bound although the values are not integers.** From $\bar z = 13.5$ it follows that $z^* \le 13$ only if $z$ is an integer in every feasible solution. With a profit of $2.4$ per item, or in a mixed program, you may not do this.
- **Branching that leaves a hole or an overlap.** When $x = 2.4$, the branches are $x \le 2$ and $x \ge 3$. The branch $x \ge 2$ instead of $x \ge 3$ still contains $x = 2.4$, so you make no progress. The branches $x \le 1$ and $x \ge 3$, on the other hand, lose all the solutions with $x = 2$.

## Povzetek

- An **ILP** is a linear program with integer variables; in a binary one the values are $0$ and $1$.
- The **linear relaxation** drops integrality. For a maximum it gives an upper bound, for a minimum a lower bound:

$$z^* \le \bar z \quad \text{(maximum)}$$

- **Branching:** when $x_j = v \notin \mathbb{Z}$, we add $x_j \le \lfloor v \rfloor$ or $x_j \ge \lfloor v \rfloor + 1$; no integer solution is lost.
- **We close a node** if it is infeasible, if it has an integer optimum or if its bound is no better than the record.
- **The end** comes when there are no open nodes. With bounded integer variables the procedure is finite.
- If the values of $z$ are integers, we round the bound down for a maximum.
- **Start-up cost:** $-Fu$ in the objective function and $x \le Mu$, $u \in \{0, 1\}$.

## Za izpit

You must be able to state:

- the definition of an ILP, of a mixed and a binary program, and of the linear relaxation;
- the theorem on the bound from the relaxation (all three statements) with its proof, for a maximum and for a minimum;
- the branching rule and the reason why we lose no solution;
- the three reasons for closing a node and when we may round the bound;
- the theorem on finiteness and correctness with the boundedness condition and its proof;
- how to model start-up costs and logical conditions with binary variables.

### Task 1

A data centre is buying servers. Type A takes up $4$ units in the rack and uses $5\,\mathrm{kW}$, type B takes up $6$ units and uses $3\,\mathrm{kW}$. There are $36$ units and $26\,\mathrm{kW}$ available. Server A processes $7$ thousand requests per second and server B $5$ thousand. (a) Use branch and bound to find the purchase with the greatest capacity. (b) The centre gets $1\,\mathrm{kW}$ more power. By how much does the optimum of the relaxation grow, and by how much the optimum of the integer program?

**Rešitev:**

1. Model: $z = 7x + 5y \to \max$, $4x + 6y \le 36$, $5x + 3y \le 26$, $x, y \ge 0$ integers. The values of $z$ are integers.
2. $P_0$: the two equations give $x = \frac{8}{3}$, $y = \frac{38}{9}$ and $\bar z = \frac{358}{9} \approx 39.78$. The vertices $(5.2, 0)$ and $(0, 6)$ give $36.4$ and $30$. We branch on $x$.
3. $P_1$, $x \le 2$: space is the limiting factor, $y = \frac{14}{3}$, $\bar z = \frac{112}{3} \approx 37.33$, rounded to $37$.
4. $P_2$, $x \ge 3$: power is the limiting factor, $x = 3$, $y = \frac{11}{3}$, $\bar z = \frac{118}{3} \approx 39.33$. This bound is higher, so we branch here, on $y$.
5. $P_3$, $x \ge 3$ and $y \le 3$: $x = \frac{17}{5}$, $\bar z = \frac{194}{5} = 38.8$. $P_4$, $x \ge 3$ and $y \ge 4$: power at least $15 + 12 = 27\,\mathrm{kW}$, infeasible.
6. We split $P_3$ on $x$. $P_5$, $x = 3$: $(3, 3)$ with $z = 36$. $P_6$, $x \ge 4$: $x = 4$, $y = 2$, $z = 38$, an integer solution, record.
7. $P_5$ is worse, $P_1$ has the bound $37 \le 38$. All the nodes are closed. The centre buys $4$ servers of type A and $2$ servers of type B, and the capacity is $38$ thousand requests per second.
8. (b) With $27\,\mathrm{kW}$ the lines $4x + 6y = 36$ and $5x + 3y = 27$ intersect at $(3, 4)$, $\bar z = 21 + 20 = 41$. The optimum of the relaxation is an integer solution, so it is also the optimum of the ILP; no branching is needed.
9. The relaxation grows by $41 - \frac{358}{9} = \frac{11}{9} \approx 1.22$, the integer optimum by $41 - 38 = 3$. The shadow price of the relaxation therefore does not tell us how much an additional kilowatt is worth when the servers are whole.

### Task 2

State precisely the theorem on the bound from the linear relaxation for a **minimisation** ILP and prove it. Then justify for each statement whether it is true:
(a) If the relaxation has a feasible solution, the ILP has one too.
(b) In a maximisation ILP all the variables are integers and the coefficients in $z$ are integers. The record is $57$ and the highest bound of the open nodes is $57.9$. The record is optimal.
(c) If we add to the relaxation an inequality that no feasible integer solution violates, the optimum of the ILP does not change and the bound does not get worse.

**Rešitev:**

1. Theorem: let $C^*$ be the optimal value of a minimisation ILP and $\bar C$ the optimal value of its relaxation, whenever they exist. Then $\bar C \le C^*$; if an optimal solution of the relaxation is an integer solution, it is optimal for the ILP; if the relaxation is infeasible, the ILP is infeasible too.
2. Proof: the feasible set $S$ of the ILP is a subset of the feasible set $R$ of the relaxation. The minimum over the larger set $R$ is not greater than the minimum over $S$, so $\bar C \le C^*$. If $R$ is empty, $S$ is empty too. An integer optimum of the relaxation lies in $S$, so $C^* \le \bar C$ and equality holds.
3. (a) False. The conditions $1 \le 4x \le 3$ allow $x = \frac{1}{2}$, but there is no integer $x$.
4. (b) True. The value of every feasible solution is an integer. A better solution would have a value of at least $58$, which exceeds the bound $57.9$.
5. (c) True. The feasible set of the ILP stays the same, so the optimum is the same too. The feasible set of the relaxation can only shrink, so $\bar z$ does not grow for a maximum (and $\bar C$ does not fall for a minimum). Such an inequality is called a **cut**.

### Task 3

A company supplies four heating plants with wood chips. It can open a warehouse at three locations; the annual opening costs are $F_1 = 10$, $F_2 = 12$, $F_3 = 8$ thousand euros. The costs of transporting the entire demand of a heating plant from each warehouse (in thousands of euros) are:

| warehouse | $T_1$, $T_2$ | $T_3$, $T_4$ |
|---|---|---|
| $1$ | $2$, $3$ | $8$, $9$ |
| $2$ | $7$, $4$ | $3$, $5$ |
| $3$ | $9$, $8$ | $4$, $2$ |

(a) Write down the mixed integer model. (b) Find the optimum. (c) The constraints “we do not deliver from a closed warehouse” can be written individually, $x_{ij} \le y_i$, or combined, $\sum_j x_{ij} \le 4y_i$. Show that they say the same for integer $y_i$, and calculate the bound given by the relaxation with the combined constraints.

**Rešitev:**

1. (a) Let $y_i \in \{0, 1\}$ be the decision on opening and $x_{ij} \ge 0$ the share of the demand of heating plant $j$ that comes from warehouse $i$. We minimise $\sum_i F_iy_i + \sum_{i,j} c_{ij}x_{ij}$ subject to $\sum_i x_{ij} = 1$ for every $j$ and $x_{ij} \le y_i$ for all $i, j$.
2. (b) For a given choice of warehouses, each heating plant takes the cheapest open one. One warehouse: $10 + 22 = 32$, $12 + 19 = 31$, $8 + 23 = 31$.
3. Two warehouses: $\{1, 2\}$ gives $22 + 13 = 35$, $\{1, 3\}$ gives $18 + 11 = 29$, $\{2, 3\}$ gives $20 + 16 = 36$. All three: $30 + 10 = 40$.
4. Optimum: we open warehouses $1$ and $3$; the first supplies $T_1$ and $T_2$, the third $T_3$ and $T_4$. The cost is €$29$ thousand per year.
5. (c) When $y_i = 0$, both forms force $x_{ij} = 0$ for all $j$. When $y_i = 1$, they restrict nothing, since each $x_{ij} \le 1$ and there are four heating plants. For integer $y_i$ they are therefore equivalent.
6. In the relaxation with the combined constraints the cheapest choice is $y_i = \frac{1}{4}\sum_j x_{ij}$ (which is at most $1$). Each heating plant thus pays $c_{ij} + \frac{F_i}{4}$ and chooses the cheapest warehouse.
7. The surcharges $\frac{F_i}{4}$ are $2.5$; $3$; $2$. The smallest sums are for $T_1$: $2 + 2.5 = 4.5$, for $T_2$: $3 + 2.5 = 5.5$, for $T_3$: $3 + 3 = 4 + 2 = 6$, for $T_4$: $2 + 2 = 4$. The bound is $4.5 + 5.5 + 6 + 4 = 20$.
8. The bound $20$ is far from $29$, so we would have to go on branching for a long time. The individual constraints give a relaxation with value exactly $29$: by weak duality this is confirmed by the prices $v = (8, 7, 6, 8)$ for the heating plants. Their sum is $29$, and the surpluses $\sum_j \max(0, v_j - c_{ij})$ are $10$, $10$ and $8$ and do not exceed $F_i$. Here more constraints mean a better bound.

## Drugače: Na sliki

Imagine a grid of dots with a transparent polygon laid over it. The linear program looks for the highest point of the polygon, the integer program for the highest *dot* in it.

Branching on $x$ cuts a vertical strip out of the polygon between two columns of dots. There are no dots in the strip, but it does contain what was the highest vertex so far.

:::risba graf
opis: The same quadrilateral divided into two pieces: the left one has x at most 1, the right one x at least 2. The strip between them is empty and contains only the point (1.5, 4.5). The integer point (3, 2) is on the right.
x: 0 .. 6 | 1 | x
y: 0 .. 6 | 1 | y
enako: da
lik: 0; 0 -> 1; 0 -> 1; 4,8 -> 0; 5,4 | modra ozadje
lik: 2; 0 -> 4,2; 0 -> 2; 3,67 | zelena ozadje
črta: 1; 0 -> 1; 6 | črtkano
črta: 2; 0 -> 2; 6 | črtkano
napis: 0,5; 5,65 | P_1 | sredina
napis: 2,45; 3,7 | P_2 | sredina
točka: 0; 0
točka: 0; 1
točka: 0; 2
točka: 0; 3
točka: 0; 4
točka: 0; 5
točka: 1; 0
točka: 1; 1
točka: 1; 2
točka: 1; 3
točka: 1; 4
točka: 2; 0
točka: 2; 1
točka: 2; 2
točka: 2; 3
točka: 3; 0
točka: 3; 1
točka: 4; 0
točka: 3; 2 | (3, 2) | desno | oranžna
točka: 1,5; 4,5
napis: 2,95; 4,5 | (1,5; 4,5) | sredina | rdeča
podnapis: After branching: x ≤ 1 on the left, x ≥ 2 on the right, no integer points in the strip between them
:::

Two smaller pieces remain, each with its own highest vertex. These vertices are lower or equally high, so the bound never grows as you go deeper in the tree. Somewhere in the pieces the vertex finally coincides with a dot: this is the record. Every piece that lies entirely at or below the height of that dot is put aside without counting the dots in it.

## Drugače: Uporaba v stroki

- **Finance.** Choosing projects with a limited budget, the minimum lot (the quantity below which there is no trading) when buying bonds, and a limit on the number of investments in a portfolio are integer conditions. We write them with binary variables as in Example 4.
- **Forestry.** In a felling plan a binary variable tells us whether a stand is felled in a given period. The condition $x_i + x_j \le 1$ prevents two neighbouring stands from being felled in the same period, which would create too large a clear-cut.
- **Wood industry.** When cutting panels we count how many times each cutting pattern is used. The aim is the smallest number of panels used, and the patterns are repeated a whole number of times.
- **Computer science.** Solvers such as CPLEX, Gurobi, HiGHS and CBC combine branch and bound with cuts and with a fast search for initial solutions. Their output constantly shows the record, the bound and the *gap*.

## Drugače: Bolj natančno

**Cuts.** Let us add to the joinery workshop an inequality derived from the constraints. We multiply the first by $\frac{9}{16}$ and the second by $\frac{1}{16}$ and add them: we get $3x + 2y \le 13.5$. For integer $x, y$ the left-hand side is an integer, so even $3x + 2y \le 13$ holds. This **Chvátal–Gomory cut** removes the point $(1.5, 4.5)$ but no integer points. The method that adds cuts at the nodes of the tree is called *branch and cut*.

**When branching is not needed.** A matrix is **totally unimodular** if every square submatrix of it has determinant $-1$, $0$ or $1$. If $A$ is such a matrix and the vector $b$ is integer, all the vertices of the region $Ax \le b$, $x \ge 0$ are integer points: by Cramer's rule a vertex is calculated by dividing by the determinant $\pm 1$. The maximum flow problem in a network is an example.

**Complexity.** Integer programming is NP-hard in general, and the tree can grow exponentially. Let $n$ be odd and take the constraint $2x_1 + \cdots + 2x_n = n$ with binary $x_j$. There is no integer solution, because the left-hand side is even. But as long as at most $\frac{n-1}{2}$ variables are fixed, the relaxation is still feasible, so the branching must go to a depth of at least $\frac{n+1}{2}$. The tree has at least $2^{(n+1)/2}$ leaves.

**Boundedness is not decoration.** With the condition $2x - 2y = 1$ and non-negative integers $x, y$ there is no solution. Since $x$ and $y$ are not bounded above, the branching never stops. For $\min x$ the optima of the relaxations are, in order, $(0.5, 0)$; $(1, 0.5)$; $(1.5, 1)$ and so on without end.

## Preveri se

? The picture shows the tree for a maximisation program with only integer variables and integer coefficients in $z$. The numbers are the bounds of the relaxations; at node C the relaxation gave an integer solution. The record is 38. How many of the leaves (A, B, C, D) do we still have to branch?
:::risba skica
opis: A tree with a root of bound 41.7. The left child has bound 39.2 and the leaves A with bound 38.9 and C with an integer solution 38. The right child has bound 40.9 and the leaves B with bound 40.5 and D with bound 37.1.
območje: -0,6; -0,9 .. 8; 4,8
enota: 34
črta: 3,5; 4 -> 1,5; 2
črta: 3,5; 4 -> 5,5; 2
črta: 1,5; 2 -> 0,4; 0
črta: 1,5; 2 -> 2,6; 0
črta: 5,5; 2 -> 4,6; 0
črta: 5,5; 2 -> 6,7; 0
točka: 3,5; 4 | 41,7 | nad
točka: 1,5; 2 | 39,2 | levo
točka: 5,5; 2 | 40,9 | desno
točka: 0,4; 0 | A: 38,9 | pod
točka: 2,6; 0 | C: 38 | pod
točka: 4,6; 0 | B: 40,5 | pod
točka: 6,7; 0 | D: 37,1 | pod
podnapis: Bounds of the relaxations in the tree; C is an integer solution
:::
= 1
~ 2 | Round the bound at A down: 38.9 means at most 38, which is no better than the record.
~ 3 | Node D is already closed by the bound 37.1, which is below the record 38, and node A by the rounded bound 38.
~ 4 | Leaf C is an integer solution and therefore closed; for the others compare the bound with the record.
> We branch only B: $40.5$ allows the values $39$ and $40$. A has the rounded bound $38$, D $37$, and C is an integer solution.

? After one hour on an investment plan a solver reports a best solution found of €47.2 million and an upper bound of €48.6 million. What is the relative gap with respect to the solution found, as a percentage? Enter it to two decimal places.
= 2.97 % | 0.03
~ 2.88 % | You divided by the upper bound; the question asks for the share of the solution found.
~ 1.4 % | This is the difference in millions of euros, not a share.
> $\frac{48.6 - 47.2}{47.2} \approx 0.0297$. The optimum is at most about $3\,\%$ above the solution found.

? Why, when $y = \frac{11}{3}$, may we replace the program with the subproblems $y \le 3$ and $y \ge 4$, even though this removes the optimum of the relaxation?
- Because the optimum of the relaxation is never useful.
~ It is useful: its value is a bound. It is just not a feasible solution of the integer program.
+ Because every integer solution has either $y \le 3$ or $y \ge 4$, and the removed strip contains no integer values.
- Because the optimal integer solution is always one of the points with $y = 3$ or $y = 4$.
~ Not true: the optimum can be far from the optimum of the relaxation. In the joinery workshop, in the subproblem $y \le 3$, it was at $y = 2$.
- Because the value of the relaxation does not change.
~ In the subproblems the value usually decreases or stays the same; it is precisely the smaller bounds that make closing possible.
> Branching divides the set of integer solutions into two parts and loses none of them.

? In a minimisation program with exclusively integer cost values a node has the lower bound 128.3. What is the largest value of the current record at which we may close the node?
= 129
~ 128 | For minimisation we round the bound up: a solution in the node costs at least 129.
~ 130 | With the record 130 the node could be hiding a better solution with value 129.
> The solutions in the node cost at least $129$. With a record of $129$ or less there is therefore nothing better in it.

? A pharmacy chain is deciding whether to open a warehouse ($u \in \{0, 1\}$). It can ship $x$ pallets from it, at most $60$. Which constraint ensures that nothing is shipped from a warehouse that is not open, while not restricting an open one any further?
- $x \ge 60u$
~ An open warehouse would have to ship at least $60$ pallets, while a closed one would be allowed to ship anything.
- $u \le 60x$
~ This says that a warehouse with no shipments may not be opened; it does not prevent shipments from a closed warehouse.
+ $x \le 60u$
- $x + u \le 60$
~ When $u = 0$, it allows as many as $60$ pallets, so it does not link the opening decision to the shipments.
> When $u = 0$, it follows that $x \le 0$; when $u = 1$, that $x \le 60$, which already holds.

:::simboli
x, y | integer variables | | | e.g. the number of wardrobes and tables
z | value of the objective function | | | $z^*$ is the optimum of the ILP; for the joinery workshop in hundreds of euros
\bar z, \bar C | optimal value of the linear relaxation | | | an upper bound for a maximum, a lower bound for a minimum
z_r | value of the current record | | | the best integer solution found
z_m | highest bound of the open nodes | | |
g | relative gap | g = \frac{z_m - z_r}{z_r} | – |
x_j | $j$-th variable | | | for projects $0$ or $1$
v | non-integer value of a variable, or the decision on the second run | | | in Example 4 $v \in \{0, 1\}$
u | binary decision on starting up | | | $1$ means yes, $0$ no
C | cost of transport | C = 300x + 140y | € | $C^*$ is the lowest
c_j | cost of the $j$-th project | | | the unit is €$100\,000$
n_j | net present value of the $j$-th project | | | the unit is €$100\,000$
j | index of a variable | | |
P_0 | initial problem (root of the tree) | | | the subproblems are $P_1, P_2, \ldots$
F | start-up cost | | € |
M | upper bound for $x$ | | |
:::

<<RACUN
resi: 5*x+3*y=21, 3*x+5*y=27 | x, y | x=3/2, y=9/2
vrednost: 3*1.5+2*4.5 | 13.5
vrednost: 3*21/5 | 12.6
vrednost: 2*27/5 | 10.8
resi: 5*2+3*y=21 | y | 11/3
enako: 3*2+2*11/3 | 40/3
resi: 5*x+3*3=21 | x | 12/5
enako: 3*12/5+2*3 | 66/5
resi: 3*1+5*y=27 | y | 24/5
enako: 3*1+2*24/5 | 63/5
enako: 3*3+2*2 | 13
enako: 3*2+2*3 | 12
vrednost: 118/25*300 | 1416
vrednost: 300*4+140*1.8 | 1452
enako: 300*4+140*2 | 1480
vrednost: 300*98/25+140*2 | 1456
vrednost: 300*3+140*4.3 | 1502
resi: 5*x+3*y=19, 2*x+6*y=10 | x, y | x=7/2, y=1/2
vrednost: 4*3.5+7*0.5 | 17.5
vrednost: 4*3.8 | 15.2
enako: 4*3+7*2/3 | 50/3
enako: 4*2+7*1 | 15
vrednost: 18+7/8*18 | 33.75
vrednost: 18+6/7*18 | 33.43
vrednost: 22+5/7*13 | 31.29
vrednost: 22+4/7*13 | 29.43
enako: 18+13 | 31
enako: 10*20+25*20 | 700
enako: 40*20-300 | 500
enako: 25*60-900 | 600
enako: 25*20+40*20-1200 | 100
resi: 4*x+6*y=36, 5*x+3*y=26 | x, y | x=8/3, y=38/9
enako: 7*8/3+5*38/9 | 358/9
enako: 7*2+5*14/3 | 112/3
enako: 7*3+5*11/3 | 118/3
enako: 7*17/5+5*3 | 194/5
enako: 7*4+5*2 | 38
resi: 4*x+6*y=36, 5*x+3*y=27 | x, y | x=3, y=4
enako: 41-358/9 | 11/9
enako: 10+8+2+3+4+2 | 29
vrednost: 4.5+5.5+6+4 | 20
enako: 9/16*(5*x+3*y)+1/16*(3*x+5*y) | 3*x+2*y
vrednost: 9/16*21+1/16*27 | 13.5
vrednost: (48.6-47.2)/47.2 | 0.0297
>>
