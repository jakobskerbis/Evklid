---
izvirnik: 3f513695350a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a tutorial a classmate shows the matrix

$$A = \begin{pmatrix} 1 & 2 & -1 & 3 \\ 2 & 4 & 1 & 0 \\ 3 & 6 & 0 & 3 \end{pmatrix}$$

and says: “No row is zero, and no two rows are equal or proportional. So the rank is $3$.” It sounds convincing. And yet he is wrong: the third row is the sum of the first two. One of the three rows brings nothing new, and the rank is $2$.

How do you notice this without guessing? And why does it matter? In the analysis of an electrical network with $n$ nodes we write the currents and voltages as $G\vec{U} = \vec{J}$. We get the node voltages as $\vec{U} = G^{-1}\vec{J}$, but only if the inverse exists. If $G$ has rank less than $n$, the network is “floating” and the voltages are not determined. Both the rank and the inverse are calculated with the same tool: **elementary operations** on rows.

## Razlaga

**1. Old and new side by side.** From the lesson on determinants you know that a square matrix is invertible exactly when $\det A \neq 0$. So the determinant answers “yes” or “no”. The rank tells you more and applies to every matrix, even a non-square one.

- **Determinant:** only for square matrices; a single number; tells you only whether the rows are independent.
- **Rank:** for every $m \times n$ matrix; an integer between $0$ and $\min(m, n)$; tells you *how many* rows are independent.
- **Inverse with the adjugate:** the formula $A^{-1} = \frac{1}{\det A}\operatorname{adj} A$ requires $n^2$ minors; for $n = 4$ that is already $16$ determinants of order $3$.
- **Inverse by the Gaussian method:** the same procedure as for the rank, only on the augmented array $[A \mid I]$.

**2. Elementary operations.**

**Definition.** The elementary row operations on a matrix are:
- (T1) swapping two rows, $V_i \leftrightarrow V_j$;
- (T2) multiplying a row by a non-zero number, $V_i \leftarrow c\,V_i$, $c \neq 0$;
- (T3) adding a multiple of another row, $V_i \leftarrow V_i + c\,V_j$, $i \neq j$.

Every operation is reversible: we repeat the swap, we replace $c$ with $\frac{1}{c}$, we replace $c$ with $-c$. Matrices connected by a sequence of elementary operations are called **equivalent**, and we write $A \sim B$.

Every operation is also multiplication from the left by an **elementary matrix** $E$. This is the identity matrix $I$ on which we have carried out the same operation. For $3 \times 3$ and $V_2 \leftarrow V_2 - 2V_1$ it is

$$E = \begin{pmatrix} 1 & 0 & 0 \\ -2 & 1 & 0 \\ 0 & 0 & 1 \end{pmatrix}.$$

**3. Echelon form.** A matrix is in **row echelon form** if the zero rows are at the bottom and the first non-zero element (the **pivot**) of each row is to the right of the pivot of the row above it. Below the pivots there are only zeros. A sketch (■ is a pivot, * is anything):

$$\begin{pmatrix} \blacksquare & * & * & * \\ 0 & 0 & \blacksquare & * \\ 0 & 0 & 0 & 0 \end{pmatrix}$$

By Gaussian elimination every matrix can be brought to echelon form. If we continue until the pivots are equal to $1$ and there are zeros above them too, we get the **reduced** echelon form (the Gauss-Jordan method).

**4. Rank.**

**Definition.** The rank of a matrix $A$, $\operatorname{rank} A$, is the largest number of linearly independent rows of the matrix $A$.

**Theorem.** Elementary row operations do not change the rank. The rank is therefore equal to the number of non-zero rows in (any) echelon form of the matrix.

**Proof.** For T1 and T2 it is clear that the set of all linear combinations of the rows (the row space) does not change. For T3 the new row $V_i + cV_j$ is a combination of the old ones, and the old $V_i = (V_i + cV_j) - cV_j$ is a combination of the new ones. The space is the same, so the largest number of independent rows is the same too. In echelon form the non-zero rows are independent: in the pivot column of the first non-zero row all the lower rows have a zero, so its coefficient in every zero combination must be $0$; then we reason in the same way for the second row, and so on. $\blacksquare$

