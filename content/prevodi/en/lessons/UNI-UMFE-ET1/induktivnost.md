---
izvirnik: 9c030e781685
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a physics lab course an electromagnet holds a steel ball until the computer triggers a measurement of free fall. The current through the coil of the electromagnet is switched on and off by a transistor. After a few days the transistor fails, although the current is only $60\,\mathrm{mA}$ and the transistor is made for $40\,\mathrm{V}$. On switching off, a meter shows a spike of several hundred or even a thousand volts across the coil. Where does such a voltage come from when the source supplies only $12\,\mathrm{V}$? And why does a single diode in parallel with the coil solve the problem?

The answer lies in a property that every coil has: **inductance**. A coil opposes every change of current and stores energy in its magnetic field, and this energy has to go somewhere when the current is switched off.

## Razlaga

### An example: the toroid in the lab

A ring of electrical steel is wound with $N = 500$ turns. The mean length of a field line is $l = 10\,\mathrm{cm}$, the cross-section $A = 1.0\,\mathrm{cm^2}$, the relative permeability $\mu_r = 1000$. From the lesson on magnetic circuits we know how to calculate the flux:

1. the reluctance is $R_m = l/(\mu_0\mu_r A) \approx 7.96 \cdot 10^5\,\mathrm{A/Wb}$;
2. at a current $I$ the magnetomotive force is $NI$ and the flux is $\Phi = NI/R_m$.

Each of the $500$ turns encloses this flux. If we change the current, a voltage is induced in every turn. In total this is $N\,\mathrm{d}\Phi/\mathrm{d}t = (N^2/R_m)\,\mathrm{d}I/\mathrm{d}t$. The voltage is therefore proportional to the rate of change of the current, and the constant of proportionality $N^2/R_m \approx 0.314\,\mathrm{H}$ depends only on the winding and the core. This constant is the inductance.

### Self-inductance

**Definition.** The **flux linkage** (linked magnetic flux) of a coil is the sum of the fluxes through all its turns, $\Psi = N\Phi$ if all the turns enclose the same flux. The **self-inductance** is the ratio

$$L = \frac{\Psi}{I}.$$

The unit is the henry: $1\,\mathrm{H} = 1\,\mathrm{Wb/A} = 1\,\mathrm{V\,s/A}$. In a linear medium (without saturation of the iron) $L$ does not depend on the current.

The voltage across the coil follows from the law of induction. With the passive sign convention (the current flows into the terminal at the higher potential)

$$u = L\,\frac{\mathrm{d}i}{\mathrm{d}t}.$$

The voltage is therefore not proportional to the current but to its rate of change. At a constant current an ideal coil has no voltage; when the current is switched off quickly, however, $\mathrm{d}i/\mathrm{d}t$ is enormous.

**Inductance from the magnetic circuit.** For a coil with $N$ turns on a circuit with reluctance $R_m$ we have $\Psi = N \cdot NI/R_m$, so

$$L = \frac{N^2}{R_m}.$$

The inductance grows with the square of the number of turns: twice as many turns means twice the magnetomotive force and twice as many turns enclosing the flux. For a toroid or a long coil with cross-section $A$ and length $l$ we have $L = \mu_0\mu_r N^2 A/l$.

:::premisli
We cut an air gap only $1\,\mathrm{mm}$ long into the core of the toroid. Does the inductance decrease by $1\,\%$ (because the gap is $1\,\%$ of the length) or by more? Why?
---
By much more. The gap has the permeability of air, so its reluctance is the same as that of $1000\,\mathrm{mm}$ of iron. The total reluctance rises from $7.96 \cdot 10^5$ to about $8.75 \cdot 10^6\,\mathrm{A/Wb}$, and the inductance drops almost elevenfold.
:::

### Mutual inductance

Let us put a second winding with $N_2$ turns on the same core. The current $i_1$ in the first winding creates a flux that is partly enclosed by the second one as well.

