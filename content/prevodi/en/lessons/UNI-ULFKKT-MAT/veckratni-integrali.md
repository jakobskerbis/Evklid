---
izvirnik: caa69cc095a1
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

With the definite integral $\int_a^b f(x)\,dx$ we added up quantities distributed along a line segment: the area under a curve, the distance from the velocity, the work of a variable force. Many quantities, however, are distributed over a **surface** or throughout **space**: the mass of a metal plate of varying thickness, the charge in a cloud, the amount of substance in a reactor where the concentration is not the same everywhere, the volume of a tank with a curved bottom. For such sums we need the **double** and the **triple integral**.

The main idea is simple: we calculate a multiple integral as a **sequence of ordinary integrals**, first with respect to one variable, then with respect to another. For round regions (disc, cylinder, sphere) the calculation is much easier in **polar**, **cylindrical** or **spherical coordinates**. When we change coordinates, the area or volume element changes by a factor given by the **Jacobian determinant**.

You need the definite integral, methods of integration, partial derivatives and determinants.

## Razlaga

**1. Double integral over a rectangle.** Let $f$ be a continuous function on the rectangle $P = [a, b] \times [c, d]$. We divide the rectangle into small rectangles with areas $\Delta A_{ij}$, choose a point $(x_i^*, y_j^*)$ in each and form the **Riemann sum** $\sum_{i,j} f(x_i^*, y_j^*)\, \Delta A_{ij}$. If, as the largest diameter of the small rectangles tends to zero, these sums have a limit that does not depend on the choice of partition and points, then $f$ is **integrable** on $P$, and the limit is the **double integral**

$$\iint_P f(x, y)\, dA.$$

Every continuous function on $P$ is integrable. If $f \ge 0$, this is the volume of the solid under the graph $z = f(x, y)$ above $P$. If $f$ is a density (for example in $\mathrm{kg/m^2}$), the integral is the mass.

**Properties.** The integral is linear, additive with respect to the region ($\iint_{D_1 \cup D_2} = \iint_{D_1} + \iint_{D_2}$, if $D_1$ and $D_2$ overlap only in a set of area $0$) and monotonic ($f \le g$ implies $\iint_D f\, dA \le \iint_D g\, dA$). **Mean value theorem:** let $D$ be a closed, bounded and connected region and let $f$ be continuous on $D$. Then there is a point $(\xi, \eta) \in D$ such that $\iint_D f\, dA = f(\xi, \eta)\, S(D)$, where $S(D) = \iint_D 1\, dA$ is the area of $D$. *Proof:* with $m \le f \le M$ (the smallest and largest values on $D$), monotonicity gives $m\, S(D) \le \iint_D f\, dA \le M\, S(D)$; the number $\frac{1}{S(D)}\iint_D f\, dA$ lies between $m$ and $M$, so the continuous function $f$ takes this value on the connected region $D$. $\square$

**2. Fubini's theorem.** Let $f$ be continuous on the rectangle $P = [a, b] \times [c, d]$. Then we can calculate the double integral as an **iterated** integral, in either order:

$$\iint_P f\, dA = \int_a^b \left(\int_c^d f(x, y)\, dy\right) dx = \int_c^d \left(\int_a^b f(x, y)\, dx\right) dy.$$

In the inner integral the other variable is a **constant**. If $f(x, y) = g(x)h(y)$, the integral splits into the product $\int_a^b g\, dx \cdot \int_c^d h\, dy$.

**3. General regions.** A region is of **type I** (vertically simple) if it can be written as
$$D = \{(x, y) : a \le x \le b,\ \varphi_1(x) \le y \le \varphi_2(x)\},$$
where $\varphi_1 \le \varphi_2$ are continuous on $[a, b]$. For continuous $f$ on $D$ we then have
$$\iint_D f\, dA = \int_a^b \int_{\varphi_1(x)}^{\varphi_2(x)} f(x, y)\, dy\, dx.$$
The limits of the inner integral are functions of the outer variable, while the limits of the outer integral are always **constants**. A region of **type II** is $\{c \le y \le d,\ \psi_1(y) \le x \le \psi_2(y)\}$, and for it we integrate first with respect to $x$.

**Changing the order of integration.** The same region can often be written in both ways. Procedure: (1) draw the region, (2) read off the smallest and largest value of the new outer variable, (3) for a fixed value of the outer variable, read off from which curve to which curve the inner variable runs. The change is useful when the inner integral is not elementary in one order (for example $\int e^{x^2}\, dx$) but is in the other.

