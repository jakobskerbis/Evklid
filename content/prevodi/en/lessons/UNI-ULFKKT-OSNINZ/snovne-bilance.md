---
izvirnik: 910a5baff46d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a lab class, a student purifies potassium nitrate by recrystallisation. The hot solution, with a mass of $500\,\mathrm{g}$, contained $45\,\%$ $\mathrm{KNO_3}$, that is, $225\,\mathrm{g}$. She cools the solution to $20\,^\circ\mathrm{C}$, filters off the crystals, dries them and weighs them: $121\,\mathrm{g}$. Where did $104\,\mathrm{g}$ of the salt go? Did she spill some solution, did she leave crystals in the beaker, or is such a result to be expected?

The answer comes from bookkeeping for matter. Whatever entered the process either left it or stayed in it, unless a reaction turned it into another substance. With the same calculation, a process engineer in a juice factory works out how much water has to be evaporated, a safety engineer estimates the vapour concentration in a workshop, and a boiler-house engineer calculates the excess air from the composition of the flue gas.

## Razlaga

### First a picture, then a balance

We draw the recrystallisation as a box. Exactly what happens inside does not matter for now; we are interested in what crosses its edge.

:::risba skica
opis: Balance diagram of the recrystallisation. 500 g of solution with 45% KNO₃ enters the box “cooling and filtration” from the left. Crystals of mass K leave at the top right, mother liquor of mass L at the bottom right. The dashed line around the box is the system boundary.
območje: 0; 0 .. 330; 170
pravokotnik: 125; 50 .. 205; 110 | modra
napis: 165; 88 | cooling and
napis: 165; 70 | filtration
puščica: 5; 80 -> 125; 80
napis: 50; 94 | 500 g
napis: 50; 64 | 45% KNO₃
puščica: 205; 100 -> 325; 100
napis: 275; 114 | crystals K
puščica: 205; 60 -> 325; 60
napis: 275; 74 | liquor L
črta: 105; 30 -> 225; 30 -> 225; 135 -> 105; 135 -> 105; 30 | siva črtkano
napis: 165; 150 | system boundary
:::

At $20\,^\circ\mathrm{C}$, about $31.6\,\mathrm{g}$ of $\mathrm{KNO_3}$ dissolves in $100\,\mathrm{g}$ of water. If equilibrium is reached, no water evaporates and the crystals are dry, we can fill in the table row by row (masses in grams):

| Stream | water | $\mathrm{KNO_3}$ |
|---|---|---|
| hot solution | $275$ | $225$ |
| mother liquor | $275$ | $86.9$ |
| crystals | $0$ | $138.1$ |

All the water ends up in the liquor and holds back $275 \cdot 0.316 \approx 86.9\,\mathrm{g}$ of the salt. So there can be at most $225 - 86.9 = 138.1\,\mathrm{g}$ of crystals. Of the “lost” $104\,\mathrm{g}$, $86.9$ is in the liquor, as expected, and only the difference of $17.1\,\mathrm{g}$ still has to be explained: washing of the crystals, residue on the walls of the beaker, too short a cooling time. A balance is therefore not just a calculation, it is also a tool for finding losses.

### The system and the general balance

**Definition.** A **system** is a part of space that we enclose with a chosen **boundary**. A **stream** is matter that crosses the boundary; we describe it by its mass flow rate $\dot m$ (kg/s) or its molar flow rate $\dot n$ (mol/s) and by its composition. The **mass fraction** of component $i$ in the stream is $w_i = \dot m_i/\dot m$, and its **mole fraction** is $y_i = \dot n_i/\dot n$. In every stream the sum of all the fractions equals $1$.

**General component balance.** The mass of component $i$ in the system changes because of inflow, outflow and reaction:

$$\frac{\mathrm{d}m_i}{\mathrm{d}t} = \sum_\mathrm{in}\dot m_i - \sum_\mathrm{out}\dot m_i + r_i.$$

The term on the left is the **accumulation**. The term $r_i$ is the mass of the component formed by reactions per unit time, minus the mass consumed; it is negative for a reactant, positive for a product, and zero for a substance that does not react.

**Definition.** A **steady state** is a state in which the quantities in the system do not change with time; the accumulation is $0$. A process is **continuous** if matter flows in and out all the time, and **batch** if no matter crosses the boundary while it is running. For a batch process we write the same balance for the whole time interval: final = initial + formed − consumed. A continuous process is not necessarily at steady state: during start-up the quantities in the plant are still changing.

Which term drops out depends on what we are counting:

| What we count | Reaction term |
|---|---|
| total mass | zero |
| atoms of an element | zero |
| an individual substance | from the stoichiometry |

The first two rows hold if there are no nuclear reactions.

The total number of moles is missing from the table on purpose. In $\mathrm{N_2} + 3\,\mathrm{H_2} \to 2\,\mathrm{NH_3}$, four moles turn into two, while the mass stays the same.

### How many equations do we really have

**Theorem.** In a system with $N$ components, the total mass balance is the sum of the $N$ component balances. Therefore at most $N$ of these $N + 1$ equations are independent.

**Proof.** We add up the balances of all the components. In every stream $\sum_i \dot m_i = \dot m\sum_i w_i = \dot m$. Reactions only redistribute mass among the substances, so $\sum_i r_i = 0$. What remains is

$$\frac{\mathrm{d}m}{\mathrm{d}t} = \sum_\mathrm{in}\dot m - \sum_\mathrm{out}\dot m,$$

which is the total mass balance. So this equation brings no new information; we can use it to replace one of the component balances or to check the result. ∎

**Degrees of freedom.** Before calculating, we count: the number of unknowns minus the number of independent equations (balances, sums of fractions and additional data, such as a solubility or a ratio of streams). If the difference is $0$ and the equations do not contradict each other, the linear system of balances has exactly one solution. If it is positive, a piece of data is missing; if it is negative, there are too many, and they may even be inconsistent.

**Basis of calculation.** In linear balances all the streams scale proportionally while the compositions stay the same. So when no stream is specified, we choose a convenient basis, for example $100\,\mathrm{mol}$ or $1000\,\mathrm{kg/h}$, and rescale the result at the end.

### Mixing and the lever rule

Streams $\dot m_1$ and $\dot m_2$ with mass fractions $w_1 < w_2$ of the same component flow into a mixer, and a mixture with fraction $w$ flows out. Let the state be steady and let the component not react.

