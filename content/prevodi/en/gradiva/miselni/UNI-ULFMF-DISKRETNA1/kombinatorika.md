---
izvirnik: 9f225b9d4fa3
avtor: AI
stanje: osnutek
---
- Product rule
  - successive choices: $m \cdot n$ outcomes
  - the second choice is independent of the first
  - one or the other: we add
- Permutations and variations
  - of all $n$ objects: $n!$, $0! = 1$
  - without repetition: $\frac{n!}{(n-k)!}$
  - with repetition: $n^k$
- Combinations
  - $\binom{n}{k} = \frac{n!}{k!\,(n-k)!}$
  - we divide the ordered selections by $k!$
  - symmetry: $\binom{n}{k} = \binom{n}{n-k}$
- Pascal's triangle
  - $\binom{n}{k} = \binom{n-1}{k-1} + \binom{n-1}{k}$
  - sum of a row: $2^n$
- Binomial theorem
  - $(a+b)^n = \sum \binom{n}{k} a^k b^{n-k}$
  - $a = -1$, $b = 1$: alternating sum $0$
- Inclusion and exclusion
  - $|A \cup B| = |A| + |B| - |A \cap B|$
  - three sets: add the triple intersection back
  - mistake: the intersection counted twice
- Counting the complement
  - good = all − bad
  - C and G at least once: $4380$ melodies
