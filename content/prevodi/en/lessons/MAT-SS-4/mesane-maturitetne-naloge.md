---
izvirnik: 6711fd514a92
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

During a match there are $23$ people on a football pitch: $22$ players and the referee. A year has $365$ days. What do you think is the probability that at least two of them have their birthday on the same day?

Most people guess a few per cent, since $23$ is much less than $365$. The right answer is **more than $50\,\%$**. So in roughly every second match there are two “birthday twins” on the pitch.

For this answer you need the material of two chapters at once: combinatorics for counting and probability for the complementary event. This is exactly what Matura questions are like. They rarely say which chapter they come from; often one question links two or three. If you can recognise which tool a question calls for, you can also solve questions you have never seen before.

## Razlaga

**Let us first solve the paradox from the pitch.** The question “at least two have the same day” has many possibilities: two pairs, three on the same day, … There is only one complementary event: **they all have different birthdays**. We calculate it step by step, person by person, and multiply the probabilities of the successive steps:

- the first can have any day: $\frac{365}{365}$,
- the second must have a different day: $\frac{364}{365}$,
- the third a day different from both: $\frac{363}{365}$,
- … the twenty-third a day different from $22$ days: $\frac{343}{365}$.

The product of all $23$ fractions is approximately $0.493$. So

$$P(\text{at least two on the same day}) \approx 1 - 0.493 = 0.507$$

Why so much? Because we do not compare one player with the others but every pair. There are $\binom{23}{2} = 253$ pairs, and every pair is a new chance for a match.

:::premisli
A substitute goalkeeper comes onto the pitch, so there are $24$ people. Predict: does the probability increase by a little or by a lot? Why?
---
It increases, but only a little (to approximately $54\,\%$). The new person brings $23$ new pairs, which is only just over $9\,\%$ more pairs than before ($253$).
:::

**From the example to the rule.** What have we actually done? The four steps are general:

1. **Key word.** “At least” is almost always a sign for the complementary event: $P(A) = 1 - P(\overline{A})$.
2. **Translation into a tool.** We counted the complementary event with variations: there are $V_{365}^{23}$ favourable arrangements and $365^{23}$ in total (the days may repeat).
3. **Calculation.** The product of fractions is the same calculation as $\frac{V_{365}^{23}}{365^{23}}$, only in parts.
4. **Does it make sense?** The result is between $0$ and $1$. Because it is surprising, we also supported it by counting the pairs.

The same four steps work for every mixed question. The hardest is the second: recognising the tool from the words of the question. This list helps you: to the left of the arrow is what the text says, to the right are the tool and the notation.

- “greatest, least, highest point” → derivative, $f'(x) = 0$
- “gradient of the tangent, rate of change” → derivative at a point, $k = f'(x_0)$
- “area under the graph, distance from velocity” → definite integral $\int_a^b f(x)\,dx$
- “in how many ways, how many matches” → combinatorics: $n!$, $V_n^k$, $\binom{n}{k}$
- “at least one, at least two” → complementary event, $1 - P(\overline{A})$
- “every year by $p\,\%$” → geometric sequence, $a_n = a_1 q^{n-1}$
- “typical value, spread” → statistics: $\bar x$, $\mathrm{Me}$, $\sigma$
- “where the graphs intersect” → system of equations, $f(x) = g(x)$
- “doubles, halves” → exponential equation and logarithm, $q^t = 2$ or $q^t = \frac{1}{2}$
- “angle between vectors” → dot product and the lengths of the vectors
- “distance from a line” → perpendicular through the point, distance to the projection
- “zeros of a polynomial” → factorisation or Horner's algorithm, $p(x) = 0$
- “touches” → discriminant, the condition $D = 0$
- “side opposite an angle” → cosine rule

A multi-step question is a **chain** of such tools. Example: “A ball flies along the path $h(t)$. When is it at its highest and when does it hit the ground?” The first part is a derivative, the second a quadratic equation from the second year of secondary school. Solve each link of the chain separately and write down the result of the first before you start the second.

