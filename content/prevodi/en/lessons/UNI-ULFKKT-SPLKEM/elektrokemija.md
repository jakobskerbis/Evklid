---
izvirnik: 6daa6c9c521d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An electrolyser running at a voltage of $1.40\,\mathrm{V}$ would use less electrical energy to make hydrogen than that hydrogen gives off as heat when it burns. The ratio is as much as $1.48/1.40 = 106\,\%$. And yet this is no perpetual motion machine: the cell would take the missing part of the energy from the surroundings as heat, cooling down as it did so. Where does this strange limit of $1.48\,\mathrm{V}$ come from, why does splitting water thermodynamically require only $1.23\,\mathrm{V}$, and why do real devices at ordinary temperatures still run somewhere between $1.7$ and $2.0\,\mathrm{V}$?

The price of green hydrogen depends on these three numbers. The same calculation also tells us how much zinc protects the steel tower of a wind turbine in the sea, how to recover copper from waste water, and how to obtain from a voltage measurement the solubility product of a salt that is almost insoluble in water. You already know oxidation numbers and how to balance redox equations; here we connect them with voltage, energy and mass.

## Razlaga

### 1. One device, two directions

The picture shows the same cell twice. Hydrogen is supplied to or removed from the left electrode, oxygen the right one, and between them is a membrane that lets $\mathrm{H^+}$ ions through but not electrons.

:::risba skica
opis: Top, a fuel cell: at the left electrode hydrogen gives up electrons, this is the anode and the negative terminal. The electrons travel along the wire through the load to the right electrode, where oxygen accepts electrons, this is the cathode and the positive terminal. H⁺ ions pass through the membrane from left to right. Bottom, an electrolyser: the source pushes electrons from the right electrode to the left. Hydrogen forms on the left, this is the cathode and the negative terminal, oxygen forms on the right, this is the anode and the positive terminal. H⁺ ions pass through the membrane from right to left.
območje: 0; -1,6 .. 16; 17,6
napis: 8; 17 | Fuel cell (galvanic cell) | sredina
pravokotnik: 4,5; 10 .. 5,5; 13 | siva polno
pravokotnik: 10,5; 10 .. 11,5; 13 | siva polno
pravokotnik: 7,4; 10 .. 8,6; 13 | modra
črta: 5; 13 -> 5; 14,5 -> 11; 14,5 -> 11; 13
krog: 8; 14,5 | 1,1 | ozadje
napis: 8; 14,5 | load | sredina
puščica: 5,1; 15 -> 6,7; 15 | e⁻ | nad
puščica: 5,9; 11 -> 10,1; 11 | H⁺ | nad
napis: 4,2; 12,3 | anode (−) | levo
napis: 11,8; 12,3 | cathode (+) | desno
napis: 4; 9 | H₂ → 2 H⁺ + 2 e⁻ | sredina
napis: 11,8; 9 | ½ O₂ + 2 H⁺ + 2 e⁻ → H₂O | sredina
napis: 8; 7,2 | Electrolyser (electrolytic cell) | sredina
pravokotnik: 4,5; 0,2 .. 5,5; 3,2 | siva polno
pravokotnik: 10,5; 0,2 .. 11,5; 3,2 | siva polno
pravokotnik: 7,4; 0,2 .. 8,6; 3,2 | modra
črta: 5; 3,2 -> 5; 4,7 -> 11; 4,7 -> 11; 3,2
krog: 8; 4,7 | 1,1 | ozadje
napis: 8; 4,7 | source | sredina
puščica: 6,7; 5,2 -> 5,1; 5,2 | e⁻ | nad
puščica: 10,1; 1,2 -> 5,9; 1,2 | H⁺ | nad
napis: 4,2; 2,5 | cathode (−) | levo
napis: 11,8; 2,5 | anode (+) | desno
napis: 4; -0,8 | 2 H⁺ + 2 e⁻ → H₂ | sredina
napis: 11,8; -0,8 | H₂O → ½ O₂ + 2 H⁺ + 2 e⁻ | sredina
podnapis: The signs of the terminals stay the same, but the names anode and cathode swap.
:::

**Definition.** The **anode** is the electrode at which oxidation takes place, the **cathode** the electrode at which reduction takes place. The definition holds in both devices. It says nothing about the sign of the terminal, which therefore has to be determined separately: in a galvanic cell the anode is the negative terminal, in an electrolytic cell the positive one.

**Definition.** A **galvanic cell** is a device in which a spontaneous redox reaction drives an electric current through an external circuit. An **electrolytic cell** is a device in which an external source drives a reaction that would not proceed in that direction by itself.

A galvanic cell therefore needs:

- two **half-cells**, that is, two electrodes in contact with the oxidised and reduced forms of their couple;
- an external conductor for the electrons;
- an ionic connection (a salt bridge or a membrane) that completes the circuit and prevents charge from building up;
- separated reactants, so that electrons do not pass directly from one to the other.

We write a cell with the anode on the left: $\mathrm{Zn(s)\,|\,Zn^{2+}(aq)\,||\,Cu^{2+}(aq)\,|\,Cu(s)}$. A single line is a phase boundary, a double line is the salt bridge. When neither member of the couple is a metal, we add an inert electrode: $\mathrm{Pt\,|\,H_2(g)\,|\,H^+(aq)}$.

### 2. The scale of potentials

We cannot measure the potential of a single electrode, because a voltmeter always shows the difference between two. So we choose a common zero.

**Definition.** The **standard electrode potential** $E^\circ$ of a couple is the standard voltage of a cell in which the left electrode is the standard hydrogen electrode and the right one is the electrode of that couple. The standard state means an activity of $1$ for dissolved substances and a pressure of $1\,\mathrm{bar}$ for gases (ideal behaviour). **Activity** is an “effective” concentration without a unit; in a dilute solution it is approximately equal to $c/(1\,\mathrm{mol/L})$. The data below are for $25\,^\circ\mathrm{C}$.

