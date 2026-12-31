---
izvirnik: 7ccde93a8d0b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You already know how to solve systems of two equations in two unknowns by substitution or by adding the equations. In science and engineering, however, the unknowns multiply: the concentrations of several substances in a mixture, the currents in a branched circuit, the forces in a truss, the coefficients when balancing a chemical equation, the flows in a pipeline, the temperatures at the grid points in a simulation of heat conduction. All of these are **systems of linear equations**, often with tens or thousands of unknowns.

So we need a method that:

- works for any number of equations and unknowns,
- is systematic, so that a computer can carry it out too,
- tells us not only the solution, but also **whether** a solution exists and **how many** there are.

This method is **Gaussian elimination**. The key concept that tells us what is going on with the system is the **rank** of a matrix. You will learn to write a system with a matrix, solve it by Gaussian elimination, determine the rank and use it to judge whether the system is solvable.

## Razlaga

**1. Writing the system.** We write a system of $m$ linear equations in $n$ unknowns

$$a_{11}x_1 + a_{12}x_2 + \dots + a_{1n}x_n = b_1, \quad \dots, \quad a_{m1}x_1 + \dots + a_{mn}x_n = b_m$$

as $A\vec{x} = \vec{b}$, where $A = [a_{ij}]$ is the **matrix of the system** ($m \times n$), $\vec{x}$ the column of unknowns and $\vec{b}$ the column of right-hand sides. If we add the column $\vec{b}$ to $A$, we get the **augmented matrix** $[A \mid \vec{b}]$. The system is **homogeneous** if $\vec{b} = \vec{0}$; such a system always has at least the trivial solution $\vec{x} = \vec{0}$.

**2. Elementary row operations.** These do not change the solution set:

1. swapping two rows (equations),
2. multiplying a row by a **non-zero** number,
3. adding a multiple of one row to another row.

Each operation is reversible (we can “undo” it), so from the new system we get exactly the same solutions as from the old one.

**Proposition.** If the system $S'$ is obtained from the system $S$ by an elementary row operation, $S$ and $S'$ have the same solution set.

*Proof.* Let $\vec{x}$ be a solution of $S$. When rows are swapped or a row is multiplied by $\lambda \neq 0$, it is obviously also a solution of $S'$. For the operation $V_i + \mu V_j$ we have $(\vec{a}_i + \mu \vec{a}_j)\cdot\vec{x} = b_i + \mu b_j$, because $\vec{a}_i\cdot\vec{x} = b_i$ and $\vec{a}_j\cdot\vec{x} = b_j$ ($\vec{a}_i$ is the $i$-th row of the matrix $A$). So every solution of $S$ is a solution of $S'$. Since $S$ is obtained from $S'$ by the inverse operation (swapping back, multiplying by $\frac{1}{\lambda}$, $V_i - \mu V_j$), the converse also holds. $\square$

**3. Gaussian elimination.** With these operations we transform the augmented matrix into **row echelon form**:

- all zero rows are at the bottom,
- the first non-zero entry of each row (the **pivot** or leading entry) lies to the right of the pivot of the row above it,
- below each pivot there are only zeros.

Procedure: in the first column we choose a non-zero entry (swapping rows if necessary), use it to “clear” all the entries below it, then move one row down and one column to the right and repeat. At the end we solve the system **from the bottom up** (back substitution). If we continue until every pivot equals $1$ and there are only zeros above it, we get the **reduced row echelon form** (Gauss-Jordan method), from which we read off the solution directly.

**4. Rank.** **Definition.** The **rank** of a matrix $A$, $\operatorname{rang} A$, is the largest number of linearly independent rows of the matrix $A$; it equals the largest number of linearly independent columns. Row operations do not change the rank (the new rows are linear combinations of the old ones and vice versa), so the rank equals the number of non-zero rows (pivots) in any echelon form of the matrix. We have $\operatorname{rang} A \le \min(m, n)$. For a square matrix of order $n$, $\operatorname{rang} A = n$ if and only if $\det A \neq 0$.