:::premisli
A question asks: “What is the cyclist's greatest velocity and what distance does he cover until he stops?” The velocity $v(t)$ is given. Which two tools do you need, and why not the same one twice?
---
For the greatest velocity the derivative $v'(t) = 0$, because we are looking for the maximum of the function $v$. For the distance the integral $\int v(t)\,dt$, because the distance is the area under the velocity graph. The first question is about a value of the function, the second about the sum of its values over time.
:::

In the simulation below (Collection of simulations for the Matura) open Derivative and find the point where the tangent is horizontal. Notice that the derivative there is equal to $0$ and the function has a peak or a trough; then in Integral watch how rectangles approximate the area under the graph better and better.

## Rešeni primeri

### Example 1 (easier, Higher Level): three free throws

A basketball player scores a free throw with probability $0.8$, and the throws are independent. She takes three throws. What is the probability that she misses at least once?

**Podatki:** $P(\text{hit}) = 0.8$; $3$ independent throws
**Iščemo:** $P(\text{at least one miss})$

:::formula
$P(A) = 1 - P(\overline{A})$; for independent events $P(A \cdot B) = P(A) \cdot P(B)$
:::

**Rešitev:**

1. The key words “at least” call for the complementary event: all three throws are hits.
2. The throws are independent, so we multiply: $0.8 \cdot 0.8 \cdot 0.8 = 0.512$.
3. $P(\text{at least one miss}) = 1 - 0.512 = 0.488$.
4. Answer: the probability that she misses at least once is $0.488$, almost a half.

### Example 2: the flight of a ball

A goalkeeper kicks the ball. Its height is $h(t) = -5t^2 + 10t + 1$, where $t$ is the time in seconds and $h$ the height in metres. When is the ball at its highest, and how high is it? When does it hit the ground?

**Podatki:** $h(t) = -5t^2 + 10t + 1$ ($h$ in m, $t$ in s, $t \ge 0$)
**Iščemo:** the time and height of the highest point, the time when it hits the ground

:::formula
highest point: $h'(t) = 0$; hitting the ground: $h(t) = 0$, the solution of the quadratic equation $t = \dfrac{-b \pm \sqrt{b^2 - 4ac}}{2a}$
:::

**Rešitev:**

1. Differentiate: $h'(t) = -10t + 10$.
2. The highest point is where the ball stops rising: $-10t + 10 = 0$, so $t = 1\,\mathrm{s}$.
3. We get the height by substituting into $h$, not into $h'$: $-5 \cdot 1^2 + 10 \cdot 1 + 1 = 6$, that is, $6\,\mathrm{m}$.
4. On the ground $h(t) = 0$: $-5t^2 + 10t + 1 = 0$, which we multiply by $-1$ to get $5t^2 - 10t - 1 = 0$.
5. The discriminant: $D = 100 + 20 = 120$, so $t = \dfrac{10 \pm \sqrt{120}}{10}$.
6. The negative solution does not make sense (a time before the kick), which leaves $t \approx 2.10\,\mathrm{s}$.
7. Answer: the ball is at its highest after $1\,\mathrm{s}$, at a height of $6\,\mathrm{m}$, and hits the ground after approximately $2.1\,\mathrm{s}$.

### Example 3 (harder): a cycling sprint

In training a cyclist sets off, accelerates and then brakes until he stops. His velocity is $v(t) = 3t - 0.25t^2$ (in $\mathrm{m/s}$) for $0 \le t \le 12\,\mathrm{s}$. What is his greatest velocity and what distance does he cover?

**Podatki:** $v(t) = 3t - 0.25t^2$, $v$ in $\mathrm{m/s}$, $t$ in $\mathrm{s}$, $0 \le t \le 12$
**Iščemo:** $v_{\max}$ and the distance $s$

:::formula
maximum: $v'(t) = 0$; distance: $s = \int_{0}^{12} v(t)\,dt$
:::

**Rešitev:**

