---
izvirnik: 4a52ccdbc5d6
naslov: Kupiti zdaj na kredit ali varčevati?
cas: 1 teden
avtor: AI
stanje: pregledano
---

## Challenge

You want something that costs a few hundred or a few thousand euros: a computer, a scooter, a driving licence or a trip after the Matura. How many euros more do you pay if you buy it straight away with a loan or in instalments, and how many months would you have to save the same monthly amount to pay in cash?

## You need

- an online offer for the thing you have chosen, with its price
- an online offer of a loan, a purchase in instalments or a lease (an illustrative calculation from a bank, shop or dealer)
- an online savings offer with an annual interest rate (a savings account or a fixed-term deposit)
- a spreadsheet (Excel or Google Sheets) or a calculator

## Steps

1. Choose a thing, write down its price $C$ and the web address of the offer.
2. Find an offer of a loan or a purchase in instalments for the amount $C$. Do not enter personal data (EMŠO, the Slovenian personal identification number, address, telephone number) into the illustrative calculation, because you are not really taking out a loan. Write down the number of instalments $n$, the monthly instalment $a$, the approval costs and other costs, and the total amount that you pay according to the offer.
3. Calculate how much you pay altogether: $n \cdot a$, to which you add all the costs. Compare the result with the total amount in the offer. How many euros do you overpay, and what percentage of the price $C$ is that?
4. Find a savings offer and write down the annual interest rate $p$. Assume that at the end of every month you pay in the amount $a$ (equal to the loan instalment) and that the bank adds interest monthly at the relative interest rate $\frac{p}{12}$. The monthly interest factor is therefore $r = 1 + \frac{p}{1200}$.
5. In the spreadsheet, calculate the balance after every month: new balance $=$ previous balance $\cdot\, r + a$ (you start at $0\,\text{€}$). Find the first month $m$ in which the balance reaches the price $C$.
6. Check the balance after $m$ months with the sum of a geometric sequence too: $S_m = a \cdot \dfrac{r^m - 1}{r - 1}$ (the common ratio of the sequence is $r$). To check the spreadsheet: for $a = 100\,\text{€}$, $p = 2$ and $24$ months you get about $2446.57\,\text{€}$. How much did you pay in yourself ($m \cdot a$) and how much did the interest bring you?
7. While you are saving, the price can go up. On the website of the Statistical Office of the Republic of Slovenia (stat.si), find the latest annual inflation $i$ (the rise in prices as a percentage) and estimate the price in $k$ years: $C_k = C \cdot \left(1 + \frac{i}{100}\right)^k$. For $k$ take the saving time in years, $k = \frac{m}{12}$. Is the balance in the account still enough? If not, add a column to the spreadsheet with the price after every month, $C \cdot \left(1 + \frac{i}{100}\right)^{\frac{m}{12}}$, and find the first month in which the balance reaches the price.
8. Compare the two paths: how much the thing costs with a loan and how much with saving, and how many months earlier you have it if you take the loan.

## What you hand in

A one-page report: the data of all three offers with sources, a table of the savings account balance by month, a comparison (how much you pay with a loan, how much with saving, the difference in euros and months) and your decision with reasons.

## Criteria

- The price, the loan and the savings are from real offers with the source given; all amounts have units.
- The total amount of the loan and the overpayment (in euros and as a percentage of the price) are correctly calculated.
- The savings balance is calculated with the monthly interest factor $r = 1 + \frac{p}{1200}$, not with $1 + \frac{p}{100}$, and checked with the formula for the sum of a geometric sequence.
- The rise in the price is calculated with compound interest, not with $k$ times the percentage.
- The decision is supported with numbers (the difference in euros and in time), not just with an opinion.
