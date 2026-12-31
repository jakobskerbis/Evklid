---
izvirnik: 1d4fb7a38513
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On the way to your holiday there is a sign by the road: “12% gradient”. It means that the road rises by $12\,\text{m}$ over $100\,\text{m}$ of horizontal distance. At home, the ramp into the garage rises by $60\,\text{cm}$ over $4\,\text{m}$ of horizontal distance. Which is steeper? And how many degrees is that if you measured the slope with a protractor?

A carpenter asks the same questions when drawing a roof frame, and so does a joiner when fixing a slanting support under a shelf. On a plan in a coordinate system, every batten is part of a **line**. We can write a line with several equations. Each quickly tells us something different: the gradient, the intersections with the axes or a point it passes through. From the equations we can then also calculate the angle between two battens.

## Razlaga

**1. Gradient-intercept form.** From the linear function you already know the form

$$y = kx + n$$

Here $k$ is the gradient (by how much $y$ changes when $x$ increases by $1$), and $n$ is the y-intercept: the line crosses the $y$-axis at the point $(0, n)$. This is called the **gradient-intercept form** (explicit form) of the equation of a line, because $y$ is expressed on its own.

*Hitri preizkus:* where does the line $y = -2x + 5$ cross the $y$-axis? (At the point $(0, 5)$.)

**2. General form.** We can also write the equation so that all the terms are on the left:

$$ax + by + c = 0$$

This is the **general** (implicit) form; $a$, $b$ and $c$ are real numbers, and $a$ and $b$ are not both $0$. The line $y = 2x + 3$ has the general form $2x - y + 3 = 0$.

We get back by expressing $y$. If $b \neq 0$, we get $k = -\dfrac{a}{b}$ and $n = -\dfrac{c}{b}$.

If $b = 0$, we are left with, for example, $x - 4 = 0$, so $x = 4$. This is a **vertical line** through all the points with x-coordinate $4$. It has no gradient-intercept form: as you move along it, $x$ does not change at all, so there is no gradient.

*Hitri preizkus:* what is $k$ for the line $6x + 2y - 1 = 0$? ($k = -\dfrac{6}{2} = -3$.)

**3. Intercept form.** The line $2x + 3y = 6$ crosses the $x$-axis at $x = 3$ (substitute $y = 0$) and the $y$-axis at $y = 2$ (substitute $x = 0$). These two numbers are the **intercepts** on the axes. If we divide the equation by $6$, we get $\dfrac{x}{3} + \dfrac{y}{2} = 1$. In general:

$$\frac{x}{m} + \frac{y}{n} = 1$$

This is the **intercept form**: $m$ is the intercept on the $x$-axis, $n$ the intercept on the $y$-axis. There must be $1$ on the right. A line through the origin and a line parallel to one of the axes do not have this form.

*Hitri preizkus:* where does the line $\dfrac{x}{-5} + \dfrac{y}{4} = 1$ cross the axes? (At the points $(-5, 0)$ and $(0, 4)$.)

**4. A line through a point and through two points.** If you know the gradient $k$ and one point $T(x_1, y_1)$ on the line, write

$$y - y_1 = k(x - x_1)$$

If you substitute the point $T$ ($x = x_1$, $y = y_1$), the left-hand side is $0$ and so is the right-hand side, so the line really passes through $T$. With two points you first calculate $k = \dfrac{y_2 - y_1}{x_2 - x_1}$, then use one of the points. If $x_1 = x_2$, the line is vertical: $x = x_1$.

*Hitri preizkus:* which line passes through $T(1, 4)$ and has $k = 3$? ($y - 4 = 3(x - 1)$, so $y = 3x + 1$.)

**5. Parallel and perpendicular lines.** Parallel lines are equally steep:

$$k_1 = k_2$$

Perpendicular lines have gradients whose product is $-1$:

$$k_1 \cdot k_2 = -1$$

So the line $y = 2x$ is perpendicular to $y = -\dfrac{1}{2}x + 4$, because $2 \cdot \left(-\dfrac{1}{2}\right) = -1$. An exception: a vertical line $x = \text{const.}$ is perpendicular to every horizontal line $y = n$.

:::premisli
A line has $k = 3$. Predict the gradient of a line perpendicular to it before you look. Why is it not $-3$?
---
$k_2 = -\dfrac{1}{3}$, since $3 \cdot \left(-\dfrac{1}{3}\right) = -1$. With $-3$ the product would be $-9$: the line would fall just as steeply as the first one rises, but there would be no right angle.
:::