:::risba skica
opis: A closed iron core in the shape of a frame with two windings. On the left limb is the first winding with N₁ turns, through which the current i₁ flows. On the right limb is the second winding with N₂ turns, with the voltage u₂ across its terminals. A dashed closed line along the middle of the core shows that the magnetic flux circulates in the core through both windings.
območje: 0; 0 .. 15; 7
pravokotnik: 2,5; 1 .. 12,5; 6 | siva debelo
pravokotnik: 4; 2,2 .. 11; 4,8 | ozadje
črta: 3,25; 1,6 -> 11,75; 1,6 -> 11,75; 5,4 -> 3,25; 5,4 -> 3,25; 1,6 | črtkano zelena
črta: 2,3; 2,6 -> 4,2; 2,9 | modra debelo
črta: 2,3; 3,1 -> 4,2; 3,4 | modra debelo
črta: 2,3; 3,6 -> 4,2; 3,9 | modra debelo
črta: 2,3; 4,1 -> 4,2; 4,4 | modra debelo
črta: 10,8; 2,9 -> 12,7; 2,6 | oranžna debelo
črta: 10,8; 3,4 -> 12,7; 3,1 | oranžna debelo
črta: 10,8; 3,9 -> 12,7; 3,6 | oranžna debelo
črta: 10,8; 4,4 -> 12,7; 4,1 | oranžna debelo
puščica: 0,6; 4,1 -> 2,3; 4,1 | i_1 | nad | modra
črta: 0,6; 2,6 -> 2,3; 2,6 | modra
črta: 12,7; 4,1 -> 14; 4,1 | oranžna
črta: 12,7; 2,6 -> 14; 2,6 | oranžna
puščica: 13,7; 3,95 -> 13,7; 2,75 | u_2 | desno | oranžna
napis: 4,5; 3,5 | N_1 | desno | modra
napis: 10,5; 3,5 | N_2 | levo | oranžna
napis: 7,5; 0,5 | flux circulates in the core | sredina | zelena
:::

**Definition.** The **mutual inductance** is the ratio of the flux that the current of one coil links with the other coil to this current:

$$M_{21} = \frac{\Psi_{21}}{I_1}.$$

When $i_1$ changes, a voltage $u_2 = M\,\mathrm{d}i_1/\mathrm{d}t$ is induced in the second coil. The sign depends on the direction of winding; in circuit diagrams it is marked by **dots**: an increasing current flowing into the dotted terminal of one coil induces in the other coil a voltage with its positive pole at the dotted terminal.

**Theorem (reciprocity).** In a linear medium $M_{21} = M_{12} = M$.

*Proof using energy.* We supply the coils in two ways, reaching the currents $I_1$ and $I_2$ in both. First we increase $i_1$ from $0$ to $I_1$ (source 1 does the work $\tfrac{1}{2}L_1I_1^2$), then $i_2$ to $I_2$. During the second step source 2 does $\tfrac{1}{2}L_2I_2^2$, while source 1 has to maintain $I_1$ against the induced voltage $M_{12}\,\mathrm{d}i_2/\mathrm{d}t$, which requires a further $M_{12}I_1I_2$. In the reverse order the additional work is $M_{21}I_1I_2$. The final state is the same, so the stored energy must be the same too: $M_{12} = M_{21}$.

For two coils on a common core without leakage $M = N_1N_2/R_m$. In general, however, part of the flux of the first coil escapes past the second one (**leakage flux**). The degree of coupling is measured by the **coupling coefficient**

$$k = \frac{M}{\sqrt{L_1 L_2}}, \qquad 0 \le k \le 1.$$

When $k = 1$, all the flux of one coil is also enclosed by the other (an ideal transformer); when $k = 0$, the coils do not affect each other.

**Series connection of coupled coils.** If the currents in the two coils reinforce the common flux (**series-aiding** connection), $L_{s} = L_1 + L_2 + 2M$; if the fluxes subtract (**series-opposing**), $L_{p} = L_1 + L_2 - 2M$. The difference of the two measurements gives $M = (L_s - L_p)/4$; this is how $M$ is measured with an ordinary inductance meter.

### Energy of the magnetic field

While the current in the coil is increasing, the source does work against the induced voltage. The power is $p = ui = Li\,\mathrm{d}i/\mathrm{d}t$.

*Derivation.* The work from $i = 0$ to $i = I$ is

$$W = \int_0^I L\,i\,\mathrm{d}i = \frac{1}{2}LI^2.$$

This energy is not in the wire but in the **field**. For a toroid we substitute $L = \mu N^2A/l$ and $H = NI/l$: $W = \tfrac{1}{2}\mu H^2 \cdot Al$. The product $Al$ is the volume of the core, so the **energy density** is

$$w = \frac{B^2}{2\mu} = \frac{1}{2}BH.$$

At a given flux density $B$ the energy density in air is $\mu_r$ times as large as in iron. That is why in a core with a gap almost all the energy sits in the gap.

For two coupled coils the same derivation gives

$$W = \frac{1}{2}L_1I_1^2 + \frac{1}{2}L_2I_2^2 \pm MI_1I_2,$$

