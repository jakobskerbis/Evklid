---
izvirnik: d14bb6fd69c5
avtor: AI
stanje: osnutek
---
- Antiderivative
  - $F' = f$ on an interval, $\int f\,dx = F + C$
  - any two differ by a constant (Lagrange's theorem)
  - mistake: forgetting the $C$
- Standard integrals
  - $\int x^n\,dx = \frac{x^{n+1}}{n+1} + C$, $n \neq -1$
  - $\int \frac{dx}{x} = \ln|x| + C$
  - $\int f(ax+b)\,dx = \frac1a F(ax+b) + C$
- Substitution
  - $t = g(x)$, $dt = g'(x)\,dx$
  - $\int \frac{g'}{g}\,dx = \ln|g| + C$
  - mistake: “$dx$ stays unchanged”
- Integration by parts
  - $\int u\,dv = uv - \int v\,du$
  - $u$: logarithm, inverse trigonometric, then polynomial
  - the circular case $\int e^x\sin x\,dx$ gives an equation
- Rational functions
  - division, factorising the denominator, partial fractions
  - $\int \frac{dx}{x^2+a^2} = \frac1a\arctan\frac xa + C$
  - irreducible quadratic factor: numerator $Bx + C$
- Choosing a method
  - standard, substitution, by parts, partial fractions
  - $\sin^2 x = \frac{1-\cos 2x}{2}$
  - check the result by differentiating
