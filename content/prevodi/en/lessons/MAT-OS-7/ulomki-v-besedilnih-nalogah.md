---
izvirnik: 55a42841f3b4
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In autumn, ornithologists (scientists who study birds) ringed birds in a park. There were $18$ tits, which is $\dfrac{3}{8}$ of all the ringed birds. Gal from your class quickly calculates: “The total number of birds is $\dfrac{3}{8}$ of $18$, which is $6.75$.”

You can see without calculating that something is wrong: there cannot be $6.75$ birds. Gal mixed up the **part** and the **whole**.

In word problems a fraction always tells you **what part of some whole** is meant. The problems are mainly of two kinds:

- you know the whole and are looking for its **part** (how many days it rained in June if it rained on $\dfrac{2}{5}$ of the days),
- you know the part and are looking for the **whole** (how many birds there are altogether if $\dfrac{3}{8}$ of them means $18$ tits).

The two kinds are similar, but you tackle them differently. Once you see the difference, you will not repeat Gal's mistake.

## Razlaga

**1. The whole and the part.** In every problem first find the **whole**: this is the quantity that corresponds to the number $1$. We draw it as a full bar, a rectangle that we divide into equal parts. The fraction $\dfrac{a}{b}$ tells us to divide the whole into $b$ equal parts and take $a$ of them.

- The denominator $b$ tells us how many equal parts we divide the whole into.
- The numerator $a$ tells us how many of these parts we take.

**2. A part of the whole (you already know this).** When you are looking for $\dfrac{a}{b}$ of the whole $c$, you divide the whole into $b$ equal parts and take $a$ parts:

$$\frac{a}{b} \text{ of } c = c : b \cdot a = \frac{a}{b} \cdot c$$

With fractions the word “of” means **multiplication**. For example, $\dfrac{3}{4}$ of $28$ is $28 : 4 \cdot 3 = 7 \cdot 3 = 21$.

**3. The whole from a part (new).** Gal's problem is different: we do not know the whole, but we do know a part. We divide the bar for all the birds into $8$ equal parts. The tits are $3$ parts and together they measure $18$:

:::risba skica
opis: A bar of 8 equal parts represents all the ringed birds. The first 3 parts are blue, above them it says “tits: 18”, and each of them has a 6 in it. The other 5 parts are empty. Below the bar it says “all birds: 8 parts = ?”.
območje: 0; 0 .. 8; 3
pravokotnik: 0; 1 .. 1; 2 | modra
pravokotnik: 1; 1 .. 2; 2 | modra
pravokotnik: 2; 1 .. 3; 2 | modra
pravokotnik: 3; 1 .. 4; 2
pravokotnik: 4; 1 .. 5; 2
pravokotnik: 5; 1 .. 6; 2
pravokotnik: 6; 1 .. 7; 2
pravokotnik: 7; 1 .. 8; 2
napis: 0,5; 1,5 | 6 | sredina
napis: 1,5; 1,5 | 6 | sredina
napis: 2,5; 1,5 | 6 | sredina
napis: 1,5; 2,5 | tits: 18 | sredina
napis: 4; 0,4 | all birds: 8 parts = ? | sredina
:::

:::premisli
Before you calculate: will there be more or fewer than $18$ birds altogether? Why?
---
More. The tits are only $3$ parts out of $8$, while the whole has all $8$ parts. Since $\dfrac{3}{8}$ is less than $1$, the part is smaller than the whole. Gal's result $6.75$ is less than $18$, so it is certainly wrong.
:::

One part is $18 : 3 = 6$ birds, and the whole ($8$ parts) is $6 \cdot 8 = 48$ birds. In general: if $\dfrac{a}{b}$ of the whole equals $d$, then $a$ parts together measure $d$. One part measures $d : a$, and the whole ($b$ parts) is

$$\text{whole} = d : a \cdot b = d : \frac{a}{b}$$

