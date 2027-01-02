---
izvirnik: 18e44b736183
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Tjaša is a nurse in intensive care. For two hours she gives a patient a drug through an infusion pump, then she stops the pump. The monitor draws the concentration of the drug in the blood, and below the graph it shows how fast the concentration is changing. For two hours it rises steadily, then it starts to fall. But exactly at the moment the pump stops, the monitor shows “undefined” instead of a number.

Is the program broken? Tjaša has to know whether she can trust the reading. The answer is hidden in the shape of the graph: at that moment the graph has a sharp corner. Once you understand this, you will be able to recognise by looking at a graph where the derivative does not exist. At the Higher Level you will also learn why every differentiable function is continuous, and you will differentiate curves such as the circle and the ellipse, which are not graphs of a single function.

## Razlaga

**1. A look through a magnifying glass.** Place a magnifying glass over the graph of the function $f(x) = x^2$ at the point $(1, 1)$ and keep zooming in. In the glass the curve gets straighter and straighter, and in the end it looks like a straight line, the tangent with gradient $f'(1) = 2$.

Now do the same with the graph $f(x) = |x|$ at the origin. No matter how much you zoom in, you always see the same letter V. The left arm has the gradient $-1$, the right one $+1$. There is no single line that would fit the graph.

:::risba graf
opis: The graph of the absolute value of x on the interval from −3 to 3, in the shape of the letter V with a corner at the origin. The left arm passes through the point (−2, 2) and has gradient −1, the right arm passes through (2, 2) and has gradient +1. The two arms are at the same time also secants from the origin.
x: -3 .. 3 | 1
y: -1 .. 3 | 1
enako: da
f: abs(x) | modra debelo
točka: 0; 0 | corner | pod
točka: -2; 2 | gradient −1 | desno
točka: 2; 2 | gradient +1 | levo
:::

The table of difference quotients $\frac{f(0 + h) - f(0)}{h} = \frac{|h|}{h}$ tells us the same:

| $h$ | $\frac{\lvert h \rvert}{h}$ |
|---|---|
| $-0.1$ | $-1$ |
| $-0.01$ | $-1$ |
| $0.01$ | $1$ |
| $0.1$ | $1$ |

From the left the limit is $-1$, from the right $1$. Since they differ, the limit does not exist and $f'(0)$ does not exist.

A function is **differentiable** at the point $a$ if it has a derivative there, that is, if the difference quotient has a limit as $h \to 0$ (the same from the left and from the right).

In the simulation below choose $x^2$, set $x_0 = 1$ and reduce $h$. Notice how the secant fits the tangent more and more closely. For $|x|$ at the origin the secants from the left would settle on one arm, and those from the right on the other.

**2. Four signs on a graph.** You can recognise the points where a function is not differentiable by the shape of the graph.

- **Corner**, for example $\lvert x \rvert$ at $0$. Tangent: two different arms.
- **Cusp**, for example $\sqrt[3]{x^2}$ at $0$. Tangent: the two arms meet vertically.
- **Vertical tangent**, for example $\sqrt[3]{x}$ at $0$. Tangent: a vertical line.
- **Discontinuity**, for example a jump, a hole, a pole. Tangent: there is none.

At a cusp and at a vertical tangent the graph is as steep as a wall at that point. Check for yourself what this means for the difference quotient.

:::risba graf
opis: Two graphs. On the left is y = the cube root of (x + 2)², which has a cusp at x = −2: the two arms meet vertically at the point (−2, 0), and the shape resembles a bird with outstretched wings. On the right is y = the cube root of (x − 2), which has a vertical tangent at the point (2, 0), drawn as a dashed line.
x: -4 .. 4 | 1
y: -2 .. 2 | 1
f: cbrt((x + 2)^2) | modra | -4 .. 0
f: cbrt(x - 2) | oranžna | 0 .. 4
črta: 2; -2 -> 2; 2 | črtkano siva
točka: -2; 0 | cusp | pod
točka: 2; 0 | vertical tangent | desno
:::

:::premisli
For $f(x) = \sqrt[3]{x}$ the difference quotient at $0$ is equal to $\frac{\sqrt[3]{h}}{h}$. Predict what happens to it as $h$ gets smaller and smaller, then check at $h = 0.001$.
---
It grows beyond all bounds. At $h = 0.001$ we have $\sqrt[3]{0.001} = 0.1$ and the quotient $\frac{0.1}{0.001} = 100$, at $h = 0.000001$ already $10\,000$. The secants are more and more vertical, and there is no finite derivative.
:::

**3. A differentiable function is continuous (Higher Level).** If $f$ is differentiable at the point $a$, it is also continuous there. We write the difference of the values as a product:

$$f(a + h) - f(a) = \frac{f(a + h) - f(a)}{h} \cdot h$$

As $h \to 0$, the first factor approaches $f'(a)$ and the second $0$. The product approaches $f'(a) \cdot 0 = 0$, so $f(a + h) \to f(a)$. This is exactly continuity.

(Higher Level) The converse is not true: $|x|$ is continuous at $0$ but not differentiable. But an equivalent form of the theorem does hold: where a function is discontinuous, it is not differentiable. So every jump, hole or pole is also a point where the function is not differentiable.

(Higher Level) The theorem holds at each point separately, so it also holds on an interval: a function that is differentiable at every point of an interval is continuous on that interval. For example, $x^3 - 2x$ is differentiable on $\mathbb{R}$, so it is continuous on $\mathbb{R}$. A function that is continuous on an interval, however, is not necessarily differentiable on it: $|x|$ is continuous on $(-1, 1)$, but differentiable only on $(-1, 0)$ and $(0, 1)$. For a function with several rules you therefore first check continuity at the joining points. Where it is not continuous, it is not differentiable either. Where it is continuous, you also compare the gradients from the left and from the right, as in Example 1.

**4. The derivative of an implicitly defined function (Higher Level).** Let us draw the circle $x^2 + y^2 = 25$ and the point $T(3, 4)$ on it.

:::risba graf
opis: A circle with its centre at the origin and radius 5. The point T(3, 4) lies on it. The radius from the origin to T is drawn as a dashed line; the tangent through T, which slopes downwards and is perpendicular to the radius, is drawn in orange.
x: -6 .. 7 | 1
y: -6 .. 7 | 1
enako: da
f: sqrt(25 - x^2) | modra
f: -sqrt(25 - x^2) | modra
f: -3/4*x + 25/4 | oranžna | 0,5 .. 7
črta: 0; 0 -> 3; 4 | črtkano siva
točka: 3; 4 | T(3, 4) | desno
:::

A circle is not the graph of a single function: at $x = 3$ there are two points, $(3, 4)$ and $(3, -4)$. But near the point $T$ the upper arc is the graph of a function $y(x)$. We say that this function is **implicitly defined** by the equation $x^2 + y^2 = 25$: it is not written as $y = \dots$, but it is hidden in the relation between $x$ and $y$.

We differentiate both sides of the equation with respect to $x$, treating $y$ as a function of $x$. We differentiate the term $y^2$ using the chain rule, $(y^2)' = 2y \cdot y'$. The right-hand side is a constant, and its derivative is $0$:

$$2x + 2y\,y' = 0$$

$$y' = -\frac{x}{y}$$

At the point $T$: $y' = -\frac{3}{4}$. The tangent is $y - 4 = -\frac{3}{4}(x - 3)$, that is, $y = -\frac{3}{4}x + \frac{25}{4}$. The radius to $T$ has the gradient $\frac{4}{3}$, and the product of the gradients is $-1$: the tangent is perpendicular to the radius, as geometry tells us.

:::premisli
What happens to the formula $y' = -\frac{x}{y}$ at the point $(5, 0)$? What does this tell us about the tangent there?
---
The denominator is $0$, so the derivative does not exist. The figure shows why: at the point $(5, 0)$ the tangent to the circle is the vertical line $x = 5$. The implicit derivative itself draws attention to the vertical tangent.
:::

## Rešeni primeri

### Example 1: an infusion that stops

The concentration of a drug in the blood is $c(t) = 4t$ for $0 \le t \le 2$ during the infusion, and $c(t) = 8e^{-0.5(t - 2)}$ for $t > 2$ after the pump has stopped ($c$ in $\mathrm{mg/L}$, $t$ in hours). Is $c$ continuous at $t = 2$? Is it differentiable?

**Podatki:** $c(t) = 4t$ for $0 \le t \le 2$; $c(t) = 8e^{-0.5(t - 2)}$ for $t > 2$; the point $t = 2\,\mathrm{h}$
**Iščemo:** continuity and differentiability at $t = 2$

:::formula
Continuous: the left-hand and right-hand limits are equal to $c(2)$. Differentiable: the gradients from the left and from the right are equal.
:::

**Rešitev:**

1. The value: $c(2) = 4 \cdot 2 = 8$. As $t \to 2$, the right-hand part approaches $8e^0 = 8$. The function is continuous, the graph does not break.
2. From the left $c(t) = 4t$ is a straight line with gradient $4$.
3. From the right: $c'(t) = 8e^{-0.5(t - 2)} \cdot (-0.5) = -4e^{-0.5(t - 2)}$, by the chain rule. At $t = 2$ this is $-4$.
4. The gradients $4$ and $-4$ are different. The graph has a corner.
5. Answer: $c$ is continuous at $t = 2$ but not differentiable. The monitor was right: the rate of change just before the pump stops is $4\,\mathrm{mg/(L\,h)}$, just after it $-4\,\mathrm{mg/(L\,h)}$, and there is no single value.

