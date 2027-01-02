---
izvirnik: 746c25ccf1cb
naslov: Delno korenjenje na kvadratih
simulacija: koren
trajanje: 1:34
avtor: AI
stanje: pregledano
---

## 0:00

A square with area $16$ has side $\sqrt{16} = 4$, because $4^2 = 16$. The number $16$ is a perfect square.

- set: area = 16

## 0:12

Increase the area to $20$. The side $\sqrt{20}$ lies between $4$ and $5$, because $16 < 20 < 25$. Below the square it says $\sqrt{20} \approx 4.472$.

- set: area = 20

## 0:25

Decrease the area to $5$: the side $\sqrt{5} \approx 2.236$ is exactly half of $4.472$. Because $20 = 4 \cdot 5$, we have $\sqrt{20} = \sqrt{4} \cdot \sqrt{5} = 2\sqrt{5}$.

- set: area = 5

## 0:39

For the area $45$ the side is $\sqrt{45} \approx 6.708 = 3 \cdot 2.236$. From $45 = 9 \cdot 5$ you take out the perfect square $9$: $\sqrt{45} = 3\sqrt{5}$.

- set: area = 45

## 0:53

The roots $2\sqrt{5}$ and $3\sqrt{5}$ are like roots, so we add them: $2\sqrt{5} + 3\sqrt{5} = 5\sqrt{5} = \sqrt{125}$. Indeed $4.472 + 6.708 = 11.18$, as it says below the square.

- set: area = 125

## 1:07

Careful: $\sqrt{20 + 45} = \sqrt{65} \approx 8.062$, which is not $11.18$. The root of a sum is not equal to the sum of the roots.

- set: area = 65

## 1:20

Rule: for $a, b \ge 0$ we have $\sqrt{ab} = \sqrt{a}\sqrt{b}$, so we take the largest perfect square out of the root, for example $\sqrt{20} = 2\sqrt{5}$. We add only like roots, since $\sqrt{a + b} \ne \sqrt{a} + \sqrt{b}$.