**6. Angle of inclination.** The angle $\alpha$ that a line makes with the positive part of the $x$-axis is the **angle of inclination**; $0^\circ \le \alpha < 180^\circ$ holds. For an increasing line it is acute, for a decreasing line obtuse.

For $k = \dfrac{3}{4}$ you go from a point on the line $4$ units to the right and $3$ units up. This makes a right-angled triangle:

:::risba graf
opis: The line y = 3/4 x through the origin. The dashed right-angled triangle has a horizontal side from (0, 0) to (4, 0), of length 4, and a vertical side from (4, 0) to (4, 3), of length 3. The angle of inclination α is at the origin.
x: -1 .. 5 | 1 | x
y: -1 .. 4 | 1 | y
enako: da
f: 3/4*x | modra | -1 .. 5
črta: 0; 0 -> 4; 0 -> 4; 3 | oranžna črtkano
pravikot: 4; 0 | 0; 0 | 4; 3
napis: 2; 0 | 4 | pod
napis: 4; 1,5 | 3 | desno
napis: 0,9; 0,3 | α | desno
:::

We divide the side opposite the angle $\alpha$ (the rise) by the side next to the angle $\alpha$ (the run). This ratio is called the **tangent** of the angle: $\tan\alpha = \dfrac{3}{4}$. In a larger triangle with the same angle both sides increase in the same ratio, so the tangent depends only on the angle. And this ratio is exactly the gradient:

$$k = \tan\alpha$$

You get the angle from $k$ on a calculator with the $\tan^{-1}$ key (often SHIFT and tan). The calculator must be set to degrees (DEG). Here: $\alpha = \tan^{-1} 0.75 \approx 36.87^\circ$. For $k < 0$ the calculator returns a negative angle; the angle of inclination is then $180^\circ$ minus the angle you get for $|k|$ (e.g. for $k = -1$ we have $\alpha = 180^\circ - 45^\circ = 135^\circ$).

A few values are worth remembering (we get them from an isosceles right-angled triangle and from half of an equilateral triangle). For $k = 1$ the rise and the run are equal, the triangle is isosceles and so $\alpha = 45^\circ$:

| $k$ | $\alpha$ |
|---|---|
| $0$ | $0^\circ$ |
| $\frac{\sqrt{3}}{3}$ | $30^\circ$ |
| $1$ | $45^\circ$ |
| $\sqrt{3}$ | $60^\circ$ |
| $-1$ | $135^\circ$ |

*Hitri preizkus:* a road with a gradient of $12\,\%$ has $k = 0.12$. How many degrees is this? ($\tan^{-1} 0.12 \approx 6.84^\circ$; the ramp into the garage has $k = \dfrac{0.6}{4} = 0.15$ and $\alpha \approx 8.53^\circ$, so it is steeper.)

**7. Angle between two lines.** Two lines that intersect form two pairs of angles. The **angle between the lines** $\varphi$ is the smaller of them, so $0^\circ \le \varphi \le 90^\circ$. We calculate it from the gradients:

$$\tan\varphi = \left|\frac{k_2 - k_1}{1 + k_1 k_2}\right|$$

For $y = 2x$ and $y = -x + 1$: $\tan\varphi = \left|\dfrac{-1 - 2}{1 + 2 \cdot (-1)}\right| = 3$, so $\varphi \approx 71.57^\circ$. You get the same from the angles of inclination: $\alpha_1 \approx 63.43^\circ$, $\alpha_2 = 135^\circ$, the difference is $71.57^\circ$. If the difference were greater than $90^\circ$, we would subtract it from $180^\circ$.

Special cases:

- parallel lines ($k_1 = k_2$): $\varphi = 0^\circ$;
- perpendicular lines ($1 + k_1 k_2 = 0$): the fraction is not defined, $\varphi = 90^\circ$;
- one line is vertical: we cannot use the formula; a vertical line has an angle of inclination of $90^\circ$, so $\varphi = |90^\circ - \alpha|$.

:::premisli
Why is there an absolute value in the formula for $\tan\varphi$? What would you get without it if you swapped the lines?
---
Without it, swapping $k_1$ and $k_2$ would change the sign of the fraction, but the angle between the lines is always the same. The absolute value makes sure that we get a positive tangent, and so an acute angle between $0^\circ$ and $90^\circ$.
:::

