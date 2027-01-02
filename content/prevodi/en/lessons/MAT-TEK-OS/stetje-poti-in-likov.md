---
izvirnik: 125ac1c6973c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nina is a nurse in a hospital where the corridors form a regular grid. The pharmacy is in the bottom left corner, and the children's ward is $4$ corridors to the east and $3$ corridors to the north. From now on a robot will deliver the medicines. It always takes a shortest path: each step takes it one corridor east or one corridor north.

Before the robot is switched on, Nina has to inspect every path it could choose, because there must be no obstacles on any of them. How many paths will she inspect?

A colleague answers at once: “Four times three, so $12$.” It sounds convincing, but it is wrong. There are actually almost three times as many paths.

In competitions there are often problems about paths on a grid, triangles in a picture and rectangles in a grid. Counting with your finger soon goes astray here. What helps is a tool you already have: choosing $k$ out of $n$.

## Razlaga

**1. Why multiplying does not work.** We could multiply the numbers $4$ and $3$ if the robot chose one of four corridors and then one of three. But that is not how it chooses. It makes **all** $4$ steps east and **all** $3$ steps north. The paths differ from each other only in the order of the steps.

**2. A path as a word.** On the plan east is right and north is up. Let us write a step right with the letter R and a step up with the letter U. Every shortest path is then a word of $7$ letters: $4$ letters R and $3$ letters U, for example RRURUUR. The reverse is also true: every such word describes exactly one path. So counting paths means counting words.

We determine the word when we choose which $3$ of the $7$ places hold a U. The other places get an R. The order of the chosen places does not matter, so this is a combination:

$$\binom{7}{3} = \frac{7 \cdot 6 \cdot 5}{3 \cdot 2 \cdot 1} = 35$$

Nina has to inspect $35$ paths, not $12$. In general: if we go $m$ steps right and $n$ steps up, there are $\binom{m+n}{n}$ shortest paths. We get the same with $\binom{m+n}{m}$ if we choose the places for the letters R.

:::premisli
How many shortest paths lead across a $2 \times 2$ square grid (two steps right, two up)? Predict, and then list them.
---
$\binom{4}{2} = 6$: RRUU, RURU, RUUR, URRU, URUR, UURR. Multiplying $2 \cdot 2 = 4$ would miss two paths.
:::

**3. A picture with numbers at the nodes.** Let us call a crossing of corridors a node. In it we write how many shortest paths lead to it from the pharmacy A. We reach a node with a last step either from the left or from below. These two groups of paths do not overlap, so by the sum rule we add the number on the left and the number below. Along the bottom and left edges the number is $1$ everywhere, because only one straight path leads there. For Nina's grid (A at the bottom left, ward B at the top right):

