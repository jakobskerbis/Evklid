---
izvirnik: a99d0b8026a7
avtor: AI
stanje: osnutek
---
- Diagram and boundary
  - streams that cross the boundary
  - mass fraction $w_i$, mole fraction $y_i$
- General balance
  - accumulation = in − out + generation − consumption
  - steady state: accumulation is zero
- Conserved quantities
  - mass and atoms, without nuclear reactions
  - mistake: conserving the total moles
- Independent equations
  - $N$ components, at most $N$ balances
  - count the unknowns before you calculate
- Mixing
  - $\dot m_1(w - w_1) = \dot m_2(w_2 - w)$
  - add masses, not volumes
- Conversion
  - the fraction of the reactant fed in that reacts
  - $\dot n_{i,\mathrm{izst}} = \dot n_{i,\mathrm{vst}} + \nu_i\dot\xi$
- Recycle
  - $X_\mathrm{tot} = \frac{X}{1 - \varphi(1 - X)}$
  - the overall boundary does not cut the recycle
- Purge
  - removes an inert from the loop
  - $\dot n_0y_0 = \dot n_\mathrm{purge}y_\mathrm{purge}$
