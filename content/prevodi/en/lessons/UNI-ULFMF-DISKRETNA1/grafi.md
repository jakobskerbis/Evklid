---
izvirnik: 5ce7ebfbe026
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A hospital buys a robot that disinfects the corridors at night. Your classmate Maja says: “If all the rooms are connected by corridors, the robot can travel along every corridor exactly once and return to the charging station. It just has to find the right order.” It sounds reasonable, but it is not true. After the explanation you will be able to say within seconds, with no trial and error, for which floor plans it holds.

Here a floor plan is just a list of rooms and the corridors between them, that is, a **graph**. The same description covers drugs that must not be mixed, contacts between patients or bonds in a molecule. The questions are similar: is there a circuit, how many time slots do we need, is the structure free of cycles.

## Razlaga

**1. Graph and degree.**

**Definition.** A (simple) **graph** $G = (V, E)$ consists of a finite non-empty set of **vertices** $V$ and a set of **edges** $E$, where each edge is an unordered pair $\{u, v\}$ of two distinct vertices. We write $uv$; $u$ and $v$ are **adjacent**. The **degree** $\deg(v)$ is the number of edges that have an endpoint at $v$. The largest degree in the graph is denoted by $\Delta$.

Common examples are the **complete graph** $K_n$ ($n$ vertices, each joined to every other, $\binom{n}{2}$ edges), the **cycle** $C_n$ ($n \ge 3$ vertices in a ring) and the **complete bipartite graph** $K_{p,q}$ (each of the $p$ vertices on one side is joined to each of the $q$ vertices on the other).

**Theorem (handshaking lemma).** For every graph with $m$ edges
$$\sum_{v \in V} \deg(v) = 2m.$$

**Proof.** Each edge $uv$ contributes $1$ each to the degrees of $u$ and $v$, so exactly $2$ to the sum. $\square$

Corollary: the number of vertices of odd degree is always even, because the sum of the degrees is even.

**2. Walks, paths, cycles.** A **walk** is a sequence of vertices $v_0, v_1, \ldots, v_k$ in which every consecutive pair is joined by an edge. It is **closed** if $v_k = v_0$. A **path** is a walk with no repeated vertices, and a **cycle** is a closed walk of length at least $3$ that has no repeated vertices apart from $v_0 = v_k$. A graph is **connected** if there is a path between any two vertices.

The floor plan from the introduction:

:::risba skica
opis: A graph with five vertices. A is at the top left, B at the top right, C in the middle on the left, D in the middle on the right, E at the bottom in the centre. There are seven edges: A–B, A–C, B–C, B–D, C–D, C–E and D–E.
območje: -1; -0,8 .. 5; 4,8
enota: 40
črta: 0; 4 -> 4; 4
črta: 0; 4 -> 0; 2
črta: 4; 4 -> 0; 2
črta: 4; 4 -> 4; 2
črta: 0; 2 -> 4; 2
črta: 0; 2 -> 2; 0
črta: 4; 2 -> 2; 0
točka: 0; 4 | A | levo
točka: 4; 4 | B | desno
točka: 0; 2 | C | levo
točka: 4; 2 | D | desno
točka: 2; 0 | E | pod
:::

The degrees are $\deg(A) = 2$, $\deg(B) = 3$, $\deg(C) = 4$, $\deg(D) = 3$, $\deg(E) = 2$; their sum is $14$ and there are $7$ edges.

**3. Eulerian graphs: observe first.** An **Eulerian trail** uses every edge exactly once; if it is closed, it is an **Eulerian circuit**, and the graph is **Eulerian**. Try a few graphs with a pencil, without lifting it from the paper:

- the triangle $C_3$ (all degrees $2$): a circuit works;
- the “little house” (a square with two diagonals and a roof; degrees $2, 3, 3, 4, 4$): a trail works, but only if you start at a vertex of degree $3$, and it ends at the other such vertex; there is no circuit;
- $K_4$ (all degrees $3$): not even a trail works.

