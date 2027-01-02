---
izvirnik: 57028a2e3512
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An experiment for home: cut a pancake or a tortilla twice with a straight knife so that the cuts cross. You get four pieces with their tips at the same point. Measure the angles at the tips with a protractor. Pieces that lie opposite each other have equal angles. Pieces next to each other always have $180^\circ$ together, no matter how slanted your cut was.

Then place a straight knife diagonally across two wires of an oven rack, whose wires are parallel. At both wires you get the same “bunch” of angles. Why is this so, and when does it stop being true? The answer lies in the basic concepts of geometry: line, angle, parallelism. Later we will use them to calculate angles in triangles and quadrilaterals.

## Razlaga

**1. Point, line, plane.** These are **basic (undefined) concepts**: we do not define them but describe them by their properties. We denote a point by a capital letter ($A$, $B$, $C$), and a line by a small letter ($p$, $q$) or by two of its points ($AB$). A line is straight and unlimited in both directions. The following holds:

- through two different points there is exactly one line,
- two different lines have at most one common point.

**2. Ray and line segment.** A point $A$ on a line divides it into two **rays** with the starting point $A$. The part of the line between the points $A$ and $B$ (including both endpoints) is the **line segment** $AB$, and the line through $A$ and $B$ is the line that **contains** it. We denote the length of the line segment by $|AB|$; the distance between the points $A$ and $B$ is exactly this length. The difference is in the ends: a line has no endpoint, a ray has one, a line segment has two. That is why we can measure only the length of a line segment. The cut of a knife across a pizza from edge to edge is a line segment, not a line. The **midpoint** of a line segment is the point on it that is equally far from both endpoints.

**3. Relative position of two lines in a plane.** With systems of linear equations you saw that two lines in a coordinate system intersect, are parallel or coincide. The same three possibilities hold for any two lines in a plane, even without coordinates. Now we determine their position without calculation, using common points:

- they **intersect**: they have exactly one common point;
- they are **perpendicular**, $p \perp q$: they intersect at a right angle;
- they are **parallel**, $p \parallel q$: they lie in the same plane and have no common points;
- they **coincide**, $p = q$: they have all points in common (it is the same line).

**The parallel axiom:** through a point that does not lie on a given line there is exactly one parallel to that line. Parallelism works both ways: if $p \parallel q$, then also $q \parallel p$. If the lines $p$ and $q$ are parallel to a third line $r$, they are also parallel to each other (or they coincide). Perpendicular lines are a special case of intersecting lines. There is only one perpendicular as well: through every point there is exactly one perpendicular to a given line.

:::premisli
The lines $p$ and $q$ are both perpendicular to the line $r$ (all three lie in the same plane). What is the position of $p$ and $q$? Predict and justify.
---
They are parallel (or coincide). If they intersected at a point $T$, there would be two different perpendiculars to $r$ through $T$, but through a point there is only one perpendicular to a given line.
:::

**4. Distance of a point from a line and perpendicular projection.** The shortest path from a point $T$ to a line $p$ is along the perpendicular to $p$ through $T$. The point $T'$ where the perpendicular meets $p$ is the **perpendicular projection** of the point $T$ onto $p$. The length of the line segment $TT'$ is the **distance of the point from the line**. Every point of a line $q \parallel p$ is equally far from $p$, and this distance is the **distance between the parallel lines**.

We can also project a line segment. The **perpendicular projection of a line segment** $AB$ onto a line $p$ is the line segment $A'B'$ between the projections of its endpoints. Imagine the shadow of a stick on flat ground when the light falls on it vertically.

- If $AB \parallel p$, the projection is as long as the line segment: $|A'B'| = |AB|$.
- If $AB \perp p$, the line segment is projected to a single point.
- Otherwise the projection is shorter than the line segment.

We calculate the length of the projection from the distances of the endpoints from the line. Let $A$ and $B$ be on the same side of the line $p$. Through $A$ we draw a parallel to $p$, which meets the line segment $BB'$ at the point $C$:

:::risba skica
opis: A horizontal line p. Above it the line segment AB: A is 1 unit above p, and B is 4 units above p and 4 units further to the right. Dashed perpendiculars from A and B meet p at the projections A' and B'. A dashed parallel to p through A meets BB' at the point C at a right angle. The line segment A'B' on p is the projection and is as long as AC.
območje: -0,5; -1 .. 7; 5
enota: 40
črta: -0,5; 0 -> 7; 0 | siva
črta: 1; 1 -> 5; 4 | modra debelo
črta: 1; 1 -> 1; 0 | siva črtkano
črta: 5; 4 -> 5; 0 | siva črtkano
črta: 1; 1 -> 5; 1 | oranžna črtkano
črta: 1; 0 -> 5; 0 | oranžna debelo
pravikot: 5; 1 | 1; 1 | 5; 4
točka: 1; 1 | A | levo
točka: 5; 4 | B | desno
točka: 1; 0 | A' | pod
točka: 5; 0 | B' | pod
točka: 5; 1 | C | desno
napis: 6,7; 0 | p | nad
:::

The triangle $ABC$ is right-angled, the side $AC$ is as long as the projection $A'B'$, and the side $BC$ measures $|BB'| - |AA'|$. By Pythagoras' theorem

$$|A'B'|^2 = |AB|^2 - (|BB'| - |AA'|)^2$$

In the picture $|AB| = 5$, $|AA'| = 1$ and $|BB'| = 4$, so $|A'B'|^2 = 25 - 9 = 16$ and $|A'B'| = 4$. If the endpoints lie on different sides of the line, we add the distances in the bracket. Once you know trigonometric functions, you will get the same length as $|AB| \cos\varphi$, where $\varphi$ is the angle between the line segment and the line.

**5. Perpendicular bisector of a line segment.** The **perpendicular bisector of a line segment** is the line that is perpendicular to the line segment and passes through its midpoint. All its points are equally far from both endpoints.

**6. Angle.** An **angle** is the part of a plane bounded by two rays with a common starting point. The rays are the **arms** of the angle, and the common point is the **vertex**. We denote angles by Greek letters $\alpha, \beta, \gamma$ or by three points, e.g. $\angle AVB$ (the vertex $V$ is in the middle). We measure angles in **degrees**; a full angle measures $360^\circ$. The **angle bisector** is the ray starting at the vertex of the angle that divides the angle in half.

| Type of angle | Size |
|---|---|
| zero | $0^\circ$ |
| acute | between $0^\circ$ and $90^\circ$ |
| right | $90^\circ$ |
| obtuse | between $90^\circ$ and $180^\circ$ |
| straight | $180^\circ$ |
| reflex | between $180^\circ$ and $360^\circ$ |
| full | $360^\circ$ |

**7. Degrees, minutes, seconds.** As with time, where an hour has $60$ minutes, we divide a degree into $60$ minutes of arc, and a minute into $60$ seconds of arc: $1^\circ = 60'$, $1' = 60''$. Just as $1\,\text{h}\,30\,\text{min}$ is not $1.3\,\text{h}$, this is not a decimal notation either: the angle $37^\circ 42'$ is $37^\circ$ and another $42$ minutes, that is, $37.7^\circ$ (because $42 : 60 = 0.7$), not $37.42^\circ$. When adding, we carry every $60$ minutes over into one degree: $48^\circ 35' + 27^\circ 40' = 75^\circ 75' = 76^\circ 15'$. When subtracting, we “borrow” a degree if necessary: $90^\circ = 89^\circ 60'$.

**8. Pairs of angles.**

- **Vertically opposite angles** are formed at the intersection of two lines and lie opposite each other. They are *equal*.
- **Adjacent angles on a straight line** (a linear pair) have a common arm, and their other two arms form a line. Their sum is $180^\circ$.
- **Complementary angles** have the sum $90^\circ$: $\alpha + \beta = 90^\circ$.
- **Supplementary angles** have the sum $180^\circ$ (so adjacent angles on a straight line are supplementary).

If two lines intersect and one angle is $\alpha$, two of the angles are equal to $\alpha$ and the other two to $180^\circ - \alpha$.

**9. Angles at a transversal of parallel lines.** A line $t$ that intersects the parallel lines $p$ and $q$ is their **transversal**. Eight angles are formed, of at most two sizes (for $t \perp p$ they are all right angles). The pairs:

- **corresponding angles**: on the same side of the transversal, both above or both below their line; for $p \parallel q$ they are equal;
- **alternate angles**: both between the parallel lines (or both outside), on opposite sides of the transversal; for $p \parallel q$ they are equal;
- **interior angles on the same side of the transversal** (co-interior angles): between the parallel lines, on the same side of the transversal; for $p \parallel q$ their sum is $180^\circ$.

