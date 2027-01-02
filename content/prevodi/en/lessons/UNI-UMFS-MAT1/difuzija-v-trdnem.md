---
izvirnik: 1caa8773577f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At home, prepare jelly (gelatine) in two identical glasses and wait for it to set. Put a drop of food colouring on each. Place one glass in the fridge and leave the other in the room. After one hour and after four hours, hold a ruler against the side of the glass and measure how deep the colour has reached.

In the room you measure roughly this:

| time $t$ | depth of colouring |
|---|---|
| $1\,\mathrm{h}$ | $3\,\mathrm{mm}$ |
| $4\,\mathrm{h}$ | $6\,\mathrm{mm}$ |

In the fridge the colour has reached less deep after the same time. No one stirred, the jelly does not flow, and yet the colour travels. This is called **diffusion**: because of their random motion, particles spread from a place of high concentration towards a place of low concentration.

The same happens in rocks, but incomparably more slowly. Garnet crystals in metamorphic rocks have layers of different composition that are only partly blurred after millions of years; from this geologists work out how fast the rock cooled. In engineering we use diffusion to harden the surface of gears (carburising), to braze metals, and to understand why steel “ages” over time. For all this we need two things: how much substance passes through (Fick's laws) and how fast this happens at a given temperature (activation energy).

## Razlaga

From chemistry you know diffusion in a gas and in a liquid: the scent of perfume fills a room, sugar spreads through tea. Diffusion in a solid is the same idea, except that the atoms move differently. We will build the theory in four questions.

**1. How does an atom move at all?** In a liquid, molecules push freely past their neighbours. In a metal each atom sits in its own place in the crystal lattice and only vibrates about it. It moves only by a **jump** to a neighbouring site, and only if there is room there. There are two possible ways:

- **vacancy diffusion**: an atom jumps to a neighbouring empty lattice site (a **vacancy**); this is how atoms of similar size to the lattice atoms diffuse (Fe in Fe, Zn in Cu);
- **interstitial diffusion**: a small atom (C, N, H) jumps through the empty spaces *between* the lattice atoms (interstices); there are many of these, so this kind of diffusion is much faster.

:::premisli
The jelly from the introduction: after $1\,\mathrm{h}$ the colour had reached $3\,\mathrm{mm}$, and after $4\,\mathrm{h}$ it had reached $6\,\mathrm{mm}$. Predict the depth after $16\,\mathrm{h}$. What do you notice about the ratios of the times and the depths?
---
Approximately $12\,\mathrm{mm}$. When the time increases fourfold, the depth only doubles. The depth grows with the square root of time, not in direct proportion to time. Fick's second law will show this.
:::

**2. How much substance flows? Fick's first law.** In diffusion we want to know how much substance passes per second through one square metre of a surface. This is the **diffusion flux** $J$, in $\mathrm{kg/(m^2\,s)}$ or $\mathrm{atoms/(m^2\,s)}$. The flux is larger the more steeply the concentration $C$ changes with position $x$. The steepness is described by the **concentration gradient** $\dfrac{dC}{dx}$:

$$J = -D\,\frac{dC}{dx}$$

This is **Fick's first law**. The constant of proportionality $D$ is the **diffusion coefficient** in $\mathrm{m^2/s}$: it tells us how easily the substance moves through the material. The minus gives the direction: the substance flows *down* the concentration, from more to less. When the concentrations do not change with time (the **steady state**), for example for a gas that passes continuously through the flat wall of a vessel, the profile $C(x)$ in the wall is a straight line for constant $D$: the same flux must pass through every layer of the wall, so the gradient is the same everywhere.

**3. What if the profile changes? Fick's second law.** In carburising or in the jelly the concentration at each point changes with time. Then **Fick's second law** applies (for $D$ that does not depend on concentration):

$$\frac{\partial C}{\partial t} = D\,\frac{\partial^2 C}{\partial x^2}$$

The right-hand side measures the curvature of the profile: where the profile is strongly curved, the concentration changes fastest, and on a straight line it does not change. For the common case of a thick piece (the diffusion does not reach the other side), where the surface concentration is $C_s$ at all times and the concentration in the interior was initially $C_0$, the solution is:

$$\frac{C_x - C_0}{C_s - C_0} = 1 - \mathrm{erf}\left(\frac{x}{2\sqrt{D t}}\right)$$

Here $C_x$ is the concentration at depth $x$ after time $t$, and $\mathrm{erf}$ is the **error function**, which we read from a table:

| $z$ | $\mathrm{erf}(z)$ | $z$ | $\mathrm{erf}(z)$ |
|---|---|---|---|
| $0.2$ | $0.223$ | $0.8$ | $0.742$ |
| $0.4$ | $0.428$ | $1.0$ | $0.843$ |
| $0.477$ | $0.500$ | $1.5$ | $0.966$ |
| $0.6$ | $0.604$ | $2.0$ | $0.995$ |

The solution gives a rule for estimates: a given concentration is always reached at the same $\dfrac{x}{\sqrt{Dt}}$. The characteristic diffusion depth is therefore of the order of $x \approx \sqrt{D t}$. To go twice as deep you need four times as long. That is exactly what the jelly showed.

**4. How fast do the atoms jump? Activation energy.** During a jump an atom has to push its neighbours apart. For this it needs energy, which it obtains only occasionally, from thermal vibration. The smallest energy needed for a jump (per mole of atoms) is called the **activation energy** $Q$, in $\mathrm{J/mol}$. The fraction of atoms with enough energy increases strongly with temperature, so:

$$D = D_0\, e^{-Q/(RT)}$$

$D_0$ is the pre-exponential factor ($\mathrm{m^2/s}$), $R = 8.314\,\mathrm{J/(mol\,K)}$ is the universal gas constant, and $T$ is the temperature **in kelvins**. A larger $Q$ means (for the same $D_0$) slower diffusion and a stronger dependence on temperature. Interstitial carbon in iron ($Q \approx 87\,\mathrm{kJ/mol}$ in α-Fe) has a considerably lower activation energy than iron itself ($Q \approx 251\,\mathrm{kJ/mol}$).

For comparison with the familiar world:

| What diffuses | $D$ [$\mathrm{m^2/s}$] |
|---|---|
| dye in water or jelly, $20\,^\circ\mathrm{C}$ | about $10^{-9}$ |
| C in γ-Fe, $1000\,^\circ\mathrm{C}$ | $2 \cdot 10^{-11}$ |
| C in α-Fe, $20\,^\circ\mathrm{C}$ | $3 \cdot 10^{-22}$ |
| Fe in α-Fe, $500\,^\circ\mathrm{C}$ | $3 \cdot 10^{-21}$ |

:::premisli
Steel is carburised at $900\,^\circ\mathrm{C}$. If we raise the temperature to $1000\,^\circ\mathrm{C}$, the absolute temperature increases by only about $8.5\,\%$. Predict: does $D$ also increase by only this much? ($Q = 148\,\mathrm{kJ/mol}$)
---
No, it increases by a factor of about $3.3$. The temperature is in the exponent: $\dfrac{D_{1000}}{D_{900}} = e^{\frac{Q}{R}\left(\frac{1}{1173\,\mathrm{K}} - \frac{1}{1273\,\mathrm{K}}\right)} \approx e^{1.19} \approx 3.3$. That is why heat-treatment shops control the furnace temperature to within a few degrees.
:::

## Rešeni primeri

### Example 1: carbon flux through a steel plate

A steel plate at $700\,^\circ\mathrm{C}$ has a carbon-rich atmosphere on one side and a carbon-free atmosphere on the other. A steady state has been established. At a depth of $2\,\mathrm{mm}$ the carbon concentration is $1.5\,\mathrm{kg/m^3}$, and at a depth of $6\,\mathrm{mm}$ it is $0.5\,\mathrm{kg/m^3}$. The diffusion coefficient is $3 \cdot 10^{-11}\,\mathrm{m^2/s}$. What is the carbon flux, and how much carbon passes through $0.5\,\mathrm{m^2}$ of the plate in one hour?

**Podatki:** $x_1 = 2\,\mathrm{mm}$, $C_1 = 1.5\,\mathrm{kg/m^3}$, $x_2 = 6\,\mathrm{mm}$, $C_2 = 0.5\,\mathrm{kg/m^3}$, $D = 3 \cdot 10^{-11}\,\mathrm{m^2/s}$, $A = 0.5\,\mathrm{m^2}$, $t = 1\,\mathrm{h}$
**Iščemo:** the flux $J$ and the mass $m$

:::formula
$J = -D\,\dfrac{C_2 - C_1}{x_2 - x_1}$ (in the steady state the profile is a straight line), $\;m = J A t$
:::

**Rešitev:**

1. Distance in metres: $x_2 - x_1 = 4\,\mathrm{mm} = 0.004\,\mathrm{m}$.
2. Gradient: $(0.5 - 1.5) / 0.004 = -250\,\mathrm{kg/m^4}$; it is negative because the concentration falls with depth.
3. Flux: $J = -3 \cdot 10^{-11} \cdot (-250) = 7.5 \cdot 10^{-9}\,\mathrm{kg/(m^2\,s)}$; positive means “in the direction of larger $x$”, towards the carbon-poor side.
4. Mass: $m = 7.5 \cdot 10^{-9} \cdot 0.5 \cdot 3600 = 1.35 \cdot 10^{-5}\,\mathrm{kg}$.
5. Answer: the flux is $7.5 \cdot 10^{-9}\,\mathrm{kg/(m^2\,s)}$; in one hour $13.5\,\mathrm{mg}$ of carbon passes through $0.5\,\mathrm{m^2}$ of the plate.

### Example 2: the diffusion coefficient in carburising

What is the diffusion coefficient of carbon in austenite (γ-Fe) at $1000\,^\circ\mathrm{C}$? For this pair $D_0 = 2.3 \cdot 10^{-5}\,\mathrm{m^2/s}$ and $Q = 148\,\mathrm{kJ/mol}$.

**Podatki:** $D_0 = 2.3 \cdot 10^{-5}\,\mathrm{m^2/s}$, $Q = 148\,\mathrm{kJ/mol}$, $T = 1000\,^\circ\mathrm{C}$, $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** the diffusion coefficient $D$

:::formula
$D = D_0\, e^{-Q/(RT)}$
:::

**Rešitev:**

1. Temperature in kelvins: $T = 1000 + 273.15 = 1273.15\,\mathrm{K}$.
2. We make the units consistent: $Q = 148\,000\,\mathrm{J/mol}$, because $R$ is in joules.
3. $RT = 8.314 \cdot 1273.15 = 10\,585\,\mathrm{J/mol}$, so $Q/(RT) = 148\,000 / 10\,585 = 13.98$.
4. $e^{-13.98} \approx 8.48 \cdot 10^{-7}$.
5. $D = 2.3 \cdot 10^{-5} \cdot 8.48 \cdot 10^{-7} \approx 1.95 \cdot 10^{-11}\,\mathrm{m^2/s}$.
6. Answer: at $1000\,^\circ\mathrm{C}$ we have $D \approx 1.95 \cdot 10^{-11}\,\mathrm{m^2/s}$, approximately fifty times less than for a dye in water.

### Example 3: ageing of steel sheet in summer and in winter

Mild steel sheet slowly “ages” after rolling: free carbon atoms in α-Fe diffuse to defects in the crystal, so the sheet becomes harder and more difficult to form. The coils are stored in an unheated warehouse, where it is $35\,^\circ\mathrm{C}$ in summer and $-15\,^\circ\mathrm{C}$ in winter. How many times faster is the diffusion of carbon in summer than in winter? For C in α-Fe $Q = 87.4\,\mathrm{kJ/mol}$.

**Podatki:** $T_1 = 35\,^\circ\mathrm{C}$ (summer), $T_2 = -15\,^\circ\mathrm{C}$ (winter), $Q = 87.4\,\mathrm{kJ/mol}$, $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** the ratio $D_1 / D_2$

:::formula
$D_0$ cancels in the division: $\dfrac{D_1}{D_2} = e^{\frac{Q}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)}$
:::

