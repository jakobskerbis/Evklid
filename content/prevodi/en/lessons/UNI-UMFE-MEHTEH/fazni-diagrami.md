---
izvirnik: 3e0325493d5d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Let us start with an exam question that you cannot solve yet. The blade of a surgical scalpel is made of carbon steel with $0.6\,\%$ carbon. After forging, the manufacturer cools it slowly in a furnace. What percentage of the blade is pearlite at room temperature, and what percentage is ferrite that formed before it?

At first sight you need a microscope and a lot of patience for this. A metallurgist, however, calculates the answer in half a minute, with a pencil and a single picture: the phase diagram. The same picture is used by a dental technician choosing a solder for a dental bridge and by an engineer designing the heat treatment of surgical tools. At the end of the worked examples we will return to the scalpel with all the tools we need.

## Razlaga

### What we observe during cooling

From the previous lesson you know that a metal builds a crystal lattice when it solidifies. But what happens when we mix two metals? Let us do a thought experiment. We heat up a melt, immerse a thermocouple in it and record the temperature during slow cooling. We get a **cooling curve**. Three measurements on the copper-nickel system (the values are rounded):

| sample | curve | solidification |
|---|---|---|
| pure Cu | plateau | $1085\,^\circ\mathrm{C}$ |
| Cu + $35\,\%$ Ni | kink | $1270$–$1230\,^\circ\mathrm{C}$ |
| pure Ni | plateau | $1455\,^\circ\mathrm{C}$ |

“Plateau” means a horizontal part of the curve, “kink” only a change of gradient; the temperatures for the alloy are approximate.

A pure metal solidifies at a single temperature: as long as the melt is solidifying, the latent heat of fusion released keeps the temperature in place. An alloy, however, solidifies over a **temperature range**. The curve does not stop, it only slows down. When we repeat the experiment for several compositions and plot the start and end of solidification on a temperature-composition graph, the points arrange themselves into two curves. The upper one joins the starts, the lower one the ends. Between them is a region where melt and crystals exist at the same time.

This is already a phase diagram. Before we explain it, we need precise terms.

**Definition.** A *component* is a chemically independent substance that the system is made of (Cu and Ni; Fe and C). A *phase* is a homogeneous part of the system with uniform structure and composition, separated from other phases by a boundary surface (the melt, a solid solution, the compound $\mathrm{Fe_3C}$). A *solid solution* is a crystal of one component in which atoms of the other are incorporated substitutionally or interstitially.

**Definition.** The *equilibrium phase diagram* of a binary system at constant pressure shows which phases are in equilibrium at a given temperature $T$ and composition $c_0$. We measure the composition in **mass per cent** of one component. The *liquidus* is the curve above which everything is melt. The *solidus* is the curve below which everything is solid. The *solvus* is the limit of solubility in the solid state.

Copper and nickel both have the FCC lattice and similar atomic radii, so they mix in all proportions. Such a system is **isomorphous**: in the solid state there is a single solid solution $\alpha$, and between the liquidus and the solidus lies the lens-shaped two-phase region $\mathrm{L} + \alpha$.

### The phase rule

Why does a pure metal have a plateau and an alloy not? The answer is given by the Gibbs phase rule.

**Theorem (Gibbs phase rule at constant pressure).** For a system in equilibrium with $K$ components and $P$ phases, the number of degrees of freedom is

$$F = K - P + 1$$

Degrees of freedom are variables (temperature, compositions of the phases) that we can change without any phase disappearing or a new one forming.

- Pure metal during solidification: $K = 1$, $P = 2$, so $F = 0$. The temperature is fixed and the curve has a plateau.
- Alloy in the $\mathrm{L} + \alpha$ region: $K = 2$, $P = 2$, so $F = 1$. The temperature can change, and the compositions of both phases follow it.

:::premisli
In a binary system, a melt and two solid phases are in equilibrium at the same time at a certain point. Predict what the cooling curve will look like for this composition.
---
$K = 2$ and $P = 3$, so $F = 2 - 3 + 1 = 0$. The temperature is fixed, as for a pure metal, so the curve shows a horizontal plateau. Such a point is, for example, the eutectic, which we will meet below, or the peritectic (section “More precisely”).
:::

### The tie line and the lever rule

Take an alloy with composition $c_0$ at a temperature $T$ inside a two-phase region. Through the point $(c_0, T)$ we draw a horizontal **tie line** (conode) to both boundaries of the region. Its ends tell us the **compositions of the phases**: the left end on the liquidus gives the composition of the melt $c_\mathrm{L}$, the right end on the solidus the composition of the crystals $c_\alpha$. Careful: neither of the two phases has the composition $c_0$.

How much there is of each phase is given by the **lever rule**. Think of the tie line as a seesaw with its pivot at $c_0$. The mass fraction of one phase is the length of the opposite arm divided by the whole length.

