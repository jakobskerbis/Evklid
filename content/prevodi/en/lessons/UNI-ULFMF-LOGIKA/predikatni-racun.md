---
izvirnik: dd628a978aa8
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The professor says: “All the students have handed in their homework.” The assistant replies: “That is not true.” What exactly did the assistant claim? That *nobody* handed it in? No. The claim was only that there is **at least one** student who did not hand in the homework.

Propositional calculus cannot express this. In it, “all the students have handed it in” is a single proposition $p$ and its negation is $\neg p$, with no insight into what it means. But mathematical definitions are full of the words “for every” and “there exists”: a bounded sequence, an increasing function, a limit, continuity. When we prove by contradiction or look for a counterexample, we must negate such statements correctly. This is the job of **predicate calculus**.

## Razlaga

**1. Predicate.** The expression “$x$ is an even number” is not a proposition: we cannot say whether it is true until we say what $x$ is. For $x = 4$ we get a true proposition, for $x = 7$ a false one. Such an expression is called a **predicate** or **propositional form** and we write it as $P(x)$. A predicate can have several variables, e.g. $V(x, y)$: “$x < y$”.

The values that the variable can take form the **domain of discourse** (domain) $D$. Without a domain a statement has no precise meaning.

**2. Quantifiers.** There are two ways to obtain a proposition from a predicate:

- $\forall x\, P(x)$ (“for every $x$, $P(x)$ holds”) is true if $P(a)$ is true for **every** $a \in D$. The symbol $\forall$ is the **universal quantifier**.
- $\exists x\, P(x)$ (“there exists $x$ such that $P(x)$ holds”) is true if $P(a)$ is true for **at least one** $a \in D$. The symbol $\exists$ is the **existential quantifier**.

On a finite domain the quantifiers are just long connectives. Let us take $D = \{1, 2, 3\}$, $P(x)$: “$x$ is even”, $Q(x)$: “$x < 4$”:

| $x$ | $P(x)$ | $Q(x)$ |
|---|---|---|
| $1$ | $0$ | $1$ |
| $2$ | $1$ | $1$ |
| $3$ | $0$ | $1$ |

$\forall x\, P(x) \sim P(1) \wedge P(2) \wedge P(3)$ is $0$, because the column has at least one zero. $\exists x\, P(x) \sim P(1) \vee P(2) \vee P(3)$ is $1$, because the column has at least one one. For $Q$ both propositions are true. So for $\forall$ we check the whole column, for $\exists$ one row is sufficient.

:::premisli
Is the proposition $\exists x\,(x^2 = 2)$ true? Answer for the domain $\mathbb{Q}$ and for the domain $\mathbb{R}$.
---
On $\mathbb{Q}$ it is false, because $\sqrt2$ is not a rational number. On $\mathbb{R}$ it is true, with the witness $x = \sqrt 2$. The same formula has different truth values on different domains.
:::

**3. Free and bound variables.** In the formula $\exists y\, (x < y)$, $y$ is **bound**: the quantifier “uses it up” and we can change its name ($\exists z\,(x < z)$ means the same). The variable $x$ is **free**. A formula with a free variable is still a predicate; it becomes a proposition only when we bind all the variables.

**4. Bounded quantifiers.** We often write $\forall x \in A\colon P(x)$ and $\exists x \in A\colon P(x)$. The meaning:

$$\forall x \in A\colon P(x) \ \sim\ \forall x\,\big(x \in A \Rightarrow P(x)\big)$$
$$\exists x \in A\colon P(x) \ \sim\ \exists x\,\big(x \in A \wedge P(x)\big)$$

With $\forall$ the connective is implication, with $\exists$ it is conjunction. So the sentence “all primes greater than $2$ are odd” is $\forall x\,\big((x \text{ prime} \wedge x > 2) \Rightarrow x \text{ odd}\big)$.

**5. Negation.** The proposition $\forall x\, P(x)$ is false if and only if the column $P$ contains a zero, that is, when there exists $x$ for which $P(x)$ does not hold:

$$\neg\, \forall x\, P(x) \ \sim\ \exists x\, \neg P(x) \qquad \neg\, \exists x\, P(x) \ \sim\ \forall x\, \neg P(x)$$

This is a generalisation of De Morgan's laws: the negation of a long conjunction is a long disjunction of negations, and vice versa. With bounded quantifiers the domain does not change:

$$\neg\, \big(\forall x \in A\colon P(x)\big) \ \sim\ \exists x \in A\colon \neg P(x)$$

From $\neg(p \Rightarrow q) \sim p \wedge \neg q$ it follows that $\neg\, \forall x\,(P(x) \Rightarrow Q(x)) \sim \exists x\,(P(x) \wedge \neg Q(x))$. So the negation of “everyone has handed it in” is “someone has not handed it in”.

**6. Several quantifiers.** When negating, we move $\neg$ from left to right. Every quantifier it passes flips ($\forall \leftrightarrow \exists$), and at the end we negate the predicate:

$$\neg\, \forall x\, \exists y\, P(x, y) \ \sim\ \exists x\, \neg\, \exists y\, P(x, y) \ \sim\ \exists x\, \forall y\, \neg P(x, y)$$

The order of **different** quantifiers matters. Two identical quantifiers, however, may be swapped: $\forall x\, \forall y \sim \forall y\, \forall x$ and $\exists x\, \exists y \sim \exists y\, \exists x$.

:::premisli
The domain is $\mathbb{N}$. Which of the propositions is true: $\forall x\, \exists y\colon y > x$ or $\exists y\, \forall x\colon y > x$? Why are they different?
---
The first is true: for every $x$ we take $y = x + 1$; $y$ was allowed to depend on $x$. The second is false: it claims that there is one single natural number greater than all of them, including itself ($x = y$ gives $y > y$). In $\exists y\, \forall x$ we must choose $y$ before we know $x$.
:::

## Rešeni primeri

### Example 1 (easier): truth on a finite domain

The domain is $D = \{1, 2, 3, 4\}$. Determine whether the propositions are true: a) $\forall x\colon x^2 \leq 10$, b) $\exists x\colon x^2 - 5x + 6 = 0$, c) $\forall x\, \exists y\colon x + y = 5$.

**Podatki:** the domain $D = \{1, 2, 3, 4\}$, the propositions a), b), c)
**Iščemo:** the truth value of each proposition and a justification (a counterexample or a witness)

:::formula
$\forall x\, P(x)$: check all $x \in D$ (one counterexample is sufficient for $0$); $\exists x\, P(x)$: one witness is sufficient for $1$
:::

**Rešitev:**

1. a) For $x = 4$ we have $4^2 = 16 > 10$. We have found a counterexample, so the proposition is false.
2. b) For $x = 2$ we have $2^2 - 5 \cdot 2 + 6 = 0$. One witness is sufficient; the proposition is true.
3. c) For every $x$ we find $y = 5 - x$: the pairs $(1, 4)$, $(2, 3)$, $(3, 2)$, $(4, 1)$. All the $y$ are in $D$, so the proposition is true.
4. Answer: a) false, b) true, c) true.

### Example 2: negating a sentence

Negate the sentence “Every student has passed at least one exam.” Write it with quantifiers and translate the negation back into English.

**Podatki:** the sentence; $S$ is the set of students, $I$ the set of exams, $O(s, i)$: “student $s$ has passed exam $i$”
**Iščemo:** the negation in symbols and in words

:::formula
$\neg\, \forall x\, P(x) \sim \exists x\, \neg P(x)$, $\quad \neg\, \exists x\, P(x) \sim \forall x\, \neg P(x)$
:::

**Rešitev:**

1. In symbols: $\forall s \in S\ \exists i \in I\colon O(s, i)$.
2. The negation passes $\forall s$, which becomes $\exists s$: $\exists s \in S\ \neg\, \exists i \in I\colon O(s, i)$.
3. It also passes $\exists i$, which becomes $\forall i$: $\exists s \in S\ \forall i \in I\colon \neg O(s, i)$.
4. Answer: “There is a student who has not passed any exam.” The domains $S$ and $I$ have stayed unchanged.

### Example 3 (harder): a counterexample from the negation of a definition

A function $f\colon \mathbb{R} \to \mathbb{R}$ is **strictly increasing** if $\forall x\, \forall y\colon (x < y \Rightarrow f(x) < f(y))$ holds. Write down what it means for $f$ *not* to be strictly increasing, and use this to show that $f(x) = x^2$ is not strictly increasing.

