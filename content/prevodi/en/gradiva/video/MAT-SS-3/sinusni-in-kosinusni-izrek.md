---
izvirnik: aeaaed0a494f
naslov: Dva izreka za vsak trikotnik
simulacija: trikotnik
moznosti: {"mode": "izreki"}
trajanje: 1:28
avtor: AI
stanje: pregledano
---

## 0:00

The triangle has $a = 6\,\text{cm}$, $b = 7\,\text{cm}$ and the angle between them $\gamma = 60^\circ$. The cosine rule: $c^2 = 6^2 + 7^2 - 2 \cdot 6 \cdot 7 \cdot \cos 60^\circ = 43$, so $c \approx 6.56\,\text{cm}$.

- set: triangle = acute-angled

## 0:16

Now you know the complete pair $c$ and $\gamma$. The ratio $\dfrac{c}{\sin\gamma} = \dfrac{6.56}{\sin 60^\circ} \approx 7.57$ is the same as in the first two lines below the picture, $\dfrac{a}{\sin\alpha}$ and $\dfrac{b}{\sin\beta}$. This is the sine rule, and the ratio is $2R$.

## 0:30

From the sine rule you get an angle: $\sin\alpha = \dfrac{6}{7.57} \approx 0.79$, so $\alpha \approx 52.4^\circ$. The other possibility, $127.6^\circ$, is ruled out, because together with $\gamma = 60^\circ$ it would be more than $180^\circ$.

## 0:44

For $a = 6\,\text{cm}$, $b = 8\,\text{cm}$ and $\gamma = 90^\circ$ we have $\cos\gamma = 0$, and Pythagoras' theorem is left: $c^2 = 6^2 + 8^2 = 100$, $c = 10\,\text{cm}$. All three ratios are $10$: the diameter of the circumscribed circle is the hypotenuse.

- set: triangle = right-angled

## 0:58

For $a = 4\,\text{cm}$, $b = 5\,\text{cm}$ and the obtuse angle $\gamma = 120^\circ$ we have $\cos\gamma = -0.5$, so $-2ab\cos\gamma = +20$: $c^2 = 4^2 + 5^2 + 20 = 61$ and $c \approx 7.81\,\text{cm}$. Notice: $c$ is the longest side, opposite the obtuse angle.

- set: triangle = obtuse-angled

## 1:12

Rule: use the sine rule $\dfrac{a}{\sin\alpha} = \dfrac{b}{\sin\beta} = \dfrac{c}{\sin\gamma} = 2R$ when you know a complete pair. Use the cosine rule $c^2 = a^2 + b^2 - 2ab\cos\gamma$ with three sides, or with two sides and the angle between them.
