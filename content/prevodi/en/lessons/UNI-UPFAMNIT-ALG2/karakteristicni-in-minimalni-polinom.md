---
izvirnik: 3c8955fd2702
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Here is a statement that sounds wrong at first glance. Take any square matrix $A$. From it calculate the polynomial $p_A(\lambda) = \det(\lambda I - A)$. Then substitute into this polynomial, instead of the number $\lambda$, the matrix $A$ itself. You get the **zero matrix**. Always, for every matrix.

The second surprise: two matrices can have exactly the same such polynomial, and yet one can be diagonalised and the other cannot. So a polynomial that knows all the eigenvalues does not tell you everything.

Both facts have a practical consequence. Pharmacologists describe the path of a drug through the body with a matrix: how much of the drug remains in the blood in one hour, how much passes into the tissue and how much is excreted by the kidneys. You get the amount after $10$ hours with the matrix $A^{10}$. This lesson shows why you do not need ten matrix multiplications for this, and how to tell from a single polynomial whether the model splits nicely into independent “modes of elimination”.

## Razlaga

**Model: a drug in blood and tissue.** The drug is in the blood or in the tissue. In one hour half of the drug in the blood remains in the blood, a fifth passes into the tissue, and the rest is excreted. From the tissue a tenth returns to the blood, $60\,\%$ remains in the tissue, and the rest is broken down by the body. If $x = (k, t)$ is the amount in the blood and in the tissue, the amount after one hour is $Ax$, where

$$A = \begin{pmatrix} 0.5 & 0.1 \\ 0.2 & 0.6 \end{pmatrix}.$$

You already know how to find eigenvalues: you solve $\det(\lambda I - A) = 0$.

$$\det\begin{pmatrix} \lambda - 0.5 & -0.1 \\ -0.2 & \lambda - 0.6 \end{pmatrix} = \lambda^2 - 1.1\lambda + 0.28.$$

The coefficient of $\lambda$ is minus the trace ($0.5 + 0.6 = 1.1$), the constant term is the determinant ($0.30 - 0.02 = 0.28$). The zeros are $0.7$ and $0.4$.

**Characteristic polynomial.** For a matrix $A$ of size $n \times n$ it is
$$p_A(\lambda) = \det(\lambda I - A).$$
This is a **monic** polynomial of degree $n$: its leading coefficient is $1$. Its zeros are exactly the eigenvalues. The number of times a zero is repeated is its **algebraic multiplicity**. Some textbooks write $\det(A - \lambda I)$; this differs by a factor of $(-1)^n$, but the zeros are the same.

**Let us substitute the matrix.** Is $A^2 - 1.1A + 0.28I = 0$? This is the same question as: is $A^2 = 1.1A - 0.28I$?

| | $A^2$ | $1.1A - 0.28I$ |
|---|---|---|
| row 1 | $0.27 \quad 0.11$ | $0.27 \quad 0.11$ |
| row 2 | $0.22 \quad 0.38$ | $0.22 \quad 0.38$ |

The columns of the table agree, so $p_A(A) = 0$. This is no coincidence.

**Cayley-Hamilton theorem.** For every square matrix $A$ we have $p_A(A) = 0$.

The consequence for the model: $A^2 = 1.1A - 0.28I$. In this way you can lower every higher power until only a combination of $A$ and $I$ remains. So for a $2 \times 2$ matrix every power $A^k$ is determined by just two numbers: the coefficients of $A$ and $I$.

:::premisli
Why must you not argue that $p_A(A) = \det(AI - A) = \det(0) = 0$?
---
Because $p_A(A)$ is a matrix, whereas $\det(\ldots)$ is a number. The replacement $\lambda \to A$ inside the determinant is not allowed: in $\lambda I - A$ the $\lambda$ stands as a scalar in the matrix elements. The conclusion is correct, but this “proof” is not.
:::

**Minimal polynomial.** If $p_A(A) = 0$, perhaps $A$ can be annihilated (turned into the zero matrix) already by a polynomial of lower degree. The **minimal polynomial** $m_A$ is the monic polynomial of lowest degree for which $m_A(A) = 0$. From polynomial division with remainder it follows that:

- $m_A$ divides every polynomial $q$ with $q(A) = 0$, and so also $p_A$;
- $m_A$ and $p_A$ have **the same zeros**, only the multiplicities in $m_A$ can be smaller.