**Derivation.** The total balance is $\dot m = \dot m_1 + \dot m_2$, and the component balance is $\dot m_1w_1 + \dot m_2w_2 = \dot mw$. We substitute the first into the second and rearrange:

$$\dot m_1\,(w - w_1) = \dot m_2\,(w_2 - w).$$

This is the **lever rule**: the streams are in the inverse ratio of the distances of their fractions from the fraction of the mixture. Since both streams are positive, $w_1 < w < w_2$; by mixing two solutions you cannot get one that is more concentrated than the stronger of the two. On the number line for diluting $93.8$ per cent ethanol with water to $62.4\,\%$:

:::risba premica
opis: Number line of the mass fraction of ethanol in per cent, from 0 to 100. Water is at 0, the mixture at 62.4 and the concentrated ethanol at 93.8. The distance from water to the mixture is 62.4, from the mixture to the ethanol 31.4.
od: 0
do: 100
korak: 20
točka: 0 | water
točka: 62,4 | mixture
točka: 93,8 | ethanol
interval: 0 .. 62,4 | 62,4
interval: 62,4 .. 93,8 | 31,4
:::

The distance to water is about twice as long, so we need about twice as much ethanol as water. The longer arm belongs to the *opposite* stream.

The same rule holds when a stream with fraction $w$ is *split* into streams with fractions $w_1$ and $w_2$: the balances are the same, only the arrows are reversed.

We add masses, not volumes. Ethanol and water contract when mixed, so the volume of the mixture is smaller than the sum. Volumes add up for ideal mixtures, for example for ideal gases at the same pressure and temperature.

### Reaction: extent and conversion

For a reaction with stoichiometric coefficients $\nu_i$ (reactants negative, products positive), all the amounts are described by a single unknown, the **extent of reaction** $\dot\xi$ (mol/s):

$$\dot n_{i,\mathrm{izst}} = \dot n_{i,\mathrm{vst}} + \nu_i\,\dot\xi.$$

**Definition.** The **conversion** of reactant A is the fraction of the entering reactant that has reacted:

$$X = \frac{\dot n_{A,\mathrm{vst}} - \dot n_{A,\mathrm{izst}}}{\dot n_{A,\mathrm{vst}}}.$$

It is usually given for the **limiting reactant**, that is, the one that would run out first if the reaction went to completion. The conversion does not tell us what A has turned into. If side reactions take place, we also need the **yield**: the amount of the desired product divided by the amount that would form if all the limiting reactant supplied reacted by the desired reaction.

### Recycle and purge

In many reactors only part of the feed reacts in a single pass. The unreacted material is separated from the product and returned to the start; this return stream is the **recycle**.

:::risba skica
opis: A process with recycle. The fresh feed enters from the left at the mixing point, from there it goes to the reactor and then to the separation unit. The product leaves the separation unit on the right, while the unreacted material returns at the bottom to the mixing point as recycle. A small stream, the purge, branches off the recycle downwards. The dashed boundary of the whole process cuts only the fresh feed, the product and the purge, not the recycle.
območje: 0; 0 .. 345; 190
puščica: 3; 120 -> 52; 120
napis: 16; 134 | fresh
krog: 60; 120 | 8
puščica: 68; 120 -> 108; 120
pravokotnik: 108; 98 .. 172; 142 | modra
napis: 140; 120 | reactor
puščica: 172; 120 -> 205; 120
pravokotnik: 205; 98 .. 283; 142 | zelena
napis: 244; 120 | separation
puščica: 283; 120 -> 342; 120
napis: 321; 134 | product
črta: 244; 98 -> 244; 55 -> 60; 55
puščica: 60; 55 -> 60; 112
napis: 105; 68 | recycle
puščica: 185; 55 -> 185; 6
napis: 193; 16 | purge | desno
črta: 34; 32 -> 291; 32 -> 291; 160 -> 34; 160 -> 34; 32 | siva črtkano
napis: 164; 174 | boundary of the whole process
:::

We can draw the boundary of the same process in several ways. A boundary around the whole does not cut the recycle, so the recycle does not appear in the overall balance. A boundary around the reactor, the separation unit or the mixing point reveals it. This gives two different conversions: the **single-pass conversion** $X$ (relative to what enters the *reactor*) and the **overall conversion** $X_\mathrm{tot}$ (relative to the *fresh feed*).

**Theorem.** The fresh feed $\dot n_0$ contains reactant A, the recycle returns a fraction $\varphi$ of the unreacted A, and the single-pass conversion is $X > 0$. At steady state

$$X_\mathrm{tot} = \frac{X}{1 - \varphi\,(1 - X)}.$$

**Proof.** Let $\dot n_1$ of reactant A enter the reactor. Of this, $(1 - X)\dot n_1$ leaves it and $\varphi(1 - X)\dot n_1$ is returned. The balance of A at the mixing point is $\dot n_1 = \dot n_0 + \varphi(1 - X)\dot n_1$, so $\dot n_1 = \dot n_0/[1 - \varphi(1 - X)]$. In the reactor, $X\dot n_1$ reacts per unit time. Dividing this by $\dot n_0$ gives the claim. ∎

:::risba graf
opis: Overall conversion as a function of the fraction φ of unreacted material that is returned to the reactor. The curve starts at the single-pass conversion X = {p} and reaches 1 for complete recycle, φ = 1. For small X it stays flat for a long way and rises steeply only near φ = 1. In the app, X is changed with a slider.
x: 0 .. 1 | 0,2 | φ
y: 0 .. 1,1 | 0,2 | overall conversion
drsnik: p | 0,05 .. 0,95 | 0,05 | 0,25 | single-pass conversion X
f: p/(1-x*(1-p)) | modra debelo
točka: 0; p | no recycle | desno pod
točka: 1; 1 | complete recycle | levo nad
podnapis: Overall conversion at X = {p}
:::

In the app, move $X$ to $0.05$: a large part of the benefit of the recycle appears only when almost all the unreacted material is returned.

:::premisli
The recycle does not appear in the overall balance. So does it not matter whether it is large or small?
---
It does matter. The overall balance tells us how much feed we use and how much product we get, but not how large the streams inside are. These determine the size of the reactor, pipes and pumps, and the energy used for separation. With $X = 0.05$ and complete recycle ($\varphi = 1$, so $\dot n_1 = \dot n_0/X$), twenty times as much reactant A flows through the reactor as there is in the fresh feed.
:::

