---
izvirnik: 019aae40f1b7
avtor: AI
stanje: osnutek
---

- Frequency response
  - we substitute $s = \mathrm{j}\omega$, where $\omega = 2\pi f$
  - a sine stays a sine with the same frequency
  - condition: all poles have a negative real part
- Bode plot
  - magnitude $20\log_{10}|G|$ in dB, phase in degrees
  - series connection: the plots add up
- First order
  - corner at $1/T$: $-3\,\mathrm{dB}$ and $-45^\circ$
  - then $-20\,\mathrm{dB}$ per decade
  - the bandwidth is $1/T$
- Resonance
  - peak when $\zeta < 1/\sqrt{2}$
  - $M_r = \frac{1}{2\zeta\sqrt{1 - \zeta^2}}$
- Nyquist plot
  - the curve $G(\mathrm{j}\omega)$ in the complex plane
  - first order: a semicircle of radius $K/2$
- Nyquist criterion
  - stable open loop: the curve does not encircle $-1$ and does not pass through it
  - also holds with dead time
- Stability margins
  - phase margin at $|L| = 1$, gain margin at $-180^\circ$
  - the greatest delay is $\varphi_m/\omega_c$, angle in radians