The second point holds because from $Av = \mu v$ it follows that $m_A(A)v = m_A(\mu)v$; the left-hand side is $0$, $v \ne 0$, so $m_A(\mu) = 0$.

In the drug model $p_A = (\lambda - 0.7)(\lambda - 0.4)$. The candidates for $m_A$ are the divisors of $p_A$ with both zeros; the only such divisor is $p_A$ itself. So $m_A = p_A$.

**Diagonalisability.** The criterion we will use:

> $A$ is diagonalisable exactly when $m_A$ splits into **distinct** linear factors (every zero is simple).

The drug model is diagonalisable. In the basis of eigenvectors it splits into two independent modes: one decreases by a factor of $0.7$ per hour, the other by a factor of $0.4$. In the long run the slower one, $0.7^k$, dominates.

**Outline of the procedure** (from the data to the conclusion):

1. From the matrix $A$ calculate $p_A = \det(\lambda I - A)$.
2. Factorise the polynomial $p_A$ into linear factors.
3. Write down the candidates for $m_A$: the divisors of $p_A$ that have all its zeros.
4. Check the candidates from the lowest degree up. The first candidate $q$ with $q(A) = 0$ is $m_A$.
5. If $m_A$ has only simple zeros, $A$ is diagonalisable; otherwise it is not.

:::premisli
A $3 \times 3$ matrix has $p_A = (\lambda - 1)(\lambda - 2)(\lambda - 5)$. Do you need to calculate $m_A$ at all to know whether it is diagonalisable?
---
No. The zeros of $p_A$ are already distinct, and $m_A$ has the same zeros and divides $p_A$, so $m_A = p_A$ with simple zeros. The matrix is diagonalisable. You need to calculate only when some zero is repeated.
:::

## Rešeni primeri

### Example 1: polynomial and inverse without Gauss

We are given the matrix $M = \begin{pmatrix} 4 & 1 \\ 2 & 3 \end{pmatrix}$. Calculate $p_M$, verify the Cayley-Hamilton theorem and use it to express $M^{-1}$.

**Podatki:** $M = \begin{pmatrix} 4 & 1 \\ 2 & 3 \end{pmatrix}$
**Iščemo:** $p_M(\lambda)$, a check that $p_M(M) = 0$, and $M^{-1}$

:::formula
For $2 \times 2$: $p_M(\lambda) = \lambda^2 - (\operatorname{tr} M)\lambda + \det M$; Cayley-Hamilton: $p_M(M) = 0$
:::

**Rešitev:**

1. Trace: $4 + 3 = 7$. Determinant: $4 \cdot 3 - 1 \cdot 2 = 10$.
2. So $p_M(\lambda) = \lambda^2 - 7\lambda + 10 = (\lambda - 2)(\lambda - 5)$.
3. $M^2 = \begin{pmatrix} 18 & 7 \\ 14 & 11 \end{pmatrix}$ and $7M - 10I = \begin{pmatrix} 18 & 7 \\ 14 & 11 \end{pmatrix}$, so $M^2 - 7M + 10I = 0$.
4. We rearrange: $M(7I - M) = 10I$, because $M^2 - 7M = -10I$.
5. So $M^{-1} = \dfrac{1}{10}(7I - M) = \dfrac{1}{10}\begin{pmatrix} 3 & -1 \\ -2 & 4 \end{pmatrix}$.
6. Answer: $p_M = (\lambda - 2)(\lambda - 5)$, the theorem holds, $M^{-1} = \frac{1}{10}\begin{pmatrix} 3 & -1 \\ -2 & 4 \end{pmatrix}$.

### Example 2: the same $p$, a different fate

Compare the matrices
$$B = \begin{pmatrix} 2 & 1 & 0 \\ 0 & 2 & 0 \\ 0 & 0 & 3 \end{pmatrix}, \quad C = \begin{pmatrix} 2 & 0 & 0 \\ 0 & 2 & 0 \\ 0 & 0 & 3 \end{pmatrix}.$$
Determine the minimal polynomials and find out which matrix is diagonalisable.

**Podatki:** the matrices $B$ and $C$ above
**Iščemo:** $m_B$, $m_C$ and diagonalisability

:::formula
$m$ divides $p$ and has the same zeros; diagonalisable $\iff$ $m$ has only simple zeros
:::

**Rešitev:**

