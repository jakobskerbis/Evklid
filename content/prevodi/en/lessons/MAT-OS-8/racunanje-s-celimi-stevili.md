---
izvirnik: 375d35d95546
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take your phone and write down what percentage of battery it has now. Watch a video for fifteen minutes, then write down the new level. Charge it for another quarter of an hour, and finally use navigation for a quarter of an hour. Each time calculate the **change**: the final level minus the initial one.

This is what Nina got:

| activity | start | end | change |
|---|---|---|---|
| video | $83\,\%$ | $77\,\%$ | $-6$ |
| charging | $77\,\%$ | $89\,\%$ | $+12$ |
| navigation | $89\,\%$ | $80\,\%$ | $-9$ |

The changes are integers: a drop is negative, a rise is positive. By how much did the battery change in all 45 minutes? To answer, you must be able to add $-6$, $12$ and $-9$. You will discover the rules for such a calculation yourself from a few examples, and then we will write them down.

## Razlaga

**Addition: what do you notice?** First put together the two drops, the video and the navigation. The battery dropped by $6$ and then by another $9$, by $15$ altogether. So $(-6) + (-9) = -15$.

Now the video and the charging. A drop of $6$ and a rise of $12$: the rise is larger, so in the end the battery gains $6$. So $(-6) + 12 = 6$. With charging and navigation there is a rise of $12$ and a drop of $9$, which leaves $12 + (-9) = 3$.

On the number line you can see this as jumps. Adding a positive number is a jump to the right, adding a negative number is a jump to the left:

:::risba premica
opis: A number line from −15 to 0. The arc is a jump of 9 to the left, from −6 to −15.
od: -15
do: 0
oznake: ne
oznaka: -15 | −15
oznaka: -6 | −6
oznaka: 0 | 0
skok: -6 -> -15 | a jump of 9 to the left
:::

The rule follows from these examples. With **equal signs** we add the absolute values and keep the sign. With **different signs** we subtract the smaller absolute value from the larger, and the result takes the sign of the number with the larger absolute value; if the absolute values are equal, the sum is $0$, for example $(-5) + 5 = 0$. All 45 minutes together: $(-6) + 12 + (-9) = -3$. Indeed, we went from $83\,\%$ to $80\,\%$.

In the simulation below (Calculating with integers) set up a calculation in which you add a negative number, for example $3 + (-5)$. Watch in which direction the point jumps and where it lands relative to $0$.

**Subtraction: a pattern in a column.** We calculated the change as “end minus start”. For the video this is $77 - 83 = -6$. But what happens when we subtract a negative number? Look at the column in which the number being subtracted decreases by $1$ each time:

$5 - 2 = 3$, $5 - 1 = 4$, $5 - 0 = 5$, $5 - (-1) = 6$, $5 - (-2) = 7$.

:::premisli
What comes in the next row, $5 - (-3)$? Predict from the pattern, then think which addition it is equal to.
---
$8$. The result increases by $1$ each time. $5 + 3$ gives the same result, so subtracting $-3$ means adding $3$.
:::

We notice the same with $5 - 3 = 2$ and $5 + (-3) = 2$. Subtraction is always the addition of the **opposite number**:

$$a - b = a + (-b)$$

So $(-4) - 3 = (-4) + (-3) = -7$ and $(-6) - (-10) = (-6) + 10 = 4$.

**Multiplication: another pattern.** While you play a game, the battery drops by $3$ percentage points every $10$ minutes. In $40$ minutes, which is four ten-minute parts, it drops by $4 \cdot (-3) = -12$. A positive number times a negative number gives a negative number.

And what about negative times negative? A column helps us again, this time with the first factor decreasing by $1$:

| calculation | result |
|---|---|
| $3 \cdot (-2)$ | $-6$ |
| $2 \cdot (-2)$ | $-4$ |
| $1 \cdot (-2)$ | $-2$ |
| $0 \cdot (-2)$ | $0$ |
| $(-1) \cdot (-2)$ | ? |

The result increases by $2$ in each row.

