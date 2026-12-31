---
izvirnik: cb2712331e97
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Maja collects old vinyl records and notices that a transparent coloured record that stood in the sun by the window for years has turned yellow. The records are made of PVC, a polymer with a chlorine atom on every second carbon of the chain. Heat and light slowly remove $\mathrm{HCl}$ from the chain, $\mathrm{C{=}C}$ double bonds form and with them the yellow colour: this is **elimination**. But a $\mathrm{C{-}X}$ bond can also change its partner. 1-bromobutane with a solution of $\mathrm{NaOH}$ gives butan-1-ol, because an $\mathrm{OH}$ group replaces the bromine; 2-bromo-2-methylpropane with the same reagent on heating, however, gives mostly the gas 2-methylpropene. The reagent is the same, but the product is of a completely different kind.

The reason is that a haloalkane can react in four ways: by two substitutions ($\mathrm{S_N1}$, $\mathrm{S_N2}$) and two eliminations ($\mathrm{E1}$, $\mathrm{E2}$). Which one predominates is determined by the structure of the substrate, the reagent, the solvent and the temperature. Once you understand these mechanisms, you can plan the synthesis of alcohols, ethers, nitriles and alkenes and predict their stereochemistry.

## Razlaga

### The starting example

Take the substrates from the introduction: 1-bromobutane and 2-bromo-2-methylpropane, both with $\mathrm{NaOH}$. The first gives an alcohol, the second an alkene. At the end of the explanation you will predict both outcomes with a single table; to get there you need the players, four mechanisms and a rule for choosing.

### The players

In a haloalkane $\mathrm{R{-}X}$ the $\mathrm{C{-}X}$ bond is polar: the carbon is partially positive ($\delta+$). We call this carbon the **$\alpha$ carbon** and the neighbouring carbons the **$\beta$ carbons**.

- A **nucleophile** ($\mathrm{Nu^-}$ or $\mathrm{Nu{:}}$) has a free electron pair and attacks the $\delta+$ carbon. Examples: $\mathrm{OH^-}$, $\mathrm{CH_3O^-}$, $\mathrm{CN^-}$, $\mathrm{I^-}$, $\mathrm{H_2O}$.
- The **leaving group** $\mathrm{X}$ leaves with the electron pair of the bond.
- A **base** is the same species in a different role: instead of the carbon it attacks a hydrogen on a $\beta$ carbon.

In a **substitution** the nucleophile replaces the leaving group. In an **elimination** $\mathrm{H}$ leaves from the $\beta$ carbon and $\mathrm{X}$ from the $\alpha$ carbon, and a $\mathrm{C{=}C}$ double bond forms. Elimination is the reverse of addition, which you already know.

Precisely: **nucleophilic substitution** at a saturated carbon is the reaction $\mathrm{R{-}X + Nu^- \to R{-}Nu + X^-}$ (a neutral $\mathrm{Nu{:}}$ gives $\mathrm{R{-}Nu^+}$), in which the nucleophile forms a new bond to the $\alpha$ carbon with its own electron pair, and $\mathrm{X}$ leaves with the electron pair of the old bond. **$\beta$-elimination** (1,2-elimination) is the reaction $\mathrm{H{-}C_\beta{-}C_\alpha{-}X + B^- \to C_\beta{=}C_\alpha + HB + X^-}$. The number in the name of a mechanism ($\mathrm{S_N1}$, $\mathrm{E2}$) is the **molecularity** of the rate-determining step: the number of species that form the transition state in this step. The rate-determining step is the slowest step of the mechanism; the reaction cannot proceed faster than it.

### A good leaving group is a weak base

Once it has left, it must carry the negative charge stably. The order: $\mathrm{I^-} > \mathrm{Br^-} > \mathrm{Cl^-} \gg \mathrm{F^-}$. The group $\mathrm{OH^-}$ is a strong base and a poor leaving group. That is why an alcohol reacts only in acid: the protonated $\mathrm{R{-}OH_2^+}$ loses neutral water, which is an excellent leaving group.

### The $\mathrm{S_N2}$ mechanism: backside attack

The name means substitution, nucleophilic, bimolecular. The reaction takes place in **one step**. The nucleophile attacks the $\alpha$ carbon **from the back**, opposite the leaving group. In the transition state $\mathrm{Nu}$ and $\mathrm{X}$ are partially bonded, while the other three groups lie in a plane. Then the groups flip over like an umbrella in the wind: the result is **inversion of configuration** (Walden inversion).

Two molecules take part in the step, so the rate depends on both concentrations:

$$v = k\,[\mathrm{RX}]\,[\mathrm{Nu}]$$

If the nucleophile is in large excess ($[\mathrm{Nu}]_0 \gg [\mathrm{RX}]_0$), its concentration hardly changes during the reaction. Then $v = k'[\mathrm{RX}]$ with $k' = k[\mathrm{Nu}]_0$: the reaction is **pseudo-first-order**.

