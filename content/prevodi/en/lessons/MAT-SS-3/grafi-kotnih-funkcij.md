---
izvirnik: fd0776090e6e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Open an audio oscilloscope app on your phone (phyphox, for example) and whistle. A wave is drawn on the screen. When you whistle louder, the wave is taller. When you whistle a higher note, the wave is denser: there are more waves in the same time.

**Prediction.** The graph $y = \sin x$ is such a wave. One of $y = 2\sin x$ and $y = \sin 2x$ describes a louder whistle, the other a higher note. Which is which? Write down your answer; you will check it in section 5.

You know from the previous lesson that the values of sine and cosine repeat after every full turn. Once you can stretch, compress and shift their wave, you can describe a sound or the pulsing of a light on your phone with a single formula.

## Razlaga

**1. From the circle to the graph.** The point $P$ moves around the unit circle. Its vertical coordinate is $\sin x$, where $x$ is the angle in radians. On the horizontal axis we plot the angle $x$, and on the vertical axis the height of the point. We now denote the angle by $x$, because we plot it on the $x$-axis; $x$ is therefore no longer the x-coordinate of the point $P$.

:::risba graf
opis: On the left is the unit circle with the point P at the angle x = 3π/4; the angle x is marked with an arc at the centre. The height of P above the horizontal diameter is sin x ≈ 0.71. A horizontal dashed line leads from P to the point (3π/4; 0.71) on the graph y = sin x on the right: at the angle 3π/4 the graph is at the same height as the point P. On its way the line also crosses the graph at π/4, where the height is the same. The rightmost point of the circle, where the arc begins, is also marked. The graph is drawn for x from 0 to a little beyond π.
x: -2,65 .. 3,75 | 1,5708 | x
y: -1,3 .. 1,5 | 0,5 | y
enako: da
mreža: ne
oznake: ne
oznakax: 2,3562 | 3π/4
oznakax: 3,1416 | π
krog: -1,5; 0 | 1 | siva
črta: -1,5; 0 -> -2,2071; 0,7071 | debelo
črta: -1,05; 0 -> -1,059; 0,088 -> -1,084; 0,172 -> -1,126; 0,25 -> -1,182; 0,318 -> -1,25; 0,374 -> -1,328; 0,416 -> -1,412; 0,441 -> -1,5; 0,45 -> -1,588; 0,441 -> -1,672; 0,416 -> -1,75; 0,374 -> -1,818; 0,318
napis: -0,95; 0,36 | x | sredina
črta: -2,2071; 0 -> -2,2071; 0,7071 | oranžna debelo
črta: -2,2071; 0,7071 -> 2,3562; 0,7071 | oranžna črtkano
črta: 2,3562; 0 -> 2,3562; 0,7071 | oranžna debelo
f: sin(x) | modra | 0 .. 3,45
točka: -0,5; 0 | | | siva
točka: -2,2071; 0,7071 | P | nad levo
točka: 2,3562; 0,7071
črta: -0,08; 1 -> 0,08; 1
črta: -0,08; -1 -> 0,08; -1
napis: -0,12; 1 | 1 | levo
napis: -0,12; -1 | −1 | levo
podnapis: The height of the point P on the circle is the height of the graph at the same angle x
:::

In the picture $P$ is at the angle $x = \frac{3\pi}{4}$. Its height $\sin\frac{3\pi}{4} \approx 0.71$ is also the height of the graph above $\frac{3\pi}{4}$. The dashed line crosses the graph twice: $P$ is at the same height at the angle $\frac{\pi}{4}$ as well. The arc from the marked rightmost point of the circle to $P$ has length $x$, the same as the segment from $0$ to $x$ on the axis: we “unwind” the circle onto the axis. Some values:

| $x$ | $\sin x$ | $\cos x$ |
|---|---|---|
| $0$ | $0$ | $1$ |
| $\frac{\pi}{2}$ | $1$ | $0$ |
| $\pi$ | $0$ | $-1$ |
| $\frac{3\pi}{2}$ | $-1$ | $0$ |
| $2\pi$ | $0$ | $1$ |

We join the points with a smooth curve. We get a **sine curve**: a wave that rises to $1$, falls to $-1$ and returns to $0$.

:::risba graf
opis: The graph of the function y = sin x for x from 0 to 2π. The wave passes through five points: zero (0; 0), crest (π/2; 1), zero (π; 0), trough (3π/2; −1) and zero (2π; 0).
x: -0,4 .. 6,9 | 1,5708 | x
y: -1,5 .. 1,5 | 0,5 | y
oznake: ne
oznakax: 1,5708 | π/2
oznakax: 3,1416 | π
oznakax: 4,7124 | 3π/2
oznakax: 6,2832 | 2π
oznakay: 1 | 1
oznakay: -1 | −1
f: sin(x) | modra | 0 .. 6,2832
točka: 0; 0
točka: 1,5708; 1 | crest | nad
točka: 3,1416; 0
točka: 4,7124; -1 | trough | pod
točka: 6,2832; 0
podnapis: One period of sine: zero, crest, zero, trough, zero
:::

The picture shows five points from the table. Consecutive points are always $\frac{\pi}{2}$ apart, a quarter of a turn.

In the simulation below (“From the unit circle to the graph”) slowly increase the angle from $0^\circ$ to $360^\circ$ (that is, from $0$ to $2\pi$). Watch how the height of the point on the circle draws the graph as you go. At what angle is the graph highest?

*Preveri:* for which $x$ between $0$ and $2\pi$ is $\sin x$ smallest? *Odgovor:* at $\frac{3\pi}{2}$, where $\sin x = -1$.

**2. Period.** A function is **periodic** if its values repeat: there is a number $T > 0$ such that $f(x + T) = f(x)$ for every $x$. The smallest such number is the **fundamental period**. For sine and cosine the fundamental period is $2\pi$, because this is one full turn. It cannot be smaller: in one turn sine reaches the value $1$ only once, at $\frac{\pi}{2}$.

*Preveri:* is $4\pi$ also a period of sine? *Odgovor:* yes, because it is two turns, but it is not the fundamental period.

**3. Properties of the basic graphs.** Both functions have the range $[-1, 1]$. The table tells you at which $x$ the value is $0$ (zeros), $1$ (maximum) and $-1$ (minimum):

| | $\sin x$ | $\cos x$ |
|---|---|---|
| $y = 0$ | $k\pi$ | $\frac{\pi}{2} + k\pi$ |
| $y = 1$ | $\frac{\pi}{2} + 2k\pi$ | $2k\pi$ |
| $y = -1$ | $\frac{3\pi}{2} + 2k\pi$ | $\pi + 2k\pi$ |

Here $k$ is any integer. The graph of cosine has the same shape as the graph of sine, only shifted by $\frac{\pi}{2}$ to the left: it has a crest at $0$, and sine only at $\frac{\pi}{2}$.

