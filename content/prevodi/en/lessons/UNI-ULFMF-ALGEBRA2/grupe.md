---
izvirnik: 59b1cbf23013
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

When biologists first took a close look at the shell (capsid) of small viruses with cryo-electron microscopy, they found a surprising regularity. The shell of the satellite tobacco necrosis virus is made of exactly $60$ identical protein subunits; larger viruses have $180$, $240$ or $420$ subunits, but never, for example, $50$ or $100$. The matrices and eigenvalues of linear algebra describe each individual rotation of the shell, but they do not tell us why $60$ of all numbers is special.

The answer lies in the structure of **all** the rotations at once. The rotations that map an icosahedron onto itself can be composed, they have inverse rotations, and they include the identity. Such a set is a **group**, and it has exactly $60$ elements. If each subunit lies in “its own” place, which the rotations move to all the other places, there are exactly as many subunits as there are elements in the group. Groups are the language of symmetry in chemistry, crystallography, particle physics and cryptography. From linear algebra you already know several groups: invertible, orthogonal and rotation matrices.

## Razlaga

**1. Groups.**

**Definition.** A **group** is a set $G$ with an operation $\ast$ that assigns to each pair $a, b \in G$ an element $a \ast b \in G$ (closure), such that:

1. **associativity:** $(a \ast b) \ast c = a \ast (b \ast c)$ for all $a, b, c$;
2. **identity:** there exists $e \in G$ with $e \ast a = a \ast e = a$ for all $a$;
3. **inverses:** for every $a$ there exists $a^{-1}$ with $a \ast a^{-1} = a^{-1} \ast a = e$.

If, in addition, $a \ast b = b \ast a$ for all $a, b$, the group is **commutative** (Abelian). The number of elements $\lvert G \rvert$ is the **order of the group**.

Examples: $(\mathbb Z, +)$ with identity $0$; $(\mathbb R \setminus \{0\}, \cdot)$ with identity $1$; $\mathrm{GL}_n(\mathbb R)$ (invertible $n \times n$ matrices with multiplication), which is not commutative for $n \ge 2$; $\mathbb Z_n = \{0, 1, \dots, n - 1\}$ with addition modulo $n$. Not groups: $(\mathbb N, +)$, because $3$ has no opposite element; $(\mathbb Z, \cdot)$, because $2$ has no reciprocal.

*Preveri v eni vrstici:* is the set of orthogonal matrices $\mathrm O(n)$ with multiplication a group? (Yes: $Q_1Q_2$ is orthogonal, $Q^{-1} = Q^T$ is orthogonal, $I$ is the identity.)

**2. First properties.** **Proposition.** In a group there is only one identity, every element has only one inverse, $(ab)^{-1} = b^{-1}a^{-1}$ holds, and so does cancellation: from $ab = ac$ it follows that $b = c$.

**Proof.** If $e$ and $e'$ are identities, then $e = ee' = e'$. If $b$ and $c$ are inverses of $a$, then $b = b(ac) = (ba)c = c$. Since $(ab)(b^{-1}a^{-1}) = a(bb^{-1})a^{-1} = e$, $b^{-1}a^{-1}$ is the inverse of $ab$. Cancellation: we multiply both sides of $ab = ac$ on the left by $a^{-1}$. $\square$

The order in $(ab)^{-1}$ is reversed, as when undressing: first you take off your shoe, then your sock. From now on we write the operation as multiplication, $ab$.

**3. The order of an element.** For $a \in G$ we write $a^k = a \cdots a$ ($k$ times). The **order of the element** $a$ is the smallest $k \ge 1$ with $a^k = e$ (if it exists). A group is **cyclic** if there exists $g$ such that every element is an integer power of $g$ (including $g^0 = e$ and $g^{-k} = (g^{-1})^k$); then $G = \langle g \rangle$. $\mathbb Z_n$ is cyclic with generator $1$.

*Preveri v eni vrstici:* what is the order of $4$ in $\mathbb Z_6$? ($4, 8 \equiv 2, 12 \equiv 0$, so the order is $3$.)

**4. Subgroups.**

