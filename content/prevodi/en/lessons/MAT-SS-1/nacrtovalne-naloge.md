---
izvirnik: 71d5e0aea844
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nika is planning a hike. On a map with a scale of $1 : 100\,000$ (1 cm on the map is 1 km in reality) there are a village $A$ and a viewpoint $B$, 6 km apart. A straight forest path leads from the village and makes an angle of $30^\circ$ with the line joining $AB$. The hut $C$ stands by the path. A signpost at $B$ says that the hut is 4 km away as the crow flies, but the hut is not on the map.

“I have three pieces of data, so the hut can only be in one place,” says Nika to herself. She draws $AB = 6\,\mathrm{cm}$, an angle of $30^\circ$ at $A$ and a circle with radius 4 cm from $B$. But it crosses the path **twice**! The hut can be approximately 2.6 km or 7.8 km from the village.

In a construction problem you construct a figure from given data with a ruler and compasses and think about how many such figures exist. In the Matura you solve it on paper with geometry instruments.

## Razlaga

**1. Three pieces of data, one triangle?** It is tempting to think that three pieces of data always determine exactly one triangle. But the congruence theorems (SSS, SAS, ASA, and SSA with the angle opposite the longer side) hold only for certain sets of data. Nika had two sides and the angle opposite the *shorter* of them ($4 < 6$). SSA requires the angle opposite the longer one, so there can be two solutions, one or none. That is why you finish every construction problem with a **discussion**.

**2. Four steps.** A complete solution has four parts. In the Matura all four are expected.

1. **A sketch with the given data (analysis).** Draw the figure freehand, as if it were already finished. Mark the given data (with a label or in bold, not only with colour). Find the part that you can draw straight away and think about where the missing vertex lies.
2. **A description of the construction.** Short steps with symbols, for example: “$AB = c$; angle $\alpha$ at $A$; $k(B, a)$ intersects the arm at $C$.” $k(B, a)$ is the circle with centre $B$ and radius $a$.
3. **The construction.** An accurate drawing with a ruler and compasses. You do not rub out construction lines and arcs.
4. **The discussion.** How many solutions the problem has and for which data there is no solution.

**3. Basic constructions.** From primary school you know how to construct the perpendicular bisector of a line segment, the bisector of an angle, a perpendicular and a parallel line. An angle of $60^\circ$ is the angle of an equilateral triangle: from the vertex $V$ draw an arc that intersects the arm at $P$, and with the same radius an arc from $P$ that intersects the first one at $Q$; $VQ$ is the other arm. The angle bisector halves it: from $60^\circ$ you get $30^\circ$, and from $30^\circ$ you get $15^\circ$. A perpendicular gives $90^\circ$, its bisector $45^\circ$, and two angles of $60^\circ$ give $120^\circ$.

:::premisli
How would you construct an angle of $75^\circ$ with a ruler and compasses? First find two angles that you already know how to construct.
---
For example $75^\circ = 60^\circ + 15^\circ$: construct $60^\circ$, and next to its arm another $15^\circ$ (half of $30^\circ$). $45^\circ + 30^\circ$ or $90^\circ - 15^\circ$ also work.
:::

**4. Where does the missing vertex lie?** For a triangle you often draw $AB = c$ first. The vertex $C$ is then the intersection of two sets of points that match the two given pieces of data:

- side $a = \lvert BC \rvert$: $C$ lies on the circle $k(B, a)$;
- side $b = \lvert AC \rvert$: $C$ lies on the circle $k(A, b)$;
- angle $\alpha$: $C$ lies on the arm of the angle $\alpha$ with vertex $A$;
- altitude $v_c$: $C$ lies on the parallel to $AB$ at a distance $v_c$;
- median $t_c$: $C$ lies on the circle with its centre at the midpoint of $AB$ and radius $t_c$;
- radius $R$ of the circumscribed circle: $C$ lies on the circle with radius $R$ whose centre is on the perpendicular bisector of $AB$ and which passes through $A$.

**5. Discussion.** Let us return to Nika: $c = 6\,\mathrm{cm}$, $\alpha = 30^\circ$, and we vary $a$. Let $D$ be the foot of the perpendicular from $B$ to the arm. The triangle $ABD$ (angles $30^\circ$ and $90^\circ$) is half of an equilateral triangle with side $c$, so the distance is $d = |BD| = \frac{c}{2} = 3\,\mathrm{cm}$.

:::risba graf
opis: The line segment AB of length 6 cm lies on the x-axis, with A at the origin and B at the point (6, 0). The arm of an angle of 30 degrees goes from A. The dashed circle has centre B and radius a = {a} cm. Its intersections with the arm are the possible positions of the vertex C, labelled C₁ and C₂. In the app you change a with a slider from 1 to 7.
x: -2 .. 14
y: -7 .. 8
enako: da
drsnik: a | 1 .. 7 | 0,5 | 4 | length a in cm
f: x/sqrt(3) | modra | 0 .. 13
črta: 0; 0 -> 6; 0 | debelo
krog: 6; 0 | a | oranžna črtkano
točka: 0; 0 | A | pod levo
točka: 6; 0 | B | pod
točka: (3*sqrt(3) - sqrt(a^2 - 9))*sqrt(3)/2 + 0*sqrt(3*sqrt(3) - sqrt(a^2 - 9) - 0.001); (3*sqrt(3) - sqrt(a^2 - 9))/2 | C_1 | nad levo
točka: (3*sqrt(3) + sqrt(a^2 - 9))*sqrt(3)/2 + 0*sqrt(sqrt(a^2 - 9) - 0.001); (3*sqrt(3) + sqrt(a^2 - 9))/2 | C_2 | nad levo
podnapis: The circle k(B, a) and the arm of the 30° angle for a = {a} cm
:::