with the sign $+$ when the fluxes reinforce each other.

:::premisli
Why does a spark or a high voltage occur when the current through a coil is switched off, but not when the current through a resistor is switched off?
---
A coil stores the energy $\tfrac{1}{2}LI^2$ and opposes a change of current. On a sudden interruption $\mathrm{d}i/\mathrm{d}t$ would be enormous, so $u = L\,\mathrm{d}i/\mathrm{d}t$ is enormous too; the voltage rises until the current finds a path (a spark, breakdown of the transistor). A resistor stores no energy, and its current drops at once.
:::

## Rešeni primeri

### Example 1 (easier)

For the toroid from the introduction ($N = 500$, $l = 10\,\mathrm{cm}$, $A = 1.0\,\mathrm{cm^2}$, $\mu_r = 1000$) calculate the inductance, the flux density at $I = 0.10\,\mathrm{A}$ and the stored energy.

**Podatki:** $N = 500$, $l = 0.10\,\mathrm{m}$, $A = 1.0 \cdot 10^{-4}\,\mathrm{m^2}$, $\mu_r = 1000$, $I = 0.10\,\mathrm{A}$, $\mu_0 = 4\pi \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$
**Iščemo:** $L$, $B$, $W$

:::formula
$R_m = \dfrac{l}{\mu_0\mu_r A}$, $L = \dfrac{N^2}{R_m}$, $B = \dfrac{NI}{R_m A}$, $W = \dfrac{1}{2}LI^2$
:::

**Rešitev:**

1. Reluctance: $R_m = 0.10/(4\pi \cdot 10^{-7} \cdot 1000 \cdot 10^{-4})\,\mathrm{A/Wb} \approx 7.96 \cdot 10^5\,\mathrm{A/Wb}$.
2. Inductance: $L = 500^2/(7.96 \cdot 10^5)\,\mathrm{H} \approx 0.314\,\mathrm{H}$.
3. Flux $\Phi = NI/R_m = 50/(7.96 \cdot 10^5)\,\mathrm{Wb} \approx 6.28 \cdot 10^{-5}\,\mathrm{Wb}$, flux density $B = \Phi/A \approx 0.628\,\mathrm{T}$. This is below the saturation of the steel (about $1.5\,\mathrm{T}$), so the linear model is justified.
4. Energy: $W = 0.5 \cdot 0.314 \cdot 0.10^2\,\mathrm{J} \approx 1.57\,\mathrm{mJ}$.
5. Answer: $L \approx 0.31\,\mathrm{H}$, $B \approx 0.63\,\mathrm{T}$, stored energy about $1.6\,\mathrm{mJ}$.

### Example 2

The same toroid is given an air gap of length $1.0\,\mathrm{mm}$ (treat the length of the iron as unchanged). The iron must not saturate: the flux density should not exceed $1.2\,\mathrm{T}$. Compare the inductance, the largest permitted current and the largest energy without the gap and with it. Where is the energy stored?

**Podatki:** $l_r = 1.0 \cdot 10^{-3}\,\mathrm{m}$, $B_{max} = 1.2\,\mathrm{T}$, $R_m = 7.96 \cdot 10^5\,\mathrm{A/Wb}$ (iron), $N = 500$, $A = 1.0 \cdot 10^{-4}\,\mathrm{m^2}$, $\mu_r = 1000$
**Iščemo:** $L'$, $I_{max}$ and $W_{max}$ in both cases, the fraction of the energy in the gap

:::formula
$R_r = \dfrac{l_r}{\mu_0 A}$, $L = \dfrac{N^2}{R_m}$, $I_{max} = \dfrac{B_{max} A R_m}{N}$, $w = \dfrac{B^2}{2\mu}$
:::

**Rešitev:**

