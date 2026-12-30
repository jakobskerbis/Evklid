---
izvirnik: cf48b21ee75c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First a puzzle. Four boxes of tiles are delivered to a building site. Each has two labels: one side of the box states the room, the opposite side the type of tile. The site manager has set a rule:

> If a box is for the bathroom, it contains non-slip tiles.

The boxes stand so that you can see only one label on each:

1. “bathroom”
2. “living room”
3. “non-slip”
4. “smooth”

Which boxes do you have to turn round to check whether the supplier followed the rule? Do not turn any box unnecessarily. Write down your answer before you read on.

Most people get this wrong, because the words “if”, “or” and “not” are loose in everyday language. Logic defines them precisely. With it you can correctly read theorems in mathematics, as well as rules, instructions and contracts.

## Razlaga

**1. Statements.** A statement is a sentence of which we can say that it is **true** (T) or **false** (F), never both at once. “A brick is made of fired clay” is a true statement. “$2 + 3 = 6$” is a false statement. “Bring the tape measure!” and “Is the mortar dry yet?” are not statements: a command and a question are neither true nor false. We denote statements by capital letters $A$, $B$, $C$.

*Preveri:* is “Every triangle has four angles.” a statement? (Yes, a false statement.)

**2. Negation.** The negation of a statement $A$ is the statement “it is not true that $A$”. We write $\neg A$ and read it as “not $A$”. The negation always has the opposite value to $A$.

Be careful with the word “all”. For the statement “All the screws are galvanised” to fail, a single non-galvanised screw is enough. Its negation is therefore “At least one screw is not galvanised”.

*Preveri:* what is the negation of the statement “The board is shorter than $2\,\text{m}$”? (“The board is not shorter than $2\,\text{m}$”, so it is $2\,\text{m}$ long or more.)

**3. Conjunction.** With the connective “and” we form a **conjunction** $A \wedge B$. It is true only when **both** statements are true. A bricklayer may plaster if “the wall is dry and it is at least $5\,^\circ\text{C}$ outside”; without one of the conditions he may not.

**4. Disjunction.** With the connective “or” we form a **disjunction** $A \vee B$. It is true when **at least one** statement is true, including when both are true (inclusive “or”). The instruction “Cut the tile with a tile cutter or with a grinder” does not forbid you to use both.

We write both connectives in a **truth table**, in which each row is one possibility for $A$ and $B$:

| $A$ | $B$ | $A \wedge B$ | $A \vee B$ |
|---|---|---|---|
| T | T | T | T |
| T | F | F | T |
| F | T | F | T |
| F | F | F | F |

*Preveri:* the statement $A$ is true, $B$ is false. What is $A \vee B$? (True, because at least one is true.)

**5. Implication.** The sentence “if $A$, then $B$” is an **implication** $A \Rightarrow B$. We call the statement $A$ the **hypothesis** and the statement $B$ the **conclusion**. An implication is like a promise: “If it is dry tomorrow, we will pour the concrete.” You break the promise only if it is dry tomorrow and you do not pour the concrete. If it rains, you cannot break it, whatever you do. So:

> The implication $A \Rightarrow B$ is false only when $A$ is true and $B$ is false. In all the other rows it is true.

**6. Equivalence.** The sentence “$A$ if and only if $B$” is an **equivalence** $A \Leftrightarrow B$. It is true when $A$ and $B$ have the **same** value (both T or both F).

| $A$ | $B$ | $A \Rightarrow B$ | $A \Leftrightarrow B$ |
|---|---|---|---|
| T | T | T | T |
| T | F | F | F |
| F | T | T | F |
| F | F | T | T |

:::premisli
Now solve the puzzle from the beginning. The rule is $A \Rightarrow B$, where $A$ is “the box is for the bathroom” and $B$ is “the tiles are non-slip”. Which boxes do you have to turn round, and why not the others?
---
You turn round boxes 1 (“bathroom”) and 4 (“smooth”). The rule is broken only by a bathroom box with smooth tiles ($A$ = T, $B$ = F). This is possible only for these two boxes. Box 2 has $A$ = F and box 3 has $B$ = T: there the implication is true whatever is on the other side.
:::

