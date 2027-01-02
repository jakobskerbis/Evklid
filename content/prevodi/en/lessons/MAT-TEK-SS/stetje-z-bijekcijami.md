---
izvirnik: d53433de8305
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In June (30 days) a weather station in the Julian Alps recorded 12 rainy days and 15 days with strong wind. Five days were both rainy and windy. A classmate, Tine, quickly calculates: “There were $30 - 12 - 15 = 3$ calm dry days.”

The calculation looks clean, but it is wrong. By the end of the explanation you will be able to show which days Tine subtracted twice, and you will get the correct answer.

Competition problems in combinatorics rarely let you list all the possibilities. The results are too large. So we use three tools:

- **a bijection**: instead of a difficult set we count an easier one that has the same number of elements;
- **double counting**: we count the same quantity in two ways and set the results equal;
- **inclusion and exclusion**: we correct a count in which we counted something more than once.

## Razlaga

**1. Counting without counting.** Storks nest on the roofs in a village. Each one is standing on its own nest and no nest is empty. Without counting the storks we know: there are as many storks as nests.

This is the idea of a **bijection**. A bijection between the sets $A$ and $B$ is a rule that assigns exactly one element of $B$ to each element of $A$, and in such a way that each element of $B$ gets exactly one from $A$. We use $|A|$ for the **cardinality** of a set, that is, the number of its elements. If there is a bijection between two finite sets, then $|A| = |B|$.

A first example: the subsets of the set $\{1, 2, \dots, n\}$. To each subset we assign a string of zeros and ones of length $n$: in the $i$-th place there is $1$ if $i$ is in the subset. The subset $\{2, 3\}$ of $\{1, 2, 3, 4\}$ corresponds to the string $0110$. Each string gives exactly one subset, so there are as many subsets as strings, that is $2^n$.

*Hiter preizkus:* how many subsets does the set $\{1, 2, 3, 4, 5\}$ have? Answer: $2^5 = 32$, including the empty set and the whole set.

**2. Paths on a grid.** An ant goes from the anthill $A$ at the point $(0, 0)$ to the bush $B$ at the point $(5, 3)$. Each step takes it along a path one unit to the east (E) or to the north (N).

:::risba skica
opis: A grid of 5 by 3 units. The anthill A is at the point (0, 0), the bush B at the point (5, 3). The thick path goes 2 units east, 1 north, 2 east, 2 north and 1 east, which is the string EENEENNE.
območje: -0,8; -0,8 .. 5,8; 3,8
enota: 45
mreža: da
črta: 0; 0 -> 2; 0 -> 2; 1 -> 4; 1 -> 4; 3 -> 5; 3 | oranžna debelo
točka: 0; 0 | A | pod levo
točka: 5; 3 | B | nad desno
podnapis: Path EENEENNE
:::

We write a path as a string of eight letters: five Es and three Ns. Each path gives exactly one such string, and each string exactly one path. And a string is determined once we choose which $3$ of the $8$ places get the letter N. So there are $\binom{8}{3} = 56$ paths. In general, from $(0, 0)$ to $(m, n)$ there are

$$N = \binom{m+n}{n}$$

paths. In the simulation below, “Paths on a grid and binomial coefficients”, each node shows how many paths lead to it. Click a node to close it, and watch how the numbers decrease in all the nodes to the right of it and above it.

:::premisli
Why are there exactly as many paths from $(0, 0)$ to $(5, 3)$ as from $(0, 0)$ to $(3, 5)$? Answer without calculating.
---
In each string swap the letters E and N. This is a bijection between the two kinds of path (reflection of the grid in the bisector of the first quadrant). So $\binom{8}{3} = \binom{8}{5}$.
:::

**3. Identical objects in boxes.** A squirrel hides $5$ identical hazelnuts in $3$ tree hollows. A hollow can also be empty. We write an arrangement as a string of dots (hazelnuts) and two bars that separate the hollows. The string $\bullet\bullet|\,|\bullet\bullet\bullet$ means $2$, $0$ and $3$ hazelnuts.

Each arrangement gives exactly one string with $5$ dots and $2$ bars. We only have to choose the places of the bars among the $7$ characters: $\binom{7}{2} = 21$. In general $k$ boxes are separated by $k - 1$ bars, so there are $n + k - 1$ characters. Therefore $n$ identical objects can be arranged in $k$ boxes in

$$R = \binom{n+k-1}{k-1}$$

ways. This bijection is called **stars and bars**.

