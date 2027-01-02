---
izvirnik: 3f48a2f34d17
stanje: preverjeno
demo: simetrija
avtor: AI
---

## Zakaj se tega učimo

Ana is trying on a jacket in a clothes shop and looks at the price tag in the fitting-room mirror. The text $49\,€$ is reversed in the mirror. The image of the tag is just as big as the tag and seems to be as far behind the mirror as the tag is in front of it. At the counter a shop assistant is folding a T-shirt: he folds it down the middle and the left sleeve exactly covers the right one.

The two scenes look different, but the same idea is hidden in both. Each has one line (the mirror, the fold). Every point has a partner on the other side of the line, which is as far from the line as the point itself. In mathematics we call this **reflection in a line**. The T-shirt, which exactly covers itself when folded, is a **symmetrical shape**.

You need reflection when you draw a pattern or a logo that must be the same on both sides, and when you check whether a shape is drawn correctly. The perpendicular and the perpendicular bisector of a line segment from the basic constructions will help you.

## Razlaga

**1. What the picture shows.** On a square grid there is a vertical line $o$. To the left of it is triangle $ABC$, and to the right its mirror image $A'B'C'$ (we read “A prime, B prime, C prime”).

:::risba skica
opis: A square grid with a vertical axis o in the middle. To the left of the axis is triangle ABC: A is 4 squares to the left of the axis, B 1 square, C 3 squares. On the right is the mirror image A'B'C': A' is 4 squares to the right of the axis, B' 1 square, C' 3 squares, each in the same row as the original. The dashed horizontal line segments AA', BB' and CC' cross the axis at a right angle.
območje: 0; 0 .. 10; 5
mreža: da
črta: 5; 0 -> 5; 5 | debelo
črta: 1; 1 -> 9; 1 | črtkano
črta: 4; 2 -> 6; 2 | črtkano
črta: 2; 4 -> 8; 4 | črtkano
lik: 1; 1 -> 4; 2 -> 2; 4 | modra
lik: 9; 1 -> 6; 2 -> 8; 4 | oranžna
pravikot: 5; 1 | 9; 1 | 5; 2
točka: 1; 1 | A | pod
točka: 4; 2 | B | desno
točka: 2; 4 | C | nad
točka: 9; 1 | A' | pod
točka: 6; 2 | B' | levo
točka: 8; 4 | C' | nad
napis: 5; 4,7 | o | desno
:::

Count the squares. Vertex $A$ is $4$ squares to the left of the axis, and $A'$ is $4$ squares to the right, in the same row. For $B$ and $B'$ the distance to the axis is $1$ square, and for $C$ and $C'$ it is $3$. The dashed line segments $AA'$, $BB'$ and $CC'$ are horizontal, and the axis is vertical. The axis crosses them at a right angle, each one exactly at its midpoint.

**2. Reflecting a point.** Line $o$ is called the **axis of reflection**. Point $A'$ is the **mirror image** of point $A$ if the axis $o$ is the perpendicular bisector of line segment $AA'$. This means two things:

- line segment $AA'$ is **perpendicular** to the axis,
- the axis bisects it, so $A$ and $A'$ are **the same distance from the axis**, each on its own side.

A point that lies on the axis is its own image: $A' = A$.

:::premisli
We move vertex $C$ by $1$ square closer to the axis, in the same row. Where does $C'$ move? How many squares long will line segment $CC'$ be now?
---
$C'$ also moves by $1$ square closer to the axis, because it must be as far from it as $C$. Both points are now $2$ squares from the axis, so $CC'$ is $2 + 2 = 4$ squares long instead of $6$.
:::

**3. Construction without a grid.** On a blank sheet we reflect a point with the help of a perpendicular:

1. Construct the perpendicular through $A$ to the axis $o$. Label its intersection with the axis $F$.
2. Place the compass point at $F$ and open the compasses to $A$.
3. Draw an arc on the other side of the axis. Where it crosses the perpendicular is $A'$.

