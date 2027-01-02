---
izvirnik: 2ca44fd4549b
---
## Numbers and divisibility

| | |
|---|---|
| Divisibility by $2$, $4$, $8$ | the last digit, the last two or the last three digits are divisible by $2$, $4$ or $8$ respectively |
| Divisibility by $3$ and $9$ | the sum of the digits is divisible by $3$ or $9$ respectively; the remainder on division by $9$ equals the remainder of the sum of the digits |
| Divisibility by $11$ | the alternating sum of the digits (first minus second plus third …) is divisible by $11$ |
| Divisibility by a composite number | a number is divisible by a product of coprime numbers if it is divisible by each factor (e.g. $36 = 4 \cdot 9$) |
| Writing a number by its digits | $\overline{ab} = 10 a + b$, $\; \overline{abc} = 100 a + 10 b + c$, $\; \overline{ba} - \overline{ab} = 9 (b - a)$ |
| Number of divisors | $n = p^a q^b r^c$ has $(a + 1)(b + 1)(c + 1)$ divisors |
| Last digits of powers | they repeat in a cycle; the position in the cycle is the remainder of the exponent on division by the length of the cycle |

:::simboli
a, b, c | digits (for the number of divisors: exponents of the prime factors) | | |
n | natural number | n = p^a q^b r^c | |
p, q, r | different primes (prime factors of the number $n$) | | |
:::

## Euclidean algorithm and Diophantine equations

| | |
|---|---|
| $D$ and $v$ | $D(a, b) \cdot v(a, b) = a \cdot b$ |
| Euclidean algorithm | $a = q b + r$ ($0 \le r < b$), $\; D(a, b) = D(b, r)$ |
| Linear combination | if $d \mid a$ and $d \mid b$, then $d \mid a x + b y$ |
| Bézout's identity | $a x + b y = D(a, b)$ has integer solutions $x$, $y$ (the Euclidean algorithm backwards) |
| Linear Diophantine equation | $a x + b y = c$ is solvable if and only if $D(a, b) \mid c$ |
| | all solutions: $x = x_0 + \dfrac{b}{d} t$, $\; y = y_0 - \dfrac{a}{d} t$, $\; d = D(a, b)$ |
| Factorisation | $x y = c$ or $(x - k)(y - k) = c$: try all pairs of divisors of the number $c$ |

:::simboli
a, b | natural numbers (in a Diophantine equation, coefficients) | | | for the Euclidean algorithm $a \ge b$
c | integer on the right-hand side of the equation | | |
D | highest common factor (HCF) | | | $D(a, b)$
v | lowest common multiple (LCM) | | | $v(a, b)$
q | quotient when $a$ is divided by $b$ | | |
r | remainder when $a$ is divided by $b$ | r = a - q b | |
d | common factor of the numbers $a$ and $b$ (in the solutions: $D(a, b)$) | | |
x, y | integer unknowns | | | $x_0$, $y_0$: one solution
t | any integer | | |
k | integer obtained by completing the product | | |
:::

## Congruences and primes

| | |
|---|---|
| Congruence | $a \equiv b \pmod{m} \iff m \mid a - b$ |
| Modular arithmetic | from $a \equiv b$ and $c \equiv d \pmod{m}$ it follows that $a + c \equiv b + d$, $\; a c \equiv b d$, $\; a^k \equiv b^k \pmod{m}$ |
| Quadratic residues | modulo $3$: $0$, $1$; modulo $4$: $0$, $1$; modulo $8$: $0$, $1$, $4$ (the square of an odd number $\equiv 1$) |
| Cubes | modulo $9$: $0$, $1$, $8$ |
| Fermat's little theorem | $a^{p-1} \equiv 1 \pmod{p}$ if $p \nmid a$; for every $a$ we have $a^p \equiv a \pmod{p}$ |
| Euler's theorem | $a^{\varphi(m)} \equiv 1 \pmod{m}$ if $D(a, m) = 1$ |
| Euler's totient function | $\varphi(m) = m \left(1 - \dfrac{1}{p_1}\right) \cdots \left(1 - \dfrac{1}{p_r}\right)$, $\; \varphi(p^k) = p^k - p^{k-1}$ |
| Order | $a^k \equiv 1 \pmod{m} \iff \mathrm{ord}_m(a) \mid k$; $\; \mathrm{ord}_m(a) \mid \varphi(m)$ |
| Powers in a cycle | if $a^e \equiv 1 \pmod{m}$, then $a^{e k + s} \equiv a^s \pmod{m}$ |
| Legendre's formula | $v_p(n!) = \left\lfloor \dfrac{n}{p} \right\rfloor + \left\lfloor \dfrac{n}{p^2} \right\rfloor + \left\lfloor \dfrac{n}{p^3} \right\rfloor + \dots$ |
| Lifting the exponent (LTE) | $v_p(a^n - b^n) = v_p(a - b) + v_p(n)$ for odd $p$, $p \mid a - b$, $p \nmid a b$ |
| | $v_2(a^n - b^n) = v_2(a - b) + v_2(a + b) + v_2(n) - 1$ for odd $a$, $b$ and even $n$ |

