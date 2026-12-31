---
izvirnik: 5eccc6e5d6ca
naslov: Operacije z množicami v Vennovem diagramu
simulacija: venn
trajanje: 1:44
avtor: AI
stanje: pregledano
---

## 0:00

The universal set is $\mathcal{U} = \{1, 2, \dots, 20\}$. Let $A$ be the set of even numbers and $B$ the set of numbers divisible by $3$. The intersection $A \cap B = \{6, 12, 18\}$ is the common part of the two circles.

- set: A = even
- set: B = three
- click: ∩

## 0:14

The union $A \cup B$ covers both circles: the numbers that are in $A$ or in $B$. There are $10$ even numbers and $6$ divisible by $3$, but you count the intersection only once: $|A \cup B| = 10 + 6 - 3 = 13$.

- click: ∪

## 0:27

The difference $A \setminus B = \{2, 4, 8, 10, 14, 16, 20\}$ is the part of circle $A$ outside circle $B$: the even numbers that are not divisible by $3$.

- click: A∖B

## 0:39

Swap the order: $B \setminus A = \{3, 9, 15\}$. Notice that this is a different part of the diagram, so the difference is not commutative.

- click: B∖A

## 0:51

The complement $A^c$ is all the numbers in $\mathcal{U}$ that are not in $A$. These are the odd numbers from $1$ to $19$, and there are $10$ of them.

- click: Aᶜ

## 1:03

For $B$ choose the odd numbers. There is no number in the common part of the circles, so the intersection is empty: $A \cap B = \emptyset$. The sets are disjoint.

- set: B = odd
- click: ∩

## 1:16

The union of the even and the odd numbers is the whole of $\mathcal{U}$: $|A \cup B| = 10 + 10 - 0 = 20$. For disjoint sets we simply add the cardinalities.

- click: ∪

## 1:29

Rule: the intersection is in both sets, the union in at least one, the difference $A \setminus B$ in $A$ and not in $B$, the complement in $\mathcal{U}$ and not in $A$. The cardinality of the union is $|A| + |B| - |A \cap B|$.
