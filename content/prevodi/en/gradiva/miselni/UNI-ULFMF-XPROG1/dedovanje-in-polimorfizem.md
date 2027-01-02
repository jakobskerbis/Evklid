---
izvirnik: 0db8658557f2
avtor: AI
stanje: osnutek
---

- Subclass
  - `class B extends A`, an “is a” relationship
  - one superclass, `Object` by default
  - the constructor first calls `super(...)`
- Overriding
  - the same signature, `@Override`
  - access must not be narrower
- Overloading
  - different parameters, the compiler chooses
  - mistake: you think you are overriding
- Static and dynamic type
  - `Product i = new Discounted(100)`
  - signature by the static type, version by the dynamic type
- Conversions
  - upwards automatically
  - downwards with `(Type)`, a wrong one throws `ClassCastException`
  - check with `instanceof`
- Abstract class
  - an `abstract` method has no body
  - no `new`, can have state
- Interface
  - `implements`, several interfaces at once
  - methods public, `default` has a body
