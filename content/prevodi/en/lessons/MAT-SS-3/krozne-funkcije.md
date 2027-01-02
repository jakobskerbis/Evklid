---
izvirnik: cd65fbaf5b2e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

*(Higher Level) The Matura tests inverse trigonometric functions only at the Higher Level.*

Ancient astronomers, Ptolemy among them, compiled tables of chords. For each angle they wrote down the length of the chord in a circle, which is today's sine in a different guise. When observing the sky, however, they often needed the opposite route: they measured a ratio and looked for the angle that belongs to it. They then read the table in the opposite direction, from the value to the angle.

Sound poses the same question. For a pure note the cone of a loudspeaker vibrates according to the law $y = A\sin(2\pi f t)$. When does it first reach half of its maximum displacement? We know the value of sine, it is $\frac12$. We are looking for the angle, and from it the time.

A calculator has the $\sin^{-1}$ key for this. This key is one of the **inverse trigonometric functions**. The name “arcus”, shortened to “arc”, means arc: we are looking for the arc on the unit circle that has a given sine, cosine or tangent.

## Razlaga

**1. A tempting mistake: $\sin^{-1}$ is not a fraction.** The notation $^{-1}$ looks like a power, so it seems that $\sin^{-1} x$ means $\frac{1}{\sin x}$. A test shows otherwise. For the value $0.5$ the $\sin^{-1}$ key returns $0.5236$, which is $\frac{\pi}{6}$: the angle whose sine is $0.5$. At this angle the fraction would give something completely different, $\frac{1}{\sin\frac{\pi}{6}} = 2$.

Here the notation $^{-1}$ means the **inverse function**. Sine assigns a number to an angle, and the inverse function assigns an angle to a number. To avoid confusion, we write $\arcsin x$ (read “arcsine”).

**2. The second mistake: one sine, one angle.** The line $y = \frac12$ crosses the graph of sine at infinitely many points: at $\frac{\pi}{6}$, $\frac{5\pi}{6}$, $\frac{13\pi}{6}$ and so on. But a function must assign a single result to every number. So we **restrict** sine to an interval where it reaches every value from $-1$ to $1$ exactly once. This is $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$, where sine is increasing.

In the simulation below, “The angle from the value of sine”, set $a = 0.5$. On $[0, 2\pi)$ you get two solutions, $\frac{\pi}{6}$ and $\frac{5\pi}{6}$; only the first lies in the restricted interval. Then set $a = -0.5$. Notice that neither of the solutions shown is between $-\frac{\pi}{2}$ and $\frac{\pi}{2}$: arcsine returns $-\frac{\pi}{6}$, which is the angle $\frac{11\pi}{6}$ reduced by $2\pi$.

**3. Arcsine.** $\arcsin x$ is the angle $y$ from the interval $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$ for which $\sin y = x$. Example: $\arcsin\frac12 = \frac{\pi}{6}$, because $\sin\frac{\pi}{6} = \frac12$ and $\frac{\pi}{6}$ lies in the interval.

We get the graph by reflection. We reflect the part of sine on $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$ in the line $y = x$, since the inverse function swaps the roles of $x$ and $y$.

:::risba graf
opis: The thick solid curve is the graph y = arcsin x from the point (−1; −π/2) to the point (1; π/2). The orange dashed curve is sine on the interval from −π/2 to π/2, the grey dashed line is y = x. The graph of arcsine is the mirror image of the dashed part of sine in this line. The point (1/2; π/6) is marked.
x: -2 .. 2 | 0,5 | x
y: -2 .. 2 | 0,5 | y
enako: da
oznake: ne
oznakax: -1 | −1
oznakax: 1 | 1
oznakay: 1,5708 | π/2
oznakay: -1,5708 | −π/2
f: x | siva črtkano
f: sin(x) | oranžna črtkano | -1,5708 .. 1,5708
f: arcsin(x) | modra debelo | -1 .. 1
točka: 1; 1,5708
točka: -1; -1,5708
točka: 0,5; 0,5236 | (1/2, π/6) | desno
:::

From the graph we read off the properties. The **domain** is $[-1, 1]$, because sine has no other values. The **range** is $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$. The function is increasing and odd: $\arcsin(-x) = -\arcsin x$ for $-1 \le x \le 1$. So $\arcsin\left(-\frac12\right) = -\frac{\pi}{6}$.

:::premisli
Why do we not restrict sine to $[0, \pi]$, since it is nicely continuous there too?
---
On $[0, \pi]$ sine reaches every value between $0$ and $1$ twice, for example $\sin\frac{\pi}{6} = \sin\frac{5\pi}{6}$. It has no negative values there at all. The inverse function would not be single-valued and would not be defined for negative numbers.
:::

**4. Arccosine.** For cosine the interval $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$ does not work, because $\cos\left(-\frac{\pi}{3}\right) = \cos\frac{\pi}{3}$. We take $[0, \pi]$, where cosine decreases from $1$ to $-1$. $\arccos x$ is the angle from the interval $[0, \pi]$ whose cosine is $x$.

