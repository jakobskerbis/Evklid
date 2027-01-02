---
izvirnik: 0ded50ff9dd6
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An experiment for the kitchen table. Roll out some biscuit dough, press a circle into it with a glass of diameter $8\,\mathrm{cm}$, and with a knife lightly score two perpendicular lines through its centre, at a slant to the edge of the table. Then roll the dough a few times with the rolling pin, only in the direction away from you.

What do you measure? The circle becomes an ellipse. For example: in the rolling direction it measures $12\,\mathrm{cm}$, across it still approximately $8\,\mathrm{cm}$. The scored lines are no longer perpendicular. The axes of the ellipse, however, are perpendicular: one points in the rolling direction, the other across it. Along these two directions the dough has only stretched (by factors of $1.5$ and $1$), and nothing has turned.

Now just rotate the dough on the table, or turn it over. The circle remains a circle of diameter $8\,\mathrm{cm}$, and the scored lines remain perpendicular.

The first map (*self-adjoint*) only stretches in a few perpendicular directions. The second (*orthogonal*) preserves lengths and angles. You will meet both in physics, statistics and numerical analysis. The **spectral theorem** says that every self-adjoint map is really as simple as rolling dough: in the right orthogonal basis it is diagonal. With this you can draw any curve of the form $ax^2+bxy+cy^2=d$ and quickly find out whether an expression is always positive.

## Razlaga

**1. The inner product and the adjoint.** We work in a finite-dimensional real inner product space, most often in $\mathbb{R}^n$ with $\langle x, y\rangle = x^T y$. For a linear map $A$ the **adjoint map** $A^*$ is the one that you can “move” to the other side of the inner product:

$$\langle Ax, y\rangle = \langle x, A^*y\rangle \quad \text{for all } x, y.$$

In an orthonormal basis the matrix of the adjoint is simply the transposed matrix: $A^* = A^T$. On a complex space it is $\overline{A}^{\,T}$ (transpose and conjugate).

*Preveri:* what is the adjoint of the matrix $\begin{pmatrix}1&2\\0&3\end{pmatrix}$ in the standard basis? (Odgovor: $\begin{pmatrix}1&0\\2&3\end{pmatrix}$.)

**2. Orthogonal maps.** A map $Q$ is **orthogonal** if it preserves the inner product: $\langle Qx, Qy\rangle = \langle x, y\rangle$. Since length and angle are expressed by the inner product, $Q$ preserves lengths and angles, just like rotating the dough or turning it over. The condition in matrix form:

$$Q^T Q = I, \quad \text{so } Q^{-1} = Q^T.$$

This means that the columns of $Q$ form an **orthonormal basis**: each has length $1$, and any two are perpendicular. From $\det(Q^T Q) = 1$ it follows that $\det Q = \pm 1$: $+1$ for a rotation, $-1$ for a reflection. The complex analogue is a **unitary** map, $\overline{U}^{\,T} U = I$.

*Preveri:* is the matrix $\begin{pmatrix}0&1\\1&0\end{pmatrix}$ orthogonal, and what does it do? (Odgovor: yes; it reflects in the line $y = x$, and its determinant is $-1$.)

:::premisli
The matrix $\begin{pmatrix}1&-1\\1&1\end{pmatrix}$ has perpendicular columns. Is it orthogonal? Predict what it does to a circle.
---
It is not. The columns are perpendicular, but each has length $\sqrt{2}$. The map rotates the circle by $45^\circ$ and enlarges it by a factor of $\sqrt{2}$, so it does not preserve lengths. Only $\tfrac{1}{\sqrt 2}\begin{pmatrix}1&-1\\1&1\end{pmatrix}$ would be orthogonal.
:::

**3. Self-adjoint maps.** A map $A$ is **self-adjoint** if $A^* = A$, that is, $\langle Ax, y\rangle = \langle x, Ay\rangle$. In an orthonormal basis this means that the matrix is **symmetric**: $A^T = A$. On a complex space these are the **Hermitian** matrices.

*Preveri:* is $\begin{pmatrix}2&1\\1&2\end{pmatrix}$ self-adjoint? (Odgovor: yes, it is symmetric.)

**4. Two properties of every self-adjoint map.** First: all the eigenvalues are **real**, even if we allow complex ones (the proof is in “Another way: More precisely”). Second: eigenvectors for **different** eigenvalues are **perpendicular**. The proof of the second is short. Let $Ax = \lambda x$ and $Ay = \mu y$, $\lambda \ne \mu$:

$$\lambda\langle x, y\rangle = \langle Ax, y\rangle = \langle x, Ay\rangle = \mu\langle x, y\rangle.$$

So $(\lambda - \mu)\langle x, y\rangle = 0$ and therefore $\langle x, y\rangle = 0$.

For the matrix $A = \begin{pmatrix}2&1\\1&2\end{pmatrix}$ you can see this in the table:

