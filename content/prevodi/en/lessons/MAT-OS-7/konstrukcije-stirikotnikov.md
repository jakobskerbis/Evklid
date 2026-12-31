---
izvirnik: 6f41fbace012
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take four drinking straws of equal length and tie them together at the ends with string to make a frame. You can shape the frame into a square, but when you press it gently from the side, it gives way and becomes a flattened rhombus. The sides have stayed the same, but the shape has not. A triangle made of three straws does not give way: it is **rigid**.

That is why with quadrilaterals it is not enough to know the sides. Once you can choose the right data and divide a quadrilateral into triangles, you can construct it accurately. Carpenters need this when making shelves and frames, roofers for roofs and gardeners for flower beds. You will use everything you already know about constructing triangles and about types of quadrilaterals.

## Razlaga

**1. Labels.** We label the vertices of a quadrilateral anticlockwise: $A$, $B$, $C$, $D$. The sides are $a = |AB|$, $b = |BC|$, $c = |CD|$, $d = |DA|$. The interior angles $\alpha$, $\beta$, $\gamma$, $\delta$ are at the vertices $A$, $B$, $C$, $D$. The diagonal $e$ joins $A$ and $C$, and the diagonal $f$ joins $B$ and $D$.

**2. We divide the quadrilateral into triangles.** Each diagonal divides a convex quadrilateral (one without an angle pointing inwards) into two triangles. For example, the diagonal $e$ divides it into triangles $ABC$ and $ACD$. As you can already construct triangles using the congruence conditions SSS, SAS, ASA and SSA, the path is always similar: **first you construct one triangle, then you add the fourth vertex.** A triangle that we construct as an intermediate step is called an **auxiliary triangle**.

**3. How many pieces of data we need.** A quadrilateral is **determined** when all the quadrilaterals you can construct from the given data are congruent. For a general quadrilateral you need $5$ pieces of data: $3$ for the first triangle and another $2$ for the fourth vertex. Special quadrilaterals have properties that “give away” some of the data:

| Shape | Property that helps | Data needed | Example |
|---|---|---|---|
| square | all sides equal, angles $90^\circ$ | $1$ | $a$ |
| rectangle | angles $90^\circ$, $c = a$, $d = b$ | $2$ | $a$, $b$ |
| rhombus | all sides equal | $2$ | $a$, $\alpha$ |
| parallelogram | $c = a$, $d = b$ | $3$ | $a$, $b$, $\alpha$ |
| kite | $\lvert AD \rvert = \lvert AB \rvert$, $\lvert CD \rvert = \lvert CB \rvert$ | $3$ | $a$, $b$, $e$ |
| trapezium | $AB \parallel CD$ | $4$ | $a$, $c$, $d$, $\alpha$ |

:::premisli
Why are two pieces of data enough for a rhombus, while you need three for a parallelogram?
---
In a parallelogram the adjacent sides can be different, so you must know $a$ and $b$ and one more piece of data about the shape (an angle or a diagonal). In a rhombus $b = a$, so one length is already known and only the piece of data about the shape is left.
:::

**4. The construction procedure.** You solve a construction problem in the same steps as with triangles:

1. **Sketch.** Draw the shape freehand, label the vertices and highlight the given data.
2. **Analysis.** Find an auxiliary triangle that you can construct from the given data. Work out which condition applies.
3. **Checking existence.** For the auxiliary triangle, check the triangle inequality (the two shorter sides together are longer than the longest) or the sum of the angles.
4. **Construction.** Construct the auxiliary triangle, then the fourth vertex using the properties of the shape: parallel lines, equal sides, right angles or symmetry.
5. **Discussion.** How many solutions does the problem have?

You often get the fourth vertex as the **intersection of two arcs**: when you know how far the point is from two vertices already drawn, you draw an arc with that radius around each of them.

:::premisli
Let a parallelogram have $a = 5\,\text{cm}$, $b = 3\,\text{cm}$ and the diagonal $e = 9\,\text{cm}$. Predict what happens when you try to construct the auxiliary triangle $ABC$.
---
It does not work. The arcs around $A$ with radius $9\,\text{cm}$ and around $B$ with radius $3\,\text{cm}$ do not intersect, because $5 + 3 = 8 < 9$. Triangle $ABC$ does not exist, so such a parallelogram does not exist.
:::

