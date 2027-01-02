---
izvirnik: 06d4d9a8e3ca
avtor: AI
stanje: osnutek
---
- Direction field
  - $y' = f(x, y)$: a gradient at every point
  - a solution is a curve that follows the direction marks
- Initial value problem
  - the general solution contains one constant
  - $y(x_0) = y_0$ picks out a particular solution
- Separable equations
  - $y' = f(x)g(y)$, $\int \frac{dy}{g(y)} = \int f(x)\, dx + C$
  - constant solutions from $g(y) = 0$
  - mistake: separating an equation that is not separable
- Linear equations
  - $y' + py = q$, $\mu = e^{\int p\, dx}$
  - $(\mu y)' = \mu q$, structure $y = y_h + y_p$
  - careful: the sign of $p$ in the integrating factor
- Growth and decay
  - $N' = kN$, $N = N_0 e^{kt}$
  - $t_{1/2} = \frac{\ln 2}{\lambda}$, $t_2 = \frac{\ln 2}{k}$
  - the unit of $k$ is $\mathrm{s^{-1}}$ or $\mathrm{min^{-1}}$
- Logistic model and cooling
  - $N' = rN\left(1 - \frac{N}{K}\right)$, carrying capacity $K$
  - $T = T_\mathrm{o} + (T_0 - T_\mathrm{o})e^{-kt}$
- Picard's theorem
  - $f$ and $\partial f/\partial y$ continuous: locally one solution
  - two solutions do not intersect
