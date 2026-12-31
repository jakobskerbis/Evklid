---
izvirnik: 24c03c4d50e9
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First story: on a hike you are $8\,\text{km}$ from the hut in the morning. Every hour you cover only half of the distance you still have left. The distances from the hut at the full hours are $8$; $4$; $2$; $1$; $0.5$ … kilometres.

Second story: you are driving to the seaside. For the first half hour you are stuck in a queue, then you drive at $100\,\text{km/h}$ all the time. After each hour of driving the satnav displays the average speed for the whole journey: approximately $67$, $80$, $86$, $89$ … $\text{km/h}$.

At first sight the stories have nothing in common: the first numbers decrease, the second increase. But both are lists of numbers in order (first, second, third …), and both settle down. The distance approaches $0$, and the average speed approaches $100\,\text{km/h}$, which it never exceeds. Such lists are **sequences**.

What exactly does “settle down” mean, and how do we prove it by calculation? The answer is the **limit**. Before it you will meet **monotonicity** (whether the numbers only increase or only decrease) and **boundedness** (whether they stay within some band). The limit of a function and the derivative also rest on the limit.

## Razlaga

**1. What a sequence is.** Draw the distances from the hike as dots on a number line: $8$; $4$; $2$; $1$; $0.5$ … Each dot has its own number in the order. This is exactly what a sequence is: to every natural number $n = 1, 2, 3, \ldots$ we assign a real number $a_n$. More precisely, a **sequence** is a function from the natural numbers to the real numbers. The number $a_n$ is called the **$n$th term**, and the number $n$ is the **index** (the position of the term). We write the sequence as $a_1, a_2, a_3, \ldots$ or, for short, $(a_n)$. A sequence with only finitely many terms (for example $a_1, \ldots, a_{10}$) is **finite**, otherwise it is **infinite**. We look for a limit only for infinite sequences.

**2. How we give a sequence.** For the hike we state the first term and the rule for getting the next term from a term: $a_1 = 8$ and $a_{n+1} = \dfrac{a_n}{2}$. Such a definition is **recursive**. More often we give a sequence by its **general term**, that is, by a formula for $a_n$, for example $a_n = 2 - \dfrac{1}{n}$. You calculate a term by substituting the index: $a_1 = 1$, $a_2 = 1.5$, $a_3 \approx 1.667$.

**3. Table and graph.** We show the sequence $a_n = 2 - \dfrac{1}{n}$ in a table:

| $n$ | $a_n$ | distance to $2$ |
|---|---|---|
| 1 | $1$ | $1$ |
| 2 | $1.5$ | $0.5$ |
| 5 | $1.8$ | $0.2$ |
| 10 | $1.9$ | $0.1$ |
| 100 | $1.99$ | $0.01$ |

The **graph of a sequence** consists of separate points $(n, a_n)$, not an unbroken line, because $n$ takes only natural values. For our sequence the points rise from left to right and crowd towards the horizontal line $y = 2$, which they never reach.

**4. Monotonicity.** On the graph of the sequence $2 - \dfrac{1}{n}$ every dot is higher than the previous one, like a road that goes uphill all the time. The dots from the hike go down all the time. A sequence is **increasing** if no dot is lower than the previous one: $a_{n+1} \ge a_n$ for every $n$. If every dot is strictly higher, $a_{n+1} > a_n$, it is **strictly increasing**. Similarly it is **decreasing** if $a_{n+1} \le a_n$, and **strictly decreasing** if $a_{n+1} < a_n$. A sequence that is increasing or decreasing is **monotonic**.

We prove monotonicity with the difference of consecutive terms: if it is positive for every $n$, the sequence is strictly increasing. For $a_n = 2 - \dfrac{1}{n}$:

$$a_{n+1} - a_n = \frac{1}{n} - \frac{1}{n+1} = \frac{1}{n(n+1)} > 0,$$

so the sequence is strictly increasing. For a sequence with only positive terms we can look at the quotient $\dfrac{a_{n+1}}{a_n}$ instead of the difference and compare it with $1$.

**5. Boundedness.** All the dots of the sequence $2 - \dfrac{1}{n}$ lie in a horizontal band: none is below the line $y = 1$ and none reaches the line $y = 2$. When such a band exists, the sequence is **bounded**. In symbols: a sequence is **bounded above** if there is a number $M$ such that $a_n \le M$ for every $n$. Such an $M$ is called an **upper bound**. A sequence is **bounded below** if there is a **lower bound** $m$ such that $a_n \ge m$ for every $n$. It is bounded if it is bounded above and below. For our sequence $1 \le a_n < 2$.

