---
izvirnik: abaaa4b0f84e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An architect is drawing the floor plan of a new shopping centre. She puts the origin in a corner of the building, and the unit is the metre. In the middle of the atrium there will be an elliptical fountain with its centre at the point $(12, 8)$, with the longer semi-axis $6\,\mathrm{m}$ in the direction of the $x$-axis and the shorter one $4\,\mathrm{m}$. The equation $\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$ does not help here, because the centre is not at the origin. In addition, a trader wants a straight row of stalls beside the fountain that only touches the edge of the fountain.

Both questions are old. Apollonius of Perga investigated conics and their tangents geometrically, with lines and circles. Descartes turned curves into equations. He looked for the normal, and with it the tangent, by requiring a **double** intersection, that is, a double solution of the equation. This idea lives on in the condition that the discriminant is equal to zero, $D = 0$.

## Razlaga

For a circle we wrote the centre as $S(p, q)$. Because $p$ means the parameter of a parabola, from now on we will write the centre of an ellipse and a hyperbola and the vertex of a parabola as $S(x_0, y_0)$.

**1. The translation in a picture.** The dashed ellipse in the picture has its centre at the origin, a semi-axis $3$ along the $x$-axis and a semi-axis $2$ along the $y$-axis. The solid ellipse is the same ellipse, translated by $2$ to the right and $3$ down.

:::risba graf
opis: Two equal ellipses with semi-axes 3 (horizontal) and 2 (vertical). The grey dashed one has its centre at the origin. The blue solid one is translated by 2 to the right and 3 down; its centre is S(2, −3), and its vertices are (−1, −3), (5, −3), (2, −1) and (2, −5). An arrow points from the origin to the point S.
x: -4 .. 6 | 1 | x
y: -6 .. 3 | 1 | y
enako: da
f: 2*sqrt(1 - x^2/9) | siva črtkano | -3 .. 3
f: -2*sqrt(1 - x^2/9) | siva črtkano | -3 .. 3
f: -3 + 2*sqrt(1 - (x - 2)^2/9) | modra debelo | -1 .. 5
f: -3 - 2*sqrt(1 - (x - 2)^2/9) | modra debelo | -1 .. 5
puščica: 0; 0 -> 2; -3
točka: 2; -3 | S | desno
točka: 5; -3
točka: -1; -3
točka: 2; -1
točka: 2; -5
:::

Every point moves by the same vector. The table shows the vertices and the centre:

| dashed ellipse | solid ellipse |
|---|---|
| $(3, 0)$ | $(5, -3)$ |
| $(-3, 0)$ | $(-1, -3)$ |
| $(0, 2)$ | $(2, -1)$ |
| $(0, -2)$ | $(2, -5)$ |
| centre $(0, 0)$ | centre $(2, -3)$ |

Now the way back: a point $(x, y)$ lies on the solid ellipse if the point $(x - 2, y + 3)$, that is, $2$ to the left and $3$ up, lies on the dashed one. So in the equation of the dashed one we substitute $x - 2$ for $x$ and $y + 3$ for $y$: we get $\frac{(x - 2)^2}{9} + \frac{(y + 3)^2}{4} = 1$. In general, an ellipse with centre $S(x_0, y_0)$ has the equation

$$\frac{(x - x_0)^2}{a^2} + \frac{(y - y_0)^2}{b^2} = 1$$

As for a circle, the brackets contain minus the coordinate of the centre. The shape, the semi-axes and the linear eccentricity $e = \sqrt{a^2 - b^2}$ stay the same; only the centre and the foci move. For $a > b$ the foci are $F_{1{,}2}(x_0 \pm e, y_0)$. A circle is a special case with $a = b = r$.

In the simulation below (“Ellipse, hyperbola and parabola”) set an ellipse with a = 3 and b = 2, like the dashed ellipse in the picture, and drag the point T along it. Notice that the sum of the distances to the foci stays $2a = 6$. Then set b = 3: the foci merge at the centre and you get a circle.

:::premisli
Predict where the centre of the ellipse $\frac{(x + 1)^2}{4} + \frac{(y - 5)^2}{25} = 1$ is and on which line its foci lie.
---
The centre is $S(-1, 5)$, because $x + 1 = x - (-1)$. The larger denominator $25$ is under $y$, so the longer axis is vertical. The foci lie on the line $x = -1$, at a distance $\sqrt{25 - 4} = \sqrt{21}$ from the centre.
:::

**2. From a circle by stretching (Higher Level).** In the picture the dashed curve is the circle $x^2 + y^2 = 25$. We bring each of its points closer to the $x$-axis: we multiply the coordinate $y$ by $\frac35$, while the coordinate $x$ stays. The solid ellipse is formed.

:::risba graf
opis: A grey dashed circle with its centre at the origin and radius 5. A blue solid ellipse with semi-axes 5 (horizontal) and 3 (vertical). Arrows show where the points of the circle move: from (0, 5) to (0, 3), from (3, 4) to (3; 2.4) and from (−4, 3) to (−4; 1.8).
x: -6 .. 6 | 1 | x
y: -6 .. 6 | 1 | y
enako: da
krog: 0; 0 | 5 | siva črtkano
f: 3*sqrt(1 - x^2/25) | modra debelo | -5 .. 5
f: -3*sqrt(1 - x^2/25) | modra debelo | -5 .. 5
puščica: 0; 5 -> 0; 3
puščica: 3; 4 -> 3; 2,4
puščica: -4; 3 -> -4; 1,8
:::

| on the circle | after stretching |
|---|---|
| $(0, 5)$ | $(0, 3)$ |
| $(3, 4)$ | $(3, 2.4)$ |
| $(-4, 3)$ | $(-4, 1.8)$ |
| $(5, 0)$ | $(5, 0)$ |

