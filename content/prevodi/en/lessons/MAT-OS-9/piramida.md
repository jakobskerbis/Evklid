---
izvirnik: ffe09ca1102b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A neighbour is going to re-cover the roof of his garden shed. The roof has the shape of a square pyramid: at the bottom there is a square with side $4\,\text{m}$, and the apex is $1.5\,\text{m}$ higher. Roofing costs $15\,\text{€}$ per square metre. How much will he pay?

A quick answer would be $4 \cdot 4 = 16\,\text{m}^2$ and $16 \cdot 15 = 240\,\text{€}$. But $16\,\text{m}^2$ is the area of the floor under the roof. The roofing lies on four sloping triangles, which together are larger than the floor. For their area you need the height of a triangle measured along the roof, not the vertical height $1.5\,\text{m}$. In a pyramid these are two different heights, and they are connected by Pythagoras' theorem.

Pyramids are the roofs of towers and sheds, tents, decorations, candles and Egyptian tombs. You already know the prism, so we will build the pyramid from the differences: what is different about it?

## Razlaga

**1. From a prism to a pyramid.** Take a right prism and shrink its upper base to a single point. The rectangular side faces narrow into triangles that meet at this point. You get a **pyramid**.

A pyramid is a geometric solid with one **base** (a polygon) and **lateral faces**, which are triangles with a common vertex, the **apex**. The sides of the base are the **base edges**, and the line segments from the vertices of the base to the apex are the **lateral edges**. All the lateral faces together are the **lateral surface**. We name a pyramid after its base: triangular, quadrilateral, pentagonal and so on.

**2. Regular pyramid.** If the base is a regular polygon and the apex lies exactly above its centre, the pyramid is **regular**. Then all the lateral faces are congruent isosceles triangles. We calculate with regular pyramids, most often with the regular square pyramid: its base is a square with edge $a$.

**3. What is different from a prism.** The same base $O$ and the same height $v$, but a different solid:

| Property | Prism | Pyramid |
|---|---|---|
| bases | 2 | 1 |
| lateral faces | rectangles | triangles |
| heights | $v$ | $v$ and $v_s$ |
| lateral surface area | $o \cdot v$ | $n \cdot \dfrac{a \cdot v_s}{2}$ |
| surface area | $2O + \mathrm{LSA}$ | $O + \mathrm{LSA}$ |
| volume | $O \cdot v$ | $\dfrac{O \cdot v}{3}$ |

Here $n$ is the number of lateral faces, and $v_s$ is the second height of the pyramid, which you will meet in point 4. We explain each row below.

**4. Two heights.** A prism has one height, but a pyramid has two, and we must tell them apart:

- **height of the pyramid** $v$: the distance from the apex to the base, measured perpendicular to it (straight down),
- **slant height** $v_s$: the height of a lateral triangle on its base edge; it lies on the sloping face.

We cut a regular square pyramid vertically through the apex, parallel to one base edge. In the section we see an isosceles triangle, which the height $v$ divides in half:

:::risba skica
opis: Vertical section of a regular square pyramid with base edge 6 and height 4. The isosceles triangle has base 6 and its apex 4 units above the midpoint of the base. The vertical dashed height of the pyramid 4, half of the base edge 3 and the sloping slant height 5 form a right-angled triangle with the right angle below the apex.
območje: -1; -1,5 .. 8; 5
enota: 32
lik: 0; 0 -> 6; 0 -> 3; 4 | siva
črta: 3; 0 -> 3; 4 | modra | črtkano
črta: 3; 0 -> 6; 0 | oranžna | debelo
črta: 6; 0 -> 3; 4 | zelena | debelo
pravikot: 3; 0 | 3; 4 | 6; 0
napis: 3; 2 | v = 4 | levo
napis: 4,5; 0 | a/2 = 3 | pod
napis: 4,6; 2,2 | v_s = 5 | desno
napis: 3; 4 | apex | nad
:::

In the right-angled triangle the two shorter sides are $v$ and half of the base edge $\dfrac{a}{2}$, and the hypotenuse is $v_s$:

$$v_s^2 = v^2 + \left(\frac{a}{2}\right)^2$$

So in a regular pyramid $v_s$ is always longer than $v$. In the drawing $v_s = \sqrt{16 + 9} = 5$.

The **lateral edge** $s$ is a hypotenuse too. In a lateral face, the slant height $v_s$ and half of the base edge $\dfrac{a}{2}$ form a right-angled triangle with hypotenuse $s$, so $s^2 = v_s^2 + \left(\dfrac{a}{2}\right)^2$. For the pyramid in the drawing $s^2 = 25 + 9 = 34$ and $s \approx 5.8$.

