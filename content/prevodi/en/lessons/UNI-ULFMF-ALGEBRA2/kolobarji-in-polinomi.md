---
izvirnik: e18006f81357
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A clock shows $10$. What will it show in $5$ hours? Not $15$, but $3$. On a piano you play the note C and go up by $17$ semitones. You land on the note F, only an octave higher, because $17 = 1 \cdot 12 + 5$ and F is five semitones above C.

Two different worlds, the same idea: you calculate with **remainders on division by $12$**. This “arithmetic of remainders” has surprising properties. If you climb from C in fifths ($7$ semitones), you visit all $12$ notes before you return (the circle of fifths). But if you climb in major thirds ($4$ semitones), you return to C after three steps: C, E, G$\sharp$, C. Three thirds are “nothing”: $3 \cdot 4 \equiv 0 \pmod{12}$, although neither $3$ nor $4$ is zero.

The same question arises with polynomials: when does division leave no remainder, how many zeros does a polynomial have, what can we divide by. The answer depends on the kind of structure in which you calculate: in a **ring** or in a **field**. This is the basis for coding (CDs, QR codes), cryptography and the construction of the complex numbers.

## Razlaga

**1. A tempting idea.** From secondary school you know that a polynomial of degree $2$ has at most two zeros. Let us test this in the world of the clock. Find all $x \in \{0, 1, \dots, 11\}$ for which $x^2 \equiv 1 \pmod{12}$, that is, the zeros of the polynomial $x^2 - 1$:

- $1^2 = 1$,
- $5^2 = 25 = 2 \cdot 12 + 1$,
- $7^2 = 49 = 4 \cdot 12 + 1$,
- $11^2 = 121 = 10 \cdot 12 + 1$.

Four zeros of a polynomial of degree $2$! So the rule “at most $n$ zeros” is not a law of nature. It holds only in structures with an additional property. To find it, we must first say precisely where we are calculating.

**2. Rings.** A **ring** is a set $R$ with two operations, $+$ and $\cdot$, where $(R, +)$ is an Abelian group, multiplication is associative and the distributive laws $a(b + c) = ab + ac$, $(a + b)c = ac + bc$ hold. Mostly we will work with **commutative rings with identity** ($ab = ba$, there is a $1$). Examples: the integers $\mathbb{Z}$; the remainders $\mathbb{Z}_n = \{0, 1, \dots, n-1\}$ with arithmetic modulo $n$; the polynomials $R[x]$ with coefficients in $R$. The square matrices form a ring that is not commutative.

**3. Where it went wrong.** An element $a \neq 0$ is a **zero divisor** if there is a $b \neq 0$ with $ab = 0$. In $\mathbb{Z}_{12}$ examples are $3$ and $4$ (three major thirds). A commutative ring with no zero divisors (and with $1 \neq 0$) is an **integral domain**. An element $a$ is **invertible** (a unit) if there is a $b$ with $ab = 1$.

Which intervals visit all $12$ notes? Those that are invertible in $\mathbb{Z}_{12}$. The step $k$ visits $12/\gcd(k, 12)$ different notes:

| step $k$ (semitones) | interval | different notes | $\gcd(k, 12)$ |
|---|---|---|---|
| $1$ | semitone | $12$ | $1$ |
| $3$ | minor third | $4$ | $3$ |
| $4$ | major third | $3$ | $4$ |
| $7$ | fifth | $12$ | $1$ |

In general $k$ is invertible in $\mathbb{Z}_n$ if and only if $\gcd(k, n) = 1$. Otherwise (for $k \not\equiv 0$) it is a zero divisor.

:::premisli
Why does a zero divisor in a ring destroy the rule “at most $n$ zeros”? Hint: $x^2 - 1 = (x - 1)(x + 1)$.
---
From $(x - 1)(x + 1) = 0$ we would like to conclude that $x - 1 = 0$ or $x + 1 = 0$. Only a ring with no zero divisors is allowed to do that. For $x = 5$ we have $(5 - 1)(5 + 1) = 4 \cdot 6 = 24 \equiv 0 \pmod{12}$, although neither of the factors is zero.
:::

