---
izvirnik: 3c6294156050
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Stick ten pins into a map of Slovenia, in ten places you would like to visit on a summer trip. In how many different orders can you visit them? More than three million – many more than Slovenia has inhabitants. If you tried a different order every day, you would need almost $10\,000$ years.

Ten places do not seem like many, so at first sight the result looks impossible. But it is not: the number of possibilities grows not by adding but by multiplying. **Combinatorics** is the study of counting possibilities without having to write them all out. You need it for planning routes, for codes and passwords, for match schedules and, in the very next topic, for probability.

## Razlaga

**1. A tree of possibilities.** From Ljubljana to Maribor you can go by train, bus or car. From Maribor to Graz by train or bus. Draw a **tree diagram**: three branches start from the initial point (transport to Maribor), and two more from the end of each branch (transport to Graz). At the end of the tree there are $3 \cdot 2 = 6$ leaves, and each leaf is one complete journey.

This is the **fundamental counting principle** (the product rule): if you make a choice in several successive steps and the first step has $m$ possibilities and the second $n$ possibilities, there are $m \cdot n$ choices in total. With more steps you keep multiplying.

**2. Permutations.** You want to visit Bled, Bohinj and Kranjska Gora, each place once. You choose the first place in $3$ ways, the second in $2$ (you have already visited one), and for the third $1$ is left. The tree has $3 \cdot 2 \cdot 1 = 6$ leaves:

| day 1 | day 2 | day 3 |
|---|---|---|
| Bled | Bohinj | Kr. Gora |
| Bled | Kr. Gora | Bohinj |
| Bohinj | Bled | Kr. Gora |
| Bohinj | Kr. Gora | Bled |
| Kr. Gora | Bled | Bohinj |
| Kr. Gora | Bohinj | Bled |

Every arrangement of all $n$ different elements in a row is called a **permutation**. Their number is the product of all natural numbers from $n$ downwards; it is called **$n$ factorial** and written $n!$:

$$P_n = n! = n \cdot (n-1) \cdots 2 \cdot 1$$

We also agree that $0! = 1$ (there is only one way to arrange zero elements: in an empty row).

:::premisli
You add Piran to the list of three places. How many orders are there now? Predict before you multiply, and explain why the number does not grow by just a few.
---
$4! = 24$, four times as many as before. You can insert Piran at the start, at the end or in one of the two places in between in each of the $6$ old orders: $6 \cdot 4 = 24$.
:::

**3. Variations.** Often you do not arrange all the elements but choose only some of them. You have $7$ places to choose from but time for only $3$ days, one place each day. On the first day you choose from $7$, on the second from $6$, on the third from $5$: $7 \cdot 6 \cdot 5 = 210$ plans in total. An ordered selection of $k$ different elements out of $n$, where **the order matters**, is a **variation** of class $k$ from $n$ elements (the class tells you how many elements we choose; English books usually call this a permutation of some of the elements):

$$V_n^k = n(n-1)\cdots(n-k+1) = \frac{n!}{(n-k)!}$$

If the elements may repeat (like digits in a code), there are again all $n$ possibilities at every step. These are **variations with repetition**; the label $(p)$ means “with repetition”:

$$^{(p)}V_n^k = n^k$$

**4. Combinations.** Now you do not care about the order: you only decide which $3$ places out of $7$ you will visit. In the table above all $6$ rows are one single selection, {Bled, Bohinj, Kr. Gora}. In this way every selection of three places appears $3! = 6$ times among the $210$ variations. So there are $\frac{210}{6} = 35$ selections.

An unordered selection of $k$ different elements out of $n$ is a **combination** of class $k$ from $n$ elements. The number of combinations is the **binomial coefficient** $\binom{n}{k}$ (read “$n$ choose $k$”):

$$C_n^k = \binom{n}{k} = \frac{n!}{k!\,(n-k)!}$$

:::premisli
Which is greater: $\binom{7}{3}$ or $\binom{7}{4}$? Answer without calculating.
---
They are equal, both are $35$. When you choose the $3$ places you will visit, you have at the same time chosen the $4$ places you will not. Exactly one selection of four corresponds to every selection of three.
:::

**5. How to choose the right formula.** Before calculating, answer three questions: do you use all the elements, does the order matter, and do the elements repeat.

- all elements, order matters, no repetition: $P_n = n!$
- not all, order matters, no repetition: $V_n^k$
- not all, order matters, with repetition: $n^k$
- not all, order does not matter, no repetition: $\binom{n}{k}$

