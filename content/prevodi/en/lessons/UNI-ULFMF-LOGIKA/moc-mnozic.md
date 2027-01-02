---
izvirnik: dcc32a0073eb
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A group of students is in a lecture theatre. Are there as many seats as students? You do not need to count. Ask everyone to sit down. If everyone has their own seat and no seat is empty, the numbers are equal.

For finite sets this works just like counting. For infinite sets counting fails, but sitting on seats does not. In this way we can compare $\mathbb{N}$, $\mathbb{Z}$, $\mathbb{Q}$ and $\mathbb{R}$. The answer is surprising: there are as many natural numbers as fractions, but there are substantially more real numbers. So infinities come in different sizes.

This is not just a curiosity. You need the distinction between countable and uncountable sets in analysis (sequences, series), probability (discrete and continuous distributions) and computer science (there are countably many programs, but uncountably many functions $\mathbb{N} \to \{0, 1\}$, so non-computable functions exist).

## Razlaga

**1. Sets of equal cardinality.** “Every student on their own seat, no seat empty” is exactly a **bijection**, which you know from relations and functions: a function that is injective (it maps different elements to different elements) and surjective (it hits every element of the codomain). The sets $A$ and $B$ have **equal cardinality** (are equinumerous), $A \sim B$ or $|A| = |B|$, if there is some bijection $f\colon A \to B$.

Pay attention to the word *some*. For $A \sim B$ a single bijection is sufficient. To show that two sets do not have equal cardinality, you must show that **no** function is a bijection.

**2. Finite sets.** The set $A$ has $n$ elements, $|A| = n$, if $A \sim \{1, 2, \dots, n\}$. Counting “one, two, three” is exactly such a bijection. Here what you already know holds: a proper subset has fewer elements.

**3. The first surprise.** Let $\mathbb{N} = \{1, 2, 3, \dots\}$ and let $S = \{2, 4, 6, \dots\}$ be the set of even numbers. The function $f(n) = 2n$ is a bijection $\mathbb{N} \to S$: from $2n = 2m$ it follows that $n = m$, and every even number $2k$ is $f(k)$. So $S \sim \mathbb{N}$, although $S$ is a proper subset of $\mathbb{N}$. For infinite sets “the part is smaller than the whole” no longer holds.

:::premisli
Does $\mathbb{Z}$ have the same cardinality as $\mathbb{N}$? Make a prediction before you read on. Hint: you would have to put the numbers in a queue in which each one gets its turn.
---
Yes. The queue $0, 1, -1, 2, -2, 3, -3, \dots$ includes every integer exactly once. The queue $0, 1, 2, 3, \dots$ followed by the negative numbers would not work: we would never get to the negative numbers.
:::

**4. Countable sets.** The set $A$ is **countably infinite** if $A \sim \mathbb{N}$. We denote the cardinality of $\mathbb{N}$ by $\aleph_0$ (aleph-null). A set is **countable** if it is finite or countably infinite. Equivalently (for non-empty $A$): we can write its elements as a sequence $a_1, a_2, a_3, \dots$ in which each one appears; repetitions are allowed. If $A$ is infinite, we leave out the repetitions and the bijection is simply $n \mapsto a_n$.

For $\mathbb{Z}$ the sequence from the thinking question is given by the formula:

$$f(n) = \begin{cases} \dfrac{n}{2}, & n \text{ even},\\[2mm] -\dfrac{n-1}{2}, & n \text{ odd}. \end{cases}$$

| $n$ odd | $f(n)$ | $n$ even | $f(n)$ |
|---|---|---|---|
| $1$ | $0$ | $2$ | $1$ |
| $3$ | $-1$ | $4$ | $2$ |
| $5$ | $-2$ | $6$ | $3$ |
| $7$ | $-3$ | $8$ | $4$ |

**5. Pairs and fractions.** $\mathbb{N} \times \mathbb{N}$ is also countable. Arrange the pairs in an infinite table: row $m$, column $n$. Then walk along the diagonals on which $m + n$ is constant:

$$(1{,}1),\ (1{,}2), (2{,}1),\ (1{,}3), (2{,}2), (3{,}1),\ \dots$$

