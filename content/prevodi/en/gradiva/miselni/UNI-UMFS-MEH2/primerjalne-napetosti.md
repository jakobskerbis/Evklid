---
izvirnik: 633721bb7950
avtor: AI
stanje: osnutek
---
- Tensile test
  - $R_e$ for ductile materials, $R_m$ for brittle ones
  - $\sigma_{\mathrm{allow}} = \dfrac{R_e}{\nu}$
- Equivalent stress
  - a uniaxial stress that is equally dangerous
  - condition $\sigma_{\mathrm{eq}} \le \sigma_{\mathrm{allow}}$
- Principal stresses
  - $\sigma_1 \ge \sigma_2 \ge \sigma_3$
  - plane stress: the third is $0$
- Brittle materials
  - $\sigma_{\mathrm{eq}} = \sigma_1$, compare with $R_m$
  - spaghetti breaks along a helix at $45^\circ$
- Tresca
  - $\sigma_{\mathrm{eq}} = \sigma_1 - \sigma_3$
  - mistake: $\sigma' - \sigma''$ without the zero
- Von Mises
  - square root of half the sum of the squared differences
  - hydrostatic pressure gives $\sigma_{\mathrm{eq}} = 0$
- Bending with torsion
  - Mises $\sqrt{\sigma^2 + 3\tau^2}$
  - Tresca $\sqrt{\sigma^2 + 4\tau^2}$
  - Tresca is stricter, by at most $15.5\,\%$
