---
izvirnik: a1ea4634c94b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The mean daily temperature of the ground surface is lowest in the middle of January and highest in the middle of July. The designer of a heat pump is drilling into the ground and wants to know what happens deeper down. Before you read on, guess: in which month is the ground coldest at a depth of $7\,\mathrm{m}$?

The answer is surprising: approximately in **July**. Winter travels down from the surface so slowly that it reaches this depth only in summer, and on the way it weakens almost completely. (The calculation applies to moist, homogeneous ground and is in Example 4.)

Here temperature is not a function of one variable. It depends on depth **and** time, and a law of nature links the derivatives with respect to both. Such an equation is called a partial differential equation. The same equation describes the spreading of a pollutant in the ground, and a relative of it describes the pressure surge (water hammer) in the penstock of a power station.

## Razlaga

### From a balance to the heat equation

Take a rod with cross-section $S$ and an insulated lateral surface. Let $u(x, t)$ be the temperature at position $x$ at time $t$. The internal energy of a piece of length $\Delta x$ changes only because of the heat flow through the two cross-sections:

$$\rho c_pS\,\Delta x\,\frac{\partial u}{\partial t} \approx S\left(j(x) - j(x + \Delta x)\right)$$

We divide by $S\,\Delta x$ and let $\Delta x$ tend to zero, then insert Fourier's law $j = -\lambda\frac{\partial u}{\partial x}$. For constant $\rho$, $c_p$, $\lambda$ and without sources, what remains is the **heat equation** or **diffusion equation**:

$$\frac{\partial u}{\partial t} = a\,\frac{\partial^2u}{\partial x^2}$$

Here $a = \frac{\lambda}{\rho c_p}$ is the **thermal diffusivity** in $\mathrm{m^2/s}$. The same equation holds for the concentration of a dissolved substance, except that $a$ is replaced by the **diffusion coefficient** $D$.

*Preizkus: at some moment the profile is a parabola opening downwards. Is the rod warming up or cooling down there?* The second derivative is negative, so it is cooling down.

### The string and the wave equation

A string with linear density $\mu$ is stretched by a force $F$ and is displaced slightly, $u(x, t)$. In the transverse direction a piece $\Delta x$ is acted on by the difference of the vertical components of the force, which for small gradients is $F\frac{\partial u}{\partial x}$ at each end. Newton's law gives

$$\frac{\partial^2u}{\partial t^2} = c^2\,\frac{\partial^2u}{\partial x^2}, \quad c = \sqrt{\frac{F}{\mu}}$$

This is the **wave equation**. The equations for longitudinal waves in a rod ($c = \sqrt{E/\rho}$), for pressure in a pipe and for voltage on a lossless line have the same form.

*Preizkus: how does curvature affect a string?* For heat it determines the **rate** of change, for a string the **acceleration**. That is why a string overshoots its straight position, while a sine-shaped hump of temperature between cold ends settles without oscillating.

### When nothing changes any more

In the plane, the heat equation has $a\left(\frac{\partial^2u}{\partial x^2} + \frac{\partial^2u}{\partial y^2}\right)$ on the right-hand side. In the steady state the left-hand side is zero and what remains is **Laplace's equation**

$$\frac{\partial^2u}{\partial x^2} + \frac{\partial^2u}{\partial y^2} = 0$$

It is satisfied by the steady-state temperature, the electric potential in empty space and the hydraulic head in steady groundwater flow through homogeneous soil that is equally permeable to water in all directions. Its twice continuously differentiable solutions are **harmonic functions**.

### Order, linearity and type

We write derivatives more briefly with subscripts: $u_t$, $u_{xx}$, $u_{xy}$.

**Definition.** The **order** of an equation is the order of its highest derivative. An equation is **linear** if it has the form $\mathcal L u = f$, where the operator satisfies $\mathcal L(\alpha u + \beta v) = \alpha\mathcal Lu + \beta\mathcal Lv$, and **homogeneous** if in addition $f = 0$. For the heat equation $\mathcal Lu = u_t - au_{xx}$. A **classical solution** has all the derivatives that occur continuous and satisfies the equation at every point of the region.

For a homogeneous linear equation, sums of solutions and their multiples are again solutions. This is **superposition**; everything that follows rests on it.

**Definition.** The equation $Au_{xx} + 2Bu_{xy} + Cu_{yy} + \dots = 0$, where the lower-order terms are omitted, is at a given point

- **hyperbolic** if $B^2 - AC > 0$,
- **parabolic** if $B^2 - AC = 0$ and not all three coefficients are zero,
- **elliptic** if $B^2 - AC < 0$.

In equations with time, $t$ plays the role of the second variable.

| equation | type | disturbances |
|---|---|---|
| wave | hyperbolic | travel |
| heat | parabolic | are smoothed out |
| Laplace | elliptic | there is no time |

*Preizkus: of what type is $u_{xx} + 4u_{xy} + u_{yy} = 0$?* $B = 2$, so $4 - 1 = 3 > 0$, hyperbolic.

### Which data determine the solution

The general solution of an ordinary differential equation contains free constants, but here it contains free functions. We therefore add:

- an **initial condition**: for the heat equation the profile $u(x, 0)$, for the wave equation the displacement $u(x, 0)$ and the velocity $u_t(x, 0)$;
- **boundary conditions** at both ends: a prescribed value (**Dirichlet**), a prescribed derivative, that is, a flux (**Neumann**), or a combination of the two, for example heat transfer to air (**Robin**).

An insulated end of a rod means $u_x = 0$, and an end in ice water means $u = 0\,^\circ\mathrm{C}$ if the metal surface adapts almost completely to the water.

**Definition (Hadamard).** A problem is **well posed** if (1) a solution exists, (2) it is unique and (3) it depends continuously on the data: a small error in the data causes a small error in the solution. What is small is determined by the chosen measure, for example the largest deviation.

Under the usual smoothness requirements, the following are well posed: the heat equation with one initial condition and one condition at each boundary, the wave equation with two initial conditions and one condition at each boundary, and Laplace's equation with a Dirichlet condition along the whole boundary of a bounded region. If only the flux is prescribed along the whole boundary, the solution of Laplace's equation is determined up to a constant, and the total flux through the boundary must be zero.

### Separation of variables

Let us solve $u_t = au_{xx}$ on $0 < x < L$ with $u(0, t) = u(L, t) = 0$ and $u(x, 0) = f(x)$.