Backside attack is hindered by large groups on the $\alpha$ carbon. The rate of $\mathrm{S_N2}$ falls: methyl $>$ 1° $>$ 2° $\gg$ 3° (a tertiary substrate practically does not react). It is accelerated by a strong nucleophile and by **polar aprotic solvents** (acetone, DMSO, DMF), which do not surround the nucleophile with hydrogen bonds.

### The $\mathrm{S_N1}$ mechanism: via a carbocation

Unimolecular substitution takes place in **two steps**:

1. Slow: the $\mathrm{C{-}X}$ bond breaks heterolytically on its own, giving a carbocation and $\mathrm{X^-}$.
2. Fast: the nucleophile attacks the planar carbocation.

The slowest step contains only the substrate, so:

$$v = k\,[\mathrm{RX}]$$

The rate does not depend on the concentration of the nucleophile.

**Derivation.** Let the mechanism be $\mathrm{RX} \rightleftharpoons \mathrm{R^+} + \mathrm{X^-}$ (constants $k_1$, $k_{-1}$) and $\mathrm{R^+} + \mathrm{Nu^-} \to \mathrm{RNu}$ ($k_2$). The carbocation is very reactive, so the steady-state approximation holds for it: $\mathrm{d}[\mathrm{R^+}]/\mathrm{d}t = k_1[\mathrm{RX}] - k_{-1}[\mathrm{R^+}][\mathrm{X^-}] - k_2[\mathrm{R^+}][\mathrm{Nu}] = 0$. Hence $[\mathrm{R^+}] = k_1[\mathrm{RX}]/(k_{-1}[\mathrm{X^-}] + k_2[\mathrm{Nu}])$ and

$$v = k_2[\mathrm{R^+}][\mathrm{Nu}] = \frac{k_1 k_2[\mathrm{RX}][\mathrm{Nu}]}{k_{-1}[\mathrm{X^-}] + k_2[\mathrm{Nu}]}.$$

If $k_2[\mathrm{Nu}] \gg k_{-1}[\mathrm{X^-}]$ (the nucleophile captures the cation before it returns to $\mathrm{RX}$), the fraction simplifies to $v = k_1[\mathrm{RX}]$. The rate law is consistent with the mechanism, but on its own it does not prove it.

**First-order kinetics.** By integrating $-\mathrm{d}[\mathrm{RX}]/\mathrm{d}t = k[\mathrm{RX}]$ you obtain $\ln([\mathrm{RX}]_0/[\mathrm{RX}]) = kt$. When $[\mathrm{RX}] = [\mathrm{RX}]_0/2$, the half-life is $t_{1/2} = \ln 2/k$, independent of the initial concentration.

Because it proceeds via a carbocation, the order of stability from additions applies: 3° $>$ 2° $\gg$ 1°. Why the stability of an intermediate affects the rate is explained by **Hammond's postulate**: the transition state of an endothermic step resembles, in structure and energy, the product of that step, here the carbocation; whatever stabilises the cation lowers the activation energy of ionisation.

The nucleophile attacks the planar cation from both sides, so a chiral substrate gives an (almost) **racemate**. Rearrangements of the carbocation are possible. $\mathrm{S_N1}$ is accelerated by **polar protic solvents** (water, alcohols), which stabilise the ions. Often the solvent itself is the nucleophile; such a reaction is called **solvolysis**.

:::premisli
You do not know whether a substrate reacts by $\mathrm{S_N2}$ or by $\mathrm{S_N1}$. Design a single experiment with the concentration of the nucleophile that distinguishes them: what do you change and what do you expect for each mechanism?
---
You double $[\mathrm{Nu}]$, leave everything else the same, and measure the initial rate. With $\mathrm{S_N2}$ the rate doubles, because $[\mathrm{Nu}]$ is in the rate law. With $\mathrm{S_N1}$ it stays the same: the nucleophile takes part only in the fast second step, while the rate is determined by the slow ionisation.
:::

### The $\mathrm{E2}$ mechanism

One step: the base abstracts $\mathrm{H}$ from the $\beta$ carbon, the electrons of the $\mathrm{C{-}H}$ bond form a $\pi$ bond, and $\mathrm{X}$ leaves at the same time. The rate is $v = k\,[\mathrm{RX}]\,[\mathrm{B}]$. The hydrogen and the leaving group must be **antiperiplanar**: in the same plane, on opposite sides of the $\mathrm{C{-}C}$ bond. E2 is accelerated by strong bases ($\mathrm{CH_3CH_2O^-}$, $\mathrm{OH^-}$, $\mathrm{(CH_3)_3CO^-}$) and a higher temperature.

