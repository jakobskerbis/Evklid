---
izvirnik: e121fe697362
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On the exhaust duct of a paint shop, a solvent vapour meter records two signals. The first channel responds equally to acetone and toluene; the second is slightly more sensitive to toluene. If the concentrations are $x$ (acetone) and $y$ (toluene) in grams per cubic metre, then

$$\begin{cases} x + y = s_1 \\ x + 1.01\,y = s_2 \end{cases}$$

On Monday the readings were $s_1 = 2.00$ and $s_2 = 2.01$, so $x = 1$ and $y = 1$. An hour later the first signal was the same and the second was $2.02$. Now the calculation says $x = 0$ and $y = 2$: the acetone is gone and there is twice as much toluene. The signal moved by only half a per cent.

The meter is not broken and the calculation is correct. Eliminating unknowns gives the solution, but not how far to trust it. With thousands of unknowns the question of speed is added. Speed is taken care of by **LU decomposition** and **iterative methods**, and the mystery is solved by the **condition number**.

## Razlaga

**1. From a balance to a matrix.** Three production halls are connected by ventilation ducts. Solvent evaporates in each of them. In the steady state, as much solvent flows out as comes in. We measure the flows in thousands of cubic metres per hour, the concentrations $c_1, c_2, c_3$ in milligrams per cubic metre and the sources in grams per hour. The balances of the three halls are:

$$\begin{cases} 4c_1 - c_2 = 160 \\ -2c_1 + 4.5c_2 - c_3 = 50 \\ -2c_2 + 4.5c_3 = 55 \end{cases}$$

The second row says: $4.5$ units of air flow out of hall 2, $2$ flow in from hall 1 and $1$ from hall 3. We arrange the coefficients in a matrix $A$ and the sources in the right-hand side $b$, and write the system as $Ax = b$. The number $a_{ij}$ is in row $i$ and column $j$.

*Preizkus:* what does $a_{13} = 0$ mean? No air flows directly from hall 3 to hall 1.

**2. A triangular system is easy.** If there are zeros below the diagonal, the last equation has one unknown. You calculate it and substitute upwards. This is **back substitution**. With a lower triangular matrix you start at the top (**forward substitution**). For $n$ unknowns you need about $n^2$ arithmetic operations.

*Preizkus:* which unknown do you get first with a lower triangular matrix? The first.

**3. To a triangle by elimination.** For the halls, we subtract $\ell_{21} = \frac{-2}{4} = -0.5$ times the first row from the second. The new second row is $(0,\ 4,\ -1)$. Then we subtract $\ell_{32} = \frac{-2}{4} = -0.5$ times the new second row from the third and get $(0,\ 0,\ 4)$. The number we divide by (here $4$ both times) is the **pivot**. What remains is an upper triangular matrix

$$U = \begin{pmatrix} 4 & -1 & 0 \\ 0 & 4 & -1 \\ 0 & 0 & 4 \end{pmatrix}$$

We store the multipliers in the places where they produced zeros, and write ones on the diagonal:

$$L = \begin{pmatrix} 1 & 0 & 0 \\ -0.5 & 1 & 0 \\ 0 & -0.5 & 1 \end{pmatrix}$$

Multiply $L$ and $U$: you get exactly the original matrix $A$. Multiplication by $L$ adds back what the elimination subtracted.

*Preizkus:* what is $a_{22}$ in the product? $-0.5 \cdot (-1) + 1 \cdot 4 = 4.5$.

**4. LU decomposition.**

**Definition.** An LU decomposition of a square matrix $A$ is a factorisation $A = LU$, where $L$ is a lower triangular matrix with ones on the diagonal and $U$ is an upper triangular matrix.

The system $Ax = b$ becomes $L(Ux) = b$. We solve it in two easy steps:

$$Ly = b, \qquad Ux = y$$

For the halls: $y_1 = 160$, $y_2 = 50 + 0.5 \cdot 160 = 130$, $y_3 = 55 + 0.5 \cdot 130 = 120$. From the bottom up it follows that $c_3 = \frac{120}{4} = 30$, $c_2 = \frac{130 + 30}{4} = 40$ and $c_1 = \frac{160 + 40}{4} = 50$ milligrams per cubic metre.

What have we gained? The decomposition costs about $\frac{2}{3}n^3$ operations, and each right-hand side after that only about $2n^2$ more. For a thousand unknowns this is around $670$ million compared with $2$ million.

*Preizkus:* the source in hall 2 increases. What do you calculate again? Only $y$ and $x$.

**5. When the decomposition exists.** Let $D_k$ be the determinant of the upper left block of size $k \times k$ (the leading principal minor).

**Theorem.** Let $A$ be an invertible matrix of size $n \times n$. An LU decomposition with ones on the diagonal of $L$ exists if and only if $D_k \ne 0$ for all $k = 1, \dots, n$. It is then unique.

**Proof.** *The condition is necessary.* If $A = LU$, the same relation holds for the upper left blocks. The determinant of a triangular matrix is the product of its diagonal, so $D_k = u_{11}u_{22}\cdots u_{kk}$. Since $A$ is invertible, no $u_{ii}$ is $0$, and therefore also $D_k \ne 0$.

*The condition is sufficient.* The first pivot is $D_1 = a_{11} \ne 0$. Suppose that the first $k - 1$ steps of the elimination have succeeded. Adding multiples of upper rows does not change the determinants $D_k$, so pivot number $k$ equals

$$u_{kk} = \frac{D_k}{D_{k-1}}$$

This is not zero, and the elimination continues to the end. The multipliers make up $L$.

