---
izvirnik: e5c58ad519ad
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An athletics coach has a recording of a start: a radar measures the sprinter's speed every hundredth of a second. Nobody measures the distance. And yet the coach calculates to the centimetre how many metres the runner covered in the first four seconds.

The secret is in the speed graph. The distance travelled is the **area of the region under the graph**. This region has a curved edge, so you cannot cut it up into rectangles and triangles. And now comes the surprise: you will calculate the area with an indefinite integral, that is, by differentiating backwards. A tool that was created for the gradients of tangents measures areas. It sounds wrong, but this is one of the most powerful connections in mathematics.

With the same idea you can also calculate the volume of a rugby ball, a cone or a trophy cup that is formed by rotating a curve about an axis.

## Razlaga

**1. Distance is an area.** A cyclist rides for $10$ seconds at a constant speed of $6\,\mathrm{m/s}$. On the graph $v(t)$ this is a horizontal line segment at height $6$. The region under it is a rectangle with sides $10\,\mathrm{s}$ and $6\,\mathrm{m/s}$, and its area is $60\,\mathrm{m}$, exactly the distance covered. If the speed increases steadily, the region is a triangle. But when the graph curves, we need a new way.

**2. Rectangles under a curve.** Take the simplest curve, $f(x) = x^2$ between $x = 0$ and $x = 1$. Picture the unit square and in it a parabola that goes from the bottom left to the top right corner. The region under the parabola is a thin “horn” along the right-hand edge.

We divide the interval into $n$ parts of equal width, each $\Delta x = \frac{1}{n}$ wide. Above each part we draw a rectangle. The parabola is increasing on $[0, 1]$. So if we take the height at the left edge of each part, all the rectangles are under the curve: their total area is the **lower sum**. If we take it at the right edge, they reach above the curve: this is the **upper sum**. The true area is always somewhere in between.

| $n$ | lower | upper |
|---|---|---|
| $4$ | $0.21875$ | $0.46875$ |
| $10$ | $0.285$ | $0.385$ |
| $100$ | $0.32835$ | $0.33835$ |

The differences between the sums are $0.25$, $0.1$ and $0.01$ in order. Both sums close in on the same number, $\frac{1}{3}$. The region under the parabola takes up exactly a third of the square. Archimedes already discovered this, almost two thousand years before the derivative was invented.

:::premisli
The difference between the upper and the lower sum was $0.25$, $0.1$ and $0.01$. What will it be for $n = 1000$? Why does it shrink so nicely?
---
$0.001$. The upper sum has the same rectangles as the lower one, only shifted one part to the right: it loses the first (height $f(0) = 0$) and gains a new one at the end (height $f(1) = 1$, width $\frac{1}{n}$). So the difference is $\frac{1}{n}$.
:::

In the simulation below (“Area under a graph and Riemann sums”) choose the function $x^2$ and slowly increase the number of rectangles. Watch the error: with every rule (height at the left edge, at the right edge or at the middle of the part) it gets smaller, and fastest with the middle.

**3. The definite integral.** The number that the sums of rectangles close in on is called the **definite integral** of the function $f$ from $a$ to $b$, and we write it as $\int_a^b f(x)\,dx$. The number $a$ is called the **lower limit**, the number $b$ the **upper limit**, and the function $f$ the **integrand**. The sign $\int$ is a stretched letter S (sum), and $f(x)\,dx$ is a reminder of the area of one thin rectangle with height $f(x)$ and width $dx$. Unlike the indefinite integral, the result is not a family of functions but **a single number**.

**4. Why differentiating backwards helps.** Let $A(x)$ be the area under the graph from $a$ to $x$. When $x$ moves by a small $h$ to the right, a thin strip of width $h$ and height approximately $f(x)$ is added to the area. So $A(x + h) - A(x) \approx f(x) \cdot h$, and in the limit $A'(x) = f(x)$. The area is therefore an antiderivative of the integrand. Every other antiderivative $F$ differs from $A$ only by a constant, so $F(b) - F(a) = A(b) - A(a)$. Since $A(a) = 0$, the **Newton–Leibniz formula** holds for every antiderivative $F$:

$$\int_a^b f(x)\,dx = F(b) - F(a)$$

We write the difference more briefly as $F(x)\Big|_a^b$. The constant $C$ cancels in the subtraction, so we do not write it. Check: for $f(x) = x^2$ we have $F(x) = \frac{x^3}{3}$ and $F(1) - F(0) = \frac{1}{3}$, exactly as in the table.

