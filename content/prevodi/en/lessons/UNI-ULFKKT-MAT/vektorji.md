---
izvirnik: c0d576195d16
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Some quantities are completely determined by a single number: mass, temperature, amount of substance. These are **scalars**. For others the direction matters too: force, velocity, electric field, the displacement of an atom in a molecule, dipole moment. These are **vectors**. At grammar school we added vectors and resolved them into components in the plane; at university we calculate with them in space and multiply them together in three ways.

- The **dot product** measures how much two vectors point in the same direction. We use it to calculate the angle between two bonds in a molecule, the work done by a force or a projection.
- The **cross product** gives a vector perpendicular to both. We use it to calculate area, torque, the Lorentz force and the normal to a plane.
- The **scalar triple product** gives the volume of a parallelepiped; we use it to check whether three vectors lie in the same plane and to calculate the volume of the unit cell of a crystal.

With these tools we also describe **lines** and **planes** in space, which is the basis of analytic geometry, computer graphics and crystallography.

## Razlaga

**1. Vectors in coordinates.** In a rectangular coordinate system with unit vectors $\vec{i}$, $\vec{j}$, $\vec{k}$ we write $\vec{a} = a_1\vec{i} + a_2\vec{j} + a_3\vec{k} = (a_1, a_2, a_3)$. The vector from point $A$ to point $B$ is $\overrightarrow{AB} = (b_1 - a_1, b_2 - a_2, b_3 - a_3)$ (“end minus start”). We add vectors and multiply them by a scalar component by component. The **length** (norm) is

$$|\vec{a}| = \sqrt{a_1^2 + a_2^2 + a_3^2}.$$

A vector of length $1$ is a **unit vector**; we obtain one from a non-zero vector as $\vec{a}/|\vec{a}|$.

**2. Dot product.** *Definition.* Let $\vec{a}$ and $\vec{b}$ be non-zero vectors and $\varphi \in [0, \pi]$ the angle between them. The **dot product** (scalar product) is the number $\vec{a} \cdot \vec{b} = |\vec{a}|\,|\vec{b}| \cos\varphi$; if either of the vectors is zero, then $\vec{a} \cdot \vec{b} = 0$.

*Theorem.* In a rectangular coordinate system

$$\vec{a} \cdot \vec{b} = |\vec{a}|\,|\vec{b}| \cos\varphi = a_1b_1 + a_2b_2 + a_3b_3.$$

*Proof.* For non-zero vectors we write the cosine rule in the (possibly degenerate) triangle with sides $\vec{a}$, $\vec{b}$ and $\vec{a} - \vec{b}$: $|\vec{a} - \vec{b}|^2 = |\vec{a}|^2 + |\vec{b}|^2 - 2|\vec{a}||\vec{b}|\cos\varphi$. In coordinates the left-hand side is $\sum (a_i - b_i)^2 = |\vec{a}|^2 + |\vec{b}|^2 - 2\sum a_ib_i$. Comparing the two gives $\sum a_ib_i = |\vec{a}||\vec{b}|\cos\varphi$. If either vector is zero, both sides are $0$.

The result is a **number**. Properties: $\vec{a} \cdot \vec{b} = \vec{b} \cdot \vec{a}$, $\vec{a} \cdot (\vec{b} + \vec{c}) = \vec{a} \cdot \vec{b} + \vec{a} \cdot \vec{c}$, $(\lambda\vec{a}) \cdot \vec{b} = \lambda(\vec{a} \cdot \vec{b})$, $\vec{a} \cdot \vec{a} = |\vec{a}|^2$ (all of them follow from the coordinate form). Since $|\cos\varphi| \le 1$, the **Cauchy-Schwarz inequality** $|\vec{a} \cdot \vec{b}| \le |\vec{a}|\,|\vec{b}|$ holds.

*Theorem (perpendicularity).* Let $\vec{a}$ and $\vec{b}$ be non-zero. Then they are **perpendicular** if and only if $\vec{a} \cdot \vec{b} = 0$. *Proof:* since $|\vec{a}||\vec{b}| \neq 0$, we have $\vec{a} \cdot \vec{b} = 0$ if and only if $\cos\varphi = 0$, that is, $\varphi = \frac{\pi}{2}$. The angle between two vectors:

$$\cos\varphi = \frac{\vec{a} \cdot \vec{b}}{|\vec{a}|\,|\vec{b}|}.$$

The sign tells us whether the angle is acute ($\vec{a} \cdot \vec{b} > 0$) or obtuse ($< 0$). The **orthogonal projection** of the vector $\vec{a}$ onto the direction of $\vec{b}$ is $\dfrac{\vec{a} \cdot \vec{b}}{|\vec{b}|^2}\,\vec{b}$.

:::premisli
Are there two vectors with $|\vec{a}| = 1$, $|\vec{b}| = 2$ and $\vec{a} \cdot \vec{b} = 5$?
---
No. By the Cauchy-Schwarz inequality $|\vec{a} \cdot \vec{b}| \le 1 \cdot 2 = 2$; the largest value $2$ is reached by parallel vectors with the same direction ($\cos\varphi = 1$).
:::

**3. Cross product.** *Definition.* Let $\vec{a}$ and $\vec{b}$ be non-zero, non-parallel vectors. The cross product (vector product) $\vec{a} \times \vec{b}$ is the **vector** that:

- is perpendicular to $\vec{a}$ and to $\vec{b}$,
- has length $|\vec{a} \times \vec{b}| = |\vec{a}|\,|\vec{b}| \sin\varphi$, which is the area of the parallelogram spanned by $\vec{a}$ and $\vec{b}$,
- points in the direction given by the right-hand rule ($\vec{a}$, $\vec{b}$, $\vec{a} \times \vec{b}$ form a right-handed triple).

