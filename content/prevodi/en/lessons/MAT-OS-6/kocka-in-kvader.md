---
izvirnik: 3ab7ed66f763
stanje: preverjeno
demo: telesa
avtor: AI
---

## Zakaj se tega učimo

Tilen opens the box of his new phone and says: “If all the edges of this box were twice as long, the factory would use twice as much cardboard, and twice as many things would fit inside.” It sounds logical. Is he right?

To decide, we have to separate two questions that we can ask about every box, computer case or charging station:

- How much **cardboard** do I need to make or wrap the box? This is a question about **surface area**.
- How much **space** is there inside it? This is a question about **volume**.

A phone box has the shape of a **cuboid**, and a dice has the shape of a **cube**. They are not flat shapes like the rectangle and the square, but **solids**: they have a length, a width and a height. You already know how to calculate the area of a rectangle and a square, so you will master surface area quickly. At the end of the explanation we will come back to Tilen.

## Razlaga

**1. What a cube and a cuboid are.** Both solids are bounded by six flat faces. There are three kinds of parts:

| Part of the solid | What it is | How many there are |
|---|---|---|
| **face** | a flat surface that bounds the solid | $6$ |
| **edge** | a line segment where two faces meet | $12$ |
| **vertex** | a point where three edges meet | $8$ |

In a **cuboid** all the faces are rectangles. Opposite faces are congruent, which means that they are exactly the same. The edges fall into three groups of four parallel edges of equal length. Their lengths are called the **length** $a$, the **width** $b$ and the **height** $c$.

In a **cube** all the faces are congruent squares, and all $12$ edges are equally long. The edge length is denoted by $a$. A cube is a special cuboid for which $a = b = c$.

**2. The net.** If we cut a solid along some of its edges and unfold it into a plane, we get the **net** of the solid. From the net we can put the solid together again by folding it along the edges.

- The net of a cube is made of $6$ congruent squares. There are as many as $11$ different nets of a cube. A well-known one is the net in the shape of a cross: four squares in a row, with one more square above the second square in the row and one below it.
- The net of a cuboid is made of $6$ rectangles. The pairs of opposite faces are congruent, so the net contains three different pairs of rectangles.

This is what the net of a cube in the shape of a cross looks like, as if you had cut a little box along its edges and unfolded it on the table:

:::risba skica
opis: The net of a cube in the shape of a cross, made of six equal squares. In the middle row are left, front, right and back; above the front square is top, and below it is bottom.
območje: 0; 0 .. 4; 3
pravokotnik: 1; 2 .. 2; 3
pravokotnik: 0; 1 .. 1; 2
pravokotnik: 1; 1 .. 2; 2
pravokotnik: 2; 1 .. 3; 2
pravokotnik: 3; 1 .. 4; 2
pravokotnik: 1; 0 .. 2; 1
napis: 1,5; 2,5 | zgoraj
napis: 0,5; 1,5 | levo
napis: 1,5; 1,5 | front
napis: 2,5; 1,5 | desno
napis: 3,5; 1,5 | back
napis: 1,5; 0,5 | spodaj
:::

When drawing a net, make sure that the edges that are joined when it is folded have matching lengths. The net of a cube never contains four squares arranged in a $2 \times 2$ square: those four would meet at one vertex, but only three faces meet at a vertex of a cube.

**3. Surface area.** The **surface area of a solid** is the sum of the areas of all its faces. This is exactly the area of the net. We give it in square units: $\text{mm}^2$, $\text{cm}^2$, $\text{dm}^2$, $\text{m}^2$.

A cube has $6$ equal squares with area $a \cdot a = a^2$:

$$P = 6 \cdot a^2$$

A cuboid has three kinds of faces, and each appears twice:

| Face | Area | How many there are |
|---|---|---|
| bottom and top | $a \cdot b$ | $2$ |
| front and back | $a \cdot c$ | $2$ |
| left and right | $b \cdot c$ | $2$ |

