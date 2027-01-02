---
izvirnik: 9bbe42182a36
avtor: AI
stanje: osnutek
---
- A circuit as a map
  - node: a junction of at least three wires
  - branch: the same current between two nodes
  - loop: a closed path
- Kirchhoff's laws
  - KCL: the sum of the currents at a node is $0$
  - KVL: the sum of the voltages around a loop is $0$
  - number of equations: $n - 1$ for nodes, $b - n + 1$ for loops
- Node potentials
  - the reference node has potential $0$
  - branch current: $I_1 = (U_1 - V_A)/R_1$
  - negative current: opposite direction
- Mesh currents
  - each mesh has its own current
  - shared branch: $I_a - I_b$
- Thevenin source
  - $U_\mathrm{Th}$: open-circuit voltage
  - $R_\mathrm{Th}$: voltage sources short-circuited
  - $I_\mathrm{p} = U_\mathrm{Th}/(R_\mathrm{Th} + R_\mathrm{p})$
- Star and delta
  - $R_A = R_{AB} R_{CA}/\Sigma$
  - equal resistors: $R_Y = R_\Delta/3$
  - breaks up a bridge circuit
