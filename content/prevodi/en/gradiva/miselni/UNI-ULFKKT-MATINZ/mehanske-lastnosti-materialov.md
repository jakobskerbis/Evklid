---
izvirnik: 72d7cbf95ffc
avtor: AI
stanje: osnutek
---
- Tensile test
  - $\sigma = \frac{F}{S_0}$ in $\mathrm{MPa}$, $\varepsilon = \frac{\Delta L}{L_0}$
  - mistake: $S = \pi d^2$ instead of $\frac{\pi d^2}{4}$
- Elasticity
  - Hooke's law $\sigma = E\,\varepsilon$, uniaxial
  - steels $E \approx 210\,\mathrm{GPa}$, treatment does not change it
  - $\Delta L = \frac{F L_0}{E S_0}$, $U_\mathrm{p} = \frac{R_e^2}{2E}$
- Yielding and strength
  - $R_e$ or $R_{p0{,}2}$: start of permanent deformation
  - $R_m = \frac{F_{\max}}{S_0}$, always the original cross-section
- Ductility
  - $A = \frac{L_u - L_0}{L_0}$
  - $Z = 1 - \frac{d_u^2}{d_0^2}$
- True stress
  - $\sigma_\mathrm{p} = \sigma(1 + \varepsilon)$ until necking starts
  - after $R_m$ the force falls, the true stress rises
- Hardness
  - Vickers, Brinell, Rockwell: indentation
  - $\mathrm{HV} = 0.1891\,\frac{F}{d^2}$, $R_m \approx 3.3 \cdot \mathrm{HV}$
- Impact toughness
  - Charpy: $\mathrm{KV} = mg(h_1 - h_2)$ in $\mathrm{J}$
  - BCC has a transition temperature, FCC does not
  - quenching: hard and brittle, hence tempering
