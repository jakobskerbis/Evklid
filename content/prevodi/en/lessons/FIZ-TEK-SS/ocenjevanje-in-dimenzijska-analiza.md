---
izvirnik: 3dfe73811747
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

During the holidays Neža spent a week shadowing a doctor on a cardiology ward. On the morning round the doctor surprised her: “Without a phone, in half a minute: how many litres of blood does the heart pump in one day? A hundred, a thousand or ten thousand?”

Neža did not know any exact figures. She knew only that the heart at rest beats about $70$ times a minute and that one beat pushes approximately half a glass of blood into the aorta. Is that enough for an answer?

In a competition you are often in the same position. You do not remember a formula exactly, you have too little data, or you get a result and do not know whether it makes sense. Three tools help you: the **order of magnitude** (roughly how much it is), **dimensional analysis** (what the formula must be like for the units to match) and **checking the result** (whether the answer survives a simple test).

## Razlaga

**1. A tempting wrong idea: without exact data there is no answer.** Neža first thought that she needed to know the stroke volume (how much blood one beat pushes out) to the nearest millilitre. That is not true. The doctor is not asking for a number but for the **order of magnitude**: the power of $10$ that is closest to the answer.

An estimate goes like this. You break the question down into factors that you can estimate, and multiply them:

- stroke volume: approximately $70\,\mathrm{mL}$,
- heart rate: approximately $70$ per minute,
- one day: $1440$ minutes.

In one minute the heart pumps $70 \cdot 70 = 4900\,\mathrm{mL}$, which is approximately $5\,\mathrm{L}$. That is how much blood an adult has in their body, so the heart pumps all the blood round approximately once a minute. This well-known fact confirms the estimate. In a day this is $4.9 \cdot 1440 \approx 7 \cdot 10^3\,\mathrm{L}$. The answer is “ten thousand”, not “a hundred”.

Why does an estimate work? You miss each factor by at most a factor of two or three. The errors are random: some upwards, others downwards, so they partly cancel out. The product is almost always right to the order of magnitude.

**2. How to determine the order of magnitude.** You write the number as $a \cdot 10^n$ with $1 \le a < 10$. If $a < \sqrt{10} \approx 3.16$, the order of magnitude is $10^n$, otherwise $10^{n+1}$. The boundary is not $5$, because orders of magnitude are evenly spaced on a logarithmic scale: $\sqrt{10}$ lies exactly halfway between $1$ and $10$. That is why $7 \cdot 10^3$ is closer to $10^4$ than to $10^3$.

A trick for competitions: if you know only that a quantity is somewhere between a lower and an upper bound, take the **geometric mean** of the bounds, $\sqrt{\text{lower} \cdot \text{upper}}$. Between $10$ and $1000$ a good estimate is $100$, not $500$.

The line below shows the exponents $n$ of lengths in the body, measured in metres.

:::risba premica
opis: A number line of exponents n from minus 9 to 1. Each point represents a length of approximately 10 to the power n metres. A haemoglobin molecule is at minus 8, a red blood cell at minus 5, the diameter of the aorta at minus 2, a person's height at 0.
od: -9
do: 1
korak: 1
točka: -8 | molecule | modra
točka: -5 | blood cell | oranžna
točka: -2 | aorta | zelena
točka: 0 | person | modra
:::

Between two points that are three units apart, the ratio of the lengths is $10^3 = 1000$. To the order of magnitude, the diameter of the aorta is a thousand times larger than a blood cell.

:::premisli
An adult has approximately $5\,\mathrm{L}$ of blood, and a droplet has about $0.05\,\mathrm{mL}$. Predict the order of magnitude of the number of droplets of blood in the body before you calculate.
---
$\dfrac{5000\,\mathrm{mL}}{0.05\,\mathrm{mL}} = 10^5$. The order of magnitude is a hundred thousand. First you write both quantities in the same unit, then you divide the powers.
:::

**3. Dimension.** Every physical quantity can be written in terms of base quantities: length L, mass M and time T (in electricity also current I, in heat also temperature Θ). Writing it in terms of these gives the **dimension** of the quantity, which we denote with square brackets. Velocity has the dimension $[v] = \mathrm{L\,T^{-1}}$, because it is distance divided by time.

