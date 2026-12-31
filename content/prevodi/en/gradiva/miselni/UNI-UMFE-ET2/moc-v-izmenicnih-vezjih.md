---
izvirnik: 1e7ddfdbaf5c
avtor: AI
stanje: osnutek
---
- Instantaneous power
  - $p = ui$ oscillates at twice the frequency
  - for a coil and a capacitor it is also negative
- Three powers
  - $P = UI\cos\varphi$ in W, $Q = UI\sin\varphi$ in var
  - $S = UI$ in VA, $S^2 = P^2 + Q^2$
- Complex power
  - $\underline S = \underline U\,\underline I^{*} = P + \mathrm{j}Q$
  - mistake: forgetting the conjugate
- Boucherot's theorem
  - you add $P$ and $Q$ separately
  - $S$ and the load currents do not add up
- Compensation
  - capacitor in parallel, $P$ stays the same
  - $\lvert Q_C\rvert = P(\tan\varphi_1 - \tan\varphi_2)$
  - smaller current, smaller losses $I^2R$
- Load matching
  - $\underline Z_\mathrm{L} = \underline Z_g^{*}$, $P_\mathrm{max} = U_g^2/(4R_g)$
  - resistor only: $R_\mathrm{L} = \lvert\underline Z_g\rvert$
  - efficiency only $50\,\%$