Count the intersections of the circle with the arm:

- $a < 3\,\mathrm{cm}$: the circle does not reach the arm, there is no solution;
- $a = 3\,\mathrm{cm}$: one solution;
- $3\,\mathrm{cm} < a < 6\,\mathrm{cm}$: two solutions (Nika's case);
- $a \ge 6\,\mathrm{cm}$: one solution, since the other intersection is no longer on the arm (for $a = 6\,\mathrm{cm}$ it is the point $A$).

Other sets of data have their own conditions. For SSS the triangle inequality $|a - b| < c < a + b$ must hold. For ASA we must have $\alpha + \beta < 180^\circ$. SAS has exactly one solution for every angle between $0^\circ$ and $180^\circ$.

:::premisli
What kind of triangle do you get for $a = 3\,\mathrm{cm}$? Why is there only one solution?
---
The circle $k(B, 3\,\mathrm{cm})$ only touches the arm, namely at the foot $D$. So $C = D$ and the angle at $C$ is a right angle: the two intersections have merged into one.
:::

In the simulation below (“Constructing triangles and quadrilaterals”) choose a triangle from three sides. Set $a = 3$, $b = 3$ and $c = 7$ (cm) and go to the last step. Notice that the arcs do not intersect, because $3 + 3 < 7$.

**6. Dynamic geometry software (Higher Level).** In the free program GeoGebra you construct with tools that imitate a ruler and compasses: a line segment of given length, a circle with centre and radius, an angle of given size, a parallel, a perpendicular, an intersection. The program remembers how each point was made: when you drag a free point, everything constructed from it moves with it and the properties are preserved. This is the **drag test**: a well-constructed square stays a square, while a square drawn by eye falls apart. You check the number of solutions with a slider for the length $a$: watch when the intersections disappear or merge, as in the picture above.

## Rešeni primeri

### Example 1 (easier): two roads on a map

Two straight roads lead from the crossroads $C$ and make an angle of $60^\circ$. Along one of them, 5 km from the crossroads, is the town $B$, and along the other, 4 km from the crossroads, the village $A$. Construct the triangle $ABC$ on a map with a scale of $1 : 100\,000$ and find out how far apart $A$ and $B$ are.

**Podatki:** $a = |BC| = 5\,\mathrm{km}$, $b = |AC| = 4\,\mathrm{km}$, $\gamma = 60^\circ$, scale $1 : 100\,000$ (1 cm corresponds to 1 km)
**Iščemo:** a construction of the triangle $ABC$ and the distance $c = |AB|$

:::formula
SAS: the angle $\gamma$ with vertex $C$; on its arms you mark off $a$ and $b$. Check with Pythagoras' theorem.
:::

**Rešitev:**

1. Sketch: the angle $\gamma$ lies between the given sides, so this is SAS. On the map $a = 5\,\mathrm{cm}$, $b = 4\,\mathrm{cm}$.
2. Description: angle $\gamma = 60^\circ$ with vertex $C$; $k(C, 5\,\mathrm{cm})$ intersects the first arm at $B$; $k(C, 4\,\mathrm{cm})$ intersects the second arm at $A$; draw $AB$.
3. The construction is in the picture below. You measure $|AB| \approx 4.6\,\mathrm{cm}$.
4. Discussion: with SAS there is always exactly one solution.
5. Check by calculation: the perpendicular from $A$ to $CB$ cuts off half of an equilateral triangle with side 4 cm. The foot is 2 cm from $C$ and the height is $\frac{4\sqrt{3}}{2} = 2\sqrt{3} \approx 3.46\,\mathrm{cm}$. To $B$ there remains $5 - 2 = 3\,\mathrm{cm}$, so $c = \sqrt{3^2 + (2\sqrt{3})^2} = \sqrt{21} \approx 4.58\,\mathrm{cm}$.
6. Answer: the town and the village are approximately 4.6 km apart.

:::risba skica
opis: An angle of 60 degrees with vertex C, constructed with an arc from C that intersects the first arm at P, and an equal arc from P that intersects it at Q; the second arm passes through Q. On the first arm B is 5 cm from C, on the second A is 4 cm from C.
območje: -0,6; -1 .. 5,8; 4,4
enota: 45
črta: 0; 0 -> 5,6; 0 | siva
črta: 0; 0 -> 2,3; 3,98 | siva
črta: 1,49; -0,13 -> 1,49; 0,13 -> 1,45; 0,39 -> 1,36; 0,63 -> 1,23; 0,86 -> 1,06; 1,06 -> 0,86; 1,23 -> 0,63; 1,36 -> 0,39; 1,45 | siva črtkano
črta: 1,11; 1,45 -> 0,93; 1,39 -> 0,75; 1,3 -> 0,59; 1,19 -> 0,44; 1,06 | siva črtkano
črta: 4,95; -0,7 -> 4,99; -0,35 -> 5; 0 -> 4,99; 0,35 -> 4,95; 0,7 | oranžna črtkano
črta: 2,46; 3,15 -> 2,24; 3,32 -> 2; 3,46 -> 1,75; 3,6 -> 1,5; 3,71 | oranžna črtkano
lik: 0; 0 -> 5; 0 -> 2; 3,46 | modra
točka: 0; 0 | C | pod levo
točka: 5; 0 | B | pod desno
točka: 2; 3,46 | A | levo
točka: 1,5; 0 | P | pod
točka: 0,75; 1,3 | Q | levo
napis: 2,3; 0,5 | 60° | sredina
:::

### Example 2: a triangle with an altitude

Construct a triangle $ABC$ with $c = 7\,\mathrm{cm}$, $v_c = 4\,\mathrm{cm}$ and $\alpha = 45^\circ$.

**Podatki:** $c = 7\,\mathrm{cm}$, $v_c = 4\,\mathrm{cm}$, $\alpha = 45^\circ$
**Iščemo:** a construction of the triangle $ABC$ and the number of solutions

:::formula
$C$ is the intersection of the arm of the angle $\alpha$ and the parallel $p$ to $AB$ at a distance $v_c$.
:::

**Rešitev:**

1. Sketch: $v_c$ is not a side but the distance of the point $C$ from the line through $AB$. So $C$ lies on the parallel $p$ to $AB$ at a distance of 4 cm from it.
2. Description: $AB = 7\,\mathrm{cm}$; at $A$ a perpendicular to $AB$; the bisector of this right angle is the arm of the angle $45^\circ$; on the perpendicular mark off 4 cm from $A$ and through this point draw $p \parallel AB$; $C$ is the intersection of the arm and $p$; draw $BC$.
3. The construction is in the picture. For $\alpha = 45^\circ$ the two shorter sides are equal, so the foot of the altitude is 4 cm from $A$.
4. Discussion: the arm of the angle $45^\circ$ is not parallel to $p$, so it intersects it at one point. There is one solution (the triangle on the other side of $AB$ is congruent to it).

:::risba skica
opis: The line segment AB of length 7 cm. The arm of an angle of 45 degrees goes from A. The dashed line p is parallel to AB at a distance of 4 cm. The arm intersects p at the point C(4, 4). The dashed altitude from C falls perpendicularly to AB, 4 cm from A.
območje: -0,8; -0,8 .. 8; 5,8
enota: 35
črta: -0,5; 4 -> 8; 4 | siva črtkano
črta: 0; 0 -> 5,3; 5,3 | siva
lik: 0; 0 -> 7; 0 -> 4; 4 | modra
črta: 4; 4 -> 4; 0 | oranžna črtkano
pravikot: 4; 0 | 7; 0 | 4; 4
točka: 0; 0 | A | pod levo
točka: 7; 0 | B | pod
točka: 4; 4 | C | nad levo
napis: 7,8; 4 | p | nad
napis: 4,1; 2 | v_c = 4 | desno
napis: 1,3; 0,5 | 45° | sredina
:::

### Example 3 (harder): a ship and a lighthouse

A ship sails from the harbour $A$ in a straight line in a direction that makes an angle of $30^\circ$ with the coast. On the coast, 10 km from the harbour, is the lighthouse $B$, whose light can be seen 8 km away. Where does the ship enter the range of the light and where does it leave it? How many kilometres of the route are within range? For what range would the ship only just touch it?

**Podatki:** $c = |AB| = 10\,\mathrm{km}$, $\alpha = 30^\circ$, range $a = 8\,\mathrm{km}$, a drawing with a scale of 1 cm to 1 km
**Iščemo:** the points $C_1$ and $C_2$ on the route with $|BC| = a$, the length $|C_1C_2|$ and the limiting range $d$

:::formula
$C = $ the intersection of the arm and $k(B, a)$; $d = \dfrac{c}{2}$; Pythagoras' theorem in the triangles $ABD$ and $BDC$
:::

**Rešitev:**

1. Analysis: we are looking for points on the arm 8 km from $B$. The angle does not lie between the sides and $a < c$: there may be two solutions.
2. Description: $AB = 10\,\mathrm{cm}$; an angle of $30^\circ$ at $A$ (the bisector of a $60^\circ$ angle); $k(B, 8\,\mathrm{cm})$ intersects the arm at $C_1$ and $C_2$.
3. Discussion: $D$ is the foot of the perpendicular from $B$ to the route. The triangle $ABD$ is half of an equilateral triangle with side 10 km, so $d = |BD| = 5\,\mathrm{km}$. Since $5 < 8 < 10$, there are two solutions.
4. Calculation as a check: $|AD| = \sqrt{10^2 - 5^2} = \sqrt{75} \approx 8.66\,\mathrm{km}$ and $|DC_1| = |DC_2| = \sqrt{8^2 - 5^2} = \sqrt{39} \approx 6.24\,\mathrm{km}$.
5. From the harbour: $|AC_1| = \sqrt{75} - \sqrt{39} \approx 2.42\,\mathrm{km}$ and $|AC_2| = \sqrt{75} + \sqrt{39} \approx 14.91\,\mathrm{km}$. The part of the route within range is $|C_1C_2| = 2\sqrt{39} \approx 12.49\,\mathrm{km}$.
6. Touching: the circle only touches the arm when $a = d = 5\,\mathrm{km}$.
7. Answer: the ship is within range of the light from approximately 2.4 km to 14.9 km along the route, that is, for 12.5 km. With a range of 5 km it would only just touch it.

### Example 4: your turn

Construct a parallelogram $ABCD$ with sides $a = 5\,\mathrm{cm}$, $b = 3\,\mathrm{cm}$ and diagonal $e = |AC| = 7\,\mathrm{cm}$.

**Podatki:** $a = 5\,\mathrm{cm}$, $b = 3\,\mathrm{cm}$, $e = 7\,\mathrm{cm}$
**Iščemo:** a construction of the parallelogram and the number of solutions

:::formula
The diagonal $AC$ divides the parallelogram into congruent triangles $ABC$ and $CDA$ (SSS).
:::

**Rešitev:**

1. Sketch: the triangle $ABC$ has sides $a$, $b$ and $e$, so you can construct it straight away.
2. Description: $AB = 5\,\mathrm{cm}$; $k(A, 7\,\mathrm{cm})$ and $k(B, 3\,\mathrm{cm})$ intersect at $C$.
3. Finish it yourself, then check:

:::premisli
How do you get $D$ and how many solutions does the problem have?
---
$D$ is the intersection of the circles $k(A, 3\,\mathrm{cm})$ and $k(C, 5\,\mathrm{cm})$ on the other side of the diagonal from $B$ (or: you translate $C$ by the directed line segment $\overrightarrow{BA}$). The triangle $ABC$ exists because $5 - 3 < 7 < 5 + 3$, so there is one solution. If you measure, you get $\alpha = 60^\circ$ and $\beta = 120^\circ$.
:::

## Pogoste napake

- **“Three pieces of data, so one figure.”** With two sides and the angle opposite the shorter one there can be two solutions or none. Without a discussion the solution is not complete.
- **The triangle inequality with an equals sign.** For $a + b = c$ the arcs touch on the line segment $AB$ and the “triangle” is a straight line. The inequality $|a - b| < c < a + b$ is strict.
- **The altitude as a side.** Anyone who marks off $v_c$ on the arm of the angle $\alpha$ gets a point that is not 4 cm from $AB$. The altitude is a distance, so $C$ lies on a parallel.
- **Only the construction.** In the Matura you lose marks without the sketch, description and discussion, even if the drawing is accurate.
- (Higher Level) **A figure by eye in the program.** A point placed so that it “looks right” is not linked to the others, so the figure falls apart when dragged.

## Povzetek

A **construction problem** has four parts:

1. sketch with the data (analysis),
2. description of the construction,
3. construction with a ruler and compasses,
4. discussion.

- **Basic constructions:** perpendicular bisector of a line segment, angle bisector, perpendicular, parallel.
- **Basic angles:** $60^\circ$ and its halves ($30^\circ$, $15^\circ$), $90^\circ$, $45^\circ$, $120^\circ$.
- The **missing vertex** is the intersection of two sets of points.
- Such sets are, for example, the circle $k(B, a)$, the arm of an angle, the parallel at a distance $v_c$ and the circle with radius $t_c$ or $R$.

**Discussion:**

- **SSS** requires:

$$|a - b| < c < a + b$$

- **ASA** requires $\alpha + \beta < 180^\circ$.
- Two sides and the angle opposite the shorter one give $0$, $1$ or $2$ solutions.
- (Higher Level) In dynamic geometry software a good construction passes the drag test.
- There you check the number of solutions with a slider.

## Ponovitev

**Formule**
- SSS: $|a - b| < c < a + b$ (learn by heart)
- ASA: $\alpha + \beta < 180^\circ$ (learn by heart)
- a vertex is the intersection of two sets of points, e.g. $k(B, a)$ and the arm of an angle (learn by heart)
- altitude $v_c$: $C$ lies on the parallel to $AB$ at a distance $v_c$ (learn by heart)
- two sides and the angle opposite the shorter one: 0, 1 or 2 solutions (learn by heart)

**Postopek**
1. Draw a sketch and enter the given data on it (analysis).
2. Find out which vertex you get as the intersection of two sets of points.
3. Write the description of the construction step by step.
4. Construct with a ruler and compasses.
5. In the discussion write down the conditions and the number of solutions.

**Pazi na**
- The sketch, description and discussion are compulsory: without them you lose marks even with an accurate drawing.
- The triangle inequality is strict: for $a + b = c$ there is no triangle.
- An altitude is not a side: do not mark off $v_c$ on the arm of the angle; $C$ lies on a parallel.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Construct an angle of $105^\circ$ with a ruler and compasses. Write a description of the construction that shows why the angle measures $105^\circ$.

**Rešitev:**

1. We split it up: $105^\circ = 60^\circ + 45^\circ$. We know how to construct both angles.
2. The $60^\circ$ angle: draw a ray with endpoint $V$; from $V$ draw an arc that intersects the ray at $P$; with the same radius draw an arc from $P$ that intersects the first one at $Q$. The triangle $VPQ$ is equilateral, so $\angle PVQ = 60^\circ$.
3. The $45^\circ$ angle next to the arm $VQ$: at $V$ construct the perpendicular to $VQ$ and take its ray on the side opposite to the point $P$; halve the right angle between $VQ$ and this ray with the angle bisector. The resulting ray $VT$ makes an angle of $45^\circ$ with $VQ$.
4. The angles lie next to each other, so $\angle PVT = 60^\circ + 45^\circ = 105^\circ$.
5. Answer: the angle $PVT$ measures $105^\circ$. (Other ways of splitting it are also correct, for example $90^\circ + 15^\circ$ or $120^\circ - 15^\circ$.)

**Točkovanje:** 1 mark for splitting $105^\circ$ into angles that we know how to construct, 1 mark for a correct description of the $60^\circ$ angle (equilateral triangle), 1 mark for a correct description of the $45^\circ$ angle (perpendicular and bisector), placed next to the arm so that the angles are added.

### Question 2: shorter structured question, 8 marks, Paper 1 (no calculator)

The triangle $ABC$ is determined by the data $c = |AB| = 6\,\mathrm{cm}$, $v_c = 3\,\mathrm{cm}$ and $t_c = 5\,\mathrm{cm}$ ($t_c$ is the median from the vertex $C$). The point $M$ is the midpoint of the side $AB$.

a) On which two sets of points does the vertex $C$ lie? (2 marks)
b) Write a description of the construction of the triangle. (2 marks)
c) Carry out the discussion: how many solutions does the problem have for the given data, and how does the number of solutions for $c = 6\,\mathrm{cm}$ and $v_c = 3\,\mathrm{cm}$ depend on the length $t_c$? (2 marks)
d) For the position of the vertex $C$ that is closer to the point $B$ than to the point $A$, calculate the lengths of the sides $a = |BC|$ and $b = |AC|$. (2 marks)