:::risba skica
opis: Vertical scale of standard potentials in volts. From bottom to top: Zn²⁺/Zn −0.76; Fe²⁺/Fe −0.44; Ni²⁺/Ni −0.26; H⁺/H₂ 0.00; Cu²⁺/Cu +0.34; Ag⁺/Ag +0.80; O₂, H⁺/H₂O +1.23. The distance between zinc and copper, 1.10 V, is marked on the right.
območje: 0; 0 .. 13; 12,6
puščica: 4; 0,3 -> 4; 12,3
napis: 3,7; 12,1 | E° / V | levo
črta: 3,8; 1,2 -> 4,2; 1,2
napis: 3,6; 1,2 | −0,76 | levo
napis: 4,5; 1,2 | Zn²⁺ + 2 e⁻ ⇌ Zn | desno
črta: 3,8; 2,8 -> 4,2; 2,8
napis: 3,6; 2,8 | −0,44 | levo
napis: 4,5; 2,8 | Fe²⁺ + 2 e⁻ ⇌ Fe | desno
črta: 3,8; 3,7 -> 4,2; 3,7
napis: 3,6; 3,7 | −0,26 | levo
napis: 4,5; 3,7 | Ni²⁺ + 2 e⁻ ⇌ Ni | desno
črta: 3,8; 5 -> 4,2; 5
napis: 3,6; 5 | 0,00 | levo
napis: 4,5; 5 | 2 H⁺ + 2 e⁻ ⇌ H₂ | desno
črta: 3,8; 6,7 -> 4,2; 6,7
napis: 3,6; 6,7 | +0,34 | levo
napis: 4,5; 6,7 | Cu²⁺ + 2 e⁻ ⇌ Cu | desno
črta: 3,8; 9 -> 4,2; 9
napis: 3,6; 9 | +0,80 | levo
napis: 4,5; 9 | Ag⁺ + e⁻ ⇌ Ag | desno
črta: 3,8; 11,15 -> 4,2; 11,15
napis: 3,6; 11,15 | +1,23 | levo
napis: 4,5; 11,15 | O₂ + 4 H⁺ + 4 e⁻ ⇌ 2 H₂O | desno
puščica: 10,2; 1,2 -> 10,2; 6,7 | | | oranžna debelo
napis: 10,5; 4,2 | 1,10 V | desno
podnapis: The standard cell voltage is the distance between the bars.
:::

Higher up the scale are the couples with the stronger oxidising agent, lower down those with the stronger reducing agent. We read the distance between two bars as a voltage:

$$E^\circ_{\text{cell}} = E^\circ_{\text{cathode}} - E^\circ_{\text{anode}}$$

We take both potentials from the table as **reduction potentials**, without reversing their sign or multiplying them by coefficients. The minus in the equation takes care of the fact that one half-reaction runs in reverse.

### 3. Voltage is energy per charge

**Theorem.** Suppose that a total of $z$ moles of electrons is transferred in the reaction as written. At constant $T$ and $p$

$$\Delta_\mathrm{r}G = -zFE$$

where $\Delta_\mathrm{r}G$ is the change in Gibbs energy per mole of the reaction as written, $F = 96\,485\,\mathrm{C/mol}$ is the Faraday constant, and $E$ is the voltage of a cell through which (almost) no current flows.

**Derivation.** The maximum work, other than volume work, that a system can deliver at constant $T$ and $p$ is $-\Delta_\mathrm{r}G$. It is reached in reversible operation. In a cell this is electrical work: a charge $zF$ flows through a potential difference $E$, so $zFE = -\Delta_\mathrm{r}G$.

Conclusion: if $E > 0$, then $\Delta_\mathrm{r}G < 0$ and the reaction can proceed spontaneously in the direction written. How fast, this does not tell us.

**Temperature.** Since $(\partial \Delta_\mathrm{r}G/\partial T)_p = -\Delta_\mathrm{r}S$ at constant pressure, it follows that

$$\left(\frac{\partial E}{\partial T}\right)_p = \frac{\Delta_\mathrm{r}S}{zF}$$

Now we can explain the numbers from the introduction. For $\mathrm{H_2 + \tfrac12\,O_2 \to H_2O(l)}$ at $25\,^\circ\mathrm{C}$ we have $\Delta_\mathrm{r}G^\circ = -237.1$ and $\Delta_\mathrm{r}H^\circ = -285.8\,\mathrm{kJ/mol}$, $z = 2$:

$$\frac{237\,100}{2 \cdot 96\,485} = 1.23$$

$$\frac{285\,800}{2 \cdot 96\,485} = 1.48$$

Both numbers are in volts. At $1.23\,\mathrm{V}$, electricity supplies exactly $\Delta_\mathrm{r}G^\circ$ for splitting water, and the cell has to obtain the rest of the enthalpy as heat from the surroundings. At the **thermoneutral voltage** $1.48\,\mathrm{V}$, electricity supplies the whole enthalpy. Between the two voltages the electrolyser cools, above $1.48\,\mathrm{V}$ it heats up.

In the diagram, start with the fuel cell and slowly raise the voltage past both limits. Watch when both the reaction and the heat flow reverse, and when only the heat flow does.

:::skica vodikova-celica/napetost
opis: Interactive diagram. The student changes the voltage of the same hydrogen cell from 0.5 to 2.0 V; at the start it is 0.70 V and the cell is a fuel cell, which gives off 135 kJ of electricity and 151 kJ of heat per mole of hydrogen. Above 1.23 V the electrons and H⁺ ions reverse direction, the anode and cathode swap names, and the cell is an electrolyser that takes in heat. Above 1.48 V the electrolyser gives off heat; at 1.85 V it receives 357 kJ of electricity and gives off 71 kJ of heat.
:::

:::premisli
A hydrogen-oxygen fuel cell has a different standard voltage at $80\,^\circ\mathrm{C}$ than at $25\,^\circ\mathrm{C}$. Is it larger or smaller if liquid water is formed? Work it out from the number of moles of gas.
---
Smaller. The gases ($1.5\,\mathrm{mol}$) disappear into the liquid, so $\Delta_\mathrm{r}S^\circ < 0$ and $E^\circ$ falls with temperature, by about $0.85\,\mathrm{mV}$ per kelvin. Even so, hot cells often work better, because the electrode reactions are faster at a higher temperature.
:::

### 4. The Nernst equation

A discharging battery changes the composition of its solutions. The composition is described by the **reaction quotient** $Q_\mathrm{r}$: the same fraction as in the equilibrium constant $K$, except that we insert the current values. A straight line shows how the voltage depends on it.

