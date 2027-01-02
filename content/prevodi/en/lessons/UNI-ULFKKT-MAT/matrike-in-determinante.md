---
izvirnik: 8da34f12161d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At grammar school you solved systems of two or three linear equations by substitution or by elimination. When there are ten, a hundred or a million unknowns (which is quite normal in chemical engineering, structural analysis, population biology or image processing), this way of writing is no longer clear. A **matrix** is a rectangular table of numbers with which we write down a lot of data at once and calculate with it by clear rules.

With matrices we describe:

- a system of linear equations as a single equation $A\vec{x} = \vec{b}$,
- linear maps (rotation, reflection, stretching in the plane and in space),
- transitions between states (e.g. how an animal population changes by age class in one year),
- stoichiometric coefficients of reactions, currents in electric circuits, forces in a truss.

The **determinant** is a single number that we assign to a square matrix. It tells us whether the matrix is invertible (whether the system $A\vec{x} = \vec{b}$ has exactly one solution) and, geometrically, by what factor the map enlarges area or volume.

You will learn to add and multiply matrices, find an inverse matrix, calculate a determinant and use its properties.

## Razlaga

**1. Matrix.** A matrix of size $m \times n$ has $m$ rows and $n$ columns:

$$A = \begin{bmatrix} a_{11} & a_{12} & \cdots & a_{1n} \\ a_{21} & a_{22} & \cdots & a_{2n} \\ \vdots & & \ddots & \vdots \\ a_{m1} & a_{m2} & \cdots & a_{mn} \end{bmatrix} = [a_{ij}].$$

The element $a_{ij}$ is in the $i$-th row and the $j$-th column (first the row, then the column). If $m = n$, the matrix is **square**. Special matrices: the **zero** matrix $0$ (all elements are $0$), the **identity** matrix $I$ (ones on the main diagonal, zeros elsewhere), a **diagonal** matrix, an **upper triangular** matrix (only zeros below the diagonal). The **transpose** $A^T$ of a matrix is formed when we write the rows as columns: $(A^T)_{ij} = a_{ji}$.

**2. Addition and multiplication by a scalar.** We add only matrices of the same size, and we do it element by element: $(A + B)_{ij} = a_{ij} + b_{ij}$. When multiplying by a number $\lambda$ we multiply every element: $(\lambda A)_{ij} = \lambda a_{ij}$. These operations behave as they do with numbers (commutativity, associativity, distributivity).

**3. Matrix multiplication.** The product $AB$ exists only if $A$ has as many columns as $B$ has rows. If $A$ is of size $m \times n$ and $B$ of size $n \times p$, then $AB$ is of size $m \times p$:

$$(AB)_{ij} = \sum_{k=1}^{n} a_{ik} b_{kj} = a_{i1}b_{1j} + a_{i2}b_{2j} + \dots + a_{in}b_{nj}.$$

The element in position $(i, j)$ is therefore the “dot product” of the $i$-th row of the matrix $A$ and the $j$-th column of the matrix $B$. Important:

- Multiplication is **not commutative**: in general $AB \neq BA$ (often one of the products does not even exist).
- We have associativity $(AB)C = A(BC)$ and distributivity $A(B + C) = AB + AC$.
- $AI = IA = A$, the identity matrix is the “one”.
- $AB = 0$ does **not** imply $A = 0$ or $B = 0$.
- $(AB)^T = B^T A^T$ (the order is reversed). *Proof:* $\big((AB)^T\big)_{ij} = (AB)_{ji} = \sum_k a_{jk}b_{ki} = \sum_k (B^T)_{ik}(A^T)_{kj} = (B^TA^T)_{ij}$.

:::premisli
Is $(A + B)^2 = A^2 + 2AB + B^2$ true for square matrices?
---
Not in general. By distributivity $(A + B)^2 = A^2 + AB + BA + B^2$, which is equal to $A^2 + 2AB + B^2$ only if $AB = BA$.
:::

**4. The determinant of a $2 \times 2$ and a $3 \times 3$ matrix.** For $2 \times 2$:

$$\det A = \begin{vmatrix} a & b \\ c & d \end{vmatrix} = ad - bc.$$

For $3 \times 3$ we use **expansion along a row** (Laplace expansion). Along the first row:

$$\det A = a_{11} \begin{vmatrix} a_{22} & a_{23} \\ a_{32} & a_{33} \end{vmatrix} - a_{12} \begin{vmatrix} a_{21} & a_{23} \\ a_{31} & a_{33} \end{vmatrix} + a_{13} \begin{vmatrix} a_{21} & a_{22} \\ a_{31} & a_{32} \end{vmatrix}.$$

The **minor** $M_{ij}$ is the determinant of the matrix of order $n - 1$ that remains when we cross out the $i$-th row and the $j$-th column, and the **cofactor** (algebraic complement) is $C_{ij} = (-1)^{i+j} M_{ij}$.

