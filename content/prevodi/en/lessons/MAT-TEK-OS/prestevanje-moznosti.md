---
izvirnik: f820584c3157
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An experiment for your desk: take three Lego bricks for the bottom storey of a tower (red, blue, yellow) and two for the top one (white, black). A tower has exactly two bricks, one at the bottom and one on top. How many different towers can you build?

Build them one after another and line them up. When you think you have finished, check whether any of them is repeated and whether any is missing. If you worked in order, you have six towers.

Competition problems often ask “in how many ways …”. The answers can run into hundreds or thousands, so we cannot build them all by hand. We need rules that count for us, and an order in which we leave out no possibility and count none twice.

## Razlaga

**Notice the pattern.** Repeat the experiment with different numbers of bricks. Write down how many colours you have for the bottom, how many for the top and how many towers you get:

| bottom | top | towers |
|---|---|---|
| $1$ | $2$ | $2$ |
| $2$ | $2$ | $4$ |
| $3$ | $2$ | $6$ |
| $3$ | $3$ | $9$ |

Each bottom brick gets the same number of top ones. That is why the number of towers is always the product of the two numbers.

**The tree diagram.** Why this is so is shown best by a drawing. On the left draw a dot, which is the **root** of the tree. From it draw three branches, one for each bottom colour. From the end of each branch draw two more branches, for white and black. On the right you get $3 \cdot 2 = 6$ end points. We call them **leaves**. Each path from the root to a leaf is one tower.

The simulation below (“Tree diagram”) uses clothes instead of bricks: the T-shirts are like the bottom bricks, the trousers like the top ones. Set $3$ T-shirts, $2$ pairs of trousers and $1$ pair of shoes. Then add another pair of shoes and watch how every leaf splits into two.

**The product rule.** We put a decision together in several steps. If the first step has $a$ possibilities and the second step has $b$ possibilities *for every* choice in the first, there are $a \cdot b$ outcomes altogether. With more steps we go on multiplying.

:::premisli
To a tower made from three bottom and two top colours you now add a roof, which can be flat, gabled, a pyramid or a dome. How many towers do you get now? Predict before you work it out.
---
$24$. Each of the $6$ towers so far gets $4$ different roofs: $3 \cdot 2 \cdot 4 = 24$. In the tree each of the six leaves splits into four.
:::

**The sum rule.** Now forget the roofs from the previous question: a tower has only two parts again. On top you can also put a cone-shaped roof instead of a brick. You have three of these (green, grey, brown). So the top part is *either* one of the $2$ bricks *or* one of the $3$ roofs, never both. For the top part you have $2 + 3 = 5$ possibilities.

If the possibilities are divided into groups that do not overlap, you get the number of all the possibilities by adding up the groups. We call this the **sum rule**. The key word is “or”; for the product rule the key words are “and then”.

:::premisli
A classmate works out the number of all the towers as $3 \cdot 2 \cdot 3 = 18$. Where does he go wrong?
---
For the top part you do not choose a brick *and* a roof, but one *or* the other. The product $2 \cdot 3$ would count pairs (brick, roof), and there are no such towers. With three bottom bricks there are $3 \cdot 5 = 15$ towers altogether.
:::

**Systematic listing.** Sometimes the branches of the tree do not all split in the same way. Then the product rule fails, and we list the possibilities, but in a strict order.

Example: in a builders' merchant's you pay €$10$ with €$5$ notes and with €$2$ and €$1$ coins. In how many ways? Start with the largest piece and keep reducing its number:

- two €$5$ notes: €$0$ is left, $1$ way;
- one note: €$5$ is left, the number of €$2$ coins is $0$, $1$ or $2$, and €$1$ coins make up the rest: $3$ ways;
- no notes: the number of €$2$ coins is from $0$ to $5$: $6$ ways.

Altogether there are $1 + 3 + 6 = 10$ ways. Since the groups are separated by the number of notes, we used the sum rule. Since we went in order within each group, we left nothing out.

## Rešeni primeri

### Example 1 (easier): chairs from the workshop

A joiner makes chairs from $4$ kinds of wood. He finishes each chair with one of $3$ varnishes and gives it one of $2$ shapes of backrest. How many different chairs can he make?

**Podatki:** $4$ kinds of wood, $3$ varnishes, $2$ shapes of backrest; for a chair he chooses one of each
**Iščemo:** the number of different chairs

:::formula
The product rule: $a \cdot b \cdot c$
:::

**Rešitev:**

1. The first step is the wood: $4$ possibilities.
2. For each wood there are $3$ varnishes, so $4 \cdot 3 = 12$ combinations of wood and varnish.
3. Each of these also gets one of $2$ backrests: $12 \cdot 2 = 24$.
4. Answer: the joiner can make $24$ different chairs.

### Example 2: a fence of three boards

