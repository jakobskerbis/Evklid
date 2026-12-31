---
izvirnik: c4954276168b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a sheet of squared paper and mark a point in the middle. This is a rover on Mars which, because of its navigation, moves only in the north–south or east–west direction. Colour all the grid points it can reach in at most $4$ steps. Then, with a string $4$ squares long and a pencil, draw a circle around the same point.

You get two different “round shapes”: a disc and a square standing on one corner. Both describe “distance $4$” nicely, only it is measured in two ways. Linear algebra knows more such measures. We call them **norms**.

Norms are used wherever we need to estimate the size of an error: whether a correction to a telescope's pointing has reduced or increased the error, how far a probe is from its planned path, whether the rotation of a satellite preserves the distances between parts of its structure. Another property appears along the way: the disc and the square are **convex**. This is no coincidence.

## Razlaga

We build step by step. Each step is followed by a short check question.

**1. What a norm is.** A norm on a real vector space $V$ is a map $x \mapsto \|x\|$ into $[0, \infty)$ which for all $x, y \in V$ and $\alpha \in \mathbb{R}$ satisfies:

- $\|x\| = 0$ exactly when $x = 0$ (positivity),
- $\|\alpha x\| = |\alpha|\,\|x\|$ (homogeneity),
- $\|x + y\| \le \|x\| + \|y\|$ (triangle inequality).

The pair $(V, \|\cdot\|)$ is a **normed space**. The distance between $x$ and $y$ is $\|x - y\|$.

*Preverba:* is $\|x\| = x_1^2 + x_2^2$ a norm on $\mathbb{R}^2$? (No: $\|2x\| = 4\|x\|$, homogeneity fails.)

**2. Three norms on $\mathbb{R}^n$.** For $x = (x_1, \ldots, x_n)$:

$$\|x\|_1 = \sum |x_i|, \qquad \|x\|_2 = \sqrt{\textstyle\sum x_i^2}, \qquad \|x\|_\infty = \max |x_i|.$$

The norm $\|\cdot\|_1$ is “the rover's path along the grid”, $\|\cdot\|_2$ is the usual length, and $\|\cdot\|_\infty$ is the longest single coordinate. The norm $\|\cdot\|_2$ comes from the dot product, $\|x\|_2 = \sqrt{\langle x, x\rangle}$. For every $x$ we have $\|x\|_\infty \le \|x\|_2 \le \|x\|_1$.

*Preverba:* the norms of the vector $(1, -2)$? ($3$, $\sqrt{5}$, $2$.)

**3. Unit balls.** The set $\{x : \|x\| \le 1\}$ is the **unit ball** of the norm. In $\mathbb{R}^2$:

| norm | unit ball | vertices |
|---|---|---|
| $\lVert\cdot\rVert_1$ | a square standing on one corner (diamond) | $(\pm 1, 0)$, $(0, \pm 1)$ |
| $\lVert\cdot\rVert_2$ | a disc of radius $1$ | none |
| $\lVert\cdot\rVert_\infty$ | a square with sides parallel to the axes | $(\pm 1, \pm 1)$ |

The diamond is inscribed in the disc, and the disc is inscribed in the square. This is the picture of the inequality from step 2. In $\mathbb{R}^3$ they are an octahedron, a ball and a cube.

*Preverba:* does the point $(0.6,\ 0.6)$ lie in the unit ball of the norm $\|\cdot\|_1$? (No, $0.6 + 0.6 = 1.2 > 1$.)

**4. Convex sets.** A set $K \subseteq V$ is **convex** if for any $x, y \in K$ the whole line segment between them lies in $K$:
$$tx + (1 - t)y \in K \quad \text{for all } t \in [0, 1].$$

The unit ball of every norm is convex. If $\|x\|, \|y\| \le 1$, then
$$\|tx + (1-t)y\| \le t\|x\| + (1-t)\|y\| \le 1.$$
We used the triangle inequality and homogeneity. The intersection of convex sets is again convex; a union in general is not.

:::premisli
The set $\{(x, y) : \sqrt{|x|} + \sqrt{|y|} \le 1\}$ is a “star” with sides curved inwards towards the centre. Can the expression $\big(\sqrt{|x|} + \sqrt{|y|}\big)^2$ be a norm?
---
No. The points $(1, 0)$ and $(0, 1)$ lie in the set, but the midpoint $(0.5,\ 0.5)$ does not: $2\sqrt{0.5} \approx 1.41 > 1$. The set is not convex, whereas the unit ball of a norm always is. The expression violates the triangle inequality.
:::

