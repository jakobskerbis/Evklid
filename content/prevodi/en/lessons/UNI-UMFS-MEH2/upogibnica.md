---
izvirnik: dcabbd8367ca
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First, a puzzle. A satellite's antenna is a thin aluminium tube, fixed to the body at one end and free at the other. In a test on Earth a weight is hung on the free end. The end sags by $3\,\mathrm{mm}$.

The engineers extend the antenna to twice its length. The tube, the material and the weight stay the same. By how much does the end sag now: $6\,\mathrm{mm}$, $12\,\mathrm{mm}$ or even more? Write down your prediction.

You already know how to calculate the stresses in a beam. But a beam that does not break can still bend too much. An antenna misses the direction towards Earth, a space station's robotic arm misses the docking port, a telescope mirror loses its sharpness. That is why we need the shape of the bent beam. We call it the **deflection curve**.

## Razlaga

**Block 1: deflection and rotation.** We place the $x$ axis along the unloaded beam. When we load the beam, every point of the axis moves transversely. This displacement is the **deflection** $w(x)$; here we take it as positive downwards. The gradient of the tangent to the bent axis is the **rotation**:

$$\varphi = w'$$

In practice rotations are small, so the gradient is simply the angle in radians.

*Preizkus:* what is the rotation at the point where the deflection of a beam on two supports is largest between the supports? *(Zero: the tangent is horizontal there.)*

**Block 2: curvature from bending.** For bending you derived that a fibre at a distance $y$ from the neutral axis stretches by $\varepsilon = y/\rho$, where $\rho$ is the radius of curvature. Hooke's law gives $\sigma = E\varepsilon = E y/\rho$, and from bending you know $\sigma = M y / I$. We set them equal and get

$$\frac{1}{\rho} = \frac{M}{E I}$$

The product $EI$ is the **flexural rigidity**. A larger bending moment curves the axis more, a larger rigidity less.

*Preizkus:* we replace aluminium ($E = 70\,\mathrm{GPa}$) with steel ($E = 210\,\mathrm{GPa}$). What happens to the curvature? *(It drops to a third.)*

**Block 3: the differential equation of the deflection curve.** For a shallow curve the curvature is approximately the second derivative: $1/\rho \approx \lvert w'' \rvert$. The sign remains. A positive moment puts the bottom fibres in tension, so the beam curves like a bowl: the middle is lower than the ends. Because we take $w$ as positive downwards, $w(x)$ has its largest value there, so $w'' < 0$. Therefore

$$E I\, w'' = -M(x)$$

This is the **differential equation of the deflection curve**. You already know how to write down the moment $M(x)$ from equilibrium. You get the deflection with two integrations.

:::premisli
We load a cantilever with a force at its free end. Where is the curvature largest and where is it zero? Predict from the variation of $M(x)$.
---
It is largest at the fixed end, where $\lvert M \rvert = F L$ is largest. At the free end $M = 0$, so $w'' = 0$ there: the end is straight, only tilted.
:::

**Block 4: boundary conditions.** Each integration brings a constant, so $C_1$ and $C_2$. They are determined by the supports:

| support | $w$ | $w'$ | $M$ |
|---|---|---|---|
| fixed end | 0 | 0 | not known |
| pinned support at the end | 0 | not known | 0 |
| free end | not known | not known | 0 |

*Preizkus:* which two conditions do you use for a beam on two pinned supports, at $x = 0$ and $x = L$? *(From the table: $w(0) = 0$ and $w(L) = 0$; the rotations at the pins are not known.)*

**Block 5: a cantilever with a force at the end.** The fixed end is at $x = 0$, the force $F$ acts downwards at the free end at $x = L$. The moment in the section at $x$ is $M(x) = -F(L - x)$, since it puts the top fibres in tension. The equation of the deflection curve:

$$E I\, w'' = F(L - x)$$

The first integration and the condition $w'(0) = 0$ give $C_1 = 0$:

$$E I\, w' = F\left(L x - \frac{x^2}{2}\right)$$

The second integration and the condition $w(0) = 0$ give $C_2 = 0$:

$$E I\, w = F\left(\frac{L x^2}{2} - \frac{x^3}{6}\right)$$

At the free end we substitute $x = L$ and get the maximum deflection and rotation:

$$w_{\max} = \frac{F L^3}{3 E I}$$

$$\varphi_{\max} = \frac{F L^2}{2 E I}$$

:::premisli
Go back to the antenna puzzle. By what factor do the deflection and the rotation of the end increase if we double the length?
---
The deflection grows as $L^3$, so by a factor of $2^3 = 8$: from $3\,\mathrm{mm}$ to $24\,\mathrm{mm}$. The rotation grows as $L^2$, so by a factor of $4$. A longer arm has a larger moment, and it acts on a longer lever arm, so the growth is not linear.
:::

## Rešeni primeri

### Example 1: testing the antenna

A satellite's aluminium antenna ($E = 70\,\mathrm{GPa}$, $I = 1.5 \cdot 10^{-7}\,\mathrm{m^4}$) is $L = 1.2\,\mathrm{m}$ long and rigidly fixed at one end. A weight that acts with a force $F = 50\,\mathrm{N}$ is hung on the free end. What are the deflection and the rotation of the end?

**Podatki:** $E = 70\,\mathrm{GPa} = 7 \cdot 10^{10}\,\mathrm{Pa}$, $I = 1.5 \cdot 10^{-7}\,\mathrm{m^4}$, $L = 1.2\,\mathrm{m}$, $F = 50\,\mathrm{N}$
**Iščemo:** $w_{\max}$ and $\varphi_{\max}$

:::formula
$w_{\max} = \dfrac{F L^3}{3 E I}$, $\varphi_{\max} = \dfrac{F L^2}{2 E I}$
:::

**Rešitev:**

1. Flexural rigidity: $E I = 7 \cdot 10^{10} \cdot 1.5 \cdot 10^{-7} = 1.05 \cdot 10^{4}\,\mathrm{N\,m^2}$. First, everything in base units.
2. Deflection: $w_{\max} = \dfrac{50 \cdot 1.728}{3 \cdot 1.05 \cdot 10^{4}} \approx 0.00274\,\mathrm{m}$, where $1.2^3 = 1.728$.
3. Rotation: $\varphi_{\max} = \dfrac{50 \cdot 1.44}{2 \cdot 1.05 \cdot 10^{4}} \approx 0.00343\,\mathrm{rad}$.
4. In degrees: $0.00343 \cdot 180/\pi \approx 0.196^\circ$.

Answer: the end of the antenna sags by approximately $2.74\,\mathrm{mm}$ and tilts by $0.00343\,\mathrm{rad}$ (about $0.2^\circ$).

### Example 2: a beam in a rocket assembly hall

A simply supported steel crane beam in an assembly hall is $L = 4\,\mathrm{m}$ long. It carries a uniformly distributed load $q = 2\,\mathrm{kN/m}$. We have $E = 210\,\mathrm{GPa}$ and $I = 8.69 \cdot 10^{-6}\,\mathrm{m^4}$. By integrating the equation of the deflection curve, determine the deflection at the middle and the rotation at the support.

**Podatki:** $L = 4\,\mathrm{m}$, $q = 2000\,\mathrm{N/m}$, $E = 2.1 \cdot 10^{11}\,\mathrm{Pa}$, $I = 8.69 \cdot 10^{-6}\,\mathrm{m^4}$; supports at $x = 0$ and $x = L$
**Iščemo:** $w(L/2)$ and $\varphi(0)$

:::formula
$E I\, w'' = -M(x)$, $M(x) = \dfrac{q x (L - x)}{2}$; boundary conditions $w(0) = 0$, $w(L) = 0$
:::

**Rešitev:**

