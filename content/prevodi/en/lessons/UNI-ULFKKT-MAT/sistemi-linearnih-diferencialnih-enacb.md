---
izvirnik: 644cc5c7d87b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

When an epoxy resin cures, substance A changes into an intermediate B, and this into a cross-linked product C. In the laboratory they measure when the amount of B is largest: after about $9.2$ minutes. Which step is faster, the first or the second? Surprisingly, this cannot be found from that time. If we swap the rate constants $k_1 = 0.20\,\mathrm{min^{-1}}$ and $k_2 = 0.050\,\mathrm{min^{-1}}$, the peak of B comes at exactly the same time, only four times lower.

A system of linear differential equations shows why. The concentrations of the three substances change simultaneously and affect one another, but when we write the system with a matrix, the eigenvalues break it up into independent exponential “modes”. From the lessons on first-order and second-order equations you know $y' = ky$ and the characteristic equation; from the lesson on determinants you can calculate $\det$. For this method you need only one more thing: a number $\lambda$ is an **eigenvalue** of the matrix $A$ if $\det(A - \lambda I) = 0$, and a non-zero solution $\vec{v}$ of the system $(A - \lambda I)\vec{v} = \vec{0}$ is the corresponding **eigenvector** ($A\vec{v} = \lambda\vec{v}$). The lesson Eigenvalues and eigenvectors treats them in more detail. Here we combine the two.

## Razlaga

**1. The picture first.** Draw the three concentration curves for A → B → C with the constants above and $a(0) = 1\,\mathrm{mol/L}$:

| $t$ [min] | $a$ | $b$ |
|---|---|---|
| $0$ | $1.00$ | $0.00$ |
| $5$ | $0.37$ | $0.55$ |
| $9.2$ | $0.16$ | $0.63$ |
| $20$ | $0.02$ | $0.47$ |

The curve $a$ falls exponentially. The curve $b$ rises, reaches a peak and slowly falls; $c = 1 - a - b$ rises in an S shape to $1$. The curve $b$ is the difference of two exponential functions: the fast $e^{-0.20t}$ and the slow $e^{-0.05t}$. These two “time modes” correspond to the eigenvalues of the system matrix, $-k_1$ and $-k_2$.

**2. Writing the system with a matrix.** The rate law for each substance:
$$\dot a = -k_1 a, \qquad \dot b = k_1 a - k_2 b, \qquad \dot c = k_2 b.$$
With $\vec{x} = (a, b, c)^T$ this is $\dot{\vec{x}} = A\vec{x}$ with
$$A = \begin{pmatrix} -k_1 & 0 & 0 \\ k_1 & -k_2 & 0 \\ 0 & k_2 & 0 \end{pmatrix}.$$

**Definition.** A **system of first-order linear differential equations with constant coefficients** is $\dot{\vec{x}} = A\vec{x} + \vec{f}(t)$, where $A$ is a real $n \times n$ matrix and $\vec{x}(t)$ an unknown vector function. If $\vec{f} = \vec{0}$, the system is **homogeneous**.

**Theorem (existence and uniqueness).** For every initial vector $\vec{x}(0) = \vec{x}_0$ the homogeneous system has exactly one solution, defined for all $t \in \mathbb{R}$. The solutions form a vector space of dimension $n$.

Linearity is the key: the sum of solutions and a multiple of a solution are again solutions (the **principle of superposition**). So it is enough to find $n$ linearly independent solutions.

**3. Trial solution with an eigenvector.** Following the example of $y' = ky$ we try $\vec{x}(t) = \vec{v}\,e^{\lambda t}$. We substitute: $\lambda\vec{v}e^{\lambda t} = A\vec{v}e^{\lambda t}$, so
$$A\vec{v} = \lambda\vec{v}.$$
The trial function is a solution if and only if $\lambda$ is an eigenvalue and $\vec{v}$ a corresponding eigenvector.

**Theorem.** If $A$ has $n$ linearly independent eigenvectors $\vec{v}_1, \ldots, \vec{v}_n$ with eigenvalues $\lambda_1, \ldots, \lambda_n$, the general solution is
$$\vec{x}(t) = C_1\vec{v}_1e^{\lambda_1t} + \cdots + C_n\vec{v}_ne^{\lambda_nt}.$$

**Proof.** Every term is a solution (above), and a sum of solutions is a solution. At $t = 0$ we have $\vec{x}(0) = C_1\vec{v}_1 + \cdots + C_n\vec{v}_n$. Since the $\vec{v}_i$ are a basis of the space $\mathbb{R}^n$, every $\vec{x}_0$ can be written in this way with uniquely determined $C_i$. By the uniqueness theorem this is the only solution with this initial condition, so the formula covers all solutions. $\square$