**7. Compound statements.** We can chain connectives, for example $\neg A \vee B$. Brackets tell us the order; without them we first evaluate $\neg$, then $\wedge$, after it $\vee$, then $\Rightarrow$ and finally $\Leftrightarrow$. So $\neg A \vee B$ means $(\neg A) \vee B$, not $\neg(A \vee B)$. We fill in a truth table column by column, from the inner parts outwards.

How many rows do we need? Each statement has 2 possible values. For two statements there are $2 \cdot 2 = 4$ possibilities, for three $2^3 = 8$. For $n$ statements the number of rows is

$$2^n$$

*Preveri:* how many rows does the table of the statement $(A \vee B) \wedge \neg C$ have? (Three statements, so 8.)

**8. Tautology.** A compound statement that is true in **all** the rows of the table is a **tautology**. An example is $A \vee \neg A$: “The board is straight or it is not straight.” A statement that is false in all the rows is a **contradiction**, for example $A \wedge \neg A$.

**9. Equivalent statements.** Two statements are **equivalent** if they have the same value in every row of the table. We write $\equiv$. Two important examples:

$$A \Rightarrow B \;\equiv\; \neg A \vee B$$

$$A \Rightarrow B \;\equiv\; \neg B \Rightarrow \neg A$$

We call the statement $\neg B \Rightarrow \neg A$ the **contrapositive** of the implication. The statement $B \Rightarrow A$ is the **converse** of the implication.

:::premisli
Predict before you check: is the converse $B \Rightarrow A$ equivalent to the implication $A \Rightarrow B$? Find the row that decides.
---
It is not equivalent. In the row $A$ = F, $B$ = T, $A \Rightarrow B$ is true but $B \Rightarrow A$ is false (the hypothesis $B$ is true, the conclusion $A$ is not). One different row is enough. Non-slip tiles can also go on a terrace, so “bathroom” does not follow from “non-slip”.
:::

In the simulation below, “Truth tables and equivalent statements”, choose $A \Rightarrow B$ for statement 1, and for statement 2 first $B \Rightarrow A$, then $\neg B \Rightarrow \neg A$. Notice in which rows the columns differ.

## Rešeni primeri

### Example 1: the value of compound statements

A carpenter is measuring a board. The statement $A$: “The board is $2\,\text{m}$ long.” is true, while the statement $B$: “The board is made of oak.” is false. Determine the value of the statements $A \wedge B$, $A \vee B$, $\neg A \Rightarrow B$ and $A \Leftrightarrow B$.

**Podatki:** $A$ = T, $B$ = F
**Iščemo:** the values of the statements $A \wedge B$, $A \vee B$, $\neg A \Rightarrow B$, $A \Leftrightarrow B$

:::formula
$A \wedge B$ is T only when both are T. $A \vee B$ is T when at least one is T. $X \Rightarrow Y$ is F only for $X$ = T, $Y$ = F. $A \Leftrightarrow B$ is T when both have the same value.
:::

**Rešitev:**

1. $A \wedge B$: one statement is F, so the conjunction is **F**.
2. $A \vee B$: $A$ is T, which is enough, so the disjunction is **T**.
3. $\neg A$ is F, because $A$ is true. An implication with a false hypothesis is always true, so $\neg A \Rightarrow B$ is **T**.
4. $A \Leftrightarrow B$: the values are different, so the equivalence is **F**.
5. Answer: $A \wedge B$ and $A \Leftrightarrow B$ are false, $A \vee B$ and $\neg A \Rightarrow B$ are true.

### Example 2: is the statement a tautology?

Is the statement $(A \wedge B) \Rightarrow A$ a tautology? Meaning: “If the wall is dry and level, then the wall is dry.”

**Podatki:** the statement $(A \wedge B) \Rightarrow A$ with two statements $A$ and $B$
**Iščemo:** whether the statement is true in all the rows of the table

:::formula
The table has $2^2 = 4$ rows. $X \Rightarrow Y$ is F only for $X$ = T, $Y$ = F.
:::

