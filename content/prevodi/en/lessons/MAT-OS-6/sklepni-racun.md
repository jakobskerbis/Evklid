---
izvirnik: 6a41aa534f54
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

More than eight hundred years ago Italian merchants bought and sold goods all over the Mediterranean. They measured cloth in ells and pepper in pounds, and they paid with all kinds of coins. All the time they had to answer the same type of question: if this much of something costs so much, how much does a different quantity cost?

Leonardo of Pisa, whom we know today as Fibonacci, helped his father with trading in North Africa as a young man. In 1202 he wrote the book *Liber Abaci* (Book of Calculation). In it he explained to merchants how to work out a fourth number from three known ones. This was later called the **rule of three**, and here we call it the **unitary method**.

Today you use it in a shop when you compare prices, with a recipe for more people and when you split a bill with friends.

## Razlaga

**A tempting shortcut.** Three identical exercise books cost €$4.50$. Mojca would like to buy five and quickly reasons: “Two exercise books more, so two euros more. I pay €$6.50$.” It sounds sensible, because the price does increase. But she made up the rule “each extra exercise book adds one euro” herself. Nowhere does it say that an exercise book costs one euro.

:::premisli
Use Mojca's rule for six exercise books. First: three exercise books and three more. Then: you buy a pack of three exercise books twice. What do you notice?
---
By Mojca's rule, six exercise books would cost $4.50 + 3 = 7.50$ euros. But two packs of three cost $2 \cdot 4.50 = 9$ euros. The same purchase cannot have two prices, so the rule is wrong. The correct price is €$9$.
:::

**The correction: going through one unit.** Instead of guessing, we ask how much **one** exercise book costs. We pay €$4.50$ for three, so one costs $4.50 : 3 = 1.5$ euros. Five exercise books cost five times as much: $5 \cdot 1.5 = 7.5$ euros. So Mojca would pay too little.

**Table.** We organise the data in a table. We write one quantity in the left column and the other in the right one. The first row is the known information, then comes the row for one unit, and the last row is what we are looking for.

| number of exercise books | price (€) | how we get the row |
|---|---|---|
| 3 | 4.50 | known |
| 1 | 1.50 | we divide both sides by 3 |
| 5 | 7.50 | we multiply both sides by 5 |

Whatever you do on the left side, you also do on the right. When we divide the number of exercise books by $3$, we also divide the price by $3$.

**A shortcut that works.** For six exercise books you do not need the row for one. Six is twice three, so the price is twice €$4.50$, that is €$9$. But going through one unit always works, even when the numbers are not so nice.

In the simulation below (Unitary method), the price of 1 kg of apples is chosen. Use the “kg” slider to double the number of kilograms, for example from $2$ to $4$. Watch the table below the graph: the price doubles, but the price of 1 kg stays the same.

**The second trap: more does not always mean more.** Four friends buy a present for €$36$. Each one pays €$9$. What if two more join them? It is tempting to calculate as with the exercise books: more people, more money. But the present still costs €$36$. Now six people share it, so each one pays $36 : 6 = 6$ euros. More people means a smaller share for each.

In problems like this, “going through one unit” is different: we work out how much **one single** person would pay. That is the whole price of the present, $4 \cdot 9 = 36$ euros.

:::premisli
A present for €$36$ is bought by $12$ friends. Will each one pay more or less than €$6$? Predict, then work it out.
---
Less, because there are more than six people and the present costs the same. Each one pays $36 : 12 = 3$ euros.
:::

**A question before every calculation.** When one quantity increases, does the other increase or decrease? The answer chooses the path: with the exercise books we first divide and then multiply, when sharing the present we first multiply (the whole price) and then divide. At the end, check whether the result makes sense.

## Rešeni primeri

### Example 1 (easier): chocolate bars

Four identical chocolate bars cost €$6$. How much do ten of these chocolate bars cost?

**Podatki:** $4$ chocolate bars cost €$6$, we buy $10$ chocolate bars
**Iščemo:** the price of $10$ chocolate bars

:::formula
price of 1 item = total price : number of items

price of several items = number of items · price of 1 item
:::

**Rešitev:**

| number of chocolate bars | price (€) |
|---|---|
| 4 | 6 |
| 1 | ? |
| 10 | ? |

1. More chocolate bars cost more, so we first find the price of one bar.
2. One chocolate bar: $6 : 4 = 1.5$ euros, because we divide the price into four equal parts.
3. Ten chocolate bars: $10 \cdot 1.5 = 15$ euros, because we buy one bar ten times.
4. Check: ten is more than four, so the price must be greater than €$6$. It is.

Ten chocolate bars cost €$15$.

### Example 2: apples by weight

