---
izvirnik: c955bc9830ea
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the 18th century Lagrange and Laplace were calculating whether the orbits of the planets would change slowly but without limit because of their mutual attraction. The answer depended on whether all the zeros of a certain equation are real. They showed this for special cases, but a general proof was published in $1829$ by Cauchy: the equation is the characteristic polynomial of a **symmetric** matrix, and such a matrix always has real eigenvalues. The same theorem is used today by a meteorologist looking for the direction in which the wind fluctuates most, by an engineer looking for the principal stresses in a beam, and by anyone who wants to know whether a function has a minimum. They all share an expression of the form $ax^2 + bxy + cy^2$: a **quadratic form**.

## Razlaga

### Pictures first: level curves of three expressions

Let us draw the curves on which the expression has the value $1$:

| Expression | Curve $= 1$ |
|---|---|
| $x^2 + 4y^2$ | ellipse along the axes |
| $5x^2 + 4xy + 2y^2$ | rotated ellipse |
| $x^2 - y^2$ | hyperbola |

The first expression is positive at every point except the origin; the ellipse has semi-axes $1$ and $\tfrac{1}{2}$ along the coordinate axes. The second is also positive, but the mixed term $4xy$ rotates the ellipse; the axes of the ellipse are no longer the axes of the coordinate system. The third is positive in the $x$-direction and negative in the $y$-direction; the level curve is not closed. The aim of this lesson: to read from the coefficients where the axes point and whether the picture is an ellipse or a hyperbola, without drawing.

### The matrix of a quadratic form

**Definition.** A **quadratic form** in $n$ variables is a function $q(x) = x^T A x = \sum_{i,j} a_{ij} x_i x_j$, where $x$ is the column of variables and $A$ is a **symmetric** matrix ($A^T = A$). Every term has degree $2$.

We get the matrix from the expression by writing the coefficients of the squares on the diagonal and **halving** the coefficient of the mixed term between the two symmetric positions. For $q = 5x^2 + 4xy + 2y^2$:

$$A = \begin{bmatrix} 5 & 2 \\ 2 & 2 \end{bmatrix}.$$

Why do we halve it? The product $x^T A x$ contains $a_{12}xy + a_{21}yx = 2a_{12}xy$, so we need $2a_{12} = 4$. We choose the symmetric matrix because it is unique and because the theorem below holds for it.

### The spectral theorem

**Theorem (spectral theorem for symmetric matrices).** Let $A$ be a real symmetric matrix of order $n$. Then:

1. all the eigenvalues of $A$ are real;
2. eigenvectors for different eigenvalues are orthogonal;
3. there is an orthonormal basis of eigenvectors, that is, an orthogonal matrix $Q$ ($Q^T Q = I$) such that $Q^T A Q = D$ is diagonal with the eigenvalues on the diagonal.

*Proof of point 2.* Let $Av = \lambda v$ and $Aw = \mu w$, $\lambda \ne \mu$. Then $\lambda\, v^T w = (Av)^T w = v^T A^T w = v^T A w = \mu\, v^T w$. So $(\lambda - \mu) v^T w = 0$ and therefore $v^T w = 0$.

*Proof of point 1.* Let $Av = \lambda v$ with a possibly complex $\lambda$ and $v \ne 0$; $\bar v$ is the conjugate vector. Since $A$ is real and symmetric, $\bar v^T A v$ is a real number (equal to its own conjugate). At the same time $\bar v^T A v = \lambda\, \bar v^T v$, where $\bar v^T v = \sum |v_i|^2 > 0$ is real. Hence $\lambda$ is real too. We do not prove point 3 here; the proof is by induction on $n$.

:::premisli
The matrix $\begin{bmatrix} 0 & -1 \\ 1 & 0 \end{bmatrix}$ rotates the plane by $90^\circ$. Does it have real eigenvalues? What does this tell us about the symmetry condition in the theorem?
---
It does not: after a rotation by $90^\circ$ no non-zero vector points in the same or the opposite direction; the characteristic polynomial $\lambda^2 + 1$ has no real zeros. The matrix is not symmetric. Without symmetry the theorem does not hold.
:::

