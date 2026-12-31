---
izvirnik: f60f14d05180
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the beginning of the 19th century astronomers lost the newly discovered Ceres when it disappeared in the glare of the Sun. From a handful of inaccurate measurements Carl Friedrich Gauss calculated the orbit that fits them best, and Ceres was found again close to the place he had predicted. In the language of this chapter, his method of least squares is an **orthogonal projection**: it picks the point of a subspace that is nearest to the measurements, just as the end of the shadow of a slanted stick under a lamp shining straight down is the point on the floor nearest to the tip of the stick. The same calculation is used today to draw a trend line through a series of a patient's blood pressure measurements. For this we need lengths and angles, which a vector space has not had until now; they are supplied by the **dot product** (also called the inner product). From it we obtain the norm, orthogonality, projections and the Gram–Schmidt process, which turns any basis into an orthogonal one.

## Razlaga

### The dot product in $\mathbb{R}^n$: the result is not a vector

It is tempting to expect the product of two vectors to be a vector again, for example the componentwise products. The dot product goes on to add these products up. For $x = (x_1, \dots, x_n)$ and $y = (y_1, \dots, y_n)$ the standard dot product is

$$\langle x, y \rangle = x_1 y_1 + x_2 y_2 + \dots + x_n y_n .$$

The result is a number, not a vector. For $x = (1, 2)$ and $y = (3, -1)$ we have $\langle x, y \rangle = 3 - 2 = 1$.

### The general definition

Let $V$ be a real vector space. An **inner product** is a map $\langle \cdot , \cdot \rangle : V \times V \to \mathbb{R}$ that for all $u, v, w \in V$ and $\alpha \in \mathbb{R}$ satisfies:

- symmetry: $\langle u, v \rangle = \langle v, u \rangle$,
- linearity in the first factor: $\langle \alpha u + w, v \rangle = \alpha \langle u, v \rangle + \langle w, v \rangle$,
- positive definiteness: $\langle v, v \rangle \ge 0$, with equality only for $v = 0$.

A space with an inner product is called an **inner product space**. An example besides $\mathbb{R}^n$: on polynomials of degree at most $n$

$$\langle p, q \rangle = \int_0^1 p(x)\, q(x)\, dx$$

is an inner product. Positive definiteness holds because $\int_0^1 p^2\,dx > 0$ for every non-zero polynomial. In a complex space we require $\langle u, v \rangle = \overline{\langle v, u \rangle}$ instead of symmetry.

### The norm: a length that is not linear

The **norm** (length) of a vector is

$$\|v\| = \sqrt{\langle v, v \rangle}.$$

In $\mathbb{R}^2$ this is Pythagoras' theorem: $\|(3, 4)\| = \sqrt{9 + 16} = 5$. It is easy to get the impression that the norm behaves like a linear map. It does not: $\|{-2}v\| = 2\|v\|$, not $-2\|v\|$, and the length of a sum can be less than the sum of the lengths. The norm has three properties:

- $\|v\| \ge 0$, and $\|v\| = 0$ only for $v = 0$,
- $\|\alpha v\| = |\alpha| \, \|v\|$ (absolute value!),
- the triangle inequality $\|u + v\| \le \|u\| + \|v\|$.

A vector with norm $1$ is a **unit vector**. We obtain one from any $v \ne 0$ by **normalising**: $\dfrac{v}{\|v\|}$.

### The Cauchy–Schwarz inequality and the angle

For all $u, v$

$$|\langle u, v \rangle| \le \|u\| \, \|v\| .$$

So for non-zero $u, v$ the quotient $\dfrac{\langle u, v \rangle}{\|u\|\,\|v\|}$ lies between $-1$ and $1$, and we define the **angle** $\varphi \in [0, \pi]$ between the vectors by

$$\cos \varphi = \frac{\langle u, v \rangle}{\|u\| \, \|v\|} .$$

### Orthogonality

Two vectors are **orthogonal** (perpendicular), $u \perp v$, if $\langle u, v \rangle = 0$. For orthogonal vectors Pythagoras' theorem holds:

$$\|u + v\|^2 = \|u\|^2 + \|v\|^2 .$$

A set of vectors is **orthogonal** if any two different vectors in it are orthogonal. If, in addition, they are all unit vectors, it is **orthonormal**. For an orthonormal basis $e_1, \dots, e_n$ the coefficients of the expansion are simply the inner products: $v = \langle v, e_1 \rangle e_1 + \dots + \langle v, e_n \rangle e_n$. There is no system of equations to solve.

:::premisli
Is every orthogonal set of non-zero vectors $u_1, \dots, u_k$ linearly independent? Why? Hint: take the inner product of the equality $\alpha_1 u_1 + \dots + \alpha_k u_k = 0$ with $u_j$.
---
Yes. After taking the inner product with $u_j$, all the terms but one vanish: $\alpha_j \langle u_j, u_j \rangle = 0$. Since $u_j \ne 0$, we have $\langle u_j, u_j \rangle > 0$, so $\alpha_j = 0$. This holds for every $j$. The converse is not true: independent vectors are not necessarily perpendicular.
:::

