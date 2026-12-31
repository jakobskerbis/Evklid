---
izvirnik: 4a48fe3df83d
naslov: Množenje dvočlenikov s pravokotniki
simulacija: povrsinski
moznosti: {"mode": "izrazi"}
trajanje: 1:32
avtor: AI
stanje: pregledano
---

## 0:00

The product $(x + 3)(x + 2)$ is the area of a rectangle with sides $x + 3$ and $x + 2$. It splits into four parts: $x^2$, $2x$, $3x$ and $6$, so $(x + 3)(x + 2) = x^2 + 5x + 6$.

- set: a = 3
- set: b = 2
- set: size of x = 4

## 0:14

Check by substitution: for $x = 5$ we have $(5 + 3) \cdot (5 + 2) = 56$ and $5^2 + 5 \cdot 5 + 6 = 56$. The values agree, so the expansion is correct.

- set: size of x = 5

## 0:26

Change the second bracket to $x - 2$. The red parts have a negative area: $(x + 3)(x - 2) = x^2 - 2x + 3x - 6 = x^2 + x - 6$. We do not write the coefficient $1$ in front of $x$.

- set: b = -2

## 0:40

Now let both brackets be $x + 3$: the shape is a square. The two equal rectangles $3x$ give the middle term $2 \cdot 3x = 6x$, so $(x + 3)^2 = x^2 + 6x + 9$.

- set: b = 3

## 0:53

A common mistake is $(x + 3)^2 = x^2 + 9$: both rectangles $3x$ are missing from it. Check with $x = 5$: $(5 + 3) \cdot (5 + 3) = 64$, but $5^2 + 9$ is only $34$.

## 1:05

Change the second bracket to $x - 3$: this is the product of a sum and a difference. The rectangles $3x$ and $-3x$ cancel out because $-3x + 3x = 0$, so $(x + 3)(x - 3) = x^2 - 9$ is left.

- set: b = -3

## 1:18

Rule: multiply every term of the first bracket by every term of the second and add up the like terms. Remember $(a + b)^2 = a^2 + 2ab + b^2$ and $(a + b)(a - b) = a^2 - b^2$.
