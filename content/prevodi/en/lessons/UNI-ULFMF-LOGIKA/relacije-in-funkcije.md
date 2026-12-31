---
izvirnik: 16a724d5ac55
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You sort the students in a year group by month of birth. Every student goes into exactly one group, and two students are in the same group if and only if they were “born in the same month”. Such a connection between pairs of students is a **relation**. We will write down precisely the properties that make the sorting work.

Another relation, “the number $a$ divides the number $b$”, does not sort elements into groups but *orders* them, though not all of them: $4$ and $6$ are not comparable. And the rule “assign to each student their enrolment number” is a **function** that never gives two students the same number. This lesson tells you when a relation is an equivalence, when it is an order, and when a function is injective or surjective. You need all of this to compare the sizes of sets.

## Razlaga

**1. Relation.** You know the Cartesian product from the previous lesson. A **relation** on a set $A$ is any subset $R \subseteq A \times A$. Instead of $(a, b) \in R$ we write $a \,R\, b$ and read “$a$ is related to $b$”. Example: on $A = \{1, 2, 3\}$ the relation “$<$” is the set $\{(1, 2), (1, 3), (2, 3)\}$.

Draw a relation on a small set with arrows: write the elements as points, and for each pair $(a, b) \in R$ draw an arrow from $a$ to $b$. The pair $(a, a)$ is a loop at the point $a$.

**2. Four properties.** A relation $R$ on $A$ is:

| property | condition | on the arrow diagram |
|---|---|---|
| reflexive | $\forall a:\ a \,R\, a$ | a loop at *every* point |
| symmetric | $a \,R\, b \Rightarrow b \,R\, a$ | every arrow has its reverse |
| antisymmetric | $a \,R\, b \wedge b \,R\, a \Rightarrow a = b$ | never both directions between two different points |
| transitive | $a \,R\, b \wedge b \,R\, c \Rightarrow a \,R\, c$ | every path of two arrows has a shortcut |

The conditions in the last three rows hold for all $a, b, c \in A$. For transitivity they are not necessarily different: from $a \,R\, b$ and $b \,R\, a$ it follows that $a \,R\, a$.

**3. Equivalence relation.** A relation that is reflexive, symmetric and transitive is an **equivalence relation** (equivalence). We usually denote it by $\sim$. Examples: “born in the same month”, “has the same remainder on division by $3$”, equality $=$.

The **equivalence class** of an element $a$ is the set of all elements related to it: $[a] = \{x \in A ,\ x \sim a\}$. For “born in the same month”, a student's class is their month group. The classes are non-empty, do not overlap and together cover $A$. Such a division of a set into pieces is called a **partition**. The **quotient set** $A/{\sim}$ is the set of all the classes.

:::premisli
Why can two different equivalence classes not partly overlap? Hint: what would hold for an element $c$ that was in both $[a]$ and $[b]$?
---
From $c \sim a$ and $c \sim b$, by symmetry, we obtain $a \sim c$ and $c \sim b$, and by transitivity $a \sim b$. Then every element related to $a$ is also related to $b$ and vice versa, so $[a] = [b]$. The classes are either equal or disjoint.
:::

**4. Order.** A relation that is reflexive, antisymmetric and transitive is a **partial order**. We usually denote it by $\preceq$. Examples: $\le$ on $\mathbb{R}$ and $\subseteq$ on $\mathcal{P}(A)$. If, in addition, any two elements are **comparable** ($a \preceq b$ or $b \preceq a$), the order is **linear** (total). The relation $\le$ on $\mathbb{R}$ is linear. The relation “divides” on $\{1, 2, 3, 4, 6, 12\}$ is a partial order but not a linear one: $4 \nmid 6$ and $6 \nmid 4$.

**5. Function.** A **function** $f: A \to B$ is a relation between $A$ and $B$, that is, $f \subseteq A \times B$, in which every $a \in A$ has *exactly one* $b \in B$ with $(a, b) \in f$. We denote this $b$ by $f(a)$. The set $A$ is the **domain**, $B$ is the **codomain**, and $f(A) = \{f(a) ,\ a \in A\}$ is the **range** (image). On the arrow diagram, exactly one arrow leaves each point of $A$.

A function $f$ is:

- **injective** if different elements get different images: $f(a_1) = f(a_2) \Rightarrow a_1 = a_2$. *At most one* arrow arrives at each point of $B$.
- **surjective** if every element of the codomain is the image of something: $\forall b \in B\ \exists a \in A:\ f(a) = b$, that is, $f(A) = B$. *At least one* arrow arrives at each point of $B$.
- **bijective** if it is both. *Exactly one* arrow arrives at each point of $B$. A bijection has an **inverse** $f^{-1}: B \to A$.

:::premisli
The function $f(x) = x^2$ is not surjective as $f: \mathbb{R} \to \mathbb{R}$. Can you obtain a bijection with the same formula but a different domain and codomain?
---
Yes: $f: [0, \infty) \to [0, \infty)$. The codomain without negative numbers fixes surjectivity, and the domain without negative numbers fixes injectivity (before, we had $f(-2) = f(2)$). The properties depend on the domain and the codomain, not only on the formula.
:::

## Rešeni primeri

### Example 1 (easier): is the relation an equivalence?

On $A = \{1, 2, 3\}$ we are given the relation $R = \{(1, 1), (2, 2), (3, 3), (1, 2), (2, 1)\}$. Is it an equivalence relation? If it is, write down the classes.

**Podatki:** $A = \{1, 2, 3\}$, $R = \{(1, 1), (2, 2), (3, 3), (1, 2), (2, 1)\}$
**Iščemo:** whether $R$ is an equivalence relation, and its classes

:::formula
Equivalence: reflexive, symmetric, transitive; $[a] = \{x \in A ,\ x \,R\, a\}$
:::

**Rešitev:**

1. Reflexivity: $(1, 1)$, $(2, 2)$, $(3, 3)$ are in $R$, so every element has a loop.
2. Symmetry: the only pair of different elements is $(1, 2)$, and its reverse $(2, 1)$ is also in $R$.
3. Transitivity: the chains with different elements are $1 \,R\, 2 \,R\, 1$ and $2 \,R\, 1 \,R\, 2$; they require $(1, 1)$ and $(2, 2)$, which are in $R$. Chains with a loop, e.g. $1 \,R\, 1 \,R\, 2$, give a pair that is already in $R$.
4. Classes: $[1] = \{1, 2\} = [2]$ and $[3] = \{3\}$. Together they cover $A$ and they do not overlap.
5. Answer: $R$ is an equivalence relation; $A/R = \{\{1, 2\}, \{3\}\}$.

### Example 2: injectivity and surjectivity

Is $f: \mathbb{Z} \to \mathbb{Z}$, $f(x) = 2x + 1$, injective? Is it surjective?

**Podatki:** $f: \mathbb{Z} \to \mathbb{Z}$, $f(x) = 2x + 1$
**Iščemo:** whether $f$ is injective and whether it is surjective

:::formula
Injective: $f(x_1) = f(x_2) \Rightarrow x_1 = x_2$; surjective: $\forall y \in \mathbb{Z}\ \exists x \in \mathbb{Z}:\ f(x) = y$
:::

**Rešitev:**

1. Injectivity: let $f(x_1) = f(x_2)$, that is, $2x_1 + 1 = 2x_2 + 1$.
2. We subtract $1$ and divide by $2$: $x_1 = x_2$. The condition holds for all $x_1, x_2$, so $f$ is injective.
3. Surjectivity: for a given $y$ we solve $2x + 1 = y$ and obtain $x = \dfrac{y - 1}{2}$.
4. This is an integer only for odd $y$. For $y = 0$ we would have $x = -\dfrac{1}{2} \notin \mathbb{Z}$, so $0$ is not the image of any integer.
5. Answer: $f$ is injective but not surjective; its range is the odd integers. As $f: \mathbb{R} \to \mathbb{R}$ the same formula would be a bijection.

### Example 3 (harder): remainders on division by 3

On $\mathbb{Z}$ we define $x \sim y \iff 3 \mid (x - y)$. Prove that $\sim$ is an equivalence relation, describe the classes and determine whether $14$ and $-7$ are in the same class.

**Podatki:** the set $\mathbb{Z}$, $x \sim y \iff 3 \mid (x - y)$, the numbers $14$ and $-7$
**Iščemo:** a proof that $\sim$ is an equivalence, the classes and whether $14 \sim -7$

:::formula
$3 \mid m \iff \exists k \in \mathbb{Z}:\ m = 3k$; we write every $x \in \mathbb{Z}$ as $x = 3q + r$, $r \in \{0, 1, 2\}$
:::

**Rešitev:**