**Rešitev:**

1. a) The altitude $v_c$ is the distance of the point $C$ from the line through $AB$, so $C$ lies on the parallel $p$ to $AB$ at a distance of $3\,\mathrm{cm}$.
2. a) The median $t_c$ joins $C$ to the midpoint $M$, so $C$ lies on the circle $k(M, 5\,\mathrm{cm})$.
3. b) Description: $AB = 6\,\mathrm{cm}$; with the perpendicular bisector of the line segment $AB$ you get the midpoint $M$; a perpendicular to $AB$, on it a point $3\,\mathrm{cm}$ from $AB$, through it the parallel $p \parallel AB$; $k(M, 5\,\mathrm{cm})$ intersects $p$ at $C_1$ and $C_2$; draw the triangle $ABC_1$ (and $ABC_2$).
4. c) The distance of the point $M$ from the line $p$ is $3\,\mathrm{cm} < 5\,\mathrm{cm}$, so the circle intersects $p$ at two points $C_1$ and $C_2$, which are symmetrical about the perpendicular bisector of the line segment $AB$. The triangles $ABC_1$ and $ABC_2$ are mirror images, so they are congruent: the problem has one solution (up to congruence). The same holds for the parallel on the other side of $AB$.
5. c) In general: for $t_c > v_c$ we get two intersections and congruent triangles (one solution); for $t_c = v_c$ the circle touches the line $p$ above the point $M$ and the triangle is isosceles (one solution); for $t_c < v_c$ the circle does not reach the line $p$ and there is no solution.
6. d) Let $N$ be the foot of the altitude from $C$. The triangle $MNC$ is right-angled with hypotenuse $|MC| = 5\,\mathrm{cm}$ and shorter side $|NC| = 3\,\mathrm{cm}$, so $|MN| = \sqrt{5^2 - 3^2}\,\mathrm{cm} = 4\,\mathrm{cm}$.
7. d) Since $C$ is closer to the point $B$, $N$ lies from $M$ towards $B$ and even beyond $B$: $|BN| = 4\,\mathrm{cm} - 3\,\mathrm{cm} = 1\,\mathrm{cm}$ and $|AN| = 3\,\mathrm{cm} + 4\,\mathrm{cm} = 7\,\mathrm{cm}$.
8. d) By Pythagoras' theorem: $a = \sqrt{1^2 + 3^2}\,\mathrm{cm} = \sqrt{10}\,\mathrm{cm}$ and $b = \sqrt{7^2 + 3^2}\,\mathrm{cm} = \sqrt{58}\,\mathrm{cm}$.
9. Answer: a) $C$ lies on the parallel to $AB$ at a distance of $3\,\mathrm{cm}$ and on the circle $k(M, 5\,\mathrm{cm})$; c) the problem has one solution (the triangles $ABC_1$ and $ABC_2$ are congruent); d) $a = \sqrt{10}\,\mathrm{cm}$, $b = \sqrt{58}\,\mathrm{cm}$.

