---
izvirnik: cccad84c3f1e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle to start with. In a coffee machine, the water is released by a solenoid valve: a coil is wound on an iron core that has a small air gap in it. When current flows, the field in the gap attracts an iron armature and the valve opens. The field lines run $100\,\mathrm{mm}$ through iron and only $1\,\mathrm{mm}$ through air. The relative permeability of the iron is $2000$.

Guess before you read on: which part of the path “uses up” most of the coil's ampere-turns? A hundred millimetres of iron or one millimetre of air? Estimate the share as well.

A similar puzzle hangs on the kitchen wall. A magnetic holder firmly grips a knife that touches it. If you tuck a folded tea towel in between, the knife slides off.

Both puzzles are solved by the **magnetic circuit**: the path of the magnetic flux through cores and gaps. You calculate it almost like a DC circuit. Engineers use the same tool to design electromagnets, relays, chokes, transformers and motors.

## Razlaga

We build the model from small pieces. Each one is followed by a short question. Answer it before you go on.

**1. Excitation.** From Ampère's law you know that $\oint \vec H \cdot \mathrm d\vec l$ around a closed path equals the current that the path encloses. A coil with $N$ turns and current $I$ passes through the loop of a field line $N$ times. This total current is the **magnetomotive force** (also called magnetic voltage):

$$\Theta = N I$$

The unit is the ampere; in practice we say “ampere-turns”. In the magnetic circuit the coil plays the role of the voltage source.

*Preveri:* a coil with $400$ turns carrying $0.5\,\mathrm{A}$ has $\Theta = {?}$ *(Odgovor: $200\,\mathrm{A}$.)*

**2. Flux.** Magnetic flux density $B$ is measured in teslas. When $B$ is uniform over the cross-section $A$, the **magnetic flux** is $\Phi = B A$. The unit is the weber, $1\,\mathrm{Wb} = 1\,\mathrm{T\,m^2}$.

The lines of the field $B$ are closed. The flux is therefore the same everywhere along an unbranched core, even where the cross-section changes. There the density $B$ changes, but the flux does not. In the magnetic circuit, flux plays the role of current.

*Preveri:* a core narrows from $4\,\mathrm{cm^2}$ to $2\,\mathrm{cm^2}$. What happens to $B$? *(Odgovor: it doubles, $\Phi$ stays the same.)*

**3. Reluctance.** Take a ring with mean field line length $l$, cross-section $A$ and permeability $\mu = \mu_0 \mu_{\mathrm{r}}$. Ampère's law gives $H l = N I$. Since $B = \mu H$ and $\Phi = B A$, it follows that $\Phi = \dfrac{\mu A}{l} \cdot N I$. We turn the fraction upside down and get the **reluctance** (magnetic resistance):

$$R_{\mathrm{m}} = \frac{l}{\mu_0 \mu_{\mathrm{r}} A}$$

The unit is $\mathrm{A/Wb}$, which is the same as $\mathrm{H}^{-1}$. Compare it with the resistance of a wire $R = \dfrac{l}{\gamma A}$: the length is in the numerator, the cross-section and the material property in the denominator. The role of the electrical conductivity $\gamma$ is played by the permeability $\mu$.

*Preveri:* you halve the cross-section of a core. What happens to $R_{\mathrm{m}}$? *(Odgovor: it doubles.)*

**4. Ohm's law for a magnetic circuit.** From the derivation in point 3 it follows directly that:

$$\Theta = R_{\mathrm{m}} \Phi$$

Across a section of the core, the **magnetic voltage drop** is $V_{\mathrm{m}} = R_{\mathrm{m}} \Phi = H l$. The analogy with an electric circuit:

| Electric circuit | Magnetic circuit | Unit |
|---|---|---|
| source voltage $U$ | $\Theta = N I$ | A |
| current $I$ | flux $\Phi$ | Wb |
| resistance $R$ | reluctance $R_{\mathrm{m}}$ | A/Wb |
| voltage drop $R I$ | $V_{\mathrm{m}} = H l$ | A |

*Preveri:* $\Theta = 300\,\mathrm{A}$, $R_{\mathrm{m}} = 10^6\,\mathrm{A/Wb}$. What is $\Phi$? *(Odgovor: $0.3\,\mathrm{mWb}$.)*

**5. Sections in series.** A core with a gap is a series connection of two reluctances, iron and air. The same flux passes through both, and the reluctances add up:

$$\Theta = (R_{\mathrm{Fe}} + R_\delta)\,\Phi$$

This is Kirchhoff's second law in magnetic form: the sum of the magnetic drops around a loop equals the excitation.

Now back to the puzzle. For equal cross-sections, the reluctances are in the ratio of the lengths divided by $\mu_{\mathrm{r}}$. Iron with a length of $100\,\mathrm{mm}$ and $\mu_{\mathrm{r}} = 2000$ has the same reluctance as $0.05\,\mathrm{mm}$ of air. The $1\,\mathrm{mm}$ gap is therefore “twenty times longer” than all of the iron.

:::premisli
What share of the ampere-turns does the gap in the puzzle use up? Predict it, then check with the ratio of the reluctances.
---
Approximately $95\,\%$, because $\dfrac{1}{1 + 0.05} \approx 0.952$. The magnetomotive force divides in the ratio of the reluctances, as in a voltage divider. The iron takes just under $5\,\%$.
:::

*Preveri:* wear increases the gap to $2\,\mathrm{mm}$, while $\Theta$ stays the same. How does the flux change? *(Odgovor: it is almost halved, the reluctance grows from $1.05$ to $2.05\,\mathrm{mm}$ of equivalent air.)*