**4. Fields.** A **field** is a commutative ring with $1 \neq 0$ in which **every** non-zero element is invertible. Examples: $\mathbb{Q}$, $\mathbb{R}$, $\mathbb{C}$ and $\mathbb{Z}_p$ for a prime $p$. Every field is an integral domain: from $ab = 0$ and $a \neq 0$ you get $b = a^{-1}ab = 0$. The ring $\mathbb{Z}_n$ is a field if and only if $n$ is prime; $\mathbb{Z}_{12}$ is not a field, $\mathbb{Z}_{13}$ is.

**5. Division of polynomials with remainder.** Let $F$ be a field and $f, g \in F[x]$, $g \neq 0$. Then there exist **uniquely** determined $q, r \in F[x]$ such that

$$f = q\,g + r, \qquad \deg r < \deg g.$$

The procedure is the same as for numbers: we divide the leading term by the leading term, subtract, repeat. We need a field because at every step we divide by the leading coefficient of $g$. In $\mathbb{Z}[x]$, for example, $x^2$ cannot be divided by $2x$, because $\tfrac12 \notin \mathbb{Z}$. We say that $g$ **divides** $f$ ($g \mid f$) if $r = 0$.

Over an integral domain $\deg(fg) = \deg f + \deg g$, because the leading coefficients cannot multiply to zero. In $\mathbb{Z}_{12}[x]$ this is not true: $(2x)(6x) = 12x^2 \equiv 0$.

**6. Zeros.** **Remainder theorem:** the remainder on dividing $f$ by $x - a$ is the number $f(a)$. Proof: $f = q(x)(x - a) + r$ with a constant $r$; substitute $x = a$. Corollary: $a$ is a zero of $f$ if and only if $(x - a) \mid f$.

Now we correct the tempting idea. If $F$ is a field (or an integral domain) and $f \neq 0$ has degree $n$, then $f$ has **at most $n$ zeros**. Each zero $a$ splits off a factor $x - a$ and the degree drops by $1$. Let us write $f = q\,(x - a)$. For another zero $b \neq a$ we have $0 = f(b) = q(b)(b - a)$. Since $b - a \neq 0$ and there are no zero divisors, $q(b) = 0$: all the other zeros of $f$ are zeros of $q$, which has degree $n - 1$. In $\mathbb{Z}_{12}$ it is exactly this step that fails.

:::premisli
How many zeros does $x^2 - 1$ have in $\mathbb{Z}_{13}$? Answer without trying all thirteen numbers.
---
Exactly two, $1$ and $12$. $\mathbb{Z}_{13}$ is a field, so a polynomial of degree $2$ has at most two zeros, and $1$ and $12 \equiv -1$ are obviously zeros.
:::

**7. Irreducible polynomials and new fields.** A polynomial of degree at least $1$ is **irreducible** over $F$ if it is not a product of two polynomials of lower degree. A polynomial of degree $2$ or $3$ is irreducible if and only if it has no zero in $F$ (any factorisation would have a linear factor). Example: $x^2 + 1$ is irreducible over $\mathbb{R}$, but over $\mathbb{C}$ it is $(x - i)(x + i)$. Irreducible polynomials are the “primes” among polynomials; new fields are built from them (see “Another way: As a story”).

## Rešeni primeri

### Example 1 (easier): the inverse of a fifth

You get the circle of fifths if you multiply the chromatic notes $0, 1, \dots, 11$ by $7$ modulo $12$. By what number must you multiply to get back to the chromatic scale? In other words: find the inverse of $7$ in $\mathbb{Z}_{12}$.

**Podatki:** the ring $\mathbb{Z}_{12}$, the element $a = 7$
**Iščemo:** $b \in \mathbb{Z}_{12}$ with $7b \equiv 1 \pmod{12}$

:::formula
$a$ is invertible in $\mathbb{Z}_n \iff \gcd(a, n) = 1$; inverse: $ab \equiv 1 \pmod n$
:::

**Rešitev:**

1. $\gcd(7, 12) = 1$, so the inverse exists.
2. We try the candidates among the invertible elements $1, 5, 7, 11$: $7 \cdot 5 = 35 = 2 \cdot 12 + 11$, which does not work.
3. $7 \cdot 7 = 49 = 4 \cdot 12 + 1$, so $7 \cdot 7 \equiv 1 \pmod{12}$.
4. Answer: the inverse of the fifth is again $7$. If you “multiply by a fifth” the circle of fifths once more, you get the chromatic scale back.

