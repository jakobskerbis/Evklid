---
izvirnik: 6ed3d7aad0cd
stanje: preverjeno
demo: graf
avtor: AI
---

## Zakaj se tega učimo

On a clear spring day, a school weather station measured the air temperature. The values are simplified to make the calculations easier:

| time | temperature |
|---|---|
| 8.00 | $11\,^\circ\text{C}$ |
| 12.00 | $19\,^\circ\text{C}$ |
| 16.00 | $19\,^\circ\text{C}$ |
| 20.00 | $11\,^\circ\text{C}$ |

Your classmate Jaka claims: “The highest temperature of the day was $19\,^\circ\text{C}$, at 12:00 or at 16:00. We did not measure anything higher.” Is he right?

:::risba graf
opis: Four temperature measurements as points in the coordinate system: (8, 11), (12, 19), (16, 19) and (20, 11). The points at 12:00 and 16:00 are at the same height, at 19 °C; there is no measurement between them.
x: 6 .. 22 | 2 | time
y: 0 .. 24 | 4 | °C
točka: 8; 11 | (8, 11) | desno
točka: 12; 19 | (12, 19) | nad levo
točka: 16; 19 | (16, 19) | nad desno
točka: 20; 11 | (20, 11) | levo
podnapis: Weather station measurements: what was happening between 12:00 and 16:00?
:::

The points lie on a curve that rises, reaches a peak and then falls again. This kind of behaviour is described well by a **parabola**, the graph of a **quadratic function**. Its peak or lowest point is called the **vertex**. Once you know how to find it, you will be able to answer Jaka. A basketball also flies along a parabola (Example 2).

## Razlaga

**1. Definition.** A quadratic function is a function with the rule

$$f(x) = ax^2 + bx + c, \qquad a, b, c \in \mathbb{R},\ a \ne 0.$$

The number $a$ is the **leading coefficient**, $b$ the **linear coefficient** and $c$ the **constant term**. The condition $a \ne 0$ is necessary: with $a = 0$ we get a linear function. The domain is $\mathbb{R}$.

*Preveri:* is $f(x) = (x - 1)^2 - x^2$ a quadratic function? (No: the $x^2$ term cancels out, leaving $f(x) = -2x + 1$.)

**2. The basic parabola.** The simplest quadratic function is $f(x) = x^2$:

| $x$ | $x^2$ |
|---|---|
| $-3$ | $9$ |
| $-2$ | $4$ |
| $-1$ | $1$ |
| $0$ | $0$ |
| $1$ | $1$ |
| $2$ | $4$ |
| $3$ | $9$ |

The values at $x$ and $-x$ are equal, so the graph is symmetric about the $y$-axis (we call such a function even). The vertex is the origin $(0, 0)$, the lowest point of the graph.

**3. The effect of the coefficient $a$.**

- $a > 0$: the parabola opens **upwards**, the vertex is the lowest point (minimum).
- $a < 0$: the parabola opens **downwards**, the vertex is the highest point (maximum).
- $|a| > 1$: the parabola is narrower than $y = x^2$; $|a| < 1$: the parabola is wider.

Why? Multiplying by $a$ multiplies every value of the function: instead of $1$, $4$, $9$ from the table, with $a = 2$ we get the values $2$, $8$, $18$. This is a stretch in the direction of the $y$-axis. In the picture $a = 2$: the marked point $(1, a)$ (where $a$ can also be a decimal number) is at twice the height of the dashed parabola $y = x^2$, so the graph is narrower. In the app, move the slider $a$ below the picture and watch this point: at $a = 0.5$ it is at half the height and the graph is wider; at $a = -1$ it is below the $x$-axis and the graph is reflected. At $a = 0$ the parabola disappears into a horizontal line, which is why the definition requires $a \ne 0$. The vertex stays at the origin all the time.

:::risba graf
opis: The graph of the function y = ax² and, for comparison, the dashed parabola y = x², both with the vertex at the origin. In the app, a is changed with a slider from −3 to 3; the chosen value is a = {a}. The point (1, {a}) is marked on the graph.
x: -4 .. 4
y: -6 .. 6
enako: da
drsnik: a | -3 .. 3 | 0,5 | 2 | leading coefficient a
f: x^2 | siva črtkano
f: a*x^2 | modra
črta: 1; a -> 3,6; a | siva črtkano
točka: 1; a | | | oranžna
napis: 2,9; a + 0,45*(4*a + 1)/abs(4*a + 1) | (1; {a}) | sredina
podnapis: y = ax² with a = {a}; the point (1, {a}) is marked, y = x² is dashed
:::

*Preveri:* is $y = -0.5x^2$ narrower or wider than $y = x^2$? (Wider, because $|a| = 0.5 < 1$; it opens downwards.)

**4. Three forms.**

- **standard form** $f(x) = ax^2 + bx + c$: we can immediately read off the intersection with the $y$-axis, the point $(0, c)$;
- **vertex form** $f(x) = a(x - p)^2 + q$: we can immediately read off the vertex $T(p, q)$;
- **factorised form** $f(x) = a(x - x_1)(x - x_2)$: we can immediately read off the zeros $x_1$ and $x_2$.

In all three forms $a$ is the same number. The factorised form exists in the real numbers only if the function has real zeros.

The same function can have all three forms, for example $x^2 - 2x - 3 = (x - 1)^2 - 4 = (x + 1)(x - 3)$. In the picture each form shows its own points: the standard form shows the intersection $(0, -3)$, the vertex form the vertex $T(1, -4)$, and the factorised form the zeros $-1$ and $3$.

:::risba graf
opis: The parabola y = x² − 2x − 3 with marked points: the intersection with the y-axis (0, −3), the vertex T(1, −4) and the zeros (−1, 0) and (3, 0).
x: -4 .. 6
y: -6 .. 6 | 2
f: x^2 - 2*x - 3 | modra
točka: 0; -3 | (0, −3) | levo
točka: 1; -4 | T(1, −4) | pod desno
točka: -1; 0 | −1 | pod levo | oranžna
točka: 3; 0 | 3 | pod desno | oranžna
podnapis: One parabola, three forms: each immediately shows different points
:::