**Theorem (Laplace expansion).** Let $A$ be a square matrix of order $n \ge 2$. Then $\det A = \sum_{j=1}^n a_{ij} C_{ij}$ for every row $i$, and $\det A = \sum_{i=1}^n a_{ij} C_{ij}$ for every column $j$. But if we multiply row $i$ by the cofactors of **another** row $k \neq i$, we have $\sum_j a_{ij}C_{kj} = 0$ (this is the expansion of a matrix with two equal rows). The signs form a chessboard $\begin{smallmatrix} + & - & + \\ - & + & - \\ + & - & + \end{smallmatrix}$. We can expand along any row or column; it is best to choose the one with the most zeros. For $3 \times 3$ you can also use Sarrus' rule (copy the first two columns to the right of the matrix, add the three products along the downward diagonals, subtract the three along the upward ones), but it does **not** hold for larger matrices.

**5. Properties of the determinant** ($A$, $B$ square matrices of order $n$):

- $\det A^T = \det A$, so everything that holds for rows also holds for columns.
- If we swap two rows, the determinant changes sign.
- If we multiply one row by $\lambda$, the determinant is multiplied by $\lambda$. Therefore $\det(\lambda A) = \lambda^n \det A$.
- If we add a multiple of one row to another row, the determinant does **not** change. *Justification:* the determinant is linear in every row (this can be seen from the Laplace expansion along that row), so it splits into $\det A + \lambda \det A'$, where $A'$ has two equal rows and $\det A' = 0$.
- If a matrix has a zero row or two equal (proportional) rows, then $\det A = 0$. *Justification:* swapping equal rows does not change the matrix, but the determinant changes sign, so $\det A = -\det A$ and $\det A = 0$.
- The determinant of a triangular matrix is the product of the diagonal elements.
- $\det(AB) = \det A \cdot \det B$ (but in general $\det(A + B) \neq \det A + \det B$).

These properties make quick calculation possible: with row operations we bring the matrix to triangular form and multiply the diagonal. Example: in the matrix $\begin{bmatrix} 1 & 2 & 1 \\ 2 & 5 & 3 \\ 1 & 4 & 6 \end{bmatrix}$ we subtract twice the first row from the second and the first row from the third, and get $\begin{bmatrix} 1 & 2 & 1 \\ 0 & 1 & 1 \\ 0 & 2 & 5 \end{bmatrix}$. Then we subtract twice the second row from the third: $\begin{bmatrix} 1 & 2 & 1 \\ 0 & 1 & 1 \\ 0 & 0 & 3 \end{bmatrix}$. None of these operations changes the determinant, so $\det = 1 \cdot 1 \cdot 3 = 3$. When calculating by hand it is worth combining both ways: first we use row operations to produce zeros in one column, then we expand along that column.

:::premisli
A matrix of order $3$ has the rows $(1, 2, 3)$, $(4, 5, 6)$ and $(7, 8, 9)$. What is its determinant, without expanding?
---
$0$. We subtract: the third minus the second is $(3, 3, 3)$, the second minus the first is also $(3, 3, 3)$. These operations do not change the determinant, and the new matrix has two equal rows.
:::

**6. The inverse matrix.** A square matrix $A$ of order $n$ is **invertible** (non-singular) if there exists a matrix $X$ of order $n$ such that $AX = XA = I$. There is only one such $X$: if $X$ and $Y$ are inverses, then $X = XI = X(AY) = (XA)Y = Y$. We denote it by $A^{-1}$.

**Theorem (invertibility).** Let $A$ be a square matrix of order $n$. Then

$$A \text{ is invertible} \iff \det A \neq 0,$$

and in that case $A^{-1} = \dfrac{1}{\det A}\operatorname{adj} A$, where the **adjugate** $\operatorname{adj} A = [C_{ij}]^T$ is the transposed matrix of cofactors.

*Proof.* ($\Rightarrow$) $1 = \det I = \det(AA^{-1}) = \det A \cdot \det A^{-1}$, so $\det A \neq 0$ and $\det A^{-1} = 1/\det A$. ($\Leftarrow$) By Laplace's theorem, $(A\operatorname{adj} A)_{ik} = \sum_j a_{ij}C_{kj}$ is equal to $\det A$ for $i = k$ and to $0$ for $i \neq k$, so $A\operatorname{adj} A = (\det A)I$; likewise $\operatorname{adj} A \cdot A = (\det A)I$. We divide by $\det A \neq 0$. $\square$

For $2 \times 2$: $\begin{bmatrix} a & b \\ c & d \end{bmatrix}^{-1} = \dfrac{1}{ad - bc} \begin{bmatrix} d & -b \\ -c & a \end{bmatrix}$ (swap the diagonal elements, change the sign of the other two, divide by the determinant).