A sufficient condition: all the eigenvalues are different (eigenvectors of different eigenvalues are linearly independent).

*Procedure:* (1) characteristic polynomial $\det(A - \lambda I) = 0$; (2) eigenvectors; (3) general solution; (4) constants from $\vec{x}(0)$ by solving a linear system.

:::premisli
For A → B → C the eigenvalues are $-k_1$, $-k_2$ and $0$. What does the eigenvalue $0$ mean, and what is the corresponding eigenvector? Predict without calculating.
---
The eigenvalue $0$ gives the solution $\vec{v}e^{0 \cdot t}$, which does not change: a stationary state. When everything has been converted, the composition is $(0, 0, 1)$: it is all C. Indeed, $A(0, 0, 1)^T = \vec{0}$, because the last column of the matrix is zero. The eigenvalue $0$ always appears when the total amount is conserved (the sum of every column of the matrix is $0$).
:::

**4. Complex eigenvalues.** For a real $A$ they occur in pairs $\lambda = \alpha \pm i\beta$. Let $\vec{v} = \vec{p} + i\vec{q}$ be an eigenvector for $\alpha + i\beta$. By Euler's formula
$$\vec{v}e^{\lambda t} = e^{\alpha t}(\vec{p} + i\vec{q})(\cos\beta t + i\sin\beta t).$$
The real and imaginary parts are real solutions:
$$\vec{x}_1 = e^{\alpha t}(\vec{p}\cos\beta t - \vec{q}\sin\beta t),$$
$$\vec{x}_2 = e^{\alpha t}(\vec{p}\sin\beta t + \vec{q}\cos\beta t).$$
So the pair $\alpha \pm i\beta$ gives an oscillation with angular frequency $\beta$ and envelope $e^{\alpha t}$, as in a damped pendulum.

**5. A repeated eigenvalue without enough eigenvectors.** If $\lambda$ has algebraic multiplicity $2$ but only one eigenvector $\vec{v}$, the second solution is
$$\vec{x}_2 = e^{\lambda t}(\vec{v}\,t + \vec{w}), \qquad (A - \lambda I)\vec{w} = \vec{v}.$$
The vector $\vec{w}$ is a **generalised eigenvector**. The factor $t$ is the same as for a double root of the characteristic equation of second order, $(C_1 + C_2t)e^{\lambda t}$.

**6. A second-order equation as a system.** We write the equation $\ddot y + p\dot y + qy = 0$ with the new variables $x_1 = y$, $x_2 = \dot y$ as
$$\dot{\vec{x}} = \begin{pmatrix} 0 & 1 \\ -q & -p \end{pmatrix}\vec{x}.$$
The characteristic polynomial of this matrix is $\lambda^2 + p\lambda + q$, the same as for the second-order equation. So the two methods are two views of the same thing.

**7. Stability.** The solution decays to $\vec{0}$ for every initial condition if and only if all the eigenvalues have a negative real part. The eigenvalue with the largest real part (the slowest) determines how fast the system settles.

:::premisli
In the system A → B → C let $k_2 = 100\,k_1$. Predict what the curve $b(t)$ looks like after a short initial time and what follows from this for measuring the intermediate.
---
The term $e^{-k_2t}$ vanishes quickly, leaving $b \approx \frac{k_1}{k_2}a$: the amount of B is small all the time and follows A. This is the **steady-state approximation** ($\dot b \approx 0$). A rapidly decomposing intermediate is hard to detect, because its amount is only about $1\,\%$ of the amount of A.
:::

## Rešeni primeri

### Example 1: two real eigenvalues

Solve the initial value problem
$$\dot{\vec{x}} = \begin{pmatrix} 1 & 2 \\ 2 & 1 \end{pmatrix}\vec{x}, \qquad \vec{x}(0) = \begin{pmatrix} 3 \\ 1 \end{pmatrix}.$$

**Podatki:** the matrix $A$ with entries $1, 2, 2, 1$; $x_1(0) = 3$, $x_2(0) = 1$
**Iščemo:** $\vec{x}(t)$

:::formula
$\det(A - \lambda I) = 0$; $\quad \vec{x} = C_1\vec{v}_1e^{\lambda_1t} + C_2\vec{v}_2e^{\lambda_2t}$
:::

**Rešitev:**

