---
izvirnik: e02b2a99538f
avtor: AI
stanje: osnutek
---
- Von Neumann numbers
  - $0 = \emptyset$, $S(n) = n \cup \{n\}$
  - $n = \{0, \ldots, n-1\}$, $m < n$ means $m \in n$
- ZFC axioms
  - ten axioms, without choice: ZF
  - separation only from an existing set
  - Russell: there is no set of all sets
- The set $\omega$
  - the smallest inductive set
  - its existence is guaranteed by the axiom of infinity
- Peano arithmetic
  - induction follows from the minimality of $\omega$
  - $a + S(b) = S(a + b)$, $a \cdot S(b) = a \cdot b + a$
- Mathematical induction
  - base case $P(0)$ and step $P(n) \Rightarrow P(n+1)$
  - equivalent: strong induction, well-ordering
  - careful: the step can fail for a small $n$
- Axiom of choice
  - a choice function for a family of non-empty sets
  - finite families: ZF is enough
- Zorn's lemma
  - every chain has an upper bound in $P$ ⇒ a maximal element
  - maximal is not necessarily greatest
  - equivalent to AC; example: a spanning tree of an infinite graph
