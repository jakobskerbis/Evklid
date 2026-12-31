---
izvirnik: 0187de9fc2b1
stanje: preverjeno
demo: ulomki
avtor: AI
---

## Zakaj se tega učimo

Scribes in ancient Egypt measured grain, flour and ingredients for medicines with a container called a hekat. For medicines they often needed only a part of a measure. So they had special signs for a half, a quarter, an eighth and even smaller parts, all the way to $\dfrac{1}{64}$ of a measure.

In work like this a question soon comes up. An assistant measures out two quarters of a measure. Is this the same as one half? Does the patient get the same amount of medicine? The answer is yes: we can write the same quantity with different fractions.

Today the same question is solved by a nurse who breaks a tablet along its grooves, or by a pharmacist who measures out syrup with a measuring spoon. When you can write equivalent fractions and simplify a fraction, you quickly recognise when two different ways of writing mean the same thing. You will also need this for comparing fractions and for adding fractions with different denominators.

## Razlaga

**Strips that we cut.** Imagine four paper strips of equal length, one under another. Each strip is one whole tablet. We cut the first into $2$ equal parts, the second into $4$, the third into $6$, the fourth into $8$. On each of them we colour a few pieces from left to right:

| We cut the strip into | We colour | Written as |
|---|---|---|
| $2$ parts | $1$ part | $\dfrac{1}{2}$ |
| $4$ parts | $2$ parts | $\dfrac{2}{4}$ |
| $6$ parts | $3$ parts | $\dfrac{3}{6}$ |
| $8$ parts | $4$ parts | $\dfrac{4}{8}$ |

On all four strips the coloured part ends at the same vertical line, exactly in the middle. The coloured length is the same. Only the size and the number of the pieces are different.

**The same point on the number line.** You see the same on a number line from $0$ to $1$. The fractions $\dfrac{1}{2}$, $\dfrac{2}{4}$, $\dfrac{3}{6}$ and $\dfrac{4}{8}$ fall on the same point. Fractions that represent the same part of a whole are called **equivalent fractions**. They have the same value but are written differently.

:::premisli
You mark $\dfrac{3}{4}$ on a number line. Will $\dfrac{6}{8}$ be to the left of this point, to the right of it or at the same point? Predict before you read on.
---
At the same point. If you cut every quarter in half, you get eighths. So three quarters are six eighths, and the length does not change.
:::

**Equivalent fractions: we cut the pieces.** Take the strip with $\dfrac{2}{4}$ and cut each piece into $3$ smaller ones. There are now $4 \cdot 3 = 12$ pieces, $2 \cdot 3 = 6$ of them coloured. The coloured length has stayed the same, so $\dfrac{2}{4} = \dfrac{6}{12}$. The number of all the pieces and the number of coloured ones were multiplied by the same number. We have multiplied the numerator and the denominator by the same number and written an **equivalent fraction**.

**Simplifying: we glue the pieces together.** It also works in the other direction. For $\dfrac{6}{12}$ we can glue together $2$ neighbouring pieces at a time and get $\dfrac{3}{6}$. Or we can glue together $6$ pieces at a time and get $\dfrac{1}{2}$. This is **simplifying**.

But for $\dfrac{6}{12}$ it does not work with $4$ pieces at a time. We could divide all $12$ pieces into $3$ groups, but not the $6$ coloured ones: one group would be half coloured. So we simplify only by a **common factor** of the numerator and the denominator.

**A fraction in its simplest form.** When we can no longer glue the pieces together, the fraction is **in its simplest form**. The numerator and the denominator then have no common factor greater than $1$ (they are coprime numbers). The fraction $\dfrac{1}{2}$ is in its simplest form, $\dfrac{6}{12}$ is not. We get to the simplest form fastest if we glue together as many pieces at a time as the highest common factor (HCF), written D(a, b): $D(6, 12) = 6$, so in one step we get $\dfrac{1}{2}$.

