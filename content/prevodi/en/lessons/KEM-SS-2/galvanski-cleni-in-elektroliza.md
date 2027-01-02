---
izvirnik: c77bfe6e8d57
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A small AAA battery weighs about $11\,\mathrm{g}$, a large D battery more than ten times as much. Both have a voltage of $1.5\,\mathrm{V}$. The lithium battery in a phone has $3.7\,\mathrm{V}$, and a car battery $12\,\mathrm{V}$, made up of six cells of $2\,\mathrm{V}$ each. So size does not decide the voltage. What does?

Tinsmiths know a similar puzzle. If a copper gutter is fixed with steel nails, the nails fall apart in a few years, although in dry conditions they would last for decades. In the rain, the copper and iron have formed a small battery that “eats” the iron.

The answer to both questions is the **standard electrode potential**. With it you can predict the voltage of a cell, choose a metal to protect against rust, and calculate what voltage you need for copper plating or chrome plating.

## Razlaga

**Old: the reaction in a beaker.** From the previous lesson you know the reaction of zinc with copper ions:

$$\mathrm{Zn + Cu^{2+} \rightarrow Zn^{2+} + Cu}$$

A zinc strip in a solution of a copper salt becomes coated with copper, and the solution warms up slightly. Electrons jump from the zinc to the copper ions directly, at the point of contact. The energy of the reaction is released as heat.

**New: separated half-reactions.** We place zinc in a solution of a zinc salt and copper in a solution of a copper salt, each in its own beaker. We connect the metals with a wire and the solutions with a **salt bridge** (a tube containing a salt solution, e.g. $\mathrm{KNO_3}$). The reaction is the same, but now the electrons cannot jump across directly. They can only reach the copper ions through the wire, and that is an electric current. Such a device is called a **galvanic cell**.

:::risba skica
opis: A galvanic cell. On the left, a beaker with a solution and a zinc electrode, labelled as the anode and the negative terminal. On the right, a beaker with a copper electrode, labelled as the cathode and the positive terminal. The electrodes are connected by a wire with a voltmeter, and an arrow above the wire shows the flow of electrons from zinc to copper. The beakers are connected by a salt bridge.
območje: 0; -1 .. 10; 7,5
enota: 28
pravokotnik: 0,5; 0,5 .. 3,5; 3,5 | oranžna ozadje
pravokotnik: 6,5; 0,5 .. 9,5; 3,5 | modra ozadje
črta: 0,5; 4,5 -> 0,5; 0,5 -> 3,5; 0,5 -> 3,5; 4,5
črta: 6,5; 4,5 -> 6,5; 0,5 -> 9,5; 0,5 -> 9,5; 4,5
pravokotnik: 1,7; 1 .. 2,3; 5,2 | siva polno
pravokotnik: 7,7; 1 .. 8,3; 5,2 | siva polno
črta: 3; 2,5 -> 3; 4,9 -> 7; 4,9 -> 7; 2,5 | debelo
napis: 5; 4,4 | salt bridge | pod
črta: 2; 5,2 -> 2; 6,2 -> 4,55; 6,2
črta: 5,45; 6,2 -> 8; 6,2 -> 8; 5,2
krog: 5; 6,2 | 0,45
napis: 5; 6,2 | V | sredina
puščica: 2,6; 6,9 -> 4,2; 6,9 | e⁻ | nad
napis: 2; -0,5 | Zn: anode (−) | sredina
napis: 8; -0,5 | Cu: cathode (+) | sredina
:::

Oxidation takes place at the **anode**: $\mathrm{Zn \rightarrow Zn^{2+} + 2\,e^-}$. Zinc gives away electrons, which build up on it, so the anode is the negative terminal. Reduction takes place at the **cathode**: $\mathrm{Cu^{2+} + 2\,e^- \rightarrow Cu}$. Electrodes are named after the half-reaction, not after the sign. Through the movement of ions, the salt bridge completes the circuit and makes sure that neither solution becomes charged.

:::premisli
We replace the zinc strip with one twice as large. What changes in the cell and what stays the same?
---
The voltage stays the same. It depends on how readily zinc gives away electrons compared with copper, not on the quantity. A larger electrode just lasts longer and delivers more current. That is why AAA and D batteries have the same voltage.
:::

**Standard potential.** The oxidised and reduced forms of the same substance are called a **redox couple** and are written with a slash, e.g. $\mathrm{Cu^{2+}/Cu}$. How readily a couple accepts electrons is always measured against the same “zero” cell: the hydrogen electrode, which is assigned $0\,\mathrm{V}$. We measure under standard conditions: ion concentration $1\,\mathrm{mol/L}$, $25\,\mathrm{°C}$ and pressure $100\,\mathrm{kPa}$. The measured voltage of a half-reaction, written as a reduction, is called the **standard electrode potential** $E^\circ$.

