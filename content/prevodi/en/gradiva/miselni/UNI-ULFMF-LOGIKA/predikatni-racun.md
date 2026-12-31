---
izvirnik: 264c63cc036f
avtor: AI
stanje: osnutek
---
- Predicate and domain
  - $P(x)$ becomes a proposition only with a value of $x$
  - its truth depends on the domain $D$
- Two quantifiers
  - $\forall x\, P(x)$: holds for every $x \in D$
  - $\exists x\, P(x)$: one witness is sufficient
  - finite domain: a long $\wedge$ or $\vee$
- Free and bound variable
  - in $\exists y\,(x < y)$ $y$ is bound, $x$ is free
- Bounded quantifiers
  - $\forall x \in A$: $x \in A \Rightarrow P(x)$
  - $\exists x \in A$: $x \in A \wedge P(x)$
  - mistake: using an implication with $\exists$
- Negation
  - $\neg\, \forall x\, P \sim \exists x\, \neg P$
  - $\neg\, \forall x\,(P \Rightarrow Q) \sim \exists x\,(P \wedge \neg Q)$
  - the domain is not negated
- Several quantifiers
  - each one flips, the order stays
  - $\exists y\, \forall x\, P \models \forall x\, \exists y\, P$, not conversely
  - counterexample: $y > x$ on $\mathbb{N}$
- Proving
  - you refute $\forall$ with a counterexample
  - you prove $\exists$ with a witness
