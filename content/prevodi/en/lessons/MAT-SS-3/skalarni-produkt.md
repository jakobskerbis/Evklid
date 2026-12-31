---
izvirnik: cddba5ff233a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A hiker sets off from a car park along a level path: $5\,\mathrm{km}$ of walking, and the direction of the path makes an angle of $60^\circ$ with the direction north. The mountain hut stands exactly to the north. How far has she advanced towards the north? Not $5\,\mathrm{km}$, but only $2.5\,\mathrm{km}$.

A cyclist is riding east, while a wind with a speed of $20\,\mathrm{km/h}$ blows at an angle of $60^\circ$ to the direction of travel. How much of the wind really pushes him forwards? Again only half: $10\,\mathrm{km/h}$.

The situations seem to have nothing in common, but they hide the same question: **what part of one arrow points in the direction of the other?** The answer is given by the **dot product**. With it you calculate the angle between two directions on a map and check without a protractor whether two roads are perpendicular.

## Razlaga

**The shadow of an arrow.** Draw the vector $\vec a$ as a horizontal arrow. From the same starting point draw another vector $\vec b$ that makes an angle $\varphi$ with it. From the tip of $\vec b$ drop a perpendicular to the line on which $\vec a$ lies. The part of the line from the common starting point to the foot of the perpendicular is the **orthogonal projection** of $\vec b$ onto $\vec a$, a kind of shadow that $\vec b$ would cast with the sun exactly above the line.

The length of the shadow depends on the angle. For $\vec b$ of length $10$:

| angle $\varphi$ | $\cos\varphi$ | shadow | direction |
|---|---|---|---|
| $0^\circ$ | $1$ | $10$ | forwards |
| $60^\circ$ | $0.5$ | $5$ | forwards |
| $90^\circ$ | $0$ | $0$ | to a point |
| $120^\circ$ | $-0.5$ | $-5$ | backwards |
| $180^\circ$ | $-1$ | $-10$ | backwards |

At $0^\circ$ and $180^\circ$ the whole of $\vec b$ falls into the shadow. So the shadow is $|\vec b|\cos\varphi$. The sign tells you the direction: for an obtuse angle the shadow falls behind the starting point, so we count it as negative.

**The dot product.** We multiply the shadow by the length of $\vec a$ as well:

$$\vec a \cdot \vec b = |\vec a|\,|\vec b|\cos\varphi$$

Here $\varphi$ is the angle between the vectors when they have a **common starting point**, $0^\circ \le \varphi \le 180^\circ$. The result is not a vector but a number (a scalar), hence its other name, scalar product. We write a dot between the vectors.

:::premisli
Which of the three factors in the formula decides the sign of $\vec a \cdot \vec b$? So what sign does the product have if the vectors make an angle of $150^\circ$?
---
Negative. The cosine of an obtuse angle is negative, so the shadow falls backwards, while the lengths are positive.
:::

**Perpendicularity.** At $\varphi = 90^\circ$ the shadow shrinks to a point and $\cos 90^\circ = 0$. For non-zero vectors we have:

$$\vec a \perp \vec b \iff \vec a \cdot \vec b = 0$$

So from the sign of the dot product you can read off the type of angle straight away: positive means an acute angle, zero a right angle, negative an obtuse angle.

The same holds in space. Two lines are perpendicular when the vectors in their directions are perpendicular, even if they are skew and do not intersect. A line is perpendicular to a plane when the vector in its direction is perpendicular to two non-collinear vectors of that plane.

**Calculating with components.** On a map you usually know the components, not the angles. Then you calculate without the angle:

$$\vec a \cdot \vec b = a_x b_x + a_y b_y + a_z b_z$$

In a plane the last term drops out. Why is this true? The vectors of length $1$ in the directions of the $x$-axis and the $y$-axis are perpendicular. The product of each with itself is $1$, and their product with each other is $0$. Write $\vec a$ and $\vec b$ as a sum of parts along the axes and multiply term by term (we may do this, see the rules below). Only the pairs of parts in the same direction remain.

Check: $\vec a = (3, 0)$ and $\vec b = (2, 2)$ make an angle of $45^\circ$, $|\vec a| = 3$, $|\vec b| = 2\sqrt 2$. By the definition $3 \cdot 2\sqrt2 \cdot \frac{\sqrt2}{2} = 6$, by components $3 \cdot 2 + 0 \cdot 2 = 6$.

**The angle between vectors.** We turn the definition around and express the cosine:

$$\cos\varphi = \frac{\vec a \cdot \vec b}{|\vec a|\,|\vec b|}$$

You calculate the numerator with the components, the denominator with the lengths, and the angle with $\arccos$. A special case: $\vec a \cdot \vec a = |\vec a|^2$, because a vector makes an angle of $0^\circ$ with itself. This gives you the length from the components: $|\vec a| = \sqrt{a_x^2 + a_y^2}$.