It is also true that the row rank is equal to the column rank (proof in the section “More precisely”), so $\operatorname{rank} A = \operatorname{rank} A^T$.

:::premisli
A matrix has $3$ rows and $5$ columns. Can its rank be $4$? Answer without calculating.
---
No. The rank is the number of independent rows, and there are only $3$ rows. In general $\operatorname{rank} A \le \min(m, n)$.
:::

**5. The inverse by the Gaussian method.**

**Theorem.** For a square matrix $A$ of order $n$ the following statements are equivalent: (a) $A$ is invertible; (b) $\operatorname{rank} A = n$; (c) $\det A \neq 0$; (d) $A \sim I$.

The idea is simple. If a sequence of operations $E_k \cdots E_2 E_1$ turns $A$ into $I$, then $E_k \cdots E_1 A = I$, so $E_k \cdots E_1 = A^{-1}$. The same operations on $I$ give exactly this product. So we write down the augmented array and transform it to the end:

$$[\,A \mid I\,] \sim \cdots \sim [\,I \mid A^{-1}\,].$$

If a zero row appears on the left, then $\operatorname{rank} A < n$ and the inverse does not exist. We then stop the procedure.

:::premisli
On the right-hand side of the array you made a slip in one operation, but the left-hand side correctly arrived at $I$. How do you catch the error at the end without repeating the whole calculation?
---
Calculate the product $A B$, where $B$ is the right-hand side you obtained. If there is an error, $AB \neq I$. The check costs one matrix multiplication and catches every error on the right.
:::

**6. How much work.** Gauss-Jordan for a matrix of order $n$ needs about $n^3$ multiplications. For $n = 10$ this is approximately $1000$, whereas with the adjugate we would be calculating $100$ determinants of order $9$. That is why computers do not calculate inverses with the adjugate but by elimination.

## Rešeni primeri

### Example 1 (easier): the rank of the classmate's matrix

Determine the rank of the matrix from the introduction.

**Podatki:** $A = \begin{pmatrix} 1 & 2 & -1 & 3 \\ 2 & 4 & 1 & 0 \\ 3 & 6 & 0 & 3 \end{pmatrix}$, a $3 \times 4$ matrix
**Iščemo:** $\operatorname{rank} A$

:::formula
$\operatorname{rank} A$ = number of non-zero rows in echelon form; the operations T1–T3 do not change it
:::

**Rešitev:**

1. Below the pivot $1$ in the first column we make zeros: $V_2 \leftarrow V_2 - 2V_1$ gives $(0, 0, 3, -6)$, because $4 - 2 \cdot 2 = 0$ and $1 - 2 \cdot (-1) = 3$.
2. $V_3 \leftarrow V_3 - 3V_1$ gives $(0, 0, 3, -6)$, because $0 - 3 \cdot (-1) = 3$ and $3 - 3 \cdot 3 = -6$.
3. Below the first row the second column is all zeros, so the next pivot is $3$ in the third column. $V_3 \leftarrow V_3 - V_2$ gives a zero row.
4. The echelon form has two non-zero rows: $(1, 2, -1, 3)$ and $(0, 0, 3, -6)$.
5. Answer: $\operatorname{rank} A = 2$. The classmate's conclusion “there are no equal rows, so the rank is $3$” is wrong, because a row can lie in the plane of the other two without being proportional to either of them.

### Example 2: the inverse of a conductance matrix

Four resistors of $1\,\Omega$ each are connected in series between ground, the nodes $1$, $2$, $3$ and ground again. The method of node potentials gives the conductance matrix $G$ (in siemens). Calculate $G^{-1}$.

**Podatki:** $G = \begin{pmatrix} 2 & -1 & 0 \\ -1 & 2 & -1 \\ 0 & -1 & 2 \end{pmatrix}\,\mathrm{S}$
**Iščemo:** $G^{-1}$ (in ohms)

:::formula
$[\,G \mid I\,] \sim \cdots \sim [\,I \mid G^{-1}\,]$
:::