:::risba skica
opis: A 4 by 3 grid. Each node shows the number of shortest paths from A at the bottom left. Row by row from the bottom: 1, 1, 1, 1, 1; 1, 2, 3, 4, 5; 1, 3, 6, 10, 15; 1, 4, 10, 20, 35. At B at the top right it is 35.
območje: -0,8; -0,5 .. 4,8; 3,5
enota: 54
črta: 0; 0 -> 4; 0 | siva
črta: 0; 1 -> 4; 1 | siva
črta: 0; 2 -> 4; 2 | siva
črta: 0; 3 -> 4; 3 | siva
črta: 0; 0 -> 0; 3 | siva
črta: 1; 0 -> 1; 3 | siva
črta: 2; 0 -> 2; 3 | siva
črta: 3; 0 -> 3; 3 | siva
črta: 4; 0 -> 4; 3 | siva
krog: 0; 3 | 0,28 | ozadje
napis: 0; 3 | 1 | sredina
krog: 1; 3 | 0,28 | ozadje
napis: 1; 3 | 4 | sredina
krog: 2; 3 | 0,28 | ozadje
napis: 2; 3 | 10 | sredina
krog: 3; 3 | 0,28 | ozadje
napis: 3; 3 | 20 | sredina
krog: 4; 3 | 0,28 | ozadje
napis: 4; 3 | 35 | sredina | debelo
krog: 0; 2 | 0,28 | ozadje
napis: 0; 2 | 1 | sredina
krog: 1; 2 | 0,28 | ozadje
napis: 1; 2 | 3 | sredina
krog: 2; 2 | 0,28 | ozadje
napis: 2; 2 | 6 | sredina
krog: 3; 2 | 0,28 | ozadje
napis: 3; 2 | 10 | sredina
krog: 4; 2 | 0,28 | ozadje
napis: 4; 2 | 15 | sredina
krog: 0; 1 | 0,28 | ozadje
napis: 0; 1 | 1 | sredina
krog: 1; 1 | 0,28 | ozadje
napis: 1; 1 | 2 | sredina
krog: 2; 1 | 0,28 | ozadje
napis: 2; 1 | 3 | sredina
krog: 3; 1 | 0,28 | ozadje
napis: 3; 1 | 4 | sredina
krog: 4; 1 | 0,28 | ozadje
napis: 4; 1 | 5 | sredina
krog: 0; 0 | 0,28 | ozadje
napis: 0; 0 | 1 | sredina
krog: 1; 0 | 0,28 | ozadje
napis: 1; 0 | 1 | sredina
krog: 2; 0 | 0,28 | ozadje
napis: 2; 0 | 1 | sredina
krog: 3; 0 | 0,28 | ozadje
napis: 3; 0 | 1 | sredina
krog: 4; 0 | 0,28 | ozadje
napis: 4; 0 | 1 | sredina
napis: -0,35; 0 | A | levo | modra debelo
napis: 4,35; 3 | B | desno | modra debelo
:::

If a node is closed, we write $0$ in it and carry on adding.

In the simulation below (Counting paths on a grid) set the width to $4$ and the height to $3$. Then click a node in the middle of the grid to close it. Watch which numbers change: only those to the right of and above the closed node.

**4. Shapes in a picture: first the tempting mistake.** A grid with $2$ rows of $3$ small squares has $6$ small squares. How many rectangles are there in it? The first answer is often “$6$”, but this counts only the smallest ones. Counting “by eye” goes astray too: we overlook some and count others twice.

**5. A rectangle is determined by two pairs of lines.** Every rectangle in a grid has its left and right sides on two vertical lines, and its bottom and top sides on two horizontal ones. The reverse is also true: every choice of two vertical and two horizontal lines gives exactly one rectangle. A grid with $a$ columns and $b$ rows of small squares has $a + 1$ vertical and $b + 1$ horizontal lines. So the number of rectangles is

$$\binom{a+1}{2} \cdot \binom{b+1}{2}$$

We count **lines**, not small squares. We count the grid from point 4 in this way in Example 1.

:::premisli
Why may we multiply for rectangles, while for the robot multiplying $4 \cdot 3$ did not work?
---
For a rectangle the two choices really are independent: any pair of vertical lines goes with any pair of horizontal ones. For the robot, however, $4$ and $3$ are not numbers of possibilities but numbers of steps. The possibilities are the orders of these steps.
:::

**6. Triangles: count triples of lines.** A triangle in a picture is formed by three lines that intersect in pairs at three different points. A common competition picture is a **fan**: several line segments go from a vertex of a triangle to the opposite side (the base), and several parallels to the base are drawn across them. Three lines through the same vertex intersect at a single point. Two parallel lines do not intersect. So a triangle is formed only by **two lines through the vertex and one parallel**.

One strategy for all shapes: find what **exactly determines** the shape (a pair of lines, a triple of lines, the start and end of a path), and count these choices. If you cannot find it, sort the shapes by size and count each group separately.

## Rešeni primeri

### Example 1 (easier): a blister pack of tablets

A blister pack has $2$ rows of $3$ tablets, separated by perforations. The pharmacist can cut any rectangular piece made of whole cells from the pack. How many different pieces (by position on the pack) can she cut?

**Podatki:** $a = 3$ columns of cells, $b = 2$ rows of cells; a piece is a rectangle made of whole cells
**Iščemo:** the number of rectangles $N$

