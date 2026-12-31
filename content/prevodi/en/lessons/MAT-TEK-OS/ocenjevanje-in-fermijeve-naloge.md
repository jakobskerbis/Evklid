---
izvirnik: b83a4967e20e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Tina is standing in the queue at the till. She has seven items in her basket, exactly €$20$ in her purse, and no card. There are two more customers in front of her and no calculator at hand. Should she put something back on the shelf?

The exact sum is no help to her, because she cannot work it out quickly enough. She needs an **estimate**: a quick calculation with round numbers that reliably says “enough” or “not enough”.

You need estimating in competitions too. In problems such as “Which answer is the closest?” an exact calculation takes too long, while an estimate gets to the answer in half a minute. And nobody carries in their head how much money all the people of Slovenia spend on bread in a year. Such questions are called **Fermi problems**, after the physicist Enrico Fermi, who knew how to put such estimates together from a few simple assumptions.

## Razlaga

### Tina's calculation

The prices in Tina's basket:

| Item | Price | Rounded up to half a euro |
|---|---|---|
| milk (2 cartons) | €$1.19$ each | €$1.50$ each |
| bread | €$2.35$ | €$2.50$ |
| cheese | €$4.79$ | €$5.00$ |
| apples | €$2.89$ | €$3.00$ |
| coffee | €$3.49$ | €$3.50$ |
| pasta | €$1.45$ | €$1.50$ |

Tina first tries a rough estimate and rounds every price up to a whole euro: $2 + 2 + 3 + 5 + 3 + 4 + 2 = 21$. She gets €$21$, which is more than €$20$. But she does not know the answer yet: she increased every price, so the true sum may be smaller.

So she rounds more finely, up to half a euro: $1.5 + 1.5 + 2.5 + 5 + 3 + 3.5 + 1.5 = 18.5$. Every price is less than or equal to its rounded amount. The true sum is therefore at most €$18.5$, and there is **certainly enough** money. The exact sum is €$17.35$.

From Tina's calculation we can draw three rules.

**1. Round in the direction that protects you.** If you round everything up in a sum, you get an **upper bound**: the true value is not greater than it. If you round everything down, you get a **lower bound**. For the question “is it enough” you need the upper bound. If it is below the amount in your purse, you are safe.

**2. Choose the precision to suit the question.** The rough estimate of €$21$ was too close to the limit of €$20$, so it did not decide. When an estimate is close to the limit, round more finely.

**3. Calculate with one or two significant figures.** **Significant figures** are the digits from the first non-zero digit onwards. The number $0.49$ has two significant figures, $397$ has three. When you round them to one significant figure, to $0.5$ and $400$, you can calculate in your head.

:::premisli
A bag of walnuts with a mass of $0.24$ kg costs €$3.89$. Does a kilogram of walnuts cost more or less than €$3.89$, and roughly how many times? Predict first, and only then estimate the price.
---
More, because $0.24$ kg is less than a kilogram: about 4 times as much, because it is almost a quarter of a kilogram. The estimate, in euros per kilogram: $4 : 0.25 = 16$. Dividing by a number between $0$ and $1$ makes the result larger.
:::

### Order of magnitude

In competition problems with a choice of answers, the answers often differ by a factor of $10$, for example $20$, $200$, $2000$. Then it is enough to find the **order of magnitude**: whether the result is in the tens, the hundreds or the thousands.

You see the order of magnitude best in **scientific notation** $a \cdot 10^n$, where $1 \le a < 10$ and $n$ is an integer. For example, $230\,000\,000 = 2.3 \cdot 10^8$ and $3500 = 3.5 \cdot 10^3$. The power $10^n$ gives the order of magnitude, and the number $a$ the more exact value.

In multiplication the exponents are added: $10^3 \cdot 10^5 = 10^8$. In the simulation below, “Order of magnitude and scientific notation”, enter a few large numbers and watch how multiplying by $10$ moves the decimal point one place, while the exponent grows by $1$.

### A Fermi problem in four steps

We extend the same way of thinking to questions without data:

1. **Break down** the question into quantities that you can estimate: how many people, how often, how much one thing costs.
2. **Estimate** each quantity with a round number and write down the assumption.
3. **Multiply or divide**. Deal with the powers of $10$ separately and the numbers in front of them separately.
4. **Check the unit and the sense.** Express the result in a sensible unit and round it to one significant figure.

