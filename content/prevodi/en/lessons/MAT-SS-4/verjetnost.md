---
izvirnik: 72c72380f917
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

For pancakes you need two eggs. There are $12$ in the box, but two are cracked, which you cannot see. You take two without looking. What is the probability that both are whole? Many people say $\frac{10}{12} \cdot \frac{10}{12} \approx 0.69$, but that is not quite right, because the first egg does not go back into the box.

With a single draw it is simple: if the number of all equally likely outcomes is $n$ and $m$ of them are favourable for the event $A$, then
$$P(A) = \frac{m}{n}.$$
We count the favourable outcomes and all outcomes with combinatorics. But with the eggs *two things happen one after the other* and the second depends on the first. Insurance companies, doctors reading test results and factories in quality control think in a similar way. For such problems you need three tools: the **probability of a sum of events**, the **probability of a product of events** and **conditional probability**.

## Razlaga

**1. Events.** An **experiment** is an action with a random outcome (rolling a die). The set of its possible outcomes is the **sample space**. An **event** is a group of outcomes (a subset). When rolling a die, one event is $A$: “an even number came up” $= \{2, 4, 6\}$. An event with a single outcome, for example “a six came up” $= \{6\}$, is an **elementary event**.

- The **certain event** $G$ always happens: $P(G) = 1$.
- The **impossible event** $N$ never happens: $P(N) = 0$.
- For every event $0 \le P(A) \le 1$.
- The **complementary event** $\overline{A}$ happens when $A$ does not happen:
$$P(\overline{A}) = 1 - P(A).$$

Check: what is the complementary event of the event “at least one of the two eggs is cracked”? (Both eggs are whole.)

**All the events of an experiment.** An event is any subset of the sample space, including the empty set $\emptyset$ (the impossible event) and the whole sample space (the certain event). When tossing a coin with the outcomes “heads” and “tails”, all the events are $\emptyset$, $\{\text{heads}\}$, $\{\text{tails}\}$ and $\{\text{heads}, \text{tails}\}$. An experiment with $n$ outcomes has $2^n$ events, because for each outcome we choose whether it is in the event or not.

**2. Mathematical, empirical and subjective probability.** The probability $P(A)$ tells us how much the event $A$ is to be expected. We arrive at it in three ways.

- **Mathematical (classical) probability.** If an experiment has **finitely many** outcomes and they are all **equally likely**, then $P(A) = \frac{m}{n}$, where $n$ is the number of all outcomes and $m$ is the number of outcomes favourable for $A$. We calculate it before the experiment, without rolling: with a fair die $P(\text{even}) = \frac{3}{6} = \frac{1}{2}$. Both conditions are necessary. The sum of the dots on two dice has $11$ possible values, but the sum $2$ is rarer than the sum $7$, so $P(\text{sum } 7) \ne \frac{1}{11}$. It is the ordered pairs $(a, b)$ that are equally likely; there are $36$ of them, $6$ favourable, so $P = \frac{6}{36} = \frac{1}{6}$.
- **Empirical probability** is the relative frequency: the number of experiments in which $A$ happened divided by the number of all experiments. A new series of experiments usually gives a slightly different number. We use it when we cannot calculate the mathematical probability. We throw a drawing pin $500$ times and it lands point up $310$ times, so the empirical probability is $\frac{310}{500} = 0.62$.
- **Subjective probability** is a personal estimate based on experience, when we cannot repeat the experiment and cannot count the outcomes: “I estimate that our team will win tomorrow with probability $0.8$.” Someone else may estimate the same event differently; we do not calculate such an estimate and do not check it by repetition.

Check: is the probability that the drawing pin lands point up equal to $\frac{1}{2}$? (No: the two outcomes are not equally likely, so the formula $\frac{m}{n}$ does not hold. Experiments show approximately $0.62$.)

**The connection between empirical and mathematical probability.** If we repeat an experiment more and more times, the relative frequency settles around the mathematical probability (the **law of large numbers**). With few repetitions it can deviate a lot: in $10$ rolls of a die $4$ sixes may come up, a proportion of $0.4$. So we use the relative frequency from many experiments to estimate a probability when we cannot calculate it (the drawing pin). Conversely, the mathematical probability predicts what we will see with many repetitions: in $600$ rolls of a die we expect approximately $100$ sixes, but not exactly $100$.

In the simulation below (“Probability and relative frequency”) choose rolling a die and click “1000”. Watch how the proportion of sixes settles close to the mathematical probability $\frac{1}{6} \approx 0.17$.

**3. The sum and product of events.**

- **Sum** $A + B$: $A$ or $B$ happens (at least one of them).
- **Product** $A \cdot B$: $A$ and $B$ happen at the same time.