The **converse** also holds: if corresponding or alternate angles are equal (or angles on the same side of the transversal are supplementary), the lines are parallel. Careful: these rules hold *only* if the lines are parallel.

In the simulation below (“Angles at lines”) choose “Parallel lines and a transversal” and move the slider “angle α”. Observe which angles stay equal when you rotate the transversal, and which two always measure $180^\circ$ together.

:::premisli
On an oven rack one wire is slightly twisted, so it is not parallel to the neighbouring one. A knife crosses them. Are the corresponding angles still equal?
---
No. Corresponding angles are equal *because* the lines are parallel. By the converse of the rule, equal corresponding angles would mean that the wires are parallel, which they are not. The difference between the angles tells us by how much the wire is tilted.
:::

## Rešeni primeri

### Example 1 (easier)

You cut a pizza with two straight cuts that cross at one point. The angle at the tip of the smallest piece measures $54^\circ$. What are the angles at the tips of the other three pieces?

**Podatki:** the cuts lie on lines that intersect; one angle is $\alpha = 54^\circ$

**Iščemo:** the sizes of the other three angles

:::formula
Vertically opposite angles are equal. Adjacent angles on a straight line have the sum $180^\circ$: $\beta = 180^\circ - \alpha$.
:::

**Rešitev:**

1. The angle vertically opposite to $\alpha$ is equal to it: $\gamma = \alpha = 54^\circ$.
2. The angle adjacent to $\alpha$: $\beta = 180^\circ - 54^\circ = 126^\circ$.
3. The fourth angle is vertically opposite to the angle $\beta$: $\delta = \beta = 126^\circ$.
4. Check: $54^\circ + 126^\circ + 54^\circ + 126^\circ = 360^\circ$, which is the full angle around the point.
5. Answer: the other three pieces have angles of $54^\circ$, $126^\circ$ and $126^\circ$ at their tips.

### Example 2 (medium)

The angle $\alpha$ measures $37^\circ 42'$. Calculate the angle that completes $\alpha$ to a right angle (the complementary angle) and the angle adjacent to $\alpha$ on a straight line.

**Podatki:** $\alpha = 37^\circ 42'$

**Iščemo:** the complementary angle $\beta$ and the adjacent angle $\gamma$ of the angle $\alpha$

:::formula
$\beta = 90^\circ - \alpha$ and $\gamma = 180^\circ - \alpha$, where $1^\circ = 60'$.
:::

**Rešitev:**

1. We write the right angle with minutes: $90^\circ = 89^\circ 60'$.
2. $\beta = 89^\circ 60' - 37^\circ 42' = 52^\circ 18'$.
3. The straight angle: $180^\circ = 179^\circ 60'$.
4. $\gamma = 179^\circ 60' - 37^\circ 42' = 142^\circ 18'$.
5. Check: $37^\circ 42' + 52^\circ 18' = 89^\circ 60' = 90^\circ$ and $37^\circ 42' + 142^\circ 18' = 179^\circ 60' = 180^\circ$.
6. Answer: the complementary angle measures $52^\circ 18'$ and the adjacent angle $142^\circ 18'$.

### Example 3 (harder, baklava)

You first cut the baklava in a baking tray with parallel cuts, and then with a slanted cut $t$. Let us call two neighbouring parallel cuts $p$ and $q$. The angles $\alpha$ and $\beta$ are interior angles on the same side of the cut $t$ ($\alpha$ at $p$, $\beta$ at $q$). The angle $\alpha$ is $40^\circ$ larger than the angle $\beta$. Calculate $\alpha$ and $\beta$ and the angle $\gamma$, which is the alternate angle to the angle $\beta$.

**Podatki:** $p \parallel q$, transversal $t$; $\alpha$ and $\beta$ interior angles on the same side of the transversal; $\alpha = \beta + 40^\circ$; $\gamma$ is the alternate angle to the angle $\beta$

**Iščemo:** $\alpha$, $\beta$ and $\gamma$

:::formula
Interior angles on the same side of a transversal of parallel lines: $\alpha + \beta = 180^\circ$. Alternate angles at parallel lines are equal.
:::

**Rešitev:**