Therefore:

$$P = 2 \cdot (a \cdot b + a \cdot c + b \cdot c)$$

**4. Volume.** The **volume of a solid** tells us how much space the solid takes up. We measure it with **unit cubes**: a cube with edge $1\,\text{cm}$ has a volume of $1\,\text{cm}^3$ (one cubic centimetre). Let us stack such cubes into a cuboid, the way you stack Lego bricks. Let the base be $3$ cubes long and $2$ cubes wide, and let us keep adding layers.

| Cubes in the base | Layers | Cubes in total |
|---|---|---|
| $3 \cdot 2 = 6$ | $1$ | $6$ |
| $3 \cdot 2 = 6$ | $2$ | $12$ |
| $3 \cdot 2 = 6$ | $3$ | $18$ |

Do you notice a pattern? Compare the last column with the first two: how do you get the total number of cubes from the cubes in the base and the number of layers?

:::premisli
How many unit cubes fit into a cuboid with length $5$, width $4$ and height $3$? Predict it from the pattern in the table.
---
$60$ cubes. One layer holds $5 \cdot 4 = 20$ cubes and there are $3$ layers, so the number of cubes is $20 \cdot 3 = 60$.
:::

We write the pattern as a rule. The number of cubes in one layer equals the area of the base $a \cdot b$, and the number of layers equals the height $c$. A cuboid with length $a$, width $b$ and height $c$ has the volume

$$V = a \cdot b \cdot c$$

In a cube all three edges are equal, so:

$$V = a \cdot a \cdot a = a^3$$

**5. Units of volume.** The units are cubic: $\text{mm}^3$, $\text{cm}^3$, $\text{dm}^3$, $\text{m}^3$. This time the conversion goes in steps of $1000$, not $10$ or $100$, because we convert all three dimensions: a cube with edge $1\,\text{dm} = 10\,\text{cm}$ contains $10 \cdot 10 \cdot 10 = 1000$ unit cubes of $1\,\text{cm}^3$ each.

$$1\,\text{dm}^3 = 1000\,\text{cm}^3 \qquad 1\,\text{m}^3 = 1000\,\text{dm}^3$$

For liquids you already know that $1\,\text{l} = 1\,\text{dm}^3$ and $1\,\text{ml} = 1\,\text{cm}^3$.

When converting areas, however, the steps are $100$: $1\,\text{dm}^2 = 100\,\text{cm}^2$ and $1\,\text{m}^2 = 100\,\text{dm}^2$.

**6. Is Tilen right?** Let us compare cubes with edges $2\,\text{cm}$ and $4\,\text{cm}$:

| Edge | Surface area | Volume |
|---|---|---|
| $2\,\text{cm}$ | $24\,\text{cm}^2$ | $8\,\text{cm}^3$ |
| $4\,\text{cm}$ | $96\,\text{cm}^2$ | $64\,\text{cm}^3$ |

:::premisli
The edge has doubled. How many times larger has the surface area become, and how many times larger the volume? Why is it not twice in both cases?
---
The surface area has become $4$ times larger ($96 : 24 = 4$) and the volume $8$ times larger ($64 : 8 = 8$). Each face is twice as long and twice as wide, so its area is $2 \cdot 2 = 4$ times larger. For the volume all three dimensions double: $2 \cdot 2 \cdot 2 = 8$.
:::

The same is true for every cuboid, including the phone box: edges that are twice as long mean $4$ times more cardboard and $8$ times more space. So Tilen is not right.

In the simulation below (**Cube and cuboid: net, surface area, volume**) choose the cube and switch on “unit cubes”. Set the edge $a$ first to $2$, then to $4$. Observe how many times more unit cubes there are in the larger cube.

**7. Method for solving problems.**

1. Write down the data with their units.
2. Make sure that all the lengths are in the same unit.
3. Recognise whether you are looking for the surface area or the volume.
4. Substitute into the right formula and calculate.
5. Answer in a sentence and write the correct unit: square for surface area, cubic for volume.

