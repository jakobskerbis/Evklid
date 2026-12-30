---
izvirnik: b1b018879065
stanje: preverjeno
demo: konstrukcija
avtor: AI
---

## Zakaj se tega učimo

A riddle to begin with. On a weather map there are two stations, $A$ and $B$, drawn $6\,\text{cm}$ apart. The meteorologists would like to set up a radar that is equally far from both stations. Where can they put it? Draw two points $6\,\text{cm}$ apart and find at least three such places before you read on.

You find one place quickly: the midpoint between the stations. With a ruler, looking for others takes long and gives only approximate results. But compasses have a property that helps here: all the points that they draw are equally far from the centre. Drawing with only compasses and a straightedge, without measuring, is called a **construction**. With it you can find all the places you are looking for, bisect an angle and draw a right angle without a protractor. Carpenters, surveyors and architects have been using it for more than 2000 years.

## Razlaga

**1. Tools and rules.** Compasses draw an arc (a piece of a circle) with a chosen centre and radius, and a ruler draws only a straight line (we do not measure with it). Do not change the opening of the compasses during a step. Do not rub out the construction arcs, and draw the final result more heavily.

**2. The key idea: the arc.** All the points of an arc with centre $A$ and radius $r$ are at the distance $r$ from $A$, because the arc is part of a circle. If we draw two arcs with the same radius and centres $A$ and $B$, each of their points of intersection is equally far from $A$ and from $B$. Almost every construction is based on this.

**3. The perpendicular bisector of a line segment.** Let us go back to the riddle. Set the compasses to $4\,\text{cm}$ and draw an arc with centre $A$ and an equal arc with centre $B$. The arcs intersect at two points, above the line segment and below it. Both are $4\,\text{cm}$ from $A$ and from $B$. Repeat with radius $5\,\text{cm}$ and you get two more such points. All four lie on the same straight line together with the midpoint of the line segment, and this line crosses the line segment at a right angle.

This line is called the **perpendicular bisector of the line segment**: the line through the midpoint of the line segment that is perpendicular to it. **Every point of the perpendicular bisector is equally far from $A$ and $B$.** So the answer to the riddle is: the radar can stand anywhere on the perpendicular bisector of the line segment $AB$, and there are infinitely many such places.

:::risba skica
opis: The line segment AB, 6 units long. Around A and around B there are dashed circles with a radius of 4 units. They intersect at the point C above the line segment and at the point D below it. The line CD passes through the midpoint M and is perpendicular to AB.
območje: -2,5; -1,5 .. 12,5; 7,5
krog: 2; 3 | 4 | črtkano
krog: 8; 3 | 4 | črtkano
črta: 2; 3 -> 8; 3 | debelo
črta: 5; -1,2 -> 5; 7,2 | modra
pravikot: 5; 3 | 8; 3 | 5; 5,65
točka: 2; 3 | A | levo
točka: 8; 3 | B | desno
točka: 5; 5,65 | C | desno
točka: 5; 0,35 | D | desno
točka: 5; 3 | M | pod levo
napis: 5; 7,2 | bisector | desno
:::

The method:

1. Set the compasses to a radius $r$ that is **greater than half the length of the line segment** $AB$.
2. Put the compass point at $A$ and draw an arc above the line segment and below it.
3. Without changing the opening, put the compass point at $B$ and draw an arc that crosses the first one at two points.
4. Join the points of intersection with a ruler. The line you get is the perpendicular bisector of the line segment.

:::premisli
A line segment is $6\,\text{cm}$ long. Why must you not set the compasses to $2\,\text{cm}$? Predict what happens to the arcs, then check with a drawing.
---
The arcs do not meet. Each reaches only $2\,\text{cm}$ from its endpoint, but it is $3\,\text{cm}$ to the middle. With a radius of exactly $3\,\text{cm}$ they would only touch at the midpoint. The radius must be greater than $3\,\text{cm}$.
:::

**4. The perpendicular.** Perpendicular lines ($a \perp b$) cross at an angle of $90^\circ$. We construct the perpendicular to a given line $p$ through a given point $T$ in two cases.

*The point $T$ lies on the line $p$.*

1. Put the compass point at $T$ and draw an arc that crosses the line $p$ on both sides of the point $T$, at the points $A$ and $B$. The point $T$ is now the midpoint of the line segment $AB$.
2. Construct the perpendicular bisector of the line segment $AB$. It passes through $T$ and is the perpendicular we are looking for.

*The point $T$ lies outside the line $p$.*

