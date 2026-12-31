---
izvirnik: 97328f89cb98
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a $400\,\text{m}$ race the runners do not start in a line. A runner in an outer lane stands several metres ahead of the neighbour in the inner lane. It looks unfair, but it is not: in the bends the outer lane follows a larger circle, so without the stagger it would be longer.

The surprise comes when you ask by how much. The two bends of the track together form one circle, and the neighbouring lane is only $1.22\,\text{m}$ further from its centre. Would the difference be greater in a stadium with large bends than in one with small bends? Most people say yes. In fact the extra distance is always approximately $7.7\,\text{m}$, whatever the size of the bend.

You will calculate for yourself how this is possible. For that you need the circumference of a circle and a special number, $\pi$. Along the way you will also meet the area of a circle, which you need for everything round: targets, playing fields, wheels and balls.

## Razlaga

**A measurement at training.** Pupils wrapped a measuring tape around three round pieces of sports equipment and so measured their **circumference** $o$, the length of the line that bounds the circle. They also measured the **diameter** $d$, the line segment through the centre from edge to edge. Then they divided the circumference by the diameter.

| Object | diameter $d$ | circumference $o$ | $o : d$ |
|---|---|---|---|
| ice hockey puck | $7.6\,\text{cm}$ | $23.9\,\text{cm}$ | $3.145$ |
| frisbee | $27\,\text{cm}$ | $84.8\,\text{cm}$ | $3.141$ |
| basketball hoop | $45\,\text{cm}$ | $141.4\,\text{cm}$ | $3.142$ |

The objects are of very different sizes. But the quotient $o : d$ is almost the same; the small differences come from measuring.

:::premisli
The centre circle on a football pitch has a diameter of $18.3\,\text{m}$. Predict: will its quotient $o : d$ be greater than, less than or equal to that of the puck?
---
Equal, approximately $3.14$. Every circle is just an enlargement or a reduction of another. However many times larger the diameter is, the circumference is the same number of times larger, so the quotient does not change.
:::

**The number $\pi$.** We call this constant quotient $\pi$ (read “pi”):

$$\pi = \frac{o}{d} = 3.14159\ldots$$

It has infinitely many decimals and they do not repeat. So $\pi$ is not a fraction, and we cannot write it exactly as a decimal number. In calculations we take the approximation $\pi \approx 3.14$ or leave $\pi$ in the result.

**Circumference.** From $\dfrac{o}{d} = \pi$ it follows that $o = \pi d$. The **radius** $r$ is the distance from the centre to the circle, and the diameter is twice the radius: $d = 2r$. So

$$o = \pi d = 2\pi r$$

The circumference is a length, so we measure it in $\text{cm}$, $\text{m}$ and other units of length.

**Area: from sectors to a rectangle.** We cut a circle like a cake into equal **sectors**. We turn half of them with the tip up and half with the tip down, and put them side by side alternately. In the simulation below (Area of a circle from sectors) increase the number of sectors. Watch how the wavy edges straighten out and the shape looks more and more like a rectangle.

With very many sectors this “rectangle” has:

- height $r$, because the side of each sector is a radius,
- base $\pi r$, which is half of the circumference, $\dfrac{2\pi r}{2}$.

:::premisli
Why is the base only half of the circumference and not the full circumference?
---
The arcs of all the sectors together make up the circumference of the circle. Half of the sectors have their arc at the bottom and half at the top, so only half of the circumference lies on each long side, $\pi r$.
:::

The area of a rectangle is base times height, so $\pi r \cdot r$. The area of a circle is

$$p = \pi r^2$$

First we square the radius, and only then multiply by $\pi$. We measure area in square units, for example $\text{cm}^2$ or $\text{m}^2$.

**Which formula?** For a length (a rim, a ribbon, the distance of one turn of a wheel) you take the circumference; for a surface (how much it covers, how much paint) you take the area. If you know the circumference or the area, you get the radius with the inverse operation:

$$r = \frac{o}{2\pi} \qquad r = \sqrt{\frac{p}{\pi}}$$

## Rešeni primeri

### Example 1 (easier): the centre circle on a basketball court

The centre circle on a basketball court has a radius of $1.8\,\text{m}$. What are its circumference and area? Use $\pi \approx 3.14$ and round to two decimal places.

