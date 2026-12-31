---
izvirnik: b055320e7883
avtor: AI
stanje: osnutek
---
- Polynomial
  - $p(x) = a_n x^n + \dots + a_0$
  - degree $n$, leading coefficient, constant term
- Value and zero
  - zero: $p(a) = 0$
  - telescope: zeros $1$, $2$, $3$
- Division of polynomials
  - $p = q\,k + r$
  - we divide the leading terms, subtract the whole bracket
  - write a missing term with $0$
- Remainder theorem
  - the remainder on division by $x - a$ is $p(a)$
  - $a$ is a zero when $x - a$ divides $p$
- Horner's method
  - multiply by $a$, add the next coefficient
  - for $x + 2$ take $a = -2$
- Finding zeros
  - candidates: divisors of the constant term, both signs
  - at most $n$ zeros
  - probe: $t = 3$ and $t = 5$ min