1. Put the compass point at $T$ and draw an arc with a radius large enough to cross the line $p$ at two points $A$ and $B$.
2. Construct the perpendicular bisector of the line segment $AB$. Since $T$ is equally far from $A$ and $B$, $T$ lies on this bisector. The bisector is perpendicular to $AB$, and so to $p$.

So the perpendicular is just a special case of the perpendicular bisector of a line segment. The perpendicular crosses the line $p$ at a point, let us call it $N$. The length of the line segment $TN$ is called the **distance of the point from the line**: it is the shortest path from $T$ to $p$.

**5. The angle bisector.** An angle has a **vertex** $V$ and two **arms** (rays from the vertex). The **angle bisector** is the ray from the vertex that divides the angle into two equal parts.

The method:

1. Put the compass point at the vertex $V$ and draw an arc that crosses both arms, at the points $A$ and $B$.
2. Put the compass point at $A$ and draw an arc inside the angle. Let the radius be greater than half the distance $AB$.
3. Without changing the opening, put the compass point at $B$ and draw an arc that crosses the first one at the point $S$.
4. Draw the ray from $V$ through $S$. This is the angle bisector.

If the angle equals $\alpha$, each of the two parts equals $\dfrac{\alpha}{2}$. The points of the bisector are equally far from both arms.

:::premisli
Why must the first arc have its centre exactly at the vertex $V$?
---
In this way $A$ and $B$ are equally far from $V$, and the point $S$ is equally far from $A$ and $B$. If you fold the paper along the ray $VS$, $A$ lands on $B$ and one arm on the other, so the two parts of the angle are equal. With the arc centred elsewhere, $|VA|$ and $|VB|$ would usually be different and $VS$ would not bisect the angle.
:::

| Angle $\alpha$ | $80^\circ$ | $90^\circ$ | $120^\circ$ |
|---|---|---|---|
| each part $\dfrac{\alpha}{2}$ | $40^\circ$ | $45^\circ$ | $60^\circ$ |

**6. Checking.** You can check the result by measuring. For the perpendicular bisector of a line segment measure both halves, for a perpendicular use a protractor or a set square, for an angle bisector measure both parts of the angle. In an accurate construction the measured parts differ only slightly.

In the simulation below (**Basic constructions step by step**) choose “Angle bisector” and use the “Next” button to go through it step by step. Observe that the points on the arms are equally far from the vertex and that the picture on the two sides of the bisector is a mirror image.

## Rešeni primeri

### Example 1 (easier)

On a weather map the stations $A$ and $B$ are drawn $7\,\text{cm}$ apart. Construct the perpendicular bisector of the line segment $AB$: on it are all the places equally far from both stations. What is the distance of the midpoint from the endpoint $A$, and what radius of the compasses do you choose?

**Podatki:** $\lvert AB\rvert = 7\,\text{cm}$
**Iščemo:** the distance of the midpoint from $A$ and a suitable radius of the compasses $r$

:::formula
Midpoint: $\dfrac{\lvert AB\rvert}{2}$. Radius of the compasses: $r > \dfrac{\lvert AB\rvert}{2}$.
:::

**Rešitev:**

1. Distance of the midpoint from an endpoint: $7\,\text{cm} : 2 = 3.5\,\text{cm}$.
2. The radius must be greater than $3.5\,\text{cm}$. We choose, for example, $r = 5\,\text{cm}$.
3. With the same radius $5\,\text{cm}$ we draw arcs around $A$ and around $B$. They intersect at two points, which we join with a ruler.
4. Answer: the midpoint is $3.5\,\text{cm}$ from $A$. The radius can be $5\,\text{cm}$ or any other greater than $3.5\,\text{cm}$.

### Example 2 (medium)

On a map a hiker is standing at the point $T$, and a straight river is the line $p$, which is $4\,\text{cm}$ from $T$. The shortest way to the water is along the perpendicular. Construct the perpendicular to $p$ through $T$, drawing all the arcs with radius $5\,\text{cm}$. The first arc has its centre at $T$ and crosses $p$ at the points $A$ and $B$. The arcs with centres $A$ and $B$ intersect at $T$ and also at the point $T'$. Where does $T'$ lie, and what is the distance $\lvert TT'\rvert$?

**Podatki:** the distance of $T$ from $p$ is $4\,\text{cm}$; the radius of the first arc (centre $T$) is $5\,\text{cm}$; the radius of the arcs with centres $A$ and $B$ is $5\,\text{cm}$
**Iščemo:** the perpendicular through $T$, the position of the point $T'$ and the length $\lvert TT'\rvert$

