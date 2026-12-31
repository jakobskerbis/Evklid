---
izvirnik: 9d635e9909e9
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Newton's second law $ma = F$ connects force with the **second derivative** of position, $a = \ddot x$. If the force depends on position (a spring) and velocity (friction, drag), we get an equation with a second derivative: a **second-order differential equation**. Such equations describe the oscillation of a mass on a spring, the vibration of atoms in a molecule (the basis of infrared spectroscopy), the current and voltage in an electric circuit with a resistor, an inductor and a capacitor, the bending of a beam, the swaying of a building during an earthquake or the suspension of a car.

The most important among them are **linear equations with constant coefficients**:

$$y'' + a\,y' + b\,y = f(x).$$

For these we have a complete recipe. We turn the homogeneous equation ($f = 0$) into a quadratic **characteristic equation**, and for the non-homogeneous one we guess a particular solution with a suitable **trial solution**. We will learn:

- to solve the homogeneous equation in all three cases (two real roots, a double root, complex roots),
- to find a particular solution with a trial solution, also in the case of **resonance**,
- to determine both constants from the initial conditions.

You need the derivative, the exponential function, complex numbers and first-order differential equations.

## Razlaga

**1. The second-order linear equation.** The general second-order linear equation is

$$y'' + p(x)\, y' + q(x)\, y = f(x).$$

It is **homogeneous** if $f \equiv 0$, otherwise **non-homogeneous**. The unknown function and its derivatives appear only linearly; terms such as $y^2$, $y\,y'$ or $\sin y$ are not allowed. We write the left-hand side as an operator $L[y] = y'' + py' + qy$; it is **linear**: $L[C_1y_1 + C_2y_2] = C_1L[y_1] + C_2L[y_2]$, because differentiation and multiplication by a function are linear.

For a unique solution we need **two** initial conditions, position and velocity:

$$y(x_0) = y_0, \qquad y'(x_0) = y_1.$$

**Theorem (existence and uniqueness).** Let $p$, $q$ and $f$ be continuous on an open interval $I$ and let $x_0 \in I$. Then for any numbers $y_0$, $y_1$ the initial value problem has exactly one solution, and it is defined on the whole of $I$.

**2. The structure of the solutions of the homogeneous equation.** The **principle of superposition** holds: if $y_1$ and $y_2$ are solutions of the homogeneous equation, so is every linear combination $C_1y_1 + C_2y_2$. Proof: $L[C_1y_1 + C_2y_2] = C_1 \cdot 0 + C_2 \cdot 0 = 0$.

The functions $y_1$, $y_2$ are **linearly independent** on $I$ if $C_1y_1(x) + C_2y_2(x) = 0$ for all $x \in I$ implies $C_1 = C_2 = 0$ (neither is a constant multiple of the other). For a pair of solutions we define the **Wronskian determinant**

$$W(x) = \begin{vmatrix} y_1 & y_2 \\ y_1' & y_2' \end{vmatrix} = y_1 y_2' - y_1' y_2.$$

