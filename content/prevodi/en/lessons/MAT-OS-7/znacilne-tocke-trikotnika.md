---
izvirnik: 11e62d3e2684
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A physiotherapist is looking for the point where she must support a triangular balance board so that it does not tip over to one side or the other. An ambulance service is looking for a place for a helicopter base that is equally far from three hospitals. Both are looking for the “middle” of a triangle.

The first question was studied in the 3rd century BC by Archimedes. For a triangular plate he showed that the balance point is where three special line segments, the medians, intersect. Even before him, Euclid described in his *Elements* how to draw for a triangle a circle through all three vertices and a circle that touches all three sides. So are the physiotherapist and the ambulance service looking for the same point?

## Razlaga

It is tempting to think that a triangle has just one middle and that it does not matter how you look for it: from a vertex you draw a line “straight down” to the opposite side, or you draw one to its midpoint. Look at the picture.

:::risba skica
opis: An acute-angled triangle ABC with a horizontal side AB of length 8. Vertex C is at the top, closer to B. Two line segments run from C to the side AB: the first vertically, perpendicular to AB, labelled v with subscript c; the second to the midpoint M of the side AB, labelled t with subscript c. The segments land at different points. The segments AM and MB each measure 4.
območje: -1; -1,2 .. 9; 6
lik: 0; 0 -> 8; 0 -> 7; 5 | modra zaprto
črta: 7; 5 -> 7; 0 | oranžna
pravikot: 7; 0 | 0; 0 | 7; 5
črta: 7; 5 -> 4; 0 | zelena črtkano
točka: 0; 0 | A | levo
točka: 8; 0 | B | desno
točka: 7; 5 | C | nad
točka: 4; 0 | M | pod
napis: 2; 0 | 4 | pod
napis: 6; 0 | 4 | pod
napis: 7; 2,5 | v_c | desno
napis: 5,5; 2,5 | t_c | levo
:::

Two different line segments run from vertex $C$. One meets the side $AB$ at a right angle, the other reaches its midpoint $M$. They land at different points, so they are not the same line. The first is an **altitude**, the second a **median**. Each kind of line has its own point of intersection, so a triangle has several “middles”. Together with the perpendicular bisectors of the sides and the angle bisectors we get four **special points**.

**Altitudes.** An altitude is a line segment from a vertex that is perpendicular to the opposite side or to its extension. The side $a$ lies opposite vertex $A$, $b$ opposite $B$ and $c$ opposite $C$. We denote the altitude to the side $a$ by $v_a$, to the side $b$ by $v_b$, and to the side $c$ by $v_c$. The lines on which the altitudes lie intersect at one point. This is the **orthocentre** $V$.

**Medians.** A median joins a vertex to the **midpoint** of the opposite side. We denote the median from $A$ by $t_a$, because it goes to the midpoint of the side $a$. All three intersect at the **centroid** $T$; there a triangular plate is in balance.

Here a second wrong idea is hiding: the centroid is not halfway along the median. It divides it in the ratio $2 : 1$, measured from the vertex. If $A_1$ is the midpoint of the side $a$, then

$$|AT| = \frac{2}{3}\, t_a$$

$$|TA_1| = \frac{1}{3}\, t_a$$

**Perpendicular bisectors of the sides.** The perpendicular bisector of a line segment is the line that is perpendicular to the segment and passes through its midpoint. Every point on it is equally far from both endpoints. The perpendicular bisectors of all three sides intersect at the point $O$, which is therefore equally far from all three vertices:

$$|OA| = |OB| = |OC| = R$$

The circle with centre $O$ and radius $R$ passes through all three vertices. This is the **circumscribed circle** of the triangle.

**Angle bisectors.** An angle bisector divides an angle into two equal parts. Every point on it is equally far from both arms. The bisectors of all three interior angles intersect at the point $S$, which is equally far from all three sides. The distance from a point to a side is the length of the perpendicular from the point to the side. The distance from $S$ to the sides is the radius $r$ of the triangle's **inscribed circle**, which touches all three sides. The point where the circle touches a side is the **point of contact**: the foot of the perpendicular from $S$.

:::premisli
You put the point of the compasses at $S$ and open them to vertex $A$. Will the circle be the inscribed one? Predict before you continue.
---
No. The vertex is further from $S$ than the sides are, so such a circle cuts the sides and extends outside the triangle. The radius of the inscribed circle is the distance from $S$ to the point of contact, not to a vertex.
:::

