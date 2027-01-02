---
izvirnik: 9b9283986f51
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

*(Higher Level) The Matura tests oblique solids and solids of revolution only at the Higher Level.*

On Sunday you make $16$ pancakes with diameter $20\,\mathrm{cm}$, each $0.5\,\mathrm{cm}$ thick. The stack is $8\,\mathrm{cm}$ high. Your younger brother pushes it with his elbow so that it leans, and says: “Now it's slanted, so there is less of it.” Is he right? He has not eaten a single pancake.

One more question from the kitchen: a potter shapes a bowl on a wheel that spins, which is why the bowl is round. An ice cream cone also has a shape that comes from rotating a figure. What solid do you get when you rotate a figure, and how much ice cream does it hold? We answer both questions with formulas you already know.

## Razlaga

**1. A leaning stack.** Pancakes are thin cylinders. In an upright stack there are $16$ of them, each with the same area. In a leaning stack there are again $16$, each with the same area, only shifted. If you shift them in a zigzag, again nothing changes.

| Stack | Area | Height |
|---|---|---|
| upright | $100\pi\,\mathrm{cm^2}$ | $8\,\mathrm{cm}$ |
| leaning | $100\pi\,\mathrm{cm^2}$ | $8\,\mathrm{cm}$ |
| zigzag | $100\pi\,\mathrm{cm^2}$ | $8\,\mathrm{cm}$ |

All three rows are the same, so the amount of batter is the same too. Your brother is wrong.

:::premisli
Would there be more batter if the stack leaned so much that its side edge (along the side of the stack from the plate to the top) was $10\,\mathrm{cm}$ long instead of $8\,\mathrm{cm}$? Why?
---
No. A longer edge only means a stronger lean. There are still $16$ pancakes, each with the same area, and the height of the stack (the distance from the plate to the top) stays $8\,\mathrm{cm}$.
:::

**2. Cavalieri's principle.** Let us turn the pancakes into a rule. Two solids lie between two parallel planes. If **every** parallel plane between them cuts the solids in figures with **equal area**, the solids have **equal volume**. This is called Cavalieri's principle.

A solid is **oblique** when its lateral edges (in a cylinder the generators, the line segments on the curved surface between the two bases) are not perpendicular to the base. We compare an oblique prism with a right prism with the same base and the same height; its cross-sections are congruent to the base. So the same formula holds for an oblique prism and an oblique cylinder as for right ones:

$$V = O\,v$$

$O$ is the area of the base (in the lesson on surface area we wrote it as $S$), and $v$ is the **height**: the distance between the planes of the bases. We also compare an oblique pyramid with a right one with the same base and height: at the same height both cross-sections are the base reduced in the same ratio, so they have equal area. So for an oblique pyramid and an oblique cone, whose apex does not lie above the centre of the base, $V = \frac{O\,v}{3}$.

**3. The height is not the lateral edge.** In the picture both prisms have the same base and the same height $v$. In the oblique one the lateral edge $s$ is longer than $v$.

:::risba skica
opis: On the left a rectangle, the axial section of a right prism; its vertical side is the height v. On the right a parallelogram with an equal base and equal height, the axial section of an oblique prism. Its slanted side is the lateral edge s, and the height v is a dashed vertical line segment with a right angle at the base.
območje: 0; -0,6 .. 9,6; 5
enota: 32
pravokotnik: 0,5; 0,5 .. 3,5; 4,5 | modra
napis: 3,5; 2,5 | v | desno
lik: 4,5; 0,5 -> 7,5; 0,5 -> 9; 4,5 -> 6; 4,5 | oranžna zaprto
črta: 6; 4,5 -> 6; 0,5 | siva črtkano
pravikot: 6; 0,5 | 7; 0,5 | 6; 1,5
napis: 6; 2,5 | v | desno
napis: 8,25; 2,5 | s | desno
napis: 2; -0,2 | right | sredina
napis: 6,75; -0,2 | oblique | sredina
:::

If the lateral edge makes an angle $\alpha$ with the base, this is the angle between a line and a plane. We get the height from a right-angled triangle:

$$v = s\sin\alpha$$

The surface area changes when the solid is tilted. The lateral faces of an oblique prism are parallelograms, so we calculate the lateral surface area as the sum of their areas. We do not calculate the surface area of an oblique cylinder at this level.

**4. Solids of revolution.** We rotate a figure about a line, which we call the **axis of rotation**. The solid that is formed is a **solid of revolution**. Let us try a few figures and watch what each side does:

| Figure and axis | Solid of revolution |
|---|---|
| rectangle about a side | cylinder |
| right-angled triangle about a shorter side | cone |
| right-angled triangle about the hypotenuse | double cone |
| semicircle about the diameter | sphere |

The same is true in all cases. Points on the axis stay where they are. Every other point traces a circle with its centre on the axis. A side parallel to the axis traces the curved surface of a cylinder. A side that touches the axis at one point and is slanted traces the curved surface of a cone. A side that is perpendicular to the axis and touches it traces a disc.

This gives a rule for calculating: a length on the axis is a **height**, the distance of a vertex from the axis is a **radius**. We split the solid of revolution into cylinders and cones and add (or subtract) their volumes. The **axial section** (the section by a plane through the axis) is the figure together with its mirror image in the axis.

:::premisli
You rotate a right-angled triangle whose shorter sides are $3\,\mathrm{cm}$ and $4\,\mathrm{cm}$ once about the shortest side and once about the other of these two sides. Which cone has the greater volume? Predict, then check.
---
About the shortest side. Axis $3$, radius $4$: $V = \frac{\pi \cdot 16 \cdot 3}{3} = 16\pi$. Axis $4$, radius $3$: $V = \frac{\pi \cdot 9 \cdot 4}{3} = 12\pi$. The radius is squared in the formula, the height is not, so the larger radius wins.
:::

In the simulation below (“Cylinder, cone and sphere”) choose a cylinder with r = 2 and v = 4, then a cone with the same r and v. Compare the volumes (approximately $50.3$ and $16.8$): the cone has exactly one third of the volume of a cylinder with the same base and height.

## Rešeni primeri

### Example 1 (easier): a leaning stack of pancakes

A stack of $16$ pancakes with diameter $20\,\mathrm{cm}$ and thickness $0.5\,\mathrm{cm}$ leans so that its side edge is $10\,\mathrm{cm}$ long. How much batter is in the stack, and at what angle is the edge inclined to the plate?

**Podatki:** $n = 16$, $2r = 20\,\mathrm{cm}$, thickness $0.5\,\mathrm{cm}$, $s = 10\,\mathrm{cm}$
**Iščemo:** the volume $V$ and the angle $\alpha$

:::formula
$V = O\,v = \pi r^2 v$, $\sin\alpha = \dfrac{v}{s}$
:::

**Rešitev:**

