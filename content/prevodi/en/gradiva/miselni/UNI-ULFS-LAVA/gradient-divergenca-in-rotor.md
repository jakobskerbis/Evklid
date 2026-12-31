---
izvirnik: 97510eb9942b
avtor: AI
stanje: osnutek
---

- Fields and nabla
  - scalar $f$, vector $\vec F = (P, Q, R)$
  - $\nabla = (\partial_x, \partial_y, \partial_z)$
- Gradient
  - $\nabla f = (f_x, f_y, f_z)$
  - shows the fastest increase, magnitude $|\nabla f|$
  - perpendicular to the level surfaces
- Directional derivative
  - $D_{\vec e}f = \nabla f \cdot \vec e$
  - mistake: the direction is not a unit vector
- Divergence
  - $\operatorname{div}\vec F = P_x + Q_y + R_z$
  - source or sink, the result is a scalar
  - $\operatorname{div}\vec u$ is the relative change in volume
- Curl
  - $(R_y - Q_z,\; P_z - R_x,\; Q_x - P_y)$
  - rigid rotation: $\operatorname{curl}\vec v = 2\vec\omega$
- Identities
  - $\operatorname{curl}\nabla f = \vec 0$, $\operatorname{div}\operatorname{curl}\vec F = 0$
  - condition $C^2$, Schwarz's theorem
- Potential
  - $\vec F = \nabla\varphi$, on $\mathbb R^3$ exactly when the curl is zero
  - integrate with respect to $x$, then $y$, $z$
