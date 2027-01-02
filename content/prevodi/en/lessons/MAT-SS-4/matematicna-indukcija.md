---
izvirnik: b0dfbc362304
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

*(Higher Level) The Matura tests mathematical induction only at the Higher Level.*

In the 16th century the Sicilian mathematician Francesco Maurolico was proving properties of the natural numbers, among them that the sum of the first odd numbers is always a perfect square. He was not satisfied with checking the rule for a few examples. He showed that if it holds for one number, it also holds for the next. A century later Blaise Pascal proved properties of his triangle in the same way, but the name **mathematical induction** became established only in the 19th century.

A coach who sets out cones in a square before training faces the same question. One cone, then another $3$ around it to make a $2 \times 2$ square, then another $5$ for a $3 \times 3$ square. Does this work for every square, even $100 \times 100$? Checking a hundred examples is not a proof for all natural numbers. Induction is a tool with which we cover infinitely many cases in two steps.

## Razlaga

**One example from start to finish.** We write a statement for all natural numbers $n$ as $P(n)$. Here it is

$$P(n):\quad 1 + 3 + 5 + \dots + (2n - 1) = n^2$$

The left-hand side is the sum of the first $n$ odd numbers; $2n - 1$ is the $n$th odd number.

For $n = 1$: the left-hand side is $1$, the right-hand side $1^2 = 1$. For $n = 4$: $1 + 3 + 5 + 7 = 16 = 4^2$. The statement holds for the first few cases.

Now suppose that the statement already holds for some number $n$, that is, that the sum of the first $n$ odd numbers is $n^2$. The next odd number is $2(n + 1) - 1 = 2n + 1$. If we add it:

$$1 + 3 + \dots + (2n - 1) + (2n + 1) = n^2 + 2n + 1$$

The right-hand side is $(n + 1)^2$. So the statement also holds for $n + 1$. With cones: you extend the $n \times n$ square with a strip of $2n + 1$ cones (a row and a column of $n$ each, plus the corner) and get the $(n + 1) \times (n + 1)$ square.

**Why this is enough.** It holds for $1$. Because it holds for $1$, it holds for $2$. Because it holds for $2$, it holds for $3$. And so on without end: we reach every natural number in finitely many steps.

**The general procedure.** A proof by **mathematical induction** (Slovenian books also call it **popolna indukcija**) has two parts:

1. **Base case:** we check that $P(1)$ is true.
2. **Induction step:** we assume that $P(n)$ is true for some natural number $n$ (this is the **induction hypothesis**), and from this we derive $P(n + 1)$.

If both parts are proved, $P(n)$ holds for all natural numbers. The simulation below, “Dominoes: base case and induction step”, shows this with a row of dominoes: the base case is the push on the first domino, and the step says that every falling domino knocks over the next. Choose a false formula, check the step and the base case, and watch which dominoes fall.

:::premisli
What happens if we prove only the induction step and do not check the base case? Predict using the dominoes.
---
We do not know whether any domino falls at all. The step only says that the fall of one causes the fall of the next. The statement “$2n + 1$ is divisible by $2$” has a correct step ($2(n + 1) + 1$ is $2$ greater than $2n + 1$), but the base case fails: $3$ is not even. The statement does not hold for any $n$.
:::

**When a statement holds only from later on.** Some statements hold only from some $n_0$ onwards. Then the base case checks $P(n_0)$, and we prove the step for all $n \ge n_0$.

**What the step looks like in practice.** We write down what we assume ($P(n)$) and what we want to get ($P(n + 1)$). Then we rewrite the expression for $n + 1$ so that the expression from the hypothesis appears in it, and we replace it. This is the only place where we use the hypothesis.

:::premisli
Why may we not start the step by writing down $P(n + 1)$ and rewriting it until we get something true, for example $0 = 0$?
---
Because in that way we would prove that something true follows from $P(n + 1)$, not that $P(n + 1)$ is true. Even from a false statement we can derive a true one: by squaring $1 = -1$ we get $1 = 1$. The path must lead from the hypothesis $P(n)$ to $P(n + 1)$.
:::