**Definition.** A subset $H \subseteq G$ is a **subgroup** ($H \le G$) if it is itself a group under the same operation.

**Theorem (subgroup criterion).** A non-empty $H \subseteq G$ is a subgroup if and only if $ab^{-1} \in H$ for all $a, b \in H$.

**Proof.** A subgroup obviously satisfies the condition. Conversely: take $a \in H$; for $b = a$ we have $e = aa^{-1} \in H$. From $e, b \in H$ it follows that $b^{-1} = eb^{-1} \in H$. For $a, b \in H$ we therefore have $ab = a(b^{-1})^{-1} \in H$. Associativity is inherited from $G$. $\square$

Examples: $\mathrm{SO}(n) \le \mathrm O(n) \le \mathrm{GL}_n(\mathbb R)$; $n\mathbb Z \le \mathbb Z$; $\{0, 2, 4\} \le \mathbb Z_6$.

**Definition.** For $H \le G$ and $a \in G$ the set $aH = \{ah : h \in H\}$ is a **left coset** of the subgroup $H$.

**Theorem (Lagrange).** If $G$ is finite and $H \le G$, then $\lvert H \rvert$ divides $\lvert G \rvert$.

**Proof.** (i) Every coset has $\lvert H \rvert$ elements: the map $h \mapsto ah$ is injective by cancellation. (ii) Two cosets are either equal or disjoint: if $x \in aH \cap bH$, then $x = ah_1 = bh_2$, so $a = bh_2h_1^{-1} \in bH$ and $aH \subseteq bH$; symmetrically $bH \subseteq aH$. (iii) Every $a$ lies in $aH$, since $e \in H$. The cosets therefore partition $G$ into pieces of equal size, so $\lvert G \rvert = k \cdot \lvert H \rvert$, where $k$ is the number of cosets. $\square$

**Corollary.** The order of every element divides $\lvert G \rvert$ (the order of $a$ is the order of the subgroup $\langle a \rangle$). A group of prime order is cyclic (Task 2).

:::premisli
Can a group with $15$ elements have an element of order $4$? Can it have a subgroup with $6$ elements?
---
No and no. By Lagrange, the order of an element and the order of a subgroup divide $15$. The only divisors of $15$ are $1, 3, 5, 15$.
:::

**5. Permutations.** A **permutation** of the set $\{1, \dots, n\}$ is a bijection of the set onto itself. All the permutations, with composition, form the **symmetric group** $S_n$ of order $n!$. Convention: $\sigma\tau$ means “first $\tau$, then $\sigma$” (as with the composition of functions).

A **cycle** $(a_1\;a_2\;\dots\;a_k)$ sends $a_1 \mapsto a_2 \mapsto \dots \mapsto a_k \mapsto a_1$ and leaves the other points alone. A cycle of length $2$ is a **transposition**.

**Theorem.** (a) Every permutation is a product of disjoint cycles, uniquely up to order. (b) The order of a permutation is the lowest common multiple ($\operatorname{lcm}$) of the lengths of its cycles. (c) Every permutation is a product of transpositions; the parity of their number is always the same for a given permutation.

You get the decomposition in (a) by following the point $1$ until it returns, and then taking the smallest unused point. For (b): disjoint cycles commute, and a cycle of length $k$ has order $k$. For (c): $(a_1\;a_2\;\dots\;a_k) = (a_1\;a_k)\cdots(a_1\;a_3)(a_1\;a_2)$, so a cycle of length $k$ is a product of $k - 1$ transpositions.

**Definition.** The **sign** $\operatorname{sgn}\sigma$ is $+1$ if $\sigma$ is a product of an even number of transpositions (an even permutation), and $-1$ otherwise. The even permutations form the **alternating group** $A_n$ of order $\frac{n!}{2}$ (for $n \ge 2$). You know the sign from the Leibniz formula for the determinant.

*Preveri v eni vrstici:* is $(1\;2\;3)$ even? (Yes: length $3$ gives $2$ transpositions.)

**6. Homomorphisms.**

