---
izvirnik: cf7f45fa0859
avtor: AI
stanje: osnutek
---
- Sinusoidal voltage
  - $u = U_\mathrm{m}\sin\omega t$, $\omega = 2\pi f$
  - $50\,\mathrm{Hz}$: $\omega \approx 314\,\mathrm{s^{-1}}$, $T = 20\,\mathrm{ms}$
- RMS value
  - $U = U_\mathrm{m}/\sqrt{2}$, holds only for a sine
  - $230\,\mathrm{V}$ rms, peak $325\,\mathrm{V}$
- Phasors
  - length is the rms value, angle is the phase
  - phase angle $\varphi$ between $U$ and $I$
- Reactances
  - $X_L = \omega L$, current lags by $90^\circ$
  - $X_C = 1/(\omega C)$, current leads by $90^\circ$
  - unit $\Omega$; $X_C$ falls with frequency
- Impedance
  - $Z = \sqrt{R^2 + (X_L - X_C)^2}$, $I = U/Z$
  - $\cos\varphi = R/Z$; mistake: “$Z = R + X_L$”
  - resonance $\omega_0 = 1/\sqrt{LC}$, $Z = R$
- Three powers
  - $P = UI\cos\varphi$ in $\mathrm{W}$, counted by the meter
  - $Q = UI\sin\varphi$ in $\mathrm{var}$, $S = UI$ in $\mathrm{VA}$
  - $S^2 = P^2 + Q^2$; $UI$ is not active power
- Compensation
  - parallel capacitor, $Q_C = \omega C U^2$
  - $Q_C = P(\tan\varphi_1 - \tan\varphi_2)$, $P$ stays
  - example: $53\,\mu\mathrm{F}$, current from $8$ to $5.9\,\mathrm{A}$
