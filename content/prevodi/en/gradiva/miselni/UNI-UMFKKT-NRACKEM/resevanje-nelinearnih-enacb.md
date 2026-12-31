---
izvirnik: 35f743d86066
avtor: AI
stanje: osnutek
---
- Finding a zero
  - write the equation as $f(x) = 0$
  - example: $10\,t\,e^{-t/2} - 2 = 0$
- Change of sign
  - $f$ continuous, $f(a)\,f(b) < 0$: at least one zero
  - careful: the same sign does not rule out zeros
- Bisection
  - midpoint $m = \frac{a+b}{2}$, keep the half with the change of sign
  - width after $n$ steps: $\frac{b-a}{2^n}$
  - reliable but slow
- Newton's method
  - $x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}$
  - the tangent crosses the axis at the new approximation
  - fails when $f'(x_n) \approx 0$
- Convergence
  - bisection is linear: $3.3$ steps per decimal place
  - Newton is quadratic: $e_{n+1} \approx C\,e_n^2$
  - multiple zero: Newton is only linear
- Stopping criterion
  - correction or width below the tolerance $\varepsilon$
  - maximum number of steps
- Combining the methods
  - bisection for the interval, Newton for accuracy
  - the medicine works from $0.22\,\mathrm{h}$ to $7.15\,\mathrm{h}$