The domain is $[-1, 1]$, the range is $[0, \pi]$. The function is decreasing and is neither even nor odd. The result is never negative: $\arccos\left(-\frac12\right) = \frac{2\pi}{3}$, not $-\frac{\pi}{3}$. The identity $\arccos(-x) = \pi - \arccos x$ holds for $-1 \le x \le 1$.

:::risba graf
opis: The graph y = arccos x from the point (−1; π) to the point (1; 0). The curve is decreasing and crosses the y-axis at the point (0; π/2). The point (−1/2; 2π/3) is marked.
x: -1,5 .. 1,5 | 0,5 | x
y: -0,5 .. 3,5 | 0,5 | y
enako: da
oznake: ne
oznakax: -1 | −1
oznakax: 1 | 1
oznakay: 1,5708 | π/2
oznakay: 3,1416 | π
f: arccos(x) | modra debelo | -1 .. 1
točka: -1; 3,1416
točka: 0; 1,5708
točka: 1; 0
točka: -0,5; 2,0944 | (−1/2, 2π/3) | desno
:::

**5. Arctangent.** On the open interval $\left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$ tangent is increasing and takes all real values. $\arctan x$ is the angle from this interval whose tangent is $x$. The domain is $\mathbb{R}$, the range $\left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$. The function is increasing and odd. For example, $\arctan 1 = \frac{\pi}{4}$ and $\arctan(-\sqrt3) = -\frac{\pi}{3}$.

:::premisli
Tangent has the vertical asymptotes $x = -\frac{\pi}{2}$ and $x = \frac{\pi}{2}$. What asymptotes do you predict for arctangent?
---
Horizontal ones, $y = -\frac{\pi}{2}$ and $y = \frac{\pi}{2}$. Reflection in $y = x$ turns a vertical line into a horizontal one. The graph approaches them but does not reach them, because $\tan\frac{\pi}{2}$ does not exist.
:::

:::risba graf
opis: The graph y = arctan x for x from −6 to 6. The curve increases through the origin. On the right it approaches the grey dashed line y = π/2, on the left the line y = −π/2, but does not reach them.
x: -6 .. 6 | 1 | x
y: -2 .. 2 | 0,5 | y
oznake: ne
oznakax: -4 | −4
oznakax: 4 | 4
oznakay: 1,5708 | π/2
oznakay: -1,5708 | −π/2
f: arctan(x) | modra debelo
črta: -6; 1,5708 -> 6; 1,5708 | siva črtkano
črta: -6; -1,5708 -> 6; -1,5708 | siva črtkano
:::

**6. Overview.** All three functions in one place:

| | $D$ | $Z$ |
|---|---|---|
| $\arcsin x$ | $[-1, 1]$ | $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$ |
| $\arccos x$ | $[-1, 1]$ | $[0, \pi]$ |
| $\arctan x$ | $\mathbb{R}$ | $\left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$ |

Arcsine and arctangent are increasing and are odd functions. Arccosine is decreasing and is neither even nor odd. Only arctangent has the asymptotes $y = \pm\frac{\pi}{2}$.

**7. A trap when composing.** If you first take arcsine and then sine, you always get the original number:

$$\sin(\arcsin x) = x \quad \text{for } -1 \le x \le 1$$

The opposite order, however, returns $x$ only if $x$ already lies in the range of arcsine:

$$\arcsin(\sin x) = x \quad \text{only for } -\frac{\pi}{2} \le x \le \frac{\pi}{2}$$

Outside this interval it is not so. From $\sin\frac{5\pi}{6} = \frac12$ it follows that $\arcsin\left(\sin\frac{5\pi}{6}\right) = \arcsin\frac12 = \frac{\pi}{6}$. Similarly, $\arctan\left(\tan\frac{3\pi}{4}\right) = \arctan(-1) = -\frac{\pi}{4}$ and $\arccos\left(\cos\left(-\frac{\pi}{3}\right)\right) = \frac{\pi}{3}$.

**8. A bridge to equations.** For the equation $\sin x = a$ arcsine returns only one solution, $x_1 = \arcsin a$, the one from the interval $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$. You get all the others from the known general solutions: $x = x_1 + 2k\pi$ or $x = \pi - x_1 + 2k\pi$. For cosine it is $x = \pm\arccos a + 2k\pi$, for tangent $x = \arctan a + k\pi$.

## Rešeni primeri

### Example 1 (easier): values without a calculator

Without a calculator, work out $\arcsin\frac{\sqrt3}{2}$, $\arccos\left(-\frac{\sqrt2}{2}\right)$ and $\arctan(-1)$.

**Podatki:** the values $\frac{\sqrt3}{2}$, $-\frac{\sqrt2}{2}$ and $-1$; result in radians
**Iščemo:** the angles $\arcsin\frac{\sqrt3}{2}$, $\arccos\left(-\frac{\sqrt2}{2}\right)$, $\arctan(-1)$

:::formula
We are looking for the angle with the given value of the function that lies in the range: $\arcsin$ in $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$, $\arccos$ in $[0, \pi]$, $\arctan$ in $\left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$.
:::

**Rešitev:**