**Rešitev:**

1. To kelvins: $T_1 = 308.15\,\mathrm{K}$, $T_2 = 258.15\,\mathrm{K}$.
2. Difference of the reciprocals: $1/258.15 - 1/308.15 = 6.285 \cdot 10^{-4}\,\mathrm{K^{-1}}$.
3. $Q/R = 87\,400 / 8.314 = 10\,512\,\mathrm{K}$.
4. Exponent: $10\,512 \cdot 6.285 \cdot 10^{-4} = 6.607$.
5. $D_1 / D_2 = e^{6.607} \approx 740$.
6. Answer: in summer the diffusion of carbon is about $740$ times faster. What happens in two years in winter conditions happens in roughly one day in summer conditions. That is why sheet that would have to wait over the summer is best processed as soon as possible.

### Example 4: your turn – how long to carburise a gear

A gear made of steel with $0.20\,\%$ carbon is carburised at $1000\,^\circ\mathrm{C}$. The atmosphere keeps the surface at a constant $1.20\,\%$ carbon. How long does it take for the carbon content at a depth of $0.5\,\mathrm{mm}$ to reach $0.70\,\%$? Use $D$ from Example 2.

**Podatki:** $C_0 = 0.20\,\%$, $C_s = 1.20\,\%$, $C_x = 0.70\,\%$, $x = 0.5\,\mathrm{mm}$, $D = 1.95 \cdot 10^{-11}\,\mathrm{m^2/s}$
**Iščemo:** the time $t$