| vector $x$ | $Ax$ | is $Ax$ parallel to $x$? | factor |
|---|---|---|---|
| $(1, 1)$ | $(3, 3)$ | yes | $3$ |
| $(1, -1)$ | $(1, -1)$ | yes | $1$ |
| $(1, 0)$ | $(2, 1)$ | no, the direction changes | – |

The directions $(1{,}1)$ and $(1,-1)$ are perpendicular, just like the axes of the ellipse on the dough.

*Preveri:* can a symmetric real matrix have the eigenvalue $i$? (Odgovor: no, all its eigenvalues are real.)

**5. The spectral theorem.** For every self-adjoint map $A$ on a finite-dimensional inner product space there exists an **orthonormal basis of eigenvectors**. In matrix form: there exist an orthogonal $Q$ and a diagonal $D$ such that

$$A = Q D Q^T.$$

The columns of $Q$ are orthonormal eigenvectors, and the diagonal of $D$ contains the corresponding eigenvalues. From right to left: $Q^T$ rotates, $D$ stretches along the axes, $Q$ rotates back. The converse also holds: if $A = QDQ^T$, then $A^T = QD^TQ^T = A$. A real matrix is therefore orthogonally diagonalisable if and only if it is symmetric. The complex version: a Hermitian matrix is $UDU^*$ with a unitary $U$ and a real $D$.

The same formula as a sum of projections, where $q_1, \dots, q_n$ are the columns of $Q$: $A = \lambda_1 q_1 q_1^T + \dots + \lambda_n q_n q_n^T$.

*Preveri:* what is $Q^{-1}$ in the spectral decomposition? (Odgovor: $Q^T$, because $Q$ is orthogonal.)

**6. Quadratic forms.** A **quadratic form** on $\mathbb{R}^n$ is a polynomial in which every term has degree $2$, for example $q(x, y) = 5x^2 + 4xy + 2y^2$. You can write every one as $q(x) = x^T A x$ with a **symmetric** $A$: on the diagonal you put the coefficients of $x^2$ and $y^2$, and you **halve** the mixed coefficient between the two off-diagonal places:

$$5x^2 + 4xy + 2y^2 = \begin{pmatrix}x & y\end{pmatrix}\begin{pmatrix}5&2\\2&2\end{pmatrix}\begin{pmatrix}x\\y\end{pmatrix}.$$

With the spectral theorem we introduce new coordinates $u = Q^T x$. Since $Q$ is orthogonal, this is only a rotation (or reflection) of the coordinate system. From $x = Qu$ you get $x^TAx = u^TQ^TAQu = u^TDu$, and since $D$ is diagonal, the mixed terms disappear:

$$q = \lambda_1 u_1^2 + \lambda_2 u_2^2 + \dots + \lambda_n u_n^2.$$

The directions of the eigenvectors are the **principal axes** of the form. The curve $q = c$ with $c > 0$ and $\lambda_1, \lambda_2 > 0$ is an ellipse with semi-axes $\sqrt{c/\lambda_1}$ and $\sqrt{c/\lambda_2}$.

:::premisli
The eigenvalues of a form are $6$ and $1$. Along which eigendirection is the ellipse $q = 6$ longer? Why?
---
Along the eigendirection for $\lambda = 1$. The semi-axis is $\sqrt{c/\lambda}$, so a smaller eigenvalue means a longer semi-axis: the form “grows more slowly” there, and you have to go further from the centre to reach the value $6$.
:::

*Preveri:* which symmetric matrix belongs to the form $x^2 + 6xy + y^2$? (Odgovor: $\begin{pmatrix}1&3\\3&1\end{pmatrix}$.)

**7. Definiteness.** A form is **positive definite** if $q(x) > 0$ for every $x \neq 0$. From $q = \sum \lambda_i u_i^2$ we can read this off at once: it is so if and only if **all the eigenvalues are positive**. If some are positive and some are negative, the form is **indefinite** (the curve $q = 1$ in the plane is a hyperbola). For $2 \times 2$ you can use the trace and the determinant: $\lambda_1 + \lambda_2 = \operatorname{tr} A$ and $\lambda_1 \lambda_2 = \det A$. A positive determinant means that the eigenvalues have the same sign, and a positive trace that both are positive. So the form is positive definite exactly when $\det A > 0$ and $\operatorname{tr} A > 0$.

*Preveri:* is $\begin{pmatrix}5&2\\2&2\end{pmatrix}$ positive definite? (Odgovor: yes, the determinant $6$ and the trace $7$ are positive.)

## Rešeni primeri

### Example 1 (easier): a rotating tray

On a rotating spice tray there is a salt jar at the point $(5, 0)$, measured in centimetres from the axis of rotation. We turn the tray; this is described by the matrix $Q = \tfrac15\begin{pmatrix}3&-4\\4&3\end{pmatrix}$. Is $Q$ orthogonal? Where does the jar end up, and is it still the same distance from the axis?