:::risba graf
opis: The concentration of the drug as a function of time. From 0 to 2 hours a straight line rises from 0 to 8 mg/L, then the graph falls and slowly approaches the axis: at 4 hours it is approximately 2.9, at 8 hours approximately 0.4. At 2 hours there is a sharp corner.
x: 0 .. 8 | 1 | t [h]
y: 0 .. 9 | 1 | c [mg/L]
f: 4*x | modra | 0 .. 2
f: 8*exp(-0.5*(x - 2)) | modra | 2 .. 8
točka: 2; 8 | corner | desno
:::

### Example 2 (Higher Level): a tangent to the lens of the eye

In a simplified model the cross-section of the lens of the eye has the shape of the ellipse $\frac{x^2}{25} + \frac{y^2}{9} = 1$ (unit mm). Write down the equation of the tangent at the point $T(4, 1.8)$.

**Podatki:** the ellipse $\frac{x^2}{25} + \frac{y^2}{9} = 1$, the point $T(4, 1.8)$, unit mm
**Iščemo:** the gradient $k$ and the equation of the tangent

:::formula
Implicit derivative: differentiate both sides with respect to $x$, $(y^2)' = 2y\,y'$. Tangent: $y - y_0 = k(x - x_0)$, $k = y'(x_0, y_0)$.
:::

**Rešitev:**

