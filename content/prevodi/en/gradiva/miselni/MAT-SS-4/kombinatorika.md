---
izvirnik: feef3dc47b6c
avtor: AI
stanje: osnutek
---
- Fundamental counting principle
  - a tree of possibilities, successive steps
  - $m$ and $n$ possibilities: $m \cdot n$ altogether
  - mistake: adding instead of multiplying
- Permutations
  - all the elements, order matters
  - $P_n = n!$, $0! = 1$
  - $5$ places: $120$ orders
- Variations
  - $k$ out of $n$, order matters
  - $V_n^k = \frac{n!}{(n-k)!}$
  - with repetition $n^k$, suitcase code $10^4$
- Combinations
  - $k$ out of $n$, order does not matter
  - $\binom{n}{k} = \frac{V_n^k}{k!}$
  - $\binom{n}{k} = \binom{n}{n-k}$
- Choosing the formula
  - all or only some?
  - does order matter?
  - may they repeat?
- Sum rule
  - one or the other, the cases do not overlap: $m + n$
- Permutations with repetition
  - $\frac{n!}{k_1!\,k_2! \cdots k_r!}$
  - POPOTNIK (*traveller*): $\frac{8!}{2! \cdot 2!} = 10\,080$