1. Both are upper triangular, so $p_B = p_C = (\lambda - 2)^2(\lambda - 3)$.
2. The candidates for the minimal polynomial: $(\lambda - 2)(\lambda - 3)$ and $(\lambda - 2)^2(\lambda - 3)$.
3. For $C$: $(C - 2I)(C - 3I) = \operatorname{diag}(0{,}0{,}1)\cdot\operatorname{diag}(-1,-1{,}0) = 0$. So $m_C = (\lambda - 2)(\lambda - 3)$.
4. For $B$: the first row of $B - 2I$ is $(0, 1, 0)$, so the first row of the product is simply the second row of $B - 3I$, that is $(0, -1, 0)$. The element $(1{,}2)$ of the product is $-1 \ne 0$.
5. The lower candidate drops out, so $m_B = (\lambda - 2)^2(\lambda - 3)$.
6. Answer: $C$ is diagonalisable (it is already diagonal), $B$ is not, because $m_B$ has a double zero $2$.

### Example 3: the drug after three hours

A patient is given $100\,\mathrm{mg}$ of a drug intravenously; at first there is none in the tissue. The transition matrix per hour is $A = \begin{pmatrix} 0.5 & 0.1 \\ 0.2 & 0.6 \end{pmatrix}$ from the explanation. Without calculating $A^3$ by matrix multiplication, determine how much of the drug is in the blood and how much in the tissue after $3$ hours.

**Podatki:** $x_0 = (100, 0)\,\mathrm{mg}$, $A$ above, $p_A = \lambda^2 - 1.1\lambda + 0.28$, time $3\,\mathrm{h}$
**Iščemo:** $x_3 = A^3 x_0$

:::formula
Cayley-Hamilton: $A^2 = 1.1A - 0.28I$, so $A^3 = A \cdot A^2$
:::

**Rešitev:**

1. $A^3 = 1.1A^2 - 0.28A$; we substitute $A^2$: $A^3 = 1.1(1.1A - 0.28I) - 0.28A$.
2. We tidy up: $1.21 - 0.28 = 0.93$ and $1.1 \cdot 0.28 = 0.308$, so $A^3 = 0.93A - 0.308I$.
3. $Ax_0 = (50, 20)$, because this is $100$ times the first column of $A$.
4. $x_3 = 0.93 \cdot (50, 20) - 0.308 \cdot (100, 0) = (46.5 - 30.8,\ 18.6)$.
5. $46.5 - 30.8 = 15.7$.
6. Answer: after three hours there is $15.7\,\mathrm{mg}$ of the drug in the blood and $18.6\,\mathrm{mg}$ in the tissue. For $A^{10}$ you would repeat the same lowering step; there would be no need to multiply matrices.

### Example 4: your turn

Is the matrix $D = \begin{pmatrix} 1 & 1 \\ -1 & 3 \end{pmatrix}$ diagonalisable?

**Podatki:** $D = \begin{pmatrix} 1 & 1 \\ -1 & 3 \end{pmatrix}$
**Iščemo:** $m_D$ and the answer about diagonalisability

:::formula
$p_D(\lambda) = \lambda^2 - (\operatorname{tr} D)\lambda + \det D$; check the lowest candidate for $m_D$
:::

**Rešitev:**

1. $\operatorname{tr} D = 4$, $\det D = 3 + 1 = 4$, so $p_D = \lambda^2 - 4\lambda + 4 = (\lambda - 2)^2$.
2. The only eigenvalue is $2$. The candidates: $\lambda - 2$ and $(\lambda - 2)^2$.
3. Check for yourself whether $D - 2I = 0$, and draw the conclusion.

:::premisli
What is $m_D$, and is $D$ diagonalisable?
---
$D - 2I = \begin{pmatrix} -1 & 1 \\ -1 & 1 \end{pmatrix} \ne 0$, so $m_D = (\lambda - 2)^2$. The zero is double, $D$ is not diagonalisable. (The only diagonalisable matrix whose only eigenvalue is $2$ is $2I$.)
:::

## Pogoste napake