1. $\det(A - \lambda I) = (1 - \lambda)^2 - 4 = 0$, so $1 - \lambda = \pm 2$: $\lambda_1 = 3$, $\lambda_2 = -1$.
2. For $\lambda_1 = 3$: $-2v_1 + 2v_2 = 0$, $\vec{v}_1 = (1, 1)^T$. For $\lambda_2 = -1$: $2v_1 + 2v_2 = 0$, $\vec{v}_2 = (1, -1)^T$.
3. Initial condition: $C_1 + C_2 = 3$ and $C_1 - C_2 = 1$, so $C_1 = 2$, $C_2 = 1$.
4. Answer: $x_1 = 2e^{3t} + e^{-t}$, $x_2 = 2e^{3t} - e^{-t}$. Check: $\dot x_1 = 6e^{3t} - e^{-t}$ and $x_1 + 2x_2 = 6e^{3t} - e^{-t}$. Since $\lambda_1 > 0$, the solution grows without bound along the direction $(1, 1)$.

### Example 2: damped oscillation of a beam

The vertical displacement of the end of a steel beam is described by $\ddot y + 2\dot y + 5y = 0$ (time in seconds, displacement in millimetres), with $y(0) = 1\,\mathrm{mm}$, $\dot y(0) = 0$. Write the equation as a system and solve it with eigenvectors.

**Podatki:** $p = 2\,\mathrm{s^{-1}}$, $q = 5\,\mathrm{s^{-2}}$, $y(0) = 1\,\mathrm{mm}$, $\dot y(0) = 0$
**Iščemo:** $y(t)$

:::formula
$A = \begin{pmatrix} 0 & 1 \\ -q & -p \end{pmatrix}$; for $\lambda = \alpha + i\beta$, $\vec{v} = \vec{p} + i\vec{q}$: $\vec{x}_1 = e^{\alpha t}(\vec{p}\cos\beta t - \vec{q}\sin\beta t)$, $\vec{x}_2 = e^{\alpha t}(\vec{p}\sin\beta t + \vec{q}\cos\beta t)$
:::

**Rešitev:**

1. $A = \begin{pmatrix} 0 & 1 \\ -5 & -2 \end{pmatrix}$, characteristic polynomial $\lambda^2 + 2\lambda + 5 = 0$, $\lambda = -1 \pm 2i$.
2. For $\lambda = -1 + 2i$ the first row of $(A - \lambda I)\vec{v} = \vec{0}$ gives $(1 - 2i)v_1 + v_2 = 0$; we choose $v_1 = 1$, $v_2 = -1 + 2i$. So $\vec{p} = (1, -1)^T$, $\vec{q} = (0, 2)^T$.
3. Real solutions: $\vec{x}_1 = e^{-t}(\cos 2t,\ -\cos 2t - 2\sin 2t)^T$, $\vec{x}_2 = e^{-t}(\sin 2t,\ -\sin 2t + 2\cos 2t)^T$.
4. At $t = 0$: $C_1(1, -1) + C_2(0, 2) = (1, 0)$, so $C_1 = 1$ and $-1 + 2C_2 = 0$, $C_2 = \frac{1}{2}$.
5. The first component is $y$: $y(t) = e^{-t}\left(\cos 2t + \tfrac{1}{2}\sin 2t\right)\,\mathrm{mm}$.
6. Answer: the beam oscillates with angular frequency $2\,\mathrm{s^{-1}}$ (period $\pi\,\mathrm{s}$), and the amplitude decays as $e^{-t}$. The method from the lesson on second-order equations gives the same result.

### Example 3: curing a resin

When a resin cures, A → B → C takes place with the constants $k_1 = 0.20\,\mathrm{min^{-1}}$ and $k_2 = 0.050\,\mathrm{min^{-1}}$; at the start $a(0) = 1.0\,\mathrm{mol/L}$, $b(0) = c(0) = 0$. Solve the system with eigenvectors, determine the time and size of the peak of $b$ and the composition after $10\,\mathrm{min}$. Show that swapping $k_1 \leftrightarrow k_2$ does not change the time of the peak.

**Podatki:** $k_1 = 0.20\,\mathrm{min^{-1}}$, $k_2 = 0.050\,\mathrm{min^{-1}}$, $a_0 = 1.0\,\mathrm{mol/L}$, $b_0 = c_0 = 0$, $t = 10\,\mathrm{min}$
**Iščemo:** $a(t)$, $b(t)$, $c(t)$; $t_{\max}$, $b_{\max}$; the composition at $10\,\mathrm{min}$

:::formula
$\dot{\vec{x}} = A\vec{x}$ with eigenvalues $-k_1$, $-k_2$, $0$; peak: $\dot b = 0$
:::

**Rešitev:**