**6. A branched circuit.** A core is often assembled from E-shaped and I-shaped laminations. It then has three limbs. The coil is on the centre limb, and in the yoke the flux divides into the left and right limbs. The place where the flux divides is a **junction** (like a node in a circuit). As much flux leaves the junction as enters it. This is Kirchhoff's first law for flux:

$$\Phi_{\mathrm{s}} = \Phi_1 + \Phi_2$$

The outer limbs have the same magnetic drop between the same two junctions, so they are connected in parallel. The equivalent reluctance is $R_{\mathrm{p}} = \dfrac{R_1 R_2}{R_1 + R_2}$. You solve the circuit like an electric one: equivalent reluctance, total flux, drop across the parallel branch, and finally the flux in each branch.

:::premisli
The outer limbs are identical, except that the right one has a gap. Why does each not get half of the flux? Which one gets more?
---
The flux divides in inverse proportion to the reluctances, like current between two parallel resistors. The gap greatly increases the reluctance of the right limb, so most of the flux goes through the left limb, which has no gap.
:::

*Preveri:* $R_1 = R_2$. What is $R_{\mathrm{p}}$? *(Odgovor: $R_1/2$.)*

**7. The limit of the model.** The relative permeability of iron is not constant. When $B$ exceeds approximately $1.5\,\mathrm{T}$, the iron saturates and $\mu_{\mathrm{r}}$ drops sharply. The linear law therefore holds as long as the iron is far from saturation. Always check $B$ in every section.

## Rešeni primeri

### Example 1: a ring core

A food processor has a choke in its power supply, wound on an iron ring. The mean field line length is $30\,\mathrm{cm}$, the cross-section $4\,\mathrm{cm^2}$, $\mu_{\mathrm{r}} = 1500$. The coil has $200$ turns and carries a direct current of $0.5\,\mathrm{A}$. What are the reluctance of the core and the flux?

**Podatki:** $l = 0.30\,\mathrm{m}$, $A = 4\,\mathrm{cm^2}$, $\mu_{\mathrm{r}} = 1500$, $N = 200$, $I = 0.5\,\mathrm{A}$, $\mu_0 = 4\pi \cdot 10^{-7}\,\mathrm{Vs/(Am)}$
**Iščemo:** reluctance $R_{\mathrm{m}}$ and flux $\Phi$

:::formula
$R_{\mathrm{m}} = \dfrac{l}{\mu_0 \mu_{\mathrm{r}} A}$, $\Phi = \dfrac{N I}{R_{\mathrm{m}}}$
:::

**Rešitev:**

1. We convert the cross-section to the base unit, since $1\,\mathrm{cm^2} = 10^{-4}\,\mathrm{m^2}$: $A = 4 \cdot 10^{-4}\,\mathrm{m^2}$.
2. Reluctance: $R_{\mathrm{m}} = \dfrac{0.30}{4\pi \cdot 10^{-7} \cdot 1500 \cdot 4 \cdot 10^{-4}}\,\mathrm{A/Wb} \approx 3.98 \cdot 10^{5}\,\mathrm{A/Wb}$.
3. Excitation: $\Theta = 200 \cdot 0.5\,\mathrm{A} = 100\,\mathrm{A}$.
4. Ohm's law: $\Phi = \dfrac{100\,\mathrm{A}}{3.98 \cdot 10^{5}\,\mathrm{A/Wb}} \approx 2.51 \cdot 10^{-4}\,\mathrm{Wb}$.
5. Check: $B = \dfrac{2.51 \cdot 10^{-4}\,\mathrm{Wb}}{4 \cdot 10^{-4}\,\mathrm{m^2}} \approx 0.63\,\mathrm{T}$. This is far below saturation, so a constant $\mu_{\mathrm{r}}$ is justified.
6. Answer: the reluctance of the core is approximately $3.98 \cdot 10^{5}\,\mathrm{A/Wb}$ and the flux approximately $0.25\,\mathrm{mWb}$.

### Example 2: the coffee machine valve

Now let us solve the puzzle with numbers. The valve core has $l_{\mathrm{Fe}} = 100\,\mathrm{mm}$, $\mu_{\mathrm{r}} = 2000$ and a gap $\delta = 1\,\mathrm{mm}$. The cross-section is $1\,\mathrm{cm^2}$ everywhere. For the armature to be attracted reliably, we need $B = 0.5\,\mathrm{T}$ in the gap. How many ampere-turns are needed? How many turns must the coil have if it may carry at most $0.25\,\mathrm{A}$? Neglect the fringing of the field lines at the gap.

**Podatki:** $l_{\mathrm{Fe}} = 0.1\,\mathrm{m}$, $\mu_{\mathrm{r}} = 2000$, $\delta = 10^{-3}\,\mathrm{m}$, $A = 10^{-4}\,\mathrm{m^2}$, $B = 0.5\,\mathrm{T}$, $I = 0.25\,\mathrm{A}$
**Iščemo:** magnetomotive force $\Theta$ and number of turns $N$

:::formula
$\Phi = B A$, $R_{\mathrm{Fe}} = \dfrac{l_{\mathrm{Fe}}}{\mu_0 \mu_{\mathrm{r}} A}$, $R_\delta = \dfrac{\delta}{\mu_0 A}$, $\Theta = (R_{\mathrm{Fe}} + R_\delta)\,\Phi$, $N = \dfrac{\Theta}{I}$
:::

**Rešitev:**