1. The first link of the chain is the derivative: $v'(t) = 3 - 0.5t$.
2. $3 - 0.5t = 0$ gives $t = 6\,\mathrm{s}$. Before that $v' > 0$ (he accelerates), after that $v' < 0$ (he brakes), so this is a maximum.
3. $v_{\max} = 3 \cdot 6 - 0.25 \cdot 36 = 9$, that is, $9\,\mathrm{m/s}$.
4. The second link of the chain is the integral. An antiderivative is $1.5t^2 - \dfrac{t^3}{12}$.
5. By the Newton–Leibniz formula: $1.5 \cdot 144 - \dfrac{1728}{12} = 216 - 144 = 72$; the lower limit gives $0$.
6. Check that it makes sense: $v(12) = 36 - 36 = 0$, the cyclist really does stop.
7. Answer: the greatest velocity is $9\,\mathrm{m/s}$ (after $6\,\mathrm{s}$), and the cyclist covers $72\,\mathrm{m}$.

### Example 4: your turn

A club sold $2000$ season tickets in its first season, and $5\,\%$ more in each following season. How many does it sell in the 6th season, and how many in all six together?

**Podatki:** $a_1 = 2000$, growth of $5\,\%$ per season, $n = 6$
**Iščemo:** $a_6$ and $S_6$

:::formula
$a_n = a_1 q^{n-1}$, $S_n = a_1 \dfrac{q^n - 1}{q - 1}$, $q \ne 1$
:::

**Rešitev:**

1. “Every season by $5\,\%$” means a geometric sequence with $q = 1.05$.
2. The sixth term: $a_6 = 2000 \cdot 1.05^5 \approx 2553$ tickets (the exponent is $n - 1 = 5$).
3. Calculate the sum yourself, then check:

:::premisli
What is $S_6 = 2000 \cdot \dfrac{1.05^6 - 1}{0.05}$?
---
$S_6 \approx 13\,604$ tickets in six seasons.
:::

## Pogoste napake

- **Adding probabilities with “at least one”.** For “at least one miss in three throws” the sum $0.2 + 0.2 + 0.2$ is not right, because the events are not mutually exclusive (she can miss twice). With four throws and a probability of $0.3$ of missing you would even get more than $1$. Use the complementary event.
- **The answer is a time instead of a height.** From $h'(t) = 0$ you find out *when* the highest point is reached. The question “how high” also requires $h(t)$. At the end read the question once more.
- **Combinations instead of variations for a league.** If every team plays every other team at home and away, the order matters: $V_{10}^2 = 90$ matches, not $\binom{10}{2} = 45$.
- **The exponent $n$ instead of $n - 1$.** In $a_n = a_1 q^{n-1}$ the first term is already $a_1$. By the 6th season there have been five increases, not six.
- **The integral instead of the distance covered.** If the velocity becomes negative at some point, the integral subtracts the way back. For the distance covered, split the interval at the zero and add the absolute values.

## Povzetek

- **A mixed question** is a chain of tools from different school years; solve each link and write it down separately.
- **Procedure:** key word → tool → calculation → check that it makes sense.

**Key word → tool:**

- “At least” → complementary event $1 - P(\overline{A})$.
- “Greatest, least” → $f'(x) = 0$, then the value of the function at that point.
- “Distance from velocity, area” → definite integral.
- “In how many ways” → counting principle, $n!$, $V_n^k$, $\binom{n}{k}$.
- When counting, ask whether the order matters.

**“Every year by $p\,\%$”** → geometric sequence:

$$a_n = a_1 q^{n-1}$$

$$S_n = a_1 \frac{q^n - 1}{q - 1}, \qquad q \ne 1$$

- **The birthday paradox:** with $23$ people the probability of a shared birthday is approximately $0.507$.

## Ponovitev

**Formule**
- $P(A) = 1 - P(\overline{A})$ (learn by heart)
- greatest, least: $f'(x) = 0$ (learn by heart)
- $V_n^k = \frac{n!}{(n-k)!}$ (learn by heart)
- $a_n = a_1 q^{n-1}$ (learn by heart)
- $S_n = a_1 \frac{q^n - 1}{q - 1}$, $q \ne 1$ (formula sheet)
- distance from velocity: $\int_a^b v(t)\,dt$ (learn by heart)