**Where the points lie.** The third wrong idea is that every “middle” is inside the triangle. The medians and the bisectors of the interior angles run from a vertex to the opposite side through the inside of the triangle, so $T$ and $S$ are always inside. Altitudes and perpendicular bisectors of the sides, however, can escape outside.

:::premisli
You drag vertex $C$ so that the angle $\gamma$ becomes obtuse. Predict: does the centre of the circumscribed circle stay inside the triangle? If not, across which side does it slip out?
---
No. The centre $O$ slips across the longest side $c$, which lies opposite the obtuse angle, and leaves the triangle.
:::

| Point | acute-angled | right-angled | obtuse-angled |
|---|---|---|---|
| centroid $T$ | inside | inside | inside |
| centre of the inscribed circle $S$ | inside | inside | inside |
| centre of the circumscribed circle $O$ | inside | midpoint of the hypotenuse | outside |
| orthocentre $V$ | inside | vertex of the right angle | outside |

In a right-angled triangle the sides next to the right angle are called the **two shorter sides** (legs), and the side opposite the right angle is called the **hypotenuse**. Each shorter side is the altitude to the other one, so the altitudes intersect at the vertex of the right angle. The perpendicular bisector of each shorter side is parallel to the other one and also bisects the hypotenuse, so the bisectors intersect at the midpoint of the hypotenuse $c$. That is where $O$ is, so $R = \dfrac{c}{2}$.

**Special triangles.** In an equilateral triangle every altitude is also a median, a perpendicular bisector of a side and an angle bisector, so all four points coincide. In an isosceles triangle this is true for the altitude to the base; all four points lie on its line, which is the axis of symmetry.

In the simulation below (**Special points of a triangle**) switch on all four kinds of lines and drag vertex $C$ so that the triangle becomes obtuse-angled. Watch which two points move outside and which two stay inside.

## Rešeni primeri

### Example 1 (easier)

A physiotherapist has a triangular balance board. The median $t_a$ of the board is $15\,\text{cm}$ long. She must support the board at the centroid $T$. How far is this point from vertex $A$ and how far from the midpoint $A_1$ of the side $a$?

**Podatki:** $t_a = 15\,\text{cm}$, $A_1$ is the midpoint of the side $a$
**Iščemo:** the distances $|AT|$ and $|TA_1|$

:::formula
The centroid divides the median in the ratio $2 : 1$ from the vertex: $|AT| = \dfrac{2}{3}\, t_a$, $|TA_1| = \dfrac{1}{3}\, t_a$
:::

**Rešitev:**

1. We divide the median into $2 + 1 = 3$ equal parts: $15\,\text{cm} : 3 = 5\,\text{cm}$.
2. From the vertex to the centroid there are two parts: $|AT| = 2 \cdot 5\,\text{cm} = 10\,\text{cm}$.
3. From the centroid to the midpoint of the side there is one part: $|TA_1| = 5\,\text{cm}$.
4. We check: $10\,\text{cm} + 5\,\text{cm} = 15\,\text{cm}$ and $10 : 5 = 2 : 1$. ✓
5. Answer: the support must be $10\,\text{cm}$ from vertex $A$ and $5\,\text{cm}$ from the midpoint of the side $a$.

### Example 2 (medium)

Three medical stations stand at the vertices of the triangle $ABC$ with angles $\alpha = 35^\circ$ and $\beta = 25^\circ$. Find out whether the centroid $T$, the centre of the inscribed circle $S$, the centre of the circumscribed circle $O$ and the orthocentre $V$ lie inside or outside the triangle.

**Podatki:** $\alpha = 35^\circ$, $\beta = 25^\circ$
**Iščemo:** the angle $\gamma$, the type of triangle by its angles and the position of the points $T$, $S$, $O$, $V$

:::formula
$\gamma = 180^\circ - \alpha - \beta$; in an obtuse-angled triangle $O$ and $V$ lie outside, while $T$ and $S$ are always inside.
:::

**Rešitev:**

1. We calculate the third angle: $\gamma = 180^\circ - 35^\circ - 25^\circ = 120^\circ$.
2. Since $\gamma = 120^\circ > 90^\circ$, the triangle is **obtuse-angled**.
3. The centroid $T$ and the centre of the inscribed circle $S$ are always inside.
4. The perpendicular bisectors of the sides intersect outside, beyond the longest side $c$, which lies opposite the obtuse angle.
5. The altitudes $v_a$ and $v_b$ fall on the extensions of the sides. The lines of the altitudes intersect outside the triangle, behind vertex $C$.
6. Answer: $\gamma = 120^\circ$, the triangle is obtuse-angled; $T$ and $S$ lie inside, $O$ and $V$ outside. A storehouse equally far from all three stations would stand outside the triangle between them.

