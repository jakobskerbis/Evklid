---
izvirnik: 82d613a0802d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An experiment for break time: gather six friends. For each pair, check whether both have the other saved in their phone contacts. Draw six dots on a sheet of paper, one for each person. If both people in a pair have each other saved, join their dots with a solid line, otherwise with a dashed one.

There are $15$ pairs. When all the lines are drawn, look for three dots with all three lines between them the same: all solid or all dashed. You will find them. Not because you are lucky: with six people they cannot be avoided, no matter who has whom saved. With five people this is no longer true.

The second part of the experiment: everyone should say how many people in the group are joined to them by a solid line. Add up these numbers. The sum will be even, always.

Both observations are theorems of graph theory. In competitions they solve problems that at first glance look like a hopeless search through cases, with a few lines of reasoning.

## Razlaga

**1. A graph.** We call the dots from the experiment **points** (also vertices) and the lines between them **edges**. A **graph** is a set of points together with edges between some pairs of points. An edge has no direction: if Ana's phone is paired with Bojan's over Bluetooth, Bojan's is also paired with Ana's. We do not allow loops (an edge from a point to itself) or double edges.

A graph in which every pair of points is connected is the **complete graph** $K_n$. We denote the number of edges by $m$. In $K_n$ there are as many edges as there are pairs of points:

$$m = \binom{n}{2} = \frac{n(n - 1)}{2}$$

*Hitro preverjanje:* how many edges does $K_6$ from the experiment have? Answer: $\frac{6 \cdot 5}{2} = 15$.

**2. The degree of a point.** The **degree** of a point $v$, written $d(v)$, is the number of edges that have an endpoint at $v$. For phones: how many devices the phone is paired with. In $K_n$ every point has degree $n - 1$, because it is connected to all the others.

*Hitro preverjanje:* what is the degree of each point in $K_6$? Answer: $5$.

**3. The handshaking lemma.** Let us add up the degrees of all the points. Every edge has two endpoints, so we count it twice in the sum. This is **double counting**: we count the same quantity in two ways, once by points and once by edges:

$$d(v_1) + d(v_2) + \dots + d(v_n) = 2m$$

The name comes from shaking hands. If every participant says how many people they shook hands with, the sum is twice the number of handshakes.

:::premisli
There are seven phones in a group. Is it possible for each one to be paired with exactly three others? Answer without drawing.
---
It is not possible. The sum of the degrees would be $7 \cdot 3 = 21$, which is an odd number. But the handshaking lemma requires an even sum $2m$.
:::

From the lemma follows a **corollary**: the number of points with an odd degree is always even. Points with an even degree contribute an even number to the sum. For the whole sum to be even, the number of odd terms must be even as well.

*Hitro preverjanje:* is there a graph with the degrees $2, 3, 3, 3, 4$? Answer: no, the sum $15$ is odd.

**4. Colouring edges.** In the experiment every pair was connected, but with one of two kinds of line. We say that we have **coloured the edges of the graph $K_6$ with two colours**. Because colours are not always visible on a screen or in print, here we tell them apart by their form: a solid and a dashed line. A **monochromatic triangle** is three points with all three edges between them of the same colour.

*Hitro preverjanje:* how many triples of points (possible triangles) does $K_6$ have? Answer: $\binom{6}{3} = 20$.

**5. Six points are always enough.** The claim: in every colouring of the edges of the graph $K_6$ with two colours there is a monochromatic triangle.

We start the proof at one point $A$. Five edges leave it, and there are two colours. By Dirichlet's principle at least $\left\lceil \frac{5}{2} \right\rceil = 3$ edges are of the same colour. Say that they are solid and lead to the points $B$, $C$, $D$.

Now look at the three edges between these neighbours: $BC$, $CD$ and $BD$. If one of them is solid, for example $BC$, the triangle $ABC$ is solid. If none is solid, all three are dashed and the triangle $BCD$ is dashed. There is no third possibility.

**6. Five points are not enough.** For $K_5$ there is a colouring without a monochromatic triangle. The sides of the pentagon are solid, the diagonals (the star) dashed:

:::risba skica
opis: A regular pentagon with vertices A, B, C, D, E. The sides AB, BC, CD, DE and EA are solid lines. The diagonals AC, AD, BD, BE and CE are dashed and form a star. No three points have all three edges of the same kind.
območje: -2,8; -2,4 .. 2,8; 2,8
enota: 50
črta: 0; 2 -> 1,9; 0,62 -> 1,18; -1,62 -> -1,18; -1,62 -> -1,9; 0,62 -> 0; 2 | modra debelo
črta: 0; 2 -> 1,18; -1,62 -> -1,9; 0,62 -> 1,9; 0,62 -> -1,18; -1,62 -> 0; 2 | oranžna črtkano
točka: 0; 2 | A | nad
točka: 1,9; 0,62 | B | desno
točka: 1,18; -1,62 | C | pod
točka: -1,18; -1,62 | D | pod
točka: -1,9; 0,62 | E | levo
podnapis: Solid sides, dashed diagonals: K₅ without a monochromatic triangle
:::

Any three points of the pentagon have at least one side (solid) and at least one diagonal (dashed) between them. So $6$ is the smallest number of points with this property.

The **Ramsey number** $R(s, t)$ is the smallest $n$ for which every colouring of the edges of $K_n$ with two colours contains a solid $K_s$ or a dashed $K_t$. A triangle is $K_3$, so steps 5 and 6 together say that $R(3, 3) = 6$.

:::premisli
Would the proof from step 5 also work for $K_5$? Where exactly does it get stuck?
---
No. Only four edges leave the point $A$, and Dirichlet guarantees only $\left\lceil \frac{4}{2} \right\rceil = 2$ the same. With two neighbours $B$, $C$ there is just one edge $BC$; if it is dashed, it does not give a triangle. The pentagon shows that this is not merely a weakness of the proof: for five points the claim really is not true.
:::

In the simulation below, “Colouring edges: R(3, 3) = 6”, try to colour the edges of six points so that you avoid a monochromatic triangle. Watch when you get stuck: as soon as one point has three edges of the same colour, there is no safe colour left between its three neighbours.

**7. A strategy for competitions.** With a problem “prove that there is always …”, first translate the text into a graph: what are the points, what are the edges, what are the colours. Then find a point with many edges of the same colour (Dirichlet) and deal with its neighbours. With a question “is it possible …”, first check the parity of the sum of the degrees.

## Rešeni primeri

### Example 1 (easier): smartwatches

We want to connect nine smartwatches over Bluetooth so that each is paired with exactly three others. Is this possible? And what about ten watches?

**Podatki:** $n_1 = 9$ watches, $n_2 = 10$ watches, every watch should have degree $3$
**Iščemo:** whether such a graph exists

:::formula
Handshaking lemma: $d(v_1) + \dots + d(v_n) = 2m$
:::

**Rešitev:**

1. The watches are points, the pairings are edges. Every point should have degree $3$.
2. With nine watches the sum of the degrees is $9 \cdot 3 = 27$. This is an odd number, so it cannot be equal to $2m$.
3. With ten watches the sum is $10 \cdot 3 = 30$, so there would be $m = \frac{30}{2} = 15$ edges. The lemma does not forbid this, but it does not guarantee existence either: we still have to find the graph.
4. We place the watches in a circle. We connect each one with both its neighbours and with the watch five places further on (the opposite watch). Each has three edges.
5. Answer: with nine watches it is not possible, with ten it is possible with $15$ edges.

### Example 2: routers in a network

A network has $12$ routers and $20$ cables, and each cable connects two routers. Each router is connected to three or four others. How many routers have four connections?

**Podatki:** $n = 12$ points, $m = 20$ edges, every degree is $3$ or $4$
**Iščemo:** the number $x$ of points with degree $4$

:::formula
$d(v_1) + \dots + d(v_n) = 2m$, where $x$ points have degree $4$ and the other $12 - x$ have degree $3$
:::

**Rešitev:**

