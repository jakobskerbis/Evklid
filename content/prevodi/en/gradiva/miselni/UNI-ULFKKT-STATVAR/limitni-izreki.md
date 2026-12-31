---
izvirnik: 7e844e1aee1b
avtor: AI
stanje: osnutek
---
- Mean of measurements
  - standard deviation of the mean $\frac{\sigma}{\sqrt{n}}$
  - half the deviation: four times as many measurements
- Chebyshev's inequality
  - $P(|Y - E(Y)| \ge \varepsilon) \le \frac{D(Y)}{\varepsilon^2}$
  - holds for every shape, so it is cautious
- Law of large numbers
  - $\bar X_n$ converges in probability to $\mu$
  - the relative frequency approaches $p$
  - mistake: “it has to even out”
- Central limit theorem
  - independent, identically distributed, $0 < \sigma^2 < \infty$
  - $S_n \approx N(n\mu, \sigma\sqrt{n})$
  - it is the sum that becomes normal, not the individual data value
- Approximation of the binomial
  - conditions $np \ge 10$ and $n(1-p) \ge 10$
  - continuity correction: shift the limit by $0.5$
- Limits of use
  - repetition does not remove systematic errors
  - the Cauchy distribution has no expected value
