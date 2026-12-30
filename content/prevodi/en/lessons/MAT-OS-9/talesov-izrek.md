---
izvirnik: 6ec37e693689
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An experiment for a clear evening with a full Moon. Cut a small disc with a diameter of $5\,\text{mm}$ out of paper and fix it to a window pane with sticky tape. Close one eye and slowly move back from the window until the disc just covers the Moon. Ask a friend to measure the distance from your eye to the disc. It will be approximately $55\,\text{cm}$.

From this measurement and the distance to the Moon ($384\,000\,\text{km}$) you can calculate that the Moon has a diameter of approximately $3\,500\,\text{km}$. You do not need a spaceship for this, only a proportion. The rays from your eye to the edges of the disc and the Moon are the arms of an angle, and the disc and the Moon are two parallel line segments between the arms.

The rule that makes this possible is **Thales' intercept theorem**. With it you can calculate distances that you cannot measure, and divide a line segment into equal parts or in a given ratio without measuring.

Careful: the name “Thales' theorem” is also used for the theorem about the angle in a semicircle. Here we are talking about the theorem about parallel lines and ratios of segments.

Never look at the Sun, not even through a disc or a small hole.

## Razlaga

We will put the theorem together piece by piece. After each piece there is a short check with the answer in brackets.

**1. An angle and two parallel lines.** Take an angle with vertex $S$. On one arm lie the points $A$ and $C$, on the other arm the points $B$ and $D$. The points $A$ and $B$ are closer to the vertex. The line segments $AB$ and $CD$ are **parallel**: $AB \parallel CD$.

:::risba skica
opis: An angle with vertex S in the bottom left corner. The lower arm is horizontal, with points A at 3 units and C at 7.5 units from S. On the sloping arm are the points B and D. The line segments AB and CD are parallel, and CD is 2.5 times longer than AB.
območje: -1; -1 .. 9; 9
črta: 0; 0 -> 8,5; 0
črta: 0; 0 -> 5,6; 8,4
črta: 3; 0 -> 2; 3 | modra debelo
črta: 7,5; 0 -> 5; 7,5 | oranžna debelo
točka: 0; 0 | S | levo
točka: 3; 0 | A | pod
točka: 7,5; 0 | C | pod
točka: 2; 3 | B | levo
točka: 5; 7,5 | D | levo
podnapis: AB is parallel to CD; SA = 3 and SC = 7.5 units
:::

*Preizkus:* On which arm do $A$ and $C$ lie? *(On the same arm; $B$ and $D$ on the other.)*

**2. The segment from the vertex and the whole segment.** The parallel lines cut off **proportional** segments on both arms. We compare the segment from the vertex to the first parallel line with the segment from the vertex to the second:

$$SA : SC = SB : SD$$

In the picture $SC$ is $2.5$ times longer than $SA$. So $SD$ is also $2.5$ times longer than $SB$.

*Preizkus:* $SA = 2\,\text{cm}$, $SC = 6\,\text{cm}$, $SB = 2.5\,\text{cm}$. How long is $SD$? *($SC$ is three times longer than $SA$, so $SD = 3 \cdot 2.5 = 7.5\,\text{cm}$.)*

**3. The segment between the parallel lines.** The proportion also holds if, instead of the whole segment, we take only the part **between** the parallel lines:

$$SA : AC = SB : BD$$

*Preizkus:* $SA = 4\,\text{cm}$, $AC = 2\,\text{cm}$, $SB = 6\,\text{cm}$. How long is $BD$? *($AC$ is half of $SA$, so $BD = 6 : 2 = 3\,\text{cm}$.)*

:::premisli
Why does the second proportion hold too? Hint: if $SC = 2.5 \cdot SA$, what is $AC$?
---
$AC = SC - SA = 2.5 \cdot SA - SA = 1.5 \cdot SA$. On the other arm we get $BD = 1.5 \cdot SB$ in the same way. So both parts are the same number of times longer than the segment from the vertex, and therefore $SA : AC = SB : BD$.
:::