### Projection onto a vector: divide by $\|u\|$ or by $\|u\|^2$?

The first thought is that we get the shadow of $v$ on $u$ by dividing $\langle v, u \rangle u$ by the length $\|u\|$. A single condition corrects it: the remainder must be perpendicular to $u$. Let $u \ne 0$. We split the vector $v$ into a part along $u$ and a part perpendicular to $u$. In the picture:

:::risba skica
opis: From the origin o there start a horizontal arrow u and a slanted arrow v. A dashed perpendicular is dropped from the tip of the vector v to the line of the vector u. From the origin to the foot of the perpendicular lies the projection p, which is the part along u. The dashed perpendicular is the remainder v − p, which makes a right angle with u.
območje: -1; -1,2 .. 9,5; 5
puščica: 0; 0 -> 8; 0
napis: 8; 0 | u | desno
puščica: 0; 0 -> 3; 4 | v | levo
puščica: 0; 0 -> 3; 0 | p | pod | oranžna debelo
črta: 3; 0 -> 3; 4 | črtkano modra
pravikot: 3; 0 | 8; 0 | 3; 4
napis: 3,2; 2 | v − p (perpendicular to u) | desno
točka: 0; 0 | o | pod levo
:::

The part along $u$ is $p = \lambda u$. From the condition $\langle v - \lambda u, u \rangle = 0$ we get $\lambda = \dfrac{\langle v, u \rangle}{\langle u, u \rangle}$, so

$$\operatorname{proj}_u v = \frac{\langle v, u \rangle}{\langle u, u \rangle}\, u .$$

The denominator is $\langle u, u \rangle = \|u\|^2$, not $\|u\|$. For a unit vector $u$ the formula shortens to $\langle v, u \rangle u$.

### Projection onto a subspace

We would like to get the shadow on a subspace as the sum of the shadows on the vectors that span it. This works only if they are perpendicular to one another. Let the subspace $W$ have an **orthogonal** basis $u_1, \dots, u_k$. The orthogonal projection of $v$ onto $W$ is

$$\operatorname{proj}_W v = \sum_{j=1}^{k} \frac{\langle v, u_j \rangle}{\langle u_j, u_j \rangle}\, u_j .$$

The remainder $v - \operatorname{proj}_W v$ is perpendicular to every vector in $W$. The projection is also the **nearest point** of the subspace: for every $w \in W$ we have $\|v - w\| \ge \|v - \operatorname{proj}_W v\|$. This is the shadow of the stick from the introduction. The formula requires an orthogonal basis. With a non-orthogonal basis the individual shadows overlap and the sum is not the projection.

### The Gram–Schmidt process

How do we get an orthogonal basis? From a basis $v_1, \dots, v_k$ of the subspace $W$ we build it step by step:

- $u_1 = v_1$,
- $u_2 = v_2 - \operatorname{proj}_{u_1} v_2$,
- $u_3 = v_3 - \operatorname{proj}_{u_1} v_3 - \operatorname{proj}_{u_2} v_3$,
- and so on: from $v_m$ we subtract the projections onto the **already obtained** $u_1, \dots, u_{m-1}$.

Each $u_m$ is perpendicular to all the previous ones, because we have taken away all its parts in their directions. For every $m$ we have $\operatorname{span}\{u_1, \dots, u_m\} = \operatorname{span}\{v_1, \dots, v_m\}$. At the end we can normalise each $u_m$, $e_m = u_m / \|u_m\|$, and obtain an orthonormal basis. Along the way we may multiply $u_m$ by a non-zero number to get rid of fractions; it remains perpendicular.

:::premisli
What happens in the Gram–Schmidt process if $v_1, \dots, v_k$ are linearly dependent, for example $v_2 = 2 v_1$? Make a prediction before you calculate.
---
We get $u_2 = 2v_1 - \dfrac{\langle 2v_1, v_1 \rangle}{\langle v_1, v_1 \rangle} v_1 = 0$. A zero $u_m$ means that $v_m$ is in the linear span of the previous vectors. The process thus detects dependence; we leave such a vector out.
:::

## Rešeni primeri

### Example 1 (easier): norm and angle

In $\mathbb{R}^3$ with the standard dot product we have $u = (1, 2, 2)$ and $v = (3, 0, 4)$. Calculate their norms and the angle between them.

**Podatki:** $u = (1, 2, 2)$, $v = (3, 0, 4)$, the standard dot product
**Iščemo:** $\|u\|$, $\|v\|$ and the angle $\varphi$

:::formula
$\|v\| = \sqrt{\langle v, v \rangle}$, $\quad \cos \varphi = \dfrac{\langle u, v \rangle}{\|u\|\,\|v\|}$
:::

