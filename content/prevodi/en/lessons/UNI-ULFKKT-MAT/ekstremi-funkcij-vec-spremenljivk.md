---
izvirnik: 1b40def1e3ea
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the beginning of the 19th century, astronomers lost the newly discovered body Ceres when it disappeared in the glare of the Sun. From a handful of observations Carl Friedrich Gauss calculated its orbit, looking for the parameters for which the sum of the squares of the deviations from the measurements is smallest; Ceres was then found close to the predicted position. He was looking for the minimum of a function of **several** variables, not one. Shortly before that, Joseph-Louis Lagrange had solved a related problem in mechanics: how to find an extremum when the variables cannot be changed freely because they are tied by a condition. The same calculation is done today by an equaliser in a music studio, which looks for the levels of the frequency bands with the smallest deviation from the desired sound.

The method for one variable (derivative equal to zero, then the second derivative) carries over to functions $f(x, y)$ and $f(x_1, \dots, x_n)$:

- we find the **stationary points** by setting the gradient to zero,
- we determine the nature of a stationary point with the **Hessian matrix** of second derivatives,
- we look for extrema under an additional condition (**constrained extrema**) with **Lagrange's method**.

You need partial derivatives, solving systems of equations and $2 \times 2$ determinants.

## Razlaga

The graph of a function $z = f(x, y)$ is a surface above the $xy$-plane, similar to a landscape with valleys, peaks and passes. There are three shapes around a point where the “ground is level”:

| shape | how the surface goes from the point | level curves around the point | example at $(0, 0)$ |
|---|---|---|---|
| hollow (minimum) | up in all directions | closed, similar to ellipses | $x^2 + y^2$ |
| peak (maximum) | down in all directions | closed, similar to ellipses | $-x^2 - y^2$ |
| pass (saddle) | up in some directions, down in others | hyperbolas, a cross X through the point | $x^2 - y^2$ |

Level ground is described by the gradient, and the curvature around the point by the second derivatives; below we write this in symbols.

**1. Local and global extrema.** Let $f$ be defined on the set $D \subseteq \mathbb{R}^2$ and let $T_0 = (x_0, y_0) \in D$. The function $f$ has a **local minimum** at $T_0$ if there exists a neighbourhood $U$ of the point $T_0$ such that $f(x, y) \ge f(x_0, y_0)$ for all $(x, y) \in U \cap D$; if the strict inequality holds for $(x, y) \neq T_0$, the minimum is **strict**. We define a **local maximum** similarly with $\le$. The **global** (absolute) minimum on the set $D$ is the least value of $f$ on the whole of $D$.

**2. Stationary points.** **Theorem (necessary condition).** Let $f$ have a local extremum at an interior point $T_0$ of the set $D$ and let both partial derivatives exist at $T_0$. Then the **gradient is zero** there:

$$\nabla f(x_0, y_0) = \big(f_x(x_0, y_0),\ f_y(x_0, y_0)\big) = (0, 0).$$

The reason: if we freeze $y$ at $y_0$, the function of one variable $x \mapsto f(x, y_0)$ has an extremum at $x_0$, so its derivative is $f_x(x_0, y_0) = 0$. The same holds for $y$. Points with zero gradient are called **stationary** (critical) points. We find them by solving the system

$$f_x(x, y) = 0, \qquad f_y(x, y) = 0.$$

The condition is **necessary but not sufficient**: a stationary point can be a minimum, a maximum or a **saddle**. An example of a saddle is $f(x, y) = x^2 - y^2$ at $(0, 0)$: in the direction of the $x$-axis the function increases, in the direction of the $y$-axis it decreases. The graph looks like a horse's saddle or a mountain pass.

:::premisli
Does the function $f(x, y) = xy$ have an extremum at the origin?
---
No, the origin is a saddle. The gradient $(y, x)$ is indeed zero there, but on the line $y = x$ we have $f = x^2 \ge 0$ and on the line $y = -x$ we have $f = -x^2 \le 0$, so near the origin $f$ takes both signs.
:::

**3. The Hessian matrix.** The second partial derivatives form the **Hessian matrix**

$$H(x, y) = \begin{bmatrix} f_{xx} & f_{xy} \\ f_{yx} & f_{yy} \end{bmatrix}.$$

If the mixed derivatives are continuous in a neighbourhood of the point, then $f_{xy} = f_{yx}$ by Schwarz's theorem, so $H$ is symmetric. Its determinant is $\det H = f_{xx} f_{yy} - f_{xy}^2$.

**4. The sufficient condition (second-derivative test).** Let $f$ have continuous second partial derivatives in a neighbourhood of the stationary point $T_0$ and let $A = f_{xx}(T_0)$, $B = f_{xy}(T_0)$, $C = f_{yy}(T_0)$ and $D = AC - B^2$.

