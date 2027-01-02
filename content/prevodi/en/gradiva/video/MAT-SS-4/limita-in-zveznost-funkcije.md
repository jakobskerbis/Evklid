---
izvirnik: 3c9bd089859d
naslov: Leva in desna limita
simulacija: graf
moznosti: {"preset": "limita"}
trajanje: 1:36
avtor: AI
stanje: pregledano
---

## 0:00

The function $f(x) = \dfrac{x^2 - 1}{x - 1}$ is not defined at $x = 1$, so its graph has a hole there. The orange point shows $f(1 - h)$ to the left of $1$, the turquoise one $f(1 + h)$ to the right: for $h = 0.5$ these are $1.5$ and $2.5$.

- set: function = hole
- set: distance h = 0.5

## 0:14

Let's reduce $h$ to $0.1$. From the left we get $1.9$, from the right $2.1$. Watch how the points approach the hole from both sides.

- set: distance h = 0.1

## 0:26

For $h = 0.001$ the values are $1.999$ and $2.001$. The left-hand and right-hand limits are $2$, so $\lim\limits_{x \to 1} f(x) = 2$, even though $f(1)$ does not exist.

- set: distance h = 0.001

## 0:40

Now a function with a jump at $x = 1$. From the left the values approach $1$, from the right $2$. The left-hand and right-hand limits are different, so the limit at $x = 1$ does not exist and the function is not continuous there.

- set: function = jump

## 0:54

For $f(x) = \dfrac{1}{(x - 1)^2}$ the values on both sides grow beyond all bounds: for $h = 0.001$ they are already $1\,000\,000$. The function has a pole at $x = 1$, and there is no finite limit there.

- set: function = pole

## 1:08

And now $f(x) = \dfrac{\sin x}{x}$, which is not defined at $x = 0$. For $h = 0.1$ we get $0.9983$ from both sides, and for smaller $h$ the table below the graph already shows, rounded, $1$. That is why $\lim\limits_{x \to 0} \dfrac{\sin x}{x} = 1$.

- set: function = sinx

## 1:22

Rule: $\lim\limits_{x \to a} f(x)$ exists when the left-hand and right-hand limits are equal; the value $f(a)$ does not matter here. The function is continuous at $a$ if $f(a)$ exists and is equal to the limit.
