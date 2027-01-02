---
izvirnik: 1a0ebbd0db5e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A jet of air strikes a flat wall at right angles and splits to the left and to the right. In a model without viscosity the flow is described by two functions: the potential $\varphi(x, y)$, whose gradient is the velocity, and the stream function $\psi(x, y)$, which is constant along streamlines. We can put both of them into one single complex function $F = \varphi + i\psi$.

A colleague on a project claims: “A complex function is just a pair of real ones. I take $\varphi = x^2 - y^2$ and $\psi = x^2 + y^2$. Both are polynomials, so $F$ is nicely differentiable and the flow is right.”

Let us test him at the point $(2, 1)$. A streamline must run in the direction of the velocity, that is, in the direction of the gradient of $\varphi$. The gradient of $\psi$ is perpendicular to the streamline, so the two gradients must be perpendicular to each other. In his case they are $(4, -2)$ and $(4, 2)$, and their dot product is $16 - 4 = 12$, not $0$. His “streamlines” therefore do not follow the velocity.

The polynomials are smooth, yet the pair is still no good. Between $\varphi$ and $\psi$ there must be some further relationship. We will discover it when we ask what a derivative with respect to a complex variable means at all. The same relationship governs the steady-state temperature in a plate and the electric potential in a charge-free region.

## Razlaga

**1. A function as a pair.** We write $z = x + iy$ and $f(z) = u(x, y) + i\,v(x, y)$. The real functions $u$ and $v$ are the **real part** and the **imaginary part** of the function $f$. Squaring gives
$$z^2 = (x + iy)^2 = x^2 - y^2 + 2ixy,$$
so $u = x^2 - y^2$ and $v = 2xy$.

*Hiter preizkus:* what are $u$ and $v$ at $z = 2 + i$? ($u = 3$ and $v = 4$, since $(2 + i)^2 = 3 + 4i$.)

**2. The complex derivative.** **Definition.** Let $f$ be defined in a neighbourhood of the point $z_0$. If the finite limit
$$f'(z_0) = \lim_{h \to 0} \frac{f(z_0 + h) - f(z_0)}{h},$$
exists, $f$ is **complex differentiable** at $z_0$. Here $h$ is a complex number. It may approach zero from any direction, and the limit must be the same for all ways of approaching. This is the entire difference from the real derivative.

**Definition.** A function is **holomorphic on an open set** $D$ if it is complex differentiable at every point of $D$. It is **holomorphic at a point** $z_0$ if it is differentiable in some whole neighbourhood of the point $z_0$. A function that is holomorphic on the whole plane $\mathbb{C}$ is **entire**.

The proofs of the rules for a sum, product, quotient and composition are the same as in the real case, so $(z^n)' = n z^{n-1}$. Polynomials are entire functions, and rational functions are holomorphic wherever the denominator is not zero.

For $f(z) = \bar z$ the difference quotient is $\frac{\bar h}{h}$. For real $h$ it equals $1$, for purely imaginary $-1$. The limit does not exist at any point.

*Hiter preizkus:* is $\operatorname{Re} z$ complex differentiable anywhere? (No. The quotient $\frac{\operatorname{Re} h}{h}$ equals $1$ for real $h$ and $0$ for imaginary.)

**3. The Cauchy–Riemann equations.** We denote a partial derivative by a subscript, for example $u_x = \frac{\partial u}{\partial x}$.

**Theorem (necessary condition).** If $f = u + iv$ is complex differentiable at $z_0$, then the partial derivatives of $u$ and $v$ exist at this point and
$$u_x = v_y, \qquad u_y = -v_x.$$

**Proof.** The limit is the same from all directions, so we calculate it along two of them. For real $h = s$ only $x$ changes:
$$f'(z_0) = u_x + i\,v_x.$$
For $h = is$ only $y$ changes. Since $\frac1i = -i$, we obtain
$$f'(z_0) = \frac{1}{i}\,(u_y + i\,v_y) = v_y - i\,u_y.$$
The expressions are equal, so their real and imaginary parts agree: $u_x = v_y$ and $v_x = -u_y$. $\square$

**Theorem (sufficient condition).** If $u$ and $v$ have first-order partial derivatives in a neighbourhood of $z_0$ that are continuous at $z_0$, and if the Cauchy–Riemann equations hold at $z_0$, then $f$ is complex differentiable at $z_0$ and $f'(z_0) = u_x + i\,v_x$.

**Proof.** Because the partial derivatives are continuous, $u$ and $v$ are differentiable at $z_0$. For $h = s + it$ the increment of $f$ is therefore
$$\Delta f = (u_x + i v_x)\,s + (u_y + i v_y)\,t + o(|h|).$$
By the equations, $u_y + i v_y = -v_x + i u_x = i\,(u_x + i v_x)$. Therefore
$$\Delta f = (u_x + i v_x)(s + it) + o(|h|).$$
We divide by $h$ and let $h \to 0$. What remains is $u_x + i v_x$. $\square$

Now we can assess the colleague's pair: $u_x = 2x$, $v_y = 2y$, $u_y = -2y$, $-v_x = -2x$. The equations hold only on the line $x = y$. No point on it has a disc around it in which they would hold everywhere. His $F$ is not holomorphic at any point. The right partner for the same potential is $\psi = 2xy$, that is $F = z^2$.