| $D = \det H$ | $A = f_{xx}$ | nature of the point |
|---|---|---|
| $D > 0$ | $A > 0$ | local minimum |
| $D > 0$ | $A < 0$ | local maximum |
| $D < 0$ | any | saddle (no extremum) |
| $D = 0$ | any | the test is inconclusive |

When $D > 0$, $A$ and $C$ have the same sign, so instead of $A$ we can also look at $C$. When $D = 0$ we must investigate the function in some other way, for example by looking at its values along lines through the point.

The idea of the test: near a stationary point the function is, by Taylor's formula, approximately quadratic,
$$f(x_0 + h, y_0 + k) \approx f(x_0, y_0) + \tfrac{1}{2}\left(Ah^2 + 2Bhk + Ck^2\right).$$
If the quadratic form is positive for all $(h, k) \neq (0, 0)$, the point is a minimum; if it is negative, a maximum; if it takes both signs, a saddle. For $A \neq 0$ we complete the square:
$$Ah^2 + 2Bhk + Ck^2 = A\left(h + \tfrac{B}{A}k\right)^2 + \tfrac{AC - B^2}{A}\,k^2.$$
When $D > 0$, both terms have the sign of the number $A$ and are not both zero at once, so the form is positive for $A > 0$ and negative for $A < 0$. When $D < 0$, $k = 0$, $h \neq 0$ gives the sign of $A$, while the choice $h = -\frac{B}{A}k$, $k \neq 0$ gives the opposite sign, so the point is a saddle. (When $A = 0$ and $D < 0$, we have $B \neq 0$, and the form $2Bhk + Ck^2$ also takes both signs.)

**5. Several variables.** For $f(x_1, \dots, x_n)$ a stationary point is a solution of the system $\frac{\partial f}{\partial x_i} = 0$, $i = 1, \dots, n$, and the Hessian matrix is $n \times n$ with elements $\frac{\partial^2 f}{\partial x_i \partial x_j}$. If $H$ is **positive definite** at the stationary point (all eigenvalues positive), there is a local minimum there; if it is **negative definite**, a maximum; if it has eigenvalues of both signs, a saddle. We check positive definiteness with **Sylvester's criterion**: all the leading principal minors $\Delta_1 = f_{x_1x_1}$, $\Delta_2$, …, $\Delta_n = \det H$ are positive. For negative definiteness the signs must alternate: $\Delta_1 < 0$, $\Delta_2 > 0$, $\Delta_3 < 0$, …

**6. Constrained extrema and Lagrange's method.** Often the variables are not free but are tied by a condition $g(x, y) = 0$: a box must have a given volume, the sum of the fractions must be $1$, a point must lie on a curve. We look for the extrema of $f$ only among the points that satisfy the condition.

If one variable can be expressed from the condition, we substitute it into $f$ and get a problem with fewer variables. **Lagrange's method** is more general. We form the **Lagrange function**

$$L(x, y, \lambda) = f(x, y) - \lambda\, g(x, y)$$

and find its stationary points:

$$f_x = \lambda g_x, \qquad f_y = \lambda g_y, \qquad g(x, y) = 0.$$

The number $\lambda$ is the **Lagrange multiplier**. Geometric meaning: at a point of constrained extremum the gradients $\nabla f$ and $\nabla g$ are **parallel**, $\nabla f = \lambda \nabla g$. There, the level curve of the function $f$ only touches the curve $g = 0$. If it crossed it, we could move along the curve to a greater or smaller value of $f$.

:::premisli
Why do we not require $\nabla f = 0$ for a constrained extremum?
---
Because we may move only along the curve $g = 0$. It is enough that $f$ does not change in the direction of the tangent, that is, that $\nabla f$ is perpendicular to the tangent and therefore parallel to $\nabla g$. The function $f = x + y$ has $\nabla f = (1, 1) \neq 0$ everywhere, and yet it reaches a greatest value on a circle.
:::

**Theorem (Lagrange).** Let $f$ and $g$ be continuously differentiable in a neighbourhood of the point $T_0$, let $g(T_0) = 0$ and $\nabla g(T_0) \neq 0$. If $f$ has a local extremum at $T_0$ on the set $\{g = 0\}$, there exists $\lambda \in \mathbb{R}$ such that $\nabla f(T_0) = \lambda \nabla g(T_0)$.

*Proof (sketch).* Since $\nabla g(T_0) \neq 0$, by the implicit function theorem the curve $g = 0$ is smooth near $T_0$: it has a parametrisation $r(t)$ with $r(0) = T_0$ and $r'(0) \neq 0$. The function $\varphi(t) = f(r(t))$ has an extremum at $t = 0$, so $\varphi'(0) = \nabla f(T_0) \cdot r'(0) = 0$. Differentiating $g(r(t)) = 0$, we also get $\nabla g(T_0) \cdot r'(0) = 0$. In the plane, both gradients are perpendicular to the same non-zero vector $r'(0)$, so they are parallel, and since $\nabla g(T_0) \neq 0$, we have $\nabla f(T_0) = \lambda \nabla g(T_0)$.

