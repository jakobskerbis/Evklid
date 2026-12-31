---
izvirnik: a57af24ef226
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Most quantities in nature depend on several variables at once. The pressure of an ideal gas depends on temperature and volume, $p = nRT/V$. The rate of a chemical reaction depends on the concentrations of several substances and on temperature. The temperature in a piece of metal depends on position $(x, y, z)$ and time. A crop yield depends on the amounts of water and fertiliser.

For a function of one variable, the derivative tells us how fast the function changes. For a function of several variables we can ask: how fast does it change if we change **only one** variable and keep the others fixed? The answer is the **partial derivative**. From partial derivatives we also build:

- the **total differential**, with which we estimate the change in the function when all the variables change at once, and calculate how measurement errors carry over into the result,
- the **gradient**, a vector that points in the direction of fastest increase (e.g. the direction in which temperature increases fastest; heat, and matter in diffusion, flow in the direction opposite to the gradient),
- the **chain rule**, when the variables themselves depend on other variables, for example on time.

Partial derivatives are the language of thermodynamics, physical chemistry, transport phenomena and optimisation.

## Razlaga

**1. Functions of two variables.** A function $f\colon D \to \mathbb{R}$, $D \subseteq \mathbb{R}^2$, assigns to each point $(x, y)$ of the domain a number $z = f(x, y)$. Its **graph** is a surface in space. The **level curve** for the value $c$ is the curve $f(x, y) = c$ in the $xy$-plane: isobars on a weather map and contour lines on a map are level curves.

**2. Partial derivative.** **Definition.** Let $f$ be defined on a neighbourhood of the point $(a, b)$. The partial derivative of the function $f$ with respect to $x$ at the point $(a, b)$ is

$$\frac{\partial f}{\partial x}(a, b) = f_x(a, b) = \lim_{h \to 0}\frac{f(a + h, b) - f(a, b)}{h},$$

if this limit exists and is finite. We kept the variable $y$ at the value $b$, so we differentiated the function of one variable $x \mapsto f(x, b)$. Similarly, $f_y(a, b) = \lim_{h \to 0}\frac{f(a, b + h) - f(a, b)}{h}$.

**Practical rule:** for $\partial f/\partial x$ we treat all the other variables as **constants** and differentiate with respect to $x$ with all the known rules (sum, product, quotient, chain rule). Example: for $f(x, y) = x^2\sin y$ we have $f_x = 2x\sin y$ and $f_y = x^2\cos y$.

**Geometric meaning:** $f_x(a, b)$ is the slope of the curve cut out of the graph by the plane $y = b$, at the point above $(a, b)$. A function of several variables $f(x_1, \dots, x_n)$ has $n$ partial derivatives.

:::premisli
For $f(x, y) = x^y$ ($x > 0$): which rule from the table of derivatives do you use for $f_x$ and which for $f_y$?
---
For $f_x$, $y$ is a constant exponent, so the power rule applies: $f_x = y\,x^{y-1}$. For $f_y$ the base $x$ is constant, so the rule for an exponential function applies: $f_y = x^y \ln x$.
:::

**3. Higher derivatives.** Partial derivatives can be partially differentiated again: $f_{xx} = \frac{\partial^2f}{\partial x^2}$, $f_{yy}$, and the **mixed** derivatives $f_{xy} = \frac{\partial}{\partial y}\frac{\partial f}{\partial x}$ and $f_{yx}$. **Schwarz's theorem.** Let $f$ be defined on a neighbourhood of the point $(a, b)$, let the mixed derivatives $f_{xy}$ and $f_{yx}$ exist on this neighbourhood and let them be continuous at $(a, b)$. Then $f_{xy}(a, b) = f_{yx}(a, b)$. In thermodynamics this gives the Maxwell relations.

*Idea of the proof.* We look at the second difference $\Delta = f(a + h, b + k) - f(a + h, b) - f(a, b + k) + f(a, b)$. For $\varphi(x) = f(x, b + k) - f(x, b)$ we have $\Delta = \varphi(a + h) - \varphi(a)$; using the mean value theorem twice gives $\Delta = hk\, f_{xy}(\xi_1, \eta_1)$ for some point $(\xi_1, \eta_1)$ in the rectangle between $(a, b)$ and $(a + h, b + k)$. In the same way, with $\psi(y) = f(a + h, y) - f(a, y)$ we get $\Delta = hk\, f_{yx}(\xi_2, \eta_2)$. We divide by $hk$ and let $(h, k) \to (0, 0)$; the continuity of both derivatives at $(a, b)$ gives the equality.

**4. Differentiability and the tangent plane.** With one variable, the existence of the derivative means that the graph can be replaced locally by the tangent. With two variables, the existence of both partial derivatives does **not** guarantee this, because we look at only two directions. **Definition.** Let $f$ be defined on a neighbourhood of the point $(a, b)$. The function $f$ is **differentiable** at $(a, b)$ if there are real numbers $A$ and $B$ such that

$$f(a + h, b + k) = f(a, b) + A\,h + B\,k + E(h, k), \qquad \lim_{(h, k) \to (0, 0)}\frac{E(h, k)}{\sqrt{h^2 + k^2}} = 0,$$

so the remainder tends to $0$ faster than the distance $\sqrt{h^2 + k^2}$ (we write $E = o(\sqrt{h^2 + k^2})$).

