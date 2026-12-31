---
izvirnik: cda4a66ddec6
avtor: AI
stanje: osnutek
---
- Distribution of material
  - the same area, different stiffness
  - a ruler on edge is $100$ times stiffer
- Second moment of area
  - $I_y = \int_A z^2\,\mathrm{d}A$, always positive
  - rectangle $I = \dfrac{b h^3}{12}$, unit $\mathrm{mm^4}$
  - mistake: swapping $I_y$ and $I_z$
- Steiner's theorem (parallel axis theorem)
  - $I_y = I_{y_T} + a^2 A$
  - first the overall centroid, then each part
  - mistake: a sum without the $a^2 A$ terms
- Product moment of area
  - $I_{yz} = \int_A y z\,\mathrm{d}A$, can be negative
  - an axis of symmetry gives $I_{yz} = 0$
- Principal axes
  - $I_{1{,}2} = I_s \pm R$
  - $\tan 2\varphi_0 = \dfrac{2 I_{yz}}{I_z - I_y}$
  - check: which axis has $I_1$
- Section modulus
  - $W = \dfrac{I}{e_{\max}}$, $\sigma_{\max} = \dfrac{M}{W}$
  - rectangle $W = \dfrac{b h^2}{6}$
  - asymmetric cross-section: the smaller $W$ governs