Two events are **mutually exclusive** if they cannot happen at the same time, so $A \cdot B$ is the impossible event. When rolling a die, “a 1 came up” and “a 2 came up” are mutually exclusive.

Check: are “an even number came up” and “a 6 came up” mutually exclusive? (No, six is even, so they can happen at the same time.)

**4. The probability of a sum.** For events in general
$$P(A + B) = P(A) + P(B) - P(A \cdot B).$$
When adding, we would count the outcomes that are in both events twice, so we subtract them once. If $A$ and $B$ are mutually exclusive, $P(A \cdot B) = 0$ and we simply get
$$P(A + B) = P(A) + P(B).$$

:::premisli
In a kitchen the probability that there is milk in the fridge is $0.7$, and that there are eggs $0.6$. Is the probability that there is at least one of the two $1.3$? Why not?
---
No, a probability cannot be greater than $1$. We counted the days when both are in the fridge twice. We must subtract $P(A \cdot B)$; this is at least $0.3$, because the sum must be at most $1$.
:::

**5. Conditional probability (Higher Level).** The probability of the event $A$ given that $B$ has already happened (with $P(B) > 0$) is
$$P(A/B) = \frac{P(A \cdot B)}{P(B)}.$$
In the Matura we write $P(A/B)$ and read it as “the probability of $A$ given $B$” (the slash does not mean division here); in other books you will also meet the notation $P(A \mid B)$, which means the same. The condition $B$ “narrows the world” to the outcomes in which $B$ happened, and among them we look at what proportion are favourable for $A$.

:::premisli
The first egg from the box was whole. What is now the probability that the second is whole too? Why is it no longer $\frac{10}{12}$?
---
$\frac{9}{11}$. There are $11$ eggs left in the box, and $9$ of them are whole. The condition “the first was whole” has changed the contents of the box.
:::

**6. The probability of a product (Higher Level).** From the definition of conditional probability it follows that
$$P(A \cdot B) = P(B) \cdot P(A/B).$$
The probability that both events happen is the probability of the first multiplied by the probability of the second when the first has already occurred. This is the rule for calculating in stages (e.g. two draws without replacement).

Now we can answer the question about the eggs. A **probability tree** helps: the branches are the outcomes, and the (conditional) probabilities are written on the branches.

:::risba skica
opis: Probability tree for two eggs from a box of 12 eggs, 2 of which are cracked. First egg: whole with probability 10/12, cracked with 2/12. After a whole one: second whole 9/11, cracked 2/11. After a cracked one: second whole 10/11, cracked 1/11. The paths give 90/132, 20/132, 20/132 and 2/132.
območje: 0; 0 .. 10; 7
enota: 30
črta: 0,5; 3,5 -> 3,5; 5,5
črta: 0,5; 3,5 -> 3,5; 1,5
črta: 3,5; 5,5 -> 6,5; 6,5
črta: 3,5; 5,5 -> 6,5; 4,5
črta: 3,5; 1,5 -> 6,5; 2,5
črta: 3,5; 1,5 -> 6,5; 0,5
točka: 0,5; 3,5 | | levo
napis: 2; 4,8 | 10/12 | nad levo
napis: 2; 2,2 | 2/12 | pod levo
napis: 3,5; 5,5 | whole | nad
napis: 3,5; 1,5 | cracked | pod
napis: 5; 6,2 | 9/11 | nad
napis: 5; 4,8 | 2/11 | pod
napis: 5; 2,2 | 10/11 | nad
napis: 5; 0,8 | 1/11 | pod
napis: 6,6; 6,5 | whole: 90/132 | desno
napis: 6,6; 4,5 | cracked: 20/132 | desno
napis: 6,6; 2,5 | whole: 20/132 | desno
napis: 6,6; 0,5 | cracked: 2/132 | desno
:::

Along the top path we multiply: $P = \frac{10}{12} \cdot \frac{9}{11} = \frac{90}{132} = \frac{15}{22} \approx 0.68$. The sum of all four paths is $1$, because one of them certainly happens.

Check: what is the probability that both eggs are cracked? ($\frac{2}{12} \cdot \frac{1}{11} = \frac{2}{132} = \frac{1}{66}$.)

**7. Independent events (Higher Level).** Events $A$ and $B$ are **independent** if information about one does not change the probability of the other, so $P(A/B) = P(A)$ (for $P(B) > 0$). Then
$$P(A \cdot B) = P(A) \cdot P(B).$$
Example: two successive tosses of a coin. When drawing without replacement the events are not independent.

Check: are “the first egg is whole” and “the second egg is whole” independent? (No: $\frac{9}{11} \ne \frac{10}{12}$.)

## Rešeni primeri