:::premisli
The function $f(z) = |z|^2 = x^2 + y^2$ is real and very smooth. Where is it complex differentiable and where is it holomorphic? First predict, then check with the Cauchy–Riemann equations.
---
Here $u = x^2 + y^2$ and $v = 0$. The equations require $2x = 0$ and $2y = 0$, so they hold only at $z = 0$. The partial derivatives are continuous, so $f$ is differentiable at $0$ and $f'(0) = 0$. But it is not holomorphic anywhere, not even at $0$, because it is not differentiable everywhere in any neighbourhood of zero.
:::

**4. What the derivative does to the picture.** Near $z_0$ we have $f(z_0 + h) \approx f(z_0) + f'(z_0)\,h$. Multiplication by the complex number $f'(z_0) \ne 0$ stretches a small vector $h$ by the factor $|f'(z_0)|$ and rotates it by the angle $\arg f'(z_0)$. It rotates all the vectors at the point equally, so the angles between curves are preserved. Such a map is **conformal**. Where $f'(z_0) = 0$, the argument fails: $z^2$ doubles angles at the point $0$.

Look at this on a tiny square with the letter F around the point $z_0 = 2 + i$. The sketch first shows $z^2$: there the derivative is $4 + 2i$, so the image of the square is enlarged and rotated. Compare the images of the blue side (a step to the right) and the orange one (a step upwards): there is still a right angle between them.

Before you choose another function, predict: where will the blue and the orange side point for $\bar z$, and where for $|z|^2$? Will the letter F still be readable? Then check with the buttons. Finally choose $z^2$ again and drag the square towards the point $0$, where the derivative is $0$.

:::skica kvadratek-in-slika/kvadratek
opis: Interactive sketch. On the left, in the z-plane, is a square with side 0.5 and the letter F around the point 2 + i, on the right its image at the same scale. The student chooses a function and drags the square. For z² the image around 3 + 4i is almost a square, rotated by 26.6° and stretched by the factor 4.47. For the conjugate of z it is the same size but reflected. For the square of the absolute value it is flattened into a line segment on the real axis.
:::

For $z^2$ the image away from a neighbourhood of zero is almost a square, rotated and enlarged, for $\bar z$ it is reflected, for $|z|^2$ flattened into a line segment. Of these three functions only $z^2$ is holomorphic.

The horizontal lines $v = d$ and the vertical lines $u = c$ intersect at right angles in the plane $w = u + iv$. If $f' \ne 0$, the curves $u(x, y) = c$ and $v(x, y) = d$ in the $z$-plane therefore also intersect at right angles. In a flow these are the **equipotentials** and the **streamlines**.

:::risba graf
opis: The first quadrant of the z-plane for the function z². The solid curve is the equipotential x² − y² = {c}, the dashed one the streamline 2xy = {d}. They intersect at right angles at the point ({sqrt((c+sqrt(c*c+d*d))/2):.2}; {d/(2*sqrt((c+sqrt(c*c+d*d))/2)):.2}). In the app, c and d are changed with the sliders.
x: 0 .. 4 | 1 | x
y: 0 .. 4 | 1 | y
enako: da
drsnik: c | 0 .. 5 | 1 | 3 | value of the potential c
drsnik: d | 1 .. 6 | 1 | 4 | value of the stream function d
f: sqrt(x^2-c) | modra debelo
f: d/(2*x) | oranžna črtkano | 0,1 .. 4
točka: sqrt((c+sqrt(c^2+d^2))/2); d/(2*sqrt((c+sqrt(c^2+d^2))/2)) | z | desno
podnapis: Solid: x² − y² = {c}. Dashed: 2xy = {d}. At the intersection z² = {c} + {d}i.
:::

Move the sliders and watch the angle at the intersection: it stays a right angle. The intersection is also the square root of the number $c + di$ in the first quadrant. For $c = 3$, $d = 4$ it is $2 + i$.

*Hiter preizkus:* by what angle does $z^2$ rotate a small vector at the point $z_0 = i$? (The derivative is $2i$, so by $90^\circ$; it doubles the length.)

**5. Harmonic functions.** **Definition.** A real function $u$ with continuous second partial derivatives is **harmonic** on an open set if it satisfies Laplace's equation there
$$u_{xx} + u_{yy} = 0.$$

**Theorem.** The real and imaginary parts of a holomorphic function are harmonic functions.

**Proof.** We use a fact that we do not prove here: a holomorphic function has derivatives of all orders, so the second partial derivatives of $u$ and $v$ are continuous. We differentiate the first equation with respect to $x$ and the second with respect to $y$:
$$u_{xx} = v_{yx}, \qquad u_{yy} = -v_{xy}.$$
The mixed derivatives are equal, so the sum is $0$. For $v$ we proceed in the same way. $\square$

Conversely: on a simply connected region (connected and without holes) every harmonic $u$ has a **harmonic conjugate** $v$ such that $u + iv$ is holomorphic. It is determined up to a real constant. We find it by integrating the Cauchy–Riemann equations, as in Example 2.

*Hiter preizkus:* can $x^2 + y^2$ be the real part of a holomorphic function? (No, the sum of the second derivatives is $4$.)