**5. Solvability (Kronecker-Capelli theorem).** Let $A$ be a matrix of size $m \times n$, $\vec{b} \in \mathbb{R}^m$ and $r = \operatorname{rang} A$. The system $A\vec{x} = \vec{b}$ is solvable if and only if $\operatorname{rang}[A \mid \vec{b}] = \operatorname{rang} A$. If it is solvable, it has exactly one solution for $r = n$, and infinitely many solutions with $n - r$ free parameters for $r < n$.

*Proof.* Let the columns of the matrix $A$ be $\vec{s}_1, \dots, \vec{s}_n$. Since $A\vec{x} = x_1\vec{s}_1 + \dots + x_n\vec{s}_n$, the system is solvable if and only if $\vec{b}$ is a linear combination of the columns of $A$. This is true if and only if the added column $\vec{b}$ does not increase the largest number of linearly independent columns, that is, when $\operatorname{rang}[A \mid \vec{b}] = \operatorname{rang} A$. We read the number of solutions from the echelon form: there are $r$ pivots, so there are $r$ basic unknowns and $n - r$ free ones; every choice of the free unknowns gives exactly one solution. $\square$

By comparing the ranks we distinguish three cases:

- If $\operatorname{rang}[A \mid \vec{b}] > \operatorname{rang} A$, the system is **not solvable** (inconsistent). In echelon form this shows up as a row $[0 \; 0 \; \cdots \; 0 \mid c]$ with $c \neq 0$, that is, the equation $0 = c$.
- If $\operatorname{rang}[A \mid \vec{b}] = \operatorname{rang} A = n$, the system has **exactly one solution**.
- If $\operatorname{rang}[A \mid \vec{b}] = \operatorname{rang} A = r < n$, the system has **infinitely many solutions**, which depend on $n - r$ free parameters.

The unknowns that correspond to columns with pivots are **basic**, the others are **free**: we give the free ones arbitrary values (parameters $t$, $s$, …) and express the basic ones in terms of them.

**Structure of the solution set.** Let $\vec{x}_p$ be one (particular) solution of the system $A\vec{x} = \vec{b}$. Then $\vec{x}$ is a solution if and only if $\vec{x} = \vec{x}_p + \vec{x}_h$, where $\vec{x}_h$ is a solution of the homogeneous system $A\vec{x} = \vec{0}$. *Proof:* $A(\vec{x} - \vec{x}_p) = \vec{b} - \vec{b} = \vec{0}$, and conversely $A(\vec{x}_p + \vec{x}_h) = \vec{b} + \vec{0} = \vec{b}$. $\square$ A homogeneous system has non-trivial solutions if and only if $\operatorname{rang} A < n$; this is always the case when there are fewer equations than unknowns ($r \le m < n$).

**6. Square systems.** If $m = n$ and $\det A \neq 0$, the system has exactly one solution $\vec{x} = A^{-1}\vec{b}$: the matrix $A$ is invertible, so multiplying $A\vec{x} = \vec{b}$ by $A^{-1}$ from the left gives $\vec{x} = A^{-1}\vec{b}$, and this really is a solution. The components are given by **Cramer's rule** $x_i = \frac{\det A_i}{\det A}$, where we get $A_i$ from $A$ by replacing the $i$-th column with $\vec{b}$. If $\det A = 0$, the system has no solution or has infinitely many; which of these holds is decided by comparing the ranks. A homogeneous square system has a non-trivial solution if and only if $\det A = 0$.

**7. Geometric picture.** An equation in three unknowns represents a plane in space. Three planes can meet at one point (one solution) or in a common line (infinitely many solutions, one parameter), or they may have no common point (e.g. two are parallel; no solution).

## Rešeni primeri

### Example 1 (easier)

A laboratory technician wants to prepare $600\,\mathrm{g}$ of a solution with a mass fraction of salt of $20\,\%$ by mixing a solution with a mass fraction of $10\,\%$ and a solution with a mass fraction of $40\,\%$. How much of each is needed? Solve the system by Gaussian elimination of the augmented matrix.

