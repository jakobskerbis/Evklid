---
izvirnik: 5b70f9799b80
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Tina and her family are planning a four-day trip around Italy. Every day they will drive to the next campsite: some kilometres on the motorway and then another $35\,\text{km}$ on narrow coastal roads. They do not yet know how long the motorway part is, so on the map Tina simply marks it with the letter $x$.

Her father asks her for an expression that tells how many kilometres they will drive in four days. Tina writes $4 \cdot (x + 35)$. Her brother Miha corrects her: “That is the same as $4x + 35$.”

Is Miha right? The answer is hidden in the rule for expanding brackets when we multiply an expression by a sum. You need this rule wherever there are brackets: for areas of shapes whose sides are written as expressions, for equations, and for factorising, which comes right after this topic.

## Razlaga

**First with numbers.** Let us say the motorway part measures $250\,\text{km}$. The daily journey is $250 + 35 = 285\,\text{km}$, and in four days $4 \cdot 285 = 1140\,\text{km}$.

We can also add up the same distance in parts: four times the motorway and four times the coastal roads. That is $4 \cdot 250 + 4 \cdot 35 = 1000 + 140 = 1140$. The result is the same, because we counted each part of the journey four times.

But for $x = 250$ Miha's expression gives $4 \cdot 250 + 35 = 1035$.

:::premisli
Miha got $1035\,\text{km}$ instead of $1140\,\text{km}$. How far out was he, and which part of the journey did he leave out?
---
By $1140 - 1035 = 105$ kilometres. He counted the coastal roads for only one day instead of four. Three drives of $35\,\text{km}$ are missing, $3 \cdot 35 = 105$.
:::

**Let us generalise.** What is true for $250$ is true for every number $x$:

$$4 \cdot (x + 35) = 4x + 140$$

This is the **distributive law** (distributivity). We multiply a sum by a number or an expression by multiplying **every term** of the sum by it and adding the products:

$$a(b + c) = ab + ac \qquad a(b - c) = ab - ac$$

An expression with a single term, for example $4$, $3x$ or $-2ab$, is a **monomial**. We multiply two monomials by multiplying the coefficients and the variables separately: $3x \cdot 2x = 6x^2$, because $3 \cdot 2 = 6$ and $x \cdot x = x^2$.

**Two brackets, again with numbers.** On Tina's map a campsite is a square with a side of $50\,\text{m}$. The owner is going to enlarge it: by $20\,\text{m}$ in one direction and by $10\,\text{m}$ in the other. The new plot measures $70\,\text{m}$ by $60\,\text{m}$, and its area is $70 \cdot 60 = 4200\,\text{m}^2$.

When we split both sides ($70$ into $50$ and $20$, $60$ into $50$ and $10$), the plot breaks up into four rectangles:

| | $50$ | $10$ |
|---|---|---|
| $50$ | $2500$ | $500$ |
| $20$ | $1000$ | $200$ |

The sum of the parts is $2500 + 500 + 1000 + 200 = 4200$, the same as before.

**Let us generalise.** Let the old campsite have side $x$. The new plot measures $x + 20$ by $x + 10$. The table stays the same, only $50$ is replaced by $x$:

| | $x$ | $10$ |
|---|---|---|
| $x$ | $x^2$ | $10x$ |
| $20$ | $20x$ | $200$ |

$$(x + 20)(x + 10) = x^2 + 10x + 20x + 200$$

At the end we combine **like terms** (terms with the same letter part): $10x + 20x = 30x$. The area is $x^2 + 30x + 200$.

An expression with two terms, such as $x + 20$ or $a - 3$, is called a **binomial**. We multiply two binomials by multiplying every term of the first by every term of the second:

$$(a + b)(c + d) = ac + ad + bc + bd$$

The four products are the four parts of the rectangle. In the simulation below (Multiplying expressions with rectangles) change the sides of the rectangle. Notice that there are always two parts with $x$ alone and that in the result they combine into one term.

:::premisli
Predict before you calculate: is $(x + 3)^2$ equal to $x^2 + 9$? Check with $x = 1$.
---
No. $(x + 3)^2 = (x + 3)(x + 3) = x^2 + 3x + 3x + 9 = x^2 + 6x + 9$. For $x = 1$ we have $(1 + 3)^2 = 16$, but the expression $x^2 + 9$ gives only $10$. In the picture two rectangles $3x$ are missing.
:::