Let us put the two kinds of problem side by side:

| | Part of the whole | Whole from a part |
|---|---|---|
| You know | the whole $c$ | the part $d$ |
| One part | $c : b$ | $d : a$ |
| Result | one part $\cdot\, a$ | one part $\cdot\, b$ |
| Fraction | $\cdot \dfrac{a}{b}$ | $: \dfrac{a}{b}$ |

In both you first calculate one part. The difference is which number you divide by and which you multiply by. When you are looking for the part, you divide by the denominator; when you are looking for the whole, you divide by the numerator. With a fraction less than $1$ the part is smaller than the whole. Use this to check the result quickly.

**4. The remainder.** If you take $\dfrac{a}{b}$ from the whole, what remains is

$$1 - \frac{a}{b} = \frac{b - a}{b}$$

of the whole. If $\dfrac{1}{3}$ of the snow has already melted, there is still $\dfrac{2}{3}$ of the snow.

**5. A part of the remainder or a part of the whole?** Again two similar phrases with different meanings. “$\dfrac{1}{4}$ of the whole” refers to the original whole. With “$\dfrac{1}{4}$ of the **remainder**” (or of **what is left**) the remainder becomes the new whole.

:::premisli
Which is more: $\dfrac{1}{4}$ of the whole or $\dfrac{1}{4}$ of the remainder (when the remainder is $\dfrac{2}{3}$ of the whole)? Predict, then check with fractions.
---
$\dfrac{1}{4}$ of the whole is more. The remainder is smaller than the whole, so a quarter of it is smaller too: $\dfrac{1}{4} = \dfrac{3}{12}$, $\dfrac{1}{6} = \dfrac{2}{12}$.
:::

Let us calculate. If the remainder is $\dfrac{2}{3}$ of the whole, then $\dfrac{1}{4}$ of the remainder is

$$\frac{1}{4} \cdot \frac{2}{3} = \frac{2}{12} = \frac{1}{6} \text{ of the original whole.}$$

**6. How to tackle a problem.** Use these steps:

1. Read the problem and work out what the whole is.
2. Write down the data: the fractions and the known quantities with units.
3. Decide whether you are looking for a part or the whole.
4. Draw a bar and divide it into as many parts as the denominator shows.
5. Calculate the value of one part, then the quantity you are looking for.
6. Check the result against the text and write the answer in a sentence.

In the simulation below (“Bar model for word problems”) set the denominator to $8$, the numerator to $3$ and the known part to $18$. Watch how the bar shows one part $6$ and the whole $48$. Then increase the numerator to $6$: the whole gets smaller, because the same known part now stands for more parts.

## Rešeni primeri

### Example 1 (easier)

June has $30$ days. It rained on $\dfrac{2}{5}$ of the days in June. On how many days did it rain?

**Podatki:** the whole: $30$ days; $\dfrac{2}{5}$ of the days were rainy
**Iščemo:** the number of rainy days

:::formula
Part of the whole: $\dfrac{a}{b}$ of $c$ $= c : b \cdot a$
:::

**Rešitev:**

1. The whole is $30$ days. We divide it into $5$ equal parts: $30 : 5 = 6$. One part is $6$ days.
2. We take $2$ parts: $6 \cdot 2 = 12$.
3. We check by multiplying by the fraction: $\dfrac{2}{5} \cdot 30 = \dfrac{60}{5} = 12$.
4. Answer: in June it rained on $12$ days.

### Example 2 (medium)

Marko has read $\dfrac{2}{5}$ of a book, which is $96$ pages. How many pages does the book have? How many pages does he still have to read?

**Podatki:** the part read: $\dfrac{2}{5}$ of the book; this is $96$ pages
**Iščemo:** the total number of pages in the book and the number of pages he still has to read

:::formula
Whole from a part: if $\dfrac{a}{b}$ of the whole equals $d$, the whole is $d : a \cdot b$. The remainder is $1 - \dfrac{a}{b}$ of the whole.
:::