1. Flux: $\Phi = 0.5\,\mathrm{T} \cdot 10^{-4}\,\mathrm{m^2} = 5 \cdot 10^{-5}\,\mathrm{Wb}$. The two sections are in series, so the flux in the iron is the same.
2. Reluctance of the gap ($\mu_{\mathrm{r}} = 1$): $R_\delta = \dfrac{10^{-3}}{4\pi \cdot 10^{-7} \cdot 10^{-4}}\,\mathrm{A/Wb} \approx 7.958 \cdot 10^{6}\,\mathrm{A/Wb}$.
3. Reluctance of the iron: $R_{\mathrm{Fe}} = \dfrac{0.1}{4\pi \cdot 10^{-7} \cdot 2000 \cdot 10^{-4}}\,\mathrm{A/Wb} \approx 3.979 \cdot 10^{5}\,\mathrm{A/Wb}$, which is one twentieth of the reluctance of the gap.
4. Excitation: $\Theta = (3.979 \cdot 10^{5} + 7.958 \cdot 10^{6}) \cdot 5 \cdot 10^{-5}\,\mathrm{A} \approx 417.8\,\mathrm{A}$. Of this, the gap uses up $397.9\,\mathrm{A}$ and the iron only $19.9\,\mathrm{A}$.
5. Turns: $N = \dfrac{417.8\,\mathrm{A}}{0.25\,\mathrm{A}} \approx 1671.1$. We round up so that the density in the gap does not fall below the required value.
6. Answer: we need approximately $418\,\mathrm{A}$ of ampere-turns, that is, a coil with at least $1672$ turns. Almost all of the turns are “used up” by the one-millimetre gap.

### Example 3: an E-shaped core (branched circuit)

The choke in an induction hob has an E-shaped core. For a test, we pass a direct current through the coil on the centre limb. The reluctances of the limbs (with the corresponding parts of the yoke) are: centre $2 \cdot 10^{5}\,\mathrm{A/Wb}$, left $4 \cdot 10^{5}\,\mathrm{A/Wb}$, right with a gap $1.2 \cdot 10^{6}\,\mathrm{A/Wb}$. The coil has $300$ turns and the current is $2\,\mathrm{A}$. What are the fluxes in all three limbs?

**Podatki:** $N = 300$, $I = 2\,\mathrm{A}$, $R_{\mathrm{s}} = 2 \cdot 10^{5}\,\mathrm{A/Wb}$, $R_1 = 4 \cdot 10^{5}\,\mathrm{A/Wb}$, $R_2 = 1.2 \cdot 10^{6}\,\mathrm{A/Wb}$
**Iščemo:** fluxes $\Phi_{\mathrm{s}}$, $\Phi_1$ and $\Phi_2$

:::formula
$R_{\mathrm{p}} = \dfrac{R_1 R_2}{R_1 + R_2}$, $\Phi_{\mathrm{s}} = \dfrac{N I}{R_{\mathrm{s}} + R_{\mathrm{p}}}$, $V_{\mathrm{p}} = R_{\mathrm{p}} \Phi_{\mathrm{s}}$, $\Phi_1 = \dfrac{V_{\mathrm{p}}}{R_1}$, $\Phi_2 = \dfrac{V_{\mathrm{p}}}{R_2}$
:::

**Rešitev:**

1. Excitation: $\Theta = 300 \cdot 2\,\mathrm{A} = 600\,\mathrm{A}$.
2. The outer limbs connect the same two junctions, so they are in parallel: $R_{\mathrm{p}} = \dfrac{4 \cdot 10^{5} \cdot 1.2 \cdot 10^{6}}{4 \cdot 10^{5} + 1.2 \cdot 10^{6}}\,\mathrm{A/Wb} = 3 \cdot 10^{5}\,\mathrm{A/Wb}$.
3. The centre limb is in series with them: the total reluctance is $2 \cdot 10^{5} + 3 \cdot 10^{5} = 5 \cdot 10^{5}\,\mathrm{A/Wb}$.
4. Flux in the centre limb: $\Phi_{\mathrm{s}} = \dfrac{600\,\mathrm{A}}{5 \cdot 10^{5}\,\mathrm{A/Wb}} = 1.2 \cdot 10^{-3}\,\mathrm{Wb}$.
5. Magnetic drop across the outer limbs: $V_{\mathrm{p}} = 3 \cdot 10^{5} \cdot 1.2 \cdot 10^{-3}\,\mathrm{A} = 360\,\mathrm{A}$. The remaining $240\,\mathrm{A}$ is used up by the centre limb.
6. Fluxes in the outer limbs: $\Phi_1 = \dfrac{360\,\mathrm{A}}{4 \cdot 10^{5}\,\mathrm{A/Wb}} = 9 \cdot 10^{-4}\,\mathrm{Wb}$ and $\Phi_2 = \dfrac{360\,\mathrm{A}}{1.2 \cdot 10^{6}\,\mathrm{A/Wb}} = 3 \cdot 10^{-4}\,\mathrm{Wb}$.
7. Check with Kirchhoff's first law: $0.9 + 0.3 = 1.2\,\mathrm{mWb}$, which agrees with $\Phi_{\mathrm{s}}$.
8. Answer: the flux is $1.2\,\mathrm{mWb}$ in the centre limb, $0.9\,\mathrm{mWb}$ in the left limb and only $0.3\,\mathrm{mWb}$ in the right limb with the gap.

### Example 4: your turn

The same choke as in Example 3. What current do we need for the flux in the right limb (with the gap) to be $0.5\,\mathrm{mWb}$? This time the question is reversed: you start at the branch and work towards the coil.

**Podatki:** $N = 300$, $R_{\mathrm{s}} = 2 \cdot 10^{5}\,\mathrm{A/Wb}$, $R_1 = 4 \cdot 10^{5}\,\mathrm{A/Wb}$, $R_2 = 1.2 \cdot 10^{6}\,\mathrm{A/Wb}$, $\Phi_2 = 5 \cdot 10^{-4}\,\mathrm{Wb}$
**Iščemo:** current $I$