## Rešeni primeri

### Example 1 (easier)

A cube has an edge of length $5\,\text{cm}$. Calculate its surface area and its volume.

**Podatki:** $a = 5\,\text{cm}$ (edge of the cube)
**Iščemo:** the surface area $P$ and the volume $V$ of the cube

:::formula
$P = 6 \cdot a^2$ and $V = a^3$
:::

**Rešitev:**

1. Surface area: $P = 6 \cdot (5\,\text{cm})^2 = 6 \cdot 25\,\text{cm}^2 = 150\,\text{cm}^2$.
2. Volume: $V = (5\,\text{cm})^3 = 5 \cdot 5 \cdot 5\,\text{cm}^3 = 125\,\text{cm}^3$.
3. Answer: the surface area of the cube is $150\,\text{cm}^2$ and its volume is $125\,\text{cm}^3$.

### Example 2 (medium)

A box for wireless earphones has the shape of a cuboid with length $8\,\text{cm}$, width $5\,\text{cm}$ and height $3\,\text{cm}$. How much cardboard do we need for it (without flaps), and what is its volume?

**Podatki:** $a = 8\,\text{cm}$, $b = 5\,\text{cm}$, $c = 3\,\text{cm}$
**Iščemo:** the surface area $P$ and the volume $V$ of the cuboid

:::formula
$P = 2 \cdot (a \cdot b + a \cdot c + b \cdot c)$ and $V = a \cdot b \cdot c$
:::

**Rešitev:**

1. The areas of the three kinds of faces: $a \cdot b = 8 \cdot 5 = 40\,\text{cm}^2$, $a \cdot c = 8 \cdot 3 = 24\,\text{cm}^2$, $b \cdot c = 5 \cdot 3 = 15\,\text{cm}^2$.
2. Their sum is $40 + 24 + 15 = 79\,\text{cm}^2$ (this is half of the surface area).
3. Surface area: $P = 2 \cdot 79\,\text{cm}^2 = 158\,\text{cm}^2$.
4. Volume: $V = 8 \cdot 5 \cdot 3\,\text{cm}^3 = 40 \cdot 3\,\text{cm}^3 = 120\,\text{cm}^3$.
5. Answer: we need $158\,\text{cm}^2$ of cardboard for the box, and its volume is $120\,\text{cm}^3$.

### Example 3 (harder)

A rectangular aquarium without a lid has a base with inside dimensions $80\,\text{cm}$ and $40\,\text{cm}$ and is $50\,\text{cm}$ high. The glazier needs glass for the base and the four side walls (we neglect the thickness of the glass). How much glass is needed, in $\text{cm}^2$ and in $\text{dm}^2$? How many litres of water are in the aquarium if the water reaches a height of $35\,\text{cm}$?

**Podatki:** $a = 80\,\text{cm}$, $b = 40\,\text{cm}$, $c = 50\,\text{cm}$ (height of the aquarium), height of the water $h = 35\,\text{cm}$, the aquarium has no top face
**Iščemo:** the area of the glass (without the top face) in $\text{cm}^2$ and $\text{dm}^2$, and the volume of the water in litres

:::formula
$P = a \cdot b + 2 \cdot a \cdot c + 2 \cdot b \cdot c$, $V = a \cdot b \cdot h$, $1\,\text{dm}^2 = 100\,\text{cm}^2$, $1\,\text{l} = 1\,\text{dm}^3 = 1000\,\text{cm}^3$
:::

**Rešitev:**