We reflect a shape vertex by vertex. Then we join the images in the same order: $A'B'$, $B'C'$ and $C'A'$.

**4. What is preserved.** The mirror image is **congruent** to the original: it has the same shape and size. The lengths of the sides, the sizes of the angles, the perimeter and the area are preserved. Only the position and the **orientation** change, that is, the direction in which the vertices follow one another when we go round them in order. In the picture $A \to B \to C$ goes anticlockwise, while $A' \to B' \to C'$ goes clockwise. That is why the reflection of a left glove looks like a right glove.

**5. Symmetrical shapes.** A shape has **line symmetry** if there is a line in which we can reflect it and get the same shape again. Such a line is called an **axis of symmetry**. If you fold the shape along it, the halves cover each other exactly, like the sleeves of a folded T-shirt. A shape can have several axes or none:

| Shape | Number of axes |
|---|---|
| line segment | $2$ |
| angle | $1$ |
| scalene triangle | $0$ |
| isosceles triangle | $1$ |
| equilateral triangle | $3$ |
| rectangle | $2$ |
| square | $4$ |
| circle | infinitely many |

Here the isosceles triangle is not equilateral, and the rectangle is not a square. The axes of a line segment are its perpendicular bisector and the line on which it lies. The axis of an angle is its bisector, and the axis of an isosceles triangle is the perpendicular bisector of its base. The axes of an equilateral triangle are the perpendicular bisectors of all three sides. The axes of a rectangle pass through the midpoints of opposite sides, and a square has both diagonals as well as these two. For a circle, every line through the centre is an axis.

Letters are shapes too. The letter **A** (without decorations) has $1$ axis, a vertical one. The letter **H** has $2$ axes, and the letter **F** has none.

:::premisli
Why is the diagonal of a rectangle that is not a square not an axis of symmetry, while the diagonal of a square is?
---
Reflection preserves lengths. Reflected in the diagonal, the longer side would have to land on the shorter one, which is not possible, so after folding a corner sticks out beyond the shape. In a square the sides are equally long, so the halves cover each other.
:::

**6. Writing it with symbols.** Let us return to reflecting a single point. If a point is at distance $d$ from the axis, its image is at distance $d' = d$ from the axis. The distance between the point and its image is twice as large:

$$\lvert AA'\rvert = 2d$$

For point $A$ in the picture $d = 4$ squares, so $\lvert AA'\rvert = 2 \cdot 4 = 8$ squares.

**7. A slanting axis.** The axis can also be slanting. We still measure the distance to it perpendicular to the axis, not horizontally. In the simulation below (**Reflection in a line and point symmetry**) choose “Slanted mirror line” and drag point $A$ right onto the axis. Notice that $A'$ merges with $A$ and that line segment $AA'$ stays perpendicular to the axis all the time. The button “Point” shows point symmetry, which you will learn about later.

## Rešeni primeri

### Example 1 (easier)

A designer is drawing a symmetrical logo for a shoe shop. She has drawn the left half, and the axis is vertical. The tip of the heel, point $A$, is $3\,\text{cm}$ from the axis. Where must she draw its image $A'$, and how far will $A'$ be from $A$?

**Podatki:** the axis $o$ is vertical; the distance of point $A$ from the axis is $d = 3\,\text{cm}$
**Iščemo:** the position of point $A'$ and the length $\lvert AA'\rvert$

:::formula
$d' = d$ and $\lvert AA'\rvert = 2d$
:::

**Rešitev:**

1. She draws the perpendicular to the axis through $A$, because $A'$ lies on it.
2. She draws point $A'$ on the other side of the axis, $d' = 3\,\text{cm}$ from it, because the point and its image are the same distance from the axis.
3. $\lvert AA'\rvert = 2 \cdot 3\,\text{cm} = 6\,\text{cm}$, because the path from $A$ to $A'$ contains two equal distances to the axis.
4. Answer: $A'$ is on the other side of the axis, $3\,\text{cm}$ from it, on the perpendicular through $A$; it is $6\,\text{cm}$ from $A$.