**6. The exponential function.** We define
$$e^z = e^x(\cos y + i \sin y).$$
Here $u = e^x \cos y$ and $v = e^x \sin y$. The equations hold everywhere: $u_x = e^x \cos y = v_y$ and $u_y = -e^x \sin y = -v_x$. Therefore $e^z$ is entire and $(e^z)' = u_x + i v_x = e^z$. We also have $e^{z + w} = e^z e^w$.

From the definition we read off $|e^z| = e^x$, so $e^z$ has no zeros. The angle $y$ repeats every $2\pi$, so $e^z$ has the period $2\pi i$.

*Hiter preizkus:* what is $e^{i\pi}$? ($-1$.)

**7. Sine and cosine.** We extend Euler's formula to all $z$:
$$\cos z = \frac{e^{iz} + e^{-iz}}{2}, \qquad \sin z = \frac{e^{iz} - e^{-iz}}{2i}.$$
The functions are entire, $(\sin z)' = \cos z$, $(\cos z)' = -\sin z$ and $\sin^2 z + \cos^2 z = 1$. The sine split into its parts is
$$\sin(x + iy) = \sin x \cosh y + i \cos x \sinh y.$$

:::premisli
For real numbers $|\cos x| \le 1$. From $\sin^2 z + \cos^2 z = 1$ someone might conclude that $|\cos z| \le 1$ also holds for every complex $z$. Where does the argument break down? Try $z = iy$.
---
We obtain $\cos(iy) = \frac{e^{-y} + e^{y}}{2} = \cosh y$, which grows without bound. The squares of complex numbers are not necessarily non-negative, so the sum $1$ does not bound an individual term: $\sin^2(iy) = -\sinh^2 y$.
:::

**8. Logarithm and power.** For $z \ne 0$ we look for all $w$ for which $e^w = z$. From $|e^w| = e^{\operatorname{Re} w}$ it follows that
$$\ln z = \ln|z| + i(\arg z + 2k\pi), \qquad k \in \mathbb{Z}.$$
There are infinitely many solutions. The **principal value** $\operatorname{Ln} z$ takes the argument $\operatorname{Arg} z \in (-\pi, \pi]$. It is holomorphic on the plane without the ray $(-\infty, 0]$, where $(\operatorname{Ln} z)' = \frac1z$. Across the ray the argument jumps by $2\pi$.

The general power is defined for $z \ne 0$ as $z^a = e^{a \ln z}$ and can have several values. We get the principal one with $\operatorname{Ln}$. For an integer $a$ there is only one value.

Where the functions are holomorphic:

| function | region | special feature |
|---|---|---|
| $e^z$ | $\mathbb{C}$ | period $2\pi i$ |
| $\sin z$, $\cos z$ | $\mathbb{C}$ | not bounded |
| $\frac1z$ | $\mathbb{C} \setminus \{0\}$ | without $z = 0$ |
| $\operatorname{Ln} z$ | $\mathbb{C} \setminus (-\infty, 0]$ | jump $2\pi i$ |

*Hiter preizkus:* what is $\operatorname{Ln}(-1)$? ($i\pi$, since $|-1| = 1$ and $\operatorname{Arg}(-1) = \pi$.)

## Rešeni primeri

### Example 1 (easier): a jet at a wall

Air flows towards the wall $y = 0$ and occupies the half-plane $y > 0$. In a model of incompressible flow without viscosity and vortices, near the stagnation point $F(z) = k z^2$ with $k = 15\,\mathrm{s^{-1}}$. Check that $F$ is holomorphic and find the velocity at the point $x = 0.02\,\mathrm{m}$, $y = 0.01\,\mathrm{m}$.

**Podatki:** $F(z) = k z^2$, $k = 15\,\mathrm{s^{-1}}$, $z = (0.02 + 0.01i)\,\mathrm{m}$, the velocity is the gradient of the potential $\varphi = \operatorname{Re} F$
**Iščemo:** the velocity components $v_x$, $v_y$ and the magnitude $|\vec v|$

:::formula
$F'(z) = \varphi_x + i\,\psi_x = \varphi_x - i\,\varphi_y = v_x - i\,v_y$
:::

**Rešitev:**

1. The parts are $\varphi = k(x^2 - y^2)$ and $\psi = 2kxy$.
2. The Cauchy–Riemann equations: $\varphi_x = 2kx = \psi_y$ and $\varphi_y = -2ky = -\psi_x$. The derivatives are continuous, so $F$ is entire.
3. The derivative is $F'(z) = 2kz$. At the given point: $2 \cdot 15 \cdot 0.02 = 0.6$ and $2 \cdot 15 \cdot 0.01 = 0.3$, so $F' = (0.6 + 0.3i)\,\mathrm{m/s}$.
4. Since $F' = v_x - i\,v_y$, we have $v_x = 0.6\,\mathrm{m/s}$ and $v_y = -0.3\,\mathrm{m/s}$. The sign makes sense: the air descends towards the wall and flows off to the side.
5. Magnitude: $|\vec v| = |F'| = \sqrt{0.6^2 + 0.3^2} \approx 0.67\,\mathrm{m/s}$.
6. Answer: at this point the air moves at a speed of approximately $0.67\,\mathrm{m/s}$, to the right and towards the wall.

