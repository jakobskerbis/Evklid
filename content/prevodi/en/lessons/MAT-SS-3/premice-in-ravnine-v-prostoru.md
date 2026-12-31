---
izvirnik: 42e902af8371
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Before a vaccination into the upper arm, a nurse holds the needle upright against the skin. Before she inserts it, she looks at the needle from the front and then from the side as well. Only when it is upright in both views is it really perpendicular to the skin.

A second scene: a physiotherapist is setting up a drip stand beside a bed. With a spirit level he checks the pole first in one direction, then turns the stand through a quarter of a circle and checks once more.

The scenes are different, the idea is the same. We picture the surface (skin, floor) as a **plane**, and the needle or pole as a **line**. To know that a line is perpendicular to a plane, we have to check in **two** directions; one is not enough. Why this is so, and how we measure the angle when the needle is not upright (for a subcutaneous injection it is inclined at approximately $45^\circ$), is what this lesson tells you.

## Razlaga

**1. The model: a cube.** We find all the positions of lines and planes in space on the cube $ABCDEFGH$. The bottom face is $ABCD$, the top one $EFGH$; the vertex $E$ lies above $A$, $F$ above $B$, $G$ above $C$ and $H$ above $D$. The edges that we cannot see from the front are drawn dashed.

:::risba skica
opis: Cube ABCDEFGH in oblique projection. At the bottom front are A on the left and B on the right, at the bottom back D on the left and C on the right. Above them are E, F, G, H. The edges AD, DC and DH are dashed because they are hidden.
območje: 0; 0 .. 7; 6,5
enota: 40
črta: 0,5; 0,5 -> 4,5; 0,5 -> 4,5; 4,5 -> 0,5; 4,5 -> 0,5; 0,5 | modra
črta: 4,5; 0,5 -> 6,1; 1,7 -> 6,1; 5,7 -> 4,5; 4,5 | modra
črta: 0,5; 4,5 -> 2,1; 5,7 -> 6,1; 5,7 | modra
črta: 0,5; 0,5 -> 2,1; 1,7 -> 6,1; 1,7 | modra črtkano
črta: 2,1; 1,7 -> 2,1; 5,7 | modra črtkano
točka: 0,5; 0,5 | A | pod levo
točka: 4,5; 0,5 | B | pod desno
točka: 6,1; 1,7 | C | desno
točka: 2,1; 1,7 | D | nad desno
točka: 0,5; 4,5 | E | levo
točka: 4,5; 4,5 | F | pod desno
točka: 6,1; 5,7 | G | nad
točka: 2,1; 5,7 | H | nad
:::

**2. Relative position of two lines.** In a plane two lines either intersect or are parallel. In space there is a third possibility: the lines have no common point, but are not parallel. We call such lines **skew**; they do not lie in any common plane. In the table “Points” is the number of common points, and “Plane” tells you whether the lines lie in the same plane.

| Position | Points | Plane |
|---|---|---|
| intersecting | $1$ | yes |
| parallel | $0$ | yes |
| skew | $0$ | no |

On the cube $AB$ and $BC$ intersect, $AB$ and $HG$ are parallel, and $AB$ and $CG$ are skew.

We measure the angle between skew lines by moving one of them parallel to itself so that it intersects the other. The line $CG$ is parallel to $BF$, which is perpendicular to $AB$. So $AB$ and $CG$ are **perpendicular skew lines**.

In the simulation below (“Edges and faces of solids”) choose a prism with $4$ vertices of the base and drag to rotate it. Find an edge of the bottom base and a lateral edge that do not intersect and are not parallel: such edges are skew.

**3. A line and a plane, two planes.** A line can lie in a plane (the edge $AB$ in the face $ABCD$), intersect it in one point (the edge $AE$ intersects $ABCD$ in $A$) or be parallel to it (the edge $EF$ and the face $ABCD$). Two planes are parallel ($ABCD$ and $EFGH$) or intersect in a line ($ABCD$ and $BCGF$ in the line $BC$).

**4. A line perpendicular to a plane.** A line is **perpendicular to a plane** if it is perpendicular to every line of that plane. We cannot check all the lines, so we use a criterion: it is enough that it is perpendicular to **two intersecting** lines of the plane. The edge $AE$ is perpendicular to $AB$ and to $AD$, so it is perpendicular to the whole face $ABCD$. So it is also perpendicular to the diagonal $BD$, although it does not intersect it.

