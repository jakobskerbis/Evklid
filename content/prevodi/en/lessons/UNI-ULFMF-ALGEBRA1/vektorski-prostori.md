---
izvirnik: 5ed839a737a0
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the 19th century the grammar school teacher Hermann Grassmann noticed that displacements, forces and much else obey the same rules of calculation. His contemporaries hardly understood his book; it was only later that Giuseppe Peano collected these rules into a short list, which today we call the axioms of a **vector space**.

You meet the same pattern yourself. If $x$ and $y$ are solutions of a **homogeneous** system $A\mathbf{x} = \mathbf{0}$, then $x + y$ and every multiple $\lambda x$ are solutions too. The sum of two polynomials of degree at most $2$ is again such a polynomial, and the sum of two $2 \times 3$ matrices is again a $2 \times 3$ matrix. On a football pitch the displacements of the ball in two consecutive passes add up to a single displacement, just like arrows in the plane.

A theorem proved once for a vector space holds for all these examples at the same time. Four concepts, **subspace**, **linear independence**, **basis** and **dimension**, tell us “how big” the solution set of a system is.

## Razlaga

Each section below begins with an idea that seems natural but leads to a mistake. When we correct it, we get a precise concept.

### “A vector is an arrow”

An arrow is only one example. What matters is not what a vector looks like, but what we can do with vectors. A vector space over $\mathbb{R}$ is a set $V$ in which we can add vectors ($u + v \in V$) and multiply them by a scalar ($\lambda u \in V$ for $\lambda \in \mathbb{R}$). The two operations must obey the usual rules: addition is associative and commutative, there is a zero vector $\mathbf{0}$, each $u$ has an opposite vector $-u$, the two distributive laws hold, and so do $\lambda(\mu u) = (\lambda\mu) u$ and $1 \cdot u = u$.

Examples that you will meet all the time:

| Space | Elements | Zero vector |
|---|---|---|
| $\mathbb{R}^n$ | columns $(x_1, \ldots, x_n)$ | $(0, \ldots, 0)$ |
| $\mathbb{R}_n[x]$ | polynomials of degree $\le n$ | the polynomial $0$ |
| $\mathbb{R}^{m \times n}$ | $m \times n$ matrices | the zero matrix |

### “Every line is a subspace”

The lines $y = 2x$ and $y = 2x + 1$ are parallel, but only the first is a subspace. Closure under both operations decides. A subset $U \subseteq V$ is a **vector subspace** if it is non-empty and closed under both operations: for all $u, v \in U$ and $\lambda \in \mathbb{R}$ we have $u + v \in U$ and $\lambda u \in U$. Equivalently: $\mathbf{0} \in U$ and $\alpha u + \beta v \in U$ for all $u, v \in U$ and all scalars $\alpha, \beta$.

A quick test: if $\mathbf{0} \notin U$, then $U$ is not a subspace. So the line $y = 2x + 1$ fails: it does not pass through the origin. The line $y = 2x$ passes the test and is a subspace.

The solution set of a homogeneous system $A\mathbf{x} = \mathbf{0}$ is always a subspace of $\mathbb{R}^n$. The solution set of a non-homogeneous system $A\mathbf{x} = \mathbf{b}$ with $\mathbf{b} \neq \mathbf{0}$ is not, since $\mathbf{0}$ is not a solution of it.

:::premisli
Is the union of the two coordinate axes in the plane, $\{(x, y) : xy = 0\}$, a subspace of $\mathbb{R}^2$? Make a prediction before you check.
---
It is not. It contains $\mathbf{0}$ and is closed under multiplication by a scalar, but it is not closed under addition: $(1, 0) + (0, 1) = (1, 1)$, and for this point $xy = 1 \neq 0$. A union of subspaces is in general not a subspace, whereas an intersection always is.
:::

### “More vectors means a bigger space”

What can we reach with the given vectors? The vector $\alpha_1 v_1 + \alpha_2 v_2 + \ldots + \alpha_k v_k$ is a **linear combination** of the vectors $v_1, \ldots, v_k$. The set of all their linear combinations is the **linear span** $\mathcal{L}\{v_1, \ldots, v_k\}$. A span is always a subspace. We say that the vectors $v_1, \ldots, v_k$ **span** $V$ if $\mathcal{L}\{v_1, \ldots, v_k\} = V$.