1. Height of the stack: $v = 16 \cdot 0.5 = 8\,\mathrm{cm}$. The lean does not change it.
2. Radius: $r = 10\,\mathrm{cm}$, so $O = 100\pi\,\mathrm{cm^2}$.
3. $V = 100\pi \cdot 8 = 800\pi \approx 2513\,\mathrm{cm^3}$, the same as for an upright stack (Cavalieri's principle).
4. $\sin\alpha = \dfrac{8}{10} = 0.8$, so $\alpha \approx 53.13^\circ$.
5. Answer: there is approximately $2513\,\mathrm{cm^3}$ of batter in the stack; the edge is inclined to the plate at approximately $53.1^\circ$.

### Example 2: an ice cream cone

An ice cream cone is formed by rotating a right-angled triangle whose shorter sides are $3\,\mathrm{cm}$ and $12\,\mathrm{cm}$ about the longer of these two sides. How much ice cream fits into the cone up to the rim, and how much wafer is needed for its curved surface?

**Podatki:** perpendicular sides $3\,\mathrm{cm}$ and $12\,\mathrm{cm}$, the axis is the side of length $12\,\mathrm{cm}$
**Iščemo:** the volume $V$ and the curved surface area $P_{lat}$

:::formula
$V = \dfrac{\pi r^2 v}{3}$, $s = \sqrt{r^2 + v^2}$, $P_{lat} = \pi r s$
:::

**Rešitev:**

1. The side on the axis is the height, the other perpendicular side is the radius: $v = 12\,\mathrm{cm}$, $r = 3\,\mathrm{cm}$. The hypotenuse traces the curved surface, so it is the slant height of the cone $s$.
2. $V = \dfrac{\pi \cdot 9 \cdot 12}{3} = 36\pi \approx 113.1\,\mathrm{cm^3}$.
3. $s = \sqrt{9 + 144} = \sqrt{153} \approx 12.37\,\mathrm{cm}$.
4. $P_{lat} = \pi \cdot 3 \cdot 12.37 \approx 116.6\,\mathrm{cm^2}$.
5. Answer: approximately $113\,\mathrm{cm^3}$ of ice cream fits into the cone, and the wafer surface measures approximately $116.6\,\mathrm{cm^2}$.

### Example 3 (harder): a chocolate mould

A mould has the shape of the solid formed by rotating a right-angled triangle whose shorter sides are $6\,\mathrm{cm}$ and $8\,\mathrm{cm}$ about the hypotenuse. How much chocolate fits into it, and what is the surface area of the chocolate product?

**Podatki:** $a = 6\,\mathrm{cm}$, $b = 8\,\mathrm{cm}$, the axis is the hypotenuse
**Iščemo:** the volume $V$ and the surface area $P$

:::formula
$c = \sqrt{a^2 + b^2}$, $r = \dfrac{a\,b}{c}$, $V = \dfrac{\pi r^2 c}{3}$, $P = \pi r (a + b)$
:::

**Rešitev:**

1. A double cone is formed: two cones with a common base. The radius is the distance of the right-angled vertex from the axis, that is, the altitude to the hypotenuse.

:::risba skica
opis: The axial section of a double cone. The axis is a horizontal dashed line. Above it is a right-angled triangle with shorter sides 6 and 8 and hypotenuse 10 on the axis, below it its mirror image, dashed. From the right-angled vertex to the axis there is a vertical line segment, the radius r = 4.8.
območje: 0; 0 .. 6; 6
enota: 50
črta: 0; 3 -> 6; 3 | siva črtkano
lik: 0,5; 3 -> 5,5; 3 -> 2,3; 5,4 | modra zaprto
lik: 0,5; 3 -> 5,5; 3 -> 2,3; 0,6 | modra črtkano zaprto
črta: 2,3; 5,4 -> 2,3; 3 | oranžna debelo
pravikot: 2,3; 5,4 | 0,5; 3 | 5,5; 3
napis: 1,3; 4,3 | 6 | levo
napis: 4; 4,3 | 8 | desno
napis: 2,3; 4,1 | r | desno
:::

2. Hypotenuse: $c = \sqrt{36 + 64} = 10\,\mathrm{cm}$.
3. We write the area of the triangle in two ways, $\frac{a\,b}{2} = \frac{c\,r}{2}$, so $r = \dfrac{6 \cdot 8}{10} = 4.8\,\mathrm{cm}$.
4. We add the volumes of the cones and take out $\frac{\pi r^2}{3}$ as a common factor; the heights of the two cones together make $c$, so $V = \dfrac{\pi \cdot 4.8^2 \cdot 10}{3} = 76.8\pi \approx 241.3\,\mathrm{cm^3}$.
5. The surface consists only of the two curved surfaces (the common base is inside). The slant heights of the cones are the two shorter sides: $P = \pi \cdot 4.8 \cdot 14 = 67.2\pi \approx 211.1\,\mathrm{cm^2}$.
6. Answer: approximately $241\,\mathrm{cm^3}$ of chocolate fits into the mould, and the surface area of the product is approximately $211\,\mathrm{cm^2}$.

### Example 4: your turn

A right-angled trapezium has parallel sides $6\,\mathrm{cm}$ and $3\,\mathrm{cm}$ and a leg $4\,\mathrm{cm}$ that is perpendicular to them. We rotate it about the longer parallel side. What is the volume of the cake mould that is formed?

**Podatki:** parallel sides $6\,\mathrm{cm}$ and $3\,\mathrm{cm}$, perpendicular leg $4\,\mathrm{cm}$, the axis is the longer parallel side
**Iščemo:** the volume $V$

:::formula
$V = V_{cyl} + V_{cone} = \pi r^2 v_1 + \dfrac{\pi r^2 v_2}{3}$
:::

**Rešitev:**

1. All the vertices that are not on the axis are $4\,\mathrm{cm}$ away from it, so $r = 4\,\mathrm{cm}$.
2. The shorter parallel side is parallel to the axis and traces the curved surface of a cylinder with height $v_1 = 3\,\mathrm{cm}$: $V_{cyl} = \pi \cdot 16 \cdot 3 = 48\pi\,\mathrm{cm^3}$.
3. The slanted leg traces the curved surface of a cone with height $v_2 = 6 - 3 = 3\,\mathrm{cm}$. Calculate the volume of the cone and add the two volumes.

:::premisli
What is the volume of the mould?
---
$V_{cone} = \frac{\pi \cdot 16 \cdot 3}{3} = 16\pi\,\mathrm{cm^3}$, so $V = 48\pi + 16\pi = 64\pi \approx 201.1\,\mathrm{cm^3}$.
:::

## Pogoste napake

- **Lateral edge instead of height.** For an oblique cylinder with an edge $s = 10\,\mathrm{cm}$ at an angle of $30^\circ$ someone calculates with $v = 10\,\mathrm{cm}$ and gets twice too much. The height is the distance between the bases: $v = s\sin\alpha$.
- **“Equal volume, so equal surface area.”** Cavalieri's principle speaks only about volume. The lateral faces of an oblique prism are parallelograms, which can be larger than the rectangles of a right prism.
- **Every triangle gives a cone.** A triangle rotated about its hypotenuse gives a double cone. Its radius is not one of the shorter sides but the altitude to the hypotenuse, $r = \frac{a\,b}{c}$.
- **Radius and height swapped.** What lies on the axis is the height; what is perpendicular to the axis is the radius. The rectangle $2 \times 4$ rotated about the side $4$ has the radius $2$, not $4$.
- **Inner faces in the surface area.** The common base of a double cone and the join between a cylinder and a cone are not on the surface, so you do not add them.

## Povzetek

- **Oblique solid:** the lateral edges (generators) are not perpendicular to the base.
- **Cavalieri's principle:** two solids with equal cross-sectional areas at every height have equal volume.

**Oblique prism and cylinder:**

$$V = O\,v$$

**Oblique pyramid and cone:**

$$V = \frac{O\,v}{3}$$

- The **height** is the distance between the planes of the bases, not the lateral edge: $v = s\sin\alpha$.
- A **solid of revolution** is formed by rotating a figure about an axis.

- A side parallel to the axis gives the **curved surface of a cylinder**.
- A slanted side that touches the axis gives the **curved surface of a cone**.
- A side that is perpendicular to the axis and touches it gives a **disc**.

**Solids of revolution:**

- Rectangle about a side: cylinder.
- Right-angled triangle about a shorter side: cone.
- Right-angled triangle about the hypotenuse: double cone with $r = \frac{a\,b}{c}$.
- Right-angled trapezium about the longer parallel side: cylinder and cone.

- You put together the volume and surface area of a solid of revolution from the formulas for a cylinder and a cone; do not count inner faces.

## Ponovitev

**Formule**
- prism and cylinder: $V = O\,v$ (learn by heart)
- pyramid and cone: $V = \dfrac{O\,v}{3}$ (learn by heart)
- height of an oblique solid: $v = s\sin\alpha$ ($s$ lateral edge, $\alpha$ its angle with the base) (learn by heart)
- curved surface of a cone: $P_{lat} = \pi r s$, $s = \sqrt{r^2 + v^2}$ (learn by heart)
- double cone (triangle about the hypotenuse $c$): $r = \dfrac{a\,b}{c}$ (learn by heart)

**Postopek**
1. Sketch the figure and the axis and determine which parts are formed (cylinder, cone, double cone).
2. What lies on the axis is the height; what is perpendicular to the axis is the radius.
3. Calculate the volume of each part and add or subtract them.
4. For the surface area add only the outer faces.
5. For an oblique solid calculate the height $v = s\sin\alpha$ and substitute it into $V$.

**Pazi na**
- The lateral edge is not the height: $v = s\sin\alpha$.
- Do not swap the radius and the height: the height lies on the axis, the radius is perpendicular to it.
- Do not add inner faces (the common base of a double cone) to the surface area.

## Za maturo

### Question 1 (Higher Level): shorter structured question, 6 marks, Paper 1 (no calculator)

The base of an oblique prism is an equilateral triangle with side $4\,\mathrm{cm}$. The lateral edges are $6\,\mathrm{cm}$ long and make an angle of $60^\circ$ with the plane of the base.

a) Calculate the height of the prism. (2 marks)
b) Calculate the volume of the prism. (2 marks)
c) A right prism has the same base and lateral edges of the same length as the given oblique prism. Calculate the ratio of the volumes of the oblique and the right prism. (2 marks)