### Example 2 (medium)

On the left half of a shop window there is a sticker in the shape of triangle $ABC$. On the right half they want its mirror image in the vertical axis $o$ (the edge between the halves). Vertices $A$ and $C$ are $2\,\text{cm}$ from the axis, and vertex $B$ is $5\,\text{cm}$ from it. The sides measure $\lvert AB\rvert = 3\,\text{cm}$, $\lvert AC\rvert = 4\,\text{cm}$ and $\lvert BC\rvert = 5\,\text{cm}$. How far from the axis will the vertices of the image be, how far will each vertex be from its image, and how many centimetres of tape do they need to edge the image?

**Podatki:** $d_A = 2\,\text{cm}$, $d_B = 5\,\text{cm}$, $d_C = 2\,\text{cm}$; $\lvert AB\rvert = 3\,\text{cm}$, $\lvert AC\rvert = 4\,\text{cm}$, $\lvert BC\rvert = 5\,\text{cm}$; the axis is vertical, the triangle is to the left of it
**Iščemo:** the distances of the vertices of the image from the axis, $\lvert AA'\rvert$, $\lvert BB'\rvert$, $\lvert CC'\rvert$ and the perimeter of triangle $A'B'C'$

:::formula
$d' = d$, $\lvert XX'\rvert = 2d$ and $\lvert A'B'\rvert = \lvert AB\rvert$ (reflection preserves lengths)
:::

**Rešitev:**

1. The images are to the right of the axis, as far away as the originals: $A'$ and $C'$ at $2\,\text{cm}$, $B'$ at $5\,\text{cm}$.
2. The distances to the images are double: $\lvert AA'\rvert = 2 \cdot 2\,\text{cm} = 4\,\text{cm}$, $\lvert BB'\rvert = 2 \cdot 5\,\text{cm} = 10\,\text{cm}$, $\lvert CC'\rvert = 2 \cdot 2\,\text{cm} = 4\,\text{cm}$.
3. Reflection preserves lengths, so the image has sides of $3\,\text{cm}$, $4\,\text{cm}$ and $5\,\text{cm}$.
4. The perimeter of the image: $3\,\text{cm} + 4\,\text{cm} + 5\,\text{cm} = 12\,\text{cm}$, the same as the perimeter of the original.
5. Answer: $A'$ and $C'$ are $2\,\text{cm}$ to the right of the axis, and $B'$ is $5\,\text{cm}$ to the right; $\lvert AA'\rvert = \lvert CC'\rvert = 4\,\text{cm}$, $\lvert BB'\rvert = 10\,\text{cm}$. They need $12\,\text{cm}$ of tape for the edging.

### Example 3 (harder)

A shop's paper bag has a symmetrical logo, but the axis is not drawn. Point $A$ and its image $A'$ are $10\,\text{cm}$ apart. Point $T$ lies on the axis and is $6\,\text{cm}$ from $A$. How do you find the axis? How far is $A$ from the axis? What is $\lvert TA'\rvert$?

**Podatki:** $\lvert AA'\rvert = 10\,\text{cm}$; $T$ lies on the axis; $\lvert TA\rvert = 6\,\text{cm}$
**Iščemo:** the construction of the axis, the distance $d$ of point $A$ from the axis, the length $\lvert TA'\rvert$

:::formula
The axis is the perpendicular bisector of line segment $AA'$. Every point on the perpendicular bisector is the same distance from $A$ and $A'$: $\lvert TA'\rvert = \lvert TA\rvert$.
:::

**Rešitev:**

1. The axis is the perpendicular bisector of line segment $AA'$, because this is how the mirror image is defined (section 2). We draw arcs with the same radius around $A$ and $A'$, greater than $10\,\text{cm} : 2 = 5\,\text{cm}$, e.g. $7\,\text{cm}$, and join their intersections.
2. The axis bisects line segment $AA'$, so $d = 10\,\text{cm} : 2 = 5\,\text{cm}$.
3. Your turn: what is $\lvert TA'\rvert$? Do not measure, justify it by the position of point $T$.

