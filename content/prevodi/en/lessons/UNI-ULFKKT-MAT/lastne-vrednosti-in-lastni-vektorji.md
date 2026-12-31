---
izvirnik: ce5f20461072
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A matrix $A$ of size $n \times n$ represents a linear map: it maps the vector $\vec{x}$ to $A\vec{x}$. Usually both the length and the direction of the vector change. But there are special directions in which the matrix only stretches or shrinks a vector (perhaps reverses it) and does not rotate it. Such vectors are called **eigenvectors**, and the stretch factor is called an **eigenvalue**.

Once we know the eigenvectors and eigenvalues, a complicated problem becomes simple: in a basis of eigenvectors the matrix is **diagonal**, and calculating with a diagonal matrix is almost as easy as with numbers. That is why eigenvalues appear everywhere:

- in **chemistry**: the energies of molecular orbitals (Hückel method) and the vibrational frequencies of molecules are eigenvalues of matrices,
- in **biology**: the long-term growth factor of a population is the largest eigenvalue of the Leslie matrix, and the equilibrium of a Markov chain is an eigenvector for the eigenvalue $1$,
- in **engineering**: natural frequencies of vibration of buildings and machines, principal stresses in a beam,
- in **statistics**: principal component analysis from the eigenvectors of the covariance matrix,
- in **systems of differential equations** $\dot{\vec{x}} = A\vec{x}$, which describe chemical kinetics and pharmacokinetics.

Prior knowledge: matrices, matrix multiplication, determinants and solving homogeneous systems of linear equations.

## Razlaga

**1. Definition.** Let $A$ be a square matrix of order $n$. A number $\lambda$ is an **eigenvalue** of the matrix $A$ if there exists a **non-zero** vector $\vec{v}$ for which

$$A\vec{v} = \lambda\vec{v}.$$

The vector $\vec{v}$ is an **eigenvector** for the eigenvalue $\lambda$. By convention, the zero vector is not an eigenvector (for it the equality holds for every $\lambda$). If $\vec{v}$ is an eigenvector, so is every non-zero multiple $c\vec{v}$ of it; an eigenvector is therefore determined only up to a factor, and what matters is the **direction**.

**2. The characteristic polynomial.**

**Theorem.** Let $A$ be a square matrix of order $n$. A number $\lambda$ is an eigenvalue of the matrix $A$ if and only if $\det(A - \lambda I) = 0$.

*Proof.* We rewrite the equality $A\vec{v} = \lambda\vec{v}$ as a homogeneous system

$$(A - \lambda I)\vec{v} = \vec{0},$$

where $I$ is the identity matrix. A homogeneous system has a non-zero solution if and only if the matrix of the system is singular, that is, when its determinant is zero. So $\lambda$ is an eigenvalue if and only if

$$p_A(\lambda) = \det(A - \lambda I) = 0. \qquad \square$$

The function $p_A(\lambda)$ is a polynomial of degree $n$ in $\lambda$; it is called the **characteristic polynomial**, and the equation $p_A(\lambda) = 0$ the **characteristic equation**. (Some textbooks write $\det(\lambda I - A)$; it differs only by the factor $(-1)^n$, and the zeros are the same.) A matrix of order $n$ therefore has at most $n$ different eigenvalues; over the complex numbers it has, counted with multiplicities, exactly $n$ eigenvalues.

**3. $2 \times 2$ matrices.** For $A = \begin{pmatrix} a & b \\ c & d \end{pmatrix}$ we have

$$p_A(\lambda) = \begin{vmatrix} a - \lambda & b \\ c & d - \lambda \end{vmatrix} = \lambda^2 - (a + d)\lambda + (ad - bc) = \lambda^2 - \operatorname{tr}(A)\,\lambda + \det A,$$

