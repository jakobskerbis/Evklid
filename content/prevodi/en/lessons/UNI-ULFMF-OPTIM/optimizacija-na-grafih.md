---
izvirnik: 35f0aae3d4cb
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Biologists are sampling the same species of flightless beetle in six forests, A to F. They want to know how much the populations differ genetically from the one in forest A. They expected: the longer the distance as the crow flies, the bigger the difference. The table shows the straight-line distance and the genetic difference from forest A (simplified, invented data):

| forest | distance [km] | difference |
|---|---|---|
| B | $3.0$ | $0.021$ |
| C | $4.0$ | $0.012$ |
| D | $6.3$ | $0.045$ |
| E | $6.0$ | $0.050$ |
| F | $8.0$ | $0.061$ |

The nearest forest, B, is not the most similar, and E is closer than D but still more different. A ruler on a map does not explain the data.

A beetle does not walk in a straight line. It passes through dense forest easily, but across a road or a field with difficulty. For the beetle, the landscape is a **network** of passages with different costs. Three questions arise on such a network: which path is the cheapest, which passages connect all the forests at the lowest cost, and how many individuals can pass through at all. The same three questions are asked by the planners of water supply systems, forest roads and computer networks.

## Razlaga

**1. The weighted network.**

**Definition.** A **weighted graph** is a graph $G = (V, E)$ with a function $w\colon E \to \mathbb{R}$ that assigns to every edge $e$ a **weight** $w(e)$: a length, a price or a time. We denote the number of vertices by $n$ and the number of edges by $m$. The **length of a path** is the sum of the weights of its edges. The **distance** $d(s, v)$ is the length of the shortest path from $s$ to $v$; if there is no path, we write $d(s, v) = \infty$.

Our graph has the weights “cost of passage” (larger is harder). The vertices are drawn roughly where the forests are:

:::risba skica
opis: A graph of six forests: A on the left, B top left, C bottom left, D top right, E bottom right, F on the right. Edges: AB 7, AC 3, BC 2, BD 6, CE 9, DE 2, DF 8, EF 3.
območje: -0,7; -0,9 .. 8,7; 5
enota: 31
črta: 0; 2 -> 2; 4,2
napis: 0,73; 3,34 | 7 | sredina
črta: 0; 2 -> 3,5; 0
napis: 1,57; 0,69 | 3 | sredina
črta: 2; 4,2 -> 3,5; 0
napis: 3,09; 2,22 | 2 | sredina
črta: 2; 4,2 -> 6; 4
napis: 4,02; 4,46 | 6 | sredina
črta: 3,5; 0 -> 5,8; 0,6
napis: 4,74; -0,05 | 9 | sredina
črta: 6; 4 -> 5,8; 0,6
napis: 5,54; 2,32 | 2 | sredina
črta: 6; 4 -> 8; 2
napis: 7,25; 3,25 | 8 | sredina
črta: 5,8; 0,6 -> 8; 2
napis: 7,09; 1 | 3 | sredina
točka: 0; 2 | A | levo
točka: 2; 4,2 | B | nad
točka: 3,5; 0 | C | pod
točka: 6; 4 | D | nad
točka: 5,8; 0,6 | E | pod
točka: 8; 2 | F | desno
podnapis: The network of passages between the forests; the numbers are costs
:::

*Hiter preizkus:* what does the path A–C–E cost? ($3 + 9 = 12$.)

**2. Pieces of a shortest path are shortest paths.**

**Proposition.** Let the graph have no cycles of negative length. If a shortest path from $s$ to $v$ goes through $u$, then its part from $s$ to $u$ is a shortest path from $s$ to $u$.

**Proof.** If there were a shorter part from $s$ to $u$, we would insert it in place of the old one and get a shorter walk from $s$ to $v$ (a **walk** may repeat vertices, a path may not). We can remove cycles from a walk; since none of them has negative length, the length does not increase. We get a shorter path, which is a contradiction. $\square$

So there is no need to search for the distances along every path separately: we build them from those already known.

**3. Dijkstra's algorithm.** Every vertex carries a temporary distance $D(v)$: at the start $D(s) = 0$, and $\infty$ elsewhere. We repeat:

1. among the unprocessed vertices we choose the vertex $u$ with the smallest value $D(u)$ and **fix** it;
2. for every unprocessed neighbour $v$ we try going through $u$:
$$D(v) \leftarrow \min\{D(v),\ D(u) + w(uv)\}$$

The second step is called **relaxing an edge** (relaxation); it shares only its name with the linear relaxation. Starting from forest A:

| we fix | $D$ | we update |
|---|---|---|
| A | $0$ | B: $7$, C: $3$ |
| C | $3$ | B: $5$, E: $12$ |
| B | $5$ | D: $11$ |
| D | $11$ | F: $19$ |
| E | $12$ | F: $15$ |
| F | $15$ | – |

The distances to C, B, D, E, F are $3, 5, 11, 12, 15$. Compare them with the genetic difference in the same order: $0.012$; $0.021$; $0.045$; $0.050$; $0.061$. The order matches, and the ratio is about $0.004$ per unit of cost everywhere. The puzzle from the introduction is explained by a model; whether the barriers really are the cause is something the biologists would have to check separately.

*Hiter preizkus:* by which path do we reach F? (Going back through the updates: F from E, E from C, C from A.)

**Theorem.** If all the weights are non-negative, every vertex has its true distance when it is fixed, $D(u) = d(s, u)$.