:::premisli
What is $\lvert TA'\rvert$? Why do you not need to know exactly where on the axis $T$ lies?
---
$\lvert TA'\rvert = 6\,\text{cm}$. Point $T$ lies on the perpendicular bisector of line segment $AA'$, so it is as far from $A'$ as from $A$. Answer: the axis is the perpendicular bisector of line segment $AA'$, point $A$ is $5\,\text{cm}$ from it, $\lvert TA'\rvert = 6\,\text{cm}$.
:::

## Pogoste napake

- **Measuring the distance to the axis at a slant.** With a slanting axis a pupil measures horizontally or “by eye”, so the image lands in the wrong place. The distance to a line is the distance along the perpendicular. Correct: first construct the perpendicular through the point, then measure along it.
- **The image stays on the same side of the axis.** If you draw the image on the same side, you have only moved the shape. The axis must bisect line segment $AA'$, so the point and its image are on opposite sides. Correct: mark the image on the other side, the same distance from the axis.
- **The distance to the image equals the distance to the axis.** For a point $3\,\text{cm}$ from the axis a pupil says that the image is $3\,\text{cm}$ from the point. That is only half the way: it is $d$ to the axis, and another $d$ from the axis to the image. Correct: $\lvert AA'\rvert = 2d$.
- **Counting axes incorrectly.** A pupil thinks that the diagonals of a rectangle are axes, but gives a square only $2$ axes. Along the diagonal of a rectangle the halves do not cover each other, because the adjacent sides have different lengths; in a square they do. Correct: test every line by folding. A rectangle has $2$ axes, a square $4$.
- **Confusing a mirror image with a rotation.** A pupil tries to turn a reflected letter F back by rotating it in the plane, but this does not work: reflection reverses the orientation, rotation does not. Correct: you cannot replace a reflection by rotating the shape on the sheet.

## Povzetek

- Reflection in line $o$: to a point $A$ we assign $A'$ so that $o$ is the perpendicular bisector of line segment $AA'$.
- Line segment $AA'$ is perpendicular to the axis, and the point and its image are the same distance from the axis: $d' = d$, $\lvert AA'\rvert = 2d$. A point on the axis is its own image.
- Construction: a perpendicular through the point, then you transfer the distance to the axis to the other side. We reflect a shape vertex by vertex.
- The image is congruent to the original (lengths, angles, perimeter, area), but the orientation is reversed.
- A shape has line symmetry if reflection in some line (an axis of symmetry) maps it onto itself.
- Number of axes: line segment $2$, angle $1$, scalene triangle $0$, isosceles $1$, equilateral $3$, rectangle $2$, square $4$, circle infinitely many.

## Drugače: Z analogijo

The axis of reflection is like the net on a volleyball court, and the points are like players. Each player has a “mirror” partner on the other side of the net:

- the partner stands exactly opposite, so that a line between them would be perpendicular to the net;
- the partner is exactly as far from the net as the player;
- a player standing exactly on the line of the net would be their own partner.

If the player takes one step back, the partner must take one step back too. The distance between them increases by two steps, which is $\lvert AA'\rvert = 2d$. A symmetrical formation is one in which the arrangement of players on one side is an exact reflection of the arrangement on the other.

## Drugače: Iz vsakdanjega življenja

- **Fold:** fold a sheet of paper in half, draw half a heart and cut it out. When you unfold it, the heart is symmetrical and the fold is its axis of symmetry.
- **Mirror:** stand a mirror upright on a line across a shape. If the line is an axis of symmetry, you see the whole shape in the mirror.
- **Shop window:** from the inside you read the writing on a shop's glass in reverse. The letters are reflected in a vertical axis.
- **Ambulance:** the writing on the front is reflected so that the driver ahead reads it correctly in the rear-view mirror.
- **Lake:** the surface is the axis, and the reflection of a mountain is the same size but upside down.

