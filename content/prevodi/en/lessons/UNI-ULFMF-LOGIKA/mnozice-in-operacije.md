---
izvirnik: 24be76f71694
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Which numbers divide both $12$ and $18$? You write down the divisors of $12$: $1, 2, 3, 4, 6, 12$. Then the divisors of $18$: $1, 2, 3, 6, 9, 18$. The common divisors are those that are on both lists: $1, 2, 3, 6$.

You have just carried out an operation on **sets**: from two collections you picked the elements that are in both. Sets are the language in which almost all of mathematics is written: the domain of a function, the solutions of an equation, events in probability, relations and functions in the next lesson. Set operations are simply a translation of the connectives of propositional calculus: “and” becomes intersection, “or” becomes union, “not” becomes complement.

## Razlaga

**1. Set and element.** A **set** is a collection of objects called **elements**. We read $x \in A$ as “$x$ is an element of $A$”, and $x \notin A$ as “$x$ is not an element of $A$”. We specify a set by listing its elements, $A = \{1, 2, 3\}$, or by a property, $A = \{x \in \mathbb{N} ,\ x < 4\}$. All that matters for a set is which elements are in it. Order and repetition do not matter: $\{1, 2, 3\} = \{3, 1, 2, 2\}$.

The **empty set** $\emptyset$ has no elements. We denote the number of elements of a finite set $A$ by $|A|$.

**2. Subset.** The set $A$ is a **subset** of the set $B$, $A \subseteq B$, if every element of $A$ is also an element of $B$:

$$A \subseteq B \iff \forall x\,(x \in A \Rightarrow x \in B)$$

Example: $\{2, 6\} \subseteq \{1, 2, 3, 6\}$. Every set is a subset of itself, $A \subseteq A$. The empty set is a subset of every set: the implication $x \in \emptyset \Rightarrow x \in B$ always has a false antecedent, so it is always true.

Two sets are **equal** if they have the same elements. This means $A \subseteq B$ and $B \subseteq A$. This is also how we prove that sets are equal: in two directions.

:::premisli
Is $\{1\} \in \{1, 2\}$ true? Is $\{1\} \subseteq \{1, 2\}$ true?
---
The first is not true, the second is. The elements of the set $\{1, 2\}$ are the numbers $1$ and $2$; the set $\{1\}$ is not among them. However, every element of the set $\{1\}$ (that is, the number $1$) is also in $\{1, 2\}$, so $\{1\}$ is a subset.
:::

**3. Union, intersection, difference, complement.** Each operation is one connective:

| operation | notation | $x$ is in the result if | connective |
|---|---|---|---|
| union | $A \cup B$ | $x \in A \vee x \in B$ | or |
| intersection | $A \cap B$ | $x \in A \wedge x \in B$ | and |
| difference | $A \setminus B$ | $x \in A \wedge x \notin B$ | and not |
| complement | $A^c$ | $x \in U \wedge x \notin A$ | not |

The complement makes sense only relative to a chosen **universal set** $U$, in which all the elements we are talking about live. Two sets with $A \cap B = \emptyset$ are called **disjoint**.

A **Venn diagram** in words: draw a rectangle $U$, and in it two circles $A$ and $B$ that partly overlap. The lens-shaped part where the circles overlap is $A \cap B$. The two circles together are $A \cup B$. The part of circle $A$ outside circle $B$ is $A \setminus B$. Everything in the rectangle outside circle $A$ is $A^c$.

Since the operations are connectives, propositional calculus gives us the laws for sets with no new work. De Morgan's laws translate into $(A \cup B)^c = A^c \cap B^c$ and $(A \cap B)^c = A^c \cup B^c$. The two distributive laws $A \cap (B \cup C) = (A \cap B) \cup (A \cap C)$ and $A \cup (B \cap C) = (A \cup B) \cap (A \cup C)$ also hold.