In the simulation below (“Line through two points”) move one of the points so that the two points are on the same vertical line. Notice that the gradient disappears and the equation takes the form $x = \text{const.}$

## Rešeni primeri

### Example 1: from the general form to the other forms

A line has the equation $3x - 4y + 12 = 0$. Write it in gradient-intercept form and in intercept form. What are $k$ and $n$, and where does the line cross the axes?

**Podatki:** $3x - 4y + 12 = 0$, so $a = 3$, $b = -4$, $c = 12$
**Iščemo:** the gradient-intercept form, the intercept form, $k$, $n$, the intercepts

:::formula
$y = kx + n$ and $\dfrac{x}{m} + \dfrac{y}{n} = 1$
:::

**Rešitev:**

1. We express $y$: $4y = 3x + 12$, so $y = \dfrac{3}{4}x + 3$. Therefore $k = \dfrac{3}{4}$, $n = 3$.
2. For the intercept form we move the constant term to the right: $3x - 4y = -12$.
3. We divide by $-12$ so that there is $1$ on the right: $\dfrac{x}{-4} + \dfrac{y}{3} = 1$.
4. Check: at $y = 0$ the original equation gives $3x + 12 = 0$, so $x = -4$.
5. Answer: $y = \dfrac{3}{4}x + 3$ and $\dfrac{x}{-4} + \dfrac{y}{3} = 1$; the line crosses the $x$-axis at $(-4, 0)$ and the $y$-axis at $(0, 3)$.

### Example 2: through two points, and a perpendicular line

The line $p$ passes through the points $A(-1, 2)$ and $B(3, 10)$. Write the equation of the line $p$ and the equation of the line $q$ that passes through $A$ and is perpendicular to $p$. Write the line $q$ in general form.

**Podatki:** $A(-1, 2)$, $B(3, 10)$, $q \perp p$, $A$ lies on $q$
**Iščemo:** the equation of the line $p$ and the general form of the line $q$

:::formula
$k = \dfrac{y_2 - y_1}{x_2 - x_1}$, $y - y_1 = k(x - x_1)$, $k_1 \cdot k_2 = -1$
:::

**Rešitev:**

1. Gradient of the line $p$: $k_1 = \dfrac{10 - 2}{3 - (-1)} = \dfrac{8}{4} = 2$.
2. Through $A$: $y - 2 = 2(x + 1)$, so $p\colon y = 2x + 4$. Check with $B$: $2 \cdot 3 + 4 = 10$.
3. The perpendicular line has $k_2 = -\dfrac{1}{2}$, because we need $2 \cdot k_2 = -1$.
4. Through $A$: $y - 2 = -\dfrac{1}{2}(x + 1)$. We multiply by $2$: $2y - 4 = -x - 1$.
5. We move everything to the left: $x + 2y - 3 = 0$. Check with $A$: $-1 + 4 - 3 = 0$.
6. Answer: $p\colon y = 2x + 4$, $q\colon x + 2y - 3 = 0$.

### Example 3: the angle at the ridge of a roof

A carpenter draws the cross-section of a roof in a coordinate system with a unit of $1\,\text{m}$. The left slope goes from $(0, 0)$ to the ridge $(4, 3)$, the right one from the ridge to $(10, 0)$. Write the equations of the slopes, and calculate the angle between the lines and the angle that the slopes form at the ridge.

**Podatki:** $O(0, 0)$, ridge $S(4, 3)$, $D(10, 0)$, unit $1\,\text{m}$
**Iščemo:** the equations of the slopes, the angle between the lines $\varphi$, the angle at the ridge

:::formula
$\tan\varphi = \left|\dfrac{k_2 - k_1}{1 + k_1 k_2}\right|$, $k = \tan\alpha$
:::

**Rešitev:**

