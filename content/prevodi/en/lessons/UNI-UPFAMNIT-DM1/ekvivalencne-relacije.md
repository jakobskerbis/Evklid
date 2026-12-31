---
izvirnik: 51acce1c2ee9
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a problems class, a fellow student claims that reflexivity is superfluous for an equivalence relation, because it follows from the other two properties. Their “proof”: “Take $a$. If $a \sim b$, then $b \sim a$ by symmetry. By transitivity, $a \sim b$ and $b \sim a$ give $a \sim a$.” It sounds convincing. By the end of the explanation you will have found the place where it breaks down, and a counterexample.

Equivalence relations are the mathematical way of writing “the same with respect to something”. The fractions $\frac{1}{2}$ and $\frac{2}{4}$ are different ways of writing the same number. The numbers $3$ and $10$ are the same in terms of their remainder on division by $7$. Two patients have the same blood group. When we “forget” the differences that do not interest us, a set turns into a new, smaller set: this is how the rational numbers, the residues $\mathbb Z_n$, surfaces in topology and the states of a minimal automaton are built.

## Razlaga

### From orders to equivalences

You already know partial orders: a relation on $A$ is reflexive, **antisymmetric** and transitive, for example $\le$ or $\subseteq$. An order *ranks* the elements from smaller to larger. Instead of antisymmetry, an equivalence has the opposite property, symmetry, and it *sorts the elements into groups* within which all of them are equivalent.

**Definition.** A relation $\sim\ \subseteq A \times A$ is an **equivalence relation** (an equivalence) if it is

- reflexive: $a \sim a$ for every $a \in A$;
- symmetric: $a \sim b$ implies $b \sim a$;
- transitive: $a \sim b$ and $b \sim c$ imply $a \sim c$.

The only relation that is both an equivalence and a partial order is equality: symmetry and antisymmetry together allow $a \sim b$ only for $a = b$.

### Classes and the quotient set

**Definition.** The **equivalence class** of an element $a$ is $[a] = \{x \in A ,\ x \sim a\}$. The element $a$ is a **representative** of the class. The set of all classes is the **quotient set** $A/{\sim}$. The map $\pi \colon A \to A/{\sim}$, $\pi(a) = [a]$, is the **canonical projection**; it is surjective.

Watch the type: a class is a *subset* of $A$, while the quotient set is a set of subsets, not a subset of $A$.

**Theorem 1 (properties of classes).** For an equivalence $\sim$ on $A$ and $a, b \in A$:

1. $a \in [a]$, so no class is empty;
2. $a \sim b \iff [a] = [b]$;
3. the classes $[a]$ and $[b]$ are either equal or disjoint.

**Proof.** (1) follows from reflexivity. (2) Let $a \sim b$ and $x \in [a]$, so $x \sim a$. By transitivity $x \sim b$, hence $x \in [b]$; the reverse inclusion follows in the same way using symmetry. Conversely, if $[a] = [b]$, then $a \in [a] = [b]$, so $a \sim b$. (3) If there is a $c \in [a] \cap [b]$, then $c \sim a$ and $c \sim b$. By symmetry and transitivity $a \sim b$, and by (2) $[a] = [b]$.

:::premisli
In the proof of part (2) we used symmetry. Where exactly? What would go wrong for a relation that is only reflexive and transitive, for example for $\le$?
---
For the inclusion $[b] \subseteq [a]$: from $x \sim b$ and $a \sim b$ we need $b \sim a$ in order to get $x \sim a$. For $\le$ the “class” is $\{x ,\ x \le a\}$, and for $a < b$ these two “classes” are different but they overlap. Without symmetry the classes are not disjoint.
:::

### Partitions

**Definition.** A **partition** of a set $A$ is a family $\mathcal R$ of subsets of $A$ such that every $R \in \mathcal R$ is non-empty, distinct ones are pairwise disjoint, and their union is $A$.