**Theorem (lever rule).** For an alloy with composition $c_0$ in the two-phase region $\mathrm{L} + \alpha$, the mass fractions of the phases are

$$W_\mathrm{L} = \frac{c_\alpha - c_0}{c_\alpha - c_\mathrm{L}}$$

$$W_\alpha = \frac{c_0 - c_\mathrm{L}}{c_\alpha - c_\mathrm{L}}$$

**Derivation.** Let the alloy have mass $m$ and let $m_\mathrm{L}$ and $m_\alpha$ be the masses of the phases. Conservation of mass gives $m_\mathrm{L} + m_\alpha = m$, that is, $W_\mathrm{L} + W_\alpha = 1$. Conservation of the mass of nickel gives $c_0\,m = c_\mathrm{L}\,m_\mathrm{L} + c_\alpha\,m_\alpha$. We divide by $m$ and substitute $W_\alpha = 1 - W_\mathrm{L}$:

$$c_0 = c_\mathrm{L}\,W_\mathrm{L} + c_\alpha\,(1 - W_\mathrm{L})$$

Hence $W_\mathrm{L}\,(c_\alpha - c_\mathrm{L}) = c_\alpha - c_0$, which is the first formula. The second follows from $W_\alpha = 1 - W_\mathrm{L}$. ∎

The rule holds only in a two-phase region, where a tie line exists. In a single-phase region the fraction of the only phase is $1$ and its composition is $c_0$. The same formula holds for any pair of phases: instead of $\mathrm{L}$ and $\alpha$ we insert the phases that lie at the ends of the tie line.

### The eutectic system

Silver and copper both have the FCC lattice, but in the solid state they mix only partly. The Ag-Cu diagram has two solid solutions: $\alpha$, rich in copper, which at $779\,^\circ\mathrm{C}$ dissolves at most $8.0\,\%$ Ag, and $\beta$, rich in silver, which dissolves at most $8.8\,\%$ Cu (that is, $91.2\,\%$ Ag). The liquidus lines from both sides fall and meet at the **eutectic point** E: $71.9\,\%$ Ag at $779\,^\circ\mathrm{C}$.

**Definition.** The *eutectic reaction* is the isothermal transformation of one melt into two solid phases:

$$\mathrm{L} \to \alpha + \beta$$

An alloy with the eutectic composition solidifies at a single temperature, the lowest in the system. The product is the **eutectic**: a fine, often lamellar mixture of the phases $\alpha$ and $\beta$. An alloy to the left of E (with more than $8.0\,\%$ Ag) is *hypoeutectic*: first **primary** crystals of $\alpha$ form, the remaining melt becomes richer in silver and at $779\,^\circ\mathrm{C}$ reaches the composition of E. It then solidifies as the eutectic. An alloy to the right of E is *hypereutectic* and has primary crystals of $\beta$.

We must distinguish two questions. Which **phases** are in the alloy? Below the eutectic temperature only $\alpha$ and $\beta$. Which **microstructural constituents** do we see? Primary $\alpha$ and the eutectic. The eutectic is not a phase; it is a mixture of two phases with a characteristic shape. For the constituents, we use the lever rule just below the eutectic temperature, on the tie line from $c_\alpha = 8.0\,\%$ to the point E.

### The iron-carbon diagram

The most important diagram in engineering is the **metastable** $\mathrm{Fe}$-$\mathrm{Fe_3C}$ **diagram**. On the right it ends at $6.67\,\%$ C, which is the composition of cementite. The phases:

- **ferrite** $\alpha$: a solid solution of C in BCC iron, at most $0.022\,\%$ C at $727\,^\circ\mathrm{C}$; soft;
- **austenite** $\gamma$: a solid solution of C in FCC iron, at most $2.11\,\%$ C at $1147\,^\circ\mathrm{C}$;
- **cementite** $\mathrm{Fe_3C}$: iron carbide with $6.67\,\%$ C; very hard and brittle;
- at high temperatures also $\delta$-ferrite and the melt.

Key points:

- the **eutectic** at $1147\,^\circ\mathrm{C}$ and $4.30\,\%$ C: $\mathrm{L} \to \gamma + \mathrm{Fe_3C}$; the mixture is **ledeburite**;
- the **eutectoid** at $727\,^\circ\mathrm{C}$ and $0.77\,\%$ C: $\gamma \to \alpha + \mathrm{Fe_3C}$; the mixture is **pearlite**, thin alternating lamellae of ferrite and cementite.

**Definition.** The *eutectoid reaction* is the isothermal transformation of one **solid** phase into two other solid phases. It differs from the eutectic reaction only in that the initial phase is solid.

The boundary between steel and cast iron is $2.11\,\%$ C (in some sources, mainly German ones, $2.06\,\%$). Steel with less than $0.77\,\%$ C is **hypoeutectoid**, with more it is **hypereutectoid**. A sketch of the steel region (the boundaries are simplified to straight lines):

