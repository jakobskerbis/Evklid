---
izvirnik: d95666eff04f
avtor: AI
stanje: osnutek
---
- Only the remainder counts
  - the last digit is the remainder on division by $10$
  - the day of the week is the remainder on division by $7$
- Congruence
  - $a \equiv b \pmod{m}$ means $m \mid a - b$
  - $-13 \equiv 2 \pmod{5}$, remainder between $0$ and $m - 1$
- Rules of calculation
  - we add, subtract, multiply, raise to powers
  - we cancel $k$ only for $D(k, m) = 1$
  - mistake: from $6x \equiv 6y \pmod{9}$ concluding $x \equiv y \pmod{9}$
- Remainders of powers
  - $7^n$ modulo $10$: $7, 9, 3, 1$
  - we divide the exponent by the period, not by the modulus
  - the remainder $0$ corresponds to the last term of the period
- Quadratic residues
  - modulo $4$ only $0$ and $1$
  - a square does not end in $2, 3, 7, 8$
- Proving there are no solutions
  - we look at the equation modulo a suitable number
  - $x^2 \equiv 3 \pmod{5}$ has no solutions