### Example 2: division and the remainder theorem

Divide $f(x) = x^4 - 3x^3 + 2x + 5$ by $g(x) = x^2 - x + 1$ over $\mathbb{R}$. Then, without dividing, give the remainder on dividing $f$ by $x - 2$.

**Podatki:** $f(x) = x^4 - 3x^3 + 2x + 5$, $g(x) = x^2 - x + 1$, $a = 2$
**Iščemo:** $q$ and $r$ with $f = qg + r$, $\deg r < 2$; the remainder on division by $x - 2$

:::formula
$f = q\,g + r$, $\deg r < \deg g$; the remainder on division by $x - a$ is $f(a)$
:::

**Rešitev:**

1. $x^4 : x^2 = x^2$. We subtract $x^2 g = x^4 - x^3 + x^2$; what remains is $-2x^3 - x^2 + 2x + 5$.
2. $-2x^3 : x^2 = -2x$. We subtract $-2x\,g = -2x^3 + 2x^2 - 2x$; what remains is $-3x^2 + 4x + 5$.
3. $-3x^2 : x^2 = -3$. We subtract $-3g = -3x^2 + 3x - 3$; what remains is $x + 8$. The degree $1 < 2$, so we stop.
4. So $q = x^2 - 2x - 3$, $r = x + 8$.
5. The remainder on division by $x - 2$: $f(2) = 16 - 24 + 4 + 5 = 1$.
6. Check at $x = 2$: $q(2) = -3$, $g(2) = 3$, $r(2) = 10$, and $(-3) \cdot 3 + 10 = 1 = f(2)$.
7. Answer: $f = (x^2 - 2x - 3)(x^2 - x + 1) + (x + 8)$; on division by $x - 2$ the remainder is $1$.

### Example 3 (harder): how many zeros does $x^2 - 1$ have?

A pupil claims: “$x^2 - 1$ always has exactly two zeros, $1$ and $-1$.” Check the claim in $\mathbb{Z}_{15}$ and in $\mathbb{Z}_{17}$ and explain the difference.

**Podatki:** the polynomial $x^2 - 1$; the rings $\mathbb{Z}_{15}$ and $\mathbb{Z}_{17}$
**Iščemo:** all the zeros in both rings and the reason for the difference

:::formula
$x^2 - 1 = (x - 1)(x + 1)$; in a field, from $ab = 0$ it follows that $a = 0$ or $b = 0$
:::

**Rešitev:**

1. In $\mathbb{Z}_{15}$ we look for $x$ such that $15 \mid (x - 1)(x + 1)$. Since $15 = 3 \cdot 5$, $3$ must divide one of the factors, and $5$ must also divide one, not necessarily the same one. The solutions are $x = 1, 4, 11, 14$: for example $(4 - 1)(4 + 1) = 3 \cdot 5 = 15$.
2. For $x = 4$ and $x = 11$ neither factor is divisible by $15$; the product is zero because of the zero divisors ($3 \cdot 5$ and $10 \cdot 12 = 120 = 8 \cdot 15$ respectively).
3. $\mathbb{Z}_{17}$ is a field, because $17$ is prime. From $(x - 1)(x + 1) \equiv 0$ it follows that $x \equiv 1$ or $x \equiv -1 \equiv 16$.
4. Answer: in $\mathbb{Z}_{15}$ the polynomial has four zeros ($1, 4, 11, 14$), in $\mathbb{Z}_{17}$ exactly two ($1, 16$). The claim is guaranteed only in an integral domain (with $1 \neq -1$), and $\mathbb{Z}_{15}$ is not one.

### Example 4: your turn

Use the Euclidean algorithm to find the highest common factor of the polynomials $f = x^3 - 1$ and $g = x^2 - 1$ over $\mathbb{Q}$.

**Podatki:** $f = x^3 - 1$, $g = x^2 - 1$, the field $\mathbb{Q}$
**Iščemo:** $\gcd(f, g)$ (monic)

:::formula
Euclidean algorithm: $f = q_1 g + r_1$, $g = q_2 r_1 + r_2$, …; the last non-zero remainder is the $\gcd$
:::