If the vectors are parallel or either of them is zero, then $\vec{a} \times \vec{b} = \vec{0}$. In coordinates we calculate it with a symbolic determinant:

$$\vec{a} \times \vec{b} = \begin{vmatrix} \vec{i} & \vec{j} & \vec{k} \\ a_1 & a_2 & a_3 \\ b_1 & b_2 & b_3 \end{vmatrix} = (a_2b_3 - a_3b_2,\ a_3b_1 - a_1b_3,\ a_1b_2 - a_2b_1).$$

*Justification of the formula.* The vector on the right is perpendicular to $\vec{a}$: $\vec{a} \cdot (\vec{a} \times \vec{b}) = a_1(a_2b_3 - a_3b_2) + a_2(a_3b_1 - a_1b_3) + a_3(a_1b_2 - a_2b_1) = 0$, because the terms cancel in pairs; the same holds for $\vec{b}$. The length is given by **Lagrange's identity** $|\vec{a} \times \vec{b}|^2 = |\vec{a}|^2|\vec{b}|^2 - (\vec{a} \cdot \vec{b})^2 = |\vec{a}|^2|\vec{b}|^2\sin^2\varphi$ (you can check it by writing out the components). The direction agrees with the right-hand rule, since the formula gives, for example, $\vec{i} \times \vec{j} = \vec{k}$; we do not prove here that this holds for all pairs.

Properties: $\vec{b} \times \vec{a} = -\vec{a} \times \vec{b}$ (**anticommutativity**), $\vec{a} \times \vec{a} = \vec{0}$; the distributive law holds, but the associative law does **not**.

*Theorem (parallelism).* Let $\vec{a}$ and $\vec{b}$ be non-zero. Then they are parallel if and only if $\vec{a} \times \vec{b} = \vec{0}$. *Proof:* $|\vec{a} \times \vec{b}| = |\vec{a}||\vec{b}|\sin\varphi = 0$ if and only if $\sin\varphi = 0$, that is, $\varphi = 0$ or $\varphi = \pi$.

A triangle is half of a parallelogram, so the area of triangle $ABC$ is $\frac{1}{2}|\overrightarrow{AB} \times \overrightarrow{AC}|$.

**4. Scalar triple product.**

$$(\vec{a}, \vec{b}, \vec{c}) = (\vec{a} \times \vec{b}) \cdot \vec{c} = \begin{vmatrix} a_1 & a_2 & a_3 \\ b_1 & b_2 & b_3 \\ c_1 & c_2 & c_3 \end{vmatrix}.$$

The equality with the determinant is obtained by expanding the determinant along the third row: $c_1(a_2b_3 - a_3b_2) - c_2(a_1b_3 - a_3b_1) + c_3(a_1b_2 - a_2b_1) = (\vec{a} \times \vec{b}) \cdot \vec{c}$.

*Theorem.* $|(\vec{a}, \vec{b}, \vec{c})|$ is the volume of the parallelepiped spanned by $\vec{a}$, $\vec{b}$, $\vec{c}$; the volume of the tetrahedron with these edges is $\frac{1}{6}$ of this. *Proof:* the base is a parallelogram with area $|\vec{a} \times \vec{b}|$, and the height is the length of the projection of $\vec{c}$ onto the normal $\vec{a} \times \vec{b}$, so $v = |\vec{c}|\,|\cos\psi|$, where $\psi$ is the angle between $\vec{c}$ and $\vec{a} \times \vec{b}$. Hence $V = |\vec{a} \times \vec{b}|\,|\vec{c}|\,|\cos\psi| = |(\vec{a} \times \vec{b}) \cdot \vec{c}|$.

The sign is positive if the triple is right-handed. The vectors are **coplanar** (they lie in the same plane, they are linearly dependent) if and only if $(\vec{a}, \vec{b}, \vec{c}) = 0$, because this is exactly when the parallelepiped is degenerate and has volume $0$. A cyclic change of order does not alter the value: $(\vec{a}, \vec{b}, \vec{c}) = (\vec{b}, \vec{c}, \vec{a})$.

:::premisli
What happens to the scalar triple product if you swap only $\vec{a}$ and $\vec{b}$? What about the volume of the parallelepiped?
---
$(\vec{b}, \vec{a}, \vec{c}) = (\vec{b} \times \vec{a}) \cdot \vec{c} = -(\vec{a} \times \vec{b}) \cdot \vec{c}$: the scalar triple product changes sign (the triple becomes left-handed). The volume is its absolute value, so it stays the same.
:::

**5. A line in space.** A line is determined by a point $T_0$ with position vector $\vec{r}_0$ and a **direction vector** $\vec{s}$:

$$\vec{r} = \vec{r}_0 + t\,\vec{s}, \quad t \in \mathbb{R}, \qquad \text{or} \qquad \frac{x - x_0}{s_1} = \frac{y - y_0}{s_2} = \frac{z - z_0}{s_3}.$$

The first form is **parametric** (vector form), the second is the **symmetric** (canonical) form (if some $s_i = 0$, the corresponding numerator must be equal to $0$). The line through points $A$ and $B$ has direction vector $\overrightarrow{AB}$.

**6. The plane.** A plane is determined by a point $T_0$ and a **normal** $\vec{n} = (a, b, c)$, perpendicular to the plane. For every point $T$ of the plane $\vec{n} \cdot (\vec{r} - \vec{r}_0) = 0$, which gives

