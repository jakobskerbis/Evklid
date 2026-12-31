---
izvirnik: 2903eccc2d7a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Two groups visit a planetarium. The first buys $3$ student tickets and $2$ standard tickets and pays €$27$. The second buys $1$ student ticket and $4$ standard tickets and pays €$34$. How much does each ticket cost?

This is a system of two linear equations. With Gaussian elimination you would solve it in a few lines. But what if the cashier got new amounts every day and wanted a formula into which the numbers are simply substituted? Such a formula exists. It writes the solution as a **quotient of two determinants**: a student ticket costs $\dfrac{40}{10} = 4$ euros, a standard one $\dfrac{75}{10} = 7.5$ euros. Where $40$, $75$ and $10$ come from is explained by **Cramer's rule**.

The rule is useful when the system is small, when it contains parameters or when you need only one unknown. It is also a bridge between three things you already know: systems, determinants and the inverse matrix.

## Razlaga

**1. Old and new side by side.** We write a system of $n$ equations with $n$ unknowns in matrix form as $A\vec{x} = \vec{b}$. Here $A$ is the square matrix of coefficients, $\vec{x}$ the column of unknowns and $\vec{b}$ the column of right-hand sides. So far you know two ways to the solution.

| | Gaussian elimination | inverse matrix | Cramer's rule |
|---|---|---|---|
| what you get | numbers, step by step | $\vec{x} = A^{-1}\vec{b}$ | each $x_i$ separately, by a formula |
| for which $A$ | any, even non-square | square, $\det A \neq 0$ | square, $\det A \neq 0$ |
| when $\det A = 0$ | tells you whether there is no solution or infinitely many | does not work | tells you nothing |

So Cramer's rule is a relative of the inverse matrix: the same condition, but without calculating the whole of $A^{-1}$.

**2. What happens in elimination.** Take a general $2 \times 2$ system:

$$a_{11}x_1 + a_{12}x_2 = b_1, \qquad a_{21}x_1 + a_{22}x_2 = b_2.$$

We multiply the first equation by $a_{22}$ and the second by $a_{12}$, and subtract them. The unknown $x_2$ disappears:

$$(a_{11}a_{22} - a_{12}a_{21})\,x_1 = b_1 a_{22} - a_{12} b_2.$$

On the left stands $\det A$. On the right stands the determinant of the matrix you get from $A$ when **you replace the first column with the column $\vec{b}$**:

$$b_1 a_{22} - a_{12} b_2 = \begin{vmatrix} b_1 & a_{12} \\ b_2 & a_{22} \end{vmatrix}.$$

If you eliminate $x_1$ in the same way, you get $\det A \cdot x_2$ on the left and, on the right, the determinant with the **second** column replaced. The difference between elimination and Cramer is only in the notation: elimination carries out the steps, Cramer reads off their result.

**3. The rule.** Let $A_i$ denote the matrix $A$ in which we replace the $i$th column with $\vec{b}$. If $A$ is square and $\det A \neq 0$, the system has exactly one solution and

$$x_i = \frac{\det A_i}{\det A}, \qquad i = 1, \ldots, n.$$

For the planetarium $\det A = 3 \cdot 4 - 2 \cdot 1 = 10$, $\det A_1 = 27 \cdot 4 - 2 \cdot 34 = 40$ and $\det A_2 = 3 \cdot 34 - 27 \cdot 1 = 75$.

:::premisli
A $3 \times 3$ system has $\det A = 5$, and the right-hand side is $\vec{b} = \vec{0}$ (a homogeneous system). Predict the solution without calculating anything.
---
Every $A_i$ has a column of zeros only, so $\det A_i = 0$. It follows that $x_1 = x_2 = x_3 = 0$: because $\det A \neq 0$, a homogeneous system has only the trivial solution.
:::

**4. The matrix view.** The product $A\vec{x}$ is a linear combination of the columns $\vec{a}_1, \ldots, \vec{a}_n$ of the matrix $A$:

$$\vec{b} = x_1\vec{a}_1 + x_2\vec{a}_2 + \cdots + x_n\vec{a}_n.$$

So solving the system means: with what weights do we build $\vec{b}$ from the columns of $A$? The condition $\det A \neq 0$ means that the columns are linearly independent (the rank of $A$ is $n$). Then there is only one way of writing $\vec{b}$ in terms of them. When we put $\vec{b}$ in the place of $\vec{a}_i$, the determinant “measures” exactly the weight $x_i$. A rigorous proof is in the section “More precisely”.

**5. When $\det A = 0$.** The formula would require division by zero, so the rule does not hold. The system then has either no solution or infinitely many. Which of the two, you find out by Gaussian elimination or by comparing the ranks of $A$ and of the augmented matrix $[A \mid \vec{b}]$.

**6. The cost.** For an $n \times n$ system you need $n + 1$ determinants of order $n$. For $n = 2$ or $n = 3$ this is quick. For large systems elimination is much cheaper, so computers do not use Cramer's rule.

:::premisli
We multiply all the equations of a $3 \times 3$ system by $2$, so we replace $A$ with $2A$ and $\vec{b}$ with $2\vec{b}$. What happens to $\det A$, to $\det A_i$ and to the solution?
---
Both determinants are multiplied by $2^3 = 8$, since each of the three rows is multiplied by $2$. The quotient stays the same, so the solution is the same. It has to be so, since the multiplied equations describe the same system.
:::

## Rešeni primeri

### Example 1 (easier): a system of two equations

Solve the system $3x - 2y = 4$, $x + 4y = 13$.

**Podatki:** $A = \begin{pmatrix} 3 & -2 \\ 1 & 4 \end{pmatrix}$, $\vec{b} = \begin{pmatrix} 4 \\ 13 \end{pmatrix}$
**Iščemo:** $x$ and $y$

:::formula
$x = \dfrac{\det A_1}{\det A}$, $y = \dfrac{\det A_2}{\det A}$
:::

**Rešitev:**

1. $\det A = 3 \cdot 4 - (-2) \cdot 1 = 14$. It is not zero, so we may use the rule.
2. We replace the first column with $\vec{b}$: $\det A_1 = 4 \cdot 4 - (-2) \cdot 13 = 42$.
3. We replace the second column with $\vec{b}$: $\det A_2 = 3 \cdot 13 - 4 \cdot 1 = 35$.
4. $x = \dfrac{42}{14} = 3$ and $y = \dfrac{35}{14} = 2.5$.
5. Check in the second equation: $3 + 4 \cdot 2.5 = 13$. It holds.
6. Answer: the solution is $x = 3$, $y = 2.5$.

### Example 2: three types of satellite

A rocket carries small satellites of three sizes with rounded masses $x$, $y$ and $z$ (in kg). For the first launch they loaded $2$ small ones, $1$ medium one and $1$ large one, $8\,\mathrm{kg}$ in total. For the second, $1$ small one, $3$ medium ones and $2$ large ones, $15\,\mathrm{kg}$ in total. For the third, $3$ small ones, $1$ medium one and $2$ large ones, $13\,\mathrm{kg}$ in total. What are the masses?

**Podatki:** $2x + y + z = 8$, $x + 3y + 2z = 15$, $3x + y + 2z = 13$ (right-hand sides in kg)
**Iščemo:** the masses $x$, $y$, $z$

:::formula
$x = \dfrac{\det A_1}{\det A}$, $y = \dfrac{\det A_2}{\det A}$, $z = \dfrac{\det A_3}{\det A}$; we expand the $3 \times 3$ determinants along the first row
:::

**Rešitev:**