:::simboli
a, b, c, d | integers | | |
m | modulus (a natural number) | | | $m \ge 2$
k | exponent (a natural number) | | | for $\varphi(p^k)$ the exponent of the prime
p | prime | | | $p_1, \dots, p_r$: the different prime factors of the number $m$
r | number of different prime factors of the modulus $m$ | | |
\varphi | Euler's totient function: how many numbers from $1$ to $m$ are coprime to $m$ | | |
D | highest common factor (HCF) | | |
\mathrm{ord} | order of the number $a$ modulo $m$: the smallest $k > 0$ for which $a^k \equiv 1$ | | |
e | exponent for which $a^e \equiv 1$ | | |
s | remainder of the exponent on division by $e$ | | |
n | natural number | | |
v_p | exponent of the prime $p$ in the factorisation of a number | | |
v_2 | exponent of 2 in the factorisation of a number | | |
:::

## Inequalities

| | |
|---|---|
| A square is non-negative | $(a - b)^2 \ge 0$, so $a^2 + b^2 \ge 2 a b$; $\; a^2 + b^2 + c^2 \ge a b + b c + c a$ |
| Means of two numbers | $K \ge A \ge G \ge H$ for $a, b > 0$, with equality exactly when $a = b$ |
| | $K = \sqrt{\dfrac{a^2 + b^2}{2}}$, $\; A = \dfrac{a + b}{2}$, $\; G = \sqrt{a b}$, $\; H = \dfrac{2 a b}{a + b}$ |
| AM-GM | $\dfrac{a_1 + a_2 + \dots + a_n}{n} \ge \sqrt[n]{a_1 a_2 \cdots a_n}$ for $a_i > 0$; $\; u + w \ge 2 \sqrt{u w}$, $\; u + \dfrac{1}{u} \ge 2$ |
| Cauchy-Schwarz | $(a_1 b_1 + \dots + a_n b_n)^2 \le (a_1^2 + \dots + a_n^2)(b_1^2 + \dots + b_n^2)$, equality when $b_i = t a_i$ |
| Engel form | $\dfrac{x_1^2}{y_1} + \dots + \dfrac{x_n^2}{y_n} \ge \dfrac{(x_1 + \dots + x_n)^2}{y_1 + \dots + y_n}$ for $y_i > 0$ |
| Chebyshev's inequality | $n (a_1 b_1 + \dots + a_n b_n) \ge (a_1 + \dots + a_n)(b_1 + \dots + b_n)$ for sequences ordered in the same way |
| Rearrangement inequality | the sum $a_1 b_{i_1} + \dots + a_n b_{i_n}$ is greatest when the sequences are ordered in the same way, and smallest when they are ordered in opposite ways |
| Triangle inequality | $\lvert x + y \rvert \le \lvert x \rvert + \lvert y \rvert$; in a triangle $a + b > c$ |

:::simboli
a, b, c | real numbers (positive for the means; in a triangle, the side lengths) | | |
K | quadratic mean | K = \sqrt{\dfrac{a^2 + b^2}{2}} | |
A | arithmetic mean | A = \dfrac{a + b}{2} | |
G | geometric mean | G = \sqrt{a b} | |
H | harmonic mean | H = \dfrac{2 a b}{a + b} | |
n | number of terms | | |
a_i, b_i | terms of the sequences | | | $a_1, \dots, a_n$ and $b_1, \dots, b_n$
i | index of the term | | | $i_1, \dots, i_n$: the numbers $1, \dots, n$ in any order
u, w | positive numbers | | |
t | factor of proportionality | | |
x_i, y_i | real numbers (for the Engel form $y_i > 0$) | | |
x, y | real numbers | | |
:::

## Polynomials

