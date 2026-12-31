---
izvirnik: d68a9b1ad575
naslov: Kvadratno neenačbo rešiš z grafom
simulacija: graf
moznosti: {"preset": "kvadratna-neenacba"}
trajanje: 1:30
avtor: AI
stanje: pregledano
---

## 0:00

We are solving $x^2 - x - 2 > 0$. The zeros of the parabola are $-1$ and $2$. Look at the orange part of the $x$-axis: these are the $x$ for which the graph is above the axis: $x \in (-\infty, -1) \cup (2, \infty)$.

- set: sign = >
- set: a = 1
- set: b = -1
- set: c = -2

## 0:14

Change the inequality sign to $\ge$. The zeros now belong to the solution (the circles on the axis are filled), so we write them with square brackets: $x \in (-\infty, -1] \cup [2, \infty)$.

- set: sign = ≥

## 0:26

For $x^2 - x - 2 < 0$ we look for where the graph is below the $x$-axis. This is between the zeros: $x \in (-1, 2)$.

- set: sign = <

## 0:38

We multiply the inequality $x^2 - x - 2 < 0$ by $-1$ and reverse the inequality sign: $-x^2 + x + 2 > 0$. The parabola now opens downwards, but the solution is still $(-1, 2)$.

- set: a = -1
- set: b = 1
- set: c = 2
- set: sign = >

## 0:52

For $x^2 - x + 2 > 0$ the parabola does not cross the $x$-axis and is above it all the time. So every real number solves the inequality: $x \in \mathbb{R}$.

- set: a = 1
- set: b = -1

## 1:04

For $x^2 - x + 2 < 0$ the graph is nowhere below the $x$-axis, so the inequality has no solution.

- set: sign = <

## 1:16

Rule: find the zeros and sketch the parabola. For $> 0$ read off where the graph is above the $x$-axis, for $< 0$ where it is below it. For $\ge$ and $\le$ include the zeros with a square bracket.
