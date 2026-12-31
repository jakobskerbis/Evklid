---
izvirnik: d11e81cde9fa
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a tutorial a classmate confidently claims: “The relation $\subseteq$ is an order, so we can compare any two sets. Besides, every finite ordered set has a greatest element.” Both claims sound like something that is true for numbers. Both are wrong, and this lesson shows why.

For the sets $\{1\}$ and $\{2\}$ neither $\{1\} \subseteq \{2\}$ nor $\{2\} \subseteq \{1\}$ holds: the sets are **incomparable**. The same happens in a factory. The operations “drilling” and “grinding” must both come after cutting and before welding, but there is no order between the two of them, so two machines can carry them out at the same time. Such structures are described by **partial orders**; those with nice “least upper bounds” are **lattices**, and the nicest among these are the **Boolean algebras**, which you know from propositional logic and sets.

## Razlaga

**1. From a linear to a partial order.** On numbers $\le$ is reflexive, antisymmetric and transitive, and any two numbers are comparable. A partial order keeps the first three properties and drops the fourth.

**Definition.** A relation $\preceq$ on a set $P$ is a **partial order** if it is

- reflexive: $a \preceq a$,
- antisymmetric: $a \preceq b$ and $b \preceq a$ imply $a = b$,
- transitive: $a \preceq b$ and $b \preceq c$ imply $a \preceq c$.

The pair $(P, \preceq)$ is a **partially ordered set**. Two elements are **comparable** if $a \preceq b$ or $b \preceq a$. If any two elements are comparable, the order is **linear** (a chain).

Examples: $(\mathcal P(A), \subseteq)$; the natural numbers with divisibility $a \mid b$; production operations with “must come before or is equal to”. For divisibility $4$ and $6$ are incomparable.

**2. The Hasse diagram.** An element $b$ **covers** $a$ if $a \prec b$ (that is, $a \preceq b$, $a \ne b$) and there is no $c$ with $a \prec c \prec b$. The **Hasse diagram** of a finite partially ordered set draws the elements as points, with $b$ higher than $a$, and connects only the pairs where $b$ covers $a$. Reflexivity and transitivity are not drawn; they follow from the upward paths: $a \preceq b$ exactly when an upward path leads from $a$ to $b$.

**3. Special elements.** For numbers “maximal” is the same as “greatest”. Not here.

**Definition.** An element $m \in P$ is

- **maximal** if there is no $x$ with $m \prec x$ (there is nothing above it),
- **the greatest** if $x \preceq m$ for all $x \in P$ (it is above everything).

Minimal and least are defined in the same way. The greatest element is maximal; the converse does not hold. In $\{2, 3, 4, 6\}$ with divisibility $4$ and $6$ are maximal, and there is no greatest element.

**Theorem.** (a) The greatest element, if it exists, is unique. (b) Every finite non-empty partially ordered set has at least one maximal element.

**Proof.** (a) If $m$ and $m'$ are both greatest, then $m \preceq m'$ and $m' \preceq m$, and by antisymmetry $m = m'$. (b) Take any $a_1$. If it is not maximal, there is $a_2 \succ a_1$, and so on. By transitivity and antisymmetry the elements $a_1 \prec a_2 \prec \dots$ are distinct, so in a finite set the sequence stops at a maximal element. $\square$

This refutes the classmate's second claim: finiteness guarantees a maximal element, not a greatest one.

:::premisli
A partially ordered set has exactly one maximal element. Must this element be the greatest if the set is finite? And if it is infinite?
---
Finite: yes. For every $x$ an upward chain from $x$ ends at a maximal element, which is the only one, so $x \preceq m$. Infinite: not necessarily. Example: $\mathbb N \cup \{m\}$, where $m$ is incomparable with all the numbers; $m$ is the only maximal element but is not above $1$.
:::

