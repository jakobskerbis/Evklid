---
izvirnik: 84793aa81ffc
stanje: preverjeno
demo: pitagora
avtor: AI
---

## Zakaj se tega učimo

In Mesopotamia scribes measured fields, calculated areas and planned buildings. Clay tablets on which they practised have survived. On one of them, more than $3500$ years old, a square is drawn with both diagonals. Next to the diagonal it is written that it is approximately $1.41$ times as long as the side. Today we know that this is $\sqrt{2} \approx 1.41$.

How did they know this without a ruler that would measure so precisely? The diagonal of a square is the hypotenuse of a right-angled triangle, and the two shorter sides are the sides of the square. Just such a triangle hides in many problems, only it is not drawn.

We look for it in sport too. How long is the path across a pitch from corner to corner? How high is a triangular fan flag? How much space does a skating ramp need? Pythagoras' theorem gives the answer to all three questions, once you have first found the right-angled triangle in the shape.

## Razlaga

**1. The temptation: simply putting the numbers into the theorem.** An isosceles triangle has a base of $10\,\text{cm}$ and two equal sides of $13\,\text{cm}$ each. What is the height to the base? A quick thought is: “I have two numbers, I will put them into $a^2 + b^2 = c^2$.” You get $\sqrt{10^2 + 13^2} = \sqrt{269} \approx 16.4\,\text{cm}$.

The result cannot be correct. The height goes straight down from the top, while the equal side goes at a slant. The vertical path to the same base is shorter than the slanting one, so the height must be less than $13\,\text{cm}$.

**2. The correction: first the triangle, then the theorem.** The height divides an isosceles triangle into two equal right-angled triangles. Describe one of them in words:

- the right angle is at the foot of the height,
- the hypotenuse is the equal side $13\,\text{cm}$ (it lies opposite the right angle),
- one shorter side is **half** of the base, $5\,\text{cm}$,
- the other shorter side is the height $v$.

We are looking for a shorter side, so we subtract the squares: $v^2 = 13^2 - 5^2 = 169 - 25 = 144$, so $v = 12\,\text{cm}$. The height really is shorter than the equal side.

The rule for every problem: find the right angle; the hypotenuse is opposite it. If you are looking for the hypotenuse, **add** the squares. If you are looking for a shorter side, **subtract** the square of the known one from the square of the hypotenuse.

**3. The diagonal of a rectangle.** The diagonal divides a rectangle with sides $a$ and $b$ into two right-angled triangles. The right angle is at a vertex of the rectangle, and the diagonal $d$ lies opposite it:

$$d = \sqrt{a^2 + b^2}$$

In a square $a = b$, so $d = \sqrt{a^2 + a^2} = \sqrt{2a^2} = a\sqrt{2}$. This is the ratio from the tablet: the diagonal is $\sqrt{2} \approx 1.41$ times as long as the side.

:::premisli
A player must get to the opposite corner of the pitch. Why is the path along the diagonal always shorter than the path along the two sides, $a + b$?
---
The diagonal and the two sides form a triangle. In every triangle one side is shorter than the sum of the other two, so $d < a + b$. The straight path is the shortest.
:::

**4. The height of an isosceles triangle.** Let $a$ be the base and $b$ one of the equal sides. As in point 2, the hypotenuse is the equal side, and the two shorter sides are $\dfrac{a}{2}$ and $v$:

$$v = \sqrt{b^2 - \left(\frac{a}{2}\right)^2}$$

An equilateral triangle with side $a$ is a special case: the equal side is the same as the base, so $v = \sqrt{a^2 - \left(\frac{a}{2}\right)^2}$.

The table tells you what the hypotenuse is in common shapes:

| Shape | Shorter sides | Hypotenuse |
|---|---|---|
| rectangle | the sides $a$, $b$ | the diagonal $d$ |
| isosceles triangle | $\frac{a}{2}$ and the height $v$ | the equal side $b$ |
| ladder against a wall | height on the wall, distance from the wall | the ladder |

:::premisli
The equal side stays $13\,\text{cm}$, but we lengthen the base from $10\,\text{cm}$ to $24\,\text{cm}$. Does the height increase or decrease? Predict, then calculate.
---
It decreases. The hypotenuse stays $13$, one shorter side grows from $5$ to $12$, so the other one must fall: $v = \sqrt{13^2 - 12^2} = \sqrt{25} = 5\,\text{cm}$. The triangle becomes flatter.
:::

**5. Word problems.** The procedure is always the same:

1. Draw a sketch and mark the right angle (wall and ground, vertex of a rectangle, foot of a height).
2. Find out which side is the hypotenuse and which are the two shorter sides.
3. Write the theorem, substitute the data and calculate. At the end take the square root.
4. Check: the hypotenuse must be the longest side. Answer with a sentence and a unit.