1. We have $\sin\frac{\pi}{3} = \frac{\sqrt3}{2}$ and $\frac{\pi}{3}$ lies in $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$, so $\arcsin\frac{\sqrt3}{2} = \frac{\pi}{3}$.
2. We have $\cos\frac{\pi}{4} = \frac{\sqrt2}{2}$. An angle in the second quadrant has a negative cosine: $\cos\frac{3\pi}{4} = -\frac{\sqrt2}{2}$. Because $\frac{3\pi}{4}$ lies in $[0, \pi]$, $\arccos\left(-\frac{\sqrt2}{2}\right) = \frac{3\pi}{4}$.
3. Arctangent is odd, so $\arctan(-1) = -\arctan 1 = -\frac{\pi}{4}$.
4. Answer: the values are $\frac{\pi}{3}$, $\frac{3\pi}{4}$ and $-\frac{\pi}{4}$.

### Example 2: the graph of a shifted inverse trigonometric function

Determine the domain, the range, the zero and the value $f\left(\frac32\right)$ of the function $f(x) = 2\arcsin(x - 1)$. Sketch its graph.

**Podatki:** $f(x) = 2\arcsin(x - 1)$
**Iščemo:** $D_f$, $Z_f$, the zero, $f\left(\frac32\right)$ and a sketch

:::formula
$\arcsin u$ exists for $-1 \le u \le 1$ and has values in $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$. Subtraction in the argument shifts the graph horizontally, a factor in front of the function stretches it vertically.
:::

**Rešitev:**

1. The argument must be between $-1$ and $1$: from $-1 \le x - 1 \le 1$ it follows that $0 \le x \le 2$. So $D_f = [0, 2]$; the graph of arcsine is shifted by $1$ to the right.
2. The factor $2$ doubles all the values: $Z_f = [-\pi, \pi]$.
3. Zero: $\arcsin(x - 1) = 0$ holds when $x - 1 = 0$, that is, at $x = 1$.
4. $f\left(\frac32\right) = 2\arcsin\frac12 = 2 \cdot \frac{\pi}{6} = \frac{\pi}{3}$.
5. The function is increasing, because a stretch by a positive factor preserves this behaviour. The end points of the graph are $(0, -\pi)$ and $(2, \pi)$.

:::risba graf
opis: The graph y = 2 arcsin(x − 1) from the point (0; −π) to the point (2; π). The curve is increasing and crosses the x-axis at the point (1; 0). The point (3/2; π/3) is also marked.
x: -0,5 .. 2,5 | 0,5 | x
y: -3,5 .. 3,5 | 1 | y
oznake: ne
oznakax: 1 | 1
oznakax: 2 | 2
oznakay: 3,1416 | π
oznakay: -3,1416 | −π
f: 2*arcsin(x - 1) | modra debelo | 0 .. 2
točka: 0; -3,1416
točka: 1; 0 | (1, 0) | desno
točka: 1,5; 1,0472 | (3/2, π/3) | desno
točka: 2; 3,1416
:::

6. Answer: $D_f = [0, 2]$, $Z_f = [-\pi, \pi]$, the zero is $x = 1$ and $f\left(\frac32\right) = \frac{\pi}{3}$.

### Example 3 (harder): when the loudspeaker reaches half the displacement

For a note with frequency $250\,\mathrm{Hz}$ the cone of a loudspeaker vibrates according to the law $y(t) = A\sin(2\pi f t)$, with time in seconds. When after the start does the cone reach the displacement $\frac{A}{2}$ for the first time, and when for the second time?

**Podatki:** $f = 250\,\mathrm{Hz}$, $y(t) = A\sin(2\pi f t)$, required displacement $y = \frac{A}{2}$, $t > 0$
**Iščemo:** the first time $t_1$ and the second time $t_2$

:::formula
$\sin(2\pi f t) = \frac12$, solutions: $2\pi f t = \arcsin\frac12 + 2k\pi$ or $2\pi f t = \pi - \arcsin\frac12 + 2k\pi$
:::

**Rešitev:**

1. We divide the equation $\frac{A}{2} = A\sin(2\pi f t)$ by $A$: $\sin(500\pi t) = \frac12$, because $2\pi \cdot 250 = 500\pi$.
2. Arcsine gives the first solution: $500\pi t_1 = \frac{\pi}{6}$, so $t_1 = \frac{1}{3000}\,\mathrm{s} \approx 0.333\,\mathrm{ms}$.
3. Arcsine does not show the second solution. We get it from $\pi - \frac{\pi}{6} = \frac{5\pi}{6}$: $500\pi t_2 = \frac{5\pi}{6}$, so $t_2 = \frac{1}{600}\,\mathrm{s} \approx 1.67\,\mathrm{ms}$.
4. Does it make sense? The period of oscillation is $\frac{1}{250}\,\mathrm{s} = 4\,\mathrm{ms}$. The first time is in the first quarter of the oscillation, when the cone is moving upwards. The second is in the second quarter, when it is already returning.
5. Answer: the cone reaches the displacement $\frac{A}{2}$ for the first time after approximately $0.333\,\mathrm{ms}$, and for the second time after approximately $1.67\,\mathrm{ms}$.

### Example 4: your turn – a trap when composing

