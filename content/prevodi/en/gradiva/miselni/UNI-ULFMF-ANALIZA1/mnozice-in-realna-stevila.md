---
izvirnik: d9e96b5ca5df
avtor: AI
stanje: osnutek
---
- Sets
  - $A \cup B$, $A \cap B$, $A \setminus B$
  - $\mathbb{N} \subseteq \mathbb{Z} \subseteq \mathbb{Q} \subseteq \mathbb{R}$
- Upper and lower bounds
  - $a \le M$ for every $a \in A$
  - $[0, 1)$: the upper bounds are all numbers $\ge 1$
- Supremum and infimum
  - least upper, greatest lower bound
  - $\max A$ only if $\sup A \in A$
  - mistake: “$\sup [0, 1)$ does not exist”
- The epsilon condition
  - for every $\varepsilon > 0$ there exists $a > M - \varepsilon$
  - $\{1 - \tfrac1n\}$: choose $n > \tfrac1\varepsilon$
- Completeness axiom
  - non-empty, bounded above: it has a $\sup$ in $\mathbb{R}$
  - in $\mathbb{Q}$ it does not hold: $x^2 < 2$
  - $\inf A = -\sup(-A)$
- Archimedean property
  - $\mathbb{N}$ is not bounded above
  - $\inf\{\tfrac1n\} = 0$
- Mathematical induction
  - base case $T(n_0)$, step $T(n) \Rightarrow T(n+1)$
  - $2^n > n^2$ for $n \ge 5$
  - mistake: the step without the base case