:::formula
$\dfrac{C_x - C_0}{C_s - C_0} = 1 - \mathrm{erf}(z)$, $\;z = \dfrac{x}{2\sqrt{D t}}$, so $t = \dfrac{x^2}{4 D z^2}$
:::

**Rešitev:**

1. We calculate the left-hand side: $(0.70 - 0.20) / (1.20 - 0.20) = 0.5$.
2. So $1 - \mathrm{erf}(z) = 0.5$ and $\mathrm{erf}(z) = 0.5$; from the table $z = 0.477$.
3. Calculate $4 D z^2$ and then $t$ (convert the depth to metres), then check:

:::premisli
How long does the carburising take?
---
$x = 5 \cdot 10^{-4}\,\mathrm{m}$, $x^2 = 2.5 \cdot 10^{-7}\,\mathrm{m^2}$, $4 D z^2 = 4 \cdot 1.95 \cdot 10^{-11} \cdot 0.2275 = 1.775 \cdot 10^{-11}\,\mathrm{m^2/s}$, so $t \approx 1.41 \cdot 10^4\,\mathrm{s}$, which is approximately $3.9\,\mathrm{h}$. For twice the depth ($1\,\mathrm{mm}$) we would need four times as long, about $15.7\,\mathrm{h}$.
:::

