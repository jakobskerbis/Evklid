---
izvirnik: 7a03effcfc42
avtor: AI
stanje: osnutek
---

- Three kinds of collections
  - list: in order, with repeats
  - set: no repeats
  - dictionary: key → value
- Interface and implementation
  - `List<String> s = new ArrayList<>();`
  - `Map` does not inherit from `Collection`
- Lists
  - `ArrayList`: fast `get(i)`
  - `remove(1)` deletes an index, not a value
- Sets
  - `HashSet` fast, `TreeSet` sorted
  - `addAll`, `retainAll`, `removeAll`
- Dictionaries
  - `put` overwrites, `get` returns `null`
  - `getOrDefault`, `merge` for counting
- Iterators
  - `hasNext`, `next`, `remove`
  - deleting in a `for`-each: an exception
- Equality of objects
  - `equals` and `hashCode` together
  - `TreeSet`: `compareTo` or `Comparator`
