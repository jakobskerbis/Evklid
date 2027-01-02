---
izvirnik: 58a211e19e37
avtor: AI
stanje: osnutek
---
- Only integer solutions
  - tickets, coins, squares on a map
  - trial and error is not a proof
- Condition for solvability
  - $ax + by = c$ is solvable when $D(a, b) \mid c$
  - $6x + 9y = 20$ has no solution
- All the solutions
  - one comes from the Euclidean algorithm backwards
  - $x = x_0 + \frac{b}{d}t$, $y = y_0 - \frac{a}{d}t$
  - mistake: a step of $b$ instead of $\frac{b}{d}$
- Factorisation
  - a product equal to a known number
  - $(x - y)(x + y) = 45$
  - go through all the pairs of divisors
- Bounding
  - order the unknowns: $x \leq y \leq z$
  - remainders: a square modulo $4$ is $0$ or $1$
- Infinite descent
  - from a solution a strictly smaller solution
  - $x^2 = 2y^2$ has no natural solutions
