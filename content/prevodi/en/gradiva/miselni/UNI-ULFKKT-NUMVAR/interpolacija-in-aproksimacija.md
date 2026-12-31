---
izvirnik: 2a5c80d78340
avtor: AI
stanje: osnutek
---
- Exact or noisy data
  - exact: interpolation, hits all the points
  - noisy: approximation, passes close to the points
- Lagrange polynomial
  - $p(x) = \sum y_i L_i(x)$
  - $L_i$ is $1$ at its own node, $0$ at the others
  - the sum of the weights is always $1$
- Existence and uniqueness
  - $n+1$ distinct nodes, degree at most $n$
  - proof: the difference has too many zeros
- Interpolation error
  - linear: at most $\frac{M_2 h^2}{8}$
  - half the spacing $h$, a quarter of the error bound
- Dangers
  - Runge's phenomenon: a high degree oscillates at the edges
  - extrapolation: a yield of $-1.5\,\%$ for 15 years
- Least squares
  - residual $r_i = y_i - (c_0 + c_1 x_i)$
  - smallest sum $S = \sum r_i^2$
  - careful: $\sum x_i^2$ is not $(\sum x_i)^2$
- Linearisation
  - $y = A e^{bx}$ becomes $\ln y = \ln A + bx$
  - example: a capacitor, $\tau = -\frac{1}{c_1}$
