---
izvirnik: cc785f4d1cb0
avtor: AI
stanje: osnutek
---
- Film at the wall
  - the surface does not have the temperature of the fluid
  - in the thin layer at rest there is only conduction
- Heat transfer coefficient
  - $\Phi = \alpha A(T_\mathrm{s} - T_\infty)$
  - $\alpha$ in W/(m² K), not a property of the substance
  - $\alpha = \frac{\lambda}{\delta}$, thinner film, larger coefficient
- Overall heat transfer coefficient
  - $\frac{1}{U} = \frac{1}{\alpha_1} + \frac{d}{\lambda_\mathrm{s}} + \frac{1}{\alpha_2}$
  - $U$ smaller than the smallest $\alpha$
  - example: fins on the air side
- Dimensionless numbers
  - $\mathrm{Nu} = \frac{\alpha L}{\lambda}$, conductivity of the fluid, not of the wall
  - $\mathrm{Re} = \frac{\rho vL}{\eta}$ determines the type of flow
  - $\mathrm{Pr} = \frac{\eta c_p}{\lambda}$ is a property of the substance
- Forced convection
  - turbulent in a pipe $\mathrm{Nu} = 0.023\,\mathrm{Re}^{0.8}\,\mathrm{Pr}^n$
  - laminar in a pipe $\mathrm{Nu} = 3.66$
  - mistake: a correlation outside its range
- Natural convection
  - driven by buoyancy, $\mathrm{Gr}$ replaces $\mathrm{Re}$
  - $\mathrm{Ra} = \mathrm{Gr}\,\mathrm{Pr}$ selects the power $1/4$ or $1/3$