### Example 2: heat flow in a steel plate

A thin steel plate is insulated on both faces, there are no heat sources in it, the state is steady, and the thermal conductivity is $\lambda = 50\,\mathrm{W/(m\,K)}$ everywhere. In the part under observation the temperature in °C is
$$T(x, y) = 40 + 3x^2 - 3y^2 + 4xy,$$
where $x$ and $y$ are in decimetres. Find the function $S$ whose level curves are the lines of heat flow, and the heat flux density at the point $(1, 1)$.

**Podatki:** $T = 40 + 3x^2 - 3y^2 + 4xy$ (°C; $x$, $y$ in dm), $\lambda = 50\,\mathrm{W/(m\,K)}$, the point $(1, 1)$
**Iščemo:** the harmonic conjugate $S$, the function $f(z) = T + iS$ and the magnitude of the heat flux density $q$

:::formula
$S_y = T_x$, $\quad S_x = -T_y$, $\quad q = \lambda\,|\nabla T| = \lambda\,|f'(z)|$
:::

**Rešitev:**

1. We check that the function is harmonic: $T_{xx} + T_{yy} = 6 - 6 = 0$. The conjugate exists because the plane has no holes.
2. From $S_y = T_x = 6x + 4y$, integrating with respect to $y$, we obtain $S = 6xy + 2y^2 + g(x)$. The “constant” may depend on $x$.
3. The second equation: $S_x = 6y + g'(x)$ must equal $-T_y = 6y - 4x$. Therefore $g'(x) = -4x$ and $g(x) = -2x^2 + C$.
4. We choose $C = 0$: $S = 6xy + 2y^2 - 2x^2$.
5. We write it in terms of $z$. On the real axis ($y = 0$) we have $f = 40 + 3x^2 - 2ix^2$, so we try $f(z) = 40 + (3 - 2i)z^2$. Expanding confirms both parts.
6. The derivative: $f'(z) = 2(3 - 2i)z$. At the point $z = 1 + i$ we have $f' = 10 + 2i$.
7. Magnitude of the gradient: $|f'| = \sqrt{10^2 + 2^2} = \sqrt{104} \approx 10.2$ kelvins per decimetre, that is $102\,\mathrm{K/m}$.
8. Heat flux density: $q = 50 \cdot 102 = 5100\,\mathrm{W/m^2}$.
9. Answer: the lines of heat flow are the curves $6xy + 2y^2 - 2x^2 = \text{const.}$, and the heat flux density at $(1, 1)$ is approximately $5.1\,\mathrm{kW/m^2}$. It flows in the direction $-\nabla T = (-10, 2)$, towards the colder part.

### Example 3 (harder): a potential without charge

A physicist, working in dimensionless units, models the electric potential in a charge-free plane region with the trial function
$$u(x, y) = e^{ax}\cos 3y + x^3 + b\,x y^2, \qquad a > 0.$$
Determine $a$ and $b$, find the holomorphic function $f$ with real part $u$ and value $f(0) = 1 + 2i$, and solve the equation $f(z) - z^3 = -8 + 2i$.

**Podatki:** $u = e^{ax}\cos 3y + x^3 + bxy^2$, $a > 0$, $f(0) = 1 + 2i$
**Iščemo:** $a$, $b$, $f(z)$ and all the solutions of the equation

:::formula
$u_{xx} + u_{yy} = 0$, $\quad v_y = u_x$, $\quad v_x = -u_y$, $\quad \ln w = \ln|w| + i(\arg w + 2k\pi)$
:::

**Rešitev:**

1. In a charge-free region the potential is harmonic. We calculate $u_{xx} + u_{yy} = (a^2 - 9)\,e^{ax}\cos 3y + (6 + 2b)\,x$.
2. The sum equals $0$ everywhere if and only if $a^2 = 9$ and $6 + 2b = 0$. Because $a > 0$, we have $a = 3$, and also $b = -3$.
3. $v_y = u_x = 3e^{3x}\cos 3y + 3x^2 - 3y^2$, so $v = e^{3x}\sin 3y + 3x^2 y - y^3 + g(x)$.
4. $v_x = 3e^{3x}\sin 3y + 6xy + g'(x)$, and at the same time $-u_y = 3e^{3x}\sin 3y + 6xy$. Therefore $g' = 0$ and $g = C$.
5. We put it together: $e^{3x}(\cos 3y + i \sin 3y) = e^{3z}$ and $x^3 - 3xy^2 + i(3x^2y - y^3) = z^3$. Therefore $f(z) = e^{3z} + z^3 + iC$.
6. The condition $f(0) = 1 + iC = 1 + 2i$ gives $C = 2$ and $f(z) = e^{3z} + z^3 + 2i$.
7. The equation simplifies to $e^{3z} = -8$. Solve it yourself.

:::premisli
Find all $z$ for which $e^{3z} = -8$. How many of them lie in the strip $0 \le \operatorname{Im} z < 2\pi$?
---
$3z = \ln 8 + i(\pi + 2k\pi)$. Since $\ln 8 = 3 \ln 2$, we have $z = \ln 2 + \frac{(2k+1)\pi}{3}\,i$, $k \in \mathbb{Z}$. There are three in the strip: their imaginary parts are $\frac{\pi}{3}$, $\pi$ and $\frac{5\pi}{3}$. The real equation $e^{3x} = -8$ has no solution.
:::