1. $\det A = \begin{vmatrix} 2 & 1 & 1 \\ 1 & 3 & 2 \\ 3 & 1 & 2 \end{vmatrix} = 2 \cdot 4 - 1 \cdot (-4) + 1 \cdot (-8) = 4$. It is not zero, so there is only one solution.
2. $\det A_1 = \begin{vmatrix} 8 & 1 & 1 \\ 15 & 3 & 2 \\ 13 & 1 & 2 \end{vmatrix} = 8 \cdot 4 - 1 \cdot 4 + 1 \cdot (-24) = 4$.
3. $\det A_2 = \begin{vmatrix} 2 & 8 & 1 \\ 1 & 15 & 2 \\ 3 & 13 & 2 \end{vmatrix} = 2 \cdot 4 - 8 \cdot (-4) + 1 \cdot (-32) = 8$.
4. $\det A_3 = \begin{vmatrix} 2 & 1 & 8 \\ 1 & 3 & 15 \\ 3 & 1 & 13 \end{vmatrix} = 2 \cdot 24 - 1 \cdot (-32) + 8 \cdot (-8) = 16$.
5. $x = \dfrac{4}{4} = 1$, $y = \dfrac{8}{4} = 2$, $z = \dfrac{16}{4} = 4$.
6. Check in the third equation: $3 \cdot 1 + 2 + 2 \cdot 4 = 13$. It holds.
7. Answer: a small satellite has a mass of $1\,\mathrm{kg}$, a medium one $2\,\mathrm{kg}$, a large one $4\,\mathrm{kg}$.

### Example 3 (harder): a system with a parameter

For which real $a$ does the system $ax + y = 1$, $x + ay = 2$ have exactly one solution? Write it down and calculate it for $a = 3$.

**Podatki:** $A = \begin{pmatrix} a & 1 \\ 1 & a \end{pmatrix}$, $\vec{b} = \begin{pmatrix} 1 \\ 2 \end{pmatrix}$, parameter $a \in \mathbb{R}$
**Iščemo:** the condition on $a$, then $x(a)$, $y(a)$ and the values at $a = 3$

:::formula
Exactly one solution $\iff \det A \neq 0$; then $x = \dfrac{\det A_1}{\det A}$, $y = \dfrac{\det A_2}{\det A}$
:::

**Rešitev:**

1. $\det A = a^2 - 1$. This is zero at $a = 1$ and $a = -1$, so we require $a \neq \pm 1$.
2. $\det A_1 = \begin{vmatrix} 1 & 1 \\ 2 & a \end{vmatrix} = a - 2$ and $\det A_2 = \begin{vmatrix} a & 1 \\ 1 & 2 \end{vmatrix} = 2a - 1$.
3. For $a \neq \pm 1$: $x = \dfrac{a - 2}{a^2 - 1}$, $y = \dfrac{2a - 1}{a^2 - 1}$. The formula holds for all such $a$ at once; elimination would require working with the parameter in every step.
4. At $a = 3$: $\det A = 8$, $x = \dfrac{1}{8} = 0.125$, $y = \dfrac{5}{8} = 0.625$.
5. At $a = 1$ we get $x + y = 1$ and $x + y = 2$, which is a contradiction. At $a = -1$ we get $-x + y = 1$ and $x - y = 2$, again a contradiction. Cramer does not help here; we had to check separately.
6. Answer: there is only one solution exactly for $a \neq \pm 1$; at $a = 3$ it is $x = 0.125$, $y = 0.625$. At $a = \pm 1$ there is no solution.

### Example 4: your turn – the track of an asteroid

In three images of the sky taken at times $t = -1$, $t = 1$ and $t = 2$ (in hours) an asteroid lies at heights $y = 4$, $y = 2$ and $y = 7$ (in arcminutes). We describe its path in the images by the parabola $y = pt^2 + qt + r$. What is the coefficient $p$? You do not need the other two.

**Podatki:** points $(-1, 4)$, $(1, 2)$, $(2, 7)$; system $p - q + r = 4$, $p + q + r = 2$, $4p + 2q + r = 7$
**Iščemo:** the coefficient $p$

:::formula
$p = \dfrac{\det A_1}{\det A}$
:::

**Rešitev:**