**Definition.** A map $f\colon G \to K$ between groups is a **homomorphism** if $f(ab) = f(a)f(b)$ for all $a, b \in G$. A bijective homomorphism is an **isomorphism** ($G \cong K$). The **kernel** is $\ker f = \{a \in G : f(a) = e_K\}$, and the **image** is $\operatorname{im} f = f(G)$.

**Proposition.** For a homomorphism we have $f(e_G) = e_K$ and $f(a^{-1}) = f(a)^{-1}$; $\ker f$ is a subgroup of $G$, $\operatorname{im} f$ is a subgroup of $K$; $f$ is injective if and only if $\ker f = \{e_G\}$.

**Proof.** From $f(e) = f(ee) = f(e)f(e)$ we get $f(e) = e_K$ by cancellation. From $f(a)f(a^{-1}) = f(e) = e_K$ it follows that $f(a^{-1}) = f(a)^{-1}$. For $a, b \in \ker f$ we have $f(ab^{-1}) = e_K e_K^{-1} = e_K$, so $\ker f$ is a subgroup by the criterion; similarly for the image. If $f$ is injective, the kernel contains only $e_G$. Conversely: from $f(a) = f(b)$ it follows that $f(ab^{-1}) = e_K$, so $ab^{-1} \in \ker f = \{e\}$ and $a = b$. $\square$

Examples: $\det\colon \mathrm{GL}_n(\mathbb R) \to \mathbb R \setminus \{0\}$ with kernel $\mathrm{SL}_n(\mathbb R)$; $\operatorname{sgn}\colon S_n \to \{1, -1\}$ with kernel $A_n$; $\exp\colon (\mathbb R, +) \to (\mathbb R_{>0}, \cdot)$ is an isomorphism, since $e^{x+y} = e^xe^y$.

:::premisli
Why is $f\colon \mathbb Z \to \mathbb Z$, $f(x) = x + 1$, not a homomorphism, although it is a bijection? Which condition in the proposition fails at once?
---
A homomorphism must send the identity to the identity, $f(0) = 0$. Here $f(0) = 1$. Indeed: $f(1 + 1) = 3$, $f(1) + f(1) = 4$.
:::

## Rešeni primeri

### Example 1 (easier)

In $S_5$ let $\sigma = (1\;3\;5)(2\;4)$ and $\tau = (1\;2)(3\;4\;5)$. Calculate $\sigma\tau$ and $\tau\sigma$, the order and sign of $\sigma$, and $\sigma^{-1}$.

**Podatki:** $\sigma = (1\;3\;5)(2\;4)$, $\tau = (1\;2)(3\;4\;5)$ in $S_5$; $\sigma\tau$ means $\tau$ first
**Iščemo:** $\sigma\tau$, $\tau\sigma$, the order and $\operatorname{sgn}\sigma$, $\sigma^{-1}$

:::formula
The order is the $\operatorname{lcm}$ of the lengths of the disjoint cycles; a cycle of length $k$ is a product of $k - 1$ transpositions; the inverse of a cycle is the same cycle in reverse order.
:::

**Rešitev:**

1. $\sigma\tau$, the point $1$: $\tau$ sends it to $2$, $\sigma$ sends the two to $4$; so $1 \mapsto 4$. The point $4$: $\tau$ to $5$, $\sigma$ to $1$; so $4 \mapsto 1$.
2. The point $2$: $\tau$ to $1$, $\sigma$ to $3$; the point $3$: $\tau$ to $4$, $\sigma$ to $2$. The point $5$: $\tau$ to $3$, $\sigma$ to $5$, so it is fixed. It follows that $\sigma\tau = (1\;4)(2\;3)$.
3. In the same way $\tau\sigma = (1\;4)(2\;5)$. Since $\sigma\tau \ne \tau\sigma$, $S_5$ is not commutative.
4. Order: cycles of lengths $3$ and $2$ give $\operatorname{lcm}(3, 2) = 6$.
5. Sign: $2 + 1 = 3$ transpositions, an odd permutation, $\operatorname{sgn}\sigma = -1$.
6. Inverse: $\sigma^{-1} = (1\;5\;3)(2\;4)$.
7. Answer: $\sigma\tau = (1\;4)(2\;3)$, $\tau\sigma = (1\;4)(2\;5)$; $\sigma$ has order $6$, is odd, $\sigma^{-1} = (1\;5\;3)(2\;4)$.