:::premisli
On the graph the dots get so close to the line $y = 2$ that you cannot tell them apart from it. Is some very distant term, say $a_{1000000}$, perhaps equal to $2$? Answer by calculation, not from the graph.
---
No. The fraction $\dfrac{1}{n}$ is always positive, so $a_n < 2$. The number $2$ is an upper bound, but no term reaches it.
:::

**6. Neighbourhood.** Around the line $y = L$ draw a narrow horizontal band that extends $\varepsilon$ above and below it. On the vertical axis the band covers the open interval $(L - \varepsilon, L + \varepsilon)$: all the numbers that are less than $\varepsilon$ away from $L$. This interval is called a **neighbourhood** of the number $L$ with radius $\varepsilon > 0$. The Greek letter $\varepsilon$ (epsilon) stands for a small positive number.

**7. The limit.** For the sequence $2 - \dfrac{1}{n}$ take a band around $y = 2$ with radius $\varepsilon = 0.1$. The distance of a dot from $2$ is $\dfrac{1}{n}$, so the dots $a_1$ to $a_{10}$ are outside the band ($a_{10} = 1.9$ lies exactly on the edge), and all the dots from $a_{11}$ onwards are inside it. With a narrower band they enter later, but always.

This is exactly what the limit describes. The number $L$ is the **limit** of the sequence $(a_n)$ if *every* neighbourhood of the number $L$ contains all the terms from some index onwards. In other words: outside any neighbourhood of the number $L$ there are only finitely many terms. We write

$$\lim_{n \to \infty} a_n = L.$$

A sequence that has a limit is **convergent**; a sequence without a limit is **divergent**. The sequence $a_n = (-1)^n$ jumps between $-1$ and $1$, so it is divergent: you cannot place any narrow band so that all the dots from some point onwards are inside it.

:::premisli
How many terms of the sequence $a_n = 2 - \dfrac{1}{n}$ lie outside the neighbourhood of the number $2$ with radius $\varepsilon = 0.01$? Predict before you look.
---
Exactly $100$. The distance to $2$ is $\dfrac{1}{n}$, and this is less than $0.01$ only for $n > 100$. The terms $a_1, \ldots, a_{100}$ are outside the neighbourhood (the term $a_{100} = 1.99$ is exactly on the edge, which does not belong to the open interval), and all the terms from $a_{101}$ onwards are inside.
:::

In the simulation below (“Sequences: monotonicity, boundedness, limit”) look at the graph of a sequence that has a limit. Task: find the index from which all the points stay in a narrow band around the line $y = L$, then make the band narrower. Notice: the index comes later, but it always exists.

**8. Two important connections.**

- Every convergent sequence is bounded. The converse is not true: $(-1)^n$ is bounded but not convergent.
- Every **monotonic and bounded** sequence is convergent. The distances from the hike decrease and are bounded below by $0$, so they have a limit. The same holds for the increasing average speeds, bounded by $100$.

**9. Calculating limits.** We use known limits, for example $\lim\limits_{n \to \infty} \dfrac{1}{n} = 0$ and $\lim\limits_{n \to \infty} c = c$ for a constant $c$. For convergent sequences: the limit of a sum is the sum of the limits, the limit of a product is the product of the limits, and the limit of a quotient is the quotient of the limits (if the limit of the denominator is not $0$).

For a fraction whose numerator and denominator grow without bound, we divide both by the highest power of $n$ in the denominator. This gives fractions with a constant in the numerator and a power of $n$ in the denominator, which tend to $0$.

## Rešeni primeri

### Example 1 (easier)

The sequence with general term $a_n = \dfrac{n+2}{2n}$ is given. Write down the first four terms and find whether the sequence is monotonic.

**Podatki:** $a_n = \dfrac{n+2}{2n}$, we are interested in the terms $a_1$ to $a_4$
**Iščemo:** $a_1, a_2, a_3, a_4$ and monotonicity

:::formula
A sequence is strictly decreasing if $a_{n+1} - a_n < 0$ for every $n$.
:::

**Rešitev:**