| half-reaction (reduction) | $E^\circ$ [V] |
|---|---|
| $\mathrm{Mg^{2+} + 2\,e^- \rightarrow Mg}$ | $-2.37$ |
| $\mathrm{Zn^{2+} + 2\,e^- \rightarrow Zn}$ | $-0.76$ |
| $\mathrm{Fe^{2+} + 2\,e^- \rightarrow Fe}$ | $-0.44$ |
| $\mathrm{Ni^{2+} + 2\,e^- \rightarrow Ni}$ | $-0.25$ |
| $\mathrm{2\,H^+ + 2\,e^- \rightarrow H_2}$ | $0.00$ |
| $\mathrm{Cu^{2+} + 2\,e^- \rightarrow Cu}$ | $+0.34$ |
| $\mathrm{Ag^+ + e^- \rightarrow Ag}$ | $+0.80$ |
| $\mathrm{O_2 + 4\,H^+ + 4\,e^- \rightarrow 2\,H_2O}$ | $+1.23$ |
| $\mathrm{Cl_2 + 2\,e^- \rightarrow 2\,Cl^-}$ | $+1.36$ |

A more positive $E^\circ$ means that the couple readily accepts electrons (a strong oxidising agent). A more negative one means that the metal readily gives away electrons (a strong reducing agent). In a cell, therefore, the cathode is the couple with the higher $E^\circ$ and the anode the couple with the lower one. The voltage is the difference:

$$E^\circ_\text{cell} = E^\circ_\text{cathode} - E^\circ_\text{anode}$$

For zinc and copper: $0.34 - (-0.76) = 1.10$, so $1.10\,\mathrm{V}$. The voltage of a correctly assembled cell is always positive. At other concentrations it changes slightly, which is described by the Nernst equation.

**Batteries, rechargeable batteries and fuel cells.** Every portable source of current is a galvanic cell: it has an anode, a cathode and an electrolyte between them. They differ in whether they can be recharged and in where they get the substances for the reaction.

*Alkaline battery* (AAA, AA, D): the anode is zinc powder, the cathode is manganese(IV) oxide $\mathrm{MnO_2}$, and the electrolyte is a potassium hydroxide paste. The voltage is $1.5\,\mathrm{V}$. When the zinc is used up, the battery is flat and cannot be recharged.

*Lead-acid battery* (car): the anode is lead, the cathode is lead(IV) oxide $\mathrm{PbO_2}$, and the electrolyte is a solution of sulfuric(VI) acid. During discharge, lead(II) sulfate forms at both electrodes. Anode (−):

$$\mathrm{Pb + SO_4^{2-} \rightarrow PbSO_4 + 2\,e^-}$$

Cathode (+):

$$\mathrm{PbO_2 + 4\,H^+ + SO_4^{2-} + 2\,e^-}$$

$$\mathrm{\rightarrow PbSO_4 + 2\,H_2O}$$

Overall:

$$\mathrm{Pb + PbO_2 + 2\,H_2SO_4}$$

$$\mathrm{\rightarrow 2\,PbSO_4 + 2\,H_2O}$$

The acid is used up and water forms, so the density of the electrolyte falls during discharge; from the density, a mechanic can judge how much charge the battery still has. One cell gives $2\,\mathrm{V}$, and six connected in series give $12\,\mathrm{V}$. During charging, the power supply drives the reverse reaction: the battery is then an electrolytic cell.

*Fuel cell*: the substances for the reaction, the fuel and oxygen, are supplied continuously, so the cell works for as long as we supply them. In a hydrogen fuel cell with an acidic electrolyte, hydrogen is oxidised at the anode (−):

$$\mathrm{H_2 \rightarrow 2\,H^+ + 2\,e^-}$$

Oxygen is reduced at the cathode (+):

$$\mathrm{O_2 + 4\,H^+ + 4\,e^- \rightarrow 2\,H_2O}$$

The overall reaction is $\mathrm{2\,H_2 + O_2 \rightarrow 2\,H_2O}$, and the voltage from the table is $1.23 - 0.00 = 1.23$, so $1.23\,\mathrm{V}$. The only product is water. Such cells power hydrogen cars and have supplied electricity to spacecraft.

**The reverse: electrolysis.** Now compare the cell with its opposite. If we connect an external power supply to the electrodes, we can push the electrons in a direction in which they would not go by themselves. Such a reaction does not happen of its own accord (it is non-spontaneous); it is driven by the energy of the power supply. This is **electrolysis**.