### Principal axes

**Theorem (principal axes).** Let $q(x) = x^T A x$ and $Q^T A Q = D$ as in the spectral theorem. In the new coordinates $x = Qu$ (a rotation, possibly with a reflection) the form is

$$q = \lambda_1 u_1^2 + \lambda_2 u_2^2 + \dots + \lambda_n u_n^2,$$

with no mixed terms. *Derivation:* $q = (Qu)^T A (Qu) = u^T (Q^T A Q) u = u^T D u$. The axes of the new coordinates are the directions of the eigenvectors; these are the **principal axes**.

For $5x^2 + 4xy + 2y^2$, $A$ has the eigenvalues $6$ and $1$ with eigenvectors $(2, 1)/\sqrt{5}$ and $(1, -2)/\sqrt{5}$. So $q = 6u_1^2 + u_2^2$ in the new coordinates. The level curve $q = 1$ is an ellipse with semi-axis $1/\sqrt{6}$ in the direction $(2, 1)$ and semi-axis $1$ in the direction $(1, -2)$. A larger eigenvalue means faster growth of the form and a **shorter** semi-axis.

**Theorem (extrema on the unit circle).** For a unit vector $e$ ($e^T e = 1$) we have $\lambda_{min} \le q(e) \le \lambda_{max}$. The largest value is attained in the direction of the eigenvector for $\lambda_{max}$, the smallest in the direction of the eigenvector for $\lambda_{min}$. *Proof:* in the principal axes $q = \sum \lambda_i u_i^2$ with $\sum u_i^2 = 1$ (a rotation preserves length), so $q$ is a weighted average of the eigenvalues.

### Definiteness

**Definition.** The form $q$ (and the matrix $A$) is

- **positive definite** if $q(x) > 0$ for every $x \ne 0$;
- **positive semidefinite** if $q(x) \ge 0$ for every $x$;
- **negative (semi)definite** if this holds for $-q$;
- **indefinite** if it takes both positive and negative values.

It follows immediately from the principal axes that $q$ is positive definite if and only if **all the eigenvalues are positive**, and indefinite when there are both positive and negative ones among them. In the plane a positive definite form gives an ellipse and an indefinite one a hyperbola; in space they give an ellipsoid or a hyperboloid.

