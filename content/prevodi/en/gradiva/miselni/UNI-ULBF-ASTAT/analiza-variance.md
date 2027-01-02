---
izvirnik: af10399062c4
avtor: AI
stanje: osnutek
---
- Family-wise error
  - probability of at least one false discovery
  - 21 $t$-tests: about 0.44, not 0.05
- Model and hypotheses
  - $Y_{ij} = \mu_i + \varepsilon_{ij}$
  - $H_0$: all means are equal
  - $H_1$: at least two differ
- Partition of the variation
  - $\mathrm{SS}_T = \mathrm{SS}_B + \mathrm{SS}_W$
  - between groups and within them
  - degrees of freedom $k - 1$ and $N - k$
- The F statistic
  - $F = \mathrm{MS}_B / \mathrm{MS}_W$
  - $\mathrm{MS}_W$ always estimates $\sigma^2$
  - the test is right-tailed
- Assumptions
  - independence, normality, equal variances
  - we check them on the residuals
  - mistake: several samples from the same lake
- Post-hoc comparisons
  - Bonferroni: threshold $\alpha / m$
  - Tukey: $\mathrm{HSD} = q\sqrt{\mathrm{MS}_W / n}$
  - not significant does not mean equal
- Effect size
  - $\eta^2 = \mathrm{SS}_B / \mathrm{SS}_T$