## Pogoste napake

- **Celsius instead of kelvin.** In $e^{-Q/(RT)}$, $T$ must be in kelvins. With $1000$ instead of $1273.15$ you get $4 \cdot 10^{-13}$ for carbon in γ-Fe instead of $2 \cdot 10^{-11}\,\mathrm{m^2/s}$, almost fifty times too little.
- **“Temperature a little higher, diffusion a little faster.”** The dependence is exponential. A difference of just $50\,^\circ\mathrm{C}$ can mean a change in $D$ by a factor of several hundred, as Example 3 shows ($740$ times).
- **“Twice as long, twice as deep.”** The depth grows with $\sqrt{t}$. For a layer twice as deep you need four times the time.
- **Kilojoules with $R$ in joules.** $Q$ is usually given in $\mathrm{kJ/mol}$, but $R$ in $\mathrm{J/(mol\,K)}$. A forgotten conversion reduces the exponent by a factor of $1000$ and gives an absurdly large $D$.
- **“In a solid the atoms do not move.”** They move by jumping to empty sites or between atoms; it is only at low temperature that the jumps are rare.

## Povzetek

- Diffusion in a solid takes place by jumps of atoms: by vacancies (atoms of similar size) or interstitially (small atoms C, N, H, much faster).
- Fick's first law: $J = -D\,\dfrac{dC}{dx}$; the substance flows from higher to lower concentration; in the steady state the profile is a straight line.
- Fick's second law: $\dfrac{\partial C}{\partial t} = D\,\dfrac{\partial^2 C}{\partial x^2}$; for a constant surface concentration $\dfrac{C_x - C_0}{C_s - C_0} = 1 - \mathrm{erf}\left(\dfrac{x}{2\sqrt{Dt}}\right)$.
- Characteristic depth $x \approx \sqrt{Dt}$: twice the depth requires four times the time.
- $D = D_0\, e^{-Q/(RT)}$, $T$ in kelvins, $Q$ in $\mathrm{J/mol}$; the activation energy $Q$ is the energy needed for a jump, so $D$ grows exponentially with temperature.

## Za izpit