**Proof.** Induction on the order of fixing; it holds for $s$. Suppose all the previously fixed vertices are correct and we are fixing $u$ with finite $D(u)$. Take any path from $s$ to $u$, and on it the first unfixed vertex $y$, with the fixed vertex $x$ before it. When we fixed $x$, we relaxed the edge $xy$, so $D(y) \le d(s, x) + w(xy)$, which is no more than the length of the path up to $y$. The rest of the path is not negative, so the whole path has length at least $D(y)$. Since we chose $u$ and not $y$, we have $D(y) \ge D(u)$. So no path is shorter than $D(u)$, and the value $D(u)$ is the length of some actual path. $\square$

With a heap (priority queue) the algorithm needs $O((n + m)\log n)$ steps.

**4. Negative weights.** The proof uses non-negativity in the sentence about the rest of the path. Without it the algorithm can fail. With the directed edges $s \to a$ of weight $2$, $s \to b$ of weight $3$ and $b \to a$ of weight $-2$, Dijkstra fixes $a$ with the value $2$, but the true distance is $3 - 2 = 1$. (In an undirected graph a single negative edge is already a negative cycle: we go along it there and back.)

The **Bellman–Ford algorithm** therefore fixes nothing: in every round it relaxes *all* the edges. After $n - 1$ rounds the distances are correct, provided that no cycle of negative length is reachable from $s$, since a shortest path has at most $n - 1$ edges. If anything still decreases in round $n$, such a cycle exists. The cost is $O(nm)$.

:::premisli
What would “shortest path” mean if you could reach a cycle of negative length and continue from it to the destination?
---
With every trip round the cycle the walk would get shorter, so there is no shortest walk: the distance would be $-\infty$. In currency exchange such a cycle would mean that you make money with every round. This is exactly what Task 3 in the “For the exam” section uses.
:::

**5. The minimum spanning tree.** Now we are not travelling but building. A nature conservation institute would like to set up wildlife crossings so that all the forests are connected and the total cost is as low as possible.

**Definition.** A **spanning tree** of a connected graph $G$ is a tree that contains all the vertices and uses only edges from $G$; it has $n - 1$ edges. A **minimum spanning tree** (MST) has the smallest sum of weights of them all.

Why a tree? If the weights are positive and the chosen edges contained a cycle, we could leave out one edge of the cycle. The vertices would stay connected and the cost would fall.

A **cut** $(S, V \setminus S)$ is a division of the vertices into two non-empty parts. An edge **crosses** it if it has one endpoint in each part.

**Theorem (cut property).** Let $A$ be a set of edges contained in some minimum spanning tree, and $(S, V \setminus S)$ a cut that no edge from $A$ crosses. Let $e$ be a lightest edge crossing this cut. Then $A \cup \{e\}$ is also contained in some minimum spanning tree.

**Proof.** Let $T$ be a minimum spanning tree containing $A$. If it contains $e = uv$, we are done. Otherwise the path from $u$ to $v$ in $T$ crosses the cut somewhere, say with the edge $f$. This edge is not in $A$, and $w(e) \le w(f)$. If we remove $f$ from $T$, the tree falls into two parts, with $u$ and $v$ in different ones. The edge $e$ joins them again, so $T' = T - f + e$ is a spanning tree. Its cost is $w(T) - w(f) + w(e) \le w(T)$, so it is a minimum spanning tree and contains $A \cup \{e\}$. $\square$

The theorem gives us two greedy algorithms:

- **Kruskal:** sort the edges by weight; add each one if it does not close a cycle with those already chosen. Most of the work is in the sorting, $O(m \log m)$.
- **Prim:** start at one vertex; each time add the lightest edge leading out of the part built so far.

In Prim's algorithm the cut is simply the part built so far. In Kruskal's algorithm $S$ is the piece that contains one endpoint of the added edge: the algorithm would already have added any lighter edges leading out of this piece.

On the forests, Kruskal takes BC ($2$), DE ($2$), AC ($3$), EF ($3$) and BD ($6$). In total
$$2 + 2 + 3 + 3 + 6 = 16$$
Five edges have been chosen, so the tree is complete. The next in order, AB ($7$), would already close a cycle.

:::premisli
In the minimum spanning tree of the six forests the path from A to F goes through C, B, D and E, and the passages cost, in order, $3$, $2$, $6$, $2$ and $3$. In the whole graph there is a cheaper path A–C–E–F. How much does the path along the tree cost, and why does the tree not contain the cheapest path?
---
It costs $3 + 2 + 6 + 2 + 3 = 16$, while the shortest path costs $15$. The tree minimises the total cost of all the edges, not the distances between two chosen vertices. The edge CE ($9$) shortens the path to E, but it is too expensive for the tree.
:::

**6. Flow.** The third question: how much can we send through the network at once?

**Definition.** A **flow network** is a directed graph with a source $s$, a sink $t$ and **capacities** $c(e) \ge 0$. A **flow** $f$ is a function on the edges for which:
(i) $0 \le f(e) \le c(e)$ for every edge;
(ii) at every vertex except $s$ and $t$ the sum of the inflows equals the sum of the outflows.
The **value of the flow** $|f|$ is the outflow from $s$ minus the inflow into $s$.

A limit at a vertex (for example the capacity of a warehouse) is turned into a limit on an edge: we split the vertex into an entrance and an exit and connect them with an edge of that capacity. Several sources are attached to one common source, several sinks to one common sink.

:::risba skica
opis: A directed network with four vertices. Edges and capacities: s to a 3, s to b 2, a to b 3, a to t 2, b to t 3.
območje: -0,8; -0,9 .. 6,8; 4,9
enota: 40
puščica: 0,23; 2,16 -> 2,77; 3,84
napis: 1,3; 3,3 | 3 | sredina
puščica: 0,23; 1,84 -> 2,77; 0,16
napis: 1,3; 0,7 | 2 | sredina
puščica: 3; 3,72 -> 3; 0,28
napis: 3,36; 2 | 3 | sredina
puščica: 3,23; 3,84 -> 5,77; 2,16
napis: 4,7; 3,3 | 2 | sredina
puščica: 3,23; 0,16 -> 5,77; 1,84
napis: 4,7; 0,7 | 3 | sredina
točka: 0; 2 | s | levo
točka: 3; 4 | a | nad
točka: 3; 0 | b | pod
točka: 6; 2 | t | desno
podnapis: A flow network; the numbers are capacities
:::

