---
izvirnik: 66af32bdd788
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Almost every law in science is about **change**: velocity is the change of position with time, acceleration the change of velocity, reaction rate the change of concentration, current the change of charge, population growth rate the change in the number of individuals. All of this is described by the same mathematical concept, the **derivative**.

We calculate the average rate of change over an interval as the quotient “change in quantity / change in time”. The derivative is the limit of this quotient as the interval shrinks towards zero: we get the **instantaneous** rate of change. Geometrically, the derivative is the **gradient of the tangent** to the graph.

When you have worked through the lesson, you will be able to use:

- the definition of the derivative and the derivative at a point,
- the table of derivatives of elementary functions and the **rules of differentiation** (sum, product, quotient),
- the **chain rule** for the derivative of a composite function,
- the equations of the **tangent** and the normal.

The concept of the derivative was developed independently in the 17th century by Isaac Newton, who needed it for the mechanics of planetary motion, and Gottfried Wilhelm Leibniz, who introduced the notation $\frac{dy}{dx}$ that we still use today. Differentiation is the basis for finding extrema, sketching graphs, Taylor approximations and integration, which come up in the following lessons.

## Razlaga

**1. Difference quotient.** Let $f$ be defined on a neighbourhood of the point $x_0$. When $x$ changes from $x_0$ to $x_0 + h$, the value changes by $\Delta f = f(x_0 + h) - f(x_0)$. The **difference quotient**

$$\frac{f(x_0 + h) - f(x_0)}{h}$$

is the average rate of change on the interval between $x_0$ and $x_0 + h$. Geometrically, it is the gradient of the **secant** through the points $(x_0, f(x_0))$ and $(x_0 + h, f(x_0 + h))$.

**2. Derivative at a point.** **Definition.** Let $f$ be defined on some neighbourhood of the point $x_0$. If the finite limit

$$f'(x_0) = \lim_{h \to 0} \frac{f(x_0 + h) - f(x_0)}{h},$$

exists, we say that $f$ is **differentiable** at $x_0$, and the number $f'(x_0)$ is called the **derivative** of the function $f$ at the point $x_0$. The finite limits of the same quotient as $h \to 0^-$ and $h \to 0^+$, if they exist, are called the **left-hand** and the **right-hand derivative**; $f$ is differentiable at $x_0$ if and only if both exist and are equal. A function is differentiable on an open interval if it is differentiable at every point of it. We also use the notations $\frac{df}{dx}(x_0)$, $\frac{dy}{dx}$, and for differentiation with respect to time $\dot{x}$. As $h$ gets smaller, the secant turns about the point $(x_0, f(x_0))$ and approaches the **tangent**; the derivative is the gradient of the tangent.

The function $f'$, which assigns $f'(x)$ to each $x$, is the **derivative of the function** $f$. The derivative of the derivative is the **second derivative** $f''$, and so on.

**3. Differentiability and continuity.** **Theorem.** If $f$ is differentiable at $x_0$, it is also continuous at $x_0$.

*Proof.* For $x \neq x_0$ we have $f(x) - f(x_0) = \frac{f(x) - f(x_0)}{x - x_0} \cdot (x - x_0)$. As $x \to x_0$, the first factor tends to $f'(x_0)$ and the second to $0$, so $f(x) - f(x_0) \to f'(x_0) \cdot 0 = 0$ and therefore $\lim_{x \to x_0} f(x) = f(x_0)$. $\square$

The converse is not true: $f(x) = |x|$ is continuous at $0$, but the left-hand limit of the difference quotient is $-1$ and the right-hand limit is $1$, so the derivative does not exist. The graph has a “corner” at $0$. Similarly, $\sqrt[3]{x}$ has no derivative at $0$, because the tangent is vertical.

**4. Table of derivatives.**

| $f(x)$ | $f'(x)$ |
|---|---|
| $c$ (constant) | $0$ |
| $x^r$ ($r \in \mathbb{R}$) | $r x^{r-1}$ |
| $e^x$ | $e^x$ |
| $a^x$ ($a > 0$) | $a^x \ln a$ |
| $\ln x$ | $\frac{1}{x}$ |
| $\log_a x$ ($a > 0$, $a \neq 1$) | $\frac{1}{x \ln a}$ |
| $\sin x$ | $\cos x$ |
| $\cos x$ | $-\sin x$ |
| $\tan x$ | $\frac{1}{\cos^2 x}$ |
| $\arcsin x$ | $\frac{1}{\sqrt{1 - x^2}}$ |
| $\arccos x$ | $-\frac{1}{\sqrt{1 - x^2}}$ |
| $\arctan x$ | $\frac{1}{1 + x^2}$ |

In particular: $(\sqrt{x})' = \frac{1}{2\sqrt{x}}$ and $\left(\frac{1}{x}\right)' = -\frac{1}{x^2}$. The derivatives hold on the domains ($\ln x$ for $x > 0$, $\arcsin x$ and $\arccos x$ for $|x| < 1$, $\tan x$ for $\cos x \neq 0$).

**Derivations from the definition** (common in exams):