**Podatki:** $r = 1.8\,\text{m}$, $\pi \approx 3.14$
**Iščemo:** the circumference $o$ and the area $p$

:::formula
$o = 2\pi r$, $\quad p = \pi r^2$
:::

**Rešitev:**

1. Circumference: $o = 2 \cdot 3.14 \cdot 1.8 = 11.304\,\text{m}$, which is $11.30\,\text{m}$ when rounded.
2. For the area we first square the radius: $1.8^2 = 3.24$.
3. $p = 3.14 \cdot 3.24 = 10.1736\,\text{m}^2$, rounded $10.17\,\text{m}^2$.
4. Does it make sense: a square that just encloses the circle has side $3.6\,\text{m}$ and area $3.6^2 = 12.96\,\text{m}^2$. The circle is somewhat smaller, as it must be.
5. Answer: the circumference of the circle is approximately $11.30\,\text{m}$ and the area approximately $10.17\,\text{m}^2$.

### Example 2: an archery target

An archery target for $70\,\text{m}$ competitions has a diameter of $122\,\text{cm}$. How many square metres of paper are needed for one target? Use $\pi \approx 3.14$ and round to two decimal places.

**Podatki:** $d = 122\,\text{cm}$, $\pi \approx 3.14$
**Iščemo:** the area $p$ in $\text{m}^2$

:::formula
$r = \dfrac{d}{2}$, $\quad p = \pi r^2$
:::

**Rešitev:**

1. The formula needs the radius, so we halve the diameter: $r = 122 : 2 = 61\,\text{cm}$.
2. We square: $61^2 = 3721$.
3. $p = 3.14 \cdot 3721 = 11\,683.94\,\text{cm}^2$.
4. One square metre has $10\,000\,\text{cm}^2$, so we divide by $10\,000$ and get approximately $1.17\,\text{m}^2$.
5. Answer: approximately $1.17\,\text{m}^2$ of paper is needed for one target. If you used the diameter instead of the radius, you would get four times too much.

### Example 3 (harder): the stagger on an athletics track

The two bends of an athletics track together form a circle. A runner in the first lane runs along a circle with radius $36.5\,\text{m}$, and a runner in the second lane along a circle that is $1.22\,\text{m}$ further from the centre. How much longer is the path in the bends for the runner in the second lane? Use $\pi \approx 3.14$.

**Podatki:** $r_1 = 36.5\,\text{m}$, lane width $1.22\,\text{m}$, $\pi \approx 3.14$
**Iščemo:** the difference between the paths $o_2 - o_1$

:::formula
$o = 2\pi r$
:::

**Rešitev:**

1. Radius of the second lane: $r_2 = 36.5 + 1.22 = 37.72\,\text{m}$.
2. The path in the first lane: $o_1 = 2 \cdot 3.14 \cdot 36.5 = 229.22\,\text{m}$.
3. The path in the second lane: $o_2 = 2 \cdot 3.14 \cdot 37.72 = 236.8816\,\text{m}$.
4. Difference: $236.8816 - 229.22 = 7.6616$, so approximately $7.66\,\text{m}$.
5. Why the size of the bend does not matter: we take out the common factor $2\pi$, $o_2 - o_1 = 2\pi r_2 - 2\pi r_1 = 2\pi(r_2 - r_1)$. Only the lane width is left: $2 \cdot 3.14 \cdot 1.22 = 7.6616$.
6. Answer: in the bends the runner in the second lane has a path approximately $7.66\,\text{m}$ longer, so they start ahead of their neighbour. With a larger or smaller bend the difference would be the same.

### Example 4: your turn

With a rope $25.12\,\text{m}$ long a coach marks out a circular playing area on the grass for a warm-up game. What is the area of the playing area? Use $\pi \approx 3.14$.

**Podatki:** $o = 25.12\,\text{m}$, $\pi \approx 3.14$
**Iščemo:** the area $p$

:::formula
$r = \dfrac{o}{2\pi}$, $\quad p = \pi r^2$
:::

**Rešitev:**

1. The rope lies along the edge of the playing area, so its length is the circumference.
2. For the area we need the radius, so we express it from the circumference: $r = \dfrac{25.12}{2 \cdot 3.14} = \dfrac{25.12}{6.28}$.
3. Your turn: calculate $r$, then also the area $p$.

