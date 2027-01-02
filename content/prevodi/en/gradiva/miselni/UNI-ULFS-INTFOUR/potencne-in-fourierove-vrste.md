---
izvirnik: 9190315d635f
avtor: AI
stanje: osnutek
---
- Uniform convergence
  - $\sup|f_n - f| \to 0$
  - one $N$ for all $x$
  - the limit of continuous functions is continuous
- Weierstrass test
  - $|u_n(x)| \le M_n$, $\sum M_n < \infty$
  - example: $\sum \frac{\cos nx}{n^2}$
- Radius of convergence
  - $R = \lim\left|\frac{c_n}{c_{n+1}}\right|$
  - check the endpoints separately
- Calculating term by term
  - differentiate and integrate inside the interval
  - the radius stays the same
- Fourier coefficients
  - $b_n = \frac2T\int_0^T f\sin n\omega_0 t\,dt$
  - they come from orthogonality
  - an even function has $b_n = 0$
- Dirichlet's theorem
  - a piecewise smooth function
  - at a jump the midpoint of the jump
- Smoothness and harmonics
  - jump $\frac1n$, corner $\frac{1}{n^2}$
  - Gibbs peak approximately $9\,\%$ of the jump
- Parseval's identity
  - $\frac2T\int_0^T f^2\,dt = \frac{a_0^2}{2} + \sum(a_n^2 + b_n^2)$