But what if the feed contains some **inert**, a substance that does not react? If the inert does not leave with the product or anywhere else, it accumulates in the loop and no steady state exists. That is why part of the recycle is drawn off; this stream is the **purge**. When the purge is the inert's only way out of the process, at steady state

$$\dot n_0\,y_0 = \dot n_{\mathrm{purge}}\,y_\mathrm{purge},$$

where $y_0$ and $y_\mathrm{purge}$ are the mole fractions of the inert in the fresh feed and in the purge.

The diagram shows an ammonia synthesis loop into which $1\,\mathrm{kmol/h}$ of argon flows with $100\,\mathrm{kmol/h}$ of fresh gas (Example 3 treats it by calculation). First close the purge and watch the argon, the recycle and the overall conversion. Then set the purge to $4\,\mathrm{kmol/h}$ and keep pressing “100 more passes” until the diagram reports that the loop has settled. How much argon is then leaving with the purge?

:::skica zanka-z-izpustom/amonijak
opis: Interactive diagram of an ammonia synthesis loop. At the start the purge is 8 kmol/h, the recycle contains 12.5% argon, the recycle is 307 kmol/h and the overall conversion of nitrogen is 92.9%. The student uses a valve to change the purge from 0 to 20 kmol/h and watches how the argon fraction changes from pass to pass. With the purge closed, the fraction grows and does not settle.
:::

With the purge closed, the overall conversion approaches $100\,\%$, but after $100$ passes argon already makes up almost a third of the recycle and is still increasing. With a purge of $4\,\mathrm{kmol/h}$ the fraction settles at $1/4 = 25\,\%$: only then does as much argon leave with the purge as flows in.

### Procedure

(1) Draw a flow diagram and label every stream with its quantity and composition; label the unknown ones with letters. (2) Choose a basis. (3) Write down the reactions and the additional data. (4) Count the unknowns and the independent equations. (5) Start with the boundary that has the fewest unknowns; with recycle this is often the whole process. (6) Check with an equation you have not used yet.

## Rešeni primeri

### Example 1 (easier)

A laboratory needs $2.00\,\mathrm{kg}$ of disinfectant with an ethanol mass fraction of $62.4\,\%$ (this is about $70$ per cent by volume). Ethanol with a mass fraction of $93.8\,\%$ and pure water are available. How much of each should be weighed out?

**Podatki:** $m = 2.00\,\mathrm{kg}$, $w = 0.624$, $w_2 = 0.938$ (ethanol), $w_1 = 0$ (water)
**Iščemo:** the mass of ethanol $m_2$ and the mass of water $m_1$

:::formula
$m_1w_1 + m_2w_2 = mw$, $m_1 + m_2 = m$
:::

**Rešitev:**

1. There are two unknowns and also two independent balances (ethanol and total mass), so the problem is fully determined.
2. Water contains no ethanol, so the ethanol balance contains only one unknown:
   $$m_2 = \frac{2.00 \cdot 0.624}{0.938}\,\mathrm{kg} \approx 1.33\,\mathrm{kg}$$
3. Total balance: $m_1 = 2.00\,\mathrm{kg} - 1.33\,\mathrm{kg} = 0.67\,\mathrm{kg}$.
4. Check with the lever rule: $62.4/31.4 \approx 1.99$, which agrees with $1.33/0.67 \approx 1.99$.
5. Answer: about $1.33\,\mathrm{kg}$ of ethanol and $0.67\,\mathrm{kg}$ of water should be weighed out. Because of contraction, the volume of the mixture will be about $60\,\mathrm{mL}$ smaller than the sum of the volumes, but the mass will be exactly $2.00\,\mathrm{kg}$.

### Example 2

Apple juice with $12\,\%$ soluble solids is concentrated at a rate of $1000\,\mathrm{kg/h}$ to $42\,\%$. To keep some of the aroma, part of the juice is led past the evaporator (the **bypass**). The evaporator concentrates the rest to $58\,\%$, and then the two streams are mixed. How much water is evaporated and how large is the bypass? The aroma that evaporates is negligible by mass.

**Podatki:** $\dot m_F = 1000\,\mathrm{kg/h}$, $w_F = 0.12$, $w_P = 0.42$, $w_K = 0.58$ (after the evaporator)
**Iščemo:** the water vapour stream $\dot m_V$, the bypass $\dot m_O$

:::formula
$\dot m_Fw_F = \dot m_Pw_P$, $\dot m_F = \dot m_P + \dot m_V$, $\dot m_V = \dot m_E\left(1 - \dfrac{w_F}{w_K}\right)$
:::

**Rešitev:**

1. Boundary around the whole process: the solids leave only with the product, so
   $$\dot m_P = \frac{1000 \cdot 0.12}{0.42}\,\mathrm{kg/h} \approx 285.7\,\mathrm{kg/h}$$
2. Water evaporated: $\dot m_V = 1000 - 285.7 = 714.3\,\mathrm{kg/h}$.
3. Boundary around the evaporator: when $\dot m_E$ enters, $\dot m_Ew_F/w_K$ of concentrate flows out, and the difference is vapour. Hence
   $$\dot m_E = \frac{714.3}{1 - 0.12/0.58}\,\mathrm{kg/h} \approx 900.6\,\mathrm{kg/h}$$
4. Bypass: $\dot m_O = 1000 - 900.6 = 99.4\,\mathrm{kg/h}$.
5. Check at the mixing point: there is $900.6 \cdot 0.12/0.58 \approx 186.3\,\mathrm{kg/h}$ of concentrate, together with the bypass $186.3 + 99.4 = 285.7\,\mathrm{kg/h}$.
6. Answer: about $714\,\mathrm{kg/h}$ of water has to be evaporated, and about $99\,\mathrm{kg/h}$ of juice flows past the evaporator. For a given juice feed, the amount of water evaporated is determined by the initial and final solids fractions; the bypass has no effect on it.

### Example 3 (harder)