*Hiter preizkus:* in how many ways can it hide $4$ hazelnuts in $2$ hollows? Answer: $\binom{5}{1} = 5$, namely $4+0$, $3+1$, $2+2$, $1+3$ and $0+4$.

**4. Double counting.** Flowers of $8$ species grow in a meadow. Each bee from a hive visits exactly $3$ species, and each species is visited by exactly $6$ bees. How many bees are there?

Let us draw a table in our mind: a row for each bee, a column for each species, and $1$ in a cell if the bee has visited the species. We add up the ones by rows: each bee contributes $3$, so altogether this is $3$ times the number of bees. We add up by columns: $8 \cdot 6 = 48$. The sum is the same, so there are $48 : 3 = 16$ bees.

The most common use: in a network of huts and paths, the sum of the numbers of paths from the individual huts is equal to twice the number of paths, because each path has two ends. The number of paths from a hut is called the **degree** of the hut.

*Hiter preizkus:* can exactly $3$ paths lead from each of $7$ mountain huts? Answer: no. The sum $7 \cdot 3 = 21$ is odd, but it must be twice the number of paths.

**5. Inclusion and exclusion.** Let us go back to Tine. Let $D$ be the set of rainy days and $V$ the set of windy days. A day that is both rainy and windy lies in the **intersection** $D \cap V$. Tine subtracted it twice: once among the $12$ and once more among the $15$. So we have to add it back once:

$$|D \cup V| = |D| + |V| - |D \cap V|$$

The union $D \cup V$ is the days with rain or wind: $12 + 15 - 5 = 22$. There were $30 - 22 = 8$ calm dry days, not $3$.

For three sets we add the individual ones, subtract all the pairs and add the intersection of all three. In short:

$$|A \cup B \cup C| = S_1 - S_2 + S_3$$

Here $S_1 = |A| + |B| + |C|$, $S_2$ is the sum of the cardinalities of the three intersections of pairs, and $S_3 = |A \cap B \cap C|$. In the simulation below, “Inclusion–exclusion”, choose two properties and check that the cardinality of the union really is the sum of the cardinalities of the two sets, reduced by the cardinality of the intersection.

:::premisli
A day was rainy, windy and foggy at the same time. How many times is it counted by $S_1$, $S_2$ and $S_3$? Why does $S_3$ have a plus sign?
---
$S_1$ counts it $3$ times, $S_2$ also $3$ times (in all three pairs), $S_3$ once. Altogether $3 - 3 + 1 = 1$. Without $+S_3$ we would not count it at all.
:::

## Rešeni primeri

### Example 1 (easier): an ant going past a flower

An ant goes along a grid from $A(0, 0)$ to $B(5, 3)$, each step to the east or north. On the way it must visit the flower at the node $C(2, 1)$. How many such paths are there?

**Podatki:** start $A(0, 0)$, finish $B(5, 3)$, compulsory node $C(2, 1)$, steps of $1$ to the east or north
**Iščemo:** the number of paths $N$ through $C$

:::formula
$N = \binom{3}{1} \cdot \binom{5}{2}$ (we choose the path $A \to C$ and the path $C \to B$ independently)
:::

**Rešitev:**

1. From $A$ to $C$: $2$ steps E and $1$ step N, we choose the place for N: $\binom{3}{1} = 3$.
2. From $C$ to $B$: $3$ steps E and $2$ steps N: $\binom{5}{2} = 10$.
3. We can combine each path of the first part with each path of the second part: $N = 3 \cdot 10 = 30$.
4. Answer: $30$ of the $56$ paths altogether go through the flower.

### Example 2: duties at a camp

There are $15$ children at a mountain camp. Exactly three are on duty each day. At the end of the camp they find that every pair of children was on duty together exactly once. How many days did the camp last, and how many times was each child on duty?

**Podatki:** $15$ children, $3$ on duty per day, every pair together exactly once
**Iščemo:** the number of days $d$ and the number of duties $r$ of one child

:::formula
Double counting of pairs: $d \cdot \binom{3}{2} = \binom{15}{2}$, for one child $2r = 14$
:::

**Rešitev:**

1. We count the pairs of children who were on duty together. By days: each day gives $\binom{3}{2} = 3$ pairs, altogether $3d$.
2. By pairs: each pair is on duty exactly once, and there are $\binom{15}{2} = 105$ pairs.
3. We set them equal: $3d = 105$, so $d = 35$.
4. Let us choose one child. They are on duty once with each of the other $14$, and at each duty they are with $2$ children. So $2r = 14$ and $r = 7$.
5. Check with another double count: there are $35 \cdot 3 = 105$ places on duty, and also $15 \cdot 7 = 105$.
6. Answer: the camp lasted $35$ days, and each child was on duty $7$ times.