1. We substitute the indices: $a_1 = \dfrac{3}{2}$, $a_2 = 1$, $a_3 = \dfrac{5}{6}$, $a_4 = \dfrac{3}{4}$. The terms are getting smaller, but four terms are not yet a proof.
2. We rewrite the term: $a_n = \dfrac{n}{2n} + \dfrac{2}{2n} = \dfrac{1}{2} + \dfrac{1}{n}$.
3. The difference of consecutive terms: $a_{n+1} - a_n = \dfrac{1}{n+1} - \dfrac{1}{n} = -\dfrac{1}{n(n+1)}$.
4. The denominator $n(n+1)$ is positive, so the difference is negative for every $n$.
5. Answer: the first four terms are $\dfrac{3}{2}$, $1$, $\dfrac{5}{6}$ and $\dfrac{3}{4}$; the sequence is strictly decreasing.

### Example 2 (medium)

A car is stuck in a queue for half an hour, then drives at $100\,\text{km/h}$ all the time. After $n$ hours of driving it has covered $100n$ kilometres, and $n + \frac{1}{2}$ hours have passed since the start of the journey, so the average speed is $v_n = \dfrac{100n}{n + \frac{1}{2}} = \dfrac{200n}{2n+1}$ (in km/h). Calculate the limit of the sequence $(v_n)$. After how many hours of driving does the average speed differ from the limit by less than $1\,\text{km/h}$?

**Podatki:** stop $0.5\,\text{h}$, driving speed $100\,\text{km/h}$, $v_n = \dfrac{200n}{2n+1}\,\text{km/h}$, $\varepsilon = 1\,\text{km/h}$
**Iščemo:** the limit $L$ and the smallest $n$ from which onwards $|v_n - L| < \varepsilon$

:::formula
$\lim\limits_{n \to \infty} \dfrac{1}{n} = 0$; a term is in the neighbourhood if $|v_n - L| < \varepsilon$.
:::

**Rešitev:**

1. We divide the numerator and the denominator by $n$, because this is the highest power in the denominator: $v_n = \dfrac{200}{2 + \frac{1}{n}}$.
2. Since $\dfrac{1}{n}$ tends to $0$, $L = \dfrac{200}{2 + 0} = 100$.
3. Distance to the limit: $100 - v_n = \dfrac{100(2n+1) - 200n}{2n+1} = \dfrac{100}{2n+1}$. It is positive, so the average speed is always below $100\,\text{km/h}$.
4. The condition $\dfrac{100}{2n+1} < 1$ means $2n + 1 > 100$, so $n > 49.5$. The denominator is positive, so we may multiply without reversing the inequality sign.
5. We check the boundary: $v_{49} = \dfrac{9800}{99} \approx 98.99$ is still outside (approximately $1.01$ short of $100$), while $v_{50} = \dfrac{10000}{101} \approx 99.01$ is already inside.
6. Answer: the limit is $100\,\text{km/h}$; from the $50$th hour of driving onwards the average speed differs from it by less than $1\,\text{km/h}$.

### Example 3 (harder)

Every morning a patient takes $100\,\text{mg}$ of a drug. By the next morning the body eliminates half of the drug that is in the body. Let $a_n$ be the amount of the drug in the body immediately after the $n$th dose. Show that the amount settles down, and calculate at what value.

**Podatki:** dose $100\,\text{mg}$ per day, half is eliminated during the day, $a_1 = 100\,\text{mg}$
**Iščemo:** the recursive rule, monotonicity, boundedness and the limit $L$

:::formula
$a_{n+1} = \dfrac{a_n}{2} + 100$; a monotonic and bounded sequence is convergent; the limit satisfies $L = \dfrac{L}{2} + 100$.
:::

**Rešitev:**

1. The rule: by the morning $\dfrac{a_n}{2}$ remains, then the patient adds $100\,\text{mg}$, so $a_{n+1} = \dfrac{a_n}{2} + 100$.
2. The first terms: $100$; $150$; $175$; $187.5$; $193.75$ (in mg). They grow more and more slowly.
3. Boundedness: if $a_n < 200$, then $a_{n+1} < \dfrac{200}{2} + 100 = 200$. Since $a_1 = 100 < 200$, by mathematical induction all the terms are less than $200$.
4. Monotonicity: $a_{n+1} - a_n = 100 - \dfrac{a_n}{2}$, which is positive because $a_n < 200$. The sequence is strictly increasing.
5. The sequence is increasing and bounded above, so it is convergent. Since $a_n$ and $a_{n+1}$ tend to the same limit $L$, the rule gives $L = \dfrac{L}{2} + 100$.
6. We solve: $\dfrac{L}{2} = 100$, so $L = 200$.
7. Answer: the amount of the drug after a dose increases and settles at $200\,\text{mg}$, which it never exceeds.