**Rešitev:**

1. Two statements mean 4 rows: TT, TF, FT, FF.
2. First the inner part $A \wedge B$ (row by row T, F, F, F), then the implication with the conclusion $A$:

| $A$ | $B$ | $(A \wedge B) \Rightarrow A$ |
|---|---|---|
| T | T | T |
| T | F | T |
| F | T | T |
| F | F | T |

3. The hypothesis $A \wedge B$ is true only in the first row, and there the conclusion $A$ is true too. In the other rows the hypothesis is F, so the implication is T.
4. Answer: the last column has only T, so $(A \wedge B) \Rightarrow A$ is a tautology.

### Example 3: a rule on the building site

The site manager has put up a rule: “If it is below $5\,^\circ\text{C}$ outside, we do not pour concrete.” A colleague says: “So: if we do not pour concrete, it is below $5\,^\circ\text{C}$ outside.” Is the colleague's sentence equivalent to the rule? Which sentence really is equivalent to the rule?

**Podatki:** $A$: “it is below $5\,^\circ\text{C}$ outside”, $B$: “we pour concrete”; the rule “if $A$, then not $B$”; the colleague “if not $B$, then $A$”
**Iščemo:** whether the sentences are equivalent, and a sentence equivalent to the rule

:::formula
$X \Rightarrow Y \;\equiv\; \neg Y \Rightarrow \neg X$ (contrapositive). The converse $Y \Rightarrow X$ is in general not equivalent.
:::

**Rešitev:**

1. We write it in symbols. The rule is $A \Rightarrow \neg B$. The colleague claims $\neg B \Rightarrow A$, which is the converse of the rule.
2. We look for a row in which they differ. Let us take $A$ = F and $B$ = F: it is warm, but we do not pour concrete because it is raining. Then $\neg B$ = T.
3. The rule $A \Rightarrow \neg B$ has the hypothesis F, so it is true.
4. The colleague's sentence $\neg B \Rightarrow A$ has the hypothesis T and the conclusion F, so it is false. So the sentences are not equivalent.
5. The contrapositive is equivalent: $\neg(\neg B) \Rightarrow \neg A$, that is, $B \Rightarrow \neg A$.
6. Answer: the colleague is wrong. The sentence equivalent to the rule is “If we pour concrete, it is not below $5\,^\circ\text{C}$ outside.”

### Example 4: now it's your turn

A bricklayer says: “It is not true that the wall is dry and level.” Does this mean the same as “The wall is not dry or the wall is not level”? Check whether $\neg(A \wedge B) \equiv \neg A \vee \neg B$ holds.

**Podatki:** $A$: “the wall is dry”, $B$: “the wall is level”; the statements $\neg(A \wedge B)$ and $\neg A \vee \neg B$
**Iščemo:** whether the statements have the same value in all the rows

:::formula
The statements are equivalent if their columns agree in all $2^2 = 4$ rows.
:::

**Rešitev:**

1. $A \wedge B$ is T only in the row TT. Negation reverses the values, so in the rows TT, TF, FT, FF $\neg(A \wedge B)$ has the values F, T, T, T.
2. For the second statement you need $\neg A$ and $\neg B$. In the row TT both are F, so $\neg A \vee \neg B$ is F there.
3. Fill in the rows TF, FT and FF as well and compare the columns.

:::premisli
What values does $\neg A \vee \neg B$ have in the rows TF, FT and FF? Are the statements equivalent?
---
In the row TF $\neg B$ = T, in FT $\neg A$ = T, in FF both are T. So the disjunction is T in all three rows. The column is F, T, T, T, the same as for $\neg(A \wedge B)$. The statements are equivalent. This is one of **De Morgan's laws**: the negation of a conjunction is the disjunction of the negations.
:::

## Pogoste napake