- **“The same characteristic polynomial, the same behaviour.”** Example 2 shows that $B$ and $C$ share $p$, but only $C$ is diagonalisable. The polynomial $p_A$ tells you the eigenvalues, but not how the eigenvectors are arranged. It is $m_A$ that decides.
- **“A repeated eigenvalue means that the matrix is not diagonalisable.”** The identity has $p = (\lambda - 1)^n$ and is diagonal. A repeated zero in $p_A$ is only a warning that $m_A$ has to be calculated.
- **The “proof” with $\det(AI - A) = 0$.** You are mixing up a number and a matrix. The real proof is in the section “More precisely”.
- **A minimal polynomial with an eigenvalue missing.** Someone suggests $m_B = (\lambda - 2)^2$ for $B$, because “$3$ is simple anyway”. But $m_A$ always has all the zeros of $p_A$; $(B - 2I)^2 \ne 0$, since the element $(3{,}3)$ is equal to $1$.
- **Wrong sign for $2 \times 2$.** The constant term is $+\det A$, the linear term is $-\operatorname{tr} A$. Anyone who swaps the sign gets the wrong eigenvalues.

## Povzetek

- $p_A(\lambda) = \det(\lambda I - A)$ is monic, of degree $n$; its zeros are the eigenvalues. For $2 \times 2$: $\lambda^2 - (\operatorname{tr} A)\lambda + \det A$.
- Cayley-Hamilton: $p_A(A) = 0$. With it you lower powers ($A^k$ as a combination of $I, A, \ldots, A^{n-1}$) and express $A^{-1}$ if $\det A \ne 0$.
- Minimal polynomial $m_A$: monic, of lowest degree, $m_A(A) = 0$. It divides $p_A$ and has the same zeros.
- $A$ is diagonalisable exactly when $m_A$ has only simple zeros (and splits into linear factors).
- The same $p_A$ does not guarantee the same diagonalisability.

## Za izpit

You must be able to state:
- the definition of the characteristic polynomial $p_A(\lambda) = \det(\lambda I - A)$, why it is monic of degree $n$, and what algebraic multiplicity is;
- the Cayley-Hamilton theorem $p_A(A) = 0$, its proof with the adjugate, and why the “proof” with $\det(AI - A)$ is not valid;
- the definition of the minimal polynomial and the proofs that $m_A$ divides every polynomial $q$ with $q(A) = 0$ and that it has the same zeros as $p_A$;
- the criterion: $A$ is diagonalisable exactly when $m_A$ splits into distinct linear factors (with the idea of the proof in both directions);
- how to lower a power $A^k$ and express $A^{-1}$ with the Cayley-Hamilton theorem.

### Task 1

We are given the matrix
$$A = \begin{pmatrix} 2 & 1 & -1 \\ 1 & 2 & -1 \\ 1 & 1 & 0 \end{pmatrix}.$$
(a) Calculate $p_A$ and $m_A$ and find out whether $A$ is diagonalisable. (b) Express $A^{-1}$ without Gaussian elimination. (c) Calculate $A^5$ without multiplying matrices.

**Rešitev:**

1. Expanding $\det(\lambda I - A)$ gives $p_A(\lambda) = \lambda^3 - 4\lambda^2 + 5\lambda - 2$. Check: the coefficient of $\lambda^2$ is $-\operatorname{tr} A = -(2 + 2 + 0) = -4$, the constant term is $-\det A = -2$.
2. The zero $\lambda = 1$: $1 - 4 + 5 - 2 = 0$. Division by $\lambda - 1$ gives $\lambda^2 - 3\lambda + 2 = (\lambda - 1)(\lambda - 2)$, so $p_A = (\lambda - 1)^2(\lambda - 2)$.
3. The candidates for $m_A$ are $(\lambda - 1)(\lambda - 2)$ and $(\lambda - 1)^2(\lambda - 2)$.
4. $A - I = \begin{pmatrix} 1 & 1 & -1 \\ 1 & 1 & -1 \\ 1 & 1 & -1 \end{pmatrix}$ and $A - 2I = \begin{pmatrix} 0 & 1 & -1 \\ 1 & 0 & -1 \\ 1 & 1 & -2 \end{pmatrix}$. Every row of the product is the sum of the first and second rows of $A - 2I$ minus the third: $(0 + 1 - 1,\ 1 + 0 - 1,\ -1 - 1 + 2) = (0, 0, 0)$.
5. So $(A - I)(A - 2I) = 0$ and $m_A = (\lambda - 1)(\lambda - 2)$. The zeros are simple, so $A$ is diagonalisable, although $p_A$ has a double zero.
6. From $m_A(A) = 0$ it follows that $A^2 = 3A - 2I$. We rearrange: $A(3I - A) = 2I$, so $A^{-1} = \dfrac{1}{2}(3I - A) = \dfrac{1}{2}\begin{pmatrix} 1 & -1 & 1 \\ -1 & 1 & 1 \\ -1 & -1 & 3 \end{pmatrix}$.
7. We lower the powers: $A^3 = 3A^2 - 2A = 3(3A - 2I) - 2A = 7A - 6I$.
8. $A^4 = 7A^2 - 6A = 7(3A - 2I) - 6A = 15A - 14I$.
9. $A^5 = 15A^2 - 14A = 15(3A - 2I) - 14A = 31A - 30I$.
10. Answer: $p_A = (\lambda - 1)^2(\lambda - 2)$, $m_A = (\lambda - 1)(\lambda - 2)$, $A$ is diagonalisable, $A^{-1} = \frac{1}{2}(3I - A)$ and $A^5 = 31A - 30I = \begin{pmatrix} 32 & 31 & -31 \\ 31 & 32 & -31 \\ 31 & 31 & -30 \end{pmatrix}$. Because $m_A$ is of degree $2$, a combination of $A$ and $I$ is already enough; with $p_A$ you would also need $A^2$.