:::premisli
What is $(-1) \cdot (-2)$ and what is $(-2) \cdot (-2)$ if you continue the pattern? What does this mean for a battery that drops by $3$ every $10$ minutes, if you ask how much it had $20$ minutes ago?
---
$(-1)\cdot(-2) = 2$ and $(-2)\cdot(-2) = 4$. For the battery: $20$ minutes ago means $-2$ ten-minute parts, so $(-2)\cdot(-3) = 6$. At that time it had $6$ percentage points more than now.
:::

The rule for the **sign of a product**: equal signs give a positive product, different signs a negative one. We multiply the absolute values as usual. Whatever we multiply by $0$, we get $0$.

**Division.** We check division with multiplication. Since $4 \cdot (-3) = -12$, we have $(-12) : 4 = -3$. Since $(-3) \cdot 4 = -12$, we have $(-12) : (-3) = 4$. So the same rule holds for the sign of a quotient as for a product. We do not divide by $0$: there is no number that multiplied by $0$ would give, for example, $5$.

**Order.** In a longer calculation we first work out the brackets, then multiplication and division, and finally addition and subtraction, all from left to right. We write a negative number next to an operation sign in brackets: $5 + (-3)$, not $5 + -3$.

## Rešeni primeri

### Example 1 (easier): addition and subtraction

A phone was left in a car overnight and cooled down to $-7\,^\circ\mathrm{C}$. In a pocket it warms up by $12\,^\circ\mathrm{C}$. Calculate its new temperature, and then also the calculations $3 - 10$ and $(-6) - (-10)$.

**Podatki:** initial temperature $-7\,^\circ\mathrm{C}$, warming by $12\,^\circ\mathrm{C}$; the calculations $3 - 10$ and $(-6) - (-10)$
**Iščemo:** the new temperature of the phone and the values of both calculations

:::formula
Addition with different signs: the larger absolute value minus the smaller, the sign of the number with the larger absolute value.
Subtraction: $a - b = a + (-b)$
:::

**Rešitev:**

1. $(-7) + 12$: the signs are different, $12 - 7 = 5$. The larger absolute value belongs to $12$, so the result is positive: $(-7) + 12 = 5$.
2. $3 - 10 = 3 + (-10)$, because we replace subtraction with adding the opposite number. Different signs: $10 - 3 = 7$, the sign of $-10$, so $3 - 10 = -7$.
3. $(-6) - (-10) = (-6) + 10 = 4$, because the opposite number of $-10$ is $10$.
4. Answer: the phone is at $5\,^\circ\mathrm{C}$; the calculations give $-7$ and $4$.

### Example 2: multiplication and division

Work out four calculations: $(-7)\cdot 6$, $(-5)\cdot(-9)$, $(-48) : 6$ and $(-72) : (-8)$.

**Podatki:** the calculations $(-7)\cdot 6$, $(-5)\cdot(-9)$, $(-48) : 6$, $(-72) : (-8)$
**Iščemo:** the two products and the two quotients

:::formula
Equal signs give $+$, different signs give $-$ (in multiplication and in division).
:::

**Rešitev:**

1. $(-7)\cdot 6$: the signs are different, so the product is negative; $7 \cdot 6 = 42$, so $-42$.
2. $(-5)\cdot(-9)$: the signs are equal, so the product is positive; $5 \cdot 9 = 45$.
3. $(-48) : 6$: different signs, the quotient is negative; $48 : 6 = 8$, so $-8$.
4. $(-72) : (-8)$: equal signs, the quotient is positive; $72 : 8 = 9$.
5. Checking the division with multiplication: $(-8)\cdot 6 = -48$ and $9 \cdot (-8) = -72$.
6. Answer: the results are $-42$, $45$, $-8$ and $9$.

### Example 3 (harder): the battery during a game and charging

A phone has $41\,\%$ battery. While you play a game, it drops by $3$ percentage points every $10$ minutes, and while charging it rises by $8$ every $10$ minutes. Miha plays for $50$ minutes, then charges the phone for $30$ minutes. How much battery does it have at the end?

