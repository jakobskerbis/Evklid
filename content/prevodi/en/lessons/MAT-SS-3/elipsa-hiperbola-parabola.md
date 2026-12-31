---
izvirnik: 7fc4a443486c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Ana is in a furniture shop choosing a mirror for her hallway. She likes an oval mirror, $120\,\mathrm{cm}$ wide and $80\,\mathrm{cm}$ high, which costs $149\,€$. She cannot return it, so before buying it she wants to draw its outline on the wall and check whether it goes with the chest of drawers. The shop assistant advises her: “Take two pins and a string, and you will draw exactly this ellipse.” Where should Ana put the pins, and how long should the string be?

The ellipse is one of three curves that together are called **conic sections**, or conics. The other two are the **hyperbola** and the **parabola**. You also meet them in an electronics shop: a satellite dish and a torch have a parabolic mirror. Each of the three curves has a simple geometric rule and, from it, a short equation.

## Razlaga

**1. An ellipse with a string.** Imagine a board with two pins $F_1$ and $F_2$. We tie the ends of a string to the pins, a pencil keeps it taut and moves around them. The string does not get longer, so for every point of the outline the sum of the distances to the pins is the same. The pins are the **foci**, and we denote the distances to them by $r_1$ and $r_2$.

For an ellipse with its centre at the origin and foci $F_1(-4, 0)$, $F_2(4, 0)$ we measure a few points:

| point | $r_1$ | $r_2$ | $r_1 + r_2$ |
|---|---|---|---|
| $(5, 0)$ | $9$ | $1$ | $10$ |
| $(0, 3)$ | $5$ | $5$ | $10$ |
| $(4,\; 1.8)$ | $8.2$ | $1.8$ | $10$ |
| $(-5, 0)$ | $1$ | $9$ | $10$ |

The sum is always $10$. This is the length of the longer axis of the ellipse, which we call the **major axis** (also the principal axis). Half of it is the **semi-major axis** $a$, here $a = 5$. The shorter axis is the **minor axis** (also the secondary axis), and half of it is the **semi-minor axis** $b$, here $b = 3$. The endpoints of both axes are the **vertices**.

Now look at the point $(0, 3)$ at the top of the ellipse. The distance from it to a focus is $a$, because the two distances are equal and together give $2a$. The distance $e$ from the centre to a focus is called the **linear eccentricity**. The point $(0, 3)$, the centre and a focus form a right-angled triangle with shorter sides $b$ and $e$ and hypotenuse $a$. By Pythagoras' theorem $b^2 + e^2 = a^2$, so $e = \sqrt{a^2 - b^2}$.

Only at the end do we write the rule with symbols. An ellipse is the set of points with $r_1 + r_2 = 2a$. If you write this condition with coordinates and square twice, you get the equation of the ellipse (check it with the vertex $(5, 0)$: $\frac{25}{25} + 0 = 1$):

$$\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$$

How flattened the ellipse is, is given by the **numerical eccentricity** $\varepsilon = \frac{e}{a}$, which for an ellipse is between $0$ and $1$.

:::premisli
Ana moves the pins closer together while the string stays the same length. What happens to the outline? What does she draw when the pins are at the same point?
---
The outline becomes rounder and rounder, and $e$ and $\varepsilon$ decrease. When the pins come together, $e = 0$ and $b = a$: she draws a circle with the radius $a$. A circle is a special ellipse.
:::

**2. A hyperbola with a difference.** Again we have two foci, but now we require the **difference** of the distances to be constant. For a hyperbola with the foci $F_1(-5, 0)$ and $F_2(5, 0)$ and the difference $8$:

| point | $r_1$ | $r_2$ | difference |
|---|---|---|---|
| $(4, 0)$ | $9$ | $1$ | $8$ |
| $(5, 2.25)$ | $10.25$ | $2.25$ | $8$ |
| $(8, \sqrt{27})$ | $14$ | $6$ | $8$ |

The points that are closer to $F_2$ form the right branch. On the left is the mirror-image branch of points closer to $F_1$. So a hyperbola has **two branches**. The difference is $2a$, here $a = 4$, and the vertices are $(\pm 4, 0)$; $a$ is the **semi-transverse axis**. This time the foci are further from the centre than the vertices, so the sign in the relation is reversed: $e^2 = a^2 + b^2$, so $e = \sqrt{a^2 + b^2}$. The number $b$ is called the **semi-conjugate axis**: it is not the distance to a point on the curve, but is determined by this relation. Here $b = \sqrt{25 - 16} = 3$.

The branches move apart and get closer and closer to two lines through the centre, the **asymptotes** $y = \pm \frac{b}{a} x$. You draw them as the diagonals of the rectangle with sides $2a$ and $2b$ around the centre. The equation of a hyperbola is

$$\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$$

The graph of the function $y = \frac{12}{x}$ from rational functions is also a hyperbola, just rotated: its asymptotes are the coordinate axes. If you have $12\,€$ and the price of one item is $x$ euros, you can buy $\frac{12}{x}$ items. The dearer the item, the fewer items.

:::premisli
Explain without the formulas for $e$: why is $e < a$ for an ellipse, but $e > a$ for a hyperbola?
---
In the triangle $F_1 T F_2$, each side is shorter than the sum of the other two and longer than their difference. So for an ellipse $2a = r_1 + r_2 > 2e$. For a hyperbola $2a = |r_1 - r_2| < 2e$.
:::

**3. A parabola with a directrix.** A parabola has one focus $F$ and one line, the **directrix**. Its points are equally far from the focus and from the directrix. For the focus $F(1, 0)$ and the directrix $x = -1$:

| point | to $F$ | to the directrix |
|---|---|---|
| $(0, 0)$ | $1$ | $1$ |
| $(1, 2)$ | $2$ | $2$ |
| $(4, 4)$ | $5$ | $5$ |
| $(9, 6)$ | $10$ | $10$ |

The point $(0, 0)$ is the **vertex**, exactly halfway between the focus and the directrix. We denote the distance between the focus and the directrix by $p$. The focus is at the point $\left(\frac{p}{2}, 0\right)$, and the directrix is the line $x = -\frac{p}{2}$. The equation of a parabola with its axis on the $x$-axis is

$$y^2 = 2px$$

In the table $p = 2$, so $y^2 = 4x$. If you rotate the parabola so that its axis is vertical, you get $x^2 = 2py$, that is, the familiar graph of the quadratic function $y = \frac{x^2}{2p}$.

A parabola can open in four directions. The squared variable tells you the axis: with $y^2$ the axis of the parabola is the $x$-axis, with $x^2$ the $y$-axis. Without a minus in front of $2p$ the parabola opens to the right or upwards respectively, and a minus reverses the direction to the left or downwards. The number $p > 0$ is still the distance between the focus and the directrix.

| equation | focus | directrix |
|---|---|---|
| $y^2 = 2px$ | $\left(\frac{p}{2}, 0\right)$ | $x = -\frac{p}{2}$ |
| $y^2 = -2px$ | $\left(-\frac{p}{2}, 0\right)$ | $x = \frac{p}{2}$ |
| $x^2 = 2py$ | $\left(0, \frac{p}{2}\right)$ | $y = -\frac{p}{2}$ |
| $x^2 = -2py$ | $\left(0, -\frac{p}{2}\right)$ | $y = \frac{p}{2}$ |

We write the graph of $y = -\frac{x^2}{8}$ as $x^2 = -8y$: the parabola opens downwards, $2p = 8$, so $p = 4$. The focus is $(0, -2)$, the directrix $y = 2$. Test with the point $(4, -2)$: the distance to the focus is $4$, and to the directrix $2 - (-2) = 4$.

Rays parallel to the axis are reflected by a parabola into the focus. This is why the receiver of a satellite dish is at the focus, while the bulb of a headlight at the focus sends out a parallel beam.

**4. An overview in one picture.**

- ellipse, $r_1 + r_2 = 2a$: $\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$
- hyperbola, $\lvert r_1 - r_2\rvert = 2a$: $\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$
- parabola, distance to $F$ = distance to the directrix: $y^2 = 2px$

In the simulation below, “Ellipse, hyperbola and parabola”, choose the ellipse and drag the point $T$ along the outline. Observe the sum $r_1 + r_2$: it stays the same. Then set $b = a$ and see what the ellipse becomes.

**5. Second-degree curves.** In the equations of the circle, ellipse, hyperbola and parabola, $x$ and $y$ appear at most to the second power. This is why conics are also called **second-degree curves**. Their general algebraic form is an equation of the second degree

$$Ax^2 + Bxy + Cy^2 + Dx + Ey + F = 0$$

where at least one of the numbers $A$, $B$, $C$ is not $0$. The term $Bxy$ appears only when the axes are rotated, for example in the hyperbola $xy = 12$, which is the graph of $y = \frac{12}{x}$. For an ellipse and a hyperbola the terms $Dx$ and $Ey$ move the centre (next lesson). When $B = 0$ and the centre or vertex is at the origin, you read the type of curve from the squares:

- $x^2$ and $y^2$ with the same sign: an ellipse (for example $4x^2 + 9y^2 - 36 = 0$), and when $A = C$ a circle;
- $x^2$ and $y^2$ with opposite signs: a hyperbola (for example $9x^2 - 16y^2 - 144 = 0$);
- one square and a linear term of the other variable: a parabola (for example $y^2 - 4x = 0$).

Not every such equation gives a curve: $x^2 + y^2 + 4 = 0$ has no points at all, $x^2 + y^2 = 0$ is only the point $(0, 0)$, and $x^2 - y^2 = 0$ is the two lines $y = \pm x$.

**6. Construction with compasses (Higher Level).** You get the points of a conic from the definition with a ruler and compasses.

- Ellipse (foci $F_1$, $F_2$, sum $2a$): choose a radius $r$ between $a - e$ and $a + e$. The arcs around $F_1$ with radius $r$ and around $F_2$ with radius $2a - r$ intersect at two points of the ellipse.
- Hyperbola (difference $2a$): choose $r > e - a$. The arcs around $F_2$ with radius $r$ and around $F_1$ with radius $r + 2a$ give two points of the right branch. With the foci swapped you get the left branch.
- Parabola (focus $F$, directrix): on the side of the focus, draw a line parallel to the directrix at a distance $r > \frac{p}{2}$. The arc around $F$ with radius $r$ meets it at two points of the parabola.

With several radii you get enough points to join with a smooth curve.

**7. Drawing with a computer (Higher Level).** The free programs GeoGebra and Desmos draw a conic directly from its equation.

- Type an equation into the input bar, for example “x^2/16 - y^2/9 = 1”. The caret means a power, the slash a fraction.
- For “x^2/a^2 + y^2/b^2 = 1” the program offers sliders for $a$ and $b$. Observe how the ellipse flattens or becomes a circle when $a = b$.
- GeoGebra also draws a conic from the foci and the semi-axis $a$, or from the focus and the directrix $v$: “Ellipse(F_1, F_2, 5)”, “Hyperbola(F_1, F_2, 4)”, “Parabola(F, v)” (in Slovenian Elipsa, Hiperbola, Parabola).
- A click on an intersection of two curves shows its coordinates.