$$ax + by + cz = d, \qquad d = \vec{n} \cdot \vec{r}_0.$$

The coefficients of $x$, $y$, $z$ are therefore the components of the normal. The plane through three non-collinear points $A$, $B$, $C$ has normal $\vec{n} = \overrightarrow{AB} \times \overrightarrow{AC}$. The **distance** from the point $T_1$ to the plane $\Sigma\colon ax + by + cz = d$ is

$$d(T_1, \Sigma) = \frac{|ax_1 + by_1 + cz_1 - d|}{\sqrt{a^2 + b^2 + c^2}}.$$

*Derivation:* let $T_0$ be any point of the plane. The distance is the length of the projection of the vector $\overrightarrow{T_0T_1}$ onto the normal, that is, $\frac{|\vec{n} \cdot (\vec{r}_1 - \vec{r}_0)|}{|\vec{n}|}$; since $\vec{n} \cdot \vec{r}_0 = d$, the numerator is equal to $|ax_1 + by_1 + cz_1 - d|$.

The angle between two planes is the angle between their normals (if this is obtuse, we take its supplement); the angle $\alpha$ between a line and a plane is calculated from $\sin\alpha = \dfrac{|\vec{s} \cdot \vec{n}|}{|\vec{s}|\,|\vec{n}|}$.

**7. Relative position of two lines and the distance from a point to a line.** Two lines with direction vectors $\vec{s}_1$ and $\vec{s}_2$ through the points $T_1$ and $T_2$ can be:

- **parallel** (or coincident), if $\vec{s}_1 \times \vec{s}_2 = \vec{0}$,
- **intersecting**, if they are not parallel and the scalar triple product $(\vec{s}_1, \vec{s}_2, \overrightarrow{T_1T_2}) = 0$ (all three vectors lie in the same plane, and therefore so do both lines; and two non-parallel lines in the same plane intersect),
- **skew**, if they are not parallel and $(\vec{s}_1, \vec{s}_2, \overrightarrow{T_1T_2}) \neq 0$; such lines do not exist in the plane, but they are common in space (e.g. two non-parallel edges of a cube that do not meet).

The distance from the point $T$ to the line through $T_0$ with direction $\vec{s}$ is the height of the parallelogram spanned by $\vec{s}$ and $\overrightarrow{T_0T}$, that is, the area divided by the base $|\vec{s}|$:

$$d = \frac{|\vec{s} \times \overrightarrow{T_0T}|}{|\vec{s}|}.$$

The distance between two skew lines is the height of a parallelepiped (the volume divided by the area of the base): $d = \dfrac{|(\vec{s}_1, \vec{s}_2, \overrightarrow{T_1T_2})|}{|\vec{s}_1 \times \vec{s}_2|}$. So we use all three products together: the dot product for angles, the cross product for areas and normals, the scalar triple product for volumes and coplanarity.

## Rešeni primeri

### Example 1 (easier)

Given are the vectors $\vec{a} = (1, 2, 2)$ and $\vec{b} = (3, 0, 4)$. Calculate their lengths, their dot product and the angle between them.

**Podatki:** $\vec{a} = (1, 2, 2)$, $\vec{b} = (3, 0, 4)$
**Iščemo:** $|\vec{a}|$, $|\vec{b}|$, $\vec{a} \cdot \vec{b}$ and the angle $\varphi$

:::formula
$|\vec{a}| = \sqrt{a_1^2 + a_2^2 + a_3^2}$, $\vec{a} \cdot \vec{b} = a_1b_1 + a_2b_2 + a_3b_3$, $\cos\varphi = \dfrac{\vec{a} \cdot \vec{b}}{|\vec{a}|\,|\vec{b}|}$
:::

**Rešitev:**

1. $|\vec{a}| = \sqrt{1 + 4 + 4} = \sqrt{9} = 3$, $|\vec{b}| = \sqrt{9 + 0 + 16} = 5$.
2. $\vec{a} \cdot \vec{b} = 1 \cdot 3 + 2 \cdot 0 + 2 \cdot 4 = 11$.
3. $\cos\varphi = \dfrac{11}{3 \cdot 5} = \dfrac{11}{15} \approx 0.733$.
4. $\varphi = \arccos\frac{11}{15} \approx 42.8^\circ$ (in radians $\approx 0.748$).
5. Answer: $|\vec{a}| = 3$, $|\vec{b}| = 5$, $\vec{a} \cdot \vec{b} = 11$, and the angle between the vectors is approximately $42.8^\circ$.

### Example 2

The points $A(1, 0, 0)$, $B(0, 2, 0)$ and $C(0, 0, 3)$ determine a triangle. Calculate its area and write down the equation of the plane in which it lies.

**Podatki:** $A(1, 0, 0)$, $B(0, 2, 0)$, $C(0, 0, 3)$
**Iščemo:** the area $S$ of triangle $ABC$ and the equation of the plane $ABC$

:::formula
$S = \frac{1}{2}\,|\overrightarrow{AB} \times \overrightarrow{AC}|$, $\vec{n} = \overrightarrow{AB} \times \overrightarrow{AC}$, plane $\vec{n} \cdot (\vec{r} - \vec{r}_A) = 0$
:::

**Rešitev:**

