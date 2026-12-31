---
izvirnik: a3b98ce49b47
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Companies A and B are each other's main customer. Let $x$ and $y$ denote by how many million euros the annual revenues of the first and the second deviate from the plan. On its own, each company is a model of calm: without its partner the deviation would die away according to the law $x' = -x$ or $y' = -y$ respectively (time is in years). But since A sells to B and vice versa, the success of one increases the orders at the other:

$$x' = -x + 2y$$

$$y' = 2x - y$$

Today A is $3$ million above the plan, B only $1$ million. What do you expect in five years? Will the deviations settle down, since each one settles down on its own? Will A keep its threefold lead?

Both natural predictions are wrong. The deviations **grow**, while company A's lead almost disappears: after one year the values are $5.49$ and $5.39$, after two years they already agree to two decimal places. Two calm parts have together made up a restless whole.

You meet such links wherever several quantities change at the same time: in the successive tanks of a treatment plant, coupled masses in a machine, planets or the parameters of a model during learning. We cannot solve each equation separately, because the unknown of the second appears in the first. We will solve them together, as a **system**.

## Razlaga

**1. Three experiments.** Before we look for a rule, let us try three different starting points of the system above.

*Experiment 1: equal start $(1, 1)$.* If $y = x$, both equations say the same thing: $x' = -x + 2x = x$. The deviations stay equal and grow as $e^t$.

*Experiment 2: opposite start $(1, -1)$.* If $y = -x$, both equations say $x' = -x - 2x = -3x$. The deviations stay opposite and quickly die away as $e^{-3t}$.

*Experiment 3: start $(3, 1)$.* This belongs to neither of the two groups, but it is their sum: $(3, 1) = 2\cdot(1, 1) + 1\cdot(1, -1)$. Let us check whether we may also add the solutions:

$$x = 2e^t + e^{-3t}$$

$$y = 2e^t - e^{-3t}$$

The derivative of the first is $2e^t - 3e^{-3t}$, and the expression $-x + 2y$ gives the same. The second equation works out too.

| $t$ [years] | $x$ | $y$ |
|---|---|---|
| $0$ | $3.00$ | $1.00$ |
| $0.5$ | $3.52$ | $3.07$ |
| $1$ | $5.49$ | $5.39$ |
| $2$ | $14.78$ | $14.78$ |

:::risba graf
opis: A plane with axes x and y. The dashed lines y = x and y = −x are the special directions. The path starting at (3, 1) first quickly approaches the line y = x, then moves away along it up and to the right towards (4.99, 4.85). The mirror-image path starts at (1, 3) and approaches the same line from the other side.
x: -1 .. 5 | 1 | x
y: -1 .. 5 | 1 | y
enako: da
črta: -1; -1 -> 5; 5 | siva črtkano
črta: -1; 1 -> 1; -1 | siva črtkano
črta: 3,00; 1,00 -> 2,96; 1,29 -> 2,95; 1,56 -> 2,98; 1,81 -> 3,03; 2,06 -> 3,11; 2,29 -> 3,21; 2,53 -> 3,33; 2,76 -> 3,47; 3,00 -> 3,63; 3,23 -> 3,81; 3,48 -> 4,01; 3,73 -> 4,22; 3,99 -> 4,46; 4,27 -> 4,71; 4,55 -> 4,99; 4,85 | modra debelo
črta: 1,00; 3,00 -> 1,29; 2,96 -> 1,56; 2,95 -> 1,81; 2,98 -> 2,06; 3,03 -> 2,29; 3,11 -> 2,53; 3,21 -> 2,76; 3,33 -> 3,00; 3,47 -> 3,23; 3,63 -> 3,48; 3,81 -> 3,73; 4,01 -> 3,99; 4,22 -> 4,27; 4,46 -> 4,55; 4,71 -> 4,85; 4,99 | oranžna
točka: 3; 1 | (3, 1) | desno | modra
točka: 1; 3 | (1, 3) | levo | oranžna
:::

The plane with axes $x$ and $y$ is called the **phase plane**, and the curve along which the point $(x(t), y(t))$ travels is a **trajectory**.

The pattern: there are two special directions. If you start on one of them, you stay on it, and the sum of the two motions describes everything else. Try this in the app: leave the start at $(3, 1)$ and increase the time. Which part gets longer and which gets shorter? Then find a start for which both deviations settle down.

:::skica dve-smeri/razstavitev
opis: Interactive sketch. The phase plane of companies A and B; the student moves the start (initially (3, 1)) and the time (initially 0.3 years). The start is decomposed into parts along (1, 1) and along (1, −1). The first grows from 2 to 2.70, the second shrinks from 1 to 0.41, and their sum is the point (3.11, 2.29) on the trajectory. Both deviations settle down only if the start is on the line y = −x.
:::

Now let us give the special directions a name.

:::premisli
What would happen if the companies started at $(-2, 1)$? Will the deviations be positive or negative in the end? Decompose the start into the two special directions.
---
From $a(1, 1) + b(1, -1) = (-2, 1)$ we get $a = -\frac12$, $b = -\frac32$. The part with $e^{-3t}$ dies away, and $-\frac12e^t$ remains. Both deviations are negative in the end, although B started above the plan. What decides is the sign of the sum $x + y$ at the start.
:::

**2. Matrix notation.** We put the unknowns into a vector and the coefficients into a table of numbers, a **matrix**. A row of the matrix times the column gives the right-hand side of the corresponding equation:

$$\begin{pmatrix} x' \\ y' \end{pmatrix} = \begin{pmatrix} -1 & 2 \\ 2 & -1 \end{pmatrix}\begin{pmatrix} x \\ y \end{pmatrix}.$$

**Definition.** A **linear system** of first-order differential equations is

$$\vec x\,'(t) = A(t)\,\vec x(t) + \vec f(t),$$

where $\vec x = (x_1, \ldots, x_n)$ is the vector of unknown functions, $A(t)$ is an $n \times n$ matrix and $\vec f$ is a given vector function. If $\vec f = \vec 0$, the system is **homogeneous**. An **initial value problem** adds the condition $\vec x(t_0) = \vec x_0$.