In $\mathbb{R}^3$ the span of one non-zero vector is a line through the origin. The span of two non-parallel vectors is a plane through the origin. A third vector in the same plane does not enlarge the span: more vectors does not yet mean a bigger space.

### “If no pair is parallel, the vectors are independent”

This is true for two vectors, but no longer for three: three pairwise non-parallel vectors can lie in the same plane. The right criterion is this. The vectors $v_1, \ldots, v_k$ are **linearly independent** if from

$$\alpha_1 v_1 + \ldots + \alpha_k v_k = \mathbf{0}$$

it follows that $\alpha_1 = \ldots = \alpha_k = 0$. If there is a non-trivial combination that gives $\mathbf{0}$, they are **linearly dependent**. In that case at least one of them is a linear combination of the others and is “redundant”: the span does not become smaller without it.

You check independence with a homogeneous system. You write the vectors as the columns of a matrix $A$ and solve $A\boldsymbol{\alpha} = \mathbf{0}$. If the system has only the trivial solution, they are independent. For $n$ vectors in $\mathbb{R}^n$ this is the same as $\det A \neq 0$.

The geometric picture in $\mathbb{R}^3$: two vectors are dependent if and only if they are parallel. Three vectors are dependent if and only if they lie in the same plane through the origin.

### “Every set that spans the space is a basis”

A set that spans the space may contain redundant vectors. A **basis** of the space $V$ is a sequence of vectors $b_1, \ldots, b_n$ that is linearly independent and spans $V$. Then every $v \in V$ can be written **in exactly one way** as

$$v = \alpha_1 b_1 + \ldots + \alpha_n b_n.$$

The numbers $(\alpha_1, \ldots, \alpha_n)$ are the **coordinates** of the vector $v$ with respect to the basis. Spanning guarantees that the expression exists, and independence that there is only one. The **standard basis** of the space $\mathbb{R}^3$ is $e_1 = (1{,}0{,}0)$, $e_2 = (0{,}1{,}0)$, $e_3 = (0{,}0{,}1)$. The standard basis of the space $\mathbb{R}_2[x]$ is $1, x, x^2$.

### “The dimension is the number of components”

Vectors in $\mathbb{R}^4$ have four components each, yet a plane through the origin in $\mathbb{R}^4$ is still two-dimensional. The dimension counts the vectors in a basis, not the components. A space has many bases, but they all have **the same number of elements**. This number is the **dimension** $\dim V$. We have $\dim \mathbb{R}^n = n$, $\dim \mathbb{R}_n[x] = n + 1$ and $\dim \mathbb{R}^{m \times n} = mn$.

The subspaces of $\mathbb{R}^3$, ordered by dimension:

| $\dim U$ | What $U$ is | Example of a basis |
|---|---|---|
| $0$ | only $\{\mathbf{0}\}$ | the empty basis |
| $1$ | a line through $\mathbf{0}$ | one non-zero vector |
| $2$ | a plane through $\mathbf{0}$ | two non-parallel vectors |
| $3$ | the whole of $\mathbb{R}^3$ | e.g. $e_1, e_2, e_3$ |

In a space of dimension $n$ two useful facts hold. More than $n$ vectors are always linearly dependent. Exactly $n$ linearly independent vectors already form a basis.

:::premisli
Can two vectors span the whole of $\mathbb{R}^3$? Can four vectors in $\mathbb{R}^3$ be linearly independent? Make a prediction and justify it using the dimension.
---
Neither is possible. Two vectors span at most a plane, because $\dim \mathcal{L}\{v_1, v_2\} \le 2 < 3$. Four vectors in a space of dimension $3$ are always dependent, because there are more of them than $\dim \mathbb{R}^3$. A homogeneous system with three equations and four unknowns always has a free variable.
:::

## Rešeni primeri

### Example 1 (easier): is it a subspace?

In $\mathbb{R}^3$ we are given the sets $U = \{(x, y, z) : x - 2y + z = 0\}$ and $W = \{(x, y, z) : x - 2y + z = 1\}$. Are they subspaces?

