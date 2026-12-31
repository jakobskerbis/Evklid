---
izvirnik: 327fafb45d34
avtor: AI
stanje: osnutek
---
- Adjoint
  - $\langle Ax, y\rangle = \langle x, A^*y\rangle$
  - in an orthonormal basis $A^* = A^T$
- Orthogonal map
  - $Q^TQ = I$, preserves lengths and angles
  - $\det Q = \pm 1$: rotation or reflection
  - careful: perpendicular columns are not enough, they must be unit vectors
- Self-adjoint map
  - $A^T = A$, Hermitian in the complex case
  - the eigenvalues are real
  - eigenvectors of different eigenvalues are perpendicular
- Spectral theorem
  - $A = QDQ^T$, the columns of $Q$ are eigenvectors
  - $A = \lambda_1 q_1q_1^T + \dots + \lambda_n q_nq_n^T$
  - holds exactly for symmetric real matrices
- Quadratic form
  - $q = x^TAx$, halve the mixed coefficient
  - principal axes: $q = \sum \lambda_i u_i^2$
  - ellipse $q = c$: semi-axes $\sqrt{c/\lambda_i}$
- Definiteness
  - positive definite: all $\lambda_i > 0$
  - for $2 \times 2$: $\det A > 0$ and $\operatorname{tr} A > 0$
  - different signs: indefinite, a hyperbola