**Podatki:** the definition of a strictly increasing function, the domain $\mathbb{R}$, the function $f(x) = x^2$
**Iščemo:** the negation of the definition and a specific witness for it

:::formula
$\neg\, \forall x\, \forall y\, A \sim \exists x\, \exists y\, \neg A$, $\quad \neg(p \Rightarrow q) \sim p \wedge \neg q$
:::

**Rešitev:**

1. Both $\forall$ become $\exists$: $\exists x\, \exists y\colon \neg(x < y \Rightarrow f(x) < f(y))$.
2. Negation of the implication: $\exists x\, \exists y\colon (x < y \wedge f(x) \geq f(y))$. The negation of the inequality $f(x) < f(y)$ is $f(x) \geq f(y)$, not $f(x) > f(y)$.
3. For $f(x) = x^2$ we look for $x < y$ with $f(x) \geq f(y)$. We take $x = -1$, $y = 0$.
4. Check: $-1 < 0$ and $f(-1) = 1 \geq 0 = f(0)$.
5. Answer: $f$ is not strictly increasing if there exist $x < y$ with $f(x) \geq f(y)$; for $x^2$ the pair $x = -1$, $y = 0$ is a witness.

### Example 4: your turn

The set $\mathbb{N}$ is **bounded above** if $\exists M \in \mathbb{R}\ \forall n \in \mathbb{N}\colon n \leq M$ holds. Negate the proposition and determine whether the proposition or its negation is true.

**Podatki:** the proposition $\exists M \in \mathbb{R}\ \forall n \in \mathbb{N}\colon n \leq M$
**Iščemo:** the negation and a decision as to which of the two is true

:::formula
Flip each quantifier, keep the domains, and negate the predicate at the end: $\neg(n \leq M) \sim n > M$
:::

**Rešitev:**

1. $\exists M$ becomes $\forall M$, $\forall n$ becomes $\exists n$.
2. Write down the negation and, for a given $M$, find a suitable $n$ for it.

:::premisli
What is the negation, and which $n$ works for $M = 1000.5$?
---
The negation: $\forall M \in \mathbb{R}\ \exists n \in \mathbb{N}\colon n > M$. It is true: for $M = 1000.5$ we take $n = 1001$, and in general some natural number greater than $M$ (e.g. $n = \max(1, \lfloor M \rfloor + 1)$). So the set $\mathbb{N}$ is not bounded above. Here $n$ was allowed to depend on $M$, because $\exists n$ comes after $\forall M$.
:::

## Pogoste napake

- **“The negation of *all* is *none*.”** Wrong: $\neg\, \forall x\, P(x) \sim \forall x\, \neg P(x)$. To refute a claim about all, one counterexample is sufficient; the claim does not have to fail for all. Correct: $\neg\, \forall x\, P(x) \sim \exists x\, \neg P(x)$.
- **Negating the domain.** Wrong: the negation of $\forall x \in \mathbb{R}\colon x^2 \geq 0$ is $\exists x \notin \mathbb{R}\colon x^2 < 0$. The domain tells us what we are talking about and is not part of the claim. Correct: $\exists x \in \mathbb{R}\colon x^2 < 0$.
- **Wrong negation of an implication under a quantifier.** Wrong: $\neg\, \forall x\,(P \Rightarrow Q) \sim \exists x\,(P \Rightarrow \neg Q)$. An implication is false only for $P = 1$, $Q = 0$. Correct: $\exists x\,(P(x) \wedge \neg Q(x))$.
- **Swapping the order of $\forall$ and $\exists$.** If you replace $\forall x\, \exists y$ by $\exists y\, \forall x$, you turn “everyone has their own” into “one works for all”. The first proposition follows from the second, but not the other way round. Correct: keep the order, also when negating.
- **Implication with $\exists$.** Wrong: we write “some prime is even” as $\exists x\,(x \text{ prime} \Rightarrow x \text{ even})$. This is already true for $x = 4$, because the antecedent is false; it would hold even if there were no even prime at all. Correct: $\exists x\,(x \text{ prime} \wedge x \text{ even})$.

## Povzetek