The diagonal $m + n = s$ has $s - 1$ pairs, so every pair gets its turn after finitely many steps. A fraction $\frac{m}{n}$ is determined by the pair $(m, n)$, so there are at most countably many positive rational numbers. Repetitions such as $\frac{1}{2} = \frac{2}{4}$ are simply skipped. With the same trick as for $\mathbb{Z}$ we add $0$ and the negative ones. So $\mathbb{Q}$ is countable, although between any two fractions there are infinitely many others.

The key: the sequence does not have to follow size. We may list the fractions in a “strange” order.

**6. Useful rules.**

- Every subset of a countable set is countable.
- If $A$ and $B$ are countable, then $A \cup B$ and $A \times B$ are also countable. A union of countably many countable sets is countable too.
- If $A \subseteq B$ and $A$ is uncountable, then $B$ is also uncountable.

**7. Uncountable sets.** A set is **uncountable** if it is not countable. Cantor proved that the interval $(0, 1)$ is an uncountable set. The proof is by contradiction.

Suppose that all the numbers in $(0, 1)$ are in the sequence $a_1, a_2, a_3, \dots$, written as decimals. We construct a number $x = 0{,}x_1 x_2 x_3 \ldots$ by the rule: $x_k = 4$ if the $k$-th decimal digit of the number $a_k$ equals $5$, otherwise $x_k = 5$.

| $k$ | $a_k$ | $k$-th decimal digit of $a_k$ | $x_k$ |
|---|---|---|---|
| $1$ | $0{,}\mathbf{3}141\ldots$ | $3$ | $5$ |
| $2$ | $0.2\mathbf{5}00\ldots$ | $5$ | $4$ |
| $3$ | $0.71\mathbf{4}2\ldots$ | $4$ | $5$ |
| $4$ | $0.123\mathbf{4}\ldots$ | $4$ | $5$ |

We obtain $x = 0.5455\ldots$. The number $x$ differs from $a_k$ in the $k$-th decimal digit, so $x \neq a_k$ for every $k$. But $x \in (0, 1)$, so it should be on the list. Contradiction: no sequence includes all the numbers in $(0, 1)$. We choose the digits $4$ and $5$ to avoid double representations such as $0.0999\ldots = 0.1$.

Since $(0, 1) \subseteq \mathbb{R}$, $\mathbb{R}$ is also uncountable. The cardinality of $\mathbb{R}$ is called the **cardinality of the continuum** and is denoted by $\mathfrak{c}$.

:::premisli
Why can we not use the same diagonal argument for the rational numbers in $(0, 1)$ and so “prove” that $\mathbb{Q}$ is uncountable?
---
Nothing guarantees that the constructed $x$ is a recurring decimal and therefore rational. If the list contains all the fractions in $(0, 1)$, then $x$ is simply irrational: no fraction is missing from the list, only an irrational number. There is no contradiction.
:::

**8. Comparing cardinalities.** We write $|A| \le |B|$ if there is an injection $A \to B$. The Cantor–Schröder–Bernstein theorem says: from $|A| \le |B|$ and $|B| \le |A|$ it follows that $|A| = |B|$. So we do not always need to construct a bijection; two injections are sufficient.

## Rešeni primeri

### Example 1 (easier): multiples of 3

Show that the set $T = \{3, 6, 9, \dots\}$ is countably infinite. Which natural number is mapped to $51$?

**Podatki:** $T = \{3k ,\ k \in \mathbb{N}\}$, $\mathbb{N} = \{1, 2, 3, \dots\}$, target element $51$
**Iščemo:** a bijection $f\colon \mathbb{N} \to T$ and the $n$ for which $f(n) = 51$

:::formula
$A$ is countably infinite $\iff$ there is a bijection $\mathbb{N} \to A$. Proposal: $f(n) = 3n$.
:::

**Rešitev:**

