---
izvirnik: 887c2f13bce3
stanje: preverjeno
demo: trikotnik
avtor: AI
---

## Zakaj se tega učimo

Your phone shows that you are $3\,\text{km}$ from transmitter A and $5\,\text{km}$ from transmitter B. On the map the transmitters are $9\,\text{km}$ apart. Is this possible at all? The straight path from A to B cannot be longer than the path via you, which measures $3 + 5 = 8\,\text{km}$, so one of the measurements is wrong. You and the two transmitters are the vertices of a triangle, and for a triangle there is a rule you cannot break.

Two more questions from engineering. Where should a new transmitter be placed so that it is equally far from three villages? And when are two triangular phone stands from a factory really the same, without measuring all the sides and all the angles? The answers come from the **triangle inequality**, **congruence** and the **special points of a triangle**.

## Razlaga

**1. Notation.** We label the vertices of a triangle $A$, $B$, $C$, the sides $a$, $b$, $c$ and the interior angles $\alpha$, $\beta$, $\gamma$. The side $a$ lies opposite the vertex $A$ and the angle $\alpha$, and similarly for $b$ and $c$. The perimeter is $o = a + b + c$ and the semi-perimeter is $s = \dfrac{a+b+c}{2}$.

**2. Angles in a triangle.** The sum of the interior angles is always $180^\circ$:

$$\alpha + \beta + \gamma = 180^\circ$$

Reason: through the vertex $C$ we draw a line parallel to the side $c$. At $C$ two more angles appear next to the angle $\gamma$. As alternate angles between parallel lines they are equal to the angles $\alpha$ and $\beta$. All three together form a straight angle $180^\circ$.

The **exterior angle** at a vertex is adjacent to the interior angle on a straight line, for example $\gamma' = 180^\circ - \gamma$. We have: **an exterior angle is equal to the sum of the two opposite interior angles** (the angles at the other two vertices), so $\gamma' = \alpha + \beta$. Reason: $\gamma'$ and $\alpha + \beta$ are both equal to $180^\circ - \gamma$.

**3. Sides and angles.** The larger angle lies opposite the longer side: $a > b \Leftrightarrow \alpha > \beta$. In an isosceles triangle the base angles are equal, in an equilateral triangle every angle is $60^\circ$.

In a right-angled triangle, $a$, $b$ are the two shorter sides (legs) and $c$ is the hypotenuse (opposite the right angle), and Pythagoras' theorem $a^2 + b^2 = c^2$ and Thales' theorem hold: the angle in a semicircle is a right angle, and conversely, the vertex of the right angle lies on the circle that has the hypotenuse as its diameter.

**4. The triangle inequality.** A triangle with sides $a$, $b$, $c$ exists exactly when each side is shorter than the sum of the other two:

$$a < b + c, \qquad b < a + c, \qquad c < a + b$$

If we know two sides $a$ and $b$, then for the third we have $|a - b| < c < a + b$. Reason: the shortest path between two points is a straight line segment, so the side $c$ is shorter than the path via the third vertex. If $c = a + b$, all three points lie on the same line and there is no triangle. For the transmitters in the introduction $9 > 3 + 5$, so the measurements cannot all be correct at once.

**5. Congruence.** For line segments congruence is simple: two segments are congruent if they are equally long, and two angles if they are the same size. A triangle, however, has six pieces of data, three sides and three angles. Two triangles are **congruent** ($\triangle ABC \cong \triangle A_1B_1C_1$) if they agree in all sides and all angles, so that one can be made to cover the other by a translation, a rotation and perhaps a reflection. For a proof we do not need to check all six pieces of data. One of these theorems is enough:

| Theorem | Agreement in |
|---|---|
| SSS | all three sides |
| SAS | two sides and the angle between them |
| ASA | a side and both angles next to it |
| SSA | two sides and the angle opposite the **longer** of them |

In SSA the angle opposite the shorter side is not enough.

When matching, we must watch which vertices correspond to each other. We write congruence so that corresponding vertices stand in the same place: $\triangle ABC \cong \triangle FDE$ means $A \leftrightarrow F$, $B \leftrightarrow D$, $C \leftrightarrow E$.

:::premisli
Two triangles have all three angles equal: $50^\circ$, $60^\circ$ and $70^\circ$. Predict: are they therefore congruent?
---
Not necessarily. Three angles say nothing about size: a picture of a triangle on a phone screen that you enlarge with two fingers has the same angles but longer sides. That is why there is no “AAA” among the theorems; every theorem contains at least one side.
:::

**6. Special points of a triangle.** You already know the perpendicular bisector of a line segment: all its points are equally far from both endpoints. What is new is that all three perpendicular bisectors of the sides of a triangle pass through one point. The angle bisectors (lines that halve an angle), the medians and the altitudes also have a common point.