**Theorem.** If $f$ is differentiable at $(a, b)$, it is continuous there, both partial derivatives exist, and $A = f_x(a, b)$, $B = f_y(a, b)$.

*Proof.* As $(h, k) \to (0, 0)$, the quantities $Ah$, $Bk$ and $E(h, k)$ tend to $0$, so $f(a + h, b + k) \to f(a, b)$. For $k = 0$ we have $\frac{f(a + h, b) - f(a, b)}{h} = A + \frac{E(h, 0)}{h} \to A$, so $f_x(a, b) = A$; in the same way, for $h = 0$ we get $f_y(a, b) = B$. $\square$

The converse is not true: the existence of both partial derivatives does not even guarantee continuity (there is a counterexample in “More precisely”). **Sufficient condition (theorem):** if the partial derivatives $f_x$ and $f_y$ exist on a neighbourhood of the point $(a, b)$ and are continuous at $(a, b)$, then $f$ is differentiable at $(a, b)$. For functions built from elementary ones this is almost always satisfied.

The graph of a differentiable function has at the point $(a, b, f(a, b))$ the **tangent plane**

$$z = f(a, b) + f_x(a, b)(x - a) + f_y(a, b)(y - b).$$

**5. Total differential.** The linear part of the change is called the **total differential**:

$$\mathrm{d}f = \frac{\partial f}{\partial x}\,\mathrm{d}x + \frac{\partial f}{\partial y}\,\mathrm{d}y.$$

For small changes $\Delta x$, $\Delta y$ we have $\Delta f \approx f_x\,\Delta x + f_y\,\Delta y$. The estimate of the **maximum absolute error** of the result from the measurement errors $\Delta x$, $\Delta y$ is, in this (first-order) approximation,

$$\Delta f \le |f_x|\,\Delta x + |f_y|\,\Delta y.$$

For products and quotients of powers, $f = Cx^my^n$, this gives in the same approximation the rule for relative errors: $\frac{\Delta f}{|f|} \le |m|\frac{\Delta x}{|x|} + |n|\frac{\Delta y}{|y|}$.

**6. Gradient and directional derivative.** The **gradient** of the function $f$ is the vector of its partial derivatives:

$$\nabla f = \operatorname{grad} f = \left(\frac{\partial f}{\partial x}, \frac{\partial f}{\partial y}\right).$$

The **directional derivative** in the direction of the **unit** vector $\vec{u} = (u_1, u_2)$ is defined as

$$\frac{\partial f}{\partial\vec{u}}(a, b) = \lim_{t \to 0}\frac{f(a + tu_1, b + tu_2) - f(a, b)}{t}.$$

**Theorem.** If $f$ is differentiable at $(a, b)$, then

$$\frac{\partial f}{\partial\vec{u}} = \nabla f \cdot \vec{u} = |\nabla f|\cos\varphi,$$

where $\varphi$ is the angle between $\nabla f$ and $\vec{u}$. *Proof:* in the definition of differentiability we take $h = tu_1$, $k = tu_2$; since $\sqrt{h^2 + k^2} = |t|$, we have $\frac{f(a + tu_1, b + tu_2) - f(a, b)}{t} = f_xu_1 + f_yu_2 + \frac{E}{t} \to \nabla f \cdot \vec{u}$. Three important properties follow:

- the gradient points in the direction of the **fastest increase** of the function, and the rate of increase in this direction is $|\nabla f|$;
- in the direction $-\nabla f$ the function decreases fastest (gradient descent in optimisation is based on this);
- the gradient is **perpendicular to the level curve** through the given point, because along the level curve the change is zero.

The first two properties follow from $-1 \le \cos\varphi \le 1$: the largest value $|\nabla f|$ at $\varphi = 0$, the smallest $-|\nabla f|$ at $\varphi = \pi$ (for $\nabla f \neq \vec{0}$). We prove the third with the chain rule (section 7): if $(x(t), y(t))$ is a differentiable parametrisation of the level curve, then $f(x(t), y(t)) = c$, differentiation gives $\nabla f \cdot (\dot{x}, \dot{y}) = 0$, so the gradient is perpendicular to the tangent vector of the level curve.

:::premisli
A differentiable function has at some point the directional derivative $5$ in the direction $(1, 0)$ and $12$ in the direction $(0, 1)$. What is the maximum rate of increase at this point?
---
The directional derivatives along the axes are simply $f_x = 5$ and $f_y = 12$, so $\nabla f = (5, 12)$. The maximum rate of increase is $|\nabla f| = \sqrt{25 + 144} = 13$, in the direction $(5, 12)/13$.
:::

**7. Chain rule.** **Theorem.** Let $x = x(t)$ and $y = y(t)$ be differentiable at $t$ and let $f$ be differentiable at the point $(x(t), y(t))$. Then $z(t) = f(x(t), y(t))$ is differentiable at $t$ and

$$\frac{\mathrm{d}z}{\mathrm{d}t} = \frac{\partial f}{\partial x}\frac{\mathrm{d}x}{\mathrm{d}t} + \frac{\partial f}{\partial y}\frac{\mathrm{d}y}{\mathrm{d}t} = \nabla f \cdot (\dot{x}, \dot{y}).$$

*Idea of the proof:* into the definition of differentiability we substitute $h = x(t + \Delta t) - x(t)$, $k = y(t + \Delta t) - y(t)$, divide by $\Delta t$ and let $\Delta t \to 0$ (details in “More precisely”).

