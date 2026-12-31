---
izvirnik: 39e6092a2b80
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At a blood transfusion centre, $9$ people give blood in one morning. The nurse enters their blood groups in a list, and the command `len(set(groups))` returns $4$. Where have five donors gone?

Nowhere. Python answered a different question: **how many different** blood groups there were. And another oddity: if you ask the collection `{"A": 4, "O": 3}` for its “first element” with `[0]`, Python does not return $4$ but reports an error, although the data are there.

Both make sense once you get to know two new collections. A **dictionary** stores “name: data” pairs, and you look things up by name, not by position. A **set** stores each element only once. With them you can quickly count occurrences (diagnoses, nucleotides in DNA) and compare groups, for example the symptoms of two diseases.

## Razlaga

**First an example on paper.** The list of blood groups from the morning is:

```python
groups = ["A", "O", "A", "B", "O", "A", "AB", "O", "A"]
```

The nurse would write four rows on a sheet of paper and make tally marks next to each: A ||||, O |||, B |, AB |. On the left is a **label**, on the right a **number**. A dictionary is built in exactly this way:

```python
counter = {"A": 4, "O": 3, "B": 1, "AB": 1}
```

Each pair has a **key** (to the left of the colon) and a **value** (to the right). The key is like the address of a pigeonhole, and the value is what is in it.

**Definition.** A *dictionary* (type `dict`) is a collection of pairs `key: value` in which the keys are pairwise distinct and **hashable**: immutable objects, e.g. `int`, `float`, `str`, `bool` or a tuple of such values; a list, a set or a dictionary cannot be a key. Mathematically, a dictionary is a map from a finite set of keys to values. Two keys are the same if they are equal under `==`. That is why `{1: "a", 1.0: "b", True: "c"}` is not a dictionary with three keys but `{1: "c"}`: since `1 == 1.0 == True`, the first key written is kept, while the value is overwritten twice.

**Reading and writing.** You get to a value with the key in square brackets: `counter["O"]` is `3`. With the same notation you change a value or add a new pair: `counter["A"] = 5` overwrites the old value, `counter["A2"] = 1` adds a new key. Keys are **unique**: the same key cannot be in the dictionary twice. `len(counter)` gives the number of keys, not the sum of the values.

Because a dictionary is searched by key, `counter[0]` does not mean “the first pair”. Python looks for the key `0` (a number), does not find it and reports the error `KeyError`. The same happens with a key that is not there: `counter["C"]`. So before reading, check `if "C" in counter:` (for a dictionary the operator `in` looks at the keys) or use `counter.get("C", 0)`, which returns `0` if the key is not there. Precisely: `d.get(k, p)` returns `d[k]` if `k in d`, otherwise `p` (without `p` it returns `None`), and it does not change the dictionary.

:::premisli
Writing to a new key adds a pair, whereas reading a missing key reports an error. The dictionary is empty: `counter = {}`. Does the line `counter["A"] = counter["A"] + 1` make `{"A": 1}`? Why?
---
Python reports a `KeyError`. The right-hand side is evaluated first, but the key `"A"` does not exist yet, so it cannot be read. You have to write the first occurrence with `counter["A"] = 1`.
:::

**From the example to the procedure.** We turn the tally marks on paper into a loop. For each element we ask the same thing the nurse was asking herself: “Do I already have a row for this group?”

```python
counter = {}
for s in groups:
    if s in counter:
        counter[s] += 1
    else:
        counter[s] = 1
```

The notation `counter[s] += 1` is short for `counter[s] = counter[s] + 1`. The whole `if` can be written more briefly as `counter[s] = counter.get(s, 0) + 1`. The procedure works for any list or string: for diagnoses in patient records, for letters in a DNA sequence, for words in a medical report. You go through a dictionary with `for k in counter:`; the loop gives the keys, and you get the value with `counter[k]`.

**Proposition (correctness of counting).** Let `items` be a list of length $n$ with hashable elements. After the loop, for every element `x` of the list, `counter[x]` equals the number of occurrences of `x`, and the keys of the dictionary are exactly the distinct elements. Therefore the sum of the values equals $n$ and `len(counter) == len(set(items))` (`set`, see below, removes repetitions).