The perpendicular bisector of a side and the altitude are both perpendicular to the side, but the bisector goes through the midpoint of the side and the altitude through the opposite vertex. The median and the altitude both start from a vertex, but the median goes to the midpoint of the opposite side, while the altitude meets it at a right angle.

- perpendicular bisectors of the sides: their intersection is the centre $O$ of the circumscribed circle, equally far from all three vertices; the distance is the radius $R$;
- angle bisectors: the centre $I$ of the inscribed circle, equally far from all three sides; the distance is the radius $r$;
- medians (vertex to the midpoint of the opposite side): the centroid $T$, which divides each median in the ratio $2:1$ from the vertex;
- the lines containing the altitudes (perpendiculars from a vertex to the line containing the opposite side): the orthocentre $V$.

It is not obvious that three lines of the same kind always meet at one point (the proof for the perpendicular bisectors is in “More precisely”). In the simulation “Special points of a triangle” below, drag one vertex until its angle becomes obtuse, and watch which points leave the triangle.

:::premisli
In the simulation you drag the vertex $C$ from an acute angle towards an obtuse one. Predict: where is the centre of the circumscribed circle at the very moment when the angle at $C$ is a right angle?
---
At the midpoint of the hypotenuse. By Thales' theorem the vertex of the right angle lies on the circle that has the hypotenuse as its diameter, and that is the circumscribed circle. The hypotenuse is the diameter, its midpoint is the centre.
:::

The position changes with the shape of the triangle:

- The centroid $T$ and the centre $I$ are always inside the triangle.
- In an acute triangle $O$ and $V$ are inside, in a right-angled triangle $O$ is at the midpoint of the hypotenuse and $V$ at the vertex of the right angle, and in an obtuse triangle both are outside.

**7. Area and the inscribed circle.** The area of a triangle is $S = \dfrac{a \cdot v_a}{2}$. The centre $I$ of the inscribed circle is at a distance $r$ from all the sides, so when we join $I$ to the vertices, the triangle splits into three smaller triangles with heights $r$ and bases $a$, $b$, $c$:

$$S = \frac{a r}{2} + \frac{b r}{2} + \frac{c r}{2} = r \cdot s$$

Hence $r = \dfrac{S}{s}$.

**8. Polygons.** A shape bounded by a closed broken line of $n$ line segments ($n \ge 3$) that does not cross itself is an **$n$-gon**. It has $n$ vertices, $n$ sides and $n$ interior angles $\alpha_1, \alpha_2, \ldots, \alpha_n$. A line segment between two non-adjacent vertices is a **diagonal**. We consider convex polygons: every interior angle is less than $180^\circ$.

*Sum of the interior angles.* From one vertex we draw all the diagonals. They cut the $n$-gon into $n - 2$ triangles; a pentagon, for example, into three:

:::risba skica
opis: A regular pentagon ABCDE. From vertex A run the diagonals AC and AD, which divide it into three triangles labelled 1, 2 and 3.
območje: -2,5; -2,2 .. 2,5; 2,5
enota: 50
lik: -1,18; -1,62 -> 1,18; -1,62 -> 1,9; 0,62 -> 0; 2 -> -1,9; 0,62 | modra
črta: -1,18; -1,62 -> 1,9; 0,62 | oranžna črtkano
črta: -1,18; -1,62 -> 0; 2 | oranžna črtkano
točka: -1,18; -1,62 | A | pod levo
točka: 1,18; -1,62 | B | pod desno
točka: 1,9; 0,62 | C | desno
točka: 0; 2 | D | nad
točka: -1,9; 0,62 | E | levo
napis: 0,63; -0,87 | 1 | sredina | oranžna debelo
napis: 0,24; 0,33 | 2 | sredina | oranžna debelo
napis: -1,03; 0,33 | 3 | sredina | oranžna debelo
:::

The angles of these triangles together make up exactly the interior angles of the polygon, so

$$\alpha_1 + \alpha_2 + \ldots + \alpha_n = (n - 2) \cdot 180^\circ$$

A quadrilateral has the sum $360^\circ$, a pentagon $3 \cdot 180^\circ = 540^\circ$, a hexagon $720^\circ$.

*Exterior angles.* At each vertex the interior and exterior angles add up to a straight angle, so all $n$ pairs together measure $n \cdot 180^\circ$. We subtract the sum of the interior angles: $n \cdot 180^\circ - (n - 2) \cdot 180^\circ = 360^\circ$. **The sum of the exterior angles is always $360^\circ$**, regardless of $n$: when you walk round a polygon, you turn through one full turn.

*Diagonals.* From each vertex run $n - 3$ diagonals (not to itself and not to either neighbour). For $n$ vertices this is $n(n - 3)$, but we have counted each diagonal twice, once from each endpoint:

$$d_n = \frac{n(n - 3)}{2}$$

A pentagon has $5$ diagonals, a hexagon $\dfrac{6 \cdot 3}{2} = 9$.

*A regular polygon* has all sides equally long and all interior angles equal. The regular triangle is the equilateral triangle, the regular quadrilateral is the square. Because the angles are equal, the interior angle measures $\varphi = \dfrac{(n - 2) \cdot 180^\circ}{n}$ and the exterior angle $\varphi' = \dfrac{360^\circ}{n}$. In a regular hexagon $\varphi' = 60^\circ$ and $\varphi = 120^\circ$.

## Rešeni primeri

### Example 1 (easier)

In triangle $ABC$ the angle $\alpha = 48^\circ$ and the angle $\beta = 75^\circ$. Calculate the angle $\gamma$ and the exterior angle at the vertex $C$.

**Podatki:** $\alpha = 48^\circ$, $\beta = 75^\circ$
**Iščemo:** interior angle $\gamma$ and exterior angle $\gamma'$ at $C$

:::formula
$\alpha + \beta + \gamma = 180^\circ$, exterior angle $\gamma' = 180^\circ - \gamma = \alpha + \beta$
:::

**Rešitev:**

1. Interior angle: $\gamma = 180^\circ - 48^\circ - 75^\circ = 57^\circ$.
2. Exterior angle: $\gamma' = 180^\circ - 57^\circ = 123^\circ$.
3. We check with the other expression: $\alpha + \beta = 48^\circ + 75^\circ = 123^\circ$, which agrees.
4. Answer: $\gamma = 57^\circ$, the exterior angle at $C$ is $123^\circ$.

### Example 2 (medium)

Two triangular sides of phone stands were made in different factories. Triangle $ABC$ has sides $a = 5\,\text{cm}$ and $b = 7\,\text{cm}$ and the angle $\gamma = 50^\circ$ between them. Triangle $DEF$ has sides $d = 7\,\text{cm}$ and $f = 5\,\text{cm}$ and the angle $\varepsilon = 50^\circ$ between them. In triangle $ABC$ we have $\beta \approx 85^\circ$ (rounded to a degree). Are the triangles congruent? If so, write down which vertices correspond, and calculate the angles $\delta$, $\varphi$ and $\alpha$.

**Podatki:** $ABC$: $a = 5\,\text{cm}$, $b = 7\,\text{cm}$, $\gamma = 50^\circ$, $\beta \approx 85^\circ$; $DEF$: $d = 7\,\text{cm}$, $f = 5\,\text{cm}$, $\varepsilon = 50^\circ$
**Iščemo:** whether $\triangle ABC \cong \triangle DEF$, the corresponding vertices, the angles $\delta$, $\varphi$, $\alpha$

:::formula
SAS theorem: two triangles are congruent if they agree in two sides and the angle between them. Angle sum: $\alpha + \beta + \gamma = 180^\circ$.
:::

**Rešitev:**

1. The angle $\gamma$ lies between the sides $a$ and $b$ (these are the sides that meet at $C$). The angle $\varepsilon$ lies between the sides $d$ and $f$ (they meet at $E$).
2. The sides agree: $a = 5\,\text{cm} = f$ and $b = 7\,\text{cm} = d$, and the angles between them are equal: $\gamma = 50^\circ = \varepsilon$. By the SAS theorem the triangles are congruent.
3. Matching the vertices: $A \leftrightarrow F$ (opposite both is the side $5\,\text{cm}$), $B \leftrightarrow D$ (opposite both is $7\,\text{cm}$), $C \leftrightarrow E$. We write $\triangle ABC \cong \triangle FDE$.
4. Corresponding angles are equal: $\delta = \beta \approx 85^\circ$.
5. In triangle $ABC$: $\alpha \approx 180^\circ - 50^\circ - 85^\circ = 45^\circ$, so $\varphi = \alpha \approx 45^\circ$. This makes sense: the smaller angle lies opposite the shorter side $a$.
6. Answer: the triangles (and hence the sides of the stands) are congruent by the SAS theorem, $\delta \approx 85^\circ$, $\varphi \approx 45^\circ$, $\alpha \approx 45^\circ$.

### Example 3 (harder)

The side face of a tablet stand is a right-angled triangle with shorter sides $a = 6\,\text{cm}$ and $b = 8\,\text{cm}$. Calculate the hypotenuse $c$, the radius $R$ of the circumscribed circle, the radius $r$ of the inscribed circle and the distance of the centroid $T$ from the vertex $C$ with the right angle.

**Podatki:** right-angled triangle, $a = 6\,\text{cm}$, $b = 8\,\text{cm}$, right angle at $C$
**Iščemo:** hypotenuse $c$, radii $R$ and $r$, distance $|TC|$

