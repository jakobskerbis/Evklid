---
izvirnik: ea04f5076ee4
avtor: AI
stanje: osnutek
---
- Variable and assignment
  - first the right side, then the name
  - `n = n + 1` increases `n`
- Expression
  - is evaluated to a single value
  - a statement gives no value
- Data types
  - `int`, `float`, `str`, `bool`
  - the type determines what `+` means
- Arithmetic
  - `/` always `float`
  - `a == b * (a // b) + a % b`
  - careful: `^` is not a power
  - rounding up: `(n + k - 1) // k`
- Operator precedence
  - `**` from the right: `2 ** 3 ** 2` is 512
  - `-3 ** 2` is `-9`
  - `not`, then `and`, then `or`
- Short-circuit evaluation
  - `y != 0 and x / y > 1` is safe
- Input and output
  - `input` returns a string
  - f-string `f"{x:.2f}"`