**4. Power set.** The **power set** $\mathcal{P}(A)$ is the set of *all* subsets of the set $A$. Its elements are sets. For $A = \{1, 2\}$:

$$\mathcal{P}(A) = \{\emptyset, \{1\}, \{2\}, \{1, 2\}\}$$

Why are there exactly $4$ of them? When you put together a subset, you decide separately for each element: take it or leave it. This is like a row of a truth table: $n$ elements mean $n$ independent decisions with two options each, so $|\mathcal{P}(A)| = 2^n$ if $|A| = n$.

:::premisli
How many elements does $\mathcal{P}(\emptyset)$ have? Make a prediction before you look.
---
One element: $\mathcal{P}(\emptyset) = \{\emptyset\}$. The empty set has exactly one subset, itself. This agrees with the formula $2^0 = 1$. The set $\{\emptyset\}$ is not empty, because it has one element.
:::

**5. Cartesian product.** An **ordered pair** $(a, b)$ has a first and a second component. Here the order matters: $(1, 2) \neq (2, 1)$, although $\{1, 2\} = \{2, 1\}$. The **Cartesian product** of the sets $A$ and $B$ is the set of all ordered pairs with the first component from $A$ and the second from $B$:

$$A \times B = \{(a, b) ,\ a \in A,\ b \in B\}$$

Think of it as a table: the rows are the elements of $A$, the columns are the elements of $B$, and each cell is one pair. That is why $|A \times B| = |A| \cdot |B|$. The plane $\mathbb{R} \times \mathbb{R} = \mathbb{R}^2$ is a Cartesian product: a point is a pair of coordinates $(x, y)$.

## Rešeni primeri

### Example 1 (easier): divisors

Let $A$ be the set of positive divisors of the number $12$ and $B$ the set of positive divisors of the number $18$. Determine $A \cup B$, $A \cap B$, $A \setminus B$ and $B \setminus A$.

**Podatki:** $A = \{1, 2, 3, 4, 6, 12\}$, $B = \{1, 2, 3, 6, 9, 18\}$
**Iščemo:** $A \cup B$, $A \cap B$, $A \setminus B$, $B \setminus A$

:::formula
$x \in A \cap B \iff x \in A \wedge x \in B$, $\quad x \in A \cup B \iff x \in A \vee x \in B$, $\quad x \in A \setminus B \iff x \in A \wedge x \notin B$
:::

**Rešitev:**

1. Intersection: the elements that are on both lists: $A \cap B = \{1, 2, 3, 6\}$. These are the common divisors.
2. Difference $A \setminus B$: from $A$ we remove the elements of the intersection: $A \setminus B = \{4, 12\}$.
3. Difference $B \setminus A$: from $B$ we remove the elements of the intersection: $B \setminus A = \{9, 18\}$.
4. Union: everything that is in at least one of the sets, with each element written once: $A \cup B = \{1, 2, 3, 4, 6, 9, 12, 18\}$.
5. Check by counting: in $|A| + |B|$ we counted the intersection twice, so $|A \cup B| = 6 + 6 - 4 = 8$. This agrees.
6. Answer: $A \cap B = \{1, 2, 3, 6\}$, $A \cup B = \{1, 2, 3, 4, 6, 9, 12, 18\}$, $A \setminus B = \{4, 12\}$, $B \setminus A = \{9, 18\}$.

### Example 2: power set

Let $A = \{a, b, c\}$. Write down $\mathcal{P}(A)$. How many subsets of the set $A$ contain the element $a$?

**Podatki:** $A = \{a, b, c\}$, $|A| = 3$
**Iščemo:** $\mathcal{P}(A)$ and the number of subsets that contain $a$

:::formula
$|\mathcal{P}(A)| = 2^{|A|}$
:::

**Rešitev:**

