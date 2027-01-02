---
izvirnik: 7f262f00e7d4
avtor: AI
stanje: osnutek
---

- Complex amplitude
  - $x(t) = \operatorname{Re}(X\mathrm e^{\mathrm j\omega t})$
  - the time derivative is multiplication by $\mathrm j\omega$
  - a positive phase means leading
- Impedance
  - $Z_R = R$, $Z_L = \mathrm j\omega L$, $Z_C = \frac{1}{\mathrm j\omega C}$
  - the rules for resistors hold here too
- RC filter
  - low-pass $H = \frac{1}{1 + \mathrm j\omega RC}$
  - cut-off frequency $\omega_m = \frac{1}{RC}$, where $|H| = \frac{1}{\sqrt 2}$
- Loading
  - the next stage changes the previous one
  - two identical filters: at $\omega RC = 1$ a third instead of a half
- Series resonance
  - $\omega_0 = \frac{1}{\sqrt{LC}}$
  - width $\Delta\omega = \frac{\omega_0}{Q} = \frac{R}{L}$
- Width and time
  - $\Delta\omega\,\tau_E = 1$, $\tau_E$ is the energy decay time
  - a narrow band means long ringing
- Average power
  - $\bar P = \frac{1}{2}\operatorname{Re}(UI^*)$
