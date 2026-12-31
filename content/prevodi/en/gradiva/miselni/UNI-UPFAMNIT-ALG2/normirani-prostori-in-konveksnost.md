---
izvirnik: 480ff28137e0
avtor: AI
stanje: osnutek
---
- Norm
  - positivity, homogeneity, triangle inequality
  - distance is $\|x - y\|$
- Three norms
  - $\|x\|_1 = \sum |x_i|$, $\|x\|_\infty = \max |x_i|$
  - $\|x\|_2 = \sqrt{\sum x_i^2}$, from the dot product
  - $\|x\|_\infty \le \|x\|_2 \le \|x\|_1$
- Unit balls
  - diamond, disc, square in $\mathbb{R}^2$
  - diamond inside the disc, disc inside the square
- Convexity
  - $tx + (1 - t)y \in K$ for $t \in [0, 1]$
  - the ball of every norm is convex
  - intersection yes, union in general no
- Matrix norm
  - $\|A\| = \max \|Ax\| / \|x\|$
  - $\|A\|_1$ columns, $\|A\|_\infty$ rows
  - $\|A\|_2 = \sqrt{\lambda_{\max}(A^{\mathsf T}A)}$, not an eigenvalue of $A$
- Isometries
  - $f(x) = Qx + b$, $Q^{\mathsf T}Q = I$
  - in $\mathbb{R}^2$: $\det Q = 1$ rotation, $\det Q = -1$ reflection
- Rotation in space
  - axis: $Qv = v$
  - angle: $\operatorname{tr} Q = 1 + 2\cos\varphi$
