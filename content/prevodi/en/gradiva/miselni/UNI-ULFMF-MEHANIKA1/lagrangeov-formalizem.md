---
izvirnik: 62cc119f6dd0
avtor: AI
stanje: osnutek
---

- Constraints and coordinates
  - a holonomic constraint is an equation between positions and time
  - the number of degrees of freedom is $n = 3N - k$
  - rolling with turning: a non-holonomic constraint
- Virtual displacement
  - time is frozen, the constraints are respected
  - the forces of ideal constraints do no virtual work
- Lagrange's equation
  - $L = T - V$, velocities relative to an inertial frame
  - $\frac{\mathrm d}{\mathrm dt}\frac{\partial L}{\partial\dot q_j} - \frac{\partial L}{\partial q_j} = 0$
  - mistake: a velocity measured relative to an accelerating trolley
- Rotating hoop
  - above $\omega_k = \sqrt{g/R}$ the bead leaves the bottom
  - the position does not depend on the mass
- Cyclic coordinate
  - does not appear in $L$, the momentum $p_j$ is conserved
  - puck on a table: $mr^2\dot\varphi$ is conserved
- Energy function
  - conserved if $L$ does not contain time
  - hoop with a motor: $h$ is not equal to $T + V$
- Lagrange multipliers
  - we keep the redundant coordinate and obtain the constraint force
  - hemisphere: $\lambda = mg(3\cos\theta - 2)$