1. Injectivity: from $f(n) = f(m)$ it follows that $3n = 3m$, so $n = m$.
2. Surjectivity: every element of $T$ is of the form $3k$ with $k \in \mathbb{N}$, and $f(k) = 3k$.
3. So $f$ is a bijection and $T \sim \mathbb{N}$.
4. From $3n = 51$ we obtain $n = 17$; check: $3 \cdot 17 = 51$.
5. Answer: $T$ is countably infinite; the number mapped to $51$ is $17$.

### Example 2: two intervals

Show that the intervals $(0, 1)$ and $(2, 5)$ have equal cardinality. Where is $0.2$ mapped, and which number is mapped to $4.1$? Is $(2, 5)$ countable?

**Podatki:** the intervals $(0, 1)$ and $(2, 5)$; the points $x = 0.2$ and $y = 4.1$; $(0, 1)$ is uncountable
**Iščemo:** a bijection $f\colon (0, 1) \to (2, 5)$, $f(0.2)$, $f^{-1}(4.1)$ and whether $(2, 5)$ is countable

:::formula
The linear function that sends the endpoint $0$ to $2$ and $1$ to $5$: $f(x) = 3x + 2$, inverse $f^{-1}(y) = \dfrac{y - 2}{3}$.
:::

**Rešitev:**

1. If $0 < x < 1$, then $2 < 3x + 2 < 5$, so $f$ does map into $(2, 5)$.
2. Injectivity: from $3x + 2 = 3x' + 2$ it follows that $x = x'$.
3. Surjectivity: for $y \in (2, 5)$ we have $x = \frac{y - 2}{3} \in (0, 1)$ and $f(x) = y$.
4. $f(0.2) = 3 \cdot 0.2 + 2 = 2.6$.
5. $f^{-1}(4.1) = \dfrac{4.1 - 2}{3} = 0.7$.
6. Since $(2, 5) \sim (0, 1)$ and $(0, 1)$ is uncountable, $(2, 5)$ is also uncountable. If $(2, 5)$ were countable, composing its enumeration with $f^{-1}$ would also enumerate $(0, 1)$.
7. Answer: the intervals have equal cardinality, with the bijection $f(x) = 3x + 2$; $f(0.2) = 2.6$, the number mapped to $4.1$ is $0.7$; $(2, 5)$ is uncountable.

### Example 3 (harder): counting pairs diagonally

We enumerate the pairs in $\mathbb{N} \times \mathbb{N}$ along the diagonals $m + n = 2, 3, 4, \dots$, on each diagonal in order of increasing $m$. In which position is the pair $(3, 4)$? Which pair is in position $20$?

**Podatki:** the order $(1{,}1),\ (1{,}2), (2{,}1),\ (1{,}3), (2{,}2), (3{,}1),\ \dots$; the pair $(3, 4)$; the position $20$
**Iščemo:** the position of the pair $(3, 4)$ and the pair in position $20$

:::formula
The diagonal $s = m + n$ has $s - 1$ pairs. Before it there are $1 + 2 + \dots + (s - 2) = \dfrac{(s-2)(s-1)}{2}$ pairs, so the position of the pair is
$$\pi(m, n) = \frac{(m+n-2)(m+n-1)}{2} + m.$$
:::

**Rešitev:**

1. For $(3, 4)$ we have $s = 7$. Before the diagonal there are $\frac{5 \cdot 6}{2} = 15$ pairs.
2. On the diagonal the pair is third, because $m = 3$. Position: $15 + 3 = 18$.
3. The reverse question: how many pairs are there before the diagonal $s$? For $s = 7$ it is $15$, for $s = 8$ it is $\frac{6 \cdot 7}{2} = 21$.
4. Since $15 < 20 \le 21$, position $20$ is on the diagonal $s = 7$.
5. On it, this is the pair in place $20 - 15 = 5$, so $m = 5$ and $n = 7 - 5 = 2$.
6. Check with the formula: $\pi(5, 2) = 15 + 5 = 20$.
7. Answer: the pair $(3, 4)$ is in position $18$, and the pair in position $20$ is $(5, 2)$. Since every pair gets exactly one finite position and every position is occupied, $\pi$ is a bijection and $\mathbb{N} \times \mathbb{N} \sim \mathbb{N}$.

### Example 4: your turn

