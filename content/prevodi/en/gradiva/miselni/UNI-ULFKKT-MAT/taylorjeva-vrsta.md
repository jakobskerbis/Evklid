---
izvirnik: 147fc4fd2a90
avtor: AI
stanje: osnutek
---
- Taylor series
  - $\sum \frac{f^{(n)}(a)}{n!}(x - a)^n$
  - the partial sums are Taylor polynomials
- Equality with the function
  - if and only if $R_n \to 0$
  - bounded derivatives are sufficient, because $\frac{r^n}{n!} \to 0$
  - counterexample $\mathrm{e}^{-1/x^2}$
- Expansions for all x
  - $\mathrm{e}^x = \sum \frac{x^n}{n!}$
  - sine odd powers, cosine even
- Logarithm and binomial
  - $\ln(1 + x)$ on $(-1, 1]$
  - $(1 + x)^\alpha$ for $|x| < 1$
  - outside the interval the series diverges
- Uniqueness
  - substitute into, differentiate and integrate known series
  - $f^{(n)}(a) = n!\,c_n$
- Error estimate
  - Lagrange: $\frac{M|x - a|^{n+1}}{(n+1)!}$
  - alternating: the first omitted term
  - fast convergence far from the edge