**Rešitev:**

1. a) The lateral edge, its orthogonal projection onto the base and the height form a right-angled triangle; the height is opposite the angle $\alpha = 60^\circ$.
2. a) $v = s\sin\alpha = 6 \cdot \dfrac{\sqrt{3}}{2} = 3\sqrt{3}\,\mathrm{cm}$.
3. b) Base: $O = \dfrac{\sqrt{3}}{4} \cdot 4^2 = 4\sqrt{3}\,\mathrm{cm^2}$.
4. b) By Cavalieri's principle $V = O\,v = 4\sqrt{3} \cdot 3\sqrt{3} = 36\,\mathrm{cm^3}$.
5. c) The height of the right prism equals its lateral edge, $6\,\mathrm{cm}$, so $V' = 4\sqrt{3} \cdot 6 = 24\sqrt{3}\,\mathrm{cm^3}$.
6. c) $\dfrac{V}{V'} = \dfrac{36}{24\sqrt{3}} = \dfrac{3}{2\sqrt{3}} = \dfrac{\sqrt{3}}{2}$. The ratio equals $\sin 60^\circ$, because the prisms differ only in height.
7. Answer: a) $v = 3\sqrt{3}\,\mathrm{cm}$; b) $V = 36\,\mathrm{cm^3}$; c) $V : V' = \sqrt{3} : 2$.