**Podatki:** $U$ is the solution set of the equation $x - 2y + z = 0$, $W$ is the solution set of the equation $x - 2y + z = 1$, both in $\mathbb{R}^3$.
**Iščemo:** whether $U$ is a subspace, whether $W$ is a subspace.

:::formula
$U$ is a subspace if $\mathbf{0} \in U$ and for $u, v \in U$, $\alpha, \beta \in \mathbb{R}$ we have $\alpha u + \beta v \in U$.
:::

**Rešitev:**

1. For $U$: $\mathbf{0} = (0{,}0{,}0)$ satisfies $0 - 0 + 0 = 0$, so $\mathbf{0} \in U$.
2. Let $u = (x_1, y_1, z_1)$ and $v = (x_2, y_2, z_2)$ be in $U$. For $\alpha u + \beta v$ we get $(\alpha x_1 + \beta x_2) - 2(\alpha y_1 + \beta y_2) + (\alpha z_1 + \beta z_2) = \alpha(x_1 - 2y_1 + z_1) + \beta(x_2 - 2y_2 + z_2) = \alpha \cdot 0 + \beta \cdot 0 = 0$, because $u$ and $v$ satisfy the equation for $U$.
3. So $\alpha u + \beta v \in U$ and $U$ is a subspace. Geometrically it is a plane through the origin.
4. For $W$: we substitute $\mathbf{0}$ and get $0 \neq 1$, so $\mathbf{0} \notin W$.
5. Answer: $U$ is a subspace, $W$ is not. $W$ is a plane parallel to $U$ that does not pass through the origin.

### Example 2: are the vectors independent?

A drone filming a basketball match has three basic movement commands (in metres along the court, across the court and upwards): $v_1 = (1, 2, 1)$, $v_2 = (2, 1, 0)$, $v_3 = (1, -1, -1)$. The pilot would like to reach every point above the court with combinations of them. Are these vectors in $\mathbb{R}^3$ linearly independent? If not, find a non-trivial combination that gives $\mathbf{0}$.

**Podatki:** $v_1 = (1, 2, 1)$, $v_2 = (2, 1, 0)$, $v_3 = (1, -1, -1)$
**Iščemo:** whether they are independent; otherwise a relation between them.

:::formula
Three vectors in $\mathbb{R}^3$ are independent $\iff \det\begin{bmatrix} v_1 & v_2 & v_3 \end{bmatrix} \neq 0$.
:::

**Rešitev:**

1. We write the vectors as rows (the determinant does not change under transposition):
$$\det\begin{bmatrix} 1 & 2 & 1 \\ 2 & 1 & 0 \\ 1 & -1 & -1 \end{bmatrix}$$
2. Expansion along the first row: $1 \cdot (-1 - 0) - 2 \cdot (-2 - 0) + 1 \cdot (-2 - 1)$.
3. This is $-1 + 4 - 3 = 0$, so the vectors are linearly dependent.
4. We look for a relation. We notice that $v_2 - v_1 = (2 - 1,\ 1 - 2,\ 0 - 1) = (1, -1, -1) = v_3$.
5. Answer: the vectors are dependent, $v_1 - v_2 + v_3 = \mathbf{0}$. No pair is parallel, but all three lie in the same plane, so $\dim \mathcal{L}\{v_1, v_2, v_3\} = 2$. With these commands the drone stays in one plane and does not reach every point above the court.

### Example 3 (harder): basis and dimension of a solution set

Find a basis and the dimension of the subspace $U = \{(x, y, z, w) \in \mathbb{R}^4 : x + y - z = 0,\ y - 2z + w = 0\}$.

**Podatki:** $U \subseteq \mathbb{R}^4$, the equations $x + y - z = 0$ and $y - 2z + w = 0$
**Iščemo:** a basis of $U$ and $\dim U$

:::formula
We solve the homogeneous system and write the general solution as a linear combination with the free variables as coefficients; the vectors next to them form a basis.
:::

**Rešitev:**