- $x^n$, $n \in \mathbb{N}$: by the binomial formula $(x + h)^n - x^n = n x^{n-1} h + \binom{n}{2} x^{n-2} h^2 + \dots + h^n$; after dividing by $h$, apart from $n x^{n-1}$ only terms with a factor $h$ remain, and these tend to $0$.
- $\sin x$: by the addition formula $\frac{\sin(x + h) - \sin x}{h} = \sin x \cdot \frac{\cos h - 1}{h} + \cos x \cdot \frac{\sin h}{h} \to \sin x \cdot 0 + \cos x \cdot 1$, where we have used $\lim_{h \to 0}\frac{\sin h}{h} = 1$ and $\lim_{h \to 0}\frac{\cos h - 1}{h} = 0$.
- $e^x$: $\frac{e^{x + h} - e^x}{h} = e^x \cdot \frac{e^h - 1}{h} \to e^x$, because $\lim_{h \to 0}\frac{e^h - 1}{h} = 1$.

**5. Rules of differentiation.** **Theorem.** Let $f$ and $g$ be differentiable at the point $x$ and let $c \in \mathbb{R}$. Then $cf$, $f \pm g$, $fg$ and, if $g(x) \neq 0$, $\frac{f}{g}$ are also differentiable at $x$, and:

- $(c f)' = c f'$ and $(f \pm g)' = f' \pm g'$,
- **product:** $(f g)' = f' g + f g'$,
- **quotient:** $\left(\dfrac{f}{g}\right)' = \dfrac{f' g - f g'}{g^2}$.

*Proof of the product rule.* We add and subtract $f(x + h)g(x)$:

$$\frac{f(x+h)g(x+h) - f(x)g(x)}{h} = f(x + h)\frac{g(x + h) - g(x)}{h} + g(x)\frac{f(x + h) - f(x)}{h}.$$

Since $f$ is differentiable at $x$, it is continuous there (theorem 3), so $f(x + h) \to f(x)$; the quotients tend to $g'(x)$ and $f'(x)$. We get $f g' + f' g$. $\square$