The pattern: what decides is the number of vertices of odd degree.

**Theorem (Euler).** Let $G$ be a connected graph with at least one edge. Then:
(a) $G$ has an Eulerian circuit if and only if all the degrees are even;
(b) $G$ has an Eulerian trail that is not closed if and only if it has exactly two vertices of odd degree; the trail starts at one of them and ends at the other.

**Proof of (a).** *Necessity.* When the circuit passes through a vertex, it uses one edge to arrive and one to leave; the start and the end of the circuit at $v_0$ also combine into such a pair. The edges at each vertex are therefore divided into pairs, so the degree is even.

*Sufficiency* (induction on $m$). Start at any $v$ and walk along edges that have not been used yet. When we arrive at a vertex $u \ne v$, we have used an odd number of edges there, but the degree is even, so we can continue. We can get stuck only at $v$: we obtain a closed walk $W$ with no repeated edges. If $W$ uses all the edges, we are done. Otherwise we remove the edges of $W$; all degrees remain even. Since $G$ is connected, some component of the remainder that has edges shares a vertex $u$ with $W$. By the induction hypothesis this component has an Eulerian circuit, which we insert into $W$ at $u$. We deal with all the components in this way. $\square$

For (b) we add a new edge between the two odd vertices (if it already exists, we add a new vertex joined to both), apply (a) and then remove the added edge again. Conversely: a non-closed Eulerian trail from $u$ to $w$ becomes a circuit when the edge $wu$ is added, so by (a) all the degrees are even; without the added edge, exactly $u$ and $w$ are odd.

:::premisli
Does the floor plan from the introduction have an Eulerian circuit? And is there any floor plan in which exactly one vertex has odd degree?
---
There is no circuit, because $B$ and $D$ have odd degree $3$. There is, however, an Eulerian trail from $B$ to $D$. Exactly one odd vertex is impossible: by the handshaking lemma the number of odd vertices is always even. So Maja's claim is wrong; being connected is not enough.
:::

**4. Hamiltonian graphs.** A **Hamiltonian cycle** passes through every *vertex* exactly once; a graph with such a cycle is **Hamiltonian**. The floor plan is Hamiltonian: $A, B, D, E, C, A$. Although the two notions are similar, there is no simple condition for Hamiltonian graphs like the even degrees. Finding a Hamiltonian cycle is an algorithmically hard problem, whereas an Eulerian circuit is found quickly. We use sufficient conditions and necessary conditions.

**Theorem (Dirac).** If a graph has $n \ge 3$ vertices and $\deg(v) \ge \frac{n}{2}$ for every vertex $v$, then it is Hamiltonian.

**Theorem (necessary condition).** If $G$ is Hamiltonian and we remove $k \ge 1$ vertices from it, the remainder has at most $k$ components.

**Proof.** When $k$ vertices are removed, the Hamiltonian cycle breaks up into at most $k$ arcs, each arc is connected, and every remaining vertex lies on one of the arcs. $\square$

Corollary: $K_{p,q}$ with $p < q$ is not Hamiltonian. We remove the $p$ vertices of the smaller side and $q > p$ isolated vertices remain. Indeed, a cycle in a bipartite graph alternates between the sides, so it requires $p = q$.

**5. Trees.** Write the carbon chain of propane, butane and isobutane as a graph in which the vertices are only the carbon atoms: $3$ vertices and $2$ edges, $4$ and $3$, $4$ and $3$. None of them contains a cycle, all are connected, and there is always one edge fewer than there are vertices.

**Definition.** A **tree** is a connected graph without cycles. A **leaf** is a vertex of degree $1$.

**Theorem.** For a graph $G$ with $n$ vertices the following statements are equivalent:
(i) $G$ is a tree;
(ii) there is exactly one path between any two vertices;
(iii) $G$ is connected and has $n - 1$ edges;
(iv) $G$ has no cycles and has $n - 1$ edges.

