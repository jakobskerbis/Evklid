---
izvirnik: 251c3c8772a6
naslov: Navadno ali obrestno obrestovanje
simulacija: obresti
trajanje: 1:20
avtor: AI
stanje: pregledano
---

## 0:00

We deposit $1000\,\text{€}$ at $5\,\%$ annual interest. After one year the balance is $1050\,\text{€}$ with both kinds of interest.

- set: principal = 1000
- set: interest rate = 5
- set: interest credited = 1
- set: years = 1

## 0:12

After two years the balance is $1100\,\text{€}$ with simple interest and $1102.50\,\text{€}$ with compound interest. The difference $2.50\,\text{€}$ is the interest on the interest of the first year.

- set: years = 2

## 0:26

Look at $10$ years. The balance with simple interest (turquoise line) grows by the same $50\,\text{€}$ every year, the one with compound interest (orange curve) faster and faster: $1500\,\text{€}$ against $1628.89\,\text{€}$.

- set: years = 10

## 0:40

After $20$ years the balance is $2000\,\text{€}$ with simple interest and $2653.30\,\text{€}$ with compound interest. The difference has grown to $653.30\,\text{€}$. The purple dot on the orange curve shows when the principal doubles.

- set: years = 20

## 0:52

Let's double the interest rate to $10\,\%$. Simple interest gives $3000\,\text{€}$, compound interest $6727.50\,\text{€}$, more than twice as much.

- set: interest rate = 10

## 1:06

Rule: with simple interest, $G_n = G_0\left(1 + \frac{n \cdot p}{100}\right)$, the balances form an arithmetic sequence; with compound interest, $G_n = G_0 \cdot r^n$ with $r = 1 + \frac{p}{100}$, a geometric one.
