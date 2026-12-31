---
izvirnik: aae04b00a335
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Do an experiment. Cut three strips out of cardboard, $6\,\text{cm}$, $8\,\text{cm}$ and $10\,\text{cm}$ long. Join their ends with paper fasteners to make a triangle and stand it upright: you get a simple phone stand. Try to squeeze it into a different shape. It cannot be done: a triangle made of three strips is **rigid**. Ask a classmate to make their own from strips of the same lengths. Place one on top of the other: they cover each other exactly.

Then try with strips of $3\,\text{cm}$, $4\,\text{cm}$ and $8\,\text{cm}$. The ends of the shorter strips do not meet, so there is no triangle.

Two questions follow from the experiment. How many measurements, and which ones, must you send your classmate in a message so that they make exactly the same stand? And when does a triangle with given measurements exist at all? The answers come from the **congruence conditions**, and with them you can also **construct** a triangle accurately with a ruler and compasses.

## Razlaga

**1. Three angles against three sides.** From the lesson on interior angles you know that $\alpha + \beta + \gamma = 180^\circ$. If you send your classmate only the angles, for example $90^\circ$, $60^\circ$ and $30^\circ$, their stand will have the same shape, but it may be half the size or twice as big. The angles determine the shape but not the size. Three sides, as the experiment showed, determine both.

:::premisli
A classmate sends you two sides, $8\,\text{cm}$ and $10\,\text{cm}$, but not the third. Predict: can you make exactly their stand from this?
---
No. You can join the strips at different angles and each time you get a different triangle. One more piece of data is missing: the third side or the angle between the strips.
:::

**2. Congruent triangles.** Triangles that cover each other exactly (possibly after a translation, rotation or reflection) are **congruent**. We write $\triangle ABC \cong \triangle A'B'C'$. Congruent triangles have corresponding sides of equal length and corresponding angles of equal size. **Corresponding** ones are those that coincide when the triangles cover each other. We use this labelling: side $a$ lies **opposite** vertex $A$, so $a = BC$, $b = AC$, $c = AB$.

**3. The congruence conditions.** There is no need to compare all six measurements. Three are enough, if they are the right ones:

| condition | the triangles agree in … | example |
|---|---|---|
| **SSS** | all three sides | $a$, $b$, $c$ |
| **SAS** | two sides and the angle **between them** | $b$, $c$, $\alpha$ |
| **ASA** | a side and **both angles next to it** | $c$, $\alpha$, $\beta$ |
| **SSA** | two sides and the angle **opposite the longer one** | $a$, $b$, $\alpha$; $a > b$ |

These three pieces of data **determine** a triangle: every triangle you construct from them is congruent to all the others. Three angles are not among the conditions.

**4. An angle between the sides or opposite.** The conditions SAS and SSA are similar, but they differ in the position of the angle. In SAS the angle lies between the given sides and fixes the distance between their ends exactly. In SSA the angle lies opposite one of the sides. If that side is shorter than the other, there can be **two different** triangles (the picture in the section “Another way: In a picture”). That is why the angle must be opposite the longer side.

**5. When a triangle exists.** You already know the condition for the angles: two given angles together measure less than $180^\circ$. For the sides the **triangle inequality** holds: the two shorter sides together are longer than the longest. For the strips in the experiment $3 + 4 = 7 < 8$, so they do not meet. With $c$ as the longest side:

$$a + b > c$$

The SSS construction shows why this is so. Vertex $C$ is at distance $b$ from $A$ and at distance $a$ from $B$. So it lies both on the circle around $A$ with radius $b$ and on the circle around $B$ with radius $a$:

:::risba skica
opis: Line segment AB of length 6. Around A there is a dashed circle with radius 4, around B a dashed circle with radius 5. The circles intersect at the point C above the line segment and at the point C' below it. Triangle ABC is drawn with solid lines.
območje: -4,5; -5,5 .. 11,5; 5,5
enota: 19
krog: 0; 0 | 4 | črtkano siva
krog: 6; 0 | 5 | črtkano siva
lik: 0; 0 -> 6; 0 -> 2,25; 3,31 | modra zaprto
točka: 0; 0 | A | levo
točka: 6; 0 | B | desno
točka: 2,25; 3,31 | C | nad
točka: 2,25; -3,31 | C' | pod
napis: 3; 0 | c = 6 | pod
:::