1. We expect $2^3 = 8$ subsets, because for each of the three elements we decide whether to take it.
2. We list them by size so as not to miss any. Size $0$: $\emptyset$. Size $1$: $\{a\}, \{b\}, \{c\}$. Size $2$: $\{a, b\}, \{a, c\}, \{b, c\}$. Size $3$: $\{a, b, c\}$.
3. In total $1 + 3 + 3 + 1 = 8$, which agrees with step 1.
4. Subsets with $a$: the decision for $a$ has already been made, two free decisions remain (for $b$ and $c$), so $2^2 = 4$. Indeed: $\{a\}, \{a, b\}, \{a, c\}, \{a, b, c\}$.
5. Answer: $\mathcal{P}(A) = \{\emptyset, \{a\}, \{b\}, \{c\}, \{a, b\}, \{a, c\}, \{b, c\}, \{a, b, c\}\}$; the element $a$ is contained in $4$ subsets, half of all of them.

### Example 3 (harder): proof of a law

Prove that for arbitrary sets $A \setminus (B \cup C) = (A \setminus B) \cap (A \setminus C)$ holds.

**Podatki:** $A$, $B$, $C$ are arbitrary sets
**Iščemo:** a proof of the equality $A \setminus (B \cup C) = (A \setminus B) \cap (A \setminus C)$

:::formula
$X = Y \iff \forall x\,(x \in X \Leftrightarrow x \in Y)$; De Morgan: $\neg(p \vee q) \sim \neg p \wedge \neg q$
:::

**Rešitev:**

1. We take an arbitrary $x$. We must show that the proposition $x \in A \setminus (B \cup C)$ is equivalent to the proposition $x \in (A \setminus B) \cap (A \setminus C)$.
2. By the definition of difference and union: $x \in A \setminus (B \cup C) \iff x \in A \wedge \neg(x \in B \vee x \in C)$.
3. De Morgan's law for propositions gives: $\iff x \in A \wedge x \notin B \wedge x \notin C$.
4. Since $p \sim p \wedge p$, we can write $x \in A$ twice and regroup: $\iff (x \in A \wedge x \notin B) \wedge (x \in A \wedge x \notin C)$.
5. By the definition of difference and intersection, this is $x \in (A \setminus B) \cap (A \setminus C)$.
6. Answer: for every $x$ the two memberships are equivalent, so the sets are equal. The law is De Morgan's law carried over to sets.

### Example 4: your turn

Let $A = \{0, 1\}$ and $B = \{x, y, z\}$. Write down $A \times B$. How many elements does $\mathcal{P}(A \times B)$ have?

**Podatki:** $A = \{0, 1\}$, $|A| = 2$, $B = \{x, y, z\}$, $|B| = 3$
**Iščemo:** $A \times B$ and $|\mathcal{P}(A \times B)|$

:::formula
$|A \times B| = |A| \cdot |B|$, $\quad |\mathcal{P}(M)| = 2^{|M|}$
:::

**Rešitev:**

1. The first component is from $A$, the second from $B$: $A \times B = \{(0, x), (0, y), (0, z), (1, x), (1, y), (1, z)\}$.
2. Count the pairs and use the formula for the power set:

:::premisli
What is $|A \times B|$ and what is $|\mathcal{P}(A \times B)|$?
---
$|A \times B| = 2 \cdot 3 = 6$, so $|\mathcal{P}(A \times B)| = 2^6 = 64$.
:::

## Pogoste napake