The adjugate works for any order but requires $n^2$ minors. For larger matrices the **Gauss-Jordan method** is faster: we use row operations to transform the matrix $[A \mid I]$ into $[I \mid A^{-1}]$. Rules for invertible $A$, $B$ of the same order: $(AB)^{-1} = B^{-1}A^{-1}$ (*proof:* $(AB)(B^{-1}A^{-1}) = AIA^{-1} = I$ and likewise from the other side), $(A^T)^{-1} = (A^{-1})^T$, $\det A^{-1} = 1/\det A$.

**Theorem (systems).** Let $A$ be square. If $\det A \neq 0$, the system $A\vec{x} = \vec{b}$ has exactly one solution $\vec{x} = A^{-1}\vec{b}$ for every $\vec{b}$; by **Cramer's rule** $x_j = \det A_j/\det A$, where we get $A_j$ by replacing the $j$-th column with $\vec{b}$. The homogeneous system $A\vec{x} = \vec{0}$ has a non-trivial solution if and only if $\det A = 0$.

## Rešeni primeri

### Example 1 (easier)

The matrices $A = \begin{bmatrix} 2 & 1 \\ 3 & -1 \end{bmatrix}$ and $B = \begin{bmatrix} 1 & 4 \\ 0 & 2 \end{bmatrix}$ are given. Calculate $A + B$, $3A$, $AB$ and $BA$. Is $AB = BA$?

**Podatki:** $A = \begin{bmatrix} 2 & 1 \\ 3 & -1 \end{bmatrix}$, $B = \begin{bmatrix} 1 & 4 \\ 0 & 2 \end{bmatrix}$, scalar $3$
**Iščemo:** $A + B$, $3A$, $AB$, $BA$ and a comparison of $AB$ with $BA$

:::formula
$(A + B)_{ij} = a_{ij} + b_{ij}$, $(\lambda A)_{ij} = \lambda a_{ij}$, $(AB)_{ij} = \sum_k a_{ik} b_{kj}$ (row times column)
:::

**Rešitev:**

1. $A + B = \begin{bmatrix} 2 + 1 & 1 + 4 \\ 3 + 0 & -1 + 2 \end{bmatrix} = \begin{bmatrix} 3 & 5 \\ 3 & 1 \end{bmatrix}$.
2. $3A = \begin{bmatrix} 6 & 3 \\ 9 & -3 \end{bmatrix}$.
3. $AB$: the first row of $A$ times the first column of $B$: $2 \cdot 1 + 1 \cdot 0 = 2$; times the second column: $2 \cdot 4 + 1 \cdot 2 = 10$. Second row: $3 \cdot 1 + (-1) \cdot 0 = 3$ and $3 \cdot 4 + (-1) \cdot 2 = 10$. So $AB = \begin{bmatrix} 2 & 10 \\ 3 & 10 \end{bmatrix}$.
4. $BA$: $1 \cdot 2 + 4 \cdot 3 = 14$, $1 \cdot 1 + 4 \cdot (-1) = -3$, $0 \cdot 2 + 2 \cdot 3 = 6$, $0 \cdot 1 + 2 \cdot (-1) = -2$. So $BA = \begin{bmatrix} 14 & -3 \\ 6 & -2 \end{bmatrix}$.
5. Check with the determinant: $\det A = -2 - 3 = -5$, $\det B = 2$, $\det(AB) = 20 - 30 = -10 = (-5) \cdot 2$. Also $\det(BA) = -28 + 18 = -10$.
6. Answer: $A + B = \begin{bmatrix} 3 & 5 \\ 3 & 1 \end{bmatrix}$, $3A = \begin{bmatrix} 6 & 3 \\ 9 & -3 \end{bmatrix}$, $AB = \begin{bmatrix} 2 & 10 \\ 3 & 10 \end{bmatrix}$, $BA = \begin{bmatrix} 14 & -3 \\ 6 & -2 \end{bmatrix}$; since the products are different, $AB \neq BA$.

### Example 2

Find the inverse of the matrix $A = \begin{bmatrix} 4 & 7 \\ 2 & 6 \end{bmatrix}$ and use it to solve the system $4x + 7y = 1$, $2x + 6y = 2$.

**Podatki:** $A = \begin{bmatrix} 4 & 7 \\ 2 & 6 \end{bmatrix}$, right-hand side $\vec{b} = \begin{bmatrix} 1 \\ 2 \end{bmatrix}$
**Iščemo:** $A^{-1}$ and the solution $\vec{x} = (x, y)$

:::formula
$\begin{bmatrix} a & b \\ c & d \end{bmatrix}^{-1} = \dfrac{1}{ad - bc} \begin{bmatrix} d & -b \\ -c & a \end{bmatrix}$, $\vec{x} = A^{-1}\vec{b}$
:::

**Rešitev:**