Prove that the set of irrational numbers $\mathbb{I} = \mathbb{R} \setminus \mathbb{Q}$ is uncountable.

**Podatki:** $\mathbb{Q}$ is countable, $\mathbb{R}$ is uncountable, $\mathbb{R} = \mathbb{Q} \cup \mathbb{I}$
**Iščemo:** a proof that $\mathbb{I}$ is not countable

:::formula
The union of two countable sets is countable. Proof by contradiction: assume the opposite.
:::

**Rešitev:**

1. Assume the opposite: $\mathbb{I}$ is countable.
2. We know that $\mathbb{Q}$ is countable and that $\mathbb{R} = \mathbb{Q} \cup \mathbb{I}$.
3. Finish it yourself: what follows for $\mathbb{R}$, and why is this a contradiction?

:::premisli
How does the proof end?
---
As a union of two countable sets, $\mathbb{R}$ would be countable. This contradicts Cantor's theorem that $\mathbb{R}$ is uncountable. So $\mathbb{I}$ is uncountable: there are “more” irrational numbers than rational ones.
:::

## Pogoste napake

- **“Infinite is infinite.”** Wrong reasoning: all infinite sets are the same size. The diagonal argument shows that $\mathbb{R}$ does not have the same cardinality as $\mathbb{N}$. Correction: for infinite sets always ask whether there is a bijection with $\mathbb{N}$.
- **“A proper subset has fewer elements.”** If you reason like this, you think that there are half as many even numbers as natural numbers. This holds only for finite sets. Correction: compare using a bijection, not inclusion; $f(n) = 2n$ is a bijection $\mathbb{N} \to S$.
- **“This function is not a bijection, so the sets do not have equal cardinality.”** The function $g(n) = n$ from $\mathbb{N}$ to $\mathbb{Z}$ is not surjective, but $\mathbb{Z} \sim \mathbb{N}$. One failed attempt proves nothing. Correction: for $|A| \ne |B|$ you must rule out **all** functions, as in the diagonal argument.
- **“$\mathbb{Q}$ is dense, so it is not countable.”** Between any two fractions there are infinitely many fractions and there is no “next” one. But a sequence does not have to follow size. Correction: enumerate the pairs $(m, n)$ along the diagonals.
- **“I add the new number $x$ to the list and it is complete again.”** The diagonal argument works for **every** list, including the corrected one. Correction: the proof shows that no sequence includes all the numbers, not just one particular sequence.

## Povzetek

