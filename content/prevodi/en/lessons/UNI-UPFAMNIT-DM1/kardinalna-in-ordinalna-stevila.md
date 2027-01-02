---
izvirnik: f97a7e7f7b91
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Economists and game theorists know the procedure of **iterated elimination of strictly dominated strategies**: in each round we remove from the game the strategies that are worse than some other one no matter what the opponents play, and we repeat. In a finite game the procedure stops after finitely many rounds. For games with infinitely many strategies (for example, price offers in arbitrarily small steps), however, examples have been found where the procedure has still not stopped after the rounds $0, 1, 2, \dots$: once we have “done all the rounds with natural numbers”, new dominated strategies appear in the new state. We need a round *after all the natural numbers*, then another one, and so on.

Here the natural numbers fail as a counter: they have no “step after all the steps”. For such procedures we need **ordinal numbers**, which count the *position* in a line, even beyond infinity, and **transfinite induction**, with which we prove statements about them. In doing so we carefully separate two questions that we do not separate for finite sets: *how many* elements there are (cardinal number) and *in what order* they come (ordinal number).

## Razlaga

We build in small blocks. After each one there is a one-line check question.

### Block 1: well-ordering

**Definition.** A linear order $(W, <)$ is a **well-ordering** if every non-empty subset of $W$ has a least element.

- $(\mathbb N, <)$ is well-ordered: this is the least element principle, equivalent to induction.
- $(\mathbb Z, <)$ is not: the subset of negative numbers has no least element.
- $([0, 1], <)$ is not: the interval $(0, 1]$ has no least element.
- $\mathbb N$, ordered so that $0$ comes after all the others ($1 < 2 < 3 < \dots < 0$), is well-ordered.

**Proposition.** In a well-ordered set there is no infinite strictly decreasing sequence $x_0 > x_1 > x_2 > \dots$.

*Proof.* The set $\{x_0, x_1, \dots\}$ is non-empty, so it has a least element $x_k$. But $x_{k+1} < x_k$, a contradiction. $\square$

The converse is also true (its proof needs a weak form of the axiom of choice), so you can picture a well-ordering like this: you can go downwards only finitely many steps.

*Preveri:* Is $\{1 - \frac{1}{n} ,\ n \ge 1\} \cup \{1\}$ with the usual order well-ordered? (Yes: every non-empty subset has a least element, and $1$ is at the end.)

### Block 2: isomorphism and the key lemma

Linear orders $(A, <)$ and $(B, \prec)$ are **isomorphic** if there is a bijection $f\colon A \to B$ such that $x < y$ implies $f(x) \prec f(y)$. Isomorphic orders have the same **order type**.

**Lemma.** If $(W, <)$ is well-ordered and $f\colon W \to W$ is strictly increasing, then $f(x) \ge x$ for every $x \in W$.

*Proof.* Suppose that the set $S = \{x \in W ,\ f(x) < x\}$ is not empty. Let $x_0$ be its least element and $y = f(x_0) < x_0$. Since $f$ is strictly increasing, $f(y) < f(x_0) = y$, so $y \in S$ and $y < x_0$. This contradicts the choice of $x_0$. $\square$

**Corollaries.**

1. A well-ordered set is not isomorphic to any of its **initial segments** $W_a = \{x ,\ x < a\}$: an isomorphism $f\colon W \to W_a$ would give $f(a) < a$.
2. There is only one isomorphism between two isomorphic well-ordered sets: for isomorphisms $f, g$, $g^{-1} \circ f$ is strictly increasing, so $f(x) \ge g(x)$; symmetrically $g(x) \ge f(x)$.
3. (**Comparability**) For two well-ordered sets exactly one of these holds: they are isomorphic, the first is isomorphic to an initial segment of the second, or vice versa.

*Preveri:* Is $(\mathbb N, <)$ isomorphic to $(\mathbb N \setminus \{0\}, <)$, even though the latter is a proper subset? (Yes, by $n \mapsto n + 1$; this is not an initial segment, so there is no conflict with the lemma.)

### Block 3: ordinal numbers

Let an ordinal be the canonical representative of a type of well-ordering. Von Neumann's idea: every ordinal is *the set of all smaller ordinals*.

**Definition.** A set $\alpha$ is an **ordinal** if it is **transitive** ($x \in \alpha$ implies $x \subseteq \alpha$) and well-ordered by the relation $\in$.

$$0 = \emptyset, \quad 1 = \{0\}, \quad 2 = \{0, 1\}, \quad n + 1 = n \cup \{n\}$$

$$\omega = \{0, 1, 2, \dots\}$$