Now with symbols. The point $(x, y)$ on the ellipse came from the point $\left(x, \frac53 y\right)$ on the circle, since going back we multiply by the reciprocal factor $\frac53$. This point satisfies the equation of the circle: $x^2 + \left(\frac53 y\right)^2 = 25$. We divide by $25$ and get $\frac{x^2}{25} + \frac{y^2}{9} = 1$. In general: the circle $x^2 + y^2 = a^2$, stretched along the $y$-axis by the factor $\frac{b}{a}$, is an ellipse with semi-axes $a$ and $b$. A factor less than $1$ compresses the circle, a larger one stretches it. For a circle with centre $S(x_0, y_0)$ we stretch relative to the line $y = y_0$ and get a translated ellipse.

**3. A hyperbola in translated position (Higher Level).** The translation works in the same way:

$$\frac{(x - x_0)^2}{a^2} - \frac{(y - y_0)^2}{b^2} = 1$$

The asymptotes pass through the centre: $y - y_0 = \pm\frac{b}{a}(x - x_0)$. The foci are $(x_0 \pm e, y_0)$ with $e = \sqrt{a^2 + b^2}$.

Example: in the equation $9x^2 - 16y^2 - 36x - 32y - 124 = 0$ we group the terms and complete the squares. From $9(x^2 - 4x) - 16(y^2 + 2y) = 124$ we get $9(x - 2)^2 - 36 - 16(y + 1)^2 + 16 = 124$, that is, $9(x - 2)^2 - 16(y + 1)^2 = 144$. After dividing by $144$ this is $\frac{(x - 2)^2}{16} - \frac{(y + 1)^2}{9} = 1$: centre $S(2, -1)$, $a = 4$, $b = 3$, $e = 5$.

:::risba graf
opis: A hyperbola with centre S(2, −1), vertices (−2, −1) and (6, −1) and foci F₁(−3, −1) and F₂(7, −1). The grey dashed lines through S are the asymptotes with gradients 3/4 and −3/4. The branches open to the left and to the right.
x: -6 .. 10 | 2 | x
y: -8 .. 6 | 2 | y
enako: da
f: -1 + 3/4*(x - 2) | siva črtkano
f: -1 - 3/4*(x - 2) | siva črtkano
f: -1 + 3/4*sqrt((x - 2)^2 - 16) | modra debelo | 6 .. 10
f: -1 - 3/4*sqrt((x - 2)^2 - 16) | modra debelo | 6 .. 10
f: -1 + 3/4*sqrt((x - 2)^2 - 16) | modra debelo | -6 .. -2
f: -1 - 3/4*sqrt((x - 2)^2 - 16) | modra debelo | -6 .. -2
točka: 2; -1 | S | pod
točka: -3; -1 | F_1 | pod
točka: 7; -1 | F_2 | pod
:::

**4. A parabola in translated position (Higher Level).** A parabola with vertex $T(x_0, y_0)$ and an axis parallel to the $x$-axis has the equation

$$(y - y_0)^2 = 2p(x - x_0)$$

The focus is $F\left(x_0 + \frac{p}{2}, y_0\right)$, the directrix $x = x_0 - \frac{p}{2}$. If you swap the roles of $x$ and $y$, you get the parabola $(x - x_0)^2 = 2p(y - y_0)$, which opens upwards. This is the graph of a quadratic function: from $y = x^2 - 4x + 7$ you get $(x - 2)^2 = y - 3$, vertex $(2, 3)$.

Which conic a general equation hides can be seen just by looking at the squares $x^2$ and $y^2$ in the equation (the hyperbola and the parabola are Higher Level):

| $x^2$ and $y^2$ | conic |
|---|---|
| equal coefficients | circle |
| same signs | ellipse |
| opposite signs | hyperbola |
| only one of them | parabola |

After completing the square, the right-hand side must be positive for an ellipse, otherwise there is no curve, just as for a circle. For a hyperbola the right-hand side must be different from $0$, otherwise we get two lines.

**5. Intersections with a line.** You look for the common points of a conic and a line in the same way as for a circle: you solve the system of both equations. From the equation of the line you express one variable and substitute it into the equation of the conic. For an ellipse you get a quadratic equation. Two solutions give two intersections. If there are no real solutions, the line does not intersect the ellipse.

Example: the ellipse $\frac{x^2}{100} + \frac{y^2}{25} = 1$ and the line $y = \frac12 x + 1$. We multiply the equation of the ellipse by $100$: $x^2 + 4y^2 = 100$. We substitute $y$: $x^2 + 4\left(\frac14 x^2 + x + 1\right) = 100$, so $2x^2 + 4x - 96 = 0$, that is, $x^2 + 2x - 48 = 0$. The discriminant is $4 + 192 = 196 = 14^2$, so $x = \frac{-2 \pm 14}{2}$: $x = 6$ or $x = -8$. We get the y-coordinates from the equation of the line, $y = 4$ and $y = -3$. The intersections are $P_1(6, 4)$ and $P_2(-8, -3)$. Check for $P_1$: $\frac{36}{100} + \frac{16}{25} = 0.36 + 0.64 = 1$.

:::risba graf
opis: An ellipse with its centre at the origin, a semi-axis 10 along the x-axis and 5 along the y-axis. The orange line y = x/2 + 1 intersects it at the points P₁(6, 4) and P₂(−8, −3).
x: -11 .. 11 | 1 | x
y: -6 .. 7 | 1 | y
enako: da
f: 5*sqrt(1 - x^2/100) | modra debelo | -10 .. 10
f: -5*sqrt(1 - x^2/100) | modra debelo | -10 .. 10
f: x/2 + 1 | oranžna | -11 .. 11
točka: 6; 4 | P_1 | nad
točka: -8; -3 | P_2 | pod
:::

Graphically, you read the intersections off a sketch. The sketch also tells you how many solutions the calculation must give. For a hyperbola and a parabola the procedure is the same. Only for a line parallel to an asymptote of the hyperbola (but not the asymptote itself, which does not intersect the hyperbola at all) or to the axis of the parabola is the equation linear, giving just one intersection.

**6. The tangent at a point of a conic (Higher Level).** For a point $T_1(x_1, y_1)$ that **lies** on the conic the rule is short: in each square replace one factor with the coordinate of the point. For an ellipse the equation of the tangent is