**5. Simulation.** In the simulation below (“Constructing quadrilaterals”), set a parallelogram with $a = 5\,\text{cm}$, $b = 3\,\text{cm}$ and $\alpha = 60^\circ$ (as in Example 1) and look at the construction step by step, then at the construction of a trapezium. At each step, ask yourself which property of the shape justifies it. Notice that in both constructions a triangle appears first, and only then the fourth vertex.

## Rešeni primeri

### Example 1 (easier)

Construct a parallelogram $ABCD$ with sides $a = 5\,\text{cm}$, $b = 3\,\text{cm}$ and angle $\alpha = 60^\circ$.

**Podatki:** parallelogram $ABCD$, $a = 5\,\text{cm}$, $b = 3\,\text{cm}$, $\alpha = 60^\circ$
**Iščemo:** the construction of parallelogram $ABCD$

:::formula
In a parallelogram opposite sides are equal: $|CD| = a$, $|DA| = b$. The auxiliary triangle $ABD$ is determined by SAS.
:::

**Rešitev:**

1. Analysis: as $|DA| = b = 3\,\text{cm}$, we know two sides of triangle $ABD$ and the angle $\alpha$ between them, so we construct it by SAS.
2. We draw line segment $AB$ of length $5\,\text{cm}$, because we start with a given side.
3. At vertex $A$ we construct an angle of $60^\circ$ (with a protractor or with compasses, as for an equilateral triangle), because this is the angle $\alpha$.
4. On the new arm we mark off $3\,\text{cm}$ from $A$ and get the vertex $D$, because $|AD| = b$.
5. Around $D$ we draw an arc with radius $5\,\text{cm}$, and around $B$ an arc with radius $3\,\text{cm}$. The intersection on the same side of line $AB$ as $D$ is the vertex $C$, because $|CD| = a$ and $|BC| = b$ must hold.
6. Let us check: the angle $\beta$ must measure $180^\circ - 60^\circ = 120^\circ$, because the sum of adjacent angles in a parallelogram is $180^\circ$.
7. Answer: parallelogram $ABCD$ is determined and there is one solution; we got the vertex $C$ as the intersection of two arcs.

### Example 2 (medium)

Construct a rhombus $ABCD$ with diagonals $e = 6\,\text{cm}$ and $f = 4\,\text{cm}$.

**Podatki:** rhombus $ABCD$, $e = |AC| = 6\,\text{cm}$, $f = |BD| = 4\,\text{cm}$
**Iščemo:** the construction of rhombus $ABCD$

:::formula
The diagonals of a rhombus are perpendicular and bisect each other at the point $S$:
$|AS| = |SC| = \dfrac{e}{2}$, $|BS| = |SD| = \dfrac{f}{2}$
:::

**Rešitev:**

1. We draw the diagonal $AC$ of length $6\,\text{cm}$, because it gives us two vertices at once.
2. We construct the perpendicular bisector of line segment $AC$. It passes through the midpoint $S$ and is perpendicular to $AC$, which are exactly the properties of the other diagonal.
3. We work out $\dfrac{f}{2} = \dfrac{4\,\text{cm}}{2} = 2\,\text{cm}$, because $S$ also bisects the diagonal $f$.
4. On the bisector we mark off $2\,\text{cm}$ from $S$ on each side and get $B$ and $D$.
5. We join $A$, $B$, $C$, $D$. Let us check by measuring: all four sides are equally long, approximately $3.6\,\text{cm}$.
6. Answer: we constructed the rhombus from its diagonals without knowing the side; the problem has one solution.

### Example 3 (harder)

A carpenter is making the side panel of a shelf in the shape of a trapezium. The bottom edge (base $a$) measures $70\,\text{cm}$, the top edge (base $c$) $30\,\text{cm}$, and the legs measure $b = 40\,\text{cm}$ and $d = 50\,\text{cm}$. Construct the panel so that $1\,\text{cm}$ on paper means $10\,\text{cm}$ in reality.

**Podatki:** trapezium $ABCD$, $AB \parallel CD$, $a = 70\,\text{cm}$, $c = 30\,\text{cm}$, $b = 40\,\text{cm}$, $d = 50\,\text{cm}$; $1\,\text{cm}$ on paper is $10\,\text{cm}$ in reality
**Iščemo:** the construction of the trapezium on paper