**5. The sign.** Where the graph is below the $x$-axis, the “heights” of the rectangles are negative, so the integral is negative there. The integral counts area above the axis with a plus and below the axis with a minus. When you are looking for the **area**, divide the interval at the zeros of the function and add the absolute values of the partial integrals.

:::premisli
Predict the value of $\int_{-1}^{1} x^3\,dx$ before you calculate anything. And what is the area of the region between the graph $y = x^3$ and the $x$-axis on this interval?
---
The integral is $0$: the graph is symmetrical about the origin, and the part below the axis is as large as the part above it. The area, however, is $2 \cdot \int_0^1 x^3\,dx = 2 \cdot \frac{1}{4} = \frac{1}{2}$.
:::

**6. Properties of the definite integral.** They all follow from the Newton–Leibniz formula. Let $F$ be an antiderivative of $f$.

- **Equal limits.** $\int_a^a f(x)\,dx = F(a) - F(a) = 0$: a region with no width has no area.
- **Swapping the limits.** $\int_b^a f(x)\,dx = F(a) - F(b) = -\int_a^b f(x)\,dx$: when you swap the limits, the integral changes sign.
- **Additivity over intervals.** $\int_a^b f(x)\,dx + \int_b^c f(x)\,dx = \int_a^c f(x)\,dx$, since $\bigl(F(b) - F(a)\bigr) + \bigl(F(c) - F(b)\bigr) = F(c) - F(a)$. We cut the region into two parts with a vertical line at $x = b$ and add the areas. Because the limits can be swapped, the rule also holds if $b$ does not lie between $a$ and $c$.
- **Linearity.** The integral of a sum is the sum of the integrals, $\int_a^b \bigl(f(x) + g(x)\bigr)\,dx = \int_a^b f(x)\,dx + \int_a^b g(x)\,dx$, and we take a constant factor outside: $\int_a^b k\,f(x)\,dx = k\int_a^b f(x)\,dx$. You already know these rules from the indefinite integral.

We have already used additivity: in block 5 we divided the interval at the zero to find the area. A numerical example: if $\int_0^2 f(x)\,dx = 3$ and $\int_0^5 f(x)\,dx = 7$, then $\int_2^5 f(x)\,dx = 7 - 3 = 4$ and $\int_5^2 f(x)\,dx = -4$.

**7. Area between curves.** If on the interval $[a, b]$ the graph of $g$ is always above the graph of $f$, the area in between is $\int_a^b \bigl(g(x) - f(x)\bigr)\,dx$: upper minus lower. This is because the thin strip at $x$ has height $g(x) - f(x)$, no matter where the $x$-axis lies.

**8. Volume of a solid of revolution (Higher Level).** We rotate the graph of $f$ about the $x$-axis. The result is a **solid of revolution**, a body like a vase or a ball. Imagine cutting it into thin slices like a salami. Each slice is almost a cylinder with radius $f(x)$ and thickness $dx$, and its volume is $\pi f(x)^2\,dx$. We add up all the slices:

$$V = \pi \int_a^b f(x)^2\,dx$$

The square is here because the base of a slice is a circle with area $\pi r^2$.

## Rešeni primeri

### Example 1 (easier): a sprinter's start

The speed of a sprinter in the first four seconds is described by $v(t) = 4t - 0.5t^2$ (time in seconds, speed in $\mathrm{m/s}$). How many metres does the sprinter run in this time?

**Podatki:** $v(t) = 4t - 0.5t^2$ in $\mathrm{m/s}$, from $t = 0\,\mathrm{s}$ to $t = 4\,\mathrm{s}$
**Iščemo:** the distance $s$

:::formula
$s = \int_0^4 v(t)\,dt = F(4) - F(0)$, where $F' = v$
:::

**Rešitev:**

1. The antiderivative term by term: $F(t) = 2t^2 - \frac{t^3}{6}$. Check by differentiating: $F'(t) = 4t - 0.5t^2$.
2. Upper limit: $F(4) = 32 - \frac{64}{6} = \frac{64}{3} \approx 21.33$.
3. Lower limit: $F(0) = 0$.
4. $s = F(4) - F(0) \approx 21.3\,\mathrm{m}$.
5. Answer: in the first four seconds the sprinter runs approximately $21.3\,\mathrm{m}$ and reaches a speed of $v(4) = 8\,\mathrm{m/s}$.

### Example 2: area when the graph crosses the axis

Calculate the area of the region between the graph $f(x) = x^2 - 2x - 3$ and the $x$-axis on the interval $[0, 4]$.

**Podatki:** $f(x) = x^2 - 2x - 3$, $a = 0$, $b = 4$
**Iščemo:** the area $p$

