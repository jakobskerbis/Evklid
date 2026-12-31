---
izvirnik: 57256dec5863
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Before you read the explanation, try to guess. A rare genetic disease affects one in a thousand people. A screening test detects the disease in $99\,\%$ of those who have it, but gives a false positive result in $5\,\%$ of healthy people. A randomly chosen person tests positive. What is the probability that they really have the disease?

Most people say “about $95\,\%$” or “$99\,\%$”. The correct answer is **about $2\,\%$**. Among $100\,000$ people tested, about $100$ have the disease, and the test detects $99$ of them. There are $99\,900$ healthy people, and the test wrongly flags $5\,\%$ of them, which is almost $5000$. So of all those who test positive, only $99$ out of about $5100$ have the disease.

Intuition mixed up two different probabilities: the probability of a positive result for someone with the disease ($99\,\%$) and the probability of the disease given a positive result ($2\,\%$). How to calculate them and tell them apart is the subject of conditional probability and Bayes' formula. To get there, we first need to count outcomes (combinatorics) and the classical definition of probability. You use the same tools in genetic crosses, laboratory sampling, contamination assessment, the reliability of safety systems and the interpretation of diagnostic tests.

## Razlaga

### The old tool: probability as a proportion of equally likely outcomes

You know the classical definition from secondary school.

**Definition.** Let the **sample space** $\Omega$ be a finite set of equally likely outcomes. An **event** is a subset $A \subseteq \Omega$. The probability of the event is

$$P(A) = \frac{|A|}{|\Omega|},$$

the number of favourable outcomes divided by the number of all outcomes.

More generally, probability is described by **Kolmogorov's axioms**: $P(A) \geq 0$, $P(\Omega) = 1$ and, for mutually exclusive events ($A \cap B = \emptyset$), $P(A \cup B) = P(A) + P(B)$ (more precisely: the probability of the union of countably many pairwise mutually exclusive events is the sum of their probabilities). The classical definition satisfies them. Two rules that we use all the time follow from the axioms:

- the **complementary event**: $P(A^c) = 1 - P(A)$, because $A$ and $A^c$ are mutually exclusive and together make up $\Omega$;
- the **union of arbitrary events**:

$$P(A \cup B) = P(A) + P(B) - P(A \cap B).$$

**Proof.** $A \cup B$ splits into the disjoint parts $A$ and $B \setminus A$, and $B$ into the disjoint parts $A \cap B$ and $B \setminus A$. So $P(A \cup B) = P(A) + P(B \setminus A)$ and $P(B \setminus A) = P(B) - P(A \cap B)$. $\square$

In classical probability all the work lies in counting $|A|$ and $|\Omega|$. That is what combinatorics is for.

### Combinatorics: counting without listing

**Fundamental counting principle (product rule).** If we make a choice in $k$ successive steps and there are $n_i$ options in step $i$ (regardless of the previous choices), the total number of choices is $n_1 \cdot n_2 \cdots n_k$.

Four basic formulas follow from it. From a set of $n$ elements we choose $k$ elements:

| | order matters | order does not matter |
|---|---|---|
| without repetition | $\dfrac{n!}{(n-k)!}$ | $\dbinom{n}{k}$ |
| with repetition | $n^k$ | $\dbinom{n+k-1}{k}$ |

For $k = n$ without repetition we obtain the **permutations**, $n!$. If among $n$ elements $k_1$ are identical of one kind, $k_2$ of another, and so on, there are $n!/(k_1!\,k_2!\cdots)$ arrangements.

**Derivation of combinations.** There are $n!/(n-k)!$ ordered choices of $k$ different elements (product rule: $n$, then $n-1$, …, then $n-k+1$ options). Each unordered choice arises from $k!$ ordered ones (all the permutations of the same elements). So the number of unordered choices is

$$\binom{n}{k} = \frac{n!}{k!\,(n-k)!}.$$

