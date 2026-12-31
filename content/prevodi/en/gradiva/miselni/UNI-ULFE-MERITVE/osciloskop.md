---
izvirnik: 4ece7e7dc0f6
avtor: AI
stanje: osnutek
---

- Reading the screen
  - $u = k_y y$, $t = k_x x$
  - $U_p = U_{pp}/2$, sine $U_{eff} = U_p/\sqrt{2}$
  - mistake: the 10:1 probe is not set
- Triggering
  - level and slope determine the start of the acquisition
  - auto, normal, single mode
  - level outside the signal: auto drifts, normal freezes
- Probe and coupling
  - compensation: $R_1 C_1 = R_2 C_2$
  - AC coupling removes the DC component
- Bandwidth
  - $t_r \approx 0.35/B$
  - $t_m = \sqrt{t_s^2 + t_o^2}$
- Phase shift
  - $\varphi = 360^\circ \cdot \Delta t/T$
  - current from the voltage across the measuring resistor
- Sampling
  - condition $f_s > 2 f_{max}$
  - aliasing to $|f - k f_s|$
- Frequency display
  - resolution $\Delta f = 1/T_z$
  - display up to $f_s/2$, a window against leakage