Let us start naively and send $3$ units along the path $s \to a \to b \to t$. The edges $s \to a$ and $b \to t$ are now **saturated**. From $s$ we can send another $2$ units to $b$, but they can go no further. Have we reached the maximum flow? No: two units from $a$ could go straight to $t$ and make room at $b$.

Corrections are described by the **residual network**. For every edge $u \to v$ it has:

- a forward edge $u \to v$ with capacity $c(uv) - f(uv)$, if this is positive;
- a backward edge $v \to u$ with capacity $f(uv)$, if this is positive: this is how much flow we can cancel.

A path from $s$ to $t$ in the residual network is an **augmenting path**. Here it is $s \to b \to a \to t$ with the smallest capacity $\min\{2, 3, 2\} = 2$. Along it the flow $a \to b$ falls from $3$ to $1$, and the value grows to $5$. The **Ford–Fulkerson algorithm** repeats this as long as an augmenting path exists.

*Hiter preizkus:* is $5$ the maximum? (Yes: at most $3 + 2 = 5$ can flow out of $s$.)

**7. The minimum cut.** We have just limited the flow with a bottleneck. This holds in general.

**Definition.** An **$s$–$t$ cut** is a set of vertices $S$ that contains $s$ but not $t$. Its **capacity** $c(S)$ is the sum of the capacities of the edges leading out of $S$. Edges leading into $S$ are not counted.

**Lemma.** For every flow $f$ and every cut $S$ we have $|f| \le c(S)$.

**Proof.** We add up flow conservation over the vertices in $S$. The contributions of the edges inside $S$ cancel, so $|f|$ equals the flow out of $S$ minus the flow into $S$. The first is at most $c(S)$, the second at least $0$. $\square$

**Theorem (maximum flow = minimum cut).** For a flow $f$ the following statements are equivalent: (1) $f$ is a maximum flow; (2) there is no augmenting path; (3) there is a cut $S$ with $|f| = c(S)$.

**Proof.** (1)⇒(2): an augmenting path would increase the flow. (2)⇒(3): let $S$ be the set of vertices reachable from $s$ in the residual network; $t$ is not in it. Every edge out of $S$ is saturated, and every edge into $S$ has flow $0$, otherwise yet another vertex would be reachable. So $|f| = c(S)$. (3)⇒(1): by the lemma no flow exceeds $c(S)$. $\square$

If the capacities are integers and we start with the flow $0$, every augmenting path adds an integer, at least $1$. The algorithm therefore ends, and the maximum flow it finds has integer values on the edges.

**8. The link with integer programming.** Maximum flow is a linear program: the variables are $f(e)$ and the constraints are (i) and (ii). With integer capacities it has an integer optimal solution without branch and bound. A shortest path with non-negative weights can also be written as sending one unit from $s$ to $t$ at the lowest cost. So the graph saves us the tree of subproblems.

## Rešeni primeri

### Example 1: a lorry from the forest

A lorry carrying logs drives from the felling site S to the sawmill M through the junctions A, B and C. The driving times in minutes are: S–A $20$, S–B $8$, A–B $9$, A–C $7$, B–C $19$, C–M $10$, A–M $15$. The roads are two-way and the time is the same in both directions. Find the fastest path.

**Podatki:** $5$ vertices, $7$ roads with given times, all positive
**Iščemo:** the shortest time from S to M and the path

:::formula
$$D(v) \leftarrow \min\{D(v),\ D(u) + w(uv)\}$$
each time we fix the unprocessed vertex with the smallest $D$
:::

**Rešitev:**

1. We fix S ($0$): $D(A) = 20$, $D(B) = 8$.
2. We fix B ($8$): to A through B it is $8 + 9 = 17$, which is less than $20$. To C it is $8 + 19 = 27$.
3. We fix A ($17$): to C it is $17 + 7 = 24 < 27$, to M it is $17 + 15 = 32$.
4. We fix C ($24$): to M it would be $24 + 10 = 34$, which is no better than $32$.
5. We fix M ($32$). We read the path backwards from the last updates: M from A, A from B, B from S.
6. Answer: the fastest path is S–B–A–M and takes $32$ minutes. The direct road S–A is slower than the detour through B, since $20 > 17$.

### Example 2: fibre-optic cables

A university is connecting six buildings with a fibre-optic network. The costs of the possible sections in thousands of euros are shown in the picture. (a) Find the cheapest network that connects all the buildings. (b) Section B–D must be in the network, because a water pipe will be laid in the same trench. What is the lowest cost now?

:::risba skica
opis: Six buildings and nine sections with costs in thousands of euros: AB 6, AC 4, BC 5, BD 9, CD 7, CE 8, DE 3, DF 10, EF 6.
območje: -0,7; -0,9 .. 8,1; 4,8
enota: 35
črta: 0; 4 -> 3; 4
napis: 1,5; 4,36 | 6 | sredina
črta: 0; 4 -> 1,5; 1,6
napis: 0,44; 2,61 | 4 | sredina
črta: 3; 4 -> 1,5; 1,6
napis: 1,94; 2,99 | 5 | sredina
črta: 3; 4 -> 5; 2,4
napis: 4,22; 3,48 | 9 | sredina
črta: 1,5; 1,6 -> 5; 2,4
napis: 3,52; 2,43 | 7 | sredina
črta: 1,5; 1,6 -> 3,8; 0
napis: 2,44; 0,5 | 8 | sredina
črta: 5; 2,4 -> 3,8; 0
napis: 4,08; 1,36 | 3 | sredina
črta: 5; 2,4 -> 7,4; 0,8
napis: 6,4; 1,9 | 10 | sredina
črta: 3,8; 0 -> 7,4; 0,8
napis: 5,68; 0,05 | 6 | sredina
točka: 0; 4 | A | nad
točka: 3; 4 | B | nad
točka: 1,5; 1,6 | C | levo
točka: 5; 2,4 | D | nad desno
točka: 3,8; 0 | E | pod
točka: 7,4; 0,8 | F | desno
podnapis: The possible sections and their costs in thousands of euros
:::

