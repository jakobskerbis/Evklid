---
izvirnik: 782cdf178f0b
avtor: AI
stanje: osnutek
---
- Examples are not a proof
  - $n^2 + n + 41$ at $n = 40$ gives $41^2$
- Base case
  - we check $P(n_0)$, usually $n_0 = 1$
  - the first domino falls
- Induction step
  - from $P(n)$ we derive $P(n + 1)$
  - we really use the hypothesis
  - mistake: starting with $P(n + 1)$
- Sums
  - $1 + 3 + \dots + (2n - 1) = n^2$
  - we add the next term
- Divisibility
  - $n^3 + 2n$ is divisible by $3$
  - the expression for $n$ plus a multiple of the divisor
- Inequalities
  - $2^n > n^2$ for $n \ge 5$
  - the base case where the step starts to hold
- Tower of Hanoi
  - $H_{n + 1} = 2H_n + 1$
  - $H_n = 2^n - 1$