1. Base: $a \cdot b = 80 \cdot 40 = 3200\,\text{cm}^2$.
2. The two larger side walls: $2 \cdot a \cdot c = 2 \cdot 80 \cdot 50 = 8000\,\text{cm}^2$.
3. The two smaller side walls: $2 \cdot b \cdot c = 2 \cdot 40 \cdot 50 = 4000\,\text{cm}^2$.
4. In total: $3200 + 8000 + 4000 = 15\,200\,\text{cm}^2$.
5. Conversion: $15\,200\,\text{cm}^2 : 100 = 152\,\text{dm}^2$.
6. The water forms a cuboid with the same base, but it is only $35\,\text{cm}$ high: $V = 80 \cdot 40 \cdot 35 = 112\,000\,\text{cm}^3$.
7. Conversion: $112\,000\,\text{cm}^3 : 1000 = 112\,\text{dm}^3 = 112\,\text{l}$.
8. Answer: the glazier needs $15\,200\,\text{cm}^2$ ($152\,\text{dm}^2$) of glass, and there are $112$ litres of water in the aquarium.

### Example 4 – your turn

A phone box has a base $16\,\text{cm}$ long and $9\,\text{cm}$ wide, and its volume is $720\,\text{cm}^3$. How high is the box? How much cardboard do we need for it (without flaps)?

**Podatki:** $a = 16\,\text{cm}$, $b = 9\,\text{cm}$, $V = 720\,\text{cm}^3$
**Iščemo:** the height $c$ and the surface area $P$

:::formula
$V = a \cdot b \cdot c$, so $c = V : (a \cdot b)$; $P = 2 \cdot (a \cdot b + a \cdot c + b \cdot c)$
:::

**Rešitev:**

1. Area of the base: $a \cdot b = 16 \cdot 9 = 144\,\text{cm}^2$. This is how many unit cubes fit into one layer.
2. The height tells us how many layers there are: $c = 720 : 144$. Calculate it yourself.
3. Use the height to calculate the surface area of the box as well, then check:

:::premisli
What are $c$ and $P$?
---
$c = 720 : 144 = 5\,\text{cm}$. Surface area: $P = 2 \cdot (144 + 16 \cdot 5 + 9 \cdot 5) = 2 \cdot (144 + 80 + 45) = 2 \cdot 269 = 538\,\text{cm}^2$.
:::

## Pogoste napake

- **Mixing up surface area and volume.** For a box, a pupil calculates $P = 120\,\text{cm}^3$ or $V = 158\,\text{cm}^2$. Reason: the pupil does not distinguish between the questions “how much paper” and “how much water”. Correct: the surface area is the sum of the areas of the faces and its unit is square ($\text{cm}^2$); the volume is $a \cdot b \cdot c$ and its unit is cubic ($\text{cm}^3$).
- **The volume of a cube as $3 \cdot a$.** For $a = 4\,\text{cm}$ someone writes $V = 12\,\text{cm}^3$. Reason: they simplify the power to a multiplication. Correct: $a^3 = a \cdot a \cdot a$, so $4 \cdot 4 \cdot 4 = 64\,\text{cm}^3$.
- **Forgotten faces in the surface area of a cuboid.** A pupil adds only three areas ($ab + ac + bc$) and forgets the opposite faces. Reason: we see only three faces at a time. Correct: a cuboid has $6$ faces, so we multiply the sum of the three areas by $2$. If a face is missing (an aquarium without a lid), think about which faces are really there and add only those.
- **Wrong conversion of units of volume.** Someone writes $1\,\text{dm}^3 = 10\,\text{cm}^3$. Reason: they repeat the rule for lengths. Correct: a cube with edge $1\,\text{dm} = 10\,\text{cm}$ has the volume $10 \cdot 10 \cdot 10 = 1000\,\text{cm}^3$. A related mistake is multiplying different units, for example $2\,\text{m} \cdot 50\,\text{cm} \cdot 40\,\text{cm}$: first convert ($2\,\text{m} = 200\,\text{cm}$), and only then calculate.
- **“Edges twice as long, twice as much.”** Like Tilen, a pupil thinks that the surface area and the volume double when we double the edges. Reason: they carry the doubling of one dimension over to all quantities. Correct: the area of each face becomes $2 \cdot 2 = 4$ times larger, and the volume $2 \cdot 2 \cdot 2 = 8$ times larger.

