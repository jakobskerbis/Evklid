---
izvirnik: feaf0824ca85
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A school astronomy club would like a telescope with a computer-controlled mount. It costs €$4000$. The bank offers a loan: the club repays it in four equal amounts, each at the end of a year. The annual interest rate is $5\,\%$, and interest is added once a year.

How much is one instalment? The first thought is $4000 : 4 = 1000$ euros and “a bit more for interest”. But how much? Each year the interest is calculated on the debt, and the debt keeps getting smaller. If we guess the instalment, after four years there is either some debt left or we have overpaid.

Equal instalments are used to pay off home loans, a car and even a phone bought on instalments. The bank has to say in advance how much someone will pay and how the debt will shrink. You can calculate both yourself once you know one rule: when two amounts, paid at different moments, are worth the same.

## Razlaga

**1. An experiment with guessing.** At the end of each year the bank first adds interest to the debt (it multiplies it by $r = 1.05$: the whole debt plus another $5\,\%$), then the club pays an instalment. With an instalment of €$1100$ the debt after the first year is

$$D_1 = 4000 \cdot 1.05 - 1100 = 3100$$

and after the second year

$$D_2 = 3100 \cdot 1.05 - 1100 = 2155$$

We continue like this to the end of the fourth year. For three different instalments we get (amounts in euros):

| instalment | debt after 4 years |
|---|---|
| $1000$ | $551.90$ |
| $1100$ | $120.89$ |
| $1150$ | $-94.62$ (overpayment) |

The instalment of €$1000$ is too small, €$1150$ is too large. The right one is somewhere in between.

:::premisli
Is the right instalment closer to €$1100$ or €$1150$? Estimate it from the table.
---
Closer to €$1100$. When we increase the instalment by €$50$, the remaining debt falls by $120.89 + 94.62 = 215.51$ euros. We are €$120.89$ short of zero, which is a little over half of $215.51$, so the instalment is approximately $1100 + 28 = 1128$ euros.
:::

**2. The pattern.** Let us write letters instead of numbers: the loan $G_0$, the interest factor $r = 1 + \frac{p}{100}$, the instalment $a$, the remaining debt after $k$ years $D_k$.

$$D_1 = G_0 r - a$$

$$D_2 = (G_0 r - a)\,r - a = G_0 r^2 - a r - a$$

$$D_3 = (G_0 r^2 - a r - a)\,r - a = G_0 r^3 - a r^2 - a r - a$$

The loan has earned interest for all three years. The first instalment is paid after one year, so it “works” for another two years ($a r^2$). The last instalment is paid at the end and earns no more interest ($a$). After $n$ years $D_n = G_0 r^n - a\,(r^{n-1} + \dots + r + 1)$. In the brackets is the sum of the first $n$ terms of a geometric sequence with first term $1$ and common ratio $r > 1$:

$$D_n = G_0 r^n - a \cdot \frac{r^n - 1}{r - 1}$$

**3. The principle of equivalence of capital.** An amount at a chosen moment is called the **capital** at that moment. We must not simply add or compare two amounts from different years, because in the meantime money earns interest. **The principle of equivalence of capital:** payments are equivalent if their values, converted to the *same* moment, are equal. We convert $k$ years forwards in time by multiplying by $r^k$, and $k$ years back by dividing by $r^k$.

The loan is paid off when $D_n = 0$. Then the value of the loan at the end of year $n$ equals the value of all the instalments at the same moment:

$$G_0 \cdot r^n = a \cdot \frac{r^n - 1}{r - 1} \qquad \text{(equation)}$$

We can convert the same equation to the day the loan is taken out: we divide each instalment by $r$ as many times as it is years away from that day, and the sum is $G_0$.

In the simulation below (“Compound interest over the years”) set the principal to €$4000$, the interest rate to $5\,\%$ and the time to $4$ years. Without instalments the debt would grow to $4000 \cdot 1.05^4 \approx 4862.03$ euros: this is the value of the loan at the end of the fourth year, with which we compare the value of all four instalments at the end of the fourth year.

**4. The annuity payment.** An equal instalment that we pay at the end of each period and that covers the interest and part of the debt is called an **annuity payment**. We make $a$ the subject of the equation:

$$a = G_0 \cdot \frac{r^n (r - 1)}{r^n - 1}$$

For the telescope $r^4 = 1.05^4 = 1.21550625$ and