1. Each point gives one equation, so $A = \begin{pmatrix} 1 & -1 & 1 \\ 1 & 1 & 1 \\ 4 & 2 & 1 \end{pmatrix}$ and $\vec{b} = \begin{pmatrix} 4 \\ 2 \\ 7 \end{pmatrix}$.
2. $\det A = 1 \cdot (-1) - (-1) \cdot (-3) + 1 \cdot (-2) = -6$. It is not zero, so there is only one parabola.
3. For $p$ you need only $\det A_1$ as well: replace the first column with $\vec{b}$ and calculate it yourself.

:::premisli
What are $\det A_1$ and $p$?
---
$\det A_1 = \begin{vmatrix} 4 & -1 & 1 \\ 2 & 1 & 1 \\ 7 & 2 & 1 \end{vmatrix} = 4 \cdot (-1) + 1 \cdot (-5) + 1 \cdot (-3) = -12$, so $p = \dfrac{-12}{-6} = 2$. This is the advantage of Cramer: you get one unknown with two determinants.
:::

## Pogoste napake

- **Replacing a row instead of a column.** Anyone who writes $\vec{b}$ into a row is calculating a meaningless determinant. Column $i$ belongs to the unknown $x_i$, so it is the column that is replaced.
- **Fraction upside down.** The form $x_i = \dfrac{\det A}{\det A_i}$ is wrong. The denominator always contains the same $\det A$, which is common to all the unknowns.
- **“$\det A = 0$, so there is no solution.”** A zero determinant only tells you that there is not exactly one solution. There may be none, or there may be infinitely many. Elimination or comparing ranks decides.
- **“All the determinants are $0$, so there are infinitely many solutions.”** This is not true either: the system $x + y + z = 1$, $x + y + z = 2$, $x + y + z = 3$ has $\det A = 0$ and all $\det A_i = 0$, but it has no solution.
- **The rule for a non-square system.** For three equations with two unknowns $\det A$ does not exist. You must not simply leave out one equation; use elimination.

## Povzetek

- We write the system as $A\vec{x} = \vec{b}$; this means that $\vec{b}$ is a linear combination of the columns of $A$ with weights $x_i$.
- $A_i$ is $A$ with its $i$th column replaced by $\vec{b}$.
- Cramer's rule: if $A$ is square and $\det A \neq 0$, there is only one solution and $x_i = \dfrac{\det A_i}{\det A}$.
- When $\det A = 0$ the rule tells you nothing; there is no solution or there are infinitely many.
- It is suitable for small systems, for systems with parameters and for calculating a single unknown.

## Za izpit

You must be able to state:
- the definition of the matrix $A_i$ and Cramer's rule with both conditions: $A$ is square and $\det A \neq 0$;
- the proof of the rule from the linearity of the determinant in a column and from the fact that a matrix with two equal columns has determinant $0$;
- the derivation for a $2 \times 2$ system by eliminating one unknown;
- what the rule tells you when $\det A = 0$ (nothing), and how you then decide whether there is no solution or infinitely many;
- the link with the inverse: $A^{-1} = \dfrac{1}{\det A}\operatorname{adj} A$, and why Cramer's rule is $\vec{x} = A^{-1}\vec{b}$ written by components;
- why the rule is not suitable for large systems ($n + 1$ determinants of order $n$).

### Task 1

We are given a system with a parameter $a \in \mathbb{R}$:

$$ax + y + z = 1, \qquad x + ay + z = -2, \qquad x + y + az = a.$$

(a) For which $a$ does the system have exactly one solution? Write it using Cramer's rule and simplify. (b) Investigate the remaining values of $a$. (c) Calculate the solution at $a = 2$.

**Rešitev:**