**Uses of the double integral:** area $S(D) = \iint_D 1\, dA$, mass of a plate $m = \iint_D \sigma(x, y)\, dA$, mean value $\bar f = \frac{1}{S(D)}\iint_D f\, dA$, centre of mass $x_T = \frac{1}{m}\iint_D x\,\sigma\, dA$, $y_T = \frac{1}{m}\iint_D y\,\sigma\, dA$.

**4. Triple integral.** We define it analogously for a function of three variables on a solid $T \subset \mathbb{R}^3$:
$$\iiint_T f(x, y, z)\, dV.$$
If the solid is given by $(x, y) \in D$ and $g_1(x, y) \le z \le g_2(x, y)$, then
$$\iiint_T f\, dV = \iint_D \left(\int_{g_1(x,y)}^{g_2(x,y)} f\, dz\right) dA.$$
The volume of the solid is $V = \iiint_T 1\, dV$, its mass $m = \iiint_T \rho\, dV$, and the amount of substance at concentration $c(x, y, z)$ is $n = \iiint_T c\, dV$.

**5. Change of variables and the Jacobian determinant.** Let the map $x = x(u, v)$, $y = y(u, v)$ be continuously differentiable and map the region $D'$ in the $(u, v)$ plane onto $D$, and let $f$ be continuous on $D$. The **Jacobian determinant** of the map is

$$J = \frac{\partial(x, y)}{\partial(u, v)} = \begin{vmatrix} \dfrac{\partial x}{\partial u} & \dfrac{\partial x}{\partial v} \\[2mm] \dfrac{\partial y}{\partial u} & \dfrac{\partial y}{\partial v} \end{vmatrix}.$$

If the map is bijective and $J \neq 0$ (both except perhaps on a set of area $0$), then