### Example 2

A capsid has the shape of a regular icosahedron ($12$ vertices, $20$ faces, $30$ edges). Count the rotations that map the icosahedron onto itself. What orders can the subgroups of this group have, and what orders do its elements have?

**Podatki:** icosahedron: $12$ vertices (with $5$ faces at each vertex), $20$ triangular faces, $30$ edges
**Iščemo:** the order of the rotation group $G$, the possible orders of subgroups and the orders of the elements

:::formula
Every rotation except the identity has an axis through a pair of opposite vertices, face centres or edge midpoints. Lagrange: the order of a subgroup divides $\lvert G \rvert$.
:::

**Rešitev:**

1. Identity: $1$ element.
2. Axes through opposite vertices: $\frac{12}{2} = 6$ axes; $5$ faces meet at a vertex, so the rotations are through $72°$, $144°$, $216°$, $288°$: $6 \cdot 4 = 24$ elements of order $5$.
3. Axes through the centres of opposite faces: $\frac{20}{2} = 10$ axes, rotations through $120°$ and $240°$: $10 \cdot 2 = 20$ elements of order $3$.
4. Axes through the midpoints of opposite edges: $\frac{30}{2} = 15$ axes, a rotation through $180°$: $15$ elements of order $2$.
5. In total: $1 + 24 + 20 + 15 = 60$.
6. The orders of the elements $1, 2, 3, 5$ do divide $60$. A subgroup can only have an order that divides $60$: $1, 2, 3, 4, 5, 6, 10, 12, 15, 20, 30, 60$. (Lagrange tells us which orders are **possible**; it does not guarantee that a subgroup of each order exists.)
7. Answer: the rotation group of the icosahedron has $60$ elements; the orders of the elements are $1, 2, 3, 5$. A capsid with one subunit for each element of the group has $60$ subunits.

### Example 3 (harder)

Let $f\colon \mathrm{GL}_2(\mathbb R) \to \mathbb R \setminus \{0\}$, $f(A) = \det A$. (a) Prove that $f$ is a homomorphism, and determine its kernel and image. (b) Is $f$ injective? (c) Show that the set of matrices with determinant $2$ is a left coset of the kernel, and write it as $A_0\,\mathrm{SL}_2(\mathbb R)$ for a specific $A_0$.

**Podatki:** $f(A) = \det A$ on $\mathrm{GL}_2(\mathbb R)$; the target group $(\mathbb R \setminus \{0\}, \cdot)$
**Iščemo:** a proof that it is a homomorphism, $\ker f$, $\operatorname{im} f$, injectivity, the coset

:::formula
$\det(AB) = \det A \cdot \det B$; $\ker f = \{A : f(A) = 1\}$; $f$ is injective exactly when $\ker f$ is trivial.
:::

**Rešitev:**

1. (a) For $A, B \in \mathrm{GL}_2$ we have $f(AB) = \det(AB) = \det A \det B = f(A)f(B)$; $f$ is a homomorphism.
2. Kernel: $\ker f = \{A : \det A = 1\} = \mathrm{SL}_2(\mathbb R)$, a subgroup by the proposition.
3. Image: for every $t \ne 0$ we have $\det\begin{pmatrix} t & 0 \\ 0 & 1 \end{pmatrix} = t$, so $\operatorname{im} f = \mathbb R \setminus \{0\}$.
4. (b) The matrix $\begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix} \ne I$ has determinant $1$, so it is in the kernel; the kernel is not trivial, and $f$ is not injective.
5. (c) Take $A_0 = \begin{pmatrix} 2 & 0 \\ 0 & 1 \end{pmatrix}$, $\det A_0 = 2$. For $S \in \mathrm{SL}_2$ we have $\det(A_0S) = 2 \cdot 1 = 2$, so $A_0\,\mathrm{SL}_2 \subseteq \{B : \det B = 2\}$.
6. Conversely, if $\det B = 2$, then $\det(A_0^{-1}B) = \frac{2}{2} = 1$, so $S = A_0^{-1}B \in \mathrm{SL}_2$ and $B = A_0S$.
7. Answer: $f$ is a homomorphism with kernel $\mathrm{SL}_2(\mathbb R)$ and image $\mathbb R \setminus \{0\}$, and it is not injective; the matrices with determinant $2$ are exactly the coset $A_0\,\mathrm{SL}_2(\mathbb R)$ with $A_0 = \operatorname{diag}(2, 1)$. The cosets of the kernel are precisely the “layers” with the same value of $f$.