*Uniqueness.* From $L_1U_1 = L_2U_2$ it follows that $L_2^{-1}L_1 = U_2U_1^{-1}$. The left-hand side is lower triangular with ones on the diagonal, the right-hand side is upper triangular. Both are therefore equal to the identity, and the two decompositions coincide. $\blacksquare$

*Preizkus:* does $\begin{pmatrix} 0 & 1 \\ 1 & 1 \end{pmatrix}$ have an LU decomposition? No, because $D_1 = 0$, although the matrix is invertible.

**6. Pivoting.** A zero pivot stops the calculation, while a very small one can quietly spoil it. Take the system $0.0001x + y = 1$ and $x + y = 2$ and calculate to three significant figures. The multiplier is $10\,000$. In the second row we are left with $-9999y = -9998$, rounded to $-10\,000y = -10\,000$, so $y = 1$. The first row then gives $x = 0$. But the true solution is close to $(1,\ 1)$!

The large multiplier is to blame: the data of the second row are lost in rounding. So before each step we move to the top the row that has the element with the largest absolute value in the column. This is **partial pivoting**; all the multipliers then have an absolute value of at most $1$. The row exchanges are recorded by a permutation matrix $P$, the identity with its rows reordered:

$$PA = LU$$

**Theorem.** For every invertible matrix $A$ there exists a permutation matrix $P$ such that $PA$ has an LU decomposition. The reason: if at some step there were only zeros in the column from the pivot position downwards, the determinant would be $0$ and $A$ would not be invertible.

:::premisli
In the system above, exchange the rows and calculate again to three significant figures. Why are the data not lost now?
---
The multiplier is $0.0001$. From the second row we subtract a very small multiple of the first: $0.9999y = 0.9998$, rounded to $y = 1$, then $x = 2 - 1 = 1$. A small multiplier barely alters the data.
:::

**7. How far you can trust the solution.** We measure the size of a vector by the largest absolute value of its components, $\lVert x\rVert = \max_i |x_i|$. The corresponding matrix norm is the largest sum of absolute values in a row:

$$\lVert A\rVert = \max_i \sum_{j=1}^{n} |a_{ij}|$$

They satisfy $\lVert Ax\rVert \le \lVert A\rVert\,\lVert x\rVert$.

**Definition.** The **condition number** of an invertible matrix is

$$\kappa(A) = \lVert A\rVert\,\lVert A^{-1}\rVert$$

**Theorem.** Let $A$ be invertible, $Ax = b$, $b \ne 0$ and $A(x + \delta x) = b + \delta b$. Then

$$\frac{\lVert\delta x\rVert}{\lVert x\rVert} \le \kappa(A)\,\frac{\lVert\delta b\rVert}{\lVert b\rVert}$$

**Proof.** We subtract the equations: $A\,\delta x = \delta b$, so $\delta x = A^{-1}\delta b$ and $\lVert\delta x\rVert \le \lVert A^{-1}\rVert\,\lVert\delta b\rVert$. From $b = Ax$ it follows that $\lVert b\rVert \le \lVert A\rVert\,\lVert x\rVert$, which gives $\frac{1}{\lVert x\rVert} \le \frac{\lVert A\rVert}{\lVert b\rVert}$. We multiply the inequalities. $\blacksquare$

Let us return to the paint shop. We have

$$A^{-1} = \begin{pmatrix} 101 & -100 \\ -100 & 100 \end{pmatrix}$$

so $\kappa(A) = 2.01 \cdot 201 = 404.01$. The relative change of the signal is $\frac{0.01}{2.01} \approx 0.005$, and the bound for the change of the result is about $404 \cdot 0.005 \approx 2$, that is, $200\,\%$. The actual change was $100\,\%$. The lines represented by the two equations are almost parallel, so a small shift makes the intersection slide a long way. Such a system is called **ill-conditioned**.

:::skica obcutljivost/signala
opis: Interactive diagram. The lines x + y = 2 and x + ay = second signal intersect at the true composition (1, 1). At the start a = 1.01 and the second signal is 2.01, the lines are almost parallel and the condition number is 404.01. The student changes the second signal: at 2.00 the intersection is (2, 0), at 2.02 it is (0, 2). Then the student increases a up to 3; the lines spread apart, the condition number falls to 8 and the intersection hardly moves.
:::

In the app, move the second signal by one thousandth: the lines appear not to move, but the intersection shifts by a tenth. Then increase $a$, the sensitivity of the second channel to toluene, and repeat the experiment. At $a = 2$, $\kappa(A)$ is only $9$, and the same thousandth moves the result by a thousandth.

*Preizkus:* would a more accurate computer help? No, the error is in the measurement. What helps is a channel that distinguishes the solvents better.

**8. Iterative methods.** In large models each equation has only a few non-zero coefficients; such a matrix is **sparse**. LU decomposition can fill in many of the zeros, so a large model sometimes runs out of memory. The other way is to keep improving an approximation, as in Newton's method. From equation $i$ we express unknown $i$ and substitute the old approximation on the right. This is the **Jacobi method**:

$$x_i^{(k+1)} = \frac{1}{a_{ii}}\Bigl(b_i - \sum_{j \ne i} a_{ij}x_j^{(k)}\Bigr)$$

The **Gauss–Seidel method** uses the same formula, except that it substitutes each new value as soon as it has it. For the halls, starting from $(0,\ 0,\ 0)$, we get the approximations in the table (J is Jacobi, GS is Gauss–Seidel, and the number is the step):

| step | $c_1$ | $c_2$ | $c_3$ |
|---|---|---|---|
| J 1 | $40.0$ | $11.1$ | $12.2$ |
| J 3 | $47.9$ | $33.9$ | $26.3$ |
| J 6 | $49.7$ | $39.6$ | $29.4$ |
| GS 1 | $40.0$ | $28.9$ | $25.1$ |
| GS 3 | $49.4$ | $39.5$ | $29.8$ |
| GS 6 | $50.0$ | $40.0$ | $30.0$ |

