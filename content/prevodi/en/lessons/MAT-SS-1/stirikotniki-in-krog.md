---
izvirnik: aefa511325a1
stanje: preverjeno
demo: stirikotnik
avtor: AI
---

## Zakaj se tega učimo

A carpenter has nailed together a door frame. Both pairs of opposite battens are equal in length, but are the corners really right angles? His protractor is too small. So the carpenter measures both diagonals of the frame with a tape measure: if they are equal in length, the frame is rectangular. Why does this trick work?

Try it yourself. Draw any quadrilateral on a sheet of paper and cut it out. Tear off all four corners and put them together so that the vertices meet at one point. Together the corners fill the full angle around the point, no matter what quadrilateral you drew.

Rules like these are used every day in building and crafts. How many tiles go on the floor, how many boards on a trapezium-shaped wall, how much glass in a round window? To answer, you need the **properties** of quadrilaterals and the circle, and their **areas**. The triangle helps you here: every quadrilateral can be cut along a diagonal into two triangles.

## Razlaga

**1. Sum of the angles.** Three pupils measured the angles of their quadrilaterals with a protractor:

- an arbitrary quadrilateral: $88^\circ + 97^\circ + 104^\circ + 70^\circ = 359^\circ$;
- a parallelogram: $120^\circ + 60^\circ + 119^\circ + 62^\circ = 361^\circ$;
- a square: $90^\circ + 90^\circ + 90^\circ + 90^\circ = 360^\circ$.

The sums differ by only one degree, which is measurement error. The pattern is clear. A quadrilateral $ABCD$ has four vertices, four sides and two **diagonals** ($e = AC$, $f = BD$). At least one of the diagonals cuts it into two triangles (in a convex quadrilateral, that is, one without a reflex angle, each of them does). Every triangle has an angle sum of $180^\circ$, so for every quadrilateral:

$$\alpha + \beta + \gamma + \delta = 360^\circ$$

**2. Types of quadrilaterals and their properties.** You recognise a shape by its sides, and even more reliably by its diagonals. In the simulation “Quadrilaterals” below, choose the parallelogram, the rectangle and the rhombus in turn and watch the diagonals. In all three they bisect each other. In the rectangle they are also equal in length, and in the rhombus they cross at right angles.

For each shape, the definition comes first, then the properties:

- **parallelogram**: both pairs of opposite sides are parallel. Opposite sides are equal, opposite angles are equal, adjacent angles add up to $180^\circ$, and the diagonals bisect each other.
- **rectangle**: a parallelogram with right angles. The diagonals are equal in length.
- **rhombus**: a parallelogram with equal sides. The diagonals are perpendicular and bisect the angles.
- **square**: a rectangle with equal sides (also a rhombus). It has all the properties of a rectangle and a rhombus.
- **trapezium**: at least one pair of parallel sides (bases $a$, $c$, legs $b$, $d$). The midline (the line segment between the midpoints of the legs) is parallel to the bases; an isosceles trapezium (equal legs, not a parallelogram) has diagonals of equal length.
- **kite**: two pairs of equal adjacent sides. The diagonals are perpendicular, and one diagonal is the perpendicular bisector of the other.

The properties are “inherited”: every square is a rhombus, every rhombus is a parallelogram, but a parallelogram is not necessarily a rectangle. What is true for every parallelogram is therefore also true for the rectangle, the rhombus and the square, without your having to prove it again.

:::premisli
Now explain the carpenter's trick from the introduction. Why do diagonals of equal length mean that the frame is rectangular?
---
Because both pairs of opposite battens are equal in length, the frame is a parallelogram (a quadrilateral in which both pairs of opposite sides are equal in length is always a parallelogram). Among parallelograms only rectangles have diagonals of equal length, so all the corners are right angles.
:::

**3. Areas and perimeters of quadrilaterals.** The height $v_a$ is the perpendicular distance between the base $a$ and the opposite side. From a paper parallelogram cut off, along a slanted side, the right-angled triangle marked off by the height, and stick it on the other side. You get a rectangle with the same base $a$ and side $v_a$, so the area of the parallelogram is $a \cdot v_a$. Two identical trapeziums, one of them turned round, form a parallelogram with base $a + c$, so a trapezium has half its area. Because the diagonals are perpendicular, a rhombus and a kite fill exactly half of the rectangle with sides $e$ and $f$ that encloses them.

