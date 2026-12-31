---
izvirnik: 635ed39d316c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

*(Higher Level) The Matura tests a sequence of independent trials and Bernoulli's formula only at Higher Level.*

Maja plays the electric guitar and is applying for the entrance audition of a music school. The panel will give her a difficult riff (a short guitar motif) that she has to play five times in a row. She will be accepted if she plays it without a mistake at least four times. In practice she manages this in $8$ out of $10$ attempts, so she takes the probability $p = 0.8$ for one trial.

Maja wonders whether $0.8$ is enough. Will she be accepted with that probability or with a much smaller one? Guessing does not help: she may spoil the riff the first, third or fifth time, and every such course of events has to be taken into account. By the end of the lesson you will be able to calculate the answer in two lines. The same calculation is used in quality control (how many products in a batch are defective), in genetics and in every problem where the same trial is repeated.

## Razlaga

**1. One example from start to finish.** Let us start with a smaller question. Maja plays the riff three times. What is the probability that she succeeds exactly twice?

Let $Z$ denote a successful trial (the riff without a mistake) and $N$ an unsuccessful one. $P(Z) = 0.8$, $P(N) = 0.2$. Exactly two successes can happen in three ways:

| course | probability of the course |
|---|---|
| $ZZN$ | $0.8 \cdot 0.8 \cdot 0.2 = 0.128$ |
| $ZNZ$ | $0.8 \cdot 0.2 \cdot 0.8 = 0.128$ |
| $NZZ$ | $0.2 \cdot 0.8 \cdot 0.8 = 0.128$ |

Within one course we multiply the probabilities of the individual trials, because one trial does not affect another (the events are independent). The courses exclude each other, so we add them: $3 \cdot 0.128 = 0.384$.

:::premisli
Why do all three courses have the same probability, although the mistake is in a different place each time?
---
Because every course contains the factor $0.8$ exactly twice and $0.2$ once. In multiplication the order of the factors does not affect the product.
:::

**2. What holds in general.** Say that we repeat a trial $n$ times and it succeeds each time with probability $p$. We notice two things:

- every course with $k$ successes has probability $p^k q^{n-k}$, where $q = 1 - p$;
- there are as many such courses as there are ways of choosing the $k$ successful trials out of $n$ trials, that is $\binom{n}{k}$. In the example $\binom{3}{2} = 3$.

**3. A sequence of independent trials.** We can calculate in this way when all three of these hold:

- we repeat the same trial $n$ times;
- we are interested only in whether the event $A$ happens or not, and $P(A) = p$ is the same at every repetition;
- the trials are independent: the outcome of one does not change the probability in another.

Such a sequence is called a **sequence of independent trials** (also a Bernoulli sequence). The probability that the event $A$ happens exactly $k$ times in $n$ trials is given by **Bernoulli's formula**:

$$P_n(k) = \binom{n}{k}p^k q^{n-k}$$

Drawing cards from a pack without replacement is not such a sequence: when you draw an ace, there are fewer aces in the pack and the probability changes.

**4. All the probabilities together.** For $n = 3$ and $p = 0.8$ we calculate all four possibilities:

:::risba stolpci
opis: Bar chart of the probabilities P₃(k) in per cent for p = 0.8. No successes 0.8 %, one success 9.6 %, two successes 38.4 %, three successes 51.2 %. 100 % in total.
podnapis: Probability of k successes in 3 trials (p = 0.8)
os: probability (%)
korak: 10
stolpec: k = 0 | 0,8
stolpec: k = 1 | 9,6
stolpec: k = 2 | 38,4
stolpec: k = 3 | 51,2
:::

The sum is $0.008 + 0.096 + 0.384 + 0.512 = 1$. This is no coincidence. The terms $q^3$, $3pq^2$, $3p^2q$, $p^3$ are exactly the terms of the expansion of $(q+p)^3$ by the binomial theorem. So for every $n$