:::premisli
You simplify the fraction $\dfrac{12}{18}$ by $2$ and get $\dfrac{6}{9}$. Is this fraction already in its simplest form? Why?
---
No. The numbers $6$ and $9$ are still divisible by $3$, so $\dfrac{6}{9} = \dfrac{2}{3}$. The number $2$ is a common factor, but not the highest: $D(12, 18) = 6$. By dividing by $6$ you would get to $\dfrac{2}{3}$ in one step.
:::

In the simulation below (“Equivalent fractions and simplifying”), set the numerator to $3$ and the denominator to $4$, then click “Multiply top and bottom by 2”. Watch the coloured part of the circle and the point on the number line: both stay in place, only the number and the size of the pieces change. Then set $\dfrac{8}{12}$ and click “Simplify”.

**Writing it with symbols.** What we did with strips we can write in a short way. An equivalent fraction, multiplying by a number $n \ne 0$:

$$\frac{a}{b} = \frac{a \cdot n}{b \cdot n}$$

Simplifying by a common factor $n$ of the numerator and the denominator:

$$\frac{a}{b} = \frac{a : n}{b : n}$$

For example $\dfrac{3}{5} = \dfrac{3 \cdot 4}{5 \cdot 4} = \dfrac{12}{20}$ and $\dfrac{12}{18} = \dfrac{12 : 6}{18 : 6} = \dfrac{2}{3}$. The value of the fraction stays the same, only the way it is written changes. We always multiply or divide **both**, the numerator and the denominator, by the same number.

## Rešeni primeri

### Example 1: the mark on an infusion bottle

An infusion bottle has a scale with $20$ equal divisions. A patient should receive $\dfrac{3}{4}$ of the contents. How many divisions of liquid must flow out?

**Podatki:** the part $\dfrac{3}{4}$ of the bottle, a scale with $20$ equal divisions
**Iščemo:** the number of divisions $x$ for which $\dfrac{3}{4} = \dfrac{x}{20}$

:::formula
Equivalent fraction: $\dfrac{a}{b} = \dfrac{a \cdot n}{b \cdot n}$
:::

**Rešitev:**

1. The denominator $4$ must become $20$, so $n = 20 : 4 = 5$. We imagine every quarter cut into $5$ divisions.
2. We multiply the numerator by the same number so that the value does not change: $x = 3 \cdot 5 = 15$.
3. We write: $\dfrac{3}{4} = \dfrac{15}{20}$.
4. Check by simplifying: $\dfrac{15 : 5}{20 : 5} = \dfrac{3}{4}$.
5. Answer: $15$ out of $20$ divisions must flow out.

### Example 2: molars

An adult has $32$ permanent teeth, and $12$ of them are molars. What part of all the teeth are the molars? Write it as a fraction in its simplest form.

**Podatki:** there are $32$ permanent teeth altogether, $12$ of them molars
**Iščemo:** the part that are molars as a fraction in its simplest form

:::formula
Simplifying by the highest common factor (HCF): $\dfrac{a}{b} = \dfrac{a : D(a, b)}{b : D(a, b)}$
:::

**Rešitev:**

1. The part is $\dfrac{12}{32}$: the molars in the numerator, all the teeth in the denominator.
2. Prime factorisation: $12 = 2^2 \cdot 3$ and $32 = 2^5$.
3. The only common prime factor is $2$, with the smaller exponent $2$, so $D(12, 32) = 2^2 = 4$.
4. We divide both by $4$: $\dfrac{12 : 4}{32 : 4} = \dfrac{3}{8}$.
5. The numbers $3$ and $8$ are coprime, so $\dfrac{3}{8}$ is in its simplest form.
6. Answer: molars are $\dfrac{3}{8}$ of all the permanent teeth.

### Example 3: two days of a blood donation campaign

At a blood donation campaign, $18$ out of $45$ donors had blood group A on the first day. On the second day $24$ out of $60$ had group A. Was the proportion of donors with group A the same on both days?

**Podatki:** on the first day $18$ out of $45$ donors, on the second day $24$ out of $60$ donors
**Iščemo:** whether the proportions $\dfrac{18}{45}$ and $\dfrac{24}{60}$ are equivalent