In the simulation below (“Permutations, variations and combinations”) choose the “Choosing” mode, set $n = 5$ and $k = 3$, then switch “the order matters” on and off. Notice that the number falls from $60$ to $10$, exactly by a factor of $3! = 6$.

**6. The sum rule.** So far you have chosen one thing *and* then another. But sometimes you choose only one *or* the other: for the weekend you go to the mountains (choosing from $4$ places) or to the seaside (choosing from $3$ places). There are $4 + 3 = 7$ trips, not $4 \cdot 3$. This is the **sum rule**: if the possibilities split into cases that do not overlap (no outcome is in two cases at once), and the first case has $m$ possibilities and the second $n$, there are $m + n$ possibilities in total. The two rules are often combined: the number of passwords made of $2$ or $3$ letters (out of $26$, with repetition) is $26^2 + 26^3 = 676 + 17\,576 = 18\,252$.

**7. Permutations with repetition.** How many different words do you get by rearranging the letters of the word ANA? If the letters A were different (A₁ and A₂), there would be $3! = 6$ arrangements. But A₁NA₂ and A₂NA₁ are the same word, so we have counted each word $2! = 2$ times. There are $\frac{3!}{2!} = 3$ words: ANA, AAN, NAA. If among $n$ elements there are $k_1$ equal ones of the first kind, $k_2$ equal ones of the second kind … and $k_r$ equal ones of the last kind ($k_1 + k_2 + \dots + k_r = n$), the number of different arrangements is

$$P_n^{k_1, k_2, \ldots, k_r} = \frac{n!}{k_1!\,k_2! \cdots k_r!}$$

## Rešeni primeri

### Example 1 (easier): five places in one trip

On a trip around Slovenia you visit Bled, Bohinj, Kranjska Gora, Piran and Postojna, each place once. In how many ways can you decide the order?

**Podatki:** $n = 5$ different places, all are visited, each once
**Iščemo:** the number of orders $P_5$

:::formula
$P_n = n!$
:::

**Rešitev:**

1. We are arranging all the places and the order matters, so these are permutations.
2. $P_5 = 5 \cdot 4 \cdot 3 \cdot 2 \cdot 1 = 120$.
3. Answer: you can decide the order in $120$ ways.

### Example 2: three capitals in three days

You are travelling around Europe by train. You have $9$ capitals marked on the map. On each of the first three days you will be in a different capital, and you do not visit any twice. How many different plans are there for these three days?

**Podatki:** $n = 9$ capitals, $k = 3$ days, one capital each day, no repetition
**Iščemo:** the number of plans $V_9^3$

:::formula
$V_n^k = \frac{n!}{(n-k)!}$
:::

**Rešitev:**

1. We choose only $3$ out of $9$, the order matters (Vienna on the first day and Prague on the second is not the same as the other way round), and there is no repetition: variations without repetition.
2. $V_9^3 = 9 \cdot 8 \cdot 7 = 504$.
3. Answer: there are $504$ different plans.

### Example 3 (harder): a travel agency package

An agency is putting together a trip: it chooses $3$ out of $6$ coastal places and $2$ out of $4$ mountain places. (a) How many different selections of places are possible? (b) How many different trips are there if the order of visiting all five chosen places also matters?

**Podatki:** $6$ coastal places, choose $3$; $4$ mountain places, choose $2$; $5$ places on the trip in total
**Iščemo:** (a) the number of selections, (b) the number of trips with order

:::formula
$\binom{6}{3} \cdot \binom{4}{2}$, then we multiply by $P_5 = 5!$
:::

**Rešitev:**

1. We choose the coastal places without order: $\binom{6}{3} = \frac{6 \cdot 5 \cdot 4}{3 \cdot 2 \cdot 1} = 20$.
2. The mountain places likewise: $\binom{4}{2} = \frac{4 \cdot 3}{2 \cdot 1} = 6$.
3. The selection is made in two steps, so by the counting principle we multiply: $20 \cdot 6 = 120$ selections.
4. Every five chosen places can be arranged in $5! = 120$ ways.
5. Two successive steps again: $120 \cdot 120 = 14\,400$ trips.
6. Answer: (a) $120$ selections of places, (b) $14\,400$ different trips.

### Example 4: your turn

On an airline's map every city is connected to every other by exactly one direct route. There are $45$ routes. How many cities are on the map?