1. The system is already in echelon form. The leading unknowns are $x$ and $y$, the free ones are $z$ and $w$.
2. From the second equation: $y = 2z - w$.
3. From the first: $x = z - y = z - (2z - w) = -z + w$.
4. General solution: $(x, y, z, w) = z\,(-1, 2, 1, 0) + w\,(1, -1, 0, 1)$.
5. The vectors $b_1 = (-1, 2, 1, 0)$ and $b_2 = (1, -1, 0, 1)$ span $U$. They are independent: from $\alpha b_1 + \beta b_2 = \mathbf{0}$ the third component gives $\alpha = 0$, and the fourth gives $\beta = 0$.
6. Check for $b_1$: $-1 + 2 - 1 = 0$ and $2 - 2 + 0 = 0$. For $b_2$: $1 - 1 - 0 = 0$ and $-1 - 0 + 1 = 0$.
7. Answer: a basis is $\{(-1, 2, 1, 0),\ (1, -1, 0, 1)\}$, $\dim U = 2$. The vectors do have $4$ components, but $U$ is a “plane” in $\mathbb{R}^4$.

### Example 4: your turn

Do the polynomials $p_1 = 1 + x$, $p_2 = x + x^2$, $p_3 = 1 + x^2$ form a basis of the space $\mathbb{R}_2[x]$? If so, find the coordinates of the polynomial $q = 2 + 3x + x^2$ in this basis.

**Podatki:** $p_1 = 1 + x$, $p_2 = x + x^2$, $p_3 = 1 + x^2$, $q = 2 + 3x + x^2$, $\dim \mathbb{R}_2[x] = 3$
**Iščemo:** whether $\{p_1, p_2, p_3\}$ is a basis; the coordinates $(a, b, c)$ of the polynomial $q$

:::formula
We write the polynomial $c_0 + c_1 x + c_2 x^2$ with the coordinates $(c_0, c_1, c_2)$ in the standard basis. Three independent vectors in a space of dimension $3$ form a basis.
:::

**Rešitev:**

1. Coordinates in the standard basis: $p_1 \to (1, 1, 0)$, $p_2 \to (0, 1, 1)$, $p_3 \to (1, 0, 1)$.
2. $\det\begin{bmatrix} 1 & 1 & 0 \\ 0 & 1 & 1 \\ 1 & 0 & 1 \end{bmatrix} = 1 \cdot (1 - 0) - 1 \cdot (0 - 1) + 0 = 2 \neq 0$, so they are independent.
3. Since there are three of them and $\dim \mathbb{R}_2[x] = 3$, they form a basis.
4. From $a\,p_1 + b\,p_2 + c\,p_3 = q$ we compare the coefficients of $1$, $x$ and $x^2$: $a + c = 2$, $a + b = 3$, $b + c = 1$.
5. Solve the system yourself, then check:

:::premisli
What are $a$, $b$ and $c$?
---
We add all three equations: $2(a + b + c) = 6$, so $a + b + c = 3$. From this we subtract each equation: $b = 1$, $c = 0$, $a = 2$. The coordinates are $(2, 1, 0)$, and indeed $q = 2p_1 + p_2$.
:::

## Pogoste napake

- **Every plane is a subspace.** A student sees “plane” and concludes that it is a subspace. The mistake: the plane $x - 2y + z = 1$ does not contain $\mathbf{0}$. Correction: first check whether $\mathbf{0}$ is in the set; the subspaces of $\mathbb{R}^n$ are only lines, planes and so on **through the origin**.
- **Pairwise non-parallel means independent.** For three or more vectors this is not enough: in Example 2 no pair is parallel, yet all three are dependent, because they lie in the same plane. Correction: solve the homogeneous system or calculate the determinant for all the vectors at once.
- **The dimension is the number of components.** “The vectors have $4$ components, so $\dim U = 4$.” The mistake: the number of components is the dimension of the surrounding space. Correction: $\dim U$ is the number of vectors in a basis of $U$; for a solution set it is the number of free variables.
- **A union of subspaces is a subspace.** The union of two lines through the origin is not closed under addition. Correction: an intersection of subspaces is a subspace, a union only if one is contained in the other.
- **A set that spans the space is already a basis.** The vectors $v_1, v_2, v_3$ in Example 2 span a plane but are not a basis, because one is redundant. Correction: a basis must span the space **and** be independent.

## Povzetek