:::formula
Two fractions are equivalent if they simplify to the same fraction in its simplest form.
:::

**Rešitev:**

1. We write the proportions as the fractions $\dfrac{18}{45}$ and $\dfrac{24}{60}$. The denominators are different, so we cannot compare them just by looking.
2. First day: $18 = 2 \cdot 3^2$ and $45 = 3^2 \cdot 5$, so $D(18, 45) = 9$ and $\dfrac{18 : 9}{45 : 9} = \dfrac{2}{5}$.
3. Second day: $24 = 2^3 \cdot 3$ and $60 = 2^2 \cdot 3 \cdot 5$, so $D(24, 60) = 12$ and $\dfrac{24 : 12}{60 : 12} = \dfrac{2}{5}$.
4. The simplest forms are equal, so the proportions are equivalent.
5. Answer: yes, on both days $2$ out of every $5$ donors had group A.

### Example 4: your turn

A newborn baby sleeps approximately $16$ hours a day. What part of a day ($24$ hours) is this? Write it as a fraction in its simplest form.

**Podatki:** sleep $16$ hours, a day has $24$ hours
**Iščemo:** the part of the day as a fraction in its simplest form

:::formula
$\dfrac{a}{b} = \dfrac{a : D(a, b)}{b : D(a, b)}$
:::

**Rešitev:**

1. The part of the day is $\dfrac{16}{24}$.
2. Prime factorisation: $16 = 2^4$ and $24 = 2^3 \cdot 3$, so $D(16, 24) = 2^3 = 8$.
3. Simplify it yourself, then check:

:::premisli
Which fraction in its simplest form do you get from $\dfrac{16}{24}$?
---
$\dfrac{16 : 8}{24 : 8} = \dfrac{2}{3}$. A newborn baby sleeps for approximately two thirds of the day.
:::

## Pogoste napake

- **Only the denominator is multiplied.** “I need twelfths, so $\dfrac{2}{3} = \dfrac{2}{12}$.” In this way you made the pieces smaller, but you did not increase their number. $\dfrac{2}{12}$ is only a quarter of the value of $\dfrac{2}{3}$. Correction: whatever you do to the denominator, do to the numerator too, $\dfrac{2}{3} = \dfrac{8}{12}$.
- **Adding instead of multiplying.** “I add $2$ to both: $\dfrac{1}{2} = \dfrac{3}{4}$.” But on a strip $\dfrac{3}{4}$ covers more than $\dfrac{1}{2}$. Writing an equivalent fraction means cutting every piece into an equal number of parts, and that is multiplication. Correction: multiply the numerator and the denominator to get an equivalent fraction, divide them to simplify.
- **Cancelling terms of a sum.** In $\dfrac{2 + 3}{2 + 5}$ a pupil crosses out both twos and gets $\dfrac{3}{5}$. But $\dfrac{2 + 3}{2 + 5} = \dfrac{5}{7}$, which is not $\dfrac{3}{5}$. You can simplify only if you divide the *whole* numerator and the *whole* denominator by the same number.
- **Stopping too early.** $\dfrac{24}{36} = \dfrac{12}{18}$ is correct, but the fraction is not in its simplest form yet. Correction: divide by $D(24, 36) = 12$ and you get $\dfrac{2}{3}$, or check after every step whether the numbers still have a common factor.
- **Larger numbers, a larger fraction.** “$\dfrac{15}{20}$ is more than $\dfrac{3}{4}$, because the numbers are larger.” On a strip they cover the same length, only the pieces are smaller. Correction: compare the values using the simplest form.

## Povzetek

- Equivalent fractions have the same value but are written differently. On a strip or a number line they cover the same length.
- Equivalent fraction: we multiply the numerator and the denominator by the same number ($\ne 0$).
- Simplifying: we divide the numerator and the denominator by the same common factor.
- A fraction in its simplest form has no common factor of the numerator and the denominator greater than $1$.
- We get to the simplest form by dividing by the highest common factor (HCF).
- We check whether two fractions are equivalent by simplifying both to their simplest form.