- **You negate “all” with “none”.** To break “All the screws are galvanised” one screw is enough. The negation is “At least one screw is not galvanised”, not “No screw is galvanised”.
- **You understand “or” as exclusive.** You think that $A \vee B$ is false when both are true. In mathematics “or” is inclusive: it is false only for $A$ = F, $B$ = F.
- **An implication with a false hypothesis is “false”.** When the hypothesis does not hold, you do not break the promise, so the implication is true.
- **The converse is the same as the implication.** From “if $A$, then $B$” it does not follow that “if $B$, then $A$”. Only the contrapositive $\neg B \Rightarrow \neg A$ is equivalent.
- **You “distribute” the negation without changing the connective.** $\neg(A \wedge B)$ is not $\neg A \wedge \neg B$. Under negation “and” is replaced by “or”: $\neg(A \wedge B) \equiv \neg A \vee \neg B$.

## Povzetek

A **statement** is a sentence that is true (T) or false (F). A truth table for $n$ statements has $2^n$ rows; for two:

| $A$, $B$ | T T | T F | F T | F F |
|:-:|:-:|:-:|:-:|:-:|
| $\neg A$ | F | F | T | T |
| $A \wedge B$ | T | F | F | F |
| $A \vee B$ | T | T | T | F |
| $A \Rightarrow B$ | T | F | T | T |
| $A \Leftrightarrow B$ | T | F | F | T |

- “Or” is inclusive: $A \vee B$ is T also when both are T.
- $A \Rightarrow B$ is F only when $A$ = T and $B$ = F.
- A **tautology** is true in all the rows, e.g. $A \vee \neg A$.
- A **contradiction** is false in all the rows, e.g. $A \wedge \neg A$.

**Equivalent statements** ($\equiv$) have the same value in all the rows:

$$(A \Rightarrow B) \equiv (\neg B \Rightarrow \neg A) \equiv (\neg A \vee B)$$

But the converse $B \Rightarrow A$ is **not** equivalent to $A \Rightarrow B$.

**De Morgan:**

$$\neg(A \wedge B) \equiv \neg A \vee \neg B$$

$$\neg(A \vee B) \equiv \neg A \wedge \neg B$$

## Ponovitev

**Formule**
- $A \wedge B$ is T only when both are T (learn by heart)
- $A \vee B$ is F only when both are F (inclusive “or”) (learn by heart)
- $A \Rightarrow B$ is F only for $A$ = T, $B$ = F (learn by heart)
- $A \Leftrightarrow B$ is T when both have the same value (learn by heart)
- $A \Rightarrow B \equiv \neg B \Rightarrow \neg A \equiv \neg A \vee B$ (learn by heart)
- $\neg(A \wedge B) \equiv \neg A \vee \neg B$, $\neg(A \vee B) \equiv \neg A \wedge \neg B$ (learn by heart)

**Postopek**
1. For $n$ statements write a table with $2^n$ rows.
2. Add a column for each partial expression, from the inner brackets outwards.
3. Fill in the columns by the rules of the connectives.
4. All T: tautology; all F: contradiction; equal columns: equivalent statements.

**Pazi na**
- The negation of “all are” is “at least one is not”, not “none is”.
- An implication with a false hypothesis is true.
- The converse $B \Rightarrow A$ is not equivalent to $A \Rightarrow B$; only the contrapositive is equivalent.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

The statements $A$ and $C$ are false, while the statement $B$ is true. Determine the truth value of the statement $\neg A \wedge B \Rightarrow C \vee \neg B$.

**Rešitev:**

1. By the order of operations (first $\neg$, then $\wedge$, $\vee$ and only then $\Rightarrow$) we read the statement as $(\neg A \wedge B) \Rightarrow (C \vee \neg B)$.
2. The hypothesis: $\neg A$ is T and $B$ is T, so $\neg A \wedge B$ is true (T).
3. The conclusion: $C$ is F and $\neg B$ is F, so $C \vee \neg B$ is false (F).
4. An implication with a true hypothesis and a false conclusion is false.
5. Answer: the statement $\neg A \wedge B \Rightarrow C \vee \neg B$ is false (F).

**Točkovanje:** 1 mark for correctly placed brackets (order of operations), 1 mark for the values of the hypothesis (T) and the conclusion (F), 1 mark for the final value F.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