**Rešitev:**

1. We draw the book (the whole) as a bar with $5$ equal parts. Two parts together measure $96$ pages.
2. One part: $96 : 2 = 48$ pages.
3. The whole has $5$ parts: $48 \cdot 5 = 240$ pages.
4. He has $1 - \dfrac{2}{5} = \dfrac{3}{5}$ of the book left, which is $3$ parts: $48 \cdot 3 = 144$ pages.
5. We check: $96 + 144 = 240$.
6. Answer: the book has $240$ pages, and Marko still has to read $144$ pages.

### Example 3 (harder)

Ana spent $\dfrac{1}{3}$ of her pocket money on the cinema, then $\dfrac{1}{4}$ of the remainder on a book. She still had €$18$ left. How much pocket money did she have at the start?

**Podatki:** on the cinema: $\dfrac{1}{3}$ of the pocket money; on the book: $\dfrac{1}{4}$ of the remainder; €$18$ is left at the end
**Iščemo:** the pocket money at the start

:::formula
Remainder: $1 - \dfrac{a}{b}$; part of the remainder: $\dfrac{1}{4} \cdot \text{remainder}$; whole from a part: $d : \dfrac{a}{b}$
:::

**Rešitev:**

1. After the cinema $1 - \dfrac{1}{3} = \dfrac{2}{3}$ of the pocket money is left.
2. On the book she spends $\dfrac{1}{4}$ of the remainder: $\dfrac{1}{4} \cdot \dfrac{2}{3} = \dfrac{2}{12} = \dfrac{1}{6}$ of the pocket money.
3. At the end $\dfrac{2}{3} - \dfrac{1}{6} = \dfrac{4}{6} - \dfrac{1}{6} = \dfrac{3}{6} = \dfrac{1}{2}$ of the pocket money is left.
4. Half of the pocket money is €$18$, so all of the pocket money is $18 : \dfrac{1}{2} = 18 \cdot 2 = 36$, that is €$36$.
5. We check: cinema €$36 : 3 = 12$, leaving €$24$; book €$24 : 4 = 6$, leaving €$24 - 6 = 18$. It is right.
6. Answer: at the start Ana had €$36$ of pocket money.

### Example 4: your turn

In a forest, beech grows on $\dfrac{3}{5}$ of the area and spruce on $\dfrac{1}{2}$ of the remainder. Spruce covers $40\,\text{ha}$. What is the area of the forest?

**Podatki:** beech: $\dfrac{3}{5}$ of the area; spruce: $\dfrac{1}{2}$ of the remainder; spruce covers $40\,\text{ha}$
**Iščemo:** the area of the whole forest

:::formula
Remainder: $1 - \dfrac{a}{b}$; part of the remainder: $\dfrac{1}{2} \cdot \text{remainder}$; whole from a part: $d : \dfrac{a}{b}$
:::

**Rešitev:**

1. After the beech, $1 - \dfrac{3}{5} = \dfrac{2}{5}$ of the area is left.
2. Spruce covers half of the remainder: $\dfrac{1}{2} \cdot \dfrac{2}{5} = \dfrac{1}{5}$ of the area of the forest.
3. Calculate the whole yourself, then check:

:::premisli
What is the area of the forest if $\dfrac{1}{5}$ of the area is $40\,\text{ha}$?
---
One part out of five is $40\,\text{ha}$, so the whole is $40 \cdot 5 = 200$, that is $200\,\text{ha}$. Check: beech $\dfrac{3}{5} \cdot 200 = 120\,\text{ha}$, leaving $80\,\text{ha}$, and half of that is $40\,\text{ha}$.
:::

## Pogoste napake

