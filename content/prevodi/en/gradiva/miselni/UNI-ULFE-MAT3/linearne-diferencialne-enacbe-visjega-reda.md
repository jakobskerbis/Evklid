---
izvirnik: 5ad5cabce048
avtor: AI
stanje: osnutek
---
- Order of the equation
  - every energy store adds one order
  - order $n$ needs $n$ initial conditions
- Solution space
  - superposition: $y_h = C_1y_1 + \cdots + C_ny_n$
  - independence is checked by $W \neq 0$
- Characteristic polynomial
  - the trial solution $e^{\lambda t}$ gives $P(\lambda) = 0$
  - pair $\alpha \pm i\beta$: $e^{\alpha t}\cos\beta t$, $e^{\alpha t}\sin\beta t$
- Multiple zero
  - add the factors $1, t, \ldots, t^{m-1}$
  - three identical RC stages: $(\lambda+1)^3 = 0$
- Stability
  - all zeros to the left of the imaginary axis
  - third order: $a > 0$, $c > 0$, $ab > c$
  - three stages in a loop: limit $K = 8$
- Trial solution
  - $y_p = t^sQ(t)e^{\mu t}$
  - $s$ is the multiplicity of the zero $\mu$
  - determine the constants only from $y_h + y_p$
- Variation of constants
  - works for every continuous right-hand side
  - the leading coefficient must be $1$