**Podatki:** total mass $600\,\mathrm{g}$, target mass fraction $20\,\%$, mass fractions of the starting solutions $10\,\%$ and $40\,\%$
**Iščemo:** the masses $x$ ($10\,\%$ solution) and $y$ ($40\,\%$ solution)

:::formula
Mass balance: $x + y = 600$; salt balance: $0.10\,x + 0.40\,y = 0.20 \cdot 600$. Augmented matrix $[A \mid \vec{b}]$ and row operations.
:::

**Rešitev:**

1. Mass of salt in the mixture: $0.20 \cdot 600\,\mathrm{g} = 120\,\mathrm{g}$. System: $x + y = 600$; $0.1x + 0.4y = 120$.
2. Augmented matrix: $\left[\begin{array}{cc|c} 1 & 1 & 600 \\ 0.1 & 0.4 & 120 \end{array}\right]$.
3. We multiply the second row by $10$: $\left[\begin{array}{cc|c} 1 & 1 & 600 \\ 1 & 4 & 1200 \end{array}\right]$.
4. We subtract the first row from the second: $\left[\begin{array}{cc|c} 1 & 1 & 600 \\ 0 & 3 & 600 \end{array}\right]$, so $3y = 600$ and $y = 200$.
5. Back substitution: $x = 600 - 200 = 400$.
6. Check: $0.1 \cdot 400 + 0.4 \cdot 200 = 40 + 80 = 120$.
7. Answer: $400\,\mathrm{g}$ of the solution with $10\,\%$ salt and $200\,\mathrm{g}$ of the solution with $40\,\%$ salt must be mixed.

### Example 2

Solve the system by Gaussian elimination and determine the rank of the matrix of the system:
$x + y + z = 6$, $2x - y + z = 3$, $x + 2y - z = 2$.

**Podatki:** the equations $x + y + z = 6$, $2x - y + z = 3$, $x + 2y - z = 2$ (three equations, three unknowns)
**Iščemo:** the solution $(x, y, z)$ and $\operatorname{rang} A$

:::formula
Echelon form by row operations, then back substitution. One solution if $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = n$.
:::

**Rešitev:**

1. $\left[\begin{array}{ccc|c} 1 & 1 & 1 & 6 \\ 2 & -1 & 1 & 3 \\ 1 & 2 & -1 & 2 \end{array}\right]$
2. $V_2 - 2V_1$ and $V_3 - V_1$: $\left[\begin{array}{ccc|c} 1 & 1 & 1 & 6 \\ 0 & -3 & -1 & -9 \\ 0 & 1 & -2 & -4 \end{array}\right]$.
3. We swap $V_2$ and $V_3$ (the pivot $1$ is more convenient): $\left[\begin{array}{ccc|c} 1 & 1 & 1 & 6 \\ 0 & 1 & -2 & -4 \\ 0 & -3 & -1 & -9 \end{array}\right]$.
4. $V_3 + 3V_2$: $\left[\begin{array}{ccc|c} 1 & 1 & 1 & 6 \\ 0 & 1 & -2 & -4 \\ 0 & 0 & -7 & -21 \end{array}\right]$. Three pivots, so $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = 3 = n$.
5. Back substitution: $-7z = -21$, $z = 3$; $y - 2 \cdot 3 = -4$, $y = 2$; $x + 2 + 3 = 6$, $x = 1$.
6. Check: $2 \cdot 1 - 2 + 3 = 3$ and $1 + 4 - 3 = 2$.
7. Answer: the rank of the matrix of the system is $3$, and the system has exactly one solution $x = 1$, $y = 2$, $z = 3$.

### Example 3 (harder)

Depending on the real parameters $a$ and $b$, investigate the solvability of the system
$x + 2y - z = 1$, $2x + 5y + z = 4$, $x + 3y + az = b$.
When does the system have exactly one solution, when none and when infinitely many? In all the solvable cases write down the solutions.

**Podatki:** the equations $x + 2y - z = 1$, $2x + 5y + z = 4$, $x + 3y + az = b$, parameters $a, b \in \mathbb{R}$
**Iščemo:** the conditions on $a$ and $b$ for each type of solvability, and the solutions