1. $A = \begin{pmatrix} a & 1 & 1 \\ 1 & a & 1 \\ 1 & 1 & a \end{pmatrix}$. Expansion along the first row: $\det A = a(a^2 - 1) - (a - 1) + (1 - a) = a^3 - 3a + 2$.
2. One zero is $a = 1$; division by $a - 1$ gives $a^2 + a - 2 = (a - 1)(a + 2)$. So $\det A = (a - 1)^2(a + 2)$ and there is only one solution exactly for $a \neq 1$ and $a \neq -2$.
3. $\det A_1 = \begin{vmatrix} 1 & 1 & 1 \\ -2 & a & 1 \\ a & 1 & a \end{vmatrix} = (a^2 - 1) - (-2a - a) + (-2 - a^2) = 3a - 3 = 3(a - 1)$.
4. $\det A_2 = \begin{vmatrix} a & 1 & 1 \\ 1 & -2 & 1 \\ 1 & a & a \end{vmatrix} = a(-2a - a) - (a - 1) + (a + 2) = 3 - 3a^2 = -3(a - 1)(a + 1)$.
5. $\det A_3 = \begin{vmatrix} a & 1 & 1 \\ 1 & a & -2 \\ 1 & 1 & a \end{vmatrix} = a(a^2 + 2) - (a + 2) + (1 - a) = a^3 - 1 = (a - 1)(a^2 + a + 1)$.
6. For $a \notin \{1, -2\}$ we cancel the factor $a - 1$: $x = \dfrac{3}{(a - 1)(a + 2)}$, $y = \dfrac{-3(a + 1)}{(a - 1)(a + 2)}$, $z = \dfrac{a^2 + a + 1}{(a - 1)(a + 2)}$.
7. (b) At $a = 1$ the first two equations read $x + y + z = 1$ and $x + y + z = -2$. This is a contradiction, there is no solution. Here $\det A = \det A_1 = \det A_2 = \det A_3 = 0$; so all zeros do not mean infinitely many solutions.
8. At $a = -2$ we add all three equations: on the left we get $0$, on the right $1 - 2 - 2 = -3$. A contradiction, there is no solution.
9. (c) At $a = 2$: $(a - 1)(a + 2) = 4$, so $x = \dfrac{3}{4}$, $y = \dfrac{-9}{4}$, $z = \dfrac{7}{4}$.
10. Check in the first equation: $2 \cdot \dfrac{3}{4} - \dfrac{9}{4} + \dfrac{7}{4} = \dfrac{4}{4} = 1$. It holds.
11. Answer: exactly one solution for $a \notin \{1, -2\}$ (formulas in step 6); at $a = 1$ and $a = -2$ there is no solution; at $a = 2$ we have $(x, y, z) = \left(\frac{3}{4}, -\frac{9}{4}, \frac{7}{4}\right)$.

### Task 2

State Cramer's rule precisely and prove it. Then justify: if $\det A = 0$ and at least one of the determinants $\det A_i$ is different from $0$, the system $A\vec{x} = \vec{b}$ has no solution. Does the converse hold too?

**Rešitev:**

1. Theorem: let $A \in \mathbb{R}^{n \times n}$, $\det A \neq 0$, $\vec{b} \in \mathbb{R}^n$ and let $A_i$ be the matrix $A$ with its $i$th column replaced by $\vec{b}$. Then $A\vec{x} = \vec{b}$ has exactly one solution and $x_i = \dfrac{\det A_i}{\det A}$ for $i = 1, \ldots, n$.
2. Existence and uniqueness: because $\det A \neq 0$, $A$ is invertible. From $A\vec{x} = \vec{b}$ it follows that $\vec{x} = A^{-1}\vec{b}$, and this vector does indeed solve the system.
3. The key equality: let $\vec{x}$ be any solution, so $\vec{b} = \sum_j x_j\vec{a}_j$. We substitute this into the $i$th column of $A_i$ and use the linearity of the determinant in this column: $\det A_i = \sum_j x_j \det(\vec{a}_1, \ldots, \vec{a}_j, \ldots, \vec{a}_n)$, where $\vec{a}_j$ stands in the $i$th place.
4. For $j \neq i$ the matrix has two equal columns, so its determinant is $0$. The term $j = i$ remains: $\det A_i = x_i \det A$. We divide by $\det A \neq 0$ and get the rule.
5. The second part: in steps 3 and 4 we did not use invertibility. The equality $\det A_i = x_i \det A$ holds for every solution of every square system.
6. If $\det A = 0$ and a solution existed, we would have $\det A_i = x_i \cdot 0 = 0$ for all $i$. So if some $\det A_i \neq 0$, there is no solution.
7. The converse does not hold: the system $x + y + z = 1$, $x + y + z = 2$, $x + y + z = 3$ has no solution, although $\det A$ and all $\det A_i$ are equal to $0$ (each has two equal columns).

