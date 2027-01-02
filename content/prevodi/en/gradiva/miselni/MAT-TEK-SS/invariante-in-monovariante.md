---
izvirnik: facb27897adc
avtor: AI
stanje: osnutek
---
- Chessboard colouring
  - a $1 \times 2$ tile covers one white, one black
  - $8 \times 8$ without opposite corners: $30$ white, $32$ black
- Invariant
  - a move does not change it, like an induction step
  - different at the start and the goal: the goal is unreachable
  - mistake: taking a match as proof that it can be done
- Parity and remainders
  - $a + b$ and $|a - b|$ have the same parity
  - $1, \dots, 10$: sum $55$, the last number is odd
- Colouring with remainders
  - colour = remainder of $i + j$ on division by $4$
  - $10 \times 10$: colours $25$, $24$, $25$, $26$
- Monovariant
  - always changes in the same direction
  - a non-negative integer: at most $M$ moves
  - careful: real numbers can decrease forever
- Number of inversions
  - swapping neighbours in the wrong order reduces it by exactly $1$
  - $100$ chisels in reverse order: $4950$ swaps
