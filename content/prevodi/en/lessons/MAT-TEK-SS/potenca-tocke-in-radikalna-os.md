---
izvirnik: 12bdf67ba07e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At a flea market Nika bought an old round table for €$20$. The glass top was cracked, and only one larger piece with part of the edge was left. The glazier charges €$50$ per square metre. How much will a new top cost?

For the price she needs the radius, but the centre is not on the piece. So Nika marks two points on the edge that are $80\,\mathrm{cm}$ apart and joins them with a ruler. At the middle of this line segment she measures how far it is, at right angles, to the edge of the glass: $10\,\mathrm{cm}$. From these two numbers alone she can calculate the radius.

The tool that makes this possible is the **power of a point**: a single number that links chords, secants and tangents through the same point. In competitions we use it to prove that four points lie on the same circle or that three lines meet at one point.

## Razlaga

**First a picture.** The circle below has the centre $O$ and the radius $3$. The point $P$ lies outside it, $5$ units from $O$. Through $P$ we draw three lines. The first goes through the centre and crosses the circle at $A$ and $B$. The second crosses it at a slant, at $C$ and $D$. A line with two points of intersection is called a **secant**. The third only touches the circle at the point $T$: this is a **tangent**.

:::risba skica
opis: A circle with centre O and radius 3. The point P is 5 units to the right of O. The first secant goes through O and crosses the circle at A (2 from P) and B (8 from P). The second secant crosses it at C and D. The tangent from P touches it at T; PT is 4 long, and the radius OT is perpendicular to PT.
območje: -4; -4 .. 6; 4
enota: 30
krog: 0; 0 | 3 | modra
črta: 5; 0 -> -3; 0 | oranžna
črta: 5; 0 -> 0,84; -2,88 | zelena
črta: 5; 0 -> 1,8; 2,4 | rdeča debelo
črta: 0; 0 -> 1,8; 2,4 | siva črtkano
pravikot: 1,8; 2,4 | 0; 0 | 5; 0
točka: 0; 0 | O | pod
točka: 5; 0 | P | desno
točka: 3; 0 | A | nad desno
točka: -3; 0 | B | levo
točka: 2,4; -1,8 | C | desno
točka: 0,84; -2,88 | D | pod
točka: 1,8; 2,4 | T | nad
:::

Let us measure the distances from $P$ to the two points of intersection of each line and multiply them:

| line through $P$ | nearer | further | product |
|---|---|---|---|
| through the centre | $PA = 2$ | $PB = 8$ | $16$ |
| slanting | $PC \approx 3.16$ | $PD \approx 5.06$ | $16$ |
| tangent | $PT = 4$ | $PT = 4$ | $16$ |

All three products are equal. This is not a coincidence of the chosen lines.

:::premisli
Through $P$ we draw a fourth secant. The nearer point of intersection is $2.5$ from $P$. How far away is the other one?
---
At a distance of $6.4$. The product is equal to $16$ for every line through $P$, and $\frac{16}{2.5} = 6.4$.
:::

**Why the product is constant.** On the line through the centre we have $PA = OP - r$ and $PB = OP + r$, so $PA \cdot PB = OP^2 - r^2$ if $P$ is outside. For the tangent, the radius $OT$ is perpendicular to $PT$, and Pythagoras' theorem gives the same: $PT^2 = OP^2 - r^2$ if $P$ is outside.

For the slanting secant we compare the triangles $PAC$ and $PDB$. They share the angle at $P$. The quadrilateral $ABDC$ is cyclic, so its exterior angle $\angle PAC$ is equal to the opposite interior angle $\angle BDC$. So the triangles are similar and $\frac{PA}{PD} = \frac{PC}{PB}$, which gives $PA \cdot PB = PC \cdot PD$.

**The power of a point.** The number

$$p(P) = OP^2 - r^2$$

is called the **power of the point** $P$ with respect to the circle. Outside the circle it is positive and equal to $PA \cdot PB$ for every secant and to $PT^2$ for the tangent. On the circle it is $0$. Inside it is negative. There the chords through $P$ intersect, and for each one we have $PA \cdot PB = r^2 - OP^2$ if $P$ is inside (the intersecting chords theorem).

In the simulation below, “Power of a point with respect to a circle”, drag $P$ inside the circle and rotate both lines. Notice: the products are equal all the time, but the power changes sign when $P$ crosses the circle.