**Podatki:** $Q = \tfrac15\begin{pmatrix}3&-4\\4&3\end{pmatrix}$, initial position $x = (5, 0)\,\mathrm{cm}$
**Iščemo:** whether $Q^TQ = I$, the new position $Qx$ and its distance from the axis

:::formula
$Q^TQ = I$; distance $\|x\| = \sqrt{x_1^2 + x_2^2}$
:::

**Rešitev:**

1. The first column $\tfrac15(3, 4)$ has length $\tfrac15\sqrt{9 + 16} = 1$, and so does the second $\tfrac15(-4, 3)$. The dot product of the columns is $\tfrac{1}{25}(-12 + 12) = 0$. So $Q^TQ = I$.
2. $\det Q = \tfrac{1}{25}(9 + 16) = 1$, so this is a rotation, not a reflection.
3. $Qx = \tfrac15(3 \cdot 5,\ 4 \cdot 5) = (3, 4)$.
4. Distance: $\sqrt{3^2 + 4^2} = 5$, the same as before, because an orthogonal map preserves lengths.
5. Answer: $Q$ is orthogonal (a rotation by approximately $53.1^\circ$, since $\cos\varphi = 0.6$); the jar ends up at the point $(3, 4)\,\mathrm{cm}$ and is still $5\,\mathrm{cm}$ from the axis.

### Example 2: rolling along the diagonal

A baker rolls the dough at a slant; the deformation is described by $A = \begin{pmatrix}2&1\\1&2\end{pmatrix}$. Find the spectral decomposition $A = QDQ^T$ and say in which directions the dough only stretches.

**Podatki:** $A = \begin{pmatrix}2&1\\1&2\end{pmatrix}$ (symmetric)
**Iščemo:** the eigenvalues, orthonormal eigenvectors, $Q$ and $D$

:::formula
$\det(A - \lambda I) = 0$, then $A = QDQ^T$ with orthonormal eigenvectors in the columns of $Q$
:::

**Rešitev:**

1. The trace is $4$, the determinant $2 \cdot 2 - 1 \cdot 1 = 3$, so the characteristic polynomial is $\lambda^2 - 4\lambda + 3 = (\lambda - 3)(\lambda - 1)$.
2. Eigenvalues: $\lambda_1 = 3$, $\lambda_2 = 1$.
3. For $\lambda_1 = 3$: $A - 3I = \begin{pmatrix}-1&1\\1&-1\end{pmatrix}$, eigenvector $(1, 1)$. For $\lambda_2 = 1$: $A - I = \begin{pmatrix}1&1\\1&1\end{pmatrix}$, eigenvector $(1, -1)$. They are perpendicular, as the theorem promises.
4. We normalise them (both have length $\sqrt 2$) and put them into columns:

$$Q = \tfrac{1}{\sqrt2}\begin{pmatrix}1&1\\1&-1\end{pmatrix}, \quad D = \begin{pmatrix}3&0\\0&1\end{pmatrix}.$$

5. Check with the sum of projections: $3 \cdot \tfrac12\begin{pmatrix}1&1\\1&1\end{pmatrix} + 1 \cdot \tfrac12\begin{pmatrix}1&-1\\-1&1\end{pmatrix} = \begin{pmatrix}2&1\\1&2\end{pmatrix}$.
6. Answer: in the direction $(1{,}1)$ the dough stretches by a factor of $3$, in the perpendicular direction $(1,-1)$ it keeps its length.

### Example 3 (harder): an oval baking tin

In coordinates on the worktop (in decimetres), the edge of an oval baking tin has the equation $5x^2 + 4xy + 2y^2 = 6$. What are the longest and the shortest diameter of the tin, and in which direction does the longest one lie?

**Podatki:** edge: $5x^2 + 4xy + 2y^2 = 6$, unit $\mathrm{dm}$
**Iščemo:** the principal axes, the longest and the shortest diameter

:::formula
$q = x^TAx$, $A = \begin{pmatrix}5&2\\2&2\end{pmatrix}$; in the principal axes $\lambda_1u_1^2 + \lambda_2u_2^2 = c$, semi-axis $\sqrt{c/\lambda}$
:::

**Rešitev:**

1. We halve the mixed coefficient $4$: $A = \begin{pmatrix}5&2\\2&2\end{pmatrix}$.
2. Trace $7$, determinant $5 \cdot 2 - 2 \cdot 2 = 6$, so $\lambda^2 - 7\lambda + 6 = 0$ and $\lambda_1 = 6$, $\lambda_2 = 1$.
3. Eigenvectors: $A(2, 1) = (12, 6)$, so $(2{,}1)$ for $\lambda = 6$; $A(1, -2) = (1, -2)$, so $(1,-2)$ for $\lambda = 1$. They are perpendicular.
4. In the principal axes the edge is $6u_1^2 + u_2^2 = 6$, or $u_1^2 + \tfrac{u_2^2}{6} = 1$: an ellipse.
5. Semi-axes: $\sqrt{6/6} = 1$ and $\sqrt{6/1} = \sqrt6 \approx 2.45$.
6. A diameter is twice the semi-axis. Answer: the shortest diameter is $2\,\mathrm{dm}$ (in the direction $(2{,}1)$), the longest is $2\sqrt6\,\mathrm{dm} \approx 4.9\,\mathrm{dm}$ in the direction $(1,-2)$.

