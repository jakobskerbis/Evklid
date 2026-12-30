---
izvirnik: 0948cc23d9f8
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Ana and Bojan are comparing the apps on their phones' home screens. Ana has apps for music, weather, a map and a game, while Bojan has apps for weather, a game and a dictionary. Sort them into three piles: those they both have, those only Ana has and those only Bojan has.

How many different apps do they have together? Not $4 + 3 = 7$ but $5$, since you count weather and the game only once. We call such groups **sets**. With their language you can answer, without guessing, questions such as: Which apps do they both have? How many students use neither of two apps?

You will need the language of sets in almost every topic that follows. We write the solutions of equations as sets, we classify numbers into natural numbers, integers, rational and real numbers, and in probability events are subsets. Sets are relatives of the statements from logic, so you will recognise a lot already.

## Razlaga

**1. Sets and elements.** A *set* is a collection of distinct objects that are precisely determined: for every object we must know whether it is in the set or not. We call the objects the **elements** of the set. We denote sets by capital letters ($A$, $B$, $C$, …) and elements usually by small letters. We read $a \in A$ as “$a$ is an element of the set $A$” and $a \notin A$ as “$a$ is not an element of the set $A$”.

We can write a set in two ways:

- by listing its elements: $A = \{1, 2, 3, 4, 5\}$,
- by a property: $A = \{x \mid x \text{ is a natural number and } x < 6\}$, which we read as “the set of all $x$ such that …”.

Both describe the same set. The order and repetition of elements do not matter: $\{1, 2, 3\} = \{3, 2, 1\} = \{1, 1, 2, 3\}$.

**2. Special sets.**

- The **empty set** $\emptyset$ (also $\{\}$) has no elements.
- The **cardinality of a set** $|A|$ is the number of its elements, for example $|\{a, b, c\}| = 3$ and $|\emptyset| = 0$. A set is *finite* if it has finitely many elements; otherwise it is *infinite* (for example the set of all even numbers).
- The **universal set** $\mathcal{U}$ contains all the elements that we consider at all in a given problem. It must be specified before we calculate a complement.

**3. Subsets.** A set $A$ is a **subset** of a set $B$, written $A \subseteq B$, if every element of the set $A$ is also an element of the set $B$. If $A \subseteq B$ and $A \neq B$, then $A$ is a **proper subset** and we write $A \subset B$. Some textbooks also write $\subset$ for an ordinary subset, so check which notation yours uses. Two sets are equal if they have the same elements: $A = B$ exactly when $A \subseteq B$ and $B \subseteq A$.

Every set is a subset of itself ($A \subseteq A$), and the empty set is a subset of every set ($\emptyset \subseteq A$). Note the difference: the sign $\in$ connects an *element* with a set, while the sign $\subseteq$ connects a *set* with a set. That is why $2 \in \{1, 2, 3\}$, but $\{2\} \subseteq \{1, 2, 3\}$.

All the subsets of a set $A$ together form its **power set** $\mathcal{P}(A)$. The set $\{a, b\}$ has the subsets $\emptyset$, $\{a\}$, $\{b\}$ and $\{a, b\}$, so $\mathcal{P}(\{a, b\}) = \{\emptyset, \{a\}, \{b\}, \{a, b\}\}$. (Higher level) A set with $n$ elements has exactly $2^n$ subsets, here $2^2 = 4$.

:::premisli
Why is the empty set a subset of every set $A$? Use the implication “if $x \in \emptyset$, then $x \in A$” to help you.
---
The hypothesis $x \in \emptyset$ is false for every $x$, and an implication with a false hypothesis is true. So no element of the empty set lies outside $A$.
:::

**4. Venn diagrams.** We draw the universal set as a rectangle and each set as a circle or ellipse inside it. The elements are dots inside the shapes. Two circles that partly overlap divide the rectangle into four regions: only in $A$, in both, only in $B$ and in neither of them.

**5. Set operations.** From logic you know the connectives $\wedge$ (and), $\vee$ (or) and $\neg$ (not). Set operations are built exactly from them. An element $x$ belongs to the new set when the statement after the colon is true:

- **Union** $A \cup B$: $x \in A \vee x \in B$ (in $A$ or in $B$, possibly in both).
- **Intersection** $A \cap B$: $x \in A \wedge x \in B$ (in $A$ and at the same time in $B$).
- **Difference** $A \setminus B$: $x \in A \wedge x \notin B$ (in $A$ but not in $B$).
- **Complement** $A^c$: $x \in \mathcal{U} \wedge x \notin A$ (from $\mathcal{U}$, not in $A$).

For Ana and Bojan the intersection is $\{\text{weather}, \text{game}\}$, the union has $5$ elements, and the difference “Ana without Bojan” is $\{\text{music}, \text{map}\}$.

Where do sets differ from logic? First, a connective makes from two statements a statement that is true (T) or false (F). An operation makes from two sets a new set. Second, negation needs nothing extra, while a complement makes sense only once we know $\mathcal{U}$. Third, the difference does not have its own connective: it is “and” with a negation.

We also write the complement as $\overline{A}$ or $A'$. The word “or” in a union is inclusive, as in logic: the union also contains the elements that are in both sets. If $A \cap B = \emptyset$, the sets are **disjoint**: they have no elements in common.

:::premisli
In logic we have $\neg(A \wedge B) \equiv \neg A \vee \neg B$. Predict what the complement of the intersection $(A \cap B)^c$ is equal to for sets.
---
$(A \cap B)^c = A^c \cup B^c$. An element is not in both at once exactly when it is missing from at least one. Conjunction changes into disjunction, intersection into union.
:::

**6. Rules (Higher level).**

- Union and intersection are commutative: $A \cup B = B \cup A$ and $A \cap B = B \cap A$. The difference is not: usually $A \setminus B \neq B \setminus A$.
- We can write a difference using a complement: $A \setminus B = A \cap B^c$.
- The complement of the complement is the original set: $(A^c)^c = A$.
- Distributivity: $A \cap (B \cup C) = (A \cap B) \cup (A \cap C)$ and $A \cup (B \cap C) = (A \cup B) \cap (A \cup C)$.
- De Morgan's laws: $(A \cup B)^c = A^c \cap B^c$ and $(A \cap B)^c = A^c \cup B^c$. The complement of a union is the intersection of the complements, and the complement of an intersection is the union of the complements. These are De Morgan's laws from logic, rewritten for sets.

**7. Counting elements.** For finite sets we have

$$|A \cup B| = |A| + |B| - |A \cap B|.$$

In the sum $|A| + |B|$ we would count the elements of the intersection twice, so we subtract them once. If the sets are disjoint, $|A \cap B| = 0$ and the cardinalities are simply added. With three sets the most reliable way is to fill in the Venn diagram **from the centre outwards**: first the region that is in all three sets, then the regions that are in exactly two, and finally the regions that are in exactly one.

In the simulation below (“Sets and set operations”) choose A = even numbers and B = divisible by 3 (the universal set is the numbers from $1$ to $20$). Switch between union, intersection, difference and complement and watch which numbers in the diagram are highlighted and in which parts of the diagram they lie. Then check the counting: $|A \cup B| = 10 + 6 - 3 = 13$.

## Rešeni primeri

### Example 1 (easier)

Consider the sets $A = \{1, 2, 3, 4, 5, 6\}$ and $B = \{2, 4, 6, 8, 10\}$. Determine $A \cup B$, $A \cap B$, $A \setminus B$ and $B \setminus A$.

**Podatki:** $A = \{1, 2, 3, 4, 5, 6\}$, $B = \{2, 4, 6, 8, 10\}$
**Iščemo:** $A \cup B$, $A \cap B$, $A \setminus B$, $B \setminus A$

:::formula
- $A \cup B$: elements that are in $A$ or in $B$
- $A \cap B$: elements that are in $A$ and in $B$
- $A \setminus B$: elements that are in $A$ but not in $B$
- check: $|A \cup B| = |A| + |B| - |A \cap B|$
:::

**Rešitev:**