1. $\det A = 4 \cdot 6 - 7 \cdot 2 = 24 - 14 = 10 \neq 0$, so $A$ is invertible.
2. $A^{-1} = \dfrac{1}{10} \begin{bmatrix} 6 & -7 \\ -2 & 4 \end{bmatrix} = \begin{bmatrix} 0.6 & -0.7 \\ -0.2 & 0.4 \end{bmatrix}$.
3. Check: $AA^{-1}$ has the elements $4 \cdot 0.6 + 7 \cdot (-0.2) = 1$, $4 \cdot (-0.7) + 7 \cdot 0.4 = 0$, $2 \cdot 0.6 + 6 \cdot (-0.2) = 0$, $2 \cdot (-0.7) + 6 \cdot 0.4 = 1$, so $AA^{-1} = I$.
4. $\vec{x} = A^{-1}\vec{b}$: $x = 0.6 \cdot 1 - 0.7 \cdot 2 = -0.8$, $y = -0.2 \cdot 1 + 0.4 \cdot 2 = 0.6$.
5. Check in the equations: $4 \cdot (-0.8) + 7 \cdot 0.6 = -3.2 + 4.2 = 1$ and $2 \cdot (-0.8) + 6 \cdot 0.6 = -1.6 + 3.6 = 2$.
6. Answer: $A^{-1} = \begin{bmatrix} 0.6 & -0.7 \\ -0.2 & 0.4 \end{bmatrix}$, and the solution of the system is $x = -0.8$, $y = 0.6$.

### Example 3 (harder)

The matrix $A = \begin{bmatrix} 1 & 2 & 3 \\ 0 & 1 & 4 \\ 5 & 6 & a \end{bmatrix}$ with the parameter $a \in \mathbb R$ is given. For which $a$ is $A$ invertible? For $a = 0$ find $A^{-1}$ with the adjugate and determine $\det(2A)$ and $\det A^{-1}$. Also justify that $\det(2A^TA^{-1}) = 8$ for every admissible $a$.

**Podatki:** $A = \begin{bmatrix} 1 & 2 & 3 \\ 0 & 1 & 4 \\ 5 & 6 & a \end{bmatrix}$ (order $n = 3$), factor $2$
**Iščemo:** the condition for invertibility, $A^{-1}$ for $a = 0$, $\det(2A)$, $\det A^{-1}$, $\det(2A^TA^{-1})$

:::formula
$\det A = \sum_j a_{1j} C_{1j}$, $C_{ij} = (-1)^{i+j} M_{ij}$, $A^{-1} = \dfrac{1}{\det A}[C_{ij}]^T$, $\det(\lambda A) = \lambda^n \det A$, $\det A^{-1} = \dfrac{1}{\det A}$
:::

**Rešitev:**

1. Expansion along the first row: $\det A = 1 \cdot (1 \cdot a - 4 \cdot 6) - 2 \cdot (0 \cdot a - 4 \cdot 5) + 3 \cdot (0 \cdot 6 - 1 \cdot 5) = a - 24 + 40 - 15 = a + 1$.
2. By the theorem on invertibility, $A$ is invertible if and only if $a + 1 \neq 0$, that is, for $a \neq -1$. For $a = 0$ we have $\det A = 1$.
3. Cofactors of the first row ($a = 0$): $C_{11} = -24$, $C_{12} = -(0 - 20) = 20$, $C_{13} = 0 - 5 = -5$.
4. Second row: $C_{21} = -(2 \cdot 0 - 3 \cdot 6) = 18$, $C_{22} = 1 \cdot 0 - 3 \cdot 5 = -15$, $C_{23} = -(1 \cdot 6 - 2 \cdot 5) = 4$.
5. Third row: $C_{31} = 2 \cdot 4 - 3 \cdot 1 = 5$, $C_{32} = -(1 \cdot 4 - 3 \cdot 0) = -4$, $C_{33} = 1 \cdot 1 - 2 \cdot 0 = 1$.
6. The adjugate is the transposed matrix of cofactors; since $\det A = 1$: $A^{-1} = \begin{bmatrix} -24 & 18 & 5 \\ 20 & -15 & -4 \\ -5 & 4 & 1 \end{bmatrix}$.
7. Check (first row of $A$ times the columns of $A^{-1}$): $-24 + 40 - 15 = 1$, $18 - 30 + 12 = 0$, $5 - 8 + 3 = 0$. The same for the other rows, so $AA^{-1} = I$.
8. $\det(2A) = 2^3 \cdot 1 = 8$, because each of the three rows is multiplied by $2$; $\det A^{-1} = 1/1 = 1$.
9. For every $a \neq -1$: $\det(2A^TA^{-1}) = 2^3 \det A^T \det A^{-1} = 8 \cdot (a + 1) \cdot \frac{1}{a + 1} = 8$ (multiplicativity and $\det A^T = \det A$).
10. Answer: $A$ is invertible for $a \neq -1$; for $a = 0$ we have $A^{-1} = \begin{bmatrix} -24 & 18 & 5 \\ 20 & -15 & -4 \\ -5 & 4 & 1 \end{bmatrix}$, $\det(2A) = 8$ and $\det A^{-1} = 1$; $\det(2A^TA^{-1}) = 8$ regardless of $a$.