We must therefore examine separately the points where $\nabla g = 0$. With several variables and several conditions $g_1 = 0, \dots, g_m = 0$ we introduce one multiplier for each condition: $\nabla f = \lambda_1 \nabla g_1 + \dots + \lambda_m \nabla g_m$.

**7. Global extrema on a closed bounded set.** **Weierstrass's theorem:** let $D \subset \mathbb{R}^n$ be closed and bounded, and $f$ continuous on $D$; then $f$ attains its greatest and its least value on $D$. We find them like this: (1) the stationary points in the interior of $D$, (2) the constrained extrema on the boundary of $D$ (with Lagrange's method or a parametrisation of the boundary), (3) the corners of the boundary, if there are any, (4) the points in the interior and on the boundary where some partial derivative does not exist. From all the values obtained we choose the greatest and the least. We do not need the Hessian matrix here.

## Rešeni primeri

### Example 1 (easier)

Find the stationary points of the function $f(x, y) = x^2 + y^2 - 4x + 6y + 1$ and determine their nature.

**Podatki:** $f(x, y) = x^2 + y^2 - 4x + 6y + 1$, defined on $\mathbb{R}^2$
**Iščemo:** the stationary points, their nature and the value of the function at them

:::formula
Stationary point: $f_x = 0$, $f_y = 0$. Test: $D = f_{xx} f_{yy} - f_{xy}^2$; $D > 0$ and $f_{xx} > 0$ means a local minimum.
:::

**Rešitev:**

1. Partial derivatives: $f_x = 2x - 4$, $f_y = 2y + 6$.
2. The system $2x - 4 = 0$, $2y + 6 = 0$ has the solution $x = 2$, $y = -3$. The only stationary point is $T(2, -3)$.
3. Second derivatives: $f_{xx} = 2$, $f_{yy} = 2$, $f_{xy} = 0$, so $D = 2 \cdot 2 - 0^2 = 4 > 0$ and $f_{xx} > 0$, and there is a local minimum at $T$.
4. Value: $f(2, -3) = 4 + 9 - 8 - 18 + 1 = -12$.
5. Check by completing the square: $f = (x - 2)^2 + (y + 3)^2 - 12 \ge -12$. The minimum is even global.
6. Answer: the function has a minimum at the point $(2, -3)$ with the value $-12$.

### Example 2

Find and classify the stationary points of the function $f(x, y) = x^3 + y^3 - 3xy$.

**Podatki:** $f(x, y) = x^3 + y^3 - 3xy$, defined on $\mathbb{R}^2$
**Iščemo:** all stationary points and their nature

:::formula
$\nabla f = 0$; $H = \begin{bmatrix} f_{xx} & f_{xy} \\ f_{xy} & f_{yy} \end{bmatrix}$, $D = \det H$. $D < 0$: saddle; $D > 0$, $f_{xx} > 0$: minimum; $D > 0$, $f_{xx} < 0$: maximum.
:::

**Rešitev:**

1. Partial derivatives: $f_x = 3x^2 - 3y$, $f_y = 3y^2 - 3x$.
2. From $f_x = 0$ it follows that $y = x^2$. We substitute into $f_y = 0$: $x^4 - x = 0$, so $x(x^3 - 1) = 0$, which gives $x = 0$ or $x = 1$ (real solutions).
3. The stationary points are $T_1(0, 0)$ and $T_2(1, 1)$.
4. Second derivatives: $f_{xx} = 6x$, $f_{yy} = 6y$, $f_{xy} = -3$, so $D = 36xy - 9$.
5. At $T_1$: $D = -9 < 0$, so $T_1$ is a saddle.
6. At $T_2$: $D = 36 - 9 = 27 > 0$ and $f_{xx} = 6 > 0$, so there is a local minimum at $T_2$ with the value $f(1, 1) = 1 + 1 - 3 = -1$.
7. The minimum is not global: $f(x, 0) = x^3$ tends to $-\infty$ as $x \to -\infty$.
8. Answer: $(0, 0)$ is a saddle, and at $(1, 1)$ the function has the local minimum $-1$; there is no global extremum.

### Example 3 (harder)

We want to make a rectangular box without a lid with a volume of $32\,\mathrm{dm^3}$. What should its dimensions be so that we use as little material as possible? Also determine the Lagrange multiplier and use it to estimate by how much the minimum surface area increases if we increase the volume to $33\,\mathrm{dm^3}$.