**Lemma.** Every tree with $n \ge 2$ vertices has at least two leaves.

**Proof.** Take a longest path $P = v_0 v_1 \ldots v_k$; since the tree is connected and has at least one edge, $k \ge 1$. If $v_0$ had another neighbour $w \ne v_1$, then $w$ would be either outside $P$ (and the path $w v_0 \ldots v_k$ would be longer) or on $P$ (and a cycle would arise). Both are impossible, so $\deg(v_0) = 1$; the same holds for $v_k$. $\square$

**Proof that a tree has $n - 1$ edges** (induction on $n$). For $n = 1$ there are $0$ edges. For $n \ge 2$ we remove a leaf and its edge; what remains is a connected graph without cycles, that is, a tree with $n - 1$ vertices, which by induction has $n - 2$ edges. The original tree has $n - 1$ of them. $\square$

**6. Colouring.** Some pairs of drugs must not be infused in the same time slot. In the **conflict graph** we assign a time slot to each drug so that neighbours get different ones.

**Definition.** A **colouring** of a graph with $k$ colours is a map $c\colon V \to \{1, \ldots, k\}$ such that $c(u) \ne c(v)$ holds for every edge $uv$. The **chromatic number** $\chi(G)$ is the smallest such $k$.

Quick values: $\chi(K_n) = n$; $\chi(C_n) = 2$ for even $n$ and $3$ for odd $n$. A graph is **bipartite** if $\chi(G) \le 2$.

**Theorem.** A graph is bipartite if and only if it has no cycle of odd length.

The direction “bipartite ⇒ no odd cycles” is short: the two colours alternate along the cycle, so after an odd number of steps they cannot match the starting one.

**Theorem (greedy colouring).** For every graph $\chi(G) \le \Delta + 1$.

**Proof.** We visit the vertices in any order and give each one the smallest colour not used by any neighbour that is already coloured. There are at most $\Delta$ neighbours, so at least one of the colours $1, \ldots, \Delta + 1$ is free. $\square$

A lower bound comes from a subgraph that requires many colours: $K_r$ requires $r$ colours, an odd cycle $3$.

:::premisli
A graph contains a triangle and has $\Delta = 5$. What can you say for certain about $\chi(G)$ from this?
---
We have $3 \le \chi(G) \le 6$. The triangle requires $3$ colours, and greedy colouring needs no more than $\Delta + 1 = 6$. You get the exact value only with an actual colouring and a proof that fewer colours are not enough.
:::

## Rešeni primeri

### Example 1: drug interactions

A patient takes $7$ drugs. The pharmacist draws a graph in which an edge means a known interaction between two drugs. The degrees are $4, 3, 3, 2, 2, 1, 1$. (a) How many interactions are there? (b) Is it possible that, with $5$ drugs, each one would interact with exactly $3$ others?

**Podatki:** $n = 7$, degrees $4, 3, 3, 2, 2, 1, 1$; (b) $n = 5$, all degrees $3$
**Iščemo:** the number of edges $m$; the existence of the graph in (b)

:::formula
handshaking lemma: $\sum_{v} \deg(v) = 2m$
:::

**Rešitev:**

1. Sum of the degrees: $4 + 3 + 3 + 2 + 2 + 1 + 1 = 16$.
2. The lemma gives $m = 16 : 2 = 8$.
3. (b) The sum of the degrees would be $5 \cdot 3 = 15$, which is odd, but the lemma requires an even sum.
4. Answer: there are $8$ interactions (out of at most $\binom{7}{2} = 21$ possible); in (b) there is no such graph.

### Example 2: the hospital robot

A floor plan with rooms $A, \ldots, E$ and corridors $AB$, $AC$, $BC$, $BD$, $CD$, $CE$, $DE$ (the picture in the explanation). The charging station is at $A$. (a) Can the robot travel along every corridor exactly once and return to $A$? (b) If not, what is the smallest number of corridors it must travel to disinfect them all and return? Write down such a circuit.

