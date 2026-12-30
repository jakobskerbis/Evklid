---
izvirnik: cfb527358712
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Tie a key to a string and hang it so that the distance from where you hold the string to the middle of the key is $25\,\mathrm{cm}$. Move it slightly to one side and use the stopwatch on your phone to measure the time of ten oscillations. You will get about $10\,\mathrm{s}$, so one oscillation takes approximately $1\,\mathrm{s}$. Now lengthen the string to $1\,\mathrm{m}$, four times as much. Before you measure, guess: will ten oscillations take $40\,\mathrm{s}$? You measure about $20\,\mathrm{s}$. The pendulum is four times longer, but the period is only twice as long.

In the Matura, questions from all four years are mixed together: a pendulum, gravitation, an electric circuit, stars, photons. Many of them ask exactly what you have just measured: *by what factor* something changes if another quantity changes by some factor. An astronaut on the Moon, a planet further from the Sun, a star twice as hot. You can solve such questions in two lines if you know one rule. You will find it yourself, from a few examples.

## Razlaga

Let us start with the pendulum. The measurements you get at home (rounded) are in the table:

| Length $l$ | $l$ compared with the first | Period $T$ | $T$ compared with the first |
|---|---|---|---|
| $0.25\,\mathrm{m}$ | $1$ times | $1.0\,\mathrm{s}$ | $1$ times |
| $1.00\,\mathrm{m}$ | $4$ times | $2.0\,\mathrm{s}$ | $2$ times |
| $2.25\,\mathrm{m}$ | $9$ times | $3.0\,\mathrm{s}$ | $3$ times |

A string four times longer gives a period twice as long, one nine times longer a period three times as long. The period grows with the *square root* of the length. This agrees with the equation for a simple pendulum from the chapter on oscillations, $T = 2\pi\sqrt{l/g}$: the root is already in it.

:::premisli
What period do you predict for a string $4\,\mathrm{m}$ long? Work it out from the table, without the equation.
---
$4\,\mathrm{m}$ is $16$ times more than $0.25\,\mathrm{m}$, $\sqrt{16} = 4$, so the period is four times longer: approximately $4\,\mathrm{s}$.
:::

The same pattern is hidden in space. Look at four laws you met in different years and watch what happens when you double or quadruple the quantity on the right (we denote it by $x$):

| Law | How it depends | $x$ doubled | $x$ quadrupled |
|---|---|---|---|
| pendulum | $T \propto l^{1/2}$ | $\approx 1.41$ times | $2$ times |
| gravitational force, $r$ from the centre | $F \propto r^{-2}$ | $\tfrac14$ | $\tfrac{1}{16}$ |
| Stefan's law | $j \propto T^{4}$ | $16$ times | $256$ times |
| Kepler's third law | $T \propto a^{3/2}$ | $\approx 2.83$ times | $8$ times |