**Podatki:** volume $V = xyz = 32\,\mathrm{dm^3}$, box without a lid (a base and four sides), length $x$, width $y$, height $z$, all positive
**Iščemo:** the dimensions $x$, $y$, $z$ for which the surface area $S$ is smallest, this surface area, the multiplier $\lambda$ and the change $\Delta S$

:::formula
$S = xy + 2xz + 2yz$, condition $g = xyz - V = 0$. Lagrange: $\nabla S = \lambda \nabla g$, $g = 0$. Meaning of the multiplier: $\frac{dS_{\min}}{dV} = \lambda$.
:::

**Rešitev:**

1. Surface area: base $xy$, front and back $2xz$, left and right sides $2yz$, so $S = xy + 2xz + 2yz$.
2. Gradients: $\nabla S = (y + 2z,\ x + 2z,\ 2x + 2y)$, $\nabla g = (yz,\ xz,\ xy)$.
3. Lagrange's equations: $y + 2z = \lambda yz$, $x + 2z = \lambda xz$, $2x + 2y = \lambda xy$.
4. Multiply the first equation by $x$ and the second by $y$: $xy + 2xz = \lambda xyz = xy + 2yz$, so $2xz = 2yz$ and $x = y$.
5. Multiply the second equation by $y$ and the third by $z$: $xy + 2yz = \lambda xyz = 2xz + 2yz$, so $xy = 2xz$ and $y = 2z$. Therefore $x = y = 2z$.
6. Substitute into the condition: $2z \cdot 2z \cdot z = 4z^3 = 32$, $z^3 = 8$, $z = 2\,\mathrm{dm}$, $x = y = 4\,\mathrm{dm}$.
7. Surface area: $S = 4 \cdot 4 + 2 \cdot 4 \cdot 2 + 2 \cdot 4 \cdot 2 = 16 + 16 + 16 = 48\,\mathrm{dm^2}$.
8. This really is a minimum: as any of the dimensions tends to $0$ or $\infty$, $S$ tends to $\infty$, so the continuous function attains a least value on the constraint surface, and the only candidate is the point we found. For comparison: a cube with edge $\sqrt[3]{32} \approx 3.175\,\mathrm{dm}$ would use $5 \cdot 3.175^2 \approx 50.4\,\mathrm{dm^2}$.
9. The multiplier from the first equation: $4 + 2 \cdot 2 = \lambda \cdot 4 \cdot 2$, so $\lambda = 1\,\mathrm{dm^{-1}}$.
10. Let us check its meaning: for any $V$ we have $x = y = 2z$ and $4z^3 = V$, so $S_{\min} = 12z^2 = 12\left(\frac{V}{4}\right)^{2/3}$ and $\frac{dS_{\min}}{dV} = \frac{2}{z}$, which at $z = 2\,\mathrm{dm}$ is exactly $1\,\mathrm{dm^{-1}} = \lambda$.
11. Estimate: $\Delta S \approx \lambda\, \Delta V = 1\,\mathrm{dm^{-1}} \cdot 1\,\mathrm{dm^3} = 1\,\mathrm{dm^2}$. Exactly: $12 \cdot 8.25^{2/3} \approx 48.995\,\mathrm{dm^2}$, so $\Delta S = 0.995\,\mathrm{dm^2}$.
12. Answer: the box should have a base of $4\,\mathrm{dm} \times 4\,\mathrm{dm}$ and a height of $2\,\mathrm{dm}$; we use $48\,\mathrm{dm^2}$ of material. The multiplier is $\lambda = 1\,\mathrm{dm^{-1}}$, so an additional $\mathrm{dm^3}$ of volume requires about $1\,\mathrm{dm^2}$ more material.

### Example 4: your turn

A sound engineer in a studio is adjusting an equaliser: $x$ is the gain of the low tones, $y$ the gain of the high tones (both in $\mathrm{dB}$). The deviation of the recording from the desired sound is described by the model $N(x, y) = 2x^2 + 2xy + y^2 - 4x - 6y + 20$. For which settings is the deviation smallest, and how large is it?

**Podatki:** $N(x, y) = 2x^2 + 2xy + y^2 - 4x - 6y + 20$, $x$ and $y$ in $\mathrm{dB}$
**Iščemo:** the stationary point, its nature and the value of $N$ at it

:::formula
$N_x = 0$, $N_y = 0$; $D = N_{xx} N_{yy} - N_{xy}^2$, for $D > 0$ and $N_{xx} > 0$ it is a minimum.
:::

**Rešitev:**