An ammonia synthesis loop, $\mathrm{N_2} + 3\,\mathrm{H_2} \to 2\,\mathrm{NH_3}$, is fed with $100\,\mathrm{kmol/h}$ of fresh gas containing $24.75\,\%$ $\mathrm{N_2}$, $74.25\,\%$ $\mathrm{H_2}$ and $1.00\,\%$ $\mathrm{Ar}$ (mole per cent). The single-pass conversion of nitrogen is $25\,\%$. After the reactor, all the ammonia is liquefied and drained off; we assume that the gases do not dissolve in it. The remaining gas is returned, and part of it leaves as purge. The recycle and the purge may contain $12.5\,\%$ argon. Calculate the purge, the ammonia production, the overall conversion of nitrogen and the recycle stream.

**Podatki:** $\dot n_0 = 100\,\mathrm{kmol/h}$, $y_0(\mathrm{Ar}) = 0.0100$, $y_\mathrm{purge}(\mathrm{Ar}) = 0.125$, $X = 0.25$, fresh $\mathrm{N_2}$ $24.75\,\mathrm{kmol/h}$, fresh $\mathrm{H_2}$ $74.25\,\mathrm{kmol/h}$
**Iščemo:** $\dot n_{\mathrm{purge}}$, $\dot n(\mathrm{NH_3})$, $X_\mathrm{tot}$, the recycle stream $\dot n_R$

:::formula
$\dot n_0y_0 = \dot n_{\mathrm{purge}}y_\mathrm{purge}$, $\dot n_{i,\mathrm{izst}} = \dot n_{i,\mathrm{vst}} + \nu_i\dot\xi$, $X = \dfrac{\dot\xi}{\dot n_1(\mathrm{N_2})}$
:::

**Rešitev:**

1. Whole process, argon: it leaves only with the purge.
   $$\dot n_{\mathrm{purge}} = \frac{100 \cdot 0.0100}{0.125}\,\mathrm{kmol/h} = 8.00\,\mathrm{kmol/h}$$
2. Fresh $\mathrm{N_2}$ and $\mathrm{H_2}$ are in the ratio $1 : 3$ and they react in the same ratio, so the ratio is $1 : 3$ everywhere in the loop as well. The purge contains $8.00 - 1.00 = 7.00\,\mathrm{kmol/h}$ of reactants, a quarter of which is nitrogen: $7.00/4 = 1.75\,\mathrm{kmol/h}$.
3. Nitrogen that reacts in the whole process: $\dot\xi = 24.75 - 1.75 = 23.00\,\mathrm{kmol/h}$. The ammonia formed is $2 \cdot 23.00 = 46.0\,\mathrm{kmol/h}$.
4. Overall conversion: $X_\mathrm{tot} = 23.00/24.75 \approx 0.929$.
5. Enough nitrogen must enter the reactor for a quarter of it to be $23.00\,\mathrm{kmol/h}$: $\dot n_1(\mathrm{N_2}) = 23.00/0.25 = 92.0\,\mathrm{kmol/h}$.
6. The reactor outlet contains $92.0 - 23.0 = 69.0\,\mathrm{kmol/h}$ of nitrogen. After the purge branches off, $69.0 - 1.75 = 67.25\,\mathrm{kmol/h}$ of it is returned.
7. The nitrogen fraction in the recycle is the same as in the purge, $0.875/4 = 0.21875$, so
   $$\dot n_R = \frac{67.25}{0.21875}\,\mathrm{kmol/h} \approx 307\,\mathrm{kmol/h}$$
8. Check: the returned fraction of unreacted nitrogen is $\varphi = 67.25/69.0 \approx 0.9746$. The recycle theorem gives
   $$X_\mathrm{tot} = \frac{0.25}{1 - 0.9746 \cdot 0.75} \approx 0.929$$
9. Answer: the purge is $8.00\,\mathrm{kmol/h}$, $46.0\,\mathrm{kmol/h}$ of ammonia is formed (about $783\,\mathrm{kg/h}$), and the overall conversion of nitrogen is $92.9\,\%$ with only $25\,\%$ in a single pass, while the recycle is about three times as large as the fresh feed.

:::premisli
If we allowed $25\,\%$ argon in the loop, the purge would be half as large and the overall conversion about $97\,\%$. Why does a plant not simply do this without a second thought?
---
Argon dilutes the reactants. At the same total pressure the partial pressures of nitrogen and hydrogen are lower, so both the rate of synthesis and the equilibrium conversion are lower. The compressor also has to push more gas that does not react around the loop. A suitable purge is a compromise between the loss of feed and the cost of the loop.
:::

### Example 4: your turn

$1000\,\mathrm{kg/h}$ of a solution with $15.0\,\%$ glucose flows into a continuous fermenter. Yeast converts $90\,\%$ of it into ethanol: $\mathrm{C_6H_{12}O_6} \to 2\,\mathrm{C_2H_5OH} + 2\,\mathrm{CO_2}$. Neglect biomass growth and by-products; all the $\mathrm{CO_2}$ leaves as a dry gas. What is the mass fraction of ethanol in the liquid outflow?

**Podatki:** $\dot m_F = 1000\,\mathrm{kg/h}$, $w_F = 0.150$, $X = 0.90$, $M(\text{glucose}) = 180.16\,\mathrm{g/mol}$, $M(\text{ethanol}) = 46.07\,\mathrm{g/mol}$, $M(\mathrm{CO_2}) = 44.01\,\mathrm{g/mol}$
**Iščemo:** the mass fraction of ethanol $w_e$

:::formula
$\dot\xi = \dfrac{X\,\dot m_Fw_F}{M(\text{glucose})}$, $w_e = \dfrac{\dot m_e}{\dot m_F - \dot m(\mathrm{CO_2})}$
:::

**Rešitev:**

1. $0.90 \cdot 150 = 135\,\mathrm{kg/h}$ of glucose reacts.
2. Extent of reaction: $\dot\xi = 135/180.16\,\mathrm{kmol/h} \approx 0.7493\,\mathrm{kmol/h}$.
3. $2 \cdot 0.7493 \cdot 46.07 \approx 69.0\,\mathrm{kg/h}$ of ethanol is formed.
4. Now you: calculate the $\mathrm{CO_2}$ stream, the liquid stream and the ethanol fraction.

:::premisli
What is $w_e$? Why must you not divide by $1000\,\mathrm{kg/h}$?
---
$\mathrm{CO_2}$: $2 \cdot 0.7493 \cdot 44.01 \approx 66.0\,\mathrm{kg/h}$. The liquid outflow is $1000 - 66.0 = 934.0\,\mathrm{kg/h}$, so $w_e = 69.0/934.0 \approx 0.0739 = 7.4\,\%$. The total mass is conserved, but part of it leaves as gas; less liquid flows out than flows in.
:::