Calculate $\arccos\left(\cos\frac{4\pi}{3}\right)$.

**Podatki:** the angle $\frac{4\pi}{3}$
**Iščemo:** the value of the expression $\arccos\left(\cos\frac{4\pi}{3}\right)$

:::formula
$\arccos(\cos x) = x$ holds only for $0 \le x \le \pi$; otherwise first calculate the cosine.
:::

**Rešitev:**

1. The angle $\frac{4\pi}{3}$ is not in $[0, \pi]$, so the result is not $\frac{4\pi}{3}$.
2. The angle is in the third quadrant: $\cos\frac{4\pi}{3} = -\frac12$.
3. Now calculate it yourself, then check:

:::premisli
What is $\arccos\left(-\frac12\right)$?
---
$\frac{2\pi}{3}$. We have $\cos\frac{2\pi}{3} = -\frac12$ and $\frac{2\pi}{3}$ lies in $[0, \pi]$. So $\arccos\left(\cos\frac{4\pi}{3}\right) = \frac{2\pi}{3}$.
:::

## Pogoste napake

- **“$\sin^{-1} x = \frac{1}{\sin x}$”** (wrong). Here the notation $^{-1}$ means the inverse function, not a power. $\sin^{-1} 0.5$ is the angle $\frac{\pi}{6}$, whereas the fraction $\frac{1}{\sin x}$ is the reciprocal of sine, at this angle $2$. Write $\arcsin$ and there will be no confusion.
- **“$\arcsin(\sin x)$ is always $x$.”** Arcsine returns only angles from $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$, so for example $\arcsin\left(\sin\frac{5\pi}{4}\right) = -\frac{\pi}{4}$. First calculate the inner function, then find the angle in the range.
- **“Arccosine is odd.”** If you think this, you get $\arccos\left(-\frac12\right) = -\frac{\pi}{3}$. Negative angles are not in $[0, \pi]$. The correct value is $\pi - \frac{\pi}{3} = \frac{2\pi}{3}$.
- **“Arcsine gives all the solutions of an equation.”** $\arcsin a$ is only one solution of the equation $\sin x = a$. You get the second family from $\pi - x_1$, then you add $2k\pi$.
- **Calculator in degrees.** If you calculate $\arcsin$ in degrees and substitute the result into an expression with $2\pi$, the time is wrong by a factor of approximately $57$. For equations with $\pi$ switch to radians.

## Povzetek

- **Inverse trigonometric functions** are the inverse functions of the restricted trigonometric functions: sine on $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$, cosine on $[0, \pi]$, tangent on $\left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$.
- The graph is the mirror image of the restricted part of the trigonometric function in $y = x$.

| | $D$ | $Z$ |
|:-:|:-:|:-:|
| $\arcsin$ | $[-1, 1]$ | $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$ |
| $\arccos$ | $[-1, 1]$ | $[0, \pi]$ |
| $\arctan$ | $\mathbb{R}$ | $\left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$ |

- $\arcsin$ and $\arctan$ are increasing and odd.
- $\arccos$ is decreasing and is neither even nor odd.
- $\arctan$ has the horizontal asymptotes $y = \pm\frac{\pi}{2}$.

$$\arccos(-x) = \pi - \arccos x$$

- $\sin(\arcsin x) = x$ for all $x \in [-1, 1]$.
- $\arcsin(\sin x) = x$ only for $x \in \left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$.
- $\sin^{-1}$ on a calculator is $\arcsin$, not $\frac{1}{\sin}$.
- The inverse function gives only one solution of an equation; you get the others from the general solution.

## Ponovitev

*(Higher Level)*

**Formule**
- $\arcsin$: $D = [-1, 1]$, $Z = \left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$ (learn by heart)
- $\arccos$: $D = [-1, 1]$, $Z = [0, \pi]$ (learn by heart)
- $\arctan$: $D = \mathbb{R}$, $Z = \left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$ (learn by heart)
- $\arccos(-x) = \pi - \arccos x$ (learn by heart)
- $\sin x = a$, $x_1 = \arcsin a$: $x = x_1 + 2k\pi$ or $x = \pi - x_1 + 2k\pi$ (learn by heart)

**Postopek**
1. For the argument $u$ require $-1 \le u \le 1$ and you get $D_f$.
2. Multiply the range by the factor in front of the function.
3. Calculate the values using known angles; the angle must be in the $Z$ of the basic function.
4. Sketch the graph between the end points; $\arcsin$ is increasing, $\arccos$ is decreasing.
5. For an equation write down both families of solutions.

**Pazi na**
- $\sin^{-1} x$ is $\arcsin x$, not $\frac{1}{\sin x}$.
- $\arccos\left(-\frac12\right) = \frac{2\pi}{3}$, not $-\frac{\pi}{3}$.
- $\arcsin a$ is only one solution of $\sin x = a$; add $\pi - x_1$ and $2k\pi$.

## Za maturo

### Question 1 (Higher Level): shorter structured question, 7 marks, Paper 1 (no calculator)

The function $f(x) = 2\arccos\frac{x}{2} - \pi$ is given.