- $A \sim B$ (equal cardinality) if there is a bijection $A \to B$. For $A \not\sim B$ you must rule out all functions.
- Countably infinite: $A \sim \mathbb{N}$, cardinality $\aleph_0$; countable = finite or countably infinite = the elements can be listed as a sequence.
- Countable: the set of even numbers, $\mathbb{Z}$ ($0, 1, -1, 2, -2, \dots$), $\mathbb{N} \times \mathbb{N}$ (diagonals), $\mathbb{Q}$. A subset, a finite union and a product of countable sets are countable.
- Uncountable: $(0, 1)$ (Cantor's diagonal argument), $\mathbb{R}$, every interval $(a, b)$, the irrational numbers; the cardinality of $\mathbb{R}$ is that of the continuum, $\mathfrak{c}$.
- An infinite set can have the same cardinality as a proper subset of itself.
- $|A| \le |B|$ means an injection $A \to B$; from $|A| \le |B|$ and $|B| \le |A|$ it follows that $|A| = |B|$.

## Za izpit

You must be able to state:
- the definitions: sets of equal cardinality, a finite, countably infinite, countable and uncountable set, the cardinalities $\aleph_0$ and $\mathfrak{c}$;
- the proofs that $\mathbb{Z}$, $\mathbb{N} \times \mathbb{N}$ and $\mathbb{Q}$ are countable (listing as a sequence, diagonal counting with the formula for $\pi$);
- Cantor's diagonal argument for the uncountability of $(0, 1)$, including why we choose the digits $4$ and $5$ and why the argument does not work for $\mathbb{Q}$;
- the rules for countability: subset, union (also of countably many sets), product; a superset of an uncountable set is uncountable;
- the definition of $|A| \le |B|$ and the Cantor–Schröder–Bernstein theorem;
- Cantor's theorem $|A| < |\mathcal{P}(A)|$ with proof (the set $D = \{a \in A ,\ a \notin f(a)\}$).

### Task 1

Let $f\colon \mathbb{N} \to \mathbb{Z}$ be the bijection from the explanation ($f(n) = \frac{n}{2}$ for even $n$, $f(n) = -\frac{n-1}{2}$ for odd $n$) and $\pi$ the diagonal counting of pairs, $\pi(m, n) = \frac{(m+n-2)(m+n-1)}{2} + m$. (a) Write the inverse $g = f^{-1}\colon \mathbb{Z} \to \mathbb{N}$ as a formula. (b) Justify that $F(a, b) = \pi(g(a), g(b))$ is a bijection $\mathbb{Z} \times \mathbb{Z} \to \mathbb{N}$. (c) Calculate $F(-3, 2)$. (d) Which pair $(a, b) \in \mathbb{Z} \times \mathbb{Z}$ is in position $100$?

**Rešitev:**

1. Inverse: the positive numbers are the images of even $n$; from $z = \frac{n}{2}$ we obtain $n = 2z$. The number $0$ and the negative numbers are the images of odd $n$; from $z = -\frac{n-1}{2}$ we obtain $n = 1 - 2z$. So $g(z) = 2z$ for $z > 0$ and $g(z) = 1 - 2z$ for $z \le 0$. Check: $g(0) = 1$, $g(1) = 2$, $g(-1) = 3$.
2. Since $g$ is a bijection, $(a, b) \mapsto (g(a), g(b))$ is also a bijection $\mathbb{Z} \times \mathbb{Z} \to \mathbb{N} \times \mathbb{N}$; its inverse is $(m, n) \mapsto (f(m), f(n))$. The function $\pi$ is a bijection $\mathbb{N} \times \mathbb{N} \to \mathbb{N}$ (Example 3). The composition of two bijections is a bijection, so $F$ is a bijection and $\mathbb{Z} \times \mathbb{Z} \sim \mathbb{N}$.
3. $g(-3) = 1 - 2 \cdot (-3) = 7$ and $g(2) = 2 \cdot 2 = 4$.
4. The pair $(7, 4)$ lies on the diagonal $s = 11$. Before it there are $\frac{9 \cdot 10}{2} = 45$ pairs, so $F(-3, 2) = 45 + 7 = 52$.
5. Position $100$: before the diagonal $s = 15$ there are $\frac{13 \cdot 14}{2} = 91$ pairs, before the diagonal $s = 16$ there are $\frac{14 \cdot 15}{2} = 105$. Since $91 < 100 \le 105$, position $100$ is on the diagonal $s = 15$.
6. On it, this is the pair in place $100 - 91 = 9$, so $m = 9$ and $n = 15 - 9 = 6$.
7. Back to $\mathbb{Z}$: $a = f(9) = -\frac{9 - 1}{2} = -4$ and $b = f(6) = \frac{6}{2} = 3$.
8. Check: $g(-4) = 1 + 8 = 9$, $g(3) = 6$ and $\pi(9, 6) = 91 + 9 = 100$.
9. Answer: $g(z) = 2z$ for $z > 0$, $g(z) = 1 - 2z$ for $z \le 0$; $F(-3, 2) = 52$; the pair in position $100$ is $(-4, 3)$.

### Task 2

Construct a bijection $h\colon [0, 1] \to (0, 1)$, given by an explicit rule, and prove that it is a bijection. Where are $0$, $1$, $\frac{1}{5}$ and $0.3$ mapped? Which number is mapped to $\frac{1}{4}$?

**Rešitev:**

1. The difficulty is the endpoints $0$ and $1$, which are not in $(0, 1)$. We use a shift as in the bijection $n \mapsto n + 1$: we choose a sequence of distinct points $c_1 = 0$, $c_2 = 1$, $c_3 = \frac{1}{2}$, $c_4 = \frac{1}{3}$, …, that is, $c_k = \frac{1}{k-1}$ for $k \ge 2$, and shift it by two places.
2. The rule: $h(c_k) = c_{k+2}$, that is, $h(0) = \frac{1}{2}$ and $h\!\left(\frac{1}{n}\right) = \frac{1}{n+2}$ for $n \in \mathbb{N}$; for all other $x$ we have $h(x) = x$.
3. It maps into $(0, 1)$: the points $c_k$ go to $c_3, c_4, \dots$, which are in $(0, 1)$; the other points of $[0, 1]$ are not endpoints and stay where they are.
4. Injectivity: on the sequence, $k \mapsto k + 2$ is injective and the terms are distinct; outside the sequence $h$ is the identity; a point of the sequence is mapped into the sequence, while a point outside it stays outside, so their images cannot coincide.
5. Surjectivity: let $y \in (0, 1)$. If $y = c_k$, then $k \ge 3$ and $y = h(c_{k-2})$. Otherwise $y = h(y)$.
6. Values: $h(0) = \frac{1}{2}$, $h(1) = \frac{1}{3}$, $h\!\left(\frac{1}{5}\right) = \frac{1}{7}$. The number $0.3 = \frac{3}{10}$ is not of the form $\frac{1}{n}$, so $h(0.3) = 0.3$.
7. From $\frac{1}{n+2} = \frac{1}{4}$ it follows that $n = 2$: the number mapped to $\frac{1}{4}$ is $\frac{1}{2}$.
8. Answer: $h$ is a bijection, so $[0, 1] \sim (0, 1)$; $h(0) = \frac{1}{2}$, $h(1) = \frac{1}{3}$, $h\!\left(\frac{1}{5}\right) = \frac{1}{7}$, $h(0.3) = 0.3$, the number mapped to $\frac{1}{4}$ is $\frac{1}{2}$. The Cantor–Schröder–Bernstein theorem would give only the existence of a bijection, not a rule.

### Task 3

Let $\mathcal{F}$ be the set of all finite subsets of $\mathbb{N}$ and $\mathcal{N}$ the set of all infinite subsets of $\mathbb{N}$. Justify whether $\mathcal{F}$ and $\mathcal{N}$ are countable. Do not take the uncountability of $\mathcal{P}(\mathbb{N})$ for granted; prove it.

**Rešitev:**

1. $\mathcal{F}$ is countable. For $n \in \mathbb{N}$ let $\mathcal{F}_n$ be the set of all subsets of the set $\{1, 2, \dots, n\}$. It is finite; it has $2^n$ elements.
2. Every finite $B \subseteq \mathbb{N}$ is empty or has a greatest element $n$, so $B \in \mathcal{F}_n$ for some $n$. So $\mathcal{F} = \mathcal{F}_1 \cup \mathcal{F}_2 \cup \dots$ is a union of countably many finite (and therefore countable) sets and is countable. Since it contains all the singletons $\{n\}$, it is infinite, and therefore countably infinite.
3. $\mathcal{P}(\mathbb{N})$ is uncountable. Suppose that $B_1, B_2, B_3, \dots$ is a sequence in which every subset of $\mathbb{N}$ appears. Let $D = \{n \in \mathbb{N} ,\ n \notin B_n\}$.
4. For every $k$ the following holds: $k \in D$ if and only if $k \notin B_k$. So the sets $D$ and $B_k$ differ in the element $k$, and therefore $D \ne B_k$ for every $k$. But $D \subseteq \mathbb{N}$, a contradiction. There is no such sequence.
5. $\mathcal{N}$ is uncountable. We have $\mathcal{P}(\mathbb{N}) = \mathcal{F} \cup \mathcal{N}$. If $\mathcal{N}$ were countable, $\mathcal{P}(\mathbb{N})$ would be a union of two countable sets and therefore countable, which contradicts step 4.
6. Answer: $\mathcal{F}$ is countably infinite, $\mathcal{N}$ is uncountable. The reasoning is the same as for $\mathbb{R} = \mathbb{Q} \cup \mathbb{I}$: if we take a countable set away from an uncountable one, an uncountable set remains.

## Drugače: Uporaba v stroki

**Measure theory and probability.** A countable set has length (Lebesgue measure) $0$. List the rational numbers in $[0, 1]$ as $q_1, q_2, \dots$ and cover $q_k$ with an interval of length $\frac{\varepsilon}{2^k}$. The total length is at most $\frac{\varepsilon}{2} + \frac{\varepsilon}{4} + \dots = \varepsilon$; for $\varepsilon = 0.01$ you cover all the fractions with intervals of total length at most $0.01$. That is why a randomly chosen number in $[0, 1]$ is irrational with probability $1$. Probability is additive only for countably many events: you specify a discrete distribution by the probabilities of individual points, whereas in a continuous one every point has probability $0$ and you need a density.

**Computer science.** A program is a finite string of characters from a finite alphabet. There are $2^n$ strings of length $n$ made of two characters, so there are countably many strings in total. But there are uncountably many functions $\mathbb{N} \to \{0, 1\}$ (diagonal argument), so most of them are not computed by any program at all. Turing also uses a diagonal argument to prove that the halting problem is undecidable.

**Number theory.** There are countably many polynomials with integer coefficients and each non-zero one has finitely many zeros, so there are countably many algebraic numbers. Since $\mathbb{R}$ is uncountable, transcendental numbers exist and there are uncountably many of them; this is how Cantor proved their existence in 1874 without writing down a single one.

## Drugače: Korak za korakom s številkami

How to show that a set $A$ is countable:

1. Try to put the elements in a queue $a_1, a_2, a_3, \dots$ in which each one appears.
2. If $A$ is “two-sided” (like $\mathbb{Z}$), alternate the sides: $0, 1, -1, 2, -2, \dots$
3. If the elements are determined by two natural numbers (pairs, fractions), walk along the diagonals $m + n = 2, 3, 4, \dots$
4. Check with numbers: in the queue for $\mathbb{Z}$ we have $f(7) = -\frac{7 - 1}{2} = -3$, for pairs we have $\pi(2, 3) = \frac{3 \cdot 4}{2} + 2 = 8$. Always check a formula on a small case, e.g. $\pi(1, 1) = 1$.
5. Or use the rules: a subset, a union or a product of countable sets is countable.

How to show that $A$ is uncountable:

1. Find an uncountable subset (e.g. an interval) or a bijection with $(0, 1)$.
2. Or directly: take an arbitrary list and construct an element that is not on the list (diagonal argument).

## Drugače: Bolj natančno

**Cantor's theorem.** For every set $A$ we have $|A| < |\mathcal{P}(A)|$. The injection $a \mapsto \{a\}$ gives $|A| \le |\mathcal{P}(A)|$. Suppose that $f\colon A \to \mathcal{P}(A)$ is surjective. Let $D = \{a \in A ,\ a \notin f(a)\}$. Since $f$ is surjective, $D = f(d)$ for some $d$. If $d \in D$, then by the definition of $D$ we have $d \notin f(d) = D$. If $d \notin D$, then $d \in f(d) = D$. Both are contradictions, so there is no surjection.

Consequence: $\aleph_0 = |\mathbb{N}| < |\mathcal{P}(\mathbb{N})| < |\mathcal{P}(\mathcal{P}(\mathbb{N}))| < \dots$ There is no end to infinities. We have $|\mathcal{P}(\mathbb{N})| = \mathfrak{c}$: we write a subset $B \subseteq \mathbb{N}$ as a sequence of zeros and ones ($1$ in the $n$-th place if $n \in B$).

**Dedekind infinity.** A set is infinite if and only if it has the same cardinality as some proper subset of itself (assuming the axiom of choice). Example: $\mathbb{N} \sim \mathbb{N} \setminus \{1\}$ via $n \mapsto n + 1$.

**Cantor–Schröder–Bernstein.** From injections $A \to B$ and $B \to A$ a bijection $A \to B$ follows. Example: $[0, 1) \sim (0, 1)$, because $x \mapsto \frac{x + 1}{2}$ maps $[0, 1)$ injectively into $(0, 1)$, and the identity maps $(0, 1)$ into $[0, 1)$.

**The continuum hypothesis.** Is there a set $A$ with $\aleph_0 < |A| < \mathfrak{c}$? Gödel and Cohen showed that in ordinary set theory (ZFC) this can be neither proved nor disproved.

## Preveri se

? When is a set $A$ countably infinite?
- When it has infinitely many elements.
~ $\mathbb{R}$ also has infinitely many elements, but it is not countable. Being infinite does not yet mean being countable.
+ When there is a bijection $\mathbb{N} \to A$.
- When there is an injection $A \to \mathbb{R}$.
~ $\mathbb{R}$ itself also has an injection into $\mathbb{R}$ (the identity). You must compare with $\mathbb{N}$.
> Countably infinite means having the same cardinality as $\mathbb{N}$, that is, $A \sim \mathbb{N}$. We can list the elements as a sequence $a_1, a_2, \dots$

? What is true of the set of even natural numbers $S$ and of $\mathbb{N}$?
- $|S| < |\mathbb{N}|$, because $S$ is a proper subset of $\mathbb{N}$.
~ “The part is smaller than the whole” holds only for finite sets. For infinite ones we compare using a bijection.
- $|S| = \frac{1}{2} |\mathbb{N}|$, because every second number is even.
~ Half of an infinite cardinality is not defined. The density of the even numbers says nothing about cardinality.
+ $|S| = |\mathbb{N}|$, because $f(n) = 2n$ is a bijection.
> $f(n) = 2n$ is injective and hits every even number, so $S \sim \mathbb{N}$.

? Why is $\mathbb{Q}$ countable, although between any two fractions there are infinitely many others?
- It is not countable, because a fraction has no next fraction.
~ A sequence does not have to follow size. We can list the fractions in a different order.
+ Because we can list them along the diagonals of the table of pairs $(m, n)$, not by size.
- Because $\mathbb{Q}$ is a subset of $\mathbb{R}$.
~ A subset of an uncountable set can be uncountable (e.g. an interval). Countability does not follow from $\mathbb{Q} \subseteq \mathbb{R}$.
> A fraction $\frac{m}{n}$ corresponds to the pair $(m, n)$, and the pairs $\mathbb{N} \times \mathbb{N}$ are countable (diagonal counting). Density is not an obstacle.

? We enumerate the pairs in $\mathbb{N} \times \mathbb{N}$ along the diagonals $m + n = 2, 3, \dots$, on each diagonal in order of increasing $m$. In which position is the pair $(2, 3)$?
- $5$
~ This is $m + n$, the number of the diagonal, not the position. Before the diagonal $5$ there are already $1 + 2 + 3 = 6$ pairs.
- $6$
~ This is the number of pairs before the diagonal $m + n = 5$. You still have to add $m = 2$.
+ $8$
- $9$
~ On the diagonal you counted by $n$ instead of by $m$: the pair $(2, 3)$ is second, not third.
> Before the diagonal $s = 5$ there are $\frac{3 \cdot 4}{2} = 6$ pairs, and on the diagonal $(2, 3)$ is second: $6 + 2 = 8$.

? Which function is a bijection from $(0, 1)$ onto $(-1, 3)$?
- $f(x) = 4x$
~ This maps onto $(0, 4)$. The endpoints must be mapped to $-1$ and $3$.
- $f(x) = 3x - 1$
~ This maps onto $(-1, 2)$, so it is not surjective. The length of the target interval is $4$, not $3$.
+ $f(x) = 4x - 1$
> $f(0) = -1$ and $f(1) = 3$; a linear function with a positive gradient is injective and hits every point in between, so it is a bijection $(0, 1) \to (-1, 3)$.

:::simboli
f | bijection | | | f⁻¹ is its inverse
A | set
m, n | natural numbers | | | in the table of pairs m is the row, n the column
\pi | position number of the pair (m, n) | \pi(m, n) = \frac{(m+n-2)(m+n-1)}{2} + m | | here it does not mean the number π
s | number of the diagonal of the table of pairs | s = m + n | | the diagonal has s − 1 pairs
x | point of the interval (0, 1)
y | point of the interval (2, 5) | | | in the example y = f(x) = 3x + 2
:::