## Rešeni primeri

### Example 1: matches in a tournament

In a volleyball tournament every team plays every other team exactly once. When a new team enters, it plays a match with every team that entered before it: the second team brings $1$ match, the third $2$, and the $(n + 1)$th $n$ matches. So with $n + 1$ teams there are $1 + 2 + \dots + n$ matches. Prove that this sum is equal to $\frac{n(n + 1)}{2}$, and calculate the number of matches for $11$ teams.

**Podatki:** every team plays every other team once; the number of teams is $n + 1 = 11$, so $n = 10$
**Iščemo:** a proof of the statement $P(n)$ for all $n \in \mathbb{N}$ and the number of matches for $n = 10$

:::formula
$P(n)$: $1 + 2 + \dots + n = \dfrac{n(n + 1)}{2}$
:::

**Rešitev:**

1. Base case, $n = 1$: the left-hand side is $1$, the right-hand side $\frac{1 \cdot 2}{2} = 1$. True.
2. Hypothesis: for some $n$ we have $1 + 2 + \dots + n = \frac{n(n + 1)}{2}$.
3. Goal: $1 + 2 + \dots + n + (n + 1) = \frac{(n + 1)(n + 2)}{2}$.
4. We replace the first $n$ terms using the hypothesis: the sum is $\frac{n(n + 1)}{2} + (n + 1)$.
5. Take out the common factor $n + 1$: $\frac{n(n + 1)}{2} + (n + 1) = (n + 1)\left(\frac{n}{2} + 1\right) = \frac{(n + 1)(n + 2)}{2}$, which is the goal.
6. By induction the statement holds for all natural numbers.
7. For $11$ teams: $\frac{10 \cdot 11}{2} = 55$.
8. Answer: the sum is always $\frac{n(n + 1)}{2}$; a tournament with $11$ teams has $55$ matches.

### Example 2: divisibility

Prove that $n^3 + 2n$ is divisible by $3$ for every natural number $n$.

**Podatki:** the expression $n^3 + 2n$, $n \in \mathbb{N}$, the divisor $3$
**Iščemo:** a proof that $3 \mid n^3 + 2n$ for all $n$

:::formula
$(n + 1)^3 = n^3 + 3n^2 + 3n + 1$; a sum of multiples of $3$ is a multiple of $3$.
:::

**Rešitev:**

1. Base case, $n = 1$: $1^3 + 2 \cdot 1 = 3$, divisible by $3$.
2. Hypothesis: $n^3 + 2n = 3k$ for some integer $k$.
3. Expand the expression for $n + 1$: $(n + 1)^3 + 2(n + 1) = n^3 + 3n^2 + 5n + 3$.
4. Rearrange so that the expression from the hypothesis appears: $n^3 + 3n^2 + 5n + 3 = (n^3 + 2n) + 3(n^2 + n + 1)$.
5. By the hypothesis the first bracket is $3k$, and the second term is clearly a multiple of $3$: together $3(k + n^2 + n + 1)$.
6. Answer: $n^3 + 2n$ is divisible by $3$ for every natural number (check: $n = 4$ gives $72 = 3 \cdot 24$).

### Example 3: two scoring systems

In a computer game you can choose “doubling” scoring, which brings you $2^n$ points in the $n$th round, or “square” scoring, which brings $n^2$ points. From which round onwards is doubling always better?

**Podatki:** points in round $n$: $2^n$ or $n^2$, $n \in \mathbb{N}$
**Iščemo:** the smallest $n_0$ such that $2^n > n^2$ holds for all $n \ge n_0$, and a proof

:::formula
Induction with the base case at $n_0$: check $P(n_0)$, then the step $P(n) \Rightarrow P(n + 1)$ for $n \ge n_0$.
:::

**Rešitev:**