*Preverba:* is the union of two disjoint discs convex? (No, a line segment between them goes outside.)

**5. The norm of a matrix.** A matrix $A$ maps vectors; we want to know by what factor at most it lengthens a vector. The **induced norm** is
$$\|A\| = \max_{x \ne 0} \frac{\|Ax\|}{\|x\|}.$$
So we always have $\|Ax\| \le \|A\|\,\|x\|$. For the three norms from step 2 it works out as:

- $\|A\|_1$ = the largest sum of absolute values in a **column**,
- $\|A\|_\infty$ = the largest sum of absolute values in a **row**,
- $\|A\|_2 = \sqrt{\lambda_{\max}(A^{\mathsf T}A)}$.

For $\|A\|_2$ the spectral theorem helps: $A^{\mathsf T}A$ is symmetric and positive semidefinite, so it has non-negative eigenvalues. Sometimes the Frobenius norm $\|A\|_F = \sqrt{\sum a_{ij}^2}$ is also used, but it is not an induced norm.

*Preverba:* $\|I\|$ for any induced norm? ($1$, since $\|Ix\| = \|x\|$.)

**6. Isometries.** A map $f$ is an **isometry** if it preserves distances: $\|f(x) - f(y)\| = \|x - y\|$. We work with the norm $\|\cdot\|_2$.

A linear map $x \mapsto Qx$ is an isometry exactly when $Q$ is orthogonal, $Q^{\mathsf T}Q = I$. Then $\det Q = \pm 1$. Every isometry of the space $\mathbb{R}^n$ is of the form $f(x) = Qx + b$: an orthogonal part and a translation.

- In $\mathbb{R}^2$: $\det Q = 1$ is a **rotation** by an angle $\varphi$, $\det Q = -1$ is a **reflection** in a line through the origin.
- In $\mathbb{R}^3$: $\det Q = 1$ is a **rotation about an axis**, $\det Q = -1$ is a rotation composed with a reflection in the plane perpendicular to the axis.

The axis of the rotation is the line in the direction of the eigenvector for the eigenvalue $1$. You get the angle $\varphi$ from the trace: $\operatorname{tr} Q = 1 + 2\cos\varphi$.

:::premisli
Why does every rotation of the space $\mathbb{R}^3$ (orthogonal, $\det Q = 1$) have an axis?
---
The characteristic polynomial has degree $3$, so it has a real zero. The eigenvalues of an orthogonal matrix have absolute value $1$; the non-real ones occur in a conjugate pair with product $1$. The product of all of them is $\det Q = 1$, so the real eigenvalue is $1$ (or all three are real and at least one is equal to $1$). Its eigenvector is the axis.
:::

*Preverba:* is the translation $x \mapsto x + b$, $b \ne 0$, a linear isometry? (An isometry yes, linear no: it does not preserve the origin.)

## Rešeni primeri

### Example 1: the offset of a probe in three norms

A probe is displaced from the planned rendezvous point with a station by the vector $d = (3, -4, 12)\,\mathrm{km}$. Calculate $\|d\|_1$, $\|d\|_2$ and $\|d\|_\infty$ and say what each one means.

**Podatki:** $d = (3, -4, 12)\,\mathrm{km}$
**Iščemo:** $\|d\|_1$, $\|d\|_2$, $\|d\|_\infty$

:::formula
$\|d\|_1 = \sum |d_i|$, $\quad \|d\|_2 = \sqrt{\sum d_i^2}$, $\quad \|d\|_\infty = \max |d_i|$
:::

**Rešitev:**

1. $\|d\|_1 = 3 + 4 + 12 = 19\,\mathrm{km}$: this is how far the probe would fly with corrections along one axis at a time.
2. $\|d\|_2 = \sqrt{9 + 16 + 144} = \sqrt{169} = 13\,\mathrm{km}$: the length of the straight path.
3. $\|d\|_\infty = 12\,\mathrm{km}$: the largest offset in a single direction.
4. Check: $12 \le 13 \le 19$, as the inequality between the norms requires.
5. Answer: the norms are $19\,\mathrm{km}$, $13\,\mathrm{km}$ and $12\,\mathrm{km}$.