| | |
|---|---|
| Vieta's formulas (degree 2) | $a x^2 + b x + c$: $\; x_1 + x_2 = -\dfrac{b}{a}$, $\; x_1 x_2 = \dfrac{c}{a}$ |
| | $x_1^2 + x_2^2 = (x_1 + x_2)^2 - 2 x_1 x_2$ |
| Vieta's formulas (degree 3) | $a x^3 + b x^2 + c x + d$: $\; x_1 + x_2 + x_3 = -\dfrac{b}{a}$, $\; x_1 x_2 + x_2 x_3 + x_3 x_1 = \dfrac{c}{a}$, $\; x_1 x_2 x_3 = -\dfrac{d}{a}$ |
| Remainder theorem | $p(x) = (x - x_0)\, q(x) + p(x_0)$; $x_0$ is a zero if and only if $(x - x_0) \mid p(x)$ |
| Integer zeros | an integer zero of a polynomial with integer coefficients divides the constant term |

:::simboli
a | leading coefficient of the polynomial | | | $a \ne 0$
b, c | coefficients of the polynomial | | |
d | constant term of the polynomial of degree 3 | | |
x | variable of the polynomial | | |
x_1, x_2, x_3 | zeros of the polynomial | | |
x_0 | number that we substitute into the polynomial | | |
p | polynomial | | |
q | quotient when the polynomial is divided by $x - x_0$ | | |
:::

## Sequences and induction

| | |
|---|---|
| Sums | $1 + 2 + \dots + n = \dfrac{n (n + 1)}{2}$, $\; 1^2 + 2^2 + \dots + n^2 = \dfrac{n (n + 1)(2 n + 1)}{6}$ |
| | $1 + 3 + \dots + (2 n - 1) = n^2$, $\; 1 + q + \dots + q^{n-1} = \dfrac{q^n - 1}{q - 1}$ ($q \ne 1$) |
| First-order recurrence | $a_{n+1} = q\, a_n + d$: equilibrium $L = \dfrac{d}{1 - q}$, $\; a_n - L = q^n (a_0 - L)$ |
| Second-order recurrence | $a_{n+2} = b\, a_{n+1} + c\, a_n$: $\; r^2 = b r + c$, $\; a_n = A r_1^{\,n} + B r_2^{\,n}$ ($r_1 \ne r_2$) |
| Induction | base case (true for the first $n$) and step ($n$ implies $n + 1$); strong induction: all smaller cases imply $n$ |

:::simboli
n | natural number (index of the term) | | |
q | factor by which the previous term is multiplied (common ratio of a geometric sequence) | | | $q \ne 1$
a_n | $n$-th term of the sequence | | |
a_0 | initial term | | |
a_{n+1}, a_{n+2} | the next term and the one after it | | |
d | constant added at each step | | |
L | equilibrium (fixed point) | L = \dfrac{d}{1 - q} | |
b, c | coefficients of the second-order recurrence | | |
r | root of the characteristic equation | r^2 = b r + c | | $r_1$, $r_2$: the two roots
A, B | constants determined by the initial terms | | |
:::

## Combinatorics and graphs

| | |
|---|---|
| Sum and product rules | separate cases: add; successive independent choices: multiply |
| Permutations | $n!$; with repetition $\dfrac{n!}{k_1!\, k_2! \cdots k_r!}$ |
| Variations (ordered selections) | $\dfrac{n!}{(n - k)!}$; with repetition $n^k$ |
| Combinations | $\dbinom{n}{k} = \dfrac{n!}{k!\,(n - k)!}$, $\; \dbinom{n}{k} = \dbinom{n}{n - k}$, $\; \dbinom{n}{k} = \dbinom{n - 1}{k - 1} + \dbinom{n - 1}{k}$ |
| Binomial theorem | $(x + y)^n = \sum_{k=0}^{n} \dbinom{n}{k} x^{n-k} y^k$, $\; \sum_{k=0}^{n} \dbinom{n}{k} = 2^n$ |
| Paths in a grid | $N = \dbinom{m + n}{n}$ ($m$ steps right and $n$ up) |
| Rectangles in a grid | $N = \dbinom{a + 1}{2} \dbinom{b + 1}{2}$ in a grid of $a \times b$ squares |
| Diagonals of an $n$-gon | $N = \dfrac{n (n - 3)}{2}$ |
| Stars and bars | $N = \dbinom{n + k - 1}{k - 1}$ for $n$ identical objects in $k$ boxes (boxes may be empty) |
| Inclusion–exclusion | $\lvert A \cup B \rvert = \lvert A \rvert + \lvert B \rvert - \lvert A \cap B \rvert$ |
| | $\lvert A \cup B \cup C \rvert = \lvert A \rvert + \lvert B \rvert + \lvert C \rvert - \lvert A \cap B \rvert - \lvert B \cap C \rvert - \lvert C \cap A \rvert + \lvert A \cap B \cap C \rvert$ |
| Pigeonhole principle | $N$ objects in $k$ boxes: some box contains at least $\left\lceil \dfrac{N}{k} \right\rceil$ objects |
| Handshaking lemma | $d(v_1) + d(v_2) + \dots + d(v_n) = 2 m$; the number of vertices of odd degree is even |
| Ramsey number | $R(3, 3) = 6$ |

