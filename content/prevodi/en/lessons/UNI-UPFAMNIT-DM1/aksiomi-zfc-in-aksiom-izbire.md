---
izvirnik: 81eac2a5ce2c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a mapping project Nika is given a road network. The towns are vertices, the roads are edges, and every town can be reached from every other. The client wants a **route tree**: a selection of roads along which you can still get from every town to every other, but with no circular routes.

For a network with $40$ towns the task is easy. As long as there is a cycle, you remove one road from it. The network stays connected and there are fewer roads each time, so the procedure stops after finitely many steps. This is a hidden **induction** on the number of roads.

Then a second order comes in: a model of an infinite network in which the roads continue without end. The removing never stops. Does a route tree exist at all? The answer is given by **Zorn's lemma**, which rests on the **axiom of choice**. To understand why induction and Zorn's lemma hold, you need the foundation on which all of mathematics stands: the **ZFC** axioms of set theory (Zermelo, Fraenkel and *choice*).

## Razlaga

**1. Numbers as stairs.** In set theory we do not take the natural numbers as given; we build them from the empty set. Each number is the set of all the previous ones:

| $n$ | set | elements |
|---|---|---|
| $0$ | $\emptyset$ | none |
| $1$ | $\{0\}$ | $0$ |
| $2$ | $\{0, 1\}$ | $0, 1$ |
| $3$ | $\{0, 1, 2\}$ | $0, 1, 2$ |

Imagine a staircase: each new stair carries all the ones below it. A step up is the **successor** $S(n) = n \cup \{n\}$. The number $n$ has exactly $n$ elements, and the ordering $m < n$ is simply $m \in n$. Such numbers are called von Neumann natural numbers.

**2. The rules of the game: the ZFC axioms.** To be able to build like this, we must know which sets we are allowed to form. The axioms tell us this:

| axiom | what it guarantees |
|---|---|
| extensionality | two sets are equal if they have the same elements |
| empty set | $\emptyset$ exists |
| pairing | from $a, b$ we get $\{a, b\}$ |
| union | from a family of sets we get its union |
| power set | $\mathcal{P}(A)$ exists |
| separation (schema) | $\{x \in A : \varphi(x)\}$ is a set |
| replacement (schema) | the image of a set under a rule is a set |
| infinity | there exists a set that contains $\emptyset$ and with every $x$ also $S(x)$ |
| regularity | every non-empty $A$ has an $x \in A$ with $x \cap A = \emptyset$ |
| choice (AC) | every family of non-empty sets has a choice function (it chooses one element from each) |

