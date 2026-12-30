---
izvirnik: da75b9b46b95
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the 17th century the French philosopher and mathematician René Descartes (Cartesius in Latin) was looking for a way to connect geometry with calculation. His idea was simple and it changed mathematics: we describe the position of a point with **two numbers**, each with its own role. The first tells us how far we go to the right, the second how far we go up.

You use the same idea when you look for the castle in square “C4” on a tourist map of a town. Column C and row 4 together determine one single square. Much later, when mathematicians had established set theory, the concepts of an **ordered pair** and the **Cartesian product** of sets grew out of this, and they were named after Descartes. With them we describe all the squares of a map, all the connections between places, all the points of a rectangle on a plan. Along the way you will also meet the **power set**: the set of all possible selections from a given set, for example of all plans for which places to visit.

## Razlaga

**1. A tempting wrong idea: a pair is just a set of two elements.** A bus ticket is valid for the journey Ljubljana–Koper. If we wrote it as the set $\{\text{Ljubljana}, \text{Koper}\}$, it would be equal to the set $\{\text{Koper}, \text{Ljubljana}\}$, because in a set the order does not matter. But a ticket in the opposite direction is a different ticket. For cases like this a set is not the right tool.

The fix is an **ordered pair** $(a, b)$. The element $a$ is the **first component**, $b$ the **second component**. The Ljubljana–Koper ticket is the pair $(\text{Ljubljana}, \text{Koper})$. Two ordered pairs are equal only if they agree in both components:

$$(a, b) = (c, d) \iff a = c \wedge b = d$$

That is why $(a, b) \neq (b, a)$ whenever $a \neq b$. For example, $(2, 5) \neq (5, 2)$, although $\{2, 5\} = \{5, 2\}$. The components can also be equal: the pair $(3, 3)$ makes sense, whereas the set $\{3, 3\}$ is just $\{3\}$.

**2. The Cartesian product.** The map has columns $S = \{a, b, c, d\}$ and rows $V = \{1, 2, 3\}$. Every square is an ordered pair (column, row), for example $(c, 2)$. The set of all squares is the Cartesian product $S \times V$. In general, the **Cartesian product** of sets $A$ and $B$ is the set of all ordered pairs whose first component is from $A$ and whose second is from $B$:

$$A \times B = \{(a, b) \mid a \in A \wedge b \in B\}$$

We read it as “$A$ cross $B$”. For $A = \{1, 2\}$ and $B = \{x, y, z\}$ we have $A \times B = \{(1, x), (1, y), (1, z), (2, x), (2, y), (2, z)\}$.

**3. A second tempting idea: $A \times B = B \times A$, since multiplication is commutative.** Not true. $S \times V$ contains the pair $(c, 2)$, while $V \times S$ contains the pair $(2, c)$, which is different. In general the Cartesian product is **not commutative**: $A \times B \neq B \times A$.

:::premisli
For which sets $A$ and $B$ does $A \times B = B \times A$ hold after all? Make a prediction before you look.
---
If $A = B$ (then swapping changes nothing) or if at least one of the sets is empty (then both products are $\emptyset$). In all other cases there exist $a \in A$ and $b \in B$ for which the pair $(a, b)$ is not in $B \times A$.
:::

**4. The cardinality of a Cartesian product.** We have been writing the cardinality of a set (its number of elements) as $|A|$; the Matura catalogue and some textbooks write $m(A)$, with the same meaning. We can arrange the elements of the product in a table: each element of $A$ gets its own row, each element of $B$ its own column. Each cell of the table is one pair. For $|A| = 2$ and $|B| = 3$ the number of cells is $2 \cdot 3 = 6$. For finite sets we have

$$|A \times B| = |A| \cdot |B|$$

A map with four columns and three rows has $4 \cdot 3 = 12$ squares. So the cardinalities are **multiplied**, not added. This is also where the name product comes from.

:::premisli
How many elements does $A \times \emptyset$ have if $A$ has five elements? Why?
---
None: $A \times \emptyset = \emptyset$. For a pair you need a second component from the empty set, but there is no such element. The formula agrees: $5 \cdot 0 = 0$.
:::

**5. The graph of a Cartesian product.** If $A$ and $B$ are sets of numbers, every pair $(x, y) \in A \times B$ is a point in the coordinate system. The **graph** of the product is the set of these points. For $A = \{1, 2, 3\}$ and $B = \{1, 2\}$ we get $3 \cdot 2 = 6$ points in two rows:

