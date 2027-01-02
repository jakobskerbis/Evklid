---
izvirnik: fbbd3910652d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Somebody has eaten the last biscuit. Three brothers each say something different, and you know that exactly one of them lied. Who was it? All you need is orderly reasoning: what follows from what, and which possibility does not work out.

In competitions such as the Kangaroo and the Vega competition, puzzles like this nearly always appear. You will learn three tools: **assume and check**, the **table of all possibilities** and the **elimination grid**.

## Razlaga

**1. Statement.** A **statement** is a sentence that is either **true** or **false**. “Ljubljana is the capital of Slovenia” is a true statement. “$7$ is an even number” is a false statement. “Close the window!” is not a statement, because it is neither true nor false.

**2. Negation.** The **negation** of a statement is the statement that is true exactly when the original is false. The words “all”, “both” and “at least one” are where most people go wrong:

| Statement | Its negation |
|---|---|
| We are both knaves. | At least one of us is a knight. |
| Everybody came. | At least one person did not come. |
| At least one person lied. | Nobody lied. |
| Exactly one person is guilty. | The number of guilty people is $0$ or more than one. |

The negation of “We are both knaves” is **not** “We are both knights”. Between them there is also the possibility that one is a knight and one is a knave.

**3. Knights and knaves.** Two kinds of people live on an imaginary island. A **knight** always tells the truth. A **knave** always lies. The key rule: if the speaker is a knight, the statement is true; if the speaker is a knave, the statement is false.
:::premisli
Can anybody on the island say “I am a knave”? Why?
---
No. A knight would be lying, which a knight never does. A knave would be telling the truth. Whoever says this is not from the island.
:::

On the other hand, anybody can say “I am a knight”: a knight truthfully, a knave as a lie. On its own, such a statement tells us nothing.

**4. Tool 1: assume and check.** Choose one person and assume that this person is a knight. Work out everything that must then hold. If you reach a **contradiction** (something that is both true and not true), the assumption was wrong, so this person is a knave. Then check the other possibility too, because that one may also lead to a contradiction.

**5. Tool 2: the table of all possibilities.** Each person is a knight (K) or a knave (N). For two people there are four possibilities: KK, KN, NK, NN. For each row you check whether all the statements agree with the speakers' types. Suppose A says: “We are both knaves.”

| A | B | Is the statement “We are both knaves” true? | Consistent? |
|---|---|---|---|
| K | K | no | ✗ (a knight would be lying) |
| K | N | no | ✗ (a knight would be lying) |
| N | K | no | ✓ (a knave is lying) |
| N | N | yes | ✗ (a knave would be telling the truth) |

One row is left: A is a knave, B is a knight. The table is slow but reliable.

:::premisli
How many rows does the table have for $3$ people and how many for $4$? When is the table still worth the effort?
---
Each new person splits every row into two (K or N), so the number of rows doubles: $3$ people give $8$ rows, $4$ people $16$. With three people the table is still manageable. With more people, reason first and use the table only for the possibilities that are left.
:::

**6. Tool 3: the grid and elimination.** For “who has what” puzzles, draw a grid: people in the rows, objects in the columns. Turn each clue into a mark: ✗ means “no”, ✓ means “yes”. When you write ✓ in a cell, write ✗ everywhere else in the same row and the same column, because each person has exactly one object and each object has exactly one owner. If only one empty cell is left in a row or a column, it must be ✓.

Look out for **hidden clues**: “Cene and the dog's owner walk to school together” tells you that Cene does not have the dog, since he does not walk with himself.

In the **simulation below** (“Knights and knaves”) choose puzzle 2 and click the two people to change their type. Watch which statement gets the message “✗ contradiction”. Then turn on the table of all possibilities (there the letter V stands for a knight and O for a knave) and check that only one row is consistent.

## Rešeni primeri

### Example 1 (Kangaroo, easier)

On the island of knights and knaves you meet A and B. A says: “We are both knaves.” B says nothing. Who is who?

**Podatki:** people A and B; a knight always tells the truth, a knave always lies; A says: “We are both knaves.”
**Iščemo:** the type of person A and the type of person B

:::formula
Assume and check: if the speaker is a knight, the statement is true; if a knave, it is false.
:::

**Rešitev:**

1. Assume that A is a knight. Then the statement is true, so A is also a knave. This is a contradiction, so A is not a knight.
2. So A is a knave and A's statement is false.
3. The negation of “We are both knaves” is “At least one of us is a knight”. Since A is not a knight, B is the knight.
4. Answer: A is a knave, B is a knight.

### Example 2 (grid, medium)

