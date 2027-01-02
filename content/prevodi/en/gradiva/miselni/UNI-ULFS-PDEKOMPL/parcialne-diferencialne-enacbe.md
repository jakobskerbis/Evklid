---
izvirnik: 3e30e54a937b
avtor: AI
stanje: osnutek
---

- Three basic equations
  - heat or diffusion equation: $u_t = au_{xx}$
  - wave equation: $u_{tt} = c^2u_{xx}$
  - Laplace's equation, steady state: $u_{xx} + u_{yy} = 0$
- Type of equation
  - decided by the sign of $B^2 - AC$
  - wave hyperbolic, heat parabolic, Laplace elliptic
- Initial and boundary conditions
  - Dirichlet: value, Neumann: flux, Robin: combination
  - the wave equation needs two initial conditions
- Well-posed problem
  - existence, uniqueness, continuous dependence on the data
  - heat backwards in time is ill-posed
- Separation of variables
  - trial solution $u = X(x)T(t)$, the boundaries determine $k_n$
  - the initial profile gives the Fourier series coefficients
  - non-homogeneous boundary: first subtract the steady-state solution
- D'Alembert's solution
  - a wave to the left and a wave to the right, speed $c$
  - closed valve: pressure jump $\rho cv_0$
- Maximum principle
  - the largest value is at the start or on the boundary
  - this gives uniqueness for the heat equation and Laplace's equation