:::risba graf
opis: The graph of the Cartesian product of the sets A = {1, 2, 3} and B = {1, 2}. Six points: (1, 1), (2, 1), (3, 1) in the lower row and (1, 2), (2, 2), (3, 2) in the upper row.
x: 0 .. 4 | 1 | x
y: 0 .. 3 | 1 | y
enako: da
točka: 1; 1 | | | modra
točka: 2; 1 | | | modra
točka: 3; 1 | | | modra
točka: 1; 2 | | | modra
točka: 2; 2 | | | modra
točka: 3; 2 | (3, 2) | desno | modra
:::

We read the first components on the $x$-axis, the second on the $y$-axis. For sets of natural numbers the points always lie at the intersections of the grid. The graph of $\mathbb{N} \times \mathbb{N}$ consists of all such intersections with both coordinates at least $1$; there are infinitely many of them.

If the sets are **intervals**, the points merge into a shape. The notation $[1, 3]$ means all real numbers $x$ with $1 \le x \le 3$, including the endpoints (more on this in the lesson on intervals). The product $[1, 3] \times [0, 2]$ consists of all points $(x, y)$ with $1 \le x \le 3$ and $0 \le y \le 2$, that is, a rectangle together with its boundary:

:::risba graf
opis: The graph of the Cartesian product of the intervals [1, 3] and [0, 2]: a shaded rectangle with vertices (1, 0), (3, 0), (3, 2) and (1, 2); the boundary is drawn with a solid line because it is included.
x: 0 .. 4 | 1 | x
y: 0 .. 3 | 1 | y
enako: da
pravokotnik: 1; 0 .. 3; 2 | modra
točka: 1; 0 | (1, 0) | pod
točka: 3; 2 | (3, 2) | nad desno
:::

A mixed example: $\{1, 2, 3\} \times [0, 2]$ consists of three vertical line segments, at $x = 1$, $x = 2$ and $x = 3$, each from $y = 0$ to $y = 2$.

In the simulation below (“Ordered pairs in the coordinate plane”), in the “Point” mode, drag the point to $(2, 3)$ and then to $(3, 2)$: you get two different points, so the order in an ordered pair matters. In the “Hit the point” mode, practise always reading $x$ first and only then $y$.

**6. The power set.** On a trip you can visit places from $A = \{\text{Piran}, \text{Bled}\}$. The possible plans are: no place, only Piran, only Bled, both. Each plan is a subset of the set $A$. The **power set** $\mathcal{P}(A)$ is the set of all subsets of the set $A$:

$$\mathcal{P}(A) = \{X \mid X \subseteq A\}$$

For $A = \{1, 2\}$ we have $\mathcal{P}(A) = \{\emptyset, \{1\}, \{2\}, \{1, 2\}\}$. The elements of a power set are **sets**. That is why $\{1\} \in \mathcal{P}(A)$, whereas the number $1$ is not an element of $\mathcal{P}(A)$. The empty set and the whole set $A$ are always in $\mathcal{P}(A)$. It is easiest to list the subsets by size: first the one with $0$ elements, then those with $1$, with $2$ and so on.

**7. The cardinality of the power set (Higher level).** When you build a subset, you decide for each element: take it or leave it. With $n$ elements these are $n$ successive decisions with two options each, so

$$|\mathcal{P}(A)| = 2^n, \text{ if } |A| = n$$

For $A = \{1, 2\}$ this is $2^2 = 4$, which agrees with the list above. You met the same reasoning with truth tables: $n$ statements give $2^n$ rows.

## Rešeni primeri

### Example 1 (easier): choosing a trip

A family is choosing a place $K = \{\text{Piran}, \text{Bled}, \text{Ptuj}\}$ and a means of transport $V = \{\text{train}, \text{bus}\}$. Write down all the possible choices (place, transport). How many are there? Is $(\text{train}, \text{Bled})$ one of them?

**Podatki:** $K = \{\text{Piran}, \text{Bled}, \text{Ptuj}\}$, $|K| = 3$; $V = \{\text{train}, \text{bus}\}$, $|V| = 2$
**Iščemo:** $K \times V$, $|K \times V|$ and whether $(\text{train}, \text{Bled}) \in K \times V$

:::formula
$K \times V = \{(k, v) \mid k \in K \wedge v \in V\}$ and $|K \times V| = |K| \cdot |V|$
:::

**Rešitev:**