:::formula
Divide the interval at the zero, then $p = \left|\int_0^3 f(x)\,dx\right| + \left|\int_3^4 f(x)\,dx\right|$
:::

**Rešitev:**

1. Zeros: $x^2 - 2x - 3 = (x - 3)(x + 1)$, the zero $x = 3$ lies on the interval. On $[0, 3]$ the graph is below the axis, on $[3, 4]$ above it.
2. Antiderivative: $F(x) = \frac{x^3}{3} - x^2 - 3x$, so $F(0) = 0$, $F(3) = -9$ and $F(4) = -\frac{20}{3}$.
3. First part: $\int_0^3 f(x)\,dx = -9 - 0 = -9$, area $9$.
4. Second part: $\int_3^4 f(x)\,dx = -\frac{20}{3} + 9 = \frac{7}{3}$.
5. We add: $p = 9 + \frac{7}{3} = \frac{34}{3} \approx 11.33$.
6. Answer: the area is $\frac{34}{3}$. The integral over the whole interval would give only $-\frac{20}{3}$, because the parts are subtracted.

### Example 3: properties of the integral

The function $f$ is continuous on $[0, 6]$. It is known that $\int_0^6 f(x)\,dx = 10$ and $\int_2^6 f(x)\,dx = 4$. Calculate a) $\int_0^2 f(x)\,dx$ and b) $\int_6^0 \bigl(3f(x) - 2\bigr)\,dx$. c) Use additivity to calculate $\int_{-1}^{2} |x|\,dx$ as well.

**Podatki:** $\int_0^6 f(x)\,dx = 10$, $\int_2^6 f(x)\,dx = 4$; in c) the function $|x|$ on $[-1, 2]$
**Iščemo:** a) $\int_0^2 f(x)\,dx$, b) $\int_6^0 \bigl(3f(x) - 2\bigr)\,dx$, c) $\int_{-1}^{2} |x|\,dx$

:::formula
$\int_a^b f\,dx + \int_b^c f\,dx = \int_a^c f\,dx$, $\quad \int_b^a f\,dx = -\int_a^b f\,dx$, $\quad \int_a^b k\,dx = k\,(b - a)$
:::

**Rešitev:**

1. a) Additivity: $\int_0^2 f\,dx + \int_2^6 f\,dx = \int_0^6 f\,dx$, so $\int_0^2 f(x)\,dx = 10 - 4 = 6$.
2. b) First we calculate with the limits in the usual order. Linearity: $\int_0^6 \bigl(3f(x) - 2\bigr)\,dx = 3 \cdot 10 - \int_0^6 2\,dx$.
3. b) $\int_0^6 2\,dx$ is the area of a rectangle with sides $6$ and $2$, that is $12$. So $\int_0^6 \bigl(3f(x) - 2\bigr)\,dx = 30 - 12 = 18$.
4. b) Swapping the limits changes the sign: $\int_6^0 \bigl(3f(x) - 2\bigr)\,dx = -18$.
5. c) For $x < 0$ we have $|x| = -x$, for $x \ge 0$ we have $|x| = x$. We divide the interval at $0$: $\int_{-1}^{2} |x|\,dx = \int_{-1}^{0} (-x)\,dx + \int_0^2 x\,dx$.
6. c) $\int_{-1}^{0} (-x)\,dx = -\frac{x^2}{2}\Big|_{-1}^{0} = 0 + \frac{1}{2} = \frac{1}{2}$ and $\int_0^2 x\,dx = \frac{x^2}{2}\Big|_0^2 = 2$.
7. c) We add: $\frac{1}{2} + 2 = \frac{5}{2}$. Check with shapes: under the graph there are two triangles with areas $\frac{1 \cdot 1}{2}$ and $\frac{2 \cdot 2}{2}$.
8. Answer: a) $6$; b) $-18$; c) $\frac{5}{2}$.

### Example 4 (harder, Higher Level): the volume of a rugby ball

A rugby ball is $30\,\mathrm{cm}$ long and has a diameter of $18\,\mathrm{cm}$ in the middle. We describe its outline with the parabola $f(x) = 9 - \frac{x^2}{25}$ for $-15 \le x \le 15$ (everything in centimetres). How many litres of air are in the ball?

**Podatki:** $f(x) = 9 - \frac{x^2}{25}$ in $\mathrm{cm}$, $a = -15\,\mathrm{cm}$, $b = 15\,\mathrm{cm}$, length $30\,\mathrm{cm}$, diameter $18\,\mathrm{cm}$
**Iščemo:** the volume $V$ in litres

:::formula
$V = \pi \int_{-15}^{15} f(x)^2\,dx$
:::

**Rešitev:**