*Preizkus:* what is $c_2$ in the first Gauss–Seidel step? $\frac{50 + 2 \cdot 40 + 0}{4.5} \approx 28.9$, because we already use $c_1 = 40$.

**9. When the approximations converge.** A matrix is **strictly diagonally dominant** if in every row the absolute value of the diagonal element is greater than the sum of the absolute values of the others.

**Theorem.** If $A$ is strictly diagonally dominant, the system $Ax = b$ has exactly one solution, and the Jacobi and Gauss–Seidel methods converge to it from any initial approximation. The error $e_k = \lVert x^{(k)} - x\rVert$ satisfies $e_{k+1} \le q\,e_k$, where

$$q = \max_i \frac{1}{|a_{ii}|}\sum_{j \ne i}|a_{ij}| < 1$$

**Proof for the Jacobi method.** If $Az = 0$ and $|z_i|$ is the largest component, equation $i$ gives $|z_i| \le q\,|z_i|$, so $z = 0$. The system therefore has exactly one solution $x$. It satisfies the same formula with $x$ on both sides. We subtract the two formulas:

$$x_i^{(k+1)} - x_i = -\frac{1}{a_{ii}}\sum_{j \ne i}a_{ij}\bigl(x_j^{(k)} - x_j\bigr)$$

Each difference in the sum has an absolute value of at most $e_k$, so the left-hand side is at most $q\,e_k$. It follows that $e_k \le q^k e_0$, which tends to $0$. $\blacksquare$

We do not know the true solution, but we do know the difference between successive approximations $d = \lVert x^{(k+1)} - x^{(k)}\rVert$. Since $e_k \le e_{k+1} + d$, from $e_{k+1} \le q\,e_k$ we get a useful estimate

$$e_{k+1} \le \frac{q}{1-q}\,d$$

:::premisli
The halls have the ratios $\frac{1}{4}$, $\frac{3}{4.5}$ and $\frac{2}{4.5}$. What is $q$? If the last two approximations differ by $0.01$, is the error certainly below $0.01$?
---
The largest ratio is $q = \frac{3}{4.5} = \frac{2}{3}$. The estimate gives $\frac{q}{1-q} \cdot 0.01 = 2 \cdot 0.01 = 0.02$, so an error below $0.01$ is not guaranteed. A small change can also mean slow convergence.
:::

## Rešeni primeri

### Example 1: two batches from one decomposition

A foundry adds two master alloys to aluminium, that is, alloys with a high content of the additive. One kilogram of master alloy A contains $100\,\mathrm{g}$ of magnesium and $200\,\mathrm{g}$ of copper; one kilogram of master alloy B contains $150\,\mathrm{g}$ of magnesium and $550\,\mathrm{g}$ of copper. The first batch (one filling of the melting furnace) needs $650\,\mathrm{g}$ of magnesium and $2050\,\mathrm{g}$ of copper, the second $600\,\mathrm{g}$ and $1700\,\mathrm{g}$. How many kilograms of each master alloy go into each batch?

**Podatki:** in units of $50\,\mathrm{g}$: $A = \begin{pmatrix} 2 & 3 \\ 4 & 11 \end{pmatrix}$, first right-hand side $(13,\ 41)$, second $(12,\ 34)$
**Iščemo:** the masses $x_1$ (A) and $x_2$ (B) in kilograms for both batches

:::formula
$A = LU$, then $Ly = b$ and $Ux = y$
:::

**Rešitev:**

1. Multiplier $\ell_{21} = \frac{4}{2} = 2$, new element $u_{22} = 11 - 2 \cdot 3 = 5$. Therefore $L = \begin{pmatrix} 1 & 0 \\ 2 & 1 \end{pmatrix}$ and $U = \begin{pmatrix} 2 & 3 \\ 0 & 5 \end{pmatrix}$.
2. First batch, downwards: $y_1 = 13$, $y_2 = 41 - 2 \cdot 13 = 15$. Upwards: $x_2 = \frac{15}{5} = 3$, $x_1 = \frac{13 - 3 \cdot 3}{2} = 2$.
3. The second batch uses the same matrices: $y_1 = 12$, $y_2 = 34 - 2 \cdot 12 = 10$, $x_2 = \frac{10}{5} = 2$, $x_1 = \frac{12 - 3 \cdot 2}{2} = 3$.
4. Check of the first batch for copper: $4 \cdot 2 + 11 \cdot 3 = 41$.
5. Answer: the first batch needs $2\,\mathrm{kg}$ of master alloy A and $3\,\mathrm{kg}$ of B, the second $3\,\mathrm{kg}$ of A and $2\,\mathrm{kg}$ of B.

### Example 2: temperature in a supporting plate

In a model of a thin steel plate, the steady-state temperature of an interior grid point is the mean of its four neighbours. Point 1 has boundary neighbours at $100$, $50$ and $50\,\mathrm{°C}$, and point 2 at $50$, $50$ and $0\,\mathrm{°C}$; the fourth neighbour of each is the other interior point. Starting from $(0,\ 0)$, carry out three steps of the Jacobi method and two steps of the Gauss–Seidel method. Estimate the error of the third Jacobi approximation.

**Podatki:** $4T_1 - T_2 = 200$, $-T_1 + 4T_2 = 100$, start $T_1 = T_2 = 0$ (in $\mathrm{°C}$)
**Iščemo:** the approximations and the error estimate $e_3$