**Točkovanje:** a) 1 mark for the parallel at a distance $v_c$, 1 mark for the circle $k(M, t_c)$; b) 1 mark for the construction of the midpoint $M$ and the parallel $p$, 1 mark for the intersection of $p$ and $k(M, 5\,\mathrm{cm})$ and the triangle; c) 1 mark for finding that there are two intersections but the triangles are congruent (one solution), 1 mark for the dependence on $t_c$ (two intersections, touching, none); d) 1 mark for $|MN| = 4\,\mathrm{cm}$, 1 mark for $a = \sqrt{10}\,\mathrm{cm}$ and $b = \sqrt{58}\,\mathrm{cm}$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

In dynamic geometry software we construct a triangle $ABC$ with the data $c = |AB| = 8\,\mathrm{cm}$ and $\alpha = 45^\circ$; we vary the length of the side $a = |BC|$ with a slider.

a) Describe the construction in the program so that it will pass the drag test: which tools you use and which points are constructed from others. (2 marks)
b) Let $D$ be the foot of the perpendicular from $B$ to the arm of the angle $\alpha$. Calculate the distance $d = |BD|$. (2 marks)
c) Carry out the discussion: how many triangles do we get depending on the length $a$? (3 marks)
d) We set the slider to $a = 2\sqrt{10}\,\mathrm{cm}$. Calculate the distances of the two possible positions of the vertex $C$ from the point $A$. (2 marks)
e) A classmate placed the point $C$ by eye at the intersection of the arm and the circle and drew the triangle with it. Explain what happens when he moves the slider, and why. (1 mark)