where $\operatorname{tr}(A) = a + d$ is the **trace** of the matrix (the sum of the diagonal elements). If $\lambda_1, \lambda_2$ are the zeros (possibly equal or complex), then $p_A(\lambda) = (\lambda - \lambda_1)(\lambda - \lambda_2) = \lambda^2 - (\lambda_1 + \lambda_2)\lambda + \lambda_1\lambda_2$; comparing coefficients (Vieta's formulas) gives $\lambda_1 + \lambda_2 = \operatorname{tr}(A)$ and $\lambda_1\lambda_2 = \det A$. In general, for matrices of order $n$, the sum of the eigenvalues (counted with algebraic multiplicities) is equal to the trace, and their product to the determinant. This is a good check of a calculation.

:::premisli
What are the eigenvalues of the matrix $\begin{pmatrix} 1 & 2 \\ 2 & 4 \end{pmatrix}$, without solving the characteristic equation?
---
The determinant is $4 - 4 = 0$, so one eigenvalue is $0$. The trace is $5$, so the other is $5 - 0 = 5$.
:::

**4. Method.**

1. Calculate the characteristic polynomial $\det(A - \lambda I)$.
2. Find its zeros $\lambda_1, \lambda_2, \dots$
3. For each $\lambda_k$ solve the homogeneous system $(A - \lambda_kI)\vec{v} = \vec{0}$, for example with Gaussian elimination. Since the matrix is singular, the system has infinitely many solutions; write them with parameters.
4. Check: $A\vec{v} = \lambda\vec{v}$.

All the solutions of the system in step 3 (together with the zero vector) form the **eigenspace** $E_\lambda = \ker(A - \lambda I)$, the kernel of the matrix $A - \lambda I$.

**5. Multiplicities.** Let $\lambda$ be an eigenvalue of the matrix $A$. The **algebraic multiplicity** of an eigenvalue is its multiplicity as a zero of the characteristic polynomial. The **geometric multiplicity** is the dimension of the eigenspace, that is, the largest number of linearly independent eigenvectors for it. We always have

$$1 \le \text{geometric multiplicity} \le \text{algebraic multiplicity}.$$

**6. Special cases.** For a **triangular** (and a diagonal) matrix the eigenvalues are simply the diagonal elements, because the determinant of a triangular matrix is the product of the diagonal. A matrix is **invertible** if and only if $0$ is not an eigenvalue of it, because $\det A = p_A(0)$. If $A\vec{v} = \lambda\vec{v}$, then $A^k\vec{v} = \lambda^k\vec{v}$ for every natural number $k$: indeed $A^2\vec{v} = A(\lambda\vec{v}) = \lambda A\vec{v} = \lambda^2\vec{v}$, and we continue by induction. For an invertible matrix we multiply the equality $A\vec{v} = \lambda\vec{v}$ by $A^{-1}$ and get $\vec{v} = \lambda A^{-1}\vec{v}$, so $A^{-1}\vec{v} = \lambda^{-1}\vec{v}$ (here $\lambda \neq 0$). A real matrix can have complex eigenvalues: the matrix of a rotation of the plane through an angle $\varphi$ (which is not a multiple of $\pi$) has no real eigenvector, and its eigenvalues are $\cos\varphi \pm i\sin\varphi$.

**7. Diagonalisation.** A matrix $A$ of order $n$ is **diagonalisable** if there exist an invertible matrix $P$ and a diagonal matrix $D$ such that

$$A = PDP^{-1} \quad\text{or, equivalently,}\quad P^{-1}AP = D.$$

**Theorem.** A matrix $A$ of order $n$ is diagonalisable if and only if it has $n$ linearly independent eigenvectors. The columns of the matrix $P$ are then the eigenvectors $\vec{v}_1, \dots, \vec{v}_n$, and on the diagonal of the matrix $D$ are the corresponding eigenvalues **in the same order**:

$$P = \begin{pmatrix} \vec{v}_1 & \vec{v}_2 & \cdots & \vec{v}_n \end{pmatrix}, \qquad D = \begin{pmatrix} \lambda_1 & & \\ & \ddots & \\ & & \lambda_n \end{pmatrix}.$$

*Proof.* The equality $A = PDP^{-1}$ is equivalent to $AP = PD$. Its $j$-th column on the left is $A\vec{v}_j$ and on the right $\lambda_j\vec{v}_j$, so $AP = PD$ means exactly $A\vec{v}_j = \lambda_j\vec{v}_j$ for all $j$. The matrix $P$ is invertible if and only if its columns are linearly independent. $\square$

Sufficient conditions for diagonalisability:

- the matrix has $n$ **different** eigenvalues (eigenvectors for different eigenvalues are linearly independent),
- the matrix is real and **symmetric** ($A^T = A$): then all its eigenvalues are real, and eigenvectors for different eigenvalues are perpendicular; there exist an orthogonal matrix $Q$ ($Q^TQ = I$) and a diagonal $D$ such that $A = QDQ^T$ (**spectral theorem**).

**Theorem.** Let $\vec{v}_1, \dots, \vec{v}_k$ be eigenvectors of the matrix $A$ for pairwise different eigenvalues $\lambda_1, \dots, \lambda_k$. Then they are linearly independent.

*Proof* by induction on $k$. For $k = 1$ the statement is obvious, because $\vec{v}_1 \ne \vec{0}$. Let it hold for $k - 1$ vectors and let $c_1\vec{v}_1 + \dots + c_k\vec{v}_k = \vec{0}$. We multiply the equality by $A$ and separately by $\lambda_k$ and subtract: $c_1(\lambda_1 - \lambda_k)\vec{v}_1 + \dots + c_{k-1}(\lambda_{k-1} - \lambda_k)\vec{v}_{k-1} = \vec{0}$. By the induction hypothesis all the coefficients are zero, and since $\lambda_i \ne \lambda_k$, we have $c_1 = \dots = c_{k-1} = 0$. What remains is $c_k\vec{v}_k = \vec{0}$, so $c_k = 0$. $\square$

**Perpendicularity for a symmetric matrix.** Let $A^T = A$, $A\vec{u} = \lambda\vec{u}$, $A\vec{w} = \mu\vec{w}$ and $\lambda \ne \mu$. Since $(A\vec{u}) \cdot \vec{w} = (A\vec{u})^T\vec{w} = \vec{u}^TA^T\vec{w} = \vec{u} \cdot (A\vec{w})$, we have $\lambda\,\vec{u} \cdot \vec{w} = \mu\,\vec{u} \cdot \vec{w}$, so $(\lambda - \mu)\,\vec{u} \cdot \vec{w} = 0$ and $\vec{u} \cdot \vec{w} = 0$. $\square$

When the geometric multiplicity of some eigenvalue is smaller than the algebraic one, the matrix is **not** diagonalisable. Example: $\begin{pmatrix} 2 & 1 \\ 0 & 2 \end{pmatrix}$ has the double eigenvalue $2$, but the eigenspace is only the line with the direction vector $(1, 0)$.

:::premisli
$\begin{pmatrix} 2 & 0 \\ 0 & 2 \end{pmatrix}$ also has the double eigenvalue $2$. Is it diagonalisable?
---
Yes, since it is already diagonal. Here $A - 2I$ is the zero matrix, so every non-zero vector is an eigenvector and $\dim E_2 = 2$: the geometric multiplicity is equal to the algebraic one. What decides is the dimension of $E_\lambda$, not the multiplicity of the zero.
:::

**8. Why diagonalisation is useful.** Powers: $A^k = PD^kP^{-1}$, where $D^k$ is diagonal with elements $\lambda_i^k$. Similarly for a system of differential equations $\dot{\vec{x}} = A\vec{x}$: in the new variables $\vec{y} = P^{-1}\vec{x}$ the system splits into independent equations $\dot{y}_i = \lambda_iy_i$ with the solutions $y_i = y_i(0)e^{\lambda_it}$. The eigenvalues therefore tell us how fast the individual “components” grow or die away.

## Rešeni primeri

### Example 1 (easier)

Find the eigenvalues and eigenvectors of the matrix $A = \begin{pmatrix} 4 & 1 \\ 2 & 3 \end{pmatrix}$.

**Podatki:** $A = \begin{pmatrix} 4 & 1 \\ 2 & 3 \end{pmatrix}$, a matrix of order $2$
**Iščemo:** the eigenvalues $\lambda_1$, $\lambda_2$ and the corresponding eigenvectors

:::formula
$\det(A - \lambda I) = \lambda^2 - \operatorname{tr}(A)\,\lambda + \det A = 0$, then $(A - \lambda I)\vec{v} = \vec{0}$
:::

**Rešitev:**

1. $\operatorname{tr}(A) = 4 + 3 = 7$, $\det A = 4 \cdot 3 - 1 \cdot 2 = 10$, so $p_A(\lambda) = \lambda^2 - 7\lambda + 10 = (\lambda - 5)(\lambda - 2)$.
2. Eigenvalues: $\lambda_1 = 5$, $\lambda_2 = 2$. Check: $5 + 2 = 7 = \operatorname{tr}(A)$, $5 \cdot 2 = 10 = \det A$ ✓.
3. For $\lambda_1 = 5$: $A - 5I = \begin{pmatrix} -1 & 1 \\ 2 & -2 \end{pmatrix}$. The equation $-v_1 + v_2 = 0$ gives $v_2 = v_1$, so $\vec{v}_1 = (1, 1)$.
4. For $\lambda_2 = 2$: $A - 2I = \begin{pmatrix} 2 & 1 \\ 2 & 1 \end{pmatrix}$. The equation $2v_1 + v_2 = 0$ gives $v_2 = -2v_1$, so $\vec{v}_2 = (1, -2)$.
5. Check: $A(1, 1)^T = (5, 5)^T = 5\,(1, 1)^T$ and $A(1, -2)^T = (2, -4)^T = 2\,(1, -2)^T$ ✓.
6. Answer: the eigenvalues are $5$ and $2$; the eigenvectors for $5$ are the non-zero multiples of the vector $(1, 1)$, and for $2$ the non-zero multiples of the vector $(1, -2)$.

### Example 2

A molecule can exist in two forms, $\mathrm{A}$ and $\mathrm{B}$. In every time step $10\,\%$ of the molecules of form $\mathrm{A}$ change to $\mathrm{B}$, and $20\,\%$ of the molecules of form $\mathrm{B}$ to $\mathrm{A}$. The fractions $\vec{x}_k = (a_k, b_k)$ after $k$ steps are described by $\vec{x}_{k+1} = M\vec{x}_k$. Diagonalise the matrix $M$, calculate the fractions after $10$ steps if everything is in the form $\mathrm{A}$ at the start, and find the equilibrium state.

**Podatki:** transition $\mathrm{A} \to \mathrm{B}$: $10\,\%$ per step, transition $\mathrm{B} \to \mathrm{A}$: $20\,\%$ per step, $M = \begin{pmatrix} 0.9 & 0.2 \\ 0.1 & 0.8 \end{pmatrix}$, $\vec{x}_0 = (1, 0)$, $k = 10$
**Iščemo:** $P$ and $D$ such that $M = PDP^{-1}$, the vector $\vec{x}_{10}$ and the equilibrium state $\vec{x}_\infty$

:::formula
$M = PDP^{-1}$, $\vec{x}_k = M^k\vec{x}_0 = PD^kP^{-1}\vec{x}_0 = c_1\lambda_1^k\vec{v}_1 + c_2\lambda_2^k\vec{v}_2$
:::

**Rešitev:**

1. $\operatorname{tr}(M) = 1.7$, $\det M = 0.72 - 0.02 = 0.70$, so $p_M(\lambda) = \lambda^2 - 1.7\lambda + 0.7 = (\lambda - 1)(\lambda - 0.7)$.
2. For $\lambda_1 = 1$: $M - I = \begin{pmatrix} -0.1 & 0.2 \\ 0.1 & -0.2 \end{pmatrix}$, which gives $v_1 = 2v_2$ and $\vec{v}_1 = (2, 1)$. For $\lambda_2 = 0.7$: $M - 0.7I = \begin{pmatrix} 0.2 & 0.2 \\ 0.1 & 0.1 \end{pmatrix}$, which gives $\vec{v}_2 = (1, -1)$.
3. $P = \begin{pmatrix} 2 & 1 \\ 1 & -1 \end{pmatrix}$, $D = \begin{pmatrix} 1 & 0 \\ 0 & 0.7 \end{pmatrix}$.
4. The initial vector in the basis of eigenvectors: $c_1(2, 1) + c_2(1, -1) = (1, 0)$ gives $c_1 = c_2 = 1/3$.
5. $\vec{x}_{10} = \tfrac{1}{3}(2, 1) + \tfrac{1}{3}\,0.7^{10}\,(1, -1)$. Since $0.7^{10} \approx 0.0282$, we have $\vec{x}_{10} \approx (0.676,\,0.324)$.
6. As $k \to \infty$, $0.7^k \to 0$, so $\vec{x}_\infty = (2/3, 1/3)$; this is an eigenvector for $\lambda = 1$, normalised so that the sum of the fractions is $1$.
7. Answer: $M = PDP^{-1}$ with $P = \begin{pmatrix} 2 & 1 \\ 1 & -1 \end{pmatrix}$ and $D = \operatorname{diag}(1,\,0.7)$; after $10$ steps about $67.6\,\%$ of the molecules are in the form $\mathrm{A}$ and about $32.4\,\%$ in the form $\mathrm{B}$; at equilibrium the fractions are $2/3$ and $1/3$.

### Example 3 (harder)

Find the characteristic polynomial, the eigenvalues and the eigenspaces of the matrix $A = \begin{pmatrix} 3 & 1 & 1 \\ 1 & 3 & 1 \\ 1 & 1 & 3 \end{pmatrix}$. Is the matrix diagonalisable? If it is, write down $P$ and $D$, then calculate $A^n$ for every natural number $n$, and $A^{-1}$.

**Podatki:** $A = \begin{pmatrix} 3 & 1 & 1 \\ 1 & 3 & 1 \\ 1 & 1 & 3 \end{pmatrix}$, a symmetric matrix of order $3$
**Iščemo:** $p_A(\lambda)$, the eigenvalues with their multiplicities, the eigenspaces, the matrices $P$ and $D$, $A^n$ and $A^{-1}$

:::formula
$p_A(\lambda) = \det(A - \lambda I)$; diagonalisable $\iff$ for every $\lambda$, $\dim E_\lambda$ is equal to the algebraic multiplicity. On an eigenvector for $\lambda$, $A^n$ acts as multiplication by $\lambda^n$.
:::

**Rešitev:**

1. Let $\mu = 3 - \lambda$. Then $\det(A - \lambda I) = \begin{vmatrix} \mu & 1 & 1 \\ 1 & \mu & 1 \\ 1 & 1 & \mu \end{vmatrix} = \mu^3 - 3\mu + 2 = (\mu - 1)^2(\mu + 2)$ (by Sarrus' rule: $\mu^3 + 1 + 1 - \mu - \mu - \mu$).
2. Back to $\lambda$: $\mu - 1 = 2 - \lambda$ and $\mu + 2 = 5 - \lambda$, so $p_A(\lambda) = (2 - \lambda)^2(5 - \lambda) = -\lambda^3 + 9\lambda^2 - 24\lambda + 20$.
3. Eigenvalues: $\lambda_1 = 5$ (simple), $\lambda_2 = 2$ (double). Check: $5 + 2 + 2 = 9 = \operatorname{tr}(A)$, $5 \cdot 2 \cdot 2 = 20 = \det A$ ✓.
4. For $\lambda = 5$: $A - 5I = \begin{pmatrix} -2 & 1 & 1 \\ 1 & -2 & 1 \\ 1 & 1 & -2 \end{pmatrix}$. The sum of the rows is zero, and elimination gives $x = y = z$, so $E_5 = \operatorname{span}\{(1, 1, 1)\}$.
5. For $\lambda = 2$: $A - 2I$ has all its elements equal to $1$, so the system is a single equation $x + y + z = 0$. The solutions have two parameters: $E_2 = \operatorname{span}\{(1, -1, 0), (1, 0, -1)\}$, $\dim E_2 = 2$.
6. The geometric multiplicities are equal to the algebraic ones ($1$ and $2$), and together we have three linearly independent eigenvectors, so $A$ is diagonalisable (as we expected, because it is symmetric).
7. For the powers we write $A = 2I + J$, where $J$ has all its elements equal to $1$. We have $J(1, 1, 1)^T = 3\,(1, 1, 1)^T$ and $J\vec{w} = \vec{0}$ for every $\vec{w} \in E_2$, because the sum of the components of such a $\vec{w}$ is $0$.
8. We look for $A^n$ in the form $2^nI + \gamma J$. On $E_2$ this matrix acts as multiplication by $2^n$ for any $\gamma$, and on $(1, 1, 1)$ as multiplication by $2^n + 3\gamma$, which must be $5^n$. So $\gamma = \frac{5^n - 2^n}{3}$. Matrices that agree on a basis of eigenvectors are equal, so $A^n = 2^nI + \frac{5^n - 2^n}{3}J$.
9. Check for $n = 2$: the formula gives $A^2 = 4I + 7J$, so the diagonal elements are $11$ and the others $7$. Directly: $3 \cdot 3 + 1 \cdot 1 + 1 \cdot 1 = 11$ and $3 \cdot 1 + 1 \cdot 3 + 1 \cdot 1 = 7$ ✓.
10. Since $0$ is not an eigenvalue, $A$ is invertible; $A^{-1}$ has the same eigenvectors with the eigenvalues $\frac{1}{5}$ and $\frac{1}{2}$, so the same reasoning applies for $n = -1$: $A^{-1} = \frac{1}{2}I + \frac{1}{3}\left(\frac{1}{5} - \frac{1}{2}\right)J = \frac{1}{2}I - \frac{1}{10}J$. Check with $J^2 = 3J$: $(2I + J)\left(\frac{1}{2}I - \frac{1}{10}J\right) = I - \frac{1}{5}J + \frac{1}{2}J - \frac{3}{10}J = I$ ✓.
11. Answer: $p_A(\lambda) = -(\lambda - 5)(\lambda - 2)^2$, $A = PDP^{-1}$ with $P = \begin{pmatrix} 1 & 1 & 1 \\ 1 & -1 & 0 \\ 1 & 0 & -1 \end{pmatrix}$ and $D = \operatorname{diag}(5, 2, 2)$. The eigenvectors for $2$ are perpendicular to $(1, 1, 1)$, as the spectral theorem guarantees. We have $A^n = 2^nI + \frac{5^n - 2^n}{3}J$ and $A^{-1} = \frac{1}{2}I - \frac{1}{10}J$: the diagonal elements of the inverse are $\frac{2}{5}$, the others $-\frac{1}{10}$.

## Pogoste napake

- **The zero vector as an eigenvector.** The system $(A - \lambda I)\vec{v} = \vec{0}$ always has the solution $\vec{0}$; this is not an eigenvector. If you get only the zero solution for an eigenvalue, you have made a mistake in $\lambda$ or in the calculation.
- **Eigenvalues from the diagonal of a non-triangular matrix.** The diagonal elements are the eigenvalues only for a triangular or diagonal matrix. For $\begin{pmatrix} 4 & 1 \\ 2 & 3 \end{pmatrix}$ the eigenvalues are $5$ and $2$, not $4$ and $3$.
- **$\lambda$ subtracted everywhere.** In $A - \lambda I$ we subtract $\lambda$ only on the diagonal, not from all the elements.
- **Wrong order in $P$ and $D$.** The $i$-th column of the matrix $P$ must be an eigenvector for the $i$-th diagonal element of the matrix $D$.
- **Every matrix is diagonalisable.** It is not. For a multiple eigenvalue, check the dimension of the eigenspace.
- **Eigenvalues of a sum and a product.** The eigenvalues of $A + B$ are in general not the sums of the eigenvalues of the matrices $A$ and $B$; this is true only in special cases (e.g. $A + cI$ has the eigenvalues $\lambda + c$).

## Povzetek

- $A\vec{v} = \lambda\vec{v}$, $\vec{v} \ne \vec{0}$; the eigenvalues are the zeros of the characteristic polynomial $p_A(\lambda) = \det(A - \lambda I)$.
- Eigenvectors for $\lambda$: the non-zero solutions of $(A - \lambda I)\vec{v} = \vec{0}$; eigenspace $E_\lambda$.
- The sum of the eigenvalues is the trace, the product is the determinant; a triangular matrix has its eigenvalues on the diagonal.
- Diagonalisation $A = PDP^{-1}$: the columns of $P$ are eigenvectors, $D$ has the eigenvalues on its diagonal; possible exactly when there are $n$ linearly independent eigenvectors.
- Different eigenvalues or a symmetric matrix guarantee diagonalisability; symmetric: $A = QDQ^T$ with an orthogonal $Q$.
- Uses: $A^k = PD^kP^{-1}$, systems $\dot{\vec{x}} = A\vec{x}$, equilibria of Markov chains.

## Za izpit

You must be able to state:

- the definition of an eigenvalue, an eigenvector (non-zero) and an eigenspace $E_\lambda = \ker(A - \lambda I)$;
- the theorem: $\lambda$ is an eigenvalue if and only if $\det(A - \lambda I) = 0$, with its proof;
- the definitions of algebraic and geometric multiplicity and the inequality between them;
- the theorem on the linear independence of eigenvectors for different eigenvalues, with its proof;
- the definition of diagonalisability and the theorem that $A$ is diagonalisable if and only if it has $n$ linearly independent eigenvectors (proof with $AP = PD$);
- the spectral theorem for real symmetric matrices and the proof that the eigenvectors are perpendicular.

### Task 1

For which values of the real parameter $a$ is the matrix $A = \begin{pmatrix} 1 & a & 1 \\ 0 & 2 & 1 \\ 0 & 0 & 1 \end{pmatrix}$ diagonalisable? For these values write down an invertible matrix $P$ and a diagonal matrix $D$ such that $A = PDP^{-1}$. For $a = 1$ also calculate $A^n$ for every natural number $n$.

**Rešitev:**

1. The matrix is upper triangular, so $p_A(\lambda) = (1 - \lambda)^2(2 - \lambda)$: the eigenvalue $1$ is double, $2$ is simple (for every $a$).
2. For a simple eigenvalue the geometric multiplicity is always $1$, so only $\lambda = 1$ decides: we need $\dim E_1 = 2$.
3. $A - I = \begin{pmatrix} 0 & a & 1 \\ 0 & 1 & 1 \\ 0 & 0 & 0 \end{pmatrix}$. The rows $(0, a, 1)$ and $(0, 1, 1)$ are linearly dependent if and only if $a = 1$.
4. For $a \neq 1$ the rank of $A - I$ is $2$, so $\dim E_1 = 3 - 2 = 1 < 2$: the matrix is not diagonalisable.
5. For $a = 1$ the rank is $1$ and the system is the single equation $y + z = 0$, with $x$ free: $E_1 = \operatorname{span}\{(1, 0, 0), (0, 1, -1)\}$, $\dim E_1 = 2$.
6. $E_2$ for $a = 1$: $A - 2I = \begin{pmatrix} -1 & 1 & 1 \\ 0 & 0 & 1 \\ 0 & 0 & -1 \end{pmatrix}$ gives $z = 0$ and $y = x$, so $E_2 = \operatorname{span}\{(1, 1, 0)\}$.
7. $P = \begin{pmatrix} 1 & 0 & 1 \\ 0 & 1 & 1 \\ 0 & -1 & 0 \end{pmatrix}$, $D = \operatorname{diag}(1, 1, 2)$. Check: $\det P = 1 \neq 0$, $A(0, 1, -1)^T = (0, 1, -1)^T$ and $A(1, 1, 0)^T = (2, 2, 0)^T$ ✓.
8. The power for $a = 1$: let $B = A - I = \begin{pmatrix} 0 & 1 & 1 \\ 0 & 1 & 1 \\ 0 & 0 & 0 \end{pmatrix}$. On $E_1$, $B$ acts as multiplication by $0$, and on $(1, 1, 0)$ as multiplication by $1$. The matrix $I + \gamma B$ therefore acts on $E_1$ as multiplication by $1 = 1^n$, and on $(1, 1, 0)$ as multiplication by $1 + \gamma$, which must be $2^n$. So $\gamma = 2^n - 1$, and since the matrices agree on a basis of eigenvectors, $A^n = I + (2^n - 1)B = \begin{pmatrix} 1 & 2^n - 1 & 2^n - 1 \\ 0 & 2^n & 2^n - 1 \\ 0 & 0 & 1 \end{pmatrix}$.
9. Check for $n = 2$: $A^2 = \begin{pmatrix} 1 & 3 & 3 \\ 0 & 4 & 3 \\ 0 & 0 & 1 \end{pmatrix}$; directly, for example, the element $(1, 2)$: $1 \cdot 1 + 1 \cdot 2 + 1 \cdot 0 = 3$ ✓.
10. Answer: the matrix is diagonalisable exactly for $a = 1$; then $A = PDP^{-1}$ with $P$ and $D$ given above, and $A^n = I + (2^n - 1)(A - I)$.

### Task 2

Let $A$ be a square matrix of order $n$. Prove that $A$ and $A^T$ have the same characteristic polynomial, and justify whether they also have the same eigenvectors. Then for an invertible $A$ prove: $\vec{v}$ is an eigenvector of the matrix $A$ for $\lambda$ if and only if it is an eigenvector of the matrix $A^{-1}$ for $\frac{1}{\lambda}$.

**Rešitev:**

1. Since $\det M^T = \det M$ and $(A - \lambda I)^T = A^T - \lambda I$, we have $p_{A^T}(\lambda) = \det\big((A - \lambda I)^T\big) = \det(A - \lambda I) = p_A(\lambda)$. The eigenvalues with their algebraic multiplicities are therefore the same.
2. The eigenvectors, however, can be different. For $A = \begin{pmatrix} 1 & 1 \\ 0 & 2 \end{pmatrix}$ and $\lambda = 1$, $A - I$ gives the equation $y = 0$, and the eigenvector is $(1, 0)$. For $A^T = \begin{pmatrix} 1 & 0 \\ 1 & 2 \end{pmatrix}$, $A^T - I$ gives the equation $x + y = 0$, and the eigenvector is $(1, -1)$; $(1, 0)$ is not one, since $A^T(1, 0)^T = (1, 1)^T$.
3. Let $A$ be invertible. Since $p_A(0) = \det A \neq 0$, no eigenvalue is $0$, so $\frac{1}{\lambda}$ exists.
4. From $A\vec{v} = \lambda\vec{v}$, multiplying by $A^{-1}$, it follows that $\vec{v} = \lambda A^{-1}\vec{v}$, so $A^{-1}\vec{v} = \frac{1}{\lambda}\vec{v}$, $\vec{v} \neq \vec{0}$.
5. Conversely, we use the same argument for $A^{-1}$, whose inverse is $A$, and the eigenvalue $\frac{1}{\lambda}$: we get $A\vec{v} = \lambda\vec{v}$.
6. Answer: $A$ and $A^T$ have the same characteristic polynomial and the same eigenvalues, but not necessarily the same eigenvectors; $A$ and $A^{-1}$ have the same eigenvectors with reciprocal eigenvalues.

## Drugače: Na sliki

The map with the matrix $A = \begin{pmatrix} 4 & 1 \\ 2 & 3 \end{pmatrix}$ from Example 1 maps the unit circle to an ellipse. Most vectors are rotated in the process. Two directions stay unchanged:

:::risba graf
opis: A coordinate system with two lines through the origin. The vector (1, 1) lies on the line y = x, and the matrix A maps it to (5, 5): the same direction, 5 times longer. The vector (1, −2) lies on the line y = −2x, and the matrix A maps it to (2, −4): the same direction, 2 times longer.
x: -3 .. 7 | 1 | x
y: -5 .. 6 | 1 | y
enako: da
črta: -3; -3 -> 6; 6 | siva črtkano
črta: -3; 6 -> 2,5; -5 | siva črtkano
puščica: 0; 0 -> 5; 5 | A·(1, 1) = (5, 5) | desno | oranžna
puščica: 0; 0 -> 1; 1 |  |  | modra debelo
napis: 1,1; 0,6 | (1, 1) | desno | modra
puščica: 0; 0 -> 2; -4 | A·(1, −2) = (2, −4) | desno | oranžna
puščica: 0; 0 -> 1; -2 |  |  | modra debelo
napis: 0,8; -0,9 | (1, −2) | desno | modra
podnapis: The eigenvectors (blue) and their images (orange): the direction is kept, the length is multiplied by 5 and by 2 respectively
:::

The line through $(1, 1)$ is mapped to itself and stretched by the factor $5$, the line through $(1, -2)$ by the factor $2$. In a coordinate system whose axes point in these two directions, the map is just a stretch along the axes, and that is exactly the diagonal matrix $D = \operatorname{diag}(5, 2)$.

With a negative eigenvalue the vector would be reversed on its line, and with the eigenvalue $0$ the whole line would be squashed into the origin.

## Drugače: Uporaba v stroki

**Quantum chemistry.** In the Hückel method the energies of the $\pi$ orbitals in ethene are the eigenvalues of the matrix $\begin{pmatrix} \alpha & \beta \\ \beta & \alpha \end{pmatrix}$, where $\alpha$ is the energy of a $p$ orbital on carbon and $\beta < 0$ is the interaction integral between neighbouring atoms. The characteristic equation $(\alpha - E)^2 - \beta^2 = 0$ gives $E = \alpha \pm \beta$: the eigenvector $(1, 1)$ is the bonding orbital with the lower energy $\alpha + \beta$, and $(1, -1)$ the antibonding one. Quantum chemistry programs solve the same eigenvalue problem with matrices of order several thousand.

**Relaxation kinetics.** For the equilibrium $\mathrm{A} \rightleftharpoons \mathrm{B}$ with the constants $k_1$ (forward) and $k_2$ (backward), the concentrations satisfy $\dot{\vec{x}} = K\vec{x}$ with $K = \begin{pmatrix} -k_1 & k_2 \\ k_1 & -k_2 \end{pmatrix}$. The trace is $-(k_1 + k_2)$ and the determinant $0$, so the eigenvalues are $0$ and $-(k_1 + k_2)$. The eigenvector for $0$, $(k_2, k_1)$, is the equilibrium composition, and the other eigenvalue determines the relaxation time $\tau = \frac{1}{k_1 + k_2}$. In a temperature-jump experiment we measure $\tau$, and then get both rate constants with the help of the equilibrium constant $K_c = \frac{k_1}{k_2}$.

**Chemometrics.** The covariance matrix of spectra (e.g. near-infrared spectra at hundreds of wavelengths) is symmetric. Its orthogonal eigenvectors are the **principal components**, and the proportion of the variance explained by the $i$-th component is $\frac{\lambda_i}{\operatorname{tr}(C)}$. Often two or three components separate samples by origin or quality.

**Infrared spectroscopy.** The squares of the angular vibrational frequencies of the molecule $\mathrm{CO_2}$ are the eigenvalues of a matrix that relates the forces between the atoms to their displacements, and the eigenvectors are the **normal modes of vibration**: symmetric and asymmetric stretching, and bending. Only a mode in which the dipole moment changes gives a band in the IR spectrum, so we do not see the symmetric stretch in the IR.

## Drugače: Korak za korakom s številkami

Calculate $A^5$ for $A = \begin{pmatrix} 4 & 1 \\ 2 & 3 \end{pmatrix}$ by diagonalisation.

1. **From Example 1:** $P = \begin{pmatrix} 1 & 1 \\ 1 & -2 \end{pmatrix}$, $D = \begin{pmatrix} 5 & 0 \\ 0 & 2 \end{pmatrix}$.
2. **Inverse:** $\det P = -2 - 1 = -3$, $P^{-1} = \dfrac{1}{-3}\begin{pmatrix} -2 & -1 \\ -1 & 1 \end{pmatrix} = \dfrac{1}{3}\begin{pmatrix} 2 & 1 \\ 1 & -1 \end{pmatrix}$.
3. **Power of the diagonal matrix:** $D^5 = \begin{pmatrix} 5^5 & 0 \\ 0 & 2^5 \end{pmatrix} = \begin{pmatrix} 3125 & 0 \\ 0 & 32 \end{pmatrix}$.
4. **The product $PD^5$:** $\begin{pmatrix} 3125 & 32 \\ 3125 & -64 \end{pmatrix}$.
5. **Multiply by $P^{-1}$:** $A^5 = \dfrac{1}{3}\begin{pmatrix} 3125 & 32 \\ 3125 & -64 \end{pmatrix}\begin{pmatrix} 2 & 1 \\ 1 & -1 \end{pmatrix} = \dfrac{1}{3}\begin{pmatrix} 6282 & 3093 \\ 6186 & 3189 \end{pmatrix} = \begin{pmatrix} 2094 & 1031 \\ 2062 & 1063 \end{pmatrix}$.
6. **Preizkus:** the trace of $A^5$ is $2094 + 1063 = 3157 = 5^5 + 2^5$ ✓, the determinant is $2094 \cdot 1063 - 1031 \cdot 2062 = 10^5 = (\det A)^5$ ✓.

Instead of four multiplications of $2 \times 2$ matrices we calculated the power on the numbers $5$ and $2$; for $A^{100}$ the saving is even greater.

## Drugače: Bolj natančno

**Sum of the geometric multiplicities.** Since eigenvectors for different eigenvalues are linearly independent, we can combine the bases of all the eigenspaces into a linearly independent set. (If a linear combination of the combined bases is equal to $\vec{0}$, it is a sum of vectors from different eigenspaces; by the theorem all these vectors are zero, so all the coefficients are zero.) Therefore $A$ is diagonalisable if and only if the sum of the geometric multiplicities is equal to $n$ (in $\mathbb{R}^n$ or $\mathbb{C}^n$).

**Similar matrices.** The matrices $A$ and $B = S^{-1}AS$ have the same characteristic polynomial: $\det(S^{-1}AS - \lambda I) = \det(S^{-1}(A - \lambda I)S) = \det(A - \lambda I)$. The trace and the determinant are therefore independent of the choice of basis. Since $p_A(\lambda) = (\lambda_1 - \lambda)\cdots(\lambda_n - \lambda)$, comparing the coefficients of $\lambda^{n-1}$ and the constant terms gives $\sum\lambda_i = \operatorname{tr}(A)$ and $\prod\lambda_i = \det A$.

**Symmetric matrices.** Let $A^T = A$ be real and $A\vec{v} = \lambda\vec{v}$ with a complex $\vec{v} \ne \vec{0}$. Then $\bar{\vec{v}}^TA\vec{v} = \lambda\,\bar{\vec{v}}^T\vec{v}$, and the left-hand side can also be written as $\overline{(A\vec{v})}^T\vec{v} = \bar{\lambda}\,\bar{\vec{v}}^T\vec{v}$. Since $\bar{\vec{v}}^T\vec{v} = \sum|v_i|^2 > 0$, we have $\lambda = \bar{\lambda}$, so it is real. We proved perpendicularity for different eigenvalues in the explanation; within an eigenspace of a multiple eigenvalue we get an orthogonal basis with the Gram-Schmidt process.

## Preveri se

? What are the eigenvalues of the matrix $\begin{pmatrix} 3 & 5 \\ 0 & -1 \end{pmatrix}$?
+ $3$ and $-1$
- $3$ and $5$
~ $5$ lies off the diagonal; the eigenvalues of a triangular matrix are the diagonal elements.
- $2$ and $-3$
~ These are the trace and the determinant, not the eigenvalues.
> The matrix is upper triangular, so the eigenvalues are the diagonal elements. $2$ and $-3$ are the trace and the determinant.

? A $2 \times 2$ matrix has the trace $6$ and the determinant $8$. What are its eigenvalues?
- $1$ and $8$
~ The product is indeed $8$, but the sum is $9$, not $6$.
+ $2$ and $4$
- $3$ and $3$
~ The sum is $6$, but the product is $9$, not $8$.
> $\lambda^2 - 6\lambda + 8 = (\lambda - 2)(\lambda - 4)$. Check: $2 + 4 = 6$, $2 \cdot 4 = 8$.

? Which statement about a square matrix of order $n$ is always correct?
- Every matrix with real elements has $n$ real eigenvalues.
~ A real matrix can have complex eigenvalues, for example a rotation matrix.
+ A matrix with $n$ different eigenvalues is diagonalisable.
- A matrix with a double eigenvalue is not diagonalisable.
~ What decides is the dimension of the eigenspace: the identity matrix has the multiple eigenvalue $1$ and is diagonal.
> Eigenvectors for different eigenvalues are linearly independent, so they form a basis. The matrix of a rotation through $90^\circ$ has no real eigenvalues, and the matrix $I$ has the double eigenvalue $1$ and is diagonal.

? For a vector $\vec{v}$ we have $A\vec{v} = 3\vec{v}$. What is $A^2\vec{v}$ equal to?
- $6\vec{v}$
~ In a power the eigenvalue is multiplied by itself, not doubled: $3 \cdot 3$.
- $3\vec{v}$
~ This is $A\vec{v}$; in $A^2\vec{v}$ the matrix acts twice, so the factor $3$ appears twice.
+ $9\vec{v}$
> $A^2\vec{v} = A(3\vec{v}) = 3A\vec{v} = 9\vec{v}$.

:::simboli
A | square matrix of order n | |
\vec{v} | eigenvector of the matrix A | | | a non-zero vector with A v = λ v
\lambda | eigenvalue of the matrix A | | | zero of the characteristic polynomial
I | identity matrix | |
p_A | characteristic polynomial of the matrix A | p_A(\lambda) = \det(A - \lambda I) |
a, b, c, d | elements of a matrix A of order 2 | | | c is elsewhere also an arbitrary non-zero factor
P | matrix with the eigenvectors in its columns | P = \begin{pmatrix} \vec{v}_1 & \vec{v}_2 & \cdots & \vec{v}_n \end{pmatrix} | | invertible
D | diagonal matrix of eigenvalues | D = P^{-1}AP | | in the same order as the columns of P
\vec{v}_1, \vec{v}_2, \vec{v}_n | eigenvectors of the matrix | |
\lambda_1, \lambda_2, \lambda_n | eigenvalues of the matrix | | | in the same order as the eigenvectors
M | transition matrix (fractions from step to step) | \vec{x}_{k+1} = M\vec{x}_k | | diagonalisation: M = PDP⁻¹
\vec{x}_k | vector of the fractions after k steps | \vec{x}_k = M^k\vec{x}_0 |
\vec{x}_0 | initial vector of the fractions | |
k | number of steps | |
c_1, c_2 | coefficients of the expansion of x₀ in eigenvectors | |
E_\lambda | eigenspace for the eigenvalue λ | E_\lambda = \ker(A - \lambda I) |
n | order of the matrix | | | in Example 3 also the exponent of the power A^n
J | matrix of order 3 with all elements equal to one | | | J² = 3J (Example 3)
Q | orthogonal matrix of eigenvectors | A = QDQ^T | | Q^T Q = I
:::
