---
izvirnik: 859b074c0fb1
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First, a puzzle. Ana, a cook, has saved $2000\,\text{€}$ for her future cake shop. Two banks make her an offer:

- **Bank A:** every year it adds $6\,\%$ of the initial $2000\,\text{€}$, so $120\,\text{€}$ every year.
- **Bank B:** every year it adds only $5\,\%$, but each time of the amount that is in the account at that moment.

In which bank will she have more if she needs the money in $5$ years? And if she needs it in $10$ years? Estimate before you read on. The answer may surprise you.

You meet interest everywhere: in saving, in a loan for kitchen equipment, in leasing a car. Food prices also grow by the same calculation when they go up by a few per cent every year. If you know how to calculate interest, you will not fall for offers that only seem better at first sight.

## Razlaga

**1. Percentages and percentage calculations (revision).** A per cent is a hundredth: $1\,\% = \frac{1}{100} = 0.01$, so $15\,\% = 0.15$. A percentage calculation involves the **base** $C$ (the whole we calculate from), the **part** $d$ (a part of the base) and the **percentage** $p$ (how many hundredths of the base the part is):

$$d = \frac{C \cdot p}{100}$$

For $C, p > 0$ it follows that $p = \frac{100 \cdot d}{C}$ and $C = \frac{100 \cdot d}{p}$. Example: $18$ out of $240$ guests are vegetarians. The **relative share** is $\frac{d}{C} = \frac{18}{240} = 0.075 = 7.5\,\%$.

If the price $C$ **increases by** $p\,\%$, the new price is $C + \frac{C \cdot p}{100} = C\left(1 + \frac{p}{100}\right)$, and for a **decrease** it is $C\left(1 - \frac{p}{100}\right)$. A price rise of $15\,\%$ is multiplication by $1.15$, a discount of $15\,\%$ is multiplication by $0.85$. We get the base back by dividing: a price of $183\,\text{€}$ including $22\,\%$ VAT is $183 : 1.22 = 150\,\text{€}$ without VAT.

**We multiply successive changes**, we do not add them: a price rise of $20\,\%$ followed by a price cut of $20\,\%$ gives $1.2 \cdot 0.8 = 0.96$, so the price is $4\,\%$ lower, because the second percentage is calculated from a larger base. Compound interest works in the same way. We measure the difference between two percentages in **percentage points**: an interest rate that goes from $3\,\%$ to $4\,\%$ grows by $1$ percentage point, but in relative terms by a third.

*With a calculator:* calculate with the factor, $240 \cdot 1.15$ in one step, without the % key, which works differently on different calculators. You type the power $1.03^5$ with the key $x^y$ (or ^). Do not copy out rounded intermediate results; carry on with the result on the screen (the Ans key).

*Hitri preizkus:* a jacket costing $60\,\text{€}$ is reduced by $30\,\%$. How much does it cost? *(Odgovor: $60 \cdot 0.7 = 42\,\text{€}$.)*

**2. Interest for one year.** The amount we deposit in a bank is the **principal** $G_0$. The bank borrows money from us and pays us **interest** $o$ for it. How much is given by the **annual interest rate** $p$: the percentage of the principal that we get in one year.

$$o = \frac{G_0 \cdot p}{100}$$

This is the percentage calculation from point 1: the base is $G_0$, the part $o$, the percentage $p$.

*Hitri preizkus:* how much interest do you get in one year for $400\,\text{€}$ at $p = 5$? *(Odgovor: $20\,\text{€}$.)*

**3. Simple interest.** Every year the bank calculates the interest **from the initial principal**. Interest already received does not bring new interest, so the interest is the same every year. After $n$ years we have $G_0$ and also $n$ times $o$, so $G_n = G_0 + n \cdot \frac{G_0 \cdot p}{100}$. Take out the common factor $G_0$:

$$G_n = G_0 \left(1 + \frac{n \cdot p}{100}\right)$$

The balances $G_0, G_1, G_2, \dots$ form an **arithmetic sequence** with common difference $o$.

*Hitri preizkus:* we deposit $800\,\text{€}$ for $4$ years at $3\,\%$ simple interest. How much is in the account at the end? *(Odgovor: $24\,\text{€}$ every year, $896\,\text{€}$ in total.)*

**4. Compound interest.** At the end of the year the bank **adds the interest to the principal**. The next year this interest also earns interest, so you get “interest on interest”. Like yeast dough: the more of it there already is, the faster it grows.

In one year the amount increases by $p\,\%$, so it is multiplied by

$$r = 1 + \frac{p}{100}$$

The number $r$ is called the **interest factor**. For $p = 3$ we have $r = 1.03$. Every year we multiply by $r$ again:

$$G_n = G_0 \cdot r^n$$

The balances form a **geometric sequence** with common ratio $r$.

*Hitri preizkus:* $800\,\text{€}$ for $2$ years at $3\,\%$ compound interest? *(Odgovor: $800 \cdot 1.03^2 = 848.72\,\text{€}$.)*