**Derivation.** First we look only for solutions of the form $u = X(x)T(t)$. We substitute and divide by $aXT$:

$$\frac{T'(t)}{aT(t)} = \frac{X''(x)}{X(x)}$$

The left-hand side depends only on $t$, the right-hand side only on $x$. Both are therefore equal to the same constant $\kappa$.

The boundary conditions give $X(0) = X(L) = 0$. We multiply the equation $X'' = \kappa X$ by $X$ and integrate; after integration by parts, in which the boundary term vanishes because of $X(0) = X(L) = 0$, we have

$$-\int_0^L X'(x)^2\,\mathrm dx = \kappa\int_0^L X(x)^2\,\mathrm dx$$

For non-zero $X$ we have $\kappa < 0$, since $\kappa = 0$ would mean $X' = 0$ and, because of the boundary, $X = 0$. We write $\kappa = -k^2$. The solution $X = \sin kx$ satisfies the condition $X(L) = 0$ only for

$$k_n = \frac{n\pi}{L}, \quad n = 1, 2, 3, \dots$$

The equation for $T$ gives $T = e^{-ak_n^2t}$. We multiply the solutions obtained by coefficients $b_n$ and add them up:

$$u(x, t) = \sum_{n=1}^\infty b_n\sin\frac{n\pi x}{L}\,e^{-a(n\pi/L)^2t}$$

At $t = 0$ this is the Fourier sine series of the initial profile, so

$$b_n = \frac2L\int_0^L f(x)\sin\frac{n\pi x}{L}\,\mathrm dx$$

$\blacksquare$

**Theorem.** If $f$ is continuous and piecewise continuously differentiable and $f(0) = f(L) = 0$, then the sum of this series is continuous for $t \ge 0$, infinitely differentiable for $t > 0$ and solves the problem.

**Proof (the core).** In this case $\sum|b_n|$ converges, so the Weierstrass test gives uniform convergence for $t \ge 0$. For $t \ge t_0 > 0$ the terms of the derivatives acquire powers of $n$, but the exponential function $e^{-a(n\pi/L)^2t_0}$ outweighs them. We may differentiate the series term by term, and each term satisfies the equation. $\blacksquare$

The key to the picture is the $n^2$ in the exponent. Fine details of the profile disappear quickly, and the first sine persists the longest if $b_1 \ne 0$. With a uniform initial temperature of $1$ and boundaries at $0$ it looks like this:

:::risba graf
opis: Temperature profile of a plate that initially has temperature 1 everywhere, with the boundaries at 0. Horizontally is the position x/L from 0 to 1, vertically the temperature. The chosen time is at/L² = {s}. At 0.01 the middle is still flat and close to 1, at 0.05 it is approximately 0.77 in the middle and the profile already resembles a sine, at 0.2 approximately 0.18.
x: 0 .. 1 | 0,2 | x/L
y: 0 .. 1,2 | 0,2 | temperature
drsnik: s | 0,01 .. 0,3 | 0,01 | 0,05 | dimensionless time at/L²
f: 1,27324*(sin(3,14159*x)*exp(-9,8696*s) + sin(9,42478*x)*exp(-88,8264*s)/3 + sin(15,70796*x)*exp(-246,740*s)/5 + sin(21,99115*x)*exp(-483,611*s)/7 + sin(28,27433*x)*exp(-799,438*s)/9) | oranžna debelo
podnapis: Cooling of a plate at at/L² = {s}
:::

*Preizkus: we replace the plate with one twice as thick. How much time does it need to reach the same profile?* Only $at/L^2$ appears, so four times as much.

**Other boundaries.** With both ends insulated we obtain cosines and an additional constant solution; this is the mean temperature, which is conserved. If the boundaries are at different constant temperatures, we first subtract the steady-state solution from $u$. The difference has homogeneous boundaries and the separation works.

:::premisli
A cook wants to calculate, from today's temperature profile of a piece of meat, what the profile was an hour ago. Into the solution of the heat equation, a series with the terms $b_n\sin\frac{n\pi x}{L}\,e^{-a(n\pi/L)^2t}$, he inserts $t = -1\,\mathrm h$. Why does even a tiny measurement error ruin the result?
---
For negative time the exponents are reversed. The term with $n = 10$ is increased by the factor $e^{100\,a(\pi/L)^2|t|}$, an exponent a hundred times larger than for the first term. An invisible ripple in the measurement therefore outgrows the true profile. The solution does not depend continuously on the data: the backward heat problem is ill posed.
:::

### A wave without a series: d'Alembert

For an unbounded string we can do without separation. We introduce $\xi = x + ct$ and $\eta = x - ct$. By the chain rule

$$u_{tt} - c^2u_{xx} = -4c^2u_{\xi\eta}$$

The equation $u_{\xi\eta} = 0$ tells us that $u$ is the sum of a function of $\xi$ and a function of $\eta$:

$$u(x, t) = G(x + ct) + F_1(x - ct)$$

The first part moves to the left without changing its shape, the second to the right.

**Theorem (d'Alembert).** Let $\varphi$ be twice and $\psi$ once continuously differentiable on the whole axis. The problem $u_{tt} = c^2u_{xx}$, $u(x, 0) = \varphi(x)$, $u_t(x, 0) = \psi(x)$ has exactly one classical solution

$$u(x, t) = \frac{\varphi(x - ct) + \varphi(x + ct)}{2} + \frac{1}{2c}\int_{x-ct}^{x+ct}\psi(s)\,\mathrm ds$$

**Proof.** The initial conditions are $G + F_1 = \varphi$ and $c(G' - F_1') = \psi$. We integrate the second one, $G - F_1 = \frac1c\int_0^x\psi\,\mathrm ds + C$, solve for $G$ and $F_1$ and insert $x \pm ct$. The constant $C$ cancels. Since every solution is the sum of $G$ and $F_1$, there is no other solution. $\blacksquare$

:::risba graf
opis: An unbounded string that is initially raised by 1 in the shape of a bell and released. The displacement ct = {s} is shown. From a displacement of about 2 onwards there are two separate bells with a height of about 0.5, one moving to the left and the other to the right; for smaller displacements they still overlap. The solid blue curve is the string, the dashed grey one the initial position.
x: -6 .. 6 | 2 | x
y: 0 .. 1,2 | 0,2 | displacement
drsnik: s | 0 .. 4 | 0,25 | 3 | distance travelled ct
f: exp(-x^2) | siva črtkano
f: 0,5*exp(-(x-s)^2) + 0,5*exp(-(x+s)^2) | modra debelo
podnapis: The initial displacement splits into halves, ct = {s}
:::

The value at the point $(x, t)$ depends only on the data on the interval $[x - ct, x + ct]$. A disturbance therefore spreads at a **finite** speed. At a fixed end the wave is reflected **inverted**, at a free end it is not inverted; this satisfies the condition $u = 0$ or $u_x = 0$ respectively.

Let us now run the same initial profile through the heat equation and the wave equation. First predict what happens to the corners in the rod and what on the string. Then change the conditions at the ends and draw your own profile as well.

:::skica vogali-in-val/profil
opis: Interactive sketch. On the left is the temperature of a rod, on the right the displacement of a string, both with the same initial profile, at the start a triangle with its vertex at 0.3 of the length and height 0.9. The student predicts the fate of the corners and starts both equations. In the rod the corner disappears immediately and the profile evens out. On the string the corner splits into two, which travel in opposite directions and are reflected at the ends; when the wave has travelled two string lengths, the profile is again as it was at the start. The conditions at the ends can be changed, and the profile can be drawn.
:::

### It is hottest at the start or on the boundary

**Theorem (maximum principle).** Let $u$ be continuous on $0 \le x \le L$, $0 \le t \le \tau$ and let it satisfy $u_t = au_{xx}$ for $0 < x < L$, $0 < t \le \tau$. Then it attains its largest value at $t = 0$ or on the boundary $x = 0$ or $x = L$.

**Proof.** Let $M$ be the largest value of $u$ on this part of the boundary and let $w = u - \varepsilon t$ with $\varepsilon > 0$. We have $w_t - aw_{xx} = -\varepsilon < 0$. If $w$ attained its maximum at an interior point or at $t = \tau$, we would have $w_t \ge 0$ and $w_{xx} \le 0$ there, so $w_t - aw_{xx} \ge 0$, which is a contradiction. Therefore $w \le M$ everywhere and $u \le M + \varepsilon\tau$. As $\varepsilon$ tends to zero, $u \le M$ follows. $\blacksquare$

**Consequence.** Solutions with the same initial and boundary data are equal: we apply the theorem to their difference and to the opposite difference, which have the value $0$ on the boundary. If the data differ by at most $\delta$, the solutions also differ by at most $\delta$.

The same principle holds for Laplace's equation on a bounded region: the maximum and the minimum are on the boundary. It does not hold for the wave equation; for strings, uniqueness follows from the conserved energy (Task 3).

:::premisli
The steady-state temperature in a plate without sources satisfies Laplace's equation. A sensor in the interior shows $70\,^\circ\mathrm{C}$, while all the temperatures on the boundary are between $20\,^\circ\mathrm{C}$ and $60\,^\circ\mathrm{C}$. What do you conclude?
---
At least one assumption does not hold. In the steady state without sources the interior cannot be hotter than the hottest part of the boundary. Perhaps there is a heat source in the plate, the state is not steady yet, or the sensor gives a wrong reading.
:::

## Rešeni primeri

### Example 1 (easier): a rod between ice baths

An aluminium rod of length $L = 0.20\,\mathrm{m}$ has an insulated lateral surface, and its ends are at $0\,^\circ\mathrm{C}$ all the time. Initially the temperature in $^\circ\mathrm{C}$ is $f(x) = 60\sin\frac{\pi x}{L} + 20\sin\frac{3\pi x}{L}$. For aluminium $a = 9.7 \cdot 10^{-5}\,\mathrm{m^2/s}$. Write down $u(x, t)$ and calculate the temperature in the middle at the start and after $30\,\mathrm{s}$.

**Podatki:** $L = 0.20\,\mathrm{m}$, $a = 9.7 \cdot 10^{-5}\,\mathrm{m^2/s}$, $b_1 = 60$, $b_3 = 20$, $t = 30\,\mathrm{s}$
**Iščemo:** $u(x, t)$, the temperatures in the middle

:::formula
$u = \displaystyle\sum b_n\sin\frac{n\pi x}{L}\,e^{-a(n\pi/L)^2t}$
:::

**Rešitev:**

1. The initial profile is already a finite sine series. There is no need to integrate: $b_1 = 60$, $b_3 = 20$, the other coefficients are zero.
2. In the middle $\sin\frac{\pi}{2} = 1$ and $\sin\frac{3\pi}{2} = -1$. At the start it is $60 - 20 = 40$ degrees there.
3. The exponent of the first term at $t = 30\,\mathrm{s}$ is $\dfrac{9.7 \cdot 10^{-5} \cdot \pi^2 \cdot 30}{0.20^2} \approx 0.718$. For the third term it is nine times larger, $6.46$.
4. The middle: $60e^{-0.718} - 20e^{-6.46} \approx 29.26 - 0.03 \approx 29.2$.
5. Answer: the middle cools from $40\,^\circ\mathrm{C}$ to approximately $29\,^\circ\mathrm{C}$. After half a minute the third term is negligible and the profile is almost a pure sine.

### Example 2: a pressure surge in a penstock

Water flows at a speed of $v_0 = 2.5\,\mathrm{m/s}$ through the penstock of a hydroelectric power station of length $L = 600\,\mathrm{m}$. The length and the speed are chosen values. The turbine valve at the lower end closes almost instantly. The pressure wave in the pipe travels at $c = 1000\,\mathrm{m/s}$, and the density of water is $\rho = 1000\,\mathrm{kg/m^3}$. We neglect friction. The deviation of the pressure $p$ from its initial value and the velocity $v$ satisfy $\rho v_t = -p_x$ and $p_t = -\rho c^2v_x$. By how much does the pressure at the valve rise, and after what time is it relieved by the reflection from the lake?

**Podatki:** $L = 600\,\mathrm{m}$, $v_0 = 2.5\,\mathrm{m/s}$, $c = 1000\,\mathrm{m/s}$, $\rho = 1000\,\mathrm{kg/m^3}$
**Iščemo:** the pressure jump $\Delta p$, the time $t_o$

:::formula
$p = G(x + ct)$, $\quad v = v_0 - \dfrac{G(x + ct)}{\rho c}$
:::

**Rešitev:**

1. We differentiate the first equation with respect to $x$ and the second with respect to $t$. The mixed derivatives of $v$ cancel and what remains is $p_{tt} = c^2p_{xx}$, the wave equation.
2. Let the $x$-axis run from the lake ($x = 0$) to the valve ($x = L$). After the closure the disturbance spreads towards the lake, so $p = G(x + ct)$. From $\rho v_t = -G'$ we obtain the relationship in the formula.
3. At the closed valve $v = 0$, so $\Delta p = \rho cv_0 = 1000 \cdot 1000 \cdot 2.5 = 2.5 \cdot 10^6$ (in $\mathrm{Pa}$).
4. At the lake the pressure is constant, $p = 0$. The reflected wave is therefore $F_1 = -\Delta p$. It returns to the valve after a distance of $2L$: $t_o = 2 \cdot 600/1000 = 1.2\,\mathrm{s}$.
5. Answer: the pressure rises by $2.5\,\mathrm{MPa}$ ($25$ bar), and relief comes after $1.2\,\mathrm{s}$. If we reduce the flow uniformly and for longer than $1.2\,\mathrm{s}$, the reflection reaches the valve before it is closed, and the largest jump is smaller.

### Example 3 (exam level): a clay barrier under a landfill

Under a landfill there is a saturated layer of clay of thickness $L = 0.60\,\mathrm{m}$ (a chosen value), with an impermeable membrane below it. Leachate at the top maintains a constant chloride concentration $C_0$, and initially there is no chloride in the clay. The water is at rest, and chloride spreads only by diffusion with $D = 5.0 \cdot 10^{-10}\,\mathrm{m^2/s}$. Determine the concentration $u(x, t)$ and the time in which it reaches half of $C_0$ at the membrane.

**Podatki:** $L = 0.60\,\mathrm{m}$, $D = 5.0 \cdot 10^{-10}\,\mathrm{m^2/s}$, $u(0, t) = C_0$, $u_x(L, t) = 0$, $u(x, 0) = 0$
**Iščemo:** $u(x, t)$, the time $t_{1/2}$

:::formula
$u = C_0 + w$, $\quad w = X(x)T(t)$, $\quad X(0) = 0$, $\quad X'(L) = 0$
:::

**Rešitev:**

1. The boundary at the top is not homogeneous. The steady-state solution is $C_0$, so we introduce $w = u - C_0$ with $w(0, t) = 0$, $w_x(L, t) = 0$ and $w(x, 0) = -C_0$.
2. Separation gives $X = \sin kx$. The condition $X'(L) = 0$ means $\cos kL = 0$, so $k_n = \dfrac{(2n - 1)\pi}{2L}$. Inserting $n\pi/L$ would be a mistake here.
3. These functions are orthogonal on $[0, L]$ and $\int_0^L\sin^2k_nx\,\mathrm dx = \frac L2$. The coefficient is
   $$b_n = -\frac{2C_0}{L}\int_0^L\sin k_nx\,\mathrm dx = -\frac{2C_0}{Lk_n} = -\frac{4C_0}{(2n - 1)\pi}$$
4. The solution:
   $$\frac{u}{C_0} = 1 - \sum_{n=1}^\infty\frac{4\sin(k_nx)}{(2n - 1)\pi}\,e^{-Dk_n^2t}$$
5. At the membrane $\sin k_nL = (-1)^{n+1}$, and the series is alternating. We keep the first term: $1 - \frac4\pi e^{-D\pi^2t/(4L^2)} = \frac12$, from which $e^{-D\pi^2t/(4L^2)} = \frac\pi8$.
6. The time is $t_{1/2} = \dfrac{4L^2}{\pi^2D}\ln\dfrac8\pi = \dfrac{4 \cdot 0.60^2}{\pi^2 \cdot 5.0 \cdot 10^{-10}} \cdot 0.9347 \approx 2.73 \cdot 10^8$ (in $\mathrm{s}$).
7. We check what we neglected: the second term is $\frac{4}{3\pi}\left(\frac\pi8\right)^9 \approx 0.0001$. At this time the first term is enough.
8. Answer: it reaches half of $C_0$ after approximately $8.6$ years. A layer twice as thick would hold out four times longer, about $35$ years. We did not take into account binding to the clay and the flow of water.

### Example 4: your turn – how deep winter reaches

The surface temperature varies as $u(0, t) = \bar u + A_0\cos\omega t$ with mean $\bar u = 9\,^\circ\mathrm{C}$ and amplitude $A_0 = 12\,^\circ\mathrm{C}$ (chosen values), and the period is one year. The ground has $a = 5.0 \cdot 10^{-7}\,\mathrm{m^2/s}$. Deep in the ground the temperature remains bounded. Find the steady periodic solution, the smallest depth of a water pipe at which the temperature does not fall below $0\,^\circ\mathrm{C}$, and the depth at which the annual course is exactly inverted.

**Podatki:** $\bar u = 9\,^\circ\mathrm{C}$, $A_0 = 12\,^\circ\mathrm{C}$, $a = 5.0 \cdot 10^{-7}\,\mathrm{m^2/s}$, period $3.156 \cdot 10^7\,\mathrm{s}$
**Iščemo:** $u(z, t)$, pipe depth $z_c$, inversion depth $z_o$

:::formula
trial solution: $u = \bar u + A_0e^{-kz}\cos(\omega t - kz)$
:::

**Rešitev:**

1. Let us denote $E_z = A_0e^{-kz}$ and $\theta = \omega t - kz$. The time derivative is $u_t = -\omega E_z\sin\theta$.
2. Differentiating twice with respect to $z$ gives $u_{zz} = -2k^2E_z\sin\theta$. The equation $u_t = au_{zz}$ is satisfied if $\omega = 2ak^2$, so $k = \sqrt{\frac{\omega}{2a}}$. We rule out the solution with $e^{+kz}$, because it is not bounded at depth.
3. The angular frequency is $\omega = 2\pi/(3.156 \cdot 10^7) \approx 1.991 \cdot 10^{-7}$ (in $\mathrm{s^{-1}}$).
4. The penetration depth, at which the amplitude falls to $\frac1e$ of its surface value, is $\frac1k = \sqrt{\dfrac{2 \cdot 5.0 \cdot 10^{-7}}{1.991 \cdot 10^{-7}}} \approx 2.24$ (in metres).
5. Continue on your own: calculate both depths.

:::premisli
The annual temperature wave in the ground is $u = 9 + 12e^{-kz}\cos(\omega t - kz)$ in $^\circ\mathrm{C}$, and the penetration depth is $1/k = 2.24\,\mathrm{m}$. At what depth does the temperature never fall below $0\,^\circ\mathrm{C}$, and where is the annual course inverted?
---
The lowest value at depth $z$ is $9 - 12e^{-kz}$. It is zero at $kz = \ln\frac{12}{9}$, so $z_c = 2.24 \cdot 0.2877 \approx 0.64\,\mathrm{m}$. The course is inverted when the lag is $kz = \pi$: $z_o = 2.24\pi \approx 7.0\,\mathrm{m}$. It is coldest there in July, but the amplitude is only $12e^{-\pi} \approx 0.5\,^\circ\mathrm{C}$. The calculation does not take into account daily frosts, snow and the freezing of water in the ground.
:::

## Pogoste napake

- **The same $k_n$ for every boundary.** The values $\frac{n\pi}{L}$ belong to the boundaries $u = 0$ at both ends. With one insulated end they are $\frac{(2n-1)\pi}{2L}$. Determine them from the boundary conditions of the problem.
- **Separation with a non-homogeneous boundary.** The condition $u(0, t) = C_0$ does not carry over to an individual $X$, because the sum of the terms would give a sum of constants. First subtract the steady-state solution.
- **The wave equation with one initial condition.** It is second-order in time, so besides the position it needs the initial velocity. A released string has $u_t(x, 0) = 0$; this is a piece of data too.
- **“The initial profile is already described by the term with $n = 1$.”** One term of the series agrees with the initial profile only if this is a pure sine. Other profiles are built up by the whole series.
- **Thinking about heat as a wave.** A heat disturbance has no speed $c$. The penetration depth grows as $\sqrt{at}$, so twice the distance takes four times as long.

## Povzetek

- The **heat (diffusion) equation** is parabolic, differences are smoothed out:

$$u_t = au_{xx}$$

- The **wave equation** is hyperbolic, a disturbance travels at $c$:

$$u_{tt} = c^2u_{xx}$$

- **Laplace's equation** is elliptic and describes equilibrium: $u_{xx} + u_{yy} = 0$.
- **Well-posed problem:** a solution exists, is unique and depends continuously on the data.
- **Separation:** $u = XT$, the boundaries determine $k_n$, the initial condition the coefficients. For $u(0,t) = u(L,t) = 0$:

$$u = \sum_{n=1}^\infty b_n\sin\frac{n\pi x}{L}\,e^{-a(n\pi/L)^2t}$$

- **Non-homogeneous boundary:** first subtract the steady-state solution.
- **D'Alembert:** the solution of the wave equation is the sum of a wave to the left and a wave to the right.
- **The maximum principle** holds for the heat equation and Laplace's equation, and uniqueness follows from it.

## Za izpit

You must be able to give:

- the derivation of the heat equation and the wave equation with their assumptions;
- the classification of second-order linear equations by the sign of $B^2 - AC$;
- the Dirichlet, Neumann and Robin conditions and Hadamard's definition of a well-posed problem;
- the complete separation of variables, with a justification of why the separation constant is negative;
- d'Alembert's formula with its conditions and derivation;
- the maximum principle with its proof and the conclusion about uniqueness.

### Task 1

A long concrete beam has a rectangular cross-section $0 \le x \le L$, $0 \le y \le H$ with $H = \frac L2$. The top face is at $60\,^\circ\mathrm{C}$, the other three at $20\,^\circ\mathrm{C}$. (a) Find the steady-state temperature. (b) Calculate the temperature at the centre of the cross-section to a tenth of a degree. (c) What is it at the centre if the cross-section is square? Answer without a series. (d) Can it be hotter than $60\,^\circ\mathrm{C}$ anywhere in the interior?

**Rešitev:**

1. (a) We introduce $u = 20 + w$. Then $w_{xx} + w_{yy} = 0$, on three sides $w = 0$, at the top $w = 40$.
2. The trial solution $w = X(x)Y(y)$ gives $X'' = -k^2X$ and $Y'' = k^2Y$. The boundaries $x = 0$ and $x = L$ determine $k_n = \frac{n\pi}{L}$ and $X = \sin k_nx$, the bottom boundary $Y = \sinh k_ny$.
3. The top condition is $40 = \sum_nB_n\sinh(k_nH)\sin k_nx$. The sine series of the constant $40$ has the coefficients $\frac{160}{n\pi}$ for odd $n$ and $0$ for even, so
   $$w = \sum_{n\ \text{odd}}\frac{160}{n\pi}\,\frac{\sinh k_ny}{\sinh k_nH}\,\sin k_nx$$
4. (b) At the centre $y = \frac H2$. Since $\sinh2s = 2\sinh s\cosh s$, the quotient equals $\frac{1}{2\cosh(k_nH/2)}$ with $k_nH/2 = \frac{n\pi}{4}$.
5. The terms for $n = 1, 3, 5, 7$ are $19.224$; $-1.595$; $0.201$; $-0.030$. The sum is $17.80$, and the next term is below $0.01$. The centre is at $37.8\,^\circ\mathrm{C}$.
6. (c) For the square, let us add up four problems in which each side in turn is at $w = 40$ and the others at $0$. The sum has $w = 40$ along the whole boundary, so by uniqueness it is $40$ everywhere. By symmetry the centre has the same value in all four problems, so $40/4 = 10$. The temperature is $30\,^\circ\mathrm{C}$.
7. (d) No. By the maximum principle the largest value is on the boundary. The temperature jump at the top corners does not spoil the conclusion if we require a bounded solution.
8. Answer: at the centre it is $37.8\,^\circ\mathrm{C}$, for a square cross-section $30.0\,^\circ\mathrm{C}$, and nowhere in the interior above $60\,^\circ\mathrm{C}$.

### Task 2

A steel rod of length $L = 2.0\,\mathrm{m}$ is clamped at $x = 0$, and at the free end we pull it so that the tensile stress in it is $\sigma_0 = 100\,\mathrm{MPa}$ (the length and the stress are chosen values). At $t = 0$ the pulling force disappears instantly. The longitudinal displacement $u$ satisfies $u_{tt} = c^2u_{xx}$ with $c = \sqrt{E/\rho}$, $E = 210\,\mathrm{GPa}$, $\rho = 7850\,\mathrm{kg/m^3}$, and the stress is $\sigma = Eu_x$. Neglect damping. (a) Write down the initial and boundary conditions. (b) Find $u(x, t)$ as a series. (c) Calculate the period of oscillation and the frequency. (d) When does the stress at the clamp first change, and what is it then?

**Rešitev:**

1. (a) $u(0, t) = 0$, $u_x(L, t) = 0$ (a free end, without stress), $u(x, 0) = \epsilon x$ with $\epsilon = \sigma_0/E$, $u_t(x, 0) = 0$.
2. (b) The boundaries give $X_n = \sin k_nx$ with $k_n = \frac{(2n-1)\pi}{2L}$. The time equation $T'' = -c^2k_n^2T$ and the rod being at rest initially give $T_n = \cos ck_nt$.
3. We obtain the coefficient by integration by parts; the boundary term vanishes because $\cos k_nL = 0$:
   $$b_n = \frac{2\epsilon}{L}\int_0^Lx\sin k_nx\,\mathrm dx = \frac{2\epsilon}{L}\,\frac{\sin k_nL}{k_n^2} = \frac{8\epsilon L(-1)^{n+1}}{(2n-1)^2\pi^2}$$
4. The solution:
   $$u = \sum_{n=1}^\infty b_n\sin(k_nx)\cos(ck_nt)$$
5. (c) $c = \sqrt{210 \cdot 10^9/7850} \approx 5172$ (in $\mathrm{m/s}$). The longest period belongs to $n = 1$: $t_1 = 4L/c = 8.0/5172 \approx 1.55 \cdot 10^{-3}$ (in $\mathrm{s}$), and the frequency is $647\,\mathrm{Hz}$. The frequencies of the other terms are odd multiples of this one, so the motion is periodic with $t_1$.
6. (d) From the free end an unloading wave of stress $-\sigma_0$ travels at speed $c$ and reaches the clamp after $L/c = 2.0/5172 \approx 3.87 \cdot 10^{-4}$ (in $\mathrm{s}$).
7. At the clamp the displacement is reflected inverted, but its derivative $u_x$ with the same sign. The stress is therefore $\sigma_0 - 2\sigma_0 = -\sigma_0$.
8. The series gives the same: $u_x(0, t) = \epsilon\sum\frac{4(-1)^{n+1}}{(2n-1)\pi}\cos ck_nt$ is a square wave that jumps between $\epsilon$ and $-\epsilon$. Since $u_x$ has jumps, this is a generalised and not a classical solution.
9. Answer: the period of oscillation is $1.55\,\mathrm{ms}$. After $0.39\,\mathrm{ms}$ the tension of $100\,\mathrm{MPa}$ at the clamp changes instantly into a compression of $100\,\mathrm{MPa}$. A broken tie rod is therefore dangerous for its anchorage too.

### Task 3

a) Determine the type of the equation $u_{xx} + 2u_{xy} - 3u_{yy} = 0$ and find its general solution. b) Let $u$ be a twice continuously differentiable solution of $u_{tt} = c^2u_{xx}$ on $0 \le x \le L$ with $u(0, t) = u(L, t) = 0$. Prove that $\mathcal E(t) = \frac12\int_0^L(u_t^2 + c^2u_x^2)\,\mathrm dx$ is conserved, and derive uniqueness from this. c) Justify whether this is true: “The heat equation is also well posed if we prescribe the final profile instead of the initial one.”

