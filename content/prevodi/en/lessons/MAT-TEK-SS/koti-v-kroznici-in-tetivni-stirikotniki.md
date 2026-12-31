---
izvirnik: f314a0c966b5
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Maja is a biomedical engineer and is preparing a test for a CT scanner. The X-ray tube travels round a circular track with centre $O$. The flat detector is mounted so that its edges $A$ and $B$ lie on the same track, and the central angle $\angle AOB$ measures $80^\circ$. The tube emits a fan of rays. Maja has to choose how wide the fan should be so that it fills the detector exactly. She is afraid that she will have to set the angle of the fan separately for every position of the tube.

She does not have to. From every point on the major arc of the track the detector is seen at the same angle, $40^\circ$. Why this is so, and what it implies for quadrilaterals with vertices on a circle, is the most common tool of competition geometry: angle chasing.

## Razlaga

**First, just one example.** Let us put the tube at the point $P$ that lies opposite $A$, so that $PA$ is a diameter of the track. We also draw the radius $OB$.

Because $OP$ and $OB$ are radii, the triangle $OPB$ is isosceles. The base angles are equal: $\angle OPB = \angle OBP$. The points $P$, $O$, $A$ lie on a straight line, so $\angle AOB$ is an exterior angle of the triangle $OPB$. An exterior angle equals the sum of the two non-adjacent interior angles, so it is twice as large as $\angle OPB$. Because $\angle AOB = 80^\circ$, we have $\angle OPB = 40^\circ$. The point $O$ lies on the arm $PA$, so also $\angle APB = 40^\circ$.

**Names.** A **central angle** over the chord $AB$ has its vertex at the centre of the circle, symbol $\omega$. An **inscribed angle** has its vertex $P$ on the circle and its arms go through $A$ and $B$, symbol $\varphi$. The angle $\varphi$ stands on the arc $AB$ that does not contain $P$.

**Generalisation: the inscribed angle theorem.** An inscribed angle is half of the central angle on the same arc:

$$\varphi = \frac{\omega}{2}$$

If $P$ is not opposite $A$, we draw the diameter $PP'$. When the centre $O$ lies inside the angle $APB$, the diameter divides the angle into two parts. The example above applies to each part, because one of its arms goes through the centre: each part is half of its own central angle ($\angle AOP'$ and $\angle P'OB$ respectively). These two central angles add up to $\angle AOB$, so the parts add up to $\frac{\omega}{2}$. When $O$ lies outside the angle, we subtract the same two angles.

:::risba skica
opis: A circle with centre O. The points A and B are at the bottom, and the dashed radii OA and OB form an angle of 80°. On the upper, major arc there are two points P and Q. Both are joined to A and B, and both inscribed angles measure 40°.
območje: -2,8; -2,6 .. 2,8; 2,6
enota: 50
krog: 0; 0 | 2 | siva
črta: -1,29; -1,53 -> 0; 0 -> 1,29; -1,53 | modra črtkano
črta: -1,29; -1,53 -> -1; 1,73 -> 1,29; -1,53 | oranžna
črta: -1,29; -1,53 -> 1,73; 1 -> 1,29; -1,53 | zelena
točka: 0; 0 | O | nad
točka: -1,29; -1,53 | A | pod levo
točka: 1,29; -1,53 | B | pod desno
točka: -1; 1,73 | P | nad levo
točka: 1,73; 1 | Q | desno
napis: 0; -0,55 | 80° | sredina
napis: -0,85; 1,2 | 40° | sredina
napis: 1,3; 0,55 | 40° | sredina
:::

:::premisli
As $P$ approaches the point $A$ along the major arc, the arm $PA$ gets shorter and shorter. What happens to the angle $\angle APB$, what does the arm $PA$ become when $P$ reaches $A$, and how large is then the angle between it and the chord $AB$? Predict, then check with the theorem.
---
The angle stays $40^\circ$. The arm $PA$ gets shorter and shorter, and its direction approaches the tangent at the point $A$. The size of the angle is always half of the same central angle $80^\circ$. When $P$ reaches $A$, the angle between the tangent and the chord $AB$ also measures $40^\circ$.
:::

**Three consequences.**