1. $\overrightarrow{AB} = (0 - 1, 2 - 0, 0 - 0) = (-1, 2, 0)$, $\overrightarrow{AC} = (-1, 0, 3)$.
2. $\overrightarrow{AB} \times \overrightarrow{AC} = (2 \cdot 3 - 0 \cdot 0,\ 0 \cdot (-1) - (-1) \cdot 3,\ (-1) \cdot 0 - 2 \cdot (-1)) = (6, 3, 2)$.
3. Perpendicularity check: $(6, 3, 2) \cdot (-1, 2, 0) = -6 + 6 + 0 = 0$ and $(6, 3, 2) \cdot (-1, 0, 3) = -6 + 0 + 6 = 0$.
4. $|(6, 3, 2)| = \sqrt{36 + 9 + 4} = \sqrt{49} = 7$, so $S = \frac{7}{2} = 3.5$.
5. Plane: $6x + 3y + 2z = d$; substituting the point $A$ gives $d = 6$. Check: $B$ gives $3 \cdot 2 = 6$, $C$ gives $2 \cdot 3 = 6$.
6. Answer: the area of the triangle is $3.5$ (square units), and the plane has the equation $6x + 3y + 2z = 6$.

### Example 3 (harder)

Given are the points $A(1, 1, 0)$, $B(3, 1, 1)$, $C(1, 4, 1)$ and $D(2, 2, 5)$. Calculate the volume of the tetrahedron $ABCD$ and the height from the vertex $D$ to the face $ABC$. Also write down the equation of the line through $D$ that is perpendicular to the plane $ABC$. Then find all points $E$ on the $z$-axis for which the tetrahedron $ABCE$ has the same volume as the tetrahedron $ABCD$.

**Podatki:** $A(1, 1, 0)$, $B(3, 1, 1)$, $C(1, 4, 1)$, $D(2, 2, 5)$, $E(0, 0, z)$
**Iščemo:** the volume $V$, the height $v$, the line through $D$ perpendicular to $ABC$, and the coordinate $z$ of the point $E$

:::formula
$V = \frac{1}{6}\,|(\overrightarrow{AB}, \overrightarrow{AC}, \overrightarrow{AD})|$, $\vec{n} = \overrightarrow{AB} \times \overrightarrow{AC}$, $v = \dfrac{|\vec{n} \cdot \overrightarrow{AD}|}{|\vec{n}|}$, line $\vec{r} = \vec{r}_D + t\,\vec{n}$, $d(T_1, \Sigma) = \dfrac{|ax_1 + by_1 + cz_1 - d|}{\sqrt{a^2 + b^2 + c^2}}$
:::

**Rešitev:**

1. $\overrightarrow{AB} = (2, 0, 1)$, $\overrightarrow{AC} = (0, 3, 1)$, $\overrightarrow{AD} = (1, 1, 5)$.
2. Scalar triple product: $\begin{vmatrix} 2 & 0 & 1 \\ 0 & 3 & 1 \\ 1 & 1 & 5 \end{vmatrix} = 2(15 - 1) - 0 + 1(0 - 3) = 28 - 3 = 25$.
3. $V = \frac{25}{6} \approx 4.17$.
4. Normal: $\vec{n} = \overrightarrow{AB} \times \overrightarrow{AC} = (0 \cdot 1 - 1 \cdot 3,\ 1 \cdot 0 - 2 \cdot 1,\ 2 \cdot 3 - 0 \cdot 0) = (-3, -2, 6)$, $|\vec{n}| = \sqrt{9 + 4 + 36} = 7$.
5. Height: $v = \dfrac{|\vec{n} \cdot \overrightarrow{AD}|}{|\vec{n}|} = \dfrac{|-3 - 2 + 30|}{7} = \dfrac{25}{7} \approx 3.57$.
6. Check: the area of the base is $\frac{1}{2} \cdot 7 = 3.5$ and $V = \frac{1}{3} \cdot 3.5 \cdot \frac{25}{7} = \frac{25}{6}$.
7. The line through $D$ in the direction of the normal: $\vec{r} = (2, 2, 5) + t(-3, -2, 6)$, or $\dfrac{x - 2}{-3} = \dfrac{y - 2}{-2} = \dfrac{z - 5}{6}$.
8. The plane $ABC$: $-3x - 2y + 6z = d$; the point $A$ gives $d = -3 - 2 + 0 = -5$, so $-3x - 2y + 6z = -5$ (check: $B$ gives $-9 - 2 + 6 = -5$).
9. The tetrahedra $ABCD$ and $ABCE$ share the base $ABC$, so they have the same volume if and only if $E$ is at the same distance from the plane $ABC$ as $D$: $d(E, ABC) = \frac{25}{7}$.
10. For $E(0, 0, z)$ we have $d(E, ABC) = \dfrac{|6z + 5|}{7}$. From $|6z + 5| = 25$ it follows that $6z + 5 = 25$ or $6z + 5 = -25$, so $z = \frac{10}{3}$ or $z = -5$.
11. Check with the scalar triple product for $E(0, 0, -5)$: $\overrightarrow{AE} = (-1, -1, -5)$, $(\overrightarrow{AB}, \overrightarrow{AC}, \overrightarrow{AE}) = \vec{n} \cdot \overrightarrow{AE} = 3 + 2 - 30 = -25$, so the volume is $\frac{25}{6}$. The two points lie on opposite sides of the plane (the sign of $-25$ versus $+25$).
12. Answer: the tetrahedron has volume $\frac{25}{6} \approx 4.17$, the height from $D$ is $\frac{25}{7} \approx 3.57$, the perpendicular line through $D$ is $\vec{r} = (2, 2, 5) + t(-3, -2, 6)$, and the points that give the same volume are $E(0, 0, \frac{10}{3})$ and $E(0, 0, -5)$.

## Pogoste napake