:::formula
$c^2 = a^2 + b^2$, $\;R = \dfrac{c}{2}$ (Thales' theorem), $\;S = \dfrac{a b}{2}$, $\;S = r \cdot s$, $\;|TC| = \dfrac{2}{3}\, t_c$
:::

**Rešitev:**

1. Hypotenuse: $c = \sqrt{6^2 + 8^2} = \sqrt{100} = 10\,\text{cm}$.
2. By Thales' theorem $C$ lies on the circle with diameter $AB$, so the centre $O$ of the circumscribed circle is at the midpoint of the hypotenuse: $R = \dfrac{c}{2} = 5\,\text{cm}$.
3. Area: $S = \dfrac{6 \cdot 8}{2} = 24\,\text{cm}^2$, semi-perimeter $s = \dfrac{6 + 8 + 10}{2} = 12\,\text{cm}$.
4. Radius of the inscribed circle: $r = \dfrac{S}{s} = \dfrac{24}{12} = 2\,\text{cm}$.
5. The median $t_c$ from the vertex $C$ goes to the midpoint of the hypotenuse, that is, to the centre $O$, so $t_c = R = 5\,\text{cm}$.
6. The centroid divides the median in the ratio $2:1$ from the vertex: $|TC| = \dfrac{2}{3} \cdot 5\,\text{cm} = \dfrac{10}{3}\,\text{cm} \approx 3.33\,\text{cm}$.
7. Answer: $c = 10\,\text{cm}$, $R = 5\,\text{cm}$, $r = 2\,\text{cm}$, $|TC| = \dfrac{10}{3}\,\text{cm} \approx 3.33\,\text{cm}$.

### Example 4: your turn

A phone is $4\,\text{km}$ from transmitter A and $7\,\text{km}$ from transmitter B. The phone and the transmitters do not lie on the same line. Between which two limits is the distance $c$ between the transmitters?

**Podatki:** $a = 4\,\text{km}$, $b = 7\,\text{km}$, the points are not on the same line
**Iščemo:** limits for the distance $c$

:::formula
$|a - b| < c < a + b$
:::

**Rešitev:**

1. The phone and the transmitters are the vertices of a triangle, so the triangle inequality applies.
2. The lower limit is the difference of the known sides, the upper limit is their sum.
3. Calculate both limits and write the answer.

:::premisli
What are the limits?
---
$7 - 4 = 3$ and $7 + 4 = 11$, so $3\,\text{km} < c < 11\,\text{km}$. A distance of $9\,\text{km}$ is therefore possible, but $12\,\text{km}$ is not.
:::

### Example 5: a window in the shape of a regular polygon

A window in a tower has the shape of a regular polygon. A carpenter has measured that each of its interior angles is $140^\circ$. How many vertices and how many diagonals does the window have? What is the sum of its interior angles?

**Podatki:** regular polygon, interior angle $\varphi = 140^\circ$
**Iščemo:** number of vertices $n$, number of diagonals $d_n$, sum of the interior angles

:::formula
Exterior angle $\varphi' = 180^\circ - \varphi = \dfrac{360^\circ}{n}$; $\;d_n = \dfrac{n(n - 3)}{2}$; the sum of the interior angles is $(n - 2) \cdot 180^\circ$.
:::

**Rešitev:**

1. The exterior angle and the interior angle add up to a straight angle: $\varphi' = 180^\circ - 140^\circ = 40^\circ$.
2. All the exterior angles are equal and together measure $360^\circ$, so $n = \dfrac{360^\circ}{40^\circ} = 9$. The window is a nonagon.
3. Diagonals: $d_9 = \dfrac{9 \cdot 6}{2} = 27$.
4. Sum of the interior angles: $(9 - 2) \cdot 180^\circ = 7 \cdot 180^\circ = 1260^\circ$.
5. Check: nine angles of $140^\circ$ give $9 \cdot 140^\circ = 1260^\circ$, which agrees.
6. Answer: the window is a regular nonagon with $27$ diagonals, and the sum of the interior angles is $1260^\circ$.

## Pogoste napake

- **An angle that is not between the sides in SAS.** Two triangles agree in two sides and some angle, so “they are congruent”. Reason for the mistake: an angle opposite one of the sides does not determine the triangle uniquely. Correct: in SAS the angle must be exactly between the known sides. If the angle lies opposite one of them, use SSA and check that it lies opposite the **longer** of the two sides.
- **Checking the inequality for only one side.** For the triple $4$, $5$, $10$ someone checks only $5 < 4 + 10$ and concludes that the triangle exists. Reason: the triangle inequality must hold for all three sides at the same time. Correct: compare the **longest** side with the sum of the other two. If this sum is greater, all the conditions are met. Equality is not enough: for $3$, $4$, $7$ we have $3 + 4 = 7$, and the points lie on a line.
- **Mixing up the special lines.** The altitude is perpendicular to the opposite side, while the median goes to its midpoint. Reason: we draw both from a vertex and they are often similar. Correct: for the median think “midpoint”, for the altitude “right angle”. They coincide only in an isosceles triangle, for the base. The two kinds of bisector are mixed up in a similar way: a point equally far from the three **vertices** is on the perpendicular bisectors of the sides, a point equally far from the three **sides** is on the angle bisectors.
- **The centroid divides the median in the ratio $1:1$ or is closer to the vertex.** Reason: from the word “midpoint” we carry over the impression that the centroid is “halfway”, or we read the ratio $2:1$ from the side. Correct: from the vertex to $T$ is two thirds of the median, from $T$ to the midpoint of the side is one third.
- **The orthocentre is always inside the triangle.** Reason: this is so for acute triangles, which we draw most often. Correct: in an obtuse triangle the lines containing the altitudes meet outside the triangle, and in a right-angled triangle $V$ is at the vertex of the right angle.

## Povzetek

**Sum of the interior angles:**

$$\alpha + \beta + \gamma = 180^\circ$$

- An **exterior angle** is equal to the sum of the two opposite interior angles.

**Triangle inequality** (for all three sides):

$$|a - b| < c < a + b$$

- **Congruence**: SSS, SAS, ASA, SSA (angle opposite the longer side).

- The **perpendicular bisectors of the sides** meet at the centre of the circumscribed circle.
- The **angle bisectors** meet at the centre of the inscribed circle.
- The **medians** meet at the centroid, which divides each median in the ratio $2:1$ from the vertex.
- The **altitudes** meet at the orthocentre.
- **Inscribed circle**: $r = \dfrac{S}{s}$.
- In a right-angled triangle $R = \dfrac{c}{2}$.

**Pythagoras' theorem** (right-angled triangle):

$$a^2 + b^2 = c^2$$

**$n$-gon:**

- The sum of the interior angles is $(n - 2) \cdot 180^\circ$, the sum of the exterior angles $360^\circ$.
- The number of diagonals is $\dfrac{n(n - 3)}{2}$.
- A regular $n$-gon has the exterior angle $\dfrac{360^\circ}{n}$.

## Ponovitev

**Formule**
- $\alpha + \beta + \gamma = 180^\circ$ (learn by heart)
- $|a - b| < c < a + b$ (learn by heart)
- $r = \dfrac{S}{s}$, $s$ is the semi-perimeter (formula sheet)
- right-angled triangle: $a^2 + b^2 = c^2$, $R = \dfrac{c}{2}$ (learn by heart)
- $n$-gon: angle sum $(n - 2) \cdot 180^\circ$, number of diagonals $\frac{n(n - 3)}{2}$ (learn by heart)

**Postopek**
1. Check whether the triangle exists: the longest side against the sum of the other two.
2. Calculate a missing angle from the angle sum $180^\circ$.
3. For congruence choose SSS, SAS, ASA or SSA.
4. Circumscribed circle: perpendicular bisectors of the sides; inscribed: angle bisectors.
5. The centroid divides the median $2:1$ from the vertex.

**Pazi na**
- In SAS the angle is between the known sides; otherwise SSA, the angle opposite the longer one.
- Check the triangle inequality for the longest side; equality is not enough.
- The altitude is perpendicular to the side, the median goes to its midpoint.

## Za maturo

### Task 1: short question, 3 marks, Paper 1 (no calculator)

The exterior angle at the vertex $C$ of the triangle $ABC$ measures $126^\circ$. The interior angle $\alpha$ is $18^\circ$ larger than the interior angle $\beta$. Calculate all three interior angles of the triangle and explain which side of the triangle is the longest.

**Rešitev:**

1. The interior angle at $C$ and the exterior angle add up to a straight angle: $\gamma = 180^\circ - 126^\circ = 54^\circ$.
2. An exterior angle is equal to the sum of the two opposite interior angles: $\alpha + \beta = 126^\circ$. Since $\alpha - \beta = 18^\circ$, it follows that $2\alpha = 126^\circ + 18^\circ = 144^\circ$, so $\alpha = 72^\circ$ and $\beta = 126^\circ - 72^\circ = 54^\circ$.
3. We check: $72^\circ + 54^\circ + 54^\circ = 180^\circ$.
4. The longest side lies opposite the largest angle. The largest angle is $\alpha = 72^\circ$, so the longest side is $a$. Since $\beta = \gamma$, we have $b = c$: the triangle is isosceles with base $a$.
5. Answer: $\alpha = 72^\circ$, $\beta = 54^\circ$, $\gamma = 54^\circ$; the longest side is $a$, because it lies opposite the largest angle.

**Točkovanje:** 1 mark for $\gamma = 54^\circ$ and the relation $\alpha + \beta = 126^\circ$, 1 mark for $\alpha = 72^\circ$ and $\beta = 54^\circ$, 1 mark for the longest side $a$ with an explanation (the longer side lies opposite the larger angle).

### Task 2: shorter structured question, 8 marks, Paper 2 (with a calculator)

The isosceles triangle $ABC$ has base $c = |AB| = 10\,\text{cm}$ and equal sides $a = b = 7\,\text{cm}$. The point $D$ is the midpoint of the base $AB$.

a) Calculate the height $v_c$ and the area of the triangle. Round the results to the nearest hundredth. (2 marks)
b) Explain whether the angle $\gamma$ at the apex $C$ is acute, right or obtuse, and find out whether the centre $O$ of the circumscribed circle lies inside the triangle. (2 marks)
c) Calculate the radius $r$ of the inscribed circle. Round the result to the nearest hundredth of a centimetre. (2 marks)
d) Calculate the distance of the centroid $T$ from the apex $C$. Round the result to the nearest hundredth of a centimetre. (2 marks)