**Theorem (Sylvester's criterion).** A symmetric matrix $A$ is positive definite if and only if all its **leading principal minors** are positive: $\Delta_1 = a_{11} > 0$, $\Delta_2 = \det\begin{bmatrix} a_{11} & a_{12} \\ a_{12} & a_{22} \end{bmatrix} > 0$, …, $\Delta_n = \det A > 0$. It is negative definite when the signs alternate, starting with a minus: $\Delta_1 < 0$, $\Delta_2 > 0$, $\Delta_3 < 0$, …

*Proof for $n = 2$.* Let $q = ax^2 + 2bxy + cy^2$. For $a \ne 0$ we complete the square: $q = a\left(x + \tfrac{b}{a}y\right)^2 + \tfrac{ac - b^2}{a}y^2$. (⇐) Let $a > 0$ and $ac - b^2 > 0$. Both terms are non-negative, and the sum is zero only for $y = 0$ and $x + \tfrac{b}{a}y = 0$, that is, for $x = y = 0$; the form is positive definite. (⇒) If $a \le 0$, then $q(1, 0) = a \le 0$. If $a > 0$ and $ac - b^2 \le 0$, we substitute the non-zero vector $(-b, a)$: $q(-b, a) = ab^2 - 2ab^2 + ca^2 = a(ac - b^2) \le 0$. In both cases the form is not positive definite, so positive definiteness requires $\Delta_1 = a > 0$ and $\Delta_2 = ac - b^2 > 0$.

:::premisli
A matrix has $\Delta_1 = 2$ and $\Delta_2 = -3$. Is the form positive definite, negative definite or indefinite? What does $\Delta_2 < 0$ tell us about the signs of the eigenvalues?
---
Indefinite. $\Delta_2 = \det A = \lambda_1\lambda_2 < 0$, so the eigenvalues have opposite signs and the level curve is a hyperbola. The condition for negative definiteness ($\Delta_1 < 0$, $\Delta_2 > 0$) is not satisfied either.
:::

## Rešeni primeri

### Example 1 (easier)

Write the matrix of the form $q(x, y) = 3x^2 - 2xy + 3y^2$, and determine its definiteness with Sylvester's criterion and with the eigenvalues.

**Podatki:** $q = 3x^2 - 2xy + 3y^2$
**Iščemo:** the symmetric matrix $A$, definiteness

:::formula
$a_{12} = a_{21} = \tfrac{1}{2} \cdot$ (coefficient of $xy$); $\Delta_1 = a_{11}$, $\Delta_2 = \det A$; $\det(A - \lambda I) = 0$
:::

**Rešitev:**

1. We halve the mixed coefficient $-2$: $A = \begin{bmatrix} 3 & -1 \\ -1 & 3 \end{bmatrix}$.
2. Sylvester: $\Delta_1 = 3 > 0$; $\Delta_2 = 3 \cdot 3 - (-1) \cdot (-1) = 8 > 0$. The form is positive definite.
3. Check with the eigenvalues: $(3 - \lambda)^2 - 1 = 0$ (equation), so $\lambda_1 = 2$, $\lambda_2 = 4$; both are positive.
4. Answer: $A = \begin{bmatrix} 3 & -1 \\ -1 & 3 \end{bmatrix}$, the form is positive definite; the level curves are ellipses.

### Example 2

A measuring station on the coast spent a year measuring the eastward ($u$) and northward ($v$) components of the wind. The covariance matrix of the deviations from the mean is $C = \begin{bmatrix} 9 & 4 \\ 4 & 3 \end{bmatrix}\,\mathrm{m^2/s^2}$. The variance of the wind component in the direction of a unit vector $e$ is the quadratic form $e^T C e$. In which direction does the wind fluctuate most, what is the standard deviation there, and what is it in the perpendicular direction?

**Podatki:** $C = \begin{bmatrix} 9 & 4 \\ 4 & 3 \end{bmatrix}\,\mathrm{m^2/s^2}$, the variance in the direction $e$ is $e^T C e$, $e^T e = 1$
**Iščemo:** the direction of the largest variance, the standard deviations along the principal axes

:::formula
$\det(C - \lambda I) = 0$; the largest value of $e^T C e$ is $\lambda_{max}$; $\sigma = \sqrt{\lambda}$
:::

**Rešitev:**

1. Characteristic polynomial: $\lambda^2 - 12\lambda + 11 = 0$ (equation), since the trace is $12$ and the determinant is $27 - 16 = 11$.
2. Eigenvalues: $\lambda_{1{,}2} = 6 \pm 5$, so $\lambda_1 = 11\,\mathrm{m^2/s^2}$ and $\lambda_2 = 1\,\mathrm{m^2/s^2}$.
3. Eigenvector for $11$: from $(9 - 11)u + 4v = 0$ it follows that $v = u/2$, direction $(2, 1)/\sqrt{5}$.
4. Angle relative to east: $\arctan(1/2) \approx 26.6^\circ$ towards north. For $1$ the direction is $(1, -2)/\sqrt{5}$, which is perpendicular.
5. By the theorem on extrema the largest variance is $11\,\mathrm{m^2/s^2}$, with standard deviation $\sqrt{11} \approx 3.3\,\mathrm{m/s}$; in the perpendicular direction it is $1.0\,\mathrm{m/s}$.
6. Answer: the wind fluctuates most in the east-north-east direction (about $27^\circ$ north of east) with a standard deviation of about $3.3\,\mathrm{m/s}$, and perpendicular to it only $1.0\,\mathrm{m/s}$. The principal axis of variability is often parallel to the coast or to a valley.

### Example 3 (harder)

We are given the form $q = 2x^2 + 2y^2 + 2z^2 + 2xy + 2yz + 2xz$. a) Determine its definiteness. b) Find an orthogonal matrix $Q$ that transforms the form to its principal axes, and write the form in the new coordinates. c) What kind of surface is $q = 4$, and what are its semi-axes?