### Example 1 (easier): all the events of an experiment

A bag contains a red, a blue and a green ball. We draw one without looking. List all the events of this experiment and give the probability of each.

**Podatki:** sample space $\{R, M, Z\}$ (R red, M blue, Z green), $3$ equally likely outcomes
**Iščemo:** all the events and their probabilities

:::formula
number of events $= 2^n$, $P(A) = \dfrac{m}{n}$
:::

**Rešitev:**

1. There are $2^3 = 8$ events. We list them by the number of outcomes, so that we do not miss any.
2. No outcomes: $\emptyset$ (the impossible event), $P = \dfrac{0}{3} = 0$.
3. One outcome: $\{R\}$, $\{M\}$, $\{Z\}$, each with $P = \dfrac{1}{3}$.
4. Two outcomes: $\{R, M\}$, $\{R, Z\}$, $\{M, Z\}$, each with $P = \dfrac{2}{3}$.
5. Three outcomes: $\{R, M, Z\}$ (the certain event), $P = \dfrac{3}{3} = 1$.
6. We check: $1 + 3 + 3 + 1 = 8$. We may use mathematical probability because the three outcomes are equally likely.

Answer: the experiment has $8$ events with probabilities $0$, $\frac{1}{3}$ (three), $\frac{2}{3}$ (three) and $1$.

### Example 2 (easier): the sum of events when rolling a die

We roll a fair die. Event $A$: an even number came up. Event $B$: a number greater than $3$ came up. Calculate $P(A + B)$.

**Podatki:** fair die, $6$ equally likely outcomes; $A$: even number, $B$: number greater than $3$
**Iščemo:** $P(A + B)$

:::formula
$P(A + B) = P(A) + P(B) - P(A \cdot B)$
:::

**Rešitev:**

1. We write down the outcomes: $A = \{2, 4, 6\}$, $B = \{4, 5, 6\}$. There are $6$ outcomes altogether.
2. $P(A) = \dfrac{3}{6} = \dfrac{1}{2}$ and $P(B) = \dfrac{3}{6} = \dfrac{1}{2}$.
3. The events are not mutually exclusive (the outcomes $4$ and $6$ are in both), so we need the intersection: $A \cdot B = \{4, 6\}$, so $P(A \cdot B) = \dfrac{2}{6} = \dfrac{1}{3}$.
4. We use the formula that subtracts the outcomes counted twice:
$$P(A + B) = \frac{1}{2} + \frac{1}{2} - \frac{1}{3} = \frac{2}{3}.$$
5. We check by counting directly: $A + B = \{2, 4, 5, 6\}$ has $4$ outcomes, $\dfrac{4}{6} = \dfrac{2}{3}$. The agreement confirms the calculation.
6. Answer: the probability that an even number or a number greater than $3$ comes up is $\frac{2}{3}$.

### Example 3 (Higher Level): the product of events without replacement

A basket contains $5$ red and $3$ green apples. For a strudel you take two without looking. What is the probability that they are (a) both red, (b) of different colours?

**Podatki:** $5$ red and $3$ green apples, $8$ in total; we take $2$ without replacement
**Iščemo:** (a) $P(R_1 \cdot R_2)$, (b) the probability that the apples are of different colours

:::formula
$P(A \cdot B) = P(A) \cdot P(B/A)$; for mutually exclusive events $P(A + B) = P(A) + P(B)$
:::

**Rešitev:**

**(a)**
1. Event $R_1$: the first is red, $R_2$: the second is red. We are looking for $P(R_1 \cdot R_2) = P(R_1) \cdot P(R_2/R_1)$.
2. $P(R_1) = \dfrac{5}{8}$, because $5$ out of $8$ are red.
3. If the first was red, there are $7$ apples left in the basket, $4$ of them red, so $P(R_2/R_1) = \dfrac{4}{7}$. Conditional probability is necessary here, because the contents of the basket change after the first draw.
4. $P = \dfrac{5}{8} \cdot \dfrac{4}{7} = \dfrac{20}{56} = \dfrac{5}{14}$.

**(b)**
1. Different colours mean “first red and second green” or “first green and second red”. These are mutually exclusive events, so we add the probabilities.
2. $P(R_1 Z_2) = \dfrac{5}{8} \cdot \dfrac{3}{7} = \dfrac{15}{56}$ and $P(Z_1 R_2) = \dfrac{3}{8} \cdot \dfrac{5}{7} = \dfrac{15}{56}$.
3. $P = \dfrac{15}{56} + \dfrac{15}{56} = \dfrac{30}{56} = \dfrac{15}{28}$.
4. We check with combinations: $\dfrac{\binom{5}{1}\binom{3}{1}}{\binom{8}{2}} = \dfrac{15}{28}$. It agrees.