1. The point lies on the ellipse: $\frac{16}{25} + \frac{3.24}{9} = 0.64 + 0.36 = 1$.
2. Differentiate: $\frac{2x}{25} + \frac{2y\,y'}{9} = 0$, so $y' = -\frac{9x}{25y}$ (for $y \ne 0$).
3. Substitute $T$: $k = -\frac{9 \cdot 4}{25 \cdot 1.8} = -\frac{36}{45} = -0.8$.
4. The tangent: $y - 1.8 = -0.8(x - 4)$, so $y = -0.8x + 5$.
5. Answer: the tangent to the lens at $T$ is $y = -0.8x + 5$. A ray that falls on the lens is refracted with respect to the perpendicular to this line.

:::risba graf
opis: An ellipse with semi-axes 5 along the x-axis and 3 along the y-axis. The point T(4, 1.8) lies on it, and the orange tangent y = −0.8x + 5 passes through it; it crosses the y-axis at 5 and the x-axis at 6.25.
x: -6 .. 7 | 1
y: -4 .. 6 | 1
enako: da
f: 3*sqrt(1 - x^2/25) | modra
f: -3*sqrt(1 - x^2/25) | modra
f: -4/5*x + 5 | oranžna | 0 .. 6,25
točka: 4; 1,8 | T | desno
:::

### Example 3 (harder, Higher Level): where the plate touches the joint

In cross-section the head of the thigh bone has the shape of the circle $x^2 + y^2 = 625$ (unit mm). An orthopaedic surgeon has to place a flat plate against the head so that it touches it and has the gradient $\frac{3}{4}$. At which points is this possible, and what are the two lines?

**Podatki:** the circle $x^2 + y^2 = 625$ (radius $25\,\mathrm{mm}$), the gradient of the tangent $k = \frac{3}{4}$
**Iščemo:** the points of contact and the equations of the tangents

:::formula
$y' = -\dfrac{x}{y}$ for the circle $x^2 + y^2 = r^2$; the condition $-\dfrac{x}{y} = k$ and the point is on the circle.
:::

**Rešitev:**

1. The derivative: $2x + 2y\,y' = 0$, so $y' = -\frac{x}{y}$.
2. The condition: $-\frac{x}{y} = \frac{3}{4}$, so $y = -\frac{4}{3}x$.
3. Substitute into the circle: $x^2 + \frac{16}{9}x^2 = 625$, so $\frac{25}{9}x^2 = 625$ and $x^2 = 225$.
4. We get $x = 15$, $y = -20$ or $x = -15$, $y = 20$.
5. The tangents: through $(15, -20)$ it is $y = \frac{3}{4}x - \frac{125}{4}$, through $(-15, 20)$ it is $y = \frac{3}{4}x + \frac{125}{4}$.
6. Check: $\frac{3}{4} \cdot 15 - \frac{125}{4} = \frac{45 - 125}{4} = -20$.
7. Answer: the plate touches at $(15, -20)$ or at $(-15, 20)$, on opposite sides of the head.

### Example 4 (Higher Level): your turn

A curve has the equation $x^2 + xy + y^2 = 7$. Find the gradient of the tangent at the point $T(1, 2)$ and the equation of the tangent.

**Podatki:** $x^2 + xy + y^2 = 7$, the point $T(1, 2)$
**Iščemo:** $k = y'(1, 2)$ and the tangent

:::formula
$(xy)' = 1 \cdot y + x \cdot y'$ (the product rule), $(y^2)' = 2y\,y'$.
:::

**Rešitev:**

1. Check the point: $1 + 2 + 4 = 7$.
2. Differentiate: $2x + y + x\,y' + 2y\,y' = 0$.
3. Rearrange: $y'(x + 2y) = -(2x + y)$, so $y' = -\frac{2x + y}{x + 2y}$ (for $x + 2y \ne 0$).
4. Substitute the point yourself and write down the tangent.

:::premisli
What is $k$ at $T(1, 2)$, and what is the tangent?
---
$k = -\frac{2 + 2}{1 + 4} = -\frac{4}{5} = -0.8$. The tangent: $y - 2 = -0.8(x - 1)$, so $y = -0.8x + 2.8$.
:::

## Pogoste napake

- **“Continuous, therefore differentiable.”** The graph of $|x|$ has no breaks, and yet it has no derivative at $0$. Continuity is necessary for differentiability but not sufficient. On a graph, also look for corners, cusps and vertical tangents.
- **The derivative at a corner as an average.** For $|x|$ at $0$ someone calculates $\frac{-1 + 1}{2} = 0$ and says that the tangent is horizontal. The derivative is not an average of directions; when the directions are different, it does not exist.
- **A vertical tangent “has an infinite derivative”.** Infinity is not a number. At a vertical tangent the derivative does not exist, although the tangent does.
- **The forgotten $y'$ (Higher Level).** $y^2$ turns into $2y$ instead of $2y\,y'$. Since $y$ is a function of $x$, you differentiate using the chain rule, just like $(g(x)^2)' = 2g(x)\,g'(x)$.
- **The constant on the right (Higher Level).** For $x^2 + y^2 = 25$ someone leaves the right-hand side as $25$. The derivative of a constant is $0$. Also, do not substitute the point before differentiating: you get $25 = 25$, and that gives you no derivative.

## Povzetek

- $f$ is **differentiable** at $a$ if $f'(a)$ exists: the limits of the difference quotient from the left and from the right exist and are equal.
- On a graph $f$ is not differentiable at a corner ($|x|$), at a cusp ($\sqrt[3]{x^2}$), at a vertical tangent ($\sqrt[3]{x}$) and at a point of discontinuity.

**Higher Level:**

- A differentiable function is continuous, at a point and on an interval.
- The converse is not true ($|x|$).
- A discontinuous function is not differentiable.
- **Implicit derivative:** differentiate both sides of the equation with respect to $x$; $y$ is a function of $x$:

$$(y^2)' = 2y\,y'$$

$$(xy)' = y + x\,y'$$

- Make $y'$ the subject and then substitute the point.
- **Circle** $x^2 + y^2 = r^2$:

$$y' = -\frac{x}{y}$$

- At $y = 0$ the tangent is vertical.

## Ponovitev

**Formule**
- $f'(a) = \lim\limits_{h \to 0} \frac{f(a + h) - f(a)}{h}$ (learn by heart)
- differentiable at $a$: the limits of the difference quotient from the left and from the right are equal (learn by heart)
- (Higher Level) differentiable $\Rightarrow$ continuous, the converse is not true: $|x|$ (learn by heart)
- (Higher Level) $(y^2)' = 2y\,y'$, $(xy)' = y + x\,y'$ (learn by heart)
- (Higher Level) circle $x^2 + y^2 = r^2$: $y' = -\frac{x}{y}$, $y \ne 0$ (learn by heart)

**Postopek**
1. For a function with several rules check continuity at the joining point.
2. Where it is not continuous, it is not differentiable.
3. Where it is continuous, compare the gradients from the left and from the right.
4. (Higher Level) Implicitly: differentiate both sides with respect to $x$, and for every $y$ add $y'$.
5. Make $y'$ the subject, and only then substitute the point and write down the tangent.

**Pazi na**
- A continuous function is not necessarily differentiable: look for corners, cusps and vertical tangents.
- There is no derivative at a corner; do not average the directions.
- (Higher Level) $(y^2)' = 2y\,y'$, not $2y$; the derivative of a constant is $0$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Draw the graph of the function $f(x) = \lvert x + 1 \rvert + \lvert x - 2 \rvert$ and use the graph to find the points at which $f$ is not differentiable. Justify your answer.

**Rešitev:**

1. The rule by intervals: for $x < -1$ we have $f(x) = -(x + 1) - (x - 2) = -2x + 1$, for $-1 \le x \le 2$ we have $f(x) = (x + 1) - (x - 2) = 3$, for $x > 2$ we have $f(x) = (x + 1) + (x - 2) = 2x - 1$.
2. The graph is a broken line: a straight line with gradient $-2$ (for example through $(-2, 5)$) continues at the point $(-1, 3)$ as a horizontal line segment to the point $(2, 3)$, and that continues as a straight line with gradient $2$ (for example through $(3, 5)$).
3. At the points $(-1, 3)$ and $(2, 3)$ the graph has a corner: at $x = -1$ the gradient changes from $-2$ to $0$, and at $x = 2$ from $0$ to $2$. There is no tangent there and the derivative does not exist; elsewhere the graph is part of a straight line and the derivative exists.
4. Answer: $f$ is not differentiable at the points $x = -1$ and $x = 2$, where the graph has a corner.

**Točkovanje:** 1 mark for the graph (the rule by intervals or a correct sketch of the broken line), 1 mark for the points $x = -1$ and $x = 2$, 1 mark for the justification (corner: the gradients from the left and from the right are different).

### Question 2: shorter structured question, 6 marks, Paper 1 (no calculator)

The function $f(x) = (x + 1)\,\lvert x - 1 \rvert$ is given.

a) Write down the rule of the function $f$ without the absolute value and draw its graph. (2 marks)
b) Justify that $f$ is continuous at the point $x = 1$ but not differentiable. Use the derivatives of both pieces at $x = 1$. (2 marks)
c) Use the definition of the derivative to show that the function $g(x) = (x - 1)\,\lvert x - 1 \rvert$ is differentiable at the point $x = 1$, and write down $g'(1)$. (2 marks)

