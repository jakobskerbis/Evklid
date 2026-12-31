---
izvirnik: 7ab3c06db3fd
naslov: Relativna frekvenca in verjetnost
simulacija: verjetnost
trajanje: 1:25
avtor: AI
stanje: pregledano
---

## 0:00

We roll a die $10$ times. The bars are the relative frequencies, and the dashed line is the probability $P = \frac{1}{6} \approx 0.167$, the same for every number. Look how uneven the bars are.

- set: experiment = die
- click: Again
- click: 10

## 0:14

Let's add $100$ rolls, which makes $110$ altogether. Look at how much the bars still deviate from the dashed line.

- click: 100

## 0:28

Let's add another $3000$ rolls, which makes $3110$ altogether. The deviations are much smaller, and the bars almost sit on the line.

- click: 1000
- click: 1000
- click: 1000

## 0:42

Now we roll two dice and look at the sum. After $3000$ rolls the dashes form a little roof with its top at the sum $7$, and the bars follow them.

- set: experiment = two
- click: 1000
- click: 1000
- click: 1000

## 0:56

The two rolls are independent, so each pair, for example $1 + 6$, has the probability $\frac{1}{6} \cdot \frac{1}{6} = \frac{1}{36}$. The sum $7$ comes from $6$ pairs, so $P = \frac{6}{36} \approx 0.167$, the highest dash.

## 1:10

Rule: when we repeat an experiment many times, the relative frequency of an event gets close to its probability. With few trials the deviations are large.
