---
izvirnik: 595f59b46631
avtor: AI
stanje: osnutek
---
- Zeros on the graph
  - $p(x_0) = 0$, the graph meets the $x$-axis
  - $(x - 1)(x - 2)(x - 3) = x^3 - 6x^2 + 11x - 6$
- Remainder theorem
  - $p(x) = (x - x_0)\,q(x) + r$, $r = p(x_0)$
  - mistake: for $x + 1$ substituting $1$ instead of $-1$
  - quadratic divisor: a remainder of the form $ux + v$
- Horner's method
  - bring down, multiply by $x_0$, add
  - last row: quotient and remainder
- Integer zeros
  - they divide the constant term
  - $x^3 - 4x^2 + x + 6$: zeros $-1, 2, 3$
- Vieta's formulas
  - $x_1 + x_2 = -\frac{b}{a}$, $x_1 x_2 = \frac{c}{a}$
  - cubic: $e_1 = -\frac{b}{a}$, $e_2 = \frac{c}{a}$, $e_3 = -\frac{d}{a}$
  - mistake: forgotten minus or division by $a$
- Symmetric expressions
  - $x_1^2 + x_2^2 = e_1^2 - 2e_2$
  - $\frac{1}{x_1} + \frac{1}{x_2} = \frac{e_1}{e_2}$
  - $s_n = e_1 s_{n-1} - e_2 s_{n-2}$
- Whether the zeros are real
  - sum $2$, product $5$: discriminant $-16$, no real numbers