*Preveri:* what can you immediately read off from $f(x) = 3(x + 1)(x - 4)$? (The zeros $-1$ and $4$.)

**5. The vertex.** We get the graph of the function $f(x) = a(x - p)^2 + q$ by translating the parabola $y = ax^2$ by $p$ in the direction of the $x$-axis and by $q$ in the direction of the $y$-axis. The vertex is $T(p, q)$, and the **axis of symmetry** is the vertical line $x = p$. Watch the sign: in $(x - 2)^2$ we have $p = 2$, but in $(x + 2)^2 = (x - (-2))^2$ we have $p = -2$.

But where is the vertex if the function is in standard form? Let's try it with $f(x) = x^2 - 6x + 5$. At $x = 0$ we have $f(0) = 5$. We get the same value again where $x^2 - 6x = x(x - 6)$ is once more equal to $0$, that is, at $x = 6$. The points $(0, 5)$ and $(6, 5)$ are at the same height, so the axis of symmetry lies halfway between them, at $x = 3$. The vertex is $T(3, f(3)) = T(3, -4)$.

:::risba graf
opis: The parabola y = x² − 6x + 5. The points (0, 5) and (6, 5) are at the same height and are joined by a dashed horizontal line. Halfway between them is the dashed vertical axis of symmetry x = 3, with the vertex T(3, −4) on it.
x: -2 .. 8
y: -6 .. 8 | 2
f: x^2 - 6*x + 5 | modra
črta: 0; 5 -> 6; 5 | oranžna črtkano
črta: 3; -6 -> 3; 8 | siva črtkano
napis: 3; 7 | x = 3 | desno
točka: 0; 5 | (0, 5) | levo | oranžna
točka: 6; 5 | (6, 5) | desno | oranžna
točka: 3; -4 | T(3, −4) | pod desno
podnapis: The axis x = 3 is halfway between the two points at the same height
:::

The conclusion is valid because the graph really is a translated parabola $y = x^2$: $x^2 - 6x + 5 = (x^2 - 6x + 9) - 9 + 5 = (x - 3)^2 - 4$. That this holds for every quadratic function is shown by completing the square (in the section “More precisely”).

We reason in the same way in general, in two steps:

- The expression $ax^2 + bx = x(ax + b)$ equals $0$ at $x = 0$ and at $x = -\dfrac{b}{a}$; at both of these the value of the function is $c$.
- The axis is halfway between these two numbers (when $b = 0$ they coincide at $x = 0$, where the vertex is). For the throw in Example 2 they are $0$ and $4.8$, and the midpoint is $2.4$.

So

$$p = -\frac{b}{2a}, \qquad q = f(p).$$

If we describe the temperature from the introduction with a parabola, the equal values at 12:00 and 16:00 are equally far from the axis, so the axis is at 14:00. Since the measurements at 8:00 and 20:00 are lower, the parabola opens downwards and its peak is there, so at that time it was warmer than $19\,^\circ\text{C}$. According to this model Jaka is wrong; you will calculate how warm it was in Example 3.

:::premisli
We translate the parabola $y = 2x^2$ so that its vertex is $T(-1, 4)$. Predict without calculating: does the new parabola cross the $x$-axis?
---
It does not. Since $a = 2 > 0$, the parabola opens upwards and the vertex is its lowest point. It lies at $y = 4$, above the $x$-axis, so the whole graph is above the axis.
:::

*Preveri:* where is the vertex of $f(x) = x^2 - 4x + 1$? ($p = 2$, $q = f(2) = 4 - 8 + 1 = -3$, so $T(2, -3)$.)

In the simulation below (“Quadratic function in vertex form”), set p = 2. Notice that the parabola moves to the right, although the bracket says $x - 2$. Then change q: the vertex $T(p, q)$ moves vertically. With a negative a the parabola turns to open downwards, but the vertex stays in place.

**6. Zeros.** A zero is a value $x$ for which $f(x) = 0$; there the graph crosses or touches the $x$-axis. The general formula comes in the lesson Quadratic equation; for now we look for zeros in two ways:

- **from the vertex form**: we solve $a(x - p)^2 + q = 0$, that is $(x - p)^2 = -\dfrac{q}{a}$, and take square roots (do not forget the $\pm$);
- **by factorising**, as you know from the first year of secondary school: $x^2 - 5x + 6 = (x - 2)(x - 3)$, the zeros are $2$ and $3$. When $a \ne 1$, first take out $a$: $2x^2 - 10x + 12 = 2(x^2 - 5x + 6)$.

From the position of the vertex and the direction in which the parabola opens, you can see how many real zeros there are: if $a$ and $q$ have different signs, there are two; if $q = 0$, there is one (a double zero, the vertex lies on the $x$-axis); if $a$ and $q$ have the same sign, there are no real zeros. With a double zero the factorised form is $f(x) = a(x - x_1)^2$.

In the picture $a = 1$, $p = 1$ and $q = -4$, the same parabola as in point 4: the vertex $T(1, -4)$ lies below the $x$-axis, and the zeros $x_1 = -1$ and $x_2 = 3$ (the points on the $x$-axis) are equally far from the dashed axis. They are written below the picture; equal numbers mean a double zero, while the sign “/” means that there are no real zeros or that the graph at $a = 0$ is a horizontal line without a vertex. In the app, try this:

1. Raise $q$ towards $0$: the zeros move closer to each other, at $q = 0$ they merge at the vertex (only the point T remains in the picture), and at $q > 0$ they disappear.
2. Set $a = -1$: the zeros come back, because the arms now go down towards the axis.
3. Move $p$: the zeros travel together with the axis, and the distance between them stays the same.