**Podatki:** $6$ buildings, $9$ sections: DE $3$, AC $4$, BC $5$, AB $6$, EF $6$, CD $7$, CE $8$, BD $9$, DF $10$
**Iščemo:** the minimum spanning tree and the cheapest spanning tree that contains BD

:::formula
Kruskal: we take the sections in order of increasing cost and skip those that close a cycle; we finish at $n - 1$ sections
:::

**Rešitev:**

1. We take DE ($3$), AC ($4$) and BC ($5$).
2. AB ($6$) would close the cycle A–B–C, so we skip it. We take EF ($6$).
3. CD ($7$) joins the parts $\{A, B, C\}$ and $\{D, E, F\}$. $5 = n - 1$ sections have been chosen, so the tree is complete.
4. The cost is $3 + 4 + 5 + 6 + 7 = 25$ thousand euros.
5. (b) We choose BD in advance and continue Kruskal's procedure from $A = \{BD\}$: DE, AC, BC, EF. CD would now close the cycle B–C–D, so it is ruled out.
6. The cost is $9 + 3 + 4 + 5 + 6 = 27$ thousand euros. We get the same by an exchange: we add BD to the tree from (a) and remove the most expensive other section, CD, from the resulting cycle B–C–D, so $25 + 9 - 7 = 27$.
7. Answer: (a) €$25$ thousand; (b) €$27$ thousand, so the requirement costs €$2$ thousand.

### Example 3: the water supply

The waterworks V supplies the town M through the distribution stations A, B, C and D. The maximum flows of the pipes in litres per second are shown in the picture; the pumps can manage any flow up to these limits, and there are no losses. (a) What is the maximum flow into the town? (b) Prove that a larger one is not possible. (c) We can afford to enlarge a single pipe. Which pipes come into consideration?

:::skica vodovod-prerez/pretok
opis: Interactive sketch of the water supply. Pipes and capacities in litres per second: V to A 8, V to B 7, B to A 2, A to C 6, A to D 5, B to D 6, C to M 7, D to M 8. At the start nothing flows through the pipes. The student chooses the stations on a path from V to M, also against the direction of a pipe that already carries water, and sends water. When there are no more paths, the cut is shown.
:::

In the sketch, first send water along the path V–A–D–M, then keep looking for as long as you can. Watch for the moment when you run out of paths in the direction of the pipes, but the flow is not yet the maximum. Only then read the solution.

**Podatki:** capacities VA $8$, VB $7$, BA $2$, AC $6$, AD $5$, BD $6$, CM $7$, DM $8$ (L/s)
**Iščemo:** the maximum flow, the minimum cut, the pipes whose enlargement helps

:::formula
$$\max_f |f| = \min_S c(S)$$
along an augmenting path we send the smallest residual capacity on it
:::

**Rešitev:**

1. V–A–D–M: $\min\{8, 5, 8\} = 5$. Total $5$; pipe AD is saturated.
2. V–B–D–M: $\min\{7, 6, 3\} = 3$. Total $8$; pipe DM is saturated.
3. V–A–C–M: $\min\{3, 6, 7\} = 3$. Total $11$; pipe VA is saturated.
4. V–B–A–C–M is still possible, but it carries only $2$. The path V–B–D–A–C–M adds more: on the section from D to A we go *backwards* along pipe AD, which means that we redirect part of the water from A to C. The residual capacities are $4, 3, 5, 3, 4$, the smallest is $3$. Total $14$.
5. Final flows: VA $8$, VB $6$, BA $0$, AC $6$, AD $2$, BD $6$, CM $6$, DM $8$. Check at A: $8$ flows in, $6 + 2$ flows out. At D: $2 + 6$ flows in, $8$ flows out.
6. (b) In the residual network we can reach B from V ($1$ left), from there A ($2$ left), and from there D ($3$ left). We can go no further: AC and DM are saturated. The cut $S = \{V, A, B, D\}$ has capacity
$$c(S) = c(AC) + c(DM) = 6 + 8 = 14$$
By the lemma no flow exceeds $14\,\mathrm{L/s}$.
7. (c) An enlargement helps only if the pipe crosses every minimum cut. All the other cuts have capacity at least $15$, so there is only one minimum cut, and the pipes to consider are AC and DM. With either of them we reach at most $15$, since $c(\{V\}) = 8 + 7 = 15$.
8. Answer: (a) $14\,\mathrm{L/s}$; (b) the cut $\{V, A, B, D\}$; (c) AC or DM, and the gain is at most $1\,\mathrm{L/s}$.

### Example 4: your turn

A joinery workshop has four workers and four machines. Worker 1 can work on the saw, worker 2 on the saw and the sander, worker 3 on the sander, and worker 4 on the sander, the CNC machine and in the paint shop. Each works on at most one machine, and there is at most one worker on each machine. How many workers can work at the same time?

**Podatki:** possible pairs: $1$–saw, $2$–saw, $2$–sander, $3$–sander, $4$–sander, $4$–CNC, $4$–paint shop
**Iščemo:** a maximum matching of workers to machines

