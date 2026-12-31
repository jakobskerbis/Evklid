---
izvirnik: 831ab72f2f4e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Maja trains in volleyball. Before a match she helps the coach get the sports hall ready; the hall has the shape of a cuboid. The coach would like to hang a climbing rope from the ceiling so that it hangs exactly vertically, and asks: “How much rope do we need to reach the floor?”

Meanwhile Maja's teammate Žan points to the ceiling: “The edge of the ceiling above the basket and the white line on the floor along the long wall never cross. So they are parallel.” Maja is not convinced. The line runs along the hall, while the edge runs across it, high up under the ceiling.

Who is right? And how do you measure the distance from a point on the ceiling to the floor, when the floor is a whole surface and not a single point? Both questions are answered by geometry in space. You will also need it for prisms, cylinders and pyramids, which come after this topic.

## Razlaga

**A tempting idea.** In a plane, two lines either intersect or are parallel. That is why Žan's conclusion looks correct. But in space there is a third possibility.

Take a cube $ABCDEFGH$. The bottom face is $ABCD$, the top face $EFGH$; the point $E$ is above $A$, $F$ above $B$, $G$ above $C$ and $H$ above $D$. The edges $AB$ (front bottom) and $CG$ (back right, vertical) do not intersect. But they are not parallel either: $AB$ lies horizontally, $CG$ stands vertically. There is no plane in which both of them lie. We call two such lines **skew**.

We compare **two lines in space** with two questions: do they have a common point, and do they lie in the same plane?

| lines | common point | same plane | position |
|---|---|---|---|
| $AB$, $BC$ | $B$ | yes | intersecting |
| $AB$, $DC$ | none | yes | parallel |
| $AB$, $CG$ | none | no | skew |

So parallel lines must meet **two** conditions: they lie in the same plane and have no common point (or they coincide). Žan's ceiling edge and the line on the floor have no common point, but they point in different directions and are at different heights. They are skew.

:::premisli
In the drawing of the cube the line segments $BG$ and $CF$ cross at one point. Predict: are the lines $BG$ and $CF$ in space intersecting or skew?
---
Intersecting. Both are diagonals of the side face $BCGF$, so they lie in the same plane and intersect at its centre. For $DC$ and $BF$, however, the crossing in the drawing is only an appearance, because they do not lie in the same plane.
:::

**How we determine a plane.** A plane is determined exactly by three points that do not lie on the same line. It is determined just as well by a line and a point outside it, by two intersecting lines or by two different parallel lines.

**A point and a line, a point and a plane.** Here only two positions are possible: the point lies on the line (in the plane) or it does not. The point $E$ lies in the plane $EFGH$, but the point $A$ does not.

**A line and a plane** have three possible positions:

- a line **lies** in a plane if two of its points lie in it ($EF$ lies in $EFGH$);
- a line is **parallel** to a plane if they have no common point ($EF$ and $ABCD$);
- a line **pierces** a plane at one point, the **piercing point** ($AE$ pierces $ABCD$ at the point $A$).

**Two planes** are parallel or they intersect in a line, which we call the **line of intersection**. The planes $ABCD$ and $EFGH$ are parallel, the planes $ABCD$ and $BCGF$ intersect in the line $BC$.

**A second tempting idea: perpendicular to a plane.** The diagonal $AF$ of the front face is perpendicular to the edge $AD$, which lies in the floor $ABCD$. Is $AF$ therefore perpendicular to the floor? No: it makes an angle of $45^\circ$ with the edge $AB$, so it is slanted. One perpendicular line in the plane is not enough.

The rule: a line that pierces a plane is **perpendicular to the plane** if it is perpendicular to **two different lines** of this plane through the piercing point. Then it is perpendicular to every line of the plane through the piercing point. The edge $AE$ is perpendicular to $AB$ and to $AD$, so it is perpendicular to the plane $ABCD$.

:::premisli
Why is one perpendicular line in the plane not enough, while two are?
---
We can “turn” the perpendicular around one line like a door around its hinges, and it stays perpendicular to it while tilting. A second perpendicular line in another direction stops this turning, so only one position is left.
:::