- A predicate $P(x)$ becomes a proposition when we replace $x$ by an element of the domain or bind it with a quantifier.
- $\forall x\, P(x)$: $P$ holds for every $x$ in the domain; $\exists x\, P(x)$: $P$ holds for at least one $x$. The truth value depends on the domain.
- $\forall x \in A\colon P(x) \sim \forall x\,(x \in A \Rightarrow P(x))$; $\exists x \in A\colon P(x) \sim \exists x\,(x \in A \wedge P(x))$.
- Negation: $\neg\, \forall x\, P \sim \exists x\, \neg P$, $\neg\, \exists x\, P \sim \forall x\, \neg P$; the domain does not change; $\neg\, \forall x\,(P \Rightarrow Q) \sim \exists x\,(P \wedge \neg Q)$.
- With several quantifiers, each one flips on negation and the order stays. The order of $\forall$ and $\exists$ matters; identical quantifiers may be swapped.
- A counterexample is sufficient to refute $\forall$, a witness is sufficient to prove $\exists$.

## Za izpit

You must be able to state:
- the definitions: predicate (propositional form), domain of discourse, free and bound variable, universal and existential quantifier;
- the meaning of bounded quantifiers: implication with $\forall x \in A$, conjunction with $\exists x \in A$, and what holds for $A = \emptyset$;
- the two rules for negation, $\neg\, \forall x\, P \sim \exists x\, \neg P$ and $\neg\, \exists x\, P \sim \forall x\, \neg P$, with a justification on a finite domain (De Morgan), and the negation of $\forall x\,(P \Rightarrow Q)$;
- the negation of a proposition with several quantifiers (each one flips, the order and the domains stay, at the end you negate the predicate);
- why the order of $\forall$ and $\exists$ matters: $\exists y\, \forall x\, P \models \forall x\, \exists y\, P$, the converse does not hold (counterexample $y > x$ on $\mathbb{N}$);
- which equivalences and consequences hold between the quantifiers and the connectives $\wedge$, $\vee$, with counterexamples for the converses.

### Task 1

A function $f\colon \mathbb{R} \to \mathbb{R}$ is **uniformly continuous** if
$$\forall \varepsilon > 0\ \exists \delta > 0\ \forall x\, \forall y\colon \big(|x - y| < \delta \Rightarrow |f(x) - f(y)| < \varepsilon\big).$$
(a) Write down the negation of this proposition. (b) Use it to prove that $f(x) = x^2$ is not uniformly continuous. (c) Check your choice with numbers for $\delta = 0.1$.

**Rešitev:**

1. We flip the quantifiers in the same order; the domains $\varepsilon > 0$ and $\delta > 0$ stay: $\exists \varepsilon > 0\ \forall \delta > 0\ \exists x\, \exists y\colon \neg(\dots)$.
2. We negate the implication, $\neg(p \Rightarrow q) \sim p \wedge \neg q$: $\exists \varepsilon > 0\ \forall \delta > 0\ \exists x\, \exists y\colon \big(|x - y| < \delta \wedge |f(x) - f(y)| \geq \varepsilon\big)$.
3. Who chooses: we choose $\varepsilon$, once and for all. Then $\delta > 0$ is arbitrary, while $x$ and $y$ may depend on $\delta$, because $\exists x\, \exists y$ come after $\forall \delta$.
4. We choose $\varepsilon = 1$. For a given $\delta > 0$ we take $x = \frac{1}{\delta}$ and $y = \frac{1}{\delta} + \frac{\delta}{2}$.
5. First condition: $|x - y| = \frac{\delta}{2} < \delta$.
6. Second condition: $|f(x) - f(y)| = y^2 - x^2 = (y - x)(y + x) = \frac{\delta}{2}\left(\frac{2}{\delta} + \frac{\delta}{2}\right) = 1 + \frac{\delta^2}{4} \geq 1 = \varepsilon$.
7. Numbers for $\delta = 0.1$: $x = 10$, $y = 10.05$, $|x - y| = 0.05 < 0.1$ and $y^2 - x^2 = 101.0025 - 100 = 1.0025 \geq 1$.
8. Answer: the negation is $\exists \varepsilon > 0\ \forall \delta > 0\ \exists x\, \exists y\colon (|x - y| < \delta \wedge |f(x) - f(y)| \geq \varepsilon)$. It is true with $\varepsilon = 1$, $x = \frac{1}{\delta}$, $y = \frac{1}{\delta} + \frac{\delta}{2}$, so $x^2$ is not uniformly continuous on $\mathbb{R}$.