:::premisli
Predict before you look at the table below: do simple and compound interest with the same principal and the same interest rate give the same balance after the first year? And after the second? Justify your answer.
---
In the first year both earn interest on the same principal $G_0$, so the interest is the same. From the second year onwards compound interest is calculated from $G_1 > G_0$, but simple interest still from $G_0$. The difference is the interest on the interest already added, and it grows every year.
:::

**5. Comparison.** Take $1000\,\text{€}$ at $5\,\%$ (balances in €):

| year $n$ | simple | compound |
|---|---|---|
| 0 | 1000 | 1000 |
| 1 | 1050 | 1050 |
| 2 | 1100 | 1102,50 |
| 3 | 1150 | 1157,63 |
| 5 | 1250 | 1276,28 |
| 10 | 1500 | 1628,89 |
| 20 | 2000 | 2653,30 |

If you plot the balances as points, with simple interest they lie on a straight line, since the same interest is added every year. With compound interest they lie on a curve that rises more and more steeply. After $2$ years the difference is only $2.50\,\text{€}$, after $20$ years more than $650\,\text{€}$.

In the simulation below, “Simple and compound interest”, set the same principal and interest rate for both types, then increase the number of years. Watch in which year the difference is first greater than $10\,\%$ of the initial principal.

:::premisli
Return to the puzzle. Where does Ana have more after $5$ years, and where after $10$ years? Predict, then calculate with $G_n = 2000\,(1 + 0.06\,n)$ for A and $G_n = 2000 \cdot 1.05^n$ for B.
---
After $5$ years: A $2600\,\text{€}$, B approximately $2552.56\,\text{€}$, so A is better. After $10$ years: A $3200\,\text{€}$, B approximately $3257.79\,\text{€}$, so B is better. Bank B overtakes A between the 8th year (A $2960\,\text{€}$, B $2954.91\,\text{€}$) and the 9th year (A $3080\,\text{€}$, B $3102.66\,\text{€}$). In short-term saving the higher rate decides, in long-term saving the interest on interest.
:::

**6. Calculating backwards.** Sometimes we know the final amount and want to know how much to deposit today. From $G_n = G_0 \cdot r^n$ it follows that

$$G_0 = \frac{G_n}{r^n}$$

So we **divide** the final amount by $r^n$. Subtracting percentages from the final amount is not correct, because the interest is calculated from the deposit, not from the final amount.

*Hitri preizkus:* how much should you deposit today to have $1081.60\,\text{€}$ in the account in $2$ years at $4\,\%$ compound interest? *(Odgovor: $1081.60 : 1.04^2 = 1000\,\text{€}$.)*

**7. Relative and equivalent interest rate.** A bank can add the interest $m$ times a year: monthly ($m = 12$), quarterly ($m = 4$), half-yearly ($m = 2$). It converts the annual interest rate $p$ into the rate for one period in one of two ways.

The **relative interest rate** is the annual rate divided by the number of times interest is added:

$$p_r = \frac{p}{m}$$

For $p = 6\,\%$ with interest added monthly we have $p_r = 0.5\,\%$, the factor $1.005$. In one year $1000\,\text{€}$ grows to $1000 \cdot 1.005^{12} \approx 1061.68\,\text{€}$, which is **more** than $1060\,\text{€}$ with interest added annually, because the January interest already earns interest in February.

The **equivalent (conformal) interest rate** $p_k$ is the rate for one period for which adding interest $m$ times in one year gives **the same** as adding it once a year at the rate $p$. So the factor for one period $r_m = 1 + \frac{p_k}{100}$ must satisfy $r_m^{\,m} = r$:

$$r_m = \sqrt[m]{1 + \frac{p}{100}} = \left(1 + \frac{p}{100}\right)^{1/m}$$

For $6\,\%$ with interest added monthly we have $r_{12} = \sqrt[12]{1.06} \approx 1.004868$, so $p_k \approx 0.487\,\%$, slightly less than the relative rate. In one year $1000 \cdot \left(\sqrt[12]{1.06}\right)^{12} = 1000 \cdot 1.06 = 1060\,\text{€}$, exactly as with interest added annually.

In $n$ years interest is added $m \cdot n$ times. The relative rate gives $G = G_0 \left(1 + \frac{p}{100\,m}\right)^{m n}$, which for $m \ge 2$ is more than with interest added annually. The equivalent rate gives $G = G_0 \left(\sqrt[m]{r}\right)^{m n} = G_0 \cdot r^n$, the same as with interest added annually.

*With a calculator:* you type $\sqrt[12]{1.06}$ with the key $\sqrt[x]{y}$, or as $1.06$ ^ $(1 : 12)$, with brackets. Without them the calculator works out $1.06^1 : 12 \approx 0.088$.

## Rešeni primeri

### Example 1 (easier): a price rise and a discount

A food processor costs $240\,\text{€}$. Before the holidays its price is raised by $15\,\%$, and in the January sale the new price is reduced by $15\,\%$. How much does it cost after the sale? By what percentage has the price changed compared with the original one?

**Podatki:** the base $C = 240\,\text{€}$, an increase of $15\,\%$, then a decrease of $15\,\%$
**Iščemo:** the final price and the percentage change