For calculating we also have: $\vec a \cdot \vec b = \vec b \cdot \vec a$, $\vec a \cdot (\vec b + \vec c) = \vec a \cdot \vec b + \vec a \cdot \vec c$ and $(k\vec a) \cdot \vec b = k(\vec a \cdot \vec b)$.

**The cosine rule from the dot product.** In the triangle $ABC$ take the vectors from the vertex $C$: $\vec a = \overrightarrow{CB}$ and $\vec b = \overrightarrow{CA}$. Their lengths are the sides $a$ and $b$, and they make an angle $\gamma$. The third side is $\vec a - \vec b = \overrightarrow{AB}$ with length $c$. The square of the length is the dot product of the vector with itself:

$$|\vec a - \vec b|^2 = (\vec a - \vec b) \cdot (\vec a - \vec b)$$

$$(\vec a - \vec b) \cdot (\vec a - \vec b) = \vec a \cdot \vec a - 2\,\vec a \cdot \vec b + \vec b \cdot \vec b$$

We substitute $\vec a \cdot \vec a = a^2$, $\vec b \cdot \vec b = b^2$ and $\vec a \cdot \vec b = ab\cos\gamma$ and get the cosine rule:

$$c^2 = a^2 + b^2 - 2ab\cos\gamma$$

For $\gamma = 90^\circ$ the dot product is $0$ and Pythagoras' theorem remains. So the term $-2ab\cos\gamma$ is twice the dot product with a minus sign.

**Orthogonal projection of a line segment and of a vector.** The orthogonal projection of a point $T$ onto a line $p$ is the foot of the perpendicular from $T$ to $p$. The projection of a line segment $AB$ onto a line is the line segment $A'B'$ between the projections of its endpoints. If the line segment makes an acute angle $\varphi$ with the line, then $|A'B'| = |AB|\cos\varphi$. We project onto a plane in the same way, except that we drop the perpendicular to the plane. A stick of length $2\,\mathrm{m}$ that makes an angle of $60^\circ$ with the ground has the projection $2 \cdot 0.5 = 1\,\mathrm{m}$ on the ground.

We project the vector $\vec b$ onto the line on which $\vec a$ lies and get the vector $\vec b_a$. Its signed length is the shadow $|\vec b|\cos\varphi = \dfrac{\vec a \cdot \vec b}{|\vec a|}$, and its direction is given by the unit vector $\dfrac{\vec a}{|\vec a|}$. We multiply:

$$\vec b_a = \frac{\vec a \cdot \vec b}{|\vec a|^2}\,\vec a$$

For a negative product $\vec b_a$ points in the direction opposite to $\vec a$. For $\vec a = (4, 2)$ and $\vec b = (1, 3)$ we have $\vec a \cdot \vec b = 4 + 6 = 10$ and $|\vec a|^2 = 20$, so $\vec b_a = \frac{10}{20}(4, 2) = (2, 1)$:

:::risba skica
opis: Vectors a = (4, 2) and b = (1, 3) from the origin O. The grey dashed line is the line on which the vector a lies. From the tip of the vector b at the point (1, 3) a perpendicular goes to this line with its foot at the point (2, 1). The green arrow from O to (2, 1) is the orthogonal projection of the vector b onto a. The grey arrow from (2, 1) to (1, 3) is the remainder, perpendicular to a.
območje: -1,5; -1 .. 5,5; 4
enota: 40
mreža: da
črta: -1; -0,5 -> 5; 2,5 | siva črtkano
puščica: 0; 0 -> 4; 2 | | | modra
puščica: 0; 0 -> 1; 3 | b | levo | oranžna
puščica: 2; 1 -> 1; 3 | b − b_a | desno | siva
puščica: 0; 0 -> 2; 1 | b_a | pod | zelena
pravikot: 2; 1 | 0; 0 | 1; 3
napis: 3,4; 1,7 | a | pod | modra
točka: 0; 0 | O | levo
:::

The remainder $\vec b - \vec b_a = (-1, 2)$ is perpendicular to $\vec a$, since $4 \cdot (-1) + 2 \cdot 2 = 0$. So we have resolved the vector $\vec b$ into a part along $\vec a$ and a part perpendicular to it. We resolve a force in the same way: the part along the path moves the object, the perpendicular part does not.

In the simulation below (“Dot product and projection”) set $\vec a = (3, 1)$ and drag the tip of $\vec b$ until the dot product is $0$. Notice that the projection then disappears and that $\vec b$ stands perpendicular to $\vec a$.

:::premisli
You extend the vector $\vec b$ to three times its length; the direction stays. The dot product changes. Does the angle $\varphi$ that you calculate from the product change too? Predict using the formula for $\cos\varphi$.
---
The dot product triples, because the shadow triples. The angle stays the same: in the formula for $\cos\varphi$ the three appears in the numerator and in the denominator and cancels.
:::

## Rešeni primeri

### Example 1 (easier): from the lengths and the angle

Vectors with lengths $4$ and $5$ make an angle of $60^\circ$. Calculate their dot product.