$$a = 4000 \cdot \frac{1.21550625 \cdot 0.05}{0.21550625} \approx 1128.05$$

The club pays $4 \cdot 1128.05 = 4512.20$ euros, of which €$512.20$ is interest. If we pay the instalments monthly, the period is a month: $n$ is the number of months, and the interest rate must be the rate for one month.

:::premisli
Why is the interest not $4000 \cdot 0.05 \cdot 4 = 800$ euros?
---
Because the $5\,\%$ interest is charged on the whole €$4000$ only in the first year. Each annuity payment reduces the debt, so in the following years the interest is calculated on a smaller amount. In total it is only €$512.20$.
:::

**5. The amortisation schedule.** A table that shows for each year how the annuity payment is split and how much debt remains is an **amortisation schedule**. In each row:

- interest on the debt at the start of the year: $o_k = D_{k-1} \cdot \frac{p}{100}$,
- **principal repayment** (the part of the annuity payment that reduces the debt): $R_k = a - o_k$,
- new remaining debt: $D_k = D_{k-1} - R_k$.

For the telescope ($a = 1128.05$ euros every year, amounts in euros), the row for year $k$ contains the interest $o_k$, the principal repayment $R_k$ and the remaining debt $D_k$:

| $k$ | $o_k$ | $R_k$ | $D_k$ |
|---|---|---|---|
| 0 | – | – | 4000.00 |
| 1 | 200.00 | 928.05 | 3071.95 |
| 2 | 153.60 | 974.45 | 2097.50 |
| 3 | 104.88 | 1023.17 | 1074.33 |
| 4 | 53.72 | 1074.33 | 0.00 |

The interest falls and the principal repayments grow. Each principal repayment is larger than the previous one by a factor of $r$: $928.05 \cdot 1.05 = 974.4525$. The sum of the principal repayments is exactly the loan: $928.05 + 974.45 + 1023.17 + 1074.33 = 4000$. The last principal repayment equals the debt remaining before the last year, so the schedule closes with $0$.

Because we round amounts to the nearest cent, the last annuity payment sometimes differs by a cent or two; in that case we adjust the last row so that $D_n = 0$.

The same principle holds for saving: someone who pays in $a$ at the end of each year has $a \cdot \frac{r^n - 1}{r - 1}$ after $n$ years, which is the right-hand side of the equation above.

## Rešeni primeri

### Example 1 (easier): an annuity payment for watching an eclipse

A family takes out a loan of €$2700$ for a trip to see a total solar eclipse. They repay it in three equal annual annuity payments; they make the first one a year after taking out the loan. The annual interest rate is $4\,\%$, compounded annually. How much is the annuity payment?

**Podatki:** $G_0 = 2700$ euros, $p = 4\,\%$, $n = 3$ years, annuity payments at the end of the year
**Iščemo:** the annuity payment $a$

:::formula
$a = G_0 \cdot \dfrac{r^n (r - 1)}{r^n - 1}$, where $r = 1 + \dfrac{p}{100}$
:::

**Rešitev:**

1. Interest factor: $r = 1 + \dfrac{4}{100} = 1.04$.
2. Power: $1.04^3 = 1.124864$. We do not round, because the error would grow in the next step.
3. We substitute: $a = 2700 \cdot \dfrac{1.124864 \cdot 0.04}{0.124864} \approx 972.94$.
4. Does it make sense? All three annuity payments together are $3 \cdot 972.94 = 2918.82$ euros, a little more than the loan; the difference is the interest.
5. Answer: the annuity payment is €$972.94$.

### Example 2: an amortisation schedule

Draw up an amortisation schedule for the loan in Example 1. Round the amounts to the nearest cent.

**Podatki:** $G_0 = 2700$ euros, $p = 4\,\%$, $n = 3$, $a = 972.94$ euros
**Iščemo:** the interest $o_k$, the principal repayments $R_k$ and the remaining debts $D_k$ for $k = 1, 2, 3$

:::formula
$o_k = D_{k-1} \cdot \dfrac{p}{100}$, $R_k = a - o_k$, $D_k = D_{k-1} - R_k$
:::

**Rešitev:**