**Distance of a point from a plane.** From the point $T$ we drop a perpendicular to the plane. The piercing point of the perpendicular is the **orthogonal projection** $T'$ of the point $T$ (we also call it the foot of the perpendicular). The distance of the point $T$ from the plane is the length of the line segment $TT'$. Every other line segment from $T$ to the plane is slanted and longer, because it is the hypotenuse of a right-angled triangle with a shorter side $TT'$.

In the simulation below, “Points, lines and planes in a cube”, choose the mode “Distance from a plane” and the plane $ABCD$. Where will the foot of the perpendicular from the point $G$ be and what will the distance be? Answer before you choose $G$. The simulation shows the foot $C$ and the distance, equal to the edge of the cube.

## Rešeni primeri

### Example 1 (easier): the position of two edges of a cube

In the cube $ABCDEFGH$ determine the relative position of the lines: $EH$ and $HG$, $EF$ and $DC$, $BF$ and $DH$, $AD$ and $FG$, $EF$ and $CG$.

**Podatki:** cube $ABCDEFGH$ (top face $EFGH$ above the bottom face $ABCD$), five pairs of lines
**Iščemo:** for each pair: intersecting, parallel or skew

:::formula
Exactly one common point $\Rightarrow$ intersecting. No common point and in the same plane $\Rightarrow$ parallel. No common point and not in the same plane $\Rightarrow$ skew.
:::

**Rešitev:**

1. $EH$ and $HG$ have a common point $H$: intersecting.
2. $EF$ and $DC$ lie in the plane $EFCD$, which cuts the cube diagonally, and have no common point: parallel.
3. $BF$ and $DH$ are vertical edges and lie in the plane $BDHF$: parallel.
4. $AD$ and $FG$ lie in the plane $ADGF$ and point in the same direction: parallel.
5. $EF$ is a horizontal edge at the top, $CG$ a vertical edge at the back. They have no common point and there is no plane that contains both: skew.

Answer: the first pair is intersecting, the second, third and fourth are parallel, the last pair is skew.

### Example 2: a sports hall as a cuboid

A sports hall is a cuboid $ABCDEFGH$: floor $ABCD$, ceiling $EFGH$, wall with the goal $ABFE$. A climbing rope hangs vertically from the point $V$ on the ceiling to the floor. Determine the position of: (a) the rope and the floor, (b) the edge $EF$ and the floor, (c) the edge $AB$ and the floor, (d) the ceiling and the floor, (e) the floor and the wall $ABFE$.

**Podatki:** cuboid $ABCDEFGH$, vertical rope from the point $V$ on the ceiling
**Iščemo:** five relative positions of lines and planes

:::formula
A line and a plane: it lies in it, is parallel to it or pierces it. Two planes: parallel or intersecting in a line of intersection.
:::

**Rešitev:**

1. (a) The vertical rope is parallel to the edge $AE$. This edge is perpendicular to $AB$ and $AD$, so to the floor. Hence the rope, which pierces the floor, is also perpendicular to it.
2. (b) The edge $EF$ lies in the ceiling and never reaches the floor: parallel to the floor.
3. (c) Both points $A$ and $B$ lie in the floor, so the edge $AB$ lies in the plane of the floor.
4. (d) The ceiling and the floor have no common point: parallel planes.
5. (e) The floor and the wall with the goal meet along the edge $AB$: they intersect, and the line of intersection is $AB$.

Answer: the rope pierces the floor at right angles, $EF$ is parallel to the floor, $AB$ lies in the floor, the ceiling and the floor are parallel, the floor and the wall intersect in $AB$.

### Example 3 (harder): a die cut along a diagonal

A die $ABCDEFGH$ has edge $a = 2\,\text{cm}$. We cut the die along the plane $ACGE$. What is the distance of the vertex $B$ from this plane?

**Podatki:** edge $a = 2\,\text{cm}$, plane $ACGE$, point $B$
**Iščemo:** the distance $d$ of the point $B$ from the plane $ACGE$