| | galvanic cell | electrolysis |
|---|---|---|
| reaction | happens by itself | driven by the power supply |
| energy | chemical → electrical | electrical → chemical |
| anode | oxidation, terminal (−) | oxidation, terminal (+) |
| cathode | reduction, terminal (+) | reduction, terminal (−) |

The voltage of the power supply must be at least as large as the voltage that a cell made of the same substances would give in the opposite direction. Electrolysis of a $\mathrm{CuCl_2}$ solution produces copper and chlorine. Left to itself, the reverse reaction would take place, a cell with cathode $\mathrm{Cl_2/Cl^-}$ and anode $\mathrm{Cu^{2+}/Cu}$, so the minimum voltage is $1.36 - 0.34 = 1.02$, that is $1.02\,\mathrm{V}$. In practice we need a little more, about $1.4\,\mathrm{V}$.

:::premisli
In the electrolysis of a $\mathrm{CuCl_2}$ solution, copper is deposited on one electrode. Is this electrode connected to the positive or the negative terminal of the power supply? Why?
---
To the negative one. To form copper, the $\mathrm{Cu^{2+}}$ ions must accept electrons (reduction), and the negative terminal supplies the electrons. This electrode is the cathode.
:::

In the simulation “Galvanic cell and electrolysis” below, first build the cell with the highest voltage. Then switch to the electrolysis of $\mathrm{CuCl_2}$ and slowly lower the voltage of the power supply. Notice below which voltage copper stops being deposited. In the electrolysis of water, which is shown at school in a Hofmann apparatus (three connected glass tubes), hydrogen forms at the cathode and oxygen at the anode, with twice as much hydrogen by volume.

**Electrolysis of a melt.** Molten sodium chloride (above $801\,^\circ\mathrm{C}$) contains only the ions $\mathrm{Na^+}$ and $\mathrm{Cl^-}$. The cations travel to the cathode (−) and the anions to the anode (+). Cathode:

$$\mathrm{Na^+ + e^- \rightarrow Na}$$

Anode:

$$\mathrm{2\,Cl^- \rightarrow Cl_2 + 2\,e^-}$$

Overall: $\mathrm{2\,NaCl(l) \rightarrow 2\,Na(l) + Cl_2(g)}$. This is how sodium is produced in industry.

**Electrolysis of an aqueous solution.** Besides the ions of the salt, a solution contains water molecules, which can also be reduced or oxidised. At the cathode, the particle that accepts electrons more easily (higher $E^\circ$) is reduced. The ions of very reactive metals, for example $\mathrm{K^+}$ ($-2.93\,\mathrm{V}$) and $\mathrm{Na^+}$ ($-2.71\,\mathrm{V}$), accept electrons with much more difficulty than water ($-0.83\,\mathrm{V}$). So water is reduced at the cathode:

$$\mathrm{2\,H_2O + 2\,e^- \rightarrow H_2 + 2\,OH^-}$$

The ions $\mathrm{Cu^{2+}}$ and $\mathrm{Ag^+}$ have a higher potential than water, so they are deposited as the metal (as with $\mathrm{CuCl_2}$).

At the anode, the particle that gives away electrons more easily (lower $E^\circ$) is oxidised. Iodide ions ($E^\circ(\mathrm{I_2/I^-}) = +0.54\,\mathrm{V}$) give away electrons more easily than water ($+1.23\,\mathrm{V}$). The ions $\mathrm{NO_3^-}$ and $\mathrm{SO_4^{2-}}$ are not oxidised, so in their presence water is oxidised:

$$\mathrm{2\,H_2O \rightarrow O_2 + 4\,H^+ + 4\,e^-}$$

So in the electrolysis of a potassium iodide solution, hydrogen and $\mathrm{OH^-}$ ions form at the cathode (phenolphthalein near the cathode turns red), and iodine forms at the anode (the solution near the anode turns brown):

$$\mathrm{2\,I^- \rightarrow I_2 + 2\,e^-}$$

In a solution of $\mathrm{NaNO_3}$ or $\mathrm{H_2SO_4}$, only water breaks down: hydrogen forms at the cathode and oxygen at the anode, as in the Hofmann apparatus. In brine (a concentrated solution of $\mathrm{NaCl}$), chlorine is given off at the anode despite its higher potential ($E^\circ(\mathrm{Cl_2/Cl^-}) = +1.36\,\mathrm{V}$), because oxygen forms very slowly on electrodes.

**How much substance forms: Faraday's law.** At an electrode, each ion accepts or gives away a definite number of electrons: $\mathrm{Cu^{2+}}$ two, $\mathrm{Ag^+}$ one. We denote this number by $z$. The number of electrons that flow through the cell is given by the charge $Q = I \cdot t$: current in amperes, time in seconds, charge in coulombs. One mole of electrons carries a charge of $96\,500\,\mathrm{C}$; this is the **Faraday constant** $F = 96\,500\,\mathrm{C/mol}$. The amount of electrons is $\dfrac{Q}{F}$, the amount of the deposited substance is $z$ times smaller, and its mass is $m = n \cdot M$. Altogether:

$$m = \frac{M \cdot I \cdot t}{z \cdot F}$$

This is **Faraday's law**: the mass of a substance deposited at an electrode is proportional to the charge that flows through the cell. From the same relationship you can also calculate the time, the current or the amount, and for a gas the volume too ($V = n \cdot V_m$).

## Rešeni primeri

### Example 1: a zinc and copper cell

In the school workshop we dip a zinc strip into a $\mathrm{ZnSO_4}$ solution and a copper strip into a $\mathrm{CuSO_4}$ solution, both with a concentration of $1\,\mathrm{mol/L}$. We connect them with a salt bridge and a voltmeter. Which metal is the anode, and what voltage does the voltmeter show?

**Podatki:** $E^\circ(\mathrm{Zn^{2+}/Zn}) = -0.76\,\mathrm{V}$, $E^\circ(\mathrm{Cu^{2+}/Cu}) = +0.34\,\mathrm{V}$, standard conditions
**Iščemo:** the anode and the voltage $E^\circ_\text{cell}$

:::formula
$E^\circ_\text{cell} = E^\circ_\text{cathode} - E^\circ_\text{anode}$
:::

**Rešitev:**

1. Zinc has the lower potential ($-0.76\,\mathrm{V}$), so it readily gives away electrons: zinc is the anode, copper the cathode.
2. $E^\circ_\text{cell} = 0.34 - (-0.76) = 1.10$, so $1.10\,\mathrm{V}$.
3. Answer: the anode is zinc (the negative terminal), and the voltmeter shows $1.10\,\mathrm{V}$.

### Example 2: copper plating a key by electrolysis

We want to coat a steel key with copper. We dip it into a $\mathrm{CuCl_2}$ solution, and the other electrode is a graphite rod. To which terminal of the power supply do we connect the key, and what is the minimum voltage of the power supply?

**Podatki:** $E^\circ(\mathrm{Cu^{2+}/Cu}) = +0.34\,\mathrm{V}$, $E^\circ(\mathrm{Cl_2/Cl^-}) = +1.36\,\mathrm{V}$
**Iščemo:** the terminal for the key and the minimum voltage $U_\text{min}$

:::formula
$U_\text{min} = E^\circ(\mathrm{Cl_2/Cl^-}) - E^\circ(\mathrm{Cu^{2+}/Cu})$
:::

**Rešitev:**

1. Copper forms by the reduction $\mathrm{Cu^{2+} + 2\,e^- \rightarrow Cu}$. Reduction takes place at the cathode, which in electrolysis is the negative terminal. We connect the key to (−).
2. At the graphite anode (+), chloride ions are oxidised: $\mathrm{2\,Cl^- \rightarrow Cl_2 + 2\,e^-}$.
3. Left to itself, the reverse reaction would take place: chlorine would oxidise copper with a voltage of $1.36 - 0.34 = 1.02$, that is $1.02\,\mathrm{V}$. The power supply must overcome this voltage.
4. Answer: the key to the negative terminal, a power supply of at least $1.02\,\mathrm{V}$ (in practice a little more). As chlorine forms, we work in a ventilated room. A thin, poorly attached layer of copper forms on steel even without a power supply, because iron has a lower $E^\circ$ than copper; only electrolysis gives an even coating.

### Example 3: which metal is this

A tinsmith finds a sheet of an unknown metal M. From it and a solution of its ions $\mathrm{M^{2+}}$ we build a half-cell, connect it to a copper half-cell and measure $0.59\,\mathrm{V}$. Copper is the positive terminal. Which metal is it? What voltage would it give in a cell with zinc?

**Podatki:** $E^\circ_\text{cell} = 0.59\,\mathrm{V}$, copper cathode with $E^\circ = +0.34\,\mathrm{V}$, $E^\circ(\mathrm{Zn^{2+}/Zn}) = -0.76\,\mathrm{V}$, table of potentials
**Iščemo:** $E^\circ$ of the unknown metal and the voltage of the cell with zinc

:::formula
$E^\circ_\text{anode} = E^\circ_\text{cathode} - E^\circ_\text{cell}$
:::

**Rešitev:**

1. Copper is the positive terminal, so it is the cathode. The unknown metal is the anode.
2. $E^\circ_\text{anode} = 0.34 - 0.59 = -0.25$, so $-0.25\,\mathrm{V}$.
3. In the table, nickel has this potential.
4. In a cell with zinc, nickel has the higher potential, so now it is the cathode: $-0.25 - (-0.76) = 0.51$, so $0.51\,\mathrm{V}$.
5. Answer: the metal is nickel; in a cell with zinc it is the cathode, and the voltage is $0.51\,\mathrm{V}$. The same metal can be the anode or the cathode, depending on its partner.