:::premisli
What are $r$ and $p$?
---
$r = 4\,\text{m}$, because $6.28 \cdot 4 = 25.12$. Area: $p = 3.14 \cdot 4^2 = 3.14 \cdot 16 = 50.24\,\text{m}^2$.
:::

## Pogoste napake

- **Diameter instead of radius.** “The target has a diameter of $122\,\text{cm}$, so $p = 3.14 \cdot 122^2$.” The formula $\pi r^2$ needs the radius. The diameter is twice as long and its square four times as large, so the area is four times too large. Correction: in every problem first write down $r$.
- **Formulas swapped.** “For the circumference I take $\pi r^2$.” The circumference is a length, but $\pi r^2$ gives square units. Correction: check the unit, $\text{m}$ for the circumference and $\text{m}^2$ for the area.
- **Squaring in the wrong place.** “$\pi r^2$ is the same as $(\pi r)^2$” or “$r^2 = 2r$”. Only the radius is squared, $r^2 = r \cdot r$: for $r = 3$ we have $r^2 = 9$, not $6$. Correction: first calculate $r^2$, and only then multiply by $\pi$.
- **“Twice the radius, twice the area.”** This is true for the circumference, not for the area: for the radius $2r$ the area is $\pi (2r)^2 = 4\pi r^2$. Correction: when the radius changes, calculate both areas and compare them.
- **“$\pi$ is exactly $3.14$” or “exactly $\frac{22}{7}$”.** Both are only approximations, so a result with $3.14$ is not completely exact. Correction: in the answer write $\approx$ or leave $\pi$ in the result, for example $p = 16\pi\,\text{m}^2$.

## Povzetek

- The number $\pi$ is the quotient of the circumference and the diameter, the same for all circles: $\pi \approx 3.14$.
- The diameter is twice the radius: $d = 2r$.
- Circumference of a circle: $o = \pi d = 2\pi r$ (unit of length).
- Area of a circle: $p = \pi r^2$ (square unit); the sectors fit together into a rectangle $\pi r$ by $r$.
- Radius from the circumference: $r = \dfrac{o}{2\pi}$; from the area: $r = \sqrt{\dfrac{p}{\pi}}$.
- Twice the radius: the circumference is twice as long, the area four times as large.
- If we increase the radius by $a$, the circumference increases by $2\pi a$, whatever the size of the circle.

## Drugače: Z analogijo

Imagine an archery target wound from a very thin strip, the way a roll of sticky tape is wound. We cut it with a straight cut from the edge to the centre and straighten all the rings on a table, each into a straight strip.

The strip from the centre has almost no length. The strip from the outer edge is as long as the circumference, $2\pi r$. The strips in between get longer and longer, evenly from the shortest to the longest. Stacked one above the other they form a triangle with base $2\pi r$ and height $r$.

You already know the area of a triangle, half of the base times the height:

$$p = \frac{2\pi r \cdot r}{2} = \pi r^2$$

We got the same as with the sectors, just by another route.

For the number $\pi$ itself, a comparison with a currency exchange office where the rate never changes is helpful. From diameter to circumference you always “exchange” with the same factor, just as metres to centimetres always with $100$. The factor for circles is $\pi$.

## Drugače: Bolj natančno

**Why is $\dfrac{o}{d}$ the same for all circles?** Any two circles are similar: we get one from the other by enlarging it. If we make the radius $k$ times as large, all the lengths in the picture become $k$ times as large, including the circumference. So the quotient $\dfrac{k \cdot o}{k \cdot d}$ is equal to $\dfrac{o}{d}$.

**How much is $\pi$ exactly?** The Greek mathematician Archimedes drew a regular $96$-gon inside a circle and one around it, and calculated their perimeters. In this way he proved that $\pi$ is between $3\frac{10}{71}$ and $3\frac{1}{7}$. So the fraction $\frac{22}{7}$ is a slightly too large approximation. That $\pi$ is not a fraction was proved in 1761 by Johann Heinrich Lambert; such a proof goes beyond primary school.

