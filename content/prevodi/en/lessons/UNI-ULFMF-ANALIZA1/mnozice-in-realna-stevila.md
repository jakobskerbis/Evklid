---
izvirnik: 86d9a9099621
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Your classmate Nika claims: “Every set that is bounded above has a largest element.” Test the claim on the progress bar of a phone, which during a download shows the fractions $\tfrac12, \tfrac23, \tfrac34, \tfrac45, \dots$, that is, $1 - \tfrac1n$ for $n = 2, 3, 4, \dots$. There is no largest fraction: after each one comes a larger one. But they all stay below $1$, and $1$ is the smallest of all such bounds. We call such a number the **supremum**; we will correct Nika's claim: a non-empty set of real numbers that is bounded above always has a supremum, but not necessarily a maximum.

Fractions have a problem here. The numbers $1$, $1.4$, $1.41$, $1.414$, ... increase and have squares below $2$, but among the fractions there is no smallest bound above them, because $\sqrt2$ is not a fraction: on the line of fractions there is a “hole” here. The real numbers have no holes; this is expressed by the **completeness axiom**, the foundation of limits, continuity, derivatives and integrals. For claims “for every $n$” we add **mathematical induction**.

## Razlaga

**1. Sets.** A **set** is a collection of objects that we call its **elements**. We write $a \in A$ (a is an element of A) and $a \notin A$. We give a set by listing its elements, $A = \{1, 2, 3\}$, or by a condition, $B = \{x \in \mathbb{R} : x^2 < 2\}$. $A$ is a **subset** of $B$, $A \subseteq B$, if every element of $A$ is also in $B$. The basic operations:

- union $A \cup B$: the elements that are in $A$ or in $B$,
- intersection $A \cap B$: the elements that are in both,
- difference $A \setminus B$: the elements of $A$ that are not in $B$.

Sets of numbers: $\mathbb{N} = \{1, 2, 3, \dots\}$, $\mathbb{Z}$ (integers), $\mathbb{Q}$ (rational) and $\mathbb{R}$ (real). We have $\mathbb{N} \subseteq \mathbb{Z} \subseteq \mathbb{Q} \subseteq \mathbb{R}$. Intervals: $[a, b] = \{x : a \le x \le b\}$, $(a, b) = \{x : a < x < b\}$, and similarly $[a, b)$ and $(a, b]$.

**2. Upper bounds.** Let $A \subseteq \mathbb{R}$. A number $M$ is an **upper bound** of the set $A$ if $a \le M$ for every $a \in A$. If an upper bound exists, $A$ is **bounded above**. In the same way we define a **lower bound** ($m \le a$ for all $a$) and a set that is **bounded below**. A bounded set is bounded in both directions.

There are many upper bounds. For $A = [0, 1)$ the upper bounds include $1$, $2$, $\pi$, $100$ and every number $\ge 1$. The smallest of them is $1$.

**3. Supremum and infimum.** Before we name the concept, compare three sets. For $[0, 1)$ the least upper bound is $1$, but it is not in the set. For $[0, 1]$ the least upper bound is again $1$, and this time it lies in the set. For $\{\tfrac1n : n \in \mathbb{N}\}$ the greatest lower bound is $0$, but no $\tfrac1n$ is equal to $0$. The pattern: the least upper (or greatest lower) bound is only sometimes in the set. That is why we need two names.

The **supremum** $\sup A$ is the **least upper bound** of the set $A$. The **infimum** $\inf A$ is the **greatest lower bound**. If $\sup A$ lies in $A$, we call it the **maximum**, $\max A$; similarly, the **minimum** is an infimum that lies in $A$.

The same sets, together with $\mathbb{N}$, now with the new names:

| set | $\sup$ | $\max$ | $\inf$ |
|---|---|---|---|
| $[0, 1]$ | $1$ | $1$ | $0$ (is the min) |
| $[0, 1)$ | $1$ | does not exist | $0$ (is the min) |
| $\{\tfrac1n : n \in \mathbb{N}\}$ | $1$ | $1$ | $0$ (is not the min) |
| $\mathbb{N}$ | does not exist | does not exist | $1$ (is the min) |

On the number line $[0, 1)$ is a line segment with a filled circle at $0$ and an empty one at $1$. The supremum is the right-hand end, although the set does not contain it.