If $a + b$ is too small compared with $c$, the circles do not reach each other, they do not intersect and there is no triangle.

:::premisli
Two sides measure $3\,\text{cm}$ and $4\,\text{cm}$. Predict how long the third can be.
---
More than $4 - 3 = 1\,\text{cm}$ and less than $3 + 4 = 7\,\text{cm}$. At $7\,\text{cm}$ or more, $3 + 4$ is too little for the shorter sides to meet above the longest. At $1\,\text{cm}$ or less, the longest side is $4\,\text{cm}$, and the shorter ones together measure at most $1 + 3 = 4\,\text{cm}$, which is too little. At exactly $1\,\text{cm}$ or $7\,\text{cm}$ the “triangle” flattens into a line segment.
:::

**6. An angle that is not next to the given side.** If $c$, $\alpha$ and $\gamma$ are given, you cannot draw the angle $\gamma$ on line segment $AB$, because it lies opposite it. First work out the third angle:

$$\beta = 180^\circ - \alpha - \gamma$$

Then you have the side $c$ and both angles next to it, $\alpha$ and $\beta$, and you use the ASA condition.

**7. The construction procedure.** 1) **Sketch:** draw the triangle freehand, with the vertices $A$, $B$, $C$ anticlockwise, and highlight the given data. 2) **Analysis:** which condition applies and which side you start with. 3) **Existence:** the triangle inequality or the sum of the angles. 4) **Description** of the steps. 5) **Construction** with a sharp pencil, a ruler and compasses; do not rub out the construction lines. 6) **Discussion:** how many solutions the problem has. The triangle on the other side of the given side is congruent to the first, so data that satisfy a congruence condition have a single solution.

**8. Angles with compasses.** An angle of $60^\circ$: around the vertex draw an arc that crosses the arm at the point $T$; around $T$ draw another arc with the same radius. The ray through the intersection of the arcs makes $60^\circ$ with the arm, because the vertex, $T$ and the intersection form an equilateral triangle. By bisecting you get $30^\circ$ from $60^\circ$ and $45^\circ$ from a right angle.

In the simulation below (“Constructing triangles”), choose the SSS construction and shorten one side. Watch at what length the arcs stop intersecting.

## Rešeni primeri

### Example 1: where is the phone

The mobile network transmitters $A$ and $B$ are $6\,\text{km}$ apart. From the signal, the network estimates that a phone is $4\,\text{km}$ from $A$ and $5\,\text{km}$ from $B$. On a map where $1\,\text{cm}$ means $1\,\text{km}$, construct where the phone can be.

**Podatki:** $AB = 6\,\text{km}$, $AC = 4\,\text{km}$, $BC = 5\,\text{km}$, scale $1\,\text{cm}$ for $1\,\text{km}$; on the map $c = 6\,\text{cm}$, $b = 4\,\text{cm}$, $a = 5\,\text{cm}$ (the phone is vertex $C$)
**Iščemo:** the position of vertex $C$ (SSS condition)

:::formula
Triangle inequality: $a + b > c$, where $c$ is the longest side.
:::

**Rešitev:**

1. Existence: the longest is $c = 6\,\text{cm}$, $a + b = 5 + 4 = 9\,\text{cm} > 6\,\text{cm}$. The triangle exists.
2. We draw $AB = 6\,\text{cm}$.
3. Around $A$ we draw an arc with radius $b = 4\,\text{cm}$, because $b = AC$.
4. Around $B$ we draw an arc with radius $a = 5\,\text{cm}$, because $a = BC$.
5. The arcs intersect at two points, $C$ above the line segment and $C'$ below it. Triangles $ABC$ and $ABC'$ are congruent (mirror images).
6. Answer: by SSS there is only one triangle, but the phone can be in two places, mirror images of each other in $AB$. To find out which one, the network needs a third transmitter.