**Podatki:** every pair of cities is connected by one route, the number of routes is $45$
**Iščemo:** the number of cities $n$

:::formula
The number of routes is the number of pairs of cities: $\binom{n}{2} = \frac{n(n-1)}{2}$
:::

**Rešitev:**

1. A route is determined by a pair of cities; the route Ljubljana–Paris is the same as Paris–Ljubljana, so the order does not matter: combinations.
2. We write the equation $\frac{n(n-1)}{2} = 45$ and multiply it by $2$: $n(n-1) = 90$.
3. Find the natural number $n$ that solves the equation, and check the result.

:::premisli
What is $n$?
---
$n = 10$, because $10 \cdot 9 = 90$. Check: $\binom{10}{2} = \frac{10 \cdot 9}{2} = 45$. The quadratic equation $n^2 - n - 90 = 0$ also has the solution $n = -9$, which does not make sense.
:::

### Example 5: words from the letters of the word POPOTNIK

How many different words (including ones without meaning) can you make from all eight letters of the word POPOTNIK (Slovenian for *traveller*)?

**Podatki:** $n = 8$ letters; P appears $2$ times, O $2$ times, and T, N, I and K once each
**Iščemo:** the number of different arrangements of the letters

:::formula
$P_n^{k_1, k_2, \ldots, k_r} = \frac{n!}{k_1!\,k_2! \cdots k_r!}$
:::

**Rešitev:**

1. We are arranging all the letters, the order matters, and some letters are the same: permutations with repetition.
2. If all the letters were different, there would be $8! = 40\,320$ arrangements.
3. Swapping the two Ps or the two Os does not give a new word, so we divide by $2! \cdot 2! = 4$ (a letter that appears once gives $1! = 1$).
4. $\frac{8!}{2! \cdot 2!} = \frac{40\,320}{4} = 10\,080$.
5. Answer: you can make $10\,080$ different words.

## Pogoste napake

- **Order “by feel”.** “I am choosing 3 places out of 7, so $7 \cdot 6 \cdot 5$.” This calculation counts Bled–Bohinj–Piran and Piran–Bohinj–Bled as two selections. Ask yourself: do I get something different if I swap two of the chosen elements? If not, divide by $k!$, that is, use $\binom{n}{k}$.
- **Adding instead of multiplying.** In Example 3 someone might write $20 + 6 = 26$. You add only when you choose one possibility or the other; when you choose one and then the other, you multiply.
- **Repetition that is not there (or is).** A suitcase lock with four dials has $10^4$ codes, because the digits may repeat ($0007$ is an allowed code). When visiting places, however, you do not choose a place you have already visited again, so there is one possibility fewer each time.
- **$0! = 0$.** Then $\binom{5}{5} = \frac{5!}{5! \cdot 0!}$ would be division by zero. We have $0! = 1$, so $\binom{5}{5} = 1$: there is only one way to choose all five.
- **The forgotten $(n-k)!$ in the binomial coefficient.** $\binom{7}{3} \ne \frac{7!}{3!} = 840$. Correct: $\frac{7!}{3! \cdot 4!} = 35$. In practice there is a shorter way: $k$ decreasing factors starting from $n$ on top, $k!$ at the bottom.

## Povzetek

- **Counting principle:** for successive choices with $m$ and $n$ possibilities there are $m \cdot n$ choices in total.
- **Sum rule:** you choose one *or* the other from cases that do not overlap ($m$ and $n$ possibilities); there are $m + n$ possibilities in total.
- Before calculating ask: all or only some? Does the order matter? Is repetition allowed?

**Types of selection:**

- **Permutations:** all the elements, the order matters.
- **Variations:** $k$ out of $n$, the order matters.
- **Combinations:** $k$ out of $n$, the order does not matter.

$$P_n = n!, \quad 0! = 1$$

$$V_n^k = \frac{n!}{(n-k)!}$$

- There are $n^k$ variations with repetition.

$$C_n^k = \binom{n}{k} = \frac{n!}{k!\,(n-k)!}$$

$$\binom{n}{k} = \frac{V_n^k}{k!}$$

$$\binom{n}{k} = \binom{n}{n-k}$$

**Permutations with repetition** ($n$ elements, $k_1, \ldots, k_r$ equal ones of each kind):

$$P_n^{k_1, \ldots, k_r} = \frac{n!}{k_1! \cdots k_r!}$$

## Ponovitev