:::premisli
Can a set have two different suprema? Justify your answer before you look.
---
No. If $M_1$ and $M_2$ are both suprema, each is an upper bound and the other is the least upper bound. So $M_1 \le M_2$ and $M_2 \le M_1$, and therefore $M_1 = M_2$.
:::

**4. How to check that $M$ is the supremum.** The number $M$ is $\sup A$ if and only if two conditions hold:

1. $a \le M$ for every $a \in A$ ($M$ is an upper bound),
2. for every $\varepsilon > 0$ there exists $a \in A$ such that $a > M - \varepsilon$ (nothing smaller than $M$ is an upper bound).

The second condition says: however little you go below $M$, you already find an element of the set there. For the infimum the condition is mirrored: $a \ge m$ for all $a$, and for every $\varepsilon > 0$ there exists $a < m + \varepsilon$.

**5. The completeness axiom.** *Every non-empty subset of $\mathbb{R}$ that is bounded above has a supremum in $\mathbb{R}$.*

We do not prove this; it is one of the properties by which we describe the real numbers (besides the rules of arithmetic and the ordering). The fractions do not have this property. The set $\{x \in \mathbb{Q} : x^2 < 2\}$ is bounded above (by $2$), but it has no supremum in $\mathbb{Q}$. In $\mathbb{R}$ it has one, and it is $\sqrt2$. It also follows from the axiom that every non-empty set that is bounded below has an infimum: $\inf A = -\sup(-A)$, where $-A = \{-a : a \in A\}$.

An important consequence is the **Archimedean property**: the set $\mathbb{N}$ is not bounded above. So for every real number $x$ there exists a natural number $n > x$. The proof is in the section “More precisely”.

:::premisli
Why does $\inf\{\tfrac1n : n \in \mathbb{N}\} = 0$ follow from the Archimedean property?
---
$0$ is a lower bound, because $\tfrac1n > 0$. For a given $\varepsilon > 0$, by the Archimedean property there exists $n > \tfrac1\varepsilon$, so $\tfrac1n < \varepsilon = 0 + \varepsilon$. Therefore no number above $0$ is a lower bound.
:::

**6. Mathematical induction.** Add up the first few natural numbers: $1 = 1$, $1 + 2 = 3$, $1 + 2 + 3 = 6$, $1 + 2 + 3 + 4 = 10$. Each time you get $\tfrac{n(n+1)}{2}$: $\tfrac{1 \cdot 2}{2} = 1$, $\tfrac{2 \cdot 3}{2} = 3$, $\tfrac{3 \cdot 4}{2} = 6$, $\tfrac{4 \cdot 5}{2} = 10$. But four examples are not yet a proof for every $n$. For a statement $T(n)$ for all $n \in \mathbb{N}$ two things are enough:

1. **base case**: $T(1)$ is true,
2. **induction step**: for every $n$, from $T(n)$ it follows that $T(n+1)$.

Imagine a row of dominoes. The first one falls (base case). Each falling one knocks over the next (step). So they all fall. The assumption $T(n)$ in the step is called the **induction hypothesis**. If we start at $n_0$ instead of at $1$, we get the statement for all $n \ge n_0$.

Now let us prove the pattern we guessed: $1 + 2 + \dots + n = \dfrac{n(n+1)}{2}$. Base case: $1 = \dfrac{1 \cdot 2}{2}$. Step: if the formula holds for $n$, then

$$1 + \dots + n + (n+1) = \frac{n(n+1)}{2} + (n + 1) = \frac{(n+1)(n+2)}{2},$$

which is the formula for $n + 1$.

## Rešeni primeri

### Example 1 (easier): an interval

Determine the $\sup$, $\inf$, $\max$ and $\min$ of the set $A = (-2, 3]$.

**Podatki:** $A = (-2, 3] = \{x \in \mathbb{R} : -2 < x \le 3\}$
**Iščemo:** $\sup A$, $\inf A$, and whether $\max A$ and $\min A$ exist

:::formula
$\sup A$ is the least upper bound; if $\sup A \in A$, then $\sup A = \max A$. Mirrored for $\inf$ and $\min$.
:::

**Rešitev:**