:::risba graf
opis: The graphs y = sin x (solid line) and y = cos x (dashed line) for x from about −3.4 to 6.9. Cosine has a crest at 0, sine at π/2. An arrow of length π/2 points left from the crest of sine to the crest of cosine.
x: -3,4 .. 6,9 | 1,5708 | x
y: -1,5 .. 2 | 0,5 | y
oznake: ne
oznakax: -3,1416 | −π
oznakax: -1,5708 | −π/2
oznakax: 1,5708 | π/2
oznakax: 3,1416 | π
oznakax: 4,7124 | 3π/2
oznakax: 6,2832 | 2π
oznakay: 1 | 1
oznakay: -1 | −1
f: sin(x) | modra
f: cos(x) | oranžna črtkano
točka: 1,5708; 1
točka: 0; 1 | | | oranžna
puščica: 1,5708; 1,35 -> 0; 1,35 | π/2 | nad
napis: 4,7124; -1 | sin x | pod | modra
napis: 5,4; 1,1 | cos x | nad | oranžna
podnapis: Cosine (dashed) is sine shifted by π/2 to the left
:::

The picture also shows the symmetries. The graph of sine is symmetric about the origin, $\sin(-x) = -\sin x$ (an **odd** function). The graph of cosine is symmetric about the $y$-axis, $\cos(-x) = \cos x$ (an **even** function).

The graph of **tangent** is different. Tangent is not defined where $\cos x = 0$, that is, at $x = \frac{\pi}{2} + k\pi$. At these points, the **poles**, the denominator of the fraction $\frac{\sin x}{\cos x}$ equals $0$. There the graph has **vertical asymptotes**: lines that the graph gets closer and closer to but never reaches. It has zeros at $k\pi$, where $\sin x = 0$. The range of tangent is all real numbers, and its fundamental period is $\pi$: after half a turn both sine and cosine change sign, but their quotient stays the same. A smaller period is not possible, because between two asymptotes tangent only increases.

:::risba graf
opis: The graph of the function y = tan x for x from −π/2 to 3π/2. The vertical asymptotes are dashed lines at −π/2, π/2 and 3π/2. Between two asymptotes the graph increases from very negative to very positive values; the zeros are at 0 and π. An arrow with a label points to the point (π/4; 1) on the graph.
x: -2,2 .. 5,3 | 1,5708 | x
y: -4 .. 4 | 1 | y
oznake: ne
oznakax: -1,5708 | −π/2
oznakax: 1,5708 | π/2
oznakax: 3,1416 | π
oznakax: 4,7124 | 3π/2
oznakay: 1 | 1
oznakay: -1 | −1
f: tan(x) | modra | -1,45 .. 1,45
f: tan(x) | modra | 1,69 .. 4,59
črta: -1,5708; -4 -> -1,5708; 4 | črtkano siva
črta: 1,5708; -4 -> 1,5708; 4 | črtkano siva
črta: 4,7124; -4 -> 4,7124; 4 | črtkano siva
točka: 0; 0
točka: 3,1416; 0
točka: 0,7854; 1
puščica: -0,4; 2,1 -> 0,66; 1,13
napis: -0,75; 2,55 | (π/4; 1) | sredina
podnapis: Tangent: period π, the dashed lines are asymptotes
:::

In the picture the same branch repeats after every $\pi$; the marked point shows $\tan\frac{\pi}{4} = 1$. The number next to $x$ shortens the period just as for sine, except that we start from $\pi$: $\tan(bx)$ has the fundamental period $\frac{\pi}{|b|}$.

*Preveri:* what is the fundamental period of $y = \tan 2x$? *Odgovor:* $\frac{\pi}{2}$.

Cotangent $\cot x = \frac{\cos x}{\sin x}$ has poles at $k\pi$, period $\pi$ and is decreasing on every branch.

:::premisli
Is $\sin 4$ positive or negative? Use the graph, not a calculator.
---
Negative. We have $\pi \approx 3.14 < 4 < \frac{3\pi}{2} \approx 4.71$, and on this part the graph of sine is below the $x$-axis (falling towards $-1$).
:::

**4. Amplitude: the number in front of sine.** You get the graph $y = 2\sin x$ by doubling every value of sine. The wave reaches from $-2$ to $2$, the zeros stay where they are. The **amplitude** is the distance from the midline of the wave to the crest. The midline is the horizontal line about which the wave oscillates; for $y = 2\sin x$ it is simply the $x$-axis. For $y = A\sin x$ the amplitude is $|A|$. If $A < 0$, the graph is also reflected in the $x$-axis.

*Preveri:* what is the amplitude of $y = -3\sin x$? *Odgovor:* $3$; the graph is also reflected in the $x$-axis.

**5. Period: the number next to $x$.** For $y = \sin 2x$ the angle $2x$ changes twice as fast as $x$. The wave therefore repeats twice as often, but its height stays the same. One wave ends when the angle $bx$ has increased by $2\pi$, that is, when $x$ has increased by $\frac{2\pi}{b}$. For $y = \sin(bx)$ the fundamental period is therefore

$$T = \frac{2\pi}{|b|}$$

For $b < 0$ we have $\sin(-2x) = -\sin 2x$: the wave is only reflected, the period stays the same. That is why the formula contains $|b|$.

Now you can check your prediction: $y = 2\sin x$ is a taller wave, so a louder whistle. $y = \sin 2x$ is a denser wave, so a higher note.

:::premisli
A classmate reasons: “In $\sin 2x$ the angle is twice as large, so the wave is twice as wide and the period is $4\pi$.” Why does $\sin 2x$ actually have the period $\pi$?
---
Because the angle $2x$ runs twice as fast as $x$. When $x$ increases by $\pi$, $2x$ already increases by $2\pi$, which is a whole turn. The graph is therefore compressed to half in the direction of the $x$-axis: $T = \frac{2\pi}{2} = \pi$.
:::

*Preveri:* what is the fundamental period of $y = \sin\frac{x}{3}$? *Odgovor:* $6\pi$, the graph is stretched.

:::risba graf
opis: The graph of the function y = A sin(bx) for x from 0 to 2π, together with the basic graph y = sin x, dashed. In the app two sliders change the number A from −3 to 3 and the number b from 0.5 to 4. The selected values are A = {A} and b = {b}: the amplitude is {abs(A)}, 2π/b is approximately {2*pi/b}. If the end of the first period is in the picture, it is marked with a point on the x-axis. For A = 0 there is no wave (we do not speak of a period then), the graph is the x-axis.
x: -0,4 .. 6,9 | 1,5708 | x
y: -3,5 .. 3,5 | 1 | y
oznake: ne
oznakax: 1,5708 | π/2
oznakax: 3,1416 | π
oznakax: 4,7124 | 3π/2
oznakax: 6,2832 | 2π
oznakay: 1 | 1
oznakay: 2 | 2
oznakay: 3 | 3
oznakay: -1 | −1
oznakay: -2 | −2
oznakay: -3 | −3
drsnik: A | -3 .. 3 | 0,5 | 2 | number A in front of sine
drsnik: b | 0,5 .. 4 | 0,5 | 1 | number b next to x
f: sin(x) | siva črtkano | 0 .. 6,2832
f: A*sin(b*x) | modra | 0 .. 6,2832
točka: 2*pi/b; 0 | | | oranžna
podnapis: y = A sin(bx) for A = {A} and b = {b}; dashed y = sin x; 2π/b ≈ {2*pi/b:.2} (the point on the x-axis, if it is in the picture)
:::

