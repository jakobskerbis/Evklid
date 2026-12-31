---
izvirnik: 4a9a90a1f3ed
avtor: AI
stanje: osnutek
---

- Stable equilibrium
  - we measure displacements from the equilibrium position
  - one coordinate: $\omega = \sqrt{V''(q_0)/m_e}$ if $V''(q_0) > 0$
- Coupled pendulums
  - together: the coupling is not deformed, $\omega_1^2 = k/m$
  - opposite: $\omega_2^2 = (k + 2k_v)/m$
  - the oscillation passes to the other pendulum after a time $\pi/(\omega_2 - \omega_1)$
- Mass and stiffness matrices
  - $\mathbf M\ddot{\mathbf q} + \mathbf K\mathbf q = \mathbf 0$
  - both are symmetric
  - mistake: wrong sign of the coupling
- Normal mode
  - one frequency, constant ratio of displacements
  - $\det(\mathbf K - \omega^2\mathbf M) = 0$
- Orthogonality
  - $\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_s = 0$ for different frequencies
  - mistake: forgetting the mass matrix
- Normal coordinates
  - each oscillates independently of the others
  - we get the initial values by projection
- Special cases
  - zero frequency: motion without a restoring force
  - tuned damper: the machine is at rest, two resonances arise