1. Reflexivity: $x - x = 0 = 3 \cdot 0$, so $x \sim x$.
2. Symmetry: from $x - y = 3k$ it follows that $y - x = 3 \cdot (-k)$, so $y \sim x$.
3. Transitivity: from $x - y = 3k$ and $y - z = 3l$, by adding, we obtain $x - z = 3(k + l)$, so $x \sim z$.
4. Classes: $x \sim y$ if and only if $x$ and $y$ have the same remainder $r$. There are three classes: $[0] = \{\dots, -3, 0, 3, \dots\}$, $[1] = \{\dots, -2, 1, 4, \dots\}$, $[2] = \{\dots, -1, 2, 5, \dots\}$.
5. Remainders: $14 = 3 \cdot 4 + 2$ and $-7 = 3 \cdot (-3) + 2$. Both have remainder $2$. Check: $14 - (-7) = 21 = 3 \cdot 7$.
6. Answer: $\sim$ is an equivalence with three classes $[0]$, $[1]$, $[2]$; $14$ and $-7$ are both in the class $[2]$.

### Example 4: your turn

Let $A = \{1, 2, 3\}$ and $B = \{a, b\}$. How many functions $f: A \to B$ are there altogether? How many of them are injective and how many are surjective?

**Podatki:** $A = \{1, 2, 3\}$, $|A| = 3$, $B = \{a, b\}$, $|B| = 2$
**Iščemo:** the number of all, injective and surjective functions $A \to B$

:::formula
There are $|B|^{|A|}$ functions altogether; all are surjective except those that miss some element of $B$
:::

**Rešitev:**

1. All functions: each of the three elements of $A$ chooses one of two images, so there are $2^3 = 8$.
2. There are no injective ones: three elements go into two, so two of them get the same image.
3. Surjective ones: from all the functions subtract those that do not hit both elements of $B$. Finish it yourself:

:::premisli
How many functions $A \to B$ are not surjective and how many are surjective?
---
Only the two constant functions are not surjective (everything to $a$ or everything to $b$), so there are $2$. The number of surjective ones is $8 - 2 = 6$.
:::

## Pogoste napake

- **“Antisymmetric means not symmetric.”** Wrong: equality $=$ is both symmetric and antisymmetric, while the relation $\{(1, 2), (2, 1), (2, 3)\}$ is neither. Correction: antisymmetry forbids only *both* arrows between two *different* points.
- **Reflexivity from a single loop.** “$(1, 1) \in R$, so $R$ is reflexive.” Wrong: the condition is $\forall a$; *every* element of $A$ must have a loop. Correction: check all the diagonal pairs.
- **Transitivity only for different elements.** The relation $\{(1, 2), (2, 1)\}$ on $\{1, 2\}$ seems transitive, because “there are no three different elements”. Wrong: from $1 \,R\, 2$ and $2 \,R\, 1$ we get the requirement $1 \,R\, 1$, which is missing. Correction: check all chains, including those that return.
- **Injectivity in the wrong direction.** “$x_1 = x_2 \Rightarrow f(x_1) = f(x_2)$, so $f$ is injective.” Wrong: this holds for *every* function. Correction: we prove the converse, $f(x_1) = f(x_2) \Rightarrow x_1 = x_2$, or its contrapositive, $x_1 \neq x_2 \Rightarrow f(x_1) \neq f(x_2)$.
- **Surjectivity “from the formula”.** “$f(x) = x^2$ is not surjective” without stating the codomain. Wrong: as $\mathbb{R} \to [0, \infty)$ it is surjective. Correction: always check whether every element of the *given* codomain is hit.

## Povzetek

- A relation on $A$ is $R \subseteq A \times A$; properties: reflexive, symmetric, antisymmetric, transitive.
- Equivalence = reflexive + symmetric + transitive. The classes $[a] = \{x ,\ x \sim a\}$ are equal or disjoint and form a partition of $A$; $A/{\sim}$ is the set of classes.
- Partial order = reflexive + antisymmetric + transitive; linear if every two elements are comparable ($\le$ is linear, “divides” and $\subseteq$ are not).
- Function $f: A \to B$: every $a$ has exactly one image.
- Injective: $f(a_1) = f(a_2) \Rightarrow a_1 = a_2$. Surjective: $f(A) = B$. Bijective: both, it has an inverse.
- The properties of a function depend on the domain and the codomain, not only on the formula.

## Za izpit