:::formula
we connect the source $s$ to every worker and every machine to the sink $t$, and direct the pairs from worker to machine; all the capacities are $1$
:::

**Rešitev:**

1. An integer flow of value $k$ corresponds to a matching of $k$ workers: at most $1$ unit flows through each worker and each machine.
2. We send $1$ → saw, $2$ → sander, $4$ → CNC. The flow is $3$.
3. Worker $3$ can use only the sander, which is occupied. In the residual network we go $s \to 3 \to$ sander $\to 2 \to$ saw $\to 1$ and get stuck.
4. Finish it yourself: write down the set $S$ of reachable vertices and the capacity of the cut.

:::premisli
Worker 1 can work on the saw, 2 on the saw and the sander, 3 on the sander, and 4 on the sander, the CNC machine and in the paint shop. Which cut in the network of workers and machines proves that all four cannot work at the same time, and what does it say about the workshop?
---
$S = \{s, 1, 2, 3, \text{saw}, \text{sander}\}$. The edges leading out of $S$ are $s \to 4$, saw $\to t$ and sander $\to t$, so the capacity is $3$ and the flow $3$ is the maximum. In practical terms: workers $1$, $2$ and $3$ together can use only two machines, so one of them is left without work. It helps to train one of them for the CNC machine or the paint shop.
:::

## Pogoste napake

- **Dijkstra with negative weights.** “I'll add a large enough constant to all the weights and use Dijkstra.” This changes the problem: a path with three edges gets three times the surcharge, a path with one edge gets it once. Use the Bellman–Ford algorithm.
- **Confusing the tree with shortest paths.** A minimum spanning tree has the lowest total cost, but the paths in it are not necessarily the shortest. For the forests, the path A–F in the tree has length $16$, the shortest one $15$.
- **“There are no more augmenting paths forwards, so the flow is the maximum.”** The backward edges have been forgotten. The flow $3$ in the small network seemed final, but the residual path through $b \to a$ raised it to $5$.
- **Counting edges in both directions in the capacity of a cut.** You count only those leading out of $S$. In Example 3 pipe BA lies inside $S$ and does not count; for $S = \{V, A\}$ it leads into $S$ and does not count either.
- **Every saturated pipe is a bottleneck.** In Example 3 VA and BD are saturated too, but enlarging them does not help, because they do not cross the minimum cut.

## Povzetek

- **Dijkstra** fixes the vertex with the smallest temporary distance and relaxes its edges; the condition is non-negative weights:

$$D(v) \leftarrow \min\{D(v),\ D(u) + w(uv)\}$$

- **Bellman–Ford** allows negative weights; a decrease in round $n$ reveals a reachable negative cycle.
- A **minimum spanning tree** connects all the vertices with $n - 1$ edges and the smallest total weight.
- **Kruskal** takes edges by weight without cycles, **Prim** grows a single tree; both are justified by the cut property.
- **Ford–Fulkerson** increases the flow along paths in the residual network, backwards too.
- **The maximum flow equals the minimum cut:**

$$\max_f |f| = \min_S c(S)$$

- With integer capacities there is a maximum flow with integer values.

## Za izpit

You must be able to state:

- the definitions of distance, minimum spanning tree, flow, cut and residual network;
- Dijkstra's algorithm with its condition and proof of correctness, and an example where it fails with a negative weight;
- the cut property with its proof, and an explanation of why Kruskal and Prim follow from it;
- the lemma $|f| \le c(S)$ and the max-flow min-cut theorem with its proof;
- why a flow with integer capacities has an integer optimal solution.

### Task 1

Wood chips are transported from forests $G_1$ and $G_2$ through warehouses $S_1$ and $S_2$ to heating plants $T_1$ and $T_2$. Each week $60\,\mathrm{t}$ is available in $G_1$ and $50\,\mathrm{t}$ in $G_2$; each heating plant uses at most $50\,\mathrm{t}$. The transport capacities in tonnes per week are:

| from | to $S_1$ | to $S_2$ |
|---|---|---|
| $G_1$ | $40$ | $30$ |
| $G_2$ | $20$ | $40$ |

| from | to $T_1$ | to $T_2$ |
|---|---|---|
| $S_1$ | $30$ | $25$ |
| $S_2$ | $20$ | $35$ |

Warehouse $S_1$ can handle $45\,\mathrm{t}$ per week and $S_2$ can handle $50\,\mathrm{t}$. (a) Write the problem as a maximum flow problem. (b) Find the largest weekly supply and prove that it is the largest. (c) $S_1$ is expanded to $55\,\mathrm{t}$. By how much does the supply increase, and why not by $10\,\mathrm{t}$?

**Rešitev:**

1. (a) We add a source $s$ with edges to $G_1$ ($60$) and $G_2$ ($50$), and a sink $t$ with edges from $T_1$ and $T_2$ ($50$ each). We turn the vertex limit into an edge limit: we split $S_1$ into an entrance $S_1'$ and an exit $S_1''$ with an edge of capacity $45$, and likewise $S_2$ with capacity $50$.
2. (b) A feasible flow: $G_1S_1 = 40$, $G_1S_2 = 20$, $G_2S_1 = 5$, $G_2S_2 = 30$; $S_1T_1 = 30$, $S_1T_2 = 15$, $S_2T_1 = 20$, $S_2T_2 = 30$.
3. Check: $40 + 5 = 30 + 15 = 45$ goes through $S_1$, and $20 + 30 = 20 + 30 = 50$ goes through $S_2$. The heating plants receive $30 + 20 = 50$ and $15 + 30 = 45$, the forests supply $60$ and $35$. All the limits are respected, and the value is $95$.
4. The cut $S = \{s, G_1, G_2, S_1', S_2'\}$: only the two edges through the warehouses lead out of it, $c(S) = 45 + 50 = 95$. By the lemma $95\,\mathrm{t}$ is the maximum.
5. (c) With the new capacity this cut has capacity $105$, but the cut in front of the sink has only $50 + 50 = 100$. The supply therefore does not exceed $100$.
6. We reach the value $100$ with $G_1S_1 = 40$, $G_1S_2 = 20$, $G_2S_1 = 10$, $G_2S_2 = 30$ and $S_1T_1 = 30$, $S_1T_2 = 20$, $S_2T_1 = 20$, $S_2T_2 = 30$.
7. Answer: the supply grows by $5\,\mathrm{t}$ per week. The bottleneck moves from the warehouses to the consumption of the heating plants; an expansion to just $50\,\mathrm{t}$ would give the same.