:::risba graf
opis: The graph of the function y = a(x − p)² + q; when a ≠ 0 it is a parabola with the vertex T({p}, {q}) and the dashed axis of symmetry x = {p}, the vertex is marked T and the zeros are points on the x-axis; when a = 0 the graph is a horizontal line without a vertex or an axis. In the app, a, p and q are changed with sliders; the chosen values are a = {a}, p = {p} and q = {q}. The zeros are {p - sqrt(-q/a)} and {p + sqrt(-q/a)}; equal numbers mean a double zero, “/” means that there are no real zeros or the graph is not a parabola.
x: -6 .. 6 | 2
y: -6 .. 6 | 2
enako: da
drsnik: a | -2 .. 2 | 0,5 | 1 | leading coefficient a
drsnik: p | -2 .. 2 | 1 | 1 | first coordinate of the vertex p
drsnik: q | -4 .. 4 | 1 | -4 | second coordinate of the vertex q
f: a*(x - p)^2 + q | modra
črta: p + 0/a; -6 -> p + 0/a; 6 | siva črtkano
točka: p - sqrt(-q/a); 0 | | | oranžna
točka: p + sqrt(-q/a); 0 | | | oranžna
točka: p + 0/a; q
napis: p + 0,45; q - 0,6*a/abs(a) | T | sredina
podnapis: a = {a}, p = {p}, q = {q}; zeros: {p - sqrt(-q/a)} and {p + sqrt(-q/a)}
:::

:::premisli
The functions $f(x) = -2(x - 1)^2 + 8$ and $g(x) = 2(x - 1)^2 + 8$ have the same vertex. Predict where the graph of $f$ crosses the $x$-axis, and explain why the graph of $g$ does not cross the axis.
---
Both have the vertex $T(1, 8)$ above the $x$-axis. The parabola $f$ opens downwards, its arms go down and cross the $x$-axis twice, at $x = -1$ and $x = 3$. The parabola $g$ opens upwards and the vertex is its lowest point, so the whole graph is above the axis.
:::

*Preveri:* what are the zeros of $f(x) = (x - 1)^2 - 3$? (From $x - 1 = \pm\sqrt{3}$ it follows that $x_1 = 1 - \sqrt{3}$ and $x_2 = 1 + \sqrt{3}$; zeros are not always integers.)

**7. Properties.** For $a > 0$ the function is decreasing on the interval $(-\infty, p]$ and increasing on $[p, \infty)$, and the range is $[q, \infty)$. For $a < 0$ it is the other way round: it is increasing on $(-\infty, p]$, decreasing on $[p, \infty)$, and the range is $(-\infty, q]$. You can see this in the drawing in Example 1: the graph falls until $x = 1$, then rises, and the smallest value is $-8$.

*Preveri:* what is the range of $f(x) = -(x - 2)^2 + 9$? ($(-\infty, 9]$, because $a < 0$.)

**8. Finding the rule from data.** Choose the form according to the data: vertex and a point → vertex form (Example 4), zeros and a point → factorised form, three points → standard form. Each point gives an equation for $a$, $b$ and $c$. With $(0, 3)$, $(1, 2)$ and $(2, 5)$ we have $c = f(0) = 3$. From $f(1) = a + b + 3 = 2$ it follows that $a + b = -1$, and from $f(2) = 4a + 2b + 3 = 5$ that $2a + b = 1$. We subtract: $a = 2$, so $b = -3$ and $f(x) = 2x^2 - 3x + 3$.

## Rešeni primeri

### Example 1 (easier)

The function $f(x) = 2(x - 1)^2 - 8$ is given. Write down the vertex, the direction in which the parabola opens, the intersection with the $y$-axis, the zeros and the range.

**Podatki:** the rule in vertex form $f(x) = 2(x - 1)^2 - 8$, so $a = 2$, $p = 1$, $q = -8$
**Iščemo:** the vertex $T$, the direction of opening, the intersection with the $y$-axis, the zeros $x_1$, $x_2$, the range $Z_f$

:::formula
Vertex form $f(x) = a(x - p)^2 + q$, vertex $T(p, q)$; zeros from $f(x) = 0$
:::

**Rešitev:**

1. Vertex: $T(1, -8)$. Since $a = 2 > 0$, the parabola opens upwards and is narrower than $y = x^2$.
2. Intersection with the $y$-axis: $f(0) = 2(0 - 1)^2 - 8 = 2 - 8 = -6$, so the point $(0, -6)$.
3. Zeros: $2(x - 1)^2 - 8 = 0$, $(x - 1)^2 = 4$, $x - 1 = \pm 2$. We get $x_1 = -1$ and $x_2 = 3$.
4. Check: $f(3) = 2 \cdot 4 - 8 = 0$ and $f(-1) = 2 \cdot 4 - 8 = 0$. The zeros are symmetric about the axis $x = 1$.
5. Range: the smallest value is $q = -8$, so $Z_f = [-8, \infty)$.
6. For the graph we also add the mirror image of the intersection in the axis $x = 1$, the point $(2, -6)$, and draw the parabola through all five points.
7. Answer: vertex $T(1, -8)$, opens upwards, intersection $(0, -6)$, zeros $-1$ and $3$, $Z_f = [-8, \infty)$.

:::risba graf
opis: The parabola y = 2(x − 1)² − 8 through five points: the vertex T(1, −8), the zeros (−1, 0) and (3, 0), the intersection with the y-axis (0, −6) and its mirror image (2, −6). The dashed axis of symmetry is x = 1.
x: -3 .. 5
y: -10 .. 6 | 2
f: 2*(x - 1)^2 - 8 | modra
črta: 1; -10 -> 1; 6 | siva črtkano
točka: 1; -8 | T(1, −8) | pod desno
točka: -1; 0 | −1 | pod levo | oranžna
točka: 3; 0 | 3 | pod desno | oranžna
točka: 0; -6 | (0, −6) | levo
točka: 2; -6 | (2, −6) | desno
podnapis: Five points for the graph: the vertex, the zeros, the intersection with the y-axis and its mirror image
:::

### Example 2 (medium): a free throw

A basketball player takes a free throw. According to FIBA rules, the hoop is $3.05\,\text{m}$ above the floor. The free-throw line is $4.225\,\text{m}$ in front of the centre of the hoop; the outstretched arms reach a little more than $0.2\,\text{m}$ over the line, so the ball leaves the hands $4\,\text{m}$ in front of the centre of the hoop, at a height of $2.25\,\text{m}$. Its height in metres is described by the model $h(x) = -0.25x^2 + 1.2x + 2.25$, where $x$ is the horizontal distance from the point of the throw in metres. Where is the ball at its highest, and how high is it there? At which $x$ is it at the height of the hoop?

