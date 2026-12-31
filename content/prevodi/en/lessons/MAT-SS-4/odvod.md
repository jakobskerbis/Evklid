---
izvirnik: 5fce966c453d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Your classmate Matic is heating oil in a pan and looks at the thermometer every minute. For the first ten minutes the temperature fits this model well

$$T(t) = 20 + 20t - t^2$$

where $t$ is the time in minutes and $T$ is the temperature in $^\circ\mathrm{C}$. After $10$ minutes the oil is at $120\,^\circ\mathrm{C}$.

Matic claims: “The rate of heating at a single instant does not exist. In an instant no time passes and the temperature does not change, so the rate is $\frac{0}{0}$, and that is nonsense. Only the average rate makes sense: $\frac{120 - 20}{10} = 10$ degrees per minute. That is the rate at which the oil was heating up the whole time.”

Is he right? It matters to a cook: if the oil is heating up quickly at some instant, the garlic in the pan will burn in a flash. This lesson will settle Matic's claim. The tool we need is the **derivative**: the rate of change at an instant. Everything that follows rests on it: extrema, curve sketching and the integral.

## Razlaga

**1. Shorter and shorter time intervals.** Let us look at the instant $t = 4$, when the oil is at $T(4) = 84\,^\circ\mathrm{C}$. The average rate of heating from $4$ to $4 + h$ minutes is the change in temperature divided by the time:

$$\frac{T(4 + h) - T(4)}{h}$$

This fraction is called the **difference quotient**. Let us calculate it for shorter and shorter intervals $h$ ($h$ in minutes, $T$ in $^\circ$C, average rate in $^\circ$C/min):

| $h$ | $T(4 + h)$ | rate |
|---|---|---|
| $1$ | $95$ | $11$ |
| $0.1$ | $85.19$ | $11.9$ |
| $0.01$ | $84.1199$ | $11.99$ |

The average rates approach $12$. Algebra confirms this: $T(4 + h) - T(4) = 12h - h^2$, so the difference quotient is $12 - h$, and as $h \to 0$ its limit is $12$.

So Matic's “$\frac{0}{0}$” is the indeterminate form from the lesson on limits, not nonsense. The limit exists: at the instant $t = 4$ the oil is heating up at a rate of $12\,^\circ\mathrm{C/min}$, which is more than the average $10$.

**2. The derivative.** What we did with the oil we now do with any function $f$ at a point $a$:

$$f'(a) = \lim_{h \to 0} \frac{f(a + h) - f(a)}{h}$$

The number $f'(a)$ is the **derivative** of the function $f$ at the point $a$. If the limit exists, $f$ is **differentiable** at the point $a$.

On the graph, the difference quotient is the gradient of a **secant**, the line through the points $(a, f(a))$ and $(a + h, f(a + h))$. As $h \to 0$, the second point moves along the graph towards the first and the secant turns into the **tangent**. The derivative $f'(a)$ is the gradient of the tangent at the point $(a, f(a))$.

In the simulation below (“From secant to tangent”) choose $x^2$, place the point at $x = 1$ and decrease $h$ towards $0$. Watch which value the gradient of the secant approaches.

**3. Looking for a pattern.** For $f(x) = x^2$ we have $(a + h)^2 - a^2 = 2ah + h^2$. The difference quotient is $2a + h$ and its limit is $2a$. Similarly for $f(x) = x^3$: $(a + h)^3 - a^3 = 3a^2 h + 3a h^2 + h^3$; after dividing by $h$ the difference quotient is $3a^2 + 3ah + h^2$ and its limit is $3a^2$.

| $a$ | $f'(a)$ for $x^2$ | $f'(a)$ for $x^3$ |
|---|---|---|
| $1$ | $2$ | $3$ |
| $2$ | $4$ | $12$ |
| $3$ | $6$ | $27$ |

Do you see the pattern? The exponent “jumps” in front of the power, and the new power is one lower: $(x^2)' = 2x$, $(x^3)' = 3x^2$.

:::premisli
Use this pattern to predict the derivative of the function $f(x) = x^4$ at the point $a = 2$.
---
By the pattern $(x^4)' = 4x^3$, so $f'(2) = 4 \cdot 2^3 = 32$. The difference quotient gives you the same: $(2 + h)^4 - 16 = 32h + 24h^2 + 8h^3 + h^4$.
:::

The pattern holds in general and is called the **power rule**:

$$(x^n)' = n\,x^{n-1}$$

It also holds for negative exponents ($x \ne 0$) and rational exponents ($x > 0$), for example $\left(\frac{1}{x}\right)' = (x^{-1})' = -\frac{1}{x^2}$. Special cases: $x' = 1$, and the derivative of a constant is $0$, because the graph of a constant is a horizontal line.

**4. The derivative as a function.** For every $x$ we can calculate $f'(x)$. This gives us a new function $f'$, the **derivative of the function** $f$. The process is called **differentiation**.