$$P_n(0) + P_n(1) + \dots + P_n(n) = (q+p)^n = 1^n = 1$$

and Bernoulli's formula is just one term of the binomial expansion.

In the simulation below (“Repeating independent trials”) choose tossing a coin, click “Restart” and then “1 trial” three times; after each toss read the “last outcome” and count the heads. Repeat the series at least $16$ times and record how many times exactly two heads come up: you expect approximately $6$ such series, that is $3$ out of $8$, as predicted by $P_3(2) = \binom{3}{2} \cdot 0.5^2 \cdot 0.5 = \frac{3}{8}$.

**5. “At least” and “at most”.** “At least $k$” means $k$ or more, “at most $k$” means $k$ or fewer. When we would have to add many terms, the complementary event is a shorter way. The complementary event of “at least one success” is “no successes”:

$$P(\text{at least one success}) = 1 - P_n(0) = 1 - q^n$$

Similarly, the complementary event of “at least $2$” is the event “at most $1$”, that is $k = 0$ or $k = 1$.

:::premisli
What happens to the probability of “at least one success” when the number of trials $n$ increases and $p$ stays the same? Predict before you calculate.
---
It rises towards $1$. Since $0 < q < 1$, $q^n$ becomes smaller and smaller, and $1 - q^n$ approaches $1$. With enough trials you almost certainly succeed at least once.
:::

## Rešeni primeri

### Example 1 (easier): a scale without a mistake

When practising, a pianist plays a fast scale without a mistake with probability $0.9$. He plays it four times. What is the probability that he succeeds exactly three times?

**Podatki:** $n = 4$, $k = 3$, $p = 0.9$, $q = 0.1$
**Iščemo:** $P_4(3)$

:::formula
$P_n(k) = \binom{n}{k}p^k q^{n-k}$
:::

**Rešitev:**

1. The trials are independent and $p$ is the same each time, so we use Bernoulli's formula.
2. One course, for example $ZZZN$, has probability $0.9^3 \cdot 0.1 = 0.0729$.
3. The spoiled trial can be any of the four: $\binom{4}{3} = 4$.
4. $P_4(3) = 4 \cdot 0.0729 = 0.2916$.
5. Answer: the probability is approximately $0.29$, that is about $29\,\%$.

### Example 2: a music quiz

In a radio quiz $6$ extracts are played. For each one the contestant chooses the piece from $6$ options. Tine does not know any of them and guesses every time. What is the probability that he guesses at least one correctly? And what is the probability that he guesses at most one?

**Podatki:** $n = 6$, $p = \frac{1}{6}$, $q = \frac{5}{6}$
**Iščemo:** $P(\text{at least } 1)$ and $P(\text{at most } 1)$

:::formula
$P(\text{at least } 1) = 1 - P_6(0)$, $P(\text{at most } 1) = P_6(0) + P_6(1)$
:::

**Rešitev:**

1. He guesses none: $P_6(0) = \left(\frac{5}{6}\right)^6 \approx 0.3349$.
2. “At least one” is the complementary event: $1 - 0.3349 = 0.6651$.
3. Exactly one: $P_6(1) = 6 \cdot \frac{1}{6} \cdot \left(\frac{5}{6}\right)^5 \approx 0.4019$.
4. “At most one” means $0$ or $1$: $0.3349 + 0.4019 = 0.7368$.
5. Answer: he guesses at least one with probability approximately $0.665$, and at most one with probability approximately $0.737$.

### Example 3 (harder): how many takes

Vocals are being recorded in a studio. A take is free of disturbing noise with probability $0.3$, and the takes are independent of one another. What is the smallest number of takes they must record to have at least one clean take with probability at least $0.95$?

**Podatki:** $p = 0.3$, $q = 0.7$, required probability $0.95$
**Iščemo:** the smallest $n$

:::formula
$1 - q^n \ge 0.95$
:::

**Rešitev:**