:::formula
$N = \binom{a+1}{2} \cdot \binom{b+1}{2}$
:::

**Rešitev:**

1. There are $3 + 1 = 4$ vertical lines (edges and perforations) and $2 + 1 = 3$ horizontal ones. The sides of the piece lie on them.
2. We choose two vertical lines in $\binom{4}{2} = 6$ ways.
3. We choose two horizontal lines in $\binom{3}{2} = 3$ ways.
4. The choices are independent, so $N = 6 \cdot 3 = 18$.
5. Check by size: there are $6$ pieces with $1$ cell, $4$ horizontal ones with $2$ cells, $2$ with $3$ cells, $3$ vertical ones with $2$ cells, $2$ squares of $2 \times 2$, and the whole pack is $1$. Altogether $6 + 4 + 2 + 3 + 2 + 1 = 18$.
6. Answer: the pharmacist can cut $18$ different pieces.

### Example 2: the robot and the wet corridor

Nina's robot travels on the grid from the explanation: $4$ steps right and $3$ up. A cleaner is just mopping crossing X, which is $2$ corridors right and $1$ corridor up from the pharmacy A. The robot may not go through it. How many shortest paths are left?

**Podatki:** $m = 4$ steps right, $n = 3$ steps up; the closed crossing X is $2$ right and $1$ up from A
**Iščemo:** the number of shortest paths that avoid X

:::formula
$N = \binom{m+n}{n} - N_{A \to X} \cdot N_{X \to B}$
:::

**Rešitev:**

1. The number of all shortest paths is $\binom{7}{3} = 35$.
2. From A to X we go $2$ right and $1$ up: $\binom{3}{1} = 3$ paths.
3. From X to B there are $2$ steps right and $2$ up left: $\binom{4}{2} = 6$ paths.
4. Every beginning goes with every continuation, so $3 \cdot 6 = 18$ paths lead through X (a product, not a sum).
5. Avoiding X: $35 - 18 = 17$ paths.
6. Check with the numbers at the nodes, where X gets $0$:

:::risba skica
opis: A 4 by 3 grid with the closed node X (0 written in it). Each node shows the number of shortest paths from A at the bottom left. Row by row from the bottom: 1, 1, 1, 1, 1; 1, 2, 0, 1, 2; 1, 3, 3, 4, 6; 1, 4, 7, 11, 17. At B at the top right it is 17.
območje: -0,8; -0,5 .. 4,8; 3,5
enota: 54
črta: 0; 0 -> 4; 0 | siva
črta: 0; 1 -> 4; 1 | siva
črta: 0; 2 -> 4; 2 | siva
črta: 0; 3 -> 4; 3 | siva
črta: 0; 0 -> 0; 3 | siva
črta: 1; 0 -> 1; 3 | siva
črta: 2; 0 -> 2; 3 | siva
črta: 3; 0 -> 3; 3 | siva
črta: 4; 0 -> 4; 3 | siva
krog: 0; 3 | 0,28 | ozadje
napis: 0; 3 | 1 | sredina
krog: 1; 3 | 0,28 | ozadje
napis: 1; 3 | 4 | sredina
krog: 2; 3 | 0,28 | ozadje
napis: 2; 3 | 7 | sredina
krog: 3; 3 | 0,28 | ozadje
napis: 3; 3 | 11 | sredina
krog: 4; 3 | 0,28 | ozadje
napis: 4; 3 | 17 | sredina | debelo
krog: 0; 2 | 0,28 | ozadje
napis: 0; 2 | 1 | sredina
krog: 1; 2 | 0,28 | ozadje
napis: 1; 2 | 3 | sredina
krog: 2; 2 | 0,28 | ozadje
napis: 2; 2 | 3 | sredina
krog: 3; 2 | 0,28 | ozadje
napis: 3; 2 | 4 | sredina
krog: 4; 2 | 0,28 | ozadje
napis: 4; 2 | 6 | sredina
krog: 0; 1 | 0,28 | ozadje
napis: 0; 1 | 1 | sredina
krog: 1; 1 | 0,28 | ozadje
napis: 1; 1 | 2 | sredina
krog: 2; 1 | 0,28 | ozadje
napis: 2; 1 | 0 | sredina | rdeča debelo
krog: 3; 1 | 0,28 | ozadje
napis: 3; 1 | 1 | sredina
krog: 4; 1 | 0,28 | ozadje
napis: 4; 1 | 2 | sredina
krog: 0; 0 | 0,28 | ozadje
napis: 0; 0 | 1 | sredina
krog: 1; 0 | 0,28 | ozadje
napis: 1; 0 | 1 | sredina
krog: 2; 0 | 0,28 | ozadje
napis: 2; 0 | 1 | sredina
krog: 3; 0 | 0,28 | ozadje
napis: 3; 0 | 1 | sredina
krog: 4; 0 | 0,28 | ozadje
napis: 4; 0 | 1 | sredina
napis: -0,35; 0 | A | levo | modra debelo
napis: 4,35; 3 | B | desno | modra debelo
napis: 2,22; 0,78 | X | pod desno | rdeča
:::