:::formula
Kronecker-Capelli: solvable $\iff \operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}]$; the number of free parameters is $n - r$.
:::

**Rešitev:**

1. $\left[\begin{array}{ccc|c} 1 & 2 & -1 & 1 \\ 2 & 5 & 1 & 4 \\ 1 & 3 & a & b \end{array}\right]$
2. $V_2 - 2V_1$ and $V_3 - V_1$: $\left[\begin{array}{ccc|c} 1 & 2 & -1 & 1 \\ 0 & 1 & 3 & 2 \\ 0 & 1 & a + 1 & b - 1 \end{array}\right]$.
3. $V_3 - V_2$: $\left[\begin{array}{ccc|c} 1 & 2 & -1 & 1 \\ 0 & 1 & 3 & 2 \\ 0 & 0 & a - 2 & b - 3 \end{array}\right]$. We have only added multiples of rows, which does not change the determinant, so $\det A = 1 \cdot 1 \cdot (a - 2) = a - 2$.
4. **Case $a \neq 2$:** three pivots, $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = 3 = n$, exactly one solution for every $b$. Back substitution: $z = \frac{b - 3}{a - 2}$, $y = 2 - 3z$, $x = 1 - 2y + z = 1 - 4 + 6z + z = -3 + 7z$.
5. Check for $a = 3$, $b = 4$: $z = 1$, $y = -1$, $x = 4$; $4 - 2 - 1 = 1$, $8 - 5 + 1 = 4$, $4 - 3 + 3 = 4$.
6. **Case $a = 2$, $b \neq 3$:** the last row means $0 = b - 3 \neq 0$; $\operatorname{rang} A = 2 < 3 = \operatorname{rang}[A \mid \vec{b}]$, so the system is not solvable.
7. **Case $a = 2$, $b = 3$:** the ranks are equal, $2 < 3$, one free parameter. We take $z = t$. From the second row $y = 2 - 3t$, from the first $x = 1 - 2y + z = 1 - 4 + 6t + t = -3 + 7t$.
8. Check in the third equation ($a = 2$, $b = 3$): $(-3 + 7t) + 3(2 - 3t) + 2t = -3 + 6 + 7t - 9t + 2t = 3$, for every $t$.
9. Answer: for $a \neq 2$ the system has exactly one solution $\left(-3 + 7z,\ 2 - 3z,\ z\right)$ with $z = \frac{b - 3}{a - 2}$; for $a = 2$, $b \neq 3$ it is not solvable; for $a = 2$, $b = 3$ it has infinitely many solutions $(x, y, z) = (-3 + 7t,\ 2 - 3t,\ t)$, $t \in \mathbb{R}$, and the three planes meet in a line.

## Pogoste napake

- **Multiplying a row by $0$.** This is not an allowed operation, because it deletes an equation and changes the solution set. Only multiplication by a non-zero number is allowed.
- **Forgotten right-hand column.** We carry out the operation on the left-hand side but forget to change the right-hand side. Always work with the augmented matrix $[A \mid \vec{b}]$ and calculate the whole row.
- **A row $[0 \; 0 \; 0 \mid 0]$ means “no solution”.** No: it is only a redundant equation ($0 = 0$). Only a row $[0 \; 0 \; 0 \mid c]$ with $c \neq 0$ means a contradiction.
- **Counting the free parameters wrongly.** The number of parameters is $n - r$ (unknowns minus rank), not the number of zero rows.
- **“More equations than unknowns, so there is no solution.”** The number of equations alone does not decide; some equations may be dependent. The comparison of the ranks decides.
- **Dividing by a parameter without checking.** If you divide by $a - 2$ in a system with a parameter, you must treat the case $a = 2$ separately (in Example 3 it splits further into $b = 3$ and $b \neq 3$).

## Povzetek