The result is rarely exact, but it almost always has the right order of magnitude, even though each single estimate is a little off. Find out why for yourself.

:::premisli
In a Fermi chain one estimate is twice what it should be and another is half what it should be. What happens to the result? And what if both are twice what they should be?
---
In the first case the errors cancel out, because $2 \cdot \dfrac{1}{2} = 1$. In the second the result is $4$ times too large, which is still close to the right order of magnitude. But a single estimate that is off by a factor of $10$ moves the result by a whole order of magnitude. So watch out above all for big misses.
:::

### Sensible units

The same piece of data can be clear or meaningless, depending on the unit. Writing $230\,000\,000$ g is correct, but nobody can picture it. Writing $230$ t tells you at once: this is the load of about twelve lorries carrying $20$ t each. Choose a unit in which the number is between about $1$ and $1000$.

| Quantity | Awkward | Sensible |
|---|---|---|
| mass of coins | $230\,000\,000$ g | $230$ t |
| journey from Ljubljana to the sea | $110\,000\,000$ mm | $110$ km |
| price of a kilogram of cheese | $2014$ cents | €$20.14$ |

The conversions you will need: $1\,\text{t} = 1000\,\text{kg}$, $1\,\text{kg} = 1000\,\text{g}$, $1\,\text{km} = 1000\,\text{m}$ and €$1$ $= 100$ cents. In the simulation below, “Converting units”, check how many times larger the number becomes when you go to a smaller unit.

## Rešeni primeri

### Example 1 (easier): the price of a kilogram

In a shop a piece of cheese with a mass of $0.49$ kg costs €$9.87$. Roughly how much does a kilogram of this cheese cost?

**Podatki:** mass $0.49\,\text{kg}$, price €$9.87$
**Iščemo:** the approximate price of one kilogram

:::formula
price of a kilogram $= \dfrac{\text{price}}{\text{mass}}$; round each number to one significant figure
:::

**Rešitev:**

1. We round: $9.87$ to $10$ and $0.49$ to $0.5$. Both changes are small.
2. $10 : 0.5 = 20$, since half a kilogram is one half, and a whole kilogram costs twice as much.
3. The unit: euros per kilogram.
4. Answer: a kilogram of cheese costs about €$20$ (exactly: €$20.14$).

### Example 2: which answer is the closest

Which of the numbers $1$, $10$, $100$, $1000$ is the closest to the value of the expression $\dfrac{19.8 \cdot 0.51}{0.099}$?

**Podatki:** the expression $\dfrac{19.8 \cdot 0.51}{0.099}$; the answers offered $1$, $10$, $100$, $1000$
**Iščemo:** the closest of the answers offered

:::formula
round each number to one significant figure; dividing by $0.1$ means multiplying by $10$
:::

**Rešitev:**

1. We round: $19.8$ to $20$; $0.51$ to $0.5$ and $0.099$ to $0.1$.
2. The numerator: $20 \cdot 0.5 = 10$.
3. Dividing by $0.1$ is multiplying by $10$: $10 \cdot 10 = 100$.
4. We changed each number by only a few per cent, while the answers offered differ by a factor of $10$. So the choice is safe.
5. Answer: the closest is $100$. The exact value is $102$.

### Example 3 (harder): a million euros in cents

A bank would like to move a million euros in 1-cent coins. One coin weighs $2.3$ g, and a lorry may carry at most $20$ t. How much do all the coins weigh and how many lorries do we need?

**Podatki:** amount €$1\,000\,000$; €$1$ $= 100$ cents; mass of a coin $2.3\,\text{g}$; maximum load of a lorry $20\,\text{t}$
**Iščemo:** the mass of all the coins and the number of lorries

:::formula
number of coins = amount in cents

mass = number of coins $\cdot$ mass of a coin

$1\,\text{t} = 10^6\,\text{g}$
:::

**Rešitev:**

1. The number of coins: $10^6 \cdot 100 = 10^8$, because every euro has 100 cents.
2. The mass in grams: $10^8 \cdot 2.3\,\text{g} = 2.3 \cdot 10^8\,\text{g}$.
3. Conversion: $1\,\text{t} = 1000\,\text{kg} = 10^6\,\text{g}$. So $2.3 \cdot 10^8\,\text{g} = 2.3 \cdot 10^2\,\text{t} = 230\,\text{t}$.
4. Lorries: $230 : 20 = 11.5$. There is no such thing as half a lorry, and the rest of the load has to go somewhere too, so we round **up**.
5. Answer: the coins weigh about $230$ t, and we need $12$ lorries.