**Rešitev:**

1. a) $A = 1$, $B = 1$, $C = -3$, so $B^2 - AC = 1 + 3 = 4 > 0$: hyperbolic.
2. We factorise the operator: $\left(\partial_x + 3\partial_y\right)\left(\partial_x - \partial_y\right)u = 0$. The first factor annihilates functions of $y - 3x$, the second functions of $y + x$.
3. With the new variables $\xi = y - 3x$ and $\eta = y + x$ the equation becomes $u_{\xi\eta} = 0$, so the general solution is $u = F_1(y - 3x) + G(y + x)$ with arbitrary twice continuously differentiable functions.
4. b) We differentiate under the integral: $\mathcal E' = \int_0^L(u_tu_{tt} + c^2u_xu_{xt})\,\mathrm dx$. We substitute $u_{tt} = c^2u_{xx}$ and obtain $\mathcal E' = c^2\int_0^L(u_tu_x)_x\,\mathrm dx = c^2\left[u_tu_x\right]_0^L$.
5. On the boundary $u = 0$ at all times, so $u_t = 0$ and $\mathcal E' = 0$.
6. The difference $w$ of two solutions with the same data has $w(x, 0) = 0$ and $w_t(x, 0) = 0$, so $\mathcal E(0) = 0$. Therefore $\mathcal E(t) = 0$. The integrand is continuous and non-negative, so $w_t$ and $w_x$ are zero everywhere. $w$ is a constant, and because of the boundary it is $0$.
7. c) It is not true. The function $u = \varepsilon e^{-a(n\pi/L)^2(t - \tau)}\sin\frac{n\pi x}{L}$ solves the heat equation with zero boundaries, and at $t = \tau$ it has the amplitude $\varepsilon$.
8. At $t = 0$ its amplitude is $\varepsilon e^{a(n\pi/L)^2\tau}$, which grows without bound with $n$, although the final data are arbitrarily small. There is no continuous dependence on the data. Moreover, for a general final profile a solution does not even exist, since $u$ is infinitely differentiable for $t > 0$.

