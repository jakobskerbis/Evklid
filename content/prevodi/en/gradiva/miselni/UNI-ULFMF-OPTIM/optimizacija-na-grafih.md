---
izvirnik: 4c64eb6d5bc2
avtor: AI
stanje: osnutek
---

- Weighted network
  - weight $w(e)$: length, price or time
  - $d(s, v)$: length of the shortest path
- Shortest paths
  - Dijkstra: fix the smallest $D$, relax the edges
  - condition: non-negative weights
  - Bellman–Ford: $n - 1$ rounds, detects a negative cycle
- Minimum spanning tree
  - $n - 1$ edges, lowest total cost
  - Kruskal sorts the edges, Prim grows a tree
  - careful: paths in the tree are not necessarily the shortest
- Cut property
  - the lightest edge across a cut is safe
  - proof: the exchange $T - f + e$
- Flow
  - $0 \le f(e) \le c(e)$, conservation at the vertices
  - an augmenting path in the residual network
  - a backward edge cancels flow
- Minimum cut
  - we count only the edges leading out of $S$
  - $\max |f| = \min c(S)$
  - integer capacities give an integer flow