a) Determine the domain $D_f$ and the range $Z_f$ of the function $f$. (2 marks)
b) Calculate the zero of the function $f$ and solve the equation $f(x) = \frac{\pi}{3}$. (3 marks)
c) Sketch the graph of the function $f$. (2 marks)

**Rešitev:**

1. a) Arccosine is defined for arguments from $-1$ to $1$: from $-1 \le \frac{x}{2} \le 1$ it follows that $-2 \le x \le 2$, so $D_f = [-2, 2]$.
2. a) We have $0 \le \arccos\frac{x}{2} \le \pi$, so $0 \le 2\arccos\frac{x}{2} \le 2\pi$ and $-\pi \le f(x) \le \pi$. Hence $Z_f = [-\pi, \pi]$.
3. b) From $f(x) = 0$ it follows that $\arccos\frac{x}{2} = \frac{\pi}{2}$, so $\frac{x}{2} = \cos\frac{\pi}{2} = 0$. The zero is $x = 0$.
4. b) From $f(x) = \frac{\pi}{3}$ it follows that $2\arccos\frac{x}{2} = \frac{4\pi}{3}$ and $\arccos\frac{x}{2} = \frac{2\pi}{3}$. The angle $\frac{2\pi}{3}$ lies in $[0, \pi]$, so $\frac{x}{2} = \cos\frac{2\pi}{3} = -\frac12$ and $x = -1$.
5. c) Arccosine is decreasing; the stretch by the positive factor $2$ and the shift by $\pi$ downwards preserve this, so $f$ is decreasing too. The end points of the graph are given by $f(-2) = 2\arccos(-1) - \pi = \pi$ and $f(2) = 2\arccos 1 - \pi = -\pi$.
6. c) The graph is a decreasing curve from the point $(-2, \pi)$ to the point $(2, -\pi)$ that passes through the points $\left(-1, \frac{\pi}{3}\right)$ and $(0, 0)$:

:::risba graf
opis: The graph of the function f(x) = 2 arccos(x/2) − π from the point (−2; π) to the point (2; −π). The curve is decreasing and crosses the x-axis at the origin. The point (−1; π/3) is also marked.
x: -2,5 .. 2,5 | 0,5 | x
y: -3,5 .. 3,5 | 1 | y
oznake: ne
oznakax: -2 | −2
oznakax: 2 | 2
oznakay: 3,1416 | π
oznakay: -3,1416 | −π
f: 2*arccos(x/2) - pi | modra debelo | -2 .. 2
točka: -2; 3,1416
točka: -1; 1,0472 | (−1, π/3) | desno
točka: 0; 0 | (0, 0) | desno
točka: 2; -3,1416
:::

7. Answer: a) $D_f = [-2, 2]$, $Z_f = [-\pi, \pi]$; b) the zero is $x = 0$, the equation $f(x) = \frac{\pi}{3}$ has the solution $x = -1$; c) the graph decreases from $(-2, \pi)$ to $(2, -\pi)$.

**Točkovanje:** a) 1 mark for $D_f = [-2, 2]$, 1 mark for $Z_f = [-\pi, \pi]$; b) 1 mark for the zero $x = 0$ (from $\arccos\frac{x}{2} = \frac{\pi}{2}$), 1 mark for $\arccos\frac{x}{2} = \frac{2\pi}{3}$, 1 mark for the solution $x = -1$; c) 1 mark for the correct end points of the graph, 1 mark for a decreasing curve through the zero and the point $\left(-1, \frac{\pi}{3}\right)$.

### Question 2 (Higher Level): structured question, 10 marks, Paper 2 (calculator allowed)

A weight hanging on a spring oscillates vertically above a table. Its height above the table $t$ milliseconds after the start of measuring is $h(t) = 30 - 25\cos\frac{\pi t}{300}$ millimetres. At $t = 0$ the weight is in its lowest position.

a) Calculate the height of the weight $100\,\text{ms}$ after the start of measuring, and how long one oscillation lasts. (2 marks)
b) A light sensor detects the weight when it is at least $40\,\text{mm}$ above the table. For how long during one oscillation does the sensor detect the weight? Round the result to the nearest millisecond. (4 marks)
c) In the first half of the oscillation ($0 \le t \le 300$) the weight is rising. For this part of the motion express the time $t$ in terms of the height $h$ and write down the domain and the range of the function you get. (4 marks)

**Rešitev:**