:::formula
$V_{\mathrm{p}} = R_2 \Phi_2$, $\Phi_1 = \dfrac{V_{\mathrm{p}}}{R_1}$, $\Phi_{\mathrm{s}} = \Phi_1 + \Phi_2$, $\Theta = R_{\mathrm{s}} \Phi_{\mathrm{s}} + V_{\mathrm{p}}$, $I = \dfrac{\Theta}{N}$
:::

**Rešitev:**

1. Drop across the right limb: $V_{\mathrm{p}} = 1.2 \cdot 10^{6} \cdot 5 \cdot 10^{-4}\,\mathrm{A} = 600\,\mathrm{A}$. The left limb has the same drop, because the two are in parallel.
2. Left limb: $\Phi_1 = \dfrac{600\,\mathrm{A}}{4 \cdot 10^{5}\,\mathrm{A/Wb}} = 1.5 \cdot 10^{-3}\,\mathrm{Wb}$.
3. Centre limb: $\Phi_{\mathrm{s}} = 1.5 \cdot 10^{-3} + 5 \cdot 10^{-4} = 2 \cdot 10^{-3}\,\mathrm{Wb}$.
4. Work out $\Theta$ and $I$ yourself, then check:

:::premisli
What are $\Theta$ and the current $I$?
---
The drop across the centre limb is $2 \cdot 10^{5} \cdot 2 \cdot 10^{-3}\,\mathrm{A} = 400\,\mathrm{A}$, so $\Theta = 400\,\mathrm{A} + 600\,\mathrm{A} = 1000\,\mathrm{A}$. The current is $I = \dfrac{1000\,\mathrm{A}}{300} \approx 3.33\,\mathrm{A}$.
:::

## Pogoste napake

- **“There is far more iron, so it dominates.”** The student compares the geometric lengths $100\,\mathrm{mm}$ and $1\,\mathrm{mm}$. Because $\mu_{\mathrm{r}}$ of iron is several thousand, the reluctance of the iron is many times smaller. Correction: convert the iron to the equivalent length of air $l_{\mathrm{Fe}}/\mu_{\mathrm{r}}$ and only then compare.
- **Adding up the densities $B$ at a junction.** If the limbs have different cross-sections, the densities are generally different too. It is the flux that is conserved, not the density. Correction: write Kirchhoff's law for $\Phi$, and calculate the density in each limb separately from $B = \Phi/A$.
- **The whole excitation on an outer limb.** The student simply divides $\Theta$ by $R_1$ and forgets that the centre limb uses up part of the magnetomotive force. In Example 3 this gives more flux in the branch than there is in the whole circuit. Correction: first the total reluctance and the total flux, then the drop $V_{\mathrm{p}}$ across the parallel branch.
- **Forgetting the turns or the unit conversion.** If you take $\Theta = I$, you get a flux that is $N$ times too small. If you insert the cross-section in $\mathrm{cm^2}$, you are wrong by a factor of $10^{4}$. Correction: $\Theta = N I$ and $1\,\mathrm{cm^2} = 10^{-4}\,\mathrm{m^2}$, $1\,\mathrm{mm} = 10^{-3}\,\mathrm{m}$.
- **A constant $\mu_{\mathrm{r}}$ at every density.** The result $B = 2.5\,\mathrm{T}$ in iron is not possible, because the iron is already saturated. Correction: check $B$; above approximately $1.5\,\mathrm{T}$ use the magnetisation curve.

## Povzetek

- A coil excites a magnetic circuit with the magnetomotive force $\Theta = N I$ (unit A).
- The reluctance of a section is $R_{\mathrm{m}} = \dfrac{l}{\mu_0 \mu_{\mathrm{r}} A}$ (unit A/Wb).
- Ohm's law for a magnetic circuit: $\Theta = R_{\mathrm{m}} \Phi$; the drop across a section is $V_{\mathrm{m}} = H l$.
- Sections in series: the reluctances add up, the flux is the same everywhere. The air gap usually has the largest reluctance.
- Branched circuit: at a junction $\sum \Phi = 0$ holds, and you calculate parallel branches like parallel resistors.
- The model is linear only as long as the iron is not saturated.

## Za izpit

You need to be able to state:
- the definitions of magnetomotive force $\Theta = N I$, flux $\Phi$ and reluctance $R_{\mathrm{m}}$ with units, and the analogy with an electric circuit;
- the derivation of $R_{\mathrm{m}} = \dfrac{l}{\mu_0 \mu_{\mathrm{r}} A}$ and of Ohm's law $\Theta = R_{\mathrm{m}} \Phi$ from Ampère's law for a ring;
- both of Kirchhoff's laws for a magnetic circuit and where they come from (Ampère's law, the field $B$ having no sources);
- the calculation for a core with a gap: series connection, equivalent length of air $l_{\mathrm{Fe}}/\mu_{\mathrm{r}}$, division of the magnetomotive force;
- the procedure for a branched circuit (equivalent reluctance, total flux, drop across the parallel branch, branch fluxes);
- the assumptions of the model (uniform density, no fringing, constant $\mu_{\mathrm{r}}$) and the calculation with the magnetisation curve when the iron is no longer linear.

### Task 1

An E-shaped core has $\mu_{\mathrm{r}} = 2000$. The centre limb is $8\,\mathrm{cm}$ long, has a cross-section of $6\,\mathrm{cm^2}$ and no gap. Each outer limb with its part of the yoke has a path length in iron of $24\,\mathrm{cm}$ and a cross-section of $3\,\mathrm{cm^2}$. The left limb has a gap $\delta_1 = 0.5\,\mathrm{mm}$ and the right limb a gap $\delta_2 = 1.5\,\mathrm{mm}$. A coil with $600$ turns is on the centre limb. Neglect fringing. (a) Calculate the reluctances of the centre, left and right limbs. (b) What current do you need for the density in the right gap to be $0.4\,\mathrm{T}$? (c) What are the densities in the left and centre limbs then, and is the linear model justified? (d) What share of the magnetic drop across the right limb does the gap use up?

