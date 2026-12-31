---
izvirnik: 5690e2df519c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Do a short experiment. On a sheet of paper write the words TAT and SOS in large capital letters. Hold the sheet in front of your phone's front camera (most phones mirror the selfie preview) or in front of a mirror. The word TAT stays the same, but in the word SOS both letters S are reversed. Then look at the sheet directly (without the camera) and turn it upside down, that is, rotate it by half a turn. Now the word SOS stays the same, but TAT does not.

The camera performed a **reflection**, and your hand a **rotation**. These two maps are a tool for many competition problems: how many different shapes you can put together, whether a pattern of tiles closes up without gaps, whether you can cover a grid with dominoes. Anyone who can reflect and rotate a shape in their head solves such problems quickly and without drawing all the possibilities.

## Razlaga

**1. Reflection in an axis.** We choose a line, which we call the **axis**. A point $P$ is mapped to a point $P'$ on the other side of the axis so that the line segment $PP'$ is perpendicular to the axis and is bisected by it (so the axis is the **perpendicular bisector** of the line segment $PP'$). A point on the axis stays where it is. A shape does not shrink or stretch in a reflection: the image is **congruent** to the shape. What does change is the **orientation**: if the vertices $A$, $B$, $C$ follow one another clockwise, then $A'$, $B'$, $C'$ follow one another anticlockwise.

*Preizkus:* which letters of TAT have a vertical axis? All three: T, A and T.

**2. The axis of symmetry of a shape.** A line is an **axis of symmetry** of a shape if reflection in it makes the shape coincide with itself. For competitions, remember a few well-known shapes. The last column tells you the smallest angle through which we must rotate the shape for it to coincide with itself; we describe rotation more precisely in point 3.

| shape | number of axes | smallest rotation |
|---|---|---|
| square | $4$ | $90^\circ$ |
| rectangle (not a square) | $2$ | $180^\circ$ |
| rhombus (not a square) | $2$ | $180^\circ$ |
| parallelogram (no right angles, not a rhombus) | $0$ | $180^\circ$ |
| regular $n$-gon | $n$ | $\dfrac{360^\circ}{n}$ |

A circle has infinitely many axes: every line through the centre is an axis.

:::premisli
Why is a diagonal of a rectangle that is not a square not an axis of symmetry of it? Predict before you look.
---
In a reflection in the diagonal, the two vertices on the diagonal stay in place. The longer side from such a vertex would therefore have to be mapped onto the shorter side from the same vertex. But a reflection preserves lengths, and the two sides are not equally long, so the image does not coincide with the rectangle. In a square the two sides are equal, so there the diagonal is an axis.
:::

**3. Rotation.** We choose a **centre of rotation** $O$ and an angle $\alpha$. Every point $P$ moves along a circle with centre $O$ so that $|OP'| = |OP|$ and $\angle POP' = \alpha$. The centre stays in place. In a rotation the image is congruent to the shape and **the orientation stays the same**. Rotation by $180^\circ$ is called **point symmetry**: $O$ is then the midpoint of the line segment $PP'$.

A shape has **rotational symmetry** if we can rotate it by an angle smaller than $360^\circ$ and it coincides with itself. The smallest such angle always divides $360^\circ$. If the shape coincides with itself $k$ times in one full turn, the smallest angle is $\dfrac{360^\circ}{k}$.

In the simulation below (Reflection and rotation) choose “Vertical mirror line” and look at the direction in which $A'$, $B'$, $C'$ follow one another. Then choose “Point symmetry”. Notice: in a reflection the direction of travel is reversed, but in a rotation by $180^\circ$ it stays the same.

*Preizkus:* what is the smallest angle by which you must rotate the letter S for it to look the same? By $180^\circ$.

**4. Double reflection.** We reflect a shape in the axis $p$, and then the image in the axis $q$. If the axes intersect at an angle $\beta$, the two reflections together are a **rotation by $2\beta$** about the point where the axes meet. This is because the orientation was reversed twice, so it is the original one again. This gives a rule: if a shape has two axes at an angle $\beta$, we may rotate it by $2\beta$.

:::premisli
A shape has two axes of symmetry that intersect at an angle of $45^\circ$. Which shape from the table above could it be? Use the rule about double reflection.
---
The shape may be rotated by $2 \cdot 45^\circ = 90^\circ$. An example is a square: a diagonal and a midline (the perpendicular bisector of a side) form an angle of $45^\circ$, and a square coincides with itself when rotated by $90^\circ$.
:::

**5. Tiling.** We **tile** the plane when we cover it with shapes without gaps and without overlaps. The key is at a vertex: the angles that meet at one point add up to exactly $360^\circ$. The interior angle of a regular $n$-gon is $\dfrac{(n-2) \cdot 180^\circ}{n}$. So with a single regular shape the plane can be covered only by triangles ($6 \cdot 60^\circ$), squares ($4 \cdot 90^\circ$) and hexagons ($3 \cdot 120^\circ$). A regular pentagon has an angle of $108^\circ$, which does not divide $360^\circ$.

With rotation we can prove a surprising fact: **every** triangle and **every** quadrilateral tiles the plane. We rotate the shape by $180^\circ$ about the midpoint of one side and keep repeating. With a quadrilateral all four different angles meet at each vertex, and the sum of the angles of a quadrilateral is exactly $360^\circ$.

*Preizkus:* can you place three regular pentagons around a point? No, because $3 \cdot 108^\circ = 324^\circ$ leaves a gap of $36^\circ$.

**6. Putting together and colouring.** When putting shapes together, the first condition is area: together the pieces must have the same area as the shape. But that is not enough. A powerful trick is the **chessboard colouring** of a grid: every $1 \times 2$ domino covers one black and one white square, no matter how you place it. If the numbers of black and white squares are different, no covering with dominoes exists.

*Preizkus:* how many white squares do $8$ dominoes cover? Exactly $8$.

## Rešeni primeri

### Example 1 (easier): the fan icon

The cooling icon in a phone's settings is a fan with $3$ equal blades. All the blades are curved in the same direction (like a pinwheel). What is the smallest number of degrees by which we must rotate the icon for it to look the same? How many axes of symmetry does it have?

**Podatki:** $3$ equal blades, evenly spaced around the centre, all curved in the same direction
**Iščemo:** the smallest angle of rotation $\alpha$ and the number of axes of symmetry

:::formula
$\alpha = \dfrac{360^\circ}{k}$, where $k$ is the number of positions in which the icon coincides with itself; a reflection reverses the orientation.
:::

**Rešitev:**

1. When we rotate the icon so that each blade moves to the place of the next one, it looks the same. There are $k = 3$ such positions in one turn.
2. So $\alpha = 360^\circ : 3 = 120^\circ$.
3. A reflection reverses the orientation, so the blades in the image would be curved in the opposite direction. The image does not coincide with the icon for any axis.
4. Answer: we must rotate the icon by $120^\circ$, and it has no axes of symmetry.

### Example 2: pieces in a game

A phone game uses pieces made of $4$ equal small squares that touch along whole sides. You can rotate a piece on the screen, but you cannot flip it (reflect it). How many different pieces does the game need?

**Podatki:** $4$ small squares, touching along whole sides; rotation is allowed, reflection is not allowed
**Iščemo:** the number of different pieces

:::formula
First count all the shapes, with a mirror pair counted as one shape. A shape with an axis of symmetry gives $1$ piece, a shape without an axis gives $2$: itself and its mirror image.
:::

**Rešitev:**

1. We sort the shapes by the longest row of small squares in a straight line. A row of $4$: the straight bar I. A row of $3$: the fourth square is under an end one (L) or under the middle one (T). A row of $2$: the other pair is exactly below (the square O) or shifted (S). Altogether $5$ shapes.
2. I, O and T have an axis of symmetry. Their mirror image is simply the same shape rotated, so each gives one piece.
3. L and S have no axis. The mirror image of L is the piece J, the mirror image of S is the piece Z. We cannot get them by rotating, because rotation preserves orientation.
4. Number of pieces: $3 + 2 \cdot 2 = 7$.
5. Answer: the game needs $7$ different pieces.

### Example 3 (harder): a reverse problem with tiles

A phone case has a pattern of regular shapes. At every vertex of the pattern a square, a regular hexagon and one more regular shape meet without gaps. How many vertices does this third shape have?

**Podatki:** at a vertex there are a square ($90^\circ$), a regular hexagon ($120^\circ$) and an unknown regular $n$-gon; together $360^\circ$
**Iščemo:** the number of vertices $n$

:::formula
$90^\circ + 120^\circ + x = 360^\circ$ and $x = \dfrac{(n-2) \cdot 180^\circ}{n}$
:::

**Rešitev:**

1. The angle left for the third shape: $360^\circ - 90^\circ - 120^\circ = 150^\circ$.
2. The interior angle of the $n$-gon must be $150^\circ$: $(n-2) \cdot 180 = 150 \cdot n$.
3. We expand the brackets: $180n - 360 = 150n$, so $30n = 360$ and $n = 12$.
4. We check: $\dfrac{10 \cdot 180^\circ}{12} = 150^\circ$, which agrees.
5. Answer: the third shape is a regular dodecagon. Such a pattern really exists and covers the whole plane.

### Example 4: your turn – a grid without corners

A game screen is a grid of $6 \times 6$ squares. Two opposite corner squares are locked. Can you cover the remaining squares with $1 \times 2$ dominoes without overlaps?

**Podatki:** a $6 \times 6$ grid, two opposite corner squares removed, $1 \times 2$ dominoes
**Iščemo:** whether a covering exists

:::formula
Chessboard colouring: each domino covers $1$ black and $1$ white square.
:::

**Rešitev:**

1. $36 - 2 = 34$ squares remain, which is even. The area would be enough for $17$ dominoes, so we have to look deeper.
2. We colour the grid like a chessboard: $18$ black and $18$ white squares. Opposite corner squares lie on the same diagonal, so they are the same colour, say both black.
3. Work out how many black and white squares remain, and draw your own conclusion:

:::premisli
Does a covering exist?
---
$16$ black and $18$ white squares remain. $17$ dominoes would cover $17$ black and $17$ white ones, so no covering exists.
:::

## Pogoste napake

- **“A mirror image is just a rotated shape.”** A student thinks that rotating S gives Z. But rotation preserves orientation and reflection reverses it. For a shape without an axis, the mirror image and the shape are different. Correction: check whether the shape has an axis; only then are they the same.
- **“Anything that rotates also has an axis.”** A parallelogram and the fan icon coincide with themselves when rotated, but they have no axes. Rotational symmetry does not bring an axis with it. Correction: check axes and rotation separately.
- **“The diagonals of a rectangle are always axes.”** A diagonal divides a rectangle into two congruent triangles, but this is not a reflection: the triangles coincide only after a rotation. Correction: an axis must map every vertex to a vertex.
- **“Every regular shape tiles.”** A regular pentagon has an angle of $108^\circ$, which does not divide $360^\circ$. Correction: check the sum of the angles at a vertex.
- **“The area matches, so it works.”** For the grid without two opposite corners the area is right, but there is no covering. Correction: with dominoes always try the chessboard colouring.

## Povzetek

- Reflection in an axis: the axis is the perpendicular bisector of the line segment $PP'$; the image is congruent, the orientation is reversed.
- Rotation about $O$ by $\alpha$: $|OP'| = |OP|$, the orientation stays the same. A rotation by $180^\circ$ is point symmetry.
- The smallest angle of rotation of a shape is $\dfrac{360^\circ}{k}$. A regular $n$-gon has $n$ axes and the angle $\dfrac{360^\circ}{n}$.
- Two reflections in axes at an angle $\beta$ give a rotation by $2\beta$.
- Tiling: the angles at a vertex add up to $360^\circ$. Regular shapes on their own: only the triangle, square and hexagon. Every triangle and every quadrilateral tiles.
- Putting together: area is a necessary condition; the chessboard colouring often shows that no covering exists.
- When counting pieces, a shape without an axis gives two pieces if reflection is not allowed.

## Drugače: Na sliki

Let us draw the pieces S and Z with small squares:

:::risba skica
opis: The pieces S and Z made of four small squares. In S the two upper squares are shifted to the right and the two lower ones to the left. Z is the mirror image of S in the vertical mirror (dashed line) between them.
območje: 0; -0,2 .. 9; 2,4
napis: 0,4; 1 | S | sredina | debelo
pravokotnik: 2; 1 .. 3; 2
pravokotnik: 3; 1 .. 4; 2
pravokotnik: 1; 0 .. 2; 1
pravokotnik: 2; 0 .. 3; 1
črta: 4,75; -0,1 -> 4,75; 2,3 | siva črtkano
napis: 5,1; 1 | Z | sredina | debelo
pravokotnik: 5,5; 1 .. 6,5; 2 | oranžna
pravokotnik: 6,5; 1 .. 7,5; 2 | oranžna
pravokotnik: 6,5; 0 .. 7,5; 1 | oranžna
pravokotnik: 7,5; 0 .. 8,5; 1 | oranžna
:::

Imagine a vertical mirror between them: Z is the mirror image of S. Rotate S by $90^\circ$:

:::risba skica
opis: The piece S rotated by 90°: three rows, standing upright. At the top a square on the left, in the middle two squares, at the bottom a square on the right.
območje: -0,2; -0,2 .. 2,2; 3,2
enota: 40
pravokotnik: 0; 2 .. 1; 3
pravokotnik: 0; 1 .. 1; 2
pravokotnik: 1; 1 .. 2; 2
pravokotnik: 1; 0 .. 2; 1
:::

The top square is on the left and the bottom one on the right, whether you rotate S to the left or to the right. After a rotation by $180^\circ$ it is also S again. Rotation cannot change this “direction of the step”.

Imagine a vertex of the pattern from Example 3 as a cake cut into three pieces: the square takes $90^\circ$, the hexagon $120^\circ$, the dodecagon $150^\circ$. Together they make the whole cake, $360^\circ$.

## Drugače: Bolj natančno

Why are two reflections a rotation? Let the axes $p$ and $q$ intersect at $O$ at an angle $\beta$. We measure directions around $O$ anticlockwise from the line $p$, so the axis $q$ is at $\beta$. Let the point $P$ lie in the direction $\varphi$. Reflection in $p$ sends it to the direction $-\varphi$. Reflection in $q$ sends the direction $\psi$ to the direction $2\beta - \psi$, so $-\varphi$ goes to $2\beta + \varphi$. The point has rotated by $2\beta$, whatever $\varphi$ is, and its distance from $O$ has not changed. This is a rotation about $O$ by $2\beta$.

If the axes are parallel, a distance $d$ apart, the two reflections give a **translation** by $2d$. In a tiling the pattern is also repeated by translations.

Why there are only three regular tiling shapes: at least three shapes must meet at a vertex, because every interior angle is smaller than $180^\circ$. So the angle must be at most $120^\circ$, which holds only for $n \le 6$. Of $n = 3, 4, 5, 6$, every angle divides $360^\circ$ except $108^\circ$.

Chessboard colouring is an example of an **invariant**: the quantity “black squares minus white squares under the dominoes” is always $0$, so no placement can fix it.

## Preveri se

? Which line describes a rectangle that is not a square?
- $4$ axes, smallest rotation $90^\circ$
~ This is true for a square. A rectangle with two different sides does not coincide with itself when rotated by $90^\circ$.
- $2$ axes (the diagonals), smallest rotation $180^\circ$
~ A diagonal is not an axis of a rectangle: it would have to map the longer side onto the shorter one, but these are not equally long.
+ $2$ axes (the perpendicular bisectors of the sides), smallest rotation $180^\circ$
- $0$ axes, smallest rotation $180^\circ$
~ This describes a parallelogram without right angles. A rectangle, however, has two axes.
> The axes of a rectangle are the perpendicular bisectors of its sides. It coincides with itself only when rotated by $180^\circ$.

? Roughly how many regular pentagons ($108^\circ$) would fit around one point, and what does this mean?
- Exactly $4$, so they tile.
~ $4 \cdot 108^\circ = 432^\circ$, which is more than $360^\circ$: the fourth one would overlap.
+ A little more than $3$, so they do not tile the plane.
- Exactly $3$, so they tile.
~ $3 \cdot 108^\circ = 324^\circ$, which leaves a gap of $36^\circ$.
> $360^\circ : 108^\circ \approx 3.3$. The number is not whole, so there is either a gap or an overlap.

? Why can you not turn the piece S into the piece Z by rotation in the game?
- Because S has rotational symmetry of $180^\circ$.
~ Rotational symmetry only says that S coincides with itself. It says nothing about whether it becomes Z.
- Because S and Z are different sizes.
~ Both have $4$ small squares and are congruent. They differ only in orientation.
+ Because Z is the mirror image of S, S has no axis, and rotation does not change orientation.
> Rotation preserves orientation, reflection reverses it. Because S has no axis, its mirror image is not a rotated S.

? A shape has exactly $6$ axes of symmetry, which intersect at one point at equal angles. What is its smallest angle of rotation?
- $30^\circ$
~ $30^\circ$ is the angle between neighbouring axes. Two reflections give a rotation by twice the angle.
+ $60^\circ$
- $0^\circ$, because axes have nothing to do with rotation.
~ Two reflections together are a rotation, so axes also mean rotational symmetry.
> Neighbouring axes form an angle of $180^\circ : 6 = 30^\circ$. A double reflection is a rotation by $2 \cdot 30^\circ = 60^\circ$, as in a regular hexagon.

? We remove the middle square from a $5 \times 5$ grid. Can we cover the rest with $1 \times 2$ dominoes?
- No, because the grid has $25$ squares, which is odd.
~ The middle square has been removed, so $24$ squares remain, which is even.
- No, because there are more black squares than white ones.
~ The corner squares are black and so is the middle one. $12$ black and $12$ white squares remain, so the colouring does not rule it out.
+ Yes, for example we cover the outer ring of $16$ squares and the inner ring of $8$ squares with dominoes going round.
> $25 - 1 = 24$ squares, $12$ black and $12$ white. A covering exists: each ring has an even number of squares, so dominoes cover it one after another.

:::simboli
\alpha | smallest angle of rotation | \alpha = \dfrac{360^\circ}{k} | ° | after a rotation by α the shape coincides with itself
k | number of positions in which the shape coincides with itself | | – | in one full turn
x | interior angle of a regular n-gon | x = \dfrac{(n-2) \cdot 180^\circ}{n} | ° | in the example: the angle of the third shape at a vertex
n | number of vertices of a regular n-gon | | | n ≥ 3
:::