**Točkovanje:** a) 1 mark for the relation $v = s\sin\alpha$ (right-angled triangle), 1 mark for $v = 3\sqrt{3}\,\mathrm{cm}$; b) 1 mark for $O = 4\sqrt{3}\,\mathrm{cm^2}$, 1 mark for $V = 36\,\mathrm{cm^3}$; c) 1 mark for $V' = 24\sqrt{3}\,\mathrm{cm^3}$, 1 mark for the ratio $\sqrt{3} : 2$.

### Question 2 (Higher Level): structured question, 10 marks, Paper 2 (calculator allowed)

The triangle $ABC$ has sides $AB = 10\,\mathrm{cm}$ and $AC = 7\,\mathrm{cm}$ and the angle $\angle BAC = 40^\circ$. Do not round intermediate results.

a) Calculate the length of the side $BC$. Round to two decimal places. (2 marks)
b) We rotate the triangle about the line $AB$. Describe the solid of revolution that is formed, justify that the foot of the altitude from $C$ lies on the side $AB$, and calculate the radius of the solid of revolution to two decimal places. (3 marks)
c) Calculate the volume and the surface area of this solid of revolution. Round to one decimal place. (3 marks)
d) We also rotate the triangle about the line through $C$ that is parallel to $AB$. Describe the solid of revolution that is formed and show that its volume is twice that of the solid of revolution from part b). (2 marks)

**Rešitev:**

1. a) Cosine rule: $BC^2 = 7^2 + 10^2 - 2 \cdot 7 \cdot 10 \cos 40^\circ \approx 41.754$, so $BC \approx 6.4617\,\mathrm{cm} \approx 6.46\,\mathrm{cm}$.
2. b) The longest side is $AB$, so the largest angle is at $C$. The angles at $A$ and $B$ are acute, so the foot $D$ of the altitude from $C$ lies between $A$ and $B$.
3. b) The points $A$ and $B$ lie on the axis, and the point $C$ traces a circle with radius $r = CD$. The side $CA$ traces the curved surface of a cone with apex $A$, the side $CB$ that of a cone with apex $B$. A double cone with a common base is formed.
4. b) Radius: $r = AC\sin 40^\circ = 7\sin 40^\circ \approx 4.4995\,\mathrm{cm} \approx 4.50\,\mathrm{cm}$.
5. c) The heights of the cones are $AD$ and $DB$, together $AB$. So $V = \dfrac{\pi r^2 \cdot AD}{3} + \dfrac{\pi r^2 \cdot DB}{3} = \dfrac{\pi r^2 \cdot AB}{3} \approx 212.01\,\mathrm{cm^3} \approx 212.0\,\mathrm{cm^3}$.
6. c) The surface consists only of the two curved surfaces, and the slant heights of the cones are $AC$ and $BC$: $P = \pi r\,(AC + BC) \approx \pi \cdot 4.4995 \cdot 13.4617 \approx 190.29\,\mathrm{cm^2} \approx 190.3\,\mathrm{cm^2}$.
7. d) The point $C$ lies on the axis, while $A$ and $B$ are at distance $r$ from it. The side $AB$ is parallel to the axis and traces the curved surface of a cylinder with radius $r$ and height $AB$. The sides $CA$ and $CB$ pass through a point of the axis and trace the curved surfaces of two cones with their apex at $C$, which are cut out of the cylinder. The heights of the cones are the lengths of the projections of $CA$ and $CB$ onto the axis, that is, $AD$ and $DB$.
8. d) $V' = \pi r^2 \cdot AB - \dfrac{\pi r^2 (AD + DB)}{3} = \pi r^2 \cdot AB - \dfrac{\pi r^2 \cdot AB}{3} = 2 \cdot \dfrac{\pi r^2 \cdot AB}{3} = 2V \approx 424.0\,\mathrm{cm^3}$.
9. Answer: a) $BC \approx 6.46\,\mathrm{cm}$; b) a double cone with radius $r \approx 4.50\,\mathrm{cm}$; c) $V \approx 212.0\,\mathrm{cm^3}$ and $P \approx 190.3\,\mathrm{cm^2}$; d) a cylinder with two cones cut out of it, $V' = 2V \approx 424.0\,\mathrm{cm^3}$.