**The converse of the theorem.** In competitions the converse is the most useful. Let the lines $AB$ and $CD$ meet at $P$, which lies either outside both line segments $AB$ and $CD$ or inside both. If $PA \cdot PB = PC \cdot PD$, the points $A$, $B$, $C$, $D$ lie on the same circle. Similarly: if $P$ lies on the line $AB$ outside the line segment $AB$, $T$ is not on this line and $PT^2 = PA \cdot PB$, the circle through $A$, $B$ and $T$ touches the line $PT$.

**The radical axis.** Let us take two circles with the centres $O_1$, $O_2$ and the radii $r_1$, $r_2$. Which points have the same power with respect to both? If the circles meet at $A$ and $B$, then $A$ and $B$ certainly do, since they have the power $0$ with respect to both. Every point $M$ on the line $AB$ outside the line segment fits too: with respect to both circles it has the power $MA \cdot MB$.

In general we place $O_1$ at the origin and $O_2$ at $(d, 0)$. The point $(x, y)$ has the same power if the equation $x^2 + y^2 - r_1^2 = (x - d)^2 + y^2 - r_2^2$ holds. The terms $x^2$ and $y^2$ cancel, and what remains is $2dx = d^2 + r_1^2 - r_2^2$ or

$$x = \frac{d^2 + r_1^2 - r_2^2}{2d}$$

This is a line perpendicular to $O_1O_2$. We call it the **radical axis** of the circles. From each of its points outside the circles the tangents to the two circles are equally long.

:::premisli
Let $r_1 > r_2$. Does the radical axis lie at the midpoint of $O_1O_2$, closer to the larger circle or closer to the smaller one? Predict before you look.
---
Closer to the smaller one. The midpoint is at $\frac{d}{2}$, and the axis is shifted from it by $\frac{r_1^2 - r_2^2}{2d}$. When $r_1 > r_2$ this shift is positive, so towards $O_2$. It is the perpendicular bisector of $O_1O_2$ only when the radii are equal.
:::

**The radical centre.** Three circles with centres that are not on the same line have three radical axes. A point that lies on the axis of the first and second circles and on the axis of the first and third has the same power with respect to all three. So it also lies on the axis of the second and third. All three axes therefore meet at one point, the **radical centre**. This is how we prove in competitions that three lines are concurrent (go through the same point): we show that they are the radical axes of three circles.

## Rešeni primeri

### Example 1: Nika's table top

On the piece of glass the chord $AB$ is $80\,\mathrm{cm}$ long. From its midpoint $M$ it is $10\,\mathrm{cm}$ at right angles to the edge, to the point $C$. The glazier charges €$50$ per $\mathrm{m}^2$. How much does a new round top cost?

**Podatki:** $AB = 80\,\mathrm{cm}$, $MA = MB = 40\,\mathrm{cm}$, $MC = 10\,\mathrm{cm}$, price €$50$ per $\mathrm{m}^2$
**Iščemo:** the radius $r$ and the price of the top

:::formula
Intersecting chords: $MA \cdot MB = MC \cdot MD$
:::

**Rešitev:**

1. The perpendicular to a chord through its midpoint goes through the centre. We extend it beyond $M$ to the opposite edge, to the point $D$. So $CD$ is a diameter and $MD = 2r - 10$.
2. The equation $40 \cdot 40 = 10 \cdot (2r - 10)$ gives $2r - 10 = 160$, so $r = 85\,\mathrm{cm}$.
3. Area: $S = \pi \cdot (0.85\,\mathrm{m})^2 \approx 2.2698\,\mathrm{m}^2$.
4. Price: $2.2698 \cdot 50 \approx 113.49$ euros.
5. Answer: the diameter of the top is $170\,\mathrm{cm}$, and a new top costs about €$113.49$.

### Example 2: a secant and a tangent

A circle has the radius $5$, and the point $P$ is at a distance of $13$ from the centre $O$. A line through $P$ crosses the circle at $A$ and $B$, where $PA = 9$. Calculate $PB$, the chord $AB$ and the length of the tangent $PT$.

**Podatki:** $r = 5$, $OP = 13$, $PA = 9$
**Iščemo:** $PB$, $AB$, $PT$

:::formula
$PA \cdot PB = PT^2 = OP^2 - r^2$
:::

**Rešitev:**