:::formula
The perpendicular through $T$ is the perpendicular bisector of the line segment $AB$, where $A$, $B$ are the points of intersection of the arc with centre $T$ and the line $p$.
:::

**Rešitev:**

1. The arc with centre $T$ and radius $5\,\text{cm}$ crosses $p$ at $A$ and $B$. Both points are $5\,\text{cm}$ from $T$.
2. With the same opening we draw arcs around $A$ and around $B$. They intersect at $T$, because $T$ is exactly $5\,\text{cm}$ from $A$ and from $B$. The other point of intersection $T'$ lies on the other side of the line $p$.
3. The line $TT'$ is the perpendicular bisector of the line segment $AB$, so it is perpendicular to $p$.
4. The arcs around $A$ and $B$ are the same on both sides of the line $p$, so the picture is symmetrical about $p$. The point $T'$ is $4\,\text{cm}$ from $p$, just like $T$.
5. Answer: the perpendicular is the line $TT'$; the point $T'$ lies on the other side of the line $p$, $4\,\text{cm}$ from it. We have $\lvert TT'\rvert = 4\,\text{cm} + 4\,\text{cm} = 8\,\text{cm}$.

### Example 3 (harder)

A weather vane shows the compass directions. The west–east direction is the line $p$, and the weather vane turns about the point $V$ on it. North is perpendicular to $p$, and north-west lies exactly halfway between north and west. Construct the north-west direction without a protractor. What angle does it make with the east direction?

**Podatki:** the west–east direction is the line $p$ through $V$ (a straight angle $180^\circ$); north is perpendicular to $p$; north-west bisects the angle between north and west; tools: compasses and a ruler
**Iščemo:** the construction of the north-west direction and the angle between east and north-west

:::formula
$90^\circ : 2 = 45^\circ$ and $180^\circ - 45^\circ = 135^\circ$
:::

**Rešitev:**

1. Through $V$ we construct the perpendicular to $p$. It points north and makes a right angle with the west direction.
2. We bisect the right angle between north and west with an angle bisector. The bisector is the north-west direction; with west it makes an angle of $90^\circ : 2 = 45^\circ$.
3. West and east are opposite rays of the line $p$ and together they form a straight angle. So the angle between east and north-west is $180^\circ - 45^\circ = 135^\circ$.
4. We check in another way: from east to north is a right angle, from north to north-west another half of a right angle, $90^\circ + 45^\circ = 135^\circ$.
5. Answer: the north-west direction is the bisector of the right angle between north and west. It makes an angle of $135^\circ$ with the east direction and $45^\circ$ with west.

### Example 4 – your turn

Two straight forest paths start at a hut $V$ and make an angle of $110^\circ$. Between them foresters are going to plant a row of spruces that will be equally far from both paths everywhere. Where will the row be, and what angle does it make with each path?

**Podatki:** the paths are the arms of an angle with vertex $V$, $\alpha = 110^\circ$; the row of spruces is equally far from both paths
**Iščemo:** the position of the row of spruces and the angle between the row and each path

:::formula
The angle bisector divides the angle $\alpha$ into two parts of $\dfrac{\alpha}{2}$ each.
:::

**Rešitev:**

1. The points between the arms that are equally far from both arms lie on the angle bisector. So the row of spruces will be on the bisector of the angle with vertex $V$.
2. Construction: an arc around $V$ crosses the paths at $A$ and $B$, arcs with the same radius around $A$ and $B$ intersect at $S$, and the ray $VS$ is the bisector.
3. Calculate the angle between the row and each path and check the result:

:::premisli
What angle does the row of spruces make with each path?
---
$110^\circ : 2 = 55^\circ$. Check: $55^\circ + 55^\circ = 110^\circ$.
:::

## Pogoste napake

- **The opening of the compasses changes during a step.** If you use one radius for the arc at $A$ and another for the arc at $B$, the points of intersection are not equally far from $A$ and $B$, and the line is not the perpendicular bisector. Correct: set the radius once, do not change it for the arcs at $A$ and $B$, and hold the compasses by the handle and not by the legs.
- **The radius is too small.** If the radius is less than half of the line segment $AB$, the arcs do not meet. If it equals half, they only touch at the midpoint, and there is nothing to determine the line with. Correct: always choose a radius greater than $\dfrac{\lvert AB\rvert}{2}$. For a line segment of $6\,\text{cm}$ take, for example, $4\,\text{cm}$.
- **Confusing the perpendicular bisector with the perpendicular through an endpoint.** The perpendicular bisector of a line segment passes through its *midpoint*, not through an endpoint. Correct: check that both halves of the line segment are equally long, each $\dfrac{\lvert AB\rvert}{2}$, and that the angle is $90^\circ$.
- **The centre of the arc for an angle bisector.** The first arc must have its centre at the *vertex* of the angle $V$, not at any other point. Correct: first put the compass point at $V$, and only then continue from the points $A$ and $B$ on the arms.

