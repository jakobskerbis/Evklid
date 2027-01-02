---
izvirnik: 73db5201cb76
avtor: AI
stanje: osnutek
---
- Ring
  - Abelian group under $+$, associative multiplication, distributivity
  - examples: $\mathbb{Z}$, $\mathbb{Z}_n$, $R[x]$, matrices
- Zero divisors
  - $a, b \neq 0$, but $ab = 0$
  - $3 \cdot 4 \equiv 0 \pmod{12}$
  - an integral domain has none
- Invertible elements
  - $k$ is invertible in $\mathbb{Z}_n$ exactly when $\gcd(k, n) = 1$
  - $7 \cdot 7 \equiv 1 \pmod{12}$
- Field
  - every non-zero element is invertible
  - $\mathbb{Z}_n$ is a field exactly when $n$ is prime
- Division with remainder
  - $f = qg + r$, $\deg r < \deg g$
  - a field is needed: we divide by the leading coefficient
  - Euclidean algorithm: the last non-zero remainder is the $\gcd$
- Zeros of a polynomial
  - the remainder on division by $x - a$ is $f(a)$
  - over an integral domain at most $n$ zeros
  - careful: $x^2 - 1$ has four in $\mathbb{Z}_{12}$
- Irreducible polynomials
  - degree $2$ or $3$: irreducible exactly when there is no zero
  - $F[x]/(p)$ is a field exactly when $p$ is irreducible
  - $\mathbb{R}[x]/(x^2 + 1)$ is $\mathbb{C}$