**5. Lateral surface and surface area.** In a prism the lateral faces are rectangles with height $v$. In a regular pyramid the lateral surface is made up of $n$ congruent triangles with base $a$ and height $v_s$:

$$\mathrm{LSA} = n \cdot \frac{a \cdot v_s}{2}$$

For a square pyramid $n = 4$, so $\mathrm{LSA} = 2 a v_s$. Because $n \cdot a$ is the perimeter of the base $o$, the lateral surface area is also $\dfrac{o \cdot v_s}{2}$: a triangle is half of a rectangle with the same base and height.

The second difference: there is only one base, so

$$P = O + \mathrm{LSA}$$

:::premisli
Go back to the shed from the introduction ($a = 4\,\text{m}$, $v = 1.5\,\text{m}$, roofing $15\,\text{€}$ per $\text{m}^2$). First predict: will the roof be larger or smaller than the $16\,\text{m}^2$ of floor? Then calculate the price of the roofing.
---
Larger. We can divide the floor into four triangles with a vertex at the centre of the square and height $\dfrac{a}{2} = 2\,\text{m}$. The triangles of the roof have the same bases but height $v_s$, which as a hypotenuse is longer than $2\,\text{m}$. Calculation: $v_s = \sqrt{1.5^2 + 2^2} = \sqrt{6.25} = 2.5\,\text{m}$, $\mathrm{LSA} = 4 \cdot \dfrac{4 \cdot 2.5}{2} = 20\,\text{m}^2$. The roofing costs $20 \cdot 15 = 300\,\text{€}$, not $240\,\text{€}$.
:::

**6. Volume.** For a prism $V = O \cdot v$. A pyramid with the same base and height narrows towards the apex, so there is less space in it. How much less?

:::premisli
You have a hollow pyramid and a hollow prism with equal bases and equal heights. You fill the pyramid with fine sand and pour it into the prism. Predict: how many times must you repeat this for the prism to be full?
---
Exactly three times. Anyone who says “twice” is thinking of a triangle, which is half of a rectangle. But a pyramid narrows in two directions at once, in width and in depth, so it holds only a third of the space of the prism.
:::

The volume of a pyramid is a third of the volume of the prism with the same base and height:

$$V = \frac{O \cdot v}{3}$$

This holds for every pyramid, not only for a regular one. The formula contains the height of the pyramid $v$, never $v_s$.

## Rešeni primeri

### Example 1: a candle (easier)

In a craft club you are casting candles in the shape of a regular square pyramid with base edge $6\,\text{cm}$ and height $4\,\text{cm}$. How much wax do you need for one candle, and how much paper for a wrapping that covers all the faces?

**Podatki:** $a = 6\,\text{cm}$, $v = 4\,\text{cm}$
**Iščemo:** the volume $V$ and the surface area $P$

:::formula
$O = a^2$, $V = \dfrac{O \cdot v}{3}$, $v_s^2 = v^2 + \left(\dfrac{a}{2}\right)^2$, $\mathrm{LSA} = 4 \cdot \dfrac{a \cdot v_s}{2}$, $P = O + \mathrm{LSA}$
:::

**Rešitev:**

1. **Base:** $O = a^2 = 6^2 = 36\,\text{cm}^2$.
2. **Volume:** $V = \dfrac{O \cdot v}{3} = \dfrac{36 \cdot 4}{3} = 48\,\text{cm}^3$.
3. **For the lateral surface we need $v_s$**, which is not given. Pythagoras' theorem in the triangle with shorter sides $v = 4\,\text{cm}$ and $\dfrac{a}{2} = 3\,\text{cm}$: $v_s^2 = 16 + 9 = 25$, so $v_s = 5\,\text{cm}$.
4. **Lateral surface:** $\mathrm{LSA} = 4 \cdot \dfrac{6 \cdot 5}{2} = 60\,\text{cm}^2$.
5. **Surface area:** $P = O + \mathrm{LSA} = 36 + 60 = 96\,\text{cm}^2$.
6. **Does it make sense:** $v_s = 5\,\text{cm} > v = 4\,\text{cm}$, as it must be.
7. Answer: for the candle you need $48\,\text{cm}^3$ of wax, for the wrapping $96\,\text{cm}^2$ of paper.

### Example 2: a cardboard model

For an exhibition you put together a hollow model of a regular square pyramid. The base edge measures $10\,\text{cm}$, the slant height $13\,\text{cm}$. How tall will the model be and how much fine sand fits into it?

