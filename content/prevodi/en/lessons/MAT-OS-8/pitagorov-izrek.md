---
izvirnik: f6342dbbdbdd
stanje: preverjeno
demo: pitagora
avtor: AI
---

## Zakaj se tega učimo

A bricklayer has to set out the corner of a shed at a right angle, but he has no set square to hand. All he has is a rope with knots that divide its length into $12$ equal parts. He will stretch the rope into a triangle so that the vertices are exactly at knots.

**A puzzle before you read on:** into which three parts must he divide the $12$ units so that the triangle has a right angle? Draw a few possibilities on squared paper or try it with a piece of string and a ruler.

The triangle $4$, $4$, $4$ is equilateral; all its angles measure $60^\circ$. The triangle $2$, $5$, $5$ is narrow and pointed. You get a right angle with the division $3$, $4$, $5$: the angle between the sides of $3$ and $4$ parts is a right angle.

Builders still use this trick today. They measure $60\,\text{cm}$ along one wall and $80\,\text{cm}$ along the other. If the distance between the marks is exactly $100\,\text{cm}$, the corner is a right angle.

Why do exactly the numbers $3$, $4$ and $5$ work? The answer is given by **Pythagoras' theorem**. With it you can calculate the third side of a right-angled triangle without measuring it: the length of a diagonal brace on a door, of a roof beam or of a ladder against a wall.

## Razlaga

We will build up the theorem piece by piece. After each piece there is a short question to check whether you understand it.

**1. Legs and hypotenuse.** A right-angled triangle has one right angle. The sides that enclose this angle are called the **legs** (usually $a$ and $b$). The side that lies opposite the right angle is the **hypotenuse** ($c$). The hypotenuse is always the longest side of the triangle.

*Preveri:* In the triangle from the puzzle (sides $3$, $4$, $5$), which side is the hypotenuse? *Odgovor:* the side with $5$ parts, because it lies opposite the right angle.

**2. Squares on the sides.** On each side draw a square facing outwards. The square on the side $3$ has area $3^2 = 9$, the square on the side $4$ has area $4^2 = 16$, and the square on the side $5$ has area $5^2 = 25$. Notice: $9 + 16 = 25$.

The same happens with other right-angled triangles. We measured the hypotenuse with a ruler:

| leg $a$ | leg $b$ | $a^2 + b^2$ | measured $c$ |
|---|---|---|---|
| $3$ | $4$ | $9 + 16 = 25$ | $5$ |
| $6$ | $8$ | $36 + 64 = 100$ | $10$ |
| $5$ | $12$ | $25 + 144 = 169$ | $13$ |

In every row the sum in the third column is exactly the square of the measured hypotenuse: $25 = 5^2$, $100 = 10^2$, $169 = 13^2$.