### Example 4: how much copper the key gets

We copper-plate the key from example 2 with a current of $0.50\,\mathrm{A}$ flowing for $30\,\mathrm{min}$. How much copper is deposited on the key? How long would the current have to flow to deposit $1.00\,\mathrm{g}$ of copper?

**Podatki:** $I = 0.50\,\mathrm{A}$, $t = 30\,\mathrm{min} = 1800\,\mathrm{s}$, $M(\mathrm{Cu}) = 63.55\,\mathrm{g/mol}$, $z = 2$ (because $\mathrm{Cu^{2+} + 2\,e^- \rightarrow Cu}$), $F = 96\,500\,\mathrm{C/mol}$; for the second question $m = 1.00\,\mathrm{g}$
**Iščemo:** the mass of copper $m$; the time $t$ for $1.00\,\mathrm{g}$ of copper

:::formula
$m = \dfrac{M \cdot I \cdot t}{z \cdot F}$, so $t = \dfrac{m \cdot z \cdot F}{M \cdot I}$
:::

**Rešitev:**

1. Charge: $Q = 0.50 \cdot 1800 = 900$, so $900\,\mathrm{C}$.
2. Amount of electrons: $n(e^-) = \dfrac{900}{96\,500} \approx 0.009326$, so $0.009326\,\mathrm{mol}$.
3. Each $\mathrm{Cu^{2+}}$ ion accepts two electrons, so there is half as much copper:

   $$n(\mathrm{Cu}) = \frac{0.009326}{2}$$

   $$n(\mathrm{Cu}) = 0.004663\,\mathrm{mol}$$
4. Mass of copper:

   $$m = 0.004663 \cdot 63.55$$

   $$m \approx 0.296\,\mathrm{g}$$
5. Time for $1.00\,\mathrm{g}$ of copper:

   $$t = \frac{1.00 \cdot 2 \cdot 96\,500}{63.55 \cdot 0.50} \approx 6074\,\mathrm{s}$$
6. Answer: in half an hour, $0.296\,\mathrm{g}$ of copper is deposited on the key. For $1.00\,\mathrm{g}$ the current would have to flow for $6074\,\mathrm{s}$, about $101\,\mathrm{min}$.

### Example 5: your turn

A fence is made of galvanised steel. Where the zinc layer is scratched, zinc and iron are in contact in the rain. Which metal is the anode, and what is the voltage of such a cell?

**Podatki:** $E^\circ(\mathrm{Zn^{2+}/Zn}) = -0.76\,\mathrm{V}$, $E^\circ(\mathrm{Fe^{2+}/Fe}) = -0.44\,\mathrm{V}$
**Iščemo:** the anode and $E^\circ_\text{cell}$

:::formula
$E^\circ_\text{cell} = E^\circ_\text{cathode} - E^\circ_\text{anode}$
:::

**Rešitev:**

1. Compare the potentials: zinc has the lower one.
2. Decide which is the cathode, calculate the voltage and think about which metal dissolves.

:::premisli
Which metal is the anode, what is the voltage and which metal dissolves?
---
Zinc is the anode, iron the cathode: $E^\circ_\text{cell} = -0.44 - (-0.76) = 0.32\,\mathrm{V}$. Zinc dissolves (is oxidised), and iron stays protected as long as there is enough zinc.
:::

## Pogoste napake

- **“The anode is always negative.”** This is true only for a galvanic cell. In electrolysis the anode is connected to (+). The reliable rule is a different one: oxidation is always at the anode and reduction always at the cathode.
- **Subtracting in the wrong order or adding.** For zinc and copper, $-0.76 - 0.34$ gives a negative number, and $-0.76 + 0.34$ gives $-0.42$. Both are wrong. You subtract the potential of the anode from the potential of the cathode (the higher one).
- **Multiplying the potential by the coefficient.** In a zinc and silver cell we multiply the silver half-reaction by $2$, but not the potential: $0.80 - (-0.76) = 1.56\,\mathrm{V}$, not $2.36\,\mathrm{V}$. $E^\circ$ tells you how readily a couple accepts electrons, not how many there are.
- **Larger electrode, higher voltage.** The size affects how long the cell works, but the voltage depends on the substances.
- **Electrolysis starts at any voltage.** The power supply must overcome at least the voltage of the reverse cell, otherwise nothing is deposited at the electrodes.

## Povzetek