7. Answer: the robot has $17$ shortest paths left.

### Example 3 (harder): a triangular bandage

A pattern is printed on a triangular bandage from a first-aid kit. From the apex of the bandage (the vertex opposite the longest side) $3$ line segments lead to the longest side. Across the bandage, from edge to edge, $2$ more line segments are drawn parallel to the longest side. How many triangles are there on the bandage if we count its edge as well?

**Podatki:** $3$ inner line segments from the apex; $2$ drawn parallels to the longest side; the edge of the bandage is a triangle
**Iščemo:** the number of all triangles $T$

:::formula
$T = \binom{p}{2} \cdot q$, where $p$ is the number of lines through the apex and $q$ the number of parallel lines
:::

**Rešitev:**

1. The lines through the apex are the $3$ inner line segments and the two sides of the bandage at the apex: $p = 3 + 2 = 5$. The sides are easy to forget.
2. The parallel lines are the $2$ drawn ones and the longest side: $q = 2 + 1 = 3$.
3. Three lines through the apex intersect at the same point, and two parallel lines do not intersect. So a triangle comes only from choosing two lines through the apex and one parallel, and every such choice gives exactly one.
4. We choose a pair of lines through the apex in $\binom{5}{2} = 10$ ways.
5. Each pair goes with each of the three parallels: $T = 10 \cdot 3 = 30$.
6. Answer: there are $30$ triangles on the bandage.

### Example 4: your turn – a compulsory stop

A paramedic walks from home A to the health centre B along streets that form a grid: $5$ streets right and $3$ up, always along a shortest path. On the way he must stop at the pharmacy L, which is $2$ streets right and $1$ street up from A. How many such paths are there?

**Podatki:** from A to B $5$ steps right and $3$ up; L is $2$ right and $1$ up from A; the paths are shortest
**Iščemo:** the number of shortest paths that go through L

:::formula
$N = N_{A \to L} \cdot N_{L \to B}$
:::

**Rešitev:**

1. We split the path into two parts, A → L and L → B. Every beginning goes with every continuation, so we will multiply.
2. From A to L: $2$ right and $1$ up, so $\binom{3}{1} = 3$ paths.
3. From L to B there are $3$ steps right and $2$ up left. Work out for yourself the number of paths from L to B and then the number of all paths through L.

:::premisli
How many paths lead from L to B, and how many shortest paths through L are there in total?
---
From L to B: $\binom{5}{2} = 10$ paths. Through L: $3 \cdot 10 = 30$ paths. For comparison: without the stop there would be $\binom{8}{3} = 56$.
:::

## Pogoste napake

