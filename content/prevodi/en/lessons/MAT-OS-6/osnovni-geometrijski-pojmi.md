---
izvirnik: 0cbd94f22d01
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Your classmate Luka is drawing a plan of his kitchen at home. He draws the edge of the worktop and the edge of the shelf above it as two lines that do not meet anywhere on the sheet. He says proudly: “The edge of the worktop is a line. The edges do not intersect, so they are parallel.”

Is he right? Both claims sound sensible, but the first one is wrong and the second one is a hasty conclusion. The edge of the worktop has a beginning and an end, but a line has neither. Two lines that do not meet on the sheet may meet outside it. To agree on this without arguing, we need words with a precise meaning: **point**, **line**, **ray**, **line segment**, **parallel lines** and **perpendicular lines**.

## Razlaga

**1. Point.** A point is a basic concept: it has no size, only a **position**. We label points with capital letters: $A$, $B$, $C$. Everything we draw here lies in a **plane**, a flat surface that in our minds extends without limit in all directions. A sheet of paper or the school board is a part of it.

**2. Line.** A line is straight and has no beginning and no end: in our minds it continues without limit in both directions. We label it with a small letter ($p$, $q$, $r$) or with the names of two points on it: line $AB$.

Try it: draw a point $A$ and use a ruler to draw straight lines through it. You can draw as many as you like. Add a point $B$ and try to draw two different straight lines through both points. It cannot be done: they all coincide. Two rules always hold:

- through two different points there is **exactly one** line,
- through one point there are **infinitely many**.

**3. A point and a line.** A point can lie on a line or not. We write $A \in p$ (“$A$ lies on $p$”) and $D \notin p$ (“$D$ does not lie on $p$”).

**4. Ray.** A point $O$ divides a line into two **rays**: each one starts at $O$ but has no end. Ray $AB$ starts at $A$ and passes through $B$ and beyond. So the order of the letters matters: ray $AB$ and ray $BA$ are different, because they start at different points. Two rays with the same starting point that together make up a line are **opposite** rays.

**5. Line segment.** A line segment is the part of a line between two points, which we call its **endpoints**. It has a beginning and an end, so it has a **length**, which we measure with a ruler. The line segment between $A$ and $B$ is called line segment $AB$, and its length is written $|AB|$. Line segment $AB$ and line segment $BA$ are the same line segment, so $|AB| = |BA|$.

When measuring, line up the endpoint $A$ with the $0$ mark on the ruler and read the mark at $B$. We write the length with its unit: $|AB| = 4.5\,\text{cm}$.

The picture shows all three concepts through the same points $A$ and $B$. An arrow means that the line continues there without end.

:::risba skica
opis: A line, a ray and a line segment, drawn one below the other through the same points A and B. Line p has arrows at both ends, ray AB only beyond point B, and line segment AB is between A and B without arrows.
območje: 0; 0,2 .. 10; 3,6
napis: 0,1; 2,8 | line p | desno
napis: 0,1; 1,7 | ray AB | desno
napis: 0,1; 0,6 | line segment AB | desno
črta: 5,9; 2,8 -> 3; 2,8 | puščica
črta: 5,9; 2,8 -> 9,8; 2,8 | puščica
črta: 4,2; 1,7 -> 9,8; 1,7 | puščica
črta: 4,2; 0,6 -> 7,6; 0,6
točka: 4,2; 2,8 | A | nad
točka: 7,6; 2,8 | B | nad
točka: 4,2; 1,7 | A | nad
točka: 7,6; 1,7 | B | nad
točka: 4,2; 0,6 | A | nad
točka: 7,6; 0,6 | B | nad
:::

| concept | beginning | end | measurable |
|---|---|---|---|
| line | no | no | no |
| ray | yes | no | no |
| line segment | yes | yes | yes |

Two rules hold for line segments:

- If a point $C$ lies on line segment $AB$ (between $A$ and $B$), then $|AB| = |AC| + |CB|$.
- The **midpoint** of line segment $AB$ is the point $M$ on the line segment that is the same distance from both endpoints: $|AM| = |MB| = \dfrac{|AB|}{2}$. It divides the line segment into two equal halves.

How many line segments do points on a line determine? Two points determine one line segment. Three points $A$, $B$, $C$ determine three: $AB$, $BC$ and $AC$. The third point added two new line segments, as many as there were points already.

:::premisli
You add a fourth point $D$ to the line. How many line segments do four points determine? Predict it from the pattern, then count.
---
Six. Point $D$ joins up with the three earlier points, so we add three to the three line segments: $3 + 3 = 6$. They are $AB$, $AC$, $AD$, $BC$, $BD$ and $CD$.
:::

**6. Two lines in a plane.** Two different lines have at most one point in common.

:::premisli
Why can two different lines not intersect at two points?
---
Through two different points there is exactly one line. If the lines had two points in common, both would pass through the same two points and would be one and the same line.
:::

So exactly one of these is true:

- they have **exactly one point in common**: the lines **intersect**, and the common point is called the **point of intersection**,
- they have no point in common: the lines are **parallel**.

**7. Parallel lines.** Lines $p$ and $q$ are parallel if they lie in the same plane and have no point in common, however far we extend them. We write $p \parallel q$. Parallel lines are the same distance apart everywhere. The following hold:

- through a point $T$ that does not lie on line $p$ there is **exactly one** line parallel to $p$,
- if $a \parallel b$ and $b \parallel c$ (lines $a$ and $c$ are different), then also $a \parallel c$.

We draw the parallel through $T$ with a set square and a ruler (see “Step by step”).

**8. Perpendicular lines.** Two lines are **perpendicular** if they intersect and form a **right angle** at the point of intersection, like the one at the corner of a sheet of paper or a set square (we will meet angles in the next topic). We write $p \perp q$.

- Through a given point there is **exactly one** perpendicular to a given line (the point is on the line or outside it).
- If two lines are parallel and a third is perpendicular to one of them, it is perpendicular to the other as well: from $a \parallel b$ and $c \perp a$ it follows that $c \perp b$.

We draw the perpendicular through a point $T$ with a set square: we place one of the sides next to the right angle on $p$ and slide the set square along $p$ until the other side next to the right angle passes through $T$.

**9. Distances.** The distance between two points is the length of the line segment between them. The **distance of a point from a line** is the length of the perpendicular line segment from the point to the line, which is the shortest path to it. The **distance between parallel lines**: choose any point on one of them and measure its distance from the other. As parallel lines are the same distance apart everywhere, you always get the same number.

## Rešeni primeri

### Example 1 (easier)

Points $A$, $B$ and $C$ lie on line $p$ in this order (point $B$ is between $A$ and $C$). Point $D$ does not lie on line $p$. a) Use symbols to write which points lie on $p$ and which one does not. b) List all the line segments determined by points $A$, $B$ and $C$. c) Name the rays starting at $B$ that pass through $A$ and through $C$. Are they the same?

**Podatki:** points $A$, $B$, $C$ lie on line $p$ in this order, $B$ is between $A$ and $C$, point $D$ does not lie on $p$
**Iščemo:** the positions of the points in symbols, the names of all the line segments, the names of the rays starting at $B$

:::formula
$X \in p$ (the point lies on the line), $X \notin p$ (it does not). Line segment $XY$ has endpoints $X$ and $Y$. Ray $XY$ starts at $X$ and passes through $Y$.
:::

**Rešitev:**

1. a) $A \in p$, $B \in p$, $C \in p$ and $D \notin p$.
2. b) Each pair of points determines one line segment: line segment $AB$, line segment $BC$ and line segment $AC$. There are three altogether.
3. c) The ray starting at $B$ through $A$ is ray $BA$, and the one through $C$ is ray $BC$. They are not the same: they start at the same point but run in opposite directions (opposite rays).
4. Answer: three line segments ($AB$, $BC$, $AC$); rays $BA$ and $BC$ are not the same.