You must be able to explain:
- the definition of diffusion and the difference between vacancy and interstitial diffusion (which atoms, which is faster and why);
- Fick's first law $J = -D\,\dfrac{dC}{dx}$ with the meaning and units of all the quantities and the meaning of the minus sign;
- Fick's second law, its solution with the error function and the conditions for it (thick piece, constant $C_s$, initial $C_0$, $D$ independent of concentration);
- the derivation that the profile in the steady state is a straight line and that the depth grows with $\sqrt{t}$;
- the equation $D = D_0\, e^{-Q/(RT)}$, the meaning of the activation energy $Q$ and the derivation of the ratio $D_1/D_2$;
- how to obtain $Q$ and $D_0$ from the straight line of $\ln D$ against $\dfrac{1}{T}$.

### Task 1

For the diffusion of carbon in austenite the measured values are $D = 5.9 \cdot 10^{-12}\,\mathrm{m^2/s}$ at $900\,^\circ\mathrm{C}$ and $D = 5.4 \cdot 10^{-11}\,\mathrm{m^2/s}$ at $1100\,^\circ\mathrm{C}$. (a) Determine the activation energy $Q$. (b) Determine $D_0$. (c) Calculate $D$ at $950\,^\circ\mathrm{C}$. (d) A shaft made of steel with $0.20\,\%$ carbon is carburised at $950\,^\circ\mathrm{C}$; the atmosphere keeps the surface at $1.20\,\%$ carbon. How long does it take for the carbon content at a depth of $0.8\,\mathrm{mm}$ to reach $0.60\,\%$? Use the error function table from the explanation and $R = 8.314\,\mathrm{J/(mol\,K)}$.

**Rešitev:**

1. To kelvins: $T_1 = 1173.15\,\mathrm{K}$, $T_2 = 1373.15\,\mathrm{K}$.
2. We subtract the equations $\ln D = \ln D_0 - \dfrac{Q}{RT}$ at the two temperatures, and $D_0$ drops out: $\ln\dfrac{D_2}{D_1} = \dfrac{Q}{R}\left(\dfrac{1}{T_1} - \dfrac{1}{T_2}\right)$.
3. Left-hand side: $\dfrac{D_2}{D_1} = \dfrac{5.4 \cdot 10^{-11}}{5.9 \cdot 10^{-12}} = 9.153$, $\ln 9.153 = 2.214$.
4. Difference of the reciprocals: $1/1173.15 - 1/1373.15 = 1.2415 \cdot 10^{-4}\,\mathrm{K^{-1}}$.
5. $Q = \dfrac{8.314 \cdot 2.214}{1.2415 \cdot 10^{-4}} \approx 148\,300\,\mathrm{J/mol}$, rounded $Q \approx 148\,\mathrm{kJ/mol}$.
6. $D_0$ from the measurement at $900\,^\circ\mathrm{C}$: $\dfrac{Q}{RT_1} = \dfrac{148\,000}{8.314 \cdot 1173.15} = 15.17$, $e^{-15.17} = 2.58 \cdot 10^{-7}$, so $D_0 = \dfrac{5.9 \cdot 10^{-12}}{2.58 \cdot 10^{-7}} \approx 2.3 \cdot 10^{-5}\,\mathrm{m^2/s}$.
7. At $950\,^\circ\mathrm{C}$, $T = 1223.15\,\mathrm{K}$: $\dfrac{Q}{RT} = \dfrac{148\,000}{8.314 \cdot 1223.15} = 14.55$, $e^{-14.55} = 4.80 \cdot 10^{-7}$, $D = 2.3 \cdot 10^{-5} \cdot 4.80 \cdot 10^{-7} \approx 1.10 \cdot 10^{-11}\,\mathrm{m^2/s}$.
8. Carburising: $\dfrac{C_x - C_0}{C_s - C_0} = \dfrac{0.60 - 0.20}{1.20 - 0.20} = 0.40$, so $\mathrm{erf}(z) = 1 - 0.40 = 0.60$; from the table $z \approx 0.6$.
9. From $z = \dfrac{x}{2\sqrt{Dt}}$ it follows that $t = \dfrac{x^2}{4 D z^2}$. With $x = 8 \cdot 10^{-4}\,\mathrm{m}$ we have $x^2 = 6.4 \cdot 10^{-7}\,\mathrm{m^2}$ and $4 D z^2 = 4 \cdot 1.10 \cdot 10^{-11} \cdot 0.36 = 1.584 \cdot 10^{-11}\,\mathrm{m^2/s}$.
10. $t = \dfrac{6.4 \cdot 10^{-7}}{1.584 \cdot 10^{-11}} \approx 4.04 \cdot 10^4\,\mathrm{s}$, which is approximately $11.2\,\mathrm{h}$.
11. Answer: $Q \approx 148\,\mathrm{kJ/mol}$, $D_0 \approx 2.3 \cdot 10^{-5}\,\mathrm{m^2/s}$, $D(950\,^\circ\mathrm{C}) \approx 1.1 \cdot 10^{-11}\,\mathrm{m^2/s}$; the carburising takes about $11\,\mathrm{h}$.