- **Confusing $\in$ and $\subseteq$.** “$\{1\} \in \{1, 2\}$, because $1$ is inside.” Wrong: $\in$ asks whether the object is *one of the elements*, while $\subseteq$ asks whether *all the elements* of the left-hand set are in the right-hand one. Correction: first list the elements of the right-hand set and see whether the left-hand side is exactly one of them.
- **$\emptyset$ and $\{\emptyset\}$ are the same.** Wrong: $\emptyset$ has no elements, $\{\emptyset\}$ has one (the empty set). Correction: the braces $\{\ \}$ are a box; an empty box and a box containing an empty box are not the same.
- **$|\mathcal{P}(A)| = 2n$ or forgetting the two extreme subsets.** If you count “two for each element”, you get $2n$; if you leave out $\emptyset$ and $A$, you get $2^n - 2$. Wrong, because the decisions multiply, they do not add, and because $\emptyset$ and $A$ are also subsets. Correction: $|\mathcal{P}(A)| = 2^n$; for $n = 3$ this is $8$, not $6$.
- **$A \times B = B \times A$.** Wrong: $(1, x) \in A \times B$, but it is not in $B \times A$, because the first components there are from $B$. Correction: only the number of elements is the same, $|A| \cdot |B|$; the sets are different unless $A = B$ or one of them is empty.
- **$|A \cup B| = |A| + |B|$.** Wrong when the sets are not disjoint: the common elements are counted twice. Correction: $|A \cup B| = |A| + |B| - |A \cap B|$.

## Povzetek

- $x \in A$: $x$ is an element of $A$. $A \subseteq B$: every element of $A$ is in $B$. $A = B \iff A \subseteq B \wedge B \subseteq A$.
- Union = or, intersection = and, difference $A \setminus B$ = in $A$ and not in $B$, complement $A^c$ = not (relative to $U$). The laws of propositional calculus (De Morgan, distributivity) also hold for sets.
- $\emptyset \subseteq A$ for every $A$; $\emptyset \neq \{\emptyset\}$.
- Power set $\mathcal{P}(A)$ = the set of all subsets; $|\mathcal{P}(A)| = 2^{|A|}$.
- Ordered pair: $(a, b) \neq (b, a)$ for $a \neq b$. $A \times B = \{(a, b) ,\ a \in A,\ b \in B\}$, $|A \times B| = |A| \cdot |B|$.
- We prove equality of sets for an arbitrary element: $x \in X \Leftrightarrow x \in Y$.

## Za izpit

You must be able to state:
- the definition of a subset with a quantifier, why $\emptyset \subseteq A$ for every set $A$, and how we prove that sets are equal (in two directions or by the equivalence of membership);
- the definitions of union, intersection, difference and complement in terms of connectives, and the role of the universal set $U$;
- De Morgan's laws and distributivity for sets, with a proof for an arbitrary element;
- the definition of the power set and the proof that $|\mathcal{P}(A)| = 2^n$ for $|A| = n$ (by decisions or by induction);
- the definition of an ordered pair and of the Cartesian product, $|A \times B| = |A| \cdot |B|$, and why in general $A \times B \neq B \times A$;
- the formula $|A \cup B| = |A| + |B| - |A \cap B|$ and why we subtract the intersection.

### Task 1

Let $U = \{1, 2, \dots, 60\}$, let $A$ be the set of numbers in $U$ divisible by $4$, $B$ the set of numbers in $U$ divisible by $6$, and $C$ the set of numbers in $U$ divisible by $10$. (a) Write down $A \cap B$ and determine $|A \cup B|$. (b) Determine $|(A \cup B) \setminus C|$. (c) How many numbers in $U$ are in none of the sets $A$, $B$, $C$? (d) Determine $|\mathcal{P}(A \cap B)|$, the number of subsets of the set $A \cap B$ that contain the number $60$, and $|(A \setminus B) \times (B \setminus A)|$.

**Rešitev:**