- **Multiplying the numbers of steps.** “$4$ right and $3$ up, so $4 \cdot 3 = 12$ paths” (or even $4 + 3 = 7$). The numbers $4$ and $3$ tell us how many steps we make, not how many possibilities we choose from. A path is a word of $7$ letters; we choose the places for U: $\binom{7}{3} = 35$.
- **Counting only the smallest shapes.** In a $3 \times 3$ grid there are not just $9$ rectangles, because rectangles can also be made of several small squares. Nor is $14$ right: those are only the squares. You need to count choices of lines: $\binom{4}{2} \cdot \binom{4}{2} = 36$.
- **Cells instead of lines.** Anyone who calculates $\binom{3}{2} \cdot \binom{2}{2} = 3$ for the $2 \times 3$ blister pack has chosen columns and rows of cells. The sides lie on lines, and in each direction there is one more line than there are cells.
- **A sum instead of a product through a point.** The number of paths through X is not $3 + 6 = 9$ but $3 \cdot 6 = 18$. You can continue each of the $3$ beginnings in each of the $6$ ways.
- **Forgotten edges.** In a fan the two sides of the big triangle are also lines through the vertex, and the base is one of the parallels. Anyone who leaves them out gets $\binom{3}{2} \cdot 2 = 6$ instead of $30$ in Example 3.

## Povzetek

- A shortest path with $m$ steps right and $n$ steps up is a word of $m$ letters R and $n$ letters U. There are $\binom{m+n}{n}$ paths, not $m \cdot n$.
- Numbers at the nodes: the sum of the number on the left and the number below (the sum rule); a closed node gets $0$.
- Paths through a point X: (paths to X) $\cdot$ (paths from X). Paths avoiding X: all paths minus these.
- A rectangle in a grid with $a$ columns and $b$ rows is determined by two vertical and two horizontal lines: $\binom{a+1}{2} \cdot \binom{b+1}{2}$ rectangles.
- A fan with $p$ lines through the vertex (including the sides) and $q$ parallels (including the base) has $\binom{p}{2} \cdot q$ triangles.
- Strategy: find what exactly determines the shape or path, and count these choices; otherwise count by size.

## Drugače: Kot zgodba

Imagine that at every crossing of Nina's corridors stands a doorkeeper with a slip of paper. On the slip he has to write in how many ways the robot can reach him.

The doorkeeper in the pharmacy writes $1$: the robot is already there. The doorkeepers along the bottom and left edges also write $1$, because only one straight path leads to them.

The other doorkeepers do not count for themselves. Each one calls his neighbour on the left and his neighbour below and asks: “How many did you write?” The robot comes to him from one or from the other, so he adds the two numbers.

If a crossing is being mopped, the doorkeeper there writes $0$. The robot cannot go through this crossing, so his neighbours get nothing from him.

In the end the doorkeeper in front of the children's ward reads his slip: $35$ when everything is open, and $17$ when crossing X is closed. Nobody had to draw a single path.

## Drugače: Korak za korakom s številkami

Let us check both methods on a small grid where we can list everything: $3$ steps right and $2$ up.

1. Formula: $\binom{5}{2} = \dfrac{5 \cdot 4}{2 \cdot 1} = 10$.
2. Listing in alphabetical order, so that we do not miss a word: RRRUU, RRURU, RRUUR, RURRU, RURUR, RUURR, URRRU, URRUR, URURR, UURRR. That is $10$ words.
3. Numbers at the nodes, row by row from the bottom:
   - bottom row: $1, 1, 1, 1$;
   - middle row: $1, 2, 3, 4$ (for example $3 = 2 + 1$: on the left is $2$, below is $1$);
   - top row: $1, 3, 6, 10$ (for example $10 = 6 + 4$).
4. All three methods give $10$.

And now the rectangles in a strip of $3$ small squares (let us label them 1, 2, 3):

1. There are $4$ vertical lines and $2$ horizontal ones: $\binom{4}{2} \cdot \binom{2}{2} = 6 \cdot 1 = 6$.
2. We list them: [1], [2], [3], [1–2], [2–3], [1–3]. That is $6$ rectangles.
3. The rectangle [2–3], for example, lies between the second and the fourth vertical line.

## Preveri se

