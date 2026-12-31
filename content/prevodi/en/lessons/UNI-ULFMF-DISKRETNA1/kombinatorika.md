---
izvirnik: 946fe5e69b2d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the 18th century a musical dice game attributed to Mozart was in circulation. The waltz has $16$ bars. For each bar you roll two dice and, depending on the sum, choose one of $11$ versions written in advance. In total only $16 \cdot 11 = 176$ bars are written.

These $176$ bars produce approximately $4.6 \cdot 10^{16}$ different waltzes. If each were played in $30$ seconds, we would be playing for about $4 \cdot 10^{10}$ years, which is roughly three times the age of the universe. It sounds impossible, but it is a simple calculation.

Combinatorics is the art of counting without listing. In discrete mathematics you need it everywhere: in probability, in counting paths in graphs, in the analysis of algorithms and in recurrence relations.

## Razlaga

**1. Tree of choices: the product rule.** A drummer chooses a rhythm (slow, medium, fast) and then a sound (drum, cymbal, cowbell, clap). Draw a tree: $3$ branches leave the root, and $4$ more leave each branch. There are $3 \cdot 4 = 12$ leaves. A table with $3$ rows and $4$ columns shows the same: each cell is one combination.

In general: if the first choice has $m$ possibilities and the second, *regardless of the first*, has $n$ possibilities, there are $m \cdot n$ outcomes in total. This is the **product rule**. In the dice-game waltz there are $16$ successive choices with $11$ possibilities each, so $11^{16}$ outcomes.

**2. Places in a row: permutations.** A concert has five pieces. Draw five empty places in the programme:

$$\underline{\ 5\ }\ \underline{\ 4\ }\ \underline{\ 3\ }\ \underline{\ 2\ }\ \underline{\ 1\ }$$

For the first place you have $5$ pieces, for the second only $4$, because one has already been used, and so on. There are $5 \cdot 4 \cdot 3 \cdot 2 \cdot 1 = 120$ orders. An arrangement of all $n$ different objects is a **permutation**, and the number of them is $n! = n(n-1)\cdots 1$, with the convention $0! = 1$.

If we fill only the first $k$ places from $n$ objects, the product stops after $k$ factors: $n(n-1)\cdots(n-k+1) = \frac{n!}{(n-k)!}$. We call this a **variation** (an ordered selection without repetition). When objects may be repeated, every place has all $n$ possibilities and there are $n^k$ outcomes.

**3. A chord: the order does not count.** From the seven notes of a scale (C, D, E, F, G, A, B) we play a three-note chord, three notes at once. If we played the notes one after another, there would be $7 \cdot 6 \cdot 5 = 210$ ordered triples. But the chord C–E–G sounds the same as G–C–E. Arrange all $210$ triples in rows so that each row contains the triples with the same notes: each row has $3! = 6$ triples. There are $\frac{210}{6} = 35$ rows.

An unordered selection of $k$ objects from $n$ is a **combination**, and the number of them is the **binomial coefficient**
$$\binom{n}{k} = \frac{n!}{k!\,(n-k)!}.$$

:::premisli
Are there more three-note chords or four-note chords from seven notes? Predict, then check.
---
The same number, $35$. Choosing the $4$ notes that sound is the same as choosing the $3$ notes that stay silent: $\binom{7}{4} = \binom{7}{3}$. In general $\binom{n}{k} = \binom{n}{n-k}$.
:::

**4. Pascal's triangle and rhythms.** A bar has $4$ beats, and on each there is a hit or a rest. The number of rhythms with exactly $k$ hits is $\binom{4}{k}$: we choose the beats on which the hits fall. Write these numbers for bars with $0, 1, 2, 3, 4$ beats in a triangle:

:::risba skica
opis: Pascal's triangle with five rows. The rows from top to bottom: 1; 1, 1; 1, 2, 1; 1, 3, 3, 1; 1, 4, 6, 4, 1. Each number stands below the midpoint between the two numbers above it and is their sum.
območje: -5; -4,7 .. 5; 0,7
enota: 30
napis: 0; 0 | 1 | sredina
napis: -1; -1 | 1 | sredina
napis: 1; -1 | 1 | sredina
napis: -2; -2 | 1 | sredina
napis: 0; -2 | 2 | sredina
napis: 2; -2 | 1 | sredina
napis: -3; -3 | 1 | sredina
napis: -1; -3 | 3 | sredina
napis: 1; -3 | 3 | sredina
napis: 3; -3 | 1 | sredina
napis: -4; -4 | 1 | sredina
napis: -2; -4 | 4 | sredina
napis: 0; -4 | 6 | sredina
napis: 2; -4 | 4 | sredina
napis: 4; -4 | 1 | sredina
:::

Each number is the sum of the two above it. You can see the reason in the rhythm: rhythms with $k$ hits on $n$ beats have on the last beat either a hit (the remaining $k-1$ hits are on $n-1$ beats) or a rest (all $k$ are on $n-1$ beats). Therefore
$$\binom{n}{k} = \binom{n-1}{k-1} + \binom{n-1}{k}.$$
The sum of a row is $2^n$, since the total number of rhythms on $n$ beats is $2^n$. The same numbers are the coefficients in the **binomial theorem**:
$$(a + b)^n = \sum_{k=0}^{n} \binom{n}{k} a^k b^{n-k}.$$
When expanding, we take $a$ or $b$ from each of the $n$ brackets; we get the term $a^k b^{n-k}$ as many times as there are ways to choose the $k$ brackets that give $a$.

:::premisli
Predict whether $\binom{8}{0} - \binom{8}{1} + \binom{8}{2} - \cdots + \binom{8}{8}$ is positive, negative or $0$. Check your prediction with the binomial theorem for suitably chosen $a$ and $b$.
---
$0$. Take $a = -1$, $b = 1$: the sum is $(-1 + 1)^8 = 0^8 = 0$. So there are as many rhythms with an even number of hits as with an odd number, $128$ of each.
:::

**5. Overlap: inclusion and exclusion.** A music school has $18$ pianists and $12$ guitarists, and $5$ of them play both. In a Venn diagram the circles of pianists and guitarists overlap. If you add $18 + 12$, those in the intersection are counted twice, so you subtract them once: $18 + 12 - 5 = 25$ pupils play at least one instrument. For two sets:
$$|A \cup B| = |A| + |B| - |A \cap B|.$$
For three sets you subtract all three pairwise intersections, but this subtracts the triple intersection once too often, so you add it back:
$$|A \cup B \cup C| = |A| + |B| + |C|$$
$$\qquad - |A \cap B| - |A \cap C| - |B \cap C| + |A \cap B \cap C|.$$

## Rešeni primeri

### Example 1: a phone ringtone

A ringtone melody has $5$ successive notes, chosen from the $7$ notes of a scale. (a) How many melodies are there if notes may be repeated? (b) How many if every note must be different?

**Podatki:** $n = 7$ notes, length $k = 5$; (a) with repetition, (b) without repetition
**Iščemo:** the number of melodies in both cases

:::formula
(a) $n^k$, $\quad$ (b) $\dfrac{n!}{(n-k)!} = n(n-1)\cdots(n-k+1)$
:::

**Rešitev:**

1. The order of the notes matters, because a melody is a sequence.
2. (a) Each of the $5$ places has $7$ possibilities: $7^5 = 16807$.
3. (b) Each following place has one possibility fewer: $7 \cdot 6 \cdot 5 \cdot 4 \cdot 3 = 2520$.
4. Answer: with repetition there are $16\,807$ melodies, without repetition $2520$.

### Example 2: a quartet from a choir

A choir has $8$ sopranos and $6$ altos. For a quartet we choose $2$ sopranos and $2$ altos. In how many ways?

**Podatki:** $8$ sopranos, $6$ altos; we choose $2$ and $2$, the roles within a voice are not specified
**Iščemo:** the number of quartets

:::formula
the product rule and combinations: $\binom{8}{2} \cdot \binom{6}{2}$
:::

**Rešitev:**

1. Within a voice the order does not count, so we use combinations.
2. Sopranos: $\binom{8}{2} = \frac{8 \cdot 7}{2} = 28$.
3. Altos: $\binom{6}{2} = \frac{6 \cdot 5}{2} = 15$.
4. The choices are independent, so we multiply: $28 \cdot 15 = 420$.
5. Answer: the quartet can be put together in $420$ ways.