:::risba graf
opis: Cell voltage E as a function of the base-10 logarithm of the reaction quotient Q at 25 °C. The line starts at the standard voltage {a} V, when log Q equals 0, and falls with a gradient of 0.0592/{n} V per decade. Where it crosses the horizontal axis, the cell is at equilibrium and Q equals K. In the app, sliders change the standard voltage and the number of electrons.
x: 0 .. 40 | 10 | log Q
y: -1 .. 2 | 0,5 | E / V
drsnik: a | 0,2 .. 1,5 | 0,1 | 1,1 | standard voltage in volts
drsnik: n | 1 .. 4 | 1 | 2 | number of electrons z
f: a - 0,0592/n*x | modra debelo
točka: 0; a | E° | desno nad
točka: n*a/0,0592; 0 | log K | pod levo
podnapis: E° = {a} V, z = {n}: equilibrium at log K = {n*a/0,0592:.1}
:::

The intersection with the vertical axis is $E^\circ$, with the horizontal axis $\log K$. Increase $z$: the line becomes less steep and the equilibrium moves further away.

**Theorem (Nernst equation).** For a cell reaction with reaction quotient $Q_\mathrm{r}$ at temperature $T$, the voltage without current is

$$E = E^\circ - \frac{RT}{zF}\ln Q_\mathrm{r}$$

**Derivation.** Into $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q_\mathrm{r}$ we substitute $\Delta_\mathrm{r}G = -zFE$ and $\Delta_\mathrm{r}G^\circ = -zFE^\circ$, and divide by $-zF$. $\blacksquare$

At $25\,^\circ\mathrm{C}$ we have $RT\ln 10/F = 0.0592\,\mathrm{V}$, so

$$E = E^\circ - \frac{0.0592\,\mathrm{V}}{z}\log Q_\mathrm{r}$$

Conditions that are easily left out in the exam: $Q_\mathrm{r}$ contains activities (in dilute solutions we approximate them by $c/(1\,\mathrm{mol/L})$, for gases by $p/(1\,\mathrm{bar})$), pure solids and the solvent count as $1$, the factor $0.0592$ holds at $25\,^\circ\mathrm{C}$, and we have neglected the potential at the junction of the solutions. The equation also holds for a single electrode if we write the half-reaction as a reduction.

**Equilibrium.** When $E = 0$, we have $Q_\mathrm{r} = K$ and

$$\log K = \frac{zE^\circ}{0.0592\,\mathrm{V}}$$

A cell that has discharged to equilibrium has $E = 0$; its $E^\circ$ has not changed.

**Concentration cell.** The electrodes are the same, but the solutions are not. Then $E^\circ = 0$ and the voltage comes only from the difference in concentration. For $\mathrm{Cu\,|\,Cu^{2+}}(c_1)\,||\,\mathrm{Cu^{2+}}(c_2)\,|\,\mathrm{Cu}$

$$E = \frac{0.0592\,\mathrm{V}}{2}\log\frac{c_2}{c_1}$$

The anode is in the more dilute solution: there copper dissolves, in the more concentrated one it is deposited, and the concentrations even out. Similarly, under a drop of water on steel a difference in the supply of oxygen arises; the places with less oxygen become anodic, and there the steel corrodes.

:::premisli
In a copper concentration cell you dilute both solutions tenfold. What happens to the voltage (ideal solutions)?
---
Nothing. It depends on the ratio $c_2/c_1$, which stays the same. What changes is the amount of charge the cell can deliver, and its internal resistance, because there are fewer ions.
:::

### 5. Electrolysis: how many volts are really needed

The minimum voltage for electrolysis is equal in magnitude to the voltage of the cell that the reverse reaction would drive. When a current flows, we need more:

$$U = E_{\mathrm{rev}} + \eta_\mathrm{a} + \eta_\mathrm{k} + IR_\Omega$$

$E_{\mathrm{rev}}$ is the **reversible voltage** at the given concentrations, $\eta_\mathrm{a}$ and $\eta_\mathrm{k}$ are the magnitudes of the **overpotentials** at the anode and the cathode (the extra voltage that drives the reaction and the supply of material at the desired rate), and $IR_\Omega$ is the loss across the resistance of the cell. In a galvanic cell the same losses reduce the voltage.

If several reactions are possible at an electrode, the potentials at the actual concentrations **together with the overpotentials** decide. At the cathode, the reduction that takes place at a higher (more positive) potential has priority; at the anode, the oxidation that takes place at a lower one. In a concentrated $\mathrm{NaCl}$ solution, chlorine predominates at suitable anodes even though oxygen has the lower $E^\circ$: the overpotential for oxygen evolution is considerably larger there.

### 6. Faraday's law

**Theorem.** A constant current flows through an electrode, and the charge transferred is $q = It$. If the reaction needs $z$ electrons for one particle of product and a fraction $\varepsilon$ of the total charge goes into it, the mass formed is

$$m = \varepsilon\,\frac{I\,t\,M}{z\,F}$$

**Derivation.** The amount of electrons is $n(\mathrm{e^-}) = It/F$, the product's share is $\varepsilon\,n(\mathrm{e^-})$, one mole of product takes $z$ moles of electrons, and the mass is $m = nM$. $\blacksquare$

The fraction $\varepsilon$ is the **current efficiency**. It is less than $1$ when part of the charge is used up by a side reaction, such as hydrogen evolution. The voltage does not appear in the law: it affects the **energy** used, $W = Uq$, not the mass for a given charge.

## Rešeni primeri

### Example 1 (easier)

Zinc blocks are attached to the steel tower of a wind turbine in the sea. a) As a model, take a cell made of the electrodes $\mathrm{Zn^{2+}/Zn}$ and $\mathrm{Fe^{2+}/Fe}$ in the standard state. Write its cell notation and calculate $E^\circ$, $\Delta_\mathrm{r}G^\circ$ and $K$ at $25\,^\circ\mathrm{C}$. b) What would happen with a damaged tin coating?

**Podatki:** $E^\circ(\mathrm{Zn^{2+}/Zn}) = -0.76\,\mathrm{V}$, $E^\circ(\mathrm{Fe^{2+}/Fe}) = -0.44\,\mathrm{V}$, $E^\circ(\mathrm{Sn^{2+}/Sn}) = -0.14\,\mathrm{V}$, $T = 298\,\mathrm{K}$, $F = 96\,485\,\mathrm{C/mol}$
**Iščemo:** the cell notation, $E^\circ$, $\Delta_\mathrm{r}G^\circ$, $K$; the role of iron next to tin

:::formula
$E^\circ_{\text{cell}} = E^\circ_{\text{cathode}} - E^\circ_{\text{anode}}$