1. Reluctance of the gap: $R_r = 10^{-3}/(4\pi \cdot 10^{-7} \cdot 10^{-4})\,\mathrm{A/Wb} \approx 7.96 \cdot 10^6\,\mathrm{A/Wb}$, ten times that of all the iron.
2. Total reluctance: $7.96 \cdot 10^5 + 7.96 \cdot 10^6 \approx 8.75 \cdot 10^6\,\mathrm{A/Wb}$ (with the unrounded values); inductance $L' = 500^2/(8.75 \cdot 10^6)\,\mathrm{H} \approx 28.6\,\mathrm{mH}$.
3. Largest current without the gap: $I_{max} = 1.2 \cdot 10^{-4} \cdot 7.96 \cdot 10^5/500\,\mathrm{A} \approx 0.191\,\mathrm{A}$; energy $0.5 \cdot 0.314 \cdot 0.191^2\,\mathrm{J} \approx 5.73\,\mathrm{mJ}$.
4. With the gap: $I'_{max} = 1.2 \cdot 10^{-4} \cdot 8.75 \cdot 10^6/500\,\mathrm{A} \approx 2.10\,\mathrm{A}$; energy $0.5 \cdot 0.0286 \cdot 2.10^2\,\mathrm{J} \approx 63\,\mathrm{mJ}$.
5. Where the energy is: in the gap $w = 1.2^2/(2\mu_0) \approx 5.73 \cdot 10^5\,\mathrm{J/m^3}$, times the volume $10^{-7}\,\mathrm{m^3}$, gives $57.3\,\mathrm{mJ}$; in the iron the density is $1000$ times smaller, but the volume is $100$ times larger: $5.73\,\mathrm{mJ}$.
6. Answer: the gap reduces the inductance elevenfold (to $28.6\,\mathrm{mH}$), but it permits a current eleven times as large and stores eleven times as much energy ($63\,\mathrm{mJ}$ instead of $5.7\,\mathrm{mJ}$); $91\,\%$ of it is in the gap.

### Example 3 (harder)

In a lab course we use an inductance meter to measure two coils on a common plastic tube. The first one alone has $L_1 = 0.20\,\mathrm{H}$. Connected in series they give $0.52\,\mathrm{H}$, and after the leads of the second coil are swapped, $0.12\,\mathrm{H}$. a) Find $L_2$, $M$ and $k$. b) The current in the first coil increases uniformly from $0$ to $2.0\,\mathrm{A}$ in $5.0\,\mathrm{ms}$. What voltage is induced across the open terminals of the second? c) What is the energy of the field when the current is $1.0\,\mathrm{A}$ in the first coil and $0.50\,\mathrm{A}$ in the second, and the fluxes reinforce each other?

**Podatki:** $L_1 = 0.20\,\mathrm{H}$, $L_s = 0.52\,\mathrm{H}$, $L_p = 0.12\,\mathrm{H}$, $\Delta I_1 = 2.0\,\mathrm{A}$, $\Delta t = 5.0 \cdot 10^{-3}\,\mathrm{s}$, $I_1 = 1.0\,\mathrm{A}$, $I_2 = 0.50\,\mathrm{A}$
**Iščemo:** $L_2$, $M$, $k$, $u_2$, $W$

:::formula
$L_s = L_1 + L_2 + 2M$, $L_p = L_1 + L_2 - 2M$, $k = \dfrac{M}{\sqrt{L_1L_2}}$, $u_2 = M\dfrac{\mathrm{d}i_1}{\mathrm{d}t}$, $W = \dfrac{1}{2}L_1I_1^2 + \dfrac{1}{2}L_2I_2^2 + MI_1I_2$
:::

**Rešitev:**

1. The larger value is the series-aiding connection. The sum of the two measurements eliminates $M$: $L_1 + L_2 = (0.52 + 0.12)/2\,\mathrm{H} = 0.32\,\mathrm{H}$, so $L_2 = 0.12\,\mathrm{H}$.
2. The difference eliminates the self-inductances: $M = (0.52 - 0.12)/4\,\mathrm{H} = 0.10\,\mathrm{H}$.
3. Coupling coefficient: $k = 0.10/\sqrt{0.20 \cdot 0.12} \approx 0.645$. The plastic tube contains no iron, so part of the flux escapes past the second coil.
4. b) Rate of change of the current: $\mathrm{d}i_1/\mathrm{d}t = 2.0/0.005\,\mathrm{A/s} = 400\,\mathrm{A/s}$.
5. Induced voltage: $u_2 = 0.10 \cdot 400\,\mathrm{V} = 40\,\mathrm{V}$. The terminals are open, so no current flows in the second coil and it does not act back on the first.
6. c) Energy: $W = 0.5 \cdot 0.20 \cdot 1.0^2 + 0.5 \cdot 0.12 \cdot 0.50^2 + 0.10 \cdot 1.0 \cdot 0.50 = 0.165\,\mathrm{J}$.
7. Answer: $L_2 = 0.12\,\mathrm{H}$, $M = 0.10\,\mathrm{H}$, $k \approx 0.65$; the induced voltage is $40\,\mathrm{V}$; the energy of the field is $0.165\,\mathrm{J}$, of which the coupling contributes $0.05\,\mathrm{J}$.

