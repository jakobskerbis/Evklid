---
izvirnik: f5704349a919
avtor: AI
stanje: osnutek
---
- Linear circuit
  - resistors, independent and linear controlled sources
  - the response is linear in the sources
- Superposition
  - each source separately, the others switched off
  - voltage source: short circuit; current source: open terminals
  - mistake: adding powers
- Thevenin source
  - $U_\mathrm{Th}$: open-circuit voltage
  - $R_\mathrm{Th}$: resistance with the sources switched off
  - $U = U_\mathrm{Th} - R_\mathrm{Th} I$
  - controlled sources stay: test source or $\frac{U_\mathrm{Th}}{I_\mathrm{N}}$
- Norton source
  - $I_\mathrm{N}$: short-circuit current
  - $U_\mathrm{Th} = R_\mathrm{Th} I_\mathrm{N}$
- Matching the load
  - $R_\mathrm{L} = R_\mathrm{Th}$
  - $P_\mathrm{max} = \frac{U_\mathrm{Th}^2}{4R_\mathrm{Th}}$
- Efficiency
  - equivalent source: $50\,\%$
  - original circuit: can be much less
- Uses
  - microelectrode and the input resistance of an amplifier
  - bridge with a sensor