1. Partial derivatives: $N_x = 4x + 2y - 4$, $N_y = 2x + 2y - 6$.
2. We subtract the equations $N_x = 0$ and $N_y = 0$ to eliminate $y$: $2x + 2 = 0$, so $x = -1$, and from $N_y = 0$ also $y = 4$.
3. Second derivatives: $N_{xx} = 4$, $N_{yy} = 2$, $N_{xy} = 2$.
4. Calculate $D$, and determine the nature of the point $(-1, 4)$ and the value of $N$ at it.

:::premisli
Is $(-1, 4)$ a minimum, a maximum or a saddle, and how large is the deviation there?
---
$D = 4 \cdot 2 - 2^2 = 4 > 0$ and $N_{xx} = 4 > 0$, so there is a minimum at $(-1, 4)$. The value is $N(-1, 4) = 2 - 8 + 16 + 4 - 24 + 20 = 10$: the low tones must be lowered by $1\,\mathrm{dB}$ and the high tones raised by $4\,\mathrm{dB}$.
:::

## Pogoste napake

- **Every stationary point is an extremum.** Zero gradient is only a necessary condition. For $f = x^2 - y^2$, $(0, 0)$ is stationary but is a saddle. Always check the nature of the point.
- **Wrong expression for the determinant.** The correct one is $D = f_{xx} f_{yy} - f_{xy}^2$, not $f_{xx} f_{yy} + f_{xy}^2$ and not $f_{xx} f_{yy} - f_{xy}$.
- **Conclusion when $D = 0$.** When $D = 0$, a student writes “no extremum”. The test is then inconclusive: $f = x^4 + y^4$ has a minimum at the origin, $f = x^4 - y^4$ a saddle, and both have $D = 0$.
- **Lost solutions of the system.** In $x(x^3 - 1) = 0$ a student divides by $x$ and loses $x = 0$. Solve the system by factorising, not by dividing by a variable.
- **A local minimum declared to be global.** In Example 2 the local minimum is $-1$, but the function takes arbitrarily small values. A global extremum needs an additional justification.
- **The Hessian test for constrained extrema.** The Hessian matrix of the function $f$ at a point of constrained extremum does not tell us its nature, because we may move only along the curve of the condition. Use the behaviour at the boundary, a comparison of values or the bordered Hessian matrix.
- **Forgotten condition in the Lagrange system.** The equations $\nabla f = \lambda \nabla g$ alone are not enough; without $g = 0$ there are more unknowns than equations.

## Povzetek

- Stationary point: $\nabla f = 0$. If both partial derivatives exist at an interior point with an extremum, that point is stationary; the converse is not true (saddle).
- Hessian matrix $H = \begin{bmatrix} f_{xx} & f_{xy} \\ f_{xy} & f_{yy} \end{bmatrix}$, $D = f_{xx}f_{yy} - f_{xy}^2$.
- $D > 0$, $f_{xx} > 0$: minimum; $D > 0$, $f_{xx} < 0$: maximum; $D < 0$: saddle; $D = 0$: the test is inconclusive.
- With $n$ variables: a positive (negative) definite $H$ means a minimum (maximum); Sylvester's criterion.
- Constrained extrema: $L = f - \lambda g$, system $\nabla f = \lambda \nabla g$, $g = 0$; the gradients are parallel.
- Global extrema on a closed bounded set: interior stationary points, boundary, corners and points without a partial derivative, then a comparison of values.

## Za izpit

You must be able to state:

- the definition of a local (strict) and a global extremum and of a stationary point;
- the necessary condition for a local extremum at an interior point with its proof, and why it is not sufficient;
- the second-derivative test with all its conditions and its justification by completing the square; Sylvester's criterion for $n$ variables;
- Lagrange's theorem with the condition $\nabla g \neq 0$, a sketch of the proof and the geometric meaning;
- Weierstrass's theorem and the method for global extrema on a closed bounded set.

### Task 1

Find the greatest and the least value of the function $f(x, y) = x^2 + 2y^2 - x$ on the disc $D = \{(x, y) : x^2 + y^2 \le 4\}$.

**Rešitev:**

1. $D$ is closed and bounded and $f$ is continuous, so by Weierstrass's theorem both values exist.
2. Interior: $f_x = 2x - 1 = 0$, $f_y = 4y = 0$ gives $T_1\left(\frac{1}{2}, 0\right)$, which lies in $D$; $f(T_1) = \frac{1}{4} - \frac{1}{2} = -\frac{1}{4}$.
3. The boundary $g = x^2 + y^2 - 4 = 0$, where $\nabla g = (2x, 2y) \neq 0$: Lagrange's equations $2x - 1 = 2\lambda x$, $4y = 2\lambda y$, $x^2 + y^2 = 4$.
4. From the second equation $y(4 - 2\lambda) = 0$, so $y = 0$ or $\lambda = 2$.
5. For $y = 0$ we have $x = \pm 2$: $f(2, 0) = 4 - 2 = 2$ and $f(-2, 0) = 4 + 2 = 6$.
6. For $\lambda = 2$: $2x - 1 = 4x$, $x = -\frac{1}{2}$, $y^2 = 4 - \frac{1}{4} = \frac{15}{4}$, $y = \pm\frac{\sqrt{15}}{2}$; $f = \frac{1}{4} + 2 \cdot \frac{15}{4} + \frac{1}{2} = \frac{33}{4}$.
7. Compare the candidates $-\frac{1}{4}$, $2$, $6$, $\frac{33}{4}$.
8. Answer: the least value is $-\frac{1}{4}$ at $\left(\frac{1}{2}, 0\right)$, the greatest is $\frac{33}{4} = 8.25$ at the points $\left(-\frac{1}{2}, \pm\frac{\sqrt{15}}{2}\right)$.