- A vector space is a set in which we can add and multiply by a scalar according to the usual rules ($\mathbb{R}^n$, $\mathbb{R}_n[x]$, matrices).
- A subspace contains $\mathbf{0}$ and is closed under linear combinations. The solution set of $A\mathbf{x} = \mathbf{0}$ is a subspace.
- Vectors are linearly independent if only the trivial combination gives $\mathbf{0}$; we check this with a homogeneous system or a determinant.
- A basis is an independent set that spans the space; the coordinates with respect to a basis are unique.
- The dimension is the number of vectors in a basis: $\dim \mathbb{R}^n = n$, $\dim \mathbb{R}_n[x] = n + 1$. For a solution set it equals the number of free variables.

## Za izpit

You must be able to give:
- the definition of a vector subspace and the equivalent test ($\mathbf{0} \in U$ and $\alpha u + \beta v \in U$);
- the definitions of the linear span and of linear independence, and how to check independence with a homogeneous system, the rank or a determinant;
- the definition of a basis and the proof that the coordinates with respect to a basis are unique;
- the definition of dimension, the exchange lemma, and why it follows from it that all bases have the same number of elements;
- the fact that in a space of dimension $n$ more than $n$ vectors are always dependent, while $n$ independent ones already form a basis;
- why the solution set of $A\mathbf{x} = \mathbf{0}$ is a subspace, and that its dimension is the number of free variables.

### Task 1

In $\mathbb{R}^4$ we are given the vectors $v_1 = (1, 1, 0, 2)$, $v_2 = (2, 1, 1, 3)$, $v_3 = (1, -1, 2, 0)$ and $v_4 = (1, 2, -1, a)$, where $a \in \mathbb{R}$. Let $U = \mathcal{L}\{v_1, v_2, v_3, v_4\}$ and $W = \{(x, y, z, w) \in \mathbb{R}^4 : x + z - w = 0\}$. (a) Determine $\dim U$ as it depends on $a$ and write down a basis of $U$. (b) For $a = 3$ express $v_3$ and $v_4$ in terms of $v_1$ and $v_2$. (c) For $a = 3$ find a basis and the dimension of the intersection $U \cap W$.

**Rešitev:**

1. We write the vectors as rows and eliminate. $V_2 - 2V_1 = (0, -1, 1, -1)$, $V_3 - V_1 = (0, -2, 2, -2)$, $V_4 - V_1 = (0, 1, -1, a - 2)$.
2. The third row is twice the second, so $V_3 - 2V_2$ makes it zero. To the fourth we add the second: $(0, 0, 0, a - 3)$.
3. If $a \neq 3$, three non-zero rows remain: $\dim U = 3$, and a basis is e.g. $(1, 1, 0, 2)$, $(0, -1, 1, -1)$, $(0, 0, 0, 1)$. If $a = 3$, two remain: $\dim U = 2$, and a basis is $b_1 = (1, 1, 0, 2)$, $b_2 = (0, -1, 1, -1)$. In neither case is $U = \mathbb{R}^4$, and the four vectors are dependent for every $a$.
4. For (b) we read from the elimination. We have $b_1 = v_1$ and $b_2 = v_2 - 2v_1$. From $v_3 - v_1 = 2b_2$ it follows that $v_3 = v_1 + 2(v_2 - 2v_1) = -3v_1 + 2v_2$. For $a = 3$ we have $v_4 - v_1 = -b_2$, so $v_4 = v_1 - (v_2 - 2v_1) = 3v_1 - v_2$.
5. Check: $-3v_1 + 2v_2 = (-3 + 4,\ -3 + 2,\ 0 + 2,\ -6 + 6) = (1, -1, 2, 0)$ and $3v_1 - v_2 = (3 - 2,\ 3 - 1,\ 0 - 1,\ 6 - 3) = (1, 2, -1, 3)$.
6. For (c) a general vector of $U$ is $s\,b_1 + t\,b_2 = (s,\ s - t,\ t,\ 2s - t)$. It lies in $W$ if and only if $x + z - w = s + t - (2s - t) = -s + 2t = 0$, that is, $s = 2t$.
7. We substitute $s = 2t$: $(2t,\ t,\ t,\ 3t) = t\,(2, 1, 1, 3)$. Check in the equation for $W$: $2 + 1 - 3 = 0$.
8. Answer: $\dim U = 2$ for $a = 3$ and $\dim U = 3$ otherwise. For $a = 3$ we have $v_3 = -3v_1 + 2v_2$, $v_4 = 3v_1 - v_2$, and the intersection $U \cap W$ is a line with basis $\{(2, 1, 1, 3)\} = \{v_2\}$ and dimension $1$.