In the simulation below (Pythagoras' theorem with squares) set the legs to $6$ and $8$ and switch on “show unit squares”. Count them: the squares on the legs together have exactly as many little squares as the square on the hypotenuse.

*Preveri:* The squares on the legs have areas $25\,\text{cm}^2$ and $144\,\text{cm}^2$. What is the area of the square on the hypotenuse? *Odgovor:* $169\,\text{cm}^2$.

**3. The theorem.** What we noticed holds in every right-angled triangle. The sum of the squares of the legs equals the square of the hypotenuse:

$$a^2 + b^2 = c^2$$

The theorem is about the areas of squares. The two smaller squares together are as large as the large square.

:::premisli
Is $a + b = c$ also true for the lengths? Predict for the triangle $3$, $4$, $5$ before you look.
---
It is not true: $3 + 4 = 7$, but the hypotenuse measures only $5$. The path along both legs is a detour, while the hypotenuse is a straight shortcut between the same two vertices, so it is shorter. The equality holds for the areas of the squares, not for the lengths of the sides.
:::

**4. When we are looking for the hypotenuse.** From the theorem we get $c^2$, that is the area of the square on the hypotenuse. The side of a square is the square root of its area, so at the end we take the square root:

$$c = \sqrt{a^2 + b^2}$$

*Preveri:* The legs measure $6$ and $8$. What is $c^2$ and what is $c$? *Odgovor:* $c^2 = 100$, $c = \sqrt{100} = 10$.

**5. When we are looking for a leg.** The square of the hypotenuse is the sum of the squares of both legs. If we take the square of the known leg away from it, the square of the unknown one is left. Then we take the square root:

$$a = \sqrt{c^2 - b^2}$$

:::premisli
The hypotenuse measures $10\,\text{cm}$ and one leg $6\,\text{cm}$. Could the other leg measure $12\,\text{cm}$? Answer without calculating and say why.
---
No. The hypotenuse is the longest side, so each leg is shorter than $10\,\text{cm}$. The calculation confirms this: $10^2 - 6^2 = 64$, the other leg measures $8\,\text{cm}$. If you get more for a leg than for the hypotenuse, you added the squares instead of subtracting them.
:::

*Preveri:* The hypotenuse measures $13$ and one leg $12$. How long is the other? *Odgovor:* $\sqrt{169 - 144} = \sqrt{25} = 5$.

**6. The result is not always a whole number.** With legs $1$ and $1$ we get $c^2 = 2$ and $c = \sqrt{2}$. This is an irrational number, so we write it approximately: $c \approx 1.41$. In a workshop we round the result to a millimetre or a centimetre, depending on how precisely the tape measures.

*Preveri:* The legs measure $1\,\text{m}$ and $2\,\text{m}$. Between which two whole numbers does the hypotenuse lie? *Odgovor:* $c = \sqrt{5}$; since $4 < 5 < 9$, $c$ is between $2$ and $3$.

**7. The converse of the theorem is also true.** If three lengths satisfy $a^2 + b^2 = c^2$ (and $c$ is the longest), the triangle is right-angled. This is the bricklayer's trick from the introduction: $60^2 + 80^2 = 3600 + 6400 = 10\,000 = 100^2$, so the corner is a right angle. If the equality does not hold, the angle is not a right angle.

*Preveri:* Does a triangle with sides $4$, $5$ and $6$ have a right angle? *Odgovor:* no, because $16 + 25 = 41$, but $6^2$ is $36$.

## Rešeni primeri

### Example 1: a diagonal brace on a gate

A garden gate is $80\,\text{cm}$ wide and $150\,\text{cm}$ high. To stop it from sagging, a carpenter nails a diagonal brace across it from one corner to the opposite one. How long must the brace be?

**Podatki:** width $a = 80\,\text{cm}$, height $b = 150\,\text{cm}$, the corners of the gate are right angles
**Iščemo:** the length of the brace $c$

:::formula
The brace is the hypotenuse: $c = \sqrt{a^2 + b^2}$
:::

**Rešitev:**

1. The width and the height enclose a right angle, so they are the legs; the brace lies opposite it and is the hypotenuse.
2. The squares of the legs: $80^2 = 6400$ and $150^2 = 22\,500$.
3. We add, because we are looking for the hypotenuse: $c^2 = 6400 + 22\,500 = 28\,900$.
4. We take the square root, because we are looking for $c$ and not $c^2$: $c = \sqrt{28\,900} = 170\,\text{cm}$.
5. We check that it makes sense: $170\,\text{cm}$ is more than either leg, as it must be.
6. Answer: the brace must be $170\,\text{cm}$ long.

### Example 2: a ladder against a wall

A painter leans a ladder $2.5\,\text{m}$ long against a wall. Its lower end is $0.7\,\text{m}$ from the wall. How high up the wall does the ladder reach?

**Podatki:** length of the ladder $c = 2.5\,\text{m}$, distance from the wall $a = 0.7\,\text{m}$, the wall is perpendicular to the ground
**Iščemo:** the height $b$ that the ladder reaches

:::formula
We are looking for a leg: $b = \sqrt{c^2 - a^2}$
:::

**Rešitev:**

1. Sketch: the wall, the ground and the ladder form a right-angled triangle. The right angle is between the wall and the ground.
2. The ladder lies opposite the right angle, so it is the hypotenuse. The height on the wall is a leg.
3. The squares: $2.5^2 = 6.25$ and $0.7^2 = 0.49$.
4. We subtract, because we are looking for a leg: $b^2 = 6.25 - 0.49 = 5.76$.
5. We take the square root: $b = \sqrt{5.76} = 2.4\,\text{m}$.
6. Answer: the ladder reaches $2.4\,\text{m}$ high.

### Example 3: a roof beam

A house is $9.6\,\text{m}$ wide. The roof has two equal slopes that meet at the ridge. The ridge is in the middle, $1.4\,\text{m}$ above the top of the walls. A carpenter needs a beam from the ridge to the edge of the wall and another $0.6\,\text{m}$ past the edge, so that the roof overhangs the wall. How long must the beam be?

**Podatki:** width of the house $9.6\,\text{m}$, ridge in the middle, height of the ridge $b = 1.4\,\text{m}$, overhang past the wall $0.6\,\text{m}$
**Iščemo:** the length of the beam

:::formula
The part of the beam up to the edge of the wall: $c = \sqrt{a^2 + b^2}$, where $a$ is half of the width of the house. Then we add the overhang.
:::

**Rešitev:**

1. The ridge is in the middle, so the horizontal leg is half of the width: $a = 9.6 : 2 = 4.8\,\text{m}$.
2. The vertical leg is the height of the ridge, $b = 1.4\,\text{m}$. The right angle is below the ridge, where the vertical meets the horizontal.
3. The squares: $4.8^2 = 23.04$ and $1.4^2 = 1.96$.
4. $c^2 = 23.04 + 1.96 = 25$, so $c = \sqrt{25} = 5\,\text{m}$.
5. We add the overhang, which is not part of the triangle: $5 + 0.6 = 5.6\,\text{m}$.
6. Answer: the beam must be $5.6\,\text{m}$ long.

### Example 4: now you

A bricklayer marks out the foundations of a garden shed measuring $3\,\text{m} \times 5\,\text{m}$. He checks the corners with a diagonal. How long must the diagonal be if all the corners are right angles? Round the result to the nearest centimetre.

**Podatki:** sides of the rectangle $a = 3\,\text{m}$, $b = 5\,\text{m}$, the corners are right angles
**Iščemo:** the length of the diagonal $c$

:::formula
The diagonal divides the rectangle into two right-angled triangles, so $c = \sqrt{a^2 + b^2}$.
:::

**Rešitev:**

1. The sides of the rectangle are the legs, the diagonal is the hypotenuse.
2. $c^2 = 3^2 + 5^2 = 9 + 25 = 34$.
3. The number $34$ is not a perfect square. Take the square root yourself, round it and check by squaring:

:::premisli
First predict: is $c = \sqrt{34}$ closer to $5$ or to $6$? Then calculate it and round it to the nearest centimetre.
---
$c \approx 5.83\,\text{m}$. Since $25 < 34 < 36$, the root lies between $5$ and $6$, closer to $6$. Check: $5.83^2 = 33.9889$, which is very close to $34$. If the bricklayer measures $5.83\,\text{m}$, the diagonal agrees with the calculation to the nearest centimetre, so the corners are right angles.
:::

## Pogoste napake

- **The hypotenuse in the wrong place.** The pupil thinks: “I am given $5$ and $13$, so $c = \sqrt{5^2 + 13^2}$.” The mistake is that $13$ is not necessarily a leg. First find the right angle; the side opposite it is $c$, no matter how it is drawn or which one is given last.
- **Forgetting the root.** The pupil gets $c^2 = 100$ and writes $c = 100$. This is the area of the square on the hypotenuse, not a length. At the end we always take the square root: $c = 10$.
- **Adding when looking for a leg.** Out of habit the pupil adds: $13^2 + 5^2 = 194$. This gives a leg longer than the hypotenuse, which is impossible. When you are looking for a leg, you subtract the squares.
- **The root of a sum split into a sum.** The pupil writes $\sqrt{5^2 + 12^2} = 5 + 12 = 17$. The root of a sum is not the sum of the roots: $\sqrt{25 + 144} = \sqrt{169} = 13$.
- **Using the theorem in a triangle without a right angle.** The pupil calculates $c$ with Pythagoras' theorem in an equilateral triangle. The theorem holds only if one angle is a right angle; otherwise $a^2 + b^2$ is not equal to $c^2$.

## Povzetek

- Right-angled triangle: the legs $a$ and $b$ enclose the right angle, the hypotenuse $c$ lies opposite it and is the longest side.
- Pythagoras' theorem: $a^2 + b^2 = c^2$. It is about the areas of the squares on the sides.
- Hypotenuse: $c = \sqrt{a^2 + b^2}$. Leg: $a = \sqrt{c^2 - b^2}$. At the end we always take the square root.
- The result can be irrational ($\sqrt{2} \approx 1.41$); we write it with $\approx$ and round it.
- Converse: if three lengths satisfy $a^2 + b^2 = c^2$, the triangle is right-angled (the bricklayer's rule $3$, $4$, $5$).
- In word problems first draw a sketch and mark the right angle.

## Drugače: Na sliki

Imagine that the squares on the sides are paved with $1 \times 1$ tiles. On the leg $3$ there is a square of $3 \cdot 3 = 9$ tiles, on the leg $4$ a square of $16$ tiles. You can rearrange all $25$ tiles so that they exactly cover the square on the hypotenuse, which has side $5$.

So the theorem is first of all about **areas**: the two smaller squares together are as large as the large one. You get the length of the side only when you take the square root of the area.

In the simulation Pythagoras' theorem with squares, move the sliders for the legs and watch the numbers of little squares. The squares on the legs together always have as many little squares as the square on the hypotenuse. With legs $1$ and $1$ there are $2$ of these little squares, but the hypotenuse is not a whole number.

## Drugače: Bolj natančno

**Why does the theorem hold for every right-angled triangle?** Take four equal right-angled triangles with legs $a$ and $b$ and two equal large squares with side $a + b$.

- In the first large square, place the triangles in all four corners so that their hypotenuses enclose a tilted square in the middle. A square with side $c$ is left uncovered, that is the area $c^2$.
- In the second large square, put the triangles together in pairs into rectangles $a \times b$ and place the two rectangles in opposite corners. Squares with sides $a$ and $b$ are left uncovered, that is the area $a^2 + b^2$.

The two large squares are equal, and in both of them the four equal triangles cover the same area. So the uncovered area is also the same: $a^2 + b^2 = c^2$.

**Pythagorean triples.** Whole-number triples that satisfy the theorem are, for example, $3, 4, 5$; $5, 12, 13$; $8, 15, 17$; $7, 24, 25$. It also holds for their multiples, e.g. $6, 8, 10$ or $60, 80, 100$. That is why bricklayers can measure $60\,\text{cm}$, $80\,\text{cm}$ and $100\,\text{cm}$ instead of $3$, $4$, $5$.

## Preveri se

? Which statement about a right-angled triangle is correct?
+ The hypotenuse lies opposite the right angle and is the longest side.
- The hypotenuse is the side that is drawn slanting in the sketch.
~ We can rotate the sketch. The hypotenuse is determined by the right angle: it lies opposite it.
- Pythagoras' theorem holds for every triangle.
~ The theorem holds only for triangles with a right angle. For example, for $4$, $5$, $6$ we have $16 + 25 \ne 36$.
- For the lengths of the sides, $a + b = c$.
~ The equality holds for the squares: $a^2 + b^2 = c^2$. For $3$, $4$, $5$ we have $3 + 4 = 7$, not $5$.
> The legs enclose the right angle and the hypotenuse lies opposite it. Since $c^2 = a^2 + b^2$ is greater than $a^2$ and $b^2$, $c$ is the longest side.

? The hypotenuse measures $13\,\text{cm}$ and one leg $5\,\text{cm}$. How long is the other leg?
- $8\,\text{cm}$
~ This is $13 - 5$. We subtract squares, not lengths: $13^2 - 5^2$.
- approximately $13.9\,\text{cm}$
~ This is $\sqrt{13^2 + 5^2}$. For a leg we subtract the squares; a leg cannot be longer than the hypotenuse.
+ $12\,\text{cm}$
- $144\,\text{cm}$
~ This is the square of the leg you are looking for. At the end you still have to take the square root.
> $b^2 = 13^2 - 5^2 = 169 - 25 = 144$, $b = \sqrt{144} = 12\,\text{cm}$.

? Jure calculated the hypotenuse: $c = \sqrt{5^2 + 12^2} = 5 + 12 = 17$. Where is the mistake?
- He should have subtracted the squares, not added them.
~ Jure is looking for the hypotenuse, so adding the squares is correct.
+ We must not split the root of a sum into a sum; the correct result is $\sqrt{169} = 13$.
- He forgot to take the square root.
~ Jure did not forget to take the square root, he took it wrongly: he split the root into a sum.
- There is no mistake, the hypotenuse measures $17$.
~ Check: $5^2 + 12^2 = 169$, $17^2 = 289$. The numbers are not equal, so $17$ cannot be right.
> $\sqrt{5^2 + 12^2} = \sqrt{25 + 144} = \sqrt{169} = 13$. In general $\sqrt{a^2 + b^2} \ne a + b$.

? Triangle A has sides $6$, $8$, $10$, and triangle B has sides $5$, $6$, $8$. What is true?
+ A is right-angled, B is not.
- Both are right-angled, because in both the longest side is $8$ or $10$.
~ Every triangle has a longest side. What decides is the equality $a^2 + b^2 = c^2$.
- B is right-angled, because $5 + 6 > 8$.
~ $5 + 6 > 8$ only tells us that the triangle exists. For a right angle we need the equality of the squares.
- Neither is right-angled.
~ For A we have $36 + 64 = 100 = 10^2$, so A has a right angle.
> A: $6^2 + 8^2 = 100 = 10^2$, right-angled. B: $5^2 + 6^2 = 61$, $8^2 = 64$, not right-angled.

? A carpenter is making a rectangular frame with sides $60\,\text{cm}$ and $80\,\text{cm}$. How long must the diagonal be for the corners to be right angles?
- $140\,\text{cm}$
~ This is the sum of the sides. The diagonal is a shortcut, so it is shorter than $60 + 80$.
+ $100\,\text{cm}$
- $10\,000\,\text{cm}$
~ This is $c^2$, the area of the square on the diagonal. At the end we take the square root: $\sqrt{10\,000} = 100$.
- approximately $52.9\,\text{cm}$
~ This is $\sqrt{80^2 - 60^2}$. The diagonal is the hypotenuse, so we add the squares.
> $c^2 = 60^2 + 80^2 = 3600 + 6400 = 10\,000$, $c = 100\,\text{cm}$. If the carpenter measures a different diagonal, the frame is not rectangular.

:::simboli
a, b | legs of a right-angled triangle | | | the legs enclose the right angle
c | hypotenuse | c = \sqrt{a^2 + b^2} | | lies opposite the right angle, the longest side
:::