**Rešitev:**

1. Dot product: $\langle u, v \rangle = 1 \cdot 3 + 2 \cdot 0 + 2 \cdot 4 = 11$.
2. Norms: $\|u\| = \sqrt{1 + 4 + 4} = 3$ and $\|v\| = \sqrt{9 + 0 + 16} = 5$.
3. Cosine of the angle: $\cos \varphi = \dfrac{11}{3 \cdot 5} \approx 0.733$. It is positive, so the angle is acute.
4. $\varphi = \arccos \tfrac{11}{15} \approx 42.8^\circ$.
5. Answer: $\|u\| = 3$, $\|v\| = 5$, and the angle between the vectors is approximately $42.8^\circ$.

### Example 2: projection onto a line

A nurse measures a patient's body temperature three times; the readings above $36\,^\circ\text{C}$ are $3$, $1$ and $2$ tenths of a degree, which we write as the vector $v = (3, 1, 2)$. Find the orthogonal projection of $v$ onto the line through the origin with direction vector $u = (1, 1, 1)$, and the distance of the point $v$ from this line.

**Podatki:** $v = (3, 1, 2)$, $u = (1, 1, 1)$, the standard dot product
**Iščemo:** $p = \operatorname{proj}_u v$ and the distance $\|v - p\|$

:::formula
$\operatorname{proj}_u v = \dfrac{\langle v, u \rangle}{\langle u, u \rangle}\, u$
:::

**Rešitev:**

1. $\langle v, u \rangle = 3 + 1 + 2 = 6$ and $\langle u, u \rangle = 3$.
2. $p = \dfrac{6}{3}(1, 1, 1) = (2, 2, 2)$.
3. Remainder: $v - p = (1, -1, 0)$.
4. Check of perpendicularity: $\langle v - p, u \rangle = 1 - 1 + 0 = 0$. The remainder is indeed perpendicular to the line.
5. Distance: $\|v - p\| = \sqrt{1 + 1 + 0} = \sqrt{2} \approx 1.41$.
6. Answer: the projection is $(2, 2, 2)$, and the distance of the point from the line is $\sqrt{2}$. Projection onto $(1, 1, 1)$ writes the mean of the measurements into every component: $\tfrac{3 + 1 + 2}{3} = 2$ tenths.

### Example 3 (harder): the nearest point of a plane

The plane $W \subset \mathbb{R}^3$ is spanned by $v_1 = (1, 1, 0)$ and $v_2 = (1, 0, 1)$. Which point of the plane is nearest to the point $b = (1, 2, 3)$, and how far away is it?

**Podatki:** $W = \operatorname{span}\{v_1, v_2\}$, $v_1 = (1, 1, 0)$, $v_2 = (1, 0, 1)$, $b = (1, 2, 3)$
**Iščemo:** $p = \operatorname{proj}_W b$ and the distance $\|b - p\|$

:::formula
First Gram–Schmidt: $u_1 = v_1$, $u_2 = v_2 - \dfrac{\langle v_2, u_1 \rangle}{\langle u_1, u_1 \rangle} u_1$.

Then $p = \dfrac{\langle b, u_1 \rangle}{\langle u_1, u_1 \rangle} u_1 + \dfrac{\langle b, u_2 \rangle}{\langle u_2, u_2 \rangle} u_2$.
:::

**Rešitev:**

1. $v_1$ and $v_2$ are not perpendicular, because $\langle v_1, v_2 \rangle = 1$. So we may not use the projection formula yet.
2. Gram–Schmidt: $u_1 = (1, 1, 0)$, $\langle u_1, u_1 \rangle = 2$, so $u_2 = (1, 0, 1) - \tfrac{1}{2}(1, 1, 0) = \left(\tfrac12, -\tfrac12, 1\right)$.
3. We get rid of the fractions: we take $u_2 = (1, -1, 2)$. Check: $\langle u_1, u_2 \rangle = 1 - 1 + 0 = 0$.
4. Coefficients: $\langle b, u_1 \rangle = 3$, $\langle b, u_2 \rangle = 1 - 2 + 6 = 5$, $\langle u_2, u_2 \rangle = 6$.
5. $p = \tfrac{3}{2}(1, 1, 0) + \tfrac{5}{6}(1, -1, 2) = \left(\tfrac{7}{3}, \tfrac{2}{3}, \tfrac{5}{3}\right)$.
6. Remainder: $b - p = \left(-\tfrac43, \tfrac43, \tfrac43\right) = \tfrac43(-1, 1, 1)$. It is perpendicular to $u_1$ and $u_2$, which is the check.
7. Distance: $\|b - p\| = \tfrac{4}{3}\sqrt{3} \approx 2.31$.
8. Answer: the nearest point is $\left(\tfrac73, \tfrac23, \tfrac53\right)$, at a distance of $\tfrac{4}{\sqrt3} \approx 2.31$.

### Example 4: your turn – an orthonormal basis of polynomials