$\Delta_\mathrm{r}G^\circ = -zFE^\circ$

$\log K = \dfrac{zE^\circ}{0.0592\,\mathrm{V}}$
:::

**Rešitev:**

1. Zinc has the lower potential, so it is the anode: $\mathrm{Zn\,|\,Zn^{2+}\,||\,Fe^{2+}\,|\,Fe}$, reaction $\mathrm{Zn + Fe^{2+} \to Zn^{2+} + Fe}$, $z = 2$.
2. $E^\circ = -0.44 - (-0.76) = 0.32\,\mathrm{V}$ (cathode potential minus anode potential).
3. $\Delta_\mathrm{r}G^\circ = -2 \cdot 96\,485 \cdot 0.32 = -61\,750\,\mathrm{J/mol}$, that is, about $-62\,\mathrm{kJ/mol}$.
4. $\log K = \dfrac{2 \cdot 0.32}{0.0592} = 10.8$, so $K \approx 6 \cdot 10^{10}$.
5. b) Tin has a higher potential than iron, so in the $\mathrm{Fe/Sn}$ pair iron becomes the anode, $E^\circ = -0.14 - (-0.44) = 0.30\,\mathrm{V}$.
6. Answer: next to zinc the steel is the cathode and stays protected as long as there is enough zinc and it is electrically connected to the steel. Next to tin, the steel dissolves at the damaged spot. In the sea the cathode reaction is usually the reduction of oxygen, and the potentials are not standard, so the model gives the direction, not the actual voltages.

### Example 2

In an electroplating plant, $500\,\mathrm{L}$ of rinse water contains $0.0200\,\mathrm{mol/L}$ of $\mathrm{Cu^{2+}}$. Copper is deposited on the cathode for $4.00\,\mathrm{h}$ with a current of $150\,\mathrm{A}$; the average current efficiency is $85.0\,\%$. How much copper is obtained and what is its concentration in the water at the end?

**Podatki:** $V = 500\,\mathrm{L}$ (constant), $c_0 = 0.0200\,\mathrm{mol/L}$, $I = 150\,\mathrm{A}$, $t = 4.00\,\mathrm{h}$, $\varepsilon = 0.850$, $M(\mathrm{Cu}) = 63.55\,\mathrm{g/mol}$, $F = 96\,485\,\mathrm{C/mol}$
**Iščemo:** the mass $m(\mathrm{Cu})$ and the final concentration of $\mathrm{Cu^{2+}}$

:::formula
$n(\mathrm{Cu}) = \varepsilon\,\dfrac{I\,t}{z\,F}, \qquad m = nM$
:::

**Rešitev:**

1. $\mathrm{Cu^{2+} + 2\,e^- \to Cu}$, so $z = 2$.
2. Charge, with the time in seconds: $q = 150 \cdot 4.00 \cdot 3600 = 2.16 \cdot 10^6\,\mathrm{C}$.
3. All the electrons: $n(\mathrm{e^-}) = \dfrac{2.16 \cdot 10^6}{96\,485} = 22.39\,\mathrm{mol}$. Of these, copper receives $0.850 \cdot 22.39 = 19.03\,\mathrm{mol}$.
4. $n(\mathrm{Cu}) = 19.03/2 = 9.51\,\mathrm{mol}$. The water contained $500 \cdot 0.0200 = 10.0\,\mathrm{mol}$ of it, so the result is possible.
5. $m = 9.514 \cdot 63.55 = 605\,\mathrm{g}$.
6. What remains is $10.0 - 9.514 = 0.486\,\mathrm{mol}$, that is, $0.486/500 = 9.7 \cdot 10^{-4}\,\mathrm{mol/L}$ or about $62\,\mathrm{mg/L}$.
7. Answer: about $605\,\mathrm{g}$ of copper is obtained, and about $62\,\mathrm{mg/L}$ of it remains in the water. This is still too much for discharge, so further treatment follows, for example ion exchange.

### Example 3 (exam level)

A laboratory is testing silver electrodes for biosensors. It assembles the cell $\mathrm{Ag\,|\,AgCl(s)\,|\,Cl^-\,||\,Ag^+\,|\,Ag}$. On the left the concentration of $\mathrm{Cl^-}$ is $0.100\,\mathrm{mol/L}$, on the right the concentration of $\mathrm{Ag^+}$ is $0.0100\,\mathrm{mol/L}$. At $25\,^\circ\mathrm{C}$ the measured value is $E = 0.399\,\mathrm{V}$. Calculate the solubility product of $\mathrm{AgCl}$ and the standard potential of the $\mathrm{AgCl/Ag}$ couple. Take concentrations as activities.

**Podatki:** $E = 0.399\,\mathrm{V}$, $[\mathrm{Cl^-}] = 0.100\,\mathrm{mol/L}$ (left), $[\mathrm{Ag^+}]_\mathrm{D} = 0.0100\,\mathrm{mol/L}$ (right), $E^\circ(\mathrm{Ag^+/Ag}) = +0.80\,\mathrm{V}$, $T = 298\,\mathrm{K}$
**Iščemo:** $K_\mathrm{sp}(\mathrm{AgCl})$ and $E^\circ(\mathrm{AgCl/Ag})$

:::formula
$E = 0.0592\,\mathrm{V} \cdot \log\dfrac{[\mathrm{Ag^+}]_\mathrm{D}}{[\mathrm{Ag^+}]_\mathrm{L}}$

$K_\mathrm{sp} = [\mathrm{Ag^+}]_\mathrm{L}\,[\mathrm{Cl^-}]$
:::

**Rešitev:**

1. Both electrodes are silver in equilibrium with $\mathrm{Ag^+}$ ions, so this is a concentration cell with $E^\circ = 0$ and $z = 1$. On the left there is very little $\mathrm{Ag^+}$, only as much as the precipitation allows.
2. $\log\dfrac{[\mathrm{Ag^+}]_\mathrm{D}}{[\mathrm{Ag^+}]_\mathrm{L}} = \dfrac{0.399}{0.0592} = 6.74$.
3. $[\mathrm{Ag^+}]_\mathrm{L} = 0.0100 \cdot 10^{-6.74} = 1.82 \cdot 10^{-9}\,\mathrm{mol/L}$.
4. $K_\mathrm{sp} = 1.82 \cdot 10^{-9} \cdot 0.100 = 1.8 \cdot 10^{-10}$ (equilibrium in the presence of solid $\mathrm{AgCl}$).
5. The potential of the $\mathrm{AgCl/Ag}$ couple is the potential of silver when $[\mathrm{Cl^-}] = 1\,\mathrm{mol/L}$. Then $[\mathrm{Ag^+}] = K_\mathrm{sp}$ and
 $E^\circ(\mathrm{AgCl/Ag}) = 0.80 + 0.0592 \cdot \log(1.8 \cdot 10^{-10}) = 0.22\,\mathrm{V}$.