### Example 3 (harder): birdhouses

An ornithologist hangs $10$ identical birdhouses on $4$ trees beside a clearing, at least one on each tree. All that matters is how many birdhouses hang on which tree. In how many ways can she do this?

**Podatki:** $10$ identical birdhouses, $4$ different trees, at least $1$ birdhouse on each tree
**Iščemo:** the number of arrangements $R$

:::formula
Stars and bars: $R = \binom{n+k-1}{k-1}$ for $n$ identical objects in $k$ boxes with no restriction
:::

**Rešitev:**

1. First we satisfy the condition “at least one”: we hang one birdhouse on each tree. $10 - 4 = 6$ birdhouses are left.
2. The arrangements with at least one birdhouse on each tree are in bijection with the arrangements of the remaining $6$ birdhouses with no restriction: for each tree we just add or take away that first birdhouse.
3. For $6$ birdhouses and $4$ trees: $n = 6$, $k = 4$, $R = \binom{9}{3} = 84$.
4. Answer: there are $84$ arrangements.

### Example 4: your turn – trees with a limited load

An ornithologist has $10$ identical birdhouses and $3$ trees. She can hang at most $4$ birdhouses on a tree. In how many ways can she arrange them if she hangs all of them?

**Podatki:** $10$ identical birdhouses, $3$ trees, from $0$ to $4$ birdhouses on each tree
**Iščemo:** the number of arrangements $R$

:::formula
Inclusion and exclusion: $R = U - S_1 + S_2 - S_3$, where $U$ is the number of all arrangements, and $S_1$, $S_2$ and $S_3$ are the sums of the cardinalities of the sets with too many birdhouses
:::

**Rešitev:**

1. With no restriction: $U = \binom{12}{2} = 66$.
2. Let $A_i$ be the set of arrangements in which tree $i$ has at least $5$ birdhouses. We hang $5$ on it in advance and arrange the other $5$ freely: $|A_i| = \binom{7}{2} = 21$. So $S_1 = 3 \cdot 21 = 63$.
3. Two trees with at least $5$ birdhouses use up all $10$: $|A_i \cap A_j| = \binom{2}{2} = 1$, so $S_2 = 3$. All three trees at once are not possible ($15 > 10$), $S_3 = 0$.
4. Calculate $R$ yourself, then check:

:::premisli
What is $R = 66 - 63 + 3 - 0$? Check by listing.
---
$R = 6$. Listing: only the triples $4, 4, 2$ and $4, 3, 3$ are possible, each in $3$ orders, altogether $6$.
:::

## Pogoste napake

- **The intersection subtracted twice.** This is how Tine calculated: $30 - 12 - 15$. The days with rain and wind were subtracted twice. Correction: $30 - (12 + 15 - 5) = 8$.
- **The intersection of all three forgotten.** Anyone who does only $S_1 - S_2$ for three sets never counts an element from all three sets. Always check how many times you count an element from $r$ sets: altogether it must be $1$.
- **A mapping that is not a bijection.** The pairs of children in Example 2 could be counted as $15 \cdot 14 = 210$. These are ordered pairs (Ana–Bor and Bor–Ana), so each unordered pair is counted twice, and you get $70$ days. Before you set things equal, check that each element corresponds to exactly one.
- **Stars and bars for different objects.** The formula $\binom{n+k-1}{k-1}$ holds only for identical objects. With $10$ birdhouses painted in different colours, each one chooses its tree by itself, so there are $4^{10}$ arrangements.
- **A path with one end.** In double counting in a network of paths, the sum of the degrees is not the number of paths but twice that number. So it can never be odd.

## Povzetek

- A bijection between two finite sets means $|A| = |B|$: count a difficult set by means of an easier one.
- Paths on a grid from $(0, 0)$ to $(m, n)$ with steps east and north: $\binom{m+n}{n}$.
- Stars and bars: $n$ identical objects in $k$ boxes in $\binom{n+k-1}{k-1}$ ways; handing some out in advance removes the condition “at least $1$”.
- Double counting: count the same quantity (pairs, ones in a table) by rows and by columns. The sum of the degrees is twice the number of edges.
- Inclusion and exclusion: $|A \cup B| = |A| + |B| - |A \cap B|$; for three sets $S_1 - S_2 + S_3$.
- Deal with an upper limit in distributions by excluding the sets “too many in box $i$”.

## Drugače: Na sliki