In the space of polynomials of degree at most $1$ with the inner product $\langle p, q \rangle = \int_0^1 p(x) q(x)\, dx$, orthonormalise the basis $v_1 = 1$, $v_2 = x$.

**Podatki:** $v_1 = 1$, $v_2 = x$, $\langle p, q \rangle = \int_0^1 p q \, dx$
**Iščemo:** an orthonormal basis $e_1, e_2$

:::formula
$u_2 = v_2 - \dfrac{\langle v_2, u_1 \rangle}{\langle u_1, u_1 \rangle} u_1$, $\quad e_m = \dfrac{u_m}{\|u_m\|}$
:::

**Rešitev:**

1. $u_1 = 1$ and $\langle 1, 1 \rangle = \int_0^1 1\, dx = 1$, so $e_1 = 1$ is already a unit vector.
2. $\langle x, 1 \rangle = \int_0^1 x\, dx = \tfrac12$, so $u_2 = x - \tfrac12$.
3. Calculate $\|u_2\|$ and normalise $u_2$, then check:

:::premisli
What is $\|x - \tfrac12\|$, and what is $e_2$?
---
$\|u_2\|^2 = \int_0^1 \left(x - \tfrac12\right)^2 dx = \tfrac{1}{12}$, so $\|u_2\| = \tfrac{1}{2\sqrt3}$. Therefore $e_2 = 2\sqrt3\left(x - \tfrac12\right) = \sqrt3\,(2x - 1)$. Check: $\int_0^1 3(2x-1)^2\,dx = 3 \cdot \tfrac13 = 1$.
:::

## Pogoste napake

- **Dividing by $\|u\|$ instead of by $\|u\|^2$.** Wrong: $\operatorname{proj}_u v = \dfrac{\langle v, u \rangle}{\|u\|} u$. The vector obtained in this way is too long by a factor of $\|u\|$, unless $u$ is a unit vector. Correct: divide by $\langle u, u \rangle$ or normalise $u$ first.
- **Forgetting to divide at all.** Anyone who takes $\langle v, u \rangle u$ with a $u$ that is not a unit vector gets the wrong length. Check: the remainder $v - p$ must be perpendicular to $u$.
- **Projecting onto a non-orthogonal basis.** The sum of the projections onto $v_1$ and $v_2$ that are not perpendicular is not the projection onto $\operatorname{span}\{v_1, v_2\}$, because the shadows overlap. Gram–Schmidt first.
- **Subtracting the projections onto the old vectors.** In Gram–Schmidt we subtract from $v_3$ the projections onto $u_1$ and $u_2$, not onto $v_1$ and $v_2$. Otherwise $u_3$ is not perpendicular to $u_2$.
- **The norm is linear.** $\|u + v\| = \|u\| + \|v\|$ holds only if the vectors point in the same direction, and $\|{-2}v\| = 2\|v\|$, not $-2\|v\|$.

## Povzetek

- An inner product is symmetric, linear in the first factor and positive definite. The standard one in $\mathbb{R}^n$: $\langle x, y \rangle = \sum x_i y_i$.
- Norm $\|v\| = \sqrt{\langle v, v \rangle}$; Cauchy–Schwarz $|\langle u, v \rangle| \le \|u\|\,\|v\|$; angle $\cos\varphi = \dfrac{\langle u, v \rangle}{\|u\|\,\|v\|}$.
- $u \perp v \iff \langle u, v \rangle = 0$. Orthogonal non-zero vectors are linearly independent.
- $\operatorname{proj}_u v = \dfrac{\langle v, u \rangle}{\langle u, u \rangle} u$; the projection onto $W$ is the sum of such terms over an **orthogonal** basis and is the nearest point of $W$.
- Gram–Schmidt: from $v_m$ subtract the projections onto the already obtained $u_1, \dots, u_{m-1}$, and normalise at the end.

## Za izpit

You must be able to give:
- the definition of an inner product (symmetry, linearity in the first factor, positive definiteness) and examples in $\mathbb{R}^n$ and on polynomials;
- the definition of the norm and its three properties; the Cauchy–Schwarz inequality with its proof and the condition for equality; the definition of the angle;
- what orthogonal and orthonormal sets are, and the proof that orthogonal non-zero vectors are linearly independent;
- the formula for the projection onto a vector with its derivation from the condition $\langle v - \lambda u, u \rangle = 0$, and the formula for the projection onto a subspace with its condition (an orthogonal basis);
- the proof that the orthogonal projection is the nearest point of the subspace;
- the Gram–Schmidt process and why each new vector is perpendicular to the previous ones.

### Task 1