1. We combine every place with every means of transport, with the place first: $(\text{Piran}, \text{train})$, $(\text{Piran}, \text{bus})$, $(\text{Bled}, \text{train})$, $(\text{Bled}, \text{bus})$, $(\text{Ptuj}, \text{train})$, $(\text{Ptuj}, \text{bus})$.
2. We count them and check with the formula: $|K \times V| = 3 \cdot 2 = 6$.
3. The pair $(\text{train}, \text{Bled})$ has its first component from $V$, not from $K$, so it is not in $K \times V$ (it is in $V \times K$).
4. Answer: there are $6$ possible choices; the pair $(\text{train}, \text{Bled})$ is not an element of $K \times V$; the correct way to write this choice is $(\text{Bled}, \text{train})$.

### Example 2: two graphs

Let $A = \{1, 2, 3\}$ and $B = \{0, 2\}$. Draw the graphs of $A \times B$ and $B \times A$ in the same coordinate system. Which points do they have in common?

**Podatki:** $A = \{1, 2, 3\}$, $B = \{0, 2\}$
**Iščemo:** the graphs of $A \times B$ and $B \times A$ and their common points

:::formula
$(x, y) \in A \times B \iff x \in A \wedge y \in B$
:::

**Rešitev:**

1. $A \times B = \{(1, 0), (2, 0), (3, 0), (1, 2), (2, 2), (3, 2)\}$: the first coordinate is from $A$, the second from $B$.
2. $B \times A = \{(0, 1), (0, 2), (0, 3), (2, 1), (2, 2), (2, 3)\}$: now the first is from $B$.
3. We draw both (the solid dots are $A \times B$, the small circles $B \times A$):

:::risba graf
opis: The graph of A × B as six solid dots: (1, 0), (2, 0), (3, 0), (1, 2), (2, 2), (3, 2). The graph of B × A as six small circles: (0, 1), (0, 2), (0, 3), (2, 1), (2, 2), (2, 3). The dashed line y = x. The only point that is both a dot and a circle is (2, 2).
x: -1 .. 4 | 1 | x
y: -1 .. 4 | 1 | y
enako: da
črta: -1; -1 -> 4; 4 | siva črtkano
točka: 1; 0 | | | modra
točka: 2; 0 | | | modra
točka: 3; 0 | | | modra
točka: 1; 2 | | | modra
točka: 2; 2 | (2, 2) | desno | modra
točka: 3; 2 | | | modra
krog: 0; 1 | 0,2 | oranžna
krog: 0; 2 | 0,2 | oranžna
krog: 0; 3 | 0,2 | oranžna
krog: 2; 1 | 0,2 | oranžna
krog: 2; 2 | 0,2 | oranžna
krog: 2; 3 | 0,2 | oranžna
:::

4. The graphs are mirror images of each other in the line $y = x$, because swapping the components swaps the coordinates. A common point must have both coordinates in $A$ and in $B$ at the same time; the only such element is $2$, so the only common point is $(2, 2)$.
5. Answer: the graphs are different, so $A \times B \neq B \times A$; the only common point is $(2, 2)$.

### Example 3 (harder): a reserve on a map

On a hiking map the coordinates are in kilometres. A forest reserve is the set $R = [2, 5] \times [1, 3]$. Draw $R$. Do the hut $K(4, 2)$ and the spring $I(2, 4)$ lie in the reserve? What is the area of the reserve? Is $[1, 3] \times [2, 5]$ the same reserve?

**Podatki:** $R = [2, 5] \times [1, 3]$ (in km), $K(4, 2)$, $I(2, 4)$
**Iščemo:** a drawing of $R$, whether $K$ and $I$ are in $R$, the area of the reserve, a comparison with $[1, 3] \times [2, 5]$

:::formula
$(x, y) \in [2, 5] \times [1, 3] \iff 2 \le x \le 5 \wedge 1 \le y \le 3$; the area of a rectangle is width times height
:::

**Rešitev:**

1. The graph is a rectangle with vertices $(2, 1)$, $(5, 1)$, $(5, 3)$ and $(2, 3)$, with the boundary included:

:::risba graf
opis: A map with coordinates in kilometres. The shaded rectangle R from x = 2 to x = 5 and from y = 1 to y = 3. The point K(4, 2) is inside the rectangle, the point I(2, 4) is above it.
x: 0 .. 6 | 1 | x [km]
y: 0 .. 5 | 1 | y [km]
enako: da
pravokotnik: 2; 1 .. 5; 3 | zelena
napis: 3,5; 1,5 | R | sredina | zelena debelo
točka: 4; 2 | K(4, 2) | desno | modra
točka: 2; 4 | I(2, 4) | desno | rdeča
:::