If $x = x(u, v)$ and $y = y(u, v)$ are functions of two variables, then for each variable separately

$$\frac{\partial z}{\partial u} = \frac{\partial f}{\partial x}\frac{\partial x}{\partial u} + \frac{\partial f}{\partial y}\frac{\partial y}{\partial u}, \qquad \frac{\partial z}{\partial v} = \frac{\partial f}{\partial x}\frac{\partial x}{\partial v} + \frac{\partial f}{\partial y}\frac{\partial y}{\partial v}.$$

You can remember the rule like this: for each “path” from $z$ to the final variable you multiply the derivatives along the path, and then you add up all the paths.

**8. Implicit differentiation.** **Implicit function theorem.** Let $F$, $F_x$ and $F_y$ be continuous on a neighbourhood of the point $(x_0, y_0)$, and let $F(x_0, y_0) = 0$ and $F_y(x_0, y_0) \ne 0$. Then on some neighbourhood of $x_0$ there is exactly one continuously differentiable function $y = y(x)$ with $y(x_0) = y_0$ and $F(x, y(x)) = 0$, and

$$y' = -\frac{F_x}{F_y}.$$

*Derivation of the formula:* the chain rule for $F(x, y(x)) = 0$ gives $F_x \cdot 1 + F_y\,y' = 0$; since $F_y \ne 0$, we may divide.

## Rešeni primeri

### Example 1 (easier)

For the function $f(x, y) = x^2y^3 - 4xy + 5$ calculate both first-order partial derivatives and all the second-order partial derivatives at the point $(1, -1)$. Write down the equation of the tangent plane to the graph at this point and use it to estimate $f(1.1,\,-0.9)$.

**Podatki:** $f(x, y) = x^2y^3 - 4xy + 5$, point $(a, b) = (1, -1)$, estimate at the point $(1.1,\,-0.9)$
**Iščemo:** $f_x$, $f_y$, $f_{xx}$, $f_{yy}$, $f_{xy}$, $f_{yx}$ at $(1, -1)$, the tangent plane, an approximation for $f(1.1,\,-0.9)$

:::formula
For $\partial/\partial x$, $y$ is a constant, and vice versa. Tangent plane: $z = f(a, b) + f_x(a, b)(x - a) + f_y(a, b)(y - b)$.
:::

**Rešitev:**

1. $f_x = 2xy^3 - 4y$, $f_y = 3x^2y^2 - 4x$.
2. At the point $(1, -1)$: $f_x = 2 \cdot 1 \cdot (-1) - 4 \cdot (-1) = 2$, $f_y = 3 \cdot 1 \cdot 1 - 4 = -1$.
3. Second derivatives: $f_{xx} = 2y^3 = -2$, $f_{yy} = 6x^2y = -6$, $f_{xy} = \frac{\partial}{\partial y}(2xy^3 - 4y) = 6xy^2 - 4 = 2$, $f_{yx} = \frac{\partial}{\partial x}(3x^2y^2 - 4x) = 6xy^2 - 4 = 2$. The mixed derivatives are equal, as Schwarz's theorem says.
4. $f(1, -1) = 1 \cdot (-1) - 4 \cdot (-1) + 5 = 8$. Tangent plane: $z = 8 + 2(x - 1) - (y + 1)$, so $z = 2x - y + 5$.
5. Estimate: $f(1.1,\,-0.9) \approx 2 \cdot 1.1 + 0.9 + 5 = 8.1$. The exact value is $8.078$, and the error of the approximation is about $0.02$.
6. Answer: at the point $(1, -1)$ we have $f_x = 2$, $f_y = -1$, $f_{xx} = -2$, $f_{yy} = -6$, $f_{xy} = f_{yx} = 2$; the tangent plane is $z = 2x - y + 5$, the estimate is $f(1.1,\,-0.9) \approx 8.1$.

### Example 2

The temperature on a thin metal plate is $T(x, y) = 100 - x^2 - 2y^2$ (in $^\circ\mathrm{C}$, coordinates in centimetres). An ant is at the point $(1, 2)$. In which direction should it move to warm up fastest, and how fast does the temperature change in this direction? What is the change in temperature per centimetre if it goes in the direction of the vector $(3, 4)$? In which direction does the temperature not change?

**Podatki:** $T(x, y) = 100 - x^2 - 2y^2$ ($^\circ\mathrm{C}$, $x$ and $y$ in $\mathrm{cm}$), point $(1, 2)$, direction $(3, 4)$
**Iščemo:** the direction of fastest increase and $|\nabla T|$, the directional derivative in the direction $(3, 4)$, the direction of the level curve

:::formula
$\nabla T = (T_x, T_y)$, $\dfrac{\partial T}{\partial\vec{u}} = \nabla T \cdot \vec{u}$ with $|\vec{u}| = 1$; the level curve is perpendicular to $\nabla T$
:::

**Rešitev:**