**Signs.** A difference is a sum with a negative term: $x - 3 = x + (-3)$. So we always take the sign together with the term that follows it. We multiply by the rule you know: equal signs give plus, different signs give minus.

$$(x - 3)(x + 2) = x^2 + 2x - 3x - 6 = x^2 - x - 6$$

A minus in front of brackets means multiplying by $-1$. It changes the sign of all the terms in the brackets: $-(4a^2 - 4a) = -4a^2 + 4a$.

## Rešeni primeri

### Example 1 (easier): a monomial times a sum

Multiply $3x \cdot (2x + 5)$.

**Podatki:** monomial $3x$, sum $2x + 5$
**Iščemo:** the product without brackets

:::formula
$a(b + c) = ab + ac$
:::

**Rešitev:**

1. We multiply every term in the brackets by $3x$: $3x \cdot 2x + 3x \cdot 5$.
2. The first product: $3 \cdot 2 = 6$ and $x \cdot x = x^2$, so $6x^2$.
3. The second product: $3x \cdot 5 = 15x$, because only the coefficient is multiplied.
4. Check with $x = 1$: left $3 \cdot (2 + 5) = 21$, right $6 + 15 = 21$.
5. Answer: $3x \cdot (2x + 5) = 6x^2 + 15x$.

### Example 2: binomials with a minus

Multiply and simplify $(x + 5)(x - 4)$.

**Podatki:** binomials $x + 5$ and $x - 4$
**Iščemo:** the simplified product

:::formula
$(a + b)(c + d) = ac + ad + bc + bd$
:::

**Rešitev:**

1. We multiply $x$ by both terms of the second bracket: $x \cdot x + x \cdot (-4) = x^2 - 4x$.
2. We multiply $5$ by both terms: $5 \cdot x + 5 \cdot (-4) = 5x - 20$, because plus times minus gives minus.
3. We write down all four products: $x^2 - 4x + 5x - 20$.
4. We combine the like terms: $-4x + 5x = x$, and get $x^2 + x - 20$.
5. Check with $x = 2$: left $(2 + 5)(2 - 4) = -14$, right $4 + 2 - 20 = -14$.
6. Answer: $(x + 5)(x - 4) = x^2 + x - 20$.

### Example 3 (harder): a map with a legend

A tourist map of Piran is a rectangle with sides $(x + 8)\,\text{cm}$ and $(x + 5)\,\text{cm}$. In the corner there is a legend, a rectangle with sides $x\,\text{cm}$ and $3\,\text{cm}$. Write the area of the sheet without the legend as an expression without brackets. How large is it for $x = 20$?

**Podatki:** sides of the sheet $(x + 8)\,\text{cm}$ and $(x + 5)\,\text{cm}$; legend $x\,\text{cm}$ by $3\,\text{cm}$; $x = 20$
**Iščemo:** the area $p$ without the legend (expression and value)

:::formula
$p = (x + 8)(x + 5) - 3x$
:::

**Rešitev:**

1. The area of the whole sheet, every term with every term: $(x + 8)(x + 5) = x^2 + 5x + 8x + 40 = x^2 + 13x + 40$.
2. We subtract the area of the legend $3x$: $x^2 + 13x + 40 - 3x = x^2 + 10x + 40$.
3. We substitute $x = 20$: $20^2 + 10 \cdot 20 + 40 = 400 + 200 + 40 = 640$.
4. Check without the expression: the sheet measures $28 \cdot 25 = 700\,\text{cm}^2$, the legend $20 \cdot 3 = 60\,\text{cm}^2$, the difference is $700 - 60 = 640$.
5. Answer: $(x^2 + 10x + 40)\,\text{cm}^2$ is left for the map; for $x = 20$ this is $640\,\text{cm}^2$.

### Example 4: now you

Multiply and simplify $(2a - 3)(a + 5) - 4a(a - 1)$.

**Podatki:** the expression $(2a - 3)(a + 5) - 4a(a - 1)$
**Iščemo:** the simplified expression