### Example 2 (medium)

Mum is rolling out a strip of pastry on the worktop to decorate a pie. Its edge $AB$ is $15\,\text{cm}$ long. She makes the first cut at point $C$ on the edge, so that $|AC|$ equals $\dfrac{2}{5}$ of the length $|AB|$. She makes the second cut at the midpoint $M$ of line segment $CB$. Work out $|AC|$, $|CB|$, $|CM|$ and $|AM|$.

**Podatki:** $|AB| = 15\,\text{cm}$, $C$ lies on line segment $AB$, $|AC| = \dfrac{2}{5}$ of $|AB|$, $M$ is the midpoint of line segment $CB$
**Iščemo:** $|AC|$, $|CB|$, $|CM|$ and $|AM|$

:::formula
Part of a whole: $\dfrac{2}{5}$ of $|AB|$ is $(|AB| : 5) \cdot 2$. If $C$ lies on line segment $AB$: $|AB| = |AC| + |CB|$. Midpoint $M$ of line segment $CB$: $|CM| = \dfrac{|CB|}{2}$.
:::

**Rešitev:**

1. One fifth of line segment $AB$ is $15 : 5 = 3\,\text{cm}$, so $|AC| = 2 \cdot 3\,\text{cm} = 6\,\text{cm}$.
2. Point $C$ lies on line segment $AB$, so $|CB| = |AB| - |AC| = 15\,\text{cm} - 6\,\text{cm} = 9\,\text{cm}$.
3. Point $M$ bisects line segment $CB$: $|CM| = 9\,\text{cm} : 2 = 4.5\,\text{cm}$.
4. Point $M$ lies on line segment $CB$, so $|AM| = |AC| + |CM| = 6\,\text{cm} + 4.5\,\text{cm} = 10.5\,\text{cm}$.
5. Let us check: $|AB| - |MB| = 15\,\text{cm} - 4.5\,\text{cm} = 10.5\,\text{cm}$. It agrees.
6. Answer: $|AC| = 6\,\text{cm}$, $|CB| = 9\,\text{cm}$, $|CM| = 4.5\,\text{cm}$, $|AM| = 10.5\,\text{cm}$.

### Example 3 (harder)

On the wall behind the cooker, the joints between the tiles are straight. We describe them with lines. Lines $a$, $b$, $c$ and $d$ are in the same plane. We know that $a \parallel b$, $c \perp a$ and $d \parallel c$. The distance between the parallel lines $a$ and $b$ is $4\,\text{cm}$. Point $T$ lies on line $a$. a) How are $c$ and $b$ related? b) How are $d$ and $a$ related, and how are $d$ and $b$ related? c) What is the distance of point $T$ from line $b$?

**Podatki:** all the lines lie in the same plane, $a \parallel b$, $c \perp a$, $d \parallel c$, the distance between $a$ and $b$ is $4\,\text{cm}$, $T \in a$
**Iščemo:** how lines $c$ and $b$ are related, how lines $d$ and $a$ and lines $d$ and $b$ are related, the distance of point $T$ from $b$

:::formula
If $a \parallel b$ and $c \perp a$, then $c \perp b$. If $d \parallel c$ and $c \perp a$, then $d \perp a$. The distance between parallel lines is the same everywhere.
:::

**Rešitev:**

1. a) Line $c$ is perpendicular to $a$, so it crosses it at a right angle. As $b$ is parallel to $a$, $c$ also crosses $b$ at a right angle, so $c \perp b$.
2. b) Line $d$ is parallel to $c$, so it has the same direction. As $c$ crosses $a$ and $b$ at a right angle, $d$ crosses them in the same way: $d \perp a$ and $d \perp b$.
3. c) Point $T$ lies on $a$, and the distance between parallel lines is the same everywhere, so the distance of $T$ from $b$ is $4\,\text{cm}$.
4. Answer: $c \perp b$, $d \perp a$, $d \perp b$, and the distance of $T$ from $b$ is $4\,\text{cm}$.