**Podatki:** $|\vec a| = 4$, $|\vec b| = 5$, $\varphi = 60^\circ$
**Iščemo:** $\vec a \cdot \vec b$

:::formula
$\vec a \cdot \vec b = |\vec a|\,|\vec b|\cos\varphi$
:::

**Rešitev:**

1. Cosine of the angle: $\cos 60^\circ = 0.5$.
2. We substitute, because we know both lengths and the angle: $\vec a \cdot \vec b = 4 \cdot 5 \cdot 0.5 = 10$.
3. Answer: the dot product is $10$; it is positive because the angle is acute.

### Example 2: the angle between sections of a hike

On a map (coordinates in kilometres, $x$ towards the east, $y$ towards the north) a hiker walks the first section $\vec a = (3, 4)$, then the second section $\vec b = (5, -12)$. Through what angle did he turn relative to his previous direction, that is, what is the angle between the vectors?

**Podatki:** $\vec a = (3, 4)$, $\vec b = (5, -12)$
**Iščemo:** the angle $\varphi$ between $\vec a$ and $\vec b$

:::formula
$\cos\varphi = \dfrac{\vec a \cdot \vec b}{|\vec a|\,|\vec b|}$, $\quad \vec a \cdot \vec b = a_x b_x + a_y b_y$
:::

**Rešitev:**

1. Dot product by components: $3 \cdot 5 + 4 \cdot (-12) = 15 - 48 = -33$. The sign already tells us that the angle will be obtuse.
2. Lengths: $|\vec a| = \sqrt{9 + 16} = 5$, $|\vec b| = \sqrt{25 + 144} = 13$.
3. Cosine: $\cos\varphi = \dfrac{-33}{5 \cdot 13} = \dfrac{-33}{65} \approx -0.508$.
4. Angle: $\varphi = \arccos(-0.508) \approx 120.5^\circ$.
5. Answer: the directions of the sections make an angle of approximately $120.5^\circ$, so the hiker turned sharply, almost towards the south.

### Example 3 (harder): three places on a map

Three places lie at the points $A(1, 2)$, $B(5, 4)$ and $C(3, 8)$ (in kilometres). Do the roads $BA$ and $BC$ meet at a right angle in the place $B$? What is the angle of the triangle at $A$?

**Podatki:** $A(1, 2)$, $B(5, 4)$, $C(3, 8)$
**Iščemo:** whether the angle at $B$ is a right angle; the angle $\alpha$ at $A$

:::formula
The vectors of the angle with vertex $B$ start at $B$: $\overrightarrow{BA} = A - B$, $\overrightarrow{BC} = C - B$. Angle: $\cos\alpha = \dfrac{\overrightarrow{AB} \cdot \overrightarrow{AC}}{|\overrightarrow{AB}|\,|\overrightarrow{AC}|}$
:::

**Rešitev:**

1. Vectors from $B$: $\overrightarrow{BA} = (1 - 5,\ 2 - 4) = (-4, -2)$, $\overrightarrow{BC} = (3 - 5,\ 8 - 4) = (-2, 4)$.
2. Product: $(-4) \cdot (-2) + (-2) \cdot 4 = 8 - 8 = 0$. The roads are perpendicular, the angle at $B$ is $90^\circ$.
3. For the angle at $A$ we take the vectors that start at $A$: $\overrightarrow{AB} = (4, 2)$, $\overrightarrow{AC} = (2, 6)$.
4. Product: $4 \cdot 2 + 2 \cdot 6 = 8 + 12 = 20$. Lengths: $|\overrightarrow{AB}| = \sqrt{20}$, $|\overrightarrow{AC}| = \sqrt{40}$.
5. Cosine: $\cos\alpha = \dfrac{20}{\sqrt{20}\,\sqrt{40}} = \dfrac{20}{\sqrt{800}} \approx 0.707$, so $\alpha = 45^\circ$.
6. Answer: the roads at $B$ meet at a right angle, and the angle at $A$ measures $45^\circ$. The triangle is an isosceles right-angled triangle, since $|\overrightarrow{BA}| = |\overrightarrow{BC}| = \sqrt{20}$.

### Example 4: your turn

A road on a map runs in the direction $\vec c = (4, 3)$. We want to build a straight footpath from it in the direction $\vec p = (6, t)$, which must be perpendicular to the road. Determine $t$.

**Podatki:** $\vec c = (4, 3)$, $\vec p = (6, t)$, $\vec p \perp \vec c$
**Iščemo:** the number $t$

:::formula
$\vec c \perp \vec p \iff \vec c \cdot \vec p = 0$
:::

**Rešitev:**

1. We turn perpendicularity into an equation: $\vec c \cdot \vec p = 0$.
2. By components: $4 \cdot 6 + 3t = 0$, so $24 + 3t = 0$.
3. Solve the equation yourself, then check:

:::premisli
What is $t$? Check with the product as well.
---
$3t = -24$, so $t = -8$. Check: $4 \cdot 6 + 3 \cdot (-8) = 24 - 24 = 0$. The footpath has the direction $(6, -8)$.
:::

### Example 5: the length of a difference of vectors

The vectors $\vec a$ and $\vec b$ with lengths $3$ and $5$ make an angle of $120^\circ$. Calculate the length of the vector $\vec a - \vec b$, that is, the third side of the triangle determined by the vectors.

**Podatki:** $|\vec a| = 3$, $|\vec b| = 5$, $\varphi = 120^\circ$
**Iščemo:** $|\vec a - \vec b|$

:::formula
$|\vec a - \vec b|^2 = |\vec a|^2 - 2\,\vec a \cdot \vec b + |\vec b|^2$, $\quad \vec a \cdot \vec b = |\vec a|\,|\vec b|\cos\varphi$
:::

**Rešitev:**

1. Dot product: $\vec a \cdot \vec b = 3 \cdot 5 \cdot (-0.5) = -7.5$. The angle is obtuse: $\cos 120^\circ = -0.5$.
2. Square of the length: $|\vec a - \vec b|^2 = 9 - 2 \cdot (-7.5) + 25 = 49$. Minus times minus gives plus, so the side is longer than for a right angle.
3. Answer: $|\vec a - \vec b| = \sqrt{49} = 7$. The cosine rule gives the same for $\gamma = 120^\circ$.

### Example 6: towing a boat along a canal

We tow a boat in a canal from the bank with a rope. The canal runs in the direction $\vec a = (4, 3)$, and the force of the rope is $\vec F = (20, 90)\,\mathrm{N}$. What part of the force pulls the boat along the canal, and what part pulls it towards the bank?

**Podatki:** $\vec a = (4, 3)$, $\vec F = (20, 90)\,\mathrm{N}$
**Iščemo:** the orthogonal projection $\vec F_a$ of the force onto the direction of the canal, its length, and the perpendicular part $\vec F_\perp = \vec F - \vec F_a$

:::formula
$\vec F_a = \dfrac{\vec a \cdot \vec F}{|\vec a|^2}\,\vec a$, $\quad |\vec F_a| = \dfrac{\vec a \cdot \vec F}{|\vec a|}$, $\quad \vec F_\perp = \vec F - \vec F_a$
:::

**Rešitev:**

1. Dot product: $\vec a \cdot \vec F = 4 \cdot 20 + 3 \cdot 90 = 350$. It is positive, so the rope pulls forwards along the canal.
2. Length of the direction: $|\vec a|^2 = 4^2 + 3^2 = 25$, so $|\vec a| = 5$.
3. Projection: $\vec F_a = \frac{350}{25}\,(4, 3) = 14 \cdot (4, 3) = (56, 42)\,\mathrm{N}$. Its length is $\frac{350}{5} = 70\,\mathrm{N}$.
4. Perpendicular part: $\vec F_\perp = (20 - 56,\ 90 - 42) = (-36, 48)\,\mathrm{N}$, its length is $\sqrt{36^2 + 48^2} = 60\,\mathrm{N}$.
5. Check: $4 \cdot (-36) + 3 \cdot 48 = 0$, so the part really is perpendicular to the canal. Also $70^2 + 60^2 = 8500 = 20^2 + 90^2$.
6. Answer: $70\,\mathrm{N}$ of the force pulls along the canal, while $60\,\mathrm{N}$ pulls the boat towards the bank. The helmsman has to balance this part with the rudder.

## Pogoste napake

- **You write the result as a vector.** Anyone who calculates $(3, 4) \cdot (5, -12) = (15, -48)$ has multiplied the components but has not added them. The dot product is a single number: $15 + (-48) = -33$.
- **An angle from wrongly placed vectors.** For the angle of a triangle with vertex $B$ someone takes $\overrightarrow{AB}$ and $\overrightarrow{BC}$, because they “follow in order”. These vectors do not have a common starting point, so you get $180^\circ - \beta$. Both vectors should start from the vertex of the angle: $\overrightarrow{BA}$ and $\overrightarrow{BC}$.
- **A negative product is a mistake.** A negative result is not a sign of a wrong calculation and does not mean a negative angle. It means an obtuse angle, because the cosine of an obtuse angle is negative.
- **Forgotten division by the lengths.** If you write $\cos\varphi = \vec a \cdot \vec b$, you often get a number greater than $1$, and $\arccos$ does not exist. The dot product also contains both lengths, so you have to remove them by dividing.
- **Length of the projection with $|\vec a|^2$ in the denominator.** The fraction $\dfrac{\vec a \cdot \vec b}{|\vec a|^2}$ is only the coefficient of $\vec a$. The length of the projection is $\dfrac{\vec a \cdot \vec b}{|\vec a|}$ (in absolute value).
- **A product of zero means a zero vector.** For vectors that are both non-zero, $\vec a \cdot \vec b = 0$ means perpendicularity, not that one of them is “zero”.

## Povzetek

The **dot product** is a number:

$$\vec a \cdot \vec b = |\vec a|\,|\vec b|\cos\varphi$$

- $\varphi$ is the angle between the vectors with a common starting point, $0^\circ \le \varphi \le 180^\circ$.
- **Meaning**: the length of $\vec a$ times the (signed) projection of $\vec b$ onto $\vec a$.

**By components:**

$$\vec a \cdot \vec b = a_x b_x + a_y b_y + a_z b_z$$

**Angle** (then $\arccos$):

$$\cos\varphi = \frac{\vec a \cdot \vec b}{|\vec a|\,|\vec b|}$$

- **Sign**: positive for an acute angle, $0$ for a right angle, negative for an obtuse angle.
- Non-zero vectors are **perpendicular** exactly when $\vec a \cdot \vec b = 0$.
- We have $\vec a \cdot \vec a = |\vec a|^2$.

**Orthogonal projection** of $\vec b$ onto $\vec a$:

$$\vec b_a = \frac{\vec a \cdot \vec b}{|\vec a|^2}\,\vec a$$

- The remainder $\vec b - \vec b_a$ is perpendicular to $\vec a$.

From

$$|\vec a - \vec b|^2 = |\vec a|^2 - 2\,\vec a \cdot \vec b + |\vec b|^2$$

follows the **cosine rule**:

$$c^2 = a^2 + b^2 - 2ab\cos\gamma$$

## Ponovitev

**Formule**
- $\vec a \cdot \vec b = |\vec a|\,|\vec b|\cos\varphi$ (learn by heart)
- $\vec a \cdot \vec b = a_x b_x + a_y b_y + a_z b_z$ (learn by heart)
- $\cos\varphi = \dfrac{\vec a \cdot \vec b}{|\vec a|\,|\vec b|}$ (learn by heart)
- $\vec a \perp \vec b \iff \vec a \cdot \vec b = 0$ (learn by heart)
- $\vec a \cdot \vec a = |\vec a|^2$ (learn by heart)
- projection of $\vec b$ onto $\vec a$: $\vec b_a = \dfrac{\vec a \cdot \vec b}{|\vec a|^2}\,\vec a$ (learn by heart)

**Postopek**
1. Write down the vectors with a common starting point at the vertex of the required angle.
2. Calculate the components and the dot product by components.
3. Calculate the lengths of both vectors.
4. Divide the product by the lengths and you get $\cos\varphi$.
5. Calculate the angle with $\arccos$; for perpendicularity check $\vec a \cdot \vec b = 0$.

**Pazi na**
- The result is a number: multiply the components and add.
- For the angle with vertex $B$ take $\overrightarrow{BA}$ and $\overrightarrow{BC}$, not $\overrightarrow{AB}$.
- For $\cos\varphi$ divide the product by both lengths.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

For which real numbers $n$ are the vectors $\vec a = (n, 2, -1)$ and $\vec b = (n, n, 8)$ perpendicular?

**Rešitev:**

1. The vectors are not zero vectors (the second component of $\vec a$ is $2$, the third component of $\vec b$ is $8$), so they are perpendicular exactly when $\vec a \cdot \vec b = 0$.
2. By components: $n \cdot n + 2 \cdot n + (-1) \cdot 8 = 0$, so $n^2 + 2n - 8 = 0$.
3. Factorising: $(n + 4)(n - 2) = 0$, so $n = -4$ or $n = 2$.
4. Check: for $n = 2$ we have $\vec a \cdot \vec b = 4 + 4 - 8 = 0$, for $n = -4$ we have $16 - 8 - 8 = 0$.
5. Answer: the vectors are perpendicular for $n = 2$ and for $n = -4$.

**Točkovanje:** 1 mark for the equation $n^2 + 2n - 8 = 0$ from the condition $\vec a \cdot \vec b = 0$, 1 mark for solving the quadratic equation correctly, 1 mark for both solutions $n = 2$ and $n = -4$.

### Question 2: shorter structured question, 8 marks, Paper 2 (calculator allowed)

A triangle with vertices $A(1, -1, 2)$, $B(3, 0, 4)$ and $C(2, 3, 1)$ is given.

a) Calculate the interior angle $\alpha$ of the triangle at the vertex $A$. Round the result to the nearest hundredth of a degree. (3 marks)
b) Calculate the length of the orthogonal projection of the vector $\overrightarrow{AC}$ onto the vector $\overrightarrow{AB}$ and write this projection as a vector with components. (3 marks)
c) Calculate the height of the triangle to the side $AB$ and the area of the triangle $ABC$. Round the results to two decimal places. (2 marks)

**Rešitev:**