## Pogoste napake

- **Conservation of moles.** The conclusion “at steady state there are as many moles at the outlet as at the inlet” holds only if the reaction does not change the total number of moles or if there is no reaction. What is conserved is mass and the atoms of the elements. For an individual substance, add the term $\nu_i\dot\xi$.
- **Adding or averaging fractions.** A mixture of $1\,\mathrm{kg}$ with a fraction of $10\,\%$ and $3\,\mathrm{kg}$ with a fraction of $50\,\%$ does not have a fraction of $30\,\%$ but $(0.1 + 1.5)/4 = 40\,\%$. The ordinary average holds only for equal masses; you add the masses of the component, not the fractions.
- **One equation too many.** Anyone who writes three balances for two components and works with three unknowns gets $0 = 0$. The third is the sum of the first two; only an additional piece of data determines the third unknown.
- **Mixing up the conversions.** The single-pass conversion refers to what enters the reactor, the overall conversion to the fresh feed. In Example 3 they are $25\,\%$ and $92.9\,\%$; both are correct, but they answer different questions.
- **Purge without reactants.** The purge has the same composition as the recycle from which it branches off. So along with the inert we also lose some of the feed.

## Povzetek

- **General balance:** accumulation = inflow − outflow + formation − consumption.

$$\frac{\mathrm{d}m_i}{\mathrm{d}t} = \sum_\mathrm{in}\dot m_i - \sum_\mathrm{out}\dot m_i + r_i$$

- **Steady state** means that the accumulation is zero.
- Without nuclear reactions, mass and atoms are **conserved**, but the number of moles not necessarily.
- For $N$ components, at most $N$ balances are **independent**.
- **Mixing** follows the lever rule:

$$\dot m_1(w - w_1) = \dot m_2(w_2 - w)$$

- **Conversion** is the fraction of the entering reactant that has reacted.
- **Recycle** increases the overall conversion; $\varphi$ is the returned fraction of the unreacted material:

$$X_\mathrm{tot} = \frac{X}{1 - \varphi(1 - X)}$$

- **Purge** removes the inert that would otherwise accumulate in the loop.

## Za izpit

You must be able to state:

- the definitions of a system, steady state, mass fraction and mole fraction;
- the general component balance with the meaning of each term, and the quantities for which the reaction term drops out;
- the theorem on the number of independent balances, with its proof;
- the derivation of the lever rule and the condition $w_1 < w < w_2$;
- the definition of conversion and the difference between single-pass and overall conversion;
- the derivation of the overall conversion with recycle, and why a purge is needed when an inert is present.

### Exercise 1

Potassium nitrate is produced from $6000\,\mathrm{kg/h}$ of a solution with $18.0\,\%$ $\mathrm{KNO_3}$. The recycle is added to it and the mixture is concentrated to $55.0\,\%$ in an evaporator. The hot solution flows into a crystalliser, which is cooled to $20\,^\circ\mathrm{C}$. Leaving it are wet crystals with a total of $4.0\,\%$ water, and mother liquor with $24.0\,\%$ $\mathrm{KNO_3}$, all of which is returned. Calculate the stream of wet crystals, the water evaporated, the recycle and the $\mathrm{KNO_3}$ fraction at the evaporator inlet. By what percentage is the production larger than without recycle, if the mother liquor is discarded?

**Rešitev:**

1. Whole process, $\mathrm{KNO_3}$: $6000 \cdot 0.180 = 1080\,\mathrm{kg/h}$ enters and leaves only with the crystals, which contain $96.0\,\%$ of it. Hence $\dot m_K = 1080/0.960 = 1125\,\mathrm{kg/h}$.
2. Whole process, total mass: $\dot m_V = 6000 - 1125 = 4875\,\mathrm{kg/h}$ of water evaporated.
3. Crystalliser: $\dot m_K + \dot m_R$ enters, and the $\mathrm{KNO_3}$ balance is $0.550(\dot m_K + \dot m_R) = 0.960\,\dot m_K + 0.240\,\dot m_R$. Hence
   $$\dot m_R = \frac{0.960 - 0.550}{0.550 - 0.240} \cdot 1125\,\mathrm{kg/h} \approx 1488\,\mathrm{kg/h}$$
4. $6000 + 1488 = 7488\,\mathrm{kg/h}$ enters the evaporator, with a fraction of
   $$w = \frac{1080 + 0.240 \cdot 1488}{7488} \approx 0.192$$
5. Check: $7488 - 4875 = 2613\,\mathrm{kg/h}$ flows out of the evaporator, $1125 + 1488 = 2613\,\mathrm{kg/h}$ enters the crystalliser.
6. Without recycle, $1080/0.550 \approx 1963.6\,\mathrm{kg/h}$ flows into the crystalliser. By the lever rule, the crystals amount to
   $$\dot m_{K,0} = 1963.6 \cdot \frac{0.550 - 0.240}{0.960 - 0.240}\,\mathrm{kg/h} \approx 845.5\,\mathrm{kg/h}$$
7. Ratio: $1125/845.5 \approx 1.33$.
8. Answer: there is $1125\,\mathrm{kg/h}$ of crystals, $4875\,\mathrm{kg/h}$ of water is evaporated, the recycle is about $1490\,\mathrm{kg/h}$, and a $19.2$ per cent solution enters the evaporator. The recycle increases production by about $33\,\%$. If the feed contained soluble impurities, the loop would also need a purge.

### Exercise 2

a) Prove that the total mass balance brings no new information if the balances of all the components have been written. b) Decide, with reasons, whether this is true: “In a steady-state reactor, the total molar flow rate at the outlet is the same as at the inlet.” c) Derive the overall conversion with recycle and explain what happens in the loop if the recycle is complete and the fresh feed contains an inert.

**Rešitev:**

