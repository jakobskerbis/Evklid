---
izvirnik: a005cc6e5af6
avtor: AI
stanje: osnutek
---
- Joint distribution
  - table $p_{ij}$ or density $f(x, y)$
  - probability is the volume under $f$
- Marginal distributions
  - $f_X(x) = \int f(x, y)\,dy$
  - you cannot get the joint distribution from the marginals
- Conditional distribution
  - a cross-section divided by the marginal density
  - $f_{Y|X} = \frac{f}{f_X}$
- Independence
  - $f = f_X f_Y$ on the whole plane
  - mistake: forgetting the region, for example a triangle
- Covariance matrix
  - variances on the diagonal, symmetric
  - $\mathbf\Sigma_Y = \mathbf A\,\mathbf\Sigma\,\mathbf A^{\mathsf T}$
- Correlation coefficient
  - $\rho = \frac{K(X, Y)}{\sigma_X\sigma_Y}$, between $-1$ and $1$
  - error of the best linear prediction $D(Y)(1 - \rho^2)$
- Normal vector
  - points of equal density lie on ellipses
  - $\rho = 0$ here means independence