### Example 2: how much a correction increases the error

A telescope's control system corrects the pointing error $e$ (in arcseconds) with the matrix $A = \begin{pmatrix} 3 & 0 \\ 4 & 5 \end{pmatrix}$. The error is bounded by $\|e\|_2 \le 0.1$. Calculate $\|A\|_1$, $\|A\|_\infty$, $\|A\|_2$ and estimate the largest $\|Ae\|_2$.

**Podatki:** $A = \begin{pmatrix} 3 & 0 \\ 4 & 5 \end{pmatrix}$, $\|e\|_2 \le 0.1$
**Iščemo:** $\|A\|_1$, $\|A\|_\infty$, $\|A\|_2$ and a bound for $\|Ae\|_2$

:::formula
$\|A\|_2 = \sqrt{\lambda_{\max}(A^{\mathsf T}A)}$, $\quad \|Ae\|_2 \le \|A\|_2\,\|e\|_2$
:::

**Rešitev:**

1. Sums by columns: $3 + 4 = 7$ and $0 + 5 = 5$, so $\|A\|_1 = 7$.
2. Sums by rows: $3$ and $4 + 5 = 9$, so $\|A\|_\infty = 9$.
3. $A^{\mathsf T}A = \begin{pmatrix} 25 & 20 \\ 20 & 25 \end{pmatrix}$; the eigenvalues are $25 \pm 20$, that is $45$ and $5$.
4. $\|A\|_2 = \sqrt{45} \approx 6.71$. It is attained at $x = (1, 1)$: $Ax = (3, 9)$, $\dfrac{\|Ax\|_2}{\|x\|_2} = \dfrac{\sqrt{90}}{\sqrt{2}} = \sqrt{45}$.
5. Bound: $\|Ae\|_2 \le 6.71 \cdot 0.1 \approx 0.67$ arcseconds.
6. Answer: $\|A\|_1 = 7$, $\|A\|_\infty = 9$, $\|A\|_2 \approx 6.71$; the correction can increase the error to approximately $0.67''$.

### Example 3: how the satellite has rotated

After a manoeuvre the orientation of a satellite is described by the matrix
$$Q = \frac{1}{3}\begin{pmatrix} 2 & -1 & 2 \\ 2 & 2 & -1 \\ -1 & 2 & 2 \end{pmatrix}.$$
Show that this is a rotation, and determine the axis and the angle of rotation.

**Podatki:** the matrix $Q$ above
**Iščemo:** whether $Q$ is a rotation, the axis $v$ and the angle $\varphi$

:::formula
$Q^{\mathsf T}Q = I$ and $\det Q = 1$; axis: $Qv = v$; angle: $\operatorname{tr} Q = 1 + 2\cos\varphi$
:::

**Rešitev:**

1. The columns $\tfrac13(2, 2, -1)$, $\tfrac13(-1, 2, 2)$, $\tfrac13(2, -1, 2)$ have length $\tfrac13\sqrt{9} = 1$.
2. They are perpendicular in pairs, e.g. $(2, 2, -1) \cdot (-1, 2, 2) = -2 + 4 - 2 = 0$. So $Q^{\mathsf T}Q = I$.
3. $\det Q = \tfrac{1}{27} \cdot 27 = 1$, so this is a rotation, not a reflection.
4. Axis: the sum of every row is $\tfrac13 \cdot 3 = 1$, so $Q(1, 1, 1) = (1, 1, 1)$. The axis is the line in the direction $(1, 1, 1)$.
5. Angle: $\operatorname{tr} Q = \tfrac{6}{3} = 2$, so $1 + 2\cos\varphi = 2$ and $\cos\varphi = \tfrac12$, $\varphi = 60^\circ$.
6. Answer: the satellite has rotated by $60^\circ$ about an axis in the direction $(1, 1, 1)$; the distances between the parts of its structure have stayed the same.

### Example 4: your turn