### Task 2

The domain is $D = \{1, 2, 3, 4, 6, 12\}$ (the divisors of $12$), and $x \mid y$ means “$x$ divides $y$”. Determine whether the propositions are true. Justify each true one; for each false one write down the negation without the symbol $\neg$ in front of a quantifier and give a witness for it.
a) $\exists x\, \forall y\colon x \mid y$
b) $\forall x\, \forall y\colon (x \mid y \vee y \mid x)$
c) $\forall x\, \exists y\colon x \cdot y = 12$
d) $\forall x\, \exists y\colon (y \neq x \wedge x \mid y)$

**Rešitev:**

1. a) True. A witness is $x = 1$, which divides every number in $D$. Here a single $x$ must work for all $y$.
2. b) False. Negation: $\exists x\, \exists y\colon (x \nmid y \wedge y \nmid x)$; by De Morgan the disjunction has become a conjunction. Witness: $x = 4$, $y = 6$, because $4 \nmid 6$ and $6 \nmid 4$ (the pairs $2, 3$ and $3, 4$ also work).
3. c) True. For every $x$ we take $y = \frac{12}{x}$: the pairs $(1, 12)$, $(2, 6)$, $(3, 4)$, $(4, 3)$, $(6, 2)$, $(12, 1)$. Every $y$ is in $D$; it depends on $x$, which is allowed for $\forall x\, \exists y$.
4. d) False. Negation: $\exists x\, \forall y\colon (y = x \vee x \nmid y)$. The witness is $x = 12$: the only multiple of $12$ in $D$ is $12$ itself, so for every $y \in D$ we have $y = 12$ or $12 \nmid y$.
5. Answer: a) true, b) false (counterexample $4$ and $6$), c) true, d) false (counterexample $x = 12$).

### Task 3

Justify whether the following hold: (a) from $\exists y\, \forall x\, P(x, y)$ it follows that $\forall x\, \exists y\, P(x, y)$; (b) from $\forall x\, \exists y\, P(x, y)$ it follows that $\exists y\, \forall x\, P(x, y)$; (c) $\forall x\,(P(x) \vee Q(x)) \sim \forall x\, P(x) \vee \forall x\, Q(x)$. Where a claim does not hold, give a structure (a domain and the meaning of the predicates) in which it fails.

**Rešitev:**

1. (a) It holds. Let $\exists y\, \forall x\, P(x, y)$ be true in some structure. Then there is an element $b$ of the domain such that $P(a, b)$ is true for every $a$.
2. Take an arbitrary $a$. For it, the witness for $\exists y\, P(a, y)$ is that same $b$. So $\forall x\, \exists y\, P(x, y)$ is true. Since the structure was arbitrary, $\exists y\, \forall x\, P \models \forall x\, \exists y\, P$ holds.
3. (b) It does not hold. Structure: the domain $\mathbb{N}$, $P(x, y)$: “$y > x$”. The proposition $\forall x\, \exists y\colon y > x$ is true ($y = x + 1$). The proposition $\exists y\, \forall x\colon y > x$ is false, because for $x = y$ we would have $y > y$.
4. (c) It does not hold. The direction $\forall x\, P \vee \forall x\, Q \models \forall x\,(P \vee Q)$ is true: if $P$ holds for all $x$ (or $Q$ for all $x$), then for every $x$ we also have $P(x) \vee Q(x)$.
5. The reverse direction fails in the structure: the domain $\mathbb{N}$, $P(x)$: “$x$ is even”, $Q(x)$: “$x$ is odd”. The left-hand side is true, because every natural number is even or odd. The right-hand side is false: not every number is even (counterexample $1$) and not every number is odd (counterexample $2$).
6. Answer: (a) holds, (b) does not hold (counterexample $y > x$ on $\mathbb{N}$), (c) does not hold; only the consequence from right to left is true. With $\wedge$ instead of $\vee$ the equivalence in (c) would hold.

## Drugače: Uporaba v stroki

**Definitions in analysis.** Every definition with $\varepsilon$ is a proposition with three or four quantifiers. Continuity at the point $a$ is $\forall \varepsilon > 0\ \exists \delta > 0\ \forall x\colon (|x - a| < \delta \Rightarrow |f(x) - f(a)| < \varepsilon)$. When you prove that a function is not continuous or that a sequence does not converge, you first write down the negation mechanically, and only then look for a witness.