1. Left slope: $k_1 = \dfrac{3}{4} = 0.75$ and it passes through the origin, so $y = 0.75x$.
2. Right slope: $k_2 = \dfrac{0 - 3}{10 - 4} = -0.5$; through $S$: $y - 3 = -0.5(x - 4)$, so $y = -0.5x + 5$.
3. $\tan\varphi = \left|\dfrac{-0.5 - 0.75}{1 + 0.75 \cdot (-0.5)}\right| = \dfrac{1.25}{0.625} = 2$, so $\varphi \approx 63.43^\circ$.
4. The formula gives the acute angle. But at the ridge the roof is “open” downwards and the angle is obtuse: the supplementary angle, $180^\circ - 63.43^\circ = 116.57^\circ$.
5. Check with the angles of inclination: $\alpha_1 = \tan^{-1} 0.75 \approx 36.87^\circ$, the right slope falls at an angle of $\tan^{-1} 0.5 \approx 26.57^\circ$; these are the angles of the triangle at the base, so by the sum of the angles in a triangle the angle at the ridge is $180^\circ - 36.87^\circ - 26.57^\circ = 116.56^\circ$ (the difference in the last decimal place is due to rounding).
6. Answer: the slopes lie on $y = 0.75x$ and $y = -0.5x + 5$; the angle between the lines is approximately $63.43^\circ$, and at the ridge the slopes form an angle of approximately $116.57^\circ$.

### Example 4: your turn

A joiner fixes a slanting support under a shelf. In the sketch (unit $1\,\text{dm}$) the wall is the $y$-axis, and the support goes from $(0, 0)$ to $(3, 4)$. What angle does the support make with the wall?

**Podatki:** wall $x = 0$, support from $(0, 0)$ to $(3, 4)$, unit $1\,\text{dm}$
**Iščemo:** the angle $\varphi$ between the support and the wall

:::formula
$k = \tan\alpha$; for a vertical line $\varphi = |90^\circ - \alpha|$
:::

**Rešitev:**

1. The wall is the vertical line $x = 0$, so we cannot use the formula with $k_1$ and $k_2$.
2. Support: $k = \dfrac{4}{3}$.
3. Calculate the angle of inclination of the support and then the angle with the wall.

:::premisli
What are $\alpha$ and $\varphi$?
---
$\alpha = \tan^{-1} \dfrac{4}{3} \approx 53.13^\circ$, so $\varphi \approx 90^\circ - 53.13^\circ = 36.87^\circ$. The support makes an angle of approximately $36.87^\circ$ with the wall.
:::

## Pogoste napake

- **Gradient from the general form without the minus.** “For $3x - 4y + 12 = 0$ we have $k = 3$.” The number next to $x$ is $a$, not $k$; $y$ has not been expressed yet. Correction: express $y$ or use $k = -\dfrac{a}{b}$; here $k = \dfrac{3}{4}$.
- **Intercept form without dividing.** “$2x + 3y = 6$ is $\dfrac{x}{2} + \dfrac{y}{3} = 1$.” The coefficients are not the intercepts. You get the intercepts by substituting $y = 0$ and $x = 0$ or by dividing by the right-hand side: $\dfrac{x}{3} + \dfrac{y}{2} = 1$.
- **A perpendicular line with the wrong $k$.** “A line perpendicular to $k = 2$ has $k = -2$” (or $\dfrac{1}{2}$). Correction: take the reciprocal and change the sign, $k_2 = -\dfrac{1}{k_1}$; check that $k_1 k_2 = -1$.
- **Calculator in radians or the ratio upside down.** $\tan^{-1} 0.08$ in RAD mode gives $0.08$, not $4.57^\circ$. Anyone who divides the run by the rise gets the angle that completes the correct one to $90^\circ$. Correction: DEG mode, $k$ is always the rise divided by the run.
- **Angle between lines as a sum or too large a difference.** We do not add angles of inclination, and a difference above $90^\circ$ is not yet the angle between the lines. Correction: take $|\alpha_2 - \alpha_1|$, and if it is more than $90^\circ$, take $180^\circ$ minus that.

## Povzetek

| form | equation of the line |
|:-:|:-:|
| gradient-intercept | $y = kx + n$ |
| general | $ax + by + c = 0$ |
| intercept | $\frac{x}{m} + \frac{y}{n} = 1$ |

- In the intercept form $m$, $n$ are the intercepts on the axes.
- From the general form with $b \neq 0$ you get $k = -\frac{a}{b}$.
- For $b = 0$ the line is **vertical**, $x = \text{const.}$, and has no $k$.
- **Line through the point** $T(x_1, y_1)$:

$$y - y_1 = k(x - x_1)$$

- **Through two points**, first calculate:

$$k = \frac{y_2 - y_1}{x_2 - x_1}$$

- **Parallel** lines: $k_1 = k_2$.
- **Perpendicular** lines: $k_1 \cdot k_2 = -1$.
- **Angle of inclination**: $k = \tan\alpha$, $0^\circ \le \alpha < 180^\circ$.
- On a calculator use $\tan^{-1}$ in degrees (DEG).
- **Angle between two lines**, $0^\circ \le \varphi \le 90^\circ$:

$$\tan\varphi = \left|\frac{k_2 - k_1}{1 + k_1 k_2}\right|$$

- For a vertical line use the angles of inclination.

## Ponovitev

**Formule**
- $k = \frac{y_2 - y_1}{x_2 - x_1} = \tan\alpha$ (learn by heart)
- $y - y_1 = k(x - x_1)$ (learn by heart)
- $y = kx + n$; $ax + by + c = 0$: $k = -\frac{a}{b}$ (learn by heart)
- $\frac{x}{m} + \frac{y}{n} = 1$, $m$, $n$ intercepts on the axes (learn by heart)
- Parallel $k_1 = k_2$, perpendicular $k_1 k_2 = -1$ (learn by heart)
- $\tan\varphi = \left|\frac{k_2 - k_1}{1 + k_1 k_2}\right|$ (learn by heart)

**Postopek**
1. Calculate $k$ from two points or read it from the equation.
2. For a parallel or perpendicular line take $k_2 = k_1$ or $k_2 = -\frac{1}{k_1}$.
3. Write $y - y_1 = k(x - x_1)$ and rearrange into the required form.
4. For the angle: calculate $\tan\varphi$ or the angles of inclination ($\tan^{-1}$ in DEG).
5. Check that $0^\circ \le \varphi \le 90^\circ$.

**Pazi na**
- For $3x - 4y + 12 = 0$ we have $k = -\frac{a}{b} = \frac{3}{4}$, not $3$.
- You get the intercepts by dividing by the right-hand side: $2x + 3y = 6 \to \frac{x}{3} + \frac{y}{2} = 1$.
- Perpendicular line: the reciprocal with the sign changed, $k_1 k_2 = -1$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

A line passes through the point $T(2, 3)$ and is parallel to the line $3x + 2y - 1 = 0$. Write its equation in intercept form.

**Rešitev:**

1. From $3x + 2y - 1 = 0$ we express $y = -\dfrac{3}{2}x + \dfrac{1}{2}$, so $k = -\dfrac{3}{2}$. A parallel line has the same gradient.
2. Through $T$: $y - 3 = -\dfrac{3}{2}(x - 2)$, so $y = -\dfrac{3}{2}x + 6$.
3. We multiply by $2$ and rearrange: $3x + 2y = 12$. We divide by $12$: $\dfrac{x}{4} + \dfrac{y}{6} = 1$.
4. Answer: $\dfrac{x}{4} + \dfrac{y}{6} = 1$.

**Točkovanje:** 1 mark for $k = -\dfrac{3}{2}$, 1 mark for the equation of the line through $T$ (in any form), 1 mark for the intercept form.

### Question 2: shorter structured question, 7 marks, Paper 2 (with a calculator)

A triangle with vertices $A(-2, 1)$, $B(4, 4)$ and $C(3, -3)$ is given.

a) Write the equations of the lines $AB$ and $AC$ in general form. (2 marks)
b) Calculate the angle of inclination of the line $AC$. Round the result to the nearest hundredth of a degree. (2 marks)
c) Calculate the interior angle of the triangle at the vertex $A$. Round the result to the nearest hundredth of a degree. (3 marks)

**Rešitev:**

1. a) $k_1 = \dfrac{4 - 1}{4 - (-2)} = \dfrac{1}{2}$; through $A$: $y - 1 = \dfrac{1}{2}(x + 2)$, so $2y - 2 = x + 2$ and $AB\colon x - 2y + 4 = 0$.
2. a) $k_2 = \dfrac{-3 - 1}{3 - (-2)} = -\dfrac{4}{5}$; through $A$: $y - 1 = -\dfrac{4}{5}(x + 2)$, so $5y - 5 = -4x - 8$ and $AC\colon 4x + 5y + 3 = 0$.
3. b) Because $k_2 = -0.8 < 0$, the angle of inclination is obtuse. For $|k_2| = 0.8$ we get $\tan^{-1} 0.8 \approx 38.66^\circ$.
4. b) Angle of inclination of the line $AC$: $\alpha_2 \approx 180^\circ - 38.66^\circ = 141.34^\circ$.
5. c) $\tan\varphi = \left|\dfrac{-\frac{4}{5} - \frac{1}{2}}{1 + \frac{1}{2} \cdot \left(-\frac{4}{5}\right)}\right| = \dfrac{\frac{13}{10}}{\frac{3}{5}} = \dfrac{13}{6}$, so $\varphi = \tan^{-1} \dfrac{13}{6} \approx 65.22^\circ$.
6. c) The points $B$ and $C$ lie to the right of $A$: the ray $AB$ rises at an angle of $\tan^{-1} 0.5 \approx 26.57^\circ$, and the ray $AC$ falls at an angle of $38.66^\circ$ to the horizontal. The angle between the rays is approximately $26.57^\circ + 38.66^\circ \approx 65.2^\circ$, which is less than $90^\circ$, so the interior angle is acute and equal to $\varphi$.
7. Answer: $AB\colon x - 2y + 4 = 0$, $AC\colon 4x + 5y + 3 = 0$; the angle of inclination of the line $AC$ is approximately $141.34^\circ$; the interior angle at $A$ is approximately $65.22^\circ$.