Two planes are perpendicular if one contains a line that is perpendicular to the other. The face $ABFE$ contains $AE$, so $ABFE \perp ABCD$.

:::premisli
Why is one line not enough? On the cube find a line through $A$ that does not lie in the face $ABCD$ and is perpendicular to $AD$, but is not perpendicular to the face $ABCD$.
---
The diagonal $AF$. The edge $AD$ is perpendicular to $AB$ and to $AE$, hence to the face $ABFE$, so it is perpendicular to every line in it, including $AF$. But $AF$ is inclined to the floor at $45^\circ$. In the same way the needle could be upright in the view from the front, but tilted sideways.
:::

**5. Orthogonal projection.** From a point $T$ we drop a perpendicular to the plane; its foot $T'$ is the **orthogonal projection** of the point $T$. We get the projection of a line by projecting two of its points and joining them. The projection of the vertex $G$ onto the face $ABCD$ is $C$, so the projection of the space diagonal $AG$ is the face diagonal $AC$. If a line is perpendicular to the plane, its projection is a single point.

**The angle between a line and a plane** is the angle between the line and its orthogonal projection. It lies between $0^\circ$ (the line is parallel to the plane or lies in it) and $90^\circ$ (the line is perpendicular to the plane). Let one endpoint of a line segment lie in the plane. The line segment of length $l$, its projection $p$ and the distance $v$ of the other endpoint from the plane form a right-angled triangle with the right angle at the foot of the perpendicular:

$$\sin\varphi = \frac{v}{l}$$

$$\cos\varphi = \frac{p}{l}$$

$$\tan\varphi = \frac{v}{p}$$

From $p = l \cos\varphi$ you can see that the projection is never longer than the line segment.

:::premisli
Predict: which is steeper relative to the face $ABCD$, the diagonal $AF$ of a lateral face or the space diagonal $AG$?
---
The diagonal $AF$. Both rise by $a$; the projection of $AF$ is the edge $AB$ of length $a$, while the projection of $AG$ is the longer diagonal $AC = a\sqrt{2}$. For $AF$ we have $\tan\varphi = 1$, so $45^\circ$; for $AG$ the angle is smaller, about $35^\circ$ (Example 2).
:::

**6. Sets of points in space (Higher Level).** For a circle you described the points by a condition on distance. In space the same conditions give surfaces:

- Equidistant from the points $A$ and $B$: in a plane the perpendicular bisector of the line segment $AB$, in space the **perpendicular bisector plane** of the line segment $AB$.
- At a distance $r$ from the point $S$: in a plane a circle, in space a **sphere** (as a surface).
- At a distance $r$ from the line $q$: in a plane two parallel lines, in space a **cylindrical surface** with axis $q$.

(Higher Level) The perpendicular bisector plane passes through the midpoint of the line segment and is perpendicular to it. When a tumour is irradiated, the doctor determines the region of points that are at most $r$ from the centre of the tumour: this is a ball (a solid sphere), and its boundary is a sphere.

## Rešeni primeri

### Example 1 (easier): positions on a cube

In the cube $ABCDEFGH$ determine the relative position of: (a) the lines $EH$ and $BC$, (b) the lines $EH$ and $CG$, (c) the line $EG$ and the plane $ABCD$, (d) the planes $ABFE$ and $DCGH$.

**Podatki:** cube $ABCDEFGH$, base $ABCD$, $E$ above $A$, $F$ above $B$, $G$ above $C$, $H$ above $D$
**Iščemo:** the relative positions of the four pairs

:::formula
Distinct lines: a common point $\Rightarrow$ intersecting; no common point and in the same plane $\Rightarrow$ parallel; otherwise skew.
:::

**Rešitev:**

1. (a) $EH \parallel AD$ and $AD \parallel BC$, so $EH \parallel BC$: the lines are parallel. Both lie in the plane $BCHE$.
2. (b) $EH$ lies in the top face, and $CG$ intersects it only in $G$, which is not on $EH$. There is no common point and the directions are different: skew. Because $CG \parallel DH$ and $DH \perp EH$, they are perpendicular skew lines.
3. (c) All the points of $EG$ are one edge $a$ above the face $ABCD$, so $EG$ does not reach the plane $ABCD$: the line is parallel to the plane.
4. (d) The faces are opposite faces of the cube: the planes are parallel.
5. Answer: (a) parallel, (b) perpendicular skew lines, (c) parallel, (d) parallel.