Answer: both apples are red with probability $\frac{5}{14}$, and of different colours with probability $\frac{15}{28}$.

### Example 4 (harder, Higher Level): conditional probability in quality control

A factory has two machines. Machine $A$ makes $60\,\%$ of all products, and machine $B$ makes $40\,\%$. With machine $A$, $2\,\%$ of the products are defective, and with machine $B$, $5\,\%$. We choose one product at random and it is defective. What is the probability that it was made by machine $A$?

**Podatki:** $P(A) = 0.6$, $P(B) = 0.4$, $P(K/A) = 0.02$, $P(K/B) = 0.05$
**Iščemo:** $P(A/K)$, the probability that a defective product comes from machine $A$

:::formula
$P(A/K) = \dfrac{P(A \cdot K)}{P(K)}$, $P(A \cdot K) = P(A) \cdot P(K/A)$
:::

**Rešitev:**

1. We denote: $A$ – the product comes from machine $A$, $B$ – from machine $B$, $K$ – the product is defective. Given: $P(A) = 0.6$, $P(B) = 0.4$, $P(K/A) = 0.02$, $P(K/B) = 0.05$.
2. We are looking for $P(A/K) = \dfrac{P(A \cdot K)}{P(K)}$.
3. We calculate the numerator with the product rule: $P(A \cdot K) = P(A) \cdot P(K/A) = 0.6 \cdot 0.02 = 0.012$.
4. Denominator: a product is defective if it is defective and from machine $A$, or defective and from machine $B$. These are mutually exclusive events, so we add:
$$P(K) = 0.6 \cdot 0.02 + 0.4 \cdot 0.05 = 0.012 + 0.020 = 0.032.$$
5. Your turn: divide the numerator by the denominator and write the answer as a percentage. Do more or fewer than half of the defective products come from machine $A$?

:::premisli
What is $P(A/K)$?
---
$P(A/K) = \dfrac{0.012}{0.032} = \dfrac{12}{32} = \dfrac{3}{8} = 0.375$, that is $37.5\,\%$. This is less than half: although machine $A$ makes more products, it has a lower defect rate, so it appears less often among the defective ones.
:::

## Pogoste napake

- **Forgetting the intersection in a sum.** “Milk $0.7$, eggs $0.6$, at least one $1.3$.” The outcomes where both events happen are counted twice. For events that are not mutually exclusive, subtract $P(A \cdot B)$; a probability above $1$ is always a sign of this mistake.
- **Swapping $P(A/B)$ and $P(B/A)$ (Higher Level).** “Machine $A$ has $2\,\%$ defects, so a defective product comes from machine $A$ with probability $0.02$.” These are two different questions with different conditions. Fix: first write down what you already know (the condition), and put this event after the slash.
- **Multiplying as if the events were independent (Higher Level).** “Two whole eggs: $\frac{10}{12} \cdot \frac{10}{12}$.” Without replacement the contents of the box change after the first draw. Fix: the second factor is the conditional probability $\frac{9}{11}$; $P(A) \cdot P(B)$ holds only for independent events.
- **Confusing “mutually exclusive” and “independent” (Higher Level).** “They cannot happen at the same time, so they do not disturb each other, so they are independent.” It is just the opposite: mutually exclusive events (with probabilities above $0$) are strongly dependent, because the second certainly does not happen if the first does. Fix: check for mutually exclusive events with $P(A \cdot B) = 0$ and for independence with $P(A \cdot B) = P(A) \cdot P(B)$.
- **Wrong denominator in conditional probability (Higher Level).** For $P(A/B)$ a student divides by the number of all outcomes. But the condition narrows the world to $B$. Fix: divide by $P(B)$, or by the number of outcomes in $B$.

## Povzetek

- An **event** is a subset of the outcomes; an experiment with $n$ outcomes has $2^n$ events.

**Complementary event:**

$$P(\overline{A}) = 1 - P(A)$$

- **Mathematical** probability $\frac{m}{n}$ holds for finitely many equally likely outcomes.
- **Empirical** probability is the relative frequency.
- **Subjective** probability is a personal estimate.
- The **sum** $A + B$ means “$A$ or $B$”, and the **product** $A \cdot B$ means “$A$ and $B$”.

The **probability of a sum** $P(A + B)$ is:

$$P(A) + P(B) - P(A \cdot B)$$

- For **mutually exclusive** events $P(A + B) = P(A) + P(B)$.

**Higher Level:** conditional probability (for $P(B) > 0$)

$$P(A/B) = \frac{P(A \cdot B)}{P(B)}$$

- **Product** of events:

$$P(A \cdot B) = P(B) \cdot P(A/B)$$