You pay €$4.20$ for $3$ kg of apples. How much do you pay for $2.5$ kg of the same apples?

**Podatki:** $3$ kg cost €$4.20$, we buy $2.5$ kg
**Iščemo:** the price of $2.5$ kg

:::formula
price of 1 kg = total price : number of kilograms

price = number of kilograms · price of 1 kg
:::

**Rešitev:**

| mass (kg) | price (€) |
|---|---|
| 3 | 4,20 |
| 1 | ? |
| 2,5 | ? |

1. The price of 1 kg: $4.2 : 3 = 1.4$ euros. We divide, because three kilograms cost three times as much as one.
2. The price of $2.5$ kg: $2.5 \cdot 1.4 = 3.5$ euros. We multiply by a decimal number in the same way as by a natural number.
3. Check: $2.5$ kg is less than $3$ kg, so the price must be less than €$4.20$. It is.

You pay €$3.50$ for $2.5$ kg of apples.

### Example 3 (harder): a coach for a trip

Pupils share the cost of hiring a coach for a class trip equally. When $24$ pupils had signed up, each one paid €$15$. On the day of the trip four fell ill and got their money back. How much must each of the remaining pupils pay now, if the price of the coach has not changed?

**Podatki:** $24$ pupils at €$15$ each, $4$ pupils fell ill, the price of the coach is the same
**Iščemo:** how much each of the remaining pupils pays

:::formula
price of the coach = number of pupils · share of one

share of one = price of the coach : number of pupils
:::

**Rešitev:**

| number of pupils | each pays (€) |
|---|---|
| 24 | 15 |
| 1 (pays for everything) | ? |
| 20 | ? |

1. The number of remaining pupils is $24 - 4 = 20$.
2. Fewer pupils, a larger share, so we do not divide the €$15$. First we work out the whole price of the coach: $24 \cdot 15 = 360$ euros.
3. We share the price between $20$ pupils: $360 : 20 = 18$ euros.
4. Check: $20 \cdot 18 = 360$ euros, which is the price of the coach. The share is greater than €$15$, as we expected.

Each of the twenty pupils pays €$18$.

### Example 4: your turn

You pay €$2.70$ for $1.5$ kg of bananas. How many kilograms of bananas do you get for €$4.50$?

**Podatki:** $1.5$ kg cost €$2.70$, you have €$4.50$
**Iščemo:** the mass of bananas for €$4.50$

:::formula
price of 1 kg = total price : number of kilograms

mass = money : price of 1 kg
:::

**Rešitev:**

| mass (kg) | price (€) |
|---|---|
| 1,5 | 2,70 |
| 1 | ? |
| ? | 4,50 |

1. The price of 1 kg: $2.7 : 1.5 = 1.8$ euros.
2. Now find out how many times €$1.80$ goes into €$4.50$, and check whether the answer is greater than $1.5$ kg.

:::premisli
How many kilograms of bananas do you get?
---
$4.5 : 1.8 = 2.5$, so $2.5$ kg. You have more money than €$2.70$, so you get more than $1.5$ kg.
:::

## Pogoste napake

- **Adding the difference.** “Three exercise books cost €$4.50$, five exercise books two euros more.” This assumes that each item costs exactly one euro. The price increases by the same *factor* as the number of items, not by the same *amount*. Correction: first work out the price of one item.
- **“More is always more.”** When sharing a bill, a pupil calculates that six friends pay more each than four. They overlook that the price of the present is fixed. Correction: before calculating, ask yourself whether the second quantity increases or decreases when the first one gets bigger.
- **Dividing the wrong way round.** $3$ kg cost €$2.40$, but a pupil works out $3 : 2.40 = 1.25$. This is not the price of one kilogram but how many kilograms you get for one euro. Correction: the price of 1 kg is *price : kilograms*, and in the table you divide both sides by the same number.
- **Mixed units.** One row is in kilograms, the other in grams ($500$ g instead of $0.5$ kg). Correction: before calculating, write everything in the same unit.

## Povzetek

- The unitary method solves problems in which two quantities are linked, for example the number of items and the price.
- We write the data in a table: the known row, the row for one unit, the row we are looking for.
- Whatever we do to one side of a row, we also do to the other.
- If the price increases with more items: first divide (the price of one item), then multiply.
- If more people share a fixed amount: first multiply (the whole amount), then divide.
- Adding the difference is a false shortcut. Always check whether it makes sense for the result to be greater or smaller.

## Drugače: Kot zgodba

Venice, market day. The merchant Marco sells seven ells of blue cloth for $21$ gold coins. In the afternoon a customer comes and wants ten ells.

Marco's apprentice calls out at once: “Three ells more, so three gold coins more, $24$ gold coins!” Marco shakes his head. “If you calculate like that, you will be giving the cloth away. Tell me first how much a single ell costs.”