### Example 3 (harder)

Three hospitals $A$, $B$ and $C$ lie at the vertices of a triangle with a right angle at $C$. The hospitals $A$ and $B$ are $12\,\text{km}$ apart. A helicopter base is to be equally far from all three hospitals. Where should it stand and how far will it be from each of them? Where is the orthocentre, and how far from $C$ is the centroid?

**Podatki:** $\gamma = 90^\circ$, $c = |AB| = 12\,\text{km}$
**Iščemo:** the position of the base $O$ and the radius $R$, the position of the point $V$, the distance $|CT|$

:::formula
In a right-angled triangle $O$ is at the midpoint of the hypotenuse, $R = \dfrac{c}{2}$; $V$ is at the vertex of the right angle; $|CT| = \dfrac{2}{3}\, t_c$.
:::

**Rešitev:**

1. The point equally far from all three vertices is the centre of the circumscribed circle $O$. In a right-angled triangle it lies at the midpoint of the hypotenuse, which we label $C_1$.
2. Radius: $R = \dfrac{c}{2} = \dfrac{12\,\text{km}}{2} = 6\,\text{km}$. This is how far the base is from $A$, $B$ and also from $C$.
3. The two shorter sides are perpendicular, so each is the altitude to the other; both pass through $C$. The orthocentre is $V = C$.
4. The median $t_c$ joins $C$ to the midpoint $C_1$ of the hypotenuse, which is exactly the point $O$. So $t_c = |CO| = 6\,\text{km}$.
5. The centroid divides the median in the ratio $2 : 1$: $|CT| = \dfrac{2}{3} \cdot 6\,\text{km} = 4\,\text{km}$.
6. Answer: the base should stand at the midpoint of the line segment between the hospitals $A$ and $B$, and it will be $6\,\text{km}$ from each hospital. The orthocentre is at $C$, and the centroid is $4\,\text{km}$ from $C$.

### Example 4: your turn

The centroid of a triangle is $14\,\text{cm}$ from vertex $B$. How long is the median $t_b$ and how far is the centroid from the midpoint $B_1$ of the side $b$?

**Podatki:** $|BT| = 14\,\text{cm}$
**Iščemo:** $t_b$ and $|TB_1|$

:::formula
$|BT| = \dfrac{2}{3}\, t_b$, $|TB_1| = \dfrac{1}{3}\, t_b$
:::

**Rešitev:**

1. From the vertex to the centroid there are two of the three equal parts of the median.
2. One part measures $14\,\text{cm} : 2 = 7\,\text{cm}$.
3. Calculate $|TB_1|$ and $t_b$ yourself, then check:

:::premisli
How long are $|TB_1|$ and $t_b$?
---
$|TB_1|$ is one part, so $7\,\text{cm}$. The median has three parts: $t_b = 3 \cdot 7\,\text{cm} = 21\,\text{cm}$. Check: $14\,\text{cm} + 7\,\text{cm} = 21\,\text{cm}$.
:::

## Pogoste napake

- **Confusing an altitude and a median.** We draw both from a vertex to the opposite side, so they look similar in a sketch. Correct: an altitude is **perpendicular** to the side, a median goes to the **midpoint** of the side. They coincide only when we draw them to the base of an isosceles triangle, and in an equilateral triangle.
- **Confusing the perpendicular bisector of a side and the bisector of an angle.** Both are “bisectors”, so pupils mix them up. Correct: the bisectors of the **sides** give the centre of the **circumscribed** circle (equal distance to the vertices), and the bisectors of the **angles** give the centre of the **inscribed** circle (equal distance to the sides).
- **Wrong radius of the inscribed circle.** The pupil opens the compasses from $S$ to a vertex, because it seems that the circle must “reach” the vertices. Such a circle cuts the sides. Correct: from $S$ draw a perpendicular to a side; the distance to its foot is the radius $r$.
- **The centroid halfway along the median.** Because the median goes to the midpoint of the side, it seems that the centroid is also “in the middle”. Correct: from the vertex to the centroid there are **two thirds** of the median. For $t_a = 9\,\text{cm}$ we have $|AT| = 6\,\text{cm}$, not $4.5\,\text{cm}$.
- **“All special points are inside.”** In an obtuse-angled triangle the pupil looks for $O$ and $V$ on the inside, or leaves out altitudes because they do not land on a side. Correct: extend the side and draw a perpendicular to it from the vertex; $O$ and $V$ are outside the triangle.

