---
izvirnik: 55d6ada152d2
avtor: AI
stanje: osnutek
---
- Definition
  - $A\vec{v} = \lambda\vec{v}$, $\vec{v} \neq \vec{0}$
  - what matters is the direction: $c\vec{v}$ is also an eigenvector
- Characteristic polynomial
  - $p_A(\lambda) = \det(A - \lambda I) = 0$
  - order $2$: $\lambda^2 - \operatorname{tr}(A)\,\lambda + \det A$
  - check: the sum is the trace, the product the determinant
- Eigenspace
  - solve $(A - \lambda I)\vec{v} = \vec{0}$, solutions with parameters
  - $E_\lambda = \ker(A - \lambda I)$
- Multiplicities
  - $1 \le$ geometric $\le$ algebraic
  - careful: a double zero does not necessarily give two vectors
- Special cases
  - triangular matrix: eigenvalues on the diagonal
  - invertible if and only if $0$ is not an eigenvalue
  - rotation: $\cos\varphi \pm i\sin\varphi$, no real eigenvector
- Diagonalisation
  - $A = PDP^{-1}$, the columns of $P$ are eigenvectors
  - condition: $n$ linearly independent eigenvectors
  - symmetric: $A = QDQ^T$, $Q$ orthogonal
- Uses
  - $A^k = PD^kP^{-1}$
  - system $\dot{\vec{x}} = A\vec{x}$
  - Hückel for ethene: $E = \alpha \pm \beta$