1. From the parallelism it follows that $\alpha + \beta = 180^\circ$. From the text we have $\alpha - \beta = 40^\circ$. This is a system of two linear equations.
2. We add the equations: $2\alpha = 220^\circ$, so $\alpha = 110^\circ$.
3. $\beta = 180^\circ - 110^\circ = 70^\circ$.
4. Alternate angles are equal, so $\gamma = \beta = 70^\circ$.
5. Check: $110^\circ + 70^\circ = 180^\circ$ and $110^\circ - 70^\circ = 40^\circ$. The angle $\gamma$ lies at $p$ and forms a straight angle together with $\alpha$: $110^\circ + 70^\circ = 180^\circ$.
6. Answer: $\alpha = 110^\circ$, $\beta = 70^\circ$ and $\gamma = 70^\circ$. The pieces along the cut $t$ have angles of $70^\circ$ and $110^\circ$.

### Example 4: your turn

The wires of an oven rack are parallel. You place a knife diagonally across them. At the first wire one angle between the knife and the wire is three times as large as the angle adjacent to it. How large are these two angles, and how large is the angle at the second wire that corresponds to the larger one?

**Podatki:** the wires $p \parallel q$, the knife is a transversal; at $p$ the adjacent angles are $x$ and $3x$
**Iščemo:** $x$, $3x$ and the angle at $q$ corresponding to the angle $3x$

:::formula
Adjacent angles on a straight line: $x + 3x = 180^\circ$. Corresponding angles at parallel lines are equal.
:::

**Rešitev:**

1. Adjacent angles measure $180^\circ$ together, so we have the equation $x + 3x = 180^\circ$.
2. We combine the terms: $4x = 180^\circ$.
3. Calculate $x$ and $3x$ yourself, then find the corresponding angle as well.

:::premisli
What are $x$, $3x$ and the corresponding angle at the second wire?
---
$x = 180^\circ : 4 = 45^\circ$ and $3x = 135^\circ$. Check: $45^\circ + 135^\circ = 180^\circ$. Since the wires are parallel, the corresponding angle at the second wire also measures $135^\circ$.
:::

### Example 5: the shadow of a wire between two poles

On flat ground there are two vertical poles, $3\,\text{m}$ and $8\,\text{m}$ high. A straight wire $13\,\text{m}$ long is stretched between their tops. How long is the perpendicular projection of the wire onto the ground, and how far apart are the poles?

**Podatki:** the heights of the poles $|AA'| = 3\,\text{m}$ and $|BB'| = 8\,\text{m}$ (the distances of the tops $A$ and $B$ from the ground $p$), the wire $|AB| = 13\,\text{m}$
**Iščemo:** the length of the projection $|A'B'|$, the distance between the poles

:::formula
$|A'B'|^2 = |AB|^2 - (|BB'| - |AA'|)^2$, when $A$ and $B$ are on the same side of the line $p$.
:::

**Rešitev:**

1. The poles are perpendicular to the ground, so their feet are exactly the projections $A'$ and $B'$ of the tops. The projection of the wire is the line segment $A'B'$ between the feet.
2. The parallel to the ground through $A$ cuts off a side of $8\,\text{m} - 3\,\text{m} = 5\,\text{m}$ on the taller pole.
3. Pythagoras' theorem: $|A'B'|^2 = 13^2 - 5^2 = 169 - 25 = 144$, so $|A'B'| = 12\,\text{m}$.
4. Answer: the projection of the wire onto the ground measures $12\,\text{m}$, and this is how far apart the poles are.

## Pogoste napake

- **You mix up complementary and supplementary angles.** Complementary angles have the sum $90^\circ$, supplementary $180^\circ$. Reason: the two words sound similar. Use the alphabet to help you: **C** comes before **S**, just as $90^\circ$ comes before $180^\circ$. Correct: first check whether you are looking for the complement to $90^\circ$ or the supplement to $180^\circ$.
- **You treat minutes as decimals.** If you write $37^\circ 42' = 37.42^\circ$, you make a mistake, because a degree has $60$ minutes. Correct: $42' = \dfrac{42}{60}^\circ = 0.7^\circ$, so $37^\circ 42' = 37.7^\circ$.
- **You use the properties of angles at a transversal although the lines are not parallel.** Reason: in the picture the lines look almost parallel. Alternate and corresponding angles are equal only at parallel lines. Correct: first check whether $p \parallel q$ is given in the question or whether the parallelism can be justified.
- **You mix up vertically opposite and adjacent angles.** Vertically opposite angles are equal, adjacent angles on a straight line have the sum $180^\circ$. Reason: both are angles at the same intersection. Correct: vertically opposite angles lie opposite each other (only the vertex is shared), adjacent angles touch along one arm.