## Povzetek

- The lines of the altitudes (perpendiculars from a vertex to the opposite side or its extension) intersect at the orthocentre $V$.
- The medians (from a vertex to the midpoint of the opposite side) intersect at the centroid $T$, which divides them in the ratio $2 : 1$ from the vertex: $|AT| = \dfrac{2}{3}\, t_a$.
- The perpendicular bisectors of the sides intersect at the centre $O$ of the circumscribed circle: $|OA| = |OB| = |OC| = R$.
- The angle bisectors intersect at the centre $S$ of the inscribed circle; the radius $r$ is the distance from $S$ to a side.
- $T$ and $S$ are always inside the triangle; $O$ and $V$ are inside an acute-angled and outside an obtuse-angled triangle.
- In a right-angled triangle $V$ is at the vertex of the right angle and $O$ is at the midpoint of the hypotenuse, so $R = \dfrac{c}{2}$.
- In an equilateral triangle all four points coincide.

## Drugače: Kot zgodba

In front of a health centre there is a triangular park. Four people would each like to put something “in the middle” of it.

The gardener wants the largest possible round flower bed that touches all three paths along the edge. He bisects the angles of the park and gets the point $S$. The sculptor wants to place a triangular stone slab on a single pillar. She joins each corner to the midpoint of the opposite path and gets the centroid $T$. The paramedic wants a station that is equally far from all three corners, where the entrances are. He draws the perpendicular bisectors of the paths and gets the point $O$. The surveyor drops a perpendicular from each corner to the opposite path and gets the point $V$.

Four points, four different places. One day the park is enlarged, the corner $C$ moves away and the angle there becomes obtuse. The gardener and the sculptor stay in the park. But the paramedic's point $O$ and the surveyor's point $V$ are now in the car park outside the park.

## Drugače: Korak za korakom s številkami

A recipe for checking almost all the rules on one triangle:

1. Draw a triangle with sides $a = 6\,\text{cm}$, $b = 8\,\text{cm}$, $c = 10\,\text{cm}$ (the SSS theorem).
2. Measure the largest angle $\gamma$, opposite the longest side. You get $90^\circ$, so the triangle is right-angled.
3. Draw the perpendicular bisector of the side $c$. It cuts it at the midpoint, $5\,\text{cm}$ from $A$ and from $B$.
4. Draw the perpendicular bisector of the side $a$. It meets the bisector of the side $c$ exactly at the midpoint of the hypotenuse. This is $O$.
5. Measure $|OA|$, $|OB|$ and $|OC|$. All three measure $5\,\text{cm}$, so $R = 5\,\text{cm}$, half of the hypotenuse.
6. Draw the median $t_c$ from $C$ to $O$; it measures $5\,\text{cm}$. The centroid is two thirds of the way from the vertex: $\dfrac{2}{3} \cdot 5\,\text{cm} \approx 3.3\,\text{cm}$ from $C$.
7. The orthocentre is at vertex $C$, since the two shorter sides $a$ and $b$ are perpendicular.

## Preveri se

? An ambulance service is looking for a place for a base that is equally far from three hospitals at the vertices of a triangle. Which lines must it draw to find this point?
- altitudes
~ Altitudes give the orthocentre $V$, which in general is not equally far from the vertices.
- medians
~ Medians give the centroid $T$, the balance point, which in general is not equally far from the vertices.
+ perpendicular bisectors of the sides
- angle bisectors
~ Angle bisectors give the centre $S$, which is equally far from the sides, not from the vertices.
> Every point on the perpendicular bisector of a side is equally far from both endpoints of that side. So the intersection $O$ of the perpendicular bisectors is equally far from all three vertices.

? The median $t_b$ measures $18\,\text{cm}$. How many centimetres is the centroid from vertex $B$?
= 12 cm
~ 9 | The centroid is not halfway along the median; from the vertex to the centroid there are two thirds.
~ 6 | This is the distance from the centroid to the midpoint of the side $b$, not to the vertex.
~ 27 | You multiplied the median by $\frac{3}{2}$ instead of $\frac{2}{3}$.
> $|BT| = \dfrac{2}{3} \cdot 18\,\text{cm} = 12\,\text{cm}$.