- **You calculate a part of the remainder from the whole.** In Ana's case it would be wrong to calculate $\dfrac{1}{4}$ of all the pocket money. The word “remainder” tells you that the new whole is what was left. First calculate the remainder (here $\dfrac{2}{3}$), then take its part: $\dfrac{1}{4} \cdot \dfrac{2}{3}$. That is also why $\dfrac{1}{3}$ of the pocket money and $\dfrac{1}{4}$ of the remainder are not together $\dfrac{7}{12}$ of the pocket money: first express both parts as parts of the same whole ($\dfrac{1}{3}$ and $\dfrac{1}{6}$), and only then add.
- **When looking for the whole, you multiply by the fraction.** If $\dfrac{2}{5}$ of a book is $96$ pages, the calculation $\dfrac{2}{5} \cdot 96$ is not correct, because you would get less than $96$, but the whole must be greater than its part. The correct calculation is $96 : \dfrac{2}{5} = 96 : 2 \cdot 5 = 240$.
- **You compare only the fractions.** $\dfrac{3}{4}$ is more than $\dfrac{2}{3}$, but $\dfrac{3}{4}$ of $20\,\text{l}$ is $15\,\text{l}$, while $\dfrac{2}{3}$ of $24\,\text{l}$ is $16\,\text{l}$. A larger fraction means a larger part only for the same whole. With different wholes, calculate both parts and compare the quantities.
- **You answer the wrong question.** The problem asks how much is left, but you calculate how much was used. At the end read the question once more and check that your result answers it.
- **You swap the numerator and the denominator.** When looking for the whole, you divide the known part by the numerator and multiply by the denominator. When looking for a part, you divide the whole by the denominator and multiply by the numerator. Use the bar: the denominator is always the number of all the parts of the bar.

## Povzetek

- The whole is the quantity that corresponds to the number $1$ (the full bar).
- Part of the whole: $\dfrac{a}{b}$ of $c$ is $c : b \cdot a = \dfrac{a}{b} \cdot c$.
- Whole from a part: if $\dfrac{a}{b}$ of the whole equals $d$, the whole is $d : a \cdot b = d : \dfrac{a}{b}$.
- The remainder after taking away $\dfrac{a}{b}$ is $1 - \dfrac{a}{b}$ of the whole.
- With a part of the remainder, the remainder is the new whole: $\dfrac{p}{q}$ of the remainder is $\dfrac{p}{q} \cdot \text{remainder}$.
- Always calculate the value of one part first, check the result and answer in a sentence.

## Drugače: Na sliki

Draw the whole as a long rectangle, a **bar**. Let us say the bar is $12$ squares long in your exercise book, because $12$ can be divided into $2$, $3$, $4$ and $6$ equal parts.

For Ana's pocket money, first divide the bar into $3$ equal parts of $4$ squares and colour the first part red (cinema). That leaves $8$ squares. Divide this remainder into $4$ equal parts of $2$ squares and colour one part blue (book). $6$ squares out of $12$ stay uncoloured, that is half of the bar.

Below the uncoloured part write €$18$. Since this is $6$ squares, one square is worth €$3$, and the full bar €$12 \cdot 3 = 36$. The picture shows you what the whole is and what the remainder is even before you start calculating.

## Drugače: Iz vsakdanjega življenja

Imagine a pizza cut into $8$ equal slices. If you eat $\dfrac{3}{8}$ of the pizza, you eat $3$ slices. If the pizza weighed $800$ g, one slice is $800 : 8 = 100$ g, and three slices are $300$ g. This is a **part of the whole**.

Now turn the story round. A friend tells you that he ate $\dfrac{3}{8}$ of a pizza and that this was $360$ g. How much did the whole pizza weigh? Three slices are $360$ g, one slice $120$ g, and eight slices $960$ g. This is the **whole from a part**.

It is similar with a recipe: if a cake recipe needs $\dfrac{3}{4}$ of a bag of sugar and a bag holds $1000$ g, you need $750$ g. A fraction makes sense only when you know which whole you are taking it from.

## Drugače: Korak za korakom s številkami