**Podatki:** $q = 2x^2 + 2y^2 + 2z^2 + 2xy + 2yz + 2xz$, the surface $q = 4$
**Iščemo:** definiteness, $Q$ and $q(u)$, the type of surface and the semi-axes

:::formula
$A$ is symmetric; $Q^T A Q = D$; the semi-axis in the direction of $\lambda_i$ is $\sqrt{c/\lambda_i}$ for the surface $q = c$
:::

**Rešitev:**

1. Matrix: $A = \begin{bmatrix} 2 & 1 & 1 \\ 1 & 2 & 1 \\ 1 & 1 & 2 \end{bmatrix}$ (the mixed coefficients $2$ are halved).
2. a) Sylvester: $\Delta_1 = 2$, $\Delta_2 = 4 - 1 = 3$, $\Delta_3 = \det A = 2(4 - 1) - 1(2 - 1) + 1(1 - 2) = 4$; all are positive, so the form is positive definite.
3. b) $A = I + J$, where $J$ consists entirely of ones. The vector $(1, 1, 1)$ gives $A(1, 1, 1)^T = (4, 4, 4)^T$, so $\lambda_1 = 4$.
4. Every vector whose components add up to $0$ gives $J v = 0$, so $Av = v$: $\lambda_2 = \lambda_3 = 1$. Check: $4 \cdot 1 \cdot 1 = 4 = \det A$.
5. The eigenspace for $1$ is the plane $x + y + z = 0$; in it we choose the orthogonal vectors $(1, -1, 0)$ and $(1, 1, -2)$ (dot product $1 - 1 + 0 = 0$).
6. We normalise: $Q = \begin{bmatrix} 1/\sqrt{3} & 1/\sqrt{2} & 1/\sqrt{6} \\ 1/\sqrt{3} & -1/\sqrt{2} & 1/\sqrt{6} \\ 1/\sqrt{3} & 0 & -2/\sqrt{6} \end{bmatrix}$; in the new coordinates $q = 4u_1^2 + u_2^2 + u_3^2$.
7. c) $q = 4$: $u_1^2 + u_2^2/4 + u_3^2/4 = 1$, an ellipsoid with semi-axis $\sqrt{4/4} = 1$ in the direction $(1, 1, 1)$ and semi-axes $\sqrt{4/1} = 2$ in the plane $x + y + z = 0$.
8. Answer: the form is positive definite; in the principal axes $q = 4u_1^2 + u_2^2 + u_3^2$. The surface $q = 4$ is an ellipsoid **of revolution** with axis $(1, 1, 1)$, semi-axis $1$ along the axis and semi-axes $2$ perpendicular to it. Since $\lambda = 1$ is a double eigenvalue, we can rotate $u_2$ and $u_3$ about the axis as we like.

### Example 4: your turn

What kind of curve is $5x^2 + 4xy + 2y^2 = 6$? Determine the principal axes and the semi-axes.

**Podatki:** $5x^2 + 4xy + 2y^2 = 6$
**Iščemo:** the type of curve, the directions of the principal axes, the semi-axes

:::formula
$q = \lambda_1 u_1^2 + \lambda_2 u_2^2$ in the principal axes; semi-axis $\sqrt{c/\lambda_i}$
:::

**Rešitev:**

1. $A = \begin{bmatrix} 5 & 2 \\ 2 & 2 \end{bmatrix}$, trace $7$, determinant $6$: $\lambda^2 - 7\lambda + 6 = 0$ (equation), $\lambda_1 = 6$, $\lambda_2 = 1$.
2. Eigenvectors: $(2, 1)/\sqrt{5}$ for $6$ and $(1, -2)/\sqrt{5}$ for $1$.
3. Write the equation in the new coordinates and read off the semi-axes.

:::premisli
What kind of curve is it, and what are the semi-axes?
---
$6u_1^2 + u_2^2 = 6$, so $u_1^2 + u_2^2/6 = 1$: an ellipse with semi-axis $1$ in the direction $(2, 1)$ and semi-axis $\sqrt{6} \approx 2.45$ in the direction $(1, -2)$. The longer semi-axis is in the direction of the smaller eigenvalue.
:::

