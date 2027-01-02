---
izvirnik: 20ebf91067be
avtor: AI
stanje: osnutek
---
- How many times it divides
  - $v_p(n)$: the largest $k$ such that $p^k \mid n$
  - $v_2(40) = 3$ because $40 = 2^3 \cdot 5$
- Rules for the valuation
  - product: $v_p(ab) = v_p(a) + v_p(b)$
  - sum: only $v_p(a + b) \ge \min(v_p(a), v_p(b))$
- Zeros at the end
  - decimal: $\min(v_2, v_5)$, for $n!$ simply $v_5(n!)$
  - binary: $v_2(n)$
- Legendre's formula
  - $v_p(n!) = \lfloor n/p \rfloor + \lfloor n/p^2 \rfloor + \dots$
  - $25!$: $5 + 1 = 6$ zeros
  - mistake: forgotten second layer
- Composite base
  - factorise: $12 = 2^2 \cdot 3$
  - the strictest condition decides: $12^{22} \mid 50!$
- Lifting the exponent
  - $v_p(a^n - b^n) = v_p(a - b) + v_p(n)$
  - conditions: $p$ odd, $p \mid a - b$, $p \nmid ab$
- The exception for two
  - even $n$: add $v_2(a + b) - 1$
  - $v_2(3^{64} - 1) = 8$