Separation lets us select elements only from an already existing set $A$. That is why the “set of all sets” $V$ does not exist: from it separation would give $R = \{x \in V : x \notin x\}$, for which $R \in R$ would hold exactly when $R \notin R$ (Russell's paradox). Without the last row the system is called ZF.

**3. From the stairs to $\omega$.** A set is **inductive** if it contains $0$ and with every $n$ also $S(n)$. The axiom of infinity says that some inductive set exists. The intersection of all its inductive subsets is the smallest inductive set, and we denote it by $\omega$. This is the set of natural numbers and at the same time the smallest infinite ordinal.

**4. Peano arithmetic.** Peano described the natural numbers with five properties:

1. $0$ is a natural number.
2. Every natural number $n$ has a successor $S(n)$.
3. $0$ is not the successor of any number.
4. From $S(m) = S(n)$ it follows that $m = n$.
5. **Induction:** if a set $A \subseteq \omega$ contains $0$ and with every $n$ also $S(n)$, then $A = \omega$.

All of them hold in $\omega$. The fifth comes almost for free: $A$ is inductive and $\omega$ is the smallest inductive set, so $\omega \subseteq A$. We define addition and multiplication **recursively**: $a + 0 = a$, $a + S(b) = S(a + b)$ and $a \cdot 0 = 0$, $a \cdot S(b) = a \cdot b + a$.

**5. Mathematical induction as dominoes.** The dominoes stand in a row. If the first one falls (the **base case**, $P(0)$) and every fallen domino knocks over the next one (the **step**, $P(n) \Rightarrow P(n+1)$), they all fall. Important: the step must work for *every* $n$, including the smallest. One firm domino in the middle of the row stops everything after it.

The variants are equivalent: **strong induction** (in the step you may use all of $P(0), \ldots, P(n)$) and the **well-ordering** of $\omega$ (every non-empty subset has a smallest element).

:::premisli
Why do we not need the axiom of choice to choose one element from each of **finitely** many non-empty sets?
---
By induction on the number of sets. From one non-empty set we choose an element by logic alone (“there exists an $x$, let us take it”). If we can choose from $n$ sets, we add one more choice and attach it to the function with pairing and union. For an infinite family this procedure does not finish, so we need AC.
:::

**6. The axiom of choice on a map.** A map shows infinitely many countries, each with a non-empty set of cities. We want a **choice function**: it assigns to every country one of its cities. If we have a rule (“take the capital”), we write the function down using separation. For the family of all non-empty subsets of $\mathbb{R}$, however, we know no such rule. AC says that a choice function exists all the same, although we cannot write it down.

**7. Zorn's lemma on a Hasse diagram.** Draw a partially ordered set $(P, \leq)$ as a Hasse diagram: larger elements are higher up. A **chain** is a vertical path in which any two elements are comparable (one lies below the other). An **upper bound** of a chain is an element of $P$ that is above all its members. A **maximal element** is a point with nothing above it; there can be several of them, like peaks in a mountain range.

> **Zorn's lemma.** If $(P, \leq)$ is non-empty and every chain in it has an upper bound in $P$, then $P$ has a maximal element.

In ZF the following statements are equivalent: the axiom of choice, Zorn's lemma and Zermelo's theorem (every set can be well-ordered).

:::premisli
Take $(\omega, \leq)$ with the usual ordering. It has no maximal element. So which condition of Zorn's lemma is not satisfied?
---
The chain $\omega$ itself (all the numbers are comparable) has no upper bound in $\omega$: above every $n$ there is also $n + 1$. Zorn claims nothing here, since the assumption does not hold.
:::

## Rešeni primeri

### Example 1: one stair further

Write the von Neumann number $3$ using only curly brackets and $\emptyset$. Then calculate $4 = S(3)$ and count its elements.

**Podatki:** $0 = \emptyset$, $S(n) = n \cup \{n\}$
**Iščemo:** $3$ written out, $4$ written out, and $|4|$

:::formula
$S(n) = n \cup \{n\}$
:::

**Rešitev:**

1. $1 = S(0) = \emptyset \cup \{\emptyset\} = \{\emptyset\}$, because a union with the empty set does not change a set.
2. $2 = S(1) = \{\emptyset\} \cup \{\{\emptyset\}\} = \{\emptyset, \{\emptyset\}\}$.
3. $3 = S(2) = \{\emptyset, \{\emptyset\}, \{\emptyset, \{\emptyset\}\}\}$, so $3 = \{0, 1, 2\}$.
4. $4 = 3 \cup \{3\} = \{0, 1, 2, 3\}$, because the successor adds exactly the previous number.
5. Answer: $4$ has $4$ elements, just as every von Neumann number $n$ has exactly $n$ elements.

### Example 2: tickets on a railway line

A regional railway line has $n$ stations in a row. For every pair of different stations one ticket is sold (the direction does not matter). Prove by induction that there are $\dfrac{n(n-1)}{2}$ tickets, and calculate the number for $n = 8$.

**Podatki:** $n \geq 1$ stations, one ticket for every unordered pair of different stations, $n = 8$
**Iščemo:** a proof of the formula and the number of tickets for $8$ stations

:::formula
$V(n) = \dfrac{n(n-1)}{2}$; step: $V(n+1) = V(n) + n$
:::

**Rešitev:**

1. Base case $n = 1$: one station has no pair, there are $0$ tickets, and the formula gives $\dfrac{1 \cdot 0}{2} = 0$.
2. Induction hypothesis: for $n$ stations there are $\dfrac{n(n-1)}{2}$ tickets.
3. We add station $n + 1$ at the end of the line. The only new tickets are those from it to each of the $n$ old stations, so $n$ new ones.
4. $V(n+1) = \dfrac{n(n-1)}{2} + n = \dfrac{n(n-1) + 2n}{2} = \dfrac{(n+1)n}{2}$, which is the formula for $n + 1$.
5. By the principle of induction the formula holds for every $n \geq 1$.
6. For $n = 8$: $\dfrac{8 \cdot 7}{2} = 28$.
7. Answer: on a line with $8$ stations there are $28$ different tickets.

### Example 3: a route tree in an infinite network

Let us return to Nika. The road network is a connected graph $G = (V, E)$, possibly infinite. Prove that it has a **spanning tree**: a set of roads $T \subseteq E$ without cycles along which any two towns are connected.

**Podatki:** a connected graph $G = (V, E)$, $V$ and $E$ may be infinite; a cycle is finite
**Iščemo:** the existence of a spanning tree $T$

:::formula
Zorn's lemma: a non-empty $(P, \subseteq)$ in which every chain has an upper bound in $P$ has a maximal element.
:::

**Rešitev:**

1. Let $P$ be the set of all $F \subseteq E$ without cycles (“forests”), ordered by $\subseteq$. $P$ is not empty, because $\emptyset \in P$.
2. Take a chain $\mathcal{C} \subseteq P$ and its union $U = \bigcup \mathcal{C}$. The union is the natural candidate, because it contains all the members.
3. $U$ has no cycle: a cycle has finitely many roads, each lies in some member of the chain, and the members are comparable, so they all lie in the largest of these. But that one has no cycles. So $U \in P$ is an upper bound.
4. By Zorn's lemma there exists a maximal forest $T$.
5. Suppose that $T$ does not connect the towns $a$ and $b$. On a path from $a$ to $b$ in $G$ there is a road $e$ that joins two different components of $T$ (parts of the network that the roads of $T$ do not connect with each other). Because $e$ joins two separate components, the forest $T \cup \{e\}$ remains without a cycle and is larger than $T$, which is a contradiction.
6. Answer: the maximal forest $T$ connects all the towns and has no cycles, so it is a spanning tree. For finite graphs induction is enough; for arbitrary infinite ones we need Zorn.

### Example 4: your turn

Using Peano's recursive rules, calculate $2 + 2$. You use only the definition of addition and $1 = S(0)$, $2 = S(1)$.

**Podatki:** $a + 0 = a$, $a + S(b) = S(a + b)$, $1 = S(0)$, $2 = S(1)$, $3 = S(2)$, $4 = S(3)$
**Iščemo:** $2 + 2$

:::formula
$a + S(b) = S(a + b)$
:::

**Rešitev:**

1. We write the second summand as a successor: $2 + 2 = 2 + S(1) = S(2 + 1)$.
2. The same for $1$: $2 + 1 = 2 + S(0) = S(2 + 0)$.
3. Finish it yourself and check:

:::premisli
What do you get when you also use $a + 0 = a$ and the definitions of the numbers?
---
$2 + 0 = 2$, so $2 + 1 = S(2) = 3$ and $2 + 2 = S(3) = 4$.
:::

## Pogoste napake

- **A step that does not work for small $n$.** “All the buses at the station are the same colour”: from a group of $n + 1$ we take the first $n$ and the last $n$, which overlap. At $n = 1$ the groups with one bus each do not overlap, so the chain of dominoes stops already at the second one. Correction: check the step for *every* $n$, especially for the smallest.
- **Forgetting the base case.** The step $P(n) \Rightarrow P(n+1)$ without $P(0)$ proves nothing: “$n = n + 1$” would derive $n + 1 = n + 2$ from itself. Always check the initial case first.
- **“We need the axiom of choice for every choice.”** For finitely many non-empty sets a choice function exists already in ZF (induction). AC is needed only for infinite families without a rule of choice.
- **Maximal = greatest.** Zorn gives an element with nothing above it, not an element above all the others. A Hasse diagram can have several peaks. A greatest element exists only if there is just one maximal element and all the others are below it.
- **An upper bound outside $P$.** For Zorn it is not enough that a chain has a bound “somewhere”; it must lie in $P$. That is why the key step in Example 3 is that the union of a chain of forests again has no cycles.

## Povzetek

- Von Neumann numbers: $0 = \emptyset$, $S(n) = n \cup \{n\}$; the number $n$ is the set $\{0, \ldots, n-1\}$.
- ZFC: extensionality, empty set, pairing, union, power set, separation, replacement, infinity, regularity and choice.
- $\omega$ is the smallest inductive set; Peano's axioms hold in it, and induction follows from minimality.
- Induction: the base case and the step for every $n$. Strong induction and the well-ordering of $\omega$ are equivalent to it.
- Axiom of choice: every family of non-empty sets has a choice function. For finite families we do not need it.
- Zorn's lemma: a non-empty partially ordered set in which every chain has an upper bound in $P$ has a maximal element. In ZF it is equivalent to AC and to Zermelo's theorem.

## Za izpit

You must be able to state:
- the definition of the successor $S(n) = n \cup \{n\}$, of an inductive set and of the set $\omega$ as the smallest inductive set;
- all ten ZFC axioms, what each of them guarantees, and why separation does not allow a “set of all sets” (Russell's paradox);
- Peano's axioms, the proof of the principle of induction from the minimality of $\omega$, and the recursive definitions of addition and multiplication;
- the principle of mathematical induction with the base case and the step, and its equivalent forms: strong induction and the well-ordering of $\omega$;
- the axiom of choice with the definition of a choice function, and the justification of why we do not need it for finite families;
- Zorn's lemma with all its assumptions (non-empty $P$, an upper bound of every chain in $P$), the difference between a maximal and a greatest element, and its equivalence in ZF with AC and Zermelo's theorem.

### Task 1

Addition and multiplication on $\omega$ are defined recursively: $a + 0 = a$, $a + S(b) = S(a + b)$ and $a \cdot 0 = 0$, $a \cdot S(b) = a \cdot b + a$. Let $1 = S(0)$, $2 = S(1)$, $3 = S(2)$, $4 = S(3)$, $5 = S(4)$, $6 = S(5)$. (a) Using only these rules, calculate $2 \cdot 3$. (b) Prove by induction that for all $a, b \in \omega$ we have $0 + a = a$ and $S(a) + b = S(a + b)$. (c) Derive from (b) that addition is commutative: $a + b = b + a$.

**Rešitev:**

1. (a) We unfold the multiplication down to the base case: $2 \cdot 3 = 2 \cdot 2 + 2$, $2 \cdot 2 = 2 \cdot 1 + 2$, $2 \cdot 1 = 2 \cdot 0 + 2 = 0 + 2$.
2. $0 + 2 = S(0 + 1) = S(S(0 + 0)) = S(S(0)) = 2$, so $2 \cdot 1 = 2$.
3. $2 \cdot 2 = 2 + 2 = S(2 + 1) = S(S(2 + 0)) = S(S(2)) = 4$.
4. $2 \cdot 3 = 4 + 2 = S(4 + 1) = S(S(4 + 0)) = S(S(4)) = 6$.
5. (b) We prove the statement $0 + a = a$ by induction on $a$. Base case: $0 + 0 = 0$ by the rule $a + 0 = a$. Step: if $0 + a = a$, then $0 + S(a) = S(0 + a) = S(a)$.
6. We prove the statement $S(a) + b = S(a + b)$ for an arbitrary but fixed $a$ by induction on $b$. Base case: $S(a) + 0 = S(a) = S(a + 0)$.
7. Step: if $S(a) + b = S(a + b)$, then $S(a) + S(b) = S(S(a) + b) = S(S(a + b)) = S(a + S(b))$. The first and the last equality are the definition of addition, the middle one is the induction hypothesis.
8. (c) For a fixed $a$ we use induction on $b$. Base case: $a + 0 = a = 0 + a$ by point 5.
9. Step: if $a + b = b + a$, then $a + S(b) = S(a + b) = S(b + a) = S(b) + a$; the last equality is point 7 with the roles of the letters swapped.
10. Answer: $2 \cdot 3 = 6$; by the principle of induction both auxiliary statements hold, and from them $a + b = b + a$ for all $a, b \in \omega$. Three inductions are needed, because the definition of addition unfolds only the right summand.

### Task 2

Let $A$ and $B$ be arbitrary sets. Use Zorn's lemma to prove that there exists an injective map $A \to B$ or an injective map $B \to A$ (the cardinalities of sets are always comparable). State precisely where you use each assumption of the lemma.

**Rešitev:**

1. Let $P$ be the set of all injective maps $f\colon D_f \to B$, where $D_f \subseteq A$. Every such $f$ is a set of ordered pairs, $f \subseteq A \times B$, so $P$ is a set by separation from $\mathcal{P}(A \times B)$. We order it by $\subseteq$: $f \subseteq g$ means that $g$ extends $f$.
2. $P$ is not empty: the empty map $\emptyset$ (with $D_\emptyset = \emptyset$) is injective, so $\emptyset \in P$.
3. Let $\mathcal{C} \subseteq P$ be a chain and $U = \bigcup \mathcal{C}$. Let us show that $U$ is a map: if $(x, y), (x, y') \in U$, the pairs lie in members $f, g \in \mathcal{C}$. Because these are comparable, both pairs are in the larger of them, and that one is a map, so $y = y'$.
4. $U$ is injective by the same argument: the pairs $(x, y), (x', y) \in U$ lie in the same member of the chain, which is injective, so $x = x'$. So $U \in P$, and it is an upper bound of the chain $\mathcal{C}$.
5. The assumptions of Zorn's lemma are satisfied, so $P$ has a maximal element $f$ with domain $D_f$ and range $Z_f = f(D_f)$.
6. Suppose that $D_f \neq A$ and $Z_f \neq B$. We choose $a \in A \setminus D_f$ and $b \in B \setminus Z_f$ (a single choice, for which AC is not needed). Then $f \cup \{(a, b)\}$ is an injective map that is strictly larger than $f$. This contradicts maximality.
7. So $D_f = A$ or $Z_f = B$. In the first case $f\colon A \to B$ is injective. In the second $f\colon D_f \to B$ is a bijection, so $f^{-1}\colon B \to D_f \subseteq A$ is an injective map $B \to A$.
8. Answer: there always exists an injection $A \to B$ or an injection $B \to A$. We used the fact that $P$ is non-empty in point 2, the upper bound of a chain in $P$ in points 3 and 4, and maximality in point 6.

### Task 3

State the axiom of regularity precisely and use it to justify: (a) no set is an element of itself; (b) there are no sets $x$ and $y$ with $x \in y$ and $y \in x$; (c) for every set $n$ we have $S(n) \neq n$. (d) Justify in two ways that a “set of all sets” does not exist: with regularity and with separation.

**Rešitev:**

1. Axiom of regularity: every non-empty set $A$ has an element $x \in A$ for which $x \cap A = \emptyset$.
2. (a) Suppose that $x \in x$. By the axiom of pairing $A = \{x\}$ exists. Its only element is $x$, and for it $x \in x \cap A$, so $x \cap A \neq \emptyset$. This contradicts regularity, so $x \notin x$.
3. (b) Suppose that $x \in y$ and $y \in x$. Take $A = \{x, y\}$. Then $y \in x \cap A$ and $x \in y \cap A$, so no element of $A$ has an empty intersection with $A$. A contradiction.
4. (c) By definition $n \in n \cup \{n\} = S(n)$. If we had $S(n) = n$, then $n \in n$ would hold, which contradicts point (a).
5. (d) With regularity: if the set of all sets $V$ existed, it would itself be a set, so $V \in V$, which contradicts point (a).
6. With separation: from $V$ we would get the set $R = \{x \in V : x \notin x\}$. Because $R \in V$, $R \in R$ holds exactly when $R \notin R$. This is a contradiction (Russell's paradox), so $V$ does not exist.
7. Conclusion: regularity forbids circular chains of membership, so no set is an element of itself and the successor is always a new set. The second proof in (d) does not need regularity; there is no set of all sets even in the system without it.

## Drugače: Z analogijo

Induction is like mountain huts with a rule: “Whoever reaches hut $n$ knows how to get to hut $n + 1$.” If you know how to get to the first hut, you can get to any of them. The path to hut $1000$ itself is finite, so induction is enough.

Zorn's lemma is like climbing along a ridge that branches. Each chain is one climbing route. The condition of the lemma says: on every route that you walk on and on without end, there is a point above everything you have walked. From this the lemma concludes that there is a peak with nothing more above it. It does not say where it is, and it does not claim that there is only one.

## Drugače: Uporaba v stroki

**Research mathematics.** Zorn's lemma is a standard tool for existence theorems in algebra and analysis. With the same pattern as in Example 3 (partial objects, union of a chain, maximal element) we prove that every vector space has a basis, that every nontrivial ring with identity has a maximal ideal, and the Hahn-Banach theorem on extending a functional. A basis of the space $\mathbb{R}$ over $\mathbb{Q}$ (a Hamel basis) exists, but nobody can write it down. That is why mathematicians often mark in their papers which theorems depend on AC: without it there are models of ZF in which some vector space has no basis.

**Computer verification of proofs and programs.** Proof assistants such as Lean, Rocq (formerly Coq) and Isabelle accept a proof only if every step follows from the chosen axioms, and they print out which axioms the proof uses. In Lean the axiom of choice (`Classical.choice`) is one of the three basic axioms, and in the Mathlib library Zorn's lemma is a theorem proved from it. Induction is an everyday tool in software verification: we prove the correctness of a loop with a loop invariant (the base case before the first pass, the step for one pass), and the correctness of a recursive function with strong induction on the size of the input.

## Drugače: Bolj natančno

**Induction in $\omega$.** Let $A \subseteq \omega$ be inductive. Because $\omega$ is the intersection of all the inductive subsets of a chosen inductive set $I$, and $A \subseteq I$ is one of them, we have $\omega \subseteq A$, so $A = \omega$.

**Zorn $\Rightarrow$ AC.** Let $\{A_i\}_{i \in J}$ be a family of non-empty sets. Let $P$ be the partial choice functions $f$ (defined on a part of $J$, $f(i) \in A_i$), ordered by extension ($f \subseteq g$). $\emptyset \in P$; the union of a chain is again a partial choice function, and so an upper bound. A maximal $f$ is defined on the whole of $J$: otherwise, at a missing $i$, we would add some $a \in A_i$ and extend $f$. The opposite direction (AC $\Rightarrow$ Zorn) is usually proved by transfinite recursion on the ordinals.

## Preveri se

? Which of the following is **not** an axiom of ZFC?
- the axiom of union
~ The axiom of union is in ZFC: from a family of sets it forms their union.
- the axiom of infinity
~ This one is in ZFC and guarantees the existence of an inductive set, from which we get $\omega$.
+ the continuum hypothesis
- the power set axiom
~ The power set $\mathcal{P}(A)$ exists precisely by this axiom of ZFC.
> The continuum hypothesis is not an axiom of ZFC. It has been proved to be independent of ZFC: we can neither prove it nor disprove it.

? How many elements does $\mathcal{P}(3)$ have, where $3$ is the von Neumann number?
- $3$
~ This is the number of elements of the set $3 = \{0, 1, 2\}$, not of its power set.
- $4$
~ This is $S(3) = \{0, 1, 2, 3\}$; the successor adds one element, whereas the power set takes all the subsets.
+ $8$
- $6$
~ This is $2 \cdot 3$. The number of subsets of a set with $n$ elements is $2^n$, not $2n$.
> $3 = \{0, 1, 2\}$ has $3$ elements, so it has $2^3 = 8$ subsets.

? What happens if we remove the axiom of infinity from ZF (the other axioms stay)?
- We can no longer form the number $5$.
~ We build the number $5$ in finitely many steps with pairing and union; we do not need infinity for this.
+ We can no longer prove that the set of all natural numbers $\omega$ exists.
- Induction no longer holds even for finite sets.
~ Induction for each individual finite sequence of steps remains; we lose only the set that collects all the numbers.
> Each individual number $n$ exists even without this axiom, but the set that contains all of them at once does not. The axiom of infinity guarantees an inductive set, and from it $\omega$.

? A “proof” that all the buses at the station are the same colour: (1) base case: one bus is the same colour as itself; (2) hypothesis: every group of $n$ buses is of a single colour; (3) from a group of $n + 1$ we take the first $n$ and the last $n$, both of a single colour; (4) because they overlap, all of them are the same colour. Which step is wrong?
- (1), because the base case must be $n = 0$.
~ The base case $n = 1$ is perfectly allowed; we choose the start of the induction ourselves.
- (2), because we are assuming what we are proving.
~ This is not circular: we assume the statement only for $n$, and prove it for $n + 1$. This is how every induction works.
+ (4), because at $n = 1$ the groups do not overlap.
- (3), because we cannot choose groups of $n$ buses.
~ From $n + 1$ buses we can always take $n$ buses; there is no mistake here.
> In the step from $1$ to $2$ the groups “first” and “last” bus have no common member, so there is no overlap. The step must work for every $n$.

? Nik is planning a route through $12$ towns and in each one he chooses one hotel out of several possible ones. Does he need the axiom of choice for such a selection to exist?
- Yes, because the choice between the hotels follows no rule.
~ We do not need a rule when there are finitely many choices: we choose an element from each non-empty set, one after another.
+ No, for finitely many non-empty sets a choice function exists already in ZF.
- Yes, because there is more than one hotel in each town.
~ The number of hotels in an individual town does not matter; what matters is that there are finitely many towns.
> By induction on the number of sets: from $12$ non-empty sets we choose one element each without AC. We need the axiom of choice only for infinite families without a rule of choice.

:::simboli
S | successor | S(n) = n \cup \{n\}
n | natural number (as a set)
V | number of tickets on a line with n stations | V(n) = \frac{n(n-1)}{2} | | the “set of all sets” V does not exist; in Example 3 V is the set of towns of the graph
P | partially ordered set in Zorn's lemma | | | P(n) is also the statement in induction
a, b | natural numbers | | | arbitrary sets in the axiom of pairing, towns in Example 3
:::