Ana, Bor and Cene each have one pet: a dog, a cat and a parrot, all different. We know:
(1) The cat's owner is Ana's cousin.
(2) Bor does not have the dog.
(3) Cene and the dog's owner walk to school together every day.
(4) The parrot's owner is older than Cene.
Who has which pet?

**Podatki:** people Ana, Bor, Cene; pets dog, cat, parrot; each person has exactly one; clues (1)–(4)
**Iščemo:** the owner of each pet

:::formula
A person × pet grid; turn each clue into ✗ or ✓; when you write ✓, fill the row and the column with ✗.
:::

**Rešitev:**

1. From (1): Ana is not her own cousin, so she does not have the cat. Ana–cat: ✗.
2. From (2): Bor–dog: ✗.
3. From (3): Cene does not walk with himself, so he does not have the dog. Cene–dog: ✗.
4. In the “dog” column only one empty cell is left, so Ana has the dog. Ana–dog: ✓, Ana–parrot: ✗.
5. From (4): Cene is not older than himself, so he does not have the parrot. Cene–parrot: ✗, so Cene–cat: ✓.
6. The parrot is left for Bor. No clue is broken.

| | dog | cat | parrot |
|---|---|---|---|
| Ana | ✓ | ✗ | ✗ |
| Bor | ✗ | ✗ | ✓ |
| Cene | ✗ | ✓ | ✗ |

7. Answer: Ana has the dog, Bor the parrot, Cene the cat.

### Example 3 (exactly one tells the truth, harder)

One of four children broke the vase. Jan says: “Kaja broke it.” Kaja says: “Nina broke it.” Luka says: “I didn't break it.” Nina says: “Kaja is lying.” Exactly one of the four statements is true. Who broke the vase?

**Podatki:** four children, exactly one is guilty; four statements; exactly one is true
**Iščemo:** who is guilty

:::formula
Find a pair of statements of which exactly one is always true; then all the other statements are false.
:::

**Rešitev:**

1. Nina says that Kaja is lying. If Kaja's statement is true, Nina's is false; if Kaja's is false, Nina's is true. So between the two of them there is always **exactly one** true statement.
2. Only one statement is true, and it is Kaja's or Nina's. So Jan's and Luka's statements are false.
3. Luka's statement “I didn't break it” is false, so Luka broke the vase.
4. We check: Jan (“Kaja”) lies, Kaja (“Nina”) lies, Luka lies, Nina (“Kaja is lying”) tells the truth. Exactly one statement is true.
5. A check with a table:

| Guilty | True statements | Number | Fits? |
|---|---|---|---|
| Jan | Luka, Nina | $2$ | ✗ |
| Kaja | Jan, Luka, Nina | $3$ | ✗ |
| Luka | Nina | $1$ | ✓ |
| Nina | Kaja, Luka | $2$ | ✗ |

6. Answer: Luka broke the vase.

### Example 4: your turn

You meet A, B and C. A says: “There is exactly one knight among the three of us.” B says: “A is a knave.” C says: “B and I are of the same type.” Who is who?

**Podatki:** people A, B, C; a knight always tells the truth, a knave always lies; three statements
**Iščemo:** the type of each person

:::formula
For the statement “X and I are of the same type”, check both possibilities for the speaker.
:::

**Rešitev:**

1. C's statement: if C is a knight, B and C are of the same type, so B is a knight. If C is a knave, the statement is false, so B and C are of different types, and again B is a knight. In both cases **B is a knight**.
2. B tells the truth, so **A is a knave**.
3. A lies, so the number of knights is **not** $1$. Carry on yourself: what does this tell you about C?

:::premisli
What is C, and what is the final answer?
---
B is already certain to be a knight. If C were a knave, there would be exactly one knight and A would be telling the truth, which is impossible. So C is a knight. Answer: A is a knave, B and C are knights. Check: there are $2$ knights, so A really is lying; B tells the truth about A; C tells the truth, because B and C are both knights.
:::

## Pogoste napake

- **The wrong negation of “both” or “all”.** A student thinks: “A knave says ‘We are both knaves’, so we are both knights.” Wrong, because the negation is “at least one is a knight”, which also allows one knight and one knave. Correction: the negation of “all are …” is “at least one is not …”.
- **Thinking that “I am a knight” proves the speaker is a knight.** A knave can say this too, because a knave lies. Correction: a statement that anybody can make tells us nothing. Look for statements about other people.
- **Stopping at the first consistent possibility.** There may be more than one solution, or the first possibility breaks a statement you have not checked. Correction: check *all* the statements and show that the other possibilities are contradictory.
- **Confusing “exactly one” and “at least one”.** “Exactly one is lying” means that all the others tell the truth; “at least one” allows more liars. Correction: underline these words and write them in the given data.
- **A forgotten ✗ in the grid.** A student writes ✓ but does not cross out the column, and gives the same pet to two people. Correction: every ✓ is followed at once by ✗ in the same row and column.