### Example 4: your turn

The permutation $\rho \in S_7$ sends $1 \mapsto 3$, $2 \mapsto 5$, $3 \mapsto 1$, $4 \mapsto 6$, $5 \mapsto 2$, $6 \mapsto 7$, $7 \mapsto 4$. Write it in disjoint cycles, and determine its order and sign.

**Podatki:** the images under $\rho$: $1 \mapsto 3$, $2 \mapsto 5$, $3 \mapsto 1$, $4 \mapsto 6$, $5 \mapsto 2$, $6 \mapsto 7$, $7 \mapsto 4$
**Iščemo:** the decomposition into cycles, the order, $\operatorname{sgn}\rho$

:::formula
Follow a point until it returns; the order is the $\operatorname{lcm}$ of the lengths; a cycle of length $k$ contributes $k - 1$ transpositions.
:::

**Rešitev:**

1. From $1$: $1 \mapsto 3 \mapsto 1$, the cycle $(1\;3)$. From $2$: $(2\;5)$. From $4$: $4 \mapsto 6 \mapsto 7 \mapsto 4$, the cycle $(4\;6\;7)$.
2. Determine the order and the sign.

:::premisli
What are the order and the sign?
---
$\rho = (1\;3)(2\;5)(4\;6\;7)$. The order is $\operatorname{lcm}(2, 2, 3) = 6$. The number of transpositions is $1 + 1 + 2 = 4$, so $\rho$ is even, $\operatorname{sgn}\rho = 1$.
:::

## Pogoste napake

- **The wrong order of composition.** $\sigma\tau$ means $\tau$ first. Anyone who starts with $\sigma$ gets $\tau\sigma$, which in $S_n$ is usually a different permutation. Write down the convention before you calculate.
- **The order as the sum of the lengths.** The permutation $(1\;2\;3)(4\;5)$ does not have order $5$, but $\operatorname{lcm}(3, 2) = 6$. The sum of the lengths is only the number of points moved.
- **Parity from the length of the cycle.** A cycle of length $3$ is an **even** permutation (two transpositions). The parity of a cycle is opposite to the parity of its length.
- **The converse of Lagrange's theorem.** Lagrange does not say that there is a subgroup for every divisor. $A_4$ has $12$ elements, but no subgroup of order $6$.
- **Forgetting closure or the identity for a subgroup.** The set of odd integers is not a subgroup of $(\mathbb Z, +)$: $1 + 1 = 2$ is not odd, $0$ is not in the set. The criterion requires a non-empty set and $ab^{-1} \in H$.
- **$(ab)^{-1} = a^{-1}b^{-1}$.** In a non-commutative group the correct expression is $b^{-1}a^{-1}$. For matrices: $(AB)^{-1} = B^{-1}A^{-1}$.

## Povzetek

- Group: closure, associativity, identity, inverses; the identity and the inverses are unique, $(ab)^{-1} = b^{-1}a^{-1}$.
- Subgroup: a non-empty $H$ with $ab^{-1} \in H$. Lagrange: $\lvert H \rvert$ divides $\lvert G \rvert$, by partitioning into the cosets $aH$.
- The order of an element divides the order of the group; a group of prime order is cyclic.
- $S_n$ has $n!$ elements; decomposition into disjoint cycles, the order is the $\operatorname{lcm}$ of the lengths, a cycle of length $k$ is $k - 1$ transpositions; $A_n$ has $\frac{n!}{2}$ elements.
- Homomorphism $f(ab) = f(a)f(b)$; $f(e) = e$; the kernel and the image are subgroups; injective exactly when the kernel is trivial. Examples: $\det$ with kernel $\mathrm{SL}_n$, $\operatorname{sgn}$ with kernel $A_n$.

