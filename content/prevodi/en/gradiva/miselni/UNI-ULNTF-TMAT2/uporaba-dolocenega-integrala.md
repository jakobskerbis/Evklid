---
izvirnik: 0e82327ba8e6
avtor: AI
stanje: osnutek
---
- Thin slices
  - cut up, write the contribution of one slice, integrate
  - the strip $f(x)\,dx$ gives $A = \int_a^b f(x)\,dx$ for $f \ge 0$
- Graph below the axis
  - $A = \int_a^b |f(x)|\,dx$, split at the zeros
  - $\int_0^{2\pi} \sin x\,dx = 0$, but the area is $4$
  - mistake: “taking the integral to be the area”
- Region between two curves
  - $A = \int_a^b (f - g)\,dx$, upper minus lower
  - limits: solve $f(x) = g(x)$
  - $y = 2x$ and $y = x^2$: $A = \frac{4}{3}$
- Solid of revolution
  - $V = \pi \int_a^b f^2\,dx$, a slice is a cylinder
  - $y = \sqrt{x}$ on $[0, 4]$: $V = 8\pi$
  - mistake: forgetting the square
- Hollow solid
  - $V = \pi \int_a^b (f^2 - g^2)\,dx$, a slice is a ring
  - mistake: “$\pi \int (f - g)^2\,dx$”
- Arc length
  - $L = \int_a^b \sqrt{1 + f'^2}\,dx$
  - under the root is the derivative, not $f$
  - an arc is at least as long as its chord
