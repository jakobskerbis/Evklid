---
izvirnik: dfeda78b7647
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Before ordering, a laboratory technician has to check whether a bottle of hydrochloric acid is already standing in one of the cabinets with three thousand reagents. When a user registers, an online shop has to check whether the username is already taken among a million names. The problem is the same: **is the element in the collection**, without repeats and as fast as possible. If we solve both with an array and a loop, the program goes through all the elements. Java's **collections** offer structures that answer such a question in an instant, as well as lists that grow and dictionaries that link a key to a value.

## Razlaga

### First an example: a weighing log

In a laboratory everyone who weighs out a substance writes its name in a log. We want to know how many different substances were used and how many times each one.

```java
List<String> log = List.of(
  "NaCl", "glucose", "NaCl",
  "CuSO4", "glucose", "NaCl",
  "KMnO4");

Set<String> substances =
  new HashSet<>(log);
System.out.println(substances.size());
// 4

Map<String, Integer> counts =
  new TreeMap<>();
for (String s : log) {
  counts.merge(s, 1, Integer::sum);
}
System.out.println(counts);
// {CuSO4=1, KMnO4=1,
//  NaCl=3, glucose=2}
```

In this short program we used three kinds of collections:

- a **list** `List` stores the entries in order, with repeats;
- a **set** `Set` stores each substance only once, so its size is the number of different substances;
- a **dictionary** `Map` assigns a number (the value) to each substance (the key). The call `merge(s, 1, Integer::sum)` inserts $1$ if the key does not exist yet, and otherwise increases the old value by $1$. `Integer::sum` is a reference to a method that adds two numbers (the old value and $1$).

`TreeMap` printed the keys in sorted order. In Java, capital letters come before lower-case ones, so `glucose` is last.

Collections are in the package `java.util` (`import java.util.*;`) and store only objects: instead of `int` we write `Integer`, and Java converts by itself.

### The collections framework

Now let us generalise the example. Collections are built from **interfaces** (what a collection can do) and **implementations** (how it does it). We declare the variable with the interface and create the object with the implementation: `List<String> s = new ArrayList<>();`. In this way we can later replace the implementation without changing the rest of the code.

:::risba skica
opis: The tree of the collections framework. Iterable is at the top, below it Collection, which branches into List and Set. Below List are the implementations ArrayList and LinkedList, below Set are HashSet and TreeSet. Map stands separately, with no link to Collection, and below it are HashMap and TreeMap.
območje: 0; 0 .. 30; 13
napis: 10; 12 | Iterable
črta: 10; 11,2 -> 10; 10,3
napis: 10; 9,5 | Collection
črta: 9; 8,7 -> 5,8; 7,8
črta: 11; 8,7 -> 14,2; 7,8
napis: 5; 7 | List
napis: 15; 7 | Set
napis: 25; 7 | Map
črta: 5; 6,2 -> 5; 4,5
črta: 15; 6,2 -> 15; 4,5
črta: 25; 6,2 -> 25; 4,5
pravokotnik: 0,5; 0,5 .. 9,5; 4,5
pravokotnik: 10,5; 0,5 .. 19,5; 4,5
pravokotnik: 20,5; 0,5 .. 29,5; 4,5
napis: 5; 3,4 | ArrayList
napis: 5; 1,6 | LinkedList
napis: 15; 3,4 | HashSet
napis: 15; 1,6 | TreeSet
napis: 25; 3,4 | HashMap
napis: 25; 1,6 | TreeMap
:::

The interface `Map` does not inherit from `Collection`, because it stores pairs, not single elements.

**Definition.** A **list** (`List`) is an ordered sequence of elements with indices from $0$ onwards; repeats are allowed. A **set** (`Set`) is a collection without repeats: two elements are equal if `equals` declares them equal. A **dictionary** (`Map<K, V>`) is a collection of pairs key → value with unique keys.

### Lists

`ArrayList` stores its elements in an internal array that grows when needed. Access with `get(i)` is immediate, but inserting or deleting at the beginning shifts all the elements that follow. `LinkedList` stores its elements in a chain of nodes: inserting at a known place is fast, but `get(i)` has to walk through $i$ nodes. In practice `ArrayList` is almost always better.