### Example 4: your turn

Let us return to the electromagnet from the introduction: $L = 0.50\,\mathrm{H}$, current $60\,\mathrm{mA}$. The transistor interrupts the current in approximately $10\,\mu\mathrm{s}$. Estimate the voltage across the coil on switching off and the energy that has to be dissipated somewhere. Why does a diode in parallel with the coil (reverse-biased with respect to the source) protect the transistor?

**Podatki:** $L = 0.50\,\mathrm{H}$, $I = 0.060\,\mathrm{A}$, $\Delta t \approx 10 \cdot 10^{-6}\,\mathrm{s}$
**Iščemo:** $u$ on switching off, the energy $W$, the role of the diode

:::formula
$u \approx L\dfrac{\Delta i}{\Delta t}$, $W = \dfrac{1}{2}LI^2$
:::

**Rešitev:**

1. The current drops from $0.060\,\mathrm{A}$ to zero, so $\Delta i = 0.060\,\mathrm{A}$.
2. Voltage: $u \approx 0.50 \cdot 0.060/(10 \cdot 10^{-6})\,\mathrm{V} = 3000\,\mathrm{V}$. A transistor made for $40\,\mathrm{V}$ cannot withstand this.
3. Find the energy and the role of the diode yourself.

:::premisli
What is the energy and what does the diode do?
---
$W = 0.5 \cdot 0.50 \cdot 0.060^2\,\mathrm{J} = 0.90\,\mathrm{mJ}$. On switching off, the coil maintains the direction of the current, which now flows through the diode. The voltage across the coil is therefore limited to about $0.7\,\mathrm{V}$, the current decays slowly, and the energy is dissipated in the resistance of the winding and in the diode instead of in the breakdown of the transistor.
:::

## Pogoste napake

- **Voltage proportional to the current.** “At $60\,\mathrm{mA}$ there cannot be $3000\,\mathrm{V}$” confuses a coil with a resistor. Across a coil the voltage is proportional to $\mathrm{d}i/\mathrm{d}t$; a large current of constant value gives zero, while a small current that drops quickly gives an enormous voltage.
- **$L$ linear in $N$.** Does doubling the turns double the inductance? No: $L = N^2/R_m$, so it becomes four times as large. The turns double the flux, and twice as many turns enclose it.
- **The gap is negligible.** “The gap is only $1\,\%$ of the length” forgets that the reluctance of air is $\mu_r$ times as large. The gap often determines the whole inductance.
- **The wrong sign of $M$.** For a series connection of coupled coils $L_1 + L_2$ is not correct; depending on the winding there is also $\pm 2M$. The sign is determined by the dots or by measuring both connections.
- **Energy in the iron.** Because iron is “magnetic”, it seems that the energy sits there. At the same flux density $B$ the energy density $B^2/(2\mu)$ in air is $\mu_r$ times as large; in a core with a gap almost all the energy is in the gap.

## Povzetek

- Flux linkage $\Psi = N\Phi$; self-inductance $L = \Psi/I$, unit henry; voltage $u = L\,\mathrm{d}i/\mathrm{d}t$.
- From the magnetic circuit $L = N^2/R_m$; toroid or long coil $L = \mu_0\mu_r N^2 A/l$; an air gap greatly reduces $L$.
- Mutual inductance $M = \Psi_{21}/I_1 = \Psi_{12}/I_2$ (reciprocity), $u_2 = M\,\mathrm{d}i_1/\mathrm{d}t$, the sign is determined by the dots.
- Coupling coefficient $k = M/\sqrt{L_1L_2}$, $0 \le k \le 1$; in series $L = L_1 + L_2 \pm 2M$, $M = (L_s - L_p)/4$.
- Energy $W = \tfrac{1}{2}LI^2$, density $w = B^2/(2\mu)$; coupled coils $W = \tfrac{1}{2}L_1I_1^2 + \tfrac{1}{2}L_2I_2^2 \pm MI_1I_2$.
- On quick switching off a coil produces a high voltage; the protection is a diode, which gives the current a path.

## Za izpit

You must be able to state:

- the definitions of self-inductance and mutual inductance, the unit, and the relation $u = L\,\mathrm{d}i/\mathrm{d}t$ with its sign under the passive sign convention;
- the derivation of $L = N^2/R_m$ and the effect of an air gap;
- the reciprocity theorem $M_{12} = M_{21}$ with its energy proof;
- the definition of the coupling coefficient, the meaning of the dots and the inductance of a series connection of coupled coils;
- the derivation of $W = \tfrac{1}{2}LI^2$ and of the energy density $w = B^2/(2\mu)$.

