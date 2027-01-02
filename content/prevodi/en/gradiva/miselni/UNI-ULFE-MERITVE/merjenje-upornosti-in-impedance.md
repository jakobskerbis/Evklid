---
izvirnik: 05fcc61b9c97
avtor: AI
stanje: osnutek
---
- Voltmeter-ammeter method
  - $R_m = \dfrac{U}{I}$, unit $\Omega$
  - error due to $R_A$ and $R_V$
- Circuit A
  - voltmeter directly across the test resistor
  - $R_x = \dfrac{U}{I - U/R_V}$, $R_m$ too small
- Circuit B
  - ammeter directly in the branch of the test resistor
  - $R_x = \dfrac{U}{I} - R_A$, $R_m$ too large
- Choosing the circuit
  - limiting resistance $R_g = \sqrt{R_A R_V}$
  - below $R_g$ circuit A, above it B
- Wheatstone bridge
  - null method, the indicator shows zero
  - $R_x R_4 = R_2 R_3$
  - mistake: you multiply adjacent arms
- Impedance
  - $Z = \dfrac{U}{I}$ with rms values
  - $Z = \sqrt{R^2 + X_L^2}$, $X_L = 2\pi f L$
  - an ohmmeter shows only $R$
- AC bridge
  - $Z_x Z_4 = Z_2 Z_3$ in complex form
  - you adjust two elements