| quantity | unit | dimension |
|---|---|---|
| force $F$ | $\mathrm{N} = \mathrm{kg\,m\,s^{-2}}$ | $\mathrm{M\,L\,T^{-2}}$ |
| pressure $p$ | $\mathrm{Pa} = \mathrm{N/m^2}$ | $\mathrm{M\,L^{-1}\,T^{-2}}$ |
| energy $W$ | $\mathrm{J} = \mathrm{N\,m}$ | $\mathrm{M\,L^2\,T^{-2}}$ |
| density $\rho$ | $\mathrm{kg/m^3}$ | $\mathrm{M\,L^{-3}}$ |

There is just one rule: **you may add, subtract and equate only quantities with the same dimension.** The argument of the functions $\sin$, $\exp$ and $\log$ must also be dimensionless. That is why for oscillations we write $\sin(\omega t)$, never $\sin t$: the angular frequency $\omega$ has the unit $\mathrm{s^{-1}}$, so $\omega t$ is dimensionless.

**4. A second wrong idea: “The dimensions match, so the formula is correct.”** The formulas $s = a t^2$ and $s = \frac{1}{2} a t^2$ both have the dimension L on the right. Only the second is correct. Dimensional analysis does not see dimensionless numbers such as $\frac{1}{2}$, $2\pi$ or $\sqrt{2}$. It tells you **how** a quantity depends on others, but it does not tell you the constant.

This is exactly its power. Suppose you do not remember the period of a pendulum. The period $t_0$ may depend on the length $l$, the mass $m$ and the gravitational acceleration $g$:

$$t_0 = C\,l^a m^b g^c$$

Dimensions: $\mathrm{T} = \mathrm{L}^a\,\mathrm{M}^b\,(\mathrm{L\,T^{-2}})^c$. The exponents must be the same on both sides. For M: $b = 0$. For T: $-2c = 1$, so $c = -\frac{1}{2}$. For L: $a + c = 0$, so $a = \frac{1}{2}$. You get $t_0 = C\sqrt{l/g}$, where $C$ is a dimensionless constant. The mass has no effect. Only theory or measurement gives the constant $C = 2\pi$.

In the simulation below (“Dimensional analysis”), choose the period of a pendulum and move the exponents until the units match. Notice that the match breaks down for every exponent of the mass except $0$.

:::premisli
The speed of waves on deep water can depend only on the wavelength $\lambda$ and on $g$. Predict: does the speed double if we double the wavelength?
---
No. From $v = C\,\lambda^a g^b$ you get $b = \frac{1}{2}$ for T and $a = \frac{1}{2}$ for L. The speed is proportional to $\sqrt{\lambda}$, so for waves twice as long it increases only by a factor of $\sqrt{2} \approx 1.4$.
:::

**5. Checking the result.** Before you hand in an answer, test it with four questions:

1. **Dimension.** Does the result have the right unit? Does it add two quantities of different dimensions anywhere?
2. **Order of magnitude.** Could the pressure in a blood vessel really be $10^9\,\mathrm{Pa}$? Compare it with something you know.
3. **Limiting cases.** A source with emf $U_g$ and internal resistance $R_i$ drives a current through a load with resistance $R$. The power in the load $P = \frac{U_g^2 R}{(R + R_i)^2}$ must go to $0$ as $R \to 0$ (short circuit, there is no voltage across the load) and as $R \to \infty$ (no current). The formula satisfies both.
4. **Direction of the dependence.** A longer pendulum must oscillate more slowly. If your result implies the opposite, you have made a mistake.

## Rešeni primeri

### Example 1: the heart in one lifetime

Estimate how many times the heart beats in $80$ years of life if on average it beats $70$ times a minute. Write the result as an order of magnitude.

**Podatki:** $f = 70\,\mathrm{min^{-1}}$, $t = 80$ years
**Iščemo:** the number of beats $N$ and its order of magnitude

:::formula
$N = f \cdot t$
:::

**Rešitev:**