**Podatki:** $h(x) = -0.25x^2 + 1.2x + 2.25$, so $a = -0.25$, $b = 1.2$, $c = 2.25$; height of the hoop $3.05\,\text{m}$, centre of the hoop at $x = 4\,\text{m}$
**Iščemo:** the vertex $T(p, q)$, the vertex form and the distances $x$ at which $h(x) = 3.05$

:::formula
$p = -\dfrac{b}{2a}$, $q = h(p)$, $h(x) = a(x - p)^2 + q$
:::

**Rešitev:**

1. First coordinate of the vertex: $p = -\dfrac{1.2}{2 \cdot (-0.25)} = 2.4$.
2. Second coordinate: $q = h(2.4) = -0.25 \cdot 2.4^2 + 1.2 \cdot 2.4 + 2.25 = 3.69$. Since $a < 0$, the vertex is the highest point.
3. Vertex form: $h(x) = -0.25(x - 2.4)^2 + 3.69$. Check with the constant term: $h(0) = -0.25 \cdot 5.76 + 3.69 = 2.25$, the height at which the ball is released.
4. Height of the hoop: the equation $-0.25(x - 2.4)^2 + 3.69 = 3.05$ gives $(x - 2.4)^2 = 2.56$, so $x - 2.4 = \pm 1.6$. The solutions are $x = 0.8$ and $x = 4$, symmetric about the axis $x = 2.4$.
5. At $x = 0.8$ the ball is still rising (the function is increasing on $[0, 2.4]$), while at $x = 4$ it is falling: from the vertex it drops by $3.69 - 3.05 = 0.64\,\text{m}$ and falls into the basket from above.
6. Answer: the ball is at its highest $2.4\,\text{m}$ from the point of the throw, at a height of $3.69\,\text{m}$. It is at the height of the hoop at $0.8\,\text{m}$ and at $4\,\text{m}$, where it falls through the hoop.

:::risba graf
opis: The path of the ball as a parabola from the point of the throw (0, 2.25) through the vertex T(2.4, 3.69) to the hoop at the point (4, 3.05). The dashed horizontal line at the height of the hoop, 3.05 m, already crosses the parabola at the point (0.8, 3.05). The horizontal axis is the distance from the point of the throw in metres, the vertical axis is the height in metres.
x: 0 .. 5 | 1 | x (m)
y: 0 .. 5 | 1 | h (m)
enako: da
f: -0,25*x^2 + 1,2*x + 2,25 | modra | 0 .. 4
črta: 0; 3,05 -> 4; 3,05 | oranžna črtkano
točka: 0; 2,25 | throw | desno
točka: 2,4; 3,69 | T(2,4; 3,69) | nad
točka: 0,8; 3,05 | (0,8; 3,05) | pod desno | oranžna
točka: 4; 3,05 | hoop | desno | oranžna
podnapis: The ball is at its highest 2.4 m from the point of the throw, 1.6 m before the basket
:::

### Example 3 (harder): the warmest time of the day

We describe the temperature from the introduction between 8:00 and 20:00 with a quadratic function $f(t)$, where $t$ is the time of day in hours and $f(t)$ is the temperature in $^\circ\text{C}$. Calculate when the temperature was highest and what it was, and when it was $16\,^\circ\text{C}$.

**Podatki:** $f(8) = 11$, $f(12) = 19$, $f(16) = 19$, $f(20) = 11$ ($t$ in hours, $f(t)$ in $^\circ\text{C}$); the temperature we are looking for $16\,^\circ\text{C}$
**Iščemo:** the vertex $T(p, q)$, the coefficient $a$ and the times when $f(t) = 16$

:::formula
$f(t) = a(t - p)^2 + q$; equal values $f(t_1) = f(t_2)$ lie symmetrically about the axis: $p = \dfrac{t_1 + t_2}{2}$
:::

**Rešitev:**

1. Since $f(12) = f(16)$, the axis of symmetry is halfway between them: $p = \dfrac{12 + 16}{2} = 14$.
2. So $f(t) = a(t - 14)^2 + q$. The point $(12, 19)$ gives the equation $4a + q = 19$, and the point $(8, 11)$ gives the equation $36a + q = 11$.
3. We subtract the second equation from the first: $-32a = 8$, so $a = -0.25$. Then $q = 19 - 4 \cdot (-0.25) = 20$.
4. The model is $f(t) = -0.25(t - 14)^2 + 20$. Check with the fourth measurement: $f(20) = -0.25 \cdot 36 + 20 = 11$.
5. Temperature $16\,^\circ\text{C}$: $-0.25(t - 14)^2 + 20 = 16$, so $(t - 14)^2 = 16$ and $t - 14 = \pm 4$. We get $t = 10$ and $t = 18$.
6. Answer: according to the model it was warmest at 14:00, $20\,^\circ\text{C}$, so Jaka is not right; it was $16\,^\circ\text{C}$ at 10:00 and at 18:00.
7. The limits of the model: it holds only between 8:00 and 20:00. For midnight it would give $f(0) = -0.25 \cdot 196 + 20 = -29$, that is, a nonsensical $-29\,^\circ\text{C}$. On a clear day the real temperature is also usually highest between 14:00 and 16:00, but it does not follow a parabola exactly.

:::risba graf
opis: A parabola through the four measurements (8, 11), (12, 19), (16, 19) and (20, 11) with the vertex T(14, 20) on the dashed axis of symmetry at 14:00. The dashed horizontal line at 16 °C crosses the parabola at 10:00 and 18:00.
x: 6 .. 22 | 2 | time
y: 0 .. 24 | 4 | °C
f: -0,25*(x - 14)^2 + 20 | modra | 8 .. 20
črta: 14; 0 -> 14; 24 | siva črtkano
črta: 10; 16 -> 18; 16 | oranžna črtkano
točka: 8; 11
točka: 12; 19
točka: 16; 19
točka: 20; 11
točka: 14; 20 | T(14, 20) | nad desno
točka: 10; 16 | (10, 16) | nad levo | oranžna
točka: 18; 16 | (18, 16) | nad desno | oranžna
podnapis: The peak lies between the measurements at 12:00 and 16:00, higher than both
:::

