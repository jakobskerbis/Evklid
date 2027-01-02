---
izvirnik: f91674aa3bb3
naslov: Graf eksponentne funkcije
simulacija: graf
moznosti: {"preset": "eksponentna"}
trajanje: 1:24
avtor: AI
stanje: pregledano
---

## 0:00

The graph of the function $f(x) = 2^x$ passes through the purple point $(0, 1)$, because $2^0 = 1$. When $x$ increases by $1$, the value doubles: $1, 2, 4, 8, \ldots$

- set: a = 2
- set: p = 0
- set: q = 0

## 0:14

For $a = 3$ the graph rises faster, but it still passes through $(0, 1)$. Look at the red asymptote $y = 0$: the graph approaches it but never reaches it, so the range is $(0, \infty)$.

- set: a = 3

## 0:28

For $a = 0.5$ the function is decreasing. Its graph is the reflection of the graph of $y = 2^x$ in the $y$-axis, because $0.5^x = 2^{-x}$.

- set: a = 0.5

## 0:42

Set $q = -2$: the graph moves down by $2$, and with it the asymptote $y = -2$. The graph now passes through $(0, -1)$, and the range is $(-2, \infty)$.

- set: q = -2

## 0:56

For $p = 1$ the graph moves to the right by $1$. The purple point is now $(1, -1)$, and the asymptote stays $y = -2$.

- set: p = 1

## 1:08

Rule: $f(x) = a^x$ is increasing for $a > 1$ and decreasing for $0 < a < 1$; the graph passes through $(0, 1)$, and the $x$-axis is an asymptote. The graph of $y = a^{x - p} + q$ is shifted by $p$ horizontally and by $q$ vertically, and the asymptote is $y = q$.