### Example 4: your turn

Is the form $q(x, y) = x^2 + 6xy + y^2$ positive definite? What kind of curve is $q = 1$?

**Podatki:** $q(x,y) = x^2 + 6xy + y^2$
**Iščemo:** the signs of the eigenvalues and the type of the curve $q = 1$

:::formula
$\lambda_1 + \lambda_2 = \operatorname{tr}A$, $\lambda_1\lambda_2 = \det A$
:::

**Rešitev:**

1. The matrix of the form: $A = \begin{pmatrix}1&3\\3&1\end{pmatrix}$ (we halve the mixed coefficient $6$).
2. The trace is $2$, the determinant $1 \cdot 1 - 3 \cdot 3 = -8$.
3. Characteristic polynomial: $\lambda^2 - 2\lambda - 8$. Find its zeros and decide for yourself.

:::premisli
What are the eigenvalues, and what does this tell you about the form and the curve?
---
$\lambda^2 - 2\lambda - 8 = (\lambda - 4)(\lambda + 2)$, so $\lambda_1 = 4$, $\lambda_2 = -2$. One is positive, the other negative, so the form is indefinite (for example $q(1,-1) = -4$). In the principal axes we have $4u_1^2 - 2u_2^2 = 1$: a hyperbola. The negative determinant alone already tells us that the signs are different.
:::

## Pogoste napake

- **“Perpendicular columns already mean an orthogonal matrix.”** You forget about the lengths. The matrix $\begin{pmatrix}1&-1\\1&1\end{pmatrix}$ has perpendicular columns, but it increases every length by a factor of $\sqrt2$. Correction: the columns must be *orthonormal*, check $Q^TQ = I$.
- **“The spectral theorem holds for every diagonalisable matrix.”** The matrix $\begin{pmatrix}1&1\\0&2\end{pmatrix}$ is diagonalisable, but its eigenvectors $(1{,}0)$ and $(1{,}1)$ are not perpendicular. We prove perpendicularity with $\langle Ax, y\rangle = \langle x, Ay\rangle$, which holds only for symmetric matrices. Correction: an orthonormal eigenbasis exists exactly for symmetric matrices (in the real case); in the complex case exactly for normal matrices, which include the Hermitian ones.
- **The whole mixed coefficient in both places.** For $5x^2 + 4xy + 2y^2$ you write $\begin{pmatrix}5&4\\4&2\end{pmatrix}$, which gives $5x^2 + 8xy + 2y^2$. Correction: split the coefficient of $xy$ in half, because it appears twice in $x^TAx$.
- **Definiteness from the signs of the entries.** “All the entries of $\begin{pmatrix}1&3\\3&1\end{pmatrix}$ are positive, so it is positive definite.” But $q(1,-1) = -4$. Correction: the eigenvalues decide (for $2\times2$: $\det > 0$ and trace $> 0$), not the individual entries.
- **“Orthogonal means a rotation.”** A reflection also preserves lengths and angles, and its determinant is $-1$. Correction: every $Q$ with $Q^TQ = I$ is orthogonal; the rotations are those with $\det Q = 1$.

## Povzetek

- Adjoint: $\langle Ax, y\rangle = \langle x, A^*y\rangle$; in an orthonormal basis $A^* = A^T$ (complex $\overline{A}^{\,T}$).
- Orthogonal $Q$: $Q^TQ = I$, preserves lengths and angles, the columns are orthonormal, $\det Q = \pm1$.
- Self-adjoint $A$: $A^* = A$ (symmetric or Hermitian); the eigenvalues are real, eigenvectors for different eigenvalues are perpendicular.
- Spectral theorem: $A = QDQ^T$ with an orthogonal $Q$ made of eigenvectors and a real diagonal $D$.
- Quadratic form $q = x^TAx$ (halve the mixed coefficient); in the principal axes $q = \sum \lambda_i u_i^2$, the semi-axes of the ellipse $q = c$ are $\sqrt{c/\lambda_i}$.
- Positive definite if and only if all the eigenvalues are positive.

## Za izpit

You must be able to give:

- the definitions of adjoint, self-adjoint and orthogonal maps and their matrices in an orthonormal basis ($A^T$, $A^T = A$, $Q^TQ = I$),
- the properties of orthogonal matrices: preservation of lengths and angles, orthonormal columns, $\det Q = \pm 1$,
- the proof that the eigenvalues of a self-adjoint map are real and that eigenvectors for different eigenvalues are perpendicular,
- the spectral theorem ($A = QDQ^T$) with its proof by induction, and the converse (an orthogonally diagonalisable real matrix is symmetric),
- how to write a quadratic form with a symmetric matrix, the change to principal axes and the semi-axes of the ellipse $q = c$,
- the definition of positive definiteness and the criterion with eigenvalues (for $2 \times 2$ with the determinant and the trace).