6. Answer: $K_\mathrm{sp} \approx 1.8 \cdot 10^{-10}$ and $E^\circ(\mathrm{AgCl/Ag}) \approx +0.22\,\mathrm{V}$. A concentration that weighing could not detect was obtained from a voltage that is easy to measure.

### Example 4: your turn

An electrolyser supplies a bus filling station with green hydrogen. How much electrical energy does it use for $1.00\,\mathrm{kg}$ of hydrogen at a cell voltage of $1.85\,\mathrm{V}$ and a current efficiency of $100\,\%$?

**Podatki:** $m = 1.00\,\mathrm{kg}$, $M(\mathrm{H_2}) = 2.016\,\mathrm{g/mol}$, $U = 1.85\,\mathrm{V}$, $\varepsilon = 1$, thermoneutral voltage $1.48\,\mathrm{V}$, $F = 96\,485\,\mathrm{C/mol}$
**Iščemo:** the energy $W$ in $\mathrm{kWh}$ and the efficiency relative to the enthalpy of combustion of hydrogen

:::formula
$q = zF\,\dfrac{m}{M}, \qquad W = Uq$
:::

**Rešitev:**

1. $n(\mathrm{H_2}) = 1000/2.016 = 496.0\,\mathrm{mol}$; each molecule takes $2$ electrons.
2. $q = 2 \cdot 96\,485 \cdot 496.0 = 9.57 \cdot 10^7\,\mathrm{C}$.
3. Calculate the energy and convert it ($1\,\mathrm{kWh} = 3.6 \cdot 10^6\,\mathrm{J}$), then compare it with the energy at the thermoneutral voltage.

:::premisli
The electrolyser runs at $1.85\,\mathrm{V}$ without current losses; for $1.00\,\mathrm{kg}$ of hydrogen it needs a charge of $9.57 \cdot 10^7\,\mathrm{C}$. How many kilowatt-hours does it use, and what is the efficiency relative to the thermoneutral voltage $1.48\,\mathrm{V}$?
---
$W = 1.85 \cdot 9.57 \cdot 10^7 = 1.77 \cdot 10^8\,\mathrm{J}$, which is about $49\,\mathrm{kWh}$.

The charge is the same in both cases, so the efficiency is simply the ratio of the voltages: $1.48/1.85 = 0.80$, that is, $80\,\%$. The remaining $20\,\%$ is released as heat in the cell. Pumps, cooling and hydrogen compression are not included here.
:::

## Pogoste napake

- **“The anode is negative.”** This holds in a galvanic cell. In electrolysis the anode is connected to the positive terminal of the source. The only reliable rule is oxidation at the anode.
- **Reversing the sign twice.** Anyone who first reverses the anode potential and then also subtracts it gets $-0.44 - 0.76 = -1.20\,\mathrm{V}$ for $\mathrm{Zn/Fe}$. Use the reduction potentials and subtract once.
- **Multiplying $E^\circ$ by a coefficient.** For $\mathrm{2\,Ag^+ + 2\,e^- \to 2\,Ag}$, both $\Delta_\mathrm{r}G^\circ$ and $z$ double, but their ratio stays the same, so $E^\circ$ is still $0.80\,\mathrm{V}$.
- **“At equilibrium $E^\circ = 0$.”** It is $E$ that is zero. At a given temperature the standard voltage is a constant of the reaction and is related to $K$.
- **A higher voltage supposedly means more product.** The mass is determined by the charge. The voltage decides whether the reaction runs and how much energy we pay for; it increases the current only indirectly.

## Povzetek

- The **anode** is the site of oxidation, the **cathode** the site of reduction, in a galvanic cell and in electrolysis.
- **Standard voltage:** both potentials are reduction potentials.

$$E^\circ_{\text{cell}} = E^\circ_{\text{cathode}} - E^\circ_{\text{anode}}$$

- **Energy:** $\Delta_\mathrm{r}G = -zFE$; for $E > 0$ the reaction is spontaneous.
- **Nernst equation** at $25\,^\circ\mathrm{C}$:

$$E = E^\circ - \frac{0.0592\,\mathrm{V}}{z}\log Q_\mathrm{r}$$

- **Equilibrium:** $E = 0$ and $\log K = zE^\circ/0.0592\,\mathrm{V}$.
- A **concentration cell** has $E^\circ = 0$; for a metal in a solution of its ions, the anode is in the more dilute solution.
- **Electrolysis** needs the reversible voltage, the overpotentials and $IR_\Omega$.
- **Faraday's law** (current efficiency $\varepsilon$):

$$m = \varepsilon\,\frac{I\,t\,M}{z\,F}$$

## Za izpit

You must be able to state:

- the definitions of anode, cathode, galvanic cell, electrolytic cell and standard electrode potential;
- the derivation of $\Delta_\mathrm{r}G = -zFE$ and of the temperature dependence of the voltage;
- the Nernst equation with its conditions and derivation, and the relation between $E^\circ$ and $K$;
- why a concentration cell has a voltage even though $E^\circ = 0$;
- what the voltage in electrolysis is made up of, and what overpotential is;
- Faraday's law with the current efficiency.

### Exercise 1

A fuel cell in a home energy storage system works by the reaction $\mathrm{H_2(g) + \tfrac12\,O_2(g) \to H_2O(l)}$. At $25\,^\circ\mathrm{C}$, $\Delta_\mathrm{r}H^\circ = -285.83\,\mathrm{kJ/mol}$ and $\Delta_\mathrm{r}S^\circ = -163.34\,\mathrm{J\,mol^{-1}\,K^{-1}}$; assume that they do not change between $25$ and $80\,^\circ\mathrm{C}$. a) Calculate $E^\circ$ at $25$ and $80\,^\circ\mathrm{C}$. b) What is the voltage without current at $80\,^\circ\mathrm{C}$ if $p(\mathrm{H_2}) = 2.00\,\mathrm{bar}$ and $p(\mathrm{O_2}) = 0.42\,\mathrm{bar}$? c) Under load the cell delivers $100\,\mathrm{A}$ at $0.70\,\mathrm{V}$. How much hydrogen does it use per hour, and what are the electrical power and the heat that has to be removed?

