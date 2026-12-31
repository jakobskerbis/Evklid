---
izvirnik: 0cb737c8723c
naslov: Stopnja ničle in kraka grafa
simulacija: graf
moznosti: {"preset": "polinom"}
trajanje: 1:52
avtor: AI
stanje: pregledano
---

## 0:00

The graph of the polynomial $p(x) = 0.25(x + 3)\,x\,(x - 3)$ has three zeros of multiplicity $1$: $-3$, $0$ and $3$. At each orange dot the graph crosses the $x$-axis and the sign changes.

- set: a = 0.25
- set: x₁ = -3
- set: x₂ = 0
- set: x₃ = 3
- set: multiplicity of x₁ = 1
- set: multiplicity of x₂ = 1
- set: multiplicity of x₃ = 1

## 0:14

The factor $x$ gets squared: the zero $0$ now has multiplicity $2$. Look at the middle dot, which is purple: the graph only touches the $x$-axis and stays below it.

- set: multiplicity of x₂ = 2

## 0:28

Increase the multiplicity of the zero $0$ to $3$ (at the top it says $x^3$). The dot is orange again: at the point $0$ the graph crosses the $x$-axis, but it flattens out near it.

- set: multiplicity of x₂ = 3

## 0:40

Set the multiplicity of the zero $0$ back to $2$. Add up the exponents in the expression at the top: the polynomial has degree $1 + 2 + 1 = 4$. Look at the two ends: for large $|x|$ we have $p(x) \approx 0.25x^4$, so both ends go upwards.

- set: multiplicity of x₂ = 2

## 0:54

Change the leading coefficient to $-0.25$. The zeros stay, the graph is reflected in the $x$-axis and both ends go downwards.

- set: a = -0.25

## 1:08

Remove the factor $(x + 3)$. The polynomial $-0.25x^2(x - 3)$ has degree 3, so the ends are on opposite sides: the left one goes upwards, the right one downwards.

- set: multiplicity of x₁ = 0

## 1:22

Rule: at a zero of odd multiplicity the graph crosses the $x$-axis, at a zero of even multiplicity it touches it. For large $|x|$ we have $p(x) \approx a_n x^n$: for even $n$ the ends are on the same side, for odd on opposite sides.