## Povzetek

- A cube and a cuboid have $6$ faces, $12$ edges and $8$ vertices. The net of a cube is made of $6$ congruent squares, the net of a cuboid of $6$ rectangles.
- Cube: $P = 6 \cdot a^2$, $V = a^3$.
- Cuboid: $P = 2 \cdot (a \cdot b + a \cdot c + b \cdot c)$, $V = a \cdot b \cdot c$.
- The surface area is the sum of the areas of the faces (units $\text{cm}^2$, $\text{dm}^2$, $\text{m}^2$), and the volume tells us how much space the solid takes up (units $\text{cm}^3$, $\text{dm}^3$, $\text{m}^3$).
- Volumes convert in steps of $1000$: $1\,\text{dm}^3 = 1000\,\text{cm}^3$, $1\,\text{m}^3 = 1000\,\text{dm}^3$; also $1\,\text{l} = 1\,\text{dm}^3$.
- Before calculating, convert all the dimensions to the same unit.
- If we double all the edges, the surface area becomes $4$ times larger and the volume $8$ times larger.

## Drugače: Iz vsakdanjega življenja

**Wrapping a present.** A present is in a box with dimensions $30\,\text{cm} \times 20\,\text{cm} \times 10\,\text{cm}$. You need at least as much paper as the surface area of the box. You calculate: $30 \cdot 20 = 600$, $30 \cdot 10 = 300$, $20 \cdot 10 = 200$, together $1100$, times $2$ is $2200\,\text{cm}^2$. In reality you take a little more, because the paper overlaps at the edges.

**A litre of milk.** A milk carton holds $1\,\text{l} = 1\,\text{dm}^3$. If the carton were a cube, its edge would be $1\,\text{dm} = 10\,\text{cm}$, because $10 \cdot 10 \cdot 10 = 1000\,\text{cm}^3$.

**A classroom.** A classroom is $8\,\text{m}$ long, $6\,\text{m}$ wide and $3\,\text{m}$ high. Its volume is $8 \cdot 6 \cdot 3 = 144\,\text{m}^3$. This figure matters for ventilation: more pupils need more air.

**A swimming pool.** A pool is $10\,\text{m}$ long, $5\,\text{m}$ wide and $2\,\text{m}$ deep, so when full it holds $100\,\text{m}^3$ of water. Since $1\,\text{m}^3 = 1000\,\text{l}$, this is $100\,000$ litres.

**The Rubik’s Cube.** A $3 \times 3 \times 3$ Rubik’s Cube looks as if it is made of $3 \cdot 3 \cdot 3 = 27$ small cubes. On each of its six sides you see $3 \cdot 3 = 9$ coloured squares, $54$ in total.

## Drugače: Korak za korakom s številkami

Let us take a cuboid with length $a = 9\,\text{cm}$, width $b = 4\,\text{cm}$ and height $c = 5\,\text{cm}$.

**A. Volume.**

1. Choose the formula: $V = a \cdot b \cdot c$.
2. Substitute: $V = 9 \cdot 4 \cdot 5\,\text{cm}^3$.
3. First $9 \cdot 4 = 36$ (this is the area of the base in $\text{cm}^2$), then $36 \cdot 5 = 180$.
4. Answer: $V = 180\,\text{cm}^3$.

**B. Surface area.**

1. Choose the formula: $P = 2 \cdot (ab + ac + bc)$.
2. Calculate: $ab = 36$, $ac = 9 \cdot 5 = 45$, $bc = 4 \cdot 5 = 20$.
3. Sum: $36 + 45 + 20 = 101$.
4. Double it: $2 \cdot 101 = 202$.
5. Answer: $P = 202\,\text{cm}^2$.

**C. The reverse problem (looking for a missing edge).** A cuboid has the volume $360\,\text{cm}^3$, length $10\,\text{cm}$ and width $6\,\text{cm}$. What is its height?

