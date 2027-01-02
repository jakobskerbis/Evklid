---
izvirnik: e7f207818ce2
naslov: Ko je vrstni red pomemben
simulacija: kombinatorika
moznosti: {"mode": "izbor"}
trajanje: 1:35
avtor: AI
stanje: pregledano
---

## 0:00

From the letters A, B, C, D we choose $2$, and it matters which one is first. We put one of the $4$ letters in the first place and one of the remaining $3$ in the second: there are $4 \cdot 3 = 12$ outcomes.

- set: n (all) = 4
- set: k (chosen) = 2

## 0:14

Find AB and BA in the first row: because “the order matters” is ticked, these are two different outcomes. These are variations without repetition, $V_4^2 = 12$.

## 0:26

Let's choose $3$ letters. Only $2$ letters are left for the third place, so there are $4 \cdot 3 \cdot 2 = 24$ outcomes.

- set: k (chosen) = 3

## 0:38

When we arrange all $4$ letters, we get permutations: $P_4 = 4! = 24$. Only one letter is left for the last place, so the number does not change.

- set: k (chosen) = 4

## 0:52

Let's take $5$ letters and choose $3$: there are $5 \cdot 4 \cdot 3 = 60$ variations. Find all the arrangements of the letters A, B and C in the list: you will find $3! = 6$ of them.

- set: n (all) = 5
- set: k (chosen) = 3

## 1:06

Let's untick “the order matters”. The six arrangements of the letters A, B, C are now a single selection ABC. The same happens with every selection, so only $\frac{60}{3!} = 10$ combinations are left.

- click: the order matters

## 1:20

Rule: $V_n^k = \frac{n!}{(n-k)!}$, and for $k = n$ we have $P_n = n!$. If the order does not matter, we count each selection $k!$ times, so $C_n^k = \frac{V_n^k}{k!}$.