1. The unknown is the number of trials, so we take the complementary event “no take is clean”, which has probability $0.7^n$.
2. We rewrite the condition $1 - 0.7^n \ge 0.95$ as $0.7^n \le 0.05$.
3. We take logarithms. Since $\ln 0.7 < 0$, the inequality sign is reversed: $n \ge \frac{\ln 0.05}{\ln 0.7} \approx 8.40$.
4. Check: for $n = 8$ we have $1 - 0.7^8 \approx 0.942$, too little; for $n = 9$ we have $1 - 0.7^9 \approx 0.960$.
5. Answer: they must record at least $9$ times.

### Example 4: your turn (Maja's audition)

Let us return to Maja. What is the probability that in $5$ trials she plays the riff without a mistake at least four times, if $p = 0.8$?

**Podatki:** $n = 5$, $p = 0.8$, $q = 0.2$
**Iščemo:** $P(\text{at least } 4) = P_5(4) + P_5(5)$

:::formula
$P_n(k) = \binom{n}{k}p^k q^{n-k}$
:::

**Rešitev:**

1. “At least four times” means $k = 4$ or $k = 5$; there are only two terms, so we add them directly.
2. $P_5(4) = 5 \cdot 0.8^4 \cdot 0.2 = 0.4096$.
3. Calculate $P_5(5)$ and the sum yourself, then check:

:::premisli
What is the probability that Maja is accepted?
---
$P_5(5) = 0.8^5 = 0.32768$, in total $0.4096 + 0.32768 = 0.73728$. She is accepted with probability approximately $0.74$, which is noticeably less than $0.8$.
:::

## Pogoste napake

- **Without the binomial coefficient.** Anyone who calculates only $0.8^2 \cdot 0.2 = 0.128$ has counted one course, for example $ZZN$. Exactly $k$ successes can be arranged in $\binom{n}{k}$ ways; you must count them all.
- **“At least one” as $n \cdot p$.** For $6$ guesses with $p = \frac{1}{6}$ this would give $1$, that is certainty, which is not true. For $10$ guesses the probability would exceed $1$. Correct: $1 - q^n$.
- **Wrong complementary event.** The opposite of “at least $2$” is not “at most $2$” but “at most $1$”. Write down all $k$ from $0$ to $n$ and cross out those that the event includes.
- **The formula where the trials are not independent.** When choosing without replacement (three CDs from a box in which some are damaged) $p$ changes. There you calculate with combinations, not with Bernoulli's formula.
- **Wrong exponents.** $p$ has the exponent $k$ (the number of successes), and $q$ has $n - k$ (the number of failures). The sum of the exponents is always $n$.

## Povzetek

**Sequence of independent trials:**

- the same trial $n$ times;
- two outcomes: $A$ or not $A$;
- $P(A) = p$ is the same each time, $q = 1 - p$;
- the trials are independent.

**Bernoulli's formula:**

$$P_n(k) = \binom{n}{k}p^k q^{n-k}$$

- $\binom{n}{k}$ counts the courses, $p^k q^{n-k}$ is the probability of one course.
- **“At least one success”:** $1 - q^n$.
- With “at least” and “at most” choose the shorter way: add directly or use the complementary event.
- All the probabilities $P_n(0)$ to $P_n(n)$ are terms of the expansion of $(q+p)^n$, so their sum is $1$.
- When drawing without replacement the formula does not hold.

## Ponovitev

*(Higher Level)*

**Formule**
- $q = 1 - p$ (learn by heart)
- $P_n(k) = \binom{n}{k}p^k q^{n-k}$ (formula sheet, Higher Level)
- at least one success: $1 - q^n$ (learn by heart)
- $P_n(0) + P_n(1) + \dots + P_n(n) = 1$ (learn by heart)