**Podatki:** $7$ corridors; degrees $A{:}\,2$, $B{:}\,3$, $C{:}\,4$, $D{:}\,3$, $E{:}\,2$; start and end at $A$
**Iščemo:** the existence of an Eulerian circuit; the shortest circuit that uses all the corridors

:::formula
Euler: circuit $\iff$ all degrees even; trail from $u$ to $w$ $\iff$ only $u$ and $w$ are odd
:::

**Rešitev:**

1. $B$ and $D$ are odd, so there is no Eulerian circuit (a).
2. There is, however, an Eulerian trail from $B$ to $D$, e.g. $B, A, C, B, D, C, E, D$, which uses all $7$ corridors.
3. For a circuit from $A$ the robot has to repeat some corridors. A repeated corridor acts as an extra edge; the added edges must make $B$ and $D$ even without spoiling the other degrees. The cheapest way is to repeat the shortest path between $B$ and $D$, which is the corridor $BD$ (length $1$).
4. With $BD$ doubled, the degrees are $2, 4, 4, 4, 2$, all even, and the graph is connected, so a circuit exists: $A, B, D, B, C, D, E, C, A$.
5. Answer: (a) no; (b) the robot travels at least $7 + 1 = 8$ corridors, e.g. along the circuit above.

### Example 3: infusion time slots

A ward has $7$ drugs $Z_1, \ldots, Z_7$. Two drugs must not be infused in the same time slot if they form one of the pairs $Z_1Z_2$, $Z_2Z_3$, $Z_3Z_4$, $Z_4Z_5$, $Z_5Z_1$, $Z_6$ with each of $Z_1, \ldots, Z_5$, and also $Z_7Z_6$ and $Z_7Z_3$. Find the smallest number of time slots and prove it.

**Podatki:** $7$ vertices, $12$ edges: the cycle $Z_1 \ldots Z_5$, $Z_6$ adjacent to all five, $Z_7$ adjacent to $Z_6$ and $Z_3$
**Iščemo:** $\chi(G)$ with a proof of the lower and the upper bound

:::formula
$\chi(C_5) = 3$; a vertex adjacent to all the vertices of a subgraph $H$ requires one more colour: $\chi \ge \chi(H) + 1$
:::

**Rešitev:**

1. *Lower bound.* $Z_1, \ldots, Z_5$ form a cycle of length $5$, which is odd, so it requires at least $3$ colours.
2. $Z_6$ is adjacent to all five vertices of the cycle, so it cannot have any of their colours. A fourth colour is needed: $\chi(G) \ge 4$.
3. Note: the graph has no $K_4$. The cycle $C_5$ has no triangle, and $Z_7$ has only two neighbours, so looking for a $K_4$ would not reveal the bound $4$.
4. *Upper bound.* A colouring: $Z_1 \mapsto 1$, $Z_2 \mapsto 2$, $Z_3 \mapsto 1$, $Z_4 \mapsto 2$, $Z_5 \mapsto 3$, $Z_6 \mapsto 4$. $Z_7$ has neighbours with colours $4$ ($Z_6$) and $1$ ($Z_3$), so it gets colour $2$.
5. We check all $12$ edges: on the cycle the pairs of colours are $(1{,}2)$, $(2{,}1)$, $(1{,}2)$, $(2{,}3)$, $(3{,}1)$; $Z_6$ has colour $4$, which appears nowhere else; $Z_7Z_3$ is $(2{,}1)$. The colouring is valid.
6. Answer: $\chi(G) = 4$; exactly $4$ time slots are needed, e.g. $\{Z_1, Z_3\}$, $\{Z_2, Z_4, Z_7\}$, $\{Z_5\}$, $\{Z_6\}$.

### Example 4: your turn