**Podatki:** start $41\,\%$; game: a change of $-3$ per $10\,\mathrm{min}$, duration $50\,\mathrm{min}$; charging: a change of $+8$ per $10\,\mathrm{min}$, duration $30\,\mathrm{min}$
**Iščemo:** the final battery level

:::formula
total change $=$ number of parts $\cdot$ change in one part
final level $=$ initial level $+$ all the changes
:::

**Rešitev:**

1. The game lasts $5$ ten-minute parts, so the change is $5 \cdot (-3) = -15$ (different signs, negative).
2. The charging lasts $3$ parts: $3 \cdot 8 = 24$.
3. We add the changes to the start: $41 + (-15) + 24 = 50$.
4. We check that it makes sense: the game took away less than the charging added, so the end must be above $41\,\%$.
5. Answer: at the end the phone has $50\,\%$ battery.

### Example 4: your turn

Calculate $(-3)\cdot(-4) - 2\cdot(5 - 9) + (-20) : 4$.

**Podatki:** the expression $(-3)\cdot(-4) - 2\cdot(5 - 9) + (-20) : 4$
**Iščemo:** the value of the expression

:::formula
Order: brackets, then multiplication and division, then addition and subtraction.
Subtraction: $a - b = a + (-b)$
:::

**Rešitev:**

1. The brackets: $5 - 9 = -4$.
2. Multiplication and division: $(-3)\cdot(-4) = 12$, $2 \cdot (-4) = -8$, $(-20) : 4 = -5$.
3. The expression is now $12 - (-8) + (-5)$. Replace the subtraction with adding the opposite number and calculate it yourself.

:::premisli
Predict whether $12 - (-8) + (-5)$ will be more or less than $12$, then calculate.
---
More, because subtracting $-8$ adds $8$, while $-5$ takes away only $5$. $12 + 8 + (-5) = 20 + (-5) = 15$. The value of the expression is $15$.
:::

## Pogoste napake

- **“Minus and minus make plus” in addition too.** Many people write $(-3) + (-4) = 7$, because they have remembered only the short phrase. When adding two negative numbers we go to the left twice, so $(-3) + (-4) = -7$. The rule about two minuses holds only for multiplication and division.
- **Subtracting a negative number as if it were positive.** $5 - (-3) = 2$ is wrong, because the number being subtracted was treated as $3$. Subtracting a negative number is adding its opposite: $5 - (-3) = 5 + 3 = 8$.
- **The sign of the positive number.** For $(-9) + 5$ some people write $4$ or simply take the sign of $5$. What decides is the larger absolute value, which is $9$, so $(-9) + 5 = -4$.
- **Calculating from left to right without the order of operations.** $2 + 3 \cdot (-4)$ is not $5 \cdot (-4) = -20$. Multiplication takes priority: $2 + (-12) = -10$.
- **The wrong sign of a quotient.** $(-12) : (-3) = -4$ is wrong, because the minus was copied from the dividend. Checking with multiplication shows: $(-4)\cdot(-3) = 12$, not $-12$. The correct answer is $4$.

## Povzetek

- Subtraction is the addition of the opposite number: $a - b = a + (-b)$.
- Addition: equal signs, we add the absolute values and the sign stays. Different signs, we subtract the absolute values and take the sign of the number with the larger absolute value. The sum of opposite numbers is $0$.
- Multiplication and division: equal signs give $+$, different signs give $-$.
- We do not divide by $0$.
- Order: brackets, multiplication and division, addition and subtraction.

## Drugače: Korak za korakom s številkami

You can solve every calculation with integers in four steps:

1. Replace subtraction with adding the opposite number.
2. See whether the signs are equal.
3. Calculate with the absolute values.
4. Determine the sign using the rule.

Table of signs for multiplication and division:

| first number | second number | result |
|---|---|---|
| $+$ | $+$ | $+$ |
| $-$ | $-$ | $+$ |
| $+$ | $-$ | $-$ |
| $-$ | $+$ | $-$ |

Using it on the expression $(-15) - (-6)\cdot 3 + (-12) : (-4)$:

1. Multiplication: $(-6)\cdot 3 = -18$ (different signs).
2. Division: $(-12) : (-4) = 3$ (equal signs).
3. The expression: $(-15) - (-18) + 3$.
4. Subtraction into addition: $(-15) + 18 + 3$.
5. $(-15) + 18 = 3$, then $3 + 3 = 6$.

The result is $6$.

## Drugače: Kot zgodba

Ana drives to a shopping centre and parks in the basement, on floor $-2$. She steps into the lift and goes $7$ floors up: $(-2) + 7 = 5$. On the fifth floor there is a phone shop.

When she has bought a charger, she remembers that she left her bag in the car. She goes $9$ floors down: $5 - 9 = -4$. Oops, that is too low! The car is on $-2$. By how much did she miss? The difference is $(-2) - (-4) = (-2) + 4 = 2$, so she must go $2$ floors up.

On the way down the lift changes its height by $-1$ floor every second. After $3$ seconds the change is $3 \cdot (-1) = -3$. Where was the lift $3$ seconds *before* this moment? Time backwards is $-3$, so the change is $(-3)\cdot(-1) = 3$: it was $3$ floors higher. In this way the story shows why negative times negative gives positive: we are playing the film backwards, while the lift was going down.

## Preveri se

? Which notation correctly shows the sign of the result in multiplication?
- $(-)\cdot(-) = -$ and $(+)\cdot(-) = -$
~ This is what you think if you believe that a single minus “infects” the whole calculation. Equal signs give plus.
+ $(-)\cdot(-) = +$ and $(+)\cdot(-) = -$
- $(-)\cdot(-) = +$ and $(+)\cdot(-) = +$
~ Different signs give minus: $3 \cdot (-2) = -6$, which for the battery is a drop.
> Equal signs give a positive product, different signs a negative one. This holds for division too.

? Estimate without calculating exactly: approximately what is $(-49)\cdot 21$?
- approximately $1000$
~ The absolute value is right, but the sign is not: the signs are different, so the product is negative.
+ approximately $-1000$
- approximately $-70$
~ This is approximately $(-49) + (-21)$; in multiplication the absolute values are multiplied.
> $-49 \approx -50$ and $21 \approx 20$, $(-50)\cdot 20 = -1000$. The exact value is $-1029$.

? Why is $5 - (-3) = 8$?
- Because minus times minus is plus.
~ There is no multiplication here. The rule about two minuses holds for multiplication and division; in subtraction we replace subtracting with adding the opposite number.
- Because we subtract $3$ from $5$ and get $8$.
~ $5 - 3 = 2$, not $8$. The number being subtracted is $-3$, not $3$.
+ Because subtracting a number means adding its opposite number, $5 + 3 = 8$.
> The pattern $5 - 1 = 4$, $5 - 0 = 5$, $5 - (-1) = 6$, … shows that the result grows as we subtract smaller and smaller numbers. In general: $a - b = a + (-b)$.

? By which number must you multiply $-4$ to get $28$?
- $7$
~ $(-4)\cdot 7 = -28$, different signs give a negative product.
+ $-7$
- $32$
~ This is $28 - (-4)$; we were looking for a factor, not a difference.
> We are looking for $28 : (-4) = -7$. Check: $(-4)\cdot(-7) = 28$, equal signs give a positive product.

? In $4$ hours of a film the battery of a tablet drops by $36$ percentage points altogether, by the same amount every hour. What is the change per hour?
- $+9$
~ The battery is dropping, so the change is negative.
- $-32$
~ This is $(-36) + 4$; we split the total drop into $4$ equal parts, so we divide.
+ $-9$
- $-144$
~ This is $(-36)\cdot 4$, which would be the drop in $16$ hours, not in one.
> The total change is $-36$, and we split it over $4$ hours: $(-36) : 4 = -9$ percentage points per hour.

:::simboli
a | integer (the number we subtract from) | |  | 
b | integer (the number being subtracted) | |  | $-b$ is the opposite number of $b$
:::
