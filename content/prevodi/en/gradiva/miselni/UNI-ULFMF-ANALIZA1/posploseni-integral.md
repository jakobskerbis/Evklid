---
izvirnik: d04ee9645fc8
avtor: AI
stanje: osnutek
---
- Infinitely long region
  - $\int_a^\infty f = \lim_{b\to\infty}\int_a^b f$
  - finite limit: converges, otherwise diverges
  - $\int_1^\infty \frac{dx}{x^2} = 1$, $\int_1^\infty \frac{dx}{x}$ diverges
- Rule for powers
  - $\int_1^\infty \frac{dx}{x^p}$ converges exactly when $p > 1$
  - $\int_0^1 \frac{dx}{x^p}$ converges exactly when $p < 1$
  - mistake: the rule the wrong way round
- Singularity
  - $\int_a^b f = \lim_{\varepsilon\to0^+}\int_{a+\varepsilon}^b f$
  - $\int_0^4 \frac{dx}{\sqrt x} = 4$
  - in the interior: split, each part separately
- Both limits infinite
  - split at $c$, the limits independently
  - $\int_{-\infty}^{\infty} \frac{dx}{1+x^2} = \pi$
  - mistake: “a symmetric limit, $\int_{-\infty}^\infty x\,dx$”
- Comparison test
  - $0 \le f \le g$, $\int g$ converges: $\int f$ converges
  - $e^{-x^2} \le e^{-x}$ for $x \ge 1$
- The condition is not sufficient
  - $f(x) \to 0$ does not guarantee convergence
  - the rate of decrease decides
- Absolute convergence
  - $\int |f|$ converges: $\int f$ converges
  - $\int_1^\infty \frac{\sin x}{x}\,dx$ converges only conditionally