**5. Constant and sum.** The rules for limits give:

$$(c \cdot f)' = c \cdot f' \qquad (f + g)' = f' + g'$$

A constant factor stays, and a sum is differentiated term by term. The oil: $T'(t) = 0 + 20 - 2t = 20 - 2t$. At $t = 4$ we get $20 - 8 = 12$, which agrees with the table.

Now we can answer Matic. At the start the oil heats up at a rate of $T'(0) = 20\,^\circ\mathrm{C/min}$, while at $t = 10$ we have $T'(10) = 0$ and the heating stops. The rate at an instant exists and changes all the time; $10\,^\circ\mathrm{C/min}$ is only the average.

**6. Product, quotient, composite function.** With a product the temptation is great: multiply the derivatives. Test this yourself.

:::premisli
We have $x^2 = x \cdot x$. What is $x' \cdot x'$? Is it equal to $(x^2)'$? What do you conclude?
---
$x' \cdot x' = 1 \cdot 1 = 1$, but the correct derivative is $(x^2)' = 2x$. So the derivative of a product is not the product of the derivatives. The rule below gives $1 \cdot x + x \cdot 1 = 2x$, which is right.
:::

The correct rules are:

$$(f \cdot g)' = f' \cdot g + f \cdot g'$$

$$\left(\frac{f}{g}\right)' = \frac{f' \cdot g - f \cdot g'}{g^2} \qquad (g(x) \ne 0)$$

In a **composite function** $f(g(x))$ we distinguish the outer function $f$ and the inner function $g$. We differentiate the outer one (leaving the inner one alone) and multiply by the derivative of the inner one:

$$\bigl(f(g(x))\bigr)' = f'(g(x)) \cdot g'(x)$$

**7. Derivatives of elementary functions.** We derive them from the definition and limits; for $\sin x$ we need $\lim\limits_{h \to 0} \frac{\sin h}{h} = 1$ from the lesson on limits.

| function | derivative |
|---|---|
| $x^n$ | $n\,x^{n-1}$ |
| $\sin x$ | $\cos x$ |
| $\cos x$ | $-\sin x$ |
| $e^x$ | $e^x$ |
| $\ln x$ | $\frac{1}{x}$ |

**8. The rules from the definition (Higher Level).** The rules in blocks 5 and 6 are not a convention: we derive them from the definition of the derivative. Let us show this for the sum and the product. Let $f$ and $g$ be differentiable at the point $a$.

*Sum.* The difference quotient of a sum splits into two:

$$\frac{(f + g)(a + h) - (f + g)(a)}{h} = \frac{f(a + h) - f(a)}{h} + \frac{g(a + h) - g(a)}{h}$$

As $h \to 0$, the first fraction tends to $f'(a)$ and the second to $g'(a)$, so $(f + g)'(a) = f'(a) + g'(a)$.

*Product.* In the numerator we add and subtract $f(a)\,g(a + h)$, then divide by $h$:

$$\frac{f(a + h)\,g(a + h) - f(a)\,g(a)}{h} = \frac{f(a + h) - f(a)}{h} \cdot g(a + h) + f(a) \cdot \frac{g(a + h) - g(a)}{h}$$

As $h \to 0$, the fractions tend to $f'(a)$ and $g'(a)$, while $g(a + h)$ tends to $g(a)$, because a differentiable function is continuous: $g(a + h) - g(a) = \frac{g(a + h) - g(a)}{h} \cdot h \to g'(a) \cdot 0 = 0$. We obtain $(f g)'(a) = f'(a)\,g(a) + f(a)\,g'(a)$. The constant factor rule is a special case: for $g = c$ we have $g' = 0$.

**9. New derivatives from the rules (Higher Level).** With the rules and the table in block 7 we derive new derivatives without limits.

- By the quotient rule with $u = 1$ and $v = x$: $\left(\frac{1}{x}\right)' = \frac{0 \cdot x - 1 \cdot 1}{x^2} = -\frac{1}{x^2}$. This agrees with the power rule for $n = -1$.
- Since $\tan x = \frac{\sin x}{\cos x}$, we have $(\tan x)' = \frac{\cos x \cdot \cos x - \sin x \cdot (-\sin x)}{\cos^2 x} = \frac{1}{\cos^2 x}$, because $\sin^2 x + \cos^2 x = 1$ (for $\cos x \ne 0$).
- Since $2 = e^{\ln 2}$, we have $2^x = e^{x \ln 2}$. By the chain rule for composite functions $(2^x)' = e^{x \ln 2} \cdot \ln 2 = 2^x \ln 2$. The same holds for every base $a > 0$: $(a^x)' = a^x \ln a$.

## Rešeni primeri

### Example 1: derivative from the definition

Calculate the derivative of the function $f(x) = x^2 + 3x$ at the point $a = 1$ from the definition. Check the result with the rules.