Take the problem: “$\dfrac{5}{6}$ of the journey is $45$ km. How long is the whole journey and how much is still left?”

1. The whole is the whole journey. We do not know it.
2. The denominator $6$: we divide the journey into $6$ equal parts.
3. The numerator $5$: $5$ parts together measure $45$ km.
4. One part: $45 : 5 = 9$ km.
5. The whole journey: $6 \cdot 9 = 54$ km.
6. The remainder: $1 - \dfrac{5}{6} = \dfrac{1}{6}$ of the journey, that is one part, so $9$ km.
7. Check: $45 + 9 = 54$ km. It is right.

When looking for a part, the order is similar, except that you know the whole: you divide the whole by the denominator to get one part, and multiply it by the numerator. For example, $\dfrac{2}{9}$ of $63$: $63 : 9 = 7$, $7 \cdot 2 = 14$.

## Drugače: Bolj natančno

In a word problem a fraction acts as an **operator**: it multiplies a quantity. The phrase “$\dfrac{a}{b}$ of $c$” means the product $\dfrac{a}{b} \cdot c$. Since multiplication is commutative, it does not matter whether you first divide by $b$ and then multiply by $a$ or the other way round. Divide first, because then the numbers are smaller.

Finding the whole is the inverse problem. If we call the unknown whole $c$, then $\dfrac{a}{b} \cdot c = d$. We undo multiplication by a fraction by dividing by the same fraction, and dividing by a fraction is multiplying by its reciprocal:

$$c = d : \frac{a}{b} = d \cdot \frac{b}{a}$$

If the fraction is less than $1$, the part is smaller than the whole. If the fraction is greater than $1$, for example $\dfrac{5}{4}$, the “part” is greater than the whole: $\dfrac{5}{4}$ of $40$ is $50$. You calculate a part of a part with a product of fractions: $\dfrac{1}{4}$ of $\dfrac{2}{3}$ of the whole is $\dfrac{1}{6}$ of the whole.

## Preveri se

? Which statement is correct?
- When you are looking for the whole, you multiply the known part by the fraction.
~ This gives you less than the known part, but the whole must be greater than its part (for a fraction less than $1$).
- The denominator tells us how many parts of the whole we take.
~ You swapped the roles: the denominator tells us how many equal parts we divide the whole into, and the numerator how many of them we take.
+ When you are looking for the whole, you divide the known part by the numerator and multiply the result by the denominator.
- $\dfrac{1}{4}$ of the remainder is the same as $\dfrac{1}{4}$ of the whole.
~ The remainder is smaller than the whole, so a quarter of it is smaller too.
> You divide the known part by the numerator to get one part, then multiply by the denominator, because the whole has that many parts.

? In a meadow $14$ brimstone butterflies were counted. This is $\dfrac{2}{7}$ of all the butterflies in the meadow. How many butterflies were in the meadow?
= 49
~ 4 | You calculated $\dfrac{2}{7}$ of $14$, but $14$ is the part, not the whole.
~ 28 | You multiplied $14 \cdot 2$. You must divide by the numerator and multiply by the denominator.
~ 7 | This is one part. The whole has $7$ such parts.
> One part is $14 : 2 = 7$ butterflies, the whole has $7$ parts: $7 \cdot 7 = 49$ butterflies.

? Problem: “$\dfrac{3}{5}$ of the way to a mountain hut is $12\,\text{km}$. How long is the way?” Tilen solved it like this: 1. one part: $12 : 5 = 2.4$; 2. the way: $2.4 \cdot 3 = 7.2$, so $7.2\,\text{km}$. Where is the mistake?
- Only in step 2: he should have multiplied by $5$.
~ Then he would have got $2.4 \cdot 5 = 12\,\text{km}$, and the whole would be equal to the part. The mistake is already in step 1.
- The solution is correct.
~ A way of $7.2\,\text{km}$ is shorter than $12\,\text{km}$, which is only part of the way. The whole cannot be smaller than its part.
+ He swapped the numerator and the denominator: he should have divided by $3$ and multiplied by $5$.
- He should have divided by $15$, because $3 \cdot 5 = 15$.
~ You do not multiply the denominator and the numerator together. Three parts are $12\,\text{km}$, so you get one part by dividing by $3$.
> One part is $12 : 3 = 4\,\text{km}$, the way has $5$ parts: $4 \cdot 5 = 20\,\text{km}$.