An example for $A = \{1, \dots, 6\}$ and the partition $\{\{1, 2, 3\}, \{4\}, \{5, 6\}\}$:

:::risba skica
opis: A rectangle representing the set A is divided by two vertical lines into three blocks: the first contains 1, 2 and 3, the second contains 4, the third contains 5 and 6.
območje: 0; 0 .. 12; 3
pravokotnik: 0,5; 0,5 .. 11,5; 2,5
črta: 5,5; 0,5 -> 5,5; 2,5
črta: 8; 0,5 -> 8; 2,5
napis: 1,5; 1,5 | 1
napis: 3; 1,5 | 2
napis: 4,5; 1,5 | 3
napis: 6,75; 1,5 | 4
napis: 9; 1,5 | 5
napis: 10,5; 1,5 | 6
:::

**Theorem 2 (equivalences and partitions).** For every equivalence $\sim$ on $A$, $A/{\sim}$ is a partition of $A$. Conversely, for every partition $\mathcal R$ the relation $a \sim_{\mathcal R} b \iff$ “$a$ and $b$ lie in the same block” is an equivalence, and its classes are exactly the blocks of $\mathcal R$. The two assignments are inverse to each other, so there is a bijection between the equivalences on $A$ and the partitions of $A$.

**Proof.** The first part is Theorem 1: classes are non-empty, equal or disjoint, and every $a$ lies in $[a]$, so the union is $A$. For the second part: every $a$ lies in exactly one block, so $\sim_{\mathcal R}$ is reflexive; symmetry is obvious; if $a, b$ are in the block $R$ and $b, c$ are in the block $R'$, then $b \in R \cap R'$, so $R = R'$ and $a, c$ are in the same block. The class $[a]$ is exactly the block that contains $a$. If we start with an equivalence, form the partition and then the relation from it, we get “lie in the same class”, which by Theorem 1 is exactly $a \sim b$.

Now to the fellow student's “proof”. The mistake is in the first statement, “if $a \sim b$”: nobody guarantees that such a $b$ exists. On $A = \{1, 2\}$, $R = \{(1, 1)\}$ is symmetric and transitive but not reflexive, because $(2, 2) \notin R$. The element $2$ is not related to anything and would be left without a class.

### The kernel of a map

**Definition.** For a map $f \colon A \to B$, the **kernel** is the relation $a \sim_f b \iff f(a) = f(b)$.

The kernel is always an equivalence, because equality in $B$ is an equivalence. The converse is also true: every equivalence is the kernel of the canonical projection $\pi$, since $\pi(a) = \pi(b) \iff [a] = [b] \iff a \sim b$.

**Theorem 3.** For $f \colon A \to B$, the map $\bar f \colon A/{\sim_f} \to f(A)$, $\bar f([a]) = f(a)$, is a well-defined bijection.

**Proof.** Well defined: if $[a] = [a']$, then $f(a) = f(a')$. Injective: $\bar f([a]) = \bar f([b])$ means $f(a) = f(b)$, so $[a] = [b]$. Surjective onto $f(A)$ by definition.

**Being well defined.** When we define a function or an operation on $A/{\sim}$ by a formula on representatives, we must show that the result does not depend on the choice of representative. Addition in $\mathbb Z_n$, $[x] + [y] = [x + y]$, is well defined: $n \mid x - x'$ and $n \mid y - y'$ imply $n \mid (x + y) - (x' + y')$. The rule $[x]_6 \mapsto [x]_4$ from $\mathbb Z_6$ to $\mathbb Z_4$, however, is not: $[0]_6 = [6]_6$, but $[0]_4 \neq [6]_4 = [2]_4$.

:::premisli
Is the rule $[x]_6 \mapsto [x]_3$ from $\mathbb Z_6$ to $\mathbb Z_3$ well defined? Why does it behave differently from $[x]_6 \mapsto [x]_4$?
---
It is. If $6 \mid x - x'$, then also $3 \mid x - x'$, because $3 \mid 6$. For $4$ this fails, because $4 \nmid 6$. In general, $[x]_m \mapsto [x]_k$ is well defined if and only if $k \mid m$.
:::