1. All inscribed angles on the same arc are equal. Maja sets the fan once for all positions of the tube.
2. **Thales' theorem:** if $AB$ is a diameter, $\omega = 180^\circ$, so the inscribed angle is $90^\circ$.
3. A point $R$ on the minor arc sees the chord at the angle $180^\circ - \varphi$. This is because this angle stands on the major arc, whose central angle is $360^\circ - \omega$, and half of this is $180^\circ - \varphi$. For Maja's track: $180^\circ - 40^\circ = 140^\circ$.

In the simulation below, “Inscribed and central angle”, move the vertex of the inscribed angle along the circle. Watch how the angle does not change until the vertex passes to the other arc; then it jumps to $180^\circ - \varphi$.

**Cyclic quadrilateral.** A quadrilateral $ABCD$ that has all four vertices on the same circle is **cyclic**. The interior angle $\alpha$ at $A$ and $\gamma$ at $C$ are inscribed angles on two different arcs $BD$: each stands on the arc that does not contain its vertex. Together the arcs make up the whole circle. Their central angles add up to $360^\circ$, so in a cyclic quadrilateral we have

$$\alpha + \gamma = 180^\circ$$

and likewise $\beta + \delta = 180^\circ$.

**Conditions for being cyclic.** In competitions the converse is more important: when may we conclude that four points lie on a circle? A convex quadrilateral $ABCD$ is cyclic exactly when any one of these conditions holds (so in a cyclic quadrilateral all three hold):

1. Opposite angles add up to $180^\circ$.
2. The exterior angle at one vertex is equal to the interior angle at the opposite vertex.
3. A side is seen from the other two vertices at the same angle, for example $\angle ACB = \angle ADB$, where $C$ and $D$ lie on the same side of the line $AB$.

Condition 2 is just condition 1 written differently. Condition 3 is the converse of the first consequence. In condition 3 the Thales case is especially useful: two right angles over the same line segment mean a circle with this segment as its diameter.

:::premisli
Why is every rectangle cyclic, but a rhombus that is not a square is not?
---
For a rectangle $\alpha + \gamma = 90^\circ + 90^\circ = 180^\circ$. In a rhombus opposite angles are equal, $\alpha = \gamma$. A sum of $180^\circ$ would mean $\alpha = 90^\circ$, so a square.
:::

**The strategy of angle chasing.** Label one unknown angle with a letter. Look for sets of four points on a circle and carry angles over along chords: angles over the same chord from the same side are equal, from opposite sides they add up to $180^\circ$. When you see two right angles over the same line segment, draw the circle, even if the problem does not mention it.

## Rešeni primeri

### Example 1 (easier): a fan of rays

In another CT scanner the edges of the detector $A$ and $B$ lie on the track so that the central angle $\angle AOB$ measures $110^\circ$. At what angle is the detector seen from a tube position $P$ on the major arc? And from a point $R$ on the minor arc?

**Podatki:** $\omega = 110^\circ$, $P$ on the major arc, $R$ on the minor arc
**Iščemo:** $\angle APB$ and $\angle ARB$

:::formula
$\varphi = \dfrac{\omega}{2}$; on the other arc $180^\circ - \varphi$
:::

**Rešitev:**

1. From the position $P$ this is the inscribed angle on the minor arc: $\varphi = \frac{110^\circ}{2} = 55^\circ$.
2. The quadrilateral $APBR$ is cyclic, and $P$ and $R$ are opposite vertices, so $\angle ARB = 180^\circ - 55^\circ = 125^\circ$.
3. Answer: the fan should be $55^\circ$ wide, and from a point on the minor arc the detector would be seen at an angle of $125^\circ$.

### Example 2: angles travel along chords

The quadrilateral $ABCD$ is cyclic. We know that $\angle BAC = 35^\circ$, $\angle CAD = 40^\circ$ and $\angle ACD = 55^\circ$. Calculate $\angle ABC$ and $\angle BCD$.

**Podatki:** $ABCD$ cyclic, $\angle BAC = 35^\circ$, $\angle CAD = 40^\circ$, $\angle ACD = 55^\circ$
**Iščemo:** $\angle ABC$ and $\angle BCD$

:::formula
Inscribed angles over the same chord from the same side are equal; $\alpha + \gamma = 180^\circ$
:::

**Rešitev:**