**Rešitev:**

1. $x^3 : x^2 = x$. We subtract $x \cdot g = x^3 - x$; what remains is $x - 1$. So $x^3 - 1 = x(x^2 - 1) + (x - 1)$.
2. Now divide $g = x^2 - 1$ by the remainder $x - 1$ and say what the $\gcd$ is.

:::premisli
What is the remainder in the second step, and what is $\gcd(f, g)$?
---
$x^2 - 1 = (x + 1)(x - 1) + 0$. The remainder is $0$, so the last non-zero remainder is $x - 1$ and $\gcd(f, g) = x - 1$. Indeed: $x - 1$ divides both, because $1$ is a common zero, and there is no other common zero.
:::

## Pogoste napake

- **“A polynomial of degree $n$ always has at most $n$ zeros.”** The conclusion “a factor is zero” is not allowed if the ring has zero divisors; $x^2 - 1$ has four zeros in $\mathbb{Z}_{12}$. Correction: the rule holds over a field or an integral domain.
- **“If $a \neq 0$ and $b \neq 0$, then also $ab \neq 0$.”** This is a habit from $\mathbb{R}$. In $\mathbb{Z}_{12}$ we have $3 \cdot 4 \equiv 0$. Correction: first check whether the structure is an integral domain; $\mathbb{Z}_n$ is a field only for prime $n$.
- **“The degree of a product is the sum of the degrees.”** This is true only if the leading coefficients do not multiply to zero. In $\mathbb{Z}_{12}[x]$ we have $(4x^2 + 1)(3x + 5) = 8x^2 + 3x + 5$, of degree $2$, not $3$.
- **The wrong sign in the remainder theorem.** The remainder on division by $x + 2$ is not $f(2)$ but $f(-2)$, because $x + 2 = x - (-2)$.
- **Stopping the division too early or too late.** The division stops exactly when $\deg r < \deg g$, not earlier and not later. A remainder of degree $1$ with a divisor of degree $2$ is a correct final result.

## Povzetek

- Ring: an Abelian group under $+$, associative multiplication, distributivity. Examples: $\mathbb{Z}$, $\mathbb{Z}_n$, $R[x]$, matrices.
- Zero divisor: $a \neq 0$ with $ab = 0$ for some $b \neq 0$. An integral domain has none. In $\mathbb{Z}_n$, $k$ is invertible exactly when $\gcd(k, n) = 1$.
- Field: every non-zero element is invertible. $\mathbb{Z}_n$ is a field exactly when $n$ is prime.
- Over a field: $f = qg + r$, $\deg r < \deg g$, with $q$ and $r$ unique; the $\gcd$ with the Euclidean algorithm.
- Remainder theorem: the remainder on division by $x - a$ is $f(a)$; $a$ is a zero $\iff (x - a) \mid f$.
- Over an integral domain a polynomial of degree $n$ has at most $n$ zeros; in $\mathbb{Z}_{12}$, $x^2 - 1$ has four.
- A polynomial of degree $2$ or $3$ is irreducible if and only if it has no zero.

## Za izpit

You must be able to give:

- the definitions of a ring, a zero divisor, an invertible element, an integral domain and a field, each with an example and a counterexample,
- when $k$ is invertible in $\mathbb{Z}_n$ and when $\mathbb{Z}_n$ is a field; the proof that every field is an integral domain,
- the theorem on division of polynomials with remainder over a field (existence and uniqueness of $q$ and $r$) and why a field is needed,
- the remainder theorem with its proof and the corollary $f(a) = 0 \iff (x - a) \mid f$,
- the proposition that a non-zero polynomial of degree $n$ over an integral domain has at most $n$ zeros, with its proof and a counterexample in $\mathbb{Z}_{12}$,
- the definition of an irreducible polynomial and the criterion using zeros for degrees $2$ and $3$ (and why it is not enough for degree $4$).

### Task 1

In $\mathbb{Z}_5[x]$ we are given the polynomials $f = x^4 + x^3 + 3x^2 + 2x + 2$ and $g = x^3 + 3x^2 + 2x + 1$. (a) Use the Euclidean algorithm to find the monic $\gcd(f, g)$. (b) Factorise $f$ and $g$ into irreducible factors over $\mathbb{Z}_5$. (c) How many zeros does $f$ have, and how many does $g$ have, in $\mathbb{Z}_5$?