1. The sum of the degrees is $2m = 2 \cdot 20 = 40$.
2. We write the same sum by groups of points and get the equation $4x + 3(12 - x) = 40$.
3. We simplify the equation to $x + 36 = 40$, so $x = 4$.
4. Check: $4 \cdot 4 + 8 \cdot 3 = 40$, which really is $2 \cdot 20$.
5. Answer: four routers have four connections, and eight have three.

### Example 3 (harder): three technologies

Among seventeen phones every pair communicates in exactly one of three ways: Wi-Fi, Bluetooth or NFC. Prove that there are three phones that all communicate with each other in the same way.

**Podatki:** $n = 17$ points, every pair is connected, $3$ colours of edges (Wi-Fi, Bluetooth, NFC)
**Iščemo:** a proof that a monochromatic triangle exists

:::formula
Dirichlet's principle: with $N$ objects in $k$ boxes, some box contains at least $\left\lceil \frac{N}{k} \right\rceil$ objects; in addition $R(3, 3) = 6$
:::

**Rešitev:**

1. The phones are points, every pair is connected, and the way of communicating is the colour. We have $K_{17}$, coloured with three colours.
2. We choose a phone $A$. $16$ edges leave it, and there are three colours. By Dirichlet at least $\left\lceil \frac{16}{3} \right\rceil = 6$ edges are of the same colour, say Wi-Fi, to the phones $B_1, \dots, B_6$. Why it matters that there are exactly six of them becomes clear in the last step.
3. If any two of $B_1, \dots, B_6$ are connected by Wi-Fi, say $B_i$ and $B_j$, then $A B_i B_j$ is a Wi-Fi triangle and we are done.
4. The case remains where there is no Wi-Fi edge between $B_1, \dots, B_6$. Finish this one yourself.

:::premisli
Which colours do the edges between $B_1, \dots, B_6$ then have, and what follows from this?
---
Only Bluetooth and NFC. This is $K_6$ coloured with two colours, and because $R(3, 3) = 6$, it has a monochromatic triangle (Bluetooth or NFC). In every case there are three phones that communicate with each other in the same way.
:::

## Pogoste napake

- **The sum of the degrees as the number of edges.** Anyone who adds up the degrees in Example 2, gets $40$ and says “$40$ cables” has counted every cable twice, once at each endpoint. The correct answer is $m = \frac{40}{2} = 20$.
- **An odd number of points with an odd degree.** “Only one point has an odd degree” is never true. If your count gives this, you have overlooked an edge. The handshaking lemma requires an even number of such points.
- **Dirichlet used too weakly.** From five edges and two colours some people conclude only “at least two of the same colour”. That is true, but it is not enough for the proof. The correct conclusion is at least $\left\lceil \frac{5}{2} \right\rceil = 3$, and it is the third neighbour that makes the triangle possible.
- **Trials instead of a proof, a failed proof instead of a counterexample.** A few colourings of $K_5$ with a monochromatic triangle do not prove that every colouring has one. The other way round: the fact that the proof fails for $K_5$ does not say that the claim is false. For “it is false” you need a specific colouring, for example the pentagon with the star.
- **The theorem chooses the colour.** $R(3, 3) = 6$ guarantees a triangle of one colour *or* the other. That it is solid is not guaranteed: if all the edges are dashed, there is no solid triangle.

## Povzetek

- A graph consists of points and edges. The complete graph $K_n$ has $\binom{n}{2}$ edges.
- The degree $d(v)$ is the number of edges with an endpoint at the point $v$.
- Handshaking lemma: the sum of all the degrees is $2m$. So the number of points with an odd degree is even.
- $R(3, 3) = 6$: every colouring of the edges of $K_6$ with two colours has a monochromatic triangle. For $K_5$ the pentagon with solid sides and dashed diagonals does not have one.
- Proof: a point with five edges has, by Dirichlet, three of the same colour; then we look at the edges between these three neighbours.
- Three colours on $17$ points: Dirichlet gives six neighbours of the same colour, and among them we use $R(3, 3) = 6$.

## Drugače: Na sliki

The whole proof of $R(3, 3) = 6$ in one picture:

:::risba skica
opis: Point A is on the left. Three solid edges go from it to the points B, C and D, and two dashed ones to the points E and F. Between B, C and D there are three grey edges BC, CD and BD, which have not been coloured yet.
območje: -0,8; -0,6 .. 5,4; 5,2
enota: 45
črta: 0; 2,5 -> 3; 4,5 | modra debelo
črta: 0; 2,5 -> 4,5; 3,5 | modra debelo
črta: 0; 2,5 -> 3; 2,5 | modra debelo
črta: 0; 2,5 -> 3; 0 | oranžna črtkano
črta: 0; 2,5 -> 4,5; 1 | oranžna črtkano
črta: 3; 4,5 -> 4,5; 3,5 -> 3; 2,5 -> 3; 4,5 | siva
točka: 0; 2,5 | A | levo
točka: 3; 4,5 | B | nad
točka: 4,5; 3,5 | C | desno
točka: 3; 2,5 | D | pod
točka: 3; 0 | E | pod
točka: 4,5; 1 | F | desno
:::

- The three thick solid lines from $A$ are the ones that Dirichlet guarantees.
- The grey lines $BC$, $CD$ and $BD$ are still waiting for a colour. If you make any of them solid, a solid triangle with $A$ closes.
- If you make all three dashed, the triangle $BCD$ is dashed.

We do not need the edges to $E$ and $F$ or any of the others at all. This is typical of competition proofs: a small part of the picture is decisive.

## Drugače: Bolj natančno

**A general bound.** For Ramsey numbers we have $R(1, t) = 1$, $R(2, t) = t$ and, for $s, t \ge 2$, the recursive bound

$$R(s, t) \le R(s - 1, t) + R(s, t - 1)$$

The proof is the same as for triangles. Take a complete graph on $R(s - 1, t) + R(s, t - 1)$ points. The point $A$ has $R(s - 1, t) + R(s, t - 1) - 1$ edges in it, so by Dirichlet at least $R(s - 1, t)$ solid ones or at least $R(s, t - 1)$ dashed ones. In the first case there is among the solid neighbours a solid $K_{s-1}$ (together with $A$ a solid $K_s$) or a dashed $K_t$. The second case is symmetric. The bound gives $R(3, 4) \le 4 + 6 = 10$; the true value is $9$. It is also known that $R(4, 4) = 18$, but for $R(5, 5)$ only that it lies between $43$ and $46$.

**Three colours.** Example 3 shows that with three colours $17$ points are enough. There is a colouring of $K_{16}$ with three colours without a monochromatic triangle, so $17$ is the smallest possible number.

**How many monochromatic triangles?** In $K_6$ there are always at least two. Count the “two-coloured angles”: pairs of edges from the same point with different colours. A point with $r$ solid and $5 - r$ dashed edges has $r(5 - r) \le 6$ such pairs, and there are at most $6 \cdot 6 = 36$ altogether. A triangle that is not monochromatic has exactly two two-coloured angles, so there are at most $\frac{36}{2} = 18$ such triangles. There are at least $20 - 18 = 2$ monochromatic ones. Double counting and Dirichlet are again the main tools here.

## Preveri se

? The picture shows a network of five devices. Which points have an odd degree?
:::risba skica
opis: A graph with five points A, B, C, D, E and seven edges: AB, AC, BC, BD, CD, CE and DE.
območje: -0,8; -1,2 .. 4,8; 3,2
enota: 50
črta: 0; 1 -> 2; 2,5 -> 4; 2,5 -> 4; -0,5 -> 2; -0,5 -> 0; 1 | modra
črta: 2; 2,5 -> 2; -0,5 -> 4; 2,5 | modra
točka: 0; 1 | A | levo
točka: 2; 2,5 | B | nad
točka: 2; -0,5 | C | pod
točka: 4; 2,5 | D | nad
točka: 4; -0,5 | E | pod
:::
- Only the point $B$.
~ The number of points with an odd degree is always even. Count the edges at the point $D$ as well: $BD$, $CD$ and $DE$.
+ The points $B$ and $D$.
- The point $C$.
~ Four edges leave $C$ ($CA$, $CB$, $CD$, $CE$), which is an even number.
- None, all the degrees are even.
~ Three edges leave $B$: $BA$, $BC$ and $BD$.
> The degrees are $2$, $3$, $4$, $3$, $2$ for $A$, $B$, $C$, $D$, $E$. The sum $14$ is $2 \cdot 7$, and two points have an odd degree, as the handshaking lemma requires.