:::formula
increase: $C\left(1 + \dfrac{p}{100}\right)$, $\quad$ decrease: $C\left(1 - \dfrac{p}{100}\right)$, $\quad p = \dfrac{100 \cdot d}{C}$
:::

**Rešitev:**

1. After the price rise: $240 \cdot 1.15 = 276$, that is, $276\,\text{€}$.
2. In the sale the base is $276\,\text{€}$: $276 \cdot 0.85 = 234.6$, that is, $234.60\,\text{€}$.
3. The price is lower by $d = 240 - 234.6 = 5.4$, that is, $5.40\,\text{€}$. Compared with the original price: $p = \dfrac{100 \cdot 5.4}{240} = 2.25$.
4. Faster with factors: $1.15 \cdot 0.85 = 0.9775 = 1 - 0.0225$. On a calculator in one step: $240 \cdot 1.15 \cdot 0.85$.
5. Answer: the food processor costs $234.60\,\text{€}$, which is $2.25\,\%$ less than at the start.

### Example 2: simple interest

The owner of an inn deposits $1500\,\text{€}$ for $3$ years at an annual interest rate of $4\,\%$ with simple interest. How much interest does he get, and how much will be in the account?

**Podatki:** $G_0 = 1500\,\text{€}$, $p = 4\,\%$, $n = 3$ years, simple interest
**Iščemo:** all the interest and the final balance $G_3$

:::formula
$o = \dfrac{G_0 \cdot p}{100}$, $\quad G_n = G_0 \left(1 + \dfrac{n \cdot p}{100}\right)$
:::

**Rešitev:**

1. The interest in one year: $o = \dfrac{1500 \cdot 4}{100} = 60$, that is, $60\,\text{€}$.
2. With simple interest it is the same every year, so in three years $3 \cdot 60 = 180$, that is, $180\,\text{€}$.
3. The final balance: $\frac{3 \cdot 4}{100} = 0.12$, so $G_3 = 1500 \cdot (1 + 0.12) = 1680$, that is, $1680\,\text{€}$.
4. Answer: the owner gets $180\,\text{€}$ of interest, and there will be $1680\,\text{€}$ in the account.

### Example 3: compound interest

He deposits the same amount of $1500\,\text{€}$ for $3$ years at $4\,\%$, this time with compound interest added annually. How much will be in the account, and how much more than in Example 2?

**Podatki:** $G_0 = 1500\,\text{€}$, $p = 4\,\%$, $n = 3$ years, compound interest; from Example 2: simple interest $1680\,\text{€}$
**Iščemo:** the final balance $G_3$ and the difference from simple interest

:::formula
$r = 1 + \dfrac{p}{100}$, $\quad G_n = G_0 \cdot r^n$
:::

**Rešitev:**

1. The interest factor: $r = 1 + \frac{4}{100} = 1.04$.
2. Year by year: $G_1 = 1500 \cdot 1.04 = 1560$, $G_2 = 1560 \cdot 1.04 = 1622.4$, $G_3 = 1622.4 \cdot 1.04 = 1687.296$.
3. The same all at once: $G_3 = 1500 \cdot 1.04^3 = 1687.296$, rounded $1687.30\,\text{€}$. We round only at the end.
4. The difference: $1687.30 - 1680 = 7.30$, that is, $7.30\,\text{€}$. This is the interest on the interest from the 1st and 2nd years.
5. Answer: there will be $1687.30\,\text{€}$ in the account, which is $7.30\,\text{€}$ more than with simple interest.

### Example 4 (harder): how much to deposit today

In $5$ years the confectioner Marko wants to buy a new bread oven for $6000\,\text{€}$. A bank offers $3\,\%$ a year with compound interest. How much must he deposit today? How much would he have to deposit with simple interest at the same rate?

**Podatki:** $G_5 = 6000\,\text{€}$, $p = 3\,\%$, $n = 5$ years, compound interest (and simple interest for comparison)
**Iščemo:** the deposit $G_0$ needed with compound and with simple interest

:::formula
compound: $G_0 = \dfrac{G_n}{r^n}$; $\quad$ simple: $G_0 = \dfrac{G_n}{1 + \frac{n \cdot p}{100}}$
:::

**Rešitev:**

1. The interest factor: $r = 1.03$. The power: $r^5 = 1.03^5 \approx 1.159274$. We keep several decimal places, because we divide a large amount by it.
2. Compound: $G_0 = \dfrac{6000}{1.159274} \approx 5175.65$, that is, approximately $5175.65\,\text{€}$.
3. Simple: the factor is $1 + \frac{5 \cdot 3}{100} = 1.15$, so $G_0 = \dfrac{6000}{1.15} \approx 5217.39$, that is, approximately $5217.39\,\text{€}$.
4. Check for compound interest: $5175.65 \cdot 1.03^5 \approx 6000$. Simple interest requires a deposit approximately $41.74\,\text{€}$ larger, because it does not bring interest on interest.
5. Answer: with compound interest Marko must deposit approximately $5175.65\,\text{€}$, with simple interest approximately $5217.39\,\text{€}$.