## Pogoste napake

- **Multiplying element by element.** A student multiplies the elements in the same positions, as in addition. Correct: an element of the product is the sum of the products of a row of the first matrix and a column of the second.
- **Swapped order.** From $AX = B$ a student concludes $X = BA^{-1}$. Since multiplication is not commutative, the correct result is $X = A^{-1}B$ (we multiply by $A^{-1}$ from the left).
- **Non-existent product.** Matrices of size $2 \times 3$ and $2 \times 3$ cannot be multiplied; the inner dimensions must match.
- **$\det(\lambda A) = \lambda \det A$.** The correct result is $\lambda^n \det A$, because each of the $n$ rows is multiplied by $\lambda$.
- **Forgotten sign of a cofactor** or forgotten transposition in the adjugate. Check: $AA^{-1}$ must give $I$.
- **Sarrus' rule for $4 \times 4$.** It holds only for $3 \times 3$; for larger matrices expand or bring the matrix to triangular form.
- **Dividing by a matrix.** The notation $B/A$ does not exist; we speak of multiplying by the inverse matrix, and only if $\det A \neq 0$.

## Povzetek

- An $m \times n$ matrix has $m$ rows and $n$ columns; $a_{ij}$ is in the $i$-th row and the $j$-th column.
- We add element by element (same size); $(AB)_{ij} = \sum_k a_{ik}b_{kj}$ exists for $(m \times n)(n \times p)$; $AB \neq BA$ in general.
- $\det \begin{bmatrix} a & b \\ c & d \end{bmatrix} = ad - bc$; we expand larger determinants along a row or column with the cofactors $C_{ij} = (-1)^{i+j}M_{ij}$.
- Properties: $\det A^T = \det A$, swapping rows changes the sign, adding a multiple of a row does not change the determinant, $\det(AB) = \det A \det B$, $\det(\lambda A) = \lambda^n \det A$.
- $A$ is invertible if and only if $\det A \neq 0$; $A^{-1} = \frac{1}{\det A}\operatorname{adj} A$ or Gauss-Jordan $[A \mid I] \to [I \mid A^{-1}]$.
- $(AB)^{-1} = B^{-1}A^{-1}$, $\det A^{-1} = 1/\det A$, the solution of $A\vec{x} = \vec{b}$ is $\vec{x} = A^{-1}\vec{b}$.

## Za izpit

You must be able to state:

- the definition of the matrix product with the condition for its existence, and the proof of $(AB)^T = B^TA^T$,
- the definitions of a minor and a cofactor, and the Laplace expansion along a row and a column,
- the properties of the determinant under row operations with their justification, $\det(AB) = \det A\det B$ and $\det(\lambda A) = \lambda^n\det A$,
- the definition of an invertible matrix, the uniqueness of the inverse and the theorem “$A$ is invertible $\iff \det A \neq 0$” with its proof (adjugate),
- the proof of $(AB)^{-1} = B^{-1}A^{-1}$, Cramer's rule and the condition for a non-trivial solution of $A\vec{x} = \vec{0}$.

### Task 1

The matrices $A = \begin{bmatrix} 3 & 1 & 0 \\ 1 & 2 & 1 \\ 0 & 1 & 3 \end{bmatrix}$ and $B = \begin{bmatrix} 2 & 0 \\ 1 & 1 \\ 3 & -1 \end{bmatrix}$ are given. Solve the matrix equation $AX = 2X + B$.

**Rešitev:**

1. We rearrange: $AX - 2X = B$, $(A - 2I)X = B$. Careful: $AX - 2X = (A - 2I)X$, not $(A - 2)X$, because we cannot subtract a number from a matrix.
2. $A - 2I = \begin{bmatrix} 1 & 1 & 0 \\ 1 & 0 & 1 \\ 0 & 1 & 1 \end{bmatrix}$, expansion along the first row: $\det = 1 \cdot (0 - 1) - 1 \cdot (1 - 0) + 0 = -2 \neq 0$, so it is invertible.
3. Cofactors: $C_{11} = -1$, $C_{12} = -1$, $C_{13} = 1$, $C_{21} = -1$, $C_{22} = 1$, $C_{23} = -1$, $C_{31} = 1$, $C_{32} = -1$, $C_{33} = -1$.
4. $(A - 2I)^{-1} = \dfrac{1}{-2}\begin{bmatrix} -1 & -1 & 1 \\ -1 & 1 & -1 \\ 1 & -1 & -1 \end{bmatrix} = \dfrac12\begin{bmatrix} 1 & 1 & -1 \\ 1 & -1 & 1 \\ -1 & 1 & 1 \end{bmatrix}$.
5. Multiply by the inverse from the left: $X = (A - 2I)^{-1}B = \dfrac12\begin{bmatrix} 2 + 1 - 3 & 0 + 1 + 1 \\ 2 - 1 + 3 & 0 - 1 - 1 \\ -2 + 1 + 3 & 0 + 1 - 1 \end{bmatrix} = \begin{bmatrix} 0 & 1 \\ 2 & -1 \\ 1 & 0 \end{bmatrix}$.
6. Check: $(A - 2I)X$ has the rows $(2, 0)$, $(1, 1)$, $(3, -1)$, which is $B$.
7. Answer: $X = \begin{bmatrix} 0 & 1 \\ 2 & -1 \\ 1 & 0 \end{bmatrix}$. The expression $X = B(A - 2I)^{-1}$ would be wrong (and the product of a $3 \times 2$ and a $3 \times 3$ matrix does not even exist).

