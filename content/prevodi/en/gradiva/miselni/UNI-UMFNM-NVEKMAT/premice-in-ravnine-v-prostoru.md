---
izvirnik: 1b5b0fa46763
avtor: AI
stanje: osnutek
---
- Equation of a line
  - $\vec r = \vec r_A + t\,\vec e$, direction vector $\vec e \ne \vec 0$
  - canonical: $\frac{x - x_0}{e_1} = \frac{y - y_0}{e_2} = \frac{z - z_0}{e_3}$
- Equation of a plane
  - $ax + by + cz = d$, normal $\vec n = (a, b, c)$
  - through three points: $\vec n = \overrightarrow{AB} \times \overrightarrow{AC}$
  - careful: a single equation is not a line
- Position of two lines
  - coincident, parallel, intersecting, skew
  - they intersect: $\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2) = 0$
  - point of intersection: different parameters $t$ and $s$
- Line and plane
  - $\vec e \cdot \vec n \ne 0$: substitute, solve for $t$
  - $\vec e \cdot \vec n = 0$: parallel or lying in the plane
- Two planes
  - parallel normals: parallel or coincident
  - line of intersection with direction $\vec n_1 \times \vec n_2$
- Distances
  - point–plane: $\frac{|ax_1 + by_1 + cz_1 - d|}{|\vec n|}$
  - point–line: $\frac{|\overrightarrow{AT} \times \vec e|}{|\vec e|}$
  - skew lines: $\frac{|\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2)|}{|\vec e_1 \times \vec e_2|}$
- Angles
  - two lines, two planes: $\cos\varphi$ with the absolute value
  - line and plane: $\sin\varphi = \frac{|\vec e \cdot \vec n|}{|\vec e|\,|\vec n|}$