### Task 2

State precisely and prove the cut property of a minimum spanning tree. Then, for a connected graph with real weights, justify whether each statement is true:
(a) If we add the same constant to all the weights, a minimum spanning tree stays a minimum spanning tree.
(b) If we add the same positive constant to all the weights, a shortest path stays a shortest path.
(c) An edge with the smallest weight in the graph is in some minimum spanning tree.

**Rešitev:**

1. Theorem: if $A$ is contained in some minimum spanning tree, no edge from $A$ crosses the cut $(S, V \setminus S)$, and $e$ is a lightest edge across the cut, then $A \cup \{e\}$ is contained in some minimum spanning tree.
2. Proof: suppose $T \supseteq A$ does not contain $e = uv$. The path between $u$ and $v$ in $T$ crosses the cut with an edge $f \notin A$, $w(f) \ge w(e)$. The tree $T - f + e$ is spanning, contains $A \cup \{e\}$ and is no more expensive than $T$.
3. (a) True. Every spanning tree has $n - 1$ edges, so all the costs change by the same value $(n - 1)k$, and the order of the costs stays the same.
4. (b) False. Let $s$ and $t$ be connected by a path of three edges of weight $1$ and by a direct edge of weight $4$. The first is the shortest, $3 < 4$. When we add $1$ everywhere, the first has length $6$ and the second $5$.
5. (c) True. Let $e = uv$ be a lightest edge. We take $A = \emptyset$ and $S = \{u\}$. The cut is crossed by $e$, which is the lightest of all the edges, so also of those across the cut. By the theorem it is in some minimum spanning tree.

### Task 3

A trader sees these exchange rates (for $1$ unit of the first currency you get this much of the second): EUR → USD $1.10$; USD → CHF $0.90$; CHF → EUR $1.03$; EUR → CHF $0.97$. (a) Show how to turn the question of whether a sequence of exchanges can earn money without risk into the search for a cycle of negative length. (b) Use the Bellman–Ford algorithm to find out whether such a cycle exists. (c) At every exchange a commission is paid, a fraction $p$ of the amount. At which $p$ does the profit disappear?

**Rešitev:**

1. (a) A cycle of exchanges with rates $r_1, \ldots, r_k$ makes a profit exactly when $r_1r_2 \cdots r_k > 1$. Taking logarithms we get $\sum \ln r_i > 0$. Let the weight of an edge be $w = -\ln r$; a profitable cycle is then a cycle with a negative sum.
2. (b) Weights: EUR → USD $-0.0953$; USD → CHF $0.1054$; CHF → EUR $-0.0296$; EUR → CHF $0.0305$.
3. We start at EUR with $D = 0$ and relax the edges in the order given in the task. First round: $D(\text{USD}) = -0.0953$, then
$$D(\text{CHF}) = -0.0953 + 0.1054 = 0.0101$$
$$D(\text{EUR}) = 0.0101 - 0.0296 = -0.0195$$
The direct exchange EUR → CHF gives $-0.0195 + 0.0305 = 0.0110$, which is no better.
4. The distance to the start is negative: the walk from EUR back to EUR has negative length. The values therefore decrease in every round, including the third ($n = 3$), which confirms a negative cycle.
5. The cycle is EUR → USD → CHF → EUR with the product $1.10 \cdot 0.90 \cdot 1.03 = 1.0197$. Each round brings in $1.97\,\%$.
6. (c) After three commissions the factor is $1.0197(1 - p)^3$. The limit is at $(1 - p)^3 = \frac{1}{1.0197}$, so $p \approx 0.0065$.
7. Answer: the opportunity exists, but a commission of about $0.65\,\%$ per exchange already wipes it out.

## Drugače: Na sliki

The same forests, two trees. The first is the minimum spanning tree: total cost $16$.

:::risba skica
opis: The graph of the forests, with the edges of the minimum spanning tree drawn thick: AC, BC, BD, DE and EF, 16 in total. The others are dashed.
območje: -0,7; -0,9 .. 8,7; 5
enota: 31
črta: 0; 2 -> 2; 4,2 | siva črtkano
napis: 0,73; 3,34 | 7 | sredina
črta: 0; 2 -> 3,5; 0 | debelo
napis: 1,57; 0,69 | 3 | sredina
črta: 2; 4,2 -> 3,5; 0 | debelo
napis: 3,09; 2,22 | 2 | sredina
črta: 2; 4,2 -> 6; 4 | debelo
napis: 4,02; 4,46 | 6 | sredina
črta: 3,5; 0 -> 5,8; 0,6 | siva črtkano
napis: 4,74; -0,05 | 9 | sredina
črta: 6; 4 -> 5,8; 0,6 | debelo
napis: 5,54; 2,32 | 2 | sredina
črta: 6; 4 -> 8; 2 | siva črtkano
napis: 7,25; 3,25 | 8 | sredina
črta: 5,8; 0,6 -> 8; 2 | debelo
napis: 7,09; 1 | 3 | sredina
točka: 0; 2 | A | levo
točka: 2; 4,2 | B | nad
točka: 3,5; 0 | C | pod
točka: 6; 4 | D | nad
točka: 5,8; 0,6 | E | pod
točka: 8; 2 | F | desno
podnapis: The minimum spanning tree (solid lines)
:::