The picture shows $y = 2\sin x$ (solid line) alongside $y = \sin x$ (dashed): the zeros are the same, the crest is at $2$. The point on the $x$-axis marks the end of the first period, here at $2\pi \approx 6.28$. In the app, move the sliders:

- Change $A$ from $2$ to $-2$. The zeros stay where they are; for negative $A$ the wave is flipped over the $x$-axis. For $A = 0$ there is no wave: the graph is the $x$-axis, and the point then does not mark anything.
- Set $A$ back to $2$. Before you move $b$, predict where the point will be for $b = 3$. Then increase $b$ from $1$ to $4$: the point travels towards the origin. For $b = 2$ it is at $\pi \approx 3.14$, for $b = 3$ at $\frac{2\pi}{3} \approx 2.09$, for $b = 4$ at $\frac{\pi}{2} \approx 1.57$. The height of the wave stays the same.
- Set $b = 0.5$. The period is now $4\pi$, so only half a wave is in the picture and the point is outside it.

**6. A shift in the direction of the $x$-axis.** For $y = \sin(x - c)$ the graph shifts **to the right** by $c$ if $c > 0$. The reason: the value that $\sin$ had at $0$ is reached by the new function only at $x = c$, since $\sin(c - c) = \sin 0$. If $c < 0$, the graph moves to the left.

*Preveri:* which way is $y = \sin(x + 1)$ shifted? *Odgovor:* by $1$ to the left, because $x + 1 = x - (-1)$.

**7. A shift in the direction of the $y$-axis.** For $y = \sin x + d$ the whole graph rises by $d$, and for $d < 0$ it moves down. The line $y = d$ is the new **midline**.

*Preveri:* between which two values does $y = \sin x + 3$ oscillate? *Odgovor:* between $2$ and $4$.

:::risba graf
opis: The graph of the function y = sin(x − c) + d, together with the basic graph y = sin x, dashed. In the app two sliders change the horizontal shift c from −3 to 3 and the vertical shift d from −2 to 2. The selected values are c = {c} and d = {d}: the start of the wave is at the point ({c}; {d}), the dashed midline is y = {d}, and the wave oscillates between {d-1} and {d+1}.
x: -4 .. 8 | 1 | x
y: -4 .. 4 | 1 | y
enako: da
drsnik: c | -3 .. 3 | 0,5 | 1 | shift c in the direction of the x-axis
drsnik: d | -2 .. 2 | 0,5 | 2 | shift d in the direction of the y-axis
f: sin(x) | siva črtkano
črta: -4; d -> 8; d | oranžna črtkano
f: sin(x - c) + d | modra
točka: c; d | | | oranžna
podnapis: y = sin(x − c) + d for c = {c} and d = {d}; the marked point ({c}; {d}) is the start of the wave
:::

The picture shows $y = \sin(x - 1) + 2$ (solid line) alongside the basic graph (dashed). The point from the origin is now at $(1, 2)$, and the wave oscillates between $1$ and $3$ about the midline $y = 2$. In the app, move the sliders:

- Before you move $c$ to $-2$, predict where the marked point will be. For negative $c$ it moves to the left: $\sin(x + 2)$ is shifted by $2$ to the left.
- Change $d$. The shape of the wave stays the same; the midline, crests and troughs all move by the same distance.

**8. All together.** All four changes are combined in the **general sine function**:

$$f(x) = A\sin\big(b(x - c)\big) + d$$

| | changes | rule |
|---|---|---|
| $A$ | height | amplitude $\lvert A\rvert$ |
| $b$ | width | $T = \frac{2\pi}{\lvert b\rvert}$ |
| $c$ | left–right | by $c$ to the right |
| $d$ | up–down | by $d$ upwards |

The midline of the graph is $y = d$. The greatest value of the function is $d + |A|$, the least is $d - |A|$. If $A < 0$, the graph is reflected in the midline.

In the simulation below (“Graph of A sin(b(x − c)) + d”) change all four at once. Set $b = 2$ and $c = \frac{\pi}{4}$: what is the period and where does the wave start? *Odgovor:* the period is $\pi$, the wave starts at $x = \frac{\pi}{4}$.

**Watch the form.** If the function is written as $\sin(2x - \frac{\pi}{2})$, first take out $b$ as a factor: $2x - \frac{\pi}{2} = 2\left(x - \frac{\pi}{4}\right)$. The shift is $c = \frac{\pi}{4}$, not $\frac{\pi}{2}$. This is because the wave starts where the argument equals $0$: $2x = \frac{\pi}{2}$, so $x = \frac{\pi}{4}$.

The same holds for cosine: $f(x) = A\cos\big(b(x - c)\big) + d$ has amplitude $|A|$, period $\frac{2\pi}{|b|}$ and the same shifts.

## Rešeni primeri

### Example 1 (easier)

The function $f(x) = -3\sin x - 1$ is given. Determine the amplitude, the fundamental period and the range. Where on the interval $[0, 2\pi]$ does it reach its greatest value?

**Podatki:** $f(x) = -3\sin x - 1$, interval $[0, 2\pi]$
**Iščemo:** the amplitude, the period $T$, the range $Z_f$, the position of the maximum

:::formula
$f(x) = A\sin\big(b(x - c)\big) + d$: amplitude $|A|$, $T = \dfrac{2\pi}{|b|}$, $Z_f = [d - |A|,\ d + |A|]$
:::

**Rešitev:**

1. We compare with the general form: $A = -3$, $b = 1$, $c = 0$, $d = -1$.
2. The amplitude is $|A| = 3$, because the wave is three times as tall as the basic one; the minus only reflects it.
3. $T = \frac{2\pi}{1} = 2\pi$, because $b$ does not compress the graph.
4. $Z_f = [-1 - 3,\ -1 + 3] = [-4, 2]$, because the midline is at $y = -1$.
5. Because $A < 0$, $f$ is greatest where $\sin x$ is smallest, at $x = \frac{3\pi}{2}$: $f\left(\frac{3\pi}{2}\right) = -3 \cdot (-1) - 1 = 2$.
6. Answer: the amplitude is $3$, the period $2\pi$, $Z_f = [-4, 2]$; the function reaches its greatest value $2$ at $x = \frac{3\pi}{2}$.

### Example 2 (medium)

For the function $f(x) = 2\sin\left(2x - \frac{\pi}{2}\right) + 1$ determine the amplitude, the fundamental period, both shifts and the range. What is the smallest positive $x$ at which it has a maximum?

**Podatki:** $f(x) = 2\sin\left(2x - \frac{\pi}{2}\right) + 1$
**Iščemo:** the amplitude, $T$, the shift in the direction of the $x$-axis and the $y$-axis, $Z_f$, the first maximum