## Pogoste napake

- **The mixed coefficient is not halved.** For $4xy$ students write $4$ in both positions and get $8xy$. Check: multiply $x^T A x$ out again.
- **Positive diagonal elements = positive definiteness.** For $x^2 + 4xy + y^2$ both diagonal elements are $1$, but $q(1, -1) = -2$. We also need $\Delta_2 > 0$.
- **Negative definiteness with all $\Delta_k < 0$.** The correct condition is that the signs alternate, $\Delta_1 < 0$, $\Delta_2 > 0$, … The determinant of the $2 \times 2$ matrix $-A$ equals the determinant of $A$.
- **A longer semi-axis for a larger eigenvalue.** For $\lambda u^2 = c$ we have $u = \sqrt{c/\lambda}$; a larger $\lambda$ gives a shorter semi-axis.
- **Eigenvectors for a double eigenvalue are not orthogonalised.** The theorem guarantees orthogonality only for different eigenvalues; within an eigenspace we choose orthogonal vectors ourselves (Gram-Schmidt).

## Povzetek

- Quadratic form $q = x^T A x$ with a symmetric $A$; we halve the mixed coefficient.
- Spectral theorem: a symmetric real matrix has real eigenvalues and an orthonormal basis of eigenvectors, $Q^T A Q = D$.
- Principal axes: with $x = Qu$ we have $q = \sum \lambda_i u_i^2$; the semi-axes of the surface $q = c$ are $\sqrt{c/\lambda_i}$.
- On the unit sphere $\lambda_{min} \le q \le \lambda_{max}$, with the extrema in the directions of the eigenvectors.
- Definiteness from the signs of the eigenvalues or by Sylvester; a positive definite form gives an ellipse or an ellipsoid, an indefinite one a hyperbola or a hyperboloid.

## Za izpit

You must be able to state:

- the definition of a quadratic form and of its symmetric matrix;
- the spectral theorem with the symmetry condition, and the proofs that the eigenvalues are real and the eigenvectors orthogonal;
- the principal axes theorem with the derivation of $q = u^T D u$;
- the definitions of definiteness and the connection with the signs of the eigenvalues;
- Sylvester's criterion and its proof for $n = 2$.

### Task 1

We are given the form $q = x^2 + 2y^2 + az^2 + 2xy + 2yz$, $a \in \mathbb{R}$. a) For which $a$ is it positive definite? b) For the boundary value of $a$ find a non-zero vector $v$ with $q(v) = 0$, and justify that the form is then positive semidefinite. c) What kind of form is it for $a = 0$?

**Rešitev:**

1. $A = \begin{bmatrix} 1 & 1 & 0 \\ 1 & 2 & 1 \\ 0 & 1 & a \end{bmatrix}$.
2. $\Delta_1 = 1$; $\Delta_2 = 2 - 1 = 1$; $\Delta_3 = 1(2a - 1) - 1(a - 0) = a - 1$.
3. a) By Sylvester the form is positive definite exactly for $a > 1$.
4. b) For $a = 1$ we have $\det A = 0$, so $0$ is an eigenvalue. We solve $Av = 0$: $x + y = 0$, $y + z = 0$ gives $v = (1, -1, 1)$; check of the second row $1 - 2 + 1 = 0$.
5. We complete the squares for $a = 1$: $q = (x + y)^2 + (y + z)^2 \ge 0$, equal to zero exactly for $x = -y = z$. The form is positive semidefinite, not definite.
6. c) For $a = 0$: $q = (x + y)^2 + (y + z)^2 - z^2$; for $v = (1, -1, 1)$ we have $q(v) = -1 < 0$, while for $(1, 0, 0)$ we have $q = 1 > 0$. The form is indefinite (also $\det A = -1 < 0$ together with $\Delta_1, \Delta_2 > 0$).
7. Answer: a) $a > 1$; b) $v = (1, -1, 1)$, $q = (x + y)^2 + (y + z)^2$; c) indefinite.