### Task 1

We are given the quadratic form $q(x, y, z) = x^2 + 2y^2 + 3z^2 - 4xy - 4yz$ on $\mathbb{R}^3$. (a) Write down its symmetric matrix $A$ and find an orthogonal $Q$ and a diagonal $D$ such that $A = QDQ^T$. (b) Write the form in its principal axes and determine its definiteness. (c) What are the largest and the smallest value of $q$ on the unit sphere $x^2 + y^2 + z^2 = 1$, and where are they attained?

**Rešitev:**

1. We halve the mixed coefficients: that of $xy$ is $-4$, that of $yz$ is $-4$, that of $xz$ is $0$. So $A = \begin{pmatrix}1&-2&0\\-2&2&-2\\0&-2&3\end{pmatrix}$.
2. The characteristic polynomial by expansion along the first row: $\det(A - \lambda I) = (1 - \lambda)\bigl[(2 - \lambda)(3 - \lambda) - 4\bigr] + 2\bigl[-2(3 - \lambda)\bigr] = (1 - \lambda)(\lambda^2 - 5\lambda + 2) - 4(3 - \lambda)$.
3. We simplify: $-\lambda^3 + 6\lambda^2 - 3\lambda - 10$. We guess the zero $\lambda = -1$ ($1 + 6 + 3 - 10 = 0$) and divide: $-(\lambda + 1)(\lambda^2 - 7\lambda + 10) = -(\lambda + 1)(\lambda - 2)(\lambda - 5)$.
4. Eigenvalues: $\lambda_1 = -1$, $\lambda_2 = 2$, $\lambda_3 = 5$. Check: the sum $6$ is equal to the trace $1 + 2 + 3$.
5. $\lambda_1 = -1$: the system $(A + I)v = 0$ gives $2v_1 - 2v_2 = 0$ and $-2v_2 + 4v_3 = 0$, so $v = (2, 2, 1)$. Check: $A(2, 2, 1) = (-2, -2, -1)$.
6. $\lambda_2 = 2$: the system $(A - 2I)v = 0$ gives $-v_1 - 2v_2 = 0$ and $-2v_2 + v_3 = 0$, so $v = (2, -1, -2)$. Check: $A(2, -1, -2) = (4, -2, -4)$.
7. $\lambda_3 = 5$: the system $(A - 5I)v = 0$ gives $-4v_1 - 2v_2 = 0$ and $-2v_2 - 2v_3 = 0$, so $v = (1, -2, 2)$. Check: $A(1, -2, 2) = (5, -10, 10)$.
8. The vectors are pairwise perpendicular: $4 - 2 - 2 = 0$, $2 - 4 + 2 = 0$, $2 + 2 - 4 = 0$. Each has length $\sqrt{4 + 4 + 1} = 3$, so we divide them by $3$:

$$Q = \tfrac13\begin{pmatrix}2&2&1\\2&-1&-2\\1&-2&2\end{pmatrix}, \quad D = \begin{pmatrix}-1&0&0\\0&2&0\\0&0&5\end{pmatrix}.$$

9. (b) In the coordinates $u = Q^Tx$ we have $q = -u_1^2 + 2u_2^2 + 5u_3^2$. The eigenvalues have different signs, so the form is indefinite; for example $q(2, 2, 1) = 4 + 8 + 3 - 16 - 8 = -9 < 0$ and $q(0, 0, 1) = 3 > 0$.
10. (c) Since $Q$ is orthogonal, $u_1^2 + u_2^2 + u_3^2 = x^2 + y^2 + z^2 = 1$. So $q = -u_1^2 + 2u_2^2 + 5u_3^2 \leq 5(u_1^2 + u_2^2 + u_3^2) = 5$, with equality for $u = (0, 0, \pm 1)$. In the same way $q \geq -(u_1^2 + u_2^2 + u_3^2) = -1$, with equality for $u = (\pm 1, 0, 0)$.
11. Answer: $A = QDQ^T$ with $Q$ and $D$ from step 8; $q = -u_1^2 + 2u_2^2 + 5u_3^2$ is indefinite; on the unit sphere the largest value is $5$ at the points $\pm\tfrac13(1, -2, 2)$, the smallest is $-1$ at the points $\pm\tfrac13(2, 2, 1)$.

### Task 2

State precisely the definitions of a self-adjoint and an orthogonal map, and the spectral theorem. Prove: (a) all the eigenvalues of a real symmetric matrix are real; (b) eigenvectors for different eigenvalues are perpendicular; (c) a real eigenvalue of an orthogonal matrix is $1$ or $-1$. (d) Justify whether the product of two symmetric matrices is always symmetric.