## Rešeni primeri

### Example 1 (easier)

On $A = \{1, 2, \dots, 12\}$ let $x \sim y$ if $x$ and $y$ have the same number of positive divisors. Justify that this is an equivalence and write down the quotient set.

**Podatki:** $A = \{1, \dots, 12\}$, $x \sim y \iff d(x) = d(y)$, where $d(x)$ is the number of positive divisors
**Iščemo:** a justification and $A/{\sim}$

:::formula
the kernel of a map $f$: $x \sim_f y \iff f(x) = f(y)$ is always an equivalence
:::

**Rešitev:**

1. The relation is the kernel of the map $d \colon A \to \mathbb N$, so it is an equivalence; there is no need to check the properties separately.
2. Values: $d(1) = 1$; the primes $2, 3, 5, 7, 11$ have $d = 2$; $d(4) = d(9) = 3$; $d(6) = d(8) = d(10) = 4$; $d(12) = 6$.
3. The classes are the sets with the same value of $d$: $\{1\}$, $\{2, 3, 5, 7, 11\}$, $\{4, 9\}$, $\{6, 8, 10\}$, $\{12\}$.
4. Checking the partition: $1 + 5 + 2 + 3 + 1 = 12$ elements, each exactly once.
5. Answer: $A/{\sim}$ has $5$ classes, by Theorem 3 as many as there are different values of $d$ on $A$.

### Example 2: blood groups

Two relations are given on the set of patients in a hospital. $x \approx y$: $x$ and $y$ have the same blood group in the ABO and Rh systems. $x \to y$: patient $y$ can receive red blood cells from donor $x$ (the antigens $\mathrm A$, $\mathrm B$, $\mathrm D$ on the red blood cells of $x$ are a subset of the antigens of $y$). Which relation is an equivalence? What is the largest possible number of classes? What kind of relation is the other one?

**Podatki:** the ABO system (groups $\mathrm A$, $\mathrm B$, $\mathrm{AB}$, $\mathrm O$), the Rh system (positive or negative), $x \to y \iff$ antigens of $x$ $\subseteq$ antigens of $y$
**Iščemo:** the properties of the relations $\approx$ and $\to$, the largest number of classes

:::formula
equivalence: reflexive, symmetric, transitive; partial order: reflexive, antisymmetric, transitive
:::

**Rešitev:**

1. $\approx$ is the kernel of the map “patient $\mapsto$ blood group”, so it is an equivalence.
2. There are $4 \cdot 2 = 8$ groups, so $\approx$ has at most $8$ classes (fewer if some group does not occur among the patients).
3. $\to$ is reflexive ($S \subseteq S$) and transitive (inclusion is transitive).
4. It is not symmetric: a donor with group $\mathrm O$ Rh$-$ has no antigens, so they can donate to a patient with group $\mathrm A$ Rh$+$, but not the other way round.
5. It is not antisymmetric either: two *different* patients with the same group are related to each other in both directions. A reflexive and transitive relation is called a **preorder** (quasi-order).
6. The connection: $x \to y$ and $y \to x$ hold at the same time if and only if $x \approx y$. When we “merge” the patients by $\approx$, $\to$ becomes a true partial order on the $8$ groups, the inclusion of sets of antigens.
7. Answer: $\approx$ is an equivalence with at most $8$ classes; $\to$ is a preorder that becomes a partial order on the quotient set.

### Example 3 (harder): rational numbers as classes

On $A = \mathbb Z \times (\mathbb Z \setminus \{0\})$ we define $(a, b) \sim (c, d) \iff ad = bc$. Prove that $\sim$ is an equivalence, describe the class $[(1, 2)]$ and prove that the addition $[(a, b)] + [(c, d)] = [(ad + bc, bd)]$ is well defined.

