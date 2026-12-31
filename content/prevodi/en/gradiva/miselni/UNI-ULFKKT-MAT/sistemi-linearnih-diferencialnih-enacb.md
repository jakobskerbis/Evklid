---
izvirnik: f97f436c9b35
avtor: AI
stanje: osnutek
---

- Writing with a matrix
  - $\dot{\vec{x}} = A\vec{x}$
  - A → B → C: lower triangular matrix
- Existence and superposition
  - exactly one solution for every $\vec{x}(0)$
  - the solutions form a space of dimension $n$
- Eigenvectors
  - trial solution $\vec{v}e^{\lambda t}$, $A\vec{v} = \lambda\vec{v}$
  - $\vec{x} = \sum C_i\vec{v}_ie^{\lambda_it}$
  - constants from the initial condition
- Complex eigenvalues
  - $\alpha \pm i\beta$: oscillation with the envelope $e^{\alpha t}$
  - the real and imaginary parts of the solution
- Double eigenvalue
  - generalised vector: $(A - \lambda I)\vec{w} = \vec{v}$
  - the term $t\,e^{\lambda t}$
- Consecutive reactions
  - $t_{\max} = \ln(k_1/k_2)/(k_1 - k_2)$
  - symmetric in $k_1$ and $k_2$
  - $k_2 \gg k_1$: steady state
- Stability
  - all $\operatorname{Re}\lambda < 0$
  - the slowest mode determines the settling