1. A table: $n = 1, 2, 3, 4, 5$ gives $2^n = 2, 4, 8, 16, 32$ and $n^2 = 1, 4, 9, 16, 25$. At $n = 3$ the square is greater, at $2$ and $4$ they are equal, and from $5$ onwards doubling leads. Conjecture: $n_0 = 5$.
2. Base case, $n = 5$: $32 > 25$. True.
3. Hypothesis: $2^n > n^2$ for some $n \ge 5$.
4. Step: $2^{n + 1} = 2 \cdot 2^n > 2n^2$ by the hypothesis.
5. We still have to show that $2n^2 \ge (n + 1)^2$. The difference is $2n^2 - (n + 1)^2 = (n - 1)^2 - 2$.
6. For $n \ge 5$ we have $(n - 1)^2 \ge 16$, so the difference is positive and $2^{n + 1} > (n + 1)^2$. (The difference is positive already from $n = 3$ onwards, since $2^2 - 2 > 0$; so the step holds for $n \ge 3$.)
7. Answer: from round $5$ onwards doubling always brings more points. At $n = 3$ the statement is not true, so we may not place the base case at $n = 1$.

### Example 4: your turn

In the Towers of Hanoi you move a tower of $n$ discs to another peg; a larger disc may never lie on a smaller one. The smallest number of moves $H_n$ satisfies the relation $H_1 = 1$ and $H_{n + 1} = 2H_n + 1$: you move the top $n$ discs, then the largest one, then the $n$ discs again. Prove that $H_n = 2^n - 1$, and calculate $H_6$.

**Podatki:** $H_1 = 1$, $H_{n + 1} = 2H_n + 1$, $n = 6$
**Iščemo:** a proof of $H_n = 2^n - 1$ and the number of moves $H_6$

:::formula
$P(n)$: $H_n = 2^n - 1$
:::

**Rešitev:**

1. Base case: $H_1 = 1$ and $2^1 - 1 = 1$. True.
2. Hypothesis: $H_n = 2^n - 1$ for some $n$.
3. Substitute the hypothesis into the relation and simplify $2(2^n - 1) + 1$. Calculate $H_6$ as well, then check. In the simulation below, “Towers of Hanoi: 2ⁿ − 1 moves”, you can count the number of moves for small $n$ yourself.

:::premisli
What do you get in the step, and what is $H_6$?
---
$H_{n + 1} = 2(2^n - 1) + 1 = 2^{n + 1} - 2 + 1 = 2^{n + 1} - 1$, which is $P(n + 1)$. For six discs you need $H_6 = 2^6 - 1 = 63$ moves.
:::

## Pogoste napake

- **“I have checked enough examples.”** The expression $n^2 + n + 41$ gives a prime number for all $n$ from $1$ to $39$, but at $n = 40$ it gives $1681 = 41^2$. Examples can lead to a conjecture, but only induction gives a proof.
- **No base case.** The step for the statement “$2n + 1$ is even” is correct, but the base case fails and the statement is false for all $n$. Always check the base case, even if it seems obvious.
- **The base case in the wrong place.** For $2^n > n^2$ the base case $n = 1$ is true ($2 > 1$), but the step from $1$ to $2$ fails ($4 > 4$ is not true), and we proved it only for $n \ge 3$. Nor is $n = 3$ a base case, because $8 < 9$. The base case must be at a point from which the step works without interruption.
- **“We assume what we are proving.”** The induction hypothesis is not the statement for all $n$, only for one arbitrarily chosen number. A proof that starts with $P(n + 1)$ and arrives at $0 = 0$ is circular. The step must go from $P(n)$ to $P(n + 1)$.
- **The hypothesis is not used.** If in the step you only expand the expression for $n + 1$ and do not insert $P(n)$, you prove nothing. In the expression for $n + 1$ find the part that is equal to the expression from the hypothesis.

## Povzetek

- **Mathematical induction** proves the statement $P(n)$ for all natural numbers $n \ge n_0$.
- **Base case:** check $P(n_0)$, usually $n_0 = 1$.
- **Step:** from the hypothesis $P(n)$ derive $P(n + 1)$; make sure the hypothesis is really used.
- **Sums:** replace the first $n$ terms using the hypothesis and add the $(n + 1)$th term.
- **Divisibility:** write the expression for $n + 1$ as the expression for $n$ plus an obvious multiple of the divisor.
- **Inequalities:** use the hypothesis, then also prove an auxiliary inequality.
- The base case is at the smallest $n_0$ for which the statement is true and from which the step holds.
- A few checked examples are not a proof.