2. The hut: $2 \le 4 \le 5$ and $1 \le 2 \le 3$; both inequalities hold, so $K \in R$.
3. The spring: $2 \le 2 \le 5$ holds, but $4 > 3$, so $I \notin R$. One coordinate outside is enough.
4. The sides measure $5 - 2 = 3$ km and $3 - 1 = 2$ km, so the area is $3 \cdot 2 = 6\,\text{km}^2$.
5. The set $[1, 3] \times [2, 5]$ is a rectangle $2$ km wide and $3$ km high that lies somewhere else. It has the same area, but it is a different reserve: now $[1, 3]$ is on the $x$-axis and $[2, 5]$ on the $y$-axis.
6. Answer: the hut is in the reserve, the spring is not; the area is $6\,\text{km}^2$; $[1, 3] \times [2, 5]$ is not the same reserve.

### Example 4: now it's your turn, travel plans

On holiday you can visit places from $A = \{\text{Piran}, \text{Bled}, \text{Ptuj}\}$; you can also visit none or all of them. Each plan is a subset of $A$. Write down $\mathcal{P}(A)$.

**Podatki:** $A = \{\text{Piran}, \text{Bled}, \text{Ptuj}\}$, $|A| = 3$
**Iščemo:** the power set $\mathcal{P}(A)$

:::formula
$\mathcal{P}(A) = \{X \mid X \subseteq A\}$; list the subsets by size
:::

**Rešitev:**

1. No place: $\emptyset$.
2. One place: $\{\text{Piran}\}$, $\{\text{Bled}\}$, $\{\text{Ptuj}\}$.
3. Add the subsets with two places and with three, then count them all.

:::premisli
Which subsets are missing and how many elements does $\mathcal{P}(A)$ have?
---
Two places: $\{\text{Piran}, \text{Bled}\}$, $\{\text{Piran}, \text{Ptuj}\}$, $\{\text{Bled}, \text{Ptuj}\}$. Three: $\{\text{Piran}, \text{Bled}, \text{Ptuj}\}$. Altogether $1 + 3 + 3 + 1 = 8$ plans.

(Higher level) Check: $2^3 = 8$.
:::

## Pogoste napake

- **The order in a pair “does not matter”.** A student writes $(\text{train}, \text{Bled}) \in K \times V$ because both items really are available. But a pair is not a set: the first component must be from the first set. Correct: $(\text{Bled}, \text{train})$. For the same reason $A \times B \neq B \times A$ when $A \neq B$ and neither is empty.
- **The cardinalities are added.** Out of habit from unions, a student calculates $|A \times B| = |A| + |B|$. But each element of $A$ forms a pair with **every** element of $B$, so the number of pairs is $|A| \cdot |B|$. With $3$ places and $2$ means of transport there are $6$ choices, not $5$.
- **The elements of a power set written as numbers.** Writing $\mathcal{P}(\{1, 2\}) = \{1, 2, \{1, 2\}\}$ is wrong. The elements of $\mathcal{P}(A)$ are subsets: $\{1\}$ and $\{2\}$, not $1$ and $2$. Often $\emptyset$, which is a subset of every set, is missing too.
- **A rectangle instead of points (or the other way round).** For $\{1, 2, 3\} \times \{1, 2\}$ a student draws a whole rectangle. Finite sets give only individual points; a shape appears only with intervals.
- (Higher level) **$|\mathcal{P}(A)| = 2n$ instead of $2^n$.** When you add one element to a set, the number of subsets does not increase by $2$ but **doubles**: every old subset is still there, and each one also gets a version with the new element.

## Povzetek

**Ordered pair:**

$$(a, b) = (c, d) \iff a = c \wedge b = d$$

- If $a \neq b$, then $(a, b) \neq (b, a)$.

**Cartesian product:**

$$A \times B = \{(a, b) \mid a \in A \wedge b \in B\}$$

- In general $A \times B \neq B \times A$.
- **Cardinality** (the catalogue writes $m(A \times B) = m(A) \cdot m(B)$):

$$|A \times B| = |A| \cdot |B|$$

- **Graph:** finite sets give individual points.
- Intervals give a rectangle, e.g. $[1, 3] \times [0, 2]$.
- The **power set** $\mathcal{P}(A)$ is the set of all subsets of $A$.
- $\mathcal{P}(A)$ always contains $\emptyset$ and $A$.
- The elements of $\mathcal{P}(A)$ are sets.
- (Higher level) If $A$ has $n$ elements, then $|\mathcal{P}(A)| = 2^n$.

## Ponovitev