For ordinals, $\beta < \alpha$ if and only if $\beta \in \alpha$. The **successor** of an ordinal $\alpha$ is $\alpha + 1 = \alpha \cup \{\alpha\}$. An ordinal that is not $0$ and is not a successor is a **limit** ordinal; the smallest is $\omega$. For every set of ordinals its union is again an ordinal, namely its **supremum**.

**Theorem (on representatives).** Every well-ordered set is isomorphic to exactly one ordinal.

Uniqueness follows from Corollary 1. Existence is proved by transfinite recursion (Block 4): to an element $x$ we assign the ordinal that is the set of the images of all smaller elements.

*Preveri:* Which ordinal is the order type of $1 < 2 < 3 < \dots < 0$ from Block 1? ($\omega + 1 = \{0, 1, 2, \dots, \omega\}$.)

### Block 4: transfinite induction and recursion

**Theorem (transfinite induction).** Let $P$ be a property of ordinals. If for every ordinal $\alpha$ it is true that $P(\beta)$ for all $\beta < \alpha$ implies $P(\alpha)$, then $P$ holds for all ordinals.

*Proof.* If $P$ failed for some $\gamma$, the set $\{\beta \le \gamma ,\ \neg P(\beta)\}$ would be a non-empty subset of the well-ordered $\gamma + 1$ and would have a least element $\alpha$. For all $\beta < \alpha$ we have $P(\beta)$, so by the assumption $P(\alpha)$, a contradiction. $\square$

In practice we split the proof into three cases:

1. **base step:** $P(0)$;
2. **successor:** $P(\alpha)$ implies $P(\alpha + 1)$;
3. **limit step:** if $\lambda$ is a limit ordinal and $P(\beta)$ holds for all $\beta < \lambda$, then $P(\lambda)$ holds.

**Transfinite recursion** defines a function on all ordinals in the same way: we give the value at $0$, how to get the value at $\alpha + 1$ from the value at $\alpha$, and that the value at a limit ordinal $\lambda$ is the supremum (or another agreed “limit”) of the previous values. The iterated elimination of strategies from the introduction is such a procedure: in a limit round we keep the strategies that have survived all the previous rounds.

*Preveri:* Why do we not need a limit step for the natural numbers? (Every natural number except $0$ is a successor.)

### Block 5: ordinal arithmetic

The **sum** $\alpha + \beta$ is the order type we get when we place a copy of $\beta$ after a copy of $\alpha$. The **product** $\alpha \cdot \beta$ is the type we get when we place a copy of $\alpha$ one after another $\beta$ times (lexicographically on $\beta \times \alpha$, first by $\beta$). Recursively:

:::formula
$\alpha + 0 = \alpha$, $\alpha + (\beta + 1) = (\alpha + \beta) + 1$, for a limit ordinal $\lambda$: $\alpha + \lambda = \sup_{\beta < \lambda} (\alpha + \beta)$; $\alpha \cdot 0 = 0$, $\alpha \cdot (\beta + 1) = \alpha \cdot \beta + \alpha$, for a limit ordinal $\lambda$: $\alpha \cdot \lambda = \sup_{\beta < \lambda} \alpha \cdot \beta$
:::

The operations are associative but not commutative. The ordinal equations $1 + \omega = \omega$ and $2 \cdot \omega = \omega$ hold, while the ordinals $\omega + 1$ and $\omega \cdot 2 = \omega + \omega$ are larger than $\omega$.

:::premisli
Why is $1 + \omega = \omega$, while $\omega + 1$ is not equal to $\omega$? Use a picture of a line to help you.
---
For $1 + \omega$ we place one element *before* the line $0, 1, 2, \dots$; we again get a line without a last element, isomorphic to $\omega$ (the shift $n \mapsto n + 1$). For $\omega + 1$ we place it *after* all of them; this order has a greatest element, while $\omega$ has none, so they are not isomorphic.
:::

### Block 6: cardinal numbers and their arithmetic

We compare the cardinalities of two sets using bijections (the lesson Cardinality of sets). The ordinals $\omega$, $\omega + 1$ and $\omega \cdot 2$ are different, but all of them are countably infinite.

**Definition.** A **cardinal number** (cardinal) is an ordinal that is not equipotent to any smaller ordinal (an **initial ordinal**). For a well-orderable set $A$, $\lvert A \rvert$ is the only cardinal equipotent to $A$.

The finite cardinals are $0, 1, 2, \dots$, the first infinite one is $\aleph_0 = \omega$, the next is $\aleph_1$ (the smallest uncountable ordinal), and so on. That *every* set is well-orderable is guaranteed only by the axiom of choice (the next lesson).