1. We convert the time to minutes, because the frequency is per minute: $1$ year has $60 \cdot 24 \cdot 365 = 525\,600$ minutes.
2. Intermediate values are useful for checking: in one hour there are $70 \cdot 60 = 4200$ beats, in one day $4200 \cdot 24 = 100\,800 \approx 10^5$.
3. In one year: $100\,800 \cdot 365 \approx 3.7 \cdot 10^7$.
4. In $80$ years there are $80 \cdot 525\,600$ minutes, so $N = 70 \cdot 60 \cdot 24 \cdot 365 \cdot 80$, which is $2\,943\,360\,000 \approx 2.9 \cdot 10^9$.
5. Because $2.9 < 3.16$, the order of magnitude is $10^9$.
6. Answer: in a lifetime the heart beats approximately three billion times; the order of magnitude is $10^9$.

### Example 2: the pressure in your feet

When you stand, the blood in your feet is approximately $1.3\,\mathrm{m}$ below your heart. One classmate, a boy, claims that the pressure difference is $\Delta p = \frac{\rho h}{g}$; another, a girl, claims it is $\Delta p = \rho g h$. Who is right? Calculate the pressure difference and compare it with blood pressure (about $120\,\mathrm{mmHg}$; $1\,\mathrm{mmHg} = 133.3\,\mathrm{Pa}$). The density of blood is $1060\,\mathrm{kg/m^3}$.

**Podatki:** $h = 1.3\,\mathrm{m}$; $\rho = 1060\,\mathrm{kg/m^3}$; $g = 9.81\,\mathrm{m/s^2}$; $1\,\mathrm{mmHg} = 133.3\,\mathrm{Pa}$; blood pressure approximately $120\,\mathrm{mmHg}$
**Iščemo:** the correct formula and $\Delta p$

:::formula
Pressure has the dimension $\mathrm{M\,L^{-1}\,T^{-2}}$; the candidates: $\Delta p = \rho g h$ or $\Delta p = \dfrac{\rho h}{g}$
:::

**Rešitev:**

1. The first candidate: $\left[\frac{\rho h}{g}\right] = \frac{\mathrm{M\,L^{-3}} \cdot \mathrm{L}}{\mathrm{L\,T^{-2}}} = \mathrm{M\,L^{-3}\,T^{2}}$. This is not a pressure, so the boy is not right.
2. The second candidate: $[\rho g h] = \mathrm{M\,L^{-3}} \cdot \mathrm{L\,T^{-2}} \cdot \mathrm{L} = \mathrm{M\,L^{-1}\,T^{-2}}$. The dimension is right.
3. The value: $\Delta p = 1060 \cdot 9.81 \cdot 1.3\,\mathrm{Pa} \approx 1.35 \cdot 10^4\,\mathrm{Pa}$.
4. In millimetres of mercury: $\frac{13\,518}{133.3} \approx 101\,\mathrm{mmHg}$.
5. The order of magnitude makes sense: the difference is comparable with blood pressure, which is why a doctor measures blood pressure on the upper arm, which is level with the heart.
6. Answer: the girl is right. In the feet the pressure is approximately $1.4 \cdot 10^4\,\mathrm{Pa}$, or $100\,\mathrm{mmHg}$, higher than at the level of the heart.

### Example 3: a narrowed blood vessel

The flow of blood $Q$ (volume per unit time) through a vessel depends on the pressure drop per unit length $\frac{\Delta p}{l}$, on the viscosity of blood $\eta$ and on the radius of the vessel $r$. **Viscosity** tells you how “thick” and slow to flow a liquid is (honey has a high one, water a low one); its unit is $\mathrm{Pa\,s}$ and its dimension $\mathrm{M\,L^{-1}\,T^{-1}}$. Use dimensional analysis to find how $Q$ depends on $r$. By what percentage does the flow decrease if the radius decreases by $20\,\%$ because of plaque and the pressure drop is the same?

