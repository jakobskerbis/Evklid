---
izvirnik: 6361b653c15e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Your phone battery has a voltage of about $3.7\,\mathrm{V}$, and an alkaline AA battery $1.5\,\mathrm{V}$. A cell made of zinc and copper that you put together in the school laboratory gives $1.10\,\mathrm{V}$. How many such cells must you connect in series to reach at least the voltage of the phone battery?

The voltages of cells connected in series add up. Three give $3.30\,\mathrm{V}$, which is too little, and four give $4.40\,\mathrm{V}$. A deeper question remains: why does one lithium cell in a phone give more than three times as much as a zinc–copper cell? The answer is standard potentials. In a competition you use them to predict whether a reaction takes place, which electrode is the anode and what the voltage is. But before that you must be able to balance a redox equation, because without the right coefficients you cannot calculate anything.

## Razlaga

**1. Proton or electron.** With acids and bases a proton is transferred: the acid gives it up, the base accepts it, and the strength of the acid is measured by $K_\mathrm{a}$. In **redox reactions** electrons are transferred. A **reducing agent** gives up electrons and is **oxidised** in the process: its oxidation number increases. An **oxidising agent** accepts electrons and is **reduced**: its oxidation number decreases. Just as an acid has its conjugate base, the metal zinc has its ion: the pair $\mathrm{Zn^{2+}/Zn}$ is called a **redox couple**. The strength of such a couple is not measured by $K_\mathrm{a}$ but by the standard potential $E^\circ$.

**2. Balancing: atoms and charge.** An ordinary equation is balanced when the atoms match. A redox equation in ionic form must meet two more conditions: the charge is the same on both sides, and the number of electrons given up equals the number accepted. The equation $\mathrm{Cu + Ag^+ \rightarrow Cu^{2+} + Ag}$ has balanced atoms, but the charge on the left is $+1$ and on the right $+2$. So it is wrong.

A reliable route is the half-equation method:

1. Determine the oxidation numbers and find what is oxidised and what is reduced.
2. Write the oxidation half-equation and the reduction half-equation separately.
3. Balance the atoms except O and H.
4. In acidic solution, balance oxygen with $\mathrm{H_2O}$ and hydrogen with $\mathrm{H^+}$ ions.
5. Balance the charge with electrons.
6. Multiply the half-equations so that the numbers of electrons are equal, add them and cancel.
7. In basic solution, add as many $\mathrm{OH^-}$ ions to both sides as there are $\mathrm{H^+}$, and together they form water.

In this way you get, for example, the equation for permanganate, which in basic solution oxidises sulfite to sulfate and is itself reduced to $\mathrm{MnO_2}$: $\mathrm{2\,MnO_4^- + 3\,SO_3^{2-} + H_2O \rightarrow 2\,MnO_2 + 3\,SO_4^{2-} + 2\,OH^-}$. At the end always check the atoms and the charge: here the charge on the left is $-8$ and on the right $-8$.

**3. The galvanic cell: the same reaction, a different route.** Dip a zinc plate into a solution of $\mathrm{CuSO_4}$. Reddish copper is deposited on the zinc, the blue colour fades and the solution warms up. From thermochemistry you know that the reaction is exothermic: the energy goes into heat. Now we separate the reactants. Zinc is in a solution of $\mathrm{ZnSO_4}$, copper in a solution of $\mathrm{CuSO_4}$, the plates are connected by a wire, and the solutions by a **salt bridge**: a tube with a salt solution, for example $\mathrm{KNO_3}$. The electrons have to travel through the wire, and on the way they do work, for example they light an LED. Such a device is called a **galvanic cell**.