1. a) $h(100) = 30 - 25\cos\frac{\pi}{3} = 30 - 12.5 = 17.5$, so the weight is $17.5\,\text{mm}$ above the table.
2. a) The period of the function is $\dfrac{2\pi}{\pi/300} = 600$, one oscillation lasts $600\,\text{ms}$ ($0.6\,\text{s}$).
3. b) From $30 - 25\cos\frac{\pi t}{300} = 40$ it follows that $\cos\frac{\pi t}{300} = -\frac{10}{25} = -0.4$.
4. b) Arccosine gives the first solution: $\frac{\pi t_1}{300} = \arccos(-0.4) \approx 1.98231$, so $t_1 = \frac{300 \cdot 1.98231}{\pi} \approx 189.297\,\text{ms}$.
5. b) Cosine has the same value at the angle $2\pi - \arccos(-0.4)$ as well, so in the same oscillation there is a second solution $t_2 = 600 - t_1 \approx 410.703\,\text{ms}$. Between $t_1$ and $t_2$ the weight passes through its highest position ($55\,\text{mm}$ at $t = 300$), so all this time it is higher than $40\,\text{mm}$.
6. b) The sensor detects the weight for $t_2 - t_1 = 600 - 2t_1 \approx 221.406\,\text{ms} \approx 221\,\text{ms}$.
7. c) From $h = 30 - 25\cos\frac{\pi t}{300}$ we express $\cos\frac{\pi t}{300} = \frac{30 - h}{25}$.
8. c) For $0 \le t \le 300$ we have $0 \le \frac{\pi t}{300} \le \pi$, which is exactly the range of arccosine. So $\frac{\pi t}{300} = \arccos\frac{30 - h}{25}$ and $t = \frac{300}{\pi}\arccos\frac{30 - h}{25}$.
9. c) The argument of arccosine must be between $-1$ and $1$: from $-1 \le \frac{30 - h}{25} \le 1$ it follows that $5 \le h \le 55$. The domain is $[5, 55]$, and the range is $[0, 300]$.
10. Answer: a) $17.5\,\text{mm}$, one oscillation lasts $600\,\text{ms}$; b) the sensor detects the weight for approximately $221\,\text{ms}$; c) $t = \frac{300}{\pi}\arccos\frac{30 - h}{25}$, $D = [5, 55]$, $Z = [0, 300]$.

**Točkovanje:** a) 1 mark for the height $17.5\,\text{mm}$; 1 mark for the period $600\,\text{ms}$. b) 1 mark for the equation $\cos\frac{\pi t}{300} = -0.4$; 1 mark for $t_1 \approx 189.3\,\text{ms}$; 1 mark for the second solution $t_2 \approx 410.7\,\text{ms}$; 1 mark for the time $221\,\text{ms}$. c) 1 mark for $\cos\frac{\pi t}{300} = \frac{30 - h}{25}$; 1 mark for justifying that arccosine returns the correct angle (interval $[0, \pi]$); 1 mark for $t = \frac{300}{\pi}\arccos\frac{30 - h}{25}$; 1 mark for the domain $[5, 55]$ and the range $[0, 300]$.

### Oral question 1

:::premisli
(Higher Level) Define the arcsine function and explain why we must first restrict sine to the interval $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$.
---
Sine reaches every value between $-1$ and $1$ at infinitely many angles, so it has no inverse function on the whole real axis. On the interval $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$ sine is increasing and reaches every value from $[-1, 1]$ exactly once. The arcsine of a number $x \in [-1, 1]$ is the angle $y \in \left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$ for which $\sin y = x$. The domain of arcsine is $[-1, 1]$, the range is $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$, and the graph is the mirror image of the restricted sine in the line $y = x$.
:::

### Oral question 2

:::premisli
(Higher Level) Prove that for every number $x \in [-1, 1]$ we have $\arccos(-x) = \pi - \arccos x$.
---
Let $\varphi = \arccos x$; by definition $0 \le \varphi \le \pi$ and $\cos\varphi = x$. Because $\cos(\pi - \varphi) = -\cos\varphi$, we have $\cos(\pi - \varphi) = -x$. From $0 \le \varphi \le \pi$ it also follows that $0 \le \pi - \varphi \le \pi$. Because $\arccos(-x)$ is the only angle from the interval $[0, \pi]$ whose cosine is $-x$, we have $\arccos(-x) = \pi - \varphi = \pi - \arccos x$.
:::

### Oral question 3

:::premisli
(Higher Level) Does $\arcsin(\sin x) = x$ hold for every real number $x$? Justify your answer and give an example.
---
No, the equality holds only for $x \in \left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$. This is because arcsine returns only angles from this interval, so it cannot return an angle outside it. For $x = \frac{2\pi}{3}$ we have $\sin\frac{2\pi}{3} = \frac{\sqrt3}{2}$, but $\arcsin\frac{\sqrt3}{2}$ is $\frac{\pi}{3}$, which is not equal to $\frac{2\pi}{3}$. Composing in the opposite order, $\sin(\arcsin x) = x$, holds for every $x \in [-1, 1]$.
:::

## Drugače: Kot zgodba

A music teacher plays a note in front of the class. An oscilloscope draws it as a sine wave, and at some moment she freezes the picture: the signal is at half its maximum height. “Which part of the oscillation is this?” she asks.

Nina says $30°$. Tim says $150°$. Eva adds $390°$. They are all right, since sine has the value $\frac12$ at all these angles.

The manufacturer of the oscilloscope, however, had to choose. The screen can show only one number, so the manufacturer decided: “I will show the angle between $-90°$ and $90°$.” The screen displays $30°$.

When the teacher freezes the picture while the wave is falling, $30°$ is displayed again, although the true angle is $150°$. The device is not lying, it is only keeping to the convention. Arcsine is such a convention. Anyone who knows about it can work out from $30°$ that $180° - 30° = 150°$, and find all the angles that differ from these two by $360°$.