### Task 1

A coaxial cable has an inner conductor of radius $a = 0.50\,\mathrm{mm}$ and a thin outer shield of radius $b = 2.0\,\mathrm{mm}$; between them is air or a non-ferromagnetic insulator. A current $I$ flows along the inner conductor, uniformly over its cross-section, and returns along the shield. a) Use the energy of the field to derive the inductance per unit length, separately for the field between the conductors and for the field in the inner conductor. b) Calculate the inductance of $20\,\mathrm{m}$ of the cable and the energy at a current of $10\,\mathrm{A}$.

**Rešitev:**

1. By Ampère's law, between the conductors ($a < r < b$) $B = \mu_0 I/(2\pi r)$, in the inner conductor ($r < a$) $B = \mu_0 I r/(2\pi a^2)$, and outside the shield $B = 0$.
2. The energy per unit length in a thin shell of radius $r$ is $w \cdot 2\pi r\,\mathrm{d}r$, $w = B^2/(2\mu_0)$.
3. Between the conductors: $W'_z = \int_a^b \frac{\mu_0 I^2}{8\pi^2 r^2}\,2\pi r\,\mathrm{d}r = \frac{\mu_0 I^2}{4\pi}\ln\frac{b}{a}$.
4. In the inner conductor: $W'_n = \int_0^a \frac{\mu_0 I^2 r^2}{8\pi^2 a^4}\,2\pi r\,\mathrm{d}r = \frac{\mu_0 I^2}{16\pi}$.
5. From $W' = \tfrac{1}{2}L'I^2$: $L'_z = \frac{\mu_0}{2\pi}\ln\frac{b}{a}$ and $L'_n = \frac{\mu_0}{8\pi}$ (independent of $a$).
6. Numbers: $L'_z = 2 \cdot 10^{-7} \cdot \ln 4\,\mathrm{H/m} \approx 0.277\,\mu\mathrm{H/m}$; $L'_n = 0.050\,\mu\mathrm{H/m}$; in total $0.327\,\mu\mathrm{H/m}$.
7. b) For $20\,\mathrm{m}$: $L = 20 \cdot 0.327\,\mu\mathrm{H} \approx 6.55\,\mu\mathrm{H}$; energy $W = 0.5 \cdot 6.55 \cdot 10^{-6} \cdot 10^2\,\mathrm{J} \approx 0.33\,\mathrm{mJ}$.
8. Answer: $L' = \frac{\mu_0}{2\pi}\ln\frac{b}{a} + \frac{\mu_0}{8\pi} \approx 0.33\,\mu\mathrm{H/m}$; $20\,\mathrm{m}$ of the cable has about $6.5\,\mu\mathrm{H}$ and stores about $0.33\,\mathrm{mJ}$ at $10\,\mathrm{A}$. The internal part is $15\,\%$ of the total; at high frequencies the skin effect reduces it further.

### Task 2

Derive the energy of two coupled coils with currents $I_1$ and $I_2$. From the condition that the energy of a magnetic field is always non-negative, prove that $M \le \sqrt{L_1L_2}$, so $k \le 1$.

**Rešitev:**

1. First we increase $i_1$ from $0$ to $I_1$ with $i_2 = 0$: source 1 does $\tfrac{1}{2}L_1I_1^2$.
2. Then we increase $i_2$ to $I_2$. Source 2 does $\tfrac{1}{2}L_2I_2^2$. Source 1 maintains $I_1$ against the voltage $M\,\mathrm{d}i_2/\mathrm{d}t$ and does $\int I_1 M\,\mathrm{d}i_2 = MI_1I_2$.
3. In total $W = \tfrac{1}{2}L_1I_1^2 + MI_1I_2 + \tfrac{1}{2}L_2I_2^2$ (with $M$ carrying a sign: negative if the fluxes subtract).
4. The energy of the field is the integral of $B^2/(2\mu)$ over space, so $W \ge 0$ for all $I_1$, $I_2$.
5. For $I_2 \ne 0$ let $x = I_1/I_2$: $W/I_2^2 = \tfrac{1}{2}L_1x^2 + Mx + \tfrac{1}{2}L_2 \ge 0$ for all $x$.
6. A quadratic function with a positive leading coefficient is non-negative everywhere exactly when its discriminant is not positive: $M^2 - L_1L_2 \le 0$.
7. So $|M| \le \sqrt{L_1L_2}$ and $k = |M|/\sqrt{L_1L_2} \le 1$. Equality holds when there is a ratio of the currents for which the field is zero everywhere: the fluxes cancel completely, which means perfect coupling without leakage.