:::simboli
n | number of elements (in a grid: number of steps up; in a graph: number of vertices) | | | for diagonals the number of vertices of the $n$-gon
k | number of chosen elements (for stars and bars: number of boxes) | | | for the pigeonhole principle the number of boxes
k_1, k_r | numbers of repetitions of the individual elements | | | $k_1 + k_2 + \dots + k_r = n$
r | number of different kinds of elements | | |
x, y | terms of the binomial | | |
N | number of possibilities (for the pigeonhole principle: number of objects) | | |
m | number of steps to the right (in a graph: number of edges) | | |
a, b | number of columns and rows of the grid | | |
A, B, C | finite sets | | | $\lvert A \rvert$: number of elements of the set $A$
d | degree of a vertex (number of edges from it) | | |
v_1, v_2, v_n | vertices of the graph | | |
R | Ramsey number | | | among $6$ people there are always $3$ mutual acquaintances or $3$ mutual strangers
:::

## Angles and figures

| | |
|---|---|
| Sum of angles | triangle $180^\circ$; $n$-gon $(n - 2) \cdot 180^\circ$; exterior angles of an $n$-gon together $360^\circ$ |
| Regular $n$-gon | interior angle $\alpha = \dfrac{(n - 2) \cdot 180^\circ}{n}$, exterior angle $\alpha' = \dfrac{360^\circ}{n}$ |
| Exterior angle of a triangle | equals the sum of the non-adjacent interior angles |
| Pythagoras' theorem | $a^2 + b^2 = c^2$; distance between points $d = \sqrt{\Delta x^2 + \Delta y^2}$ |
| Area of a triangle | $P = \dfrac{a v_a}{2} = \dfrac{a b \sin \gamma}{2}$, $\; P = \sqrt{s (s - a)(s - b)(s - c)}$ |
| Parallelogram, trapezium | $P = a v_a$, $\; P = \dfrac{(a + c) v}{2}$ |
| Similar figures | ratio of lengths $k$: ratio of areas $k^2$, ratio of volumes $k^3$ |
| Angle bisector | divides the opposite side in the ratio of the adjacent sides: $\dfrac{BD}{DC} = \dfrac{c}{b}$ |
| Symmetry | a figure that is mapped onto itself by a rotation through $\dfrac{360^\circ}{n}$ has rotational symmetry of order $n$ |
| Clocks | hour hand $30^\circ$ per hour and $0.5^\circ$ per minute, minute hand $6^\circ$ per minute |

:::simboli
n | number of vertices (sides) of the polygon | | | for symmetry: how many times the figure coincides with itself in a full turn
\alpha | interior angle (in a triangle, at vertex $A$) | | |
\alpha' | exterior angle | | |
a, b | two shorter sides of a right-angled triangle (in a general triangle the sides $BC$ and $CA$; for a trapezium $a$ and $c$ are the parallel sides) | | |
c | hypotenuse (side $AB$) | | |
d | distance between points | | |
\Delta x, \Delta y | differences between the coordinates of the points | | |
P | area | | |
v_a | height to side $a$ | | |
v | height of the trapezium | | |
\gamma | angle at vertex $C$ | | |
s | semi-perimeter of the triangle | s = \dfrac{a + b + c}{2} | |
k | scale factor of similarity | | |
B, C | vertices of the triangle | | |
D | intersection of the angle bisector at $A$ with side $BC$ | | |
:::

## Triangle and circle