### Example 2: the angle between a space diagonal and the base

A cube has edge $a = 6\,\mathrm{cm}$. Calculate the angle between the space diagonal $AG$ and the base $ABCD$.

**Podatki:** $a = 6\,\mathrm{cm}$
**Iščemo:** the angle $\varphi$ between $AG$ and the plane $ABCD$

:::formula
The projection of the space diagonal is the face diagonal $d = a\sqrt{2}$; $\tan\varphi = \dfrac{a}{d}$
:::

**Rešitev:**

1. The orthogonal projection of the point $G$ onto $ABCD$ is $C$, because $CG \perp ABCD$. The projection of the diagonal $AG$ is $AC$.
2. The triangle $ACG$ has a right angle at $C$. We draw it in its true size:

:::risba skica
opis: Right-angled triangle ACG. The side AC is horizontal and measures a√2, the side CG is vertical and measures a, the hypotenuse AG is the space diagonal. The right angle is at C, the angle φ is at A.
območje: 0; 0 .. 7; 5,4
enota: 40
lik: 0,5; 0,5 -> 6,16; 0,5 -> 6,16; 4,5 | modra zaprto
pravikot: 6,16; 0,5 | 0,5; 0,5 | 6,16; 4,5
točka: 0,5; 0,5 | A | levo
točka: 6,16; 0,5 | C | desno
točka: 6,16; 4,5 | G | desno
napis: 3,3; 0,5 | d = a√2 | pod
napis: 6,16; 2,5 | a | desno
napis: 1,7; 0,8 | φ | desno
:::