Reflection never changes size. Your reflection is neither bigger nor smaller than you, only left and right are swapped.

## Preveri se

? A shop assistant folds a T-shirt so that the halves cover each other exactly. What do we call the fold?
+ the axis of symmetry of the T-shirt
- the mirror image of the T-shirt
~ The mirror image is the shape we get by reflection, not the line in which we reflect.
- the diagonal of the T-shirt
~ A diagonal joins opposite vertices. In a rectangle the halves along the diagonal do not even cover each other.
> The line along which the halves of a shape cover each other exactly when folded is an axis of symmetry.

? Order the shapes from the one with the fewest axes of symmetry to the one with the most.
1. scalene triangle
2. isosceles triangle (not equilateral)
3. rectangle (not a square)
4. equilateral triangle
5. square
> The numbers of axes in order are $0$, $1$, $2$, $3$ and $4$. A rectangle has no axes along its diagonals, a square does.

? Point $A$ is $2\,\text{cm}$ from the axis. What happens if we move it another $1\,\text{cm}$ away from the axis (along the perpendicular)?
- The image $A'$ stays where it is, $\lvert AA'\rvert$ increases by $1\,\text{cm}$.
~ The image must always be as far from the axis as the point, so it moves too.
+ $A'$ also moves away by $1\,\text{cm}$, $\lvert AA'\rvert$ increases by $2\,\text{cm}$.
- The image $A'$ moves $1\,\text{cm}$ closer to the axis.
~ The point and its image are always the same distance from the axis; when one moves away, so does the other.
> Before: $d = 2\,\text{cm}$, $\lvert AA'\rvert = 4\,\text{cm}$. After: $d = 3\,\text{cm}$, $\lvert AA'\rvert = 6\,\text{cm}$, which is $2\,\text{cm}$ more.

? A price tag hangs $4.5\,\text{cm}$ in front of a plane mirror. How many centimetres is the tag from its image in the mirror?
= 9 cm | 0.1
~ 4.5 | That is only the distance to the mirror. The image is the same distance again behind the mirror.
~ 2.25 | You halved the distance, but the image is twice as far, not half as far.
> The image is $4.5\,\text{cm}$ behind the mirror, so the distance is $2 \cdot 4.5\,\text{cm} = 9\,\text{cm}$.

? On the grid there are point $A$ and its mirror image $A'$. The axis is not drawn. How many squares from point $A$ is the axis?
:::risba skica
opis: A square grid. Point A and point A' are in the same row, A' is 6 squares to the right of A. Between them is a dashed horizontal line segment.
območje: 0; 0 .. 10; 5
mreža: da
črta: 2; 3 -> 8; 3 | črtkano
točka: 2; 3 | A | nad
točka: 8; 3 | A' | nad
:::
- $6$
~ That is the distance from $A$ to $A'$. The axis bisects it.
+ $3$
- $8$
~ You read the position of point $A'$ on the grid, not its distance from $A$.
> Between $A$ and $A'$ there are $6$ squares. The axis is the perpendicular bisector of line segment $AA'$, so it is $6 : 2 = 3$ squares from $A$.

<<RACUN
vrednost: 2*4 | 8
vrednost: 2+2 | 4
vrednost: 2*3 | 6
vrednost: 2*2 | 4
vrednost: 2*5 | 10
vrednost: 3+4+5 | 12
vrednost: 10/2 | 5
vrednost: 2*4.5 | 9
vrednost: 6/2 | 3
>>

:::simboli
A | the point we reflect | | |
B, B' | vertex $B$ and its image | | |
A' | the mirror image of point $A$ | | | we read “A prime”
X, X' | any vertex and its image | | |
T | a point on the axis of reflection | | | $\lvert TA'\rvert = \lvert TA\rvert$
d | the distance of a point from the axis | | | the distance between the point and its image is $2d$
d' | the distance of the image from the axis | d' = d | |
:::