If several $\beta$ carbons are available, several alkenes form. **Zaitsev's rule:** if several constitutionally isomeric alkenes can form in an elimination, the more substituted alkene predominates, because it is thermodynamically more stable; this holds for small bases and when the antiperiplanar arrangement is possible for several $\beta$ hydrogens. The exception is a bulky base, e.g. potassium *tert*-butoxide $\mathrm{(CH_3)_3COK}$: it has difficulty reaching an internal hydrogen and abstracts a terminal one, so the less substituted alkene forms (the **Hofmann product**).

### The $\mathrm{E1}$ mechanism

The first step is the same as in $\mathrm{S_N1}$: a carbocation forms. Then a weak base (often the solvent) abstracts $\mathrm{H}$ from a $\beta$ carbon. The rate is $v = k\,[\mathrm{RX}]$. $\mathrm{E1}$ and $\mathrm{S_N1}$ always compete, because they share an intermediate. A higher temperature shifts the ratio towards elimination. Zaitsev's rule applies.

:::premisli
Why does a higher temperature accelerate elimination more than substitution? Count the species on the left and on the right.
---
In an elimination, two species ($\mathrm{RX}$ and the base) give three (alkene, $\mathrm{HB}$, $\mathrm{X^-}$), whereas in a substitution two give two. Elimination increases the entropy ($\Delta S > 0$), and the term $-T\Delta S$ in $\Delta G$ becomes more and more negative as the temperature rises.
:::

### Four mechanisms in one table

| mechanism | rate law | stereochemistry | typical substrate |
|---|---|---|---|
| $\mathrm{S_N2}$ | $k[\mathrm{RX}][\mathrm{Nu}]$ | inversion | methyl, 1°, 2° |
| $\mathrm{S_N1}$ | $k[\mathrm{RX}]$ | racemisation | 3°, 2° |
| $\mathrm{E2}$ | $k[\mathrm{RX}][\mathrm{B}]$ | anti H and X | 3°, 2°, 1° with a bulky base |
| $\mathrm{E1}$ | $k[\mathrm{RX}]$ | not stereospecific (Zaitsev) | 3°, 2° |

### How to decide

First look at the substrate, then at the reagent:

| substrate | strong Nu, weak base ($\mathrm{I^-}$, $\mathrm{CN^-}$) | strong base ($\mathrm{RO^-}$, $\mathrm{OH^-}$) | weak Nu/base ($\mathrm{H_2O}$, $\mathrm{ROH}$) |
|---|---|---|---|
| methyl, 1° | $\mathrm{S_N2}$ | $\mathrm{S_N2}$ (bulky base: E2) | slow or none |
| 2° | $\mathrm{S_N2}$ | mostly $\mathrm{E2}$ | $\mathrm{S_N1}$ + $\mathrm{E1}$ |
| 3° | $\mathrm{S_N1}$ | $\mathrm{E2}$ | $\mathrm{S_N1}$ + $\mathrm{E1}$ |

With a tertiary substrate $\mathrm{S_N2}$ never takes place. With a primary one no carbocation forms, so $\mathrm{S_N1}$ and $\mathrm{E1}$ are ruled out.

Now back to the starting example. What kind of substrate is 1-bromobutane? Primary. What kind of reagent is $\mathrm{OH^-}$? A strong but small base. The table gives $\mathrm{S_N2}$, so butan-1-ol forms. And 2-bromo-2-methylpropane? Tertiary, the back is closed off, so with a strong base only E2 remains, all the more so on heating. 2-methylpropene forms.

## Rešeni primeri

### Example 1 (easier): the rate of $\mathrm{S_N2}$

Bromomethane reacts with $\mathrm{OH^-}$ by the $\mathrm{S_N2}$ mechanism. The rate constant is $k = 3.0 \cdot 10^{-4}\,\mathrm{L\,mol^{-1}\,s^{-1}}$, $[\mathrm{CH_3Br}] = 0.10\,\mathrm{mol/L}$, $[\mathrm{OH^-}] = 0.20\,\mathrm{mol/L}$. What is the initial rate? What would it be if $[\mathrm{OH^-}]$ were doubled?

**Podatki:** $k = 3.0 \cdot 10^{-4}\,\mathrm{L\,mol^{-1}\,s^{-1}}$, $[\mathrm{CH_3Br}] = 0.10\,\mathrm{mol/L}$, $[\mathrm{OH^-}] = 0.20\,\mathrm{mol/L}$, then $[\mathrm{OH^-}] = 0.40\,\mathrm{mol/L}$
**Iščemo:** the rate $v$ in both cases

:::formula
$v = k\,[\mathrm{RX}]\,[\mathrm{Nu}]$
:::

**Rešitev:**