**How exact is the derivation with sectors?** With a finite number of sectors the shape is not a true rectangle, because its edges are made of arcs. The narrower the sectors, the more the arcs straighten out, and the area gets closer and closer to $\pi r \cdot r$. The exact area of the circle is the limit of this process, $p = \pi r^2$. We prove this rigorously in secondary school.

## Preveri se

? A PE teacher measures the rim of a round basket for balls and divides it by the diameter of the basket. What does she get?
+ The number $\pi$, approximately $3.14$.
- The radius of the basket.
~ You get the radius if you divide the diameter by $2$. The circumference divided by the diameter is something else.
- The area of the bottom of the basket.
~ The area is $\pi r^2$ and has square units. The quotient of two lengths is a number without a unit.
- A number that is greater for a larger basket.
~ For a larger basket both the circumference and the diameter are greater, but their quotient stays the same.
> The quotient of the circumference and the diameter is the same for every circle. This is how the number $\pi$ is defined.

? Put the circles in order by area from the smallest to the largest. A: $r = 3\,\text{cm}$, B: $d = 5\,\text{cm}$, C: $o = 12.56\,\text{cm}$. Use $\pi \approx 3.14$.
+ C, B, A
- A, B, C
~ You compared the given numbers $3$, $5$ and $12.56$, but they stand for different quantities. First calculate the radius from each of them.
- C, A, B
~ For B you took the diameter $5\,\text{cm}$ as the radius. The radius is $2.5\,\text{cm}$.
- B, A, C
~ For C you divided the circumference only by $\pi$ and got $r = 4\,\text{cm}$. The correct value is $r = \dfrac{o}{2\pi} = 2\,\text{cm}$.
> The radii are A $3\,\text{cm}$, B $2.5\,\text{cm}$, C $2\,\text{cm}$. The areas: C $12.56\,\text{cm}^2$, B $19.625\,\text{cm}^2$, A $28.26\,\text{cm}^2$.

? What happens to the circumference and the area of a circle if we double the radius?
- Both double.
~ The circumference does, but the area does not: in $\pi r^2$ the radius is squared, so $\pi(2r)^2 = 4\pi r^2$.
+ The circumference doubles, the area becomes four times as large.
- The circumference becomes four times as long, the area doubles.
~ You swapped the formulas. The circumference $2\pi r$ grows like the radius, the area $\pi r^2$ like the square of the radius.
- Both become four times as large.
~ There is a square only in the formula for the area. In $2\pi r$ the two is a factor, not a power.
> The new circumference is $2\pi \cdot 2r = 2 \cdot (2\pi r)$, and the new area is $\pi (2r)^2 = 4 \cdot \pi r^2$.

? A bicycle wheel has a diameter of $60\,\text{cm}$. How far does it travel in $10$ turns? Use $\pi \approx 3.14$.
+ $18.84\,\text{m}$
- $37.68\,\text{m}$
~ In $2\pi r$ you used the diameter instead of the radius. With the diameter, use $o = \pi d$.
- $1.884\,\text{m}$
~ This is the distance of one turn. In ten turns the wheel travels ten times as far.
- $282.6\,\text{m}$
~ You calculated with the area $\pi r^2$. The distance of one turn is the circumference, not the area.
> One turn: $o = 3.14 \cdot 60 = 188.4\,\text{cm}$. Ten turns: $1884\,\text{cm}$, which is $18.84\,\text{m}$.

? A circle has a diameter of $10\,\text{cm}$. What is its area? Use $\pi \approx 3.14$.
- $314\,\text{cm}^2$
~ You used the diameter instead of the radius, so the area is four times too large.
+ $78.5\,\text{cm}^2$
- $31.4\,\text{cm}^2$
~ This is the circumference, $\pi d$, and it has a unit of length. The area is $\pi r^2$.
- $62.8\,\text{cm}^2$
~ This is $2\pi$ times the diameter, the circumference with the wrong radius. The area needs $r^2$.
> The radius is $5\,\text{cm}$, so $p = 3.14 \cdot 5^2 = 3.14 \cdot 25 = 78.5\,\text{cm}^2$.

:::simboli
o | circumference of a circle (length of the circle) | o = 2\pi r | | also o = π · d
d | diameter | d = 2r |
r | radius | r = \dfrac{d}{2} | | distance from the centre to the circle
p | area of a circle | p = \pi r^2 |
:::