## Za izpit

You must be able to give:

- the definitions of a group, a subgroup, the order of an element, a cyclic group, a homomorphism, the kernel and the image,
- the subgroup criterion with its proof,
- Lagrange's theorem with its proof and its corollaries,
- the decomposition of a permutation into disjoint cycles, the order and the sign of a permutation,
- the proposition on the kernel of a homomorphism with its proof (injective exactly when the kernel is trivial).

### Task 1

(a) For each type of decomposition into disjoint cycles in $S_5$ determine the number of permutations and their order. Check that there are $120$ in total. (b) Which of these permutations are even? Check that there are $60$ of them. (c) Does $S_5$ have an element of order $10$? Justify your answer.

**Rešitev:**

1. Identity: $1$ permutation, order $1$.
2. Transpositions $(a\;b)$: $\binom52 = 10$, order $2$.
3. Two disjoint transpositions: $\frac{\binom52\binom32}{2} = \frac{10 \cdot 3}{2} = 15$, order $2$ (we divide by $2$ because the order of the transpositions does not matter).
4. Cycles of length three: $\binom53 \cdot 2 = 20$ (three points, two cycles on them), order $3$.
5. A cycle of length three and a transposition: $20 \cdot 1 = 20$, order $\operatorname{lcm}(3, 2) = 6$.
6. Cycles of length four: $\binom54 \cdot 3! = 30$, order $4$.
7. Cycles of length five: $4! = 24$, order $5$.
8. Sum: $1 + 10 + 15 + 20 + 20 + 30 + 24 = 120$.
9. (b) The number of transpositions by type: $0, 1, 2, 2, 3, 3, 4$. The even ones are the identity, the double transpositions, and the cycles of length three and five: $1 + 15 + 20 + 24 = 60 = \frac{5!}{2}$.
10. (c) Order $10$ would require cycles of lengths $5$ and $2$, that is, $7$ points. In $S_5$ there are only $5$, so there is no element of order $10$ (although $10$ divides $120$).
11. Answer: orders $1, 2, 3, 4, 5, 6$ with $1, 25, 20, 30, 24, 20$ elements; $A_5$ has $60$ elements; there is no element of order $10$. (The rotation group of the icosahedron from Example 2 is isomorphic to $A_5$: it also has $15$ elements of order $2$, $20$ of order $3$ and $24$ of order $5$.)

### Task 2

State precisely and prove Lagrange's theorem. Then prove: (a) a group of prime order $p$ is cyclic; (b) the only homomorphism $\mathbb Z_5 \to \mathbb Z_6$ is the zero homomorphism.

**Rešitev:**

1. Theorem: if $G$ is a finite group and $H \le G$, then $\lvert H \rvert$ divides $\lvert G \rvert$.
2. Proof: the map $H \to aH$, $h \mapsto ah$, is a bijection (surjective by definition, injective by cancellation), so $\lvert aH \rvert = \lvert H \rvert$.
3. If $aH \cap bH \ne \emptyset$, then $ah_1 = bh_2$, so $a = bh_2h_1^{-1}$, and for every $h$ we have $ah = b(h_2h_1^{-1}h) \in bH$; so $aH \subseteq bH$, and by symmetry the two are equal.
4. Since $a = ae \in aH$, the cosets cover $G$. They are pairwise disjoint and of equal size, so $\lvert G \rvert = k\lvert H \rvert$. $\square$
5. (a) Let $\lvert G \rvert = p$ and $g \ne e$. The order of $\langle g \rangle$ divides $p$ and is greater than $1$, so it is $p$. Therefore $\langle g \rangle = G$.
6. (b) Let $f\colon \mathbb Z_5 \to \mathbb Z_6$ be a homomorphism and $x = f(1)$. Since in $\mathbb Z_5$ the sum of five ones equals $0$, we have $5x = f(0) = 0$ in $\mathbb Z_6$.
7. The order of $x$ in $\mathbb Z_6$ divides $6$ (Lagrange) and divides $5$ (because $5x = 0$), so it is $1$ and $x = 0$. Then $f(k) = kx = 0$ for all $k$.
8. Answer: a group of prime order is generated by any non-identity element; the only homomorphism $\mathbb Z_5 \to \mathbb Z_6$ is the zero one, because $5$ and $6$ are coprime.

