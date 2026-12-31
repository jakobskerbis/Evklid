---
izvirnik: 9a2e30800f78
avtor: AI
stanje: osnutek
---

- Definition
  - $F(s) = \int_0^\infty e^{-st} f(t)\,dt$
  - exists for $s > a$ with exponential order $a$
  - $e^{t^2}$ has no transform
- Basic transforms
  - $e^{at} \mapsto \frac{1}{s-a}$, $t^n \mapsto \frac{n!}{s^{n+1}}$
  - $\cos\omega t \mapsto \frac{s}{s^2+\omega^2}$, $\sin\omega t \mapsto \frac{\omega}{s^2+\omega^2}$
- Two shifts
  - $e^{at}f \mapsto F(s-a)$
  - $u(t-T)f(t-T) \mapsto e^{-Ts}F(s)$
- Transform of the derivative
  - $f' \mapsto sF - f(0)$
  - $f'' \mapsto s^2F - sf(0) - f'(0)$
  - mistake: forgetting the term $sf(0)$
- Inverse
  - Lerch's theorem: the original is unique
  - partial fractions, completing the square
  - $\frac{1}{s+2} \mapsto e^{-2t}$, not $e^{2t}$
- Initial value problem
  - transform, express $Y$, decompose
  - read off the original, check the conditions
- Poles and behaviour
  - real pole: an exponential term
  - complex pair: a damped oscillation
  - multiple pole: factor $t^{k-1}$