1. Union: we collect all the elements from both sets, each only once: $A \cup B = \{1, 2, 3, 4, 5, 6, 8, 10\}$.
2. Intersection: we look for elements found in both sets. These are $2$, $4$ and $6$, so $A \cap B = \{2, 4, 6\}$.
3. Difference $A \setminus B$: from $A$ we remove the elements that are also in $B$ (these are $2$, $4$, $6$). What remains is $A \setminus B = \{1, 3, 5\}$.
4. Difference $B \setminus A$: from $B$ we remove $2$, $4$, $6$. What remains is $B \setminus A = \{8, 10\}$.
5. We check with the formula for the cardinality of a union: $|A| = 6$, $|B| = 5$, $|A \cap B| = 3$, so $|A \cup B| = 6 + 5 - 3 = 8$. In the union we did indeed list $8$ elements.
6. Answer: $A \cup B = \{1, 2, 3, 4, 5, 6, 8, 10\}$, $A \cap B = \{2, 4, 6\}$, $A \setminus B = \{1, 3, 5\}$, $B \setminus A = \{8, 10\}$.

### Example 2 (medium)

The universal set is $\mathcal{U} = \{1, 2, 3, \dots, 12\}$. The set $A$ contains all the even numbers from $\mathcal{U}$, and the set $B$ all the multiples of $3$ from $\mathcal{U}$. Determine $A \cap B$, $A \cup B$, $(A \cup B)^c$ and $A^c \cap B^c$ and compare the last two sets.

**Podatki:** $\mathcal{U} = \{1, 2, 3, \dots, 12\}$, $A$ = even numbers from $\mathcal{U}$, $B$ = multiples of $3$ from $\mathcal{U}$
**Iščemo:** $A \cap B$, $A \cup B$, $(A \cup B)^c$, $A^c \cap B^c$ and a comparison of the last two

:::formula
Complement: $X^c = \{x \in \mathcal{U} \mid x \notin X\}$. Intersection and union as usual.
:::

**Rešitev:**

1. We list the sets: $A = \{2, 4, 6, 8, 10, 12\}$ and $B = \{3, 6, 9, 12\}$.
2. Intersection: $6$ and $12$ are in both, so $A \cap B = \{6, 12\}$. These are the numbers divisible by $2$ and by $3$, that is, by $6$.
3. Union: $A \cup B = \{2, 3, 4, 6, 8, 9, 10, 12\}$. We write the numbers $6$ and $12$ only once.
4. Complement of the union: from $\mathcal{U}$ we remove all the elements of the union, leaving $(A \cup B)^c = \{1, 5, 7, 11\}$.
5. The complements separately: $A^c = \{1, 3, 5, 7, 9, 11\}$ and $B^c = \{1, 2, 4, 5, 7, 8, 10, 11\}$. In both there are $1$, $5$, $7$ and $11$, so $A^c \cap B^c = \{1, 5, 7, 11\}$.
6. Comparison: the sets $(A \cup B)^c$ and $A^c \cap B^c$ are equal. This is De Morgan's first law.
7. We also check by counting: $|A \cup B| = 6 + 4 - 2 = 8$, so $|(A \cup B)^c| = 12 - 8 = 4$. We do indeed have four elements.
8. Answer: $A \cap B = \{6, 12\}$, $A \cup B = \{2, 3, 4, 6, 8, 9, 10, 12\}$ and $(A \cup B)^c = A^c \cap B^c = \{1, 5, 7, 11\}$.

### Example 3 (harder, now it's your turn)

In a survey every student said which types of apps they use every day: for chat (set $K$), for short videos (set $V$) or for music (set $G$). Everyone uses at least one type. Chat is used by $22$ students, videos by $18$ and music by $15$. Chat and videos are used by $9$ students, chat and music by $7$, videos and music by $6$ (these include those who also use the third type). All three types are used by $3$ students. How many students took part, and how many use exactly one type?

**Podatki:** $|K| = 22$, $|V| = 18$, $|G| = 15$, $|K \cap V| = 9$, $|K \cap G| = 7$, $|V \cap G| = 6$, $|K \cap V \cap G| = 3$, everyone uses at least one type
**Iščemo:** the number of students $|K \cup V \cup G|$ and the number of students who use exactly one type

:::formula
$|K \cup V \cup G| = |K| + |V| + |G| - |K \cap V| - |K \cap G| - |V \cap G| + |K \cap V \cap G|$. More reliable: we fill in the Venn diagram from the centre outwards.
:::