## Povzetek

- Through two different points there is exactly **one line**.
- Through a point outside a line there is exactly **one parallel**.
- Two lines in a plane intersect, are **parallel** ($p \parallel q$) or coincide.
- We write **perpendicularity** as $p \perp q$.
- The **distance of a point from a line** is the length of the perpendicular.
- The **perpendicular bisector of a line segment** is perpendicular to the line segment and passes through its midpoint.
- The **perpendicular projection** of a line segment $AB$ onto $p$ is the line segment $A'B'$ between the projections of its endpoints.
- For endpoints on the same side of $p$ we have:

$$|A'B'|^2 = |AB|^2 - (|BB'| - |AA'|)^2$$

| angle | size |
|:-:|:-:|
| acute | $<90^\circ$ |
| right | $90^\circ$ |
| obtuse | between $90^\circ$ and $180^\circ$ |
| straight | $180^\circ$ |
| full | $360^\circ$ |

- We have $1^\circ = 60'$ and $1' = 60''$.
- **Vertically opposite** angles are equal.
- **Adjacent angles on a straight line:** $\alpha + \beta = 180^\circ$.
- **Complementary** angles: $\alpha + \beta = 90^\circ$.
- For $p \parallel q$ and a transversal, **corresponding** angles are equal and **alternate** angles are equal.
- **Interior** angles on the same side have the sum $180^\circ$.
- The converses of these rules also hold.

## Ponovitev

**Formule**
- vertically opposite angles are equal; adjacent angles on a straight line: $\alpha + \beta = 180^\circ$ (learn by heart)
- complementary angles: $\alpha + \beta = 90^\circ$; supplementary: $180^\circ$ (learn by heart)
- $1^\circ = 60'$, $1' = 60''$ (learn by heart)
- for $p \parallel q$: corresponding angles are equal, alternate angles are equal, interior angles on the same side have the sum $180^\circ$ (learn by heart)
- projection ($A$, $B$ on the same side of $p$): $|A'B'|^2 = |AB|^2 - (|BB'| - |AA'|)^2$ (learn by heart)

**Postopek**
1. Mark the given angles, lines and the transversal on a sketch.
2. Check whether $p \parallel q$ is given or justified.
3. Find the pair of angles: vertically opposite, adjacent, corresponding, alternate or interior on the same side.
4. Write an equation for the unknown angle, solve it and state the rule you used.

**Pazi na**
- Complementary angles have the sum $90^\circ$, supplementary $180^\circ$ (C comes before S).
- Minutes are not decimals: $37^\circ 42' = 37.7^\circ$.
- Vertically opposite angles are equal, adjacent angles (common arm) have the sum $180^\circ$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Two lines intersect. The sum of two of the four angles formed at the intersection is $129^\circ 20'$. Calculate the sizes of all four angles and justify your answer.

**Rešitev:**

1. Neighbouring angles at the intersection lie on a straight line, so their sum is $180^\circ$. The given sum $129^\circ 20'$ is not $180^\circ$, so the chosen angles are not neighbouring: they are vertically opposite and therefore equal.
2. Each of them measures $129^\circ 20' : 2 = 128^\circ 80' : 2 = 64^\circ 40'$.
3. The remaining two angles are adjacent to the angle $64^\circ 40'$: $179^\circ 60' - 64^\circ 40' = 115^\circ 20'$.
4. Check: $64^\circ 40' + 115^\circ 20' = 179^\circ 60' = 180^\circ$, so the sum of all four angles is $2 \cdot 180^\circ = 360^\circ$.
5. Answer: the angles measure $64^\circ 40'$, $115^\circ 20'$, $64^\circ 40'$ and $115^\circ 20'$.

**Točkovanje:** 1 mark for justifying that the angles are vertically opposite (the sum is not $180^\circ$), 1 mark for the angles $64^\circ 40'$, 1 mark for the angles $115^\circ 20'$.

### Question 2: shorter structured question, 6 marks, Paper 1 (no calculator)