1. We check the outline: $f(0) = 9$ (radius in the middle) and $f(15) = 0$ (tip of the ball).
2. We square: $f(x)^2 = 81 - \frac{18x^2}{25} + \frac{x^4}{625}$.
3. The outline is symmetrical, so $V = 2\pi \int_0^{15} f(x)^2\,dx$: we calculate only half.
4. Antiderivative: $G(x) = 81x - \frac{6x^3}{25} + \frac{x^5}{3125}$, $G(0) = 0$.
5. $G(15) = 1215 - 810 + 243 = 648$.
6. $V = 2\pi \cdot 648 = 1296\pi \approx 4071.5\,\mathrm{cm^3}$.
7. Since $1\,\mathrm{L} = 1000\,\mathrm{cm^3}$, $V \approx 4.07\,\mathrm{L}$.
8. Answer: there are approximately $4.1$ litres of air in the ball.

### Example 5 (Higher Level): your turn

At training they have plastic cones $30\,\mathrm{cm}$ high with a base radius of $10\,\mathrm{cm}$. To stop the wind from blowing them away, they fill them with sand. How much sand goes into one cone?

**Podatki:** height $h = 30\,\mathrm{cm}$, radius $r = 10\,\mathrm{cm}$
**Iščemo:** the volume $V$

:::formula
$V = \pi \int_0^{30} f(x)^2\,dx$
:::

**Rešitev:**

1. We lay the cone on its side, with the vertex at the origin and the axis of the cone along the $x$-axis. The curved surface is formed by rotating the line segment from $(0, 0)$ to $(30, 10)$, so $f(x) = \frac{x}{3}$.
2. The square of the integrand: $f(x)^2 = \frac{x^2}{9}$, so $V = \pi \int_0^{30} \frac{x^2}{9}\,dx$.
3. Find the antiderivative, substitute the limits and convert the result to litres.

:::premisli
What is $V$?
---
$\int_0^{30} \frac{x^2}{9}\,dx = \frac{x^3}{27}\Big|_0^{30} = \frac{27000}{27} = 1000$, so $V = 1000\pi \approx 3142\,\mathrm{cm^3} \approx 3.1\,\mathrm{L}$. The formula for a cone $\frac{\pi r^2 h}{3}$ gives the same.
:::

## Pogoste napake

- **The integral is simply the area.** “I calculated $\int_0^4 f(x)\,dx$, so this is the area.” If the graph crosses the axis, the parts below the axis are subtracted (in Example 2 you would get $-\frac{20}{3}$ instead of $\frac{34}{3}$). First find the zeros, integrate part by part and add the absolute values.
- **The limits in the wrong order.** $F(a) - F(b)$ gives a result with the opposite sign. It is always “upper minus lower”: $F(b) - F(a)$.
- **$F(0)$ is always $0$.** This is true for powers with a natural exponent, but not for other functions: for $F(x) = -\cos x$, $F(0) = -1$, and for $F(x) = e^x$, $F(0) = 1$. Always calculate the lower limit.
- **Volume without the square (Higher Level).** Anyone who writes $V = \pi \int_a^b f(x)\,dx$ gives the slice the area $\pi r$ instead of the area of a circle $\pi r^2$. A slice is a cylinder with base area $\pi f(x)^2$, so $f$ goes under the integral squared. A check with a cone helps: the formula must give $\frac{\pi r^2 h}{3}$.
- **Lower minus upper for the area between curves.** The result is negative. Always subtract: the graph that is higher minus the graph that is lower.

## Povzetek

- The **definite integral** $\int_a^b f(x)\,dx$ is the limit of the sums of the areas of rectangles under the graph; the result is a number.

**Newton–Leibniz formula** ($F$ is any antiderivative, $C$ cancels):

$$\int_a^b f(x)\,dx = F(b) - F(a)$$

- The integral counts parts above the axis with a plus and below the axis with a minus.
- For the **area** divide the interval at the zeros and add the absolute values.
- **Area between curves**, where $g$ is on top: $\int_a^b (g - f)\,dx$.

**Properties:**

$$\int_a^a f\,dx = 0$$

$$\int_b^a f\,dx = -\int_a^b f\,dx$$

$$\int_a^b f\,dx + \int_b^c f\,dx = \int_a^c f\,dx$$

- The integral of a sum is the sum of the integrals; we take a constant factor outside.

**Volume of a solid of revolution** about the $x$-axis (Higher Level):

$$V = \pi \int_a^b f(x)^2\,dx$$

**Distance** is the integral of speed over time:

$$s = \int_{t_1}^{t_2} v(t)\,dt$$

## Ponovitev

