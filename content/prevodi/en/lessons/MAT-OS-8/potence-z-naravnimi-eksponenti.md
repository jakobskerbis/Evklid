---
izvirnik: 0ea4ad5f1799
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a sheet of paper approximately $0.1\,\text{mm}$ thick and fold it in half. The stack is now $0.2\,\text{mm}$ thick. One more fold: $0.4\,\text{mm}$. Each fold doubles the thickness.

**A puzzle before you read on:** let us say you could fold the paper as many times as you like. How many times would you have to fold it for the stack to reach the Moon, approximately $384\,400\,\text{km}$ away? Write down your estimate. A hundred folds? A thousand? A million?

Most people guess far too many. $42$ folds are enough! After $41$ folds the stack would be approximately $220\,000\,\text{km}$ high, and after $42$ approximately $440\,000\,\text{km}$, which is already further than the Moon. In reality you cannot fold paper more than a few times, but the calculation is still right.

The number of layers after $42$ folds is a product of forty-two twos. Nobody writes out such a product in full. We have a short notation for it, a **power**. Astronomers need it all the time, because distances and numbers of stars in the universe are enormous.

## Razlaga

**1. The old and the new side by side.** You already know multiplication as a short notation for adding equal numbers: $4 + 4 + 4 = 3 \cdot 4$. A power does the same with the multiplication of equal factors: $4 \cdot 4 \cdot 4 = 4^3$. The differences are more important than the similarities:

| | multiplication | power |
|---|---|---|
| shortens | adding equal numbers | multiplying equal numbers |
| example | $4 + 4 + 4 = 12$ | $4 \cdot 4 \cdot 4 = 64$ |
| the number $3$ tells | how many numbers are added | how many factors there are |
| swapping the numbers | $3 \cdot 4 = 4 \cdot 3$ | $4^3 \ne 3^4$ |

The last row is a surprise: $4^3 = 64$, $3^4 = 81$. In a power you must not swap the roles of the numbers.

**2. Names.** We write the product of $n$ equal factors $a$ as a power:

$$a^n = \underbrace{a \cdot a \cdot \ldots \cdot a}_{n \text{ factors}}$$

- $a$ is the **base**, the number that we multiply by itself;
- $n$ is the **exponent**, a natural number that tells how many factors there are in the product;
- $a^n$ is the **power**; the number we get is the **value of the power**.

We read $5^3$ as “five to the power of three”: $5^3 = 5 \cdot 5 \cdot 5 = 125$. With the exponent $2$ we say “squared”, and with $3$ “cubed”. A power with the exponent $1$ is simply the base: $a^1 = a$.

The main difference from multiplication: the exponent is not a factor. $2^4$ is not $2 \cdot 4 = 8$ but $2 \cdot 2 \cdot 2 \cdot 2 = 16$.

:::premisli
Which is greater: $2^5$ or $5^2$? First predict, then calculate.
---
$2^5 = 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 = 32$ and $5^2 = 5 \cdot 5 = 25$, so $2^5$ is greater. In multiplication it does not matter which way round you put the numbers ($2 \cdot 5 = 5 \cdot 2$), but in a power swapping the base and the exponent gives a different number.
:::

In the simulation below (Powers) set the base to $2$ and move the exponent from $1$ to $6$. Notice: each next column is **twice** as high, not higher by $2$. Multiples of the number $2$ grow by adding ($2, 4, 6, 8$), while powers of the number $2$ grow by multiplying ($2, 4, 8, 16$). Then set the base to $-2$ and see when the value is negative.

**3. A negative base.** You already know the sign rule for multiplication: two negative factors give a positive product. So in a power with a negative base we count the factors:

- $(-2)^3 = (-2) \cdot (-2) \cdot (-2) = -8$: odd exponent, the value is negative;
- $(-2)^4 = (-2) \cdot (-2) \cdot (-2) \cdot (-2) = 16$: even exponent, the value is positive.

We always write a negative base in brackets. The notation $-2^4$ means $-(2^4) = -16$: here the minus is not part of the base but a sign in front of the whole power.

**4. Multiplying powers with the same base.** Write out $2^3 \cdot 2^2$:

$$2^3 \cdot 2^2 = (2 \cdot 2 \cdot 2) \cdot (2 \cdot 2) = 2^5$$

We just put the factors in one row, so there are $3 + 2 = 5$ of them. In general:

$$a^m \cdot a^n = a^{m+n}$$

We copy the base and add the exponents. Example: $3^2 \cdot 3^4 = 3^6 = 729$. Notice the contrast: with powers, multiplication turns into adding the exponents, that is, into an operation “one level lower”.

