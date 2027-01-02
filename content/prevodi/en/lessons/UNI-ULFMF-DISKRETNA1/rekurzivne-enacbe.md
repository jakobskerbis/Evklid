---
izvirnik: afedaa7061e5
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A climatologist is making a simple model: every year the excess carbon in the atmosphere grows by the emissions, while the ocean and vegetation absorb a constant share of the excess each year. How much excess will there be in $20$ years? A gardener, meanwhile, is paving a narrow path of length $n$ with tiles of length $1$ and $2$. In how many ways can this be done?

In both cases we do not know a direct formula, but we do know a **rule for getting the next term from the previous ones**. This year's excess depends on last year's, and the number of tilings of a path of length $n$ depends on the numbers for $n - 1$ and $n - 2$. Such a relation is called a recurrence relation. Once you know how to solve it, you get an explicit formula with which you calculate the hundredth term without a hundred steps and see how fast the sequence grows. Recurrences are everywhere where a system changes in steps: in counting, in the analysis of algorithms, in population models and in digital filters.

## Razlaga

### 1. Trying a single $r^n$

For the tiling, let $t_n$ be the number of ways for a path of length $n$. The last tile has length $1$ (before it is a path of length $n - 1$) or length $2$ (before it is a path of length $n - 2$), so $t_n = t_{n-1} + t_{n-2}$, $t_1 = 1$, $t_2 = 2$. The sequence is $1, 2, 3, 5, 8, 13, \ldots$

Since the sequence grows approximately geometrically, it is tempting to try $t_n = r^n$ and look for the “right” $r$. Substitute: $r^n = r^{n-1} + r^{n-2}$; after dividing by $r^{n-2}$ we get $r^2 = r + 1$ and $r = \frac{1 \pm \sqrt5}{2}$. But neither of the sequences $r^n$ gives $t_1 = 1$ and $t_2 = 2$ at the same time, and with an extra factor $c\,r^n$ we can satisfy only one initial condition.

The mistake is in the assumption that the solution is **a single** geometric sequence. Solutions of a linear recurrence can be **added**: a sum of solutions is again a solution. The correct solution is a combination of both, $t_n = C_1 r_1^n + C_2 r_2^n$, and two constants are just enough for two initial conditions. We now justify this precisely.

### 2. Definitions and uniqueness

**Definition.** A **recurrence relation of order $k$** for a sequence $(a_n)$ expresses $a_n$ in terms of the $k$ previous terms: $a_n = F(n, a_{n-1}, \ldots, a_{n-k})$ for all $n \ge k$. It is **linear with constant coefficients** if

$$a_n = c_1a_{n-1} + c_2a_{n-2} + \cdots + c_ka_{n-k} + f(n),$$

with numbers $c_1, \ldots, c_k$, $c_k \ne 0$. If $f(n) = 0$ for all $n$, it is **homogeneous**, otherwise **non-homogeneous**.

**Theorem (uniqueness).** A recurrence relation of order $k$ and the initial values $a_0, \ldots, a_{k-1}$ determine the sequence uniquely.

**Proof.** By induction: the first $k$ terms are given; if the terms up to $a_{n-1}$ are determined, then $a_n = F(n, a_{n-1}, \ldots, a_{n-k})$ is determined. Therefore two sequences that agree in the first $k$ terms and satisfy the same recurrence are equal.

**Theorem (solution space).** The solutions of a homogeneous linear recurrence of order $k$ form a vector space of dimension $k$.

**Proof.** If $(a_n)$ and $(b_n)$ are solutions, then by linearity $(\lambda a_n + \mu b_n)$ is also a solution. The map that assigns to a solution its first $k$ terms is linear. It is surjective onto $\mathbb{R}^k$, because the recurrence continues any initial values into a solution, and by the uniqueness theorem it is injective; so it is an isomorphism and the dimension is $k$.

### 3. Homogeneous recurrences: the characteristic polynomial

**Definition.** The **characteristic polynomial** of the recurrence $a_n = c_1a_{n-1} + \cdots + c_ka_{n-k}$ is

$$p(r) = r^k - c_1r^{k-1} - \cdots - c_k.$$

**Lemma.** For $r \ne 0$, $a_n = r^n$ is a solution if and only if $p(r) = 0$.

**Proof.** Substitute and divide by $r^{n-k} \ne 0$: $r^k = c_1r^{k-1} + \cdots + c_k$, which is $p(r) = 0$.

**Theorem (distinct roots).** If $p$ has distinct roots $r_1, \ldots, r_k$, every solution has the form

$$a_n = C_1r_1^n + C_2r_2^n + \cdots + C_kr_k^n.$$

**Proof.** By the lemma and linearity these are solutions. The constants for given $a_0, \ldots, a_{k-1}$ are determined by a system with the Vandermonde matrix $(r_i^j)$, which is invertible for distinct $r_i$; so every initial state can be reached, and by uniqueness there are no other solutions.