| Shape | Area |
|---|---|
| rectangle | $S = a \cdot b$ |
| square | $S = a^2$ |
| parallelogram | $S = a \cdot v_a$ |
| rhombus | $S = \dfrac{e \cdot f}{2}$ or $a \cdot v$ |
| trapezium | $S = \dfrac{(a + c)\, v}{2}$ |
| kite | $S = \dfrac{e \cdot f}{2}$ |

Perimeter: the rectangle, parallelogram and kite have $o = 2(a + b)$, the square and rhombus $o = 4a$, the trapezium $o = a + b + c + d$.

The height $v$ is the perpendicular distance between opposite sides (the bases), not the length of a leg. The midline of a trapezium is $m = \dfrac{a + c}{2}$, so $S = m \cdot v$. The diagonal of a square is $d = a\sqrt{2}$, the diagonal of a rectangle $d = \sqrt{a^2 + b^2}$ (Pythagoras' theorem). In a rhombus the diagonals cross at right angles and bisect each other, so you can use Pythagoras' theorem to calculate the side from $\dfrac{e}{2}$ and $\dfrac{f}{2}$: $a^2 = \left(\dfrac{e}{2}\right)^2 + \left(\dfrac{f}{2}\right)^2$.

**4. The disc and the circle.** A circle is the set of points in a plane that are at a distance equal to the radius $r$ from the centre $S$; a disc is the part of the plane enclosed by the circle. A chord is a line segment between two points of the circle, and a diameter is the longest chord ($d = 2r$). For a circle:

$$o = 2\pi r, \qquad S = \pi r^2$$

A tangent touches the circle at one point and is perpendicular to the radius drawn to the point of contact.

**5. Arc and sector.** A central angle $\alpha$ (an angle with its vertex at the centre) determines an arc and a sector. The arc is the fraction $\dfrac{\alpha}{360^\circ}$ of the circumference, and the sector is the same fraction of the disc. For the arc, the $2$ from $2\pi r$ cancels with $360^\circ$ to give $180^\circ$:

$$l = \frac{\pi r \alpha}{180^\circ}, \qquad S_{\text{sec}} = \frac{\pi r^2 \alpha}{360^\circ}$$

**6. Central and inscribed angle.** A central angle has its vertex at the centre of the circle, an inscribed angle has its vertex on the circle, and the arms of both pass through the endpoints of the same arc. In the simulation “Inscribed and central angle” below, choose an arc and move the point along the other part of the circle. Write down a few pairs of angles:

| Central angle $\alpha$ | Inscribed angle $\varphi$ |
|---|---|
| $60^\circ$ | $30^\circ$ |
| $100^\circ$ | $50^\circ$ |
| $180^\circ$ | $90^\circ$ |

The inscribed angle does not change as the point moves, and each time it is exactly half of the central angle. So for angles on the same arc:

- **the inscribed angle is half of the central angle:** $\varphi = \dfrac{\alpha}{2}$,
- all inscribed angles on the same arc are equal,
- **Thales' theorem:** the inscribed angle on a diameter is a right angle ($\alpha = 180^\circ$, so $\varphi = 90^\circ$).

:::premisli
The central angle on an arc measures $140^\circ$. Predict the inscribed angle if the point is on the other part of the circle, and the angle you get when you move the point onto the same arc on which the central angle stands.
---
The first is $70^\circ$, half of $140^\circ$. The second stands on the remaining arc, whose central angle is $360^\circ - 140^\circ = 220^\circ$, so it measures $110^\circ$. Together they make $180^\circ$.
:::

**7. Cyclic quadrilateral.** A quadrilateral that can have a circle drawn around it (all four vertices lie on one circle) is **cyclic**; all its sides are chords. Opposite angles add up to $180^\circ$:

$$\alpha + \gamma = 180^\circ, \qquad \beta + \delta = 180^\circ$$

The rectangle and the isosceles trapezium are cyclic; the rhombus (except the square) and the non-isosceles trapezium are not. A **tangential** quadrilateral has an inscribed circle that touches all four sides; in it $a + c = b + d$ (the sums of opposite sides are equal).

## Rešeni primeri

### Example 1 (easier)

A tiler is laying rhombus-shaped tiles with diagonals $e = 12\,\text{cm}$ and $f = 16\,\text{cm}$. Calculate the side, perimeter and area of one tile.

**Podatki:** rhombus, $e = 12\,\text{cm}$, $f = 16\,\text{cm}$
**Iščemo:** side $a$, perimeter $o$, area $S$

:::formula
$a^2 = \left(\dfrac{e}{2}\right)^2 + \left(\dfrac{f}{2}\right)^2$, $\;o = 4a$, $\;S = \dfrac{e \cdot f}{2}$
:::

**Rešitev:**

1. The diagonals of a rhombus bisect each other and are perpendicular, so we get a right-angled triangle with shorter sides $\dfrac{e}{2} = 6\,\text{cm}$ and $\dfrac{f}{2} = 8\,\text{cm}$; its hypotenuse is the side of the rhombus.
2. $a = \sqrt{6^2 + 8^2} = \sqrt{100} = 10\,\text{cm}$.
3. Perimeter: $o = 4 \cdot 10\,\text{cm} = 40\,\text{cm}$.
4. Area: $S = \dfrac{12\,\text{cm} \cdot 16\,\text{cm}}{2} = 96\,\text{cm}^2$.
5. Answer: the side of the tile is $10\,\text{cm}$, the perimeter $40\,\text{cm}$, the area $96\,\text{cm}^2$.

### Example 2 (medium)

The side board of a corner shelf is an isosceles trapezium with bases $a = 14\,\text{cm}$ and $c = 8\,\text{cm}$ and legs $b = d = 5\,\text{cm}$. Calculate the height, area and perimeter of the board.

**Podatki:** isosceles trapezium, $a = 14\,\text{cm}$, $c = 8\,\text{cm}$, $b = d = 5\,\text{cm}$
**Iščemo:** height $v$, area $S$, perimeter $o$

:::formula
$S = \dfrac{(a + c)\, v}{2}$, $\;o = a + b + c + d$, the height from Pythagoras' theorem: $v^2 = b^2 - \left(\dfrac{a - c}{2}\right)^2$
:::

**Rešitev:**

1. From the vertices of the shorter base we drop heights onto the longer one. We get a rectangle with side $c = 8\,\text{cm}$ and two congruent right-angled triangles. Each has a horizontal side $x = \dfrac{a - c}{2} = \dfrac{14 - 8}{2} = 3\,\text{cm}$ and hypotenuse $b = 5\,\text{cm}$.
2. Height: $v = \sqrt{5^2 - 3^2} = \sqrt{16} = 4\,\text{cm}$.
3. Area: $S = \dfrac{(14 + 8)\,\text{cm} \cdot 4\,\text{cm}}{2} = 44\,\text{cm}^2$.
4. Perimeter: $o = 14 + 5 + 8 + 5 = 32\,\text{cm}$.
5. Answer: the height is $4\,\text{cm}$, the area $44\,\text{cm}^2$, the perimeter $32\,\text{cm}$.

### Example 3 (harder)

A glazier is making a round window with radius $r = 9\,\text{cm}$. From the centre, two strips run to the points $A$ and $B$ on the edge, enclosing a central angle of $80^\circ$. The point $C$ lies on the major arc $AB$, and the point $D$ on the minor arc $AB$. Calculate the inscribed angle $\varphi$ at $C$, the angle at $D$, the length of the minor arc $AB$ (the lead edging) and the area of the corresponding sector (the coloured glass).

**Podatki:** $r = 9\,\text{cm}$, central angle $\alpha = 80^\circ$ on the arc $AB$, $C$ on the major arc $AB$, $D$ on the minor arc $AB$
**Iščemo:** inscribed angle $\varphi$ at $C$, angle $\angle ADB$, arc length $l$, sector area $S_{\text{sec}}$

:::formula
$\varphi = \dfrac{\alpha}{2}$, $\;\varphi + \angle ADB = 180^\circ$, $\;l = \dfrac{\pi r \alpha}{180^\circ}$, $\;S_{\text{sec}} = \dfrac{\pi r^2 \alpha}{360^\circ}$
:::

**Rešitev:**

1. The inscribed angle on the minor arc is half of the central angle: $\varphi = \dfrac{80^\circ}{2} = 40^\circ$.
2. The quadrilateral $ACBD$ is cyclic, so the opposite angles at $C$ and $D$ are supplementary (their sum is $180^\circ$): $\angle ADB = 180^\circ - 40^\circ = 140^\circ$.
3. Arc length: $l = \dfrac{\pi \cdot 9\,\text{cm} \cdot 80^\circ}{180^\circ} = 4\pi\,\text{cm} \approx 12.57\,\text{cm}$.
4. Sector area: $S_{\text{sec}} = \dfrac{\pi \cdot (9\,\text{cm})^2 \cdot 80^\circ}{360^\circ} = 18\pi\,\text{cm}^2 \approx 56.55\,\text{cm}^2$.
5. Answer: $\varphi = 40^\circ$, $\angle ADB = 140^\circ$, the lead edging is $4\pi\,\text{cm} \approx 12.57\,\text{cm}$ long, and the coloured glass has an area of $18\pi\,\text{cm}^2 \approx 56.55\,\text{cm}^2$.

### Example 4: your turn

A carpenter makes a door frame with right angles, $90\,\text{cm}$ wide and $200\,\text{cm}$ high. How long must the diagonals be when he checks them with a tape measure?

**Podatki:** rectangle, $a = 90\,\text{cm}$, $b = 200\,\text{cm}$
**Iščemo:** length of the diagonal $d$

:::formula
$d^2 = a^2 + b^2$ (Pythagoras' theorem in half of the rectangle)
:::

**Rešitev:**

1. The diagonal cuts the rectangle into two right-angled triangles with shorter sides $a$ and $b$; the diagonal is the hypotenuse.
2. $d^2 = 90^2 + 200^2 = 8100 + 40000 = 48100$.
3. Calculate $d$ and write the answer.

:::premisli
How long is the diagonal?
---
$d = \sqrt{48100} \approx 219.3\,\text{cm}$. Both diagonals must measure about $219\,\text{cm}$; if they differ, the frame is not rectangular.
:::

## Pogoste napake

- **The area of a rhombus or parallelogram with the side instead of the height.** If for a parallelogram with sides $10\,\text{cm}$ and $6\,\text{cm}$ you calculate $S = 10 \cdot 6$, you get the area of a rectangle. Reason: in a rectangle the sides are also the height and the base, in a slanted shape they are not. Correct: $S = a \cdot v_a$, where $v_a$ is the perpendicular distance between the side $a$ and the side parallel to it, so it is never greater than the side $b$.
- **You take a leg as the height of a trapezium, or calculate with only one base.** Reason: in the picture of a slanted trapezium the leg “looks” like the height, and the formula $S = a \cdot v$ is familiar from the parallelogram. Correct: the height is perpendicular to the bases, and both bases go into the formula, $S = \dfrac{(a + c)\, v}{2}$. If you know the legs and the bases, you get the height from Pythagoras' theorem, as in Example 2.
- **You forget to divide by $2$ in the area of a rhombus or kite.** $S = e \cdot f$ is the area of the rectangle that encloses the shape. Reason: the shape takes up exactly half of this rectangle. Correct: $S = \dfrac{e \cdot f}{2}$.
- **Mixing up $2\pi r$ and $\pi r^2$, or the diameter and the radius.** Reason: both formulas contain $\pi$ and $r$, and the text often gives the diameter. Correct: first calculate $r = \dfrac{d}{2}$. Then: the circumference is a length and has the unit $\text{cm}$ ($o = 2\pi r$), the area has the unit $\text{cm}^2$ ($S = \pi r^2$). Check the unit of the result.
- **An inscribed angle equal to the central angle.** Reason: both stand on the same arc. Correct: the central angle is twice the inscribed angle. For an arc that corresponds to an angle of $100^\circ$ at the centre, the inscribed angle is $50^\circ$.

## Povzetek

- The sum of the angles in a quadrilateral is $360^\circ$.

| Shape | Area |
|:-:|:-:|
| parallelogram | $a \cdot v_a$ |
| rhombus, kite | $\frac{e \cdot f}{2}$ |
| trapezium | $\frac{(a + c)\, v}{2}$ |

- The diagonals of a parallelogram bisect each other.
- The diagonals of a rhombus and of a kite are perpendicular.
- The diagonal of a square is $a\sqrt{2}$, of a rectangle $\sqrt{a^2 + b^2}$.

**Circle:**

$$o = 2\pi r \qquad S = \pi r^2$$

**Arc** and **sector** for a central angle $\alpha$:

$$l = \dfrac{\pi r \alpha}{180^\circ}$$

$$S = \dfrac{\pi r^2 \alpha}{360^\circ}$$

- An **inscribed angle** is half of the central angle.
- **Thales' theorem**: the inscribed angle on a diameter is a right angle.
- **Cyclic quadrilateral**: opposite angles add up to $180^\circ$.
- **Tangential quadrilateral**: $a + c = b + d$.

## Ponovitev

**Formule**
- parallelogram $S = a \cdot v_a$, trapezium $S = \dfrac{(a + c)\, v}{2}$ (learn by heart)
- rhombus and kite $S = \dfrac{e \cdot f}{2}$ (learn by heart)
- circle $o = 2\pi r$, $S = \pi r^2$ (learn by heart)
- arc $l = \dfrac{\pi r \alpha}{180^\circ}$, sector $S = \dfrac{\pi r^2 \alpha}{360^\circ}$ (learn by heart)
- an inscribed angle is half of the central angle, on a diameter it is $90^\circ$ (learn by heart)
- cyclic: $\alpha + \gamma = 180^\circ$; tangential: $a + c = b + d$ (learn by heart)

**Postopek**
1. Draw a sketch and mark the known quantities.
2. If the diameter is given, calculate $r = \dfrac{d}{2}$.
3. You get a missing height or diagonal from Pythagoras' theorem.
4. Substitute into the formula for the area or the perimeter.
5. Check the unit: length in $\text{cm}$, area in $\text{cm}^2$.

**Pazi na**
- For a parallelogram and a rhombus use the height, not the side: $S = a \cdot v_a$.
- In a trapezium the height is perpendicular to the bases; it is not a leg.
- For a rhombus and a kite divide by $2$: $S = \dfrac{e \cdot f}{2}$.

## Za maturo

### Task 1: short question, 3 marks, Paper 1 (no calculator)

The quadrilateral $ABCD$ is inscribed in a circle with centre $S$, and its diagonal $AC$ is a diameter of the circle. The angle $\angle BAC$ measures $34^\circ$, and the central angle $\angle CSD$ measures $76^\circ$. Calculate all four interior angles of the quadrilateral $ABCD$.

**Rešitev:**

1. The angles at $B$ and $D$ are inscribed angles on the diameter $AC$, so by Thales' theorem they are right angles: $\angle ABC = \angle ADC = 90^\circ$.
2. The angle $\angle CAD$ is an inscribed angle on the arc $CD$, so it is half of the central angle $\angle CSD$: $\angle CAD = \dfrac{76^\circ}{2} = 38^\circ$. The diagonal $AC$ divides the angle at $A$ into two parts: $\angle BAD = 34^\circ + 38^\circ = 72^\circ$.
3. The quadrilateral is cyclic, so opposite angles add up to $180^\circ$: $\angle BCD = 180^\circ - 72^\circ = 108^\circ$.
4. We check with the angle sum of a quadrilateral: $72^\circ + 90^\circ + 108^\circ + 90^\circ = 360^\circ$.
5. Answer: the angle at $A$ measures $72^\circ$, the angles at $B$ and $D$ measure $90^\circ$ each, and the angle at $C$ measures $108^\circ$.

**Točkovanje:** 1 mark for the right angles at $B$ and $D$ (Thales' theorem), 1 mark for $\angle CAD = 38^\circ$ and $\angle BAD = 72^\circ$, 1 mark for $\angle BCD = 108^\circ$.

### Task 2: shorter structured question, 7 marks, Paper 2 (with a calculator)

An isosceles trapezium $ABCD$ is inscribed in a circle with centre $S$ and radius $r = 13\,\text{cm}$. The bases measure $a = |AB| = 24\,\text{cm}$ and $c = |CD| = 10\,\text{cm}$, and the centre $S$ lies between the bases. The points $E$ and $F$ are the midpoints of the bases $AB$ and $CD$.

a) Calculate the distances $|SE|$ and $|SF|$ and the height of the trapezium. (2 marks)
b) Calculate the leg and the perimeter of the trapezium. Round the results to the nearest hundredth of a centimetre. (2 marks)
c) What proportion of the area of the circle does the trapezium cover? Give the result as a percentage and round it to the nearest tenth of a per cent. (3 marks)