1. Write: $360 = 10 \cdot 6 \cdot c$, so $360 = 60 \cdot c$.
2. Divide: $c = 360 : 60 = 6\,\text{cm}$.
3. Check: $10 \cdot 6 \cdot 6 = 360$, which agrees.
4. The edges are $10\,\text{cm}$, $6\,\text{cm}$ and $6\,\text{cm}$, so this is not yet a cube, but a cuboid with two equal edges.
5. Answer: the height of the cuboid is $6\,\text{cm}$.

Finally, check that the result makes sense: volume always has a cubic unit, and surface area a square one.

## Drugače: Kot zgodba

Maja is helping her uncle, who sells phones. She puts an empty shipping box on the counter, $40\,\text{cm}$ long, $30\,\text{cm}$ wide and $20\,\text{cm}$ high. Next to it is a pile of phone boxes, each measuring $20\,\text{cm}$, $10\,\text{cm}$ and $5\,\text{cm}$.

“How many will fit inside?” asks her uncle. Maja starts placing them on the bottom. Along the length $40 : 20 = 2$ fit, along the width $30 : 10 = 3$, so one layer has $2 \cdot 3 = 6$ boxes. In height she stacks $20 : 5 = 4$ layers. In total that is $6 \cdot 4 = 24$ boxes.

Then she also checks using volume. The large box has $40 \cdot 30 \cdot 20 = 24\,000\,\text{cm}^3$, a small one $20 \cdot 10 \cdot 5 = 1000\,\text{cm}^3$. Since $24\,000 : 1000 = 24$, the count agrees.

Her uncle would also like to wrap the large box in paper with the shop’s logo. Maja adds the faces: $40 \cdot 30 = 1200$, $40 \cdot 20 = 800$, $30 \cdot 20 = 600$, together $2600$, and all the faces make twice that. They need at least $5200\,\text{cm}^2$, which is $52\,\text{dm}^2$ of paper. For the cardboard walls it is the surface area that counts, and for the phones inside it is the volume.

## Preveri se

? Which statement is true?
- A cuboid has $8$ edges and $12$ vertices.
~ You have swapped the numbers: there are $12$ edges and $8$ vertices.
+ A cube has $6$ faces, $12$ edges and $8$ vertices.
- In every cuboid all the faces are congruent.
~ Only opposite faces are congruent. All of them are congruent only in a cube.
- Six squares, four of which form a $2 \times 2$ square, can be the net of a cube.
~ Only three faces meet at a vertex of a cube, so four squares in a $2 \times 2$ arrangement do not fold into a cube.
> A cube and a cuboid have $6$ faces, $12$ edges and $8$ vertices. In a cube all the faces are congruent squares.

? Jure calculated the surface area of a box with dimensions $5\,\text{cm}$, $4\,\text{cm}$ and $2\,\text{cm}$. Which step is wrong?
**Step 1:** $5 \cdot 4 = 20$, $5 \cdot 2 = 10$, $4 \cdot 2 = 8$. **Step 2:** $20 + 10 + 8 = 38$. **Step 3:** the surface area is $38\,\text{cm}^2$.
- step 1
~ The areas of the three different faces are correct.
- step 2
~ The sum $20 + 10 + 8 = 38$ is correct.
+ step 3
- None, the solution is correct.
~ Jure added only three faces, but the box has six.
> Each face appears twice, so $P = 2 \cdot 38 = 76\,\text{cm}^2$. Jure forgot the opposite faces.