### Task 2

Derive from Fick's laws: (a) that in the steady state with constant $D$ the concentration profile in a flat wall is a straight line and that the flux is $J = -D\,\dfrac{C_2 - C_1}{x_2 - x_1}$; (b) that the depth at which a chosen concentration is reached during carburising increases in proportion to $\sqrt{t}$. In (b) state the conditions under which the solution holds.

**Rešitev:**

1. The steady state means that the concentration does not change with time anywhere: $\dfrac{\partial C}{\partial t} = 0$.
2. From Fick's second law it follows that $D\,\dfrac{d^2 C}{dx^2} = 0$; since $D$ is not zero, $\dfrac{d^2 C}{dx^2} = 0$.
3. A function whose second derivative is zero is a straight line: $C(x) = a x + b$, and its derivative $\dfrac{dC}{dx} = a$ is the same everywhere.
4. The line passes through the points $(x_1, C_1)$ and $(x_2, C_2)$, so $a = \dfrac{C_2 - C_1}{x_2 - x_1}$. By Fick's first law $J = -D\,\dfrac{C_2 - C_1}{x_2 - x_1}$, the same in every layer of the wall.
5. For (b) the conditions are: the piece is thick (the diffusion does not reach the other side), the surface is at $C_s$ at all times, the concentration is initially $C_0$ everywhere, and $D$ does not depend on concentration. Then $\dfrac{C_x - C_0}{C_s - C_0} = 1 - \mathrm{erf}(z)$ with $z = \dfrac{x}{2\sqrt{Dt}}$.
6. The chosen concentration $C_x$ determines the left-hand side, and this determines exactly one value $z$, because the error function only increases with $z$.
7. From $z = \dfrac{x}{2\sqrt{Dt}}$ it follows that $x = 2 z \sqrt{D t}$. For constant $z$ and $D$, $x$ is proportional to $\sqrt{t}$, so $\dfrac{x_2}{x_1} = \sqrt{\dfrac{t_2}{t_1}}$.
8. Conclusion: in the steady state the gradient is the same everywhere and the flux is constant; in non-steady-state diffusion into a thick piece, twice the depth requires four times the time.

### Task 3

Gears are carburised for $4\,\mathrm{h}$ at $900\,^\circ\mathrm{C}$. The customer wants a layer twice as deep. The process engineer suggests: “Let us carburise for $8\,\mathrm{h}$ at the same temperature.” Justify whether the suggestion is right. Then calculate the temperature at which twice the depth would be reached in the same $4\,\mathrm{h}$ ($Q = 148\,\mathrm{kJ/mol}$, $R = 8.314\,\mathrm{J/(mol\,K)}$).

**Rešitev:**

1. The depth of a chosen concentration is $x = 2 z \sqrt{D t}$, so at the same temperature it is proportional to $\sqrt{t}$.
2. With twice the time the depth increases by a factor of $\sqrt{2} \approx 1.41$, that is, by only $41\,\%$. The suggestion is not right; at $900\,^\circ\mathrm{C}$ we would need $4 \cdot 4 = 16\,\mathrm{h}$.
3. For the same time the product $D t$ must be four times larger, so $\dfrac{D_2}{D_1} = 4$.
4. From $\dfrac{D_2}{D_1} = e^{\frac{Q}{R}\left(\frac{1}{T_1} - \frac{1}{T_2}\right)}$ it follows that $\dfrac{1}{T_2} = \dfrac{1}{T_1} - \dfrac{R \ln 4}{Q}$.
5. $T_1 = 1173.15\,\mathrm{K}$, $\dfrac{1}{T_1} = 8.524 \cdot 10^{-4}\,\mathrm{K^{-1}}$; $\dfrac{R \ln 4}{Q} = \dfrac{8.314 \cdot 1.386}{148\,000} = 7.79 \cdot 10^{-5}\,\mathrm{K^{-1}}$.
6. $\dfrac{1}{T_2} = 8.524 \cdot 10^{-4} - 0.779 \cdot 10^{-4} = 7.745 \cdot 10^{-4}\,\mathrm{K^{-1}}$, so $T_2 \approx 1291\,\mathrm{K}$, which is approximately $1018\,^\circ\mathrm{C}$.
7. Answer: doubling the time gives a layer only $1.41$ times deeper. Twice the depth in $4\,\mathrm{h}$ is reached at about $1020\,^\circ\mathrm{C}$; raising the temperature by approximately $120\,^\circ\mathrm{C}$ replaces a fourfold time.