1. $T_x = -2x$, $T_y = -4y$, so $\nabla T(1, 2) = (-2, -8)$, in $^\circ\mathrm{C/cm}$.
2. The direction of fastest warming is $\nabla T$, unit vector $(-2, -8)/\sqrt{68} \approx (-0.24,\,-0.97)$: the ant should go roughly towards the origin, mostly in the $-y$ direction.
3. The rate of change in this direction: $|\nabla T| = \sqrt{4 + 64} = \sqrt{68} \approx 8.25\,^\circ\mathrm{C/cm}$.
4. The direction $(3, 4)$ has length $5$, unit vector $\vec{u} = (0.6,\,0.8)$. Directional derivative: $\nabla T \cdot \vec{u} = -2 \cdot 0.6 - 8 \cdot 0.8 = -7.6\,^\circ\mathrm{C/cm}$.
5. The temperature does not change in a direction perpendicular to the gradient, for example $(8, -2)$ or $(4, -1)$: $(-2) \cdot 4 + (-8) \cdot (-1) = 0$ ✓.
6. Answer: it warms up fastest in the direction $(-2, -8)$, at a rate of about $8.2\,^\circ\mathrm{C}$ per centimetre; in the direction $(3, 4)$ it cools by $7.6\,^\circ\mathrm{C}$ per centimetre; along the direction $(4, -1)$ (tangent to the level curve) the temperature does not change to first order.

### Example 3 (harder)

A vessel contains $1.00\,\mathrm{mol}$ of an ideal gas. We heat the gas so that its temperature increases at a rate of $2.0\,\mathrm{K/s}$, while its volume increases at a rate of $1.0 \cdot 10^{-4}\,\mathrm{m^3/s}$. At the moment when the temperature is $300\,\mathrm{K}$ and the volume is $0.0250\,\mathrm{m^3}$, calculate the pressure, both partial derivatives of the pressure and the rate of change of the pressure. At what rate would the volume have to increase at this moment for the pressure (with the same heating) to stay constant? The gas constant is $8.314\,\mathrm{J/(mol\,K)}$.

**Podatki:** $n = 1.00\,\mathrm{mol}$, $\dot{T} = 2.0\,\mathrm{K/s}$, $\dot{V} = 1.0 \cdot 10^{-4}\,\mathrm{m^3/s}$, $T = 300\,\mathrm{K}$, $V = 0.0250\,\mathrm{m^3}$, $R = 8.314\,\mathrm{J/(mol\,K)}$, $p = nRT/V$
**Iščemo:** $p$, $\partial p/\partial T$, $\partial p/\partial V$, $\mathrm{d}p/\mathrm{d}t$, the rate $\dot{V}^*$ at which $\mathrm{d}p/\mathrm{d}t = 0$

:::formula
$\dfrac{\mathrm{d}p}{\mathrm{d}t} = \dfrac{\partial p}{\partial T}\dfrac{\mathrm{d}T}{\mathrm{d}t} + \dfrac{\partial p}{\partial V}\dfrac{\mathrm{d}V}{\mathrm{d}t}$, $\dfrac{\partial p}{\partial T} = \dfrac{nR}{V}$, $\dfrac{\partial p}{\partial V} = -\dfrac{nRT}{V^2}$
:::

**Rešitev:**

1. Pressure: $p = 1.00 \cdot 8.314 \cdot 300/0.0250\,\mathrm{Pa} \approx 9.98 \cdot 10^4\,\mathrm{Pa}$.
2. $\partial p/\partial T = nR/V = 8.314/0.0250\,\mathrm{Pa/K} \approx 333\,\mathrm{Pa/K}$: how much the pressure increases per kelvin at constant volume.
3. $\partial p/\partial V = -nRT/V^2 = -8.314 \cdot 300/0.0250^2\,\mathrm{Pa/m^3} \approx -3.99 \cdot 10^6\,\mathrm{Pa/m^3}$: at constant temperature the pressure falls as the volume increases.
4. Chain rule: $\dot{p} = 332.6 \cdot 2.0 + (-3.99 \cdot 10^6) \cdot 1.0 \cdot 10^{-4}\,\mathrm{Pa/s} \approx 665 - 399\,\mathrm{Pa/s} = 266\,\mathrm{Pa/s}$.
5. Check with the logarithmic derivative: $\dot{p}/p = \dot{T}/T - \dot{V}/V = 2.0/300 - 10^{-4}/0.0250 = 0.00667 - 0.00400 = 0.00267\,\mathrm{s^{-1}}$, and $0.00267 \cdot 9.98 \cdot 10^4 \approx 266\,\mathrm{Pa/s}$ ✓.
6. The reverse question: we set $\dot{p} = \frac{\partial p}{\partial T}\dot{T} + \frac{\partial p}{\partial V}\dot{V}^* = 0$ and express $\dot{V}^* = -\frac{\partial p/\partial T}{\partial p/\partial V}\,\dot{T} = \frac{nR/V}{nRT/V^2}\,\dot{T} = \frac{V}{T}\,\dot{T}$.
7. Numerically: $\dot{V}^* = \frac{0.0250}{300} \cdot 2.0\,\mathrm{m^3/s} \approx 1.67 \cdot 10^{-4}\,\mathrm{m^3/s}$. The logarithmic derivative gives the same: $\frac{\dot{T}}{T} - \frac{\dot{V}^*}{V} = 0$.
8. Answer: the pressure is about $99.8\,\mathrm{kPa}$, $\partial p/\partial T \approx 333\,\mathrm{Pa/K}$, $\partial p/\partial V \approx -3.99 \cdot 10^6\,\mathrm{Pa/m^3}$; at this moment the pressure increases at a rate of about $266\,\mathrm{Pa/s}$, because heating outweighs expansion. The pressure would stay constant if the volume increased at a rate of about $1.67 \cdot 10^{-4}\,\mathrm{m^3/s}$.