*The quotient rule* follows from the product rule: first, $\frac{1}{h}\left(\frac{1}{g(x + h)} - \frac{1}{g(x)}\right) = -\frac{g(x + h) - g(x)}{h} \cdot \frac{1}{g(x + h)g(x)} \to -\frac{g'(x)}{g(x)^2}$ (the continuity of $g$ guarantees $g(x + h) \neq 0$ for small $h$), then $\left(f \cdot \frac{1}{g}\right)' = \frac{f'}{g} - \frac{f g'}{g^2} = \frac{f'g - fg'}{g^2}$.

:::premisli
Could it simply be true that $(fg)' = f'g'$? Test it on $f(x) = g(x) = x$.
---
No. $(x \cdot x)' = (x^2)' = 2x$, but the product of the derivatives is $1 \cdot 1 = 1$. Both factors change, so the derivative has two terms: $1 \cdot x + x \cdot 1 = 2x$.
:::

**6. Chain rule.** **Theorem.** Let $g$ be differentiable at the point $x$ and $f$ differentiable at the point $g(x)$. Then the composite function $h = f \circ g$, $h(x) = f(g(x))$, is differentiable at $x$ and

$$h'(x) = f'(g(x)) \cdot g'(x).$$

*Idea of the proof.* For $k = g(x + h) - g(x) \neq 0$ we write $\frac{f(g(x + h)) - f(g(x))}{h} = \frac{f(g(x) + k) - f(g(x))}{k} \cdot \frac{k}{h}$. As $h \to 0$, $k \to 0$ (because $g$ is continuous), the first factor tends to $f'(g(x))$ and the second to $g'(x)$. The case $k = 0$ is dealt with by the rigorous proof in the section “More precisely”.

We differentiate “from the outside in”: we multiply the derivative of the outer function, evaluated at the inner one, by the derivative of the inner function. In Leibniz notation with $u = g(x)$: $\frac{dy}{dx} = \frac{dy}{du} \cdot \frac{du}{dx}$. Examples:

- $\left((3x^2 + 1)^4\right)' = 4(3x^2 + 1)^3 \cdot 6x = 24x(3x^2 + 1)^3$,
- $\left(e^{-x^2}\right)' = e^{-x^2} \cdot (-2x)$,
- $\left(\sin(\omega t)\right)' = \omega \cos(\omega t)$, where we differentiate with respect to $t$.

With several nested functions we extend the chain: $\left(\ln(\cos 2x)\right)' = \frac{1}{\cos 2x} \cdot (-\sin 2x) \cdot 2 = -2\tan 2x$.

:::premisli
Differentiate $\sin^2 x$ and $\sin(x^2)$. Which function is the outer one in each case?
---
In $\sin^2 x = (\sin x)^2$ the outer function is squaring: $2\sin x \cdot \cos x$. In $\sin(x^2)$ the outer function is the sine: $\cos(x^2) \cdot 2x$.
:::

**7. Derivative of the inverse function.** **Theorem.** Let $f$ be continuous and strictly monotonic on the open interval $I$ and differentiable at the point $x \in I$ with $f'(x) \neq 0$. Then the inverse function $f^{-1}$ is differentiable at the point $y = f(x)$ and

$$(f^{-1})'(y) = \frac{1}{f'(x)} = \frac{1}{f'(f^{-1}(y))}.$$

*Proof.* The inverse of a continuous strictly monotonic function is continuous. For $k \neq 0$ let $h = f^{-1}(y + k) - f^{-1}(y)$; then $h \neq 0$ (injectivity), $f(x + h) = y + k$ and $h \to 0$ as $k \to 0$ (continuity of $f^{-1}$). So $\frac{f^{-1}(y + k) - f^{-1}(y)}{k} = \frac{h}{f(x + h) - f(x)} \to \frac{1}{f'(x)}$. $\square$ Once we know that $f^{-1}$ is differentiable, we can also get the formula quickly by differentiating the identity $f(f^{-1}(y)) = y$ with the chain rule: $f'(f^{-1}(y)) \cdot (f^{-1})'(y) = 1$. The condition $f'(x) \neq 0$ is necessary: $f(x) = x^3$ has $f'(0) = 0$, and the inverse function $\sqrt[3]{y}$ is not differentiable at $0$ (vertical tangent).

Application: from $(e^x)' = e^x$ we get $(\ln y)' = \frac{1}{e^x} = \frac{1}{y}$. For $y = \sin x$, $x \in \left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$, we have $\cos x > 0$, so $(\arcsin y)' = \frac{1}{\cos x} = \frac{1}{\sqrt{1 - \sin^2 x}} = \frac{1}{\sqrt{1 - y^2}}$ for $|y| < 1$.

**Logarithmic differentiation.** For functions of the form $u(x)^{v(x)}$ we take logarithms first: for $y = x^x$ we have $\ln y = x \ln x$, we differentiate $\frac{y'}{y} = \ln x + 1$, so $(x^x)' = x^x(\ln x + 1)$.

**Units of the derivative.** The derivative has the unit “unit of the function per unit of the variable”. If $c(t)$ is a concentration in $\mathrm{mol/L}$ and $t$ is time in $\mathrm{s}$, then $\frac{dc}{dt}$ has the unit $\mathrm{mol/(L\,s)}$. If $V(T)$ is the volume of a gas in $\mathrm{m^3}$ as a function of temperature in $\mathrm{K}$, then $\frac{dV}{dT}$ has the unit $\mathrm{m^3/K}$. Checking the units is a good test of whether a model is correct.

**Implicit differentiation.** Sometimes the relation between $x$ and $y$ is given by an equation from which $y$ is not easily expressed, for example the circle $x^2 + y^2 = 25$. We differentiate both sides with respect to $x$, where $y$ is a function of $x$ and we use the chain rule: $2x + 2y\, y' = 0$, so $y' = -\frac{x}{y}$. At the point $(3, 4)$ the gradient of the tangent is $-\frac{3}{4}$.

**Higher derivatives.** The second derivative $f''$ tells us how the gradient changes. If $f'' > 0$, the gradient of the tangent increases and the graph is **convex** (it bends upwards); if $f'' < 0$, it is **concave**. In mechanics the second derivative of position is the acceleration. Example: for $f(x) = x^4$ we have $f'(x) = 4x^3$, $f''(x) = 12x^2$, $f'''(x) = 24x$, $f^{(4)}(x) = 24$, and all further derivatives are $0$. For $e^x$ all the derivatives equal $e^x$, while for $\sin x$ they repeat with period $4$: $\cos x$, $-\sin x$, $-\cos x$, $\sin x$.

**8. Tangent and normal.** Let $f$ be differentiable at $x_0$. The tangent to the graph of $f$ at the point $(x_0, f(x_0))$ has the equation

$$y = f(x_0) + f'(x_0)(x - x_0).$$

The **normal** is perpendicular to the tangent; for $f'(x_0) \neq 0$ it has gradient $-\frac{1}{f'(x_0)}$. We get the angle $\alpha$ between the tangent and the $x$-axis from $\tan\alpha = f'(x_0)$.

**9. Differential and linear approximation.** Near $x_0$ the graph is almost the same as the tangent, so

$$f(x_0 + h) \approx f(x_0) + f'(x_0)\, h.$$

The expression $df = f'(x_0)\, dx$ is the **differential**. We use it to estimate small changes and the propagation of measurement errors.

## Rešeni primeri

### Example 1 (easier)

Calculate the derivative of the function $f(x) = 2x^2 - x$ at the point $x_0 = 1$ from the definition. Check the result with the rules.

**Podatki:** $f(x) = 2x^2 - x$, $x_0 = 1$
**Iščemo:** $f'(1)$

:::formula
$f'(x_0) = \lim_{h \to 0} \dfrac{f(x_0 + h) - f(x_0)}{h}$
:::

**Rešitev:**

1. $f(1) = 2 - 1 = 1$.
2. $f(1 + h) = 2(1 + h)^2 - (1 + h) = 2 + 4h + 2h^2 - 1 - h = 1 + 3h + 2h^2$.
3. Difference quotient: $\dfrac{(1 + 3h + 2h^2) - 1}{h} = \dfrac{3h + 2h^2}{h} = 3 + 2h$ for $h \neq 0$.
4. Limit: $\lim_{h \to 0} (3 + 2h) = 3$.
5. Check with the rules: $f'(x) = 4x - 1$, $f'(1) = 3$.
6. Answer: $f'(1) = 3$; the tangent to the graph at the point $(1, 1)$ has gradient $3$.

### Example 2

Differentiate the functions $f(x) = x^2 \sin(3x)$ and $g(x) = \dfrac{\ln x}{x}$ and calculate $g'(1)$.

**Podatki:** $f(x) = x^2 \sin(3x)$, $g(x) = \dfrac{\ln x}{x}$ for $x > 0$, point $x = 1$
**Iščemo:** $f'(x)$, $g'(x)$ and $g'(1)$

:::formula
$(uv)' = u'v + uv'$, $\left(\dfrac{u}{v}\right)' = \dfrac{u'v - uv'}{v^2}$, chain rule $(\sin(3x))' = 3\cos(3x)$.
:::

**Rešitev:**

1. For $f$: $u = x^2$, $u' = 2x$; $v = \sin(3x)$, $v' = 3\cos(3x)$ (chain rule).
2. $f'(x) = 2x\sin(3x) + 3x^2\cos(3x)$.
3. For $g$: $u = \ln x$, $u' = \frac{1}{x}$; $v = x$, $v' = 1$.
4. $g'(x) = \dfrac{\frac{1}{x} \cdot x - \ln x \cdot 1}{x^2} = \dfrac{1 - \ln x}{x^2}$.
5. $g'(1) = \dfrac{1 - 0}{1} = 1$.
6. Answer: $f'(x) = 2x\sin 3x + 3x^2\cos 3x$, $g'(x) = \frac{1 - \ln x}{x^2}$ and $g'(1) = 1$.

### Example 3 (harder)

The function $f(x) = \sqrt{x^2 + 9}$ is given. Write down the equations of the tangent and the normal to its graph at the point with abscissa $x_0 = 4$, calculate the angle between the tangent and the $x$-axis, and estimate $f(4.1)$ with the linear approximation. Then find the point on the graph at which the tangent is parallel to the line $3x - 5y = 0$, and justify whether there is a tangent parallel to the line $y = x$.

**Podatki:** $f(x) = \sqrt{x^2 + 9}$, $x_0 = 4$, point for the estimate $x = 4.1$, lines $3x - 5y = 0$ and $y = x$
**Iščemo:** the equations of the tangent and the normal, the angle $\alpha$, the approximation $f(4.1)$, the point with a tangent parallel to $3x - 5y = 0$, the existence of a tangent parallel to $y = x$

:::formula
Tangent: $y = f(x_0) + f'(x_0)(x - x_0)$. Normal: $y = f(x_0) - \dfrac{1}{f'(x_0)}(x - x_0)$. Angle: $\tan\alpha = f'(x_0)$. Chain rule: $\left(\sqrt{u}\right)' = \dfrac{u'}{2\sqrt{u}}$.
:::

**Rešitev:**

1. $f(4) = \sqrt{16 + 9} = 5$; the point is $(4, 5)$.
2. The derivative by the chain rule: $f'(x) = \dfrac{2x}{2\sqrt{x^2 + 9}} = \dfrac{x}{\sqrt{x^2 + 9}}$, so $f'(4) = \frac{4}{5} = 0.8$.
3. Tangent: $y = 5 + 0.8(x - 4) = 0.8x + 1.8$.
4. Normal: gradient $-\frac{1}{0.8} = -1.25$, so $y = 5 - 1.25(x - 4) = -1.25x + 10$.
5. Angle: $\alpha = \arctan 0.8 \approx 38.7^\circ$.
6. Approximation: $f(4.1) \approx 5 + 0.8 \cdot 0.1 = 5.08$. The exact value is $\sqrt{25.81} \approx 5.0804$.
7. Parallel tangent: the line $3x - 5y = 0$ is $y = 0.6x$, so we look for $x$ with $f'(x) = 0.6$ (parallel lines have the same gradient).
8. From $\dfrac{x}{\sqrt{x^2 + 9}} = 0.6$ it follows that $x > 0$, and after squaring $x^2 = 0.36(x^2 + 9)$, so $0.64x^2 = 3.24$, $x^2 = 5.0625$ and $x = 2.25$ (we reject the solution $x = -2.25$, because for $x < 0$ the left-hand side is negative).
9. $f(2.25) = \sqrt{5.0625 + 9} = \sqrt{14.0625} = 3.75$; the point is $(2.25,\ 3.75)$.
10. A tangent parallel to $y = x$ would require $f'(x) = 1$. Since $\sqrt{x^2 + 9} > \sqrt{x^2} = |x|$, we have $|f'(x)| = \frac{|x|}{\sqrt{x^2 + 9}} < 1$ for every $x$, so there is no such tangent.
11. Answer: tangent $y = 0.8x + 1.8$, normal $y = -1.25x + 10$, the angle with the $x$-axis is approximately $38.7^\circ$, $f(4.1) \approx 5.08$; the tangent is parallel to $3x - 5y = 0$ at the point $(2.25,\ 3.75)$, but there is no tangent parallel to $y = x$, because the gradient is always less than $1$.

## Pogoste napake

- **The derivative of a product as the product of the derivatives.** $(x^2 \sin x)' \neq 2x \cos x$. The product rule has two terms: $2x\sin x + x^2\cos x$.
- **Forgotten derivative of the inner function.** $(\sin 3x)' \neq \cos 3x$; the correct result is $3\cos 3x$. Likewise $(e^{-2x})' = -2e^{-2x}$.
- **Wrong order in the quotient.** The numerator is $f'g - fg'$, not $fg' - f'g$; swapping them changes the sign.
- **$(a^x)' = x a^{x-1}$.** The power rule holds when the variable is in the base. For an exponential function $(a^x)' = a^x \ln a$.
- **Substituting the point before differentiating.** A student first substitutes $x_0$ and then differentiates a constant, which gives $0$. Differentiate first, then substitute.
- **Tangent with the wrong point.** In the equation of the tangent, substitute $f(x_0)$, not $f'(x_0)$, as the ordinate of the point.
- **Angles in degrees.** $(\sin x)' = \cos x$ holds only if $x$ is in radians.
- **The derivative of a constant with $\pi$ or $e$.** A student writes $(e^2)' = 2e$ or $(\pi^3)' = 3\pi^2$. The numbers $e^2$ and $\pi^3$ are constants, so their derivative is $0$.
- **Wrong variable.** For $f(t) = e^{-kt}$ we differentiate with respect to $t$, and $k$ is a constant: $f'(t) = -k e^{-kt}$. Always check with respect to which variable you are differentiating.

## Povzetek

- $f'(x_0) = \lim_{h \to 0} \frac{f(x_0 + h) - f(x_0)}{h}$ is the instantaneous rate of change and the gradient of the tangent.
- A differentiable function is continuous; the converse is not true ($|x|$ at $0$).
- $(x^r)' = r x^{r-1}$, $(e^x)' = e^x$, $(\ln x)' = \frac{1}{x}$, $(\sin x)' = \cos x$, $(\cos x)' = -\sin x$, $(\arctan x)' = \frac{1}{1 + x^2}$.
- $(fg)' = f'g + fg'$, $\left(\frac{f}{g}\right)' = \frac{f'g - fg'}{g^2}$.
- Chain rule: $(f(g(x)))' = f'(g(x))\, g'(x)$.
- Tangent: $y = f(x_0) + f'(x_0)(x - x_0)$; the normal has gradient $-\frac{1}{f'(x_0)}$.
- Linear approximation: $f(x_0 + h) \approx f(x_0) + f'(x_0) h$.

## Za izpit

You need to be able to state:

- the definition of the derivative at a point (limit of the difference quotient, left-hand and right-hand derivative) and its geometric meaning;
- the theorem “a differentiable function is continuous” with a proof, and a counterexample to the converse ($|x|$ at $0$);
- the sum, product and quotient rules with their conditions, and the proof of the product rule;
- the chain rule and the theorem on the derivative of the inverse function with all the conditions, and the derivations of the derivatives of $\ln x$, $\arcsin x$ and $\arctan x$;
- the derivations of the derivatives of $x^n$, $\sin x$ and $e^x$ from the definition;
- the equations of the tangent and the normal, and the linear approximation.

### Task 1

The function is given by $f(x) = ax^2 + b$ for $x \le 1$ and $f(x) = \dfrac{\ln x}{x}$ for $x > 1$. Determine the real parameters $a$ and $b$ so that $f$ is differentiable on the whole of $\mathbb{R}$. For these values find all the points of the graph with a horizontal tangent, write down the equation of the tangent at the point with abscissa $x_0 = e^2$ and calculate where this tangent cuts the $x$-axis.

**Rešitev:**

1. On $(-\infty, 1)$ and $(1, \infty)$, $f$ is differentiable as a polynomial and as a quotient of differentiable functions with a non-zero denominator, respectively. We only need to check $x = 1$.
2. A differentiable function is continuous, so we must have $\lim_{x \to 1^+} \frac{\ln x}{x} = f(1)$: $0 = a + b$.
3. The left-hand derivative at $1$ is $2a \cdot 1 = 2a$. The right-hand derivative from the definition, with $f(1) = a + b = 0$: $\frac{f(1 + h) - f(1)}{h} = \frac{\ln(1 + h)}{h} \cdot \frac{1}{1 + h} \to 1 \cdot 1 = 1$ as $h \to 0^+$ (the known limit $\lim_{h \to 0}\frac{\ln(1 + h)}{h} = 1$). The condition $2a = 1$ gives $a = \frac{1}{2}$, $b = -\frac{1}{2}$.
4. For $x > 1$ we have $f'(x) = \left(\frac{\ln x}{x}\right)' = \frac{1 - \ln x}{x^2}$ (quotient rule), and for $x < 1$ we have $f'(x) = 2ax = x$.
5. Horizontal tangents ($f' = 0$): for $x < 1$ at $x = 0$, $f(0) = -\frac{1}{2}$. For $x > 1$ at $\ln x = 1$, so $x = e$, $f(e) = \frac{1}{e} \approx 0.368$. At $x = 1$ we have $f'(1) = 1 \neq 0$.
6. Tangent at $x_0 = e^2$: $f(e^2) = \frac{2}{e^2}$, $f'(e^2) = \frac{1 - 2}{e^4} = -\frac{1}{e^4}$, so $y = \frac{2}{e^2} - \frac{1}{e^4}(x - e^2)$.
7. Intersection with the $x$-axis: from $y = 0$ it follows that $\frac{x - e^2}{e^4} = \frac{2}{e^2}$, so $x - e^2 = 2e^2$ and $x = 3e^2 \approx 22.17$.
8. Answer: $a = \frac{1}{2}$, $b = -\frac{1}{2}$; the horizontal tangents are at the points $\left(0, -\frac{1}{2}\right)$ and $\left(e, \frac{1}{e}\right)$; the tangent at $x_0 = e^2$ is $y = \frac{2}{e^2} - \frac{x - e^2}{e^4}$ and cuts the $x$-axis at $x = 3e^2 \approx 22.17$.

### Task 2

State precisely and prove the theorem on the derivative of the inverse function. Show how you get the formula from the chain rule, and say what you assume in doing so. Use it to derive $(\arctan x)' = \frac{1}{1 + x^2}$. Justify whether the function $g(x) = \sqrt[3]{x}$ is differentiable at $0$.

**Rešitev:**

1. Theorem: let $f$ be continuous and strictly monotonic on the open interval $I$ and differentiable at $x \in I$ with $f'(x) \neq 0$. Then $f^{-1}$ is differentiable at $y = f(x)$ and $(f^{-1})'(y) = \frac{1}{f'(x)}$.
2. Proof: $f^{-1}$ is continuous (the inverse of a continuous strictly monotonic function). For $k \neq 0$ we have $h = f^{-1}(y + k) - f^{-1}(y) \neq 0$, $f(x + h) = y + k$ and $h \to 0$ as $k \to 0$, so $\frac{f^{-1}(y + k) - f^{-1}(y)}{k} = \frac{h}{f(x + h) - f(x)} \to \frac{1}{f'(x)}$. With the chain rule, $f(f^{-1}(y)) = y$ gives $f'(f^{-1}(y)) \cdot (f^{-1})'(y) = 1$ only if we already know that $f^{-1}$ is differentiable; so this calculation alone is not a proof, but it is a quick way to remember the formula.
3. For $\arctan$: $f(x) = \tan x$ is continuous and strictly increasing on $I = \left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$, and $f'(x) = \frac{1}{\cos^2 x} > 0$, so the conditions are satisfied.
4. For $y = \tan x$ we have $(\arctan y)' = \cos^2 x = \frac{1}{1 + \tan^2 x} = \frac{1}{1 + y^2}$, where we have used $1 + \tan^2 x = \frac{1}{\cos^2 x}$. Writing $x$ instead of $y$: $(\arctan x)' = \frac{1}{1 + x^2}$.
5. For $g(x) = \sqrt[3]{x}$, the inverse of the function $x^3$, the theorem does not apply at $0$, because $(x^3)' = 0$ at $x = 0$. We decide with the definition: $\frac{g(h) - g(0)}{h} = \frac{\sqrt[3]{h}}{h} = \frac{1}{\sqrt[3]{h^2}} \to \infty$ as $h \to 0$.
6. Answer: $(\arctan x)' = \frac{1}{1 + x^2}$; $\sqrt[3]{x}$ is not differentiable at $0$, because the limit of the difference quotient is not finite (the tangent is vertical), although the function is continuous there.

### Task 3

State precisely and prove the theorem on the derivative of a product. Where in the proof do you use the fact that a differentiable function is continuous? Justify whether the product $p(x) = x\,|x|$ is differentiable at $0$, although $|x|$ is not differentiable there.

**Rešitev:**

1. Theorem: if $f$ and $g$ are differentiable at $x$, then $fg$ is differentiable at $x$ and $(fg)'(x) = f'(x)g(x) + f(x)g'(x)$.
2. Proof: $\frac{f(x+h)g(x+h) - f(x)g(x)}{h} = f(x + h)\frac{g(x + h) - g(x)}{h} + g(x)\frac{f(x + h) - f(x)}{h}$ (we have added and subtracted $f(x + h)g(x)$).
3. As $h \to 0$, the quotients tend to $g'(x)$ and $f'(x)$. For $f(x + h) \to f(x)$ we need the continuity of $f$ at $x$, which follows from differentiability. The limit is $f(x)g'(x) + g(x)f'(x)$.
4. We cannot use the product rule for $p$, because $|x|$ is not differentiable at $0$. We use the definition: $\frac{p(h) - p(0)}{h} = \frac{h|h|}{h} = |h| \to 0$.
5. Answer: $p$ is differentiable at $0$ and $p'(0) = 0$; the conditions of the theorem are sufficient but not necessary.

## Drugače: Na sliki

Draw the parabola $y = x^2$ and the point $T(3, 9)$. Draw a secant through $T$ and the point $(4, 16)$; its gradient is $\frac{16 - 9}{1} = 7$. Then choose a closer point, $(3.5,\ 12.25)$: the gradient of the secant is $\frac{12.25 - 9}{0.5} = 6.5$. As you move the second point towards $T$, the secant turns and settles into the tangent with gradient $6$.

Also imagine looking at the graph of a differentiable function around the point $T$ through a very strong magnifying glass. The more you magnify, the more the piece of the graph looks like a straight line: this is the tangent. A differentiable function is “locally linear”. With $|x|$, however, the corner at the origin stays whatever the magnification, so there is no derivative there.

Where the graph rises steeply, the derivative is large and positive. Where the graph is horizontal (top or bottom), the derivative is $0$. Where it falls, the derivative is negative. From the graph of $f$ you can therefore roughly sketch the graph of $f'$: over intervals where the function increases it lies above the $x$-axis, over intervals where it decreases it lies below.

## Drugače: Uporaba v stroki

**Kinetics in the laboratory.** For a first-order reaction $c(t) = c_0 e^{-kt}$. The rate of consumption of the reactant is $-\frac{dc}{dt} = k c_0 e^{-kt} = k\, c(t)$; this is the differential rate law. For $c_0 = 0.80\,\mathrm{mol/L}$ and $k = 0.046\,\mathrm{min^{-1}}$ the initial rate is $0.046 \cdot 0.80 \approx 0.037\,\mathrm{mol/(L\,min)}$, while after $10\,\mathrm{min}$ it is only about $0.023\,\mathrm{mol/(L\,min)}$. In the method of initial rates we use the concentrations measured in the first few minutes to calculate the difference quotient $\frac{\Delta c}{\Delta t}$ as an approximation of the derivative at $t = 0$; by comparing the initial rates at different $c_0$ we determine the order of the reaction.

**Potentiometric titration.** The titrator records the pH as a function of the added volume of titrant $V$. The equivalence point is the inflection point of the titration curve: there $\frac{d\,\mathrm{pH}}{dV}$ has a maximum and the second derivative a zero. The software determines it from the difference quotients $\frac{\Delta\mathrm{pH}}{\Delta V}$ of successive measurements (the first-derivative method).

**Bioprocesses.** If $X(t)$ is the biomass concentration in a fermenter, then $\mu = \frac{1}{X}\frac{dX}{dt}$ is the **specific growth rate**. For $X(t) = X_0 e^{rt}$ the rate $\mu = r$ is constant; this is how we recognise the exponential phase from measurements, and we use it to plan the feeding of nutrients.

**Electrochemistry and bond vibration.** Electric current is the derivative of charge with respect to time, $I = \frac{dQ}{dt}$, so by Faraday's law the rate of product formation in electrolysis is $\frac{dn}{dt} = \frac{I}{zF}$. In the harmonic model of bond vibration (IR spectroscopy) the displacement is $x(t) = A\sin(\omega t)$, by the chain rule the velocity is $v = A\omega\cos(\omega t)$ and the acceleration $a = -A\omega^2\sin(\omega t) = -\omega^2 x$.

**Thermodynamic tables.** The heat capacity at constant pressure is the derivative of enthalpy with respect to temperature, $C_p = \left(\frac{\partial H}{\partial T}\right)_p$; the temperature coefficient of volume expansion is $\frac{1}{V}\frac{dV}{dT}$. When you see such quantities in tables, they always express the rate of change of one quantity with respect to another.

**Propagation of measurement error.** We measure the radius of a sphere as $r = 2.00\,\mathrm{cm}$ with an error of $\Delta r = 0.02\,\mathrm{cm}$. The volume $V = \frac{4}{3}\pi r^3$ has the derivative $4\pi r^2$, so $\Delta V \approx 4\pi r^2 \Delta r = 4\pi \cdot 4 \cdot 0.02\,\mathrm{cm^3} \approx 1.0\,\mathrm{cm^3}$. The relative error of the volume is three times the relative error of the radius.

## Drugače: Korak za korakom s številkami

Let us calculate the difference quotients of the function $f(x) = x^2$ at the point $x_0 = 3$ for smaller and smaller $h$.

1. $f(3) = 9$.
2. $h = 0.1$: $\frac{3.1^2 - 9}{0.1} = \frac{9.61 - 9}{0.1} = 6.1$.
3. $h = 0.01$: $\frac{3.01^2 - 9}{0.01} = \frac{9.0601 - 9}{0.01} = 6.01$.
4. $h = 0.001$: $\frac{3.001^2 - 9}{0.001} = \frac{9.006001 - 9}{0.001} = 6.001$.
5. **Pattern.** The quotient is $6 + h$. In general: $\frac{(3 + h)^2 - 9}{h} = \frac{6h + h^2}{h} = 6 + h \to 6$.
6. **With the rule:** $f'(x) = 2x$, $f'(3) = 6$.

The same for the chain rule: let us differentiate $h(x) = \sqrt{1 + x^2}$ at $x = 1$.

1. The inner function $u = 1 + x^2$, $u' = 2x$; at $x = 1$ we have $u = 2$, $u' = 2$.
2. The outer function $\sqrt{u}$ has the derivative $\frac{1}{2\sqrt{u}}$; at $u = 2$ this is $\frac{1}{2\sqrt{2}} \approx 0.354$.
3. Product: $h'(1) = \frac{1}{2\sqrt{2}} \cdot 2 = \frac{1}{\sqrt{2}} \approx 0.707$.

## Drugače: Bolj natančno

**Rigorous proof of the chain rule.** Let $o(h)$ denote an expression for which $\frac{o(h)}{h} \to 0$ as $h \to 0$. Differentiability of $g$ at $x$ means $g(x + h) = g(x) + g'(x)h + o(h)$, and differentiability of $f$ at $u = g(x)$ means $f(u + k) = f(u) + f'(u)k + o(k)$. We substitute $k = g(x + h) - g(x) = g'(x)h + o(h)$ and get $f(g(x + h)) = f(g(x)) + f'(g(x))g'(x)h + o(h)$. A rigorous derivation with the auxiliary function $\varphi(k) = \frac{f(u + k) - f(u)}{k}$ for $k \neq 0$ and $\varphi(0) = f'(u)$ avoids division by zero when $g(x + h) = g(x)$.

**The derivative is not necessarily continuous.** The function $f(x) = x^2\sin\frac{1}{x}$ for $x \neq 0$ and $f(0) = 0$ is differentiable everywhere: at $0$ we have $\left|\frac{f(h)}{h}\right| = \left|h\sin\frac{1}{h}\right| \le |h| \to 0$, so $f'(0) = 0$. For $x \neq 0$, however, $f'(x) = 2x\sin\frac{1}{x} - \cos\frac{1}{x}$, which has no limit as $x \to 0$. So a differentiable function can have a discontinuous derivative.

**Differentiability by linear approximation.** Equivalently: $f$ is differentiable at $x_0$ if there is a number $A$ such that $f(x_0 + h) = f(x_0) + Ah + o(h)$, where $\frac{o(h)}{h} \to 0$. This form (the best linear approximation) generalises to functions of several variables.

## Preveri se

? What is the derivative of the function $f(x) = (x^3 + 2)^4$?
- $4(x^3 + 2)^3$
~ The derivative of the inner function, $3x^2$, is missing.
+ $12x^2(x^3 + 2)^3$
- $3x^2(x^3 + 2)^4$
~ On differentiation the exponent decreases to $3$, and the factor $4$ moves in front of the bracket.
> Chain rule: $4(x^3 + 2)^3 \cdot 3x^2 = 12x^2(x^3 + 2)^3$. The first answer forgets the derivative of the inner function.

? What is the gradient of the tangent to the graph of $f(x) = e^{2x}$ at the point $x_0 = 0$?
+ $2$
- $1$
~ This is the value $f(0) = e^0$, not the gradient.
- $e^2$
~ This is $f(1)$; substitute $x_0 = 0$ into the derivative $2e^{2x}$.
> $f'(x) = 2e^{2x}$, so $f'(0) = 2 \cdot 1 = 2$.

? Which function is continuous but not differentiable at $x = 0$?
+ $f(x) = |x|$
- $f(x) = x^2$
~ It is differentiable everywhere, $f'(0) = 0$.
- $f(x) = \sin x$
~ It is differentiable everywhere, $f'(0) = \cos 0 = 1$.
> For $|x|$ the left-hand and right-hand limits of the difference quotient are $-1$ and $1$, so the derivative at $0$ does not exist. The other two functions are differentiable everywhere.

? What is the derivative of the function $f(x) = \ln(x^2 + 1)$ at the point $x = 1$?
+ $1$
- $\frac{1}{2}$
~ The derivative of the inner function, $2x$, has been forgotten.
- $\ln 2$
~ This is the value $f(1)$, not the derivative.
> $f'(x) = \frac{2x}{x^2 + 1}$, so $f'(1) = \frac{2}{2} = 1$. You get the answer $\frac{1}{2}$ if you forget the derivative of the inner function, $2x$.

:::simboli
f | differentiable function | | |
f' | derivative of the function f | f'(x_0) = \lim_{h \to 0} \frac{f(x_0 + h) - f(x_0)}{h} | | gradient of the tangent at x₀
h' | derivative of the composite function h(x) = f(g(x)) | h'(x) = f'(g(x)) \cdot g'(x) | | chain rule
x_0 | point at which we differentiate (point of contact) | | |
h | increment of the independent variable | | | h → 0; in the chain rule h(x) = f(g(x))
x | independent variable | | |
g | second (inner) function | | | the inner function in the chain rule
y | ordinate of a point on the tangent or the normal | | |
u, v | differentiable functions in the product and quotient rules | | | in the quotient v ≠ 0
\alpha | angle between the tangent and the x-axis | \tan\alpha = f'(x_0) | |
:::