**Postopek**
1. Check the conditions: the same trial $n$ times, two outcomes, independent trials, the same $p$ each time.
2. Determine $n$, $k$, $p$ and $q = 1 - p$.
3. For exactly $k$ successes substitute into Bernoulli's formula.
4. With “at least” and “at most” choose the shorter way: add or use the complementary event.
5. Without replacement calculate with combinations, not with Bernoulli's formula.

**Pazi na**
- Do not forget $\binom{n}{k}$: it counts all the courses with $k$ successes.
- “At least one” is $1 - q^n$, not $n \cdot p$.
- The opposite of “at least $2$” is “at most $1$”, not “at most $2$”.

## Za maturo

### Question 1 (Higher Level): shorter structured question, 7 marks, Paper 1 (no calculator)

An archer hits the target with probability $\frac{2}{3}$, and the outcomes of the shots are independent of one another. The archer shoots at the target $4$ times.

a) Justify why we can use Bernoulli's formula, and write down $n$, $p$ and $q$. (1 mark)
b) Calculate the probability that the target is hit exactly twice. (2 marks)
c) Calculate the probability that the target is hit at least once. (2 marks)
d) Calculate the probability that the target is hit at least three times. (2 marks)

**Rešitev:**

1. a) We repeat the same trial (a shot) $4$ times, we are interested only in whether the archer hits the target, the probability of a hit is the same each time and the shots are independent. So $n = 4$, $p = \frac{2}{3}$, $q = 1 - p = \frac{1}{3}$.
2. b) $P_4(2) = \binom{4}{2}\left(\frac{2}{3}\right)^2\left(\frac{1}{3}\right)^2 = 6 \cdot \frac{4}{9} \cdot \frac{1}{9} = \frac{24}{81} = \frac{8}{27}$.
3. c) The complementary event is “no hits”: $P_4(0) = \left(\frac{1}{3}\right)^4 = \frac{1}{81}$, so $P = 1 - \frac{1}{81} = \frac{80}{81}$.
4. d) “At least three times” means $k = 3$ or $k = 4$: $P_4(3) = 4 \cdot \frac{8}{27} \cdot \frac{1}{3} = \frac{32}{81}$ and $P_4(4) = \left(\frac{2}{3}\right)^4 = \frac{16}{81}$.
5. d) $P = \frac{32}{81} + \frac{16}{81} = \frac{48}{81} = \frac{16}{27}$.
6. Answer: a) $n = 4$, $p = \frac{2}{3}$, $q = \frac{1}{3}$, b) $\frac{8}{27}$, c) $\frac{80}{81}$, d) $\frac{16}{27}$.

**Točkovanje:** a) 1 mark for the justification (same trial, equal probability, independence) and $n = 4$, $p = \frac{2}{3}$, $q = \frac{1}{3}$; b) 1 mark for correctly substituting into Bernoulli's formula, 1 mark for $\frac{8}{27}$; c) 1 mark for the complementary event $1 - q^4$, 1 mark for $\frac{80}{81}$; d) 1 mark for $P_4(3) + P_4(4)$ with the correct terms, 1 mark for $\frac{16}{27}$.

### Question 2 (Higher Level): structured question, 10 marks, Paper 2 (with a calculator)

A machine makes a defective product with probability $0.04$, independently of the other products. The products are packed in boxes of $20$. A shop returns a box if it contains at least $2$ defective products. Round the results to four decimal places.

a) Calculate the probability that there are no defective products in a box. (2 marks)
b) Calculate the probability that there are exactly $2$ defective products in a box. (2 marks)
c) Calculate the probability that the shop returns a box. (3 marks)
d) The shop receives $5$ boxes. Calculate the probability that it returns none of them. (3 marks)

**Rešitev:**