1. First year: $o_1 = 2700 \cdot 0.04 = 108$, $R_1 = 972.94 - 108 = 864.94$, $D_1 = 2700 - 864.94 = 1835.06$.
2. Second year: $o_2 = 1835.06 \cdot 0.04 \approx 73.40$, $R_2 = 972.94 - 73.40 = 899.54$, $D_2 = 1835.06 - 899.54 = 935.52$.
3. Third year: $o_3 = 935.52 \cdot 0.04 \approx 37.42$, $R_3 = 972.94 - 37.42 = 935.52$. This is exactly $D_2$, so $D_3 = 0$.
4. Check: the principal repayments add up to the loan, $864.94 + 899.54 + 935.52 = 2700$; the interest $108 + 73.40 + 37.42 = 218.82$ agrees with Example 1, where $2918.82 - 2700 = 218.82$.

5. Answer: the schedule is in the table below (the rows are for the years $k = 1$, $2$ and $3$ in order); after three years the debt closes at exactly $0$.

| $o_k$ | $R_k$ | $D_k$ |
|---|---|---|
| 108.00 | 864.94 | 1835.06 |
| 73.40 | 899.54 | 935.52 |
| 37.42 | 935.52 | 0.00 |

### Example 3 (harder): how much can the society borrow

An astronomical society can set aside at most €$1500$ a year for repayments, five years in a row, each time at the end of the year. The bank charges $6\,\%$ annual interest. A telescope with a dome costs €$6500$. What is the largest loan the society can take out, and how much must it add from its own funds?

**Podatki:** $a = 1500$ euros, $n = 5$, $p = 6\,\%$, price $C = 6500$ euros
**Iščemo:** the largest loan $G_0$ and the society's own share $C - G_0$

:::formula
Equivalence of capital on the day the loan is taken out: $G_0 = a \cdot \dfrac{r^n - 1}{r^n (r - 1)}$
:::

**Rešitev:**

1. The interest factor is $r = 1.06$; its fifth power is $1.06^5 = 1.3382255776$.
2. We convert the annuity payments to the day the loan is taken out, because that is where the loan stands: $G_0 = 1500 \cdot \dfrac{0.3382255776}{1.3382255776 \cdot 0.06} \approx 6318.55$.
3. Own share: $6500 - 6318.55 = 181.45$.
4. Does it make sense? The annuity payments together give $5 \cdot 1500 = 7500$ euros, which is more than €$6318.55$; the difference is the interest.
5. Answer: the society can borrow at most €$6318.55$ and must add €$181.45$ from its own funds.

### Example 4: your turn – the rest all at once

A youth centre has taken out a loan of €$3200$ for a portable planetarium, for five years at $6\,\%$ annual interest; the annuity payment is €$759.67$. After three annuity payments it wants to repay the remaining debt all at once. How much must it pay?

**Podatki:** $G_0 = 3200$ euros, $p = 6\,\%$, $n = 5$, $a = 759.67$ euros, $3$ annuity payments have been made
**Iščemo:** the remaining debt $D_3$

:::formula
$D_k = G_0 r^k - a \cdot \dfrac{r^k - 1}{r - 1}$
:::

**Rešitev:**

1. The interest factor is $r = 1.06$; three years of interest give $1.06^3 = 1.191016$.
2. The loan, converted to the end of year 3: $3200 \cdot 1.191016 = 3811.2512$.
3. The three annuity payments made, at the same moment: $759.67 \cdot \dfrac{0.191016}{0.06} \approx 2418.4854$.
4. Calculate $D_3$ yourself. Then check it in another way: convert the remaining two annuity payments to the end of year 3.

:::premisli
What is $D_3$, and what does the check give?
---
$D_3 = 3811.2512 - 2418.4854 \approx 1392.77$ euros. Check: $\dfrac{759.67}{1.06} + \dfrac{759.67}{1.06^2} \approx 716.67 + 676.10 = 1392.77$ euros. Both ways give the same, as the principle of equivalence of capital requires.
:::

## Pogoste napake

- **Interest on the whole loan in every year.** Anyone who calculates $4000 \cdot 0.05 \cdot 4 = 800$ euros is thinking of simple interest and forgets that the debt shrinks every year. Calculate the interest each year on the remaining debt $D_{k-1}$.
- **The annuity payment as a quarter of the loan plus interest.** $\frac{4000}{4} + 200 = 1200$ euros is the first instalment with equal *principal repayments* (each year you repay an equal part of the debt, here €$1000$, plus interest), where the instalments fall from year to year. With annuity payments the instalments are equal and the principal repayments grow; you get the annuity payment from the equation of equivalence.
- **Adding amounts from different years.** It is not right to compare three instalments of €$1100$ with €$3000$ now, because they are paid later. First convert everything to the same moment, and only then add and compare.
- **Rounding too early.** With $1.05^4 \approx 1.22$ you get $a \approx 1109.09$ euros instead of €$1128.05$. Keep powers and intermediate results unrounded, and round to the nearest cent only the amounts in the schedule.