### Example 4: your turn – bread for all of Slovenia

How many euros a year do all Slovenian households spend on bread? Use these assumptions: about $2 \cdot 10^6$ people live in Slovenia, a household has $2$ people on average, a household buys one loaf every $2$ days, a loaf costs €$2$, a year has $365$ days.

**Podatki:** $2 \cdot 10^6$ inhabitants; $2$ people per household; $1$ loaf every $2$ days; price of a loaf €$2$; $365$ days a year
**Iščemo:** the yearly spending on bread in euros

:::formula
spending = number of households $\cdot$ spending of one household per day $\cdot$ number of days
:::

**Rešitev:**

1. The number of households is $2 \cdot 10^6 : 2 = 10^6$.
2. One household buys half a loaf a day at €$2$ a loaf, so it spends €$1$ a day.
3. All the households together spend €$10^6$ a day.
4. Work out the spending per year yourself, round it to one significant figure and write it in a sensible unit.

:::premisli
How many euros a year is that?
---
€$365 \cdot 10^6$ $= 3.65 \cdot 10^8$, rounded to €$4 \cdot 10^8$. In a sensible unit: about $400$ million euros a year.
:::

## Pogoste napake

- **False precision.** Anyone who writes the result of a Fermi problem as €$365\,000\,000$ pretends to know it to the nearest euro. The assumptions are only approximate, so write €$4 \cdot 10^8$ or “about 400 million euros”.
- **A bound in the wrong direction.** If you round all the prices down for the question “is it enough”, you get a lower bound. On its own it does not guarantee that there is enough money, since the true sum may be larger. For “enough” you need an upper bound.
- **“Division always makes things smaller.”** Anyone who thinks so estimates $10 : 0.5$ as $5$. Dividing by a number between $0$ and $1$ makes the result larger: $10 : 0.5 = 20$, and dividing by $0.1$ means multiplying by $10$.
- **A forgotten unit conversion.** If you forget that a euro is 100 cents or that a kilogram is 1000 grams, you miss the order of magnitude by a factor of $100$ or $1000$. Write the units next to every number.
- **Rounding by the rule where it makes no sense.** You do not simply round $11.5$ lorries or $4.4$ bottles by the rule. When everything has to fit in, you round up.

## Povzetek

- An estimate is a quick calculation with rounded numbers, usually with one or two significant figures.
- Rounding everything up gives an upper bound, everything down a lower one. For “is it enough” you need the upper bound.
- The order of magnitude is given by the power in scientific notation $a \cdot 10^n$, $1 \le a < 10$. It is enough for choosing between answers that differ by a factor of 10.
- Fermi problem: break it down, estimate each part, multiply, check the unit and the sense. The errors partly cancel out.
- Write the result in a sensible unit and with one significant figure. When you count things that must hold everything, round up.

## Drugače: Z analogijo

Imagine a tower block in which every floor stands for one order of magnitude. The ones are on the ground floor, the tens on the first floor, the hundreds on the second, the hundreds of millions on the eighth. An estimate does not ask which flat a number lives in, but which floor.

Multiplying by $10^n$ is a ride in the lift $n$ floors up. When in a Fermi problem you multiply $10^6$ euros a day by $365 = 3.65 \cdot 10^2$ days, you ride up to floor $6 + 2 = 8$.

An error by a factor of $2$ leaves you on the same floor, or at most on a neighbouring one. But an error by a factor of $10$ always moves you by a whole floor, and an error by a factor of $100$ by two. So an estimate allows small inaccuracies, but not a forgotten conversion from cents to euros.

## Drugače: Bolj natančno

**Bounds instead of one number.** If you round every price both up and down, you get two sums, and the true one certainly lies between them. For Tina the lower bound in euros (everything down to half a euro) is $1 + 1 + 2 + 4.5 + 2.5 + 3 + 1 = 15$, and the upper one is $18.5$. The true sum of €$17.35$ really does lie between them.

**How errors spread.** In multiplication the relative errors roughly add up. If each of three factors may be $20\,\%$ too large, the product may be too large by a factor of $1.2^3 \approx 1.7$. If all of them are $20\,\%$ too small, the product is about $0.5$ times the true value. In practice the errors partly cancel out and the result is closer.