1. a) We add up $\mathrm{d}m_i/\mathrm{d}t = \sum_\mathrm{in}\dot m_i - \sum_\mathrm{out}\dot m_i + r_i$ over all $i$. The sum of the component masses is the total mass, in every stream and in the system. Since reactions conserve mass, $\sum_i r_i = 0$. We obtain the total mass balance, which is therefore a linear combination of the others.
2. b) In general it is not true. Summing the relations $\dot n_{i,\mathrm{izst}} = \dot n_{i,\mathrm{vst}} + \nu_i\dot\xi$ gives
   $$\dot n_{\mathrm{out}} = \dot n_{\mathrm{in}} + \dot\xi\sum_i\nu_i.$$
   For a single reaction with $\dot\xi \neq 0$ the two flow rates are equal if and only if $\sum\nu_i = 0$, for example in $\mathrm{CO} + \mathrm{H_2O} \to \mathrm{CO_2} + \mathrm{H_2}$. In ammonia synthesis $\sum\nu_i = -2$, so the molar flow rate decreases. Steady state only means that the quantities in the reactor do not change with time.
3. c) Reactant balance at the mixing point: $\dot n_1 = \dot n_0 + \varphi(1 - X)\dot n_1$. Hence $\dot n_1 = \dot n_0/[1 - \varphi(1 - X)]$ and $X_\mathrm{tot} = X\dot n_1/\dot n_0 = X/[1 - \varphi(1 - X)]$. For $\varphi = 1$ and $X > 0$ we have $X_\mathrm{tot} = 1$.
4. For the inert, with complete recycle and no other outflow, what remains is $\mathrm{d}n_I/\mathrm{d}t = \dot n_0y_0 > 0$. The amount of inert in the loop increases steadily, so there is no steady state. A purge is needed, so $\varphi < 1$ and the overall conversion is less than $1$.

### Exercise 3

An industrial burner burns methane with air ($21\,\%$ $\mathrm{O_2}$, $79\,\%$ $\mathrm{N_2}$ by amount). Combustion is complete. An analyser measures $5.0\,\%$ $\mathrm{O_2}$ in the dry flue gas (without water vapour). Calculate the excess air and the mole fractions of $\mathrm{CO_2}$ and $\mathrm{N_2}$ in the dry gas. What is the fraction of water vapour in the wet gas if nothing condenses?

**Rešitev:**

1. Basis: $1\,\mathrm{mol}$ of $\mathrm{CH_4}$. Reaction $\mathrm{CH_4} + 2\,\mathrm{O_2} \to \mathrm{CO_2} + 2\,\mathrm{H_2O}$. The unknown is the amount of oxygen supplied, $a$ (in moles).
2. Dry gas: $1$ mol of $\mathrm{CO_2}$, $a - 2$ mol of $\mathrm{O_2}$ and $\frac{79}{21}a$ mol of $\mathrm{N_2}$. Total $\frac{100}{21}a - 1$ mol.
3. Analyser condition: the equation $a - 2 = 0.050\left(\frac{100}{21}a - 1\right)$ gives $a = 1.95/(1 - 5/21) \approx 2.559$.
4. Excess air: $(2.559 - 2)/2 \approx 0.28$.
5. There is $\frac{100}{21}a - 1 = 12.1875 - 1 = 11.1875\,\mathrm{mol}$ of dry gas, of which $\frac{79}{21}a \approx 9.628\,\mathrm{mol}$ is nitrogen. Fraction of $\mathrm{CO_2}$: $1/11.1875 \approx 0.0894$; fraction of $\mathrm{N_2}$: $9.628/11.1875 \approx 0.861$.
6. Check: $8.94\,\% + 5.00\,\% + 86.06\,\% = 100\,\%$.
7. There is $11.1875 + 2 = 13.1875\,\mathrm{mol}$ of wet gas, with a water vapour fraction of $2/13.1875 \approx 0.152$.
8. Answer: the excess air is about $28\,\%$; the dry gas contains $8.9\,\%$ $\mathrm{CO_2}$ and $86.1\,\%$ $\mathrm{N_2}$, the wet gas $15.2\,\%$ water vapour. Too much excess air means that we are also burning fuel to heat the surplus gas.

## Drugače: Z analogijo

**A bank account.** The change in the balance of an account equals the payments in minus the payments out. If you receive and spend the same amount every month, the balance is “steady”, although money is flowing all the time. The components are different currencies. The reaction is a currency exchange: there are fewer euros and more dollars; the number of banknotes may change, but in an exchange without commission the value (the mass) stays the same.

**Bike hire.** Every day a city buys $5$ new bicycles, and every day the same number break down for good. Yet $200$ circulate through the streets each day, because they return to the stations in the evening. Purchases and write-offs are the fresh feed and the consumption, the returns are the recycle. Anyone who looks only at the city budget sees five bicycles; anyone planning the stations needs room for two hundred.

Where the analogy fails: money can be printed, but mass cannot be created without nuclear reactions.

## Drugače: Uporaba v stroki

**Safety engineering.** In a workshop a solvent evaporates at a rate of $\dot m_g$, and ventilation supplies clean air at a volumetric flow rate of $\dot V$. If the air in the room is well mixed, the steady-state vapour concentration is $c = \dot m_g/\dot V$. The volume of the room does not enter into it; it affects only how quickly this state is reached. Near the source the concentration can be considerably higher than the average, so vapours are captured at the source wherever possible.

**Biotechnology.** In a chemostat with volume $V$ and flow rate $\dot V$, cells grow at a specific rate $\mu$. If the feed is sterile, the contents are well mixed and cell death is negligible, the steady-state balance of biomass with concentration $c_X$ is $0 = -\dot Vc_X + \mu c_XV$. Hence $\mu = \dot V/V$: we set the growth rate of the cells simply with a pump. If the ratio $\dot V/V$ exceeds the maximum specific growth rate, the cells are washed out.

**Materials engineering.** A foundry worker mixes scrap brass with pure copper to hit the specified zinc fraction. The alloy is a mixture of streams that follows the lever rule; a correction is still needed for the zinc that partly evaporates during melting. Impurities that are not removed during melting accumulate with repeated recycling, which is why primary metal is added to the scrap.

**Mechanical engineering and industrial management.** The intake air of a compressor, and the coolant and chips in turning, have their own balances. The difference between the mass of material purchased and the mass built in shows the scrap; when the balance over the workstations does not close, we know where to look.

## Drugače: Bolj natančno

**Unsteady-state balance.** A laboratory has a volume of $V = 75\,\mathrm{m^3}$, and $\dot m_g = 90\,\mathrm{g/h}$ of solvent evaporates in it. Ventilation supplies $\dot V = 300\,\mathrm{m^3/h}$ of clean air and removes the same amount. With perfect mixing