### Task 2

For which $a \in \mathbb R$ does the homogeneous system $A\vec{x} = \vec{0}$ with $A = \begin{bmatrix} a & 1 & 1 & 1 \\ 1 & a & 1 & 1 \\ 1 & 1 & a & 1 \\ 1 & 1 & 1 & a \end{bmatrix}$ have a non-trivial solution? For $a = -3$ find all of them.

**Rešitev:**

1. Add the other three rows to the first (the determinant does not change): the first row is $(a + 3, a + 3, a + 3, a + 3)$.
2. Take $a + 3$ out of it: $\det A = (a + 3)\det\begin{bmatrix} 1 & 1 & 1 & 1 \\ 1 & a & 1 & 1 \\ 1 & 1 & a & 1 \\ 1 & 1 & 1 & a \end{bmatrix}$.
3. Subtract the first row from the 2nd, 3rd and 4th rows: we get an upper triangular matrix with the diagonal $1, a - 1, a - 1, a - 1$, so $\det A = (a + 3)(a - 1)^3$.
4. A non-trivial solution exists if and only if $\det A = 0$, that is, for $a = -3$ or $a = 1$.
5. For $a = -3$ let $s = x_1 + x_2 + x_3 + x_4$. Equation $i$ reads $(a - 1)x_i + s = 0$, so $-4x_i + s = 0$ and $x_i = \frac s4$ for all $i$.
6. All the components are equal, $x_1 = x_2 = x_3 = x_4 = t$; check: $-3t + t + t + t = 0$.
7. Answer: $a \in \{-3, 1\}$; for $a = -3$ the solutions are $\vec{x} = t(1, 1, 1, 1)$, $t \in \mathbb R$ (for $a = 1$ all $\vec{x}$ with $x_1 + x_2 + x_3 + x_4 = 0$).

### Task 3

Let $A$ be a square matrix of order $n$. State precisely and prove the theorem on invertibility. Then justify whether there exists a real matrix $A$ of order $3$ for which $A^2 = -I$.

**Rešitev:**

1. Theorem: $A$ is invertible if and only if $\det A \neq 0$; in that case $A^{-1} = \frac{1}{\det A}\operatorname{adj} A$.
2. ($\Rightarrow$) From $AA^{-1} = I$ and multiplicativity: $\det A \cdot \det A^{-1} = 1$, so $\det A \neq 0$.
3. ($\Leftarrow$) The Laplace expansion gives $A\operatorname{adj} A = \operatorname{adj} A \cdot A = (\det A)I$ (on the diagonal the expansion itself, off the diagonal the expansion of a matrix with two equal rows). We divide by $\det A$.
4. Suppose that $A^2 = -I$ for a real $A$ of order $3$. Then $(\det A)^2 = \det(A^2) = \det(-I) = (-1)^3 = -1$.
5. The square of a real number is not negative, so this is a contradiction.
6. Answer: such a matrix does not exist. For order $2$, however, it does, for example $\begin{bmatrix} 0 & -1 \\ 1 & 0 \end{bmatrix}$ (rotation through $90°$), since $\det(-I) = (-1)^2 = 1$.

## Drugače: Na sliki

The columns of the matrix $A = \begin{bmatrix} 3 & 1 \\ 0 & 2 \end{bmatrix}$ are the vectors $(3, 0)$ and $(1, 2)$. The map $\vec{x} \mapsto A\vec{x}$ sends the unit square (vertices $(0{,}0)$, $(1{,}0)$, $(1{,}1)$, $(0{,}1)$) to the parallelogram spanned by the columns:

:::risba graf
opis: The unit square with vertices (0, 0), (1, 0), (1, 1), (0, 1) and its image, the parallelogram with vertices (0, 0), (3, 0), (4, 2), (1, 2). The parallelogram is spanned by the columns of the matrix, the vectors (3, 0) and (1, 2); its base is 3, its height 2 and its area 6.
x: -1 .. 5 | 1 | x
y: -1 .. 3 | 1 | y
enako: da
lik: 0; 0 -> 3; 0 -> 4; 2 -> 1; 2 | oranžna
lik: 0; 0 -> 1; 0 -> 1; 1 -> 0; 1 | modra
puščica: 0; 0 -> 3; 0 | (3, 0) | pod | debelo
puščica: 0; 0 -> 1; 2 |  |  | debelo
napis: 1; 2 | (1, 2) | nad
točka: 4; 2 | (4, 2) | desno
napis: 2,5; 1,4 | area 6 | sredina
podnapis: The unit square (blue) is mapped to a parallelogram (orange) with area 6
:::