The program is for checking and exploring; you must be able to write down the procedure yourself.

## Rešeni primeri

### Example 1: an ellipse from its equation

For the ellipse $\frac{x^2}{25} + \frac{y^2}{9} = 1$ determine the semi-axes, the vertices, the foci and the numerical eccentricity.

**Podatki:** the equation $\frac{x^2}{25} + \frac{y^2}{9} = 1$
**Iščemo:** $a$, $b$, the vertices, the foci, $\varepsilon$

:::formula
$\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$, $e = \sqrt{a^2 - b^2}$, $\varepsilon = \frac{e}{a}$
:::

**Rešitev:**

1. Under $x^2$ we have $a^2 = 25$, so $a = 5$. Under $y^2$ we have $b^2 = 9$, so $b = 3$.
2. The larger denominator is under $x^2$, so the major axis lies on the $x$-axis. The vertices are $(\pm 5, 0)$ and $(0, \pm 3)$.
3. Linear eccentricity: $e = \sqrt{25 - 9} = 4$. The foci are $F_1(-4, 0)$ and $F_2(4, 0)$.
4. Numerical eccentricity: $\varepsilon = \frac{4}{5} = 0.8$.
5. Answer: $a = 5$, $b = 3$, the foci are $(\pm 4, 0)$, $\varepsilon = 0.8$. This is the ellipse from the table in the explanation.

### Example 2: a hyperbola and its asymptotes

For the hyperbola $\frac{x^2}{16} - \frac{y^2}{9} = 1$ determine the vertices, the foci and the asymptotes.

**Podatki:** the equation $\frac{x^2}{16} - \frac{y^2}{9} = 1$
**Iščemo:** the vertices, the foci, the equations of the asymptotes

:::formula
$\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$, $e = \sqrt{a^2 + b^2}$, asymptotes $y = \pm \frac{b}{a} x$
:::

**Rešitev:**

1. $a^2 = 16$ and $b^2 = 9$, so $a = 4$, $b = 3$.
2. The term with $x^2$ is positive, so the branches open to the left and right. The vertices are $(\pm 4, 0)$.
3. For a hyperbola we add: $e = \sqrt{16 + 9} = 5$. The foci are $(\pm 5, 0)$.
4. The asymptotes have the gradients $\pm \frac{b}{a} = \pm \frac{3}{4}$.
5. Answer: vertices $(\pm 4, 0)$, foci $(\pm 5, 0)$, asymptotes $y = \frac{3}{4} x$ and $y = -\frac{3}{4} x$.

### Example 3 (harder): Ana's mirror

The mirror from the introduction is an ellipse, $120\,\mathrm{cm}$ wide and $80\,\mathrm{cm}$ high. Ana wants to draw its outline on the wall with a string and two pins. Set up a coordinate system with its centre in the middle of the mirror, with centimetres as units. Write down the equation of the ellipse. How far apart should she put the pins, and how long should the string between them, passing round the pencil, be?

**Podatki:** width $120\,\mathrm{cm}$, height $80\,\mathrm{cm}$, centre at the origin
**Iščemo:** the equation of the ellipse, the distance between the foci $2e$, the length of the string $2a$

:::formula
$a$ and $b$ are half the width and half the height; $e = \sqrt{a^2 - b^2}$; the sum of the distances to the foci is $2a$.
:::

**Rešitev:**

1. Semi-axes: $a = \frac{120}{2} = 60$ and $b = \frac{80}{2} = 40$, in centimetres.
2. Equation: $\frac{x^2}{3600} + \frac{y^2}{1600} = 1$, because $60^2 = 3600$ and $40^2 = 1600$.
3. Linear eccentricity: $e = \sqrt{3600 - 1600} = \sqrt{2000} \approx 44.7$, in centimetres.
4. The pins are on the major axis, each $44.7\,\mathrm{cm}$ from the centre. The distance between them is $2e \approx 89.4\,\mathrm{cm}$.
5. The sum of the distances from the pencil to the two pins is $2a = 120\,\mathrm{cm}$.
6. Answer: she puts the pins $89.4\,\mathrm{cm}$ apart, symmetrically about the middle; the string from one pin round the pencil to the other pin is $120\,\mathrm{cm}$ long, the same as the width of the mirror.

### Example 4: your turn – a satellite dish

Marko has bought a satellite dish with a diameter of $80\,\mathrm{cm}$ and a depth of $10\,\mathrm{cm}$. Its cross-section is a parabola. At what distance from the vertex must the receiver be?

**Podatki:** diameter $80\,\mathrm{cm}$, depth $10\,\mathrm{cm}$
**Iščemo:** the distance of the focus from the vertex $\frac{p}{2}$

:::formula
$y^2 = 2px$, focus $F\left(\frac{p}{2}, 0\right)$
:::

**Rešitev:**

1. We place the vertex at the origin and the axis of the dish on the $x$-axis.
2. The edge of the dish is at a depth of $10\,\mathrm{cm}$ and $40\,\mathrm{cm}$ from the axis (half the diameter), so the point $(10, 40)$ lies on the parabola.
3. We substitute into the equation: $40^2 = 2p \cdot 10$, which is the equation $1600 = 20p$.
4. Calculate $p$ and then $\frac{p}{2}$.

:::premisli
Where is the receiver?
---
$p = \frac{1600}{20} = 80$, the focus is at $\frac{p}{2} = 40$. The receiver must be $40\,\mathrm{cm}$ in front of the vertex, on the axis of the dish.
:::