1. Cardinalities: $|A| = \frac{60}{4} = 15$, $|B| = \frac{60}{6} = 10$, $|C| = \frac{60}{10} = 6$.
2. (a) A number is divisible by $4$ and by $6$ if and only if it is divisible by their lowest common multiple $12$: $A \cap B = \{12, 24, 36, 48, 60\}$, $|A \cap B| = 5$.
3. $|A \cup B| = |A| + |B| - |A \cap B| = 15 + 10 - 5 = 20$.
4. (b) The elements of $C$ are $10, 20, 30, 40, 50, 60$. Those in $A \cup B$ are the ones divisible by $4$ or by $6$: $(A \cup B) \cap C = \{20, 30, 40, 60\}$.
5. From $A \cup B$ we remove these four elements: $|(A \cup B) \setminus C| = 20 - 4 = 16$.
6. (c) We use the formula for the union on the sets $A \cup B$ and $C$: $|A \cup B \cup C| = |A \cup B| + |C| - |(A \cup B) \cap C| = 20 + 6 - 4 = 22$.
7. By De Morgan $A^c \cap B^c \cap C^c = (A \cup B \cup C)^c$, so the count we are looking for is $60 - 22 = 38$.
8. (d) $|\mathcal{P}(A \cap B)| = 2^5 = 32$. For subsets with the number $60$ one decision has already been made, four remain: $2^4 = 16$.
9. $|A \setminus B| = 15 - 5 = 10$ and $|B \setminus A| = 10 - 5 = 5$, so $|(A \setminus B) \times (B \setminus A)| = 10 \cdot 5 = 50$.
10. Answer: $A \cap B = \{12, 24, 36, 48, 60\}$, $|A \cup B| = 20$; $|(A \cup B) \setminus C| = 16$; $38$ numbers are in none of the sets; $|\mathcal{P}(A \cap B)| = 32$, the number $60$ is contained in $16$ subsets, the Cartesian product has $50$ pairs.

### Task 2

(a) Prove that for arbitrary sets $\mathcal{P}(A \cap B) = \mathcal{P}(A) \cap \mathcal{P}(B)$ holds. (b) Justify whether $\mathcal{P}(A \cup B) = \mathcal{P}(A) \cup \mathcal{P}(B)$ holds for arbitrary sets.

**Rešitev:**

1. (a) The elements of a power set are sets. We take an arbitrary set $X$ and show $X \in \mathcal{P}(A \cap B) \iff X \in \mathcal{P}(A) \cap \mathcal{P}(B)$.
2. By the definition of the power set and of a subset: $X \in \mathcal{P}(A \cap B) \iff X \subseteq A \cap B \iff \forall x\,(x \in X \Rightarrow (x \in A \wedge x \in B))$.
3. Since $p \Rightarrow (q \wedge r) \sim (p \Rightarrow q) \wedge (p \Rightarrow r)$, this is equivalent to $\forall x\,(x \in X \Rightarrow x \in A) \wedge \forall x\,(x \in X \Rightarrow x \in B)$.
4. This means $X \subseteq A \wedge X \subseteq B$, so $X \in \mathcal{P}(A) \wedge X \in \mathcal{P}(B)$, which is $X \in \mathcal{P}(A) \cap \mathcal{P}(B)$. The equality is proved.
5. (b) In general the equality does not hold. Counterexample: $A = \{1\}$, $B = \{2\}$. Then $\mathcal{P}(A) \cup \mathcal{P}(B) = \{\emptyset, \{1\}, \{2\}\}$, $\mathcal{P}(A \cup B) = \{\emptyset, \{1\}, \{2\}, \{1, 2\}\}$. The set $\{1, 2\}$ is a subset of the union, but it is a subset of neither $A$ nor $B$.
6. The inclusion $\mathcal{P}(A) \cup \mathcal{P}(B) \subseteq \mathcal{P}(A \cup B)$ does hold, however: if $X \subseteq A$ or $X \subseteq B$, every element of $X$ is in $A \cup B$, so $X \subseteq A \cup B$.
7. Answer: $\mathcal{P}(A \cap B) = \mathcal{P}(A) \cap \mathcal{P}(B)$ always holds; for the union only $\mathcal{P}(A) \cup \mathcal{P}(B) \subseteq \mathcal{P}(A \cup B)$ holds, but not equality, for example for $A = \{1\}$, $B = \{2\}$ ($3$ elements against $4$).

### Task 3

State precisely the definition of the Cartesian product. (a) Prove $A \times (B \cup C) = (A \times B) \cup (A \times C)$. (b) Justify for which sets $A$ and $B$ the equality $A \times B = B \times A$ holds.