## Drugače: Na sliki

Think of the second derivative as a comparison with your neighbours. For a small step $h$

$$u_{xx} \approx \frac{2}{h^2}\left(\frac{u(x - h) + u(x + h)}{2} - u(x)\right)$$

In the bracket is the **average of the neighbours minus me**. The three equations are three ways of responding to it.

:::risba skica
opis: Three points on a curve at equal spacings. The left neighbour is at height 1, the right one at height 2, the middle one at height 2.4. The dashed chord between the neighbours has a height of 1.5 at its middle. An arrow from the middle point points down towards the chord: the middle point is above the average of its neighbours.
območje: -0,6; -0,3 .. 4,6; 3
enota: 54
črta: -0,3; 0 -> 4,4; 0 | siva
črta: 0,5; 1 -> 3,5; 2 | siva črtkano
črta: 0,5; 1 -> 0,5; 0 | siva črtkano
črta: 2; 1,5 -> 2; 0 | siva črtkano
črta: 3,5; 2 -> 3,5; 0 | siva črtkano
puščica: 2; 2,3 -> 2; 1,6 | | desno | oranžna debelo
točka: 0,5; 1 | neighbour | nad
točka: 3,5; 2 | neighbour | nad
točka: 2; 2,4 | me | nad
točka: 2; 1,5
napis: 2,75; 1,2 | average | sredina
podnapis: A point above the average of its neighbours has a negative second derivative
:::