## Povzetek

- A statement is true or false. A knight always tells the truth, a knave always lies.
- Negation: “all/both” → “at least one is not”; “at least one” → “none”.
- Nobody can say “I am a knave”; “I am a knight” tells us nothing.
- Assume and check: a contradiction rules out the assumption. Check both possibilities.
- The table of all possibilities: $n$ people give $2 \cdot 2 \cdots 2$ ($n$ times) rows; for $3$ people $8$.
- The “who has what” grid: ✓ in a cell means ✗ in the rest of the row and column; look out for hidden clues.
- “Exactly one tells the truth”: find a pair of opposite statements.

## Drugače: Na sliki

Draw your reasoning as a **tree**. Two branches grow from the root: “A is a knight” and “A is a knave”. On each branch write what follows from it. A branch that leads to a contradiction is cut off (cross it out with ✗).

```
            A?
          /    \
     A = K      A = N
       |          |
  “both N” true  “both N” false
       |          |
  A = N ✗      B = K ✓
```

What remains is the branch that is not cut off. For three people the tree has $8$ leaves, but you cut off many branches early.

## Drugače: Korak za korakom s številkami

1. **Underline** “exactly”, “at least”, “all”, “none”.
2. **Write down the data** briefly: “Bor ≠ dog”.
3. **Choose a tool:** knights and knaves → assume and check; “who has what” → grid; up to $8$ possibilities → table.
4. **Start with the strongest statement**, the one that tells you the most.
5. **Check the solution** against all the statements.

## Drugače: Bolj natančno

The negation of “$p$ and $q$” is “not $p$ or not $q$”; the negation of “$p$ or $q$” is “not $p$ and not $q$”. So a knave who says “A and B are knights” tells us only that at least one of them is **not** a knight.

A useful trick: if somebody says “X and I are of the same type”, X is certainly a knight, no matter who is speaking. We showed this in example 4.

## Preveri se

? What is true of a knave on the island of knights and knaves?
- Sometimes lies, sometimes tells the truth.
~ That would be an “ordinary person”. A knave *always* lies, and that is why we can draw conclusions from a knave's statements.
+ Every statement a knave makes is false.
- Lies only when talking about himself.
~ A knave lies about everything, including other people and the world.
> A knave always lies, so every statement a knave makes is false, while a knight always tells the truth.

? Which statement is the negation of “All the students came”?
- “No student came.”
~ That is too much. For “all came” to be false, it is enough that a single student is missing.
- “At least one student came.”
~ This is not the opposite: this statement can be true at the same time as “all came”.
+ “At least one student did not come.”
> The statement “all came” is false exactly when at least one student is missing.

? A person from the island says: “I am a knight.” What can you conclude?
- The person is a knight.
~ A knave would say this too, as a lie. The statement does not prove it.
- The person is a knave.
~ A knight can say this truthfully, so the person is not necessarily a knave.
+ We cannot conclude anything from this statement.
> A knight says this truthfully, a knave as a lie. Anybody can make this statement, so it does not rule out any possibility.

? A says: “B is a knave.” B says: “A and I are of the same type.” Who is who?
- Both are knights.
~ If A were a knight, B really would be a knave, not a knight. Check each statement separately.
+ A is a knight, B is a knave.
- A is a knave, B is a knight.
~ Then B would be telling the truth, so they would be of the same type. But they are different: a contradiction.
> If A is a knight, B is a knave and B lies by saying that they are of the same type. Everything agrees. If A is a knave, B is a knight, but then they would be of the same type, which is not true.

? One of the brothers Jure, Miha and Tine ate the cake. Jure: “It wasn't me.” Miha: “It was Jure.” Tine: “It was Miha.” Exactly one is lying. Who ate the cake?
- Jure
~ Then Jure and Tine would be lying, so two, not exactly one.
+ Miha
- Tine
~ Then Miha and Tine would be lying. “Exactly one” means that the others tell the truth.
> If it was Miha: Jure tells the truth, Miha lies, Tine tells the truth. Exactly one is lying. With either of the other two, two would be lying.

:::simboli
n | the number of people in the puzzle | | | the table of all possibilities has $2^n$ rows
p, q | two statements | | | each is true or false
:::