## Drugače: Na sliki

Symmetries of an equilateral triangle with vertices $1$, $2$, $3$:

:::risba skica
opis: An equilateral triangle with vertices 1 at the top, 2 at the bottom left and 3 at the bottom right. In the middle the centre of the triangle is marked, about which we rotate the triangle.
območje: -1; -0,8 .. 5; 4,3
enota: 40
lik: 0; 0 -> 4; 0 -> 2; 3,464
točka: 2; 1,155
točka: 2; 3,464 | 1 | nad
točka: 0; 0 | 2 | levo
točka: 4; 0 | 3 | desno
:::

- The rotation through $120°$ sends $1 \to 2 \to 3 \to 1$: the permutation $(1\;2\;3)$; through $240°$: $(1\;3\;2)$.
- The reflection in the axis through $1$ swaps $2$ and $3$: $(2\;3)$; similarly $(1\;3)$ and $(1\;2)$.
- With the identity this makes $6$ symmetries, exactly all $3! = 6$ permutations of the vertices. The symmetry group of the triangle is therefore $S_3$.

The rotations $\{\mathrm{id}, (1\;2\;3), (1\;3\;2)\}$ form a subgroup of order $3$ (this is $A_3$), and the reflections are odd. Two reflections one after the other give a rotation: $(1\;2)(2\;3) = (1\;2\;3)$. Here the sign tells us whether the symmetry preserves the sense in which the vertices are traversed.

## Drugače: Uporaba v stroki

- **Structural biology.** When capsids are reconstructed from cryo-electron microscopy images, the programs use the icosahedral group of order $60$: each image counts as $60$ images, which improves the resolution. The theory of “triangulation numbers” $T$ says that icosahedral capsids have $60T$ subunits ($T = 1, 3, 4, 7, \dots$). The protein ferritin, made of $24$ subunits, has octahedral symmetry with a rotation group of order $24$.
- **Chemistry and spectroscopy.** The point groups of molecules (e.g. the water molecule has $4$ symmetries) predict which vibrations are visible in the infrared spectrum and which orbitals can mix.
- **Crystallography.** $230$ space groups classify all crystal structures; determining the group is the first step in solving a protein structure from X-ray diffraction.
- **Cryptography.** The Diffie–Hellman protocol and elliptic-curve cryptography compute in large finite commutative groups, where $g^k$ is easy to calculate, but finding $k$ from $g^k$ is practically impossible.

## Drugače: Bolj natančno

**Group actions.** A group $G$ **acts** on a set $X$ if each $g$ determines a bijection $x \mapsto g \cdot x$ and $(gh) \cdot x = g \cdot (h \cdot x)$. **Orbit–stabiliser theorem:** $\lvert G \rvert = \lvert G \cdot x \rvert \cdot \lvert G_x \rvert$. For the icosahedron: the orbit of a vertex has $12$ elements, the stabiliser (the rotations about the axis through the vertex) has $5$, so $\lvert G \rvert = 60$, without counting axes.

**Normal subgroups and quotients.** A subgroup $N$ is **normal** if $gNg^{-1} = N$ for all $g$. The kernel of every homomorphism is a normal subgroup; on the cosets of a normal subgroup there is a natural operation $(aN)(bN) = abN$. **First isomorphism theorem:** $G/\ker f \cong \operatorname{im} f$; for example $\mathrm{GL}_n/\mathrm{SL}_n \cong \mathbb R \setminus \{0\}$.

**Cayley's theorem.** Every group of order $n$ is isomorphic to some subgroup of $S_n$: an element $a$ permutes the elements of the group by $x \mapsto ax$. So permutations are “all” the finite groups.

## Preveri se