- For **independent** events $P(A \cdot B) = P(A) \cdot P(B)$.
- In problems with steps use a **tree**: we multiply the probabilities along a path.
- We add the probabilities of different paths that lead to the same event.

## Ponovitev

**Formule**
- $P(A) = \frac{m}{n}$ (learn by heart)
- $P(\overline{A}) = 1 - P(A)$ (learn by heart)
- $P(A + B) = P(A) + P(B) - P(A \cdot B)$ (learn by heart)
- (Higher Level) $P(A/B) = \frac{P(A \cdot B)}{P(B)}$ (learn by heart)
- (Higher Level) $P(A \cdot B) = P(B) \cdot P(A/B)$ (learn by heart)
- (Higher Level) independent: $P(A \cdot B) = P(A) \cdot P(B)$ (learn by heart)

**Postopek**
1. Write down the outcomes and the event in words.
2. With equally likely outcomes count: $P(A) = \frac{m}{n}$.
3. “Or” is a sum (subtract the intersection), “and” is a product.
4. With “at least” use the complementary event.
5. (Higher Level) With steps draw a tree: multiply along a path, add the paths to the same event.

**Pazi na**
- For events that are not mutually exclusive subtract $P(A \cdot B)$; a result above $1$ is a mistake.
- (Higher Level) Without replacement the second factor is a conditional probability: $\frac{10}{12} \cdot \frac{9}{11}$.
- (Higher Level) For $P(A/B)$ divide by $P(B)$, not by all the outcomes.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

We roll two fair dice at the same time, a red one and a blue one. Calculate the probability that the sum of the dots on the two dice is $8$.

**Rešitev:**

1. We write an outcome as an ordered pair (dots on the red die, dots on the blue die). There are $6 \cdot 6 = 36$ equally likely outcomes altogether.
2. The favourable outcomes are $(2, 6)$, $(3, 5)$, $(4, 4)$, $(5, 3)$ and $(6, 2)$, so $5$ outcomes.
3. By the classical definition $P = \frac{5}{36}$.
4. Answer: the probability that the sum of the dots is $8$ is $\frac{5}{36}$.

**Točkovanje:** 1 mark for the number of all outcomes $36$, 1 mark for all $5$ favourable outcomes, 1 mark for $\frac{5}{36}$.

### Question 2: shorter structured question, 6 marks, Paper 1 (no calculator)

A bag contains $4$ red, $3$ blue and $5$ green balls. We draw $3$ balls at once without looking.

a) Calculate the probability that all three balls drawn are green. (2 marks)
b) Calculate the probability that all three balls drawn are of different colours. (2 marks)
c) Calculate the probability that at least one of the balls drawn is red. (2 marks)

**Rešitev:**

1. a) The number of all equally likely selections of $3$ balls out of $12$ is $\binom{12}{3} = \frac{12 \cdot 11 \cdot 10}{3 \cdot 2 \cdot 1} = 220$.
2. a) There are $\binom{5}{3} = 10$ favourable selections, so $P = \frac{10}{220} = \frac{1}{22}$.
3. b) We choose one ball of each colour: $4 \cdot 3 \cdot 5 = 60$ selections, $P = \frac{60}{220} = \frac{3}{11}$.
4. c) The complementary event is “no ball is red”, so all three are from the $8$ that are not red: $\binom{8}{3} = 56$ selections.
5. c) $P = 1 - \frac{56}{220} = 1 - \frac{14}{55} = \frac{41}{55}$.
6. Answer: a) $\frac{1}{22}$, b) $\frac{3}{11}$, c) $\frac{41}{55}$.

**Točkovanje:** a) 1 mark for the number of all selections $\binom{12}{3} = 220$, 1 mark for $\frac{1}{22}$; b) 1 mark for $4 \cdot 3 \cdot 5 = 60$ favourable selections, 1 mark for $\frac{3}{11}$; c) 1 mark for the complementary event and $\binom{8}{3} = 56$ (or for the sum of the cases with $1$, $2$ and $3$ red balls, $112 + 48 + 4 = 164$), 1 mark for $\frac{41}{55}$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

There are $30$ students in a class. $18$ of them train in a sport, $12$ play an instrument, and $6$ students train in a sport and play an instrument. We choose one student at random. Event $S$: the chosen student trains in a sport. Event $I$: the chosen student plays an instrument.

a) Calculate $P(S + I)$ and describe the event $S + I$ in words. (2 marks)
b) Calculate the probability that the chosen student does not train in a sport and does not play an instrument. (1 mark)
c) The chosen student plays an instrument. Calculate the probability that he or she also trains in a sport. (2 marks)
d) Are the events $S$ and $I$ mutually exclusive? Are they independent? Justify both answers by calculation. (3 marks)
e) We choose two different students from the class at random. Calculate the probability that both play an instrument. (2 marks)