$$\frac{(x_1 - x_0)(x - x_0)}{a^2} + \frac{(y_1 - y_0)(y - y_0)}{b^2} = 1$$

for a hyperbola there is a minus between the fractions. For the parabola $(y - y_0)^2 = 2p(x - x_0)$ we split the term $2p(x - x_0)$ into two halves, $p(x - x_0) + p(x_1 - x_0)$, so the equation of the tangent is

$$(y_1 - y_0)(y - y_0) = p\big((x - x_0) + (x_1 - x_0)\big)$$

For a conic with its centre or vertex at the origin the rule becomes shorter: the tangent of an ellipse is $\frac{x_1 x}{a^2} + \frac{y_1 y}{b^2} = 1$, of a hyperbola $\frac{x_1 x}{a^2} - \frac{y_1 y}{b^2} = 1$, and of the parabola $y^2 = 2px$ it is $y_1 y = p(x + x_1)$.

**7. The tangent with the discriminant (Higher Level).** When you know the direction of the tangent or a point outside the conic, use the same procedure as for a circle. You substitute the line $y = kx + n$ into the equation of the conic and get a quadratic equation in $x$. The discriminant tells you the position: $D > 0$ a secant, $D = 0$ a tangent, $D < 0$ a line that misses the conic. For conics with their centre or vertex at the origin this calculation gives the tangency condition: for an ellipse $a^2k^2 + b^2 = n^2$, for a hyperbola $a^2k^2 - b^2 = n^2$ (for lines that are not parallel to an asymptote, that is, $a^2k^2 \ne b^2$; otherwise the condition gives $n = 0$, which is an asymptote and not a tangent), for the parabola $y^2 = 2px$ the condition $p = 2kn$.

:::premisli
A line parallel to an asymptote of a hyperbola (but not the asymptote itself) intersects the hyperbola in exactly one point. Why is it nevertheless not a tangent?
---
When you substitute it, the terms with $x^2$ cancel and a linear equation remains. There is no discriminant at all, and the one solution means an intersection, not a contact: the line passes from one side of the branch to the other. A tangent is only a line for which the quadratic equation has a double solution.
:::

## Rešeni primeri

### Example 1 (easier): an ellipse from the general form

Determine the centre, the semi-axes and the foci of the curve $4x^2 + 9y^2 - 16x + 54y + 61 = 0$.

**Podatki:** the equation $4x^2 + 9y^2 - 16x + 54y + 61 = 0$
**Iščemo:** the centre $S$, the semi-axes $a$ and $b$, the foci $F_1$ and $F_2$

:::formula
$x^2 - 4x = (x - 2)^2 - 4$; $\frac{(x - x_0)^2}{a^2} + \frac{(y - y_0)^2}{b^2} = 1$; $e = \sqrt{a^2 - b^2}$
:::

**Rešitev:**

1. We group the terms with the same variable and take out the coefficients: $4(x^2 - 4x) + 9(y^2 + 6y) = -61$.
2. We complete the squares. We subtract what we added, multiplied by the coefficient in front of the brackets: $4(x - 2)^2 - 16 + 9(y + 3)^2 - 81 = -61$.
3. We move the constants to the right: $-61 + 16 + 81 = 36$, so $4(x - 2)^2 + 9(y + 3)^2 = 36$.
4. We divide by $36$, so that the right-hand side is $1$: $\frac{(x - 2)^2}{9} + \frac{(y + 3)^2}{4} = 1$.
5. The centre is $S(2, -3)$, $a = 3$, $b = 2$. Linear eccentricity $e = \sqrt{9 - 4} = \sqrt5 \approx 2.24$.
6. Answer: this is the solid ellipse from the first picture. Centre $S(2, -3)$, semi-axes $3$ and $2$, foci $F_{1{,}2}(2 \pm \sqrt5, -3)$.

### Example 2 (Higher Level): a parabola and the tangent at one of its points

A curve has the equation $y^2 - 4y - 8x + 28 = 0$. Determine the vertex, the focus and the directrix. Also write down the tangent at the point of the curve with y-coordinate $6$.

**Podatki:** $y^2 - 4y - 8x + 28 = 0$, the point $T_1$ on the curve with $y_1 = 6$
**Iščemo:** the vertex $T$, the focus $F$, the directrix, the tangent at $T_1$

:::formula
$(y - y_0)^2 = 2p(x - x_0)$, $F\left(x_0 + \frac{p}{2}, y_0\right)$, directrix $x = x_0 - \frac{p}{2}$; tangent $(y_1 - y_0)(y - y_0) = p\big((x - x_0) + (x_1 - x_0)\big)$
:::

**Rešitev:**

1. Only $y$ is squared, so this is a parabola. We complete the square: $y^2 - 4y = (y - 2)^2 - 4$, so $(y - 2)^2 = 8x - 24 = 8(x - 3)$.
2. The vertex is $T(3, 2)$, $2p = 8$, so $p = 4$. Focus $F(5, 2)$, directrix $x = 1$.
3. The point $T_1$: from $(6 - 2)^2 = 8(x_1 - 3)$ it follows that $16 = 8(x_1 - 3)$ and $x_1 = 5$. So $T_1(5, 6)$.
4. Tangent: $(6 - 2)(y - 2) = 4\big((x - 3) + (5 - 3)\big)$, so $4(y - 2) = 4(x - 1)$ and $y = x + 1$.
5. Check with the discriminant: we substitute $y = x + 1$ and get $(x - 1)^2 = 8(x - 3)$, that is, $x^2 - 10x + 25 = 0$. The discriminant is $100 - 100 = 0$, a double solution $x = 5$.

:::risba graf
opis: A parabola with vertex T(3, 2) that opens to the right; the focus is F(5, 2), the directrix is the grey dashed vertical line x = 1. The orange line y = x + 1 touches the parabola at the point T₁(5, 6).
x: -1 .. 9 | 1 | x
y: -5 .. 9 | 1 | y
enako: da
f: 2 + sqrt(8*(x - 3)) | modra debelo | 3 .. 9
f: 2 - sqrt(8*(x - 3)) | modra debelo | 3 .. 9
f: x + 1 | oranžna | -1 .. 8
črta: 1; -5 -> 1; 9 | siva črtkano
točka: 3; 2 | T | levo
točka: 5; 2 | F | pod
točka: 5; 6 | T_1 | levo
:::