1. a) This is a sequence of independent trials with $n = 20$; $p = 0.04$; $q = 0.96$. $P_{20}(0) = 0.96^{20} = 0.442002\ldots \approx 0.4420$.
2. b) $P_{20}(2) = \binom{20}{2} \cdot 0.04^2 \cdot 0.96^{18} = 190 \cdot 0.0016 \cdot 0.479603\ldots = 0.145799\ldots \approx 0.1458$.
3. c) The complementary event of “at least $2$ defective products” is “at most $1$ defective product”. $P_{20}(1) = 20 \cdot 0.04 \cdot 0.96^{19} = 0.368335\ldots$
4. c) $P = 1 - P_{20}(0) - P_{20}(1) = 1 - 0.442002\ldots - 0.368335\ldots = 0.189662\ldots \approx 0.1897$.
5. d) A box is not returned with probability $1 - 0.189662\ldots = 0.810337\ldots$. The products are independent of one another, so the events “the box is not returned” for different boxes are also independent, and $P = (0.810337\ldots)^5 = 0.349406\ldots \approx 0.3494$. (With the rounded value $0.8103$ we get $0.3493$, which is also acceptable.)
6. Answer: a) $0.4420$; b) $0.1458$; c) $0.1897$; d) $0.3494$.

**Točkovanje:** a) 1 mark for $0.96^{20}$ (correct $n$, $p$, $q$), 1 mark for $0.4420$; b) 1 mark for correctly substituting into Bernoulli's formula with $\binom{20}{2} = 190$, 1 mark for $0.1458$; c) 1 mark for the complementary event “at most $1$”, 1 mark for the intermediate result $P_{20}(1) \approx 0.3683$ and 1 mark for $0.1897$; d) 1 mark for the probability $0.8103$ that a box is not returned, 1 mark for the power with exponent $5$ (product of independent events), 1 mark for $0.3494$ (or $0.3493$ if calculated with the rounded value $0.8103$).

### Oral question 1

:::premisli
(Higher Level) When do we speak of a sequence of independent trials? List the conditions and give an example that is not such a sequence.
---
We speak of a sequence of independent trials when we repeat the same trial $n$ times. At each repetition we are interested only in whether the event $A$ happens or not, and the probability $P(A) = p$ is the same each time. The trials are independent, which means that the outcome of one trial does not change the probability in another. An example that is not such a sequence is drawing cards from a pack without replacement, because after each draw the composition of the pack changes, and with it the probability.
:::

### Oral question 2

:::premisli
(Higher Level) Derive Bernoulli's formula for the probability that an event happens exactly $k$ times in $n$ independent trials.
---
In one trial the event happens with probability $p$ and does not happen with probability $q = 1 - p$. One course with $k$ successes and $n - k$ failures is a product of independent events, so it has probability $p^k q^{n-k}$, no matter in which trials the successes are. The positions of the $k$ successes among the $n$ trials can be chosen in $\binom{n}{k}$ ways, so there are $\binom{n}{k}$ such courses. The courses are mutually exclusive, so we add their probabilities and get $P_n(k) = \binom{n}{k}p^k q^{n-k}$.
:::

### Oral question 3

:::premisli
(Higher Level) Justify why the sum of the probabilities $P_n(0) + P_n(1) + \dots + P_n(n)$ equals $1$.
---
The probabilities $P_n(k) = \binom{n}{k}p^k q^{n-k}$ are exactly the terms of the expansion of the power $(q + p)^n$ by the binomial theorem. So their sum equals $(q + p)^n$. Since $q + p = 1$, the sum equals $1^n = 1$. This agrees with the fact that the events “exactly $k$ successes” for $k = 0, 1, \dots, n$ cover all the outcomes and are pairwise mutually exclusive.
:::

## Drugače: Z analogijo

Imagine a mixing desk with five switches. Each switch can be up (success) or down (failure). Bernoulli's formula answers two separate questions. First: in how many ways can you put exactly four switches up? That is $\binom{5}{4} = 5$. Second: how likely is one such arrangement? That is $p^4 q$. The product of the two is the probability that exactly four switches are up, no matter which.