**Rešitev:**

1. Array: $\left(\begin{array}{ccc|ccc} 2 & -1 & 0 & 1 & 0 & 0 \\ -1 & 2 & -1 & 0 & 1 & 0 \\ 0 & -1 & 2 & 0 & 0 & 1 \end{array}\right)$.
2. $V_2 \leftarrow 2V_2 + V_1$ removes $-1$ below the first pivot: the second row becomes $(0, 3, -2 \mid 1, 2, 0)$.
3. $V_3 \leftarrow 3V_3 + V_2$: the third row becomes $(0, 0, 4 \mid 1, 2, 3)$, because $3 \cdot 2 - 2 = 4$. The left-hand side is upper triangular with non-zero pivots, so the rank is $3$ and the inverse exists.
4. $V_3 \leftarrow \frac{1}{4}V_3$: $(0, 0, 1 \mid \frac{1}{4}, \frac{1}{2}, \frac{3}{4})$.
5. $V_2 \leftarrow \frac{1}{3}(V_2 + 2V_3)$: on the right we have $\frac{1}{3}(1 + \frac{1}{2},\ 2 + 1,\ \frac{3}{2}) = (\frac{1}{2}, 1, \frac{1}{2})$, on the left $(0, 1, 0)$.
6. $V_1 \leftarrow \frac{1}{2}(V_1 + V_2)$: on the right $\frac{1}{2}(1 + \frac{1}{2},\ 1,\ \frac{1}{2}) = (\frac{3}{4}, \frac{1}{2}, \frac{1}{4})$, on the left $(1, 0, 0)$.
7. Check of the first row of the product: $2 \cdot \frac{3}{4} - 1 \cdot \frac{1}{2} = 1$ and $2 \cdot \frac{1}{2} - 1 \cdot 1 = 0$. It holds.
8. Answer: $G^{-1} = \dfrac{1}{4}\begin{pmatrix} 3 & 2 & 1 \\ 2 & 4 & 2 \\ 1 & 2 & 3 \end{pmatrix}\,\Omega$. The inverse is again symmetric, like $G$.

### Example 3 (harder, exam level): rank with a parameter

For every real $a$ determine the rank of the matrix $A = \begin{pmatrix} 1 & 1 & a \\ 1 & a & 1 \\ a & 1 & 1 \end{pmatrix}$. For which $a$ is $A$ invertible? Calculate $A^{-1}$ at $a = 0$.

**Podatki:** the matrix $A$ with a parameter $a \in \mathbb{R}$; for the inverse $a = 0$
**Iščemo:** $\operatorname{rank} A$ depending on $a$, the condition for invertibility, $A^{-1}$ at $a = 0$

:::formula
$\operatorname{rank} A$ = number of non-zero rows in echelon form; $A$ is invertible $\iff \operatorname{rank} A = 3$; $[\,A \mid I\,] \sim [\,I \mid A^{-1}\,]$
:::

**Rešitev:**