3. The face diagonal: $d = 6\sqrt{2} \approx 8.49\,\mathrm{cm}$.
4. $\tan\varphi = \dfrac{6}{6\sqrt{2}} = \dfrac{1}{\sqrt{2}} \approx 0.707$, so $\varphi \approx 35.26^\circ$.
5. As a check: the space diagonal $AG$ measures $D = \sqrt{d^2 + a^2} = \sqrt{72 + 36} = 6\sqrt{3} \approx 10.39\,\mathrm{cm}$ and $\sin\varphi = \dfrac{6}{6\sqrt{3}} \approx 0.577$, which again gives $35.26^\circ$.
6. Answer: the space diagonal makes an angle of approximately $35.26^\circ$ ($35^\circ 16'$) with the base. The edge $a$ cancelled out, so the angle is the same for every cube.

### Example 3 (harder): the angle of a needle in an injection

The tip of the needle must be $8\,\mathrm{mm}$ below the skin. The needle is $16\,\mathrm{mm}$ long and the nurse inserts it all the way. At what angle to the skin must she insert it? How far from the insertion point is the point on the skin that lies exactly above the tip? Treat the skin as a plane.

**Podatki:** length of the needle $l = 16\,\mathrm{mm}$, depth of the tip $v = 8\,\mathrm{mm}$
**Iščemo:** the angle $\varphi$ between the needle and the skin, the length of the projection $p$

:::formula
$\sin\varphi = \dfrac{v}{l}$, then $p = l\cos\varphi$
:::

**Rešitev:**

1. The point on the skin above the tip is the orthogonal projection of the tip. The insertion point, the projection and the tip form a right-angled triangle with hypotenuse $l$.
2. $\sin\varphi = \dfrac{8}{16} = 0.5$, so $\varphi = 30^\circ$.
3. Projection of the needle: $p = 16 \cos 30^\circ \approx 13.86\,\mathrm{mm}$.
4. Answer: she must insert the needle at an angle of $30^\circ$; the point above the tip is approximately $13.9\,\mathrm{mm}$ from the insertion point.

### Example 4: your turn

A cuboid has the base $3\,\mathrm{cm} \times 4\,\mathrm{cm}$. Its space diagonal makes an angle of $60^\circ$ with the base. What is the height of the cuboid?

**Podatki:** $a = 3\,\mathrm{cm}$, $b = 4\,\mathrm{cm}$, $\varphi = 60^\circ$
**Iščemo:** the height $c$

:::formula
$d = \sqrt{a^2 + b^2}$, $\tan\varphi = \dfrac{c}{d}$
:::

**Rešitev:**

1. The projection of the space diagonal onto the base is the diagonal of the base.
2. $d = \sqrt{9 + 16} = 5\,\mathrm{cm}$.
3. From $\tan\varphi = \dfrac{c}{d}$ express $c$ and calculate it.

:::premisli
What is the height $c$?
---
$c = d\tan 60^\circ = 5\sqrt{3} \approx 8.66\,\mathrm{cm}$.
:::

## Pogoste napake

- **“Lines that do not intersect are parallel.”** This is true in a plane, but not in space: $AB$ and $CG$ do not intersect and are not parallel. Before you say “parallel”, check whether the lines lie in the same plane and have the same direction.
- **“One perpendicular is enough.”** The diagonal $AF$ is perpendicular to $AD$, but not to the face $ABCD$. The line must be perpendicular to two intersecting lines of the plane.
- **Wrong projection.** For the angle between $AG$ and $ABCD$ many people take the edge $AB$ instead of the diagonal $AC$ and get $\tan\varphi = 1$, so $45^\circ$. First find where the perpendicular from the upper endpoint lands ($G \to C$), then join.
- **“The projection is as long as the line segment.”** This holds only for a line segment parallel to the plane. Otherwise $p = l\cos\varphi$ is shorter, and at $90^\circ$ it is just a point.
- (Higher Level) **A plane picture in space.** The points equidistant from two points are not a perpendicular bisector (a line), but a perpendicular bisector plane; the points at a distance $r$ from a line are not two parallel lines, but a cylindrical surface.

## Povzetek

- **Two lines** in space intersect, are parallel or are skew.
- **Skew** lines have no common point and do not lie in a common plane.
- A line is **perpendicular to a plane** if it is perpendicular to two intersecting lines of the plane; then it is perpendicular to every line of the plane.
- **Two planes** are parallel or intersect in a line.
- Two planes are **perpendicular** if one contains a perpendicular to the other.
- **The orthogonal projection** of a point is the foot of the perpendicular.
- **The angle between a line and a plane** is the angle between the line and its projection.

In the right-angled triangle line segment $l$ – projection $p$ – distance $v$:

$$\sin\varphi = \frac{v}{l},\quad \cos\varphi = \frac{p}{l}$$

$$\tan\varphi = \frac{v}{p}$$

- The space diagonal of a cube makes an angle $\approx 35.26^\circ$ with the base, whatever the edge.

**Equidistant points** (Higher Level):

| From | Surface |
|---|---|
| two points | perpendicular bisector plane |
| a point | sphere |
| a line | cylindrical surface |

## Ponovitev

**Formule**
- line $\perp$ plane $\iff$ line $\perp$ two intersecting lines of the plane (learn by heart)
- line segment $l$, projection $p$, distance $v$ of the endpoint from the plane: $\sin\varphi = \frac{v}{l}$, $\cos\varphi = \frac{p}{l}$, $\tan\varphi = \frac{v}{p}$ (learn by heart)
- projection: $p = l\cos\varphi$ (learn by heart)

**Postopek**
1. Sketch the solid and mark the line and the plane.
2. Drop a perpendicular from the upper endpoint to the plane and find its foot.
3. Join the foot to the point where the line meets the plane: this is the projection.
4. In the right-angled triangle line segment–projection–distance calculate the missing sides.
5. Calculate the angle $\varphi$ with $\sin$, $\cos$ or $\tan$.

**Pazi na**
- Lines that do not intersect may be skew: check whether they lie in the same plane.
- One perpendicular is not enough: the line must be perpendicular to two intersecting lines of the plane.
- The projection of $AG$ onto $ABCD$ is the diagonal $AC$, not the edge $AB$: first find the foot of the perpendicular ($G \to C$).

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

A regular square pyramid has base edge $6\,\mathrm{cm}$ and lateral edge $6\,\mathrm{cm}$. Calculate the angle between a lateral edge and the plane of the base.

**Rešitev:**

1. The apex of a regular pyramid projects orthogonally to the centre of the square, that is, to the intersection of the diagonals. So the orthogonal projection of a lateral edge is half the diagonal of the base.
2. The diagonal of the square measures $6\sqrt{2}\,\mathrm{cm}$, so the projection of a lateral edge is $p = 3\sqrt{2}\,\mathrm{cm}$.
3. The lateral edge $l = 6\,\mathrm{cm}$, its projection and the height of the pyramid form a right-angled triangle: $\cos\varphi = \dfrac{p}{l} = \dfrac{3\sqrt{2}}{6} = \dfrac{\sqrt{2}}{2}$, so $\varphi = 45^\circ$.
4. Answer: a lateral edge makes an angle of $45^\circ$ with the base.

**Točkovanje:** 1 mark for finding that the projection of a lateral edge is half the diagonal of the base, 1 mark for $p = 3\sqrt{2}\,\mathrm{cm}$, 1 mark for $\varphi = 45^\circ$.

### Question 2: shorter structured question, 7 marks, Paper 2 (calculator allowed)

The cuboid $ABCDEFGH$ has the base $ABCD$ and edges $AB = 12\,\mathrm{cm}$, $BC = 4\,\mathrm{cm}$ and $AE = 3\,\mathrm{cm}$; the vertices $E$, $F$, $G$, $H$ lie above $A$, $B$, $C$, $D$ respectively. Round the angles to the nearest hundredth of a degree.

a) Write down all the edges of the cuboid that are skew to the edge $AE$. (2 marks)
b) Calculate the angle between the space diagonal $AG$ and the plane $ABCD$. (2 marks)
c) Calculate the angle between the space diagonal $AG$ and the plane of the lateral face $ABFE$. (3 marks)

