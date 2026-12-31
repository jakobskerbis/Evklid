---
izvirnik: 47731bd59c2f
naslov: Poli in asimptote racionalne funkcije
simulacija: graf
moznosti: {"preset": "racionalna"}
trajanje: 1:52
avtor: AI
stanje: pregledano
---

## 0:00

The function $f(x) = \dfrac{x + 2}{x - 1}$ has a zero of the numerator at $x = -2$ (orange dot). The denominator is $0$ at $x = 1$: that is where the pole is, and the red vertical line is the vertical asymptote.

- set: a = 1
- set: zero = -2
- set: pole = 1
- set: order of the pole = 1

## 0:14

Move the pole to $x = 3$. The vertical asymptote moves with it. Notice that the graph only approaches the asymptote and never crosses it.

- set: pole = 3

## 0:28

Multiply the numerator by $2$: $f(x) = \dfrac{2(x + 2)}{x - 3}$. The numerator and the denominator have the same degree, so the red horizontal asymptote rises from $y = 1$ to $y = \frac{2}{1} = 2$.

- set: a = 2

## 0:42

The denominator gets squared, and the pole now has order $2$: both branches beside $x = 3$ go upwards. The denominator has the higher degree, so the red horizontal asymptote is the $x$-axis itself; the graph crosses it at $x = -2$, and to the left of there it is just below it.

- set: order of the pole = 2

## 0:58

Back to a pole of order $1$. Notice that beside $x = 3$ one branch now goes upwards and the other downwards, and the horizontal asymptote is $y = 2$ again.

- set: order of the pole = 1

## 1:12

Move the zero of the numerator to $x = 3$. The factor $(x - 3)$ cancels, and $f(x) = 2$ is left for $x \ne 3$. The empty circle at $x = 3$ is a hole: there is no longer a pole, so the red vertical asymptote disappears too.

- set: zero = 3

## 1:28

Rule: after cancelling, the poles are the zeros of the denominator, and that is where the vertical asymptotes are. At a pole of odd order the branches go in opposite directions, at one of even order in the same direction. The graph never crosses a vertical asymptote, but it can cross a horizontal one.