**Rešitev:**

1. Centre limb: $R_{\mathrm{s}} = \dfrac{0.08}{4\pi \cdot 10^{-7} \cdot 2000 \cdot 6 \cdot 10^{-4}}\,\mathrm{A/Wb} \approx 5.31 \cdot 10^{4}\,\mathrm{A/Wb}$.
2. Iron of one outer limb: $R_{\mathrm{Fe}} = \dfrac{0.24}{4\pi \cdot 10^{-7} \cdot 2000 \cdot 3 \cdot 10^{-4}}\,\mathrm{A/Wb} \approx 3.18 \cdot 10^{5}\,\mathrm{A/Wb}$.
3. Gaps: $R_{\delta 1} = \dfrac{0.5 \cdot 10^{-3}}{4\pi \cdot 10^{-7} \cdot 3 \cdot 10^{-4}}\,\mathrm{A/Wb} \approx 1.326 \cdot 10^{6}\,\mathrm{A/Wb}$ and $R_{\delta 2} = \dfrac{1.5 \cdot 10^{-3}}{4\pi \cdot 10^{-7} \cdot 3 \cdot 10^{-4}}\,\mathrm{A/Wb} \approx 3.979 \cdot 10^{6}\,\mathrm{A/Wb}$.
4. The iron and the gap in a limb are in series: $R_1 = R_{\mathrm{Fe}} + R_{\delta 1} \approx 1.645 \cdot 10^{6}\,\mathrm{A/Wb}$, $R_2 = R_{\mathrm{Fe}} + R_{\delta 2} \approx 4.297 \cdot 10^{6}\,\mathrm{A/Wb}$.
5. Flux in the right limb: $\Phi_2 = 0.4\,\mathrm{T} \cdot 3 \cdot 10^{-4}\,\mathrm{m^2} = 1.2 \cdot 10^{-4}\,\mathrm{Wb}$.
6. Drop across the right limb (and therefore also across the left limb): $V_{\mathrm{p}} = R_2 \Phi_2 \approx 4.297 \cdot 10^{6} \cdot 1.2 \cdot 10^{-4}\,\mathrm{A} \approx 515.7\,\mathrm{A}$.
7. Left limb: $\Phi_1 = \dfrac{V_{\mathrm{p}}}{R_1} \approx \dfrac{515.7\,\mathrm{A}}{1.645 \cdot 10^{6}\,\mathrm{A/Wb}} \approx 3.135 \cdot 10^{-4}\,\mathrm{Wb}$.
8. Centre limb: $\Phi_{\mathrm{s}} = \Phi_1 + \Phi_2 \approx 4.335 \cdot 10^{-4}\,\mathrm{Wb}$; the drop across it is $R_{\mathrm{s}} \Phi_{\mathrm{s}} \approx 23.0\,\mathrm{A}$.
9. Excitation and current: $\Theta = R_{\mathrm{s}} \Phi_{\mathrm{s}} + V_{\mathrm{p}} \approx 23.0\,\mathrm{A} + 515.7\,\mathrm{A} = 538.7\,\mathrm{A}$, $I = \dfrac{\Theta}{N} = \dfrac{538.7\,\mathrm{A}}{600} \approx 0.90\,\mathrm{A}$.
10. Densities: left limb $B_1 = \dfrac{3.135 \cdot 10^{-4}\,\mathrm{Wb}}{3 \cdot 10^{-4}\,\mathrm{m^2}} \approx 1.05\,\mathrm{T}$, centre limb $B_{\mathrm{s}} = \dfrac{4.335 \cdot 10^{-4}\,\mathrm{Wb}}{6 \cdot 10^{-4}\,\mathrm{m^2}} \approx 0.72\,\mathrm{T}$. All the densities are below approximately $1.5\,\mathrm{T}$, so a constant $\mu_{\mathrm{r}}$ is justified.
11. Share of the gap in the right limb: $\dfrac{R_{\delta 2}}{R_2} \approx \dfrac{3.979}{4.297} \approx 0.93$.
12. Answer: $R_{\mathrm{s}} \approx 5.3 \cdot 10^{4}$, $R_1 \approx 1.64 \cdot 10^{6}$, $R_2 \approx 4.30 \cdot 10^{6}\,\mathrm{A/Wb}$; the current needed is approximately $0.90\,\mathrm{A}$; the density is $1.05\,\mathrm{T}$ in the left limb and $0.72\,\mathrm{T}$ in the centre limb, so the model is justified; the gap uses up about $93\,\%$ of the drop across the right limb. The left limb with the narrower gap carries $2.6$ times more flux than the right one.

### Task 2

Derive the density $B$ in the gap of an unbranched core with a constant cross-section, a path length in iron $l_{\mathrm{Fe}}$, relative permeability $\mu_{\mathrm{r}}$ and a gap $\delta$, excited by a coil with $N$ turns and current $I$. State the assumptions. Explain when you may neglect the iron and why the relationship between $B$ and $I$ is then linear, even though iron is not a linear material.

**Rešitev:**