1. $E I\, w'' = -\dfrac{q}{2}\left(L x - x^2\right)$. The moment is positive, the beam sags downwards.
2. First integration: $E I\, w' = -\dfrac{q}{2}\left(\dfrac{L x^2}{2} - \dfrac{x^3}{3}\right) + C_1$.
3. Second: $E I\, w = -\dfrac{q}{2}\left(\dfrac{L x^3}{6} - \dfrac{x^4}{12}\right) + C_1 x + C_2$.
4. From $w(0) = 0$ it follows that $C_2 = 0$. From $w(L) = 0$ it follows that $-\dfrac{q L^4}{24} + C_1 L = 0$, so $C_1 = \dfrac{q L^3}{24}$.
5. At $x = L/2$: $E I\, w = -\dfrac{q L^4}{128} + \dfrac{q L^4}{48} = \dfrac{5 q L^4}{384}$. The rotation at the support is $\varphi(0) = \dfrac{C_1}{E I} = \dfrac{q L^3}{24 E I}$.
6. Numbers: $E I = 2.1 \cdot 10^{11} \cdot 8.69 \cdot 10^{-6} = 1.8249 \cdot 10^{6}\,\mathrm{N\,m^2}$.
7. $w = \dfrac{5 \cdot 2000 \cdot 256}{384 \cdot 1.8249 \cdot 10^{6}} \approx 0.00365\,\mathrm{m}$ and $\varphi(0) = \dfrac{2000 \cdot 64}{24 \cdot 1.8249 \cdot 10^{6}} \approx 0.00292\,\mathrm{rad}$.

Answer: the beam sags by approximately $3.65\,\mathrm{mm}$ at the middle and rotates by approximately $0.0029\,\mathrm{rad}$ at the support.

### Example 3: an instrument boom on the Moon

On a lander on the Moon a horizontal aluminium boom ($E = 70\,\mathrm{GPa}$), rigidly fixed at one end and $L = 2\,\mathrm{m}$ long, will carry a camera of mass $m = 12\,\mathrm{kg}$ at its end. On the Moon $g_L = 1.62\,\mathrm{m/s^2}$. The end may sag by at most $w_{\max} = 1\,\mathrm{mm}$. What is the smallest possible $I$? Neglect the boom's own weight.

**Podatki:** $E = 7 \cdot 10^{10}\,\mathrm{Pa}$, $L = 2\,\mathrm{m}$, $m = 12\,\mathrm{kg}$, $g_L = 1.62\,\mathrm{m/s^2}$, $w_{\max} = 0.001\,\mathrm{m}$
**Iščemo:** the smallest $I$ and the deflection on Earth

:::formula
$F = m\, g_L$, $w_{\max} = \dfrac{F L^3}{3 E I}$, so $I = \dfrac{F L^3}{3 E\, w_{\max}}$
:::

**Rešitev:**

1. The force of the camera on the Moon: $F = 12 \cdot 1.62 = 19.44\,\mathrm{N}$.
2. We rearrange the formula, because we are looking for the cross-section, not the deflection.
3. $I = \dfrac{19.44 \cdot 8}{3 \cdot 7 \cdot 10^{10} \cdot 0.001} \approx 7.41 \cdot 10^{-7}\,\mathrm{m^4}$, which is approximately $74.1\,\mathrm{cm^4}$.
4. Before the flight, a boom with exactly this $I$ will be tested on Earth with the same camera ($g = 9.81\,\mathrm{m/s^2}$). By how much will it sag? Do the last step yourself.

:::premisli
What will the deflection of the boom on Earth be?
---
The deflection is directly proportional to the force, and the force to $g$. The ratio is $9.81/1.62 \approx 6.06$, so the deflection on Earth is approximately $6.06\,\mathrm{mm}$. The test on Earth must therefore not demand the $1\,\mathrm{mm}$ limit.
:::

## Pogoste napake

- **“A beam twice as long, a deflection twice as large.”** It looks logical, but the moment grows with the length and at the same time acts on a longer lever arm. With a force at the end the deflection grows as $L^3$, with a uniformly distributed load even as $L^4$.
- **The rotation at a pinned support is zero.** Anyone who thinks so sets $w'(0) = 0$ for a simply supported beam. A pin rotates freely, so only $w = 0$ holds. The condition $w' = 0$ holds only at a fixed end or on an axis of symmetry.
- **Wrong sign.** If you write $E I\, w'' = +M$ with $w$ downwards, you get an upward deflection. Correction: choose the direction of $w$ and match it with the sign of the moment. Check: the beam must sag in the direction of the load.
- **Mixing units.** You substitute $E$ in $\mathrm{GPa}$ and $I$ in $\mathrm{cm^4}$, and the result is wrong by some power of $10$ (which one depends on the units of force and length). Correction: everything in $\mathrm{N}$, $\mathrm{m}$, $\mathrm{Pa}$, $\mathrm{m^4}$.
- **Rotation in degrees.** The formula gives the rotation in radians. Anyone who reads it as degrees underestimates it by a factor of $57$.