**Rešitev:**

1. Definitions: $A$ is self-adjoint if $\langle Ax, y\rangle = \langle x, Ay\rangle$ for all $x, y$ (in an orthonormal basis $A^T = A$). $Q$ is orthogonal if $\langle Qx, Qy\rangle = \langle x, y\rangle$ for all $x, y$ (in matrix form $Q^TQ = I$).
2. Spectral theorem: for every self-adjoint map $A$ on a finite-dimensional real inner product space there exists an orthonormal basis of eigenvectors; in matrix form $A = QDQ^T$ with an orthogonal $Q$ and a real diagonal $D$.
3. (a) Let $Az = \lambda z$ with complex $\lambda$ and $z \neq 0$. Since $A$ is real and symmetric, $\overline{z}^{\,T}Az = \overline{(Az)}^{\,T}z$. The left-hand side is $\lambda\,\overline{z}^{\,T}z$, the right-hand side $\overline{\lambda}\,\overline{z}^{\,T}z$.
4. Since $\overline{z}^{\,T}z = \|z\|^2 > 0$, it follows that $\lambda = \overline{\lambda}$, so $\lambda \in \mathbb{R}$.
5. (b) Let $Ax = \lambda x$, $Ay = \mu y$, $\lambda \neq \mu$. Then $\lambda\langle x, y\rangle = \langle Ax, y\rangle = \langle x, Ay\rangle = \mu\langle x, y\rangle$, so $(\lambda - \mu)\langle x, y\rangle = 0$ and $\langle x, y\rangle = 0$.
6. (c) Let $Qx = \lambda x$, $x \neq 0$, $\lambda \in \mathbb{R}$. An orthogonal map preserves lengths: $\|x\|^2 = \langle Qx, Qx\rangle = \lambda^2\|x\|^2$. Since $\|x\| \neq 0$, we have $\lambda^2 = 1$ and $\lambda = \pm 1$.
7. (d) No. For symmetric $A$ and $B$ we have $(AB)^T = B^TA^T = BA$, so $AB$ is symmetric if and only if $A$ and $B$ commute.
8. Counterexample: $A = \begin{pmatrix}1&0\\0&2\end{pmatrix}$, $B = \begin{pmatrix}0&1\\1&0\end{pmatrix}$. Then $AB = \begin{pmatrix}0&1\\2&0\end{pmatrix}$, which is not a symmetric matrix.
9. Answer: (a) and (b) follow from $\langle Ax, y\rangle = \langle x, Ay\rangle$, (c) from the preservation of lengths; the product of symmetric matrices is symmetric if and only if the matrices commute.

### Task 3

For a real parameter $a$ we are given the form $q_a(x, y, z) = x^2 + y^2 + z^2 + 2a(xy + xz + yz)$. (a) Find the eigenvalues of its matrix and an orthogonal basis of eigenvectors. (b) For which $a$ is the form positive definite? (c) For $a = -\tfrac12$ find all the vectors for which $q_a = 0$.

**Rešitev:**

1. The matrix of the form (we halve the mixed coefficients $2a$): $A = \begin{pmatrix}1&a&a\\a&1&a\\a&a&1\end{pmatrix}$.
2. The sum of each row is $1 + 2a$, so $A(1, 1, 1) = (1 + 2a)(1, 1, 1)$: the eigenvalue $\lambda_1 = 1 + 2a$.
3. $A(1, -1, 0) = (1 - a,\ a - 1,\ 0) = (1 - a)(1, -1, 0)$: the eigenvalue $\lambda_2 = 1 - a$.
4. $A(1, 1, -2) = (1 + a - 2a,\ a + 1 - 2a,\ 2a - 2) = (1 - a)(1, 1, -2)$: again $1 - a$, so this eigenvalue is double. Check with the trace: $(1 + 2a) + 2(1 - a) = 3$.
5. The vectors $(1, 1, 1)$, $(1, -1, 0)$, $(1, 1, -2)$ are pairwise perpendicular: $1 - 1 + 0 = 0$, $1 + 1 - 2 = 0$, $1 - 1 + 0 = 0$. After normalising (lengths $\sqrt3$, $\sqrt2$, $\sqrt6$) they are the columns of an orthogonal $Q$. For $a = 0$ we have $A = I$ and every non-zero vector is an eigenvector.
6. (b) In the principal axes: $q_a = (1 + 2a)u_1^2 + (1 - a)(u_2^2 + u_3^2)$. The form is positive definite if and only if $1 + 2a > 0$ and $1 - a > 0$, that is, for $-\tfrac12 < a < 1$.
7. (c) For $a = -\tfrac12$ we have $\lambda_1 = 0$ and $\lambda_2 = \lambda_3 = \tfrac32$, so $q_a = \tfrac32(u_2^2 + u_3^2)$. This is zero exactly when $u_2 = u_3 = 0$, that is, for the vectors in the direction of the first principal axis.
8. Answer: the eigenvalues are $1 + 2a$ (eigenvector $(1, 1, 1)$) and the double $1 - a$ (eigenvectors $(1, -1, 0)$ and $(1, 1, -2)$); the form is positive definite for $-\tfrac12 < a < 1$; for $a = -\tfrac12$, $q_a = 0$ exactly for the vectors $t(1, 1, 1)$, $t \in \mathbb{R}$.