6. Answer: vertex $T(3, 2)$, focus $F(5, 2)$, directrix $x = 1$, the tangent at $T_1(5, 6)$ is $y = x + 1$.

### Example 3 (harder, Higher Level): stalls beside the fountain

The fountain from the introduction has the equation $\frac{(x - 12)^2}{36} + \frac{(y - 8)^2}{16} = 1$ (the unit is the metre). The trader wants a row of stalls along the straight path $y = \frac12 x + n$ that touches the edge of the fountain on the south side (below the fountain). Determine $n$ and the point of contact.

**Podatki:** centre $S(12, 8)$, $a = 6\,\mathrm{m}$, $b = 4\,\mathrm{m}$, gradient of the path $k = \frac12$, the path is below the fountain
**Iščemo:** $n$ and the point of contact

:::formula
$\frac{(x - 12)^2}{36} + \frac{(y - 8)^2}{16} = 1$, $y = \frac12 x + n$; a tangent when $D = 0$
:::

**Rešitev:**

1. We simplify the calculation with a translation: $u = x - 12$, $v = y - 8$. The ellipse then has its centre at the origin, $\frac{u^2}{36} + \frac{v^2}{16} = 1$. The line becomes $v = \frac12 u + m$ with $m = n - 2$, since $y - 8 = \frac12(u + 12) + n - 8$.
2. We substitute $v$ into the ellipse and multiply by $144$: $4u^2 + 9\left(\frac12 u + m\right)^2 = 144$. After multiplying by $4$ and rearranging: $25u^2 + 36mu + 36m^2 - 576 = 0$.
3. Discriminant: $D = (36m)^2 - 4 \cdot 25 \cdot (36m^2 - 576) = 57600 - 2304m^2$. From $D = 0$ it follows that $m^2 = 25$, so $m = 5$ or $m = -5$.
4. The path below the fountain has the smaller intercept: $m = -5$, so $n = m + 2 = -3$. (With $m = 5$ the path would be above the fountain.)
5. Double solution: $u = \frac{-36m}{2 \cdot 25} = \frac{180}{50} = 3.6$ and $v = \frac12 \cdot 3.6 - 5 = -3.2$. Back: $x = 15.6$, $y = 4.8$.
6. Answer: the path has the equation $y = \frac12 x - 3$ and touches the fountain at the point $(15.6, 4.8)$.

### Example 4: your turn (Higher Level) – a tangent to an ellipse

The point $T_1(3.8, -1.4)$ lies on the ellipse from Example 1, $\frac{(x - 2)^2}{9} + \frac{(y + 3)^2}{4} = 1$. Write down the equation of the tangent at $T_1$.

**Podatki:** the ellipse with $S(2, -3)$, $a = 3$, $b = 2$; the point $T_1(3.8, -1.4)$
**Iščemo:** the equation of the tangent at $T_1$

:::formula
$\frac{(x_1 - x_0)(x - x_0)}{a^2} + \frac{(y_1 - y_0)(y - y_0)}{b^2} = 1$
:::

**Rešitev:**

1. Check that $T_1$ lies on the ellipse: $\frac{1.8^2}{9} + \frac{1.6^2}{4} = 0.36 + 0.64 = 1$.
2. We substitute: $x_1 - x_0 = 1.8$ and $y_1 - y_0 = 1.6$, so $\frac{1.8(x - 2)}{9} + \frac{1.6(y + 3)}{4} = 1$, that is, $0.2(x - 2) + 0.4(y + 3) = 1$.
3. Expand the brackets and remove the decimals, then check:

:::premisli
What is the simplified equation of the tangent?
---
$0.2x - 0.4 + 0.4y + 1.2 = 1$, so $0.2x + 0.4y = 0.2$ and after multiplying by $5$: $x + 2y = 1$. Check: $3.8 + 2 \cdot (-1.4) = 1$, so the point $T_1$ lies on the tangent.
:::

## Pogoste napake

- **Wrong sign of the centre.** Anyone who reads $x_0 = 2$ from $(x + 2)^2$ draws the ellipse on the wrong side. Write $x + 2 = x - (-2)$: the centre has $x_0 = -2$.
- **Forgotten coefficient when completing the square.** Writing $4(y^2 + 2y) = 4(y + 1)^2 - 1$ is wrong, because $4(y + 1)^2$ adds $4 \cdot 1 = 4$. You must subtract $4$.
- **Semi-axes before dividing.** From $4(x - 2)^2 + 9(y + 3)^2 = 36$ you cannot read off $a = 2$ and $b = 3$. First divide so that the right-hand side is $1$; only the denominators $9$ and $4$ give $a = 3$, $b = 2$.
- **Foci without the translation.** The foci of a translated ellipse are not $(\pm e, 0)$, but $(x_0 \pm e, y_0)$. The whole picture moves, including the foci.
- (Higher Level) **The rule with the coordinates of the point used for a point outside the conic.** The equation of the tangent $\frac{x_1 x}{a^2} + \frac{y_1 y}{b^2} = 1$ holds only for a point on the conic. For a point outside, it gives a line that is not a tangent. There, set up a line through the point and require $D = 0$.

## Povzetek

**Ellipse** with centre $S(x_0, y_0)$:

$$\frac{(x - x_0)^2}{a^2} + \frac{(y - y_0)^2}{b^2} = 1$$

- Foci $(x_0 \pm e, y_0)$, $e = \sqrt{a^2 - b^2}$.
- A **circle** is the case $a = b = r$.
- You convert the **general form** by completing the square; you subtract what you added, multiplied by the coefficient; then you divide so that the right-hand side is $1$.
- (Higher Level) An ellipse is formed from the circle $x^2 + y^2 = a^2$ by stretching along the $y$-axis by the factor $\frac{b}{a}$.