**Točkovanje:** a) 1 mark for the cosine rule, 1 mark for $BC \approx 6.46\,\mathrm{cm}$; b) 1 mark for describing the double cone, 1 mark for justifying that the angles at $A$ and $B$ are acute, 1 mark for $r \approx 4.50\,\mathrm{cm}$; c) 1 mark for $V = \frac{\pi r^2 \cdot AB}{3}$, 1 mark for $V \approx 212.0\,\mathrm{cm^3}$ ($212.1\,\mathrm{cm^3}$, obtained with the rounded radius, is also accepted), 1 mark for $P \approx 190.3\,\mathrm{cm^2}$; d) 1 mark for the description (a cylinder without two cones), 1 mark for calculating $V' = 2V$.

### Oral question 1

:::premisli
(Higher Level) What does Cavalieri's principle say, and how does the volume of an oblique prism follow from it?
---
If two solids lie between two parallel planes and every parallel plane between them cuts them in figures with equal area, the solids have equal volume. We compare an oblique prism with a right prism with the same base and the same height. The cross-sections of both prisms parallel to the base are congruent to the base, so they have equal area. The oblique prism therefore has the same volume as the right one, $V = O\,v$, where $v$ is the distance between the planes of the bases.
:::

### Oral question 2

:::premisli
(Higher Level) We rotate a right-angled triangle first about one of its shorter sides and then about its hypotenuse. Describe the solids of revolution that are formed and explain how we get their radii.
---
Rotation about a shorter side gives a cone: the side on the axis is the height, the other perpendicular side is the radius, and the hypotenuse traces the curved surface. Rotation about the hypotenuse gives a double cone, that is, two cones with a common base. Their radius is the distance of the right-angled vertex from the hypotenuse, that is, the altitude to the hypotenuse. From the two ways of writing the area of the triangle, $\frac{a\,b}{2} = \frac{c\,r}{2}$, we get $r = \frac{a\,b}{c}$.
:::

### Oral question 3

:::premisli
(Higher Level) Do a right prism and an oblique prism with the same base and the same height also have the same surface area? Justify.
---
No, only the volume is the same, because Cavalieri's principle speaks only about cross-sections and volume. The bases of the two prisms are congruent; the lateral faces differ. In the right prism the lateral face above the base edge $e$ is a rectangle with area $e\,v$, and in the oblique prism it is a parallelogram with area $e\,h$, where $h$ is its height onto the edge $e$. The height $h$ is the distance between parallel edges that lie in the planes of the two bases, so $h \ge v$; equality holds only if the lateral face is perpendicular to the base. In an oblique prism not all the lateral faces can be perpendicular to the base, because otherwise the lateral edge, as the intersection of two adjacent lateral faces, would be perpendicular to it. So the oblique prism has a greater surface area.
:::

## Drugače: Korak za korakom s številkami

We rotate the same right-angled trapezium as in Example 4 (parallel sides $6\,\mathrm{cm}$ and $3\,\mathrm{cm}$, perpendicular leg $4\,\mathrm{cm}$) about the **shorter** parallel side.