In $\mathbb{R}^4$ with the standard dot product let $W = \operatorname{span}\{v_1, v_2, v_3\}$, $v_1 = (1, 1, 1, 1)$, $v_2 = (1, 1, 0, 0)$, $v_3 = (1, 0, 1, 0)$. (a) Find an orthonormal basis of the subspace $W$. (b) Calculate the orthogonal projection of the point $b = (1, 0, 0, 3)$ onto $W$ and the distance from $b$ to $W$. (c) Write the projection as a linear combination of $v_1, v_2, v_3$ and find a basis of $W^\perp$.

**Rešitev:**

1. $u_1 = v_1 = (1, 1, 1, 1)$, $\langle u_1, u_1 \rangle = 4$.
2. $\langle v_2, u_1 \rangle = 2$, so $u_2 = (1, 1, 0, 0) - \tfrac{2}{4}(1, 1, 1, 1) = \left(\tfrac12, \tfrac12, -\tfrac12, -\tfrac12\right)$. We get rid of the fractions: $u_2 = (1, 1, -1, -1)$, $\langle u_2, u_2 \rangle = 4$.
3. $\langle v_3, u_1 \rangle = 2$ and $\langle v_3, u_2 \rangle = 1 + 0 - 1 + 0 = 0$, so $u_3 = (1, 0, 1, 0) - \tfrac{2}{4}(1, 1, 1, 1) - 0 = \left(\tfrac12, -\tfrac12, \tfrac12, -\tfrac12\right)$. We take $u_3 = (1, -1, 1, -1)$, $\langle u_3, u_3 \rangle = 4$.
4. Check: $\langle u_1, u_2 \rangle = 1 + 1 - 1 - 1 = 0$, $\langle u_1, u_3 \rangle = 1 - 1 + 1 - 1 = 0$, $\langle u_2, u_3 \rangle = 1 - 1 - 1 + 1 = 0$.
5. (a) All three norms are $\sqrt4 = 2$, so an orthonormal basis is $e_1 = \tfrac12(1, 1, 1, 1)$, $e_2 = \tfrac12(1, 1, -1, -1)$, $e_3 = \tfrac12(1, -1, 1, -1)$.
6. (b) $\langle b, u_1 \rangle = 1 + 3 = 4$, $\langle b, u_2 \rangle = 1 - 3 = -2$, $\langle b, u_3 \rangle = 1 - 3 = -2$.
7. $p = \tfrac{4}{4}u_1 - \tfrac{2}{4}u_2 - \tfrac{2}{4}u_3 = (1, 1, 1, 1) - \tfrac12(1, 1, -1, -1) - \tfrac12(1, -1, 1, -1) = (0, 1, 1, 2)$.
8. Remainder: $b - p = (1, -1, -1, 1)$. Check: $\langle b - p, v_1 \rangle = 1 - 1 - 1 + 1 = 0$, $\langle b - p, v_2 \rangle = 1 - 1 = 0$, $\langle b - p, v_3 \rangle = 1 - 1 = 0$.
9. Distance: $\|b - p\| = \sqrt{1 + 1 + 1 + 1} = 2$.
10. (c) We look for $p = \alpha v_1 + \beta v_2 + \gamma v_3 = (\alpha + \beta + \gamma,\ \alpha + \beta,\ \alpha + \gamma,\ \alpha)$. From the fourth component $\alpha = 2$, from the second $\beta = 1 - 2 = -1$, from the third $\gamma = 1 - 2 = -1$; the first component: $2 - 1 - 1 = 0$, which agrees. So $p = 2v_1 - v_2 - v_3$.
11. $W^\perp$: since $\dim W = 3$ and $\mathbb{R}^4 = W \oplus W^\perp$, we have $\dim W^\perp = 4 - 3 = 1$. The remainder $b - p$ is non-zero and perpendicular to $W$, so $W^\perp = \operatorname{span}\{(1, -1, -1, 1)\}$.
12. Answer: an orthonormal basis is $e_1, e_2, e_3$ from step 5; $\operatorname{proj}_W b = (0, 1, 1, 2) = 2v_1 - v_2 - v_3$; the distance is $2$; $W^\perp = \operatorname{span}\{(1, -1, -1, 1)\}$.

### Task 2

In the space of polynomials of degree at most $2$ with the inner product $\langle p, q \rangle = \int_0^1 p(x)\,q(x)\,dx$ find the polynomial $r$ of degree at most $1$ that is nearest to the polynomial $f(x) = x^2$, and calculate the distance $\|f - r\|$.

**Rešitev:**

