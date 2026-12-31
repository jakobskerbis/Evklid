---
izvirnik: e8d0a8f3b979
avtor: AI
stanje: osnutek
---
- Partial sums
  - $S_n = a_1 + a_2 + \dots + a_n$
  - sum of the series: $S = \lim S_n$
  - a series is not the sequence of its terms
- Geometric series
  - $\sum_{n=0}^{\infty} aq^n = \frac{a}{1-q}$ for $|q| < 1$
  - first term divided by $1 - q$
  - $0{,}\overline{9} = 1$
- Necessary condition
  - convergence ⇒ $a_n \to 0$
  - the converse does not hold: $\sum \frac{1}{n}$ diverges
- Positive series
  - $\sum \frac{1}{n^p}$ converges exactly when $p > 1$
  - ratio, root: $L < 1$ converges
  - mistake: drawing a conclusion when $L = 1$
- Leibniz test
  - $b_n$ decreases to $0$
  - error estimate: $|S - S_n| \le b_{n+1}$
- Absolute and conditional
  - $\sum |a_n|$ converges ⇒ $\sum a_n$ converges
  - conditional: $\sum \frac{(-1)^{n+1}}{n} = \ln 2$
- Power series
  - $R = \lim \left|\frac{c_n}{c_{n+1}}\right|$
  - absolutely for $|x - x_0| < R$
  - check the endpoints separately