The lines $p$ and $q$ are intersected by a line $t$. The angle at the intersection of $t$ with $p$ and its corresponding angle at the intersection of $t$ with $q$ measure $2y + 10^\circ$ and $4y - 30^\circ$ respectively.

a) Calculate the $y$ for which the lines $p$ and $q$ are parallel, and justify your answer. (2 marks)
b) Let $p \parallel q$. Calculate the sizes of all four angles at the intersection of the lines $t$ and $q$. (2 marks)
c) Through the intersection of the lines $t$ and $p$ there is a line $r$ that is perpendicular to $p$. Calculate the acute angle between the lines $r$ and $t$ and justify that $r$ is also perpendicular to $q$. (2 marks)

**Rešitev:**

1. a) By the rule about corresponding angles and its converse, the lines are parallel exactly when the corresponding angles are equal: $2y + 10^\circ = 4y - 30^\circ$.
2. a) $2y = 40^\circ$, so $y = 20^\circ$. Both angles measure $2 \cdot 20^\circ + 10^\circ = 4 \cdot 20^\circ - 30^\circ = 50^\circ$.
3. b) At the intersection of $t$ and $q$ the given angle measures $50^\circ$, and the angle vertically opposite to it also measures $50^\circ$.
4. b) The remaining two angles are adjacent to them: $180^\circ - 50^\circ = 130^\circ$.
5. c) The line $r$ makes a right angle with the line $p$, and the line $t$ makes an angle of $50^\circ$ with $p$. The acute angle between $r$ and $t$ completes this angle to a right angle: $90^\circ - 50^\circ = 40^\circ$.
6. c) The line $r$ is a transversal of the parallel lines $p$ and $q$. Corresponding angles are equal, so at $q$ too the angle between $r$ and $q$ measures $90^\circ$, that is, $r \perp q$.
7. Answer: $y = 20^\circ$; at the intersection of $t$ and $q$ the angles are $50^\circ$, $130^\circ$, $50^\circ$ and $130^\circ$; the acute angle between $r$ and $t$ measures $40^\circ$, and the line $r$ is perpendicular to $q$.

**Točkovanje:** a) 1 mark for the equation from the equality of corresponding angles with a justification (converse), 1 mark for $y = 20^\circ$; b) 1 mark for the angles $50^\circ$ (vertically opposite), 1 mark for the angles $130^\circ$ (adjacent); c) 1 mark for the angle $40^\circ$, 1 mark for justifying $r \perp q$ with corresponding angles.

### Oral question 1

:::premisli
What is the perpendicular projection of a point onto a line, and how do we use it to determine the distance of the point from the line?
---
Through the point $T$ we draw the perpendicular to the line $p$. Its intersection with $p$ is the perpendicular projection $T'$ of the point $T$. The distance of the point from the line is the length of the line segment $TT'$. This is the shortest distance from $T$ to the points of the line $p$. For every other point $X$ on $p$ the line segment $TX$ is the hypotenuse of the right-angled triangle $TT'X$, so it is longer than the side $TT'$.
:::

### Oral question 2

:::premisli
Prove that vertically opposite angles at the intersection of two lines are equal.
---
Let $\alpha$ and $\gamma$ be vertically opposite angles and $\beta$ an angle that has a common arm with each of them. The angles $\alpha$ and $\beta$ are adjacent on a straight line, so $\alpha + \beta = 180^\circ$. The angles $\gamma$ and $\beta$ are also adjacent on a straight line, so $\gamma + \beta = 180^\circ$. When we subtract the equations, we get $\alpha = \gamma$.
:::

### Oral question 3

:::premisli
What holds for the angles formed when a transversal intersects two parallel lines, and what does the converse of this statement say?
---
When a transversal intersects parallel lines, corresponding angles are equal and alternate angles are also equal. Interior angles on the same side of the transversal have the sum $180^\circ$. The converse says that the lines are parallel if corresponding or alternate angles are equal, or if interior angles on the same side of the transversal have the sum $180^\circ$. For lines that are not parallel these rules do not hold.
:::

## Drugače: Na sliki

Draw two horizontal parallel lines, $p$ at the top and $q$ at the bottom, and a slanted transversal $t$. Number the angles around each intersection: at $p$, angle $1$ is above $p$ to the right of $t$, angle $2$ below $p$ on the right, angle $3$ below $p$ on the left, angle $4$ above $p$ on the left. At $q$ the angles $5, 6, 7, 8$ follow in the same order. Let angle $1$ be equal to $65^\circ$:

| At $p$ | At $q$ | Size |
|---|---|---|
| $1$, $3$ | $5$, $7$ | $65^\circ$ |
| $2$, $4$ | $6$, $8$ | $115^\circ$ |

Angles $1$ and $3$ are vertically opposite, angles $1$ and $2$ are adjacent on a straight line. Angles $1$ and $5$ are corresponding, angles $3$ and $5$ alternate. Angles $2$ and $5$ are interior angles on the same side of the transversal: $115^\circ + 65^\circ = 180^\circ$. If the lines were not parallel, angles $1$ and $5$ would be different, so by measuring angles you can check whether lines are parallel.

## Drugače: Iz vsakdanjega življenja

A kitchen is full of angles:

- **Kitchen scissors.** When you open them, the blades lie on two intersecting lines. The angle between the blades is vertically opposite to the angle between the handles.
- **Wall tiles.** The horizontal joints are parallel to one another, and so are the vertical ones. A horizontal and a vertical joint are perpendicular.
- **The oven rack.** The wires are parallel lines. Every straight object that lies diagonally across them is a transversal, so the corresponding angles are equal at all the wires.
- **The kitchen clock.** At four o'clock the hands make an angle of $4 \cdot 30^\circ = 120^\circ$ (an obtuse angle), at three $90^\circ$ (a right angle), at six $180^\circ$ (a straight angle).

## Drugače: Bolj natančno

In geometry we prove statements from ones we already know. As an example let us prove that vertically opposite angles are equal. Let two lines intersect and let the angles in order be $\alpha, \beta, \gamma, \delta$. Since $\alpha$ is adjacent to the angle $\beta$ on a straight line, $\alpha + \beta = 180^\circ$. Since $\gamma$ is adjacent to the angle $\beta$ on a straight line, $\gamma + \beta = 180^\circ$. We subtract: $\alpha = \gamma$. So the equality already follows from the fact that a straight angle measures $180^\circ$.

The properties of angles at a transversal come from the **parallel axiom**, which Euclid already wrote down in a slightly different form. In a plane in which it holds, corresponding angles at parallel lines are equal. From this, using vertically opposite angles, we derive the rules for alternate angles and for the sums of interior angles.

## Preveri se

? Around the intersection of two lines we write down the angles in order, clockwise. Which list is possible?
- $40^\circ$, $140^\circ$, $140^\circ$, $40^\circ$
~ The neighbouring angles $140^\circ$ and $140^\circ$ would lie on a straight line and have the sum $280^\circ$. It is vertically opposite angles, which lie opposite each other, that are equal, not neighbouring ones.
+ $40^\circ$, $140^\circ$, $40^\circ$, $140^\circ$
- $40^\circ$, $50^\circ$, $40^\circ$, $50^\circ$
~ Adjacent angles on a straight line have the sum $180^\circ$, not $90^\circ$. Supplementary and complementary angles have been mixed up here.
- $40^\circ$, $140^\circ$, $60^\circ$, $120^\circ$
~ Neighbouring angles do measure $180^\circ$ together, but the opposite angles $40^\circ$ and $60^\circ$ would have to be equal, because they are vertically opposite.
> Opposite (vertically opposite) angles are equal, neighbouring (adjacent) angles have the sum $180^\circ$: $40^\circ + 140^\circ = 180^\circ$.

? How many degrees is the angle $25^\circ 50'$, rounded to one tenth of a degree?
- $25.5^\circ$
~ Minutes are not decimals: $50'$ is not $0.50^\circ$, because a degree has $60$ minutes, not $100$.
+ $25.8^\circ$
- $26^\circ$
~ This is rounded to whole degrees, not to tenths: $\dfrac{50}{60}^\circ \approx 0.83^\circ$, so $25^\circ 50' \approx 25.8^\circ$.
> $50' = \dfrac{50}{60}^\circ \approx 0.83^\circ$, so $25^\circ 50' \approx 25.8^\circ$.

