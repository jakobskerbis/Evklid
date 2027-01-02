---
izvirnik: 162a6848474f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the end of the 18th century, the French chemist Antoine Lavoisier showed that when a substance burns it binds oxygen from the air. By measuring the heat given off by animals he went even further: **respiration** too is slow burning. Food “burns” with oxygen in the body, just without a flame. At that time the word **oxidation** meant exactly this: binding oxygen.

Later, chemists noticed reactions that behave in the same way but involve no oxygen. Iron in the body changes between $\mathrm{Fe^{2+}}$ and $\mathrm{Fe^{3+}}$. Vitamin C removes iodine from the brown tincture of iodine that you know from first aid. What all these reactions have in common was found only once the electron was understood: **one substance gives away electrons, the other accepts them**.

This is how a pharmaceutical laboratory today checks whether a tablet for anaemia really contains as much iron as it says on the box. The calculation needs a correctly balanced equation. Balancing such an equation step by step is the aim of this lesson.

## Razlaga

**The number line of oxidation numbers.** You already know how to find oxidation numbers. Put them on a number line. When an atom gives away an electron, its number moves by $1$ to the right. When it accepts an electron, it moves by $1$ to the left.

Take the reaction used in the laboratory to measure the iron in a tablet: we mix the ion $\mathrm{Fe^{2+}}$ with the violet permanganate ion $\mathrm{MnO_4^-}$. In it, manganese has the number $+7$ (from $x + 4 \cdot (-2) = -1$). After the reaction we have $\mathrm{Fe^{3+}}$ and $\mathrm{Mn^{2+}}$.

:::risba premica
opis: A number line of oxidation numbers from 0 to 7. A short arc goes from 2 to 3: iron gives away one electron. A long arc goes from 7 to 2: manganese accepts five electrons.
od: 0
do: 7
skok: 2 -> 3 | Fe gives away 1 e⁻
skok: 7 -> 2 | Mn accepts 5 e⁻
podnapis: The length of the jump is the number of electrons transferred.
:::

The picture shows everything we need. Iron moves one step to the right, manganese five steps to the left. So manganese needs five electrons, but each iron ion gives only one. Therefore five $\mathrm{Fe^{2+}}$ ions must react for every $\mathrm{MnO_4^-}$.

**Names.** A move to the right (giving away electrons, the oxidation number rises) is **oxidation**. A move to the left (accepting electrons, the number falls) is **reduction**. A reaction in which electrons are transferred from one substance to another is called a **redox reaction**.

A substance that takes electrons from another is an **oxidising agent**; it is itself reduced in the process. A substance that gives electrons is a **reducing agent**; it is itself oxidised. Permanganate is the oxidising agent, $\mathrm{Fe^{2+}}$ is the reducing agent.

:::premisli
Could the oxidation of $\mathrm{Fe^{2+}}$ take place in a solution on its own, without something else being reduced? Why?
---
No. Electrons cannot stay free in a solution. Every electron that iron gives away must be accepted by something, so oxidation is always accompanied by reduction.
:::

**Half-reactions.** We write each of the two moves separately, with electrons $\mathrm{e^-}$ as particles. Such an equation is called a **half-reaction**. For the simple reaction of zinc with copper ions these are:

| half-reaction | equation | electrons |
|---|---|---|
| oxidation | $\mathrm{Zn \rightarrow Zn^{2+} + 2\,e^-}$ | on the right |
| reduction | $\mathrm{Cu^{2+} + 2\,e^- \rightarrow Cu}$ | on the left |

In the simulation “Redox: a metal in a salt solution” below, put zinc into a solution of a copper salt, and then copper into a solution of a zinc salt. Notice that copper is deposited only in the first case: zinc readily gives away electrons, but copper does not.

**The procedure for balancing in acidic solution.** Permanganate contains oxygen, which appears in the products in water. So we need a few more steps. For clarity we write the ion $\mathrm{H_3O^+}$ simply as $\mathrm{H^+}$.

1. Find the oxidation numbers and work out what is oxidised and what is reduced.
2. Write both half-reactions and balance all the atoms except O and H.
3. Balance the oxygen by adding $\mathrm{H_2O}$.
4. Balance the hydrogen by adding $\mathrm{H^+}$.
5. Balance the charge by adding $\mathrm{e^-}$.
6. Multiply the half-reactions so that the number of electrons given away equals the number accepted.
7. Add them, cancel identical particles on both sides, and check the atoms and the charge.