A fence has three boards in a row. You paint each with one of $4$ colours. Neighbouring boards must not have the same colour. In how many ways can you paint the fence?

**Podatki:** $3$ boards in a row, $4$ colours, neighbouring boards of different colours
**Iščemo:** the number of colourings

:::formula
The product rule, painting from left to right: $4 \cdot 3 \cdot 3$
:::

**Rešitev:**

1. The first board: $4$ possibilities, because nothing restricts it.
2. The second board: all the colours except the colour of the first, so $3$ possibilities.
3. The third board has to differ only from the second. It may repeat the first colour, so it again has $3$ possibilities.
4. Every branch of the tree splits in the same way at each step, so we may multiply: $4 \cdot 3 \cdot 3 = 36$.
5. Answer: you can paint the fence in $36$ ways.

### Example 3 (harder): triangular frames

From strips of wood with whole-number lengths in decimetres you make triangular frames with a perimeter of $15\,\mathrm{dm}$. We count two frames that differ only in the order of their sides as one. How many different frames can you make?

**Podatki:** the sides $a$, $b$, $c$ are whole numbers (in dm), $a + b + c = 15$; the order does not matter
**Iščemo:** the number of different triangles

:::formula
Put the sides in order $a \le b \le c$. The triangle exists if $a + b > c$.
:::

**Rešitev:**

1. Since the order does not matter, we write each triangle only once, with its sides in order $a \le b \le c$.
2. The limits for $c$: since $a + b = 15 - c$, it follows from $a + b > c$ that $15 - c > c$, so $c \le 7$. Since $c$ is the largest, the sum $15$ is at most $3c$: $3c \ge 15$ and $c \ge 5$.
3. $c = 5$: $a + b = 10$ and $b \le 5$, only $(5, 5, 5)$. This is $1$ triangle.
4. $c = 6$: $a + b = 9$ and $b \le 6$: $(4, 5, 6)$ and $(3, 6, 6)$. These are $2$ triangles.
5. $c = 7$: $a + b = 8$ and $b \le 7$: $(4, 4, 7)$, $(3, 5, 7)$, $(2, 6, 7)$, $(1, 7, 7)$. These are $4$ triangles.
6. The groups are separated by the longest side, so we add: $1 + 2 + 4 = 7$.
7. Answer: you can make $7$ different frames.

### Example 4 – now you: a code for the garage

The code of a garage lock has $3$ or $4$ digits. Each digit is from $1$ to $6$ and may be repeated. The last digit must be even. How many different codes are there?

**Podatki:** length $3$ or $4$; digits $1$ to $6$ with repetition; last digit even ($2$, $4$ or $6$)
**Iščemo:** the number of all codes

:::formula
The sum rule by length, and the product rule within each length
:::

**Rešitev:**

1. We divide the codes into three-digit and four-digit ones. The groups do not overlap, so we will add them at the end.
2. Three-digit codes: the first two digits have $6$ possibilities each, the last has $3$, so $6 \cdot 6 \cdot 3 = 108$.
3. Work out the four-digit ones yourself, then add the two groups.

:::premisli
How many four-digit codes are there, and how many altogether?
---
There are $6 \cdot 6 \cdot 6 \cdot 3 = 648$ four-digit codes. The number of all codes is $108 + 648 = 756$.
:::

## Pogoste napake

- **Adding instead of multiplying.** “I have $4$ kinds of wood, $3$ varnishes and $2$ backrests, so $9$ chairs.” This counts the separate parts, not the chairs. Every wood goes with every varnish, so the possibilities are multiplied: $24$.
- **Multiplying instead of adding.** For “a brick *or* a roof” some people work out $2 \cdot 3 = 6$. A product counts pairs, but there is no pair here, because you put on only one piece. For “or” with separate groups, add.
- **A restriction that is too strict or too loose.** For the fence where neighbouring boards must not be the same, some people work out $4 \cdot 3 \cdot 2 = 24$, as if all three had to be different. Others forget the restriction and get $4 \cdot 4 \cdot 4$. At every step ask: what *exactly* does it have to differ from?
- **Listing without order.** Anyone who lists triangles off the top of their head counts $(3, 5, 7)$ and $(5, 3, 7)$ twice or leaves one out. Put them in order $a \le b \le c$ and go by the longest side.
- **A forgotten condition.** The triple $(1, 3, 5)$ has the perimeter $9$, but it is not a triangle, because $1 + 3 < 5$. First write down all the conditions, and only then count.

## Povzetek

- **The product rule:** a decision in steps, where every step has the same number of possibilities for each earlier choice; we multiply the numbers.
- **The sum rule:** we divide the possibilities into groups that do not overlap (“or”); we add the numbers.
- **The tree diagram:** the root, branches for each step, the leaves are the outcomes. If the branches split in the same way on every level, you count by multiplying.
- With a restriction (e.g. neighbours must differ), check for each step how many possibilities *are left*.
- **Systematic listing:** put the elements in order (e.g. $a \le b \le c$), start with the largest and go in order; this way you leave nothing out and count nothing twice.