**Podatki:** $a = 10\,\text{cm}$, $v_s = 13\,\text{cm}$
**Iščemo:** the height of the pyramid $v$ and the volume $V$

:::formula
$v^2 = v_s^2 - \left(\dfrac{a}{2}\right)^2$, $V = \dfrac{O \cdot v}{3}$
:::

**Rešitev:**

1. **What is the hypotenuse?** The height of the pyramid $v$ is a shorter side, and $v_s$ is the hypotenuse of the triangle with shorter sides $v$ and $\dfrac{a}{2}$. Because we are looking for a shorter side, we subtract.
2. $\dfrac{a}{2} = 5\,\text{cm}$, so $v^2 = 13^2 - 5^2 = 169 - 25 = 144$ and $v = 12\,\text{cm}$.
3. **Base:** $O = 10^2 = 100\,\text{cm}^2$.
4. **Volume:** $V = \dfrac{100 \cdot 12}{3} = 400\,\text{cm}^3$.
5. Answer: the model will be $12\,\text{cm}$ tall, and $400\,\text{cm}^3$ of fine sand fits into it.

### Example 3: a wooden pyramid made to order (harder, do the last two steps yourself)

A customer orders from a carpenter a wooden regular square pyramid with base edge $8\,\text{cm}$ and volume $64\,\text{cm}^3$. She did not give the height. How many $\text{cm}^2$ will the carpenter varnish if he varnishes all the faces?

**Podatki:** $a = 8\,\text{cm}$, $V = 64\,\text{cm}^3$
**Iščemo:** the surface area $P$

:::formula
$v = \dfrac{3V}{O}$, $v_s^2 = v^2 + \left(\dfrac{a}{2}\right)^2$, $P = O + 4 \cdot \dfrac{a \cdot v_s}{2}$
:::

**Rešitev:**

1. **Base:** $O = 8^2 = 64\,\text{cm}^2$.
2. **Height from the volume.** We rearrange the formula $V = \dfrac{O \cdot v}{3}$: $v = \dfrac{3V}{O} = \dfrac{3 \cdot 64}{64} = 3\,\text{cm}$.
3. **Slant height.** Half of the base edge is $4\,\text{cm}$, so $v_s^2 = 3^2 + 4^2 = 25$ and $v_s = 5\,\text{cm}$.
4. Calculate the lateral surface area and the surface area yourself:

:::premisli
What are the lateral surface area and the surface area of the pyramid?
---
$\mathrm{LSA} = 4 \cdot \dfrac{8 \cdot 5}{2} = 80\,\text{cm}^2$, $P = 64 + 80 = 144\,\text{cm}^2$. The carpenter will varnish $144\,\text{cm}^2$.
:::

## Pogoste napake

- **Forgetting the third.** “A pyramid has the same base and height as the prism, so it has the same volume.” A pyramid narrows towards the apex; it takes three such pyramids to fill the prism. The volume is $\dfrac{O \cdot v}{3}$; check that it is smaller than $O \cdot v$.
- **Half instead of a third.** “A triangle is half of a rectangle, so a pyramid is half of a prism.” A triangle narrows in one direction, a pyramid in two. Divide by $3$, not by $2$.
- **Mixing up the heights.** If you use $v$ for the lateral surface, you get a lateral surface that is too small; if you use $v_s$ for the volume, you get a volume that is too large. The lateral triangles have height $v_s$, but the volume needs the height of the pyramid $v$.
- **The whole edge, or adding, in Pythagoras' theorem.** The triangle $v$, $\dfrac{a}{2}$, $v_s$ contains **half** of the base edge, not the whole edge $a$. You do not add the sides either: $v_s \ne v + \dfrac{a}{2}$ (wrong), but $v_s^2 = v^2 + \left(\dfrac{a}{2}\right)^2$.
- **Lateral surface as for a prism.** A lateral face is a triangle, so its area is $\dfrac{a \cdot v_s}{2}$, not $a \cdot v_s$. Also watch what the problem asks for: a roof or an open lantern is only the lateral surface, a wrapping for all the faces is the surface area $P = O + \mathrm{LSA}$.

## Povzetek