### Example 4: your turn

A rolling pin is $42\,\text{cm}$ long. At each end it has a handle $8\,\text{cm}$ long. We draw the rolling pin as line segment $AB$ and the handles as line segments $AC$ and $DB$. How long is the middle part $CD$, the part that does the rolling? How far from the end $A$ is the middle of this part?

**Podatki:** $|AB| = 42\,\text{cm}$, $|AC| = 8\,\text{cm}$, $|DB| = 8\,\text{cm}$, points $A$, $C$, $D$, $B$ are on the line segment in this order
**Iščemo:** $|CD|$ and $|AM|$, where $M$ is the midpoint of line segment $CD$

:::formula
$|AB| = |AC| + |CD| + |DB|$ and $|CM| = \dfrac{|CD|}{2}$
:::

**Rešitev:**

1. We subtract both handles from the whole rolling pin: $|CD| = 42\,\text{cm} - 8\,\text{cm} - 8\,\text{cm} = 26\,\text{cm}$.
2. Point $M$ bisects line segment $CD$. Work out $|CM|$, then $|AM| = |AC| + |CM|$.

:::premisli
What are $|CM|$ and $|AM|$? What do you notice when you compare $|AM|$ with half the rolling pin?
---
$|CM| = 26\,\text{cm} : 2 = 13\,\text{cm}$ and $|AM| = 8\,\text{cm} + 13\,\text{cm} = 21\,\text{cm}$. This is exactly $42\,\text{cm} : 2$: because the handles are equal, the middle of the rolling pin is also the middle of the middle part.
:::

## Pogoste napake

- **“The edge of the worktop is a line.”** Reason: the edge is straight and so is a line. But the edge has two endpoints and a line has none. Correct: anything with two endpoints is a line segment. On paper we can only draw a piece of a line, with two arrows or extending beyond the marked points.
- **Rays $AB$ and $BA$ are the same.** Reason: both contain points $A$ and $B$. Correct: a ray starts at the first letter. Ray $AB$ goes from $A$ through $B$, while ray $BA$ goes from $B$ through $A$.
- **“They do not intersect, so they are parallel.”** Reason: the lines may not meet on the sheet, but they do meet outside it. Correct: measure the distance between the lines at two different places. If it is the same everywhere, they are parallel, otherwise they are not.
- **“Perpendicular lines are horizontal and vertical.”** Reason: that is how we see them in our exercise books. Correct: you recognise perpendicular lines by the right angle, not by their position on the sheet. Check with the corner of a set square; both lines can be slanted.
- **Measuring a line segment incorrectly.** Reason: the end of the ruler is not always the $0$ mark, as there is often an empty margin before it. Correct: place the endpoint $A$ on the $0$ mark and read the length at $B$. If you start at $1$, subtract: $7.5 - 1 = 6.5$.

## Povzetek

- A point has only a position. A line is straight and unlimited in both directions; through two different points there is exactly one. Notation: $A \in p$ (the point lies on the line), $D \notin p$ (it does not).
- Ray $AB$ starts at $A$ and passes through $B$; rays $AB$ and $BA$ are different.
- Line segment $AB$ is the part of a line between its endpoints, and its length is $|AB| = |BA|$. If $C$ lies on line segment $AB$, then $|AB| = |AC| + |CB|$.
- The midpoint $M$ of line segment $AB$: $|AM| = |MB| = \dfrac{|AB|}{2}$.
- Two different lines either intersect at one point or are parallel ($p \parallel q$, no common point).
- Perpendicular lines ($p \perp q$) intersect at a right angle. If $a \parallel b$ and $c \perp a$, then $c \perp b$.
- Through a point outside a line there is exactly one parallel and exactly one perpendicular. The distance of a point from a line is the length of the perpendicular line segment.