## Drugače: Korak za korakom s številkami

You get the value of an inverse trigonometric function without a calculator in three steps.

1. **Check the domain.** For $\arcsin$ and $\arccos$ the number must be between $-1$ and $1$. $\arcsin 2$ does not exist.
2. **Find the acute angle for the absolute value.** For $\frac{\sqrt3}{2}$ this is $\frac{\pi}{3}$ for sine and $\frac{\pi}{6}$ for cosine.
3. **Place the angle in the correct interval.**
   - $\arcsin$ and $\arctan$ of a negative number: take the negative acute angle. $\arcsin\left(-\frac{\sqrt2}{2}\right) = -\frac{\pi}{4}$, $\arctan(-\sqrt3) = -\frac{\pi}{3}$.
   - $\arccos$ of a negative number: subtract from $\pi$. $\arccos\left(-\frac{\sqrt3}{2}\right) = \pi - \frac{\pi}{6} = \frac{5\pi}{6}$.

A table of known values in radians:

| $x$ | $\arcsin x$ | $\arccos x$ |
|---|---|---|
| $-1$ | $-\frac{\pi}{2}$ | $\pi$ |
| $-\frac12$ | $-\frac{\pi}{6}$ | $\frac{2\pi}{3}$ |
| $0$ | $0$ | $\frac{\pi}{2}$ |
| $\frac12$ | $\frac{\pi}{6}$ | $\frac{\pi}{3}$ |
| $\frac{\sqrt2}{2}$ | $\frac{\pi}{4}$ | $\frac{\pi}{4}$ |
| $\frac{\sqrt3}{2}$ | $\frac{\pi}{3}$ | $\frac{\pi}{6}$ |
| $1$ | $\frac{\pi}{2}$ | $0$ |

Check: in each row the sum is $\frac{\pi}{2}$. We have $\arcsin x + \arccos x = \frac{\pi}{2}$ for $-1 \le x \le 1$.

## Preveri se

? Three of these values are equal, one stands out: $\arcsin\frac12$, $\arccos\frac{\sqrt3}{2}$, $\arctan\frac{\sqrt3}{3}$, $\arccos\frac12$. Work them out (no calculator) and enter the one that stands out in degrees.
= 60 | 0
~ 30 | That is the common value of the other three, $\frac{\pi}{6}$. The one that stands out is $\arccos\frac12$.
~ 1.05 | That is $\frac{\pi}{3}$ in radians. The question asks for degrees.
> The first three are $\frac{\pi}{6} = 30°$. The one that stands out is $\arccos\frac12 = \frac{\pi}{3} = 60°$, because $\cos 60° = \frac12$.

? The picture shows the graph of the function $y = 2\arctan x$. Why does it have the horizontal asymptotes $y = \pi$ and $y = -\pi$?
:::risba graf
opis: The graph y = 2 arctan x for x from −8 to 8. The curve increases through the origin. On the right it approaches the grey dashed line y = π, on the left the line y = −π, but does not reach them.
x: -8 .. 8 | 2 | x
y: -4 .. 4 | 1 | y
oznake: ne
oznakax: -4 | −4
oznakax: 4 | 4
oznakay: 3,1416 | π
oznakay: -3,1416 | −π
f: 2*arctan(x) | modra debelo
črta: -8; 3,1416 -> 8; 3,1416 | siva črtkano
črta: -8; -3,1416 -> 8; -3,1416 | siva črtkano
:::
- Because tangent has the period $\pi$.
~ The period of tangent determines the distance between the vertical asymptotes of tangent. The horizontal asymptotes here come from the range of arctangent.
+ Because $\arctan x$ approaches $\pm\frac{\pi}{2}$, and twice its value approaches $\pm\pi$.
- Because the domain of the function is the interval $(-\pi, \pi)$.
~ You swapped $D$ and $Z$. The domain is $\mathbb{R}$, the interval $(-\pi, \pi)$ is the range.
- Because arctangent is an odd function.
~ Being odd only tells you that the asymptotes are symmetric about the origin, not why they lie at $\pm\pi$.
> Arctangent has the horizontal asymptotes $y = \pm\frac{\pi}{2}$. The factor $2$ stretches the graph in the direction of the $y$-axis, so the asymptotes move to $y = \pm\pi$.

? Maja is calculating $\arcsin\left(\sin\frac{5\pi}{4}\right)$. Step A: $\sin\frac{5\pi}{4} = -\frac{\sqrt2}{2}$. Step B: because the sine of the angle $\frac{5\pi}{4}$ equals $-\frac{\sqrt2}{2}$, $\arcsin\left(-\frac{\sqrt2}{2}\right) = \frac{5\pi}{4}$. Step C: the result is $\frac{5\pi}{4}$. Which step is wrong?
- Step A
~ Step A is correct: $\frac{5\pi}{4}$ is in the third quadrant, where sine is negative.
+ Step B
- Step C
~ Step C only copies the result of step B. The mistake was made earlier.
- None, the result is correct.
~ Arcsine returns only angles from $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$, and the angle $\frac{5\pi}{4}$ is not in this interval.
> In step B Maja must choose an angle from $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$: $\arcsin\left(-\frac{\sqrt2}{2}\right) = -\frac{\pi}{4}$. The result is $-\frac{\pi}{4}$.