## Pogoste napake

- **“$u$ and $v$ are smooth, so $f$ is holomorphic.”** Smoothness guarantees differentiability in the real sense. The complex derivative also requires a link between $u$ and $v$. Remedy: check both Cauchy–Riemann equations, as with the colleague's pair.
- **“The equations hold at a point, so $f$ is holomorphic there.”** For $|z|^2$ they hold at $0$, but not around zero. Remedy: to be holomorphic a function needs a whole open neighbourhood, not a point or a line.
- **A lost minus sign.** Anyone who uses $u_y = v_x$ rejects even $z^2$, which is certainly differentiable. Remedy: test the equations on $z^2$, where $u_y = -2y$ and $v_x = 2y$.
- **The constant of integration as a number.** When integrating $v_y$ with respect to $y$, the “constant” is a function $g(x)$. Without it you would lose the term $-2x^2$ in Example 2.
- **Real habits with elementary functions.** The claims $|\cos z| \le 1$, “$e^z = -8$ has no solution” and “there is only one logarithm” are wrong in $\mathbb{C}$. Remedy: return to the definitions in terms of $e^z$ and take the period $2\pi i$ into account.

## Povzetek

- The **complex derivative** is the limit of $\frac{f(z_0+h) - f(z_0)}{h}$, the same for all ways $h \to 0$ in $\mathbb{C}$.
- A **holomorphic** function is differentiable at every point of an open set.
- The **Cauchy–Riemann equations** are necessary:

$$u_x = v_y, \qquad u_y = -v_x$$

- If the partial derivatives are also continuous, the equations are **sufficient** for differentiability and $f' = u_x + i v_x$.
- The real and imaginary parts of a holomorphic function are **harmonic**; where $f' \ne 0$, the curves $u = c$ and $v = d$ intersect at right angles.
- The **exponential function** has the period $2\pi i$ and no zeros; $\sin z$ and $\cos z$ are unbounded.
- The **logarithm** has infinitely many values:

$$\ln z = \ln|z| + i(\arg z + 2k\pi)$$

## Za izpit

You must be able to give:
- the definition of the complex derivative and the difference between “differentiable at a point” and “holomorphic at a point”;
- the Cauchy–Riemann equations as a necessary condition, with a proof along two directions;
- the sufficient condition with continuous partial derivatives and its proof;
- the proof that $u$ and $v$ are harmonic, and the procedure for the harmonic conjugate;
- the definitions of $e^z$, $\sin z$, $\cos z$, $\ln z$ and $\operatorname{Ln} z$ with the regions where they are holomorphic;
- why a holomorphic map preserves angles where $f' \ne 0$.

### Task 1

Air of density $\rho = 1.2\,\mathrm{kg/m^3}$ flows at a speed of $U = 10\,\mathrm{m/s}$ at right angles towards a long cylinder of radius $R$. In a model of incompressible flow without viscosity and without circulation, the complex potential for $|z| \ge R$ is
$$F(z) = U\left(z + \frac{R^2}{z}\right).$$
(a) Show that $F$ is holomorphic outside the cylinder and that the surface of the cylinder is a streamline. (b) Calculate the magnitude of the velocity on the surface at the point $z = Re^{i\theta}$ and find the stagnation points. (c) By how much does the pressure at the top of the cylinder differ from the pressure far in front of it? (d) At which angles $\theta$ is the speed on the surface equal to $U$?

**Rešitev:**

1. (a) $F$ is the sum of a polynomial and the function $\frac{UR^2}{z}$, which is holomorphic for $z \ne 0$. The point $0$ lies inside the cylinder, so $F$ is holomorphic outside it.
2. In polar form $z = re^{i\theta}$ we have $\frac{1}{z} = \frac1r(\cos\theta - i\sin\theta)$. The imaginary part is therefore $\psi = U\left(r - \frac{R^2}{r}\right)\sin\theta$.
3. At $r = R$ we have $\psi = 0$ for every $\theta$. The stream function is constant on the surface, so the surface is a streamline and air does not flow through it.
4. (b) $F'(z) = U\left(1 - \frac{R^2}{z^2}\right)$, and on the surface $F' = U(1 - e^{-2i\theta})$.
5. We take out the factor $e^{-i\theta}$: $1 - e^{-2i\theta} = e^{-i\theta}(e^{i\theta} - e^{-i\theta}) = 2i\,e^{-i\theta}\sin\theta$. Therefore $|\vec v| = |F'| = 2U|\sin\theta|$.
6. The speed is $0$ at $\theta = 0$ and $\theta = \pi$. The stagnation points are $z = R$ and $z = -R$.
7. (c) At the top $\theta = \frac{\pi}{2}$ and $|\vec v| = 2 \cdot 10 = 20\,\mathrm{m/s}$. Bernoulli's equation (we neglect the difference in height): $p - p_\infty = \frac{\rho}{2}\left(U^2 - 4U^2\right) = -\frac32 \rho U^2$.
8. $p - p_\infty = -1.5 \cdot 1.2 \cdot 10^2 = -180\,\mathrm{Pa}$. Answer: the pressure at the top is lower by $180\,\mathrm{Pa}$.
9. (d) $2|\sin\theta| = 1$ gives $\theta = 30^\circ, 150^\circ, 210^\circ, 330^\circ$. At these points the pressure in the model equals $p_\infty$.
10. Limitation of the model: behind a real cylinder the flow separates, so the calculated pressure at the rear side is not valid.

