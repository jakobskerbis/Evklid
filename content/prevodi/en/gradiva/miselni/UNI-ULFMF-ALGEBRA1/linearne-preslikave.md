---
izvirnik: 1a951f174e44
avtor: AI
stanje: osnutek
---
- Definition of linearity
  - $L(u + v) = L(u) + L(v)$, $L(\lambda u) = \lambda L(u)$
  - always $L(\mathbf{0}) = \mathbf{0}$
  - $2x + 1$ is not linear, it is affine
- Images of the basis vectors
  - $L(u) = \alpha_1 L(u_1) + \ldots + \alpha_n L(u_n)$
  - the images of a basis determine $L$ everywhere
- Matrix of a map
  - $j$-th column: the coordinates of $L(u_j)$ in the basis $C$
  - $[L(u)]_C = A\,[u]_B$, size $\dim V \times \dim U$
  - mistake: “images in the rows”
- Kernel
  - $\ker L$: solutions of $A\mathbf{x} = \mathbf{0}$, a subspace of the domain
  - injective $\iff \ker L = \{\mathbf{0}\}$
- Image
  - $\operatorname{im} L$: span of the columns, a subspace of the codomain
  - basis: the original columns with leading elements
- Dimension formula
  - $\dim \ker L + \dim \operatorname{im} L = \dim U$
  - rank $= \dim \operatorname{im} L$
  - $\mathbb{R}^3 \to \mathbb{R}^2$ is never injective
- Change of basis
  - $P$: new basis in the columns, $[u]_B = P\,[u]_{B'}$
  - $A' = P^{-1}AP$, not $PAP^{-1}$
  - similar matrices: the same determinant and rank