1. a) Both vectors start from the vertex of the angle $A$: $\overrightarrow{AB} = (3 - 1,\ 0 + 1,\ 4 - 2) = (2, 1, 2)$ and $\overrightarrow{AC} = (2 - 1,\ 3 + 1,\ 1 - 2) = (1, 4, -1)$.
2. a) Dot product: $\overrightarrow{AB} \cdot \overrightarrow{AC} = 2 \cdot 1 + 1 \cdot 4 + 2 \cdot (-1) = 4$. Lengths: $|\overrightarrow{AB}| = \sqrt{4 + 1 + 4} = 3$ and $|\overrightarrow{AC}| = \sqrt{1 + 16 + 1} = \sqrt{18} = 3\sqrt{2}$.
3. a) $\cos\alpha = \dfrac{4}{3 \cdot 3\sqrt{2}} = \dfrac{4}{9\sqrt{2}} \approx 0.314270$, so $\alpha = \arccos 0.314270 \approx 71.6833^\circ \approx 71.68^\circ$.
4. b) The length of the projection is $|\overrightarrow{AC}|\cos\alpha = \dfrac{\overrightarrow{AB} \cdot \overrightarrow{AC}}{|\overrightarrow{AB}|} = \dfrac{4}{3}$.
5. b) The dot product is positive, so the projection points in the direction of $\overrightarrow{AB}$. The unit vector in this direction is $\frac{1}{3}(2, 1, 2)$, and the projection is $\frac{4}{3} \cdot \frac{1}{3}(2, 1, 2) = \frac{4}{9}(2, 1, 2) = \left(\frac{8}{9}, \frac{4}{9}, \frac{8}{9}\right)$.
6. c) The height $v_c$ to the side $AB$, the projection of length $\frac{4}{3}$ and the side $AC$ form a right-angled triangle with hypotenuse $|\overrightarrow{AC}| = \sqrt{18}$. So $v_c^2 = 18 - \frac{16}{9} = \frac{146}{9}$ and $v_c = \frac{\sqrt{146}}{3} \approx 4.0277$, that is, $v_c \approx 4.03$.
7. c) Area: $S = \dfrac{|\overrightarrow{AB}| \cdot v_c}{2} = \dfrac{\sqrt{146}}{2} \approx 6.0415$, so $S \approx 6.04$. We get the same from $S = \frac{1}{2}\,|\overrightarrow{AB}|\,|\overrightarrow{AC}| \sin\alpha$.
8. Answer: a) $\alpha \approx 71.68^\circ$; b) the length of the projection is $\frac{4}{3}$, the projection is $\left(\frac{8}{9}, \frac{4}{9}, \frac{8}{9}\right)$; c) $v_c \approx 4.03$, $S \approx 6.04$.

**Točkovanje:** a) 1 mark for the vectors from the vertex $A$ and the dot product $4$, 1 mark for the lengths $3$ and $3\sqrt{2}$, 1 mark for $\alpha \approx 71.68^\circ$; b) 1 mark for the length of the projection $\frac{4}{3}$, 1 mark for the direction (unit vector or the factor $\frac{4}{9}$), 1 mark for $\left(\frac{8}{9}, \frac{4}{9}, \frac{8}{9}\right)$; c) 1 mark for $v_c \approx 4.03$ and 1 mark for $S \approx 6.04$.

### Oral question 1

:::premisli
How is the dot product of two vectors defined, and what does its sign tell you about the angle between them?
---
The dot product of the vectors $\vec a$ and $\vec b$ is the number $\vec a \cdot \vec b = |\vec a|\,|\vec b|\cos\varphi$, where $\varphi$ is the angle between the vectors with a common starting point and $0^\circ \le \varphi \le 180^\circ$. Geometrically it is the length of the vector $\vec a$ multiplied by the signed length of the orthogonal projection of the vector $\vec b$ onto $\vec a$. For non-zero vectors the lengths are positive, so $\cos\varphi$ decides the sign. So a positive product means an acute angle, the product $0$ a right angle and a negative product an obtuse angle.
:::

### Oral question 2

:::premisli
Derive the cosine rule for a triangle using the dot product of vectors.
---
In the triangle $ABC$ we take the vectors $\vec a = \overrightarrow{CB}$ and $\vec b = \overrightarrow{CA}$, which have lengths $a$ and $b$ and make an angle $\gamma$. The third side is the vector $\overrightarrow{AB} = \vec a - \vec b$ with length $c$. The square of the length of a vector is the dot product of the vector with itself, so $c^2 = (\vec a - \vec b) \cdot (\vec a - \vec b) = \vec a \cdot \vec a - 2\,\vec a \cdot \vec b + \vec b \cdot \vec b$. When we substitute $\vec a \cdot \vec a = a^2$, $\vec b \cdot \vec b = b^2$ and $\vec a \cdot \vec b = ab\cos\gamma$, we get $c^2 = a^2 + b^2 - 2ab\cos\gamma$. For $\gamma = 90^\circ$ we have $\cos\gamma = 0$ and the rule becomes Pythagoras' theorem.
:::

### Oral question 3