The area of the parallelogram is base times height $= 3 \cdot 2 = 6$, which is exactly $\det A = 3 \cdot 2 - 1 \cdot 0 = 6$. The absolute value of the determinant therefore tells us **by what factor the map enlarges area** (in space, volume). A negative sign means that the map reverses orientation (like a reflection). If $\det A = 0$, the square collapses into a line segment or a point: the map loses a dimension and cannot be inverted, so $A^{-1}$ does not exist.

## Drugače: Uporaba v stroki

**Spectrophotometry of a mixture.** By the Beer-Lambert law, the absorbance of a mixture of two substances at the wavelength $\lambda_k$ is $A_k = (\varepsilon_{k1}c_1 + \varepsilon_{k2}c_2)\,l$. A measurement at two wavelengths gives a $2 \times 2$ system. For $\varepsilon = \begin{bmatrix} 2000 & 500 \\ 300 & 1500 \end{bmatrix}\,\mathrm{L\,mol^{-1}\,cm^{-1}}$, $l = 1\,\mathrm{cm}$ and the absorbances $0.30$ and $0.33$ we have $\det \varepsilon = 2.85 \cdot 10^6$ and, by Cramer's rule, $c_1 = \frac{0.30 \cdot 1500 - 500 \cdot 0.33}{2.85 \cdot 10^6} = 1.0 \cdot 10^{-4}\,\mathrm{mol/L}$, $c_2 = \frac{2000 \cdot 0.33 - 300 \cdot 0.30}{2.85 \cdot 10^6} = 2.0 \cdot 10^{-4}\,\mathrm{mol/L}$. We choose the wavelengths so that the determinant is far from $0$; with almost identical spectra the system is ill-conditioned and a small error in absorbance changes the concentrations a great deal.

**Stoichiometry and material balances.** Balancing a reaction equation is a homogeneous system: each element gives one equation for the stoichiometric coefficients, and a non-trivial solution exists because there are more unknowns than independent equations. Material balances of a process with several streams and components (distillation, recycling into a reactor) lead to $A\vec{x} = \vec{b}$; $\det A = 0$ means that the balances are dependent and a measurement is missing.

**Crystallography.** The unit cell of a crystal is spanned by the vectors $\vec a$, $\vec b$, $\vec c$; its volume is the absolute value of the determinant of the matrix whose rows are their components. From this and the mass of the cell we calculate the density of the crystal.

**Population biology.** In the Leslie model the population by age class after one year is $\vec{x}_{t+1} = L\vec{x}_t$, and after ten years $L^{10}\vec{x}_t$.

## Drugače: Korak za korakom s številkami

Let us calculate the product of $C = \begin{bmatrix} 1 & 0 & 2 \\ -1 & 3 & 1 \end{bmatrix}$ and $D = \begin{bmatrix} 3 & 1 \\ 2 & 1 \\ 1 & 0 \end{bmatrix}$ and the determinant of the result.

1. **Sizes:** $C$ is $2 \times 3$, $D$ is $3 \times 2$. The inner dimensions ($3$ and $3$) match, and the result will be $2 \times 2$.
2. **Element $(1{,}1)$:** the first row of $C$ $(1, 0, 2)$ and the first column of $D$ $(3, 2, 1)$: $1 \cdot 3 + 0 \cdot 2 + 2 \cdot 1 = 5$.
3. **Element $(1{,}2)$:** $(1, 0, 2)$ and $(1, 1, 0)$: $1 + 0 + 0 = 1$.
4. **Element $(2{,}1)$:** $(-1, 3, 1)$ and $(3, 2, 1)$: $-3 + 6 + 1 = 4$.
5. **Element $(2{,}2)$:** $(-1, 3, 1)$ and $(1, 1, 0)$: $-1 + 3 + 0 = 2$.
6. **Result:** $CD = \begin{bmatrix} 5 & 1 \\ 4 & 2 \end{bmatrix}$.
7. **Determinant:** $\det(CD) = 5 \cdot 2 - 1 \cdot 4 = 6$. Since it is different from $0$, $CD$ is invertible: $(CD)^{-1} = \frac{1}{6}\begin{bmatrix} 2 & -1 \\ -4 & 5 \end{bmatrix}$.

Note: $DC$ is a $3 \times 3$ matrix, so it has a different size. We cannot use the rule $\det(CD) = \det C \cdot \det D$ here, because $C$ and $D$ are not square.

## Drugače: Bolj natančno

**Definition of the determinant.** For a square matrix of order $n$

