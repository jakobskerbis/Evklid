---
izvirnik: 5f24a9a056b9
avtor: AI
stanje: osnutek
---
- First-order recurrence
  - $a_{n+1} = q a_n + d$
  - medicine: $a_{n+1} = 0.5 a_n + 100$
- Equilibrium
  - $L = \frac{d}{1 - q}$
  - the distance to $L$ is multiplied by $q$
  - does not depend on the start
- Second-order recurrence
  - $a_{n+2} = b a_{n+1} + c a_n$
  - characteristic equation $r^2 = br + c$
  - $a_n = A r_1^n + B r_2^n$
- The constants A and B
  - from the first two terms
  - mistake: shifted indices
- Mathematical induction
  - base case at $n_0$
  - step $n \to n + 1$
  - mistake: a step without a base case
- Strong induction
  - the step uses smaller cases
  - tablets of $3$ and $5$ mg: base cases $8$, $9$, $10$
