---
izvirnik: 95de273c095b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Maja is preparing an orienteering hike. She has marked three checkpoints on the map and measured the distances between them with a tracker: $5\,\text{km}$, $5\,\text{km}$ and $6\,\text{km}$. The rescuers ask her two things: what is the area of the region between the points, and how far must a radio transmitter reach if they set it up at the same distance from all three points?

Maja does not have the height of the triangle, or its angles. She has only the three sides. Is that enough? It is: from the three sides you get the area of the triangle and both radii, that of the incircle and that of the circumcircle.

## Razlaga

**1. A tempting shortcut.** Maja first thinks: “The area is half the product of two sides.” She calculates $\dfrac{5 \cdot 5}{2} = 12.5$ and writes $12.5\,\text{km}^2$.

Let us check. The triangle is isosceles with base $6$, so the height to the base bisects the base. By Pythagoras' theorem the height is $v = \sqrt{5^2 - 3^2} = \sqrt{16} = 4$, and the area is $\dfrac{6 \cdot 4}{2} = 12$. The shortcut was wrong. The formula $S = \dfrac{ab}{2}$ holds only when $a$ and $b$ are the two shorter sides of a right-angled triangle, that is, when there is a right angle between them. For a general triangle we need the height, which we often do not know.

**2. Heron's formula.** We get the area of a triangle with sides $a$, $b$, $c$ without the height. First we calculate the semi-perimeter $s$, which is half of the perimeter:

$$s = \frac{a + b + c}{2}$$

Then we get the area with a square root:

$$S = \sqrt{s(s - a)(s - b)(s - c)}$$

For Maja's triangle: $s = \dfrac{5 + 5 + 6}{2} = 8$, the factors under the root are $8$, $3$, $3$ and $2$, so $S = \sqrt{8 \cdot 3 \cdot 3 \cdot 2} = \sqrt{144} = 12$. The same as with the height, except that we did not need the height. The region measures $12\,\text{km}^2$.

:::premisli
Someone substitutes the sides $2$, $3$ and $6$. Predict what happens in the formula and say why.
---
$s = 5.5$ and $s - c = -0.5$, so there is a negative number under the root and there is no area. Such a triangle does not exist: $2 + 3 < 6$, so the triangle inequality is violated. Heron's formula “notices” this by itself.
:::

**3. Radius of the incircle.** From the lesson on the triangle you know that the centre $I$ of the incircle is at a distance $r$ from all three sides. If we join $I$ to the vertices, the triangle splits into three triangles with bases $a$, $b$, $c$ and the common height $r$:

:::risba skica
opis: A right-angled triangle with vertices C at the origin, A four units to the right and B three units up. The sides are a = 3, b = 4, c = 5. Inside it is the incircle with centre I at the point (1, 1) and radius 1. Dashed segments join I to the vertices, and the solid radii r are perpendicular to all three sides.
območje: -0,8; -0,8 .. 4,8; 3,6
enota: 55
lik: 0; 0 -> 4; 0 -> 0; 3 | modra
krog: 1; 1 | 1 | zelena
črta: 1; 1 -> 0; 0 | siva črtkano
črta: 1; 1 -> 4; 0 | siva črtkano
črta: 1; 1 -> 0; 3 | siva črtkano
črta: 1; 1 -> 1; 0 | oranžna debelo
črta: 1; 1 -> 0; 1 | oranžna debelo
črta: 1; 1 -> 1,6; 1,8 | oranžna debelo
točka: 1; 1 | I | nad levo
točka: 0; 0 | C | pod levo
točka: 4; 0 | A | pod desno
točka: 0; 3 | B | nad levo
napis: 2,5; 0 | b = 4 | pod
napis: 0; 2 | a = 3 | levo
napis: 2,2; 1,4 | c = 5 | nad desno
napis: 1,1; 0,5 | r | desno | oranžna
:::

We add the areas of the three parts: $S = \dfrac{ar}{2} + \dfrac{br}{2} + \dfrac{cr}{2} = r \cdot \dfrac{a + b + c}{2} = r \cdot s$, so

$$r = \frac{S}{s}$$