**Točkovanje:** a) 1 mark for the equation of the line $AB$, 1 mark for the equation of the line $AC$; b) 1 mark for $k_2 = -0.8$ and the angle $38.66^\circ$; 1 mark for $141.34^\circ$; c) 1 mark for $\tan\varphi = \dfrac{13}{6}$, 1 mark for $65.22^\circ$; 1 mark for justifying that the interior angle is acute (and not $180^\circ - \varphi$).

### Oral question 1

:::premisli
List the forms of the equation of a line in the plane and for each explain what we read directly from it.
---
The gradient-intercept form $y = kx + n$ gives the gradient $k$ and the y-intercept $n$, that is, the intersection with the $y$-axis at the point $(0, n)$. The general form $ax + by + c = 0$, where $a$ and $b$ are not both $0$, covers all lines, including vertical ones; for $b \ne 0$ we have $k = -\dfrac{a}{b}$. The intercept form $\dfrac{x}{m} + \dfrac{y}{n} = 1$ gives the intercepts on the axes, since the line crosses the axes at the points $(m, 0)$ and $(0, n)$. A line through the origin and a line parallel to one of the axes do not have this form. The form $y - y_1 = k(x - x_1)$ gives the gradient and the point $(x_1, y_1)$ through which the line passes.
:::

### Oral question 2

:::premisli
Justify why the gradient of a line is equal to the tangent of its angle of inclination.
---
On an increasing line we choose a point and move from it by a run of $d > 0$ to the right; the line rises by $kd$. The run, the rise and the part of the line form a right-angled triangle in which the angle of inclination $\alpha$ is next to the horizontal side. The tangent of the angle is the ratio of the opposite side to the adjacent side, so $\tan\alpha = \dfrac{kd}{d} = k$, which does not depend on the choice of $d$. For a decreasing line the angle of inclination is obtuse; its supplementary angle $180^\circ - \alpha$ is acute and has the tangent $|k|$, so $\tan\alpha = -\tan(180^\circ - \alpha) = -|k| = k$.
:::

### Oral question 3

:::premisli
When are two lines parallel and when are they perpendicular? Explain using the gradients and give an example.
---
Non-vertical lines are parallel when they have equal gradients, $k_1 = k_2$, since they are equally steep. They are perpendicular when the product of the gradients is $k_1 \cdot k_2 = -1$, so $k_2 = -\dfrac{1}{k_1}$. For example, the line $y = 2x + 1$ is parallel to the line $y = 2x - 3$ and perpendicular to the line $y = -\dfrac{1}{2}x$. A vertical line is perpendicular to every horizontal line, although a vertical line has no gradient.
:::

## Drugače: Na sliki

The roof from Example 3 in a picture:

:::risba graf
opis: Cross-section of a roof. The left slope goes from (0, 0) to the ridge S (4, 3), the right one from S to (10, 0). At the ridge there is an obtuse angle of 116.57°. A grey dashed line extends the left slope beyond the ridge; between the extension and the right slope there is an acute angle of 63.43°.
x: 0 .. 10 | 1 | x (m)
y: 0 .. 4 | 1 | y (m)
enako: da
črta: 0; 0 -> 4; 3 -> 10; 0 | modra debelo
črta: 4; 3 -> 5,2; 3,9 | siva črtkano
točka: 4; 3 | S | levo
napis: 4; 2,6 | 116,57° | pod
napis: 5,2; 3,3 | 63,43° | desno
:::

