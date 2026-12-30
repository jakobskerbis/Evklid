---
izvirnik: 6c02be8be71b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

For a long time people wrote calculations in words: “to two add three times four”. Such a record is long, but the words themselves tell you what to work out first. When mathematicians started writing with symbols, they also had to invent the symbols. In the 17th century the English mathematician William Oughtred used a cross $\times$ for multiplication. The German mathematician Gottfried Wilhelm Leibniz preferred to write a dot, because he found the cross too easy to confuse with the letter $x$, and he used a colon for division. In Slovenia we still write $3 \cdot 4$ and $12 : 3$ today.

But short symbols brought a new question. What does $2 + 3 \cdot 4$ mean? Anja calculates from the left: $2 + 3 = 5$, then $5 \cdot 4 = 20$. Luka multiplies first: $3 \cdot 4 = 12$, then $2 + 12 = 14$. If everyone read it in their own way, neither people nor computers would understand one another. That is why there is an **agreed order of operations**. According to it, Luka is right.

The second half of the lesson is about the **laws of arithmetic**. They let you rearrange a calculation so that you can do it in your head and with fewer mistakes.

## Razlaga

**1. One example from music.** A song starts with an upbeat of $2$ beats. Then come $3$ bars of $4$ beats each. How many beats is that? The bars give $3 \cdot 4 = 12$ beats, and with the upbeat there are $2 + 12 = 14$ beats. If we write this as one expression, $2 + 3 \cdot 4$, its value must be $14$. So we do the multiplication **before** the addition.

And what if there were $2 + 3 = 5$ bars of $4$ beats? Then we add first and multiply afterwards. We write this with **brackets**: $(2 + 3) \cdot 4 = 5 \cdot 4 = 20$. Brackets say: “work this out first”.

**2. Names.** Each operation has its own names for the numbers. In the table they come in the same order as $a$, $b$ and $c$:

| Calculation | Names |
|---|---|
| $a + b = c$ | addends, sum |
| $a - b = c$ | minuend, subtrahend, difference |
| $a \cdot b = c$ | factors, product |
| $a : b = c$ | dividend, divisor, quotient |

Addition and subtraction are inverse operations (one undoes what the other does), and so are multiplication and division. So you check a calculation with the inverse operation: from $6 \cdot 7 = 42$ it follows that $42 : 7 = 6$. We calculate with natural numbers and zero, so the difference $a - b$ is possible only when $a \ge b$, and the quotient $a : b$ is a natural number only when the division works out exactly.

**3. Numerical expression.** Something written with numbers, operation signs and brackets is a **numerical expression**, for example $5 + 6 \cdot 4 - 18 : 3$. The number we get when we work out the expression is the **value of the expression**.

**4. Order of operations.** The example with the bars leads to this rule:

1. First we work out the **brackets**; with brackets inside brackets we start with the inner ones.
2. Then we **multiply and divide**.
3. Finally we **add and subtract**.
4. Operations of the same level (multiplication and division, or addition and subtraction) are done **from left to right**.

So multiplication does not take priority over division, nor addition over subtraction:

$$24 : 6 \cdot 2 = 4 \cdot 2 = 8$$

$$20 - 8 + 3 = 12 + 3 = 15$$

:::premisli
What is $36 : 6 : 2$? A classmate got $12$. Predict your own result, then find where the classmate went wrong.
---
$36 : 6 = 6$, then $6 : 2 = 3$. You get the number $12$ if you first work out $6 : 2 = 3$ and then $36 : 3$. That would be calculating from the right, but operations of the same level go from the left.
:::

**5. Several brackets.** You solve an expression with brackets inside brackets from the inside out. We often write the outer brackets as square ones, $[\;]$, to show which pair belongs together. In each step, work out one part and copy the rest:

$$50 - [12 + 3 \cdot (7 - 4)] = 50 - [12 + 3 \cdot 3]$$

$$50 - [12 + 3 \cdot 3] = 50 - [12 + 9] = 50 - 21 = 29$$