*Proof* (by induction on the number of elements processed). We prove a stronger statement: after the first $i$ elements have been processed, the keys are exactly the distinct ones among them, and the value of each is the number of its occurrences among them. Before the loop the dictionary is empty, so this holds for $i = 0$. Suppose it holds after $i$ elements and let the next one be `s`. If `s` is already a key, its value increases by $1$, otherwise `s` becomes a key with the value $1$; the other keys do not change. So the statement also holds after $i + 1$ elements, and for $i = n$ this is exactly the proposition on counting. Each step increases the sum of the values by $1$, so at the end it is $n$. $\square$

**Set: only the distinct ones.** Sometimes the number is not important, and you only want to know *what* occurs. Then you use a set. `set(groups)` makes the set `{"A", "O", "B", "AB"}`: the repetitions disappear, so `len` is $4$. A set has no order and no indices; Python may print it in any order. You create an empty set with `set()`, because `{}` is an empty dictionary. You add an element with `.add(x)`, and with `x in m` you check whether it is in the set.

**Definition.** A *set* (type `set`) is an unordered collection of pairwise distinct hashable elements. For sets $a$ and $b$ the operations are the same as in mathematics:

- union `a | b` $= a \cup b = \{x : x \in a \text{ or } x \in b\}$,
- intersection `a & b` $= a \cap b = \{x : x \in a \text{ and } x \in b\}$,
- difference `a - b` $= a \setminus b = \{x : x \in a \text{ and } x \notin b\}$,
- symmetric difference `a ^ b` $= (a \setminus b) \cup (b \setminus a)$, the elements of exactly one of the sets,
- `a <= b` is `True` if and only if $a \subseteq b$.

A dictionary and a set are **hash tables**: from an element (key) Python calculates the number `hash(x)` and from it directly the place in memory (more in the section “More precisely”). That is why `x in my_set` and `k in my_dict` on average take the same time regardless of the size, whereas `x in my_list` takes time proportional to the length of the list.

**Two sets together.** Take the symptoms of two diseases:

```python
flu = {"fever", "cough", "muscle pain", "fatigue"}
cold = {"cough", "runny nose", "sneezing", "fatigue"}
```

Draw two circles that partly overlap. In the overlap are cough and fatigue, in the left part only flu (fever, muscle pain), in the right part only a cold (runny nose, sneezing).

| Operation | Notation | Meaning | Result |
|---|---|---|---|
| union | `flu \| cold` | in at least one | $6$ symptoms |
| intersection | `flu & cold` | in both | cough, fatigue |
| difference | `flu - cold` | only in the first | fever, muscle pain |

The **union** joins both circles, the **intersection** takes only the overlap.

:::premisli
Flu has $4$ symptoms, and so does a cold: $4$. Why does the union have only $6$ elements and not $8$? How would you calculate the number of elements of the union from the size of the intersection?
---
Cough and fatigue are in both, but a set stores each element only once. We have $4 + 4 - 2 = 6$: the size of the union is the sum of the sizes minus the size of the intersection.
:::

**Theorem (the inclusion–exclusion principle).** Let $a$ and $b$ be finite sets, and $|a|$ the number of elements of the set $a$ (in Python `len(a)`). Then $|a \cup b| = |a| + |b| - |a \cap b|$.

*Proof.* The union splits into three disjoint parts: $a \setminus b$, $a \cap b$ and $b \setminus a$. Since $a$ is the disjoint union of $a \setminus b$ and $a \cap b$, we have $|a| = |a \setminus b| + |a \cap b|$, and likewise $|b| = |b \setminus a| + |a \cap b|$. We add: $|a| + |b| = |a \setminus b| + |b \setminus a| + 2|a \cap b| = |a \cup b| + |a \cap b|$. $\square$

## Rešeni primeri

### Example 1: body temperatures

On a ward these temperatures were measured: `temp = {"Ana": 37.2, "Bor": 38.5, "Cene": 36.8}`. In the evening Dana is admitted with $39.1\,^\circ\mathrm{C}$ and is entered with `temp["Dana"] = 39.1`. What is `temp["Bor"]`, what is `len(temp)` afterwards, and who has a fever ($38\,^\circ\mathrm{C}$ or more)?