:::risba graf
opis: The steel region in the iron-cementite diagram. The horizontal axis is the mass fraction of carbon from 0 to 2.4 per cent, the vertical axis the temperature from 600 to 1200 degrees Celsius. The A₃ line falls from 912 degrees at 0 per cent to the point S at 0.77 per cent and 727 degrees. The horizontal line A₁ runs at 727 degrees. The A cm line rises from the point S to 2.11 per cent at 1147 degrees. Above A₃ and A cm is austenite γ, between A₃ and A₁ the region α + γ, and to the right of A cm the region γ + Fe₃C. Below A₁ there is α + P to the left of 0.77 per cent and P + Fe₃C to the right.
x: 0 .. 2,4 | 0,5 | % C
y: 600 .. 1200 | 100 | T/°C
oznake: ne
oznakax: 0 | 0
oznakax: 0,77 | 0,77
oznakax: 2,11 | 2,11
oznakay: 727 | 727
oznakay: 912 | 912
oznakay: 1147 | 1147
črta: 0; 912 -> 0,77; 727 | modra debelo
črta: 0; 727 -> 2,4; 727 | oranžna debelo
črta: 0,77; 727 -> 2,11; 1147 | zelena debelo
črta: 0,77; 600 -> 0,77; 727 | siva črtkano
črta: 2,11; 600 -> 2,11; 1147 | siva črtkano
črta: 0; 1147 -> 2,11; 1147 | siva črtkano
točka: 0,77; 727 | S | pod desno
napis: 0,28; 880 | A_3 | desno | modra
napis: 1,9; 727 | A_1 | nad | oranžna
napis: 1,35; 960 | A_{cm} | levo | zelena
napis: 0,8; 1050 | γ | sredina
napis: 0,22; 770 | α + γ | sredina
napis: 1,75; 900 | γ + Fe_3C | sredina
napis: 0,38; 660 | α + P | sredina
napis: 1,45; 660 | P + Fe_3C | sredina
podnapis: The steel region in the Fe-Fe₃C diagram; the boundaries are simplified to straight lines
:::

The line from $912\,^\circ\mathrm{C}$ to the point S is $A_3$, the horizontal line at $727\,^\circ\mathrm{C}$ is $A_1$, and the line from S upwards towards $2.11\,\%$ is $A_\mathrm{cm}$. P stands for pearlite.

During slow cooling of a hypoeutectoid steel, **proeutectoid ferrite** forms from the austenite between $A_3$ and $A_1$. Ferrite dissolves almost no carbon, so the remaining austenite becomes richer in carbon and at $727\,^\circ\mathrm{C}$ reaches $0.77\,\%$. Then all of it transforms into pearlite. In a hypereutectoid steel, **secondary cementite** forms along the austenite grain boundaries below $A_\mathrm{cm}$.

:::premisli
Why does every slowly cooled hypoeutectoid steel have pearlite of the same composition just below $727\,^\circ\mathrm{C}$, no matter whether it has $0.2\,\%$ or $0.6\,\%$ C?
---
Pearlite forms from austenite, which at $727\,^\circ\mathrm{C}$ has always reached the eutectoid composition of $0.77\,\%$ C. The composition of the steel determines only how much austenite is still left at that point, that is, how much pearlite forms, but not its composition.
:::

## Rešeni primeri

### Example 1: an alloy for hospital door handles

Copper alloys on door handles and hospital bed rails reduce the number of bacteria on the surface. A foundry worker casts $5\,\mathrm{kg}$ of a Cu alloy with $35\,\%$ Ni. At $1250\,^\circ\mathrm{C}$ he reads from the diagram that the melt has $31.5\,\%$ Ni and the $\alpha$ crystals $42.5\,\%$ Ni. How much melt and how many kilograms of crystals are there at this temperature?

**Podatki:** $m = 5\,\mathrm{kg}$, $c_0 = 35\,\%$ Ni, $c_\mathrm{L} = 31.5\,\%$ Ni, $c_\alpha = 42.5\,\%$ Ni, $T = 1250\,^\circ\mathrm{C}$
**Iščemo:** mass fractions $W_\mathrm{L}$, $W_\alpha$ and the masses of the phases

:::formula
$W_\mathrm{L} = \dfrac{c_\alpha - c_0}{c_\alpha - c_\mathrm{L}}$, $W_\alpha = 1 - W_\mathrm{L}$
:::

**Rešitev:**

1. The point lies in the $\mathrm{L} + \alpha$ lens, because $31.5 < 35 < 42.5$; so we may use the lever rule.
2. Melt: $W_\mathrm{L} = \dfrac{42.5 - 35}{42.5 - 31.5} = \dfrac{7.5}{11} \approx 0.682$.
3. Crystals: $W_\alpha = 1 - 0.682 = 0.318$.
4. Masses: $m_\mathrm{L} = 0.682 \cdot 5\,\mathrm{kg} \approx 3.41\,\mathrm{kg}$ and $m_\alpha \approx 1.59\,\mathrm{kg}$.
5. Answer: at $1250\,^\circ\mathrm{C}$ there are about $3.4\,\mathrm{kg}$ of melt with $31.5\,\%$ Ni and $1.6\,\mathrm{kg}$ of crystals with $42.5\,\%$ Ni. The melt is closer to the composition $c_0$, so there is more of it.

