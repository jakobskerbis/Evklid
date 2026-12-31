---
izvirnik: 93919c00223f
avtor: AI
stanje: osnutek
---
- Fermat's theorem
  - interior extremum: $f'(c) = 0$
  - the converse is false: $x^3$ at $0$
- Rolle's theorem
  - continuous on $[a,b]$, differentiable on $(a,b)$, $f(a) = f(b)$
  - there is a $\xi$ with $f'(\xi) = 0$
  - counterexample without differentiability: $|x|$ on $[-1{,}1]$
- Lagrange's theorem
  - $f'(\xi) = \frac{f(b)-f(a)}{b-a}$
  - the tangent at $\xi$ is parallel to the secant
  - $\xi$ is not necessarily the midpoint: $x^3$ on $[0{,}3]$, $\xi = \sqrt 3$
- Consequences
  - $f' = 0$: constant; $f' > 0$: strictly increasing
  - $|f'| \le M$: $|f(y)-f(x)| \le M|y-x|$
  - one zero: Rolle and $f' \ne 0$
- Differential
  - $\mathrm{d}f = f'(x)\,\mathrm{d}x$, the change along the tangent
  - $\sqrt{4.1} \approx 2 + 0.025$
  - error for a sphere: $\frac{\mathrm{d}V}{V} = \frac{3\,\mathrm{d}r}{r}$
- Higher derivatives
  - $f^{(n)} = (f^{(n-1)})'$, $s''$ is acceleration
  - $(x e^x)^{(n)} = (x+n)\,e^x$
  - careful: $f'' \ne (f')^2$
