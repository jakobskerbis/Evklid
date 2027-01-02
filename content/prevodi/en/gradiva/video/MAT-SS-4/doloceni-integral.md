---
izvirnik: 0b68cb579d21
naslov: Ploščina iz pravokotnikov
simulacija: integral
moznosti: {"mode": "doloceni"}
trajanje: 1:36
avtor: AI
stanje: pregledano
---

## 0:00

We estimate the area under the graph of $f(x) = x^2$ between $a = 0$ and $b = 2$ with $4$ rectangles. The height of each is the value of $f$ at its left edge, so they are below the graph. The sum is $1.75$.

- set: function = x2
- set: a = 0
- set: b = 2
- click: left
- set: number of parts = 4

## 0:14

Let's divide the interval into $10$ parts. The sum rises to $2.28$. Notice that the gaps between the rectangles and the graph are smaller.

- set: number of parts = 10

## 0:26

With $60$ parts the sum is $2.6004$ and the error is only $0.0663$. The rectangles fill almost all of the area under the graph.

- set: number of parts = 60

## 0:38

Now let's take the height at the right edge. The rectangles reach slightly above the graph, so the sum $2.7337$ is slightly too large. The true area is between $2.6004$ and $2.7337$.

- click: right

## 0:52

As the number of parts increases, both sums approach the same limit. This is the definite integral, and we calculate it with the Newton–Leibniz formula: $\int_0^2 x^2\,dx = \left[\dfrac{x^3}{3}\right]_0^2 = \dfrac{8}{3} \approx 2.6667$.

## 1:06

Let's move the upper limit to $b = 3$. Now $\int_0^3 x^2\,dx = \dfrac{27}{3} - 0 = 9$, and the sum of the $60$ rectangles at the right edge is $9.2263$, again slightly too large.

- set: b = 3

## 1:20

Rule: the definite integral $\int_a^b f(x)\,dx$ is the limit of the sums of the areas of the rectangles under the graph. We calculate it as $F(b) - F(a)$, where $F$ is an antiderivative of $f$.