Read the sign $\propto$ as “is proportional to”. Notice two things. First: the factor by which the result changes is determined only by the **exponent**: $2^{-2} = \tfrac14$, $2^{4} = 16$, $4^{3/2} = 8$. Second: in none of the columns do you need $G$, $\sigma$, $\pi$ or the mass of the Sun. The constants are the same before and after doubling, so they cancel when you divide. (Careful: in Stefan's law $T$ is temperature, elsewhere it is time.)

This is the **method of ratios**. If a quantity $y$ is proportional to a power $x^n$, then:

$$\frac{y_2}{y_1} = \left(\frac{x_2}{x_1}\right)^{n}$$

The exponent can be negative (inverse proportion, gravitational force) or a fraction (square root, pendulum). If $y$ depends on several quantities, the ratios are multiplied. For the luminosity of a star $L = 4\pi R^2 \sigma T^4$ this means:

$$\frac{L_2}{L_1} = \left(\frac{R_2}{R_1}\right)^{2} \cdot \left(\frac{T_2}{T_1}\right)^{4}$$

:::premisli
For planets around the Sun we may use $T^2 = a^3$ (in years and a.e.) without $G$ and the mass of the Sun. Why may we not do this when comparing the Earth with a moon of Jupiter?
---
Only what is the same in both cases cancels. The constant $\dfrac{4\pi^2}{GM}$ contains the mass of the central body, and Jupiter has a different mass from the Sun. The ratio would also have to contain $\dfrac{M_\mathrm{J}}{M_\mathrm{S}}$.
:::

The same order of work helps you with every Matura question:

1. **Sketch and data.** Convert everything into base units: $\mathrm{km}$ into $\mathrm{m}$, $\mathrm{^\circ C}$ into $\mathrm{K}$, $\mathrm{mA}$ into $\mathrm{A}$, $\mathrm{eV}$ into $\mathrm{J}$.
2. **Which law.** Ask yourself which chapter the phenomenon comes from: motion, forces, energy, electricity, waves, the atom, the nucleus, space.
3. **Comparison or absolute value?** If the question says “by what factor”, “if we double”, or compares two bodies, use the method of ratios.
4. **Calculate with symbols first, then with numbers.** Carry the units along.
5. **Check the order of magnitude.** A period a minute long, or a star colder than the Earth, is a sign of a mistake.

## Rešeni primeri

### Example 1: how much an astronaut “weighs” above the Earth

An astronaut with a mass of $80\,\mathrm{kg}$ is on the surface of the Earth. What is the gravitational force on him at a height equal to two Earth radii? At the surface $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $m = 80\,\mathrm{kg}$, $g = 9.81\,\mathrm{m/s^2}$, height $h = 2R_Z$
**Iščemo:** the gravitational force $F_2$ at this height

:::formula
$F \propto r^{-2}$, so $\dfrac{F_2}{F_1} = \left(\dfrac{r_1}{r_2}\right)^2$, where $r$ is the distance from the **centre** of the Earth
:::

**Rešitev:**

1. At the surface: $F_1 = m g = 80 \cdot 9.81 = 784.8$, so $F_1 \approx 785\,\mathrm{N}$.
2. Distance from the centre: $r_1 = R_Z$, $r_2 = R_Z + 2R_Z = 3R_Z$. We add the height to the radius, because the law of gravitation measures the distance from the centre.
3. Ratio: $\dfrac{F_2}{F_1} = \left(\dfrac{1}{3}\right)^2 = \dfrac{1}{9}$.
4. $F_2 = \dfrac{784.8\,\mathrm{N}}{9} \approx 87.2\,\mathrm{N}$.
5. Answer: the gravitational force is approximately $87\,\mathrm{N}$, nine times smaller than at the surface, but by no means zero.

### Example 2: a pendulum on the Moon

A simple pendulum with a length of $1.00\,\mathrm{m}$ has a period of $2.01\,\mathrm{s}$ on the Earth, where $g_Z = 9.81\,\mathrm{m/s^2}$. An astronaut takes it to the Moon, where $g_L = 1.62\,\mathrm{m/s^2}$. What is its period there?

**Podatki:** $l = 1.00\,\mathrm{m}$, $T_Z = 2.01\,\mathrm{s}$, $g_Z = 9.81\,\mathrm{m/s^2}$, $g_L = 1.62\,\mathrm{m/s^2}$
**Iščemo:** the period $T_L$ on the Moon

:::formula
$T = 2\pi\sqrt{\dfrac{l}{g}}$, so $T \propto g^{-1/2}$ and $\dfrac{T_L}{T_Z} = \sqrt{\dfrac{g_Z}{g_L}}$
:::

**Rešitev:**

1. The length is the same, so $l$ and $2\pi$ cancel; only the dependence on $g$ remains.
2. The exponent is $-\tfrac12$: a smaller $g$ means a *longer* period, so $g_Z$ is in the numerator.
3. $\dfrac{g_Z}{g_L} = \dfrac{9.81}{1.62} \approx 6.06$ and $\sqrt{6.06} \approx 2.46$.
4. $T_L = 2.01\,\mathrm{s} \cdot 2.46 \approx 4.94\,\mathrm{s}$.
5. Answer: on the Moon the pendulum completes one oscillation in approximately $4.9\,\mathrm{s}$, two and a half times more slowly than on the Earth.

### Example 3: where a planet would be as warm as the Earth

A star has twice the surface temperature of the Sun but only half its radius. At what distance from it would a planet receive the same energy flux density as the Earth receives from the Sun at a distance of $1\,\mathrm{a.e.}$?

**Podatki:** $T_\mathrm{z} = 2\,T_S$, $R_\mathrm{z} = \tfrac12 R_S$, $d_Z = 1\,\mathrm{a.e.}$, the flux density $j$ is the same as at the Earth
**Iščemo:** the luminosity $L_\mathrm{z}$ compared with the Sun, then the distance $d$

:::formula
$L = 4\pi R^2 \sigma T^4$ and $j = \dfrac{L}{4\pi d^2}$
:::

**Rešitev:**

1. Ratio of the luminosities: $\dfrac{L_\mathrm{z}}{L_S} = \left(\tfrac12\right)^2 \cdot 2^4 = \tfrac14 \cdot 16 = 4$. The smaller radius reduces the luminosity, the higher temperature increases it greatly.
2. The flux density will be the same if $\dfrac{L}{d^2}$ is the same as for the Sun and the Earth: $\dfrac{4\,L_S}{d^2} = \dfrac{L_S}{(1\,\mathrm{a.e.})^2}$.
3. From this $d^2 = 4\,(\mathrm{a.e.})^2$, so $d = 2\,\mathrm{a.e.}$
4. Answer: the star radiates four times more than the Sun, so the planet would have to be twice as far away, $2\,\mathrm{a.e.}$

### Example 4 – your turn: a comet with an orbital period of 64 years

A comet orbits the Sun in $64$ years. What is the semi-major axis of its orbit?

**Podatki:** $T = 64\,\mathrm{years}$, the central body is the Sun
**Iščemo:** the semi-major axis $a$ in a.e.

:::formula
$T^2 = a^3$ (in years and a.e.), so $a = T^{2/3}$
:::

**Rešitev:**

1. We turn the law around: $a^3 = T^2$, so first we square, then take the cube root.
2. $T^2 = 64^2 = 4096$.
3. Calculate $a = \sqrt[3]{4096}$ yourself and check:

:::premisli
What is the semi-major axis?
---
$a = 16\,\mathrm{a.e.}$, because $16^3 = 4096$. The comet has a semi-major axis sixteen times larger than the Earth's, but an orbital period $64$ times longer, not $16$ times and not $4096$ times.
:::

## Pogoste napake

- **Linear reasoning.** “Twice the string, twice the period” sounds natural, but it only holds for the exponent $n = 1$. First find the exponent in the law, and only then draw a conclusion.
- **Ratio turned upside down.** For $T \propto g^{-1/2}$ a student multiplies by $\sqrt{1.62/9.81}$ and finds that a pendulum on the Moon swings faster (approximately $0.82\,\mathrm{s}$). A negative exponent means: larger $g$, shorter time. Check the direction by thinking before you calculate.
- **Degrees Celsius in a ratio.** In Stefan's law $\dfrac{60\,\mathrm{^\circ C}}{30\,\mathrm{^\circ C}} = 2$ does not mean $16$ times more radiation. The zero of the Celsius scale is not a true zero, so the ratio has no meaning. In kelvins it is $\left(\tfrac{333}{303}\right)^4 \approx 1.46$.
- **Height instead of distance from the centre.** At the height $h = R_Z$ we have $r = 2R_Z$, so the gravitational force is a quarter, not zero and not a half. The law of gravitation always measures from the centre.
- **The power inverted incorrectly.** From $T^2 = a^3$ it follows that $a = T^{2/3}$, not $T^{3/2}$ and not $T^{1/3}$. Check by substituting the result back into the original equation.

## Povzetek

- If $y \propto x^n$, then $\dfrac{y_2}{y_1} = \left(\dfrac{x_2}{x_1}\right)^n$; constants that are the same in both cases cancel.
- Powers from all four years: pendulum $T \propto \sqrt{l}$ and $T \propto 1/\sqrt{g}$; gravitation $F \propto 1/r^2$; Stefan $j \propto T^4$; luminosity $L \propto R^2 T^4$; flux density $j \propto 1/d^2$; Kepler $T^2 \propto a^3$; kinetic energy $W_k \propto v^2$.
- With several quantities, multiply the ratios of each one.
- Order of work: sketch and SI units, law, ratio or absolute value, calculation with symbols, check of the order of magnitude.
- Temperature in ratios always in kelvins, distance in gravitation always from the centre.

## Drugače: Korak za korakom s številkami

Does the method of ratios really give the same as the full calculation? Let us check for Mars, whose distance from the Sun is $1.52\,\mathrm{a.e.}$ Take $G = 6.67\cdot10^{-11}\,\mathrm{N\,m^2/kg^2}$, $M_S = 1.99\cdot10^{30}\,\mathrm{kg}$ and $1\,\mathrm{a.e.} \approx 1.50\cdot10^{11}\,\mathrm{m}$.

**Full calculation** with $T = 2\pi\sqrt{\dfrac{a^3}{G M_S}}$:

1. $a = 1.52 \cdot 1.50\cdot10^{11}\,\mathrm{m} = 2.28\cdot10^{11}\,\mathrm{m}$.
2. $a^3 \approx 1.185\cdot10^{34}\,\mathrm{m^3}$ and $G M_S \approx 1.327\cdot10^{20}\,\mathrm{m^3/s^2}$.
3. $\dfrac{a^3}{G M_S} \approx 8.93\cdot10^{13}\,\mathrm{s^2}$, the square root is approximately $9.45\cdot10^{6}\,\mathrm{s}$.
4. $T_M \approx 2\pi \cdot 9.45\cdot10^{6}\,\mathrm{s} \approx 5.94\cdot10^{7}\,\mathrm{s}$.
5. The same calculation for the Earth ($a = 1.50\cdot10^{11}\,\mathrm{m}$) gives $T_Z \approx 3.17\cdot10^{7}\,\mathrm{s}$.
6. $\dfrac{T_M}{T_Z} = \dfrac{5.94}{3.17} \approx 1.87$.

**The method of ratios** in one line: $T_M = 1.52^{3/2} \approx 1.87$ years.

The result is the same, except that we avoided five powers of ten and three constants. In the Matura this means less time and fewer opportunities for mistakes.

## Drugače: Kot zgodba

The astronaut Maja lands on Mars. The computer that would tell her the gravitational acceleration is broken, and she needs it to calculate the take-off. In the tool kit she finds a rope and hangs it up with a hammer at the end, so that the pendulum is $1.00\,\mathrm{m}$ long.

She remembers that on the Earth such a pendulum would complete one oscillation in $2.01\,\mathrm{s}$. She measures the time of ten oscillations, $32.6\,\mathrm{s}$, so one oscillation takes $3.26\,\mathrm{s}$. The period is longer by a factor of $\dfrac{3.26}{2.01} \approx 1.62$.

Because $T \propto g^{-1/2}$, $g$ is smaller by the square of this factor: $1.62^2 \approx 2.62$. So $g_M \approx \dfrac{9.81}{2.62} \approx 3.74\,\mathrm{m/s^2}$. When the computer starts up again, it shows $3.71\,\mathrm{m/s^2}$. Maja smiles: good enough for a rope and a hammer. All she needed was one measurement and one exponent.

## Preveri se

? Which table fits Stefan's law $j = \sigma T^4$? The temperatures are $1000$, $2000$ and $3000\,\mathrm{K}$, and the flux densities are given as multiples of the first.
- $1$; $2$; $3$
~ This would be true for direct proportion. In Stefan's law the temperature is raised to the fourth power.
- $1$; $4$; $9$
~ This is a square, as in $L \propto R^2$ or $W_k \propto v^2$, not as for temperature.
- $1$; $8$; $27$
~ This is a cube, like $a^3$ in Kepler's law.
+ $1$; $16$; $81$
> $2^4 = 16$ and $3^4 = 81$: twice the temperature gives sixteen times the flux density.

? Why must we not enter temperatures in $\mathrm{^\circ C}$ when comparing with Stefan's law?
- Because the kelvin is an SI unit, while the degree Celsius is not allowed in any equation.
~ We may use degrees Celsius for temperature differences ($\Delta T$ is the same in both). The problem is in the ratio.
+ Because $j$ is proportional to $T^4$ only for absolute temperature; the zero of the Celsius scale is not a true zero, so the ratio of degrees has no meaning.
- Because we would get a negative flux density.
~ $T^4$ is never negative, even for a negative temperature in $\mathrm{^\circ C}$. It is the ratio that is wrong, not the sign.
> At $0\,\mathrm{^\circ C}$ a body still radiates, since its temperature is $273\,\mathrm{K}$. The proportionality holds only from absolute zero.

? Estimate: on the Earth a stone falls from a height of $20\,\mathrm{m}$ in approximately $2\,\mathrm{s}$. How long would it take to fall from the same height on the Moon ($g_L \approx 1.6\,\mathrm{m/s^2}$)?
- approximately $0.8\,\mathrm{s}$
~ The ratio is upside down. A smaller $g$ means slower falling, so a longer time.
- approximately $2\,\mathrm{s}$
~ The time of fall depends on $g$: $t = \sqrt{2h/g}$.
+ approximately $5\,\mathrm{s}$
- approximately $12\,\mathrm{s}$
~ $g$ is indeed six times smaller, but the time is proportional to $g^{-1/2}$, so it is only longer by a factor of $\sqrt{6}$.
> $t \propto g^{-1/2}$: $\sqrt{9.81/1.6} \approx 2.5$, so $2\,\mathrm{s} \cdot 2.5 \approx 5\,\mathrm{s}$.

? A planet orbits the Sun in $27$ years. What is the semi-major axis of its orbit?
- $27\,\mathrm{a.e.}$
~ This is linear reasoning. According to Kepler, $a^3 = T^2$.
- $3\,\mathrm{a.e.}$
~ This is only the cube root of $27$; you forgot to square the orbital period.
- $140\,\mathrm{a.e.}$
~ This is $27^{3/2}$, the power inverted incorrectly. The correct one is $a = T^{2/3}$.
+ $9\,\mathrm{a.e.}$
> $a = T^{2/3} = 27^{2/3} = 9$. Check: $9^3 = 729 = 27^2$.

? A heater with a power of $P = \dfrac{U^2}{R}$ is connected to half the voltage. The resistance stays the same. What is the new power?
- Half the previous one.
~ The power is proportional to the square of the voltage, not to the voltage.
- The same, because the power is written on the heater.
~ What is written on the heater is the power at the rated voltage. At a different voltage it is different.
- Twice as large, because a larger current flows at a lower voltage.
~ At constant resistance a lower voltage gives a smaller current ($I = U/R$), not a larger one.
+ A quarter of the previous one.
> $P \propto U^2$, so $\left(\tfrac12\right)^2 = \tfrac14$. The method of ratios works in electricity too, not only in space.

? An astronaut has a mass of $60\,\mathrm{kg}$. What gravitational force acts on him at a height $h = \tfrac12 R_Z$ above the surface of the Earth? Take $g = 9.81\,\mathrm{m/s^2}$. (To the nearest newton.)
= 262 N | 1
~ 392 | The force falls with the square of the distance: $\left(\tfrac{1}{1.5}\right)^2 = \tfrac{1}{2.25}$, not $\tfrac{1}{1.5}$.
~ 589 | This is the weight at the surface. At the height $\tfrac12 R_Z$ the astronaut is $1.5$ times further from the centre.
~ 2354 | You measured the distance from the surface ($r = \tfrac12 R_Z$). The law of gravitation measures from the centre: $r = R_Z + \tfrac12 R_Z$.
> $r_2 = R_Z + \tfrac12 R_Z = 1.5\,R_Z$, so $F_2 = m g \left(\dfrac{R_Z}{1.5\,R_Z}\right)^2 = \dfrac{60\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2}}{2.25} \approx 262\,\mathrm{N}$.