**Podatki:** Ana $37.2\,^\circ\mathrm{C}$, Bor $38.5\,^\circ\mathrm{C}$, Cene $36.8\,^\circ\mathrm{C}$, new patient Dana $39.1\,^\circ\mathrm{C}$; fever limit $38\,^\circ\mathrm{C}$
**Iščemo:** `temp["Bor"]`, `len(temp)` and the names of the patients with a fever

:::formula
`dictionary[key]` returns the value; `dictionary[new_key] = value` adds a pair; `for k in dictionary:` gives the keys
:::

**Rešitev:**

1. The key `"Bor"` exists, so `temp["Bor"]` returns `38.5`.
2. The key `"Dana"` did not exist before, so the assignment adds a new pair: the dictionary has $3 + 1 = 4$ keys.
3. The loop `for k in temp:` with `if temp[k] >= 38:` checks everyone: Ana no, Bor yes, Cene no, Dana yes.
4. Answer: `temp["Bor"]` is `38.5`, `len(temp)` is $4$, and Bor and Dana have a fever.

### Example 2: counting blood groups

From the list `groups = ["A", "O", "A", "B", "O", "A", "AB", "O", "A"]`, make a dictionary of occurrences. What is `counter["A"]` and what is `len(counter)`?

**Podatki:** a list of $9$ blood groups: A, O, A, B, O, A, AB, O, A
**Iščemo:** `counter["A"]` and the number of keys `len(counter)`

:::formula
For each element `s`: `counter[s] = counter.get(s, 0) + 1`
:::

**Rešitev:**

1. We start with an empty dictionary `{}`, because we have not seen any group yet.
2. We trace the loop: A → `{"A": 1}`, O → `{"A": 1, "O": 1}`, A → `"A": 2`, B → new key, O → `"O": 2`, A → `"A": 3`, AB → new key, O → `"O": 3`, A → `"A": 4`.
3. The final dictionary: `{"A": 4, "O": 3, "B": 1, "AB": 1}`.
4. Check: the sum of the values must equal the length of the list, $4 + 3 + 1 + 1 = 9$.
5. Answer: `counter["A"]` is $4$, and the dictionary has $4$ keys (that is how many different groups there are).

### Example 3 (harder): which disease does the patient match?

A patient reports the symptoms `patient = {"cough", "sneezing", "runny nose"}`. The sets `flu` and `cold` are from the explanation. Similarity is measured by the **Jaccard index** $J(a, b) = |a \cap b| / |a \cup b|$ (for a non-empty union). (a) Calculate $J$ of the patient with each disease. (b) How many different symptoms do the two diseases cover together? (c) The patient then develops $k$ flu symptoms that they do not have yet. What is the smallest $k$ for which their index with flu is at least $0.5$?

**Podatki:** `flu` = {fever, cough, muscle pain, fatigue}; `cold` = {cough, runny nose, sneezing, fatigue}; `patient` = {cough, sneezing, runny nose}; limit $J \ge 0.5$
**Iščemo:** $J$(flu, patient), $J$(cold, patient), `len(flu | cold)`, the smallest $k$

:::formula
Common elements: `a & b`; all elements: `a | b`; $|a \cup b| = |a| + |b| - |a \cap b|$, where $|a|$ means `len(a)`
:::

**Rešitev:**

1. Intersection with flu: `flu & patient` is {cough}, size $1$. Union by the theorem: $4 + 3 - 1 = 6$. So $J = 1/6 \approx 0.17$.
2. Intersection with a cold: `cold & patient` is {cough, sneezing, runny nose}, size $3$. Union: $4 + 3 - 3 = 4$, so $J = 3/4 = 0.75$. The patient matches a cold better.
3. Union of the diseases: $4 + 4 - 2 = 6$, because cough and fatigue are in both.
4. (c) The flu symptoms that the patient does not have are `flu - patient` = {fever, muscle pain, fatigue}, so $0 \le k \le 3$. Each new symptom of this kind increases both the intersection and the patient's set by $1$: the intersection is $1 + k$ and the patient has $3 + k$ symptoms.
5. Union: $4 + (3 + k) - (1 + k) = 6$, independent of $k$, because the new symptoms are already in flu.
6. The condition $(1 + k)/6 \ge 0.5$ gives $1 + k \ge 3$, so $k \ge 2$. Check: $k = 1$ gives $2/6 \approx 0.33$, $k = 2$ gives $3/6 = 0.5$.
7. Answer: $J$ with flu is $1/6$ and with a cold $3/4$, so the patient matches a cold better; the diseases cover $6$ symptoms; the index with flu reaches $0.5$ only at $k = 2$ new flu symptoms.