**Rešitev:**

1. First division, $f$ by $g$. $x^4 : x^3 = x$; we subtract $x\,g = x^4 + 3x^3 + 2x^2 + x$ and what remains is $-2x^3 + x^2 + x + 2 \equiv 3x^3 + x^2 + x + 2$.
2. $3x^3 : x^3 = 3$; we subtract $3g = 3x^3 + 9x^2 + 6x + 3 \equiv 3x^3 + 4x^2 + x + 3$ and what remains is $-3x^2 - 1 \equiv 2x^2 + 4$. So $f = (x + 3)\,g + (2x^2 + 4)$.
3. Second division, $g$ by $r_1 = 2x^2 + 4$. We divide by the leading coefficient $2$, whose inverse in $\mathbb{Z}_5$ is $3$, because $2 \cdot 3 = 6 \equiv 1$. So the first term of the quotient is $3x$ (because $3x \cdot 2x^2 = 6x^3 \equiv x^3$); we subtract $3x\,r_1 = 6x^3 + 12x \equiv x^3 + 2x$ and what remains is $3x^2 + 1$.
4. The second term of the quotient is $3 \cdot 3 = 9 \equiv 4$ (the leading coefficient $3$ times the inverse $3$); we subtract $4r_1 = 8x^2 + 16 \equiv 3x^2 + 1$ and what remains is $0$. So $g = (3x + 4)\,r_1$.
5. The last non-zero remainder is $2x^2 + 4$. We make it monic by multiplying by $3$: $3(2x^2 + 4) = 6x^2 + 12 \equiv x^2 + 2$. So $\gcd(f, g) = x^2 + 2$.
6. (b) From step 4: $g = (3x + 4) \cdot 2\,(x^2 + 2) = (6x + 8)(x^2 + 2) \equiv (x + 3)(x^2 + 2)$.
7. We divide $f$ by $x^2 + 2$: $x^4 : x^2 = x^2$, which leaves $x^3 + x^2 + 2x + 2$; $x^3 : x^2 = x$, which leaves $x^2 + 2$; $x^2 : x^2 = 1$, which leaves $0$. So $f = (x^2 + x + 1)(x^2 + 2)$.
8. We check the irreducibility of the quadratic factors using zeros. The values of $x^2 + 2$ at $x = 0, 1, 2, 3, 4$ are $2, 3, 1, 1, 3$ (modulo $5$), and the values of $x^2 + x + 1$ are $1, 3, 2, 3, 1$. None is $0$, so both factors of degree $2$ are irreducible.
9. (c) Since $\mathbb{Z}_5$ is a field, a product is zero only if one of the factors is zero. $f$ is a product of two factors with no zeros, so it has no zeros. $g$ has exactly one: $x + 3 = 0$, so $x = -3 \equiv 2$.
10. Answer: $\gcd(f, g) = x^2 + 2$; $f = (x^2 + 2)(x^2 + x + 1)$, $g = (x^2 + 2)(x + 3)$; $f$ has no zeros in $\mathbb{Z}_5$, $g$ has one, $x = 2$.

### Task 2

Over the field $\mathbb{Z}_3$ we are given $p = x^3 + 2x + 1$ and $h = x^4 + 1$. (a) Prove that $p$ is irreducible. (b) Show that $h$ has no zero in $\mathbb{Z}_3$, and justify whether it is irreducible. (c) How many elements does $\mathbb{Z}_3[x]/(p)$ have, and which element is the inverse of the element $x$ in it? Is $\mathbb{Z}_3[x]/(h)$ a field?

**Rešitev:**

