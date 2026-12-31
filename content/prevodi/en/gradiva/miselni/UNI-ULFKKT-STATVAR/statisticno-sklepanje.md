---
izvirnik: 953a519c34bf
avtor: AI
stanje: osnutek
---
- Standard error
  - $\sigma/\sqrt n$, not $\sigma$
  - four times as many measurements, half as wide
- Confidence interval
  - the procedure captures the parameter in $1 - \alpha$ of cases
  - mistake: “the parameter is in it with a probability of 95%”
- Known sigma
  - $\bar x \pm z_{1-\alpha/2}\,\sigma/\sqrt n$
  - $z_{0.975} = 1.960$
- Student's t
  - unknown $\sigma$: $\bar x \pm t_{n-1}\,s/\sqrt n$
  - heavier tails for small $n$
- Hypothesis test
  - $H_0$, $H_1$, test statistic
  - reject if $p \leq \alpha$
- Decision errors
  - type I $\alpha$, type II $\beta$
  - the power $1 - \beta$ rises with $n$
- Duality
  - $\mu_0$ outside the interval: reject $H_0$