**Rešitev:**

1. a) The edge $AE$ is intersected by the edges $AB$, $AD$, $EF$ and $EH$; parallel to it are $BF$, $CG$ and $DH$. The remaining edges have no common point with $AE$ and are not parallel to it: $BC$, $CD$, $FG$ and $GH$.
2. b) The projection of the vertex $G$ onto the plane $ABCD$ is $C$, so the projection of the diagonal $AG$ is the diagonal $AC = \sqrt{12^2 + 4^2} = \sqrt{160} \approx 12.649\,\mathrm{cm}$.
3. b) In the right-angled triangle $ACG$ we have $\tan\varphi_1 = \dfrac{3}{\sqrt{160}} \approx 0.2372$, so $\varphi_1 \approx 13.342^\circ \approx 13.34^\circ$.
4. c) The edge $GF$ is perpendicular to $FB$ and to $FE$, which intersect and lie in the plane $ABFE$, so $GF$ is perpendicular to this plane. The projection of the vertex $G$ is $F$, the projection of the diagonal $AG$ is $AF$, and the distance of $G$ from the plane is $GF = BC = 4\,\mathrm{cm}$.
5. c) Space diagonal: $AG = \sqrt{12^2 + 4^2 + 3^2} = \sqrt{169} = 13\,\mathrm{cm}$.
6. c) $\sin\varphi_2 = \dfrac{4}{13} \approx 0.3077$, so $\varphi_2 \approx 17.920^\circ \approx 17.92^\circ$.
7. Answer: a) $BC$, $CD$, $FG$, $GH$; b) approximately $13.34^\circ$; c) approximately $17.92^\circ$.

**Točkovanje:** a) 2 marks for all four edges (1 mark for two or three correct edges with no wrong one); b) 1 mark for the projection $AC = \sqrt{160}\,\mathrm{cm}$, 1 mark for $\varphi_1 \approx 13.34^\circ$; c) 1 mark for the justification that the projection of the vertex $G$ is the point $F$, 1 mark for $AG = 13\,\mathrm{cm}$, 1 mark for $\varphi_2 \approx 17.92^\circ$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The cube $ABCDEFGH$ has edge $4\,\mathrm{cm}$, base $ABCD$ and vertices $E$, $F$, $G$, $H$ above $A$, $B$, $C$, $D$ respectively. The point $S$ is the centre of the base.

a) Justify that the line $BD$ is perpendicular to the plane $ACGE$. (3 marks)
b) Describe the set of all points in space that are equidistant from all four vertices of the base $A$, $B$, $C$ and $D$, and justify your answer. (2 marks)
c) Describe the set of all points in space that are $4\,\mathrm{cm}$ from the line $AE$. Which vertices of the cube lie in this set? (2 marks)
d) Calculate the angle between the diagonal $BG$ of the lateral face $BCGF$ and the plane $ACGE$. (3 marks)

**Rešitev:**