In the simulation below, “Pythagoras' theorem in use”, choose the ladder. Keep the length of the ladder the same and move it away from the wall step by step. Notice that the height on the wall falls slowly at first, but faster and faster when the ladder is far from the wall.

## Rešeni primeri

### Example 1 (easier): a run across the pitch

A training pitch is $40\,\text{m}$ long and $30\,\text{m}$ wide. A player runs straight from one corner to the opposite one. How long is the path?

**Podatki:** length $a = 40\,\text{m}$, width $b = 30\,\text{m}$, the pitch is a rectangle
**Iščemo:** the diagonal $d$

:::formula
$d = \sqrt{a^2 + b^2}$
:::

**Rešitev:**

1. The right angle is at a corner of the pitch, and the diagonal lies opposite it, so it is the hypotenuse.
2. We are looking for the hypotenuse, so we add the squares: $d^2 = 40^2 + 30^2 = 1600 + 900 = 2500$.
3. We take the square root, because we are looking for $d$, not $d^2$: $d = \sqrt{2500} = 50\,\text{m}$.
4. We check: $50$ is more than $40$ and less than $40 + 30 = 70$.
5. Answer: the player runs $50\,\text{m}$, which is $20\,\text{m}$ less than along the edge of the pitch.

### Example 2: a fan flag

A flag has the shape of an isosceles triangle. The base (along the stick) measures $30\,\text{cm}$, each of the equal sides $39\,\text{cm}$. What is the height to the base and how much fabric do we need for one flag?

**Podatki:** base $a = 30\,\text{cm}$, equal side $b = 39\,\text{cm}$
**Iščemo:** the height $v$ and the area $S$

:::formula
$v = \sqrt{b^2 - \left(\dfrac{a}{2}\right)^2}$, then $S = \dfrac{a \cdot v}{2}$
:::

**Rešitev:**

1. The height bisects the base, so one shorter side is $\dfrac{a}{2} = 15\,\text{cm}$. The hypotenuse is the equal side $39\,\text{cm}$.
2. We are looking for a shorter side, so we subtract: $v^2 = 39^2 - 15^2 = 1521 - 225 = 1296$.
3. We take the square root: $v = \sqrt{1296} = 36\,\text{cm}$.
4. The area of a triangle is half the product of the base and the height: $S = \dfrac{30 \cdot 36}{2} = 540\,\text{cm}^2$.
5. We check: $15^2 + 36^2 = 225 + 1296 = 1521 = 39^2$.
6. Answer: the height of the flag is $36\,\text{cm}$, and for one flag we need $540\,\text{cm}^2$ of fabric (without hems).

### Example 3 (harder): a skating ramp

The flat sloping surface of a ramp is $2.6\,\text{m}$ long. The top edge of the ramp is $1\,\text{m}$ above the ground. In a corner of the park a $6\,\text{m}$ long strip of ground is available for the ramp. How much ground does the ramp take up and how much space is left for the run-up?

**Podatki:** sloping surface $c = 2.6\,\text{m}$, height $b = 1\,\text{m}$, strip of ground $6\,\text{m}$
**Iščemo:** the length of the ramp on the ground $a$ and the rest of the strip

:::formula
$a = \sqrt{c^2 - b^2}$, the rest $= 6\,\text{m} - a$
:::

**Rešitev:**

1. Sketch: the vertical side of the ramp stands at right angles to the ground. The right angle is at the bottom below the top edge, and the sloping surface lies opposite it, so it is the hypotenuse.
2. We are looking for the side on the ground, so we subtract: $a^2 = 2.6^2 - 1^2 = 6.76 - 1 = 5.76$.
3. We take the square root: $a = \sqrt{5.76} = 2.4\,\text{m}$ (because $24^2 = 576$).
4. The second step of the problem: $6 - 2.4 = 3.6\,\text{m}$ is left for the run-up.
5. We check: $2.4 < 2.6$, the side we found is shorter than the hypotenuse.
6. Answer: the ramp takes up $2.4\,\text{m}$ of ground, and $3.6\,\text{m}$ is left for the run-up.

### Example 4: your turn – a football pitch

A large football pitch is $105\,\text{m}$ long and $68\,\text{m}$ wide. What is its diagonal? Round to a tenth of a metre.

**Podatki:** $a = 105\,\text{m}$, $b = 68\,\text{m}$
**Iščemo:** the diagonal $d$

:::formula
$d = \sqrt{a^2 + b^2}$
:::

**Rešitev:**

1. The diagonal is opposite the right angle at the corner, so it is the hypotenuse and we add the squares.
2. The squares: $105^2 = 11025$ and $68^2 = 4624$.
3. Add, take the square root and round yourself, then check:

:::premisli
What is $d$?
---
$d^2 = 11025 + 4624 = 15649$, $d = \sqrt{15649} \approx 125.1\,\text{m}$. Since $125^2 = 15625$, the result is slightly above $125$, which agrees.
:::

## Pogoste napake

- **The numbers from the problem straight into the theorem.** For an isosceles triangle with base $10$ and equal side $13$, someone calculates $\sqrt{10^2 + 13^2}$. The base and the equal side are not the two shorter sides of the same right-angled triangle. First draw the height and find the right-angled triangle.
- **The whole base instead of half.** For the height of an isosceles triangle the shorter side is $\dfrac{a}{2}$, not $a$. The height falls on the midpoint of the base, so the right-angled triangle contains only half of it.
- **Adding when you are looking for a shorter side.** For a height, a ramp or a ladder you are looking for a shorter side, so you subtract the squares. If the height is longer than the equal side, you added instead of subtracting.
- **Subtracting the lengths instead of the squares.** $\sqrt{2.6^2 - 1^2}$ is not $2.6 - 1 = 1.6$. The theorem is about the areas of squares, so you first square, and only at the end take the square root.
- **The forgotten square root.** $d^2 = 2500$ is not yet the diagonal. At the end take the square root and write the unit: $d = 50\,\text{m}$.

## Povzetek

- In every problem first find or draw the right-angled triangle and identify the hypotenuse (opposite the right angle).
- Diagonal of a rectangle: $d = \sqrt{a^2 + b^2}$; diagonal of a square: $d = a\sqrt{2}$.
- Height of an isosceles triangle: $v = \sqrt{b^2 - \left(\frac{a}{2}\right)^2}$ ($a$ the base, $b$ the equal side).
- You get the hypotenuse by adding the squares, a shorter side by subtracting them; at the end you take the square root.
- Check that the hypotenuse is the longest side, and answer with a sentence and a unit.

## Drugače: Kot zgodba

On one of the old Mesopotamian tablets there is a problem about a beam standing upright against a wall. The beam is $30$ units long. Its upper end slides $6$ units down the wall. By how much has the lower end moved away from the wall?

Imagine a pupil of a scribal school tackling the problem. First they draw the wall, the ground and the slanting beam. The right angle is where the wall meets the ground. The beam lies opposite it, so it is the hypotenuse and stays $30$ units long.

The upper end is now $30 - 6 = 24$ units high. This is one shorter side. The other one is the distance from the wall that we are looking for. The pupil subtracts the square of the known side from the square of the hypotenuse: $30^2 - 24^2 = 900 - 576 = 324$. Taking the square root gives $\sqrt{324} = 18$ units.

A slide of $6$ units on the wall moved the lower end by as much as $18$ units. You see the same in the simulation with the ladder: a small change in one shorter side can mean a large change in the other.

## Drugače: Korak za korakom s številkami

Problem: a rack for arranging billiard balls is an equilateral triangle with side $30\,\text{cm}$. How high is it?

1. Draw the triangle and the height to one side. The height bisects it.
2. The right-angled triangle: hypotenuse $30$, shorter side $\dfrac{30}{2} = 15$, the other shorter side is the height $v$.
3. We are looking for a shorter side, so we subtract: $v^2 = 30^2 - 15^2$.
4. The squares separately: $30^2 = 900$, $15^2 = 225$.
5. We subtract: $900 - 225 = 675$.
6. Estimate: $25^2 = 625$ and $26^2 = 676$, so $v$ is just below $26$. More precisely $v \approx 25.98\,\text{cm}$, rounded $26.0\,\text{cm}$.
7. We check: the height is shorter than the side $30\,\text{cm}$.

Common triples save you the calculation:

| Shorter side | Shorter side | Hypotenuse |
|:---:|:---:|:---:|
| $3$ | $4$ | $5$ |
| $5$ | $12$ | $13$ |
| $8$ | $15$ | $17$ |
| $7$ | $24$ | $25$ |

Their multiples work too: $30$, $40$, $50$ from Example 1 is $10$ times $3$, $4$, $5$, and the flag $15$, $36$, $39$ is $3$ times $5$, $12$, $13$.

## Drugače: Bolj natančno

Why does the height bisect the base of an isosceles triangle? Let $ABC$ be an isosceles triangle with base $AB$ and equal sides $AC = BC$. The height from $C$ meets the base at the point $D$. The triangles $ADC$ and $BDC$ have the common side $CD$, the equal sides $AC = BC$ and a right angle at $D$.

By Pythagoras' theorem $AD^2 = AC^2 - CD^2$ and $DB^2 = BC^2 - CD^2$. The right-hand sides are equal, so $AD = DB$: the point $D$ bisects the base.

For an equilateral triangle with side $a$ we get the general formula:

$$v = \sqrt{a^2 - \frac{a^2}{4}} = \sqrt{\frac{3a^2}{4}} = \frac{a\sqrt{3}}{2}$$