## Pogoste napake

- **The other variable is not treated as a constant.** In $\partial(x^2y^3)/\partial x$, $y^3$ is a constant factor: the result is $2xy^3$, not $2xy^3 + 3x^2y^2$. The sum of both parts (multiplied by $\mathrm{d}x$ and $\mathrm{d}y$) is the total differential, not the partial derivative.
- **Directional derivative with a non-unit vector.** You must normalise the direction vector first. With the vector $(3, 4)$ instead of $(0.6,\,0.8)$ you would get $-38$ instead of $-7.6$ in Example 2.
- **The gradient as a number.** The gradient is a **vector**; its length is the maximum rate of increase, and its direction is the direction of that increase.
- **The existence of partial derivatives means differentiability.** No: a function can have both partial derivatives and not even be continuous (see “More precisely”).
- **A forgotten term in the chain rule.** If $z = f(x, y)$ and both variables depend on $t$, there are **two** terms in $\mathrm{d}z/\mathrm{d}t$, one for each path.
- **Errors are subtracted.** When estimating the maximum error we add the absolute values of the contributions, because in the worst case the errors can add up.

## Povzetek

- Partial derivative $\partial f/\partial x$: we differentiate with respect to $x$, the other variables are constants; geometrically it is the slope of the graph in the direction of the $x$-axis.
- Schwarz: if the mixed derivatives are continuous, $f_{xy} = f_{yx}$.
- Differentiability: $f(a + h, b + k) = f(a, b) + f_xh + f_yk + o(\sqrt{h^2 + k^2})$; it is sufficient that the partial derivatives are continuous. Tangent plane $z = f + f_x(x - a) + f_y(y - b)$.
- Total differential $\mathrm{d}f = f_x\,\mathrm{d}x + f_y\,\mathrm{d}y$; maximum error to first order $\Delta f \le |f_x|\Delta x + |f_y|\Delta y$.
- Gradient $\nabla f = (f_x, f_y)$: the direction of fastest increase, perpendicular to the level curves; directional derivative $\nabla f \cdot \vec{u}$, $|\vec{u}| = 1$.
- Chain rule: $\dfrac{\mathrm{d}z}{\mathrm{d}t} = f_x\dot{x} + f_y\dot{y}$; implicitly $y' = -F_x/F_y$.

## Za izpit

You need to be able to state:

- the definition of the partial derivative, of differentiability and of the directional derivative (with limits);
- the theorem that a differentiable function is continuous and $A = f_x$, $B = f_y$, with a proof; a counterexample showing that the existence of partial derivatives is not enough;
- the sufficient condition for differentiability and Schwarz's theorem with all the conditions;
- the proof of $\frac{\partial f}{\partial\vec{u}} = \nabla f \cdot \vec{u}$, and why the gradient points in the direction of fastest increase and is perpendicular to the level curve;
- the chain rule, the implicit function theorem with its conditions and the derivation of $y' = -F_x/F_y$;
- the total differential and the estimate of the maximum error.

### Task 1

The function $f(x, y) = x^2y - y^3 + axy$ is given, where $a$ is a real parameter. Determine $a$ so that the directional derivative of the function $f$ at the point $(1, 1)$ in the direction of the vector $(3, 4)$ equals $1$. For this $a$ write down the equation of the tangent plane to the graph at the point above $(1, 1)$, find the direction of the fastest decrease of the function at $(1, 1)$ and the rate of decrease, and write down the equation of the tangent to the level curve $f(x, y) = 1$ at the point $(1, 1)$.

**Rešitev:**

1. $f_x = 2xy + ay$, $f_y = x^2 - 3y^2 + ax$; at $(1, 1)$ we have $f_x = 2 + a$, $f_y = a - 2$.
2. $f$ is a polynomial, so it has continuous partial derivatives and is differentiable; we may use $\frac{\partial f}{\partial\vec{u}} = \nabla f \cdot \vec{u}$ with the unit vector $\vec{u} = \frac{(3, 4)}{5} = (0.6,\ 0.8)$.
3. $\nabla f \cdot \vec{u} = 0.6(2 + a) + 0.8(a - 2) = 1.4a - 0.4$. From $1.4a - 0.4 = 1$ it follows that $a = 1$.
4. For $a = 1$: $f(1, 1) = 1 - 1 + 1 = 1$, $\nabla f(1, 1) = (3, -1)$. Tangent plane: $z = 1 + 3(x - 1) - (y - 1)$, so $z = 3x - y - 1$.
5. It decreases fastest in the direction $-\nabla f = (-3, 1)$, as a unit vector $\frac{(-3, 1)}{\sqrt{10}}$, at a rate of $|\nabla f| = \sqrt{10} \approx 3.16$ per unit length.
6. Level curve: $F(x, y) = f(x, y) - 1 = 0$ with $F(1, 1) = 0$ and $F_y(1, 1) = -1 \neq 0$, so near $x = 1$ it is given by a differentiable function $y(x)$ and $y'(1) = -\frac{F_x}{F_y} = -\frac{3}{-1} = 3$.
7. Tangent to the level curve: $y = 1 + 3(x - 1) = 3x - 2$. Check: the direction vector $(1, 3)$ is perpendicular to the gradient, $(1, 3) \cdot (3, -1) = 0$ ✓.
8. Answer: $a = 1$; tangent plane $z = 3x - y - 1$; it decreases fastest in the direction $(-3, 1)$ at a rate of $\sqrt{10} \approx 3.16$; the tangent to the level curve is $y = 3x - 2$.