**6. The commutative and associative laws.** Add $8 + 5$ and then $5 + 8$: you get $13$ both times. Work out $(7 + 5) + 15 = 27$ and $7 + (5 + 15) = 7 + 20 = 27$. The same happens with all numbers, and with multiplication too.

**The commutative law** (addition and multiplication):

$$a + b = b + a$$

$$a \cdot b = b \cdot a$$

**The associative law** (addition and multiplication):

$$(a + b) + c = a + (b + c)$$

$$(a \cdot b) \cdot c = a \cdot (b \cdot c)$$

Together they tell you: in a calculation that has only additions or only multiplications, you may swap and group the numbers however you like. So $(5 \cdot 4) \cdot 9 = 5 \cdot (4 \cdot 9) = 5 \cdot 36 = 180$.

**7. The distributive law.** An orchestra has $3$ rows of chairs. In each row there are $4$ violinists and $5$ viola players.

:::risba skica
opis: A rectangle made of squares with 3 rows. The left part, 4 squares wide, is the violins (3 times 4 is 12). The right part, 5 squares wide and dashed, is the violas (3 times 5 is 15). Altogether 3 rows of 9, which is 27 chairs.
območje: 0; -1 .. 9; 4
enota: 30
mreža: da
pravokotnik: 0; 0 .. 4; 3 | modra debelo
pravokotnik: 4; 0 .. 9; 3 | oranžna črtkano
napis: 2; -0,5 | 4 violins | sredina
napis: 6,5; -0,5 | 5 violas | sredina
napis: 4,5; 3,5 | 3 rows of 4 + 5 chairs | sredina
:::

We count the chairs in two ways. By rows: $3 \cdot (4 + 5) = 3 \cdot 9 = 27$. By parts: $3 \cdot 4 + 3 \cdot 5 = 12 + 15 = 27$. The result is the same, so the **distributive law** holds:

$$a \cdot (b + c) = a \cdot b + a \cdot c$$

$$a \cdot (b - c) = a \cdot b - a \cdot c$$

We use the second form when $b \ge c$. We multiply **every** term in the brackets by the factor. We also read the law from right to left. This is called **taking out a common factor**: $37 \cdot 8 + 37 \cdot 2 = 37 \cdot (8 + 2) = 37 \cdot 10 = 370$.

In the simulation below (**Multiplication with rectangles (splitting up)**), divide one side of the rectangle into two parts. Notice that the two parts together always have as many squares as the whole rectangle.

:::premisli
Is $(10 + 3) \cdot 6 = 10 \cdot 6 + 3 \cdot 6$ also true, where the brackets are on the left? Why?
---
Yes. By the commutative law $(10 + 3) \cdot 6 = 6 \cdot (10 + 3)$, and by the distributive law this is $6 \cdot 10 + 6 \cdot 3 = 78$. In the picture you would just turn the rectangle on its side.
:::

**8. Subtraction and division.** For these, the commutative and associative laws **do not hold**:

- $8 - 3 = 5$, but $3 - 8$ is not possible among natural numbers; $12 : 4 = 3$, but $4 : 12$ is not a natural number.
- $(20 - 8) - 4 = 8$, but $20 - (8 - 4) = 16$.
- $(24 : 6) : 2 = 2$, but $24 : (6 : 2) = 8$.

**9. The numbers $0$ and $1$.**

- $a + 0 = a$ and $a - 0 = a$; $a \cdot 1 = a$ and $a : 1 = a$.
- $a \cdot 0 = 0$, and when $a \ne 0$, also $0 : a = 0$.
- **We do not divide by zero.** The expression $a : 0$ has no meaning.

**10. Mental arithmetic.** Two tricks: first multiply the factors that give a round number, $4 \cdot 37 \cdot 25 = 37 \cdot (4 \cdot 25) = 37 \cdot 100 = 3\,700$; or split a number up, $12 \cdot 15 = 12 \cdot (10 + 5) = 120 + 60 = 180$.

## Rešeni primeri

### Example 1 (easier)