## Drugače: Na sliki

Imagine a unit circle drawn on a transparent sheet, and the matrix $A = \begin{pmatrix}2&1\\1&2\end{pmatrix}$. For $Q$ take the rotation $\tfrac{1}{\sqrt2}\begin{pmatrix}1&-1\\1&1\end{pmatrix}$. (In Example 2 the second column has the opposite sign, so $Q$ there is a reflection; both decompositions are correct, because $-q$ is also a unit eigenvector.)

- First rotate the sheet by $-45^\circ$ (this is $Q^T$): the diagonal $(1{,}1)$ now lies on the $x$-axis.
- Then stretch it: along the $x$-axis by $3$, along the $y$-axis by $1$ (this is $D$). The circle becomes a horizontal ellipse with semi-axes $3$ and $1$.
- Finally rotate it back by $+45^\circ$ (this is $Q$). The ellipse now lies at a slant, with its longer axis in the direction $(1{,}1)$.

The result is exactly the image of the circle under $A$. An orthogonal map does not change the shape, only the position. The whole “change of shape” is carried by the diagonal $D$.

For a positive definite quadratic form the same picture holds in reverse: the level curves $q = c$ are ellipses with axes in the eigendirections, narrower in the direction of the larger eigenvalue.

## Drugače: Bolj natančno

**Theorem (spectral, real).** Let $V$ be a finite-dimensional real inner product space and $A\colon V \to V$ self-adjoint. Then $V$ has an orthonormal basis of eigenvectors of $A$.

*Proof by induction on $n = \dim V$.* For $n = 1$ there is nothing to prove.

1. *Existence of a real eigenvalue.* Treat the matrix $A$ in an orthonormal basis as complex. It has a complex eigenvalue $\lambda$ with an eigenvector $z \neq 0$. Since $A$ is real and symmetric, $\lambda\, \overline{z}^{\,T}z = \overline{z}^{\,T}Az = \overline{(Az)}^{\,T}z = \overline{\lambda}\,\overline{z}^{\,T}z$, and since $\overline{z}^{\,T}z = \|z\|^2 > 0$, we have $\lambda = \overline\lambda \in \mathbb{R}$. The real matrix $A - \lambda I$ is singular, so there is a real eigenvector; normalise it to $q_1$.
2. *Invariance of the orthogonal complement.* Let $W = q_1^\perp$. For $w \in W$ we have $\langle Aw, q_1\rangle = \langle w, Aq_1\rangle = \lambda\langle w, q_1\rangle = 0$, so $Aw \in W$.
3. *Induction.* The restriction $A|_W$ is again self-adjoint on $W$ with $\dim W = n - 1$, so $W$ has an orthonormal eigenbasis $q_2, \dots, q_n$. Together with $q_1$ we obtain an orthonormal eigenbasis of $V$. $\blacksquare$

**Complex version.** For a Hermitian $A$ on a unitary space the proof runs in the same way. Even more is true: the maps that have an orthonormal eigenbasis are exactly the *normal* maps, $AA^* = A^*A$ (these include the unitary ones). A normal map is self-adjoint if and only if all its eigenvalues are real, and unitary if and only if they all have absolute value $1$.

**Sylvester's law of inertia.** In every invertible change to a sum of squares $\sum d_i v_i^2$ the numbers of positive, negative and zero $d_i$ are the same (the *signature*).

**Sylvester's criterion.** A symmetric $A$ is positive definite if and only if all the leading principal minors (the determinants of the upper left $k \times k$ submatrices) are positive.

## Preveri se

? You press a circle into dough and deform it with a symmetric matrix with eigenvalues $3$ and $1$. Which description of the image is right?
- A circle of radius $3$.
~ You would get a circle only if both eigenvalues were equal. Here one direction stretches more.
+ An ellipse with semi-axes in the ratio $3 : 1$; the axes are perpendicular and lie in the eigendirections.
- An ellipse whose axes are not perpendicular, because the eigendirections meet at a slant.
~ For a symmetric matrix the eigendirections for different eigenvalues are always perpendicular. Only a non-symmetric matrix can have eigendirections that are not perpendicular.
- The same circle, only rotated.
~ That is what an orthogonal map does. A symmetric one with eigenvalues $3$ and $1$ changes lengths.
> Spectral theorem: $A = QDQ^T$. A rotation, a stretch by $3$ and $1$ along perpendicular axes, a rotation back. The circle becomes an ellipse with perpendicular axes.