Careful with `List<Integer>`: `remove(1)` removes the element at **index** $1$, while `remove(Integer.valueOf(1))` removes the first element with the **value** $1$.

### Sets

- `HashSet`: no order, `contains` immediately;
- `LinkedHashSet`: order of insertion, `contains` immediately;
- `TreeSet`: sorted, `contains` in about $\log_2 n$ steps.

`add` returns `true` if the element is new and `false` if it was already in the set. The set operations change the set on which we call them:

- `a.addAll(b)` – union;
- `a.retainAll(b)` – intersection;
- `a.removeAll(b)` – difference $a \setminus b$.

`TreeSet` sorts its elements by their **natural ordering** (the class implements `Comparable` with the method `compareTo`, as `String` and `Integer` do) or by a **comparator** (`Comparator`) that we pass to the constructor.

### Dictionaries

The main methods of `Map<K, V>`:

- `put(k, v)` inserts a pair or **overwrites** the old value;
- `get(k)` returns the value, or `null` if the key does not exist;
- `getOrDefault(k, d)` returns `d` if the key does not exist;
- `containsKey(k)`, `remove(k)`, `size()`;
- `keySet()`, `values()` and `entrySet()` return views of the keys, the values and the pairs.

`HashMap` does not guarantee any order, `TreeMap` sorts the keys.

:::premisli
We insert `m.put("NaCl", 3)` and then `m.put("NaCl", 5)` into the dictionary `Map<String, Integer> m`. How many pairs does the dictionary have, and what does `m.get("NaCl")` return? What would `m.get("KCl")` return?
---
One pair: a key is unique and the second `put` overwrites the old value, so `get` returns $5$. For `"KCl"` it returns `null`; if we stored that in an `int`, the program would throw a `NullPointerException`.
:::

### Iterators

Every `Collection` is `Iterable`: it can return an **iterator**, an object that goes through the collection element by element.

```java
Iterator<String> it = s.iterator();
while (it.hasNext()) {
  String x = it.next();
  if (x.startsWith("K")) {
    it.remove();
  }
}
```

`hasNext()` tells us whether there is another element, `next()` returns it and moves on, and `remove()` removes the last one returned. The loop `for (String x : s)` is just a shorter way of writing the same loop with an iterator.

**Rule.** While we go through a collection with an iterator (also with a `for`-each loop), we must not change it with its own methods (`s.remove`, `s.add`). The iterator detects this and throws a `ConcurrentModificationException`. We may delete only with `it.remove()` or with the method `s.removeIf(…)`.

We go through a dictionary with `entrySet()`:

```java
for (Map.Entry<String, Integer> e
       : counts.entrySet()) {
  System.out.println(
    e.getKey() + ": " + e.getValue());
}
```

### Equality of your own objects

`HashSet` and `HashMap` first map an element to a bucket with `hashCode()`, and then compare within the bucket with `equals`. This is why there is a **contract**: if `a.equals(b)`, then `a.hashCode() == b.hashCode()` must hold. A class that overrides `equals` must also override `hashCode`, otherwise two equal objects usually end up in different buckets and the set stores both.

:::premisli
`TreeSet` does not use `hashCode`. How, then, does it find out that an element is already in the set?
---
By comparing: `compareTo` (or the comparator) returns $0$ for equal elements. That is why the ordering must agree with `equals`, otherwise `TreeSet` and `HashSet` give different sets from the same data.
:::

## Rešeni primeri

### Example 1 (easier)

On shelf A there are `NaCl`, `KCl`, `CuSO4`, `HCl`, `NaOH`, and on shelf B `NaOH`, `HCl`, `H2SO4`, `KCl`, `ethanol`, `acetone`. Which substances are on both shelves, how many different substances are there altogether, and which are only on shelf A?

**Podatki:** `a` = {NaCl, KCl, CuSO4, HCl, NaOH}, `b` = {NaOH, HCl, H2SO4, KCl, ethanol, acetone}
**Iščemo:** the intersection, the size of the union, the difference $a \setminus b$

:::formula
intersection `retainAll`, union `addAll`, difference `removeAll`; each one changes the set on which we call it
:::

**Rešitev:**

1. The operations change the set, so we make a copy for each one:

```java
Set<String> p = new TreeSet<>(a);
p.retainAll(b);
Set<String> u = new HashSet<>(a);
u.addAll(b);
Set<String> r = new TreeSet<>(a);
r.removeAll(b);
```

2. Intersection: `[HCl, KCl, NaOH]` ($3$ substances, sorted, because it is a `TreeSet`).
3. Union: $5 + 6 - 3 = 8$ substances; `u.size()` is $8$.
4. Difference: `[CuSO4, NaCl]`.
5. Answer: HCl, KCl and NaOH are on both shelves; there are $8$ different substances altogether; only CuSO4 and NaCl are on shelf A alone.

### Example 2

We keep the stock in grams in a dictionary. What does the program print, and how many pairs does the dictionary have at the end?

```java
Map<String, Double> stock =
  new TreeMap<>();
stock.put("NaCl", 500.0);
stock.put("CuSO4", 250.0);
stock.merge("NaCl", -120.0,
  Double::sum);
stock.merge("KCl", 100.0,
  Double::sum);
stock.put("CuSO4", 200.0);
double g =
  stock.getOrDefault("HCl", 0.0);
System.out.println(stock + " " + g);
```

**Podatki:** the sequence of calls in the program, a `TreeMap`
**Iščemo:** the output and the number of pairs

:::formula
`put` overwrites; `merge(k, v, Double::sum)` inserts `v` or adds it; `getOrDefault` does not insert
:::

**Rešitev:**

1. After the first two `put` calls: NaCl → $500.0$, CuSO4 → $250.0$.
2. `merge` for NaCl: the key exists, $500 - 120 = 380$.
3. `merge` for KCl: the key does not exist, so it inserts $100.0$.
4. `put` for CuSO4 overwrites the old value with $200.0$.
5. `getOrDefault` for HCl returns $0.0$ and does not change the dictionary.
6. Answer: the output is `{CuSO4=200.0, KCl=100.0,` `NaCl=380.0} 0.0`; the dictionary has $3$ pairs.

### Example 3 (harder)

The class `Reagent` has the fields `name`, `cabinet` and `expiry` (the year of expiry). A student wrote a method that removes from a list the reagents that expire before the year `year`:

```java
static void removeExpired(
    List<Reagent> s, int year) {
  for (Reagent r : s) {
    if (r.expiry < year) s.remove(r);
  }
}
```

The list contains (name, cabinet, expiry): (NaCl, A, $2027$), (HCl, B, $2025$), (acetone, B, $2026$), (CuSO4, A, $2024$), (ethanol, C, $2028$), (KCl, A, $2030$). a) What happens in the call with `year = 2026`? b) Correct the method. c) Write a method that returns the number of remaining reagents by cabinet, sorted by the cabinet label, and run it on the corrected list. d) What is the time complexity of the corrected method for an `ArrayList` with $n$ elements?

**Podatki:** the method `removeExpired`, a list of six reagents, `year = 2026`
**Iščemo:** the behaviour, the correction, a dictionary cabinet → number, the complexity

:::formula
deleting while iterating only with `Iterator.remove()`; counting with `merge(k, 1, Integer::sum)` in a `TreeMap`
:::

**Rešitev:**

1. a) The `for` loop uses an iterator. HCl has the expiry $2025 < 2026$, so `s.remove(r)` removes it behind the iterator's back. At the next `next()` the iterator detects the change and throws a `ConcurrentModificationException`.
2. b) We delete with the iterator:

```java
static void removeExpired(
    List<Reagent> s, int year) {
  Iterator<Reagent> it = s.iterator();
  while (it.hasNext()) {
    if (it.next().expiry < year) {
      it.remove();
    }
  }
}
```

3. HCl ($2025$) and CuSO4 ($2024$) are removed; acetone with the expiry $2026$ stays, because $2026 < 2026$ is not true. NaCl, acetone, ethanol and KCl remain.
4. c) Counting by cabinet:

```java
static Map<String, Integer> byCabinet(
    List<Reagent> s) {
  Map<String, Integer> m =
    new TreeMap<>();
  for (Reagent r : s) {
    m.merge(r.cabinet, 1, Integer::sum);
  }
  return m;
}
```