For permanganate we start by writing $\mathrm{MnO_4^- \rightarrow Mn^{2+}}$; the manganese is already balanced. There are four O atoms on the left, so we add $4\,\mathrm{H_2O}$ on the right. These bring eight H atoms, so we add $8\,\mathrm{H^+}$ on the left. The charge on the left is $-1 + 8 = 7$, on the right $2$.

:::premisli
How many electrons must you add on the left-hand side to make the charges equal? Does the number agree with the number line picture?
---
Five: $-1 + 8 - 5 = 2$. The half-reaction is $\mathrm{MnO_4^- + 8\,H^+ + 5\,e^- \rightarrow Mn^{2+} + 4\,H_2O}$. The long arc on the number line from $+7$ to $+2$ says the same.
:::

The half-reaction of iron is $\mathrm{Fe^{2+} \rightarrow Fe^{3+} + e^-}$. We multiply it by $5$ so that it gives away five electrons. The sum:

$$\mathrm{MnO_4^- + 5\,Fe^{2+} + 8\,H^+ \rightarrow Mn^{2+} + 5\,Fe^{3+} + 4\,H_2O}$$

Let us check the charge: left $-1 + 10 + 8 = 17$, right $2 + 15 = 17$.

## Rešeni primeri

### Example 1: a copper wire in a solution of silver ions

Silver nitrate solution is used in medicine to burn off warts. We dip a copper wire into this solution. Silver is deposited on the wire, and the solution turns blue because of $\mathrm{Cu^{2+}}$ ions. Balance the equation.

**Podatki:** reactants $\mathrm{Cu}$ and $\mathrm{Ag^+}$, products $\mathrm{Cu^{2+}}$ and $\mathrm{Ag}$
**Iščemo:** the balanced equation of the redox reaction

:::formula
Electrons given away = electrons accepted
:::

**Rešitev:**

1. Oxidation (copper from $0$ to $+2$): $\mathrm{Cu \rightarrow Cu^{2+} + 2\,e^-}$.
2. Reduction (silver from $+1$ to $0$): $\mathrm{Ag^+ + e^- \rightarrow Ag}$.
3. Copper gives away two electrons and a silver ion accepts one, so we multiply the reduction by $2$: $\mathrm{2\,Ag^+ + 2\,e^- \rightarrow 2\,Ag}$.
4. We add them, and the electrons cancel: $\mathrm{Cu + 2\,Ag^+ \rightarrow Cu^{2+} + 2\,Ag}$.
5. We check the charge: left $2 \cdot 1 = 2$, right also $2$.
6. Answer: $\mathrm{Cu + 2\,Ag^+ \rightarrow Cu^{2+} + 2\,Ag}$; copper is the reducing agent, the silver ion the oxidising agent.

### Example 2: vitamin C and iodine

Vitamin C (ascorbic acid, $\mathrm{C_6H_8O_6}$) decolourises iodine solution. Dehydroascorbic acid $\mathrm{C_6H_6O_6}$, iodide ions and $\mathrm{H^+}$ form. Balance the equation using half-reactions.

**Podatki:** $\mathrm{C_6H_8O_6}$ and $\mathrm{I_2}$ react to give $\mathrm{C_6H_6O_6}$, $\mathrm{I^-}$ and $\mathrm{H^+}$
**Iščemo:** the balanced equation

:::formula
Steps: atoms except O and H → $\mathrm{H_2O}$ → $\mathrm{H^+}$ → $\mathrm{e^-}$ → equal number of electrons → sum
:::

**Rešitev:**

1. Iodine goes from $0$ to $-1$, so it is reduced: $\mathrm{I_2 + 2\,e^- \rightarrow 2\,I^-}$.
2. For vitamin C, carbon and oxygen are already balanced (six atoms of each on each side). Two H atoms are missing on the right, so we add $\mathrm{2\,H^+}$: $\mathrm{C_6H_8O_6 \rightarrow C_6H_6O_6 + 2\,H^+}$.
3. The charge on the left is $0$, on the right $2$; we add two electrons on the right: $\mathrm{C_6H_8O_6 \rightarrow C_6H_6O_6 + 2\,H^+ + 2\,e^-}$. The electrons are on the right, so this is oxidation.
4. Both half-reactions have two electrons, so there is no need to multiply. We add them: $\mathrm{C_6H_8O_6 + I_2 \rightarrow C_6H_6O_6 + 2\,I^- + 2\,H^+}$.
5. Answer: the equation above; vitamin C is the reducing agent. We did not have to calculate the oxidation numbers of carbon at all, because the charge told us everything.