**Rešitev:**

1. a) In an isosceles triangle the altitude from the apex $C$ meets the base at its midpoint $D$. The triangle $ADC$ is right-angled with the right angle at $D$, hypotenuse $b = 7\,\text{cm}$ and shorter side $|AD| = 5\,\text{cm}$.
2. a) $v_c = |DC| = \sqrt{7^2 - 5^2}\,\text{cm} = \sqrt{24}\,\text{cm} \approx 4.899\,\text{cm} \approx 4.90\,\text{cm}$.
3. a) $S = \dfrac{c \cdot v_c}{2} = \dfrac{10 \cdot \sqrt{24}}{2}\,\text{cm}^2 = 5\sqrt{24}\,\text{cm}^2 \approx 24.495\,\text{cm}^2 \approx 24.49\,\text{cm}^2$.
4. b) In the right-angled triangle $ADC$ we have $|AD| = 5\,\text{cm} > |DC| \approx 4.90\,\text{cm}$. The larger angle lies opposite the longer side, so $\angle ACD > \angle CAD$. The two angles together measure $90^\circ$, so $\angle ACD > 45^\circ$.
5. b) The triangles $ADC$ and $BDC$ are congruent (SSS), so the altitude bisects the angle at the apex and $\gamma = 2 \cdot \angle ACD > 90^\circ$: the angle $\gamma$ is obtuse. (The same follows from Thales' theorem: $C$ lies inside the circle with diameter $AB$, because $|DC| < 5\,\text{cm}$.)
6. b) The triangle is obtuse, so the centre $O$ of the circumscribed circle lies outside the triangle (beyond the base $AB$).
7. c) Semi-perimeter: $s = \dfrac{10 + 7 + 7}{2}\,\text{cm} = 12\,\text{cm}$.
8. c) $r = \dfrac{S}{s} = \dfrac{5\sqrt{24}}{12}\,\text{cm} \approx 2.041\,\text{cm} \approx 2.04\,\text{cm}$.
9. d) The median $t_c$ goes from $C$ to the midpoint $D$, so it coincides with the altitude: $t_c = v_c = \sqrt{24}\,\text{cm}$.
10. d) The centroid divides the median in the ratio $2:1$ from the vertex: $|TC| = \dfrac{2}{3}\sqrt{24}\,\text{cm} \approx 3.266\,\text{cm} \approx 3.27\,\text{cm}$.
11. Answer: a) $v_c \approx 4.90\,\text{cm}$, $S \approx 24.49\,\text{cm}^2$; b) the angle $\gamma$ is obtuse, $O$ lies outside the triangle; c) $r \approx 2.04\,\text{cm}$; d) $|TC| \approx 3.27\,\text{cm}$.