$$\iint_D f(x, y)\, dx\, dy = \iint_{D'} f\big(x(u, v), y(u, v)\big)\, |J|\, du\, dv.$$

The absolute value $|J|$ tells us by what factor the map enlarges the area of a small rectangle $du \times dv$. In three dimensions $J$ is a $3 \times 3$ determinant and $dV = |J|\, du\, dv\, dw$.

**6. Polar coordinates.** $x = r\cos\varphi$, $y = r\sin\varphi$, $r \ge 0$, $\varphi \in [0, 2\pi)$. Jacobian determinant:
$$J = \begin{vmatrix} \cos\varphi & -r\sin\varphi \\ \sin\varphi & r\cos\varphi \end{vmatrix} = r\cos^2\varphi + r\sin^2\varphi = r,$$
so $dA = r\, dr\, d\varphi$. We use polar coordinates when the region is a disc, an annulus or a sector of a circle, or when the integrand contains $x^2 + y^2 = r^2$.

**7. Cylindrical coordinates.** $x = r\cos\varphi$, $y = r\sin\varphi$, $z = z$; $dV = r\, dr\, d\varphi\, dz$. They are suitable for cylinders, cones and surfaces of revolution about the $z$-axis. Example: the volume of the solid under the paraboloid $z = 4 - x^2 - y^2$ above the plane $z = 0$. The paraboloid cuts the plane at $r = 2$, so
$$V = \int_0^{2\pi}\int_0^2 (4 - r^2)\, r\, dr\, d\varphi = 2\pi \left[2r^2 - \tfrac{r^4}{4}\right]_0^2 = 2\pi(8 - 4) = 8\pi \approx 25.1.$$

**8. Spherical coordinates.** $x = r\sin\vartheta\cos\varphi$, $y = r\sin\vartheta\sin\varphi$, $z = r\cos\vartheta$, where $r \ge 0$ is the distance from the origin, $\vartheta \in [0, \pi]$ the angle from the positive $z$-axis and $\varphi \in [0, 2\pi)$ the angle in the $xy$-plane. The Jacobian determinant is $r^2 \sin\vartheta$:
$$J = \begin{vmatrix} \sin\vartheta\cos\varphi & r\cos\vartheta\cos\varphi & -r\sin\vartheta\sin\varphi \\ \sin\vartheta\sin\varphi & r\cos\vartheta\sin\varphi & r\sin\vartheta\cos\varphi \\ \cos\vartheta & -r\sin\vartheta & 0 \end{vmatrix}.$$
*Derivation:* expansion along the third row gives $\cos\vartheta \cdot r^2\sin\vartheta\cos\vartheta(\cos^2\varphi + \sin^2\varphi) + r\sin\vartheta \cdot r\sin^2\vartheta(\cos^2\varphi + \sin^2\varphi) = r^2\sin\vartheta(\cos^2\vartheta + \sin^2\vartheta) = r^2\sin\vartheta$. Since $\vartheta \in [0, \pi]$, we have $J \ge 0$ and
$$dV = r^2 \sin\vartheta\, dr\, d\vartheta\, d\varphi.$$
They are suitable for spheres, spherical shells and functions that depend only on $r$. For the volume of a sphere of radius $R$ we get $\int_0^{2\pi}\int_0^\pi\int_0^R r^2\sin\vartheta\, dr\, d\vartheta\, d\varphi = 2\pi \cdot 2 \cdot \frac{R^3}{3} = \frac{4}{3}\pi R^3$. If the integrand depends only on $r$, integration over the angles gives $4\pi$, and we replace $dV$ by $4\pi r^2\, dr$ (the volume of a thin spherical shell).

Note: in some textbooks $\vartheta$ is the angle from the $xy$-plane (latitude); then $z = r\sin\vartheta$ and $dV = r^2\cos\vartheta\, dr\, d\vartheta\, d\varphi$. Always check which convention is used.

## Rešeni primeri

### Example 1 (easier)

Calculate $\displaystyle \iint_P (x + 2y)\, dA$, where $P = [0, 2] \times [0, 1]$.

**Podatki:** the integrand $f(x, y) = x + 2y$, the rectangle $0 \le x \le 2$, $0 \le y \le 1$
**Iščemo:** the value of the double integral

:::formula
Fubini: $\iint_P f\, dA = \int_a^b \left(\int_c^d f(x, y)\, dy\right) dx$
:::

**Rešitev:**

1. Inner integral with respect to $y$ (here $x$ is a constant): $\int_0^1 (x + 2y)\, dy = \left[xy + y^2\right]_0^1 = x + 1$.
2. Outer integral with respect to $x$: $\int_0^2 (x + 1)\, dx = \left[\frac{x^2}{2} + x\right]_0^2 = 2 + 2 = 4$.
3. Check in the other order: $\int_0^2 (x + 2y)\, dx = 2 + 4y$, then $\int_0^1 (2 + 4y)\, dy = 2 + 2 = 4$.
4. Check with the mean: the area of $P$ is $2$, the mean value of $x + 2y$ at the centre $(1,\ 0.5)$ is $2$ (for a linear function the mean equals the value at the centre), $2 \cdot 2 = 4$.
5. Answer: $\iint_P (x + 2y)\, dA = 4$.

### Example 2

Calculate $\displaystyle \iint_D xy\, dA$, where $D$ is the region between the line $y = x$ and the parabola $y = x^2$. Check the result with the reversed order of integration.

**Podatki:** the integrand $f(x, y) = xy$; the boundaries of the region $y = x$ and $y = x^2$
**Iščemo:** the value of the double integral

:::formula
Type I: $\iint_D f\, dA = \int_a^b \int_{\varphi_1(x)}^{\varphi_2(x)} f\, dy\, dx$; type II: $\int_c^d \int_{\psi_1(y)}^{\psi_2(y)} f\, dx\, dy$
:::

**Rešitev:**

1. Intersections: $x = x^2$ gives $x = 0$ and $x = 1$. For $0 < x < 1$ we have $x^2 < x$, so the parabola lies below the line: $D = \{0 \le x \le 1,\ x^2 \le y \le x\}$.
2. Inner integral: $\int_{x^2}^{x} xy\, dy = x \cdot \left[\frac{y^2}{2}\right]_{x^2}^{x} = \frac{x}{2}(x^2 - x^4) = \frac{x^3 - x^5}{2}$.
3. Outer integral: $\int_0^1 \frac{x^3 - x^5}{2}\, dx = \frac{1}{2}\left(\frac{1}{4} - \frac{1}{6}\right) = \frac{1}{2} \cdot \frac{1}{12} = \frac{1}{24}$.
4. Reversed order: for $0 \le y \le 1$, $x$ runs from the line $x = y$ to the parabola $x = \sqrt{y}$, so $D = \{0 \le y \le 1,\ y \le x \le \sqrt y\}$.
5. $\int_y^{\sqrt y} xy\, dx = y\left[\frac{x^2}{2}\right]_y^{\sqrt y} = \frac{y}{2}(y - y^2)$ and $\int_0^1 \frac{y^2 - y^3}{2}\, dy = \frac{1}{2}\left(\frac{1}{3} - \frac{1}{4}\right) = \frac{1}{24}$.
6. Answer: $\iint_D xy\, dA = \frac{1}{24} \approx 0.0417$; both orders give the same result.

### Example 3 (harder)

A sphere of radius $R = 0.10\,\mathrm{m}$ has a density that decreases linearly from the centre outwards: $\rho(r) = \rho_0\left(1 - \frac{r}{R}\right)$, where $\rho_0 = 3000\,\mathrm{kg/m^3}$. Calculate the mass of the sphere and its mean density. We then cut the sphere with a plane through the centre ($z = 0$). Where is the centre of mass of the upper hemisphere?

**Podatki:** $R = 0.10\,\mathrm{m}$, $\rho(r) = \rho_0\left(1 - \frac{r}{R}\right)$, $\rho_0 = 3000\,\mathrm{kg/m^3}$, hemisphere $z \ge 0$
**Iščemo:** the mass $m$, the mean density $\bar\rho$ and the coordinate $z_T$ of the centre of mass of the hemisphere

:::formula
$m = \iiint_T \rho\, dV$, spherical coordinates $dV = r^2\sin\vartheta\, dr\, d\vartheta\, d\varphi$; $\bar\rho = \frac{m}{V}$, $V = \frac{4}{3}\pi R^3$; $z_T = \frac{1}{m_{1/2}}\iiint_{T_{1/2}} z\,\rho\, dV$
:::

**Rešitev:**

1. The density depends only on $r$, so we use spherical coordinates with the limits $0 \le r \le R$, $0 \le \vartheta \le \pi$, $0 \le \varphi \le 2\pi$.
2. $m = \int_0^{2\pi}\int_0^{\pi}\int_0^R \rho_0\left(1 - \frac{r}{R}\right) r^2 \sin\vartheta\, dr\, d\vartheta\, d\varphi$.
3. Angular integrals: $\int_0^{2\pi} d\varphi = 2\pi$, $\int_0^\pi \sin\vartheta\, d\vartheta = \left[-\cos\vartheta\right]_0^\pi = 2$; together $4\pi$.
4. Radial integral: $\int_0^R \left(r^2 - \frac{r^3}{R}\right) dr = \frac{R^3}{3} - \frac{R^3}{4} = \frac{R^3}{12}$.
5. $m = 4\pi\rho_0 \cdot \frac{R^3}{12} = \frac{\pi\rho_0 R^3}{3}$.
6. Numbers: $m = \frac{\pi \cdot 3000\,\mathrm{kg/m^3} \cdot (0.10\,\mathrm{m})^3}{3} = \pi \cdot 1.0\,\mathrm{kg} = 3.14\,\mathrm{kg}$.
7. Volume $V = \frac{4}{3}\pi (0.10\,\mathrm{m})^3 = 4.19 \cdot 10^{-3}\,\mathrm{m^3}$, mean density $\bar\rho = \frac{m}{V} = \frac{\pi\rho_0 R^3/3}{4\pi R^3/3} = \frac{\rho_0}{4} = 750\,\mathrm{kg/m^3}$.
8. Sense check: the mean density is between $0$ (at the surface) and $\rho_0$ (at the centre), closer to $0$, because most of the volume of the sphere is near the surface.
9. Hemisphere: $\vartheta$ runs only from $0$ to $\frac{\pi}{2}$, $\int_0^{\pi/2}\sin\vartheta\, d\vartheta = 1$, so $m_{1/2} = \frac{m}{2} = \frac{\pi\rho_0 R^3}{6} = 1.57\,\mathrm{kg}$. Because of the symmetry about the $z$-axis, $x_T = y_T = 0$.
10. First moment of mass: $z = r\cos\vartheta$, so $\iiint z\rho\, dV = \rho_0\int_0^{2\pi} d\varphi \int_0^{\pi/2}\cos\vartheta\sin\vartheta\, d\vartheta \int_0^R \left(r^3 - \frac{r^4}{R}\right) dr = \rho_0 \cdot 2\pi \cdot \frac{1}{2} \cdot \frac{R^4}{20} = \frac{\pi\rho_0 R^4}{20}$, because $\frac{R^4}{4} - \frac{R^4}{5} = \frac{R^4}{20}$.
11. $z_T = \frac{\pi\rho_0 R^4/20}{\pi\rho_0 R^3/6} = \frac{6R}{20} = 0.3R = 0.030\,\mathrm{m}$.
12. Sense check: a homogeneous hemisphere has its centre of mass at $\frac{3R}{8} = 0.375R$; ours is denser near the centre, so the centre of mass is lower.
13. Answer: the mass of the sphere is $3.14\,\mathrm{kg}$, the mean density $750\,\mathrm{kg/m^3}$; the centre of mass of the upper hemisphere (mass $1.57\,\mathrm{kg}$) lies on the $z$-axis, $3.0\,\mathrm{cm}$ above the centre.

## Pogoste napake

- **Forgotten Jacobian determinant.** In polar coordinates $dA = r\, dr\, d\varphi$, not $dr\, d\varphi$. Without the factor $r$ we get the wrong value $2\pi R$ for the area of a circle of radius $R$ instead of $\pi R^2$.
- **Variables in the limits of the outer integral.** The limits of the outer integral must be constants. If the result of a double integral still depends on $x$ or $y$ after the whole calculation, a limit has been set wrongly.
- **Wrong limits when changing the order.** A student only swaps $dx$ and $dy$ and leaves the limits as they are. You must always draw the region and read off the limits again.
- **Wrong position of the curves.** In Example 2 the parabola is below the line on $(0, 1)$; with the limits reversed we get $-\frac{1}{24}$. For an area or a mass, a negative result means a mistake.
- **Mixing up the conventions for spherical coordinates.** If $\vartheta$ is the angle from the $z$-axis, the element is $r^2\sin\vartheta$ and $\vartheta \in [0, \pi]$. With the limit $\vartheta \in [0, 2\pi]$ we would cover every point twice, but since $\sin\vartheta$ is negative on $[\pi, 2\pi]$, the contributions cancel: the volume of the sphere would come out as $0$.
- **Jacobian determinant without the absolute value.** For maps that reverse orientation, $J < 0$; we insert $|J|$ into the integral.

## Povzetek

- Double integral $\iint_D f\, dA$: the limit of Riemann sums; volume under a graph, mass, mean, centre of mass.
- Fubini: we calculate an iterated integral; the inner variable has limits that depend on the outer one, and the outer one has constant limits.
- Triple integral $\iiint_T f\, dV$: volume, mass, amount of substance.
- Change of variables: $dx\, dy = |J|\, du\, dv$, $J = \frac{\partial(x, y)}{\partial(u, v)}$.
- Polar: $dA = r\, dr\, d\varphi$; cylindrical: $dV = r\, dr\, d\varphi\, dz$; spherical: $dV = r^2\sin\vartheta\, dr\, d\vartheta\, d\varphi$.

## Za izpit

You need to be able to state:

- the definition of the double integral with Riemann sums and when a function is integrable (a continuous one on $P$ always is),
- Fubini's theorem with its conditions, for a rectangle and for regions of types I and II,
- the mean value theorem with its conditions and proof,
- the theorem on change of variables (a bijective, continuously differentiable map, $J \neq 0$) and why $|J|$ appears,
- the derivation of the Jacobian determinant for polar ($r$) and spherical ($r^2\sin\vartheta$) coordinates.

### Task 1

a) Calculate $\displaystyle \int_0^1 \int_y^1 e^{x^2}\, dx\, dy$.
b) Calculate the volume of the solid bounded by the paraboloid $z = x^2 + y^2$ and the plane $z = 2y$.