1. Power: $p(P) = 13^2 - 5^2 = 144$.
2. Because $PA \cdot PB = 144$, we have $PB = \frac{144}{9} = 16$.
3. $A$ is the nearer point of intersection, so $AB = 16 - 9 = 7$.
4. Tangent: $PT = \sqrt{144} = 12$.
5. Check: the nearer point of intersection is closest on the line through the centre ($OP - r = 8$) and furthest on the tangent ($PT = 12$). The number $9$ lies in between.
6. Answer: $PB = 16$, $AB = 7$, $PT = 12$.

### Example 3: a common tangent

Two circles meet at $A$ and $B$. Their common tangent touches them at $T_1$ and $T_2$, where $T_1T_2 = 10$. The line $AB$ crosses $T_1T_2$ at the point $M$. Prove that $M$ is the midpoint of $T_1T_2$, and calculate $AB$ if $MA = 2$ and $A$ lies between $M$ and $B$.

**Podatki:** $T_1T_2 = 10$, $MA = 2$, $A$ between $M$ and $B$
**Iščemo:** $MT_1$, $MT_2$, $AB$

:::formula
$MT_1^2 = MA \cdot MB = MT_2^2$
:::

**Rešitev:**

1. The line $AB$ is the radical axis of the two circles, because it goes through their points of intersection.
2. $M$ lies on it, so it has the same power with respect to both circles: $MT_1^2$ for the first, $MT_2^2$ for the second.
3. So $MT_1 = MT_2 = 5$; $M$ is the midpoint of $T_1T_2$.
4. On the first circle $MA \cdot MB = 25$, so $MB = \frac{25}{2} = 12.5$.
5. $AB = 12.5 - 2 = 10.5$.
6. Answer: the line $AB$ bisects the common tangent, and the chord $AB$ is $10.5$ long.

### Example 4: your turn – the radical centre

The circle $k_1$ has the centre $(0, 0)$ and the radius $5$, $k_2$ the centre $(12, 0)$ and the radius $1$, $k_3$ the centre $(2, 6)$ and the radius $5$. Find the point from which the tangents to all three circles are equally long, and calculate their length.

**Podatki:** $k_1$: $(0, 0)$, $r_1 = 5$; $k_2$: $(12, 0)$, $r_2 = 1$; $k_3$: $(2, 6)$, $r_3 = 5$
**Iščemo:** the radical centre and the length of the tangents

:::formula
The power of the point $(x, y)$ with respect to the circle with the centre $(a, b)$ and the radius $r$: $(x - a)^2 + (y - b)^2 - r^2$
:::

**Rešitev:**

1. The axis of $k_1$ and $k_2$: the equation $x^2 + y^2 - 25 = (x - 12)^2 + y^2 - 1$ gives $24x = 168$, so $x = 7$.
2. The axis of $k_1$ and $k_3$: the equation $x^2 + y^2 - 25 = (x - 2)^2 + (y - 6)^2 - 25$ gives $4x + 12y = 40$ or $x + 3y = 10$.
3. Find the intersection of the axes and calculate the length of the tangent yourself, then check:

:::premisli
Where is the radical centre, and how long are the tangents?
---
From $7 + 3y = 10$ it follows that $y = 1$, and the centre is $(7, 1)$. The power with respect to $k_1$ is $49 + 1 - 25 = 25$, and the tangents are $5$ long. Check with $k_2$: $(7 - 12)^2 + 1 - 1 = 25$.
:::

## Pogoste napake

- **$PA \cdot AB$ instead of $PA \cdot PB$.** A student takes the outer part and the chord, because they are “in the picture”. But the similar triangles give the ratio of the distances from $P$. Always measure both lengths from $P$: $PB = PA + AB$.
- **The radius without the square.** Writing $OP^2 - r$ or $OP - r$ is wrong, because the power comes from Pythagoras' theorem $PT^2 = OP^2 - r^2$. Square both distances.
- **The sign inside.** For a point inside the circle $OP^2 - r^2$ is negative, but lengths are positive. Anyone who does not notice this gets a negative length. There $PA \cdot PB = r^2 - OP^2$ holds if $P$ is inside.
- **The radical axis is the perpendicular bisector of the centres.** This is true only for equal radii. Otherwise the axis is perpendicular to $O_1O_2$ but shifted towards the smaller circle.
- **The power stays when we move $P$.** The product is constant for all lines through the same point. When $P$ moves, $OP$ changes, and the power with it.

## Povzetek