### Task 2

Define precisely the differentiability of a function of two variables at a point and prove that a differentiable function is continuous at that point. For the function $g(x, y) = \dfrac{x^2y}{x^4 + y^2}$ for $(x, y) \neq (0, 0)$ and $g(0, 0) = 0$, justify whether it has both partial derivatives at the origin and whether it is differentiable there.

**Rešitev:**

1. Definition: $g$ is differentiable at $(a, b)$ if there are $A, B \in \mathbb{R}$ such that $g(a + h, b + k) = g(a, b) + Ah + Bk + E(h, k)$ and $\frac{E(h, k)}{\sqrt{h^2 + k^2}} \to 0$ as $(h, k) \to (0, 0)$.
2. Continuity: since $\frac{E}{\sqrt{h^2 + k^2}} \to 0$ and $\sqrt{h^2 + k^2} \to 0$, we have $E \to 0$; also $Ah + Bk \to 0$, so $g(a + h, b + k) \to g(a, b)$.
3. Partial derivatives: $g(h, 0) = 0$ and $g(0, k) = 0$ for $h, k \neq 0$, so $g_x(0, 0) = \lim_{h \to 0}\frac{0 - 0}{h} = 0$ and $g_y(0, 0) = 0$. Both exist.
4. Continuity at the origin: along the parabola $y = x^2$, $x \neq 0$, we have $g(x, x^2) = \frac{x^4}{x^4 + x^4} = \frac{1}{2}$, which does not tend to $g(0, 0) = 0$. The function is not continuous at $(0, 0)$.
5. By the theorem just proved, a differentiable function would be continuous, so $g$ is not differentiable at $(0, 0)$. Consequently $g_x$ and $g_y$ cannot both be continuous at the origin (otherwise the sufficient condition would give differentiability).
6. Answer: $g_x(0, 0) = g_y(0, 0) = 0$ exist, but at the origin $g$ is neither continuous nor differentiable.

## Drugače: Na sliki

The level curves of the function $T(x, y) = 100 - x^2 - 2y^2$ from Example 2 are ellipses around the origin (the top of the “hill” is at $(0, 0)$, where $T = 100$):

:::risba graf
opis: A coordinate system with two ellipses centred at the origin. The outer ellipse is the level curve T = 91 through the point (1, 2); it cuts the x-axis at −3 and 3 and the y-axis at approximately −2.12 and 2.12. The inner ellipse is the level curve T = 96; it cuts the x-axis at −2 and 2 and the y-axis at approximately −1.41 and 1.41. The top is at the origin, T = 100. From the point (1, 2) an arrow points in the direction of the gradient (−2, −8), perpendicular to the outer ellipse and inwards, uphill.
x: -4 .. 4 | 1 | x
y: -3 .. 3 | 1 | y
enako: da
f: sqrt((9 - x^2)/2) | modra | -3 .. 3
f: -sqrt((9 - x^2)/2) | modra | -3 .. 3
f: sqrt((4 - x^2)/2) | siva | -2 .. 2
f: -sqrt((4 - x^2)/2) | siva | -2 .. 2
napis: 2,2; 2,7 | T = 91 | desno | modra
napis: -0,9; -0,7 | T = 96 | sredina | siva
točka: 0; 0 | T = 100 | nad levo
puščica: 1; 2 -> 0,75; 1 | ∇T | desno | oranžna debelo
točka: 1; 2 | (1, 2) | nad desno
podnapis: The level curves T = 91 and T = 96 of the function T(x, y) = 100 − x² − 2y²; the gradient at the point (1, 2) points uphill, perpendicular to the level curve
:::

At the point $(1, 2)$ the gradient $(-2, -8)$ points perpendicular to the ellipse and inwards, so uphill (not necessarily straight towards the top). The gradient is long where the level curves are close together (a steep slope) and short where they are far apart (gently sloping ground).

Imagine the partial derivative $f_x(a, b)$ like this: you cut the graph with the vertical plane $y = b$, get a curve and read off its slope. For $f_y$ you cut with the plane $x = a$. The tangent plane contains the tangents to both these curves.

## Drugače: Uporaba v stroki

**Thermodynamics.** Physical chemists write partial derivatives with a label showing which variable is constant, for example $\left(\frac{\partial p}{\partial T}\right)_V$. The heat capacity at constant volume is $C_V = \left(\frac{\partial U}{\partial T}\right)_V$, the coefficient of thermal expansion is $\beta = \frac{1}{V}\left(\frac{\partial V}{\partial T}\right)_p$. Schwarz's theorem for the mixed derivatives of thermodynamic potentials gives the Maxwell relations, for example $\left(\frac{\partial S}{\partial V}\right)_T = \left(\frac{\partial p}{\partial T}\right)_V$ from the free energy $A(T, V)$; with them we calculate the change in entropy, which we cannot measure directly, from the measured $p$, $V$ and $T$.

**Diffusion and heat transfer.** In transport phenomena the diffusion flux density is $\vec{j} = -D\,\nabla c$ (Fick's law), and the heat flux density is $-\lambda\,\nabla T$ (Fourier's law). When designing membranes, catalyst pellets or reactor insulation, it is precisely the gradients of concentration and temperature that we calculate.