You must be able to state:
- the definitions of reflexivity, symmetry, antisymmetry and transitivity with quantifiers, and for each one an example of a relation that does not have the property;
- the definition of an equivalence relation, an equivalence class and the quotient set, and the proof that two classes are equal or disjoint;
- the definition of a partial and a linear order, and an example of a partial order that is not linear;
- the definition of a function as a relation, and the difference between the codomain and the range;
- the definitions of injectivity, surjectivity and bijectivity, and how to prove or refute each one;
- why the properties of a function depend on the domain and the codomain, not only on the formula.

### Task 1

On $\mathbb{Z}$ we define $x \sim y \iff 5 \mid (x^2 - y^2)$. (a) Prove that $\sim$ is an equivalence relation. (b) Determine all the equivalence classes. (c) Are $13$ and $-8$ in the same class? (d) Is $\sim$ the same relation as “$x$ and $y$ have the same remainder on division by $5$”?

**Rešitev:**

1. Reflexivity: $x^2 - x^2 = 0 = 5 \cdot 0$, so $x \sim x$.
2. Symmetry: from $x^2 - y^2 = 5k$ it follows that $y^2 - x^2 = 5 \cdot (-k)$, so $y \sim x$.
3. Transitivity: from $x^2 - y^2 = 5k$ and $y^2 - z^2 = 5l$, by adding, we obtain $x^2 - z^2 = 5(k + l)$, so $x \sim z$. The relation is an equivalence relation.
4. We write $x = 5q + r$, $r \in \{0, 1, 2, 3, 4\}$. Then $x^2 = 5(5q^2 + 2qr) + r^2$, so on division by $5$, $x^2$ has the same remainder as $r^2$.
5. Remainders of the squares: $0^2 = 0$, $1^2 = 1$, $2^2 = 4$, $3^2 = 9 = 5 + 4$, $4^2 = 16 = 15 + 1$. For $r = 0, 1, 2, 3, 4$ the remainders are $0, 1, 4, 4, 1$.
6. We have $x \sim y$ if and only if $x^2$ and $y^2$ have the same remainder. So there are three classes: $[0]$ is the numbers with remainder $0$, $[1]$ the numbers with remainder $1$ or $4$, $[2]$ the numbers with remainder $2$ or $3$.
7. Check: $13 = 5 \cdot 2 + 3$ and $-8 = 5 \cdot (-2) + 2$. The remainders $3$ and $2$ are in the same class. Verification: $13^2 - (-8)^2 = 169 - 64 = 105 = 5 \cdot 21$.
8. The relations are not the same: $2 \sim 3$, because $2^2 - 3^2 = -5$, but $2$ and $3$ do not have the same remainder. The relation “same remainder” has $5$ classes, while $\sim$ has $3$.
9. Answer: $\sim$ is an equivalence with three classes $[0]$, $[1]$, $[2]$; $13$ and $-8$ are both in $[2]$; the relation is not the same as “same remainder on division by $5$”.

### Task 2

Let $A = \{1, 2, 3, 4\}$ and $B = \{a, b, c\}$. (a) How many functions $A \to B$ are there altogether, how many are injective and how many are surjective? (b) Answer the same questions for functions $B \to A$.

**Rešitev:**

1. All functions $A \to B$: each of the four elements chooses one of three images, so there are $3^4 = 81$.
2. There are no injective functions $A \to B$: four elements go into three, so two of them get the same image.
3. Surjective $A \to B$: from all the functions we subtract those that miss some element of $B$. There are $2^4 = 16$ functions that miss a chosen element, and the chosen element can be any of the three.
4. The functions that miss two elements are constant, and we have subtracted them twice. There are $3$ of them, so we add them back once.
5. The number of surjective ones is $81 - 3 \cdot 16 + 3 = 36$.
6. The number of all functions $B \to A$ is $4^3 = 64$.
7. Injective $B \to A$: $a$ has $4$ possible images, $b$ then has $3$, $c$ then has $2$, so there are $4 \cdot 3 \cdot 2 = 24$.
8. There are no surjective functions $B \to A$: three elements have at most three different images, but $A$ has four elements.
9. Answer: $A \to B$: $81$ in total, $0$ injective, $36$ surjective. $B \to A$: $64$ in total, $24$ injective, $0$ surjective.

### Task 3

State precisely the definitions of an injective and a surjective function. Let $f: A \to B$ and $g: B \to C$ be functions and $g \circ f: A \to C$ their composition, $(g \circ f)(a) = g(f(a))$. Prove: if $g \circ f$ is injective, then $f$ is injective. Justify whether $g$ must then be injective too.