### Task 2

State precisely the spectral theorem for real symmetric matrices. Prove that the eigenvalues are real and that eigenvectors for different eigenvalues are orthogonal. Then prove: a symmetric $A$ is positive definite if and only if all its eigenvalues are positive.

**Rešitev:**

1. Theorem: a real symmetric matrix of order $n$ has real eigenvalues, and there is an orthogonal $Q$ such that $Q^T A Q$ is diagonal; the columns of $Q$ are orthonormal eigenvectors.
2. Realness: for $Av = \lambda v$, $v \ne 0$, $\bar v^T A v$ is real because $\overline{\bar v^T A v} = v^T A \bar v = (v^T A \bar v)^T = \bar v^T A^T v = \bar v^T A v$. From $\bar v^T A v = \lambda\, \bar v^T v$ and $\bar v^T v > 0$ it follows that $\lambda \in \mathbb{R}$.
3. Orthogonality: $\lambda\, v^T w = (Av)^T w = v^T A w = \mu\, v^T w$, so $(\lambda - \mu) v^T w = 0$; for $\lambda \ne \mu$ we have $v^T w = 0$.
4. Definiteness (⇒): if $A$ is positive definite and $Av = \lambda v$, $v \ne 0$, then $0 < v^T A v = \lambda\, v^T v$, so $\lambda > 0$.
5. Definiteness (⇐): with $x = Qu$ we have $q = \sum \lambda_i u_i^2$. For $x \ne 0$ we also have $u = Q^T x \ne 0$, so at least one $u_i \ne 0$; a sum of non-negative terms, at least one of which is positive, is positive.
6. Answer: proved; the key points are symmetry ($A^T = A$ in both proofs) and the orthogonality of $Q$, which keeps a non-zero vector non-zero.

## Drugače: Z analogijo

A quadratic form is like a **landscape** above the plane $(x, y)$, where the height is $q(x, y)$.

- A **positive definite** form is a bowl: from the bottom at the origin it rises in all directions. The contour lines on the map are ellipses, closer together in the direction of the steeper slope (larger eigenvalue).
- An **indefinite** form is the saddle of a mountain pass: up towards the two peaks, down towards the two valleys. The contour lines are hyperbolas.
- A **semidefinite** form is a trough: in one direction it never rises (eigenvalue $0$), in the other it gives a parabola.

The principal axes are the directions in which a hiker would climb most steeply and most gently; along them the slope does not “twist” to the side.

## Drugače: Uporaba v stroki

**Principal stresses.** The stress state at a point of a beam is described by a symmetric $3 \times 3$ stress tensor. Its eigenvalues are the principal stresses, and its eigenvectors are the normals of the planes in which there are no shear stresses; brittle materials break along these planes.

**The inertia tensor.** The kinetic energy of a rotating rigid body is a quadratic form in the angular velocity. The principal axes of inertia are the eigenvectors; the body rotates about them without wobbling, which is crucial in balancing shafts and wheels.

**The stiffness matrix.** In the finite element method the strain energy is $\tfrac{1}{2}x^T K x$. Positive definiteness of $K$ means that the structure is properly supported; a semidefinite $K$ reveals that it can move as a rigid body (a support is missing).

**Environment.** The ellipse of wind variability (Example 2) determines where pollution from a chimney spreads most often; the same analysis is used for sea currents and the dispersion of particles.

## Preveri se

? Which form is **not** positive definite?
- $x^2 + y^2$
~ The sum of squares is positive at every point except the origin.
- $2x^2 + 2xy + y^2$
~ $\Delta_1 = 2 > 0$ and $\Delta_2 = 2 - 1 = 1 > 0$: positive definite.
+ $x^2 + 4xy + y^2$
- $3x^2 + y^2$
~ Both coefficients are positive and there is no mixed term: positive definite.
> For $x^2 + 4xy + y^2$ we have $\Delta_2 = 1 - 4 = -3 < 0$, e.g. $q(1, -1) = -2$.