**Theorem (existence and uniqueness).** If all the entries of $A(t)$ and $\vec f(t)$ are continuous on an interval $I$ and $t_0 \in I$, then for every $\vec x_0$ the initial value problem has exactly one solution, defined on the whole of $I$.

So we need exactly $n$ initial data, one for each unknown. For a constant matrix and a constant right-hand side, uniqueness also implies that different trajectories in the phase plane do not cross.

**3. The structure of the solutions.** The sum of solutions of a homogeneous system and any multiple of a solution are again solutions, because differentiation and multiplication by a matrix are linear.

**Theorem.** Let $\vec x_1(t), \ldots, \vec x_n(t)$ be solutions of a homogeneous system with continuous coefficients on $I$. If the vectors $\vec x_1(t_0), \ldots, \vec x_n(t_0)$ are linearly independent at one point $t_0$, they are independent at every point, and the general solution is $\vec x = C_1\vec x_1 + \cdots + C_n\vec x_n$.

**Proof.** Suppose that the vectors are dependent at some point $t_1$: $\sum C_i\vec x_i(t_1) = \vec 0$, with not all $C_i$ zero. The sum $\sum C_i\vec x_i(t)$ is a solution that equals $\vec 0$ at $t_1$. So is the zero solution, hence by uniqueness the sum is zero everywhere, including at $t_0$. This is a contradiction. For the second part take an arbitrary solution $\vec x$. Since $n$ independent vectors span $\mathbb{R}^n$, we can write $\vec x(t_0)$ as $\sum C_i\vec x_i(t_0)$. By uniqueness the equality holds for all $t$. $\square$

The matrix $\Phi(t)$ whose columns are these solutions is a **fundamental matrix**. The general solution is then $\Phi(t)\vec C$.

**4. The special directions get a name.** For a constant $A$ let us try a solution that stays on one direction: $\vec x = \vec v\,e^{\lambda t}$, $\vec v \neq \vec 0$. We substitute and cancel $e^{\lambda t}$:

$$A\vec v = \lambda\vec v.$$

**Definition.** The number $\lambda$ is an **eigenvalue** of the matrix $A$, and the non-zero vector $\vec v$ is its **eigenvector**, if $A\vec v = \lambda\vec v$.

The matrix merely stretches an eigenvector. The equation $(A - \lambda I)\vec v = \vec 0$ has a non-zero solution exactly when $\det(A - \lambda I) = 0$. For a $2 \times 2$ matrix with entries $a, b$ in the first row and $c, d$ in the second, this is

$$\lambda^2 - (a+d)\lambda + (ad - bc) = 0.$$

The sum $a + d$ is the **trace**, and $ad - bc$ is the **determinant**. For the companies the trace is $-2$ and the determinant $-3$, so $\lambda^2 + 2\lambda - 3 = (\lambda-1)(\lambda+3)$. We get exactly the $1$ and $-3$ from the experiments.

**Theorem.** If $A$ has $n$ linearly independent eigenvectors $\vec v_1, \ldots, \vec v_n$ with eigenvalues $\lambda_1, \ldots, \lambda_n$, the general solution of the homogeneous system is

$$\vec x = C_1\vec v_1e^{\lambda_1t} + \cdots + C_n\vec v_ne^{\lambda_nt}.$$

This follows from the previous theorem: every term is a solution, and at $t = 0$ we get the independent vectors $\vec v_i$. The condition is certainly satisfied if all the eigenvalues are distinct.

**5. A complex pair.** For $\lambda = \alpha \pm i\beta$ we take the eigenvector $\vec v = \vec p + i\vec q$ for $\alpha + i\beta$. The real and imaginary parts of the solution $\vec v\,e^{\lambda t}$ are real solutions:

$$\vec x_1 = e^{\alpha t}(\vec p\cos\beta t - \vec q\sin\beta t)$$

$$\vec x_2 = e^{\alpha t}(\vec p\sin\beta t + \vec q\cos\beta t)$$

**6. A double eigenvalue with only one direction.** For a $2 \times 2$ matrix the second solution is then missing. We look for it in the form

$$\vec x_2 = e^{\lambda t}(t\vec v + \vec w)$$

$$(A - \lambda I)\vec w = \vec v$$

Let us check: $\vec x_2\,' = e^{\lambda t}(\lambda t\vec v + \lambda\vec w + \vec v)$, while on the other side $A\vec x_2 = e^{\lambda t}(\lambda t\vec v + A\vec w)$. The expressions are equal exactly when $A\vec w = \lambda\vec w + \vec v$.

**7. A higher-order equation is a system in disguise.** For the oscillator $y'' + py' + qy = f(t)$ the state is determined by position and velocity. Let us take these as the unknowns: $x_1 = y$, $x_2 = y'$. Then $x_1' = x_2$, and the equation gives $x_2' = -qx_1 - px_2 + f$. In general we do the same with all derivatives up to order $n-1$.

**Theorem (reduction).** With $x_1 = y$, $x_2 = y'$, …, $x_n = y^{(n-1)}$, the equation $y^{(n)} + a_{n-1}y^{(n-1)} + \cdots + a_0y = f(t)$ is equivalent to the system

$$x_1' = x_2$$

$$x_2' = x_3$$

and so on up to the last equation

$$\begin{aligned} x_n' = {} & -a_0x_1 - a_1x_2 - \cdots \\ & - a_{n-1}x_n + f(t). \end{aligned}$$

**Proof.** If $y$ solves the equation, the functions defined in this way solve the system by construction. Conversely: the first $n-1$ equations say that $x_2 = x_1'$, $x_3 = x_1''$, …, $x_n = x_1^{(n-1)}$. The last equation is then exactly the original equation for $y = x_1$. $\square$

For $n = 2$ the matrix has rows $(0, 1)$ and $(-q, -p)$, trace $-p$ and determinant $q$. The eigenvalues solve $\lambda^2 + p\lambda + q = 0$: this is the characteristic equation you already know. The eigenvector for $\lambda$ is $(1, \lambda)$, since for $y = e^{\lambda t}$ the derivative is $\lambda$ times as large.

