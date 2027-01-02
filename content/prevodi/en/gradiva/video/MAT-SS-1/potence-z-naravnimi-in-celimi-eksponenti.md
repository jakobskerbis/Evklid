---
izvirnik: 669a9eb9d229
naslov: Potenca z eksponentom nič in negativnim eksponentom
simulacija: potence
moznosti: {"mode": "cela"}
trajanje: 1:34
avtor: AI
stanje: pregledano
---

## 0:00

The power $2^4$ is the product of four factors $2$: $2^4 = 2 \cdot 2 \cdot 2 \cdot 2 = 16$. The bars show the powers of $2$, and each next one to the right is twice as large.

- set: base = 2
- set: exponent = 4

## 0:13

Go to the left: for the exponent $2$ we have $2^2 = 4$. Each step to the left decreases the exponent by $1$ and means dividing by $2$: $16 : 2 : 2 = 4$.

- set: exponent = 2

## 0:26

Keep dividing: $4 : 2 = 2 = 2^1$ and $2 : 2 = 1$. That is why $2^0 = 1$: you do not get this by multiplying factors, but from the pattern of division.

- set: exponent = 0

## 0:39

One more step to the left: $1 : 2 = \dfrac{1}{2}$, so $2^{-1} = \dfrac{1}{2}$. A negative exponent means the reciprocal, not a negative number.

- set: exponent = -1

## 0:52

For the exponent $-3$ we have $2^{-3} = \dfrac{1}{2^3} = \dfrac{1}{8}$. Notice that $2^{-3}$ is the reciprocal of the power $2^3 = 8$.

- set: exponent = -3

## 1:05

Change the base to $3$: now each step to the left is division by $3$. The same idea gives $3^{-3} = \dfrac{1}{3^3} = \dfrac{1}{27}$.

- set: base = 3

## 1:18

Rule: a step to the left is $a^n : a = a^{n-1}$, so for $a \neq 0$ we have $a^0 = 1$ and $a^{-n} = \dfrac{1}{a^n}$. A negative exponent gives the reciprocal.