:::premisli
Why would $2^3 \cdot 2^4 = 2^{12}$ be wrong? Think how many factors $2$ there are in the product.
---
In $2^3$ there are three factors $2$, in $2^4$ four. In the product they stand next to each other, so there are $3 + 4 = 7$ of them: $2^3 \cdot 2^4 = 2^7 = 128$. The exponent $12$ would count factors that are not there. The numbers of factors are added, not multiplied.
:::

**5. Dividing powers with the same base.** Write $5^5 : 5^2$ as a fraction:

$$\frac{5 \cdot 5 \cdot 5 \cdot 5 \cdot 5}{5 \cdot 5} = 5 \cdot 5 \cdot 5 = 5^3$$

We cancelled two factors in the denominator with two in the numerator, and $5 - 2 = 3$ factors are left. For $m > n$ and $a \ne 0$:

$$a^m : a^n = a^{m-n}$$

We copy the base and subtract the exponents. Example: $5^7 : 5^3 = 5^4 = 625$. Again a contrast: dividing powers becomes subtracting the exponents. The condition $a \ne 0$ is necessary, because we do not divide by $0$.

**6. Where the rules do not hold.** Both rules hold only when the bases are **equal**. We cannot write the expression $2^3 \cdot 3^4$ as a single power with the same base. The rules also hold only for multiplication and division, not for addition: $2^3 + 2^2 = 8 + 4 = 12$, but $2^5$ is $32$.

## Rešeni primeri

### Example 1: writing a power and its value

a) Write $7 \cdot 7 \cdot 7 \cdot 7$ as a power.
b) Calculate the value of the power $3^4$.
c) Calculate $(-2)^5$.

**Podatki:** the product $7 \cdot 7 \cdot 7 \cdot 7$, the powers $3^4$ and $(-2)^5$
**Iščemo:** the product written as a power and the values of both powers

:::formula
$a^n = a \cdot a \cdot \ldots \cdot a$ ($n$ factors); with a negative base an odd exponent gives a negative value.
:::

**Rešitev:**

1. a) The factor $7$ appears four times, so the base is $7$ and the exponent $4$: $7^4$.
2. b) We write out $3^4 = 3 \cdot 3 \cdot 3 \cdot 3$ and multiply step by step so as not to make a mistake: $3 \cdot 3 = 9$, $9 \cdot 3 = 27$, $27 \cdot 3 = 81$.
3. c) The base is negative and the exponent $5$ is odd, so the value will be negative. The absolute value is $2^5 = 32$.
4. Answer: $7 \cdot 7 \cdot 7 \cdot 7 = 7^4$, $3^4 = 81$ and $(-2)^5 = -32$.

### Example 2: the rules for multiplication and division

Write as a single power and calculate the value:

a) $2^3 \cdot 2^4$
b) $5^6 : 5^4$
c) $a^5 \cdot a^2$ (only written as a single power)

**Podatki:** the expressions $2^3 \cdot 2^4$, $5^6 : 5^4$ and $a^5 \cdot a^2$
**Iščemo:** each expression as a single power, and in a) and b) also the value

:::formula
$a^m \cdot a^n = a^{m+n}$ and $a^m : a^n = a^{m-n}$ (same base, $m > n$)
:::

**Rešitev:**

1. a) The bases are equal, so we add the exponents: $2^3 \cdot 2^4 = 2^{3+4} = 2^7 = 128$.
2. Check: $2^3 = 8$, $2^4 = 16$ and $8 \cdot 16 = 128$. ✓
3. b) The bases are equal, so we subtract the exponents: $5^6 : 5^4 = 5^{6-4} = 5^2 = 25$.
4. Check: $5^6 = 15\,625$, $5^4 = 625$ and $15\,625 : 625 = 25$. ✓
5. c) The base is $a$ in both, so $a^5 \cdot a^2 = a^{5+2} = a^7$.
6. Answer: $2^7 = 128$, $5^2 = 25$ and $a^7$.

### Example 3: data from a space probe

A space probe has taken $2^5$ photographs of a planet. Each photograph takes up $2^{20}$ bytes. The probe sends data towards the Earth at a speed of $2^{15}$ bytes per second. How many bytes must it send and how long does the transfer take?

**Podatki:** number of photographs $2^5$, size of one photograph $2^{20}$ bytes, transfer speed $2^{15}$ bytes per second
**Iščemo:** the total number of bytes sent and the transfer time

:::formula
$a^m \cdot a^n = a^{m+n}$ for the total number of bytes, then $a^m : a^n = a^{m-n}$ for the time
:::

**Rešitev:**