? A grid has $5$ steps right and $3$ up. Three of the four expressions below give the number of shortest paths, one does not. Which is the odd one out?
- $\binom{8}{3}$
~ This is the basic formula: out of $8$ steps we choose $3$ places for U. It is correct, so it is not the odd one out.
- $\binom{8}{5}$
~ Choosing $5$ places for R is the same as choosing $3$ places for U, so $\binom{8}{5} = \binom{8}{3} = 56$. This expression is also correct.
+ $5 \cdot 3$
- the number of words made of $5$ letters R and $3$ letters U
~ Every path is exactly one such word, so this is a correct way of counting.
> The odd one out is $5 \cdot 3 = 15$: the numbers of steps are not numbers of possibilities. The correct answer is $\binom{8}{3} = 56$.

? How many rectangles (squares are rectangles too) are there in a $3 \times 3$ square grid?
- $9$
~ These are only the smallest squares. The rectangles made of several small squares are missing.
- $14$
~ These are all the squares ($9 + 4 + 1$). The rectangles that are not squares are missing.
- $16$
~ This is $4 \cdot 4$, the product of the numbers of lines. You have to choose two lines in each direction.
+ $36$
> There are $4$ vertical lines and also $4$ horizontal ones: $\binom{4}{2} \cdot \binom{4}{2} = 6 \cdot 6 = 36$.

? Why is the number of paths at a node equal to the sum of the number on the left and the number below?
+ Because we reach the node with a last step either from the left or from below, and these two groups of paths do not overlap.
- Because we combine every path from the left with every path from below.
~ That would lead to a product. A single path reaches the node from one direction only, so we add the two groups.
- Because the numbers in Pascal's triangle are symmetric.
~ The symmetry is real, but it does not say why we add. The reason is the last step of the path.
> The sum rule: every path to a node has exactly one last step, right or up.

? Luka is counting the paths on a grid with $4$ steps right and $3$ up that avoid crossing X ($2$ right and $1$ up from the start). (1) The number of all paths is $\binom{7}{3} = 35$. (2) $3$ paths lead to X, and $6$ from X to the finish. (3) Through X there are $3 + 6 = 9$ paths. (4) Avoiding X there are $35 - 9 = 26$ paths. Which step is wrong?
- step (1)
~ $\binom{7}{3} = 35$ is the correct number of all paths.
- step (2)
~ To X: $2$ right, $1$ up, $\binom{3}{1} = 3$. From X: $2$ right, $2$ up, $\binom{4}{2} = 6$. Both are correct.
+ step (3)
- step (4)
~ Subtracting (the complement) is the right idea. Only the intermediate result from step (3) is wrong.
> Every beginning goes with every continuation: $3 \cdot 6 = 18$, so $35 - 18 = 17$ paths avoid X.

? From its station to an accident an ambulance has to drive $3$ streets east and $3$ north, on a grid of streets and always along a shortest path. How many different paths can the driver choose from?
- $9$
~ $3 \cdot 3$ multiplies the numbers of steps; these are not possibilities.
- $6$
~ $3 + 3 = 6$ is the length of the path (the number of steps), not the number of paths.
- $64$
~ $2^6$ counts all sequences of six steps, including those with $5$ steps east. A shortest path has exactly $3$ and $3$.
+ $20$
> Out of $6$ steps we choose $3$ for north: $\binom{6}{3} = 20$.

:::simboli
a | number of columns of small squares in the grid | | | there are a + 1 vertical lines
b | number of rows of small squares in the grid | | | there are b + 1 horizontal lines
N | number of rectangles in the grid | N = \binom{a+1}{2} \cdot \binom{b+1}{2} | | for paths: number of shortest paths
m | number of steps right | | |
n | number of steps up | | |
N_{A \to X} | number of shortest paths from A to X | | | X is the closed crossing
N_{X \to B} | number of shortest paths from X to B | | |
N_{A \to L} | number of shortest paths from A to L | | | L is the pharmacy on the way
N_{L \to B} | number of shortest paths from L to B | | |
T | number of all triangles | T = \binom{p}{2} \cdot q | |
p | number of lines through the apex | | |
q | number of parallel lines | | |
:::