:::risba skica
opis: A galvanic cell. On the left is a beaker with ZnSO₄ solution and a zinc plate, which is the anode, the negative terminal. On the right is a beaker with CuSO₄ solution and a copper plate, which is the cathode, the positive terminal. The plates are connected by a wire with a voltmeter. An arrow above the wire shows that electrons flow from zinc to copper. The beakers are connected by a salt bridge.
območje: 0; -1 .. 12; 8,4
pravokotnik: 0,5; 0 .. 4,5; 3,5 | siva
pravokotnik: 7,5; 0 .. 11,5; 3,5 | siva
pravokotnik: 2,1; 1 .. 2,9; 5,5 | modra polno
pravokotnik: 9,1; 1 .. 9,9; 5,5 | oranžna polno
črta: 2,5; 5,5 -> 2,5; 6,8 -> 9,5; 6,8 -> 9,5; 5,5
krog: 6; 6,8 | 0,5 | siva
napis: 6; 6,8 | V | sredina
puščica: 3,2; 7,5 -> 5; 7,5 | e⁻ | nad
črta: 3,8; 2 -> 3,8; 4,7 -> 8,2; 4,7 -> 8,2; 2 | debelo
napis: 6; 4,1 | salt bridge | sredina
napis: 1,7; 5 | Zn | levo
napis: 10,3; 5 | Cu | desno
napis: 2,5; 0,5 | ZnSO_4 | sredina
napis: 9,5; 0,5 | CuSO_4 | sredina
napis: 2,5; -0,5 | anode (−) | sredina
napis: 9,5; -0,5 | cathode (+) | sredina
:::

The electrode at which oxidation takes place is the **anode**: $\mathrm{Zn \rightarrow Zn^{2+} + 2\,e^-}$. In a galvanic cell it is the negative terminal, because electrons leave it and enter the wire. The electrode at which reduction takes place is the **cathode**: $\mathrm{Cu^{2+} + 2\,e^- \rightarrow Cu}$. We write the cell with the anode on the left: $\mathrm{Zn\,|\,Zn^{2+}\,||\,Cu^{2+}\,|\,Cu}$. A vertical line is the boundary between metal and solution, the double line is the salt bridge.

:::premisli
Why does a cell without a salt bridge stop working immediately, even though the plates are connected by a wire?
---
At the anode $\mathrm{Zn^{2+}}$ ions would form and the solution would become positively charged; at the cathode the $\mathrm{Cu^{2+}}$ ions would run out and the negative $\mathrm{SO_4^{2-}}$ ions would predominate there. This charge would stop any further movement of electrons. Ions from the salt bridge travel into the beakers and keep both solutions neutral, and so the circuit is closed.
:::

**4. Standard potential.** We cannot measure the potential of a single electrode; we can only measure the voltage between two. So we compare all electrodes with the same one: by agreement the **standard hydrogen electrode** has $E^\circ = 0.00\,\mathrm{V}$. The **standard potential** $E^\circ$ of a redox couple is the voltage of a cell made of this couple and the hydrogen electrode at $25\,\mathrm{°C}$, concentrations of $1\,\mathrm{mol/L}$ and a gas pressure of $100\,\mathrm{kPa}$. The values are listed in tables, written for reduction, for example $\mathrm{Zn^{2+} + 2\,e^- \rightarrow Zn}$.

:::risba premica
opis: A scale of standard potentials from −1 to +1 V. Zn²⁺/Zn at −0.76 V, Fe²⁺/Fe at −0.44 V, 2H⁺/H₂ at 0.00 V, Cu²⁺/Cu at +0.34 V, Ag⁺/Ag at +0.80 V. On the left are the stronger reducing agents, on the right the stronger oxidising agents.
od: -1
do: 1
korak: 0,1
oznake: 0,5
točka: -0,76 | Zn | modra
točka: -0,44 | Fe | modra
točka: 0 | H₂ | siva
točka: 0,34 | Cu | oranžna
točka: 0,8 | Ag | oranžna
podnapis: E° in volts: stronger reducing agents on the left, stronger oxidising agents on the right
:::

This is how you read the scale. A couple with a larger $E^\circ$ has a stronger oxidising agent (the $\mathrm{Ag^+}$ ion readily accepts an electron). A couple with a smaller $E^\circ$ has a stronger reducing agent (zinc readily gives up electrons). In a cell, therefore, the cathode is the couple with the larger potential and the anode is the couple with the smaller one:

$$\Delta E^\circ = E^\circ_\mathrm{cathode} - E^\circ_\mathrm{anode}$$