An example from biology: a DNA sequence of length $6$ made of four nucleotides is an ordered choice with repetition, $4^6 = 4096$ possibilities; choosing $5$ mice out of $12$ for an experiment is an unordered choice without repetition, $\binom{12}{5} = 792$ possibilities.

### The new tool: conditional probability

In classical probability we count the favourable outcomes among **all** outcomes. But what if we already know that event $B$ has happened? Then only the outcomes in $B$ are still possible: the sample space shrinks. This is the only difference between the old formula and the new one:

| | classical | conditional |
|---|---|---|
| what is possible | everything in $\Omega$ | only the outcomes in $B$ |
| favourable | $A$ | $A \cap B$ |
| formula | $\dfrac{\lvert A\rvert}{\lvert\Omega\rvert}$ | $\dfrac{\lvert A \cap B\rvert}{\lvert B\rvert}$ |

**Definition.** For an event $B$ with $P(B) > 0$, the **conditional probability** of the event $A$ given $B$ is

$$P(A \mid B) = \frac{P(A \cap B)}{P(B)}.$$

For equally likely outcomes this is exactly the $|A \cap B|/|B|$ from the table. The **multiplication rule** $P(A \cap B) = P(B)\,P(A \mid B)$ follows from the definition.

Careful: $P(A \mid B)$ and $P(B \mid A)$ are different numbers. In the introduction $P(\text{positive} \mid \text{ill}) = 0.99$, but $P(\text{ill} \mid \text{positive})$ is only about $0.02$. They are linked by Bayes' formula.

**Theorem (law of total probability).** Let the events $H_1, \dots, H_n$ form a **partition** (a complete system of events): they are pairwise mutually exclusive, their union is $\Omega$, and $P(H_i) > 0$. Then for every event $A$

$$P(A) = \sum_{i=1}^{n} P(H_i)\,P(A \mid H_i).$$

**Proof.** $A = (A \cap H_1) \cup \dots \cup (A \cap H_n)$, the parts are pairwise mutually exclusive, so $P(A) = \sum P(A \cap H_i)$; by the multiplication rule we write each term as $P(H_i)\,P(A \mid H_i)$. $\square$