:::formula
Through the vertex $D$ we draw a line parallel to the leg $BC$; it crosses $AB$ at the point $E$. The auxiliary triangle $AED$ has sides $|AE| = a - c$, $|ED| = b$, $|AD| = d$.
:::

**Rešitev:**

1. We convert to the size on paper (divide by $10$): $a = 7\,\text{cm}$, $c = 3\,\text{cm}$, $b = 4\,\text{cm}$, $d = 5\,\text{cm}$.
2. Analysis: quadrilateral $EBCD$ is a parallelogram, because $EB \parallel DC$ and $ED \parallel BC$. So $|EB| = c$ and $|ED| = b$.
3. The sides of the auxiliary triangle: $|AE| = a - c = 7\,\text{cm} - 3\,\text{cm} = 4\,\text{cm}$, $|ED| = 4\,\text{cm}$, $|AD| = 5\,\text{cm}$.
4. We check existence: $4 + 4 = 8 > 5$, so triangle $AED$ exists.
5. We draw $AB = 7\,\text{cm}$ and on it the point $E$ so that $|AE| = 4\,\text{cm}$. Around $A$ we draw an arc with radius $5\,\text{cm}$, around $E$ an arc with radius $4\,\text{cm}$. Their intersection is $D$.
6. Through $D$ we construct a line parallel to $AB$, because the bases must be parallel. On it we mark off $3\,\text{cm}$ from $D$ towards the side where $B$ is, and get $C$.
7. Let us check by measuring: $|BC|$ must be $4\,\text{cm}$.
8. Answer: we construct the panel as a trapezium with sides $7$, $4$, $3$ and $5\,\text{cm}$; the key is the auxiliary triangle with sides $4$, $4$ and $5\,\text{cm}$.

### Example 4: your turn

Construct a kite $ABCD$ with $|AB| = |AD| = a = 5\,\text{cm}$, $|CB| = |CD| = b = 3\,\text{cm}$ and the diagonal of symmetry $e = |AC| = 6\,\text{cm}$.

**Podatki:** kite $ABCD$, $a = 5\,\text{cm}$, $b = 3\,\text{cm}$, $e = 6\,\text{cm}$
**Iščemo:** the construction of kite $ABCD$

:::formula
Auxiliary triangle $ABC$ by SSS ($a$, $b$, $e$). The diagonal $e$ is the axis of symmetry of the kite.
:::

**Rešitev:**

1. We check that triangle $ABC$ exists: $5 + 3 = 8 > 6$, so it does.
2. We draw $AC = 6\,\text{cm}$. Around $A$ we draw an arc with radius $5\,\text{cm}$, around $C$ an arc with radius $3\,\text{cm}$; their intersection is $B$, because $|AB| = a$ and $|CB| = b$ must hold.
3. How do you get the vertex $D$? Think about it yourself, then check:

:::premisli
Where is the vertex $D$ and how do you construct it?
---
$D$ is the mirror image of $B$ in the diagonal $AC$, because $e$ is the axis of symmetry. On the other side of $AC$ you again draw an arc around $A$ with radius $5\,\text{cm}$ and around $C$ with radius $3\,\text{cm}$; their intersection is $D$. Then you join $A$, $B$, $C$, $D$.
:::

## Pogoste napake

- **“Four sides determine a quadrilateral, just as three determine a triangle.”** A quadrilateral is not rigid: with sides $4$, $4$, $4$, $4\,\text{cm}$ you can get a square or a rhombus flattened by any amount. Correction: besides the sides you need one more piece of data about the shape, an angle or a diagonal.
- **A diagonal mistaken for a side.** For a rectangle with $a = 4\,\text{cm}$ and $e = 5\,\text{cm}$ a pupil marks off $5\,\text{cm}$ on the perpendicular at $B$, as if this were $b$. But the diagonal joins $A$ and $C$. Correction: put the right angle at $B$, and get $C$ with an arc around $A$ with radius $e$.
- **Forgetting to check existence.** A parallelogram with $a = 6\,\text{cm}$, $b = 2\,\text{cm}$ and $e = 9\,\text{cm}$ does not exist, because $6 + 2 < 9$. Correction: before constructing, check the triangle inequality for the auxiliary triangle.
- **For a trapezium from four sides, an auxiliary triangle with the side $a$.** A pupil takes the sides $a$, $b$, $d$. But the correct side is the difference of the bases $a - c$, because we moved the leg $b$ by the length $c$. Correction: first work out $a - c$.
- **Incorrect labelling.** The side $b$ between $A$ and $B$ or the diagonal $e$ between $B$ and $D$ gives a different shape from the one the problem asks for. Correction: label the vertices anticlockwise, $b = |BC|$, $e = |AC|$.