Note: a calculation like this is only an exercise with data, not a diagnosis.

### Example 4: your turn

A section of DNA is written as the string `dna = "GATTACAGA"`. Count how many times each nucleotide occurs.

**Podatki:** the string `"GATTACAGA"` with $9$ characters (nucleotides A, C, G, T)
**Iščemo:** a dictionary of occurrences and the number of different nucleotides

:::formula
`for z in dna:` and `counter[z] = counter.get(z, 0) + 1`; different ones: `len(set(dna))`
:::

**Rešitev:**

1. A `for` loop over a string gives one character after another, just as over a list.
2. For each character we increase its count; the first time, `.get` starts it at $0$.
3. Trace the loop yourself, then check:

:::premisli
What is the final dictionary, and what is `len(set(dna))`?
---
`{"G": 2, "A": 4, "T": 2, "C": 1}`; the sum $2 + 4 + 2 + 1 = 9$ agrees with the length of the string. There are $4$ different nucleotides, so `len(set(dna))` is $4$.
:::

## Pogoste napake

- **A dictionary by position.** A dictionary has no indices: `counter[0]` looks for the key `0` and reports a `KeyError`. You get a value with its key, and you list the keys with `for k in counter:`.
- **Increasing a key that does not exist yet.** `counter[s] += 1` first has to read the old value, which does not exist at the first occurrence: `KeyError`. Use `if s in counter: … else: counter[s] = 1` or `.get(s, 0) + 1`.
- **Always `= 1`.** `counter[s] = 1` in the loop overwrites the value every time, so at the end all the values are $1$.
- **Union and intersection swapped.** We read the sign `&` as “and”, so it seems that `flu & cold` means “flu and cold together”. In fact `&` means “in both at once”, while everything together is given by `|`. The intersection is the overlap of the circles, the union everything that is covered.
- **`{}` as an empty set.** `{}` creates an empty dictionary, so `.add` reports an error. The empty set is `set()`.

## Povzetek

- A dictionary stores pairs `key: value`; keys are unique, you get a value with `dictionary[key]`, and you add a new pair or overwrite an old value with `dictionary[key] = value`.
- A key that does not exist gives a `KeyError`; check with `key in dictionary` or read with `dictionary.get(key, default)`.
- `len(dictionary)` is the number of keys; `for k in dictionary:` goes through the keys.
- Counting occurrences: an empty dictionary, then for each element `counter[x] = counter.get(x, 0) + 1`; the sum of the values is the length of the list.
- A set stores each element once, without order; `set(items)` removes repetitions, the empty set is `set()`.
- Union `a | b` (in at least one), intersection `a & b` (in both), difference `a - b` (only in the first); $|a \cup b| = |a| + |b| - |a \cap b|$.

## Za izpit

You must be able to state:

- the definition of a dictionary (keys pairwise distinct and hashable) and the exact meaning of `d[k]`, `d[k] = v`, `k in d` and `d.get(k, p)`;
- the definition of a set and of the operations `|`, `&`, `-`, `^`, `<=` in set notation;
- the inclusion–exclusion principle for two finite sets and its proof;
- the proposition on the correctness of counting occurrences with a proof by induction, and the consequence that the sum of the values is the length of the list;
- why a list cannot be a key and why `x in my_set` is faster than `x in my_list`.

### Problem 1

A laboratory records which ions were detected in which sample:

```python
results = [("V1", "Na"), ("V2", "Cl"), ("V1", "K"), ("V3", "Na"),
           ("V2", "Na"), ("V1", "Na"), ("V3", "Ca")]
ions = {}
for v, ion in results:
    if v not in ions:
        ions[v] = set()
    ions[v].add(ion)
number = {}
for v in ions:
    for ion in ions[v]:
        number[ion] = number.get(ion, 0) + 1
```

(a) Write down `ions` and `number` after the program has run. (b) Calculate `ions["V1"] & ions["V2"]`, `ions["V1"] ^ ions["V3"]` and `len(ions["V1"] | ions["V2"])`, the last one also with the inclusion–exclusion principle. (c) What is the sum of the values in `number`, and why is it not equal to `len(results)`?

**Rešitev:**

1. First loop: each sample gets an empty set at its first occurrence, then the ion is added. The pair `("V1", "Na")` occurs twice, but the set stores it once. We get `ions = {"V1": {"Na", "K"}, "V2": {"Cl", "Na"}, "V3": {"Na", "Ca"}}`.
2. The second loop counts how many samples contain each ion: Na is in all three, K, Cl and Ca each in one. `number = {"Na": 3, "K": 1, "Cl": 1, "Ca": 1}` (the order of the keys may be different).
3. The intersection `ions["V1"] & ions["V2"]` is `{"Na"}`.
4. Symmetric difference: K is in V1 and not in V3, Ca is in V3 and not in V1, so `{"K", "Ca"}`.
5. The union of V1 and V2 is {Na, K, Cl}, size $3$. By the theorem: $2 + 2 - 1 = 3$, which agrees.
6. (c) The sum of the values is $3 + 1 + 1 + 1 = 6$, which is the sum of the sizes of the sets $2 + 2 + 2 = 6$. There are $7$ measurements but the sum is only $6$, because `("V1", "Na")` is repeated and a set does not store repetitions.
7. Answer: `ions` and `number` as above; intersection {Na}, symmetric difference {K, Ca}, the union has $3$ elements; the sum of the values is $6$, not $7$, because of the duplicated measurement.

### Problem 2

State precisely the inclusion–exclusion principle for two finite sets and prove it. Then derive a formula for $|a \cup b \cup c|$ and check it on the sets `ions["V1"]`, `ions["V2"]`, `ions["V3"]` from Problem 1.

**Rešitev:**

1. Theorem: for finite sets $a$, $b$ we have $|a \cup b| = |a| + |b| - |a \cap b|$.
2. Proof: $a \cup b$ is the disjoint union of $a \setminus b$, $a \cap b$ and $b \setminus a$. From $|a| = |a \setminus b| + |a \cap b|$ and $|b| = |b \setminus a| + |a \cap b|$ it follows that $|a| + |b| = |a \cup b| + |a \cap b|$. $\square$
3. For three sets we apply the theorem to $a \cup b$ and $c$: $|a \cup b \cup c| = |a \cup b| + |c| - |(a \cup b) \cap c|$.
4. By distributivity $(a \cup b) \cap c = (a \cap c) \cup (b \cap c)$, and the intersection of these two is $a \cap b \cap c$. The theorem gives $|(a \cup b) \cap c| = |a \cap c| + |b \cap c| - |a \cap b \cap c|$.
5. We also substitute $|a \cup b| = |a| + |b| - |a \cap b|$: $|a \cup b \cup c| = |a| + |b| + |c| - |a \cap b| - |a \cap c| - |b \cap c| + |a \cap b \cap c|$.
6. Check: all three sets have $2$ elements each, and all the pairwise intersections and the triple intersection are {Na}. The formula gives $2 + 2 + 2 - 1 - 1 - 1 + 1 = 4$, and directly the union is {Na, K, Cl, Ca}, also $4$ elements.
7. Answer: $|a \cup b \cup c|$ is the sum of the sizes, minus the pairwise intersections, plus the triple intersection; for the samples we get $4$ different ions.

## Drugače: Z analogijo

**A dictionary is the filing cabinet in a doctor's surgery.** A folder has a label with a name (the key), and inside is the medical report (the value). The nurse does not ask for “the third folder” but for “Ana Novak's folder”. If there is no such folder, she cannot hand it over: that is a `KeyError`.

