---
izvirnik: c1d281041050
avtor: AI
stanje: osnutek
---
- Remainders of powers repeat
  - $3^k \bmod 7$: $3, 2, 6, 4, 5, 1$
  - the cycle ends at the remainder $1$
- Fermat's little theorem
  - $a^{p-1} \equiv 1 \pmod p$ if $p \nmid a$
  - $a^p \equiv a \pmod p$ for every $a$
  - only for a prime modulus
- Order of a number
  - the smallest $k > 0$ with $a^k \equiv 1$
  - $a^m \equiv 1$ exactly when the order divides $m$
  - the order divides $p - 1$; $\mathrm{ord}_7(2) = 3$
- Euler's function
  - counts the remainders coprime to $n$
  - $\varphi(100) = 100 \cdot \frac{1}{2} \cdot \frac{4}{5} = 40$
- Euler's theorem
  - $a^{\varphi(n)} \equiv 1 \pmod n$ if $D(a, n) = 1$
  - last two digits: modulus $100$
- Reducing the exponent
  - the exponent modulo the order or $\varphi(n)$, not modulo the modulus
  - $3^{100} \equiv 3^4 \equiv 4 \pmod 7$