### Example 3: how much iron is in a tablet

We dissolve a tablet for anaemia in dilute sulfuric acid and titrate it with a $\mathrm{KMnO_4}$ solution with a concentration of $0.0200\,\mathrm{mol/L}$. To reach the equivalence point (the first lasting pink colour) we use $11.6\,\mathrm{mL}$. How many milligrams of iron are in the tablet?

**Podatki:** $c = 0.0200\,\mathrm{mol/L}$, $V = 11.6\,\mathrm{mL} = 0.0116\,\mathrm{L}$, $M(\mathrm{Fe}) = 55.85\,\mathrm{g/mol}$
**Iščemo:** the mass of iron $m(\mathrm{Fe})$

:::formula
$n(\mathrm{MnO_4^-}) = c \cdot V$; from the balanced equation $n(\mathrm{Fe^{2+}}) = 5 \cdot n(\mathrm{MnO_4^-})$; $m = n \cdot M$
:::

**Rešitev:**

1. First the equation. From the explanation: $\mathrm{MnO_4^- + 5\,Fe^{2+} + 8\,H^+ \rightarrow Mn^{2+} + 5\,Fe^{3+} + 4\,H_2O}$. The ratio is $1 : 5$.
2. Amount of permanganate: $0.0200 \cdot 0.0116 = 0.000232$, so $n(\mathrm{MnO_4^-}) = 2.32 \cdot 10^{-4}\,\mathrm{mol}$.
3. Each permanganate accepts five electrons, each iron ion gives away one: $5 \cdot 0.000232 = 0.00116$, so $n(\mathrm{Fe^{2+}}) = 1.16 \cdot 10^{-3}\,\mathrm{mol}$.
4. Mass: $0.00116 \cdot 55.85 = 0.064786$, so $m(\mathrm{Fe}) \approx 0.0648\,\mathrm{g}$.
5. Answer: the tablet contains about $64.8\,\mathrm{mg}$ of iron. Without a balanced equation we might have taken the ratio $1 : 1$ and got a result five times too small.

### Example 4: your turn

In acidic solution, hydrogen peroxide $\mathrm{H_2O_2}$ (a wound disinfectant) oxidises iodide ions $\mathrm{I^-}$ to iodine $\mathrm{I_2}$. Water forms in the process. Balance the equation.

**Podatki:** $\mathrm{H_2O_2}$, $\mathrm{I^-}$ and $\mathrm{H^+}$ react to give $\mathrm{I_2}$ and $\mathrm{H_2O}$
**Iščemo:** the balanced equation

:::formula
Electrons given away = electrons accepted; at the end check the atoms and the charge
:::

**Rešitev:**

1. Oxidation: $\mathrm{2\,I^- \rightarrow I_2 + 2\,e^-}$.
2. Reduction: oxygen goes from $-1$ to $-2$. Two O atoms give two water molecules on the right. These have four H atoms while $\mathrm{H_2O_2}$ has only two, so we add $\mathrm{2\,H^+}$ on the left. The charge on the left is then $2$, on the right $0$, so we also add two electrons on the left: $\mathrm{H_2O_2 + 2\,H^+ + 2\,e^- \rightarrow 2\,H_2O}$.
3. Compare the number of electrons, add the half-reactions and check them yourself.

:::premisli
What is the balanced equation?
---
There are two electrons in each half-reaction, so we just add them: $\mathrm{H_2O_2 + 2\,I^- + 2\,H^+ \rightarrow I_2 + 2\,H_2O}$. Charge: left $-2 + 2 = 0$, right $0$.
:::

## Pogoste napake

- **“An oxidising agent is oxidised.”** The name is misleading. An oxidising agent *causes* the oxidation of another substance, because it takes electrons from it; it accepts them itself and is reduced. This sentence may help: the oxidising agent is like an electron thief, and the one robbed is the reducing agent.
- **The atoms are balanced, but the charge is not.** The equation $\mathrm{Cu + Ag^+ \rightarrow Cu^{2+} + Ag}$ has the same atoms on both sides, but the charge on the left is $1$ and on the right $2$. Electrons do not disappear, so the charge must be the same on both sides.
- **Adding oxygen as $\mathrm{O_2}$ or $\mathrm{O^{2-}}$.** In aqueous solution we balance oxygen with water, and hydrogen with $\mathrm{H^+}$. There are no $\mathrm{O^{2-}}$ ions in water.
- **Electrons on the wrong side.** In oxidation the electrons are a product (on the right), in reduction a reactant (on the left). Check: you add electrons on the side with more positive charge.
- **Forgetting to multiply.** If you simply add the half-reactions, electrons are left in the equation. There are no electrons in the final equation.