### Example 4: your turn

Calculate the limit of the sequence $a_n = \dfrac{2n^2 - n}{n^2 + 3}$.

**Podatki:** $a_n = \dfrac{2n^2 - n}{n^2 + 3}$
**Iščemo:** $\lim\limits_{n \to \infty} a_n$

:::formula
Divide the numerator and the denominator by the highest power of $n$ in the denominator; $\lim\limits_{n \to \infty} \dfrac{1}{n} = 0$.
:::

**Rešitev:**

1. The highest power in the denominator is $n^2$, so we divide the numerator and the denominator by it.
2. We get $a_n = \dfrac{2 - \frac{1}{n}}{1 + \frac{3}{n^2}}$.
3. Now calculate the limit yourself, then check:

:::premisli
What do $\dfrac{1}{n}$ and $\dfrac{3}{n^2}$ tend to, and what is the limit?
---
Both fractions tend to $0$, so $\lim\limits_{n \to \infty} a_n = \dfrac{2 - 0}{1 + 0} = 2$.
:::

## Pogoste napake

- **“The limit is the number that the terms get closer to.”** With every step the terms $\dfrac{1}{n}$ also get closer to the number $-1$, but $-1$ is not the limit. The terms must come *arbitrarily close* and stay there: every neighbourhood must contain all the terms from some index onwards.
- **“A sequence never reaches its limit” or “the limit must be a term”.** Both statements are wrong. The sequence $\dfrac{1}{n}$ has the limit $0$, which is not a term; the constant sequence $5, 5, 5, \ldots$ has the limit $5$, which is every term. The limit describes the terms far along the sequence, whether or not it is reached.
- **“A bounded sequence has a limit.”** The sequence $(-1)^n$ is bounded, but it jumps between $-1$ and $1$, so it has no limit. Only boundedness *and* monotonicity together guarantee that a limit exists.
- **Monotonicity from the first few terms.** For $a_n = (n-3)^2$ the first terms are $4, 1, 0$, which looks decreasing, but then $1, 4, 9$ increase. You prove monotonicity with the difference $a_{n+1} - a_n$ for *every* $n$.
- **“Infinity divided by infinity is $1$.”** In $\dfrac{2n+1}{n+3}$ the numerator and the denominator grow, but the limit is $2$, not $1$. First divide by the highest power of $n$ in the denominator.

## Povzetek

- A **sequence** assigns a term $a_n$ to every natural number $n$.
- We give it by its general term or recursively.
- **Strictly increasing:** $a_{n+1} > a_n$ for every $n$.
- **Strictly decreasing:** $a_{n+1} < a_n$ for every $n$.
- We check monotonicity with the difference $a_{n+1} - a_n$.
- **Bounded:** there are $m$ and $M$ such that $m \le a_n \le M$ for every $n$.

**Limit:**

$$\lim\limits_{n \to \infty} a_n = L$$

means: every neighbourhood $(L - \varepsilon, L + \varepsilon)$ contains all the terms from some index onwards.

- A convergent sequence is bounded.
- A monotonic and bounded sequence is convergent.

$$\lim\limits_{n \to \infty} \frac{1}{n} = 0$$

- With fractions divide by the highest power of $n$ in the denominator.

## Ponovitev

**Formule**
- strictly increasing: $a_{n+1} - a_n > 0$ for every $n$ (learn by heart)
- bounded: $m \le a_n \le M$ for every $n$ (learn by heart)
- $\lim\limits_{n \to \infty} a_n = L$: every neighbourhood $(L - \varepsilon, L + \varepsilon)$ contains all the terms from some index onwards (learn by heart)
- monotonic and bounded $\Rightarrow$ convergent (learn by heart)
- $\lim\limits_{n \to \infty} \frac{1}{n} = 0$ (learn by heart)