- We write a system as $A\vec{x} = \vec{b}$ and work with the augmented matrix $[A \mid \vec{b}]$.
- Elementary row operations (swapping, multiplying by $\lambda \neq 0$, adding a multiple) do not change the solutions.
- Gaussian elimination: echelon form, then back substitution; Gauss-Jordan: reduced form.
- The rank is the number of pivots in the echelon form.
- Kronecker-Capelli: solvable $\iff \operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = r$; for $r = n$ one solution, for $r < n$ infinitely many solutions with $n - r$ parameters.
- A square system with $\det A \neq 0$ has exactly one solution.

## Za izpit

You need to be able to state:

- the definition of the rank of a matrix and why elementary row operations do not change it,
- the proposition that elementary row operations preserve the solution set, with a proof,
- the Kronecker-Capelli theorem with all the cases ($r = n$, $r < n$, contradiction) and the proof by means of a linear combination of the columns,
- the structure of the solution set $\vec{x} = \vec{x}_p + \vec{x}_h$ with a proof,
- when a homogeneous system has a non-trivial solution ($\operatorname{rang} A < n$; for a square one $\det A = 0$),
- why a square system with $\det A \neq 0$ has exactly one solution, and Cramer's rule.

### Task 1

The following system with parameters $\lambda, \mu \in \mathbb{R}$ is given:
$x_1 + x_2 + x_3 + x_4 = 2$, $x_1 + 2x_2 + 3x_3 + 4x_4 = 5$, $2x_1 + 3x_2 + 4x_3 + \lambda x_4 = \mu$.

a) Depending on $\lambda$ and $\mu$, determine $\operatorname{rang} A$ and $\operatorname{rang}[A \mid \vec{b}]$, and write down the general solution when the system is solvable.
b) For $\lambda = 5$ and $\mu = 7$ find the solution for which $x_1 = 0$ and $x_2 = 0$.

**Rešitev:**

1. $\left[\begin{array}{cccc|c} 1 & 1 & 1 & 1 & 2 \\ 1 & 2 & 3 & 4 & 5 \\ 2 & 3 & 4 & \lambda & \mu \end{array}\right]$; $V_2 - V_1$ and $V_3 - 2V_1$: $\left[\begin{array}{cccc|c} 1 & 1 & 1 & 1 & 2 \\ 0 & 1 & 2 & 3 & 3 \\ 0 & 1 & 2 & \lambda - 2 & \mu - 4 \end{array}\right]$.
2. $V_3 - V_2$: $\left[\begin{array}{cccc|c} 1 & 1 & 1 & 1 & 2 \\ 0 & 1 & 2 & 3 & 3 \\ 0 & 0 & 0 & \lambda - 5 & \mu - 7 \end{array}\right]$.
3. **$\lambda \neq 5$:** the pivots are in columns $1$, $2$ and $4$, $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = 3$ for every $\mu$, and there is $4 - 3 = 1$ free parameter. From the last row $x_4 = q$, where $q = \frac{\mu - 7}{\lambda - 5}$; $x_3 = t$; $x_2 = 3 - 2t - 3q$; $x_1 = 2 - (3 - 2t - 3q) - t - q = -1 + t + 2q$.
4. Check in the third equation: $2(-1 + t + 2q) + 3(3 - 2t - 3q) + 4t + \lambda q = 7 + (\lambda - 5)q = 7 + \mu - 7 = \mu$.
5. **$\lambda = 5$, $\mu \neq 7$:** the last row means $0 = \mu - 7 \neq 0$; $\operatorname{rang} A = 2 < 3 = \operatorname{rang}[A \mid \vec{b}]$, so the system is not solvable.
6. **$\lambda = 5$, $\mu = 7$:** the last row is zero, $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = 2$, and there are $4 - 2 = 2$ free parameters: $x_3 = t$, $x_4 = s$, $x_2 = 3 - 2t - 3s$, $x_1 = 2 - (3 - 2t - 3s) - t - s = -1 + t + 2s$.
7. b) We require $-1 + t + 2s = 0$ and $3 - 2t - 3s = 0$. From the first $t = 1 - 2s$; we substitute into the second: $3 - 2 + 4s - 3s = 0$, so $s = -1$ and $t = 3$.
8. Check of the solution $(0, 0, 3, -1)$: $3 - 1 = 2$, $9 - 4 = 5$, $12 - 5 = 7$.
9. Answer: for $\lambda \neq 5$ we have $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = 3$ and the solutions are $(-1 + t + 2q,\ 3 - 2t - 3q,\ t,\ q)$ with $q = \frac{\mu - 7}{\lambda - 5}$, $t \in \mathbb{R}$; for $\lambda = 5$, $\mu \neq 7$ the system is not solvable; for $\lambda = 5$, $\mu = 7$ both ranks are $2$ and the solutions are $(-1 + t + 2s,\ 3 - 2t - 3s,\ t,\ s)$, $t, s \in \mathbb{R}$. The required solution in b) is $(0, 0, 3, -1)$.