**Formule**
- $\int_a^b f(x)\,dx = F(b) - F(a)$ (learn by heart)
- $\int_b^a f\,dx = -\int_a^b f\,dx$ (learn by heart)
- $\int_a^b f\,dx + \int_b^c f\,dx = \int_a^c f\,dx$ (learn by heart)
- Between curves: $\int_a^b (g - f)\,dx$, $g$ on top (learn by heart)
- $V = \pi \int_a^b f(x)^2\,dx$ (formula sheet, Higher Level)

**Postopek**
1. Find the zeros of the function or the intersections of the graphs.
2. Divide the interval at the zeros and find an antiderivative $F$.
3. On each part calculate $F(b) - F(a)$.
4. For the area add the absolute values of the parts.

**Pazi na**
- The integral is not the area if the graph crosses the axis: parts below the axis count with a minus.
- Always upper minus lower limit; $F(0)$ is not always $0$, so calculate it.
- Between curves take the higher graph minus the lower one; in $V$ the $f$ is squared.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Calculate $\int_0^{\pi/2} (3\sin x + 2\cos x)\,dx$.

**Rešitev:**

1. Antiderivative: $F(x) = -3\cos x + 2\sin x$, because $(-3\cos x + 2\sin x)' = 3\sin x + 2\cos x$.
2. Upper limit: $F\!\left(\frac{\pi}{2}\right) = -3 \cdot 0 + 2 \cdot 1 = 2$. Lower limit: $F(0) = -3 \cdot 1 + 2 \cdot 0 = -3$.
3. $\int_0^{\pi/2} (3\sin x + 2\cos x)\,dx = F\!\left(\frac{\pi}{2}\right) - F(0) = 2 - (-3) = 5$.
4. Answer: the integral equals $5$.

**Točkovanje:** 1 mark for the antiderivative $-3\cos x + 2\sin x$, 1 mark for the values $F\!\left(\frac{\pi}{2}\right) = 2$ and $F(0) = -3$, 1 mark for the result $5$.

### Question 2: shorter structured question, 8 marks, Paper 1 (no calculator)

The functions $g(x) = 4 - x^2$ and $f(x) = x + 2$ are given.

a) Calculate the coordinates of the intersections of the graphs of the functions $f$ and $g$. (2 marks)

b) Calculate the area of the region bounded by the graphs of the functions $f$ and $g$. (3 marks)

c) Calculate the area of the region bounded by the graph of the function $g$ and the $x$-axis. What fraction of this area does the region from b) take up? (3 marks)

**Rešitev:**

1. a) We rearrange the equation $4 - x^2 = x + 2$ into $x^2 + x - 2 = 0$, so $(x + 2)(x - 1) = 0$ and $x_1 = -2$, $x_2 = 1$.
2. a) $f(-2) = 0$ and $f(1) = 3$, so the intersections are $P_1(-2, 0)$ and $P_2(1, 3)$.
3. b) On $[-2, 1]$ the parabola is above the line (for example $g(0) = 4 > f(0) = 2$), so the area is $p = \int_{-2}^{1} \bigl(g(x) - f(x)\bigr)\,dx = \int_{-2}^{1} (2 - x - x^2)\,dx$.
4. b) The antiderivative is $H(x) = 2x - \frac{x^2}{2} - \frac{x^3}{3}$, so $H(1) = 2 - \frac{1}{2} - \frac{1}{3} = \frac{7}{6}$ and $H(-2) = -4 - 2 + \frac{8}{3} = -\frac{10}{3}$.
5. b) $p = H(1) - H(-2) = \frac{7}{6} + \frac{20}{6} = \frac{27}{6} = \frac{9}{2}$.
6. c) The zeros of the function $g$ are $-2$ and $2$, and between them the graph is above the $x$-axis: $p_1 = \int_{-2}^{2} (4 - x^2)\,dx = \left(4x - \frac{x^3}{3}\right)\Big|_{-2}^{2} = \frac{16}{3} - \left(-\frac{16}{3}\right) = \frac{32}{3}$.
7. c) On $[-2, 1]$ the line is above the $x$-axis, so the region from b) lies inside this region. Fraction: $\dfrac{p}{p_1} = \dfrac{9}{2} \cdot \dfrac{3}{32} = \dfrac{27}{64}$.
8. Answer: a) $P_1(-2, 0)$ and $P_2(1, 3)$; b) $p = \frac{9}{2}$; c) the area is $\frac{32}{3}$, and the region from b) takes up $\frac{27}{64}$ of this area (approximately $42\,\%$).