- **Dot product as a vector.** A student writes $\vec{a} \cdot \vec{b} = (a_1b_1, a_2b_2, a_3b_3)$. Correct: we add the products of the components; the result is a number.
- **The order in a cross product.** $\vec{b} \times \vec{a} = -\vec{a} \times \vec{b}$. For area this does not matter, but for the direction of a torque or a normal it does.
- **The sign of the middle component.** When expanding the symbolic determinant, the minus at $\vec{j}$ gets forgotten. Always check that the result is perpendicular to both vectors (the dot product must be $0$).
- **A forgotten $\frac{1}{2}$ or $\frac{1}{6}$.** $|\vec{a} \times \vec{b}|$ is the area of a parallelogram (a triangle is half of it), and the scalar triple product is the volume of a parallelepiped (a tetrahedron is one sixth of it).
- **The normal instead of the direction vector.** In the equation of a plane $ax + by + cz = d$, the vector $(a, b, c)$ is perpendicular to the plane; it does not lie in it.
- **The angle between a line and a plane with the cosine.** Because $\vec{n}$ is perpendicular to the plane, we use $\sin\alpha$, not $\cos\alpha$.
- **Absolute value.** Volume and distance are non-negative; a negative scalar triple product only means a left-handed triple.

## Povzetek

- $\vec{a} \cdot \vec{b} = a_1b_1 + a_2b_2 + a_3b_3 = |\vec{a}||\vec{b}|\cos\varphi$; perpendicularity $\iff \vec{a} \cdot \vec{b} = 0$.
- $\vec{a} \times \vec{b}$ is perpendicular to both, its length is the area of the parallelogram, $\vec{b} \times \vec{a} = -\vec{a} \times \vec{b}$; parallelism $\iff \vec{a} \times \vec{b} = \vec{0}$.
- $(\vec{a}, \vec{b}, \vec{c}) = (\vec{a} \times \vec{b}) \cdot \vec{c}$ is the determinant of the components; its absolute value is the volume of the parallelepiped; coplanarity $\iff (\vec{a}, \vec{b}, \vec{c}) = 0$.
- Line: $\vec{r} = \vec{r}_0 + t\vec{s}$. Plane: $ax + by + cz = d$ with normal $(a, b, c)$.
- Distance from a point to a plane: $\frac{|ax_1 + by_1 + cz_1 - d|}{\sqrt{a^2 + b^2 + c^2}}$.

## Za izpit

You should be able to state:

- the definitions of the dot product, the cross product and the scalar triple product (geometrically and in coordinates) with their properties;
- the theorem on the coordinate form of the dot product, with its proof via the cosine rule, and the Cauchy-Schwarz inequality;
- the conditions for perpendicularity, parallelism and coplanarity (all with non-zero vectors), with justification;
- why $|(\vec{a}, \vec{b}, \vec{c})|$ is the volume of a parallelepiped, and the derivation of the distance from a point to a plane, from a point to a line and between two skew lines;
- the criteria for the relative position of two lines in space.

### Task 1

Given are the lines $p\colon \vec{r} = (1, 0, 0) + t(2, -1, 0)$ and $q\colon \vec{r} = (3, \lambda, 2) + u(0, 1, -1)$, where $\lambda$ is a real parameter. (a) For which value of $\lambda$ do the lines intersect? Find the point of intersection. (b) For $\lambda = 0$ show that the lines are skew, calculate the distance between them and find the points $P \in p$ and $Q \in q$ at which their common perpendicular meets them.

**Rešitev:**

1. The direction vectors are $\vec{s}_1 = (2, -1, 0)$, $\vec{s}_2 = (0, 1, -1)$: $\vec{s}_1 \times \vec{s}_2 = ((-1)(-1) - 0 \cdot 1,\ 0 \cdot 0 - 2 \cdot (-1),\ 2 \cdot 1 - (-1) \cdot 0) = (1, 2, 2) \neq \vec{0}$, so the lines are not parallel for any $\lambda$; $|\vec{s}_1 \times \vec{s}_2| = 3$.
2. $T_1 = (1, 0, 0)$, $T_2 = (3, \lambda, 2)$, $\overrightarrow{T_1T_2} = (2, \lambda, 2)$.
3. Scalar triple product: $(\vec{s}_1, \vec{s}_2, \overrightarrow{T_1T_2}) = (1, 2, 2) \cdot (2, \lambda, 2) = 2 + 2\lambda + 4 = 2\lambda + 6$.
4. (a) The lines intersect if and only if $2\lambda + 6 = 0$, that is, when $\lambda = -3$. All points of $q$ have $x = 3$, so from $1 + 2t = 3$ we get $t = 1$ and the point $(3, -1, 0)$ on $p$; on $q$ we get it at $u = 2$ (from $2 - u = 0$): $(3, -3 + 2, 2 - 2) = (3, -1, 0)$.
5. (b) When $\lambda = 0$, the scalar triple product is $6 \neq 0$, so the lines are skew; the distance is $d = \frac{|6|}{3} = 2$.
6. General points: $P = (1 + 2t, -t, 0)$, $Q = (3, u, 2 - u)$, $\overrightarrow{PQ} = (2 - 2t,\ u + t,\ 2 - u)$. The common perpendicular is perpendicular to both lines: $\overrightarrow{PQ} \cdot \vec{s}_1 = 4 - 5t - u = 0$ and $\overrightarrow{PQ} \cdot \vec{s}_2 = 2u + t - 2 = 0$.
7. From the first equation $u = 4 - 5t$; we substitute into the second: $8 - 10t + t - 2 = 0$, so $t = \frac{2}{3}$ and $u = \frac{2}{3}$.
8. $P = (\frac{7}{3}, -\frac{2}{3}, 0)$, $Q = (3, \frac{2}{3}, \frac{4}{3})$, $\overrightarrow{PQ} = (\frac{2}{3}, \frac{4}{3}, \frac{4}{3}) = \frac{2}{3}(1, 2, 2)$ with length $\frac{2}{3} \cdot 3 = 2$, which confirms the distance from step 5.
9. Answer: the lines intersect when $\lambda = -3$, at the point $(3, -1, 0)$; when $\lambda = 0$ they are skew at a distance of $2$, and the common perpendicular meets them at $P(\frac{7}{3}, -\frac{2}{3}, 0)$ and $Q(3, \frac{2}{3}, \frac{4}{3})$.