? A network has $250$ devices, each connected on average to about $4.8$ others. Estimate how many edges the network has.
= 600 | 15
~ 1200 | This is the sum of the degrees. Every edge is counted twice in it, so divide by $2$.
~ 31125 | This is the number of all pairs of devices, as if every device were connected to every other.
> $m = \frac{250 \cdot 4.8}{2} = 600$.

? Why is $R(3, 3) = 6$ and not $5$?
- Because the proof does not work for $K_5$: only four edges leave a point.
~ A failed proof does not say that the claim is false; perhaps another proof would succeed. You need a counterexample.
+ Because there is a colouring of $K_5$ without a monochromatic triangle: solid sides of the pentagon, dashed diagonals.
- Because $K_5$ has an odd number of points.
~ The parity of the number of points plays no role here. With seven points a monochromatic triangle always exists, because $K_7$ contains $K_6$.
> For “five is not enough” we need one specific colouring of $K_5$ without a monochromatic triangle. The pentagon with the star is one.

? A network has $15$ devices and $45$ edges. Every device is connected to the same number of others. To how many?
= 6 | 0
~ 3 | You divided $45$ by $15$ and forgot that both endpoints count every edge: $15d = 2 \cdot 45$.
> By the handshaking lemma $15 \cdot d = 2 \cdot 45 = 90$, so $d = 6$.

? Six students are preparing for a competition. Each pair has either already been on the same team or never. What is definitely true?
- There are three students of whom each pair has already been on the same team.
~ The theorem does not choose the colour. If nobody has been on a team with anybody, there are no such three.
+ There are three of whom each pair has already been on the same team, or three of whom no pair has.
- Every student has already been on a team with at least three others.
~ Dirichlet at one point gives three edges of the *same* colour, and these can be three “never”s.
- There are four students among whom all the pairs are the same.
~ For four points you need many more: $R(4, 4) = 18$, so six students are not enough.
> The students are points, and “already on a team” and “never” are the colours of the edges of $K_6$. Because $R(3, 3) = 6$, a monochromatic triangle exists, but we do not know of which colour.

<<RACUN
vrednost: 6*5/2 | 15
vrednost: binomial(6, 3) | 20
vrednost: ceiling(5/2) | 3
vrednost: ceiling(4/2) | 2
vrednost: 7*3 | 21
vrednost: 2+3+3+3+4 | 15
vrednost: 9*3 | 27
vrednost: 10*3/2 | 15
resi: 4*x+3*(12-x)=40 | x | 4
vrednost: 4*4+8*3 | 40
vrednost: ceiling(16/3) | 6
vrednost: 2+3+4+3+2 | 14
vrednost: 250*4.8/2 | 600
vrednost: 250*249/2 | 31125
resi: 15*d=2*45 | d | 6
vrednost: binomial(6, 3) - 6*6/2 | 2
>>

:::simboli
m | number of edges | m = \frac{1}{2}\left(d(v_1) + \dots + d(v_n)\right) | | in $K_n$ it is $m = \binom{n}{2}$
n | number of points of the graph | | |
d | degree of a point, $d(v)$ | | | number of edges with an endpoint at $v$
v_1, v_2, v_n | points of the graph | | |
K_n | complete graph on $n$ points | | | every pair of points is connected
R | Ramsey number $R(s, t)$ | | | the smallest $n$ such that every colouring of $K_n$ has a solid $K_s$ or a dashed $K_t$
s, t | sizes of the monochromatic complete graphs we are looking for | | |
N | number of objects (Dirichlet) | | |
k | number of boxes (Dirichlet) | | |
x | number of points with degree $4$ | | |
:::
