---
izvirnik: cb15f68bfda9
avtor: AI
stanje: osnutek
---
- Definition and call
  - `def name(parameters):` only stores the recipe
  - the body is executed at every call
- Call frame
  - every call gets a new, empty frame
  - after the call ends the frame disappears
- Parameter and argument
  - arguments are assigned in order
  - default value: `def f(x, n=2)`
  - wrong number of arguments: `TypeError`
- Local variables
  - outside the function: `NameError`
  - assigning to a parameter does not change the outer variable
- Scope rule
  - lookup: local, outer functions, global, built-in
  - `x = x + 1` without a parameter: `UnboundLocalError`
- Returning a value
  - `return` ends the call immediately
  - without `return` the function returns `None`
  - common mistake: `print` instead of `return`
- List as an argument
  - `lst.append(x)` also changes the outer list
  - `lst = [...]` creates only a local name