The analogy also shows why we need independence: if the switches were connected (you lift one and the neighbouring one lifts too), the arrangements with four switches up would no longer be equally likely.

## Drugače: Bolj natančno

Let $X$ be the number of successes in $n$ independent trials. The events $X = 0$, $X = 1$, …, $X = n$ are pairwise mutually exclusive and together cover all the outcomes. The event $X = k$ is the sum of $\binom{n}{k}$ mutually exclusive courses; each course is a product of $n$ independent events, $k$ with probability $p$ and $n - k$ with probability $q$. Hence

$$P(X = k) = \binom{n}{k}p^k q^{n-k}$$

By the binomial theorem $\sum_{k=0}^{n} P(X = k) = (p+q)^n = 1$, which confirms that we have covered all the outcomes. We say that such an $X$ is **binomially distributed**. The most likely value lies close to $n \cdot p$: for Maja $5 \cdot 0.8 = 4$, and indeed $P_5(4) = 0.4096$ is the largest of all the probabilities $P_5(k)$. You will meet more about this when you study statistics.

## Preveri se

? Which example is **not** a sequence of independent trials?
- We toss a coin $10$ times and count the heads.
~ One toss of a coin does not affect the next and $p = \frac{1}{2}$ is the same each time, so this is a sequence of independent trials.
- A drummer plays the same fill $8$ times; each time he succeeds with probability $0.7$.
~ The same probability and independent trials: this is a textbook example of a Bernoulli sequence.
+ From a box with $10$ CDs, $3$ of which are damaged, we take $3$ CDs without replacement.
- We spin a wheel of fortune with $8$ equal fields $5$ times and count how many times it stops on a red field.
~ Each spin is independent, and the probability of a red field stays the same. This is a sequence of independent trials.
> Without replacement the composition of the box changes after each CD taken, so the probability that the next one is damaged also changes.

? (no calculator) The probability that Ana never hits a high note in $5$ trials is $0.03$. What is the probability that she never hits it in $10$ trials?
= 0.0009
~ 0.06 | You doubled the probability. With twice as many trials the power $q^n$ is squared: $q^{10} = (q^5)^2$.
~ 0.015 | The probability is not halved but squared: $0.03^2$.
> $q^5 = 0.03$, so $q^{10} = (q^5)^2 = 0.03^2 = 0.0009$. More trials make complete failure much less likely.

? Rok is calculating the probability of at least $2$ successes in $4$ trials if $p = 0.3$. In which step is the mistake?
| | Rok's working |
|---|---|
| (1) | complementary event: “at most $1$ success” |
| (2) | $P_4(0) = 0.7^4 = 0.2401$ |
| (3) | $P_4(1) = 0.3 \cdot 0.7^3 = 0.1029$ |
| (4) | $1 - 0.2401 - 0.1029 = 0.657$ |
- In step (1).
~ The opposite of the event “at least $2$” is the outcomes $k = 0$ and $k = 1$, so it is indeed “at most $1$”.
- In step (2).
~ No successes is exactly one course, $NNNN$, so $0.7^4$ is correct.
+ In step (3).
- In step (4).
~ The subtraction is done correctly; it is the previous result, used in step (4), that is wrong.
> Exactly one success can be in any of the $4$ trials, so $\binom{4}{1} = 4$ is missing: $P_4(1) = 4 \cdot 0.1029 = 0.4116$ and the correct result is $1 - 0.2401 - 0.4116 = 0.3483$.

? Put in order the steps for calculating the probability of at least one success in $n$ trials.
1. Check that the trials are independent and $p$ is the same each time.
2. Determine $n$, $p$ and $q = 1 - p$.
3. Write down the complementary event “no successes”.
4. Calculate $P_n(0) = q^n$.
5. Subtract the result from $1$.
> First you check whether the formula holds at all, then the data, the complementary event, its probability and finally $1 - q^n$.