1. The nearest point of the subspace $W = \operatorname{span}\{1, x\}$ is the orthogonal projection $r = \operatorname{proj}_W f$. The basis $1, x$ is not orthogonal, because $\langle 1, x \rangle = \tfrac12$, so Gram–Schmidt first.
2. $u_1 = 1$, $\langle u_1, u_1 \rangle = 1$. $u_2 = x - \dfrac{\langle x, 1 \rangle}{\langle 1, 1 \rangle} \cdot 1 = x - \tfrac12$, $\langle u_2, u_2 \rangle = \int_0^1 \left(x - \tfrac12\right)^2 dx = \tfrac{1}{12}$.
3. $\langle f, u_1 \rangle = \int_0^1 x^2\,dx = \tfrac13$.
4. $\langle f, u_2 \rangle = \int_0^1 x^2\left(x - \tfrac12\right) dx = \tfrac14 - \tfrac16 = \tfrac{1}{12}$.
5. $r = \dfrac{1/3}{1} \cdot 1 + \dfrac{1/12}{1/12}\left(x - \tfrac12\right) = \tfrac13 + x - \tfrac12 = x - \tfrac16$.
6. Remainder: $f - r = x^2 - x + \tfrac16$. Check of perpendicularity: $\int_0^1 \left(x^2 - x + \tfrac16\right) dx = \tfrac13 - \tfrac12 + \tfrac16 = 0$ and $\int_0^1 \left(x^3 - x^2 + \tfrac16 x\right) dx = \tfrac14 - \tfrac13 + \tfrac{1}{12} = 0$.
7. Distance by Pythagoras: $\|f - r\|^2 = \|f\|^2 - \|r\|^2$. Here $\|f\|^2 = \int_0^1 x^4\,dx = \tfrac15$ and $\|r\|^2 = \left(\tfrac13\right)^2 \cdot 1 + 1^2 \cdot \tfrac{1}{12} = \tfrac19 + \tfrac{1}{12} = \tfrac{7}{36}$.
8. $\|f - r\|^2 = \tfrac15 - \tfrac{7}{36} = \tfrac{36 - 35}{180} = \tfrac{1}{180}$, so $\|f - r\| = \tfrac{1}{\sqrt{180}} = \tfrac{1}{6\sqrt5} \approx 0.075$.
9. Answer: the nearest polynomial is $r(x) = x - \tfrac16$, and the distance is $\tfrac{1}{6\sqrt5} \approx 0.075$. No other polynomial of degree at most $1$ has a smaller $\int_0^1 \big(x^2 - r(x)\big)^2 dx$.

### Task 3

(a) State precisely the definition of an inner product on a real vector space, and justify whether the rules $\langle x, y \rangle_1 = x_1 y_1 - x_1 y_2 - x_2 y_1 + 3 x_2 y_2$ and $\langle x, y \rangle_2 = x_1 y_1 - 2 x_1 y_2 - 2 x_2 y_1 + 3 x_2 y_2$ define an inner product on $\mathbb{R}^2$. (b) State precisely the Cauchy–Schwarz inequality, prove it, and derive the triangle inequality from it.

**Rešitev:**

1. Definition: an inner product is a map $\langle \cdot, \cdot \rangle\colon V \times V \to \mathbb{R}$ that for all $u, v, w \in V$ and $\alpha \in \mathbb{R}$ is symmetric, $\langle u, v \rangle = \langle v, u \rangle$, linear in the first factor, $\langle \alpha u + w, v \rangle = \alpha \langle u, v \rangle + \langle w, v \rangle$, and positive definite, $\langle v, v \rangle \ge 0$ with equality only for $v = 0$.
2. Both rules are symmetric (swapping $x$ and $y$ does not change them) and linear in $x$ (each term contains exactly one component of $x$ to the first power). Positive definiteness decides.
3. The first: $\langle x, x \rangle_1 = x_1^2 - 2x_1 x_2 + 3x_2^2 = (x_1 - x_2)^2 + 2x_2^2 \ge 0$. Equality requires $x_2 = 0$ and $x_1 = x_2$, so $x = 0$. The rule **is** an inner product.
4. The second: $\langle x, x \rangle_2 = x_1^2 - 4x_1 x_2 + 3x_2^2 = (x_1 - 2x_2)^2 - x_2^2$. For $x = (2, 1)$ we get $4 - 8 + 3 = -1 < 0$. The rule **is not** an inner product.
5. Cauchy–Schwarz: in an inner product space, for all $u, v$ we have $|\langle u, v \rangle| \le \|u\|\,\|v\|$; equality holds if and only if $u$ and $v$ are linearly dependent.
6. Proof: for $v = 0$ both sides are $0$. Let $v \ne 0$. For every $t \in \mathbb{R}$, by positive definiteness, $0 \le \|u - tv\|^2 = \|u\|^2 - 2t\langle u, v \rangle + t^2\|v\|^2$.
7. On the right is a quadratic polynomial in $t$ with leading coefficient $\|v\|^2 > 0$ that is nowhere negative. It therefore does not have two different real zeros, and its discriminant is $4\langle u, v \rangle^2 - 4\|u\|^2\|v\|^2 \le 0$. Hence $\langle u, v \rangle^2 \le \|u\|^2\|v\|^2$, and taking the square root gives the claim.
8. Equality: the discriminant is $0$ if and only if the polynomial has a zero $t_0$, that is, $\|u - t_0 v\| = 0$ and $u = t_0 v$.
9. Triangle inequality: $\|u + v\|^2 = \|u\|^2 + 2\langle u, v \rangle + \|v\|^2 \le \|u\|^2 + 2\|u\|\,\|v\| + \|v\|^2 = (\|u\| + \|v\|)^2$. Both sides are non-negative, so taking the square root gives $\|u + v\| \le \|u\| + \|v\|$.
10. Conclusion: the first rule is an inner product, the second is not, because it is not positive definite; the Cauchy–Schwarz inequality follows from the non-negativity of $\|u - tv\|^2$, and the triangle inequality follows from it.

