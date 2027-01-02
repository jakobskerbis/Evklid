---
izvirnik: 1867c7885c8d
avtor: AI
stanje: osnutek
---
- Transmittance
  - $T = I/I_0$, between $0$ and $1$
  - layers multiply: $0.7^3 = 0.343$
- Absorbance
  - $A = -\log_{10} T = \log_{10}(I_0/I)$
  - careful: $A = 0.30$ is not $30\,\%$ absorbed
- Beer–Lambert law
  - $A = \varepsilon\, b\, c$; $\varepsilon$ in $\mathrm{L\,mol^{-1}\,cm^{-1}}$
  - from $\mathrm{d}I = -k\,c\,I\,\mathrm{d}x$; $\varepsilon = k/\ln 10$
  - monochromatic light, dilute solution, no equilibria
- Additivity and deviations
  - $A(\lambda) = b\sum_i \varepsilon_i(\lambda)\,c_i$; two substances, two $\lambda$
  - stray light lowers the measured $A$
- Calibration line
  - standards, linear up to $A \approx 1$
  - dilute; $\gamma_0 = f \cdot \gamma$, $f = V_2/V_1$
- UV-VIS
  - molecules, broad peaks, we measure at $\lambda_{\max}$
  - source, monochromator, cuvette, detector
  - UV: quartz cuvette
- AAS
  - free atoms: flame or graphite furnace
  - lines about $0.005\,\mathrm{nm}$ wide
  - a hollow cathode lamp for each element