### Example 3: a melody with the notes C and G

How many melodies of $5$ notes (chosen from the $7$ notes of a scale, repetition allowed) contain the note C at least once *and* the note G at least once?

**Podatki:** $7$ notes, length $5$, with repetition; condition: C and G at least once
**Iščemo:** the number of such melodies

:::formula
complement and inclusion–exclusion: $|\overline{A} \cap \overline{B}| = N - |A| - |B| + |A \cap B|$
:::

**Rešitev:**

1. Direct counting is complicated, so we count the bad melodies. Let $A$ be the set of melodies without C, and $B$ the set of melodies without G. Good melodies are neither in $A$ nor in $B$, so they lie in $\overline{A} \cap \overline{B}$ (the bar denotes the complement). There are $N - |A \cup B|$ of them, and we expand the union using inclusion–exclusion.
2. All melodies: $N = 7^5 = 16807$.
3. Without C, $6$ notes are available: $|A| = 6^5 = 7776$; likewise $|B| = 7776$.
4. Without C and without G, $5$ notes remain: $|A \cap B| = 5^5 = 3125$.
5. Good ones: $16807 - 7776 - 7776 + 3125 = 4380$.
6. Answer: $4380$ melodies contain C and G.

### Example 4: your turn

A bar has $8$ quavers, and on each there is a hit or a rest. How many rhythms have exactly $3$ hits if there must be a hit on the first quaver?

**Podatki:** $8$ quavers, exactly $3$ hits, the first quaver is a hit
**Iščemo:** the number of rhythms

:::formula
$\binom{n}{k}$: choosing $k$ places from $n$ free ones
:::

**Rešitev:**

1. The first hit is already placed, and the remaining $7$ quavers are free.
2. We distribute $2$ more hits among them; the order of the hits does not count.
3. Calculate it yourself, then check:

:::premisli
How many rhythms are there?
---
$\binom{7}{2} = \frac{7 \cdot 6}{2} = 21$. Without the condition there would be $\binom{8}{3} = 56$.
:::

## Pogoste napake

- **A chord as a sequence.** If you calculate $7 \cdot 6 \cdot 5 = 210$ for three-note chords from $7$ notes, you count each chord $3! = 6$ times. Ask yourself: do two arrangements of the same objects give a different outcome? If not, divide by $k!$, or use $\binom{n}{k}$.
- **Adding instead of multiplying.** “$3$ rhythms and $4$ sounds, so $7$ possibilities” is wrong, because we choose *both*. We add when we choose *one or the other* from separate groups; we multiply successive choices.
- **Repetition overlooked.** In a melody with repetition every place has all $7$ notes ($7^5$), whereas without repetition there is one fewer each time. Read whether an object can be chosen again.
- **Intersection counted twice.** $18 + 12 = 30$ musicians is too many, because those who play both are counted twice. With three sets, do not forget to add the triple intersection back.

## Povzetek

- Product rule: successive independent choices with $m$ and $n$ possibilities give $m \cdot n$ outcomes.
- Permutations of $n$ objects: $n!$. Ordered selections of $k$ from $n$ without repetition: $\frac{n!}{(n-k)!}$; with repetition: $n^k$.
- Combinations (the order does not count): $\binom{n}{k} = \frac{n!}{k!(n-k)!}$; we have $\binom{n}{k} = \binom{n}{n-k}$.
- Pascal's triangle: $\binom{n}{k} = \binom{n-1}{k-1} + \binom{n-1}{k}$, the sum of a row is $2^n$; the binomial theorem $(a+b)^n = \sum \binom{n}{k} a^k b^{n-k}$.
- Inclusion and exclusion: $|A \cup B| = |A| + |B| - |A \cap B|$; for three sets also $+|A \cap B \cap C|$.
- It is often easier to count the complement.

## Za izpit

You must be able to state:

- the product rule with its condition (the number of possibilities for the second choice does not depend on the first) and when we add instead of multiplying;
- the definitions of a permutation, a variation and a combination and the formulas $n!$, $\frac{n!}{(n-k)!}$, $n^k$ and $\binom{n}{k} = \frac{n!}{k!\,(n-k)!}$ with their derivation (dividing by $k!$);
- the symmetry $\binom{n}{k} = \binom{n}{n-k}$ and Pascal's identity $\binom{n}{k} = \binom{n-1}{k-1} + \binom{n-1}{k}$ with a combinatorial proof;
- the binomial theorem with its proof and the corollaries $\sum_k \binom{n}{k} = 2^n$ and $\sum_k (-1)^k \binom{n}{k} = 0$ for $n \ge 1$;
- the inclusion–exclusion principle for two, three and $n$ sets, the proof by counting contributions and its use on the complement.

### Task 1

A laboratory labels samples with codes of length $6$ made of the letters A, C, G, T; letters may be repeated. (a) How many codes contain each of the four letters at least once? (b) How many codes have exactly two letters A that are not adjacent? (c) How many codes contain all four letters and have exactly two letters A?

**Rešitev:**

1. (a) We count the complement. Let $A_i$ be the set of codes in which the $i$-th letter is missing, $i = 1, \ldots, 4$. We are looking for $N - |A_1 \cup A_2 \cup A_3 \cup A_4|$, and we expand the union using inclusion–exclusion for four sets.
2. All codes: $N = 4^6 = 4096$.
3. If $j$ chosen letters are missing, there are $(4 - j)^6$ codes, and there are $\binom{4}{j}$ choices of the missing letters. The terms: $\binom{4}{1} \cdot 3^6 = 4 \cdot 729 = 2916$, $\binom{4}{2} \cdot 2^6 = 6 \cdot 64 = 384$, $\binom{4}{3} \cdot 1^6 = 4$, $\binom{4}{4} \cdot 0^6 = 0$.
4. Codes with all four letters: $4096 - 2916 + 384 - 4 = 1560$.
5. (b) First we choose the places for A. There are $\binom{6}{2} = 15$ pairs of places in total and $5$ adjacent pairs, so $15 - 5 = 10$ non-adjacent ones.
6. On the remaining $4$ places there can be any of the letters C, G, T: $3^4 = 81$. By the product rule: $10 \cdot 81 = 810$.
7. (c) We choose the places for A in $\binom{6}{2} = 15$ ways. On the remaining $4$ places C, G and T must each appear at least once. Inclusion–exclusion for three sets: $3^4 - 3 \cdot 2^4 + 3 \cdot 1^4 = 81 - 48 + 3 = 36$.
8. In total: $15 \cdot 36 = 540$.
9. Answer: (a) $1560$ codes, (b) $810$ codes, (c) $540$ codes.

### Task 2

State Pascal's identity and the binomial theorem precisely and prove both. Then derive from the binomial theorem how many subsets a set with $n$ elements has, and justify whether for $n \ge 1$ it has equally many subsets of even and odd cardinality.

**Rešitev:**

1. Pascal's identity: for integers $n \ge 1$ and $1 \le k \le n - 1$ we have $\binom{n}{k} = \binom{n-1}{k-1} + \binom{n-1}{k}$.
2. Combinatorial proof: the left-hand side counts the $k$-element subsets of the set $\{1, \ldots, n\}$. There are $\binom{n-1}{k-1}$ that contain the element $n$ (we choose the remaining $k - 1$ elements from $n - 1$); there are $\binom{n-1}{k}$ that do not contain it. The two groups are disjoint and together give all the subsets, so we add.
3. Proof by calculation: $\frac{(n-1)!}{(k-1)!\,(n-k)!} + \frac{(n-1)!}{k!\,(n-k-1)!} = \frac{(n-1)!\,\big(k + (n - k)\big)}{k!\,(n-k)!} = \frac{n!}{k!\,(n-k)!}$.
4. Binomial theorem: for any numbers $a$, $b$ and an integer $n \ge 0$ we have $(a + b)^n = \sum_{k=0}^{n} \binom{n}{k} a^k b^{n-k}$.
5. Proof: in the product $(a + b)(a + b) \cdots (a + b)$ with $n$ brackets we obtain each term by taking $a$ or $b$ from each bracket. The term $a^k b^{n-k}$ arises exactly when we take $a$ from $k$ brackets; there are $\binom{n}{k}$ choices of these brackets, which is the coefficient of the term.
6. Number of subsets: for $a = b = 1$ we have $\sum_{k=0}^{n} \binom{n}{k} = 2^n$. Since $\binom{n}{k}$ is the number of subsets of cardinality $k$, a set with $n$ elements has $2^n$ subsets.
7. Even and odd: for $a = -1$, $b = 1$ we have $\sum_{k=0}^{n} (-1)^k \binom{n}{k} = 0^n = 0$ for $n \ge 1$. The sum of the coefficients with even $k$ is therefore equal to the sum with odd $k$.
8. Conclusion: for $n \ge 1$ there are as many subsets of even cardinality as of odd cardinality, $2^{n-1}$ of each. For $n = 0$ the statement is not true: the empty set has just one subset, and it has even cardinality.