1. The first row has the pivot $1$ for every $a$, so we start with it and avoid dividing by the parameter.
2. $V_2 \leftarrow V_2 - V_1$: $(0,\ a - 1,\ 1 - a)$. $V_3 \leftarrow V_3 - aV_1$: $(0,\ 1 - a,\ 1 - a^2)$.
3. $V_3 \leftarrow V_3 + V_2$: $(0,\ 0,\ (1 - a) + (1 - a^2))$, and $2 - a - a^2 = (1 - a)(a + 2)$.
4. Case $a = 1$: the second and third rows are zero, so the rank is $1$ (all the rows are equal to $(1, 1, 1)$).
5. Case $a = -2$: the second row is $(0, -3, 3)$, the third is zero, so the rank is $2$.
6. Otherwise $a - 1 \neq 0$ and $(1 - a)(a + 2) \neq 0$, there are three pivots and the rank is $3$. The matrix is invertible exactly for $a \neq 1$ and $a \neq -2$. (As a check: $\det A = -(a - 1)^2(a + 2)$.)
7. At $a = 0$ the top left element is $1$, so there is no need to swap rows. We carry out the same operations as in steps 2 and 3 on the array $\left(\begin{array}{ccc|ccc} 1 & 1 & 0 & 1 & 0 & 0 \\ 1 & 0 & 1 & 0 & 1 & 0 \\ 0 & 1 & 1 & 0 & 0 & 1 \end{array}\right)$.
8. $V_2 \leftarrow V_2 - V_1$: $(0, -1, 1 \mid -1, 1, 0)$. $V_3 \leftarrow V_3 + V_2$: $(0, 0, 2 \mid -1, 1, 1)$, then $V_3 \leftarrow \frac{1}{2}V_3$: $(0, 0, 1 \mid -\frac{1}{2}, \frac{1}{2}, \frac{1}{2})$.
9. $V_2 \leftarrow -(V_2 - V_3)$: $(0, 1, 0 \mid \frac{1}{2}, -\frac{1}{2}, \frac{1}{2})$. Then $V_1 \leftarrow V_1 - V_2$: $(1, 0, 0 \mid \frac{1}{2}, \frac{1}{2}, -\frac{1}{2})$.
10. Check of the first row of the product $AA^{-1}$: $(1, 1, 0)$ times the first column $(\frac{1}{2}, \frac{1}{2}, -\frac{1}{2})$ gives $\frac{1}{2} + \frac{1}{2} = 1$, and times the second column $(\frac{1}{2}, -\frac{1}{2}, \frac{1}{2})$ gives $\frac{1}{2} - \frac{1}{2} = 0$. We calculate the remaining elements in the same way and get $AA^{-1} = I$. It holds.
11. Answer: $\operatorname{rank} A = 1$ at $a = 1$, $2$ at $a = -2$ and $3$ otherwise; it is invertible for $a \notin \{1, -2\}$. At $a = 0$ we have $A^{-1} = \dfrac{1}{2}\begin{pmatrix} 1 & 1 & -1 \\ 1 & -1 & 1 \\ -1 & 1 & 1 \end{pmatrix}$.

### Example 4: your turn – node voltages

In the network from Example 2 we inject a current of $4\,\mathrm{A}$ into node $1$ and zero into the other two nodes. Then we repeat the experiment with $4\,\mathrm{A}$ into node $2$. Calculate the node voltages relative to ground.

**Podatki:** $G^{-1} = \frac{1}{4}\begin{pmatrix} 3 & 2 & 1 \\ 2 & 4 & 2 \\ 1 & 2 & 3 \end{pmatrix}\,\Omega$; $\vec{J}_a = (4, 0, 0)\,\mathrm{A}$; $\vec{J}_b = (0, 4, 0)\,\mathrm{A}$
**Iščemo:** $\vec{U}_a$ and $\vec{U}_b$

:::formula
$\vec{U} = G^{-1}\vec{J}$
:::

**Rešitev:**

1. Once the inverse has been calculated, every new experiment is just one multiplication. That is why it pays off.
2. For $\vec{J}_a$ only the first column of $G^{-1}$, multiplied by $4$, is left of the product: $\vec{U}_a = (3, 2, 1)\,\mathrm{V}$.
3. A physical check: from node $1$ the current flows to ground through $1\,\Omega$ and through three resistors ($3\,\Omega$). In parallel this is $0.75\,\Omega$, and $4 \cdot 0.75 = 3$. It holds.
4. Now calculate $\vec{U}_b$ yourself.

:::premisli
What is $\vec{U}_b$, and why is the voltage of node $2$ larger than $U_1$ in the first experiment?
---
$\vec{U}_b$ is the second column of $G^{-1}$ times $4$: $\vec{U}_b = (2, 4, 2)\,\mathrm{V}$. Node $2$ sees two branches of $2\,\Omega$ each to ground, $1\,\Omega$ in parallel, so $U_2 = 4 \cdot 1 = 4\,\mathrm{V}$. Node $1$ was connected directly to ground through $1\,\Omega$, so it was lower.
:::

## Pogoste napake