**Theorem (structure of the solutions).** Let $p$, $q$ be continuous on $I$ and let $y_1$, $y_2$ be solutions of the homogeneous equation on $I$. Then $W$ is either equal to $0$ everywhere on $I$ or nowhere (**Abel's formula** $W(x) = W(x_0)\,e^{-\int_{x_0}^x p(t)\,dt}$). If $W(x_0) \neq 0$ at some point $x_0 \in I$, then $y_1$, $y_2$ are linearly independent and **every** solution of the homogeneous equation has the form

$$y_h = C_1 y_1 + C_2 y_2.$$

*Proof.* Abel's formula: $W' = y_1y_2'' - y_1''y_2 = y_1(-py_2' - qy_2) - (-py_1' - qy_1)y_2 = -p\,W$, which is a first-order equation with the solution $W(x_0)e^{-\int p}$, and the exponential function is never $0$. Independence: from $C_1y_1 + C_2y_2 = 0$ on $I$, by differentiating, it also follows that $C_1y_1' + C_2y_2' = 0$; at the point $x_0$ this is a system with the determinant $W(x_0) \neq 0$, so $C_1 = C_2 = 0$. Let $y$ be an arbitrary solution. The system $C_1y_1(x_0) + C_2y_2(x_0) = y(x_0)$, $C_1y_1'(x_0) + C_2y_2'(x_0) = y'(x_0)$ has the determinant $W(x_0) \neq 0$, so it has a unique solution $C_1$, $C_2$. The functions $y$ and $C_1y_1 + C_2y_2$ solve the same initial value problem, so by the uniqueness theorem they are equal. $\square$

A pair $y_1$, $y_2$ with $W \neq 0$ is called a **fundamental system**; $y_h$ is the **general solution** of the homogeneous equation.

**3. The homogeneous equation with constant coefficients.** For $y'' + ay' + by = 0$ with real $a$ and $b$ we try $y = e^{\lambda x}$. Since $y' = \lambda e^{\lambda x}$ and $y'' = \lambda^2 e^{\lambda x}$, we get $(\lambda^2 + a\lambda + b)\, e^{\lambda x} = 0$. The exponential function is never zero, so the **characteristic equation** must hold

$$\lambda^2 + a\lambda + b = 0.$$

Depending on the discriminant $D = a^2 - 4b$ we distinguish three cases:

| roots of the characteristic equation | fundamental system | general solution |
|---|---|---|
| $D > 0$: real $\lambda_1 \neq \lambda_2$ | $e^{\lambda_1 x}$, $e^{\lambda_2 x}$ | $C_1 e^{\lambda_1 x} + C_2 e^{\lambda_2 x}$ |
| $D = 0$: double $\lambda$ | $e^{\lambda x}$, $x e^{\lambda x}$ | $(C_1 + C_2 x)\, e^{\lambda x}$ |
| $D < 0$: $\lambda = \alpha \pm i\beta$ | $e^{\alpha x}\cos\beta x$, $e^{\alpha x}\sin\beta x$ | $e^{\alpha x}(C_1\cos\beta x + C_2\sin\beta x)$ |

For complex roots we start from Euler's formula $e^{(\alpha + i\beta)x} = e^{\alpha x}(\cos\beta x + i\sin\beta x)$. The real and imaginary parts of a complex solution are real solutions: since $a$, $b$ are real, $L[u + iv] = L[u] + iL[v] = 0$ implies $L[u] = L[v] = 0$.

For a double root a single exponential function is not enough; we get the second solution by multiplying by $x$. *Derivation:* when $D = 0$, we have $\lambda = -\frac a2$, so $2\lambda + a = 0$. For $y = xe^{\lambda x}$ we have $y' = (1 + \lambda x)e^{\lambda x}$, $y'' = (2\lambda + \lambda^2x)e^{\lambda x}$ and
$$L[xe^{\lambda x}] = \big[(2\lambda + a) + x(\lambda^2 + a\lambda + b)\big]e^{\lambda x} = 0.$$
Since $W = e^{2\lambda x} \neq 0$, $e^{\lambda x}$ and $xe^{\lambda x}$ are a fundamental system.

A special case is $y'' + \omega^2 y = 0$ with the roots $\pm i\omega$ and the solution $y = C_1\cos\omega x + C_2\sin\omega x$: this is **harmonic oscillation** with the angular frequency $\omega$.

:::premisli
Without solving: do the equations $y'' + y' + 5y = 0$ and $y'' + 5y' + y = 0$ have solutions that oscillate (cross the $x$-axis infinitely many times)?
---
The first does: $D = 1 - 20 < 0$, the roots are complex and the solutions are damped oscillations. The second does not: $D = 25 - 4 > 0$, the roots are real and the solutions are sums of two exponential functions.
:::

**4. The non-homogeneous equation.** As with first-order equations, we have:

$$y = y_h + y_p,$$

where $y_h$ is the general solution of the homogeneous equation and $y_p$ is one (any) **particular solution** of the non-homogeneous equation. *Proof:* for every solution $y$ of the non-homogeneous equation $L[y - y_p] = f - f = 0$, so $y - y_p$ is a solution of the homogeneous equation, $y - y_p = C_1y_1 + C_2y_2$. Conversely, $L[y_h + y_p] = 0 + f = f$. We substitute the initial conditions only into the complete solution $y_h + y_p$.

**5. The method of trial solutions (undetermined coefficients).** When the right-hand side is a polynomial, an exponential function, a sine, a cosine or a product of these, $y_p$ has the same form with unknown coefficients. We determine the coefficients by substituting the trial solution into the equation and comparing coefficients.

| right-hand side $f(x)$ | trial solution for $y_p$ |
|---|---|
| polynomial $P_n(x)$ of degree $n$ | $x^k\, Q_n(x)$ |
| $e^{\mu x} P_n(x)$ | $x^k\, e^{\mu x} Q_n(x)$ |
| $e^{\alpha x}\big(P(x)\cos\beta x + R(x)\sin\beta x\big)$ | $x^k\, e^{\alpha x}\big(Q(x)\cos\beta x + S(x)\sin\beta x\big)$ |

Here $Q_n$, $Q$, $S$ are polynomials with unknown coefficients (in the last row of degree $\max(\deg P, \deg R)$), and the number $k$ is the **multiplicity** of the number $\mu$ (or of $0$ for a polynomial, $\alpha + i\beta$ for the last row) as a root of the characteristic equation: $k = 0$ if it is not a root, $k = 1$ for a simple root and $k = 2$ for a double root.

The factor $x^k$ is important. If the trial solution without it were already a solution of the homogeneous equation, the left-hand side would “swallow” it: whatever the coefficients, we would get $0$. This is called **resonance**.

If there is only $\sin\beta x$ (or only $\cos\beta x$) on the right, we still take both sine and cosine in the trial solution, because differentiation turns one into the other.

If the right-hand side is a sum, for example $f = f_1 + f_2$, we find particular solutions for each part separately and add them (superposition).

:::premisli
What trial solution do you need for $y'' - 4y = e^{2x} + e^{3x}$?
---
The roots are $\pm 2$. For $e^{2x}$, $\mu = 2$ is a simple root, $k = 1$, trial solution $Axe^{2x}$; for $e^{3x}$, $k = 0$, trial solution $Be^{3x}$. Together $y_p = Axe^{2x} + Be^{3x}$.
:::

**6. Mechanical oscillation.** A body of mass $m$ on a spring with the spring constant $k$, with damping $b\dot x$ and an external force $F(t)$:

$$m\ddot x + b\dot x + kx = F(t).$$

Without an external force the characteristic equation is $m\lambda^2 + b\lambda + k = 0$. The natural angular frequency of the undamped oscillator is $\omega_0 = \sqrt{k/m}$. Depending on the damping we distinguish:

- **underdamping** ($b^2 < 4mk$): complex roots, damped oscillation $x = e^{-\delta t}(C_1\cos\omega t + C_2\sin\omega t)$ with $\delta = \frac{b}{2m}$ and $\omega = \sqrt{\omega_0^2 - \delta^2}$,
- **critical damping** ($b^2 = 4mk$): a double root, the fastest return to equilibrium without oscillation,
- **overdamping** ($b^2 > 4mk$): two negative real roots, a slow “creep” to equilibrium.

With a periodic external force $F_0\cos\Omega t$ and weak damping, the amplitude becomes very large when $\Omega$ is close to $\omega_0$. Without damping and with $\Omega = \omega_0$ the amplitude grows linearly with time (trial solution with the factor $t$).

## Rešeni primeri

### Example 1 (easier)

Solve the initial value problem $y'' - 5y' + 6y = 0$, $y(0) = 1$, $y'(0) = 0$.

**Podatki:** equation $y'' - 5y' + 6y = 0$, initial conditions $y(0) = 1$, $y'(0) = 0$
**Iščemo:** the solution of the initial value problem $y(x)$

:::formula
Characteristic equation $\lambda^2 + a\lambda + b = 0$; for real $\lambda_1 \neq \lambda_2$ we have $y = C_1 e^{\lambda_1 x} + C_2 e^{\lambda_2 x}$.
:::

**Rešitev:**

1. Characteristic equation: $\lambda^2 - 5\lambda + 6 = 0$, $(\lambda - 2)(\lambda - 3) = 0$, roots $\lambda_1 = 2$, $\lambda_2 = 3$.
2. General solution: $y = C_1 e^{2x} + C_2 e^{3x}$, derivative $y' = 2C_1 e^{2x} + 3C_2 e^{3x}$.
3. Initial conditions: $y(0) = C_1 + C_2 = 1$ and $y'(0) = 2C_1 + 3C_2 = 0$.
4. From the first, $C_1 = 1 - C_2$, and we substitute: $2 - 2C_2 + 3C_2 = 0$, $C_2 = -2$, $C_1 = 3$.
5. Check: $y(0) = 3 - 2 = 1$, $y'(0) = 6 - 6 = 0$.
6. Answer: $y = 3e^{2x} - 2e^{3x}$.

### Example 2

A body of mass $m = 1\,\mathrm{kg}$ hangs on a spring with the spring constant $k = 13\,\mathrm{N/m}$, and the damping is $b = 4\,\mathrm{kg/s}$. At time $t = 0$ the body is displaced by $x_0 = 0.02\,\mathrm{m}$ and has the velocity $v_0 = -0.01\,\mathrm{m/s}$. Determine $x(t)$, the period of the damped oscillation and the factor by which the envelope of the amplitude decreases in one oscillation.

**Podatki:** $m = 1\,\mathrm{kg}$, $k = 13\,\mathrm{N/m}$, $b = 4\,\mathrm{kg/s}$, $x(0) = 0.02\,\mathrm{m}$, $\dot x(0) = -0.01\,\mathrm{m/s}$
**Iščemo:** the displacement $x(t)$, the period $T$ and the ratio of the envelope after one oscillation

:::formula
$m\ddot x + b\dot x + kx = 0$; for $\lambda = \alpha \pm i\beta$ we have $x = e^{\alpha t}(C_1\cos\beta t + C_2\sin\beta t)$; $T = \frac{2\pi}{\beta}$.
:::

**Rešitev:**

1. Equation: $\ddot x + 4\dot x + 13x = 0$ (units: $t$ in seconds, $x$ in metres).
2. Characteristic equation: $\lambda^2 + 4\lambda + 13 = 0$, $D = 16 - 52 = -36$, $\lambda = \frac{-4 \pm 6i}{2} = -2 \pm 3i$.
3. General solution: $x = e^{-2t}(C_1\cos 3t + C_2\sin 3t)$; the system is underdamped.
4. From $x(0) = C_1 = 0.02$.
5. Derivative: $\dot x = e^{-2t}\big((-2C_1 + 3C_2)\cos 3t + (-2C_2 - 3C_1)\sin 3t\big)$, so $\dot x(0) = -2C_1 + 3C_2 = -0.01$; $3C_2 = -0.01 + 0.04 = 0.03$; $C_2 = 0.01$.
6. Period: $T = \frac{2\pi}{3\,\mathrm{s^{-1}}} = 2.09\,\mathrm{s}$.
7. In the time $T$ the envelope $e^{-2t}$ decreases by the factor $e^{-2 \cdot 2.094} = e^{-4.19} = 0.015$.
8. Answer: $x(t) = e^{-2t}\big(0.02\cos 3t + 0.01\sin 3t\big)\,\mathrm{m}$; the period is $2.09\,\mathrm{s}$, and after one oscillation the envelope falls to $1.5\,\%$ of its previous value (the damping is strong).

### Example 3 (harder)

Solve the initial value problem $y'' + 4y = 8\sin 2x + 4x$, $y(0) = 0$, $y'(0) = 0$, and justify whether the solution is bounded on $[0, \infty)$.

**Podatki:** equation $y'' + 4y = 8\sin 2x + 4x$, initial conditions $y(0) = 0$, $y'(0) = 0$
**Iščemo:** the solution of the initial value problem and the answer to whether it is bounded

:::formula
$y = y_h + y_p$; for $f = f_1 + f_2$ we have $y_p = y_{p1} + y_{p2}$. The trial solution for $e^{\alpha x}(P\cos\beta x + R\sin\beta x)$ is $x^k e^{\alpha x}(Q\cos\beta x + S\sin\beta x)$ with polynomials $Q$, $S$ of degree $\max(\deg P, \deg R)$ with unknown coefficients, where $k$ is the multiplicity of $\alpha + i\beta$ as a root of the characteristic equation.
:::

**Rešitev:**

1. Characteristic equation: $\lambda^2 + 4 = 0$, roots $\pm 2i$. Homogeneous solution: $y_h = C_1\cos 2x + C_2\sin 2x$.
2. The right-hand side is a sum, so by superposition we look for $y_{p1}$ for $4x$ and $y_{p2}$ for $8\sin 2x$.
3. For $4x$: the number $0$ is not a root, $k = 0$, trial solution $y_{p1} = Ax + B$. We substitute: $4Ax + 4B = 4x$, so $A = 1$, $B = 0$ and $y_{p1} = x$.
4. For $8\sin 2x$: $\alpha + i\beta = 2i$ is a simple root, $k = 1$ (resonance). Trial solution: $y_{p2} = x(P\cos 2x + Q\sin 2x)$; we need both cosine and sine.
5. Derivatives: $y_{p2}' = (P + 2Qx)\cos 2x + (Q - 2Px)\sin 2x$, $y_{p2}'' = (4Q - 4Px)\cos 2x + (-4P - 4Qx)\sin 2x$.
6. We substitute: $y_{p2}'' + 4y_{p2} = 4Q\cos 2x - 4P\sin 2x$; the terms with $x$ cancel, as they must at resonance.
7. We compare with $8\sin 2x$: $4Q = 0$ and $-4P = 8$, so $Q = 0$, $P = -2$ and $y_{p2} = -2x\cos 2x$.
8. General solution: $y = C_1\cos 2x + C_2\sin 2x + x - 2x\cos 2x$.
9. Conditions: $y(0) = C_1 = 0$. The derivative is $y' = -2C_1\sin 2x + 2C_2\cos 2x + 1 - 2\cos 2x + 4x\sin 2x$, so $y'(0) = 2C_2 + 1 - 2 = 0$ and $C_2 = \frac12$.
10. Boundedness: at the points $x_n = n\pi$ we have $\sin 2x_n = 0$, $\cos 2x_n = 1$, so $y(n\pi) = n\pi - 2n\pi = -n\pi \to -\infty$. The solution is not bounded; both the response $x$ to the linearly growing force $4x$ and the resonance term $-2x\cos 2x$, which oscillates with a growing amplitude, contribute to this.
11. Answer: $y = \frac12\sin 2x + x - 2x\cos 2x$; the solution is not bounded on $[0, \infty)$ (the growing term $x$ and resonance: the force $8\sin 2x$ hits the natural angular frequency $2$).

## Pogoste napake

- **Only one initial condition.** A second-order equation has two constants, so we need two conditions: $y(x_0)$ and $y'(x_0)$ (or two values at the ends of the interval).
- **Only $Ce^{\lambda x}$ for a double root.** For $y'' - 4y' + 4y = 0$, $\lambda = 2$ is a double root and the general solution is $(C_1 + C_2x)e^{2x}$. A single exponential function cannot satisfy two arbitrary conditions.
- **Complex solutions not converted into real ones.** For $\lambda = -2 \pm 3i$ we write $e^{-2x}(C_1\cos 3x + C_2\sin 3x)$, not just $e^{-2x}\cos 3x$ and not $e^{3x}(\dots)$. The real part of the root is in the exponent, the imaginary part in the argument of the trigonometric functions.
- **Trial solution without the factor $x$ at resonance.** For $y'' - 3y' + 2y = 4e^{2x}$ (roots $1$ and $2$) the trial solution $Be^{2x}$ gives $B(4 - 6 + 2)e^{2x} = 0$, which is never $4e^{2x}$; the correct trial solution $Bxe^{2x}$ gives $B = 4$. Always check first whether $\mu$ is a root of the characteristic equation.
- **Only $A\sin$ in the trial solution when $\sin$ is on the right.** For $y'' + y' = \sin x$ differentiation creates a cosine, so we need $A\cos x + B\sin x$.
- **Initial conditions in $y_h$ instead of $y_h + y_p$.** We determine the constants only in the complete solution; otherwise we get wrong values.
- **Wrong signs in the characteristic equation.** The equation $y'' + 2y' - 3y = 0$ has the characteristic equation $\lambda^2 + 2\lambda - 3 = 0$; the signs of the coefficients stay.

## Povzetek

- Second-order linear equation $y'' + py' + qy = f$; two initial conditions determine the solution.
- Homogeneous: $y_h = C_1y_1 + C_2y_2$ with linearly independent $y_1$, $y_2$ ($W \neq 0$).
- Constant coefficients: $\lambda^2 + a\lambda + b = 0$. Real roots: $C_1e^{\lambda_1x} + C_2e^{\lambda_2x}$; double root: $(C_1 + C_2x)e^{\lambda x}$; $\alpha \pm i\beta$: $e^{\alpha x}(C_1\cos\beta x + C_2\sin\beta x)$.
- Non-homogeneous: $y = y_h + y_p$; the trial solution has the form of the right-hand side multiplied by $x^k$, where $k$ is the multiplicity of the corresponding root (resonance).
- Oscillation $m\ddot x + b\dot x + kx = F$: underdamping, critical damping and overdamping; resonance at $\Omega \approx \omega_0$.

## Za izpit

You must be able to state:

- the existence and uniqueness theorem for $y'' + py' + qy = f$ with all its conditions (continuity of $p$, $q$, $f$ on $I$, two initial conditions at $x_0 \in I$),
- the principle of superposition and the definitions of linear independence and of the Wronskian determinant,
- the theorem on the structure of the solutions of the homogeneous equation with its proof (Abel's formula, the system for $C_1$, $C_2$, uniqueness),
- the derivation of the characteristic equation and the proof that $xe^{\lambda x}$ is a solution for a double root,
- the theorem $y = y_h + y_p$ with its proof, and the rule for the factor $x^k$ in the trial solution.

### Task 1

Solve the initial value problem $y'' - 2y' + y = 6xe^x + 2$, $y(0) = 0$, $y'(0) = 0$.

**Rešitev:**

1. The characteristic equation $\lambda^2 - 2\lambda + 1 = (\lambda - 1)^2 = 0$ has the double root $1$, so $y_h = (C_1 + C_2x)e^x$.
2. For the constant $2$: $0$ is not a root, trial solution $y_{p1} = A$, and from $A = 2$ it follows that $y_{p1} = 2$.
3. For $6xe^x$: $\mu = 1$ is a double root, $k = 2$, trial solution $y_{p2} = x^2(Ax + B)e^x = u\,e^x$ with $u = Ax^3 + Bx^2$.
4. For $y = ue^x$ we have $y' = (u' + u)e^x$, $y'' = (u'' + 2u' + u)e^x$, so $y'' - 2y' + y = (u'' + 2u' + u - 2u' - 2u + u)e^x = u''e^x$.
5. The condition $u'' = 6Ax + 2B = 6x$ gives $A = 1$, $B = 0$, so $y_{p2} = x^3e^x$.
6. General solution: $y = (C_1 + C_2x + x^3)e^x + 2$.
7. $y(0) = C_1 + 2 = 0$, so $C_1 = -2$. The derivative is $y' = (C_1 + C_2 + C_2x + 3x^2 + x^3)e^x$, so $y'(0) = C_1 + C_2 = 0$ and $C_2 = 2$.
8. Answer: $y = (x^3 + 2x - 2)e^x + 2$. Check: $y(0) = -2 + 2 = 0$, $y'(0) = -2 + 2 = 0$.

### Task 2

Determine all real $a$ for which **all** solutions of the equation $y'' + 2y' + ay = 0$ converge to $0$ as $x \to \infty$.

**Rešitev:**

1. Characteristic equation $\lambda^2 + 2\lambda + a = 0$, $D = 4 - 4a$, roots $\lambda = -1 \pm \sqrt{1 - a}$.
2. $a > 1$: roots $-1 \pm i\beta$ with $\beta = \sqrt{a - 1}$, solutions $e^{-x}(C_1\cos\beta x + C_2\sin\beta x) \to 0$, because $|\cos|, |\sin| \le 1$.
3. $a = 1$: double root $-1$, $(C_1 + C_2x)e^{-x} \to 0$, because the exponential function beats the polynomial.
4. $a < 1$: real roots; all solutions tend to $0$ if and only if both are negative. The larger one is $-1 + \sqrt{1 - a} < 0 \iff \sqrt{1 - a} < 1 \iff a > 0$.
5. For $a = 0$ the roots are $0$ and $-2$; the solution $y = 1$ does not tend to $0$. For $a < 0$ one root is positive and the solution grows without bound.
6. Answer: exactly for $a > 0$ (without oscillation for $0 < a < 1$, with damped oscillation for $a > 1$).

### Task 3

Let $p$, $q$ be continuous on the interval $I$. State precisely and prove the theorem on the structure of the solutions of the homogeneous equation $y'' + py' + qy = 0$. Then justify whether $y_1 = x$ and $y_2 = x^2$ can be a fundamental system of such an equation on $I = (-1, 1)$.

**Rešitev:**

1. Theorem: if $y_1$, $y_2$ are solutions and $W(x_0) \neq 0$ for some $x_0 \in I$, then every solution has the form $C_1y_1 + C_2y_2$; moreover, $W$ is either $0$ everywhere or nowhere.
2. Proof of Abel's formula: $W' = y_1y_2'' - y_1''y_2 = -pW$, so $W(x) = W(x_0)e^{-\int_{x_0}^x p}$.
3. Proof of the structure: $C_1y_1 + C_2y_2 = 0$ also implies $C_1y_1' + C_2y_2' = 0$, the system at $x_0$ has the determinant $W(x_0) \neq 0$, so $C_1 = C_2 = 0$ (independence). For an arbitrary solution $y$ the system for $C_1$, $C_2$ at the point $x_0$ has the determinant $W(x_0) \neq 0$ and therefore a solution; $y$ and $C_1y_1 + C_2y_2$ have the same initial conditions, so by the uniqueness theorem they are equal.
4. For $y_1 = x$, $y_2 = x^2$: $W = x \cdot 2x - 1 \cdot x^2 = x^2$.
5. $W(0) = 0$, $W\big(\frac12\big) = \frac14 \neq 0$. This contradicts Abel's formula, so $x$ and $x^2$ cannot both be solutions of such an equation with $p$, $q$ continuous on $(-1, 1)$.
6. Answer: no. On $(0, 1)$, however, they are a fundamental system of the equation $y'' - \frac2x y' + \frac{2}{x^2}y = 0$, whose coefficients are not continuous at $0$.

## Drugače: Na sliki

The solutions of a homogeneous equation with constant coefficients have three typical shapes of graph.

- **Two negative real roots** (for example $-1$ and $-3$): the graph approaches the $x$-axis without oscillation; it crosses the axis at most once. This is how a strongly damped suspension returns.
- **A double root** ($-2$): a similar picture, but this is the border between oscillating and not oscillating. A critically damped oscillator returns to equilibrium fastest.
- **Complex roots** ($-2 \pm 3i$): the graph oscillates between two exponential envelopes $\pm Ae^{-2x}$, which close in. The distance between consecutive intersections with the axis is half the period, $\frac{\pi}{3}$.

In the complex plane of the roots: roots in the left half-plane mean decay, those in the right half-plane growth, and roots on the imaginary axis undamped oscillation. The distance from the real axis is the angular frequency, and the distance from the imaginary axis is the rate of decay.

## Drugače: Uporaba v stroki

**Infrared spectroscopy.** We model the bond in a diatomic molecule as a harmonic oscillator $\mu\ddot x + kx = 0$ with the reduced mass $\mu = \frac{m_1m_2}{m_1 + m_2}$ and $\omega = \sqrt{k/\mu}$. From the wavenumber $\tilde\nu = \frac{\omega}{2\pi c}$ we get the force constant of the bond: for $\mathrm{C{=}O}$ at $1715\,\mathrm{cm^{-1}}$ and $\mu = 6.86\,\mathrm{u}$ we have $k = \mu(2\pi c\tilde\nu)^2 \approx 1.19 \cdot 10^3\,\mathrm{N/m}$. Since $\omega \propto \mu^{-1/2}$, replacing $\mathrm{H}$ by deuterium increases the reduced mass from $0.948$ to $1.789\,\mathrm{u}$ and shifts the $\mathrm{O{-}H}$ band from about $3300$ to about $3300/1.37 \approx 2400\,\mathrm{cm^{-1}}$, which is used in assigning bands.

**Quartz crystal microbalance (QCM).** A quartz crystal oscillates at a natural frequency of the order of $5$–$10\,\mathrm{MHz}$. Depositing a thin layer increases the effective mass and lowers $\omega_0 = \sqrt{k/m}$; from the shift in frequency the mass of adsorbed molecules is measured to within nanograms.

**Measurement and control systems.** An analytical balance, pointer instruments and pressure sensors are damped close to critical damping so that the reading settles quickly without oscillation. We often describe the control of the temperature of a reactor or of a flow rate by a second-order system $\tau^2\ddot y + 2\zeta\tau\dot y + y = Ku(t)$: with a damping ratio $\zeta < 1$ (underdamped) the response overshoots the set value, with $\zeta \ge 1$ it does not.

**The electric RLC circuit.** For the charge we have $L\ddot q + R\dot q + \frac{q}{C} = U(t)$, the same equation as for the oscillator ($L$ ↔ mass, $R$ ↔ damping, $\frac1C$ ↔ spring). The resonance at $\omega_0 = \frac{1}{\sqrt{LC}}$ is the basis of resonant circuits in measurement electronics; we tune the probe of an NMR spectrometer with an adjustable capacitor so that $\omega_0$ is equal to the Larmor frequency of the nuclei.

## Drugače: Korak za korakom s številkami

Solve $y'' + 2y' + y = 3x + 1$ with $y(0) = 0$, $y'(0) = 0$.

1. **Characteristic equation:** $\lambda^2 + 2\lambda + 1 = (\lambda + 1)^2 = 0$, double root $\lambda = -1$.
2. **Homogeneous solution:** $y_h = (C_1 + C_2x)e^{-x}$.
3. **Trial solution:** the right-hand side is a polynomial of degree $1$, the number $0$ is not a root, so $k = 0$ and $y_p = Ax + B$.
4. **Substitute:** $y_p' = A$, $y_p'' = 0$, so $0 + 2A + Ax + B = 3x + 1$.
5. **Compare coefficients:** for $x$: $A = 3$; constant term: $2A + B = 1$, $B = 1 - 6 = -5$. So $y_p = 3x - 5$.
6. **General solution:** $y = (C_1 + C_2x)e^{-x} + 3x - 5$.
7. **First condition:** $y(0) = C_1 - 5 = 0$, $C_1 = 5$.
8. **Second condition:** $y' = (C_2 - C_1 - C_2x)e^{-x} + 3$, $y'(0) = C_2 - C_1 + 3 = 0$, $C_2 = 2$.
9. **Rešitev:** $y = (5 + 2x)e^{-x} + 3x - 5$.
10. **Preizkus:** $y(0) = 5 - 5 = 0$; $y'(0) = 2 - 5 + 3 = 0$. For large $x$ the term with $e^{-x}$ vanishes and the solution approaches the line $3x - 5$.

## Drugače: Bolj natančno

**The solution space.** Let $p$, $q$ be continuous on the interval $I$. By the existence and uniqueness theorem for linear systems (we turn the equation into a first-order system for $(y, y')$), the initial value problem has exactly one solution on the whole of $I$. The map that assigns to a solution of the homogeneous equation the pair $(y(x_0), y'(x_0)) \in \mathbb R^2$ is linear and bijective, so the **solution space is a two-dimensional** vector space. Every basis of this space is a fundamental system.

**The Wronskian determinant.** For solutions $y_1$, $y_2$ of the homogeneous equation we have $W' = y_1y_2'' - y_1''y_2 = -p\,W$, so by **Abel's formula** $W(x) = W(x_0)\, e^{-\int_{x_0}^x p(t)\, dt}$. The Wronskian determinant is therefore either zero everywhere or nowhere, and the solutions are independent if and only if $W(x_0) \neq 0$ for at least one point $x_0$.

**The double root.** Let $L[y] = y'' + ay' + by$ and $\chi(\lambda) = \lambda^2 + a\lambda + b$. We have $L[e^{\lambda x}] = \chi(\lambda)e^{\lambda x}$. Let us differentiate with respect to $\lambda$: $L[xe^{\lambda x}] = \big(\chi'(\lambda) + x\chi(\lambda)\big)e^{\lambda x}$. For a double root $\chi(\lambda) = \chi'(\lambda) = 0$, so $xe^{\lambda x}$ is a solution. The same argument justifies the factor $x^k$ in the trial solution at resonance.

**Variation of constants.** For any continuous right-hand side $f$ (not only those in the table) we look for $y_p = C_1(x)y_1 + C_2(x)y_2$ with the condition $C_1'y_1 + C_2'y_2 = 0$. Then $C_1'y_1' + C_2'y_2' = f$, which gives
$$C_1' = -\frac{y_2 f}{W}, \qquad C_2' = \frac{y_1 f}{W}.$$
Example: for $y'' + y = \frac{1}{\cos x}$ on $\left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$ we have $y_1 = \cos x$, $y_2 = \sin x$, $W = 1$, $C_1' = -\tan x$, $C_2' = 1$, so $y_p = \cos x \ln(\cos x) + x\sin x$. A trial solution would not help here.

**Higher-order equations.** For $y^{(n)} + a_{n-1}y^{(n-1)} + \dots + a_0y = 0$ the characteristic polynomial is of degree $n$. To every root $\lambda$ of multiplicity $m$ there correspond $m$ solutions $e^{\lambda x}, xe^{\lambda x}, \dots, x^{m-1}e^{\lambda x}$, and to a pair of complex roots the corresponding real combinations with cosine and sine.

## Preveri se

? What is the general solution of the equation $y'' + 2y' - 3y = 0$?
- $C_1e^{-x} + C_2e^{3x}$
+ $C_1e^{x} + C_2e^{-3x}$
- $(C_1 + C_2x)e^{x}$
- $e^{-x}(C_1\cos 3x + C_2\sin 3x)$
> The characteristic equation $\lambda^2 + 2\lambda - 3 = (\lambda - 1)(\lambda + 3) = 0$ has the roots $1$ and $-3$.

? What is the general solution of the equation $y'' + 9y = 0$?
- $C_1e^{3x} + C_2e^{-3x}$
- $(C_1 + C_2x)e^{3x}$
+ $C_1\cos 3x + C_2\sin 3x$
- $C_1\cos 9x + C_2\sin 9x$
> From $\lambda^2 + 9 = 0$ we get $\lambda = \pm 3i$, so $\alpha = 0$ and $\beta = 3$. The angular frequency is $\sqrt 9 = 3$, not $9$.

? Which trial solution for a particular solution is correct for $y'' - y = e^{x}$?
- $y_p = Ae^{x}$
~ Since $e^x$ is a solution of the homogeneous equation, this trial solution gives $0$ on the left.
+ $y_p = Axe^{x}$
- $y_p = Ax^2e^{x}$
~ We need the factor $x^2$ only for a double root; $1$ is a simple one.
- $y_p = A\cos x + B\sin x$
~ We take trigonometric functions in the trial solution only if they are on the right-hand side.
> The roots of the characteristic equation $\lambda^2 - 1 = 0$ are $\pm 1$. The number $1$ is a simple root, so we multiply by $x^1$. The trial solution $Ae^x$ would give $0$.

? What is the general solution of the equation $y'' - 4y' + 4y = 0$?
- $C_1e^{2x} + C_2e^{-2x}$
- $Ce^{2x}$
+ $(C_1 + C_2x)e^{2x}$
- $e^{2x}(C_1\cos 2x + C_2\sin 2x)$
> $\lambda^2 - 4\lambda + 4 = (\lambda - 2)^2$, double root $2$. The second independent solution is $xe^{2x}$.

:::simboli
y | the unknown function (solution of the equation) | |
y' | first derivative of the unknown function | |
y'' | second derivative of the unknown function | |
x | independent variable | | | in oscillation the displacement of the body from its rest position
a | constant coefficient of y' | | | in ma = F the acceleration
b | constant coefficient of y | | | in oscillation the damping coefficient in kg/s
f | right-hand side of the equation | | | f ≡ 0: homogeneous equation
p, q | coefficients of the linear equation (functions of x) | |
x_0 | point of the initial conditions | | | in oscillation the initial displacement
y_0 | value of the solution at x₀ | |
y_1 | first solution of the homogeneous equation | | | in the condition y'(x₀) = y₁ the value of the derivative
y_2 | second, linearly independent solution of the homogeneous equation | |
y_1', y_2' | derivatives of the solutions y₁ and y₂ | |
y_h | general solution of the homogeneous equation | y_h = C_1 y_1 + C_2 y_2 |
y_p | particular solution of the non-homogeneous equation | |
C_1, C_2 | arbitrary constants | | | determined from the initial conditions
C_1' | derivative of the first variable constant | C_1' = -\frac{y_2 f}{W} | | variation of constants
C_2' | derivative of the second variable constant | C_2' = \frac{y_1 f}{W} | | variation of constants
W | Wronskian determinant | W = y_1 y_2' - y_1' y_2 | | W ≠ 0: the solutions are linearly independent
\lambda | root of the characteristic equation | | | λ² + aλ + b = 0
\lambda_1, \lambda_2 | roots of the characteristic equation | |
\alpha | real part of the complex root λ | |
\beta | imaginary part of the complex root λ | |
i | imaginary unit | | | i² = −1
e | Euler's number | | | e ≈ 2{,}718
m | mass of the body | | kg
\dot x | velocity of the body | | m/s | derivative of the displacement with respect to time
k | spring constant | | N/m | in the trial solution the multiplicity of the root of the characteristic equation
F | external force | | N
t | time | | s
T | period of the damped oscillation | T = \frac{2\pi}{\beta} | s
A | unknown coefficient in the trial solution for y_p | | | in the picture the amplitude of the envelope
B | unknown coefficient in the trial solution for y_p | |
L | linear operator of the left-hand side | L[y] = y'' + p y' + q y | | in the RLC circuit the inductance
P, R | polynomials in the right-hand side f | | | in the trial solution for sine/cosine the unknown coefficients P, Q; in the RLC circuit R is the resistance
Q, S | polynomials with unknown coefficients in the trial solution | |
\mu | exponent in the right-hand side $f = e^{\mu x} P_n(x)$ | | | for a molecule the reduced mass
:::