? Which operation table on the set $\{e, a, b\}$ defines a group (row $x$, column $y$, entry $xy$)?
- Rows $e{:}\ e, a, b$; $a{:}\ a, a, b$; $b{:}\ b, b, e$.
~ In the row $a$, $a$ is repeated: $a \cdot e = a \cdot a$ would give $e = a$ by cancellation. In the table of a group each element appears exactly once in every row.
+ Rows $e{:}\ e, a, b$; $a{:}\ a, b, e$; $b{:}\ b, e, a$.
- Rows $e{:}\ e, a, b$; $a{:}\ a, e, e$; $b{:}\ b, e, e$.
~ The element $e$ appears twice in the row $a$; $a$ would have two inverses, which is impossible in a group.
> This is $\mathbb Z_3$ with $a = 1$, $b = 2$: every row and column is a permutation of the elements (a Latin square).

? Approximately how many elements does the symmetric group $S_{10}$ have?
- approximately $100$
~ This is $10^2$; the number of elements is $10!$.
- approximately $3600$
~ The factorial grows much faster.
+ approximately $3.6$ million
- approximately $10^{10}$
~ $10^{10}$ would be the number of all maps $\{1, \dots, 10\} \to \{1, \dots, 10\}$, not of bijections.
> $10! = 3\,628\,800$.

? Why can a group with $15$ elements not have an element of order $4$?
- Because an element of order $4$ exists only in a group with $4$ elements.
~ The group $\mathbb Z_8$ has $8$ elements, and the element $2$ has order $4$; the order of an element only has to divide the order of the group.
+ Because the order of an element divides the order of the group, and $4$ does not divide $15$.
- Because every group of order $15$ has only elements of order $1$ and $15$.
~ The group $\mathbb Z_{15}$ also has elements of orders $3$ and $5$, e.g. $5$ and $3$.
- Because a group of order $15$ is not commutative.
~ A group of order $15$ is in fact always cyclic, and so commutative; this has nothing to do with the claim.
> The order of $a$ is the order of the subgroup $\langle a \rangle$, which by Lagrange divides $15$.

? A permutation in $S_5$ has order $6$ and is odd. What is its decomposition into disjoint cycles?
- one cycle of length $6$
~ In $S_5$ there are only $5$ points; there is no cycle of length $6$.
+ a cycle of length three and a disjoint transposition
- two disjoint transpositions
~ The order is $\operatorname{lcm}(2, 2) = 2$, and it is even.
- a cycle of length three
~ The order is $3$ and the cycle is even.
> $\operatorname{lcm}(3, 2) = 6$, the number of transpositions is $2 + 1 = 3$, so it is odd. This is the only type of order $6$ in $S_5$.

? A protein cage (shell) has the symmetry of a cube, or equivalently of an octahedron; its rotation group has $24$ elements. The shell is made of identical subunits, each in a place with no symmetry. How many subunits are there in the smallest such shell?
- $8$
~ This is the number of vertices of a cube, not the number of elements of the group.
- $48$
~ $48$ is the order of the group that includes reflections; proteins are chiral, so only rotations occur in the shell.
+ $24$
- $12$
~ This is the number of edges of a cube.
> Every rotation moves a subunit to a different place, so there are as many places as elements of the group: $24$ (this is the case for ferritin, which stores iron).

:::simboli
G | group | | | a set with an operation
H | subgroup | | | $H \le G$
K | target group of the homomorphism | |
e | identity (neutral element) | |
e_G, e_K | identity of the group $G$ or $K$ respectively | |
a, b, c, x | elements of a group | | | the inverse of the element $a$ is $a^{-1}$
h, h_1, h_2 | elements of the subgroup $H$ | |
g | generator or any element | |
k | number of cosets, exponent or length of a cycle | |
p | prime number | |
n | natural number: the degree of $S_n$, the modulus in $\mathbb Z_n$ or the size of a matrix | |
S_n | symmetric group | | | $n!$ elements
A_n | alternating group | | | even permutations
\sigma, \tau, \rho | permutations | |
f | homomorphism | |
A, B, S | matrices | | | in Example 3
A_0 | coset representative | | | $\det A_0 = 2$
t | non-zero real number | |
:::