## Povzetek

- **Capital** is an amount at a chosen moment.
- We convert it forwards with $\cdot r^k$ and back with $: r^k$, where $r = 1 + \frac{p}{100}$.
- **The principle of equivalence of capital**: payments are equivalent if their values at the same moment are equal.

The **annuity payment** $a$ is an equal instalment at the end of each period (for $p > 0$, that is $r > 1$):

$$G_0 r^n = a \cdot \frac{r^n - 1}{r - 1}$$

$$a = G_0 \cdot \frac{r^n (r - 1)}{r^n - 1}$$

**Remaining debt** after $k$ periods:

$$D_k = G_0 r^k - a \cdot \frac{r^k - 1}{r - 1}$$

**Amortisation schedule**, row $k$:

- interest $o_k = D_{k-1} \cdot \frac{p}{100}$,
- principal repayment $R_k = a - o_k$,
- remaining debt $D_k = D_{k-1} - R_k$.
- The last row closes with $D_n = 0$.
- The interest falls, the principal repayments grow by a factor of $r$.
- The sum of the principal repayments is the loan.

## Ponovitev

**Formule**
- $r = 1 + \frac{p}{100}$ (learn by heart)
- $a = G_0 \cdot \frac{r^n (r - 1)}{r^n - 1}$ (learn by heart)
- $D_k = G_0 r^k - a \cdot \frac{r^k - 1}{r - 1}$ (learn by heart)
- $o_k = D_{k-1} \cdot \frac{p}{100}$, $R_k = a - o_k$ (learn by heart)
- $D_k = D_{k-1} - R_k$ (learn by heart)

**Postopek**
1. Calculate $r$ from $p$ and find the number of periods $n$.
2. Convert all the payments to the same moment and write the equation of equivalence.
3. Use it to calculate the annuity payment $a$.
4. In the schedule calculate $o_k$ for each year, then $R_k$ and $D_k$.
5. Check: the last row gives $D_n = 0$, and the sum of the principal repayments is the loan.

**Pazi na**
- Calculate the interest each year on the remaining debt $D_{k-1}$, not on the whole loan.
- With annuity payments the instalments are equal and the principal repayments grow: do not divide the loan by $n$.
- Do not round too early: round to the nearest cent only the amounts in the schedule.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

We are paying off a loan with annual annuity payments of €$3630$ at an annual interest rate of $10\,\%$. After the 4th annuity payment the remaining debt is €$6300$. Calculate the interest and the principal repayment in year 5 and the remaining debt after year 5.

**Rešitev:**

1. The interest in year 5 is calculated on the debt at the start of the year: $o_5 = 6300 \cdot \dfrac{10}{100} = 630$, that is €$630$.
2. Principal repayment: $R_5 = a - o_5 = 3630 - 630 = 3000$, that is €$3000$.
3. Remaining debt: $D_5 = D_4 - R_5 = 6300 - 3000 = 3300$, that is €$3300$.
4. Check: in year 6 the interest is $3300 \cdot 0.1 = 330$ euros, and the principal repayment $3630 - 330 = 3300$ euros is exactly the remaining debt, so the debt closes with the 6th annuity payment.
5. Answer: in year 5 the interest is €$630$ and the principal repayment €$3000$; after year 5, €$3300$ of debt remains.

**Točkovanje:** 1 mark for the interest $o_5 = 630$ euros, 1 mark for the principal repayment $R_5 = 3000$ euros, 1 mark for the remaining debt $D_5 = 3300$ euros.

### Question 2: shorter structured question, 7 marks, Paper 2 (with a calculator)

We are paying off a loan of €$15\,000$ with five equal annual annuity payments; we make the first one a year after taking out the loan. The annual interest rate is $4.5\,\%$, compounded annually. Round the amounts to the nearest cent.

a) Calculate the annuity payment. (2 marks)
b) Draw up the first two rows of the amortisation schedule: the interest, the principal repayment and the remaining debt for years 1 and 2. (3 marks)
c) The bank also offers a deferral: we make the first of the five equal annuity payments only two years after taking out the loan, and then one every year. How much would the annuity payment be then? Justify your answer with the principle of equivalence of capital. (2 marks)