**Rešitev:**

1. The centre: $3$ students use all three types.
2. Exactly two types: chat and videos without music $9 - 3 = 6$, chat and music without videos $7 - 3 = 4$, videos and music without chat $6 - 3 = 3$.
3. Exactly one type: from everyone in the circle we subtract the regions with two or three types already filled in. Only chat $22 - (6 + 4 + 3) = 22 - 13 = 9$, only videos $18 - (6 + 3 + 3) = 18 - 12 = 6$, only music $15 - (4 + 3 + 3) = 15 - 10 = 5$.
4. Altogether: $9 + 6 + 5 + 6 + 4 + 3 + 3 = 36$ students.
5. We check with the formula: $22 + 18 + 15 - 9 - 7 - 6 + 3 = 55 - 22 + 3 = 36$.
6. Now it's your turn: from the third step calculate how many students use exactly one type of app.

:::premisli
How many students use exactly one type of app?
---
$9 + 6 + 5 = 20$. $36$ students took part, and $20$ of them use exactly one type of app.
:::

## Pogoste napake

- **Mixing up the signs $\in$ and $\subseteq$.** You write $\{2\} \in A$ or $2 \subseteq A$. Reason: $\in$ says that something is an *element* of a set, while $\subseteq$ says that something is a *set inside* another set. Correct: for $A = \{1, 2, 3\}$ we write $2 \in A$ and $\{2\} \subseteq A$. Before writing, ask yourself whether what stands to the left of the sign is an element or a set.
- **Counting the intersection twice.** For the cardinality of the union you take $|A| + |B|$. Reason: the elements of the intersection are in both sets, so you count them twice. Correct: $|A \cup B| = |A| + |B| - |A \cap B|$. For $|A| = 20$, $|B| = 15$ and $|A \cap B| = 6$ the union has $29$ elements, not $35$.
- **Assuming that the difference is commutative.** You write $A \setminus B = B \setminus A$. Reason: a difference takes elements away from the *first* set, so the order matters. Correct: for $A = \{1, 2, 3\}$ and $B = \{3, 4\}$ we have $A \setminus B = \{1, 2\}$, $B \setminus A = \{4\}$.
- **A complement without a universal set.** You calculate $A^c$ without knowing which set $\mathcal{U}$ you are working in. Reason: the complement consists of the elements of $\mathcal{U}$ that are not in $A$, so it depends on $\mathcal{U}$. Correct: first read or determine $\mathcal{U}$, then remove the elements of $A$ from it. For $A = \{2, 4\}$ the complement in $\mathcal{U} = \{1, 2, 3, 4\}$ is $\{1, 3\}$, but in $\mathcal{U} = \{1, \dots, 6\}$ it is $\{1, 3, 5, 6\}$.
- **The empty set is not “zero”.** You write $\emptyset = \{0\}$ or $|\emptyset| = 1$. Reason: the set $\{0\}$ has one element (the number zero), whereas the empty set has none. Correct: $|\emptyset| = 0$, $|\{0\}| = 1$ and also $|\{\emptyset\}| = 1$.

## Povzetek

- A **set** is determined by its elements; either $a \in A$ or $a \notin A$.
- We write it by listing $\{\dots\}$ or by a property $\{x \mid \dots\}$.
- **Subset** $A \subseteq B$: every element of the set $A$ is also in $B$.
- We always have $A \subseteq A$ and $\emptyset \subseteq A$.
- All the subsets form the **power set** $\mathcal{P}(A)$.
- (Higher level) A set with $n$ elements has $2^n$ subsets.

| operation | the element is |
|:-:|:-:|
| $A \cup B$ | in $A$ or in $B$ |
| $A \cap B$ | in $A$ and in $B$ |
| $A \setminus B$ | in $A$, not in $B$ |
| $A^c$ | in $\mathcal{U}$, not in $A$ |

- Sets are **disjoint** if $A \cap B = \emptyset$.
- Union and intersection are commutative, the difference is not.

**De Morgan** (Higher level):

$$(A \cup B)^c = A^c \cap B^c$$