**Rešitev:**

1. a) For $x \ge 1$ we have $\lvert x - 1 \rvert = x - 1$ and $f(x) = x^2 - 1$. For $x < 1$ we have $\lvert x - 1 \rvert = 1 - x$ and $f(x) = 1 - x^2$.
2. a) The graph: to the left of $x = 1$ it is the parabola $y = 1 - x^2$ opening downwards (vertex $(0, 1)$, zero $-1$), to the right the parabola $y = x^2 - 1$ opening upwards. The two pieces meet at the point $(1, 0)$, where there is a corner.
3. b) Both pieces have the value $0$ at $x = 1$, so the graph does not break: $f$ is continuous at $x = 1$ and $f(1) = 0$.
4. b) From the left: $(1 - x^2)' = -2x$, at $x = 1$ the gradient is $-2$. From the right: $(x^2 - 1)' = 2x$, at $x = 1$ it is $2$. The gradients are different, so $f'(1)$ does not exist.
5. c) $g(1) = 0$, so the difference quotient is $\dfrac{g(1 + h) - g(1)}{h} = \dfrac{h\,\lvert h \rvert}{h} = \lvert h \rvert$.
6. c) As $h \to 0$ from the left or from the right, $\lvert h \rvert \to 0$. The limit exists, so $g$ is differentiable at $x = 1$ and $g'(1) = 0$.
7. Answer: $f$ is continuous at $x = 1$ but has a corner (the gradients $-2$ and $2$), so it is not differentiable there; $g$ is differentiable at $x = 1$, $g'(1) = 0$.

**Točkovanje:** a) 1 mark for the rule without the absolute value, 1 mark for the graph with a corner at $(1, 0)$; b) 1 mark for continuity, 1 mark for the gradients $-2$ and $2$ with the conclusion; c) 1 mark for the difference quotient $\lvert h \rvert$, 1 mark for the limit $0$ and the conclusion $g'(1) = 0$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The curve $K$ has the equation $x^2 - xy + y^2 = 12$.

a) Using implicit differentiation express $y'$ in terms of the variables $x$ and $y$. (2 marks)
b) Write down the equations of the tangent and the normal to $K$ at the point $A(-2, 2)$. (3 marks)
c) Find all the points on $K$ at which the tangent is horizontal. (3 marks)
d) The point $B(4, 2)$ lies on $K$. Explain what the formula from a) tells us about the tangent at $B$, and write down the equation of this tangent. (2 marks)

**Rešitev:**