For sets $A$ and $B$ with $\lvert A \rvert = \kappa$, $\lvert B \rvert = \lambda$:

:::formula
$\kappa + \lambda = \lvert A \sqcup B \rvert$ (disjoint union), $\kappa \cdot \lambda = \lvert A \times B \rvert$, $\kappa^\lambda = \lvert A^B \rvert$ (all functions $B \to A$)
:::

The definitions do not depend on the choice of $A$ and $B$. The rules of finite arithmetic hold: commutativity, associativity, distributivity and the rules for powers, e.g. $\kappa^{\lambda + \mu} = \kappa^\lambda \cdot \kappa^\mu$ and $(\kappa^\lambda)^\mu = \kappa^{\lambda \cdot \mu}$. Cantor's theorem gives $2^\kappa > \kappa$.

**Theorem (Hessenberg).** For every infinite cardinal $\kappa$, $\kappa \cdot \kappa = \kappa$.

For $\kappa = \aleph_0$ this is shown by Cantor's pairing function $\mathbb N \times \mathbb N \to \mathbb N$, which counts along the diagonals. The general proof uses a special well-ordering of $\kappa \times \kappa$ and transfinite induction (see More precisely).

**Corollary.** If $\kappa, \lambda$ are non-zero and at least one is infinite, then $\kappa + \lambda = \kappa \cdot \lambda = \max(\kappa, \lambda)$.

*Proof* (for $\kappa \ge \lambda$, $\kappa$ infinite): $\kappa \le \kappa + \lambda \le \kappa + \kappa = 2 \cdot \kappa \le \kappa \cdot \kappa = \kappa$ and $\kappa \le \kappa \cdot \lambda \le \kappa \cdot \kappa = \kappa$. Cantor–Schröder–Bernstein gives the equalities. $\square$

Careful: as cardinals $\aleph_0 + 1 = \aleph_0$, but as ordinals $\omega + 1 \ne \omega$. The same symbol $+$ stands for two different operations.

## Rešeni primeri

### Example 1 (easier): which order is a well-ordering and which ordinal is it

For each order, find out whether it is a well-ordering and, if it is, its type: (a) $\mathbb N$ with the reverse order $0 > 1 > 2 > \dots$; (b) $\{1 - \frac1n ,\ n \ge 1\} \cup \{1\}$ with the usual order; (c) $\mathbb N \times \mathbb N$ lexicographically, $(a, b) < (c, d)$ if $a < c$ or ($a = c$ and $b < d$); this is how bundles of goods are ordered under lexicographic preferences.

**Podatki:** three orders (a), (b), (c), as described
**Iščemo:** whether they are well-orderings, and their types

:::formula
well-ordering: every non-empty subset has a least element; equivalently: there is no infinite decreasing sequence
:::

**Rešitev:**

1. (a) The sequence $0, 1, 2, \dots$ is strictly decreasing and infinite in this order, so this is not a well-ordering. (The whole set has no least element.)
2. (b) The elements $0 < \frac12 < \frac23 < \dots$ form a copy of $\omega$, and $1$ is greater than all of them. A non-empty subset that contains some $1 - \frac1n$ has a least one among them; the subset $\{1\}$ has $1$. The type is $\omega + 1$.
3. (c) For a fixed $a$ the pairs $(a, 0) < (a, 1) < \dots$ are a copy of $\omega$; the copies follow one another for $a = 0, 1, 2, \dots$, that is, $\omega$ times. The least element of a non-empty $S$: we take the least $a$ that occurs in $S$, and among the pairs with this $a$ the least $b$. The type is $\omega \cdot \omega$.
4. Answer: (a) is not a well-ordering; (b) is, of type $\omega + 1$; (c) is, of type $\omega \cdot \omega$. In (c) the consumer never “trades” one unit of the first good for any amount of the second, however large, so every decreasing sequence of bundles is finite, even though the bundle $(1, 0)$ has infinitely many bundles $(0, b)$ before it.

### Example 2: calculating with ordinals

Calculate and simplify: $1 + \omega$, $\omega + 1$, $2 \cdot \omega$, $\omega \cdot 2$, $(\omega + 1) \cdot 2$. Compare with the cardinal sums and products of the same cardinalities.

**Podatki:** the ordinals $1$, $2$, $\omega$, $\omega + 1$; the definitions of the sum and the product from Block 5
**Iščemo:** normal forms and cardinalities