### Example 5 (Higher Level): a hyperbola with compasses

Construct, point by point, the hyperbola with the foci $F_1(-5, 0)$ and $F_2(5, 0)$ and the difference of distances $8$. Take $r = 6$ for the radius. Calculate the coordinates of the points you get and check that they lie on the hyperbola $\frac{x^2}{16} - \frac{y^2}{9} = 1$.

**Podatki:** $F_1(-5, 0)$, $F_2(5, 0)$, $2a = 8$, $r = 6$
**Iščemo:** the radii of the arcs and the points $T_1$, $T_2$

:::formula
$r_2 = r$, $r_1 = r + 2a$, condition $r > e - a$; circle with the centre $F_2$: $(x - 5)^2 + y^2 = r_2^2$
:::

**Rešitev:**

1. Condition: $e - a = 5 - 4 = 1$ and $6 > 1$, so the arcs intersect.
2. Around $F_2$ we draw an arc with radius $6$, and around $F_1$ an arc with radius $6 + 8 = 14$. For the intersections $r_1 - r_2 = 14 - 6 = 8$, so they lie on the right branch.
3. Calculation: we subtract the equations of the circles $(x - 5)^2 + y^2 = 36$ and $(x + 5)^2 + y^2 = 196$ and get $20x = 160$, so $x = 8$.
4. From the first equation: $y^2 = 36 - 9 = 27$, so $y = \pm\sqrt{27} \approx \pm 5.20$.
5. Test: $\frac{64}{16} - \frac{27}{9} = 4 - 3 = 1$. The points lie on the hyperbola.
6. With a computer: enter the hyperbola and both circles in GeoGebra. A click on the intersection shows $(8,\; 5.2)$.

:::risba graf
opis: The hyperbola x²/16 − y²/9 = 1 with the foci F₁(−5, 0) and F₂(5, 0). An orange arc with radius 6 is drawn around F₂, and a green arc with radius 14 around F₁. The arcs intersect at the points T₁(8, 5.20) and T₂(8, −5.20) on the right branch. Dashed line segments connect T₁ with the foci; they are 14 and 6 long.
x: -6 .. 10 | 1 | x
y: -7 .. 7 | 1 | y
enako: da
f: 3/4*sqrt(x^2 - 16) | modra debelo | 4 .. 10
f: -3/4*sqrt(x^2 - 16) | modra debelo | 4 .. 10
f: 3/4*sqrt(x^2 - 16) | modra debelo | -6 .. -4
f: -3/4*sqrt(x^2 - 16) | modra debelo | -6 .. -4
f: sqrt(36 - (x - 5)^2) | oranžna | 6,5 .. 9,5
f: -sqrt(36 - (x - 5)^2) | oranžna | 6,5 .. 9,5
f: sqrt(196 - (x + 5)^2) | zelena | 7,5 .. 9
f: -sqrt(196 - (x + 5)^2) | zelena | 7,5 .. 9
črta: -5; 0 -> 8; 5,196 | siva črtkano
črta: 5; 0 -> 8; 5,196 | siva črtkano
napis: 1,5; 2,6 | 14 | nad
napis: 6,5; 2,6 | 6 | desno
točka: -5; 0 | F_1 | pod
točka: 5; 0 | F_2 | pod
točka: 8; 5,196 | T_1 | desno
točka: 8; -5,196 | T_2 | desno
:::

7. Answer: the arcs with the radii $6$ (around $F_2$) and $14$ (around $F_1$) give the points $T_1(8,\; 5.20)$ and $T_2(8,\; -5.20)$.

## Pogoste napake

- **The denominator instead of the semi-axis.** For $\frac{x^2}{25} + \frac{y^2}{9} = 1$ someone takes $a = 25$. Under $x^2$ we have $a^2$, so $a = \sqrt{25} = 5$.
- **The relation for $e$ mixed up.** For an ellipse you subtract ($e^2 = a^2 - b^2$, the foci are inside), for a hyperbola you add ($e^2 = a^2 + b^2$, the foci are beyond the vertices). If you mix them up, you get the foci of the ellipse outside the curve, which is impossible.
- **The gradient of the asymptotes inverted.** For $\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$ the asymptotes are $y = \pm \frac{b}{a} x$. If you write $\frac{a}{b}$, then when $a \ne b$ you get lines that do not match the diagonals of the rectangle $2a \times 2b$.
- **The focus of the parabola at $p$.** For $y^2 = 2px$ the focus is at $\left(\frac{p}{2}, 0\right)$, not at $(p, 0)$. For $y^2 = 6x$ we have $2p = 6$, $p = 3$, and the focus is at $1.5$.
- **The major axis always on the $x$-axis.** For $\frac{x^2}{9} + \frac{y^2}{25} = 1$ the larger denominator is under $y^2$, so the foci are on the $y$-axis.

## Povzetek

**Ellipse:** the sum of the distances to the foci is $2a$.

$$\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$$

- $e = \sqrt{a^2 - b^2}$; the **numerical eccentricity** $\varepsilon = \frac{e}{a}$ is between $0$ and $1$.
- When $a = b$ the ellipse is a circle.

**Hyperbola:** the absolute difference of the distances to the foci is $2a$; it has two branches.

$$\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$$

- $e = \sqrt{a^2 + b^2}$, asymptotes $y = \pm \frac{b}{a} x$.

**Parabola:** the points are equally far from the focus and the directrix.

$$y^2 = 2px$$