1. Methyl substrate and strong nucleophile: the mechanism is $\mathrm{S_N2}$, and the rate law is second-order.
2. $v = 3.0 \cdot 10^{-4} \cdot 0.10 \cdot 0.20 = 6.0 \cdot 10^{-6}$, so $v = 6.0 \cdot 10^{-6}\,\mathrm{mol\,L^{-1}\,s^{-1}}$.
3. With twice the $[\mathrm{OH^-}]$: $v = 3.0 \cdot 10^{-4} \cdot 0.10 \cdot 0.40 = 1.2 \cdot 10^{-5}$, so $1.2 \cdot 10^{-5}\,\mathrm{mol\,L^{-1}\,s^{-1}}$.
4. Answer: the initial rate is $6.0 \cdot 10^{-6}\,\mathrm{mol\,L^{-1}\,s^{-1}}$; with twice as much $\mathrm{OH^-}$ it doubles to $1.2 \cdot 10^{-5}\,\mathrm{mol\,L^{-1}\,s^{-1}}$.

### Example 2: a product with stereochemistry

(*R*)-2-bromobutane is heated with $\mathrm{NaCN}$ in DMSO. Which product forms and what is its configuration?

**Podatki:** substrate (*R*)-$\mathrm{CH_3CHBrCH_2CH_3}$ (secondary); nucleophile $\mathrm{CN^-}$ (strong nucleophile, weak base); solvent DMSO (polar aprotic)
**Iščemo:** mechanism, product, configuration

:::formula
2° substrate + strong Nu, weak base + aprotic solvent $\Rightarrow \mathrm{S_N2}$, inversion. Then the CIP priorities.
:::

**Rešitev:**

1. The substrate is secondary, $\mathrm{CN^-}$ is a strong nucleophile and a weak base, and DMSO accelerates $\mathrm{S_N2}$. Mechanism: $\mathrm{S_N2}$.
2. Product: $\mathrm{CH_3CH(CN)CH_2CH_3}$. The main chain contains the nitrile carbon (C1), so the name is 2-methylbutanenitrile.
3. Backside attack reverses the spatial arrangement: $\mathrm{CN}$ takes the place opposite the former $\mathrm{Br}$.
4. Priorities in the product: $\mathrm{CN}$ (a carbon with $(\mathrm{N,N,N})$) $>$ $\mathrm{CH_2CH_3}$ $(\mathrm{C,H,H})$ $>$ $\mathrm{CH_3}$ $>$ $\mathrm{H}$. $\mathrm{CN}$ has first priority, as $\mathrm{Br}$ did before, so when the geometry is inverted the label is reversed too.
5. Answer: (*S*)-2-methylbutanenitrile forms. The label is reversed only because $\mathrm{CN}$ has the same priority as $\mathrm{Br}$ did before.

### Example 3 (harder): one substrate, three sets of conditions and kinetics

2-bromo-2-methylbutane $\mathrm{(CH_3)_2CBrCH_2CH_3}$ reacts (a) with $\mathrm{NaOCH_2CH_3}$ in ethanol on heating, (b) with $\mathrm{(CH_3)_3COK}$ in *tert*-butanol, (c) in ethanol alone at $25\,°\mathrm{C}$. Predict the major product. (d) Under condition (c) the rate constant for the consumption of the substrate is $k = 1.4 \cdot 10^{-5}\,\mathrm{s^{-1}}$, the solution contains $0.050\,\mathrm{mol}$ of substrate, and the ether forms from $64\,\%$ of the substrate that has reacted (the rest are alkenes). How long does it take for $90\,\%$ of the substrate to react, how many half-lives is this, and how many grams of ether ($M = 116.2\,\mathrm{g/mol}$) have formed by then?

**Podatki:** tertiary substrate; $\beta$ carbons: two $\mathrm{CH_3}$ and one $\mathrm{CH_2}$; reagents: (a) strong small base, (b) strong bulky base, (c) weak nucleophile and weak base (solvent); $k = 1.4 \cdot 10^{-5}\,\mathrm{s^{-1}}$, $n_0 = 0.050\,\mathrm{mol}$, conversion $90\,\%$, proportion of ether $64\,\%$, $M = 116.2\,\mathrm{g/mol}$
**Iščemo:** the mechanism and major product in (a), (b), (c); time $t$, $t/t_{1/2}$ and mass of ether $m$

:::formula
3° + strong base $\Rightarrow$ E2 (Zaitsev; bulky base: Hofmann). 3° + weak Nu $\Rightarrow$ $\mathrm{S_N1}$ (+ E1). First order: $\ln([\mathrm{RX}]_0/[\mathrm{RX}]) = kt$, $t_{1/2} = \ln 2/k$
:::

**Rešitev:**

