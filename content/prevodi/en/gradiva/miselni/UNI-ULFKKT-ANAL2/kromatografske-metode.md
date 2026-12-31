---
izvirnik: ff43bf093425
avtor: AI
stanje: osnutek
---
- Separate first
  - in the cuvette: $A = b\,(\varepsilon_1 c_1 + \varepsilon_2 c_2 + \dots)$
  - chromatogram: each peak one substance
- Partition between two phases
  - $K = c_\mathrm{S}/c_\mathrm{M}$; larger $K$, later peak
  - dead time $t_\mathrm{M} = L/u$
- Retention and selectivity
  - $k = (t_\mathrm{R} - t_\mathrm{M})/t_\mathrm{M} = K\,V_\mathrm{S}/V_\mathrm{M}$
  - $t_\mathrm{R} = t_\mathrm{M}(1 + k)$
  - $\alpha = k_2/k_1 \ge 1$
- Column efficiency
  - $N = 16\,(t_\mathrm{R}/w)^2 = 5.54\,(t_\mathrm{R}/w_{1/2})^2$
  - plate height $H = L/N$
- Resolution
  - $R_\mathrm{s} = \dfrac{2\,(t_\mathrm{R,2} - t_\mathrm{R,1})}{w_1 + w_2}$; baseline separation at $1.5$
  - Purnell: $R_\mathrm{s} = \dfrac{\sqrt N}{4}\cdot\dfrac{\alpha - 1}{\alpha}\cdot\dfrac{k_2}{1 + k_2}$
  - careful: $R_\mathrm{s} \propto \sqrt L$, not $L$
- GC and HPLC
  - GC: inert gas, volatile samples, temperature
  - HPLC: solvent, non-volatile samples, gradient
  - reversed phase $\mathrm{C_{18}}$: polar substances first
- Calibration with peak area
  - line $y = a + b\,c$, least squares
  - $c_0 = f \cdot (y - a)/b$; subtract the intercept
  - internal standard: ratio $A_x/A_\mathrm{IS}$