**Hyperbola** (Higher Level):

$$\frac{(x - x_0)^2}{a^2} - \frac{(y - y_0)^2}{b^2} = 1$$

- Asymptotes $y - y_0 = \pm\frac{b}{a}(x - x_0)$, $e = \sqrt{a^2 + b^2}$.

**Parabola** (Higher Level):

$$(y - y_0)^2 = 2p(x - x_0)$$

- Focus $\left(x_0 + \frac{p}{2}, y_0\right)$, directrix $x = x_0 - \frac{p}{2}$.

**A conic and a line:**

- **Intersections**: you substitute one variable from the line into the equation of the conic; each solution gives one intersection.
- (Higher Level) **Tangent at a point** of the conic: you replace one factor of each square with the coordinate of the point.
- (Higher Level) **Tangent with a given direction** or through an outside point: you substitute $y = kx + n$ and require $D = 0$.

## Ponovitev

**Formule**
- ellipse: $\frac{(x - x_0)^2}{a^2} + \frac{(y - y_0)^2}{b^2} = 1$ (learn by heart)
- ellipse: $e^2 = a^2 - b^2$ (on the formula sheet)
- foci for $a > b$: $(x_0 \pm e, y_0)$ (learn by heart)
- (Higher Level) hyperbola: $e^2 = a^2 + b^2$ (on the formula sheet)
- (Higher Level) tangent at the point $T_1$ of a conic: in each square replace one factor with the coordinate of $T_1$ (learn by heart)
- (Higher Level) tangent through an outside point or with a given direction: $y = kx + n$, $D = 0$ (learn by heart)

**Postopek**
1. Complete the square for the terms with $x$ and with $y$; subtract what you added, multiplied by the coefficient.
2. Divide so that the right-hand side is $1$.
3. Read off the centre $S(x_0, y_0)$ and the semi-axes $a$ and $b$.
4. Calculate $e$ and the foci, translated by $S$.
5. For the intersections with a line substitute one variable into the equation of the conic.

**Pazi na**
- From $(x + 2)^2$ read off $x_0 = -2$, not $2$.
- For $4(y^2 + 2y)$ subtract $4 \cdot 1 = 4$, not $1$.
- Read off the semi-axes only when the right-hand side is $1$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

An ellipse has the foci $F_1(-4, 2)$ and $F_2(2, 2)$, and one of its vertices is the point $(4, 2)$. Write down the equation of the ellipse.

**Rešitev:**

1. The centre is the midpoint of the line segment $F_1F_2$: $S(-1, 2)$. The foci are at a distance $e = 3$ from the centre.
2. The vertex $(4, 2)$ lies on the same horizontal line as the foci, so on the major axis: $a = 4 - (-1) = 5$. The semi-minor axis is $b = \sqrt{a^2 - e^2} = \sqrt{25 - 9} = 4$.
3. Answer: $\frac{(x + 1)^2}{25} + \frac{(y - 2)^2}{16} = 1$.

**Točkovanje:** 1 mark for the centre $S(-1, 2)$ and $e = 3$, 1 mark for $a = 5$ and $b = 4$, 1 mark for the equation of the ellipse.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The curve with the equation $25x^2 + 9y^2 - 50x + 36y - 164 = 0$ is given.

a) Show that the curve is an ellipse, and determine its centre and semi-axes. (3 marks)
b) Write down the coordinates of the foci and of all four vertices, and sketch the ellipse. (2 marks)
c) Through the focus with the larger y-coordinate we draw a line parallel to the $x$-axis. Calculate the length of the chord that the ellipse cuts off on this line. (2 marks)

**Rešitev:**

1. a) We group the terms with the same variable and take out the coefficients: $25(x^2 - 2x) + 9(y^2 + 4y) = 164$.
2. a) We complete the squares and subtract what we added, multiplied by the coefficient: $25(x - 1)^2 - 25 + 9(y + 2)^2 - 36 = 164$, so $25(x - 1)^2 + 9(y + 2)^2 = 225$.
3. a) We divide by $225$: $\frac{(x - 1)^2}{9} + \frac{(y + 2)^2}{25} = 1$. The squares have the same sign and the right-hand side is $1$, so this is an ellipse with centre $S(1, -2)$, semi-axis $a = 3$ in the direction of the $x$-axis and semi-axis $b = 5$ in the direction of the $y$-axis.
4. b) The longer semi-axis is vertical, so the foci lie on the line $x = 1$, at a distance $e = \sqrt{b^2 - a^2} = \sqrt{25 - 9} = 4$ from the centre. The foci are $F_1(1, 2)$ and $F_2(1, -6)$.
5. b) The vertices are $(-2, -2)$, $(4, -2)$, $(1, 3)$ and $(1, -7)$. Sketch: an ellipse through these four vertices, longer in the vertical direction.
6. c) The line through $F_1(1, 2)$ parallel to the $x$-axis is $y = 2$. We substitute: $\frac{(x - 1)^2}{9} + \frac{16}{25} = 1$, so $(x - 1)^2 = \frac{81}{25}$ and $x - 1 = \pm\frac95$.
7. c) The endpoints of the chord are $\left(\frac{14}{5}, 2\right)$ and $\left(-\frac45, 2\right)$, and the length of the chord is $\frac{14}{5} + \frac45 = \frac{18}{5}$.
8. Answer: a) an ellipse with centre $S(1, -2)$ and semi-axes $3$ (horizontal) and $5$ (vertical); b) foci $(1, 2)$ and $(1, -6)$, vertices $(-2, -2)$, $(4, -2)$, $(1, 3)$, $(1, -7)$; c) the chord has length $\frac{18}{5}$.

**Točkovanje:** a) 1 mark for completing the squares with $25$ and $36$ correctly subtracted, 1 mark for the equation with the right-hand side $1$, 1 mark for the centre and semi-axes; b) 1 mark for the foci, 1 mark for the vertices and the sketch; c) 1 mark for the equation $(x - 1)^2 = \frac{81}{25}$, 1 mark for the length of the chord $\frac{18}{5}$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The curve with the equation $8x^2 - y^2 + 32x + 2y + 23 = 0$ is given.