**Formule**
- Successive choices $m \cdot n$, separate cases $m + n$ (learn by heart)
- $P_n = n!$, $0! = 1$ (learn by heart)
- $V_n^k = \frac{n!}{(n-k)!}$, with repetition $n^k$ (learn by heart)
- $C_n^k = \binom{n}{k} = \frac{n!}{k!\,(n-k)!}$ (learn by heart)
- $P_n^{k_1, \ldots, k_r} = \frac{n!}{k_1! \cdots k_r!}$ (learn by heart)

**Postopek**
1. Ask yourself: all the elements or only some?
2. Does the order matter? Is repetition allowed?
3. Choose permutations, variations or combinations.
4. Multiply successive choices (and), add separate cases (or).

**Pazi na**
- If swapping two chosen elements gives nothing new, use $\binom{n}{k}$.
- With repetition (the code $0007$) there are $n^k$ possibilities, without it one fewer each time.
- $0! = 1$; in $\binom{n}{k}$ do not forget $(n-k)!$ in the denominator.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

How many four-digit natural numbers can be written with the digits $0$, $1$, $2$, $3$, $4$ and $5$ if no digit is repeated in the number?

**Rešitev:**

1. $0$ must not be in the first place, so we choose the first digit in $5$ ways.
2. For the second place $5$ digits remain (now including $0$), for the third $4$ and for the fourth $3$.
3. By the fundamental counting principle we multiply the possibilities: $5 \cdot 5 \cdot 4 \cdot 3 = 300$.
4. Answer: we can write $300$ four-digit numbers.

**Točkovanje:** 1 mark for finding that the first place has only $5$ possibilities (without zero), 1 mark for the $5 \cdot 4 \cdot 3$ possibilities in the other places and multiplying by the counting principle, 1 mark for the correct result $300$.

### Question 2: shorter structured question, 8 marks, Paper 1 (no calculator)

There are $14$ students in a class: $8$ boys and $6$ girls.

a) In how many ways can they choose a three-member delegation for the school parliament? (2 marks)
b) How many three-member delegations have exactly two girls? (2 marks)
c) How many three-member delegations have at least one girl? (2 marks)
d) In how many ways can they choose a class president, a vice-president and a treasurer from all the students, if each student holds at most one position and the president must be a girl? (2 marks)

**Rešitev:**

1. a) The order does not matter in a delegation, so these are combinations: $\binom{14}{3} = \frac{14 \cdot 13 \cdot 12}{3 \cdot 2 \cdot 1} = 364$.
2. b) We choose two girls out of $6$ in $\binom{6}{2} = 15$ ways, and one boy out of $8$ in $8$ ways. By the counting principle there are $15 \cdot 8 = 120$ delegations.
3. c) The number of delegations without girls (only boys) is $\binom{8}{3} = \frac{8 \cdot 7 \cdot 6}{3 \cdot 2 \cdot 1} = 56$, so the number of delegations with at least one girl is $364 - 56 = 308$.
4. c) Check with the sum rule (exactly $1$, $2$ or $3$ girls): $6 \cdot \binom{8}{2} + 120 + \binom{6}{3} = 6 \cdot 28 + 120 + 20 = 308$.
5. d) We choose the president from the $6$ girls in $6$ ways. The remaining two positions are different, so the order matters, and there is no repetition: we choose the vice-president and the treasurer from the remaining $13$ students in $V_{13}^2 = 13 \cdot 12 = 156$ ways. By the counting principle there are $6 \cdot 156 = 936$ ways.
6. Answer: a) $364$ delegations, b) $120$ delegations, c) $308$ delegations, d) $936$ ways.

**Točkovanje:** a) 1 mark for recognising combinations ($\binom{14}{3}$), 1 mark for $364$; b) 1 mark for writing $\binom{6}{2} \cdot \binom{8}{1}$ (multiplying the two selections), 1 mark for $120$; c) 1 mark for subtracting the delegations without girls ($\binom{8}{3} = 56$) or for splitting into cases, 1 mark for $308$; d) 1 mark for writing $6 \cdot 13 \cdot 12$ (the president from among the girls, then variations without repetition), 1 mark for $936$.

### Oral question 1

:::premisli
What is a variation of class $k$ from $n$ elements, and how do we calculate the number of variations without repetition and with repetition?
---
A variation of class $k$ from $n$ elements is an ordered selection of $k$ elements out of $n$ elements, where the order matters. If the elements may not repeat (then $k \le n$), the number of variations is $V_n^k = n(n-1)\cdots(n-k+1) = \frac{n!}{(n-k)!}$. If the elements may repeat, all $n$ elements are available for each of the $k$ choices, so the number of variations is $n^k$. Both formulas follow from the fundamental counting principle, since we choose element by element and multiply the possibilities.
:::

