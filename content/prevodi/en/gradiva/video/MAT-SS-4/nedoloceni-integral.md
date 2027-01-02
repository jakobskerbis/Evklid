---
izvirnik: 166ab77b33ee
naslov: Družina primitivnih funkcij
simulacija: integral
moznosti: {"mode": "nedoloceni"}
trajanje: 1:20
avtor: AI
stanje: pregledano
---

## 0:00

The turquoise line is the graph of $f(x) = x^2$, and the purple one is the antiderivative $F(x) = \dfrac{x^3}{3}$. The short dashes show the gradient that $F$ must have: at every point it is equal to $f(x)$.

- set: function = x2
- set: C = 0
- click: Other antiderivatives

## 0:14

Let's set $C = 2$. The graph of $F(x) + C$ moves up by $2$, but its shape stays the same. Notice that it still follows the dashes.

- set: C = 2

## 0:26

For $C = -3$ the graph is shifted down by $3$. At the same x-coordinate it has the same gradient as before, because $\left(\dfrac{x^3}{3} - 3\right)' = x^2$.

- set: C = -3

## 0:38

Let's show other antiderivatives too. All of them are vertical shifts of the same graph, and all have the derivative $x^2$. The indefinite integral is the whole family $\dfrac{x^3}{3} + C$.

- click: Other antiderivatives

## 0:52

Let's change the function: $f(x) = 0.5x + 1$. The family is now $\dfrac{x^2}{4} + x + C$. Check by differentiating: $\left(\dfrac{x^2}{4} + x\right)' = \dfrac{x}{2} + 1$.

- set: function = lin

## 1:06

Rule: $\int f(x)\,dx = F(x) + C$ means $F'(x) = f(x)$. The constant $C$ moves the graph up or down, but the gradient at the same x-coordinate stays the same.