**Rešitev:**

1. Definition: $A \times B = \{(a, b) ,\ a \in A,\ b \in B\}$, so $(a, b) \in A \times B \iff a \in A \wedge b \in B$. For two ordered pairs $(a, b) = (c, d) \iff a = c \wedge b = d$ holds.
2. (a) We take an arbitrary pair $(x, y)$. By definition: $(x, y) \in A \times (B \cup C) \iff x \in A \wedge (y \in B \vee y \in C)$.
3. The distributive law $p \wedge (q \vee r) \sim (p \wedge q) \vee (p \wedge r)$ gives: $\iff (x \in A \wedge y \in B) \vee (x \in A \wedge y \in C)$.
4. This is $(x, y) \in A \times B \vee (x, y) \in A \times C$, so $(x, y) \in (A \times B) \cup (A \times C)$. The equality is proved.
5. (b) If $A = B$, the products are clearly equal. If $A = \emptyset$ or $B = \emptyset$, there are no pairs and both products are empty, hence equal.
6. Let $A$ and $B$ be non-empty and let $A \times B = B \times A$. We choose some $b \in B$. For an arbitrary $a \in A$ we have $(a, b) \in A \times B = B \times A$, so $a \in B$. Hence $A \subseteq B$.
7. In the same way, with a chosen $a \in A$, for an arbitrary $b \in B$ we obtain $b \in A$, so $B \subseteq A$. It follows that $A = B$.
8. Answer: $A \times B = B \times A$ holds if and only if $A = B$ or at least one of the sets is empty.

## Drugače: Na sliki

A Venn diagram for two sets divides the rectangle $U$ into four regions:

| region | $x \in A$ | $x \in B$ | name |
|---|---|---|---|
| left circle only | yes | no | $A \setminus B$ |
| lens in the middle | yes | yes | $A \cap B$ |
| right circle only | no | yes | $B \setminus A$ |
| outside the circles | no | no | $(A \cup B)^c$ |

This is the truth table for the propositions $x \in A$ and $x \in B$, except that you draw the rows as regions. Each operation is a choice of regions: the union is the first three rows, the intersection is the second. A law holds if both sides choose the same regions.

Draw the Cartesian product as a grid: mark the elements of $A$ on the horizontal axis and the elements of $B$ on the vertical axis. Each point of the grid is one pair. For $|A| = 2$ and $|B| = 3$ you get $2$ columns of $3$ points, that is, $6$ points.

## Drugače: Uporaba v stroki

- In a database, a **set** is a column without duplicates: the query `SELECT DISTINCT` turns a list of customers into a set. Programming languages have the set as a data type in which an element added twice is stored once.
- **Intersection, union and difference** are the queries `INTERSECT`, `UNION` and `EXCEPT`. An actuary at an insurance company with $12\,000$ customers counts $7400$ car policies and $5100$ home policies, and $2300$ of the customers have both. At least one policy is held by $7400 + 5100 - 2300 = 10\,200$ customers, and none by $12\,000 - 10\,200 = 1800$.
- In probability, the **power set** is the set of events: an event is a subset of the set of outcomes, so the roll of a die has $2^6 = 64$ events. A statistician choosing among $10$ predictor variables has $2^{10} = 1024$ possible models, including the model with no variables ($\emptyset$) and the model with all of them.
- The **Cartesian product** is the set of outcomes of a compound experiment: rolling two dice has $6 \cdot 6 = 36$ outcomes, and the outcome $(2, 5)$ is not the same as $(5, 2)$. In a database this is `CROSS JOIN`: tables with $2000$ and $500$ rows give $2000 \cdot 500 = 1\,000\,000$ rows.

## Drugače: Bolj natančno