- **Heat:** I move **towards** the average, faster if I am farther from it. Humps settle.
- **String:** a **force** pulls me towards the average. I gain speed and overshoot it, so we oscillate.
- **Laplace:** I am already at the average. No one is higher than all their neighbours, so there is no peak in the interior.

The last idea is also a computational procedure. On a grid we repeatedly replace each interior value with the average of its four neighbours; the values settle at an approximate solution of Laplace's equation.

## Drugače: Uporaba v stroki

**Energy and mechanical engineering.** When steam turbines are started up, the rate of heating is limited. In a thick wall the temperature evens out in a time of the order of $L^2/a$, and starting up too quickly creates large gradients and thermal stresses. When choosing the closing time of valves on pipelines, the starting point is the time $2L/c$.

**Water management and the environment.** Steady groundwater flow under a dam in homogeneous soil follows Laplace's equation for the hydraulic head: a watertight foundation slab is a Neumann boundary, the bottom of the lake a Dirichlet one. The diffusion equation with an added term for the flow of water describes a cloud of pollution in a river.

**Astrophysics.** Photons carry energy through the interior of the Sun in a way similar to diffusion, escaping very slowly. The oscillations of the surface are the eigenmodes of wave equations in a sphere; from their frequencies we draw conclusions about the interior.

