---
izvirnik: 2ba249fd5fd0
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

How would you draw a boundary around a mole on the skin that is the same distance from its centre everywhere, for example $1\,\text{cm}$? A dermatologist has to know this before she cuts out a suspicious mole. In another clinic an optician shines a light into an eye and measures the pupil: across the middle it measures $4\,\text{mm}$.

At first sight the two have nothing in common: the first is a line on the skin, the second a black opening in the eye. But both hide the same idea. There is one single central point, and the edge is equally far from it everywhere. For the mole we know the distance from the centre to the edge, for the pupil the distance across the middle. How are these two lengths connected?

The answer is given by four terms: **centre, radius, diameter and chord**. With them you will draw with compasses, and later calculate the circumference and the area of a circle.

## Razlaga

**1. The picture.** All four terms are in the drawing at once. We will explain them one by one.

:::risba skica
opis: A circle with centre S. The vertical line segment AB passes through S from the top to the bottom of the circle: this is a diameter. The line segment SC goes from S horizontally to the right to the circle: this is a radius. The line segment DE connects two points on the left side of the circle and does not pass through S: this is a chord. The point T lies at the top right, outside the circle.
območje: 0; 0 .. 10; 6
krog: 5; 3 | 2,5 | modra
črta: 5; 5,5 -> 5; 0,5 | oranžna
črta: 5; 3 -> 7,5; 3 | zelena
črta: 2,83; 4,25 -> 3,75; 0,83 | rdeča
točka: 5; 3 | S | levo
točka: 5; 5,5 | A | desno
točka: 5; 0,5 | B | desno
točka: 7,5; 3 | C | desno
točka: 2,83; 4,25 | D | levo
točka: 3,75; 0,83 | E | levo
točka: 9; 4,6 | T | levo
:::

| In the picture | Name | Symbol |
|---|---|---|
| dot in the middle | centre | $S$ |
| line around $S$ | circle | $k$ |
| line from $S$ to $C$ | radius | $r$ |
| line from $D$ to $E$ | chord | $DE$ |
| line $A$–$S$–$B$ | diameter | $d$ |

**2. Circle and disc.** The round (blue) line around $S$ is a **circle**: all its points are the same distance from the point $S$, exactly the chosen distance. The point $S$ is the **centre**. The circle is only a line, an edge. If we add all the points inside it, we get a **disc**, which is a surface. A round plaster is a disc, and its edge is a circle.

**3. Radius.** A **radius** is a line segment from the centre to a point on the circle, in the picture $SC$. Its length is also called the radius and is denoted by $r$. All the radii of the same circle are equally long, like the spokes of a wheel.

**4. Chord and diameter.** A **chord** is a line segment that connects two points on the circle, in the picture $DE$. A **diameter** is a chord that passes through the centre, in the picture $AB$. Its length is denoted by $d$.

Two points on a circle, for example $D$ and $E$, divide the circle into two parts. We call them **arcs**.

In the simulation below (“Disc, circle and line”) choose “Line and circle” and drag the line so that it cuts the circle. Then move it slowly towards the centre. Observe how the chord gets longer and when it becomes a diameter.

:::premisli
Compare the straight path from $D$ to $E$ with the detour from $D$ to $S$ and on to $E$. Which chord is the longest possible, and why can none be longer?
---
The longest is the diameter. The path from $D$ to $E$ through the centre has the length $r + r$. The straight line segment $DE$ is the shortest path between the two points, so it is not longer than $r + r$. It is equally long only if it passes through $S$, that is, if it is a diameter.
:::

**5. From the picture to the relationship.** In the picture the diameter $AB$ is made up of two radii, $SA$ and $SB$. So the diameter is twice as long as the radius:

$$d = 2r$$

$$r = \frac{d}{2}$$

For a pupil with diameter $4\,\text{mm}$ the radius is therefore $2\,\text{mm}$.

**6. Drawing with compasses.** Use a ruler to set the distance between the needle and the pencil to the radius. Put the needle in the centre and turn the pencil around it. The needle and the opening must not move, otherwise the points are not equally far from the centre.