$$(A \cap B)^c = A^c \cup B^c$$

**Cardinality of a union:**

$$|A \cup B| = |A| + |B| - |A \cap B|$$

- With three sets, fill in the **Venn diagram** from the centre outwards.

## Ponovitev

**Formule**
- $A \cup B$: in $A$ or in $B$; $A \cap B$: in $A$ and in $B$ (learn by heart)
- $A \setminus B$: in $A$, not in $B$; $A^c$: in $\mathcal{U}$, not in $A$ (learn by heart)
- $|A \cup B| = |A| + |B| - |A \cap B|$ (learn by heart)
- Higher level: $(A \cup B)^c = A^c \cap B^c$ and $(A \cap B)^c = A^c \cup B^c$ (learn by heart)
- Higher level: a set with $n$ elements has $2^n$ subsets (learn by heart)

**Postopek**
1. Determine the universal set $\mathcal{U}$ and list the elements of the given sets.
2. Draw a Venn diagram; with three sets fill it in from the centre outwards.
3. For each element check the condition of the operation (or, and, not).
4. Read the required set or the number of elements from the diagram.

**Pazi na**
- $\in$ or $\subseteq$: on the left there is an element ($2 \in A$) or a set ($\{2\} \subseteq A$).
- Do not count the intersection twice: $|A \cup B|$ is not $|A| + |B|$; subtract the intersection.
- The complement depends on $\mathcal{U}$: first determine $\mathcal{U}$, then remove the elements of $A$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

There are $28$ students in a class. $17$ students play basketball, $12$ play volleyball, and $4$ students play neither of these two sports. How many students play both sports and how many play only basketball?

**Rešitev:**

1. Let $A$ be the set of students who play basketball and $B$ the set of students who play volleyball. $|A \cup B| = 28 - 4 = 24$ students play at least one sport.
2. From $|A \cup B| = |A| + |B| - |A \cap B|$ it follows that $|A \cap B| = |A| + |B| - |A \cup B| = 17 + 12 - 24 = 5$.
3. $|A \setminus B| = |A| - |A \cap B| = 17 - 5 = 12$ students play only basketball.
4. Answer: $5$ students play both sports, and $12$ students play only basketball.

**Točkovanje:** 1 mark for $|A \cup B| = 24$, 1 mark for $|A \cap B| = 5$ (with the formula or a Venn diagram), 1 mark for $12$ students who play only basketball.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The universal set is $\mathcal{U} = \{1, 2, 3, \dots, 15\}$. Consider the sets $A = \{x \in \mathcal{U} \mid x \text{ is a prime number}\}$ and $B = \{x \in \mathcal{U} \mid x \text{ is an odd number}\}$.

a) Write the sets $A$ and $B$ by listing their elements. (2 marks)
b) Draw a Venn diagram of the sets $A$ and $B$ in $\mathcal{U}$ and enter all the elements of the set $\mathcal{U}$ in it. (2 marks)
c) By listing the elements, write down the sets $A \cap B$, $B \setminus A$ and $(A \cup B)^c$. (2 marks)
d) Is it true that $A \subseteq B$? Justify your answer. (1 mark)

**Rešitev:**

1. a) The prime numbers up to $15$ are $A = \{2, 3, 5, 7, 11, 13\}$. The number $1$ is not prime.
2. a) The odd numbers up to $15$ are $B = \{1, 3, 5, 7, 9, 11, 13, 15\}$.
3. b) The diagram: in the intersection of the two circles are $3, 5, 7, 11, 13$; only in the circle $A$ is $2$; only in the circle $B$ are $1, 9, 15$; in the rectangle outside both circles are $4, 6, 8, 10, 12, 14$.
4. c) $A \cap B = \{3, 5, 7, 11, 13\}$ and $B \setminus A = \{1, 9, 15\}$.
5. c) $A \cup B = \{1, 2, 3, 5, 7, 9, 11, 13, 15\}$, so $(A \cup B)^c = \{4, 6, 8, 10, 12, 14\}$. Check: $|A \cup B| = 6 + 8 - 5 = 9$ and $15 - 9 = 6$.
6. d) It is not true: $2 \in A$, but $2 \notin B$, because $2$ is an even number.
7. Answer: $A = \{2, 3, 5, 7, 11, 13\}$, $B = \{1, 3, 5, 7, 9, 11, 13, 15\}$, $A \cap B = \{3, 5, 7, 11, 13\}$, $B \setminus A = \{1, 9, 15\}$, $(A \cup B)^c = \{4, 6, 8, 10, 12, 14\}$; $A$ is not a subset of the set $B$.