1. The axis is the line containing the shorter parallel side. The longer parallel side is $4\,\mathrm{cm}$ from the axis and traces the curved surface of a cylinder with radius $4\,\mathrm{cm}$ and height $6\,\mathrm{cm}$.
2. The perpendicular leg traces a disc, a base of the cylinder.
3. The slanted leg goes from the end of the shorter parallel side (on the axis) to the end of the longer one. It traces the curved surface of a cone that is cut out of the cylinder: radius $4\,\mathrm{cm}$, height $6 - 3 = 3\,\mathrm{cm}$.
4. $V = \pi \cdot 16 \cdot 6 - \dfrac{\pi \cdot 16 \cdot 3}{3} = 96\pi - 16\pi = 80\pi \approx 251.3\,\mathrm{cm^3}$.

The same figure, a different axis, a different solid: about the longer parallel side $64\pi\,\mathrm{cm^3}$, about the shorter one $80\pi\,\mathrm{cm^3}$.

## Drugače: Kot zgodba

Bonaventura Cavalieri, a 17th-century pupil of Galileo, imagined solids as stacks of infinitely thin sheets. Let us say that he walked into our kitchen.

On the table are two stacks of pancakes, each with $16$ equal pancakes. One stands upright, the other has been pushed by your brother. “Which one is bigger?” asks your brother. Cavalieri takes a knife and cuts both stacks horizontally at the same height. Every cut is a disc with the same area. “If every two corresponding sheets are equal, the stacks are equal too,” he says.

Then he takes a piece of dough in the shape of a right-angled triangle, fixes it to a stick along its shortest side and spins it. A cone grows out of the triangle. When he fixes the dough along the hypotenuse, a spinning top grows, a double cone. “The same piece of dough,” he says, “but the stick decides what you will bake.”

## Preveri se

? We rotate the right-angled trapezium in the picture about the dashed line that contains the shorter parallel side. Which solid is formed?
:::risba skica
opis: A right-angled trapezium with the longer parallel side 6 cm at the bottom, the shorter parallel side 3 cm at the top and the perpendicular leg 4 cm on the left. The right-hand leg is slanted. The dashed axis runs horizontally through the shorter parallel side at the top.
območje: 0; 0 .. 7,5; 5,5
enota: 40
lik: 0,5; 0,5 -> 6,5; 0,5 -> 3,5; 4,5 -> 0,5; 4,5 | modra zaprto
črta: 0; 4,5 -> 7,5; 4,5 | siva črtkano
pravikot: 0,5; 0,5 | 6,5; 0,5 | 0,5; 4,5
napis: 3,5; 0,5 | 6 cm | pod
napis: 2; 4,5 | 3 cm | nad
napis: 0,5; 2,5 | 4 cm | levo
:::
- A cylinder with a cone attached to it.
~ This solid is formed by rotation about the longer parallel side. Here the axis is along the shorter one, so the cone is missing.
- A cone.
~ A cone comes from a right-angled triangle rotated about a shorter side. The trapezium has a side parallel to the axis, which traces the curved surface of a cylinder.
+ A cylinder with a cone cut out of it.
> The longer parallel side is parallel to the axis and traces the curved surface of a cylinder ($r = 4\,\mathrm{cm}$, $v = 6\,\mathrm{cm}$). The slanted leg touches the axis at the end point of the shorter parallel side and traces the curved surface of a cone that is cut out of the cylinder.

? Why do a right prism and an oblique prism with the same base and the same height have the same volume?
- Because their lateral edges are equally long.
~ The lateral edges are not equal: for the same height the edge of the oblique prism is longer, $s = \frac{v}{\sin\alpha}$.
+ Because every plane parallel to the base cuts them in figures with equal area.
- Because they have the same surface area.
~ The surface areas differ: the lateral faces of an oblique prism are parallelograms. In any case, equal surface area does not mean equal volume.
> Cavalieri's principle: equal cross-sections at every height mean equal volume, $V = O\,v$.

? (no calculator) A stack of round biscuits with radius $5\,\mathrm{cm}$ is leaning: the edge of the stack is $10\,\mathrm{cm}$ long and makes an angle of $30^\circ$ with the plate. Estimate the volume of the stack (take $\pi \approx 3$).
= 390 cm³ | 20
~ 750 | You took the edge $10\,\mathrm{cm}$ as the height. The height is $v = 10 \sin 30^\circ = 5\,\mathrm{cm}$.
~ 785 | You took the edge $10\,\mathrm{cm}$ as the height. The height is $v = 10 \sin 30^\circ = 5\,\mathrm{cm}$.
~ 650 | You used cosine. The height is opposite the angle $30^\circ$, so $v = s\sin\alpha$.
~ 680 | You used cosine. The height is opposite the angle $30^\circ$, so $v = s\sin\alpha$.
> $v = 10 \cdot \frac{1}{2} = 5\,\mathrm{cm}$, $V \approx 3 \cdot 25 \cdot 5 = 375\,\mathrm{cm^3}$ (exactly $125\pi \approx 393\,\mathrm{cm^3}$).

