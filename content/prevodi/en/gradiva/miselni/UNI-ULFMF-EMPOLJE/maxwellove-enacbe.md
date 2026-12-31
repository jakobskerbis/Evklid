---
izvirnik: 1f651876fe91
avtor: AI
stanje: osnutek
---

- Displacement current
  - from the conservation of charge: $\nabla\cdot\vec j = -\frac{\partial\varrho}{\partial t}$
  - $\vec j_D = \varepsilon_0\frac{\partial\vec E}{\partial t}$, unit $\mathrm{A/m^2}$
- Four equations
  - sources: $\nabla\cdot\vec D = \varrho_{\mathrm{free}}$, $\nabla\cdot\vec B = 0$
  - $\nabla\times\vec E = -\frac{\partial\vec B}{\partial t}$
  - $\nabla\times\vec H = \vec j_{\mathrm{free}} + \frac{\partial\vec D}{\partial t}$
- Boundary conditions
  - continuous: tangential $\vec E$, normal $\vec B$
  - $\vec D$ jumps by the surface charge, $\vec H$ by the surface current
- Waves
  - speed $\frac{1}{\sqrt{\mu\varepsilon}}$, in empty space $c$
  - polarisation: linear, circular, elliptical
- Energy flux
  - $\vec S = \vec E\times\vec H$ in $\mathrm{W/m^2}$
  - energy flows into a capacitor through its lateral surface
- Skin depth
  - $\delta = \sqrt{\frac{2}{\mu\sigma\omega}}$ when $\sigma \gg \omega\varepsilon$
  - copper at $50\,\mathrm{Hz}$: $9.2\,\mathrm{mm}$
- Two potentials
  - $\vec E = -\nabla\varphi - \frac{\partial\vec A}{\partial t}$
  - a gauge transformation changes the potentials, not the fields
- Quasi-static approximation
  - the device is small compared with $c/\omega$
  - corrections of order $(\omega\ell/c)^2$
