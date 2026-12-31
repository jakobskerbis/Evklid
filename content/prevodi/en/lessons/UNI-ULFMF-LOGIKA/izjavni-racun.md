---
izvirnik: 708b2558a0a6
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Mathematics, science and computer science are based on **inference**: from known facts we derive new ones. “If a number is divisible by $6$, it is divisible by $3$. The number $42$ is divisible by $6$. Therefore it is divisible by $3$.” Such an argument is valid because of its **form**, not because of its content: the argument “If a solution is acidic, litmus turns red. The solution is acidic. Therefore litmus turns red.” is equally valid.

**Propositional calculus** is the simplest part of mathematical logic. It strips sentences of their content and looks only at how they are built with the connectives *not*, *and*, *or*, *if … then* and *if and only if*. With it we:

- state precisely when a compound proposition is true (**truth tables**),
- recognise propositions that are always true, regardless of content (**tautologies**),
- check whether an argument is valid, and expose common invalid arguments,
- negate complicated statements correctly.

Propositional calculus is the basis for proofs in mathematics, for logic circuits in computers, for conditions in programs and for searching databases.

## Razlaga

**1. Propositions.** A **proposition** is a meaningful declarative sentence that is either true or false, but not both. Examples:

- “$7$ is a prime number.” is a true proposition.
- “$2 + 2 = 5$.” is a false proposition.
- “Is it raining?” and “Close the window!” are not propositions (a question and a command).
- “$x > 3$” is not a proposition until $x$ is specified; it is a **propositional form** (predicate), which is dealt with by predicate calculus.

We denote the truth value of a proposition by $1$ (true) or $0$ (false); in the literature you will also find $R$ and $N$ or $\top$ and $\bot$. Propositions that we do not break down any further are denoted by the letters $p, q, r, \dots$ and called **propositional variables**.

**2. Connectives.** From simple propositions we build compound ones:

- **negation** $\neg p$ (“not $p$”): true when $p$ is false,
- **conjunction** $p \wedge q$ (“$p$ and $q$”): true when both are true,
- **disjunction** $p \vee q$ (“$p$ or $q$”): true when at least one is true (**inclusive** or),
- **implication** $p \Rightarrow q$ (“if $p$, then $q$”): false only when $p$ is true and $q$ is false,
- **equivalence** $p \Leftrightarrow q$ (“$p$ if and only if $q$”): true when $p$ and $q$ have the same value.

| $p$ | $q$ | $\neg p$ | $p \wedge q$ | $p \vee q$ | $p \Rightarrow q$ | $p \Leftrightarrow q$ |
|---|---|---|---|---|---|---|
| $1$ | $1$ | $0$ | $1$ | $1$ | $1$ | $1$ |
| $1$ | $0$ | $0$ | $0$ | $1$ | $0$ | $0$ |
| $0$ | $1$ | $1$ | $0$ | $1$ | $1$ | $0$ |
| $0$ | $0$ | $1$ | $0$ | $0$ | $1$ | $1$ |

**About implication.** In $p \Rightarrow q$, $p$ is the **antecedent** (hypothesis) and $q$ is the **consequent** (conclusion). An implication is a promise: “if $p$ happens, $q$ will happen too”. It is broken only when $p$ holds but $q$ does not. If $p$ does not hold, the promise cannot be broken, so the implication is true (“If $2 + 2 = 5$, then I am the Pope” is a true proposition). An implication does not require a causal connection between $p$ and $q$.

We also read the implication $p \Rightarrow q$ as: “$p$ is a **sufficient** condition for $q$”, “$q$ is a **necessary** condition for $p$”, “$p$ only if $q$”. Also related to the implication are:

- the **converse** $q \Rightarrow p$ (not equivalent to $p \Rightarrow q$),
- the **contrapositive** $\neg q \Rightarrow \neg p$ (equivalent to $p \Rightarrow q$).