### Task 2

(a) State precisely the theorem that the Cauchy–Riemann equations are a necessary condition, and prove it. (b) Determine all the points at which $f(z) = z \operatorname{Re} z$ is complex differentiable, and find out where it is holomorphic. (c) Prove: if $f$ is holomorphic on a connected open set $D$ and takes only real values, it is constant.

**Rešitev:**

1. (a) Theorem: if $f = u + iv$ is complex differentiable at $z_0$, then $u_x, u_y, v_x, v_y$ exist at $z_0$ and $u_x = v_y$, $u_y = -v_x$ hold.
2. Proof: the limit of the difference quotient exists, so it is the same along $h = s \in \mathbb{R}$ and along $h = is$. The first gives $u_x + iv_x$, the second $\frac1i(u_y + iv_y) = v_y - iu_y$. Comparing the real and imaginary parts gives the equations.
3. (b) $f = (x + iy)x = x^2 + ixy$, so $u = x^2$ and $v = xy$.
4. The derivatives: $u_x = 2x$, $v_y = x$, $u_y = 0$, $v_x = y$. The equations $2x = x$ and $0 = -y$ give $x = 0$, $y = 0$.
5. For $z \ne 0$ the necessary condition does not hold, so $f$ is not differentiable there. At $0$ the partial derivatives are continuous and the equations hold, so it is differentiable, $f'(0) = 0$. Check directly: $\frac{h \operatorname{Re} h}{h} = \operatorname{Re} h \to 0$.
6. It is differentiable at only one point, so it is not holomorphic anywhere.
7. (c) If the values are real, $v = 0$ on $D$. By the equations $u_x = v_y = 0$ and $u_y = -v_x = 0$ everywhere on $D$.
8. Therefore $u$ is constant along every horizontal and vertical line segment in $D$. In a connected open set any two points can be joined by a polygonal chain of such segments, so $u$ is constant on $D$, and with it $f$. $\square$
9. Connectedness is necessary: on two separate discs $f$ can be $0$ on the first and $1$ on the second.

### Task 3

Light of wavelength $\lambda = 600\,\mathrm{nm}$ (in air) falls from glass with refractive index $n_1 = 1.5$ onto the boundary with air ($n_2 = 1$) at an angle $\alpha$ for which $\sin\alpha = \frac56$. (a) Show that the law of refraction requires $\sin\beta = \frac54$ and find all the complex solutions $\beta$. (b) Calculate $\cos\beta$. (c) The field in air is proportional to $e^{ik(x\sin\beta + y\cos\beta)}$, where $k = \frac{2\pi}{\lambda}$ and $y > 0$ is the distance from the boundary. Choose the solution that decays with distance and determine the distance at which the amplitude falls to $\frac1e$ of its initial value.

**Rešitev:**

1. (a) $n_1 \sin\alpha = n_2 \sin\beta$ gives $\sin\beta = 1.5 \cdot \frac56 = 1.25$. There is no real angle, since a real sine is at most $1$: total internal reflection occurs.
2. Let $w = e^{i\beta}$. From $\frac{1}{2i}\left(w - \frac1w\right) = \frac54$ we obtain the quadratic equation $w^2 - \frac52 i\,w - 1 = 0$.
3. The discriminant is $-\frac{25}{4} + 4 = -\frac94$, so $w = \frac12\left(\frac52 i \pm \frac32 i\right)$. The solutions are $w = 2i$ and $w = \frac{i}{2}$.
4. The logarithm: $i\beta = \ln 2 + i\left(\frac\pi2 + 2m\pi\right)$ or $i\beta = -\ln 2 + i\left(\frac\pi2 + 2m\pi\right)$. We divide by $i$: $\beta = \frac\pi2 + 2m\pi \mp i\ln 2$, $m \in \mathbb{Z}$.
5. (b) $\cos\beta = \frac12\left(w + \frac1w\right)$. For $w = 2i$ we have $\cos\beta = \frac12\left(2i - \frac{i}{2}\right) = \frac34 i$, for $w = \frac{i}{2}$ we have $-\frac34 i$. Check: $\frac{25}{16} - \frac{9}{16} = 1$.
6. (c) For $\cos\beta = \frac34 i$ we have $e^{iky\cos\beta} = e^{-\frac34 ky}$, which decays. The other solution would grow with distance, so we reject it.
7. The amplitude falls to $\frac1e$ at $\frac34 k y = 1$: $y = \frac{4}{3k} = \frac{2\lambda}{3\pi}$.
8. $y = \frac{2 \cdot 600}{3\pi} \approx 127\,\mathrm{nm}$. Answer: the amplitude of the field in air falls to $\frac1e$ at a distance of about $127\,\mathrm{nm}$. The complex “angle” is a notation for waves that decay exponentially near the boundary.

## Drugače: Na sliki

Think of $f$ as a map. On sheet $z$ you draw a fine square grid, and the function moves every point to sheet $w$.