:::formula
Every term with every term: $(m + n)(k + l) = mk + ml + nk + nl$; a minus in front of brackets: $-(m - n) = -m + n$
:::

**Rešitev:**

1. The first product, every term with every term: $2a \cdot a + 2a \cdot 5 - 3 \cdot a - 3 \cdot 5 = 2a^2 + 10a - 3a - 15$.
2. We combine: $2a^2 + 7a - 15$.
3. The second product: $4a(a - 1) = 4a^2 - 4a$.
4. There is a minus in front of it, so we change the sign of both terms: $-4a^2 + 4a$.
5. Now you: combine the like terms in the expression $2a^2 + 7a - 15 - 4a^2 + 4a$.

:::premisli
What do you get? Check the result with $a = 2$ too.
---
$-2a^2 + 11a - 15$, because $2a^2 - 4a^2 = -2a^2$ and $7a + 4a = 11a$. Check with $a = 2$: left $(4 - 3)(2 + 5) - 8 \cdot 1 = -1$, right $-8 + 22 - 15 = -1$.
:::

## Pogoste napake

- **Only the first term multiplied.** “$4(x + 35) = 4x + 35$.” The number in front of the brackets multiplies the whole sum, so every part of it, otherwise you lose part of the journey. Correction: draw an arc from the number in front of the brackets to every term; there must be as many arcs as there are terms.
- **Only first with first and last with last.** “$(x + 3)(x + 4) = x^2 + 12$.” This gives you only two of the four parts of the rectangle; $4x$ and $3x$ are missing. Correction: with two binomials, count the products; there must be four. “$(x + 3)^2 = x^2 + 9$” is the same mistake.
- **A lost minus.** “The last term of the product $(x - 3)(x + 2)$ is $+6$.” It is not, because $-3 \cdot 2 = -6$. Correction: copy the sign together with the term, and only then multiply.
- **A minus in front of brackets changes only the first sign.** “$5 - (x - 3) = 5 - x - 3$.” You must subtract the whole bracket, so all the signs change: $5 - x + 3 = 8 - x$. Correction: first copy the bracket with reversed signs, then calculate.
- **Combining unlike terms.** “$x^2 + 7x = 8x^2$” or “$x \cdot x = 2x$”. The terms $x^2$ and $x$ are not like terms, and $x \cdot x$ is $x^2$. Correction: add only terms with the same letter part.

## Povzetek

- A sum times a monomial: $a(b + c) = ab + ac$; we multiply every term in the brackets.
- We multiply monomials by multiplying the coefficients and the variables separately: $3x \cdot 2x = 6x^2$.
- A binomial times a binomial: $(a + b)(c + d) = ac + ad + bc + bd$ (every term with every term, four products).
- In a picture: a rectangle with sides $a + b$ and $c + d$ breaks up into four parts.
- A sign belongs to the term after it; a minus in front of brackets changes the signs of all the terms.
- At the end we combine like terms and check the result by substituting a number.

## Drugače: Z analogijo

Multiplying binomials is like counting routes on a map. From Ljubljana to Koper you can go by $2$ different roads or by $1$ train. From Koper to Piran you can take one of $3$ bus lines, or you can choose one of $2$ cycle routes.

You can combine every choice for the first part of the journey with every choice for the second part. So the number of all routes is $(2 + 1)(3 + 2) = 15$.

We can also count the routes in groups:

- road, then bus: $2 \cdot 3 = 6$
- road, then bicycle: $2 \cdot 2 = 4$
- train, then bus: $1 \cdot 3 = 3$
- train, then bicycle: $1 \cdot 2 = 2$

Together $6 + 4 + 3 + 2 = 15$. Even if there were $a$ roads, $b$ trains, $c$ buses and $d$ cycle routes, the groups would be the same: $ac + ad + bc + bd$. If you leave out a group, you forget some routes, just as you forget a term when multiplying.

## Drugače: Bolj natančno

The rule for binomials follows from the distributive law. We denote the bracket $(c + d)$ by a single letter, $m = c + d$. Then

$$(a + b) \cdot m = a \cdot m + b \cdot m.$$

We substitute back $m = c + d$ and apply the distributive law once more:

$$a(c + d) + b(c + d) = ac + ad + bc + bd.$$