## Povzetek

- The deflection $w(x)$ is the transverse displacement of the axis, the rotation $\varphi = w'$ is the gradient of the tangent in radians.
- From bending: $1/\rho = M/(E I)$; for a shallow axis the differential equation of the deflection curve $E I\, w'' = -M(x)$ holds ($w$ downwards).
- Two integrations give $C_1$, $C_2$; they are determined by the boundary conditions: fixed end $w = 0$, $w' = 0$; pin $w = 0$.
- Cantilever with a force at the end: $w_{\max} = F L^3/(3 E I)$, $\varphi_{\max} = F L^2/(2 E I)$.
- Simply supported beam with $q$: $w(L/2) = 5 q L^4/(384 E I)$, $\varphi(0) = q L^3/(24 E I)$.
- The deflection is proportional to the load and inversely proportional to $E I$; it grows as a power of the length.

## Za izpit

You must be able to state:
- the definitions of the deflection $w(x)$ and the rotation $\varphi = w'$ with the sign convention;
- the relation $1/\rho = M/(E I)$ with its derivation, and the meaning of the flexural rigidity $E I$;
- the differential equation of the deflection curve $E I\, w'' = -M(x)$, its sign and the assumption of small rotations;
- the boundary conditions for a fixed end, a pinned support and a free end, and the condition $w' = 0$ on an axis of symmetry;
- the derivation of $w_{\max} = F L^3/(3 E I)$ and $\varphi_{\max} = F L^2/(2 E I)$ for a cantilever and of $w(L/2) = 5 q L^4/(384 E I)$ for a simply supported beam;
- the principle of superposition and why it holds.

### Task 1

A horizontal aluminium tube ($E = 70\,\mathrm{GPa}$, $I = 4.32 \cdot 10^{-8}\,\mathrm{m^4}$) of length $L = 1.5\,\mathrm{m}$ is rigidly fixed at its left end. It is loaded by its own weight $q = 6\,\mathrm{N/m}$ and by a measuring instrument of weight $F = 10\,\mathrm{N}$ at the free end. (a) By integrating the equation of the deflection curve, derive the deflection and the rotation of the free end due to the uniformly distributed load $q$ alone. (b) Calculate the total deflection and rotation of the free end. (c) What would be the smallest $I$ for which the deflection of the end does not exceed $3\,\mathrm{mm}$?

**Rešitev:**

1. The $x$ axis runs from the fixed end. To the right of the section at $x$ lies the load $q(L - x)$, whose resultant acts at a distance $\dfrac{L - x}{2}$, so $M(x) = -\dfrac{q (L - x)^2}{2}$ (the top fibres are in tension).
2. Equation of the deflection curve: $E I\, w'' = \dfrac{q (L - x)^2}{2}$.
3. First integration: $E I\, w' = -\dfrac{q (L - x)^3}{6} + C_1$. From $w'(0) = 0$ it follows that $C_1 = \dfrac{q L^3}{6}$.
4. Second integration: $E I\, w = \dfrac{q (L - x)^4}{24} + \dfrac{q L^3}{6}\,x + C_2$. From $w(0) = 0$ it follows that $C_2 = -\dfrac{q L^4}{24}$.
5. At $x = L$: $E I\, w = \dfrac{q L^4}{6} - \dfrac{q L^4}{24} = \dfrac{q L^4}{8}$ and $E I\, w' = \dfrac{q L^3}{6}$. So $w_q = \dfrac{q L^4}{8 E I}$ and $\varphi_q = \dfrac{q L^3}{6 E I}$.
6. Flexural rigidity: $E I = 7 \cdot 10^{10} \cdot 4.32 \cdot 10^{-8} = 3024\,\mathrm{N\,m^2}$.
7. Own weight: $w_q = \dfrac{6 \cdot 5.0625}{8 \cdot 3024} \approx 0.00126\,\mathrm{m}$, where $1.5^4 = 5.0625$; $\varphi_q = \dfrac{6 \cdot 3.375}{6 \cdot 3024} \approx 0.00112\,\mathrm{rad}$.
8. Instrument: $w_F = \dfrac{10 \cdot 3.375}{3 \cdot 3024} \approx 0.00372\,\mathrm{m}$ and $\varphi_F = \dfrac{10 \cdot 2.25}{2 \cdot 3024} \approx 0.00372\,\mathrm{rad}$.
9. The equation is linear, so we add the contributions: $w = 0.00126 + 0.00372 = 0.00498\,\mathrm{m}$ and $\varphi = 0.00112 + 0.00372 = 0.00484\,\mathrm{rad}$.
10. The deflection is inversely proportional to $I$: $I_{\min} = 4.32 \cdot 10^{-8} \cdot \dfrac{4.98}{3} \approx 7.17 \cdot 10^{-8}\,\mathrm{m^4}$.
11. Answer: (a) $w_q = \dfrac{q L^4}{8 E I}$, $\varphi_q = \dfrac{q L^3}{6 E I}$; (b) the end sags by approximately $4.98\,\mathrm{mm}$ and rotates by $0.00484\,\mathrm{rad}$, with a quarter of the deflection contributed by its own weight; (c) $I \ge 7.17 \cdot 10^{-8}\,\mathrm{m^4}$.