1. The matrix is lower triangular, so the eigenvalues are on the diagonal: $-k_1$, $-k_2$, $0$. They are all different, so the matrix is diagonalisable.
2. Eigenvectors: for $-k_1$, from $k_1v_1 + (k_1 - k_2)v_2 = 0$ and $k_2v_2 + k_1v_3 = 0$ we get $\vec{v}_1 = (k_1 - k_2,\ -k_1,\ k_2)^T$; for $-k_2$: $\vec{v}_2 = (0, 1, -1)^T$; for $0$: $\vec{v}_3 = (0, 0, 1)^T$.
3. Initial condition $(a_0, 0, 0)$: the first component gives $C_1 = \frac{a_0}{k_1 - k_2}$; the second $-k_1C_1 + C_2 = 0$, so $C_2 = \frac{k_1a_0}{k_1 - k_2}$; the third $k_2C_1 - C_2 + C_3 = 0$, so $C_3 = a_0$.
4. Solution: $a = a_0e^{-k_1t}$, $b = \frac{k_1a_0}{k_1 - k_2}\left(e^{-k_2t} - e^{-k_1t}\right)$, $c = a_0 - a - b$ (the sum is conserved).
5. Peak: $\dot b = 0$ gives $k_2e^{-k_2t} = k_1e^{-k_1t}$, so $t_{\max} = \frac{\ln(k_1/k_2)}{k_1 - k_2} = \frac{\ln 4}{0.15}\,\mathrm{min} \approx 9.24\,\mathrm{min}$.
6. The expression is symmetric: swapping $k_1 \leftrightarrow k_2$ changes the sign of both the numerator and the denominator, so $t_{\max}$ stays the same. What does change is the factor $\frac{k_1}{k_1 - k_2}$ in front of the bracket, so the peak becomes lower by a factor of $k_2/k_1 = \frac{1}{4}$.
7. Value at the peak (with $\frac{k_1}{k_1 - k_2} = \frac{4}{3}$): $b_{\max} = \frac{4}{3}\left(e^{-0.4621} - e^{-1.8484}\right)\,\mathrm{mol/L} \approx 0.630\,\mathrm{mol/L}$.
8. At $10\,\mathrm{min}$: $a = e^{-2} \approx 0.135$, $b = \frac{4}{3}(e^{-0.5} - e^{-2}) \approx 0.628$, $c = 1 - a - b \approx 0.236\,\mathrm{mol/L}$ (with unrounded $a$ and $b$).
9. Answer: the peak of B is at $9.2\,\mathrm{min}$ with $0.63\,\mathrm{mol/L}$; at $10\,\mathrm{min}$ we have $a \approx 0.135$, $b \approx 0.628$ and $c \approx 0.236\,\mathrm{mol/L}$. With the constants swapped the peak would be at the same time but only $0.16\,\mathrm{mol/L}$, so to determine the constants we also need the height of the peak or the curve $a(t)$.

### Example 4: your turn

What if the constants are equal, $k_1 = k_2 = k$? The formula from Example 3 fails (division by zero). Solve the system for $a$ and $b$ with $a(0) = a_0$, $b(0) = 0$.

**Podatki:** $k_1 = k_2 = k$, $a(0) = a_0$, $b(0) = 0$
**Iščemo:** $b(t)$ and $t_{\max}$

:::formula
a double eigenvalue with one eigenvector: $\vec{x}_2 = e^{\lambda t}(\vec{v}\,t + \vec{w})$, $(A - \lambda I)\vec{w} = \vec{v}$
:::

**Rešitev:**

1. For $(a, b)$ we have $A = \begin{pmatrix} -k & 0 \\ k & -k \end{pmatrix}$, double eigenvalue $-k$. $A + kI = \begin{pmatrix} 0 & 0 \\ k & 0 \end{pmatrix}$ has a kernel spanned only by $\vec{v} = (0, 1)^T$: one eigenvector.
2. Generalised eigenvector: $(A + kI)\vec{w} = \vec{v}$ gives $kw_1 = 1$, $\vec{w} = (1/k, 0)^T$.
3. Finish it yourself: write down the general solution, determine the constants from the initial condition and find the peak.

:::premisli
What are $b(t)$ and $t_{\max}$?
---
$\vec{x} = C_1(0, 1)^Te^{-kt} + C_2e^{-kt}\left((0, 1)^Tt + (1/k, 0)^T\right)$. From $\vec{x}(0) = (a_0, 0)$: $C_2 = ka_0$, $C_1 = 0$. So $a = a_0e^{-kt}$, $b = a_0kt\,e^{-kt}$. The peak is where $\dot b = a_0k e^{-kt}(1 - kt) = 0$: $t_{\max} = 1/k$, $b_{\max} = a_0/e \approx 0.37\,a_0$. This is also the limit of the formula from Example 3 as $k_2 \to k_1$.
:::

