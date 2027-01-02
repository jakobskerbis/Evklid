---
izvirnik: d6928bc615c6
avtor: AI
stanje: osnutek
---
- Centre of gravity and stability
  - the point where the whole weight acts
  - stable when above the base of support
- A tempting shortcut
  - the middle of the outline is wrong
  - L-shape: $(20, 15)$ instead of $(30, 25)\,\text{mm}$
- Weighted mean
  - $x_T = \sum A_i x_i / \sum A_i$
  - first moment of area $A_i x_i$ in mm³
  - mistake: a plain average of the centres
- Known centroids
  - triangle $h/3$, semicircle $4r/(3\pi)$
  - hemisphere $3r/8$, cone $h/4$
  - an axis of symmetry contains the centroid
- Holes and solids
  - a hole has a negative area
  - solids: weights $V_i$ or $m_i$
- Pappus-Guldin
  - surface area $A = 2\pi r_T s$
  - volume $V = 2\pi r_T A$
  - mistake: the distance of the edge instead of the centroid
