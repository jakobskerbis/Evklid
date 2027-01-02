---
izvirnik: 0b2e2ac9a0c1
naslov: Koliko rešitev ima sin x = 0,5
simulacija: enotska
moznosti: {"mode": "enacba"}
trajanje: 1:44
avtor: AI
stanje: pregledano
---

## 0:00

We are solving $\sin x = 0.5$. On the interval $[0, 2\pi)$ we find two solutions: $x_1 = 30^\circ$ and $x_2 = 180^\circ - 30^\circ = 150^\circ$. The orange line $y = 0.5$ crosses the circle at two points with the same y-coordinate.

- click: sin x = a
- set: right-hand side a = 0.5

## 0:14

The sine is periodic, so the solutions repeat every $360^\circ$. The general solution is $x = 30^\circ + k \cdot 360^\circ$ or $x = 150^\circ + k \cdot 360^\circ$, $k \in \mathbb{Z}$; the simulation writes it in radians.

## 0:28

Let's change the right-hand side to $-0.5$. The solutions are now $210^\circ$ and $330^\circ$: the points are below the $x$-axis, because the sine is negative.

- set: right-hand side a = -0.5

## 0:40

With the right-hand side $1$, a single solution is left on $[0, 2\pi)$, $x = 90^\circ$. The orange line $y = 1$ now only touches the circle and the sine curve.

- set: right-hand side a = 1

## 0:52

With $1.2$ the orange line does not cross the sine curve, so the equation has no solutions: the sine is always between $-1$ and $1$.

- set: right-hand side a = 1.2

## 1:02

Let's switch to $\cos x = 0.5$: now we are looking for the points on the circle with the same x-coordinate. The solutions are $60^\circ$ and $300^\circ = -60^\circ + 360^\circ$, so the general solution is $x = \pm 60^\circ + k \cdot 360^\circ$.

- set: right-hand side a = 0.5
- click: cos x = a

## 1:16

For $\tan x = 1$ the solutions are $45^\circ$ and $225^\circ$, which are $180^\circ$ apart. The tangent has the period $180^\circ$, so $x = 45^\circ + k \cdot 180^\circ$.

- click: tan x = a
- set: right-hand side a = 1

## 1:30

Rule: first find the solutions in one full turn, then add a multiple of the period. For the sine the solutions are $x_1$ and $180^\circ - x_1$, for the cosine $\pm x_1$, for the tangent one in every $180^\circ$.
