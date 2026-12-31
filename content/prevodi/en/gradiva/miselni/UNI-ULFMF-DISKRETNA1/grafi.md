---
izvirnik: ce27dd36b17d
avtor: AI
stanje: osnutek
---

- Graph and degree
  - $G = (V, E)$, an edge is a pair of vertices
  - $\sum \deg(v) = 2m$
  - the number of odd vertices is always even
- Paths and cycles
  - a path has no repeated vertices
  - cycle: closed, length at least $3$
- Eulerian circuit
  - every edge exactly once
  - circuit: all degrees even
  - trail: exactly two odd vertices
- Hamiltonian cycle
  - every vertex exactly once
  - Dirac: $\deg(v) \ge n/2$ is sufficient
  - $K_{p,q}$ with $p \ne q$ is not Hamiltonian
- Trees
  - a connected graph without cycles
  - $n - 1$ edges, at least two leaves
  - example: the skeleton of an alkane
- Colouring
  - neighbours in different colours, $\chi(G)$
  - $\chi(G) \le \Delta + 1$
  - an odd cycle requires $3$ colours
- Proof for $\chi$
  - lower bound: a subgraph ($K_r$, an odd cycle)
  - upper bound: an actual colouring
  - mistake: without $K_4$ it is not necessarily $3$