$$V\frac{\mathrm{d}c}{\mathrm{d}t} = \dot m_g - \dot Vc.$$

With the initial condition $c(0) = 0$ the solution is

$$c(t) = \frac{\dot m_g}{\dot V}\left(1 - \mathrm{e}^{-\dot Vt/V}\right).$$

The time constant is $V/\dot V = 75/300 = 0.25\,\mathrm{h}$, that is, $15$ minutes. After three time constants ($45$ minutes), about $95\,\%$ of the final concentration $0.30\,\mathrm{g/m^3}$ has been reached.

:::risba graf
opis: Vapour concentration in the laboratory as a function of time in minutes, with ventilation of {q} m³/h. The curve starts at 0, rises steeply at first and approaches the steady-state value {90000/q:.0} mg/m³, which is drawn dashed. In the app, the air flow rate is changed with a slider: a larger flow rate gives a lower final value that is reached sooner.
x: 0 .. 90 | 15 | time [min]
y: 0 .. 700 | 100 | c [mg/m³]
drsnik: q | 150 .. 600 | 50 | 300 | air flow rate in m³/h
f: 90000/q*(1-exp(-q*x/4500)) | modra debelo
f: 90000/q | siva črtkano
podnapis: Vapour concentration at an air flow rate of {q} m³/h
:::

**Atomic balances.** When there are several simultaneous reactions whose course we do not know (combustion with formation of $\mathrm{CO}$, biomass gasification), we write balances for the elements. The number of independent ones equals the rank of the matrix of the numbers of atoms of each element in each substance; this is at most the number of elements, but it can be smaller.

**Measurement errors.** Measured streams contain errors, so the balances of a real plant almost never agree to the last decimal place. If there are more measurements than we need, we use the method of least squares to adjust them so that they satisfy the balances (*data reconciliation*); a large correction for one instrument suggests that it is faulty or that there is a leak.

## Preveri se

? The reaction $2\,\mathrm{SO_2} + \mathrm{O_2} \to 2\,\mathrm{SO_3}$ takes place in a steady-state reactor. Which of the quantities listed is the odd one out, because at the outlet it is *not* the same as at the inlet?
- the total mass flow rate
~ Mass is conserved in a chemical reaction, and at steady state it does not accumulate in the reactor either. Inlet and outlet are equal.
- the molar flow rate of sulfur atoms
~ Sulfur atoms merely pass from $\mathrm{SO_2}$ to $\mathrm{SO_3}$; their number does not change.
+ the total molar flow rate of all molecules
- the molar flow rate of oxygen atoms
~ Oxygen is present in $\mathrm{O_2}$, $\mathrm{SO_2}$ and $\mathrm{SO_3}$. There are fewer $\mathrm{O_2}$ molecules, but the total number of oxygen atoms is the same.
> Three moles of gas turn into two, $\sum\nu_i = -1$, so the total molar flow rate decreases. Mass and the atoms of each element are conserved.

? The diagram shows the steady-state distillation of a mixture of ethanol and water; $w$ is the mass fraction of ethanol. What is the mass flow rate of the distillate?
:::risba skica
opis: Distillation column. 1000 kg/h of a mixture with an ethanol mass fraction of 0.40 enters from the left. The distillate, with a fraction of 0.90, leaves at the top right, and the residue, with a fraction of 0.10, at the bottom right.
območje: 0; 0 .. 330; 170
pravokotnik: 130; 15 .. 195; 155 | modra
napis: 162; 85 | column
puščica: 5; 85 -> 130; 85
napis: 62; 99 | 1000 kg/h
napis: 62; 69 | w = 0,40
puščica: 195; 130 -> 325; 130
napis: 260; 144 | distillate
napis: 260; 114 | w = 0,90
puščica: 195; 40 -> 325; 40
napis: 260; 54 | residue
napis: 260; 24 | w = 0,10
:::
= 375 kg/h | 1
~ 444 | You assumed that all the ethanol goes into the distillate ($400/0.90$). Some of it leaves with the residue, where $w = 0.10$.
~ 625 | This is the residue stream. In the lever rule, the distance from the feed to the residue belongs to the distillate: $0.40 - 0.10$.
~ 500 | The streams are not necessarily equal; the feed fraction $0.40$ is closer to the residue ($0.10$) than to the distillate ($0.90$), so there is more residue.
> Ethanol balance: $400 = 0.90\,\dot m_D + 0.10(1000 - \dot m_D)$, so $\dot m_D = 300/0.80 = 375\,\mathrm{kg/h}$.

? In a loop with complete separation of the product, the operator closes the purge completely, while fresh gas containing $1\,\%$ argon keeps flowing in. What happens first?
- Nothing special: the overall conversion increases and the loop stays at steady state.
~ It is true that reactant is no longer lost with the purge, but the argon no longer has a way out. So there is no steady state for argon.
+ Argon accumulates, its fraction in the loop increases and the reactants become more and more diluted.
- There is less argon in the recycle, because nothing branches off it any more.
~ The purge was removing argon from the process. When we close it, the argon stays in the loop and there is more and more of it.
- Argon starts to react because its concentration is too high.
~ Under these conditions argon is inert whatever its concentration; it is not consumed, so only an outflow can remove it.
> The argon balance without an outflow is $\mathrm{d}n/\mathrm{d}t = \dot n_0y_0 > 0$. The inert fraction grows, and the rate of synthesis falls because of the lower partial pressures.

? $100\,\mathrm{mol/s}$ of A and $20\,\mathrm{mol/s}$ of nitrogen as an inert flow into a reactor. The reaction is $\mathrm{A} \to 2\,\mathrm{B}$, and the conversion is $40\,\%$. A student writes four steps. Which one is wrong?
- Step 1: $40\,\mathrm{mol/s}$ of A reacts.
~ The conversion is a fraction of the entering A: $0.40 \cdot 100 = 40\,\mathrm{mol/s}$. The student was right not to include nitrogen in the basis.
- Step 2: $60\,\mathrm{mol/s}$ of A leaves.
~ This is true: $100 - 40 = 60\,\mathrm{mol/s}$ of A does not react.
- Step 3: $80\,\mathrm{mol/s}$ of B is formed.
~ Each mole of A gives two moles of B, so $2 \cdot 40 = 80\,\mathrm{mol/s}$ is correct.
+ Step 4: since the state is steady, the total outflow is $120\,\mathrm{mol/s}$.
> The outflow is $60 + 80 + 20 = 160\,\mathrm{mol/s}$. For this reaction $\sum\nu_i = +1$, so the molar flow rate increases by $\dot\xi = 40\,\mathrm{mol/s}$. Steady state does not mean conservation of moles.