:::formula
$f(x) = A\sin\big(b(x - c)\big) + d$, $\quad T = \dfrac{2\pi}{|b|}$; $\sin u = 1$ at $u = \dfrac{\pi}{2} + 2k\pi$
:::

**Rešitev:**

1. We take out $2$ as a factor: $2x - \frac{\pi}{2} = 2\left(x - \frac{\pi}{4}\right)$, to get the general form.
2. We read off $A = 2$, $b = 2$, $c = \frac{\pi}{4}$, $d = 1$.
3. The amplitude is $2$; the period $T = \frac{2\pi}{2} = \pi$.
4. The graph is shifted by $\frac{\pi}{4}$ to the right and by $1$ upwards.
5. $Z_f = [1 - 2,\ 1 + 2] = [-1, 3]$.
6. The maximum is where $\sin$ equals $1$: $2\left(x - \frac{\pi}{4}\right) = \frac{\pi}{2}$, so $x - \frac{\pi}{4} = \frac{\pi}{4}$ and $x = \frac{\pi}{2}$. The previous maximum is one period earlier, at $\frac{\pi}{2} - \pi < 0$, so this is the smallest positive $x$.
7. We check: $f\left(\frac{\pi}{2}\right) = 2\sin\frac{\pi}{2} + 1 = 3$, which is indeed the upper bound of $Z_f$.
8. Answer: amplitude $2$, period $\pi$, shift by $\frac{\pi}{4}$ to the right and by $1$ upwards, $Z_f = [-1, 3]$; the first maximum is at $x = \frac{\pi}{2}$.

### Example 3 (harder)

The weather app on your phone shows sunrise and sunset. In Ljubljana the shortest day (21 December) lasts approximately $8.6\,\text{h}$, the longest (21 June) approximately $15.8\,\text{h}$. The length of the day repeats after $365$ days. At the spring equinox, 20 March, which is day $79$ of a common year, the day has its middle length and is getting longer. Write the length of the day in the form $D(t) = A\sin\big(b(t - c)\big) + d$, where $t$ is the number of the day in the year. According to this model, how long is the day on 1 May ($t = 121$)? Which day is the longest according to the model?

**Podatki:** $D_{\min} = 8.6\,\text{h}$, $D_{\max} = 15.8\,\text{h}$, $T = 365\,\text{days}$, 20 March: $t = 79$ (day of middle length, getting longer), 1 May: $t = 121$
**Iščemo:** $A$, $b$, $c$, $d$, $D(121)$ and the date of the longest day

:::formula
$A = \dfrac{D_{\max} - D_{\min}}{2}$, $\quad d = \dfrac{D_{\max} + D_{\min}}{2}$, $\quad b = \dfrac{2\pi}{T}$
:::

**Rešitev:**

1. The midline is halfway between the extreme values: $d = \frac{15.8 + 8.6}{2} = 12.2\,\text{h}$.
2. The amplitude is half the difference: $A = \frac{15.8 - 8.6}{2} = 3.6\,\text{h}$.
3. From the period: $b = \frac{2\pi}{365}$ (per day).
4. Sine is on the midline and increasing at the start of the wave. The day is like this at $t = 79$, so $c = 79$.
5. So $D(t) = 3.6\sin\left(\frac{2\pi}{365}(t - 79)\right) + 12.2$.
6. For 1 May $t - c = 121 - 79 = 42$. The argument of sine is $\frac{2\pi \cdot 42}{365} \approx 0.723$ (in radians) and $\sin 0.723 \approx 0.662$.
7. $D(121) \approx 3.6 \cdot 0.662 + 12.2 \approx 14.6\,\text{h}$.
8. The crest of the wave is a quarter of a period after the start, because sine equals $1$ there: $t = 79 + \frac{365}{4} \approx 170$. This is 19 June.
9. Answer: $D(t) = 3.6\sin\left(\frac{2\pi}{365}(t - 79)\right) + 12.2$ (in hours). According to the model, the day on 1 May lasts approximately $14.6\,\text{h}$, and the longest day is 19 June. In reality the day on 1 May lasts 14 h 21 min, so the model gives about a quarter of an hour too much, and the longest day is two days later. The model puts the shortest day a quarter of a period before the start of the wave, $t = 79 - \frac{365}{4} + 365 \approx 353$ (19 December), again two days too early. This is because the true curve is not a pure sine curve: approximately $186$ days pass from the spring equinox to the autumn equinox, not half a year. The model is a good approximation, not an exact description.

:::risba graf
opis: The graph of the model D(t) = 3.6 sin(2π/365 · (t − 79)) + 12.2 for t from 0 to 365 days. The dashed midline is at 12.2 h. Three points are marked: the start of the wave (79; 12.2), 1 May (121; 14.6) and the crest (170; 15.8). The lowest point is near the end of the year at 8.6 h.
x: 0 .. 365 | 50 | t (day)
y: 6 .. 18 | 2 | D (h)
oznake: ne
oznakax: 79 | 79
oznakax: 170 | 170
oznakax: 365 | 365
oznakay: 8,6 | 8,6
oznakay: 12,2 | 12,2
oznakay: 15,8 | 15,8
črta: 0; 12,2 -> 365; 12,2 | oranžna črtkano
f: 3,6*sin(2*pi/365*(x - 79)) + 12,2 | modra
točka: 79; 12,2 | start | pod desno
točka: 121; 14,583 | 1 May | pod desno
točka: 170,25; 15,8 | crest | nad
podnapis: The length of the day in Ljubljana according to the model: from the start of the wave (t = 79) to the crest is a quarter of a year
:::

### Example 4: your turn

The picture shows the graph of the function $f(x) = A\sin\big(b(x - c)\big) + d$, where $A > 0$ and $b > 0$. From the graph read off $A$, $b$, $c$ and $d$; let $c$ be the smallest positive shift.

:::risba graf
opis: The graph of a wave in a coordinate system with x from −1 to 7 and y from −2 to 6. Four points are marked: the start of the wave (1; 2), the crest (2; 5), the trough (4; −1) and the end of the wave (5; 2). From the start to the crest the graph rises, then it falls to the trough and rises again to the end of the wave.
x: -1 .. 7 | 1 | x
y: -2 .. 6 | 1 | y
f: 3*sin(pi/2*(x - 1)) + 2 | modra
točka: 1; 2 | (1; 2) | pod desno
točka: 2; 5 | (2; 5) | nad
točka: 4; -1 | (4; −1) | pod
točka: 5; 2 | (5; 2) | pod desno
podnapis: One wave: start (1; 2), crest (2; 5), trough (4; −1), end (5; 2)
:::

**Podatki:** crest $(2, 5)$, trough $(4, -1)$, one wave from $(1, 2)$ to $(5, 2)$
**Iščemo:** $A$, $b$, $c$, $d$

:::formula
$A = \dfrac{f_{\max} - f_{\min}}{2}$, $\quad d = \dfrac{f_{\max} + f_{\min}}{2}$, $\quad b = \dfrac{2\pi}{T}$
:::