**Measurements of materials.** In the flash method one side of a thin plate is heated by a short pulse of light, and on the other side the time to half of the final temperature rise is measured. $a$ follows from the solution of the heat equation with insulated boundaries.

## Drugače: Bolj natančno

**Heat on the whole axis.** Instead of a series over $n$ there is an integral over the angular wavenumber $k$. Let $\hat u(k, t)$ be the Fourier transform of $u$ with respect to $x$. The second derivative becomes multiplication by $-k^2$, so $\hat u_t = -ak^2\hat u$ and $\hat u = \hat f(k)e^{-ak^2t}$. A product corresponds to a convolution. For bounded continuous $f$ and $t > 0$ we have

$$u(x, t) = \frac{1}{\sqrt{4\pi at}}\int_{-\infty}^\infty f(s)\,e^{-(x-s)^2/(4at)}\,\mathrm ds$$

The bell under the integral has a width of the order of $\sqrt{at}$. If $f \ge 0$ and it is not zero everywhere, then $u > 0$ everywhere immediately after the start. In the model the influence spreads infinitely fast, but far away it is immeasurably small. Boundedness matters: without a restriction on growth, the solution on the whole axis is not unique.

**Hadamard's example.** We equip Laplace's equation with the “initial” conditions $u(x, 0) = 0$ and $u_y(x, 0) = \frac1n\sin nx$. The solution is