### Example 5: relative and equivalent interest rate

Ana deposits $5000\,\text{€}$ for $3$ years. A bank offers an annual interest rate of $4.8\,\%$ and adds the interest monthly. How much will be in the account if the bank uses the relative monthly interest rate, and how much if it uses the equivalent one? Which result is the same as with interest added annually?

**Podatki:** $G_0 = 5000\,\text{€}$, $p = 4.8\,\%$, $n = 3$ years, interest added $m = 12$ times a year
**Iščemo:** the monthly rates $p_r$ and $p_k$ and the final balances

:::formula
$p_r = \dfrac{p}{m}$, $\quad r_m = \sqrt[m]{1 + \dfrac{p}{100}}$, $\quad$ number of times interest is added $m \cdot n$
:::

**Rešitev:**

1. The relative rate: $p_r = \dfrac{4.8}{12} = 0.4$, that is, $0.4\,\%$ per month; the factor $1.004$.
2. Interest is added $12 \cdot 3 = 36$ times, so $5000 \cdot 1.004^{36} \approx 5772.76$, that is, $5772.76\,\text{€}$.
3. The equivalent rate: $r_{12} = \sqrt[12]{1.048} \approx 1.003915$, so $p_k \approx 0.391\,\%$ per month.
4. Since $r_{12}^{\,12} = 1.048$, after interest has been added $36$ times we have $5000 \cdot 1.048^3 \approx 5755.11$, that is, $5755.11\,\text{€}$. In this way we avoid rounding $r_{12}$.
5. The difference: $5772.76 - 5755.11 = 17.65$, that is, $17.65\,\text{€}$.
6. Answer: with the relative rate there will be $5772.76\,\text{€}$ in the account, with the equivalent rate $5755.11\,\text{€}$. The equivalent rate gives the same as interest added annually; the relative rate gives $17.65\,\text{€}$ more.

### Example 6: your turn – the interest rate

Ana deposits $2000\,\text{€}$ with compound interest. After $2$ years she has $2163.20\,\text{€}$ in the account. What is the annual interest rate?

**Podatki:** $G_0 = 2000\,\text{€}$, $G_2 = 2163.20\,\text{€}$, $n = 2$ years, compound interest
**Iščemo:** the interest rate $p$

:::formula
$G_n = G_0 \cdot r^n$, $\quad r = 1 + \dfrac{p}{100}$
:::

**Rešitev:**

1. From the formula: $r^2 = \dfrac{G_2}{G_0} = \dfrac{2163.2}{2000} = 1.0816$.
2. From $r^2$ you get $r$ by taking the root. Calculate $r$, then from $r = 1 + \frac{p}{100}$ also $p$. Check:

:::premisli
What are $r$ and $p$?
---
$r = \sqrt{1.0816} = 1.04$, so $\frac{p}{100} = 0.04$ and $p = 4\,\%$. Check: $2000 \cdot 1.04^2 = 2163.20\,\text{€}$.
:::

## Pogoste napake

- **Adding successive percentages.** “A price rise of $20\,\%$ and a price cut of $20\,\%$ cancel out.” The second change is calculated from the new base: $1.2 \cdot 0.8 = 0.96$, so the price is $4\,\%$ lower. Multiply successive changes using factors.
- **The relative rate instead of the equivalent one.** If adding interest several times a year must give the same as adding it annually, the rate is not $\frac{p}{m}$ but $p_k$ from $r_m = \sqrt[m]{r}$. On a calculator do not forget the brackets: $1.06$ ^ $(1 : 12)$.
- **The percentage in the factor as a whole number.** For $p = 4$ some people write $r = 1 + 4 = 5$ or $r = 1.4$. The correct factor is $r = 1 + \frac{4}{100} = 1.04$. Check: with a small interest rate the factor is only slightly greater than $1$.
- **Multiplying by $n$ instead of raising to a power.** “$3000 \cdot 1.02 \cdot 3 = 9180\,\text{€}$.” That way the money would more than triple in three years. Every year we multiply by $r$ again, so the correct calculation is $3000 \cdot 1.02^3$.
- **Mixing up the two types of interest.** With compound interest some people calculate $G_0\,(1 + \frac{n \cdot p}{100})$, as if the interest had not been added. That is the formula for simple interest and it gives too little. First ask yourself: is the interest calculated from the initial principal or from the current balance?
- **Calculating backwards by subtracting.** “In $5$ years at $3\,\%$ that is $15\,\%$, $6000 - 900 = 5100\,\text{€}$.” The interest is calculated from the deposit, not from the final amount. The check shows the mistake: $5100 \cdot 1.03^5 \approx 5912\,\text{€}$. Divide the final amount by $r^n$.
- **“Compound interest is always better.”** At the same interest rate compound interest gives the same after the first year and more later. With different rates, however, simple interest at a higher rate can be better for a long time, as the puzzle shows. Compare using numbers for your own number of years.

## Povzetek

**Percentage calculations:**

$$d = \frac{C \cdot p}{100}$$