We write the alkane $\mathrm{C_6H_{14}}$ as a graph: the vertices are all the atoms, the edges are the covalent bonds (all single). Carbon has degree $4$, hydrogen has degree $1$. Show that this graph is a tree.

**Podatki:** $6$ vertices of degree $4$, $14$ vertices of degree $1$; the molecule is connected
**Iščemo:** the number of edges and a proof that the graph is a tree

:::formula
handshaking lemma; a connected graph with $n - 1$ edges is a tree
:::

**Rešitev:**

1. The number of vertices is $n = 6 + 14 = 20$.
2. Sum of the degrees: $6 \cdot 4 + 14 \cdot 1 = 38$, so $m = 19$.
3. Finish it yourself: what follows from $m$ and connectedness?

:::premisli
Why is the graph a tree, and what does this tell us about the isomers of hexane?
---
$m = 19 = n - 1$ and the graph is connected, so by the theorem on trees it is a tree (characterisation (iii)). Every isomer with the same formula is therefore a tree; the isomers differ only in the shape of the carbon tree ($5$ isomers of hexane).
:::

## Pogoste napake

- **“A connected graph is Eulerian.”** This is Maja's mistake. Being connected is necessary, but what decides is even degrees. Before you look for a circuit, count the odd vertices.
- **Confusing Eulerian and Hamiltonian.** Euler travels along every *edge*, Hamilton visits every *vertex*. The floor plan in example 2 is Hamiltonian but not Eulerian; $C_n$ is both. For Hamiltonian graphs, even degrees tell you nothing.
- **“Without $K_4$, $3$ colours are enough.”** Example 3 shows that this is not so. A complete subgraph gives only a lower bound; a higher lower bound can also come from an odd cycle with a vertex adjacent to all of it.
- **An upper bound without a lower one.** If you find a colouring with $4$ colours, you have proved only $\chi \le 4$. For equality you must also justify why $3$ colours are not enough.
- **A tree with $n$ edges.** When counting bonds in molecules or cables in a network it is easy to be off by one. A tree always has $n - 1$ edges; every additional edge creates a cycle.

## Povzetek

- Graph $G = (V, E)$: vertices and edges; $\sum \deg(v) = 2m$, the number of odd vertices is even.
- A path has no repeated vertices, a cycle is a closed path of length at least $3$; a connected graph has a path between any two vertices.
- Euler: a connected graph has a circuit if and only if all degrees are even; a (non-closed) trail if and only if exactly two are odd.
- Hamilton: there is no simple condition; Dirac ($\deg(v) \ge n/2$) is sufficient, “remove $k$ vertices → at most $k$ components” is necessary.
- Tree: connected without cycles, $n - 1$ edges, exactly one path between two vertices, at least two leaves.
- Colouring: $\chi(G) \le \Delta + 1$; bipartite if and only if there are no odd cycles; for $\chi$ always prove both the lower and the upper bound.

## Za izpit

You must be able to state:

- the definitions of a graph, degree, walk, path, cycle, connectedness, tree, colouring and chromatic number;
- the handshaking lemma with its proof and the corollary about odd vertices;
- Euler's theorem (circuit and trail) with its conditions and a proof of both directions;
- Dirac's theorem (statement) and the necessary condition for Hamiltonian graphs with its proof;
- the characterisations of trees, the proof that there are two leaves and that there are $n - 1$ edges;
- $\chi(G) \le \Delta + 1$ with its proof and the characterisation of bipartite graphs.

### Task 1

A hospital has $3$ laboratories $L_1, L_2, L_3$ and $4$ wards $O_1, \ldots, O_4$. Each laboratory is connected to each ward by a pneumatic tube, and there are no other tubes. (a) How many tubes are there and what are the degrees? (b) Is there a circuit that visits every station exactly once? Is there such a walk that is not closed? (c) A maintenance worker has to inspect all the tubes and return to the start. What is the smallest number of sections to travel, if only existing tubes may be repeated? (d) Instead of repeating, we build new tubes between wards. What is the smallest number needed for a circuit without repetition to exist, and what is the chromatic number of the graph then?