**Rešitev:**

1. a) A slider for $a$; the line segment $AB$ with the given length $8\,\mathrm{cm}$; an angle of given size $45^\circ$ with vertex $A$ and arm $AB$, and the ray from $A$ through the new point (the arm of the angle); the circle with centre $B$ and radius $a$ (the radius is the slider); with the intersection tool the points $C_1$ and $C_2$; the triangle $ABC_1$ (and $ABC_2$).
2. a) The points $C_1$ and $C_2$ are obtained with the intersection tool, so they depend on $A$, $B$ and $a$: when the point $A$ or $B$ is dragged and when the slider is moved, they move with the circle and the arm.
3. b) The triangle $ABD$ is right-angled with the right angle at $D$ and an angle of $45^\circ$ at $A$, so it is isosceles: $|AD| = |BD| = d$. By Pythagoras' theorem $2d^2 = 8^2 = 64$, so $d^2 = 32$ and $d = \sqrt{32}\,\mathrm{cm} = 4\sqrt{2}\,\mathrm{cm}$.
4. c) For $a < 4\sqrt{2}\,\mathrm{cm}$ the circle $k(B, a)$ does not reach the arm: there is no solution. For $a = 4\sqrt{2}\,\mathrm{cm}$ it touches the arm at $D$: one solution, a triangle with a right angle at $C$.
5. c) For $4\sqrt{2}\,\mathrm{cm} < a < 8\,\mathrm{cm}$ the circle intersects the arm at two points: two non-congruent triangles.
6. c) For $a \ge 8\,\mathrm{cm}$ there is one solution: the other intersection of the line with the circle is no longer on the arm (for $a = 8\,\mathrm{cm}$ it is the point $A$).
7. d) We have $4\sqrt{2} = \sqrt{32} < 2\sqrt{10} = \sqrt{40} < \sqrt{64} = 8$, so there are two positions. In the right-angled triangle $BDC$ we have $|DC| = \sqrt{a^2 - d^2} = \sqrt{40 - 32}\,\mathrm{cm} = \sqrt{8}\,\mathrm{cm} = 2\sqrt{2}\,\mathrm{cm}$.
8. d) The points lie on the arm on either side of the point $D$, $|AD| = 4\sqrt{2}\,\mathrm{cm}$: $|AC_1| = 4\sqrt{2}\,\mathrm{cm} - 2\sqrt{2}\,\mathrm{cm} = 2\sqrt{2}\,\mathrm{cm}$ and $|AC_2| = 4\sqrt{2}\,\mathrm{cm} + 2\sqrt{2}\,\mathrm{cm} = 6\sqrt{2}\,\mathrm{cm}$.
9. e) A point placed by eye is a free point and is not linked to the circle and the arm. When the classmate moves the slider, the circle changes but the point $C$ stays where it is, so $|BC|$ is no longer equal to $a$ and the construction does not pass the drag test. He must obtain the point $C$ with the intersection tool.
10. Answer: b) $d = 4\sqrt{2}\,\mathrm{cm}$; c) no solution for $a < 4\sqrt{2}\,\mathrm{cm}$, one for $a = 4\sqrt{2}\,\mathrm{cm}$, two for $4\sqrt{2}\,\mathrm{cm} < a < 8\,\mathrm{cm}$ and one for $a \ge 8\,\mathrm{cm}$; d) $|AC_1| = 2\sqrt{2}\,\mathrm{cm}$ and $|AC_2| = 6\sqrt{2}\,\mathrm{cm}$.