1. The diagonal $AC$ divides the angle at $A$: $\angle BAD = 35^\circ + 40^\circ = 75^\circ$.
2. The angle at $C$ is opposite the angle at $A$: $\angle BCD = 180^\circ - 75^\circ = 105^\circ$.
3. The angles $\angle ABD$ and $\angle ACD$ are inscribed angles over the chord $AD$, with $B$ and $C$ on the same side, so $\angle ABD = 55^\circ$.
4. The angles $\angle DBC$ and $\angle DAC$ are inscribed angles over the chord $DC$, with $A$ and $B$ on the same side, so $\angle DBC = 40^\circ$.
5. We add: $\angle ABC = 55^\circ + 40^\circ = 95^\circ$.
6. Check: $\angle ADC = 180^\circ - 95^\circ = 85^\circ$, and in the triangle $ACD$ we have $40^\circ + 55^\circ + 85^\circ = 180^\circ$.
7. Answer: $\angle ABC = 95^\circ$ and $\angle BCD = 105^\circ$.

### Example 3 (harder): the altitudes of a triangle

In an acute triangle $ABC$ we have $\angle BAC = 58^\circ$ and $\angle ABC = 70^\circ$. The point $D$ is the foot of the altitude from $A$, the point $E$ the foot of the altitude from $B$, and $H$ the orthocentre. Calculate $\angle CDE$, $\angle AHB$ and $\angle CED$.

**Podatki:** an acute triangle $ABC$, $\angle BAC = 58^\circ$, $\angle ABC = 70^\circ$, $AD \perp BC$, $BE \perp AC$, $H$ the intersection of the altitudes
**Iščemo:** $\angle CDE$, $\angle AHB$, $\angle CED$

:::formula
Thales' theorem (a right angle over $AB$ means a circle with diameter $AB$); conditions 1 and 2 for being cyclic
:::

**Rešitev:**

1. The angles $\angle ADB$ and $\angle AEB$ are right angles. The points $D$ and $E$ see the line segment $AB$ at a right angle, so they lie on the circle with diameter $AB$. The quadrilateral $ABDE$ is cyclic.
2. $\angle CDE$ is the exterior angle of the quadrilateral $ABDE$ at $D$. The opposite vertex is $A$, so by condition 2 we have $\angle CDE = \angle BAC = 58^\circ$.
3. The third angle of the triangle: $\angle ACB = 180^\circ - 58^\circ - 70^\circ = 52^\circ$.
4. The quadrilateral $CDHE$ has right angles at $D$ and $E$, which add up to $180^\circ$, so it is cyclic. The angle at $H$ is opposite the angle at $C$: $\angle DHE = 180^\circ - 52^\circ = 128^\circ$.
5. $\angle AHB$ and $\angle DHE$ are vertically opposite angles, so $\angle AHB = 128^\circ$.
6. Calculate the angle $\angle CED$ yourself.

:::premisli
How large is $\angle CED$, and why? Use the same quadrilateral as in step 2.
---
$\angle CED$ is the exterior angle of the quadrilateral $ABDE$ at $E$. The opposite vertex is $B$, so $\angle CED = \angle ABC = 70^\circ$. Check in the triangle $CDE$: $58^\circ + 70^\circ + 52^\circ = 180^\circ$. The triangle $CDE$ has the same angles as $ABC$, only at different vertices.
:::

## Pogoste napake

- **The inscribed angle equal to the central one.** For $\omega = 140^\circ$ some people also write $\varphi = 140^\circ$, or double it. The inscribed angle is *half*: $70^\circ$. A sketch helps: the centre is closer to the chord than the vertex on the circle, so it sees the chord at a larger angle.
- **The wrong arc.** A vertex on the minor arc sees the chord not at $\frac{\omega}{2}$ but at $180^\circ - \frac{\omega}{2}$. Before calculating, check whether the vertex and the centre are on the same side of the chord.
- **Adjacent angles instead of opposite ones.** In a cyclic quadrilateral with $\alpha = 80^\circ$ it is not necessarily true that $\beta = 100^\circ$; that would hold for a parallelogram, or along a leg of a trapezium. Only $\gamma = 100^\circ$ is certain.
- **Equal angles from different sides.** Condition 3 requires $C$ and $D$ to lie on the same side of the line $AB$. If they lie on different sides, the angles $\angle ACB$ and $\angle ADB$ add up to $180^\circ$.
- **Cyclic because of the picture.** “In the picture they look as if they lie on a circle” is not a proof. Before you use the properties of a cyclic quadrilateral, prove that it is cyclic with one of the conditions.