The region between two circular orbits around a planet (in the plane of the orbits, in units of the planet's radius) is
$$P = \{(x, y) : 1 \le x^2 + y^2 \le 4\}.$$
Is $P$ a convex set?

**Podatki:** $P = \{(x, y) : 1 \le x^2 + y^2 \le 4\}$
**Iščemo:** whether $P$ is convex

:::formula
$K$ is convex if $tx + (1-t)y \in K$ for all $x, y \in K$, $t \in [0, 1]$
:::

**Rešitev:**

1. For a counterexample one pair of points and one $t$ are enough. Take the points $(2, 0)$ and $(-2, 0)$; both lie in $P$, because for both $x^2 + y^2 = 4$.
2. Take $t = \tfrac12$, calculate the midpoint and check whether it lies in $P$.

:::premisli
Where is the midpoint, and what do you conclude?
---
The midpoint is $(0, 0)$, where $x^2 + y^2 = 0 < 1$, so $(0, 0) \notin P$. The set $P$ is not convex: the line segment between opposite points goes through the planet.
:::

## Pogoste napake

- **“$\|A\|_2$ is the largest eigenvalue of $A$.”** For symmetric matrices $\|A\|_2$ is indeed the largest absolute value of an eigenvalue, but in general it is not. For $A = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$ both eigenvalues are $1$, but $\|A\|_2 = \tfrac{1 + \sqrt5}{2} \approx 1.618$. The right way is through $A^{\mathsf T}A$.
- **Swapping columns and rows.** $\|A\|_1$ is the largest sum by columns, $\|A\|_\infty$ by rows. A memory aid: the index $1$ stands upright like a column.
- **“$\det Q = \pm 1$, so it is an isometry.”** The matrix $\operatorname{diag}(2, \tfrac12)$ has determinant $1$, but it lengthens the vector $(1, 0)$ to length $2$. It is the condition $Q^{\mathsf T}Q = I$ that decides.
- **“Every isometry is linear.”** The translation $x \mapsto x + b$ preserves distances, but not the origin. A general isometry is $Qx + b$.
- **“A union of convex sets is convex.”** Two separate discs are each convex, but their union is not. Convexity is preserved by intersection.

## Povzetek

- Norm: positivity, homogeneity, triangle inequality. On $\mathbb{R}^n$: $\|x\|_1 = \sum|x_i|$, $\|x\|_2 = \sqrt{\sum x_i^2}$, $\|x\|_\infty = \max|x_i|$; we have $\|x\|_\infty \le \|x\|_2 \le \|x\|_1$.
- Unit balls in $\mathbb{R}^2$: diamond, disc, square. Every unit ball is convex.
- A convex set contains the line segment between any two of its points; intersections of convex sets are convex.
- Induced norm of a matrix: $\|A\| = \max \|Ax\|/\|x\|$; $\|A\|_1$ by columns, $\|A\|_\infty$ by rows, $\|A\|_2 = \sqrt{\lambda_{\max}(A^{\mathsf T}A)}$.
- Isometries of $\mathbb{R}^n$: $x \mapsto Qx + b$, $Q^{\mathsf T}Q = I$. In $\mathbb{R}^2$ rotations and reflections; in $\mathbb{R}^3$ rotations about an axis ($\det = 1$, the axis is the eigenvector for $1$, $\operatorname{tr} Q = 1 + 2\cos\varphi$) and rotations with a reflection ($\det = -1$).

## Za izpit

You must be able to state:
- the definition of a norm (three axioms) and the norms $\|\cdot\|_1$, $\|\cdot\|_2$, $\|\cdot\|_\infty$ on $\mathbb{R}^n$ with the inequality $\|x\|_\infty \le \|x\|_2 \le \|x\|_1$;
- the definition of a convex set and the proof that the unit ball of every norm is convex;
- the definition of the induced norm of a matrix, the formulas for $\|A\|_1$, $\|A\|_\infty$, $\|A\|_2$ and the derivation of $\|A\|_2 = \sqrt{\lambda_{\max}(A^{\mathsf T}A)}$ with the spectral theorem;
- the definition of an isometry, the theorem $f(x) = Qx + b$ with $Q^{\mathsf T}Q = I$, and the classification in $\mathbb{R}^2$ and $\mathbb{R}^3$ by $\det Q$;
- how you determine the axis and the angle of a rotation in $\mathbb{R}^3$, and why the axis always exists;
- the parallelogram law and the equivalence of norms in a finite-dimensional space.

### Task 1

The rotation of a satellite is described by the matrix
$$Q = \frac{1}{7}\begin{pmatrix} 3 & 2 & 6 \\ 6 & -3 & -2 \\ 2 & 6 & -3 \end{pmatrix}.$$
(a) Show that $Q$ is a rotation, and determine the axis and the angle of rotation. (b) Calculate $\|Q\|_1$, $\|Q\|_2$ and $\|Q\|_\infty$. (c) Before the rotation an antenna is at the point $x = (7, 0, 0)\,\mathrm{m}$. Calculate $Qx$ and compare $\|x\|_2$ with $\|Qx\|_2$ and $\|x\|_1$ with $\|Qx\|_1$. What do you conclude?

**Rešitev:**

1. Let $M = 7Q$. The squares of the lengths of the columns of $M$: $9 + 36 + 4 = 49$, $4 + 9 + 36 = 49$, $36 + 4 + 9 = 49$. So the columns of $Q$ have length $\tfrac17\sqrt{49} = 1$.
2. Dot products of the columns of $M$: $6 - 18 + 12 = 0$, $18 - 12 - 6 = 0$, $12 + 6 - 18 = 0$. So $Q^{\mathsf T}Q = I$.
3. $\det M = 3(9 + 12) - 2(-18 + 4) + 6(36 + 6) = 63 + 28 + 252 = 343$, so $\det Q = \tfrac{343}{7^3} = 1$. $Q$ is a rotation.
4. Axis: we solve $(M - 7I)v = 0$, that is $-4v_1 + 2v_2 + 6v_3 = 0$, $6v_1 - 10v_2 - 2v_3 = 0$, $2v_1 + 6v_2 - 10v_3 = 0$. Elimination gives $v_1 = 2v_3$ and $v_2 = v_3$, so $v = (2, 1, 1)$.
5. Angle: $\operatorname{tr} Q = \tfrac{3 - 3 - 3}{7} = -\tfrac37$, so $1 + 2\cos\varphi = -\tfrac37$ and $\cos\varphi = -\tfrac57$, $\varphi \approx 135.6^\circ$.
6. The sum of absolute values in every column and in every row of $M$ is $11$ (e.g. $3 + 6 + 2$ and $3 + 2 + 6$), so $\|Q\|_1 = \|Q\|_\infty = \tfrac{11}{7} \approx 1.57$.
7. $Q^{\mathsf T}Q = I$ has the single eigenvalue $1$, so $\|Q\|_2 = \sqrt{1} = 1$.
8. $Qx$ is $7$ times the first column of $Q$: $Qx = (3, 6, 2)\,\mathrm{m}$.
9. $\|x\|_2 = 7\,\mathrm{m}$ and $\|Qx\|_2 = \sqrt{9 + 36 + 4} = 7\,\mathrm{m}$; $\|x\|_1 = 7\,\mathrm{m}$, $\|Qx\|_1 = 3 + 6 + 2 = 11\,\mathrm{m}$.
10. Answer: $Q$ is a rotation by approximately $135.6^\circ$ about an axis in the direction $(2, 1, 1)$; $\|Q\|_1 = \|Q\|_\infty = \tfrac{11}{7}$, $\|Q\|_2 = 1$. The rotation preserves the norm $\|\cdot\|_2$, but not the norm $\|\cdot\|_1$: for $x = (7, 0, 0)$ it increases it from $7$ to $11\,\mathrm{m}$, which is exactly the bound $\|Q\|_1\|x\|_1 = \tfrac{11}{7} \cdot 7$. So whether a map is an isometry depends on the chosen norm.

### Task 2

State precisely the definition of the induced norm of a matrix. Prove that for every induced norm $\|AB\| \le \|A\|\,\|B\|$ and that $|\lambda| \le \|A\|$ for every real eigenvalue $\lambda$ of the matrix $A$. Justify whether the Frobenius norm is an induced norm if $n \ge 2$.

**Rešitev:**

1. Definition: for a norm $\|\cdot\|$ on $\mathbb{R}^n$ we have $\|A\| = \max\limits_{x \ne 0} \dfrac{\|Ax\|}{\|x\|}$. Hence $\|Ax\| \le \|A\|\,\|x\|$ for every $x$ (at $x = 0$ equality holds).
2. Product: for every $x$ we use this inequality twice: $\|ABx\| = \|A(Bx)\| \le \|A\|\,\|Bx\| \le \|A\|\,\|B\|\,\|x\|$.
3. For $x \ne 0$ we divide by $\|x\|$: $\dfrac{\|ABx\|}{\|x\|} \le \|A\|\,\|B\|$. The bound holds for all $x \ne 0$, so also for the maximum: $\|AB\| \le \|A\|\,\|B\|$.
4. Eigenvalue: let $Av = \lambda v$, $v \ne 0$. By homogeneity $\|Av\| = \|\lambda v\| = |\lambda|\,\|v\|$.
5. So $\dfrac{\|Av\|}{\|v\|} = |\lambda|$. The maximum over all $x \ne 0$ is at least this large, so $\|A\| \ge |\lambda|$.
6. Equality does not always hold: $A = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$ has the single eigenvalue $1$, but $\|A\|_2 = \tfrac{1 + \sqrt5}{2} \approx 1.618$.
7. Frobenius norm: for every induced norm $\|I\| = \max \tfrac{\|x\|}{\|x\|} = 1$. But $\|I\|_F = \sqrt{n}$, because $I$ has exactly $n$ ones.
8. Answer: both inequalities follow from $\|Ax\| \le \|A\|\,\|x\|$ and homogeneity. For $n \ge 2$ we have $\|I\|_F = \sqrt{n} > 1$, so the Frobenius norm is not induced by any vector norm.

### Task 3

On $\mathbb{R}^2$ we are given the expression $N(x) = 2|x_1| + 3|x_2|$. (a) Prove that $N$ is a norm. (b) Describe its unit ball. (c) Determine the largest $c$ and the smallest $C$ for which $c\,\|x\|_2 \le N(x) \le C\,\|x\|_2$ for all $x \in \mathbb{R}^2$. (d) Justify whether $N$ comes from an inner product.

**Rešitev:**

1. Positivity: $N(x) \ge 0$, and $N(x) = 0$ exactly when $|x_1| = |x_2| = 0$, that is $x = 0$.
2. Homogeneity: $N(\alpha x) = 2|\alpha x_1| + 3|\alpha x_2| = |\alpha|\,N(x)$.
3. Triangle inequality: from $|x_i + y_i| \le |x_i| + |y_i|$ it follows that $N(x + y) \le 2|x_1| + 2|y_1| + 3|x_2| + 3|y_2| = N(x) + N(y)$. $N$ is a norm.
4. The unit ball $2|x_1| + 3|x_2| \le 1$ is a diamond with vertices $(\pm\tfrac12, 0)$ and $(0, \pm\tfrac13)$; as the ball of a norm it is convex.
5. Upper bound: by the Cauchy-Schwarz inequality for the vectors $(2, 3)$ and $(|x_1|, |x_2|)$ we have $N(x) \le \sqrt{4 + 9}\,\|x\|_2 = \sqrt{13}\,\|x\|_2$. Equality at $x = (2, 3)$: $N(x) = 4 + 9 = 13 = \sqrt{13} \cdot \sqrt{13}$. So $C = \sqrt{13} \approx 3.61$.
6. Lower bound: $N(x) \ge 2|x_1| + 2|x_2| = 2\|x\|_1 \ge 2\|x\|_2$. Equality at $x = (1, 0)$: $N(x) = 2 = 2\|x\|_2$. So $c = 2$.
7. The parallelogram law for $x = (1, 0)$, $y = (0, 1)$: $N(x + y) = N(x - y) = 5$, the left-hand side is $25 + 25 = 50$; the right-hand side is $2 \cdot 2^2 + 2 \cdot 3^2 = 26$.
8. Answer: $N$ is a norm whose unit ball is a diamond with vertices $(\pm\tfrac12, 0)$, $(0, \pm\tfrac13)$; we have $2\|x\|_2 \le N(x) \le \sqrt{13}\,\|x\|_2$, and the bounds cannot be improved. Because $50 \ne 26$, $N$ does not come from an inner product.

## Drugače: Na sliki

Draw all three unit balls in the same coordinate system:

:::risba skica
opis: Three unit balls in the same plane, centred at the origin. The outer square with vertices (1, 1), (−1, 1), (−1, −1) and (1, −1) is the ball of the infinity norm. Inscribed in it is a disc of radius 1, the ball of norm 2. Inscribed in the disc is a diamond with vertices (1, 0), (0, 1), (−1, 0) and (0, −1), the ball of norm 1. The disc touches the square at the vertices of the diamond.
območje: -1,6; -2,3 .. 1,6; 1,6
enota: 90
črta: -1,5; 0 -> 1,5; 0 | siva puščica
črta: 0; -1,3 -> 0; 1,5 | siva puščica
lik: 1; 1 -> -1; 1 -> -1; -1 -> 1; -1 | modra
krog: 0; 0 | 1 | zelena
lik: 1; 0 -> 0; 1 -> -1; 0 -> 0; -1 | oranžna črtkano
točka: 1; 0 | (1, 0) | pod desno
točka: 0; 1 | (0, 1) | nad desno
točka: -1; 0 | (−1, 0) | pod levo
točka: 0; -1 | (0, −1) | pod desno
točka: 1; 1 | (1, 1) | nad desno
napis: -1,2; -1,6 | square: norm ∞ | desno | modra
napis: -1,2; -1,9 | disc: norm 2 | desno | zelena
napis: -1,2; -2,2 | dashed diamond: norm 1 | desno | oranžna
podnapis: The diamond is inscribed in the disc, the disc is inscribed in the square.
:::

- The outer square with vertices at $(\pm 1, \pm 1)$ is the ball $\|x\|_\infty \le 1$.
- The dashed diamond with vertices at $(\pm 1, 0)$ and $(0, \pm 1)$ is the ball $\|x\|_1 \le 1$.
- The disc $\|x\|_2 \le 1$ passes through the four vertices of the diamond and lies between the diamond and the square.

No ball has a dent; a line segment between two of its points never goes outside. This is convexity.

The norm of a matrix in the picture: $A$ maps the unit circle to an ellipse. For $A = \begin{pmatrix} 3 & 0 \\ 4 & 5 \end{pmatrix}$ the ellipse has semi-axes $\sqrt{45}$ and $\sqrt5$, because these are the square roots of the eigenvalues of $A^{\mathsf T}A$. The longer semi-axis is $\|A\|_2$. An isometry, on the other hand, maps the circle to a circle of the same radius; a rotation only turns it, a reflection reverses the direction in which it is traversed.

## Drugače: Bolj natančno

**Triangle inequality for $\|\cdot\|_2$.** From the Cauchy-Schwarz inequality $|\langle x, y\rangle| \le \|x\|\,\|y\|$:
$$\|x + y\|^2 = \|x\|^2 + 2\langle x, y\rangle + \|y\|^2 \le (\|x\| + \|y\|)^2.$$

**Which norms come from an inner product.** Exactly those that satisfy the parallelogram law $\|x + y\|^2 + \|x - y\|^2 = 2\|x\|^2 + 2\|y\|^2$. For $\|\cdot\|_1$ and $x = (1, 0)$, $y = (0, 1)$ the left-hand side is $8$ and the right-hand side $4$; so $\|\cdot\|_1$ is not generated by an inner product.

**Equivalence of norms.** In a finite-dimensional space, for any two norms there exist $c, C > 0$ such that $c\|x\| \le \|x\|' \le C\|x\|$. On $\mathbb{R}^n$, for example, $\|x\|_2 \le \|x\|_1 \le \sqrt{n}\,\|x\|_2$. So convergence does not depend on the choice of norm.

**Formula for $\|A\|_2$.** $\|Ax\|_2^2 = \langle A^{\mathsf T}Ax, x\rangle$. By the spectral theorem $A^{\mathsf T}A$ has an orthonormal basis of eigenvectors with eigenvalues $\mu_i \ge 0$. For $x = \sum c_i u_i$ we have $\langle A^{\mathsf T}Ax, x\rangle = \sum \mu_i c_i^2 \le \mu_{\max}\|x\|^2$, with equality at an eigenvector for $\mu_{\max}$.

**Isometries.** Let $f$ be an isometry with $f(0) = 0$. From $\|f(x)\| = \|x\|$ and $\|f(x) - f(y)\| = \|x - y\|$ it follows by polarisation that $\langle f(x), f(y)\rangle = \langle x, y\rangle$. The images of an orthonormal basis are orthonormal; expanding $f(x)$ in terms of them shows that $f$ is linear with an orthogonal matrix. For a general $f$ we take $b = f(0)$ and consider $x \mapsto f(x) - b$.

## Preveri se

? Which picture corresponds to the unit ball $\{x \in \mathbb{R}^2 : \|x\|_\infty \le 1\}$?
- A disc of radius $1$.
~ The disc is the unit ball of the norm $\|\cdot\|_2$, not of $\|\cdot\|_\infty$.
- A square with vertices at $(\pm 1, 0)$ and $(0, \pm 1)$.
~ This is the diamond of the norm $\|\cdot\|_1$: there the sum of absolute values is at most $1$.
+ A square with vertices at $(\pm 1, \pm 1)$.
> $\max(|x_1|, |x_2|) \le 1$ means $-1 \le x_1 \le 1$ and $-1 \le x_2 \le 1$: a square with sides parallel to the axes.

? Estimate $\|(10,\ 0.1,\ 0.2)\|_2$.
- Approximately $10.3$.
~ This is $\|\cdot\|_1$: you added the coordinates. For $\|\cdot\|_2$ you add the squares, and small squares contribute almost nothing.
+ Approximately $10.0$.
- Approximately $3.4$.
~ This is the mean of the coordinates, not the norm. The norm is at least as large as the largest coordinate.
> $\sqrt{100 + 0.01 + 0.04} = \sqrt{100.05} \approx 10.0025$. Small coordinates hardly change the length.

? Why is the unit ball of every norm convex?
- Because it is always round.
~ The ball of the norm $\|\cdot\|_1$ is a diamond, that of $\|\cdot\|_\infty$ a square; they are not round, but they are convex.
+ Because from the triangle inequality and homogeneity it follows that $\|tx + (1-t)y\| \le t\|x\| + (1-t)\|y\| \le 1$.
- Because it is a bounded set.
~ Being bounded is not enough: the annulus $1 \le \|x\|_2 \le 2$ is bounded but not convex.
> The convexity of the ball is a direct consequence of the norm axioms, so expressions that give a non-convex “ball” cannot be norms.

? What is $\|A\|_1$ for $A = \begin{pmatrix} 1 & -5 \\ 3 & 2 \end{pmatrix}$?
- $6$
~ This is $\|A\|_\infty$: you added by rows ($1 + 5 = 6$). For $\|A\|_1$ you add by columns.
- $4$
~ You forgot the absolute values: the second column gives $|-5| + |2| = 7$, not $-3$.
+ $7$
> The sums of absolute values by columns are $1 + 3 = 4$ and $5 + 2 = 7$, so $\|A\|_1 = 7$.

? A probe takes a picture, which the software transforms with the matrix $\begin{pmatrix} 0.6 & 0.8 \\ 0.8 & -0.6 \end{pmatrix}$. What happens to the picture?
- It rotates by approximately $53^\circ$.
~ The columns are indeed orthonormal, but $\det = -0.36 - 0.64 = -1$. A rotation has determinant $1$.
+ It is reflected in a line through the origin; distances are preserved.
- It is stretched, because the elements are different from $0$ and $1$.
~ The preservation of lengths does not depend on the individual elements but on $Q^{\mathsf T}Q = I$, which holds here.
> $Q^{\mathsf T}Q = I$, so it is an isometry, and $\det Q = -1$, so it is a reflection. The line of reflection has the direction of the eigenvector $(2, 1)$ for the eigenvalue $1$.

:::simboli
x, y | vectors of a normed space
x_i | components of the vector x
t | parameter on the line segment between x and y | | | t ∈ [0, 1]
K | convex set | | | contains the line segment between any two of its points
P | set whose convexity we are checking
A | matrix (linear map) | | | ‖Ax‖ ≤ ‖A‖ ‖x‖
Q | orthogonal matrix | Q^{\mathsf T}Q = I | | det Q = ±1
T | transposition (notation Aᵀ)
I | identity matrix
\lambda_{\max} | largest eigenvalue of the matrix AᵀA
d | vector of the probe's offset from the rendezvous point | | km
d_i | components of the offset vector | | km
e | pointing error of the telescope | | ″ | in arcseconds
v | axis of rotation (vector with Qv = v)
\varphi | angle of rotation
:::