For zinc and copper: $\Delta E^\circ = 0.34 - (-0.76) = 1.10$, so $1.10\,\mathrm{V}$. If $\Delta E^\circ$ is positive, the reaction takes place spontaneously under standard conditions. The larger it is, the more electrical work each transferred electron does, since potential is energy per unit charge. When you multiply a half-equation by 2, twice as many electrons are transferred, but the energy per electron stays the same. That is why you never multiply $E^\circ$ by coefficients.

Now you understand the phone. Lithium has $E^\circ(\mathrm{Li^+/Li}) = -3.04\,\mathrm{V}$, the lowest of all metals, so it is an extremely strong reducing agent and gives a high voltage. For the same reason it would react vigorously with water. Lithium batteries have an electrolyte in an organic solvent, and the electrodes are not pure metals, so the cell voltage is about $3.7\,\mathrm{V}$.

:::premisli
You dip a copper wire into a solution of $\mathrm{AgNO_3}$. Predict whether anything will happen, and calculate $\Delta E^\circ$.
---
It does. Copper has the smaller potential, so it is the anode: $\Delta E^\circ = 0.80 - 0.34 = 0.46$, so $0.46\,\mathrm{V} > 0$. Silver crystals grow on the wire and the solution turns blue: $\mathrm{Cu + 2\,Ag^+ \rightarrow Cu^{2+} + 2\,Ag}$.
:::

## Rešeni primeri

### Example 1 (easier): a nickel–silver cell

We build a cell from a nickel electrode in a solution of $\mathrm{Ni^{2+}}$ and a silver electrode in a solution of $\mathrm{Ag^+}$, both under standard conditions. Which electrode is the anode, what is the standard voltage and what is the overall equation?

**Podatki:** $E^\circ(\mathrm{Ni^{2+}/Ni}) = -0.26\,\mathrm{V}$, $E^\circ(\mathrm{Ag^+/Ag}) = +0.80\,\mathrm{V}$, standard conditions
**Iščemo:** the anode, $\Delta E^\circ$, the balanced overall equation

:::formula
$\Delta E^\circ = E^\circ_\mathrm{cathode} - E^\circ_\mathrm{anode}$
:::

**Rešitev:**

1. Nickel has the smaller potential, so it is the stronger reducing agent and is oxidised: the nickel electrode is the anode, the silver one the cathode.
2. $\Delta E^\circ = 0.80 - (-0.26) = 1.06$, so $1.06\,\mathrm{V}$.
3. The half-equations: $\mathrm{Ni \rightarrow Ni^{2+} + 2\,e^-}$ and $\mathrm{Ag^+ + e^- \rightarrow Ag}$. We multiply the second one by 2 so that the numbers of electrons are equal.
4. Together: $\mathrm{Ni + 2\,Ag^+ \rightarrow Ni^{2+} + 2\,Ag}$. We do not multiply the potential of silver by 2, because the energy per electron is the same.
5. Answer: the anode is nickel, $\Delta E^\circ = 1.06\,\mathrm{V}$, the cell is written as $\mathrm{Ni\,|\,Ni^{2+}\,||\,Ag^+\,|\,Ag}$.

### Example 2: balancing in acidic solution

The hydrogen peroxide content of a disinfectant is determined by titration with a solution of potassium permanganate in acidic solution. This produces the $\mathrm{Mn^{2+}}$ ion and oxygen. Balance the ionic equation.

**Podatki:** reactants $\mathrm{MnO_4^-}$ and $\mathrm{H_2O_2}$, products $\mathrm{Mn^{2+}}$ and $\mathrm{O_2}$, acidic conditions
**Iščemo:** the balanced ionic equation

:::formula
Number of electrons given up = number of electrons accepted; we balance oxygen with $\mathrm{H_2O}$ and hydrogen with $\mathrm{H^+}$.
:::

**Rešitev:**

