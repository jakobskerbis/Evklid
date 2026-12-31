---
izvirnik: 3dfc48c164bd
naslov: Presek in unija intervalov
simulacija: neenacba
moznosti: {"mode": "intervali"}
trajanje: 1:32
avtor: AI
stanje: pregledano
---

## 0:00

The interval $A = [-2, 3)$ contains $-2$ but not the number $3$. The interval $B = [1, 5]$ contains both endpoints. The intersection $A \cap B = [1, 3)$ is the numbers that are in both intervals at once.

- set: A from = -2
- set: A to = 3
- set: B from = 1
- set: B to = 5
- click: ∩

## 0:14

The union is the numbers that are in at least one interval: $A \cup B = [-2, 5]$. The endpoint $5$ is included because $B$ contains it.

- click: ∪

## 0:26

Move the start of $B$ to $4$: $B = [4, 5]$. The intervals do not overlap, so the union splits into two parts, $[-2, 3) \cup [4, 5]$.

- set: B from = 4

## 0:39

The intersection is now the empty set, $A \cap B = \emptyset$: the intervals have no number in common.

- click: ∩

## 0:50

Move the start of $B$ to $3$. The intervals touch at the point $3$, but the intersection is still $\emptyset$: the number $3$ is in $B$ but not in $A$ (round bracket).

- set: B from = 3

## 1:03

The union, however, is a single interval again, $A \cup B = [-2, 5]$, because the interval $B$ fills the gap at $3$.

- click: ∪

## 1:15

Rule: draw both intervals on the same number line. The intersection is the part covered by both, the union everything covered by at least one. For each endpoint, check whether the interval it comes from contains it.