1. The upper bounds are all the numbers $\ge 3$, and the smallest is $3$. So $\sup A = 3$.
2. $3 \in A$, so $\max A = 3$.
3. The lower bounds are all the numbers $\le -2$, and the largest is $-2$. So $\inf A = -2$.
4. $-2 \notin A$, so there is no minimum: for every $a \in A$, $\tfrac{a - 2}{2}$ is an even smaller element of $A$.
5. Answer: $\sup A = \max A = 3$, $\inf A = -2$, there is no minimum.

### Example 2: the supremum with $\varepsilon$

The progress bar from the introduction shows fractions from the set $A = \{1 - \tfrac1n : n \in \mathbb{N}\}$. Prove that $\sup A = 1$. For $\varepsilon = 0.01$ find an element of $A$ that is greater than $1 - \varepsilon$, that is, the moment when the bar passes $99\,\%$.

**Podatki:** $A = \{1 - \tfrac1n : n \in \mathbb{N}\}$, $\varepsilon = 0.01$
**Iščemo:** a proof that $\sup A = 1$ and an element $a > 0.99$

:::formula
$M = \sup A \iff$ (1) $a \le M$ for all $a \in A$ and (2) for every $\varepsilon > 0$ there exists $a \in A$ with $a > M - \varepsilon$.
:::

**Rešitev:**

1. Condition 1: $\tfrac1n > 0$, so $1 - \tfrac1n < 1$. The number $1$ is an upper bound.
2. Condition 2: we want $1 - \tfrac1n > 1 - \varepsilon$, which is the same as $\tfrac1n < \varepsilon$ or $n > \tfrac1\varepsilon$.
3. Such an $n$ exists by the Archimedean property. So $\sup A = 1$.
4. For $\varepsilon = 0.01$ we have $\tfrac1\varepsilon = 100$, and we take $n = 101$: $1 - \tfrac{1}{101} = \tfrac{100}{101} \approx 0.9901 > 0.99$.
5. Since $1 - \tfrac1n < 1$ for every $n$, $1 \notin A$, and there is no maximum.
6. Answer: $\sup A = 1$ (it is not a maximum); for $\varepsilon = 0.01$, $1 - \tfrac{1}{101}$ works, for example.

### Example 3 (harder): from which $n$ onwards?

A programmer compares two algorithms: for an input of size $n$ the first takes $2^n$ steps, the second $n^2$. From which natural number onwards is the first slower, that is, when does $2^n > n^2$ hold? Find out by calculation and prove it by induction.

**Podatki:** the inequality $2^n > n^2$, $n \in \mathbb{N}$
**Iščemo:** the smallest $n_0$ such that the inequality holds for all $n \ge n_0$, and a proof

:::formula
Induction starting at $n_0$: base case $T(n_0)$ and step $T(n) \Rightarrow T(n+1)$ for $n \ge n_0$.
:::

**Rešitev:**

1. We try a few values: $n = 1$: $2 > 1$; $n = 2$: $4 = 4$; $n = 3$: $8 < 9$; $n = 4$: $16 = 16$; $n = 5$: $32 > 25$; $n = 6$: $64 > 36$.
2. Conjecture: $n_0 = 5$ (for $n = 2, 3, 4$ the inequality does not hold).
3. Base case: $2^5 = 32 > 25 = 5^2$.
4. Step: let $n \ge 5$ and $2^n > n^2$. Then $2^{n+1} = 2 \cdot 2^n > 2n^2$.
5. We still have to show that $2n^2 \ge (n+1)^2$, which is the same as $n^2 - 2n - 1 \ge 0$ or $(n-1)^2 \ge 2$. For $n \ge 5$ we have $(n-1)^2 \ge 16$, so this is true.
6. So $2^{n+1} > 2n^2 \ge (n+1)^2$.
7. Answer: $2^n > n^2$ holds for all $n \ge 5$ (and also for $n = 1$).

### Example 4: your turn – the sum of odd numbers

Prove by induction that $1 + 3 + 5 + \dots + (2n - 1) = n^2$ for every $n \in \mathbb{N}$.

**Podatki:** the statement $T(n)$: $1 + 3 + \dots + (2n-1) = n^2$
**Iščemo:** a proof for all $n \in \mathbb{N}$

:::formula
Base case $T(1)$; step: from $T(n)$ derive $T(n+1)$.
:::

**Rešitev:**

1. Base case: for $n = 1$ the left-hand side is $1$, the right-hand side $1^2 = 1$.
2. Step: assume $1 + 3 + \dots + (2n-1) = n^2$. The next odd number is $2(n+1) - 1 = 2n + 1$.
3. Finish the step yourself, then check:

:::premisli
How do you get $1 + 3 + \dots + (2n+1) = (n+1)^2$ from the induction hypothesis?
---
Add $2n + 1$ to both sides of the hypothesis: $1 + 3 + \dots + (2n-1) + (2n+1) = n^2 + 2n + 1 = (n+1)^2$. This is $T(n+1)$. By the principle of induction the statement holds for all $n$.
:::

## Pogoste napake

- **The supremum is always an element of the set.** Wrong reasoning: “$\sup [0, 1)$ does not exist, because $1$ is not in the set.” The supremum is the least upper bound and may lie outside the set. Only the *maximum* must lie in the set. Correction: distinguish between $\sup$ and $\max$.
- **Any upper bound is the supremum.** “$\sup [0, 1) = 2$, because $2$ is an upper bound.” It is indeed a bound, but not the least one: $1.5$ is also a bound. Correction: check the condition with $\varepsilon$ as well.
- **The condition with $\varepsilon$ for a single $\varepsilon$.** Anyone who shows that there is an element above $0.99$ has not yet proved that $1$ is the supremum. The condition must hold for **every** $\varepsilon > 0$, so we express $n$ in terms of $\varepsilon$.
- **Induction without a base case.** “If $n > n + 1$, then $n + 1 > n + 2$” is a correct step, but the statement is false for every $n$. The step alone proves nothing. Correction: always check the base case.
- **Using what we are proving.** In the step you may assume $T(n)$, but not $T(n+1)$. Anyone who starts with $T(n+1)$ and arrives at a true equality has proved nothing unless the steps are reversible.

## Povzetek

- $M$ is an upper bound of $A$ if $a \le M$ for all $a \in A$. $\sup A$ is the least upper bound, $\inf A$ the greatest lower bound.
- $\max A$ exists only if $\sup A \in A$; the supremum may lie outside the set.
- $M = \sup A \iff$ $M$ is an upper bound and for every $\varepsilon > 0$ there exists $a \in A$ with $a > M - \varepsilon$.
- Completeness axiom: every non-empty $A \subseteq \mathbb{R}$ that is bounded above has a supremum. In $\mathbb{Q}$ this does not hold. Consequence: the Archimedean property.
- Induction: the base case $T(n_0)$ and the step $T(n) \Rightarrow T(n+1)$ give $T(n)$ for all $n \ge n_0$.

## Za izpit

You must be able to give:

- the definitions of an upper and a lower bound, a bounded set, the supremum, infimum, maximum and minimum, and the difference between $\sup$ and $\max$;
- the characterisation of the supremum with $\varepsilon$ (both conditions) and the mirrored characterisation of the infimum;
- the completeness axiom with both assumptions (non-empty, bounded above) and an example showing that it does not hold in $\mathbb{Q}$;
- the Archimedean property and its proof from the completeness axiom;
- the principle of mathematical induction (base case, step, induction hypothesis, starting at $n_0$);
- the proof that the supremum is unique and the proof that $\sqrt2$ is not a rational number.

### Task 1

We are given the set $A = \left\{\dfrac{m}{m+n} : m, n \in \mathbb{N}\right\}$. (a) Determine $\sup A$ and $\inf A$ and prove both with the $\varepsilon$ condition. (b) Do $\max A$ and $\min A$ exist? (c) For $\varepsilon = 0.001$ write down an element of $A$ that is greater than $\sup A - \varepsilon$, and an element that is less than $\inf A + \varepsilon$.

**Rešitev:**

1. For all $m, n \in \mathbb{N}$ we have $0 < m < m + n$, so $0 < \dfrac{m}{m+n} < 1$. The number $1$ is an upper bound, the number $0$ a lower bound.
2. Supremum: we choose $n = 1$. The condition $\dfrac{m}{m+1} > 1 - \varepsilon$ is the same as $\dfrac{1}{m+1} < \varepsilon$ or $m > \dfrac1\varepsilon - 1$. Such an $m \in \mathbb{N}$ exists by the Archimedean property. Both conditions hold, so $\sup A = 1$.
3. Infimum: we choose $m = 1$. The condition $\dfrac{1}{1+n} < 0 + \varepsilon$ is the same as $n > \dfrac1\varepsilon - 1$. Such an $n \in \mathbb{N}$ again exists by the Archimedean property, so $\inf A = 0$.
4. By step 1 all the inequalities are strict, so $1 \notin A$ and $0 \notin A$. There is no maximum and no minimum.
5. For $\varepsilon = 0.001$ we have $\dfrac1\varepsilon - 1 = 999$. We take $m = 1000$, $n = 1$: $\dfrac{1000}{1001} \approx 0.999001 > 0.999$. We take $m = 1$, $n = 1000$: $\dfrac{1}{1001} \approx 0.000999 < 0.001$.
6. Answer: $\sup A = 1$, $\inf A = 0$, there is no maximum and no minimum; suitable elements are, for example, $\dfrac{1000}{1001}$ and $\dfrac{1}{1001}$.