1. Oxidation numbers: Mn falls from $+7$ to $+2$ (reduction, 5 electrons). Oxygen in $\mathrm{H_2O_2}$ rises from $-1$ to $0$; because there are two O atoms in the molecule, the molecule gives up 2 electrons.
2. Reduction: $\mathrm{MnO_4^- + 8\,H^+ + 5\,e^- \rightarrow Mn^{2+} + 4\,H_2O}$. We bound the four O atoms in water and added eight H as $\mathrm{H^+}$; the charge on the left $-1 + 8 - 5 = +2$ is equal to that on the right.
3. Oxidation: $\mathrm{H_2O_2 \rightarrow O_2 + 2\,H^+ + 2\,e^-}$.
4. The lowest common multiple (LCM) of 5 and 2 is 10: we multiply the reduction by 2 and the oxidation by 5.
5. We add them: $\mathrm{2\,MnO_4^- + 16\,H^+ + 5\,H_2O_2 \rightarrow 2\,Mn^{2+} + 8\,H_2O + 5\,O_2 + 10\,H^+}$.
6. We cancel $10\,\mathrm{H^+}$: $\mathrm{2\,MnO_4^- + 5\,H_2O_2 + 6\,H^+ \rightarrow 2\,Mn^{2+} + 5\,O_2 + 8\,H_2O}$.
7. Checking the charge: left $2 \cdot (-1) + 6 = 4$, right $2 \cdot 2 = 4$. It matches.
8. Answer: $\mathrm{2\,MnO_4^- + 5\,H_2O_2 + 6\,H^+ \rightarrow 2\,Mn^{2+} + 5\,O_2 + 8\,H_2O}$.

### Example 3 (harder): etching a printed circuit board

The copper tracks on the printed circuit board of a phone are made by dissolving the unprotected copper in a solution of $\mathrm{FeCl_3}$. a) Do $\mathrm{Fe^{3+}}$ ions dissolve copper under standard conditions? Do they also dissolve silver-plated contacts? b) What is the maximum amount of copper that $250\,\mathrm{mL}$ of a solution with $c(\mathrm{Fe^{3+}}) = 1.00\,\mathrm{mol/L}$ can dissolve?

**Podatki:** $E^\circ(\mathrm{Fe^{3+}/Fe^{2+}}) = +0.77\,\mathrm{V}$, $E^\circ(\mathrm{Cu^{2+}/Cu}) = +0.34\,\mathrm{V}$, $E^\circ(\mathrm{Ag^+/Ag}) = +0.80\,\mathrm{V}$, $V = 250\,\mathrm{mL}$, $c(\mathrm{Fe^{3+}}) = 1.00\,\mathrm{mol/L}$, $M(\mathrm{Cu}) = 63.55\,\mathrm{g/mol}$
**Iščemo:** whether the reactions take place; the maximum mass of dissolved copper $m(\mathrm{Cu})$

:::formula
$\Delta E^\circ = E^\circ_\mathrm{cathode} - E^\circ_\mathrm{anode}$; $n = c \cdot V$; $m = n \cdot M$
:::

**Rešitev:**

1. Copper would be oxidised (anode), $\mathrm{Fe^{3+}}$ would be reduced to $\mathrm{Fe^{2+}}$ (cathode): $\Delta E^\circ = 0.77 - 0.34 = 0.43$, so $0.43\,\mathrm{V} > 0$. The reaction takes place.
2. For silver: $\Delta E^\circ = 0.77 - 0.80 = -0.03$, so $-0.03\,\mathrm{V} < 0$. Under standard conditions the silver stays. The difference is very small, so at other concentrations it can be reversed.
3. Equation: $\mathrm{Cu + 2\,Fe^{3+} \rightarrow Cu^{2+} + 2\,Fe^{2+}}$. One copper atom gives up 2 electrons, each $\mathrm{Fe^{3+}}$ accepts one.
4. Amount of oxidising agent: $n(\mathrm{Fe^{3+}}) = 1.00 \cdot 0.250 = 0.250$, so $0.250\,\mathrm{mol}$.
5. Now you: from the ratio of the coefficients calculate $n(\mathrm{Cu})$ and then the mass.