### Task 2

Derive the differential equation of the deflection curve. State precisely the assumptions under which it holds, and justify the sign in it. Then justify why you must not use the condition $w'(0) = 0$ for a simply supported beam.

**Rešitev:**

1. In bending, a fibre at a distance $y$ from the neutral axis stretches by $\varepsilon = \dfrac{y}{\rho}$. Hooke's law gives $\sigma = E\varepsilon = \dfrac{E y}{\rho}$.
2. From bending we have $\sigma = \dfrac{M y}{I}$. We set them equal: $\dfrac{E y}{\rho} = \dfrac{M y}{I}$, so $\dfrac{1}{\rho} = \dfrac{M}{E I}$.
3. For a shallow curve (small rotations, $w'^2 \ll 1$) the curvature is $\dfrac{1}{\rho} \approx \lvert w'' \rvert$.
4. Sign: a positive $M$ puts the bottom fibres in tension, and the beam curves like a bowl: the middle is lower than the ends. Because we take $w$ as positive downwards, $w(x)$ has its largest value there, so $w'' < 0$. Therefore $E I\, w'' = -M(x)$.
5. Assumptions: plane cross-sections remain plane and perpendicular to the bent axis (hence $\varepsilon = y/\rho$), the material is linearly elastic (Hooke's law holds), the rotations are small, the deflection is caused only by the bending moment, $w$ is positive downwards and $M$ is positive if it puts the bottom fibres in tension.
6. Two integrations bring the constants $C_1$ and $C_2$, which are determined by the boundary conditions. At a fixed end both displacement and rotation are prevented: $w = 0$, $w' = 0$.
7. A pinned support prevents only displacement, but it allows rotation and does not transmit a moment: $w = 0$ holds (and $M = 0$), $w'$ is not known. For a simply supported beam the conditions are therefore $w(0) = 0$ and $w(L) = 0$.
8. Anyone who sets $w'(0) = 0$ is really calculating a beam that is rigidly fixed on the left. For a uniformly distributed load the true rotation at the support is $\varphi(0) = \dfrac{q L^3}{24 E I} \ne 0$; the tangent is horizontal at the middle, on the axis of symmetry.

### Task 3

A simply supported steel beam ($E = 210\,\mathrm{GPa}$, $I = 8.69 \cdot 10^{-6}\,\mathrm{m^4}$) of length $L = 4\,\mathrm{m}$ carries a force $F = 6\,\mathrm{kN}$ at its middle. (a) By integrating the equation of the deflection curve, derive the deflection under the force and the rotation at the support. (b) Calculate both. (c) By what factor would the deflection at the middle be smaller if the same load were distributed uniformly over the whole length?

**Rešitev:**

1. The reactions are $\dfrac{F}{2}$. For the left half, $0 \le x \le \dfrac{L}{2}$, we have $M(x) = \dfrac{F x}{2}$.
2. Equation of the deflection curve: $E I\, w'' = -\dfrac{F x}{2}$. It holds only on the left half, because $M(x)$ has a kink under the force.
3. First integration: $E I\, w' = -\dfrac{F x^2}{4} + C_1$. The beam and the load are symmetric, so $w'(L/2) = 0$ and $C_1 = \dfrac{F L^2}{16}$.
4. Second integration: $E I\, w = -\dfrac{F x^3}{12} + \dfrac{F L^2}{16}\,x + C_2$. From $w(0) = 0$ it follows that $C_2 = 0$.
5. At $x = \dfrac{L}{2}$: $E I\, w = -\dfrac{F L^3}{96} + \dfrac{F L^3}{32} = \dfrac{F L^3}{48}$. Rotation at the support: $\varphi(0) = \dfrac{C_1}{E I} = \dfrac{F L^2}{16 E I}$.
6. $E I = 2.1 \cdot 10^{11} \cdot 8.69 \cdot 10^{-6} = 1.8249 \cdot 10^{6}\,\mathrm{N\,m^2}$.
7. $w = \dfrac{6000 \cdot 64}{48 \cdot 1.8249 \cdot 10^{6}} \approx 0.00438\,\mathrm{m}$ and $\varphi(0) = \dfrac{6000 \cdot 16}{16 \cdot 1.8249 \cdot 10^{6}} \approx 0.00329\,\mathrm{rad}$.
8. A uniformly distributed load means $q = \dfrac{F}{L}$, so $w = \dfrac{5 q L^4}{384 E I} = \dfrac{5 F L^3}{384 E I}$. The ratio: $\dfrac{F L^3}{48 E I} : \dfrac{5 F L^3}{384 E I} = \dfrac{384}{5 \cdot 48} = 1.6$.
9. Answer: (a) $w(L/2) = \dfrac{F L^3}{48 E I}$, $\varphi(0) = \dfrac{F L^2}{16 E I}$; (b) approximately $4.38\,\mathrm{mm}$ and $0.00329\,\mathrm{rad}$; (c) the deflection would be smaller by a factor of $1.6$, approximately $2.74\,\mathrm{mm}$.

## Drugače: Na sliki

Imagine the antenna cantilever from the fixed end (left) to the free end (right), and below it four diagrams, one under another:

1. **Moment** $M$: a straight line from its largest value at the fixed end to zero at the free end.
2. **Curvature** $w''$: the same straight line, only divided by $E I$.
3. **Rotation** $w'$: a parabola that starts at zero at the fixed end and levels off at $\varphi_{\max}$ at the free end.
4. **Deflection** $w$: a cubic curve that starts horizontally and becomes steeper and steeper.

The rotation and the deflection are each the area under the previous diagram. The deflection along the cantilever, as fractions of $w_{\max}$:

| $x/L$ | $w/w_{\max}$ |
|---|---|
| 0.25 | 0.086 |
| 0.5 | 0.313 |
| 0.75 | 0.633 |
| 1 | 1 |

At half the length the deflection is less than a third of the final one. Most of the deflection arises because the rotation produced near the fixed end is carried along the whole length as if along a lever arm.

## Drugače: Bolj natančno

The exact curvature of a plane curve is

$$\frac{1}{\rho} = \frac{\lvert w'' \rvert}{\left(1 + w'^2\right)^{3/2}}$$

For a rotation $w' = 0.05$ the denominator is $1.0025^{1.5} \approx 1.0038$, so the error of the linear theory is below $0.4\,\%$. For large rotations (long thin antennas swinging in space), however, we need a nonlinear theory.

From the equilibrium of a small piece of the beam it follows that $V' = -q$ and $M' = V$, so $M'' = -q$. For constant $E I$ the fourth-order equation therefore holds

$$E I\, w'''' = q(x)$$

with four constants and two conditions at each end (free end: $M = 0$ and $V = 0$). This form is useful when the reactions are hard to calculate, for example for statically indeterminate beams.

The equation is linear, so **superposition** holds: the deflection due to several loads is the sum of the deflections due to each one separately. This is how we build up demanding cases from tabulated solutions.

## Preveri se

? What holds at the fixed end of a beam?
- $w = 0$ and $M = 0$
~ These are the conditions of a pinned support. A fixed end transmits a moment, so $M$ is not zero there.
+ $w = 0$ and $w' = 0$
- Only $w' = 0$, the deflection can be anything
~ A fixed end also prevents displacement, not just rotation.
- $M = 0$ and the shear force is zero
~ These are the conditions of a free end, not of a fixed one.
> A fixed end prevents displacement and rotation: $w = 0$, $w' = 0$.

? A cantilever: $F = 200\,\mathrm{N}$ at the end, $L = 2\,\mathrm{m}$, $E I = 4 \cdot 10^{4}\,\mathrm{N\,m^2}$. What is the deflection of the end?
- $20\,\mathrm{mm}$
~ The denominator contains $3$, not $2$; the $2$ is in the formula for the rotation.
+ $13.3\,\mathrm{mm}$
- $6.67\,\mathrm{mm}$
~ You get this with $L^2$ instead of $L^3$. The deflection grows with the cube of the length.
- $1.33\,\mathrm{mm}$
~ A conversion error: $0.0133\,\mathrm{m}$ is $13.3\,\mathrm{mm}$.
> $w_{\max} = \dfrac{200 \cdot 8}{3 \cdot 4 \cdot 10^{4}} \approx 0.0133\,\mathrm{m} = 13.3\,\mathrm{mm}$.

? Find the mistake. A student is solving a simply supported beam with a uniformly distributed load and writes: “I integrate $E I\, w'' = -M(x)$ twice. Because there is a support at $x = 0$, $w(0) = 0$ and $w'(0) = 0$ hold.”
- The moment should be the same along the whole length.
~ For a uniformly distributed load $M(x)$ is a parabola, not a constant; there is no mistake here.
+ A pinned support allows rotation; instead of $w'(0) = 0$ the student must use $w(L) = 0$.
- The student would need four boundary conditions.
~ You need four for the fourth-order equation. For $w'' = \ldots$ two are enough.
- The sign in the equation is wrong.
~ With $w$ downwards and a positive $M$, $E I\, w'' = -M$ is correct.
> The condition $w'(0) = 0$ holds only at a fixed end. At a pin only $w = 0$ holds; the other condition comes from the other support.

? What reduces the end deflection of a cantilever with a force at the end more: an $I$ twice as large or a cantilever shorter by $20\,\%$?
+ An $I$ twice as large: the deflection drops to $0.5$, with the shorter cantilever to $0.512$.
- The shorter cantilever, because the length appears cubed and the deflection would drop to $0.2^3$.
~ Shorter by $20\,\%$ means $0.8\,L$, so $0.8^3 = 0.512$, not $0.2^3$.
- Both the same, because the deflection is halved in both cases.
~ The difference is small, but it is not zero: $0.8^3 = 0.512$, which is slightly more than $0.5$.
> $w \propto L^3 / I$: a doubled $I$ gives $0.5$, a length $0.8\,L$ gives $0.512$. The doubled $I$ is slightly better.

? A diving board at a swimming pool is a cantilever. A diver first stands at the end of the board, then halfway along it. What fraction of the first deflection (under the diver at the end) is the deflection under the diver's feet in the second case?
- A half
~ The deflection is not linear in the length of the lever arm; this would be so only if it were proportional to $L$.
- A quarter
~ $L^2$ applies to the rotation, not to the deflection.
+ An eighth
- All of it, because the board is the same
~ What matters is the lever arm to the load: a shorter arm means a smaller moment over a shorter length.
> Under a load at a distance $a$ the deflection is $F a^3/(3 E I)$. For $a = L/2$ this is $(1/2)^3 = 1/8$ of the deflection at the end.

:::simboli
w | deflection | | m | positive downwards
x | coordinate along the beam | | m | from the fixed end or the left support
\varphi | rotation | \varphi = w' | rad |
\rho | radius of curvature | \frac{1}{\rho} = \frac{M}{EI} | m |
M | bending moment | | N\,m | positive if it puts the bottom fibres in tension
E | elastic modulus | | Pa |
I | second moment of area of the cross-section | | m^4 |
F | force at the free end | | N | in Example 3 $F = m\, g_L$
L | length of the beam | | m |
w_{\max} | maximum deflection | w_{\max} = \frac{F L^3}{3 E I} | m | cantilever with a force at the end
\varphi_{\max} | rotation of the free end | \varphi_{\max} = \frac{F L^2}{2 E I} | rad |
C_1, C_2 | constants of integration | | | from the boundary conditions
q | uniformly distributed load | | N/m |
m | mass of the camera | | kg |
g_L | gravitational acceleration on the Moon | | m/s^2 |
V | shear force | V = M' | N |
:::