### Example 4: your turn

A parabola has its vertex at the point $T(3, -2)$ and passes through the point $A(1, 6)$. Write down the rule of the quadratic function in vertex, standard and factorised form.

**Podatki:** vertex $T(3, -2)$, so $p = 3$, $q = -2$; a point on the graph $A(1, 6)$, so $f(1) = 6$
**Iščemo:** the coefficient $a$ and the rule $f(x)$ in all three forms

:::formula
$f(x) = a(x - p)^2 + q$; the coordinates of a point on the graph satisfy the rule: $f(1) = 6$
:::

**Rešitev:**

1. We substitute the vertex: $f(x) = a(x - 3)^2 - 2$.
2. We substitute the point $A$: $6 = a(1 - 3)^2 - 2 = 4a - 2$, so $4a = 8$ and $a = 2$.
3. Vertex form: $f(x) = 2(x - 3)^2 - 2$.
4. Standard form: $2(x^2 - 6x + 9) - 2 = 2x^2 - 12x + 18 - 2 = 2x^2 - 12x + 16$.
5. Your turn: use the vertex form to find the zeros and write down the factorised form.

:::premisli
What are the zeros, and what is the factorised form?
---
From $2(x - 3)^2 = 2$ it follows that $(x - 3)^2 = 1$ and $x - 3 = \pm 1$, so $x_1 = 2$ and $x_2 = 4$. The factorised form is $f(x) = 2(x - 2)(x - 4)$. Check: $f(1) = 2 \cdot (-1) \cdot (-3) = 6$.
:::

## Pogoste napake

- **The wrong sign in the vertex.** In $f(x) = (x + 3)^2 - 1$ the vertex is not $(3, -1)$. Reason: the vertex form contains $x - p$, so $x + 3 = x - (-3)$ and $p = -3$. Correct: $T(-3, -1)$. Check: at $x = p$ the bracket equals $0$.
- **Confusing $c$ and $q$.** The constant term $c$ is the value of the function at $x = 0$, not at the vertex. For the throw at the basket in Example 2, $c = 2.25$ is the height from which the ball is released, while the highest point is $q = 3.69$. Reason for the confusion: when $b = 0$ they are equal. Correct: always calculate $q$ as $f(p)$.
- **Forgetting the $\pm$ when taking square roots.** From $(x - 1)^2 = 4$ some people get only $x = 3$. Reason: the equation $(x - 1)^2 = 4$ has two solutions for the bracket: $2$ and $-2$. Correct: $x - 1 = \pm 2$, so $x = 3$ or $x = -1$.
- **An error in $p = -\dfrac{b}{2a}$.** In $f(x) = 2x^2 - 12x + 16$ we have $b = -12$, so $p = -\dfrac{-12}{4} = 3$, not $-3$. Correct: substitute $b$ with its sign, in brackets.
- **$-x^2$ and $(-x)^2$.** With $f(x) = -x^2 + 4x + 5$ we have $f(-1) = -(-1)^2 - 4 + 5 = -1 - 4 + 5 = 0$, not $1 - 4 + 5 = 2$. Reason: we square first and only then apply the minus in front of the term.

## Povzetek

- **Quadratic function**: $f(x) = ax^2 + bx + c$, $a \ne 0$; the graph is a **parabola**.

**Vertex form** (vertex $T(p, q)$, axis of symmetry $x = p$):

$$f(x) = a(x - p)^2 + q$$

| | $a > 0$ | $a < 0$ |
|:-:|:-:|:-:|
| opens | upwards | downwards |
| vertex | minimum | maximum |
| $Z_f$ | $[q, \infty)$ | $(-\infty, q]$ |
| $x < p$ | decreasing | increasing |
| $x > p$ | increasing | decreasing |

**From the standard form:**

$$p = -\frac{b}{2a}, \quad q = f(p)$$

- The intersection with the $y$-axis is $(0, c)$.

**Factorised form** (the zeros are the solutions of the equation $f(x) = 0$):

$$f(x) = a(x - x_1)(x - x_2)$$

- $a$ and $q$ have different signs: **two** real zeros.
- $q = 0$: **one** zero.
- $a$ and $q$ have the same sign: **no** real zeros.

The zeros (and every pair of points at the same height) lie symmetrically about the axis:

$$p = \frac{x_1 + x_2}{2}$$

## Ponovitev

**Formule**
- $f(x) = a(x - p)^2 + q$, vertex $T(p, q)$ (learn by heart)
- $p = -\dfrac{b}{2a}$, $\;q = f(p)$ (learn by heart)
- $f(x) = a(x - x_1)(x - x_2)$ (learn by heart)
- $p = \dfrac{x_1 + x_2}{2}$ (learn by heart)
- $a > 0$: $Z_f = [q, \infty)$; $a < 0$: $Z_f = (-\infty, q]$ (learn by heart)

**Postopek**
1. Use the sign of $a$ to find out whether the parabola opens upwards or downwards.
2. Calculate the vertex: $p$ and $q = f(p)$.
3. You get the zeros from the equation $f(x) = 0$.
4. The intersection with the $y$-axis is $(0, c)$.
5. Draw the parabola and write down the range.

**Pazi na**
- In $(x + 3)^2$ we have $p = -3$: the vertex form contains $x - p$.
- $c$ is the value at $x = 0$, not at the vertex: $q = f(p)$.
- In $p = -\dfrac{b}{2a}$, substitute $b$ with its sign, in brackets.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

The graph of the quadratic function $f$ crosses the $x$-axis at the points $(-1, 0)$ and $(5, 0)$, and the $y$-axis at the point $(0, 10)$. Write down the rule of the function $f$ in standard form.

**Rešitev:**

1. The zeros are $-1$ and $5$, so the factorised form is $f(x) = a(x + 1)(x - 5)$.
2. From $f(0) = 10$ it follows that $a \cdot 1 \cdot (-5) = 10$, so $-5a = 10$ and $a = -2$.
3. $f(x) = -2(x + 1)(x - 5) = -2(x^2 - 4x - 5) = -2x^2 + 8x + 10$.
4. Answer: $f(x) = -2x^2 + 8x + 10$.