**3. Propositional formulas and tables.** A **propositional formula** is an expression made up of propositional variables, connectives and brackets, for example $(p \wedge \neg q) \Rightarrow r$. To save brackets, we agree on an order of **precedence**: $\neg$ binds most strongly, then $\wedge$, then $\vee$, then $\Rightarrow$ and finally $\Leftrightarrow$. So $\neg p \vee q \Rightarrow r$ means $((\neg p) \vee q) \Rightarrow r$. If in doubt, write the brackets.

A formula with $n$ variables has $2^n$ possible **truth assignments** (sets of values of the variables), so its truth table has $2^n$ rows. We fill in the table column by column, from the inner subformulas outwards.

**4. Tautologies and equivalent formulas.**

- A **tautology** is a formula that is true for all truth assignments, for example $p \vee \neg p$ (the law of excluded middle).
- A **contradiction** is a formula that is false for all truth assignments, for example $p \wedge \neg p$.
- A formula is **satisfiable** if it is true for at least one truth assignment.

The formulas $A$ and $B$ are **equivalent**, $A \sim B$ (also written $A \equiv B$), if they have the same value for all truth assignments, that is, if $A \Leftrightarrow B$ is a tautology. In derivations we may replace a formula by an equivalent one. The most important equivalences:

| name | equivalence |
|---|---|
| double negation | $\neg\neg p \sim p$ |
| De Morgan's laws | $\neg(p \wedge q) \sim \neg p \vee \neg q$, $\neg(p \vee q) \sim \neg p \wedge \neg q$ |
| distributivity | $p \wedge (q \vee r) \sim (p \wedge q) \vee (p \wedge r)$, $p \vee (q \wedge r) \sim (p \vee q) \wedge (p \vee r)$ |
| implication as a disjunction | $p \Rightarrow q \sim \neg p \vee q$ |
| negation of an implication | $\neg(p \Rightarrow q) \sim p \wedge \neg q$ |
| contraposition | $p \Rightarrow q \sim \neg q \Rightarrow \neg p$ |
| equivalence | $p \Leftrightarrow q \sim (p \Rightarrow q) \wedge (q \Rightarrow p)$ |
| absorption | $p \wedge (p \vee q) \sim p$, $p \vee (p \wedge q) \sim p$ |

Conjunction and disjunction are also commutative and associative.

**5. Inference.** An **argument** consists of **premises** $A_1, \dots, A_n$ and a **conclusion** $B$. An argument is **valid** (correct) if $B$ is true for every truth assignment for which all the premises are true. We write $A_1, \dots, A_n \models B$. Equivalently: an argument is valid if and only if the formula

$$(A_1 \wedge A_2 \wedge \dots \wedge A_n) \Rightarrow B$$

is a tautology. The validity of an argument does not tell us whether the premises are true; it only tells us that a true conclusion follows from true premises.

**Basic rules of inference:**

| name | premises | conclusion |
|---|---|---|
| modus ponens | $p \Rightarrow q$, $p$ | $q$ |
| modus tollens | $p \Rightarrow q$, $\neg q$ | $\neg p$ |
| hypothetical syllogism | $p \Rightarrow q$, $q \Rightarrow r$ | $p \Rightarrow r$ |
| disjunctive syllogism | $p \vee q$, $\neg p$ | $q$ |
| simplification | $p \wedge q$ | $p$ |
| conjunction introduction | $p$, $q$ | $p \wedge q$ |

**Two invalid arguments** that we often meet:

- **affirming the consequent**: from $p \Rightarrow q$ and $q$ we infer $p$,
- **denying the antecedent**: from $p \Rightarrow q$ and $\neg p$ we infer $\neg q$.

For both, the counterexample is the truth assignment $p = 0$, $q = 1$: the premises are true, but the conclusion is not.

**How to check an argument.** (1) With a truth table: look at all the rows in which all the premises are true, and check the conclusion. (2) **By looking for a counterexample**: assume that the premises are true and the conclusion false, and try to find a suitable truth assignment. If you arrive at a contradiction, the argument is valid. (3) With a chain of rules of inference and equivalences.

## Rešeni primeri

### Example 1 (easier)

Use a truth table to show that the formulas $p \Rightarrow q$ and $\neg p \vee q$ are equivalent.

