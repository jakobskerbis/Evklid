---
izvirnik: 8f2b533d8932
naslov: Ulomek v eksponentu je koren
simulacija: graf
moznosti: {"preset": "potencna"}
trajanje: 1:33
avtor: AI
stanje: pregledano
---

## 0:00

The function $f(x) = x^{\frac{1}{2}}$ is the same as $\sqrt{x}$: the denominator $2$ is the degree of the root. The graph exists only for $x \ge 0$ and passes through the marked point $(1, 1)$.

- set: m (numerator) = 1
- set: n (denominator) = 2

## 0:13

Increase the denominator to $4$: now $x^{\frac{1}{4}} = \sqrt[4]{x}$. Notice that for $x > 1$ the graph is lower than before, but it still passes through $(1, 1)$.

- set: n (denominator) = 4

## 0:26

Increase the numerator to $2$: $x^{\frac{2}{4}} = \sqrt[4]{x^2}$. The graph is again the same as at the start, because $\frac{2}{4} = \frac{1}{2}$ and $\sqrt[4]{x^2} = \sqrt{x}$ for $x \ge 0$.

- set: m (numerator) = 2

## 0:40

Now $m = 3$ and $n = 2$: $x^{\frac{3}{2}} = \sqrt{x^3} = \left(\sqrt{x}\right)^3$; the numerator $3$ is the exponent of the power. The exponent is greater than $1$, so for $x > 1$ the graph rises quickly: at $x = 4$ it would already be $\left(\sqrt{4}\right)^3 = 8$, above the edge of the picture.

- set: m (numerator) = 3
- set: n (denominator) = 2

## 0:54

A negative numerator: $x^{-\frac{1}{2}} = \sqrt{x^{-1}} = \dfrac{1}{\sqrt{x}}$, which is the reciprocal of the root. Notice that the graph is now falling and is not defined at $x = 0$; it still passes through $(1, 1)$.

- set: m (numerator) = -1

## 1:08

Rule: for $a > 0$ we have $a^{\frac{m}{n}} = \sqrt[n]{a^m} = \left(\sqrt[n]{a}\right)^m$. The denominator is the degree of the root, the numerator is the exponent of the power, and a negative exponent means the reciprocal: $a^{-\frac{m}{n}} = \dfrac{1}{a^{\frac{m}{n}}}$.