:::formula
$T_1 = \frac{200 + T_2}{4}$, $T_2 = \frac{100 + T_1}{4}$, estimate $e_{k+1} \le \frac{q}{1-q}\,d$
:::

**Rešitev:**

1. Convergence is guaranteed, because $4 > 1$ in both rows; $q = \frac{1}{4}$.
2. Jacobi, first step: $T_1 = \frac{200}{4} = 50$, $T_2 = \frac{100}{4} = 25$.
3. Second step from the pair $(50,\ 25)$: $T_1 = \frac{225}{4} = 56.25$, $T_2 = \frac{150}{4} = 37.5$.
4. Third step: $T_1 = \frac{237.5}{4} = 59.375$, $T_2 = \frac{156.25}{4} = 39.0625$.
5. The last change is $d = 3.125$. Since $\frac{q}{1-q} = \frac{1}{3}$, we have $e_3 \le \frac{3.125}{3} \approx 1.04$.
6. Gauss–Seidel is more accurate after only two steps: $T_1 = 50$, $T_2 = \frac{100 + 50}{4} = 37.5$, then $T_1 = \frac{237.5}{4} = 59.375$, $T_2 = \frac{159.375}{4} \approx 39.84$.
7. The true solution is $T_1 = 60$, $T_2 = 40$. The error of the Jacobi approximation is $40 - 39.0625 = 0.9375$, which is indeed below the estimate.
8. Answer: about $59.4\,\mathrm{°C}$ and $39.1\,\mathrm{°C}$, with an error of at most $1.04\,\mathrm{°C}$.

### Example 3: a circuit with two sources (exam level)

In a DC circuit the current $I_1$ flows through a $4\,\Omega$ resistor and splits at a node into $I_2$ through a $2\,\Omega$ resistor and $I_3$ through a $4\,\Omega$ resistor. Kirchhoff's laws (the sum of currents at a node, the sum of voltages around a loop) give the system below. (a) Find the decomposition $PA = LU$ with partial pivoting. (b) Calculate the currents. (c) The second source is switched off (the third right-hand side is $0$). Calculate the currents without decomposing again. (d) Calculate $\det A$ and say whether the decomposition would also exist without row exchanges.

$$\begin{cases} I_1 - I_2 - I_3 = 0 \\ 4I_1 + 2I_2 = 24 \\ -2I_2 + 4I_3 = 8 \end{cases}$$

**Podatki:** $A = \begin{pmatrix} 1 & -1 & -1 \\ 4 & 2 & 0 \\ 0 & -2 & 4 \end{pmatrix}$, $b = (0,\ 24,\ 8)$, then $b' = (0,\ 24,\ 0)$; currents in amperes, voltages in volts
**Iščemo:** $P$, $L$, $U$, the currents in both cases and $\det A$

:::formula
$PA = LU$, $Ly = Pb$, $Ux = y$; $\det A = (-1)^s\,u_{11}u_{22}u_{33}$, where $s$ is the number of row exchanges
:::

**Rešitev:**

1. The largest element in the first column is $4$, so we exchange the first and second rows. The multiplier for the row $(1,\ -1,\ -1)$ is $\frac{1}{4}$, which leaves $(0,\ -1.5,\ -1)$. The row $(0,\ -2,\ 4)$ has the multiplier $0$.
2. In the second column we compare $1.5$ and $2$. The larger is $2$, so we exchange the second and third rows, **together with the multipliers already stored**. The new multiplier is $\frac{-1.5}{-2} = 0.75$ and the last pivot is $-1 - 0.75 \cdot 4 = -4$.
3. The order of the rows is now 2, 3, 1. We get

$$L = \begin{pmatrix} 1 & 0 & 0 \\ 0 & 1 & 0 \\ 0.25 & 0.75 & 1 \end{pmatrix}$$

$$U = \begin{pmatrix} 4 & 2 & 0 \\ 0 & -2 & 4 \\ 0 & 0 & -4 \end{pmatrix}$$

4. (b) We reorder the right-hand side in the same way: $Pb = (24,\ 8,\ 0)$. Downwards: $y_1 = 24$, $y_2 = 8$, $y_3 = -0.25 \cdot 24 - 0.75 \cdot 8$, so $y_3 = -12$.
5. Upwards: $I_3 = \frac{-12}{-4} = 3$, $I_2 = \frac{8 - 4 \cdot 3}{-2} = 2$, $I_1 = \frac{24 - 2 \cdot 2}{4} = 5$. Check at the node: $5 - 2 - 3 = 0$.
6. (c) $Pb' = (24,\ 0,\ 0)$, so $y_3 = -0.25 \cdot 24 = -6$. It follows that $I_3 = \frac{-6}{-4} = 1.5$, $I_2 = \frac{0 - 4 \cdot 1.5}{-2} = 3$, $I_1 = \frac{24 - 2 \cdot 3}{4} = 4.5$.
7. (d) There are two row exchanges, so $\det A = 4 \cdot (-2) \cdot (-4) = 32$. The leading principal minors of the original matrix are $D_1 = 1$, $D_2 = 1 \cdot 2 - (-1) \cdot 4 = 6$ and $D_3 = 32$. None of them is $0$, so the decomposition also exists without row exchanges.
8. Answer: the currents are $5$, $2$ and $3\,\mathrm{A}$, and without the second source $4.5$; $3$ and $1.5\,\mathrm{A}$.

### Example 4: your turn

A financial analyst wants to replicate the payoff of a third investment with two others. In the favourable scenario one unit of the first investment pays $2$ euros and one unit of the second $1$ euro; in the unfavourable one they pay $2$ and $1.1$ euros. The target payoffs are known with a relative error of at most $0.1\,\%$. How large can the relative error of the calculated quantities be?