1. Assumptions: the density is uniform over the cross-section, all of the flux stays in the core, and there is no fringing at the gap (the cross-section of the gap is equal to that of the iron).
2. The field $B$ has no sources, so the flux $\Phi$ through the iron and the gap is the same. Because the cross-section is the same, the density is the same too: $B_{\mathrm{Fe}} = B_\delta = B$.
3. The field strengths are different: $H_{\mathrm{Fe}} = \dfrac{B}{\mu_0 \mu_{\mathrm{r}}}$ and $H_\delta = \dfrac{B}{\mu_0}$. In the gap, $H$ is therefore $\mu_{\mathrm{r}}$ times greater.
4. Ampère's law along the mean field line: $H_{\mathrm{Fe}} l_{\mathrm{Fe}} + H_\delta \delta = N I$.
5. We substitute: $\dfrac{B}{\mu_0}\left(\dfrac{l_{\mathrm{Fe}}}{\mu_{\mathrm{r}}} + \delta\right) = N I$, so $B = \dfrac{\mu_0 N I}{\dfrac{l_{\mathrm{Fe}}}{\mu_{\mathrm{r}}} + \delta}$.
6. This is Ohm's law $\Theta = (R_{\mathrm{Fe}} + R_\delta)\,\Phi$ divided by the cross-section; $l_{\mathrm{Fe}}/\mu_{\mathrm{r}}$ is the equivalent length of air.
7. You may neglect the iron when $\dfrac{l_{\mathrm{Fe}}}{\mu_{\mathrm{r}}} \ll \delta$. Then $B \approx \dfrac{\mu_0 N I}{\delta}$.
8. $\mu_{\mathrm{r}}$ no longer appears in this expression. As long as the iron is not saturated (and $\mu_{\mathrm{r}}$ is large), the change of $\mu_{\mathrm{r}}$ with current has almost no effect on $B$: the circuit is determined by the air, which is linear. When the iron saturates, $l_{\mathrm{Fe}}/\mu_{\mathrm{r}}$ grows, the condition no longer holds and the relationship becomes curved.

### Task 3

A core made of electrical steel sheet has a path length in iron of $40\,\mathrm{cm}$, a constant cross-section and a gap of $0.8\,\mathrm{mm}$. The coil has $400$ turns. The magnetisation curve of the sheet is given by the points:

| $B$ (T) | $1.0$ | $1.2$ | $1.4$ | $1.6$ |
|---|---|---|---|---|
| $H$ (A/m) | $250$ | $400$ | $1000$ | $4000$ |

(a) What current do you need for $B = 1.2\,\mathrm{T}$ in the gap? (b) What current for $B = 1.6\,\mathrm{T}$? (c) What current for $1.6\,\mathrm{T}$ would be predicted by a linear model with a constant $\mu_{\mathrm{r}}$ determined at $1.2\,\mathrm{T}$? Explain the difference. Neglect fringing.

**Rešitev:**

1. The flux is given, so the calculation is direct: $\Theta = H_{\mathrm{Fe}} l_{\mathrm{Fe}} + \dfrac{B}{\mu_0}\,\delta$, where we read $H_{\mathrm{Fe}}$ from the table.
2. (a) Iron: $400\,\mathrm{A/m} \cdot 0.4\,\mathrm{m} = 160\,\mathrm{A}$. Gap: $\dfrac{1.2}{4\pi \cdot 10^{-7}} \cdot 0.8 \cdot 10^{-3}\,\mathrm{A} \approx 763.9\,\mathrm{A}$.
3. $\Theta \approx 160\,\mathrm{A} + 763.9\,\mathrm{A} = 923.9\,\mathrm{A}$, $I = \dfrac{923.9\,\mathrm{A}}{400} \approx 2.31\,\mathrm{A}$.
4. (b) Iron: $4000\,\mathrm{A/m} \cdot 0.4\,\mathrm{m} = 1600\,\mathrm{A}$. Gap: $\dfrac{1.6}{4\pi \cdot 10^{-7}} \cdot 0.8 \cdot 10^{-3}\,\mathrm{A} \approx 1018.6\,\mathrm{A}$.
5. $\Theta \approx 1600\,\mathrm{A} + 1018.6\,\mathrm{A} = 2618.6\,\mathrm{A}$, $I = \dfrac{2618.6\,\mathrm{A}}{400} \approx 6.55\,\mathrm{A}$.
6. (c) In the linear model $\Theta$ is proportional to $B$: $\Theta \approx 923.9\,\mathrm{A} \cdot \dfrac{1.6}{1.2} \approx 1231.9\,\mathrm{A}$, $I \approx \dfrac{1231.9\,\mathrm{A}}{400} \approx 3.08\,\mathrm{A}$.
7. Difference: at $1.2\,\mathrm{T}$ the iron uses up only $160\,\mathrm{A}$ out of $924\,\mathrm{A}$ (about $17\,\%$), but at $1.6\,\mathrm{T}$ it uses up $1600\,\mathrm{A}$ out of $2619\,\mathrm{A}$ (about $61\,\%$). The iron is saturated and its $\mu_{\mathrm{r}}$ has dropped from about $2390$ to about $320$, so the reluctance of the iron is no longer small compared with that of the gap.
8. Answer: for $1.2\,\mathrm{T}$ you need approximately $2.31\,\mathrm{A}$, for $1.6\,\mathrm{T}$ approximately $6.55\,\mathrm{A}$. The linear model would predict only $3.08\,\mathrm{A}$, less than half of what is needed: the density grows by a third, while the current grows to $2.8$ times its value.

## Drugače: Na sliki

We redraw the E-shaped core as an equivalent circuit. Each section of the same material and the same cross-section is one reluctance. Each gap is a reluctance of its own. The coil is the source.