## Drugače: Korak za korakom s številkami

**Procedure A: the lengths of two parts of a line segment.** Point $T$ lies on line segment $AB$ with $|AB| = 24\,\text{cm}$. Line segment $TB$ is $6\,\text{cm}$ longer than line segment $AT$. How long are they?

1. We label the unknown length: $|AT| = x$.
2. Then $|TB| = x + 6$ (in centimetres).
3. As $T$ lies on line segment $AB$, we have $|AT| + |TB| = |AB|$, so $x + x + 6 = 24$.
4. Twice $x$ is $2 \cdot x$, so $2 \cdot x + 6 = 24$. By reasoning: $2 \cdot x = 24 - 6 = 18$ and $x = 18 : 2 = 9$.
5. $|AT| = 9\,\text{cm}$ and $|TB| = 9 + 6 = 15\,\text{cm}$.
6. Let us check: $9 + 15 = 24$ and $15 - 9 = 6$. Correct.

**Procedure B: a parallel through a point.** Point $T$ is $3\,\text{cm}$ from line $p$.

1. Place the set square with one side on $p$.
2. Put a ruler against another side of the set square and hold it still.
3. Slide the set square along the ruler until the side that was on $p$ passes through $T$. Draw the line $q$ along it.
4. Check: the distance between $p$ and $q$ must be $3\,\text{cm}$ at two different places. If you get $3\,\text{cm}$ and $3.4\,\text{cm}$, the lines are not parallel.

## Drugače: Kot zgodba

Four friends live in the kitchen. **Point** is a crumb on the worktop: all that matters is where it lies. **Line segment** is the edge of a chopping board: it has two ends, so anyone can measure that it is $40\,\text{cm}$ long. **Ray** is the beam of the phone torch you use to look for a spoon under the cupboard. It starts at the phone and goes straight on. **Line**, though, stops nowhere: it runs across the worktop, through the wall and onwards in both directions. We only ever see a piece of it.

One day a drawer gets stuck. The repairman looks at the runners it slides on. “They are not parallel,” he says, “they are $2\,\text{mm}$ further apart at the front than at the back.” Once he adjusts them so that they are the same distance apart everywhere, the drawer slides smoothly again. Then he uses the corner of a set square to check whether the side and the bottom of the cabinet are perpendicular.

## Preveri se

? Which statement is true?
- Through one point there is exactly one line.
~ Through one point you can draw as many lines as you like. Exactly one passes only through two different points.
+ Through two different points there is exactly one line.
- Ray $AB$ and ray $BA$ are the same ray.
~ A ray starts at its first letter: $AB$ at point $A$, $BA$ at point $B$. They run in opposite directions.
- Two lines that do not intersect on the sheet are parallel.
~ On the sheet you see only part of the lines, and they may intersect outside it. They are parallel if they are the same distance apart everywhere.
> Through two different points there is exactly one line, line $AB$. Through one point there are infinitely many.

? There are five points on a line, as the picture shows. How many different line segments do they determine?
:::risba skica
opis: A line with arrows at both ends. On it there are five points from left to right: A, B, C, D and E.
območje: 0; 0 .. 10; 1,6
črta: 5; 0,6 -> 0,2; 0,6 | puščica
črta: 5; 0,6 -> 9,8; 0,6 | puščica
točka: 1,2; 0,6 | A | nad
točka: 3,1; 0,6 | B | nad
točka: 5; 0,6 | C | nad
točka: 6,9; 0,6 | D | nad
točka: 8,8; 0,6 | E | nad
:::
= 10
~ 4 | You counted only the line segments between neighbouring points ($AB$, $BC$, $CD$, $DE$). Line segments such as $AC$ and $AE$ count too.
~ 5 | You counted the points, not the line segments. Each pair of points determines one line segment.
~ 20 | You counted line segments $AB$ and $BA$ as two. They are the same line segment.
> Four line segments go from $A$, three more new ones from $B$, two from $C$ and one from $D$: $4 + 3 + 2 + 1 = 10$.