1. Tertiary substrate: $\mathrm{S_N2}$ is ruled out in all three cases.
2. (a) Strong base and heat: E2. Abstraction of $\mathrm{H}$ from $\mathrm{CH_2}$ gives $\mathrm{(CH_3)_2C{=}CHCH_3}$ (trisubstituted), from $\mathrm{CH_3}$ it gives $\mathrm{CH_2{=}C(CH_3)CH_2CH_3}$ (disubstituted). By Zaitsev's rule **2-methylbut-2-ene** predominates.
3. (b) Bulky base: E2, but it abstracts the more accessible hydrogen from $\mathrm{CH_3}$. **2-methylbut-1-ene** predominates (the Hofmann product).
4. (c) Without a strong base the tertiary substrate slowly ionises to a tertiary carbocation: $\mathrm{S_N1}$. Ethanol attacks the cation, and after the loss of $\mathrm{H^+}$ the ether **2-ethoxy-2-methylbutane** forms; alongside it some alkenes by E1.
5. (d) Ionisation determines the rate, so first-order kinetics apply. At $90\,\%$ conversion $[\mathrm{RX}]_0/[\mathrm{RX}] = 10$, so $t = \ln 10/k = 2.303/(1.4 \cdot 10^{-5}\,\mathrm{s^{-1}}) = 1.64 \cdot 10^{5}\,\mathrm{s}$, which is approximately $45.7\,\mathrm{h}$.
6. Half-life: $t_{1/2} = 0.693/(1.4 \cdot 10^{-5}\,\mathrm{s^{-1}}) = 4.95 \cdot 10^{4}\,\mathrm{s}$ (approximately $13.8\,\mathrm{h}$). The ratio is $t/t_{1/2} = \ln 10/\ln 2 = 3.32$, independent of $k$.
7. $0.90 \cdot 0.050 = 0.045\,\mathrm{mol}$ of substrate reacts, and the ether forms from $0.64 \cdot 0.045 = 0.0288\,\mathrm{mol}$.
8. Mass of ether: $m = nM = 0.0288 \cdot 116.2 = 3.35\,\mathrm{g}$.
9. Answer: (a) 2-methylbut-2-ene, (b) 2-methylbut-1-ene, (c) 2-ethoxy-2-methylbutane; (d) $90\,\%$ of the substrate reacts in approximately $45.7\,\mathrm{h}$, which is $3.32$ half-lives, and $3.35\,\mathrm{g}$ of ether forms.

### Example 4: your turn

1-bromopropane is heated with $\mathrm{NaI}$ in acetone. $\mathrm{NaBr}$ is not soluble in acetone and separates out. Which mechanism takes place and what forms?

**Podatki:** substrate $\mathrm{CH_3CH_2CH_2Br}$ (primary); reagent $\mathrm{I^-}$ (strong nucleophile, very weak base); solvent acetone (polar aprotic); $\mathrm{NaBr}$ precipitates
**Iščemo:** mechanism and product

:::formula
The table “How to decide”: substrate, then reagent.
:::

**Rešitev:**

1. The substrate is primary: no carbocation forms, so $\mathrm{S_N1}$ and E1 are ruled out.
2. $\mathrm{I^-}$ is a very weak base, so E2 does not predominate. Acetone is aprotic.
3. Decide for yourself, then check:

:::premisli
Which mechanism takes place, what is the product, and why does the precipitation of $\mathrm{NaBr}$ help?
---
$\mathrm{S_N2}$; 1-iodopropane $\mathrm{CH_3CH_2CH_2I}$ forms. $\mathrm{I^-}$ and $\mathrm{Br^-}$ are similarly good leaving groups, so an equilibrium would be established. Because $\mathrm{NaBr}$ separates out, the equilibrium shifts towards the product (Le Chatelier). This reaction is called the Finkelstein reaction.
:::

## Pogoste napake

- **“I can simply replace the $\mathrm{OH}$ in an alcohol with $\mathrm{Br^-}$.”** $\mathrm{OH^-}$ is a strong base and does not leave. You must first protonate the alcohol ($\mathrm{HBr}$, $\mathrm{H_2SO_4}$) or convert it into a tosylate; then water or the tosylate ion leaves.
- **“$\mathrm{S_N1}$ gives inversion, $\mathrm{S_N2}$ a racemate.”** Exactly the other way round. $\mathrm{S_N2}$ has a single backside attack (inversion), whereas in $\mathrm{S_N1}$ the nucleophile attacks the planar cation from both sides (racemate). Correction: ask yourself whether there is a planar intermediate.
- **“A tertiary substrate reacts fastest by $\mathrm{S_N2}$, because it forms a stable cation.”** In $\mathrm{S_N2}$ no cation forms at all; what decides is the steric hindrance of backside attack, which is too great for 3°. The stability of the cation is an argument for $\mathrm{S_N1}$.
- **“A stronger nucleophile accelerates $\mathrm{S_N1}$.”** The rate of $\mathrm{S_N1}$ is $k[\mathrm{RX}]$; the nucleophile is not in it. A strong nucleophile (which is often also a base) is more likely to divert the reaction to $\mathrm{S_N2}$ or E2.
- **“Elimination always gives the most substituted alkene.”** A bulky base gives the Hofmann product. In rings $\mathrm{H}$ must be antiperiplanar, which can make the Zaitsev product impossible.