**4. Supremum and infimum.** An element $u$ is an **upper bound** of a set $S \subseteq P$ if $s \preceq u$ for all $s \in S$. The **supremum** $\sup S$ is the **least** upper bound (an upper bound that is below all the other upper bounds). A lower bound and the **infimum** $\inf S$ are defined dually. The supremum is the least element of the set of upper bounds, so by the dual form of theorem (a) it is unique if it exists; the same goes for the infimum.

For divisibility $\sup\{a, b\} = \operatorname{v}(a, b)$ (the lowest common multiple, LCM) and $\inf\{a, b\} = \operatorname{D}(a, b)$ (the highest common factor, HCF); for $\subseteq$ they are the union and the intersection.

**5. Lattices.**

**Definition.** A partially ordered set is a **lattice** if **every pair** of elements has a supremum and an infimum. We write $a \vee b = \sup\{a, b\}$ (the “join”) and $a \wedge b = \inf\{a, b\}$ (the “meet”).

**Theorem.** In a lattice, for all $a$, $b$, $c$ we have: idempotence $a \vee a = a$; commutativity $a \vee b = b \vee a$; associativity $(a \vee b) \vee c = a \vee (b \vee c)$; **absorption** $a \vee (a \wedge b) = a$; and dually for $\wedge$. In addition $a \preceq b \iff a \wedge b = a \iff a \vee b = b$.

**Proof of absorption.** Since $a \wedge b \preceq a$, $a$ is an upper bound of the pair $\{a, a \wedge b\}$. Every upper bound of this pair is above $a$. So $a$ is the least upper bound: $a \vee (a \wedge b) = a$. $\square$

**6. Boolean algebras.** A lattice is **bounded** if it has a least element $0$ and a greatest element $1$. It is **distributive** if $a \wedge (b \vee c) = (a \wedge b) \vee (a \wedge c)$ for all $a$, $b$, $c$. An element $a'$ is a **complement** of the element $a$ if $a \wedge a' = 0$ and $a \vee a' = 1$.

**Definition.** A **Boolean algebra** is a bounded distributive lattice in which every element has a complement.

Example: $(\mathcal P(A), \cup, \cap)$ with the complement $A \setminus X$; propositional logic with $\vee$, $\wedge$, $\neg$, $0$, $1$.

**Theorem.** In a bounded distributive lattice every element has at most one complement.

**Proof.** Let $x$ and $y$ be complements of the element $a$. Then $x = x \wedge 1 = x \wedge (a \vee y) = (x \wedge a) \vee (x \wedge y) = 0 \vee (x \wedge y) = x \wedge y$, so $x \preceq y$. By symmetry $y \preceq x$, so $x = y$. $\square$

:::premisli
The lattice $\{0, a, b, c, 1\}$, where $a$, $b$, $c$ are pairwise incomparable, between $0$ and $1$. How many complements does $a$ have? What does this say about distributivity?
---
Two: $b$ and $c$ ($a \wedge b = 0$, $a \vee b = 1$, and the same with $c$). By the theorem the lattice therefore cannot be distributive; indeed, $a \wedge (b \vee c) = a \wedge 1 = a$, but $(a \wedge b) \vee (a \wedge c) = 0$.
:::

## Rešeni primeri

### Example 1 (easier)

Draw the Hasse diagram of the divisors of $12$ with respect to divisibility, find $4 \vee 6$ and $4 \wedge 6$, and justify whether this is a Boolean algebra.

**Podatki:** the set $D_{12} = \{1, 2, 3, 4, 6, 12\}$, the relation $a \mid b$
**Iščemo:** the Hasse diagram, $4 \vee 6$, $4 \wedge 6$, whether it is a Boolean algebra

:::formula
$a \vee b = \operatorname{v}(a, b)$, $a \wedge b = \operatorname{D}(a, b)$; complement: $a \wedge a' = 1$ and $a \vee a' = 12$ (the least element is $1$, the greatest $12$)
:::

**Rešitev:**