**Formule**
- $(a, b) = (c, d) \iff a = c \wedge b = d$ (learn by heart)
- $A \times B = \{(a, b) \mid a \in A \wedge b \in B\}$ (learn by heart)
- $|A \times B| = |A| \cdot |B|$ (learn by heart)
- $\mathcal{P}(A)$: all the subsets of $A$, including $\emptyset$ and $A$ (learn by heart)
- Higher level: $|A| = n \Rightarrow |\mathcal{P}(A)| = 2^n$ (learn by heart)

**Postopek**
1. Form the pairs in order: the first component from $A$, the second from $B$.
2. Combine each element of $A$ with every element of $B$; count $|A| \cdot |B|$.
3. Graph: finite sets give points, intervals a rectangle.
4. For $\mathcal{P}(A)$ list the subsets by size, from $\emptyset$ to $A$.

**Pazi na**
- The order in a pair matters: in general $A \times B \ne B \times A$.
- The cardinalities are multiplied, not added: $3 \cdot 2 = 6$ pairs.
- The elements of $\mathcal{P}(A)$ are sets: $\{1\}$, not $1$; do not forget $\emptyset$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Let $A = \{-1, 0, 2\}$ and $B = \{1, 3\}$. By listing its elements, write down the Cartesian product $A \times B$ and draw its graph.

**Rešitev:**

1. We combine each element of $A$ with every element of $B$, with the first component from $A$: $A \times B = \{(-1, 1), (-1, 3), (0, 1), (0, 3), (2, 1), (2, 3)\}$.
2. Check: $|A \times B| = 3 \cdot 2 = 6$ pairs.
3. The graph is six points in two rows, at $y = 1$ and at $y = 3$:

:::risba graf
opis: The graph of the Cartesian product of the sets A = {−1, 0, 2} and B = {1, 3}. Six points: (−1, 1), (0, 1), (2, 1) in the lower row and (−1, 3), (0, 3), (2, 3) in the upper row.
x: -2 .. 3 | 1 | x
y: 0 .. 4 | 1 | y
enako: da
točka: -1; 1 | | | modra
točka: 0; 1 | | | modra
točka: 2; 1 | | | modra
točka: -1; 3 | (−1, 3) | levo | modra
točka: 0; 3 | | | modra
točka: 2; 3 | (2, 3) | desno | modra
:::

4. Answer: $A \times B = \{(-1, 1), (-1, 3), (0, 1), (0, 3), (2, 1), (2, 3)\}$; the graph is six individual points.

**Točkovanje:** 1 mark for pairs with the first component from $A$ and the second from $B$, 1 mark for all six pairs, 1 mark for the graph with six points (without superfluous points or line segments).

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

Consider the intervals $A = [-1, 2]$ and $B = [1, 3]$.

a) Determine whether the points $T(0, 2)$ and $L(2, 0)$ lie on the graph of the Cartesian product $A \times B$. Justify your answer. (2 marks)
b) In the same coordinate system, draw the graphs of $A \times B$ and $B \times A$. (2 marks)
c) Write the intersection of the graphs from b) as a Cartesian product of two intervals and calculate its area. (2 marks)
d) Justify that $A \times B \neq B \times A$. (1 mark)

**Rešitev:**

1. a) For $T(0, 2)$ we have $0 \in [-1, 2]$ and $2 \in [1, 3]$, so $T \in A \times B$.
2. a) For $L(2, 0)$ we have $2 \in [-1, 2]$, but $0 \notin [1, 3]$, so $L \notin A \times B$.
3. b) $A \times B$ is a rectangle with $-1 \le x \le 2$ and $1 \le y \le 3$, while $B \times A$ is a rectangle with $1 \le x \le 3$ and $-1 \le y \le 2$. Both include the boundary:

:::risba graf
opis: Two rectangles in the same coordinate system. The blue rectangle A × B has vertices (−1, 1), (2, 1), (2, 3) and (−1, 3). The orange rectangle B × A has vertices (1, −1), (3, −1), (3, 2) and (1, 2). They overlap in the square with vertices (1, 1), (2, 1), (2, 2) and (1, 2).
x: -2 .. 4 | 1 | x
y: -2 .. 4 | 1 | y
enako: da
pravokotnik: -1; 1 .. 2; 3 | modra
pravokotnik: 1; -1 .. 3; 2 | oranžna
napis: -0,5; 2,5 | A × B | sredina | modra debelo
napis: 2,5; -0,5 | B × A | sredina | oranžna debelo
:::