**Podatki:** $[Q] = \mathrm{L^3\,T^{-1}}$; $\left[\frac{\Delta p}{l}\right] = \mathrm{M\,L^{-2}\,T^{-2}}$; $[\eta] = \mathrm{M\,L^{-1}\,T^{-1}}$; $[r] = \mathrm{L}$; $r_2 = 0.8\,r_1$
**Iščemo:** the exponent $c$ of $r$ and the relative change in the flow

:::formula
$Q = C\left(\dfrac{\Delta p}{l}\right)^{a} \eta^{b} r^{c}$
:::

**Rešitev:**

1. We compare the exponents for M: $a + b = 0$, because $Q$ does not contain mass.
2. For T: $-2a - b = -1$. From the first equation, $b = -a$, so $-a = -1$ and $a = 1$, $b = -1$.
3. For L: $-2a - b + c = 3$, so $-2 + 1 + c = 3$ and $c = 4$.
4. We have obtained $Q = C\,\frac{\Delta p\, r^4}{\eta\, l}$. This is the well-known Poiseuille's law; theory gives $C = \frac{\pi}{8}$.
5. The ratio of the flows: $\frac{Q_2}{Q_1} = 0.8^4 \approx 0.41$.
6. We check the direction: a narrower vessel must let less blood through. It fits.
7. Answer: the flow is proportional to $r^4$. In a vessel $20\,\%$ narrower it falls to $41\,\%$, that is, it decreases by approximately $59\,\%$. If the body wants to maintain the flow, the pressure drop must rise by a factor of $\frac{1}{0.4096} \approx 2.4$.

### Example 4: now you – air in one day

At rest we breathe in approximately $15$ times a minute, each time about $0.5\,\mathrm{L}$ of air. Estimate how many litres of air you breathe in in one day and determine the order of magnitude.

**Podatki:** $n = 15\,\mathrm{min^{-1}}$; $V_1 = 0.5\,\mathrm{L}$; $t = 1\,\mathrm{day} = 1440\,\mathrm{min}$
**Iščemo:** the volume $V$ and its order of magnitude

:::formula
$V = n \cdot V_1 \cdot t$
:::

**Rešitev:**

1. In a minute you breathe in $15 \cdot 0.5 = 7.5\,\mathrm{L}$.
2. Multiply by the number of minutes in a day and determine the order of magnitude yourself, then check:

:::premisli
What is $V$, and what is its order of magnitude?
---
$V = 7.5 \cdot 1440 = 10\,800\,\mathrm{L} \approx 1.1 \cdot 10^4\,\mathrm{L}$, order of magnitude $10^4$. This is about $11\,\mathrm{m^3}$; with a density of air of $1.2\,\mathrm{kg/m^3}$, approximately $13\,\mathrm{kg}$ of air a day, more than we eat and drink.
:::

## Pogoste napake

- **“The units match, so it is right.”** Dimensional analysis overlooks constants such as $\frac{1}{2}$ and $2\pi$ and does not distinguish $\sin$ from $\cos$. Matching units are a necessary, not a sufficient condition. Check the formula with a limiting case as well.
- **Order of magnitude from the exponent.** If you round $7 \cdot 10^3$ to $10^3$, you are looking only at the exponent. The rule: for $a \ge 3.16$ the order increases by one, so $10^4$. Also be careful: “two orders of magnitude” means a hundred times, not twice.
- **Linear instead of a power.** “The vessel is $20\,\%$ narrower, so the flow is $20\,\%$ smaller.” Wrong: $Q \propto r^4$, so it falls to $41\,\%$. Once you have the exponent, always apply it to the ratio.
- **The wrong sign of an exponent.** When equating exponents it is easy to write $a - b$ instead of $a + b$. The result then shows the wrong direction (a fall from a greater height would take less time). Checking the direction reveals the mistake.
- **False precision.** You do not trust an estimate of $7056\,\mathrm{L}$ to four figures, because the data are known only to one or two. Write $7 \cdot 10^3\,\mathrm{L}$.

## Povzetek