## Povzetek

- $\mathrm{R{-}X}$: the $\alpha$ carbon is an electrophile; a good leaving group is a weak base ($\mathrm{I^-} > \mathrm{Br^-} > \mathrm{Cl^-}$; $\mathrm{OH}$ only when protonated).
- $\mathrm{S_N2}$: one step, backside attack, inversion, $v = k[\mathrm{RX}][\mathrm{Nu}]$; methyl $>$ 1° $>$ 2°, not 3°; aprotic solvents.
- $\mathrm{S_N1}$: via a carbocation, racemisation, rearrangements possible, $v = k[\mathrm{RX}]$; 3° $>$ 2°; protic solvents, solvolysis.
- $\mathrm{E2}$: one step, strong base, antiperiplanar $\mathrm{H}$ and $\mathrm{X}$, $v = k[\mathrm{RX}][\mathrm{B}]$; Zaitsev, with a bulky base Hofmann.
- $\mathrm{E1}$: via a carbocation, competes with $\mathrm{S_N1}$; heat favours elimination.
- Deciding: first the substrate (methyl/1°/2°/3°), then the reagent (nucleophile or base, strong or weak), then the solvent and temperature.

## Za izpit

You must be able to state:

- precise definitions of nucleophile, base, leaving group, nucleophilic substitution and $\beta$-elimination, and the meaning of the numbers 1 and 2 (the molecularity of the rate-determining step);
- the rate laws of all four mechanisms and the derivation of $v = k_1[\mathrm{RX}]$ for $\mathrm{S_N1}$ from the steady-state approximation with the condition $k_2[\mathrm{Nu}] \gg k_{-1}[\mathrm{X^-}]$;
- the integrated first-order law, $t_{1/2} = \ln 2/k$, and the pseudo-first order $k' = k[\mathrm{Nu}]_0$ with excess nucleophile;
- the stereochemical outcome: inversion in $\mathrm{S_N2}$ (with the proof), racemisation in $\mathrm{S_N1}$, the antiperiplanar arrangement in E2;
- Zaitsev's rule with all its conditions and both exceptions (bulky base, rings).

### Task 1

1-bromobutane ($[\mathrm{RX}]_0 = 0.020\,\mathrm{mol/L}$) reacts with $\mathrm{NaCN}$ ($[\mathrm{CN^-}]_0 = 0.50\,\mathrm{mol/L}$) in DMSO, $k = 4.0 \cdot 10^{-3}\,\mathrm{L\,mol^{-1}\,s^{-1}}$. (a) Determine the mechanism and the product. (b) Justify that the reaction is pseudo-first-order and calculate $k'$. (c) How long does it take for $99\,\%$ of the 1-bromobutane to react? (d) How long would the same conversion take if $[\mathrm{CN^-}]_0 = 0.020\,\mathrm{mol/L}$?

**Rešitev:**

1. (a) Primary substrate, strong nucleophile and weak base, aprotic solvent: $\mathrm{S_N2}$. Pentanenitrile $\mathrm{CH_3CH_2CH_2CH_2CN}$ forms.
2. (b) Even at complete conversion $[\mathrm{CN^-}]$ decreases only by $0.020/0.50 = 0.04$, that is, by $4\,\%$; therefore $[\mathrm{CN^-}] \approx [\mathrm{CN^-}]_0$ and $v = k'[\mathrm{RX}]$.
3. $k' = k[\mathrm{CN^-}]_0 = 4.0 \cdot 10^{-3} \cdot 0.50 = 2.0 \cdot 10^{-3}\,\mathrm{s^{-1}}$.
4. (c) At $99\,\%$ conversion $[\mathrm{RX}]_0/[\mathrm{RX}] = 100$, so $t = \ln 100/k' = 4.605/(2.0 \cdot 10^{-3}\,\mathrm{s^{-1}}) = 2303\,\mathrm{s}$, approximately $38\,\mathrm{min}$.
5. (d) With equal initial concentrations and 1 : 1 stoichiometry, $[\mathrm{CN^-}] = [\mathrm{RX}]$ holds all the time, so $-\mathrm{d}[\mathrm{RX}]/\mathrm{d}t = k[\mathrm{RX}]^2$. Integration gives $1/[\mathrm{RX}] - 1/[\mathrm{RX}]_0 = kt$.
6. When $[\mathrm{RX}] = 0.01[\mathrm{RX}]_0$, the left-hand side is $99/[\mathrm{RX}]_0$, so $t = 99/(k[\mathrm{RX}]_0) = 99/(4.0 \cdot 10^{-3} \cdot 0.020) = 1.24 \cdot 10^{6}\,\mathrm{s}$, approximately $14\,$days.
7. Answer: $\mathrm{S_N2}$ to pentanenitrile; $k' = 2.0 \cdot 10^{-3}\,\mathrm{s^{-1}}$; $99\,\%$ reacts in approximately $38\,\mathrm{min}$, but without an excess of cyanide only in approximately $14$ days.