**Podatki:** $A = \begin{pmatrix} 2 & 1 \\ 2 & 1.1 \end{pmatrix}$, $\frac{\lVert\delta b\rVert}{\lVert b\rVert} \le 0.001$
**Iščemo:** an upper bound for $\frac{\lVert\delta x\rVert}{\lVert x\rVert}$

:::formula
$\kappa(A) = \lVert A\rVert\,\lVert A^{-1}\rVert$; the relative error of the solution is at most $\kappa(A)$ times the relative error of the data
:::

**Rešitev:**

1. $\det A = 2 \cdot 1.1 - 1 \cdot 2 = 0.2$, so $A^{-1} = \begin{pmatrix} 5.5 & -5 \\ -10 & 10 \end{pmatrix}$.
2. The sums of absolute values in the rows of $A$ are $3$ and $3.1$. Do the last two steps yourself.

:::premisli
Calculate $\lVert A^{-1}\rVert$ and $\kappa(A)$ and write an answer to the analyst.
---
$\lVert A^{-1}\rVert = 10 + 10 = 20$, so $\kappa(A) = 3.1 \cdot 20 = 62$. The error is at most $62 \cdot 0.1\,\% = 6.2\,\%$. The two investments pay out too similarly.
:::

## Pogoste napake

- **“I invert the matrix and multiply by the right-hand side.”** The formula $x = A^{-1}b$ is correct, but the inverse costs about three times as much as the decomposition and usually introduces more error. Decompose and substitute twice.
- **Exchanging rows without the right-hand side.** After pivoting, some people solve $Ly = b$ instead of $Ly = Pb$ and get the solution of a different system. The exchange applies to $A$, the stored multipliers and $b$.
- **Sign of the multiplier in $L$.** If you think of it as “adding the row times $-2$”, you write $-2$ in $L$. What belongs in $L$ is the number whose multiple you **subtracted**, that is, $2$. Check: the product $LU$ must give back $A$.
- **“A small residual means a small error.”** In the paint shop's Monday system the approximation $(0,\ 2)$ misses the right-hand side by only $0.01$, but the true solution is $(1,\ 1)$. Between the residual and the error stands $\kappa(A)$.
- **“Without diagonal dominance the method diverges.”** The condition is sufficient, not necessary; the method may still converge.

## Povzetek

- **LU decomposition** is the factorisation $A = LU$: $L$ stores the multipliers of the elimination and has ones on the diagonal, $U$ is upper triangular.
- We solve the system with two substitutions:

$$Ly = b, \qquad Ux = y$$

- The decomposition costs around $\frac{2}{3}n^3$ operations, a new right-hand side around $2n^2$.
- For invertible $A$ a decomposition without row exchanges exists if and only if all the leading principal minors satisfy $D_k \ne 0$.
- **Partial pivoting** puts the largest element of the column at the top and gives $PA = LU$; it always succeeds for an invertible matrix.
- The **condition number** $\kappa(A) = \lVert A\rVert\,\lVert A^{-1}\rVert$ tells us by what factor the relative error of the data can be amplified.
- The **Jacobi** method substitutes old values, the **Gauss–Seidel** method substitutes new ones as it goes.
- For a strictly diagonally dominant matrix both converge from any starting point; at each step the error is multiplied by at most $q < 1$.

## Za izpit

You must be able to state:

- the definition of the LU decomposition and how to solve a system with it, together with the number of operations;
- the theorem on the existence and uniqueness of the LU decomposition, with proof;
- why and how we use partial pivoting, and what $PA = LU$ means;
- the definition of the condition number and the proof of the estimate $\frac{\lVert\delta x\rVert}{\lVert x\rVert} \le \kappa(A)\frac{\lVert\delta b\rVert}{\lVert b\rVert}$;
- the formulas of the Jacobi and Gauss–Seidel methods;
- the theorem on convergence under strict diagonal dominance with the proof for the Jacobi method, and the error estimate with $\frac{q}{1-q}$.

### Task 1

Three machine parts in a row are connected by springs of stiffness $1\,\mathrm{kN/mm}$, and each is connected to the frame by its own spring: $3$, $2$ and $3\,\mathrm{kN/mm}$. Forces of $2$, $4$ and $10\,\mathrm{kN}$ act on them. The displacements $x_1, x_2, x_3$ in millimetres satisfy the system with the matrix $A = \begin{pmatrix} 4 & -1 & 0 \\ -1 & 4 & -1 \\ 0 & -1 & 4 \end{pmatrix}$ and the right-hand side $b = (2,\ 4,\ 10)$. (a) Find the LU decomposition and the displacements. (b) Carry out two steps of the Gauss–Seidel method starting from $(0,\ 0,\ 0)$. (c) Justify that the Jacobi method converges. Derive the estimate $e_k \le \frac{q^k}{1-q}\lVert x^{(1)} - x^{(0)}\rVert$ and use it to determine the number of steps that guarantees an error below $10^{-3}\,\mathrm{mm}$ when starting from zero.

**Rešitev:**