The reduction also works for **nonlinear** equations. The pendulum $\varphi'' = -\frac{g}{l}\sin\varphi$ becomes $x_1' = x_2$, $x_2' = -\frac{g}{l}\sin x_1$. Most computer solvers require exactly this form.

*The way back* is **elimination**: from the first equation of a $2 \times 2$ system we express $y$ (if $b \neq 0$), substitute it into the second and obtain a second-order equation for $x$.

:::premisli
Two masses on springs are described by two second-order equations. How many first-order equations does the equivalent system have, and why not just two?
---
Four. The state of each mass is determined by its position **and** its velocity, so we need two new unknowns per mass. From the two positions alone you cannot predict the future: the same position can continue to the left or to the right.
:::

**8. The non-homogeneous system.** Just as for a single equation, $\vec x = \vec x_h + \vec x_p$.

- If $\vec f = \vec b$ is constant and $\det A \neq 0$, a particular solution is the **equilibrium** $\vec x^*$, where $A\vec x^* + \vec b = \vec 0$.
- If $\vec f = \vec g\,e^{\mu t}$ and $\mu$ is **not** an eigenvalue, we take $\vec x_p = \vec w\,e^{\mu t}$ and obtain $(A - \mu I)\vec w = -\vec g$.
- In general **variation of parameters** applies. The trial solution $\Phi(t)\vec C(t)$ gives $\Phi'\vec C + \Phi\vec C\,' = A\Phi\vec C + \vec f$. Since $\Phi' = A\Phi$, what remains is $\Phi\vec C\,' = \vec f$, so

$$\vec x_p = \Phi(t)\int \Phi^{-1}(t)\vec f(t)\,dt.$$

**9. Where does the solution go?** The equilibrium $\vec 0$ of a homogeneous system with a constant matrix is **asymptotically stable** if all solutions tend to it. This holds exactly when all the eigenvalues have a negative real part. For $2 \times 2$ the condition is simple: trace $< 0$ and determinant $> 0$.

| Eigenvalues | Phase portrait |
|---|---|
| real, $\lambda_1\lambda_2 > 0$ | node |
| real, $\lambda_1\lambda_2 < 0$ | saddle |
| $\alpha \pm i\beta$, $\alpha \neq 0$ | spiral |
| $\pm i\beta$ | centre |

A **phase portrait** is a picture of typical trajectories. At a node the solutions approach the equilibrium or run away from it without circling, at a spiral they circle as they do so. A saddle is always unstable. At a centre the trajectories are closed curves. The companies from the introduction have a saddle: one direction settles down, the other runs away. Since the determinant $-3$ is negative, the negative trace does not help.

## Rešeni primeri

### Example 1: a shock absorber as a system

A mass of $2\,\mathrm{kg}$ in a machine is on a spring of $600\,\mathrm{N/m}$ and a damper of $80\,\mathrm{N\,s/m}$. A constant force of $30\,\mathrm{N}$ acts on it. Initially it is displaced by $0.02\,\mathrm{m}$ and at rest. Convert the equation of motion into a system, and find the eigenvalues and the equilibrium position.

**Podatki:** $m = 2\,\mathrm{kg}$, $k = 600\,\mathrm{N/m}$, $c = 80\,\mathrm{N\,s/m}$, $F = 30\,\mathrm{N}$, $y(0) = 0.02\,\mathrm{m}$, $y'(0) = 0$
**Iščemo:** the system with its initial condition, the eigenvalues, the equilibrium

:::formula
$my'' + cy' + ky = F$; $x_1 = y$, $x_2 = y'$
:::

**Rešitev:**

1. First we divide by the mass so that the leading coefficient is $1$: $y'' + 40y' + 300y = 15$.
2. The new unknowns are $x_1 = y$ (position) and $x_2 = y'$ (velocity). We get $x_1' = x_2$ and $x_2' = -300x_1 - 40x_2 + 15$.
3. The initial condition is $x_1(0) = 0.02$, $x_2(0) = 0$.
4. The trace is $-40$, the determinant $300$:

   $$\begin{aligned} & \lambda^2 + 40\lambda + 300 \\ & = (\lambda+10)(\lambda+30). \end{aligned}$$

   The eigenvalues are $-10\,\mathrm{s^{-1}}$ and $-30\,\mathrm{s^{-1}}$.
5. In equilibrium both derivatives are zero: $x_2 = 0$ and $x_1 = \frac{15}{300} = 0.05\,\mathrm{m}$.
6. Answer: the mass approaches the position $5\,\mathrm{cm}$ without oscillating (real negative eigenvalues, a stable node).

### Example 2: two tanks of a treatment plant

Tank 1 ($1000\,\mathrm{m^3}$) receives $2000\,\mathrm{m^3}$ of water per day with $5\,\mathrm{g/m^3}$ of nitrate. From it $3000\,\mathrm{m^3}$ per day flows into tank 2 ($1500\,\mathrm{m^3}$). From there $1000\,\mathrm{m^3}$ per day returns to tank 1, and $2000\,\mathrm{m^3}$ drains into the river. In tank 2 bacteria produce a further $6\,\mathrm{kg}$ of nitrate per day. After a breakdown the concentrations are $9$ and $8\,\mathrm{g/m^3}$. How do they change, and when is there most nitrate in the river?

**Podatki:** $V_1 = 1000\,\mathrm{m^3}$, $V_2 = 1500\,\mathrm{m^3}$, flow rates $2000$, $3000$ and $1000\,\mathrm{m^3}$ per day, inflow $5\,\mathrm{g/m^3}$, production $6000\,\mathrm{g}$ per day, $c_1(0) = 9$, $c_2(0) = 8\,\mathrm{g/m^3}$
**Iščemo:** $c_1(t)$, $c_2(t)$ and the time of the largest $c_2$

:::formula
Mass balance: $V\,c' = $ mass inflow $-$ mass outflow $+$ production; then $\vec c = \vec c^* + C_1\vec v_1e^{\lambda_1t} + C_2\vec v_2e^{\lambda_2t}$
:::