**Theorem (multiple root).** If $r$ is a root of $p$ with multiplicity $m$, then $r^n, nr^n, \ldots, n^{m-1}r^n$ are solutions; together with the contributions of the other roots they give all the solutions.

**Proof for $m = 2$.** Let $q(x) = x^{n-k}p(x) = x^n - c_1x^{n-1} - \cdots - c_kx^{n-k}$. Since $r$ is a double root of $p$, it is also a root of $q$ and $q'$, so $rq'(r) = 0$. This is $nr^n - c_1(n-1)r^{n-1} - \cdots - c_k(n-k)r^{n-k} = 0$, which says precisely that $a_n = nr^n$ satisfies the recurrence.

Complex roots $\rho e^{\pm i\vartheta}$ of a real recurrence give the real solutions $\rho^n\cos n\vartheta$ and $\rho^n\sin n\vartheta$ (oscillation).

:::premisli
A recurrence has the characteristic polynomial $(r - 2)^2(r + 1)$. What is the form of the general solution, and which part dominates for large $n$?
---
$a_n = (C_1 + C_2n)2^n + C_3(-1)^n$. For large $n$, $C_2n2^n$ dominates (if $C_2 \ne 0$), because it grows faster than $2^n$, while the term $(-1)^n$ stays bounded.
:::

### 4. Non-homogeneous recurrences

**Theorem.** The general solution of a non-homogeneous linear recurrence is $a_n = a_n^{(h)} + a_n^{(p)}$, where $a_n^{(h)}$ is the general solution of the associated homogeneous recurrence and $a_n^{(p)}$ is one (particular) solution of the non-homogeneous one.

**Proof.** The difference of two solutions of the non-homogeneous equation satisfies the homogeneous one, because $f(n)$ cancels out.

**Trial solution** for $a_n^{(p)}$ when $f(n) = P(n)s^n$ with a polynomial $P$ of degree $d$: $a_n^{(p)} = n^mQ(n)s^n$, where $Q$ is a polynomial of degree $d$ with unknown coefficients, and $m$ is the multiplicity of the number $s$ as a root of $p$ ($m = 0$ if $s$ is not a root). The factor $n^m$ is needed because without it the trial solution already solves the homogeneous equation and the non-homogeneous equation cannot determine it (resonance).

For $f(n) = $ const. we have $s = 1$. For the first-order recurrence $a_{n+1} = qa_n + b$ with $q \ne 1$, a particular solution is the constant $a^* = b/(1 - q)$ (the **fixed point**), so $a_n = a^* + (a_0 - a^*)q^n$.

### 5. Generating functions

**Definition.** The **generating function** of a sequence $(a_n)_{n \ge 0}$ is the formal power series

$$A(x) = \sum_{n \ge 0} a_nx^n.$$

We calculate with series as with polynomials (addition, multiplication, division by a series with constant term $\ne 0$); convergence does not concern us. Basic expansions:

$$\frac{1}{1 - rx} = \sum_{n \ge 0} r^nx^n,$$

$$\frac{1}{(1 - x)^2} = \sum_{n \ge 0} (n + 1)x^n.$$

The first follows from $(1 - rx)\sum r^nx^n = 1$, the second by differentiating $\sum x^n = \frac{1}{1-x}$. Multiplying by $x$ shifts the sequence: $xA(x) = \sum a_{n-1}x^n$.

**Procedure.** (1) Multiply the recurrence by $x^n$ and sum over all $n$ for which it holds. (2) Express the sum in terms of $A(x)$ and the initial terms. (3) Write $A(x)$ as a rational function. (4) Decompose it into partial fractions. (5) Read off the coefficient of $x^n$.

Generating functions are also a counting tool: the coefficient of $x^n$ in $(1 + x + x^2 + \cdots)(1 + x^2 + x^4 + \cdots)$ is the number of ways to write $n$ as a sum of ones and twos, regardless of order.

:::premisli
What is the generating function of the sequence $a_n = 3^n$, and of the sequence $b_n = n + 1$? Why does the denominator $(1 - x)^2$ correspond to the double root $1$?
---
$A(x) = \frac{1}{1 - 3x}$ and $B(x) = \frac{1}{(1-x)^2}$. The sequence $b_n = (1 + n)\cdot 1^n$ is a solution of a recurrence with the double root $1$ ($b_n = 2b_{n-1} - b_{n-2}$), and its characteristic polynomial $(r - 1)^2$ appears in the denominator as $(1 - x)^2$: the root $r$ corresponds to the factor $1 - rx$.
:::

## Rešeni primeri

### Example 1 (easier)