### Task 2

State precisely the definition of the minimal polynomial of a matrix $A$. Prove that $m_A$ divides every polynomial $q$ with $q(A) = 0$ and that every eigenvalue of the matrix $A$ is a zero of $m_A$. Then justify whether there exists a real matrix $A$ of size $3 \times 3$ with $A^3 = A$ that is not diagonalisable.

**Rešitev:**

1. Definition: $m_A$ is the monic polynomial of lowest degree for which $m_A(A) = 0$. It exists because by the Cayley-Hamilton theorem $p_A(A) = 0$.
2. Divisibility: let $q(A) = 0$. We divide with remainder: $q = s\,m_A + r$, where $r = 0$ or $\deg r < \deg m_A$.
3. We substitute $A$: $r(A) = q(A) - s(A)\,m_A(A) = 0$. If $r \ne 0$, we would divide it by its leading coefficient and get a monic polynomial of lower degree than $m_A$ that annihilates $A$. This contradicts minimality, so $r = 0$ and $m_A$ divides $q$.
4. Zeros: let $Av = \mu v$, $v \ne 0$. Then $A^k v = \mu^k v$ for every $k$, so $m_A(A)v = m_A(\mu)v$.
5. The left-hand side is $0$, because $m_A(A) = 0$. Since $v \ne 0$, we have $m_A(\mu) = 0$.
6. Application: from $A^3 = A$ it follows that $q(A) = 0$ for $q(\lambda) = \lambda^3 - \lambda = \lambda(\lambda - 1)(\lambda + 1)$.
7. By step 3 $m_A$ divides $q$. The polynomial $q$ has three distinct real zeros, so each of its divisors is a product of distinct linear factors.
8. Answer: no such matrix exists. The minimal polynomial $m_A$ splits into distinct linear factors, so by the criterion every matrix with $A^3 = A$ is diagonalisable; its eigenvalues are among the numbers $0$, $1$ and $-1$.

### Task 3

For a real number $b$ we are given the matrix
$$A_b = \begin{pmatrix} 1 & 0 & 1 \\ 0 & 1 & 2 \\ 0 & 0 & b \end{pmatrix}.$$
For every $b$ determine the minimal polynomial and justify for which $b$ the matrix $A_b$ is diagonalisable.

**Rešitev:**