a) Show that the curve is a hyperbola, and determine its centre, vertices and foci. (3 marks)
b) Write down the equations of the asymptotes of the hyperbola. (1 mark)
c) The point $T_1$ on the hyperbola has x-coordinate $1$ and a y-coordinate greater than $1$. Calculate the y-coordinate of the point $T_1$ and write down the equation of the tangent to the hyperbola at the point $T_1$. (3 marks)
d) Determine the equation of the other tangent of the hyperbola that is parallel to the tangent from c), and calculate its point of contact. (3 marks)

**Rešitev:**

1. a) We group the terms and complete the squares: $8(x^2 + 4x) - (y^2 - 2y) = -23$, so $8(x + 2)^2 - 32 - (y - 1)^2 + 1 = -23$ and $8(x + 2)^2 - (y - 1)^2 = 8$.
2. a) We divide by $8$: $(x + 2)^2 - \frac{(y - 1)^2}{8} = 1$. The squares have opposite signs, so this is a hyperbola with centre $S(-2, 1)$, $a = 1$ and $b = \sqrt8 = 2\sqrt2$.
3. a) $e = \sqrt{a^2 + b^2} = \sqrt{1 + 8} = 3$. The vertices are $(-3, 1)$ and $(-1, 1)$, the foci $F_1(-5, 1)$ and $F_2(1, 1)$.
4. b) Asymptotes: $y - 1 = 2\sqrt2\,(x + 2)$ and $y - 1 = -2\sqrt2\,(x + 2)$.
5. c) For $x_1 = 1$: $8 \cdot 3^2 - (y_1 - 1)^2 = 8$, so $(y_1 - 1)^2 = 64$ and $y_1 - 1 = \pm 8$. Because $y_1 > 1$, we have $y_1 = 9$ and $T_1(1, 9)$.
6. c) Tangent at a point of a hyperbola: $\frac{(x_1 - x_0)(x - x_0)}{a^2} - \frac{(y_1 - y_0)(y - y_0)}{b^2} = 1$, so $3(x + 2) - \frac{8(y - 1)}{8} = 1$.
7. c) We simplify: $3x + 6 - y + 1 = 1$, the tangent is $y = 3x + 6$.
8. d) A parallel line has the equation $y = 3x + n$, so $y - 1 = 3x + n - 1$. We substitute into $8(x + 2)^2 - (y - 1)^2 = 8$: $8x^2 + 32x + 32 - 9x^2 - 6(n - 1)x - (n - 1)^2 = 8$.
9. d) We simplify and multiply by $-1$: $x^2 - (38 - 6n)x + (n - 1)^2 - 24 = 0$.
10. d) Discriminant: $D = (38 - 6n)^2 - 4\big((n - 1)^2 - 24\big) = 32n^2 - 448n + 1536 = 32(n - 6)(n - 8)$. From $D = 0$ it follows that $n = 6$ (the tangent from c) or $n = 8$.
11. d) For $n = 8$ the equation is $x^2 + 10x + 25 = 0$, a double solution $x = -5$, $y = 3 \cdot (-5) + 8 = -7$.
12. Answer: a) a hyperbola with centre $S(-2, 1)$, vertices $(-3, 1)$ and $(-1, 1)$, foci $(-5, 1)$ and $(1, 1)$; b) $y - 1 = \pm 2\sqrt2\,(x + 2)$; c) $T_1(1, 9)$, tangent $y = 3x + 6$; d) tangent $y = 3x + 8$ with the point of contact $(-5, -7)$.

**Točkovanje:** a) 1 mark for completing the squares, 1 mark for the centre and $a$ and $b$, 1 mark for the vertices and foci; b) 1 mark for both asymptotes; c) 1 mark for $T_1(1, 9)$, 1 mark for substituting into the equation of the tangent (or the condition $D = 0$), 1 mark for the tangent $y = 3x + 6$; d) 1 mark for the quadratic equation with the unknown $n$, 1 mark for $n = 8$, 1 mark for the point of contact $(-5, -7)$. A procedure using the central symmetry of the hyperbola is equivalent: the point of contact is the image of the point $T_1$ under reflection in the centre $S$, and the tangent through this point has gradient $3$.

### Oral question 1

:::premisli
How do you get the equation of an ellipse with its centre at the point $S(x_0, y_0)$ from the equation of an ellipse with its centre at the origin? Justify why there is a minus in the brackets.
---
We get the translated ellipse by moving every point of the ellipse in central position by the vector $(x_0, y_0)$. The point $(x, y)$ lies on the translated ellipse exactly when the point $(x - x_0, y - y_0)$ lies on the original ellipse. So in the equation $\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$ we substitute $x - x_0$ for $x$ and $y - y_0$ for $y$ and get $\frac{(x - x_0)^2}{a^2} + \frac{(y - y_0)^2}{b^2} = 1$. The semi-axes and the linear eccentricity stay the same, while the centre and the foci move.
:::

### Oral question 2

:::premisli
(Higher Level) Explain how you get an ellipse by stretching the circle $x^2 + y^2 = a^2$ along the $y$-axis, and derive its equation.
---
When we stretch along the $y$-axis by the factor $\frac{b}{a}$, the x-coordinate of every point of the circle stays the same, while the y-coordinate is multiplied by $\frac{b}{a}$. So the point $(x, y)$ of the ellipse came from the point $\left(x, \frac{a}{b}y\right)$ on the circle. This point satisfies the equation of the circle, so $x^2 + \frac{a^2}{b^2}y^2 = a^2$. After dividing by $a^2$ we get $\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$, which is an ellipse with semi-axes $a$ and $b$.
:::

### Oral question 3