:::risba skica
opis: Equivalent circuit of an E-shaped core. On the left is the source of magnetomotive force theta, equal to N times I. From it, at the top, the reluctance of the centre limb R s leads to the upper junction. Between the upper and lower junctions, the reluctance of the left limb R 1 and the reluctance of the right limb with the gap R 2 are connected in parallel. The flux phi s flows from the source through R s and divides at the upper junction into phi 1 and phi 2.
območje: 0; 0 .. 11; 6
črta: 1; 3,6 -> 1; 5 -> 2,5; 5
črta: 4,5; 5 -> 9; 5 -> 9; 3,8
črta: 9; 2,2 -> 9; 1 -> 1; 1 -> 1; 2,4
črta: 6; 5 -> 6; 3,8
črta: 6; 2,2 -> 6; 1
krog: 1; 3 | 0,6 | modra
pravokotnik: 2,5; 4,7 .. 4,5; 5,3 | oranžna
pravokotnik: 5,7; 2,2 .. 6,3; 3,8 | oranžna
pravokotnik: 8,7; 2,2 .. 9,3; 3,8 | oranžna
napis: 1; 3 | Θ | sredina | modra
napis: 3,5; 5,4 | R_s | nad
napis: 5,6; 3 | R_1 | levo
napis: 9,4; 3 | R_2 | desno
napis: 9,4; 2,4 | (gap) | desno
točka: 6; 5 | junction | nad
točka: 6; 1 | junction | pod
puščica: 4,7; 4,6 -> 5,7; 4,6 | Φ_s | pod | zelena
puščica: 6,6; 4,6 -> 6,6; 3,9 | Φ_1 | desno | zelena
puščica: 9,6; 4,8 -> 9,6; 4,1 | Φ_2 | desno | zelena
podnapis: Equivalent circuit of an E-shaped core: the source, the series reluctance of the centre limb and the parallel reluctances of the outer limbs.
:::

- On the left is the source $\Theta = N I$ with the reluctance of the centre limb $R_{\mathrm{s}}$.
- On the right, the reluctances of the outer limbs $R_1$ and $R_2$ are connected in parallel.
- The flux $\Phi_{\mathrm{s}}$ flows from the source and divides at the upper junction.

If you draw the field lines in the core itself, they are closed loops around both windows. They are denser in the left limb and sparser in the right limb with the gap. At the gap the field lines spread outwards a little. The equivalent circuit does not show this fringing.

## Drugače: Bolj natančno

**Where both of Kirchhoff's laws come from.** Ampère's law around a closed loop through the sections gives $\sum_k H_k l_k = N I$. Since $H_k l_k = V_{\mathrm{m},k}$, this is Kirchhoff's second law. The field $B$ has no sources: $\oint \vec B \cdot \mathrm d\vec A = 0$. For a surface around a junction, $\sum \Phi = 0$ therefore holds, which is Kirchhoff's first law.

**Assumptions.** The density is uniform over the cross-section, all of the flux stays in the core and there is no fringing at the gap. The first holds for thin cores. The second holds approximately, because $\mu_{\mathrm{Fe}} \gg \mu_0$, but never completely: part of the flux closes through the air (leakage flux). You can allow for fringing at the gap approximately by increasing the cross-section of the gap: for a rectangular cross-section $a \times b$ you take $(a + \delta)(b + \delta)$.

**Nonlinearity.** Real iron is described by the magnetisation curve $B(H)$. If the flux is given, the calculation is direct: in each section you calculate $B = \Phi/A$, read $H$ from the curve and add up $\sum H_k l_k = \Theta$. If $\Theta$ is given, the flux is not known in advance. For a core with a gap, $\Theta = H_{\mathrm{Fe}} l_{\mathrm{Fe}} + \dfrac{B}{\mu_0}\,\delta$ holds. This is a line in the $(H, B)$ plane; its intersection with the magnetisation curve is the operating point. Branched circuits are solved iteratively.

**Looking ahead.** When you meet inductance, you will see that the inductance of a coil on a core is $L = N^2/R_{\mathrm{m}}$. A gap therefore reduces the inductance, but at the same time makes it more stable, because the reluctance of air does not depend on the current.

## Preveri se

? Which statement about reluctance is correct?
- The reluctance is greater if the cross-section of the core is greater.
~ Here the role of the cross-section is reversed. A wider core offers the flux more room, so the reluctance is smaller, as with a thicker wire.
+ The reluctance is directly proportional to the path length and inversely proportional to the permeability and the cross-section.
- In an unbranched core the flux is greatest where the cross-section is smallest.
~ That is where the density $B$ is greatest, not the flux. In an unbranched core the flux is the same everywhere.
- The unit of reluctance is the weber.
~ The weber is the unit of flux. Reluctance is the quotient $\Theta/\Phi$, so its unit is $\mathrm{A/Wb}$.
> $R_{\mathrm{m}} = \dfrac{l}{\mu_0 \mu_{\mathrm{r}} A}$: a longer path increases it, a greater cross-section and a greater permeability reduce it.

? Cores A and B are identical: $l_{\mathrm{Fe}} = 0.2\,\mathrm{m}$, $\mu_{\mathrm{r}} = 1000$, the same cross-section and the same coil with the same current. Core B also has a gap of $0.8\,\mathrm{mm}$. How many times smaller is the flux in core B?
- Almost the same, since the gap is only $0.4\,\%$ of the length.
~ That would be so if air had the same permeability as iron. Air has $\mu_{\mathrm{r}} \approx 1$, so a short gap means a large reluctance.
- Approximately $4$ times.
~ The ratio of the gap to the air equivalent of the iron is indeed $4$, but core B has both reluctances in series: iron and gap.
+ Approximately $5$ times.
- Approximately $1000$ times.
~ The factor $\mu_{\mathrm{r}}$ applies when comparing sections of equal length, but here the lengths are different.
> The iron corresponds to $0.2\,\mathrm{m} / 1000 = 0.2\,\mathrm{mm}$ of air. Core B has the equivalent of $0.2 + 0.8 = 1.0\,\mathrm{mm}$ of air, so its reluctance is $5$ times greater and its flux $5$ times smaller.

