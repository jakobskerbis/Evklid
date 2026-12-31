---
izvirnik: e6343f2658b5
avtor: AI
stanje: osnutek
---
- Two internal forces
  - shear force $T$, bending moment $M$
  - $M > 0$: bottom fibres in tension
  - mistake: “the stress from $F/A$”
- Cantilever
  - force at the end: $T = F$, $|M| = F a$, $M < 0$
  - $M_\mathrm{max} = FL$ at the fixed end, not under the force
- Simply supported beam
  - force in the middle: $T = \pm F/2$, $M_\mathrm{max} = FL/4$
  - uniform $q$: $M_\mathrm{max} = qL^2/8$
- Differential relations
  - $\mathrm{d}T/\mathrm{d}x = -q$, $\mathrm{d}M/\mathrm{d}x = T$
  - extremum of $M$ where $T$ changes sign
- Navier's equation
  - $\sigma = My/I$, $I = \int_A y^2\,\mathrm{d}A$
  - neutral axis through the centroid, where $\sigma = 0$
  - condition: plane cross-sections, linearly elastic material
- Section modulus
  - $\sigma_\mathrm{max} = M/W$, $W = I/(h/2)$, unit $\mathrm{mm^3}$
  - rectangle $W = bh^2/6$, circle $W = \pi d^3/32$
  - ruler: $750\,\mathrm{N\,mm}/20\,\mathrm{mm^3} = 37.5\,\mathrm{MPa}$
- Shape of the cross-section
  - tube $W = \pi(D^4 - d^4)/(32D)$
  - material far from the neutral axis carries the most
  - mistake: “$M$ in $\mathrm{N\,m}$, $W$ in $\mathrm{mm^3}$”