**Podatki:** $f(x) = x^2 + 3x$, $a = 1$
**Iščemo:** $f'(1)$

:::formula
$f'(a) = \lim\limits_{h \to 0} \dfrac{f(a + h) - f(a)}{h}$
:::

**Rešitev:**

1. $f(1) = 1 + 3 = 4$.
2. $f(1 + h) = (1 + h)^2 + 3(1 + h) = 4 + 5h + h^2$, after squaring the binomial and collecting terms.
3. Difference quotient: $\dfrac{4 + 5h + h^2 - 4}{h} = \dfrac{5h + h^2}{h} = 5 + h$ (we cancel $h$, because $h \ne 0$).
4. Limit as $h \to 0$: $5$.
5. Check with the rules: $f'(x) = 2x + 3$; at $x = 1$ this is $2 + 3 = 5$.
6. Answer: $f'(1) = 5$; the tangent to the graph at the point $(1, 4)$ has gradient $5$.

### Example 2: the quotient rule

Differentiate $f(x) = \dfrac{2x + 1}{x - 3}$ and calculate $f'(4)$.

**Podatki:** $f(x) = \dfrac{2x + 1}{x - 3}$, point $x = 4$
**Iščemo:** $f'(x)$ and $f'(4)$

:::formula
$\left(\dfrac{u}{v}\right)' = \dfrac{u' \cdot v - u \cdot v'}{v^2}$ with $u = 2x + 1$ and $v = x - 3$
:::

**Rešitev:**

1. Derivatives of the parts: $u' = 2$, $v' = 1$.
2. Numerator: $2(x - 3) - (2x + 1) \cdot 1 = 2x - 6 - 2x - 1 = -7$.
3. So $f'(x) = \dfrac{-7}{(x - 3)^2}$.
4. At $x = 4$: $f'(4) = \dfrac{-7}{1^2} = -7$.
5. Answer: $f'(x) = -\dfrac{7}{(x - 3)^2}$ and $f'(4) = -7$. Since the derivative is negative everywhere, the function is decreasing on each part of its domain.

### Example 3: a baking tray cools down

You take a baking tray out of the oven. Its temperature during the first $10$ minutes is $T(t) = 180 - 30t + 1.5t^2$ ($t$ in minutes, $T$ in $^\circ\mathrm{C}$). How fast is the tray cooling right after you take it out? At what instant is it cooling at a rate of $12\,^\circ\mathrm{C}$ per minute, and what is its temperature then?

**Podatki:** $T(t) = 180 - 30t + 1.5t^2$, $0 \le t \le 10\,\mathrm{min}$, rate of cooling $12\,^\circ\mathrm{C/min}$
**Iščemo:** $T'(0)$, the instant $t$ when $T'(t) = -12\,^\circ\mathrm{C/min}$, and $T(t)$ at that instant

:::formula
$T'(t)$ using the power rule and the sum rule; cooling means $T'(t) < 0$.
:::

**Rešitev:**

1. We differentiate term by term: $T'(t) = -30 + 3t$.
2. At the start: $T'(0) = -30$. The minus sign means that the temperature is falling.
3. Cooling at a rate of $12\,^\circ\mathrm{C/min}$ means $T'(t) = -12$: $-30 + 3t = -12$, so $3t = 18$ and $t = 6$.
4. Temperature at that time: $T(6) = 180 - 180 + 54 = 54$.
5. Answer: right after you take it out of the oven, the tray is cooling at a rate of $30\,^\circ\mathrm{C/min}$. After $6$ minutes it is cooling at a rate of $12\,^\circ\mathrm{C/min}$ and its temperature is $54\,^\circ\mathrm{C}$.

### Example 4 (Higher Level): the derivative of the cotangent

From the derivatives of the functions $\sin x$ and $\cos x$ derive the derivative of the function $\cot x$. Then calculate the gradient of the tangent to the graph of the function $\cot x$ at the point with x-coordinate $\frac{\pi}{4}$.

**Podatki:** $\cot x = \dfrac{\cos x}{\sin x}$, $(\sin x)' = \cos x$, $(\cos x)' = -\sin x$, x-coordinate $x_0 = \frac{\pi}{4}$
**Iščemo:** $(\cot x)'$ and the gradient $k$ of the tangent at $x_0$

:::formula
$\left(\dfrac{u}{v}\right)' = \dfrac{u' \cdot v - u \cdot v'}{v^2}$ with $u = \cos x$ and $v = \sin x$; $\sin^2 x + \cos^2 x = 1$
:::

**Rešitev:**