$$\det A = \sum_{\sigma \in S_n} \operatorname{sgn}(\sigma)\, a_{1\sigma(1)} a_{2\sigma(2)} \cdots a_{n\sigma(n)},$$

where the sum runs over all $n!$ permutations $\sigma$ of the set $\{1, \dots, n\}$, and $\operatorname{sgn}(\sigma) = \pm 1$ is the sign of the permutation (an even or odd number of transpositions). For $n = 2$ we get $a_{11}a_{22} - a_{12}a_{21}$. The determinant is the only function that is linear in every row, alternating (swapping two rows changes the sign) and has $\det I = 1$. All the other properties follow from these three, including the Laplace expansion.

**Why $(AB)^{-1} = B^{-1}A^{-1}$.** We calculate $(AB)(B^{-1}A^{-1}) = A(BB^{-1})A^{-1} = AIA^{-1} = AA^{-1} = I$ and similarly $(B^{-1}A^{-1})(AB) = I$. Since the inverse is unique (if $X$ and $Y$ are inverses, then $X = XI = X(AY) = (XA)Y = Y$), this is the inverse.

**Why invertibility means $\det A \neq 0$.** If $A^{-1}$ exists, then $1 = \det I = \det(AA^{-1}) = \det A \cdot \det A^{-1}$, so $\det A \neq 0$. Conversely: from the Laplace expansion it follows that $A \operatorname{adj} A = (\det A) I$, because the sum $\sum_j a_{ij}C_{kj}$ for $i \ne k$ is the determinant of a matrix with two equal rows and is equal to $0$. If $\det A \neq 0$, we divide and get $A^{-1} = \frac{1}{\det A}\operatorname{adj} A$.

**Cramer's rule.** If $\det A \neq 0$, the solution of the system $A\vec{x} = \vec{b}$ is $x_j = \det A_j / \det A$, where we get $A_j$ by replacing the $j$-th column of the matrix $A$ with $\vec{b}$. The rule is important in theory, but for calculating large systems Gaussian elimination is much faster: expansion by the definition requires about $n!$ products, elimination about $n^3$ operations.

## Preveri se

? What is $\det \begin{bmatrix} 3 & 2 \\ 1 & 4 \end{bmatrix}$?
- $14$
+ $10$
- $5$
> $3 \cdot 4 - 2 \cdot 1 = 12 - 2 = 10$. You get the answer $14$ if you add the products instead of subtracting them.

? The matrix $A$ is of size $2 \times 3$ and the matrix $B$ of size $3 \times 4$. What is the size of $AB$?
+ $2 \times 4$
- $3 \times 3$
- the product does not exist
> The inner dimensions ($3$ and $3$) match, and the outer dimensions $2$ and $4$ give the size of the product.

? For a matrix $A$ of order $3$ we have $\det A = 5$. What is $\det(2A)$?
- $10$
~ It would be so if we multiplied only one row by $2$.
- $30$
~ We do not multiply the factor $2$ by the number of rows but raise it to that power: $2^3$.
+ $40$
> We multiply each of the three rows by $2$, so $\det(2A) = 2^3 \cdot 5 = 40$.

? Which of the matrices is **not** invertible?
- $\begin{bmatrix} 2 & 1 \\ 1 & 2 \end{bmatrix}$
+ $\begin{bmatrix} 2 & 4 \\ 1 & 2 \end{bmatrix}$
- $\begin{bmatrix} 0 & 1 \\ 1 & 0 \end{bmatrix}$
> The determinant is $2 \cdot 2 - 4 \cdot 1 = 0$; the rows are proportional. The other two have the determinants $3$ and $-1$.

:::simboli
A, B | matrices | |
a_{ij} | element of the matrix A in the i-th row and j-th column | |
b_{ij} | element of the matrix B in the i-th row and j-th column | |
i | row index | |
j | column index | |
k | summation index in matrix multiplication | | | runs from 1 to n
n | number of columns (order of a square matrix) | |
a | element of a matrix of order 2 | | | in Example 3 and Task 2 a real parameter in the matrix
b | element of a matrix of order 2 | | | with the indices b_ij: element of the matrix B
c, d | elements of a matrix of order 2 | |
\lambda | number by which we multiply a matrix | |
\vec{x} | vector of the unknowns of the system | \vec{x} = A^{-1}\vec{b} |
\vec{b} | vector of the right-hand sides of the system | |
C_{ij} | cofactor (algebraic complement) of the element a_ij | C_{ij} = (-1)^{i+j} M_{ij} |
C_{1j} | cofactor of the element a_1j in the first row | C_{1j} = (-1)^{1+j} M_{1j} | | expansion of the determinant along the first row
M_{ij} | minor without the i-th row and the j-th column | |
\sigma | permutation of the set {1, …, n} | | | sgn(σ) = ±1 is the sign of the permutation
S_n | set of all permutations of n elements | | | has n! elements
T | symbol for transposition | | | A^T: we write the rows as columns
:::