### Task 3

We are given the matrix $A = \begin{pmatrix} 2 & 1 & 1 \\ 1 & 1 & 2 \\ 3 & 2 & 2 \end{pmatrix}$. (a) Using Cramer's rule, calculate the third column of the matrix $A^{-1}$. (b) Justify whether the solution of the system $A\vec{x} = \vec{b}$ is an integer vector for every integer vector $\vec{b}$.

**Rešitev:**

1. Expansion along the first row: $\det A = 2 \cdot (2 - 4) - 1 \cdot (2 - 6) + 1 \cdot (2 - 3) = -4 + 4 - 1 = -1$. The matrix is invertible.
2. From $AA^{-1} = I$ it follows that the third column of $A^{-1}$ is the solution of the system $A\vec{x} = \vec{e}_3$, where $\vec{e}_3 = (0, 0, 1)^T$.
3. $\det A_1 = \begin{vmatrix} 0 & 1 & 1 \\ 0 & 1 & 2 \\ 1 & 2 & 2 \end{vmatrix}$. Expansion along the first column: $1 \cdot (1 \cdot 2 - 1 \cdot 1) = 1$.
4. $\det A_2 = \begin{vmatrix} 2 & 0 & 1 \\ 1 & 0 & 2 \\ 3 & 1 & 2 \end{vmatrix}$. Expansion along the second column; the only non-zero element is in position $(3, 2)$ with sign $-$: $-(2 \cdot 2 - 1 \cdot 1) = -3$.
5. $\det A_3 = \begin{vmatrix} 2 & 1 & 0 \\ 1 & 1 & 0 \\ 3 & 2 & 1 \end{vmatrix}$. Expansion along the third column: $1 \cdot (2 \cdot 1 - 1 \cdot 1) = 1$.
6. $x_1 = \dfrac{1}{-1} = -1$, $x_2 = \dfrac{-3}{-1} = 3$, $x_3 = \dfrac{1}{-1} = -1$. The third column of $A^{-1}$ is $(-1, 3, -1)^T$.
7. Check with the third row of $A$: $3 \cdot (-1) + 2 \cdot 3 + 2 \cdot (-1) = 1$. It holds. With the first row: $2 \cdot (-1) + 3 - 1 = 0$. It holds.
8. (b) Yes. The elements of $A$ and $\vec{b}$ are integers, and a determinant is a sum of products of elements, so every $\det A_i$ is an integer. Because $\det A = -1$, $x_i = \dfrac{\det A_i}{-1} = -\det A_i$ is an integer.
9. Answer: the third column of $A^{-1}$ is $(-1, 3, -1)^T$; the solution is an integer vector for every integer vector $\vec{b}$, because $\det A = -1$.

## Drugače: Na sliki

In the plane the columns $\vec{a}_1$ and $\vec{a}_2$ are two arrows from the origin. The absolute value of $\det A$ is the area of the parallelogram they span.

Now replace the arrow $\vec{a}_1$ with $\vec{b} = x_1\vec{a}_1 + x_2\vec{a}_2$. This gives a parallelogram with a vertex at the tip of $\vec{b}$ and with the side $\vec{a}_2$. The part $x_2\vec{a}_2$ shifts the tip parallel to the side $\vec{a}_2$. Such a shear keeps the base and the height, so it does not change the area. Only the part $x_1\vec{a}_1$ remains, which stretches the height by a factor of $x_1$.

