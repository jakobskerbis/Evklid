---
izvirnik: 916caf2542be
avtor: AI
stanje: osnutek
---
- Bijection
  - every element exactly one partner: $|A| = |B|$
  - subsets and strings of zeros and ones: $2^n$
- Paths on a grid
  - a string of the letters E and N
  - to $(m, n)$: $\binom{m+n}{n}$ paths
  - through a point: the product of the two parts
- Stars and bars
  - $n$ identical objects into $k$ boxes: $\binom{n+k-1}{k-1}$
  - “at least 1”: first put one into every box
  - mistake: using the formula for distinct objects
- Double counting
  - add up the table by rows and by columns
  - the sum of the degrees is twice the number of trails
  - camp: $3d = 105$, $d = 35$
- Inclusion and exclusion
  - $|A \cup B| = |A| + |B| - |A \cap B|$
  - three sets: $S_1 - S_2 + S_3$
  - mistake: the intersection subtracted twice
- Upper bound
  - exclude the sets “too many in a box”
  - $66 - 63 + 3 = 6$