**4. Radius of the circumcircle.** The circumcircle passes through all three vertices, and its centre $O$ is the intersection of the perpendicular bisectors of the sides. Its radius is

$$R = \frac{abc}{4S}$$

The proof needs the sine rule, which you will meet in the third year of secondary school. For now we use the formula and check it on a familiar example.

Now we can also answer the rescuers' second question. A transmitter equally far from all three points stands at the centre of the circumcircle: $R = \dfrac{5 \cdot 5 \cdot 6}{4 \cdot 12} = \dfrac{150}{48} = 3.125$. It must reach at least $3.125\,\text{km}$.

In the simulation below (“Centres of the circumscribed and inscribed circles”) turn on the perpendicular bisectors of the sides and the angle bisectors, then drag the vertex $C$ so that the triangle is obtuse. Watch how the centre of the circumcircle moves out of the triangle, while the centre of the incircle (S in the simulation) always stays inside it.

**5. Check on the triangle $3$, $4$, $5$.** The triangle in the drawing is right-angled. The semi-perimeter is $s = 6$, Heron gives $S = \sqrt{6 \cdot 3 \cdot 2 \cdot 1} = \sqrt{36} = 6$, which agrees with $\dfrac{3 \cdot 4}{2} = 6$. Next, $r = \dfrac{6}{6} = 1$ (the centre $I$ is indeed at $(1, 1)$) and $R = \dfrac{3 \cdot 4 \cdot 5}{4 \cdot 6} = 2.5$. This is exactly $\dfrac{c}{2}$: by Thales' theorem the hypotenuse is a diameter of the circumcircle. The formulas agree with everything you already know.

:::premisli
Can $R$ be less than half of the longest side? Why?
---
It cannot. Every side is a chord of the circumcircle (a segment between two points of the circle), and a chord is never longer than the diameter $2R$. So $R \ge \dfrac{c}{2}$ for the longest side $c$. Equality holds only when $c$ is a diameter, that is, in a right-angled triangle.
:::

## Rešeni primeri

### Example 1 (easier): a region on a map

Three villages are $11\,\text{km}$, $13\,\text{km}$ and $20\,\text{km}$ apart (as the crow flies). What is the area of the triangle they form?

**Podatki:** $a = 11\,\text{km}$, $b = 13\,\text{km}$, $c = 20\,\text{km}$
**Iščemo:** the area $S$

:::formula
$s = \dfrac{a + b + c}{2}$, $\;S = \sqrt{s(s - a)(s - b)(s - c)}$
:::

**Rešitev:**

1. Semi-perimeter: $s = \dfrac{11 + 13 + 20}{2} = 22\,\text{km}$.
2. Differences: $s - a = 11$, $s - b = 9$, $s - c = 2$ (all positive, so the triangle exists).
3. $S = \sqrt{22 \cdot 11 \cdot 9 \cdot 2} = \sqrt{4356} = 66$.
4. Answer: the area of the triangle is $66\,\text{km}^2$.

### Example 2: the range of a transmitter

The mountain huts $A$, $B$, $C$ are $a = 10\,\text{km}$, $b = 17\,\text{km}$ and $c = 21\,\text{km}$ apart. A transmitter is to be equally far from all three huts. What must its range be? What is the radius of the largest circular region that still lies in the triangle?

**Podatki:** $a = 10\,\text{km}$, $b = 17\,\text{km}$, $c = 21\,\text{km}$
**Iščemo:** the radius $R$ of the circumcircle and the radius $r$ of the incircle

:::formula
$S = \sqrt{s(s - a)(s - b)(s - c)}$, $\;r = \dfrac{S}{s}$, $\;R = \dfrac{abc}{4S}$
:::

**Rešitev:**