When two lines intersect, four angles are formed: two equal obtuse ones and two equal acute ones. The acute and the obtuse angle add up to $180^\circ$. The formula for $\tan\varphi$ always returns the acute one (the extension of the left slope and the right slope). Only the picture tells you which of the two you need: the carpenter measures the obtuse one at the ridge.

In the picture you see the gradient as a step: $1$ to the right and $k$ up. For the left slope the step is $1$ to the right and $0.75$ up, for the right one $1$ to the right and $0.5$ down.

## Drugače: Bolj natančno

**Why $k_1 k_2 = -1$.** The step of a line with gradient $k$ is “$1$ right, $k$ up”. If you rotate it by $90^\circ$, it becomes “$k$ left, $1$ up”. So the new line has gradient $\dfrac{1}{-k} = -\dfrac{1}{k}$, and indeed $k \cdot \left(-\dfrac{1}{k}\right) = -1$.

**Where the formula for the angle comes from.** The angle between two lines is the difference of the angles of inclination, $\varphi = |\alpha_2 - \alpha_1|$ (or $180^\circ$ minus that). From $\tan\alpha_1 = k_1$ and $\tan\alpha_2 = k_2$ we get the formula for $\tan\varphi$ by the rule for the tangent of a difference of angles, which you will meet in the third year of secondary school with trigonometric functions.

**Which form covers all lines.** Only the general form. The gradient-intercept form leaves out vertical lines, and the intercept form also leaves out lines through the origin and horizontal lines. So in problems where the line “can be anything”, it is better to start with the general form $ax + by + c = 0$.

## Preveri se

? Read from the graph where the line crosses the axes. What is its intercept form?
:::risba graf
opis: A decreasing line that crosses the x-axis at the point A (3, 0) and the y-axis at the point B (0, 2).
x: -1 .. 4 | 1 | x
y: -1 .. 3 | 1 | y
enako: da
f: -2/3*x + 2 | modra | -1 .. 4
točka: 3; 0 | A | nad
točka: 0; 2 | B | desno
:::
+ $\dfrac{x}{3} + \dfrac{y}{2} = 1$
- $\dfrac{x}{2} + \dfrac{y}{3} = 1$
~ You swapped the intercepts: under $x$ goes the intercept on the $x$-axis (point $A$), under $y$ the intercept on the $y$-axis.
- $3x + 2y = 1$
~ The intercepts are not coefficients but denominators: $\dfrac{x}{m} + \dfrac{y}{n} = 1$.
- $\dfrac{x}{3} - \dfrac{y}{2} = 1$
~ This line would cross the $y$-axis at $-2$, but on the graph $B$ is above the $x$-axis.
> The intercepts are $m = 3$ and $n = 2$, so $\dfrac{x}{3} + \dfrac{y}{2} = 1$.

? Why can't we use the formula $\tan\varphi = \left|\dfrac{k_2 - k_1}{1 + k_1 k_2}\right|$ for the lines $y = 2x$ and $y = -\dfrac{1}{2}x + 3$?
- Because the lines are parallel, so they do not intersect.
~ They would be parallel if $k_1 = k_2$. Here $k_1 \cdot k_2 = -1$, which is the condition for perpendicular lines.
+ Because $1 + k_1 k_2 = 0$: the lines are perpendicular and $\varphi = 90^\circ$.
- Because one of the lines has a negative gradient.
~ A negative $k$ is not a problem in the formula; that is why the absolute value is there.
> $1 + 2 \cdot \left(-\dfrac{1}{2}\right) = 0$, and we do not divide by $0$. The tangent of the angle $90^\circ$ does not exist, but the lines are perpendicular.

? A wheelchair ramp rises by $40\,\text{cm}$ over $5\,\text{m}$ of horizontal distance. Calculate its angle of inclination in degrees, rounded to two decimal places.
= 4.57 ° | 0.05
~ 0.08 | This is the gradient, not the angle; or else the calculator was in radians. Use $\tan^{-1}$ in DEG mode.
~ 85.43 | You divided the run by the rise. The gradient is the rise divided by the run.
~ 82.87 | You did not convert centimetres to metres: $\dfrac{40}{5} = 8$ is not the correct $k$.
> $k = \dfrac{0.4\,\text{m}}{5\,\text{m}} = 0.08$, $\alpha = \tan^{-1} 0.08 \approx 4.57^\circ$.