**Postopek**
1. Find the key word (“at least”, “greatest”, “in how many ways”).
2. Choose the tool that matches it.
3. Solve each link of the chain separately and write down the result.
4. Check that it makes sense (a probability is between $0$ and $1$).
5. Read the question once more and answer exactly what it asks.

**Pazi na**
- With “at least one” do not add probabilities; use the complementary event.
- From $h'(t) = 0$ you get the time of the highest point; for the height calculate $h(t)$ as well.
- Does the order matter (home and away)? Then $V_n^k$, not $\binom{n}{k}$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

There are $5$ red and $3$ blue balls in a bag. We draw two balls at random at the same time. Calculate the probability that the balls are of different colours.

**Rešitev:**

1. There are as many outcomes in total as there are ways to choose $2$ out of $8$ balls; the order does not matter: $\binom{8}{2} = \dfrac{8 \cdot 7}{2} = 28$.
2. Favourable outcomes: we choose a red ball in $5$ ways and a blue one in $3$, so by the fundamental counting principle there are $5 \cdot 3 = 15$ in total.
3. $P = \dfrac{15}{28}$.
4. Answer: the probability that the balls are of different colours is $\dfrac{15}{28}$.

**Točkovanje:** 1 mark for the total number of outcomes $28$, 1 mark for the number of favourable outcomes $15$, 1 mark for the probability $\frac{15}{28}$.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The function $f(x) = -x^2 + 4x$ and the line $p$ with the equation $y = x$ are given.

a) Calculate the zeros of the function $f$ and the coordinates of the points of intersection of the graph of the function $f$ with the line $p$. (2 marks)

b) Write down the equation of the tangent to the graph of the function $f$ at the point with x-coordinate $x_0 = 1$. (2 marks)

c) Calculate the area of the region bounded by the graph of the function $f$ and the line $p$. (3 marks)

**Rešitev:**

1. a) $-x^2 + 4x = -x(x - 4) = 0$, so the zeros are $x_1 = 0$ and $x_2 = 4$.
2. a) Points of intersection: $-x^2 + 4x = x$ gives $x^2 - 3x = 0$, that is, $x(x - 3) = 0$, so $x = 0$ or $x = 3$. The points of intersection are $A(0, 0)$ and $B(3, 3)$.
3. b) $f(1) = -1 + 4 = 3$, $f'(x) = -2x + 4$, the gradient of the tangent is $k = f'(1) = 2$.
4. b) The tangent through $(1, 3)$: $y - 3 = 2(x - 1)$, so $y = 2x + 1$.
5. c) Between $x = 0$ and $x = 3$ the graph of the function is above the line (for example $f(1) = 3 > 1$), so $S = \int_0^3 \left(-x^2 + 4x - x\right) dx = \int_0^3 \left(-x^2 + 3x\right) dx$.
6. c) $S = \left[-\dfrac{x^3}{3} + \dfrac{3x^2}{2}\right]_0^3 = -9 + \dfrac{27}{2} = \dfrac{9}{2}$.
7. Answer: the zeros are $0$ and $4$, the points of intersection $A(0, 0)$ and $B(3, 3)$; the tangent has the equation $y = 2x + 1$; the area of the region is $\dfrac{9}{2}$ square units.

**Točkovanje:** a) 1 mark for the zeros $0$ and $4$, 1 mark for the points of intersection $(0, 0)$ and $(3, 3)$; b) 1 mark for $f(1) = 3$ and $f'(1) = 2$, 1 mark for the equation $y = 2x + 1$; c) 1 mark for the integral of the difference $f(x) - x$ with the limits $0$ and $3$, 1 mark for the antiderivative, 1 mark for the area $\frac{9}{2}$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 2 (with a calculator)

The probability that a randomly chosen light bulb from a certain factory is faulty is $0.04$. The bulbs are faulty independently of one another.