? The core from Example 3 ($\Theta = 600\,\mathrm{A}$, $R_{\mathrm{s}} = 2 \cdot 10^{5}$, $R_1 = 4 \cdot 10^{5}$, $R_2 = 1.2 \cdot 10^{6}\,\mathrm{A/Wb}$). A classmate wrote: “$\Phi_1 = \dfrac{\Theta}{R_1} = \dfrac{600}{4 \cdot 10^{5}} = 1.5\,\mathrm{mWb}$.” Where is the mistake?
- The fraction is upside down, the correct form is $\Phi_1 = R_1 \Theta$.
~ Ohm's law is $\Phi = \Theta/R_{\mathrm{m}}$; dividing is correct. The mistake is in which magnetic voltage she inserted.
- She should have added the left and right limbs in series.
~ The outer limbs connect the same two junctions, so they are in parallel, not in series.
+ The whole $\Theta$ does not act on the left limb: part of it is used up by the centre limb, and only $360\,\mathrm{A}$ is across the left one.
- There is no mistake, the calculation is correct.
~ A flux of $1.5\,\mathrm{mWb}$ in one branch would be greater than the whole flux $1.2\,\mathrm{mWb}$, which violates Kirchhoff's first law.
> Correct: $\Phi_{\mathrm{s}} = 1.2\,\mathrm{mWb}$, $V_{\mathrm{p}} = 360\,\mathrm{A}$, $\Phi_1 = 360/(4 \cdot 10^{5}) = 0.9\,\mathrm{mWb}$.

? A coil with $250$ turns and a current of $2\,\mathrm{A}$ is on a core with a reluctance of $2.5 \cdot 10^{6}\,\mathrm{A/Wb}$. What is the flux?
- $0.8\,\mu\mathrm{Wb}$
~ This is $I/R_{\mathrm{m}}$: the number of turns is missing. The excitation is $\Theta = N I$.
+ $0.2\,\mathrm{mWb}$
- $1.25 \cdot 10^{9}\,\mathrm{Wb}$
~ This is the product $\Theta \cdot R_{\mathrm{m}}$. You get the flux by dividing, like the current in Ohm's law.
> $\Theta = 250 \cdot 2\,\mathrm{A} = 500\,\mathrm{A}$, $\Phi = \dfrac{500\,\mathrm{A}}{2.5 \cdot 10^{6}\,\mathrm{A/Wb}} = 2 \cdot 10^{-4}\,\mathrm{Wb}$.

? A knife is held firmly on a magnetic holder. When you insert a folded tea towel between the knife and the holder, the knife slides off. What is the main reason?
- The towel is an electrical insulator, so it stops the magnetic field.
~ Electrical conductivity has nothing to do with flux. What matters is the permeability, and that of textiles is the same as that of air.
- The magnet becomes demagnetised when it touches the towel.
~ When you remove the towel, the knife is held just as firmly again. The magnet has not changed; the circuit has.
+ The towel acts like an air gap with $\mu_{\mathrm{r}} \approx 1$, the reluctance of the circuit increases several times over and the flux through the knife drops.
- Flux cannot pass through the towel, so there is none in the knife.
~ Flux passes through air and fabric too, only the reluctance is greater. The knife still gets some, but too little.
> The holder, the knife and the gap form a series magnetic circuit. Just a few millimetres of material with $\mu_{\mathrm{r}} \approx 1$ have a greater reluctance than all of the iron, so the flux and the force drop sharply.

:::simboli
\Theta | magnetomotive force (excitation) | \Theta = N I | A | ampere-turns
N | number of turns of the coil | | –
I | current through the coil | I = \frac{\Theta}{N} | A
\Phi | magnetic flux | \Phi = B A | Wb
B | magnetic flux density | B = \frac{\Phi}{A} | T
A | cross-section of the core | | m^2
R_{\mathrm{m}} | reluctance (magnetic resistance) | R_{\mathrm{m}} = \frac{l}{\mu_0 \mu_{\mathrm{r}} A} | A/Wb
l | mean field line length | | m
\mu_0 | permeability of free space | | V\,s/(A\,m) | $4\pi \cdot 10^{-7}$
\mu_{\mathrm{r}} | relative permeability | | – | approximately 1 for air
R_{\mathrm{Fe}} | reluctance of the iron part | R_{\mathrm{Fe}} = \frac{l_{\mathrm{Fe}}}{\mu_0 \mu_{\mathrm{r}} A} | A/Wb
R_\delta | reluctance of the air gap | R_\delta = \frac{\delta}{\mu_0 A} | A/Wb
l_{\mathrm{Fe}} | path length in iron | | m
\delta | length of the air gap | | m
\Phi_{\mathrm{s}} | flux in the centre limb | \Phi_{\mathrm{s}} = \Phi_1 + \Phi_2 | Wb
\Phi_1 | flux in the left limb | \Phi_1 = \frac{V_{\mathrm{p}}}{R_1} | Wb
\Phi_2 | flux in the right limb (with the gap) | \Phi_2 = \frac{V_{\mathrm{p}}}{R_2} | Wb
R_{\mathrm{s}} | reluctance of the centre limb | | A/Wb
R_1 | reluctance of the left limb | | A/Wb
R_2 | reluctance of the right limb | | A/Wb
R_{\mathrm{p}} | equivalent reluctance of the outer limbs | R_{\mathrm{p}} = \frac{R_1 R_2}{R_1 + R_2} | A/Wb
V_{\mathrm{p}} | magnetic drop across the outer limbs | V_{\mathrm{p}} = R_{\mathrm{p}} \Phi_{\mathrm{s}} | A
V_{\mathrm{m}} | magnetic drop across a section | V_{\mathrm{m}} = H l | A
H | magnetic field strength | H = \frac{B}{\mu_0 \mu_{\mathrm{r}}} | A/m
:::
