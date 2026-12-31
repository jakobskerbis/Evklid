---
izvirnik: 736fe8a06cfd
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An exam question: *A basin at a wastewater treatment plant initially contains $10\,\mathrm{mg/L}$ of ammonium. Bacteria break it down according to the equation*

$$c' = -\frac{6c}{2 + c}$$

*where $c$ is the concentration in milligrams per litre and $t$ is the time in hours. What is the concentration after two hours? The error should be less than $0.01\,\mathrm{mg/L}$.*

The equation says that at a high concentration the bacteria work at almost full speed, while at a low one they run short of food. You can separate the variables, but after integrating you get

$$c + 2\ln c = 10 + 2\ln 10 - 6t$$

and $c$ remains trapped both inside the logarithm and outside it. There is no formula for $c(t)$ in terms of elementary functions. If the wastewater inflow varies according to measured data, even the integration fails.

Nevertheless you know something very useful: at every moment you can calculate **how fast** the concentration is changing. From the rate alone we will build the solution step by step, and at the end we will solve the problem and prove that the accuracy has been achieved.

## Razlaga

**1. The initial value problem.** We are looking for a function $y(t)$ for which we know a formula for the derivative and one value:

$$y' = f(t, y), \qquad y(t_0) = y_0$$

The number $f(t, y)$ is the gradient of the solution passing through the point $(t,\ y)$. So the right-hand side assigns a direction to every point of the plane, and the initial condition chooses which curve we follow.

**Theorem (existence and uniqueness).** Let $f$ be continuous on the strip $t_0 \le t \le T$, $y \in \mathbb{R}$, and let there be a constant $L$ such that the **Lipschitz condition** holds:

$$|f(t, y) - f(t, z)| \le L\,|y - z|$$

for all $t$ in the interval and all $y, z$. Then the initial value problem has exactly one solution on $[t_0,\ T]$.

The condition limits how quickly the gradient changes with $y$. If $f$ is differentiable with respect to $y$ and $\left|\frac{\partial f}{\partial y}\right| \le L$, it is satisfied.

*Preizkus:* what is $L$ for $f(t, y) = -0.5y$? $0.5$.

**2. Euler's method: follow the tangent.** After a solvent spill in a hall, ventilation reduces the vapour concentration according to the equation $y' = -0.5y$; the initial value is $8\,\mathrm{mg/m^3}$ and time is measured in hours. At the start the gradient is $-0.5 \cdot 8 = -4$. If it stayed the same for one hour, the concentration would fall to $8 - 4 = 4$. There we measure the new gradient, $-2$, and continue to $4 - 2 = 2$.

We choose a **step** $h$, times $t_n = t_0 + nh$ and approximations $y_n \approx y(t_n)$. The formula is

$$y_{n+1} = y_n + h\,f(t_n, y_n)$$

The true solution is $y(t) = 8e^{-0.5t}$, which after two hours equals $2.943$. Euler with step $1$ gave $2$. The broken line is too low, because the gradient does not stay the same during a step: the vapour thins out more and more slowly, but we kept falling at the initial rate for a whole hour.

:::risba graf
opis: The decreasing curve 8e to the power −0.5t and Euler's broken line with four steps of length {h} starting from the point (0, 8). The line lies below the curve. In the app a slider changes the step h.
x: 0 .. 4,5 | 1 | t [h]
y: 0 .. 9 | 1 | y
drsnik: h | 0,2 .. 1 | 0,1 | 1 | step length h
f: 8*exp(-0,5*x) | modra
črta: 0; 8 -> h; 8*(1-0,5*h) -> 2*h; 8*(1-0,5*h)^2 -> 3*h; 8*(1-0,5*h)^3 -> 4*h; 8*(1-0,5*h)^4 | oranžna debelo
točka: h; 8*(1-0,5*h) | y_1 | pod levo | polno
točka: 2*h; 8*(1-0,5*h)^2 | y_2 | pod levo | polno
podnapis: The solid curve is the true solution, the broken line is four Euler steps, h = {h}
:::

*Preizkus:* what is $y_3$ for $h = 1$? $2 + 1 \cdot (-1) = 1$.

**3. How large the error is.** We distinguish two errors. The **local** error arises in a single step if we start on the true solution. The **global** error is the difference $e_n = |y_n - y(t_n)|$ after all the steps. We read the local error from Taylor's formula:

$$\begin{aligned} y(t_{n+1}) = {} & y(t_n) + h\,f(t_n, y(t_n)) \\ & + \frac{h^2}{2}y''(\xi_n) \end{aligned}$$

The first two terms are the Euler step, so the local error is of order $h^2$. Up to the final time we make approximately $\frac{T - t_0}{h}$ steps, and one power of $h$ is lost.