:::formula
$\alpha \cdot (\beta + 1) = \alpha \cdot \beta + \alpha$; for a limit ordinal $\lambda$, $\alpha + \lambda = \sup_{\beta < \lambda}(\alpha + \beta)$; associativity of the sum
:::

**Rešitev:**

1. $1 + \omega = \sup_{n < \omega} (1 + n) = \sup\{1, 2, 3, \dots\} = \omega$.
2. $\omega + 1$ is the successor of $\omega$, larger than $\omega$.
3. $2 \cdot \omega = \sup_{n} (2 \cdot n) = \omega$: $\omega$ copies of a pair are again a single line without an end.
4. $\omega \cdot 2 = \omega \cdot 1 + \omega = \omega + \omega$: two lines one after the other.
5. $(\omega + 1) \cdot 2 = (\omega + 1) + (\omega + 1) = \omega + (1 + \omega) + 1 = \omega + \omega + 1 = \omega \cdot 2 + 1$ (associativity and step 1).
6. As cardinals, all these ordinals have cardinality $\aleph_0$: $1 + \aleph_0 = \aleph_0 + 1 = 2 \cdot \aleph_0 = \aleph_0 \cdot 2 = \aleph_0$.
7. Answer: $1 + \omega = \omega$, $\omega + 1 > \omega$, $2 \cdot \omega = \omega$, $\omega \cdot 2 = \omega + \omega$, $(\omega + 1) \cdot 2 = \omega \cdot 2 + 1$; all of them are countable.

### Example 3 (harder): how many price paths and demand models there are

An economist models: (a) a **price path** as a sequence of real prices $(p_0, p_1, p_2, \dots)$; (b) a **continuous demand function** $D\colon \mathbb R \to \mathbb R$; (c) an arbitrary function $\mathbb R \to \mathbb R$. Express the cardinality of each set in terms of $2^{\aleph_0}$ (the cardinality of $\mathbb R$) and order the cardinalities by size.

**Podatki:** $\lvert \mathbb R \rvert = 2^{\aleph_0}$ (the continuum $\mathfrak c$ from the lesson Cardinality of sets), $\lvert \mathbb N \rvert = \lvert \mathbb Q \rvert = \aleph_0$; a continuous function is determined by its values on $\mathbb Q$; the rules for powers from Block 6
**Iščemo:** $\lvert \mathbb R^{\mathbb N} \rvert$, $\lvert C(\mathbb R) \rvert$, $\lvert \mathbb R^{\mathbb R} \rvert$

:::formula
$(\kappa^\lambda)^\mu = \kappa^{\lambda \cdot \mu}$; for an infinite $\kappa$, $\kappa \cdot \kappa = \kappa$; Cantor: $2^\kappa > \kappa$
:::

**Rešitev:**