## Drugače: Z analogijo

Inductance is electrical **inertia**. Compare a coil with a body of mass $m$:

- the current $i$ corresponds to the velocity $v$;
- the voltage $u = L\,\mathrm{d}i/\mathrm{d}t$ corresponds to the force $F = m\,\mathrm{d}v/\mathrm{d}t$;
- the energy $\tfrac{1}{2}LI^2$ corresponds to the kinetic energy $\tfrac{1}{2}mv^2$.

You cannot stop a heavy trolley in an instant: in a collision an enormous force arises. In the same way a coil produces an enormous voltage when it is switched off quickly. A diode in parallel with the coil is like a braking distance: the current stops gradually and the energy is dissipated without a jolt.

Mutual inductance corresponds to two trolleys connected by an elastic cord: a push on the first is passed on to the second, but only partly if the cord gives (a coupling coefficient smaller than $1$).

## Drugače: Bolj natančno

**Neumann's formula.** For two thin loops in a vacuum

$$M = \frac{\mu_0}{4\pi}\oint\oint \frac{\mathrm{d}\vec{l}_1 \cdot \mathrm{d}\vec{l}_2}{r},$$

where $r$ is the distance between the elements. The formula is symmetric in the indices $1$ and $2$, which is another proof of reciprocity. It depends only on the geometry.

**A non-linear coil.** When the iron saturates, $\Psi$ is no longer proportional to the current. We then distinguish the static inductance $\Psi/I$ and the **differential** inductance $\mathrm{d}\Psi/\mathrm{d}i$, which determines the voltage $u = (\mathrm{d}\Psi/\mathrm{d}i)\,\mathrm{d}i/\mathrm{d}t$. The energy is $W = \int i\,\mathrm{d}\Psi$, not $\tfrac{1}{2}LI^2$. With hysteresis, part of the energy is converted into heat in every cycle.

**Internal inductance and frequency.** The result $\mu_0/(8\pi)$ from Task 1 holds for a uniformly distributed current. At high frequencies the current flows only in a thin layer at the surface (the skin effect), the field in the conductor disappears and the inductance of the cable drops to the external part.

## Drugače: Uporaba v stroki

- **Inductors in converters.** Switched-mode power supplies and the inverters of solar power plants store energy in inductors with a gap (Example 2): the gap reduces $L$ but makes a large current possible without saturation.
- **Transformers.** A good transformer has $k$ close to $1$; the leakage inductance (the part that is not coupled) limits the short-circuit current and causes a voltage drop under load.
- **Wireless charging.** The coils in the pad and in the phone are coupled with $k$ of about $0.3$ to $0.7$; if the phone is shifted, $k$ drops and the efficiency gets worse.
- **Protecting switches.** With relays, valves and motors a parallel diode or varistor is a must, otherwise the voltage on switching off destroys the control transistor (Example 4).
- **Superconducting magnets.** The magnet of an MRI scanner stores several megajoules of energy $\tfrac{1}{2}LI^2$; in a sudden transition out of the superconducting state this energy is released as heat, so the magnets have protection systems.

## Preveri se

? Which of the following changes does **not** increase the self-inductance of a toroid?
- more turns
~ $L = N^2/R_m$ increases with the square of the number of turns.
- a core with a higher permeability
~ A larger $\mu_r$ reduces the reluctance and increases $L$.
+ a larger current through the winding
- a larger cross-section of the core
~ A larger cross-section reduces the reluctance, so $L$ increases.
> In a linear medium $L$ is a property of the geometry and the material; the current changes the flux, not the ratio $\Psi/I$. In saturation $L$ even decreases with a larger current.

? A coil has $L = 20\,\mathrm{mH}$. The current in it increases uniformly from $1.0\,\mathrm{A}$ to $3.0\,\mathrm{A}$ in $4.0\,\mathrm{ms}$. What is the voltage across the coil?
- $15\,\mathrm{V}$
~ You took the final current $3\,\mathrm{A}$ instead of the change $2\,\mathrm{A}$.
+ $10\,\mathrm{V}$
- $0.06\,\mathrm{V}$
~ You multiplied $L$ by the current; the voltage is proportional to the rate of change of the current, not to the current.
> $u = L\,\Delta i/\Delta t = 0.020 \cdot 2.0/0.004\,\mathrm{V} = 10\,\mathrm{V}$.