- A galvanic cell separates the half-reactions of a redox reaction; the electrons go through the wire, and the salt bridge completes the circuit. Chemical energy is converted into electrical energy.
- Anode: oxidation. Cathode: reduction. In a galvanic cell the anode is (−), in electrolysis (+).
- The standard electrode potential $E^\circ$ is the voltage of a half-reaction (reduction) against the hydrogen electrode ($0\,\mathrm{V}$) at $1\,\mathrm{mol/L}$, $25\,\mathrm{°C}$ and $100\,\mathrm{kPa}$.
- Higher $E^\circ$: readily accepts electrons, cathode. Lower: readily gives them away, anode.
- Cell voltage: $E^\circ_\text{cell} = E^\circ_\text{cathode} - E^\circ_\text{anode}$; Zn and Cu give $1.10\,\mathrm{V}$. The coefficients and the size of the electrodes do not affect it.
- Electrolysis drives a non-spontaneous reaction with an external power supply; the minimum voltage equals the voltage of the reverse cell ($\mathrm{CuCl_2}$: $1.02\,\mathrm{V}$).
- In an aqueous solution, water is reduced at the cathode instead of $\mathrm{K^+}$ or $\mathrm{Na^+}$ (giving $\mathrm{H_2}$ and $\mathrm{OH^-}$); $\mathrm{I^-}$ is oxidised to $\mathrm{I_2}$, while in the presence of $\mathrm{NO_3^-}$ and $\mathrm{SO_4^{2-}}$ water is oxidised to $\mathrm{O_2}$.
- **Faraday's law**: $m = \dfrac{M \cdot I \cdot t}{z \cdot F}$, $F = 96\,500\,\mathrm{C/mol}$.

## Drugače: Na sliki

Put the potentials on a number line and imagine it as a slope that goes down from left to right:

:::risba premica
opis: A number line of standard potentials from −2.5 to 1 volt. Points: magnesium at −2.37, zinc at −0.76, hydrogen at 0, copper at 0.34, silver at 0.80. The arc from zinc to copper is labelled 1.10 V.
od: -2,5
do: 1
korak: 0,5
oznake: 1
točka: -2,37 | Mg
točka: -0,76 | Zn
točka: 0 | H_2
točka: 0,34 | Cu
točka: 0,8 | Ag
skok: -0,76 -> 0,34 | 1,10 V
podnapis: Electrons go from the left point to the right one; the distance is the cell voltage.
:::

In a cell, electrons flow by themselves from the left point (anode) to the right one (cathode), just as water flows downhill. The voltage is the distance between the points. Magnesium and silver are furthest apart, so their cell would give the highest voltage in the picture. In electrolysis the power supply pushes electrons the opposite way, “uphill”.

## Drugače: Iz vsakdanjega življenja

- **Water heater.** Inside the steel tank there is a magnesium rod. Magnesium has a much lower potential than iron, so it is the anode and slowly dissolves instead of the tank. A service engineer replaces it after a few years.
- **Roof and gutters.** Copper and steel must not be in direct contact. The steel would be the anode and would rust quickly. A tinsmith therefore uses copper or stainless steel nails.
- **Galvanised fence.** Zinc protects the steel even where it is scratched, because the zinc is the anode.
- **Car battery.** When the engine is started, it works as a galvanic cell. While you drive, the alternator charges it: it is then an electrolytic cell and the reaction runs backwards.
- **Chrome-plated taps and gold-plated jewellery.** A thin layer of metal is formed by electrolysis, with the object as the cathode.

## Preveri se

? Which row correctly describes electrolysis?
- anode (−) with oxidation, cathode (+) with reduction
~ These are the signs for a galvanic cell. In electrolysis the power supply swaps the terminals.
+ anode (+) with oxidation, cathode (−) with reduction
- anode (+) with reduction, cathode (−) with oxidation
~ Oxidation is always at the anode and reduction always at the cathode, in electrolysis too.
> The name of the electrode tells you the half-reaction (anode: oxidation), while the sign in electrolysis is the opposite of that in a galvanic cell.

? Estimate the voltage of a cell made from magnesium and copper.
- about $2.0\,\mathrm{V}$
~ You get this if you add the potentials: $-2.37 + 0.34$. The voltage is the difference.
- about $1.1\,\mathrm{V}$
~ $1.10\,\mathrm{V}$ applies to zinc and copper. The voltage depends on both metals, not just on copper.
+ about $2.7\,\mathrm{V}$
> $E^\circ_\text{cell} = 0.34 - (-2.37) = 2.71\,\mathrm{V}$; magnesium is the anode.

? Why does a galvanic cell without a salt bridge give no current?
- Because electrons flow through the salt bridge from one beaker to the other.
~ Electrons flow only through the wire. It is ions that move through the bridge.
+ Because without the movement of ions the solutions become charged and the circuit is not complete.
- Because without the bridge the solutions cannot mix.
~ We do not want the solutions to mix: copper ions would reach the zinc and electrons would jump across directly, without a current through the wire.
> Positive ions form at the anode and run short at the cathode. Ions from the bridge balance the charge and complete the circuit.