## Povzetek

- Oxidation: giving away electrons, the oxidation number rises. Reduction: accepting electrons, the number falls. They always take place together.
- An oxidising agent accepts electrons and is reduced; a reducing agent gives away electrons and is oxidised.
- A half-reaction describes one part, with electrons: $\mathrm{Fe^{2+} \rightarrow Fe^{3+} + e^-}$.
- Balancing in acidic solution: atoms except O and H, then O with $\mathrm{H_2O}$, H with $\mathrm{H^+}$, charge with $\mathrm{e^-}$; multiply the half-reactions to get the same number of electrons, and add them.
- Permanganate and iron: $\mathrm{MnO_4^- + 5\,Fe^{2+} + 8\,H^+ \rightarrow Mn^{2+} + 5\,Fe^{3+} + 4\,H_2O}$, ratio $1 : 5$ for the titration.
- The final equation has balanced atoms and charge and contains no electrons.

## Drugače: Z analogijo

A redox reaction is like a money transfer. The electrons are euros that go from one account to another.

- The reducing agent is the payer: money flows out (oxidation).
- The oxidising agent is the recipient: money flows in (reduction).
- The half-reactions are the statements of the two accounts. One says “sent €$5$”, the other “received €$5$”.

The bank does not allow money to disappear or to be created from nothing. So the two statements must agree. If one $\mathrm{MnO_4^-}$ ion “charges” five electrons while a $\mathrm{Fe^{2+}}$ ion pays only one, five iron ions have to pay. Multiplying the half-reactions is exactly this matching of the statements.

## Drugače: Iz vsakdanjega življenja

Redox reactions are all around you:

- **A wound and peroxide.** When hydrogen peroxide foams on a wound, it breaks down into water and oxygen. The same element, oxygen, is reduced (to water) and oxidised (to $\mathrm{O_2}$) at the same time.
- **A brown apple.** Substances in a cut apple are oxidised by oxygen. If you drizzle lemon juice over it, the vitamin C gives away its electrons first and the apple stays lighter in colour.
- **Breathalyser.** Older breathalysers contained orange crystals that turn green with alcohol in the exhaled air. The alcohol is oxidised and the chromium is reduced.
- **Respiration.** In cells, glucose is oxidised step by step to $\mathrm{CO_2}$, and oxygen is reduced to water. Lavoisier was right: respiration is slow burning.

## Preveri se

? As an antioxidant in the body, vitamin C gives electrons to harmful particles. What is true of it?
- Vitamin C is an oxidising agent because it is oxidised.
~ An oxidising agent accepts electrons and is reduced. Whatever gives away electrons is a reducing agent.
+ Vitamin C is oxidised, so it is a reducing agent.
- Vitamin C is reduced, since it prevents oxidation.
~ It prevents the oxidation of other substances by being oxidised itself: it gives electrons away, it does not accept them.
> Whatever gives away electrons is oxidised and is a reducing agent. Vitamin C “sacrifices” its electrons so that other molecules do not lose theirs.

? Which reaction is **not** a redox reaction?
- $\mathrm{2\,Mg + O_2 \rightarrow 2\,MgO}$
~ Magnesium goes from $0$ to $+2$, oxygen from $0$ to $-2$. This is a classic redox reaction.
- $\mathrm{Zn + 2\,H^+ \rightarrow Zn^{2+} + H_2}$
~ The acid does not donate a proton to a base here: zinc gives away electrons and hydrogen accepts them ($+1$ to $0$).
+ $\mathrm{H^+ + OH^- \rightarrow H_2O}$
- $\mathrm{2\,H_2O_2 \rightarrow 2\,H_2O + O_2}$
~ There is only one substance, but the oxygen in it goes from $-1$ to both $-2$ and $0$. The oxidation numbers change.
> In neutralisation all the oxidation numbers stay the same (H $+1$, O $-2$); a proton is transferred, not an electron.