### Task 2

State the Kronecker-Capelli theorem precisely and prove that the system $A\vec{x} = \vec{b}$ is solvable if and only if $\operatorname{rang}[A \mid \vec{b}] = \operatorname{rang} A$. Then justify whether a system of three equations in five unknowns can have exactly one solution, and whether a homogeneous system of this kind can have only the trivial solution.

**Rešitev:**

1. Theorem: let $A$ be an $m \times n$ matrix and $\vec{b} \in \mathbb{R}^m$. The system is solvable if and only if $\operatorname{rang}[A \mid \vec{b}] = \operatorname{rang} A = r$; then it has exactly one solution for $r = n$, and infinitely many solutions with $n - r$ parameters for $r < n$.
2. Proof: $A\vec{x} = x_1\vec{s}_1 + \dots + x_n\vec{s}_n$, where $\vec{s}_j$ are the columns of the matrix $A$. A solution exists if and only if $\vec{b}$ is a linear combination of the columns.
3. If $\vec{b}$ is a linear combination of the columns, the added column is not linearly independent of them and the rank does not increase. If it is not, a maximal independent set of columns of $A$ with $\vec{b}$ added is still independent, so $\operatorname{rang}[A \mid \vec{b}] = \operatorname{rang} A + 1$. $\square$
4. A system of three equations in five unknowns: $r \le \min(3, 5) = 3 < 5$. If it is solvable, it has at least $5 - 3 = 2$ free parameters, so infinitely many solutions; it cannot have exactly one solution (but it can be inconsistent).
5. A homogeneous system is always solvable ($\vec{x} = \vec{0}$), and since $r \le 3 < 5$, it also has non-trivial solutions.
6. Answer: such a system cannot have exactly one solution; a homogeneous system of this kind always has non-trivial solutions.

## Drugače: Na sliki

With two unknowns, each equation is a line in the plane. There are three possibilities:

:::risba skica
opis: Three small pictures with two lines each. On the left the lines cross at one point, the intersection: one solution. In the middle the lines are parallel and distinct: no solution. On the right the lines coincide and one thick line is drawn: infinitely many solutions.
območje: 0; 0 .. 22; 6
črta: 1; 1,4 -> 5; 4,6 | modra
črta: 1; 4,6 -> 5; 1,4 | oranžna
točka: 3; 3
napis: 3; 5,4 | one solution
napis: 3; 0,6 | intersection
črta: 8,5; 1,6 -> 12,5; 3,2 | modra
črta: 8,5; 2,8 -> 12,5; 4,4 | oranžna
napis: 10,5; 5,4 | no solution
napis: 10,5; 0,6 | parallel
črta: 16; 1,6 -> 20; 4 | modra debelo
črta: 16; 1,6 -> 20; 4 | oranžna črtkano
napis: 18; 5,4 | infinitely many solutions
napis: 18; 0,6 | the lines coincide
:::

- The lines intersect: $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = 2$.
- The lines are parallel and distinct: $\operatorname{rang} A = 1$, $\operatorname{rang}[A \mid \vec{b}] = 2$.
- The lines coincide: both ranks are $1$, one free parameter.