1. $s = \dfrac{10 + 17 + 21}{2} = 24\,\text{km}$.
2. $S = \sqrt{24 \cdot 14 \cdot 7 \cdot 3} = \sqrt{7056} = 84$, so $84\,\text{km}^2$.
3. The point equally far from all the vertices is the centre of the circumcircle: $R = \dfrac{10 \cdot 17 \cdot 21}{4 \cdot 84} = \dfrac{3570}{336} = 10.625$. Because $21^2 = 441 > 10^2 + 17^2 = 389$, the triangle is obtuse and the transmitter stands outside the triangle of the huts.
4. The largest circle in the triangle is the incircle: $r = \dfrac{84}{24} = 3.5$.
5. Answer: the transmitter must reach at least $10.625\,\text{km}$; the largest circular region has radius $3.5\,\text{km}$.

### Example 3 (harder): a plot of land from a plan

On a land registry plan at a scale of $1 : 1000$ a triangular plot has sides $9\,\text{cm}$, $10\,\text{cm}$ and $17\,\text{cm}$. What is its actual area (in $\text{m}^2$ and in hectares)? What is the largest possible radius of a round flower bed on it?

**Podatki:** scale $1 : 1000$, sides on the plan $9\,\text{cm}$, $10\,\text{cm}$, $17\,\text{cm}$; $1\,\text{ha} = 10\,000\,\text{m}^2$
**Iščemo:** the actual area $S$ and the radius $r$ of the incircle

:::formula
The actual lengths are $1000$ times greater. Then $S = \sqrt{s(s - a)(s - b)(s - c)}$ and $r = \dfrac{S}{s}$.
:::

**Rešitev:**

1. Actual lengths: $1\,\text{cm}$ on the plan is $1000\,\text{cm} = 10\,\text{m}$, so $a = 90\,\text{m}$, $b = 100\,\text{m}$, $c = 170\,\text{m}$.
2. $s = \dfrac{90 + 100 + 170}{2} = 180\,\text{m}$; the differences are $90$, $80$ and $10$.
3. $S = \sqrt{180 \cdot 90 \cdot 80 \cdot 10} = \sqrt{12960000} = 3600$, so $3600\,\text{m}^2 = 0.36\,\text{ha}$.
4. Check by another route: on the plan $s = 18$ and $S = \sqrt{18 \cdot 9 \cdot 8 \cdot 1} = 36\,\text{cm}^2$. Each $\text{cm}^2$ of the plan is $10\,\text{m} \cdot 10\,\text{m} = 100\,\text{m}^2$, so $3600\,\text{m}^2$. It matches.
5. Flower bed: $r = \dfrac{3600}{180} = 20$, so $20\,\text{m}$.
6. Answer: the plot measures $3600\,\text{m}^2$ ($0.36\,\text{ha}$); the round flower bed can have a radius of at most $20\,\text{m}$.

### Example 4: your turn

A tourist trail connects three viewpoints that are $5\,\text{km}$, $12\,\text{km}$ and $13\,\text{km}$ apart. Calculate the radii $r$ and $R$.

**Podatki:** $a = 5\,\text{km}$, $b = 12\,\text{km}$, $c = 13\,\text{km}$
**Iščemo:** $r$ and $R$

:::formula
$r = \dfrac{S}{s}$, $\;R = \dfrac{abc}{4S}$
:::

**Rešitev:**

1. $s = \dfrac{5 + 12 + 13}{2} = 15$.
2. $S = \sqrt{15 \cdot 10 \cdot 3 \cdot 2} = \sqrt{900} = 30$, so $30\,\text{km}^2$.
3. Calculate $r$ and $R$ yourself, then check:

:::premisli
What are $r$ and $R$? What do you notice about $R$?
---
$r = \dfrac{30}{15} = 2\,\text{km}$ and $R = \dfrac{5 \cdot 12 \cdot 13}{4 \cdot 30} = 6.5\,\text{km}$. We have $R = \dfrac{13}{2}$: because $5^2 + 12^2 = 13^2$, the triangle is right-angled and the hypotenuse is a diameter of the circumcircle.
:::

## Pogoste napake

**Half the product of two sides.** $S = \dfrac{ab}{2}$ holds only for the two shorter sides of a right-angled triangle. For the triangle $5$, $5$, $6$ it gives $12.5$ instead of $12$. If you do not know whether there is a right angle between the sides, use Heron's formula.