**Rešitev:**

1. a) $P(S) = \frac{18}{30} = \frac{3}{5}$, $P(I) = \frac{12}{30} = \frac{2}{5}$, $P(S \cdot I) = \frac{6}{30} = \frac{1}{5}$.
2. a) $P(S + I) = \frac{3}{5} + \frac{2}{5} - \frac{1}{5} = \frac{4}{5}$. Event $S + I$: the chosen student trains in a sport or plays an instrument (at least one of the two).
3. b) The required event is the complementary event of the event $S + I$, so $P = 1 - \frac{4}{5} = \frac{1}{5}$.
4. c) $P(S/I) = \frac{P(S \cdot I)}{P(I)} = \frac{1/5}{2/5} = \frac{1}{2}$ (of the $12$ students who play an instrument, $6$ train in a sport).
5. d) The events are not mutually exclusive, because $P(S \cdot I) = \frac{1}{5} \ne 0$: $6$ students train in a sport and play an instrument.
6. d) $P(S) \cdot P(I) = \frac{3}{5} \cdot \frac{2}{5} = \frac{6}{25}$, $P(S \cdot I) = \frac{1}{5} = \frac{5}{25}$. Since $P(S \cdot I) \ne P(S) \cdot P(I)$, the events are not independent (this is also shown by $P(S/I) = \frac{1}{2} \ne \frac{3}{5} = P(S)$).
7. e) The first student chosen plays an instrument with probability $\frac{12}{30}$, the second, given this, with probability $\frac{11}{29}$: $P = \frac{12}{30} \cdot \frac{11}{29} = \frac{132}{870} = \frac{22}{145}$.
8. Answer: a) $\frac{4}{5}$, b) $\frac{1}{5}$, c) $\frac{1}{2}$, d) the events are not mutually exclusive and not independent, e) $\frac{22}{145}$.

**Točkovanje:** a) 1 mark for the formula $P(S + I) = P(S) + P(I) - P(S \cdot I)$ with the correct data, 1 mark for $\frac{4}{5}$ and the description of the event; b) 1 mark for $\frac{1}{5}$ (complementary event); c) 1 mark for the conditional probability $\frac{P(S \cdot I)}{P(I)}$ or for narrowing down to the $12$ students with an instrument, 1 mark for $\frac{1}{2}$; d) 1 mark for justifying that the events are not mutually exclusive, 1 mark for comparing $P(S \cdot I)$ with $P(S) \cdot P(I)$, 1 mark for the conclusion that they are not independent; e) 1 mark for the product with the conditional probability $\frac{12}{30} \cdot \frac{11}{29}$ or for $\binom{12}{2} : \binom{30}{2}$, 1 mark for $\frac{22}{145}$.

### Oral question 1

:::premisli
Explain the terms experiment, event and sample space, and write the classical definition of probability.
---
An experiment is an action that we can repeat under the same conditions and whose outcome depends on chance, for example rolling a die. The sample space is the set of all possible outcomes of the experiment; when rolling a die it is $\{1, 2, 3, 4, 5, 6\}$. An event is a subset of the sample space, for example “an even number came up” $= \{2, 4, 6\}$. If an experiment has $n$ equally likely outcomes and $m$ outcomes are favourable for the event $A$, then by the classical definition $P(A) = \frac{m}{n}$.
:::

### Oral question 2

:::premisli
Write the formula for the probability of the sum of two events, justify it and say when it simplifies.
---
For any two events $P(A + B) = P(A) + P(B) - P(A \cdot B)$. In the sum $P(A) + P(B)$ we count the outcomes that are in both events twice, so we subtract the probability of the product $A \cdot B$ once. For classical probability this follows from counting $|A + B| = |A| + |B| - |A \cdot B|$, which we divide by the number of all outcomes. If the events are mutually exclusive, $P(A \cdot B) = 0$ and $P(A + B) = P(A) + P(B)$.
:::

### Oral question 3

:::premisli
(Higher Level) Explain the difference between mutually exclusive and independent events, and give an example of each kind.
---
Two events are mutually exclusive if they cannot happen at the same time, so $P(A \cdot B) = 0$. Two events are independent if the outcome of one does not change the probability of the other, so $P(A \cdot B) = P(A) \cdot P(B)$. In one roll of a die the events “a $1$ comes up” and “a $2$ comes up” are mutually exclusive, while in two tosses of a coin the events “the first toss is heads” and “the second toss is heads” are independent. Mutually exclusive events that both have positive probability are not independent, because the second certainly does not happen if the first does.
:::