- Order of magnitude: the number $a \cdot 10^n$ has the order $10^n$ if $a < \sqrt{10} \approx 3.16$, otherwise $10^{n+1}$.
- Estimate: break the question down into factors, estimate each, multiply. The errors partly cancel out. Between bounds, take the geometric mean.
- Dimensions: L, M, T (I, Θ). You may add and equate only the same dimensions; the argument of $\sin$, $\exp$, $\log$ is dimensionless.
- Dimensional analysis: start from the form $C\,x^a y^b z^c$, equate the exponents for M, L, T. It does not give the constant $C$.
- Checking: dimension, order of magnitude, limiting cases, direction of the dependence.
- Example: pendulum $t_0 \propto \sqrt{l/g}$; flow through a vessel $Q \propto r^4$.

## Drugače: Kot zgodba

Neža answered the doctor “ten thousand litres” and got it right. In the afternoon the doctor tested her once more. “Why does a patient with a narrowed coronary artery get tired so quickly, although the vessel is only a fifth narrower?”

Neža could not remember any formula. But she thought about what the flow could depend on at all: on how strongly the pressure pushes the blood, on how sticky the blood is, and on the radius. She wrote the units on a slip of paper and fitted them together like a jigsaw puzzle. For the radius she was left with the exponent $4$.

“A vessel that is a fifth narrower lets through only just over two fifths of the blood,” she said. “But the heart muscle needs all of it.” The doctor nodded and added that this is exactly why even a little plaque causes chest pain during exertion. Neža remembered: units do not tell you everything, but they tell you enough to know where to look.

## Drugače: Korak za korakom s številkami

The procedure of dimensional analysis, shown on the time of free fall $t$ from a height $h$:

1. List what $t$ may depend on: $h$, $g$ and perhaps the mass $m$.
2. The starting form: $t = C\,h^a g^b m^d$.
3. Dimensions: $\mathrm{T} = \mathrm{L}^a\,(\mathrm{L\,T^{-2}})^b\,\mathrm{M}^d$.
4. For M: $d = 0$. For T: $-2b = 1$, $b = -\frac{1}{2}$. For L: $a + b = 0$, $a = \frac{1}{2}$.
5. Result: $t = C\sqrt{h/g}$. Theory gives $C = \sqrt{2}$.
6. Check the direction: a greater height, a longer fall. A larger $g$, a shorter fall. Both are true.
7. Check the order of magnitude: for $h = 5\,\mathrm{m}$, $\sqrt{h/g} \approx 0.7\,\mathrm{s}$, which makes sense for a fall from the second floor.

## Preveri se

? Which quantity differs in dimension from the other three?
- torque
~ We measure torque in $\mathrm{N\,m}$, which is dimensionally the same as the joule: $\mathrm{M\,L^2\,T^{-2}}$. The name of the unit is different, the dimension is not.
- kinetic energy
~ Kinetic energy has the dimension $\mathrm{M\,L^2\,T^{-2}}$, the same as work and torque.
+ power
- work
~ Work is energy, $\mathrm{M\,L^2\,T^{-2}}$. It matches torque and kinetic energy.
> Power is energy per time: $\mathrm{M\,L^2\,T^{-3}}$. The other three have $\mathrm{M\,L^2\,T^{-2}}$.

? The line shows the exponents $n$ of lengths in the body (the length is approximately $10^n\,\mathrm{m}$). To the order of magnitude: how many red blood cells placed in a row would stretch from heel to the top of the head? Enter a number (for example $1000$).
:::risba premica
opis: A number line of exponents n from minus 6 to 1. A red blood cell is at minus 5, a person's height at 0.
od: -6
do: 1
korak: 1
točka: -5 | blood cell | oranžna
točka: 0 | person | modra
:::
= 100000
~ 5 | This is the difference of the exponents. The number of blood cells is $10^5$, that is, a hundred thousand.
~ 1·10^-5 | You inverted the ratio: you must divide the person's height by the diameter of a blood cell, not the other way round.
> The difference of the exponents is $0 - (-5) = 5$, so the ratio is $10^5 = 100\,000$.

