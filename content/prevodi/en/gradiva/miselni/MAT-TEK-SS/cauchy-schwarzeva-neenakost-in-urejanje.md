---
izvirnik: 0e4ce389c81e
avtor: AI
stanje: osnutek
---
- A product as a rectangle
  - $a \cdot b$ is an area with width $a$, height $b$
  - tokens $2, 5, 8$ on $\times 1, 2, 3$: at most $36$
- Swapping a pair
  - the difference is $(a_j - a_i)(b_j - b_i) \ge 0$
  - every corrected pair increases the sum
- Rearrangement inequality
  - ordered the same way: greatest sum of products
  - ordered in opposite ways: smallest sum
  - mistake: pairing without ordering
- Chebyshev
  - $(a_1 + \dots + a_n)(b_1 + \dots + b_n) \le n(a_1 b_1 + \dots + a_n b_n)$
  - the sum of cyclic shifts: $90 \le 96$
  - ordered in opposite ways: the inequality is reversed
- Cauchy–Schwarz
  - $(\sum a_i b_i)^2 \le \sum a_i^2 \sum b_i^2$
  - equality for $b_i = t a_i$
  - $x + 2y + 2z = 9$ gives $x^2 + y^2 + z^2 \ge 9$
- Engel form
  - $\sum \frac{x_i^2}{y_i} \ge \frac{(\sum x_i)^2}{\sum y_i}$, $y_i > 0$
  - equality for equal $\frac{x_i}{y_i}$
- The case of equality
  - always test a bound at a point
  - mistake: simply taking $x = y$
