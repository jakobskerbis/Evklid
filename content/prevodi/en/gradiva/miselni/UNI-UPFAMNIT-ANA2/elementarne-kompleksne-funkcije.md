---
izvirnik: b136d6aafe94
avtor: AI
stanje: osnutek
---
- Definition by a series
  - $e^{z} = \sum \frac{z^{n}}{n!}$, $z \in \mathbb{C}$
  - converges absolutely for every complex $z$
- Euler's formula
  - $e^{ix} = \cos x + i\sin x$
  - a point on the unit circle, angle in radians
  - $e^{i\pi} = -1$, $e^{i\pi/2} = i$
- General exponent
  - $e^{x+iy} = e^{x}(\cos y + i\sin y)$
  - magnitude $|e^{z}| = e^{\operatorname{Re} z}$, direction $\operatorname{Im} z$
  - mistake: “$e^{x+iy} = e^{x} + e^{iy}$”
- Properties
  - $e^{z+w} = e^{z}e^{w}$
  - $e^{z} \neq 0$, but it is not always positive
  - period $2\pi i$, not injective
- Cosine and sine
  - $\cos z = \frac{e^{iz}+e^{-iz}}{2}$, $\sin z = \frac{e^{iz}-e^{-iz}}{2i}$
  - they are not bounded: $\cos i \approx 1.543$
  - addition formulas from $e^{i(a+b)} = e^{ia}e^{ib}$
- Logarithm
  - $w = \ln|z| + i(\varphi + 2k\pi)$, $z \neq 0$
  - multivalued; principal branch $\varphi \in (-\pi, \pi]$
  - $e^{z} = -2$: $z = \ln 2 + i(2k+1)\pi$