$$u = \frac{1}{n^2}\sin nx\,\sinh ny$$

As $n$ grows, the data tend to zero, but for every $y > 0$ the amplitude of the solution grows without bound. An elliptic equation with initial conditions instead of a condition along the whole boundary is therefore ill posed.

**How many eigenfunctions are enough?** For boundaries with other conditions, other functions $X_n$ appear. That they are orthogonal and that sufficiently general initial profiles can be expanded in them is guaranteed by Sturm–Liouville theory; the ordinary Fourier series is a special case of it.

## Preveri se

? Which statement is correct?
- With a given initial displacement and given boundaries, the wave equation on a bounded string has only one solution.
~ The initial velocity is missing. The same initial position with different velocities gives different motions.
+ The heat equation is parabolic, but its steady-state form in the plane is elliptic.
- The sum of two solutions of the equation $u_t = u_{xx} + 1$ is again a solution of the same equation.
~ The equation is non-homogeneous: the sum of two solutions satisfies $u_t = u_{xx} + 2$.
- Laplace's equation needs an initial condition.
~ There is no time in it. The solution is determined by a condition along the boundary of the region.
> For the heat equation $B^2 - AC = 0$, because there is no second derivative with respect to time. Without the time derivative what remains is $u_{xx} + u_{yy} = 0$ with $B^2 - AC = -1$.

? A student solves the cooling of a rod that is in ice water at $x = 0$ and insulated at $x = L$. Where is the first mistake? (1) The trial solution is $u = X(x)T(t)$. (2) The boundaries give $X(0) = 0$ and $X'(L) = 0$. (3) Therefore $X_n = \sin\frac{n\pi x}{L}$. (4) The time part is $T_n = e^{-ak_n^2t}$.
- In step (1), because the variables cannot be separated for a rod.
~ The equation is linear with constant coefficients and the boundaries are homogeneous. Separation works.
- In step (2), because insulation means $X(L) = 0$.
~ Insulation means that there is no heat flow, so it is the derivative that is zero, not the temperature.
+ In step (3), because this $X_n$ does not satisfy the condition $X'(L) = 0$.
- In step (4), because the exponent should be positive.
~ A positive exponent would mean that the rod between ice water and insulation heats itself up.
> The derivative $\cos kL$ must be zero, so $k_n = \frac{(2n-1)\pi}{2L}$. For $k = \frac{n\pi}{L}$ the derivative at the end is $\pm k$.

? The graph shows the profile of a stretched string in the shape of a triangle at $t = 0$, when we release it from rest. The string is very long, $c = 2\,\mathrm{m/s}$. Read the necessary values from the graph and calculate the displacement in centimetres at the point $x = 4\,\mathrm{m}$ at time $t = 1\,\mathrm{s}$.
:::risba graf
opis: Initial displacement of the string. Between x = −4 and x = 4 metres there is a triangle with its vertex of 8 centimetres at x = 0, elsewhere the displacement is 0. At x = 2 the displacement is 4 centimetres, at x = 6 it is zero.
x: -8 .. 8 | 2 | x [m]
y: 0 .. 10 | 2 | displacement [cm]
črta: -8; 0 -> -4; 0 -> 0; 8 -> 4; 0 -> 8; 0 | modra debelo
:::
= 2 | 0.05
~ 4 | This is the value at the point $x - ct$; each wave carries only half of the initial displacement.
~ 0 | You read off the initial displacement at $x = 4\,\mathrm{m}$, but the wave has arrived in the meantime.
~ 1 | You used a shift of $1\,\mathrm{m}$; take into account that $ct = 2\,\mathrm{m}$.
> $u(4, 1) = \frac12\left(\varphi(2) + \varphi(6)\right) = \frac12(4 + 0) = 2\,\mathrm{cm}$.