**Rešitev:**

1. a) The interest factor is $r = 1.045$, the power $r^5 = 1.045^5 \approx 1.24618194$ (we do not round to only a few decimal places).
2. a) $a = 15\,000 \cdot \dfrac{1.24618194 \cdot 0.045}{0.24618194} \approx 3416.87$, that is €$3416.87$.
3. b) Year 1: $o_1 = 15\,000 \cdot 0.045 = 675$; $R_1 = 3416.87 - 675 = 2741.87$; $D_1 = 15\,000 - 2741.87 = 12\,258.13$.
4. b) Year 2: $o_2 = 12\,258.13 \cdot 0.045 \approx 551.62$; $R_2 = 3416.87 - 551.62 = 2865.25$; $D_2 = 12\,258.13 - 2865.25 = 9392.88$.

The first two years of the schedule (here each year is one column; at the start $D_0 = 15\,000$ euros):

| | year 1 | year 2 |
|---|---|---|
| $o_k$ | 675.00 | 551.62 |
| $R_k$ | 2741.87 | 2865.25 |
| $D_k$ | 12 258.13 | 9392.88 |

5. c) Until the end of year 1 the loan only earns interest and grows to $15\,000 \cdot 1.045 = 15\,675$ euros. From that moment on the situation is the same as for a loan of €$15\,675$ with five annuity payments that start a year later.
6. c) By the principle of equivalence of capital $a' = 15\,675 \cdot \dfrac{1.24618194 \cdot 0.045}{0.24618194} \approx 3570.63$, that is €$3570.63$ (this is $a \cdot 1.045$).
7. Answer: a) the annuity payment is €$3416.87$; b) the schedule is in the table; c) with the deferral the annuity payment would be €$3570.63$.

**Točkovanje:** a) 1 mark for a correctly set up formula or equation of equivalence and 1 mark for €$3416.87$; b) 1 mark for the row for year 1 (€$675$, €$2741.87$, €$12\,258.13$), 1 mark for the interest $o_2 \approx 551.62$ euros and 1 mark for $R_2 = 2865.25$ euros and $D_2 = 9392.88$ euros, where we also accept values correctly calculated with a wrong annuity payment from part a; c) 1 mark for converting the loan to the end of year 1 (€$15\,675$) or an equivalent equation and 1 mark for €$3570.63$.

### Oral question 1

:::premisli
What does the principle of equivalence of capital say, and how do we convert an amount $k$ periods forwards or back in time?
---
We must not simply add or compare amounts paid at different moments, because in the meantime money earns interest. The principle of equivalence of capital says that payments are equivalent if their values, converted to the same moment, are equal. To go $k$ periods forwards we multiply the amount by $r^k$, and to go $k$ periods back we divide it by $r^k$, where $r = 1 + \frac{p}{100}$.
:::

### Oral question 2

:::premisli
Derive the formula for the annuity payment on a loan $G_0$ that we pay off with $n$ equal instalments at the end of each period, with interest factor $r$.
---
We convert all the amounts to the end of period $n$, when the loan is worth $G_0 r^n$. The first instalment earns interest for another $n - 1$ periods, the second for $n - 2$ and so on, and the last for none, so the value of all the instalments is $a\,(r^{n-1} + \dots + r + 1)$. This is the sum of the first $n$ terms of a geometric sequence with first term $1$ and common ratio $r$, that is $a \cdot \frac{r^n - 1}{r - 1}$. By the principle of equivalence of capital $G_0 r^n = a \cdot \frac{r^n - 1}{r - 1}$, which gives $a = G_0 \cdot \frac{r^n (r - 1)}{r^n - 1}$.
:::

### Oral question 3

:::premisli
Prove that when paying off with equal annuity payments each principal repayment is $r$ times the previous one.
---
The principal repayment in period $k$ is $R_k = a - o_k$, and the interest is $o_k = D_{k-1} \cdot \frac{p}{100} = D_{k-1}\,(r - 1)$. Since the annuity payment is always the same, $R_{k+1} - R_k = o_k - o_{k+1} = (D_{k-1} - D_k)(r - 1)$. The difference of consecutive remaining debts $D_{k-1} - D_k$ is exactly the principal repayment $R_k$, so $R_{k+1} - R_k = R_k\,(r - 1)$. From this it follows that $R_{k+1} = R_k \cdot r$, so the principal repayments grow as a geometric sequence with common ratio $r$.
:::