**A set is the list of allergies on a patient's card.** Penicillin is written once, no matter how many times the patient has mentioned it. Anyone prescribing one medicine to two patients avoids the union of their allergens.

## Drugače: Uporaba v stroki

In a chemical or clinical laboratory, a dictionary is a natural form for data: `{sample_label: concentration}` or `{ion: molar_mass}`, where you look up a value by its label, not by its row. Sets compare collections: `detected - permitted` immediately shows unexpected substances in a sample, and the intersection of the compounds in two batches shows the common impurities. Counting with `.get(k, 0) + 1` is the basis of histograms, for example of how many times each codon occurs in a DNA sequence.

## Drugače: Bolj natančno

A dictionary and a set are built as a **hash table**. From a key Python calculates a number, the hash value (`hash(k)`), and from it directly the place in memory. That is why `x in my_set` and `my_dict[k]` on average take the same time regardless of the size of the collection. For a list, `x in my_list` has to look through the elements one after another, so for $n$ elements it takes time proportional to $n$.

This gives the condition for keys: the hash value must not change, so `{[1, 2]: "x"}` raises `TypeError: unhashable type: 'list'`.

Since Python 3.7 a dictionary has kept the insertion order of its keys, so a loop returns them in that order. A set has no such guarantee.

The set operations also exist as methods: `a.union(b)`, `a.intersection(b)`, `a.difference(b)`, `a.symmetric_difference(b)`.

## Preveri se

? A program contains `pressure = {"Ana": 120, "Bor": 135}`. What is `"Ana"` in this dictionary?
- A value that the dictionary stores.
~ The value is to the right of the colon ($120$). `"Ana"` is the label by which you look it up.
+ A key with which you get a value: `pressure["Ana"]` is $120$.
- The index of the first element.
~ A dictionary has no indices by position. `pressure[0]` would raise a `KeyError`.
> To the left of the colon is the key, to the right the value. You get to the value with the key.

? You execute `counter = {}` and then `counter["A"] += 1`. What happens?
- `counter` becomes `{"A": 1}`.
~ That would be the case if Python started at $0$. For `+=` it first has to read the old value, which does not exist.
+ Python reports a `KeyError`, because the key `"A"` does not exist yet.
- `counter` stays empty, there is no error.
~ Python does not silently skip a failed operation: it stops with an error.
> Write the first occurrence with `counter["A"] = 1` or use `counter.get("A", 0) + 1`.

? `s = ["cough", "fever", "cough", "cough", "headache", "fever", "cough"]` and `counter` is the dictionary of occurrences from `s`. What does `print(len(s), len(set(s)), counter["cough"])` print?
- `7 7 4`
~ `set` removes repetitions: the different symptoms are only cough, fever and headache, so $3$.
+ `7 3 4`
- `3 3 4`
~ `len(s)` counts all the elements of the list, including repetitions, and there are $7$ of them. Only `len(set(s))` counts the different ones.
> The list has $7$ elements, there are $3$ different symptoms, and cough occurs $4$ times.

? After a correct counting loop over the list `["A", "O", "A", "AB", "O", "A"]`, what is `counter["O"]`?
- $6$
~ That is the length of the whole list, not the number of occurrences of group O.
- $3$
~ $3$ is the number of different groups (`len(counter)`) or the number of occurrences of A, not of group O.
+ $2$
- $1$
~ You get this if you always write `counter[s] = 1` in the loop and overwrite the value instead of increasing it.
> Group O occurs in the second and fifth places, so `counter["O"]` is $2$.

? Patient 1 is allergic to `{"penicillin", "aspirin", "latex"}`, patient 2 to `{"aspirin", "nuts"}`. What is `len(b1 | b2)`?
- $5$
~ Aspirin is in both, but a union stores each element only once: $3 + 2 - 1$.
- $1$
~ $1$ is the size of the intersection (`b1 & b2`, only aspirin), not of the union.
+ $4$
> The union is {penicillin, aspirin, latex, nuts}: $3 + 2 - 1 = 4$.

:::simboli
a | the first set (a Python set) | | | the number of elements $\lvert a \rvert$ is len(a)
b | the second set (a Python set) | | |
:::