**Rešitev:**

1. a) We cannot express the inner integral $\int e^{x^2}\, dx$ in terms of elementary functions, so we change the order. The region is $\{0 \le y \le 1,\ y \le x \le 1\}$, which is the triangle with vertices $(0, 0)$, $(1, 0)$, $(1, 1)$; written as type I: $\{0 \le x \le 1,\ 0 \le y \le x\}$.
2. $\int_0^1 \int_0^x e^{x^2}\, dy\, dx = \int_0^1 x e^{x^2}\, dx = \left[\frac{e^{x^2}}{2}\right]_0^1 = \frac{e - 1}{2} \approx 0.859$.
3. b) Intersection of the surfaces: $x^2 + y^2 = 2y$, so $x^2 + (y - 1)^2 = 1$. The projection of the solid onto the $xy$-plane is the disc $D$ with centre $(0, 1)$ and radius $1$; in it $2y \ge x^2 + y^2$, so the plane is on top.
4. $V = \iint_D \left(2y - x^2 - y^2\right) dA = \iint_D \left(1 - x^2 - (y - 1)^2\right) dA$.
5. Change of variables $x = r\cos\varphi$, $y = 1 + r\sin\varphi$ (a shift and polar coordinates), $|J| = r$, limits $0 \le r \le 1$, $0 \le \varphi \le 2\pi$; the integrand becomes $1 - r^2$.
6. $V = \int_0^{2\pi}\int_0^1 (1 - r^2)\, r\, dr\, d\varphi = 2\pi\left(\frac{1}{2} - \frac{1}{4}\right) = \frac{\pi}{2} \approx 1.571$.
7. Answer: a) $\frac{e - 1}{2} \approx 0.859$; b) $V = \frac{\pi}{2} \approx 1.571$ (units of volume).