### Task 2

State precisely the definitions of linear independence and of a basis. Then prove: (a) if $v_1, \ldots, v_k$ are linearly independent and $w \notin \mathcal{L}\{v_1, \ldots, v_k\}$, then $v_1, \ldots, v_k, w$ are also linearly independent; (b) if $b_1, \ldots, b_n$ is a basis of the space $V$, every $v \in V$ has exactly one expression $v = \alpha_1 b_1 + \ldots + \alpha_n b_n$.

**Rešitev:**

1. Definitions. The vectors $v_1, \ldots, v_k$ are linearly independent if from $\alpha_1 v_1 + \ldots + \alpha_k v_k = \mathbf{0}$ it follows that $\alpha_1 = \ldots = \alpha_k = 0$. A basis of the space $V$ is a sequence of vectors that is linearly independent and spans $V$.
2. Proof of (a). Let $\alpha_1 v_1 + \ldots + \alpha_k v_k + \beta w = \mathbf{0}$. We have to show that all the coefficients are equal to $0$.
3. If $\beta \neq 0$ were true, we could divide: $w = -\frac{\alpha_1}{\beta} v_1 - \ldots - \frac{\alpha_k}{\beta} v_k$. Then we would have $w \in \mathcal{L}\{v_1, \ldots, v_k\}$, which contradicts the assumption. So $\beta = 0$.
4. What remains is $\alpha_1 v_1 + \ldots + \alpha_k v_k = \mathbf{0}$. Since $v_1, \ldots, v_k$ are independent, $\alpha_1 = \ldots = \alpha_k = 0$. So all the coefficients are $0$ and the vectors $v_1, \ldots, v_k, w$ are independent.
5. Proof of (b), existence: a basis spans $V$, so every $v \in V$ is a linear combination of the vectors $b_1, \ldots, b_n$.
6. Proof of (b), uniqueness: let $v = \sum \alpha_i b_i = \sum \beta_i b_i$. We subtract: $\sum (\alpha_i - \beta_i) b_i = \mathbf{0}$. By independence $\alpha_i - \beta_i = 0$, so $\alpha_i = \beta_i$ for all $i$.
7. Conclusion: claim (a) is the step by which we extend an independent set to a basis; in (b) spanning gives the existence of the expression, and independence gives its uniqueness.

### Task 3

Let $U = \{p \in \mathbb{R}_3[x] : p(1) = 0 \text{ and } p(-1) = 0\}$ and $M = \{p \in \mathbb{R}_3[x] : p(1) = 1\}$. (a) Justify whether $U$ and $M$ are subspaces of $\mathbb{R}_3[x]$. (b) Find a basis and the dimension of $U$. (c) Show that the polynomial $q = 2x^3 + 3x^2 - 2x - 3$ lies in $U$ and determine its coordinates in the basis you found.

**Rešitev:**