**Točkovanje:** a) 1 mark for $v_c \approx 4.90\,\text{cm}$ and 1 mark for $S \approx 24.49\,\text{cm}^2$; b) 1 mark for explaining that $\gamma$ is obtuse (comparison $|AD| > |DC|$, Thales' theorem or equivalent), 1 mark for the conclusion that $O$ lies outside the triangle; c) 1 mark for $s = 12\,\text{cm}$, 1 mark for $r \approx 2.04\,\text{cm}$; d) 1 mark for $t_c = v_c$, 1 mark for $|TC| \approx 3.27\,\text{cm}$.

### Oral question 1

:::premisli
Prove that the sum of the interior angles of a triangle is $180^\circ$, and derive the size of an exterior angle of a triangle.
---
Through the vertex $C$ we draw a line parallel to the side $AB$. Next to the angle $\gamma$, two more angles appear at $C$, which as alternate angles between parallel lines are equal to the angles $\alpha$ and $\beta$. These three angles together form a straight angle, so $\alpha + \beta + \gamma = 180^\circ$. The exterior angle at $C$ and the interior angle add up to a straight angle, $\gamma' = 180^\circ - \gamma$. From the angle sum it follows that $\gamma' = \alpha + \beta$, so an exterior angle is equal to the sum of the two opposite interior angles.
:::

### Oral question 2

:::premisli
List the theorems on the congruence of triangles and explain what condition applies in the SSA theorem.
---
Two triangles are congruent if they agree in all three sides (SSS) or in two sides and the angle between them (SAS). They are also congruent if they agree in a side and both angles next to it (ASA) or in two sides and the angle opposite the longer of them (SSA). In the SSA theorem the angle must lie opposite the longer side. If it lies opposite the shorter one, the circle centred at the endpoint of the longer side that is not the vertex of the angle, with the shorter side as its radius, can cross the other arm of the angle at two points, so the same data give two non-congruent triangles.
:::

### Oral question 3

:::premisli
Explain why the perpendicular bisectors of all three sides of a triangle meet at one point, and say what this point is.
---
The points of the perpendicular bisector of a line segment are exactly those that are equally far from its endpoints. The intersection $O$ of the perpendicular bisectors of the sides $AB$ and $BC$ therefore satisfies $|OA| = |OB|$ and $|OB| = |OC|$. It follows that $|OA| = |OC|$, so $O$ also lies on the perpendicular bisector of the side $AC$. The point $O$ is equally far from all three vertices, so it is the centre of the circle circumscribed about the triangle. In an acute triangle it lies inside the triangle, in a right-angled triangle at the midpoint of the hypotenuse, in an obtuse triangle outside.
:::

## Drugače: Na sliki

In the simulation “Triangle: sides and angles” below, drag the vertex $C$ towards the line segment $AB$. The angle $\gamma$ grows towards $180^\circ$, the angles $\alpha$ and $\beta$ fall towards $0^\circ$, and the sum shows $180^\circ$ all the time. At the same time you see the triangle inequality: when $C$ is almost on the segment, $a + b$ is only slightly greater than $c$.

In the simulation “Special points of a triangle” change the shape of the triangle and compare with the list ($O$ is the centre of the circumscribed circle, $V$ the orthocentre):

- acute: $O$ and $V$ are inside;
- right-angled: $O$ is at the midpoint of the hypotenuse, $V$ at the vertex of the right angle;
- obtuse: $O$ and $V$ are outside.

## Drugače: Iz vsakdanjega življenja

**Centroid.** You can balance a cardboard triangle on the tip of a pencil exactly at the centroid. You find it by folding the triangle to get the midpoints of the sides and drawing the medians.

**Centre of the circumscribed circle.** A transmitter for three villages that should be equally far from all of them is placed at the intersection of the perpendicular bisectors of two of the lines joining the villages. If the triangle of the villages is obtuse, this place is outside the triangle.

**Centre of the inscribed circle.** In a triangular plaza between three roads, this is the place that is equally far from all three edges. The largest round fountain you can put in the plaza has the radius $r$.

**Rigidity.** A bicycle frame and a roof truss are made of triangles: by the SSS theorem three rods determine a single shape, whereas a quadrilateral made of rods deforms.

## Drugače: Bolj natančno

**Why do the perpendicular bisectors of the sides meet at one point?** The points of the perpendicular bisector of the line segment $AB$ are exactly those that are equally far from $A$ and $B$. The intersection of the perpendicular bisectors of the sides $AB$ and $BC$ is therefore a point $O$ with $|OA| = |OB|$ and $|OB| = |OC|$, and so also $|OA| = |OC|$. The point $O$ therefore also lies on the perpendicular bisector of the side $AC$. We prove it in the same way for the angle bisectors: a point inside an angle lies on the bisector exactly when it is equally far from both arms.

## Preveri se

? Which triple of lengths (in $\text{cm}$) can be the sides of a triangle?
- $4$, $5$, $10$
~ You checked only $4 + 10 > 5$. The longest side $10$ is longer than $4 + 5 = 9$.
- $3$, $4$, $7$
~ Here $3 + 4 = 7$: the points lie on the same line. The sum must be strictly greater.
+ $5$, $6$, $10$
> The longest side is $10$, the sum of the other two is $11 > 10$, so the triangle exists.

? A median of a triangle is $8\,\text{cm}$ long. How far from the vertex is the centroid? Enter it in $\text{cm}$, rounded to one decimal place.
= 5.3 cm | 0.05
~ 4 | The centroid is not halfway along the median; the ratio is $2:1$, not $1:1$.
~ 2.7 | This is one third, the distance from the centroid to the midpoint of the side. The ratio $2:1$ is counted from the vertex.
> From the vertex to the centroid is two thirds of the median: $\dfrac{2}{3} \cdot 8 \approx 5.3\,\text{cm}$.

? Why are two sides and the angle opposite the **shorter** of them not enough for congruence?
- Because three pieces of data are never enough.
~ Three pieces of data are enough if they are the right ones: SSS, SAS, ASA.
+ Because we can draw two different triangles with the same data.
- Because the angle sum would be greater than $180^\circ$.
~ The angle sum in every triangle you draw is $180^\circ$; the problem is that the triangle is not uniquely determined.
> A circle with the shorter side as its radius can cross the arm of the angle at two points, so we get two non-congruent triangles. For the angle opposite the longer side there is only one intersection (SSA).

? The orthocentre of a triangle lies outside the triangle. What kind of triangle is it?
- acute
~ In an acute triangle the orthocentre is always inside.
- right-angled
~ In a right-angled triangle the orthocentre is at the vertex of the right angle, so it is on the triangle.
+ obtuse
> Only in an obtuse triangle do the lines containing the altitudes meet outside the triangle.

? We want to place a wireless router so that it is equally far from three computers in an office. Where is this place?
- at the centroid of the triangle with vertices at the computers
~ The centroid is the intersection of the medians; in general it is not equally far from the vertices.
- at the intersection of the angle bisectors
~ This point is equally far from the three **sides**, not from the three vertices.
+ at the intersection of the perpendicular bisectors of the sides
> The points of the perpendicular bisector of a side are equally far from its endpoints, so the intersection of the bisectors (the centre of the circumscribed circle) is equally far from all three computers.

? (no calculator) How many diagonals does an octagon have?
= 20 | 0
~ 40 | This is $8 \cdot 5$: you counted each diagonal twice, once from each endpoint. Divide by $2$ as well.
~ 28 | These are all the line segments between the vertices, $\frac{8 \cdot 7}{2}$. They include the $8$ sides, which are not diagonals.
~ 5 | This is how many diagonals run from one vertex ($8 - 3$). But there are $8$ vertices.
> From each vertex run $8 - 3 = 5$ diagonals, so in total there are $d_8 = \dfrac{8 \cdot 5}{2} = 20$.

:::simboli
\alpha, \beta, \gamma | interior angles of a triangle | | |
\gamma' | exterior angle at vertex C | \gamma' = 180^\circ - \gamma = \alpha + \beta | |
a, b, c | sides of a triangle | | | in a right-angled triangle $c$ is the hypotenuse
S | area of a triangle | S = r \cdot s | |
r | radius of the inscribed circle | r = \frac{S}{s} | |
s | semi-perimeter | s = \frac{a + b + c}{2} | |
R | radius of the circumscribed circle | | | in a right-angled triangle $R = \frac{c}{2}$
O | centre of the circumscribed circle | | | intersection of the perpendicular bisectors of the sides
I | centre of the inscribed circle | | | intersection of the angle bisectors
V | orthocentre | | | intersection of the lines containing the altitudes
T | centroid | | | divides the median in the ratio $2:1$ from the vertex
C | vertex of a triangle | | | in Example 3 the vertex with the right angle
t_c | median from vertex C | | |
v_c | altitude to side c | S = \frac{c \cdot v_c}{2} | |
n | number of vertices (and sides) of a polygon | | |
\alpha_1, \alpha_2, \alpha_n | interior angles of an $n$-gon | | | sum $(n - 2) \cdot 180^\circ$
d_n | number of diagonals of an $n$-gon | d_n = \frac{n(n - 3)}{2} | |
\varphi | interior angle of a regular $n$-gon | \varphi = \frac{(n - 2) \cdot 180^\circ}{n} | | in Example 2 the angle at vertex $F$ of triangle $DEF$
\varphi' | exterior angle of a regular $n$-gon | \varphi' = \frac{360^\circ}{n} | |
:::

<<RACUN
vrednost: 180-126 | 54
vrednost: (126+18)/2 | 72
vrednost: (126-18)/2 | 54
vrednost: 72+54+54 | 180
vrednost: sqrt(7^2-5^2) | 4.90
vrednost: 10*sqrt(24)/2 | 24.49
vrednost: (10+7+7)/2 | 12
vrednost: 5*sqrt(24)/12 | 2.04
vrednost: 2*sqrt(24)/3 | 3.27
vrednost: 180-140 | 40
vrednost: 360/40 | 9
vrednost: 9*(9-3)/2 | 27
vrednost: (9-2)*180 | 1260
vrednost: 9*140 | 1260
vrednost: 8*(8-3)/2 | 20
vrednost: 6*(6-3)/2 | 9
vrednost: (6-2)*180/6 | 120
>>