## Drugače: Z analogijo

You can draw the same picture with large or with tiny squares (pixels). Take a small flag that is red on the left half and white on the right. You can draw it with $2$ large squares: $1$ out of $2$ is red.

If you divide each square into $4$ smaller ones, you have $8$ squares. $4$ out of $8$ are red. The picture is the same, only the grid is finer: $\dfrac{1}{2} = \dfrac{4}{8}$. This is an equivalent fraction.

Simplifying is the opposite direction: you join small squares into larger ones. But you may join them only so that no larger square is half red and half white. A fraction in its simplest form is the coarsest grid that still shows the picture without a mistake.

The comparison has a limit: in a picture we divide a square into a grid, but with a fraction we cut a piece into any number of equal parts.

## Drugače: Iz vsakdanjega življenja

**Chocolate.** A bar has $12$ squares. If you eat $6$ squares, you have eaten $\dfrac{6}{12}$ of the bar, which is half the bar. When you tell a friend “I ate half”, you have simplified a fraction:

$$\frac{6}{12} = \frac{6 : 6}{12 : 6} = \frac{1}{2}$$

**The clock.** $30$ minutes out of $60$ is $\dfrac{30}{60} = \dfrac{1}{2}$ of an hour. $15$ minutes is $\dfrac{15}{60} = \dfrac{1}{4}$ of an hour. So you simplify fractions every day without realising it.

**A recipe.** A recipe needs $\dfrac{1}{2}$ of a cup of flour, but you only have a measure for $\dfrac{1}{4}$ of a cup. You write an equivalent fraction: $\dfrac{1}{2} = \dfrac{2}{4}$, so you have to fill the measure twice.

## Drugače: Korak za korakom s številkami

Simplifying the fraction $\dfrac{18}{48}$ with divisibility rules:

| Step | What we do | Result |
|---|---|---|
| 1 | Both numbers are even, so we divide by $2$. | $\dfrac{9}{24}$ |
| 2 | The digit sum of $9$ is $9$, and of $24$ it is $6$. Both are divisible by $3$. | $\dfrac{3}{8}$ |
| 3 | $3$ and $8$ have no common factor greater than $1$. | simplest form |

In one step: $D(18, 48) = 6$, so $\dfrac{18 : 6}{48 : 6} = \dfrac{3}{8}$.

## Drugače: Bolj natančno

Why does the value of a fraction not change when we write it as an equivalent fraction? The fraction $\dfrac{a}{b}$ is the quotient $a : b$. A quotient does not change if we multiply the dividend and the divisor by the same number $n \ne 0$:

$$\frac{a \cdot n}{b \cdot n} = \frac{a}{b} \cdot \frac{n}{n} = \frac{a}{b} \cdot 1$$

The fraction $\dfrac{n}{n}$ is equal to $1$, and multiplying by $1$ does not change the value.

Two fractions $\dfrac{a}{b}$ and $\dfrac{c}{d}$ are equivalent exactly when $a \cdot d = b \cdot c$. For the fractions from Example 3 we have $18 \cdot 60 = 1080$ and $45 \cdot 24 = 1080$. The products are equal, so the fractions are equivalent, which agrees with simplifying.

## Preveri se

? We multiply the numerator and the denominator of a fraction by $3$. What happens to the value of the fraction?
- It triples.
~ It would triple if you multiplied only the numerator by $3$. Because you multiply the denominator too, the pieces are three times smaller, but there are three times as many.
+ It stays the same.
- It decreases to one third.
~ It would decrease to one third if you multiplied only the denominator by $3$. Because you multiply the numerator too, the two effects cancel out.
- It increases by $3$.
~ Multiplying is not adding. Because you multiply both parts by the same number, the value does not change at all.
> This is an equivalent fraction: $\dfrac{a \cdot 3}{b \cdot 3} = \dfrac{a}{b}$. We cut every piece into $3$ parts, so there are three times as many pieces, but they are three times smaller.