**Točkovanje:** a) 1 mark for $A$, 1 mark for $B$; b) 1 mark for the elements correctly entered in the intersection and in the regions “only $A$” and “only $B$”, 1 mark for the elements outside both circles; c) 1 mark for $A \cap B$ and $B \setminus A$, 1 mark for $(A \cup B)^c$; d) 1 mark for the answer “no” with the counterexample $2$.

### Question 3 (Higher level): structured question, 10 marks, Paper 1 (no calculator)

The universal set is $\mathcal{U} = \{1, 2, 3, \dots, 12\}$. Consider the sets $A = \{x \in \mathcal{U} \mid x \text{ divides } 12\}$, $B = \{x \in \mathcal{U} \mid x \text{ is an even number}\}$ and $C = \{x \in \mathcal{U} \mid x < 6\}$.

a) By listing the elements, write down the sets $A \cap (B \cup C)$ and $(A \cap B) \cup (A \cap C)$ and compare them. Which rule of set algebra does the result confirm? (3 marks)
b) Using the rules of set algebra, simplify the expression $(A^c \cup B)^c$, then write the set obtained by listing its elements. (3 marks)
c) How many subsets does the set $A$ have? How many of them contain the number $12$? (2 marks)
d) Using the formula for the cardinality of the union of three sets, calculate $|A \cup B \cup C|$. (2 marks)

**Rešitev:**

1. a) We list: $A = \{1, 2, 3, 4, 6, 12\}$, $B = \{2, 4, 6, 8, 10, 12\}$, $C = \{1, 2, 3, 4, 5\}$.
2. a) $B \cup C = \{1, 2, 3, 4, 5, 6, 8, 10, 12\}$, so $A \cap (B \cup C) = \{1, 2, 3, 4, 6, 12\}$.
3. a) $A \cap B = \{2, 4, 6, 12\}$ and $A \cap C = \{1, 2, 3, 4\}$, so $(A \cap B) \cup (A \cap C) = \{1, 2, 3, 4, 6, 12\}$. The sets are equal, as required by the distributivity of intersection over union.
4. b) By De Morgan's law $(A^c \cup B)^c = (A^c)^c \cap B^c$. Since $(A^c)^c = A$, we get $A \cap B^c = A \setminus B$.
5. b) From $A$ we remove the even numbers and $A \setminus B = \{1, 3\}$ remains.
6. c) Since $|A| = 6$, $A$ has exactly $2^6 = 64$ subsets.
7. c) We obtain every subset containing $12$ by adding the number $12$ to one of the subsets of the set $\{1, 2, 3, 4, 6\}$. There are $2^5 = 32$ of these.
8. d) Cardinalities: $|A| = 6$, $|B| = 6$, $|C| = 5$, $|A \cap B| = 4$, $|A \cap C| = 4$, $B \cap C = \{2, 4\}$, so $|B \cap C| = 2$, and $A \cap B \cap C = \{2, 4\}$, so $|A \cap B \cap C| = 2$.
9. d) $|A \cup B \cup C| = 6 + 6 + 5 - 4 - 4 - 2 + 2 = 9$. Check: only the numbers $7$, $9$ and $11$ are outside the union, and indeed $12 - 3 = 9$.
10. Answer: $A \cap (B \cup C) = (A \cap B) \cup (A \cap C) = \{1, 2, 3, 4, 6, 12\}$ (distributivity); $(A^c \cup B)^c = A \setminus B = \{1, 3\}$; $A$ has $64$ subsets, $32$ of which contain the number $12$; $|A \cup B \cup C| = 9$.