### Example 2: two sides and the angle between them

Construct triangle $ABC$ with $b = 4\,\text{cm}$, $c = 5\,\text{cm}$ and $\alpha = 60^\circ$. Construct the angle with compasses.

**Podatki:** $b = 4\,\text{cm}$, $c = 5\,\text{cm}$, $\alpha = 60^\circ$; the angle with compasses
**Iščemo:** the construction of triangle $ABC$

:::formula
The SAS condition: the angle $\alpha$ is at $A$, between the sides $b = AC$ and $c = AB$.
:::

**Rešitev:**

1. Analysis: the angle $\alpha$ lies at $A$, where $b$ and $c$ meet, so it is between the given sides. This is the SAS condition, and there is one solution.
2. We draw $c = AB = 5\,\text{cm}$.
3. At $A$ we construct $60^\circ$: an arc around $A$ crosses $AB$ at $T$, and an arc with the same radius around $T$ crosses the first arc at $S$. The ray $AS$ is the arm of the angle.
4. On the arm we mark off $b = 4\,\text{cm}$ from $A$ and get $C$. We join $C$ to $B$.
5. Answer: we get one triangle; by measuring, $a \approx 4.6\,\text{cm}$.

### Example 3: an angle opposite the given side

Construct triangle $ABC$ with $c = 6\,\text{cm}$, $\alpha = 45^\circ$ and $\gamma = 75^\circ$. Construct the angles with compasses.

**Podatki:** $c = 6\,\text{cm}$, $\alpha = 45^\circ$, $\gamma = 75^\circ$; the angles with compasses
**Iščemo:** the angle $\beta$ and the construction of triangle $ABC$

:::formula
$\beta = 180^\circ - \alpha - \gamma$, then the ASA condition ($c$, $\alpha$, $\beta$).
:::

**Rešitev:**

1. Analysis: next to the side $c = AB$ lie $\alpha$ (at $A$) and $\beta$ (at $B$). The angle $\gamma$ is opposite $c$, so we cannot draw it on $AB$.
2. We draw $AB = 6\,\text{cm}$.
3. At $A$ we construct a perpendicular to $AB$ and bisect the right angle: we get the arm of the $45^\circ$ angle.
4. Work out $\beta$, check existence and finish the construction, then compare:

:::premisli
What is $\beta$, and how do you finish the triangle?
---
$\beta = 180^\circ - 45^\circ - 75^\circ = 60^\circ$. As $\alpha + \beta = 105^\circ < 180^\circ$, the triangle exists. At $B$ you construct $60^\circ$ on the same side of $AB$; the arms intersect at $C$. Check with a protractor: the angle at $C$ measures $75^\circ$. You also measure $a \approx 4.4\,\text{cm}$ and $b \approx 5.4\,\text{cm}$.
:::

## Pogoste napake

- **A side in the wrong place.** In SSS a pupil draws an arc around $A$ with radius $a$, because $a$ is “at” the letter $A$. The side $a$ lies opposite $A$: $a = BC$. The arc around $A$ has radius $b$, the one around $B$ radius $a$.
- **The angle is not between the given sides.** With $b$, $c$, $\alpha$ a pupil draws $\alpha$ at $B$. The angle $\alpha$ is always at $A$, where $b$ and $c$ meet. A sketch with the data helps.
- **A triangle that does not exist.** A pupil draws with sides $3$, $4$ and $8\,\text{cm}$, and the arcs do not intersect. They did not check that $3 + 4 = 7 < 8$. Check before you draw.
- **An angle opposite the side drawn next to it.** With $c$, $\alpha$, $\gamma$ a pupil draws $\gamma$ at $B$. First work out $\beta = 180^\circ - \alpha - \gamma$, then use ASA.
- **Three angles as enough data.** A pupil thinks that the angles $50^\circ$, $60^\circ$, $70^\circ$ determine one triangle, because there are three pieces of data. Without a side there are infinitely many such triangles, of different sizes.