**Točkovanje:** a) 1 mark for the x-coordinates $-2$ and $1$, 1 mark for both intersections; b) 1 mark for the integral of the difference (upper minus lower) with limits $-2$ and $1$, 1 mark for the antiderivative, 1 mark for $p = \frac{9}{2}$; c) 1 mark for the limits $-2$ and $2$, 1 mark for $\frac{32}{3}$, 1 mark for the fraction $\frac{27}{64}$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 2 (with a calculator)

The inside of a container has the shape of the solid of revolution formed when the graph of the function $f(x) = \frac{12}{\sqrt{x}}$ on the interval $[4, 16]$ is rotated about the $x$-axis. The unit on both axes is $1\,\mathrm{cm}$.

a) Calculate the radii of both circular rims of the container and its height. (1 mark)

b) Calculate the volume of the container. Round the result to the nearest cubic centimetre. (4 marks)

c) Find the number $c$ for which the part of the container between $x = 4$ and $x = c$ has exactly half of the total volume. (3 marks)

d) Calculate the area of the axial cross-section of the container, that is, of the region between the graphs of the functions $f$ and $-f$ on the interval $[4, 16]$. (2 marks)

**Rešitev:**

1. a) $f(4) = \frac{12}{2} = 6$ and $f(16) = \frac{12}{4} = 3$, so the radii are $6\,\mathrm{cm}$ and $3\,\mathrm{cm}$; the height is $16 - 4 = 12$, that is $12\,\mathrm{cm}$.
2. b) $V = \pi \int_4^{16} f(x)^2\,dx = \pi \int_4^{16} \frac{144}{x}\,dx$.
3. b) On the interval $[4, 16]$ we have $x > 0$, so the antiderivative of $\frac{144}{x}$ is simply $144\ln x$ (without the absolute value).
4. b) $V = 144\pi(\ln 16 - \ln 4) = 144\pi\ln 4 \approx 627.14\,\mathrm{cm^3}$.
5. c) The volume of the part between $x = 4$ and $x = c$ is $\pi \int_4^{c} \frac{144}{x}\,dx = 144\pi\ln\frac{c}{4}$ and must equal $\frac{V}{2} = 72\pi\ln 4$.
6. c) It follows that $\ln\frac{c}{4} = \frac{1}{2}\ln 4 = \ln 2$, so $\frac{c}{4} = 2$ and $c = 8$.
7. d) Area of the cross-section: $p = \int_4^{16} \bigl(f(x) - (-f(x))\bigr)\,dx = 2\int_4^{16} 12x^{-1/2}\,dx = 48\sqrt{x}\,\Big|_4^{16} = 48(4 - 2) = 96$.
8. Answer: a) radii $6\,\mathrm{cm}$ and $3\,\mathrm{cm}$, height $12\,\mathrm{cm}$; b) $V \approx 627\,\mathrm{cm^3}$; c) $c = 8$; d) $p = 96\,\mathrm{cm^2}$.

**Točkovanje:** a) 1 mark for both radii and the height; b) 1 mark for the formula $V = \pi \int_4^{16} f(x)^2\,dx$ with $f(x)^2 = \frac{144}{x}$, 1 mark for the antiderivative $144\ln x$, 1 mark for $144\pi\ln 4$, 1 mark for $V \approx 627\,\mathrm{cm^3}$; c) 1 mark for the equation $144\pi\ln\frac{c}{4} = 72\pi\ln 4$, 1 mark for $\ln\frac{c}{4} = \ln 2$, 1 mark for $c = 8$; d) 1 mark for $2\int_4^{16} \frac{12}{\sqrt{x}}\,dx$, 1 mark for $96\,\mathrm{cm^2}$.

### Oral question 1

:::premisli
How do we define the definite integral with lower and upper sums, and what is its geometric meaning?
---
We divide the interval $[a, b]$ into small subintervals and above each we draw a rectangle whose height is the smallest or the largest value of the continuous function $f$ on that subinterval. The sum of the areas of these rectangles is the lower or the upper sum respectively. As we make the subintervals finer, both sums approach the same number, which is called the definite integral $\int_a^b f(x)\,dx$. If $f$ is non-negative on $[a, b]$, the definite integral is the area of the region between the graph and the $x$-axis. The integral counts parts of the graph below the $x$-axis as negative.
:::

### Oral question 2