:::premisli
Give an example of two non-zero perpendicular vectors in space and explain how you check perpendicularity without measuring the angle.
---
An example is the vectors $\vec a = (1, 2, 2)$ and $\vec b = (2, 1, -2)$. Their dot product by components is $1 \cdot 2 + 2 \cdot 1 + 2 \cdot (-2) = 0$. Because the vectors are non-zero, it follows from $|\vec a|\,|\vec b|\cos\varphi = 0$ that $\cos\varphi = 0$ and so $\varphi = 90^\circ$. So non-zero vectors are perpendicular exactly when their dot product is equal to $0$.
:::

## Drugače: Z analogijo

Imagine that $\vec a$ is a moving walkway at an airport and $\vec b$ is your step. The walkway “counts” only the part of the step that points along it. A step straight along the walkway counts in full, a step across the walkway (perpendicular) counts for nothing, a step backwards counts as negative. The dot product is this counted part, multiplied by the length of the walkway as well: a long walkway makes the same counted part more important.

The analogy has a limit: with the walkway the roles of $\vec a$ and $\vec b$ are different, while the dot product is symmetric. You get the same number if you cast the shadow of $\vec a$ onto $\vec b$ and multiply it by $|\vec b|$.

## Drugače: Iz vsakdanjega življenja

At a railway station you pull a suitcase by its handle, which slopes upwards at an angle of $30^\circ$ to the ground. You pull with a force $\vec F$, and the suitcase moves by $\vec s$ horizontally forwards. The part of the force that points upwards does not move the suitcase forwards, it only takes a little of the weight off it. Only the part $|\vec F|\cos 30^\circ$ acts forwards.

Physicists call this the **work** done by the force: $\vec F \cdot \vec s = |\vec F|\,|\vec s|\cos\varphi$. If you pulled vertically upwards, the work for the forward displacement would be equal to $0$. If you held the suitcase back as it rolled down a slope, the work would be negative: your force points backwards relative to the displacement.

## Preveri se

? An aeroplane is flying towards its destination, and a wind blows at a speed of $40\,\mathrm{km/h}$. The dot product of the vector of the flight direction and the wind vector is $0$. What does this mean?
- The wind blows from directly behind the aeroplane.
~ Then the vectors point in the same direction and the product is the largest, not $0$.
+ The wind blows perpendicular to the flight direction, so it neither speeds up nor slows down the aeroplane.
- The wind blows directly against the nose of the aeroplane.
~ For the opposite direction the angle is $180^\circ$ and the product is negative, not $0$.
> Both vectors are non-zero, so the product $0$ means $\cos\varphi = 0$, that is, $\varphi = 90^\circ$.

? All the vectors in three pairs are equally long, and in the pairs they make angles of $20^\circ$, $90^\circ$ and $135^\circ$. Order the dot products from the largest to the smallest.
- $135^\circ$, $90^\circ$, $20^\circ$
~ A larger angle does not mean a larger product. The cosine decreases with the angle, and at $135^\circ$ it is even negative.
+ $20^\circ$, $90^\circ$, $135^\circ$
- $90^\circ$, $20^\circ$, $135^\circ$
~ For a right angle the product is $0$, while for an acute angle it is positive, so larger.
> For equal lengths $\cos\varphi$ decides: $\cos 20^\circ \approx 0.94$, $\cos 90^\circ = 0$, $\cos 135^\circ \approx -0.71$.

? What happens to the dot product $\vec a \cdot \vec b$ if you double the length of $\vec b$ while the direction stays the same?
- It stays the same, because the angle does not change.
~ The angle really does stay the same, but the product also contains the length $|\vec b|$, which has doubled.
- It becomes four times as large.
~ It would become four times as large only if you doubled both vectors. Here only one is doubled.
+ It doubles.
> $(2\vec b)$ has a shadow twice as long, so $\vec a \cdot (2\vec b) = 2(\vec a \cdot \vec b)$.

? Calculate $\vec a \cdot \vec b$ for $\vec a = (2, -1, 3)$ and $\vec b = (1, 4, 2)$.
- $(2, -4, 6)$
~ These are only the multiplied components. The dot product is their sum, a single number.
- $12$
~ You get this if you leave out the sign in $(-1) \cdot 4$. This term is $-4$, not $4$.
+ $4$
> $2 \cdot 1 + (-1) \cdot 4 + 3 \cdot 2 = 2 - 4 + 6 = 4$.

? A ship sails in the direction $\vec a = (2, 2)$, and the sea current points in the direction $\vec b = (-3, 0)$. What is the angle between the directions?
- $45^\circ$
~ You get this if you leave out the minus in $\vec a \cdot \vec b = -6$. A negative product means an obtuse angle.
- $-6^\circ$
~ $-6$ is the dot product, not the angle. You have to divide it by the lengths and use $\arccos$.
+ $135^\circ$
> $\vec a \cdot \vec b = -6$, $|\vec a| = 2\sqrt2$, $|\vec b| = 3$, $\cos\varphi = \dfrac{-6}{6\sqrt2} \approx -0.707$, so $\varphi = 135^\circ$.