**Točkovanje:** a) 1 mark for $A \cap (B \cup C)$, 1 mark for $(A \cap B) \cup (A \cap C)$, 1 mark for finding that the sets are equal and for the name of the rule (distributivity); b) 1 mark for using De Morgan's law, 1 mark for simplifying to $A \cap B^c$ or $A \setminus B$, 1 mark for $\{1, 3\}$; c) 1 mark for $64$, 1 mark for $32$ with justification; d) 1 mark for all the cardinalities of the intersections, 1 mark for $9$.

### Oral question 1

:::premisli
When is a set $A$ a subset of a set $B$, and when are two sets equal?
---
A set $A$ is a subset of a set $B$, written $A \subseteq B$, if every element of the set $A$ is also an element of the set $B$. If $A \subseteq B$ and $A \neq B$, then $A$ is a proper subset of the set $B$. The sets $A$ and $B$ are equal exactly when $A \subseteq B$ and $B \subseteq A$, that is, when they have the same elements. Every set is a subset of itself, and the empty set is a subset of every set.
:::

### Oral question 2

:::premisli
Write down the formula for the cardinality of the union of two finite sets and give an example in which the cardinalities of the two sets are simply added.
---
For finite sets we have $|A \cup B| = |A| + |B| - |A \cap B|$. The sum $|A| + |B|$ counts the elements of the intersection twice, so we subtract them once. If the sets are disjoint, $A \cap B = \emptyset$, so $|A \cup B| = |A| + |B|$. An example is the sets $\{1, 2\}$ and $\{3, 4, 5\}$, which have no elements in common, so their union has $2 + 3 = 5$ elements.
:::

### Oral question 3

:::premisli
(Higher level) Write down De Morgan's laws for sets and justify one of them.
---
De Morgan's laws are $(A \cup B)^c = A^c \cap B^c$ and $(A \cap B)^c = A^c \cup B^c$. An element $x$ is in $(A \cup B)^c$ exactly when it is not in $A$ and at the same time not in $B$. This means that $x \in A^c$ and $x \in B^c$, so $x \in A^c \cap B^c$. Since this holds for every element of the universal set, the sets $(A \cup B)^c$ and $A^c \cap B^c$ are equal.
:::

## Drugače: Na sliki

Imagine a rectangle that represents $\mathcal{U}$, and in it two circles that partly overlap. The circle on the left is the set $A$, the circle on the right the set $B$. The rectangle is divided into four regions:

- the left circle without the overlap: elements in $A$, not in $B$, written $A \setminus B$;
- the overlap (the lens in the middle): elements in both, written $A \cap B$;
- the right circle without the overlap: elements in $B$, not in $A$, written $B \setminus A$;
- the rectangle outside both circles: elements in neither, written $(A \cup B)^c$.

Every operation is a colouring of some of these regions. The union colours both circles completely, which is three regions. The intersection colours only the lens. The difference $A \setminus B$ colours the left circle without the lens. The complement $A^c$ colours everything outside the left circle: the right circle without the lens and the outer region.

Now you can simply *see* De Morgan's law. The set $(A \cup B)^c$ is the outer region. The set $A^c \cap B^c$ is what is outside the left and at the same time outside the right circle, so again the outer region. If $A \subseteq B$, the circle $A$ lies entirely inside the circle $B$. Disjoint sets are circles that do not overlap. With three circles you get seven regions inside the circles and an eighth outside them.

## Drugače: Iz vsakdanjega življenja

Think of searching the web or of the filters in an online shop. Each filter determines a set of products, and the connectives are set operations:

- “bicycle **and** used” is an intersection of sets: products that are bicycles and are used,
- “bicycle **or** scooter” is a union: products that are bicycles or scooters,
- “bicycle **not** electric” is a difference: bicycles from which you take away the electric ones.

A new filter added with “and” never increases the number of hits: an intersection is part of each of the sets from which it is formed.

The gallery on your phone works in the same way. “This year's videos” are the intersection of two sets, and “photos without a location” are a complement in the set of all photos.

## Preveri se