### Task 2

Let $s_n = 1 + \dfrac{1}{2^2} + \dfrac{1}{3^2} + \dots + \dfrac{1}{n^2}$. (a) Prove by induction that $s_n \le 2 - \dfrac1n$ for every $n \in \mathbb{N}$. (b) Justify that the set $S = \{s_n : n \in \mathbb{N}\}$ has a supremum, and show that $\dfrac{49}{36} < \sup S \le 2$. (c) Does $S$ have a maximum?

**Rešitev:**

1. Base case: $s_1 = 1$ and $2 - \dfrac11 = 1$, so $s_1 \le 2 - \dfrac11$.
2. Induction hypothesis: $s_n \le 2 - \dfrac1n$. Then $s_{n+1} = s_n + \dfrac{1}{(n+1)^2} \le 2 - \dfrac1n + \dfrac{1}{(n+1)^2}$.
3. We have to show that $2 - \dfrac1n + \dfrac{1}{(n+1)^2} \le 2 - \dfrac{1}{n+1}$, which is the same as $\dfrac{1}{(n+1)^2} \le \dfrac1n - \dfrac{1}{n+1} = \dfrac{1}{n(n+1)}$.
4. The last inequality is the same as $n \le n + 1$ (we multiply both sides by $n(n+1)^2 > 0$) and is therefore true. So $s_{n+1} \le 2 - \dfrac{1}{n+1}$; by the principle of induction the statement holds for all $n$.
5. The set $S$ is non-empty ($s_1 = 1 \in S$) and bounded above: $s_n \le 2 - \dfrac1n < 2$. By the completeness axiom $\sup S$ exists. Since $2$ is an upper bound and the supremum is the least upper bound, $\sup S \le 2$.
6. Lower estimate: $s_3 = 1 + \dfrac14 + \dfrac19 = \dfrac{49}{36}$ and $s_4 = s_3 + \dfrac1{16} > s_3$. Since $\sup S \ge s_4$, we have $\sup S > \dfrac{49}{36} \approx 1.361$.
7. There is no maximum: for every $n$ we have $s_{n+1} = s_n + \dfrac{1}{(n+1)^2} > s_n$, so no element of $S$ is the largest.
8. Answer: $s_n \le 2 - \dfrac1n$ for all $n$; $\sup S$ exists, $\dfrac{49}{36} < \sup S \le 2$, and there is no maximum.

### Task 3

State precisely the completeness axiom and the Archimedean property. Prove the Archimedean property. Then justify why neither of the assumptions “non-empty” and “bounded above” may be left out of the axiom, and why the statement of the axiom does not hold in $\mathbb{Q}$.

**Rešitev:**