**Točkovanje:** 1 mark for the factorised form $a(x + 1)(x - 5)$, 1 mark for $a = -2$, 1 mark for the standard form $-2x^2 + 8x + 10$.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The function $f(x) = -x^2 - 2x + 3$ is given.

a) Calculate the coordinates of the vertex and write down the rule of the function in vertex form. (2 marks)
b) Calculate the zeros and the intersection of the graph with the $y$-axis. Then draw the graph of the function $f$. (3 marks)
c) Write down the range of the function $f$ and the interval on which the function is increasing. (2 marks)

**Rešitev:**

1. a) $a = -1$, $b = -2$, so $p = -\dfrac{-2}{2 \cdot (-1)} = -1$ and $q = f(-1) = -1 + 2 + 3 = 4$. The vertex is $T(-1, 4)$.
2. a) Vertex form: $f(x) = -(x + 1)^2 + 4$.
3. b) From $-(x + 1)^2 + 4 = 0$ it follows that $(x + 1)^2 = 4$ and $x + 1 = \pm 2$, so $x_1 = -3$ and $x_2 = 1$.
4. b) $f(0) = 3$, the intersection with the $y$-axis is $(0, 3)$; its mirror image in the axis $x = -1$ is $(-2, 3)$.
5. b) Graph: a parabola opening downwards ($a < 0$) through the points $(-3, 0)$, $(-2, 3)$, $T(-1, 4)$, $(0, 3)$ and $(1, 0)$, symmetric about the line $x = -1$.
6. c) Since $a < 0$, $q = 4$ is the largest value: $Z_f = (-\infty, 4]$.
7. c) The function is increasing to the left of the vertex, on the interval $(-\infty, -1]$.
8. Answer: $T(-1, 4)$, $f(x) = -(x + 1)^2 + 4$; zeros $-3$ and $1$, intersection $(0, 3)$; $Z_f = (-\infty, 4]$, increasing on $(-\infty, -1]$.

**Točkovanje:** a) 1 mark for the vertex $T(-1, 4)$, 1 mark for the vertex form; b) 1 mark for the zeros, 1 mark for the intersection $(0, 3)$, 1 mark for the graph (direction of opening, vertex, zeros); c) 1 mark for the range, 1 mark for the interval on which the function is increasing.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

A farmer wants to use $120\,\text{m}$ of fence to enclose a rectangular pasture along the straight wall of a barn. He does not put a fence along the wall. He divides the pasture into two parts with a partition perpendicular to the wall; the partition is made of the same fence. Let $x$ be the length, in metres, of the side of the pasture that is perpendicular to the wall.

a) Show that the area of the pasture is $P(x) = -3x^2 + 120x$ (in $\text{m}^2$), and write down for which $x$ the model makes sense. (3 marks)
b) Find the dimensions of the pasture with the largest area, and this area. (3 marks)
c) For which $x$ is the area of the pasture $900\,\text{m}^2$? Write down the dimensions of both such pastures. (2 marks)
d) Draw the graph of the function $P$ on the interval where the model makes sense, and read from the graph for which $x$ the area is at least $900\,\text{m}^2$. (2 marks)

**Rešitev:**

1. a) The fence forms two sides perpendicular to the wall and the partition, together $3x$. This leaves $120 - 3x$ metres for the side along the wall.
2. a) Area: $P(x) = x(120 - 3x) = -3x^2 + 120x$.
3. a) The lengths must be positive: $x > 0$ and $120 - 3x > 0$, so $0 < x < 40$.
4. b) The factorised form $P(x) = -3x(x - 40)$ has the zeros $0$ and $40$, so the vertex is at $p = \dfrac{0 + 40}{2} = 20$. Since $a = -3 < 0$, the largest value is there.
5. b) Dimensions: $x = 20\,\text{m}$ and $120 - 60 = 60\,\text{m}$; area $P(20) = 20 \cdot 60 = 1200\,\text{m}^2$.
6. c) From $-3x^2 + 120x = 900$ it follows that $x^2 - 40x + 300 = 0$, so $(x - 10)(x - 30) = 0$ and $x = 10$ or $x = 30$.
7. c) With $x = 10$ the pasture is $10\,\text{m} \times 90\,\text{m}$, and with $x = 30$ it is $30\,\text{m} \times 30\,\text{m}$.
8. d) The graph is an arc of a parabola opening downwards, from $(0, 0)$ to $(40, 0)$ (the endpoints are not included) with the vertex $(20, 1200)$. The horizontal line $P = 900$ crosses it at $x = 10$ and $x = 30$.
9. d) Between the intersections the graph is above the line, so the area is at least $900\,\text{m}^2$ for $x \in [10, 30]$.
10. Answer: the largest area is $1200\,\text{m}^2$ with the dimensions $20\,\text{m} \times 60\,\text{m}$ (the side along the wall is $60\,\text{m}$); the area is $900\,\text{m}^2$ when $x = 10$ or $x = 30$; at least $900\,\text{m}^2$ for $10 \le x \le 30$.

**Točkovanje:** a) 1 mark for the side $120 - 3x$, 1 mark for $P(x) = -3x^2 + 120x$, 1 mark for $0 < x < 40$; b) 1 mark for $x = 20$ with a justification of the maximum, 1 mark for the dimensions $20\,\text{m}$ and $60\,\text{m}$, 1 mark for $1200\,\text{m}^2$; c) 1 mark for $x = 10$ and $x = 30$, 1 mark for the dimensions of both pastures; d) 1 mark for the graph with the vertex and zeros, 1 mark for the interval $[10, 30]$.

### Oral question 1

:::premisli
Define a quadratic function and explain how the leading coefficient affects the shape of its graph.
---
A quadratic function is a function with the rule $f(x) = ax^2 + bx + c$, where $a$, $b$ and $c$ are real numbers and $a \ne 0$. Its graph is a parabola. When $a > 0$ the parabola opens upwards and has its smallest value at the vertex. When $a < 0$ it opens downwards and has its largest value at the vertex. When $|a| > 1$ the parabola is narrower than $y = x^2$, and when $|a| < 1$ it is wider.
:::