**Perimeter instead of semi-perimeter.** Anyone who substitutes $o = a + b + c$ into the formula gets, for the triangle $3$, $4$, $5$, the wrong result $\sqrt{12 \cdot 9 \cdot 8 \cdot 7} \approx 77.8$ instead of $6$. The formula always has $s = \dfrac{o}{2}$. The same goes for $r$: $\dfrac{S}{o}$ is wrong and gives half of the correct radius.

**Forgetting the square root.** The product $s(s - a)(s - b)(s - c)$ is $S^2$, not $S$. For $5$, $5$, $6$ the product is $144$, but the area is $12$.

**Mixing up the radii.** $r = \dfrac{S}{s}$ is for the incircle (it touches the sides), $R = \dfrac{abc}{4S}$ for the circumcircle (it passes through the vertices). It helps to remember that $R$ is always greater than $r$.

**Scale and area.** At a scale of $1 : 1000$ the actual area is $1000^2$ times greater, not $1000$ times. It is safest to convert the lengths first.

## Povzetek

**Semi-perimeter:**

$$s = \dfrac{a + b + c}{2}$$

**Heron's formula** (area from three sides, without height or angles):

$$S = \sqrt{s(s - a)(s - b)(s - c)}$$

**Radius of the incircle** (we cut the triangle into three triangles with height $r$):

$$r = \dfrac{S}{s}$$

**Radius of the circumcircle** (proof with the sine rule in the third year):

$$R = \dfrac{abc}{4S}$$

- **Check** with $3$, $4$, $5$: $S = 6$, $r = 1$, $R = 2.5 = \dfrac{c}{2}$.
- With a **scale**, convert the lengths first.
- The area increases with the square of the scale.

## Ponovitev

**Formule**
- $s = \frac{a + b + c}{2}$ (learn by heart)
- $S = \sqrt{s(s - a)(s - b)(s - c)}$ (formula sheet)
- $r = \frac{S}{s}$ (formula sheet)
- $R = \frac{abc}{4S}$ (formula sheet)

**Postopek**
1. Calculate the semi-perimeter $s$.
2. Calculate $S$ with Heron's formula (do not forget the square root).
3. Radius of the incircle: $r = \frac{S}{s}$.
4. Radius of the circumcircle: $R = \frac{abc}{4S}$.
5. Check by reasoning: $R > r$; for $3$, $4$, $5$ we have $S = 6$, $r = 1$.

**Pazi na**
- Substitute the semi-perimeter $s$ into the formula, not the perimeter $o$ (for $r$ too).
- $s(s - a)(s - b)(s - c)$ is $S^2$: take the square root at the end.
- $S = \frac{ab}{2}$ holds only for the two shorter sides of a right-angled triangle; otherwise use Heron's formula.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

A triangle has sides $a = 25\,\text{cm}$, $b = 29\,\text{cm}$ and $c = 6\,\text{cm}$. Calculate the height $v_c$ to the side $c$.

**Rešitev:**

1. Semi-perimeter: $s = \dfrac{25 + 29 + 6}{2}\,\text{cm} = 30\,\text{cm}$.
2. The differences are $s - a = 5\,\text{cm}$, $s - b = 1\,\text{cm}$ and $s - c = 24\,\text{cm}$, so by Heron's formula $S = \sqrt{30 \cdot 5 \cdot 1 \cdot 24}\,\text{cm}^2 = \sqrt{3600}\,\text{cm}^2 = 60\,\text{cm}^2$.
3. From $S = \dfrac{c \cdot v_c}{2}$ it follows that $v_c = \dfrac{2S}{c} = \dfrac{2 \cdot 60}{6}\,\text{cm} = 20\,\text{cm}$.
4. Answer: the height to the side $c$ measures $20\,\text{cm}$.

**Točkovanje:** 1 mark for $s = 30\,\text{cm}$, 1 mark for $S = 60\,\text{cm}^2$, 1 mark for $v_c = 20\,\text{cm}$.

### Question 2: shorter structured question, 7 marks, Paper 2 (with a calculator)

A triangular sail has sides $a = 3.2\,\text{m}$, $b = 4.5\,\text{m}$ and $c = 5.1\,\text{m}$.