## Ponovitev

**Formule**
- Base case: check $P(n_0)$, usually $n_0 = 1$ (learn by heart)
- Step: from $P(n)$ derive $P(n + 1)$ for every $n \ge n_0$ (learn by heart)

**Postopek**
1. Write down the statement $P(n)$ and check the base case $P(n_0)$.
2. Write down the hypothesis $P(n)$ and the goal $P(n + 1)$.
3. Rewrite the expression for $n + 1$ so that the expression from $P(n)$ appears: for a sum separate the $(n + 1)$th term, for divisibility write the expression for $n$ plus a multiple of the divisor.
4. Replace this part using the hypothesis.
5. Arrive at $P(n + 1)$ and write the conclusion.

**Pazi na**
- Do not leave out the base case; place it where the step starts to work.
- The step goes from $P(n)$ to $P(n + 1)$; do not start with $P(n + 1)$.
- Really use the hypothesis, otherwise you have proved nothing.

## Za maturo

### Question 1 (Higher Level): shorter structured question, 7 marks, Paper 1 (no calculator)

A sequence is given recursively: $a_1 = 2$ and $a_{n+1} = 3a_n - 2$ for every natural number $n$.

a) Calculate the terms $a_2$, $a_3$, $a_4$ and $a_5$, and make a conjecture about the general term $a_n$. (2 marks)
b) Prove the conjecture by mathematical induction. (3 marks)
c) Which term of the sequence is equal to $730$? (2 marks)

**Rešitev:**

1. a) $a_2 = 3 \cdot 2 - 2 = 4$, $a_3 = 3 \cdot 4 - 2 = 10$, $a_4 = 3 \cdot 10 - 2 = 28$, $a_5 = 3 \cdot 28 - 2 = 82$.
2. a) If we subtract $1$ from the terms, we get $1, 3, 9, 27, 81$, which are powers of $3$. Conjecture: $a_n = 3^{n-1} + 1$.
3. b) Base case, $n = 1$: $3^0 + 1 = 2 = a_1$. True.
4. b) Hypothesis: for some natural number $n$ we have $a_n = 3^{n-1} + 1$. Goal: $a_{n+1} = 3^n + 1$.
5. b) By the recursive rule and the hypothesis, $a_{n+1} = 3a_n - 2 = 3\left(3^{n-1} + 1\right) - 2 = 3^n + 1$, which is the goal. By the principle of mathematical induction the conjecture holds for all natural numbers.
6. c) Solve the equation $3^{n-1} + 1 = 730$: $3^{n-1} = 729 = 3^6$, so $n - 1 = 6$ and $n = 7$.
7. Answer: a) $a_2 = 4$, $a_3 = 10$, $a_4 = 28$, $a_5 = 82$, conjecture $a_n = 3^{n-1} + 1$; b) the conjecture is proved; c) $730$ is the seventh term.

**Točkovanje:** a) 1 mark for the terms $4, 10, 28, 82$, 1 mark for the conjecture $a_n = 3^{n-1} + 1$; b) 1 mark for the base case, 1 mark for writing down the hypothesis and the goal, 1 mark for the step using the hypothesis and the conclusion; c) 1 mark for the equation $3^{n-1} = 729$, 1 mark for the answer $n = 7$.

### Question 2 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

For every natural number $n$ let $S_n = \dfrac{1}{1 \cdot 2} + \dfrac{1}{2 \cdot 3} + \ldots + \dfrac{1}{n(n + 1)}$.

a) Calculate $S_1$, $S_2$ and $S_3$, and make a conjecture about the value of $S_n$. (2 marks)
b) Prove the conjecture from a) by mathematical induction. (3 marks)
c) Calculate the sum of the series $\dfrac{1}{1 \cdot 2} + \dfrac{1}{2 \cdot 3} + \dfrac{1}{3 \cdot 4} + \ldots$ and determine the smallest $n$ for which $S_n$ differs from the sum of the series by less than $0.01$. (3 marks)
d) For the sum $T_n = \dfrac{1}{1 \cdot 3} + \dfrac{1}{2 \cdot 4} + \ldots + \dfrac{1}{n(n + 2)}$ we have $T_1 = \dfrac{1}{3} = \dfrac{1}{1 + 2}$. Following the example of the conjecture from a), a student therefore concludes that $T_n = \dfrac{n}{n + 2}$ for every $n$. Disprove this conjecture. (2 marks)