In the carbon model the excess $a_n$ (in gigatonnes of carbon above the pre-industrial value) in year $n$ is given by $a_{n+1} = 0.98\,a_n + 10$: every year the ocean and vegetation absorb $2\,\%$ of the excess, and emissions add $10$ gigatonnes. The initial excess is $a_0 = 250$. Find an explicit formula, the excess after $20$ years and the year in which the excess first goes above $400$.

**Podatki:** $a_{n+1} = 0.98\,a_n + 10$, $a_0 = 250$; limit $400$
**Iščemo:** $a_n$, $a_{20}$, the smallest $n$ with $a_n > 400$

:::formula
$a^* = \dfrac{b}{1 - q}$, $a_n = a^* + (a_0 - a^*)q^n$
:::

**Rešitev:**

1. Fixed point: $a^* = 10/(1 - 0.98) = 10/0.02 = 500$. At this excess the absorption ($2\,\%$ of $500$) is exactly equal to the emissions.
2. The homogeneous part is $Cq^n$ with $q = 0.98$; from $a_0 = 250$ it follows that $C = 250 - 500 = -250$. So $a_n = 500 - 250 \cdot 0.98^n$.
3. After $20$ years: $0.98^{20} \approx 0.668$, so $a_{20} \approx 500 - 250 \cdot 0.668 \approx 333$.
4. $a_n > 400$ means $0.98^n < 0.4$, so $n > \ln 0.4/\ln 0.98 \approx 45.4$. Check: $a_{45} \approx 399.3$, $a_{46} \approx 401.3$.
5. Answer: $a_n = 500 - 250 \cdot 0.98^n$; after $20$ years the excess is about $333$ gigatonnes, and it goes above the limit of $400$ in year $46$. The excess approaches $500$; it does not grow without bound as long as the emissions are constant.

### Example 2

Find an explicit formula for the number of tilings $t_n$ of a path of length $n$ with tiles of length $1$ and $2$ from the introduction, and check that $t_{10} = 89$.

**Podatki:** $t_n = t_{n-1} + t_{n-2}$ for $n \ge 2$, $t_0 = 1$ (the empty path), $t_1 = 1$
**Iščemo:** an explicit formula for $t_n$, a check for $n = 10$

:::formula
$p(r) = r^2 - r - 1$, $t_n = C_1r_1^n + C_2r_2^n$
:::

**Rešitev:**