a) Calculate the area of the sail. Round the result to the nearest hundredth of a square metre. (2 marks)
b) A round sign, as large as possible, is to be sewn onto the sail. Calculate its radius. Round the result to the nearest centimetre. (2 marks)
c) Calculate the radius of the circumcircle of the sail. Round the result to the nearest centimetre. (2 marks)
d) Justify whether the centre of the circumcircle lies inside the sail. (1 mark)

**Rešitev:**

1. a) Semi-perimeter: $s = \dfrac{3.2 + 4.5 + 5.1}{2}\,\text{m} = 6.4\,\text{m}$.
2. a) Differences: $s - a = 3.2\,\text{m}$; $s - b = 1.9\,\text{m}$; $s - c = 1.3\,\text{m}$.
3. a) $S = \sqrt{6.4 \cdot 3.2 \cdot 1.9 \cdot 1.3}\,\text{m}^2 = \sqrt{50.5856}\,\text{m}^2 \approx 7.1124\,\text{m}^2 \approx 7.11\,\text{m}^2$.
4. b) The largest circle in a triangle is the inscribed circle: $r = \dfrac{S}{s} \approx \dfrac{7.1124}{6.4}\,\text{m} \approx 1.1113\,\text{m} \approx 1.11\,\text{m}$.
5. c) $R = \dfrac{abc}{4S} \approx \dfrac{3.2 \cdot 4.5 \cdot 5.1}{4 \cdot 7.1124}\,\text{m} = \dfrac{73.44}{28.4496}\,\text{m} \approx 2.5814\,\text{m} \approx 2.58\,\text{m}$.
6. d) The longest side is $c$: $c^2 = 26.01 < a^2 + b^2 = 10.24 + 20.25 = 30.49$. So the angle $\gamma$ opposite the longest side is acute, and the other two angles are smaller than it. The sail is an acute triangle, so the centre of the circumcircle lies inside the sail.
7. Answer: a) the area of the sail is approximately $7.11\,\text{m}^2$; b) the sign can have a radius of approximately $1.11\,\text{m}$; c) the radius of the circumcircle is approximately $2.58\,\text{m}$; d) the centre of the circumcircle lies inside the sail, because the sail is an acute triangle.

**Točkovanje:** a) 1 mark for $s = 6.4\,\text{m}$ and 1 mark for $S \approx 7.11\,\text{m}^2$; b) 1 mark for recognising the inscribed circle and the relationship $r = \dfrac{S}{s}$, 1 mark for $r \approx 1.11\,\text{m}$; c) 1 mark for substituting correctly into $R = \dfrac{abc}{4S}$, 1 mark for $R \approx 2.58\,\text{m}$; d) 1 mark for justifying that the triangle is acute and concluding that the centre lies inside the sail.

### Oral question 1

:::premisli
Derive the formula $r = \dfrac{S}{s}$ for the radius of the incircle of a triangle.
---
The centre $I$ of the incircle is at a distance $r$ from all three sides. When we join $I$ to the vertices, the triangle splits into three triangles with bases $a$, $b$, $c$ and the common height $r$. The area of the triangle is the sum of their areas: $S = \dfrac{ar}{2} + \dfrac{br}{2} + \dfrac{cr}{2} = r \cdot \dfrac{a + b + c}{2} = r \cdot s$. From this it follows that $r = \dfrac{S}{s}$.
:::

### Oral question 2

:::premisli
Write Heron's formula, explain the symbols in it and say what the formula shows if three lengths do not satisfy the triangle inequality.
---
Heron's formula is $S = \sqrt{s(s - a)(s - b)(s - c)}$, where $a$, $b$, $c$ are the sides of the triangle and $s = \dfrac{a + b + c}{2}$ is its semi-perimeter. With it we calculate the area of a triangle from its three sides alone, without the height or angles. If one length is greater than the sum of the other two, the corresponding difference, for example $s - c$, is negative and there is a negative number under the root, so a triangle with these sides does not exist. If one length is equal to the sum of the other two, we get $S = 0$, because all three points lie on the same line.
:::

### Oral question 3

