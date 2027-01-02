---
izvirnik: 6abdd8406a79
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Open the weather forecast for the next $7$ days. For each day write down one symbol: sun (S), cloud (C) or rain (R). You get a sequence, for example S S C R R C S. Now ask yourself two questions.

- How many different weekly records of this kind are there at all?
- Does any symbol appear at least three times in your record? Could you avoid that?

You could answer the first question by listing all the records. You would soon give up, because there are more than two thousand of them. To the second you will probably answer “yes”, but you will not know whether that is a coincidence. Four simple principles answer both questions without any listing. All the combinatorics that follows rests on them, from the inclusion–exclusion principle to generating functions.

## Razlaga

Let us start with small cases and look for a pattern.

**One day.** The possible records are S, C, R. That is $3$ possibilities.

**Two days.** For each symbol on the first day, every symbol on the second day is available:

| Day 1 \ Day 2 | S | C | R |
|---|---|---|---|
| S | SS | SC | SR |
| C | CS | CC | CR |
| R | RS | RC | RR |

The table has $3$ rows and $3$ columns, so $3 \cdot 3 = 9$ records.

**Three days.** We extend each of the $9$ two-day records in $3$ ways: $9 \cdot 3 = 27$.

:::premisli
Predict how many records there are for $4$ days before you list anything. What about the whole week?
---
Each new day multiplies the number of records by $3$: for $4$ days there are $3^4 = 81$, for $7$ days $3^7 = 2187$. The answer to the first question from the introduction is therefore $2187$.
:::

**The product rule.** The pattern is not tied to the weather. If we make a choice in two successive steps, and the first step has $m$ outcomes while the second has $n$ outcomes for *every* outcome of the first, there are $m \cdot n$ choices altogether. In the language of sets: $|A \times B| = |A| \cdot |B|$. With $k$ steps the numbers are multiplied; for sequences of length $k$ from $n$ symbols we get $n^k$.

**The sum rule.** A different situation: today an ornithologist will photograph just one animal, either one of $4$ species of birds at the feeder or one of $3$ species of butterflies in the garden. Here there are not two steps but a choice between two separate groups. There are $4 + 3 = 7$ possibilities. In general: if the sets $A$ and $B$ are **disjoint** (have no common element), then $|A \cup B| = |A| + |B|$. The key word is “or”; for the product it is “and then”.

**Double counting.** A weather service has a table: the rows are stations, the columns are the quantities measured (temperature, wind, humidity …). A cross means that the station measures that quantity. We can count the crosses by rows or by columns. The result must be the same, because we are counting the same crosses:
$$\sum_{\text{stations}} (\text{number of quantities at the station}) = \sum_{\text{quantities}} (\text{number of stations measuring it}).$$
This is **double counting**: we count the same set of pairs in two ways and equate the results. You already know one example from graphs. The sum of the degrees of all vertices counts the pairs (vertex, edge) in which the edge touches the vertex. Every edge has two endpoints, so the sum of the degrees is equal to $2|E|$.

**Repetitions.** Back to the second question from the introduction. Try to put together a week in which none of the three symbols appears more than twice. You can use up at most $3 \cdot 2 = 6$ days, and the seventh day has to repeat one of the symbols for the third time. The search does not work out, and that is no coincidence.

:::premisli
How many days would you have to observe for some symbol to be certain to appear at least four times?
---
$10$ days. In $9$ days each symbol can appear exactly three times ($3 \cdot 3 = 9$), but the tenth day brings a fourth repetition.
:::

