---
izvirnik: 6f333db9b129
avtor: AI
stanje: osnutek
---
- Counting without listing
  - the number of weekly weather records is $3^7 = 2187$
  - the principles give a number or existence
- Product rule
  - $|A \times B| = |A| \cdot |B|$, successive steps “and then”
  - the number of sequences of length $k$ from $n$ symbols is $n^k$
  - mistake: “swapping the base and the exponent”
- Sum rule
  - $|A \cup B| = |A| + |B|$, a choice “or”
  - holds only for disjoint sets
  - routes to the summit: $(3 + 2) \cdot 4 = 20$
- Double counting
  - count the same pairs by rows and by columns
  - $\sum_v \deg v = 2|E|$, the sum of the degrees is even
  - mistake: forgetting to divide by $2$
- Pigeonhole principle
  - $n > k$: some box contains two objects
  - generalisation: at least $\left\lceil \frac{n}{k} \right\rceil$ objects
  - it says that such a box exists, not which one
- Typical traps
  - $n = k$ does not guarantee a repetition
  - $\left\lfloor \frac{n}{k} \right\rfloor$ instead of $\left\lceil \frac{n}{k} \right\rceil$
  - for $r$ in one box: $k(r - 1) + 1$ objects