For $a = 30\,\text{cm}$ we have $v = 15\sqrt{3} \approx 25.98\,\text{cm}$, which agrees with the calculation above.

## Preveri se

? In three of the problems we are looking for a shorter side, in one for the hypotenuse. Which problem is the exception?
- The height of an isosceles triangle, if you know the base and the equal side.
~ Here the equal side is the hypotenuse and the height is a shorter side, so you subtract the squares.
+ The diagonal of a rectangle, if you know both sides.
- The distance between a ladder and a wall, if you know the length of the ladder and the height it reaches.
~ The ladder lies opposite the right angle between the wall and the ground, so it is the hypotenuse, and the distance from the wall is a shorter side.
- The length of a ramp on the ground, if you know the sloping surface and the height.
~ The sloping surface is the hypotenuse, and the length on the ground is a shorter side.
> The diagonal lies opposite the right angle at a vertex of the rectangle, so it is the hypotenuse and we add the squares of the sides. In the other three problems the hypotenuse is known.

? A basketball court measures $28\,\text{m} \times 15\,\text{m}$. What is its diagonal, rounded to a tenth?
- $43\,\text{m}$
~ This is the sum of the sides, the path along the edge. The straight path is shorter: add the squares and take the square root.
- $1009\,\text{m}$
~ This is $d^2$. At the end you still have to take the square root.
+ $31.8\,\text{m}$
- $23.6\,\text{m}$
~ You subtracted the squares. The diagonal is the hypotenuse, so we add the squares; it must also be longer than $28\,\text{m}$.
> $d = \sqrt{28^2 + 15^2} = \sqrt{784 + 225} = \sqrt{1009} \approx 31.8\,\text{m}$.

? We increase the base of an isosceles triangle, while the equal sides stay the same. What happens to the height to the base?
- It increases, because the triangle is bigger.
~ A bigger base does not mean a higher triangle. Since the equal sides stay the same, the top comes down.
- It stays the same, because the equal sides have not changed.
~ The equal side is the hypotenuse. If the hypotenuse stays and one shorter side grows, the other one changes.
+ It decreases, because with the same hypotenuse (the equal side) one shorter side grows, so the other one must fall.
> $v^2 = b^2 - \left(\frac{a}{2}\right)^2$: when $\frac{a}{2}$ increases, we subtract more, so $v$ is smaller.

? Luka is calculating the height of an isosceles triangle with base $16\,\text{cm}$ and equal side $10\,\text{cm}$. (1) The hypotenuse is the equal side, $10\,\text{cm}$. (2) One shorter side is half of the base, $8\,\text{cm}$. (3) $v^2 = 10^2 + 8^2 = 164$. (4) $v = \sqrt{164} \approx 12.8\,\text{cm}$. In which step is the mistake?
- In step (1).
~ The equal side really does lie opposite the right angle at the foot of the height, so it is the hypotenuse.
- In step (2).
~ The height bisects the base, so the shorter side really is $8\,\text{cm}$.
+ In step (3).
- In step (4).
~ The square root was taken correctly; it is the value under the root that is already wrong.
> We are looking for a shorter side, so he should have subtracted: $v^2 = 100 - 64 = 36$, $v = 6\,\text{cm}$. The height $12.8\,\text{cm}$ would be longer than the equal side, which is not possible.

? The straight sliding surface of a slide is $3.4\,\text{m}$ long, and the vertical ladder to the top is $1.6\,\text{m}$ long. The ground is horizontal. How far from the foot of the ladder does the slide end?
- $1.8\,\text{m}$
~ You subtracted the lengths. The theorem holds for squares: first square, then subtract and take the square root.
- $3.8\,\text{m}$
~ You added the squares, so the result is longer than the sliding surface. That is the hypotenuse, and you are looking for a shorter side.
+ $3\,\text{m}$
- $9\,\text{m}$
~ This is the square of the distance we are looking for. Now take the square root: $\sqrt{9} = 3$.
> The sliding surface is the hypotenuse: $\sqrt{3.4^2 - 1.6^2} = \sqrt{11.56 - 2.56} = \sqrt{9} = 3\,\text{m}$.

:::simboli
a | side of a rectangle; base of an isosceles triangle; in Example 3 the side on the ground | | | the meaning depends on the shape
b | the other side of a rectangle; equal side of an isosceles triangle; in Example 3 the height | | |
c | hypotenuse | c^2 = a^2 + b^2 | | lies opposite the right angle
d | diagonal of a rectangle | d = \sqrt{a^2 + b^2} | | the hypotenuse in the rectangle
v | height to the base | v = \sqrt{b^2 - \left(\frac{a}{2}\right)^2} | | a shorter side of the right-angled triangle
S | area of a triangle | S = \frac{a \cdot v}{2} | |
:::