**Rešitev:**

1. a) At $298.15\,\mathrm{K}$: $\Delta_\mathrm{r}G^\circ = -285\,830 + 298.15 \cdot 163.34 = -237\,130\,\mathrm{J/mol}$, $z = 2$.
2. $E^\circ = \dfrac{237\,130}{2 \cdot 96\,485} = 1.229\,\mathrm{V}$.
3. At $353.15\,\mathrm{K}$: $\Delta_\mathrm{r}G^\circ = -285\,830 + 353.15 \cdot 163.34 = -228\,146\,\mathrm{J/mol}$.
4. $E^\circ = \dfrac{228\,146}{2 \cdot 96\,485} = 1.182\,\mathrm{V}$.
5. b) Liquid water counts as $1$, so $Q_\mathrm{r} = \dfrac{1}{2.00 \cdot \sqrt{0.42}} = 0.7715$. The factor $0.0592$ does not hold at $80\,^\circ\mathrm{C}$, so we calculate with $RT/(zF)$:
 $\dfrac{RT}{zF} = \dfrac{8.314 \cdot 353.15}{2 \cdot 96\,485} = 0.01522\,\mathrm{V}$.
6. $E = 1.182 - 0.01522 \cdot \ln 0.7715 = 1.186\,\mathrm{V}$. The pressure raises the voltage by only about $4\,\mathrm{mV}$.
7. c) $n(\mathrm{H_2}) = \dfrac{100 \cdot 3600}{2 \cdot 96\,485} = 1.866\,\mathrm{mol}$ per hour, that is, $1.866 \cdot 2.016 = 3.76\,\mathrm{g}$ per hour.
8. Electrical power: $0.70 \cdot 100 = 70\,\mathrm{W}$. Total enthalpy released per second: $\dfrac{1.866 \cdot 285\,830}{3600} = 148\,\mathrm{W}$. Heat: $148 - 70 = 78\,\mathrm{W}$.
9. Answer: $E^\circ$ is $1.229$ and $1.182\,\mathrm{V}$ respectively, the voltage without current is $1.186\,\mathrm{V}$; the cell uses $3.76\,\mathrm{g}$ of hydrogen per hour and gives off $70\,\mathrm{W}$ of electricity and about $78\,\mathrm{W}$ of heat, which can heat the water in the house.

### Exercise 2

a) Derive the Nernst equation from $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q_\mathrm{r}$. b) Prove that the voltage $E$ does not change if we multiply the cell reaction by a number $k > 0$, even though $Q_\mathrm{r}$ changes. c) For the cell $\mathrm{M\,|\,M}^{z+}(c_1)\,||\,\mathrm{M}^{z+}(c_2)\,|\,\mathrm{M}$, derive the voltage and explain when the left electrode is the anode. d) Decide, with reasons, whether this is true: “A cell that has reached equilibrium has $E^\circ = 0$.”

**Rešitev:**

1. a) We substitute $\Delta_\mathrm{r}G = -zFE$ and $\Delta_\mathrm{r}G^\circ = -zFE^\circ$: $-zFE = -zFE^\circ + RT\ln Q_\mathrm{r}$. We divide by $-zF$ and obtain $E = E^\circ - \frac{RT}{zF}\ln Q_\mathrm{r}$.
2. b) All the coefficients are $k$ times larger, so the new quotient is $Q_\mathrm{r}^k$ and the number of electrons is $kz$, while the standard voltage is the same, because $E^\circ = -k\Delta_\mathrm{r}G^\circ/(kzF)$.
3. The correction is $\dfrac{RT}{kzF}\ln Q_\mathrm{r}^k = \dfrac{RT}{kzF} \cdot k\ln Q_\mathrm{r} = \dfrac{RT}{zF}\ln Q_\mathrm{r}$. Both terms are unchanged, and hence so is $E$.
4. c) Anode on the left: $\mathrm{M \to M}^{z+}(c_1) + z\,\mathrm{e^-}$, cathode on the right: $\mathrm{M}^{z+}(c_2) + z\,\mathrm{e^-} \to \mathrm{M}$. Overall $\mathrm{M}^{z+}(c_2) \to \mathrm{M}^{z+}(c_1)$, $Q_\mathrm{r} = c_1/c_2$.
5. The electrodes are the same, so $E^\circ = 0$ and $E = \dfrac{RT}{zF}\ln\dfrac{c_2}{c_1}$. The reaction runs spontaneously in the direction written when $E > 0$, that is, when $c_1 < c_2$: the anode is in the more dilute solution.
6. d) It is not true. At equilibrium $\Delta_\mathrm{r}G = 0$, so $E = 0$ and $Q_\mathrm{r} = K$. It follows that $E^\circ = \frac{RT}{zF}\ln K$, which is zero only in the special case $K = 1$.

### Exercise 3

A spent bath ($200\,\mathrm{L}$, $25\,^\circ\mathrm{C}$) contains $\mathrm{Cu^{2+}}$ and $\mathrm{Ni^{2+}}$, $0.050\,\mathrm{mol/L}$ of each, sulfate and acid; the pH is kept at $1.00$ throughout. Oxygen forms at an inert anode at $1\,\mathrm{bar}$. Take the potentials from the scale in section 2, and concentrations as activities. a) What is the minimum voltage at which copper starts to be deposited? b) What is the equilibrium potential of the copper electrode when $99.99\,\%$ of the copper has been deposited, and can nickel already be deposited at that point? c) At this pH, can nickel be deposited without hydrogen evolution ($1\,\mathrm{bar}$) being thermodynamically possible? d) How long does the deposition of copper take at $200\,\mathrm{A}$ and a current efficiency of $90\,\%$?

**Rešitev:**