1. Derivatives of the parts: $u' = -\sin x$, $v' = \cos x$.
2. Quotient rule: $(\cot x)' = \dfrac{-\sin x \cdot \sin x - \cos x \cdot \cos x}{\sin^2 x} = -\dfrac{\sin^2 x + \cos^2 x}{\sin^2 x}$.
3. The numerator is $-1$, so $(\cot x)' = -\dfrac{1}{\sin^2 x}$ (for $\sin x \ne 0$).
4. At $x_0 = \frac{\pi}{4}$ we have $\sin\frac{\pi}{4} = \frac{\sqrt{2}}{2}$ and $\sin^2\frac{\pi}{4} = \frac{1}{2}$, so $k = -\dfrac{1}{1/2} = -2$.
5. Answer: $(\cot x)' = -\dfrac{1}{\sin^2 x}$; the tangent at the point with x-coordinate $\frac{\pi}{4}$ has gradient $-2$.

### Example 5: the last step is yours

Calculate $f'(1)$ for $f(x) = (x^2 + 1)^3$.

**Podatki:** $f(x) = (x^2 + 1)^3$, point $x = 1$
**Iščemo:** $f'(1)$

:::formula
$\bigl(f(g(x))\bigr)' = f'(g(x)) \cdot g'(x)$: the outer function is the third power, the inner function is $x^2 + 1$.
:::

**Rešitev:**

1. Derivative of the outer function (we leave the inner one): $3(x^2 + 1)^2$.
2. Derivative of the inner function: $(x^2 + 1)' = 2x$.
3. Multiply the two parts, and only then substitute $x = 1$. Predict the result and compare it:

:::premisli
What is $f'(1)$?
---
$f'(x) = 3(x^2 + 1)^2 \cdot 2x = 6x(x^2 + 1)^2$. At $x = 1$: $6 \cdot 1 \cdot 2^2 = 24$.
:::

## Pogoste napake

- **The derivative of a product as the product of derivatives.** Anyone who writes $(x^2 \sin x)' = 2x \cos x$ has differentiated each factor separately. This fails already for $x \cdot x$ ($1 \ne 2x$). The correct answer is $2x \sin x + x^2 \cos x$.
- **Wrong order in the quotient rule.** The numerator is $u' v - u v'$; the reverse order gives the opposite sign. The square $v^2$ in the denominator also tends to disappear. It helps to say the rule in words: “derivative of the top times the bottom minus the top times the derivative of the bottom, divided by the bottom squared”.
- **Forgetting the inner derivative.** $\bigl((x^2 + 1)^3\bigr)' = 3(x^2 + 1)^2$ is incomplete: the factor $2x$ is missing. With a composite function always ask yourself what is “inside”.
- **Substituting first and then differentiating.** For $f(x) = x^2$ we have $f(2) = 4$ and $(4)' = 0$, but $f'(2) = 4$. First differentiate the function, and only then substitute the point. For the same reason $(x^2 + 7)' = 2x$, not $2x + 7$: a constant has derivative $0$.
- **The average rate instead of the derivative.** $\frac{120 - 20}{10}$ is the average over $10$ minutes, not the rate at an instant. The rate at an instant is $T'(t)$.

## Povzetek

**The derivative at a point** is the limit of difference quotients:

$$f'(a) = \lim\limits_{h \to 0} \frac{f(a + h) - f(a)}{h}$$

- **Meaning:** the rate of change at an instant; the gradient of the tangent to the graph.

| $f(x)$ | $f'(x)$ |
|:-:|:-:|
| constant | $0$ |
| $x^n$ | $n x^{n-1}$ |
| $\sin x$ | $\cos x$ |
| $\cos x$ | $-\sin x$ |
| $e^x$ | $e^x$ |
| $\ln x$ | $\frac{1}{x}$ |

**Rules:**

$$(c f)' = c f', \quad (f + g)' = f' + g'$$

$$(f g)' = f' g + f g'$$

$$\left(\frac{f}{g}\right)' = \frac{f' g - f g'}{g^2}, \quad g(x) \ne 0$$

$$\bigl(f(g(x))\bigr)' = f'(g(x)) \cdot g'(x)$$

- Differentiate first, then substitute the point.
- $f' > 0$ on an interval: the function is increasing there; $f' < 0$: it is decreasing.

**Higher Level:**

- We derive the rules from the definition; for the product we add and subtract $f(a)\,g(a + h)$ in the numerator.
- The rules give us new derivatives:

$$(\tan x)' = \frac{1}{\cos^2 x}$$

$$(\cot x)' = -\frac{1}{\sin^2 x}$$

$$(2^x)' = 2^x \ln 2$$

## Ponovitev

**Formule**
- $f'(a) = \lim\limits_{h \to 0} \frac{f(a + h) - f(a)}{h}$ (learn by heart)
- $(x^n)' = n x^{n-1}$, $(\sin x)' = \cos x$, $(\cos x)' = -\sin x$ (learn by heart)
- $(e^x)' = e^x$, $(\ln x)' = \frac{1}{x}$ (learn by heart)
- $(f g)' = f' g + f g'$ (learn by heart)
- $\left(\frac{f}{g}\right)' = \frac{f' g - f g'}{g^2}$, $g(x) \ne 0$ (learn by heart)
- $\bigl(f(g(x))\bigr)' = f'(g(x)) \cdot g'(x)$ (learn by heart)