### Example 2: silver solder for a dental bridge

A dental technician solders the parts of a dental bridge with an Ag-Cu solder with $50\,\%$ Ag. Which microstructural constituents and which phases does the solder have just below $779\,^\circ\mathrm{C}$, and in what proportions? From the diagram: $c_\alpha = 8.0\,\%$ Ag, $c_\mathrm{E} = 71.9\,\%$ Ag, $c_\beta = 91.2\,\%$ Ag.

**Podatki:** $c_0 = 50\,\%$ Ag, $c_\alpha = 8.0\,\%$ Ag, $c_\mathrm{E} = 71.9\,\%$ Ag, $c_\beta = 91.2\,\%$ Ag, $T_\mathrm{E} = 779\,^\circ\mathrm{C}$
**Iščemo:** fractions of primary $\alpha$ and eutectic, fractions of the phases $\alpha$ and $\beta$

:::formula
Constituents: $W_\mathrm{e} = \dfrac{c_0 - c_\alpha}{c_\mathrm{E} - c_\alpha}$; phases: $W_\beta = \dfrac{c_0 - c_\alpha}{c_\beta - c_\alpha}$
:::

**Rešitev:**

1. Because $50 < 71.9$, the solder is hypoeutectic: primary crystals of $\alpha$ form first.
2. Just above $779\,^\circ\mathrm{C}$ the remaining melt has exactly the eutectic composition, and all of it then solidifies into the eutectic. The fraction of eutectic is therefore equal to the fraction of this melt: $W_\mathrm{e} = \dfrac{50 - 8}{71.9 - 8} = \dfrac{42}{63.9} \approx 0.657$.
3. Primary $\alpha$: $W_\mathrm{p} = 1 - 0.657 = 0.343$.
4. For the phases, the tie line extends across the whole two-phase region to $91.2\,\%$: $W_\beta = \dfrac{50 - 8}{91.2 - 8} = \dfrac{42}{83.2} \approx 0.505$, so $W_\alpha \approx 0.495$.
5. Answer: the microstructure has about $34\,\%$ primary $\alpha$ and $66\,\%$ eutectic; by phases there is about $50\,\%$ $\alpha$ and $50\,\%$ $\beta$. This is because part of the $\alpha$ phase is also in the eutectic.

### Example 3 (exam level): the scalpel blade

Let us return to the question from the beginning. We cool a blade made of carbon steel with $0.6\,\%$ C slowly from $900\,^\circ\mathrm{C}$. (a) Describe the course of the transformations and estimate the temperature $A_3$ if we replace the $A_3$ line with a line segment from $(0\,\%, 912\,^\circ\mathrm{C})$ to $(0.77\,\%, 727\,^\circ\mathrm{C})$. (b) Calculate the fractions of proeutectoid ferrite and pearlite just below $727\,^\circ\mathrm{C}$. (c) Calculate the fractions of the phases ferrite and cementite.

**Podatki:** $c_0 = 0.6\,\%$ C, $c_\alpha = 0.022\,\%$ C, $c_\mathrm{S} = 0.77\,\%$ C, $c_\mathrm{cem} = 6.67\,\%$ C, $A_1 = 727\,^\circ\mathrm{C}$, line segment $A_3$ from $912$ to $727\,^\circ\mathrm{C}$
**Iščemo:** $A_3$ for this steel, fractions of the constituents $W_\mathrm{pf}$ and $W_\mathrm{per}$, fractions of the phases $W_\alpha$ and $W_\mathrm{cem}$

:::formula
$A_3 \approx 912\,^\circ\mathrm{C} - 185\,^\circ\mathrm{C} \cdot \dfrac{c_0}{0.77\,\%}$; $W_\mathrm{per} = \dfrac{c_0 - c_\alpha}{c_\mathrm{S} - c_\alpha}$; $W_\mathrm{cem} = \dfrac{c_0 - c_\alpha}{c_\mathrm{cem} - c_\alpha}$
:::

**Rešitev:**