1. a) We differentiate both sides with respect to $x$, where $(xy)' = y + x\,y'$ and $(y^2)' = 2y\,y'$: $2x - y - x\,y' + 2y\,y' = 0$.
2. a) $y'(2y - x) = y - 2x$, so $y' = \dfrac{y - 2x}{2y - x}$ (for $2y - x \ne 0$).
3. b) Check: $(-2)^2 - (-2) \cdot 2 + 2^2 = 4 + 4 + 4 = 12$, the point $A$ lies on $K$.
4. b) $k = \dfrac{2 + 4}{4 + 2} = 1$. The tangent: $y - 2 = x + 2$, so $y = x + 4$.
5. b) The normal has the gradient $-1$: $y - 2 = -(x + 2)$, so $y = -x$.
6. c) The tangent is horizontal where $y' = 0$: the numerator $y - 2x = 0$ (and the denominator is not $0$), so $y = 2x$.
7. c) Substitute into the equation of $K$: $x^2 - 2x^2 + 4x^2 = 3x^2 = 12$, so $x = 2$ or $x = -2$.
8. c) The points are $(2, 4)$ and $(-2, -4)$; at them the denominator $2y - x$ is equal to $6$ and $-6$ respectively, so it is different from $0$.
9. d) At the point $B$ the denominator is $2y - x = 4 - 4 = 0$ and the numerator $y - 2x = -6 \ne 0$. The derivative $y'$ does not exist there: the tangent is vertical.
10. d) The vertical line through $B(4, 2)$ is $x = 4$.
11. Answer: $y' = \frac{y - 2x}{2y - x}$; at $A$ the tangent is $y = x + 4$ and the normal $y = -x$; the tangent is horizontal at the points $(2, 4)$ and $(-2, -4)$; the tangent at $B$ is the vertical line $x = 4$.

**Točkovanje:** a) 1 mark for correct differentiation (especially $(xy)'$ and $(y^2)'$), 1 mark for expressing $y'$; b) 1 mark for $k = 1$, 1 mark for the tangent, 1 mark for the normal; c) 1 mark for the condition $y = 2x$, 1 mark for $x = \pm 2$, 1 mark for both points; d) 1 mark for the justification (the denominator is $0$, the numerator is not), 1 mark for the equation $x = 4$.

### Oral question 1

:::premisli
When is a function differentiable at a point, and how do you recognise on a graph the points at which it is not differentiable?
---
The function $f$ is differentiable at the point $a$ if the limit of the difference quotient $\frac{f(a + h) - f(a)}{h}$ as $h \to 0$ exists and is finite, that is, if the limits from the left and from the right exist and are equal. On a graph, a function is not differentiable at a corner, where the two arms have different gradients, for example $|x|$ at $0$. It is not differentiable at a cusp or where the tangent is vertical, for example $\sqrt[3]{x}$ at $0$. Nor is there a derivative where the graph is not connected (a jump, a hole, a pole), since there is no tangent there.
:::

### Oral question 2

:::premisli
(Higher Level) Prove that a function that is differentiable at the point $a$ is also continuous at that point. Is the converse true?
---
For $h \ne 0$ we write $f(a + h) - f(a) = \frac{f(a + h) - f(a)}{h} \cdot h$. As $h \to 0$, the first factor approaches $f'(a)$ and the second $0$. So the difference approaches $f'(a) \cdot 0 = 0$, that is, $f(a + h) \to f(a)$, which means that $f$ is continuous at $a$. The converse is not true: $|x|$ is continuous at $0$ but not differentiable.
:::

### Oral question 3

:::premisli
(Higher Level) How do you calculate the derivative of an implicitly defined function? Describe the procedure on the circle $x^2 + y^2 = r^2$.
---
We differentiate both sides of the equation with respect to $x$, treating $y$ as a function of the variable $x$. We differentiate the terms with $y$ using the rule for a composite function, for example $(y^2)' = 2y\,y'$, and the derivative of the constant on the right is $0$. For the circle we get $2x + 2y\,y' = 0$, so $y' = -\frac{x}{y}$ for $y \ne 0$. At the points with $y = 0$ the derivative does not exist; the tangent there is vertical.
:::

## Drugače: Z analogijo

Imagine the graph as a track along which a train travels. On a smooth track the train has a precisely determined direction of travel at every moment: this is the tangent. If the track is broken into a corner at one place, the train has no direction there, since it would have to turn in an instant. At a cusp it would have to go straight up, and at a jump the track is not even connected.

(Higher Level) An implicit equation is like a rope between two climbers, $x$ and $y$. When one of them moves, the other must move too, so that the rope stays taut. Differentiating both sides tells us how much $y$ moves when $x$ moves a little: the rope (the equation) must hold after the move as well.

## Drugače: Iz vsakdanjega življenja

On an ECG recording the highest peak of the heartbeat looks like a sharp point. If you looked at it only as a line on paper, there would be a cusp there and no single steepness would exist. But when you zoom in, it turns out that the peak is rounded, so a doctor can talk about the rate of change there too.