With three unknowns the equations are planes. In Example 3, for $a \neq 2$ the three planes intersect at one point. For $a = 2$ we have $\operatorname{rang} A = 2$: when $b = 3$ the three planes pass through the same line (like the pages of an open book around its spine), and when $b \neq 3$ each pair of planes intersects in its own line, but all three together have no common point (like the three side faces of a triangular prism).

## Drugače: Uporaba v stroki

**Balancing a chemical equation.** For the combustion of propane we look for the coefficients in $a\,\mathrm{C_3H_8} + b\,\mathrm{O_2} \to c\,\mathrm{CO_2} + d\,\mathrm{H_2O}$. Conservation of atoms gives a homogeneous system: carbon $3a = c$, hydrogen $8a = 2d$, oxygen $2b = 2c + d$. There are four unknowns and the rank of the matrix of the system is $3$, so there is one free parameter: the solutions are multiples of a single one. We choose $a = 1$: $c = 3$, $d = 4$, $2b = 6 + 4 = 10$, $b = 5$. The equation $\mathrm{C_3H_8} + 5\,\mathrm{O_2} \to 3\,\mathrm{CO_2} + 4\,\mathrm{H_2O}$ is balanced, and the free parameter tells us that all the coefficients can be multiplied by the same number.

**Spectrophotometric analysis of a mixture.** By the Beer-Lambert law the absorbance of a mixture is the sum of the contributions of its components: at the wavelength $\lambda_i$ it is $A_i = \ell\sum_j \varepsilon_{ij} c_j$, where $\ell$ is the path length of the cuvette and $\varepsilon_{ij}$ the molar absorption coefficient of the $j$-th component. If we measure the absorbance at as many wavelengths as there are components, we get a square system for the concentrations $c_j$. If the spectra of two components are almost proportional, the matrix is almost singular and the system is ill-conditioned: a small measurement error in the absorbance greatly changes the calculated concentrations. In the laboratory we therefore choose wavelengths at which the spectra differ as much as possible.

**Stoichiometry of reaction systems.** In a reactor with several simultaneous reactions we write the stoichiometric coefficients in a matrix (the rows are reactions, the columns substances). The number of independent reactions is the rank of this matrix; we need to follow only that many extents of reaction, and the rest of the composition follows from the mass balances.

**Mass balances of processes.** In mixing, distillation or extraction, each component gives a linear balance at each node of the process flow diagram (in = out). From the rank of the system the engineer finds out whether the measured streams are enough to calculate the unmeasured ones, or whether a measuring point needs to be added.

## Drugače: Korak za korakom s številkami

Solve $3x + 2y = 7$, $x - y = -1$ by the Gauss-Jordan method.

1. Augmented matrix: $\left[\begin{array}{cc|c} 3 & 2 & 7 \\ 1 & -1 & -1 \end{array}\right]$.
2. We swap the rows so that the pivot is $1$: $\left[\begin{array}{cc|c} 1 & -1 & -1 \\ 3 & 2 & 7 \end{array}\right]$.
3. $V_2 - 3V_1$: $3 - 3 = 0$, $2 - 3 \cdot (-1) = 5$, $7 - 3 \cdot (-1) = 10$. We get $\left[\begin{array}{cc|c} 1 & -1 & -1 \\ 0 & 5 & 10 \end{array}\right]$.
4. $V_2 : 5$: $\left[\begin{array}{cc|c} 1 & -1 & -1 \\ 0 & 1 & 2 \end{array}\right]$.
5. $V_1 + V_2$ (a zero above the pivot): $\left[\begin{array}{cc|c} 1 & 0 & 1 \\ 0 & 1 & 2 \end{array}\right]$.
6. We read off: $x = 1$, $y = 2$.
7. Check: $3 \cdot 1 + 2 \cdot 2 = 7$ and $1 - 2 = -1$. The rank is $2 = n$, so there is only one solution.

The same procedure with the matrix $[A \mid I]$ instead of $[A \mid \vec{b}]$ gives the inverse matrix $A^{-1}$.

## Drugače: Bolj natančno

