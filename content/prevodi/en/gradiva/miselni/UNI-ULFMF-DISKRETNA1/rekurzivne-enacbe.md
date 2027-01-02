---
izvirnik: 65647c91035a
avtor: AI
stanje: osnutek
---

- Linear recurrence
  - $a_n = c_1a_{n-1} + \cdots + c_ka_{n-k} + f(n)$
  - $k$ initial values determine the sequence
- Characteristic polynomial
  - $r^n$ is a solution if $p(r) = 0$
  - the solutions form a space of dimension $k$
- Distinct roots
  - $a_n = C_1r_1^n + C_2r_2^n$
  - tiling: $t_n = t_{n-1} + t_{n-2}$
- Multiple root
  - a double root gives $r^n$ and $nr^n$
  - mistake: the same $r^n$ twice
- Non-homogeneous recurrence
  - homogeneous plus particular part
  - with resonance the trial solution times $n^m$
  - first order: fixed point $b/(1-q)$
- Generating functions
  - $A(x) = \sum a_nx^n$
  - $\frac{1}{1-rx} = \sum r^nx^n$
  - partial fractions, then coefficients