So the area of the new parallelogram is $x_1$ times the area of the old one: $\det A_1 = x_1 \det A$. If $\vec{a}_1$ and $\vec{a}_2$ are parallel, the old parallelogram is flattened into a line segment with area $0$. Then we can read nothing from the ratio.

## Drugače: Uporaba v stroki

In computer graphics a ray tracer checks for every ray whether it hits a triangle. This is a $3 \times 3$ system for the distance along the ray and two barycentric coordinates of the point in the triangle. The program solves it with Cramer's rule, because the system is small and the formula is closed and has no branching. In the plane it looks like this: a triangle has a vertex at the origin, the sides from it are $\vec{a}_1 = (4, 1)$ and $\vec{a}_2 = (1, 3)$, and the point is at $\vec{b} = (2, 2)$. Then $\det A = 11$, $\det A_1 = 4$ and $\det A_2 = 6$, so the weights are $\frac{4}{11}$ and $\frac{6}{11}$. Both are positive and their sum $\frac{10}{11}$ is less than $1$, so the point lies inside the triangle. An almost zero $\det A$ tells the program that the ray is parallel to the plane of the triangle.

In mathematics itself the rule is above all a tool for proofs and formulas. In linear differential equations you use it to solve the system for the unknown functions in the method of variation of constants; $\det A$ there is the Wronskian determinant. Because the solution is a quotient of two determinants, you see at once how it depends on the data: it is a continuous and differentiable function of the coefficients wherever $\det A \neq 0$. For the numerical solution of large systems, however, professionals do not use the rule; there elimination (LU decomposition) does the work.

## Drugače: Bolj natančno

**Theorem.** Let $A \in \mathbb{R}^{n \times n}$, $\det A \neq 0$ and $\vec{b} \in \mathbb{R}^n$. Then $A\vec{x} = \vec{b}$ has a unique solution and $x_i = \dfrac{\det A_i}{\det A}$.

**Proof.** Because $\det A \neq 0$, $A$ is invertible and $\vec{x} = A^{-1}\vec{b}$ is the only solution. We have $\vec{b} = \sum_j x_j \vec{a}_j$. The determinant is linear in each column, so

$$\det A_i = \det(\vec{a}_1, \ldots, \textstyle\sum_j x_j\vec{a}_j, \ldots, \vec{a}_n)$$

$$= \sum_j x_j \det(\vec{a}_1, \ldots, \vec{a}_j, \ldots, \vec{a}_n),$$

where $\vec{a}_j$ is in the $i$th place. For $j \neq i$ the matrix has two equal columns and determinant $0$. The term $j = i$ remains, so $\det A_i = x_i \det A$. $\blacksquare$

**Link with the inverse.** We have $A^{-1} = \dfrac{1}{\det A}\operatorname{adj} A$, where $\operatorname{adj} A$ is the adjugate (the transposed matrix of cofactors $C_{ji}$). Expanding $\det A_i$ along the $i$th column gives $\det A_i = \sum_j b_j C_{ji}$, which is exactly the $i$th component of $\operatorname{adj}A \, \vec{b}$. So Cramer's rule is the formula $\vec{x} = A^{-1}\vec{b}$ written by components.

## Preveri se

? The system is $2x - y = 5$, $x + 3y = 4$. Which matrix is $A_2$, which you need for $y$?
- $\begin{pmatrix} 2 & -1 \\ 5 & 4 \end{pmatrix}$
~ Here $\vec{b}$ is written into the second row. You must replace the second column, because it belongs to the unknown $y$.
- $\begin{pmatrix} 5 & -1 \\ 4 & 3 \end{pmatrix}$
~ This is $A_1$: the first column, which belongs to $x$, has been replaced.
+ $\begin{pmatrix} 2 & 5 \\ 1 & 4 \end{pmatrix}$
> The first column stays $(2, 1)$, the second column $(-1, 3)$ is replaced by $\vec{b} = (5, 4)$.

