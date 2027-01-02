---
izvirnik: 3e6fb68cfcb2
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A dietitian is putting together a menu for a patient: each portion of a food contributes a certain amount of protein, fat and carbohydrate. A double portion contributes twice as much, and two foods together contribute the sum of their contributions. A radiologist rotates an X-ray image on the screen about its centre by $90^\circ$: two arrows drawn on the image can be added before or after the rotation with the same result, and the same is true of stretching an arrow by a factor of $2$. A plate and an X-ray image have nothing in common, yet both maps preserve addition and multiplication by a scalar; we call such maps **linear**. The differentiation of polynomials, $(p + q)' = p' + q'$ and $(\lambda p)' = \lambda p'$, and multiplication by a matrix, $A(\mathbf{x} + \mathbf{y}) = A\mathbf{x} + A\mathbf{y}$, behave in the same way. Every linear map between finite-dimensional spaces can be written with the **matrix of the map**, so computing with such maps becomes computing with matrices. You will also meet the **kernel** and the **image** of a map, and see how the matrix changes when we **change the basis**.

## Razlaga

### First the picture: what happens to the grid

Draw a square grid with an origin and watch what a map does to it:

| Map | What happens to the origin and the grid | Linear? |
|---|---|---|
| rotation of the plane about the origin | the origin stays, the grid rotates | yes |
| orthogonal projection onto a plane through the origin | the origin stays, space is flattened onto the plane | yes |
| multiplication by a matrix $\mathbf{x} \mapsto A\mathbf{x}$ | the origin stays, the squares become parallelograms | yes |
| translation $\mathbf{x} \mapsto \mathbf{x} + \mathbf{b}$, $\mathbf{b} \neq \mathbf{0}$ | the origin moves to $\mathbf{b}$ | no |
| $(x, y) \mapsto (x^2, y)$ | the line $y = x$ bends into the parabola $x = y^2$ | no |

Differentiation $D\colon \mathbb{R}_n[x] \to \mathbb{R}_{n-1}[x]$ is also linear, although we do not draw it as a grid.

### Then the symbols: the definition

Let $U$ and $V$ be vector spaces. A map $L\colon U \to V$ is **linear** if for all $u, v \in U$ and $\lambda \in \mathbb{R}$

$$L(u + v) = L(u) + L(v), \qquad L(\lambda u) = \lambda L(u).$$

It follows at once that $L(\mathbf{0}) = L(0 \cdot \mathbf{0}) = 0 \cdot L(\mathbf{0}) = \mathbf{0}$. A linear map always sends the zero vector to the zero vector, so the translation in the table fails at the very first test.

:::premisli
In secondary school the function $f(x) = 2x + 1$ is called a “linear function”. Is it a linear map $\mathbb{R} \to \mathbb{R}$ in the sense of the definition above? Make a prediction, then check using $L(\mathbf{0})$.
---
It is not. We have $f(0) = 1 \neq 0$, whereas a linear map must send $0$ to $0$. Also $f(1 + 1) = 5$, $f(1) + f(1) = 6$. The linear maps $\mathbb{R} \to \mathbb{R}$ are exactly $x \mapsto kx$. The function $2x + 1$ is *affine*: a linear map followed by a translation.
:::

### A map is determined by the images of the basis vectors

On the grid it is enough to know where the arrows $e_1 = (1, 0)$ and $e_2 = (0, 1)$ go; everything else follows. In general, let $u_1, \ldots, u_n$ be a basis of the space $U$. We write each $u$ as $u = \alpha_1 u_1 + \ldots + \alpha_n u_n$. By linearity

$$L(u) = \alpha_1 L(u_1) + \ldots + \alpha_n L(u_n).$$

Once you know $L(u_1), \ldots, L(u_n)$, you know $L$ everywhere. A finite amount of data is enough to describe the map.

### The matrix of a map

Start with the picture: rotating the plane by $90^\circ$ in the positive direction sends the arrow $e_1 = (1, 0)$ to $(0, 1)$ and the arrow $e_2 = (0, 1)$ to $(-1, 0)$. We put these images into columns:

$$A = \begin{bmatrix} 0 & -1 \\ 1 & 0 \end{bmatrix}.$$

In general we choose a basis $B = \{u_1, \ldots, u_n\}$ of the space $U$ and a basis $C = \{v_1, \ldots, v_m\}$ of the space $V$. The **matrix** $A$ of the map $L$ with respect to $B$ and $C$ has in its $j$-th **column** the coordinates of the vector $L(u_j)$ in the basis $C$. The matrix has size $m \times n$ and

$$[L(u)]_C = A\,[u]_B.$$

### Kernel and image

On the grid: if a parallelogram is flattened, at least one whole line of vectors collapses into the origin. The **kernel** of the map is $\ker L = \{u \in U : L(u) = \mathbf{0}\}$, everything that is “erased”. The **image** is $\operatorname{im} L = \{L(u) : u \in U\}$, everything that the map reaches. The kernel is a subspace of $U$, and the image is a subspace of $V$.