### Task 2

State precisely the sufficient condition for a local extremum of a function of two variables and justify it. Then find and classify the stationary points of the function $f(x, y) = x^4 + y^4 - 4xy$ and justify whether the minima found are global.

**Rešitev:**

1. Theorem: let $f$ have continuous second partial derivatives in a neighbourhood of the stationary point $T_0$, $A = f_{xx}(T_0)$, $B = f_{xy}(T_0)$, $C = f_{yy}(T_0)$, $D = AC - B^2$. For $D > 0$, $A > 0$ there is a strict local minimum at $T_0$, for $D > 0$, $A < 0$ a strict local maximum, for $D < 0$ a saddle; for $D = 0$ the test is inconclusive.
2. Justification: by Taylor's formula $f(T_0 + (h, k)) - f(T_0) = \frac{1}{2}(Ah^2 + 2Bhk + Ck^2) + R$, since $\nabla f(T_0) = 0$; the remainder $R$ tends to $0$ faster than $h^2 + k^2$. For $A \neq 0$ we have $Ah^2 + 2Bhk + Ck^2 = A\left(h + \frac{B}{A}k\right)^2 + \frac{D}{A}k^2$: when $D > 0$, the form has the sign of $A$ for $(h, k) \neq (0, 0)$ and dominates the remainder for small $(h, k)$; when $D < 0$, the choices $k = 0$, $h \neq 0$ and $h = -\frac{B}{A}k$, $k \neq 0$ give opposite signs, so the point is a saddle.
3. Derivatives: $f_x = 4x^3 - 4y$, $f_y = 4y^3 - 4x$. From $f_x = 0$ we get $y = x^3$, and we substitute: $x^9 - x = x(x^8 - 1) = 0$, so $x \in \{0, 1, -1\}$.
4. Stationary points: $(0, 0)$, $(1, 1)$, $(-1, -1)$.
5. $f_{xx} = 12x^2$, $f_{yy} = 12y^2$, $f_{xy} = -4$, $D = 144x^2y^2 - 16$.
6. At $(0, 0)$: $D = -16 < 0$, a saddle. At $(1, 1)$ and $(-1, -1)$: $D = 128 > 0$, $f_{xx} = 12 > 0$, a local minimum with the value $1 + 1 - 4 = -2$.
7. Globality: since $4xy \le 2(x^2 + y^2)$, we have $f \ge x^4 - 2x^2 + y^4 - 2y^2 = (x^2 - 1)^2 + (y^2 - 1)^2 - 2 \ge -2$.
8. Answer: $(0, 0)$ is a saddle, and at $(1, 1)$ and $(-1, -1)$ $f$ has the minimum $-2$, which is also global.

## Drugače: Na sliki

The graph of $z = f(x, y)$ is like a **landscape**. A saddle is a pass: it is the lowest point on the ridge between two peaks and the highest point on the way from valley to valley. On a **contour map** there are closed curves, similar to ellipses, around a minimum and a maximum, and curves similar to hyperbolas around a saddle; the level curve through the saddle crosses itself in the shape of the letter X.

Let us also draw a path $g(x, y) = 0$. The highest point on it is where the path **only touches** one of the level curves and does not cross it: there $\nabla f$ and $\nabla g$ are perpendicular to the path, so they are parallel, $\nabla f = \lambda \nabla g$.

## Drugače: Uporaba v stroki

**Calibration line.** Through the measurements $(x_i, y_i)$, e.g. the absorbances of standards of known concentration, we look for the line $y = kx + n$ with the smallest sum of squared deviations $F(k, n) = \sum_i (y_i - kx_i - n)^2$. The conditions $F_k = 0$, $F_n = 0$ are the linear **normal equations**. The Hessian matrix $2\begin{bmatrix} \sum x_i^2 & \sum x_i \\ \sum x_i & m \end{bmatrix}$ ($m$ measurements) is positive definite if the $x_i$ are not all equal: the solution is a minimum.