Work out the value of the expression $5 + 6 \cdot 4 - 18 : 3$.

**Podatki:** the expression $5 + 6 \cdot 4 - 18 : 3$ (without brackets)
**Iščemo:** the value of the expression

:::formula
First $\cdot$ and $:$ from left to right, then $+$ and $-$ from left to right.
:::

**Rešitev:**

1. There are no brackets, so we multiply and divide first: $6 \cdot 4 = 24$ and $18 : 3 = 6$.
2. The expression is now $5 + 24 - 6$.
3. From left to right: $5 + 24 = 29$, then $29 - 6 = 23$.
4. Answer: the value of the expression is $23$.
5. Anyone who only works from the left gets $5 + 6 = 11$, $11 \cdot 4 = 44$, $44 - 18 = 26$ and then $26 : 3$, which does not divide exactly. This is a sign that the order is not right.

### Example 2 (medium)

Work out the value of the expression $(48 - 3 \cdot 6) : 5 + 2 \cdot (9 - 4)$.

**Podatki:** the expression $(48 - 3 \cdot 6) : 5 + 2 \cdot (9 - 4)$ with two pairs of brackets
**Iščemo:** the value of the expression

:::formula
Brackets (inside them again in the correct order), then $\cdot$ and $:$, finally $+$ and $-$.
:::

**Rešitev:**

1. The first brackets: multiplication first, $3 \cdot 6 = 18$, then $48 - 18 = 30$.
2. The second brackets: $9 - 4 = 5$.
3. The expression is now $30 : 5 + 2 \cdot 5$.
4. Division and multiplication: $30 : 5 = 6$ and $2 \cdot 5 = 10$.
5. Addition: $6 + 10 = 16$.
6. Answer: the value of the expression is $16$. Check of the division: $6 \cdot 5 = 30$.

### Example 3 (harder): buying instruments

A music school bought $4$ guitars at $125$ euros each and $4$ ukuleles at $25$ euros each. Write one numerical expression for the cost of the purchase and work it out in your head.

**Podatki:** $4$ guitars at $125$ €, $4$ ukuleles at $25$ €
**Iščemo:** the expression for the cost and its value

:::formula
$a \cdot b + a \cdot c = a \cdot (b + c)$
:::

**Rešitev:**

1. The guitars cost $4 \cdot 125$ and the ukuleles $4 \cdot 25$, so the expression is $4 \cdot 125 + 4 \cdot 25$. Brackets are not needed, because we multiply before we add.
2. The factor $4$ is in both terms, so we take it out: $4 \cdot 125 + 4 \cdot 25 = 4 \cdot (125 + 25)$.
3. The brackets give a round number: $125 + 25 = 150$, so $4 \cdot 150 = 600$.
4. Check by parts: $4 \cdot 125 = 500$, $4 \cdot 25 = 100$, $500 + 100 = 600$.
5. Answer: the school paid $600$ €.

### Example 4: now you

A concert hall has $6$ rows of $99$ seats. How many seats does it have? Do it in your head.

**Podatki:** $6$ rows, $99$ seats in a row
**Iščemo:** the total number of seats

:::formula
$a \cdot (b - c) = a \cdot b - a \cdot c$
:::

**Rešitev:**

1. The number of seats is $6 \cdot 99$.
2. The number $99$ is close to $100$, so we write $99 = 100 - 1$ and get $6 \cdot (100 - 1)$.
3. Use the distributive law and work it out yourself, then check:

:::premisli
What is $6 \cdot (100 - 1)$?
---
$6 \cdot 100 - 6 \cdot 1 = 600 - 6 = 594$ seats. Anyone who writes $6 \cdot 100 - 1 = 599$ has multiplied only the first term by $6$.
:::

## Pogoste napake