**Postopek**
1. Calculate a few terms to get a feel for it.
2. Prove monotonicity with the difference $a_{n+1} - a_n$ for every $n$.
3. Find a lower bound $m$ and an upper bound $M$.
4. For a fraction divide the numerator and the denominator by the highest power of $n$ in the denominator.
5. Use $\lim \frac{1}{n} = 0$ and write down the limit.

**Pazi na**
- Do not deduce monotonicity from the first few terms: $(n - 3)^2$.
- A bounded sequence does not necessarily have a limit: $(-1)^n$.
- “Infinity divided by infinity” is not $1$: $\frac{2n + 1}{n + 3} \to 2$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

A sequence is given recursively: $a_1 = 3$ and $a_{n+1} = 2a_n - 1$. Write down the terms $a_2$, $a_3$ and $a_4$. Is the number $129$ a term of this sequence? If it is, write down which term it is.

**Rešitev:**

1. $a_2 = 2 \cdot 3 - 1 = 5$, $a_3 = 2 \cdot 5 - 1 = 9$, $a_4 = 2 \cdot 9 - 1 = 17$.
2. We continue by the same rule: $a_5 = 33$, $a_6 = 65$, $a_7 = 2 \cdot 65 - 1 = 129$. (Each term is $1$ more than a power of $2$: $a_n = 2^n + 1$, and $129 = 2^7 + 1$.)
3. Answer: $a_2 = 5$, $a_3 = 9$, $a_4 = 17$; the number $129$ is the seventh term of the sequence, $a_7 = 129$.

**Točkovanje:** 1 mark for the terms $a_2$, $a_3$ and $a_4$, 1 mark for continuing the sequence (or for writing $a_n = 2^n + 1$), 1 mark for the answer $a_7 = 129$.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The sequence with general term $a_n = \dfrac{2n + 5}{n + 1}$ is given.

a) Calculate the first three terms of the sequence. (1 mark)
b) Prove that the sequence is strictly decreasing. (2 marks)
c) Justify that the sequence is bounded and calculate its limit. (2 marks)
d) How many terms of the sequence lie outside the neighbourhood of the limit with radius $\varepsilon = 0.05$? (2 marks)

**Rešitev:**

1. a) $a_1 = \dfrac{7}{2}$, $a_2 = \dfrac{9}{3} = 3$, $a_3 = \dfrac{11}{4}$.
2. b) We rewrite the term: $a_n = \dfrac{2(n + 1) + 3}{n + 1} = 2 + \dfrac{3}{n + 1}$.
3. b) $a_{n+1} - a_n = \dfrac{3}{n + 2} - \dfrac{3}{n + 1} = \dfrac{3(n + 1) - 3(n + 2)}{(n + 1)(n + 2)} = -\dfrac{3}{(n + 1)(n + 2)}$. The denominator is positive, so the difference is negative for every $n$ and the sequence is strictly decreasing.
4. c) Since $\dfrac{3}{n + 1} > 0$, $a_n > 2$. Since the sequence is decreasing, $a_n \le a_1 = \dfrac{7}{2}$. So $2 < a_n \le \dfrac{7}{2}$ and the sequence is bounded.
5. c) Since $\dfrac{3}{n + 1}$ tends to $0$, $\lim\limits_{n \to \infty} a_n = 2$.
6. d) The distance of a term from the limit is $|a_n - 2| = \dfrac{3}{n + 1}$. The condition $\dfrac{3}{n + 1} < 0.05$ gives $n + 1 > 60$, so $n > 59$.
7. d) The term $a_{59} = 2 + \dfrac{3}{60} = 2.05$ lies exactly on the edge of the neighbourhood, and the edge does not belong to the neighbourhood (open interval); from $a_{60}$ onwards all the terms are in the neighbourhood.
8. Answer: a) $\dfrac{7}{2}$, $3$, $\dfrac{11}{4}$; b) the sequence is strictly decreasing; c) $2 < a_n \le \dfrac{7}{2}$, the limit is $2$; d) there are $59$ terms outside the neighbourhood, from $a_1$ to $a_{59}$.

**Točkovanje:** a) 1 mark for three correct terms; b) 1 mark for calculating the difference $a_{n+1} - a_n$, 1 mark for a justified conclusion about its sign (equivalently: from $a_n = 2 + \dfrac{3}{n + 1}$ a justified conclusion that the fraction decreases as $n$ increases); c) 1 mark for a lower and an upper bound with a justification (or for the conclusion that the sequence is convergent and therefore bounded), 1 mark for the limit $2$; d) 1 mark for a correctly set up inequality for the distance to the limit and 1 mark for the answer $59$ terms.