| | |
|---|---|
| Notable points | $O$ circumcentre, $S$ incentre, $T$ centroid, $V$ orthocentre |
| Radii | $r = \dfrac{P}{s}$, $\; R = \dfrac{a b c}{4 P}$; right-angled triangle: $R = \dfrac{c}{2}$, $\; r = \dfrac{a + b - c}{2}$ |
| Sine rule | $\dfrac{a}{\sin \alpha} = \dfrac{b}{\sin \beta} = \dfrac{c}{\sin \gamma} = 2 R$ |
| Centroid | $x_T = \dfrac{x_A + x_B + x_C}{3}$, $\; y_T = \dfrac{y_A + y_B + y_C}{3}$; divides the median in the ratio $2 : 1$ |
| Euler line | $O$, $T$, $V$ lie on a line, $\lvert VT \rvert = 2 \lvert TO \rvert$; $\; \lvert AV \rvert = 2 \lvert O M_a \rvert$ |
| Inscribed and central angles | $\varphi = \dfrac{\omega}{2}$; inscribed angles on the same chord and on the same side of it are equal |
| Thales' theorem | an inscribed angle on a diameter is a right angle |
| Cyclic quadrilateral | $\alpha + \gamma = \beta + \delta = 180^\circ$ |
| Tangential quadrilateral | $a + c = b + d$ |
| Power of a point | $p = \lvert OP \rvert^2 - r^2$; outside the circle $p = PA \cdot PB = PT^2$, inside $PA \cdot PB = -p$ |
| Radical axis | the points with equal power with respect to both circles; the three radical axes of three circles whose centres are not collinear meet at one point |
| Ceva's theorem | $AD$, $BE$, $CF$ through the same point: $\dfrac{BD}{DC} \cdot \dfrac{CE}{EA} \cdot \dfrac{AF}{FB} = 1$ |
| Menelaus' theorem | $D$, $E$, $F$ on the same line: $\dfrac{BD}{DC} \cdot \dfrac{CE}{EA} \cdot \dfrac{AF}{FB} = 1$ |

:::simboli
O | circumcentre (for the power of a point: centre of the circle) | | |
S | incentre | | |
T | centroid (for the power of a point: point of contact of the tangent from $P$) | | |
V | orthocentre | | |
r | radius of the inscribed circle (for the power of a point: radius of the circle) | r = \dfrac{P}{s} | |
R | radius of the circumscribed circle | R = \dfrac{a b c}{4 P} | |
P | area of the triangle (for the power of a point: the point whose power we calculate) | | |
s | semi-perimeter | s = \dfrac{a + b + c}{2} | |
a, b, c | sides $BC$, $CA$, $AB$ (in a right-angled triangle $c$ is the hypotenuse; for a quadrilateral, consecutive sides) | | |
d | fourth side of the quadrilateral | | |
\alpha, \beta, \gamma, \delta | interior angles at vertices $A$, $B$, $C$, $D$ | | |
A, B, C | vertices of the triangle (for the power of a point: $A$, $B$ are the intersections of the secant with the circle) | | |
x_A, x_B, x_C | first coordinates of the vertices | | |
y_A, y_B, y_C | second coordinates of the vertices | | |
x_T, y_T | coordinates of the centroid | | |
M_a | midpoint of side $BC$ | | |
\varphi | inscribed angle | \varphi = \dfrac{\omega}{2} | |
\omega | central angle on the same chord | | |
p | power of the point $P$ | p = \lvert OP \rvert^2 - r^2 | | positive outside, negative inside the circle
D, E, F | points on the lines through the sides $BC$, $CA$, $AB$ | | |
:::

## Word problems

| | |
|---|---|
| Working together | $\dfrac{1}{t} = \dfrac{1}{t_1} + \dfrac{1}{t_2}$ |
| Meeting, catching up | $t = \dfrac{d}{v_1 + v_2}$, $\; t = \dfrac{d}{v_1 - v_2}$ |
| Average speed | $\bar{v} = \dfrac{s_1 + s_2}{t_1 + t_2}$; for equal distances $\bar{v} = \dfrac{2 v_1 v_2}{v_1 + v_2}$ |
| Mixtures | $\dfrac{w_1 m_1 + w_2 m_2}{m_1 + m_2} = w$ |
| Ages | the difference in ages is constant |
| Calendar | an ordinary year has $365 = 52 \cdot 7 + 1$ days; a year is a leap year if its number is divisible by $4$, but century years only if they are divisible by $400$ |

:::simboli
t | time when working together (for meeting: time until they meet or until one catches up) | | |
t_1, t_2 | time each needs to do the work alone (for average speed: time of each section) | | |
d | initial distance between the two | | |
v_1, v_2 | speeds of the two (for average speed: speeds in the sections) | | | when catching up $v_1 > v_2$
\bar{v} | average speed | | |
s_1, s_2 | lengths of the sections of the journey | | |
w_1, w_2 | fractions of the substance in the mixtures being mixed | | |
m_1, m_2 | masses of the mixtures being mixed | | |
w | fraction of the substance in the new mixture | | |
:::