1. a) Cathode at the start: $E(\mathrm{Cu}) = 0.34 + \dfrac{0.0592}{2}\log 0.050 = 0.301\,\mathrm{V}$.
2. Anode: for $\mathrm{O_2 + 4\,H^+ + 4\,e^- \rightleftharpoons 2\,H_2O}$ we have $z = 4$ and $Q_\mathrm{r} = 1/[\mathrm{H^+}]^4$, so $E = 1.23 - 0.0592 \cdot \mathrm{pH} = 1.171\,\mathrm{V}$.
3. Minimum voltage: $1.171 - 0.301 = 0.87\,\mathrm{V}$. The actual voltage is higher because of overpotentials and resistance.
4. b) What remains is $0.050 \cdot 10^{-4} = 5.0 \cdot 10^{-6}\,\mathrm{mol/L}$: $E(\mathrm{Cu}) = 0.34 + \dfrac{0.0592}{2}\log(5.0 \cdot 10^{-6}) = 0.183\,\mathrm{V}$.
5. Nickel: $E(\mathrm{Ni}) = -0.26 + \dfrac{0.0592}{2}\log 0.050 = -0.299\,\mathrm{V}$. The cathode at $0.18\,\mathrm{V}$ is almost $0.5\,\mathrm{V}$ higher, so nickel is not deposited. Separation is possible if we control the cathode potential between these two values.
6. c) Hydrogen: $E(\mathrm{H^+/H_2}) = -0.0592 \cdot 1.00 = -0.059\,\mathrm{V}$. This is higher than $-0.299\,\mathrm{V}$, so at the potential for nickel, hydrogen evolution is already thermodynamically possible. The extent to which it actually takes place is determined by the overpotential; at a higher pH the hydrogen potential is lower.
7. d) $n(\mathrm{Cu}) = 200 \cdot 0.050 = 10.0\,\mathrm{mol}$ (the difference from $99.99\,\%$ is negligible).
8. $t = \dfrac{2 \cdot 96\,485 \cdot 10.0}{0.90 \cdot 200} = 10\,721\,\mathrm{s}$, which is about $2.98\,\mathrm{h}$.
9. Answer: we need at least $0.87\,\mathrm{V}$; almost all the copper is deposited before nickel; at $\mathrm{pH} = 1$ nickel deposition is accompanied by the possibility of hydrogen evolution; the deposition of copper takes about $3$ hours. Towards the end the plant would have to reduce the current, because the supply of the few remaining $\mathrm{Cu^{2+}}$ ions to the cathode limits the rate.

## Drugače: Z analogijo

**A pumped-storage power station.** The upper and lower lakes are the electrodes, the height difference is the voltage, and the volume of water is the charge. When water flows down through the turbine, we have a galvanic cell; when a pump pushes it back up, electrolysis. Energy is height times quantity of water, just as $W = Uq$. A larger lake does not mean a greater height, so a large battery of the same type does not have a higher voltage.

**The levels approach each other.** During discharge the upper level falls and the lower one rises. The difference shrinks, and when it is zero, the turbine stops. This is the Nernst equation in a picture: $E^\circ$ is the agreed initial difference, and the correction with $Q_\mathrm{r}$ describes how far from it we already are. The comparison has its limits: the level falls uniformly with the water that has flowed out, whereas the voltage falls logarithmically, so it stays almost the same for a long time and drops quickly at the end.

**Friction in the pipes.** The pump has to lift the water higher than the lake, because it must also overcome resistance. For the same reason the turbine gets less than the full height. In the same way, the overpotentials and $IR_\Omega$ add to the voltage in electrolysis and take away from it in a galvanic cell.

## Drugače: Uporaba v stroki

**Energy industry.** The difference between $1.23$ and the actual $1.7$ to $2.0\,\mathrm{V}$ is money: every tenth of a volt means about $2.7\,\mathrm{kWh}$ more per kilogram of hydrogen. Catalysts reduce the overpotential, thin membranes the resistance. A higher temperature helps twice over, because it also lowers the reversible voltage.

**Chemical engineering.** Chlor-alkali electrolysis $\mathrm{2\,NaCl + 2\,H_2O \to Cl_2 + H_2 + 2\,NaOH}$ needs $2F \cdot 1000/70.90 = 2.72 \cdot 10^6\,\mathrm{C}$ per kilogram of chlorine. At about $3\,\mathrm{V}$ this is around $2.3\,\mathrm{kWh}$.

**Materials engineering.** In anodising, aluminium is the anode and a protective layer of $\mathrm{Al_2O_3}$ grows on it. Electroplated metal coatings form on the cathode, and their average thickness is set by the charge. A designer avoids contact between two metals with very different potentials in moist conditions, especially a small anode next to a large cathode.

**Laboratory biomedicine and pharmacy.** In a glucose meter an enzyme transfers two electrons from a glucose molecule to the electrode, and the device determines the concentration from the charge or the current: $1\,\mathrm{nmol}$ of glucose corresponds to $2 \cdot 10^{-9} \cdot 96\,485 = 1.93 \cdot 10^{-4}\,\mathrm{C}$. Cardiac pacemakers are often powered by a lithium battery; by Faraday's law, a capacity of $1\,\mathrm{Ah}$ requires only $3600 \cdot 6.94/96\,485 = 0.26\,\mathrm{g}$ of lithium.

## Preveri se

? In a water electrolyser, oxygen is evolved at one of the electrodes. Which electrode is it, and to which terminal of the source is it connected?
- the anode, to the negative terminal
~ The name is right, but you carried the sign over from the galvanic cell. The source has to take electrons away from the water, and that is done by the positive terminal.
- the cathode, to the positive terminal
~ The terminal is right, but oxygen is formed by the oxidation of water, and by definition oxidation takes place at the anode.
+ the anode, to the positive terminal
- the cathode, to the negative terminal
~ This is the electrode at which hydrogen is formed: there $\mathrm{H^+}$ ions accept electrons.
> $\mathrm{2\,H_2O \to O_2 + 4\,H^+ + 4\,e^-}$ is an oxidation, so it is the anode. The electrons flow away towards the positive terminal of the source.

? Arrange the metals from the strongest to the weakest reducing agent in the standard state. Use the scale of potentials.
1. zinc
2. iron
3. nickel
4. copper
5. silver
> A lower reduction potential means that the metal gives up electrons more easily: $-0.76$; $-0.44$; $-0.26$; $+0.34$; $+0.80\,\mathrm{V}$.