A Venn diagram for three properties of days: rain ($A$), wind ($B$), fog ($C$). The circles divide the plane into regions according to how many sets a day lies in.

:::risba skica
opis: Three overlapping circles A (rain), B (wind) and C (fog). The middle region, where all three overlap, is labelled 3, the regions where two overlap 2, and the parts in only one circle 1.
območje: 0; 0 .. 8; 6,4
enota: 36
krog: 3; 3,8 | 1,9 | modra
krog: 5; 3,8 | 1,9 | oranžna črtkano
krog: 4; 2,2 | 1,9 | zelena
napis: 1,9; 5,9 | A | sredina | debelo
napis: 6,1; 5,9 | B | sredina | debelo
napis: 4; 0,1 | C | sredina | debelo
napis: 2,4; 4,2 | 1 | sredina
napis: 5,6; 4,2 | 1 | sredina
napis: 4; 1,3 | 1 | sredina
napis: 4; 4,4 | 2 | sredina
napis: 3,1; 2,5 | 2 | sredina
napis: 4,9; 2,5 | 2 | sredina
napis: 4; 3,2 | 3 | sredina
:::

The numbers tell you in how many circles a region lies. For each kind of region let us count how many times the formula includes it:

| Region | $S_1$ | $S_2$ | $S_3$ |
|---|---|---|---|
| in $1$ circle | $1$ | $0$ | $0$ |
| in $2$ circles | $2$ | $1$ | $0$ |
| in $3$ circles | $3$ | $3$ | $1$ |

In every row $S_1 - S_2 + S_3 = 1$: each day in the union is counted exactly once.

## Drugače: Bolj natančno

A **bijection** is a mapping $f\colon A \to B$ that is **injective** (different elements go to different images) and **surjective** (every element of $B$ is the image of some element). For counting, less is also enough: an injective mapping from $A$ to $B$ proves $|A| \le |B|$. This is how we prove inequalities between numbers of ways in competitions.

**The general principle of inclusion and exclusion** for the sets $A_1, \dots, A_k$:

$$|A_1 \cup \dots \cup A_k| = S_1 - S_2 + S_3 - \dots$$

Here $S_j$ is the sum of the cardinalities of all the intersections of $j$ sets. An element that lies in exactly $r \ge 1$ sets is counted by the formula this many times:

$$\binom{r}{1} - \binom{r}{2} + \dots \pm \binom{r}{r} = 1 - (1 - 1)^r = 1$$

We used the binomial theorem for $(1 - 1)^r$. This is exactly what the table in the section “In a picture” showed for $r = 1, 2, 3$.

An example: the numbers from $1$ to $1000$ that are not divisible by $2$, $3$ or $5$. All those divisible by at least one of them are the union of three sets: $S_1 = 500 + 333 + 200 = 1033$, $S_2 = 166 + 100 + 66 = 332$, $S_3 = 33$. The union has $1033 - 332 + 33 = 734$ numbers, and $1000 - 734 = 266$ are left.

## Preveri se

? Which statement is correct?
- Every set with $n$ elements has $n^2$ subsets.
~ The subsets correspond to the strings of zeros and ones of length $n$, and there are $2^n$ of these, not $n^2$.
+ In a network of huts and paths, the sum of the numbers of paths from the individual huts is equal to twice the number of paths.
- For any two sets $|A \cup B| = |A| + |B|$ holds.
~ This is true only when the intersection is empty. Otherwise you count the elements of the intersection twice.
> Each path has two ends, so the sum over the huts counts it twice. This is double counting.

? Compare: $P$ is the number of paths on a grid from $(0, 0)$ to $(6, 2)$ with steps to the east and north, and $Q$ is the number of two-element subsets of a set with $8$ elements. What is true?
- $P > Q$
~ A path has $8$ steps, and among them we choose $2$ steps to the north. This is the same as choosing $2$ elements out of $8$.
+ $P = Q$
- $P = 2Q$
~ The order of the chosen places in the string does not matter, so we do not count the paths twice.
> A path determines which $2$ of the $8$ steps go north: this is a bijection with the subsets. $P = Q = \binom{8}{2} = 28$.

? A student solved the problem “How many numbers from $1$ to $60$ are divisible by $2$ or by $3$?” like this: “$30$ numbers are divisible by $2$, and $20$ by $3$. Altogether there are $30 + 20 = 50$.” Where is the mistake?
- There are $19$ numbers divisible by $3$, not $20$.
~ $60$ is divisible by $3$ too, so there really are $60 : 3 = 20$ of them.
+ They counted the numbers divisible by $6$ twice; the correct calculation is $30 + 20 - 10 = 40$.
- They should have multiplied instead of adding: $30 \cdot 20$.
~ The product counts pairs of numbers, not numbers. For “or” we add and correct for the intersection.
> The numbers divisible by $2$ and by $3$ are divisible by $6$; there are $10$ of them and they are all in both groups.