- Focus $\left(\frac{p}{2}, 0\right)$, directrix $x = -\frac{p}{2}$.
- Opening to the left: $y^2 = -2px$; upwards or downwards: $x^2 = \pm 2py$.

**Conics** are second-degree curves:

$$Ax^2 + Bxy + Cy^2 + Dx + Ey + F = 0$$

- Read the **semi-axes** as the roots of the denominators; the larger denominator tells you on which axis the foci of the ellipse lie.
- The graph of $y = \frac{c}{x}$ is a rotated hyperbola, and the graph of a quadratic function is a parabola.

**Drawing** (Higher Level):

- Point by point: arcs from the foci with the radii $r$ and $2a - r$ (ellipse) or $r$ and $r + 2a$ (hyperbola).
- GeoGebra and Desmos draw from the equation.

## Ponovitev

**Formule**
- $\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$, $\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$ (learn by heart)
- Ellipse: $e^2 = a^2 - b^2$, $\varepsilon = \frac{e}{a}$ (formula sheet)
- Hyperbola: $e^2 = a^2 + b^2$, $\varepsilon = \frac{e}{a}$ (formula sheet)
- Asymptotes of a hyperbola: $y = \pm \frac{b}{a} x$ (learn by heart)
- $y^2 = 2px$: focus $\left(\frac{p}{2}, 0\right)$, directrix $x = -\frac{p}{2}$ (formula sheet)

**Postopek**
1. Read the semi-axes as the roots of the denominators.
2. The larger denominator of the ellipse tells you on which axis the foci lie.
3. Write down the vertices, for example $(\pm a, 0)$ and $(0, \pm b)$.
4. Calculate $e$ and the foci, then $\varepsilon = \frac{e}{a}$.
5. For a hyperbola, draw in the asymptotes; for a parabola, the focus and the directrix.

**Pazi na**
- Under $x^2$ we have $a^2$: for $25$ we have $a = 5$, not $25$.
- An ellipse subtracts ($e^2 = a^2 - b^2$), a hyperbola adds ($e^2 = a^2 + b^2$).
- The focus of the parabola $y^2 = 2px$ is at $\left(\frac{p}{2}, 0\right)$, not at $(p, 0)$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

A parabola with its vertex at the origin and its axis on the $x$-axis passes through the point $A(2, -4)$. Write down its equation, the coordinates of the focus and the equation of the directrix.

**Rešitev:**

1. The equation has the form $y^2 = 2px$. We substitute the point $A$: $(-4)^2 = 2p \cdot 2$, so $16 = 4p$ and $p = 4$.
2. The equation of the parabola is $y^2 = 8x$.
3. The focus is $F\left(\frac{p}{2}, 0\right) = F(2, 0)$, and the directrix is the line $x = -\frac{p}{2} = -2$.
4. Test: the point $A$ is $4$ from the focus and $2 - (-2) = 4$ from the directrix.
5. Answer: parabola $y^2 = 8x$, focus $F(2, 0)$, directrix $x = -2$.

**Točkovanje:** 1 mark for $p = 4$, 1 mark for the equation $y^2 = 8x$, 1 mark for the focus and the directrix.

### Question 2: shorter structured question, 7 marks, Paper 2 (with a calculator)

An artificial satellite orbits the Earth along an ellipse, with the centre of the Earth at one of its foci. The smallest distance of the satellite from the centre of the Earth is $7000\,\mathrm{km}$, and the largest is $13\,000\,\mathrm{km}$. Set up the coordinate system so that the centre of the ellipse is at the origin, the major axis is on the $x$-axis and the centre of the Earth is at the focus $F_2$ on the positive part of the $x$-axis. The unit is $1000\,\mathrm{km}$.

a) Calculate the semi-major axis $a$, the linear eccentricity $e$ and the numerical eccentricity $\varepsilon$ of the orbit. (3 marks)
b) Calculate the semi-minor axis $b$, rounded to two decimal places, and write down the equation of the orbit. (2 marks)
c) How far is the satellite from the centre of the Earth at the moment when the line joining the satellite and the centre of the Earth is perpendicular to the major axis? Write the result in kilometres. (2 marks)

**Rešitev:**

1. a) The smallest and largest distances from the focus are the distances to the vertices on the major axis: $a - e = 7$ and $a + e = 13$.
2. a) We add: $2a = 20$, so $a = 10$ (that is, $10\,000\,\mathrm{km}$), and $e = 13 - 10 = 3$ (that is, $3000\,\mathrm{km}$).
3. a) Numerical eccentricity: $\varepsilon = \frac{e}{a} = \frac{3}{10} = 0.3$.
4. b) From $e^2 = a^2 - b^2$ it follows that $b = \sqrt{a^2 - e^2} = \sqrt{100 - 9} = \sqrt{91} = 9.539\ldots \approx 9.54$, that is, about $9540\,\mathrm{km}$.
5. b) Equation of the orbit: $\frac{x^2}{100} + \frac{y^2}{91} = 1$.
6. c) The centre of the Earth is at $F_2(3, 0)$, so at that moment the satellite has the x-coordinate $x = 3$. We substitute: $\frac{9}{100} + \frac{y^2}{91} = 1$, so $y^2 = 91 \cdot 0.91 = 82.81$ and $|y| = 9.1$.
7. c) Test with the definition of an ellipse: the distance to $F_1(-3, 0)$ is $\sqrt{6^2 + 82.81} = \sqrt{118.81} = 10.9$, and the sum of the distances is $10.9 + 9.1 = 20 = 2a$.
8. Answer: a) $a = 10\,000\,\mathrm{km}$, $e = 3000\,\mathrm{km}$, $\varepsilon = 0.3$; b) $b \approx 9.54$ (about $9540\,\mathrm{km}$), equation $\frac{x^2}{100} + \frac{y^2}{91} = 1$; c) the satellite is $9100\,\mathrm{km}$ from the centre of the Earth.