## Drugače: Na sliki

Imagine a rectangle with area $1$ that represents all the outcomes. The event $A$ is a shape inside it, and its area is $P(A)$. The event $B$ is another shape.

- The sum $A + B$ is the area that they cover together. If the shapes overlap, we count the overlapping region twice when we add the areas, so we subtract it once: this is $P(A \cdot B)$.
- The product $A \cdot B$ is the area of the overlap.
- (Higher Level) Conditional probability $P(A/B)$: we stay only inside the shape $B$ and ask what part of the shape $B$ is also covered by $A$. This is the area of the overlap divided by the area of $B$.

(Higher Level) When calculating in stages draw a **tree**. From the start draw branches for the possible outcomes of the first step and write the probabilities on them. From the end of each branch draw new branches with the conditional probabilities of the second step. You get the probability of a whole path by multiplying the probabilities along it.

(Higher Level) Imagine a board with rows of pegs (a Galton board) through which balls fall. At each peg a ball goes either left or right. Each peg is one event in the sequence, and the path to a particular bin is a product of such events. Since the ball decides independently at each peg, we multiply the probabilities along the path. Several different paths lead to the same bin, and we add their probabilities (the paths are mutually exclusive). With three rows and equal left/right probability we reach an outermost bin by only one path: $\left(\dfrac{1}{2}\right)^3 = \dfrac{1}{8}$. We end up in each of the two middle bins by $3$ paths, so $\dfrac{3}{8}$. In the simulation below (“Probability and relative frequency”) you can check something similar: when you repeat an experiment many times, the relative frequency approaches the calculated probability.

## Drugače: Bolj natančno

**Why does the sum formula hold?** Let the number of all outcomes be $n$. We get the number of outcomes in $A + B$ by the inclusion-exclusion principle:
$$|A + B| = |A| + |B| - |A \cdot B|,$$
because we count the outcomes in the intersection in $|A|$ and in $|B|$, that is, twice. If we divide everything by $n$, we get
$$P(A + B) = P(A) + P(B) - P(A \cdot B).$$

**Why is conditional probability like this (Higher Level)?** In classical probability $B$ has $|B|$ outcomes. If we know that $B$ has happened, the space of outcomes is narrowed to $B$, and the favourable outcomes are those in $A \cdot B$. So
$$P(A/B) = \frac{|A \cdot B|}{|B|} = \frac{|A \cdot B|/n}{|B|/n} = \frac{P(A \cdot B)}{P(B)}.$$

**Independence (Higher Level).** For $P(B) > 0$ two events are independent exactly when $P(A/B) = P(A)$, which by the definition of conditional probability is equivalent to $P(A \cdot B) = P(A) \cdot P(B)$. In Example 2 $P(A \cdot B) = \dfrac{1}{3}$, while $P(A) \cdot P(B) = \dfrac{1}{4}$. Since the values differ, the events “even number” and “greater than $3$” are not independent.

## Preveri se

? (no calculator) An experiment has $4$ outcomes. How many events does it have if we also count the impossible event and the certain event?
= 16
~ 14 | You left out the impossible event and the certain event.
~ 4 | These are only the elementary events.
> Each outcome either is in the event or is not, so there are $2^4 = 16$ events.

? Which probability is subjective?
- in $200$ tosses of a coin $96$ heads came up, so $0.48$
~ This is a relative frequency from experiments, an empirical probability.
+ a classmate estimates that he will get the top grade in a test with probability $0.7$
- from a pack of $52$ cards we draw a heart with probability $\frac{13}{52}$
~ This is a mathematical probability: $13$ favourable out of $52$ equally likely outcomes.
> The classmate's estimate is based on feeling and experience, not on counting outcomes or repeating an experiment.

? For events $A$ and $B$ we have $P(A) = 0.5$, $P(B) = 0.4$ and $P(A + B) = 0.6$. What is $P(A \cdot B)$? Enter it as a decimal number.
= 0.3 | 0.01
~ 0.2 | This is $P(A) \cdot P(B)$, which holds only for independent events. Here you do not know that they are independent, so use the sum formula.
~ 0.9 | This is $P(A) + P(B)$. The product $A \cdot B$ means “both at once” and cannot be more likely than $A$ alone.
~ 0.0 | It would be zero for mutually exclusive events, but then $P(A + B) = 0.9$, not $0.6$.
> From $P(A + B) = P(A) + P(B) - P(A \cdot B)$ it follows that $P(A \cdot B) = 0.5 + 0.4 - 0.6 = 0.3$.