? On the Earth a pendulum has a period of $1.2\,\mathrm{s}$. We increase the length of the pendulum by a factor of $9$ and take it to a planet with four times the gravitational acceleration. What is the period there?
= 1.8 s | 0.01
~ 2.7 | You forgot to take the square root: $T \propto \sqrt{\dfrac{l}{g}}$, so the factor is $\sqrt{\dfrac{9}{4}} = 1.5$.
~ 3.6 | You only took the longer pendulum into account. A larger $g$ shortens the period.
~ 0.8 | You turned the ratio upside down: a longer pendulum swings more slowly, a larger $g$ makes it swing faster.
> $\dfrac{T_2}{T_1} = \sqrt{\dfrac{l_2}{l_1}} \cdot \sqrt{\dfrac{g_1}{g_2}} = \sqrt{9} \cdot \sqrt{\tfrac14} = 1.5$, $T_2 = 1.5 \cdot 1.2\,\mathrm{s} = 1.8\,\mathrm{s}$.

:::simboli
y | any quantity we are comparing | | | depends on $x^n$
x | quantity on which $y$ depends | | |
n | exponent in the law | | – | can be negative or a fraction
y_1, y_2 | values of $y$ in the first and second cases | | |
x_1, x_2 | values of $x$ in the first and second cases | | |
L, L_1, L_2 | luminosity of a star | L = 4\pi R^2 \sigma T^4 | W |
L_\mathrm{z} | luminosity of the other star | | W |
L_S | luminosity of the Sun | | W | $3.85\cdot10^{26}\,\mathrm{W}$
R, R_1, R_2 | radius of a star | | m | for the heater, however, resistance in $\Omega$
R_Z | radius of the Earth | | m |
T | period of oscillation or orbital period | T = 2\pi\sqrt{l/g} | s | for stars, however, temperature in K
T_1, T_2 | surface temperature of a star | | K | always in kelvins
T_\mathrm{z}, T_S | surface temperature of the other star and of the Sun | | K | always in kelvins
T_Z | period on the Earth | | s | in the calculation for Mars, the orbital period of the Earth
T_L | period on the Moon | | s |
T_M | orbital period of Mars | | s |
\sigma | Stefan constant | | W/(m^2\,K^4) | $5.67\cdot10^{-8}$
j | energy flux density | j = \frac{L}{4\pi d^2} | W/m^2 |
d | distance from the star | | m | often in a.e.
l | length of the pendulum | | m |
g | gravitational acceleration | | m/s^2 |
g_Z | gravitational acceleration on the Earth | | m/s^2 | $9.81\,\mathrm{m/s^2}$
g_L | gravitational acceleration on the Moon | | m/s^2 | $1.62\,\mathrm{m/s^2}$
F, F_1, F_2 | gravitational force | F = \frac{G m M}{r^2} | N |
r, r_1, r_2 | distance from the centre of the Earth | | m |
a | semi-major axis of the orbit | | a.e. | in $T^2 = a^3$ in a.e., in the full calculation in m
G | gravitational constant | | N\,m^2/kg^2 | $6.67\cdot10^{-11}$
M_S | mass of the Sun | | kg | $1.99\cdot10^{30}\,\mathrm{kg}$
:::