## Povzetek

- Congruent triangles cover each other exactly: $\triangle ABC \cong \triangle A'B'C'$.
- The congruence conditions: SSS; SAS (the angle between the sides); ASA (both angles next to the side); SSA (the angle opposite the longer side). Three angles do not determine a triangle.
- The side $a$ lies opposite vertex $A$: $a = BC$, $b = AC$, $c = AB$.
- Existence: the two shorter sides together longer than the longest; two angles together less than $180^\circ$.
- An angle opposite the given side: first $\beta = 180^\circ - \alpha - \gamma$, then ASA.
- Procedure: sketch, analysis, existence, description, construction, discussion.

## Drugače: Na sliki

Why does the angle in SSA lie opposite the **longer** side? Let us take $c = 6\,\text{cm}$, $\alpha = 30^\circ$ and $a = 4\,\text{cm}$, which is shorter than $c$. At $A$ we draw an angle of $30^\circ$, and around $B$ a circle with radius $a$:

:::risba skica
opis: Line segment AB of length 6, from A a ray at an angle of 30 degrees. Around B a dashed circle with radius 4 crosses the ray at two points, C₁ closer to A and C₂ further from A. Both points are joined to B by a line segment.
območje: -1; -4,5 .. 10,5; 6
enota: 26
krog: 6; 0 | 4 | črtkano siva
črta: 0; 0 -> 6; 0 | debelo
črta: 0; 0 -> 9,5; 5,48 | modra
črta: 6; 0 -> 2,21; 1,28 | oranžna
črta: 6; 0 -> 6,79; 3,92 | oranžna
točka: 0; 0 | A | levo
točka: 6; 0 | B | pod
točka: 2,21; 1,28 | C_1 | nad
točka: 6,79; 3,92 | C_2 | levo
napis: 1,3; 0,35 | 30° | desno
:::

The circle crosses the arm at **two** points. Triangles $ABC_1$ and $ABC_2$ have the same three pieces of data but are not congruent: the angle at $C_1$ is obtuse, while the one at $C_2$ is acute. If $a$ is longer than $c$, for example $7\,\text{cm}$, the circle crosses the arm at only one point and there is a single triangle. If $a$ is shorter than $3\,\text{cm}$, which is the distance of $B$ from the arm, the circle does not reach the arm and there is no triangle.

## Drugače: Iz vsakdanjega življenja

The phone stand from the experiment stays firm, because a triangle with three given sides is rigid (the SSS condition). A frame made of four strips tilts easily. That is why roof trusses, cranes, bridges and bicycle frames are built from triangles.

A folding tablet stand has two legs of fixed length and a hinge between them. When you set the hinge to a chosen angle, the distance between the ends of the legs is exactly determined: this is the SAS condition. The same angle always gives the same distance, so the stand stands in the same way every time.

The ASA condition is used by surveyors and sailors: they know the distance between two points, and from both they measure the angle towards a distant tower. This tells them where the tower stands without going there.

## Preveri se

? The given data are marked in the sketch. Which condition was used to determine the triangle?
:::risba skica
opis: Triangle ABC. The side AB is labelled c = 5 cm, the side AC b = 4 cm, and the angle at vertex A 60 degrees. No other data are marked.
območje: -1,5; -1 .. 6; 4,2
enota: 40
lik: 0; 0 -> 5; 0 -> 2; 3,46 | modra zaprto
točka: 0; 0 | A | levo
točka: 5; 0 | B | desno
točka: 2; 3,46 | C | nad
napis: 2,5; 0 | c = 5 cm | pod
napis: 1; 1,9 | b = 4 cm | levo
napis: 0,6; 0,3 | 60° | desno
:::
- SSS
~ The third side is not given; an angle is given instead.
+ SAS
- ASA
~ In ASA one side and the two angles next to it are given. Here two sides and one angle are given.
- SSA
~ In SSA the angle lies opposite one of the sides. The $60^\circ$ angle is at $A$, where both given sides meet, so it is between them.
> The angle $\alpha = 60^\circ$ lies at vertex $A$, between the sides $b$ and $c$: this is the SAS condition.