- An increase of $p\,\%$ is multiplication by $1 + \frac{p}{100}$, a decrease by $1 - \frac{p}{100}$.
- We multiply successive changes.

**Principal** $G_0$, annual **interest rate** $p$; interest for one year:

$$o = \frac{G_0 \cdot p}{100}$$

**Simple interest:** the interest is always calculated from $G_0$; the balances form an arithmetic sequence.

$$G_n = G_0 \left(1 + \frac{n \cdot p}{100}\right)$$

**Compound interest:** the interest is added and goes on to earn interest; the balances form a geometric sequence.

$$G_n = G_0 \cdot r^n, \quad r = 1 + \frac{p}{100}$$

- At the same rate the two are equal after the 1st year, then compound interest grows faster.
- **Backwards:** $G_0 = \frac{G_n}{r^n}$; the interest rate from $r^n = \frac{G_n}{G_0}$.
- **Interest added $m$ times a year:** for $m \ge 2$ the relative rate $\frac{p}{m}$ gives more in one year than interest added annually.
- The **equivalent** rate gives the same:

$$r_m = \sqrt[m]{1 + \frac{p}{100}}$$

- Round only at the end.

## Ponovitev

**Formule**
- an increase of $p\,\%$: multiply by $1 + \frac{p}{100}$ (learn by heart)
- simple: $G_n = G_0 \left(1 + \frac{n \cdot p}{100}\right)$ (learn by heart)
- compound: $G_n = G_0 \cdot r^n$, $r = 1 + \frac{p}{100}$ (learn by heart)
- backwards: $G_0 = \frac{G_n}{r^n}$ (learn by heart)
- the interest rate from $r^n = \frac{G_n}{G_0}$ (learn by heart)
- equivalent rate: $r_m = \sqrt[m]{r}$ (learn by heart)

**Postopek**
1. Find out whether the interest is calculated from $G_0$ (simple) or from the balance (compound).
2. Calculate the factor $r = 1 + \frac{p}{100}$.
3. Substitute into the right formula; for $G_0$ divide by $r^n$.
4. When interest is added $m$ times a year, distinguish the relative rate $\frac{p}{m}$ from the equivalent one.
5. Round only at the end.

**Pazi na**
- Multiply successive changes: $1.2 \cdot 0.8 = 0.96$; do not add the percentages.
- Raise to a power, do not multiply by $n$: $3000 \cdot 1.02^3$.
- For $p = 4$ we have $r = 1.04$, not $1.4$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

A principal of $2400\,\text{€}$ was deposited for $3$ years with simple interest. At the end there was $2616\,\text{€}$ in the account. Calculate the annual interest rate.

**Rešitev:**

1. The interest in three years: $2616 - 2400 = 216$, that is, $216\,\text{€}$.
2. With simple interest the interest is the same every year: $o = 216 : 3 = 72$, that is, $72\,\text{€}$ per year.
3. From $o = \dfrac{G_0 \cdot p}{100}$ it follows that $p = \dfrac{100 \cdot o}{G_0} = \dfrac{100 \cdot 72}{2400} = 3$.
4. Check: $2400 \cdot \left(1 + \dfrac{3 \cdot 3}{100}\right) = 2400 \cdot 1.09 = 2616$.
5. Answer: the annual interest rate is $3\,\%$.

**Točkovanje:** 1 mark for the interest in three years ($216\,\text{€}$), 1 mark for the annual interest ($72\,\text{€}$) or for the correctly set up equation $2400\left(1 + \frac{3p}{100}\right) = 2616$, 1 mark for $p = 3\,\%$.

### Question 2: shorter structured question, 8 marks, Paper 2 (with a calculator)

We deposit $6000\,\text{€}$ for $5$ years at an annual interest rate of $3.6\,\%$ with compound interest. Round the amounts to the nearest cent, the percentages in b) to a tenth of a per cent and in d) to a thousandth of a per cent.

a) How much will be in the account after $5$ years if the bank adds the interest once a year? (2 marks)
b) What percentage of the deposit is all the interest in these $5$ years? By how many percentage points is this more than with simple interest at the same interest rate? (2 marks)
c) Another bank offers the same annual interest rate but adds the interest monthly using the relative monthly interest rate. How much would be in the account after $5$ years, and how many euros more than in a)? (2 marks)
d) What would the monthly interest rate have to be for interest added monthly to give exactly as much after $5$ years as interest added annually in a)? What is this rate called? Compare it with the relative monthly interest rate from c) and justify the difference. (2 marks)

**Rešitev:**