For $L(\mathbf{x}) = A\mathbf{x}$ the kernel is the solution set of the homogeneous system $A\mathbf{x} = \mathbf{0}$. The image is the span of the columns of the matrix $A$, because $A\mathbf{x} = x_1 \mathbf{a}_1 + \ldots + x_n \mathbf{a}_n$.

The kernel measures how much information is lost. We have: $L$ is **injective** if and only if $\ker L = \{\mathbf{0}\}$. Indeed, from $L(u) = L(v)$ it follows that $L(u - v) = \mathbf{0}$.

### The dimension formula

First a table of four maps $\mathbb{R}^3 \to \mathbb{R}^3$:

| Map $\mathbb{R}^3 \to \mathbb{R}^3$ | $\ker L$ | $\operatorname{im} L$ | $\dim$ of the kernel $+$ of the image |
|---|---|---|---|
| rotation about the $z$-axis | $\{\mathbf{0}\}$ | $\mathbb{R}^3$ | $0 + 3$ |
| projection onto the $xy$-plane | the $z$-axis | the $xy$-plane | $1 + 2$ |
| projection onto the $x$-axis | the $yz$-plane | the $x$-axis | $2 + 1$ |
| zero map | $\mathbb{R}^3$ | $\{\mathbf{0}\}$ | $3 + 0$ |

What the kernel “takes”, the image “loses”. The sum is always $3$. In symbols: for $L\colon U \to V$ with $U$ finite-dimensional

$$\dim \ker L + \dim \operatorname{im} L = \dim U.$$

The number $\dim \operatorname{im} L$ is the **rank** of the map and is equal to the rank of its matrix.

:::premisli
Is there an injective linear map $\mathbb{R}^3 \to \mathbb{R}^2$? Why?
---
There is not. The image lies in $\mathbb{R}^2$, so $\dim \operatorname{im} L \le 2$. From the formula it follows that $\dim \ker L = 3 - \dim \operatorname{im} L \ge 1$. The kernel therefore contains a non-zero vector and $L$ is not injective. Going from a space of larger dimension to a smaller one, something is always erased.
:::

### Change of basis

A new basis is like a new, tilted grid on the same paper. The same vector has different coordinates in different bases. Let $B = \{e_1, e_2\}$ be the standard basis of the plane and $B' = \{b_1, b_2\}$ a new basis with $b_1 = (1, 1)$, $b_2 = (1, -1)$. The **change-of-basis matrix** $P$ has in its columns the new basis vectors, written in the old basis:

$$P = \begin{bmatrix} 1 & 1 \\ 1 & -1 \end{bmatrix}, \qquad [u]_B = P\,[u]_{B'}.$$

The vector with new coordinates $(3, 1)$ is $3b_1 + 1b_2 = (4, 2)$. Indeed: $P \cdot (3, 1) = (3 + 1,\ 3 - 1) = (4, 2)$. In the opposite direction we compute with $P^{-1}$: $[u]_{B'} = P^{-1}[u]_B$.

If $L\colon U \to U$ has the matrix $A$ in the basis $B$, then in the basis $B'$ it has the matrix

$$A' = P^{-1} A P.$$

Read from right to left: $P$ converts the new coordinates into the old ones, $A$ applies the map, $P^{-1}$ converts the result back into the new coordinates. For $L\colon U \to V$ we change the bases on both sides: with the change-of-basis matrices $P$ in $U$ and $Q$ in $V$ the new matrix is $Q^{-1} A P$.

## Rešeni primeri

### Example 1 (easier): the matrix of a map

A bedside monitor uses three consecutive readings to compute the two differences between neighbouring readings. This is the map $L\colon \mathbb{R}^3 \to \mathbb{R}^2$, $L(x, y, z) = (x - y,\ y - z)$. Write down its matrix in the standard bases and calculate $L(2, 5, 1)$.

**Podatki:** $L(x, y, z) = (x - y,\ y - z)$, the standard bases $e_1, e_2, e_3$ in $\mathbb{R}^3$ and in $\mathbb{R}^2$, the vector $(2, 5, 1)$
**Iščemo:** the matrix $A$ and $L(2, 5, 1)$

:::formula
$j$-th column of the matrix $= L(e_j)$; $\;L(\mathbf{x}) = A\mathbf{x}$
:::

**Rešitev:**

1. $L(e_1) = L(1, 0, 0) = (1, 0)$, $L(e_2) = L(0, 1, 0) = (-1, 1)$, $L(e_3) = L(0, 0, 1) = (0, -1)$.
2. We put the images into columns: $A = \begin{bmatrix} 1 & -1 & 0 \\ 0 & 1 & -1 \end{bmatrix}$, of size $2 \times 3$, because we have $\mathbb{R}^3 \to \mathbb{R}^2$.
3. $A \cdot (2, 5, 1) = (1 \cdot 2 - 1 \cdot 5 + 0 \cdot 1,\ 0 \cdot 2 + 1 \cdot 5 - 1 \cdot 1) = (-3, 4)$.
4. Check directly from the rule: $L(2, 5, 1) = (2 - 5,\ 5 - 1) = (-3, 4)$, which agrees.
5. Answer: $A = \begin{bmatrix} 1 & -1 & 0 \\ 0 & 1 & -1 \end{bmatrix}$ and $L(2, 5, 1) = (-3, 4)$.

### Example 2: kernel and image

For $L(\mathbf{x}) = A\mathbf{x}$ with $A = \begin{bmatrix} 1 & 2 & 1 \\ 2 & 4 & 3 \\ 1 & 2 & 2 \end{bmatrix}$ find bases of the kernel and the image, and check the dimension formula.

**Podatki:** $A$ as above, $L\colon \mathbb{R}^3 \to \mathbb{R}^3$
**Iščemo:** a basis of $\ker L$, a basis of $\operatorname{im} L$, their dimensions

:::formula
$\ker L$ = solutions of $A\mathbf{x} = \mathbf{0}$; $\operatorname{im} L$ = span of the columns of $A$; $\dim \ker L + \dim \operatorname{im} L = 3$
:::

**Rešitev:**

1. Gaussian elimination: $V_2 - 2V_1 = (0, 0, 1)$, $V_3 - V_1 = (0, 0, 1)$, then $V_3 - V_2 = (0, 0, 0)$.
2. Echelon form: $\begin{bmatrix} 1 & 2 & 1 \\ 0 & 0 & 1 \\ 0 & 0 & 0 \end{bmatrix}$. The leading elements are in the 1st and 3rd columns, and the free variable is $x_2$.
3. Kernel: from the second row $x_3 = 0$, from the first $x_1 = -2x_2$. So $\mathbf{x} = x_2(-2, 1, 0)$.
4. Check: $A \cdot (-2, 1, 0) = (-2 + 2,\ -4 + 4,\ -2 + 2) = (0, 0, 0)$.
5. Image: we take the **original** columns at the positions of the leading elements, $(1, 2, 1)$ and $(1, 3, 2)$. The second column is a multiple of the first by two, so it is redundant.
6. Answer: $\ker L = \mathcal{L}\{(-2, 1, 0)\}$ with dimension $1$, $\operatorname{im} L = \mathcal{L}\{(1, 2, 1), (1, 3, 2)\}$ with dimension $2$. Indeed $1 + 2 = 3$.

### Example 3 (harder): differentiation as a linear map

Differentiation $D\colon \mathbb{R}_2[x] \to \mathbb{R}_2[x]$, $D(p) = p'$, is linear. Write down its matrix in the basis $B = \{1, x, x^2\}$, use it to calculate the derivative of the polynomial $3 - x + 4x^2$, and determine the kernel and the image.

**Podatki:** $D(p) = p'$ on $\mathbb{R}_2[x]$, the basis $B = \{1, x, x^2\}$, the polynomial $p = 3 - x + 4x^2$
**Iščemo:** the matrix $A$, $D(p)$, $\ker D$, $\operatorname{im} D$

:::formula
$j$-th column $= [D(u_j)]_B$; $\;[D(p)]_B = A\,[p]_B$
:::

**Rešitev:**

1. Images of the basis vectors: $D(1) = 0$, $D(x) = 1$, $D(x^2) = 2x$.
2. Their coordinates in $B$ are $(0, 0, 0)$, $(1, 0, 0)$, $(0, 2, 0)$. These are the columns: $A = \begin{bmatrix} 0 & 1 & 0 \\ 0 & 0 & 2 \\ 0 & 0 & 0 \end{bmatrix}$.
3. $[p]_B = (3, -1, 4)$, so $A[p]_B = (-1,\ 2 \cdot 4,\ 0) = (-1, 8, 0)$, which is the polynomial $-1 + 8x$.
4. Check by differentiating: $(3 - x + 4x^2)' = -1 + 8x$.
5. Kernel: $p' = 0$ exactly for the constants, $\ker D = \mathcal{L}\{1\}$, dimension $1$.
6. Image: the derivative of a polynomial of degree $\le 2$ has degree $\le 1$, and every such polynomial is the derivative of some polynomial, so $\operatorname{im} D = \mathbb{R}_1[x] = \mathcal{L}\{1, x\}$, dimension $2$.
7. Answer: the matrix is $A$ from step 2, $D(p) = -1 + 8x$, the kernel consists of the constants, the image is $\mathbb{R}_1[x]$. We have $1 + 2 = 3 = \dim \mathbb{R}_2[x]$.

### Example 4: your turn – change of basis

The map $L\colon \mathbb{R}^2 \to \mathbb{R}^2$ has the matrix $A = \begin{bmatrix} 3 & 1 \\ 0 & 2 \end{bmatrix}$ in the standard basis. Calculate the coordinates of the vector $(5, -2)$ in the basis $B' = \{b_1, b_2\}$, $b_1 = (1, 0)$, $b_2 = (1, -1)$, and the matrix $A'$ of the map $L$ in the basis $B'$.

**Podatki:** $A = \begin{bmatrix} 3 & 1 \\ 0 & 2 \end{bmatrix}$, $b_1 = (1, 0)$, $b_2 = (1, -1)$, the vector $(5, -2)$
**Iščemo:** $[(5, -2)]_{B'}$ and $A'$

:::formula
$P$ has $b_1, b_2$ in its columns; $\;[u]_{B'} = P^{-1}[u]_B$; $\;A' = P^{-1} A P$
:::

**Rešitev:**

1. $P = \begin{bmatrix} 1 & 1 \\ 0 & -1 \end{bmatrix}$. We calculate $P \cdot P = \begin{bmatrix} 1 & 0 \\ 0 & 1 \end{bmatrix}$, so $P^{-1} = P$.
2. Coordinates: $P^{-1} \cdot (5, -2) = (5 - 2,\ 2) = (3, 2)$. Check: $3b_1 + 2b_2 = (3 + 2,\ 0 - 2) = (5, -2)$.
3. $AP = \begin{bmatrix} 3 & 1 \\ 0 & 2 \end{bmatrix}\begin{bmatrix} 1 & 1 \\ 0 & -1 \end{bmatrix} = \begin{bmatrix} 3 & 2 \\ 0 & -2 \end{bmatrix}$.
4. Now calculate $A' = P^{-1}(AP)$ yourself, then check:

:::premisli
What is $A'$, and what does it tell you about the vectors $b_1$ and $b_2$?
---
$A' = \begin{bmatrix} 1 & 1 \\ 0 & -1 \end{bmatrix}\begin{bmatrix} 3 & 2 \\ 0 & -2 \end{bmatrix} = \begin{bmatrix} 3 & 0 \\ 0 & 2 \end{bmatrix}$. The matrix is diagonal: $L(b_1) = 3b_1$ and $L(b_2) = 2b_2$. In this basis the map only stretches each direction separately. You will look for such bases in the lesson on eigenvectors.
:::

## Pogoste napake

- **Images of the basis vectors in the rows.** A student writes $L(e_j)$ as the $j$-th row and gets the transposed matrix. The mistake shows up for $\mathbb{R}^3 \to \mathbb{R}^2$, where a $3 \times 2$ matrix cannot even multiply a vector from $\mathbb{R}^3$. Correction: the images go into the **columns**, and the matrix has size $\dim V \times \dim U$.
- **The “linear” function $2x + 1$.** The name from secondary school is misleading. Since $f(0) \neq 0$, it is not a linear map. Correction: first check $L(\mathbf{0}) = \mathbf{0}$; translations and constant terms are not linear.
- **The image from the columns of the echelon form.** Row operations change the columns. In Example 2 the 1st column of the echelon form is $(1, 0, 0)$, which is not even in the image (the image is the plane $x - y + z = 0$). Correction: the echelon form tells you *which* columns to take, but you take the columns of the **original** matrix.
- **The wrong direction of the change-of-basis matrix.** A student multiplies the old coordinates by $P$ and thinks that this gives the new ones. $P$ converts **from new to old**. Correction: $[u]_{B'} = P^{-1}[u]_B$ and $A' = P^{-1}AP$, not $PAP^{-1}$.
- **The kernel in the wrong space.** The kernel is a subspace of the **domain** $U$, the image is a subspace of the **codomain** $V$. For $\mathbb{R}^3 \to \mathbb{R}^2$ the vectors of the kernel have $3$ components, and the vectors of the image have $2$.

## Povzetek

- $L\colon U \to V$ is linear if it preserves sums and multiplication by a scalar; we always have $L(\mathbf{0}) = \mathbf{0}$.
- The matrix of a map has in its $j$-th column the coordinates of $L(u_j)$ in the basis $C$ of the space $V$; we have $[L(u)]_C = A[u]_B$.
- The kernel $\ker L$ (the solutions of $A\mathbf{x} = \mathbf{0}$) is a subspace of the domain, the image $\operatorname{im} L$ (the span of the columns) is a subspace of the codomain. $L$ is injective $\iff \ker L = \{\mathbf{0}\}$.
- Dimension formula: $\dim \ker L + \dim \operatorname{im} L = \dim U$.
- The change-of-basis matrix $P$ has in its columns the new basis in the old coordinates: $[u]_B = P[u]_{B'}$, and the new matrix of the map is $A' = P^{-1}AP$.

## Za izpit

You must be able to give:
- the definition of a linear map (both conditions) and the consequence $L(\mathbf{0}) = \mathbf{0}$;
- how the matrix of a map with respect to the bases $B$ and $C$ arises (in the $j$-th column the coordinates of $L(u_j)$ in the basis $C$) and the relation $[L(u)]_C = A\,[u]_B$;
- the definitions of the kernel and the image, the spaces in which they lie, and the proof that $L$ is injective if and only if $\ker L = \{\mathbf{0}\}$;
- the dimension formula $\dim \ker L + \dim \operatorname{im} L = \dim U$ with its condition ($U$ finite-dimensional) and its proof by extending a basis of the kernel;
- what the change-of-basis matrix $P$ is, in which direction it converts coordinates, and the derivation of $A' = P^{-1}AP$.

### Task 1

The map $L\colon \mathbb{R}_2[x] \to \mathbb{R}_2[x]$ is given by the rule $L(p)(x) = (x + 1)\,p'(x) - 2p(x)$. (a) Justify that $L$ is linear. (b) Write down its matrix $A$ in the basis $B = \{1, x, x^2\}$ and use it to calculate $L(3 - x + 4x^2)$. (c) Find bases of the kernel and the image, and say whether $L$ is injective and whether it is surjective. (d) Write down the matrix $A'$ of the map $L$ in the basis $B' = \{1,\ x + 1,\ (x + 1)^2\}$ and explain it.

**Rešitev:**

1. Linearity: differentiation is linear, so $L(p + q) = (x + 1)(p' + q') - 2(p + q) = L(p) + L(q)$ and $L(\lambda p) = (x + 1)\lambda p' - 2\lambda p = \lambda L(p)$.
2. Images of the basis vectors: $L(1) = -2$, $L(x) = (x + 1) - 2x = 1 - x$, $L(x^2) = 2x(x + 1) - 2x^2 = 2x$.
3. Their coordinates in $B$ are $(-2, 0, 0)$, $(1, -1, 0)$, $(0, 2, 0)$. These are the columns: $A = \begin{bmatrix} -2 & 1 & 0 \\ 0 & -1 & 2 \\ 0 & 0 & 0 \end{bmatrix}$.
4. $[p]_B = (3, -1, 4)$, so $A[p]_B = (-6 - 1,\ 1 + 8,\ 0) = (-7, 9, 0)$, that is, $L(p) = -7 + 9x$. Check from the rule: $(x + 1)(8x - 1) - 2(3 - x + 4x^2) = 8x^2 + 7x - 1 - 6 + 2x - 8x^2 = 9x - 7$.
5. Kernel: the matrix is already in echelon form, the leading elements are in the 1st and 2nd columns, and the free variable is $x_3$. From the second row $x_2 = 2x_3$, from the first $x_1 = \tfrac12 x_2 = x_3$. So $\ker L = \mathcal{L}\{(1, 2, 1)\}$, which is the polynomial $1 + 2x + x^2 = (x + 1)^2$. Check: $(x + 1) \cdot 2(x + 1) - 2(x + 1)^2 = 0$.
6. Image: the original columns at the positions of the leading elements, $(-2, 0, 0)$ and $(1, -1, 0)$, are the polynomials $-2$ and $1 - x$. So $\operatorname{im} L = \mathcal{L}\{-2,\ 1 - x\} = \mathbb{R}_1[x]$.
7. $\dim \ker L = 1$ and $\dim \operatorname{im} L = 2$, and the sum is $3 = \dim \mathbb{R}_2[x]$. Since the kernel is not $\{\mathbf{0}\}$, $L$ is not injective; since $x^2$ is not in the image, it is not surjective.
8. The change-of-basis matrix has in its columns the coordinates of the polynomials $1$, $x + 1$, $(x + 1)^2 = 1 + 2x + x^2$ in the basis $B$: $P = \begin{bmatrix} 1 & 1 & 1 \\ 0 & 1 & 2 \\ 0 & 0 & 1 \end{bmatrix}$, and its inverse is $P^{-1} = \begin{bmatrix} 1 & -1 & 1 \\ 0 & 1 & -2 \\ 0 & 0 & 1 \end{bmatrix}$.
9. $AP = \begin{bmatrix} -2 & -1 & 0 \\ 0 & -1 & 0 \\ 0 & 0 & 0 \end{bmatrix}$ and $A' = P^{-1}(AP) = \begin{bmatrix} -2 & 0 & 0 \\ 0 & -1 & 0 \\ 0 & 0 & 0 \end{bmatrix}$.
10. Check without matrices: $L(1) = -2 \cdot 1$, $L(x + 1) = (x + 1) - 2(x + 1) = -(x + 1)$, $L\big((x + 1)^2\big) = 0$. The columns of $A'$ are indeed the coordinates of these images in the basis $B'$.
11. Answer: $L(3 - x + 4x^2) = -7 + 9x$; $\ker L = \mathcal{L}\{(x + 1)^2\}$, $\operatorname{im} L = \mathbb{R}_1[x]$, $L$ is neither injective nor surjective; in the basis $B'$ the matrix is diagonal with $-2$, $-1$, $0$ on the diagonal, so $L$ only multiplies each vector of the basis $B'$ by a number, the third by $0$ (this one spans the kernel).

### Task 2

State precisely the dimension formula with all its assumptions. Then justify: (a) which values $\dim \ker L$ can take for a linear map $L\colon \mathbb{R}^5 \to \mathbb{R}^3$; (b) whether there exists a linear map $L\colon \mathbb{R}^4 \to \mathbb{R}^4$ with $\ker L = \operatorname{im} L$, and whether there exists such a map $\mathbb{R}^3 \to \mathbb{R}^3$; (c) that a linear map is injective if and only if $\ker L = \{\mathbf{0}\}$.

**Rešitev:**

1. Formula: let $U$ and $V$ be vector spaces, $U$ finite-dimensional, and $L\colon U \to V$ linear. Then $\dim \ker L + \dim \operatorname{im} L = \dim U$. On the right is the dimension of the **domain**; the formula says nothing about the dimension of $V$.
2. (a) The image is a subspace of $\mathbb{R}^3$, so $\dim \operatorname{im} L \in \{0, 1, 2, 3\}$. From the formula $\dim \ker L = 5 - \dim \operatorname{im} L \in \{2, 3, 4, 5\}$. The kernel always has dimension at least $2$, so $L$ is never injective; the value $2$ is attained exactly by a surjective $L$, the value $5$ by the zero map.
3. (b) If $\ker L = \operatorname{im} L$, they have the same dimension $k$, and the formula gives $2k = \dim U$. For $U = \mathbb{R}^3$ we would need $2k = 3$, which is impossible for an integer $k$: there is no such map.
4. For $U = \mathbb{R}^4$ we have $k = 2$ and the map exists, for example $L(x_1, x_2, x_3, x_4) = (x_3, x_4, 0, 0)$. Its kernel consists of the vectors with $x_3 = x_4 = 0$, that is, $\mathcal{L}\{e_1, e_2\}$; its image consists of the vectors of the form $(a, b, 0, 0)$, that is, again $\mathcal{L}\{e_1, e_2\}$.
5. (c) Direction $\Rightarrow$: let $L$ be injective and $u \in \ker L$. Then $L(u) = \mathbf{0} = L(\mathbf{0})$, and by injectivity $u = \mathbf{0}$.
6. Direction $\Leftarrow$: let $\ker L = \{\mathbf{0}\}$ and $L(u) = L(v)$. By linearity $L(u - v) = L(u) - L(v) = \mathbf{0}$, that is, $u - v \in \ker L$, so $u - v = \mathbf{0}$ and $u = v$.
7. Conclusion: the dimension of the kernel is determined by the dimension of the domain and the rank; the equality $\ker L = \operatorname{im} L$ is possible only in a space of even dimension; injectivity needs to be checked only at the zero vector.

### Task 3

For a real number $t$ let $L_t\colon \mathbb{R}^3 \to \mathbb{R}^3$, $L_t(\mathbf{x}) = A_t\mathbf{x}$, with the matrix $A_t = \begin{bmatrix} 1 & 1 & t \\ 1 & t & 1 \\ t & 1 & 1 \end{bmatrix}$. (a) For which $t$ is $L_t$ invertible? (b) For all other $t$ find bases of the kernel and the image.

**Rešitev:**

1. Expansion of the determinant along the first row: $\det A_t = 1 \cdot (t - 1) - 1 \cdot (1 - t) + t \cdot (1 - t^2) = -t^3 + 3t - 2$.
2. The zero $t = 1$: $-1 + 3 - 2 = 0$. After dividing by $(t - 1)$ we get $-t^3 + 3t - 2 = -(t - 1)(t^2 + t - 2) = -(t - 1)^2(t + 2)$.
3. (a) $L_t$ is invertible if and only if $\det A_t \neq 0$, that is, for all $t$ except $t = 1$ and $t = -2$. Then $\ker L_t = \{\mathbf{0}\}$ and $\operatorname{im} L_t = \mathbb{R}^3$.
4. (b) $t = 1$: all three rows are $(1, 1, 1)$, the rank is $1$. The kernel is the plane $x_1 + x_2 + x_3 = 0$ with $x_2, x_3$ free: a basis is $(-1, 1, 0)$, $(-1, 0, 1)$. The image is the span of the only independent column: $\operatorname{im} L_1 = \mathcal{L}\{(1, 1, 1)\}$. Dimensions: $2 + 1 = 3$.
5. $t = -2$: $A_{-2} = \begin{bmatrix} 1 & 1 & -2 \\ 1 & -2 & 1 \\ -2 & 1 & 1 \end{bmatrix}$. Elimination: $V_2 - V_1 = (0, -3, 3)$, $V_3 + 2V_1 = (0, 3, -3)$, then $V_3 + V_2 = (0, 0, 0)$. The rank is $2$, and the leading elements are in the 1st and 2nd columns.
6. Kernel: from the second row $x_2 = x_3$, from the first $x_1 = -x_2 + 2x_3 = x_3$. So $\ker L_{-2} = \mathcal{L}\{(1, 1, 1)\}$. Check: the sum of each row of the matrix $A_{-2}$ is $1 + 1 - 2 = 0$.
7. Image: the original columns $(1, 1, -2)$ and $(1, -2, 1)$. The sum of the components of each column is $0$, so $\operatorname{im} L_{-2}$ is the plane $y_1 + y_2 + y_3 = 0$. Dimensions: $1 + 2 = 3$.
8. Answer: $L_t$ is invertible for $t \notin \{1, -2\}$. For $t = 1$ the kernel is the plane $x_1 + x_2 + x_3 = 0$ and the image is the line $\mathcal{L}\{(1, 1, 1)\}$; for $t = -2$ it is the other way round, the kernel is the line $\mathcal{L}\{(1, 1, 1)\}$ and the image is the plane $y_1 + y_2 + y_3 = 0$.

## Drugače: Na sliki

Draw a square grid on paper and, at the origin, the arrows $e_1$ (right) and $e_2$ (up).

- A linear map **reshapes** the grid but preserves three things: the origin stays in place, lines remain lines, and parallel lines remain parallel and equally spaced.
- Where $e_1$ and $e_2$ go determines everything. The squares become parallelograms with sides $L(e_1)$ and $L(e_2)$. These two arrows are the columns of the matrix.
- If the parallelogram is flattened into a line segment, the image is only a line. A whole line of vectors then collapses into $\mathbf{0}$: this is the kernel.

A change of basis is like a new, slanted grid on the same paper. The point stays in the same place; only the “street numbers” by which you find it change.

## Drugače: Korak za korakom s številkami

A recipe for the kernel and image of a matrix $A$ of size $m \times n$:

1. Use Gaussian elimination to bring $A$ into echelon form.
2. Mark the columns with leading elements. Their number $r$ is the rank.
3. **Image:** take the marked columns from the *original* matrix. This is a basis of the image, $\dim \operatorname{im} = r$.
4. **Kernel:** the unmarked columns give the free variables. Give each of them in turn the value $1$ and the other free ones $0$, and calculate the leading variables. The vectors obtained are a basis of the kernel, $\dim \ker = n - r$.
5. Check: $r + (n - r) = n$, and $A$ times each vector of the kernel is $\mathbf{0}$.

A recipe for a change of basis:

1. Write the new basis vectors into columns: you get $P$.
2. Calculate $P^{-1}$ (for $2 \times 2$: swap the diagonal elements, change the sign of the off-diagonal ones, divide by $\det P$).
3. Calculate $A' = P^{-1}(AP)$.
4. Check: the $j$-th column of $A'$ contains the coordinates of $L(b_j)$ in the new basis.

## Drugače: Bolj natančno

**Theorem on the dimension of the kernel and the image.** Let $\dim U = n$ and let $L\colon U \to V$ be linear. We choose a basis $w_1, \ldots, w_k$ of the kernel and extend it to a basis $w_1, \ldots, w_k, u_{k+1}, \ldots, u_n$ of the space $U$. We claim that $L(u_{k+1}), \ldots, L(u_n)$ is a basis of the image.

*Spanning.* For $u = \sum \alpha_i w_i + \sum \beta_j u_j$ we have $L(u) = \sum \beta_j L(u_j)$, because $L(w_i) = \mathbf{0}$.

*Independence.* From $\sum \beta_j L(u_j) = \mathbf{0}$ it follows that $L\big(\sum \beta_j u_j\big) = \mathbf{0}$, so $\sum \beta_j u_j \in \ker L$ and it is equal to $\sum \gamma_i w_i$. Since all the $w_i$ and $u_j$ together form a basis, all $\beta_j = 0$.

So $\dim \operatorname{im} L = n - k$. A consequence for $L\colon U \to U$: $L$ is injective $\iff$ surjective $\iff$ invertible. For a square matrix this is the same as $\det A \neq 0$.

**Composition.** If $L$ and $K$ have matrices $A$ and $M$ in the corresponding bases, then $K \circ L$ has the matrix $MA$. This is why matrix multiplication is defined the way it is.

**Derivation of $A' = P^{-1}AP$.** From $[u]_B = P[u]_{B'}$ and $[L(u)]_B = A[u]_B$ we get $[L(u)]_{B'} = P^{-1}[L(u)]_B = P^{-1}AP\,[u]_{B'}$. The matrices $A$ and $A'$ are **similar**. Similar matrices have the same determinant and rank, since they describe the same map.

## Preveri se

? What is the kernel of a linear map $L\colon U \to V$?
- The set of all vectors $L(u)$ for $u \in U$.
~ This is the image of the map. The kernel consists of the vectors that are mapped to $\mathbf{0}$.
+ The set of all $u \in U$ for which $L(u) = \mathbf{0}$.
- The set of all $v \in V$ that are not in the image.
~ This set is not even a subspace (it does not contain $\mathbf{0}$). The kernel lies in the domain $U$.
> The kernel is a subspace of the domain; $L$ is injective if and only if the kernel is $\{\mathbf{0}\}$.

? Is $f\colon \mathbb{R} \to \mathbb{R}$, $f(x) = 2x + 1$, a linear map?
- Yes, because its graph is a line.
~ The graph is a line, but it does not pass through the origin. A linear map must send $0$ to $0$.
- Yes, because it is a polynomial of degree one.
~ The name “linear function” from secondary school does not match the concept of a linear map. The constant term $1$ spoils linearity.
+ No, because $f(0) = 1 \neq 0$.
> The only linear maps $\mathbb{R} \to \mathbb{R}$ are $x \mapsto kx$. For example $f(1 + 1) = 5$, $f(1) + f(1) = 6$.

? A linear map $L\colon \mathbb{R}^4 \to \mathbb{R}^3$ is surjective. What is $\dim \ker L$?
- $0$
~ Surjectivity does not mean injectivity. Going from $\mathbb{R}^4$ to $\mathbb{R}^3$, something is always erased.
+ $1$
- $3$
~ $3$ is the dimension of the image. The dimension of the kernel is the difference $\dim U - \dim \operatorname{im} L$.
- $7$
~ We do not add the dimensions. The formula is $\dim \ker L + \dim \operatorname{im} L = \dim U$.
> Surjective means $\operatorname{im} L = \mathbb{R}^3$, so $\dim \ker L = 4 - 3 = 1$.

? What is the matrix of the map $L(x, y) = (x + y,\ 2y)$ in the standard basis?
- $\begin{bmatrix} 1 & 0 \\ 1 & 2 \end{bmatrix}$
~ This is the transposed matrix: you wrote the images $L(e_1) = (1, 0)$ and $L(e_2) = (1, 2)$ into rows instead of columns.
+ $\begin{bmatrix} 1 & 1 \\ 0 & 2 \end{bmatrix}$
- $\begin{bmatrix} 1 & 1 \\ 2 & 0 \end{bmatrix}$
~ The coefficient $2$ belongs to $y$, so it is in the second column. Check $L(0, 1) = (1, 2)$.
> $L(e_1) = (1, 0)$ is the first column, $L(e_2) = (1, 2)$ the second column.

? A basis of the plane is $b_1 = (1, 1)$, $b_2 = (1, -1)$. What are the coordinates of the vector $(6, 2)$ in this basis?
- $(8, 4)$
~ This is $P \cdot (6, 2)$. The matrix $P$ converts from new coordinates to old ones; for the new ones you need $P^{-1}$.
- $(6, 2)$
~ These are the coordinates in the standard basis. In the new basis they are different, because the basis vectors are different.
+ $(4, 2)$
- $(2, 4)$
~ You swapped the order: the first coordinate belongs to $b_1$. Check: $2b_1 + 4b_2 = (6, -2)$.
> We solve $a(1, 1) + b(1, -1) = (6, 2)$: $a + b = 6$, $a - b = 2$, so $a = 4$, $b = 2$. Check: $4b_1 + 2b_2 = (6, 2)$.

:::simboli
L | linear map | L(u + v) = L(u) + L(v) | | L: U → V
u, v | vectors of the space U
\lambda | scalar (a real number)
\alpha | coordinate of the vector u in the basis B | u = \alpha_1 u_1 + \ldots + \alpha_n u_n | | α₁, …, αₙ
u_1, u_n, u_j | basis vectors of the space U
U | vector space (domain of the map L)
B | basis of the space U | B = \{u_1, \ldots, u_n\} | | in a change of basis, the old (standard) basis
C | basis of the space V | C = \{v_1, \ldots, v_m\}
A | matrix of the map L with respect to the bases B and C | [L(u)]_C = A\,[u]_B
P | change-of-basis matrix from the basis B' to the basis B | [u]_B = P\,[u]_{B'} | | the new basis vectors, written in the old basis, in the columns
B' | new basis | B' = \{b_1, b_2\}
A' | matrix of the map in the new basis B' | A' = P^{-1} A P
b_1, b_2 | vectors of the new basis B'
j | index of a column of the matrix
e_j | j-th vector of the standard basis
D | differentiation of polynomials | D(p) = p'
p | polynomial of degree at most 2
:::