1. Covering relations (division by a prime): $1$–$2$, $1$–$3$, $2$–$4$, $2$–$6$, $3$–$6$, $4$–$12$, $6$–$12$.
2. The diagram has three levels above $1$: $1$ at the bottom; then $2$ and $3$; then $4$ and $6$; $12$ at the top. The number $3$ is connected only to $1$ and $6$.
3. $4 \vee 6 = \operatorname{v}(4, 6) = 12$; $4 \wedge 6 = \operatorname{D}(4, 6) = 2$.
4. A complement of the element $2$ would have to satisfy $\operatorname{D}(2, x) = 1$ (so $x$ is odd: $1$ or $3$) and $\operatorname{v}(2, x) = 12$. Since $\operatorname{v}(2, 1) = 2$ and $\operatorname{v}(2, 3) = 6$, there is no complement.
5. Answer: $4 \vee 6 = 12$, $4 \wedge 6 = 2$; $D_{12}$ is a (distributive) lattice but not a Boolean algebra, because the element $2$ has no complement.

### Example 2

The production of a casing has these operations: A cutting, B drilling, C grinding, D welding, E painting, F final inspection, G preparing the instructions. Requirements: A before B, C and G; B and C before D; D before E; E and C before F; G before F. Every operation takes $1\,\mathrm{h}$. Draw the Hasse diagram, and find the shortest production time with an unlimited number of machines and the largest number of operations that can run at the same time. How many orders are there if only one machine is available?

**Podatki:** $7$ operations A–G, requirements A < B, A < C, A < G, B < D, C < D, D < E, E < F, C < F, G < F; duration $1\,\mathrm{h}$
**Iščemo:** the diagram, the shortest time $t$, the largest number of simultaneous operations $w$ and the number of orders $N$

:::formula
Shortest time = the number of elements in the longest chain; only pairwise incomparable operations (an antichain) can run at the same time; an order on one machine = a linear extension.
:::

**Rešitev:**

1. The requirement C < F follows from C < D < E < F, so there is no C–F edge in the diagram (it is not a covering relation). Covering relations: A–B, A–C, A–G, B–D, C–D, D–E, E–F, G–F.
2. The diagram: A at the bottom; B, C and G above it; D above B and C, E above D; F at the top, covering E and G.
3. The longest chain is A < B < D < E < F (or with C instead of B): $5$ elements, so $t = 5\,\mathrm{h}$.
4. An antichain: B, C, G are pairwise incomparable; there is no larger antichain: all the elements are covered by three chains (A < B < D < E < F, C and G), and an antichain has at most one element from each chain. So $w = 3$ machines at the same time.
5. One machine: A is first, F last. Between them come B, C, D, E in the order $\{B, C\}$, D, E; that is $2$ possibilities. G goes anywhere between A and F, into one of $5$ places in the sequence of four operations: $N = 2 \cdot 5 = 10$.
6. Answer: $t = 5\,\mathrm{h}$, at most $3$ operations at the same time (B, C, G), and $10$ orders on one machine.

### Example 3 (harder)

Prove: the lattice of divisors $D_n$ (with $\vee = \operatorname{v}$, $\wedge = \operatorname{D}$) is a Boolean algebra exactly when $n$ is not divisible by the square of any prime. For $n = 30$ write down the complement of every element.

**Podatki:** $D_n$ with divisibility, the least element is $1$, the greatest $n$; distributivity $\operatorname{D}(a, \operatorname{v}(b, c)) = \operatorname{v}(\operatorname{D}(a, b), \operatorname{D}(a, c))$ holds for all $n$; $n = 30$
**Iščemo:** a proof of both directions and the complements in $D_{30}$