? (Higher Level) For events $A$ and $B$ we have $P(A) = 0.6$, $P(B) = 0.4$ and $P(A \cdot B) = 0.12$. What is $P(A/B)$?
- $0.2$
~ This is $P(B/A) = \frac{0.12}{0.6}$: it is divided by the probability of the wrong event. The condition is $B$, so divide by $P(B)$.
+ $0.3$
- $0.048$
~ This is $0.12 \cdot 0.4$. You get a conditional probability by dividing by $P(B)$, not by multiplying.
> $P(A/B) = \dfrac{P(A \cdot B)}{P(B)} = \dfrac{0.12}{0.4} = 0.3$.

? (Higher Level) A cookbook has $20$ recipes:

| | quick | slow |
|---|---|---|
| sweet | $6$ | $4$ |
| savoury | $3$ | $7$ |

You choose a sweet recipe at random. What is the probability that it is quick?
- $0.3$
~ This is $\frac{6}{20}$: it is divided by all the recipes. The condition “sweet” narrows the choice to the $10$ sweet recipes.
- $\frac{2}{3}$
~ This is $\frac{6}{9}$, the probability that a quick recipe is sweet. The condition and the event are swapped.
+ $0.6$
- $0.45$
~ This is $\frac{9}{20}$, the proportion of all quick recipes. The information that the recipe is sweet has been ignored.
> Of the $10$ sweet recipes $6$ are quick, so $P(\text{quick}/\text{sweet}) = \frac{6}{10} = 0.6$.

? (Higher Level) From a box of $12$ eggs, $2$ of which are cracked, you take two. Why is the probability that both are whole not $\frac{10}{12} \cdot \frac{10}{12}$?
- because we should add the probabilities, not multiply them
~ We add with “or” (mutually exclusive outcomes). Here both eggs are whole at once, which is a product of events.
+ because after the first whole egg there are $11$ eggs left in the box and only $9$ whole ones
- because the events are mutually exclusive
~ Both eggs can be whole at once, so the events are not mutually exclusive. The problem is that they are dependent.
- because we have to use combinations, and multiplying never gives the right result
~ Multiplying gives the right result if the second factor is a conditional probability: $\frac{10}{12} \cdot \frac{9}{11}$. You get the same with combinations.
> The first draw changes the box, so the second factor is the conditional probability $\frac{9}{11}$: $P = \frac{10}{12} \cdot \frac{9}{11} = \frac{15}{22}$.

? (Higher Level) A slice of bread and jam falls off the table and lands jam side down with probability approximately $0.6$; the falls are independent. You drop the bread three times. Approximately what is the probability that it lands jam side down at least once?
- approximately $1.8$
~ This is $3 \cdot 0.6$. A probability cannot be greater than $1$: the events are not mutually exclusive, so you must not simply add them.
- approximately $0.22$
~ This is $0.6^3$, the probability that the bread lands jam side down *every time*, not at least once.
+ approximately $0.94$
- approximately $0.6$
~ This is the probability for a single fall. With three falls “at least once” has more chances, so the probability is greater.
> The complementary event is “jam side up every time”: $0.4^3 = 0.064$. So $P = 1 - 0.064 = 0.936 \approx 0.94$.

:::simboli
P | probability of an event | P(A) = \frac{m}{n} | | always between 0 and 1
A, B | events | | | in the example with the machines: the product comes from machine A or B
\overline{A} | complementary event of the event A | | | happens when A does not happen
m | number of outcomes favourable for the event A | | |
n | number of all equally likely outcomes | | |
K | event that a product is defective | | |
G | certain event | P(G) = 1 | | always happens
N | impossible event | P(N) = 0 | | never happens
:::

<<RACUN
vrednost: 6/36 | 1/6
vrednost: 310/500 | 0.62
vrednost: 600/6 | 100
vrednost: 4/10 | 0.4
vrednost: 96/200 | 0.48
vrednost: 2**3 | 8
vrednost: 1+3+3+1 | 8
vrednost: 2**4 | 16
vrednost: 5/(6*6) | 5/36
vrednost: factorial(12)/(factorial(3)*factorial(9)) | 220
vrednost: factorial(5)/(factorial(3)*factorial(2))/220 | 1/22
vrednost: 4*3*5/220 | 3/11
vrednost: factorial(8)/(factorial(3)*factorial(5)) | 56
vrednost: 1-56/220 | 41/55
vrednost: (4*28+6*8+4)/220 | 41/55
vrednost: 18/30+12/30-6/30 | 4/5
vrednost: 1-4/5 | 1/5
vrednost: (6/30)/(12/30) | 1/2
vrednost: (18/30)*(12/30) | 6/25
vrednost: 12/30*11/29 | 22/145
vrednost: (factorial(12)/(factorial(2)*factorial(10)))/(factorial(30)/(factorial(2)*factorial(28))) | 22/145
>>