For a holomorphic function with $f' \ne 0$, a tiny square on sheet $w$ is again almost a square: enlarged and rotated. For an arbitrary smooth pair $u$, $v$ it can be stretched into a parallelogram. The Cauchy–Riemann equations say exactly this: the image of a step in the $y$-direction is the image of a step in the $x$-direction, rotated by $90^\circ$ to the left and equally long.

The function $\bar z$ keeps squares square but reflects them. The sense of rotation is reversed, so $\bar z$ is not holomorphic. Equal lengths and right angles alone are therefore not enough, the orientation must be preserved as well.

## Drugače: Uporaba v stroki

**Mechanical and energy engineering.** A conformal map turns a circle into a profile similar to an aircraft wing (the Joukowski transformation). The flow around the cylinder from Task 1 is thus transferred to the flow around the profile, because a composition of holomorphic functions remains holomorphic.

**Mechatronics.** The motion of a robot or a ship in a plane can be guided with a harmonic potential: the target attracts, an obstacle repels. A non-constant harmonic function has no local extrema in the interior of a region, so the vehicle does not get stuck in a local minimum away from the target. It can, however, come to rest at a saddle point.

**Computer science.** Iterating the holomorphic function $z^2 + c$ draws the Mandelbrot set. Angle-preserving maps are also used when applying textures to surfaces, because the pattern is not distorted on a small scale.

## Drugače: Bolj natančno

**The derivative with respect to $\bar z$.** We introduce $\frac{\partial f}{\partial \bar z} = \frac12\left(f_x + i f_y\right)$. The Cauchy–Riemann equations together are equivalent to the condition $\frac{\partial f}{\partial \bar z} = 0$. Informally: in an expression in terms of $z$ and $\bar z$, $\bar z$ does not appear. This is why $z \operatorname{Re} z = \frac12(z^2 + z \bar z)$ is not holomorphic.

**Polar coordinates.** For $r > 0$ the equations read $r\,u_r = v_\theta$ and $u_\theta = -r\,v_r$. With them you quickly check $\operatorname{Ln} z$: $u = \ln r$, $v = \theta$.

**The equations at a single point are not sufficient without an additional condition.** Take $f(z) = \frac{z^5}{|z|^4}$ for $z \ne 0$ and $f(0) = 0$. On the real axis $f(x) = x$, on the imaginary axis $f(iy) = iy$. At $0$ we therefore have $u_x = v_y = 1$ and $u_y = v_x = 0$, so the equations hold. But for $h = |h|e^{i\theta}$ we have $\frac{f(h)}{h} = e^{4i\theta}$. On the axes we get $1$, on the diagonal $\theta = \frac\pi4$ we get $-1$. The limit of the quotient therefore does not exist and $f$ is not differentiable at $0$. This does not violate the theorem on the sufficient condition: the partial derivatives are not continuous at $0$.

**The power of being holomorphic.** A function that is complex differentiable once on an open set has derivatives of all orders there and is the sum of its Taylor series in a neighbourhood of every point. For real functions this is not true: $x|x|$ has a first derivative everywhere, but no second derivative at $0$.

## Preveri se

? The functions $u$ and $v$ have continuous partial derivatives on an open set $D$. Which statement is correct?
- $f = u + iv$ is holomorphic on $D$ because $u$ and $v$ are smooth.
~ Continuous partial derivatives guarantee only real differentiability. A counterexample is $\bar z$.
+ $f = u + iv$ is holomorphic on $D$ if and only if $u_x = v_y$ and $u_y = -v_x$ hold everywhere on $D$.
- $f = u + iv$ is holomorphic on $D$ if and only if $u_x = v_y$ and $u_y = v_x$ hold everywhere on $D$.
~ The minus sign is missing in the second equation. For $z^2$ we have $u_y = -2y$ and $v_x = 2y$.
> When the partial derivatives are continuous, the necessary and the sufficient condition combine into “if and only if”.

? The picture shows the point $z_0$. By what angle (in degrees, between $0$ and $360$, in the positive direction) does the map $f(z) = z^2$ rotate small vectors at this point?
:::risba skica
opis: The complex plane with a grid. The point z₀ lies one unit to the left of the origin and one unit above the real axis.
območje: -2,4; -0,8 .. 1,6; 2
enota: 70
mreža: da
puščica: -2,3; 0 -> 1,4; 0
napis: 1,4; 0,25 | Re | sredina
puščica: 0; -0,7 -> 0; 1,8
napis: 0,3; 1,75 | Im | sredina
točka: 0; 0 | 0 | desno pod
točka: 1; 0 | 1 | pod
točka: 0; 1 | i | desno
točka: -1; 1 | z_0 | levo nad | modra
:::
= 135 | 0.5
~ 270 | This is the argument of the image $f(z_0) = -2i$, not of the derivative.
~ 45 | The angle $\arctan$ without taking the quadrant into account is not right: $f'(z_0)$ lies in the second quadrant.
> $z_0 = -1 + i$, $f'(z_0) = 2z_0 = -2 + 2i$. Its argument is $135^\circ$, and the stretching factor is $2\sqrt2$.