### Task 2

Optically pure (*R*)-2-iodooctane is dissolved in acetone with $\mathrm{Na{}^{128}I}$ (radioactive iodide). Derive the ratio of the initial rate of loss of optical activity to the initial rate of incorporation of radioactive iodine if every exchange takes place (i) with inversion, (ii) with racemisation. The measured ratio is $2.0$. What does this prove?

**Rešitev:**

1. Optical activity is proportional to the excess of one enantiomer, $n_R - n_S$. Let $\mathrm{d}n$ molecules exchange their iodine in the time $\mathrm{d}t$; the rate of incorporation is $\mathrm{d}n/\mathrm{d}t$. At the start all the molecules are (*R*).
2. (i) Inversion: every exchange turns an (*R*) molecule into an (*S*) molecule. So $\mathrm{d}n_R = -\mathrm{d}n$, $\mathrm{d}n_S = +\mathrm{d}n$ and $\mathrm{d}(n_R - n_S) = -2\,\mathrm{d}n$. The ratio of the rates is $2$.
3. (ii) Racemisation: a molecule that has undergone exchange is (*R*) or (*S*) with 50 % probability each. So $\mathrm{d}n_R = -\mathrm{d}n + \mathrm{d}n/2$, $\mathrm{d}n_S = +\mathrm{d}n/2$ and $\mathrm{d}(n_R - n_S) = -\mathrm{d}n$. The ratio is $1$.
4. The measured ratio $2.0$ corresponds to (i): every single exchange takes place with inversion. This is consistent only with backside attack in one step ($\mathrm{S_N2}$); a free planar carbocation would give the ratio $1$.

## Drugače: Na sliki

The $\alpha$ carbon is the centre of an umbrella, the substituents are the ribs, and the leaving group is the handle.

- **$\mathrm{S_N2}$:** the nucleophile comes from the top of the umbrella, opposite the handle. When the handle falls off, the wind turns the umbrella inside out. The ribs now point the other way: inversion. If the umbrella is surrounded by three large groups (3°), the nucleophile cannot reach the top at all.
- **$\mathrm{S_N1}$:** the handle falls off by itself and the umbrella flattens into a disc (planar cation). The nucleophile comes from below or from above with equal probability.
- **$\mathrm{E2}$:** you are looking along the $\mathrm{C_\alpha{-}C_\beta}$ bond (Newman projection). $\mathrm{X}$ points up, and $\mathrm{H}$ on the rear carbon points down. Only in this arrangement do the electrons of the $\mathrm{C{-}H}$ bond slide into the $\pi$ bond as $\mathrm{X}$ leaves.

## Drugače: Korak za korakom s številkami

How do you use the rate to distinguish $\mathrm{S_N1}$ from $\mathrm{S_N2}$? We measure the initial rate in three experiments with 2-bromo-2-methylpropane and dilute $\mathrm{OH^-}$ in a mixture of acetone and water at room temperature, $k = 1.2 \cdot 10^{-5}\,\mathrm{s^{-1}}$. At such a low concentration of base and without heating, solvolysis predominates, not E2.

| experiment | $[\mathrm{RX}]$ / $\mathrm{mol\,L^{-1}}$ | $[\mathrm{OH^-}]$ / $\mathrm{mol\,L^{-1}}$ | $v$ / $\mathrm{mol\,L^{-1}\,s^{-1}}$ |
|---|---|---|---|
| 1 | $0.10$ | $0.10$ | $1.2 \cdot 10^{-6}$ |
| 2 | $0.10$ | $0.20$ | $1.2 \cdot 10^{-6}$ |
| 3 | $0.20$ | $0.10$ | $2.4 \cdot 10^{-6}$ |

The two experiments we compare differ in only one concentration.

1. Experiment 1 → 2: we double $[\mathrm{OH^-}]$ and the rate stays the same. Hydroxide is not in the rate law.
2. Experiment 1 → 3: we double $[\mathrm{RX}]$ and the rate doubles. The reaction is first-order in $\mathrm{RX}$.
3. Conclusion: $v = k[\mathrm{RX}]$, the mechanism is $\mathrm{S_N1}$. With $\mathrm{S_N2}$ the rate would already have doubled in experiment 2.

## Drugače: Bolj natančno