4. c) The point $(x, y)$ lies on both graphs when $x \in A \cap B$ and $y \in B \cap A$. Since $A \cap B = [1, 2]$, the intersection of the graphs is $[1, 2] \times [1, 2]$.
5. c) This is a square with side $2 - 1 = 1$; its area is $1 \cdot 1 = 1$ square unit.
6. d) The point $L(2, 0)$ lies on the graph of $B \times A$, because $2 \in B$ and $0 \in A$, but by a) it does not lie on the graph of $A \times B$. So the sets have different elements.
7. Answer: $T \in A \times B$, $L \notin A \times B$; the intersection of the graphs is $[1, 2] \times [1, 2]$ with area $1$; since $(2, 0) \in B \times A$ and $(2, 0) \notin A \times B$, we have $A \times B \neq B \times A$.

**Točkovanje:** a) 1 mark for $T \in A \times B$ with justification, 1 mark for $L \notin A \times B$ with justification; b) 1 mark for the rectangle $A \times B$, 1 mark for the rectangle $B \times A$; c) 1 mark for $[1, 2] \times [1, 2]$, 1 mark for the area $1$; d) 1 mark for a point that lies on one graph but not on the other.

### Question 3 (Higher level): structured question, 10 marks, Paper 1 (no calculator)

Let $A = \{1, 2, 3\}$ and $B = \{0, 5\}$.

a) Write down the power set $\mathcal{P}(B)$. (2 marks)
b) How many elements do the sets $\mathcal{P}(A)$ and $A \times \mathcal{P}(B)$ have? (2 marks)
c) For each of the statements $\{5\} \in \mathcal{P}(B)$, $5 \in \mathcal{P}(B)$ and $(\{0\}, 2) \in A \times \mathcal{P}(B)$ determine whether it is true, and justify your answer. (3 marks)
d) We add some new elements to the set $A$. The power set of the set obtained in this way has $128$ elements. How many elements did we add? How many subsets of the new set do not contain the number $1$? (3 marks)

**Rešitev:**

1. a) We list the subsets by size: $\emptyset$; $\{0\}$, $\{5\}$; $\{0, 5\}$. So $\mathcal{P}(B) = \{\emptyset, \{0\}, \{5\}, \{0, 5\}\}$.
2. b) Since $|A| = 3$, we have $|\mathcal{P}(A)| = 2^3 = 8$.
3. b) Since $|\mathcal{P}(B)| = 4$, we have $|A \times \mathcal{P}(B)| = |A| \cdot |\mathcal{P}(B)| = 3 \cdot 4 = 12$.
4. c) $\{5\} \subseteq B$, so $\{5\} \in \mathcal{P}(B)$: the statement is true.
5. c) The elements of $\mathcal{P}(B)$ are the subsets of the set $B$. The number $5$ is an element of the set $B$ but not a subset of it, so the statement $5 \in \mathcal{P}(B)$ is false.
6. c) The first component of a pair in $A \times \mathcal{P}(B)$ must be from $A$, but $\{0\} \notin A$. The statement is false; the correct one would be $(2, \{0\}) \in A \times \mathcal{P}(B)$.
7. d) If the new set has $n$ elements, then $2^n = 128 = 2^7$, so $n = 7$. We added $7 - 3 = 4$ elements.
8. d) The subsets of the new set that do not contain the number $1$ are exactly the subsets of the set of the remaining $6$ elements. There are $2^6 = 64$ of these.
9. Answer: $\mathcal{P}(B) = \{\emptyset, \{0\}, \{5\}, \{0, 5\}\}$; $|\mathcal{P}(A)| = 8$, $|A \times \mathcal{P}(B)| = 12$; the first statement is true, the other two are false; we added $4$ elements, and $64$ subsets do not contain the number $1$.

**Točkovanje:** a) 1 mark for $\emptyset$ and $\{0, 5\}$, 1 mark for $\{0\}$ and $\{5\}$, written as sets; b) 1 mark for $8$, 1 mark for $12$; c) 1 mark for each correct decision with justification; d) 1 mark for $n = 7$, 1 mark for $4$ added elements, 1 mark for $64$.

### Oral question 1

:::premisli
What is the Cartesian product of two sets and how many elements does it have if the sets are finite?
---
The Cartesian product $A \times B$ is the set of all ordered pairs $(a, b)$ in which $a \in A$ and $b \in B$. Two ordered pairs are equal only if they agree in both components, so the order of the components matters. For finite sets we have $|A \times B| = |A| \cdot |B|$, because each element of $A$ forms a pair with every element of $B$.
:::