5. Result: `{A=2, B=1, C=1}` (NaCl and KCl in A, acetone in B, ethanol in C).
6. d) With an `ArrayList` every `it.remove()` shifts the remaining elements, which is up to $n$ steps. If we remove many elements, there are up to about $n^2$ steps in total. `s.removeIf(r -> r.expiry < year)` does the same in one pass, about $n$ steps; the notation `r -> r.expiry < year` (a lambda) is a condition that returns `true` or `false` for each `r`.
7. Answer: the original method throws a `ConcurrentModificationException`; the corrected one removes HCl and CuSO4; by cabinet the result is `{A=2, B=1, C=1}`; the complexity is quadratic in the worst case, and linear with `removeIf`.

### Example 4: your turn

The class `Compound` has the field `cas` (the CAS number) and overrides `equals` so that two compounds are equal if they have the same `cas`. It does not override the method `hashCode`. We add `new Compound("7647-14-5")` twice to a `HashSet<Compound>`. How many elements does the set have? What changes if we add a `hashCode` that returns `cas.hashCode()`?

**Podatki:** `equals` by the field `cas`, no `hashCode`; two objects with the same CAS number
**Iščemo:** the size of the set without and with `hashCode`

:::formula
contract: `a.equals(b)` ⇒ `a.hashCode() == b.hashCode()`
:::

**Rešitev:**

1. The default `hashCode` from `Object` depends on the identity of the object, so two separate objects usually have different values.
2. `HashSet` therefore sends them to different buckets and does not even compare them with `equals`.
3. Finish it yourself: what is the size in each case?

:::premisli
What is the size of the set?
---
Without `hashCode` it is usually $2$: the set stores two “equal” objects, which violates its meaning. With a `hashCode` based on the field `cas` both go into the same bucket, `equals` returns `true` and the second `add` returns `false`: the size is $1$.
:::

## Pogoste napake

- **Deleting in a `for`-each loop.** `s.remove(x)` during the pass throws a `ConcurrentModificationException`. Delete with `it.remove()` or `removeIf`.
- **`get` on a missing key gives $0$.** It returns `null`; stored in an `int`, this throws a `NullPointerException`. Use `getOrDefault(k, 0)` or `merge`.
- **`remove(1)` on a `List<Integer>` removes the value $1$.** It removes the element at index $1$; for a value write `remove(Integer.valueOf(1))`.
- **`equals` without `hashCode`.** `HashSet` and `HashMap` then do not find equal objects. Override both methods together.
- **Expecting an order in `HashSet` or `HashMap`.** The order is not guaranteed; for sorted elements use `TreeSet`/`TreeMap`, for the order of insertion `LinkedHashSet`/`LinkedHashMap`.

## Povzetek

- Collections in `java.util`: the interfaces `List`, `Set`, `Map`; we declare the variable with the interface and create the object with the implementation.
- `List`: ordered, with repeats; `ArrayList` has a fast `get(i)` and slow insertion at the beginning.
- `Set`: no repeats; `HashSet` has a fast `contains`, `TreeSet` is sorted; union `addAll`, intersection `retainAll`, difference `removeAll`.
- `Map`: key → value, unique keys; `put` overwrites, `get` returns `null`; `getOrDefault`, `merge`, `entrySet`.
- Iterator: `hasNext`, `next`, `remove`; during the pass make changes only through the iterator.
- Your own class in `HashSet`/`HashMap`: `equals` and `hashCode` that agree; in `TreeSet`/`TreeMap`: `Comparable` or `Comparator`.

## Za izpit

You must be able to state:

- the difference between a list, a set and a dictionary, and the role of interfaces and implementations;
- the properties of `ArrayList`/`LinkedList`, `HashSet`/`TreeSet` and `HashMap`/`TreeMap` (order, speed);
- how an iterator works and the cause of a `ConcurrentModificationException`;
- the `equals`–`hashCode` contract and the consequences of violating it;
- the role of `Comparable` and `Comparator` in sorted collections.

### Task 1

Write a method `Map<String, Set<String>> byElement(List<String> formulas)` that returns, for each chemical element, a sorted set of the formulas in which it appears. The symbol of an element is a capital letter followed by zero or more lower-case letters; skip the digits. The elements should be sorted. Then write down the result for the input `H2O`, `NaCl`, `NaOH`, `HCl`, `CuSO4`, and print the elements that appear in at least two formulas.