### Task 2

State the definition of the dot product precisely and prove that in a rectangular coordinate system $\vec{a} \cdot \vec{b} = a_1b_1 + a_2b_2 + a_3b_3$. Then, using only the rules of calculation (without the angle), prove the Cauchy-Schwarz inequality $|\vec{a} \cdot \vec{b}| \le |\vec{a}|\,|\vec{b}|$ and say when equality holds.

**Rešitev:**

1. Definition: for non-zero $\vec{a}$, $\vec{b}$ with angle $\varphi \in [0, \pi]$ we have $\vec{a} \cdot \vec{b} = |\vec{a}||\vec{b}|\cos\varphi$, otherwise $0$.
2. The cosine rule in the triangle with sides $\vec{a}$, $\vec{b}$, $\vec{a} - \vec{b}$: $|\vec{a} - \vec{b}|^2 = |\vec{a}|^2 + |\vec{b}|^2 - 2|\vec{a}||\vec{b}|\cos\varphi$.
3. In coordinates: $|\vec{a} - \vec{b}|^2 = \sum (a_i - b_i)^2 = \sum a_i^2 + \sum b_i^2 - 2\sum a_ib_i$. Comparison with step 2 gives $|\vec{a}||\vec{b}|\cos\varphi = \sum a_ib_i$.
4. Cauchy-Schwarz: for $\vec{b} = \vec{0}$ both sides are $0$. Let $\vec{b} \neq \vec{0}$; for every real $\lambda$ we have $0 \le |\vec{a} - \lambda\vec{b}|^2 = |\vec{a}|^2 - 2\lambda\,\vec{a} \cdot \vec{b} + \lambda^2|\vec{b}|^2$.
5. We choose $\lambda = \dfrac{\vec{a} \cdot \vec{b}}{|\vec{b}|^2}$ and obtain $0 \le |\vec{a}|^2 - \dfrac{(\vec{a} \cdot \vec{b})^2}{|\vec{b}|^2}$, so $(\vec{a} \cdot \vec{b})^2 \le |\vec{a}|^2|\vec{b}|^2$ and, after taking square roots, the inequality.
6. Equality holds if and only if $|\vec{a} - \lambda\vec{b}| = 0$, that is, $\vec{a} = \lambda\vec{b}$: the vectors are parallel (or one of them is zero). The proof does not use the angle, so it is also valid in $\mathbb{R}^n$.

### Task 3

Decide, with justification, whether the following is true: if $\vec{a} \neq \vec{0}$ and $\vec{a} \times \vec{b} = \vec{a} \times \vec{c}$, then $\vec{b} = \vec{c}$. Is the conclusion true if we also know that $\vec{a} \cdot \vec{b} = \vec{a} \cdot \vec{c}$?

**Rešitev:**

1. The first conclusion is not true. Counterexample: $\vec{a} = (1, 0, 0)$, $\vec{c} = (0, 1, 0)$, $\vec{b} = \vec{c} + \vec{a} = (1, 1, 0)$. Then $\vec{a} \times \vec{b} = \vec{a} \times \vec{c} + \vec{a} \times \vec{a} = \vec{a} \times \vec{c} = (0, 0, 1)$, but $\vec{b} \neq \vec{c}$.
2. With both conditions: by the distributive law $\vec{a} \times (\vec{b} - \vec{c}) = \vec{0}$, so $\vec{b} - \vec{c}$ is zero or parallel to $\vec{a}$: $\vec{b} - \vec{c} = \mu\vec{a}$ for some $\mu \in \mathbb{R}$.
3. The second condition gives $\vec{a} \cdot (\vec{b} - \vec{c}) = 0$, so $\mu\,|\vec{a}|^2 = 0$.
4. Since $\vec{a} \neq \vec{0}$, we have $|\vec{a}|^2 > 0$ and $\mu = 0$.
5. Answer: the cross product alone is not enough (we may not cancel $\vec{a}$), but both conditions together give $\vec{b} = \vec{c}$.

## Drugače: Na sliki

Imagine two vectors starting from the same point:

:::risba skica
opis: Vectors a and b start from point O; they form the angle φ and span a parallelogram whose area is equal to the length of the vector a × b. The vector a × b starts from O and is perpendicular to the plane of the parallelogram; its direction is given by the right-hand rule.
območje: -1,5; -0,8 .. 7,2; 3,6
lik: 0; 0 -> 4; 0 -> 6; 1,2 -> 2; 1,2 | modra ozadje
črta: 4; 0 -> 6; 1,2 -> 2; 1,2 | črtkano
puščica: 0; 0 -> 4; 0 | a | pod | modra debelo
puščica: 0; 0 -> 2; 1,2 | b | nad levo | zelena debelo
puščica: 0; 0 -> 0; 3 | a × b | desno | oranžna debelo
točka: 0; 0 | O | levo
napis: 1,05; 0,28 | φ
napis: 4,4; 1,65 | area = length of a × b
podnapis: The vector a × b is perpendicular to the parallelogram spanned by a and b (right-hand rule).
:::