(Higher Level) A car on a roundabout with radius $25\,\mathrm{m}$ drives along the circle $x^2 + y^2 = 625$. When the driver lets go of the steering wheel at the point $(15, -20)$, the car goes straight along the tangent with gradient $y' = -\frac{x}{y} = \frac{3}{4}$. That is why the exit from a roundabout is laid out in the direction of the tangent.

## Preveri se

? Four points are marked on the graph. Which one does not belong with the others?
:::risba graf
opis: The graph of a function on the interval from 0 to 6. From x = 0 to x = 3 it is the broken line y = 1 + |x − 2|: at x = 0 it is 3, at x = 1 it is 2, at x = 2 there is a corner at height 1, at x = 3 a filled point at height 2. At x = 3 the graph jumps: an empty circle at height 3, and from there the curve y = 4 + the cube root of (x − 4), which has a vertical tangent at x = 4 at height 4 and is approximately 5.3 at x = 6.
x: 0 .. 6 | 1
y: 0 .. 6 | 1
f: 1 + abs(x - 2) | modra | 0 .. 3
f: 4 + cbrt(x - 4) | modra | 3 .. 6
točka: 3; 2 | | |
krog: 3; 3 | 0,08 | modra
oznakax: 1 | A
oznakax: 2 | B
oznakax: 3 | C
oznakax: 4 | D
:::
- B, $x = 2$
~ At $x = 2$ there is a corner: the arms have the gradients $-1$ and $1$, and there is no derivative. This is one of the three that are alike.
+ A, $x = 1$
- C, $x = 3$
~ At $x = 3$ the graph jumps. A discontinuous function is not differentiable, so C belongs with the others.
- D, $x = 4$
~ At $x = 4$ the tangent is vertical and the derivative does not exist; D belongs with the others.
> At $x = 1$ the graph is part of the straight line $y = 3 - x$, and the derivative is $-1$. At B (corner), C (jump) and D (vertical tangent) the derivative does not exist.

? The function $f(x) = \lvert x^2 - 4 \rvert$ is drawn below. At how many points is $f$ continuous but not differentiable?
:::risba graf
opis: The graph of the function f(x) = |x² − 4| on the interval from −3 to 3, in the shape of the letter W. At x = −3 the value is 5, and the graph falls to 0 at x = −2, where there is a sharp corner. Then it rises to a rounded peak of 4 at x = 0, drops to 0 at x = 2, where there is a sharp corner again, and rises to 5 at x = 3.
x: -3 .. 3 | 1
y: -1 .. 6 | 1
f: abs(x^2 - 4) | modra debelo
:::
= 2 | 0
~ 3 | At $x = 0$ the peak is rounded: there $f(x) = 4 - x^2$, $f'(0) = 0$, and the tangent is horizontal.
~ 1 | The graph is symmetrical: there is a corner at $x = 2$ and also at $x = -2$.
~ 0 | A continuous function is not necessarily differentiable. Look where the graph has sharp corners.
> Between $-2$ and $2$ the absolute value reflects the parabola in the $x$-axis. At $x = 2$ the gradient from the left is $(4 - x^2)' = -2x = -4$, from the right $(x^2 - 4)' = 2x = 4$: a corner. The same at $x = -2$. The function is continuous everywhere, and only at these two points is there no derivative.

? (Higher Level) The function $f$ has a jump at the point $a$. Why does this mean that it is not differentiable at $a$?
+ Because every differentiable function is continuous, but $f$ is not continuous at $a$.
- Because the left-hand and right-hand gradients are always opposite numbers.
~ This is true for $|x|$ at $0$, but at a jump the difference quotient is unbounded on one side.
- Because continuous functions are not differentiable.
~ Polynomials are continuous and differentiable. Only the converse “continuous ⇒ differentiable” is not true.
- Not necessarily: if the two pieces of the graph are parallel, it is differentiable.
~ Even with parallel pieces $f(a + h) - f(a)$ does not approach $0$, so the difference quotient grows beyond all bounds on one side.
> Differentiable ⇒ continuous. Since $f$ is not continuous at $a$, it cannot be differentiable.

? (Higher Level) The function $f$ is differentiable at every point of the interval $(0, 5)$. What is certainly true?
+ $f$ is continuous on the interval $(0, 5)$.
- $f$ is also continuous at the point $0$.
~ The theorem holds only at the points of the interval, and $0$ does not lie in $(0, 5)$. The function $\frac{1}{x}$ is differentiable on $(0, 5)$, but at $0$ it is not even defined.
- Every function that is continuous on $(0, 5)$ is also differentiable there.
~ The converse is not true: $\lvert x - 2 \rvert$ is continuous on $(0, 5)$ but has a corner at $x = 2$.
- The derivative $f'$ is different from $0$ everywhere on $(0, 5)$.
~ Differentiability does not rule out a horizontal tangent: $(x - 2)^2$ is differentiable on $(0, 5)$, but its derivative at $x = 2$ is equal to $0$.
> A function that is differentiable at every point of an interval is continuous at every point of the interval, and so continuous on that interval. The theorem says nothing about the endpoints or about the converse.