:::premisli
You want to draw a pupil with diameter $4\,\text{mm}$ enlarged, with diameter $4\,\text{cm}$. What do you get if you open the compasses to $4\,\text{cm}$?
---
A circle with radius $4\,\text{cm}$, that is, with diameter $8\,\text{cm}$: twice as large as it should be. Compasses measure the radius, so you open them to $4\,\text{cm} : 2 = 2\,\text{cm}$.
:::

**7. The position of a point.** We compare a point $T$ with a circle by comparing the distance $|ST|$ (the length of the line segment $ST$) with the radius:

| Distance | Position of the point $T$ |
|---|---|
| $\lvert ST\rvert < r$ | in the disc, inside the circle |
| $\lvert ST\rvert = r$ | on the circle |
| $\lvert ST\rvert > r$ | outside the disc |

In the picture $T$ is further from $S$ than $C$ is, so it lies outside the disc.

**8. Notation.** A circle with centre $S$ and radius $r$ is written $k(S, r)$. For example, $k(S, 3\,\text{cm})$ is the circle with centre $S$ and radius $3\,\text{cm}$.

## Rešeni primeri

### Example 1 (easier)

A round ECG electrode that a nurse sticks onto the chest has a radius of $2.4\,\text{cm}$. What is its diameter?

**Podatki:** $r = 2.4\,\text{cm}$
**Iščemo:** the diameter $d$

:::formula
$d = 2r$
:::

**Rešitev:**

1. The diameter is made up of two radii: $d = 2 \cdot 2.4\,\text{cm} = 4.8\,\text{cm}$.
2. Check: $4.8\,\text{cm} : 2 = 2.4\,\text{cm}$, which really is the radius.
3. Answer: the diameter of the electrode is $4.8\,\text{cm}$.

### Example 2 (medium)

A round Petri dish in a hospital laboratory has a diameter of $9\,\text{cm}$. What is its radius in millimetres? How long is the longest straight stroke that a laboratory technician can draw across the bottom from edge to edge?

**Podatki:** $d = 9\,\text{cm}$, $1\,\text{cm} = 10\,\text{mm}$
**Iščemo:** the radius $r$ in $\text{mm}$ and the length of the longest chord

:::formula
$r = \dfrac{d}{2}$; the longest chord is the diameter
:::

**Rešitev:**

1. We convert the units: $9\,\text{cm} = 90\,\text{mm}$ (we multiply by $10$).
2. The radius is half of the diameter: $r = \dfrac{90\,\text{mm}}{2} = 45\,\text{mm}$.
3. A stroke from edge to edge is a chord. The longest chord is the diameter, so $90\,\text{mm}$.
4. Check: $2 \cdot 45\,\text{mm} = 90\,\text{mm}$.
5. Answer: the radius of the Petri dish is $45\,\text{mm}$, and the longest stroke measures $90\,\text{mm}$.

### Example 3 (harder): your turn

Around a mole with centre $S$ a dermatologist draws a circle with diameter $2\,\text{cm}$; she will cut out everything in the disc. Freckle $A$ is $0.6\,\text{cm}$ from $S$, freckle $B$ is $1\,\text{cm}$ away and freckle $C$ is $1.3\,\text{cm}$ away. Where does each freckle lie? Can she make a straight cut from edge to edge that is $2.2\,\text{cm}$ long?

**Podatki:** $d = 2\,\text{cm}$; $|SA| = 0.6\,\text{cm}$; $|SB| = 1\,\text{cm}$; $|SC| = 1.3\,\text{cm}$; cut from edge to edge $2.2\,\text{cm}$
**Iščemo:** the positions of the freckles $A$, $B$, $C$ and whether such a cut exists

:::formula
$r = \dfrac{d}{2}$; compare $\lvert ST\rvert$ with $r$; no chord is longer than $d$
:::

**Rešitev:**

