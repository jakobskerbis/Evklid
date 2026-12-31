---
izvirnik: ee74e3027b63
avtor: AI
stanje: osnutek
---
- Equation as a zero
  - written as $f(x) = 0$, we look for $r$
  - box: $x(30-2x)^2 - 1000 = 0$
- Bisection
  - start: $f(a)$ and $f(b)$ of different signs
  - midpoint $c = \frac{a+b}{2}$, keep the half with the change of sign
  - mistake: you keep the half with the same sign
- Length of the interval
  - $L_n = \frac{b-a}{2^n}$
  - $10$ steps give approximately $3$ decimal places
- Newton's method
  - $x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}$
  - the tangent crosses the $x$-axis
  - mistake: plus instead of minus
- Order of convergence
  - linear (bisection): $e_{n+1} \approx \frac{1}{2} e_n$
  - quadratic: $e_{n+1} \approx C\,e_n^2$
  - the number of correct decimals doubles
- When Newton fails
  - $f'(x_n) = 0$: horizontal tangent
  - poor $x_0$: the approximations run away
  - solution: bisection first, then Newton
- Stopping
  - $|x_{n+1} - x_n| < \varepsilon$
  - a limit on the number of steps