1. At $900\,^\circ\mathrm{C}$ the steel is all austenite. The drop of the line segment is $912 - 727 = 185$, so $A_3 \approx 912 - 185 \cdot \dfrac{0.6}{0.77} \approx 768$, that is, about $768\,^\circ\mathrm{C}$.
2. Between $768$ and $727\,^\circ\mathrm{C}$ proeutectoid ferrite forms, and the remaining austenite becomes richer in carbon up to $0.77\,\%$.
3. Just above $727\,^\circ\mathrm{C}$ the fraction of austenite is $W_\gamma = \dfrac{0.6 - 0.022}{0.77 - 0.022} = \dfrac{0.578}{0.748} \approx 0.773$. All of it transforms into pearlite, so $W_\mathrm{per} \approx 0.773$.
4. Proeutectoid ferrite: $W_\mathrm{pf} = 1 - 0.773 = 0.227$.
5. Phases: the tie line below $727\,^\circ\mathrm{C}$ goes from ferrite to cementite, $W_\mathrm{cem} = \dfrac{0.6 - 0.022}{6.67 - 0.022} = \dfrac{0.578}{6.648} \approx 0.087$, so $W_\alpha \approx 0.913$.
6. Answer: the blade has about $77\,\%$ pearlite and $23\,\%$ proeutectoid ferrite; by phases there is about $91\,\%$ ferrite and only $9\,\%$ cementite. Below $727\,^\circ\mathrm{C}$ the fractions hardly change during slow cooling to room temperature.

### Example 4: your turn

The blade of a microtome, which biologists use to cut thin slices of tissue, is made of slowly cooled steel with $1.2\,\%$ C. How much secondary cementite and how much pearlite does it have just below $727\,^\circ\mathrm{C}$?

**Podatki:** $c_0 = 1.2\,\%$ C, $c_\mathrm{S} = 0.77\,\%$ C, $c_\mathrm{cem} = 6.67\,\%$ C
**Iščemo:** fractions of the constituents $W_\mathrm{sc}$ and $W_\mathrm{per}$

:::formula
$W_\mathrm{sc} = \dfrac{c_0 - c_\mathrm{S}}{c_\mathrm{cem} - c_\mathrm{S}}$
:::

**Rešitev:**

1. Because $1.2 > 0.77$, the steel is hypereutectoid: secondary cementite forms below $A_\mathrm{cm}$, and the austenite is depleted to $0.77\,\%$ C.
2. The tie line just above $727\,^\circ\mathrm{C}$ goes from $0.77\,\%$ (austenite that will become pearlite) to $6.67\,\%$ (cementite).
3. Calculate both fractions.

:::premisli
What are $W_\mathrm{sc}$ and $W_\mathrm{per}$?
---
$W_\mathrm{sc} = \dfrac{1.2 - 0.77}{6.67 - 0.77} = \dfrac{0.43}{5.9} \approx 0.073$ and $W_\mathrm{per} \approx 0.927$. The blade has about $7\,\%$ secondary cementite, which forms a network along the grain boundaries, and $93\,\%$ pearlite.
:::

## Pogoste napake

- **The composition of a phase confused with the composition of the alloy.** The student says that the melt in Example 1 has $35\,\%$ Ni. The compositions of the phases are at the ends of the tie line ($31.5$ and $42.5\,\%$); $c_0$ is only the pivot of the seesaw.
- **The lever the wrong way round.** For $W_\mathrm{L}$ some people take the arm from the liquidus to $c_0$, because it lies “on the side of the melt”. The fraction of a phase is the opposite arm: the closer $c_0$ is to the boundary of a phase, the more of that phase there is. Test: when $c_0$ slides onto the liquidus, we must have $W_\mathrm{L} = 1$.
- **Counting the eutectic or pearlite as a phase.** Pearlite is a mixture of ferrite and cementite. For the fraction of pearlite the tie line extends to $0.77\,\%$, for the fraction of cementite as a phase to $6.67\,\%$. Two different questions, two different lines.
- **The lever rule in a single-phase region.** At $900\,^\circ\mathrm{C}$ a steel with $0.6\,\%$ C is all austenite. There is no tie line there, so the fraction of austenite is $1$.
- **The wrong limit for steel.** Steel ends at $2.11\,\%$ C, not at $0.77\,\%$; the eutectoid composition only separates hypoeutectoid from hypereutectoid steels.

## Povzetek

- A phase diagram at constant pressure tells us which phases are in equilibrium at $T$ and $c_0$. The liquidus, solidus and solvus bound the regions.
- Phase rule $F = K - P + 1$: a pure metal and a eutectic solidify at a constant temperature ($F = 0$), an alloy in a two-phase region over a range ($F = 1$).
- The tie line gives the compositions of the phases, the lever rule their mass fractions: $W_\mathrm{L} = \frac{c_\alpha - c_0}{c_\alpha - c_\mathrm{L}}$. It is derived from conservation of mass.
- An isomorphous system (Cu-Ni) has a single solid solution; a eutectic one (Ag-Cu) has the reaction $\mathrm{L} \to \alpha + \beta$ at a constant temperature.
- Fe-$\mathrm{Fe_3C}$: the eutectic ledeburite at $1147\,^\circ\mathrm{C}$ and $4.30\,\%$ C, the eutectoid pearlite at $727\,^\circ\mathrm{C}$ and $0.77\,\%$ C.
- Solubility of carbon: ferrite at most $0.022\,\%$, austenite at most $2.11\,\%$; cementite has $6.67\,\%$ C.
- Distinguish phases (ferrite, cementite) from microstructural constituents (proeutectoid ferrite, pearlite, secondary cementite).

