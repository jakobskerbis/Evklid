---
izvirnik: ee6e09676358
avtor: AI
stanje: osnutek
---
- Strips and step
  - $n$ strips have $n+1$ readings
  - $h = \frac{b-a}{n}$
  - mistake: the mean of the readings times the length
- Trapezium rule
  - a line replaces the curve in a strip
  - the end readings count half
  - example: power over time gives energy
- Simpson's rule
  - a parabola through three neighbouring points
  - weights $1, 4, 2, 4, 1$, all times $\frac{h}{3}$
  - $n$ must be even
- Error bound
  - trapezium: $\frac{(b-a)M_2}{12}h^2$
  - Simpson: $\frac{(b-a)M_4}{180}h^4$
  - $M_2$, $M_4$: greatest values on the whole interval
- Order of the method
  - half of $h$: the error is $4$ or $16$ times smaller
  - Simpson is exact for polynomials up to degree three
- Runge's estimate
  - $I - T_{2n} \approx \frac{T_{2n} - T_n}{3}$
  - added to $T_{2n}$ it gives the Simpson value
- When it fails
  - $\sqrt{x}$ near $0$: the second derivative is not bounded
  - noisy measurements: the factors $4$ and $16$ do not hold
