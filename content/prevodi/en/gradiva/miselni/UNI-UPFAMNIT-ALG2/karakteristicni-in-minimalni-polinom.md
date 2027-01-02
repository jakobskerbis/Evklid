---
izvirnik: 5fd0d9492a46
avtor: AI
stanje: osnutek
---
- Characteristic polynomial
  - $p_A(\lambda) = \det(\lambda I - A)$, monic, of degree $n$
  - $2 \times 2$: $\lambda^2 - (\operatorname{tr} A)\lambda + \det A$
  - its zeros are the eigenvalues
- Cayley-Hamilton theorem
  - $p_A(A) = 0$ for every matrix
  - mistake: a “proof” with $\det(AI - A)$
- Lowering powers
  - $A^2 = 1.1A - 0.28I$, so $A^3 = 0.93A - 0.308I$
  - $A^{-1}$ from $p_A(A) = 0$, if $\det A \ne 0$
- Minimal polynomial
  - monic, of lowest degree, $m_A(A) = 0$
  - divides $p_A$, has the same zeros
- Finding $m_A$
  - candidates: divisors of $p_A$ with all the zeros
  - check from the lowest degree up
- Diagonalisability
  - $m_A$ has only simple zeros
  - same $p_A$, different $m_A$: $B$ and $C$
  - a repeated zero of $p_A$ does not decide yet