**Rešitev:**

1. The balance for the first tank:

   $$\begin{aligned} 1000c_1' = {} & 2000 \cdot 5 \\ & + 1000c_2 \\ & - 3000c_1, \end{aligned}$$

   so $c_1' = -3c_1 + c_2 + 10$.
2. The balance for the second:

   $$\begin{aligned} 1500c_2' = {} & 3000c_1 - 3000c_2 \\ & + 6000, \end{aligned}$$

   so $c_2' = 2c_1 - 2c_2 + 4$.
3. Equilibrium: the second equation gives $c_2 = c_1 + 2$, the first $2c_1 = 12$. We get $c_1^* = 6$ and $c_2^* = 8$.
4. The trace is $-5$, the determinant $6 - 2 = 4$:

   $$\begin{aligned} & \lambda^2 + 5\lambda + 4 \\ & = (\lambda+1)(\lambda+4). \end{aligned}$$

   The eigenvalues are $-1$ and $-4$ per day.
5. For $\lambda = -1$: $-2v_1 + v_2 = 0$, vector $(1, 2)$. For $\lambda = -4$: $v_1 + v_2 = 0$, vector $(1, -1)$.
6. The initial **deviation from equilibrium** is

   $$\begin{aligned} (3, 0) = {} & 1\cdot(1, 2) \\ & + 2\cdot(1, -1). \end{aligned}$$

   Therefore $c_1 = 6 + e^{-t} + 2e^{-4t}$ and $c_2 = 8 + 2e^{-t} - 2e^{-4t}$.
7. $c_2' = -2e^{-t} + 8e^{-4t} = 0$ gives $e^{3t} = 4$, so $t = \frac{\ln 4}{3} \approx 0.462$ days, approximately $11$ hours. At that time $c_2 \approx 8.94\,\mathrm{g/m^3}$.
8. Answer: the concentrations return to $6$ and $8\,\mathrm{g/m^3}$. The concentration in the second tank already equals the equilibrium value at the start, yet it still rises to $8.94\,\mathrm{g/m^3}$, because the pollution arrives with a delay.

### Example 3: cooling a reactor (exam level)

In a reactor, because of a reaction that releases heat, any temperature deviation $x$ increases by itself. A cooling valve corrects it: its effect $y$ follows the temperature with a delay. Both are measured in kelvins, time in minutes. After start-up a disturbance $e^{-2t}$ also acts:

$$x' = x - 2y + e^{-2t}$$

$$y' = 5x - 5y$$

Initially $x = 3$, the valve is closed, $y = 0$. Find the solution and determine whether the cooling settles the reactor.

**Podatki:** the system above, $x(0) = 3\,\mathrm{K}$, $y(0) = 0$
**Iščemo:** $x(t)$, $y(t)$ and stability

:::formula
$\det(A - \lambda I) = 0$; for $\lambda = \alpha + i\beta$ and $\vec v = \vec p + i\vec q$ the real solutions from point 5; $\vec x_p = \vec w\,e^{-2t}$
:::

**Rešitev:**

1. The trace is $1 - 5 = -4$, the determinant $-5 + 10 = 5$. From $\lambda^2 + 4\lambda + 5 = 0$ it follows that $\lambda = -2 \pm i$. The real part is negative, so the system with cooling is stable. Without the valve we would have $x' = x + e^{-2t}$ and the temperature would run away.
2. The eigenvector for $-2 + i$: from $(3 - i)v_1 - 2v_2 = 0$ we take $\vec v = (2, 3 - i)$. So $\vec p = (2, 3)$ and $\vec q = (0, -1)$.
3. The real solutions are

   $$\begin{aligned} \vec x_1 = e^{-2t}(& 2\cos t,  \\ & 3\cos t + \sin t) \end{aligned}$$

   $$\begin{aligned} \vec x_2 = e^{-2t}(& 2\sin t,  \\ & 3\sin t - \cos t) \end{aligned}$$
4. The number $-2$ is not an eigenvalue (that is $-2 \pm i$), so $\vec x_p = (w_1, w_2)e^{-2t}$ is sufficient. We substitute: $3w_1 - 2w_2 = -1$ and $5w_1 - 3w_2 = 0$.
5. The solution of this system is $w_1 = 3$, $w_2 = 5$.
6. We apply the initial condition to the complete solution: $2C_1 + 3 = 3$ gives $C_1 = 0$. From $3C_1 - C_2 + 5 = 0$ it follows that $C_2 = 5$.
7. We get

   $$x = (3 + 10\sin t)e^{-2t}$$

   $$\begin{aligned} y = (& 5 + 15\sin t \\ & - 5\cos t)e^{-2t} \end{aligned}$$
8. Check at $t = 0$: the equation gives $x'(0) = 3 - 0 + 1 = 4$, the solution $10 - 6 = 4$.
9. Answer: the temperature first rises a little more (to about $3.34\,\mathrm{K}$ after $0.19$ minutes, because the valve lags), then both quantities tend to zero. The cooling settles the reactor.

### Example 4: your turn – steepest descent

When training a model we look for the parameters $x$, $y$ that give the smallest error $E = x^2 + xy + y^2$. **Steepest descent** moves them in the direction of the fastest decrease: $x' = -\frac{\partial E}{\partial x}$, $y' = -\frac{\partial E}{\partial y}$. The symbol $\frac{\partial E}{\partial x}$ means the derivative with respect to $x$ in which $y$ is treated as a constant. We start at $(4, 0)$. Along which direction do we approach the minimum $(0, 0)$?

**Podatki:** $E = x^2 + xy + y^2$, $x(0) = 4$, $y(0) = 0$, time without a unit
**Iščemo:** $x(t)$, $y(t)$ and the direction of approach

:::formula
$x' = -2x - y$, $y' = -x - 2y$; $\vec x = C_1\vec v_1e^{\lambda_1t} + C_2\vec v_2e^{\lambda_2t}$
:::

**Rešitev:**

1. The trace is $-4$, the determinant $4 - 1 = 3$, so

   $$\begin{aligned} & \lambda^2 + 4\lambda + 3 \\ & = (\lambda+1)(\lambda+3). \end{aligned}$$