**The pigeonhole principle** (also *Dirichlet's principle*: if there are more pigeons than pigeonholes, two of them share a pigeonhole). If we distribute $n$ objects into $k$ boxes and $n > k$, then some box contains at least two objects. More generally: some box contains at least $\left\lceil \frac{n}{k} \right\rceil$ objects. The proof is a single step by contradiction: if every box contained at most $\left\lceil \frac{n}{k} \right\rceil - 1$ objects, there would be at most $k\left(\left\lceil \frac{n}{k} \right\rceil - 1\right)$ of them altogether, which is less than $k \cdot \frac{n}{k} = n$. The principle says *that* such a box exists, but not *which* one it is.

## Rešeni primeri

### Example 1 (easier): routes to the summit

There are $3$ paths to a mountain hut from the western valley and $2$ paths from the eastern valley. From the hut there are $4$ paths to the summit. In how many ways can a hiker get from one of the valleys via the hut to the summit?

**Podatki:** $3$ paths from the western valley, $2$ paths from the eastern valley, $4$ paths from the hut to the summit
**Iščemo:** the number of all routes from the valley to the summit

:::formula
The sum rule for a choice between disjoint groups, then the product rule for successive steps: $(m_1 + m_2) \cdot n$
:::

**Rešitev:**

1. To the hut: the path is from the western *or* the eastern valley, the groups are disjoint, so there are $3 + 2 = 5$ ways.
2. From the hut to the summit: for each path to the hut there are $4$ continuations.
3. Altogether, by the product rule: $5 \cdot 4 = 20$.
4. Answer: the hiker has $20$ different routes.

### Example 2: a year of weather

A weather service puts each day of a year with $365$ days into one of $4$ categories: clear, partly cloudy, cloudy, precipitation. Prove that some category appears at least $92$ times.

**Podatki:** $n = 365$ days (objects), $k = 4$ categories (boxes)
**Iščemo:** the largest number of days that some category is certain to reach

:::formula
The generalised pigeonhole principle: some box contains at least $\left\lceil \frac{n}{k} \right\rceil$ objects.
:::

**Rešitev:**

1. The days are objects, the categories are boxes.
2. $\frac{365}{4} = 91.25$, so $\left\lceil \frac{365}{4} \right\rceil = 92$.
3. Let us check by contradiction: if every category had at most $91$ days, there would be at most $4 \cdot 91 = 364$ days altogether, but the year has $365$.
4. Answer: at least one category appears at least $92$ times. The principle does not say which one.

### Example 3 (harder): a network of stations

An engineer wants to connect $9$ weather stations by radio links so that each station is directly connected to exactly $3$ others. Is this possible? If not, how many links would the engineer need for $10$ stations with the same condition?

**Podatki:** $9$ stations, each of degree $3$; in the second part $10$ stations, each of degree $3$
**Iščemo:** whether such a graph on $9$ vertices exists; the number of edges $|E|$ for $10$ vertices

:::formula
Double counting of the pairs (station, link): $\sum_v \deg v = 2|E|$
:::

**Rešitev:**

1. The stations are vertices, the links are edges. The sum of the degrees for $9$ stations: $9 \cdot 3 = 27$.
2. This sum must be $2|E|$, so it must be even. The number $27$ is odd, so we would have $|E| = 13.5$, which is impossible.
3. For $10$ stations the sum of the degrees is $10 \cdot 3 = 30$, so $|E| = \frac{30}{2} = 15$.
4. Answer: for $9$ stations such a network does not exist; for $10$ stations it needs $15$ links (such a network exists, for example the Petersen graph).

### Example 4: your turn

A network has $12$ weather stations. Each measures exactly $5$ different quantities, and each quantity is measured by exactly $6$ stations. How many different quantities do the stations measure altogether?

**Podatki:** $12$ stations, $5$ quantities per station, $6$ stations per quantity
**Iščemo:** the number of quantities $q$

:::formula
Double counting of the crosses in the stations × quantities table: the sum by rows is equal to the sum by columns.
:::

**Rešitev:**

1. By rows (stations): $12 \cdot 5 = 60$ crosses.
2. By columns (quantities): each of the $q$ columns has $6$ crosses, altogether $6q$.
3. Equate the two and calculate $q$ yourself.

:::premisli
How many quantities do the stations measure?
---
$6q = 60$, so $q = 10$ quantities.
:::

## Pogoste napake

- **Mixing up “or” and “and then”.** For the routes to the summit someone calculates $3 + 2 + 4 = 9$, because they “add up all the paths”. But there are two successive steps to the summit, so the choices are multiplied. Ask yourself: am I choosing one thing from several groups (sum) or making several successive choices (product)?
- **The sum for overlapping groups.** If there are $10$ species of migratory birds and $8$ species of water birds, there are not necessarily $18$ species altogether: a species that is both is counted twice. The sum rule holds only for disjoint sets; for overlaps you need the inclusion–exclusion principle.
- **Forgetting to divide in double counting.** From “$9$ stations, each with $3$ links” someone concludes that there are $27$ links. In doing so we have counted each link from both ends. The correct result is $|E| = \frac{1}{2}\sum \deg v$.
- **The pigeonhole principle with $n = k$.** “Since there are $12$ months, two out of $12$ people were born in the same month.” Not necessarily: each can have their own month. You get a guarantee only with $13$ people, when there are more objects than boxes.
- **The floor instead of the ceiling.** In the example with the year of weather someone writes $\left\lfloor \frac{365}{4} \right\rfloor = 91$. This is too few, because $4 \cdot 91$ does not yet use up all the days. The correct value is $\left\lceil \frac{n}{k} \right\rceil$.

## Povzetek

- Sum rule: for disjoint $A$, $B$ we have $|A \cup B| = |A| + |B|$ (a choice “or”).
- Product rule: $|A \times B| = |A| \cdot |B|$; the number of sequences of length $k$ from $n$ symbols is $n^k$ (a choice “and then”).
- Double counting: we count the same set of pairs in two ways and equate the results; in a graph $\sum_v \deg v = 2|E|$.
- Pigeonhole principle: with $n$ objects in $k$ boxes, some box has at least $\left\lceil \frac{n}{k} \right\rceil$ objects; for a repetition we need $n > k$.
- The principles tell us how many possibilities there are, or that something exists, without listing all the cases.

## Za izpit

You must be able to state:
- the sum rule with the condition of disjointness: for disjoint finite sets $|A \cup B| = |A| + |B|$, and what goes wrong if the sets overlap;
- the product rule: $|A \times B| = |A| \cdot |B|$, with the condition that the second step has the same number of outcomes for *every* outcome of the first; the consequence that the number of sequences of length $k$ from $n$ symbols is $n^k$;
- double counting: we count the same set of pairs in two ways and equate the results; the derivation of the equality $\sum_v \deg v = 2|E|$ and the conclusion that the sum of the degrees is even;
- the pigeonhole principle and its generalisation: with $n$ objects in $k$ boxes, some box has at least $\left\lceil \frac{n}{k} \right\rceil$ objects, with a proof by contradiction;
- that the pigeonhole principle guarantees that a box exists but does not say which one it is, and that for $n = k$ it does not guarantee a repetition.

### Task 1

Every weather station gets a code of $5$ characters. The code is either of type A: first $2$ letters, then $3$ digits, or of type B: first $3$ letters, then $2$ digits. The letters are from an alphabet with $25$ letters, and there are $10$ digits. (a) How many codes are there altogether? (b) How many codes are there in which no character is repeated? (c) What is the smallest number of stations in the network for which the codes of at least four stations are certain to begin with the same letter and end with the same digit?

**Rešitev:**

1. Type A, by the product rule: $25 \cdot 25 \cdot 10 \cdot 10 \cdot 10 = 625\,000$ codes.
2. Type B: $25 \cdot 25 \cdot 25 \cdot 10 \cdot 10 = 1\,562\,500$ codes.
3. The types are disjoint, because the third character is a digit in type A and a letter in type B. By the sum rule there are $625\,000 + 1\,562\,500 = 2\,187\,500$ codes altogether.
4. Without repetition, a letter cannot repeat a digit, so we choose the letters and the digits separately. For each further character of the same kind there is one possibility fewer, no matter which characters were chosen before. Type A: $25 \cdot 24 \cdot 10 \cdot 9 \cdot 8 = 432\,000$.
5. Type B: $25 \cdot 24 \cdot 23 \cdot 10 \cdot 9 = 1\,242\,000$.
6. Altogether without repetition: $432\,000 + 1\,242\,000 = 1\,674\,000$ codes.
7. For part (c) the stations are objects, and the boxes are pairs (first letter, last digit). In both types the first character is a letter and the last a digit, so there are $25 \cdot 10 = 250$ boxes.
8. If every box contains at most $3$ stations, there are at most $250 \cdot 3 = 750$ stations. Such a distribution really can be made, because there are enough different codes in every box, so $750$ stations are not yet enough.
9. With $751$ stations, some box contains at least $\left\lceil \frac{751}{250} \right\rceil = 4$ stations.
10. Answer: (a) $2\,187\,500$ codes, (b) $1\,674\,000$ codes, (c) at least $751$ stations.

### Task 2

A network has $20$ weather stations connected by $42$ radio links. Each link connects two different stations, and there is at most one link between two stations. Each station has exactly $3$ or exactly $5$ links. (a) How many stations have $3$ links and how many $5$? (b) Justify whether there can be a network with $21$ stations in which every station has $3$ or $5$ links. (c) Prove that in every network with at least two stations that satisfies the conditions from the second sentence, some two stations have the same number of links.

**Rešitev:**

1. Let $a$ be the number of stations with $3$ links and $b$ the number of stations with $5$ links. Then $a + b = 20$.
2. Double counting of the pairs (station, link): the sum of the degrees is $3a + 5b$, and on the other hand $2|E| = 2 \cdot 42 = 84$. So $3a + 5b = 84$.
3. Substitute $a = 20 - b$: $60 + 2b = 84$, so $b = 12$ and $a = 8$.
4. Check: $3 \cdot 8 + 5 \cdot 12 = 84$.
5. Part (b): with $21$ stations the sum of the degrees would be a sum of $21$ odd numbers, so it would be odd. The sum of the degrees is always $2|E|$, so it is even. Such a network does not exist.
6. Part (c): let the network have $m \ge 2$ stations. The degree of every station is one of the numbers $0, 1, \dots, m - 1$, because a station is connected to at most $m - 1$ others.
7. The degrees $0$ and $m - 1$ cannot both occur: a station of degree $m - 1$ is connected to all the others, including the station that is supposed to have no links.
8. So there are at most $m - 1$ different values among the degrees of the stations. The stations are objects, the values of the degrees are boxes; since $m > m - 1$, by the pigeonhole principle two stations have the same degree.
9. Answer: (a) $8$ stations have $3$ links, $12$ stations have $5$; (b) no, because the sum of the degrees would be odd; (c) the statement holds for every such network.

### Task 3

State the generalised pigeonhole principle precisely and prove it. Then justify that the bound in the principle cannot be improved, and derive the smallest number of objects you need for at least one of $k$ boxes to be certain to contain at least $r$ objects.

**Rešitev:**

1. Theorem: if we distribute $n$ objects into $k$ boxes ($n$ and $k$ are natural numbers), then some box contains at least $\left\lceil \frac{n}{k} \right\rceil$ objects.
2. Proof by contradiction: suppose that every box contains at most $\left\lceil \frac{n}{k} \right\rceil - 1$ objects.
3. For the ceiling we have $\left\lceil \frac{n}{k} \right\rceil < \frac{n}{k} + 1$, so $\left\lceil \frac{n}{k} \right\rceil - 1 < \frac{n}{k}$.
4. Then there would be at most $k\left(\left\lceil \frac{n}{k} \right\rceil - 1\right) < k \cdot \frac{n}{k} = n$ objects altogether. This contradicts the fact that there are $n$ objects. The theorem is proved.
5. The bound cannot be improved: we deal the objects in turn into the boxes $1, 2, \dots, k, 1, 2, \dots$ Then the numbers of objects in two boxes differ by at most $1$, so every box has $\left\lfloor \frac{n}{k} \right\rfloor$ or $\left\lceil \frac{n}{k} \right\rceil$ objects. No box has more than $\left\lceil \frac{n}{k} \right\rceil$ of them, so we cannot guarantee a larger number.
6. The smallest $n$ for $r$ objects in some box: with $n = k(r - 1)$ we can put exactly $r - 1$ objects into every box, so this is not yet enough.
7. With $n = k(r - 1) + 1$ we have $\frac{n}{k} = r - 1 + \frac{1}{k}$, so $\left\lceil \frac{n}{k} \right\rceil = r$ and by the theorem some box has at least $r$ objects.
8. Answer: you need at least $k(r - 1) + 1$ objects. For $k = 3$ symbols and $r = 4$ this is $3 \cdot 3 + 1 = 10$ days, as in the explanation.

## Drugače: Korak za korakom s številkami

Take this task: how many passwords for access to a weather station have $2$ or $3$ characters, where each character is one of $10$ digits?

1. Split into disjoint cases by length: passwords with $2$ characters and passwords with $3$ characters. No password is in both groups.
2. Two characters: $10$ possibilities for the first character, $10$ possibilities for the second, by the product rule $10 \cdot 10 = 100$.
3. Three characters: $10 \cdot 10 \cdot 10 = 1000$.
4. Combine the cases by the sum rule: $100 + 1000 = 1100$.
5. A check with the pigeonhole principle: if $1101$ stations get passwords, two of them are certain to have the same password, because $1101 > 1100$.

So three principles took their turn in one task, each at its own step.

## Drugače: Kot zgodba

Maja starts an internship at a weather station. On the first day her supervisor says: “Check whether we have all the possible weekly weather patterns in the archive.” Maja starts writing out SSSSSSS, SSSSSSC … and after fifty lines she realises that there will be $3^7 = 2187$ of them. The product rule saves her a week of work.

On the second day she gets a table of $12$ stations and the question of how many quantities they measure. The table is torn; she can only see that every station has $5$ crosses and every column $6$. Maja counts the crosses by rows ($60$), divides by $6$ and says: $10$ quantities. Double counting.

On the third day the supervisor claims that last year each of the four kinds of weather was about equally frequent, “each up to about $90$ days”. Maja smiles: $4 \cdot 90 = 360 < 365$, so at least one kind had more than $90$ days. Since $4 \cdot 91 = 364$ is also too few, one kind certainly had at least $92$ days. The pigeonhole principle helped her without her opening the archive.

## Drugače: Bolj natančno

- **Product.** The map $A \times B \to \{1, \dots, |A| \cdot |B|\}$, $(a_i, b_j) \mapsto (i - 1)|B| + j$, is a bijection; hence $|A \times B| = |A| \cdot |B|$. For $k$ sets it follows by induction on $k$.
- **Sum.** For disjoint $A$, $B$, $|A \cup B| = |A| + |B|$ follows directly from the definition of the cardinality of a finite set; for $A_1, \dots, A_k$ that are pairwise disjoint, by induction.
- **Double counting.** For a relation $R \subseteq X \times Y$ we have $\sum_{x \in X} |\{y : (x, y) \in R\}| = |R| = \sum_{y \in Y} |\{x : (x, y) \in R\}|$. An example of an identity: choosing a $k$-member committee with a chair from $n$ people gives $k\binom{n}{k} = n\binom{n-1}{k-1}$ (first the committee, then the chair, or first the chair, then the other members).
- **Pigeonhole principle.** If $f\colon N \to K$ is a map of finite sets and $|N| > |K|$, then $f$ is not injective. Generalisation: there is a $y \in K$ with $|f^{-1}(y)| \ge \left\lceil \frac{|N|}{|K|} \right\rceil$, otherwise we would have $|N| = \sum_y |f^{-1}(y)| < |N|$.

## Preveri se

? For two days we record only sun (S) or rain (R). Which list matches all the possible records?
- SS, SR, RR
~ RS is missing. The record “sun, then rain” is not the same as “rain, then sun”, because the two days are different.
+ SS, SR, RS, RR
- S, R
~ These are the possibilities for one day. For two days we combine every symbol of the first day with every symbol of the second.
> By the product rule there are $2 \cdot 2 = 4$ records, which is exactly this list.

? Approximately how many different weather records are there for $30$ days if we record one of $3$ symbols each day?
- Approximately $90$.
~ This is $3 \cdot 30$, as if the numbers were added. The days are successive steps, so the possibilities are multiplied.
- Approximately $27\,000$.
~ This is $30^3$, the base and the exponent are swapped. There are $3$ symbols and $30$ steps.
+ Approximately $2 \cdot 10^{14}$.
> $3^{30} \approx 2.06 \cdot 10^{14}$: each of the $30$ days multiplies the number of possibilities by $3$.

? There are $50\,000$ trees growing in a forest, and none has more than $40\,000$ leaves. Why are at least two trees certain to have the same number of leaves?
- Because there are more than $40\,000$ trees, at least one tree has no leaves.
~ The principle says nothing about which numbers occur; all the trees may well have leaves.
+ Because there are $40\,001$ possible numbers of leaves (from $0$ to $40\,000$) and more trees than that, so some number is repeated.
- Because in nature trees of the same species always grow in the same way.
~ The conclusion is purely combinatorial and needs no assumptions about how trees grow.
> The trees are objects, the possible numbers of leaves are boxes. Since $50\,000 > 40\,001$, the pigeonhole principle guarantees a box with at least two trees.

? What is the smallest number of people you must gather for at least three of them to be certain to have been born in the same season?
- $8$
~ With $8$ people there can be exactly two in each of the $4$ seasons. One more is needed.
+ $9$
- $12$
~ This is $3 \cdot 4$. That many do guarantee a trio, but it is not the smallest number.
> With $8$ people every season can get two; the ninth creates a trio. Indeed: $\left\lceil \frac{9}{4} \right\rceil = 3$.

? In an ecosystem we observe $7$ species. A biologist claims that every species in the food web is directly connected to exactly $5$ others. What can you say?
- The web corresponds to a graph with $35$ edges.
~ You forgot to divide by $2$: every edge has two endpoints and is counted twice in the sum of the degrees.
- The web corresponds to a graph with $17.5$ edges.
~ The number of edges must be a whole number. This result tells us that such a graph does not exist.
+ The claim cannot be true.
> The sum of the degrees is $7 \cdot 5 = 35$, which is odd, but the sum of the degrees is always $2|E|$, so it is even. There is no such graph.

:::simboli
m_1, m_2 | numbers of outcomes in disjoint groups | | | e.g. paths from the western and the eastern valley
n | number of outcomes of the second step | | | in the pigeonhole principle, the number of objects
k | number of boxes | | | in the product rule, the number of steps
v | vertex of a graph
E | set of edges of a graph | | | the number of edges is the cardinality of the set E
:::