Let $A$ and $B$ be any two statements.

a) Draw up a truth table for the statements $\neg(A \Rightarrow B)$ and $A \wedge \neg B$. (2 marks)
b) Are the statements from a) equivalent? Justify your answer. (1 mark)
c) Let $A$ be the statement “A strong wind is blowing” and $B$ the statement “The ferry stays in the harbour”. Write in words the statement $A \Rightarrow B$ and its negation, without using the words “it is not true that” in the negation. (2 marks)
d) Is the statement $(A \Rightarrow B) \vee (B \Rightarrow A)$ a tautology? Justify your answer. (2 marks)

**Rešitev:**

1. a) The table has $2^2 = 4$ rows. The implication $A \Rightarrow B$ is false only in the row $A$ = T, $B$ = F (row by row T, F, T, T), so $\neg(A \Rightarrow B)$ is true only in that row. The negation $\neg B$ is, row by row, F, T, F, T, so $A \wedge \neg B$ is true only for $A$ = T, $B$ = F:

| $A$, $B$ | $\neg(A \Rightarrow B)$ | $A \wedge \neg B$ |
|---|---|---|
| TT | F | F |
| TF | T | T |
| FT | F | F |
| FF | F | F |

2. b) The columns of the statements $\neg(A \Rightarrow B)$ and $A \wedge \neg B$ agree in all four rows (F, T, F, F), so the statements are equivalent: $\neg(A \Rightarrow B) \equiv A \wedge \neg B$.
3. c) The implication $A \Rightarrow B$: “If a strong wind is blowing, the ferry stays in the harbour.”
4. c) By b) the negation is equivalent to the statement $A \wedge \neg B$: “A strong wind is blowing and the ferry does not stay in the harbour.”
5. d) We draw up a table of both implications:

| $A$ | $B$ | $A \Rightarrow B$ | $B \Rightarrow A$ |
|---|---|---|---|
| T | T | T | T |
| T | F | F | T |
| F | T | T | F |
| F | F | T | T |

6. d) In every row at least one of the two implications is true, so the disjunction $(A \Rightarrow B) \vee (B \Rightarrow A)$ is true in all four rows (T, T, T, T) and is a tautology. Reason: $A \Rightarrow B$ is false only for $A$ = T and $B$ = F, and then $B \Rightarrow A$ is true.
7. Answer: the statements $\neg(A \Rightarrow B)$ and $A \wedge \neg B$ are equivalent; the negation is “A strong wind is blowing and the ferry does not stay in the harbour”; the statement $(A \Rightarrow B) \vee (B \Rightarrow A)$ is a tautology.

**Točkovanje:** a) 1 mark for the column $\neg(A \Rightarrow B)$, 1 mark for the column $A \wedge \neg B$; b) 1 mark for the conclusion about equivalence with justification (agreement in all the rows); c) 1 mark for the implication in words, 1 mark for the correct negation; d) 1 mark for the values of both implications in all the rows or for reasoning about the only row in which $A \Rightarrow B$ is false, 1 mark for the conclusion that the statement is a tautology.

### Oral question 1

:::premisli
How many rows does the truth table of a compound statement with $n$ simple statements have? Justify your answer.
---
The truth table of a compound statement with $n$ simple statements has $2^n$ rows. Each simple statement can be true or false, so it has two possible values. Each new statement doubles the number of rows, since we take every combination so far once with the value T and once with the value F.
:::

### Oral question 2

:::premisli
What is a tautology? Give an example and explain how we check whether a statement is a tautology.
---
A tautology is a compound statement that is true for all the values of the simple statements it is made up of. An example is the statement $A \vee \neg A$, since either the statement $A$ or its negation is always true. We check a tautology with a truth table. In the column of the statement there are only T in all the rows. A statement that is false in all the rows is a contradiction, for example $A \wedge \neg A$.
:::

### Oral question 3