The second is made up of the shortest paths from A, as found by Dijkstra. The total cost is $3 + 2 + 6 + 9 + 3 = 23$, but in return every forest is connected to A as cheaply as possible.

:::risba skica
opis: The graph of the forests, with the shortest paths from A drawn thick: edges AC, BC, BD, CE and EF, 23 in total. The others are dashed.
območje: -0,7; -0,9 .. 8,7; 5
enota: 31
črta: 0; 2 -> 2; 4,2 | siva črtkano
napis: 0,73; 3,34 | 7 | sredina
črta: 0; 2 -> 3,5; 0 | debelo
napis: 1,57; 0,69 | 3 | sredina
črta: 2; 4,2 -> 3,5; 0 | debelo
napis: 3,09; 2,22 | 2 | sredina
črta: 2; 4,2 -> 6; 4 | debelo
napis: 4,02; 4,46 | 6 | sredina
črta: 3,5; 0 -> 5,8; 0,6 | debelo
napis: 4,74; -0,05 | 9 | sredina
črta: 6; 4 -> 5,8; 0,6 | siva črtkano
napis: 5,54; 2,32 | 2 | sredina
črta: 6; 4 -> 8; 2 | siva črtkano
napis: 7,25; 3,25 | 8 | sredina
črta: 5,8; 0,6 -> 8; 2 | debelo
napis: 7,09; 1 | 3 | sredina
točka: 0; 2 | A | levo
točka: 2; 4,2 | B | nad
točka: 3,5; 0 | C | pod
točka: 6; 4 | D | nad
točka: 5,8; 0,6 | E | pod
točka: 8; 2 | F | desno
podnapis: The tree of shortest paths from A (solid lines)
:::

They differ in one edge: DE or CE. A builder chooses the first picture, a beetle going from A to F the second.

Imagine the flow as water in pipes. Draw a line across the landscape that separates the source from the town. All the water has to cross it, so no more can flow than the pipes crossing the line allow. The theorem says that at the narrowest such line the water and the limit match exactly.

## Drugače: Uporaba v stroki

- **Nature conservation.** Ecologists use a land-use map to calculate the cheapest paths between habitat patches and propose ecoducts there (green bridges that take animals across a road). The minimum cut shows the smallest set of passages whose loss would separate two patches.
- **Forestry.** Where to run forest roads so that the felling sites are connected with little construction is related to a spanning tree. If we may add new junctions, we get the harder Steiner problem.
- **Water management.** We use cuts to estimate how much water the network can carry when a pipe fails. A detailed calculation also takes into account the pressures and the resistance of the pipes, so the flow model is only an upper estimate.
- **Computer science.** The routing protocol OSPF runs Dijkstra's algorithm in every router, while the older RIP is based on the Bellman–Ford idea.
- **Finance.** The search for arbitrage (profit without risk) between currencies is the search for a negative cycle from Task 3.

## Drugače: Bolj natančno

**When Ford–Fulkerson fails.** With irrational capacities and an unlucky choice of paths it may never end. Even with integer ones it can be slow: if in the small network the middle edge has width $1$ and the others $1000$, the paths can run alternately forwards and backwards across the middle and each adds only $1$, for a total of $2000$ steps. The **Edmonds–Karp algorithm** always chooses the augmenting path with the fewest edges. Then $O(nm)$ augmentations are enough, $O(nm^2)$ in total, regardless of the capacities.

**Duality.** The max-flow min-cut theorem is strong duality of linear programming. The dual of maximum flow assigns to every vertex a number $\pi_v$ with $\pi_s = 1$ and $\pi_t = 0$, and to every edge a price $y_{uv} \ge \pi_u - \pi_v$, $y_{uv} \ge 0$. We minimise
$$\sum_{uv} c(uv)\,y_{uv}$$
The constraint matrix is totally unimodular, so there is an optimum with the values $0$ and $1$: the vertices with $\pi_v = 1$ form a minimum cut.

**Uniqueness of the tree.** If all the weights are different, there is only one minimum spanning tree. Let $T_1 \ne T_2$ be minimum spanning trees and $e$ the lightest edge that is in only one of them, say in $T_1$. We add it to $T_2$; on the resulting cycle there is an edge $f$ that is not in $T_1$. So $w(f) > w(e)$, and the exchange makes $T_2$ cheaper, which is a contradiction.

**Where the easy problems end.** Shortest path, spanning tree and flow have fast algorithms. The travelling salesman problem (the shortest tour through all the vertices), the longest path and the Steiner tree are NP-hard; there we go back to branch and bound.

## Preveri se