1. The matrix is upper triangular, so $p_{A_b} = (\lambda - 1)^2(\lambda - b)$.
2. Case $b \ne 1$: the candidates for the minimal polynomial are $(\lambda - 1)(\lambda - b)$ and $(\lambda - 1)^2(\lambda - b)$.
3. In $A_b - I = \begin{pmatrix} 0 & 0 & 1 \\ 0 & 0 & 2 \\ 0 & 0 & b - 1 \end{pmatrix}$ only the third column is non-zero, whereas $A_b - bI = \begin{pmatrix} 1 - b & 0 & 1 \\ 0 & 1 - b & 2 \\ 0 & 0 & 0 \end{pmatrix}$ has a zero third row.
4. Every row of the product $(A_b - I)(A_b - bI)$ is a multiple of the third row of $A_b - bI$, so it is zero. Therefore $m_{A_b} = (\lambda - 1)(\lambda - b)$ and $A_b$ is diagonalisable.
5. Case $b = 1$: $p_{A_1} = (\lambda - 1)^3$, the candidates are $\lambda - 1$, $(\lambda - 1)^2$ and $(\lambda - 1)^3$.
6. $A_1 - I = \begin{pmatrix} 0 & 0 & 1 \\ 0 & 0 & 2 \\ 0 & 0 & 0 \end{pmatrix} \ne 0$, so $\lambda - 1$ drops out. By the same argument as in step 4 $(A_1 - I)^2 = 0$, because $A_1 - I$ has a zero third row.
7. So $m_{A_1} = (\lambda - 1)^2$; the zero is double and $A_1$ is not diagonalisable.
8. Answer: $A_b$ is diagonalisable exactly for $b \ne 1$, and then $m_{A_b} = (\lambda - 1)(\lambda - b)$; at $b = 1$ we have $m_{A_1} = (\lambda - 1)^2$. So the double zero $1$ in $p_{A_b}$ does not decide by itself.

## Drugače: Z analogijo

Imagine that $A - \mu I$ acts like a “filter” that removes from a vector everything belonging to the eigenvalue $\mu$.

For a diagonalisable matrix every vector is a sum of eigenvectors. Every filter $A - \mu I$ removes its own layer (the component for $\mu$) in one pass. When you have used every filter once, nothing is left. So $m_A = (\lambda - \mu_1)\cdots(\lambda - \mu_k)$.

For the matrix $B$ from Example 2 it is different, much like a coated tablet. The first pass through $B - 2I$ sends $e_2$ to $e_1$: it removes the coating, but the core remains. Only the second pass sends $e_1$ to $0$. That is why you need $(\lambda - 2)^2$. The exponent in $m_A$ tells you how long the longest such “chain of layers” is for a given eigenvalue.

The characteristic polynomial, on the other hand, only counts the layers, not how they are stacked. That is why it is the same for $B$ and $C$.

## Drugače: Bolj natančno

**Proof of the Cayley-Hamilton theorem.** Let $\operatorname{adj}(X)$ be the adjugate, for which $X \operatorname{adj}(X) = \det(X) I$. For $X = \lambda I - A$ the elements of $\operatorname{adj}(\lambda I - A)$ are polynomials of degree at most $n - 1$, so
$$\operatorname{adj}(\lambda I - A) = B_0 + B_1\lambda + \cdots + B_{n-1}\lambda^{n-1}$$
with constant matrices $B_i$. Let $p_A(\lambda) = \lambda^n + c_{n-1}\lambda^{n-1} + \cdots + c_0$. From $(\lambda I - A)\operatorname{adj}(\lambda I - A) = p_A(\lambda)I$ we compare coefficients:
$$-AB_0 = c_0 I,\quad B_{k-1} - AB_k = c_k I,\quad B_{n-1} = I.$$
We multiply the equation at $\lambda^k$ from the left by $A^k$ and add everything up. The left-hand side telescopes to $0$, the right-hand side is $p_A(A)$.

**The minimal polynomial divides every annihilating polynomial.** Let $q(A) = 0$. We divide: $q = s\,m_A + r$, $\deg r < \deg m_A$. Then $r(A) = q(A) - s(A)m_A(A) = 0$. Because $m_A$ is of lowest degree, $r = 0$.

**Criterion for diagonalisability.** If $m_A = (\lambda - \mu_1)\cdots(\lambda - \mu_k)$ with distinct $\mu_i$, then by the kernel lemma (for coprime polynomials) $V = \ker(A - \mu_1 I) \oplus \cdots \oplus \ker(A - \mu_k I)$, so there is a basis of eigenvectors. Conversely: if $A = PDP^{-1}$, the polynomial $\prod(\lambda - \mu_i)$ over the distinct diagonal elements annihilates $D$, and so also $A$; therefore $m_A$ divides it and has only simple zeros.

Over $\mathbb{R}$ it is also necessary that $m_A$ splits into linear factors: the rotation by $90^\circ$ has $m = \lambda^2 + 1$ and is not diagonalisable over $\mathbb{R}$, but it is over $\mathbb{C}$.

## Preveri se