- The **dot product** is the length of the shadow of the vector $\vec{a}$ on the direction of $\vec{b}$, multiplied by $|\vec{b}|$ (for an angle greater than $90^\circ$ the shadow falls on the opposite side and the product is negative). If we shine a light perpendicular to $\vec{b}$ and there is no shadow, the vectors are perpendicular.
- The **cross product** is an arrow perpendicular to the “sheet of paper” on which $\vec{a}$ and $\vec{b}$ lie; its length is the area of the parallelogram. Curl the fingers of your right hand from $\vec{a}$ towards $\vec{b}$, and your thumb shows the direction of $\vec{a} \times \vec{b}$.
- **Scalar triple product**: we stand a third vector $\vec{c}$ on the parallelogram. This makes a “slanted box”; its volume is the area of the base times the height, and the height is the projection of $\vec{c}$ onto the normal $\vec{a} \times \vec{b}$.

## Drugače: Uporaba v stroki

**Molecular geometry.** We place the carbon at the origin and two hydrogen atoms of methane in the directions $(1, 1, 1)$ and $(1, -1, -1)$ (vertices of a cube that form a tetrahedron). The dot product is $1 - 1 - 1 = -1$ and the lengths are $\sqrt{3}$, so $\cos\varphi = -\frac{1}{3}$ and $\varphi \approx 109.5^\circ$: the tetrahedral angle of an $sp^3$-hybridised carbon. Molecular modelling programs calculate bond angles from the Cartesian coordinates of the atoms in the same way, and torsion (dihedral) angles with the cross product and the scalar triple product.

**Dipole moment.** The dipole moment of a molecule is the vector sum of the dipole moments of its bonds. In water the two O–H bond dipoles have a magnitude of approximately $1.5\,\mathrm{D}$ and form an angle of $104.5^\circ$; the sum lies on the bisector of the angle and has magnitude $2 \cdot 1.5 \cdot \cos 52.25^\circ \approx 1.84\,\mathrm{D}$, which agrees with the measured value $1.85\,\mathrm{D}$. In the linear molecule $\mathrm{CO_2}$ the two bond dipoles are opposite and cancel out, so the molecule is not polar even though its bonds are.

**Density of a crystal.** The unit cell is spanned by the lattice vectors $\vec{a}$, $\vec{b}$, $\vec{c}$, and its volume is $|(\vec{a}, \vec{b}, \vec{c})|$ (for a monoclinic cell this gives $abc\sin\beta$). For cubic $\mathrm{NaCl}$ with edge $564\,\mathrm{pm}$ and $4$ formula units in the cell, $V = (5.64 \cdot 10^{-8}\,\mathrm{cm})^3 \approx 1.794 \cdot 10^{-22}\,\mathrm{cm^3}$ and $\rho = \frac{4 \cdot 58.44\,\mathrm{g/mol}}{N_\mathrm{A} V} \approx 2.16\,\mathrm{g/cm^3}$, in agreement with the measured density.

**X-ray diffraction.** In a cubic lattice with edge $a$, the family of lattice planes with Miller indices $(hkl)$ has normal $(h, k, l)$; the plane closest to the origin is $hx + ky + lz = a$. By the formula for the distance from a point to a plane, the spacing of the planes is $d_{hkl} = \frac{a}{\sqrt{h^2 + k^2 + l^2}}$. For the $(200)$ planes in $\mathrm{NaCl}$ we have $d = 282\,\mathrm{pm}$; with Bragg's law $2d\sin\theta = \lambda$ and copper radiation $\lambda = 154\,\mathrm{pm}$ we get $\sin\theta \approx 0.273$, so a diffraction peak at $2\theta \approx 31.7^\circ$, which is where a diffractometer really does measure it.

## Drugače: Korak za korakom s številkami

Find the point of intersection of the line $\vec{r} = (1, 1, 1) + t(1, -1, 2)$ with the plane $2x + y - z = 5$ and the angle between them.

1. **A point on the line:** $x = 1 + t$, $y = 1 - t$, $z = 1 + 2t$.
2. **Substitute into the plane:** $2(1 + t) + (1 - t) - (1 + 2t) = 5$.
3. **Simplify:** $2 + 2t + 1 - t - 1 - 2t = 2 - t = 5$, so $t = -3$.
4. **Point of intersection:** $x = -2$, $y = 4$, $z = -5$. Check: $2 \cdot (-2) + 4 - (-5) = 5$.
5. **Direction vector and normal:** $\vec{s} = (1, -1, 2)$, $\vec{n} = (2, 1, -1)$.
6. **Dot product:** $\vec{s} \cdot \vec{n} = 2 - 1 - 2 = -1$; the lengths are $|\vec{s}| = |\vec{n}| = \sqrt{6}$.
7. **Angle:** $\sin\alpha = \dfrac{|-1|}{\sqrt{6} \cdot \sqrt{6}} = \dfrac{1}{6}$, so $\alpha \approx 9.6^\circ$.

So the line pierces the plane at the point $(-2, 4, -5)$ at an angle of approximately $9.6^\circ$, almost parallel to it.

## Drugače: Bolj natančno

**The Cauchy-Schwarz inequality.** $|\vec{a} \cdot \vec{b}| \le |\vec{a}|\,|\vec{b}|$, with equality exactly for parallel vectors (or when one of them is zero). For non-zero vectors the quotient $\frac{\vec{a} \cdot \vec{b}}{|\vec{a}||\vec{b}|}$ is therefore always in $[-1, 1]$, and the angle is well defined even in $\mathbb{R}^n$, where we cannot picture it.