**The middle on a logarithmic scale.** If you know only that the answer is between $10$ and $1000$, the best estimate is not $505$ but $100$. From $10$ to $100$ is a factor of $10$, and from $100$ to $1000$ as well. So your estimate is off by a factor of at most $10$ in either direction.

**Significant figures.** A result cannot be more precise than the worst piece of data. If the assumption “$2$ people per household” is rounded to one significant figure, then only one makes sense in the final result too.

## Preveri se

? Which estimate stands out because it does not make sense?
- A medium-sized apple weighs about $200$ g.
~ The number $200$ may seem large, but a medium apple really does weigh about $150$ to $250$ g.
- A loaf of bread costs about €$2$.
~ This is a normal price for a loaf, so the estimate does not stand out.
+ A kilogram of apples costs about €$200$.
- A litre of milk costs about €$1$.
~ Milk really does cost about a euro a litre, so the estimate makes sense.
> A kilogram of apples costs a few euros, not a few hundred. The estimate is off by about two orders of magnitude.

? Which of the numbers $20$, $200$, $2000$, $20\,000$ is the closest to the value of the expression $\dfrac{0.52 \cdot 397}{0.098}$?
- $20$
~ You treated dividing by $0.1$ as dividing by $10$. Dividing by a number between $0$ and $1$ makes the result larger.
- $200$
~ You worked out only the numerator $0.5 \cdot 400 = 200$ and forgot to divide by $0.098$.
+ $2000$
- $20\,000$
~ You rounded the number $0.098$ to $0.01$ instead of $0.1$. The number $0.098$ is almost a tenth, not a hundredth.
> $0.52 \cdot 397 \approx 0.5 \cdot 400 = 200$, then $200 : 0.1 = 2000$. The exact value is about $2107$.

? Tina goes to the shop again. This time she has $11$ items in her basket. She rounds all the prices **down** to half a euro and gets €$16.50$. She has €$20$ in her purse. What can she conclude reliably?
- There is certainly enough money.
~ A sum rounded down is a lower bound. Almost half a euro may be missing for each item, so the true sum may also be more than €$20$.
+ The true sum is at least €$16.50$, but she does not know yet whether there is enough money.
- There is certainly not enough money.
~ For this conclusion the lower bound would have to be more than €$20$. But the lower bound of €$16.50$ is less than €$20$.
> Rounding down gives a lower bound. To decide “enough”, Tina needs an upper bound, so all the prices rounded up.

? Luka estimates how much €$1000$ in 10-cent coins weighs, if one coin weighs about $4$ g. Step 1: €$1000$ is $10\,000$ coins. Step 2: $10\,000 \cdot 4\,\text{g} = 40\,000\,\text{g}$. Step 3: $40\,000\,\text{g} = 400\,\text{kg}$. Which step is wrong?
- Step 1
~ €$1000$ is $100\,000$ cents, which is $10\,000$ coins of 10 cents. The step is correct.
- Step 2
~ $10\,000 \cdot 4 = 40\,000$, the step is correct.
+ Step 3
- None, the result is correct.
~ $400$ kg is what $100\,000$ such coins would weigh. Check the conversion of grams into kilograms.
> $1\,\text{kg} = 1000\,\text{g}$, so $40\,000\,\text{g} = 40\,\text{kg}$. Luka divided by $100$ instead of $1000$.

? For a class party you are buying juice in $1.5$-litre bottles. Each of the $22$ students will drink $0.3$ l. How many bottles do you buy?
- $4$
~ You rounded $6.6 : 1.5 = 4.4$ down by the rule. With four bottles ($6$ l) you would run out of juice.
+ $5$
- $4.4$
~ You cannot buy part of a bottle. The number of bottles must be whole.
- $7$
~ This is the number of litres ($6.6$ l, rounded), not of bottles. One bottle holds $1.5$ l.
> You need $22 \cdot 0.3 = 6.6$ l, which is $6.6 : 1.5 = 4.4$ bottles. Since there must be enough juice for everybody, you round up to $5$.

:::simboli
a | the number in front of the power in scientific notation | | | $1 \le a < 10$
n | the exponent of the power of 10 | | | an integer; $10^n$ gives the order of magnitude
\text{price} | the price of the piece of cheese | | € | the price of a kilogram is $\dfrac{\text{price}}{\text{mass}}$
\text{mass} | the mass of the piece of cheese | | kg
:::