## Povzetek

- A central angle $\omega$ has its vertex at the centre, an inscribed angle $\varphi$ on the circle; on the same arc we have $\varphi = \frac{\omega}{2}$.
- All inscribed angles on the same arc are equal; a vertex on the other arc sees the chord at $180^\circ - \varphi$.
- Thales' theorem: an inscribed angle over a diameter is $90^\circ$.
- A cyclic quadrilateral has all its vertices on a circle; opposite angles add up to $180^\circ$.
- Conditions for being cyclic: opposite angles add up to $180^\circ$; an exterior angle equals the opposite interior angle; a side is seen from the other two vertices at the same angle (from the same side).
- Two right angles over the same line segment give a circle that has this segment as its diameter, e.g. for the feet of altitudes.

## Drugače: Z analogijo

Think of a footballer shooting at a goal. The posts are $A$ and $B$, and the **shooting angle** is the angle at which the player sees the opening of the goal.

- All the points on an arc of a circle through both posts have the same shooting angle. The player can run along this arc and the goal “stays the same size”.
- Anyone who steps inside this circle sees the goal at a larger angle; anyone who steps outside, at a smaller one.

The second bullet point is the heart of condition 3. If the side $AB$ is seen at the same angle from $C$ and $D$, then $D$ can be neither inside nor outside the circle through $A$, $B$, $C$: it must be on it. The comparison has a limit: a pitch is a plane on one side of the goal, but a circle also has another arc, where the angle is $180^\circ - \varphi$.

## Drugače: Bolj natančno

**Proof of condition 1.** Let $\beta + \delta = 180^\circ$. Draw the circle through $A$, $B$, $C$. The line $AD$ meets it again at the point $D'$ on the arc that does not contain $B$. The quadrilateral $ABCD'$ is cyclic, so $\angle AD'C = 180^\circ - \beta = \delta$. If $D \ne D'$, then one of the angles $\angle ADC$ and $\angle AD'C$ would be an exterior angle of the triangle $CDD'$ and therefore strictly larger than the other. This contradicts their equality, so $D = D'$.

**The angle between a chord and a tangent.** When the vertex of an inscribed angle slides to the endpoint $A$, the arm $PA$ becomes a tangent. So the angle between the tangent at $A$ and the chord $AB$ is equal to the inscribed angle over the chord $AB$ from the other side. In competitions you use it as “an inscribed angle with its vertex at an endpoint of the chord”.

**Convexity.** The conditions are written for a convex quadrilateral with vertices in the order $A$, $B$, $C$, $D$. For points in another order, first find out whether the points are on the same side or on different sides of the line; this decides whether you are looking for equal angles or for angles with the sum $180^\circ$.

## Preveri se

? Which quadrilateral is the odd one out because it is **not necessarily** cyclic?
- a square
~ A square has all right angles, and opposite ones add up to $180^\circ$.
- an isosceles trapezium
~ The angles along the same base are equal, and the angles along a leg add up to $180^\circ$. So the sum of opposite angles is also $180^\circ$: the trapezium is cyclic.
+ a rhombus
- a rectangle
~ All the angles are right angles, $90^\circ + 90^\circ = 180^\circ$.
> A rhombus with an angle of $60^\circ$ has opposite angles $60^\circ$ and $60^\circ$, their sum is $120^\circ$, so it is not cyclic. Only a rhombus that is a square is cyclic.

? In the picture $O$ is the centre of the circle and $\angle AOB = 140^\circ$. The point $P$ lies on the major arc. How many degrees does $\angle APB$ measure?
:::risba skica
opis: A circle with centre O. The points A and B are slightly below the centre, and the dashed radii OA and OB form an angle of 140°. The point P is at the top on the major arc and is joined to A and B; the angle at P is marked with a question mark.
območje: -2,8; -2,6 .. 2,8; 2,6
enota: 50
krog: 0; 0 | 2 | siva
črta: -1,88; -0,68 -> 0; 0 -> 1,88; -0,68 | modra črtkano
črta: -1,88; -0,68 -> -0,35; 1,97 -> 1,88; -0,68 | oranžna
točka: 0; 0 | O | nad
točka: -1,88; -0,68 | A | levo
točka: 1,88; -0,68 | B | desno
točka: -0,35; 1,97 | P | nad
napis: 0; -0,5 | 140° | sredina
napis: -0,28; 1,45 | ? | sredina
:::
= 70
~ 140 | This is the central angle. The inscribed angle is half of it.
~ 110 | This is how a point on the minor arc sees the chord, $180^\circ - 70^\circ$. But the point $P$ is on the major arc.
~ 35 | You took half twice. The inscribed angle is half of the central one, not a quarter.
> $\varphi = \frac{140^\circ}{2} = 70^\circ$.