**Točkovanje:** a) 1 mark for the sequence of tools (line segment, $45^\circ$ angle, circle with radius $a$, intersection), 1 mark for justifying that $C$ is a constructed (dependent) point; b) 1 mark for the isosceles right-angled triangle $ABD$ (or $2d^2 = 64$), 1 mark for $d = 4\sqrt{2}\,\mathrm{cm}$; c) 1 mark for the boundary value $a = 4\sqrt{2}\,\mathrm{cm}$ (no solution and one solution respectively), 1 mark for two solutions for $4\sqrt{2}\,\mathrm{cm} < a < 8\,\mathrm{cm}$, 1 mark for one solution for $a \ge 8\,\mathrm{cm}$; d) 1 mark for $|DC| = 2\sqrt{2}\,\mathrm{cm}$, 1 mark for $|AC_1| = 2\sqrt{2}\,\mathrm{cm}$ and $|AC_2| = 6\sqrt{2}\,\mathrm{cm}$; e) 1 mark for explaining that a point placed by eye is not linked to the circle and so does not follow the slider.

### Oral question 1

:::premisli
List the parts of a complete solution of a construction problem and explain why the solution is not complete without the discussion.
---
A complete solution has four parts: a sketch with the given data (analysis), a description of the construction, an accurate construction with a ruler and compasses, and a discussion. In the analysis we look for the part of the figure that we can draw straight away and for the two sets of points on which the missing vertex lies. The discussion tells us how many solutions the problem has and for which data there is no solution. Without it the solution is not complete, because three pieces of data do not always determine exactly one triangle: with two sides and the angle opposite the shorter of them there can be two solutions, one or none.
:::

### Oral question 2

:::premisli
Describe how you construct an angle of $30^\circ$ with a ruler and compasses, and justify why the constructed angle really has this size.
---
We draw a ray with endpoint $V$, from $V$ we draw an arc that intersects the ray at the point $P$, and with the same radius an arc from $P$ that intersects the first one at the point $Q$. The triangle $VPQ$ has all three sides equal to the radius, so it is equilateral and $\angle PVQ = 60^\circ$. Then we construct the bisector of this angle: from $P$ and $Q$ we draw arcs of equal radius that intersect at the point $T$. The triangles $VPT$ and $VQT$ are congruent by the SSS theorem, so the ray $VT$ halves the angle and $\angle PVT = 30^\circ$.
:::

### Oral question 3

:::premisli
(Higher Level) Explain what the drag test in dynamic geometry software is and give an example of a figure that the test reveals as wrongly constructed.
---
The program remembers how each point was made, so when a free point is dragged, all the points constructed from it move too. In the drag test we drag a free point and look at whether the figure keeps the required properties. A well-constructed figure keeps them, because its points are obtained with tools such as the perpendicular, the circle and the intersection. An example is a rectangle whose fourth vertex is placed by eye: when we drag one of the other vertices, the fourth stays where it is and the figure is no longer a rectangle.
:::

## Drugače: Kot zgodba

In the attic Tine found an old map with the instruction: “The treasure is 50 paces from the old oak and 40 paces from the big rock.”

The points 50 paces from the oak lie on a circle around the oak, and the points 40 paces from the rock on a circle around the rock. The treasure is at the intersection.