**Process optimisation.** In response surface methodology we fit a quadratic polynomial to the yield measured at planned combinations of temperature and pressure. Its stationary point is a candidate for the optimum; the Hessian matrix distinguishes a maximum from a saddle.

**Potential energy surface.** The energy of a molecule is a function of the coordinates of the nuclei. Geometry optimisation looks for points with zero gradient: a stable structure has a positive definite Hessian matrix, and the transition state of a reaction has exactly one negative eigenvalue (an imaginary frequency).

**Chemical equilibrium.** The equilibrium composition at given $T$ and $p$ minimises the Gibbs free energy under the constraints of conservation of atoms; each element gets its own Lagrange multiplier.

## Drugače: Korak za korakom s številkami

Determine the extrema of the function $f(x, y) = 2x^2 + y^2 - 2xy - 4x + 1$.

1. **First derivatives:** $f_x = 4x - 2y - 4$, $f_y = 2y - 2x$.
2. **System:** from $f_y = 0$ it follows that $y = x$; we substitute into $f_x = 0$: $4x - 2x - 4 = 0$, $x = 2$, so $y = 2$.
3. **Stationary point:** $T(2, 2)$.
4. **Second derivatives:** $f_{xx} = 4$, $f_{yy} = 2$, $f_{xy} = -2$.
5. **Determinant:** $D = 4 \cdot 2 - (-2)^2 = 8 - 4 = 4 > 0$, $f_{xx} = 4 > 0$, so a minimum.
6. **Value:** $f(2, 2) = 8 + 4 - 8 - 8 + 1 = -3$.
7. **Preizkus:** $f(3, 2) = 18 + 4 - 12 - 12 + 1 = -1$ and $f(2, 3) = 8 + 9 - 12 - 8 + 1 = -2$ are greater than $-3$.

## Drugače: Bolj natančno

**Necessary condition.** Let $f$ have a local extremum at an interior point $a \in D \subseteq \mathbb{R}^n$ and let it be differentiable at $a$. For every vector $h$ the function $\varphi(t) = f(a + th)$ has a local extremum at $t = 0$, so $\varphi'(0) = \nabla f(a) \cdot h = 0$. Since this holds for all $h$, we have $\nabla f(a) = 0$.

**Sufficient condition.** Let $f$ have continuous second partial derivatives in a neighbourhood of the stationary point $a$. By Taylor's formula
$$f(a + h) = f(a) + \tfrac{1}{2}\, h^{\mathsf T} H(a)\, h + o(\|h\|^2).$$
If $H(a)$ is positive definite, its smallest eigenvalue is $m > 0$ and $h^{\mathsf T} H h \ge m\|h\|^2$. For sufficiently small $\|h\|$ the remainder is smaller in absolute value than $\frac{m}{4}\|h\|^2$, so $f(a + h) - f(a) \ge \frac{m}{4}\|h\|^2 > 0$ for $h \neq 0$: there is a strict local minimum at $a$. If $H(a)$ has eigenvalues of both signs, then along the corresponding eigenvectors $f$ increases in one case and decreases in the other, so $a$ is a saddle.

**When $\nabla g = 0$.** The condition $\nabla g(a) \neq 0$ in Lagrange's theorem is essential: for $f = x$ and $g = y^2 - x^3$ the minimum is at $(0, 0)$, where $\nabla g = 0$; the Lagrange system does not find it.

**The nature of a constrained extremum.** It is decided by the sign of the form $h^{\mathsf T} H_L h$ ($H_L$ is the Hessian matrix of the Lagrange function with respect to $x$ and $y$) on tangent vectors with $\nabla g \cdot h = 0$: the test with the **bordered Hessian matrix**.

## Preveri se

? Which is the stationary point of the function $f(x, y) = x^2 + xy + y^2 - 3x$?
- $(1, 1)$
~ This point satisfies only the equation $f_x = 0$; also check $f_y = x + 2y$, which is not zero here.
+ $(2, -1)$
- $(-2, 1)$
~ The signs are swapped; substitute into $f_x = 2x + y - 3$ and you get $-6$, not $0$.
- $\left(\frac{3}{2}, 0\right)$
~ You get this if you leave out the term $xy$ when differentiating; its derivatives with respect to $x$ and $y$ are $y$ and $x$, not $0$.
> $f_x = 2x + y - 3 = 0$ and $f_y = x + 2y = 0$. From the second, $x = -2y$, and we substitute: $-4y + y = 3$, $y = -1$, $x = 2$.