? A cell made from silver (cathode, $+0.80\,\mathrm{V}$) and an unknown metal gives $1.24\,\mathrm{V}$. Which metal is it?
- copper
~ Copper with silver gives only $0.80 - 0.34 = 0.46\,\mathrm{V}$. For $1.24\,\mathrm{V}$ the anode must have a negative potential: $E^\circ_\text{anode} = E^\circ_\text{cathode} - E^\circ_\text{cell}$.
- zinc
~ Zinc with silver gives $0.80 - (-0.76) = 1.56\,\mathrm{V}$, which is too much.
+ iron
- nickel
~ Nickel with silver gives $0.80 - (-0.25) = 1.05\,\mathrm{V}$, which is too little.
> $E^\circ_\text{anode} = 0.80 - 1.24 = -0.44\,\mathrm{V}$, which is the potential of iron.

? Why does a steel water heater have a magnesium rod inside?
- Magnesium has a higher potential than iron, so it draws electrons out of the steel.
~ Magnesium has a lower potential ($-2.37\,\mathrm{V}$ compared with $-0.44\,\mathrm{V}$). It gives electrons away, it does not take them.
- Magnesium is reduced and creates a protective layer on the steel.
~ Magnesium does not accept electrons in this cell. It is the anode and is oxidised.
+ Magnesium is the anode and is oxidised instead of the iron, which is the cathode.
- Magnesium increases the voltage and so heats the water faster.
~ The water is heated by an electric heating element. The rod only protects the tank from rust.
> The metal with the lower $E^\circ$ is the anode in the cell and dissolves. When the magnesium is used up, it is replaced, otherwise the tank starts to rust.

? We build a galvanic cell from nickel ($E^\circ(\mathrm{Ni^{2+}/Ni}) = -0.25\,\mathrm{V}$) and silver ($E^\circ(\mathrm{Ag^+/Ag}) = +0.80\,\mathrm{V}$). What is its standard voltage in volts?
= 1.05 V | 0.01
~ 0.55 | You added the potentials. The voltage is the difference $E^\circ_\text{cathode} - E^\circ_\text{anode} = 0.80 - (-0.25)$.
~ 1.85 | You multiplied the potential of silver by the coefficient $2$ from the equation. We do not multiply standard potentials by coefficients.
> Silver has the higher potential and is the cathode, nickel is the anode: $E^\circ_\text{cell} = 0.80\,\mathrm{V} - (-0.25\,\mathrm{V}) = 1.05\,\mathrm{V}$.

? A galvanic cell with a zinc anode ($E^\circ = -0.76\,\mathrm{V}$) has a standard voltage of $1.56\,\mathrm{V}$. What is the standard potential of the cathode in volts?
= 0.80 V | 0.01
~ 2.32 | You subtracted the anode potential. From $E^\circ_\text{cell} = E^\circ_\text{cathode} - E^\circ_\text{anode}$ it follows that $E^\circ_\text{cathode} = E^\circ_\text{cell} + E^\circ_\text{anode} = 1.56 + (-0.76)$.
~ -2.32 | The cell voltage is the difference of the potentials, and the cathode has a higher potential than the anode.
> $E^\circ_\text{cathode} = E^\circ_\text{cell} + E^\circ_\text{anode} = 1.56\,\mathrm{V} - 0.76\,\mathrm{V} = 0.80\,\mathrm{V}$. This is silver.

? Which pair of half-reactions takes place in the electrolysis of an aqueous potassium iodide solution?
- cathode: $\mathrm{K^+ + e^- \rightarrow K}$; anode: $\mathrm{2\,I^- \rightarrow I_2 + 2\,e^-}$
~ This is what would happen in the electrolysis of molten KI, where there is no water. In solution, water ($-0.83\,\mathrm{V}$) accepts electrons much more easily than $\mathrm{K^+}$ ($-2.93\,\mathrm{V}$).
+ cathode: $\mathrm{2\,H_2O + 2\,e^- \rightarrow H_2 + 2\,OH^-}$; anode: $\mathrm{2\,I^- \rightarrow I_2 + 2\,e^-}$
- cathode: $\mathrm{2\,H_2O + 2\,e^- \rightarrow H_2 + 2\,OH^-}$; anode: $\mathrm{2\,H_2O \rightarrow O_2 + 4\,H^+ + 4\,e^-}$
~ This is what happens in a $\mathrm{NaNO_3}$ solution. Iodide ions ($+0.54\,\mathrm{V}$) give away electrons more easily than water ($+1.23\,\mathrm{V}$), so iodine forms at the anode.
- cathode: $\mathrm{2\,I^- \rightarrow I_2 + 2\,e^-}$; anode: $\mathrm{2\,H_2O + 2\,e^- \rightarrow H_2 + 2\,OH^-}$
~ The half-reactions are swapped. Reduction (gain of electrons) is always at the cathode, oxidation at the anode.
> Water is reduced at the cathode, because $\mathrm{K^+}$ accepts electrons with much more difficulty. Iodide ions are oxidised at the anode, because they give away electrons more easily than water. Near the cathode hydrogen forms and the solution becomes basic, and near the anode brown iodine forms.