### Task 2

State precisely the theorem on change of variables in a double integral and derive the area element in polar coordinates. Then justify whether $\displaystyle \iint_K \left(x^3 y^2 + \sin x\right) dA = 0$, where $K$ is the disc $x^2 + y^2 \le 1$.

**Rešitev:**

1. Theorem: let $\Phi\colon (u, v) \mapsto \big(x(u, v), y(u, v)\big)$ be continuously differentiable, let it map $D'$ onto $D$ and be bijective, and let $J = \frac{\partial(x, y)}{\partial(u, v)} \neq 0$ (both except perhaps on a set of area $0$); let $f$ be continuous on $D$. Then $\iint_D f\, dx\, dy = \iint_{D'} f\big(x(u, v), y(u, v)\big)\, |J|\, du\, dv$.
2. Polar coordinates: $\frac{\partial x}{\partial r} = \cos\varphi$, $\frac{\partial x}{\partial \varphi} = -r\sin\varphi$, $\frac{\partial y}{\partial r} = \sin\varphi$, $\frac{\partial y}{\partial \varphi} = r\cos\varphi$; $J = r\cos^2\varphi + r\sin^2\varphi = r \ge 0$, so $dA = r\, dr\, d\varphi$. At $r = 0$ the map is not bijective and $J = 0$, but this is a single point, with area $0$.
3. Symmetry: the change of variables $x = -u$, $y = v$ maps $K$ onto itself and has $J = \begin{vmatrix} -1 & 0 \\ 0 & 1 \end{vmatrix} = -1$, so $|J| = 1$.
4. For $f(x, y) = x^3y^2 + \sin x$ we have $f(-u, v) = -u^3v^2 - \sin u = -f(u, v)$ (the function is odd in $x$).
5. By the theorem $I = \iint_K f(-u, v)\, du\, dv = -I$, so $2I = 0$.
6. Answer: yes, the integral equals $0$, because the region is symmetric about the $y$-axis and the integrand is odd in $x$.

