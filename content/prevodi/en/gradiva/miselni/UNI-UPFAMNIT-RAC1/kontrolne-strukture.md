---
izvirnik: b3f46abc5361
avtor: AI
stanje: osnutek
---
- Condition
  - logical expression: `true` or `false`
  - comparison `==`, not assignment `=`
- Conditional statement
  - `if` selects a block, `else` is optional
  - `else if` chain: only the first true branch
  - put narrower conditions before wider ones
- The while loop
  - the condition is checked before every iteration
  - the body must change the variable in the condition
  - $100 \to 70 \to 40 \to 10 \to -20$: jumps over the limit
- The for loop
  - header: start, condition, change of the counter
  - number of iterations $= \frac{\text{last} - \text{first}}{\text{step}} + 1$
  - `<` or `<=`: off-by-one error
- Nesting
  - selection in a loop: `while` with `if` in its body
  - example: the battery lasts $8 + 4 = 12$ hours
- Three building blocks
  - sequence, selection, repetition
  - the Böhm–Jacopini theorem: they are enough for every algorithm
- Structured decomposition
  - break the task down from top to bottom
  - finished when each part is one building block