**Theorem (convergence of Euler's method).** Let $f$ satisfy the Lipschitz condition with constant $L > 0$, and let the solution $y$ be twice continuously differentiable with $|y''| \le M$ on $[t_0,\ T]$. If $y_0$ is exact, then for all $t_n \le T$

$$e_n \le \frac{hM}{2L}\bigl(e^{L(t_n - t_0)} - 1\bigr)$$

**Proof.** We subtract Euler's formula from Taylor's formula and use the Lipschitz condition:

$$e_{n+1} \le (1 + hL)\,e_n + \frac{h^2M}{2}$$

So the old error is multiplied by $1 + hL$ and a new local error is added. Since $e_0 = 0$, after $n$ steps we get a geometric sum

$$e_n \le \frac{h^2M}{2} \cdot \frac{(1 + hL)^n - 1}{hL}$$

We also use $1 + hL \le e^{hL}$ and $nh = t_n - t_0$. $\blacksquare$

**Definition.** A method has **order** $p$ if $p$ is the largest number such that for every sufficiently smooth $f$ the global error for short steps is at most $Ch^p$; $C$ does not depend on $h$. Euler's method has order $1$.

:::premisli
Euler's error for $h = 0.1$ is about $0.08$. How many times more steps do you need for one additional correct decimal place, and why is this bad news?
---
The error is proportional to $h$, so the step must be ten times shorter and there must be ten times as many steps. For six decimal places you would need millions of them, and with them the total rounding error would grow too.
:::

**4. A better gradient: Heun's method.** An Euler step uses only the gradient at the start. At the end of the step the gradient is different, so let us take the mean of the two. We do not know the true value at the end, so we predict it with Euler:

$$k_1 = f(t_n, y_n)$$

$$k_2 = f(t_n + h,\ y_n + hk_1)$$

$$y_{n+1} = y_n + \frac{h}{2}(k_1 + k_2)$$

For the vapour with $h = 1$ we have $k_1 = -4$, the prediction $4$, $k_2 = -2$, the mean $-3$ and $y_1 = 5$. The true value is $4.852$; Euler gave $4$. Heun's method corresponds to the trapezium rule for integrals, and its order is $2$.

*Preizkus:* what is $y_2$? $k_1 = -2.5$, the prediction $2.5$, $k_2 = -1.25$, so $y_2 = 5 - 1.875 = 3.125$.

**5. Why exactly the mean.** Take the general formula with two gradients: $k_1 = f(t_n, y_n)$, $k_2 = f(t_n + ah,\ y_n + ahk_1)$ and $y_{n+1} = y_n + h(b_1k_1 + b_2k_2)$.

**Derivation.** Let $f$ be twice continuously differentiable, and let us start the step on the true solution, $y_n = y(t_n)$. We write values at this point without arguments. By the chain rule the derivative of the solution gives $y'' = f_t + f_yf$, where $f_t$ and $f_y$ are partial derivatives. The true solution is therefore

$$\begin{aligned} y(t_{n+1}) = {} & y + hf + \frac{h^2}{2}(f_t + f_yf) \\ & + O(h^3) \end{aligned}$$

We also expand $k_2 = f + ah(f_t + f_yf) + O(h^2)$ and substitute:

$$\begin{aligned} y_{n+1} = {} & y + h(b_1 + b_2)f \\ & + h^2ab_2(f_t + f_yf) + O(h^3) \end{aligned}$$

For all such $f$ the two expressions agree up to and including the $h^2$ term exactly when

$$b_1 + b_2 = 1, \qquad ab_2 = \frac{1}{2}$$

Heun's method is the choice $a = 1$, $b_1 = b_2 = \frac{1}{2}$. With $a = \frac{1}{2}$, $b_1 = 0$ and $b_2 = 1$ we get the **midpoint method**, which uses the gradient in the middle of the step. Both belong to the **Runge–Kutta** methods: they calculate the gradient at several points within the step and take a weighted mean.

*Preizkus:* does the formula with $b_1 = b_2 = \frac{1}{2}$ and $a = \frac{1}{2}$ have order $2$? No, because $ab_2 = \frac{1}{4}$.

**6. The classical Runge–Kutta method of order 4 (RK4).** Four gradients: at the start, twice in the middle and at the end.

$$k_1 = f(t_n, y_n)$$

$$k_2 = f\bigl(t_n + \tfrac{h}{2},\ y_n + \tfrac{h}{2}k_1\bigr)$$

$$k_3 = f\bigl(t_n + \tfrac{h}{2},\ y_n + \tfrac{h}{2}k_2\bigr)$$

$$k_4 = f(t_n + h,\ y_n + hk_3)$$

$$y_{n+1} = y_n + \frac{h}{6}(k_1 + 2k_2 + 2k_3 + k_4)$$

The weights $1, 2, 2, 1$ are no accident. If $f$ depends only on $t$, the two middle gradients are equal and we get Simpson's rule with weights $1, 4, 1$. For the vapour with $h = 1$ the gradients are $-4$; $-3$; $-3.25$ and $-2.375$, so $y_1 \approx 4.8542$. The true value is $4.8522$. The global errors after two hours are:

| $h$ | Euler | Heun | RK4 |
|---|---|---|---|
| $1$ | $0.94$ | $0.18$ | $0.0023$ |
| $0.5$ | $0.41$ | $0.037$ | $0.00012$ |
| $0.25$ | $0.19$ | $0.0084$ | $0.0000066$ |

When we halve the step, the error decreases by a factor of about $2$, $4$ and $16$ respectively, which is $2^p$.

*Preizkus:* how many evaluations of $f$ does one RK4 step cost? Four. Even so, RK4 with a single step per hour beats Euler with four.

**7. Estimating the error without the true solution.** We repeat the calculation with half the step. If $E$ is the error of the more accurate result $y_{h/2}$, the coarse result $y_h$ has an error of about $2^pE$. The difference of the results is therefore about $(2^p - 1)E$, and

$$E \approx \frac{|y_h - y_{h/2}|}{2^p - 1}$$

For RK4 we divide by $15$. The estimate is reliable once the step is small enough for the errors really to decrease by the factor $2^p$.

*Preizkus:* RK4 gives $5.30$, and with half the step $5.15$. Estimated error? $\frac{0.15}{15} = 0.01$.

**8. Stability.** The test equation is $y' = -\lambda y$ with $\lambda > 0$; its solution decays towards $0$. An Euler step gives

$$y_{n+1} = (1 - h\lambda)\,y_n$$

The approximations decay exactly when $|1 - h\lambda| < 1$, that is,

$$h < \frac{2}{\lambda}$$

With a longer step the approximations alternate in sign and grow, although the true solution dies away calmly. This is not rounding, but a property of the method.

Every other method we have met also has a limit. For Heun's it is the same as for Euler's, while for RK4 the step can be up to about $\frac{2.785}{\lambda}$. In the app, lengthen the step and watch which method fails first, and whether the escape always starts with alternating signs.

:::skica stabilnost-koraka/metode
opis: Interactive diagram. The true solution 8e to the power −0.5t decays towards 0, with the approximations of three methods beside it. At the start the step is 1 hour and all three methods decay. The student lengthens the step up to 6.5 hours. Euler's method alternates in sign above 2 hours and grows above 4 hours, Heun's grows above 4 hours without alternating in sign, and RK4 starts to grow only above about 5.57 hours.
:::

A system in which something dies away in microseconds while we are interested in what happens over hours is **stiff**. The fastest process forces tiny steps long after it has disappeared. The **implicit Euler method** helps; it takes the gradient at the end of the step:

$$y_{n+1} = y_n + h\,f(t_{n+1}, y_{n+1})$$

For the test equation $y_{n+1} = \frac{y_n}{1 + h\lambda}$, which decays for every $h > 0$. The price: at each step an equation for $y_{n+1}$ has to be solved, and for a non-linear $f$ this is usually done with Newton's method.

:::premisli
With $\lambda = 0.5$ per hour you take an Euler step of $h = 5$ hours. What happens to $8\,\mathrm{mg/m^3}$ of vapour, and what would a careless engineer conclude from this?
---
The factor is $1 - 2.5 = -1.5$, so we get $8,\ -12,\ 18,\ -27$. The negative concentration gives the error away at once. In a more complicated model, someone could attribute the growth to the phenomenon instead of to a step that is too long.
:::

**9. Systems and higher-order equations.** All the formulas also hold if $y$ is a vector; we calculate all the components at the same time from the same old values. We turn a second-order equation into a system with a new unknown. For a mass on a spring $x'' = -4x$ we introduce the velocity $v = x'$ and get $x' = v$, $v' = -4x$.

*Preizkus:* how many initial values do you need? Two, the position and the velocity.

## Rešeni primeri

### Example 1: charging a capacitor

A capacitor is connected through a resistor to a $4\,\mathrm{V}$ source. The product of the resistance and the capacitance is $2\,\mathrm{s}$, so the voltage across the capacitor satisfies $u' = \frac{4 - u}{2}$. At the start it is uncharged. Use three Euler steps to estimate the voltage after $3\,\mathrm{s}$ and calculate the error.

**Podatki:** $f(t, u) = \frac{4 - u}{2}$, $u_0 = 0$, $h = 1\,\mathrm{s}$; true solution $u(t) = 4\,(1 - e^{-0.5t})$
**Iščemo:** $u_3$ and the error $e_3$

:::formula
$u_{n+1} = u_n + h\,f(t_n, u_n)$
:::

**Rešitev:**

1. $u_1 = 0 + 1 \cdot \frac{4 - 0}{2} = 2$.
2. $u_2 = 2 + \frac{4 - 2}{2} = 3$.
3. $u_3 = 3 + \frac{4 - 3}{2} = 3.5$.
4. The true value is $4\,(1 - e^{-1.5}) \approx 3.107$, so $e_3 \approx 3.5 - 3.107 = 0.393$.
5. Answer: Euler predicts $3.5\,\mathrm{V}$, about $0.39\,\mathrm{V}$ too much. Here the tangent lies above the curve, because the charging slows down.

### Example 2: steel in a furnace that is heating up

A steel specimen is in a heat-treatment furnace. We measure the temperatures of the furnace and the specimen from room temperature upwards. The furnace heats up uniformly by $200\,\mathrm{K}$ per hour, and the specimen follows it according to the equation $T' = 0.5\,(200t - T)$, $T(0) = 0$. Calculate the temperature after two hours by Euler's and Heun's methods with a step of $1$ hour. Compare with the true value $147.2\,\mathrm{K}$.

**Podatki:** $f(t, T) = 100t - 0.5T$, $T_0 = 0$, $h = 1$ hour
**Iščemo:** $T_2$ by both methods, and the errors

:::formula
$k_1 = f(t_n, T_n)$, $k_2 = f(t_n + h, T_n + hk_1)$, $T_{n+1} = T_n + \frac{h}{2}(k_1 + k_2)$
:::

**Rešitev:**

1. Euler: $T_1 = 0 + 0 = 0$, because at the start the furnace and the specimen are equally warm. Then $T_2 = 0 + (100 \cdot 1 - 0) = 100$.
2. Heun, first step: $k_1 = 0$, prediction $0$, $k_2 = 100 \cdot 1 - 0 = 100$, so $T_1 = \frac{0 + 100}{2} = 50$.
3. Second step: $k_1 = 100 - 0.5 \cdot 50 = 75$, prediction $50 + 75 = 125$. Mind the time: $k_2$ is calculated at $t = 2$, so $k_2 = 200 - 0.5 \cdot 125 = 137.5$.
4. $T_2 = 50 + \frac{75 + 137.5}{2} = 156.25$.
5. The true value to two decimal places is $147.15$. Errors: Euler $147.15 - 100 = 47.15$, Heun $156.25 - 147.15 = 9.10$.
6. Answer: Euler gives $100\,\mathrm{K}$ and Heun $156\,\mathrm{K}$ above room temperature. Heun is five times more accurate for twice as many gradient calculations.

### Example 3: the wastewater treatment basin (exam level)

Let us return to the opening problem: $c' = -\frac{6c}{2 + c}$, $c(0) = 10\,\mathrm{mg/L}$. (a) Carry out one RK4 step with $h = 1$ hour. (b) After two hours a computer gives $1.6458$ with step $1$ and $1.6303$ with step $0.5$. Estimate the error of the second result. (c) Derive the relation between $c$ and $t$ and use it to check the result.

**Podatki:** $f(c) = -\frac{6c}{2 + c}$, $c_0 = 10$, time in hours, permissible error $0.01$
**Iščemo:** $c_1$ for $h = 1$, the error estimate for $h = 0.5$ and a check

:::formula
$c_{n+1} = c_n + \frac{h}{6}(k_1 + 2k_2 + 2k_3 + k_4)$, $E \approx \frac{|c_h - c_{h/2}|}{15}$
:::

**Rešitev:**

1. (a) $k_1 = -\frac{6 \cdot 10}{12} = -5$.
2. Middle: $10 - 0.5 \cdot 5 = 7.5$, so $k_2 = -\frac{45}{9.5} \approx -4.7368$.
3. Corrected middle: $10 - 0.5 \cdot 4.7368 = 7.6316$, so $k_3 = -\frac{6 \cdot 7.6316}{9.6316} \approx -4.7541$.
4. End: $10 - 4.7541 = 5.2459$, so $k_4 = -\frac{6 \cdot 5.2459}{7.2459} \approx -4.3439$.
5. Weighted sum: $k_1 + k_4 \approx -9.3439$ and $2\,(k_2 + k_3) \approx -18.9818$, together $-28.3257$. Therefore $c_1 \approx 10 - \frac{28.3257}{6} \approx 5.279$.
6. (b) $E \approx \frac{1.6458 - 1.6303}{15} \approx 0.001$, which is ten times less than permitted.
7. (c) We separate the variables: $\left(\frac{2}{c} + 1\right)dc = -6\,dt$. We integrate from the start: $2\ln\frac{c}{10} + c - 10 = -6t$.
8. For $t = 2$ we get the equation $c + 2\ln c = 2\ln 10 - 2$; the right-hand side is approximately $2.6052$. Newton's method gives $c \approx 1.6291$. The difference from $1.6303$ is $0.0012$, so the estimate was an honest one.
9. Answer: after two hours the basin contains about $1.63\,\mathrm{mg/L}$ of ammonium, and the error is certainly below $0.01\,\mathrm{mg/L}$. The opening problem is solved.

### Example 4: your turn

A dust particle falls in still air. Because of drag, $v' = 9.81 - \frac{v}{0.05}$, where $v$ is the velocity in metres per second and $t$ the time in seconds. How large may the Euler step be for the calculation to remain stable? Carry out two steps with $h = 0.02\,\mathrm{s}$ starting from rest.

**Podatki:** $f(t, v) = 9.81 - 20v$, $v_0 = 0$, $h = 0.02\,\mathrm{s}$
**Iščemo:** the largest permissible step, $v_1$ and $v_2$

:::formula
$h < \frac{2}{\lambda}$, $v_{n+1} = v_n + h\,f(t_n, v_n)$
:::

**Rešitev:**

1. The deviation from the terminal velocity decays with $\lambda = \frac{1}{0.05} = 20$ per second. So we need $h < \frac{2}{20} = 0.1\,\mathrm{s}$.
2. First step: $v_1 = 0.02 \cdot 9.81 = 0.1962$. Do the second one yourself.

:::premisli
Calculate $v_2$ and the terminal velocity, at which $v' = 0$. What would happen for $h = 0.12\,\mathrm{s}$?
---
The gradient $9.81 - 20 \cdot 0.1962$ is $5.886$, the increment $0.02 \cdot 5.886 \approx 0.118$. The sum gives $v_2 \approx 0.314\,\mathrm{m/s}$. The terminal velocity is $\frac{9.81}{20} \approx 0.49\,\mathrm{m/s}$. For $h = 0.12\,\mathrm{s}$ the factor is $1 - 2.4 = -1.4$: the velocity would oscillate around the terminal velocity with larger and larger deviations.
:::

## Pogoste napake

- **Forgotten step $h$.** Some people write $y_{n+1} = y_n + f(t_n, y_n)$. For $h = 1$ the mistake stays hidden; otherwise the result is wrong. The gradient is the change per unit time, so always multiply it by the step.
- **$k_2$ at the old time.** In Heun's method a student updates $y$ but leaves $t_n$ in $f$. In the second step of Example 2 this would give $100 - 62.5 = 37.5$ instead of $137.5$. Both variables move.
- **Using a new value too early in a system.** A student first calculates the new $x$ and immediately substitutes it into the equation for $v$. In the Gauss–Seidel method this is desirable, but here you get a different method with different properties. Calculate all the gradients from the old values.
- **“A small step is always better.”** Up to a point, yes. After that, rounding errors and computing time take over. Instead of a million Euler steps, choose a higher-order method.
- **“RK4 is accurate, so it is stable for any step.”** Order is about small $h$. For $y' = -\lambda y$ the step must be below about $\frac{2.8}{\lambda}$ for RK4 too.

## Povzetek

- An **initial value problem** is $y' = f(t, y)$ with $y(t_0) = y_0$; $f$ gives the gradient at every point.
- **Euler's method** follows the tangent and has order $1$:

$$y_{n+1} = y_n + h\,f(t_n, y_n)$$

- **Heun's method** (order $2$) takes the mean of the gradients at the start and at the predicted end of the step.
- **RK4** (order $4$) weights four gradients:

$$y_{n+1} = y_n + \frac{h}{6}(k_1 + 2k_2 + 2k_3 + k_4)$$

- **Order** $p$: when the step is halved, the error decreases by a factor of about $2^p$.
- The **error estimate** of the more accurate result is the difference of the results with $h$ and $\frac{h}{2}$, divided by $2^p - 1$.
- **Stability** of Euler for $y' = -\lambda y$ requires $h < \frac{2}{\lambda}$; for stiff problems we use implicit methods.
- We turn a higher-order equation into a system of first-order equations.

## Za izpit

You must be able to state:

- the theorem on the existence and uniqueness of the solution with the Lipschitz condition;
- the derivation of Euler's method from Taylor's formula and the difference between local and global error;
- the theorem on the convergence of Euler's method with its conditions and proof;
- the derivation of the conditions $b_1 + b_2 = 1$ and $ab_2 = \frac{1}{2}$ for methods of order $2$;
- the RK4 formula, its order and its connection with Simpson's rule;
- the stability condition of the explicit and implicit Euler methods, and the concept of stiffness.

### Task 1

Nuclei A decay into radioactive nuclei B, and these into stable nuclei. Let $x$ and $y$ denote the numbers of nuclei in trillions, with time measured in hours. We have $x' = -x$, $y' = x - 0.5y$, $x(0) = 10$, $y(0) = 0$. (a) Use Heun's method with step $0.5$ to calculate the approximations after one hour. (b) Check that the true solution is $x = 10e^{-t}$, $y = 20\,(e^{-0.5t} - e^{-t})$, and determine the error for $y$. (c) Estimate how many steps up to one hour you need for an error below $0.01$.

**Rešitev:**

1. (a) First step: at the point $(10,\ 0)$ the gradients are $-10$ and $10$. The prediction is $(10 - 5,\ 0 + 5) = (5,\ 5)$.
2. Gradients at the prediction: $-5$ and $5 - 0.5 \cdot 5 = 2.5$. The means are $-7.5$ and $6.25$, so $x_1 = 10 - 0.5 \cdot 7.5 = 6.25$ and $y_1 = 0.5 \cdot 6.25 = 3.125$.
3. Second step: the gradients are $-6.25$ and $6.25 - 0.5 \cdot 3.125 = 4.6875$. The prediction is $(3.125,\ 5.46875)$.
4. Gradients at the prediction: the first is $-3.125$, the second $3.125 - 2.734375$, that is, $0.390625$.
5. The means are $-4.6875$ and $2.5390625$. We multiply them by the step $0.5$ and get $x_2 = 6.25 - 2.34375 \approx 3.906$ and $y_2 \approx 3.125 + 1.2695 \approx 4.395$.
6. (b) For $x$ it is obvious that $x' = -x$. The left-hand side of the second equation is $y' = -10e^{-0.5t} + 20e^{-t}$. The right-hand side is $10e^{-t} - 10e^{-0.5t} + 10e^{-t}$, which is the same. The initial values agree too.
7. The true value $20\,(e^{-0.5} - e^{-1})$ is approximately $4.773$, so the error is about $0.378$.
8. (c) The order is $2$, so the error is about $0.378 \cdot \left(\frac{h}{0.5}\right)^2$. From the condition that this is less than $0.01$ it follows that $h < 0.5\sqrt{\frac{0.01}{0.378}} \approx 0.0813$, so $\frac{1}{h}$ must be greater than about $12.3$.
9. Answer: after one hour we get about $3.91$ trillion nuclei A and $4.39$ trillion nuclei B, with an error of $0.38$ for B. For an error below $0.01$, $13$ steps are enough according to the estimate.

### Task 2

A bank pays continuously compounded interest at an annual rate of $5\,\%$, so $G' = 0.05G$, $G(0) = 10\,000$ euros. (a) State precisely and prove the theorem on the global error of Euler's method. (b) Show that Euler's method with a step of one year means ordinary annual compounding. (c) Compare the estimate from the theorem with the actual error after ten years.

**Rešitev:**

1. (a) Conditions: $f$ is Lipschitz in the second variable with constant $L > 0$, the solution is twice continuously differentiable with $|y''| \le M$, and the initial value is exact. Claim: $e_n \le \frac{hM}{2L}(e^{L(t_n - t_0)} - 1)$.
2. Proof: by Taylor's formula $y(t_{n+1})$ is the sum of the Euler step $y(t_n) + hf(t_n, y(t_n))$ and the remainder $\frac{h^2}{2}y''(\xi_n)$. We subtract the Euler step and estimate $e_{n+1} \le e_n + hL\,e_n + \frac{h^2M}{2}$.
3. By induction from $e_0 = 0$ it follows that $e_n \le \frac{h^2M}{2}\,S$, where $S$ is the geometric sum of the powers $(1 + hL)^j$ for $j = 0, \dots, n - 1$. We have $S = \frac{(1 + hL)^n - 1}{hL}$. Therefore $e_n \le \frac{hM}{2L}((1 + hL)^n - 1)$.
4. Since $1 + hL \le e^{hL}$, we have $(1 + hL)^n \le e^{nhL} = e^{L(t_n - t_0)}$ and the proof is complete.
5. (b) From $G_{n+1} = G_n + 0.05G_n$ it follows that $G_{n+1} = 1.05G_n$. This is the annual crediting of interest, so $G_{10} = 10\,000 \cdot 1.05^{10}$, approximately $16\,288.95$ euros.
6. (c) The true value is $10\,000\,e^{0.5} \approx 16\,487.21$, so the actual error (from unrounded values) is about $198.27$ euros.
7. The constants: $L = 0.05$, $G'' = 0.05^2G$, so $M = 0.05^2\,G(10) \approx 41.22$. The estimate is $\frac{41.22}{0.1}(e^{0.5} - 1) \approx 267.4$ euros.
8. Answer: the actual error of $198.27$ euros is below the bound of $267.4$ euros; the estimate holds and is of the same order of magnitude.

### Task 3

A digital controller calculates the response of a heater from the model $y' = -50y$, with time in seconds and a sampling step $h = 0.05\,\mathrm{s}$. (a) Derive the factor by which the explicit Euler, Heun and implicit Euler methods multiply $y_n$. (b) Justify which of them is usable at this step. (c) Prove that for $y' = -\lambda y$, $\lambda > 0$, Heun's method is stable exactly for $h < \frac{2}{\lambda}$.

**Rešitev:**

1. (a) Let us write $z = h\lambda$. Explicit Euler: $y_{n+1} = y_n - zy_n$, the factor is $1 - z$.
2. Heun: $k_1 = -\lambda y_n$, $k_2 = -\lambda(1 - z)y_n$. Therefore $y_{n+1} = y_n - \frac{z}{2}(2 - z)y_n$, the factor is $1 - z + \frac{z^2}{2}$.
3. Implicit Euler: $y_{n+1} = y_n - zy_{n+1}$, the factor is $\frac{1}{1 + z}$.
4. (b) Here $z = 50 \cdot 0.05 = 2.5$. The factors are $1 - 2.5 = -1.5$, then $1 - 2.5 + 3.125 = 1.625$ and $\frac{1}{3.5} \approx 0.286$. Only the last one has an absolute value less than $1$.
5. (c) $1 - z + \frac{z^2}{2} = \frac{1}{2}(z - 1)^2 + \frac{1}{2}$ is always positive, so the condition $1 - z + \frac{z^2}{2} < 1$ is sufficient.
6. This is equivalent to $z\left(\frac{z}{2} - 1\right) < 0$. Since $z > 0$, this means exactly $z < 2$, that is, $h < \frac{2}{\lambda}$.
7. Answer: the implicit method is usable. For short steps Heun's method is as a rule more accurate than Euler's, but the stability limit is the same for both, here $0.04\,\mathrm{s}$.

## Drugače: Na sliki

For the vapour in the hall, plot the error against the number of steps, both on a logarithmic scale. Each method becomes an almost straight line, and its gradient shows the order.

:::risba graf
opis: Three decreasing lines showing the error after two hours. Horizontally the number of halvings of the step from 0 to 4, vertically the base-10 logarithm of the error. Euler falls from −0.03 to −1.33, Heun from −0.74 to −3.31, RK4 from −2.63 to −7.62.
x: 0 .. 5 | 1 | number of halvings of the step
y: -8 .. 1 | 1 | log of error
črta: 0; -0,03 -> 1; -0,39 -> 2; -0,71 -> 3; -1,02 -> 4; -1,33 | oranžna debelo
črta: 0; -0,74 -> 1; -1,43 -> 2; -2,07 -> 3; -2,70 -> 4; -3,31 | modra črtkano
črta: 0; -2,63 -> 1; -3,93 -> 2; -5,18 -> 3; -6,40 -> 4; -7,62 | zelena debelo
napis: 4; -1,33 | Euler | desno
napis: 4; -3,31 | Heun | desno
napis: 4; -7,62 | RK4 | desno
podnapis: A steeper line means a higher order of the method
:::

At the start the step is $1$ hour. Each halving gains Euler about $0.3$ of a decimal place, Heun $0.6$ and RK4 $1.2$. If you have written your own program, plot such a graph: a wrong gradient almost always reveals a bug in the code.

## Drugače: Uporaba v stroki

- **Mechanical engineering.** The vibrations of a chassis are described by second-order equations for each mass; a program turns them into a system and solves it with a variable step.
- **Electrical engineering.** Circuits have time constants from nanoseconds to seconds. Such circuits are stiff, so simulators as a rule use implicit methods.
- **Environment.** Air quality models calculate reactions, some of which last fractions of a second and others days.
- **Fire safety.** A model of a fire in a room calculates the temperature and the thickness of the smoke layer step by step, and from these the time available for evacuation.

## Drugače: Bolj natančno

For $y' = -\lambda y$, one step of the method multiplies $y_n$ by the **stability function** $R(z)$, where $z = h\lambda$. For RK4 it is

$$R(z) = 1 - z + \frac{z^2}{2} - \frac{z^3}{6} + \frac{z^4}{24}$$

These are exactly the terms of the Taylor series for $e^{-z}$ up to the fourth power; the first one missing is $-\frac{z^5}{120}$. The local error is therefore of order $h^5$ and the global one $h^4$. The condition $|R(z)| < 1$ holds for $0 < z < 2.785$.

In software the step is chosen by the computer. An **embedded pair** uses the same gradients to calculate results of order $4$ and $5$; their difference estimates the local error. If it is too large, the computer rejects the step and shortens it; if it is very small, it lengthens the step. For the wastewater treatment basin the steps would be long at the start, when the rate is almost constant, and shorter when the gradient changes quickly.

The Lipschitz condition is not just a technical detail. For $y' = 2\sqrt{|y|}$, $y(0) = 0$, it is not satisfied, and both $y = 0$ and $y = t^2$ for $t \ge 0$ are solutions. Euler's method never leaves $0$, so it does not notice the other solution at all.

## Preveri se

? Ozone in a print shop decays after the machines are switched off. The picture shows Euler's broken line for the concentration. What gradient (in milligrams per cubic metre per hour) did the method use in the **second** step?
:::risba graf
opis: Euler's broken line through the points (0, 10), (2, 6) and (4, 3.6). Horizontally the time in hours, vertically the concentration in milligrams per cubic metre.
x: 0 .. 5 | 1 | t [h]
y: 0 .. 11 | 1 | c
črta: 0; 10 -> 2; 6 -> 4; 3,6 | modra debelo
točka: 0; 10 | (0; 10) | nad desno | polno
točka: 2; 6 | (2; 6) | nad desno | polno
točka: 4; 3,6 | (4; 3,6) | nad desno | polno
:::
= -1.2 | 0.05
~ -2 | This is the gradient of the first step, from $10$ to $6$ in two hours.
~ -2.4 | This is the change in concentration. You still have to divide it by the step $h = 2$.
~ 1.2 | The concentration is falling, so the gradient is negative.
> The gradient of the second step is $\frac{3.6 - 6}{4 - 2} = -1.2$.

? A mechanical engineer calculates the vibration of a shaft with RK4 and step $0.2\,\mathrm{ms}$; the error is about $0.0032\,\mathrm{mm}$. Estimate the error in millimetres for step $0.1\,\mathrm{ms}$.
= 0.0002 | 0.00002
~ 0.0016 | This would be so for a method of order $1$. RK4 has order $4$.
~ 0.0008 | You used order $2$, or you confused $2^4$ with $4$.
> The error decreases by a factor of about $2^4 = 16$: $\frac{0.0032}{16} = 0.0002$.

? A hot casting cools, quickly at first and then more and more slowly. Why does Euler's method (with a short, stable step) predict too low a temperature?
- Because the computer rounds down when multiplying by $h$.
~ For ordinary steps rounding is negligible and has no constant direction. The main error is that of the method.
+ Because it uses the initial gradient for the whole step, and this is steeper than the later ones.
- Because the method does not take the initial temperature into account.
~ The initial value is the first point of the calculation; without it the method cannot start.
> The curve is convex, so the tangent lies below it and every step lands too low.

? A discharging capacitor satisfies $u' = -\lambda u$. Euler's method with step $h = 0.5\,\mathrm{s}$ printed $10$; $-5$; $2.5$. What is $\lambda$ (per second)?
= 3 | 0
~ 1 | You overlooked the sign: the factor is $-0.5$, not $0.5$.
~ 1.5 | This is the product $h\lambda$. You still have to divide it by $h = 0.5$.
> The factor is $1 - 0.5\lambda = -0.5$, so $\lambda = \frac{1.5}{0.5} = 3$. The calculation is stable ($h < \frac{2}{3}$), but the oscillation is an artefact.

? In a smog model one reaction dies away in a thousandth of a second, but you are interested in the concentration after one day. RK4 with a step of one minute prints enormous numbers. What do you do?
- Keep the step and calculate with more decimal places.
~ The problem is not rounding. At this step the method is unstable even with exact arithmetic.
- Replace RK4 with Euler's method, because it is simpler.
~ Euler's stability limit is even stricter: $h < \frac{2}{\lambda}$ instead of about $\frac{2.8}{\lambda}$.
+ Use an implicit method, which is stable even with long steps.
- Delete the fast reaction and all its products from the model.
~ This changes the problem. The products of the fast reaction can affect the slow part.
> The problem is stiff. An implicit method adapts the step to the slow process; the price is solving equations at every step.

:::simboli
y | unknown function (in section 2 the vapour concentration) | y' = f(t, y) | | in Task 1 the number of nuclei B
y' | derivative of the unknown function (gradient) | y' = f(t, y) | |
y'' | second derivative of the solution | y'' = f_t + f_y f | |
t | time | | h | in Examples 1 and 4 in seconds
t_0 | initial time | | |
t_n | time after $n$ steps | t_n = t_0 + nh | |
t_{n+1} | time at the end of the step | t_{n+1} = t_n + h | |
y_0 | initial value | y(t_0) = y_0 | |
y_n | approximation after $n$ steps | y_n \approx y(t_n) | |
y_{n+1} | next approximation | y_{n+1} = y_n + h\,f(t_n, y_n) | |
z | another value of the function; for stability, a product | z = h\lambda | |
f | right-hand side of the equation | f(t, y) = y' | |
f_t | partial derivative of $f$ with respect to time | | |
f_y | partial derivative of $f$ with respect to $y$ | | |
h | step length | h = t_{n+1} - t_n | |
n | number of the step | | – |
L | Lipschitz constant | | |
M | upper bound for $\lvert y''\rvert$ | | |
\xi_n | a point between $t_n$ and $t_{n+1}$ | | |
e_n | global error after $n$ steps | e_n = \lvert y_n - y(t_n)\rvert | |
e_{n+1} | global error after the next step | | |
e | Euler's number | e \approx 2.718 | – |
p | order of the method | | – | Euler $1$, Heun $2$, RK4 $4$
E | error estimate for the more accurate result | E \approx \frac{\lvert y_h - y_{h/2}\rvert}{2^p - 1} | |
y_h, y_{h/2} | results with step $h$ and $\frac{h}{2}$ | | |
a | fraction of the step at which we calculate $k_2$ | ab_2 = \frac{1}{2} | – |
b_1, b_2 | weights of the gradients | b_1 + b_2 = 1 | – |
O | remainder of the order given in brackets | | |
k_1 | gradient at the start of the step | k_1 = f(t_n, y_n) | |
k_2 | second gradient (Heun at the end, RK4 in the middle) | | |
k_3 | corrected gradient in the middle | | |
k_4 | gradient at the end of the step | k_4 = f(t_n + h, y_n + hk_3) | |
\lambda | decay rate | y' = -\lambda y | |
c | concentration of ammonium | c' = -\frac{6c}{2+c} | mg/L |
c' | rate of change of the concentration | | |
c_n, c_{n+1} | successive approximations of the concentration | | mg/L |
c_h, c_{h/2} | results with step $h$ and $\frac{h}{2}$ | | mg/L |
u_n, u_{n+1} | successive approximations of the voltage | | V |
T | end of the time interval | | | in Example 2 the temperature of the specimen (K)
u | voltage across the capacitor | u' = \frac{4-u}{2} | V |
v | velocity | v = x' | m/s |
x | displacement of the oscillator | x'' = -4x | | in Task 1 the number of nuclei A
G | amount in the account | G' = 0.05G | € |
T_n, T_{n+1} | successive approximations of the temperature | | K |
v_n, v_{n+1} | successive approximations of the velocity | | m/s |
R | stability function | y_{n+1} = R(z)\,y_n | – |
:::

<<RACUN
vrednost: 8*exp(-1) | 2.943
vrednost: 8*exp(-0.5) | 4.8522
vrednost: 8+(-4-2*3-2*3.25-2.375)/6 | 4.8542
vrednost: 4*(1-exp(-1.5)) | 3.107
vrednost: 400*exp(-1) | 147.15
vrednost: 156.25-400*exp(-1) | 9.10
odvod: 200*t-400+400*exp(-t/2) | t | 100*t-(200*t-400+400*exp(-t/2))/2
vrednost: 10+(-5-2*4.7368-2*4.7541-4.3439)/6 | 5.279
vrednost: 2*ln(10)-2 | 2.6052
vrednost: 1.6291+2*ln(1.6291) | 2.6052
odvod: 2*ln(c/10)+c-10 | c | (2+c)/c
vrednost: 0.1962+0.02*(9.81-20*0.1962) | 0.31392
odvod: 20*(exp(-t/2)-exp(-t)) | t | 10*exp(-t)-10*(exp(-t/2)-exp(-t))
vrednost: 20*(exp(-0.5)-exp(-1)) | 4.773
vrednost: 10000*1.05^10 | 16288.95
vrednost: 10000*exp(0.5) | 16487.21
vrednost: 10000*exp(0.5)-10000*1.05^10 | 198.27
neenacba: 1-z+z^2/2<1 | z | (0, 2)
resi: 1-0.5*x=-0.5 | x | 3
>>