? (no calculator) What is the length of the orthogonal projection of the vector $\vec b = (7, 1)$ onto the vector $\vec a = (3, 4)$?
= 5 | 0
~ 25 | That is the dot product $\vec a \cdot \vec b$. You get the length of the projection when you divide it by $|\vec a| = 5$.
~ 1 | You divided by $|\vec a|^2 = 25$. That gives you the coefficient of $\vec a$ in the projection vector, not the length.
~ 7.07 | That is the length of the vector $\vec b$. The projection is shorter, because $\vec b$ is not parallel to $\vec a$.
> $\vec a \cdot \vec b = 21 + 4 = 25$ and $|\vec a| = 5$, so the length of the projection is $\frac{25}{5} = 5$. The projection is $\frac{25}{25}\vec a = (3, 4)$.

? A cube has the vertices $A(0, 0, 0)$, $B(4, 0, 0)$, $D(0, 4, 0)$ and $G(4, 4, 4)$. The space diagonal $AG$ and the face diagonal $BD$ have no common point. What is $\overrightarrow{AG} \cdot \overrightarrow{BD}$?
= 0 | 0
~ 32 | For $\overrightarrow{BD}$ you added the coordinates of the points. The vector from $B$ to $D$ is $D - B = (-4, 4, 0)$.
> $\overrightarrow{AG} = (4, 4, 4)$ and $\overrightarrow{BD} = (-4, 4, 0)$, the product is $-16 + 16 + 0 = 0$. The diagonals are perpendicular skew lines.

<<RACUN
vrednost: 3*5*cos(120°) | -7.5
vrednost: 9-2*(-7.5)+25 | 49
vrednost: sqrt(3^2+5^2-2*3*5*cos(120°)) | 7
resi: n^2+2*n-8=0 | n | -4, 2
vrednost: 2*1+1*4+2*(-1) | 4
vrednost: sqrt(1^2+4^2+(-1)^2) | 3*sqrt(2)
vrednost: 4/(9*sqrt(2)) | 0.314270
vrednost: acos(4/(9*sqrt(2)))*180/pi | 71.68
vrednost: 4/3*1/3*2 | 8/9
vrednost: 18-16/9 | 146/9
vrednost: sqrt(146)/3 | 4.03
vrednost: sqrt(146)/2 | 6.04
vrednost: 1/2*3*sqrt(18)*sin(acos(4/(9*sqrt(2)))) | 6.04
vrednost: 1*2+2*1+2*(-2) | 0
vrednost: 2*cos(60°) | 1
vrednost: 4*1+2*3 | 10
vrednost: 10/20*4 | 2
vrednost: 10/20*2 | 1
vrednost: 4*(1-2)+2*(3-1) | 0
vrednost: 4*20+3*90 | 350
vrednost: 350/25 | 14
vrednost: 14*4 | 56
vrednost: 14*3 | 42
vrednost: sqrt(56^2+42^2) | 70
vrednost: 350/5 | 70
vrednost: sqrt((20-56)^2+(90-42)^2) | 60
vrednost: 4*(-36)+3*48 | 0
vrednost: 20^2+90^2 | 8500
vrednost: 70^2+60^2 | 8500
vrednost: (3*7+4*1)/sqrt(3^2+4^2) | 5
vrednost: 4*(-4)+4*4+4*0 | 0
>>

:::simboli
\vec a, \vec b | vectors (in Example 6 $\vec a$ is the direction of the canal) | |
\vec c | direction of the road (Example 4); in the rules for calculating, any third vector | |
\vec p | direction of the footpath | |
\varphi | angle between the vectors | | | between $0^\circ$ and $180^\circ$, common starting point
\alpha | angle of the triangle at $A$ | |
\beta | angle of the triangle at $B$ | |
\vec F | force (of the rope when towing the boat in Example 6; when pulling the suitcase) | | N
\vec b_a | orthogonal projection of the vector $\vec b$ onto $\vec a$ | \vec b_a = \frac{\vec a \cdot \vec b}{\lvert\vec a\rvert^2}\,\vec a |
\vec F_a | orthogonal projection of the force onto the direction of the canal | \vec F_a = \frac{\vec a \cdot \vec F}{\lvert\vec a\rvert^2}\,\vec a | N
\vec F_\perp | part of the force perpendicular to the canal | \vec F_\perp = \vec F - \vec F_a | N
\vec s | displacement of the suitcase | | m
a_x, a_y, a_z | components of the vector $\vec a$ | |
b_x, b_y, b_z | components of the vector $\vec b$ | |
A, B, C | points: in Example 3 places on the map (in km), in the quiz question vertices of the cube | |
t | unknown component of the direction of the footpath | |
a, b | lengths of the vectors $\vec a$ and $\vec b$ (sides of the triangle) | | | in the cosine rule
c | third side of the triangle, length of $\vec a - \vec b$ | c^2 = a^2 + b^2 - 2ab\cos\gamma |
\gamma | angle of the triangle at $C$, between $\vec a$ and $\vec b$ | |
:::