- **“There are no equal rows, so the matrix has full rank.”** A dependence can involve three or more rows at once, as in Example 1. The only reliable way is echelon form.
- **An operation only on the left-hand side of the array.** Anyone who transforms only $A$ in $[A \mid I]$ does not get $A^{-1}$ on the right. Every operation is carried out on the whole row, to the left and to the right of the line.
- **Mixing row and column operations for the inverse.** For the rank you may use both, because the row rank is equal to the column rank. In Gauss-Jordan for $A^{-1}$, however, only rows: a column operation means multiplication from the right and spoils the relation $E_k \cdots E_1 A = I$.
- **Multiplying a row by zero or by a parameter.** $V_i \leftarrow 0 \cdot V_i$ is not an elementary operation, since it is not reversible. $V_i \leftarrow (a - 1)V_i$, too, is allowed only for $a \neq 1$; treat the case $a = 1$ separately.
- **The inverse of a product in the wrong order.** $(AB)^{-1} = B^{-1}A^{-1}$, not $A^{-1}B^{-1}$, since in the product $AB\,B^{-1}A^{-1}$ the matrix $A$ must meet its own inverse.

## Povzetek

- Elementary row operations: swapping, multiplying by $c \neq 0$, adding a multiple of another row; each one is multiplication by an elementary matrix from the left.
- The rank is the largest number of independent rows (and equally of columns); the operations do not change it, so we read it from the echelon form. We have $\operatorname{rank} A \le \min(m, n)$.
- A square $A$ of order $n$ is invertible $\iff \operatorname{rank} A = n \iff \det A \neq 0 \iff A \sim I$.
- Gauss-Jordan: $[A \mid I] \sim [I \mid A^{-1}]$; a zero row on the left means that there is no inverse.
- Check of the inverse: $AA^{-1} = I$. With a parameter, split off the cases in which a pivot would become $0$.

## Za izpit

You must be able to state:
- the definition of elementary operations and of an elementary matrix, and why each one is reversible;
- the definition of rank and the theorem that row operations do not change it, with the proof;
- the theorem on the equivalent conditions for the invertibility of a square matrix;
- why the Gauss-Jordan method gives exactly $A^{-1}$ (written with elementary matrices);
- the rule $(AB)^{-1} = B^{-1}A^{-1}$ and $\operatorname{rank} A \le \min(m, n)$.

### Task 1

We are given the matrix $A = \begin{pmatrix} 1 & 2 & 1 & 0 \\ 2 & 5 & 3 & 1 \\ 1 & 3 & a & 1 \\ 0 & 1 & 1 & a \end{pmatrix}$, $a \in \mathbb{R}$. (a) Determine the rank depending on $a$. (b) At $a = 3$ calculate the last column of the matrix $A^{-1}$ without calculating the whole inverse.

**Rešitev:**

1. $V_2 \leftarrow V_2 - 2V_1$: $(0, 1, 1, 1)$. $V_3 \leftarrow V_3 - V_1$: $(0, 1, a - 1, 1)$. The fourth stays $(0, 1, 1, a)$.
2. $V_3 \leftarrow V_3 - V_2$: $(0, 0, a - 2, 0)$. $V_4 \leftarrow V_4 - V_2$: $(0, 0, 0, a - 1)$.
3. For $a \neq 1$ and $a \neq 2$ there are four pivots, the rank is $4$.
4. At $a = 2$ the third row is zero and the fourth is $(0, 0, 0, 1)$; after a swap there are two rows above it, and the rank is $3$.
5. At $a = 1$ the fourth row is zero and the third is $(0, 0, -1, 0)$; the rank is $3$.
6. (b) The last column $\vec{x}$ of the matrix $A^{-1}$ solves $A\vec{x} = \vec{e}_4 = (0, 0, 0, 1)$, because $AA^{-1} = I$ column by column.
7. The same operations on the right: the first three steps do not change the zeros, the last row gives $2x_4 = 1$ (at $a = 3$ we have $a - 1 = 2$), so $x_4 = \frac{1}{2}$.
8. Third row: $(a - 2)x_3 = 0$, so $x_3 = 0$. Second: $x_2 + x_3 + x_4 = 0$, so $x_2 = -\frac{1}{2}$. First: $x_1 + 2x_2 + x_3 = 0$, so $x_1 = 1$.
9. Check with the second row of $A$: $2 \cdot 1 + 5 \cdot (-\frac{1}{2}) + 3 \cdot 0 + 1 \cdot \frac{1}{2} = 0$. It holds.
10. Answer: the rank is $4$ for $a \notin \{1, 2\}$ and $3$ for $a = 1$ or $a = 2$; at $a = 3$ the last column of $A^{-1}$ is equal to $(1, -\frac{1}{2}, 0, \frac{1}{2})^T$.