? Four plates with a uniform initial temperature are immersed at the same time in the same cold bath, which cools their surfaces immediately. Order them by the time to reach the same profile, from the fastest to the slowest.
1. thickness $1\,\mathrm{cm}$, $a = 1 \cdot 10^{-5}\,\mathrm{m^2/s}$
2. thickness $4\,\mathrm{cm}$, $a = 1 \cdot 10^{-4}\,\mathrm{m^2/s}$
3. thickness $2\,\mathrm{cm}$, $a = 1 \cdot 10^{-5}\,\mathrm{m^2/s}$
4. thickness $1\,\mathrm{cm}$, $a = 1 \cdot 10^{-6}\,\mathrm{m^2/s}$
> The time is proportional to $L^2/a$: $10\,\mathrm s$, $16\,\mathrm s$, $40\,\mathrm s$, $100\,\mathrm s$.

? The penstock to a turbine is $900\,\mathrm{m}$ long, and the pressure wave in it travels at $c = 1200\,\mathrm{m/s}$. A maintenance engineer suggests shortening the closing time of the valve from $3\,\mathrm{s}$ to $1\,\mathrm{s}$. What do you answer if we neglect friction?
- The largest pressure will be the same, because it depends only on the final state of the valve.
~ What matters is whether the relieving reflection comes back before the valve is closed.
- The largest pressure triples, because the time is three times shorter.
~ The pressure jump does not grow beyond $\rho cv_0$. There is no proportionality with time in this range.
+ The valve would close before the reflection returned, so the full pressure surge would occur.
- The surge will be smaller, because it lasts for a shorter time.
~ The pressure is determined by the change in the velocity of the water that the wave transmits before the reflection returns, not by the duration.
> The reflection returns after $2 \cdot 900/1200 = 1.5\,\mathrm{s}$. Closing in $1\,\mathrm{s}$ finishes earlier, and the full jump $\rho cv_0$ occurs at the valve. With $3\,\mathrm{s}$ the reflection reduces the jump.

:::simboli
u | unknown function: temperature, concentration or displacement | | | depends on the problem
u_t, u_{tt} | first and second partial derivative with respect to time | |
u_x, u_{xx} | first and second partial derivative with respect to $x$ | |
u_y, u_{yy} | first and second partial derivative with respect to $y$ | |
u_{xy} | mixed partial derivative | |
u_{\xi\eta} | mixed derivative with respect to the new variables | |
x, y | spatial coordinates | | m
z | depth | | m
t | time | | s
\Delta x | length of a small piece | | m
a | thermal diffusivity | a = \frac{\lambda}{\rho c_p} | m^2/s
D | diffusion coefficient | | m^2/s
\lambda | thermal conductivity | | W/(m\,K)
\rho | density | | kg/m^3
c_p | specific heat capacity | | J/(kg\,K)
S | cross-section of the rod | | m^2
j | heat flux density | j = -\lambda\frac{\partial u}{\partial x} | W/m^2
c | wave speed | c = \sqrt{\frac{F}{\mu}} | m/s | for a string
F | force stretching the string | | N
\mu | linear density of the string | | kg/m
G, F_1 | waves to the left and to the right | |
\xi, \eta | new variables | \xi = x + ct |
\varphi | initial displacement | |
\psi | initial velocity | |
s | integration variable | |
X | spatial part of the solution | |
T | time part of the solution | |
Y | part of the solution that depends on $y$ | |
\kappa | separation constant | \kappa = -k^2 | m^{-2}
k, k_n | angular wavenumber | k_n = \frac{n\pi}{L} | m^{-1} | depends on the boundary conditions
n | index of the term | | –
L | length of the rod or pipe, or thickness of the layer | | m
H | height of the cross-section | | m
b_n | coefficient of the series | |
f | initial profile | |
w | deviation from the steady-state solution | |
C_0 | concentration at the top of the clay | | mol/m^3
p | deviation of the pressure | | Pa
v | velocity of the water | | m/s
v_0 | initial velocity of the water | | m/s
\epsilon | relative elongation | \epsilon = \frac{\sigma_0}{E} | –
\bar u | mean annual temperature | | {}^\circ C
A_0 | amplitude of the surface temperature | | {}^\circ C
\omega | angular frequency of the annual oscillation | | s^{-1}
h | step between neighbouring points | | m
e | base of the natural logarithm | | –
d | symbol for differentiation or integration | |
:::

<<RACUN
vrednost: 9.7*10^(-5)*pi^2*30/0.2^2 | 0.7180
vrednost: 9*9.7*10^(-5)*pi^2*30/0.2^2 | 6.462
vrednost: 60*exp(-0.7180)-20*exp(-6.462) | 29.23
enako: 1000*1000*2.5 | 2500000
enako: 2*600/1000 | 1.2
vrednost: log(8/pi) | 0.9347
vrednost: 4*0.36*log(8/pi)/(pi^2*5)*100 | 2.7275
vrednost: 4*0.36*log(8/pi)/(pi^2*5)*10^10/(3.156*10^7) | 8.642
vrednost: 4/(3*pi)*(pi/8)^9 | 0.0000943
vrednost: 2*pi/3.156*10 | 19.909
vrednost: sqrt(2*5/1.991) | 2.2411
vrednost: 2.24*log(4/3) | 0.6444
vrednost: 2.24*pi | 7.037
vrednost: 12*exp(-pi) | 0.5186
vrednost: 160/pi/(2*cosh(pi/4)) | 19.224
vrednost: -160/(3*pi)/(2*cosh(3*pi/4)) | -1.5947
vrednost: 160/(5*pi)/(2*cosh(5*pi/4)) | 0.2006
vrednost: -160/(7*pi)/(2*cosh(7*pi/4)) | -0.0298
vrednost: sqrt(210*10^9/7850) | 5172.2
vrednost: 8/5172.2*1000 | 1.5467
vrednost: sqrt(210*10^9/7850)/8 | 646.52
vrednost: 2/5172.2*1000 | 0.38668
enako: 2*900/1200 | 1.5
enako: (4+0)/2 | 2
odvod: exp(-k*z)*cos(w*t-k*z) | t | -w*exp(-k*z)*sin(w*t-k*z)
odvod: k*exp(-k*z)*(sin(w*t-k*z)-cos(w*t-k*z)) | z | -2*k^2*exp(-k*z)*sin(w*t-k*z)
>>