**Rešitev:**

1. a) The perpendicular bisector of a chord passes through the centre of the circle, so $SE \perp AB$. The triangle $AES$ is right-angled with hypotenuse $|SA| = r = 13\,\text{cm}$ and shorter side $|AE| = 12\,\text{cm}$: $|SE| = \sqrt{13^2 - 12^2}\,\text{cm} = \sqrt{25}\,\text{cm} = 5\,\text{cm}$.
2. a) Likewise in the triangle $DFS$: $|SF| = \sqrt{13^2 - 5^2}\,\text{cm} = \sqrt{144}\,\text{cm} = 12\,\text{cm}$.
3. a) The points $E$, $S$ and $F$ lie on the common perpendicular bisector of both bases, and $S$ is between the bases, so the height is $v = |SE| + |SF| = 5\,\text{cm} + 12\,\text{cm} = 17\,\text{cm}$.
4. b) The foot of the height from $D$ to $AB$ is $\dfrac{a - c}{2} = \dfrac{24 - 10}{2}\,\text{cm} = 7\,\text{cm}$ away from $A$. The leg is the hypotenuse of a right-angled triangle with shorter sides $7\,\text{cm}$ and $17\,\text{cm}$: $b = \sqrt{7^2 + 17^2}\,\text{cm} = \sqrt{338}\,\text{cm} \approx 18.3848\,\text{cm} \approx 18.38\,\text{cm}$.
5. b) Perimeter: $o = a + c + 2b = (24 + 10 + 2\sqrt{338})\,\text{cm} \approx 70.770\,\text{cm} \approx 70.77\,\text{cm}$.
6. c) Area of the trapezium: $\dfrac{(a + c)\, v}{2} = \dfrac{(24 + 10) \cdot 17}{2}\,\text{cm}^2 = 289\,\text{cm}^2$.
7. c) Area of the circle: $\pi r^2 = 169\pi\,\text{cm}^2 \approx 530.93\,\text{cm}^2$.
8. c) Proportion: $\dfrac{289}{169\pi} \approx 0.5443$, so about $54.4\,\%$.
9. Answer: a) $|SE| = 5\,\text{cm}$, $|SF| = 12\,\text{cm}$, the height measures $17\,\text{cm}$; b) the leg measures about $18.38\,\text{cm}$, the perimeter about $70.77\,\text{cm}$; c) the trapezium covers about $54.4\,\%$ of the circle.