**Rešitev:**

1. A function $f: A \to B$ is injective if for all $a_1, a_2 \in A$ we have $f(a_1) = f(a_2) \Rightarrow a_1 = a_2$.
2. A function $f: A \to B$ is surjective if $\forall b \in B\ \exists a \in A:\ f(a) = b$ holds, that is, $f(A) = B$.
3. Proof: let $g \circ f$ be injective and let $f(a_1) = f(a_2)$. We apply $g$ to both sides: $g(f(a_1)) = g(f(a_2))$.
4. This means $(g \circ f)(a_1) = (g \circ f)(a_2)$. Since $g \circ f$ is injective, it follows that $a_1 = a_2$. So $f$ is injective.
5. The function $g$ is not necessarily injective. Counterexample: $A = \{1\}$, $B = \{a, b\}$, $C = \{1\}$, $f(1) = a$, $g(a) = g(b) = 1$.
6. The composition $g \circ f: \{1\} \to \{1\}$ is the identity and is therefore injective. But the function $g$ is not injective, because $g(a) = g(b)$ and $a \neq b$.
7. Conclusion: the injectivity of $g \circ f$ implies the injectivity of $f$, but not of $g$. The function $g$ must be injective only on the range $f(A)$; it may identify an element of $B$ outside it with any other element.

## Drugače: Na sliki

Write a relation on $\{1, 2, 3\}$ as a $3 \times 3$ table: the row is $a$, the column is $b$, and in the cell you write “yes” if $a \,R\, b$. For the relation from Example 1:

| | $1$ | $2$ | $3$ |
|---|---|---|---|
| $1$ | yes | yes | no |
| $2$ | yes | yes | no |
| $3$ | no | no | yes |

- **Reflexive:** the diagonal contains only “yes”.
- **Symmetric:** the table is a mirror image across the diagonal.
- **Antisymmetric:** off the diagonal, never “yes” in both mirror positions.
- **Equivalence:** after a suitable renumbering of the elements, the “yes” entries are gathered in square blocks on the diagonal. Each block is one class, here $\{1, 2\}$ and $\{3\}$.

Draw a function as two columns of points with arrows from the left one to the right one. Count the arrows that *arrive* at each point on the right: at most one means injective, at least one surjective, exactly one bijective.

## Drugače: Uporaba v stroki

- **Equivalence:** mathematicians use it to build new objects. The rational numbers are classes of pairs of integers $(a, b)$, $b \neq 0$, with $(a, b) \sim (c, d) \iff ad = bc$, so $\frac{1}{2}$ and $\frac{3}{6}$ are the same number. In algebra and cryptography we calculate with the residue classes $\mathbb{Z}_n$.
- **Partial order:** in computer science, dependencies between tasks or software packages are a partial order. A topological sorting algorithm extends it to a linear order, that is, to an order of execution. There are usually several such orders.
- **Injectivity:** an encryption function must be injective, otherwise you could not tell apart two messages with the same ciphertext. A hash function that maps messages of arbitrary length to $256$ bits cannot be injective; we only require that a collision is hard to find.
- **Surjectivity:** in linear algebra the system $A\vec{x} = \vec{b}$ is solvable for every $\vec{b}$ if and only if the map $\vec{x} \mapsto A\vec{x}$ is surjective. A solution is unique if and only if the map is injective.

## Drugače: Bolj natančno

**A partition and an equivalence are the same thing.** Every equivalence determines a partition into classes (see the thinking question in the explanation). Conversely: if $\{A_i\}$ is a partition of $A$, then $x \sim y \iff \exists i:\ x, y \in A_i$ is an equivalence whose classes are exactly the $A_i$. On a set with $3$ elements there are therefore as many equivalences as partitions, namely $5$.

**Inverse and bijectivity.** A function $f: A \to B$ has an inverse $g: B \to A$ with $g \circ f = \mathrm{id}_A$ and $f \circ g = \mathrm{id}_B$ if and only if it is bijective. From $g \circ f = \mathrm{id}_A$ injectivity follows: $f(a_1) = f(a_2) \Rightarrow a_1 = g(f(a_1)) = g(f(a_2)) = a_2$. From $f \circ g = \mathrm{id}_B$ surjectivity follows: $b = f(g(b))$.