1. Completeness axiom: every non-empty subset of $\mathbb{R}$ that is bounded above has a supremum in $\mathbb{R}$.
2. Archimedean property: the set $\mathbb{N}$ is not bounded above; for every $x \in \mathbb{R}$ there exists $n \in \mathbb{N}$ with $n > x$.
3. Proof by contradiction: suppose that $\mathbb{N}$ is bounded above. Since it is non-empty, by the axiom $s = \sup \mathbb{N}$ exists.
4. The number $s - 1$ is less than $s$, so it is not an upper bound: there exists $n \in \mathbb{N}$ with $n > s - 1$. Then $n + 1 \in \mathbb{N}$ and $n + 1 > s$, which contradicts the fact that $s$ is an upper bound. So $\mathbb{N}$ is not bounded above.
5. “Non-empty”: for the empty set every real number is an upper bound (the condition $a \le M$ for all $a \in \emptyset$ is vacuously satisfied). There is no least upper bound, because there is no smallest real number.
6. “Bounded above”: a set with no upper bound, for example $\mathbb{N}$, does not have a single upper bound, and so it has no least one either.
7. In $\mathbb{Q}$: the set $B = \{x \in \mathbb{Q} : x^2 < 2\}$ is non-empty ($1 \in B$) and bounded above by $2$. In $\mathbb{R}$ we have $\sup B = \sqrt2$. If $B$ had a least upper bound $q \in \mathbb{Q}$, then $q \ge 1$ (because $1 \in B$) and $q \ne \sqrt2$, because $\sqrt2$ is not rational. If $q < \sqrt2$, then by the density of $\mathbb{Q}$ there exists a fraction $r$ with $q < r < \sqrt2$; it is in $B$ (since $0 < r < \sqrt2$, we have $r^2 < 2$), so $q$ is not an upper bound. If $q > \sqrt2$, there exists a fraction $r$ with $\sqrt2 < r < q$; it is a smaller upper bound. In both cases we get a contradiction.
8. Conclusion: completeness is the property that distinguishes $\mathbb{R}$ from $\mathbb{Q}$; both assumptions are needed, and the Archimedean property follows from the axiom.

## Drugače: Na sliki

Draw a number line and on it the set $A = \{1 - \tfrac1n\}$: the points $0$, $0.5$, $0.67$, $0.75$, $0.8$, ... The points crowd together towards $1$ but do not reach it.

Now imagine a wall that you push from right to left. The wall is an upper bound as long as all the points are to the left of it. At $2$ the wall does not touch anything yet. At $1$ the points almost touch the wall. If you push it just a little further, to $1 - \varepsilon$, some points are already to the right of it. The supremum is the last place where the wall still stands.

The completeness axiom says: on the real line such a last place always exists. On a line made only of fractions the wall could come to rest in the “hole” at $\sqrt2$, where there is no number.

## Drugače: Korak za korakom s številkami

A recipe for determining $\sup A$:

1. Write out a few elements and put them in order. For $A = \{1 - \tfrac1n\}$: $0$, $0.5$, $0.667$, $0.75$ and so on.
2. Guess a candidate $M$ (what the elements approach, or which is the largest): $M = 1$.
3. Check that $M$ is an upper bound: $1 - \tfrac1n \le 1$.
4. For a general $\varepsilon > 0$ find an element above $M - \varepsilon$: $n > \tfrac1\varepsilon$. In numbers: $\varepsilon = 0.1$ gives $n = 11$, $\varepsilon = 0.01$ gives $n = 101$.
5. Decide whether $M \in A$: here it is not, so there is no maximum.

A recipe for induction:

1. Write $T(n)$ and $T(n+1)$ one below the other, so that you see the difference.
2. Check the base case with numbers.
3. In the step start with the left-hand side of $T(n+1)$, insert the hypothesis $T(n)$ into it and transform it into the right-hand side.

## Drugače: Bolj natančno

**The Archimedean property.** Suppose that $\mathbb{N}$ is bounded above. By the completeness axiom $s = \sup \mathbb{N}$ exists. The number $s - 1$ is not an upper bound, so there exists $n \in \mathbb{N}$ with $n > s - 1$. Then $n + 1 > s$ and $n + 1 \in \mathbb{N}$, which contradicts the fact that $s$ is an upper bound.

**The existence of $\sqrt2$.** Let $A = \{x \ge 0 : x^2 < 2\}$ and $s = \sup A$ (it exists, because $1 \in A$ and $2$ is an upper bound). If $s^2 < 2$ were true, then for a small enough $h \in (0, 1)$ we would have $(s + h)^2 \le s^2 + h(2s + 1) < 2$, so $s + h \in A$, a contradiction. If $s^2 > 2$ were true, then $s - h$ for a small $h > 0$ would still be an upper bound, a contradiction. So $s^2 = 2$.

**$\sqrt2$ is not rational.** If $\sqrt2 = \tfrac{p}{q}$ with coprime $p, q$, then $p^2 = 2q^2$, so $p$ is even, $p = 2k$, and $q^2 = 2k^2$, so $q$ is even too. A contradiction.

**The density of $\mathbb{Q}$.** Between any two numbers $a < b$ there lies a fraction: choose $n > \tfrac{1}{b - a}$ and the smallest integer $m > na$; then $a < \tfrac{m}{n} < b$.

