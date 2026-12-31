---
izvirnik: bd84e6c7291b
naslov: Kako A, b, c in d spremenijo sinusoido
simulacija: graf
moznosti: {"preset": "sinus"}
trajanje: 1:28
avtor: AI
stanje: pregledano
---

## 0:00

The blue graph $f(x) = \sin x$ covers the green basic graph $y = \sin x$. The amplitude is $1$, the fundamental period $2\pi$ and the range $[-1, 1]$.

- set: A = 1
- set: b = 1
- set: c = 0
- set: d = 0

## 0:12

Let's set $A = 2$. The blue graph stretches in the direction of the $y$-axis: the amplitude is $2$ and the range $[-2, 2]$. The zeros stay where the green graph has them.

- set: A = 2

## 0:24

Now let's set $b = 2$. The graph is squeezed towards the $y$-axis, and the period is $\dfrac{2\pi}{2} = \pi$. On an interval of length $2\pi$ there are now two waves instead of one.

- set: b = 2

## 0:38

With $c = \dfrac{\pi}{4}$ the graph moves to the right by $\dfrac{\pi}{4}$: the crest that was at $\dfrac{\pi}{4}$ is now at $\dfrac{\pi}{2}$. Careful: $2\sin\big(2x - \frac{\pi}{2}\big)$ is the same graph, so take $b$ out as a common factor before you read off the shift.

- set: c = 0.7854

## 0:52

With $d = 1$ the whole graph moves up by $1$: the crests are at $3$ and the troughs at $-1$. The amplitude stays $2$, and the range is $[1 - 2,\ 1 + 2] = [-1, 3]$.

- set: d = 1

## 1:04

Rule: for $f(x) = A\sin\big(b(x - c)\big) + d$ the amplitude is $|A|$, the period is $T = \dfrac{2\pi}{|b|}$, the graph is shifted by $c$ to the right and by $d$ upwards, and the range is $[d - |A|,\ d + |A|]$.