:::premisli
(Higher Level) Give an example of a line that has exactly one common point with a hyperbola but is not its tangent, and explain why.
---
An example is the line $y = \frac{b}{a}x + 1$, which is parallel to an asymptote of the hyperbola $\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$. When we substitute it into the equation of the hyperbola, the terms with $x^2$ cancel and a linear equation with just one solution remains. The line intersects the hyperbola and passes from one side of the branch to the other, so it does not touch it. A tangent is only a line for which the quadratic equation has a double solution, that is, $D = 0$.
:::

## Drugače: Z analogijo

Translating a conic is like moving a shelf in a shop. The shelf stays the same, we only measure its position from another place. A customer measures the distance from the door, the shop assistant from the till. If the till is $x_0$ metres from the door, a shelf that is $x$ metres from the door is $x - x_0$ from the till. It is the same in the equation: $x - x_0$ is the distance measured from the new centre. That is why there is a minus in the brackets.

(Higher Level) Stretching is like a picture on a stretchy T-shirt. A circle on the T-shirt becomes an ellipse when you pull the T-shirt upwards; the horizontal measurements stay, the vertical ones are multiplied by the same factor.

(Higher Level) A tangent is like a ruler that you lay against the edge of a plate. If you push it a little forwards, it crosses the edge twice; a little back, and it does not reach it at all. In between there is a single position in which it touches the edge. In the equations these are two solutions, none, and in between a double solution with $D = 0$.

## Drugače: Iz vsakdanjega življenja

On the plan of a shopping centre everything has its place: the fountain, the shelves, the stalls. The origin is in a corner of the building, so almost no round or elliptical shape has its centre at the origin. That is exactly why you meet translated equations in plans: for an elliptical table in a café, for a round revolving stand or for the arch of an entrance.

(Higher Level) A parabolic satellite dish on the roof of a shop has the cross-section $(y - y_0)^2 = 2p(x - x_0)$: the vertex is on the bracket, not at the origin of the plan, and the receiver must be at the focus $\left(x_0 + \frac{p}{2}, y_0\right)$. When a trader wants a straight row of stalls beside a round or elliptical edge, he is looking for a tangent.

## Preveri se

? Which of the equations represents neither an ellipse nor a circle?
- $\frac{(x - 1)^2}{4} + \frac{(y + 2)^2}{9} = 1$
~ Both squares have a plus, and the right-hand side is $1$: an ellipse with centre $(1, -2)$.
- $x^2 + 4y^2 - 2x = 3$
~ After completing the square it is $(x - 1)^2 + 4y^2 = 4$: squares with the same sign, so an ellipse.
+ $4x^2 - y^2 + 8x = 0$
- $x^2 + y^2 + 6y = 0$
~ This is $x^2 + (y + 3)^2 = 9$: a circle, a special case of an ellipse.
> From $4x^2 - y^2 + 8x = 0$ you get $4(x + 1)^2 - y^2 = 4$, that is, $(x + 1)^2 - \frac{y^2}{4} = 1$. The squares have opposite signs, so this is a hyperbola.

? Read the semi-axes of the ellipse in the picture off the graph. We translate the ellipse by $3$ units to the left and $2$ units up. Enter the x-coordinate of the right focus of the translated ellipse (no calculator).
:::risba graf
opis: An ellipse with its centre at the origin. It crosses the x-axis at the points (−5, 0) and (5, 0), and the y-axis at the points (0, −3) and (0, 3).
x: -6 .. 6 | 1 | x
y: -4 .. 4 | 1 | y
enako: da
f: 3*sqrt(1 - x^2/25) | modra debelo | -5 .. 5
f: -3*sqrt(1 - x^2/25) | modra debelo | -5 .. 5
točka: 5; 0
točka: 0; 3
:::
= 1 | 0
~ 4 | That is the x-coordinate of the focus before the translation, $e = \sqrt{25 - 9} = 4$. The translation to the left reduces it by $3$.
~ 7 | You translated to the right. A translation to the left means $x_0 = -3$.
~ 2.83 | That is $\sqrt{34} - 3$. For an ellipse $e = \sqrt{a^2 - b^2}$, not $\sqrt{a^2 + b^2}$.
> From the graph: $a = 5$, $b = 3$, $e = \sqrt{25 - 9} = 4$. The right focus was $(4, 0)$; after the translation it is $(-3 + 4, 2) = (1, 2)$.

? By completing the squares write the equation $x^2 + 4y^2 - 6x + 8y + 9 = 0$ in the form $(x - 3)^2 + 4(y + 1)^2 = c$. Enter $c$.
= 4 | 0
~ 1 | For $4(y^2 + 2y)$ you subtracted only $1$. Because $4(y + 1)^2 = 4y^2 + 8y + 4$, you must subtract $4$.
~ -22 | When moving to the right-hand side you kept the signs: $-9$ and $-4$ on the left become $+9$ and $+4$ on the right.
> $(x^2 - 6x) + 4(y^2 + 2y) = -9$, then $(x - 3)^2 - 9 + 4(y + 1)^2 - 4 = -9$, so $c = -9 + 9 + 4 = 4$. After dividing by $4$: $\frac{(x - 3)^2}{4} + (y + 1)^2 = 1$, an ellipse with centre $(3, -1)$.

? The line $x - 2y = 6$ intersects the ellipse $x^2 + 4y^2 = 20$ in two points. Enter the x-coordinate of the intersection that is closer to the $y$-axis (no calculator).
= 2 | 0
~ 4 | That is the x-coordinate of the intersection $(4, -1)$, which is further from the $y$-axis.
~ -2 | That is the y-coordinate of the intersection $(2, -2)$, not the x-coordinate.
> From the line $x = 2y + 6$. We substitute: $(2y + 6)^2 + 4y^2 = 20$, so $8y^2 + 24y + 16 = 0$, that is, $y^2 + 3y + 2 = 0$. The solutions $y = -1$ and $y = -2$ give $x = 4$ and $x = 2$. The intersections are $(4, -1)$ and $(2, -2)$; the one closer to the $y$-axis is $(2, -2)$.