1. Radius: $r = \dfrac{2\,\text{cm}}{2} = 1\,\text{cm}$. We compare the distances with the radius, because it measures from the centre to the edge.
2. Freckle $A$: $0.6\,\text{cm} < 1\,\text{cm}$, so it lies in the disc and will be cut out.
3. Freckle $B$: $1\,\text{cm} = 1\,\text{cm}$, so it lies on the circle, exactly on the line of the cut.
4. Decide about freckle $C$ and about the cut yourself, then check:

:::premisli
Where does freckle $C$ lie? Is there a cut from edge to edge that is $2.2\,\text{cm}$ long?
---
$1.3\,\text{cm} > 1\,\text{cm}$, so $C$ is outside the disc and stays. A cut from edge to edge is a chord. The longest chord is the diameter, $2\,\text{cm}$. Since $2.2\,\text{cm} > 2\,\text{cm}$, there is no such cut.
:::

## Pogoste napake

- **Mixing up a disc and a circle.** Reason: in everyday language both words mean “something round”. Correct: a circle is only the line (the edge), a disc is the edge together with the inside. A point inside the disc is not on the circle.
- **Swapping the radius and the diameter.** Reason: both line segments belong to the circle. For a diameter of $4\,\text{mm}$ someone writes the radius $8\,\text{mm}$. Correct: $d = 2r$, the diameter is longer. You get the radius from the diameter by dividing by $2$, and the diameter from the radius by multiplying by $2$. Always set compasses to the radius.
- **“Every chord is a diameter.”** Reason: both are line segments between points on the circle. Correct: a diameter is only a chord through the centre. Every other chord is shorter than the diameter.
- **“A radius is a line segment from edge to edge.”** Reason: your eye stays on the edge and you overlook the centre. Correct: a radius always starts at the centre. A line segment from edge to edge is a chord.
- **“A larger radius, the diameter grows only a little.”** Reason: someone adds to the diameter what they added to the radius. Correct: the diameter is always twice the radius. If you double the radius, the diameter doubles too; if you increase the radius by $1\,\text{cm}$, the diameter increases by $2\,\text{cm}$.

## Povzetek

- A **circle** $k(S, r)$ is the line made of all the points that are at the distance $r$ from the centre $S$. A **disc** is a circle together with its inside.
- A **radius** is a line segment from the centre to a point on the circle; all radii are equally long.
- A **chord** is a line segment between two points on the circle, a **diameter** is a chord through the centre.
- $d = 2r$ and $r = \dfrac{d}{2}$. The diameter is the longest chord.
- Position of the point $T$: $\lvert ST\rvert < r$ in the disc, $\lvert ST\rvert = r$ on the circle, $\lvert ST\rvert > r$ outside the disc.
- We set the compasses to the radius, with the needle at the centre.

## Drugače: Z analogijo

A disc is like the pasture of a goat tied to a peg.

- The **peg** is the centre $S$.
- The **taut rope** is the radius: wherever the goat goes, the rope is equally long.
- Where the goat walks with the rope taut, it leaves a track in the grass: this is the **circle**.
- All the grass that it can graze is the **disc**.
- Two goats with equally long ropes on the same peg stand on opposite sides. They are two rope lengths apart: this is the **diameter**, $d = 2r$.
- A straight path between two points on the edge of the pasture is a **chord**. The longest one is the one that goes over the peg, that is, through the centre.

The analogy has a limit: a rope sags, but a radius is always straight and exactly the same length.

## Drugače: Iz vsakdanjega življenja

- **A wheel.** The axle is the centre, each spoke is a radius, the edge of the tyre is a circle. The wheel turns smoothly because the edge is equally far from the axle everywhere.
- **A pizza.** A cut through the centre is a diameter, a cut that misses the centre is a chord. A cut through the centre divides the pizza into two equal halves and is the longest.
- **A router with a range of $15\,\text{m}$.** A phone at a distance of $12\,\text{m}$ is within the disc of the range, at $15\,\text{m}$ it is on the edge, at $20\,\text{m}$ outside. This is the position of a point relative to a circle.
- **The pupil of the eye.** In the dark the pupil widens, in bright light it narrows. The diameter changes, but the shape remains a disc with its centre in the middle.

## Preveri se