## Drugače: Na sliki

**Columns above tiles.** Imagine the region $D$ in the $xy$-plane as a floor covered with tiny tiles. Above each tile we place a column of height $f(x, y)$. The sum of the volumes of all the columns is an approximation of the double integral, and with finer and finer tiles it becomes the exact volume of the solid under the graph.

**Slices.** Fubini's theorem is a picture of slicing bread. For a fixed $x$ the inner integral $\int f(x, y)\, dy$ gives the area of a slice of the solid (a cross-section). The outer integral then adds up the areas of all the slices: $V = \int_a^b S(x)\, dx$. If we slice in the other direction, we get the same volume.

**Polar grid.** In polar coordinates the tiles are not rectangles but parts of rings: $dr$ wide and $r\, d\varphi$ long (the arc at radius $r$). The area of such a tile is $r\, dr\, d\varphi$; far from the centre the tiles are larger for the same $d\varphi$. This is the meaning of the factor $r$.

**Spherical cell.** In spherical coordinates the cell is approximately a cuboid with edges $dr$, $r\, d\vartheta$ (an arc along a meridian) and $r\sin\vartheta\, d\varphi$ (an arc along a parallel, whose radius is $r\sin\vartheta$). The product gives $r^2\sin\vartheta\, dr\, d\vartheta\, d\varphi$.

## Drugače: Uporaba v stroki

**Amount of substance in a reactor.** In a cylindrical reactor of radius $R$ and height $h$ the concentration is higher in the middle than at the wall, for example $c(r) = c_0\left(1 - \frac{r^2}{2R^2}\right)$. The amount of substance is $n = \int_0^h\int_0^{2\pi}\int_0^R c(r)\, r\, dr\, d\varphi\, dz = 2\pi h c_0\left(\frac{R^2}{2} - \frac{R^2}{8}\right) = \frac{3}{4}\pi R^2 h c_0$, that is, $\frac{3}{4}$ of the value that a constant concentration $c_0$ would give.