**Točkovanje:** a) 1 mark for the relations $a - e = 7$ and $a + e = 13$ (or a justification that $2a = 7 + 13$), 1 mark for $a$ and $e$, 1 mark for $\varepsilon = 0.3$; b) 1 mark for $b = \sqrt{91}$, correctly rounded to two decimal places, 1 mark for the equation of the orbit; c) 1 mark for substituting $x = 3$ into the equation of the orbit, 1 mark for the result $9100\,\mathrm{km}$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The radio beacon $A(-4, 0)$ stands on the coast, which runs along the line $x = -4$, and the beacon $B(4, 0)$ stands on an island. The unit is a kilometre. From the difference in the arrival times of the signals, a ship finds that it is $4\,\mathrm{km}$ further from the beacon $A$ than from the beacon $B$.

a) Justify that the ship lies on a hyperbola with the foci $A$ and $B$. Write down the equation of the hyperbola and say on which branch the ship lies. (3 marks)
b) The ship is sailing along the line $y = x + 2$. Calculate where the ship is, and justify why one of the solutions of the system is not suitable. (4 marks)
c) Fishing is allowed in the region of points that are closer to the beacon $B$ than to the coast. Write down the equation of the boundary of this region and justify whether the ship may fish. (3 marks)

**Rešitev:**

1. a) For the position of the ship $T$ we have $r_1 - r_2 = 4$, where $r_1 = |TA|$ and $r_2 = |TB|$. The difference of the distances to two fixed points is constant, so $T$ lies on a hyperbola with the foci $A$ and $B$.
2. a) From $2a = 4$ it follows that $a = 2$. The foci are $4$ from the centre, so $e = 4$ and $b^2 = e^2 - a^2 = 16 - 4 = 12$. The equation is $\frac{x^2}{4} - \frac{y^2}{12} = 1$.
3. a) The ship is closer to the beacon $B$, so it lies on the right branch ($x \ge 2$).
4. b) We multiply the equation of the hyperbola by $12$ and substitute $y = x + 2$: $3x^2 - (x + 2)^2 = 12$, so $2x^2 - 4x - 16 = 0$, or $x^2 - 2x - 8 = 0$.
5. b) We factorise: $(x - 4)(x + 2) = 0$. The solutions of the system are $(4, 6)$ and $(-2, 0)$.
6. b) The point $(-2, 0)$ is the vertex of the left branch: it is $2$ from $A$ and $6$ from $B$, so it is closer to $A$. The equation of the hyperbola describes both branches ($|r_1 - r_2| = 4$), but this point does not satisfy the condition $r_1 - r_2 = 4$.
7. b) For the point $(4, 6)$: $r_1 = \sqrt{8^2 + 6^2} = 10$ and $r_2 = \sqrt{0^2 + 6^2} = 6$, the difference is $4$. The ship is at the point $(4, 6)$.
8. c) The boundary of the region is made up of the points that are equally far from $B$ and from the coast: this is a parabola with the focus $B(4, 0)$ and the directrix $x = -4$. The distance between the focus and the directrix is $p = 8$, and the vertex is in the middle, at the origin. The equation of the boundary is $y^2 = 16x$.
9. c) The ship is $6\,\mathrm{km}$ from the beacon $B$ and $4 - (-4) = 8\,\mathrm{km}$ from the coast. Since $6 < 8$, it is in the fishing region (equivalently: $6^2 = 36 < 16 \cdot 4 = 64$).
10. Answer: a) $\frac{x^2}{4} - \frac{y^2}{12} = 1$, the right branch; b) the ship is at the point $(4, 6)$; c) the boundary of the region is the parabola $y^2 = 16x$, and the ship may fish.

**Točkovanje:** a) 1 mark for the justification with the difference of distances, 1 mark for $a = 2$ and $b^2 = 12$ with the equation of the hyperbola, 1 mark for the right branch; b) 1 mark for the quadratic equation after substituting, 1 mark for both solutions of the system, 1 mark for justifying that the point $(-2, 0)$ is not suitable, 1 mark for the position of the ship $(4, 6)$; c) 1 mark for recognising the parabola with the focus $B$ and the directrix $x = -4$, 1 mark for the equation $y^2 = 16x$, 1 mark for a justified conclusion.

### Oral question 1

:::premisli
Define a hyperbola as a set of points in the plane, and write down its equation with the centre at the origin and the equations of its asymptotes.
---
A hyperbola is the set of points in the plane for which the absolute value of the difference of the distances to two fixed points, the foci $F_1$ and $F_2$, equals $2a$. Here $2a$ is positive and less than the distance between the foci. If the foci lie on the $x$-axis symmetrically about the origin, the equation of the hyperbola is $\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$, where $e$ is the distance of a focus from the centre and $e^2 = a^2 + b^2$ holds. The asymptotes are the lines $y = \pm\frac{b}{a}x$, which the branches of the hyperbola approach more and more closely.
:::

### Oral question 2

:::premisli
Justify the relation between the semi-axes $a$, $b$ and the linear eccentricity $e$ of an ellipse, and explain when an ellipse is a circle.
---
A vertex on the minor axis is equally far from both foci. Since the sum of the distances to the foci equals $2a$, each of these distances equals $a$. This vertex, the centre and a focus form a right-angled triangle with shorter sides $b$ and $e$ and hypotenuse $a$, so by Pythagoras' theorem $a^2 = b^2 + e^2$. When $e = 0$, the foci coincide with the centre, $b = a$ and the ellipse is a circle with the radius $a$.
:::