**Composition.** A composition of injective functions is injective, a composition of surjective functions is surjective. If $g \circ f$ is injective, then $f$ is injective; if $g \circ f$ is surjective, then $g$ is surjective.

**Counting.** The number of relations on a set with $n$ elements is $2^{n^2}$, because this is the number of subsets of $A \times A$; for $n = 3$ there are $2^9 = 512$. The number of functions $A \to B$ is $|B|^{|A|}$. The number of bijections between two sets with $3$ elements each is $3 \cdot 2 \cdot 1 = 6$.

## Preveri se

? Which three properties define an equivalence relation?
- reflexivity, antisymmetry, transitivity
~ These are the properties of a partial order. An equivalence must be symmetric, otherwise “being in the same group” would not hold in both directions.
+ reflexivity, symmetry, transitivity
- symmetry, antisymmetry, transitivity
~ The only relations that are both symmetric and antisymmetric are those that contain only pairs $(a, a)$. Reflexivity is missing.
> An equivalence is reflexive, symmetric and transitive; a partial order has antisymmetry instead of symmetry.

? A relation on $\{1, 2, 3\}$ is $R = \{(1, 1), (1, 2), (2, 1)\}$. Which statement is true?
- $R$ is reflexive, because it contains $(1, 1)$.
~ Reflexivity requires a loop at every element; $(2, 2)$ and $(3, 3)$ are missing.
- $R$ is transitive, because it has no chain of three different elements.
~ The chain $2 \,R\, 1 \,R\, 2$ requires $(2, 2) \in R$, which is not true. Transitivity also applies to chains that return.
+ $R$ is symmetric, but it is not reflexive.
- $R$ is antisymmetric, because it is not reflexive.
~ Antisymmetry has nothing to do with reflexivity. Here it fails, because both pairs $(1, 2)$ and $(2, 1)$ are in $R$.
> The reverse of every pair is in $R$, so it is symmetric. But it is not reflexive, because $(2, 2)$ and $(3, 3)$ are missing.

? What do you have to prove when you prove the injectivity of a function $f$?
- $x_1 = x_2 \Rightarrow f(x_1) = f(x_2)$
~ This holds for every function, since every $x$ has one image. You have to prove the converse.
+ $f(x_1) = f(x_2) \Rightarrow x_1 = x_2$
- For every $y$ there exists $x$ with $f(x) = y$.
~ This is surjectivity: every element of the codomain is hit. Injectivity says that it is not hit twice.
> Injectivity: equal images mean equal originals; equivalently $x_1 \neq x_2 \Rightarrow f(x_1) \neq f(x_2)$.

? Which function is bijective?
- $f: \mathbb{R} \to \mathbb{R}$, $f(x) = x^2$
~ It is not injective, because $f(-1) = f(1)$, and it is not surjective, because $-1$ is not an image.
- $f: \mathbb{Z} \to \mathbb{Z}$, $f(x) = 2x$
~ It is injective, but the odd numbers are not images: $2x = 1$ has no integer solution.
+ $f: \mathbb{R} \to \mathbb{R}$, $f(x) = 3x - 5$
> The equation $3x - 5 = y$ has exactly one solution $x = \dfrac{y + 5}{3}$ for every $y \in \mathbb{R}$, so $f$ is injective and surjective.

? The relation “$a$ divides $b$” on $\{1, 2, 3, 4, 6, 12\}$ is
- an equivalence relation.
~ It is not symmetric: $2$ divides $4$, but $4$ does not divide $2$.
+ a partial order that is not linear.
- a linear order.
~ The numbers $4$ and $6$ are not comparable: neither divides the other.
> The relation is reflexive ($a \mid a$), antisymmetric (for natural numbers, from $a \mid b$ and $b \mid a$ it follows that $a = b$) and transitive, but it is not linear, because $4 \nmid 6$ and $6 \nmid 4$.

:::simboli
A | set (domain) | | | a relation on A is R ⊆ A × A
B | codomain of the function
R | relation
a | element of the set A (representative of the class [a])
x | element of a set
f | function (map)
x_1, x_2 | elements of the domain of the function f
y | element of the codomain
m, k | integers | | | 3 divides m if and only if m = 3k
q | quotient on division by 3 (by 5 in exam Task 1)
r | remainder on division by 3 (by 5 in exam Task 1) | r = x - 3q | | r ∈ {0, 1, 2}; on division by 5, r = x − 5q, r ∈ {0, 1, 2, 3, 4}
:::