## Povzetek

- A construction is drawing with compasses and a straightedge, without measuring. Do not change the opening of the compasses during a step.
- **Perpendicular bisector of the line segment** $AB$: arcs with the same radius $r > \dfrac{\lvert AB\rvert}{2}$ around $A$ and $B$, then join the points of intersection. It passes through the midpoint and is perpendicular to $AB$.
- The points of the perpendicular bisector of a line segment are equally far from its endpoints.
- **Perpendicular** through the point $T$: an arc around $T$ cuts off $A$ and $B$ on the line $p$, then the perpendicular bisector of the line segment $AB$. The perpendicular and $p$ make an angle of $90^\circ$.
- **Bisector of the angle** $\alpha$: an arc around the vertex $V$, then arcs around its points of intersection with the arms. Each part is $\dfrac{\alpha}{2}$.
- When we bisect a right angle, we get an angle of $45^\circ$.

## Drugače: Korak za korakom s številkami

**A. The perpendicular bisector of a line segment of length $8\,\text{cm}$.**

1. Half: $8\,\text{cm} : 2 = 4\,\text{cm}$.
2. The radius must be greater than $4\,\text{cm}$, so you choose $5\,\text{cm}$.
3. Draw arcs around $A$ and $B$ and join the points of intersection. The midpoint is $4\,\text{cm}$ from $A$ and from $B$, together $4\,\text{cm} + 4\,\text{cm} = 8\,\text{cm}$.

**B. The bisector of an angle of $50^\circ$.**

1. An arc around the vertex $V$ crosses the arms at $A$ and $B$.
2. Arcs around $A$ and $B$ meet at the point $S$.
3. The ray $VS$ divides the angle into two parts of $50^\circ : 2 = 25^\circ$ each.
4. Check: $25^\circ + 25^\circ = 50^\circ$.

**C. The perpendicular through a point on the line.**

1. The point $T$ lies on $p$. An arc with radius $3\,\text{cm}$ cuts off $A$ and $B$, where $\lvert TA\rvert = \lvert TB\rvert = 3\,\text{cm}$.
2. The line segment $AB$ has the length $3\,\text{cm} + 3\,\text{cm} = 6\,\text{cm}$.
3. The perpendicular bisector of the line segment $AB$ passes through the midpoint $T$ and makes an angle of $90^\circ$ with the line $p$.

## Drugače: Kot zgodba

After a storm the stream had washed away the rainwater tank shared by the neighbours Ana and Bor. They wanted to put a new one in a place that would be equally far from both houses. Their tape measure was too short, so they took a rope and some stakes.

Ana drove one stake into the ground by her house $A$, tied the rope to it and, with another stake along the taut rope, traced an arc across the grass. Bor did the same with the same rope by his house $B$. The arcs crossed at two points, one in front of the houses and the other behind them. Between them they stretched a string.

“Every point on this string is as far from your house as it is from mine,” said Ana. They put the tank where the string crosses the path. Without any calculation they had constructed the perpendicular bisector of the line segment $AB$, and the rope had served as their compasses.

## Preveri se

? Which statement is true for the perpendicular bisector of the line segment $AB$?
+ It passes through the midpoint of the line segment and is perpendicular to it.
- It passes through the endpoint $A$ and is perpendicular to the line segment.
~ This is the perpendicular at an endpoint. The perpendicular bisector passes through the midpoint, so its points are equally far from $A$ and $B$.
- It bisects the line segment at an angle of $45^\circ$.
~ The perpendicular bisector and the line segment make a right angle, $90^\circ$. You get an angle of $45^\circ$ when you bisect a right angle.
- The midpoint is its only point that is equally far from $A$ and $B$.
~ Every point of the perpendicular bisector is equally far from $A$ and $B$, including those far from the line segment.
> The perpendicular bisector of a line segment is the line through its midpoint that makes an angle of $90^\circ$ with the line segment. All its points are equally far from $A$ and $B$.