### Task 3

(a) Find the coefficient of $x^5$ in the expansion of $(2x - 3)^8$. (b) How many natural numbers from $1$ to $2520$ are not divisible by any of the numbers $4$, $6$ and $10$?

**Rešitev:**

1. (a) By the binomial theorem with $a = 2x$, $b = -3$, $n = 8$, the term with $x^5$ is $\binom{8}{5} (2x)^5 (-3)^3$.
2. $\binom{8}{5} = \binom{8}{3} = \frac{8 \cdot 7 \cdot 6}{6} = 56$, $2^5 = 32$, $(-3)^3 = -27$.
3. Coefficient: $56 \cdot 32 \cdot (-27) = -48384$.
4. (b) Let $A$, $B$, $C$ be the sets of numbers from $1$ to $2520$ divisible by $4$, $6$ and $10$ respectively. A number is in an intersection exactly when it is divisible by the lowest common multiple (LCM): $v(4, 6) = 12$, $v(4, 10) = 20$, $v(6, 10) = 30$, $v(4, 6, 10) = 60$. (A common mistake is to divide by the products $24$, $40$, $60$.)
5. All these numbers divide $2520$, so: $|A| = \frac{2520}{4} = 630$, $|B| = \frac{2520}{6} = 420$, $|C| = \frac{2520}{10} = 252$.
6. Intersections: $|A \cap B| = \frac{2520}{12} = 210$, $|A \cap C| = \frac{2520}{20} = 126$, $|B \cap C| = \frac{2520}{30} = 84$, $|A \cap B \cap C| = \frac{2520}{60} = 42$.
7. Union: $630 + 420 + 252 - 210 - 126 - 84 + 42 = 924$.
8. Complement: $2520 - 924 = 1596$.
9. Answer: (a) the coefficient is $-48\,384$; (b) $1596$ numbers are not divisible by any of the numbers $4$, $6$, $10$.

## Drugače: Z analogijo

Imagine a mixing desk with $7$ sliders.

- A **melody** is like pushing the sliders one after another; the record of time counts, so it is an ordered selection.
- A **chord** is like raising three sliders at once and taking a single photo of the desk. In the photo you cannot see which one was raised first, so you count only *which ones*, not *in what order*: $\binom{7}{3}$.
- **Inclusion and exclusion** is like two microphones that both pick up the same voice. In the recording you hear it twice as loud, so you have to subtract it once.

## Drugače: Uporaba v stroki

In cryptography the same formulas are used to estimate the size of a key space. A password of $8$ characters over an alphabet of $62$ characters (upper-case and lower-case letters, digits) is an ordered selection with repetition: $62^8 \approx 2.2 \cdot 10^{14}$ possibilities. In coding theory you count error patterns, where all that matters is *which* bits are wrong: in a block of $23$ bits there are $\binom{23}{3} = 1771$ patterns with three errors. The number of patterns with at most three errors is $1 + 23 + 253 + 1771 = 2048 = 2^{11}$, which is exactly the number of different syndromes of the binary Golay code with $11$ check bits; that is why it corrects all such errors. The key question is always the same: is the outcome a sequence or a set?

## Drugače: Bolj natančno

