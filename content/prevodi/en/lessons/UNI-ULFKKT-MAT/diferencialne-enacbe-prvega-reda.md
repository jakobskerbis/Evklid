---
izvirnik: 7213c13a25a9
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

When Willard Libby was developing radiocarbon dating in the middle of the 20th century, he had just one measurement: how much $^{14}\mathrm{C}$ was still left in a sample of wood or bone. The key was the law that at every moment the same proportion of the remaining nuclei decays, so the **rate of change** is proportional to the number of nuclei. He tested the method on samples of known age, among them wood from Egyptian tombs. A law that connects an unknown function and its derivative is a **differential equation**; its solution is not a number but a **function** of time. The laws you meet on a long drive have the same form: caffeine from the coffee you had at the service station is eliminated from the blood by first-order kinetics, and the coolant of a parked car cools towards the temperature of the air. Once you know the solution, you can predict the future of the system or calculate when a desired value will be reached.

We deal with the two most important types of first-order equations:

- **separable** equations $y' = f(x)\,g(y)$,
- **linear** equations $y' + p(x)\,y = q(x)$,

and with the **initial value problem**, in which we choose from the family of solutions the one that matches the initial state. We also meet the basic **models of growth and decay** and the theorem that tells us when a solution exists at all and is the only one. You need the derivative, the indefinite integral and the properties of the exponential and logarithmic functions.

## Razlaga

### First a picture: a map of signposts

Imagine a map with a signpost at every point that tells you how steeply to go on. The equation $y' = 2y$ is exactly such a map: at a point at height $y$ it shows the gradient $2y$, regardless of $x$.

| height $y$ | gradient $2y$ | direction of the path |
|---|---|---|
| $-1$ | $-2$ | steeply down |
| $0$ | $0$ | horizontal |
| $1$ | $2$ | up |
| $2$ | $4$ | even more steeply up |

A **solution** is a path that follows the signpost at every point, and the **initial condition** is the starting point of the path. One path leads from each starting point, and together they form a family of curves.

:::premisli
On this map you start at the point $(0, 1)$. Predict: does the path become steeper or gentler? And what if you start at $(0, 0)$?
---
Steeper: the higher you are, the greater the gradient, so the climb speeds up (exponential growth, the path is $y = e^{2x}$). From $(0, 0)$ you stay on the $x$-axis, because the gradient there is $0$ everywhere: this is the constant solution $y = 0$.
:::

### Symbols and methods