**Rešitev:**

1. To keep the keys and the formulas sorted we use `TreeMap` and `TreeSet`.
2. We read each formula with the index `i`. When we find a capital letter, we use `j` to find the end of the symbol.

```java
static Map<String, Set<String>>
    byElement(List<String> formulas) {
  Map<String, Set<String>> m =
    new TreeMap<>();
  for (String f : formulas) {
    int i = 0;
    while (i < f.length()) {
      char c = f.charAt(i);
      if (Character.isUpperCase(c)) {
        int j = i + 1;
        while (j < f.length() &&
            Character.isLowerCase(
              f.charAt(j))) {
          j++;
        }
        String el = f.substring(i, j);
        if (!m.containsKey(el)) {
          m.put(el, new TreeSet<>());
        }
        m.get(el).add(f);
        i = j;
      } else {
        i++;
      }
    }
  }
  return m;
}
```

3. `NaCl` gives the symbols `Na` and `Cl`; `CuSO4` gives `Cu`, `S`, `O`; we skip the digits in `H2O` and `CuSO4`. A formula in which an element appears twice (e.g. `CH3COOH`) is in the set of that element only once.
4. Result (key → set): Cl → `[HCl, NaCl]`; Cu → `[CuSO4]`; H → `[H2O, HCl, NaOH]`; Na → `[NaCl, NaOH]`; O → `[CuSO4, H2O, NaOH]`; S → `[CuSO4]`. In strings a digit comes before capital letters, so `H2O` is before `HCl`.
5. Printing the elements in at least two formulas:

```java
for (Map.Entry<String, Set<String>> e
       : m.entrySet()) {
  if (e.getValue().size() >= 2) {
    System.out.print(e.getKey() + " ");
  }
}
```

6. Answer: it prints `Cl H Na O`.

### Task 2

State precisely the contract between `equals` and `hashCode`. Justify why `HashSet` does not work correctly if a class overrides only `equals`, and why the converse of the contract does not hold (two different objects may have the same `hashCode`). Explain why an iterator throws a `ConcurrentModificationException`, and give two correct ways of deleting during a pass.

**Rešitev:**

1. The contract: if `a.equals(b)`, then `a.hashCode() == b.hashCode()` must hold; for an unchanged object `hashCode` must always return the same value.
2. `HashSet.add(x)` calculates `x.hashCode()` and chooses a bucket; only within this bucket does it compare with `equals`. If an equal object has a different hash value, it is in a different bucket and there is no comparison, so the set accepts a duplicate and `contains` does not find it.
3. The converse: there are finitely many `int` hash values but unlimited objects (e.g. strings), so there must be collisions. A collision only makes the search in the bucket longer; it does not spoil correctness, because `equals` decides.
4. When it is created, an iterator remembers the collection's modification counter. At every `next()` it compares it with the current one; if the collection has been changed behind the iterator's back, its position could be wrong (an element skipped or repeated), so it throws an exception instead.
5. Correct deletion: `it.remove()`, which also corrects the iterator, or `s.removeIf(condition)`.
6. Answer: equal objects must have equal hash values, different objects may have equal ones; without `hashCode`, hash-based collections do not find equal elements; we may make changes only through the iterator or with `removeIf`.

## Drugače: Z analogijo

A laboratory has three ways of storing things:

- A **list** is a rack with numbered test tubes. You reach test tube $5$ immediately; if you insert a new one at place $0$, you have to move all the others by one place.
- A **set** is a checklist “which substances we have”. Each one is on it once; if you write it down a second time, nothing changes.
- A **dictionary** is a register by CAS number: from the number you immediately find the cabinet and the quantity. The same number cannot have two rows.

An **iterator** is a laboratory technician with a pointer who goes along the rack from left to right. If somebody else pulls out a test tube in the meantime, the pointer gets confused; that is why only the technician may take a test tube out (`it.remove()`).

**`hashCode`** is the label of a cabinet, and `equals` is the exact comparison of the bottles in it. If two equal bottles get different cabinet labels, nobody ever compares them.

