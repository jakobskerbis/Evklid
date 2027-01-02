---
izvirnik: 0f058163141f
avtor: AI
stanje: osnutek
---
- Paths on a map
  - shortest path: only east or north
  - junction = sum of the numbers to the left and below
- Pascal's triangle
  - edges $1$, inner number = sum of the neighbours above it
  - we count rows from $0$; the sum of row $n$ is $2^n$
- Binomial coefficient
  - $\binom{n}{k} = C_n^k = \frac{n!}{k!\,(n-k)!}$
  - symmetry $\binom{n}{k} = \binom{n}{n-k}$
- Rules of the expansion
  - $n + 1$ terms, the exponents always add up to $n$
  - the exponent of $a$ falls, that of $b$ rises
- Binomial theorem
  - $(a+b)^n = \binom{n}{0}a^n + \dots + \binom{n}{n}b^n$
  - general term $T_{k+1} = \binom{n}{k}a^{n-k}b^k$
- Binomial with a minus
  - the signs alternate
  - $(a-b)^3 = a^3 - 3a^2b + 3ab^2 - b^3$
- The term you want
  - set the exponent of $x$ equal to the one you want, calculate $k$
  - mistake: $(2x)^3 = 2x^3$