:::premisli
How many moles and how many grams of copper does the solution dissolve?
---
For every 2 moles of $\mathrm{Fe^{3+}}$, 1 mol of copper dissolves: $n(\mathrm{Cu}) = \frac{0.250}{2} = 0.125$, so $0.125\,\mathrm{mol}$. Mass: $m = 0.125 \cdot 63.55 \approx 7.94$, so $7.94\,\mathrm{g}$ of copper.
:::

## Pogoste napake

- **Multiplying the potential by the coefficient.** For the Ni|Ag cell someone calculates $2 \cdot 0.80 + 0.26 = 1.86\,\mathrm{V}$. Wrong: $E^\circ$ is energy per unit charge and does not change when the half-equation is multiplied. The correct value is $1.06\,\mathrm{V}$.
- **Subtracting the wrong way round.** $E^\circ_\mathrm{anode} - E^\circ_\mathrm{cathode}$ gives a negative voltage for a reaction that does take place. The cathode is the couple with the larger potential; subtract the anode from it.
- **Balanced atoms, unbalanced charge.** $\mathrm{Cu + Ag^+ \rightarrow Cu^{2+} + Ag}$ has the same number of atoms on both sides, but not the same charge. For every ionic equation check the charge as well.
- **“The oxidising agent is oxidised.”** The other way round: the oxidising agent causes something else to be oxidised and is itself reduced. The $\mathrm{Fe^{3+}}$ ion oxidises copper and itself becomes $\mathrm{Fe^{2+}}$.
- **“The anode is always positive.”** The anode is the electrode with oxidation. In a galvanic cell it is the negative terminal, in electrolysis the positive one. What decides is not the position in the picture but the direction of the electrons: they leave the anode.

## Povzetek

- A redox reaction is a transfer of electrons: the reducing agent gives them up and is oxidised, the oxidising agent accepts them and is reduced.
- Balancing with half-equations: atoms except O and H, then O with $\mathrm{H_2O}$, H with $\mathrm{H^+}$, charge with $\mathrm{e^-}$; the numbers of electrons must be equal. In basic solution you neutralise $\mathrm{H^+}$ with $\mathrm{OH^-}$. Check the atoms and the charge.
- Galvanic cell: anode (oxidation, negative terminal), cathode (reduction, positive terminal), the salt bridge keeps the solutions neutral. Notation: anode | ion || ion | cathode.
- Standard potentials are measured against the hydrogen electrode ($0.00\,\mathrm{V}$). A larger $E^\circ$ means a stronger oxidising agent, a smaller one a stronger reducing agent.
- $\Delta E^\circ = E^\circ_\mathrm{cathode} - E^\circ_\mathrm{anode}$; the reaction takes place spontaneously if $\Delta E^\circ > 0$. You do not multiply potentials by coefficients.

## Drugače: Na sliki

Think of the scale of potentials as a slope for electrons. Electrons “roll” by themselves from the couple with the lower potential to the couple with the higher one; because they are negative, for them “downhill” is towards the larger potential. The length of the jump is the cell voltage.

:::risba premica
opis: A scale of potentials from −1 to +1 V. Zn at −0.76 V, Cu at +0.34 V, Ag at +0.80 V. The arc from −0.76 to 0.34 is labelled 1.10 V: this is how long the jump of the electrons is in a zinc–copper cell.
od: -1
do: 1
korak: 0,1
oznake: 0,5
točka: -0,76 | Zn | modra
točka: 0,34 | Cu | oranžna
točka: 0,8 | Ag | oranžna
skok: -0,76 -> 0,34 | 1,10 V
podnapis: A longer jump means a higher cell voltage.
:::

If you want a high voltage, choose couples that are as far apart as possible: a strong reducing agent on the left, a strong oxidising agent on the right. Lithium at $-3.04\,\mathrm{V}$ would be far to the left of the edge of this picture, which is why lithium cells are so “strong”. A jump from right to left would go uphill: such a reaction does not take place by itself.

## Drugače: Iz vsakdanjega življenja