**Podatki:** $A = \mathbb Z \times (\mathbb Z \setminus \{0\})$, $(a, b) \sim (c, d) \iff ad = bc$; the rule for addition
**Iščemo:** a proof of equivalence, the class $[(1, 2)]$, a proof that addition is well defined

:::formula
well defined: $(a, b) \sim (a', b')$ implies $(ad + bc, bd) \sim (a'd + b'c, b'd)$ (the same for the second argument)
:::

**Rešitev:**

1. Reflexivity: $ab = ba$. Symmetry: $ad = bc$ implies $cb = da$.
2. Transitivity: let $ad = bc$ and $cf = de$. Multiply the first equation by $f$ and the second by $b$: $adf = bcf = bde$. So $d(af - be) = 0$.
3. Since $d \neq 0$ and $\mathbb Z$ has no zero divisors, $af = be$, so $(a, b) \sim (e, f)$. This is where we need the denominators to be non-zero.
4. The class: $(x, y) \sim (1, 2) \iff 2x = y$, so $[(1, 2)] = \{(k, 2k) ,\ k \in \mathbb Z \setminus \{0\}\}$: all the ways of writing the fraction $\frac{1}{2}$.
5. Well defined: since $b \neq 0$ and $d \neq 0$, we have $bd \neq 0$, so the pair $(ad + bc, bd)$ lies in $A$. Let $ab' = a'b$. We compare $(ad + bc)\,b'd$ and $(a'd + b'c)\,bd$.
6. Left: $ab'd^2 + bb'cd$. Right: $a'bd^2 + bb'cd$. Since $ab' = a'b$, they are equal. A change of representative of the second argument is treated symmetrically.
7. Answer: $\sim$ is an equivalence, the classes are the rational numbers, $[(1, 2)]$ consists of all pairs $(k, 2k)$, and addition is well defined. This is how we build $\mathbb Q$ from $\mathbb Z$.

### Example 4: your turn

How many equivalence relations are there on $A = \{1, 2, 3, 4\}$?

**Podatki:** $\lvert A \rvert = 4$
**Iščemo:** the number of equivalences on $A$

:::formula
equivalences on $A$ $\leftrightarrow$ partitions of $A$ (Theorem 2); count the partitions by the number of blocks
:::

**Rešitev:**

1. By Theorem 2 we count partitions.
2. One block: $1$ partition. Four blocks (each element on its own): $1$.
3. Three blocks: one pair and two singletons; the pair can be chosen in $\binom{4}{2} = 6$ ways.
4. Two blocks: type $3 + 1$ ($4$ ways) or type $2 + 2$ ($3$ ways).
5. Add them up yourself.

:::premisli
How many partitions, and therefore equivalences, are there altogether?
---
Two blocks: $4 + 3 = 7$. Altogether $1 + 7 + 6 + 1 = 15$. This is the Bell number $B_4 = 15$.
:::

## Pogoste napake

- **“Reflexivity follows from symmetry and transitivity.”** The mistake is in assuming that every $a$ has some “partner” $b$. Counterexample: $\{(1, 1)\}$ on $\{1, 2\}$.
- **The quotient set as a subset of $A$.** The elements of $A/{\sim}$ are classes, that is, subsets of $A$. $\mathbb Z_3$ is not $\{0, 1, 2\} \subseteq \mathbb Z$ but $\{[0], [1], [2]\}$.
- **A function on classes without checking the representatives.** The rule $[x]_6 \mapsto [x]_4$ looks innocent, but it is not a function. Always show that the result does not depend on the choice of representative.
- **A union of equivalences is an equivalence.** The intersection of equivalences is an equivalence, but their union is not transitive in general: on $\{1, 2, 3\}$, $\{1, 2\} \mid \{3\}$ and $\{1\} \mid \{2, 3\}$ are equivalences, in the union $1 \sim 2$ and $2 \sim 3$, but $1 \not\sim 3$.
- **Confusing symmetry with antisymmetry.** “Antisymmetric” does not mean “not symmetric”. Equality is both, the preorder from Example 2 is neither.

## Povzetek

- An equivalence is a reflexive, symmetric and transitive relation; it differs from a partial order in being symmetric instead of antisymmetric.
- The class $[a] = \{x ,\ x \sim a\}$; classes are non-empty, equal or disjoint; $a \sim b \iff [a] = [b]$.
- The quotient set $A/{\sim}$ is the set of classes; $\pi(a) = [a]$ is a surjection.
- The equivalences on $A$ are in bijection with the partitions of $A$.
- The kernel of a map $f(a) = f(b)$ is an equivalence; $A/{\sim_f}$ is in bijection with $f(A)$.
- A function or an operation on classes must be well defined (independent of the representative).
- The number of equivalences on a set with $n$ elements is a Bell number: $1, 1, 2, 5, 15, 52, 203, \dots$

## Za izpit

You must be able to state:

- the definitions of an equivalence, a class, the quotient set and a partition;
- the theorem on the properties of classes, with its proof;
- the theorem on the bijection between equivalences and partitions, with a proof of both directions;
- the kernel of a map and the bijection $A/{\sim_f} \to f(A)$;
- what being well defined means and how to prove it (addition in $\mathbb Z_n$ and in $\mathbb Q$);
- a counterexample showing that reflexivity does not follow from the other two properties.

### Task 1

Let $A = \{1, 2, 3, 4, 5\}$. (a) Derive the recurrence $B_{n+1} = \sum_{k=0}^{n} \binom{n}{k} B_k$ for the Bell numbers and use it to calculate the number of all equivalences on $A$. (b) How many equivalences on $A$ have exactly $2$ classes? (c) In how many equivalences are $1$ and $2$ in the same class, and in how many are they not?

**Rešitev:**

1. (a) Consider the class of the element $n + 1$ in a partition of the set $\{1, \dots, n + 1\}$. Besides $n + 1$ it contains $j$ of the other $n$ elements, which can be chosen in $\binom{n}{j}$ ways. The remaining $k = n - j$ elements can be partitioned arbitrarily, in $B_k$ ways.
2. Since $\binom{n}{j} = \binom{n}{k}$, it follows that $B_{n+1} = \sum_{k=0}^{n} \binom{n}{k} B_k$, with $B_0 = 1$ (the empty partition).
3. From $B_0 = 1$: $B_1 = 1$, $B_2 = 1 + 1 = 2$, $B_3 = 1 + 2 \cdot 1 + 2 = 5$, $B_4 = 1 + 3 + 3 \cdot 2 + 5 = 15$.
4. $B_5 = 1 \cdot 1 + 4 \cdot 1 + 6 \cdot 2 + 4 \cdot 5 + 1 \cdot 15 = 52$. There are $52$ equivalences on $A$.
5. (b) A partition into two blocks is determined by the block that contains $1$. This block is $\{1\} \cup T$ for $T \subseteq \{2, 3, 4, 5\}$, where $T$ must not be the whole set (the other block would be empty). Possibilities: $2^4 - 1 = 15$.
6. (c) If $1$ and $2$ are in the same class, we can “glue” them into one element. Equivalences of this kind are in bijection with the partitions of the $4$-element set $\{\{1, 2\}, 3, 4, 5\}$: $B_4 = 15$.
7. The others: $52 - 15 = 37$.
8. Answer: (a) $52$; (b) $15$; (c) $15$ with $1 \sim 2$ and $37$ with $1 \not\sim 2$.

### Task 2

State precisely and prove the theorem on the connection between the equivalence relations on $A$ and the partitions of $A$. Justify why the two assignments are inverse to each other.

**Rešitev:**

1. Theorem: the map $\sim\ \mapsto A/{\sim}$ is a bijection from the set of equivalences on $A$ to the set of partitions of $A$; the inverse assigns to a partition $\mathcal R$ the relation “in the same block”.
2. $A/{\sim}$ is a partition: the classes are non-empty ($a \in [a]$), they cover $A$ and by Theorem 1 they are equal or disjoint.
3. For a partition $\mathcal R$, $\sim_{\mathcal R}$ is an equivalence: reflexive, because every element lies in some block; symmetric by definition; transitive, because two blocks that have a common element coincide.
4. The classes of $\sim_{\mathcal R}$ are the blocks: the class $[a]$ is exactly the block that contains $a$. So $A/{\sim_{\mathcal R}} = \mathcal R$.
5. Conversely: the relation “in the same class of $\sim$” is equal to $\sim$ by Theorem 1, part (2).
6. The composition in both orders is the identity, so the two assignments are bijections and inverse to each other.

## Drugače: Na sliki

Draw the relation as a directed graph: an arrow from $a$ to $b$ whenever $a \sim b$.

- Reflexivity: there is a loop at every vertex.
- Symmetry: arrows always come in pairs, so you can draw them as undirected edges.
- Transitivity: wherever $a$ and $b$ are connected by some path, they are also connected directly.

The graph of an equivalence is therefore a disjoint union of **complete graphs**, each with its loops: one complete graph for each class. If we order the rows and columns of the relation's matrix by class, we get a **block diagonal** matrix with nothing but ones in square blocks.

A partial order looks completely different in a picture: a Hasse diagram without cycles, in which the arrows point “upwards”.

## Drugače: Uporaba v stroki

- **Duplicate records.** In a hospital information system, the same patient may have several records. An algorithm finds pairs of records that are certainly the same patient. The groups we want are the classes of the *smallest* equivalence that contains these pairs. We compute them with a **disjoint-set** data structure (union–find):

```python
def find(parent, x):
    while parent[x] != x:
        parent[x] = parent[parent[x]]  # path compression
        x = parent[x]
    return x

def union(parent, a, b):
    parent[find(parent, a)] = find(parent, b)

records = ["A1", "A2", "B1", "C1", "C2", "C3"]
same = [("A1", "A2"), ("C1", "C2"), ("C2", "C3")]
parent = {z: z for z in records}
for a, b in same:
    union(parent, a, b)
classes = {}
for z in records:
    classes.setdefault(find(parent, z), []).append(z)
print(list(classes.values()))
```

  The program prints `[['A1', 'A2'], ['B1'], ['C1', 'C2', 'C3']]`. The pair $(\mathrm{C1}, \mathrm{C3})$ was not given, but transitivity adds it.
- **Kruskal's algorithm** for the minimum spanning tree uses the same structure: it adds an edge only if its endpoints are not yet in the same class.
- **Modular arithmetic.** Cryptography (RSA, elliptic curves) and hash tables calculate in $\mathbb Z_n$, that is, with classes.
- **Minimising automata.** Two states are equivalent if every word leads from both of them to the same answer. The states of the minimal automaton are the classes of this equivalence.

## Drugače: Bolj natančno

**Equivalence closure.** The intersection of any family of equivalences on $A$ is an equivalence. So for every relation $R \subseteq A \times A$ there is a smallest equivalence that contains it: the intersection of all equivalences that contain $R$. Constructively: we take $R$, add the diagonal and the reversed pairs, and then take the transitive closure. We have $a \sim b$ if and only if $a = b$ or there is a sequence $a = x_0, x_1, \dots, x_k = b$ in which every neighbouring pair is in $R$ or in $R^{-1}$. This is exactly what union–find computes.

**The lattice of equivalences.** The equivalences on $A$, ordered by inclusion (we say that the finer equivalence is smaller), form a lattice. The greatest lower bound (infimum) of two equivalences is their intersection, while the least upper bound (supremum) is the equivalence closure of the union, not the union itself. The smallest element is equality (each element alone in its class), the largest is $A \times A$ (a single class).

## Preveri se

? Let $\sim$ be an equivalence on $A$. Which statement is true?
+ Two classes are either equal or disjoint.
- A class can be empty if the element is not related to any other.
~ Every element is related to itself (reflexivity), so $a \in [a]$ and no class is empty.
- The quotient set $A/{\sim}$ is a subset of $A$.
~ The elements of $A/{\sim}$ are classes, that is, subsets of $A$, not elements of $A$.
- The union of two equivalences on $A$ is always an equivalence.
~ The union is reflexive and symmetric, but transitivity can be lost.
> This is Theorem 1: a common element would, by symmetry and transitivity, give $a \sim b$ and hence $[a] = [b]$.

? How many equivalence relations are there on the set $\{1, 2, 3\}$?
- $3$
~ Only the partitions with one pair have been counted; the partitions with one block and with three blocks are still missing.
+ $5$
- $8$
~ This is the number of subsets. Equivalences correspond to partitions, not to subsets.
- $6$
~ This is the number of permutations $3!$, which are not related to partitions.
> The partitions: $\{123\}$, $\{12, 3\}$, $\{13, 2\}$, $\{23, 1\}$, $\{1, 2, 3\}$; the Bell number $B_3 = 5$.

? A student writes: “The map $f \colon \mathbb Z_6 \to \mathbb Z_4$, $f([x]_6) = [x]_4$, is well defined because every integer $x$ has exactly one remainder on division by $4$.” Where is the mistake?
- Nowhere, the reasoning is correct.
~ The reasoning only shows that $[x]_4$ is determined for every $x$, not that it is the same for all representatives of the same class $[x]_6$.
+ She should have checked that the same class $[x]_6$ gives the same $[x]_4$ for two different representatives; this is not true, because $[0]_6 = [6]_6$, but $[0]_4 \neq [2]_4$.
- The mistake is that $\mathbb Z_4$ is not a quotient set.
~ $\mathbb Z_4 = \mathbb Z/{\sim}$ for $x \sim y \iff 4 \mid x - y$, so it is a quotient set.
- The mistake is only in the notation: she should have written $f(x)$ instead of $f([x]_6)$.
~ The notation is correct; the problem is one of substance, because the result is not independent of the representative.
> Being well defined means independence of the representative. Since $4 \nmid 6$, the rule is not a function.

? Which relation on a set $A$ with at least two elements is both an equivalence and a partial order?
- the relation $\le$ on $\mathbb R$
~ $\le$ is not symmetric: $1 \le 2$, but $2 \not\le 1$.
- inclusion $\subseteq$
~ $\subseteq$ is not symmetric, so it is not an equivalence.
+ only equality (the diagonal $\{(a, a) ,\ a \in A\}$)
- none
~ Equality has all four properties, so such a relation exists.
> Symmetry and antisymmetry together allow $a \sim b$ only for $a = b$, while reflexivity requires all the pairs $(a, a)$.

? A pharmacist sorts medicines by active ingredient (the same chemical substance, for example an original medicine and its generic versions). What is the equivalence class of a given medicine?
- only that medicine, because each has its own name
~ The name is not the sorting criterion; medicines with different names and the same active ingredient are in the same class.
+ the set of all medicines with the same active ingredient
- this is not an equivalence, because the medicines differ in their excipients
~ Excipients are not part of the criterion; the relation is the kernel of the map “medicine $\mapsto$ active ingredient”.
- all the medicines in the pharmacy
~ This would be a class only if all the medicines had the same active ingredient.
> The relation is the kernel of the map to the active ingredient, and the classes are groups of interchangeable medicines.

:::simboli
A | underlying set | | |
a, b, c, x, y | elements of the set $A$ | | | in Example 3, integers (components of the pairs)
\pi | canonical projection | \pi(a) = [a] | | surjective
f | map | | | kernel: $f(a) = f(b)$
\bar f | induced map | | | a bijection onto $f(A)$
n, k | natural numbers | | |
R | a relation or a block of a partition | | |
d | number of positive divisors | | | $d(12) = 6$; in Example 3, $d$ is an integer
:::