### Task 2

Let $A$ be a square matrix of order $n$ and let a sequence of elementary row operations turn $[A \mid I]$ into $[I \mid B]$. Prove that $AB = I$ and $BA = I$.

**Rešitev:**

1. Every operation is multiplication from the left by an elementary matrix, so $E_k \cdots E_1 [A \mid I] = [E_k \cdots E_1 A \mid E_k \cdots E_1]$.
2. From $[I \mid B]$ we read off $E_k \cdots E_1 A = I$ and $B = E_k \cdots E_1$. So $BA = I$.
3. Every $E_j$ is invertible (its inverse is the elementary matrix of the reverse operation), so the product $B$ is invertible too, with $B^{-1} = E_1^{-1} \cdots E_k^{-1}$.
4. We multiply $BA = I$ from the left by $B^{-1}$: $A = B^{-1}$. So $AB = B^{-1}B = I$.
5. Conclusion: $B$ is a two-sided inverse, $B = A^{-1}$. So with Gauss-Jordan there is no need to verify separately that $AB = I$; the check is there to catch calculation errors.

## Drugače: Na sliki

Imagine the rows of a $3 \times 3$ matrix as three arrows from the origin in space.

- Rank $3$: the arrows span the whole space, like three edges of a box.
- Rank $2$: all three lie in the same plane, the box is flattened into a sheet of paper. This is so for the classmate's matrix (there the arrows are in four-dimensional space, but the picture is the same): the third arrow is the diagonal of the parallelogram of the first two.
- Rank $1$: they all lie on the same line, as at $a = 1$ in Example 3.

Elementary operations move, stretch or swap the arrows without taking them out of their plane or line. So the rank does not change. The inverse exists only for a “box” that is not flat: a flat one cannot be blown up again, because you do not know in which direction.

## Drugače: Uporaba v stroki

**Electric power networks.** In power flow analysis we build the matrix of node admittances. If no node is connected to the reference (ground), the row sums are equal to zero and the rank is $n - 1$. The matrix then cannot be inverted. Physically this means that the potentials are determined only up to a constant. That is why engineers always choose one node as the reference and eliminate it.

**Controllability and observability.** In control theory (for example in the control of a converter in a solar power plant) a system can be brought to any state if a special matrix made of the system's parameters (the controllability matrix) has full rank; a similar rank condition tells you whether the states can be worked out from measurements. An engineer checks this with the rank, not with the determinant, because in general the matrix is not square.

**Numerical computing.** Programs such as Octave do not calculate the inverse with the adjugate. They use elimination with partial pivoting: they choose the largest element in the column as the pivot, so that rounding errors do not grow. The command `A \ b` solves the system without calculating $A^{-1}$, which is faster and more accurate.

## Drugače: Bolj natančno

**Theorem.** The row rank of a matrix is equal to its column rank.

**Proof.** Let the row rank be $r$ and let the rows $\vec{w}_1, \ldots, \vec{w}_r$ form a basis of the row space. Every row of $A$ is a combination of them, so $A = CW$, where $C$ has dimensions $m \times r$ and $W$ (with rows $\vec{w}_i$) has dimensions $r \times n$. So every column of $A$ is a combination of the $r$ columns of the matrix $C$. The column rank is therefore at most $r$. The same argument for $A^T$ gives the opposite inequality. $\blacksquare$

**Rank and systems.** From this follows the Kronecker-Capelli theorem, which you meet with systems of linear equations: the system $A\vec{x} = \vec{b}$ is solvable exactly when $\operatorname{rank} A = \operatorname{rank}[A \mid \vec{b}]$. The number of free unknowns is $n - \operatorname{rank} A$.