**Točkovanje:** a) 1 mark for $|SE| = 5\,\text{cm}$ and $|SF| = 12\,\text{cm}$, 1 mark for $v = 17\,\text{cm}$; b) 1 mark for the leg $b \approx 18.38\,\text{cm}$ and 1 mark for the perimeter $o \approx 70.77\,\text{cm}$; c) 1 mark for the area of the trapezium $289\,\text{cm}^2$, 1 mark for the area of the circle $169\pi\,\text{cm}^2 \approx 530.93\,\text{cm}^2$ and 1 mark for the proportion, about $54.4\,\%$.

### Oral question 1

:::premisli
Prove that an inscribed angle is half of the central angle on the same arc when the centre of the circle lies inside the inscribed angle.
---
Let $S$ be the centre of the circle, $A$ and $B$ the endpoints of the arc and $C$ the vertex of the inscribed angle $\varphi = \angle ACB$. Let the line $CS$ meet the circle again at the point $D$. The triangles $SAC$ and $SBC$ are isosceles, because $SA$, $SB$ and $SC$ are radii, so $\angle SAC = \angle SCA = \varphi_1$ and $\angle SBC = \angle SCB = \varphi_2$. The angle $\angle ASD$ is an exterior angle of the triangle $SAC$, so it equals the sum of the two opposite interior angles, $2\varphi_1$; likewise $\angle BSD = 2\varphi_2$. Because $S$ lies inside the inscribed angle, we have $\varphi = \varphi_1 + \varphi_2$ and the central angle $\alpha = \angle ASB = \angle ASD + \angle BSD = 2\varphi_1 + 2\varphi_2 = 2\varphi$, so the inscribed angle is half of the central angle.
:::