- The power of the point $P$ with respect to the circle with the centre $O$ and the radius $r$: $p(P) = OP^2 - r^2$.
- For every line through $P$ that crosses the circle at $A$ and $B$ we have $PA \cdot PB = |p(P)|$; for a tangent from an outside point $PT^2 = p(P)$.
- Outside the power is positive, on the circle $0$, inside negative.
- Converse: if the lines $AB$ and $CD$ meet at $P$ (outside both line segments or inside both), it follows from $PA \cdot PB = PC \cdot PD$ that $A$, $B$, $C$, $D$ lie on a circle.
- The radical axis of two circles with different centres is made up of the points with the same power with respect to both; it is a line perpendicular to the line joining the centres, and for circles that meet it goes through the points of intersection.
- The radical axes of three circles (with centres not on the same line) meet at the radical centre. If the radical centre is outside the circles, the tangents from it to all three are equally long.

## Drugače: Z analogijo

You have exactly €$16$ for fruit. You can buy $2\,\mathrm{kg}$ at €$8$, $4\,\mathrm{kg}$ at €$4$ or $3.2\,\mathrm{kg}$ at €$5$. The quantity and the price change, but their product stays your budget.

The point $P$ is such a budget. Each line through $P$ is a different purchase: the distance to the nearer point of intersection is one factor, to the further one the other, and the product is always $p(P)$. The tangent is the purchase in which the factors are equal ($4 \cdot 4$). When you move to another point, you get a different budget.

Two circles are like two shops with different offers. The radical axis is made up of the places where the two “budgets” are equal and it does not matter to you which one you choose.

## Drugače: Iz vsakdanjega življenja

How far away can you see the horizon? Your eye $P$ is $h = 1.7\,\mathrm{m}$ above the sea, and the Earth is a sphere with the radius $R = 6371\,\mathrm{km}$. The view towards the horizon is a tangent, and the vertical line through the centre of the Earth is a secant. The nearer point of intersection is under your feet ($h$), the further one on the other side of the Earth ($h + 2R$). So the distance to the horizon is

$$d = \sqrt{h(2R + h)}$$

For $h = 1.7\,\mathrm{m}$ you get $d \approx 4654\,\mathrm{m}$, so a little under $5\,\mathrm{km}$. From a tower $100\,\mathrm{m}$ high the horizon is about $35.7\,\mathrm{km}$ away.

## Preveri se

? The point $P$ is outside the circle with the centre $O$ and the radius $r$. $PT$ is a tangent, and the line through $P$ crosses the circle at $A$ (nearer) and $B$. Which expression is the odd one out because it is not equal to the power of the point $P$?
- $PA \cdot PB$
~ This product is the power for every secant through $P$, whatever the direction of the line.
- $PT^2$
~ A tangent is the limiting case of a secant in which $A$ and $B$ merge into $T$; so $PT^2$ is the power.
- $OP^2 - r^2$
~ This is the definition of the power; Pythagoras' theorem in the triangle $OTP$ gives $PT^2 = OP^2 - r^2$.
+ $PA \cdot AB$
> The power is the product of the distances from $P$ to the two points of intersection. $AB$ is a chord, not a distance from $P$, so $PA \cdot AB$ is the odd one out.

? Read off $PA = 4$ and $AB = 5$ from the drawing. What is the length of the tangent $PT$?
:::risba skica
opis: A circle with radius 3. From the point P on the left outside the circle there is a horizontal secant that crosses the circle at A and B. PA is 4 long, the chord AB 5. From P there is a tangent to the point of contact T at the top.
območje: -7; -4 .. 4; 4
enota: 28
krog: 0; 0 | 3 | modra
črta: -6,5; 1,66 -> 2,5; 1,66 | oranžna
črta: -6,5; 1,66 -> -0,64; 2,93 | rdeča debelo
točka: -6,5; 1,66 | P | levo
točka: -2,5; 1,66 | A | pod
točka: 2,5; 1,66 | B | pod
točka: -0,64; 2,93 | T | nad
napis: -4,5; 1,66 | 4 | pod
napis: 0; 1,66 | 5 | pod
:::
= 6 | 0.01
~ 4.47 | This is $\sqrt{PA \cdot AB} = \sqrt{20}$. The other distance is measured from $P$: $PB = 4 + 5 = 9$.
~ 36 | This is $PT^2$. The length of the tangent is the square root of the power.
> $PB = 4 + 5 = 9$, $PT^2 = PA \cdot PB = 36$, so $PT = 6$.