### Oral question 2

:::premisli
Give an example of sets $A$ and $B$ for which $A \times B \neq B \times A$, and explain when the two products are equal.
---
For $A = \{1\}$ and $B = \{2\}$ we have $A \times B = \{(1, 2)\}$ and $B \times A = \{(2, 1)\}$. The pairs $(1, 2)$ and $(2, 1)$ are different, because they differ in the first component. The products $A \times B$ and $B \times A$ are equal only if $A = B$ or if at least one of the sets is empty. The graph of the product $B \times A$ is the mirror image of the graph of $A \times B$ in the line $y = x$.
:::

### Oral question 3

:::premisli
(Higher level) How many subsets does a set with $n$ elements have? Justify your answer.
---
A set with $n$ elements has $2^n$ subsets, so $|\mathcal{P}(A)| = 2^n$. When we build a subset, we decide for each element separately whether to take it or not. These are $n$ successive decisions with two options each, so the total number of choices is $2 \cdot 2 \cdots 2 = 2^n$. Among them are also the empty set, when we take no element, and the whole set, when we take them all.
:::

## Drugače: Kot zgodba

Ana is planning a summer journey. On the table she has a map divided into squares: the columns are labelled with the letters $a$ to $f$, the rows with the numbers from $1$ to $5$. The campsite she is looking for is in square $(d, 4)$. Her brother Jan looks for it in $(4, d)$ and of course does not find it, because there is no column “4” on the map at all. Ana explains to him: first the letter, then the number, otherwise you are talking about a different pair or about nothing.

Jan counts the squares: $6$ columns, with $5$ squares in each, so $6 \cdot 5 = 30$. This is the cardinality of the Cartesian product of the set of columns and the set of rows.

In the evening they talk about which sights they would visit: a castle, a cave, a waterfall. Jan lists them: only the castle, only the cave, only the waterfall, the castle and the cave, the castle and the waterfall, the cave and the waterfall, all three. Ana adds: “And the option of visiting nothing and swimming all day.” In this way they have written down all $8$ elements of the power set.

(Higher level) But when they also think of a museum, Ana finds that the number of plans is not $8 + 1$ but $16$: every old plan can be carried out with the museum or without it.

## Drugače: Korak za korakom s številkami

Problem: $A = \{1, 2, 3\}$, $B = \{4, 5\}$.

1. **Table of pairs.** The rows are the elements of $A$, the columns the elements of $B$:

| | $4$ | $5$ |
|---|---|---|
| $1$ | $(1, 4)$ | $(1, 5)$ |
| $2$ | $(2, 4)$ | $(2, 5)$ |
| $3$ | $(3, 4)$ | $(3, 5)$ |

2. **Cardinality.** Three rows with two cells each: $|A \times B| = 3 \cdot 2 = 6$.
3. **The reversed product.** $B \times A$ also has $6$ elements, but $(1, 4) \notin B \times A$, because $1 \notin B$.
4. **The power set of $B$.** By size: $\emptyset$; $\{4\}$, $\{5\}$; $\{4, 5\}$. So $\mathcal{P}(B) = \{\emptyset, \{4\}, \{5\}, \{4, 5\}\}$.
5. **The power set of $A$.** $\emptyset$; $\{1\}$, $\{2\}$, $\{3\}$; $\{1, 2\}$, $\{1, 3\}$, $\{2, 3\}$; $\{1, 2, 3\}$, altogether $1 + 3 + 3 + 1 = 8$.
6. (Higher level) **Check using cardinality.** $|\mathcal{P}(B)| = 2^2 = 4$ and $|\mathcal{P}(A)| = 2^3 = 8$.

## Preveri se

? The picture shows seven points. Six of them make up the graph of $A \times B$ for $A = \{1, 2, 3\}$ and $B = \{1, 2\}$. Which point does not belong?
:::risba graf
opis: Seven points in a coordinate system: (1, 1), (2, 1), (3, 1), (1, 2), (2, 2), (3, 2) and (2, 3).
x: 0 .. 4 | 1 | x
y: 0 .. 4 | 1 | y
enako: da
točka: 1; 1 | | | modra
točka: 2; 1 | | | modra
točka: 3; 1 | | | modra
točka: 1; 2 | | | modra
točka: 2; 2 | | | modra
točka: 3; 2 | | | modra
točka: 2; 3 | | | modra
:::
- $(1, 1)$
~ This point belongs: $1 \in A$ and $1 \in B$. Equal components are allowed in a pair.
- $(3, 2)$
~ This one belongs: $3 \in A$, $2 \in B$. Perhaps you thought that $3$ “is not in both”, but the first component only has to be in $A$.
+ $(2, 3)$
- $(2, 1)$
~ This one belongs: $2 \in A$ and $1 \in B$.
> The second coordinate must be from $B = \{1, 2\}$, but the point $(2, 3)$ has the second coordinate $3 \notin B$. The pair $(2, 3)$ would be in $B \times A$, not in $A \times B$.

