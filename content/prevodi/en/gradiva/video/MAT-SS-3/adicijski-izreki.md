---
izvirnik: 8031be1a538e
naslov: Sinus vsote ni vsota sinusov
simulacija: enotska
moznosti: {"mode": "adicija"}
trajanje: 1:32
avtor: AI
stanje: pregledano
---

## 0:00

On the circle there are the angles $\alpha = 40^\circ$ (orange arm) and $\beta = 30^\circ$, together $70^\circ$ up to the purple point. By the addition formula, $\sin(\alpha + \beta) = \sin\alpha\cos\beta + \cos\alpha\sin\beta \approx 0.94$.

- click: α + β
- set: α = 40
- set: β = 30

## 0:14

Check on the circle: the purple point $\alpha + \beta$ lies at the height $0.94$, which is $\sin 70^\circ$. The sum $\sin\alpha + \sin\beta \approx 1.143$, however, is greater than $1$, so it cannot be the sine of any angle at all.

## 0:28

Let's set $\alpha = 45^\circ$. From the known values for $45^\circ$ and $30^\circ$ we calculate $\sin 75^\circ \approx 0.707 \cdot 0.866 + 0.707 \cdot 0.5 \approx 0.966$.

- set: α = 45

## 0:42

Let's switch to the difference $\alpha - \beta = 15^\circ$. The formula for the sine of a difference has a minus, $\sin 15^\circ \approx 0.259$. With the cosine the sign is reversed: $\cos(\alpha - \beta) = \cos\alpha\cos\beta + \sin\alpha\sin\beta \approx 0.966$.

- click: α − β

## 0:56

Let's go back to the sum and also set $\beta = \alpha = 45^\circ$. We get the double angle: $\sin 90^\circ = 2\sin 45^\circ\cos 45^\circ = 1$, and $\cos 90^\circ$ is $0$.

- click: α + β
- set: β = 45

## 1:08

Look at the purple point: it lies at the height $1$, but $2\sin 45^\circ \approx 1.414$ is more than $1$. We double the angle, but the sine does not double.

## 1:20

Rule: $\sin(\alpha \pm \beta) = \sin\alpha\cos\beta \pm \cos\alpha\sin\beta$ and $\cos(\alpha \pm \beta) = \cos\alpha\cos\beta \mp \sin\alpha\sin\beta$. For $\beta = \alpha$ you get $\sin 2\alpha = 2\sin\alpha\cos\alpha$.