## Drugače: Na sliki

Draw the vector $v$ as an arrow and a line through the origin in the direction of $u$. From the tip of $v$ drop a perpendicular to the line. This gives a right-angled triangle:

- one shorter side is the projection $p$ (the shadow on the line),
- the other shorter side is the remainder $v - p$ (the perpendicular),
- the hypotenuse is $v$.

So $\|v\|^2 = \|p\|^2 + \|v - p\|^2$, and no other vector on the line is nearer to the tip of $v$: every slanted line segment to the line is a hypotenuse and is longer than the perpendicular.

Gram–Schmidt is a sequence of such pictures. You “straighten” the second vector by cutting off its shadow on the first. From the third you cut off its shadows on the first two, and only the part that sticks out of the plane of the first two remains.

## Drugače: Korak za korakom s številkami

Gram–Schmidt for $v_1 = (1, 1, 0)$, $v_2 = (1, 0, 1)$, $v_3 = (0, 1, 1)$ in a table:

| step | what we subtract | result | $\langle u, u\rangle$ |
|---|---|---|---|
| $u_1$ | nothing | $(1, 1, 0)$ | $2$ |
| $u_2$ | $\tfrac12 u_1$ | $\left(\tfrac12, -\tfrac12, 1\right)$ | $\tfrac32$ |
| $u_3$ | $\tfrac12 u_1$ and $\tfrac13 u_2$ | $\left(-\tfrac23, \tfrac23, \tfrac23\right)$ | $\tfrac43$ |

The coefficients for $u_3$: $\dfrac{\langle v_3, u_1 \rangle}{\langle u_1, u_1 \rangle} = \dfrac{1}{2}$ and $\dfrac{\langle v_3, u_2 \rangle}{\langle u_2, u_2 \rangle} = \dfrac{1/2}{3/2} = \dfrac13$.

Check after every step: take the dot product of the new vector with all the previous ones. All the products must be $0$. At the end divide each $u_m$ by $\sqrt{\langle u_m, u_m \rangle}$.

## Drugače: Bolj natančno

**Cauchy–Schwarz.** For $v = 0$ the claim is obvious. Otherwise, for every $t \in \mathbb{R}$

$$0 \le \|u - t v\|^2 = \|u\|^2 - 2t\langle u, v\rangle + t^2 \|v\|^2 .$$

The quadratic polynomial in $t$ is non-negative, so it does not have two different real zeros, so its discriminant is $4\langle u, v \rangle^2 - 4\|u\|^2\|v\|^2 \le 0$. Equality holds if and only if $u$ and $v$ are linearly dependent.

**Triangle inequality.** $\|u + v\|^2 = \|u\|^2 + 2\langle u, v\rangle + \|v\|^2 \le \|u\|^2 + 2\|u\|\|v\| + \|v\|^2 = (\|u\| + \|v\|)^2$.

**The projection is the nearest point.** Let $p = \operatorname{proj}_W v$ and $w \in W$. Since $v - p \perp W$ and $p - w \in W$, by Pythagoras

$$\|v - w\|^2 = \|v - p\|^2 + \|p - w\|^2 \ge \|v - p\|^2,$$

with equality only for $w = p$. The projection is therefore unique and does not depend on the choice of the orthogonal basis of $W$.

**Orthogonal complement.** $W^\perp = \{v : \langle v, w \rangle = 0 \text{ for all } w \in W\}$ is a subspace. In a finite-dimensional space $V = W \oplus W^\perp$, since $v = \operatorname{proj}_W v + (v - \operatorname{proj}_W v)$. The map $P\colon v \mapsto \operatorname{proj}_W v$ is linear, it satisfies $P^2 = P$, and its eigenvalues are $1$ (on $W$) and $0$ (on $W^\perp$).

**Matrix form.** If the columns of the matrix $Q$ are an orthonormal basis of $W \subseteq \mathbb{R}^n$, the projection matrix is $Q Q^{\mathsf T}$. In matrix form, Gram–Schmidt is the factorisation $A = QR$ with an upper triangular $R$.

## Preveri se

? How is the norm determined by an inner product defined?
- $\|v\| = \langle v, v \rangle$
~ The square root is missing. For $v = (3, 4)$ you would get $25$ instead of the length $5$.
+ $\|v\| = \sqrt{\langle v, v \rangle}$
- $\|v\| = |v_1| + |v_2| + \dots + |v_n|$
~ This is also a norm on $\mathbb{R}^n$, but it does not come from an inner product; for $(3, 4)$ it gives $7$, not $5$.
> The norm is the square root of the inner product of a vector with itself; in $\mathbb{R}^n$ this is the ordinary length by Pythagoras.