1. (a) $\lvert \mathbb R^{\mathbb N} \rvert = (2^{\aleph_0})^{\aleph_0} = 2^{\aleph_0 \cdot \aleph_0} = 2^{\aleph_0}$, because $\aleph_0 \cdot \aleph_0 = \aleph_0$.
2. (b) Lower bound: there are $2^{\aleph_0}$ constant functions, so $\lvert C(\mathbb R) \rvert \ge 2^{\aleph_0}$.
3. Upper bound: the map $D \mapsto D|_{\mathbb Q}$ is injective, because two continuous functions that agree on the dense set $\mathbb Q$ agree everywhere (the limit of a sequence of rational numbers). So $\lvert C(\mathbb R) \rvert \le \lvert \mathbb R^{\mathbb Q} \rvert = (2^{\aleph_0})^{\aleph_0} = 2^{\aleph_0}$.
4. By Cantor–Schröder–Bernstein, $\lvert C(\mathbb R) \rvert = 2^{\aleph_0}$.
5. (c) $\lvert \mathbb R^{\mathbb R} \rvert = (2^{\aleph_0})^{2^{\aleph_0}} = 2^{\aleph_0 \cdot 2^{\aleph_0}} = 2^{2^{\aleph_0}}$, because $\aleph_0 \cdot 2^{\aleph_0} = 2^{\aleph_0}$ (the Corollary of Hessenberg's theorem).
6. By Cantor, $2^{2^{\aleph_0}} > 2^{\aleph_0}$.
7. Answer: there are as many price paths as real numbers, $2^{\aleph_0}$, and just as many continuous demand functions; there are more functions $\mathbb R \to \mathbb R$ altogether, $2^{2^{\aleph_0}}$. So the requirement of continuity reduces the space of models to a cardinality that can be “parametrised” by a single real variable.

### Example 4: your turn – induction for $0 + \alpha = \alpha$

Use transfinite induction to prove that $0 + \alpha = \alpha$ for every ordinal $\alpha$ (using the recursive definition of the sum).

**Podatki:** the recursive definition of the sum from Block 5; the fact that for a limit ordinal $\lambda$, $\lambda = \sup_{\beta < \lambda} \beta$
**Iščemo:** a proof in three cases

:::formula
$\alpha + 0 = \alpha$, $\alpha + (\beta + 1) = (\alpha + \beta) + 1$, for a limit ordinal $\lambda$: $\alpha + \lambda = \sup_{\beta < \lambda}(\alpha + \beta)$
:::

**Rešitev:**

1. Base step: $0 + 0 = 0$ by the first rule.
2. Successor: if $0 + \alpha = \alpha$, then $0 + (\alpha + 1) = (0 + \alpha) + 1 = \alpha + 1$.
3. Complete the limit step.

:::premisli
How does the limit step go?
---
Let $\lambda$ be a limit ordinal and $0 + \beta = \beta$ for all $\beta < \lambda$. Then $0 + \lambda = \sup_{\beta < \lambda} (0 + \beta) = \sup_{\beta < \lambda} \beta = \lambda$, because a limit ordinal is the union (supremum) of all smaller ones. By transfinite induction the statement holds for all $\alpha$. Notice: the rule $\alpha + 0 = \alpha$ is a definition, while $0 + \alpha = \alpha$ is a theorem, because the sum is not commutative.
:::

## Pogoste napake

- **“The ordinal sum and the cardinal sum are the same.”** As cardinals $1 + \aleph_0 = \aleph_0 + 1 = \aleph_0$; as ordinals $1 + \omega = \omega$, while $\omega + 1$ is a larger ordinal. For ordinals the order matters.
- **“Every linear order with a least element is a well-ordering.”** The interval $[0, 1]$ has the least element $0$, but the subset $(0, 1]$ has none. *Every* non-empty subset must have a least element.
- **Induction without the limit step.** The base step and the successor step prove the statement only for finite ordinals; without the limit step we do not even reach $\omega$ (and hence not $\omega + 1$).
- **“$\omega \cdot 2$ and $2 \cdot \omega$ are equal.”** $2 \cdot \omega = \omega$ (infinitely many pairs), $\omega \cdot 2 = \omega + \omega$ (two lines). The product $\alpha \cdot \beta$ means $\beta$ copies of $\alpha$.
- **“Infinity times infinity is more.”** For an infinite cardinal $\kappa \cdot \kappa = \kappa$; only exponentiation gives a larger cardinality, $2^\kappa > \kappa$.

## Povzetek

- Well-ordering: linear, every non-empty subset has a least element; there are no infinite decreasing sequences.
- A strictly increasing $f\colon W \to W$ satisfies $f(x) \ge x$; so a well-ordering is not isomorphic to an initial segment, and the isomorphism is unique; well-orderings are comparable.
- Ordinal: a transitive set, well-ordered by $\in$; $\alpha + 1 = \alpha \cup \{\alpha\}$, $\omega$ is the first limit ordinal; every well-ordering is isomorphic to exactly one ordinal.
- Transfinite induction and recursion: base step, successor, limit.
- Ordinal sum and product: associative, non-commutative; $1 + \omega = \omega < \omega + 1$, $2 \cdot \omega = \omega < \omega \cdot 2$.
- Cardinal: an initial ordinal; $\kappa + \lambda$, $\kappa \cdot \lambda$, $\kappa^\lambda$ by means of the disjoint union, the product and functions; for infinite ones $\kappa + \lambda = \kappa \cdot \lambda = \max(\kappa, \lambda)$, $2^\kappa > \kappa$.

## Za izpit

You must be able to state:

- the definition of a well-ordering and the proof that there are no infinite decreasing sequences;
- the lemma on a strictly increasing map, with its proof and its corollaries;
- the definition of an ordinal, a successor and a limit ordinal, and the theorem on representatives;
- the theorem on transfinite induction, with its proof and the form with three cases;
- the definitions of the ordinal sum and product, and examples of non-commutativity;
- the definition of a cardinal and of cardinal arithmetic, Hessenberg's theorem and the corollary for the sum and the product.

### Task 1

(a) Simplify the ordinals $2 \cdot (\omega + 3)$ and $(\omega + 3) \cdot 2$. (b) Determine the cardinality of the set of all finite sequences of real numbers. (c) Determine the cardinality of the set of all well-orderings of $\mathbb N$ (each is a subset of $\mathbb N \times \mathbb N$).

**Rešitev:**

1. (a) We calculate the ordinal equations by the rules. Left distributivity $\alpha \cdot (\beta + \gamma) = \alpha \cdot \beta + \alpha \cdot \gamma$ holds: $2 \cdot (\omega + 3) = 2 \cdot \omega + 2 \cdot 3 = \omega + 6$.
2. $(\omega + 3) \cdot 2 = (\omega + 3) + (\omega + 3) = \omega + (3 + \omega) + 3 = \omega + \omega + 3 = \omega \cdot 2 + 3$, because $3 + \omega = \omega$. Right distributivity does not hold: $\omega \cdot 2 + 3 \cdot 2 = \omega \cdot 2 + 6$ is a different ordinal.
3. (b) The set of sequences of length $n$ is $\mathbb R^n$ with cardinality $(2^{\aleph_0})^n = 2^{\aleph_0 \cdot n} = 2^{\aleph_0}$ for $n \ge 1$ (and $1$ for $n = 0$).
4. The union over $n \in \mathbb N$: the cardinality is at most $\aleph_0 \cdot 2^{\aleph_0} = 2^{\aleph_0}$ and at least $\lvert \mathbb R^1 \rvert = 2^{\aleph_0}$, so it is $2^{\aleph_0}$.
5. (c) Upper bound: every order is a subset of $\mathbb N \times \mathbb N$, and there are $2^{\aleph_0 \cdot \aleph_0} = 2^{\aleph_0}$ of these.
6. Lower bound: to every permutation $\pi$ of the set $\mathbb N$ we assign the well-ordering “$x \prec y$ if $\pi(x) < \pi(y)$” (of type $\omega$); different permutations give different orders. There are $2^{\aleph_0}$ permutations: to every subset $S \subseteq \mathbb N$ we assign the permutation that swaps $2k$ and $2k + 1$ exactly for $k \in S$, and these are different.
7. Answer (ordinal equations): (a) $2 \cdot (\omega + 3) = \omega + 6$, $(\omega + 3) \cdot 2 = \omega \cdot 2 + 3$; (b) $2^{\aleph_0}$; (c) $2^{\aleph_0}$.

### Task 2

State precisely and prove the lemma on a strictly increasing map of a well-ordered set into itself. Deduce from it that (i) a well-ordered set is not isomorphic to any of its initial segments and (ii) there is at most one isomorphism between two well-ordered sets. Justify whether (ii) also holds for $(\mathbb Z, <)$.

**Rešitev:**

1. Lemma: $(W, <)$ well-ordered, $f\colon W \to W$ strictly increasing $\Rightarrow$ $f(x) \ge x$ for all $x$. Proof by contradiction, using the least element of the set $S = \{x ,\ f(x) < x\}$ as in Block 2.
2. (i) Let $f\colon W \to W_a$ be an isomorphism. As a map $W \to W$ it is strictly increasing, so $f(a) \ge a$. But $f(a) \in W_a$, so $f(a) < a$. A contradiction.
3. (ii) Let $f, g\colon A \to B$ be isomorphisms. Then $h = g^{-1} \circ f\colon A \to A$ is strictly increasing, so $h(x) \ge x$, and hence $f(x) \ge g(x)$ (apply $g$, which preserves the order).
4. Symmetrically $g(x) \ge f(x)$, so $f = g$.
5. For $(\mathbb Z, <)$ it does not hold: $x \mapsto x + 1$ and the identity are two different isomorphisms $\mathbb Z \to \mathbb Z$. The lemma fails because $x \mapsto x - 1$ is strictly increasing but $x - 1 < x$; in $\mathbb Z$ there is no least element on which the proof could rest.

## Drugače: Na sliki

Draw an ordinal as a line of strokes from left to right. The strokes crowd together towards the “end”, because there are infinitely many of them.

:::risba skica
opis: Four rows of vertical strokes that crowd together towards the right and end with three dots. Row ω: one cluster. Row ω + 1: one cluster and a single stroke to the right of it. Row 1 + ω: one stroke added at the front, the picture is the same as for ω. Row ω · 2: two clusters one after the other.
območje: 0; 0 .. 17; 8
napis: 0; 7 | ω | desno
napis: 0; 5 | ω + 1 | desno
napis: 0; 3 | 1 + ω | desno
napis: 0; 1 | ω · 2 | desno
črta: 4; 6,4 -> 4; 7,6
črta: 6,5; 6,4 -> 6,5; 7,6
črta: 8,38; 6,4 -> 8,38; 7,6
črta: 9,78; 6,4 -> 9,78; 7,6
črta: 10,84; 6,4 -> 10,84; 7,6
črta: 11,63; 6,4 -> 11,63; 7,6
črta: 12,22; 6,4 -> 12,22; 7,6
črta: 12,67; 6,4 -> 12,67; 7,6
napis: 13,5; 7 | …
črta: 4; 4,4 -> 4; 5,6
črta: 6,5; 4,4 -> 6,5; 5,6
črta: 8,38; 4,4 -> 8,38; 5,6
črta: 9,78; 4,4 -> 9,78; 5,6
črta: 10,84; 4,4 -> 10,84; 5,6
črta: 11,63; 4,4 -> 11,63; 5,6
črta: 12,22; 4,4 -> 12,22; 5,6
črta: 12,67; 4,4 -> 12,67; 5,6
napis: 13,5; 5 | …
črta: 15,5; 4,4 -> 15,5; 5,6 | oranžna debelo
črta: 4; 2,4 -> 4; 3,6 | oranžna debelo
črta: 4,8; 2,4 -> 4,8; 3,6
črta: 7,1; 2,4 -> 7,1; 3,6
črta: 8,82; 2,4 -> 8,82; 3,6
črta: 10,12; 2,4 -> 10,12; 3,6
črta: 11,09; 2,4 -> 11,09; 3,6
črta: 11,82; 2,4 -> 11,82; 3,6
črta: 12,36; 2,4 -> 12,36; 3,6
črta: 12,77; 2,4 -> 12,77; 3,6
napis: 13,5; 3 | …
črta: 4; 0,4 -> 4; 1,6
črta: 5,38; 0,4 -> 5,38; 1,6
črta: 6,41; 0,4 -> 6,41; 1,6
črta: 7,18; 0,4 -> 7,18; 1,6
črta: 7,76; 0,4 -> 7,76; 1,6
črta: 8,19; 0,4 -> 8,19; 1,6
črta: 8,52; 0,4 -> 8,52; 1,6
črta: 8,77; 0,4 -> 8,77; 1,6
napis: 9,5; 1 | …
črta: 10,5; 0,4 -> 10,5; 1,6
črta: 11,88; 0,4 -> 11,88; 1,6
črta: 12,91; 0,4 -> 12,91; 1,6
črta: 13,68; 0,4 -> 13,68; 1,6
črta: 14,26; 0,4 -> 14,26; 1,6
črta: 14,69; 0,4 -> 14,69; 1,6
črta: 15,02; 0,4 -> 15,02; 1,6
črta: 15,27; 0,4 -> 15,27; 1,6
napis: 16; 1 | …
:::

- $1 + \omega$: the stroke added at the start gets lost in the row, the picture is the same as $\omega$.
- $\omega + 1$: the stroke *after* the cluster stands alone; it has infinitely many elements before it, but it is not the successor of any natural number.
- $\omega \cdot 2$: two clusters one after the other. The element at the start of the second row is a limit element.

A cardinal counter sees only how many strokes there are; all four pictures have $\aleph_0$ strokes.

## Drugače: Uporaba v stroki

- **Game theory and economics.** Iterated elimination of dominated strategies in infinite games may need transfinitely many rounds; the proof that the procedure stops at some ordinal is a transfinite induction.
- **Computer science.** A proof that a program terminates often assigns to a state an ordinal that decreases with every step. Since a decreasing sequence of ordinals is not infinite, the program terminates. For expressions that expand while being simplified, a measure in the ordinals up to $\omega^\omega$ or higher is needed.
- **Mathematical logic.** Gentzen used transfinite induction up to the ordinal $\varepsilon_0$ to prove the consistency of Peano arithmetic; the “strength” of theories is measured with ordinals.
- **Optimisation and analysis.** The Cantor–Bendixson procedure of removing isolated points of a closed set runs over the ordinals; similar procedures appear in measure theory and in iterations that cannot be stopped in finitely many steps.

## Drugače: Bolj natančno

**Proof of Hessenberg's theorem (sketch).** On $\kappa \times \kappa$ we define an order: $(\alpha, \beta) \prec (\gamma, \delta)$ if $\max(\alpha, \beta) < \max(\gamma, \delta)$, or if the maxima are equal and $(\alpha, \beta)$ is lexicographically smaller. This is a well-ordering. Induction over the infinite cardinals: if $\kappa \cdot \kappa > \kappa$, its type has an initial segment of length $\kappa$ that is contained in some square $\gamma \times \gamma$ with $\lvert \gamma \rvert < \kappa$. If $\gamma$ is finite, $\gamma \times \gamma$ is finite; otherwise, by the induction hypothesis, $\lvert \gamma \times \gamma \rvert = \lvert \gamma \rvert < \kappa$. Both are contradictions.

**Cardinal numbers without the axiom of choice.** Without the axiom of choice, some sets are not equipotent to any ordinal; then $\lvert A \rvert$ is not necessarily a cardinal in the sense of this lesson, and not all cardinalities are comparable. The axiom of choice is equivalent to the statement that every set is well-orderable (Zermelo's theorem); this is covered in the next lesson.

## Preveri se

? Which picture corresponds to the ordinal $\omega + 2$?
- `| | | ||||…`
~ This is $\omega$: there are no elements after the cluster.
- `| | | | | ||||…`
~ Two elements before the line get lost in it: this is $2 + \omega = \omega$.
+ `| | | ||||…  | |`
- `| | |||…  | | |||…`
~ These are two lines one after the other, $\omega \cdot 2$.
> $\omega + 2$: a line of type $\omega$, followed by two more elements.

? How many rounds of iterated elimination (as an ordinal) are needed by a procedure that continues for three more rounds after all the natural-number rounds and then stops?
- $3$
~ Before these three rounds there are already infinitely many rounds.
- $\omega$
~ After the rounds $0, 1, 2, \dots$ the procedure is still running; three more rounds are needed.
+ $\omega + 3$
- $3 + \omega$
~ $3 + \omega = \omega$: three rounds at the start get lost in the infinite line; here, however, they come after it.
> First $\omega$ rounds, then another $3$: the ordinal $\omega + 3$; as a cardinal, there are $\aleph_0$ rounds.

? Why does transfinite induction need a separate limit step?
- Because limit ordinals are not well-ordered.
~ Every ordinal is well-ordered by $\in$, including limit ordinals.
+ Because a limit ordinal is not a successor, so we cannot reach it by a step $\alpha \to \alpha + 1$.
- Because the least element principle does not hold for limit ordinals.
~ The principle holds for every ordinal; the proof of induction rests on exactly this.
- Because limit ordinals are uncountable.
~ $\omega$ and $\omega \cdot 2$ are limit ordinals and countable.
> The base step and the successor step reach only $0, 1, 2, \dots$; only the limit step takes us to $\omega$ (and so to $\omega + 1$, $\omega \cdot 2$ and beyond).

? For which cardinals $\kappa$ and $\lambda$ do $\kappa + \lambda = 2^{\aleph_0}$ and $\kappa \cdot \lambda = 2^{\aleph_0}$ hold?
- $\kappa = \lambda = \aleph_0$
~ The sum and the product of two countably infinite cardinals are $\aleph_0$.
+ $\kappa = 2^{\aleph_0}$, $\lambda = \aleph_0$
- $\kappa = 2^{\aleph_0}$, $\lambda = 0$
~ The product with $0$ is $0$, although the sum is indeed $2^{\aleph_0}$.
- $\kappa = 2$, $\lambda = \aleph_0$
~ $2 + \aleph_0 = 2 \cdot \aleph_0 = \aleph_0$; the power $2^{\aleph_0}$ is not a product.
> For non-zero cardinals of which at least one is infinite, the sum and the product are equal to the larger one: $\max(2^{\aleph_0}, \aleph_0) = 2^{\aleph_0}$.

? An optimisation algorithm assigns to every state an ordinal smaller than $\omega \cdot 2$ and strictly decreases this ordinal at every step. What can you conclude?
- The algorithm can run forever, because there are infinitely many ordinals.
~ There are indeed infinitely many ordinals below $\omega \cdot 2$, but a decreasing sequence in a well-ordering is always finite.
- The algorithm makes at most $\omega \cdot 2$ steps, that is, infinitely many.
~ The number of steps is always finite; there is, however, no uniform bound on the *number* of steps, it depends on the initial state.
+ The algorithm always stops after finitely many steps.
- We cannot conclude anything about termination, because $\omega \cdot 2$ is not a cardinal.
~ The conclusion needs only a well-ordering, not cardinals.
> A decreasing sequence of ordinals is finite (there are no infinite decreasing sequences in a well-ordering).

:::simboli
\alpha, \beta, \gamma, \delta | ordinal numbers | | | 
\lambda | limit ordinal or cardinal | | | in Block 6, a cardinal
\omega | smallest infinite ordinal | | | $\omega = \{0, 1, 2, \dots\}$
\kappa | cardinal number | | | 
\mu | cardinal number | | | 
A, B | sets with cardinalities $\kappa$ and $\lambda$ | | | 
n | natural number | | | 
:::