### Oral question 2

:::premisli
Derive the formula for the number of combinations of class $k$ from $n$ elements from the number of variations.
---
A combination is an unordered selection of $k$ different elements out of $n$, while a variation is an ordered selection. The elements of each combination can be ordered in $k!$ ways, so each combination gives exactly $k!$ different variations. So $V_n^k = k! \cdot C_n^k$. From this it follows that $C_n^k = \frac{V_n^k}{k!} = \frac{n!}{k!\,(n-k)!} = \binom{n}{k}$.
:::

### Oral question 3

:::premisli
Give an example of using the sum rule and an example of using the fundamental counting principle, and explain the difference between them.
---
We use the sum rule when we choose one possibility or another from cases that do not overlap, and then we add the numbers of possibilities. An example is choosing one book that is a novel or a comic: there are as many possibilities as there are novels and comics together. We use the counting principle when we make the choice in successive steps, and then we multiply the numbers of possibilities. An example is choosing one novel and one comic: the number of possibilities is the product of the number of novels and the number of comics.
:::

## Drugače: Z analogijo

Think of a **photograph** and a **backpack**.

When three friends line up for a photograph in front of Triglav, it matters who stands on the left and who on the right: Ana–Bor–Cene is a different picture from Cene–Bor–Ana. These are permutations and variations. But when you put the same three things into a backpack, it does not matter which one you put in first: in the backpack there is just a “heap”. These are combinations.

You can “photograph” every backpack with $k$ things in $k!$ ways. So there are $k!$ times as many photographs as backpacks: $V_n^k = k! \cdot \binom{n}{k}$.

## Drugače: Iz vsakdanjega življenja

A navigation app looking for the shortest route through several stops cannot try all the orders. For $15$ stops there would be more than a trillion of them ($15! \approx 1.3 \cdot 10^{12}$). So it uses clever shortcuts that quickly find good, though not necessarily the best, solutions.

Airports have three-letter codes, for example LJU for Ljubljana. The letters may repeat and the order matters, so there can be $26^3 = 17\,576$ codes: enough for all the larger airports in the world.

When you and your friends choose which $3$ out of $7$ sights in Rome you will visit in one day, you have $\binom{7}{3} = 35$ possibilities. But when you assign your selection to morning, afternoon and evening, there are $210$.

## Preveri se

? There are $12$ cities on a map of Europe. You choose $4$ and mark them with identical green flags. What is one such selection?
- A permutation of $12$ elements.
~ A permutation arranges all the elements. Here you choose only $4$ out of $12$ and do not arrange them.
- A variation of class $4$ from $12$ elements.
~ A variation takes the order into account. The flags are identical, so swapping two cities does not give a new selection.
+ A combination of class $4$ from $12$ elements.
> We choose $4$ out of $12$ without order and without repetition: this is a combination. There are $\binom{12}{4}$ selections in total.

? Which inequality between $P_4$, $\binom{7}{3}$, $V_7^3$ and $7^3$ is correct?
+ $P_4 < \binom{7}{3} < V_7^3 < 7^3$
- $\binom{7}{3} < P_4 < V_7^3 < 7^3$
~ There are fewer combinations than variations, but not fewer than $P_4$: $\binom{7}{3} = 35$, $P_4 = 4! = 24$.
- $P_4 < V_7^3 < \binom{7}{3} < 7^3$
~ There are never more combinations than variations: every selection gives $k!$ orders, so $V_7^3 = 6 \cdot \binom{7}{3}$.
> $P_4 = 24$, $\binom{7}{3} = 35$, $V_7^3 = 210$, $7^3 = 343$. With repetition there are the most possibilities, because the choice never gets smaller.

? A friend has a plan for visiting $6$ places and says: “If I add a seventh place, there will be hardly any more orders.” How many are there really?
- $1$ more.
~ You do not get the new place just as one new possibility; you can insert it anywhere in every old order.
- Twice as many.
~ The new place has $7$ possible positions in every old order, not $2$.
+ Seven times as many.
- $7$ more.
~ The factor $7$ multiplies, it does not add: each of the $720$ old orders gives $7$ new ones.
> $6! = 720$, $7! = 7 \cdot 6! = 5040$. You can insert the new place in $7$ positions in each of the old orders.