? We move the point $P$ outside the circle towards the circle. What happens to the power, and why?
- It stays the same, because the product $PA \cdot PB$ is equal for all the lines.
~ The product is equal for all the lines through the same point. When $P$ moves, $OP$ changes and so does the power.
+ It falls towards $0$, because $OP$ approaches $r$ and $p(P) = OP^2 - r^2$.
- It grows, because the chord $AB$ becomes longer.
~ A longer chord does not mean a larger product: we measure the distances $PA$ and $PB$ from $P$, and the nearer point of intersection is getting closer to $P$.
> When $P$ is on the circle, $OP = r$ and the power is $0$; the tangent then has the length $0$.

? The circle $k_1$ has the centre $(0, 0)$ and the radius $5$, the circle $k_2$ the centre $(6, 0)$ and the radius $3$. Ana is looking for the radical axis.
**Step 1.** The axis is made up of the points with the same power with respect to both circles.
**Step 2.** For the point $(x, y)$ she writes the equation $x^2 + y^2 - 5 = (x - 6)^2 + y^2 - 3$.
**Step 3.** She subtracts $x^2 + y^2$ and gets $12x = 38$.
**Step 4.** The axis is the vertical line $x = \frac{19}{6}$.
Which step is wrong?
- Step 1
~ This is the correct definition of the radical axis.
+ Step 2
- Step 3
~ $12x = 38$ does follow from the equation as written; the mistake is earlier.
- Step 4
~ From $12x = 38$ it does follow that $x = \frac{19}{6}$; the mistake is earlier.
> The power contains the square of the radius: $x^2 + y^2 - 25 = (x - 6)^2 + y^2 - 9$. This gives $12x = 52$ and the axis $x = \frac{13}{3}$.

? Put in order the steps for finding the point from which the tangents to three circles are equally long.
1. Write down the power of any point with respect to each of the three circles.
2. Set the powers with respect to the first and second circles equal: you get the first radical axis.
3. Set the powers with respect to the first and third circles equal: you get the second radical axis.
4. Calculate the intersection of the axes: this is the radical centre.
5. The length of the tangent is the square root of the power of the radical centre.
> Each axis gives one line; the intersection of two axes has the same power with respect to all three circles, and the tangent is the square root of this power.

:::simboli
p | power of the point $P$ | p = OP^2 - r^2 | | positive outside, negative inside
O | centre of the circle | | |
P | point whose power we are calculating | | |
r | radius of the circle | | |
A, B | points of intersection of a secant with the circle | | | $A$ is nearer to $P$
C, D | points of intersection of the second secant | | |
T | point of contact of the tangent | | |
M | intersection of the chord and the diameter or a point on the radical axis | | |
T_1, T_2 | points of contact of the common tangent | | |
O_1, O_2 | centres of the two circles | | |
r_1, r_2, r_3 | radii of the circles | | |
k_1, k_2, k_3 | circles in Example 4 | | |
S | area of the glass top | S = \pi r^2 | m^2 | Example 1
d | distance between the centres | | | in “From everyday life”: distance to the horizon
x, y | coordinates of a point | | |
a, b | coordinates of the centre of a circle | | |
h | height of the eye above the sea | | m |
R | radius of the Earth | | km |
:::

<<RACUN
resi: 40*40 = 10*(2*r - 10) | r | 85
vrednost: pi*0.85^2 | 2.2698
vrednost: pi*0.85^2*50 | 113.49
vrednost: 16/2.5 | 6.4
vrednost: 13^2 - 5^2 | 144
vrednost: 144/9 | 16
vrednost: sqrt(144) | 12
resi: 2*y = 25 | y | 12.5
vrednost: 12.5 - 2 | 10.5
resi: -25 = -24*x + 143 | x | 7
resi: 7 + 3*y = 10 | y | 1
vrednost: 7^2 + 1^2 - 25 | 25
vrednost: (7 - 12)^2 + 1^2 - 1 | 25
vrednost: (7 - 2)^2 + (1 - 6)^2 - 25 | 25
vrednost: sqrt(4*9) | 6
vrednost: sqrt(4*5) | 4.47
resi: 12*x = 52 | x | 13/3
resi: 12*x = 38 | x | 19/6
vrednost: sqrt(1.7*(2*6371000 + 1.7)) | 4654.18
vrednost: sqrt(100*(2*6371000 + 100)) | 35696.08
>>