1. (a) $\ell_{21} = -\frac{1}{4}$ and $u_{22} = 4 - \frac{1}{4} = \frac{15}{4}$. Then $\ell_{32} = \frac{-1}{15/4} = -\frac{4}{15}$ and $u_{33} = 4 - \frac{4}{15} = \frac{56}{15}$.
2. $\ell_{31} = 0$; above the diagonal of $U$, $-1$ and $-1$ remain.
3. Downwards: $y_1 = 2$, $y_2 = 4 + \frac{1}{4} \cdot 2 = 4.5$, $y_3 = 10 + \frac{4}{15} \cdot 4.5 = 11.2$.
4. Upwards: $x_3 = 11.2 \cdot \frac{15}{56} = 3$, $x_2 = (4.5 + 3) \cdot \frac{4}{15} = 2$, $x_1 = \frac{2 + 2}{4} = 1$.
5. (b) First step: $x_1 = \frac{2}{4} = 0.5$, $x_2 = \frac{4 + 0.5 + 0}{4} = 1.125$, $x_3 = \frac{10 + 1.125}{4} = 2.78125$.
6. Second step: $x_1 = \frac{2 + 1.125}{4} = 0.78125$, $x_2 = \frac{4 + 0.78125 + 2.78125}{4}$, so $x_2 = 1.890625$, $x_3 = \frac{10 + 1.890625}{4} \approx 2.9727$.
7. (c) Since $4 > 1$, $4 > 2$ and $4 > 1$, the matrix is strictly diagonally dominant and the method converges; $q = \frac{2}{4} = 0.5$.
8. Derivation: by the triangle inequality $e_0 \le \lVert x^{(1)} - x^{(0)}\rVert + e_1$. Since $e_1 \le q\,e_0$, it follows that $e_0 \le \frac{1}{1-q}\lVert x^{(1)} - x^{(0)}\rVert$. We also use $e_k \le q^k e_0$.
9. The first Jacobi approximation is $(0.5,\ 1,\ 2.5)$, so the norm of the difference is $2.5$. We require $5 \cdot 0.5^k < 10^{-3}$, so $2^k > 5000$. Since $2^{12} = 4096$ and $2^{13} = 8192$, $k = 13$ is enough.
10. Answer: the displacements are $1$, $2$ and $3\,\mathrm{mm}$; the error after two Gauss–Seidel steps is about $0.22\,\mathrm{mm}$, and according to the estimate $13$ steps are certainly enough for the Jacobi method.

### Task 2

A programmer adds to a linear algebra library a function that calculates the LU decomposition without row exchanges. (a) For the documentation, state precisely and prove the theorem on the existence and uniqueness of the decomposition. (b) A user submits the matrix $\begin{pmatrix} 0 & 1 \\ 1 & 1 \end{pmatrix}$. Justify whether the fault lies in the matrix or in the procedure, and suggest a fix.

**Rešitev:**

1. (a) Theorem: an invertible matrix $A$ of size $n \times n$ has a decomposition $A = LU$ with ones on the diagonal of $L$ if and only if $D_k \ne 0$ for all $k = 1, \dots, n$. The decomposition is then unique.
2. Necessity: for the upper left blocks $A_k = L_kU_k$ and $\det L_k = 1$, so $D_k = u_{11}\cdots u_{kk}$. No factor is $0$, because $\det A \ne 0$.
3. Sufficiency by induction: $a_{11} = D_1 \ne 0$. The elimination steps do not change $D_k$, so pivot number $k$ is $\frac{D_k}{D_{k-1}} \ne 0$ and the step is possible.
4. Uniqueness: from $L_1U_1 = L_2U_2$ we get $L_2^{-1}L_1 = U_2U_1^{-1}$. A lower triangular matrix with ones on the diagonal that is also upper triangular is the identity.
5. (b) The determinant is $0 \cdot 1 - 1 \cdot 1 = -1 \ne 0$, so the matrix is invertible. Since $D_1 = 0$, a decomposition without row exchanges does not exist.
6. After exchanging the rows we get $PA = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$, which is already upper triangular; $L$ is the identity.
7. Answer: the matrix is fine, but the function should use partial pivoting and also return $P$.

### Task 3

(a) Define the condition number and prove the estimate for the effect of an error in the right-hand side. (b) An occupational safety laboratory claims: “Our calculation of the concentrations $(0,\ 2)$ is good, because it misses the equations $x + y = 2$ and $x + 1.01y = 2.01$ by at most $0.01$.” Assess the claim by calculation. (c) A physicist has two completely independent sensors with the matrix $B = \begin{pmatrix} 0.01 & 0 \\ 0 & 0.01 \end{pmatrix}$ and says: “The determinant is almost zero, so the system is ill-conditioned.” Is he right?

**Rešitev:**

1. (a) $\kappa(A) = \lVert A\rVert\,\lVert A^{-1}\rVert$ for invertible $A$. Let $Ax = b \ne 0$ and $A(x + \delta x) = b + \delta b$.
2. We subtract: $\delta x = A^{-1}\delta b$, so $\lVert\delta x\rVert \le \lVert A^{-1}\rVert\,\lVert\delta b\rVert$. From $\lVert b\rVert \le \lVert A\rVert\,\lVert x\rVert$ it follows that $\frac{1}{\lVert x\rVert} \le \frac{\lVert A\rVert}{\lVert b\rVert}$. The product gives $\frac{\lVert\delta x\rVert}{\lVert x\rVert} \le \kappa(A)\frac{\lVert\delta b\rVert}{\lVert b\rVert}$.
3. (b) The residual $r = b - A\hat{x}$ has components $2 - 2 = 0$ and $2.01 - 2.02 = -0.01$; it is indeed small. But the true solution is $(1,\ 1)$, so the relative error is $\frac{1}{1} = 1$, that is, $100\,\%$.
4. The reason is $\kappa(A) = 404.01$. The residual is a change in the right-hand side, so the estimate allows a relative error of up to $404.01 \cdot \frac{0.01}{2.01} = 2.01$.
5. (c) $\lVert B\rVert = 0.01$ and $\lVert B^{-1}\rVert = 100$, so $\kappa(B) = 0.01 \cdot 100 = 1$. It cannot be smaller, since $1 = \lVert BB^{-1}\rVert \le \kappa(B)$.
6. Answer: both are wrong. A small residual with a large $\kappa$ does not tell us much, while the determinant $0.0001$ is only a consequence of the units of measurement.