? Cube $A$ has edge $3\,\text{cm}$ and cube $B$ has edge $6\,\text{cm}$. What is true?
- Cube $B$ has twice the surface area and twice the volume.
~ This is Tilen’s mistake: surface area and volume do not grow in the same way as the edge.
+ Cube $B$ has $4$ times the surface area and $8$ times the volume.
- Cube $B$ has $8$ times the surface area and $4$ times the volume.
~ You have swapped them: a face has two dimensions ($2 \cdot 2 = 4$), volume has three ($2 \cdot 2 \cdot 2 = 8$).
> Cube $A$: $P = 54\,\text{cm}^2$, $V = 27\,\text{cm}^3$. Cube $B$: $P = 216\,\text{cm}^2$, $V = 216\,\text{cm}^3$. Indeed $216 : 54 = 4$ and $216 : 27 = 8$.

? The picture shows the net of a cuboid. The side of one grid square measures $1\,\text{cm}$. What is the volume of the cuboid in $\text{cm}^3$?
:::risba skica
opis: The net of a cuboid on a square grid with squares of one centimetre. In the middle is a 3 by 2 rectangle (bottom). Below it is a 3 by 1 rectangle (front), above it a 3 by 1 rectangle (back), and above that a 3 by 2 rectangle (top). To the left and right of the middle rectangle are 1 by 2 rectangles.
območje: 0; 0 .. 5; 6
mreža: da
pravokotnik: 1; 0 .. 4; 1
pravokotnik: 1; 1 .. 4; 3
pravokotnik: 1; 3 .. 4; 4
pravokotnik: 1; 4 .. 4; 6
pravokotnik: 0; 1 .. 1; 3
pravokotnik: 4; 1 .. 5; 3
napis: 2,5; 2 | spodaj
napis: 2,5; 5 | zgoraj
:::
= 6 cm³
~ 22 | This is the surface area: the area of all six rectangles. The volume is length times width times height.
~ 12 | You took $2$ as the height. The height is the shorter side of the narrow rectangle just below the base, which is $1\,\text{cm}$.
> The base measures $3\,\text{cm}$ by $2\,\text{cm}$ and the height is $1\,\text{cm}$ (the narrow rectangles just below and just above the base, the front and back faces, are one square high). $V = 3 \cdot 2 \cdot 1 = 6\,\text{cm}^3$.

? A container holds $2500\,\text{cm}^3$ of water. How many litres is that?
- $2500\,\text{l}$
~ You forgot to convert: $\text{cm}^3$ are not litres.
- $25\,\text{l}$
~ You divided by $100$, as for areas. For volume we divide by $1000$.
+ $2.5\,\text{l}$
- $250\,\text{l}$
~ You divided by $10$, as for lengths. For volume we divide by $1000$.
> $1\,\text{l} = 1\,\text{dm}^3 = 1000\,\text{cm}^3$, so $2500\,\text{cm}^3 = 2.5\,\text{dm}^3 = 2.5\,\text{l}$.

<<RACUN
vrednost: 6*5^2 | 150
vrednost: 5^3 | 125
vrednost: 2*(8*5+8*3+5*3) | 158
vrednost: 8*5*3 | 120
vrednost: 80*40+2*80*50+2*40*50 | 15200
vrednost: 80*40*35/1000 | 112
vrednost: 720/(16*9) | 5
vrednost: 2*(16*9+16*5+9*5) | 538
vrednost: 5*4*3 | 60
vrednost: 6*4^2/(6*2^2) | 4
vrednost: 4^3/2^3 | 8
vrednost: 2*(40*30+40*20+30*20) | 5200
vrednost: 2*(5*4+5*2+4*2) | 76
vrednost: 3*2*1 | 6
vrednost: 2500/1000 | 2.5
>>

:::simboli
a | length of the cuboid (edge of the cube) | | | in a cube all the edges are equal: $a = b = c$
b | width of the cuboid | |
c | height of the cuboid | | | in example 4: $c = V : (a \cdot b)$
h | height of the water in the aquarium | | | less than the height of the aquarium $c$
P | surface area of the solid | P = 2 \cdot (a \cdot b + a \cdot c + b \cdot c) | | cube: $P = 6 \cdot a^2$
V | volume of the solid | V = a \cdot b \cdot c | | cube: $V = a^3$
:::
