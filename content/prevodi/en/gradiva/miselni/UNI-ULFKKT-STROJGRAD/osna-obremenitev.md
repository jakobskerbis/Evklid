---
izvirnik: fe3fbb804c93
avtor: AI
stanje: osnutek
---
- Extension of a bar
  - $\Delta L = \dfrac{FL}{EA}$, calculate in $\mathrm{N}$, $\mathrm{mm}$, $\mathrm{MPa}$
  - axial stiffness $EA$, spring $k = EA/L$
  - section by section: $\Delta L = \sum_i \dfrac{N_i L_i}{E_i A_i}$
- Uniform stress
  - $\sigma = N/A$, $N$ by the method of sections
  - plane cross-sections, Saint-Venant's principle
- Strength condition
  - $|\sigma| \le \sigma_\mathrm{allow} = R_\mathrm{e}/S$
  - a slender bar in compression: buckling as well
- Thermal expansion
  - $\Delta L_T = \alpha\,\Delta T\,L$, without the cross-section
  - steel $\alpha = 12 \cdot 10^{-6}\,\mathrm{K^{-1}}$
- Bar fixed at both ends
  - $\sigma_T = -E\alpha\,\Delta T$, heating gives compression
  - independent of length and cross-section
  - mistake: “no extension, no stress”
- Gap
  - contact at $\alpha\,\Delta T_d\,L = \delta$
  - $\sigma = -E\,\dfrac{\alpha\,\Delta T\,L - \delta}{L}$
- Statically indeterminate
  - equilibrium and compatibility of deformations
  - $\varepsilon = \sigma/E + \alpha\,\Delta T$