**Podatki:** the formulas $A = p \Rightarrow q$ and $B = \neg p \vee q$, propositional variables $p$, $q$
**Iščemo:** whether $A$ and $B$ have the same value for all truth assignments

:::formula
$A \sim B$ if and only if the columns $A$ and $B$ of the truth table agree in all $2^n$ rows.
:::

**Rešitev:**

1. There are two variables, so the table has $2^2 = 4$ rows.
2. We fill in the columns $\neg p$, then $\neg p \vee q$ and $p \Rightarrow q$:

| $p$ | $q$ | $\neg p$ | $\neg p \vee q$ | $p \Rightarrow q$ |
|---|---|---|---|---|
| $1$ | $1$ | $0$ | $1$ | $1$ |
| $1$ | $0$ | $0$ | $0$ | $0$ |
| $0$ | $1$ | $1$ | $1$ | $1$ |
| $0$ | $0$ | $1$ | $1$ | $1$ |

3. The last two columns are the same in all four rows.
4. Answer: $p \Rightarrow q \sim \neg p \vee q$. An implication can always be replaced by a disjunction; from this it also follows that $\neg(p \Rightarrow q) \sim p \wedge \neg q$ (by De Morgan).

### Example 2

Is the formula $\big((p \Rightarrow q) \wedge (q \Rightarrow r)\big) \Rightarrow (p \Rightarrow r)$ a tautology? Answer without the full table, by looking for a counterexample.

**Podatki:** the formula $F = \big((p \Rightarrow q) \wedge (q \Rightarrow r)\big) \Rightarrow (p \Rightarrow r)$ with three variables $p$, $q$, $r$
**Iščemo:** whether $F$ is true for all $2^3 = 8$ truth assignments

:::formula
The implication $X \Rightarrow Y$ is false only for $X = 1$, $Y = 0$. The formula is a tautology if there is no truth assignment with $F = 0$.
:::

**Rešitev:**

1. Assume that $F = 0$ for some truth assignment. Then the antecedent is $(p \Rightarrow q) \wedge (q \Rightarrow r) = 1$ and the consequent is $p \Rightarrow r = 0$.
2. From $p \Rightarrow r = 0$ it follows that $p = 1$ and $r = 0$.
3. From the antecedent it follows that $p \Rightarrow q = 1$. Since $p = 1$, we must have $q = 1$.
4. From the antecedent it also follows that $q \Rightarrow r = 1$. Since $q = 1$, we must have $r = 1$.
5. This contradicts step 2 ($r = 0$). So there is no truth assignment with $F = 0$.
6. Answer: the formula is a tautology. This is why the hypothetical syllogism ($p \Rightarrow q$, $q \Rightarrow r \models p \Rightarrow r$) is a valid argument.

### Example 3 (harder)

The following findings hold in a laboratory. If the solution is acidic, blue litmus paper turns red. The paper did not turn red. If the solution is not acidic, it is neutral or basic. The solution is not basic. Can we validly infer that the solution is neutral?

**Podatki:** the propositions $k$: “the solution is acidic”, $r$: “the paper turns red”, $n$: “the solution is neutral”, $b$: “the solution is basic”; the premises $k \Rightarrow r$, $\neg r$, $\neg k \Rightarrow (n \vee b)$, $\neg b$
**Iščemo:** whether the argument $k \Rightarrow r,\ \neg r,\ \neg k \Rightarrow (n \vee b),\ \neg b \models n$ is valid

:::formula
Modus tollens: $p \Rightarrow q, \neg q \models \neg p$. Modus ponens: $p \Rightarrow q, p \models q$. Disjunctive syllogism: $p \vee q, \neg q \models p$.
:::

**Rešitev:**

1. From $k \Rightarrow r$ and $\neg r$, by modus tollens, it follows that $\neg k$: the solution is not acidic.
2. From $\neg k \Rightarrow (n \vee b)$ and $\neg k$, by modus ponens, it follows that $n \vee b$: the solution is neutral or basic.
3. From $n \vee b$ and $\neg b$, by the disjunctive syllogism, $n$ follows.
4. Check by looking for a counterexample: let all the premises be true and $n = 0$. From $\neg b$ we have $b = 0$, so $n \vee b = 0$. For $\neg k \Rightarrow (n \vee b)$ to be true, we must have $\neg k = 0$, so $k = 1$. Then from $k \Rightarrow r$ it follows that $r = 1$, which contradicts $\neg r$. There is no counterexample.
5. Answer: the argument is valid; the solution is neutral (only if all four premises are true, of course).