1. a) The diagonals of the square $ABCD$ are perpendicular, so $BD \perp AC$.
2. a) The edge $AE$ is perpendicular to the plane $ABCD$, so it is perpendicular to every line in it, including $BD$.
3. a) The line $BD$ is perpendicular to two intersecting lines $AC$ and $AE$ of the plane $ACGE$, so it is perpendicular to the whole plane.
4. b) The points equidistant from $B$ and $D$ form the perpendicular bisector plane of the line segment $BD$: the plane through the midpoint $S$ perpendicular to $BD$. The plane $ACGE$ passes through $S$ and by a) is perpendicular to $BD$, so this is the plane $ACGE$. In the same way the points equidistant from $A$ and $C$ are in the perpendicular bisector plane $BDHF$ of the line segment $AC$.
5. b) The required points lie in both planes, so on their line of intersection: on the line through $S$ and the centre of the top face, which is perpendicular to the plane $ABCD$. Every point $X$ of this line really does satisfy the condition, because $XA^2 = XS^2 + SA^2$ and the distances $SA$, $SB$, $SC$, $SD$ are equal.
6. c) The points at a distance $4\,\mathrm{cm}$ from the line $AE$ form a cylindrical surface with axis $AE$ and radius $4\,\mathrm{cm}$.
7. c) The edges $AB$, $AD$, $EF$ and $EH$ are perpendicular to $AE$, so $B$, $D$, $F$ and $H$ are at a distance $4\,\mathrm{cm}$ from the line $AE$. The vertices $C$ and $G$ are at a distance $4\sqrt{2}\,\mathrm{cm}$, while $A$ and $E$ lie on the axis. The vertices in the set are $B$, $D$, $F$, $H$.
8. d) By a) we have $BS \perp ACGE$, so the projection of the vertex $B$ onto this plane is the point $S$. The vertex $G$ lies in the plane, so the projection of the line segment $BG$ is the line segment $SG$.
9. d) The distance of $B$ from the plane is $BS = \frac{1}{2} \cdot 4\sqrt{2} = 2\sqrt{2}\,\mathrm{cm}$, and the diagonal of the face is $BG = 4\sqrt{2}\,\mathrm{cm}$.
10. d) $\sin\varphi = \dfrac{BS}{BG} = \dfrac{2\sqrt{2}}{4\sqrt{2}} = \dfrac{1}{2}$, so $\varphi = 30^\circ$.
11. Answer: b) the line through $S$ perpendicular to the plane $ABCD$ (through the centres of the base and the top face); c) a cylindrical surface with axis $AE$ and radius $4\,\mathrm{cm}$; on it are $B$, $D$, $F$, $H$; d) $\varphi = 30^\circ$.

**Točkovanje:** a) 1 mark for $BD \perp AC$, 1 mark for $BD \perp AE$, 1 mark for the conclusion using the criterion of two intersecting lines; b) 1 mark for the perpendicular bisector planes $ACGE$ (of the line segment $BD$) and $BDHF$ (of the line segment $AC$), 1 mark for their line of intersection, the line through $S$ perpendicular to $ABCD$; c) 1 mark for the cylindrical surface with axis $AE$ and radius $4\,\mathrm{cm}$, 1 mark for the vertices $B$, $D$, $F$, $H$; d) 1 mark for the projection $SG$ (foot of the perpendicular $S$), 1 mark for $BS = 2\sqrt{2}\,\mathrm{cm}$ and $BG = 4\sqrt{2}\,\mathrm{cm}$, 1 mark for $\varphi = 30^\circ$.

### Oral question 1

:::premisli
Describe the possible relative positions of two lines in space and give an example of skew lines on a cube.
---
Two distinct lines in space intersect, are parallel or are skew. Intersecting lines have one common point; parallel lines have no common point and lie in the same plane. Skew lines have no common point and do not lie in any common plane. On the cube $ABCDEFGH$ with base $ABCD$, where $H$ is above $D$, the lines $AB$ and $DH$, for example, are skew.
:::

### Oral question 2

:::premisli
When is a line perpendicular to a plane, and why is one perpendicular in the plane not enough to check this?
---
A line is perpendicular to a plane if it is perpendicular to every line of that plane. By the criterion it is enough that it is perpendicular to two intersecting lines of the plane. One line is not enough, because a line can be perpendicular to one line of the plane and at the same time be inclined to the plane. In the cube $ABCDEFGH$ with base $ABCD$, where $E$ is above $A$ and $F$ above $B$, the face diagonal $AF$ is perpendicular to the base edge $AD$, but makes an angle of $45^\circ$ with the base. That is why we check perpendicularity in two different directions.
:::

### Oral question 3