? At a stationary point $f_{xx} = 2$, $f_{yy} = -8$ and $f_{xy} = 1$. What is this point?
- a local minimum
~ You looked only at $f_{xx} > 0$; the sign of $f_{xx}$ decides only when $D > 0$.
- a local maximum
~ You looked only at $f_{yy} < 0$; when $f_{xx}$ and $f_{yy}$ have different signs, $D$ is negative.
+ a saddle
- the test is inconclusive
~ That is true only when $D = 0$, but here $D$ is not zero.
> $D = 2 \cdot (-8) - 1^2 = -17 < 0$, so the point is a saddle.

? At a stationary point a function has $D = f_{xx} f_{yy} - f_{xy}^2 = 0$. What can we conclude with certainty?
- there is no extremum at the point
~ When $D = 0$, an extremum can exist: $x^4 + y^4$ has a minimum at the origin.
- there is a saddle at the point
~ Only $D < 0$ reliably predicts a saddle; when $D = 0$ there can also be an extremum.
+ the second-derivative test is inconclusive, and further investigation is needed
- there is a minimum at the point if $f_{xx} > 0$
~ This rule holds only when $D > 0$; $x^2 + y^3$ has $D = 0$ and $f_{xx} = 2$ at the origin, but there is no minimum.
> When $D = 0$, the point can be a minimum ($x^4 + y^4$), a maximum ($-x^4 - y^4$) or a saddle ($x^4 - y^4$).

? What is the greatest value of $f(x, y) = x + y$ under the condition $x^2 + y^2 = 2$?
- $\sqrt{2}$
~ This is the radius of the circle, or the value $f(\sqrt{2}, 0)$; at this point the gradients are not parallel.
+ $2$
- $4$
~ This is the greatest value of $(x + y)^2$, not of $x + y$; you forgot to take the square root.
- $1$
~ This is the coordinate $x = 1$ of the maximum point, not the value $f(1, 1)$.
> Lagrange: $1 = 2\lambda x$, $1 = 2\lambda y$, so $x = y$; from $2x^2 = 2$ it follows that $x = \pm 1$. At $(1, 1)$ there is the greatest value $2$, at $(-1, -1)$ the least value $-2$.

? Why are the gradients $\nabla f$ and $\nabla g$ parallel at a point of constrained extremum?
- Because $\nabla f = 0$ at every extremum.
~ That is true for free extrema in the interior; for a constrained one $\nabla f$ is usually non-zero, e.g. $(1, 1)$ for $f = x + y$.
+ Because otherwise $\nabla f$ would have a component along the curve $g = 0$, and we could move along it to a greater or smaller value.
- Because the Lagrange multiplier is always $\lambda = 1$.
~ The multiplier can be any number and we get it only from the system; the gradients are not parallel because of its value.
> On the curve we move only in the direction of the tangent, which is perpendicular to $\nabla g$. If $f$ may neither increase nor decrease in this direction, $\nabla f$ is also perpendicular to the tangent, so $\nabla f = \lambda \nabla g$.

:::simboli
f | function of two or more variables | |
x, y | independent variables | | | for the box, length and width
z | height of the box (third variable) | |
x_0, y_0 | coordinates of the point T₀ | |
T | stationary point | | | the gradient is zero there
f_x | partial derivative of the function f with respect to x | |
f_y | partial derivative of the function f with respect to y | |
H | Hessian matrix | H = \begin{bmatrix} f_{xx} & f_{xy} \\ f_{xy} & f_{yy} \end{bmatrix} | | symmetric, because f_xy = f_yx
f_{xx} | second partial derivative with respect to x | |
f_{yy} | second partial derivative with respect to y | |
f_{xy}, f_{yx} | mixed second partial derivatives | | | equal by Schwarz's theorem
h, k | increments of the variables x and y | | | in f(a + h), h is the vector of increments
A | value of f_xx at the stationary point | A = f_{xx}(T_0) |
B | value of f_xy at the stationary point | B = f_{xy}(T_0) |
C | value of f_yy at the stationary point | C = f_{yy}(T_0) |
D | determinant of the Hessian matrix | D = f_{xx} f_{yy} - f_{xy}^2 | | D > 0 and A > 0: minimum; D < 0: saddle; D is also the set on which we look for extrema
L | Lagrange function | L(x, y, \lambda) = f(x, y) - \lambda\, g(x, y) |
\lambda | Lagrange multiplier | |
g | constraint function | | | condition g(x, y) = 0
g_x, g_y | partial derivatives of the constraint function | |
a | interior point of a local extremum in ℝⁿ | |
o | little o (Landau notation) | | | o(‖h‖²) tends to zero faster than ‖h‖²
S | surface area of the box without a lid | S = xy + 2xz + 2yz |
V | volume of the box | V = xyz | dm³ | Example 3
\Delta S | change in the minimum surface area | \Delta S \approx \lambda\, \Delta V | dm²
d | differential symbol | | | dS/dV is the derivative of S with respect to V
N | deviation of the recording from the desired sound | | | in Example 4; x, y are gains in dB
:::