? Estimate without calculating: what, approximately, is the larger of the eigenvalues of the matrix $\begin{pmatrix}4&0.1\\0.1&1\end{pmatrix}$?
- Approximately $4.1$.
~ We do not simply add the off-diagonal entry to the diagonal. The correction is approximately $\dfrac{0.1^2}{4 - 1}$, so it is very small.
+ Approximately $4$.
- Approximately $5$.
~ $5$ is the trace, that is, the sum of the two eigenvalues, not the larger of them.
- Approximately $0.1$.
~ $0.1$ is the off-diagonal entry, not an eigenvalue. When the off-diagonal entries are almost zero, the eigenvalues are close to the diagonal entries.
> The matrix is almost diagonal, so the eigenvalues are close to $4$ and $1$. More precisely: $\lambda \approx 4.0033$.

? Why are eigenvectors of a symmetric matrix for different eigenvalues perpendicular?
- Because every matrix has perpendicular eigenvectors.
~ Not true: $\begin{pmatrix}1&1\\0&2\end{pmatrix}$ has the eigenvectors $(1{,}0)$ and $(1{,}1)$, which are not perpendicular.
- Because the eigenvalues of a symmetric matrix are real.
~ They are indeed real, but this is a separate property; perpendicularity does not follow from it. The symmetry $\langle Ax,y\rangle = \langle x,Ay\rangle$ is needed.
+ Because $\lambda\langle x,y\rangle = \langle Ax,y\rangle = \langle x,Ay\rangle = \mu\langle x,y\rangle$, so for $\lambda \neq \mu$ we have $\langle x,y\rangle = 0$.
- Because the determinant of a symmetric matrix is equal to $1$.
~ This is not true (e.g. $\det\begin{pmatrix}2&1\\1&2\end{pmatrix} = 3$); determinant $\pm1$ is a property of orthogonal matrices.
> The key is that a symmetric matrix can be moved to the other side of the inner product. Hence $(\lambda - \mu)\langle x, y\rangle = 0$.

? A symmetric matrix has eigenvalues $2$ and $0$ with eigenvectors $(1{,}1)$ and $(1,-1)$. Which matrix is it?
- $\begin{pmatrix}2&0\\0&0\end{pmatrix}$
~ This is the diagonal $D$, not $A$. This matrix has the eigenvectors $(1{,}0)$ and $(0{,}1)$.
- $\begin{pmatrix}2&2\\2&2\end{pmatrix}$
~ You used $vv^T$ without normalising. The vector $(1{,}1)$ has length $\sqrt2$, so the projection is $\tfrac12\begin{pmatrix}1&1\\1&1\end{pmatrix}$.
+ $\begin{pmatrix}1&1\\1&1\end{pmatrix}$
- $\begin{pmatrix}1&-1\\-1&1\end{pmatrix}$
~ This matrix sends the vector $(1{,}1)$ to $0$, so the eigendirections are swapped.
> $A = 2 \cdot \tfrac12\begin{pmatrix}1&1\\1&1\end{pmatrix} + 0 \cdot \tfrac12\begin{pmatrix}1&-1\\-1&1\end{pmatrix} = \begin{pmatrix}1&1\\1&1\end{pmatrix}$. Check: $A(1{,}1) = (2{,}2)$.

? For which real $a$ is the form $x^2 + 2axy + 4y^2$ positive definite?
- For all $a > 0$.
~ The sign of the mixed coefficient does not decide: already for $a = 3$ we have $q(1,-1) = 1 - 6 + 4 = -1$.
- For $|a| < 1$.
~ In the off-diagonal place you put the whole coefficient $2a$ instead of half of it, $a$, so you got $\det = 4 - 4a^2$.
+ For $|a| < 2$.
- For all $a$, because $1$ and $4$ are positive.
~ A positive diagonal is not enough; the signs of the eigenvalues decide, and for large $|a|$ one is negative.
> The matrix is $\begin{pmatrix}1&a\\a&4\end{pmatrix}$, trace $5 > 0$, $\det = 4 - a^2$. Both eigenvalues are positive exactly when $4 - a^2 > 0$, that is, $|a| < 2$.

:::simboli
A | linear map (symmetric matrix) | | | self-adjoint if A* = A; then A = QDQᵀ
x, y | vectors in ℝⁿ | | | in a quadratic form, the coordinates of a point
x_1, x_2 | components of the vector x
Q | orthogonal matrix | Q^T Q = I | | orthonormal eigenvectors in the columns
T | transposition (the notation Qᵀ)
I | identity (unit) matrix
\lambda, \mu | eigenvalues of the map A | \det(A - \lambda I) = 0 | | λ₁, …, λₙ on the diagonal of D
D | diagonal matrix of the eigenvalues
q | quadratic form | q = x^TAx
q_1, q_n | orthonormal eigenvectors (the columns of Q)
u_1, u_2, u_n | coordinates in the principal axes (the eigenbasis)
c | value of the quadratic form on the curve q = c | | | in ax² + bxy + cy² it is a coefficient
:::