? Two coils on a common core are switched from a series-aiding to a series-opposing connection. What happens to the total inductance?
+ It decreases by $4M$.
- It decreases by $2M$.
~ In the series-aiding connection there is $+2M$, in the series-opposing one $-2M$; the difference is $4M$.
- It stays the same, because the coils have not changed.
~ The self-inductances are indeed the same; what changes is whether the fluxes reinforce each other or subtract.
> $L_s - L_p = (L_1 + L_2 + 2M) - (L_1 + L_2 - 2M) = 4M$.

? A student calculates the energy of a coil with $L = 0.40\,\mathrm{H}$ at $I = 0.50\,\mathrm{A}$: “1) $W = \tfrac{1}{2}LI^2$; 2) $I^2 = 0.25\,\mathrm{A^2}$; 3) $W = 0.40 \cdot 0.25\,\mathrm{J} = 0.10\,\mathrm{J}$.” Which step is wrong?
- step 1
~ The formula $W = \tfrac{1}{2}LI^2$ is correct.
- step 2
~ $0.50^2 = 0.25$ is correct.
+ step 3
> The student forgot the factor $\tfrac{1}{2}$: $W = 0.5 \cdot 0.40 \cdot 0.25\,\mathrm{J} = 0.050\,\mathrm{J}$.

? An electrician opens the switch of a large electromagnet without protection and sees a strong spark in the switch. What is the best explanation?
- The switch is overloaded by too large a constant current.
~ A constant current through a closed switch does not cause a spark; the spark occurs only on interruption.
- The spark is caused by static electricity on the housing.
~ Static charge has nothing to do with the interruption of the current in the coil.
+ The energy $\tfrac{1}{2}LI^2$ and the voltage $L\,\mathrm{d}i/\mathrm{d}t$ on a quick interruption break down the air between the contacts.
> The coil maintains the current; when the contacts separate, the voltage rises until the air conducts. The energy of the field is dissipated in the spark, which burns the contacts.

:::simboli
\Psi | flux linkage | \Psi = N\Phi | Wb
\Psi_{21} | flux of the first coil linked with the second | | Wb
\Phi | magnetic flux | \Phi = \frac{NI}{R_m} | Wb
L | self-inductance | L = \frac{\Psi}{I} | H
L' | inductance with a gap or per unit length | | H | for the cable in H/m
L_1, L_2 | self-inductances of the coils | | H
L_s | inductance of the series-aiding connection | L_s = L_1 + L_2 + 2M | H
L_p | inductance of the series-opposing connection | L_p = L_1 + L_2 - 2M | H
L'_z | external inductance of the cable per unit length | | H/m
L'_n | internal inductance per unit length | L'_n = \frac{\mu_0}{8\pi} | H/m
M | mutual inductance | M = \frac{\Psi_{21}}{I_1} | H
M_{12}, M_{21} | mutual inductances in both directions | | H | equal (reciprocity)
k | coupling coefficient | k = \frac{M}{\sqrt{L_1 L_2}} | – | between 0 and 1
N, N_1, N_2 | number of turns | | –
I, I_1, I_2 | current | | A
i, i_1 | instantaneous current | | A
u, u_2 | induced voltage | u = L\frac{\mathrm{d}i}{\mathrm{d}t} | V
R_m | reluctance | R_m = \frac{l}{\mu_0 \mu_r A} | A/Wb
R_r | reluctance of the gap | R_r = \frac{l_r}{\mu_0 A} | A/Wb
l | mean length of a field line | | m
l_r | length of the gap | | m
A | cross-section of the core | | m^2
\mu_0 | permeability of free space | | V\,s/(A\,m)
\mu_r | relative permeability | | –
\mu | permeability | \mu = \mu_0 \mu_r | V\,s/(A\,m)
B | magnetic flux density | | T
B_{max} | largest permitted flux density | | T
H | magnetic field strength | H = \frac{NI}{l} | A/m
W | energy of the magnetic field | W = \frac{1}{2}LI^2 | J
W'_z, W'_n | energy per unit length | | J/m
w | energy density | w = \frac{B^2}{2\mu} | J/m^3
I_{max} | largest current without saturation | I_{max} = \frac{B_{max} A R_m}{N} | A
a, b | radii of the inner conductor and the shield | | m
r | distance from the axis | | m
\Delta t | duration of the change | | s
t | time | | s
:::