2. For $\lambda = -1$ we have $\vec v_1 = (1, -1)$, for $\lambda = -3$ we have $\vec v_2 = (1, 1)$.
3. Determine the constants and decide which term remains last:

:::premisli
What is the solution, and along which direction does the point reach the minimum?
---
$C_1 + C_2 = 4$ and $-C_1 + C_2 = 0$, so $C_1 = C_2 = 2$. The solution is $x = 2e^{-t} + 2e^{-3t}$, $y = -2e^{-t} + 2e^{-3t}$. The term with $e^{-3t}$ dies away sooner, so the point approaches the minimum along $(1, -1)$. This is the direction in which $E$ is flattest; it is exactly such a direction that slows down learning.
:::

## Pogoste napake

- **Each equation on its own.** From $x' = -x + 2y$ someone writes $x = Ce^{-t} + 2y$, as if $y$ were a constant. The unknowns change at the same time, so we solve for them together, with eigenvectors or by elimination.
- **Stability from the diagonal.** Negative numbers on the diagonal do not yet mean settling down. The introductory system has $-1$ and $-1$ on the diagonal, but an eigenvalue of $1$. Check the trace **and** the determinant.
- **Reduction without dividing.** For $2y'' + 8y' + 6y = 10$ you must first divide by $2$. The rule for the last row holds only for the leading coefficient $1$; all the coefficients get the opposite sign.
- **Initial condition without the equilibrium.** The constants $C_i$ describe the deviation from the particular solution. That is why in Example 2 we decompose $(3, 0)$, not $(9, 8)$.
- **The scalar constant $C$ with a vector.** You may multiply an eigenvector by a number, but you may not multiply each component by its own constant. A system of two equations has two constants, not four.

## Povzetek

- **A linear system** is written with a matrix:

$$\vec x\,' = A\vec x + \vec f$$

- **The initial condition** has as many data as there are unknowns.
- An **eigenvector** is a direction on which the solution stays; the **eigenvalue** tells us the rate of growth.
- **The general homogeneous solution** with $n$ independent eigenvectors is the sum of the terms $C_i\vec v_ie^{\lambda_it}$.
- **A complex pair** $\alpha \pm i\beta$ gives a spiral or a closed curve.
- **Reduction** of an equation of order $n$: the unknowns are $y, y', \ldots, y^{(n-1)}$.
- **A non-homogeneous system:** add one particular solution, e.g. the equilibrium.
- **Stability:** all real parts are negative; for $2 \times 2$ trace $< 0$ and determinant $> 0$.

## Za izpit

You must be able to state:

- the definition of a linear system and of an initial value problem;
- the existence and uniqueness theorem with the condition of continuity;
- the theorem on the general solution from $n$ independent solutions, with proof;
- the reduction of an equation of order $n$ to a system and the proof of equivalence;
- why $\vec v\,e^{\lambda t}$ is a solution exactly when $A\vec v = \lambda\vec v$;
- the derivation of variation of parameters with a fundamental matrix.

### Task 1

Two trolleys, each of mass $1\,\mathrm{kg}$, stand in a row. The first is attached to a wall by a spring of $300\,\mathrm{N/m}$, and a spring of $200\,\mathrm{N/m}$ connects it to the second. There is no friction. The displacements from equilibrium are $x$ and $y$. We displace the first trolley by $5\,\mathrm{cm}$, hold the second in its equilibrium position, then release both from rest at the same time. (a) Write down the equations of motion and convert them into a first-order system. (b) Find the natural angular frequencies. (c) Determine $x(t)$ and $y(t)$.

**Rešitev:**

1. (a) The forces $-300x$ and $200(y - x)$ act on the first trolley, and $-200(y - x)$ on the second. Therefore $x'' = -500x + 200y$ and $y'' = 200x - 200y$.
2. With $x_1 = x$, $x_2 = x'$, $x_3 = y$, $x_4 = y'$ we get $x_1' = x_2$, $x_2' = -500x_1 + 200x_3$, $x_3' = x_4$, $x_4' = 200x_1 - 200x_3$. The initial condition is $(5, 0, 0, 0)$ in centimetres and seconds.
3. (b) We look for an oscillation in which both trolleys oscillate in the same way: $(x, y) = \vec v\cos\omega t$. We substitute: $-\omega^2\vec v = M\vec v$, where $M$ has rows $(-500, 200)$ and $(200, -200)$. So the number $\mu = -\omega^2$ is an eigenvalue of the matrix $M$.
4. The trace is $-700$, the determinant $60000$:

   $$\begin{aligned} & \mu^2 + 700\mu + 60000 \\ & = (\mu+100)(\mu+600). \end{aligned}$$

   We get $\omega_1 = 10\,\mathrm{s^{-1}}$ and $\omega_2 = \sqrt{600} \approx 24.5\,\mathrm{s^{-1}}$.
5. For $\mu = -100$: $-400v_1 + 200v_2 = 0$, vector $(1, 2)$. For $\mu = -600$: $100v_1 + 200v_2 = 0$, vector $(2, -1)$.
6. (c) Since the initial velocity is zero, there are no sine terms. From $a(1, 2) + b(2, -1) = (5, 0)$ we get $a = 1$, $b = 2$.
7. Answer (in cm): $x = \cos 10t + 4\cos(24.5t)$ and $y = 2\cos 10t - 2\cos(24.5t)$. The slow oscillation moves the trolleys in the same direction, the fast one in opposite directions. The system of four equations has eigenvalues $\pm 10i$ and $\pm i\sqrt{600}$.

### Task 2

A trader changes the price according to the stock level. Let $s$ be the deviation of the stock and $p$ the deviation of the price from equilibrium (without units, time in weeks). A higher price reduces sales, so the stock grows: $s' = p$. The trader responds with $p' = -4s - ap$, where $a \geq 0$ is the response to the rate of change of the stock. (a) Convert the system into a second-order equation for $s$. (b) Describe the behaviour for every $a \geq 0$. (c) For $a = 4$ solve the system with $s(0) = 1$, $p(0) = 0$ using eigenvectors.