? Which symmetric matrix belongs to the form $4x^2 + 6xy - y^2$?
- $\begin{bmatrix} 4 & 6 \\ 6 & -1 \end{bmatrix}$
~ The mixed coefficient is not halved: this matrix gives $12xy$.
+ $\begin{bmatrix} 4 & 3 \\ 3 & -1 \end{bmatrix}$
- $\begin{bmatrix} 4 & 3 \\ 3 & 1 \end{bmatrix}$
~ The sign of $y^2$ has been lost: the coefficient is $-1$.
> The coefficients of the squares are on the diagonal, and we split $6$ into $3 + 3$.

? All the eigenvalues of a symmetric matrix $A$ ($2 \times 2$) are positive. What follows for the curve $x^T A x = 1$?
+ It is an ellipse with its axes in the directions of the eigenvectors.
- It is a hyperbola.
~ A hyperbola arises when the eigenvalues have opposite signs.
- It is a pair of parallel lines.
~ A pair of lines arises when one eigenvalue is $0$ (a semidefinite form); here both are positive, so the curve is closed.
> In the principal axes $\lambda_1 u_1^2 + \lambda_2 u_2^2 = 1$ with $\lambda_i > 0$, so it is an ellipse with semi-axes $1/\sqrt{\lambda_i}$.

? A student is checking whether $A = \begin{bmatrix} -2 & 1 \\ 1 & -3 \end{bmatrix}$ is negative definite. Which step is wrong? (1) $\Delta_1 = -2 < 0$. (2) $\Delta_2 = 6 - 1 = 5$. (3) For negative definiteness we need $\Delta_2 < 0$, so $A$ is not negative definite.
- step (1)
~ $\Delta_1 = a_{11} = -2$ is calculated correctly.
- step (2)
~ $(-2)(-3) - 1 \cdot 1 = 5$ is correct.
+ step (3)
> For negative definiteness the signs alternate: $\Delta_1 < 0$, $\Delta_2 > 0$. The matrix is negative definite (the eigenvalues are $\tfrac{-5 \pm \sqrt{5}}{2}$, both negative).

? The covariance matrix of the wind has eigenvalues $11\,\mathrm{m^2/s^2}$ and $1\,\mathrm{m^2/s^2}$. What is the standard deviation of the wind speed in the direction of greatest variability?
- $11\,\mathrm{m/s}$
~ An eigenvalue is a variance in $\mathrm{m^2/s^2}$; the standard deviation is its square root.
+ $3.3\,\mathrm{m/s}$
- $6\,\mathrm{m/s}$
~ $6$ is the mean of the eigenvalues; in the direction of greatest variability the relevant value is $\lambda_{max}$.
> $\sigma = \sqrt{\lambda_{max}} = \sqrt{11} \approx 3.3\,\mathrm{m/s}$.

:::simboli
q | quadratic form | q = x^TAx | | its value at the point x
A | symmetric matrix of the form | | | $a_{12}$ is half of the mixed coefficient
x, y, z | variables of the form | | | coordinates of a point
T | symbol for the transpose | | | $x^T$ is a row, $A^T = A$
x | vector of variables | x = Qu | | old coordinates
u | vector of coordinates in the principal axes | u = Q^Tx | | u_1, u_2, … are the new coordinates
Q | orthogonal matrix of eigenvectors | | | its columns are orthonormal eigenvectors
D | diagonal matrix of eigenvalues | D = Q^TAQ |
\lambda | eigenvalue | | | coefficient in the principal axes
\lambda_{max}, \lambda_{min} | largest and smallest eigenvalue | | | bounds of $q(e)$ on the unit sphere
e | unit direction vector | | | $e^Te = 1$
\Delta_1, \Delta_2, \Delta_3 | leading principal minors | | | Sylvester's criterion
I | identity matrix | |
C | covariance matrix of the wind | | m^2/s^2
\sigma | standard deviation | \sigma = \sqrt{\lambda} | m/s
c | value of the level curve or surface | |
J | matrix of ones | |
v, w | eigenvectors | | | in Example 2, $u$ and $v$ are the wind components
\mu | second eigenvalue | |
a | parameter of the form | |
:::