**Flow in a pipe.** In laminar flow the velocity profile in the pipe is parabolic, $v(r) = v_{\max}\left(1 - \frac{r^2}{R^2}\right)$. The volume flow rate is $\Phi_V = \int_0^{2\pi}\int_0^R v(r)\, r\, dr\, d\varphi = \frac{\pi R^2 v_{\max}}{2}$: the mean velocity is half of the maximum. In this way we use the measured flow rate in a pipeline to calculate the maximum velocity and the shear stress at the wall.

**Catalyst pellets.** In a porous spherical catalyst pellet the reactant diffuses inwards from the surface and is consumed along the way, so the concentration inside is lower. We get the mean reaction rate in the pellet as a triple integral in spherical coordinates, $\frac{1}{V}\int_0^R r_A(c(r))\, 4\pi r^2\, dr$, where $r_A$ is the reaction rate per unit volume (not a radius); its ratio to the rate at the surface concentration is the effectiveness factor of the pellet, with which the engineer chooses the pellet size.

**Stirrers and rotation.** The moment of inertia of a stirrer about the $z$-axis is $\iiint_T (x^2 + y^2)\rho\, dV$; the starting torque of the motor depends on it.

## Drugače: Korak za korakom s številkami

Calculate $\displaystyle \iint_D e^{-(x^2 + y^2)}\, dA$, where $D$ is the disc $x^2 + y^2 \le 4$.

1. **Choice of coordinates:** the region is a disc and the integrand depends only on $x^2 + y^2 = r^2$, so we use polar coordinates.
2. **Limits:** $0 \le r \le 2$, $0 \le \varphi \le 2\pi$.
3. **Integral:** $\int_0^{2\pi}\int_0^2 e^{-r^2}\, r\, dr\, d\varphi$. The factor $r$ from the Jacobian determinant is exactly the one that makes the integration possible.
4. **Substitution** $t = r^2$, $dt = 2r\, dr$: $\int_0^2 e^{-r^2} r\, dr = \frac{1}{2}\int_0^4 e^{-t}\, dt = \frac{1}{2}(1 - e^{-4})$.
5. **Angular part:** $\int_0^{2\pi} d\varphi = 2\pi$.
6. **Result:** $2\pi \cdot \frac{1}{2}(1 - e^{-4}) = \pi(1 - e^{-4}) = \pi \cdot 0.98168 = 3.084$.
7. **Sense check:** the integrand is at most $1$ and the area of the disc is $4\pi \approx 12.6$; since the integrand falls off quickly, the result is considerably smaller than this and close to the limit $\pi$ for the whole plane.

In Cartesian coordinates we would not be able to calculate this integral, since $\int e^{-x^2}\, dx$ is not an elementary function.

## Drugače: Bolj natančno

**Definition and existence.** Let $f$ be bounded on the rectangle $P$. For a partition $\mathcal D$ into rectangles $P_{ij}$ we define the lower and upper Darboux sums $s(\mathcal D) = \sum m_{ij}\, |P_{ij}|$ and $S(\mathcal D) = \sum M_{ij}\, |P_{ij}|$, where $m_{ij}$ and $M_{ij}$ are the infimum and supremum of $f$ on $P_{ij}$. The function is integrable if $\sup_{\mathcal D} s = \inf_{\mathcal D} S$. Every continuous function on $P$ is integrable, since it is uniformly continuous on a compact set: for every $\varepsilon > 0$ there is a $\delta > 0$ such that for a partition with diameters below $\delta$ the difference is $M_{ij} - m_{ij} < \varepsilon$, and therefore $S - s < \varepsilon\, |P|$. On a general bounded region $D$ we define the integral by extending $f$ by $0$ outside $D$; this is well defined if the boundary of $D$ has area $0$ (for example, if it consists of graphs of continuous functions).

**Fubini's theorem.** If $f$ is continuous on $P = [a, b] \times [c, d]$, the function $F(x) = \int_c^d f(x, y)\, dy$ is continuous and $\iint_P f\, dA = \int_a^b F(x)\, dx$. For discontinuous functions we require absolute integrability; without it the iterated integrals in different orders can be different.

**The change of variables formula.** Let $\Phi\colon D' \to D$ be a diffeomorphism (bijective, continuously differentiable, with a continuously differentiable inverse). A linear map with matrix $A$ maps a rectangle of area $|Q|$ to a parallelogram of area $|\det A|\,|Q|$. Since $\Phi$ is locally approximately linear, $\Phi(u + h) \approx \Phi(u) + D\Phi(u)\,h$, the area of a small rectangle around $u$ is multiplied by approximately $|\det D\Phi(u)| = |J(u)|$. Summing over the partition and taking the limit gives the formula $\iint_D f = \iint_{D'} (f \circ \Phi)\, |J|$. Polar coordinates are not bijective at $r = 0$, but this set has zero area and does not affect the integral.