**Theorem (Bayes' formula).** Under the same assumptions and with $P(A) > 0$

$$P(H_k \mid A) = \frac{P(H_k)\,P(A \mid H_k)}{\sum_{i=1}^{n} P(H_i)\,P(A \mid H_i)}.$$

**Proof.** By definition $P(H_k \mid A) = P(H_k \cap A)/P(A)$; by the multiplication rule the numerator is $P(H_k)\,P(A \mid H_k)$, and the denominator is given by the law of total probability. $\square$

$P(H_k)$ is called the **prior** probability (before the experiment), and $P(H_k \mid A)$ the **posterior** probability (after the experiment). Bayes' formula tells us how the piece of evidence $A$ changes our belief.

:::premisli
For a die, $A$ is the event “a six is thrown” and $B$ is “an even number is thrown”. What are $P(A)$ and $P(A \mid B)$? What is $P(B \mid A)$? Why are the conditional probabilities so different?
---
$P(A) = 1/6$. Given $B$, only the outcomes $2, 4, 6$ are possible, so $P(A \mid B) = 1/3$. $P(B \mid A) = 1$: if a six is thrown, the number is certainly even. The condition changes the sample space: for $P(A \mid B)$ it is $\{2, 4, 6\}$, for $P(B \mid A)$ only $\{6\}$.
:::

### Independence

**Definition.** The events $A$ and $B$ are **independent** if

$$P(A \cap B) = P(A)\,P(B).$$

For $P(B) > 0$ this is equivalent to $P(A \mid B) = P(A)$: the information that $B$ has happened does not change the probability of $A$. The events $A_1, \dots, A_n$ are **independent** if the product rule holds for **every** subset of them (not just for pairs).

Do not confuse independence with mutual exclusivity:

- **Mutually exclusive:** $A \cap B = \emptyset$. When we know that $B$ has happened, $A$ has certainly not happened. The probability of the union is $P(A) + P(B)$.
- **Independent:** $P(A \cap B) = P(A)\,P(B)$. When we know about $B$, the probability of $A$ does not change. The probability of the union is $P(A) + P(B) - P(A)P(B)$.

Mutually exclusive events with positive probabilities are never independent: $P(A \cap B) = 0$, but $P(A)P(B) > 0$.

In practice, independence is an **assumption of the model** (successive throws, independent samples, systems with separate power supplies) that we have to justify. Wrongly assumed independence is a frequent cause of underestimated risks: two safety systems with a common cause of failure (the same fire, the same software error) are not independent.

:::premisli
A laboratory has two independent smoke detectors, each of which works with probability $0.95$. What is the probability that neither sounds in a fire? Why do we calculate by multiplying, and what happens to the result if both are powered by the same line, which fails with probability $0.01$?
---
They are independent, so $P(\text{neither}) = 0.05 \cdot 0.05 = 0.0025$. With a shared line, however, both fail as soon as the line fails: the probability is at least $0.01$ (more precisely $0.01 + 0.99 \cdot 0.0025 \approx 0.0125$), five times as much. A common cause destroys independence.
:::

## Rešeni primeri

### Example 1 (easier)

A DNA sequence of length $6$ is made up of the nucleotides A, C, G and T, with each position independent and all equally likely. (a) How many different sequences are there? (b) What is the probability that a random sequence is exactly the recognition site of the restriction enzyme EcoRI, GAATTC? (c) What is the probability that it contains exactly two Gs?

**Podatki:** length $k = 6$, $n = 4$ nucleotides, positions independent and equally likely; target sequence GAATTC
**Iščemo:** $|\Omega|$, $P(\text{GAATTC})$, $P(\text{exactly two Gs})$

:::formula
$|\Omega| = n^k$; $P(A) = \dfrac{|A|}{|\Omega|}$; choice of positions for G: $\dbinom{6}{2}$, the other positions $3^4$
:::

**Rešitev:**

1. (a) Order matters and repetition is allowed: $|\Omega| = 4^6 = 4096$.
2. (b) Only one outcome is favourable: $P = 1/4096 \approx 2.44 \cdot 10^{-4}$. In a genome with millions of positions, such a site occurs on average once in every $4096$ base pairs.
3. (c) First we choose which two positions are G: $\binom{6}{2} = 15$ ways. The remaining four positions can only be A, C or T: $3^4 = 81$ possibilities.
4. There are $15 \cdot 81 = 1215$ favourable outcomes, so $P = 1215/4096 \approx 0.297$.
5. Answer: there are $4096$ sequences; the probability of GAATTC is $1/4096$; about $29.7\,\%$ of the sequences have exactly two Gs.

### Example 2

A rack holds $20$ test tubes with samples, $4$ of which are contaminated, but we do not know which ones. For a check we randomly choose $5$ test tubes. What is the probability that none of those chosen is contaminated? That at least one is? That exactly one is?

**Podatki:** $N = 20$, $K = 4$ contaminated, we choose $n = 5$ without replacement, all sets of five equally likely
**Iščemo:** $P(0)$, $P(\geq 1)$, $P(1)$

:::formula
$P(\text{exactly } j) = \dfrac{\binom{K}{j}\binom{N-K}{n-j}}{\binom{N}{n}}$; $P(\geq 1) = 1 - P(0)$
:::

**Rešitev:**

1. Total number of choices: order does not matter, without repetition, $\binom{20}{5} = 15\,504$.
2. None contaminated: all $5$ from the $16$ clean ones, $\binom{16}{5} = 4368$; $P(0) = 4368/15\,504 \approx 0.282$.
3. At least one: the complementary event, $P(\geq 1) = 1 - 0.282 = 0.718$. Directly, we would have to add up four cases.
4. Exactly one: one of the $4$ contaminated and four of the $16$ clean ones, $4 \cdot 1820 = 7280$ choices; $P(1) = 7280/15\,504 \approx 0.470$.
5. Answer: with a probability of about $28\,\%$ the check does not detect the contamination at all; it finds at least one contaminated test tube with a probability of about $72\,\%$, and exactly one with about $47\,\%$.

### Example 3 (harder)

A rare genetic disease has a prevalence of $0.1\,\%$. A screening test has a sensitivity of $99\,\%$ (positive in people with the disease) and a specificity of $95\,\%$ (negative in healthy people). (a) What is the probability of a positive result for a random person? (b) What is the probability of the disease given a positive result? (c) People who test positive are tested again with a second test with the same properties, whose errors, for a given state of health, are independent of the first. What is the probability of the disease if both tests are positive? (d) How many people per $100\,000$ tested are positive in the first test?

**Podatki:** $P(D) = 0.001$, $P(+ \mid D) = 0.99$, $P(- \mid D^c) = 0.95$, so $P(+ \mid D^c) = 0.05$; the tests are conditionally independent given the state of health
**Iščemo:** $P(+)$, $P(D \mid +)$, $P(D \mid ++)$, the number of positives per $100\,000$

:::formula
$P(+) = P(D)P(+ \mid D) + P(D^c)P(+ \mid D^c)$; $P(D \mid +) = \dfrac{P(D)P(+ \mid D)}{P(+)}$; conditional independence: $P(++ \mid D) = P(+ \mid D)^2$
:::

**Rešitev:**

1. The partition consists of $D$ (has the disease) and $D^c$ (healthy), $P(D^c) = 0.999$.
2. (a) $P(+) = 0.001 \cdot 0.99 + 0.999 \cdot 0.05 = 0.00099 + 0.04995 = 0.05094$.
3. (b) Bayes: $P(D \mid +) = 0.00099/0.05094 \approx 0.0194$, about $1.9\,\%$.
4. The reason for the small value: there are about $50$ times as many false positives ($0.04995$) as true positives ($0.00099$), because there are a thousand times as many healthy people.
5. (c) For a given state of health the tests are independent: $P(++ \mid D) = 0.99^2 = 0.9801$, $P(++ \mid D^c) = 0.05^2 = 0.0025$.
6. $P(D \mid ++) = \dfrac{0.001 \cdot 0.9801}{0.001 \cdot 0.9801 + 0.999 \cdot 0.0025} \approx \dfrac{0.000980}{0.000980 + 0.002498} \approx 0.282$.
7. We get the same result if we take the posterior probability after the first test ($0.0194$) as the prior for the second: Bayes' formula can be applied sequentially.
8. (d) Positives: $0.05094 \cdot 100\,000 \approx 5094$, of whom only $99$ have the disease.
9. Answer: (a) $P(+) \approx 0.051$; (b) $P(D \mid +) \approx 1.9\,\%$; (c) after two positive tests about $28\,\%$; (d) about $5100$ positives per $100\,000$. That is why a positive screening test is always confirmed by a more accurate method.

### Example 4: your turn

Both parents are heterozygotes $Aa$ for a recessive trait; the allele $A$ is dominant. Their child has the dominant phenotype (it does not express the recessive trait). What is the probability that it is a heterozygote? The alleles are inherited independently and with equal probability.

**Podatki:** parents $Aa \times Aa$; each parent passes on $A$ or $a$ with probability $1/2$, independently; the child has the dominant phenotype
**Iščemo:** $P(E \mid B)$, where $E$ is the event “the child is a heterozygote” and $B$ is “dominant phenotype”

:::formula
$P(E \mid B) = \dfrac{P(E \cap B)}{P(B)}$
:::

**Rešitev:**

1. Sample space (allele from the mother, allele from the father): $\{AA, Aa, aA, aa\}$, all with probability $1/4$.
2. Dominant phenotype: $B = \{AA, Aa, aA\}$, $P(B) = 3/4$.
3. Now you: determine $E \cap B$ and calculate the conditional probability. (We do not call the event $A$, because here $A$ is the name of an allele.)

:::premisli
What is the probability that the child is a heterozygote?
---
A heterozygote is $E = \{Aa, aA\}$, which lies entirely in $B$; $P(E \cap B) = 2/4$. So $P = (2/4)/(3/4) = 2/3$. Without the information about the phenotype it would be $1/2$: the condition excludes the outcome $aa$ and shrinks the sample space.
:::

## Pogoste napake

- **Mixing up $P(A \mid B)$ and $P(B \mid A)$.** “The test is $99\,\%$ accurate, so I have the disease with $99\,\%$ probability.” The sensitivity is $P(+ \mid D)$, but we are interested in $P(D \mid +)$, which depends on the prevalence.
- **Using the sum for mutually exclusive events when the events are not mutually exclusive.** $P(A \cup B) = P(A) + P(B)$ holds only if $P(A \cap B) = 0$, for example for $A \cap B = \emptyset$; otherwise subtract $P(A \cap B)$, or you may get a probability above $1$.
- **Mutually exclusive = independent.** Quite the opposite: mutually exclusive events with positive probabilities are dependent, since one rules out the other.
- **The wrong way of counting.** When choosing test tubes, order does not matter ($\binom{n}{k}$); in a DNA sequence it does, and repetition is allowed ($n^k$). Before counting, answer both questions from the table.
- **“At least one” by direct addition.** It is easier and safer to use $1 - P(\text{none})$.

## Povzetek

- Classical probability: $P(A) = |A|/|\Omega|$ for equally likely outcomes; $P(A^c) = 1 - P(A)$, $P(A \cup B) = P(A) + P(B) - P(A \cap B)$.
- Counting: ordered without repetition $n!/(n-k)!$, with repetition $n^k$; unordered $\binom{n}{k}$; permutations $n!$.
- Conditional probability $P(A \mid B) = P(A \cap B)/P(B)$ shrinks the sample space to $B$.
- Total probability $P(A) = \sum P(H_i)P(A \mid H_i)$; Bayes $P(H_k \mid A) = P(H_k)P(A \mid H_k)/P(A)$.
- Independence: $P(A \cap B) = P(A)P(B)$; not the same as being mutually exclusive.

## Za izpit

You must be able to state:

- the classical definition of probability and Kolmogorov's axioms, and the proof of the formula for $P(A \cup B)$;
- the fundamental counting principle and the derivation of $\binom{n}{k}$;
- the definition of conditional probability and the multiplication rule;
- the law of total probability and Bayes' formula with their conditions and proofs;
- the definition of independence of two or more events, and the difference between independent and mutually exclusive events.

### Exercise 1

A laboratory receives a batch of $20$ test tubes. From experience it knows that $90\,\%$ of batches are “good” (they contain exactly $1$ contaminated test tube) and $10\,\%$ are “bad” (exactly $5$ contaminated). From the batch, $4$ test tubes are chosen at random without replacement, and exactly one of them is found to be contaminated. (a) What is the probability of this outcome for a good batch and for a bad batch? (b) After the inspection, what is the probability that the batch is bad? (c) One more is taken from the remaining $16$ test tubes. What is the probability that it is contaminated?

**Rešitev:**

1. Hypotheses: $H_1$ (good, $P(H_1) = 0.9$) and $H_2$ (bad, $P(H_2) = 0.1$); event $E$: “exactly $1$ of the $4$ chosen is contaminated”. The total number of choices is $\binom{20}{4} = 4845$.
2. (a) Good batch: we choose the contaminated one in $\binom{1}{1} = 1$ way and the other three from the $19$ clean ones in $\binom{19}{3} = 969$ ways; $P(E \mid H_1) = 969/4845 = 0.2$.
3. Bad batch: $\binom{5}{1}\binom{15}{3} = 5 \cdot 455 = 2275$; $P(E \mid H_2) = 2275/4845 \approx 0.470$.
4. (b) Total probability: $P(E) = 0.9 \cdot 0.2 + 0.1 \cdot 0.470 \approx 0.180 + 0.047 = 0.227$.
5. Bayes: $P(H_2 \mid E) = 0.047/0.227 \approx 0.207$. Finding one contaminated test tube raises the probability of a bad batch from $10\,\%$ to about $21\,\%$.
6. (c) We use total probability again, now with the posterior probabilities $P(H_1 \mid E) \approx 0.793$ and $P(H_2 \mid E) \approx 0.207$.
7. If the batch is good, the only contaminated one has already been found: there is none among the remaining $16$, probability $0$. If it is bad, there are another $4$ contaminated ones among the remaining $16$: probability $4/16 = 0.25$.
8. $P(\text{next one contaminated} \mid E) \approx 0.793 \cdot 0 + 0.207 \cdot 0.25 \approx 0.052$.
9. Answer: (a) $0.20$ and $0.47$; (b) about $21\,\%$; (c) about $5.2\,\%$. The key is step 6: after the observation we have to calculate with the updated probabilities of the hypotheses, not with the prior ones.

### Exercise 2

Define conditional probability precisely, and prove the law of total probability and Bayes' formula; state all the conditions. Then prove: (a) if $A$ and $B$ are independent, then so are $A$ and $B^c$; (b) mutually exclusive events with positive probabilities are not independent.

**Rešitev:**

1. Definition: for $P(B) > 0$, $P(A \mid B) = P(A \cap B)/P(B)$.
2. Total probability: $H_1, \dots, H_n$ pairwise mutually exclusive, union $\Omega$, $P(H_i) > 0$. From $A = \bigcup_i (A \cap H_i)$ and additivity: $P(A) = \sum_i P(A \cap H_i) = \sum_i P(H_i)P(A \mid H_i)$.
3. Bayes: with the additional condition $P(A) > 0$ we have $P(H_k \mid A) = P(H_k \cap A)/P(A) = P(H_k)P(A \mid H_k)/\sum_i P(H_i)P(A \mid H_i)$.
4. (a) $A = (A \cap B) \cup (A \cap B^c)$ is a disjoint union, so $P(A \cap B^c) = P(A) - P(A \cap B) = P(A) - P(A)P(B) = P(A)(1 - P(B)) = P(A)P(B^c)$.
5. (b) If $A \cap B = \emptyset$, then $P(A \cap B) = 0$, but $P(A)P(B) > 0$; the product rule does not hold.

### Exercise 3

We toss a fair coin twice. Let $A$ be “the first toss is tails”, $B$ “the second toss is tails” and $E$ “both tosses are the same”. Show that the events are pairwise independent, but that all three together are not independent. What does this mean for reliability models that check only pairs of components?

**Rešitev:**

1. $\Omega = \{TT, TH, HT, HH\}$ ($T$ tails, $H$ heads), all outcomes with probability $1/4$.
2. $A = \{TT, TH\}$, $B = \{TT, HT\}$, $E = \{TT, HH\}$; each has probability $1/2$.
3. Pairs: $A \cap B = \{TT\}$, $A \cap E = \{TT\}$, $B \cap E = \{TT\}$, each with probability $1/4 = \tfrac12 \cdot \tfrac12$. They are pairwise independent.
4. All three: $A \cap B \cap E = \{TT\}$ with probability $1/4$, but the product is $1/8$. Independence of all three does not hold.
5. Reason: if we know $A$ and $B$, $E$ is certain; two of the events together determine the third.
6. Meaning: checking independence in pairs is not enough; for systems with three or more components the product rule has to hold for all subsets, otherwise we misjudge the probability of simultaneous failure.

## Drugače: Na sliki

The screening test from the introduction as a probability tree for $100\,000$ people:

:::risba skica
opis: Probability tree for 100 000 people tested. First branching: 100 with the disease and 99 900 healthy. With the disease: 99 test positive, 1 tests negative. Healthy: 4995 test positive, 94 905 test negative. The two branches with a positive test are highlighted.
območje: 0; 0 .. 12; 8
napis: 6; 7,4 | 100 000 tested | sredina
črta: 6; 7 -> 3; 5,4
črta: 6; 7 -> 9; 5,4
napis: 3; 5 | ill 100 | sredina
napis: 9; 5 | healthy 99 900 | sredina
črta: 3; 4,6 -> 1,6; 2,8 | oranžna debelo
črta: 3; 4,6 -> 4,4; 1,4
črta: 9; 4,6 -> 7,6; 2,8 | oranžna debelo
črta: 9; 4,6 -> 10,2; 1,4
napis: 1,6; 2,4 | test +: 99 | sredina
napis: 4,4; 1 | test −: 1 | sredina
napis: 7,6; 2,4 | test +: 4995 | sredina
napis: 10,2; 1 | test −: 94 905 | sredina
podnapis: The highlighted branches end in “test +”: 99 + 4995 = 5094
:::

On the tree, Bayes' formula is just a proportion: among all the “test +” branches ($99 + 4995 = 5094$), $99$ people have the disease, so $99/5094 \approx 1.9\,\%$. The law of total probability adds up all the branches that end in “test +”.

Picture conditional probability with a Venn diagram: $\Omega$ is a rectangle, $A$ and $B$ are circles. $P(A \mid B)$ is the proportion of the circle $B$ covered by its intersection with $A$. When we know about $B$, everything outside the circle $B$ disappears; the circle $B$ becomes the new “rectangle”.

## Drugače: Uporaba v stroki

**Diagnostics.** The positive predictive value of a test, $P(D \mid +)$, depends on the prevalence. The same test that is much more reliable in a specialist clinic (where often more than $10\,\%$ of patients have the disease; at a prevalence of $10\,\%$, $P(D \mid +) \approx 0.69$) gives mostly false positives in general screening. That is why health systems plan screening programmes in two steps.

**Genetics.** Mendel's rules are classical probability on the space of allele combinations; genetic counsellors use conditional probabilities (as in Example 4) when they calculate the probability that a healthy relative is a carrier. In the search for motifs in a genome, combinatorics tells us how many times we would expect a sequence to occur by chance.

**Safety and reliability.** The probability of failure of components connected in series is $1 - \prod(1 - p_i)$, and of components connected in parallel (redundant) $\prod p_i$, where $p_i$ is the probability of failure of the $i$th component, but only if the failures are independent. Fault tree analyses in the chemical and nuclear industries therefore look specifically for **common cause failures**, which violate this assumption.

## Drugače: Korak za korakom s številkami

A laboratory receives samples from three plants: $50\,\%$ from the first, $30\,\%$ from the second, $20\,\%$ from the third; the proportions contaminated are $1\,\%$, $2\,\%$ and $5\,\%$ respectively. A sample is contaminated. Which plant does it most probably come from?

1. **Hypotheses and prior probabilities:** $P(H_1) = 0.5$; $P(H_2) = 0.3$; $P(H_3) = 0.2$, together $1$.
2. **Conditional probabilities of the evidence:** $P(K \mid H_1) = 0.01$; $P(K \mid H_2) = 0.02$; $P(K \mid H_3) = 0.05$.
3. **Products (branches of the tree):** $0.5 \cdot 0.01 = 0.005$; $0.3 \cdot 0.02 = 0.006$; $0.2 \cdot 0.05 = 0.010$.
4. **Total probability (sum of the branches):** $P(K) = 0.005 + 0.006 + 0.010 = 0.021$.
5. **Bayes (the share of each branch):** $0.005/0.021 \approx 0.238$; $0.006/0.021 \approx 0.286$; $0.010/0.021 \approx 0.476$.
6. **Preizkus:** $0.238 + 0.286 + 0.476 = 1.000$. ✓
7. **Conclusion:** most probably from the third plant, even though it supplies the fewest samples: its high proportion of contamination prevails.

## Preveri se

? Which statement is correct?
- Mutually exclusive events with positive probabilities are independent.
~ Mutually exclusive means that one rules out the other; information about $B$ reduces the probability of $A$ to zero, so they are dependent.
- For every pair of events $P(A \mid B) = P(B \mid A)$.
~ This holds only if $P(A) = P(B)$ or $P(A \cap B) = 0$; otherwise they differ by a factor of $P(A)/P(B)$.
+ If $P(A \mid B) = P(A)$ and $P(B) > 0$, then $A$ and $B$ are independent.
> From $P(A \mid B) = P(A)$ it follows that $P(A \cap B) = P(B)P(A \mid B) = P(A)P(B)$, which is the definition of independence.

? In how many ways can we choose $5$ out of $12$ laboratory mice for an experimental group?
- $95\,040$
~ This is the number of ordered choices $12!/7!$. In a group the order does not matter, so divide by $5! = 120$ as well.
+ $792$
- $248\,832$
~ This is $12^5$, as if the same mouse could be chosen several times and the order mattered.
> $\binom{12}{5} = 12!/(5!\,7!) = 792$.

? Where is the mistake? “$P(A) = 0.6$, $P(B) = 0.5$, $P(A \cap B) = 0.3$. (1) $P(A \cup B) = P(A) + P(B) = 1.1$. (2) Since this is more than $1$, the events are impossible.”
+ In step 1: the intersection was forgotten; correctly $0.6 + 0.5 - 0.3 = 0.8$.
- In step 2: a probability can be greater than $1$.
~ A probability is never greater than $1$; the result $1.1$ is a sign that step 1 is wrong.
- There is no mistake: the data are contradictory.
~ The data are consistent: $P(A \cap B) = 0.3$ is less than both probabilities. In fact $P(A)P(B) = 0.3$, so $A$ and $B$ are independent.
> The sum $P(A) + P(B)$ counts the intersection twice; $P(A \cup B) = 0.8$.

? A test has $P(+ \mid D) = 0.99$ and $P(+ \mid D^c) = 0.05$. Compare $P(D \mid +)$ in a population with a prevalence of $0.1\,\%$ and in a clinic with a prevalence of $20\,\%$.
- They are equal, because the test is the same.
~ The properties of the test are the same, but the posterior probability also depends on the prior, which is the prevalence.
+ In the clinic it is much larger (about $83\,\%$), in the population about $2\,\%$.
- In the population it is larger, because more people are tested there.
~ The number of people tested does not affect the probability; the prevalence is what matters.
> In the clinic: $0.2 \cdot 0.99/(0.2 \cdot 0.99 + 0.8 \cdot 0.05) = 0.198/0.238 \approx 0.83$. At a prevalence of $0.1\,\%$ it is about $0.019$.

? We sow three seeds of a new variety; each germinates with probability $0.8$, independently of the others. What is the probability that at least one germinates?
- $0.8$
~ This is the probability for one seed. With three seeds there are more chances of success.
- $2.4$
~ You added the probabilities as if the events were mutually exclusive, but they are not; a probability cannot be greater than $1$.
+ $0.992$
> $P(\text{none}) = 0.2^3 = 0.008$, so $P(\geq 1) = 1 - 0.008 = 0.992$.

:::simboli
\Omega | sample space | | –
A, B | events | | –
E | event in the problem (heterozygote, “both tosses the same”, “exactly one contaminated”) | | –
P | probability | | – | for equally likely outcomes, the proportion of favourable outcomes
n | number of elements (options) | | – | in Example 2, the number of test tubes chosen
k | number of elements chosen | | –
k_1, k_2 | numbers of identical elements | | –
n_i | number of options in step i | | –
H_i, H_k | hypotheses of the partition | | –
i | index | | –
D | event “the person has the disease” | | –
c | complementary event (superscript, e.g. $D^c$ healthy) | | –
K | number of contaminated test tubes | | – | in “Step by step”, the event “contaminated”
N | total number of test tubes | | –
j | number of contaminated ones among those chosen | | –
:::