? Miha is measuring the edge of a chopping board. He places the endpoint $A$ on the $1\,\text{cm}$ mark, and the endpoint $B$ is at the $7.5\,\text{cm}$ mark. He writes $|AB| = 7.5\,\text{cm}$. Where is the mistake?
+ He did not start at $0$. The correct answer is $7.5\,\text{cm} - 1\,\text{cm} = 6.5\,\text{cm}$.
- There is no mistake: the length is the mark at the endpoint $B$.
~ That is true only if $A$ is on the $0$ mark. Miha started at $1$, so he added a centimetre that the board does not have.
- He should have added another $1\,\text{cm}$, giving $8.5\,\text{cm}$.
~ There is no board between the $0$ and $1$ marks. This centimetre must be subtracted, not added.
- The edge cannot be measured, because it is a line.
~ The edge of the board has two endpoints, so it is a line segment and has a length.
> The ruler measures from the $0$ mark. If you start at $1\,\text{cm}$, you subtract this centimetre: $|AB| = 6.5\,\text{cm}$.

? Through the same points $A$ and $B$ you draw line $AB$, ray $AB$ and line segment $AB$. Which comparison is correct?
- A ray is shorter than a line, so we can measure it.
~ A ray has a beginning but no end. It is unlimited, so we cannot measure it.
+ Only the line segment has two endpoints, so it is the only one with a length.
- The line is the longest, because it has two endpoints.
~ A line has no endpoints. It is the line segment that has two endpoints.
- Ray $AB$ and line segment $AB$ are the same, because both start at $A$.
~ The line segment ends at $B$, while the ray continues beyond $B$ without end.
> A line has no endpoints, a ray has one (its beginning), a line segment has two. That is why we can measure only the line segment.

? On the kitchen wall, the edge of a shelf $p$ is perpendicular to the vertical edge of a cupboard $o$. The edge of another shelf $q$ is parallel to $p$. All the edges lie in the same plane. How is edge $q$ related to edge $o$?
+ $q \perp o$
- $q \parallel o$
~ You mixed up the two relationships. Line $q$ has the direction of line $p$, which crosses $o$ at a right angle.
- $q$ and $o$ intersect, but not at a right angle.
~ Parallel lines have the same direction, so $o$ crosses $q$ at the same angle as $p$, that is, at a right angle.
- We cannot tell.
~ We can: a line that is perpendicular to one of two parallel lines is perpendicular to the other as well.
> From $p \parallel q$ and $o \perp p$ it follows that $o \perp q$. That is why the shelves are parallel to each other and all perpendicular to the edge of the cupboard.

<<RACUN
vrednost: 15/5*2 | 6
vrednost: 15-6 | 9
vrednost: 9/2 | 4.5
vrednost: 6+4.5 | 10.5
vrednost: 15-4.5 | 10.5
vrednost: 42-8-8 | 26
vrednost: 26/2 | 13
vrednost: 8+13 | 21
vrednost: 42/2 | 21
resi: x+x+6=24 | x | 9
vrednost: 3+3 | 6
vrednost: 4+3+2+1 | 10
vrednost: 7.5-1 | 6.5
>>

:::simboli
X, Y | points | | | $XY$ is a line segment or a ray with endpoint $X$
p | line | | | $X \in p$: point $X$ lies on line $p$
A, B | endpoints of line segment $AB$ | | | we write the length with vertical bars: $|AB|$
C | point on line segment $AB$ | | | $|AB| = |AC| + |CB|$
D | another point | | | in Example 1 it does not lie on $p$ ($D \notin p$); in the rolling pin example it is the end of the middle part
M | midpoint of a line segment | | | the same distance from both endpoints
a, b, c, d | lines in the same plane | | | $\parallel$ parallel, $\perp$ perpendicular
:::
