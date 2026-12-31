---
izvirnik: 44039a4c4d60
naslov: Prištevamo ali množimo
simulacija: zaporedje
moznosti: {"mode": "ag"}
trajanje: 1:15
avtor: AI
stanje: pregledano
---

## 0:00

An arithmetic sequence with $a_1 = 1$ and $d = 2$: we add $2$ to each term. Notice that the points lie on a straight line.

- click: arithmetic
- set: a₁ = 1
- set: d (difference) = 2
- set: n (terms) = 8

## 0:12

The last point is at the height $15$: from the first to the eighth term there are $7$ steps, so $a_8 = 1 + 7 \cdot 2 = 15$. The sum of the first eight terms is $S_8 = 64$.

## 0:24

Now we multiply each term by $q = 2$. The points no longer lie on a straight line: the terms grow faster and faster.

- click: geometric
- set: q (ratio) = 2

## 0:36

The last two points are already above the edge of the graph. Again there are $7$ steps: $a_8 = 1 \cdot 2^7 = 128$ instead of $15$, and the sum is $S_8 = 255$.

## 0:50

For $a_1 = 4$ and $q = 0.5$ we halve each term. Because $|q| < 1$, the terms approach $0$: the eighth term is $a_8 = 4 \cdot 0.5^7 \approx 0.03$.

- set: a₁ = 4
- set: q (ratio) = 0.5

## 1:04

Rule: arithmetic $a_n = a_1 + (n-1)\,d$ (we add), geometric $a_n = a_1 \cdot q^{\,n-1}$ (we multiply). From $a_1$ to $a_n$ there are always $n - 1$ steps.