## Drugače: Uporaba v stroki

**Laboratory information management systems** (LIMS) store samples in dictionaries by sample identifier, and sets of permitted analyses; they reject a duplicate entry with `add`, which returns `false`.

**Data processing.** Removing duplicate records, counting occurrences and grouping by key (“how many measurements per device”) are everyday patterns of `Set` and `Map`.

**Caching.** Servers store the results of expensive calculations in a dictionary; `LinkedHashMap` with access order makes it possible to discard the entries that have not been used for the longest time.

## Drugače: Bolj natančno

**The hash table.** `HashMap` stores an array of buckets. When it is more than $0.75$ full (the default load factor), it doubles the array and redistributes the elements. On average `get` and `put` are therefore immediate regardless of the size. Since version 8, Java turns a bucket with many collisions into a balanced tree.

**The red-black tree.** `TreeMap` and `TreeSet` are balanced search trees: the height is of the order of $\log_2 n$, so searching, inserting and deleting need about $\log_2 n$ comparisons. For a million elements this is about $20$ comparisons.

**Fail-fast iterators.** Checking for changes is done on a “best-effort” basis: Java does not guarantee that the exception will always be thrown (e.g. when the last but one element is deleted, the loop may end silently). We must therefore not rely on the exception in the logic of a program.

## Preveri se

? The `Set<String> s` already contains `"HCl"`. What does `s.add("HCl")` return?
- `true`, because adding succeeded.
~ A set does not add an element a second time; `add` returns `true` only for a new element.
+ `false`, and the set does not change.
- It throws an exception, because we may not add an element twice.
~ Calling `add` again is allowed; it just returns `false`. It is `Set.of` with two equal elements that throws an exception.
> A set stores each element at most once; `add` reports whether the set has changed.

? A collection has a million strings. Order `contains` from the fastest to the slowest: `ArrayList`, `HashSet`, `TreeSet`.
- `TreeSet`, `HashSet`, `ArrayList`
~ `TreeSet` needs about $20$ comparisons, `HashSet` one on average.
+ `HashSet`, `TreeSet`, `ArrayList`
- `ArrayList`, `HashSet`, `TreeSet`
~ In the worst case `ArrayList.contains` has to look through all million elements.
> `HashSet` immediately, `TreeSet` about $\log_2 10^6 \approx 20$ comparisons, `ArrayList` up to $10^6$ comparisons.

? What happens if, in the loop `for (Integer x : s)` over an `ArrayList` with the elements $4, 7, 2, 7, 9$, we call `s.remove(x)` whenever `x > 5`?
- It removes all the elements greater than $5$.
~ The list would change behind the iterator's back; the loop is interrupted by an exception before it reaches the end.
+ It removes the first $7$ and then throws a `ConcurrentModificationException`.
- It removes the element at index $7$ and throws an `IndexOutOfBoundsException`.
~ `x` has the type `Integer`, so `remove(x)` removes by value, not by index.
> At the next `next()` the iterator detects the change; the list is left as `[4, 2, 7, 9]`.

? What is `s.size()` after `Set<String> s = new HashSet<>(); s.add("Fe"); s.add("Cu"); s.add("Fe"); s.add("Zn"); s.remove("Cu");`?
- $4$
~ You are counting all the calls of `add`; the second `"Fe"` is not added, and `"Cu"` is removed.
- $3$
~ You took the repeated `"Fe"` into account, but not the removal of `"Cu"`.
+ $2$
> After the additions we have $\{\mathrm{Fe}, \mathrm{Cu}, \mathrm{Zn}\}$, and after the removal Fe and Zn are left.

? We go through the list `[4, 7, 2, 7, 9]` with an iterator and use `it.remove()` to remove all the elements greater than $5$. What is the sum of those that remain?
- $13$
~ This is $4 + 2 + 7$: you still have one seven left. The iterator goes through all the elements, so it removes both sevens and the nine.
+ $6$
- $29$
~ This is the sum of the whole list; `it.remove()` really does remove the elements.
> $4$ and $2$ are left, and their sum is $6$.

:::simboli
n | number of elements in the collection | | | the time of the operations depends on it
a, b | sets of substances on the shelves | | | in Example 1
:::
