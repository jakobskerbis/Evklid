---
izvirnik: bbdfd7b82ac4
avtor: AI
stanje: osnutek
---
- Trace table
  - state of the variables after each pass
  - ball: the 11th bounce is the first below 1 cm
- The while loop
  - condition before each pass
  - a measure of progress, otherwise an infinite loop
- The for loop
  - `range(a, b, k)` without $b$
  - $\lceil (b - a)/k\rceil$ passes
- Counting and adding
  - `s = 0` before the loop
  - `s += x`, `n += 1` in the body
- Loop invariant
  - proof of correctness by induction
- break and continue
  - `break` ends the nearest loop
  - `while True` with a sentinel