? The picture shows a circle with centre $S$. Which line segment is a chord that is not a diameter?
:::risba skica
opis: A circle with centre S. The line segment SF goes from S up to the right to the circle. The line segment AB goes vertically through S from the top to the bottom of the circle. The line segment DE connects two points on the left side of the circle and does not pass through S.
območje: 0; 0 .. 10; 6
krog: 5; 3 | 2,5 | modra
črta: 5; 3 -> 7,17; 4,25
črta: 5; 5,5 -> 5; 0,5
črta: 2,83; 4,25 -> 3,75; 0,83
točka: 5; 3 | S | levo
točka: 7,17; 4,25 | F | desno
točka: 5; 5,5 | A | desno
točka: 5; 0,5 | B | desno
točka: 2,83; 4,25 | D | levo
točka: 3,75; 0,83 | E | levo
:::
- $SF$
~ $SF$ has one endpoint at the centre, so it is a radius. A chord has both endpoints on the circle.
- $AB$
~ $AB$ is a chord, but it passes through the centre, so it is a diameter.
+ $DE$
> $DE$ connects two points on the circle and does not pass through $S$: it is a chord that is not a diameter.

? After a vaccination the redness on the skin is round. The doctor measures that its edge is $2.5\,\text{cm}$ from the centre. What is the diameter of the redness?
= 5 cm
~ 1.25 | You halved the radius. The diameter is twice as long as the radius, so you multiply by $2$.
~ 2.5 | This is the radius, the distance from the centre to the edge. The diameter goes across the whole redness.
> The distance from the centre to the edge is the radius: $d = 2r = 2 \cdot 2.5\,\text{cm} = 5\,\text{cm}$.

? You want to draw a circle with diameter $6\,\text{cm}$. Put the steps in order.
1. Calculate the radius: $6\,\text{cm} : 2 = 3\,\text{cm}$.
2. Use a ruler to open the compasses to $3\,\text{cm}$.
3. Put the needle of the compasses in the centre $S$.
4. Turn the pencil around the needle without moving the needle.
> Compasses measure the radius, so you calculate the radius first. Then you set the opening, put the needle in the centre and turn.

? What happens to the diameter of a circle if you double its radius?
- It stays the same.
~ The diameter is made up of two radii, so it changes together with the radius.
- It increases only by as much as the radius has increased.
~ Both radii that make up the diameter increase, so the diameter grows by twice as much.
+ It doubles.
- It becomes four times larger.
~ The diameter is $2r$: if you double $r$, $2r$ doubles, it does not become four times larger.
> $d = 2r$. If the new radius is $2r$, the new diameter is $2 \cdot 2r = 4r$, which is twice as much as the previous $2r$.

? The longest straight line that you can draw across a round plaster measures $7\,\text{cm}$. How many centimetres is the edge of the plaster from its centre?
= 3.5 cm
~ 7 | $7\,\text{cm}$ is the longest chord, that is, the diameter. The distance from the centre to the edge is the radius, half of the diameter.
~ 14 | You doubled the diameter. You get the radius by dividing by $2$.
> The longest chord is the diameter, $d = 7\,\text{cm}$. The distance of the edge from the centre is the radius: $r = \dfrac{7\,\text{cm}}{2} = 3.5\,\text{cm}$.

<<RACUN
vrednost: 2*2.4 | 4.8
vrednost: 90/2 | 45
vrednost: 2*45 | 90
vrednost: 2/2 | 1
vrednost: 4/2 | 2
vrednost: 2*4 | 8
vrednost: 2*2.5 | 5
vrednost: 6/2 | 3
vrednost: 7/2 | 3.5
enote: 9*cm | 90*mm
>>

:::simboli
S | centre of the circle | | | all the points of the circle are equally far from $S$
r | radius | r = \frac{d}{2} | | distance from the centre to the circle
d | diameter | d = 2r | | the longest chord
k | circle | | | notation $k(S, r)$
T | point that we compare with the circle | | | $\lvert ST\rvert < r$: in the disc; $= r$: on the circle; $> r$: outside
:::