## Za izpit

You need to be able to state:

- the definitions of component, phase, solid solution, liquidus, solidus and solvus;
- the Gibbs phase rule at constant pressure, and use it to explain the plateau on a cooling curve;
- the derivation of the lever rule from conservation of mass, and the condition for when it holds;
- the difference between the eutectic and the eutectoid reaction, with both examples from the Fe-$\mathrm{Fe_3C}$ diagram;
- all the points of the Fe-$\mathrm{Fe_3C}$ diagram with temperatures and compositions, and the names of the phases and constituents.

### Task 1

A white cast iron casting with $3.0\,\%$ C and a mass of $20\,\mathrm{kg}$ cools slowly. (a) Which phases does it have just above $1147\,^\circ\mathrm{C}$, and in what proportions? (b) How many kilograms of ledeburite form? (c) What is the mass fraction of cementite as a phase just below $727\,^\circ\mathrm{C}$? Use $c_\gamma = 2.11\,\%$, $c_\mathrm{E} = 4.30\,\%$, $c_\alpha = 0.022\,\%$ and $c_\mathrm{cem} = 6.67\,\%$ C.

**Rešitev:**

1. Because $2.11 < 3.0 < 4.30$, the alloy is hypoeutectic. Just above $1147\,^\circ\mathrm{C}$ it is in the $\mathrm{L} + \gamma$ region with $c_\gamma = 2.11\,\%$ and a melt of the eutectic composition $4.30\,\%$.
2. Melt: $W_\mathrm{L} = \dfrac{3.0 - 2.11}{4.30 - 2.11} = \dfrac{0.89}{2.19} \approx 0.406$; primary austenite $W_\gamma \approx 0.594$.
3. All of this melt solidifies into ledeburite at $1147\,^\circ\mathrm{C}$: $m = 0.406 \cdot 20\,\mathrm{kg} \approx 8.1\,\mathrm{kg}$.
4. Below $727\,^\circ\mathrm{C}$ the only phases are ferrite and cementite: $W_\mathrm{cem} = \dfrac{3.0 - 0.022}{6.67 - 0.022} = \dfrac{2.978}{6.648} \approx 0.448$.
5. Answer: (a) about $41\,\%$ melt and $59\,\%$ austenite; (b) about $8.1\,\mathrm{kg}$ of ledeburite; (c) about $45\,\%$ cementite. This is why white cast iron is hard and brittle.

### Task 2

State the Gibbs phase rule at constant pressure precisely. Use it to explain why an alloy with the eutectic composition has no solidification range, while an alloy with $50\,\%$ Ag in the Ag-Cu system does. Then derive the lever rule for the phases $\alpha$ and $\beta$ from conservation of mass.

**Rešitev:**

1. Rule: in equilibrium with $K$ components and $P$ phases at constant pressure, $F = K - P + 1$.
2. Eutectic composition: during solidification L, $\alpha$ and $\beta$ are present at the same time, so $F = 2 - 3 + 1 = 0$. The temperature is fixed ($779\,^\circ\mathrm{C}$) and the curve has one plateau.
3. Solder with $50\,\%$ Ag: at first only L and $\alpha$ are present, $F = 2 - 2 + 1 = 1$. The temperature falls while primary crystals form; only at the end, at $779\,^\circ\mathrm{C}$, does the plateau for the eutectic follow. The range is from the liquidus to $779\,^\circ\mathrm{C}$.
4. Derivation: $m_\alpha + m_\beta = m$ and $c_\alpha m_\alpha + c_\beta m_\beta = c_0 m$. With $W_\alpha = 1 - W_\beta$ we get $c_\alpha (1 - W_\beta) + c_\beta W_\beta = c_0$, so $W_\beta = \dfrac{c_0 - c_\alpha}{c_\beta - c_\alpha}$ and $W_\alpha = \dfrac{c_\beta - c_0}{c_\beta - c_\alpha}$.
5. The rule holds only on a tie line inside a two-phase region and only in equilibrium.

### Task 3

A metallographer uses image analysis of an electron micrograph of a slowly cooled hypoeutectoid steel and measures that the fraction of cementite as a phase is $10\,\%$. The densities of ferrite and cementite are almost equal, so this is also the mass fraction. What is the carbon content of the steel and what is the fraction of pearlite?

**Rešitev:**

1. Tie line for the phases: $W_\mathrm{cem} = \dfrac{c_0 - 0.022}{6.67 - 0.022}$.
2. From $W_\mathrm{cem} = 0.10$ it follows that $c_0 = 0.022 + 0.10 \cdot 6.648 \approx 0.687$, that is, about $0.69\,\%$ C.
3. Pearlite: $W_\mathrm{per} = \dfrac{0.687 - 0.022}{0.77 - 0.022} = \dfrac{0.665}{0.748} \approx 0.889$.
4. Answer: the steel has about $0.69\,\%$ C and about $89\,\%$ pearlite. Because $0.69 < 0.77$, the assumption of a hypoeutectoid steel is satisfied.