**Rešitev:**

1. a) $S_1 = \dfrac{1}{2}$, $S_2 = \dfrac{1}{2} + \dfrac{1}{6} = \dfrac{2}{3}$, $S_3 = \dfrac{2}{3} + \dfrac{1}{12} = \dfrac{3}{4}$. Conjecture: $S_n = \dfrac{n}{n + 1}$.
2. b) Base case, $n = 1$: $S_1 = \dfrac{1}{2} = \dfrac{1}{1 + 1}$. True.
3. b) Hypothesis: for some $n$ we have $S_n = \dfrac{n}{n + 1}$. Goal: $S_{n+1} = \dfrac{n + 1}{n + 2}$.
4. b) We add the next term to the sum and use the hypothesis: $S_{n+1} = S_n + \dfrac{1}{(n + 1)(n + 2)} = \dfrac{n}{n + 1} + \dfrac{1}{(n + 1)(n + 2)} = \dfrac{n^2 + 2n + 1}{(n + 1)(n + 2)} = \dfrac{(n + 1)^2}{(n + 1)(n + 2)} = \dfrac{n + 1}{n + 2}$. This is the goal, so by induction the conjecture holds for every $n$.
5. c) The sum of the series is the limit of the sequence of partial sums: $S = \lim\limits_{n \to \infty} \dfrac{n}{n + 1} = \lim\limits_{n \to \infty} \dfrac{1}{1 + \frac{1}{n}} = 1$.
6. c) The difference from the sum is $1 - S_n = 1 - \dfrac{n}{n + 1} = \dfrac{1}{n + 1}$. The condition $\dfrac{1}{n + 1} < 0.01$ gives $n + 1 > 100$, so $n > 99$.
7. c) The smallest such $n$ is $100$. At $n = 99$ the difference is exactly $0.01$, which is not less than $0.01$.
8. d) $T_2 = \dfrac{1}{3} + \dfrac{1}{8} = \dfrac{11}{24}$, but the conjecture predicts $T_2 = \dfrac{2}{2 + 2} = \dfrac{1}{2} = \dfrac{12}{24}$.
9. d) Since $\dfrac{11}{24} \ne \dfrac{1}{2}$, $n = 2$ is a counterexample and the conjecture is false. The fact that it holds for $n = 1$ is only the base case, and without the step there is no proof.
10. Answer: a) $S_n = \dfrac{n}{n + 1}$; b) the conjecture is proved; c) the sum of the series is $1$, the smallest $n$ is $100$; d) the conjecture is false, a counterexample is $n = 2$.

**Točkovanje:** a) 1 mark for the sums $\dfrac{1}{2}$, $\dfrac{2}{3}$ and $\dfrac{3}{4}$, 1 mark for the conjecture $S_n = \dfrac{n}{n + 1}$; b) 1 mark for the base case, 1 mark for adding the term $\dfrac{1}{(n + 1)(n + 2)}$ using the hypothesis, 1 mark for rewriting to $\dfrac{n + 1}{n + 2}$ and the conclusion; c) 1 mark for the sum of the series $1$ as the limit of partial sums, 1 mark for the inequality $\dfrac{1}{n + 1} < \dfrac{1}{100}$, 1 mark for the answer $n = 100$; d) 1 mark for $T_2 = \dfrac{11}{24}$, 1 mark for the comparison with $\dfrac{1}{2}$ and the conclusion that the conjecture is false.

### Oral question 1

