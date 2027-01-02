---
izvirnik: 9b41008c09ab
avtor: AI
stanje: osnutek
---
- Luka's series
  - $\sum \frac{(-1)^{n+1}}{n} = \ln 2 \approx 0.693$
  - rearranged it gives $\frac32 \ln 2 \approx 1.040$
- Absolute convergence
  - $\sum |a_n|$ converges
  - this implies the convergence of $\sum a_n$
  - the converse is false
- Conditional convergence
  - $\sum a_n$ converges, $\sum |a_n|$ diverges
  - the positive and negative parts are both infinite
- Tests for non-negative terms
  - comparison: $0 \le a_n \le b_n$
  - ratio, root: $q < 1$ converges
  - careful: at $q = 1$ they are inconclusive
- Well-known series
  - $\sum q^n$ converges for $|q| < 1$
  - $\sum \frac{1}{n^p}$ converges for $p > 1$
- Leibniz's test
  - $a_n$ decreases to $0$
  - $|S - S_n| \le a_{n+1}$
  - careful: $a_n \to 0$ alone is not enough
- Rearrangements
  - absolute: the sum does not change (Dirichlet)
  - conditional: any sum or divergence (Riemann)