**Postopek**
1. Recognise the form: sum, product, quotient or composite function.
2. Use the appropriate rule; a constant has derivative $0$.
3. With a composite function also multiply by the inner derivative.
4. Only then substitute the point: $f'(a)$ is the gradient of the tangent.
5. The sign of $f'$ on an interval tells you whether the function is increasing there ($f' > 0$) or decreasing ($f' < 0$).

**Pazi na**
- Product: $(x^2 \sin x)' = 2x \sin x + x^2 \cos x$, not $2x \cos x$.
- Quotient: $f' g - f g'$ in the numerator in this order, $g^2$ underneath.
- Do not forget the inner derivative: $\bigl((x^2 + 1)^3\bigr)' = 3(x^2 + 1)^2 \cdot 2x$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Differentiate the function $f(x) = x^2 e^{2x}$ and find all $x$ for which $f'(x) = 0$.

**Rešitev:**

1. By the product rule: $f'(x) = (x^2)' \cdot e^{2x} + x^2 \cdot (e^{2x})'$.
2. By the chain rule $(e^{2x})' = e^{2x} \cdot 2$, so $f'(x) = 2x\,e^{2x} + 2x^2 e^{2x} = 2x(x + 1)\,e^{2x}$.
3. Since $e^{2x} > 0$ for every $x$, $f'(x) = 0$ exactly when $2x(x + 1) = 0$.
4. Answer: $f'(x) = 2x(x + 1)\,e^{2x}$; the derivative equals $0$ at $x = 0$ and at $x = -1$.

**Točkovanje:** 1 mark for using the product rule, 1 mark for the correct derivative $(e^{2x})' = 2e^{2x}$, 1 mark for both solutions $x = 0$ and $x = -1$.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The function $f(x) = \dfrac{4}{x}$ is given.

a) Calculate the difference quotient of the function $f$ on the interval $[1, 4]$ and explain what this number means on the graph of the function. (2 marks)
b) Calculate $f'(2)$ from the definition of the derivative. (3 marks)
c) Write the equation of the tangent to the graph of the function $f$ at the point with x-coordinate $2$. What is the relative position of this tangent and the secant through the points of the graph with x-coordinates $1$ and $4$? Justify your answer. (2 marks)

**Rešitev:**

1. a) $f(1) = 4$ and $f(4) = 1$, so the difference quotient is $\dfrac{f(4) - f(1)}{4 - 1} = \dfrac{1 - 4}{3} = -1$.
2. a) This is the gradient of the secant through the points $(1, 4)$ and $(4, 1)$ of the graph, that is, the average rate of change of the function on the interval $[1, 4]$.
3. b) $\dfrac{f(2 + h) - f(2)}{h} = \dfrac{\frac{4}{2 + h} - 2}{h} = \dfrac{4 - 4 - 2h}{h(2 + h)} = \dfrac{-2}{2 + h}$ (we cancel $h$; $h \ne 0$ and $h \ne -2$).
4. b) $f'(2) = \lim\limits_{h \to 0} \dfrac{-2}{2 + h} = -1$.
5. c) $f(2) = 2$, so the tangent is $y = 2 - 1 \cdot (x - 2) = -x + 4$.
6. c) The secant from a) is $y = 4 - (x - 1) = -x + 5$. The two lines have the same gradient $-1$, so they are parallel.
7. Answer: the difference quotient is $-1$ (the gradient of the secant), $f'(2) = -1$, the tangent $y = -x + 4$ is parallel to the secant $y = -x + 5$.

**Točkovanje:** a) 1 mark for the value $-1$, 1 mark for the meaning (the gradient of the secant through the points $(1, 4)$ and $(4, 1)$); b) 1 mark for writing the difference quotient, 1 mark for simplifying it to $\frac{-2}{2 + h}$, 1 mark for the limit $-1$; c) 1 mark for the equation of the tangent, 1 mark for finding that the lines are parallel (equal gradients).

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

a) Use the definition of the derivative to show that for $x > 0$ we have $(\sqrt{x})' = \dfrac{1}{2\sqrt{x}}$. (3 marks)
b) From the derivatives of the functions $\sin x$ and $\cos x$ derive that for $\cos x \ne -1$ we have $\left(\dfrac{\sin x}{1 + \cos x}\right)' = \dfrac{1}{1 + \cos x}$. (3 marks)
c) Calculate $f'(4)$ for the function $f(x) = \sqrt{x^2 + 9}$. (2 marks)
d) Find all points on the graph of the function $g(x) = \tan x$, $-\frac{\pi}{2} < x < \frac{\pi}{2}$, at which the tangent has gradient $4$. (2 marks)

**Rešitev:**