:::premisli
Prove that the angle between the space diagonal of a cube and its base does not depend on the length of the edge.
---
The upper endpoint of the space diagonal projects orthogonally to the vertex below it, so the projection of the space diagonal is a face diagonal of length $a\sqrt{2}$. The space diagonal, its projection and the vertical edge of length $a$ form a right-angled triangle with the right angle at the foot of the perpendicular. The angle between the diagonal and the plane is the angle between the diagonal and its projection, so $\tan\varphi = \frac{a}{a\sqrt{2}} = \frac{1}{\sqrt{2}}$. The edge $a$ cancels out, so the angle is the same for every cube, approximately $35.26^\circ$.
:::

## Drugače: Z analogijo

- **Skew lines** are like a motorway and a road on an overpass. On the map they “cross”, but in reality a car never gets from one to the other. They are not parallel, but they do not intersect either.
- **An orthogonal projection** is like a shadow at noon, if the sun shone exactly vertically. The shadow of a stick is its projection onto the ground. An upright stick gives a shadow in the shape of a dot, a stick lying down gives a shadow of the same length.
- **The angle between a line and a plane** is like the angle between a stick and its shadow, not the angle between the stick and just any line on the ground. If you measured a tilted stick against another line, you would get a larger angle.

## Drugače: Iz vsakdanjega življenja

A hospital room is a cuboid.

- An edge where a wall and the floor meet and the vertical edge in the opposite corner of the room are skew lines.
- A drip stand is perpendicular to the floor because it is upright in two directions (from the front and from the side).
- The raised head section of a bed and the mattress are planes that intersect in a line, the hinge of the head section.
- The angle of a needle to the skin is the angle between a line and a plane: into a muscle approximately $90^\circ$, under the skin approximately $45^\circ$, into a vein about $25^\circ$. You calculate the depth of the tip as $v = l\sin\varphi$.
- In a CT scan the slices of the body are parallel planes, all perpendicular to the axis along which the table moves.

## Preveri se

? The picture shows the cube $ABCDEFGH$. What is the relative position of the lines $AB$ and $CG$, which are drawn thick?
:::risba skica
opis: Cube ABCDEFGH. The edge AB at the bottom front and the vertical edge CG at the back right are drawn thick. The hidden edges AD, DC and DH are dashed.
območje: 0; 0 .. 7; 6,5
enota: 40
črta: 4,5; 0,5 -> 4,5; 4,5 -> 0,5; 4,5 -> 0,5; 0,5 | modra
črta: 4,5; 0,5 -> 6,1; 1,7 | modra
črta: 6,1; 5,7 -> 4,5; 4,5 | modra
črta: 0,5; 4,5 -> 2,1; 5,7 -> 6,1; 5,7 | modra
črta: 0,5; 0,5 -> 2,1; 1,7 -> 6,1; 1,7 | modra črtkano
črta: 2,1; 1,7 -> 2,1; 5,7 | modra črtkano
črta: 0,5; 0,5 -> 4,5; 0,5 | oranžna debelo
črta: 6,1; 1,7 -> 6,1; 5,7 | oranžna debelo
točka: 0,5; 0,5 | A | pod levo
točka: 4,5; 0,5 | B | pod desno
točka: 6,1; 1,7 | C | desno
točka: 2,1; 1,7 | D | nad desno
točka: 0,5; 4,5 | E | levo
točka: 4,5; 4,5 | F | pod desno
točka: 6,1; 5,7 | G | nad
točka: 2,1; 5,7 | H | nad
:::
- Parallel.
~ Parallel lines have the same direction. $AB$ is horizontal, $CG$ is vertical.
- They intersect at a right angle.
~ They really are perpendicular ($CG \parallel BF \perp AB$), but they have no common point: $CG$ meets the bottom face only in $C$, which is not on $AB$.
+ Perpendicular skew lines.
> They have no common point and do not lie in the same plane, so they are skew. Because $CG$ is parallel to $BF$, which is perpendicular to $AB$, they are perpendicular skew lines.

? A physiotherapist slowly raises a patient's straight leg from the bed to the vertical position. What happens to the orthogonal projection of the leg onto the bed?
- It stays as long as the leg.
~ The projection is equally long only while the leg lies parallel to the bed. As it rises, $p = l\cos\varphi$ gets shorter.
- It gets longer.
~ The projection is never longer than the line segment, because $\cos\varphi \le 1$.
+ It gets shorter; in the vertical position it is just a point.
> $p = l\cos\varphi$: as the angle increases from $0^\circ$ to $90^\circ$, the cosine falls from $1$ to $0$. A vertical leg is perpendicular to the bed, so its projection is a single point.