1. (a) $p(0) = 1$, $p(1) = 1 + 2 + 1 = 4 \equiv 1$, $p(2) = 8 + 4 + 1 = 13 \equiv 1$. The polynomial $p$ has no zero in $\mathbb{Z}_3$.
2. If $p$ were a product of two polynomials of lower degree, one of them would have degree $1$ (because $3 = 1 + 2$) and would give a zero. So $p$ is irreducible.
3. (b) $h(0) = 1$, $h(1) = 2$, $h(2) = 16 + 1 = 17 \equiv 2$. There is no zero, so $h$ has no linear factor. For degree $4$ this does not yet mean irreducibility: a factorisation into two quadratic factors is possible.
4. We set up monic factors: $(x^2 + ax + b)(x^2 + cx + d) = x^4 + (a + c)x^3 + (b + d + ac)x^2 + (ad + bc)x + bd$. We compare with $x^4 + 1$: $a + c = 0$, $b + d + ac = 0$, $ad + bc = 0$, $bd = 1$.
5. From $c = -a$ we get $a(d - b) = 0$ and $b + d = a^2$. If $a = 0$, then $d = -b$ and $bd = -b^2 = 1$, so $b^2 = 2$; this is impossible in $\mathbb{Z}_3$, because the only squares are $0$ and $1$. So $a \neq 0$ and $d = b$.
6. Then $b^2 = 1$ and $2b = a^2 = 1$ (the square of a non-zero element in $\mathbb{Z}_3$ is $1$). From $2b = 1$ it follows that $b = 2$, and indeed $b^2 = 4 \equiv 1$. We take $a = 1$, $c = 2$.
7. Check: $(x^2 + x + 2)(x^2 + 2x + 2) = x^4 + 3x^3 + 6x^2 + 6x + 4 \equiv x^4 + 1$. So the polynomial $h$ is reducible, although it has no zero.
8. (c) The elements of $\mathbb{Z}_3[x]/(p)$ are the remainders $a_0 + a_1x + a_2x^2$ with coefficients in $\mathbb{Z}_3$; there are $3^3 = 27$ of them. Since $p$ is irreducible, this is a field.
9. In it $x^3 + 2x \equiv -1$, so $x(x^2 + 2) \equiv -1$ and $x \cdot \bigl(-(x^2 + 2)\bigr) \equiv 1$. The inverse is $-(x^2 + 2) = -x^2 - 2 \equiv 2x^2 + 1$.
10. $\mathbb{Z}_3[x]/(h)$ is not a field: the remainders $x^2 + x + 2$ and $x^2 + 2x + 2$ are non-zero, but their product is $h \equiv 0$. They are zero divisors, just like $3$ and $4$ in $\mathbb{Z}_{12}$.
11. Answer: $p$ is irreducible; $h = (x^2 + x + 2)(x^2 + 2x + 2)$ is reducible with no zeros; $\mathbb{Z}_3[x]/(p)$ is a field with $27$ elements, and the inverse of the element $x$ is $2x^2 + 1$; $\mathbb{Z}_3[x]/(h)$ is not a field.

### Task 3

State precisely the theorem on division of polynomials with remainder and prove the uniqueness of the quotient and the remainder. Then state and prove the remainder theorem and the proposition on the number of zeros of a polynomial. Explain at which point the proof fails in $\mathbb{Z}_{12}[x]$.

**Rešitev:**

1. Theorem: let $F$ be a field and $f, g \in F[x]$, $g \neq 0$. Then there exist uniquely determined $q, r \in F[x]$ with $f = qg + r$ and $\deg r < \deg g$ (or $r = 0$).
2. Uniqueness: let $f = q_1g + r_1 = q_2g + r_2$, with both remainders of degree less than $\deg g$. Then $(q_1 - q_2)\,g = r_2 - r_1$.
3. If $q_1 \neq q_2$ were true, the left-hand side would have degree $\deg(q_1 - q_2) + \deg g \geq \deg g$, because a field has no zero divisors and the degrees add. The right-hand side has degree less than $\deg g$. A contradiction, so $q_1 = q_2$ and then $r_1 = r_2$.
4. Remainder theorem: the remainder on dividing $f$ by $x - a$ is $f(a)$. Proof: $f = q\,(x - a) + r$ with $\deg r < 1$, so $r$ is a constant. We substitute $x = a$: $f(a) = q(a) \cdot 0 + r = r$.
5. Corollary: $f(a) = 0$ if and only if $r = 0$, that is, when $(x - a) \mid f$.
6. Proposition: a non-zero polynomial of degree $n$ over a field (or an integral domain) has at most $n$ zeros. Proof by induction on $n$. For $n = 0$, $f$ is a non-zero constant and has no zeros.
7. Step: let $\deg f = n \geq 1$. If $f$ has no zero, there is nothing to prove. Otherwise let $a$ be a zero; by step 5, $f = q\,(x - a)$ with $\deg q = n - 1$.
8. For every other zero $b \neq a$ we have $0 = f(b) = q(b)(b - a)$. Since $b - a \neq 0$ and there are no zero divisors, $q(b) = 0$. So all the zeros except $a$ are zeros of $q$, and by the induction hypothesis there are at most $n - 1$ of these. In total there are at most $n$.
9. In $\mathbb{Z}_{12}$ the conclusion in step 8 fails: from $q(b)(b - a) = 0$ it does not follow that $q(b) = 0$. For $f = x^2 - 1$, $a = 1$, $q = x + 1$ and $b = 5$ we have $q(5)(5 - 1) = 6 \cdot 4 = 24 \equiv 0$, although $q(5) = 6 \neq 0$. That is why $x^2 - 1$ has four zeros there: $1, 5, 7, 11$.
10. Answer: division with remainder over a field is unique by comparing degrees; the remainder on division by $x - a$ is $f(a)$; the bound of $n$ zeros rests on the absence of zero divisors and therefore does not hold in $\mathbb{Z}_{12}$. (The remainder theorem itself holds over every commutative ring, because $x - a$ is monic.)