### Oral question 2

:::premisli
Define a cyclic quadrilateral and explain why its opposite angles add up to $180^\circ$.
---
A cyclic quadrilateral is a quadrilateral that can have a circle drawn around it, so all four vertices lie on one circle. Opposite angles, for example at $A$ and $C$, are inscribed angles on two arcs that together make up the whole circle. The central angles of these two arcs add up to $360^\circ$. Because an inscribed angle is half of the central angle, the opposite angles add up to $180^\circ$. Examples of cyclic quadrilaterals are the rectangle and the isosceles trapezium.
:::

### Oral question 3

:::premisli
Derive the formula for the area of a trapezium with bases $a$ and $c$ and height $v$.
---
To the trapezium we add an identical trapezium rotated by $180^\circ$ about the midpoint of one leg. Together they form a parallelogram with base $a + c$ and height $v$. The area of the parallelogram is $(a + c) \cdot v$, and the trapezium is half of it, so $S = \dfrac{(a + c)\, v}{2}$. Since the midline is $m = \dfrac{a + c}{2}$, we also have $S = m \cdot v$.
:::

## Drugače: Korak za korakom s številkami

Let us take a rectangle with sides $a = 9\,\text{cm}$ and $b = 12\,\text{cm}$ and draw a circle around it.

1. **Area and perimeter of the rectangle:** $S = 9 \cdot 12 = 108\,\text{cm}^2$, $o = 2 \cdot (9 + 12) = 42\,\text{cm}$.
2. **Diagonal:** $d = \sqrt{9^2 + 12^2} = \sqrt{225} = 15\,\text{cm}$.
3. **Why a rectangle is cyclic:** all four angles are right angles, so opposite angles are supplementary ($90^\circ + 90^\circ = 180^\circ$). Both diagonals are diameters of the circumscribed circle (the converse of Thales' theorem: a right angle stands on the diagonal).
4. **Radius of the circumscribed circle:** $R = \dfrac{d}{2} = 7.5\,\text{cm}$.
5. **Area of the circle:** $S_k = \pi \cdot 7.5^2 = 56.25\pi \approx 176.71\,\text{cm}^2$.
6. **Proportion of the circle taken up by the rectangle:** $\dfrac{108}{176.71} \approx 0.611$, so about $61\,\%$.
7. **Circumference of the circle:** $o = 2\pi \cdot 7.5 = 15\pi \approx 47.12\,\text{cm}$, which is more than the perimeter of the rectangle ($42\,\text{cm}$).

## Drugače: Bolj natančno

**Proof that an inscribed angle is half of the central angle.** Let $S$ be the centre of the circle, $A$ and $B$ the endpoints of the arc and $C$ a point on the circle such that the centre lies inside the angle $ACB$. Let the line $CS$ meet the circle again at the point $D$. The triangles $SAC$ and $SBC$ are isosceles (two radii), so their base angles are equal: $\angle SAC = \angle SCA = \varphi_1$ and $\angle SBC = \angle SCB = \varphi_2$. The angle $\angle ASD$ is an exterior angle of the triangle $SAC$, so it equals the sum of the two opposite interior angles, $2\varphi_1$. Similarly $\angle BSD = 2\varphi_2$. So the central angle is $\alpha = 2(\varphi_1 + \varphi_2) = 2\varphi$. For other positions of the point $C$ the argument is similar but longer.

**The cyclic quadrilateral from inscribed angles.** In the cyclic quadrilateral $ACBD$ from Example 3, the angles at $C$ and $D$ stand on two arcs that together make up the whole circle. The central angles of these arcs add up to $360^\circ$, so the inscribed angles add up to $180^\circ$. Conversely: if two opposite angles of a quadrilateral add up to $180^\circ$, a circle can be drawn around it.

## Drugače: Kot zgodba

Ana and her grandfather are building a garden shed. First they stake out the foundation. Grandfather stretches a string and measures off $3\,\text{m}$ along one side and $4\,\text{m}$ along the other, then moves the second side until the distance between the marks is exactly $5\,\text{m}$. “Now the corner is a right angle,” he says. Ana thinks and nods: $3^2 + 4^2 = 25 = 5^2$, so the triangle made of string is right-angled (the converse of Pythagoras' theorem).

The side wall has the shape of a trapezium: it measures $180\,\text{cm}$ at the bottom, $120\,\text{cm}$ under the roof, and is $80\,\text{cm}$ high above the low base wall. Ana calculates how many boards they need: $S = \dfrac{(180 + 120) \cdot 80}{2} = 12000\,\text{cm}^2$, so $1.2\,\text{m}^2$. “You mustn't take the leg as the height,” Grandfather reminds her, “because it is slanted.”

In the door they want a small round window with radius $30\,\text{cm}$. For the seal around the glass they need the circumference, $2\pi \cdot 30 \approx 188.5\,\text{cm}$, and for the glass the area, $\pi \cdot 30^2 \approx 2827\,\text{cm}^2$. Ana notices that the units are different: centimetres for the seal, square centimetres for the glass.

At the end Grandfather cuts a small table top from a round board and looks for its centre. He places a set square with its vertex on the edge of the board and marks where its arms cross the edge. By Thales' theorem the line segment between the marks is a diameter. When he repeats this in another place, the diameters cross at the centre.

## Preveri se

? On squared paper you draw a **rhombus** and its diagonals. What do you notice?
- The diagonals are equal in length and bisect each other.
~ That is true for a rectangle. A rhombus has diagonals of equal length only if it is a square.
+ The diagonals are perpendicular and bisect each other.
- The diagonals are perpendicular, but only one of them is bisected.
~ That is a kite: only the diagonal that is not the axis of symmetry of the shape is bisected.
> A rhombus is a parallelogram, so its diagonals bisect each other; because its sides are equal, they cross at right angles.

? A round table has a diameter of $1.2\,\text{m}$. What is the area of the table top? Enter it in $\text{m}^2$, rounded to two decimal places.
= 1.13 $\text{m}^2$ | 0.01
~ 4.52 | You took the diameter as the radius: $\pi \cdot 1.2^2 \approx 4.52$. The radius is $0.6\,\text{m}$.
~ 3.77 | That is the circumference, $2\pi \cdot 0.6 \approx 3.77$, and its unit is $\text{m}$, not $\text{m}^2$.
> $r = 0.6\,\text{m}$, $S = \pi r^2 = \pi \cdot 0.36 \approx 1.13\,\text{m}^2$.

? Why are two inscribed angles on the same arc equal?
- Because each of them equals the central angle on that arc.
~ An inscribed angle is not equal to the central angle but is half of it.
- Because every inscribed angle is a right angle.
~ Only an inscribed angle on a diameter is a right angle (Thales' theorem).
+ Because each of them is half of the same central angle.
> Both stand on the same arc, which has a single central angle $\alpha$, so both are equal to $\dfrac{\alpha}{2}$.

? (no calculator) A trapezium has area $60\,\text{cm}^2$ and bases $11\,\text{cm}$ and $9\,\text{cm}$. What is its height?
= 6 cm | 0
~ 3 | You forgot that the formula contains division by $2$: $v = \dfrac{2S}{a + c}$, not $\dfrac{S}{a + c}$.
~ 5.45 | You calculated as for a parallelogram with one base, $\dfrac{60}{11} \approx 5.45$. A trapezium has two different bases.
> From $S = \dfrac{(a + c)\, v}{2}$ it follows that $v = \dfrac{2S}{a + c} = \dfrac{120}{20} = 6\,\text{cm}$.

? A carpenter uses a set square to find the centre of a round board. He places the vertex of the right angle on the edge, and the arms cross the edge at the points $P$ and $Q$. What is the line segment $PQ$?
- a radius of the board
~ A radius has an endpoint at the centre, but the points $P$ and $Q$ are both on the edge.
- an arbitrary chord that does not pass through the centre
~ It would be a chord, but a right inscribed angle stands only on a diameter.
+ a diameter of the board
> By Thales' theorem a right inscribed angle stands on a diameter, so $PQ$ passes through the centre. Two such diameters cross at the centre.

:::simboli
\alpha, \beta, \gamma, \delta | interior angles of a quadrilateral | | | for a circle $\alpha$ is the central angle
o | perimeter or circumference | | |
r | radius of a circle | | |
S | area of a shape | | | circle: $S = \pi r^2$; $S$ is also the centre of a circle
l | length of an arc | l = \frac{\pi r \alpha}{180^\circ} | | $\alpha$ is the central angle
S_{\text{sec}} | area of a sector | S_{\text{sec}} = \frac{\pi r^2 \alpha}{360^\circ} | |
a, c | bases of a trapezium | | | $a$ is also a side of a rectangle, parallelogram, square or rhombus
b, d | legs of a trapezium | | | $b$ is also the other side of a rectangle or parallelogram; $d$ is also the diameter $d = 2r$ or the diagonal of a rectangle or square
e, f | diagonals of a quadrilateral | | | $e = AC$, $f = BD$
v, v_a | height of a trapezium, parallelogram or rhombus | v^2 = b^2 - \left(\frac{a - c}{2}\right)^2 | | the relation holds for an isosceles trapezium
m | midline of a trapezium | m = \frac{a + c}{2} | |
\varphi | inscribed angle | \varphi = \frac{\alpha}{2} | | half of the central angle on the same arc
A, B, C, D | vertices of the quadrilateral ABCD | | | in tasks with a circle, points on the circle
:::

<<RACUN
vrednost: 76/2 | 38
vrednost: 34+38 | 72
vrednost: 180-72 | 108
vrednost: 72+90+108+90 | 360
vrednost: sqrt(13^2-12^2) | 5
vrednost: sqrt(13^2-5^2) | 12
vrednost: 5+12 | 17
vrednost: (24-10)/2 | 7
vrednost: sqrt(7^2+17^2) | 18.38
vrednost: 24+10+2*sqrt(338) | 70.77
vrednost: (24+10)*17/2 | 289
vrednost: 169*pi | 530.93
vrednost: 289/(169*pi)*100 | 54.4
>>