### Oral question 2

:::premisli
Derive the coordinates of the vertex of the parabola $y = ax^2 + bx + c$ by completing the square.
---
We take out $a$ and write $ax^2 + bx + c = a\left(x^2 + \frac{b}{a}x\right) + c$. In the bracket we add and subtract the square of half the coefficient of $x$, that is $\frac{b^2}{4a^2}$. This gives the vertex form $a\left(x + \frac{b}{2a}\right)^2 + c - \frac{b^2}{4a}$. From it we read off the vertex $T(p, q)$ with $p = -\frac{b}{2a}$ and $q = c - \frac{b^2}{4a}$, which equals $f(p)$.
:::

### Oral question 3

:::premisli
How can we tell from the vertex form of a quadratic function how many real zeros it has? Give an example.
---
The zeros are the solutions of the equation $a(x - p)^2 + q = 0$, that is $(x - p)^2 = -\frac{q}{a}$. If $a$ and $q$ have different signs, the right-hand side is positive and the function has two real zeros $p \pm \sqrt{-\frac{q}{a}}$. When $q = 0$ it has one double zero $p$, since the vertex lies on the $x$-axis. If $a$ and $q$ have the same sign, there are no real zeros. For example, the function $f(x) = (x - 2)^2 - 9$ has the zeros $-1$ and $5$, because $a > 0$ and $q < 0$.
:::

## Drugače: Z analogijo

Imagine the parabola $y = x^2$ as the letter U, drawn on a transparent sheet with its bottom at the origin. Each parameter of the vertex form does something different to this sheet:

- First, $a$ **stretches or compresses** the sheet in the vertical direction. With $a = 2$ every point is twice as far from the $x$-axis, so the parabola looks narrower. With a negative $a$ the U is **reflected** in the $x$-axis.
- Then $p$ **moves the sheet left or right**. With $(x - 2)^2$ the bottom moves right to $x = 2$, since the bracket is zero exactly at $x = 2$.
- Finally, $q$ **moves the sheet up or down**. With $q = 3$ the bottom rises to the height $3$.

The order matters: if you first raised the sheet by $q$ and only then stretched it, the bottom would end up at the height $a \cdot q$.

## Drugače: Bolj natančno

We get the vertex form from the standard form by **completing the square**. For $a \ne 0$ we take out $a$, so $ax^2 + bx = a\left(x^2 + \dfrac{b}{a}x\right)$, and in the bracket we add and subtract the square of half the coefficient of $x$:

$$ax^2 + bx + c = a\left[\left(x + \frac{b}{2a}\right)^2 - \frac{b^2}{4a^2}\right] + c$$

$$ax^2 + bx + c = a\left(x + \frac{b}{2a}\right)^2 - \frac{b^2}{4a} + c$$

From this, $p = -\dfrac{b}{2a}$ and $q = c - \dfrac{b^2}{4a}$, which agrees with $q = f(p)$.

**Symmetry.** For any $d$ we have $f(p + d) = ad^2 + q = f(p - d)$. So two points at the same distance from $p$ have the same value; the line $x = p$ is the axis of symmetry.

**Extremum.** Since $(x - p)^2 \ge 0$ and it equals zero only at $x = p$, for $a > 0$ we have $f(x) \ge q$ with equality only at the vertex, so $q$ is the smallest value. For $a < 0$ we have $f(x) \le q$, and $q$ is the largest value.

**Number of zeros.** From $(x - p)^2 = -\dfrac{q}{a}$ it follows that the right-hand side is positive exactly when $a$ and $q$ have different signs; the zeros are then $x_{1{,}2} = p \pm \sqrt{-\dfrac{q}{a}}$, symmetric about $p$. So $p = \dfrac{x_1 + x_2}{2}$: the first coordinate of the vertex is the arithmetic mean of the zeros.

## Preveri se

? Read the vertex and the direction of opening from the graph. Which rule belongs to the parabola?
:::risba graf
opis: A parabola opening downwards with the vertex T(−1, 2). It crosses the y-axis at the point (0, 1).
x: -5 .. 3
y: -6 .. 4 | 1
f: -(x + 1)^2 + 2 | modra
točka: -1; 2 | T | nad
točka: 0; 1
:::
- $f(x) = -(x - 1)^2 + 2$
~ You read the sign in the bracket directly. The vertex is at $x = -1$, so the bracket contains $x - (-1) = x + 1$.
- $f(x) = (x + 1)^2 + 2$
~ The parabola opens downwards, so $a < 0$. Your rule gives the value $3$ at $x = 0$, not $1$.
+ $f(x) = -(x + 1)^2 + 2$
- $f(x) = -(x + 1)^2 + 1$
~ $1$ is the value at $x = 0$ (the constant term $c$), not the height of the vertex. At the vertex $q = 2$.
> From the grid you read the vertex $T(-1, 2)$ and the point $(0, 1)$. The vertex gives $f(x) = a(x + 1)^2 + 2$. From $f(0) = a + 2 = 1$ it follows that $a = -1$.

? Three balls fly along the parabolas $f$, $g$ and $k$. Put them in order of the greatest height the ball reaches, from lowest to highest.
1. $g(x) = -(x - 1)^2 + 7$
2. $k(x) = -2x^2 + 8$
3. $f(x) = -x^2 + 4x + 5$
> The largest value is $q$. For $g$ we have $q = 7$, for $k$ we have $q = 8$, and for $f$ we have $p = 2$ and $q = f(2) = -4 + 8 + 5 = 9$. The constant term $5$ in $f$ is only the value at $x = 0$, and the leading coefficient $-2$ in $k$ makes the parabola narrower, not lower.

? Ana looked for the zeros of $f(x) = 2(x - 3)^2 - 18$ like this: $(x - 3)^2 = 9$, then $x - 3 = 3$ and $x = 6$. Where is the mistake?
- The zero is $x = 3$, because there the bracket equals $0$.
~ At $x = 3$ we have $f(3) = -18$: this is the vertex, not a zero.
+ She forgot the $\pm$; the other zero is $x = 0$.
- There is no mistake; a quadratic function always has exactly one zero.
~ There can be two zeros, one or none. Here the vertex is below the axis and the parabola opens upwards, so there are two.
> From $(x - 3)^2 = 9$ it follows that $x - 3 = \pm 3$, so $x_1 = 0$ and $x_2 = 6$. Check: $f(0) = 2 \cdot 9 - 18 = 0$.

