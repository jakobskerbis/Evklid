---
izvirnik: 7e9c7f1b640f
naslov: Ničle polinoma in faktorji
simulacija: graf
moznosti: {"preset": "polinom"}
trajanje: 1:26
avtor: AI
stanje: pregledano
---

## 0:00

The polynomial $p(x) = (x + 2)(x - 1)(x - 3)$ has degree 3. The orange dots on the $x$-axis are its zeros $-2$, $1$ and $3$: there one factor is equal to $0$, so $p(x) = 0$.

- set: a = 1
- set: x₁ = -2
- set: x₂ = 1
- set: x₃ = 3
- set: multiplicity of x₁ = 1
- set: multiplicity of x₂ = 1
- set: multiplicity of x₃ = 1

## 0:14

Move the zero from $3$ to $2$. The factor changes to $(x - 2)$ and the right-hand dot moves with it. The number $2$ is now a zero, because $(x - 2)$ divides $p(x)$.

- set: x₃ = 2

## 0:28

Look at where the graph crosses the $y$-axis: at $p(0) = 2 \cdot (-1) \cdot (-2) = 4$, which is the constant term. The integer zeros $-2$, $1$ and $2$ really are divisors of the number $4$.

## 0:42

Move the middle zero to $-2$ as well: only two dots are left on the $x$-axis. The polynomial still has degree 3, but it has only two different zeros, $-2$ and $2$, because the factor $(x + 2)$ appears twice.

- set: x₂ = -2

## 0:56

Remove one factor $(x + 2)$. What is left is $p(x) = (x + 2)(x - 2)$, a polynomial of degree 2 with two zeros. The graph is now a parabola.

- set: multiplicity of x₂ = 0

## 1:10

Rule: $a$ is a zero of the polynomial exactly when $(x - a)$ divides $p(x)$. A polynomial of degree $n$ has at most $n$ zeros, and you look for integer zeros among the divisors of the constant term.