? (no calculator) We rotate a right-angled triangle about a shorter side of length $8\,\mathrm{cm}$. The cone that is formed has a volume of $96\pi\,\mathrm{cm^3}$. How long is the other perpendicular side?
= 6 cm | 0
~ 3.46 | You forgot the $\frac{1}{3}$ in the formula for the volume of a cone.
~ 36 | That is $r^2$. At the end you still have to take the square root.
> The other perpendicular side is the radius: $\frac{\pi r^2 \cdot 8}{3} = 96\pi$, so $r^2 = 36$ and $r = 6\,\mathrm{cm}$.

? We rotate a right-angled triangle whose shorter sides are $6\,\mathrm{cm}$ and $8\,\mathrm{cm}$ about each of its three sides. Order the solids of revolution by volume from the smallest to the largest.
1. about the hypotenuse
2. about the side $8\,\mathrm{cm}$
3. about the side $6\,\mathrm{cm}$
> About the hypotenuse $76.8\pi$ (radius only $4.8$), about the side $8$: $\frac{\pi \cdot 36 \cdot 8}{3} = 96\pi$, about the side $6$: $\frac{\pi \cdot 64 \cdot 6}{3} = 128\pi$. The shortest axis gives the most, because the radius is squared.

<<RACUN
vrednost: 16*0.5 | 8
vrednost: pi*10^2*8 | 800*pi
vrednost: asin(8/10)*180/pi | 53.13
vrednost: pi*4^2*3/3 | 16*pi
vrednost: pi*3^2*4/3 | 12*pi
vrednost: pi*3^2*12/3 | 113.1
vrednost: sqrt(3^2+12^2) | 12.37
vrednost: pi*3*sqrt(153) | 116.6
vrednost: sqrt(6^2+8^2) | 10
vrednost: 6*8/10 | 4.8
vrednost: pi*4.8^2*10/3 | 241.3
vrednost: pi*4.8*(6+8) | 211.1
vrednost: pi*4^2*3 + pi*4^2*3/3 | 201.1
vrednost: pi*4^2*6 - pi*4^2*3/3 | 251.3
vrednost: pi*5^2*10*sin(30°) | 392.7
vrednost: sqrt(96*3/8) | 6
vrednost: 6*sin(60°) | 3*sqrt(3)
vrednost: sqrt(3)/4*4^2 | 4*sqrt(3)
vrednost: 4*sqrt(3)*3*sqrt(3) | 36
vrednost: 4*sqrt(3)*6 | 24*sqrt(3)
vrednost: 36/(24*sqrt(3)) | sqrt(3)/2
vrednost: 7^2+10^2-2*7*10*cos(40°) | 41.754
vrednost: sqrt(7^2+10^2-2*7*10*cos(40°)) | 6.46
vrednost: 7*sin(40°) | 4.50
vrednost: pi*(7*sin(40°))^2*10/3 | 212.0
vrednost: pi*7*sin(40°)*(7+sqrt(7^2+10^2-2*7*10*cos(40°))) | 190.3
vrednost: 2*pi*(7*sin(40°))^2*10/3 | 424.0
>>

:::simboli
V | volume | V = O\,v | cm^3
O | area of the base | | cm^2 | previously denoted by $S$
v | height of the solid | v = s\sin\alpha | cm | distance between the bases
s | lateral edge or slant height of a cone | s = \sqrt{r^2 + v^2} | cm
\alpha | angle between the lateral edge and the base | \sin\alpha = \frac{v}{s} | °
r | radius | | cm | distance of a vertex from the axis
P_{lat} | lateral (curved) surface area | P_{lat} = \pi r s | cm^2
P | surface area | | cm^2
a, b | the two shorter sides | | cm
c | hypotenuse | c = \sqrt{a^2 + b^2} | cm
v_1 | height of the cylinder (shorter parallel side) | | cm
v_2 | height of the cone | | cm | difference of the parallel sides
V_{cyl} | volume of the cylinder | V_{cyl} = \pi r^2 v_1 | cm^3
V_{cone} | volume of the cone | V_{cone} = \frac{\pi r^2 v_2}{3} | cm^3
:::