### Oral question 3

:::premisli
Give an example of the use of the parabola in technology and explain which property of the parabola it makes use of.
---
An example is a satellite dish, whose cross-section is a parabola. Rays that are parallel to the axis of the parabola are reflected by it into the focus. This is why the receiver is placed at the focus, where the whole signal is collected. A headlight uses the same property in the opposite direction: a light source at the focus sends out a parallel beam of light.
:::

## Drugače: Z analogijo

Think of money. You have $10\,€$ for two things and must spend it all. The more you give for one, the less is left for the other; the sum is constant. An ellipse is this kind of budget for distances: the sum $r_1 + r_2$ is always $2a$. When the pencil moves closer to one pin, it moves away from the other.

A hyperbola is like the difference in price between two shops: in shop A an item is always $8\,€$ dearer than in shop B, no matter how much it costs. What is constant is the difference $r_1 - r_2$, not the sum.

A parabola is like a fair divider who stands equally far from two customers. One customer is a point (the focus), the other is a line (the directrix). Every point of the parabola is equally far from both.

## Drugače: Iz vsakdanjega življenja

Turn on a torch and point it at a wall. The light forms a cone, and the lit patch is the section of the cone by the wall. This is where the name conic sections comes from.

- The torch at right angles to the wall: the patch is a circle.
- You tilt the torch a little: the patch stretches into an ellipse.
- You tilt it so that the edge of the cone is parallel to the wall: the patch is a parabola, open on one side.
- You tilt it even more: the patch is one branch of a hyperbola.

You find ellipses in the orbits of the planets (the Sun is at one focus) and in oval mirrors. Parabolas are in satellite dishes, car headlights and in the throw of a ball. You see a hyperbola as the edge of the light that a lamp with a round shade casts on the wall above and below it.

## Preveri se

? Which curve does the equation $4x^2 + 9y^2 = 36$ describe, and what are its semi-axes?
- An ellipse with $a = 9$ and $b = 4$
~ $9$ and $4$ are the denominators $a^2$ and $b^2$. The semi-axes are their roots.
- A hyperbola with $a = 3$ and $b = 2$
~ The terms are added, not subtracted: the sum of the distances is constant, so this is an ellipse.
+ An ellipse with $a = 3$ and $b = 2$
- An ellipse with $a = 2$ and $b = 3$
~ After dividing by $36$ the denominator under $x^2$ is $9$, not $4$: $a = 3$ lies on the $x$-axis.
> We divide by $36$: $\frac{x^2}{9} + \frac{y^2}{4} = 1$, so an ellipse with $a = \sqrt{9} = 3$ and $b = \sqrt{4} = 2$.

? Where are the foci of the ellipse $\frac{x^2}{169} + \frac{y^2}{25} = 1$?
- $(\pm 13.9,\; 0)$
~ This is $\sqrt{169 + 25}$, the relation for a hyperbola. For an ellipse you subtract.
+ $(\pm 12, 0)$
- $(\pm 144, 0)$
~ $144$ is $e^2$. The focus is at $e$, so the root is still missing.
- $(\pm 13, 0)$
~ $13$ is the semi-major axis $a$; these are the vertices, not the foci.
> $e = \sqrt{169 - 25} = \sqrt{144} = 12$, the foci are $(\pm 12, 0)$.

? The semi-major axis of an ellipse stays the same, while the semi-minor axis $b$ grows towards $a$. What happens?
- The foci move away from the centre.
~ $e = \sqrt{a^2 - b^2}$ decreases as $b$ gets larger, so the foci move closer together.
+ $\varepsilon$ decreases towards $0$, and the ellipse looks more and more like a circle.
- $\varepsilon$ increases towards $1$, and the ellipse becomes more and more flattened.
~ It becomes flattened when $b$ decreases. A larger $b$ makes it rounder.
> A larger $b$ means a smaller $e$, so $\varepsilon = \frac{e}{a}$ is smaller. When $b = a$, $\varepsilon = 0$ and the ellipse is a circle.

? For the hyperbola $\frac{x^2}{9} - \frac{y^2}{16} = 1$ Tina wrote: (1) $a = 3$, $b = 4$; (2) $e = \sqrt{9 + 16} = 5$; (3) foci $(\pm 5, 0)$; (4) asymptotes $y = \pm \frac{3}{4} x$. Which step is wrong?
- Step 1
~ $a^2 = 9$ and $b^2 = 16$, so the semi-axes are correctly $3$ and $4$.
- Step 2
~ For a hyperbola we add, $\sqrt{25} = 5$ is correct.
- Step 3
~ The foci are on the $x$-axis at $\pm e$, which is correct.
+ Step 4
> The gradient of the asymptotes is $\frac{b}{a} = \frac{4}{3}$, not $\frac{3}{4}$. Correct: $y = \pm \frac{4}{3} x$.

? A torch from a shop has a mirror with the cross-section $y^2 = 6x$ (in centimetres). Where must the manufacturer place the bulb so that the torch shines in a parallel beam?
- $3\,\mathrm{cm}$ from the vertex
~ $3$ is $p$. The focus is at half of that, $\frac{p}{2}$.
- $6\,\mathrm{cm}$ from the vertex
~ $6$ is $2p$, the coefficient in the equation, not the position of the focus.
+ $1.5\,\mathrm{cm}$ from the vertex, on the axis of the mirror
- At the vertex of the mirror
~ From the vertex the rays would spread out. You get a parallel beam only from the focus.
> From $2p = 6$ we get $p = 3$, the focus is at $\frac{p}{2} = 1.5$, that is, $1.5\,\mathrm{cm}$ from the vertex.