? A parabola has the zeros $-2$ and $4$. What is the first coordinate $p$ of its vertex?
= 1 | 0
~ 3 | This is half the distance between the zeros. The vertex is halfway between them: $p = \dfrac{-2 + 4}{2}$.
~ 2 | You added the zeros but did not divide the sum by $2$.
~ -1 | The sign is wrong: the midpoint between $-2$ and $4$ is to the right of $0$.
> The zeros lie symmetrically about the axis, so $p = \dfrac{x_1 + x_2}{2} = \dfrac{-2 + 4}{2} = 1$.

? (no calculator) What is the second coordinate $q$ of the vertex of the parabola $f(x) = -x^2 - 6x + 7$?
= 16 | 0
~ -20 | You substituted $b = 6$ into the formula instead of $b = -6$ and got $p = 3$. The correct value is $p = -\dfrac{-6}{2 \cdot (-1)} = -3$.
~ 34 | You calculated $(-3)^2 = 9$ and forgot the minus in front of the term: $-x^2$ at $x = -3$ equals $-9$.
~ 7 | $7$ is the constant term $c$, the value at $x = 0$, not at the vertex.
> $p = -\dfrac{-6}{2 \cdot (-1)} = -3$ and $q = f(-3) = -9 + 18 + 7 = 16$.

? (no calculator) What is the smallest value of the function $f(x) = 2(x + 1)(x - 5)$?
= -18 | 0
~ -10 | This is $f(0)$, the constant term $c$. The smallest value is at the vertex, not at $x = 0$.
~ -9 | You forgot the leading coefficient $a = 2$ in front of the brackets.
~ 2 | This is $p$, the midpoint between the zeros. The question asks for $q = f(p)$.
~ 18 | The sign: $f(2) = 2 \cdot 3 \cdot (-3)$ is negative.
> The zeros are $-1$ and $5$, so $p = \dfrac{-1 + 5}{2} = 2$. Since $a = 2 > 0$, the smallest value is $q = f(2) = 2 \cdot 3 \cdot (-3) = -18$.

? The function $f(x) = (x - 1)^2 - 4$ has the vertex $T(1, -4)$ and the zeros $-1$ and $3$. What happens if we change the leading coefficient from $1$ to $-1$ and get $g(x) = -(x - 1)^2 - 4$?
+ The vertex stays $T(1, -4)$, the parabola turns to open downwards and no longer has real zeros.
- The vertex is reflected to $(1, 4)$, the zeros stay $-1$ and $3$.
~ This is true of $-f(x) = -(x - 1)^2 + 4$, where the sign of $q$ changes too. Here $q = -4$ stays the same.
- The parabola turns to open downwards, the zeros stay $-1$ and $3$.
~ The parabola turns over about its vertex, which stays below the $x$-axis. The arms go down and no longer reach the axis.
> $p$ and $q$ do not change, so the vertex stays. Now $a$ and $q$ are both negative: the vertex is the highest point and lies below the $x$-axis, so there are no real zeros.

? A parabola passes through $(0, 1)$, $(1, 2)$ and $(-1, 6)$. What is $a$?
= 3 | 0
~ -2 | This is $b$. When you add the equations, $b$ cancels out.
~ 1 | This is the constant term $c = f(0)$.
> $c = 1$, $a + b = 1$ and $a - b = 5$; we add them: $2a = 6$, $a = 3$, $b = -2$.

:::simboli
f | quadratic function | f(x) = ax^2 + bx + c | | in Example 3, the temperature in $^\circ\text{C}$
x | independent variable | | | in Example 2, the horizontal distance from the point of the throw in m
a | leading coefficient | | | $a \ne 0$; when $a > 0$ the parabola opens upwards
b | linear coefficient | | |
c | constant term | | | the intersection with the $y$-axis is $(0, c)$
p | first coordinate of the vertex | p = -\frac{b}{2a} | | the axis of symmetry is $x = p$
q | second coordinate of the vertex | q = f(p) | |
T | vertex of the parabola | | |
x_1, x_2 | zeros of the function | | | the vertex is halfway between them: $p = \frac{x_1 + x_2}{2}$
h | height of the ball above the floor | | m | in Example 2, depends on the distance $x$
Z_f | range | | |
t | time of day | | h | in Example 3; $14$ means 14:00
g, k | other quadratic functions | | | in the “think about it” question and in the quiz
d | displacement from the axis of symmetry | | |
A | a point on the graph | | | in Example 4
t_1, t_2 | times with the same temperature | | h | $p = \frac{t_1 + t_2}{2}$
P | area of the pasture | P(x) = -3x^2 + 120x | m^2 | in the Matura question; $x$ is the side perpendicular to the wall, in m
:::

<<RACUN
resi: a*(0+1)*(0-5)=10 | a | -2
enako: -2*(x+1)*(x-5) | -2*x^2+8*x+10
vrednost: -(-2)/(2*(-1)) | -1
vrednost: -(-1)^2-2*(-1)+3 | 4
enako: -x^2-2*x+3 | -(x+1)^2+4
resi: -x^2-2*x+3=0 | x | -3, 1
vrednost: -(-2)^2-2*(-2)+3 | 3
enako: x*(120-3*x) | -3*x^2+120*x
vrednost: -120/(2*(-3)) | 20
vrednost: 120-3*20 | 60
vrednost: -3*20^2+120*20 | 1200
resi: -3*x^2+120*x=900 | x | 10, 30
vrednost: 120-3*10 | 90
neenacba: -3*x^2+120*x>=900 | x | [10, 30]
resi: (x-2)^2-9=0 | x | -1, 5
resi: a+b+3=2, 4*a+2*b+3=5 | a, b | a=2, b=-3
resi: a+b=-1, 2*a+b=1 | a, b | a=2, b=-3
resi: a+b+1=2, a-b+1=6 | a, b | a=3, b=-2
>>