## Drugače: Na sliki

If you take the logarithm of the equation $D = D_0\, e^{-Q/(RT)}$, you get

$$\ln D = \ln D_0 - \frac{Q}{R} \cdot \frac{1}{T}$$

Draw a graph with $\dfrac{1}{T}$ on the horizontal axis and $\ln D$ on the vertical axis. Measurements at different temperatures lie on a **straight line** that falls towards the right (lower temperatures are on the right). The gradient of the line is $-\dfrac{Q}{R}$.

- Steep line: large $Q$, diffusion is very sensitive to temperature (Fe in Fe).
- Shallow line: small $Q$ (C in Fe).

For the concentration profile, draw the $x$-axis pointing into the depth. In carburising the profile is initially a step: $C_s$ at the top, $C_0$ at the bottom. With time the step becomes rounded and “smears” into the depth; the point with the concentration halfway between $C_s$ and $C_0$ moves down more and more slowly, in proportion to $\sqrt{t}$.

## Drugače: Uporaba v stroki

In mechanical engineering we use diffusion to change the composition of a surface deliberately or to remove defects in the structure.

- **Carburising.** A gear made of steel with about $0.2\,\%$ carbon spends several hours at $900$ to $950\,^\circ\mathrm{C}$ in an atmosphere that keeps the surface at about $0.8\,\%$ carbon. A layer $0.5$ to $1.5\,\mathrm{mm}$ deep forms, which is hard after quenching, while the core stays tough. The process engineer sets the depth with the time: $x \approx \sqrt{Dt}$.
- **Nitriding.** Nitrogen is introduced at $500$ to $550\,^\circ\mathrm{C}$. Since $D$ is small at this temperature, a layer of $0.3\,\mathrm{mm}$ takes several tens of hours to form, but the part hardly distorts.
- **Homogenisation annealing.** In a casting, manganese, chromium and nickel are unevenly distributed. These atoms diffuse by vacancies and have a large $Q$, so the casting is annealed for ten hours or more at $1100$ to $1200\,^\circ\mathrm{C}$.
- **Hydrogen removal.** After zinc electroplating, high-strength bolts are baked for a few hours at about $200\,^\circ\mathrm{C}$. Small interstitial hydrogen diffuses out of the steel even at this temperature; otherwise the bolt would fail by brittle fracture under load.

## Preveri se

? Carbon diffuses into steel with $D = 1 \cdot 10^{-11}\,\mathrm{m^2/s}$. Approximately how deep does it get in one hour?
- about $0.00004\,\mathrm{mm}$
~ This is $D \cdot t = 3.6 \cdot 10^{-8}$ without the square root. The depth is $\sqrt{Dt}$; only the square root gives metres.
+ about $0.2\,\mathrm{mm}$
- about $0.003\,\mathrm{mm}$
~ This is $\sqrt{10^{-11} \cdot 1}$: you substituted the time in hours. The time must be in seconds, $1\,\mathrm{h} = 3600\,\mathrm{s}$.
> $\sqrt{Dt} = \sqrt{10^{-11} \cdot 3600} = \sqrt{3.6 \cdot 10^{-8}} \approx 1.9 \cdot 10^{-4}\,\mathrm{m}$, that is, about $0.2\,\mathrm{mm}$.

? Hydrogen diffuses through a steel wall in a steady state. Which table of concentrations at the depths $0$, $1$ and $2\,\mathrm{mm}$ corresponds to the steady state?
- $C = 1.2$; $0.6$; $0.5\,\mathrm{kg/m^3}$
~ This profile is curved. By Fick's second law a curved profile is still changing with time, so the state is not steady.
+ $C = 1.2$; $0.9$; $0.6\,\mathrm{kg/m^3}$
- $C = 0.6$; $0.6$; $0.6\,\mathrm{kg/m^3}$
~ If the concentration is the same everywhere, the gradient is zero, so the flux is zero too; no hydrogen would pass through.
> In the steady state the concentration does not change with time anywhere, so the profile is a straight line: an equal drop for every millimetre, here $0.3\,\mathrm{kg/m^3}$.