:::premisli
(Higher Level) Describe the principle of mathematical induction and explain why we need the base case and the induction step.
---
With mathematical induction we prove statements $P(n)$ that are supposed to hold for all natural numbers $n \ge n_0$. In the base case we check that $P(n_0)$ is true, usually $P(1)$. In the induction step we assume that $P(n)$ is true for some natural number $n$, and from this we derive $P(n + 1)$. The base case provides the start and the step the transfer to the next number, so the statement holds for $n_0$, $n_0 + 1$, $n_0 + 2$ and so on. Without the base case the step proves nothing, and without the step the statement holds only for the cases checked.
:::

### Oral question 2

:::premisli
(Higher Level) Prove by mathematical induction that $1 + 2 + 2^2 + \ldots + 2^{n-1} = 2^n - 1$ for every natural number $n$.
---
Base case: for $n = 1$ the left-hand side is $1$ and the right-hand side $2^1 - 1 = 1$, so the statement is true. Assume that for some natural number $n$ we have $1 + 2 + \ldots + 2^{n-1} = 2^n - 1$. For $n + 1$ we add the next term $2^n$ to the sum and by the hypothesis get $2^n - 1 + 2^n = 2 \cdot 2^n - 1 = 2^{n+1} - 1$. This is the statement for $n + 1$, so by the principle of mathematical induction it holds for all natural numbers.
:::

### Oral question 3

:::premisli
(Higher Level) Give an example of a statement that holds only from some natural number onwards, and explain how we prove it by induction.
---
An example is the inequality $n! > 2^n$, which holds for all $n \ge 4$ but not for $n = 3$, since $3! = 6 < 8$. We check the base case at $n = 4$, where $4! = 24 > 16 = 2^4$. In the step we assume $n! > 2^n$ for some $n \ge 4$ and get $(n + 1)! = (n + 1) \cdot n! > (n + 1) \cdot 2^n > 2 \cdot 2^n = 2^{n+1}$. Here we used $n + 1 > 2$, which is true for $n \ge 4$, so it follows from the base case and the step that the inequality holds for all $n \ge 4$.
:::

## Drugače: Z analogijo

Imagine a climbing wall with holds at equal distances. A climber reaches every hold if two things are true: they can reach the first one from the ground, and from each one they can reach the next. The first is the base case, the second the induction step.

If the first is missing (the first hold is too high), the climber never starts, although carrying on would be easy. If a hold is missing between holds $7$ and $8$, they only get to the seventh. The climber has never tried out the whole wall; it is enough to know that every move is possible.

## Drugače: Bolj natančno

**The principle of mathematical induction.** Let $P(n)$ be a proposition for every natural number $n$. If $P(1)$ is true and $P(n) \Rightarrow P(n + 1)$ holds for every $n \in \mathbb{N}$, then $P(n)$ is true for all $n \in \mathbb{N}$.

**Why the principle holds.** Suppose that the set of numbers for which $P(n)$ does not hold were non-empty. Every non-empty set of natural numbers has a least element; denote it by $m$. Since $P(1)$ holds, $m > 1$, so $m - 1$ is a natural number and $P(m - 1)$ holds, because $m$ is the smallest counterexample. By the step, $P(m)$ then holds too, which is a contradiction.

**Variants.** The base case can be at $n_0$ instead of at $1$; the proof then holds for $n \ge n_0$. In **strong induction** we assume in the step that $P(k)$ holds for all $k$ from $n_0$ to $n$, not just for $n$; this is handy when the expression for $n + 1$ depends on several previous ones.

## Preveri se

? Which part does NOT belong in a proof by mathematical induction?
- Checking the statement for the smallest number $n_0$.
~ This is the base case; without it the proof is not valid.
- The assumption that the statement holds for some $n$.
~ This is the induction hypothesis, from which we derive the step.
+ Checking the statement for a hundred randomly chosen numbers.
- Deriving the statement for $n + 1$ from the statement for $n$.
~ This is the induction step, the central part of the proof.
> Checking examples is useful for a conjecture but is not part of the proof: even a hundred correct examples do not guarantee the hundred and first.