? A parabola has the equation $x^2 = -10y$. Enter the y-coordinate of its focus (no calculator).
= -2.5
~ 2.5 | The minus in front of $2p$: the parabola opens downwards, so the focus is below the vertex.
~ -5 | This is $-p$. The focus is at half of that, $-\frac{p}{2}$.
> $2p = 10$, $p = 5$. The parabola opens downwards, so the focus is $\left(0, -\frac{p}{2}\right) = (0,\; -2.5)$ and the directrix is $y = 2.5$.

? The equation $x^2 + Cy^2 - 16 = 0$ describes a hyperbola with the semi-conjugate axis $b = 2$. Enter $C$.
= -4 | 0
~ 4 | When $C = 4$ the squares have the same sign: this is an ellipse.
~ -0.25 | You inverted the fraction. After dividing by $16$ the denominator under $y^2$ is $-\frac{16}{C}$, which must be $b^2 = 4$.
> Hyperbola: $\frac{x^2}{16} - \frac{y^2}{4} = 1$. We multiply by $16$: $x^2 - 4y^2 - 16 = 0$, so $C = -4$.

? (Higher Level) You construct a hyperbola with the difference of the distances to the foci $2a = 6$ with compasses. Around the focus $F_2$ you draw an arc with radius $4$. What radius do you take for the arc around $F_1$ to get points of the right branch?
= 10 | 0
~ 2 | The radii must have a difference of $6$, not a sum of $6$.
~ 7 | You added $a = 3$. The difference of the distances is $2a = 6$.
> For the points of the right branch $r_1 - r_2 = 2a$, so $r_1 = 4 + 6 = 10$.

? (Higher Level) In Desmos you enter $\frac{x^2}{9} - \frac{y^2}{b^2} = 1$ and move the slider for $b$. For which $b > 0$ are the asymptotes the lines $y = x$ and $y = -x$?
= 3 | 0
~ 9 | $9$ is $a^2$. The gradient of the asymptotes is $\frac{b}{a}$, not $\frac{b^2}{a^2}$.
~ 1 | The gradient $1$ means $\frac{b}{a} = 1$, so $b = a$, not $b = 1$.
> The gradient of the asymptotes is $\frac{b}{a} = 1$, so $b = a = 3$.

<<RACUN
resi: (-4)^2 = 2*p*2 | p | 4
vrednost: sqrt((2-2)^2 + (-4)^2) | 4
vrednost: (7 + 13)/2 | 10
vrednost: 13 - 10 | 3
vrednost: 3/10 | 0.3
vrednost: sqrt(100 - 9) | 9.54
vrednost: 91*(1 - 9/100) | 82.81
vrednost: sqrt(82.81) | 9.1
vrednost: sqrt(6^2 + 82.81) | 10.9
vrednost: 10.9 + 9.1 | 20
vrednost: 4^2 - 2^2 | 12
enako: 3*x^2 - (x+2)^2 - 12 | 2*(x^2 - 2*x - 8)
resi: x^2 - 2*x - 8 = 0 | x | -2, 4
vrednost: sqrt(8^2 + 6^2) - sqrt(0^2 + 6^2) | 4
vrednost: 4^2/4 - 6^2/12 | 1
enako: (x-4)^2 + y^2 - (x+4)^2 | y^2 - 16*x
vrednost: 16*4 | 64
vrednost: (-4)^2 + 8*(-2) | 0
vrednost: sqrt(4^2 + (-2+2)^2) | 4
vrednost: 2 - (-2) | 4
vrednost: -(10/2)/2 | -2.5
enako: 16*(x^2/16 - y^2/4 - 1) | x^2 - 4*y^2 - 16
vrednost: 4 + 6 | 10
enako: (x+5)^2 - (x-5)^2 | 20*x
resi: 20*x = 160 | x | 8
vrednost: 36 - (8-5)^2 | 27
vrednost: sqrt(27) | 5.20
vrednost: sqrt((8+5)^2 + 27) | 14
vrednost: 64/16 - 27/9 | 1
>>

:::simboli
x, y | coordinates of a point on the curve | | | in Examples 3 and 4 in cm
a | semi-major axis (ellipse) or semi-transverse axis (hyperbola) | | | $2a$ is the sum or difference of the distances to the foci
b | semi-minor axis (ellipse) or semi-conjugate axis (hyperbola) | | |
e | linear eccentricity | | | distance of a focus from the centre
\varepsilon | numerical eccentricity | \varepsilon = \frac{e}{a} | – | for an ellipse between $0$ and $1$
r_1, r_2 | distances of a point to the foci $F_1$ and $F_2$ | | |
p | parameter of the parabola | | | distance between the focus and the directrix
F | focus of the parabola | | | $F\left(\frac{p}{2}, 0\right)$; in the general equation (section 5) the constant term
F_1, F_2 | foci of the ellipse or hyperbola | | | $(\pm e, 0)$
A, B, C, D, E | coefficients of the general second-degree equation | | | $Ax^2 + Bxy + Cy^2 + Dx + Ey + F = 0$; here $F$ is the constant term, not the focus; in Questions 1 and 3 $A$ and $B$ are points
r | radius of the arc in the construction with compasses | | | in Example 5 $r = 6$
:::