## Drugače: Kot zgodba

In the 16th century Italian mathematicians were solving cubic equations and came across $\sqrt{-1}$ in their formulas. There was no such thing, but in the end the calculation gave the correct real solutions. How do you invent a number that does not exist?

The modern answer is surprisingly modest. Take the ring $\mathbb{R}[x]$ and agree to calculate **modulo** $x^2 + 1$, just as a clock calculates modulo $12$. You replace every polynomial by its remainder on division by $x^2 + 1$; the remainders have the form $a + bx$. Multiplication: $(a + bx)(c + dx) = ac + (ad + bc)x + bd\,x^2$, and since $x^2 \equiv -1$, you get $(ac - bd) + (ad + bc)x$. This is exactly the multiplication of complex numbers, with $x$ playing the role of $i$.

Why did we get a field and not just a ring? Because $x^2 + 1$ is irreducible over $\mathbb{R}$, just as $13$ is prime. With a clock of $12$ hours (a composite number) zero divisors appeared; with an irreducible polynomial they cannot. In general $F[x]/(p)$ (polynomials over $F$, calculated modulo $p$) is a field if and only if $p$ is irreducible.

The same trick in $\mathbb{Z}_2$ with the polynomial $x^2 + x + 1$ (it has no zero, since its values at $0$ and $1$ are both $1$) gives a field with four elements $0, 1, x, x + 1$. Such finite fields are at the heart of the codes that correct errors on music CDs.

## Drugače: Korak za korakom s številkami

The quickest way to get the remainder on division by $x - a$ (and the quotient) is **Horner's method**. For $f(x) = x^4 - 3x^3 + 0x^2 + 2x + 5$ and $a = 2$:

1. Write out all the coefficients, including the zeros: $1, -3, 0, 2, 5$.
2. Copy the first coefficient: $1$.
3. Multiply by $a$ and add the next one: $1 \cdot 2 - 3 = -1$.
4. Repeat: $-1 \cdot 2 + 0 = -2$.
5. Repeat: $-2 \cdot 2 + 2 = -2$.
6. For the last time: $-2 \cdot 2 + 5 = 1$. This is the remainder, $f(2) = 1$.
7. The previous numbers $1, -1, -2, -2$ are the coefficients of the quotient: $f = (x^3 - x^2 - 2x - 2)(x - 2) + 1$.

The result agrees with Example 2. The same procedure works in $\mathbb{Z}_p$, except that you reduce each intermediate result modulo $p$.

## Preveri se