? What is the projection of $v = (4, 2)$ onto the direction $u = (1, 1)$?
- $(6, 6)$
~ This is $\langle v, u \rangle u$ without the division; $u$ is not a unit vector, so we have to divide by $\langle u, u \rangle = 2$.
- $\left(\tfrac{6}{\sqrt2}, \tfrac{6}{\sqrt2}\right)$
~ Here we divided by $\|u\|$ instead of by $\|u\|^2$. The vector is too long by a factor of $\sqrt2$.
+ $(3, 3)$
> $\langle v, u \rangle = 6$, $\langle u, u \rangle = 2$, so $\operatorname{proj}_u v = 3(1, 1) = (3, 3)$. Check: $v - p = (1, -1) \perp (1, 1)$.

? The vectors $v_1, v_2$ are not orthogonal. Is $\operatorname{proj}_{v_1} b + \operatorname{proj}_{v_2} b$ the projection of $b$ onto $\operatorname{span}\{v_1, v_2\}$?
- Yes, the projection onto a subspace is always the sum of the projections onto the basis vectors.
~ This holds only for an orthogonal basis. With a slanted basis the shadows overlap and you count part of $b$ twice.
+ No, first we have to obtain an orthogonal basis with Gram–Schmidt.
- Yes, but only if $v_1$ and $v_2$ are unit vectors.
~ Being unit vectors is not enough; perpendicularity is the key. For unit vectors that are not perpendicular the sum is still not the projection.
> The formula $\sum \frac{\langle b, u_j \rangle}{\langle u_j, u_j \rangle} u_j$ requires $\langle u_i, u_j \rangle = 0$ for $i \ne j$; otherwise the remainder is not perpendicular to the subspace.

? Gram–Schmidt for $v_1 = (1, 0, 1)$, $v_2 = (2, 1, 0)$: what is $u_2$?
- $(0, 1, -2)$
~ Here $\langle v_2, v_1 \rangle v_1 = 2v_1$ was subtracted without dividing by $\langle v_1, v_1 \rangle = 2$. Check: $\langle (0{,}1,-2), v_1 \rangle = -2 \ne 0$.
+ $(1, 1, -1)$
- $(2, 1, 0)$
~ $v_2$ would stay unchanged only if it were already perpendicular to $v_1$, but $\langle v_2, v_1 \rangle = 2$.
> $\langle v_2, v_1 \rangle = 2$, $\langle v_1, v_1 \rangle = 2$, so $u_2 = (2, 1, 0) - (1, 0, 1) = (1, 1, -1)$; indeed $\langle u_2, v_1 \rangle = 0$.

? Why is the orthogonal projection $p$ of the vector $v$ onto $W$ the point of the subspace nearest to $v$?
- Because $p$ is the shortest of all the vectors in $W$.
~ The shortest vector in $W$ is the zero vector. What counts is the distance to $v$, not the length of $p$.
- Because $p$ has the same norm as $v$.
~ The projection is in general shorter than $v$: $\|p\|^2 = \|v\|^2 - \|v - p\|^2$.
+ Because $v - p$ is perpendicular to $W$, so by Pythagoras $\|v - w\|^2 = \|v - p\|^2 + \|p - w\|^2$ for every $w \in W$.
> The second term is non-negative and equal to $0$ only for $w = p$, so $p$ is the only nearest point.

:::simboli
x, y | vectors in ℝⁿ | | | in ⟨p, q⟩, x is the variable of the polynomials
x_1, x_2, x_n | components of the vector x
y_1, y_2, y_n | components of the vector y
p, q | polynomials in the inner product ⟨p, q⟩ | | | in Examples 2 and 3 and in the proof of the nearest point, p is the projection of the vector
d | the differential sign (dx) in the integral
u, v | vectors of the inner product space
w | any vector of the subspace W
\varphi | angle between the vectors u and v | \cos \varphi = \frac{\langle u, v \rangle}{\lVert u \rVert \, \lVert v \rVert} | | φ ∈ [0, π]
W | subspace with the orthogonal basis u₁, …, uₖ
u_1, u_2, u_j, u_m | orthogonal vectors (basis of the subspace W) | u_m = v_m - \sum_{j<m} \operatorname{proj}_{u_j} v_m | | in the Gram–Schmidt process u₁ = v₁
v_1, v_2 | vectors of the initial basis of the subspace W
e_m | normalised vector of the orthonormal basis | e_m = \frac{u_m}{\lVert u_m \rVert}
j | index of a term in the sum
k | dimension of the subspace W (the number of basis vectors)
t | real parameter in the proof of the Cauchy–Schwarz inequality
b | given point that we project onto W
:::