1. a) The interest factor is $r = 1.036$, so $G_5 = 6000 \cdot 1.036^5 \approx 6000 \cdot 1.1934350 \approx 7160.6101$, that is, $7160.61\,\text{€}$.
2. b) All the interest: $7160.61 - 6000 = 1160.61$, that is, $1160.61\,\text{€}$. As a share of the deposit: $\dfrac{1160.61}{6000} \cdot 100 \approx 19.34$, so approximately $19.3\,\%$.
3. b) With simple interest it is $3.6\,\%$ of the deposit every year, and in five years $5 \cdot 3.6 = 18$, that is, $18\,\%$. The difference is $19.3 - 18 = 1.3$ percentage points.
4. c) The relative monthly interest rate is $\dfrac{3.6}{12} = 0.3$, that is, $0.3\,\%$; the monthly factor is $1.003$, and interest is added $12 \cdot 5 = 60$ times.
5. c) $G = 6000 \cdot 1.003^{60} \approx 7181.3688$, that is, $7181.37\,\text{€}$. The difference: $7181.37 - 7160.61 = 20.76$, that is, $20.76\,\text{€}$.
6. d) The monthly factor $r_{12}$ must satisfy $r_{12}^{\,12} = 1.036$: then adding interest monthly $60$ times gives $r_{12}^{\,60} = 1.036^5$, the same as in a). So $r_{12} = \sqrt[12]{1.036} \approx 1.0029516$ and the monthly rate is $100 \cdot (r_{12} - 1) \approx 0.29516$, that is, approximately $0.295\,\%$.
7. d) This is the equivalent monthly interest rate. It is smaller than the relative one, $0.3\,\%$: with the relative rate the interest already earns interest during the year, so in one year it gives the factor $1.003^{12} \approx 1.03660$, more than $1.036$, which is also shown by the larger balance in c). For the same result as with interest added annually, the monthly rate must be smaller.
8. Answer: a) $7160.61\,\text{€}$; b) the interest is approximately $19.3\,\%$ of the deposit, which is $1.3$ percentage points more than $18\,\%$ with simple interest; c) $7181.37\,\text{€}$, which is $20.76\,\text{€}$ more; d) the equivalent monthly interest rate, approximately $0.295\,\%$, which is less than the relative rate of $0.3\,\%$.

**Točkovanje:** a) 1 mark for the expression $6000 \cdot 1.036^5$ and 1 mark for $7160.61\,\text{€}$; b) 1 mark for the share $19.3\,\%$ and 1 mark for $18\,\%$ with simple interest and the difference of $1.3$ percentage points; c) 1 mark for $6000 \cdot 1.003^{60} \approx 7181.37\,\text{€}$ and 1 mark for the difference $20.76\,\text{€}$; d) 1 mark for the monthly rate $0.295\,\%$ from $\sqrt[12]{1.036}$ and 1 mark for the name equivalent interest rate and a justification of why it is smaller than the relative one.

### Oral question 1

:::premisli
Derive the formulas for the balance in the account after $n$ years with simple and with compound interest, and say what kind of sequence the balances form in each case.
---
With simple interest the interest is calculated every year from the initial principal, so every year the balance increases by the same interest $o = \frac{G_0 \cdot p}{100}$. After $n$ years $G_n = G_0 + n \cdot \frac{G_0 \cdot p}{100} = G_0 \left(1 + \frac{n \cdot p}{100}\right)$, and the balances form an arithmetic sequence with common difference $o$. With compound interest the interest is added to the principal, so every year the balance is multiplied by the interest factor $r = 1 + \frac{p}{100}$. After $n$ years $G_n = G_0 \cdot r^n$, and the balances form a geometric sequence with common ratio $r$.
:::

### Oral question 2

:::premisli
A bank with an annual interest rate $p$ adds the interest $m$ times a year. What are the relative and the equivalent interest rate, and how do they differ?
---
The relative interest rate is the annual interest rate divided by the number of times interest is added in one year: $p_r = \frac{p}{m}$. The equivalent interest rate is the rate for one period for which adding interest $m$ times in one year gives the same as adding it once a year at the rate $p$, so its factor satisfies $r_m = \sqrt[m]{1 + \frac{p}{100}}$. With the relative rate the interest already earns interest during the year, so in one year it gives more than interest added annually at the rate $p$. The equivalent rate is therefore smaller than the relative one, and in $n$ years it gives exactly as much as interest added annually.
:::

### Oral question 3

:::premisli
Prove that, with the same principal and the same positive annual interest rate, the balance with compound interest after at least two years is greater than with simple interest.
---
In the first year the interest of both types is calculated from the same principal $G_0$, so it is the same, $o = \frac{G_0 \cdot p}{100}$. With simple interest the interest is the same $o$ every year, so after $n$ years the balance is $G_0 + n \cdot o$. With compound interest the interest of the $k$th year is calculated from the balance $G_{k-1} = G_0 \cdot r^{k-1}$, which for $k \ge 2$ is greater than $G_0$, because for $p > 0$ the factor $r > 1$, so in every year from the second onwards the interest is greater than $o$. So after $n \ge 2$ years the sum of all the interest is greater than $n \cdot o$, since no year brings less than $o$ and at least the second year brings more. Therefore $G_0 \cdot r^n > G_0 \left(1 + \frac{n \cdot p}{100}\right)$ for every $n \ge 2$.
:::

## Drugače: Na sliki

Imagine the balance in the account as columns, one column for each year.

**Simple:** each next column is taller by an equally large piece, by $o$. The tops of the columns lie on a straight line. Like stairs with steps of equal height.