- A pyramid has one base and lateral faces (triangles) that meet at the apex. All the lateral faces together are the lateral surface.
- In a regular pyramid the base is a regular polygon and the apex is above its centre; the lateral faces are congruent isosceles triangles.
- The height of the pyramid $v$ is perpendicular to the base, and the slant height $v_s$ is the height of a lateral triangle.
- For a regular square pyramid: $v_s^2 = v^2 + \left(\dfrac{a}{2}\right)^2$ and $s^2 = v_s^2 + \left(\dfrac{a}{2}\right)^2$.
- Lateral surface area of a regular pyramid $\mathrm{LSA} = n \cdot \dfrac{a \cdot v_s}{2}$, surface area $P = O + \mathrm{LSA}$.
- Volume $V = \dfrac{O \cdot v}{3}$: a third of the prism with the same base and height.

## Drugače: Na sliki

Cut the pyramid along its lateral edges and unfold it. You get a square with four congruent triangles around it:

:::risba skica
opis: Net of a regular square pyramid with base edge 6 and slant height 5. In the middle there is a square with side 6, and on each of its sides an isosceles triangle with base 6 and height 5. Each triangle has area 15.
območje: -5,5; -5,5 .. 11,5; 11,5
enota: 18
pravokotnik: 0; 0 .. 6; 6 | modra
lik: 0; 6 -> 6; 6 -> 3; 11 | oranžna
lik: 0; 0 -> 6; 0 -> 3; -5 | oranžna
lik: 0; 0 -> 0; 6 -> -5; 3 | oranžna
lik: 6; 0 -> 6; 6 -> 11; 3 | oranžna
črta: 3; 6 -> 3; 11 | siva | črtkano
napis: 3; 3 | O = 36 | sredina
napis: 3; 8,5 | v_s = 5 | desno
napis: 3; -2 | 15 | sredina
napis: -2; 3 | 15 | sredina
napis: 8; 3 | 15 | sredina
:::

The lateral surface is four triangles, each with base $a$ and height $v_s$. In the drawing the lateral surface area is $4 \cdot 15 = 60$ and the surface area $36 + 60 = 96$.

The height of the pyramid $v$, however, is found inside the solid, not in the net. Imagine the pyramid cut vertically through the apex, parallel to a base edge. Half of the section is a right-angled triangle:

- one shorter side is the **height of the pyramid** $v$ (vertical),
- the other shorter side is **half of the base edge** $\dfrac{a}{2}$ (along the ground, from the centre to the edge),
- the hypotenuse is the **slant height** $v_s$ (along the sloping face).

## Drugače: Iz vsakdanjega življenja

A shop sells tea in two transparent gift boxes. One has the shape of a prism with a four-sided base, the other the shape of a pyramid with the same base and the same height. The prism costs $6\,\text{€}$, the pyramid $3\,\text{€}$.

At first sight the pyramid is half the price, so equally good value. But it holds only a third as much tea as the prism. For as much tea as there is in one prism, you would buy three pyramids and pay $9\,\text{€}$. The prism is better value.

For a roofer it is the other way round: he is interested in the lateral surface, not the volume. For the roof he measures $v_s$ along the roof from the gutter to the top, up the middle of the slope, because the roofing lies on the sloping faces. The attic floor does not count here.

## Drugače: Bolj natančno

**Why is the volume a third?** Take a cube with edge $a$ and its centre. If we connect the centre to all the vertices, the cube splits into **six congruent square pyramids**. Each has one face of the cube as its base ($O = a^2$), and its height is the distance from the centre to that face, that is $\dfrac{a}{2}$.

Six pyramids together make the cube, so the volume of one pyramid is

$$V = \frac{a^3}{6}.$$

Let us check the formula $V = \dfrac{O \cdot v}{3}$:

$$\frac{a^2 \cdot \frac{a}{2}}{3} = \frac{a^3}{6}.$$

It matches. This is a check for a special case. In general, the volume of every pyramid is a third of the volume of the prism with the same base and height. The proof for a general pyramid goes beyond primary school.

**Why is the area of a lateral triangle $\dfrac{a \cdot v_s}{2}$?** Because this is the area of a triangle with base $a$ and corresponding height $v_s$ (the height is perpendicular to the base edge).

## Preveri se

? A prism and a pyramid have equal bases $O = 36\,\text{cm}^2$ and equal heights $v = 4\,\text{cm}$. Which pair (volume of the prism; volume of the pyramid) is correct?
- $144\,\text{cm}^3$; $144\,\text{cm}^3$
~ The same $O$ and $v$ do not mean the same volume. A pyramid narrows towards the apex.
- $144\,\text{cm}^3$; $72\,\text{cm}^3$
~ A pyramid is not half of a prism in the way a triangle is half of a rectangle. Three pyramids fill the prism.
+ $144\,\text{cm}^3$; $48\,\text{cm}^3$
- $48\,\text{cm}^3$; $144\,\text{cm}^3$
~ The values are swapped. The prism is larger: $V = O \cdot v$, the pyramid has a third of that.
> Prism: $36 \cdot 4 = 144\,\text{cm}^3$. Pyramid: $\dfrac{144}{3} = 48\,\text{cm}^3$.