**Rešitev:**

1. The graph is $K_{3{,}4}$: $3 \cdot 4 = 12$ tubes. The degree of each laboratory is $4$, of each ward $3$ (sum $12 + 12 = 24 = 2 \cdot 12$).
2. (b) A cycle in a bipartite graph alternates between the sides, so it would need equally many vertices on both sides; $3 \ne 4$, so there is no Hamiltonian cycle. A Hamiltonian path does exist: $O_1, L_1, O_2, L_2, O_3, L_3, O_4$.
3. (c) All four wards have odd degree, so there is no Eulerian circuit (nor even a trail). The repeated sections must add an odd number of edges to each ward and an even number to each laboratory; the repetitions form paths that connect pairs of wards.
4. Two wards are at distance $2$ (via any laboratory), so the cheapest way is to group the wards into two pairs and repeat two paths of length $2$, e.g. $O_1L_1O_2$ and $O_3L_1O_4$: $4$ repetitions. Fewer is impossible, because each of the four odd wards needs at least one repeated tube, and each repeated tube has only one endpoint among the wards.
5. After the repetition the degrees of the wards are $4$, and that of laboratory $L_1$ is $4 + 4 = 8$; all are even, the graph is connected, so a circuit exists. In total $12 + 4 = 16$ sections.
6. (d) Each new tube between two wards fixes two odd wards, so at least $2$ are needed, e.g. $O_1O_2$ and $O_3O_4$. Then all the degrees are $4$ and a circuit of length $14$ exists.
7. A new tube creates the triangle $O_1, O_2, L_1$, which is an odd cycle, so $\chi \ge 3$. The colouring: laboratories $1$, $O_1, O_3 \mapsto 2$, $O_2, O_4 \mapsto 3$ is valid.
8. Answer: (a) $12$ tubes, degrees $4$ and $3$; (b) there is no cycle, but a path exists; (c) at least $16$ sections; (d) $2$ new tubes, then $\chi = 3$ (previously $2$).

### Task 2

State Euler's theorem for circuits precisely and prove it. Justify whether the following is true: “If a connected graph has exactly two vertices of odd degree, it has an Eulerian trail between them.”

**Rešitev:**

1. Theorem: a connected graph with at least one edge has an Eulerian circuit if and only if all degrees are even.
2. Necessity: each time the circuit passes through a vertex it uses a pair of edges (arrival, departure), and the start and the end also form a pair; the degrees are even.
3. Sufficiency by induction on the number of edges: we walk along unused edges from $v$; because of the even degrees we can stop only at $v$, and we obtain a closed walk $W$. The remainder has even degrees; since $G$ is connected, each of its components with edges shares a vertex with $W$, and by induction it has its own circuit, which we insert into $W$.
4. The statement is true. Let $u, w$ be the odd vertices. We add a new vertex $x$ with edges $xu$ and $xw$. The new graph is connected and has all degrees even ($u$, $w$ get $+1$, $\deg(x) = 2$), so it has an Eulerian circuit.
5. The circuit passes through $x$ as $\ldots, u, x, w, \ldots$; when we remove $x$, what remains is an Eulerian trail from $w$ to $u$ along all the edges of the original graph.

### Task 3

Prove that every tree with $n \ge 2$ vertices has at least two leaves and exactly $n - 1$ edges. A tree has $2$ vertices of degree $4$, $3$ vertices of degree $3$, $1$ vertex of degree $2$, and the rest are leaves. How many leaves are there?

**Rešitev:**

