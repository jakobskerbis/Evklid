---
izvirnik: 69ca999a37ea
avtor: AI
stanje: osnutek
---
- Divisibility
  - $a \mid b$ means $b = ka$
  - $d \mid a$ and $d \mid b$ give $d \mid ax + by$
- HCF and LCM
  - $D(18, 24) = 6$, $v(18, 24) = 72$
  - coprime numbers: $D(a, b) = 1$
- Euclidean algorithm
  - $a = qb + r$, $D(a, b) = D(b, r)$
  - the last non-zero remainder is $D$
  - mistake: taking the remainder $0$ for $D$
- Bézout's identity
  - $ax + by = D(a, b)$
  - we substitute the remainders from the bottom up
  - $7 \cdot 462 - 3 \cdot 1071 = 21$
- The equation $ax + by = c$
  - integer solutions exactly when $D(a, b) \mid c$
  - all the solutions: $x_0 + \frac{b}{d}t$, $y_0 - \frac{a}{d}t$
- Useful properties
  - $D(ka, kb) = k \cdot D(a, b)$
  - Euclid's lemma: $a \mid bc$, $D(a, b) = 1$ give $a \mid c$
  - $D \cdot v = ab$ only for two numbers
