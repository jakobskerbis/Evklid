---
izvirnik: 4e2e4c484a32
avtor: AI
stanje: osnutek
---
- Linear equation
  - $y'' + p(x)y' + q(x)y = f(x)$
  - two initial conditions: $y(x_0)$ and $y'(x_0)$
- Homogeneous equation
  - superposition: $y_h = C_1y_1 + C_2y_2$
  - independence: $W = y_1y_2' - y_1'y_2 \neq 0$
- Characteristic equation
  - $\lambda^2 + a\lambda + b = 0$, $D = a^2 - 4b$
  - $D > 0$: $C_1e^{\lambda_1x} + C_2e^{\lambda_2x}$
  - $D = 0$: $(C_1 + C_2x)e^{\lambda x}$
- Complex zeros
  - $\alpha \pm i\beta$: $e^{\alpha x}(C_1\cos\beta x + C_2\sin\beta x)$
  - $y'' + \omega^2y = 0$: harmonic oscillation
- Non-homogeneous equation
  - $y = y_h + y_p$
  - the trial solution has the form of the right-hand side
  - determine the constants only from the complete solution
- Resonance of the trial solution
  - multiply the trial solution by $x^k$
  - $k$ is the multiplicity of the corresponding zero
- Oscillation
  - $m\ddot x + b\dot x + kx = F$
  - damping: underdamped, critical, overdamped
  - resonance at $\Omega \approx \omega_0$
