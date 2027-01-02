---
izvirnik: 7ffb249d16f5
avtor: AI
stanje: osnutek
---
- Local and global extrema
  - local: comparison in the neighbourhood of a point
  - global: comparison over the whole domain
- Stationary points
  - $\nabla f = 0$, that is $f_x = 0$ and $f_y = 0$
  - the condition is necessary, not sufficient
  - saddle: $f = x^2 - y^2$ at $(0, 0)$
- Hessian test
  - $D = f_{xx}f_{yy} - f_{xy}^2$
  - $D > 0$: $f_{xx} > 0$ minimum, $f_{xx} < 0$ maximum
  - $D < 0$ saddle, $D = 0$ is inconclusive
- Several variables
  - positive definite $H$: minimum
  - negative definite $H$: maximum
  - we check definiteness with Sylvester's criterion
- Constrained extrema
  - $L = f - \lambda g$
  - $\nabla f = \lambda \nabla g$ and $g = 0$
  - mistake: “the Hessian test on the constraint”
- Global extrema
  - Weierstrass: a continuous $f$ on a closed bounded set attains both extrema
  - interior stationary points, boundary, corners
  - compare the values of $f$ at the candidates