? For a $3 \times 3$ system $\det A = 7$ and $\det A_2 = 20.9$. Approximately how much is $x_2$?
- approximately $0.33$
~ This is $\dfrac{\det A}{\det A_2}$, the fraction upside down. The denominator is $\det A$.
+ approximately $3$
- approximately $146$
~ This is the product $7 \cdot 20.9$. We divide the determinants, we do not multiply them.
- approximately $28$
~ This is the sum. The rule is the quotient $\dfrac{\det A_2}{\det A}$.
> $x_2 = \dfrac{20.9}{7} \approx 2.99$, so approximately $3$.

? Why does Cramer's rule require $\det A \neq 0$?
- Because when $\det A = 0$ the system never has a solution.
~ The system can also have infinitely many solutions, for example $x + y = 1$, $2x + 2y = 2$.
+ Because when $\det A = 0$ the columns are linearly dependent, the solution is not unique or does not exist, and the equality $\det A_i = x_i \det A$ does not determine $x_i$.
- Because when $\det A = 0$ all $\det A_i$ are also equal to $0$.
~ Not necessarily: for $x + y = 1$, $x + y = 2$ we have $\det A = 0$, $\det A_1 = 1 \cdot 1 - 1 \cdot 2 = -1$.
> From $\det A_i = x_i \det A$ with $\det A = 0$ we get only $\det A_i = 0$ or a contradiction, but not the value of $x_i$.

? For a $2 \times 2$ system $\det A = 4$, and the solution is $x = 3$, $y = -1$. What are $\det A_1$ and $\det A_2$?
- $\det A_1 = 0.75$, $\det A_2 = -0.25$
~ Here you divided the solution by $\det A$. From $x = \dfrac{\det A_1}{\det A}$ it follows that $\det A_1 = x \det A$.
+ $\det A_1 = 12$, $\det A_2 = -4$
- $\det A_1 = 7$, $\det A_2 = 3$
~ This is $\det A + x$ and $\det A + y$. The relation is multiplication: $\det A_i = x_i \det A$.
> $\det A_1 = 3 \cdot 4 = 12$ and $\det A_2 = (-1) \cdot 4 = -4$.

? For which $k$ does the system $kx + 2y = 1$, $2x + ky = 3$ **not** have exactly one solution?
- only for $k = 2$
~ The equation $k^2 - 4 = 0$ has two solutions. You forgot $k = -2$.
- for $k = 0$
~ At $k = 0$ we have $\det A = 0 - 4 = -4 \neq 0$, so there is only one solution.
+ for $k = 2$ and $k = -2$
- for $k = 4$
~ This is the number $4$ from $\det A = k^2 - 4$, not its zero. At $k = 4$ we have $\det A = 12$.
> $\det A = k^2 - 4 = 0$ at $k = \pm 2$. For all other $k$ Cramer gives a single solution.

:::simboli
a_{11}, a_{12}, a_{21}, a_{22} | coefficients of the system (elements of the matrix A)
x | unknown of the system | | | x₁, …, xₙ in the general form
x_i | i-th unknown | x_i = \frac{\det A_i}{\det A} | | det A ≠ 0
y, z | unknowns of the system
b | right-hand side of an equation | | | b₁, b₂ are the right-hand sides of the two equations
\vec{b} | column of right-hand sides | \vec{b} = x_1\vec{a}_1 + x_2\vec{a}_2 + \cdots + x_n\vec{a}_n
A | square matrix of coefficients of the system
A_i, A_1, A_2, A_3 | matrix A with its i-th column replaced by the right-hand sides
\vec{a}_1, \vec{a}_2, \vec{a}_n, \vec{a}_j | columns of the matrix A
i, j | indices of the columns (unknowns)
n | number of equations and unknowns
a | real parameter of the system
p | coefficient of t² in the equation of the parabola | | | y = pt² + qt + r
:::