The oak and the rock are 70 paces apart. Since $50 - 40 < 70 < 50 + 40$, the circles intersect at two points. He will have to dig in two places! If the distance were 90 paces, the circles would only touch and there would be one place. At 100 paces the circles would have no point in common. This is the same discussion as for the SSS triangle.

## Drugače: Korak za korakom s številkami

A trapezium with bases $a = 9\,\mathrm{cm}$, $c = 4\,\mathrm{cm}$ and legs $b = 4\,\mathrm{cm}$, $d = 3\,\mathrm{cm}$. The key is a translation.

1. Translate the leg $BC$ by the directed line segment $\overrightarrow{CD}$. The point $B$ goes to $E$ on $AB$, where $|EB| = c = 4\,\mathrm{cm}$.
2. This gives a triangle $AED$ with sides $|AE| = 9 - 4 = 5\,\mathrm{cm}$, $|ED| = b = 4\,\mathrm{cm}$ and $|AD| = d = 3\,\mathrm{cm}$.
3. Discussion: the triangle exists because $4 - 3 < 5 < 4 + 3$. Since $3^2 + 4^2 = 25 = 5^2$, there is even a right angle at $D$.
4. Construction: $AE = 5\,\mathrm{cm}$, $D$ from $k(A, 3\,\mathrm{cm})$ and $k(E, 4\,\mathrm{cm})$; extend $AE$ to $B$ ($|AB| = 9\,\mathrm{cm}$); through $D$ a parallel to $AB$ and on it $|DC| = 4\,\mathrm{cm}$.
5. The height of the trapezium is the altitude of the triangle $AED$ to the side $AE$. From the area: $\frac{3 \cdot 4}{2} = 6$ and $v = \frac{2 \cdot 6}{5} = 2.4\,\mathrm{cm}$.

:::risba skica
opis: The trapezium ABCD with base AB = 9 cm and base DC = 4 cm at a height of 2.4 cm. The point E is on AB, 5 cm from A. The dashed line segment ED is parallel to the leg BC and 4 cm long. The triangle AED has sides 5 cm, 4 cm and 3 cm and a right angle at D.
območje: -0,6; -0,8 .. 9,6; 3,2
enota: 30
lik: 0; 0 -> 9; 0 -> 5,8; 2,4 -> 1,8; 2,4 | modra
črta: 5; 0 -> 1,8; 2,4 | oranžna črtkano
pravikot: 1,8; 2,4 | 0; 0 | 5; 0
točka: 0; 0 | A | pod levo
točka: 9; 0 | B | pod desno
točka: 5,8; 2,4 | C | nad desno
točka: 1,8; 2,4 | D | nad levo
točka: 5; 0 | E | pod
napis: 2,5; 0 | 5 | pod
napis: 0,9; 1,2 | 3 | levo
napis: 3,4; 1,2 | 4 | desno
napis: 7,4; 1,2 | 4 | desno
:::

## Preveri se

? Which set of data is the odd one out because it does not determine a single triangle?
- $a = 3\,\mathrm{cm}$, $b = 4\,\mathrm{cm}$, $c = 5\,\mathrm{cm}$
~ This is SSS and $4 - 3 < 5 < 4 + 3$ holds: the circles intersect and there is only one triangle.
- $c = 6\,\mathrm{cm}$, $v_c = 2\,\mathrm{cm}$, $\alpha = 60^\circ$
~ The altitude is not a side, but it is enough all the same: $C$ is the intersection of the arm and the parallel at a distance $v_c$, so one point.
- $c = 5\,\mathrm{cm}$, $\alpha = 40^\circ$, $\beta = 70^\circ$
~ This is ASA and $40^\circ + 70^\circ < 180^\circ$: the arms intersect at one point.
+ $c = 8\,\mathrm{cm}$, $a = 6\,\mathrm{cm}$, $\alpha = 30^\circ$
> The angle does not lie between the sides and is opposite the shorter one. The distance of $B$ from the arm is $4\,\mathrm{cm}$; since $4 < 6 < 8$, there are two solutions.

? (no calculator) Two sides of a triangle measure $4\,\mathrm{cm}$ and $9\,\mathrm{cm}$. What is the greatest number of centimetres the third side can measure if its length is an integer?
= 12 cm | 0
~ 13 | For $c = 4 + 9 = 13$ the arcs touch on the line segment: this is not a triangle. The inequality is strict.
~ 6 | This is the smallest possible integer length ($c > 9 - 4 = 5$), but the question asks for the greatest.
~ 5 | This is the difference of the sides, a lower bound that the third side must not reach.
> We must have $9 - 4 < c < 9 + 4$, so $5 < c < 13$. The greatest integer is $12$.

? (Higher Level) Ana and Bor draw a square $ABCD$ in dynamic geometry software. Ana places the points $C$ and $D$ so that they look right. Bor constructs them with perpendiculars and circles. Then both drag the point $B$. What happens and why?
+ Bor's figure stays a square, because $C$ and $D$ are constructed from $A$ and $B$; Ana's is no longer a square, because $C$ and $D$ stay where they are.
- Both stay squares, because the program preserves the properties of the figure by itself.
~ The program preserves only the relationships that you constructed; points placed by eye are not linked to $B$.
- Both are spoilt, because dragging always changes the figure.
~ Dragging moves the figure, but a well-constructed figure keeps its properties. That is the point of the drag test.
- Ana's stays a square and Bor's does not, because his auxiliary lines are shifted.
~ The auxiliary lines move together with $B$ and again give the correct points $C$ and $D$.
> The program remembers how a point was made. Constructed points follow a free point, points placed by eye do not.

