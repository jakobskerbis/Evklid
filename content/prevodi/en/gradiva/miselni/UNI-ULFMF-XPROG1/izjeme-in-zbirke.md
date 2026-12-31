---
izvirnik: 0919716b14f1
avtor: AI
stanje: osnutek
---
- Exception
  - an object that describes an error at run time
  - travels to the calling methods until a `catch`
  - uncaught: the program ends, stack trace
- The try–catch–finally block
  - an exception skips the rest of the `try` block
  - `catch` catches the type and its subclasses
  - `finally` is always executed
- Throwing exceptions
  - `throw new IllegalArgumentException(...)` interrupts the method
  - checked: `catch` or `throws` (e.g. `IOException`)
  - unchecked: subclasses of `RuntimeException`
- The ArrayList list
  - `add`, `add(i, x)`, `get(i)`, `size()`
  - careful: `remove(1)` deletes an index, not a value
  - `add(0, x)` is $O(n)$, `get(i)` is $O(1)$
- The HashMap dictionary
  - key → value pairs, the key is unique
  - `put` overwrites, `get` returns `null`
  - counting: `put(k, getOrDefault(k, 0) + 1)`
- Generics
  - `List<String>`: types checked at compile time
  - `List<Integer>`, not `List<int>`
  - your own class `Pair<A, B>`
