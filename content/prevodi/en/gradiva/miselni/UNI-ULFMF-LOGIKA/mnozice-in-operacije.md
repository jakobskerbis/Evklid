---
izvirnik: 8de43392dc48
avtor: AI
stanje: osnutek
---
- Set and element
  - $x \in A$, $x \notin A$, cardinality $|A|$
  - order and repetition do not matter
  - $\emptyset \neq \{\emptyset\}$
- Subset
  - $A \subseteq B \iff \forall x\,(x \in A \Rightarrow x \in B)$
  - $\emptyset \subseteq A$ for every $A$
  - mistake: confusing $\in$ and $\subseteq$
- Equality of sets
  - $A = B \iff A \subseteq B \wedge B \subseteq A$
  - proof for an arbitrary $x$
- Operations
  - $\cup$ or, $\cap$ and, $A^c$ not
  - $A \setminus B$: in $A$ and not in $B$
  - $|A \cup B| = |A| + |B| - |A \cap B|$
- Laws
  - $(A \cup B)^c = A^c \cap B^c$
  - $A \cap (B \cup C) = (A \cap B) \cup (A \cap C)$
- Power set
  - $\mathcal{P}(A)$: all subsets, including $\emptyset$ and $A$
  - $|\mathcal{P}(A)| = 2^{|A|}$, not $2n$
- Cartesian product
  - ordered pair: $(1, 2) \neq (2, 1)$
  - $|A \times B| = |A| \cdot |B|$
  - in general $A \times B \neq B \times A$