? A note with frequency $200\,\mathrm{Hz}$ vibrates according to the law $y(t) = A\sin(2\pi \cdot 200\, t)$, with time in seconds. How many milliseconds after the start does the loudspeaker cone first reach the displacement $0.8A$? Round to three decimal places.
= 0.738 ms | 0.002
~ 42.28 | The calculator was working in degrees ($\arcsin 0.8 \approx 53.13°$). The expression $2\pi \cdot 200\, t$ is in radians.
~ 4.636 | You divided only by $200$. The angle is $2\pi \cdot 200\, t = 400\pi t$, so you must divide by $400\pi$.
~ 1.762 | That is the second time, from $\pi - \arcsin 0.8$. The first is the one given by arcsine.
> $\sin(400\pi t) = 0.8$; $400\pi t_1 = \arcsin 0.8 \approx 0.9273$; $t_1 \approx 0.000738\,\mathrm{s} = 0.738\,\mathrm{ms}$.

? Put the steps for solving the equation $2\sin x = -1$ on the interval $[0, 2\pi)$ in order.
1. Divide by $2$: $\sin x = -\frac12$.
2. Calculate $x_1 = \arcsin\left(-\frac12\right) = -\frac{\pi}{6}$.
3. Write down both families: $x = -\frac{\pi}{6} + 2k\pi$ or $x = \frac{7\pi}{6} + 2k\pi$.
4. Choose the solutions from the interval $[0, 2\pi)$: $\frac{7\pi}{6}$ and $\frac{11\pi}{6}$.
> Arcsine gives only $-\frac{\pi}{6}$, which is not in $[0, 2\pi)$. The second family is $\pi - x_1 = \frac{7\pi}{6}$; from the first, with $k = 1$, you get $\frac{11\pi}{6}$.

<<RACUN
vrednost: 1/sin(pi/6) | 2
vrednost: asin(1/2) | pi/6
vrednost: acos(-1/2) | 2*pi/3
vrednost: asin(sqrt(3)/2) | pi/3
vrednost: acos(-sqrt(2)/2) | 3*pi/4
vrednost: atan(-1) | -pi/4
vrednost: atan(-sqrt(3)) | -pi/3
vrednost: 2*asin(1/2) | pi/3
resi: 2*asin(x-1)=0 | x | 1
resi: 500*pi*t=pi/6 | t | 1/3000
resi: 500*pi*t=5*pi/6 | t | 1/600
vrednost: asin(sin(5*pi/6)) | pi/6
vrednost: atan(tan(3*pi/4)) | -pi/4
vrednost: acos(cos(-pi/3)) | pi/3
vrednost: acos(cos(4*pi/3)) | 2*pi/3
vrednost: asin(sin(5*pi/4)) | -pi/4
vrednost: acos(-sqrt(3)/2) | 5*pi/6
vrednost: acos(1/2)*180/pi | 60
vrednost: asin(0.8)/(400*pi)*1000 | 0.738
limita: 2*atan(x) | x | oo | pi
resi: 2*sin(x)=-1 | x | -pi/6+2*k*pi, 7*pi/6+2*k*pi
vrednost: 2*acos(0)-pi | 0
vrednost: 2*acos(-1/2)-pi | pi/3
resi: 2*acos(x/2)-pi=pi/3 | x | -1
vrednost: 2*acos(-1)-pi | pi
vrednost: 2*acos(1)-pi | -pi
vrednost: 30-25*cos(pi/3) | 17.5
vrednost: 2*pi/(pi/300) | 600
vrednost: acos(-0.4) | 1.98231
vrednost: 300*acos(-0.4)/pi | 189.297
vrednost: 600-300*acos(-0.4)/pi | 410.703
vrednost: 600-600*acos(-0.4)/pi | 221.406
vrednost: 30-25*cos(pi*300/300) | 55
vrednost: 300/pi*acos((30-5)/25) | 0
vrednost: 300/pi*acos((30-55)/25) | 300
>>

:::simboli
x | independent variable (number or angle) | |
y | dependent variable, angle; in Example 3 the displacement of the loudspeaker cone | |
A | amplitude, maximum displacement of the loudspeaker cone | |
f | frequency of the note; in Example 2 and in Matura Question 1 the name of the function | | Hz
t | time | | s | in Matura Question 2 in milliseconds
t_1 | first time with the required value | | s | in Example 3 with the displacement $\frac{A}{2}$, in Matura Question 2 with the height $40\,\text{mm}$ (in ms)
t_2 | second time with the required value | | s | in Example 3 with the displacement $\frac{A}{2}$, in Matura Question 2 with the height $40\,\text{mm}$ (in ms)
x_1 | the solution given by the inverse function | x_1 = \arcsin a |
a | right-hand side of the equation $\sin x = a$ | |
k | any integer | |
D, D_f | domain | |
Z, Z_f | range | |
u | argument of arcsine | |
h | height of the weight above the table | h = 30 - 25\cos\frac{\pi t}{300} | mm | in Matura Question 2
:::