## Drugače: Na sliki

The system from Example 2 is two straight lines, and the solution is their intersection. The Gauss–Seidel method moves between them as if on a staircase: horizontally to the first line (it corrects $T_1$), then vertically to the second (it corrects $T_2$).

:::risba graf
opis: The lines 4T₁ − T₂ = 200 and −T₁ + 4T₂ = 100 intersect at the point (60, 40). The staircase of the Gauss–Seidel method goes from (0, 0) to (50, 0), (50, 37.5), (59.375, 37.5) and (59.375, 39.84).
x: 0 .. 80 | 10 | T₁ [°C]
y: -10 .. 60 | 10 | T₂ [°C]
f: 4*x-200 | modra | 47,5 .. 65
f: (100+x)/4 | zelena
črta: 0; 0 -> 50; 0 -> 50; 37,5 -> 59,375; 37,5 -> 59,375; 39,84375 | oranžna debelo
točka: 0; 0 | start | nad desno
točka: 60; 40 | solution | pod desno | polno
podnapis: Each step of the staircase corrects one unknown
:::

The steps get shorter and shorter, because the first line is steep and the second is shallow: this is diagonal dominance in a picture. If you calculate $T_1$ from the shallow line and $T_2$ from the steep one, the steps go outwards and the approximations escape.

## Drugače: Uporaba v stroki

- **Electrical engineering.** At every time step a circuit simulator solves a system for the node voltages. For a linear circuit with a constant step it stores $L$ and $U$.
- **Mechanical engineering.** The finite element method cuts a beam into small pieces. The stiffness matrix is sparse, so large models are often solved iteratively.
- **Computing.** The importance of web pages that link to one another gives an enormous system; it is solved iteratively.
- **Finance.** For investments that move similarly the matrix is ill-conditioned, so the suggested portfolio is very sensitive to the estimated returns.

## Drugače: Bolj natančno

We split the matrix as $A = M - N$, where $M$ is invertible and systems with it are easy to solve. The error of the iteration $Mx^{(k+1)} = Nx^{(k)} + b$ satisfies

$$\varepsilon^{(k+1)} = G\,\varepsilon^{(k)}, \qquad G = M^{-1}N$$

In the Jacobi method $M$ is the diagonal of the matrix $A$; in the Gauss–Seidel method it is its lower triangle together with the diagonal. The method converges from any starting point **if and only if** the spectral radius $\rho(G)$, that is, the largest absolute value of the eigenvalues, is less than $1$. The norm is always at least $\rho(G)$, so the condition $q < 1$ from our theorem (for Jacobi, $q = \lVert G\rVert$) is only sufficient.

For the halls the Jacobi spectral radius is $\rho \approx 0.458$, considerably less than $q = \frac{2}{3}$. The estimate with $q$ is safe but pessimistic. For tridiagonal matrices the Gauss–Seidel spectral radius is the square of the Jacobi one, here $0.458^2 \approx 0.21$. So after many steps, one Gauss–Seidel step is worth about two Jacobi steps.

## Preveri se

? The picture shows the base-10 logarithm of the error of two iterative methods against the number of steps. Both lines continue with the same gradient. How many steps does method A need for an error of $10^{-6}$?
:::risba graf
opis: Two decreasing lines from the point (0, 0). Method A passes through the points (4, −1) and (12, −3), method B through the points (4, −2) and (12, −6). The vertical axis is the base-10 logarithm of the error.
x: 0 .. 13 | 2 | step
y: -7 .. 1 | 1 | log of error
črta: 0; 0 -> 12; -3 | modra debelo
črta: 0; 0 -> 12; -6 | oranžna črtkano
točka: 4; -1 | A | nad desno
točka: 12; -3 | A | nad | polno
točka: 4; -2 | B | pod levo
točka: 12; -6 | B | pod | polno
:::
= 24 | 0
~ 12 | This is the number of steps for method B. After 12 steps, method A (the solid line) has an error of only $10^{-3}$.
~ 6 | You assumed one decimal place per step. Method A gains one only every four steps.
> Method A reduces the error by a factor of $10$ in $4$ steps. For six such reductions it needs $6 \cdot 4 = 24$ steps.

? A surveyor puts measurements with a relative error of $0.2\,\%$ into a system with $\kappa(A) = 250$. Estimate the largest possible relative error of the solution. Enter your answer in per cent.
= 50 % | 1
~ 0.2 % | The error of the data is not carried over unchanged; it can be amplified by a factor of up to $\kappa(A)$.
~ 0.5 % | You made a mistake by a factor of $100$ when converting percentages: $250 \cdot 0.002 = 0.5$, which is $50\,\%$.
> $\kappa(A)\,\frac{\lVert\delta b\rVert}{\lVert b\rVert} = 250 \cdot 0.002 = 0.5$, so up to $50\,\%$.

? When calculating with rounding, why do we choose the pivot with the largest absolute value in the column?
- Because this takes fewer arithmetic operations.
~ The number of operations stays the same; searching for the pivot even adds comparisons.
+ Because then the multipliers have an absolute value of at most $1$ and do not swamp the data of the other rows.
- Because this reduces $\kappa(A)$ and the system becomes well-conditioned.
~ Exchanging rows does not change the sensitivity of the system. Pivoting limits only the errors of the procedure.
> With a very small pivot the multipliers can be enormous, and rounding can wipe out the data of the other rows.