? For which value of $a$ is the line $ax + 2y - 6 = 0$ parallel to the line $y = 3x + 1$?
- $a = 6$
~ You forgot the minus: from $2y = -ax + 6$ it follows that $k = -\dfrac{a}{2}$.
+ $a = -6$
- $a = -\dfrac{2}{3}$
~ You would get this if $k = -\dfrac{2}{a}$; the fraction is upside down.
- $a = \dfrac{2}{3}$
~ This is the condition for perpendicular lines ($k = -\dfrac{1}{3}$), but parallel lines have equal $k$.
> $k = -\dfrac{a}{2} = 3$, so $a = -6$. The line is $-6x + 2y - 6 = 0$, or $y = 3x + 3$.

? (no calculator) A joiner has two battens in a sketch, lying on the lines $y = x$ and $y = \sqrt{3}\,x$. What angle in degrees do the battens form? Use the table of angles of inclination from the explanation.
= 15 ° | 0
~ 105 | You added the angles of inclination. The angle between the lines is the difference.
~ 75 | This is $180^\circ - 105^\circ$; first you wrongly added the angles.
~ 60 | This is only the angle of inclination of the second batten.
> $\alpha_1 = 45^\circ$ ($k = 1$), $\alpha_2 = 60^\circ$ ($k = \sqrt{3}$), so $\varphi = 60^\circ - 45^\circ = 15^\circ$.

<<RACUN
resi: 3*x-4*y+12=0 | y | 3*x/4+3
resi: 3*x+12=0 | x | -4
vrednost: (10-2)/(3-(-1)) | 2
resi: y-2=-(x+1)/2 | y | -x/2+3/2
resi: y=0.75*x, y=-0.5*x+5 | x, y | x=4, y=3
vrednost: abs((-0.5-0.75)/(1+0.75*(-0.5))) | 2
vrednost: atan(2)*180/pi | 63.43
vrednost: 180-atan(2)*180/pi | 116.57
vrednost: atan(0.75)*180/pi | 36.87
vrednost: atan(0.5)*180/pi | 26.57
vrednost: atan(4/3)*180/pi | 53.13
vrednost: 90-atan(4/3)*180/pi | 36.87
vrednost: atan(0.12)*180/pi | 6.84
vrednost: atan(0.15)*180/pi | 8.53
vrednost: atan(3)*180/pi | 71.57
vrednost: atan(0.08)*180/pi | 4.57
resi: -a/2=3 | a | -6
vrednost: atan(sqrt(3))*180/pi-atan(1)*180/pi | 15
resi: 3*x+2*y-1=0 | y | -3*x/2+1/2
resi: y-3=-3/2*(x-2) | y | -3*x/2+6
resi: 3*x+2*y=12, y=0 | x, y | x=4, y=0
resi: 3*x+2*y=12, x=0 | x, y | x=0, y=6
vrednost: (4-1)/(4-(-2)) | 1/2
vrednost: (-3-1)/(3-(-2)) | -4/5
resi: y-1=(x+2)/2 | y | x/2+2
resi: y-1=-4*(x+2)/5 | y | -4*x/5-3/5
resi: x-2*y+4=0 | y | x/2+2
resi: 4*x+5*y+3=0 | y | -4*x/5-3/5
vrednost: atan(0.8)*180/pi | 38.66
vrednost: 180-atan(0.8)*180/pi | 141.34
vrednost: abs((-4/5-1/2)/(1+(1/2)*(-4/5))) | 13/6
vrednost: atan(13/6)*180/pi | 65.22
vrednost: atan(0.5)*180/pi+atan(0.8)*180/pi | 65.22
>>

:::simboli
x, y | coordinates of a point on the line | | 
k | gradient | k = \tan\alpha | | rise for a run of $1$ to the right
n | y-intercept, i.e. the intercept on the $y$-axis | | | 
a, b, c | coefficients and constant term of the general form | | | $a$ and $b$ are not both $0$
m | intercept on the $x$-axis | | | 
x_1, y_1 | coordinates of the given point $T$ | | | 
x_2, y_2 | coordinates of the second point | | | 
k_1, k_2 | gradients of the first and second lines | | | 
\alpha | angle of inclination | \tan\alpha = k | ° | $0^\circ \le \alpha < 180^\circ$
\varphi | angle between two lines | | ° | $0^\circ \le \varphi \le 90^\circ$
\alpha_1, \alpha_2 | angles of inclination of the first and second lines | | ° | 
:::