:::premisli
Give an example of a triangle in which the radius of the circumcircle is equal to half of one of the sides, and explain why this is so.
---
An example is the right-angled triangle with sides $3$, $4$ and $5$: for it $S = 6$ and $R = \dfrac{3 \cdot 4 \cdot 5}{4 \cdot 6} = 2.5$, which is half of the hypotenuse. By Thales' theorem the vertex of the right angle lies on the circle that has the hypotenuse as its diameter. This circle passes through all three vertices, so it is the circumcircle and $R = \dfrac{c}{2}$ holds. In other triangles every side is a chord shorter than the diameter, so $R$ is greater than half of any side.
:::

## Drugače: Kot zgodba

In ancient Egypt the Nile flooded the fields every year and wiped out the boundaries. Surveyors staked them out again with ropes. It was easy to measure the length of a rope between two stakes, but not the height of a triangular field: they would have had to find a right angle in the middle of a muddy field.

In the 1st century Heron of Alexandria wrote down, in his book *Metrica*, a rule that needs only three measured ropes. The surveyor adds the lengths, takes half, subtracts each side from it, multiplies all four numbers and calculates the square root. Just like Maja on her hike: three distances, one root, one area.

## Drugače: Korak za korakom s številkami

All three formulas for the triangle $a = 13$, $b = 14$, $c = 15$:

| step | calculation | result |
|---|---|---|
| semi-perimeter | $\frac{13 + 14 + 15}{2}$ | $s = 21$ |
| differences | $21 - 13$, $21 - 14$, $21 - 15$ | $8$, $7$, $6$ |
| area | $\sqrt{21 \cdot 8 \cdot 7 \cdot 6}$ | $S = 84$ |
| incircle | $\frac{84}{21}$ | $r = 4$ |
| circumcircle | $\frac{13 \cdot 14 \cdot 15}{4 \cdot 84}$ | $R = 8.125$ |

Check with the height: the height $12$ to the side $14$ divides it into $5$ and $9$, since $5$, $12$, $13$ and $9$, $12$, $15$ are right-angled triangles. The area is $\dfrac{14 \cdot 12}{2} = 84$. It matches.

## Preveri se

? Which formula does not belong with the others, because it does not give the area of every triangle?
- $S = \sqrt{s(s - a)(s - b)(s - c)}$
~ This is Heron's formula; it holds for every triangle.
- $S = r \cdot s$
~ It holds for every triangle: cutting it into three triangles with height $r$.
- $S = \dfrac{c \cdot v_c}{2}$
~ The base times the corresponding height, divided by $2$, always holds.
+ $S = \dfrac{ab}{2}$
> $\dfrac{ab}{2}$ holds only if $a$ and $b$ are the two shorter sides of a right-angled triangle.

? We double all three sides of a triangle. How many times greater does the area become?
= 4 | 0
~ 2 | The lengths double, but the area grows with the square: $2^2 = 4$.
~ 16 | The factor $16$ does appear under the root, but the area is the root of it: $\sqrt{16} = 4$.
~ 8 | The factor $8$ holds for the volume of solids, not for the area.
> The semi-perimeter and all the differences double, so there is $2^4 = 16$ times more under the root and the area is $\sqrt{16} = 4$ times greater.

? A student is calculating $r$ for the triangle $7$, $15$, $20$. Which step is wrong? Step 1: $o = 42$. Step 2: $S = \sqrt{21 \cdot 14 \cdot 6 \cdot 1} = \sqrt{1764} = 42$. Step 3: $r = \dfrac{S}{o} = 1$. Step 4: “The radius of the incircle is $1$.”
- Step 1
~ The perimeter $7 + 15 + 20 = 42$ is correct; the mistake is in where the student uses it.
- Step 2
~ In step 2 the semi-perimeter $21$ is used correctly; $S = 42$ is right.
+ Step 3
- There is no mistake.
~ There is a mistake: $r = \dfrac{S}{o}$ is not the correct formula, and the result is half of what it should be.
> The formula has the semi-perimeter: $r = \dfrac{S}{s} = \dfrac{42}{21} = 2$. Step 4 is wrong only because it takes over the mistake from step 3.

