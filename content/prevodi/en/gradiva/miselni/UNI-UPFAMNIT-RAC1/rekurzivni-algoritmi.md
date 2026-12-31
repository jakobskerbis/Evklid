---
izvirnik: 9111f4aec8d8
avtor: AI
stanje: osnutek
---
- Recursive function
  - calls itself on a smaller problem
  - example: `total([3, 5, 2])` returns $10$
- Base case
  - an answer without a new call
  - careful: without it, stack overflow
- Call stack
  - waiting calls, LIFO
  - depth for the sum $n + 1$
- Recursion or iteration
  - loop: a few variables, no stack
  - recursion: when the problem branches
- Tower of Hanoi
  - $n - 1$ to the spare peg, the largest to the target
  - $P(n) = 2P(n-1) + 1 = 2^n - 1$
  - careful: the number of moves is not $2n$
- Binary search
  - only in a sorted array
  - $s = \lfloor (\mathrm{lo} + \mathrm{hi})/2 \rfloor$, then $s + 1$ or $s - 1$
  - at most $\lceil \log_2(n+1) \rceil$ comparisons
