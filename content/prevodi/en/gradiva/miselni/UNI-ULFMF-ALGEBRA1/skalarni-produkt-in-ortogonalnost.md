---
izvirnik: 7baa2e66b7e2
avtor: AI
stanje: osnutek
---
- Dot product
  - $\langle x, y \rangle = x_1 y_1 + \dots + x_n y_n$, the result is a number
  - symmetric, linear, positive definite
  - polynomials: $\langle p, q \rangle = \int_0^1 p\,q\,dx$
- Norm
  - $\|v\| = \sqrt{\langle v, v \rangle}$, example $\|(3, 4)\| = 5$
  - $\|\alpha v\| = |\alpha|\,\|v\|$, the norm is not linear
- Cauchy–Schwarz and the angle
  - $|\langle u, v \rangle| \le \|u\|\,\|v\|$
  - $\cos\varphi = \frac{\langle u, v \rangle}{\|u\|\,\|v\|}$
- Orthogonality
  - $u \perp v \iff \langle u, v \rangle = 0$
  - Pythagoras: $\|u + v\|^2 = \|u\|^2 + \|v\|^2$
  - orthogonal non-zero vectors are independent
- Projection onto a vector
  - $\operatorname{proj}_u v = \frac{\langle v, u \rangle}{\langle u, u \rangle}\,u$
  - mistake: dividing by $\|u\|$ instead of by $\|u\|^2$
  - the remainder $v - p$ is perpendicular to $u$
- Projection onto a subspace
  - sum of the projections over an orthogonal basis of $W$
  - the nearest point of the subspace
- Gram–Schmidt process
  - $u_m = v_m - \sum_{j<m} \operatorname{proj}_{u_j} v_m$
  - subtract the projections onto $u_j$, not onto $v_j$
  - normalise at the end: $e_m = u_m / \|u_m\|$