**Compound:** each next column is taller by a piece that is $p\,\%$ of the *previous* column. Because the columns grow, the pieces grow too. The tops lie on a curve that rises more and more steeply. Like stairs where each step is slightly higher than the one before.

In the first year the two steps are equal. The space between the line and the curve is the interest on interest. At the start it is as thin as a leaf. With $1000\,\text{€}$ at $5\,\%$ it measures more than $650\,\text{€}$ after twenty years, which is more than thirteen simple steps of $50\,\text{€}$ each.

## Drugače: Bolj natančno

**Why compound is at least as much as simple.** Let $x = \frac{p}{100} > 0$. We claim: $(1 + x)^n \ge 1 + nx$ for every natural number $n$ (Bernoulli's inequality). Proof by induction: for $n = 1$ equality holds. If it holds for $n$, then $(1 + x)^{n+1} = (1 + x)^n (1 + x) \ge (1 + nx)(1 + x)$. The right-hand side is $(1 + nx)(1 + x) = 1 + (n+1)x + nx^2$, which is $\ge 1 + (n+1)x$.
The term $nx^2$ is the “interest on interest”: the interest brought in the $(n+1)$th year by the simple interest $nx$ collected until then. Since it is positive, the inequality is strict for $n \ge 2$.

**Why the relative rate gives more.** With the relative rate the annual factor is $\left(1 + \frac{x}{m}\right)^m$. Bernoulli's inequality with $\frac{x}{m}$ in place of $x$ gives $\left(1 + \frac{x}{m}\right)^m \ge 1 + x$, strictly for $m \ge 2$. Take the root: $\sqrt[m]{1 + x} < 1 + \frac{x}{m}$, so the equivalent rate is smaller than the relative one. The annual rate that we actually get with the relative rate is called the **effective interest rate**; for $6\,\%$ with interest added monthly it is $100\,(1.005^{12} - 1) \approx 6.17\,\%$.

**The link with series.** If you deposit the same amount every year, the final balance is the sum of a geometric sequence (each deposit earns interest for a different length of time). Such calculations are the basis for savings plans and loan instalments.

## Preveri se

? Which statement is correct?
- With simple interest the interest is calculated every year from the current balance.
~ That describes compound interest. With simple interest the interest is always calculated from the initial principal $G_0$.
- With compound interest the balance increases by the same amount every year.
~ The same amount every year is typical of simple interest. With compound interest the balance increases by the same percentage, and the amount of interest grows.
+ With simple interest the balances form an arithmetic sequence, with compound interest a geometric one.
- For $p = 5\,\%$ the interest factor is $r = 1.5$.
~ $5\,\% = 0.05$, so $r = 1.05$. The factor $1.5$ would mean $50\,\%$.
> Simple: every year we add the same $o$ (common difference). Compound: every year we multiply by $r$ (common ratio).

? How much is in the account after $3$ years if we deposit $3000\,\text{€}$ at $2\,\%$ with compound interest?
- $3180.00\,\text{€}$
~ That is simple interest: $3000 \cdot (1 + 0.06)$. With compound interest the interest that has been added earns interest too.
- $9180.00\,\text{€}$
~ That is $3000 \cdot 1.02 \cdot 3$. We do not multiply the factor $r$ by the number of years but raise it to a power: $r^3$.
- $5184.00\,\text{€}$
~ That is $3000 \cdot 1.2^3$. For $2\,\%$ we have $r = 1.02$, not $1.2$.
+ $3183.62\,\text{€}$
> $G_3 = 3000 \cdot 1.02^3 = 3183.624 \approx 3183.62\,\text{€}$.

? Jure is calculating how much to deposit today to have $6000\,\text{€}$ in $5$ years at $3\,\%$ compound interest: “$5 \cdot 3\,\% = 15\,\%$; $15\,\%$ of $6000\,\text{€}$ is $900\,\text{€}$; I must deposit $6000 - 900 = 5100\,\text{€}$.” Where is the mistake?
- $5 \cdot 3\,\%$ is not $15\,\%$.
~ The product is correct. The mistake is in the method, not in the arithmetic.
- Instead of subtracting he should have added $900\,\text{€}$.
~ The deposit must be smaller than the final amount, not larger, since the interest increases the amount.
+ The interest is calculated from the deposit and goes on to earn interest; the correct way is to divide $6000\,\text{€}$ by $1.03^5$.
- There is no mistake.
~ Check: $5100 \cdot 1.03^5 \approx 5912\,\text{€}$, which is less than $6000\,\text{€}$.
> $G_0 = \frac{6000}{1.03^5} \approx 5175.65\,\text{€}$. We calculate the percentages from the deposit, so we divide the final amount by $r^n$.

? Two deposits of $1000\,\text{€}$ each are invested for $2$ years at $4\,\%$, one with simple interest and the other with compound interest. Which statement is true?
- Both give the same, because the interest rate is the same.
~ They give the same only after the first year. In the second year compound interest is also earned on the interest of the first year.
+ The compound one gives $1081.60\,\text{€}$, the simple one $1080\,\text{€}$; the difference is the interest on the interest of the first year.
- The simple one gives more, because the interest is the same every year.
~ Equal interest means slower growth. With compound interest the interest in the second year is greater.
- The compound one gives twice as much interest as the simple one.
~ The amounts of interest are $81.60\,\text{€}$ and $80\,\text{€}$. Over a short time the difference is small.
> Simple: $1000 \cdot 1.08 = 1080\,\text{€}$. Compound: $1000 \cdot 1.04^2 = 1081.60\,\text{€}$. The difference $1.60\,\text{€}$ is $4\,\%$ of the $40\,\text{€}$ of interest from the first year.

? A restaurant spends $10\,000\,\text{€}$ a year on food. Prices rise by $2.5\,\%$ every year compared with the year before. How much will it pay for the same quantity of food in $4$ years?
- $10\,250\,\text{€}$
~ That is the price rise for one year only. Prices rise in all $4$ years.
- $11\,000\,\text{€}$
~ That is $4 \cdot 2.5\,\% = 10\,\%$, as with simple interest. Every year the price that has already gone up goes up again.
+ approximately $11\,038.13\,\text{€}$
> The price rises “earn interest” as with compound interest: $10\,000 \cdot 1.025^4 \approx 11\,038.13\,\text{€}$.

? (no calculator) A cookbook costs $80\,\text{€}$. First its price is reduced by $25\,\%$, then the new price is raised by $25\,\%$. How many euros does it cost in the end?
= 75 € | 0
~ 80 | The two changes do not cancel out: the rise of $25\,\%$ is calculated from the lower price $60\,\text{€}$.
~ 60 | That is only the price after the reduction. Now raise it by $25\,\%$.
> $80 \cdot 0.75 = 60$, then $60 \cdot 1.25 = 75$. The overall factor is $0.75 \cdot 1.25 = 0.9375$: the price is $6.25\,\%$ lower.

? The annual interest rate is $8\,\%$, and the bank adds the interest quarterly at the equivalent interest rate. What is the equivalent quarterly interest rate in per cent? Round to two decimal places.
= 1.94 | 0.005
~ 2.00 | That is the relative rate $\frac{8}{4}$. With it you would get more than $8\,\%$ in a year.
~ 1.02 | That is the factor $r_4$. The percentage is $100\,(r_4 - 1)$.
> $r_4 = \sqrt[4]{1.08} \approx 1.019427$, so $p_k \approx 1.94\,\%$. Check: $1.019427^4 \approx 1.08$.

<<RACUN
vrednost: (2616-2400)/3 | 72
vrednost: 100*72/2400 | 3
vrednost: 2400*(1+3*3/100) | 2616
vrednost: 6000*1.036^5 | 7160.61
vrednost: (7160.61-6000)/6000*100 | 19.34
vrednost: 5*3.6 | 18
vrednost: 6000*(1+0.036/12)^60 | 7181.37
vrednost: 7181.37-7160.61 | 20.76
vrednost: 1.036^(1/12) | 1.0029516
vrednost: 100*(1.036^(1/12)-1) | 0.295
vrednost: 1.003^12 | 1.03660
vrednost: 100*18/240 | 7.5
vrednost: 18/240 | 0.075
vrednost: 183/1.22 | 150
vrednost: 240*1.15*0.85 | 234.6
vrednost: 100*(240-234.6)/240 | 2.25
vrednost: 1000*1.005^12 | 1061.68
vrednost: 100*(1.06^(1/12)-1) | 0.487
vrednost: 5000*1.004^36 | 5772.76
vrednost: 100*(1.048^(1/12)-1) | 0.391
vrednost: 5000*1.048^3 | 5755.11
vrednost: 5772.76-5755.11 | 17.65
vrednost: 100*(1.005^12-1) | 6.17
vrednost: 80*0.75*1.25 | 75
vrednost: 100*(1.08^(1/4)-1) | 1.94
>>

:::simboli
G_0 | initial principal (deposit) | G_0 = \dfrac{G_n}{r^n} | € | with compound interest
G_n | balance in the account after $n$ years | G_n = G_0 \cdot r^n | € | with simple interest $G_n = G_0 (1 + \frac{np}{100})$
G_2, G_3, G_5 | balance after 2, 3 and 5 years respectively | | €
o | interest for one year | o = \dfrac{G_0 \cdot p}{100} | €
p | percentage; annual interest rate | | \% | in the formulas we substitute the number without the % sign
n | number of years | | years
r | interest factor | r = 1 + \dfrac{p}{100} | –
C | base (the whole) | C = \dfrac{100 \cdot d}{p} | €
d | part | d = \dfrac{C \cdot p}{100} | €
m | number of times interest is added in one year | | –
p_r | relative interest rate for one period | p_r = \dfrac{p}{m} | \%
p_k | equivalent interest rate for one period | p_k = 100\,(r_m - 1) | \%
r_m | equivalent factor for one period | r_m = \sqrt[m]{1 + \dfrac{p}{100}} | – | $r_m^{\,m} = r$
G | final balance in the account | | €
:::