### Oral question 1

:::premisli
When is the number $L$ the limit of the sequence $(a_n)$, and when do we call a sequence convergent?
---
The number $L$ is the limit of a sequence if every neighbourhood $(L - \varepsilon, L + \varepsilon)$ contains all the terms from some index onwards. In other words, outside any neighbourhood of the number $L$ there are only finitely many terms. A sequence that has a limit is convergent, and a sequence without a limit is divergent. For example, $\lim\limits_{n \to \infty} \dfrac{1}{n} = 0$, while the sequence $(-1)^n$ has no limit.
:::

### Oral question 2

:::premisli
What is the connection between boundedness, monotonicity and convergence of a sequence?
---
Every convergent sequence is bounded. The converse is not true, because the sequence $(-1)^n$ is bounded but not convergent. Every monotonic and bounded sequence is convergent. So monotonicity and boundedness together are sufficient for a limit to exist, but boundedness alone is not.
:::

### Oral question 3

:::premisli
Give an example of a recursively defined sequence and explain how a recursive definition differs from giving the general term.
---
An example is the sequence with $a_1 = 1$ and $a_{n+1} = a_n + 2$, which has the terms $1, 3, 5, 7$ and so on. A recursive definition states the first term and the rule for getting the next term from the previous one. The general term is a formula from which we calculate the $n$th term directly by substituting the index; for this sequence $a_n = 2n - 1$. With a recursive definition we have to calculate all the previous terms to get a distant term, but with the general term we do not.
:::

## Drugače: Z analogijo

Imagine the graph of a sequence as a road with numbered milestones $1, 2, 3, \ldots$ beside it; at the $n$th milestone the road is at height $a_n$. An **increasing** sequence is a road that goes only uphill or along the flat. A **bounded** one is a road between two fences: it can wind, but it cannot cross a fence.

Imagine the limit as a game with a strict referee.

1. The referee chooses a tolerance $\varepsilon$, for example “at most $0.1$ from $L$”. On the graph this is a horizontal band around the line $y = L$.
2. You point to a milestone $n_0$ after which *all* of the road is in this band.
3. The referee may make the band as narrow as he likes. If you manage to find a new milestone every time, $L$ is the limit. If there is a band for which you do not manage, $L$ is not the limit.

With $\dfrac{1}{n}$ and $L = 0$ you always win: for $\varepsilon = 0.1$ you point to $n_0 = 10$, and for $\varepsilon = 0.001$ to $n_0 = 1000$. With $(-1)^n$ you lose already at $\varepsilon = \dfrac{1}{2}$, no matter which $L$ you choose: the heights $-1$ and $1$ are $2$ apart, while the band is only $1$ wide.

## Drugače: Iz vsakdanjega življenja

Imagine that you are looking for $\sqrt{2}$ on a calculator step by step: $1.4$; then $1.41$; $1.414$; $1.4142$ … This is a sequence of approximations. It is increasing, because you add a digit each time. It is bounded above, because no approximation exceeds $1.5$. So it has a limit, and this limit is exactly $\sqrt{2}$, which you cannot write with any finite decimal.

## Drugače: Bolj natančno

The definition of the limit in symbols: $\lim\limits_{n \to \infty} a_n = L$ exactly when for every $\varepsilon > 0$ there is an $n_0 \in \mathbb{N}$ such that for all $n > n_0$ we have $|a_n - L| < \varepsilon$. The index $n_0$ depends on $\varepsilon$: a narrower neighbourhood usually requires a larger $n_0$.

There is only one limit: if a sequence had limits $L_1 \ne L_2$, we would choose $\varepsilon$ smaller than half the distance between them. The neighbourhoods would not overlap, but the terms from some point onwards would have to be in both at once, which is impossible.

## Preveri se

? On a trip you write down every evening how many kilometres you are from home. The sequence of these distances is bounded above by $50$. What does this mean?
- On at least one evening you were exactly $50\,\text{km}$ from home.
~ An upper bound does not have to be reached; it is only that no distance is greater than it.
+ On no evening were you more than $50\,\text{km}$ from home.
- The distance increases from evening to evening and approaches $50\,\text{km}$.
~ This describes increasing and a limit. A bounded sequence can also jump up and down.
> Bounded above by $50$ means $a_n \le 50$ for every $n$: all the terms are at or below the bound.