? Three of the fractions are equivalent to $\dfrac{2}{5}$, one does not belong. Which one?
- $\dfrac{4}{10}$
~ $\dfrac{4}{10}$ is $\dfrac{2}{5}$ with the numerator and the denominator multiplied by $2$, so it belongs.
- $\dfrac{14}{35}$
~ $14 = 2 \cdot 7$ and $35 = 5 \cdot 7$. This is $\dfrac{2}{5}$ with the numerator and the denominator multiplied by $7$; do not let the unusual factor confuse you.
+ $\dfrac{6}{12}$
- $\dfrac{10}{25}$
~ Simplify by $5$ and you get $\dfrac{2}{5}$. It belongs.
> $\dfrac{4}{10}$, $\dfrac{14}{35}$ and $\dfrac{10}{25}$ simplify to $\dfrac{2}{5}$. But the fraction $\dfrac{6}{12}$ simplifies to $\dfrac{1}{2}$: the numerator is $3 \cdot 2$, but the denominator is not $3 \cdot 5 = 15$.

? Luka is simplifying $\dfrac{36}{48}$. (1) He divides by $2$ and gets $\dfrac{18}{24}$. (2) He divides by $3$ and gets $\dfrac{6}{8}$. (3) He writes that $\dfrac{6}{8}$ is in its simplest form. Which step is wrong?
- Step 1
~ $36 : 2 = 18$ and $48 : 2 = 24$. Both numbers are even, so dividing by $2$ is allowed.
- Step 2
~ $18 : 3 = 6$ and $24 : 3 = 8$. $3$ is also a common factor, so the step is correct.
+ Step 3
- None, everything is right.
~ The numbers $6$ and $8$ are still both even, so the fraction is not in its simplest form yet.
> $6$ and $8$ have the common factor $2$, so $\dfrac{6}{8} = \dfrac{3}{4}$. In one step: $D(36, 48) = 12$ and $\dfrac{36 : 12}{48 : 12} = \dfrac{3}{4}$.

? Write the fraction $\dfrac{42}{56}$ in its simplest form.
- $\dfrac{21}{28}$
~ You simplified by $2$, but $21$ and $28$ are still divisible by $7$. The fraction is not in its simplest form yet.
- $\dfrac{6}{8}$
~ You simplified by $7$, but $6$ and $8$ are still even. The fraction is not in its simplest form yet.
- $\dfrac{7}{8}$
~ You divided the numerator by $6$ and the denominator by $7$. You must divide both by the same number, otherwise the value changes.
+ $\dfrac{3}{4}$
> $42 = 2 \cdot 3 \cdot 7$ and $56 = 2^3 \cdot 7$, so $D(42, 56) = 2 \cdot 7 = 14$ and $\dfrac{42 : 14}{56 : 14} = \dfrac{3}{4}$.

? A doctor prescribes $\dfrac{6}{8}$ of a measuring spoon of syrup. The spoon only has marks for quarters. Up to which mark do you pour the syrup?
- up to the mark $\dfrac{2}{4}$
~ You subtracted $4$ from the numerator and the denominator. Subtracting changes the value: $\dfrac{2}{4}$ is only half a spoon, less than prescribed.
+ up to the mark $\dfrac{3}{4}$
- up to the mark $\dfrac{6}{4}$
~ You changed the denominator but copied the numerator. $\dfrac{6}{4}$ is more than a whole spoon and twice the prescribed dose.
> We simplify $\dfrac{6}{8}$ by $2$: $\dfrac{6 : 2}{8 : 2} = \dfrac{3}{4}$. You pour the syrup up to the mark for three quarters.

:::simboli
a | numerator | |
b | denominator | | | b ≠ 0
n | number by which we multiply or divide the numerator and the denominator | | | n ≠ 0; when simplifying, a common factor of a and b
D | highest common factor (HCF) | | | simplifying by D(a, b) gives the simplest form
:::
