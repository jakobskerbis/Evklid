---
izvirnik: a9b868cb25fb
avtor: AI
stanje: osnutek
---
- Scatter plot
  - direction, form, scatter, outliers, range
  - draw it before you calculate
- Pearson's coefficient
  - $r = \frac{S_{xy}}{\sqrt{S_{xx}S_{yy}}}$, between $-1$ and $1$
  - measures how tightly the points follow a line, not steepness
- Spearman's coefficient
  - Pearson's coefficient of the ranks
  - detects a curved but consistent trend
- Regression line
  - $b_1 = \frac{S_{xy}}{S_{xx}}$, $b_0 = \bar y - b_1\bar x$
  - least sum of squared residuals
  - $r^2$ is the explained proportion
- Uncertainty of the gradient
  - $\mathrm{SE}(b_1) = \frac{s}{\sqrt{S_{xx}}}$
  - wider range of $x$, more precise gradient
- Two intervals
  - narrower for the mean of the units
  - wider for one new unit
- Checking the residuals
  - suitable model: a horizontal cloud with no pattern
  - an arc or a funnel is a warning
- Pitfalls in the field
  - pooled sites, related measurements
  - correlation alone does not prove a cause