**Induction and well-ordering.** The principle of induction is equivalent to the statement that every non-empty subset of $\mathbb{N}$ has a smallest element. If $T(n)$ did not hold for all $n$, take the smallest $n$ for which it does not hold. It is not $1$ (base case), so $T(n-1)$ holds, and by the step $T(n)$ holds as well. A contradiction. **Strong induction**: in the step we may assume $T(1), \dots, T(n)$ all at once.

## Preveri se

? What does the completeness axiom say?
- Every non-empty subset of $\mathbb{R}$ that is bounded above has a maximum.
~ A maximum is not guaranteed: $[0, 1)$ is bounded but has no largest element. What is guaranteed is a supremum.
+ Every non-empty subset of $\mathbb{R}$ that is bounded above has a supremum in $\mathbb{R}$.
- Every subset of $\mathbb{R}$ has a supremum in $\mathbb{R}$.
~ It does not work without boundedness: $\mathbb{N}$ is not bounded above and has no real supremum.
> Completeness guarantees a least upper bound for every non-empty set that is bounded above; in $\mathbb{Q}$ this does not hold.

? What is true for $A = (0, 1)$?
- $\sup A = 1$ and $\max A = 1$.
~ $1 \notin A$, so $1$ is not the maximum. The supremum is not necessarily an element of the set.
- The supremum does not exist, because $1$ is not in the set.
~ The supremum may lie outside the set; here $1$ is the least upper bound.
+ $\sup A = 1$, the maximum does not exist.
> $1$ is an upper bound, and for every $\varepsilon > 0$ there is some element above $1 - \varepsilon$; since $1 \notin A$, there is no maximum.

? A “proof”: if $n > n + 1$, then $n + 1 > n + 2$, so $n > n + 1$ holds for all $n$. What is wrong?
- The induction step is wrong.
~ The step is correct: you add $1$ to the inequality. The mistake is elsewhere.
+ The base case is missing: $1 > 2$ is not true.
- Nothing, the induction is carried out correctly.
~ The statement is obviously false, so the proof cannot be all right. Without a base case the dominoes never start falling.
> The step is valid, but without a true base case nothing follows from it.

? For $A = \{1 - \tfrac1n : n \in \mathbb{N}\}$ and $\varepsilon = 0.05$: which $n$ is certain to give $1 - \tfrac1n > 1 - \varepsilon$?
- $n = 20$
~ $1 - \tfrac{1}{20} = 0.95$ is equal to $1 - \varepsilon$, not greater. The strict inequality $n > \tfrac1\varepsilon$ is needed.
+ $n = 21$
- $n = 5$
~ Here $\tfrac1n = 0.2 > 0.05$, and the element $0.8$ is below $0.95$. The condition is $n > \tfrac1\varepsilon = 20$.
> $1 - \tfrac1n > 1 - \varepsilon \iff n > \tfrac1\varepsilon = 20$, so $n = 21$: $1 - \tfrac{1}{21} \approx 0.952 > 0.95$.

? Determine the $\sup$ and $\inf$ of the set $B = \{(-1)^n + \tfrac1n : n \in \mathbb{N}\}$.
- $\sup B = 2$, $\inf B = -1$
~ You would get $2$ from $1 + 1$, but for $n = 1$ we have $(-1)^1 = -1$. For even $n$ the largest element is $1 + \tfrac12$.
- $\sup B = \tfrac32$, $\inf B = 0$
~ $0$ is only the first element ($n = 1$). Odd $n \ge 3$ give $-\tfrac23$, $-\tfrac45$, ..., which are less than $0$.
+ $\sup B = \tfrac32$, $\inf B = -1$
> Even $n$: $1 + \tfrac1n$, the largest for $n = 2$, so $\sup B = \max B = \tfrac32$. Odd $n$: $-1 + \tfrac1n > -1$, and they come arbitrarily close to $-1$, so $\inf B = -1$, and there is no minimum.

:::simboli
n | natural number
n_0 | starting value of the induction | | | the statement holds for all n ≥ n₀
T | statement that depends on n | | | T(n) ⇒ T(n+1) is the induction step
A | set of real numbers
a | element of the set A
M | upper bound of the set A; the least upper bound is the supremum | a \le M | | M = sup A if M is the least upper bound
\varepsilon | arbitrarily small positive number | | | ε > 0
:::
