---
izvirnik: db911b6b6f78
avtor: AI
stanje: osnutek
---
- Several conditions at once
  - equations give one solution, inequalities a region
  - basketball: $30$ baskets, $58$ points
- Gaussian elimination: triangular form
  - remove $x$ from the 2nd and 3rd equations
  - then $y$ from the 3rd equation using the new second one
  - always transform the right-hand side together with the left
- Back substitution
  - first $z$, then $y$, finally $x$
  - check in the original equations
- Special cases
  - $0 = c$, $c \neq 0$: no solution
  - $0 = 0$: infinitely many solutions, $z = t$
- One unknown
  - solve each inequality separately
  - intersection of intervals, e.g. $(-2, 4]$
  - reverse the sign when dividing by a negative number
- Half-plane
  - the boundary is the line $ax + by = c$
  - a test point chooses the side, e.g. $(0, 0)$
  - $<$, $>$ dashed; $\le$, $\ge$ solid
- Intersection of half-planes
  - a region, often a triangle
  - check with a point inside
