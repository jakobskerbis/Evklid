---
izvirnik: 7b24d0a65654
naslov: Neskončno kosov, končna vsota
simulacija: vrsta
trajanje: 1:20
avtor: AI
stanje: pregledano
---

## 0:00

The series $1 + 0.5 + 0.25 + \dots$ has $a_1 = 1$ and $q = 0.5$: each piece of the strip is half of the previous one. The first three pieces give the partial sum $S_3 = 1.75$, which is the height of the third bar.

- set: a₁ = 1
- set: q = 0.5
- set: n (terms) = 3

## 0:14

With six terms $S_6 \approx 1.97$. Look at the strip: each new piece covers half of the part that is still missing up to $2$.

- set: n (terms) = 6

## 0:26

With $20$ terms the bars almost reach the red dashed line; rounded, $S_{20} = 2$. No partial sum reaches the number $2$, but the sequence of partial sums has the limit $S = \frac{a_1}{1 - q} = 2$.

- set: n (terms) = 20

## 0:40

For $q = -0.5$ the signs of the terms alternate. The bars of the partial sums jump above and below the red line, the sum $S = \frac{1}{1 + 0.5} = \frac{2}{3}$.

- set: q = -0.5
- set: n (terms) = 6

## 0:54

For $q = 1.1$ we have $|q| > 1$: the terms grow, $S_{20} \approx 57.3$. The bars of the partial sums grow beyond all bounds, so the series diverges and has no sum.

- set: q = 1.1
- set: n (terms) = 20

## 1:08

Rule: a geometric series converges exactly when $|q| < 1$, and then $S = \frac{a_1}{1 - q}$. For $|q| \ge 1$ we must not use this formula.
