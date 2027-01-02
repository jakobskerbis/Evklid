---
izvirnik: fca24967414b
naslov: Od sekante do tangente
simulacija: odvod
moznosti: {"mode": "tangenta"}
trajanje: 1:44
avtor: AI
stanje: pregledano
---

## 0:00

On the graph of $f(x) = x^2$ there is a secant through the points at $x_0 = 1$ and $x_0 + h = 2$. Its gradient is the difference quotient $\dfrac{f(x_0 + h) - f(x_0)}{h} = 3$.

- set: function = x2
- set: x₀ = 1
- set: h = 1
- click: Tangent

## 0:14

Let's reduce $h$ to $0.5$. The second point slides towards the first and the gradient of the secant decreases to $2.5$.

- set: h = 0.5

## 0:26

For $h = 0.1$ the gradient is $2.1$. Notice that the secant turns only a little more.

- set: h = 0.1

## 0:38

For $h = 0.01$ the gradient is $2.01$. As $h$ goes to $0$, the gradients of the secants approach the number $2$.

- set: h = 0.01

## 0:50

Let's show the tangent at the point $x_0 = 1$: the secant almost lies on it. The gradient of the tangent is the limit of the difference quotients, which is the derivative $f'(1) = 2$.

- click: Tangent

## 1:04

Let's move the point to $x_0 = 2$. The tangent is steeper, and its gradient is $f'(2) = 4$.

- set: x₀ = 2

## 1:16

At $x_0 = -1$ the tangent falls, so the derivative is negative: $f'(-1) = -2$. All three values agree with the formula $f'(x) = 2x$.

- set: x₀ = -1

## 1:30

Rule: the derivative $f'(a) = \lim\limits_{h \to 0} \dfrac{f(a + h) - f(a)}{h}$ is the limit of the gradients of the secants. It is equal to the gradient of the tangent to the graph at the point $a$.