? (Higher Level) The line $y = x + n$ is a tangent of the parabola $(y - 1)^2 = 4(x + 2)$. Enter $n$.
= 4 | 0
~ 3 | The line through the vertex $(-2, 1)$ is not a tangent: it intersects the parabola in one more point.
~ -4 | You got the sign wrong in the discriminant. From $-16n + 64 = 0$ it follows that $n = 4$.
> You substitute $y = x + n$: $x^2 + (2n - 6)x + (n - 1)^2 - 8 = 0$. $D = (2n - 6)^2 - 4\big((n - 1)^2 - 8\big) = -16n + 64 = 0$, so $n = 4$. The point of contact is $(-1, 3)$.

? (Higher Level) Put in order the steps for finding a tangent to a conic with a given gradient $k$.
1. Write down the line $y = kx + n$ with the unknown $n$.
2. Substitute $y$ into the equation of the conic.
3. Rearrange into a quadratic equation in $x$.
4. Set $D = 0$ and calculate $n$.
5. Calculate the point of contact from the double solution.
> A tangent has just one common point with the conic, so the quadratic equation must have a double solution, that is, $D = 0$. Only when you know $n$ do you calculate the point of contact.

<<RACUN
enako: 4*(x-2)^2 + 9*(y+3)^2 - 36 | 4*x^2 + 9*y^2 - 16*x + 54*y + 61
vrednost: -61 + 16 + 81 | 36
vrednost: sqrt(9-4) | sqrt(5)
enako: 9*(x-2)^2 - 16*(y+1)^2 - 144 | 9*x^2 - 16*y^2 - 36*x - 32*y - 124
vrednost: sqrt(16+9) | 5
enako: (y-2)^2 - 8*(x-3) | y^2 - 4*y - 8*x + 28
resi: (6-2)^2 = 8*(x-3) | x | 5
enako: (x+1-2)^2 - 8*(x-3) | (x-5)^2
enako: 4*(4*u^2 + 9*(u/2+m)^2 - 144) | 25*u^2 + 36*m*u + 36*m^2 - 576
enako: (36*m)^2 - 4*25*(36*m^2 - 576) | 57600 - 2304*m^2
resi: 57600 - 2304*m^2 = 0 | m | -5, 5
vrednost: 3.6^2/36 + 3.2^2/16 | 1
vrednost: 1.8^2/9 + 1.6^2/4 | 1
enako: 5*(0.2*(x-2) + 0.4*(y+3) - 1) | x + 2*y - 1
enako: 4*(x+1)^2 - 4 - y^2 | 4*x^2 - y^2 + 8*x
enako: (x-3)^2 + 4*(y+1)^2 - 4 | x^2 + 4*y^2 - 6*x + 8*y + 9
resi: (2*n-6)^2 - 4*((n-1)^2 - 8) = 0 | n | 4
vrednost: -3 + sqrt(25-9) | 1
vrednost: sqrt(5^2 - 3^2) | 4
enako: 16*(x+1)^2 + 25*(y-2)^2 - 400 | 16*x^2 + 25*y^2 + 32*x - 100*y - 284
enako: 25*(x-1)^2 + 9*(y+2)^2 - 225 | 25*x^2 + 9*y^2 - 50*x + 36*y - 164
vrednost: sqrt(25 - 9) | 4
resi: (x-1)^2/9 + (2+2)^2/25 = 1 | x | -4/5, 14/5
vrednost: 14/5 + 4/5 | 18/5
enako: 8*(x+2)^2 - (y-1)^2 - 8 | 8*x^2 - y^2 + 32*x + 2*y + 23
vrednost: sqrt(1 + 8) | 3
resi: 8*(1+2)^2 - (y-1)^2 = 8 | y | -7, 9
enako: 3*(x+2) - (y-1) - 1 | 3*x - y + 6
enako: 8*(x+2)^2 - (3*x+n-1)^2 - 8 | -(x^2 - (38-6*n)*x + (n-1)^2 - 24)
enako: (38-6*n)^2 - 4*((n-1)^2 - 24) | 32*(n-6)*(n-8)
resi: x^2 + 10*x + 25 = 0 | x | -5
vrednost: 8*(-5+2)^2 - (-7-1)^2 | 8
enako: (x^2/a^2 - ((b/a)*x + 1)^2/b^2) | -2*x/(a*b) - 1/b^2
enako: x^2 + 4*(x/2 + 1)^2 - 100 | 2*(x^2 + 2*x - 48)
vrednost: 2^2 + 4*48 | 196
resi: x^2 + 2*x - 48 = 0 | x | -8, 6
vrednost: 6/2 + 1 | 4
vrednost: -8/2 + 1 | -3
vrednost: 36/100 + 16/25 | 1
vrednost: (-8)^2/100 + (-3)^2/25 | 1
enako: (2*y + 6)^2 + 4*y^2 - 20 | 8*(y^2 + 3*y + 2)
resi: y^2 + 3*y + 2 = 0 | y | -2, -1
vrednost: 2*(-2) + 6 | 2
vrednost: 2*(-1) + 6 | 4
vrednost: 2^2 + 4*(-2)^2 | 20
vrednost: 4^2 + 4*(-1)^2 | 20
>>

:::simboli
x, y | coordinates of a point on the curve | |
x_0, y_0 | coordinates of the centre (for a parabola, of the vertex) | |
a | semi-axis in the direction of the $x$-axis | |
b | semi-axis in the direction of the $y$-axis | |
e | linear eccentricity, the distance of a focus from the centre | e = \sqrt{a^2 - b^2} | | for a hyperbola $e = \sqrt{a^2 + b^2}$
p | parameter of the parabola | |
x_1, y_1 | coordinates of the point of contact $T_1$ | |
k | gradient of the line | |
n | y-intercept of the line | |
D | discriminant of the quadratic equation | |
u, v | coordinates measured from the centre of the fountain | u = x - 12 |
m | intercept of the line in the translated coordinates | m = n - 2 |
r | radius of the circle | |
F, F_1, F_2 | focus; foci | |
S | centre | |
T, T_1 | vertex of the parabola; point of contact | |
P_1, P_2 | intersections of the line and the ellipse | | | in section 5 $P_1(6, 4)$ and $P_2(-8, -3)$
:::