**Rešitev:**

1. (a) We differentiate the first equation and substitute the second: $s'' = p' = -4s - ap$. Since $p = s'$, we have $s'' = -4s - as'$, so $s'' + as' + 4s = 0$.
2. (b) The trace is $-a$, the determinant $4$, so $\lambda = \frac{-a \pm \sqrt{a^2-16}}{2}$. For $a = 0$ we have $\lambda = \pm 2i$: a centre, the stock and the price oscillate endlessly with a period of $\pi$ weeks.
3. For $0 < a < 4$ the real part $-\frac{a}{2}$ is negative: a stable spiral, a damped oscillation. For $a = 4$, $\lambda = -2$ is a double eigenvalue: the node is stable, there is no longer any oscillation. For $a > 4$ the eigenvalues are real, distinct and negative: a stable node without oscillation.
4. (c) For $a = 4$, $A$ has rows $(0, 1)$ and $(-4, -4)$, so $A + 2I$ has rows $(2, 1)$ and $(-4, -2)$. For $\lambda = -2$ we solve $2v_1 + v_2 = 0$. The only direction is $\vec v = (1, -2)$, because the matrix $A + 2I$ is not the zero matrix.
5. We look for $\vec w$ with $(A + 2I)\vec w = \vec v$: $2w_1 + w_2 = 1$ and $-4w_1 - 2w_2 = -2$. We take $\vec w = (0, 1)$.
6. The general solution is $e^{-2t}\left[C_1\vec v + C_2(t\vec v + \vec w)\right]$. At $t = 0$ we have $C_1 = 1$ and $-2C_1 + C_2 = 0$, so $C_2 = 2$.
7. Answer: $s = (1 + 2t)e^{-2t}$ and $p = -4te^{-2t}$. Check:

   $$\begin{aligned} s' &= 2e^{-2t} - 2(1+2t)e^{-2t} \\ &= -4te^{-2t} = p. \end{aligned}$$

### Task 3

In a simulation of the flight of a space probe, the program accepts only first-order systems. (a) State precisely and prove the theorem on the reduction of an equation of order $n$ to a system. (b) Prove that, for constant coefficients and $f = 0$, the number $\lambda$ is an eigenvalue of the resulting matrix exactly when $\lambda^n + a_{n-1}\lambda^{n-1} + \cdots + a_0 = 0$. (c) Reduce the equation $r'' = -\frac{k}{r^2}$ for the probe moving vertically away from a planet. Is the system linear?

**Rešitev:**

1. (a) Claim: the function $y$ solves the equation

   $$\begin{aligned} y^{(n)} &+ a_{n-1}y^{(n-1)} \\ &+ \cdots + a_0y = f \end{aligned}$$

   exactly when the vector $\vec x$ with components $x_i = y^{(i-1)}$ solves the system $x_i' = x_{i+1}$ for $i < n$ and

   $$\begin{aligned} x_n' = {} & -a_0x_1 - \cdots \\ & - a_{n-1}x_n + f. \end{aligned}$$
2. In the first direction the equations $x_i' = x_{i+1}$ hold by definition, and the last one is the rearranged original equation. In the other direction, from the first $n-1$ equations we obtain $x_{i+1} = x_1^{(i)}$ one after another; the last equation is then the original equation for $y = x_1$.
3. (b) Let $A\vec v = \lambda\vec v$. The first $n-1$ rows give $v_2 = \lambda v_1$, $v_3 = \lambda^2v_1$, …, $v_n = \lambda^{n-1}v_1$. If $v_1 = 0$, then $\vec v = \vec 0$, which is not allowed. So we may take $v_1 = 1$.
4. The last row says

   $$\begin{aligned} & -a_0 - a_1\lambda - \cdots \\ & - a_{n-1}\lambda^{n-1} = \lambda^n, \end{aligned}$$

   which is the required equation. Conversely: if $\lambda$ solves this equation, the vector $(1, \lambda, \ldots, \lambda^{n-1})$ satisfies all the rows and is an eigenvector.
5. (c) With $x_1 = r$, $x_2 = r'$ we get $x_1' = x_2$ and $x_2' = -\frac{k}{x_1^2}$.
6. Answer: the system is not linear, because the unknown $x_1$ appears in the denominator. The reduction still holds, but the eigenvector method does not.

## Drugače: Korak za korakom s številkami

How does a computer solve a system? Take the damped oscillator $s'' + 2s' + 5s = 0$, $s(0) = 1$, $s'(0) = 0$. We reduce it: $s' = p$, $p' = -5s - 2p$. In each step $h = 0.1$, **Euler's method** takes the current rate of change and makes a straight step.

1. At $t = 0$ we have $s = 1$, $p = 0$. The rates are $s' = 0$ and $p' = -5$.
2. The new $s = 1 + 0.1 \cdot 0 = 1$, the new $p = 0 + 0.1 \cdot (-5) = -0.5$.
3. Now $s' = -0.5$ and

   $$\begin{aligned} p' &= -5 \cdot 1 - 2 \cdot (-0.5) \\ &= -4. \end{aligned}$$

   Calculate both rates from the **old** values.
4. The new $s$ and the new $p$ are

   $$s = 1 + 0.1 \cdot (-0.5) = 0.95$$

   $$\begin{aligned} p &= -0.5 + 0.1 \cdot (-4) \\ &= -0.9 \end{aligned}$$

| $t$ | $s$ Euler | $s$ exact |
|---|---|---|
| $0.1$ | $1.000$ | $0.977$ |
| $0.2$ | $0.950$ | $0.914$ |
| $0.3$ | $0.860$ | $0.821$ |
| $0.4$ | $0.741$ | $0.707$ |

The exact solution is $s = e^{-t}\left(\cos 2t + \frac12\sin 2t\right)$. With a step ten times smaller we already get $0.710$ at $t = 0.4$. Without the reduction to a system the method would not know how to advance, since the equation itself gives only the acceleration.

## Drugače: Uporaba v stroki