## Drugače: Korak za korakom s številkami

Let us follow a steel with $0.4\,\%$ C from $900\,^\circ\mathrm{C}$ downwards and watch how the composition and the fraction of austenite change. We again replace the $A_3$ line with a line segment.

1. *$900\,^\circ\mathrm{C}$:* all austenite, $W_\gamma = 1$, composition $0.4\,\%$ C.
2. *The $A_3$ line:* $912 - 185 \cdot \frac{0.4}{0.77} \approx 816$, that is, about $816\,^\circ\mathrm{C}$. The first ferrite appears.
3. *$760\,^\circ\mathrm{C}$:* on the $A_3$ segment we read the composition of the austenite $\frac{912 - 760}{185} \cdot 0.77 \approx 0.63\,\%$ C, while the ferrite has about $0.02\,\%$. The fraction of ferrite is $\frac{0.63 - 0.4}{0.63 - 0.02} \approx 0.38$.
4. *Just above $727\,^\circ\mathrm{C}$:* the austenite has $0.77\,\%$, the fraction of ferrite is $\frac{0.77 - 0.4}{0.748} \approx 0.49$.
5. *Just below $727\,^\circ\mathrm{C}$:* the remaining austenite becomes pearlite, $W_\mathrm{per} \approx 0.51$.

You can see the pattern: as the temperature falls, the austenite shrinks and becomes richer in carbon until it reaches the point S. A steel with $0.4\,\%$ C is therefore approximately half pearlite, which is a good rule for a quick estimate: the fraction of pearlite is approximately $c_0 / 0.77$.

## Drugače: Bolj natančno

The $\mathrm{Fe}$-$\mathrm{Fe_3C}$ diagram is **metastable**. In time cementite decomposes into iron and graphite, but at room temperature this is immensely slow. In grey cast iron, silicon and slow cooling speed up the formation of graphite; the stable Fe-C diagram applies there, and its lines are only slightly shifted.

At the upper left edge of the diagram there is also the **peritectic reaction** at about $1495\,^\circ\mathrm{C}$: $\delta + \mathrm{L} \to \gamma$. A solid phase and the melt together give a new solid phase. During slow cooling the reaction has a problem: the new austenite surrounds the $\delta$ crystals and separates the melt from them, so the transformation is completed only by diffusion through this layer.

The equilibrium diagram assumes that diffusion has enough time. During rapid solidification the composition of the crystals does not even out: the core of a crystal has a different composition from its edge (**coring**, a form of microsegregation). During rapid cooling of steel, structures form that are not in the equilibrium diagram. This is the content of the next lesson on heat treatment.

## Drugače: Uporaba v stroki

- *Surgical tools.* Martensitic stainless steels (about $13\,\%$ Cr and $0.2$ to $0.4\,\%$ C) for scalpels and forceps are chosen so that they are in the austenite region at the hardening temperature. Without the phase diagram we would not know how far to heat them.
- *Implants.* The titanium alloy Ti-6Al-4V for hip prostheses has two phases ($\alpha + \beta$). The ratio of the phases, which is determined by the treatment temperature, sets the strength and the fatigue resistance.
- *Dental technology and solders.* Solders are chosen close to the eutectic composition, because they solidify at a single, low temperature and flow well into the gap.
- *Laboratory.* The liquidus and solidus are measured by differential scanning calorimetry; metallographers use image analysis on polished sections to measure the fraction of pearlite or cementite, and from it they check the carbon content with the lever rule, as in Task 3. Image analysis gives the area (volume) fraction; because ferrite and cementite have almost the same density, it is close to the mass fraction.

## Preveri se

? Which cooling curve corresponds to an Ag-Cu alloy with the eutectic composition of $71.9\,\%$ Ag?
- A curve with a kink at the liquidus and then a steady fall without a plateau.
~ This is how an alloy in an isomorphous system cools, where solidification takes place over a range.
+ A curve with a single horizontal plateau at $779\,^\circ\mathrm{C}$.
- A curve with a kink and later a plateau at $779\,^\circ\mathrm{C}$.
~ This is a hypoeutectic or hypereutectic alloy: primary crystals form first, then the eutectic.
> At the eutectic composition L, $\alpha$ and $\beta$ are present at the same time, so $F = 0$ and the temperature stays at $779\,^\circ\mathrm{C}$.

? Estimate without a calculator: how much pearlite does a slowly cooled steel with $0.4\,\%$ C have?
- About $6\,\%$.
~ This is the fraction of cementite as a phase; for pearlite the tie line extends only to $0.77\,\%$.
+ About $50\,\%$.
- About $90\,\%$.
~ Only a steel close to $0.7\,\%$ C has that much pearlite.
> $W_\mathrm{per} = \frac{0.4 - 0.022}{0.748} \approx 0.51$; the quick estimate is $0.4 / 0.77 \approx 0.5$.