**1. What a differential equation is.** An **ordinary differential equation** is an equation that connects the independent variable $x$, an unknown function $y = y(x)$ and its derivatives. The **order** of the equation is the order of the highest derivative that appears in it. A first-order equation has the form $F(x, y, y') = 0$, but most often we write it solved for the derivative:

$$y' = f(x, y).$$

Let $f$ be defined on the set $D \subseteq \mathbb{R}^2$. A **solution** on an open interval $I$ is a differentiable function $y\colon I \to \mathbb{R}$ for which $(x, y(x)) \in D$ and $y'(x) = f(x, y(x))$ for all $x \in I$. Example: $y = Ce^{2x}$ is a solution of the equation $y' = 2y$ for every $C \in \mathbb{R}$, since $y' = 2Ce^{2x} = 2y$. A family of solutions with an arbitrary constant is called the **general solution**. We check any solution by substituting it into the equation.

**2. The initial value problem.** The general solution of a first-order equation contains one constant. To determine it, we need one piece of information, the **initial condition** $y(x_0) = y_0$. The equation together with the initial condition is an **initial value problem** (Cauchy problem):

$$y' = f(x, y), \qquad y(x_0) = y_0.$$

For $y' = 2y$, $y(0) = 3$ we get $3 = Ce^0$, so $C = 3$ and $y = 3e^{2x}$. The solution of an initial value problem is called a **particular solution**.

**3. Separable equations.** An equation is **separable** if the right-hand side can be written as the product of a function of $x$ only and a function of $y$ only:

$$\frac{dy}{dx} = f(x)\, g(y).$$

The method of **separation of variables**:

1. Find the **constant solutions**: if $g(y_0) = 0$, then $y \equiv y_0$ is a solution (the derivative of a constant is $0$).
2. For $g(y) \neq 0$ separate the variables: $\dfrac{dy}{g(y)} = f(x)\, dx$.
3. Integrate both sides: $\displaystyle \int \frac{dy}{g(y)} = \int f(x)\, dx + C$. The constant is written on one side only.
4. If possible, make $y$ the subject; otherwise the solution stays in **implicit** form.
5. Determine the constant from the initial condition.

**Theorem (separation of variables).** Let $f$ be continuous on the interval $I$, let $g$ be continuous on the interval $J$ and let $g(y) \neq 0$ for all $y \in J$; let $F$ be an antiderivative of $f$ and $G$ an antiderivative of $\frac{1}{g}$. Then a differentiable function $y\colon I \to J$ is a solution of the equation $y' = f(x)g(y)$ if and only if $G(y(x)) = F(x) + C$ for some constant $C$.

*Proof.* By the chain rule, $\frac{d}{dx}G(y(x)) = \frac{y'(x)}{g(y(x))}$. This equals $f(x)$ if and only if $y' = f(x)g(y)$, and two functions with the same derivative on an interval differ by a constant. The notation $\frac{dy}{g(y)} = f(x)\,dx$ is only shorthand for this calculation.

:::premisli
Why must we look for the constant solutions at the very start, before we separate the variables?
---
Because in step 2 we divide by $g(y)$, which is not allowed when $g(y) = 0$. Separation of variables on its own therefore does not find the solutions $y \equiv y_0$ with $g(y_0) = 0$; on the map these are the horizontal paths.
:::

Example: $y' = xy$. The constant solution is $y = 0$. For $y \neq 0$: $\int \frac{dy}{y} = \int x\, dx$, so $\ln|y| = \frac{x^2}{2} + C$ and $|y| = e^C e^{x^2/2}$. Since $\pm e^C$ is an arbitrary non-zero number, we write $y = Ke^{x^2/2}$; the value $K = 0$ also covers the constant solution.

**4. First-order linear equations.** An equation is **linear** if the unknown function and its derivative appear only to the first power and are not multiplied together:

$$y' + p(x)\, y = q(x).$$

If $q \equiv 0$, the equation is **homogeneous** and separable: $y_h = Ce^{-P(x)}$, where $P$ is an antiderivative of $p$. For the non-homogeneous equation we use the **integrating factor** $\mu(x) = e^{P(x)}$. Since $\mu' = p\mu$, the product rule gives

$$(\mu y)' = \mu y' + p\mu y = \mu q.$$

The left-hand side is the derivative of a product, so we integrate:

$$y(x) = e^{-P(x)}\left(\int q(x)\, e^{P(x)}\, dx + C\right).$$

**Variation of the constant** gives the same result: in the homogeneous solution $y = C e^{-P}$ we replace the constant by a function $C(x)$. From $y = C(x)e^{-P}$ it follows that $y' = C'e^{-P} - pCe^{-P}$, so $y' + py = C'e^{-P}$. The equation requires $C'e^{-P} = q$, so $C'(x) = q\, e^{P}$ and $C(x) = \int q\,e^{P}\,dx + C$.

**Theorem (structure of the solution).** Let $p$ and $q$ be continuous on the interval $I$ and let $y_p$ be one solution of the equation $y' + py = q$ on $I$. Then every solution on $I$ has the form $y = y_p + Ce^{-P}$: **general solution of the non-homogeneous equation = general solution of the homogeneous equation + one particular solution of the non-homogeneous equation**, $y = y_h + y_p$. Any solution will do for $y_p$, not necessarily the one with the given initial condition. For every $x_0 \in I$ and $y_0 \in \mathbb{R}$ the initial value problem has exactly one solution, and it exists on the whole of $I$.

*Proof.* If $y$ is a solution, then $u = y - y_p$ is a solution of the homogeneous equation $u' + pu = 0$. Then $(ue^{P})' = (u' + pu)e^{P} = 0$, so $ue^{P}$ is constant on the interval and $u = Ce^{-P}$. Since $e^{-P(x_0)} \neq 0$, the initial condition determines $C$ uniquely.

**5. Models of growth and decay.** The simplest model says that the rate of change of a quantity is proportional to the quantity:

$$\frac{dN}{dt} = kN \quad\Rightarrow\quad N(t) = N_0\, e^{kt}.$$

- For $k > 0$ this is **exponential growth** (bacteria in a favourable environment, compound interest). The **doubling time** is $t_2 = \dfrac{\ln 2}{k}$.
- For $k < 0$ we write $k = -\lambda$ and get **exponential decay** (radioactive decay, first-order kinetics, elimination of a drug from the blood). The **half-life** is $t_{1/2} = \dfrac{\ln 2}{\lambda}$ and does not depend on the initial quantity: from $\frac{N_0}{2} = N_0e^{-\lambda t}$ it follows that $e^{\lambda t} = 2$.

In first-order chemical kinetics we write $\dfrac{dc}{dt} = -kc$ and $c(t) = c_0 e^{-kt}$, where $k$ is the **rate constant** with the unit $\mathrm{s^{-1}}$ or $\mathrm{min^{-1}}$.

A more realistic model of growth is the **logistic equation**

$$\frac{dN}{dt} = rN\left(1 - \frac{N}{K}\right),$$

where $K$ is the **carrying capacity** of the environment. It is separable, with the constant solutions $N = 0$ and $N = K$. For $0 < N < K$ we separate the variables and use the decomposition $\frac{K}{N(K - N)} = \frac{1}{N} + \frac{1}{K - N}$:

$$\int \frac{K\,dN}{N(K - N)} = \ln\frac{N}{K - N} = rt + C \quad\Rightarrow\quad \frac{N}{K - N} = \frac{N_0}{K - N_0}\,e^{rt} \quad\Rightarrow\quad N(t) = \frac{K}{1 + \left(\frac{K}{N_0} - 1\right)e^{-rt}}.$$

At first it grows almost exponentially, then it approaches $K$. The rate $rN\left(1 - \frac{N}{K}\right)$ is a quadratic function of $N$ with zeros $0$ and $K$, so it has its greatest value, $\frac{rK}{4}$, at $N = \frac{K}{2}$.

**Newton's law of cooling** $\dfrac{dT}{dt} = -k(T - T_\mathrm{o})$, where $T_\mathrm{o}$ is the temperature of the surroundings, is linear. The solution is $T(t) = T_\mathrm{o} + (T_0 - T_\mathrm{o})e^{-kt}$: the difference from the surroundings decays exponentially. **Mixing equations** (how much salt there is in a tank into which a solution flows) and the equation for the current in a circuit with a resistor and an inductor are also linear.

**6. Existence and uniqueness of the solution.** Does an initial value problem have a solution at all, and is it the only one? The answer is given by the existence and uniqueness theorem (Picard's theorem):

> Let $f$ and $\dfrac{\partial f}{\partial y}$ be continuous on the rectangle $R = [x_0 - a, x_0 + a] \times [y_0 - b, y_0 + b]$, $a, b > 0$. Then there exists $h > 0$ such that the initial value problem $y' = f(x, y)$, $y(x_0) = y_0$ has exactly one solution on the interval $[x_0 - h, x_0 + h]$.

The theorem guarantees a solution only **locally**, on some interval around $x_0$. The solution can “escape to infinity” in finite time, as we will see in Example 2. For a linear equation with $p$ and $q$ continuous on an interval $I$, however, the solution exists and is unique on the **whole** of $I$. The conditions are sufficient, not necessary. When they are not satisfied, an initial value problem can have several solutions: $y' = 3y^{2/3}$, $y(0) = 0$ is solved by both $y \equiv 0$ and $y = x^3$, because $f = 3y^{2/3}$ is continuous, but $\frac{\partial f}{\partial y} = 2y^{-1/3}$ does not exist at $y = 0$.

## Rešeni primeri

### Example 1 (easier)

Substance A decomposes by first-order kinetics with the rate constant $k = 0.0250\,\mathrm{min^{-1}}$. The initial amount concentration is $c_0 = 0.80\,\mathrm{mol/L}$. What is the concentration after $40\,\mathrm{min}$, and what is the half-life?

**Podatki:** $\dfrac{dc}{dt} = -kc$, $k = 0.0250\,\mathrm{min^{-1}}$, $c_0 = 0.80\,\mathrm{mol/L}$, $t = 40\,\mathrm{min}$
**Iščemo:** the concentration $c(40\,\mathrm{min})$ and the half-life $t_{1/2}$

:::formula
Separation of variables: $\int \frac{dc}{c} = -\int k\, dt$, solution $c(t) = c_0 e^{-kt}$. Half-life: $t_{1/2} = \frac{\ln 2}{k}$.
:::

**Rešitev:**

1. Separate the variables: $\frac{dc}{c} = -k\, dt$, and integrate: $\ln c = -kt + C$ (the concentration is positive).
2. From $c(0) = c_0$ it follows that $C = \ln c_0$, so $c(t) = c_0 e^{-kt}$.
3. The exponent: $kt = 0.0250\,\mathrm{min^{-1}} \cdot 40\,\mathrm{min} = 1.00$ (no unit, as it should be).
4. $c(40\,\mathrm{min}) = 0.80\,\mathrm{mol/L} \cdot e^{-1} = 0.80 \cdot 0.3679\,\mathrm{mol/L} = 0.294\,\mathrm{mol/L}$.
5. Half-life: $t_{1/2} = \frac{\ln 2}{0.0250\,\mathrm{min^{-1}}} = \frac{0.6931}{0.0250}\,\mathrm{min} = 27.7\,\mathrm{min}$.
6. Check: $40\,\mathrm{min}$ is between one and two half-lives, so the concentration must be between $0.40\,\mathrm{mol/L}$ and $0.20\,\mathrm{mol/L}$; $0.294\,\mathrm{mol/L}$ agrees with this.
7. Answer: after $40\,\mathrm{min}$ the concentration is $0.294\,\mathrm{mol/L}$, and the half-life is $27.7\,\mathrm{min}$.

### Example 2

Solve the initial value problem $y' = 2x\,(1 + y^2)$, $y(0) = 1$, and determine the largest interval around $0$ on which the solution exists.

**Podatki:** equation $y' = 2x(1 + y^2)$, initial condition $y(0) = 1$
**Iščemo:** the solution $y(x)$ and the largest interval of existence

:::formula
Separable equation: $\int \frac{dy}{g(y)} = \int f(x)\, dx + C$. Standard integral: $\int \frac{dy}{1 + y^2} = \arctan y + C$.
:::

**Rešitev:**

1. The right-hand side is the product of $f(x) = 2x$ and $g(y) = 1 + y^2$. Since $1 + y^2 > 0$, there are no constant solutions.
2. Separate the variables: $\frac{dy}{1 + y^2} = 2x\, dx$.
3. Integrate (a standard integral on the left, $\int 2x\,dx = x^2$ on the right): $\arctan y = x^2 + C$.
4. Initial condition: $\arctan 1 = 0 + C$, so $C = \frac{\pi}{4}$.
5. Make $y$ the subject: $y = \tan\left(x^2 + \frac{\pi}{4}\right)$. This is allowed as long as $x^2 + \frac{\pi}{4} < \frac{\pi}{2}$ (the range of the arctangent is $(-\frac{\pi}{2}, \frac{\pi}{2})$).
6. The condition $x^2 < \frac{\pi}{4}$ gives $|x| < \frac{\sqrt{\pi}}{2} \approx 0.886$.
7. Check: $y' = \frac{2x}{\cos^2(x^2 + \pi/4)} = 2x\left(1 + \tan^2(x^2 + \tfrac{\pi}{4})\right) = 2x(1 + y^2)$, $y(0) = \tan\frac{\pi}{4} = 1$.
8. Answer: $y = \tan\left(x^2 + \frac{\pi}{4}\right)$ on the interval $\left(-\frac{\sqrt{\pi}}{2}, \frac{\sqrt{\pi}}{2}\right)$; at the edge of the interval the solution grows without bound.

### Example 3 (harder)

A tank contains $100\,\mathrm{L}$ of water in which $5\,\mathrm{kg}$ of salt is dissolved. Brine with a mass concentration of $0.2\,\mathrm{kg/L}$ flows into the tank at a flow rate of $4\,\mathrm{L/min}$, and the well-mixed solution flows out at a flow rate of $2\,\mathrm{L/min}$. The tank holds $200\,\mathrm{L}$. How much salt is in the tank after $25\,\mathrm{min}$, and what is the mass concentration then? When does the concentration reach $0.1\,\mathrm{kg/L}$, and does this happen before the tank starts to overflow?

**Podatki:** $V_0 = 100\,\mathrm{L}$, $m_0 = 5\,\mathrm{kg}$, inflow concentration $\gamma_\mathrm{d} = 0.2\,\mathrm{kg/L}$, inflow $4\,\mathrm{L/min}$, outflow $2\,\mathrm{L/min}$, $t = 25\,\mathrm{min}$, volume of the tank $200\,\mathrm{L}$
**Iščemo:** the mass of salt $m(25\,\mathrm{min})$, the mass concentration $\gamma(25\,\mathrm{min})$ and the time $t^*$ at which $\gamma = 0.1\,\mathrm{kg/L}$

:::formula
Balance: $\frac{dm}{dt} = (\text{inflow of salt}) - (\text{outflow of salt})$. Linear equation $m' + p(t)\, m = q(t)$ with the integrating factor $\mu = e^{\int p\, dt}$: $(\mu m)' = \mu q$. Concentration $\gamma = \frac{m}{V}$.
:::

**Rešitev:**

1. Volume: $V(t) = 100 + (4 - 2)t = 100 + 2t$ (in litres, $t$ in minutes).
2. Inflow of salt: $0.2\,\mathrm{kg/L} \cdot 4\,\mathrm{L/min} = 0.8\,\mathrm{kg/min}$. Outflow of salt: the concentration in the tank times the flow rate, $\frac{m}{100 + 2t} \cdot 2 = \frac{m}{50 + t}$.
3. Equation: $m' = 0.8 - \frac{m}{50 + t}$, so $m' + \frac{1}{50 + t}\, m = 0.8$. It is linear with $p(t) = \frac{1}{50 + t}$.
4. Integrating factor (since $\int \frac{dt}{50 + t} = \ln(50 + t)$): $\mu = e^{\ln(50 + t)} = 50 + t$.
5. $\big((50 + t)\, m\big)' = 0.8\,(50 + t)$, integrate: $(50 + t)\, m = 0.4\,(50 + t)^2 + C$.
6. Initial condition $m(0) = 5$: $50 \cdot 5 = 0.4 \cdot 2500 + C$, $250 = 1000 + C$, $C = -750$.
7. Solution: $m(t) = 0.4\,(50 + t) - \frac{750}{50 + t}$.
8. At $t = 25$: $m = 0.4 \cdot 75 - \frac{750}{75} = 30 - 10 = 20\,\mathrm{kg}$. The volume is $V = 150\,\mathrm{L}$, the concentration $\gamma = \frac{20\,\mathrm{kg}}{150\,\mathrm{L}} = 0.133\,\mathrm{kg/L}$.
9. The concentration as a function of time (divide by $V = 2(50 + t)$): $\gamma(t) = \frac{m(t)}{V(t)} = 0.2 - \frac{375}{(50 + t)^2}$ in $\mathrm{kg/L}$. Check: $\gamma(0) = 0.2 - 0.15 = 0.05$ and $\gamma(25) = 0.2 - 0.0667 = 0.133$.
10. The condition $\gamma = 0.1$: $\frac{375}{(50 + t)^2} = 0.1$; $(50 + t)^2 = 3750$; $50 + t = 61.24$ (the negative root is rejected, because $50 + t > 0$), so $t^* = 11.2\,\mathrm{min}$.
11. The tank is full when $100 + 2t = 200$, that is at $t = 50\,\mathrm{min}$. The model is valid until then, so $t = 25\,\mathrm{min}$ and $t^* = 11.2\,\mathrm{min}$ are within its range.
12. Sense check: $\gamma$ increases from $0.05\,\mathrm{kg/L}$ towards $0.2\,\mathrm{kg/L}$ (the inflow concentration), but does not reach it.
13. Answer: after $25\,\mathrm{min}$ there is $20\,\mathrm{kg}$ of salt in the tank, and the mass concentration is $0.133\,\mathrm{kg/L}$; the concentration $0.1\,\mathrm{kg/L}$ is reached after $11.2\,\mathrm{min}$, long before the tank starts to overflow at $50\,\mathrm{min}$.

### Example 4: your turn

After a night drive you park your car by the road. The coolant in the engine is at $90\,^\circ\mathrm{C}$, the air at $10\,^\circ\mathrm{C}$. The coolant cools according to Newton's law with the constant $k = 0.05\,\mathrm{min^{-1}}$. What is its temperature after $20\,\mathrm{min}$?

**Podatki:** $\dfrac{dT}{dt} = -k(T - T_\mathrm{o})$, $T_0 = 90\,^\circ\mathrm{C}$, $T_\mathrm{o} = 10\,^\circ\mathrm{C}$, $k = 0.05\,\mathrm{min^{-1}}$, $t = 20\,\mathrm{min}$
**Iščemo:** the temperature $T(20\,\mathrm{min})$

:::formula
Linear equation $T' + kT = kT_\mathrm{o}$ with the integrating factor $\mu = e^{kt}$: $(\mu T)' = \mu\, k T_\mathrm{o}$.
:::

**Rešitev:**

1. Write the equation in the form $T' + kT = kT_\mathrm{o}$; it is linear with constant $p = k$ and $q = kT_\mathrm{o}$.
2. The integrating factor is $\mu = e^{kt}$, since $\int k\, dt = kt$; then $(e^{kt}T)' = kT_\mathrm{o}\, e^{kt}$.
3. Integrate: $e^{kt}T = T_\mathrm{o}\, e^{kt} + C$, so $T(t) = T_\mathrm{o} + Ce^{-kt}$.
4. Calculate the constant $C$ from the initial condition and the temperature after $20\,\mathrm{min}$ yourself, then check:

:::premisli
What is $C$ and what is $T(20\,\mathrm{min})$?
---
From $T(0) = 90$ we get $90 = 10 + C$, so $C = 80$. The exponent is $kt = 0.05 \cdot 20 = 1$, so $T(20) = 10 + 80\,e^{-1} = 10 + 29.4 = 39.4\,^\circ\mathrm{C}$. The difference from the air has fallen from $80$ to about $29$ degrees, which is a good third, as expected from $e^{-1} \approx 0.37$.
:::

## Pogoste napake

- **A forgotten constant or a constant in the wrong place.** A student integrates $\ln|y| = \frac{x^2}{2}$ and only then adds $C$ to $y$: $y = e^{x^2/2} + C$. This is not a solution. We add the constant immediately after integrating, $\ln|y| = \frac{x^2}{2} + C$, and carry it along through the rearranging: $y = Ke^{x^2/2}$.
- **Lost constant solutions.** When dividing by $g(y)$ we lose the solutions for which $g(y) = 0$. For $y' = y(1 - y)$, $y = 0$ and $y = 1$ are solutions that separation of variables on its own does not show.
- **Separating an equation that is not separable.** The equation $y' = x + y$ is not separable, because $x + y$ is not the product of a function of $x$ and a function of $y$. It is linear, though: $y' - y = x$.
- **Wrong sign in the integrating factor.** The factor is $e^{\int p\, dx}$, where the equation is written in the form $y' + p y = q$. For $y' - 3y = 1$ we have $p = -3$ and $\mu = e^{-3x}$, not $e^{3x}$.
- **Forgotten unit in the exponent.** The exponent $kt$ must be dimensionless. If $k$ is in $\mathrm{min^{-1}}$, then $t$ must be in minutes.
- **Initial condition substituted into the general solution of the homogeneous part.** For a non-homogeneous equation we determine the constant only in the complete solution $y_h + y_p$.

## Povzetek

- First-order differential equation $y' = f(x, y)$; the solution is a function, and the general solution contains one constant, which is determined by the initial condition $y(x_0) = y_0$.
- **Separable** equation $y' = f(x)g(y)$: constant solutions from $g(y) = 0$, otherwise $\int \frac{dy}{g(y)} = \int f(x)\, dx + C$.
- **Linear** equation $y' + py = q$: integrating factor $\mu = e^{\int p\, dx}$, $(\mu y)' = \mu q$; structure $y = y_h + y_p$.
- Growth and decay: $N' = kN$, $N = N_0 e^{kt}$; $t_{1/2} = \frac{\ln 2}{\lambda}$, $t_2 = \frac{\ln 2}{k}$. Logistic model, Newton's law of cooling, mixing equations.
- Picard's theorem: if $f$ and $\partial f/\partial y$ are continuous, the initial value problem has locally exactly one solution.

## Za izpit

You must be able to state:

- the definition of a first-order differential equation, of its solution on an interval and of an initial value problem;
- the theorem on separation of variables with its proof by the chain rule, and why we look for the constant solutions separately;
- the derivation of the general solution of a linear equation with an integrating factor or by variation of the constant, and the theorem $y = y_h + y_p$ with its proof;
- Picard's theorem with all its conditions, and the counterexample $y' = 3y^{2/3}$, $y(0) = 0$;
- the derivation of the half-life and of the solution of the logistic equation.

### Task 1

The biomass of yeast in a batch bioreactor grows according to the logistic model $\frac{dX}{dt} = rX\left(1 - \frac{X}{K}\right)$. At the start $X_0 = 1.0\,\mathrm{g/L}$, the carrying capacity is $K = 9.0\,\mathrm{g/L}$, and after $2.0\,\mathrm{h}$ the measured value is $3.0\,\mathrm{g/L}$. Determine $r$, the time at which the biomass reaches $90\,\%$ of the carrying capacity, and the moment and size of the maximum growth rate.

**Rešitev:**

1. Solution of the logistic equation: $X(t) = \frac{K}{1 + (K/X_0 - 1)e^{-rt}} = \frac{9.0}{1 + 8e^{-rt}}$, since $\frac{K}{X_0} - 1 = 8$.
2. From $X(2) = 3.0$: $1 + 8e^{-2r} = 3$, $e^{-2r} = \frac{1}{4}$, so $r = \frac{\ln 4}{2} = \ln 2 = 0.693\,\mathrm{h^{-1}}$.
3. $90\,\%$ of the carrying capacity is $8.1\,\mathrm{g/L}$: $1 + 8e^{-rt} = \frac{9.0}{8.1} = \frac{10}{9}$, so $e^{-rt} = \frac{1}{72}$.
4. $t = \frac{\ln 72}{\ln 2} = \frac{4.277}{0.693}\,\mathrm{h} = 6.17\,\mathrm{h}$.
5. The rate $rX(1 - X/K)$ is greatest at $X = \frac{K}{2} = 4.5\,\mathrm{g/L}$ (the vertex of the parabola with zeros $0$ and $K$).
6. The moment: $1 + 8e^{-rt} = 2$, $e^{-rt} = \frac{1}{8}$, $t = \frac{\ln 8}{\ln 2} = 3.0\,\mathrm{h}$.
7. The maximum rate: $\frac{rK}{4} = \frac{0.693 \cdot 9.0}{4} = 1.56\,\mathrm{g/(L\,h)}$.
8. Answer: $r = \ln 2 = 0.693\,\mathrm{h^{-1}}$; $90\,\%$ of the carrying capacity is reached after $6.17\,\mathrm{h}$; growth is fastest after $3.0\,\mathrm{h}$, at a rate of $1.56\,\mathrm{g/(L\,h)}$.

### Task 2

State precisely the existence and uniqueness theorem for the solution of an initial value problem. Justify whether you can use it for the initial value problems (a) $y' = 3y^{2/3}$, $y(0) = 0$ and (b) $y' = 3y^{2/3}$, $y(1) = 1$. In (a) show two different solutions, in (b) find the solution.

**Rešitev:**

1. Theorem: let $f$ and $\frac{\partial f}{\partial y}$ be continuous on the rectangle $R = [x_0 - a, x_0 + a] \times [y_0 - b, y_0 + b]$; then there exists $h > 0$ such that the initial value problem has exactly one solution on $[x_0 - h, x_0 + h]$.
2. Here $f(x, y) = 3\sqrt[3]{y^2}$ is continuous on the whole plane, but $\frac{\partial f}{\partial y} = 2y^{-1/3}$ exists only for $y \neq 0$.
3. (a) Every rectangle around $(0, 0)$ contains points with $y = 0$, where $\frac{\partial f}{\partial y}$ does not exist, so the conditions of the theorem are not satisfied and the theorem says nothing about uniqueness.
4. The solutions: $y \equiv 0$, since $y' = 0 = 3 \cdot 0^{2/3}$, and $y = x^3$, since $y' = 3x^2 = 3(x^3)^{2/3}$; both satisfy $y(0) = 0$.
5. (b) On the rectangle $[0.5,\ 1.5] \times [0.5,\ 1.5]$ we have $y > 0$, so $f$ and $2y^{-1/3}$ are continuous: the theorem applies.
6. Separate the variables: $\int \frac{dy}{3y^{2/3}} = \int dx$, $y^{1/3} = x + C$; from $y(1) = 1$ we get $C = 0$.
7. Answer: in (a) the condition of the theorem is not satisfied and the problem has at least two solutions; in (b) the only solution near $x = 1$ is $y = x^3$.

## Drugače: Na sliki

The equation $y' = f(x, y)$ assigns a **gradient** to every point; short line segments with these gradients form the **direction field**, and the solutions are curves that are tangent to them everywhere. For $y' = -y$ the segments above the $x$-axis slope downwards and those below it upwards, so all the solutions $y = Ce^{-x}$ approach the $x$-axis, which is itself a solution ($C = 0$); the initial condition picks out the curve through the given point.

Where Picard's theorem holds, two solutions cannot cross (at the point of intersection the initial value problem would have two solutions). For the logistic equation, increasing curves lie between the horizontal solutions $N = 0$ and $N = K$; those that start below $K/2$ have the shape of the letter S.

## Drugače: Uporaba v stroki

**Determining the order of a reaction.** You monitor the concentration of a reactant by spectrophotometry. Since $\ln c = \ln c_0 - kt$, for a first-order reaction the points $(t, \ln c)$ lie on a line with gradient $-k$; linear regression gives you $k$ and $t_{1/2}$. A curved graph means a different order.

**Washout of a flow reactor.** Pure solvent flows at a flow rate $Q$ into an ideally mixed reactor of volume $V$. The balance $V\frac{dc}{dt} = -Qc$ gives $c = c_0e^{-t/\tau}$ with the residence time $\tau = \frac{V}{Q}$. For $V = 2.0\,\mathrm{m^3}$ and $Q = 0.10\,\mathrm{m^3/min}$ we have $\tau = 20\,\mathrm{min}$; after $60\,\mathrm{min}$, $e^{-3} \approx 5\,\%$ of the initial concentration remains.

## Drugače: Korak za korakom s številkami

A sample at $90\,^\circ\mathrm{C}$ is placed in a room at $20\,^\circ\mathrm{C}$; after $5\,\mathrm{min}$ it is at $70\,^\circ\mathrm{C}$. When will it be at $40\,^\circ\mathrm{C}$?

1. **Model:** $\frac{dT}{dt} = -k(T - 20)$, so $T(t) = 20 + 70\, e^{-kt}$.
2. **Constant:** $70 = 20 + 70e^{-5k}$, $e^{-5k} = \frac{5}{7}$, $k = \frac{1}{5}\ln\frac{7}{5} = \frac{0.3365}{5} = 0.0673\,\mathrm{min^{-1}}$.
3. **Condition:** $40 = 20 + 70e^{-kt}$, $e^{-kt} = \frac{2}{7}$, $t = \frac{\ln 3.5}{k} = \frac{1.2528}{0.0673}\,\mathrm{min} = 18.6\,\mathrm{min}$.
4. **Preizkus:** at $t = 10\,\mathrm{min}$ we have $T = 20 + 70 \cdot \left(\frac{5}{7}\right)^2 = 55.7\,^\circ\mathrm{C}$, between $70$ and $40$.

## Drugače: Bolj natančno

**Picard's theorem more precisely.** Let $f$ be continuous on the rectangle $R = [x_0 - a, x_0 + a] \times [y_0 - b, y_0 + b]$ and let it satisfy the **Lipschitz condition** in $y$: there exists $L$ such that $|f(x, y_1) - f(x, y_2)| \le L\,|y_1 - y_2|$ for all points in $R$. (It is sufficient that $\partial f/\partial y$ is continuous on $R$; then $L = \max|\partial f/\partial y|$ by Lagrange's mean value theorem.) Let $M = \max_R |f|$ and $h = \min(a, b/M)$. Then the initial value problem has exactly one solution on $[x_0 - h, x_0 + h]$.

*Idea of the proof.* The initial value problem is equivalent to the integral equation $y(x) = y_0 + \int_{x_0}^x f(t, y(t))\, dt$. The sequence of **Picard iterates** $y_0(x) = y_0$, $y_{n+1}(x) = y_0 + \int_{x_0}^x f(t, y_n(t))\, dt$ stays in $R$, and because of the Lipschitz condition the estimate $|y_{n+1} - y_n| \le \frac{M L^n |x - x_0|^{n+1}}{(n+1)!}$ holds. The series $\sum (y_{n+1} - y_n)$ therefore converges uniformly to a continuous function that solves the integral equation. Uniqueness follows from Gronwall's inequality. For $y' = y$, $y(0) = 1$ the Picard iterates are exactly the partial sums of the series $1 + x + \frac{x^2}{2!} + \dots$ for $e^x$.

**Global existence.** In Example 2 $f = 2x(1 + y^2)$ is smooth on the whole plane, yet the solution exists only on a bounded interval, because $f$ grows quadratically in $y$. If $f$ grows at most linearly in $y$, the solution exists on the whole interval on which the coefficients are continuous.

## Preveri se

? Which function is the solution of the initial value problem $y' = 3y$, $y(0) = 2$?
- $y = 3e^{2x}$
~ The roles are swapped: the $3$ from the equation belongs in the exponent, and the initial value $2$ in front of the exponential function.
+ $y = 2e^{3x}$
- $y = e^{3x} + 1$
~ The constant is added instead of multiplied; the initial condition holds, but the equation does not, since $y' = 3e^{3x} \neq 3y$.
- $y = 2e^{x/3}$
~ The coefficient in the exponent has divided instead of multiplied; the derivative is $\frac{2}{3}e^{x/3}$, not $3y$.
> The general solution is $y = Ce^{3x}$, and from $y(0) = C = 2$ we get $y = 2e^{3x}$. The function $e^{3x} + 1$ does satisfy the initial condition, but it is not a solution of the equation: $y' = 3e^{3x} \neq 3y$.

? A substance decomposes by first-order kinetics with the rate constant $k = 0.10\,\mathrm{s^{-1}}$. What is the half-life?
- $5.0\,\mathrm{s}$
~ This is $\frac{1}{2k}$: the “half” has mistakenly gone into the numerator instead of $\ln 2$.
+ $6.9\,\mathrm{s}$
- $10\,\mathrm{s}$
~ This is $\frac{1}{k}$, the time in which the quantity falls to $e^{-1} \approx 37\,\%$, not to a half.
- $0.069\,\mathrm{s}$
~ Here $\ln 2$ is multiplied by $k$ instead of divided; the unit would be $\mathrm{s^{-1}}$, not $\mathrm{s}$.
> $t_{1/2} = \frac{\ln 2}{k} = \frac{0.693}{0.10\,\mathrm{s^{-1}}} = 6.9\,\mathrm{s}$. The half-life does not depend on the initial concentration.

? Which integrating factor do we use for the equation $y' + \frac{2}{x}\, y = x$ with $x > 0$?
- $e^{2x}$
~ You must integrate the whole coefficient $p(x) = \frac{2}{x}$, not just the number $2$.
- $\frac{1}{x^2}$
~ Wrong sign: $e^{-2\ln x}$ would be right for $y' - \frac{2}{x}y = x$.
+ $x^2$
- $2\ln x$
~ This is only $P(x) = \int p\, dx$; the integrating factor is $e^{P(x)}$.
> $\mu = e^{\int \frac{2}{x}\, dx} = e^{2\ln x} = x^2$. Then $(x^2 y)' = x^3$.

? Which of the following equations is linear but not separable?
- $y' = xy$
~ It is linear, but also separable: the right-hand side is the product of $f(x) = x$ and $g(y) = y$.
+ $y' = x + y$
- $y' = y^2$
~ It is separable ($f = 1$, $g = y^2$), but not linear, because $y$ appears to the second power.
- $y' = y\,(1 - y)$
~ It is separable (logistic form), but not linear because of the term $-y^2$.
> $y' = x + y$ can be written as $y' - y = x$, which is a linear equation; the right-hand side cannot be written as the product of a function of $x$ and a function of $y$. The equation $y' = xy$ is linear and separable, and the other two are separable but non-linear.

? What is true of the half-life of a substance that decomposes by first-order kinetics?
+ It is the same regardless of the initial amount of the substance.
- It is longer if there is more of the substance at the start.
~ More of the substance also decomposes faster (the rate is proportional to the amount), so half of it is used up in the same time.
- Each half-life is shorter than the previous one.
~ It would be so if a constant amount decomposed per minute; in a first-order process a constant proportion decomposes, so all half-lives are equal.
- It is equal to $\frac{1}{k}$.
~ $\frac{1}{k}$ is the time to fall to $e^{-1}$; the half-life is $\frac{\ln 2}{k}$.
> From $c(t) = c_0 e^{-kt}$ and $c = \frac{c_0}{2}$ it follows that $t_{1/2} = \frac{\ln 2}{k}$, in which $c_0$ does not appear. Radiocarbon dating is based on this: $^{14}\mathrm{C}$ always has the same half-life, regardless of the size of the sample.

:::simboli
y | the unknown function (solution of the equation) | |
y' | derivative of the unknown function | |
x | independent variable | |
f | right-hand side of the equation y' = f(x, y) | | | in a separable equation the factor that depends only on x
g | factor that depends only on y | | | separable equation y' = f(x) g(y)
x_0 | initial value of the independent variable | | | initial condition y(x₀) = y₀
y_0 | value of the solution at x₀ | |
d | differential symbol | | | dy/dx is the derivative of y with respect to x
p | coefficient of y in a linear equation | |
q | right-hand side of a linear equation | | | for q ≡ 0 the equation is homogeneous
P | antiderivative of the coefficient p | P(x) = \int p(x)\, dx |
\mu | integrating factor | \mu = e^{P(x)} |
e | Euler's number | | | e ≈ 2{,}718
C | constant of integration | | | determined from the initial condition
N | population size | | | exponential growth: $N(t) = N_0 e^{kt}$
N_0 | initial population size | |
t | time | |
k | growth constant or rate constant | | | in N' = kN: k > 0 growth, k < 0 decrease; in kinetics (c' = −kc) k > 0, unit s⁻¹
\lambda | decay constant | \lambda = -k | | for decay ($k < 0$); $t_{1/2} = \ln 2/\lambda$
r | growth rate in the logistic model | |
K | carrying capacity of the environment | | | elsewhere also an arbitrary constant in the solution
c | amount concentration of the reactant | c(t) = c_0 e^{-kt} | mol/L | first-order kinetics
c_0 | initial concentration | | mol/L
t_{1/2} | half-life | t_{1/2} = \frac{\ln 2}{k} | | does not depend on the initial quantity
T | temperature of the body | T(t) = T_\mathrm{o} + (T_0 - T_\mathrm{o})e^{-kt} | °C | T₀ is the initial temperature
T' | rate of change of temperature | | °C/min | Newton's law of cooling
T_\mathrm{o} | temperature of the surroundings | | °C
m | mass of salt in the tank | | kg
V | volume of the solution in the tank | V(t) = 100 + 2t | L | in “Use in practice” the volume of the reactor
\gamma | mass concentration of salt | \gamma = \frac{m}{V} | kg/L | γ_d is the inflow concentration
X | mass concentration of biomass | | g/L | Task 1, logistic model
Q | volumetric flow rate | | m³/min
\tau | residence time | \tau = \frac{V}{Q} | min
m' | rate of change of the mass of salt | | kg/min | inflow of salt minus outflow of salt
:::
