---
izvirnik: 0325480aef45
avtor: AI
stanje: osnutek
---
- Vector space
  - addition and multiplication by a scalar
  - examples $\mathbb{R}^n$, $\mathbb{R}_n[x]$, $\mathbb{R}^{m \times n}$
- Subspace
  - $\mathbf{0} \in U$ and $\alpha u + \beta v \in U$
  - the solutions of $A\mathbf{x} = \mathbf{0}$ are a subspace
  - careful: the line $y = 2x + 1$ is not a subspace
- Linear span
  - $\mathcal{L}\{v_1, \ldots, v_k\}$: all linear combinations
  - a redundant vector does not enlarge the span
- Linear independence
  - $\sum \alpha_i v_i = \mathbf{0} \Rightarrow$ all $\alpha_i = 0$
  - test: rank or $\det A \neq 0$
  - careful: pairwise non-parallel does not yet mean independent
- Basis and coordinates
  - independent and spans $V$
  - the expression $v = \sum \alpha_i b_i$ is unique
- Dimension
  - the number of vectors in a basis, not of components
  - $\dim \mathbb{R}^n = n$, $\dim \mathbb{R}_n[x] = n + 1$
  - more than $n$ vectors are dependent
- Basis of the solution set
  - $\dim U$ is the number of free variables
  - example in $\mathbb{R}^4$: two equations, $\dim U = 2$