1. $M$ is not a subspace: the zero polynomial has the value $0 \neq 1$ at the point $1$, so $\mathbf{0} \notin M$.
2. $U$ is a subspace. The zero polynomial is in $U$. For $p, r \in U$ and $\alpha, \beta \in \mathbb{R}$ we have $(\alpha p + \beta r)(1) = \alpha p(1) + \beta r(1) = 0$, and the same at the point $-1$, so $\alpha p + \beta r \in U$.
3. Let $p = c_0 + c_1 x + c_2 x^2 + c_3 x^3$. The conditions are $c_0 + c_1 + c_2 + c_3 = 0$ and $c_0 - c_1 + c_2 - c_3 = 0$.
4. The sum of the equations gives $2(c_0 + c_2) = 0$, the difference $2(c_1 + c_3) = 0$. So $c_0 = -c_2$ and $c_1 = -c_3$; the free ones are $c_2$ and $c_3$.
5. General element: $p = c_2 (x^2 - 1) + c_3 (x^3 - x)$. The polynomials $p_1 = x^2 - 1$ and $p_2 = x^3 - x$ span $U$. They are independent because they have different degrees: in $\alpha p_1 + \beta p_2 = 0$ the coefficient of $x^3$ gives $\beta = 0$, and that of $x^2$ gives $\alpha = 0$.
6. So $\{x^2 - 1,\ x^3 - x\}$ is a basis and $\dim U = 2$, which is the number of free variables: $4 - 2 = 2$.
7. For (c): $q(1) = 2 + 3 - 2 - 3 = 0$ and $q(-1) = -2 + 3 + 2 - 3 = 0$, so $q \in U$.
8. From $q = \alpha (x^2 - 1) + \beta (x^3 - x)$ we compare the coefficients of $x^2$ and $x^3$: $\alpha = 3$, $\beta = 2$. Check for $x$ and $1$: $-\beta = -2$ and $-\alpha = -3$, which agrees.
9. Answer: $M$ is not a subspace, $U$ is a subspace with basis $\{x^2 - 1,\ x^3 - x\}$ and $\dim U = 2$; the coordinates of the polynomial $q$ are $(3, 2)$, since $q = 3(x^2 - 1) + 2(x^3 - x)$.

## Drugače: Na sliki

Imagine $\mathbb{R}^3$ as a room with the origin in a corner.

- One non-zero vector is a rod from the corner. All its stretchings and reversals into the opposite direction give a **line** through the corner: a subspace of dimension $1$.
- You add a second rod that does not lie on the same line. All the combinations cover a **plane** through the corner, e.g. the floor of the room: dimension $2$.
- A third rod that sticks up from the floor brings in the whole space: dimension $3$.
- If the third rod lies on the floor, it brings nothing new. This is linear dependence: the span remains a plane.

Each new independent direction increases the dimension by $1$. A basis is the smallest set of rods with which you can reach every point of the room.

## Drugače: Korak za korakom s številkami

Procedure for the vectors $v_1, \ldots, v_k \in \mathbb{R}^n$:

1. Write the vectors as the **rows** of a matrix.
2. Use Gaussian elimination to bring it into echelon form. Row operations do not change the span of the rows.
3. Count the non-zero rows. This number is the **rank** and is equal to $\dim \mathcal{L}\{v_1, \ldots, v_k\}$.
4. If the rank is equal to $k$, the vectors are independent. If it is smaller, they are dependent.
5. The non-zero rows of the echelon form are a basis of the span.

For Example 2: from the rows $(1{,}2{,}1)$, $(2{,}1{,}0)$, $(1,-1,-1)$, using $V_2 - 2V_1$ and $V_3 - V_1$, we get $(0,-3,-2)$ and $(0,-3,-2)$. After subtraction the third row is zero. The rank is $2$, the vectors are dependent, and the span is a plane with basis $(1{,}2{,}1)$, $(0,-3,-2)$.

## Drugače: Bolj natančno

**Exchange lemma (Steinitz).** If $u_1, \ldots, u_m$ span $V$ and $w_1, \ldots, w_k \in V$ are linearly independent, then $k \le m$.

*Sketch of the proof.* Since the $u_i$ span $V$, we have $w_1 = \sum \alpha_i u_i$ and at least one $\alpha_i \neq 0$, otherwise $w_1 = \mathbf{0}$. We express this $u_i$ in terms of $w_1$ and the other $u_j$ and replace it by $w_1$; the new set still spans $V$. We repeat the procedure with $w_2, w_3, \ldots$. The independence of the $w$'s guarantees that each time we replace one of the remaining $u$'s, not a $w$ that has already been inserted. If $k > m$ were true, then after $m$ steps $w_1, \ldots, w_m$ would span $V$, so $w_{m+1}$ would be a combination of them, which contradicts independence.

**Corollary.** If $\{b_1, \ldots, b_n\}$ and $\{c_1, \ldots, c_m\}$ are bases, we use the lemma in both directions: $m \le n$ and $n \le m$. So the dimension is well defined.

**Uniqueness of coordinates.** From $\sum \alpha_i b_i = \sum \beta_i b_i$ it follows that $\sum (\alpha_i - \beta_i) b_i = \mathbf{0}$, and by independence $\alpha_i = \beta_i$ for all $i$.