- **Strictly from left to right.** For $7 + 3 \cdot 5$ someone works out $10 \cdot 5 = 50$. Multiplication takes priority over addition. Correct: $3 \cdot 5 = 15$, then $7 + 15 = 22$.
- **Multiplication before division.** For $24 : 6 \cdot 2$ someone first works out $6 \cdot 2 = 12$ and gets $2$. Multiplication and division are of the same level, so we go from the left: $24 : 6 = 4$, $4 \cdot 2 = 8$. In the same way $20 - 8 + 3 = 15$, not $9$.
- **Using the laws for subtraction and division.** “I can move the brackets wherever I like.” The commutative and associative laws hold only for addition and multiplication: $(20 - 8) - 4 = 8$, but $20 - (8 - 4) = 16$.
- **Multiplying out only the first term.** For $3 \cdot (4 + 5)$ someone writes $3 \cdot 4 + 5 = 17$. We multiply every term by the factor: $3 \cdot 4 + 3 \cdot 5 = 27$. Check: $3 \cdot 9 = 27$.
- **Mistakes with zero.** “$7 \cdot 0 = 7$” or “$7 : 0 = 0$”. A product with zero is $0$. We cannot divide by zero, because there is no number that you could multiply by $0$ and get $7$. Only $0 : 7 = 0$ is true.

## Povzetek

- Names: addends, sum; minuend, subtrahend, difference; factors, product; dividend, divisor, quotient.
- Order: brackets (from the inside out), then $\cdot$ and $:$, finally $+$ and $-$; operations of the same level from left to right.
- Commutative law: $a + b = b + a$, $a \cdot b = b \cdot a$; associative law: $(a + b) + c = a + (b + c)$, $(a \cdot b) \cdot c = a \cdot (b \cdot c)$. They do not hold for subtraction and division.
- Distributive law: $a \cdot (b + c) = a \cdot b + a \cdot c$ and $a \cdot (b - c) = a \cdot b - a \cdot c$; reading it backwards is taking out a common factor.
- $a + 0 = a$, $a \cdot 1 = a$, $a \cdot 0 = 0$; we do not divide by zero.
- Check the result with the inverse operation or by calculating in another way.

## Drugače: Z analogijo

Brackets in a calculation are like **repeat signs** in sheet music. You play the part between two repeat signs twice. Let us say that between them there is a verse of $3$ bars and a chorus of $5$ bars. You play $2 \cdot (3 + 5) = 2 \cdot 8 = 16$ bars.

You get the same number if you count separately: you play the verse twice, $2 \cdot 3 = 6$ bars, and the chorus twice, $2 \cdot 5 = 10$ bars, $16$ altogether. This is the distributive law: **everything** between the signs is repeated, not just the first part.

If there are no repeat signs, only the part with “$2 \cdot$” in front of it is repeated. So there are $2 \cdot 3 + 5 = 11$ bars: the verse twice, the chorus once. Brackets are not a decoration, then: they change what you play.

## Drugače: Bolj natančno

**Why does multiplication take priority?** Multiplication is a short way of writing the addition of equal terms: $3 \cdot 4 = 4 + 4 + 4$. So $2 + 3 \cdot 4 = 2 + (4 + 4 + 4) = 14$, just as with the bars. The order is an agreement that fits this meaning.

**Why does the distributive law hold?** $3 \cdot (4 + 5)$ is $(4 + 5) + (4 + 5) + (4 + 5)$. With the commutative and associative laws we rearrange the terms into $4 + 4 + 4 + 5 + 5 + 5 = 3 \cdot 4 + 3 \cdot 5$. The same reasoning works for any numbers.

**Subtracting a sum and a difference.** When you subtract a sum, you subtract every term: $20 - (8 + 5) = 7$ and $20 - 8 - 5 = 7$. When you subtract a difference, taking away the first term takes away too much, so you add the second term back: $20 - (8 - 5) = 17$ and $20 - 8 + 5 = 17$.

**Why do we not divide by zero?** $12 : 3 = 4$ means $4 \cdot 3 = 12$. If $12 : 0$ were some number, it would have to give $12$ when we multiply it by $0$. But every product with zero is $0$, so there is no such number.