? In $\mathbb{Z}_{12}$ we have $3 \cdot 4 \equiv 0$. What do we call the element $3$ in this ring?
+ A zero divisor.
- An invertible element (a unit).
~ It would be invertible if there were a $b$ with $3b \equiv 1$. Since $\gcd(3, 12) = 3$, there is no such $b$.
- An irreducible element, because $3$ is prime.
~ The fact that $3$ is prime in $\mathbb{Z}$ says nothing about its role in $\mathbb{Z}_{12}$, where $3 \cdot 4 \equiv 0$.
- A zero of a polynomial.
~ A zero is a value of $x$ at which the polynomial equals zero. Here we are talking about a product of two non-zero elements.
> An element $a \neq 0$ is a zero divisor if there is a $b \neq 0$ with $ab = 0$. Here $b = 4$.

? Order the rings by the number of solutions of the equation $x^2 = 1$, from the fewest to the most: $\mathbb{Z}_7$, $\mathbb{Z}_{12}$, $\mathbb{Z}_{24}$.
- They all have two solutions, so there is no order.
~ Two solutions are guaranteed only in a field. $\mathbb{Z}_{12}$ and $\mathbb{Z}_{24}$ are not fields.
+ $\mathbb{Z}_7$ (2), $\mathbb{Z}_{12}$ (4), $\mathbb{Z}_{24}$ (8).
- $\mathbb{Z}_{24}$, $\mathbb{Z}_{12}$, $\mathbb{Z}_7$, because a bigger ring has fewer solutions.
~ The size of the ring does not reduce the number of solutions; in $\mathbb{Z}_{24}$ the square of every odd number that is not divisible by $3$ is equal to $1$.
> $\mathbb{Z}_7$ is a field: only $1$ and $6$. In $\mathbb{Z}_{12}$: $1, 5, 7, 11$. In $\mathbb{Z}_{24}$: $1, 5, 7, 11, 13, 17, 19, 23$.

? What happens to the degree if you multiply $4x^2 + 1$ and $3x + 5$ in $\mathbb{Z}_{12}[x]$?
- The degree is $3$, as always the sum of the degrees.
~ The sum of the degrees holds only if the product of the leading coefficients is not zero. Here $4 \cdot 3 \equiv 0$.
+ The degree drops to $2$.
- The degree is $6$, the product of the degrees.
~ When polynomials are multiplied, the degrees add (if anything), they do not multiply.
- The product is the zero polynomial.
~ It would be zero if all the coefficients became zero. The constant term is $1 \cdot 5 = 5$.
> $(4x^2 + 1)(3x + 5) = 12x^3 + 20x^2 + 3x + 5 \equiv 8x^2 + 3x + 5$. The term $12x^3$ disappears, because $4$ is a zero divisor.

? What is the remainder on dividing $f(x) = x^3 - 2x^2 + 4x + 1$ by $x + 1$?
- $4$
~ This is $f(1)$. The divisor $x + 1$ is $x - (-1)$, so we substitute $-1$.
- $1$
~ This is only the constant term, that is, $f(0)$, which is the remainder on division by $x$.
+ $-6$
- $0$
~ The remainder would be $0$ if $-1$ were a zero. Here $f(-1) \neq 0$.
> By the remainder theorem: $f(-1) = -1 - 2 - 4 + 1 = -6$.

? What is the inverse of the element $5$ in the field $\mathbb{Z}_7$?
- $2$
~ $2$ is the opposite element, because $5 + 2 \equiv 0$. The multiplicative inverse must give $5b \equiv 1$; $5 \cdot 2 = 10 \equiv 3$.
- $\tfrac15$
~ There are no fractions in $\mathbb{Z}_7$; we are looking for an integer from $0$ to $6$.
+ $3$
- $5$
~ $5 \cdot 5 = 25 \equiv 4 \pmod 7$, not $1$.
> $5 \cdot 3 = 15 = 2 \cdot 7 + 1$, so $5 \cdot 3 \equiv 1 \pmod 7$.

:::simboli
f | dividend (the polynomial that we divide) | f = q\,g + r
g | divisor (the polynomial by which we divide) | | | g ≠ 0
q | quotient | | | uniquely determined
r | remainder on division | r = f - q\,g | | deg r < deg g
q_1, q_2 | quotients in the steps of the Euclidean algorithm
r_1, r_2 | remainders in the steps of the Euclidean algorithm | | | the last non-zero remainder is the highest common factor
a, b | elements of a ring | | | in x − a, the number at which we calculate f(a)
n | modulus (the number of remainders in ℤₙ) or degree of a polynomial
x | variable of a polynomial
:::