**Extension to a basis.** Every independent set in a finite-dimensional space can be extended to a basis. From every finite set that spans $V$ we can select a basis. For a subspace $U \subseteq V$ we therefore have $\dim U \le \dim V$, with equality if and only if $U = V$.

There are also infinite-dimensional spaces, e.g. the space of all polynomials $\mathbb{R}[x]$: the polynomials $1, x, x^2, \ldots$ are independent for any number of terms.

## Preveri se

? What is a basis of a vector space $V$?
- Any set of vectors that spans $V$.
~ A set that spans the space may contain redundant vectors. A basis must also be linearly independent.
+ A linearly independent set of vectors that spans $V$.
- Any linearly independent set of vectors in $V$.
~ An independent set may be too small, e.g. one vector in $\mathbb{R}^3$. A basis must also span $V$.
> Spanning guarantees that every vector can be expressed, and independence that the expression is unique.

? Is $U = \{(x, y) \in \mathbb{R}^2 : y = 2x + 1\}$ a subspace of $\mathbb{R}^2$?
- Yes, because it is a line.
~ The only lines that are subspaces of $\mathbb{R}^2$ are those **through the origin**. This line passes through $(0, 1)$.
+ No, because it does not contain the zero vector.
- Yes, because it is the solution set of a linear equation.
~ A subspace is the solution set of a **homogeneous** equation. Here, after rearranging, the right-hand side is $1 \neq 0$.
> For $(0, 0)$ we get $0 = 2 \cdot 0 + 1 = 1$, which is not true. Without $\mathbf{0}$ a set cannot be a subspace.

? The vectors $u, v, w \in \mathbb{R}^3$ are pairwise non-parallel. What can we claim for certain?
- They are linearly independent.
~ Three pairwise non-parallel vectors can lie in the same plane, as in Example 2.
- They are linearly dependent.
~ They can also be independent, e.g. $e_1, e_2, e_3$. From the pairs being non-parallel we cannot conclude dependence.
+ Their span has dimension at least $2$.
> Two non-parallel vectors already span a plane, so $\dim \mathcal{L}\{u, v, w\} \ge 2$. Only the determinant tells us whether it is $3$.

? What is the dimension of the subspace $U = \{(x, y, z) \in \mathbb{R}^3 : x + y + z = 0\}$?
- $3$
~ $3$ is the number of components, that is, $\dim \mathbb{R}^3$. $U$ is a proper subspace, so it has a smaller dimension.
- $1$
~ $1$ is the number of equations. The dimension is the number of free variables: $3 - 1$.
+ $2$
> From $x = -y - z$, $y$ and $z$ are free. A basis is $(-1, 1, 0)$, $(-1, 0, 1)$, so $\dim U = 2$.

? For which $a$ are the vectors $(1, 1, 0)$, $(0, 1, a)$, $(1, 0, 1)$ linearly dependent?
- For no $a$, because no pair is parallel.
~ Non-parallel pairs do not guarantee the independence of three vectors. Calculate the determinant.
- $a = 0$
~ For $a = 0$ the determinant is $1 \neq 0$. A zero in a vector does not yet mean dependence.
+ $a = -1$
- $a = 1$
~ For $a = 1$ the determinant is $2$. You probably got the sign of the second term wrong in the expansion.
> $\det = 1 \cdot (1 - 0) - 1 \cdot (0 - a) + 0 = 1 + a$, which is $0$ for $a = -1$. Then $(1{,}1{,}0) - (0{,}1,-1) = (1{,}0{,}1)$.

:::simboli
\alpha, \beta | scalars (coefficients of a linear combination) | | | α₁, …, αₙ are the coordinates of a vector in a basis
v | vector of the space V | v = \alpha_1 b_1 + \ldots + \alpha_n b_n
v_1, v_2, v_3, v_k | vectors of a linear combination
b_1, b_n | vectors of a basis of the space V
U | vector subspace of the space V
u | vector of the subspace U
c_0, c_1, c_2 | coefficients of a polynomial (coordinates in the standard basis)
x | variable of a polynomial | | | x, y are also solutions of a homogeneous system
:::
