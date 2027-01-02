---
izvirnik: a9b944cf9ed7
avtor: AI
stanje: osnutek
---
- Matrix
  - size $m \times n$: rows, then columns
  - $(A^T)_{ij} = a_{ji}$
- Addition and multiplication
  - sum element by element, equal sizes
  - $(AB)_{ij} = \sum_k a_{ik}b_{kj}$, size $(m \times n)(n \times p)$
  - careful: $AB \neq BA$, $(AB)^T = B^TA^T$
- Determinant
  - order $2$: $ad - bc$
  - expansion along a row: $\det A = \sum_j a_{ij}C_{ij}$
  - $C_{ij} = (-1)^{i+j}M_{ij}$
- Properties of the determinant
  - swapping rows changes the sign
  - $\det(AB) = \det A \det B$, $\det(\lambda A) = \lambda^n\det A$
  - triangular matrix: product of the diagonal
- Inverse matrix
  - exists if and only if $\det A \neq 0$
  - $A^{-1} = \frac{1}{\det A}\operatorname{adj} A$
  - Gauss–Jordan: $[A \mid I] \to [I \mid A^{-1}]$
- System of equations
  - $A\vec{x} = \vec{b}$ has the solution $\vec{x} = A^{-1}\vec{b}$
  - $(AB)^{-1} = B^{-1}A^{-1}$
- Geometric meaning
  - $|\det A|$ is the area factor
  - example: columns $(3, 0)$, $(1, 2)$, area $6$