? A triangle has a right angle at $C$. You move vertex $C$ so that the angle $\gamma$ becomes obtuse. What happens to the orthocentre $V$ as a result?
- It stays at vertex $C$.
~ $V$ lies at a vertex only when there is a right angle, because then the two shorter sides are altitudes. With an obtuse angle this is no longer true.
- It moves inside the triangle.
~ $V$ is inside for an acute-angled triangle, not for an obtuse-angled one.
+ It moves out of the triangle, behind vertex $C$.
> In an obtuse-angled triangle two altitudes fall on the extensions of the sides, so the lines of the altitudes intersect outside, behind the vertex with the obtuse angle.

? Luka tried to construct the inscribed circle of a triangle. (1) He drew the bisectors of the angles $\alpha$ and $\beta$. (2) He labelled their intersection $S$. (3) He put the point of the compasses at $S$ and opened them to vertex $A$. (4) He drew the circle. The picture shows his work. In which step is the mistake?
:::risba skica
opis: Triangle ABC with a horizontal side AB. From A and B run dashed angle bisectors that intersect at the point S inside the triangle. Around S a circle is drawn that passes through vertex A, cuts all three sides and extends outside the triangle in several places.
območje: -1; -2,5 .. 9; 6,5
lik: 0; 0 -> 8; 0 -> 3; 5 | modra zaprto
črta: 0; 0 -> 3,38; 1,91 | črtkano siva
črta: 8; 0 -> 3,38; 1,91 | črtkano siva
krog: 3,38; 1,91 | 3,88 | oranžna
točka: 3,38; 1,91 | S | desno
točka: 0; 0 | A | levo
točka: 8; 0 | B | desno
točka: 3; 5 | C | nad
:::
- in step 1
~ The bisectors of two angles are the right start: their intersection is the centre of the inscribed circle.
- in step 2
~ The intersection of the angle bisectors really is the centre $S$ of the inscribed circle.
+ in step 3
- in step 4
~ He drew the circle correctly with the radius he had set; it was the radius that was already wrong.
> The radius of the inscribed circle is the distance from $S$ to a side: from $S$ draw a perpendicular to a side and open the compasses to its foot. A circle through a vertex cuts the sides, as you can see in the picture.

? Put in order the steps for constructing the circumscribed circle of a triangle.
1. Draw the perpendicular bisectors of two sides of the triangle.
2. Label their intersection $O$.
3. Put the point of the compasses at $O$ and open them to one of the vertices.
4. Draw the circle and check that it passes through all three vertices.
> The perpendicular bisectors of the sides give the point equally far from the vertices. Only once you have $O$ can you set the radius $R$ to a vertex.

:::simboli
A, B, C | vertices of the triangle | | |
a, b, c | sides of the triangle | | cm | in a right-angled triangle $c$ is the hypotenuse
v_a, v_b, v_c | altitudes | | cm | $v_a$ is perpendicular to the side $a$ or its extension
V | orthocentre | | | intersection of the lines of the altitudes
T | centroid | | | intersection of the medians; it divides them in the ratio $2 : 1$
t_a, t_b, t_c | medians | | cm | $t_a$ goes from $A$ to the midpoint of the side $a$
A_1, B_1, C_1 | midpoints of the sides $a$, $b$, $c$ | | |
O | centre of the circumscribed circle | | | intersection of the perpendicular bisectors of the sides
R | radius of the circumscribed circle | | cm | distance from $O$ to each vertex; in a right-angled triangle $R = c : 2$
S | centre of the inscribed circle | | | intersection of the bisectors of the interior angles
r | radius of the inscribed circle | | cm | distance from $S$ to a side
\alpha | interior angle at vertex $A$ | | °
\beta | interior angle at vertex $B$ | | °
\gamma | interior angle at vertex $C$ | \gamma = 180^\circ - \alpha - \beta | °
:::

<<RACUN
vrednost: 15/3 | 5
vrednost: 2*5 | 10
vrednost: 180-35-25 | 120
vrednost: 12/2 | 6
vrednost: 2/3*6 | 4
vrednost: 14/2 | 7
vrednost: 3*7 | 21
vrednost: 2/3*18 | 12
vrednost: 2/3*9 | 6
enako: 6^2+8^2 | 10^2
vrednost: 10/2 | 5
vrednost: 2/3*5 | 3.3
>>
