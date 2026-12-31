---
izvirnik: dcf576e4c4c5
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

When Maxwell wrote down the equations of the electromagnetic field, there were twenty of them in components, full of the same combinations of partial derivatives. Three kept repeating: the change of a scalar quantity through space, the “springing” of a field from a point and its “swirling”. For the last two Maxwell introduced the names *convergence* (the opposite of today's divergence) and *curl*; the name *divergence* was proposed soon afterwards by Clifford. Before that, Hamilton had proposed the symbol $\nabla$, and in the 1880s Gibbs and Heaviside turned all this into vector analysis as we use it today. Twenty equations shrank to four.

The same three operations are needed by an engineer of materials and structures. Where does the heat flow in a hot steel plate? Does a small piece of a loaded beam stretch or merely rotate? The answers are given by the **gradient**, the **divergence** and the **curl**. You need partial derivatives, the chain rule, the dot and cross products and $3 \times 3$ determinants.

## Razlaga

**1. An example: a hot plate.** The temperature of a thin plate is $T(x, y) = 100 - x^2 - 2y^2$ (in $^\circ\mathrm{C}$, coordinates in metres). A sensor stands at the point $(1, 1)$. In which direction does the temperature increase fastest, and how fast does it change if we move the sensor in the direction of the vector $(3, 4)$?

The partial derivatives are $T_x = -2x$, $T_y = -4y$; at the point $(1, 1)$ we get the vector $(-2, -4)$. We normalise the direction $(3, 4)$ to $\vec e = \left(\frac35, \frac45\right)$ and take the dot product: $(-2) \cdot \frac35 + (-4) \cdot \frac45 = -4.4\,\mathrm{^\circ C/m}$. The temperature falls in this direction. It increases fastest in the direction $(-2, -4)$, towards the warmer part of the plate around the origin, at a rate of $\sqrt{4 + 16} = 4.47\,\mathrm{^\circ C/m}$. The vector of partial derivatives is the gradient; now let us generalise it.

**2. Fields.** A **scalar field** is a function $f\colon D \to \mathbb R$, $D \subseteq \mathbb R^3$ (temperature, pressure, density). A **vector field** is a map $\vec F\colon D \to \mathbb R^3$, $\vec F = (P, Q, R)$ (the velocity of a fluid, a force, the displacement of the points of a body). A field is of class $C^k$ if all its components have continuous partial derivatives up to order $k$.

The operator **nabla** is the symbolic vector

$$\nabla = \left(\frac{\partial}{\partial x}, \frac{\partial}{\partial y}, \frac{\partial}{\partial z}\right).$$

We “multiply” with it in three ways: by a scalar, with a dot product and with a cross product.

**3. Gradient.**

**Definition.** For a differentiable scalar field $f$ the **gradient** is

$$\nabla f = \left(f_x, f_y, f_z\right).$$

The **directional derivative** in the direction of the unit vector $\vec e$ is $D_{\vec e}f(\vec r_0) = \lim_{t \to 0} \frac{f(\vec r_0 + t\vec e) - f(\vec r_0)}{t}$, if the limit exists.

**Theorem.** If $f$ is differentiable at $\vec r_0$ and $|\vec e| = 1$, then $D_{\vec e}f(\vec r_0) = \nabla f(\vec r_0) \cdot \vec e$.

**Proof.** Let $g(t) = f(\vec r_0 + t\vec e)$. By the chain rule $g'(0) = f_x e_1 + f_y e_2 + f_z e_3 = \nabla f \cdot \vec e$, and by definition the directional derivative is exactly $g'(0)$. $\square$

**Consequences.**

- Since $\nabla f \cdot \vec e = |\nabla f|\cos\alpha$ ($\alpha$ is the angle between the gradient and the direction $\vec e$), the directional derivative is largest in the direction of the gradient, where it equals $|\nabla f|$; in the opposite direction it is smallest, $-|\nabla f|$.
- The gradient is perpendicular to the level surface $f = c$. If a curve $\vec r(t)$ lies on the surface, then $f(\vec r(t)) = c$; differentiating gives $\nabla f \cdot \vec r\,' = 0$, so the gradient is perpendicular to every tangent.

:::premisli
On a map with contour lines, the lines are very dense at some place. What does this say about the gradient of the height, and how is it directed relative to the contour lines?
---
The gradient there is large in magnitude (the height changes a lot over a short distance) and points perpendicular to the contour lines, up the slope.
:::

**4. Divergence.**

**Definition.** For $\vec F = (P, Q, R)$ of class $C^1$ the **divergence** is the scalar field

$$\operatorname{div} \vec F = \nabla \cdot \vec F = P_x + Q_y + R_z.$$

Meaning: $\operatorname{div}\vec F$ at a point measures how much of the field per unit volume **springs** from a small neighbourhood of the point (positive: a source, negative: a sink). This is stated precisely by Gauss's theorem in the topic of surface integrals. A field with $\operatorname{div}\vec F = 0$ is **source-free** (solenoidal).

**5. Curl.**

**Definition.** For $\vec F = (P, Q, R)$ of class $C^1$ the **curl** is the vector field

$$\operatorname{curl}\vec F = \nabla \times \vec F = \begin{vmatrix} \vec i & \vec j & \vec k \\ \partial_x & \partial_y & \partial_z \\ P & Q & R \end{vmatrix},$$

in components $\operatorname{curl}\vec F = \left(R_y - Q_z,\; P_z - R_x,\; Q_x - P_y\right)$.

Meaning: the curl measures swirling. In a rigid rotation with angular velocity $\vec\omega$ the velocity is $\vec v = \vec\omega \times \vec r$ and $\operatorname{curl}\vec v = 2\vec\omega$. A field with $\operatorname{curl}\vec F = \vec 0$ is **irrotational**.

In the plane, for $\vec F = (P, Q, 0)$ with $P$, $Q$ independent of $z$, only the third component $Q_x - P_y$ remains.

**6. Identities.**

**Theorem.** For $f$ and $\vec F$ of class $C^2$ on an open set

$$\operatorname{curl}(\nabla f) = \vec 0, \qquad \operatorname{div}(\operatorname{curl}\vec F) = 0.$$

**Proof.** The first component of $\operatorname{curl}(\nabla f)$ is $f_{zy} - f_{yz} = 0$ by Schwarz's theorem (the mixed derivatives are equal for $C^2$); the other two likewise. For the second identity: $\operatorname{div}(\operatorname{curl}\vec F) = (R_y - Q_z)_x + (P_z - R_x)_y + (Q_x - P_y)_z$; the terms cancel in pairs, for example $R_{yx} - R_{xy} = 0$. $\square$

The field $\vec F$ is a **potential field** if there exists $\varphi$ with $\nabla\varphi = \vec F$; $\varphi$ is a **potential**. By the theorem a potential field has zero curl. The converse also holds, if the region is nice enough:

**Theorem.** If $\vec F$ is of class $C^1$ on $\mathbb R^3$ (or on a cuboid or a ball) and $\operatorname{curl}\vec F = \vec 0$, then $\vec F$ is a potential field. (The proof with a line integral follows in the next topic.)

Two more rules: $\operatorname{div}(f\vec F) = \nabla f \cdot \vec F + f\operatorname{div}\vec F$ and the **Laplace operator** $\Delta f = \operatorname{div}(\nabla f) = f_{xx} + f_{yy} + f_{zz}$.

:::premisli
The field $\vec F = (-y, x, 0)$ describes a rotation about the $z$ axis. Predict whether its divergence is positive, negative or zero, and whether it could be the gradient of some function.
---
The divergence is $0 + 0 + 0 = 0$: the flow circulates and springs from nowhere. The curl is $(0, 0, 2) \ne \vec 0$, so the field is not a gradient (a gradient has zero curl).
:::

## Rešeni primeri

### Example 1 (easier)

For $f(x, y, z) = x^2y + yz^3$ find the directional derivative at the point $(1, 2, 1)$ in the direction of the vector $\vec a = (2, -1, 2)$ and the greatest rate of increase of $f$ at this point.

**Podatki:** $f = x^2y + yz^3$, point $(1, 2, 1)$, direction $\vec a = (2, -1, 2)$
**Iščemo:** $D_{\vec e}f$ and $|\nabla f|$ at the point $(1, 2, 1)$

:::formula
$D_{\vec e}f = \nabla f \cdot \vec e$, $\vec e = \frac{\vec a}{|\vec a|}$; the greatest rate is $|\nabla f|$
:::

**Rešitev:**

1. Gradient: $\nabla f = (2xy,\; x^2 + z^3,\; 3yz^2)$.
2. At the point $(1, 2, 1)$: $\nabla f = (4, 2, 6)$.
3. $|\vec a| = \sqrt{4 + 1 + 4} = 3$, so $\vec e = \frac13(2, -1, 2)$; the direction must be a unit vector.
4. $D_{\vec e}f = \frac{8 - 2 + 12}{3} = 6$.
5. $|\nabla f| = \sqrt{16 + 4 + 36} = \sqrt{56} = 7.48$.
6. Answer: the directional derivative is $6$, and the greatest rate of increase is $\sqrt{56} \approx 7.48$ in the direction $(4, 2, 6)$.

### Example 2

Under load, a piece of a steel block deforms with the displacement field $\vec u = 10^{-3}(2x + y,\; -x + 0.5y,\; 0)$ (displacement and coordinates in metres). Find the relative change in volume, the change in volume of a part with volume $V = 1\,\mathrm{L}$ and the angle of rotation of small pieces of the material.

**Podatki:** $\vec u = 10^{-3}(2x + y,\; -x + 0.5y,\; 0)$, $V = 1\,\mathrm{L}$
**Iščemo:** $\operatorname{div}\vec u$, $\Delta V$ and the angle of rotation $\theta$

:::formula
For small deformations the relative change in volume is $\frac{\Delta V}{V} = \operatorname{div}\vec u$ and the rotation is $\vec\theta = \frac12\operatorname{curl}\vec u$.
:::

**Rešitev:**

1. Divergence: $\operatorname{div}\vec u = 10^{-3}(2 + 0.5 + 0) = 2.5 \cdot 10^{-3}$.
2. Change in volume: $\Delta V = 2.5 \cdot 10^{-3} \cdot 1000\,\mathrm{mL} = 2.5\,\mathrm{mL}$; the material expands.
3. Curl: only the $z$ component remains, $Q_x - P_y = 10^{-3}(-1 - 1) = -2 \cdot 10^{-3}$.
4. Rotation: $\theta_z = \frac12 \cdot (-2 \cdot 10^{-3}) = -10^{-3}\,\mathrm{rad}$; the negative sign means a clockwise rotation (viewed from the positive end of the $z$ axis).
5. Answer: the volume increases by $0.25\,\%$ ($2.5\,\mathrm{mL}$ per litre), and small pieces of the material rotate clockwise by $10^{-3}\,\mathrm{rad} \approx 0.057^\circ$.

### Example 3 (harder)

The field $\vec F = (2xy + z^3,\; x^2 + 2yz,\; axz^2 + y^2)$ is given. Find $a$ such that $\vec F$ is a potential field, find the potential $\varphi$ with $\varphi(0, 0, 0) = 0$ and calculate $\operatorname{div}\vec F$ at the point $(1, -1, 2)$.

**Podatki:** $\vec F = (2xy + z^3,\; x^2 + 2yz,\; axz^2 + y^2)$, $\varphi(0, 0, 0) = 0$, point $(1, -1, 2)$
**Iščemo:** $a$, $\varphi$ and $\operatorname{div}\vec F(1, -1, 2)$

:::formula
$\operatorname{curl}\vec F = (R_y - Q_z,\; P_z - R_x,\; Q_x - P_y)$; on $\mathbb R^3$: $\operatorname{curl}\vec F = \vec 0 \Rightarrow \vec F = \nabla\varphi$; $\operatorname{div}\vec F = P_x + Q_y + R_z$
:::

**Rešitev:**

1. The components of the curl: $R_y - Q_z = 2y - 2y = 0$; $P_z - R_x = 3z^2 - az^2$; $Q_x - P_y = 2x - 2x = 0$.
2. The curl is zero exactly when $a = 3$. The field is of class $C^1$ on the whole of $\mathbb R^3$, so by the theorem it is then a potential field.
3. From $\varphi_x = 2xy + z^3$, integrating with respect to $x$: $\varphi = x^2y + xz^3 + g(y, z)$.
4. From $\varphi_y = x^2 + g_y = x^2 + 2yz$ it follows that $g_y = 2yz$, so $g = y^2z + h(z)$.
5. From $\varphi_z = 3xz^2 + y^2 + h'(z) = 3xz^2 + y^2$ it follows that $h' = 0$, $h = C$; the condition at the origin gives $C = 0$.
6. Potential: $\varphi = x^2y + xz^3 + y^2z$. Check: $\nabla\varphi = (2xy + z^3,\; x^2 + 2yz,\; 3xz^2 + y^2) = \vec F$.
7. Divergence: $\operatorname{div}\vec F = 2y + 2z + 6xz$; at the point $(1, -1, 2)$: $-2 + 4 + 12 = 14$.
8. Answer: $a = 3$, $\varphi = x^2y + xz^3 + y^2z$, $\operatorname{div}\vec F(1, -1, 2) = 14$. (In the next topic the value $\varphi(1, -1, 2) = 9$ will be the work of the field from the origin to this point, independent of the path.)

### Example 4: your turn

When a shaft rotates with angular velocity $\omega$ about the $z$ axis, the velocity of its points is $\vec v = (-\omega y,\; \omega x,\; 0)$. Calculate $\operatorname{div}\vec v$ and $\operatorname{curl}\vec v$.

**Podatki:** $\vec v = (-\omega y,\; \omega x,\; 0)$, $\omega$ constant
**Iščemo:** $\operatorname{div}\vec v$, $\operatorname{curl}\vec v$

:::formula
$\operatorname{div}\vec v = P_x + Q_y + R_z$; $\operatorname{curl}\vec v = (R_y - Q_z,\; P_z - R_x,\; Q_x - P_y)$
:::

**Rešitev:**

1. $P = -\omega y$, $Q = \omega x$, $R = 0$; $P_x = 0$, $Q_y = 0$, $R_z = 0$.
2. Add up for the divergence and calculate the third component of the curl, $Q_x - P_y$. What does the result say about the relation $\operatorname{curl}\vec v = 2\vec\omega$?

:::premisli
What are the divergence and the curl?
---
$\operatorname{div}\vec v = 0$ (a rigid rotation does not compress the material) and $\operatorname{curl}\vec v = (0, 0, \omega + \omega) = (0, 0, 2\omega)$, which is indeed $2\vec\omega$ with $\vec\omega = (0, 0, \omega)$.
:::

## Pogoste napake

- **The gradient of a vector field or the divergence of a scalar.** The gradient acts on a scalar field and gives a vector; the divergence acts on a vector field and gives a scalar; the curl acts on a vector field and gives a vector. The expression $\operatorname{div} f$ for a scalar $f$ has no meaning.
- **A direction that is not a unit vector.** For $\vec a = (2, -1, 2)$ we have $\nabla f \cdot \vec a = 18$, but the directional derivative is $6$. Always divide the direction by its length first.
- **Signs in the curl.** The second component is $P_z - R_x$, not $R_x - P_z$. To be safe, expand the determinant along the first row with the signs $+, -, +$, or use the cyclic pattern $x \to y \to z$.
- **“The curl is zero, so there is no circulation anywhere.”** The curl is a property of a point. The field $\left(\frac{-y}{x^2 + y^2}, \frac{x}{x^2 + y^2}, 0\right)$ has zero curl away from the $z$ axis, yet it circulates around the axis; it is not a potential field on this region (see “More precisely”).
- **A potential without checking the curl.** Integrating with respect to $x$, $y$, $z$ seems to “succeed” even for a non-potential field if you forget to check that $g_y$ matches. First calculate $\operatorname{curl}\vec F$.

## Povzetek

- $\nabla = (\partial_x, \partial_y, \partial_z)$; $\nabla f$ (scalar → vector), $\nabla \cdot \vec F$ (vector → scalar), $\nabla \times \vec F$ (vector → vector).
- $D_{\vec e}f = \nabla f \cdot \vec e$; the gradient points in the direction of the fastest increase and is perpendicular to the level surfaces.
- $\operatorname{div}\vec F = P_x + Q_y + R_z$ measures the source strength; $\operatorname{curl}\vec F = (R_y - Q_z, P_z - R_x, Q_x - P_y)$ measures swirling, in a rigid rotation $2\vec\omega$.
- For $C^2$: $\operatorname{curl}\nabla f = \vec 0$, $\operatorname{div}\operatorname{curl}\vec F = 0$; on $\mathbb R^3$, $\operatorname{curl}\vec F = \vec 0$ is equivalent to the existence of a potential.
- Materials: $\operatorname{div}\vec u$ is the relative change in volume, $\frac12\operatorname{curl}\vec u$ the rotation; the heat flux $\vec q = -\lambda\nabla T$.

## Za izpit

You must be able to state:

- the definitions of the gradient, the directional derivative, the divergence and the curl (with components),
- the theorem $D_{\vec e}f = \nabla f \cdot \vec e$ with proof and both consequences (greatest increase, perpendicularity to the level surfaces),
- the identities $\operatorname{curl}\nabla f = \vec 0$ and $\operatorname{div}\operatorname{curl}\vec F = 0$ with the condition $C^2$ and proof,
- the definition of a potential field and the procedure for finding a potential,
- the physical meaning of the divergence and the curl.

### Task 1

Let $\vec r = (x, y, z)$ and $r = |\vec r|$. For $r \ne 0$ prove that $\nabla r = \frac{\vec r}{r}$ and $\nabla\frac1r = -\frac{\vec r}{r^3}$. Then show that the field $\vec E = \frac{\vec r}{r^3}$ (the electric field of a point charge) has zero divergence and zero curl for $r \ne 0$. At the point $(1, 2, 2)$ calculate $\vec E$ and $|\vec E|$.

**Rešitev:**

1. $r_x = \frac{2x}{2\sqrt{x^2 + y^2 + z^2}} = \frac xr$, likewise $r_y = \frac yr$, $r_z = \frac zr$; so $\nabla r = \frac{\vec r}{r}$.
2. The chain rule: $\nabla\frac1r = -\frac{1}{r^2}\nabla r = -\frac{\vec r}{r^3}$.
3. Curl: $\vec E = -\nabla\frac1r$ is the gradient of a function of class $C^2$ on $\mathbb R^3 \setminus \{0\}$, so $\operatorname{curl}\vec E = \vec 0$.
4. Divergence: $\frac{\partial}{\partial x}\frac{x}{r^3} = \frac{1}{r^3} - \frac{3x \cdot r_x}{r^4} = \frac{1}{r^3} - \frac{3x^2}{r^5}$; likewise for $y$, $z$.
5. The sum: $\frac{3}{r^3} - \frac{3(x^2 + y^2 + z^2)}{r^5} = \frac{3}{r^3} - \frac{3}{r^3} = 0$.
6. At the point $(1, 2, 2)$ we have $r = 3$, $\vec E = \frac{1}{27}(1, 2, 2)$, $|\vec E| = \frac{3}{27} = \frac19$.
7. Answer: away from the origin the field is source-free and irrotational; the whole “source” is hidden at the origin, where the field is not defined. At $(1, 2, 2)$ we have $|\vec E| = \frac19$.

### Task 2

The temperature in a cross-section of a steel wall is $T(x, y) = 20 + 1000\,(3x^2y - y^3)$ (in $^\circ\mathrm{C}$, coordinates in metres), and the thermal conductivity is $\lambda = 50\,\mathrm{W/(m\,K)}$. At the point $(0.1, 0.2)$ find the heat flux density $\vec q = -\lambda\nabla T$, its magnitude and the direction in which the temperature does not change. Justify whether there are heat sources in the wall.

**Rešitev:**

1. Gradient: $\nabla T = 1000\,(6xy,\; 3x^2 - 3y^2)$.
2. At the point: $\nabla T = 1000\,(0.12,\; -0.09) = (120, -90)\,\mathrm{K/m}$, $|\nabla T| = 150\,\mathrm{K/m}$.
3. Flux: $\vec q = -50 \cdot (120, -90) = (-6000, 4500)\,\mathrm{W/m^2}$, $|\vec q| = 7500\,\mathrm{W/m^2}$; it flows towards the lower temperature.
4. The direction without change is perpendicular to the gradient: $\vec e = (0.6,\; 0.8)$, since $120 \cdot 0.6 - 90 \cdot 0.8 = 0$.
5. Sources: $\operatorname{div}\vec q = -\lambda\Delta T$ and $\Delta T = 1000\,(6y - 6y) = 0$.
6. Answer: $\vec q = (-6000, 4500)\,\mathrm{W/m^2}$, $|\vec q| = 7.5\,\mathrm{kW/m^2}$; the temperature does not change in the direction $(0.6,\; 0.8)$; since $\operatorname{div}\vec q = 0$, there are no heat sources in the wall (steady-state conduction).

### Task 3

State precisely and prove the theorem on the identities $\operatorname{curl}(\nabla f) = \vec 0$ and $\operatorname{div}(\operatorname{curl}\vec F) = 0$. Then justify whether there exists a vector field $\vec G$ of class $C^2$ with $\operatorname{curl}\vec G = (x, y, z)$.

**Rešitev:**

1. Theorem: if $f$ and $\vec F$ are of class $C^2$ on an open set $D \subseteq \mathbb R^3$, then on $D$ we have $\operatorname{curl}(\nabla f) = \vec 0$ and $\operatorname{div}(\operatorname{curl}\vec F) = 0$.
2. Proof of the first: the components are $f_{zy} - f_{yz}$, $f_{xz} - f_{zx}$, $f_{yx} - f_{xy}$; all are zero by Schwarz's theorem, which requires continuous mixed derivatives ($C^2$).
3. Proof of the second: $(R_y - Q_z)_x + (P_z - R_x)_y + (Q_x - P_y)_z = (R_{yx} - R_{xy}) + (P_{zy} - P_{yz}) + (Q_{xz} - Q_{zx}) = 0$, again by Schwarz.
4. If $\operatorname{curl}\vec G = (x, y, z)$ held, then by the second identity we would have $\operatorname{div}(x, y, z) = 0$.
5. But $\operatorname{div}(x, y, z) = 1 + 1 + 1 = 3 \ne 0$.
6. Answer: there is no such field $\vec G$. A curl is always a source-free field.

## Drugače: Z analogijo

Imagine a landscape and a river.

- **The gradient** is an arrow you draw on a slope: it points uphill, where the way is steepest, and it is as long as the slope is steep. A ball rolls down in the opposite direction.
- **The divergence** is a spring or a sinkhole in the river. If you draw a small circle around a point and more water flows out of it than flows in, the divergence is positive.
- **The curl** is a small mill wheel immersed in the river. If the water turns it, the flow has a curl there; the axis of rotation shows the direction of the curl, the speed of rotation its magnitude. There is a curl even in a straight flow if the water near the bank flows more slowly than in the middle: the wheel turns.

## Drugače: Uporaba v stroki

- **Heat conduction.** Fourier's law $\vec q = -\lambda\nabla T$ and the conservation of energy give the equation $\rho c\,T_t = \lambda\Delta T$. From the gradient an engineer judges where in a weld or a turbine blade the heat flux will be greatest.
- **Deformations.** For small displacements $\vec u$, $\operatorname{div}\vec u$ is the volumetric strain and $\frac12\operatorname{curl}\vec u$ the rotation without a change of shape. Finite element programs separate exactly these parts.
- **Equilibrium of stresses.** Inside a beam $\operatorname{div}\boldsymbol\sigma + \vec f = \vec 0$ holds (the divergence of the stress tensor by rows): the forces balance in every small piece.
- **Conservative forces.** The weight and the spring force are the negative gradients of their potential energies ($\vec F = -\nabla W_p$); that is why the work is independent of the path, which is exploited by the energy methods of statics.

## Drugače: Bolj natančno

**The region matters.** The field $\vec F = \left(\frac{-y}{x^2 + y^2}, \frac{x}{x^2 + y^2}, 0\right)$ on $D = \mathbb R^3 \setminus \{\text{the axis } z\}$ has $\operatorname{curl}\vec F = \vec 0$, but it is not a potential field: the line integral along a circle around the $z$ axis is $2\pi$, while for a gradient it would be $0$. The theorem “rot $= 0$ ⇒ potential field” holds on **simply connected** regions (every loop can be continuously shrunk to a point); because of the axis $D$ is not such a region.

**The Helmholtz decomposition.** A sufficiently nice field that decays sufficiently fast at infinity is the sum of an irrotational and a source-free part, $\vec F = \nabla\varphi + \operatorname{curl}\vec A$. The first part is determined by the divergence, the second by the curl.

**Independence of coordinates.** The gradient, the divergence and the curl are defined without coordinates (the gradient through the directional derivative, the divergence as the limit of the flux through a small closed surface divided by the volume the surface encloses). They therefore stay the same when the coordinate system is rotated, but in curvilinear coordinates they take different formulas; in cylindrical coordinates, for example, $\nabla f = \left(f_\rho,\; \frac1\rho f_\phi,\; f_z\right)$.

## Preveri se

? Which expression does **not** belong with the others (the others are meaningful)?
- $\nabla f$ for a scalar field $f$
~ The gradient of a scalar field is a vector field; the expression is meaningful.
- $\operatorname{div}\vec F$ for a vector field $\vec F$
~ The divergence of a vector field is a scalar field; the expression is meaningful.
+ $\operatorname{curl} f$ for a scalar field $f$
- $\operatorname{curl}\vec F$ for a vector field $\vec F$
~ The curl of a vector field is a vector field; the expression is meaningful.
> The curl is the cross product $\nabla \times \vec F$ and requires a vector field; it is not defined for a scalar.

? What is the divergence of the field $\vec F = (x^2,\; xy,\; 3z)$ at the point $(1, 2, 0)$?
- $7$
~ For $Q = xy$ we have $Q_y = x = 1$, not $y = 2$.
+ $6$
- $3$
~ $R = 3z$ must first be differentiated ($R_z = 3$), and only then do we substitute $z = 0$.
- $(2, 1, 3)$
~ The divergence is a scalar, not a vector of partial derivatives.
> $P_x = 2x = 2$, $Q_y = x = 1$, $R_z = 3$; the sum is $6$.

? For a smooth function $f$ we have $\operatorname{curl}(\nabla f) = \vec 0$. Why?
- Because the gradient is always a constant vector.
~ The gradient changes from point to point, for example $\nabla(x^2) = (2x, 0, 0)$.
+ Because the mixed partial derivatives of a function of class $C^2$ are equal (Schwarz's theorem).
- Because the divergence of a gradient is zero.
~ $\operatorname{div}\nabla f = \Delta f$ is in general not zero, for example $\Delta(x^2) = 2$.
> The components of the curl of a gradient are differences $f_{zy} - f_{yz}$ etc., which are zero by Schwarz's theorem.

? What is the directional derivative of the function $f = xy$ at the point $(2, 3)$ in the direction of the vector $\vec a = (3, 4)$?
- $17$
~ This is $\nabla f \cdot \vec a$; the direction is not a unit vector ($|\vec a| = 5$), so you still have to divide by $5$.
+ $3.4$
- $85$
~ You must divide by the length $|\vec a| = 5$, not multiply.
- $3.6$
~ $f_x$ and $f_y$ are swapped: $f_x = y = 3$, $f_y = x = 2$, so $\nabla f = (3, 2)$, not $(2, 3)$.
> $\nabla f = (y, x) = (3, 2)$, $\vec e = \left(\frac35, \frac45\right)$, $D_{\vec e}f = \frac{9 + 8}{5} = 3.4$.

? In a test of a rubber seal, the measured displacement field has $\operatorname{div}\vec u = 0$ everywhere. What does this mean for the material?
- The seal does not deform.
~ The displacements are not necessarily zero; the shape can change, for example by shear, or there can be a rotation.
+ The volume of small pieces stays the same; the material behaves as incompressible.
- The small pieces do not rotate.
~ The rotation is described by $\frac12\operatorname{curl}\vec u$, not by the divergence.
> $\operatorname{div}\vec u$ is the relative change in volume; rubber is almost incompressible, so this is a good model.

:::simboli
f | scalar field | |
\vec F | vector field | \vec F = (P, Q, R) |
P, Q, R | components of the vector field | |
\vec e | unit direction vector | | – | length 1; we get it by dividing $\vec a$ by its length
\vec a | given (non-unit) direction vector | |
D_{\vec e} | directional derivative in the direction $\vec e$ | |
\vec r | position vector | \vec r = (x, y, z) | m
r | distance from the origin | r = \sqrt{x^2 + y^2 + z^2} | m
x, y, z | coordinates | | m
T | temperature | | °C
\vec q | heat flux density | \vec q = -\lambda \nabla T | W/m^2
\lambda | thermal conductivity | | W/(m\,K)
\vec u | displacement field | | m
V | volume | | L
\Delta V | change in volume | \Delta V = V \operatorname{div}\vec u | mL
\theta, \vec\theta | rotation of a small piece of the material | \vec\theta = \frac12 \operatorname{curl}\vec u | rad
\vec v | velocity of the points | \vec v = \vec\omega \times \vec r | m/s
\omega, \vec\omega | angular velocity | | s^{-1}
\alpha | angle between the gradient and the direction $\vec e$ | | rad
\varphi | potential | \nabla\varphi = \vec F |
a | parameter in the field | |
\vec E | electric field of a point charge | \vec E = \frac{\vec r}{r^3} |
\vec i, \vec j, \vec k | unit vectors of the coordinate axes | |
:::