a) There are $10$ bulbs in a box. Calculate the probability that exactly one is faulty. Round the result to four decimal places. (2 marks)

b) Calculate the probability that at least one of the $10$ bulbs in the box is faulty. Round the result to four decimal places. (2 marks)

c) What is the smallest number of bulbs there must be in the box for the probability that at least one is faulty to be greater than $0.5$? (3 marks)

d) An inspector tests the bulbs one after another. The probability that the first faulty bulb is only the $k$th one tested is $p_k = 0.04 \cdot 0.96^{k-1}$. Justify that $p_1, p_2, p_3, \ldots$ are the terms of a geometric sequence, calculate the sum $p_1 + p_2 + \dots + p_{10}$ and explain why it is equal to the result from b). (3 marks)

**Rešitev:**

1. a) This is a sequence of $10$ independent trials with probability $0.04$ of a faulty bulb: $P = \binom{10}{1} \cdot 0.04 \cdot 0.96^9$.
2. a) $P = 10 \cdot 0.04 \cdot 0.692533\ldots = 0.277013\ldots \approx 0.2770$.
3. b) The complementary event is “no bulb is faulty”, and its probability is $0.96^{10} = 0.664832\ldots$.
4. b) $P = 1 - 0.96^{10} = 0.335167\ldots \approx 0.3352$.
5. c) For $n$ bulbs we require $1 - 0.96^n > 0.5$, so $0.96^n < 0.5$.
6. c) Take logarithms: $n \ln 0.96 < \ln 0.5$. Since $\ln 0.96 < 0$, the inequality sign is reversed when we divide: $n > \dfrac{\ln 0.5}{\ln 0.96} = 16.979\ldots$.
7. c) The smallest natural number is $n = 17$. Check: $0.96^{16} \approx 0.5204 > 0.5$ and $0.96^{17} \approx 0.4996 < 0.5$.
8. d) $\dfrac{p_{k+1}}{p_k} = \dfrac{0.04 \cdot 0.96^{k}}{0.04 \cdot 0.96^{k-1}} = 0.96$ for every $k$, so the sequence is geometric with first term $p_1 = 0.04$ and common ratio $q = 0.96$.
9. d) $S_{10} = 0.04 \cdot \dfrac{0.96^{10} - 1}{0.96 - 1} = 0.04 \cdot \dfrac{1 - 0.96^{10}}{0.04} = 1 - 0.96^{10} \approx 0.3352$.
10. d) The events “the first faulty bulb is the $k$th” for $k = 1, 2, \ldots, 10$ are mutually exclusive, and their union is the event “at least one of the first $10$ bulbs is faulty”. So the sum of their probabilities is equal to the probability from b).
11. Answer: a) $0.2770$; b) $0.3352$; c) at least $17$ bulbs; d) the sequence is geometric with $q = 0.96$, the sum of the first ten terms is $1 - 0.96^{10} \approx 0.3352$, which is the probability from b).

**Točkovanje:** a) 1 mark for setting up $\binom{10}{1} \cdot 0.04 \cdot 0.96^9$ and 1 mark for the result $0.2770$; b) 1 mark for the complementary event with probability $0.96^{10}$ and 1 mark for the result $0.3352$; c) 1 mark for the inequality $0.96^n < 0.5$ and 1 mark for taking logarithms with the inequality sign reversed and 1 mark for the answer $17$ bulbs; d) 1 mark for the justification with the common ratio $q = 0.96$ and 1 mark for the sum $S_{10} \approx 0.3352$ and 1 mark for explaining why it is equal to the result from b).

### Oral question 1

:::premisli
(Higher Level) When are the events $A$ and $B$ independent, and how do we then calculate the probability that both happen?
---
The events $A$ and $B$ are independent if whether one happens does not affect the probability of the other. For independent events the probability of the intersection is equal to the product of the probabilities: $P(A \cdot B) = P(A) \cdot P(B)$. We can also take this equality as the definition of independence. An example is two tosses of a coin: the probability of getting heads both times is $\frac{1}{2} \cdot \frac{1}{2} = \frac{1}{4}$.
:::