? (Higher Level) (no calculator) What is the gradient of the tangent to the circle $x^2 + y^2 = 25$ at the point $(-3, 4)$?
= 0.75 | 0.001
~ -0.75 | That is the gradient at the point $(3, 4)$. Watch out for the minus at $x = -3$.
~ -1.33 | That is the gradient of the radius to the point, $\frac{4}{-3}$. The tangent is perpendicular to it.
~ 1.33 | You turned the fraction upside down: $y' = -\frac{x}{y}$, not $-\frac{y}{x}$.
> $y' = -\frac{x}{y} = -\frac{-3}{4} = \frac{3}{4} = 0.75$.

? (Higher Level) Put the steps for finding the tangent to an implicitly defined curve in order.
1. Check that the point lies on the curve.
2. Differentiate both sides of the equation with respect to $x$; differentiate $y$ using the chain rule.
3. From the resulting equation make $y'$ the subject.
4. Substitute the coordinates of the point to get the gradient $k$.
5. Write down the tangent $y - y_0 = k(x - x_0)$.
> First differentiate, then substitute. If you substitute the point before differentiating, you get only a constant and there is no derivative.

<<RACUN
odvod: 8*exp(-0.5*(t-2)) | t | -4*exp(-0.5*(t-2))
vrednost: -4*exp(0) | -4
odvod: sqrt(25-x^2) | x | -x/sqrt(25-x^2)
enako: -3/4*(x-3)+4 | -3/4*x+25/4
resi: x^2+(-3/4*x+25/4)^2=25 | x | 3
vrednost: 16/25+1.8^2/9 | 1
vrednost: -9*4/(25*1.8) | -0.8
enako: -0.8*(x-4)+1.8 | -0.8*x+5
resi: x^2/25+(-4/5*x+5)^2/9=1 | x | 4
resi: x^2+(-4*x/3)^2=625 | x | -15, 15
resi: x^2+(3/4*x-125/4)^2=625 | x | 15
vrednost: -(2*1+2)/(1+2*2) | -0.8
resi: x^2+x*(-4/5*x+14/5)+(-4/5*x+14/5)^2=7 | x | 1
vrednost: -(-3)/4 | 0.75
odvod: x^2-4 | x | 2*x
vrednost: 4-0^2 | 4
vrednost: 3^2-4 | 5
enako: -(x+1)-(x-2) | -2*x+1
enako: (x+1)-(x-2) | 3
enako: (x+1)+(x-2) | 2*x-1
vrednost: abs(-2+1)+abs(-2-2) | 5
vrednost: abs(-1+1)+abs(-1-2) | 3
vrednost: abs(3+1)+abs(3-2) | 5
enako: (x+1)*(x-1) | x^2-1
enako: (x+1)*(1-x) | 1-x^2
odvod: 1-x^2 | x | -2*x
vrednost: -2*1 | -2
enako: (1+h-1)*abs(1+h-1)/h | abs(h)
limita: abs(h) | h | 0 | 0
vrednost: (-2)^2-(-2)*2+2^2 | 12
enako: -(2*x-y)/(2*y-x) | (y-2*x)/(2*y-x)
vrednost: (2-2*(-2))/(2*2-(-2)) | 1
resi: x^2-x*(x+4)+(x+4)^2=12 | x | -2
resi: x^2-x*(2*x)+(2*x)^2=12 | x | -2, 2
vrednost: 4^2-4*2+2^2 | 12
resi: 4^2-4*y+y^2=12 | y | 2
>>

:::simboli
f | function | | |
a | the point at which we check differentiability | | |
h | increment of the independent variable | | |
f' | derivative of the function $f$ | f'(a) = \lim_{h \to 0} \frac{f(a + h) - f(a)}{h} | |
x | independent variable | | |
y | implicitly defined function of $x$ | | | the point $(x, y)$ lies on the curve
y' | derivative of $y$ with respect to $x$ | | | gradient of the tangent
c | concentration of the drug in the blood | | mg/L |
t | time from the start of the infusion | | h |
k | gradient of the tangent | k = y'(x_0, y_0) | |
x_0, y_0 | coordinates of the point of contact | | |
r | radius of the circle | | |
:::