1. Two leaves: the endpoints of a longest path cannot have another neighbour (a longer path or a cycle), so they have degree $1$.
2. Edges: induction on $n$; removing a leaf leaves a tree with $n - 1$ vertices and removes one edge.
3. Let $L$ be the number of leaves. There are $n = 6 + L$ vertices and $n - 1 = 5 + L$ edges.
4. Sum of the degrees: $2 \cdot 4 + 3 \cdot 3 + 1 \cdot 2 + L = 19 + L$.
5. Handshaking lemma: $19 + L = 2(5 + L)$, so $L = 9$.
6. Answer: the tree has $9$ leaves and $15$ vertices.

## Drugače: Uporaba v stroki

- **Genome assembly.** A sequencer reads millions of short stretches of DNA. If the stretches are vertices, we look for a Hamiltonian path, which is computationally too demanding. Modern programs therefore build a de Bruijn graph, in which the stretches are *edges*, and look for an Eulerian trail, which they find in linear time.
- **Scheduling.** Infusion time slots, isolation rooms, exam timetables and the frequencies of radio transmitters are colourings of a conflict graph.
- **Cheminformatics.** Molecules are graphs; the carbon skeleton of an alkane is a tree. Molecular descriptors, e.g. the Wiener index (the sum of the distances between all pairs of atoms), help to predict the boiling point and the biological activity of drug compounds.

## Drugače: Korak za korakom s številkami

**Greedy colouring depends on the order.** The path $a - b - c - d$ has $\chi = 2$.

1. Order $a, b, c, d$: $a \mapsto 1$, $b \mapsto 2$, $c \mapsto 1$, $d \mapsto 2$. Two colours.
2. Order $a, d, b, c$: $a \mapsto 1$; $d$ has no coloured neighbours, $d \mapsto 1$; $b$ has the neighbour $a$ ($1$), $b \mapsto 2$; $c$ has the neighbours $b$ ($2$) and $d$ ($1$), $c \mapsto 3$. Three colours.
3. Both values are $\le \Delta + 1 = 3$, as the theorem says, but greedy colouring does not necessarily give $\chi$.

**Building an Eulerian circuit** following the proof, for the floor plan with $BD$ doubled:

1. From $A$ we walk: $A, B, D, C, A$. We get stuck at $A$; we have used $AB$, $BD$, $DC$, $CA$.
2. What remains is $BC$, the second $BD$, $CE$, $DE$. The vertex $B$ is on $W$ and has an unused edge.
3. From $B$: $B, C, E, D, B$, a closed walk.
4. We insert it into $W$ at $B$: $A, B, C, E, D, B, D, C, A$. All $8$ edges are used, the circuit is complete.

## Drugače: Bolj natančno

**Bipartite graphs (König).** The other direction of the theorem: let a connected $G$ have no odd cycles. Choose a vertex $r$ and colour $v$ with $1$ if the distance $d(r, v)$ is even, otherwise with $2$. If adjacent $u$, $v$ had the same colour, the shortest paths from $r$ to $u$ and to $v$ together with the edge $uv$ would give a closed walk of odd length, and such a walk contains an odd cycle. For a disconnected graph we colour each component separately.

**Theorem on trees (sketch of proof).** (i)⇔(ii): two different paths between the same two vertices give a cycle. (i)⇒(iii), (iv): the proof with leaves above. (iii)⇒(i): a connected graph has a spanning tree with $n - 1$ edges, which is therefore $G$ itself. (iv)⇒(i): a graph without cycles with $c$ components has $n - c$ edges, so $c = 1$.

**Stronger theorems.** *Ore:* if in a graph with $n \ge 3$ vertices $\deg(u) + \deg(v) \ge n$ for every pair of non-adjacent vertices, the graph is Hamiltonian (Dirac is a special case). *Brooks:* a connected graph that is neither a complete graph nor an odd cycle has $\chi \le \Delta$. *Four colour theorem:* every planar graph has $\chi \le 4$; the proof from 1976 was the first major theorem proved with the help of a computer. *Complexity:* an Eulerian circuit is found in time $O(m)$, whereas deciding whether there is a Hamiltonian cycle and whether $\chi \le 3$ is NP-complete.

## Preveri se