We used the same law twice: first for the whole bracket, then for each part separately. That is why the rule “every term with every term” holds for all numbers, not only for those we tested it with.

Since $a - b = a + (-b)$, the rule also holds for differences; the sign just stays with the term. With three terms in one bracket there are $2 \cdot 3 = 6$ products, but the rule is the same.

## Preveri se

? Which expression is **not** equal to $2(x + 5)$?
- $2x + 10$
~ This one is equal: we multiply both terms by $2$, $2 \cdot x$ and $2 \cdot 5$.
+ $2x + 5$
- $(x + 5) + (x + 5)$
~ This one is equal: twice a sum is the sum added to itself, which gives $2x + 10$.
- $10 + 2x$
~ This one is equal: only the order of the terms is different, and addition is commutative.
> In $2x + 5$ only the first term is multiplied by $2$. The correct form is $2x + 10$.

? When you multiply $(x + 4)(x + 6)$, you get $x^2 + bx + 24$. What is $b$?
- $24$
~ $24$ is the product $4 \cdot 6$, which is the last term. The term with $x$ comes from $x \cdot 6$ and $4 \cdot x$.
+ $10$
- $0$
~ This would be so if you multiplied only first with first and last with last. The products $6x$ and $4x$ are missing.
- $2$
~ This is the difference $6 - 4$. Both products, $6x$ and $4x$, have a plus, so we add them.
> $x \cdot 6 + 4 \cdot x = 6x + 4x = 10x$, so $b = 10$.

? A square playground next to a campsite has side $x$. Both sides are lengthened by $3$. By how much does the area of the playground increase as a result?
- by $9$
~ This is only the little square in the corner, $3 \cdot 3$. You forgot the two rectangles along the sides, as in the mistake $(x + 3)^2 = x^2 + 9$.
- by $3x + 9$
~ You took only one rectangle along a side into account. Both sides are lengthened, so there are two rectangles $3x$.
+ by $6x + 9$
- by $6x$
~ You took the rectangles along the sides into account, but you forgot the little square $3 \cdot 3$ in the corner.
> $(x + 3)(x + 3) = x^2 + 3x + 3x + 9 = x^2 + 6x + 9$. Of this, $x^2$ is the old playground, and the increase is $6x + 9$.

? Luka calculates $4 - 3(x - 2)$. Step 1: $4 - 3x - 6$. Step 2: $-2 - 3x$. Which step is wrong?
+ Step 1: $-3 \cdot (-2)$ is $+6$, not $-6$.
- Step 2: $4 - 6$ is not $-2$.
~ $4 - 6$ really is $-2$. Step 2 is calculated correctly from step 1; the mistake is earlier.
- None, the result is correct.
~ Check with $x = 0$: the original expression gives $4 + 6 = 10$, but Luka's result gives $-2$. There is a mistake somewhere.
- Step 1: $3$ should multiply only $x$.
~ The number in front of the brackets multiplies every term in the brackets, including $-2$.
> In front of the brackets there is $-3$: $-3 \cdot x = -3x$ and $-3 \cdot (-2) = +6$. The correct result is $4 - 3x + 6 = 10 - 3x$.

? $n$ pupils and $2$ teachers are going on a trip to Postojna. Each pays $c$ euros for an entrance ticket and $4$ euros for the bus. Which expression tells how much they all pay together?
+ $nc + 4n + 2c + 8$
- $nc + 8$
~ You multiplied only first with first and last with last. The pupils pay for the bus too ($4n$), and the teachers for the entrance tickets too ($2c$).
- $nc + 4n + 2$
~ You only added the teachers. They too pay for the entrance ticket and the bus: $2c + 8$.
- $n + 2c + 8$
~ You only added the pupils, but you did not multiply their number by the price $c + 4$.
> There are $n + 2$ people, and each pays $c + 4$ euros: $(n + 2)(c + 4) = nc + 4n + 2c + 8$.

:::simboli
x | unknown length | | | the motorway part of the journey, the side of the campsite or of the map
a, b, c, d | any numbers (terms) | | | every term of the first bracket with every term of the second
m, n, k, l | any numbers (terms) | | | a minus in front of brackets: −(m − n) = −m + n
p | area of the map without the legend | p = (x + 8)(x + 5) - 3x |
:::