## Povzetek

- Vertices $A$, $B$, $C$, $D$ anticlockwise; $a = |AB|$, $b = |BC|$, $c = |CD|$, $d = |DA|$, $e = |AC|$, $f = |BD|$.
- You construct a quadrilateral by first constructing an **auxiliary triangle** (SSS, SAS, ASA, SSA), then the fourth vertex using the properties of the shape.
- The number of pieces of data needed: square $1$, rectangle and rhombus $2$, parallelogram and kite $3$, trapezium $4$, general quadrilateral $5$.
- Four sides do not determine a quadrilateral; you also need an angle or a diagonal.
- The fourth vertex is often the intersection of two arcs, or of a parallel line and an arc.
- Trapezium from four sides: the auxiliary triangle has sides $a - c$, $b$, $d$.
- Always check that the auxiliary triangle exists and do the discussion.

## Drugače: Na sliki

Imagine a parallelogram $ABCD$ with the diagonal $BD$ drawn in it. The shape is now made of two triangles, $ABD$ at the bottom left and $BCD$ at the top right. If you turn the upper triangle through half a turn about the midpoint of the diagonal $BD$, it covers the lower one exactly. So a parallelogram is two congruent triangles glued together along the diagonal.

That is why drawing a parallelogram is like drawing one triangle and its “turned copy”. With a kite the picture is similar, except that the second triangle is a **mirror** copy of the first in the diagonal $AC$. With a trapezium you cut the parallelogram $EBCD$ off the shape and triangle $AED$ is left. When you see these triangles in a shape, you know which data are missing and which you get for free.

## Drugače: Iz vsakdanjega življenja

Think of a folding garden trellis made of slats that form rhombuses. When you stretch it, the rhombuses flatten, and when you squeeze it, they get narrower. The sides of the slats do not change, but the shape of the rhombuses does. That is why four lengths do not tell you what the shape will be.

A carpenter who makes a picture frame or a cupboard door knows this problem. To stop a rectangular frame from giving way into a parallelogram, they fix a slanting strip across a corner. This strip is really a **diagonal** that divides the frame into two rigid triangles. You do the same in a construction: a diagonal or an angle is the extra piece of data that “locks” the shape. That is why you see so many triangles on bridges and electricity pylons.

## Drugače: Korak za korakom s številkami

Let us construct a rectangle with $a = 4\,\text{cm}$ and diagonal $e = 5\,\text{cm}$.

1. **Sketch:** rectangle $ABCD$, with the diagonal $AC$ highlighted. The auxiliary triangle $ABC$ has a right angle at $B$.
2. **Data for the triangle:** $|AB| = 4\,\text{cm}$, $\beta = 90^\circ$, $|AC| = 5\,\text{cm}$. The given angle $\beta$ is opposite the longer side $e$, so this is the SSA condition.
3. **Existence:** $e = 5\,\text{cm} > a = 4\,\text{cm}$, because the diagonal, being the hypotenuse, is longer than the side. The triangle exists.
4. **Construct:** $AB = 4\,\text{cm}$, a perpendicular at $B$, and an arc around $A$ with radius $5\,\text{cm}$ crosses the perpendicular at $C$.
5. **The fourth vertex:** you measure $|BC| = 3\,\text{cm}$. At $A$ a perpendicular to $AB$, and an arc around $A$ with radius $3\,\text{cm}$ gives $D$, because $|AD| = |BC|$.
6. **Preveri:** measure $|BD|$; in a rectangle $f = e = 5\,\text{cm}$ must hold.

## Drugače: Bolj natančno

Why does a general quadrilateral need exactly $5$ pieces of data? The diagonal $e$ divides it into triangles $ABC$ and $ACD$. For the first one you need $3$ pieces of data. The second triangle has the side $AC$ already drawn, so for it you need only $2$ more, e.g. $c$ and $d$. Altogether $3 + 2 = 5$.

Each property of a special quadrilateral is one equation “for free”. For a parallelogram these are $c = a$ and $d = b$, so $5 - 2 = 3$. For a rhombus $b = a$ also holds, so $2$ are left. For a rectangle they are $c = a$, $d = b$ and the right angle, so $5 - 3 = 2$. For a square there is also $b = a$, so $1$ piece of data is enough.