? The Pyramid of Khufu in Egypt is a regular square pyramid with a base edge of approximately $230\,\text{m}$; today it is approximately $140\,\text{m}$ tall. Approximately what is its volume?
- approximately $7.4$ million $\text{m}^3$
~ This is the volume of the prism. You forgot to divide by $3$.
- approximately $11\,000\,\text{m}^3$
~ You multiplied by the edge $a$ instead of the area $a^2$. The base is a square.
+ approximately $2.5$ million $\text{m}^3$
- approximately $3.7$ million $\text{m}^3$
~ This is half of the prism. A pyramid is a third, not a half.
> $230^2 \approx 53\,000$, $53\,000 \cdot 140 = 7\,420\,000$, a third of this is approximately $2.5$ million $\text{m}^3$.

? In a regular square pyramid the slant height $v_s$ is always longer than the height of the pyramid $v$. Why?
- Because $v_s = v + \dfrac{a}{2}$.
~ We do not add the sides of a right-angled triangle. We have $v_s^2 = v^2 + \left(\dfrac{a}{2}\right)^2$, so $v_s$ is less than the sum $v + \dfrac{a}{2}$.
+ Because $v_s$ is the hypotenuse of the right-angled triangle with shorter sides $v$ and $\dfrac{a}{2}$.
- Because $v_s$ is measured from the apex to a vertex of the base.
~ From the apex to a vertex of the base we measure the lateral edge $s$. The height $v_s$ is measured from the apex to the midpoint of a base edge.
> In a right-angled triangle the hypotenuse is longer than either of the other two sides, and $v$ is one of them.

? A regular square pyramid with base edge $6\,\text{cm}$ has volume $96\,\text{cm}^3$. What is its height?
- approximately $2.7\,\text{cm}$
~ You divided $96 : 36$ and forgot the third. From $V = \dfrac{O \cdot v}{3}$ it follows that $v = \dfrac{3V}{O}$.
- $16\,\text{cm}$
~ You calculated $96 : 6$: you divided by the edge $a$ and forgot the factor of three. Correct is $v = \dfrac{3V}{O}$ with the area $O = 36\,\text{cm}^2$.
+ $8\,\text{cm}$
> $O = 36\,\text{cm}^2$, $v = \dfrac{3V}{O} = \dfrac{3 \cdot 96}{36} = 8\,\text{cm}$.

? You are making a cardboard lantern in the shape of a regular square pyramid that is open at the bottom (without a base). The base edge is $10\,\text{cm}$, the height of the pyramid $12\,\text{cm}$. How much cardboard do you need (without tabs)?
- $240\,\text{cm}^2$
~ You took the height of the pyramid $v$ as the height of the triangles. The lateral triangles have height $v_s$.
- $360\,\text{cm}^2$
~ You added the base $100\,\text{cm}^2$, but the lantern is open at the bottom. You need only the lateral surface.
+ $260\,\text{cm}^2$
- $520\,\text{cm}^2$
~ You forgot to divide by $2$: a lateral face is a triangle, not a rectangle.
> $v_s = \sqrt{12^2 + 5^2} = 13\,\text{cm}$, $\mathrm{LSA} = 4 \cdot \dfrac{10 \cdot 13}{2} = 260\,\text{cm}^2$.

:::simboli
P | surface area of the pyramid | P = O + \mathrm{LSA} | |
O | area of the base | | | for a square pyramid $O = a^2$
\mathrm{LSA} | lateral surface area | \mathrm{LSA} = n \cdot \frac{a \cdot v_s}{2} | | holds for a regular pyramid
n | number of lateral faces | | | for a square pyramid $n = 4$
a | base edge | | |
v_s | slant height | v_s^2 = v^2 + \left(\frac{a}{2}\right)^2 | | always greater than the height of the pyramid
V | volume of the pyramid | V = \frac{O \cdot v}{3} | |
v | height of the pyramid | v = \frac{3V}{O} | | distance from the apex to the base
s | lateral edge | s^2 = v_s^2 + \left(\frac{a}{2}\right)^2 | | from the apex to a vertex of the base
o | perimeter of the base | o = n \cdot a | |
:::