**Energy diagram.** $\mathrm{S_N2}$ has one peak (the transition state) and no valley. $\mathrm{S_N1}$ has two peaks with a valley in between (the carbocation). The first peak is the higher one, so ionisation is the rate-determining step; by Hammond's postulate this transition state resembles the carbocation.

**Ion pairs.** $\mathrm{S_N1}$ rarely gives a perfect racemate. The leaving $\mathrm{X^-}$ stays next to the cation for a while (a tight ion pair) and shields one side, so there is a slight excess of the product with inversion.

**Nucleophilicity and solvent.** In protic solvents $\mathrm{I^-}$ is a better nucleophile than $\mathrm{F^-}$: the small $\mathrm{F^-}$ is strongly solvated by hydrogen bonds, while the large $\mathrm{I^-}$ is more polarisable. In aprotic solvents (DMSO) the order is reversed and follows basicity.

**Stereospecificity of E2.** The (1*R*,2*R*)- and (1*R*,2*S*)-diastereomers of 1-bromo-1,2-diphenylpropane give different geometric isomers of the alkene, because the antiperiplanar arrangement places the groups on precisely determined sides of the new double bond. In cyclohexanes $\mathrm{H}$ and $\mathrm{X}$ must both be axial (*trans*-diaxial).

## Preveri se

? Which is the rate law for $\mathrm{S_N2}$?
- $v = k[\mathrm{RX}]$
~ This is the law for $\mathrm{S_N1}$ and E1, where only the substrate takes part in the slow step.
+ $v = k[\mathrm{RX}][\mathrm{Nu}]$
- $v = k[\mathrm{Nu}]$
~ Without the substrate there is no reaction; both take part in the single step of $\mathrm{S_N2}$.
> In the single step of $\mathrm{S_N2}$ the substrate and the nucleophile collide, so the rate is proportional to both concentrations.

? Why does 2-bromo-2-methylpropane not react by $\mathrm{S_N2}$?
- Because $\mathrm{Br^-}$ is a poor leaving group.
~ $\mathrm{Br^-}$ is a good leaving group; the same substrate reacts quickly by $\mathrm{S_N1}$.
- Because it forms a stable carbocation that inhibits backside attack.
~ In $\mathrm{S_N2}$ no carbocation forms. The stability of the cation matters for $\mathrm{S_N1}$.
+ Because three methyl groups shield the back of the $\alpha$ carbon.
> Backside attack requires free access to the $\alpha$ carbon; in a tertiary substrate it is sterically closed off by three alkyl groups.

? Optically pure (*S*)-3-bromo-3-methylhexane is dissolved in water. What forms?
- Only (*R*)-3-methylhexan-3-ol, with inversion.
~ Inversion is characteristic of $\mathrm{S_N2}$. A tertiary substrate with a weak nucleophile reacts by $\mathrm{S_N1}$.
+ An almost racemic mixture of (*R*)- and (*S*)-3-methylhexan-3-ol.
- Only (*S*)-3-methylhexan-3-ol, with retention of configuration.
~ Retention would mean attack only from the front; but the planar cation is accessible from both sides.
> Tertiary substrate in water: $\mathrm{S_N1}$ via a planar carbocation, water attacks it from both sides, and an (almost) racemate forms.

? What is the major product of 2-bromobutane with $\mathrm{NaOCH_2CH_3}$ in ethanol on heating?
- But-1-ene
~ This less substituted product predominates with a bulky base, e.g. $\mathrm{(CH_3)_3CO^-}$. Ethoxide is small.
+ But-2-ene
- 2-ethoxybutane
~ With a secondary substrate and a strong base on heating E2 predominates; substitution is a side reaction.
> Secondary substrate, strong small base, heat: by Zaitsev's rule E2 gives the more substituted but-2-ene (mostly *trans*).

? In which combination will $\mathrm{S_N1}$ be fastest?
- 1-bromobutane in DMSO
~ A primary substrate does not form a stable cation, and DMSO is aprotic and accelerates $\mathrm{S_N2}$.
- 2-chloro-2-methylpropane in hexane
~ A non-polar solvent does not stabilise ions, so hardly any ionisation takes place.
+ 2-bromo-2-methylpropane in a mixture of water and ethanol
> Tertiary substrate, good leaving group and polar protic solvent: everything accelerates the formation of the carbocation.

:::simboli
v | reaction rate | v = k\,[\mathrm{RX}]\,[\mathrm{Nu}] | mol/(L s) | valid for SN2; for SN1 and E1 v = k[RX]
k | rate constant | | | for SN2 in L/(mol s), for SN1 in 1/s
t | reaction time | \ln([\mathrm{RX}]_0/[\mathrm{RX}]) = kt | s | for a first-order reaction
t_{1/2} | half-life | t_{1/2} = \ln 2/k | s | for first order independent of the initial concentration
:::
