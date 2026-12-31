---
izvirnik: 0844f2862989
avtor: AI
stanje: osnutek
---
- Spectrum of a signal
  - $F(\omega) = \int_{-\infty}^\infty f(t)e^{-i\omega t}\,dt$
  - condition: $f$ absolutely integrable
  - $F(0)$ is the area of the signal
- Inversion formula
  - factor $\frac{1}{2\pi}$, exponential $e^{i\omega t}$
  - at a jump the midpoint of the jump
- Duration and width
  - shorter signal, wider spectrum
  - pulse on $[-a, a]$: $\frac{2\sin a\omega}{\omega}$
- Exponential pair
  - $e^{-at}$, $t \ge 0$: $\frac{1}{a + i\omega}$
  - $e^{-a|t|}$: $\frac{2a}{a^2 + \omega^2}$
- Rules of calculation
  - delay: factor $e^{-i\omega t_0}$
  - derivative: factor $i\omega$
- Convolution
  - $(f * g)(t) = \int f(\tau)g(t - \tau)\,d\tau$
  - $\mathcal{F}\{f * g\} = F \cdot G$
- Moving average
  - $H = \frac{\sin(\omega T/2)}{\omega T/2}$
  - zero for a whole number of periods
- Parseval's identity
  - $\int|f|^2\,dt = \frac{1}{2\pi}\int|F|^2\,d\omega$
  - the energy stays the same