? What is true for every tree with $n \ge 2$ vertices?
- It has exactly two leaves.
~ Only a path has exactly two leaves; the star $K_{1,n-1}$ has $n - 1$ leaves.
+ There is exactly one path between any two vertices.
- Every vertex has degree at most $2$.
~ This is true only for a path; in a tree a vertex can have any degree, e.g. the centre of a star.
- It has $n$ edges.
~ One edge too many: a tree with $n$ vertices has $n - 1$ edges, and every additional one creates a cycle.
> This is one of the characterisations of a tree; a second path together with the first would give a cycle.

? A graph has $12$ edges and all its vertices have degree $3$. How many vertices does it have?
- $4$
~ You divided $12$ by $3$ and forgot that each edge counts at two vertices.
+ $8$
- $12$
~ The number of vertices is not equal to the number of edges; use the handshaking lemma.
- $36$
~ This is $12 \cdot 3$, not the sum of the degrees, which is $2 \cdot 12$.
> $3n = 2 \cdot 12 = 24$, so $n = 8$ (e.g. a cube).

? A student writes: “The graph contains $C_5$ and a vertex adjacent to all five. Since there is no $K_4$ in the graph, $3$ colours are enough, so $\chi = 3$.” Where is the mistake?
- There is no mistake.
~ A vertex adjacent to all the vertices of an odd cycle needs a fourth colour; example 3 shows that $\chi = 4$.
- The mistake is that $C_5$ requires only $2$ colours.
~ $C_5$ is an odd cycle and requires $3$ colours; only even cycles manage with two.
+ The absence of $K_4$ does not guarantee $\chi \le 3$; this graph requires $4$ colours.
> $K_r$ in a graph gives the lower bound $\chi \ge r$, but the converse is not true. The cycle needs $3$ colours, the common neighbour a fourth.

? Compare $C_5$ and $K_4$. Which is true?
+ $C_5$ has an Eulerian circuit, $K_4$ does not even have an Eulerian trail.
- Both have an Eulerian circuit, because they are connected.
~ Being connected is not enough: in $K_4$ all four vertices have odd degree $3$.
- $K_4$ has an Eulerian trail, but $C_5$ does not.
~ In $C_5$ all the degrees are $2$, so it is Eulerian; $K_4$ has four odd vertices, and a trail allows at most two.
> In $C_5$ all degrees are even. In $K_4$ there are four odd vertices; an Eulerian trail allows $0$ or $2$.

? A pharmacy is preparing $5$ drugs. The conflicts form a cycle: $1$–$2$, $2$–$3$, $3$–$4$, $4$–$5$, $5$–$1$. What is the smallest number of separate preparation time slots it needs?
- $2$
~ Two colours are enough only for an even cycle; with an odd one the alternation does not work out.
+ $3$
- $5$
~ Giving each drug its own time slot works, but it is not the smallest number: non-adjacent drugs may share a time slot.
- $4$
~ The graph has no vertex adjacent to all the others; three colours are enough, e.g. $1, 2, 1, 2, 3$.
> $\chi(C_5) = 3$: an odd cycle is not bipartite, and the colouring $1, 2, 1, 2, 3$ shows that three are enough.

:::simboli
G | graph | G = (V, E) | | 
V | set of vertices | | |
E | set of edges | | | an edge is a pair $\{u, v\}$
n | number of vertices | | |
m | number of edges | | |
\chi | chromatic number | | | smallest number of colours
K_n | complete graph on $n$ vertices | | | $\binom{n}{2}$ edges
C_n | cycle on $n$ vertices | | |
C_5 | cycle on five vertices | | | odd cycle, $\chi = 3$
K_{p,q} | complete bipartite graph | | | sides with $p$ and $q$ vertices
v, u, w | vertices | | |
H | subgraph | | |
c | colouring | | | map $V \to \{1, \ldots, k\}$
k | number of colours or of removed vertices | | |
:::