? Students electrolyse water with a little sulfuric(VI) acid in a Hofmann apparatus. A current of $0.50\,\mathrm{A}$ flows for $965\,\mathrm{s}$. How many millilitres of hydrogen form at the cathode? Under the conditions in the classroom $V_m = 24.5\,\mathrm{L/mol}$, $F = 96\,500\,\mathrm{C/mol}$.
= 61.3 mL | 0.5
~ 122.5 | You forgot to divide by $z = 2$: one $\mathrm{H_2}$ molecule needs two electrons.
~ 30.6 | This is the volume of oxygen at the anode, where $z = 4$. There is twice as much hydrogen.
~ 0.0613 | This is the volume in litres. Enter the answer in millilitres.
> $Q = 0.50 \cdot 965 = 482.5\,\mathrm{C}$, $n(e^-) = \dfrac{482.5}{96\,500} = 0.00500\,\mathrm{mol}$. One $\mathrm{H_2}$ molecule needs two electrons, so $n(\mathrm{H_2}) = 0.00250\,\mathrm{mol}$ and $V = 0.00250 \cdot 24.5 \approx 0.0613\,\mathrm{L} = 61.3\,\mathrm{mL}$.

? What happens in a lead-acid battery when it powers a car's starter motor?
- At the anode, lead(IV) oxide is reduced to lead.
~ $\mathrm{PbO_2}$ is the cathode. Oxidation is at the anode: lead is oxidised to $\mathrm{PbSO_4}$.
+ $\mathrm{PbSO_4}$ forms at both electrodes, and the concentration of sulfuric(VI) acid falls.
- Sulfuric(VI) acid forms, so the density of the electrolyte rises.
~ This happens during charging. During discharge the acid is used up and water forms.
- The battery works as an electrolytic cell.
~ During discharge the reaction happens by itself: the battery is a galvanic cell. It is an electrolytic cell during charging.
> Discharge: $\mathrm{Pb + PbO_2 + 2\,H_2SO_4 \rightarrow 2\,PbSO_4 + 2\,H_2O}$. Lead is oxidised and lead(IV) oxide is reduced, both to $\mathrm{PbSO_4}$; the acid is used up, so the density of the electrolyte falls.

<<RACUN
vrednost: 0.50*1800 | 900
vrednost: 900/96500 | 0.009326
vrednost: 63.55*0.50*1800/(2*96500) | 0.296
vrednost: 1.00*2*96500/(63.55*0.50) | 6074
vrednost: 0.50*965/96500/2*24.5*1000 | 61.3
kemija: 2 NaCl -> 2 Na + Cl2
kemija: Pb + PbO2 + 2 H2SO4 -> 2 PbSO4 + 2 H2O
kemija: 2 H2 + O2 -> 2 H2O
kemija: 2 KI + 2 H2O -> 2 KOH + H2 + I2
molska: Cu | 63.55
>>

:::simboli
E | standard electrode potential $E^\circ$ (cathode, anode); with the subscript cell, the cell voltage | E^\circ_\text{cell} = E^\circ_\text{cathode} - E^\circ_\text{anode} | V | against the hydrogen electrode; Cu: $+0.34\,\mathrm{V}$
U_\text{min} | minimum voltage of the power supply in electrolysis | | V | voltage of the reverse cell
m | mass of the deposited substance | m = \frac{M \cdot I \cdot t}{z \cdot F} | g |
M | molar mass | | g/mol |
I | electric current | | A |
t | time of electrolysis | | s | convert minutes to seconds
z | number of electrons per particle in the half-reaction | | – | for $\mathrm{Cu^{2+}}$, $z = 2$
F | Faraday constant | | C/mol | $96\,500\,\mathrm{C/mol}$, the charge of one mole of electrons
Q | electric charge | Q = I \cdot t | C |
n | amount of substance | n = \frac{m}{M} | mol |
V_m | molar volume of a gas | | L/mol | $24.5\,\mathrm{L/mol}$ at $25\,^\circ\mathrm{C}$ and $101.3\,\mathrm{kPa}$
:::
