---
izvirnik: 7f7ddeb51873
avtor: AI
stanje: osnutek
---
- Remaining debt
  - every year $D_k = D_{k-1} \cdot r - a$
  - guessing the instalment leaves a debt or an overpayment
- Equivalence of capital
  - compare amounts at the same moment
  - forwards $\cdot r^k$, backwards $: r^k$
  - mistake: adding amounts from different years
- Annuity payment
  - $a = G_0 \cdot \frac{r^n (r - 1)}{r^n - 1}$
  - €$4000$, $5\,\%$, $4$ years: $a \approx 1128.05$ euros
  - do not round $r^n$ too early
- Amortisation schedule
  - interest $o_k = D_{k-1} \cdot \frac{p}{100}$
  - principal repayment $R_k = a - o_k$
  - last row: $D_n = 0$
- Course of the repayment
  - interest falls, principal repayments grow
  - the principal repayments add up to the loan
- The rest all at once
  - $D_k = G_0 r^k - a \cdot \frac{r^k - 1}{r - 1}$
  - check: the remaining annuity payments, discounted back