? Construct a triangle with $b = 6\,\text{cm}$, $c = 8\,\text{cm}$ and $\alpha = 90^\circ$ (the stand from the experiment). Measure the side $a$.
= 10 cm | 0.2
~ 14 | You added the sides. By the triangle inequality $a$ is shorter than $b + c$.
~ 2 | That is the difference $c - b$. The side $a$ is longer than that.
> With a right angle between $6\,\text{cm}$ and $8\,\text{cm}$ you measure $a = 10\,\text{cm}$, which is exactly the third strip from the experiment: the same SAS data give the same triangle.

? Why do the angles $50^\circ$, $60^\circ$ and $70^\circ$ not determine a single triangle?
- Because their sum is not $180^\circ$.
~ Add them: $50^\circ + 60^\circ + 70^\circ = 180^\circ$, so such a triangle exists.
- Because a triangle with these angles is not possible.
~ The sum is $180^\circ$ and no angle is too large, so it exists.
+ Because triangles with these angles can have sides of different lengths.
- Because three pieces of data are never enough.
~ In SSS, SAS, ASA and SSA three of the right pieces of data are enough; they always include at least one side.
> The angles determine the shape, not the size. A triangle with these angles can be small or large, and they are not all congruent.

? Two sides of a triangle measure $4\,\text{cm}$ and $7\,\text{cm}$. What is the greatest possible length of the third in centimetres, if its length is a whole number of centimetres?
= 10 cm
~ 11 | At $4 + 7 = 11$ the triangle flattens into a line segment. The third side must be shorter than the sum.
~ 3 | That is the difference $7 - 4$, the lower limit. The question asks for the greatest length.
> The third side must be shorter than $4 + 7 = 11\,\text{cm}$, so the greatest whole-number length is $10\,\text{cm}$.

? The transmitters $A$ and $B$ are $8\,\text{km}$ apart. The network estimates that a phone is $3\,\text{km}$ from $A$ and $4\,\text{km}$ from $B$. What follows?
- The phone is in one of two places, mirror images of each other in $AB$.
~ This is true when the circles intersect. Here they do not, because $3 + 4 < 8$.
- The phone lies on line segment $AB$.
~ That would be the case if $3 + 4 = 8$. Here the sum is smaller.
+ There is no such position, one of the estimates is wrong.
- The phone is in exactly one place.
~ A single position would mean that the circles touch. They do not touch, because $3 + 4 < 8$.
> $3 + 4 = 7 < 8$: the circles around $A$ and $B$ do not intersect, so the triangle does not exist. The network has to measure the distance again.

:::simboli
A, B, C | vertices of the triangle | | |
a | side opposite vertex $A$ | | cm | $a = BC$
b | side opposite vertex $B$ | | cm | $b = AC$
c | side opposite vertex $C$ | | cm | $c = AB$; the longest in $a + b > c$
\alpha | interior angle at vertex $A$ | | °
\beta | interior angle at vertex $B$ | \beta = 180^\circ - \alpha - \gamma | °
\gamma | interior angle at vertex $C$ | | °
:::

<<RACUN
vrednost: 5+4 | 9
vrednost: 180-45-75 | 60
vrednost: 45+60 | 105
vrednost: sqrt(4^2+5^2-2*4*5*cos(60°)) | 4.6
vrednost: 6*sin(45°)/sin(75°) | 4.4
vrednost: 6*sin(60°)/sin(75°) | 5.4
vrednost: sqrt(6^2+8^2) | 10
vrednost: 3+4 | 7
vrednost: 4+7 | 11
vrednost: 7-4 | 3
vrednost: 50+60+70 | 180
vrednost: 6*sin(30°) | 3
>>