? Why does carbon diffuse in iron much faster than the iron atoms themselves?
- Because carbon is lighter, so at the same temperature it moves faster, just as in a gas.
~ Atoms in a solid do not fly freely as in a gas. What matters is whether an atom has somewhere to jump and how much energy it needs for this.
+ Because it is small and jumps through interstices, of which there are many, with a lower activation energy; iron has to wait for a vacancy.
- Because carbon has a higher concentration than iron.
~ Concentration determines the gradient and the flux, not the jump rate of an individual atom, which is described by $D$.
> Interstitial carbon in α-Fe has $Q \approx 87\,\mathrm{kJ/mol}$ and iron $Q \approx 251\,\mathrm{kJ/mol}$, so $D$ of carbon is many orders of magnitude larger.

? The flux through a plate is $6 \cdot 10^{-9}\,\mathrm{kg/(m^2\,s)}$, $D = 3 \cdot 10^{-11}\,\mathrm{m^2/s}$, and the concentration difference between the two sides is $0.8\,\mathrm{kg/m^3}$. How thick is the plate (steady state)?
- $6.25\,\mathrm{mm}$
~ You divided by $\Delta C$ instead of multiplying. From $J = D \dfrac{\Delta C}{\Delta x}$ it follows that $\Delta x = \dfrac{D\,\Delta C}{J}$.
- $0.4\,\mathrm{mm}$
~ A mistake in the powers of ten: $10^{-11} / 10^{-9} = 10^{-2}$, not $10^{-3}$.
+ $4\,\mathrm{mm}$
> $\Delta x = \dfrac{D\,\Delta C}{J} = \dfrac{3 \cdot 10^{-11} \cdot 0.8}{6 \cdot 10^{-9}} = 0.004\,\mathrm{m} = 4\,\mathrm{mm}$.

? A rubber balloon filled with helium goes flat after a few days, while an identical balloon filled with air lasts for weeks. What explains this best?
- Helium is lighter than air, so upthrust pushes it through the rubber.
~ Upthrust acts on the whole balloon, not on individual atoms in the wall. The gas passes through the wall by diffusion.
- The rubber reacts chemically with helium and breaks down.
~ Helium is a noble gas and does not react. The rubber stays intact.
+ Small helium atoms jump more easily through the spaces between the rubber chains, so their $D$ in rubber is larger.
> Just like carbon among iron atoms: a smaller particle needs less energy to jump through a solid, so it diffuses faster.

:::simboli
J | diffusion flux | J = -D\,\frac{dC}{dx} | kg/(m^2\,s) | substance through $1\,\mathrm{m^2}$ in $1\,\mathrm{s}$
D | diffusion coefficient | D = D_0\, e^{-Q/(RT)} | m^2/s
C | concentration | | kg/m^3 | or mass fraction in %
x | depth (position) in the material | | m
t | time | | s
D_0 | pre-exponential factor | | m^2/s
Q | activation energy | | J/mol | energy for a jump, per mole of atoms
R | universal gas constant | | J/(mol\,K) | $8.314$
T | temperature | | K | always in kelvins
C_s | concentration at the surface | | \% | constant during carburising
C_0 | initial concentration in the interior | | \%
C_x | concentration at depth $x$ after time $t$ | | \%
\mathrm{erf} | error function | | – | values from a table
z | argument of the error function | z = \frac{x}{2\sqrt{Dt}} | –
x_1, x_2 | depths of measurement | | m
C_1, C_2 | concentrations at the depths $x_1$ and $x_2$ | | kg/m^3
A | area of the plate | | m^2
m | mass of carbon that passes through | m = J A t | kg
T_1 | summer temperature | | K
T_2 | winter temperature | | K
D_1 | diffusion coefficient in summer | | m^2/s
D_2 | diffusion coefficient in winter | | m^2/s
d | symbol for the derivative | | | $\frac{dC}{dx}$ is the concentration gradient
e | Euler's number | | | $e \approx 2.718$
:::