1. a) The difference quotient is $\dfrac{\sqrt{x + h} - \sqrt{x}}{h}$ ($h \ne 0$, $x + h \ge 0$). We multiply top and bottom by $\sqrt{x + h} + \sqrt{x}$: $\dfrac{(x + h) - x}{h\,(\sqrt{x + h} + \sqrt{x})} = \dfrac{1}{\sqrt{x + h} + \sqrt{x}}$.
2. a) As $h \to 0$, $\sqrt{x + h} \to \sqrt{x}$, so the limit equals $\dfrac{1}{2\sqrt{x}}$. Hence $(\sqrt{x})' = \dfrac{1}{2\sqrt{x}}$.
3. b) We use the quotient rule $\left(\dfrac{u}{v}\right)' = \dfrac{u'v - uv'}{v^2}$ with $u = \sin x$ and $v = 1 + \cos x$, where $u' = \cos x$ and $v' = -\sin x$. The denominator is $(1 + \cos x)^2$ and the numerator is $(1 + \cos x)\cos x + \sin^2 x = \cos x + \cos^2 x + \sin^2 x$.
4. b) Since $\sin^2 x + \cos^2 x = 1$, the numerator equals $1 + \cos x$. We cancel: $\dfrac{1 + \cos x}{(1 + \cos x)^2} = \dfrac{1}{1 + \cos x}$ (for $\cos x \ne -1$).
5. c) A composite function with inner function $x^2 + 9$: $f'(x) = \dfrac{1}{2\sqrt{x^2 + 9}} \cdot 2x = \dfrac{x}{\sqrt{x^2 + 9}}$.
6. c) $f'(4) = \dfrac{4}{\sqrt{16 + 9}} = \dfrac{4}{5}$.
7. d) Since $(\tan x)' = \dfrac{1}{\cos^2 x}$, the condition $\dfrac{1}{\cos^2 x} = 4$ gives $\cos^2 x = \dfrac{1}{4}$. On the interval $\left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$ we have $\cos x > 0$, so $\cos x = \dfrac{1}{2}$ and $x = \pm\dfrac{\pi}{3}$.
8. d) $\tan\dfrac{\pi}{3} = \sqrt{3}$ and $\tan\left(-\dfrac{\pi}{3}\right) = -\sqrt{3}$.
9. Answer: $(\sqrt{x})' = \frac{1}{2\sqrt{x}}$, $\left(\frac{\sin x}{1 + \cos x}\right)' = \frac{1}{1 + \cos x}$, $f'(4) = \frac{4}{5}$; the required points are $\left(\frac{\pi}{3}, \sqrt{3}\right)$ and $\left(-\frac{\pi}{3}, -\sqrt{3}\right)$.

**Točkovanje:** a) 1 mark for writing the difference quotient, 1 mark for multiplying top and bottom and cancelling, 1 mark for the limit; b) 1 mark for the quotient rule, 1 mark for the correct derivatives of sine and cosine in the numerator, 1 mark for simplifying with $\sin^2 x + \cos^2 x = 1$ and cancelling; c) 1 mark for $f'(x)$, 1 mark for $f'(4) = \frac{4}{5}$; d) 1 mark for $x = \pm\frac{\pi}{3}$, 1 mark for both points with their y-coordinates.

### Oral question 1

:::premisli
How is the derivative of a function $f$ at a point $a$ defined, and what does it mean on the graph of the function?
---
The derivative of a function $f$ at a point $a$ is the limit of the difference quotient: $f'(a) = \lim\limits_{h \to 0} \frac{f(a + h) - f(a)}{h}$, if this limit exists. The difference quotient is the gradient of the secant through the points $(a, f(a))$ and $(a + h, f(a + h))$ of the graph. As $h$ tends to $0$, the secant turns into the tangent, so $f'(a)$ is the gradient of the tangent to the graph at the point $(a, f(a))$. The derivative also tells us how fast the function is changing at the point $a$.
:::

### Oral question 2

:::premisli
State the rule for the derivative of a composite function and apply it to the function $\sin(x^2)$.
---
In a composite function $f(g(x))$, $f$ is the outer function and $g$ is the inner function. If $g$ is differentiable at $x$ and $f$ is differentiable at $g(x)$, then $\bigl(f(g(x))\bigr)' = f'(g(x)) \cdot g'(x)$: we differentiate the outer function, leaving the inner one unchanged, and multiply by the derivative of the inner function. For $\sin(x^2)$ the outer function is sine and the inner function is $x^2$. So $\bigl(\sin(x^2)\bigr)' = \cos(x^2) \cdot 2x$.
:::

### Oral question 3

:::premisli
(Higher Level) Use the definition of the derivative to derive the rule for the derivative of the sum of two functions that are differentiable at the point $a$.
---
The difference quotient of the sum is $\frac{(f + g)(a + h) - (f + g)(a)}{h}$. The terms can be rearranged into the sum $\frac{f(a + h) - f(a)}{h} + \frac{g(a + h) - g(a)}{h}$. Since $f$ and $g$ are differentiable at $a$, as $h \to 0$ the fractions have limits $f'(a)$ and $g'(a)$. The limit of a sum is the sum of the limits, so $(f + g)'(a) = f'(a) + g'(a)$.
:::