1. We get the total number of bytes by multiplying the number of photographs by the size of one. The base is $2$ in both, so we add the exponents: $2^5 \cdot 2^{20} = 2^{25}$ bytes.
2. We get the time by dividing the total number of bytes by the number of bytes that the probe sends in one second: $2^{25} : 2^{15} = 2^{10}$ seconds.
3. The value: $2^{10} = 1024\,\text{s}$.
4. Since $17 \cdot 60 = 1020$, this is $17\,\text{min}$ and $4\,\text{s}$.
5. Answer: the probe sends $2^{25}$ bytes (that is $33\,554\,432$ bytes), and the transfer takes $1024\,\text{s}$, approximately $17$ minutes. With the rules for powers we did not have to multiply these large numbers.

### Example 4: your turn

You fold a sheet of paper $0.1\,\text{mm}$ thick $10$ times. Each fold doubles the number of layers. How thick is the stack?

**Podatki:** thickness of the sheet $0.1\,\text{mm}$, number of folds $10$, each fold doubles the number of layers
**Iščemo:** the thickness of the stack after $10$ folds

:::formula
After $n$ folds there are $2^n$ layers; the thickness of the stack is $0.1\,\text{mm} \cdot 2^n$.
:::

**Rešitev:**

1. After $1$ fold there are $2$ layers, after $2$ folds $2 \cdot 2 = 2^2 = 4$, after $3$ folds $2^3 = 8$. After $n$ folds there are $2^n$ layers.
2. After $10$ folds there are $2^{10}$ layers. You can make the calculation easier with the multiplication rule: $2^{10} = 2^5 \cdot 2^5$.
3. Calculate the number of layers and the thickness yourself, then check:

:::premisli
First predict: after $10$ folds, will the stack be thinner or thicker than $1\,\text{cm}$? Then calculate the number of layers and the thickness of the stack.
---
$2^5 = 32$, so there are $2^{10} = 32 \cdot 32 = 1024$ layers. Thickness: $1024 \cdot 0.1\,\text{mm} = 102.4\,\text{mm}$, approximately $10\,\text{cm}$, so much thicker than $1\,\text{cm}$. After only ten folds a thin sheet becomes a stack as thick as the width of a palm.
:::

## Pogoste napake

- **The exponent as a factor.** The pupil calculates $2^4 = 2 \cdot 4 = 8$, as if this were multiplication. But the exponent tells how many factors there are: $2^4 = 2 \cdot 2 \cdot 2 \cdot 2 = 16$. If you are not sure, write the power out.
- **You multiply or divide the exponents.** The pupil writes $a^3 \cdot a^2 = a^6$ or $a^6 : a^2 = a^3$. When you write out the product, you see $3 + 2 = 5$ factors, and in the division $2$ of the $6$ factors cancel and $4$ are left. Correct: $a^5$ and $a^4$.
- **You multiply the bases too.** The pupil writes $2^3 \cdot 2^4 = 4^7$, because they “multiply everything they see”. The base tells which factor is repeated, and that stays $2$: $2^7$.
- **The rule for different bases or for a sum.** The pupil writes $2^3 \cdot 3^2 = 6^5$ or $2^3 + 2^2 = 2^5$. The rules hold only for multiplying and dividing powers with the same base. You calculate such expressions step by step: $8 \cdot 9 = 72$ and $8 + 4 = 12$.
- **A minus without brackets.** The pupil thinks that $-3^2 = 9$. Without brackets we raise only $3$ to the power, and the minus stays in front of the result: $-3^2 = -9$, $(-3)^2 = 9$.

## Povzetek

- The power $a^n$ is the product of $n$ equal factors $a$; $a$ is the base, $n$ the exponent. $a^1 = a$.
- The exponent is not a factor: $2^4 = 16$, not $8$. We must not swap the base and the exponent: $4^3 \ne 3^4$.
- Negative base: an even exponent gives a positive value, an odd one a negative value. We write a negative base in brackets; $-2^4 = -16$, $(-2)^4 = 16$.
- Multiplying powers with the same base: $a^m \cdot a^n = a^{m+n}$.
- Dividing powers with the same base: $a^m : a^n = a^{m-n}$ (for $m > n$, $a \ne 0$).
- The rules do not hold for different bases or for adding powers.

## Drugače: Na sliki

The exponents $2$ and $3$ have a geometric meaning.

- $5^2$: a square with side $5$ has $5$ rows of $5$ tiles, $25$ tiles altogether. That is why we say “squared”.
- $3^3$: a cube with edge $3$ has $3$ layers with $3 \cdot 3 = 9$ little cubes in each, $27$ little cubes altogether. That is why we say “cubed”.