? (no calculator) Read the sides from the drawing and calculate the radius $R$ of the circumcircle (in cm).
:::risba skica
opis: An isosceles triangle with base 12 cm and two equal sides of 10 cm each. The vertices are A(0, 0), B(12, 0) and C(6, 8).
območje: -1; -1,5 .. 13; 9
enota: 22
lik: 0; 0 -> 12; 0 -> 6; 8 | modra
točka: 0; 0 | A | pod levo
točka: 12; 0 | B | pod desno
točka: 6; 8 | C | nad
napis: 6; 0 | 12 cm | pod
napis: 3; 4 | 10 cm | levo
napis: 9; 4 | 10 cm | desno
:::
= 6.25 cm | 0.01
~ 3 | This is the radius of the incircle $r = \dfrac{S}{s}$.
~ 6 | This is half of the longest side; $R = \dfrac{c}{2}$ holds only for a right-angled triangle.
~ 12.5 | The denominator is $4S$, not $2S$.
> $s = 16$, $S = \sqrt{16 \cdot 6 \cdot 6 \cdot 4} = 48$, $R = \dfrac{10 \cdot 10 \cdot 12}{4 \cdot 48} = \dfrac{1200}{192} = 6.25\,\text{cm}$.

? Put the steps for calculating the radius of the circumcircle from three sides in order.
1. Add the sides and halve the sum: $s$.
2. Calculate $s - a$, $s - b$ and $s - c$.
3. Multiply $s(s - a)(s - b)(s - c)$ and take the square root: $S$.
4. Calculate $R = \dfrac{abc}{4S}$.
> Without the semi-perimeter there are no differences, without the differences no area, without the area no $R$.

:::simboli
a, b, c | sides of the triangle | | | $a$ lies opposite the vertex $A$
s | semi-perimeter | s = \frac{a + b + c}{2} |
S | area of the triangle | S = \sqrt{s(s - a)(s - b)(s - c)} |
r | radius of the incircle | r = \frac{S}{s} |
R | radius of the circumcircle | R = \frac{abc}{4S} |
v | height to the base | |
v_c | height to the side $c$ | |
o | perimeter | o = a + b + c |
I | centre of the incircle | |
O | centre of the circumcircle | |
:::

<<RACUN
vrednost: sqrt(5^2-3^2) | 4
vrednost: sqrt(8*3*3*2) | 12
vrednost: sqrt(6*3*2*1) | 6
vrednost: 3*4*5/(4*6) | 2.5
vrednost: sqrt(22*11*9*2) | 66
vrednost: sqrt(24*14*7*3) | 84
vrednost: 10*17*21/(4*84) | 10.625
vrednost: 84/24 | 3.5
vrednost: sqrt(180*90*80*10) | 3600
vrednost: sqrt(18*9*8*1) | 36
vrednost: 3600/180 | 20
vrednost: sqrt(15*10*3*2) | 30
vrednost: 5*12*13/(4*30) | 6.5
vrednost: sqrt(16*6*6*4) | 48
vrednost: 10*10*12/(4*48) | 6.25
vrednost: sqrt(21*14*6*1) | 42
vrednost: 5*5*6/(4*12) | 3.125
vrednost: sqrt(21*8*7*6) | 84
vrednost: 13*14*15/(4*84) | 8.125
vrednost: 84/21 | 4
vrednost: sqrt(13^2-5^2) | 12
vrednost: sqrt(15^2-9^2) | 12
vrednost: (25+29+6)/2 | 30
vrednost: sqrt(30*5*1*24) | 60
vrednost: 2*60/6 | 20
vrednost: (3.2+4.5+5.1)/2 | 6.4
vrednost: 6.4*3.2*1.9*1.3 | 50.5856
vrednost: sqrt(6.4*3.2*1.9*1.3) | 7.11
vrednost: sqrt(6.4*3.2*1.9*1.3)/6.4 | 1.11
vrednost: 3.2*4.5*5.1/(4*sqrt(6.4*3.2*1.9*1.3)) | 2.58
vrednost: 3.2^2+4.5^2 | 30.49
vrednost: 5.1^2 | 26.01
>>