**Error propagation in the laboratory.** We calculate the density of a small ball from its mass and diameter, $\rho = 6m/(\pi d^3)$. By the rule for relative errors, to first order $\frac{\Delta\rho}{\rho} \le \frac{\Delta m}{m} + 3\frac{\Delta d}{d}$. The error of the diameter counts three times, so it is more important to measure the diameter accurately than the mass.

**Fitting models to measurements.** We determine kinetic parameters (for example $k$ and $c_0$ in $c = c_0e^{-kt}$) by the method of least squares: we minimise the sum of the squared deviations $S(c_0, k)$. Programs calculate the partial derivatives $\frac{\partial S}{\partial c_0}$ and $\frac{\partial S}{\partial k}$ for this: gradient descent moves in the direction $-\nabla S$, while the Gauss-Newton and Levenberg-Marquardt methods also use the partial derivatives of the model with respect to the parameters (the Jacobian matrix).

## Drugače: Korak za korakom s številkami

A cylinder has a measured radius $r = (2.00 \pm 0.02)\,\mathrm{cm}$ and height $h = (10.0 \pm 0.1)\,\mathrm{cm}$. What is its volume, and with what maximum error do we know it?

1. **Function:** $V(r, h) = \pi r^2h$, $V = \pi \cdot 4.00 \cdot 10.0\,\mathrm{cm^3} \approx 125.7\,\mathrm{cm^3}$.
2. **Partial derivatives:** $\partial V/\partial r = 2\pi rh = 2\pi \cdot 2.00 \cdot 10.0\,\mathrm{cm^2} \approx 125.7\,\mathrm{cm^2}$, $\partial V/\partial h = \pi r^2 \approx 12.57\,\mathrm{cm^2}$.
3. **Error contributions:** from the radius $125.7 \cdot 0.02 \approx 2.51\,\mathrm{cm^3}$, from the height $12.57 \cdot 0.1 \approx 1.26\,\mathrm{cm^3}$.
4. **Maximum error:** $\Delta V \approx 2.51 + 1.26 = 3.77\,\mathrm{cm^3}$, which is $3.0\,\%$ of the volume.
5. **Check with relative errors:** $\frac{\Delta V}{V} = 2\frac{\Delta r}{r} + \frac{\Delta h}{h} = 2 \cdot 1\,\% + 1\,\% = 3\,\%$ ✓.
6. **Result:** $V = (126 \pm 4)\,\mathrm{cm^3}$. The exact value at $r = 2.02\,\mathrm{cm}$ and $h = 10.1\,\mathrm{cm}$ is $129.5\,\mathrm{cm^3}$, which agrees well with the estimate $125.7 + 3.8$.

## Drugače: Bolj natančno

**Partial derivatives without differentiability.** Let $f(x, y) = \dfrac{xy}{x^2 + y^2}$ for $(x, y) \ne (0, 0)$ and $f(0, 0) = 0$. On both axes $f = 0$, so $f_x(0, 0) = \lim_{h \to 0}\frac{f(h, 0) - f(0, 0)}{h} = 0$ and likewise $f_y(0, 0) = 0$. Along the line $y = x$, however, $f(x, x) = 1/2$ for every $x \ne 0$, so $f$ is not even continuous at the origin and cannot be differentiable.

**Sufficient condition for differentiability.** Let $f_x$ and $f_y$ be continuous in a neighbourhood of $(a, b)$. We split the change into two steps:

$$f(a + h, b + k) - f(a, b) = [f(a + h, b + k) - f(a, b + k)] + [f(a, b + k) - f(a, b)].$$

By the mean value theorem the first bracket is $f_x(a + \theta_1h, b + k)\,h$ and the second $f_y(a, b + \theta_2k)\,k$ for some $\theta_1, \theta_2 \in (0, 1)$. By continuity $f_x(a + \theta_1h, b + k) = f_x(a, b) + \varepsilon_1$ and $f_y(a, b + \theta_2k) = f_y(a, b) + \varepsilon_2$, where $\varepsilon_1, \varepsilon_2 \to 0$ as $(h, k) \to (0, 0)$. The absolute value of the remainder $\varepsilon_1h + \varepsilon_2k$ is not greater than $(|\varepsilon_1| + |\varepsilon_2|)\sqrt{h^2 + k^2}$, so it is $o(\sqrt{h^2 + k^2})$. $\blacksquare$

**Differentiability with $\varepsilon$-$\delta$.** Precisely: $f$ is differentiable at $(a, b)$ if there are numbers $A$, $B$ such that for every $\varepsilon > 0$ there is a $\delta > 0$ such that for $0 < \sqrt{h^2 + k^2} < \delta$ we have $|f(a + h, b + k) - f(a, b) - Ah - Bk| < \varepsilon\sqrt{h^2 + k^2}$. Choosing $k = 0$ gives $A = f_x(a, b)$, and choosing $h = 0$ gives $B = f_y(a, b)$.