## Drugače: Korak za korakom s številkami

You can “catch” the derivative of the function $f(x) = x^3$ at the point $a = 2$ with a calculator.

1. Calculate $f(2) = 8$.
2. Choose $h = 0.1$: $f(2.1) = 9.261$, the difference quotient is $\dfrac{9.261 - 8}{0.1} = 12.61$.
3. Choose $h = 0.01$: $f(2.01) = 8.120601$, the quotient is $12.0601$.
4. Choose $h = 0.001$: the quotient is $12.006001$.
5. Watch the digits: $12$ stays before the decimal point, and after it there are more and more zeros.
6. Conclusion: $f'(2) = 12$. The rule gives the same: $3 \cdot 2^2 = 12$.

In this way you can check every derivative you calculate with the rules: if the quotient for small $h$ does not approach your result, you have made a mistake somewhere.

## Drugače: Kot zgodba

Mojca the cook is teaching her apprentice to fry doughnuts. “How fast is the oil heating up?” she asks him. The apprentice looks at the thermometer now and again in ten minutes: “Ten degrees per minute.”

“That is the average,” says Mojca. “I have to put the doughnuts into the oil exactly when the heating settles down. How fast is it heating up *now*?”

The apprentice measures every minute, then every ten seconds, then every second. The numbers change a little each time, but less and less. “The shorter the interval, the more they settle,” he notices.

“Right,” smiles Mojca. “The number they settle towards is called the rate at an instant. Mathematicians call it the derivative. You must not shrink the interval to zero, because you would be dividing by zero. But you can keep shrinking it for ever and see where that leads. That is the limit.”

A few minutes later the apprentice shows her the thermometer: “Now it is hardly heating up any more.” The derivative of the temperature is close to zero, and the doughnuts go into the oil.

## Preveri se

? Which statement about the derivative $f'(a)$ is correct?
- $f'(a)$ is the value of the function at the point $a$.
~ That is $f(a)$. The derivative tells you how fast the value is changing, not how large it is.
+ $f'(a)$ is the gradient of the tangent to the graph at the point $(a, f(a))$.
- $f'(a)$ is the difference quotient $\dfrac{f(a + 1) - f(a)}{1}$.
~ That is the average rate over the interval $h = 1$. The derivative is the limit of such quotients as $h \to 0$.
> The derivative is the limit of the gradients of secants as $h \to 0$, that is, the gradient of the tangent.

? (no calculator) What is $f'(1)$ for $f(x) = 4x^3 - 2x + 7$?
= 10 | 0
~ 9 | That is $f(1) = 4 - 2 + 7$. The value of the function is not the derivative.
~ 17 | The constant $7$ has been left in. Its derivative is $0$.
~ 0 | You get this if you first substitute $x = 1$ and then differentiate a number. Differentiate first, then substitute.
> $f'(x) = 12x^2 - 2$, so $f'(1) = 12 - 2 = 10$.

? Ana wrote: $(x^2 \sin x)' = 2x \cos x$. Where is the mistake?
- The derivative of $\sin x$ is $-\cos x$, not $\cos x$.
~ The minus appears in the derivative of the cosine: $(\cos x)' = -\sin x$. The derivative of the sine is $\cos x$.
+ She multiplied the derivatives of the factors; by the product rule the correct answer is $2x \sin x + x^2 \cos x$.
- There is no mistake, the derivatives of $x^2$ and $\sin x$ are correct.
~ The two derivatives are indeed correct, but the derivative of a product is not the product of the derivatives (check with $x \cdot x$).
> $(f g)' = f' g + f g'$ with $f = x^2$ and $g = \sin x$ gives $2x \sin x + x^2 \cos x$.

? Compare $f(x) = x^2$ and $g(x) = x^3$ at $x = 0.5$. Which function is increasing faster there?
- $g$, because a cubic function always increases faster.
~ That is true only for larger $x$. For small $x$, $x^3$ is flatter.
- $g$, because $g'(0.5) = 3 \cdot 0.5 = 1.5$.
~ In the power rule the power decreases by one, it does not disappear: $g'(x) = 3x^2$.
+ $f$, because $f'(0.5) = 1$ and $g'(0.5) = 0.75$.
> $f'(x) = 2x$ gives $1$, $g'(x) = 3x^2$ gives $3 \cdot 0.25 = 0.75$. A larger derivative means faster growth.