The apprentice divides $21$ gold coins into seven equal piles: there are three gold coins in each. “One ell, three gold coins.” Then he sets out ten piles of three: $10 \cdot 3 = 30$ gold coins.

The customer pays $30$ gold coins. The apprentice writes in his notebook: first one unit, then as many units as I want. This is exactly the rule of three from Fibonacci's book: you know three numbers ($7$, $21$ and $10$), and you work out the fourth ($30$).

## Drugače: Korak za korakom s številkami

Problem: five identical pencils cost €$4$. How much do eight pencils cost?

1. Write down the data: $5$ pencils, €$4$, we are looking for the price of $8$ pencils.
2. Decide: more pencils, a higher price. First divide, then multiply.
3. Table:

| pencils | price (€) |
|---|---|
| 5 | 4 |
| 1 | ? |
| 8 | ? |

4. One pencil: $4 : 5 = 0.8$ euros.
5. Eight pencils: $8 \cdot 0.8 = 6.4$ euros.
6. Check by estimating: eight is a little less than twice five, so the price is a little less than $2 \cdot 4 = 8$ euros. €$6.40$ fits.
7. Answer: eight pencils cost €$6.40$.

## Preveri se

? In three of the examples the second quantity doubles when you double the first. Which example does not belong?
- the number of kilograms of apples and the price of the apples
~ Two kilograms cost twice as much as one kilogram, so this pair belongs.
- the number of tickets bought and the total price
~ Two tickets cost twice as much as one, so this pair belongs.
+ the number of friends sharing a bill and the amount each one pays
- the number of litres of fuel and the price of the fuel
~ At a fixed price per litre, twice as many litres cost twice as much, so this pair belongs.
> The bill is fixed. If twice as many friends share it, each one pays half, not twice as much.

? Five identical exercise books cost €$7$. How much do eight of these exercise books cost?
- $10$ €
~ That is $7 + 3$: the difference in the number of exercise books has been added. The price does not increase by three euros, but by the same factor as the number of exercise books you buy.
- $4.38$ €
~ This calculation assumes that more exercise books cost less. But more exercise books cost more.
+ $11.20$ €
- $56$ €
~ That is $7 \cdot 8$. You forgot that €$7$ is not the price of one exercise book but of five.
> One exercise book costs $7 : 5 = 1.40$ euros, and eight cost $8 \cdot 1.40 = 11.20$ euros.

? The number of cinema tickets bought triples, and the price of one ticket stays the same. What happens to the total price?
- It increases by €$3$.
~ To triple means to multiply by $3$, not to add $3$.
+ It triples.
- It stays the same.
~ It is the price of one ticket that stays the same, while the total price depends on the number of tickets.
- It decreases to a third.
~ That would be the case if three times as many people shared a fixed amount. But here you pay three times as much for three times as many tickets.
> Every ticket costs the same, so three times as many tickets cost three times as much.

? Luka solves the problem “$3$ kg of flour cost €$2.40$. How much do $5$ kg cost?” like this. Step 1: he writes $3$ kg and €$2.40$ in the table. Step 2: the price of 1 kg is $3 : 2.40 = 1.25$ euros. Step 3: $5$ kg cost $5 \cdot 1.25 = 6.25$ euros. Which step is wrong?
- step 1
~ The table is correct: the known information is in the first row.
+ step 2
- step 3
~ The multiplication is worked out correctly, but it uses the wrong result from the previous step.
- None, the solution is correct.
~ If $3$ kg cost €$2.40$, then $6$ kg cost €$4.80$. Fewer kilograms cannot cost more, so €$6.25$ for $5$ kg is too much.
> Luka divided the wrong way round. The price of 1 kg is $2.40 : 3 = 0.80$ euros, so $5$ kg cost $5 \cdot 0.80 = 4$ euros.

? A class pays €$120$ to hire a hall; the pupils share the cost equally. At first $20$ pupils had signed up, then another $4$ sign up. How much does each one pay now?
- $6$ €
~ That is the share when there were $20$ pupils. The new pupils have not been taken into account.
- $7.20$ €
~ This calculation assumes that more pupils pay more each. The hall costs the same, so the share decreases.
+ $5$ €
- $10$ €
~ That is $6 + 4$: the number of new pupils has been added. You cannot add pupils and euros.
> There are $24$ pupils altogether, so each one pays $120 : 24 = 5$ euros.

:::simboli
\text{price of 1 piece} | price of one item (unit) | \text{price of 1 item} = \text{total price} : \text{number of items} | | first we work out the price of one unit
\text{total price} | the price of all the items together | | | in euros
\text{number of items} | how many items we buy | | | for apples, the number of kilograms
:::