:::formula
Diagonal of a square (Pythagoras' theorem): $e = a\sqrt{2}$. The distance is the length of the perpendicular from the vertex to the centre of the square, that is half of the diagonal: $d = \dfrac{e}{2}$.
:::

**Rešitev:**

1. The diagonals of the square $ABCD$ intersect at right angles at the centre $S$. So $BS$ is perpendicular to the line $AC$, which lies in the plane $ACGE$.
2. Through $S$ there is also a vertical line in the plane $ACGE$ (parallel to $AE$). It is perpendicular to the floor, so also to $BS$.
3. $BS$ is perpendicular to two intersecting lines of the plane through $S$. So it is perpendicular to the plane, and $S$ is the foot of the perpendicular.
4. Length of the diagonal $BD$:

$$e = 2\sqrt{2} \approx 2.83\,\text{cm}$$

5. The distance $d = BS$ is half of the diagonal:

$$d = \sqrt{2} \approx 1.41\,\text{cm}$$

Answer: the vertex $B$ is approximately $1.41\,\text{cm}$ from the plane of the cut.

### Example 4: your turn

A sports hall is a cuboid $ABCDEFGH$ with length $AB = 30\,\text{m}$, width $BC = 18\,\text{m}$ and height $AE = 7\,\text{m}$. A lamp is in the corner of the ceiling, at the point $G$. How far is it from the floor and how far from the wall with the goal $ABFE$?

**Podatki:** $AB = 30\,\text{m}$, $BC = 18\,\text{m}$, $AE = 7\,\text{m}$, point $G$
**Iščemo:** the distance of $G$ from the plane $ABCD$ and from the plane $ABFE$

:::formula
The distance of a point from a plane is the length of the perpendicular from the point to its foot.
:::

**Rešitev:**

1. The edge $GC$ is vertical, so it is perpendicular to the floor. The foot is $C$, the distance to the floor is $GC = AE = 7\,\text{m}$.
2. For the wall $ABFE$ find the edge from $G$ that is perpendicular to this wall, and read off its length.

:::premisli
Which edge is it and what is the distance?
---
The edge $GF$: it is parallel to $BC$, which is perpendicular to $AB$ and to $BF$. The foot is $F$, the distance is $GF = BC = 18\,\text{m}$.
:::

## Pogoste napake

- **“They do not cross, so they are parallel.”** This is true only in a plane. In space also check whether the lines lie in the same plane. The edges $AB$ and $CG$ have no common point, but they are skew.
- **One perpendicular is enough.** The diagonal $AF$ is perpendicular to $AD$ in the floor, and yet it is not perpendicular to the floor. To be perpendicular to a plane, a line must be perpendicular to two different lines of the plane through the piercing point.
- **A slanted line segment instead of the perpendicular.** The distance of a point from a plane is not the length of just any line segment to the plane, for example to some vertex. You have to look for the perpendicular; every slanted line segment is longer.
- **Trusting the drawing.** In a flat drawing of a cube two skew edges can “cross”. A crossing in the picture does not mean a common point in space. Check whether there is a plane that contains both lines.
- **Three points always determine a plane.** Only if they do not lie on the same line. Infinitely many planes pass through three points on one line.

## Povzetek

- Two lines in space: intersecting (one common point), parallel (same plane, no common point, or coinciding), skew (not in the same plane, no common point).
- A plane is determined by: three points that are not on the same line, a line and a point outside it, two intersecting lines or two different parallel lines.
- A line and a plane: the line lies in the plane, is parallel to it or pierces it at the piercing point.
- Two planes: parallel, or intersecting in a line of intersection.
- A line is perpendicular to a plane if it is perpendicular to two different lines of the plane through the piercing point.
- The distance of a point from a plane is the length of the perpendicular to its foot (the orthogonal projection); it is the shortest line segment from the point to the plane.

## Drugače: Kot zgodba

A spider sits in the corner of a room under the ceiling. It thinks there is a fly on the floor below, so it lowers itself straight down on a thread. The thread is taut, because the spider's weight pulls on it, and it hangs perpendicular to the floor. The spider lands exactly below its starting point, at the foot of the perpendicular. The length of the thread is the distance of the corner from the floor.

The fly is already at the door by then. If the spider climbed along a slanted thread to reach it, it would need a longer thread: the slanted thread, the vertical thread and the distance along the floor form a right-angled triangle, and the slanted thread is its hypotenuse.

When the spider climbs back up, it notices that its vertical thread and the edge between the ceiling and the opposite wall have no common point. But they are not parallel, since the thread hangs vertically and the edge runs horizontally. This pair is skew.

## Drugače: Korak za korakom s številkami

Take a cuboid with edges $AB = 4\,\text{cm}$, $BC = 3\,\text{cm}$ and $AE = 2\,\text{cm}$ and the point $H$ (above $D$).

1. The plane $ABCD$: from $H$ the edge $HD$ goes down, perpendicular to the floor. The distance is $HD = 2\,\text{cm}$.
2. The plane $BCGF$ (the right wall): from $H$ the edge $HG$ goes towards it, parallel to $AB$. The distance is $HG = 4\,\text{cm}$.
3. The plane $ABFE$ (the front wall): from $H$ the edge $HE$ goes towards it, parallel to $BC$. The distance is $HE = 3\,\text{cm}$.
4. The planes $ADHE$, $DCGH$ and $EFGH$ contain the point $H$, so the distance to them is $0\,\text{cm}$.

The same procedure at every step: find the line segment from the point that is perpendicular to the plane, and read off its length.

## Preveri se

? Which pair of edges of the cube $ABCDEFGH$ does not belong with the others?
- $AB$ and $DC$
~ These edges lie in the face $ABCD$ and have no common point, so they are parallel like most of the pairs.
- $EF$ and $HG$
~ They lie in the face $EFGH$ and have no common point: parallel.
- $AE$ and $CG$
~ Both are vertical and lie in the plane $ACGE$: parallel.
+ $AB$ and $CG$
> The first three pairs are parallel. $AB$ and $CG$ have no common point and do not lie in the same plane, so they are skew.

? A cube has edge $5\,\text{cm}$. What is the distance of the vertex $H$ from the plane $BCGF$?
- $7.07\,\text{cm}$
~ This is the length of the diagonal $HC$, a slanted line segment to the plane. The distance is the length of the perpendicular.
+ $5\,\text{cm}$
- $2.5\,\text{cm}$
~ Half of the edge is the distance of the centre of the cube from a face, but the vertex $H$ is a whole edge away from it.
> The edge $HG$ is perpendicular to the face $BCGF$, and the foot is $G$. The distance is equal to the edge, $5\,\text{cm}$.

? A stick stands in the ground and is perpendicular to two different lines of the ground through its piercing point. What follows from this?
- It is perpendicular only to these two lines, perhaps not to others.
~ Two different lines of the plane through the piercing point are enough: it follows that it is perpendicular to all the lines of the plane through this point.
+ The stick is perpendicular to the ground, so to every line of the ground through the piercing point.
- Nothing; to know that it is perpendicular to the ground we must check all the lines of the ground.
~ We cannot check all the lines, which is why there is the two-line rule. Being perpendicular to two different lines is enough.
> This is the rule for a line perpendicular to a plane: two different lines of the plane through the piercing point are enough.

? A pupil solves a problem about the cube $ABCDEFGH$. (1) The edges $BC$ and $EH$ have no common point. (2) So they are parallel. (3) The edges $AB$ and $FG$ have no common point. (4) So they are parallel. Which step is wrong?
- Step (2)
~ $BC$ and $EH$ lie in the plane $BCHE$, so the conclusion is correct here.
- Step (3)
~ $AB$ is at the bottom front, $FG$ at the top right; they really have no common point.
+ Step (4)
- None
~ $AB$ and $FG$ do not lie in the same plane, so they cannot be parallel.
> $AB$ and $FG$ have no common point and do not lie in the same plane, so they are skew. For $BC$ and $EH$ there is the plane $BCHE$, so they are parallel.

? At a match a photographer sets up a stand with three legs on uneven ground. Why does the stand not wobble, while a chair with four legs can?
+ Three points that do not lie on the same line always determine one plane, but a fourth point does not necessarily lie in it.
- Because a tripod is lighter than a chair.
~ Weight does not decide whether an object wobbles. What decides is whether all the legs lie in the same plane at once.
- Because the legs of a tripod are perpendicular to the ground.
~ The legs of a tripod are slanted. What matters are the three points where they touch the ground.
> The tips of three legs always lie in one plane. Four tips lie in the same plane only if the ground and the legs match exactly.

:::simboli
a | edge of the cube | | cm
e | diagonal of the square $ABCD$ (line segment $BD$) | e = a\sqrt{2} | cm
d | distance of the point $B$ from the plane $ACGE$ | d = \frac{e}{2} | cm
:::