? Put the steps for solving the material balance of a process with recycle into a sensible order, as recommended in the lesson.
1. Draw a flow diagram and label all the streams with quantities and compositions.
2. Choose a basis of calculation.
3. Count the unknowns and the independent equations.
4. Solve the balances for the boundary around the whole process.
5. Calculate the recycle from the balances of the reactor or the mixing point.
6. Check the result with a balance you have not used yet.
> Without a diagram you do not know which unknowns you have, and without counting you do not know whether the problem is determined. The overall boundary does not cut the recycle and therefore often has the fewest unknowns; only an internal boundary reveals the recycle.

<<RACUN
vrednost: 275*0.316 | 86.9
vrednost: 225-86.9 | 138.1
vrednost: 104-86.9 | 17.1
resi: 0.938*x=2*0.624 | x | 1.3305
vrednost: 2-1.3305 | 0.6695
vrednost: 1000*0.12/0.42 | 285.7
vrednost: 714.286/(1-0.12/0.58) | 900.6
vrednost: 1000-900.62 | 99.38
kemija: N2 + 3 H2 -> 2 NH3
vrednost: 100*0.01/0.125 | 8
vrednost: 23/24.75 | 0.929
vrednost: 67.25/0.21875 | 307.4
vrednost: 0.25/(1-67.25/69*0.75) | 0.9293
kemija: C6H12O6 -> 2 C2H5OH + 2 CO2
molska: C6H12O6 | 180.16
vrednost: 2*135/180.16*46.07 | 69.04
vrednost: 1000-2*135/180.16*44.01 | 934.04
vrednost: 69.04/934.04 | 0.0739
resi: 0.55*(1125+x)=0.96*1125+0.24*x | x | 1487.9
vrednost: 1080/0.55*(0.55-0.24)/(0.96-0.24) | 845.5
vrednost: 1125/845.45 | 1.331
kemija: CH4 + 2 O2 -> CO2 + 2 H2O
resi: a-2=0.05*(100*a/21-1) | a | 2.559375
vrednost: 1/11.1875 | 0.0894
vrednost: 2/13.1875 | 0.1517
resi: 400=0.9*d+0.1*(1000-d) | d | 375
vrednost: 60+80+20 | 160
vrednost: 1-exp(-3) | 0.950
>>

:::simboli
m | mass | | kg
m_i | mass of component $i$ in the system | | kg
t | time | | s
N | number of components | | –
\dot m | mass flow rate | | kg/s | also kg/h
\dot m_i | mass flow rate of component $i$ | \dot m_i = w_i\,\dot m | kg/s
\dot n | molar flow rate | | mol/s | also kmol/h
\dot n_i | molar flow rate of component $i$ | \dot n_i = y_i\,\dot n | mol/s
i | index of the component | | –
r_i | mass of component $i$ formed by reactions per unit time | | kg/s | negative if it is consumed
w, w_i | mass fraction | w_i = \frac{\dot m_i}{\dot m} | –
y_i | mole fraction | y_i = \frac{\dot n_i}{\dot n} | –
w_1, w_2 | mass fractions of the component in the inlet streams | | –
m_1, m_2 | masses of the mixed solutions | | kg
\dot m_1, \dot m_2 | mass flow rates into the mixer | | kg/s
\nu_i | stoichiometric coefficient | | – | reactants negative, products positive
\dot\xi | extent of reaction per unit time | \dot\xi = \frac{\dot n_{i,\mathrm{izst}} - \dot n_{i,\mathrm{vst}}}{\nu_i} | mol/s
\dot n_{i,\mathrm{vst}}, \dot n_{i,\mathrm{izst}} | molar flow rate of component $i$ at the inlet and outlet | | mol/s
\dot n_{A,\mathrm{vst}}, \dot n_{A,\mathrm{izst}} | molar flow rate of reactant A at the inlet and outlet | | mol/s
\dot n_{\mathrm{in}}, \dot n_{\mathrm{out}} | total molar flow rate at the inlet and outlet | | mol/s
X | conversion (single-pass) | X = \frac{\dot n_{A,\mathrm{vst}} - \dot n_{A,\mathrm{izst}}}{\dot n_{A,\mathrm{vst}}} | –
X_\mathrm{tot} | overall conversion relative to the fresh feed | X_\mathrm{tot} = \frac{X}{1 - \varphi(1 - X)} | –
\varphi | fraction of the unreacted reactant that is returned | | –
\dot n_0 | fresh feed | | mol/s
\dot n_1 | flow rate of reactant into the reactor | | mol/s
\dot n_R | recycle stream | | mol/s
\dot n_{\mathrm{purge}} | purge stream | | mol/s
y_0 | mole fraction of the inert in the fresh feed | | –
y_\mathrm{purge} | mole fraction of the inert in the purge | | –
\dot m_F | feed stream | | kg/h
\dot m_P | product stream | | kg/h
\dot m_V | stream of evaporated water | | kg/h
\dot m_E | stream into the evaporator | | kg/h
\dot m_O | bypass past the evaporator | | kg/h
\dot m_K | stream of wet crystals | | kg/h
\dot m_{K,0} | stream of crystals without recycle | | kg/h
\dot m_R | mass flow rate of the recycle | | kg/h
\dot m_D | mass flow rate of the distillate | | kg/h
\dot m_e | mass flow rate of ethanol | | kg/h
w_F | fraction in the feed | | –
w_P | fraction in the product | | –
w_K | fraction after the evaporator | | –
w_e | mass fraction of ethanol | | –
M | molar mass | | g/mol
c | vapour concentration | | g/m^3
V | volume of the room or vessel | | m^3
\dot V | volumetric flow rate | | m^3/s | also m³/h
\dot m_g | mass flow rate of the evaporating solvent | | g/h
\mu | specific growth rate of the cells | \mu = \frac{\dot V}{V} | h^{-1} | the relation holds for a chemostat at steady state
c_X | biomass concentration | | g/L
a | amount of oxygen supplied per 1 mol of methane | | mol
:::