## Pogoste napake

- **Treating an implication as an equivalence.** From “If it is raining, the roads are wet” it does not follow that “If the roads are wet, it is raining” (a street-cleaning vehicle may have driven past). The converse is not equivalent to the original implication.
- **Affirming the consequent.** “If a substance is a metal, it conducts electric current. Graphite conducts electric current. Therefore graphite is a metal.” The argument is invalid, although both premises are true.
- **Wrong negation of a conjunction.** The negation of the proposition “The solution is acidic and warm” is not “The solution is not acidic and is not warm”, but “The solution is not acidic or is not warm” (De Morgan).
- **Wrong negation of an implication.** $\neg(p \Rightarrow q)$ is not $\neg p \Rightarrow \neg q$ and is not $p \Rightarrow \neg q$, but $p \wedge \neg q$. The negation of the proposition “If the solution is acidic, the paper turns red” is “The solution is acidic and the paper does not turn red”.
- **Exclusive or.** In everyday language “or” often means “one or the other, not both”. In logic $p \vee q$ is also true when both are true.
- **Thinking that a false antecedent gives a false implication.** For $p = 0$, $p \Rightarrow q$ is always true.
- **Incomplete table.** With three variables there are $8$ rows, not $6$. Write down the values systematically: the first column has four ones and four zeros, the second alternates in twos, the third alternates singly.

## Povzetek

- A proposition is true ($1$) or false ($0$). Connectives: $\neg$, $\wedge$, $\vee$, $\Rightarrow$, $\Leftrightarrow$.
- $p \Rightarrow q$ is false only for $p = 1$, $q = 0$; $p \Rightarrow q \sim \neg p \vee q \sim \neg q \Rightarrow \neg p$; the converse is not equivalent.
- The truth table of a formula with $n$ variables has $2^n$ rows.
- A tautology is always true, a contradiction always false; $A \sim B$ if $A \Leftrightarrow B$ is a tautology.
- De Morgan: $\neg(p \wedge q) \sim \neg p \vee \neg q$, $\neg(p \vee q) \sim \neg p \wedge \neg q$.
- The argument $A_1, \dots, A_n \models B$ is valid if $(A_1 \wedge \dots \wedge A_n) \Rightarrow B$ is a tautology. Valid: modus ponens, modus tollens, both syllogisms. Invalid: affirming the consequent, denying the antecedent.

## Za izpit