? Put in order the steps for calculating the angle between the space diagonal $AG$ of a cuboid and the base $ABCD$.
1. Find the orthogonal projection of the vertex $G$ onto the base (this is $C$).
2. Establish that the projection of the diagonal $AG$ is the line segment $AC$.
3. Calculate $AC = \sqrt{a^2 + b^2}$ by Pythagoras' theorem.
4. In the right-angled triangle $ACG$ calculate $\tan\varphi = \frac{c}{AC}$.
> First the projection, only then the calculation: without steps 1 and 2 you do not know which line segment to take as the adjacent side.

? (no calculator) A cabinet beside a hospital bed has the shape of a cuboid with base $6\,\mathrm{dm} \times 8\,\mathrm{dm}$ and height $10\,\mathrm{dm}$. What angle (in degrees) does its space diagonal make with the base?
= 45 | 0
~ 51.3 | You took the edge $8\,\mathrm{dm}$ as the projection. The projection of the diagonal is the diagonal of the base, $\sqrt{36 + 64} = 10\,\mathrm{dm}$.
~ 59.0 | You took the edge $6\,\mathrm{dm}$ as the projection. The projection of the diagonal is the diagonal of the base, $10\,\mathrm{dm}$.
> The diagonal of the base is $\sqrt{6^2 + 8^2} = 10\,\mathrm{dm}$, the same as the height. So $\tan\varphi = \frac{10}{10} = 1$ and $\varphi = 45^\circ$.

? (Higher Level) How many vertices of the cube $ABCDEFGH$ lie on the perpendicular bisector plane of the line segment $AC$?
= 4 | 0
~ 2 | You found only $B$ and $D$, as if this were the perpendicular bisector in the plane $ABCD$. The perpendicular bisector plane is perpendicular to $AC$ and also extends upwards, so it contains $F$ and $H$ as well.
~ 0 | The vertices $B$ and $D$ are equidistant from $A$ and $C$ (the edge $a$), so they lie on the perpendicular bisector plane.
> The perpendicular bisector plane of the line segment $AC$ passes through its midpoint and is perpendicular to $AC$. This is the plane $BDHF$: the vertices $B$, $D$, $F$, $H$ are equidistant from $A$ and $C$.

<<RACUN
vrednost: 6*sqrt(2) | 8.49
vrednost: 6*sqrt(3) | 10.39
vrednost: atan(1/sqrt(2))*180/pi | 35.26
vrednost: asin(1/sqrt(3))*180/pi | 35.26
vrednost: asin(8/16)*180/pi | 30
vrednost: 16*cos(30°) | 13.86
vrednost: sqrt(3^2+4^2) | 5
vrednost: 5*tan(60°) | 8.66
vrednost: sqrt(6^2+8^2) | 10
vrednost: atan(10/10)*180/pi | 45
vrednost: atan(10/8)*180/pi | 51.3
vrednost: atan(10/6)*180/pi | 59.0
vrednost: 6*sqrt(2)/2 | 3*sqrt(2)
vrednost: acos(3*sqrt(2)/6)*180/pi | 45
vrednost: sqrt(12^2+4^2) | 12.649
vrednost: 3/sqrt(160) | 0.2372
vrednost: atan(3/sqrt(160))*180/pi | 13.34
vrednost: sqrt(12^2+4^2+3^2) | 13
vrednost: 4/13 | 0.3077
vrednost: asin(4/13)*180/pi | 17.92
vrednost: 4*sqrt(2)/2 | 2*sqrt(2)
vrednost: asin(2*sqrt(2)/(4*sqrt(2)))*180/pi | 30
>>

:::simboli
\varphi | angle between a line and a plane | \tan\varphi = \frac{v}{p} | ° | between $0^\circ$ and $90^\circ$
l | length of the line segment (needle) | | mm
v | distance of the endpoint from the plane (depth) | v = l\sin\varphi | mm
p | length of the orthogonal projection | p = l\cos\varphi | mm
a | edge of the cube or base edge of the cuboid | | cm
b | other base edge of the cuboid | | cm
c | height of the cuboid | c = d\tan\varphi | cm
d | diagonal of the base | d = \sqrt{a^2 + b^2} | cm | for a cube $d = a\sqrt{2}$
D | space diagonal | D = \sqrt{d^2 + a^2} | cm
:::