**Program specifications.** The statement “the array $a$ of length $n$ is sorted” is $\forall i\, \forall j\colon (0 \le i < j < n \Rightarrow a[i] \le a[j])$. The array $[2, 5, 5, 9]$ satisfies it. For $[2, 7, 5]$ a verification tool returns the counterexample $i = 1$, $j = 2$ (because $7 > 5$), that is, a witness for the negation $\exists i\, \exists j\colon (0 \le i < j < n \wedge a[i] > a[j])$.

**Databases.** The SQL language has an existential quantifier (`EXISTS`), but no general universal one. You therefore write the query “students who have passed all the exams” with a double negation, $\forall i\, O(s, i) \sim \neg\, \exists i\, \neg O(s, i)$: students for whom there is no exam that they have not passed.

**Proof assistants.** In programs such as Lean and Rocq (formerly Coq) you write a theorem as a formula with quantifiers, and the program checks every step of the proof. You prove the goal $\forall x$ for an arbitrary $x$; for the goal $\exists y$ you must supply a witness. The order of the quantifiers determines what the witness may depend on.

## Drugače: Korak za korakom s številkami

A recipe for negating a proposition with quantifiers, using the example $\forall \varepsilon > 0\ \exists N \in \mathbb{N}\ \forall n \geq N\colon |a_n| < \varepsilon$:

1. Copy the quantifiers in the same order and flip each one: $\exists \varepsilon > 0\ \forall N \in \mathbb{N}\ \exists n \geq N$.
2. Copy the domains ($\varepsilon > 0$, $N \in \mathbb{N}$, $n \geq N$) unchanged.
3. Negate the predicate at the end: $\neg(|a_n| < \varepsilon) \sim |a_n| \geq \varepsilon$.
4. Result: $\exists \varepsilon > 0\ \forall N \in \mathbb{N}\ \exists n \geq N\colon |a_n| \geq \varepsilon$.
5. Check with numbers. For $a_n = (-1)^n$ take $\varepsilon = \frac12$. For every $N$, $n = N$ is suitable, because $|a_N| = 1 \geq \frac12$. The negation is true, so the sequence does not tend to $0$.

## Drugače: Bolj natančno

**The meaning of a formula.** A formula of predicate calculus gets a truth value only in a **structure**: a non-empty domain $D$ together with the meaning of each predicate (a subset of $D$, or of $D^k$ for $k$ variables). A formula is **valid** if it is true in every structure; this is the analogue of a tautology. Two formulas are equivalent, $A \sim B$, if $A \Leftrightarrow B$ is valid.

**Quantifiers and connectives.**

- $\forall x\,(P \wedge Q) \sim \forall x\, P \wedge \forall x\, Q$ and $\exists x\,(P \vee Q) \sim \exists x\, P \vee \exists x\, Q$.
- $\forall x\, P \vee \forall x\, Q \models \forall x\,(P \vee Q)$ holds, but the converse does not: on $\mathbb{N}$ every number is even or odd, but not every number is even and not every number is odd.
- $\exists x\,(P \wedge Q) \models \exists x\, P \wedge \exists x\, Q$ holds, but the converse does not (there is an even number and there is an odd number, but there is no number that is both).
- $\exists y\, \forall x\, P(x, y) \models \forall x\, \exists y\, P(x, y)$, but the converse does not hold.
- If $x$ is not free in $B$: $\forall x\,(A \Rightarrow B) \sim \exists x\, A \Rightarrow B$.

**Unique existence.** $\exists! x\, P(x)$ (“there is exactly one”) is an abbreviation for $\exists x\,\big(P(x) \wedge \forall y\,(P(y) \Rightarrow y = x)\big)$. Its negation: $\forall x\,\big(\neg P(x) \vee \exists y\,(P(y) \wedge y \neq x)\big)$, that is, “there is none or there are at least two”.

**An empty domain with a bounded quantifier.** If $A = \emptyset$, then $\forall x \in A\colon P(x)$ is always true (an implication with a false antecedent), while $\exists x \in A\colon P(x)$ is always false.

## Preveri se