**The inclusion–exclusion formula for $n$ sets:**
$$\Big|\bigcup_{i=1}^n A_i\Big| = \sum_{\emptyset \ne I \subseteq \{1,\ldots,n\}} (-1)^{|I|+1} \Big|\bigcap_{i \in I} A_i\Big|.$$
Proof by counting contributions: an element that lies in exactly $m \ge 1$ sets appears on the right-hand side in $\binom{m}{j}$ intersections of size $j$. Its contribution is
$$\sum_{j=1}^{m} (-1)^{j+1}\binom{m}{j} = 1 - (1 - 1)^m = 1,$$
by the binomial theorem. An element outside all the sets contributes $0$. So the right-hand side counts each element of the union exactly once.

## Preveri se

? A guitarist chooses $3$ strings out of $6$ to pluck at the same time. What does the number $\binom{6}{3}$ mean in this case?
- The number of orders in which $3$ strings can be plucked.
~ With order we would count $6 \cdot 5 \cdot 4 = 120$; the strings are plucked at the same time, so the order does not count.
+ The number of different sets of three strings, regardless of order.
- The number of ways to choose each of $3$ strings from $6$, with repetition.
~ That would be $6^3 = 216$; the same string cannot appear twice in the set.
> $\binom{6}{3} = 20$ counts the unordered selections of three different strings.

? Arrange from smallest to largest: $5!$, $2^7$, $\binom{10}{5}$.
- $2^7 < 5! < \binom{10}{5}$
~ $2^7 = 128$ is greater than $5! = 120$, though only slightly; calculate both numbers, do not judge by eye.
+ $5! < 2^7 < \binom{10}{5}$
- $\binom{10}{5} < 5! < 2^7$
~ A binomial coefficient is not small just because we divide: $\binom{10}{5} = 252$.
> $5! = 120$, $2^7 = 128$, $\binom{10}{5} = 252$.

? What happens to the number of chords from the $12$ notes of an octave if we choose $9$ notes instead of $3$?
- It becomes three times larger, because there are three times as many notes.
~ The number of selections is not proportional to $k$; for $k$ close to $n$ it falls again.
+ It stays the same, $220$.
- It falls to $\frac{1}{3}$ of its value.
~ More chosen notes does not mean fewer chords: each selection of $9$ notes corresponds to exactly one selection of $3$ omitted ones, so the two numbers are equal.
> $\binom{12}{9} = \binom{12}{3} = 220$, because choosing $9$ sounding notes means choosing $3$ silent ones.

? How many orders of $6$ pieces at a concert are there if two particular pieces (a two-part suite) must be next to each other, in either order?
- $720$
~ This is $6!$ without the condition; many arrangements break up the suite.
- $120$
~ You treated the suite as one block ($5!$), but forgot that its two parts can be in two orders.
+ $240$
- $30$
~ This is $6 \cdot 5$, the number of ordered selections of two pieces, not of orders of the whole programme.
> The suite is one block: $5! = 120$ arrangements of the blocks, times $2$ orders within the suite, $240$ in total.

? A music society has $40$ members. $22$ of them sing, $15$ play the violin, $9$ do both. How many members neither sing nor play the violin?
- $3$
~ You get this if you subtract $22 + 15 = 37$ from $40$: you counted the $9$ who do both twice.
+ $12$
- $21$
~ This is $40 - 28 + 9$: you added the intersection once more, although it has already been taken into account.
> $|A \cup B| = 22 + 15 - 9 = 28$, so $40 - 28 = 12$ members do neither.

:::simboli
n | total number of objects | | | also the number of brackets in (a + b)ⁿ
k | number of chosen objects | | | 0 ≤ k ≤ n
m | number of possibilities for the first choice | | | in the proof: the number of sets containing the element
a, b | the terms of the binomial
A, B, C | finite sets (the events we count)
A_i | the i-th set in the inclusion–exclusion principle
\overline{A}, \overline{B} | the complements of the sets A and B | \lvert \overline{A} \cap \overline{B} \rvert = N - \lvert A \cup B \rvert
N | number of all elements (all possibilities)
I | a non-empty subset of the indices {1, …, n}
i, j | indices of the sets
:::