### Oral question 2

:::premisli
Describe the procedure by which we use the derivative to find the greatest value of a continuous function on a closed interval.
---
First we calculate the derivative $f'$ and find the stationary points inside the interval $[a, b]$, that is, the solutions of the equation $f'(x) = 0$. The candidates for the greatest value are these stationary points, the points where the function is not differentiable, and both endpoints $a$ and $b$. We calculate the value of the function at all the candidates, and the largest of them is the greatest value we are looking for. We must not leave out the endpoints, because the function may be greatest precisely at an endpoint, although the derivative there is not equal to $0$.
:::

### Oral question 3

:::premisli
Derive the formula for the sum of the first $n$ terms of a geometric sequence with common ratio $q \neq 1$.
---
We write the sum as $S_n = a_1 + a_1 q + \dots + a_1 q^{n-1}$. We multiply the equality by $q$ and get $q S_n = a_1 q + a_1 q^2 + \dots + a_1 q^n$. When we subtract the first equality from the second, all the terms in between cancel out and $q S_n - S_n = a_1 q^n - a_1$ is left. Since $q \neq 1$, we may divide by $q - 1$ and get $S_n = a_1 \frac{q^n - 1}{q - 1}$.
:::

## Drugače: Z analogijo

A coach does not invent new tactics for every action of the opponent. He knows a few patterns (a counter-attack, a foul in front of the penalty area, a corner) and has a move ready for each. When he recognises the pattern, he knows what to do.

A Matura question is the same game. “Highest point” is a counter-attack: you always start with $f'(x) = 0$ (on a closed interval check the endpoints as well). “At least one hit” is a corner: the answer is always the complementary event. The question seems new because it is dressed in a different story (a ball, a cyclist, tickets), but the pattern underneath is old. The list in the explanation is your playbook.

## Drugače: Bolj natančno

For $n$ people the probability that they all have different birthdays is

$$P(\overline{A}) = \frac{V_{365}^{n}}{365^{n}}$$

where we assume that each of the $365$ days is equally likely (we leave out 29 February). The numbers grow faster than you would expect:

| $n$ | $P(\text{at least two on the same day})$ |
|---|---|
| $10$ | $0.117$ |
| $23$ | $0.507$ |
| $30$ | $0.706$ |
| $50$ | $0.970$ |

The reason is the number of pairs $\binom{n}{2} = \frac{n(n-1)}{2}$, which grows with the square of $n$. With $23$ people the expected number of pairs with the same day is $\frac{253}{365} \approx 0.69$, which is already close to $1$. So the paradox is not a mistake in the calculation but a mistake in our intuition: we humans count people, but probability counts pairs.

## Preveri se

? A question says: “Calculate the gradient of the tangent to the path of the ball $h(t)$ at the moment $t = 1$.” What is the gradient of the tangent?
- The height of the ball $h(1)$.
~ $h(1)$ gives the point on the graph through which the tangent passes, not its gradient.
+ The value of the derivative $h'(1)$.
- The area under the graph of $h$ from $0$ to $1$.
~ The area is an integral; it measures a sum, not the steepness at one point.
> The gradient of the tangent at the point $x_0$ is $k = f'(x_0)$: the derivative measures how steeply the graph rises at that moment.

? A question asks for the highest point of the path of a ball $h(t)$. Which order of steps is correct?
- Substitute $t$ into $h(t)$, differentiate, set equal to $0$.
~ You do not yet know which $t$ to substitute; you get it only from $h'(t) = 0$.
+ Differentiate, set $h'(t)$ equal to $0$, solve for $t$, substitute $t$ into $h(t)$.
- Set $h(t)$ equal to $0$, solve for $t$, substitute $t$ into $h'(t)$.
~ $h(t) = 0$ gives the moment when the ball is on the ground, not the highest point.
> At the highest point the derivative is $0$, so $h'(t) = 0$ gives you the time of the highest point and $h(t)$ its height.