**Why row operations preserve the solutions.** Every elementary operation is multiplication from the left by an invertible **elementary matrix** $E$. From $A\vec{x} = \vec{b}$ it follows that $EA\vec{x} = E\vec{b}$, and multiplying this by $E^{-1}$ gives $A\vec{x} = \vec{b}$ again. So the systems are equivalent. Gaussian elimination gives $PA = LU$ (a permutation matrix, a lower and an upper triangular matrix), which is the basis of numerical libraries.

**Structure of the solution set.** Let $\vec{x}_p$ be one (particular) solution of the system $A\vec{x} = \vec{b}$. Then every solution has the form $\vec{x} = \vec{x}_p + \vec{x}_h$, where $\vec{x}_h$ is a solution of the homogeneous system $A\vec{x} = \vec{0}$. Proof: $A(\vec{x} - \vec{x}_p) = \vec{b} - \vec{b} = \vec{0}$. The solutions of the homogeneous system form a vector subspace (the kernel, $\ker A$) of dimension $n - \operatorname{rang} A$ (rank-nullity theorem). In Example 3 ($a = 2$, $b = 3$) we have $\vec{x}_p = (-3, 2, 0)$, and the kernel is the line spanned by $(7, -3, 1)$.

**The Kronecker-Capelli theorem.** $A\vec{x} = \vec{b}$ is solvable if and only if $\vec{b}$ is a linear combination of the columns of the matrix $A$, since $A\vec{x} = x_1\vec{s}_1 + \dots + x_n\vec{s}_n$ ($\vec{s}_j$ are the columns). This means that adding the column $\vec{b}$ does not increase the dimension of the column space, so $\operatorname{rang}[A \mid \vec{b}] = \operatorname{rang} A$.

**A numerical note.** In floating-point calculations we choose as pivot the entry with the largest absolute value in the column (**partial pivoting**), because dividing by a very small pivot greatly magnifies rounding errors. Systems with an almost singular matrix (the rows are almost linearly dependent) are **ill-conditioned**: a small change in the data (e.g. a measurement error) causes a large change in the solution. A small determinant alone does not mean this: the matrix $0.1\,I$ of order $10$ has $\det = 10^{-10}$, yet it is perfectly conditioned.

## Preveri se

? After Gaussian elimination a system has $\operatorname{rang} A = 2$ and $\operatorname{rang}[A \mid \vec{b}] = 3$. What is true?
- The system has exactly one solution.
- The system has infinitely many solutions with one parameter.
+ The system is not solvable.
> The rank of the augmented matrix is larger, which means a row of the form $0 = c$ with $c \neq 0$, that is, a contradiction.

? A system with $4$ unknowns has $\operatorname{rang} A = \operatorname{rang}[A \mid \vec{b}] = 2$. How many free parameters does the general solution have?
- $0$
+ $2$
- $4$
> The number of free parameters is $n - r = 4 - 2 = 2$.

? Which operation on the augmented matrix is **not** allowed?
- swapping two rows
- adding three times the first row to the second row
+ multiplying a row by $0$
> Multiplication by $0$ deletes an equation and cannot be undone, so it can change the solution set.

? What is the solution of the system $x + y = 5$, $x - y = 1$?
- $x = 2$, $y = 3$
+ $x = 3$, $y = 2$
- $x = 4$, $y = 1$
> We add the equations: $2x = 6$, $x = 3$, then $y = 5 - 3 = 2$. Check: $3 - 2 = 1$.

:::simboli
a_{11}, a_{12}, a_{1n}, a_{m1}, a_{mn} | coefficients of the system (entries of the matrix A) | | | aᵢⱼ: i-th equation, j-th unknown
x_1, x_2, x_n | unknowns of the system | | |
b_1, b_m | right-hand sides of the equations | | |
x | mass of the solution with mass fraction 10 % (Example 1) | | g | elsewhere an unknown of the system without a unit
y | mass of the solution with mass fraction 40 % (Example 1) | | g | elsewhere an unknown of the system without a unit
A | matrix of the system | | | size m × n
\vec{b} | column of right-hand sides | | |
n | number of unknowns | | |
r | rank of the matrix of the system | r = \operatorname{rang} A | | n − r is the number of free parameters
:::