## Preveri se

? Which statement about a matrix $A$ of dimensions $4 \times 6$ is correct?
- The rank can be $6$, because the matrix has $6$ columns.
~ The rank is also the number of independent rows, and there are at most $4$ of these.
+ The rank is at most $4$.
- The rank is always $4$, because the rows are long.
~ The length of the rows does not guarantee independence; the $4 \times 6$ zero matrix has rank $0$.
- The rank cannot be determined, because the matrix is not square.
~ This is true of the determinant. The rank is defined for every matrix.
> $\operatorname{rank} A \le \min(4, 6) = 4$.

? What is the rank of the matrix $\begin{pmatrix} 1 & 2 \\ 2 & 4 \\ 3 & 6 \end{pmatrix}$?
- $3$
~ The matrix has only $2$ columns, so the rank cannot exceed $2$.
- $2$
~ There are no equal rows, but all of them are multiples of the first: $V_2 = 2V_1$, $V_3 = 3V_1$.
+ $1$
- $0$
~ Only the zero matrix has rank $0$.
> After $V_2 \leftarrow V_2 - 2V_1$ and $V_3 \leftarrow V_3 - 3V_1$ one non-zero row remains.

? A student is calculating the inverse of $A = \begin{pmatrix} 1 & 2 \\ 3 & 7 \end{pmatrix}$. The student does $V_2 \leftarrow V_2 - 3V_1$ and gets $\left(\begin{array}{cc|cc} 1 & 2 & 1 & 0 \\ 0 & 1 & 0 & 1 \end{array}\right)$. Where is the mistake?
- The operation is not allowed, because it subtracts a multiple.
~ Adding a multiple of another row is operation T3 and is allowed.
+ The right-hand side was not transformed: the second row on the right should be $(-3, 1)$.
- On the left the second row should be $(0, 0)$.
~ $7 - 3 \cdot 2 = 1$, the left-hand side is correct.
> The operation applies to the whole row; the correct result is $(0, 1 \mid -3, 1)$, and at the end $A^{-1} = \begin{pmatrix} 7 & -2 \\ -3 & 1 \end{pmatrix}$.

? Compare two ways to the inverse of a matrix of order $5$. Which statement is correct?
- The adjugate is faster, because there is just one formula.
~ The formula is short, but there is a lot of calculation: $25$ determinants of order $4$ and $\det A$ as well.
+ Gauss-Jordan needs considerably less calculation, about $n^3$ operations.
- Both ways are equally long, because they give the same result.
~ The result is the same, but the work is not; the number of operations with the adjugate grows much faster.
> At $n = 5$ elimination takes about $125$ multiplications, whereas the adjugate requires $26$ determinants.

? An engineer builds the conductance matrix of a network in which no node is connected to ground. The sums of all the rows are $0$. What can the engineer conclude?
- The matrix is invertible, because there are positive numbers on the diagonal.
~ A positive diagonal is not enough: the sum of the columns is the zero vector, the columns are dependent.
- All the node voltages are equal to zero.
~ The voltages are not zero, they are just not uniquely determined.
+ The rank is less than $n$, there is no inverse and the potentials are determined only up to a constant.
- The rank is $0$.
~ The matrix is not the zero matrix; its rank is usually $n - 1$.
> Because the sum of the columns is zero, $\operatorname{rank} G < n$. So we choose a reference node and eliminate it.

:::simboli
A | matrix
I | identity matrix | | | diagonal of ones
E | elementary matrix | | | I after one operation
G | node conductance matrix | | S
\vec{U}, \vec{U}_a, \vec{U}_b | node voltages relative to ground | \vec{U} = G^{-1}\vec{J} | V
\vec{J}, \vec{J}_a, \vec{J}_b | currents injected into the nodes | | A
V_i, V_1, V_2, V_3 | rows of the matrix | | | in the operations
c | non-zero number (factor of the operation)
E_k, E_1 | elementary matrices in the sequence of operations
:::