? The sequence $a_n = \dfrac{1}{n}$ has the limit $0$. What happens to the limit if we replace the first $1000$ terms with the number $7$ and leave the others?
- The limit becomes $7$, because the sequence now starts with nothing but sevens.
~ The limit is determined by the terms far along the sequence. Finitely many terms may be outside the neighbourhood.
- There is no limit any more, because the sequence is no longer monotonic.
~ The sequence is still decreasing (just no longer strictly), and in any case monotonicity is not a condition for a limit. From $a_{1001}$ onwards the terms are the same as before and approach $0$.
+ The limit is still $0$.
> We changed only finitely many terms. Every neighbourhood of the number $0$ still contains all the terms from some index onwards (now at least from $1001$).

? Order the sequences by their limit from the smallest to the largest: $a_n = \dfrac{3n - 1}{n + 4}$, $b_n = \dfrac{n + 1}{2n}$, $c_n = \dfrac{2n^2 + 6}{n^2 + 1}$.
- $a$, $b$, $c$
~ This is the order of the first terms ($a_1 = 0.4$, $b_1 = 1$, $c_1 = 4$). But the limit describes very large $n$.
- All three have the same limit $1$.
~ “Infinity divided by infinity” is not $1$. Divide by the highest power of $n$ in the denominator.
+ $b$, $c$, $a$
> After dividing by the highest power you get $\lim b_n = \dfrac{1}{2}$, $\lim c_n = 2$ and $\lim a_n = 3$.

? (no calculator) What is $\lim\limits_{n \to \infty} \dfrac{5n^2 - 2}{2n^2 + n}$? Enter it as a decimal number.
= 2.5 | 0.01
~ 1 | That is the term $a_1$, but “infinity divided by infinity” is not $1$. Divide by $n^2$.
> We divide by $n^2$: $\dfrac{5 - \frac{2}{n^2}}{2 + \frac{1}{n}} \to \dfrac{5}{2} = 2.5$. The numerator grows without bound, but so does the denominator, with the same power of $n$, so the limit exists.

? In the first hour of a journey you cover only $60\,\text{km}$ because of heavy traffic, then $90\,\text{km}$ every hour. The average speed after $n$ hours is $v_n = 90 - \dfrac{30}{n}$ (in km/h) and has the limit $90\,\text{km/h}$. From which hour onwards is it less than $2\,\text{km/h}$ below the limit? Enter $n$.
= 16 | 0
~ 15 | At $n = 15$ the difference is $\dfrac{30}{15} = 2$, which is not less than $2$. The edge of the neighbourhood does not belong to the neighbourhood.
~ 60 | That is $30 \cdot 2$. From $\dfrac{30}{n} < 2$ it follows that $n > \dfrac{30}{2}$, not $n > 30 \cdot 2$.
> $|v_n - 90| = \dfrac{30}{n} < 2$ holds for $n > 15$, so from $n = 16$ onwards.

<<RACUN
vrednost: 2*3-1 | 5
vrednost: 2*5-1 | 9
vrednost: 2*9-1 | 17
vrednost: 2*65-1 | 129
vrednost: 2^7+1 | 129
vrednost: (2*1+5)/(1+1) | 7/2
vrednost: (2*3+5)/(3+1) | 11/4
enako: (2*n+5)/(n+1) | 2+3/(n+1)
enako: 3/(n+2)-3/(n+1) | -3/((n+1)*(n+2))
limita: (2*n+5)/(n+1) | n | oo | 2
resi: 3/(n+1)=0.05 | n | 59
vrednost: 2+3/60 | 2.05
>>

:::simboli
a_n | the $n$th term of the sequence | | |
a_{n+1} | the term that follows the term $a_n$ | | | $a_{n+1} - a_n > 0$: the sequence is strictly increasing
n | index (position of the term) | | | natural number
m, M | lower and upper bound of the sequence | | | $m \le a_n \le M$ for every $n$
L | limit of the sequence | \lim_{n \to \infty} a_n = L | |
\varepsilon | radius of the neighbourhood of the limit | | | $\varepsilon > 0$, arbitrarily small
v_n | average speed after $n$ hours of driving | v_n = \frac{200n}{2n+1} | km/h |
:::