? When is the proposition $\exists x \in D\colon P(x)$ true?
- If $P(a)$ holds for every $a \in D$.
~ This is the meaning of the universal quantifier $\forall$. For $\exists$ less is sufficient.
+ If $P(a)$ holds for at least one $a \in D$.
- If $P(a)$ holds for exactly one $a \in D$.
~ “Exactly one” is unique existence $\exists!$. With $\exists$ there can be more than one such $a$.
> The existential quantifier requires at least one witness; on a finite domain it is the disjunction $P(a_1) \vee \dots \vee P(a_n)$.

? Which proposition is the negation of the proposition $\forall x \in \mathbb{R}\colon x^2 > 0$?
- $\forall x \in \mathbb{R}\colon x^2 \leq 0$
~ This is “none satisfies it”. To negate a claim about all, one counterexample is sufficient, so $\forall$ becomes $\exists$.
- $\exists x \in \mathbb{R}\colon x^2 < 0$
~ The negation of $x^2 > 0$ is $x^2 \leq 0$; equality must not be left out.
+ $\exists x \in \mathbb{R}\colon x^2 \leq 0$
- $\exists x \notin \mathbb{R}\colon x^2 \leq 0$
~ The domain does not change on negation; we are still talking about real numbers.
> $\neg\, \forall x\, P \sim \exists x\, \neg P$ and $\neg(x^2 > 0) \sim x^2 \leq 0$. The negation is true, with the witness $x = 0$.

? The domain is $\mathbb{N}$. Which proposition is true?
- $\exists y\, \forall x\colon y > x$
~ Such a $y$ would have to be greater than itself too. The order means that we choose $y$ before $x$.
+ $\forall x\, \exists y\colon y > x$
- $\forall x\, \forall y\colon y > x$
~ Counterexample: $x = 2$, $y = 1$. With two $\forall$ the predicate must hold for every pair.
> For every $x$ we take $y = x + 1$. Here $y$ was allowed to depend on $x$, because $\exists y$ comes after $\forall x$.

? Which formula is the negation of the formula $\forall x\,\big(I(x) \Rightarrow S(x)\big)$ (“everyone who came to the exam wrote in pencil”)?
- $\exists x\,\big(I(x) \Rightarrow \neg S(x)\big)$
~ You do not negate an implication by negating the consequent. The rule is $\neg(p \Rightarrow q) \sim p \wedge \neg q$.
- $\forall x\,\big(\neg I(x) \Rightarrow \neg S(x)\big)$
~ You negated both sides of the implication, and $\forall$ stayed as well. The quantifier must flip.
+ $\exists x\,\big(I(x) \wedge \neg S(x)\big)$
- $\exists x\,\big(\neg I(x) \wedge S(x)\big)$
~ You are talking about someone who did not come to the exam. The negation requires someone who came and did not write in pencil.
> $\neg\, \forall x\,(I \Rightarrow S) \sim \exists x\, \neg(I \Rightarrow S) \sim \exists x\,(I(x) \wedge \neg S(x))$: someone came to the exam and did not write in pencil.

? A sequence $(a_n)$ is bounded if $\exists M > 0\ \forall n \in \mathbb{N}\colon |a_n| \leq M$ holds. What does it mean for a sequence *not* to be bounded?
- $\exists M > 0\ \forall n \in \mathbb{N}\colon |a_n| > M$
~ You negated only the predicate and did not flip the quantifiers. On negation each one flips.
- $\forall M > 0\ \forall n \in \mathbb{N}\colon |a_n| > M$
~ You flipped only the first quantifier. $\forall n$ must also become $\exists n$.
+ $\forall M > 0\ \exists n \in \mathbb{N}\colon |a_n| > M$
- $\forall M \leq 0\ \exists n \in \mathbb{N}\colon |a_n| > M$
~ The condition $M > 0$ is the domain of the quantifier and is not negated.
> Each quantifier flips, the domains stay, $\neg(|a_n| \leq M) \sim |a_n| > M$: for every bound $M$ we find a term that exceeds it.

:::simboli
x, y | individual variables
P | predicate (propositional form)
A | set to which we restrict the quantifier | | | in the rules for negation, an arbitrary formula
D | domain of discourse (domain)
p, q | propositions
n | natural number
M | real number (upper bound)
f | real function
\varepsilon | arbitrarily small positive number (allowed deviation)
\delta | positive number that we choose depending on ε
:::