**Rešitev:**

1. $A = \frac{5 - (-1)}{2} = 3$, because the amplitude is half the vertical distance between crest and trough.
2. $d = \frac{5 + (-1)}{2} = 2$, because the midline is halfway. Indeed: the wave starts and ends at height $2$.
3. One wave reaches from $x = 1$ to $x = 5$, so $T = 5 - 1 = 4$.
4. Now calculate $b$, read off $c$ and write down the function:

:::premisli
What are $b$ and $c$, and what is $f(x)$? Write the same wave using cosine as well.
---
$b = \frac{2\pi}{4} = \frac{\pi}{2}$. The wave starts on the midline at $x = 1$, so $c = 1$. Hence $f(x) = 3\sin\big(\frac{\pi}{2}(x - 1)\big) + 2$. Check: $f(2) = 3\sin\frac{\pi}{2} + 2 = 5$, which is the crest in the picture. $c = 5$ or $c = -3$ would also work, because the period is $4$. The same graph is also described by $3\cos\big(\frac{\pi}{2}(x - 2)\big) + 2$, because a cosine wave starts at the crest $(2, 5)$.
:::

## Pogoste napake

- **Period multiplied instead of divided.** “For $\sin 2x$ the period is $2 \cdot 2\pi = 4\pi$.” A larger $b$ means faster repetition, so a shorter period. Correct: $T = \frac{2\pi}{|b|}$, for $\sin 2x$ it is $T = \pi$.
- **The roles of the numbers swapped.** “$y = \sin 2x$ is a wave twice as tall.” The number next to $x$ (in the argument of sine) changes the period; only the number in front of sine changes the height.
- **Wrong direction of the shift.** “$\sin\left(x - \frac{\pi}{3}\right)$ is shifted to the left, because there is a minus.” The value that $\sin$ has at $0$ is reached by the new function at $x = \frac{\pi}{3}$: a minus in the bracket means a shift to the right.
- **Shift without taking out the factor.** “For $\sin\left(2x - \frac{\pi}{3}\right)$ the shift is $\frac{\pi}{3}$.” First take out $b$ as a factor: $2\left(x - \frac{\pi}{6}\right)$. The shift is $\frac{\pi}{6}$.
- **The midline overlooked.** “For $3\sin x - 1$ the amplitude is $2$, because the greatest value is $2$.” or “$Z_f$ of the function $4\cos x + 1$ is $[-4, 4]$.” We measure the amplitude from the midline $y = d$, not from the $x$-axis: for $3\sin x - 1$ it is $3$, and for $4\cos x + 1$ we have $Z_f = [-3, 5]$. The amplitude is a distance, so for $-2\sin x$ it is not $-2$ but $2$.

## Povzetek

- **Sine** and **cosine** have the fundamental period $2\pi$ and the range $[-1, 1]$.
- **Tangent** has the period $\pi$ and asymptotes at $x = \frac{\pi}{2} + k\pi$; $\tan(bx)$ has the period $\frac{\pi}{|b|}$.
- **Zeros:** $\sin x = 0$ at $x = k\pi$, $\cos x = 0$ at $x = \frac{\pi}{2} + k\pi$.

**The general sine function:**

$$f(x) = A\sin\big(b(x - c)\big) + d$$

- The **amplitude** is $|A|$, the **period** $T = \dfrac{2\pi}{|b|}$.
- $c > 0$: shift to the right by $c$; $d > 0$: shift upwards by $d$.
- **Range:** $[d - |A|,\ d + |A|]$.
- Before you read off the shift, take out $b$ as a factor:

$$\sin(bx - p) = \sin\big(b(x - \tfrac{p}{b})\big)$$

## Ponovitev

**Formule**
- $f(x) = A\sin\big(b(x - c)\big) + d$ (learn by heart)
- Amplitude $|A|$, period $T = \frac{2\pi}{|b|}$ (learn by heart)
- $\tan(bx)$: period $\frac{\pi}{|b|}$ (learn by heart)
- $Z_f = [d - |A|,\ d + |A|]$ (learn by heart)
- Zeros: $\sin x = 0$ at $x = k\pi$, $\cos x = 0$ at $x = \frac{\pi}{2} + k\pi$ (learn by heart)

**Postopek**
1. Take out $b$ as a factor: $2x - \frac{\pi}{3} = 2\left(x - \frac{\pi}{6}\right)$.
2. Read off $A$, $b$, $c$ and $d$.
3. Calculate the amplitude, the period and the range.
4. Draw the midline $y = d$ and move the start of the wave to $x = c$.
5. Divide the period into quarters and plot the crests, troughs and points on the midline.

**Pazi na**
- The period is divided: for $\sin 2x$ it is $T = \pi$, not $4\pi$.
- $\sin\left(x - \frac{\pi}{3}\right)$ is shifted to the right, not to the left.
- Measure the amplitude from the midline $y = d$, not from the $x$-axis.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Write down the rule of a function of the form $f(x) = A\cos(bx) + d$, where $A > 0$ and $b > 0$, which has the range $[-1, 5]$ and the fundamental period $\frac{2\pi}{3}$.

**Rešitev:**

1. The midline is in the middle of the range: $d = \frac{5 + (-1)}{2} = 2$.
2. The amplitude is half the difference between the greatest and the least value: $A = \frac{5 - (-1)}{2} = 3$.
3. From $T = \frac{2\pi}{b} = \frac{2\pi}{3}$ it follows that $b = 3$.
4. Answer: $f(x) = 3\cos 3x + 2$.

**Točkovanje:** 1 mark for $d = 2$, 1 mark for $A = 3$, 1 mark for $b = 3$ and the written rule $f(x) = 3\cos 3x + 2$.

### Question 2: shorter structured question, 8 marks, Paper 1 (no calculator)

The function $f(x) = 2\cos\left(2x - \frac{\pi}{3}\right) - 1$ is given.

a) Write $f$ in the form $f(x) = A\cos\big(b(x - c)\big) + d$ and determine the amplitude and the fundamental period. (2 marks)
b) Calculate the intersection of the graph of the function $f$ with the $y$-axis and write down the range of the function. (2 marks)
c) Determine at which $x \in [0, \pi]$ the function $f$ has its greatest and its least value, and write down these values. (2 marks)
d) Draw the graph of the function $f$ on the interval $[0, \pi]$. (2 marks)

**Rešitev:**