? In the archive of a heat flow simulation only $L = \begin{pmatrix} 1 & 0 \\ 3 & 1 \end{pmatrix}$, $U = \begin{pmatrix} 2 & 1 \\ 0 & 4 \end{pmatrix}$ and the solution $x = (1,\ 2)$ have survived. What was the right-hand side $b$ of the system $Ax = b$?
- $(4,\ 8)$
~ This is $y = Ux$, the intermediate vector. You still have to multiply it by $L$.
+ $(4,\ 20)$
- $(7,\ 20)$
~ You multiplied in the wrong order: $U(Lx)$ instead of $L(Ux)$. Matrix multiplication is not commutative.
- $(4,\ -4)$
~ You subtracted the multiplier, as in forward substitution. When you put $b$ back together, you add it.
> $Ux = (2 + 2,\ 8) = (4,\ 8)$, then $b = L(Ux) = (4,\ 3 \cdot 4 + 8) = (4,\ 20)$.

? A model of smoke movement in a tunnel has a million unknowns, but each equation has only seven non-zero coefficients. The matrix is strictly diagonally dominant. Which approach makes the most sense?
- Calculate $A^{-1}$ and store it for all future right-hand sides.
~ The inverse of a sparse matrix is as a rule full: it would have a trillion elements, which at 8 bytes per number is 8 terabytes.
- Use LU decomposition as for a full matrix, because it is the only exact one.
~ For a full matrix it would need about $7 \cdot 10^{17}$ operations, and the accuracy is limited by the input data anyway.
+ Use an iterative method, for example Gauss–Seidel, and stop when the error estimate is small enough.
- An iterative method is out of the question, because it needs an initial approximation close to the solution.
~ That is true of Newton's method. For a strictly diagonally dominant matrix the starting point is arbitrary.
> One step costs only around $13$ million operations, and convergence is guaranteed.

:::simboli
A | matrix of the system | | | coefficients of the equations
a_{ij} | element of the matrix in row $i$, column $j$ | | |
a_{ii} | diagonal element | | |
x | vector of unknowns (in the introduction, the concentration of acetone) | Ax = b | |
y | intermediate vector (in the introduction, the concentration of toluene) | Ly = b | |
s_1 | signal of the first channel of the meter | s_1 = x + y | |
s_2 | signal of the second channel of the meter | s_2 = x + 1.01y | |
b | right-hand side of the system | | |
b_i | component $i$ of the right-hand side | | |
c_1, c_2, c_3 | solvent concentrations in the halls | | mg/m^3 |
L | lower triangular matrix of multipliers | A = LU | | ones on the diagonal
U | upper triangular matrix | A = LU | |
P | permutation matrix | PA = LU | | records the row exchanges
D_k | leading principal minor of size $k$ | | |
D_{k-1} | leading principal minor of size $k-1$ | | |
u_{kk} | pivot number $k$ | u_{kk} = \frac{D_k}{D_{k-1}} | |
u_{11}, u_{22}, u_{33} | pivots on the diagonal of $U$ | | |
s | number of row exchanges | | – |
n | number of unknowns | | – |
i | number of the row or unknown | | – |
j | number of the column | | – |
\kappa | condition number | \kappa(A) = \lVert A\rVert\,\lVert A^{-1}\rVert | – | always at least $1$
\delta | change (error) of the quantity that follows the symbol | | | $\delta x$ is the change in the solution
x_i | unknown number $i$ | | | the number in brackets above is the step number
x_j | unknown number $j$ | | | the number in brackets above is the step number
k | step number (in $D_k$ the size of the block) | | – |
q | error reduction factor | | – | for convergence $q < 1$
e_k | error after $k$ steps | e_k = \lVert x^{(k)} - x\rVert | |
e_{k+1} | error after $k+1$ steps | e_{k+1} \le q\,e_k | |
d | difference between successive approximations | d = \lVert x^{(k+1)} - x^{(k)}\rVert | |
T_1, T_2 | temperatures of the interior points of the plate | | °C |
I_1, I_2, I_3 | currents in the branches of the circuit | | A |
\varepsilon | error vector | | | the number in brackets above is the step number
r | residual | r = b - A\hat{x} | | $\hat{x}$ is the calculated approximation
\rho | spectral radius | | – | largest absolute value of the eigenvalues
G | iteration matrix | G = M^{-1}N | |
M | the part of the matrix that we invert | A = M - N | |
N | the remaining part of the matrix | N = M - A | |
:::

<<RACUN
resi: x+y=2, x+1.01*y=2.01 | x, y | x=1, y=1
resi: x+y=2, x+1.01*y=2.02 | x, y | x=0, y=2
resi: 4*x-y=160, -2*x+4.5*y-z=50, -2*y+4.5*z=55 | x, y, z | x=50, y=40, z=30
vrednost: 2.01*201 | 404.01
resi: 2*x+3*y=13, 4*x+11*y=41 | x, y | x=2, y=3
resi: 2*x+3*y=12, 4*x+11*y=34 | x, y | x=3, y=2
resi: 4*x-y=200, -x+4*y=100 | x, y | x=60, y=40
vrednost: 3.125/3 | 1.04
resi: x-y-z=0, 4*x+2*y=24, -2*y+4*z=8 | x, y, z | x=5, y=2, z=3
resi: x-y-z=0, 4*x+2*y=24, -2*y+4*z=0 | x, y, z | x=4.5, y=3, z=1.5
vrednost: 4*(-2)*(-4) | 32
vrednost: 3.1*20 | 62
resi: 4*x-y=2, -x+4*y-z=4, -y+4*z=10 | x, y, z | x=1, y=2, z=3
vrednost: 4-4/15 | 56/15
vrednost: ln(5000)/ln(2) | 12.29
vrednost: 250*0.002*100 | 50
vrednost: sqrt(2/(4*4.5)+2/(4.5*4.5)) | 0.458
>>