**4. The parallel segments themselves.** The triangles $SAB$ and $SCD$ have a common angle at $S$, and the angles at $A$ and $C$ are equal, because the arm $SC$ crosses the parallel lines $AB$ and $CD$ at the same angle. By the AA criterion, two pairs of equal angles mean that the triangles are similar. So the parallel segments are in the same ratio as the whole segments from the vertex:

$$SA : SC = AB : CD$$

Here it is always the **whole** segment from the vertex. The proportion $SA : AC = AB : CD$ is wrong.

This is the calculation from the experiment with the Moon. The vertex $S$ is the eye, $SA$ is the distance to the disc, $SC$ the distance to the Moon, $AB$ the diameter of the disc and $CD$ the diameter of the Moon.

*Preizkus:* $5\,\text{mm} : 550\,\text{mm} = CD : 384\,000\,\text{km}$. What is $CD$? *($CD = 384\,000 \cdot 5 : 550 \approx 3\,491\,\text{km}$, so approximately $3\,500\,\text{km}$. The true value is $3\,474\,\text{km}$.)*

In the simulation below (“Thales' intercept theorem”) move the slider “slope of the parallel lines”. Notice that the lengths change but the three ratios stay equal.

**5. The converse of the theorem.** The converse is also true: if $SA : SC = SB : SD$, then $AB$ and $CD$ are parallel. This lets us check by calculation whether lines are parallel.

*Preizkus:* $SA = 2$, $SC = 5$, $SB = 3$, $SD = 7.5$ (in cm). Are $AB$ and $CD$ parallel? *(Yes: $2 : 5 = 0.4$ and $3 : 7.5 = 0.4$.)*

**6. Dividing a line segment into equal parts.** We want to divide the line segment $AB$ into $5$ equal parts without measuring.

1. From $A$ draw a ray that does not lie on the line $AB$.
2. With compasses mark off $5$ equal segments of any length on it, one after another. You get the points $P_1, P_2, \dots, P_5$.
3. Join $P_5$ to $B$.
4. Through $P_1, P_2, P_3, P_4$ draw lines parallel to $P_5B$.

The ray and $AB$ are now the arms of an angle with vertex $A$. Several parallel lines cut off proportional segments on both arms. On the ray all the segments are equal, so the segments on $AB$ are equal too.

:::risba skica
opis: The line segment AB, 10 units long, lies horizontally. From A a ray goes diagonally upwards with points P1 to P5 at equal spacings. P5 is joined to B. The lines parallel to P5B through P1, P2, P3 and P4 cross AB at 2, 4, 6 and 8 units. The parallel line through P2 meets AB at the point T at 4 units, so AT : TB = 2 : 3.
območje: -0,5; -1 .. 10,5; 7
črta: 0; 0 -> 10; 0 | debelo
črta: 0; 0 -> 9; 6,75
črta: 8; 6 -> 10; 0 | modra debelo
črta: 1,6; 1,2 -> 2; 0 | siva črtkano
črta: 3,2; 2,4 -> 4; 0 | oranžna debelo
črta: 4,8; 3,6 -> 6; 0 | siva črtkano
črta: 6,4; 4,8 -> 8; 0 | siva črtkano
točka: 0; 0 | A | pod
točka: 10; 0 | B | pod
točka: 4; 0 | T | pod
točka: 1,6; 1,2 | P_1 | levo
točka: 3,2; 2,4 | P_2 | levo
točka: 4,8; 3,6 | P_3 | levo
točka: 6,4; 4,8 | P_4 | levo
točka: 8; 6 | P_5 | levo
podnapis: Five equal segments on the ray give five equal parts on AB
:::

*Preizkus:* Into how many parts do you divide $AB$ if you mark off $7$ segments on the ray? *(Into $7$ equal parts.)*

**7. Dividing in the ratio $m : n$.** Mark off $m + n$ equal segments on the ray, join the last point to $B$ and draw just one parallel line, through $P_m$. It crosses $AB$ at the point $T$, for which $AT : TB = m : n$. In the picture $m = 2$ and $n = 3$: the parallel line through $P_2$ gives the point $T$.

:::premisli
For the ratio $2 : 3$ a classmate marks off only $3$ segments on the ray. What has he done wrong?
---
$2 : 3$ is the ratio between the parts, not between a part and the whole. $AT$ has $2$ parts, $TB$ has $3$ parts, and the whole line segment $AB$ has $2 + 3 = 5$ parts. With $3$ segments he would get the ratio $1 : 2$ or $2 : 1$.
:::

## Rešeni primeri

### Example 1 (easier): the whole segment

The line segments $AB$ and $CD$ are parallel, $A$ and $C$ lie on one arm of the angle with vertex $S$, $B$ and $D$ on the other. We know $SA = 3\,\text{cm}$, $SC = 9\,\text{cm}$ and $SB = 4\,\text{cm}$. Calculate $SD$.

**Podatki:** $SA = 3\,\text{cm}$, $SC = 9\,\text{cm}$, $SB = 4\,\text{cm}$, $AB \parallel CD$
**Iščemo:** the length $SD$

:::formula
$SA : SC = SB : SD$ (Thales' intercept theorem, whole segments from the vertex)
:::

**Rešitev:**

1. We substitute the data, because we know both segments on the first arm: $3 : 9 = 4 : SD$.
2. The product of the outer terms equals the product of the inner terms: $3 \cdot SD = 9 \cdot 4 = 36$.
3. We divide by $3$: $SD = 36 : 3 = 12\,\text{cm}$.
4. Check: $3 : 9 = \dfrac{1}{3}$ and $4 : 12 = \dfrac{1}{3}$.

The line segment $SD$ is $12\,\text{cm}$ long.

### Example 2: dividing a line segment in a ratio

Divide the line segment $AB$ of length $10\,\text{cm}$ with a point $T$ in the ratio $AT : TB = 2 : 3$. Describe the construction and calculate $AT$ and $TB$.

**Podatki:** $AB = 10\,\text{cm}$, $AT : TB = 2 : 3$
**Iščemo:** the construction of the point $T$ and the lengths $AT$ and $TB$

:::formula
We mark off $m + n$ equal segments on the ray. One part: $d = \dfrac{AB}{m + n}$, then $AT = m \cdot d$ and $TB = n \cdot d$.
:::

**Rešitev:**

1. Construction: from $A$ draw a ray and mark off $2 + 3 = 5$ equal segments on it. Join $P_5$ to $B$ and through $P_2$ draw a line parallel to $P_5B$. Where it crosses $AB$ is $T$ (picture in the explanation).
2. Why it works: $P_2T \parallel P_5B$, so $AT : TB = AP_2 : P_2P_5 = 2 : 3$.
3. One part measures $d = 10 : 5 = 2\,\text{cm}$, because the whole line segment has $5$ parts.
4. $AT = 2 \cdot 2 = 4\,\text{cm}$ and $TB = 3 \cdot 2 = 6\,\text{cm}$.
5. Check: $4 + 6 = 10$ and $4 : 6 = 2 : 3$.

The point $T$ is $4\,\text{cm}$ from $A$ and $6\,\text{cm}$ from $B$.

### Example 3 (harder): when the Moon covers the Sun

During a total solar eclipse the Moon just covers the Sun. The diameter of the Moon is $3\,474\,\text{km}$, the diameter of the Sun $1\,392\,000\,\text{km}$, and the Sun is $149\,600\,000\,\text{km}$ away from us. How far away must the Moon be to just cover the Sun? The Moon's distance from us is between approximately $357\,000\,\text{km}$ and $407\,000\,\text{km}$. What does this mean for eclipses?

**Podatki:** diameter of the Moon $AB = 3\,474\,\text{km}$, diameter of the Sun $CD = 1\,392\,000\,\text{km}$, distance to the Sun $SC = 149\,600\,000\,\text{km}$, distance to the Moon between $357\,000\,\text{km}$ and $407\,000\,\text{km}$
**Iščemo:** the distance to the Moon $SA$ at which the Moon just covers the Sun

:::formula
$SA : SC = AB : CD$ (the parallel segments and the whole segments from the vertex)
:::

**Rešitev:**

1. The vertex $S$ is the observer's eye. The rays to the edges of the Sun are the arms of the angle. The diameters of the Moon and the Sun are parallel line segments between the arms, because both are perpendicular to the direction of view.
2. We substitute: $SA : 149\,600\,000 = 3\,474 : 1\,392\,000$.
3. We rearrange for $SA$: $SA = 149\,600\,000 \cdot 3\,474 : 1\,392\,000$.
4. We calculate: $SA \approx 373\,355\,\text{km}$, so approximately $373\,000\,\text{km}$.
5. We compare: $373\,000\,\text{km}$ lies between $357\,000\,\text{km}$ and $407\,000\,\text{km}$. When the Moon is closer, it looks larger than the Sun and covers it completely. When it is further away, it does not cover it and a bright ring remains around it.

The Moon must be approximately $373\,000\,\text{km}$ away. That is why a solar eclipse is sometimes total and sometimes annular (a bright ring remains around the Moon).

### Example 4 – your turn

The line segments $AB$ and $CD$ are parallel. We know $SA = 6\,\text{cm}$, $AC = 4\,\text{cm}$ and $SB = 9\,\text{cm}$. Calculate $BD$.

**Podatki:** $SA = 6\,\text{cm}$, $AC = 4\,\text{cm}$, $SB = 9\,\text{cm}$, $AB \parallel CD$
**Iščemo:** the length $BD$

:::formula
$SA : AC = SB : BD$ (the segments between the parallel lines)
:::

**Rešitev:**

1. We are given the segment between the parallel lines $AC$ and we are looking for the segment between the parallel lines $BD$, so we take the second proportion: $6 : 4 = 9 : BD$.
2. The product of the outer terms equals the product of the inner terms: $6 \cdot BD = 4 \cdot 9$.
3. Calculate $BD$ and do the check.

:::premisli
How long is $BD$?
---
$6 \cdot BD = 36$, so $BD = 36 : 6 = 6\,\text{cm}$. Check: $6 : 4 = 1.5$ and $9 : 6 = 1.5$.
:::

## Pogoste napake

- **The whole segment instead of the part (or the other way round).** “$SA = 6$, $AC = 4$, so $6 : 4 = 9 : SD$.” The mistake: on the first arm this is the part between the parallel lines, on the other it is the whole segment from the vertex. Take the same kind of segment on both arms: $SA : AC = SB : BD$ or $SA : SC = SB : SD$. With the parallel segments $AB$ and $CD$ always take the whole segment: $SA : SC = AB : CD$.
- **Difference instead of ratio.** “$SC$ is $6\,\text{cm}$ longer than $SA$, so $SD$ is also $6\,\text{cm}$ longer than $SB$.” Wrong, because the theorem says *how many times* longer a segment is, not *by how much*. With $SA = 2$, $SC = 8$, $SC$ is four times longer, so $SD = 4 \cdot SB$ too.
- **Inverted proportion.** Wrong: $SA : SC = SD : SB$. On the left the shorter segment comes first, on the right the longer one. So the left ratio is less than $1$ and the right one greater than $1$, and they cannot be equal. On both sides write the segments in the same order: first the one closer to the vertex, then the one further away.
- **Dividing in the ratio $m : n$ into $m$ or $n$ parts.** For $AT : TB = 2 : 3$ we mark off $2 + 3 = 5$ segments on the ray, and one part is $AB : 5$, not $AB : 3$.
- **Different units.** The disc in millimetres and the distance in metres: if you do not convert, you get a result that is wrong by a factor of $1\,000$. Before calculating, write all the lengths in the same ratio in the same unit.

## Povzetek

- If $AB \parallel CD$ ($A, C$ on one arm of the angle with vertex $S$, $B, D$ on the other), then $SA : SC = SB : SD$ and $SA : AC = SB : BD$.
- For the parallel segments themselves $SA : SC = AB : CD$, always with the whole segments from the vertex (similar triangles $SAB$ and $SCD$).
- Converse: if $SA : SC = SB : SD$, then $AB$ and $CD$ are parallel.
- We divide a line segment into $n$ equal parts with an auxiliary ray with $n$ equal segments and with parallel lines; for the ratio $m : n$ we mark off $m + n$ segments and draw the parallel line through $P_m$.
- Use: distances and sizes that we cannot measure (Moon, Sun, height from a shadow).

## Drugače: Na sliki

Imagine that the angle is like a funnel with vertex $S$. Every parallel line that cuts it cuts off a triangle with vertex $S$, and all these triangles are enlarged copies of the same triangle. When you move $2.5$ times further from the vertex, **all** lengths become $2.5$ times longer: the segment on the other arm and the line segment across.

For the Moon the funnel is enormous. From the eye to the disc it is $55\,\text{cm}$, and to the Moon almost $700\,000\,000$ times further. So the Moon is almost $700\,000\,000$ times larger than the disc. When dividing a line segment, the parallel lines act like rails that carry the equal segments from the ray over to $AB$.

## Drugače: Bolj natančno

A proof that $SA : SC = SB : SD$ follows from $AB \parallel CD$. We use the areas of triangles; $p(XYZ)$ means the area of the triangle $XYZ$.

1. The triangles $ACD$ and $BCD$ have a common base $CD$. Because $AB \parallel CD$, the points $A$ and $B$ are equally far from $CD$, so the triangles have equal heights and $p(ACD) = p(BCD)$.
2. The line segment $AD$ divides the triangle $SCD$ into $SAD$ and $ACD$, and the line segment $BC$ divides it into $SBC$ and $BCD$. So $p(SAD) = p(SCD) - p(ACD) = p(SCD) - p(BCD) = p(SBC)$.
3. The triangles $SAB$ and $SAD$ have a common vertex $A$, and their bases $SB$ and $SD$ lie on the same line. The height from $A$ is shared, so the ratio of the areas equals the ratio of the bases: $p(SAB) : p(SAD) = SB : SD$.
4. In the same way $SAB$ and $SBC$ have a common vertex $B$ and bases $SA$, $SC$ on the same line: $p(SAB) : p(SBC) = SA : SC$.
5. Because $p(SAD) = p(SBC)$, the left-hand sides in steps 3 and 4 are equal. So $SB : SD = SA : SC$.

The second proportion follows from the first. If $SC = k \cdot SA$ and $SD = k \cdot SB$, then $AC = (k - 1) \cdot SA$ and $BD = (k - 1) \cdot SB$, so $SA : AC = SB : BD$.

The converse holds in the form $SA : SC = SB : SD$, but from the equality $SA : SC = AB : CD$ we must not conclude that the lines are parallel. A circle with centre $A$ and radius $AB$ can cross the other arm at two points. Both line segments from $A$ have the right length, but only one is parallel to $CD$.

## Preveri se

? The line segments $AB$ and $CD$ are parallel. Which set of four measurements (in cm) can be correct?
- $SA = 2$, $SC = 6$, $SB = 3$, $SD = 7$
~ Here the segments on both arms have been made longer *by* the same length ($4$), not *the same number of times*. The theorem requires an equal ratio.
+ $SA = 2$, $SC = 6$, $SB = 3$, $SD = 9$
- $SA = 2$, $SC = 6$, $SB = 9$, $SD = 3$
~ On the other arm the segment closer to the vertex is longer than the one further from the vertex. This is an inverted proportion.
- $SA = 2$, $SC = 6$, $SB = 3$, $SD = 6$
~ $SD = 6$ would be the segment $BD$ from the proportion $SA : AC = 2 : 4 = 3 : 6$. The whole segment is $SD = 3 + 6 = 9$.
> $SC$ is three times longer than $SA$, so $SD$ must be three times longer than $SB$: $SD = 3 \cdot 3 = 9$.

? A coin with diameter $2\,\text{cm}$ at a distance of $2.2\,\text{m}$ from the eye just covers the Moon, which is $384\,000\,\text{km}$ away. Approximately what is the diameter of the Moon?
- $350\,000\,\text{km}$
~ You get this if you divide centimetres and metres without converting ($2 : 2.2$). First convert: $2.2\,\text{m} = 220\,\text{cm}$.
- $350\,\text{km}$
~ You get this if you convert $2.2\,\text{m}$ to $2\,200\,\text{cm}$. Correct is $2.2\,\text{m} = 220\,\text{cm}$.
+ $3\,500\,\text{km}$
- $42\,000\,000\,\text{km}$
~ This is an inverted proportion ($220 : 2$ instead of $2 : 220$). The Moon cannot be larger than its distance from us.
> $2 : 220 = CD : 384\,000\,\text{km}$, so $CD = 384\,000 \cdot 2 : 220 \approx 3\,491\,\text{km}$, that is approximately $3\,500\,\text{km}$.

? You want to divide the line segment $AB$ in the ratio $3 : 4$. Why do you mark off $7$ equal segments on the auxiliary ray?
- Because $7$ is the largest of the numbers $3$, $4$ and $7$.
~ The number of segments is not chosen by size; it is the number of all the parts.
- Because the number of segments must always be odd.
~ For the ratio $1 : 1$ you mark off $2$ segments. The number of segments is the sum of the terms of the ratio, whether even or odd.
+ Because $AT$ has $3$ parts, $TB$ has $4$ parts, and the whole line segment has $3 + 4 = 7$ parts.
- Because each segment must be $7\,\text{mm}$ long.
~ The length of the segments on the ray can be anything; all that matters is that they are equal.
> The ratio $3 : 4$ compares two parts; together there are $7$ parts. The parallel line through $P_3$ divides $AB$ in the ratio $3 : 4$.

? The point $T$ divides the line segment $AB$ in the ratio $AT : TB = 1 : 3$ and $AT = 3\,\text{cm}$. How long is $AB$?
- $9\,\text{cm}$
~ $9\,\text{cm}$ is only $TB$. You get the whole line segment when you add $AT$ as well.
+ $12\,\text{cm}$
- $4\,\text{cm}$
~ $4$ is the number of all the parts, not a length. One part measures $3\,\text{cm}$.
- $6\,\text{cm}$
~ Doubling $AT$ would match the ratio $1 : 1$, not $1 : 3$.
> One part measures $AT = 3\,\text{cm}$. The number of parts is $1 + 3 = 4$, so $AB = 4 \cdot 3 = 12\,\text{cm}$.

? At a space centre a vertical stick $1.2\,\text{m}$ tall casts a shadow $1.8\,\text{m}$ long. At the same moment the shadow of the launch tower is $60\,\text{m}$ long. How tall is the tower? (The Sun's rays are parallel.)
- $90\,\text{m}$
~ This is an inverted ratio ($1.8 : 1.2$). The stick is shorter than its shadow, so the tower must also be shorter than its shadow.
- $59.4\,\text{m}$
~ Here the tower is shorter than its shadow *by* $0.6\,\text{m}$, just like the stick. The theorem requires an equal ratio, not an equal difference.
+ $40\,\text{m}$
> The Sun's rays are parallel, so the ratio of height to shadow is the same for the stick and the tower: $1.2 : 1.8 = h : 60$. From this $h = 60 \cdot 1.2 : 1.8 = 40\,\text{m}$.

:::simboli
S | vertex of the angle (for the Moon, the observer's eye) | | |
A, C | points on the first arm | | | $A$ is closer to the vertex
B, D | points on the second arm | | | $B$ is closer to the vertex; $AB \parallel CD$
T | point that divides the line segment $AB$ | | | $AT : TB = m : n$
P_2, P_5 | points on the auxiliary ray | | | $P_k$ is the point number $k$ marked off
m, n | terms of the ratio $AT : TB$ | | – |
d | length of one part | d = \frac{AB}{m + n} | cm |
:::