? A suitcase lock has $4$ dials, each with the digits from $0$ to $9$. How many different codes can you set?
= 10000 | 0
~ 5040 | That is $10 \cdot 9 \cdot 8 \cdot 7$, as if the digits were not allowed to repeat. But the code $1111$ is perfectly allowed.
~ 210 | That is $\binom{10}{4}$, as if the order did not matter. The code $1234$ is not the same as $4321$.
~ 40 | That is $4 \cdot 10$, adding the possibilities of the dials. The dials are successive choices, so you multiply the possibilities.
> Each dial has $10$ possibilities, the order matters and repetition is allowed: $10^4 = 10\,000$ codes.

? From a group of $10$ hikers three are chosen: the first carries the map, the second the compass, the third the GPS device. In how many ways can the tasks be shared out?
- $120$
~ That is $\binom{10}{3}$. The tasks are different, so it matters who carries what: the order counts.
+ $720$
- $1000$
~ That is $10^3$, as if the same hiker could carry all three things. Here they are three different people.
- $30$
~ That is $10 \cdot 3$. For each task you choose from the remaining hikers and multiply the possibilities.
> We choose $3$ out of $10$, the order matters, no repetition: $V_{10}^3 = 10 \cdot 9 \cdot 8 = 720$.

? (no calculator) How many different words (including ones without meaning) do you get by rearranging all the letters of the word MAMA?
= 6 | 0
~ 24 | That is $4!$, as if all the letters were different. Swapping the two Ms or the two As does not give a new word.
~ 12 | You divided only by $2!$ for one letter. Two letters repeat, M and A, so you divide by $2! \cdot 2!$.
> Permutations with repetition: $\frac{4!}{2! \cdot 2!} = \frac{24}{4} = 6$ (AAMM, AMAM, AMMA, MAAM, MAMA, MMAA).

? A cake shop offers $5$ kinds of ice cream and $3$ kinds of cake. You treat yourself to one dessert: a scoop of ice cream or a slice of cake. How many possibilities do you have?
- $15$
~ That would be so if you took ice cream and cake (the counting principle). Here you choose only one or the other.
+ $8$
- $2$
~ That is the number of cases (ice cream or cake), not the number of possibilities in them.
> The sum rule: the cases do not overlap, so we add the possibilities: $5 + 3 = 8$.

:::simboli
n | number of all the elements | | | in the examples, the number of places
k | number of chosen elements (class) | | | $k \le n$
P_n | number of permutations of $n$ elements | P_n = n! | | $n! = n \cdot (n-1) \cdots 1$, $0! = 1$
V_n | number of variations $V_n^k$ ($k$ out of $n$, order matters) | V_n^k = \frac{n!}{(n-k)!} | | the class $k$ is written at the top
p | label “with repetition” in $^{(p)}V_n^k$ | ^{(p)}V_n^k = n^k | | the elements may repeat
C_n | number of combinations $C_n^k$ ($k$ out of $n$, order does not matter) | C_n^k = \binom{n}{k} = \frac{n!}{k!\,(n-k)!} | | $\binom{n}{k}$ is read “$n$ choose $k$”
P_5 | number of orders of five places | P_5 = 5! | |
m | number of possibilities of the first step or case | | |
k_1, k_2, k_r | number of equal elements of each kind | | | $k_1 + k_2 + \dots + k_r = n$
:::

<<RACUN
vrednost: 4+3 | 7
vrednost: 26^2+26^3 | 18252
vrednost: factorial(3)/factorial(2) | 3
vrednost: factorial(8) | 40320
vrednost: factorial(8)/(factorial(2)*factorial(2)) | 10080
vrednost: factorial(6)/factorial(3)^2*factorial(4)/factorial(2)^2 | 120
resi: n*(n-1)/2=45 | n | -9, 10
vrednost: 5*5*4*3 | 300
vrednost: factorial(14)/(factorial(3)*factorial(11)) | 364
vrednost: factorial(6)/(factorial(2)*factorial(4))*8 | 120
vrednost: factorial(8)/(factorial(3)*factorial(5)) | 56
vrednost: 364-56 | 308
vrednost: 6*28+120+20 | 308
vrednost: 6*13*12 | 936
vrednost: factorial(4)/(factorial(2)*factorial(2)) | 6
vrednost: 5+3 | 8
>>