? An ant goes along the grid in the picture from $A$ to $B$, each step to the east or north. The node $J$ is a lake that it must avoid. How many paths are left for it?
:::risba skica
opis: A grid of 4 by 3 units. A is at the point (0, 0), B at the point (4, 3). The lake J is at the node (2, 1).
območje: -0,8; -0,8 .. 4,8; 3,8
enota: 50
mreža: da
točka: 0; 0 | A | pod levo
točka: 4; 3 | B | nad desno
krog: 2; 1 | 0,3 | modra polno
napis: 2,4; 0,6 | J | desno | debelo
:::
= 17
~ 35 | These are all the paths from $A$ to $B$. You still have to subtract those that go through the lake.
~ 18 | These are the paths through the lake. We are looking for those that avoid it.
~ 53 | You added the paths through the lake; you should have subtracted them.
> There are $\binom{7}{3} = 35$ paths altogether. Through $J$: $\binom{3}{1} \cdot \binom{4}{2} = 3 \cdot 6 = 18$. $35 - 18 = 17$ are left.

? In $30$ days a weather station recorded: rain on $13$ days, wind on $11$, fog on $8$; rain and wind on $5$ days, rain and fog on $3$, wind and fog on $2$, all three on $1$ day. On how many days was there none of these?
= 7
~ 8 | You forgot to add the day with all three phenomena ($+S_3$).
~ 9 | You subtracted the day with all three phenomena; you should have added it.
~ -2 | You subtracted only the individual phenomena; in doing so you subtracted the days in the intersections more than once.
> Union: $13 + 11 + 8 - 5 - 3 - 2 + 1 = 23$. Without any phenomena: $30 - 23 = 7$ days.

<<RACUN
vrednost: 2^5 | 32
vrednost: factorial(8)/(factorial(3)*factorial(5)) | 56
vrednost: factorial(7)/(factorial(2)*factorial(5)) | 21
vrednost: 8*6/3 | 16
vrednost: 30-(12+15-5) | 8
vrednost: factorial(3)/(factorial(1)*factorial(2))*factorial(5)/(factorial(2)*factorial(3)) | 30
vrednost: (factorial(15)/(factorial(2)*factorial(13)))/(factorial(3)/(factorial(2)*factorial(1))) | 35
vrednost: 14/2 | 7
vrednost: factorial(9)/(factorial(3)*factorial(6)) | 84
vrednost: factorial(12)/(factorial(2)*factorial(10))-3*factorial(7)/(factorial(2)*factorial(5))+3*factorial(2)/(factorial(2)*factorial(0)) | 6
vrednost: 1000-(500+333+200)+(166+100+66)-33 | 266
vrednost: factorial(8)/(factorial(2)*factorial(6)) | 28
vrednost: 30+20-10 | 40
vrednost: factorial(7)/(factorial(3)*factorial(4))-factorial(3)/(factorial(1)*factorial(2))*factorial(4)/(factorial(2)*factorial(2)) | 17
vrednost: 30-(13+11+8-5-3-2+1) | 7
>>

:::simboli
N | number of paths | N = \binom{m+n}{n} | | in Example 1 the number of paths through $C$
m | number of steps to the east | | |
n | number of steps to the north; number of identical objects; number of elements of a set | | | the meaning depends on the formula
k | number of boxes (hollows, trees) | | | in the general principle of inclusion and exclusion the number of sets
R | number of arrangements | R = \binom{n+k-1}{k-1} | | identical objects, boxes can be empty
d | number of days of the camp | d \cdot \binom{3}{2} = \binom{15}{2} | |
r | number of duties of one child; number of sets in which an element lies | | |
D | set of rainy days | | |
V | set of windy days | | |
A, B, C | sets (properties) | | | for paths on a grid these are points: start $A$, finish $B$, flower $C$
A_i | arrangements with too many birdhouses on tree $i$ | | |
S_1 | sum of the cardinalities of the individual sets | S_1 = \lvert A \rvert + \lvert B \rvert + \lvert C \rvert | |
S_2 | sum of the cardinalities of the intersections of pairs | | |
S_3 | cardinality of the intersection of all three sets | S_3 = \lvert A \cap B \cap C \rvert | |
U | number of all arrangements with no restriction | | |
:::