The discussion is not a formality. With SSA an arc can cross the arm of an angle at two points and you get two different shapes. Then check whether both solutions satisfy the conditions of the problem, for example whether the vertices are in the correct order and the sides do not cross.

## Preveri se

? How many pieces of data do you need for a parallelogram to be determined?
- $2$
~ Two pieces of data are enough for a rectangle or a rhombus, where a property of the shape supplies its form or a length. For a parallelogram we know only the relations $c = a$ and $d = b$.
+ $3$
- $4$
~ Four sides are not needed, because opposite sides are equal; besides, without an angle or a diagonal the shape would still not be determined.
- $5$
~ A general quadrilateral needs five pieces of data. A parallelogram has properties that give two of them for free.
> E.g. $a$, $b$ and $\alpha$: the auxiliary triangle $ABD$ by SAS, then $C$ from the arcs $|CD| = a$, $|BC| = b$.

? Ana says: “A quadrilateral with sides $4$, $4$, $4$ and $4\,\text{cm}$ is a square.” Is she right?
- Yes, because equal sides mean a square.
~ Every rhombus has equal sides. Only a rhombus with right angles is a square.
- Yes, because four sides determine a quadrilateral.
~ This is true of the three sides of a triangle, not of a quadrilateral. A quadrilateral is not rigid and can give way.
+ No, it can also be a rhombus that is not a square.
> With the same sides you get a square or a rhombus flattened by any amount. You also need an angle or a diagonal.

? Let a parallelogram have $a = 6\,\text{cm}$, $b = 2\,\text{cm}$ and $e = 9\,\text{cm}$. What is true?
- There is exactly one such parallelogram.
~ It makes sense to count the solutions only once you have checked that the auxiliary triangle $ABC$ exists.
+ It does not exist, because $6 + 2 < 9$.
- There are two, one on each side of $AB$.
~ The shape on the other side of $AB$ is only a mirror image and is congruent to the first. But here triangle $ABC$ does not exist at all.
> The auxiliary triangle $ABC$ has sides $6$, $2$ and $9\,\text{cm}$, which breaks the triangle inequality.

? A trapezium has $a = 8\,\text{cm}$, $c = 5\,\text{cm}$, $b = 4\,\text{cm}$, $d = 3\,\text{cm}$. Which sides does the auxiliary triangle have?
- $8$, $4$ and $3\,\text{cm}$
~ You took the whole base $a$. We moved the leg $b$ by $c$, so the third side is $a - c$.
+ $3$, $4$ and $3\,\text{cm}$
- $13$, $4$ and $3\,\text{cm}$
~ You added the bases. The auxiliary triangle has the difference of the bases, $a - c$.
> $a - c = 8\,\text{cm} - 5\,\text{cm} = 3\,\text{cm}$, and the other two sides are the legs $b = 4\,\text{cm}$ and $d = 3\,\text{cm}$.

? Construct a rectangle with $a = 4\,\text{cm}$ and diagonal $e = 5\,\text{cm}$. How do you get the vertex $C$?
- You mark off $5\,\text{cm}$ on the perpendicular at $B$.
~ You have mistaken the diagonal for the side $b$. The diagonal joins $A$ and $C$, not $B$ and $C$.
- You mark off $5\,\text{cm}$ on the perpendicular at $A$.
~ This gives you a point on line $AD$ that is $5\,\text{cm}$ from $A$, not the vertex $C$. The vertex $C$ lies above $B$, not above $A$.
+ An arc around $A$ with radius $5\,\text{cm}$ crosses the perpendicular to $AB$ drawn at the point $B$.
> $C$ lies on the perpendicular at $B$ (right angle) and is $e = 5\,\text{cm}$ from $A$, so it is the intersection of the arc and the perpendicular.

:::simboli
A, B, C, D | vertices of the quadrilateral | | | in order around the shape
a | side AB | | | in a trapezium a base
b | side BC | | | in a trapezium a leg
c | side CD | | | in a trapezium the other, shorter base
d | side DA | | | in a trapezium the other leg
e | diagonal AC | |
f | diagonal BD | |
S | intersection of the diagonals | | | in a rhombus it bisects the diagonals
E | intersection of AB and the line through D parallel to the leg BC | | | the auxiliary triangle AED has the side AE = a − c
:::