:::premisli
Write the Newton–Leibniz formula, explain why it holds, and why we do not need the constant of integration in it.
---
If $F$ is any antiderivative of a continuous function $f$ on the interval $[a, b]$, then $\int_a^b f(x)\,dx = F(b) - F(a)$. Let $A(x)$ be the area under the graph from $a$ to $x$; when $x$ increases by a small $h$, the area increases by approximately $f(x) \cdot h$, so $A'(x) = f(x)$. The function $A$ is therefore an antiderivative of $f$ and differs from $F$ only by a constant: $A(x) = F(x) + C$. From $A(a) = 0$ it follows that $C = -F(a)$, so $\int_a^b f(x)\,dx = A(b) = F(b) - F(a)$. If we take another antiderivative $F + C$ instead of $F$, the constant cancels in the difference $\bigl(F(b) + C\bigr) - \bigl(F(a) + C\bigr)$, so we do not write it.
:::

### Oral question 3

:::premisli
(Higher Level) Derive the formula for the volume of the solid of revolution formed when the graph of a function $f$ on the interval $[a, b]$ is rotated about the $x$-axis.
---
We cut the solid of revolution into thin slices of thickness $dx$ with planes perpendicular to the $x$-axis. The slice at $x$ is approximately a cylinder with radius $\lvert f(x)\rvert$, so its volume is $\pi f(x)^2\,dx$. The volume of the solid of revolution is the sum of the volumes of all the slices, and in the limit the definite integral $V = \pi \int_a^b f(x)^2\,dx$.
:::

## Drugače: Z analogijo

Picture the odometer and the speedometer in a car. The speedometer shows $f$ and the odometer $F$: the odometer changes as fast as the speedometer shows, so $F' = f$.

How far did you drive between two moments? You do not add up speeds; you look at the odometer at the end and at the start and subtract: $F(b) - F(a)$. It does not matter whether the odometer showed $0$ or $85\,000\,\mathrm{km}$ at the start. That initial value is the constant $C$, which is lost in the subtraction.

(Higher Level) The volume of a solid of revolution is like a pile of coins of different sizes stacked into a column. Each coin is a thin cylinder; you get the volume of the column by adding up the areas of all the circles multiplied by the thickness of a coin.

## Drugače: Iz vsakdanjega življenja

A sports watch with GPS records your speed every second. It calculates the distance by multiplying each speed by one second and adding up all the products. This is the sum of rectangles of width $1\,\mathrm{s}$ from the explanation. For running the accuracy is good enough, because the speed hardly changes in one second.

A cycling app calculates the energy used in a similar way: power in watts times time, added up every second. Energy is the area under the power graph.

(Higher Level) You do not have to look far for solids of revolution either: a glass, a vase or a cup for the winner of a tournament is made on a lathe, which rotates the outline about an axis. You calculate the amount of water that goes into the cup with $V = \pi \int_a^b f(x)^2\,dx$, where $f$ is the inner outline.

## Preveri se