**The Gaussian integral.** For the whole plane, the calculation from the section “Step by step” (radius $R$ instead of $2$) gives in the limit $R \to \infty$ the value $\iint_{\mathbb R^2} e^{-(x^2 + y^2)}\, dA = \pi$. By Fubini this is $\left(\int_{-\infty}^\infty e^{-x^2}\, dx\right)^2$, so
$$\int_{-\infty}^{\infty} e^{-x^2}\, dx = \sqrt{\pi}.$$
From this follows the normalisation constant $\frac{1}{\sigma\sqrt{2\pi}}$ of the normal distribution.

## Preveri se

? What is $\displaystyle \int_0^1 \int_0^2 xy\, dy\, dx$?
+ $1$
- $2$
- $\frac{1}{2}$
- $4$
> The integrand is a product, so $\int_0^1 x\, dx \cdot \int_0^2 y\, dy = \frac{1}{2} \cdot 2 = 1$.

? What is the area element in polar coordinates?
- $dr\, d\varphi$
+ $r\, dr\, d\varphi$
- $r^2\, dr\, d\varphi$
- $r\sin\varphi\, dr\, d\varphi$
> The Jacobian determinant of polar coordinates is $\cos\varphi \cdot r\cos\varphi - (-r\sin\varphi)\sin\varphi = r$.

? What is $\displaystyle \iint_D 1\, dA$, where $D$ is the disc $x^2 + y^2 \le 9$, calculated in polar coordinates?
- $3\pi$
- $6\pi$
+ $9\pi$
- $18\pi$
> $\int_0^{2\pi}\int_0^3 r\, dr\, d\varphi = 2\pi \cdot \frac{9}{2} = 9\pi$, which is the area of a circle of radius $3$. We get the result $6\pi$ if we forget the factor $r$.

? What is the volume element in spherical coordinates if $\vartheta$ is the angle from the positive $z$-axis?
- $r\, dr\, d\vartheta\, d\varphi$
- $r^2\, dr\, d\vartheta\, d\varphi$
+ $r^2\sin\vartheta\, dr\, d\vartheta\, d\varphi$
- $r\sin\vartheta\, dr\, d\vartheta\, d\varphi$
> The cell has edges $dr$, $r\, d\vartheta$ and $r\sin\vartheta\, d\varphi$, and their product is $r^2\sin\vartheta\, dr\, d\vartheta\, d\varphi$.

:::simboli
P | rectangle [a, b] × [c, d] (region of integration) | | |
f | function that we integrate | | | for f ≥ 0 the integral gives the volume under the graph
x, y | variables of integration (coordinates in the plane) | | |
d | upper limit for y on the rectangle | | | in dx, dy, dA also the differential symbol
A | area (dA is the area element) | | | in polar coordinates dA = r dr dφ
a, b | limits for x | | | a ≤ x ≤ b
c | lower limit for y on the rectangle | | |
D | region of integration in the plane | | |
\varphi_1 | lower limit for y (a function of x) | | | region of type I
\varphi_2 | upper limit for y (a function of x) | | | region of type I
T | solid in space (region of the triple integral) | | |
z | third coordinate (height) | | |
V | volume of the solid (dV is the volume element) | V = \iiint_T 1\, dV | |
g_1 | lower limit for z | | |
g_2 | upper limit for z | | |
J | Jacobian determinant | J = \frac{\partial(x, y)}{\partial(u, v)} | | |J| gives the enlargement of area; in polar coordinates J = r
u, v | new variables in the change of variables | | | x = x(u, v), y = y(u, v)
m | mass of the body | m = \iiint_T \rho\, dV | kg
\varphi | polar angle in the xy-plane | | | φ ∈ [0, 2π)
r | distance from the origin (polar or spherical coordinate) | | | r ≥ 0
\vartheta | angle from the positive z-axis (spherical coordinate) | | | ϑ ∈ [0, π]
e | Euler's number | | | e ≈ 2{,}718
\psi_1 | lower limit for x (a function of y) | | | region of type II
\psi_2 | upper limit for x (a function of y) | | | region of type II
\rho | density | | kg/m^3 | in the example ρ(r) = ρ₀(1 − r/R)
R | radius of the sphere | | m
:::