? Why does a Cu alloy with $35\,\%$ Ni solidify over a temperature range, while pure copper solidifies at a single temperature?
- Because nickel has a higher melting point than copper.
~ The higher melting point shifts the lens upwards, but it does not explain why the alloy has no plateau.
- Because less heat is released in the alloy during solidification.
~ Latent heat of fusion is released in the alloy too; the plateau is determined by the number of degrees of freedom.
+ Because the alloy has two phases and two components during solidification, so $F = 1$ and the temperature can change.
> For a pure metal $F = 1 - 2 + 1 = 0$, for the alloy $F = 2 - 2 + 1 = 1$: the compositions of the phases follow the temperature.

? A polished section of a slowly cooled steel shows $30\,\%$ proeutectoid ferrite, and the rest is pearlite. How much carbon does the steel have?
- About $0.23\,\%$ C.
~ This is $0.3 \cdot 0.77$: the lever is the wrong way round. More ferrite means less carbon, but the fraction of ferrite corresponds to the arm from $c_0$ to $0.77$.
+ About $0.55\,\%$ C.
- About $0.97\,\%$ C.
~ A steel with more than $0.77\,\%$ C has no proeutectoid ferrite at all, but secondary cementite.
> $0.30 = \frac{0.77 - c_0}{0.748}$, so $c_0 = 0.77 - 0.224 \approx 0.55\,\%$ C.

? An Al-Si alloy for the housings of medical devices has $7\,\%$ Si; the eutectic of the system is at $12.6\,\%$ Si and $577\,^\circ\mathrm{C}$. What forms first when the melt cools?
- The eutectic at $577\,^\circ\mathrm{C}$, because every alloy solidifies as a eutectic.
~ Only an alloy with the eutectic composition solidifies as a eutectic; others first have primary crystals.
- Primary crystals of silicon.
~ Primary silicon is found in a hypereutectic alloy with more than $12.6\,\%$ Si.
+ Primary crystals of the aluminium-based solid solution, then the eutectic at $577\,^\circ\mathrm{C}$.
> The alloy is hypoeutectic and above the maximum solubility of silicon in aluminium ($1.65 < 7 < 12.6$), so, as in the Ag-Cu solder, the phase from the left side of the diagram forms first.

:::simboli
F | number of degrees of freedom | F = K - P + 1 | – | at constant pressure
K | number of components | | –
P | number of phases in equilibrium | | –
\alpha | solid solution $\alpha$ (phase) | | | ferrite in Fe-C
\beta | solid solution $\beta$ (phase) | | |
W_\mathrm{L} | mass fraction of the melt | W_\mathrm{L} = \frac{c_\alpha - c_0}{c_\alpha - c_\mathrm{L}} | –
W_\alpha | mass fraction of the $\alpha$ phase (ferrite) | | –
W_\beta | mass fraction of the $\beta$ phase | W_\beta = \frac{c_0 - c_\alpha}{c_\beta - c_\alpha} | –
W_\gamma | mass fraction of austenite | | –
c_0 | composition of the alloy | | \% | mass per cent
c_\mathrm{L} | composition of the melt | | \% | end of the tie line on the liquidus
c_\alpha | composition of the $\alpha$ phase | | \%
c_\beta | composition of the $\beta$ phase | | \%
c_\gamma | composition of austenite | | \%
c_\mathrm{E} | eutectic composition | | \%
c_\mathrm{S} | eutectoid composition | | \% | $0.77\,\%$ C
c_\mathrm{cem} | composition of cementite | | \% | $6.67\,\%$ C
W_\mathrm{e} | mass fraction of the eutectic | W_\mathrm{e} = \frac{c_0 - c_\alpha}{c_\mathrm{E} - c_\alpha} | –
W_\mathrm{p} | mass fraction of the primary crystals | | –
W_\mathrm{per} | mass fraction of pearlite | W_\mathrm{per} = \frac{c_0 - c_\alpha}{c_\mathrm{S} - c_\alpha} | –
W_\mathrm{pf} | mass fraction of proeutectoid ferrite | | –
W_\mathrm{cem} | mass fraction of cementite | W_\mathrm{cem} = \frac{c_0 - c_\alpha}{c_\mathrm{cem} - c_\alpha} | –
W_\mathrm{sc} | mass fraction of secondary cementite | W_\mathrm{sc} = \frac{c_0 - c_\mathrm{S}}{c_\mathrm{cem} - c_\mathrm{S}} | –
A_3 | temperature at which ferrite starts to form | | ^\circ C
A_1 | eutectoid temperature | | ^\circ C | $727\,^\circ\mathrm{C}$
T_\mathrm{E} | eutectic temperature | | ^\circ C
T | temperature | | ^\circ C
m | mass of the alloy | | kg
:::