? A coach has the graph of a cyclist's speed $v(t)$ in $\mathrm{m/s}$ for the first minute of a race. What does the number $\int_0^{60} v(t)\,dt$ tell you?
- The cyclist's average speed in the first minute.
~ The average speed is this integral divided by $60\,\mathrm{s}$. The integral itself has the unit $\mathrm{m/s} \cdot \mathrm{s} = \mathrm{m}$.
+ The distance the cyclist covers in the first minute.
- The cyclist's acceleration at the end of the first minute.
~ Acceleration is the derivative of velocity, not the integral. Integration goes the other way: from velocity to distance.
- The highest speed the cyclist reaches.
~ You would find the highest speed with the derivative ($v' = 0$) and by checking the endpoints. The integral adds up all the speeds multiplied by time.
> The integral of speed over time is the area under the graph $v(t)$, and its unit is $\mathrm{m/s} \cdot \mathrm{s} = \mathrm{m}$: this is the distance covered.

? Put the integrals $I_1 = \int_0^1 x\,dx$, $I_2 = \int_0^1 x^2\,dx$ and $I_3 = \int_0^1 x^3\,dx$ in order from the smallest to the largest.
- $I_1 < I_2 < I_3$
~ A higher power is not larger: for $0 < x < 1$ we have $x^3 < x^2 < x$, because multiplying by a number less than $1$ makes things smaller.
+ $I_3 < I_2 < I_1$
- All three are equal, because they have the same limits.
~ Equal limits mean a region of equal width, but the heights of the graphs are different.
> On $(0, 1)$ the graph of $x^3$ lies below the graph of $x^2$, and that below the graph of $x$. Indeed: $I_3 = \frac{1}{4}$, $I_2 = \frac{1}{3}$, $I_1 = \frac{1}{2}$.

? (Higher Level) What happens to the volume of a solid of revolution if you double all the values of the function $f$ (the outline is twice as far from the axis) while the limits stay the same?
- It doubles.
~ That would be so for the area under the graph. For a solid of revolution there is $f^2$ under the integral, not $f$.
+ It becomes four times as large.
- It becomes eight times as large.
~ It would become eight times as large if you also doubled the length of the solid (all three dimensions). Here the length does not change.
> $V = \pi \int_a^b \bigl(2f(x)\bigr)^2\,dx = 4\pi \int_a^b f(x)^2\,dx$: each slice has twice the radius and therefore four times the area.

? (no calculator) What is $\int_1^3 2x\,dx$?
= 8 | 0
~ -8 | You subtracted in the wrong order, $F(1) - F(3)$. The correct order is upper minus lower.
~ 9 | That is only $F(3)$. You still have to subtract the value at the lower limit, $F(1) = 1$.
~ 4 | That is a rectangle with height $f(1) = 2$ and width $2$. But the function is increasing on the interval, so the region is larger.
> $F(x) = x^2$, so $\int_1^3 2x\,dx = 9 - 1 = 8$.

? What is the area of the region between the graph $f(x) = x^2 - 1$ and the $x$-axis on the interval $[0, 2]$?
- $\frac{2}{3}$
~ That is $\int_0^2 f(x)\,dx$. Since the graph is below the axis on $[0, 1]$, this part is subtracted from the part above the axis.
- $\frac{4}{3}$
~ That is only the part above the axis, on $[1, 2]$. You forgot the region below the axis on $[0, 1]$.
+ $2$
- $-\frac{2}{3}$
~ That is only the integral on $[0, 1]$, which is negative. An area cannot be negative.
> The zero is $x = 1$. $\int_0^1 (x^2 - 1)\,dx = -\frac{2}{3}$, $\int_1^2 (x^2 - 1)\,dx = \frac{4}{3}$. The area is $\frac{2}{3} + \frac{4}{3} = 2$.

? (no calculator) It is known that $\int_0^4 f(x)\,dx = 10$ and $\int_0^1 f(x)\,dx = 3$. What is $\int_4^1 f(x)\,dx$?
= -7 | 0
~ 7 | That is $\int_1^4 f(x)\,dx$. The limits are swapped, so the sign changes.
~ 13 | Do not add the integrals: from $\int_0^1 f\,dx + \int_1^4 f\,dx = \int_0^4 f\,dx$ it follows that $\int_1^4 f\,dx = 10 - 3$.
~ -13 | Do not add the integrals: first subtract $10 - 3$, then change the sign.
> Additivity: $\int_1^4 f(x)\,dx = 10 - 3 = 7$. Swapping the limits: $\int_4^1 f(x)\,dx = -7$.

<<RACUN
integral: 3*sin(x)+2*cos(x) | x | 0 | pi/2 | 5
resi: 4-x^2=x+2 | x | -2, 1
integral: (4-x^2)-(x+2) | x | -2 | 1 | 9/2
vrednost: 2-1/2-1/3 | 7/6
vrednost: -4-2+8/3 | -10/3
integral: 4-x^2 | x | -2 | 2 | 32/3
vrednost: (9/2)/(32/3) | 27/64
integral: pi*(12/sqrt(x))^2 | x | 4 | 16 | 144*pi*ln(4)
vrednost: 144*pi*ln(4) | 627.14
resi: 144*pi*ln(c/4)=72*pi*ln(4) | c | 8
integral: 2*12/sqrt(x) | x | 4 | 16 | 96
vrednost: 10-4 | 6
vrednost: -(3*10-2*6) | -18
integral: -x | x | -1 | 0 | 1/2
integral: x | x | 0 | 2 | 2
vrednost: 1/2+2 | 5/2
vrednost: -(10-3) | -7
>>

:::simboli
f | integrand (the function under the integral) | | | height of the graph above the point $x$
x | independent variable | | |
a | lower limit of the integral | | |
b | upper limit of the integral | | |
F | antiderivative of the integrand | F' = f | |
V | volume of the solid of revolution | V = \pi \int_a^b f(x)^2\,dx | cm^3 |
\pi | the number pi | | – | the ratio of the circumference of a circle to its diameter
s | distance | s = \int v(t)\,dt | m |
v | speed | | m/s |
t | time | | s |
G | antiderivative of $f(x)^2$ | G' = f^2 | |
p | area of the region | | |
g | the function with the upper graph for the area between curves | | | in linearity, the second function under the integral
c | the third limit in additivity | | | in Matura Question 3, the required upper limit of the part of the container
k | constant (constant factor or constant integrand) | | |
A | area under the graph from $a$ to $x$ | A' = f | |
d | symbol in $dx$ (variable of integration $x$) | | | $dx$ is the width of a thin rectangle
:::