## Pogoste napake

- **Eigenvalues without eigenvectors.** The solution is not $C_1e^{\lambda_1t} + C_2e^{\lambda_2t}$ for every component with the same constants. Each mode carries its own eigenvector, which tells us in what ratio the components change.
- **A complex solution as the final answer.** In a real problem, take the real and imaginary parts of one complex solution; you can leave out the other, conjugate eigenvalue, because it gives the same solutions.
- **Assuming that every matrix is diagonalisable.** For a double eigenvalue check how many eigenvectors there are (the rank of $A - \lambda I$). If there is only one, you need a term with the factor $t$, as in Example 4.
- **“The earlier the peak, the faster the first step.”** The time of the peak is symmetric in $k_1$ and $k_2$. What tells you which step is faster is the height of the peak and the course of $a(t)$.
- **Initial condition inserted before superposition.** You determine the constants only from the *general* solution; if you insert the condition into a single term, the solution will not satisfy all the components.

## Povzetek

- System $\dot{\vec{x}} = A\vec{x}$: exactly one solution for every $\vec{x}(0)$; the solutions form a space of dimension $n$.
- The trial function $\vec{v}e^{\lambda t}$ is a solution if and only if $A\vec{v} = \lambda\vec{v}$.
- Diagonalisable $A$: $\vec{x} = \sum C_i\vec{v}_ie^{\lambda_it}$; constants from $\vec{x}(0)$.
- $\lambda = \alpha \pm i\beta$: the real and imaginary parts of $\vec{v}e^{\lambda t}$, an oscillation with envelope $e^{\alpha t}$.
- Double $\lambda$ with one eigenvector: $e^{\lambda t}(\vec{v}t + \vec{w})$, $(A - \lambda I)\vec{w} = \vec{v}$.
- A → B → C: eigenvalues $-k_1$, $-k_2$, $0$; $t_{\max} = \ln(k_1/k_2)/(k_1 - k_2)$, symmetric in $k_1$, $k_2$.
- Stability: all $\operatorname{Re}\lambda < 0$.

## Za izpit

You need to be able to state:

- the definition of a system with constant coefficients and the existence and uniqueness theorem;
- why $\vec{v}e^{\lambda t}$ is a solution exactly when $A\vec{v} = \lambda\vec{v}$, and the proof of the theorem on the general solution;
- how you get two real solutions from a complex eigenvalue and why they are solutions;
- the solution with a double eigenvalue and a generalised eigenvector;
- the conversion of a second-order equation into a system and the equality of the characteristic polynomials;
- the solution of A → B → C, $t_{\max}$ and the steady-state approximation.

### Task 1

An intermediate B decomposes into two products: A → B ($k_1 = 0.30\,\mathrm{h^{-1}}$), B → C ($k_2 = 0.10\,\mathrm{h^{-1}}$) and B → D ($k_3 = 0.050\,\mathrm{h^{-1}}$). At the start there is only A with $a_0 = 1.0\,\mathrm{mol/L}$. (a) Write down the matrix of the system for $(a, b, c, d)$ and its eigenvalues. Is it diagonalisable? (b) Determine $b(t)$, and the time and size of the peak of B. (c) What are the final concentrations of C and D? (d) Calculate $c$ and $d$ after $10\,\mathrm{h}$.

**Rešitev:**

