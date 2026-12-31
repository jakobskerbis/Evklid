---
izvirnik: b4fb5c1eefae
avtor: AI
stanje: osnutek
---
- Vertices and edges
  - an edge has no direction, no loops
  - $K_n$ has $\binom{n}{2}$ edges
- Degree of a vertex
  - $d(v)$ counts the edges from $v$
  - in $K_n$ the degree is $n - 1$
- Handshaking lemma
  - $d(v_1) + \dots + d(v_n) = 2m$
  - mistake: taking the sum of the degrees for $m$
- Odd degrees
  - the number of vertices of odd degree is even
  - $7$ phones of degree $3$: impossible
- Colouring edges
  - two colours: solid and dashed
  - we look for a triangle of one colour
- Six vertices
  - Dirichlet: $\lceil 5/2 \rceil = 3$ edges of the same colour
  - then the edges between the three neighbours
- Five is not enough
  - the pentagon solid, the star dashed
  - so $R(3, 3) = 6$
- Three colours
  - $17$ vertices: $\lceil 16/3 \rceil = 6$ neighbours
  - use $R(3, 3) = 6$ among them