## Drugače: Korak za korakom s številkami

A recipe for every question with annuity payments, shown on the telescope loan (€$4000$, $5\,\%$, $4$ years):

1. Write down $r$ and $n$: $r = 1.05$, $n = 4$.
2. Calculate $r^n$ and do not round it: $1.21550625$.
3. Choose the moment of comparison. The end of the last year: the loan is worth $4000 \cdot 1.21550625 = 4862.025$ euros.
4. The value of the instalments at the same moment: $a \cdot \frac{0.21550625}{0.05} = 4.310125\,a$.
5. Set them equal and divide: $a = \frac{4862.025}{4.310125} \approx 1128.05$ euros.
6. The schedule row by row: interest on the debt, the principal repayment is the annuity payment minus the interest, reduce the debt by the principal repayment.
7. Check: the sum of the principal repayments must give €$4000$, and the last remaining debt $0$.

## Drugače: Kot zgodba

Maja is the treasurer of the astronomy club. Every December she goes to the bank. The clerk first takes the debt and “inflates” it by $5\,\%$: this is the interest for the year that is ending. Only then does Maja put down €$1128.05$.

The first December inflates the €$4000$ by €$200$. Of Maja's money, $200$ goes on interest, and the remaining €$928.05$ really does reduce the debt. The next year the debt is smaller, it inflates less, and more of the same amount from Maja goes towards the debt. So the debt melts faster and faster, until it disappears after the fourth December.

When the president of the club asks her why they cannot simply add up all the payments, Maja answers as an astronomer: “We compare the light of stars only once we have converted it to the same distance. We compare money only once we have converted it to the same day.”

## Preveri se

? What does the principle of equivalence of capital say?
- Payments are equivalent if the sum of their amounts is the same.
~ That would be so only without interest. An amount paid later is worth less today, so we first convert the amounts to the same moment.
+ Payments are equivalent if their values, converted to the same moment, are equal.
- The annuity payment equals the loan divided by the number of years.
~ That is only the principal repayment when the principal repayments are equal. The annuity payment also contains interest, and we get it from the equation of equivalence.
> We compare amounts from different years only once we have converted them to the same moment with $r^k$.

? With equal annuity payments, why does the principal repayment grow from year to year?
- Because the bank raises the interest rate every year.
~ The interest rate is the same all the time ($p$ does not change). What changes is the debt on which we calculate the interest.
+ Because the debt is shrinking, the interest is smaller every year, so more of the same annuity payment is left for the principal repayment.
- Because the annuity payment increases by the interest every year.
~ The annuity payment is the same in all years; that is its definition. Only its split into interest and principal repayment changes.
> $R_k = a - o_k$: $a$ is constant, $o_k$ falls together with the debt, so $R_k$ grows (by a factor of $r$).

? We are paying off a loan of €$6000$ with five equal annual annuity payments at $6\,\%$ annual interest. The columns show the remaining debt at the end of each year; year 0 is the day the loan is taken out. Read the debt remaining after year 2 to the nearest €$100$ and estimate the interest we pay in year 3.
:::risba stolpci
opis: A column chart “Remaining debt at the end of the year”. Vertical axis from 0 to €6000 in steps of 1000. Year 0: 6000, year 1: 4936, year 2: 3807, year 3: 2611, year 4: 1344, year 5: 0. The columns fall faster and faster.
podnapis: Remaining debt at the end of the year
os: remaining debt (€)
korak: 1000
stolpec: 0 | 6000
stolpec: 1 | 4936
stolpec: 2 | 3807
stolpec: 3 | 2611
stolpec: 4 | 1344
stolpec: 5 | 0
:::
= 228 € | 8
~ 360 | That is the interest for year 1, on the whole €$6000$. In year 3 the interest is on the debt after year 2.
~ 296 | That is the interest for year 2, on the debt after year 1. For year 3 take column “2”.
> After year 2 approximately €$3800$ remains (exactly €$3807.38$), and the interest for year 3 is $3800 \cdot 0.06 = 228$ euros (exactly €$228.44$).