? A doctor describes metabolism with a matrix $A$. A colleague says: “The minimal polynomial of this matrix is $(\lambda - 0.7)(\lambda - 0.4)$.” What is the colleague claiming?
- That $0.7$ and $0.4$ are the only numbers on the diagonal of the matrix $A$.
~ In a full matrix the diagonal does not determine the eigenvalues. The minimal polynomial is about which polynomial annihilates $A$.
+ That this is the monic polynomial of lowest degree that gives $m(A) = 0$.
- That this is a polynomial whose value at $\lambda = A$ is the determinant of $A$.
~ Substituting a matrix gives a matrix, not a number. For the minimal polynomial the result is the zero matrix.
> The minimal polynomial is the monic polynomial of lowest degree with $m_A(A) = 0$. Because it has simple zeros here, the model is diagonalisable.

? In what order do you find out whether a matrix with a double eigenvalue is diagonalisable?
- First check whether $p_A(A) = 0$, then calculate $p_A$.
~ $p_A(A) = 0$ always holds (Cayley-Hamilton), so this check tells you nothing.
+ Calculate $p_A$, factorise it, check the lowest candidate for $m_A$, draw the conclusion from the multiplicities of the zeros of $m_A$.
- Factorise $p_A$ and conclude at once from the double zero that it is not diagonalisable.
~ A double zero in $p_A$ is not enough: $\operatorname{diag}(2{,}2{,}3)$ has a double zero and is diagonal.
> $m_A$ is decisive. You get to it by factorising $p_A$ and checking the candidates from the lowest up.

? The matrix $C = \operatorname{diag}(2, 2, 3)$ has $m_C = (\lambda - 2)(\lambda - 3)$. What happens if we write $1$ instead of $0$ in position $(1{,}2)$?
- Nothing: the diagonal is the same, so $p$ and $m$ are the same.
~ $p$ does stay the same, but $m$ does not. The new element links $e_2$ with $e_1$.
- The eigenvalues change.
~ The matrix stays upper triangular, and the eigenvalues are still the elements of the diagonal.
+ $m$ becomes $(\lambda - 2)^2(\lambda - 3)$ and the matrix is no longer diagonalisable.
> This is the matrix $B$ from Example 2: $(B - 2I)(B - 3I) \ne 0$, so in $m_B$ the zero $2$ is double.

? What is the characteristic polynomial of the matrix $\begin{pmatrix} 1 & 2 \\ 3 & 0 \end{pmatrix}$?
- $\lambda^2 + \lambda - 6$
~ The linear term is minus the trace. The trace is $1$, so $-\lambda$.
+ $\lambda^2 - \lambda - 6$
- $\lambda^2 - \lambda + 6$
~ The constant term is $\det A = 0 - 6 = -6$; the product of the off-diagonal elements is subtracted.
> Trace $1$, determinant $1 \cdot 0 - 2 \cdot 3 = -6$, so $p = \lambda^2 - \lambda - 6 = (\lambda - 3)(\lambda + 2)$.

? A matrix $A$ has $p_A = \lambda^2 - 5\lambda + 6$. How is $A^3$ expressed?
- $25A - 30I$
~ You forgot the term $-6A$ from $A^3 = 5A^2 - 6A$.
- $125A - 216I$
~ We do not cube the coefficients; we lower the power step by step with $A^2 = 5A - 6I$.
+ $19A - 30I$
> $A^3 = 5A^2 - 6A = 5(5A - 6I) - 6A = 19A - 30I$.

:::simboli
A | square matrix
\lambda | variable of the polynomial (eigenvalue) | | | the zeros of the characteristic polynomial are the eigenvalues
p_A | characteristic polynomial of the matrix A | p_A(\lambda) = \det(\lambda I - A)
I | identity matrix
n | size of the matrix (degree of the polynomial)
c_0, c_k | coefficients of the characteristic polynomial | | | p_A(λ) = λⁿ + cₙ₋₁λⁿ⁻¹ + … + c₀
B, C | matrices from the example
B_0, B_1, B_k, B_{k-1}, B_{n-1} | matrix coefficients of the adjugate adj(λI − A) | | | in the proof of the Cayley-Hamilton theorem
M | matrix from the example
p_M | characteristic polynomial of the matrix M
m | minimal polynomial | | | divides p and has the same zeros
p | characteristic polynomial
D | matrix whose diagonalisability we are checking
p_D | characteristic polynomial of the matrix D | p_D(\lambda) = \lambda^2 - (\operatorname{tr} D)\lambda + \det D
m_D | minimal polynomial of the matrix D
b | real parameter in the matrix from the exam task
:::