You can “see” the multiplication rule too. Draw the factors as beads on a string:

$$\underbrace{2 \cdot 2 \cdot 2}_{3} \cdot \underbrace{2 \cdot 2}_{2} = \underbrace{2 \cdot 2 \cdot 2 \cdot 2 \cdot 2}_{5}$$

You tie two strings into one. There are $3 + 2 = 5$ beads, so the exponent is a sum. In division you take beads off one string: from five you take two and three are left.

## Drugače: Iz vsakdanjega življenja

**A chain message.** You receive a message and forward it to three friends. Each of them sends it to three new people, and so on.

- In round 1, $3$ people receive it: $3^1 = 3$.
- In round 2, $3 \cdot 3 = 3^2 = 9$ people receive it.
- In round 3, $3^3 = 27$ people receive it.
- In round 4, $3^4 = 81$ people receive it.

The number grows very quickly, because in every round it is multiplied by $3$. Rumours spread and bacteria multiply just as quickly.

**Division.** In round 5, $3^5 = 243$ people receive the message, and in round 3, $3^3 = 27$ people. The fifth round is larger by a factor of $3^5 : 3^3 = 3^2 = 9$. Indeed: $243 : 27 = 9$. Two rounds passed between round 3 and round 5, so the number was multiplied by $3$ twice.

## Preveri se

? Which statement about the power $5^3$ is correct?
- $5^3$ means $5 \cdot 3$.
~ The exponent is not a factor. It tells how many times we write the base as a factor.
- The base is $3$ and the exponent is $5$.
~ The base is at the bottom, the exponent at the top right. Here the base is $5$.
+ The base is $5$, the exponent is $3$, and the power means $5 \cdot 5 \cdot 5$.
- $5^3$ is equal to $3^5$.
~ In a power we must not swap the base and the exponent: $5^3 = 125$, $3^5 = 243$.
> $5^3 = 5 \cdot 5 \cdot 5 = 125$: the base $5$ appears three times as a factor.

? What is $2^3 \cdot 2^2$?
- $12$
~ This is $8 + 4$. We multiply the powers, we do not add them: $8 \cdot 4 = 32$.
- $64$
~ This is $2^6$: you multiplied the exponents. When multiplying, we add them.
+ $32$
- $1024$
~ This is $4^5$: you multiplied the bases too. The base stays $2$.
> $2^3 \cdot 2^2 = 2^{3+2} = 2^5 = 32$. Check: $8 \cdot 4 = 32$.

? Tim calculated: $3^8 : 3^2 = 3^4 = 81$. Where is the mistake?
- The mistake is in the last step, $3^4$ is not $81$.
~ $3^4 = 3 \cdot 3 \cdot 3 \cdot 3 = 81$ is correct. The mistake is earlier.
- He should have divided the bases too, $3 : 3 = 1$.
~ When dividing powers the base does not change, it stays $3$.
+ He divided the exponents, but he should have subtracted them: $3^8 : 3^2 = 3^6 = 729$.
- There is no mistake.
~ Write it out: of the eight factors $3$ two cancel, and six are left, not four.
> $3^8 : 3^2 = 3^{8-2} = 3^6 = 729$. When dividing we subtract the exponents.

? Compare $-2^4$ and $(-2)^4$. What is true?
- Both are equal to $16$.
~ Without brackets the minus is not part of the base: $-2^4 = -(2 \cdot 2 \cdot 2 \cdot 2) = -16$.
- Both are equal to $-16$.
~ In $(-2)^4$ there are four negative factors; an even number of negative factors gives a positive product, $16$.
+ $-2^4 = -16$ and $(-2)^4 = 16$, so $-2^4 < (-2)^4$.
> In $(-2)^4$ the base is $-2$ and the exponent is even, so the value is $16$. In $-2^4$ we raise only $2$ to the power and add a minus to the result: $-16$.

? Astronomers divided an image of the sky into $4^3$ equal fields. In each field there are approximately $4^2$ stars. Approximately how many stars are in the image?
- $80$
~ This is $64 + 16$. You get the number of stars by multiplying: fields times stars in a field.
- $4096$
~ This is $4^6$: you multiplied the exponents instead of adding them.
- $16^5$
~ You multiplied the bases too. The base stays $4$.
+ $1024$
> $4^3 \cdot 4^2 = 4^{3+2} = 4^5 = 1024$. Check: $64 \cdot 16 = 1024$.

:::simboli
a | base of a power | | | the number that we multiply by itself
m, n | exponent | | | a natural number; tells the number of factors, in division $m > n$
:::