? (no calculator) We repay a loan with two annual annuity payments of €$1210$; we make the first one a year after taking out the loan. The annual interest rate is $10\,\%$. How much was the loan, in euros?
= 2100 € | 0
~ 2420 | You only added the instalments. They are paid later, so convert them back to the day the loan was taken out.
~ 2200 | You divided both instalments by $1.1$. The second is paid two years after taking out the loan, so divide it by $1.1^2 = 1.21$.
~ 2000 | You divided both instalments by $1.21$. The first is paid after one year, so divide it only by $1.1$.
> $\frac{1210}{1.1} + \frac{1210}{1.21} = 1100 + 1000 = 2100$ €.

? A shop lets you pay for a telescope in two ways: A) €$3000$ now or B) three instalments of €$1100$, each at the end of a year. You could put your savings in a fixed-term deposit at $5\,\%$ annual interest. Which way is better value?
- A, because €$3000$ is less than $3 \cdot 1100 = 3300$ euros.
~ You added amounts from different years. The instalments are paid later, and in the meantime money in the bank earns interest; compare values on the same day.
+ B, because on the day of purchase the instalments are worth approximately €$2995.57$, which is less than €$3000$.
- Both are the same, because the €$300$ difference exactly covers the interest.
~ That is a guess. On the day of purchase the instalments are worth €$2995.57$, which is not exactly €$3000$.
> $\frac{1100}{1.05} + \frac{1100}{1.05^2} + \frac{1100}{1.05^3} \approx 2995.57$ $< 3000$ euros; the difference is small, but B is better value.

<<RACUN
vrednost: 4000*1.05^4-1100*(1.05^4-1)/0.05 | 120.89
vrednost: 4000*1.05^4-1150*(1.05^4-1)/0.05 | -94.62
vrednost: 4000*1.05^4*0.05/(1.05^4-1) | 1128.05
vrednost: 4*1128.05-4000 | 512.2
vrednost: 928.05+974.45+1023.17+1074.33 | 4000
vrednost: 2700*1.04^3*0.04/(1.04^3-1) | 972.94
vrednost: 1835.06*0.04 | 73.40
vrednost: 935.52*0.04 | 37.42
vrednost: 864.94+899.54+935.52 | 2700
vrednost: 1500*(1.06^5-1)/(1.06^5*0.06) | 6318.55
vrednost: 6500-6318.55 | 181.45
vrednost: 3200*1.06^3-759.67*(1.06^3-1)/0.06 | 1392.77
vrednost: 759.67/1.06+759.67/1.06^2 | 1392.77
vrednost: 3807.38*0.06 | 228.44
vrednost: 1210/1.1+1210/1.21 | 2100
vrednost: 1100/1.05+1100/1.05^2+1100/1.05^3 | 2995.57
vrednost: 4000*1.22*0.05/0.22 | 1109.09
vrednost: 6300*10/100 | 630
vrednost: 3630-630 | 3000
vrednost: 6300-3000 | 3300
vrednost: 3300*1.1 | 3630
vrednost: 1.045^5 | 1.24618194
vrednost: 15000*1.045^5*0.045/(1.045^5-1) | 3416.87
vrednost: 3416.87-675 | 2741.87
vrednost: 15000-2741.87 | 12258.13
vrednost: 12258.13*0.045 | 551.62
vrednost: 3416.87-551.62 | 2865.25
vrednost: 12258.13-2865.25 | 9392.88
vrednost: 15000*1.045 | 15675.0
vrednost: 15675*1.045^5*0.045/(1.045^5-1) | 3570.63
>>

:::simboli
G_0 | loan (capital on the day it is taken out) | | €
r | interest factor | r = 1 + \frac{p}{100} | –
p | annual interest rate | | \% | in per cent
n | number of periods (years) | | –
a | annuity payment | a = G_0 \cdot \frac{r^n (r - 1)}{r^n - 1} | € | an equal instalment at the end of each period
D_k, D_n | remaining debt after $k$ and $n$ periods respectively | D_k = G_0 r^k - a \cdot \frac{r^k - 1}{r - 1} | €
D_1, D_2, D_3 | remaining debt after years 1, 2 and 3 | | €
D_{k-1} | remaining debt at the start of year $k$ | | €
o_k | interest in year $k$ | o_k = D_{k-1} \cdot \frac{p}{100} | €
R_k | principal repayment in year $k$ | R_k = a - o_k | € | the part of the annuity payment that reduces the debt
k | number of the year | | –
C | price of the telescope | | €
:::