? In the picture the ray $VS$ is the bisector of the angle $AVB$. The angle between the arm $VA$ and the bisector measures $35^\circ$. How many degrees does the angle $AVB$ measure?
:::risba skica
opis: The angle AVB with vertex V. The arm VA is horizontal, the arm VB is steep. The dashed ray VS is the angle bisector. The angle between VA and VS is labelled 35°.
območje: 0; 0 .. 9; 8,2
črta: 1; 1 -> 8,5; 1 | puščica
črta: 1; 1 -> 3,39; 7,58 | puščica
črta: 1; 1 -> 6,9; 5,13 | črtkano
točka: 1; 1 | V | pod
točka: 7; 1 | A | pod
točka: 3,05; 6,64 | B | levo
točka: 5,91; 4,44 | S | desno
napis: 3,48; 1,78 | 35° | desno
:::
= 70
~ 35 | This is only one part. The bisector divides the angle into two equal parts, so the whole angle is twice as large.
~ 17.5 | You halved the angle $35^\circ$ instead of doubling it.
> The bisector divides the angle into two equal parts of $35^\circ$ each, so $\angle AVB = 2 \cdot 35^\circ = 70^\circ$.

? Rok constructed the perpendicular bisector of the line segment $AB$, which is $6\,\text{cm}$ long. Step 1: an arc with centre $A$ and radius $4\,\text{cm}$. Step 2: an arc with centre $B$ and radius $5\,\text{cm}$. Step 3: he joins the points of intersection of the arcs. Where is the mistake?
+ In step 2: the radius at $B$ must be the same as at $A$.
- In step 1: the radius $4\,\text{cm}$ is too small.
~ $4\,\text{cm}$ is more than half of the line segment, which is $3\,\text{cm}$, so it is suitable.
- In step 3: he should have joined the points of intersection to the endpoint $A$.
~ The perpendicular bisector passes through both points of intersection of the arcs. A line through $A$ would not pass through the midpoint.
- There is no mistake, because both radii are greater than $3\,\text{cm}$.
~ They are greater, but they are different. So the points of intersection are $4\,\text{cm}$ from $A$ but $5\,\text{cm}$ from $B$, and the line does not pass through the midpoint.
> You set the radius once and do not change it for either arc. Only then are the points of intersection equally far from $A$ and $B$.

? Put the steps for constructing the bisector of an angle with vertex $V$ in order.
1. Put the compass point at the vertex $V$ and draw an arc that crosses both arms, at the points $A$ and $B$.
2. Put the compass point at $A$ and draw an arc inside the angle with a radius greater than half the distance $AB$.
3. Without changing the opening, put the compass point at $B$ and draw an arc that crosses the first one at the point $S$.
4. Draw the ray from $V$ through $S$.
> The first arc must have its centre at the vertex so that $A$ and $B$ are equally far from $V$. Only then do equal arcs around $A$ and $B$ give the point $S$ of the bisector.

? A hiker is standing at the point $T$ near a straight river $p$ and would like to reach the water by the shortest path. What does the hiker construct on the map?
+ The perpendicular from $T$ to $p$: an arc around $T$ cuts off the points $A$ and $B$ on $p$, then the perpendicular bisector of the line segment $AB$.
- The bisector of the angle between the river and any path from $T$.
~ An angle bisector bisects an angle. The shortest path to a line, however, is perpendicular to it.
- The line segment from $T$ to any point on the river.
~ There are infinitely many such line segments and their lengths differ. The shortest is the one that is perpendicular to the river.
- The perpendicular bisector of the line segment between $T$ and the nearest tree.
~ This shows the places equally far from $T$ and the tree, not the path to the river.
> The shortest path from a point to a line is the perpendicular line segment. Its length is the distance of the point from the line.

<<RACUN
vrednost: 7/2 | 3.5
vrednost: 4+4 | 8
vrednost: 90/2 | 45
vrednost: 180-45 | 135
vrednost: 90+45 | 135
vrednost: 110/2 | 55
vrednost: 55+55 | 110
vrednost: 2*35 | 70
vrednost: 6/2 | 3
vrednost: 8/2 | 4
vrednost: 50/2 | 25
>>

:::simboli
A, B | endpoints of the line segment $AB$ | | | for a perpendicular, the points of intersection of the arc and the line $p$; for an angle bisector, the points of intersection of the arc and the arms
r | radius of the arc (opening of the compasses) | | | for a perpendicular bisector greater than $\dfrac{|AB|}{2}$
T | given point | | | through it we construct the perpendicular to $p$
p | given line | | |
\alpha | angle | | ^\circ | we bisect it with the angle bisector
:::