**Calculator.** Some simple pocket calculators work out each operation as soon as you type it, and for $2 + 3 \cdot 4$ they show $20$. School scientific calculators follow the agreement and show $14$. Test yours; use brackets if you need to.

## Preveri se

? Which expression has a different value from the other three?
- $2 + 3 \cdot 4$
~ The value is $2 + 12 = 14$, the same as for $3 \cdot 4 + 2$ and $2 + 12$. Multiplication comes before addition.
- $3 \cdot 4 + 2$
~ The value is $12 + 2 = 14$. The commutative law allows you to add $2$ at the end.
+ $(2 + 3) \cdot 4$
- $2 + 12$
~ This is $14$, which you get from $2 + 3 \cdot 4$ once you have done the multiplication.
> The brackets require us to add first: $5 \cdot 4 = 20$. The other three expressions have the value $14$.

? Work out the value of the expression $(14 - 2 \cdot 3) \cdot 5 - 6$.
= 34
~ 40 | You forgot the last step: you still have to subtract $6$ from $40$.
~ 174 | In the brackets you subtracted first ($14 - 2 = 12$). Inside brackets, too, multiplication comes before subtraction.
> In the brackets: $2 \cdot 3 = 6$, $14 - 6 = 8$. Then $8 \cdot 5 = 40$ and $40 - 6 = 34$.

? In the expression $20 - 8 - 4$ we put brackets around $8 - 4$: $20 - (8 - 4)$. What happens to the value?
- It stays the same, because brackets change nothing in subtraction.
~ The associative law does not hold for subtraction. The value changes from $8$ to $16$.
+ It increases, because we now subtract only $4$ from $20$, not $12$.
- It decreases, because we now subtract twice.
~ We still subtract once from $20$, just a smaller number: $8 - 4 = 4$.
> $20 - 8 - 4 = 12 - 4 = 8$, $20 - (8 - 4) = 20 - 4 = 16$. The brackets change how much we really subtract.

? Rok worked out $24 : 4 \cdot 3 + 2$ like this: (1) $4 \cdot 3 = 12$; (2) $24 : 12 = 2$; (3) $2 + 2 = 4$. Where did he first go wrong?
+ step (1)
- step (2)
~ The division $24 : 12 = 2$ is worked out correctly, but $12$ came from the wrong step (1).
- step (3)
~ The addition is correct; the mistake was made earlier.
- nowhere, the value is $4$
~ Multiplication and division are of the same level, so we go from the left. The value is $20$.
> First from the left: $24 : 4 = 6$, then $6 \cdot 3 = 18$ and $18 + 2 = 20$.

? Put the steps for working out an expression with brackets in order.
1. Work out what is in the inner brackets.
2. Work out what is in the outer brackets.
3. Outside the brackets, multiply and divide from left to right.
4. Then add and subtract from left to right.
5. Check the result with the inverse operation or by calculating in another way.
> Brackets first (from the inside out), then the operations of the higher level, finally addition and subtraction; the check comes at the end.

<<RACUN
vrednost: 2+3*4 | 14
vrednost: (2+3)*4 | 20
vrednost: 24/6*2 | 8
vrednost: 20-8+3 | 15
vrednost: 36/6/2 | 3
vrednost: 50-(12+3*(7-4)) | 29
vrednost: 3*(4+5) | 27
vrednost: 3*4+3*5 | 27
vrednost: 37*8+37*2 | 370
vrednost: 4*37*25 | 3700
vrednost: 12*15 | 180
vrednost: 5+6*4-18/3 | 23
vrednost: (48-3*6)/5+2*(9-4) | 16
vrednost: 4*125+4*25 | 600
vrednost: 6*99 | 594
vrednost: (14-2*3)*5-6 | 34
vrednost: 20-(8-4) | 16
vrednost: 24/4*3+2 | 20
vrednost: 2*(3+5) | 16
enako: a*(b+c) | a*b+a*c
enako: a*(b-c) | a*b-a*c
>>

:::simboli
a, b, c | any numbers | | | the laws hold for all numbers
:::