? In a Venn diagram with two circles, $A$ on the left and $B$ on the right, only the part of the left circle that does not lie in the right one is shaded. Which notation matches the shaded part?
- $A \cap B$
~ The intersection is only the overlap of the two circles, and that is not shaded.
- $B \setminus A$
~ The difference is not commutative: $B \setminus A$ is the part of the right circle outside the left one.
+ $A \setminus B$
- $B^c$
~ The complement $B^c$ also includes the region outside both circles, which is not shaded.
> The shaded elements are those that are in $A$ but not in $B$. This is the difference $A \setminus B = A \cap B^c$.

? (no calculator) There are $30$ students in a class. $25$ students have a bicycle, $20$ have skis. What is the least number of students who have both?
= 15 | 0
~ 0 | The sets could be disjoint only if $25 + 20$ were at most $30$. Since $45 > 30$, they must overlap.
~ 20 | This is the greatest number who can have both: then everyone with skis also has a bicycle.
~ 45 | This is $|A| + |B|$, which counts the intersection twice. There are not even $45$ students in the class.
> Let $A$ be the set of students with a bicycle and $B$ the set of those with skis. There are at most $30$ students in the union, so $|A \cap B| = |A| + |B| - |A \cup B| \ge 25 + 20 - 30 = 15$.

? Why do we subtract $|A \cap B|$ in the formula $|A \cup B| = |A| + |B| - |A \cap B|$?
- Because the union is always smaller than the sum of the cardinalities.
~ For disjoint sets the union is equal to the sum. We have to subtract exactly the intersection, not some arbitrary number.
+ Because the sum $|A| + |B|$ counts the elements of the intersection twice.
- Because we subtract the elements that are in neither of the sets.
~ Elements outside both sets are counted neither in $|A|$ nor in $|B|$, so they do not need to be subtracted.
- Because $A \cap B$ is equal to $A \setminus B$.
~ The intersection and the difference are different sets: the first consists of elements in both, the second of elements only in $A$.
> Every element of the intersection is in $A$ and in $B$, so the sum $|A| + |B|$ counts it twice. We subtract it once.

? Let $A = \{1, 2, 3\}$. For which set $B$ do we have $A \cup B = \{1, 2, 3, 4, 5\}$ and $A \cap B = \{3\}$?
- $\{4, 5\}$
~ Then the intersection would be $A \cap B = \emptyset$. The number $3$ must also be in $B$.
+ $\{3, 4, 5\}$
- $\{1, 2, 3, 4, 5\}$
~ The union would be right, but the intersection would be the whole set $A = \{1, 2, 3\}$.
- $\{3\}$
~ The intersection would be right, but the union only $\{1, 2, 3\}$, without $4$ and $5$.
> $B$ must contain $4$ and $5$ (because of the union) and $3$ (because of the intersection), but it must not contain $1$ and $2$. So $B = \{3, 4, 5\}$.

? (no calculator) A phone has $120$ photos in its gallery. $45$ of them are marked as favourites, $30$ have a location, and $12$ have both. How many photos are not favourites and have no location?
= 57 | 0
~ 45 | You calculated $120 - 45 - 30$ and subtracted the photos with both labels twice.
~ 63 | This is the number of photos with at least one label, that is, the union. The question asks for its complement.
~ 75 | These are the photos that are not favourites. Some of them have a location.
> Union: $45 + 30 - 12 = 63$. The complement in $\mathcal{U}$ with $120$ photos: $120 - 63 = 57$.

<<RACUN
vrednost: 28-4 | 24
vrednost: 17+12-24 | 5
vrednost: 17-5 | 12
vrednost: 6+8-5 | 9
vrednost: 15-9 | 6
vrednost: 2^6 | 64
vrednost: 2^5 | 32
vrednost: 6+6+5-4-4-2+2 | 9
vrednost: 12-3 | 9
vrednost: 2+3 | 5
vrednost: 25+20-30 | 15
vrednost: 120-(45+30-12) | 57
>>

:::simboli
A, B | sets | | | the cardinality of a set is the number of its elements
C | third set | | | For the Matura, Question 3
x | element of a set | | |
X | any set | | |
n | number of elements of a set | | | a set with $n$ elements has $2^n$ subsets
c | mark for the complement (in $A^c$) | | | the elements of the universal set that are not in $A$
K | students who use chat apps | | | Example 3
V | students who use apps for short videos | | | Example 3
G | students who use music apps | | | Example 3
:::