**Why $|\mathcal{P}(A)| = 2^n$, by induction.** For $n = 0$ we have $\mathcal{P}(\emptyset) = \{\emptyset\}$, that is, $1 = 2^0$ element. Let the claim hold for sets with $n$ elements and let $A' = A \cup \{a\}$, $a \notin A$. Every subset of $A'$ is either a subset of $A$ or a subset of $A$ with $a$ added. There are $2^n$ of each kind and the two kinds do not overlap, so the number of subsets of $A'$ is $2 \cdot 2^n = 2^{n+1}$ in total.

**An ordered pair as a set.** We can define a pair using sets alone: $(a, b) = \{\{a\}, \{a, b\}\}$ (Kuratowski). The essential property follows from this definition: $(a, b) = (c, d) \iff a = c \wedge b = d$.

**Russell's paradox.** We must not specify a set by an arbitrary property. If $R = \{x ,\ x \notin x\}$ existed, then $R \in R \iff R \notin R$ would hold, which is a contradiction. That is why the axioms of set theory allow only $\{x \in A ,\ \varphi(x)\}$: a selection of elements from an already known set $A$.

## Preveri se

? Which statement is true for $A = \{1, 2, 3\}$?
- $\{2\} \in A$
~ The elements of $A$ are the numbers $1, 2, 3$; the set $\{2\}$ is not among them. However, $2 \in A$ and $\{2\} \subseteq A$ do hold.
+ $\emptyset \subseteq A$
- $\emptyset \in A$
~ The empty set is a *subset* of every set, but it is not an element of $A$, because it is not among the listed elements.
> The implication $x \in \emptyset \Rightarrow x \in A$ always has a false antecedent, so it is true for every $x$; hence $\emptyset \subseteq A$.

? How many elements does $\mathcal{P}(A)$ have if $A$ has four elements?
- $8$
~ This is $2 \cdot 4$. The “take it / leave it” decisions for each element multiply, they do not add.
- $14$
~ This is $2^4 - 2$: you left out $\emptyset$ and $A$, which are also subsets.
+ $16$
> $|\mathcal{P}(A)| = 2^4 = 16$: for each of the four elements you decide independently whether it is in the subset.

? Which expression describes the shaded region where $x$ is in $A$ or in $B$, but not in both?
- $A \cup B$
~ The union also contains the lens $A \cap B$, where $x$ is in both.
+ $(A \cup B) \setminus (A \cap B)$
- $A^c \cap B^c$
~ This is the region outside both circles: by De Morgan $A^c \cap B^c = (A \cup B)^c$.
> From the union we remove the lens, where $x$ is in both. What remains is $A \setminus B$ and $B \setminus A$.

? Let $A = \{1, 2, 3\}$ and $B = \{k, l, m, s\}$. Which statement is true?
- $A \times B = B \times A$
~ The pair $(1, k)$ is in $A \times B$, but it is not in $B \times A$, where the first component is from $B$. Only the cardinality is the same.
- $|A \times B| = 7$
~ This is $|A| + |B|$. There are as many pairs as there are cells in a table with $3$ rows and $4$ columns, so it is a product.
+ $|A \times B| = 12$
> We combine each of the $3$ elements of $A$ with each of the $4$ elements of $B$: $3 \cdot 4 = 12$ pairs.

? There are $30$ students in a year group. $18$ take analysis, $12$ take algebra and $5$ take both courses. How many students take neither of these courses?
- $0$
~ The sum $18 + 12 = 30$ counts the $5$ students who take both courses twice.
+ $5$
- $10$
~ You get this if you subtract from $30$ only the students with one course ($13 + 7$) and forget the $5$ students who take both.
> $|A \cup B| = 18 + 12 - 5 = 25$, so $30 - 25 = 5$ students take neither course.

:::simboli
A, B | sets
X, Y | sets whose equality we are proving
M | finite set | | | if it has n elements, its power set has 2ⁿ elements
x | element of a set
a, b | components of an ordered pair | | | a ∈ A, b ∈ B
p, q | propositions
:::