## Drugače: Korak za korakom s številkami

Let us take a fence with four boards and three colours (red R, blue B, green G), with neighbouring boards different.

1. The first board: $3$ possibilities. At this point we have $3$ beginnings of the fence: R, B, G.
2. The second board: after R both B and G are possible, and similarly for the others. The number of beginnings is $3 \cdot 2 = 6$: RB, RG, BR, BG, GR, GB.
3. The third board: each of the $6$ beginnings continues in $2$ ways, so $6 \cdot 2 = 12$.
4. The fourth board: again $2$ possibilities, $12 \cdot 2 = 24$.

Every time we add a board, the number doubles. So for $n$ boards the number of colourings is $3 \cdot 2 \cdot 2 \cdots 2$, with $n - 1$ twos.

## Drugače: Kot zgodba

Ana is building a birdhouse. First she chooses the wall. In the box she has three colours: red, blue and yellow. When she decides on red, she goes to the shelf with the roofs. Two are waiting there: a wooden one and a tin one.

Ana thinks: “If I chose the blue wall, I would again be standing in front of the same shelf with two roofs. The same with yellow.” Every wall has its own path to every roof, so there are $3 \cdot 2 = 6$ birdhouses.

The next day her neighbour Bor offers three more roofs made of straw. At the shelf Ana now chooses not from two roofs but from five: two old ones *or* three straw ones. So for every wall she has $2 + 3 = 5$ roofs, and there are $3 \cdot 5 = 15$ birdhouses altogether.

## Preveri se

? A picture frame can be in one of $2$ colours, and the glass one of $3$ kinds. Which tree shows all the possible pictures?
- A root with $5$ branches.
~ Five branches would mean that you choose a frame *or* the glass. You choose both, so the tree needs two levels.
+ A root with $2$ branches, each of which splits into $3$.
- A root with $2$ branches, only the first of which splits into $3$.
~ Every frame goes with every glass, so every branch must split, not only the first.
> The first level is the frames ($2$), the second the glass ($3$ for each frame). The tree has $2 \cdot 3 = 6$ leaves.

? A code has $4$ digits from $1$ to $9$, which may be repeated. Roughly how many codes are there?
- around $36$
~ This is $9 + 9 + 9 + 9$. The digits are not added: every new digit multiplies the number of codes by $9$.
- around $730$
~ This is $9 \cdot 9 \cdot 9 = 729$, which holds for three-digit codes. A four-digit code adds one more factor of $9$.
+ around $6500$
- around $60\,000$
~ This would be true for codes with five digits ($9^5 = 59\,049$). With four digits there are four factors of $9$.
> $9 \cdot 9 \cdot 9 \cdot 9 = 6561$, which is about $6500$.

? You paint three boards in a row with $4$ colours, and neighbouring boards must be different. Why is the number of colourings $4 \cdot 3 \cdot 3$ and not $4 \cdot 3 \cdot 2$?
- Because the last board is always painted the same as the first.
~ The third board *may* get the colour of the first, but it does not have to. It has $3$ possibilities, and one of them is the colour of the first.
+ Because the third board has to differ only from the second, not from the first as well.
- Because every board has $3$ colours, and the first has one more.
~ This is just a coincidence of numbers. The last factor is $3$ because we rule out only the colour of the neighbouring board.
> The factor $2$ would be right if all three boards had to be different. Here we forbid only the colour of the neighbour.

? A joiner makes $30$ different wardrobes from $5$ kinds of wood. He combines every kind of wood with every colour of varnish. How many colours of varnish does he have?
- $25$
~ This is $30 - 5$. The wood and the varnish are combined, so their numbers are multiplied, not added.
- $150$
~ This is $30 \cdot 5$. You are looking for the factor that gives $30$ with $5$, so you divide.
+ $6$
> By the product rule $5 \cdot x = 30$, so there are $x = 6$ colours of varnish.

? How many different triangles with whole-number sides have a perimeter of $9$? Triangles that differ only in the order of their sides are the same.
- $7$
~ You also included triples such as $(1, 3, 5)$, where $1 + 3 < 5$. Such a triple is not a triangle.
+ $3$
- $10$
~ You get this if you count $(2, 3, 4)$, $(3, 2, 4)$ and similar ones separately. The order of the sides does not matter here.
> With the sides in order $a \le b \le c$ and the condition $a + b > c$ you get $(3, 3, 3)$, $(2, 3, 4)$ and $(1, 4, 4)$.

:::simboli
a | the number of possibilities in the first step | | | for a triangle: the shortest side
b | the number of possibilities in the second step | | | for a triangle: the middle side
c | the number of possibilities in the third step | | | for a triangle: the longest side, c < a + b
:::