- **Mechanical engineering.** The eigenvalues of a model of a vehicle or a machine tool tell us at which frequencies the structure starts to vibrate. The designer moves them away from the frequency of the engine.
- **Water management.** Chains of lakes and tanks are linear systems as in Example 2. The slowest eigenvalue tells us how long the environment feels a discharge.
- **Finance.** Two linked interest rates or exchange rates that the market pulls towards a long-term average have, on average, the same form as the tanks.
- **Bioinformatics.** The amounts of messenger RNA and protein (the transcript of a gene and its product) form a system of two equations: the RNA produces the protein, and both decay.
- **Astrophysics.** The motion of $N$ bodies in space is a system of $6N$ first-order equations: three positions and three velocities per body.

## Drugače: Bolj natančno

**The matrix exponential.** The equation $x' = ax$ has the solution $e^{at}x_0$. For a constant matrix exactly the same formula holds, if we define the exponential function by the series

$$e^{At} = I + At + \frac{A^2t^2}{2!} + \frac{A^3t^3}{3!} + \cdots$$

The series converges for every matrix and every $t$. We differentiate term by term and get $(e^{At})' = Ae^{At}$, so $\vec x = e^{At}\vec x_0$ is the solution of the initial value problem. The matrix $e^{At}$ is the fundamental matrix that equals $I$ at $t = 0$.

Variation of parameters takes the form

$$\vec x(t) = e^{At}\vec x_0 + \int_0^t e^{A(t-\tau)}\vec f(\tau)\,d\tau.$$

**Warning.** The rule $e^{A+B} = e^Ae^B$ certainly holds when the matrices commute, $AB = BA$, but otherwise as a rule it does not. So for a variable matrix $A(t)$ the solution is as a rule **not** $e^{\int A(t)\,dt}\vec x_0$, although this is true for a single equation.

**Why are the trace and the determinant enough?** For $2 \times 2$ the trace is the sum and the determinant the product of the eigenvalues. For real eigenvalues a positive product means the same sign, and a negative sum means that this sign is minus. For a pair $\alpha \pm i\beta$ the product $\alpha^2 + \beta^2$ is always positive, and the sum is $2\alpha$ and decides the stability.

## Preveri se

? Which statement about the reduction of the equation $y^{(4)} + 3y'' + y = \sin t$ to a first-order system is correct?
- We get a system of two equations, because apart from the fourth derivative only $y$ and $y''$ appear in the equation.
~ The number of equations is determined by the order, not by the number of terms. The missing derivatives simply have the coefficient $0$.
+ We get a system of four equations, and the initial conditions are $y$, $y'$, $y''$ and $y'''$ at the same point.
- The reduction is not possible, because the equation is not homogeneous.
~ The right-hand side $\sin t$ is simply added in the last row.
> The unknowns are $x_1 = y$, $x_2 = y'$, $x_3 = y''$, $x_4 = y'''$, and the last equation is $x_4' = -x_1 - 3x_3 + \sin t$.

? Two types of cells that change into each other grow in a tissue: $x' = x + 2y$, $y' = 3x + 2y$ ($x$, $y$ in millions, initial values positive). What value does the ratio $\frac{y}{x}$ tend to after a long time? Enter a decimal number.
= 1.5 | 0.01
~ 0.67 | This is the inverted ratio $\frac{x}{y}$.
~ -1 | This is the ratio for the eigenvalue $-1$, whose term dies away. The larger eigenvalue $4$ decides.
> $\lambda^2 - 3\lambda - 4 = (\lambda-4)(\lambda+1)$. For $\lambda = 4$ we have $-3x + 2y = 0$, so $\frac{y}{x} = \frac32$. The term with $e^{4t}$ prevails.

? A student reduces $2y'' + 6y' + 4y = 8$. (1) $x_1 = y$, $x_2 = y'$. (2) $x_1' = x_2$. (3) $x_2' = -4x_1 - 6x_2 + 8$. Where is the mistake?
- In step (1): the other unknowns should be $y'$ and $y''$.
~ For second order the state consists of $y$ and $y'$. The derivative $y''$ is expressed from the equation.
- In step (2): it should be $x_1' = -x_2$.
~ By definition $x_1' = y' = x_2$, the sign is plus.
+ In step (3): before reading off the coefficients the student did not divide by $2$.
> First $y'' + 3y' + 2y = 4$, then $x_2' = -2x_1 - 3x_2 + 4$.

? The figure shows the trajectories of two oscillators in the phase plane (displacement horizontally, velocity vertically). Which comparison is correct?
:::risba graf
opis: Two trajectories around the origin. Curve A is a closed circle of radius 3. Curve B starts at the same point (3, 0) and winds its way towards the origin.
x: -4 .. 4 | 1 | displacement
y: -4 .. 4 | 1 | velocity
enako: da
krog: 0; 0 | 3 | oranžna črtkano
črta: 3,00; 0,00 -> 2,89; -0,80 -> 2,57; -1,47 -> 2,08; -1,97 -> 1,48; -2,29 -> 0,81; -2,42 -> 0,14; -2,35 -> -0,49; -2,11 -> -1,03; -1,73 -> -1,45; -1,26 -> -1,73; -0,73 -> -1,85; -0,18 -> -1,83; 0,33 -> -1,68; 0,78 -> -1,41; 1,13 -> -1,05; 1,37 -> -0,65; 1,49 -> -0,23; 1,49 -> 0,17; 1,37 -> 0,53; 1,17 -> 0,82; 0,89 -> 1,02; 0,57 -> 1,13; 0,23 -> 1,15; -0,10 -> 1,08; -0,39 -> 0,94; -0,63 -> 0,74; -0,81 -> 0,49; -0,91 -> 0,23; -0,93 -> -0,02; -0,88 -> -0,25; -0,77 -> -0,45; -0,62 -> -0,60; -0,42 -> -0,69; -0,22 -> -0,72; -0,01 -> -0,69; 0,18 -> -0,62; 0,34 -> -0,50; 0,47 -> -0,36; 0,55 -> -0,20; 0,58 -> -0,04; 0,56 -> 0,11; 0,51 -> 0,24; 0,42 -> 0,34; 0,31 -> 0,41; 0,18 -> 0,44; 0,05 | modra
točka: 3; 0 | start | levo nad
napis: -2,4; 2,6 | A | sredina | oranžna
napis: -1,3; 0,4 | B | sredina | modra
:::
- A has real eigenvalues, B complex ones.
~ Circling around the origin always means a complex pair. Real eigenvalues do not give a closed curve.
+ A has eigenvalues $\pm i\beta$, and B $\alpha \pm i\beta$ with $\alpha < 0$.
- Both have $\alpha < 0$, B just oscillates faster.
~ For $\alpha < 0$ A would also approach the origin. A returns to the same curve, so $\alpha = 0$.
> The real part decides about the approach, the imaginary part about the rotation. A is an undamped oscillator, B a damped one.