? Milk in a pot is heating up according to the model $T(t) = 10 + 12t - 0.5t^2$ ($t$ in minutes, $T$ in $^\circ\mathrm{C}$). How fast is it heating up at $t = 4$?
- $50\,^\circ\mathrm{C/min}$
~ That is the temperature $T(4) = 50\,^\circ\mathrm{C}$, not the rate.
- $10\,^\circ\mathrm{C/min}$
~ That is the average rate from $0$ to $4$ minutes: $\frac{50 - 10}{4}$. At the instant it is different.
+ $8\,^\circ\mathrm{C/min}$
> $T'(t) = 12 - t$, so $T'(4) = 8\,^\circ\mathrm{C/min}$.

? (Higher Level) When deriving the product rule from the definition, the expression $\dfrac{f(a + h) - f(a)}{h} \cdot g(a + h)$ appears in the limit $h \to 0$. Why does this expression tend to $f'(a)\,g(a)$?
+ Because $g$ is differentiable at $a$ and therefore also continuous: $g(a + h) \to g(a)$.
- Because we substitute $h = 0$.
~ With $h = 0$ we would be dividing by zero in the fraction. We are talking about the limit as $h$ tends to $0$, where $h \ne 0$.
- Because $g(a + h) = g(a)$ for every $h$.
~ That would be true only for a constant function. In general the two values differ; the difference tends to $0$ only in the limit.
- Because the derivative of a product is the product of the derivatives.
~ That is not true: already for $x \cdot x$ you get $1 \cdot 1 = 1$, but the correct derivative is $2x$.
> The first factor tends to $f'(a)$. A differentiable function is continuous, so $g(a + h)$ tends to $g(a)$. The limit of a product is the product of the limits.

? (Higher Level) (no calculator) From the derivative of the function $\cos x$, use the quotient rule to derive the derivative of the function $f(x) = \dfrac{1}{\cos x}$. What is $f'\!\left(\frac{\pi}{6}\right)$? Round to two decimal places.
= 0.67 | 0.01
~ -0.67 | The derivative of the cosine is $-\sin x$, so the numerator is $0 \cdot \cos x - 1 \cdot (-\sin x) = \sin x$, without a minus.
~ 0.58 | That is $\frac{\sin x}{\cos x}$. The denominator is $\cos^2 x$, the square of the denominator.
~ -2 | You calculated $\frac{1}{(\cos x)'} = -\frac{1}{\sin x}$. The derivative of a fraction is not a fraction with the derivative of the denominator: use $\frac{u' v - u v'}{v^2}$.
> $f'(x) = \dfrac{0 \cdot \cos x - 1 \cdot (-\sin x)}{\cos^2 x} = \dfrac{\sin x}{\cos^2 x}$. At $x = \frac{\pi}{6}$: $\dfrac{1/2}{3/4} = \dfrac{2}{3} \approx 0.67$.

:::simboli
T | temperature |  | °C | in the explanation the oil: $T(t) = 20 + 20t - t^2$; in Example 3 the baking tray, in the quiz the milk
t | time |  | min |
f | function |  |  |
a | point at which we differentiate |  |  |
h | length of the interval (increment) |  |  | tends to $0$
f' | derivative of the function $f$ | f'(a) = \lim_{h \to 0} \dfrac{f(a+h) - f(a)}{h} |  |
x | independent variable |  |  |
n | exponent of the power |  |  |
c | constant |  |  |
g | second (in a composite function the inner) function |  |  |
u | numerator of the fraction |  |  |
v | denominator of the fraction |  |  |
k | gradient of the tangent | k = f'(x_0) |  |
x_0 | x-coordinate of the point of tangency |  |  |
:::

<<RACUN
odvod: x^2*exp(2*x) | x | 2*x*(x+1)*exp(2*x)
resi: 2*x*(x+1)=0 | x | -1, 0
vrednost: (4/4-4/1)/(4-1) | -1
enako: (4/(2+h)-2)/h | -2/(2+h)
limita: (4/(2+h)-2)/h | h | 0 | -1
odvod: 4/x | x | -4/x^2
enako: 2-(x-2) | -x+4
enako: 4-(x-1) | -x+5
limita: (sqrt(4+h)-sqrt(4))/h | h | 0 | 1/4
enako: ((4+h)-4)/(h*(sqrt(4+h)+2)) | 1/(sqrt(4+h)+2)
odvod: tan(x) | x | 1/cos(x)^2
odvod: sin(x)/(1+cos(x)) | x | 1/(1+cos(x))
enako: cos(x)*(1+cos(x))+sin(x)^2 | 1+cos(x)
odvod: sqrt(x^2+9) | x | x/sqrt(x^2+9)
vrednost: 4/sqrt(4^2+9) | 4/5
vrednost: 1/cos(pi/3)^2 | 4
vrednost: tan(pi/3) | sqrt(3)
odvod: 1/x | x | -1/x^2
odvod: 2^x | x | 2^x*log(2)
odvod: cot(x) | x | -1/sin(x)^2
vrednost: -1/sin(pi/4)^2 | -2
odvod: 1/cos(x) | x | sin(x)/cos(x)^2
vrednost: sin(pi/6)/cos(pi/6)^2 | 2/3
>>