:::premisli
What are the converse and the contrapositive of the implication $A \Rightarrow B$? Which of them is equivalent to the implication?
---
The converse of the implication $A \Rightarrow B$ is the statement $B \Rightarrow A$, and the contrapositive is the statement $\neg B \Rightarrow \neg A$. The contrapositive is equivalent to the implication, since both are false only for $A$ = T and $B$ = F. The converse is not equivalent, because for $A$ = F and $B$ = T the implication $A \Rightarrow B$ is true while the converse $B \Rightarrow A$ is false. Indirect proof is based on the equivalence of an implication and its contrapositive.
:::

## Drugače: Na sliki

Imagine a workshop with a lamp and two switches. The switch $A$ is on when the statement $A$ is true, and the lamp is lit when the compound statement is true.

:::risba skica
opis: Two circuits with a source, a lamp and switches A and B. At the top the switches are connected in series, one after the other on the same wire: this is the conjunction A ∧ B. At the bottom they are connected in parallel, each on its own branch, and the branches join again before the lamp: this is the disjunction A ∨ B.
območje: 0; 0 .. 10; 7,4
enota: 30
napis: 0,3; 6,9 | in series: A ∧ B | desno | debelo
črta: 1,5; 5,5 -> 3; 5,5
pravokotnik: 3; 5 .. 4; 6
napis: 3,5; 5,5 | A | sredina
črta: 4; 5,5 -> 5,5; 5,5
pravokotnik: 5,5; 5 .. 6,5; 6
napis: 6; 5,5 | B | sredina
črta: 6,5; 5,5 -> 8,5; 5,5
napis: 1,5; 5,5 | source | levo
krog: 8,9; 5,5 | 0,4 | oranžna
napis: 8,9; 5 | lamp | pod
napis: 0,3; 3,9 | in parallel: A ∨ B | desno | debelo
črta: 1,5; 2 -> 3; 2
črta: 3; 1 -> 3; 3
črta: 3; 3 -> 4; 3
pravokotnik: 4; 2,5 .. 5; 3,5
napis: 4,5; 3 | A | sredina
črta: 5; 3 -> 6; 3
črta: 3; 1 -> 4; 1
pravokotnik: 4; 0,5 .. 5; 1,5
napis: 4,5; 1 | B | sredina
črta: 5; 1 -> 6; 1
črta: 6; 1 -> 6; 3
črta: 6; 2 -> 8,5; 2
napis: 1,5; 2 | source | levo
krog: 8,9; 2 | 0,4 | oranžna
napis: 8,9; 1,5 | lamp | pod
:::

- **In series:** the lamp is lit only if both switches are on. This is $A \wedge B$.
- **In parallel:** the lamp is lit if at least one switch is on, including both. This is $A \vee B$.
- **Negation** is a switch that works the wrong way round: when you turn it on, it breaks the current.

Draw an implication as a table with four cells and cross out only the cell “$A$ = T, $B$ = F”. In the puzzle you turn round exactly the boxes that could fall into this cell.

## Drugače: Bolj natančno

- **Open sentence.** The sentence “$x + 2 = 5$” is not a statement until you know what $x$ is: for $x = 3$ it is true, for $x = 4$ false.
- **All the connectives from three.** We can write an implication and an equivalence using only $\neg$, $\wedge$ and $\vee$: we have $A \Rightarrow B \equiv \neg A \vee B$ and $A \Leftrightarrow B \equiv (A \Rightarrow B) \wedge (B \Rightarrow A)$. So an equivalence is an implication in both directions.
- **Why the contrapositive.** We can also prove the theorem “if $A$, then $B$” by showing: if $B$ does not hold, then $A$ does not hold either. Indirect proof is based on this.

## Preveri se

? Which claim about the implication $A \Rightarrow B$ is true?
+ It is false only when $A$ is true and $B$ is false.
- It is false whenever $A$ is false.
~ With a false hypothesis you cannot break the implication, so it is then true.
- It is true only when $A$ and $B$ are both true.
~ This is a property of the conjunction $A \wedge B$, not of the implication.
- It is true only when $A$ and $B$ have the same value.
~ This is a property of the equivalence $A \Leftrightarrow B$. The implication is also true for $A$ = F, $B$ = T.
> An implication is like a promise: it is broken only if the hypothesis holds but the conclusion does not.

