---
izvirnik: c0e54505363f
avtor: AI
stanje: osnutek
---

- Integer program
  - a linear program with integer variables
  - binary: $x_j \in \{0, 1\}$, yes or no
  - mixed: only some variables are integers
- Linear relaxation
  - we drop the requirement for integers
  - maximum: $z^* \le \bar z$, minimum: $\bar C \le C^*$
  - a rounded solution can be infeasible
- Branching
  - $x_j \le \lfloor v \rfloor$ or $x_j \ge \lfloor v \rfloor + 1$
  - no integer solution is lost
- Closing nodes
  - the relaxation is infeasible
  - the optimum of the relaxation is an integer solution
  - the bound is no better than the record
- End and guarantee
  - there are no more open nodes
  - bounded integer variables: a finite tree
  - gap $g = \frac{z_m - z_r}{z_r}$
- Modelling decisions
  - start-up: cost $Fu$, condition $x \le Mu$
  - at most one choice: $u + v \le 1$
  - tighter constraints give a better bound