? (no calculator) What is the smallest number of moves you need for a Tower of Hanoi with $7$ discs?
= 127 | 0
~ 128 | That is $2^7$; you forgot to subtract $1$. For one disc $2^1 = 2$, but you need only $1$ move.
~ 49 | That is $7^2$. The number of moves roughly doubles with every disc, it does not grow like a square.
~ 14 | That is $2 \cdot 7$. We have $H_{n + 1} = 2H_n + 1$, so the number of moves doubles each time; it is not increased by a fixed amount.
> $H_7 = 2^7 - 1 = 127$.

? For the statement $2^n > n^2$ the base case holds at $n = 5$, and the step is proved for all $n \ge 3$. What follows?
- The statement holds for all $n \ge 3$.
~ The step without a base case at $3$ tells us nothing: for $n = 3$ we have $8 < 9$. The chain starts at the base case.
- The statement holds for all natural numbers.
~ The base case is only at $5$; for $n = 3$ the statement is clearly false.
+ The statement holds for all $n \ge 5$.
> The dominoes fall from the first one we knock over: the base case at $5$ and the step for $n \ge 3$ (so also for $n \ge 5$) make the statement hold for all $n \ge 5$.

? A “proof” of the statement $1 + 2 + \dots + n = \frac{n^2 + n + 2}{2}$ (a false statement): the step $\frac{n^2 + n + 2}{2} + (n + 1) = \frac{(n + 1)^2 + (n + 1) + 2}{2}$ is a calculation without a mistake. Where is the mistake?
+ In the base case: for $n = 1$ the left-hand side is $1$, but the right-hand side is $2$.
- In the step, because the calculation cannot be checked.
~ The step is correct: both sides are $\frac{n^2 + 3n + 4}{2}$. The problem is elsewhere.
- Nowhere: since the step is correct, the statement is proved.
~ The step alone only says that the fall of one domino would knock over the next; the first one does not fall.
- In the hypothesis, because we may not assume that the statement holds.
~ The hypothesis for one $n$ is part of every induction; it is wrong only if we start with it at $n + 1$.
> Without the base case the step proves nothing. The correct formula is $\frac{n(n + 1)}{2}$.

? At a domino-toppling competition $500$ dominoes are set up. Every falling domino knocks over the next, but the gap between the $120$th and the $121$st is too large. The first one is knocked over. How many dominoes fall?
= 120 | 0
~ 500 | Not all of them fall: the step does not hold for $120 \to 121$, so the chain breaks there.
~ 0 | The first one falls, and the step holds for all the transitions up to the $120$th domino, so all the dominoes up to this gap fall.
~ 121 | The transition $120 \to 121$ is exactly the one where the step does not hold: the $120$th domino falls but does not knock over the $121$st, so that one stays standing.
> The dominoes from the $1$st to the $120$th fall. Induction needs the step for every $n$; where it is missing, the chain stops.

<<RACUN
vrednost: 3*2-2 | 4
vrednost: 3*4-2 | 10
vrednost: 3*10-2 | 28
vrednost: 3*28-2 | 82
enako: 3*(3^(n-1)+1)-2 | 3^n+1
resi: 3^(n-1)+1=730 | n | 7
vrednost: 1/2+1/6 | 2/3
vrednost: 1/2+1/6+1/12 | 3/4
enako: n/(n+1)+1/((n+1)*(n+2)) | (n+1)/(n+2)
limita: n/(n+1) | n | oo | 1
enako: 1-n/(n+1) | 1/(n+1)
resi: 1/(n+1)=1/100 | n | 99
vrednost: 1/3+1/8 | 11/24
vrednost: 2/(2+2) | 1/2
enako: 2^n-1+2^n | 2^(n+1)-1
vrednost: factorial(4) | 24
>>

:::simboli
n | natural number | | | $n \in \mathbb{N}$
n_0 | initial number (base case) | | | the number from which onwards we prove the statement
P | statement $P(n)$ for the number $n$ | | | a proposition that is either true or false
H_n | smallest number of moves for $n$ discs | H_n = 2^n - 1 | – | Towers of Hanoi
H_1 | number of moves for one disc | H_1 = 1 | –
H_{n + 1} | number of moves for $n + 1$ discs | H_{n + 1} = 2H_n + 1 | –
k | integer (quotient) | n^3 + 2n = 3k |
:::