**Lagrange's identity.** $|\vec{a} \times \vec{b}|^2 = |\vec{a}|^2|\vec{b}|^2 - (\vec{a} \cdot \vec{b})^2$. Since the right-hand side is equal to $|\vec{a}|^2|\vec{b}|^2(1 - \cos^2\varphi)$, it follows that $|\vec{a} \times \vec{b}| = |\vec{a}||\vec{b}|\sin\varphi$. You can check the identity by writing out the components.

**The vector triple product.** $\vec{a} \times (\vec{b} \times \vec{c}) = \vec{b}(\vec{a} \cdot \vec{c}) - \vec{c}(\vec{a} \cdot \vec{b})$. It shows us that the cross product is not associative: for $\vec{i}$, $\vec{i}$, $\vec{j}$ we have $(\vec{i} \times \vec{i}) \times \vec{j} = \vec{0}$, $\vec{i} \times (\vec{i} \times \vec{j}) = \vec{i} \times \vec{k} = -\vec{j}$.

**The distance formula.** Let $T_0$ be any point of the plane. The distance from the point $T_1$ to the plane is the absolute value of the projection of the vector $\overrightarrow{T_0T_1}$ onto the unit normal: $\frac{|\vec{n} \cdot (\vec{r}_1 - \vec{r}_0)|}{|\vec{n}|} = \frac{|ax_1 + by_1 + cz_1 - d|}{|\vec{n}|}$, because $\vec{n} \cdot \vec{r}_0 = d$.

## Preveri se

? What is the angle between the vectors $\vec{a} = (1, 2, 3)$ and $\vec{b} = (2, -1, 0)$?
- $0^\circ$
- $45^\circ$
+ $90^\circ$
> $\vec{a} \cdot \vec{b} = 2 - 2 + 0 = 0$, so $\cos\varphi = 0$ and the vectors are perpendicular.

? What is the area of the parallelogram spanned by the vectors $(2, 0, 0)$ and $(0, 3, 0)$?
- $5$
+ $6$
- $3$
> The cross product is $(0, 0, 6)$, and its length $6$ is the area of the parallelogram. The answer $3$ is the area of the triangle.

? The scalar triple product of the vectors $\vec{a}$, $\vec{b}$, $\vec{c}$ is equal to $0$. What does this mean?
- The vectors are pairwise perpendicular.
+ The vectors lie in the same plane.
- All three vectors are zero.
> The volume of the parallelepiped is zero because the “box” is flattened: the vectors are coplanar (linearly dependent).

? Which vector is a normal to the plane $2x - y + 3z = 7$?
- $(2, -1, 7)$
- $(7, 2, -1)$
+ $(2, -1, 3)$
> The coefficients of $x$, $y$ and $z$ are the components of the normal; the right-hand side $7$ only shifts the plane.

:::simboli
\vec{a} | vector a | | | |a| is its length
a_1, a_2, a_3 | components of vector a | | |
\vec{b} | vector b | | |
b_1, b_2, b_3 | components of vector b | | |
\vec{c} | vector c (the third vector of the scalar triple product) | | |
c_1, c_2, c_3 | components of vector c | | |
\varphi | angle between the vectors | \cos\varphi = \dfrac{\vec{a} \cdot \vec{b}}{\lvert\vec{a}\rvert\,\lvert\vec{b}\rvert} | | φ ∈ [0, π]
\vec{i}, \vec{j}, \vec{k} | unit vectors in the directions of the x, y and z axes | | |
\vec{r} | position vector of any point of the line or plane | \vec{r} = \vec{r}_0 + t\,\vec{s} | |
\vec{r}_0 | position vector of the given point T₀ | | |
t | parameter of the line | | | t ∈ ℝ
\vec{s} | direction vector of the line | | |
x, y, z | coordinates of a point on the line or plane | | |
x_0, y_0, z_0 | coordinates of the point T₀ | | |
s_1, s_2, s_3 | components of the direction vector s | | |
a, b, c | components of the normal to the plane | | | n = (a, b, c)
d | constant term in the equation of the plane | d = \vec{n} \cdot \vec{r}_0 | | d(T₁, Σ) and the d for a line denote distance
\vec{n} | normal to the plane | \vec{n} = \overrightarrow{AB} \times \overrightarrow{AC} | | perpendicular to the plane
T_1 | the point whose distance to the plane we want | | |
\Sigma | plane | | | given by the equation ax + by + cz = d
x_1, y_1, z_1 | coordinates of the point T₁ | | |
T_0 | given point on the line or plane | | |
T | any point (in the plane or outside the line) | | |
S | area of triangle ABC | S = \frac{1}{2}\,\lvert\overrightarrow{AB} \times \overrightarrow{AC}\rvert | |
A, B, C, D | vertices of triangle ABC or of tetrahedron ABCD | | |
\vec{r}_A | position vector of point A | | |
V | volume of tetrahedron ABCD | V = \frac{1}{6}\,\lvert(\overrightarrow{AB}, \overrightarrow{AC}, \overrightarrow{AD})\rvert | |
v | height of the tetrahedron from the vertex D | v = \dfrac{\lvert\vec{n} \cdot \overrightarrow{AD}\rvert}{\lvert\vec{n}\rvert} | |
\vec{r}_D | position vector of point D | | |
\psi | angle between the vector c and the normal a × b | | |
E | point on the z-axis in Example 3 | | |
\lambda | real number (scalar, parameter of the line q in Task 1) | | | in Bragg's law, the wavelength
\mu | real number in Task 3 | | |
P, Q | feet of the common perpendicular of the skew lines | | |
u | parameter of the line q | | |
:::