1. a) We take out $2$ as a factor: $2x - \frac{\pi}{3} = 2\left(x - \frac{\pi}{6}\right)$, so $f(x) = 2\cos\left(2\left(x - \frac{\pi}{6}\right)\right) - 1$ with $A = 2$, $b = 2$, $c = \frac{\pi}{6}$ and $d = -1$.
2. a) The amplitude is $|A| = 2$, and the fundamental period is $T = \frac{2\pi}{2} = \pi$.
3. b) $f(0) = 2\cos\left(-\frac{\pi}{3}\right) - 1 = 2 \cdot \frac12 - 1 = 0$, so the graph crosses the $y$-axis at the point $(0, 0)$.
4. b) $Z_f = [-1 - 2,\ -1 + 2] = [-3, 1]$.
5. c) $f$ has its greatest value $1$ where cosine equals $1$: $2\left(x - \frac{\pi}{6}\right) = 0$, so $x = \frac{\pi}{6}$. The next maximum is one period later, at $\frac{7\pi}{6} > \pi$.
6. c) $f$ has its least value $-3$ where cosine equals $-1$: $2\left(x - \frac{\pi}{6}\right) = \pi$, so $x = \frac{2\pi}{3}$.
7. d) The cosine wave starts at the crest at $x = c = \frac{\pi}{6}$; the characteristic points are a quarter of a period apart, $\frac{\pi}{4}$. They are the crest $\left(\frac{\pi}{6}, 1\right)$, the point on the midline $\left(\frac{5\pi}{12}, -1\right)$, the trough $\left(\frac{2\pi}{3}, -3\right)$ and the point on the midline $\left(\frac{11\pi}{12}, -1\right)$. The end points are $(0, 0)$ and $(\pi, 0)$, because $f(\pi) = 2\cos\frac{5\pi}{3} - 1 = 0$; the graph also crosses the $x$-axis at $\frac{\pi}{3}$.

:::risba graf
opis: The graph of the function f(x) = 2 cos(2x − π/3) − 1 on the interval from 0 to π. The dashed midline is y = −1. The graph goes from the origin to the crest (π/6; 1), through (π/3; 0) and (5π/12; −1) to the trough (2π/3; −3), then through (11π/12; −1) to the point (π; 0).
x: -0,3 .. 3,5 | 0,5236 | x
y: -3,5 .. 1,5 | 1 | y
oznake: ne
oznakax: 0,5236 | π/6
oznakax: 2,0944 | 2π/3
oznakax: 3,1416 | π
oznakay: -3 | −3
oznakay: -1 | −1
oznakay: 1 | 1
črta: -0,3; -1 -> 3,5; -1 | oranžna črtkano
f: 2*cos(2*x - pi/3) - 1 | modra | 0 .. 3,1416
točka: 0; 0
točka: 0,5236; 1 | crest | nad
točka: 1,309; -1
točka: 2,0944; -3 | trough | pod
točka: 2,8798; -1
točka: 3,1416; 0
podnapis: f(x) = 2 cos(2x − π/3) − 1 on [0, π] about the midline y = −1
:::

8. Answer: a) $f(x) = 2\cos\left(2\left(x - \frac{\pi}{6}\right)\right) - 1$, amplitude $2$, period $\pi$; b) intersection $(0, 0)$, $Z_f = [-3, 1]$; c) greatest value $1$ at $x = \frac{\pi}{6}$, least value $-3$ at $x = \frac{2\pi}{3}$; d) the graph is in the picture.

**Točkovanje:** a) 1 mark for the form with $2$ taken out as a factor and $c = \frac{\pi}{6}$, $d = -1$, 1 mark for the amplitude $2$ and the period $\pi$; b) 1 mark for the intersection $(0, 0)$, 1 mark for $Z_f = [-3, 1]$; c) 1 mark for the maximum $1$ at $\frac{\pi}{6}$, 1 mark for the minimum $-3$ at $\frac{2\pi}{3}$; d) 1 mark for the midline and correctly placed characteristic points, 1 mark for the correct shape of the wave on the whole interval $[0, \pi]$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 2 (calculator allowed)

Because of the tides, the depth of the sea in a harbour varies approximately sinusoidally. On a certain day low tide was at 3:00 with the smallest depth $1.8\,\text{m}$, and the next high tide with the greatest depth $6.2\,\text{m}$ was at 9:12. We describe the depth with the function $h(t) = A\sin\big(b(t - c)\big) + d$, where $t$ is the time in hours after midnight.

a) Determine $A > 0$, $b > 0$, $d$ and the smallest positive $c$. (4 marks)
b) Calculate the depth of the sea at 14:00. Round the result to the nearest centimetre. (2 marks)
c) At what time (to the nearest minute) is the next low tide that day, and at what time is the next high tide? (2 marks)
d) A ship may enter the harbour when the depth is at least $4\,\text{m}$. Between which two times, in the period between the low tide at 3:00 and the next low tide, may the ship enter the harbour? (2 marks)

**Rešitev:**

1. a) The midline is halfway between the smallest and the greatest depth: $d = \frac{6.2 + 1.8}{2} = 4$.
2. a) The amplitude is half the difference: $A = \frac{6.2 - 1.8}{2} = 2.2$.
3. a) The time 9:12 is $t = 9.2$, because $12\,\text{min} = 0.2\,\text{h}$. Half a period passes from low tide to high tide, $9.2 - 3 = 6.2$, so $T = 12.4\,\text{h}$ and $b = \frac{2\pi}{12.4} = \frac{\pi}{6.2} \approx 0.5067$.
4. a) A sine wave starts on the midline when the function is increasing. This is halfway between low tide and high tide: $c = \frac{3 + 9.2}{2} = 6.1$. The previous such moment is one period earlier, at a negative time, so $c = 6.1$ is the smallest positive shift. The model is $h(t) = 2.2\sin\left(\frac{\pi}{6.2}(t - 6.1)\right) + 4$.
5. b) $h(14) = 2.2\sin\left(\frac{\pi}{6.2} \cdot 7.9\right) + 4$. The calculator must be in RAD mode: the argument is approximately $4.002997$ and $\sin 4.002997 \approx -0.758758$.
6. b) $h(14) \approx 2.2 \cdot (-0.758758) + 4 \approx 2.33073$, so the depth is approximately $2.33\,\text{m}$.
7. c) Low tides follow each other one period apart: $3 + 12.4 = 15.4$, which is 15:24. High tides also follow each other one period apart: $9.2 + 12.4 = 21.6$, which is 21:36.
8. d) The depth is $4\,\text{m}$ on the midline. The function passes upwards through the midline at $t = c = 6.1$ (6:06) and downwards half a period later, at $6.1 + 6.2 = 12.3$ (12:18). Between these two moments the wave is above the midline (high tide at 9:12 lies in between).
9. Answer: a) $A = 2.2$, $b = \frac{\pi}{6.2} \approx 0.507$, $c = 6.1$, $d = 4$; b) approximately $2.33\,\text{m}$; c) next low tide at 15:24, next high tide at 21:36; d) between 6:06 and 12:18.

**Točkovanje:** a) 1 mark for $d = 4$; 1 mark for $A = 2.2$; 1 mark for $b = \frac{\pi}{6.2}$ (period $12.4\,\text{h}$); 1 mark for $c = 6.1$. b) 1 mark for correctly substituting $t = 14$ and calculating in radians; 1 mark for $2.33\,\text{m}$. c) 1 mark for low tide at 15:24; 1 mark for high tide at 21:36. d) 1 mark for noticing that $4\,\text{m}$ is the midline, and the time 6:06; 1 mark for the time 12:18.