:::formula
$a'$ is a complement: $\operatorname{D}(a, a') = 1$ and $\operatorname{v}(a, a') = n$; for coprime numbers $\operatorname{v}(a, b) = ab$.
:::

**Rešitev:**

1. The lattice is bounded and distributive, so it is Boolean exactly when every element has a complement.
2. ($\Leftarrow$) Let $n = p_1 p_2 \cdots p_k$ with distinct primes and let $d \mid n$. Take $d' = \frac{n}{d}$. Every $p_i$ divides exactly one of $d$ and $d'$, so $\operatorname{D}(d, d') = 1$ and $\operatorname{v}(d, d') = dd' = n$.
3. ($\Rightarrow$) Let $p^2 \mid n$ and suppose $p$ has a complement $x$. From $\operatorname{D}(p, x) = 1$ it follows that $p \nmid x$, so $\operatorname{v}(p, x) = px = n$ and $x = \frac np$.
4. Since $p^2 \mid n$, we have $p \mid \frac np = x$, which contradicts step 3. So $p$ has no complement.
5. $D_{30} = \{1, 2, 3, 5, 6, 10, 15, 30\}$ has $8$ elements; the complements are $d' = \frac{30}{d}$: $1 \leftrightarrow 30$, $2 \leftrightarrow 15$, $3 \leftrightarrow 10$, $5 \leftrightarrow 6$.
6. Answer: $D_n$ is a Boolean algebra exactly for square-free $n$. $D_{30}$ is such an example; through $d \mapsto \{p : p \mid d\}$ it is isomorphic to $\mathcal P(\{2, 3, 5\})$ (the complement of a divisor corresponds to the complement of a set).

### Example 4: your turn

In $\mathcal P(\{a, b, c\})$ with $\subseteq$ find $\{a\} \vee \{b\}$, $\{a, b\} \wedge \{b, c\}$ and the complement of $\{a, c\}$.

**Podatki:** $\mathcal P(\{a, b, c\})$, $\vee = \cup$, $\wedge = \cap$, $1 = \{a, b, c\}$
**Iščemo:** the join, the meet and the complement

:::formula
$X \vee Y = X \cup Y$, $X \wedge Y = X \cap Y$, $X' = \{a, b, c\} \setminus X$
:::

**Rešitev:**

1. $\{a\} \vee \{b\} = \{a, b\}$: the smallest set that contains both.
2. Work out the meet and the complement yourself.

:::premisli
What do you get?
---
$\{a, b\} \wedge \{b, c\} = \{b\}$; the complement of $\{a, c\}$ is $\{b\}$, because $\{a, c\} \cap \{b\} = \emptyset$ and $\{a, c\} \cup \{b\} = \{a, b, c\}$.
:::

## Pogoste napake

- **“Maximal = greatest.”** This conclusion holds only for a linear order. In $\{2, 3, 4, 6\}$ with divisibility $4$ and $6$ are maximal, and there is no greatest element.
- **“The supremum is the greatest element of the set $S$.”** The supremum is not necessarily in $S$: $\sup\{4, 6\} = 12$. And the greatest element of $S$ (if it exists) is indeed the supremum, but a supremum can exist without it too.
- **Copied transitive edges.** In a Hasse diagram we draw only the covering relations; the edge $1$–$4$ in $D_{12}$ is superfluous, because there is the path $1$–$2$–$4$.
- **“Every lattice with $0$ and $1$ is Boolean.”** $D_{12}$ is bounded and distributive, but the element $2$ has no complement. The lattice $\{0, a, b, c, 1\}$ has complements but is not distributive.
- **An upper bound instead of the least one.** For $\{4, 6\}$ in $D_{24}$ the upper bounds are $12$ and $24$; the supremum is $12$, not $24$.

## Povzetek

- Partial order: reflexive, antisymmetric, transitive; elements can be incomparable. Linear: any two are comparable.
- A Hasse diagram draws only the covering relations; $a \preceq b$ if there is an upward path.
- Maximal (nothing above it) versus greatest (above everything); the greatest is unique; a finite non-empty set has a maximal element.
- $\sup$ is the least upper bound, $\inf$ the greatest lower bound; for divisibility $\operatorname{v}$ and $\operatorname{D}$, for sets $\cup$ and $\cap$.
- Lattice: every pair has $\vee$ and $\wedge$; absorption, $a \preceq b \iff a \wedge b = a$.
- Boolean algebra: a bounded, distributive, complemented lattice; the complement is unique; $D_n$ is Boolean exactly for square-free $n$.

## Za izpit

You must be able to state:

- the definition of a partial and a linear order, a covering relation and a Hasse diagram,
- the difference between a maximal and the greatest element, with a proof of the uniqueness of the greatest and of the existence of a maximal one in a finite set,
- the definition of supremum, infimum and lattice, and the lattice laws with a proof of absorption,
- the definition of a Boolean algebra and the proof that complements are unique in a distributive lattice,
- the criterion for when $D_n$ is a Boolean algebra.

### Task 1

Take divisibility on $S = \{2, 3, 4, 6, 8, 12, 18, 24\}$. Draw the Hasse diagram, find the minimal and maximal elements, the least and the greatest element (if they exist), and $\sup$ and $\inf$ of the pairs $\{4, 6\}$, $\{8, 12\}$, $\{12, 18\}$ and $\{2, 3\}$. Is $S$ a lattice?

**Rešitev:**

1. Covering relations: $2$–$4$, $2$–$6$, $3$–$6$, $4$–$8$, $4$–$12$, $6$–$12$, $6$–$18$, $8$–$24$, $12$–$24$.
2. Minimal: $2$ and $3$ (nothing else in $S$ divides them). Maximal: $18$ and $24$ (they do not divide any other elements of $S$).
3. There is no least and no greatest element, since there are two minimal and two maximal ones.
4. $\{4, 6\}$: upper bounds $12$, $24$, $\sup = 12$; the only lower bound is $2$, $\inf = 2$.
5. $\{8, 12\}$: the only upper bound is $24$, $\sup = 24$; lower bounds $2$, $4$, $\inf = 4$.
6. $\{12, 18\}$: an upper bound would have to be divisible by $36$, and there is none in $S$; $\sup$ does not exist. $\inf = 6$ (lower bounds $2$, $3$, $6$).
7. $\{2, 3\}$: there is no lower bound ($1 \notin S$), so $\inf$ does not exist; $\sup = 6$.
8. Answer: $S$ is not a lattice, because the pair $\{12, 18\}$ has no supremum and the pair $\{2, 3\}$ has no infimum.

### Task 2

State the lattice laws precisely and prove: (a) absorption $a \vee (a \wedge b) = a$, (b) $a \preceq b \iff a \wedge b = a$, (c) $a \preceq b \iff a \vee b = b$.

**Rešitev:**

1. The laws: idempotence, commutativity, associativity and absorption for $\vee$ and dually for $\wedge$.
2. (a) $a \wedge b \preceq a$, so $a$ is an upper bound of $\{a, a \wedge b\}$; every upper bound of this pair is $\succeq a$; so $a$ is the supremum.
3. (b) $\Rightarrow$: when $a \preceq b$, $a$ is a lower bound of $\{a, b\}$, and every lower bound is $\preceq a$, so $a \wedge b = a$. $\Leftarrow$: $a = a \wedge b \preceq b$.
4. (c) $\Rightarrow$: when $a \preceq b$, $b$ is an upper bound of $\{a, b\}$, and every upper bound is $\succeq b$, so $a \vee b = b$. $\Leftarrow$: $a \preceq a \vee b = b$.
5. Answer: the order of a lattice is already determined by the operations, $a \preceq b \iff a \wedge b = a \iff a \vee b = b$.

### Task 3

State precisely and prove the theorem on the uniqueness of the complement in a bounded distributive lattice. Justify whether the lattice of divisors $D_{12}$ is a Boolean algebra and whether the lattice $\{0, a, b, c, 1\}$ (three incomparable elements between $0$ and $1$) is distributive.

**Rešitev:**

1. Theorem: in a bounded distributive lattice every element has at most one complement.
2. Proof: for complements $x$, $y$ of the element $a$ we have $x = x \wedge (a \vee y) = (x \wedge a) \vee (x \wedge y) = x \wedge y$, so $x \preceq y$; by symmetry $y \preceq x$, so $x = y$.
3. $D_{12}$: it is distributive, but $2$ has no complement (Example 1), so it is not Boolean.
4. $\{0, a, b, c, 1\}$: $a$ has two complements, $b$ and $c$. If the lattice were distributive, by the theorem there would be only one complement. So it is not distributive.
5. Answer: the theorem holds; $D_{12}$ is not a Boolean algebra; the five-element lattice with three incomparable elements is not distributive.

## Drugače: Na sliki

The Hasse diagram of $\mathcal P(\{a, b, c\})$ is a cube:

:::risba skica
opis: The Hasse diagram of the power set of {a, b, c} in four levels. The empty set is at the bottom, above it {a}, {b}, {c}, above them {a, b}, {a, c}, {b, c}, and {a, b, c} at the top. The empty set is connected to all three one-element sets, {a} to {a, b} and {a, c}, {b} to {a, b} and {b, c}, {c} to {a, c} and {b, c}, and all three two-element sets to {a, b, c}. There are twelve edges, like the edges of a cube.
območje: -1,4; -0,9 .. 9,4; 6,9
črta: 4; 0 -> 1; 2
črta: 4; 0 -> 4; 2
črta: 4; 0 -> 7; 2
črta: 1; 2 -> 1; 4
črta: 1; 2 -> 4; 4
črta: 4; 2 -> 1; 4
črta: 4; 2 -> 7; 4
črta: 7; 2 -> 4; 4
črta: 7; 2 -> 7; 4
črta: 1; 4 -> 4; 6
črta: 4; 4 -> 4; 6
črta: 7; 4 -> 4; 6
točka: 4; 0 | { } | pod
točka: 1; 2 | {a} | levo
točka: 4; 2 | {b} | pod desno
točka: 7; 2 | {c} | desno
točka: 1; 4 | {a, b} | levo
točka: 4; 4 | {a, c} | nad desno
točka: 7; 4 | {b, c} | desno
točka: 4; 6 | {a, b, c} | nad
:::

Every one-element set is connected to the two two-element sets that contain it ($\{a\}$ to $\{a, b\}$ and $\{a, c\}$). Each level has sets with the same number of elements. You find the supremum of two points by going up from both to the first common point; the infimum by going down. The complement is the point “mirrored” through the centre of the cube: $\{a\}$ and $\{b, c\}$. The diagram of $D_{30}$ is the same cube, only with the labels $1$, $2$, $3$, $5$, $6$, $10$, $15$, $30$. The diagram of $D_{12}$, however, is a rectangle of $3 \times 2$ points, which does not have this symmetry; that is why complements are missing.

## Drugače: Uporaba v stroki

- **Production planning.** Operations with ordering requirements are a partial order; the longest chain is the critical path (the CPM/PERT method), an antichain tells us how many machines or workers can work at the same time, and linear extensions are the feasible schedules.
- **Building programs.** Tools such as `make` and pipelines in the process industry carry out tasks in the order of a linear extension of the dependencies; independent tasks (antichains) are run in parallel.
- **Data security.** Classification levels with department labels form a lattice; a document that combines two sources gets the supremum of their labels.
- **Control systems.** Logic circuits and programmable controllers in factories use Boolean algebra; simplifying the conditions for switching on a pump is a calculation in it.

## Drugače: Bolj natančno

**Dilworth's theorem.** In a finite partially ordered set the smallest number of chains that cover all the elements equals the size of the largest antichain. In Example 2: three chains (A–B–D–E–F, C, G) and the antichain $\{B, C, G\}$.

**Stone's representation theorem.** Every finite Boolean algebra is isomorphic to $\mathcal P(A)$ for some finite $A$ (the set of its atoms, the elements just above $0$), so it has $2^n$ elements. $D_{30}$ has $8 = 2^3$ elements with the atoms $2$, $3$, $5$.

**Distributivity and sublattices.** A lattice is distributive exactly when it contains no sublattice of the form of the five-element lattice with three incomparable elements or the five-element lattice $0 \prec a \prec b \prec 1$, $0 \prec c \prec 1$ (Birkhoff).

## Preveri se

? Which statement about a partially ordered set is correct?
- Any two elements are comparable.
~ This holds only for linear orders; $\{1\}$ and $\{2\}$ are not comparable for $\subseteq$.
- Every finite one has a greatest element.
~ It has a maximal element, but not necessarily a greatest one: $\{2, 3\}$ with divisibility.
+ If a greatest element exists, it is unique.
- The supremum of a pair is always one of the two elements.
~ $\sup\{4, 6\} = 12$ for divisibility.
> From $m \preceq m'$ and $m' \preceq m$ it follows by antisymmetry that $m = m'$.

? How many edges does the Hasse diagram of $D_{30}$ have?
- $8$
~ $8$ is the number of elements, not of edges.
+ $12$
- $19$
~ All the comparable pairs of different elements have been counted, not only the covering relations.
- $6$
~ Only the covering relations above $1$ and below $30$ have been counted; the cube has $12$ edges.
> $D_{30}$ is the cube $\mathcal P(\{2, 3, 5\})$: $12$ edges (each element is covered by the elements with one more prime).

? A student writes: “In $D_{12}$ the complement of the element $4$ is $3$, because $\operatorname{D}(4, 3) = 1$ and $\operatorname{v}(4, 3) = 12$. Therefore $D_{12}$ is a Boolean algebra.” Where is the mistake?
- $\operatorname{D}(4, 3) \ne 1$.
~ $4$ and $3$ are coprime, so $\operatorname{D}(4, 3) = 1$ is true.
- $\operatorname{v}(4, 3) \ne 12$.
~ $\operatorname{v}(4, 3) = 12$ is true.
+ Every element must have a complement; $2$ does not have one.
- In $D_{12}$ the least element is $0$, not $1$.
~ The least element of $D_{12}$ is the number $1$; this is the “$0$” of the lattice.
> One element with a complement is not enough; for a Boolean algebra every element needs a complement.

? Compare $(\mathbb N, \le)$ and $(\mathbb N, \mid)$. Which statement is true?
- Both are linear orders.
~ For divisibility $2$ and $3$ are incomparable.
+ Both are lattices; for $\le$ we have $a \vee b = \max\{a, b\}$, and for $\mid$ it is $\operatorname{v}(a, b)$.
- Only $(\mathbb N, \le)$ is a lattice.
~ For divisibility every pair has $\operatorname{v}$ and $\operatorname{D}$ too.
- Only $(\mathbb N, \mid)$ has a least element.
~ Both have the least element $1$ (for $\mid$ the number $1$ divides all numbers, for $\le$ it is the smallest number).
> A linear order is always a lattice (max and min); divisibility is a partial order, but still a lattice.

? In a plant, operations X and Y must both follow cleaning and be finished before packing, but there is no requirement between them. What does this mean for the schedule?
- X must come before Y because it is listed first.
~ The order of listing is not a requirement; X and Y are incomparable.
+ X and Y can run at the same time on two machines.
- Packing is the supremum of X only, not of Y.
~ Packing is an upper bound of both; if there is nothing else in between, it is the supremum of the pair.
- A schedule is not possible because the order is not linear.
~ Any linear extension is a schedule; a partial order always has at least one.
> Two incomparable operations form an antichain, so we may carry them out in parallel.

:::simboli
P | partially ordered set | |
S | subset of a partially ordered set | |
a, b, c | elements of a partially ordered set | |
x, y | elements of a partially ordered set | | | in the uniqueness proof: complements of the element $a$
a' | complement of the element $a$ | | | $a \wedge a' = 0$, $a \vee a' = 1$
D_n | set of divisors of the number $n$ | |
d | divisor of the number $n$ | |
d' | complement of the divisor $d$ in $D_n$ | d' = \frac{n}{d} |
n | natural number | |
p | prime number | |
X, Y | subsets | |
t | shortest production time | | h
w | largest number of simultaneous operations | |
N | number of orders on one machine | |
:::