? Why are vertically opposite angles always equal?
- Because the lines are parallel.
~ Vertically opposite angles do not need parallelism: they are formed at the intersection of any two lines. We need parallelism for angles at a transversal.
- Because both are acute.
~ Vertically opposite angles can also be obtuse or right. The type of angle is not a reason for equality.
+ Because each of them is adjacent to the same angle on a straight line, so both measure $180^\circ$ minus the same number.
> If $\alpha + \beta = 180^\circ$ and $\gamma + \beta = 180^\circ$, then $\alpha = 180^\circ - \beta = \gamma$.

? (no calculator) An angle and its complementary angle differ by $20^\circ$. How many degrees is the larger of them?
= 55 ° | 0
~ 100 | This would be true for supplementary angles with the sum $180^\circ$. Complementary angles have the sum $90^\circ$.
~ 35 | This is the smaller angle. The question asks for the larger one.
~ 70 | This is $90^\circ - 20^\circ$: you subtracted the difference from the sum instead of solving the system. The angles $70^\circ$ and $20^\circ$ differ by $50^\circ$.
> We have $x + y = 90^\circ$ and $x - y = 20^\circ$. We add: $2x = 110^\circ$, $x = 55^\circ$, $y = 35^\circ$.

? The wires of an oven rack are parallel, and a straight stick crosses them. At the first wire one interior angle measures $72^\circ$. What is the interior angle on the same side of the stick at the neighbouring wire?
- $72^\circ$
~ It is corresponding and alternate angles that are equal. Interior angles on the same side of a transversal are supplementary.
+ $108^\circ$
- $18^\circ$
~ This is the complement to $90^\circ$. Interior angles on the same side of a transversal add up to $180^\circ$.
> At parallel lines, interior angles on the same side of a transversal have the sum $180^\circ$: $180^\circ - 72^\circ = 108^\circ$.

? (no calculator) The line segment $AB$ is $10\,\text{cm}$ long. Its endpoints lie on the same side of the line $p$: $A$ is $1\,\text{cm}$ away from it and $B$ is $9\,\text{cm}$ away. How many centimetres long is the perpendicular projection of the line segment $AB$ onto $p$?
= 6 cm | 0
~ 8 | This is the difference of the distances of the endpoints from the line, $9 - 1$, that is, the other shorter side. The projection is the side $\sqrt{10^2 - 8^2}$.
~ 10 | The projection is this long only if the line segment is parallel to $p$. Here the endpoints are at different distances from the line.
~ 0 | You added the distances ($1 + 9 = 10$) and got $\sqrt{10^2 - 10^2} = 0$. We add only when the endpoints are on different sides of the line.
> The two shorter sides of the right-angled triangle are the projection and the difference of the distances $9 - 1 = 8\,\text{cm}$, and the hypotenuse is $AB$: $|A'B'|^2 = 100 - 64 = 36$, so $|A'B'| = 6\,\text{cm}$.

<<RACUN
enako: (129+20/60)/2 | 64+40/60
enako: 180-(64+40/60) | 115+20/60
enako: 2*(64+40/60)+2*(115+20/60) | 360
resi: 2*y+10=4*y-30 | y | 20
vrednost: 2*20+10 | 50
vrednost: 4*20-30 | 50
vrednost: 180-50 | 130
vrednost: 90-50 | 40
vrednost: sqrt(5^2-(4-1)^2) | 4
vrednost: sqrt(13^2-(8-3)^2) | 12
vrednost: sqrt(10^2-(9-1)^2) | 6
resi: x+(x-20)=90 | x | 55
>>

:::simboli
\alpha | given angle | | ° | in Example 3 the interior angle at $p$
\beta | adjacent or complementary angle of the angle $\alpha$ | \beta = 180^\circ - \alpha | ° | complementary angle: $\beta = 90^\circ - \alpha$; in Example 3 the interior angle at $q$
\gamma | vertically opposite, adjacent or alternate angle | | ° | depending on the example
x | the smaller of two adjacent angles on a straight line (Example 4) | | ° |
y | unknown in the expressions for the corresponding angles $2y + 10^\circ$ and $4y - 30^\circ$ | | ° |
A, B | points, the endpoints of the line segment $AB$ | | | in Example 5 the tops of the poles
p, q | lines | | | in block 4 $p$ is the line onto which we project, in Example 5 the ground
A', B' | perpendicular projections of the points $A$ and $B$ onto the line $p$ | | | $A'B'$ is the projection of the line segment $AB$
:::