You must be able to state:
- the definition of a proposition and the truth tables of all five connectives; for implication also the converse, the contrapositive and the meaning of a necessary and a sufficient condition;
- the definitions of a tautology, a contradiction, a satisfiable formula and equivalence $A \sim B$;
- the equivalences from the table (De Morgan's laws, distributivity, implication as a disjunction, negation of an implication, contraposition, absorption) and the proof of each with a table;
- the definition of a valid argument $A_1, \dots, A_n \models B$ and the proof that an argument is valid if and only if $(A_1 \wedge \dots \wedge A_n) \Rightarrow B$ is a tautology;
- the basic rules of inference and both invalid arguments with the counterexample $p = 0$, $q = 1$;
- how to write the disjunctive normal form from a truth table and why the set $\{\neg, \wedge, \vee\}$ is complete.

### Task 1

You are given the formula $F = \big(p \Rightarrow (q \vee r)\big) \Leftrightarrow \big(\neg q \Rightarrow (r \wedge \neg p)\big)$. (a) Construct the truth table. (b) Is $F$ a tautology, a contradiction, a satisfiable formula? (c) Write down the disjunctive normal form of the formula $\neg F$ and from it derive a formula, as short as possible, equivalent to $F$.

**Rešitev:**

1. There are three variables, so the table has $2^3 = 8$ rows. Let us denote $L = p \Rightarrow (q \vee r)$ and $D = \neg q \Rightarrow (r \wedge \neg p)$.
2. We fill in the columns from the inner subformulas outwards:

| $p$ | $q$ | $r$ | $q \vee r$ | $L$ | $r \wedge \neg p$ | $D$ | $F$ |
|---|---|---|---|---|---|---|---|
| $1$ | $1$ | $1$ | $1$ | $1$ | $0$ | $1$ | $1$ |
| $1$ | $1$ | $0$ | $1$ | $1$ | $0$ | $1$ | $1$ |
| $1$ | $0$ | $1$ | $1$ | $1$ | $0$ | $0$ | $0$ |
| $1$ | $0$ | $0$ | $0$ | $0$ | $0$ | $0$ | $1$ |
| $0$ | $1$ | $1$ | $1$ | $1$ | $1$ | $1$ | $1$ |
| $0$ | $1$ | $0$ | $1$ | $1$ | $0$ | $1$ | $1$ |
| $0$ | $0$ | $1$ | $1$ | $1$ | $1$ | $1$ | $1$ |
| $0$ | $0$ | $0$ | $0$ | $1$ | $0$ | $0$ | $0$ |

3. $F$ is false in two rows ($1, 0, 1$ and $0, 0, 0$), so it is not a tautology. It is true in six rows, so it is not a contradiction and it is satisfiable.
4. The formula $\neg F$ is true in exactly these two rows. Its disjunctive normal form is $\neg F \sim (p \wedge \neg q \wedge r) \vee (\neg p \wedge \neg q \wedge \neg r)$.
5. By distributivity we take out $\neg q$: $\neg F \sim \neg q \wedge \big((p \wedge r) \vee (\neg p \wedge \neg r)\big)$. The bracket is true if and only if $p$ and $r$ have the same value, so $\neg F \sim \neg q \wedge (p \Leftrightarrow r)$.
6. We negate using De Morgan's laws and use double negation: $F \sim q \vee \neg(p \Leftrightarrow r)$.
7. Check: $q \vee \neg(p \Leftrightarrow r)$ is false exactly for $q = 0$ and $p = r$, which are the rows $1, 0, 1$ and $0, 0, 0$. This agrees with the table.
8. Answer: $F$ is not a tautology and not a contradiction, but it is satisfiable; $\neg F \sim (p \wedge \neg q \wedge r) \vee (\neg p \wedge \neg q \wedge \neg r)$ and $F \sim q \vee \neg(p \Leftrightarrow r)$.

### Task 2

You are given the premises $p \Rightarrow (q \vee r)$, $q \Rightarrow s$ and $\neg s$. (a) Justify whether we can validly infer $p \Rightarrow r$ from them. (b) Justify whether we can validly infer $r \Rightarrow p$ from them; if the argument is not valid, find all the counterexamples.

**Rešitev:**

1. (a) We look for a counterexample: let all the premises be true and the conclusion $p \Rightarrow r$ false. Then $p = 1$ and $r = 0$.
2. From $\neg s = 1$ it follows that $s = 0$. Since $q \Rightarrow s = 1$ and $s = 0$, we must have $q = 0$ (modus tollens).
3. Now $q \vee r = 0$ and $p = 1$, so $p \Rightarrow (q \vee r) = 0$. This contradicts the assumption that all the premises are true.
4. There is no counterexample; the argument $p \Rightarrow (q \vee r),\ q \Rightarrow s,\ \neg s \models p \Rightarrow r$ is valid.
5. (b) Again we look for a counterexample: the conclusion $r \Rightarrow p$ is false only for $r = 1$ and $p = 0$. As in step 2, the premises $\neg s$ and $q \Rightarrow s$ require $s = 0$ and $q = 0$.
6. We check the premises for the truth assignment $p = 0$, $q = 0$, $r = 1$, $s = 0$: $p \Rightarrow (q \vee r) = 1$, because $p = 0$; $q \Rightarrow s = 1$, because $q = 0$; $\neg s = 1$. They are all true, but the conclusion is not.
7. All four values were forced in step 5, so this is the only counterexample.
8. Answer: argument (a) is valid, argument (b) is not; the only counterexample is $p = 0$, $q = 0$, $r = 1$, $s = 0$. The conclusion of (b) is the converse of the conclusion of (a), and a converse is not equivalent to the original implication.

### Task 3

(a) State precisely what it means for a set of connectives to be complete, and justify that the set $\{\neg, \Rightarrow\}$ is complete. (b) Justify whether the set $\{\wedge, \vee\}$ is complete.

**Rešitev:**

1. A set of connectives is complete if for every truth table (every function $\{0, 1\}^n \to \{0, 1\}$) there is a formula with this table that uses only connectives from the set.
2. The set $\{\neg, \wedge, \vee\}$ is complete: we can write every table in disjunctive normal form. So it is sufficient to express $\wedge$ and $\vee$ with $\neg$ and $\Rightarrow$.
3. Disjunction: from $p \Rightarrow q \sim \neg p \vee q$, replacing $p$ by $\neg p$, we obtain the equivalence $p \vee q \sim \neg p \Rightarrow q$.
4. Conjunction: from $\neg(p \Rightarrow q) \sim p \wedge \neg q$, replacing $q$ by $\neg q$, we obtain the equivalence $p \wedge q \sim \neg(p \Rightarrow \neg q)$.
5. So in every formula with the connectives $\neg$, $\wedge$, $\vee$ we can replace the conjunctions and disjunctions by the equivalent formulas from steps 3 and 4. The set $\{\neg, \Rightarrow\}$ is complete.
6. (b) We claim: every formula built only from variables with the connectives $\wedge$ and $\vee$ (without constants) is true for the truth assignment in which all the variables have the value $1$. Proof by structural induction: the claim holds for a variable; if $A$ and $B$ are true for this truth assignment, then $A \wedge B$ and $A \vee B$ are also true.
7. The formula $\neg p$ is false for $p = 1$, so it is not equivalent to any formula with the connectives $\wedge$ and $\vee$.
8. Answer: the set $\{\neg, \Rightarrow\}$ is complete, because with it we can express $p \vee q \sim \neg p \Rightarrow q$ and $p \wedge q \sim \neg(p \Rightarrow \neg q)$; the set $\{\wedge, \vee\}$ is not complete, because with it we cannot express negation.

## Drugače: Na sliki

**Venn diagrams.** Let us draw a rectangle (all possible states of the world) and in it two circles $P$ and $Q$: circle $P$ contains the states in which $p$ is true. Then:

- $\neg p$ is everything outside circle $P$,
- $p \wedge q$ is the intersection of the circles,
- $p \vee q$ is the union of the circles,
- $p \Rightarrow q$ is everything except the part of $P$ that lies outside $Q$. The implication is true in all states if and only if circle $P$ lies entirely inside circle $Q$.

A tautology corresponds to the whole rectangle, a contradiction to the empty set. De Morgan's law in the picture: the exterior of a union is the intersection of the exteriors.

**Electric circuits.** A switch is closed ($1$) or open ($0$). Two switches **in series** conduct current when both are closed: this is $p \wedge q$. Two switches **in parallel** conduct when at least one is closed: $p \vee q$. This is the basis of logic gates in computer chips.

## Drugače: Uporaba v stroki

**Programming.** The condition `if (temperature > 30 && !airConditioning)` is a conjunction with a negation. Using De Morgan, a programmer rewrites the condition “it is not true that $a$ or $b$” as `!a && !b`.

**Searching databases.** A literature search engine understands `caffeine AND (tea OR coffee) NOT decaffeinated`. Without understanding the connectives we get too many or too few hits.

**Medical tests.** “If a patient has the disease, the test is positive” does not mean that every patient who tests positive is ill. False positive results are exactly the case in which the consequent is true but the antecedent is not.

**Rules and regulations.** “Entry is allowed only with safety glasses” means: entry $\Rightarrow$ glasses. Glasses are a necessary, not a sufficient, condition; wearing glasses does not necessarily mean that you are allowed to enter.

**Biology.** “All mammals have hair” is the implication “mammal $\Rightarrow$ hair”. The contrapositive “no hair $\Rightarrow$ not a mammal” is equally true; the converse “hair $\Rightarrow$ mammal”, however, is not necessarily true.

## Drugače: Korak za korakom s številkami

Verify the distributive law $p \wedge (q \vee r) \sim (p \wedge q) \vee (p \wedge r)$.

1. **Number of rows:** three variables, $2^3 = 8$ rows.
2. **Truth assignments:** $p$ has four ones, then four zeros; $q$ alternates in twos; $r$ alternates singly.
3. **Left-hand side:** first $q \vee r$, then the conjunction with $p$.
4. **Right-hand side:** $p \wedge q$, $p \wedge r$ and their disjunction.

| $p$ | $q$ | $r$ | $q \vee r$ | $p \wedge (q \vee r)$ | $p \wedge q$ | $p \wedge r$ | $(p \wedge q) \vee (p \wedge r)$ |
|---|---|---|---|---|---|---|---|
| $1$ | $1$ | $1$ | $1$ | $1$ | $1$ | $1$ | $1$ |
| $1$ | $1$ | $0$ | $1$ | $1$ | $1$ | $0$ | $1$ |
| $1$ | $0$ | $1$ | $1$ | $1$ | $0$ | $1$ | $1$ |
| $1$ | $0$ | $0$ | $0$ | $0$ | $0$ | $0$ | $0$ |
| $0$ | $1$ | $1$ | $1$ | $0$ | $0$ | $0$ | $0$ |
| $0$ | $1$ | $0$ | $1$ | $0$ | $0$ | $0$ | $0$ |
| $0$ | $0$ | $1$ | $1$ | $0$ | $0$ | $0$ | $0$ |
| $0$ | $0$ | $0$ | $0$ | $0$ | $0$ | $0$ | $0$ |

5. **Comparison:** the fifth and the last column agree in all eight rows, so the law holds.
6. **Remark:** both sides are true in exactly three rows: $p = 1$ and at least one of $q$, $r$ true.

## Drugače: Bolj natančno

**Syntax.** We define the set of propositional formulas inductively: (1) every propositional variable is a formula, and so are the constants $1$ and $0$; (2) if $A$ and $B$ are formulas, then $\neg A$, $(A \wedge B)$, $(A \vee B)$, $(A \Rightarrow B)$ and $(A \Leftrightarrow B)$ are also formulas; (3) there are no other formulas. We therefore prove properties of formulas by structural induction.

**Semantics.** A **truth assignment** is a map $v$ from the set of variables to $\{0, 1\}$. We extend it to all formulas by $v(\neg A) = 1 - v(A)$, $v(A \wedge B) = \min(v(A), v(B))$, $v(A \vee B) = \max(v(A), v(B))$, $v(A \Rightarrow B) = \max(1 - v(A), v(B))$, and $v(A \Leftrightarrow B) = 1$ if and only if $v(A) = v(B)$. A formula $B$ is a **logical consequence** of a set $\Gamma$, $\Gamma \models B$, if $v(B) = 1$ for every truth assignment $v$ for which all the formulas in $\Gamma$ are true.

**Proposition.** $A_1, \dots, A_n \models B$ if and only if $(A_1 \wedge \dots \wedge A_n) \Rightarrow B$ is a tautology.

*Proof.* The implication is false for a truth assignment $v$ if and only if $v(A_1 \wedge \dots \wedge A_n) = 1$ and $v(B) = 0$, that is, if and only if all the premises are true and the conclusion is false. So the implication is a tautology if and only if there is no such $v$, which is the definition of logical consequence. $\square$

**Complete sets of connectives and normal forms.** Every truth table (every function $\{0, 1\}^n \to \{0, 1\}$) belongs to some formula. For each row with the value $1$ we write the conjunction of the variables or their negations (for example $p \wedge \neg q \wedge r$ for the row $1, 0, 1$), then we join all these conjunctions by disjunction (if there is no such row, we take the contradiction $p \wedge \neg p$). We obtain the **disjunctive normal form** (DNF). Dually we obtain the **conjunctive normal form** (CNF). Therefore the set $\{\neg, \wedge, \vee\}$ is **complete**. Since $p \vee q \sim \neg(\neg p \wedge \neg q)$, $\{\neg, \wedge\}$ alone is already complete, and so is $\{\neg, \Rightarrow\}$. Even a single connective is complete, the **Sheffer stroke** $p \uparrow q \sim \neg(p \wedge q)$ (NAND), since $\neg p \sim p \uparrow p$ and $p \wedge q \sim (p \uparrow q) \uparrow (p \uparrow q)$.

**Methods of proof.** The valid arguments of propositional calculus are the foundation of mathematical proofs: a **direct** proof of $p \Rightarrow q$ (assume $p$, derive $q$), a proof by **contraposition** (assume $\neg q$, derive $\neg p$) and a proof by **contradiction** (from $\neg q$ and $p$ derive a contradiction), which is based on the tautology $\big((p \wedge \neg q) \Rightarrow (r \wedge \neg r)\big) \Rightarrow (p \Rightarrow q)$.

**Computational complexity.** We can always determine whether a formula is satisfiable with a table, but the table has $2^n$ rows. For $n = 50$ this is more than $10^{15}$ rows. The satisfiability problem (SAT) was the first known NP-complete problem; no efficient algorithm for it is known.

## Preveri se

? For which truth assignment is the implication $p \Rightarrow q$ false?
+ $p = 1$, $q = 0$
- $p = 0$, $q = 1$
~ The antecedent is false, so the promise is not broken: the implication is true.
- $p = 0$, $q = 0$
~ Here too the antecedent is false, so the implication is true.
- the implication is always true
~ For $p = 1$, $q = 0$ it is false; $p \Rightarrow q$ is not a tautology.
> An implication is like a promise: it is broken only when the antecedent holds but the consequent does not. For $p = 0$ the implication is true regardless of $q$.

? Which proposition is the negation of the proposition “The solution is acidic and warm”?
- The solution is not acidic and is not warm.
~ You negated each part, but you did not replace the connective “and” by “or”; this proposition is also false for an acidic and cold solution.
+ The solution is not acidic or is not warm.
- The solution is basic and cold.
~ This is only one of the cases in which the original proposition is false; the negation must cover all of them.
- If the solution is not acidic, it is not warm.
~ This is $\neg k \Rightarrow \neg t \sim k \vee \neg t$, which is also true for an acidic and warm solution.
> By De Morgan $\neg(p \wedge q) \sim \neg p \vee \neg q$. The proposition “it is not acidic and is not warm” is stronger: it also excludes the case in which the solution is acidic but cold.

? How many rows does the truth table of a formula with four propositional variables have?
- $8$
~ This is $2^3$, the table for three variables (or $2 \cdot 4$: the possibilities multiply, they do not add).
+ $16$
- $4$
~ This is the number of variables, or $2^2$; the number of rows is $2^n$, not $n$.
- $32$
~ This is $2^5$, the table for five variables.
> Each variable has two values, so the number of truth assignments is $2^4 = 16$.

? Which formula is a tautology?
- $(p \Rightarrow q) \Rightarrow (q \Rightarrow p)$
~ An implication and its converse are not equivalent: for $p = 0$, $q = 1$ the formula is false.
- $(p \vee q) \Rightarrow p$
~ For $p = 0$, $q = 1$ the disjunction is true, but $p$ is not.
+ $\big(p \wedge (p \Rightarrow q)\big) \Rightarrow q$
- $p \wedge \neg p$
~ This is a contradiction: false for all truth assignments.
> This is modus ponens: if $p$ and $p \Rightarrow q$ are true, $q$ must be true. The first two formulas are false for $p = 0$, $q = 1$; the last one is a contradiction.

:::simboli
A_1, A_2, A_n | premises of the argument
A | propositional formula
B | propositional formula | | | in an argument, the conclusion
n | number of propositional variables | | | the table has 2ⁿ rows; in Example 3 $n$ is the proposition “the solution is neutral”
X, Y | propositions in the implication X ⇒ Y | | | 1 true, 0 false
F | propositional formula being checked
p, q | propositional variables
:::