? A student considers $f(z) = x^2 + i y^2$: “(1) $u_x = 2x$, $v_y = 2y$, $u_y = v_x = 0$. (2) The equations hold exactly on the line $y = x$. (3) The derivatives are continuous, so $f$ is differentiable on the line. (4) Therefore $f$ is holomorphic on the line.” Which step is wrong?
- step 2
~ The second equation holds everywhere ($0 = 0$), the first requires $2x = 2y$. The line is determined correctly.
- step 3
~ Continuous partial derivatives and valid equations at a point are sufficient for differentiability at that point.
+ step 4
> To be holomorphic, a function must be differentiable in an open neighbourhood. No neighbourhood of a point on the line lies entirely on the line, so $f$ is not holomorphic anywhere.

? Order the numbers by absolute value from the smallest to the largest.
1. $\sin \pi$
2. $e^{-1 + 5i}$
3. $e^{10i}$
4. $\cos(2i)$
5. $e^{3 + i}$
> The absolute values are $0$; $e^{-1} \approx 0.37$; $1$; $\cosh 2 \approx 3.76$ and $e^3 \approx 20.1$. For $e^z$ only the real part matters, while the cosine grows in the direction of the imaginary axis.

? A mechatronics engineer calibrates sensors on a thin homogeneous plate, insulated on its faces, without heat sources, in the steady state. Which expression for the temperature (in °C, coordinates dimensionless) can be the right one?
- $T = 50 + 10\,e^{-2y}\sin x$
~ The second derivative with respect to $y$ brings a factor of $4$, with respect to $x$ a factor of $-1$. The sum is not $0$, the exponents must match.
+ $T = 50 + 10\,e^{-y}\sin x$
- $T = 50 + 2x^2 + 2y^2$
~ The function is smooth, but the sum of the second derivatives is $8$. This would correspond to a plate with a heat sink.
> The steady-state temperature without sources is harmonic. Here $T_{xx} = -10e^{-y}\sin x$ and $T_{yy} = 10e^{-y}\sin x$, and the sum is $0$.

<<RACUN
enako: (x^2-y^2)^2+(2*x*y)^2 | (x^2+y^2)^2
vrednost: 2*15*0.02 | 0.6
vrednost: sqrt(0.6^2+0.3^2) | 0.67
odvod: 40+3*x^2-3*y^2+4*x*y | x | 6*x+4*y
odvod: 40+3*x^2-3*y^2+4*x*y | y | -6*y+4*x
odvod: 6*x*y+2*y^2-2*x^2 | x | 6*y-4*x
vrednost: sqrt(104) | 10.2
vrednost: 50*102 | 5100
odvod: e^(3*x)*sin(3*y)+3*x^2*y-y^3 | x | 3*e^(3*x)*sin(3*y)+6*x*y
odvod: e^(3*x)*cos(3*y)+x^3-3*x*y^2 | y | -3*e^(3*x)*sin(3*y)-6*x*y
resi: 6+2*b=0 | b | -3
vrednost: ln(8)-3*ln(2) | 0
vrednost: -1.5*1.2*10^2 | -180
vrednost: 1.5*5/6 | 1.25
vrednost: 1200/(3*pi) | 127.3
vrednost: cosh(2) | 3.76
>>

:::simboli
z | complex variable | z = x + iy | | in a flow, the position of a point in the plane
x | real part of the number $z$
y | imaginary part of the number $z$
i | imaginary unit | i^2 = -1
e | base of the natural logarithm | | | $e \approx 2.718$
f | complex function | f = u + iv
u | real part of the function $f$
v | imaginary part of the function $f$ | | | harmonic conjugate of $u$
u_x, u_y | partial derivatives of the real part
v_x, v_y | partial derivatives of the imaginary part | | | in a flow, the velocity components
u_{xx}, u_{yy} | second partial derivatives of the real part
v_{yx}, v_{xy} | mixed derivatives of the imaginary part
f' | complex derivative | f' = u_x + i v_x
z_0 | point at which we differentiate
h | complex increment | h = s + it
s | real part of the increment
t | imaginary part of the increment
\Delta f | increment of the function
o | term that is negligible compared with $\lvert h\rvert$
w | complex number, another variable | | | for the logarithm the value sought, in Task 3 $e^{i\beta}$
k | integer (branch of the logarithm) | | | in Example 1 the constant of the jet, in Task 3 the wavenumber
F | complex potential | F = \varphi + i\psi | m^2/s
F' | complex velocity | F' = v_x - i\,v_y | m/s
\varphi | velocity potential | | m^2/s
\varphi_x, \varphi_y | partial derivatives of the potential | | m/s
\psi | stream function | | m^2/s | constant along streamlines
\psi_x | partial derivative of the stream function | | m/s
T | temperature of the plate | | {}^\circ C
T_x, T_y | partial derivatives of the temperature | | K/dm
S | harmonic conjugate of the temperature | | K | its level curves are the lines of heat flow
S_x, S_y | partial derivatives of the function $S$ | | K/dm
q | heat flux density | q = \lambda\,\lvert\nabla T\rvert | W/m^2
\lambda | thermal conductivity | | W/(m\,K) | in Task 3 the wavelength
a | parameter of the exponent in the potential
b | parameter of the polynomial in the potential
U | speed of the oncoming air | | m/s
R | radius of the cylinder | | m
:::