? (no calculator) How many rows does the truth table of the statement $(A \wedge B) \Rightarrow C$ have?
= 8 | 0
~ 6 | This is $2 \cdot 3$. Each statement doubles the number of rows, so you calculate $2^3$, not $2 \cdot 3$.
~ 3 | You counted only the statements. There are as many rows as there are combinations of values.
~ 4 | A table with two statements has four rows. Here there are three: $A$, $B$ and $C$.
> Three statements, each T or F: $2^3 = 8$ rows.

? Jure was checking whether $\neg(A \wedge B) \equiv \neg A \wedge \neg B$ holds. He wrote: “For $A$ = T and $B$ = T both statements are F, so they are equivalent.” Where is the mistake?
- There is no mistake, the statements really are equivalent.
~ A negation “distributed” without changing the connective does not give an equivalent statement. Correct is $\neg(A \wedge B) \equiv \neg A \vee \neg B$.
+ He checked only one row. For $A$ = T, $B$ = F, $\neg(A \wedge B)$ is true but $\neg A \wedge \neg B$ is false.
- For $A$ = T and $B$ = T, $\neg(A \wedge B)$ is true, not false.
~ $A \wedge B$ is true here, and the negation turns it into false. Jure calculated this row correctly.
> The columns of equivalent statements agree in all four rows. One different row already tells us that the statements are not equivalent.

? Compare the implication $A \Rightarrow B$ with its converse $B \Rightarrow A$ and with its contrapositive $\neg B \Rightarrow \neg A$. What is true?
- Only the converse $B \Rightarrow A$ is equivalent to the implication.
~ The converse differs in the row $A$ = F, $B$ = T: there $A \Rightarrow B$ is true but $B \Rightarrow A$ is not.
+ Only the contrapositive $\neg B \Rightarrow \neg A$ is equivalent to the implication.
- Both are equivalent to it.
~ The contrapositive is, but the converse is not: it differs in the row $A$ = F, $B$ = T.
- Neither is equivalent, because the letters are in a different order.
~ What decides is agreement of the columns in all the rows, not the order of the letters. For the contrapositive the columns agree.
> The contrapositive is false only for $B$ = F and $A$ = T, just like the implication. The converse, however, is false for $A$ = F, $B$ = T.

? A sign on the workshop door says: “If you work with a grinder, you wear safety goggles.” Who is breaking the rule?
- Tine, who is not grinding but is wearing goggles.
~ Tine is not grinding, so the hypothesis is false and he cannot break the rule. He is allowed to wear goggles.
- Ana, who is not grinding and has no goggles.
~ The hypothesis is false, so the implication is true. The rule applies only to those who are grinding.
+ Luka, who is grinding without goggles.
- Luka and Ana, because both are without goggles.
~ You are looking only at the conclusion. Ana is not grinding, so the hypothesis is false and she does not break the rule.
> An implication is false only for the hypothesis T and the conclusion F: Luka is grinding (T) and has no goggles (F).

? (no calculator) In how many rows of the truth table is the statement $(A \vee B) \Rightarrow C$ false?
= 3 | 0
~ 1 | You considered only the row $A$ = T, $B$ = T. The disjunction $A \vee B$ is true in three of the four combinations of $A$ and $B$.
~ 4 | These are all the rows with $C$ = F. For $A$ = F and $B$ = F the hypothesis is false, so the implication is true there.
~ 5 | This is the number of rows in which the statement is true. The question asks about the false ones.
> The implication is false only when the hypothesis $A \vee B$ is true (this is so in $3$ of the $4$ combinations of $A$ and $B$) and the conclusion $C$ is false. There are $3 \cdot 1 = 3$ such rows out of a total of $2^3 = 8$.

<<RACUN
vrednost: 2^2 | 4
vrednost: 2^3 | 8
>>

:::simboli
A, B, C | statement | | | true (T) or false (F)
X, Y | any (compound) statement | | | 
n | number of statements | | | the table has $2^n$ rows
:::