### Oral question 1

:::premisli
When is a function periodic and what is its fundamental period? State the fundamental periods of sine, cosine and tangent.
---
A function $f$ is periodic if there is a number $T > 0$ such that $f(x + T) = f(x)$ holds for every $x$ in the domain. The smallest such positive number is the fundamental period. Sine and cosine have the fundamental period $2\pi$, because a point on the unit circle returns to the same place after a full turn. Tangent has the fundamental period $\pi$, because after half a turn sine and cosine both change sign, but their quotient stays the same.
:::

### Oral question 2

:::premisli
Justify why the function $g(x) = \sin(bx)$, where $b \neq 0$, has the fundamental period $\frac{2\pi}{|b|}$.
---
We are looking for the smallest positive number $T$ for which $\sin\big(b(x + T)\big) = \sin(bx)$ holds for every $x$. Because $b(x + T) = bx + bT$, the argument of sine increases by $bT$. Sine has the same value at every argument and at the argument increased by $bT$ exactly when $bT$ is a multiple of the fundamental period $2\pi$. We get the smallest positive such $T$ from $|b|T = 2\pi$, so $T = \frac{2\pi}{|b|}$.
:::

### Oral question 3

:::premisli
Describe how we get the graph of the function $f(x) = A\sin\big(b(x - c)\big) + d$ from the graph of the function $y = \sin x$, and explain the meaning of the numbers $A$, $b$, $c$ and $d$.
---
The number $b$ compresses or stretches the graph in the direction of the $x$-axis, so that the fundamental period is $\frac{2\pi}{|b|}$. The number $c$ shifts the graph in the direction of the $x$-axis, for $c > 0$ to the right; if the rule is written as $\sin(bx - p)$, we must first take out $b$ as a factor and we get $c = \frac{p}{b}$. The number $A$ stretches the graph in the direction of the $y$-axis, the amplitude is $|A|$, and for $A < 0$ the graph is also reflected. The number $d$ shifts the graph in the direction of the $y$-axis, the line $y = d$ is the midline, and the range is $[d - |A|, d + |A|]$.
:::

## Drugače: Na sliki

Imagine the graph of sine as a wave that you draw with five points per period: **zero, crest, zero, trough, zero** (for a shifted wave there are points on the midline instead of the zeros). The distance between consecutive points is always a quarter of the period.

Also draw a horizontal dashed **midline**: the crest is $|A|$ above it, the trough $|A|$ below it.

Cosine is the same wave, except that it starts at the crest: **crest, zero, trough, zero, crest**.

You also draw $f(x) = 2\sin\big(2(x - \frac{\pi}{4})\big) + 1$ from Example 2 in this way. The wave starts at $x = c = \frac{\pi}{4}$ on the midline $y = 1$. The period is $\pi$, so the points are $\frac{\pi}{4}$ apart: at $\frac{\pi}{4}$, $\frac{\pi}{2}$, $\frac{3\pi}{4}$, $\pi$ and $\frac{5\pi}{4}$. Their heights are $1$, $3$, $1$, $-1$, $1$.

:::risba graf
opis: The graph of the function f(x) = 2 sin(2(x − π/4)) + 1 for x from 0 to 4.2. The dashed midline is y = 1. Five points of one period are marked: (π/4; 1), crest (π/2; 3), (3π/4; 1), trough (π; −1) and (5π/4; 1).
x: -0,3 .. 4,4 | 0,7854 | x
y: -2 .. 4 | 1 | y
oznake: ne
oznakax: 0,7854 | π/4
oznakax: 1,5708 | π/2
oznakax: 2,3562 | 3π/4
oznakax: 3,1416 | π
oznakax: 3,927 | 5π/4
oznakay: -1 | −1
oznakay: 1 | 1
oznakay: 3 | 3
črta: -0,3; 1 -> 4,4; 1 | oranžna črtkano
f: 2*sin(2*(x - pi/4)) + 1 | modra | 0 .. 4,2
točka: 0,7854; 1
točka: 1,5708; 3 | crest | nad
točka: 2,3562; 1
točka: 3,1416; -1 | trough | pod
točka: 3,927; 1
podnapis: One wave from π/4 to 5π/4 about the midline y = 1
:::

## Drugače: Bolj natančno

Why is the period of the function $g(x) = \sin(bx)$ exactly $\frac{2\pi}{|b|}$? We are looking for the smallest $T > 0$ for which $\sin\big(b(x + T)\big) = \sin(bx)$ holds for every $x$. Since $\sin(bx + bT) = \sin(bx)$ for every $x$ exactly when $bT$ is a multiple of $2\pi$, the smallest such value is given by $|b|T = 2\pi$, so $T = \frac{2\pi}{|b|}$.

The order of the transformations matters. You get the graph of $f(x) = A\sin\big(b(x - c)\big) + d$ from the graph of $\sin x$ like this:

1. compress in the direction of the $x$-axis by the factor $\frac{1}{|b|}$ (for $b < 0$ also reflect in the $y$-axis),
2. shift by $c$ in the direction of the $x$-axis,
3. stretch in the direction of the $y$-axis by the factor $|A|$ (for $A < 0$ also reflect in the $x$-axis),
4. shift by $d$ in the direction of the $y$-axis.

If you shift before compressing, the shift is compressed too: you get $\frac{c}{b}$ instead of $c$. That is why you take out $b$ as a factor first.

## Preveri se

? Which statement is true?
- The function $y = \tan 2x$ has the fundamental period $\pi$.
~ That is the period of $\tan x$. The number $2$ next to $x$ halves it: $\frac{\pi}{2}$.
- The graph $y = -2\sin x$ has the amplitude $-2$.
~ The amplitude is the distance from the midline to the crest, so $|A| = 2$. The minus only reflects the graph in the $x$-axis.
- The graph $y = \sin\left(x + \frac{\pi}{2}\right)$ is the graph of sine shifted by $\frac{\pi}{2}$ to the right.
~ The plus misleads you. We have $x + \frac{\pi}{2} = x - \left(-\frac{\pi}{2}\right)$, so the graph moves to the left.
+ The graph $y = \cos x$ is the graph $y = \sin x$ shifted by $\frac{\pi}{2}$ to the left.
> Sine has a crest at $\frac{\pi}{2}$, cosine at $0$; otherwise the waves are the same. So $\cos x = \sin\left(x + \frac{\pi}{2}\right)$.