If you touch aluminium foil with an amalgam filling, you feel a brief sharp twinge. Aluminium ($E^\circ = -1.66\,\mathrm{V}$) and the metals in the filling form a galvanic cell, saliva is the electrolyte, and the nerve in the tooth senses the current.

You can clean a tarnished silver chain by placing it on aluminium foil in a hot solution of baking soda and salt. Aluminium is the stronger reducing agent and reduces the silver ions in the black coating back to silver.

The battery in a phone is also a galvanic cell. When it is charging, the charger drives electrons in the opposite direction to the one in which they would flow by themselves, and reverses the reaction.

## Preveri se

? The drawing shows a galvanic cell made of metals X and Y. The arrow above the wire shows the direction of the electrons. Which statement is correct?
:::risba skica
opis: A galvanic cell. On the left a beaker with metal X in a solution of its ions, on the right a beaker with metal Y in a solution of its ions. The plates are connected by a wire with a voltmeter, the beakers by a salt bridge. The arrow above the wire shows that electrons flow from the right electrode Y to the left electrode X.
območje: 0; -0,5 .. 12; 8,4
pravokotnik: 0,5; 0 .. 4,5; 3,5 | siva
pravokotnik: 7,5; 0 .. 11,5; 3,5 | siva
pravokotnik: 2,1; 1 .. 2,9; 5,5 | modra polno
pravokotnik: 9,1; 1 .. 9,9; 5,5 | oranžna polno
črta: 2,5; 5,5 -> 2,5; 6,8 -> 9,5; 6,8 -> 9,5; 5,5
krog: 6; 6,8 | 0,5 | siva
napis: 6; 6,8 | V | sredina
puščica: 8,8; 7,5 -> 7; 7,5 | e⁻ | nad
črta: 3,8; 2 -> 3,8; 4,7 -> 8,2; 4,7 -> 8,2; 2 | debelo
napis: 1,7; 5 | X | levo
napis: 10,3; 5 | Y | desno
:::
- X is the anode because it is on the left.
~ The position in the drawing does not decide. You recognise the anode by the fact that electrons leave it and enter the wire.
+ Y is the anode: oxidation takes place there, and electrons leave it and enter the wire.
- X is the anode because electrons flow into it.
~ Electrons flow into the cathode, where the oxidising agent accepts them. So reduction takes place at X.
> Electrons leave Y, so Y gives up electrons and is oxidised: Y is the anode and the negative terminal, X is the cathode. Y has a smaller standard potential than X.

? For the Ni|Ag cell we multiply the silver half-equation by 2. Why do we not multiply the standard potential of silver by 2?
- Because silver is the cathode, and the cathode potential is never multiplied; only the anode potential is multiplied.
~ The rule does not depend on the electrode. You do not multiply any potential, neither that of the cathode nor that of the anode.
- We should multiply it, so the correct voltage is $1.86\,\mathrm{V}$.
~ $2 \cdot 0.80 + 0.26 = 1.86$ is a typical mistake. The measured voltage of this cell is $1.06\,\mathrm{V}$.
+ Because potential is energy per unit charge: twice as many electrons transfer twice as much energy, but the energy per electron stays the same.
> Potential is an intensive quantity, like temperature: two identical cups of tea are not twice as hot. Multiplying by 2 changes the amount of substance and charge, but not the voltage.

? A cell is made of a copper electrode ($E^\circ(\mathrm{Cu^{2+}/Cu}) = +0.34\,\mathrm{V}$) and an unknown metal M in a solution of $\mathrm{M^{2+}}$ ions. Metal M is the anode, and the measured standard voltage is $0.78\,\mathrm{V}$. What is $E^\circ(\mathrm{M^{2+}/M})$ in volts?
= -0.44 V | 0.01
~ 0.44 | You forgot the sign. The anode has a potential $0.78\,\mathrm{V}$ smaller than the cathode. This is more than $0.34\,\mathrm{V}$, so $E^\circ$ of metal M must be negative.
~ 1.12 | You get this if you treat M as the cathode. M is the anode: $E^\circ_\mathrm{anode} = E^\circ_\mathrm{cathode} - \Delta E^\circ$.
> $0.78 = 0.34 - E^\circ(\mathrm{M})$, so $E^\circ(\mathrm{M}) = -0.44\,\mathrm{V}$. This is iron.