? We have $|A| = 5$ and $|B| = 4$. We add one new element to the set $A$, while $B$ stays the same. By how many elements does $A \times B$ increase?
= 4 | 0
~ 1 | This would be so if the cardinalities were added. The new element forms a pair with each of the $4$ elements of the set $B$.
~ 24 | This is the new cardinality $6 \cdot 4$, but the question asks by how much it has increased.
> Before $5 \cdot 4 = 20$, after $6 \cdot 4 = 24$; the difference is $4$, one new pair for each element of $B$.

? Nika wrote down the power set of the set $\{a, b\}$. In which step is the mistake?
1) the subset with $0$ elements: $\emptyset$; 2) the subsets with $1$ element: $\{a\}$, $\{b\}$; 3) the subset with $2$ elements: $\{a, b\}$; 4) so $\mathcal{P}(\{a, b\}) = \{a, b, \{a, b\}\}$.
- In step 1, because $\emptyset$ is not a subset.
~ The empty set is a subset of every set, so step 1 is correct.
- In step 2, because she should have written $a$ and $b$ without curly brackets.
~ A subset is a set, so the brackets are right. This is exactly what Nika forgot in step 4.
- In step 3, because $\{a, b\}$ is not a proper subset.
~ The power set contains all the subsets, including the whole set.
+ In step 4.
> The correct result is $\mathcal{P}(\{a, b\}) = \{\emptyset, \{a\}, \{b\}, \{a, b\}\}$. In step 4 Nika left out $\emptyset$ and wrote the elements $a$, $b$ instead of the sets $\{a\}$, $\{b\}$.

? (no calculator) The Cartesian product $A \times B$ has $42$ elements and the set $A$ has $6$. How many elements does $B$ have?
= 7 | 0
~ 36 | You subtracted $42 - 6$, as if the cardinalities were added. In fact $|A| \cdot |B| = 42$.
~ 252 | You multiplied $42 \cdot 6$. From $6 \cdot |B| = 42$ you have to divide.
> $6 \cdot |B| = 42$, so $|B| = 42 : 6 = 7$.

? Put in order the steps for writing down $\mathcal{P}(\{p, q, r\})$ systematically.
1. Write down the empty set $\emptyset$.
2. Write down all the subsets with one element.
3. Write down all the subsets with two elements.
4. Write down the whole set $\{p, q, r\}$.
5. Count: $1 + 3 + 3 + 1 = 8$ subsets.
> Listing by size ensures that you do not leave out any subset or write any of them twice.

<<RACUN
vrednost: 3*2 | 6
vrednost: 4*3 | 12
vrednost: 2^2 | 4
vrednost: 2^3 | 8
vrednost: 1+3+3+1 | 8
vrednost: (5-2)*(3-1) | 6
vrednost: 6*5 | 30
vrednost: 6*4-5*4 | 4
vrednost: 42/6 | 7
vrednost: 5*0 | 0
vrednost: (2-1)*(2-1) | 1
vrednost: 3*4 | 12
resi: 2^n=128 | n | 7
vrednost: 7-3 | 4
vrednost: 2^6 | 64
>>

:::simboli
A, B | sets | | | $A \times B$ is their Cartesian product
a, b | elements (components of a pair) | | | $a \in A$, $b \in B$
c, d | components of the second pair | | |
X | a subset of the set $A$ | X \subseteq A | | an element of the power set $\mathcal{P}(A)$
n | the number of elements of the set $A$ | | | the cardinality of the set $A$
K | the set of places (Example 1) or the hut, a point on the map (Example 3) | | |
R | the forest reserve (Example 3) | R = [2, 5] \times [1, 3] | |
I | the spring, a point on the map (Example 3) | | |
T, L | points in the coordinate system | | | For the Matura, Question 2
S | the set of columns of the map | | | in the explanation (point 2)
V | the set of means of transport (Example 1) or of rows of the map (explanation) | | |
k, v | place and means of transport | | | $k \in K$, $v \in V$
x, y | the coordinates of a point | | | in Example 3 in kilometres
:::