1. The initial value $t_0 = 1$ agrees with the recurrence: $t_2 = t_1 + t_0 = 2$. ✓
2. The roots: $r_{1{,}2} = \dfrac{1 \pm \sqrt5}{2}$, so $\varphi \approx 1.618$ and $\psi \approx -0.618$; they are distinct.
3. The conditions: $C_1 + C_2 = 1$ and $C_1\varphi + C_2\psi = 1$. From the first $C_2 = 1 - C_1$; substitute: $C_1(\varphi - \psi) = 1 - \psi$, $\varphi - \psi = \sqrt5$, $1 - \psi = \varphi$, so $C_1 = \varphi/\sqrt5$ and $C_2 = -\psi/\sqrt5$.
4. The formula: $t_n = \dfrac{\varphi^{n+1} - \psi^{n+1}}{\sqrt5}$ (this is Binet's formula, $t_n = F_{n+1}$).
5. Check with the recurrence: $1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89$ for $n = 0, \ldots, 10$. From the formula: $\varphi^{11}/\sqrt5 \approx 88.998$, $|\psi^{11}/\sqrt5| < 0.003$, and the difference $(\varphi^{11} - \psi^{11})/\sqrt5$ is exactly $89$. ✓
6. Answer: $t_n = (\varphi^{n+1} - \psi^{n+1})/\sqrt5$; since $|\psi| < 1$, $t_n$ is simply $\varphi^{n+1}/\sqrt5$ rounded to the nearest integer. The number of tilings grows like $1.618^n$.

### Example 3 (harder)

Solve the recurrence $a_n = 5a_{n-1} - 6a_{n-2} + 2^n$ for $n \ge 2$ with $a_0 = 0$, $a_1 = 1$. Check the result for $n = 2$ and $n = 3$.

**Podatki:** $a_n = 5a_{n-1} - 6a_{n-2} + 2^n$, $a_0 = 0$, $a_1 = 1$
**Iščemo:** an explicit formula for $a_n$

:::formula
$a_n = a_n^{(h)} + a_n^{(p)}$; $p(r) = r^2 - 5r + 6$; for $f(n) = 2^n$ and the simple root $2$: $a_n^{(p)} = Cn2^n$
:::

**Rešitev:**

1. Homogeneous part: $r^2 - 5r + 6 = (r - 2)(r - 3)$, so $a_n^{(h)} = \alpha 2^n + \beta 3^n$.
2. The right-hand side $2^n$ has $s = 2$, which is a simple root. The trial solution $C2^n$ would solve the homogeneous equation, so we take $a_n^{(p)} = Cn2^n$.
3. Substitute and divide by $2^{n-2}$: $4Cn = 10C(n-1) - 6C(n-2) + 4$, so $4Cn = 4Cn + 2C + 4$, which gives $C = -2$.
4. General solution: $a_n = \alpha 2^n + \beta 3^n - 2n2^n = \alpha 2^n + \beta 3^n - n2^{n+1}$.
5. Initial conditions: $a_0 = \alpha + \beta = 0$; $a_1 = 2\alpha + 3\beta - 4 = 1$, so $2\alpha + 3\beta = 5$. From the first $\alpha = -\beta$, so $\beta = 5$, $\alpha = -5$.
6. The formula: $a_n = 5 \cdot 3^n - 5 \cdot 2^n - n2^{n+1}$.
7. Check: from the recurrence $a_2 = 5 \cdot 1 - 0 + 4 = 9$, $a_3 = 5 \cdot 9 - 6 \cdot 1 + 8 = 47$; from the formula $a_2 = 45 - 20 - 16 = 9$ and $a_3 = 135 - 40 - 48 = 47$. ✓
8. Answer: $a_n = 5 \cdot 3^n - 5 \cdot 2^n - n2^{n+1}$; for large $n$, $5 \cdot 3^n$ dominates.

### Example 4: your turn

The Tower of Hanoi with $n$ discs needs at least $h_n$ moves, where $h_0 = 0$ and $h_n = 2h_{n-1} + 1$. Solve the recurrence with a generating function.

**Podatki:** $h_0 = 0$, $h_n = 2h_{n-1} + 1$ for $n \ge 1$
**Iščemo:** $H(x) = \sum h_nx^n$ and $h_n$

:::formula
$\sum_{n \ge 1} x^n = \dfrac{x}{1 - x}$, $\dfrac{1}{1 - rx} = \sum r^nx^n$
:::

**Rešitev:**

1. Multiply the recurrence by $x^n$ and sum for $n \ge 1$: $\sum_{n \ge 1} h_nx^n = 2x\sum_{n \ge 1} h_{n-1}x^{n-1} + \sum_{n \ge 1} x^n$.
2. The left-hand side is $H(x) - h_0 = H(x)$, the first sum on the right is $2xH(x)$, the second is $\frac{x}{1-x}$. So $H(x)(1 - 2x) = \frac{x}{1-x}$ and $H(x) = \dfrac{x}{(1 - x)(1 - 2x)}$.
3. Your turn: decompose $H(x)$ into partial fractions and read off $h_n$; check $h_3$.

:::premisli
What is $h_n$?
---
$\dfrac{x}{(1-x)(1-2x)} = \dfrac{1}{1-2x} - \dfrac{1}{1-x}$ (check: $\frac{(1-x) - (1-2x)}{(1-x)(1-2x)} = \frac{x}{(1-x)(1-2x)}$). The coefficient of $x^n$ is $h_n = 2^n - 1$. For $n = 3$: $7$ moves, which agrees with $0, 1, 3, 7$ from the recurrence.
:::

## Pogoste napake

- **A single geometric solution.** For a recurrence of order $k$ you need $k$ independent solutions and $k$ constants; with a single $Cr^n$ you cannot satisfy two initial conditions.
- **Using $r^n$ twice for a double root.** $C_1r^n + C_2r^n$ is just one solution with the constant $C_1 + C_2$. The second independent solution is $nr^n$.
- **Trial solution without the factor $n$ in the case of resonance.** If $s$ in $f(n) = s^n$ is a root of the characteristic polynomial, the trial solution $Cs^n$ gives $0 = s^n$, a contradiction. Multiply by $n^m$.
- **Constants from the general solution of the homogeneous equation.** Substitute the initial conditions only into the full solution $a_n^{(h)} + a_n^{(p)}$, otherwise the constants come out wrong.
- **Indices with generating functions.** If the recurrence holds from $n = 2$ onwards, sum from $n = 2$ and subtract the initial terms ($A(x) - a_0 - a_1x$); otherwise the initial conditions are lost.

## Povzetek

- Linear recurrence with constant coefficients of order $k$: $a_n = c_1a_{n-1} + \cdots + c_ka_{n-k} + f(n)$; $k$ initial values determine the sequence.
- Homogeneous: the roots of the characteristic polynomial $p(r) = r^k - c_1r^{k-1} - \cdots - c_k$ correspond to solutions $r^n$; a root of multiplicity $m$ gives $r^n, nr^n, \ldots, n^{m-1}r^n$.
- Non-homogeneous: $a_n = a_n^{(h)} + a_n^{(p)}$; trial solution $n^mQ(n)s^n$ for $f(n) = P(n)s^n$.
- First order: $a_{n+1} = qa_n + b$ has the fixed point $b/(1 - q)$ and $a_n = a^* + (a_0 - a^*)q^n$.
- Generating function $A(x) = \sum a_nx^n$: recurrence → rational function → partial fractions → coefficients; the root $r$ corresponds to the factor $1 - rx$.

## Za izpit

You must be able to state:

- the definition of a linear recurrence relation of order $k$ with constant coefficients (homogeneous, non-homogeneous) and the uniqueness theorem with its proof;
- that the solutions of a homogeneous recurrence form a vector space of dimension $k$;
- the theorem on the general solution for distinct roots and the proof that $nr^n$ is a solution for a double root;
- the structure of the solution of a non-homogeneous recurrence and the trial solution with resonance;
- the definition of a generating function, the expansions of $\frac{1}{1 - rx}$ and $\frac{1}{(1-x)^2}$, and the procedure for solving a recurrence with it.

### Task 1

A weather record for $n$ consecutive days has one of three labels for each day: sunny, cloudy or rainy. In a drought model two rainy days never follow one another. Let $w_n$ be the number of admissible records for $n$ days ($w_0 = 1$). (a) Derive a recurrence for $w_n$ and calculate $w_1$, $w_2$. (b) Solve the recurrence. (c) Write down the generating function $W(x)$. (d) What fraction of all records for $10$ days is admissible?

**Rešitev:**

1. (a) Look at the last day. If it is dry (sunny or cloudy, $2$ possibilities), it is preceded by any admissible record for $n - 1$ days. If it is rainy, the day before it must be dry ($2$ possibilities), and before that there is any admissible record for $n - 2$ days. So $w_n = 2w_{n-1} + 2w_{n-2}$ for $n \ge 2$.
2. $w_1 = 3$ (all three labels), $w_2 = 2 \cdot 3 + 2 \cdot 1 = 8$; check: of the $9$ pairs only “rainy, rainy” is forbidden. ✓
3. (b) $p(r) = r^2 - 2r - 2$, roots $r_{1{,}2} = 1 \pm \sqrt3$. $w_n = \alpha(1 + \sqrt3)^n + \beta(1 - \sqrt3)^n$.
4. From $w_0 = 1$: $\alpha + \beta = 1$. From $w_1 = 3$: $(\alpha + \beta) + \sqrt3(\alpha - \beta) = 3$, so $\alpha - \beta = 2/\sqrt3$. It follows that $\alpha = \dfrac{3 + 2\sqrt3}{6} \approx 1.077$, $\beta = \dfrac{3 - 2\sqrt3}{6} \approx -0.077$.
5. (c) From $W(x) - 2xW(x) - 2x^2W(x) = w_0 + (w_1 - 2w_0)x = 1 + x$ we get $W(x) = \dfrac{1 + x}{1 - 2x - 2x^2}$; the denominator is $(1 - r_1x)(1 - r_2x)$.
6. (d) With the recurrence: $1, 3, 8, 22, 60, 164$, then $448, 1224, 3344, 9136, 24\,960$, so $w_{10} = 24\,960$ (the formula gives the same). There are $3^{10} = 59\,049$ records in total, and the fraction is $24\,960/59\,049 \approx 0.423$.
7. Answer: $w_n = 2w_{n-1} + 2w_{n-2}$, $w_n = \frac{3 + 2\sqrt3}{6}(1 + \sqrt3)^n + \frac{3 - 2\sqrt3}{6}(1 - \sqrt3)^n$, $W(x) = \frac{1 + x}{1 - 2x - 2x^2}$; about $42\,\%$ of the records for $10$ days are admissible. The fraction falls towards $0$, because $1 + \sqrt3 \approx 2.73 < 3$.

### Task 2

State precisely the theorem on the general solution of a homogeneous linear recurrence of order $k$ whose characteristic polynomial has $k$ distinct roots, and prove it. Then prove that for a double root $r$ the sequence $nr^n$ is a solution, and justify whether $r^n$ and $nr^n$ are linearly independent solutions.

**Rešitev:**

1. Theorem: if $p(r) = r^k - c_1r^{k-1} - \cdots - c_k$ has distinct roots $r_1, \ldots, r_k$, every solution of $a_n = c_1a_{n-1} + \cdots + c_ka_{n-k}$ has the form $\sum C_ir_i^n$ with uniquely determined constants.
2. Each $r_i^n$ is a solution (substitute, divide by $r_i^{n-k}$, obtain $p(r_i) = 0$); by linearity every combination is also a solution.
3. For given $a_0, \ldots, a_{k-1}$ we solve the system $\sum_i C_ir_i^j = a_j$, $j = 0, \ldots, k-1$. Its matrix is a Vandermonde matrix with determinant $\prod_{i<l}(r_l - r_i) \ne 0$, so it has exactly one solution. By the uniqueness theorem the combination obtained is precisely the required sequence; there are no other solutions.
4. Double root: with $q(x) = x^{n-k}p(x)$ we have $q(r) = q'(r) = 0$. From $rq'(r) = 0$ it follows that $nr^n = \sum_{j=1}^{k} c_j(n - j)r^{n-j}$, which is the recurrence for $a_n = nr^n$.
5. Independence: from $\lambda r^n + \mu nr^n = 0$ for all $n$ it follows for $n = 0$ that $\lambda = 0$ and for $n = 1$ that $\mu r = 0$; since $r \ne 0$ ($c_k \ne 0$), we have $\mu = 0$. The solutions are independent.

### Task 3

Let $b_n$ be the number of ways to pay €$n$ with €$1$ and €$2$ coins if the order of the coins does not matter. Write down the generating function of the sequence $(b_n)$, decompose it into partial fractions and show that $b_n = \lfloor n/2 \rfloor + 1$.

**Rešitev:**

1. The number of twos $j$ and the number of ones $n - 2j$ determine the payment uniquely. The generating function: $B(x) = (1 + x + x^2 + \cdots)(1 + x^2 + x^4 + \cdots) = \dfrac{1}{(1 - x)(1 - x^2)} = \dfrac{1}{(1 - x)^2(1 + x)}$.
2. Set up: $\dfrac{1}{(1-x)^2(1+x)} = \dfrac{K}{1 - x} + \dfrac{L}{(1 - x)^2} + \dfrac{M}{1 + x}$, so $1 = K(1 - x)(1 + x) + L(1 + x) + M(1 - x)^2$.
3. For $x = 1$: $1 = 2L$, $L = \tfrac12$. For $x = -1$: $1 = 4M$, $M = \tfrac14$. For $x = 0$: $1 = K + \tfrac12 + \tfrac14$, $K = \tfrac14$.
4. The coefficient of $x^n$: $b_n = \tfrac14 + \tfrac12(n + 1) + \tfrac14(-1)^n = \dfrac{2n + 3 + (-1)^n}{4}$.
5. For even $n$: $b_n = \dfrac{2n + 4}{4} = \dfrac{n}{2} + 1$. For odd $n$: $b_n = \dfrac{2n + 2}{4} = \dfrac{n + 1}{2} = \left\lfloor \dfrac n2 \right\rfloor + 1$. ✓
6. Answer: $B(x) = \frac{1}{(1-x)^2(1+x)}$ and $b_n = \lfloor n/2 \rfloor + 1$; for example, you can pay €$5$ in $3$ ways ($5 \times 1$, $2 + 3 \times 1$, $2 \cdot 2 + 1$).

## Drugače: Na sliki

Tilings of a path of length $4$; every tiling ends with a tile $1$ or $2$:

:::risba skica
opis: Five tilings of a path of length 4 in two groups. On the left are three tilings that end with a tile 1: 1, 1, 1 and 1; 2, 1 and 1; 1, 2 and 1. Below them it says 3 = t₃. On the right are two tilings that end with a tile 2: 1, 1 and 2; 2 and 2. Below them it says 2 = t₂. The last tile is highlighted in every tiling.
območje: -0,5; 0,4 .. 10,5; 6,4
napis: 2; 5,8 | ends with tile 1 | sredina
pravokotnik: 0; 4,4 .. 1; 5,2
pravokotnik: 1; 4,4 .. 2; 5,2
pravokotnik: 2; 4,4 .. 3; 5,2
pravokotnik: 3; 4,4 .. 4; 5,2 | oranžna debelo
napis: 0,5; 4,8 | 1 | sredina
napis: 1,5; 4,8 | 1 | sredina
napis: 2,5; 4,8 | 1 | sredina
napis: 3,5; 4,8 | 1 | sredina
pravokotnik: 0; 3,2 .. 2; 4
pravokotnik: 2; 3,2 .. 3; 4
pravokotnik: 3; 3,2 .. 4; 4 | oranžna debelo
napis: 1; 3,6 | 2 | sredina
napis: 2,5; 3,6 | 1 | sredina
napis: 3,5; 3,6 | 1 | sredina
pravokotnik: 0; 2 .. 1; 2,8
pravokotnik: 1; 2 .. 3; 2,8
pravokotnik: 3; 2 .. 4; 2,8 | oranžna debelo
napis: 0,5; 2,4 | 1 | sredina
napis: 2; 2,4 | 2 | sredina
napis: 3,5; 2,4 | 1 | sredina
napis: 2; 1 | 3 = t_3 | sredina
napis: 8; 5,8 | ends with tile 2 | sredina
pravokotnik: 6; 4,4 .. 7; 5,2
pravokotnik: 7; 4,4 .. 8; 5,2
pravokotnik: 8; 4,4 .. 10; 5,2 | oranžna debelo
napis: 6,5; 4,8 | 1 | sredina
napis: 7,5; 4,8 | 1 | sredina
napis: 9; 4,8 | 2 | sredina
pravokotnik: 6; 3,2 .. 8; 4
pravokotnik: 8; 3,2 .. 10; 4 | oranžna debelo
napis: 7; 3,6 | 2 | sredina
napis: 9; 3,6 | 2 | sredina
napis: 8; 1 | 2 = t_2 | sredina
:::

In total $t_4 = 3 + 2 = 5$. The left group consists of all tilings of length $3$ with a tile $1$ added, the right group of all tilings of length $2$ with a tile $2$ added; no tiling is counted twice.

The carbon model from Example 1 as a journey towards the fixed point:

:::risba graf
opis: Graph of the excess aₙ = 500 − 250 · 0.98ⁿ for n from 0 to 60. The curve starts at 250 (n = 0), passes through approximately 333 at n = 20 and approximately 401 at n = 46, and approaches ever more slowly the dashed horizontal line at 500, which is the fixed point.
x: 0 .. 60 | 10 | n
y: 200 .. 550 | 50 | a_n
f: 500 - 250*0,98^x
črta: 0; 500 -> 60; 500 | črtkano siva
napis: 30; 500 | fixed point 500 | nad
točka: 0; 250 | 250 | pod desno
točka: 20; 333,1 | 333 | pod desno
točka: 46; 401,3 | 401 | pod desno
:::

The difference from $500$ is multiplied by $0.98$ every year, so the excess approaches the fixed point ever more slowly.

## Drugače: Uporaba v stroki

**Analysis of algorithms.** The running time of recursive programs is described by recurrences: a naive calculation of the Fibonacci numbers needs $T(n) = T(n-1) + T(n-2) + 1$ steps, which grows like $\varphi^n$; that is why programmers use a loop or memoisation. The Tower of Hanoi needs $2^n - 1$ moves.

**Digital filters.** A filter with the equation $y_n = 0.9\,y_{n-1} + 0.1\,x_n$ smooths measurements (for example temperatures from a weather station): the output is a first-order recurrence. The condition for the filter to be stable is that all the roots of the characteristic polynomial have absolute value less than $1$.

**Population and climate models.** Models of populations by age class (Leslie matrices) for fish or forests are systems of linear recurrences; the dominant root tells us the long-term growth or decline of the population. Simple models of the carbon cycle with several reservoirs (atmosphere, surface ocean and deep ocean) are also linear recurrences with several time constants.

**Finance.** Repaying a loan with a constant instalment is the recurrence $d_{n+1} = (1 + i)d_n - R$; the fixed point and the explicit formula give the instalment that repays the debt in a given number of years.

## Drugače: Korak za korakom s številkami

Solve $a_n = 4a_{n-1} - 4a_{n-2}$, $a_0 = 1$, $a_1 = 6$.

1. **Characteristic polynomial:** $r^2 - 4r + 4 = (r - 2)^2$, double root $2$.
2. **General solution:** $a_n = (C_1 + C_2n)2^n$.
3. **$n = 0$:** $C_1 = 1$.
4. **$n = 1$:** $(1 + C_2) \cdot 2 = 6$, so $C_2 = 2$.
5. **Rešitev:** $a_n = (1 + 2n)2^n$.
6. **Preizkus:** $a_2 = 4 \cdot 6 - 4 \cdot 1 = 20$ and $(1 + 4) \cdot 4 = 20$; $a_3 = 4 \cdot 20 - 4 \cdot 6 = 56$ and $(1 + 6) \cdot 8 = 56$. ✓

## Drugače: Bolj natančno

**Matrix form.** We write a recurrence of order $k$ as $\vec{u}_{n+1} = M\vec{u}_n$ with $\vec{u}_n = (a_{n+k-1}, \ldots, a_n)$ and the companion matrix $M$, whose characteristic polynomial is precisely $p$. The solution is $\vec{u}_n = M^n\vec{u}_0$; the eigenvalues of $M$ are the roots of $p$, and multiple roots correspond to Jordan blocks (hence the factors $n^j$).

**Complex roots.** The recurrence $a_n = a_{n-1} - a_{n-2}$ has the roots $e^{\pm i\pi/3}$, so its solutions are periodic with period $6$: for example $1, 1, 0, -1, -1, 0, 1, \ldots$

**Formal series.** A generating function is an element of the ring of formal power series $\mathbb{R}[[x]]$; a series is invertible if and only if its constant term is non-zero. That is why dividing by $1 - 2x - 2x^2$ in Task 1 is allowed regardless of convergence.

## Preveri se

? A programmer writes: “The number of function calls satisfies $k_n = k_{n-1} + k_{n-2} + 1$.” What kind of recurrence is this?
- A homogeneous linear recurrence of the second order.
~ The term $+1$ does not depend on the previous terms, so the recurrence is not homogeneous.
+ A non-homogeneous linear recurrence of the second order with constant coefficients.
- A non-linear recurrence, because it has a constant term.
~ A constant term does not spoil linearity; it would be non-linear if, for example, $k_{n-1}^2$ or $k_{n-1}k_{n-2}$ appeared.
> The coefficients of $k_{n-1}$ and $k_{n-2}$ are constant, and the term $f(n) = 1$ is non-zero: a non-homogeneous linear recurrence of order $2$.

? Arrange the solutions from slowest-growing to fastest-growing for large $n$: (A) $2^n$; (B) $n2^n$; (C) $\varphi^n$ with $\varphi \approx 1.618$; (D) $3^n$.
- A, C, B, D
~ $\varphi^n$ grows more slowly than $2^n$, because $\varphi < 2$.
+ C, A, B, D
- C, A, D, B
~ $n2^n/3^n = n(2/3)^n \to 0$, so $3^n$ overtakes $n2^n$.
> The base decides first: $\varphi < 2 < 3$. The factor $n$ with the same base speeds up the growth, but not enough to overtake a larger base.

? What happens to the solution of the recurrence $a_n = 5a_{n-1} - 6a_{n-2}$ if we change the initial values?
+ Only the constants in $\alpha 2^n + \beta 3^n$ change; the form stays the same.
- The roots of the characteristic polynomial change.
~ The characteristic polynomial depends only on the coefficients of the recurrence, not on the initial values.
- The solution may no longer exist.
~ By the uniqueness theorem there is exactly one solution for any initial values.
> The initial values determine only $\alpha$ and $\beta$; the roots $2$ and $3$ are a property of the recurrence. For special initial values $\beta = 0$ is possible, and the sequence then grows only like $2^n$.

? A sequence satisfies $a_n = a_{n-1} + 2a_{n-2}$ with $a_0 = 1$ and $a_1 = 1$. What is $a_5$?
- $11$
~ This is $a_4$: $1, 1, 3, 5, 11$. Start counting at $a_0$.
+ $21$
- $43$
~ This is $a_6$; the sequence is $1, 1, 3, 5, 11, 21, 43$.
> $a_2 = 1 + 2 = 3$, $a_3 = 3 + 2 = 5$, $a_4 = 5 + 6 = 11$, $a_5 = 11 + 10 = 21$.

? What is the coefficient of $x^4$ in the expansion of $\dfrac{1}{(1 - x)^2}$?
- $4$
~ The coefficient of $x^n$ is $n + 1$, not $n$: for $x^0$ it is already $1$.
- $1$
~ The coefficients of the expansion of $\frac{1}{1-x}$ are $1$; squaring the denominator gives increasing coefficients.
+ $5$
> $\frac{1}{(1-x)^2} = \sum (n + 1)x^n = 1 + 2x + 3x^2 + 4x^3 + 5x^4 + \cdots$, so the coefficient is $5$.

:::simboli
a | the sequence $(a_n)$ | | | $a^*$ is the fixed point $b/(1-q)$
a_n | the $n$-th term of the sequence | | | in Example 1 the excess carbon in Gt
a_{n-1}, a_{n-2}, a_{n-k} | previous terms of the sequence | | |
a_0, a_1 | initial values | | |
n | index of the term (step, year) | | |
q | coefficient of the first-order recurrence | | – | the share that remains
b | constant term of the first-order recurrence | | | emissions per year
c_1, c_2, c_k | coefficients of the recurrence | | |
k | order of the recurrence | | |
f | the non-homogeneous part (right-hand side) $f(n)$ | | | $a_n^{(h)}$ the homogeneous part, $a_n^{(p)}$ the particular part of the solution
p | the characteristic polynomial $p(r)$ | | | $p(r) = r^k - c_1r^{k-1} - \cdots - c_k$
r, r_1, r_2 | roots of the characteristic polynomial | | |
C, C_1, C_2 | constants of the general solution | | |
\alpha, \beta | constants of the general solution | | | in Example 3 those of $2^n$ and $3^n$
t_n | number of tilings of a path of length $n$ | t_n = t_{n-1} + t_{n-2} | |
\varphi | the golden ratio | \varphi = \frac{1 + \sqrt5}{2} | | approximately 1.618
\psi | the second root | \psi = \frac{1 - \sqrt5}{2} | | approximately −0.618
h_n | smallest number of moves for the Tower of Hanoi | h_n = 2h_{n-1} + 1 | |
A | the generating function $A(x)$ of the sequence $(a_n)$ | | | $A(x) = \sum a_nx^n$
H | the generating function $H(x)$ of the sequence $(h_n)$ | | |
x | the formal variable | | |
s | the base in the non-homogeneous part $P(n)s^n$ | | |
m | multiplicity of a root | | |
:::