1. (a) $\dot a = -k_1a$, $\dot b = k_1a - (k_2 + k_3)b$, $\dot c = k_2b$, $\dot d = k_3b$. The matrix is lower triangular with diagonal $-k_1$, $-(k_2 + k_3)$, $0$, $0$; with $s = k_2 + k_3 = 0.15\,\mathrm{h^{-1}}$ the eigenvalues are $-0.30$; $-0.15$; $0$; $0$.
2. The eigenvalue $0$ is double; the columns for $c$ and $d$ are zero, so $(0, 0, 1, 0)^T$ and $(0, 0, 0, 1)^T$ are two independent eigenvectors. Together with the other two there are four: the matrix is diagonalisable.
3. (b) The equations for $a$ and $b$ are the same as for A → B → C with $k_2$ replaced by $s$: $b = \frac{k_1a_0}{k_1 - s}\left(e^{-st} - e^{-k_1t}\right) = 2\left(e^{-0.15t} - e^{-0.30t}\right)\,\mathrm{mol/L}$.
4. $t_{\max} = \frac{\ln(k_1/s)}{k_1 - s} = \frac{\ln 2}{0.15}\,\mathrm{h} \approx 4.62\,\mathrm{h}$; there $e^{-0.15t} = \frac{1}{2}$ and $e^{-0.30t} = \frac{1}{4}$, so $b_{\max} = 2\left(\frac{1}{2} - \frac{1}{4}\right) = 0.50\,\mathrm{mol/L}$.
5. (c) All of A is converted, and of B the fraction $k_2/s$ goes to C and the fraction $k_3/s$ to D, because $\dot c : \dot d = k_2 : k_3$ at all times. So $c_\infty = \frac{2}{3}\,\mathrm{mol/L} \approx 0.667$, $d_\infty = \frac{1}{3}\,\mathrm{mol/L} \approx 0.333$.
6. (d) From the same ratio: $c = \frac{k_2}{s}(a_0 - a - b)$, $d = \frac{k_3}{s}(a_0 - a - b)$.
7. At $10\,\mathrm{h}$: $a = e^{-3} \approx 0.0498$, $b = 2(e^{-1.5} - e^{-3}) \approx 0.347$, so $a_0 - a - b \approx 0.604$.
8. $c \approx \frac{2}{3} \cdot 0.6035 \approx 0.402\,\mathrm{mol/L}$, $d \approx \frac{1}{3} \cdot 0.6035 \approx 0.201\,\mathrm{mol/L}$.
9. Answer: eigenvalues $-0.30$; $-0.15$; $0$; $0$, the matrix is diagonalisable; the peak of B is at $4.6\,\mathrm{h}$ with $0.50\,\mathrm{mol/L}$; finally $c = 0.67$, $d = 0.33\,\mathrm{mol/L}$; after $10\,\mathrm{h}$ $c \approx 0.40$ and $d \approx 0.20\,\mathrm{mol/L}$.

### Task 2

State precisely and prove the theorem on the general solution of the system $\dot{\vec{x}} = A\vec{x}$ with a diagonalisable matrix. Then prove for a real matrix $A$: if $\vec{z}(t)$ is a complex solution, then $\operatorname{Re}\vec{z}$ and $\operatorname{Im}\vec{z}$ are real solutions.

**Rešitev:**

1. Theorem: if $A$ has linearly independent eigenvectors $\vec{v}_1, \ldots, \vec{v}_n$ for the eigenvalues $\lambda_i$, every solution has the form $\sum C_i\vec{v}_ie^{\lambda_it}$.
2. $\frac{\mathrm{d}}{\mathrm{d}t}(\vec{v}_ie^{\lambda_it}) = \lambda_i\vec{v}_ie^{\lambda_it} = A\vec{v}_ie^{\lambda_it}$, so every term is a solution; by linearity so is the sum.
3. For a given solution $\vec{x}$ we write $\vec{x}(0) = \sum C_i\vec{v}_i$ (basis). The function $\vec{y} = \sum C_i\vec{v}_ie^{\lambda_it}$ is a solution with the same initial condition; by uniqueness $\vec{x} = \vec{y}$.
4. Complex solution: $\vec{z} = \vec{u} + i\vec{w}$ with real $\vec{u}$, $\vec{w}$. From $\dot{\vec{z}} = A\vec{z}$ it follows that $\dot{\vec{u}} + i\dot{\vec{w}} = A\vec{u} + iA\vec{w}$.
5. Since $A$ is real, $A\vec{u}$ and $A\vec{w}$ are real. Equating the real and imaginary parts gives $\dot{\vec{u}} = A\vec{u}$ and $\dot{\vec{w}} = A\vec{w}$. For a complex matrix the conclusion does not hold.

### Task 3

Solve the initial value problem $\dot x_1 = 3x_1 + x_2$, $\dot x_2 = -x_1 + x_2$, $x_1(0) = 1$, $x_2(0) = 2$. Does the solution stay bounded?

**Rešitev:**

1. $\det\begin{pmatrix} 3 - \lambda & 1 \\ -1 & 1 - \lambda \end{pmatrix} = \lambda^2 - 4\lambda + 4 = (\lambda - 2)^2$: double $\lambda = 2$.
2. $A - 2I = \begin{pmatrix} 1 & 1 \\ -1 & -1 \end{pmatrix}$ has rank $1$: one eigenvector $\vec{v} = (1, -1)^T$.
3. Generalised eigenvector: $w_1 + w_2 = 1$, we choose $\vec{w} = (1, 0)^T$.
4. $\vec{x} = C_1\vec{v}e^{2t} + C_2e^{2t}(\vec{v}t + \vec{w})$. At $t = 0$: $(C_1 + C_2,\ -C_1) = (1, 2)$, so $C_1 = -2$, $C_2 = 3$.
5. $x_1 = (1 + 3t)e^{2t}$, $x_2 = (2 - 3t)e^{2t}$.
6. Check: $\dot x_1 = (5 + 6t)e^{2t}$ and $3x_1 + x_2 = (3 + 9t + 2 - 3t)e^{2t} = (5 + 6t)e^{2t}$.
7. Answer: $x_1 = (1 + 3t)e^{2t}$, $x_2 = (2 - 3t)e^{2t}$; since $\lambda = 2 > 0$, the solution is not bounded.

