---
izvirnik: 74de101d1446
avtor: AI
stanje: osnutek
---
- Elementary operations
  - swapping, multiplying by $c \neq 0$, adding a multiple
  - each one is multiplication by an elementary matrix $E$
- Echelon form
  - pivots move to the right, zero rows at the bottom
  - Gauss-Jordan: pivots $1$, zeros above them
- Rank
  - number of non-zero rows in echelon form
  - $\operatorname{rang} A \le \min(m, n)$
  - mistake: “no equal rows, so full rank”
- Invertibility
  - $\operatorname{rang} A = n \iff \det A \neq 0$
  - a zero row on the left: there is no inverse
- Gaussian method for the inverse
  - $[A \mid I] \sim [I \mid A^{-1}]$
  - always apply the operation to the whole row
- Parameter
  - pivot with a parameter: a separate case
  - $a = 1$ and $a = -2$ give rank $1$ and $2$
- Application
  - $\vec{U} = G^{-1}\vec{J}$ in a network
  - without a ground: rank $n - 1$