? The bars show how much rainwater was used from two barrels. From which barrel were more litres of water used?
:::risba skica
opis: Two bars of equal length. The upper bar is barrel A with 20 litres of rainwater, divided into 4 equal parts; 3 parts are coloured and labelled “used”. The lower bar is barrel B with 24 litres of rainwater, divided into 3 equal parts; 2 parts are coloured and labelled “used”.
območje: 0; 0 .. 12; 6
pravokotnik: 0; 3,5 .. 3; 4,5 | modra
pravokotnik: 3; 3,5 .. 6; 4,5 | modra
pravokotnik: 6; 3,5 .. 9; 4,5 | modra
pravokotnik: 9; 3,5 .. 12; 4,5
pravokotnik: 0; 1 .. 4; 2 | modra
pravokotnik: 4; 1 .. 8; 2 | modra
pravokotnik: 8; 1 .. 12; 2
napis: 4,5; 4 | used | sredina
napis: 4; 1,5 | used | sredina
napis: 6; 5,3 | barrel A: 20 l | sredina
napis: 6; 2,8 | barrel B: 24 l | sredina
:::
- From barrel A, because $\dfrac{3}{4}$ is more than $\dfrac{2}{3}$.
~ The fraction is indeed larger, but it refers to a smaller whole. You are comparing litres: $15\,\text{l}$ and $16\,\text{l}$.
- The same from both, because one part is left in both barrels.
~ One part is not the same in both barrels: in barrel A it is $5\,\text{l}$, in barrel B $8\,\text{l}$.
+ From barrel B.
> From barrel A $\dfrac{3}{4} \cdot 20 = 15\,\text{l}$ were used, and from barrel B $\dfrac{2}{3} \cdot 24 = 16\,\text{l}$. More was used from barrel B.

? A barrel holds $120\,\text{l}$ of rainwater. You use $\dfrac{2}{5}$ of the water to water the garden, then $\dfrac{1}{2}$ of the remainder to wash a bicycle. How many litres of water are left in the barrel?
= 36 l
~ 12 | You took half of all $120\,\text{l}$, not of the remainder $72\,\text{l}$.
~ 72 | This is left after watering. You forgot about washing the bicycle.
~ 48 | This is the water used for watering, but the question asks how much is left.
> For watering you use $120 : 5 \cdot 2 = 48\,\text{l}$, leaving $72\,\text{l}$. Half of the remainder is $36\,\text{l}$, so $36\,\text{l}$ are left in the barrel.

:::simboli
a | numerator | | | how many parts we take
b | denominator | | | how many equal parts we divide the whole into
c | the whole | c = d : \frac{a}{b} = d \cdot \frac{b}{a} |
d | the known part (the value of $\frac{a}{b}$ of the whole) | d = \frac{a}{b} \cdot c |
:::

<<RACUN
vrednost: 18/3*8 | 48
vrednost: 30/5*2 | 12
vrednost: 96/2*5 | 240
vrednost: 96/2*3 | 144
vrednost: (1-1/3)*(1-1/4) | 1/2
vrednost: 18/(1/2) | 36
vrednost: 1/2*(1-3/5) | 1/5
vrednost: 40/(1/5) | 200
vrednost: 14/2*7 | 49
vrednost: 12/3*5 | 20
vrednost: 3/4*20 | 15
vrednost: 2/3*24 | 16
vrednost: 120*(1-2/5)*(1-1/2) | 36
>>
