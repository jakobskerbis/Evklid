---
izvirnik: 150c72cdf502
avtor: AI
stanje: osnutek
---
- Differentiating backwards
  - the rate of change is known, we look for the quantity
  - $F'(x) = f(x)$
- Family of functions
  - $\int f(x)\,dx = F(x) + C$
  - graphs shifted vertically, equal gradients
  - mistake: forgotten $+ C$
- Basic integrals
  - $\int x^n\,dx = \frac{x^{n+1}}{n+1} + C$, $n \ne -1$
  - $\int \frac{1}{x}\,dx = \ln\lvert x\rvert + C$
  - $\int \sin x\,dx = -\cos x + C$
- Rules of calculation
  - a constant in front of the integral, a sum term by term
  - there is no such rule for a product
- New variable
  - $u = g(x)$, $du = g'(x)\,dx$
  - integrate with respect to $u$, go back to $x$
  - $\int \cos(kx)\,dx = \frac{\sin(kx)}{k} + C$
- Initial condition
  - an extra piece of data determines $C$
  - string: $y(0) = 0$ gives $C = 0$
