---
izvirnik: f6297c239140
avtor: AI
stanje: osnutek
---
- Class and object
  - a class is a plan, an object an instance
  - `list` is a class, `[1, 2]` an object
- Constructor
  - `__init__(self, ...)` is called automatically
  - the call `Account("Ana", 100)` creates an object
  - mistake: “`return self` in `__init__`”
- Attributes
  - `self.balance = balance`, reading `a.balance`
  - each object has its own
  - the parameter `balance` is not the attribute `self.balance`
- Methods
  - the first parameter is always `self`
  - `a.deposit(50)` means `Account.deposit(a, 50)`
  - mistake: “`p.area` without brackets”
- Name and object
  - `c = a` does not make a copy
  - a change through `c` is visible through `a`
- Class attribute
  - written in the class body, shared by all
  - create a dictionary in `__init__`: `self.prices = {}`
- Special methods
  - `__str__` for `print`, `__eq__` for `==`
  - the attributes are in the dictionary `a.__dict__`