? We move the point $P$ along the major arc $AB$, while the points $A$ and $B$ stay still. What happens to the angle $\angle APB$?
- It increases as $P$ approaches the point $A$.
~ The arm $PA$ gets shorter, but the size of an angle does not depend on the length of its arms. The angle is always half of the same central angle.
- It is largest when $P$ lies on the perpendicular bisector of the chord $AB$.
~ The feeling “from the front I see the most” is not right here. All the points of the arc see the chord equally; only points inside the circle have a larger angle.
+ It stays the same, because it is always half of the same central angle $\angle AOB$.
> Cause: an inscribed angle depends only on the arc on which it stands, not on the position of the vertex on the other arc. Consequence: Maja sets the fan once for all positions of the tube.

? Luka is solving the problem: “$ABCD$ is cyclic, $\angle A = 80^\circ$, $\angle B = 70^\circ$. Calculate $\angle C$ and $\angle D$.” Which step is wrong?
Step 1: $A$ and $C$ are opposite, so $\angle C = 180^\circ - 80^\circ = 100^\circ$.
Step 2: $A$ and $D$ add up to $180^\circ$, so $\angle D = 100^\circ$.
Step 3: the sum of the angles of a quadrilateral is $360^\circ$.
- Step 1
~ $A$ and $C$ really are opposite, and the sum $180^\circ$ is correct.
+ Step 2
- Step 3
~ The sum of the interior angles is $360^\circ$ in every convex quadrilateral.
- No step is wrong.
~ A check reveals the mistake: $80^\circ + 70^\circ + 100^\circ + 100^\circ = 350^\circ$, not $360^\circ$.
> $A$ and $D$ are adjacent angles. The angle opposite the angle $D$ is the angle $B$, so $\angle D = 180^\circ - 70^\circ = 110^\circ$.

? Put in order the steps of the proof that $\angle APB$ is half of $\angle AOB$ when $PA$ is a diameter.
1. We draw the radius $OB$, which is as long as $OP$.
2. The triangle $OPB$ is isosceles, so $\angle OPB = \angle OBP$.
3. $\angle AOB$ is an exterior angle of the triangle $OPB$, so the sum of these two equal angles.
4. So $\angle AOB$ is twice as large as $\angle OPB$, which is the same angle as $\angle APB$.
> Without equal radii there is no isosceles triangle, and without it we do not know that the two non-adjacent angles are equal; only then does the exterior angle add them up.

<<RACUN
vrednost: 80/2 | 40
vrednost: 180-40 | 140
vrednost: 110/2 | 55
vrednost: 180-55 | 125
vrednost: 35+40 | 75
vrednost: 180-75 | 105
vrednost: 55+40 | 95
vrednost: 180-95 | 85
vrednost: 40+55+85 | 180
vrednost: 180-58-70 | 52
vrednost: 180-52 | 128
vrednost: 58+70+52 | 180
vrednost: 140/2 | 70
vrednost: 180-70 | 110
vrednost: 80+70+100+100 | 350
>>

:::simboli
\varphi | inscribed angle | \varphi = \frac{\omega}{2} | ^\circ | vertex on the circle
\omega | central angle | | ^\circ | vertex at the centre $O$
\alpha | interior angle at the vertex $A$ | | ^\circ |
\beta | interior angle at the vertex $B$ | | ^\circ |
\gamma | interior angle at the vertex $C$ | | ^\circ | in a cyclic quadrilateral $\gamma = 180^\circ - \alpha$
\delta | interior angle at the vertex $D$ | | ^\circ |
A, B | endpoints of the chord $AB$ (vertices of the quadrilateral or triangle) | | |
:::