? The cell $\mathrm{Cu\,|\,Cu^{2+}}(0.010\,\mathrm{M})\,||\,\mathrm{Cu^{2+}}(0.10\,\mathrm{M})\,|\,\mathrm{Cu}$ has a small voltage. What happens if you add to the **left** solution a substance that binds $\mathrm{Cu^{2+}}$ ions strongly in a complex?
+ The voltage increases.
- The voltage decreases.
~ Fewer ions do not mean a lower voltage. What counts is the ratio of the concentrations, and this has made it larger.
- The voltage stays the same, because $E^\circ = 0$.
~ $E^\circ$ does stay zero, but the actual voltage is $E = \frac{0.0592}{2}\log(c_2/c_1)$ and depends on the concentrations.
- The cell stops working, because the electrodes are the same.
~ Identical electrodes are a feature of a concentration cell. It is driven by the difference in concentration, not by a difference in the metal.
> There are fewer free $\mathrm{Cu^{2+}}$ ions on the left, so $c_2/c_1$ increases and with it $E$. The copper on the left dissolves even more readily.

? The graph shows the voltage of a cell at $25\,^\circ\mathrm{C}$ as a function of $\log Q_\mathrm{r}$. How many electrons $z$ are transferred in the cell reaction?
:::risba graf
opis: Decreasing straight line of the voltage E in volts as a function of the base-10 logarithm of the reaction quotient. It passes through the points (0; 0.60) and (20; 0.304).
x: 0 .. 40 | 10 | log Q
y: 0 .. 0,8 | 0,2 | E / V
f: 0,6 - 0,0148*x | modra debelo
točka: 0; 0,6 | (0; 0,60) | desno nad
točka: 20; 0,304 | (20; 0,304) | desno nad
:::
= 4 | 0
~ 2 | The gradient is $-0.0148\,\mathrm{V}$; for $z = 2$ it would be twice as steep, $-0.0296\,\mathrm{V}$.
~ 1 | For $z = 1$ the voltage would fall by $0.0592\,\mathrm{V}$ per decade. Work out by how much it falls here.
> The gradient is $(0.304 - 0.60)/20 = -0.0148\,\mathrm{V}$. Since it equals $-0.0592\,\mathrm{V}/z$, we have $z = 0.0592/0.0148 = 4$.

? A zinc anode on an underwater pipeline delivers a constant current of $0.50\,\mathrm{A}$ for $30$ days. How many grams of zinc dissolve in this time if all the charge goes into the reaction $\mathrm{Zn \to Zn^{2+} + 2\,e^-}$? ($M = 65.38\,\mathrm{g/mol}$, $F = 96\,485\,\mathrm{C/mol}$)
= 439 g | 2
~ 878 | You forgot to divide by $z = 2$: each zinc atom gives up two electrons.
~ 18.3 | You converted the days to seconds as if each had one hour. A day has $24 \cdot 3600\,\mathrm{s}$.
> $q = 0.50 \cdot 30 \cdot 86\,400 = 1.296 \cdot 10^6\,\mathrm{C}$, $n(\mathrm{e^-}) = 13.43\,\mathrm{mol}$, $n(\mathrm{Zn}) = 6.716\,\mathrm{mol}$, $m = 439\,\mathrm{g}$.

<<RACUN
vrednost: 237100/(2*96485) | 1.23
vrednost: 285800/(2*96485) | 1.48
vrednost: 2*96485*0.32 | 61750.4
vrednost: 2*0.32/0.0592 | 10.8
vrednost: 150*4*3600/96485 | 22.39
vrednost: 0.85*150*4*3600*63.55/(2*96485) | 605
vrednost: (10-9.514)/500*63.55*1000 | 61.8
vrednost: 0.399/0.0592 | 6.74
vrednost: 0.01*10^(-6.74)*0.1 | 1.82*10^(-10)
vrednost: 0.80+0.0592*ln(1.8*10^(-10))/ln(10) | 0.22
vrednost: 1.85*2*96485*1000/2.016/3600000 | 49.2
vrednost: (285830-298.15*163.34)/(2*96485) | 1.229
vrednost: (285830-353.15*163.34)/(2*96485) | 1.182
vrednost: 1.182+8.314*353.15/(2*96485)*ln(2*sqrt(0.42)) | 1.186
vrednost: 100*3600/(2*96485)*2.016 | 3.76
vrednost: 1.866*285830/3600-70 | 78
vrednost: 0.34+0.0592/2*ln(0.05)/ln(10) | 0.301
vrednost: 1.23-0.0592-0.301 | 0.87
vrednost: 0.34+0.0592/2*ln(5*10^(-6))/ln(10) | 0.183
vrednost: -0.26+0.0592/2*ln(0.05)/ln(10) | -0.299
vrednost: 2*96485*10/(0.9*200) | 10720.6
vrednost: 0.5*30*86400*65.38/(2*96485) | 439
kemija: 2 NaCl + 2 H2O -> Cl2 + H2 + 2 NaOH
>>

:::simboli
E | cell voltage (electrode potential) | E = E^\circ - \frac{RT}{zF}\ln Q_\mathrm{r} | V | E° standard; E°(cell) = E°(cathode) − E°(anode)
E_{\mathrm{rev}} | reversible voltage | | V | at the given concentrations
\Delta_\mathrm{r} | change for the reaction (reaction quantity) | | | per mole of the reaction as written
G | Gibbs energy | | J/mol | ΔᵣG = −zFE
S | entropy | | J\,mol^{-1}\,K^{-1}
z | number of electrons transferred | | –
F | Faraday constant | | C/mol | $96\,485$
R | molar gas constant | | J\,mol^{-1}\,K^{-1} | $8.314$
T | absolute temperature | | K
p | pressure | | bar
Q_\mathrm{r} | reaction quotient | | – | written with activities
K | equilibrium constant | \log K = \frac{zE^\circ}{0.0592\,\mathrm{V}} | –
c_1, c_2 | concentrations in the left and right half-cells | | mol/L
U | voltage across a cell carrying a current | U = E_{\mathrm{rev}} + \eta_\mathrm{a} + \eta_\mathrm{k} + IR_\Omega | V
\eta_\mathrm{a} | magnitude of the anode overpotential | | V
\eta_\mathrm{k} | magnitude of the cathode overpotential | | V
R_\Omega | internal resistance of the cell | | \Omega
I | electric current | | A
t | time | | s
q | charge | q = It | C
W | electrical energy | W = Uq | J
\varepsilon | current efficiency | | – | fraction of the charge used for the desired reaction
m | mass of product | m = \varepsilon\frac{ItM}{zF} | g
M | molar mass | | g/mol
n | amount of substance | n = \frac{m}{M} | mol
V | volume of the solution | | L
c_0 | initial concentration | | mol/L
K_\mathrm{sp} | solubility product | | –
:::
