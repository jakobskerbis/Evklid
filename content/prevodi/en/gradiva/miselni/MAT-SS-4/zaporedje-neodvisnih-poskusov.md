---
izvirnik: a72853104ac4
avtor: AI
stanje: osnutek
---
- Courses of events
  - $ZZN$, $ZNZ$, $NZZ$: each $0.8^2 \cdot 0.2$
  - we multiply within a course, we add the courses
- Conditions
  - the same trial $n$ times, $p$ the same every time
  - independent trials; does not hold without replacement
- Bernoulli's formula
  - $P_n(k) = \binom{n}{k}p^k q^{n-k}$, $q = 1 - p$
  - mistake: forgotten $\binom{n}{k}$
- At least one success
  - $1 - q^n$, not $n \cdot p$
- At least and at most
  - the opposite of “at least $2$” is “at most $1$”
  - choose the shorter sum
- Link with the binomial theorem
  - $P_n(0) + \dots + P_n(n) = (q+p)^n = 1$
