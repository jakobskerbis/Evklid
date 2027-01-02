---
izvirnik: d9ead13a9184
naslov: Eksponentna enačba in presečišče
simulacija: graf
moznosti: {"preset": "eksponentna-enacba"}
trajanje: 1:42
avtor: AI
stanje: pregledano
---

## 0:00

We solve the equation $2^x = 8$ by making the bases equal: $8 = 2^3$, so from $2^x = 2^3$ it follows that $x = 3$. In the picture the solution is the x-coordinate of the point where the curve $y = 2^x$ meets the line $y = 8$.

- set: a = 2
- set: b = 8

## 0:14

Change the right-hand side to $0.5 = \dfrac{1}{2} = 2^{-1}$. From $2^x = 2^{-1}$ it follows that $x = -1$: the line has moved down, and the point of intersection is to the left of the $y$-axis.

- set: b = 0.5

## 0:28

The equation $4^x = 8$: we write both sides as powers with base $2$. From $2^{2x} = 2^3$ it follows that $2x = 3$, so $x = 1.5$, as the point of intersection shows.

- set: a = 4
- set: b = 8

## 0:42

In $2^x = 5$ we cannot write the number $5$ as a power of $2$ with a simple exponent. Because $4 < 5 < 8$, the solution is between $2$ and $3$; below the picture it says $x \approx 2.322$. You will learn the exact form in the next lesson.

- set: a = 2
- set: b = 5

## 0:57

Move the line down to $y = 0.2$: the point of intersection moves far to the left. A line $y = c$ with $c \le 0$ does not cross the curve, because $2^x > 0$, so the equation $2^x = c$ then has no solution.

- set: b = 0.2

## 1:12

The equation $4^x - 2^x - 2 = 0$: we introduce $t = 2^x > 0$ and get $t^2 - t - 2 = 0$ with the solutions $t = 2$ and $t = -1$. The line $y = 2$ gives $x = 1$; the line $y = -1$ would not cross the curve.

- set: b = 2

## 1:27

Rule: write both sides as powers with the same base; then from $a^u = a^v$ it follows that $u = v$. Because $a^x > 0$, $a^x = c$ has a solution only for $c > 0$, and with the new variable $t = a^x$ you keep only $t > 0$.