? The picture shows a flow network with the capacities next to the edges. What is the maximum flow from $s$ to $t$?
:::risba skica
opis: A directed network with four vertices. Edges and capacities: s to a 7, s to b 3, a to b 2, a to t 4, b to t 8.
območje: -0,8; -0,9 .. 6,8; 4,9
enota: 40
puščica: 0,23; 2,16 -> 2,77; 3,84
napis: 1,3; 3,3 | 7 | sredina
puščica: 0,23; 1,84 -> 2,77; 0,16
napis: 1,3; 0,7 | 3 | sredina
puščica: 3; 3,72 -> 3; 0,28
napis: 3,36; 2 | 2 | sredina
puščica: 3,23; 3,84 -> 5,77; 2,16
napis: 4,7; 3,3 | 4 | sredina
puščica: 3,23; 0,16 -> 5,77; 1,84
napis: 4,7; 0,7 | 8 | sredina
točka: 0; 2 | s | levo
točka: 3; 4 | a | nad
točka: 3; 0 | b | pod
točka: 6; 2 | t | desno
podnapis: The numbers are capacities
:::
= 9
~ 10 | This is the capacity of the edges out of s. The edge s → a can bring in 7 units, but only 2 + 4 = 6 can go on from a.
~ 12 | This is the capacity of the edges into t; at most 3 + 2 = 5 units can reach b.
~ 7 | You considered only s → a → t and s → b → t; another 2 units can go along a → b.
> The cut $\{s, a\}$ has capacity $3 + 2 + 4 = 9$. We reach it with flows $6$ and $3$ out of $s$, $2$ along $a \to b$, and $4$ and $5$ into $t$.

? A network of sensors in a forest has $m = 30\,000$ possible edges. Kruskal's algorithm sorts them first, which takes approximately $m \log_2 m$ comparisons. Estimate this number in thousands.
= 446 | 6
~ 134 | You used the logarithm to base ten instead of base two.
~ 309 | You used the natural logarithm instead of base two.
~ 900 000 | This is $m^2$ in thousands; merge sort does not compare every pair.
> $\log_2 30\,000 \approx 14.87$, so there are approximately $30\,000 \cdot 14.87 \approx 446\,000$ comparisons.

? Why can Dijkstra's algorithm return a wrong distance when there are negative weights?
- Because we cannot look for a minimum among negative numbers.
~ A minimum exists among negative numbers too; the problem is the conclusion that a fixed distance is final.
+ Because it fixes a vertex even though a path not yet processed, and longer for now, would later reach it more cheaply.
- Because a graph with a negative weight always has a negative cycle.
~ Not true: the directed graph with weights 2, 3 and −2 from the explanation has no cycle at all, and Dijkstra still fails.
- Because it processes only the edges of the minimum spanning tree.
~ Dijkstra relaxes all the edges of the fixed vertices; it has nothing to do with a spanning tree.
> With non-negative weights a path does not get shorter when it is continued. A negative weight breaks this.

? A graph is a triangle whose edges have weights $5$, $8$ and $w$. What is the largest integer $w$ for which the edge of weight $w$ is certain to be in every minimum spanning tree?
= 7
~ 8 | When $w = 8$, there are two equally expensive trees, and one of them does not contain this edge.
~ 4 | The edge does not have to be the lightest: a tree of a triangle has two edges, and only the heaviest is left out.
~ 12 | You compared with the sum of the other two; that is the condition for a shortest path, not for a tree.
> The heaviest edge drops out of the cycle. The edge of weight $w$ is certain to be in the tree if it is strictly lighter than $8$.

? A pest appears in a forest area and spreads along the roads with timber transport. The quarantine closes as few roads as possible so that no path leads from the outbreak to the national park. Which problem are we solving?
- The shortest path from the outbreak to the park.
~ Closing the shortest path is not enough if there are others.
- The minimum spanning tree of the road network.
~ A tree finds a cheap way to connect all the places; here we want to break the connection.
+ The minimum cut between the outbreak and the park, where every road has capacity $1$.
- The maximum flow with capacities equal to the lengths of the roads.
~ The cut would then measure the total length of the closed roads, not their number.
> With unit capacities, the capacity of a cut is the number of closed roads. We write a two-way road as two opposite edges, of which one counts in the cut.

:::simboli
G | graph | G = (V, E) | | in Task 1 $G_1$, $G_2$ are the forests
V | set of vertices | | | in Example 3 also the label of the waterworks
E | set of edges | | |
n | number of vertices | | |
m | number of edges | | |
w | weight of an edge | | | cost, length or time
d | distance $d(s, v)$ | | | length of the shortest path
D | temporary distance of a vertex | | | in the graphs also the name of a vertex
s, t | source and sink | | |
u, v | vertices | | |
S | set of vertices on the source side | | | determines a cut
T | spanning tree | | |
c | capacity of an edge or a cut | | | in Example 3 in L/s
f | flow | | | $|f|$ is its value
e | edge | | |
A | set of edges already chosen | | | in the examples also the name of a vertex
C, M | station C and town M | | | Example 3
y_{uv} | dual variable of an edge | | | at the optimum $1$ on the minimum cut
\pi_v | dual variable of a vertex | | | $1$ on the source side, $0$ on the sink side
p | commission on an exchange | | – | a fraction of the amount
r | exchange rate | | – |
:::

<<RACUN
enako: 3+9 | 12
enako: 3+2+6 | 11
enako: 3+9+3 | 15
enako: 3+2+6+2+3 | 16
enako: 3+2+6+9+3 | 23
vrednost: 0.012/3 | 0.004
vrednost: 0.061/15 | 0.0041
enako: 8+9 | 17
enako: 17+7 | 24
enako: 17+15 | 32
enako: 24+10 | 34
enako: 3+4+5+6+7 | 25
enako: 9+3+4+5+6 | 27
enako: 5+3+3+3 | 14
enako: 6+8 | 14
enako: 30+15+20+30 | 95
enako: 30+20+20+30 | 100
vrednost: -ln(1.10) | -0.0953
vrednost: -ln(0.90) | 0.1054
vrednost: -ln(1.03) | -0.0296
vrednost: -ln(0.97) | 0.0305
vrednost: 1.10*0.90*1.03 | 1.0197
vrednost: -ln(1.0197) | -0.0195
vrednost: 1-(1/1.0197)^(1/3) | 0.0065
enako: 3+2+4 | 9
vrednost: 30000*ln(30000)/ln(2)/1000 | 446.18
>>