? Read off the fundamental period of the drawn wave from the graph.
:::risba graf
opis: The graph of a wave for x from −1 to 7 on a grid with step 1. The wave passes through the point (0; 1), has a crest at the point (1; 4), a trough at the point (3; −2) and the next crest at the point (5; 4). The crests and the trough are marked with dots without labels.
x: -1 .. 7 | 1 | x
y: -3 .. 5 | 1 | y
f: 3*sin(pi/2*x) + 1 | modra
točka: 1; 4
točka: 3; -2
točka: 5; 4
:::
= 4 | 0
~ 1.6 | That is $b = \frac{2\pi}{T} = \frac{\pi}{2} \approx 1.57$. The question asks for the period $T$.
~ 2 | That is the horizontal distance from a crest to the next trough, so only half a period.
~ 6 | That is the height difference between crest and trough, $2|A|$. You measure the period horizontally.
~ 3 | That is the amplitude, half the height difference. The period is the horizontal distance between consecutive crests.
> Consecutive crests are at $x = 1$ and $x = 5$, so $T = 5 - 1 = 4$. From the crest to the trough at $x = 3$ is half a period. The function drawn is $f(x) = 3\sin\left(\frac{\pi}{2}x\right) + 1$.

? For $f(x) = \sin\left(2x - \frac{\pi}{3}\right)$ Maja wrote: “(1) $b = 2$, so the fundamental period is $\pi$. (2) Compared with $y = \sin 2x$ the graph is shifted by $\frac{\pi}{3}$ to the right.” What is wrong?
- Step (1): the period is $4\pi$.
~ You multiplied the period by $2$. Step (1) is correct: $T = \frac{2\pi}{2} = \pi$.
- Step (2): the shift is by $\frac{\pi}{3}$ to the left.
~ The minus misleads you. For $x - c$ with $c > 0$ the graph moves to the right; the mistake is in the size of the shift, not in its direction.
+ Step (2): the shift is $\frac{\pi}{6}$ to the right, because you must first take out $2$ as a factor.
- There is no mistake.
~ You can read off the shift only from the form $2(x - c)$. Without taking out the factor you get $\frac{\pi}{3}$, which is twice too much.
> $2x - \frac{\pi}{3} = 2\left(x - \frac{\pi}{6}\right)$, so $c = \frac{\pi}{6}$: a shift by $\frac{\pi}{6}$ to the right. Step (1) is correct.

? (no calculator) The notification light on a phone “breathes”: its brightness is $s(t) = 40\cos(\pi t) + 50$ (in per cent, $t$ in seconds). What is the lowest brightness of the light?
= 10 % | 0
~ -40 | You overlooked the shift $d = 50$: the whole wave is raised by $50$. There is no negative brightness.
~ 50 | That is the midline. The wave oscillates by $40$ above it and by $40$ below it.
~ 90 | That is the greatest brightness, $50 + 40$. The lowest is $50 - 40$.
> $|A| = 40$ and $d = 50$, so the brightness oscillates from $50 - 40 = 10$ to $50 + 40 = 90$ per cent.

? Order the functions by fundamental period, from the shortest to the longest.
1. $y = \tan 2x$
2. $y = \sin 2x$
3. $y = 3\sin x$
4. $y = \sin\frac{x}{2}$
> The periods are $\frac{\pi}{2}$, $\pi$, $2\pi$ and $4\pi$. A larger number next to $x$ means a shorter period, the number $3$ in front of sine does not change it, and for tangent we start from $\pi$.

<<RACUN
vrednost: -3*sin(3*pi/2)-1 | 2
resi: 2*(x-pi/4)=pi/2 | x | pi/2
vrednost: 2*sin(2*pi/2-pi/2)+1 | 3
vrednost: (15.8+8.6)/2 | 12.2
vrednost: (15.8-8.6)/2 | 3.6
vrednost: 2*pi*42/365 | 0.723
vrednost: 3.6*sin(2*pi*42/365)+12.2 | 14.6
vrednost: 79+365/4 | 170.25
vrednost: 79-365/4+365 | 352.75
vrednost: 3*sin(pi/2*(2-1))+2 | 5
enako: 3*sin(pi/2*(x-1))+2 | 3*cos(pi/2*(x-2))+2
enako: 2*x-pi/3 | 2*(x-pi/6)
enako: cos(x) | sin(x+pi/2)
vrednost: 50-40 | 10
vrednost: (5+(-1))/2 | 2
vrednost: (5-(-1))/2 | 3
resi: 2*pi/b=2*pi/3 | b | 3
enako: 2*cos(2*x-pi/3)-1 | 2*cos(2*(x-pi/6))-1
vrednost: 2*cos(-pi/3)-1 | 0
vrednost: 2*cos(2*pi/6-pi/3)-1 | 1
vrednost: 2*cos(2*2*pi/3-pi/3)-1 | -3
vrednost: 2*cos(2*5*pi/12-pi/3)-1 | -1
vrednost: 2*cos(2*11*pi/12-pi/3)-1 | -1
vrednost: 2*cos(2*pi/3-pi/3)-1 | 0
vrednost: 2*cos(2*pi-pi/3)-1 | 0
vrednost: (6.2+1.8)/2 | 4
vrednost: (6.2-1.8)/2 | 2.2
vrednost: 2*pi/12.4 | 0.5067
vrednost: (3+9.2)/2 | 6.1
vrednost: pi/6.2*(14-6.1) | 4.00300
vrednost: sin(pi/6.2*(14-6.1)) | -0.758758
vrednost: 2.2*sin(pi/6.2*(14-6.1))+4 | 2.33
vrednost: 2.2*sin(pi/6.2*(9.2-6.1))+4 | 6.2
vrednost: 2.2*sin(pi/6.2*(3-6.1))+4 | 1.8
vrednost: 3+12.4 | 15.4
vrednost: 9.2+12.4 | 21.6
vrednost: 6.1+6.2 | 12.3
>>

:::simboli
f | sine function | f(x) = A\sin\big(b(x - c)\big) + d | |
x | angle in radians (independent variable) | | |
A | stretch in the direction of the y-axis | A = \frac{f_{\max} - f_{\min}}{2} | | for $A > 0$; the amplitude is $\lvert A \rvert$
b | coefficient next to x that determines the period | b = \frac{2\pi}{T} | | for $b > 0$; the graph is compressed horizontally by the factor $\frac{1}{\lvert b \rvert}$
c | shift of the graph in the direction of the x-axis | | |
d | shift of the graph in the direction of the y-axis | d = \frac{f_{\max} + f_{\min}}{2} | | the midline is $y = d$
T | fundamental period | T = \frac{2\pi}{\lvert b \rvert} | |
Z_f | range of the function | Z_f = [d - \lvert A \rvert,\ d + \lvert A \rvert] | |
u | argument of sine | | |
k | any integer | | |
D | length of the day | D(t) = A\sin\big(b(t - c)\big) + d | h |
t | number of the day in the year | | | in the quiz the time in seconds, in the tide question the time in hours after midnight
D_{\max} | length of the longest day | | h |
D_{\min} | length of the shortest day | | h |
h | depth of the sea in the harbour | h(t) = A\sin\big(b(t - c)\big) + d | m | in the tide question
g | another function for comparison | | |
p | number subtracted in the bracket | p = b \cdot c | | the shift is $c = \frac{p}{b}$
P | point on the unit circle | | |
s | brightness of the light | s(t) = A\cos(bt) + d | \% |
f_{\max} | greatest value of the function | | |
f_{\min} | least value of the function | | |
:::