**Proof of the chain rule.** Let $f$ be differentiable at $(x(t), y(t))$. For the increment $\Delta t$ we write $h = x(t + \Delta t) - x(t)$, $k = y(t + \Delta t) - y(t)$. From the definition of differentiability $\frac{z(t + \Delta t) - z(t)}{\Delta t} = f_x\frac{h}{\Delta t} + f_y\frac{k}{\Delta t} + \frac{o(\sqrt{h^2 + k^2})}{\Delta t}$. As $\Delta t \to 0$, $h/\Delta t \to \dot{x}$ and $k/\Delta t \to \dot{y}$, and the last term tends to $0$, because $\sqrt{h^2 + k^2}/|\Delta t|$ is bounded.

**Why the gradient points uphill.** By the Cauchy-Schwarz inequality $|\nabla f \cdot \vec{u}| \le |\nabla f|\,|\vec{u}| = |\nabla f|$, with equality exactly when $\vec{u}$ is parallel to $\nabla f$. So the maximum value of the directional derivative is $|\nabla f|$, and it is reached at $\vec{u} = \nabla f/|\nabla f|$.

## Preveri se

? What is the partial derivative $\partial f/\partial x$ of the function $f(x, y) = x^2y$?
- $x^2$
~ This is the derivative with respect to $y$.
+ $2xy$
- $2xy + x^2$
~ The term $x^2$ is the derivative with respect to $y$; it does not appear in $\partial/\partial x$.
> When we differentiate with respect to $x$, $y$ is a constant: $\partial(x^2y)/\partial x = 2x \cdot y$. $x^2$ is the derivative with respect to $y$.

? What is the gradient of the function $f(x, y) = x^2 + 3xy$ at the point $(1, 2)$?
- $(2, 3)$
~ The term $3y = 6$ is missing from $f_x$.
+ $(8, 3)$
- $(8, 6)$
~ $f_y = 3x$; you must substitute $x = 1$, not $y = 2$.
> $f_x = 2x + 3y = 2 + 6 = 8$, $f_y = 3x = 3$.

? The gradient of a function at some point has length $5$. What is the largest possible value of the directional derivative at this point?
- $1$
~ $1$ is the length of the unit direction vector, not of the directional derivative.
- $25$
~ This is $|\nabla f|^2$; the directional derivative is $|\nabla f|\cos\varphi \le 5$.
+ $5$
> The directional derivative is $|\nabla f|\cos\varphi$; it is largest in the direction of the gradient, when $\cos\varphi = 1$.

? Let $z = x^2 + y^2$, where $x = \cos t$ and $y = \sin t$. What is $\mathrm{d}z/\mathrm{d}t$?
+ $0$
- $2$
~ $z = \cos^2 t + \sin^2 t = 1$ is a constant.
- $4\sin t\cos t$
~ The sign has been overlooked: $\dot{x} = -\sin t$, so the two terms cancel.
> $\dot{z} = 2x\dot{x} + 2y\dot{y} = -2\cos t\sin t + 2\sin t\cos t = 0$. The point moves along a circle that is a level curve of the function $z$.

:::simboli
f | function of two variables | | | z = f(x, y)
x, y | independent variables (coordinates of a point) | | | in implicit differentiation y = y(x)
a, b | coordinates of the point (a, b) at which we differentiate | | |
f_x | partial derivative of the function f with respect to x | f_x = \frac{\partial f}{\partial x} | | we keep y constant
f_y | partial derivative of the function f with respect to y | f_y = \frac{\partial f}{\partial y} | | we keep x constant
h, k | increments of the variables x and y | | | for the cylinder h is the height
o | remainder that tends to 0 faster than its argument (little o) | | |
A, B | coefficients of the linear part in the definition of differentiability | A = f_x(a, b),\ B = f_y(a, b) | |
E | remainder of the linear approximation | | | E/√(h² + k²) → 0
z | value of the function (height above the xy-plane) | z = f(x, y) | |
\Delta f | maximum absolute error of the result | \Delta f \le \lvert f_x\rvert\,\Delta x + \lvert f_y\rvert\,\Delta y | | to first order
\Delta x | absolute error of the measurement of x | | |
\Delta y | absolute error of the measurement of y | | |
\vec{u} | unit direction vector | | | |u| = 1
\varphi | angle between the gradient and the direction of the vector u | | |
t | parameter on which x and y depend | | | often time
\dot{x} | derivative of x with respect to t | \dot{x} = \frac{\mathrm{d}x}{\mathrm{d}t} | |
\dot{y} | derivative of y with respect to t | \dot{y} = \frac{\mathrm{d}y}{\mathrm{d}t} | |
u, v | variables on which x and y depend | | | x = x(u, v), y = y(u, v)
F_x | partial derivative of the function F with respect to x | F_x = \frac{\partial F}{\partial x} | | the curve is F(x, y) = 0
F_y | partial derivative of the function F with respect to y | F_y = \frac{\partial F}{\partial y} | | condition: F_y ≠ 0
y' | derivative of the implicitly given function y(x) | y' = -\frac{F_x}{F_y} | |
T | temperature on the plate | | °C | in the example T(x, y) = 100 − x² − 2y²; for the gas in K
T_x | partial derivative of the temperature with respect to x | T_x = \frac{\partial T}{\partial x} | °C/cm
T_y | partial derivative of the temperature with respect to y | T_y = \frac{\partial T}{\partial y} | °C/cm
p | pressure of the ideal gas | p = \frac{nRT}{V} | Pa
V | volume of the gas | | m^3 | for the cylinder, its volume in cm³
n | amount of gas | | mol | also the number of variables of the function
R | universal gas constant | | J/(mol K) | 8.314 J/(mol K)
:::