? In a league every team plays every other team at home and away. What happens to the number of matches if the number of teams increases from $10$ to $20$?
- It doubles (from $90$ to $180$).
~ The number of matches is not proportional to the number of teams: every new team plays all the others, including the new ones.
+ It increases roughly four times (from $90$ to $380$).
- It increases by $10$ matches.
~ Each of the $10$ new teams plays more than one match, in fact $2 \cdot 19 = 38$ matches.
> $V_{20}^2 = 20 \cdot 19 = 380$, $V_{10}^2 = 10 \cdot 9 = 90$. The number of matches grows roughly with the square of the number of teams.

? (Higher Level) A striker scores a penalty with probability $0.7$. He takes two independent penalties. What is the probability that he scores at least one? Enter it as a decimal number.
= 0.91 | 0.001
~ 1.4 | That is $0.7 + 0.7$. A probability cannot be greater than $1$; the events are not mutually exclusive.
~ 0.49 | That is the probability that he scores **both**, not at least one.
> The complementary event: he misses both, $0.3 \cdot 0.3 = 0.09$. So $1 - 0.09 = 0.91$.

? (no calculator) The height of a ball is $h(t) = -5t^2 + 15t$ ($h$ in m, $t$ in s). What is the greatest height (in metres)?
= 11.25 m | 0.01
~ 1.5 | $1.5$ is the time of the highest point in seconds from $h'(t) = -10t + 15 = 0$. Now substitute it into $h(t)$.
~ 22.5 | That is only $15 \cdot 1.5$; you forgot the term $-5t^2$.
> $h'(t) = -10t + 15 = 0$ gives $t = 1.5\,\mathrm{s}$; $h(1.5) = -11.25 + 22.5 = 11.25\,\mathrm{m}$.

:::simboli
P | probability | | – |
A | event | | | for birthdays: at least two have the same day
\overline{A} | complementary event | P(\overline{A}) = 1 - P(A) | | for birthdays: they all have different days
V_n, V_{365} | variations | | | $V_n^k = \frac{n!}{(n-k)!}$, the order matters
B | event | | |
n | number of people or elements, or the position of a term | | |
f | function | | |
x, x_0 | variable, chosen point | | |
k | gradient of the tangent or number of chosen elements | | | $k = f'(x_0)$; in $V_n^k$ the number of chosen elements
a, b, c | limits of the integral; coefficients of the quadratic equation | | |
d | differential sign in $dx$, $dt$ | | |
h | height of the ball | | m |
t | time | | s |
v | velocity of the cyclist | v = s' | m/s |
s | distance | s = \int v(t)\,dt | m |
a_1 | first term of the sequence | | | tickets in the 1st season
a_n, a_6 | the $n$th term of the sequence | a_n = a_1 q^{n-1} | |
q | common ratio of the geometric sequence | | – | $q = 1.05$ for growth of $5\,\%$
S_n, S_6 | sum of the first $n$ terms | S_n = a_1 \frac{q^n - 1}{q - 1} | |
p | percentage growth | | \% | in Matura question 2, $p$ denotes the line $y = x$
D | discriminant | D = b^2 - 4ac | |
:::

<<RACUN
vrednost: 8*7/2 | 28
vrednost: 5*3/28 | 15/28
resi: -x^2+4*x=0 | x | 0, 4
resi: -x^2+4*x=x | x | 0, 3
odvod: -x^2+4*x | x | -2*x+4
vrednost: -1^2+4*1 | 3
integral: -x^2+3*x | x | 0 | 3 | 9/2
vrednost: 10*0.04*0.96^9 | 0.2770
vrednost: 0.96^10 | 0.6648
vrednost: 1-0.96^10 | 0.3352
vrednost: log(0.5)/log(0.96) | 16.98
vrednost: 0.96^16 | 0.5204
vrednost: 0.96^17 | 0.4996
vrednost: 0.04*(0.96^10-1)/(0.96-1) | 0.3352
>>