? Why do we multiply the half-reactions before adding them so that they have the same number of electrons?
- So that there is the same number of oxygen atoms on both sides.
~ We balance oxygen earlier, with water. Multiplying matches the electrons, not the oxygen.
+ Because electrons do not stay free: the oxidising agent must accept as many as the reducing agent gives away.
- Because the oxidising agent and the reducing agent must always react in the ratio $1 : 1$.
~ It is precisely because of the different numbers of electrons that the ratio is often not $1 : 1$, e.g. permanganate and iron $1 : 5$.
> Electron transfer is like a money transfer: the amount given must equal the amount received. That is why electrons disappear in the final equation.

? How many electrons does one $\mathrm{MnO_4^-}$ ion accept when $\mathrm{Mn^{2+}}$ forms in acidic solution?
- $7$
~ $+7$ is the oxidation number of manganese at the start, not the change. What counts is the move from $+7$ to $+2$.
+ $5$
- $2$
~ $2+$ is the charge of the product. You have to count by how much the oxidation number decreases.
- $8$
~ $8$ is the number of $\mathrm{H^+}$ ions in the half-reaction, not of electrons.
> Manganese goes from $+7$ to $+2$, which is five steps: $\mathrm{MnO_4^- + 8\,H^+ + 5\,e^- \rightarrow Mn^{2+} + 4\,H_2O}$.

? A student is balancing the reaction of aluminium with copper ions. (1) $\mathrm{Al \rightarrow Al^{3+} + 3\,e^-}$ (2) $\mathrm{Cu^{2+} + 2\,e^- \rightarrow Cu}$ (3) Sum: $\mathrm{Al + Cu^{2+} \rightarrow Al^{3+} + Cu}$. Which step is wrong?
- step (1)
~ Aluminium goes from $0$ to $+3$ and gives away three electrons; these are correctly on the right.
- step (2)
~ A copper ion accepts two electrons; these are correctly on the left.
+ step (3)
- none, the equation is correct
~ The atoms do match, but the charge does not: left $2$, right $3$.
> $3$ electrons are given away and $2$ accepted. We multiply the first half-reaction by $2$ and the second by $3$: $\mathrm{2\,Al + 3\,Cu^{2+} \rightarrow 2\,Al^{3+} + 3\,Cu}$.

? We titrate a solution of iron(II) ions with potassium permanganate. To reach the colour change we use $10.0\,\mathrm{mL}$ of $\mathrm{KMnO_4}$ solution with a concentration of $0.0200\,\mathrm{mol/L}$. How many millimoles of $\mathrm{Fe^{2+}}$ were in the solution?
= 1.00 mmol | 0.01
~ 0.2 | This is the amount of permanganate. One $\mathrm{MnO_4^-}$ ion oxidises five $\mathrm{Fe^{2+}}$ ions.
~ 0.04 | You turned the ratio upside down: there are five times more iron ions than permanganate, not five times fewer.
> $n(\mathrm{MnO_4^-}) = 0.0200\,\mathrm{mol/L} \cdot 0.0100\,\mathrm{L} = 2.00 \cdot 10^{-4}\,\mathrm{mol}$, $n(\mathrm{Fe^{2+}}) = 5 \cdot 2.00 \cdot 10^{-4}\,\mathrm{mol} = 1.00 \cdot 10^{-3}\,\mathrm{mol} = 1.00\,\mathrm{mmol}$.

? How many moles of electrons does $0.10\,\mathrm{mol}$ of permanganate ions accept when they are reduced to $\mathrm{Mn^{2+}}$ in acidic solution?
= 0.50 mol | 0.005
~ 0.70 | Manganese does not go to $0$: it passes from $+7$ to $+2$, which is $5$ electrons per ion.
~ 0.20 | $2$ is the final oxidation number of manganese, not the number of electrons accepted.
> Manganese passes from $+7$ to $+2$: each ion accepts $5$ electrons, so $0.10\,\mathrm{mol} \cdot 5 = 0.50\,\mathrm{mol}$ of electrons.

:::simboli
n | amount of substance (of permanganate or iron ions) | n = c \cdot V | mol | $n(\mathrm{Fe^{2+}}) = 5 \cdot n(\mathrm{MnO_4^-})$
c | amount concentration of the KMnO₄ solution | | mol/L
V | volume of KMnO₄ solution used | | L
m | mass of iron | m = n \cdot M | g
M | molar mass of iron | | g/mol
\mathrm{e^-} | electron | | – | not present in the final equation
:::