? A radio station plays $4$ songs in a row; each one, independently of the others, is in a major key with probability $p = 0.5$. The picture shows the probabilities $P_4(k)$ that exactly $k$ songs are in a major key. Read the values from the picture and calculate the probability that at least $3$ are in a major key.
:::risba stolpci
opis: Bar chart of the probabilities P₄(k) in per cent for p = 0.5. k = 0: 6.25 %; k = 1: 25 %; k = 2: 37.5 %; k = 3: 25 %; k = 4: 6.25 %.
podnapis: Probability of k successes in 4 trials (p = 0.5)
os: probability (%)
korak: 5
stolpec: k = 0 | 6,25
stolpec: k = 1 | 25
stolpec: k = 2 | 37,5
stolpec: k = 3 | 25
stolpec: k = 4 | 6,25
:::
= 0.3125 | 0.005
~ 0.25 | That is only $k = 3$. “At least $3$” also means $k = 4$.
~ 0.6875 | That is $k = 2$, $3$ and $4$, so “at least $2$”.
~ 0.0625 | That is only $k = 4$. You must also add $k = 3$.
> “At least $3$” is the bars $k = 3$ and $k = 4$: $0.25 + 0.0625 = 0.3125$.

<<RACUN
vrednost: 0.8*0.8*0.2 | 0.128
vrednost: 3*0.8^2*0.2 | 0.384
vrednost: 0.2^3+3*0.8*0.2^2+3*0.8^2*0.2+0.8^3 | 1
vrednost: 0.9^3*0.1 | 0.0729
vrednost: 4*0.9^3*0.1 | 0.2916
vrednost: (5/6)^6 | 0.3349
vrednost: 1-(5/6)^6 | 0.6651
vrednost: 6*(1/6)*(5/6)^5 | 0.4019
vrednost: (5/6)^6+6*(1/6)*(5/6)^5 | 0.7368
vrednost: ln(0.05)/ln(0.7) | 8.40
vrednost: 1-0.7^8 | 0.942
vrednost: 1-0.7^9 | 0.960
vrednost: 5*0.8^4*0.2 | 0.4096
vrednost: 5*0.8^4*0.2+0.8^5 | 0.73728
vrednost: 0.03^2 | 0.0009
vrednost: 1-0.7^4-4*0.3*0.7^3 | 0.3483
vrednost: 6*(2/3)^2*(1/3)^2 | 8/27
vrednost: 1-(1/3)^4 | 80/81
vrednost: 4*(2/3)^3*(1/3) | 32/81
vrednost: 4*(2/3)^3*(1/3)+(2/3)^4 | 16/27
vrednost: 0.96^20 | 0.4420
vrednost: factorial(20)/(factorial(2)*factorial(18)) | 190
vrednost: 0.96^18 | 0.4796
vrednost: 190*0.04^2*0.96^18 | 0.1458
vrednost: 20*0.04*0.96^19 | 0.3683
vrednost: 1-0.96^20-20*0.04*0.96^19 | 0.1897
vrednost: 0.96^20+20*0.04*0.96^19 | 0.8103
vrednost: (0.96^20+20*0.04*0.96^19)^5 | 0.3494
vrednost: 0.8103^5 | 0.3493
>>

:::simboli
P_n | probability $P_n(k)$ that an event happens exactly $k$ times in $n$ trials | P_n(k) = \binom{n}{k}p^k q^{n-k} | – |
n | number of trials | | – |
k | number of successes | | – | $0 \le k \le n$
p | probability of success in one trial | | – | the same in every trial
q | probability of failure in one trial | q = 1 - p | – |
P | probability of an event | | – |
P_6 | probability $P_6(k)$ for $k$ correctly guessed out of $6$ extracts | P_6(k) = \binom{6}{k}\left(\frac{1}{6}\right)^k\left(\frac{5}{6}\right)^{6-k} | – |
X | number of successes in $n$ trials | | – | a binomially distributed quantity
:::