## Drugače: Z analogijo

Imagine a cascade of three tanks of water, where water flows from the first into the second and from the second into the third. The flow out of a tank is proportional to the height of the water in it. The first tank empties exponentially. The second fills at first, because more flows in than flows out, and then empties; its peak is where the inflow and outflow are equal. The third slowly fills until the end.

The eigenvalues are the “outflow constants” of the individual tanks, and the eigenvectors are the patterns in which the water is redistributed when only one outflow is active. A narrower outlet pipe on the second tank (smaller $k_2$) means that more water collects in it.

## Drugače: Uporaba v stroki

- **Radioactive chains.** The Bateman equations for $^{238}\mathrm{U} \to \ldots \to {}^{206}\mathrm{Pb}$ are a lower triangular system. When the first member is very long-lived, secular equilibrium is established (the activities of all the daughter nuclei are equal), which is used in dating rocks and in gamma spectrometry of building materials.
- **Pharmacokinetics.** The two-compartment model (blood and tissues) is a system of two equations; the concentration in the blood is a sum of two exponential functions. From the gradients of the two parts on a logarithmic graph, pharmacists determine the eigenvalues, and from them the transfer constants.
- **Chemical reactors.** In a cascade of stirred reactors, or for consecutive reactions in one reactor, the residence time is chosen right at $t_{\max}$ to get as much of the intermediate as possible.
- **Structures.** The vibration of a multi-storey building is a system of equations; the eigenvalues give the natural frequencies, and the eigenvectors the mode shapes, which the engineer compares with the frequencies of an earthquake.

## Drugače: Bolj natančno

**Matrix exponential.** The general solution is $\vec{x}(t) = e^{At}\vec{x}_0$, where $e^{At} = \sum_{k=0}^{\infty}\frac{(At)^k}{k!}$. For $A = PDP^{-1}$ we have $e^{At} = Pe^{Dt}P^{-1}$, and $e^{Dt}$ is diagonal with entries $e^{\lambda_it}$. For a non-diagonalisable $A$ we use the Jordan form; the blocks give terms $t^ke^{\lambda t}$.

**Non-homogeneous system.** For $\dot{\vec{x}} = A\vec{x} + \vec{f}(t)$ the solution is
$$\vec{x}(t) = e^{At}\vec{x}_0 + \int_0^t e^{A(t - s)}\vec{f}(s)\,\mathrm{d}s,$$
which is a generalisation of the integrating factor from first-order equations. Example: a constant inflow of substance A into a reactor.

**Phase portrait in the plane.** For a $2 \times 2$ matrix with trace $\tau$ and determinant $\Delta$: $\Delta < 0$ saddle; $\Delta > 0$ and $\tau^2 > 4\Delta$ node (stable for $\tau < 0$); $\tau^2 < 4\Delta$ spiral (stable for $\tau < 0$), for $\tau = 0$ centre. Example 1 is a saddle, Example 2 a stable spiral.

## Preveri se

? In the system for A → B → C, what does the eigenvector $(0, 1, -1)^T$ for the eigenvalue $-k_2$ mean?
- The equilibrium composition when everything has been converted.
~ Equilibrium is the eigenvector for the eigenvalue $0$, that is $(0, 0, 1)^T$.
+ The mode in which B is converted into C while there is no substance A.
- The direction in which the solution grows without bound.
~ The eigenvalue $-k_2$ is negative, so this mode decays and does not grow.
> In this mode $a = 0$, B decays as $e^{-k_2t}$ and C increases by the same amount (the sum of the components is $0$, so the amount is conserved).

? The matrices $A_1$, $A_2$, $A_3$ have the eigenvalues $\{-1, -5\}$, $\{-0.2, -8\}$ and $\{-2 \pm 3i\}$. Arrange the systems from the fastest to the slowest to settle.
- $A_2$, $A_3$, $A_1$
~ The slowest mode decides, not the fastest: for $A_2$ the term $e^{-0.2t}$ remains.
+ $A_3$, $A_1$, $A_2$
- $A_1$, $A_2$, $A_3$
~ The imaginary part means oscillation, not slower settling; the envelope is $e^{-2t}$.
> The rate of settling is determined by the largest real part: $-2$ ($A_3$), $-1$ ($A_1$), $-0.2$ ($A_2$).