? A waste printed circuit board from a phone contains about $2.0\,\mathrm{g}$ of copper. Estimate how many millilitres of $\mathrm{FeCl_3}$ solution with $c(\mathrm{Fe^{3+}}) = 1.0\,\mathrm{mol/L}$ you need at least to dissolve all the copper ($M(\mathrm{Cu}) = 63.55\,\mathrm{g/mol}$).
= 63 mL | 3
~ 31 | You forgot that one copper atom needs two $\mathrm{Fe^{3+}}$ ions: $\mathrm{Cu + 2\,Fe^{3+} \rightarrow Cu^{2+} + 2\,Fe^{2+}}$.
> $n(\mathrm{Cu}) = \frac{2.0}{63.55} \approx 0.031\,\mathrm{mol}$, $n(\mathrm{Fe^{3+}}) \approx 0.063\,\mathrm{mol}$, $V = \frac{0.063}{1.0} = 0.063\,\mathrm{L}$, so approximately $63\,\mathrm{mL}$.

? An antenna mount is made of steel (iron) coated with zinc. The coating is scratched and the iron comes into contact with moist air. What happens? $E^\circ(\mathrm{Zn^{2+}/Zn}) = -0.76\,\mathrm{V}$, $E^\circ(\mathrm{Fe^{2+}/Fe}) = -0.44\,\mathrm{V}$.
- At the scratch the iron rusts immediately, because it is exposed to the air.
~ The iron is in contact with zinc, which is the stronger reducing agent. Zinc gives up the electrons, so the iron stays protected.
+ Zinc is oxidised because it has the smaller potential; the iron stays protected as long as there is enough zinc.
- Nothing happens, because the electrons even out between two metals that touch.
~ Metals in contact with moisture form a galvanic cell. Electrons flow from zinc to iron, where oxygen is reduced.
> Zinc ($-0.76\,\mathrm{V}$) is the anode, iron ($-0.44\,\mathrm{V}$) the cathode. The zinc “sacrifices” itself, so galvanised iron does not rust even at the scratch.

<<RACUN
vrednost: 4*1.10 | 4.40
vrednost: 3*1.10 | 3.30
vrednost: 0.34-(-0.76) | 1.10
vrednost: 0.80-(-0.26) | 1.06
vrednost: 0.80-0.34 | 0.46
vrednost: 0.77-0.34 | 0.43
vrednost: 0.77-0.80 | -0.03
vrednost: 0.250/2*63.55 | 7.94
vrednost: 2.0/63.55*2/1.0*1000 | 62.9
resi: 0.34-x=0.78 | x | -0.44
kemija: Zn + Cu2+ -> Zn2+ + Cu
kemija: Ni + 2 Ag+ -> Ni2+ + 2 Ag
kemija: Cu + 2 Ag+ -> Cu2+ + 2 Ag
kemija: 2 MnO4- + 5 H2O2 + 6 H+ -> 2 Mn2+ + 5 O2 + 8 H2O
kemija: 2 MnO4- + 3 SO3^2- + H2O -> 2 MnO2 + 3 SO4^2- + 2 OH-
kemija: Cu + 2 Fe3+ -> Cu2+ + 2 Fe2+
>>

:::simboli
\Delta E | standard cell voltage $\Delta E^\circ$ | \Delta E^\circ = E^\circ_\mathrm{cathode} - E^\circ_\mathrm{anode} | V | positive: the reaction takes place spontaneously
E | standard electrode potential: $E^\circ_\mathrm{cathode}$ (the couple that is reduced), $E^\circ_\mathrm{anode}$ (the couple that is oxidised) | | V | the cathode has the larger potential
n | amount of substance | n = c \cdot V | mol |
c | amount concentration of $\mathrm{Fe^{3+}}$ ions | | mol/L |
V | volume of the solution | | L |
m | mass of dissolved copper | m = n \cdot M | g |
M | molar mass of copper | | g/mol |
:::