? Tim is solving a problem with the data $c = 8\,\mathrm{cm}$, $\alpha = 30^\circ$, $a = 3\,\mathrm{cm}$. His construction is in the picture and his discussion below it.
:::risba skica
opis: The line segment AB of length 8 cm and the arm of a 30-degree angle with vertex A. The perpendicular from B to the arm has its foot at D and length 4 cm. The circle with centre B and radius 3 cm does not reach the arm.
območje: -0,6; -3,4 .. 11,4; 6,5
enota: 25
črta: 0; 0 -> 8; 0 | debelo
črta: 0; 0 -> 10,5; 6,06 | modra
krog: 8; 0 | 3 | oranžna črtkano
črta: 8; 0 -> 6; 3,46 | siva črtkano
pravikot: 6; 3,46 | 8; 0 | 0; 0
točka: 0; 0 | A | pod levo
točka: 8; 0 | B | pod levo
točka: 6; 3,46 | D | nad levo
napis: 7,2; 1,9 | d | desno
napis: 1,6; 0,45 | 30° | sredina
:::
| Step | Tim's working |
|---|---|
| 1 | $d = \lvert BD \rvert = \frac{c}{2} = 4\,\mathrm{cm}$ (half of an equilateral triangle) |
| 2 | $k(B, a)$ intersects the arm only if $a \ge d$. |
| 3 | Since $a < c$, the problem has two solutions. |
In which step is the mistake? Enter how many solutions the problem really has.
= 0 | 0
~ 2 | This is Tim's conclusion from step 3. The condition $a < c$ is not enough: the circle must reach the arm at all, $a \ge d$.
~ 3 | This is the number of the wrong step; you have to enter the number of solutions, and there are none.
~ 1 | There would be one solution for $a = d = 4\,\mathrm{cm}$ (touching) or for $a \ge c$. Here $a = 3\,\mathrm{cm} < 4\,\mathrm{cm}$.
> Step 3 is wrong: because of step 2 he should first have checked $a \ge d$. Since $3 < 4$, the circle does not reach the arm, as the picture shows. There is no solution.

? Put in order the steps for constructing an angle of $30^\circ$ with a ruler and compasses.
1. Draw a ray with endpoint $V$.
2. From $V$ draw an arc that intersects the ray at the point $P$.
3. With the same radius draw an arc from $P$; the arcs intersect at the point $Q$ and the angle $PVQ$ measures $60^\circ$.
4. From $P$ and $Q$ draw arcs of equal radius that intersect at the point $T$.
5. The ray $VT$ halves the angle $PVQ$: the angle $PVT$ measures $30^\circ$.
> First you need an angle of $60^\circ$ (the equilateral triangle $VPQ$), then its bisector.

<<RACUN
vrednost: 4*sqrt(3)/2 | 3.46
vrednost: 5-2 | 3
vrednost: sqrt(3^2+(2*sqrt(3))^2) | 4.58
vrednost: sqrt(27)-sqrt(7) | 2.55
vrednost: sqrt(27)+sqrt(7) | 7.84
vrednost: sqrt(10^2-5^2) | 8.66
vrednost: sqrt(8^2-5^2) | 6.24
vrednost: sqrt(75)-sqrt(39) | 2.42
vrednost: sqrt(75)+sqrt(39) | 14.91
vrednost: 2*sqrt(39) | 12.49
vrednost: 10/2 | 5
vrednost: (5^2+3^2-7^2)/(2*5*3) | -0.5
vrednost: 9-4 | 5
vrednost: 3^2+4^2 | 25
vrednost: 2*(3*4/2)/5 | 2.4
vrednost: 9+4-1 | 12
vrednost: 8/2 | 4
vrednost: 60+45 | 105
vrednost: sqrt(5^2-3^2) | 4
vrednost: 4-3 | 1
vrednost: 3+4 | 7
vrednost: sqrt(1^2+3^2) | sqrt(10)
vrednost: sqrt(7^2+3^2) | sqrt(58)
vrednost: sqrt(8^2/2) | 4*sqrt(2)
vrednost: sqrt((2*sqrt(10))^2-32) | 2*sqrt(2)
vrednost: 4*sqrt(2)-2*sqrt(2) | 2*sqrt(2)
vrednost: 4*sqrt(2)+2*sqrt(2) | 6*sqrt(2)
vrednost: sqrt((8-2)^2+2^2) | 2*sqrt(10)
>>

:::simboli
a, b, c | sides of the triangle ($a = \lvert BC \rvert$, $b = \lvert AC \rvert$, $c = \lvert AB \rvert$) | | cm | for a parallelogram and a trapezium $a = \lvert AB \rvert$, $b = \lvert BC \rvert$, $c = \lvert CD \rvert$
\alpha, \beta, \gamma | interior angles of the triangle at $A$, $B$, $C$ | | °
v_c | altitude to the side $c$ | | cm
t_c | median to the side $c$ | | cm
R | radius of the circumscribed circle | | cm
k | circle; $k(B, a)$ has centre $B$ and radius $a$ | | 
A, B, C | vertices of the triangle | | 
D | foot of the perpendicular from $B$ to the arm; for a quadrilateral a vertex | | 
d | distance of the point $B$ from the arm of the angle | | cm | for $\alpha = 30^\circ$ we have $d = \frac{c}{2}$, for $\alpha = 45^\circ$ we have $d = \frac{c\sqrt{2}}{2}$; for the trapezium $d$ is the leg $AD$
e | diagonal $AC$ of the parallelogram | | cm
v | height of the trapezium | | cm
C_1, C_2 | intersections of the arm and the circle $k(B, a)$ | | 
p | parallel to $AB$ at a distance $v_c$ | | 
:::