? What happens to the peak of B in the system A → B → C if we greatly increase $k_2$ and leave $k_1$ unchanged?
- The peak moves to a later time and becomes higher.
~ Faster decomposition of B cannot increase its maximum amount.
+ The peak appears earlier and is lower, and B is almost proportional to $a$ all the time.
- The peak stays the same, because $t_{\max}$ is symmetric.
~ The symmetry holds for swapping $k_1 \leftrightarrow k_2$, not for changing one constant.
> For $k_2 \gg k_1$ the steady-state approximation $b \approx \frac{k_1}{k_2}a$ holds; $t_{\max} = \frac{\ln(k_1/k_2)}{k_1 - k_2}$ tends to $0$.

? What are the eigenvalues of the matrix $\begin{pmatrix} -3 & 1 \\ 1 & -3 \end{pmatrix}$?
- $-3$ and $-3$
~ These are the diagonal entries; the matrix is not triangular, so you cannot read the eigenvalues from the diagonal.
+ $-2$ and $-4$
- $2$ and $4$
~ The sign: from $(-3 - \lambda)^2 = 1$ it follows that $\lambda = -3 \pm 1$.
- $-3$ and $1$
~ These are the entries of the first row; you get the eigenvalues from $\det(A - \lambda I) = 0$.
> $(-3 - \lambda)^2 - 1 = 0$, $-3 - \lambda = \pm 1$, $\lambda \in \{-2, -4\}$.

? For A → B → C we have $k_1 = k_2 = 0.25\,\mathrm{min^{-1}}$. When is the amount of B largest?
- after $0\,\mathrm{min}$
~ At the start there is no B yet, $b(0) = 0$.
+ after $4.0\,\mathrm{min}$
- after $2.8\,\mathrm{min}$
~ This is the half-life $\ln 2/k$, not the time of the peak.
- after $8.0\,\mathrm{min}$
~ The peak is at $t = 1/k$, not $2/k$.
> With equal constants $b = a_0kt\,e^{-kt}$ and $t_{\max} = 1/k = 4.0\,\mathrm{min}$.

:::simboli
\vec{x} | vector of unknown functions | \dot{\vec{x}} = A\vec{x} | | e.g. $(a, b, c)$
\vec{x}_0 | initial vector | | | $\vec{x}(0)$
\vec{x}_1, \vec{x}_2 | real solutions | |
\vec{v}, \vec{v}_1, \vec{v}_2, \vec{v}_i, \vec{v}_n | eigenvectors | A\vec{v} = \lambda\vec{v} |
\vec{w} | generalised eigenvector | (A - \lambda I)\vec{w} = \vec{v} |
\vec{p}, \vec{q} | real and imaginary parts of the eigenvector | \vec{v} = \vec{p} + i\vec{q} |
\vec{f} | non-homogeneous part of the system | |
C_n | constant of the $n$-th term | |
e | Euler's number | | | $e \approx 2.718$
i | imaginary unit | | | $i^2 = -1$
A | matrix of the system | | | constant coefficients
\lambda | eigenvalue | \det(A - \lambda I) = 0 | | in kinetics $-k$
\lambda_1, \lambda_2, \lambda_i | eigenvalues | | 
I | identity matrix | |
C_1, C_2, C_i | constants of the general solution | | | determined by the initial condition
a, b, c | concentrations of substances A, B, C | | mol/L
a_0 | initial concentration of A | | mol/L
k_1, k_2, k | rate constants | | min^{-1}
k_3 | rate constant of B → D | | h^{-1}
s | the sum $k_2 + k_3$ | s = k_2 + k_3 | h^{-1}
d | concentration of substance D | | mol/L
t | time | | s | in kinetics min or h
t_{\max} | time of the peak concentration of B | t_{\max} = \frac{\ln(k_1/k_2)}{k_1 - k_2} | min
b_{\max} | maximum concentration of B | | mol/L
\alpha | real part of the eigenvalue | | | envelope $e^{\alpha t}$
\beta | imaginary part of the eigenvalue | | | angular frequency of the oscillation
y | displacement | | mm
p, q | coefficients of the second-order equation | |
x_1, x_2 | components of the solution | |
\tau | trace of the matrix | |
\Delta | determinant of the matrix | |
:::