? The radius of a vessel is reduced to half, while the pressure drop stays the same. What happens to the blood flow?
- It falls to half, because the vessel is half as wide.
~ This would be true if the flow were proportional to $r$. Dimensional analysis gives $Q \propto r^4$.
- It falls to a quarter, because the cross-section is reduced to a quarter.
~ The cross-section does fall to a quarter, but at the same time the blood is slowed more at the wall because of viscosity. The law is $Q \propto r^4$, not $r^2$.
+ It falls to a sixteenth, because the flow is proportional to $r^4$.
> $\left(\frac{1}{2}\right)^4 = \frac{1}{16}$. That is why even a slight narrowing of a vessel greatly reduces the flow.

? Maks is looking for the time of free fall as $t = C\,h^a g^b$. Step 1: $[h^a g^b] = \mathrm{L}^a\,\mathrm{L}^b\,\mathrm{T}^{-2b}$. Step 2: for T, $-2b = 1$, so $b = -\frac{1}{2}$. Step 3: for L, $a - b = 0$, so $a = -\frac{1}{2}$. Which step is wrong?
- step 1
~ The dimension of $g$ is $\mathrm{L\,T^{-2}}$, so writing $\mathrm{L}^b\,\mathrm{T}^{-2b}$ is correct.
- step 2
~ On the left is time to the first power, so $-2b = 1$ and $b = -\frac{1}{2}$ are correct.
+ step 3
- None, the result is correct.
~ From $a = -\frac{1}{2}$ it would follow that you fall for a shorter time from a greater height. Checking the direction reveals the mistake.
> The exponents for L add up: $a + b = 0$, so $a = \frac{1}{2}$ and $t \propto \sqrt{h/g}$.

? Put the steps of dimensional analysis in order.
1. List the quantities on which the quantity you are looking for may depend.
2. Write the starting form as a product of powers with unknown exponents.
3. Write each quantity in terms of the dimensions M, L and T.
4. Equate the exponents for M, L and T and solve the system.
5. Check the result with a limiting case; the constant is determined by measurement or theory.
> First you choose the quantities, then the starting form, the dimensions, the system of equations and finally the check.

:::simboli
t_0 | period of the pendulum | t_0 = 2\pi\sqrt{l/g} | s
C | dimensionless constant | | – | not determined by dimensional analysis
l | length of the pendulum or length of the vessel | | m
m | mass | | kg
g | gravitational acceleration | | m/s^2
a, b, c, d | exponents in the starting form | | – | we get them by equating dimensions; in $s = \frac{1}{2} a t^2$, $a$ is the acceleration
N | number of beats | N = f \cdot t | –
f | heart rate (frequency) | | min^{-1}
t | time | | s | in Examples 1 and 4 in minutes
\Delta p | pressure difference (drop) | \Delta p = \rho g h | Pa
\rho | density of blood | | kg/m^3
h | height difference | | m
Q | blood flow (volume per time) | Q = \frac{\pi}{8}\frac{\Delta p\, r^4}{\eta\, l} | m^3/s
\eta | viscosity | | Pa\,s
r | radius of the vessel | | m
V | volume breathed in per day | V = n \cdot V_1 \cdot t | L
V_1 | volume of one breath | | L
n | number of breaths per minute | | min^{-1}
:::

<<RACUN
vrednost: 70*70 | 4900
vrednost: 4.9*1440 | 7056
vrednost: 60*24*365 | 525600
vrednost: 70*60*24 | 100800
vrednost: 100800*365 | 36792000
vrednost: 70*60*24*365*80 | 2943360000
vrednost: sqrt(10) | 3.16
vrednost: 5000/0.05 | 100000
resi: b=0, -2*c=1, a+c=0 | a, b, c | a=1/2, b=0, c=-1/2
vrednost: 1060*9.81*1.3 | 13518.18
vrednost: 13518/133.3 | 101.4
resi: a+b=0, -2*a-b=-1, -2*a-b+c=3 | a, b, c | a=1, b=-1, c=4
vrednost: 0.8^4 | 0.4096
vrednost: 1/0.4096 | 2.44
vrednost: 15*0.5*1440 | 10800
vrednost: 10.8*1.2 | 12.96
vrednost: sqrt(5/9.81) | 0.71
vrednost: 0.5^4 | 0.0625
resi: -2*b=1, a+b=0 | a, b | a=1/2, b=-1/2
>>