? A trader corrects the price only according to the deviation of the stock: $s' = p$, $p' = -4s$. The stock and the price have been oscillating with the same amplitude for months. What should the trader change so that they settle down?
- Respond more strongly to the stock, e.g. $p' = -9s$.
~ The eigenvalues are then $\pm3i$: the oscillation is only faster, but it still does not die away.
- Respond more weakly to the stock, e.g. $p' = -s$.
~ The eigenvalues are $\pm i$: the oscillation is slower, but still undamped.
+ Respond also to the rate of change of the stock, e.g. $p' = -4s - 2p$.
> The trace must be negative. The term $-2p$ gives trace $-2$ and determinant $4$, so $\lambda = -1 \pm i\sqrt3$ and the oscillation dies away.

<<RACUN
resi: x^2+2*x-3=0 | x | -3, 1
resi: a+b=-2, a-b=1 | a, b | a=-1/2, b=-3/2
vrednost: 2*e+e^(-3) | 5.49
vrednost: 2*e-e^(-3) | 5.39
resi: x^2+40*x+300=0 | x | -30, -10
resi: -3*x+y+10=0, 2*x-2*y+4=0 | x, y | x=6, y=8
resi: x^2+5*x+4=0 | x | -4, -1
vrednost: ln(4)/3 | 0.462
vrednost: 8+2*4^(-1/3)-2*4^(-4/3) | 8.94
resi: 3*a-2*b=-1, 5*a-3*b=0 | a, b | a=3, b=5
odvod: (3+10*sin(t))*e^(-2*t) | t | (3+10*sin(t))*e^(-2*t)-2*(5+15*sin(t)-5*cos(t))*e^(-2*t)+e^(-2*t)
odvod: (5+15*sin(t)-5*cos(t))*e^(-2*t) | t | 5*(3+10*sin(t))*e^(-2*t)-5*(5+15*sin(t)-5*cos(t))*e^(-2*t)
odvod: 2*e^(-t)+2*e^(-3*t) | t | -2*(2*e^(-t)+2*e^(-3*t))-(-2*e^(-t)+2*e^(-3*t))
resi: x^2+700*x+60000=0 | x | -600, -100
resi: a+2*b=5, 2*a-b=0 | a, b | a=1, b=2
odvod: (1+2*t)*e^(-2*t) | t | -4*t*e^(-2*t)
odvod: -4*t*e^(-2*t) | t | -4*(1+2*t)*e^(-2*t)+16*t*e^(-2*t)
vrednost: e^(-0.4)*(cos(0.8)+sin(0.8)/2) | 0.707
resi: x^2-3*x-4=0 | x | -1, 4
>>

:::simboli
x, y | unknown functions of the system | | | their meaning and unit are described in each example
t | time | | |
x_1, x_2, x_3, x_n | components of the vector of unknowns | | | in the reduction: the function and its derivatives
\vec x | vector of unknown functions | | |
\vec x_1, \vec x_2 | individual solutions of the homogeneous system | | |
\vec x_0 | initial vector | \vec x(0) = \vec x_0 | |
\vec x_p | particular solution of the system | | |
A | coefficient matrix | | |
\vec f, f | given right-hand side | | |
n | number of unknowns or order of the equation | | – |
\lambda, \lambda_1, \lambda_2, \lambda_n | eigenvalue of the matrix | \det(A - \lambda I) = 0 | |
\vec v, \vec v_1, \vec v_2, \vec v_n | eigenvector | A\vec v = \lambda\vec v | |
C_1, C_2, C_n | constants of the general solution | | |
a, b, c, d | entries of a $2 \times 2$ matrix | | | in Example 1 $c$ is the damping coefficient in N s/m, in Task 2 $a$ is the response to the rate of change of the stock
c_1, c_2 | nitrate concentrations in the tanks | | g/m^3 |
\omega, \omega_1, \omega_2 | angular frequency | \omega^2 = -\mu | s^{-1} |
I | identity matrix | | |
\alpha | real part of the eigenvalue | | |
\beta | imaginary part of the eigenvalue | | |
\vec p, \vec q | real and imaginary parts of the eigenvector | \vec v = \vec p + i\vec q | |
\vec w | additional vector for a double eigenvalue | (A - \lambda I)\vec w = \vec v | | in Example 3 the vector of the trial solution
a_0, a_1, a_{n-1} | coefficients of the higher-order equation | | |
s | deviation of the stock or displacement of the oscillator | | | in the trader task and in Euler's method
p | deviation of the price or velocity of the oscillator | p = s' | | in the explanation the coefficient of the second-order equation
\mu | eigenvalue of the matrix $M$ (Task 1) | \mu = -\omega^2 | s^{-2} | in the explanation the exponent of the right-hand side
\Phi | fundamental matrix | \Phi' = A\Phi | |
\vec c | vector of concentrations in the tanks | | g/m^3 | the asterisk denotes the equilibrium
V | volume of a tank | | m^3 |
m | mass | | kg |
k | spring constant | | N/m | in Task 3 the constant of the planet's attraction
F | constant force | | N |
E | error of the model | E = x^2 + xy + y^2 | |
\tau | integration variable | | |
e | base of the natural logarithm | | – |
i | imaginary unit | i^2 = -1 | – |
:::
