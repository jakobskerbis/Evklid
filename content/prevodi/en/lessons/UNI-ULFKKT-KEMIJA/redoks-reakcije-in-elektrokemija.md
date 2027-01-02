---
izvirnik: aaec2a10b044
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The alkaline battery in your kitchen scales gives $1.5\,\mathrm{V}$, the lithium battery in your phone $3.7\,\mathrm{V}$. Why exactly that much, and not $5\,\mathrm{V}$? The answer lies in the substances that exchange electrons. The same transfer of electrons blackens a silver spoon that touches egg yolk, and cleans it again when you place it on aluminium foil in hot water with washing soda; the aluminium for that foil is itself produced by electrolysis. With the scale of electrode potentials you can calculate the voltage of a cell, the direction of a reaction and the mass of metal deposited; in the laboratory, permanganate titrations and the pH meter rest on the same laws.

## Razlaga

**1. Oxidation and reduction.** **Oxidation** is the loss of electrons (the oxidation number increases), **reduction** is the gain of electrons (the oxidation number decreases). The two take place at the same time: the electrons that one particle gives up are accepted by another. An **oxidant** (oxidising agent) is itself reduced and oxidises another substance; a **reductant** (reducing agent) is itself oxidised and reduces another substance.

**2. The oxidation number** is the apparent charge an atom would have if all the bonds were ionic (the bonding electrons are assigned to the more electronegative atom). Rules:

1. An atom in an element has an oxidation number of $0$ ($\mathrm{O_2}$, $\mathrm{Fe}$, $\mathrm{S_8}$).
2. For a monatomic ion it is equal to the charge ($\mathrm{Fe^{3+}}$: $+3$).
3. Fluorine in compounds always has $-1$.
4. Oxygen usually has $-2$; in peroxides ($\mathrm{H_2O_2}$) $-1$, in $\mathrm{OF_2}$ $+2$.
5. Hydrogen usually has $+1$, in metal hydrides ($\mathrm{NaH}$) $-1$.
6. Alkali metals have $+1$, alkaline earth metals $+2$.
7. The sum of the oxidation numbers is equal to the charge of the particle ($0$ for a molecule).

In $\mathrm{SO_4^{2-}}$: $x + 4 \cdot (-2) = -2$, so $x(\mathrm{S}) = +6$.

**3. Balancing redox equations by the half-reaction method.** Electrons are conserved, so the number of electrons lost and gained must be equal. The procedure in **acidic** solution:

1. Write the unbalanced half-reactions for oxidation and reduction.
2. Balance all atoms except O and H.
3. Balance oxygen by adding $\mathrm{H_2O}$.
4. Balance hydrogen by adding $\mathrm{H^+}$.
5. Balance the charge by adding electrons $\mathrm{e^-}$.
6. Multiply the half-reactions so that the numbers of electrons are equal, and add them.
7. Cancel the substances that appear on both sides, and check the atoms and the charge.

In **basic** solution we proceed in the same way, but then add as many $\mathrm{OH^-}$ to both sides as there are $\mathrm{H^+}$, and combine them into water ($\mathrm{H^+ + OH^- \to H_2O}$). Example: $\mathrm{MnO_4^-}$ oxidises $\mathrm{SO_3^{2-}}$ in basic solution:

- reduction: $\mathrm{MnO_4^- + 2\,H_2O + 3\,e^- \to MnO_2 + 4\,OH^-}$ $(\times 2)$,
- oxidation: $\mathrm{SO_3^{2-} + 2\,OH^- \to SO_4^{2-} + H_2O + 2\,e^-}$ $(\times 3)$,
- overall: $\mathrm{2\,MnO_4^- + 3\,SO_3^{2-} + H_2O \to 2\,MnO_2 + 3\,SO_4^{2-} + 2\,OH^-}$.

Check of the charge: left $-2 - 6 = -8$, right $-6 - 2 = -8$.

**4. The galvanic cell.** Start with four simple experiments: you dip a metal into a solution of ions of another metal.

| Metal in solution | What we observe |
|---|---|
| zinc in $\mathrm{Cu^{2+}}$ | copper is deposited on the zinc, the zinc dissolves |
| an iron nail in $\mathrm{Cu^{2+}}$ | the nail becomes coated with copper |
| copper in $\mathrm{Ag^+}$ | crystals of silver grow on the copper |
| copper in $\mathrm{Zn^{2+}}$ | nothing |

The pattern: a metal gives electrons to the ions of a “nobler” metal, but not the other way round. The scale that predicts this in advance is given in section 5. If we separate the half-reactions of zinc and copper into two vessels, connected by a wire and a **salt bridge**, the electrons flow through the wire: we get a **Daniell cell**.

- The **anode** is the electrode at which **oxidation** takes place ($\mathrm{Zn \to Zn^{2+} + 2\,e^-}$); in a galvanic cell it is the negative terminal.
- The **cathode** is the electrode at which **reduction** takes place ($\mathrm{Cu^{2+} + 2\,e^- \to Cu}$); in a galvanic cell it is the positive terminal.
- The salt bridge (e.g. $\mathrm{KNO_3}$ in a gel) allows ions to flow and keeps the solutions electrically neutral.

Cell notation: $\mathrm{Zn(s)\,|\,Zn^{2+}(aq)\,||\,Cu^{2+}(aq)\,|\,Cu(s)}$, anode on the left, cathode on the right.

**5. The standard electrode potential** $E^\circ$ of a redox couple $\mathrm{Ox/Red}$ is the voltage of a cell in which the left electrode is the standard hydrogen electrode ($\mathrm{2\,H^+ + 2\,e^- \rightleftharpoons H_2}$, $E^\circ = 0$ by convention) and the right electrode is that of the couple. The voltage is the potential of the right electrode minus the potential of the left one, so it can also be negative. All substances are in their standard states: dissolved substances with activity $1$ (approximately $c = 1\,\mathrm{mol/L}$), gases at $p = 1\,\mathrm{bar}$, usually at $25\,^\circ\mathrm{C}$. The half-reaction is always written as a **reduction**. Some values:

| Half-reaction | $E^\circ$ / V |
|---|---|
| $\mathrm{MnO_4^- + 8\,H^+ + 5\,e^- \to Mn^{2+} + 4\,H_2O}$ | $+1.51$ |
| $\mathrm{Cl_2 + 2\,e^- \to 2\,Cl^-}$ | $+1.36$ |
| $\mathrm{O_2 + 4\,H^+ + 4\,e^- \to 2\,H_2O}$ | $+1.23$ |
| $\mathrm{Ag^+ + e^- \to Ag}$ | $+0.80$ |
| $\mathrm{Fe^{3+} + e^- \to Fe^{2+}}$ | $+0.77$ |
| $\mathrm{Cu^{2+} + 2\,e^- \to Cu}$ | $+0.34$ |
| $\mathrm{2\,H^+ + 2\,e^- \to H_2}$ | $0.00$ |
| $\mathrm{Fe^{2+} + 2\,e^- \to Fe}$ | $-0.44$ |
| $\mathrm{Zn^{2+} + 2\,e^- \to Zn}$ | $-0.76$ |

A larger $E^\circ$ means a stronger **oxidant** (top left, $\mathrm{MnO_4^-}$), a smaller $E^\circ$ a stronger **reductant** (bottom right, $\mathrm{Zn}$). In this way the scale explains all four experiments above.

:::premisli
Does a silver spoon in a solution of $\mathrm{Cu^{2+}}$ become coated with copper? Predict it from the table.
---
No. $\mathrm{Cu^{2+}}$ ($+0.34\,\mathrm{V}$) is a weaker oxidant than $\mathrm{Ag^+}$ ($+0.80\,\mathrm{V}$), so it cannot take electrons from silver. Only the reverse takes place: copper in a solution of $\mathrm{Ag^+}$ deposits silver, as the third experiment shows.
:::

**6. Cell voltage and spontaneity.**

$$E^\circ_\text{cell} = E^\circ_\text{cathode} - E^\circ_\text{anode}.$$

The link with the Gibbs energy:

$$\Delta_\mathrm{r}G = -zFE_\text{cell}, \qquad \Delta_\mathrm{r}G^\circ = -zFE^\circ_\text{cell},$$

where $z$ is the number of electrons transferred in the reaction equation and $F = 96\,485\,\mathrm{C/mol}$ is the Faraday constant. *Derivation:* when $z$ moles of electrons with charge $zF$ flow round the external circuit through a voltage $E$, the cell does electrical work $zFE$. In reversible operation (almost no current) this is the maximum non-expansion work, which at constant $T$ and $p$ is equal to $-\Delta_\mathrm{r}G$.

**The spontaneity theorem.** At constant $T$ and $p$ a reaction proceeds spontaneously in the direction written if and only if $\Delta_\mathrm{r}G < 0$, that is, when $E_\text{cell} > 0$. The sign of $E^\circ$ gives the direction only under standard conditions; $E^\circ > 0$ means that the equilibrium constant is $K > 1$ (section 7).

We **do not multiply** electrode potentials by the coefficients. *Proof:* if we multiply the equation by $k$, $\Delta_\mathrm{r}G$ and $z$ both increase by a factor of $k$, so $E = -\Delta_\mathrm{r}G/(zF)$ stays the same; $E$ is an intensive quantity. For the same reason we must not add potentials when we combine two half-reactions into a third **half-reaction**: we add the Gibbs energies, $z_3E_3^\circ = z_1E_1^\circ + z_2E_2^\circ$ (example in “More precisely”).

:::premisli
A D-size alkaline battery is several times heavier than an AAA battery. Which has the higher voltage?
---
Both have about $1.5\,\mathrm{V}$. The voltage depends only on the substances at the electrodes (the difference in potentials), not on their quantity. A larger battery contains more substance, so it delivers more charge and lasts longer. For the same reason we do not multiply $E^\circ$ by the coefficients; only $\Delta_\mathrm{r}G^\circ = -zFE^\circ$ increases with $z$.
:::

**7. The Nernst equation.** At non-standard concentrations

$$E = E^\circ - \frac{RT}{zF}\ln Q, \qquad \text{at } 25\,^\circ\mathrm{C}: \quad E = E^\circ - \frac{0.0592\,\mathrm{V}}{z}\log Q.$$

Here $Q$ is the **reaction quotient**: the same expression as for the equilibrium constant, but with the current concentrations. The equation also holds for a single electrode (with the half-reaction as a reduction).

*Derivation:* the reaction Gibbs energy is given by $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$. We substitute $\Delta_\mathrm{r}G = -zFE$ and $\Delta_\mathrm{r}G^\circ = -zFE^\circ$ and divide by $-zF$. At $T = 298.15\,\mathrm{K}$, $RT\ln 10/F = 0.0592\,\mathrm{V}$. Into $Q$ we substitute activities: for dilute solutions $c/(1\,\mathrm{mol/L})$, for gases $p/(1\,\mathrm{bar})$, for pure solids and the solvent $1$.

At equilibrium $\Delta_\mathrm{r}G = 0$, that is $E = 0$ and $Q = K$, so $\log K = zE^\circ/0.0592\,\mathrm{V}$, or equivalently $\Delta_\mathrm{r}G^\circ = -RT\ln K$.

**8. Electrolysis.** We use an external voltage source to drive a non-spontaneous reaction. Here too, oxidation takes place at the anode and reduction at the cathode; only the signs of the terminals are reversed (the anode is connected to the positive terminal of the source). **Faraday's law:** let a constant current $I$ flow through an electrolytic cell for a time $t$, and let all the charge be used for a single electrode reaction in which a particle gains or loses $z$ electrons (current efficiency $100\,\%$). Then the mass of the substance deposited is

$$m = \frac{I\,t\,M}{z\,F}.$$

*Derivation:* the charge is $Q = It$, the amount of electrons $n(\mathrm{e^-}) = Q/F$, the amount of substance $n = n(\mathrm{e^-})/z$ and the mass $m = nM$. If a side reaction (e.g. the formation of hydrogen) uses part of the current, less is deposited.

## Rešeni primeri

### Example 1 (easier)

Determine the oxidation numbers of the atoms indicated: sulfur in $\mathrm{H_2SO_4}$, manganese in $\mathrm{KMnO_4}$, chromium in $\mathrm{Cr_2O_7^{2-}}$, nitrogen in $\mathrm{NH_4^+}$ and oxygen in $\mathrm{H_2O_2}$.

**Podatki:** the particles $\mathrm{H_2SO_4}$, $\mathrm{KMnO_4}$, $\mathrm{Cr_2O_7^{2-}}$, $\mathrm{NH_4^+}$, $\mathrm{H_2O_2}$; the usual oxidation numbers H $+1$, K $+1$, O $-2$ (except in peroxides)
**Iščemo:** the oxidation numbers of S, Mn, Cr, N, and of O in $\mathrm{H_2O_2}$

:::formula
Sum of the oxidation numbers of all atoms = charge of the particle.
:::

**Rešitev:**

1. $\mathrm{H_2SO_4}$: $2 \cdot (+1) + x + 4 \cdot (-2) = 0$, $x = +6$ (H has $+1$, O $-2$, the molecule is neutral).
2. $\mathrm{KMnO_4}$: $+1 + x + 4 \cdot (-2) = 0$, $x = +7$ (K is an alkali metal, so $+1$).
3. $\mathrm{Cr_2O_7^{2-}}$: $2x + 7 \cdot (-2) = -2$, $2x = 12$, $x = +6$ (the sum is equal to the charge of the ion, $-2$, not $0$).
4. $\mathrm{NH_4^+}$: $x + 4 \cdot (+1) = +1$, $x = -3$ (nitrogen is more electronegative than hydrogen, so it is negative).
5. $\mathrm{H_2O_2}$: $2 \cdot (+1) + 2x = 0$, $x = -1$ (peroxide).
6. Answer: S $+6$, Mn $+7$, Cr $+6$, N $-3$, O in hydrogen peroxide $-1$.

### Example 2

The iron in fortified breakfast cereal is determined by dissolving a sample in acid and titrating with permanganate. Balance the equation of the reaction in which the permanganate ion oxidises iron(II) ions in acidic solution: $\mathrm{MnO_4^- + Fe^{2+} \to Mn^{2+} + Fe^{3+}}$. Is the reaction spontaneous under standard conditions? $E^\circ(\mathrm{MnO_4^-/Mn^{2+}}) = +1.51\,\mathrm{V}$, $E^\circ(\mathrm{Fe^{3+}/Fe^{2+}}) = +0.77\,\mathrm{V}$.

**Podatki:** unbalanced equation $\mathrm{MnO_4^- + Fe^{2+} \to Mn^{2+} + Fe^{3+}}$, acidic medium, $E^\circ(\mathrm{MnO_4^-/Mn^{2+}}) = +1.51\,\mathrm{V}$, $E^\circ(\mathrm{Fe^{3+}/Fe^{2+}}) = +0.77\,\mathrm{V}$
**Iščemo:** the balanced equation and $E^\circ_\text{cell}$

:::formula
Half-reaction method (O with $\mathrm{H_2O}$, H with $\mathrm{H^+}$, charge with $\mathrm{e^-}$); $\quad E^\circ_\text{cell} = E^\circ_\text{cathode} - E^\circ_\text{anode}$
:::

**Rešitev:**

1. Oxidation: $\mathrm{Fe^{2+} \to Fe^{3+} + e^-}$ (the oxidation number of iron rises from $+2$ to $+3$, it loses one electron).
2. Reduction: $\mathrm{MnO_4^- \to Mn^{2+}}$. We balance oxygen with $4\,\mathrm{H_2O}$ on the right and hydrogen with $8\,\mathrm{H^+}$ on the left: $\mathrm{MnO_4^- + 8\,H^+ \to Mn^{2+} + 4\,H_2O}$. The charge is $+7$ on the left and $+2$ on the right, so we add $5\,\mathrm{e^-}$ to the left: $\mathrm{MnO_4^- + 8\,H^+ + 5\,e^- \to Mn^{2+} + 4\,H_2O}$.
3. We multiply the oxidation by $5$, so that as many electrons are lost as gained, and add: $\mathrm{MnO_4^- + 8\,H^+ + 5\,Fe^{2+} \to Mn^{2+} + 5\,Fe^{3+} + 4\,H_2O}$.
4. Check of the charge: left $-1 + 8 + 10 = +17$, right $+2 + 15 = +17$. Atoms: Mn $1$, Fe $5$, O $4$, H $8$ on both sides.
5. Voltage: the cathode is permanganate (reduction), the anode is iron: $E^\circ = 1.51 - 0.77 = 0.74\,\mathrm{V} > 0$.
6. Answer: $\mathrm{MnO_4^- + 8\,H^+ + 5\,Fe^{2+} \to Mn^{2+} + 5\,Fe^{3+} + 4\,H_2O}$; the reaction is spontaneous ($E^\circ = 0.74\,\mathrm{V}$), so we use it for the titration of iron.

### Example 3 (harder)

The Daniell cell $\mathrm{Zn\,|\,Zn^{2+}(0.010\,mol/L)\,||\,Cu^{2+}(1.0\,mol/L)\,|\,Cu}$ operates at $25\,^\circ\mathrm{C}$. Calculate the standard voltage, the standard reaction Gibbs energy, the voltage at the given concentrations and the equilibrium constant of the reaction $\mathrm{Zn + Cu^{2+} \rightleftharpoons Zn^{2+} + Cu}$. Then find the concentration to which you would have to dilute $\mathrm{Cu^{2+}}$ (with $[\mathrm{Zn^{2+}}]$ unchanged) for the voltage to drop to $1.00\,\mathrm{V}$. $E^\circ(\mathrm{Cu^{2+}/Cu}) = +0.34\,\mathrm{V}$, $E^\circ(\mathrm{Zn^{2+}/Zn}) = -0.76\,\mathrm{V}$, $F = 96\,485\,\mathrm{C/mol}$.

**Podatki:** $[\mathrm{Zn^{2+}}] = 0.010\,\mathrm{mol/L}$, $[\mathrm{Cu^{2+}}] = 1.0\,\mathrm{mol/L}$, $T = 298\,\mathrm{K}$, $E^\circ(\mathrm{Cu^{2+}/Cu}) = +0.34\,\mathrm{V}$, $E^\circ(\mathrm{Zn^{2+}/Zn}) = -0.76\,\mathrm{V}$, $F = 96\,485\,\mathrm{C/mol}$, $z = 2$, target voltage $E' = 1.00\,\mathrm{V}$
**Iščemo:** $E^\circ$, $\Delta_\mathrm{r}G^\circ$, $E$, $K$, and $[\mathrm{Cu^{2+}}]$ at $E' = 1.00\,\mathrm{V}$

:::formula
$E^\circ = E^\circ_\text{cathode} - E^\circ_\text{anode}$, $\quad \Delta_\mathrm{r}G^\circ = -zFE^\circ$, $\quad E = E^\circ - \dfrac{0.0592\,\mathrm{V}}{z}\log\dfrac{[\mathrm{Zn^{2+}}]}{[\mathrm{Cu^{2+}}]}$, $\quad \log K = \dfrac{zE^\circ}{0.0592\,\mathrm{V}}$
:::

**Rešitev:**

1. $E^\circ = 0.34 - (-0.76) = 1.10\,\mathrm{V}$ (copper has the higher potential, so it is the cathode).
2. $\Delta_\mathrm{r}G^\circ = -2 \cdot 96\,485\,\mathrm{C/mol} \cdot 1.10\,\mathrm{V} = -2.12 \cdot 10^5\,\mathrm{J/mol} = -212\,\mathrm{kJ/mol}$ ($1\,\mathrm{C \cdot V} = 1\,\mathrm{J}$).
3. Quotient: $Q = 0.010/1.0 = 0.010$, $\log Q = -2.00$ (solid metals are not included).
4. $E = 1.10\,\mathrm{V} - \dfrac{0.0592\,\mathrm{V}}{2} \cdot (-2.00) = 1.10 + 0.0592 = 1.16\,\mathrm{V}$.
5. At equilibrium $E = 0$ and $Q = K$: $\log K = 2 \cdot 1.10/0.0592 = 37.2$, $K \approx 1.5 \cdot 10^{37}$.
6. The reverse question: from the Nernst equation we express $\log Q = \dfrac{z(E^\circ - E')}{0.0592\,\mathrm{V}} = \dfrac{2 \cdot 0.10}{0.0592} = 3.38$, so $Q = 2.39 \cdot 10^3$.
7. $[\mathrm{Cu^{2+}}] = [\mathrm{Zn^{2+}}]/Q = 0.010/(2.39 \cdot 10^3)\,\mathrm{mol/L} \approx 4.2 \cdot 10^{-6}\,\mathrm{mol/L}$.
8. Answer: $E^\circ = 1.10\,\mathrm{V}$, $\Delta_\mathrm{r}G^\circ \approx -212\,\mathrm{kJ/mol}$, at the given concentrations $E \approx 1.16\,\mathrm{V}$ (less of the product $\mathrm{Zn^{2+}}$ increases the voltage), $K \approx 1.5 \cdot 10^{37}$: the reaction goes practically to completion. For the voltage to drop to $1.00\,\mathrm{V}$ (by only $0.16\,\mathrm{V}$), we must dilute $\mathrm{Cu^{2+}}$ to about $4.2 \cdot 10^{-6}\,\mathrm{mol/L}$: the voltage depends on the concentrations only logarithmically, so the cell gives an almost constant voltage until the $\mathrm{Cu^{2+}}$ ions have almost completely run out.

### Example 4: your turn

Cutlery is silver-plated in a solution of silver ions $\mathrm{Ag^+}$. A fork is the cathode, and a current of $0.500\,\mathrm{A}$ flows through the solution for $20.0\,\mathrm{min}$. How much silver is deposited on the fork? $M(\mathrm{Ag}) = 107.87\,\mathrm{g/mol}$, $F = 96\,485\,\mathrm{C/mol}$.

**Podatki:** $I = 0.500\,\mathrm{A}$, $t = 20.0\,\mathrm{min}$, $M(\mathrm{Ag}) = 107.87\,\mathrm{g/mol}$, $F = 96\,485\,\mathrm{C/mol}$, cathode reaction $\mathrm{Ag^+ + e^- \to Ag}$
**Iščemo:** the mass of silver deposited $m(\mathrm{Ag})$

:::formula
$Q = I\,t$, $\quad n(\mathrm{e^-}) = \dfrac{Q}{F}$, $\quad m = \dfrac{I\,t\,M}{z\,F}$
:::

**Rešitev:**

1. At the cathode: $\mathrm{Ag^+ + e^- \to Ag}$, so $z = 1$ (each ion gains one electron).
2. Time in seconds: $t = 20.0 \cdot 60 = 1200\,\mathrm{s}$, because an ampere is a coulomb per second.
3. Charge: $Q = It = 0.500\,\mathrm{A} \cdot 1200\,\mathrm{s} = 600\,\mathrm{C}$.
4. From the charge, calculate the amount of electrons and then the mass of silver yourself.

:::premisli
How much silver is deposited on the fork?
---
$n(\mathrm{e^-}) = 600/96\,485 = 0.006\,219\,\mathrm{mol}$, and since $z = 1$, this is also $n(\mathrm{Ag})$. Mass: $m = 0.006\,219 \cdot 107.87\,\mathrm{g} \approx 0.671\,\mathrm{g}$ of silver.
:::

## Pogoste napake

- **Multiplying $E^\circ$ by the coefficients.** For $\mathrm{Ag^+ + e^- \to Ag}$, $E^\circ = 0.80\,\mathrm{V}$ stays the same even if we multiply the half-reaction by $2$.
- **Swapping the anode and the cathode.** The anode is always the site of oxidation, the cathode the site of reduction. The sign of the terminal, however, is reversed between a galvanic cell and electrolysis.
- **The oxidant is oxidised.** No: the oxidant is **reduced** (it gains electrons). $\mathrm{MnO_4^-}$ is an oxidant because manganese is reduced from $+7$ to $+2$.
- **Unbalanced charge.** An equation with equal numbers of atoms but different charges on the two sides is not balanced. Always check the charge.
- **$\mathrm{H^+}$ in a basic solution.** In basic solution the final equation must not contain $\mathrm{H^+}$; replace it with $\mathrm{OH^-}$ and water.
- **The Nernst equation with the wrong $Q$.** $Q$ is written for the overall reaction (products in the numerator); solids and water do not go into it. With $\log$, do not forget to divide by $z$.
- **Time in minutes in Faraday's law.** In $m = ItM/(zF)$, $t$ is in seconds and $I$ in amperes.

## Povzetek

- Oxidation = loss of $\mathrm{e^-}$ (the oxidation number rises), reduction = gain of $\mathrm{e^-}$; the oxidant is reduced, the reductant is oxidised.
- Oxidation numbers: element $0$, O usually $-2$, H $+1$, F $-1$; sum = charge of the particle.
- Balancing: half-reactions, O with $\mathrm{H_2O}$, H with $\mathrm{H^+}$ (in basic solution then with $\mathrm{OH^-}$), charge with $\mathrm{e^-}$, equalise the electrons, check the charge.
- Galvanic cell: anode (oxidation, $-$), cathode (reduction, $+$), salt bridge; $E^\circ_\text{cell} = E^\circ_\text{cathode} - E^\circ_\text{anode}$.
- $\Delta_\mathrm{r}G^\circ = -zFE^\circ$; spontaneous for $E > 0$; $E = E^\circ - \tfrac{0.0592\,\mathrm{V}}{z}\log Q$; $\log K = zE^\circ/0.0592\,\mathrm{V}$.
- Electrolysis: $m = ItM/(zF)$, $F = 96\,485\,\mathrm{C/mol}$.

## Za izpit

You must be able to state:

- the definitions of oxidation, reduction, oxidant, reductant, oxidation number, anode and cathode;
- the definition of the standard electrode potential (standard hydrogen electrode, standard state) and $E^\circ_\text{cell} = E^\circ_\text{cathode} - E^\circ_\text{anode}$;
- the relation $\Delta_\mathrm{r}G = -zFE$ with its derivation from electrical work, the spontaneity theorem, and the proof of why we do not multiply $E^\circ$ by the coefficients;
- the Nernst equation with its derivation from $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$, and the relation $\log K = zE^\circ/0.0592\,\mathrm{V}$;
- Faraday's law with its conditions and derivation.

### Task 1

A galvanic cell consists of the half-cells $\mathrm{Pt\,|\,Fe^{3+}(0.10\,mol/L), Fe^{2+}(0.010\,mol/L)}$ and $\mathrm{Pt\,|\,MnO_4^-(0.010\,mol/L), Mn^{2+}(0.10\,mol/L)}$ at $\mathrm{pH} = 2.00$ and $25\,^\circ\mathrm{C}$. a) Write the cell reaction and calculate the voltage of the cell. b) Calculate the equilibrium constant. c) What is the voltage if the pH in the permanganate half-cell is raised to $4.00$ while the other concentrations stay the same? $E^\circ(\mathrm{MnO_4^-/Mn^{2+}}) = +1.51\,\mathrm{V}$, $E^\circ(\mathrm{Fe^{3+}/Fe^{2+}}) = +0.77\,\mathrm{V}$.

**Rešitev:**

1. Permanganate has the higher potential, so it is the cathode; the reaction (Example 2): $\mathrm{MnO_4^- + 8\,H^+ + 5\,Fe^{2+} \to Mn^{2+} + 5\,Fe^{3+} + 4\,H_2O}$, $z = 5$, $E^\circ = 1.51 - 0.77 = 0.74\,\mathrm{V}$.
2. $[\mathrm{H^+}] = 10^{-2.00}\,\mathrm{mol/L}$. Quotient: $Q = \dfrac{[\mathrm{Mn^{2+}}][\mathrm{Fe^{3+}}]^5}{[\mathrm{MnO_4^-}][\mathrm{H^+}]^8[\mathrm{Fe^{2+}}]^5} = \dfrac{0.10 \cdot 0.10^5}{0.010 \cdot (10^{-2})^8 \cdot 0.010^5} = 10^{22}$.
3. $E = 0.74\,\mathrm{V} - \dfrac{0.0592\,\mathrm{V}}{5} \cdot 22 = 0.74 - 0.260 = 0.48\,\mathrm{V}$.
4. Check by half-cells: $E_\text{cathode} = 1.51 - \dfrac{0.0592}{5}\log\dfrac{0.10}{0.010 \cdot 10^{-16}} = 1.51 - 0.201 = 1.309\,\mathrm{V}$, $E_\text{anode} = 0.77 - 0.0592\log\dfrac{0.010}{0.10} = 0.829\,\mathrm{V}$, difference $0.48\,\mathrm{V}$.
5. b) $\log K = \dfrac{5 \cdot 0.74}{0.0592} = 62.5$, $K \approx 3 \cdot 10^{62}$.
6. c) At $\mathrm{pH} = 4.00$, $[\mathrm{H^+}]^8$ is smaller by a factor of $10^{16}$, so $\log Q = 22 + 16 = 38$ and $E = 0.74 - \dfrac{0.0592}{5} \cdot 38 = 0.74 - 0.450 = 0.29\,\mathrm{V}$.
7. Answer: $E \approx 0.48\,\mathrm{V}$, $K \approx 3 \cdot 10^{62}$; at $\mathrm{pH} = 4.00$ the voltage drops to about $0.29\,\mathrm{V}$, which is why permanganate titrations are carried out in strongly acidic solution.

### Task 2

a) From $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$ derive the Nernst equation and show that $\log K = zE^\circ/0.0592\,\mathrm{V}$ at $25\,^\circ\mathrm{C}$. b) From $E^\circ(\mathrm{Cu^{2+}/Cu}) = +0.34\,\mathrm{V}$ and $E^\circ(\mathrm{Cu^+/Cu}) = +0.52\,\mathrm{V}$ calculate $E^\circ(\mathrm{Cu^{2+}/Cu^+})$. c) Discuss, with reasons, whether the ion $\mathrm{Cu^+}$ is stable in aqueous solution with respect to the disproportionation $\mathrm{2\,Cu^+ \rightleftharpoons Cu^{2+} + Cu}$, and calculate the equilibrium constant of this reaction.

**Rešitev:**

1. a) We substitute $\Delta_\mathrm{r}G = -zFE$ and $\Delta_\mathrm{r}G^\circ = -zFE^\circ$: $-zFE = -zFE^\circ + RT\ln Q$. We divide by $-zF$: $E = E^\circ - \dfrac{RT}{zF}\ln Q$.
2. With $\ln Q = \ln 10 \cdot \log Q$ and $\dfrac{RT\ln 10}{F} = \dfrac{8.314 \cdot 298.15 \cdot 2.303}{96\,485}\,\mathrm{V} = 0.0592\,\mathrm{V}$ we get $E = E^\circ - \dfrac{0.0592\,\mathrm{V}}{z}\log Q$.
3. At equilibrium $\Delta_\mathrm{r}G = 0$, so $E = 0$ and $Q = K$: $0 = E^\circ - \dfrac{0.0592\,\mathrm{V}}{z}\log K$, that is $\log K = zE^\circ/0.0592\,\mathrm{V}$.
4. b) We add Gibbs energies, not potentials: $\mathrm{Cu^{2+} + e^- \to Cu^+}$ is obtained as $(\mathrm{Cu^{2+} + 2\,e^- \to Cu})$ minus $(\mathrm{Cu^+ + e^- \to Cu})$, so $1 \cdot E^\circ = 2 \cdot 0.34 - 1 \cdot 0.52 = 0.16\,\mathrm{V}$.
5. c) In the disproportionation, $\mathrm{Cu^+}$ is at the same time the oxidant (couple $\mathrm{Cu^+/Cu}$, cathode) and the reductant (couple $\mathrm{Cu^{2+}/Cu^+}$, anode): $E^\circ = 0.52 - 0.16 = 0.36\,\mathrm{V} > 0$, $z = 1$.
6. $\log K = 0.36/0.0592 = 6.08$, $K = \dfrac{[\mathrm{Cu^{2+}}]}{[\mathrm{Cu^+}]^2} \approx 1.2 \cdot 10^6$.
7. Answer: $E^\circ(\mathrm{Cu^{2+}/Cu^+}) \approx 0.16\,\mathrm{V}$; $\mathrm{Cu^+}$ is not stable in water, because it disproportionates spontaneously ($K \approx 1.2 \cdot 10^6$). It is stable only in insoluble compounds or complexes ($\mathrm{CuCl}$, $\mathrm{Cu_2O}$), which greatly lower its concentration.

## Drugače: Na sliki

The Daniell cell:

:::risba skica
opis: The Daniell cell. On the left is a beaker with zinc sulfate solution and a zinc electrode: this is the anode, the negative terminal, where Zn → Zn²⁺ + 2e⁻ takes place and the zinc dissolves. On the right is a beaker with copper sulfate solution and a copper electrode: this is the cathode, the positive terminal, where Cu²⁺ + 2e⁻ → Cu takes place and copper is deposited. At the top the electrodes are connected by a wire with a voltmeter; the electrons flow along it from zinc to copper. The beakers are connected by a salt bridge, in which NO₃⁻ ions move towards the anode and K⁺ ions towards the cathode.
območje: 0; 0 .. 16; 13,5
pravokotnik: 1; 2,5 .. 7; 5,1 | modra
pravokotnik: 9; 2,5 .. 15; 5,1 | modra
črta: 1; 5,7 -> 1; 2,5 -> 7; 2,5 -> 7; 5,7
črta: 9; 5,7 -> 9; 2,5 -> 15; 2,5 -> 15; 5,7
pravokotnik: 2,2; 3,7 .. 3,2; 9 | siva polno
pravokotnik: 12,8; 3,7 .. 13,8; 9 | oranžna polno
črta: 2,7; 9 -> 2,7; 11 -> 13,3; 11 -> 13,3; 9
krog: 8; 11 | 0,8 | ozadje
napis: 8; 11 | V | sredina
puščica: 3,6; 12 -> 6,4; 12 | e⁻ | nad
puščica: 9,6; 12 -> 12,4; 12 | e⁻ | nad
napis: 3,5; 10,1 | Zn (−) | desno
napis: 3,5; 9,2 | anode | desno
napis: 12,5; 10,1 | Cu (+) | levo
napis: 12,5; 9,2 | cathode | levo
črta: 6; 4,3 -> 6; 7,6 -> 10; 7,6 -> 10; 4,3 | siva debelo
napis: 8; 8,2 | salt bridge | sredina
puščica: 7,8; 6,9 -> 6,3; 6,9 | NO₃⁻ | pod
puščica: 8,2; 6,9 -> 9,7; 6,9 | K⁺ | pod
napis: 3,9; 3,1 | Zn²⁺, SO₄²⁻ | sredina
napis: 12,1; 3,1 | Cu²⁺, SO₄²⁻ | sredina
napis: 4; 1,6 | Zn → Zn²⁺ + 2e⁻ | sredina
napis: 12; 1,6 | Cu²⁺ + 2e⁻ → Cu | sredina
napis: 4; 0,6 | zinc dissolves | sredina
napis: 12; 0,6 | copper is deposited | sredina
:::

The electrons flow along the wire from the anode to the cathode, while the ions in the salt bridge move so as to compensate for the charge: cations towards the cathode, anions towards the anode.

Picture the scale of electrode potentials as a vertical ladder: at the top are oxidants, which readily accept electrons ($\mathrm{MnO_4^-}$, $\mathrm{Cl_2}$), at the bottom are reductants, which readily give them up ($\mathrm{Zn}$). Spontaneously, electrons “fall” from a lower rung to a higher one; a larger height difference means a larger voltage.

## Drugače: Uporaba v stroki

**Corrosion protection.** Iron oxidises in moist air ($E^\circ(\mathrm{Fe^{2+}/Fe}) = -0.44\,\mathrm{V}$, while oxygen has $+1.23\,\mathrm{V}$). In **galvanising**, if the coating is damaged, it is the zinc ($-0.76\,\mathrm{V}$) that dissolves, while the iron stays protected. Ships and pipelines are protected with **sacrificial anodes** of magnesium or zinc, or by cathodic protection with an external voltage source.

**Industrial electrolysis.** Aluminium is produced by electrolysis of a melt of alumina in cryolite ($z = 3$, the Hall-Héroult process). For $1\,\mathrm{kg}$ of aluminium, $Q = mzF/M \approx 1.07 \cdot 10^7\,\mathrm{C}$ is needed; at a cell voltage of about $4\,\mathrm{V}$ this is about $12\,\mathrm{kWh}$, so the price of electricity is decisive. Electroplating uses Faraday's law to set the thickness of coatings.

**Analysis.** Permanganate titration and iodometry are redox titrations (Example 2). The glass electrode of a pH meter measures a potential that, by the Nernst equation, changes by about $59\,\mathrm{mV}$ per pH unit; ion-selective electrodes work in a similar way.

**Energy and biochemistry.** Galvanic cells for storing energy: the alkaline battery about $1.5\,\mathrm{V}$, the lead-acid battery about $2\,\mathrm{V}$ per cell, the lithium-ion battery about $3.7\,\mathrm{V}$; charging is electrolysis. In the respiratory chain electrons pass from NADH ($E^{\circ\prime} \approx -0.32\,\mathrm{V}$) to oxygen ($E^{\circ\prime} \approx +0.82\,\mathrm{V}$ at $\mathrm{pH} = 7$), which corresponds to $\Delta G^{\circ\prime} = -2F \cdot 1.14\,\mathrm{V} \approx -220\,\mathrm{kJ/mol}$.

## Drugače: Korak za korakom s številkami

A metal object is copper-plated in a solution of $\mathrm{CuSO_4}$ with a current of $I = 2.00\,\mathrm{A}$ flowing for $30.0\,\mathrm{min}$. How much copper is deposited at the cathode? $M(\mathrm{Cu}) = 63.55\,\mathrm{g/mol}$, $F = 96\,485\,\mathrm{C/mol}$.

1. **Half-reaction at the cathode:** $\mathrm{Cu^{2+} + 2\,e^- \to Cu}$, so $z = 2$.
2. **Time in seconds:** $t = 30.0 \cdot 60 = 1800\,\mathrm{s}$.
3. **Charge:** $Q = It = 2.00\,\mathrm{A} \cdot 1800\,\mathrm{s} = 3600\,\mathrm{C}$.
4. **Amount of electrons:** $n(\mathrm{e^-}) = Q/F = 3600/96\,485 = 0.037\,31\,\mathrm{mol}$.
5. **Amount of copper:** $n(\mathrm{Cu}) = n(\mathrm{e^-})/2 = 0.018\,66\,\mathrm{mol}$.
6. **Mass:** $m = 0.018\,66 \cdot 63.55\,\mathrm{g} \approx 1.19\,\mathrm{g}$.
7. **Check with the equation:** $m = \dfrac{ItM}{zF} = \dfrac{2.00 \cdot 1800 \cdot 63.55}{2 \cdot 96\,485}\,\mathrm{g} = 1.19\,\mathrm{g}$.

## Drugače: Bolj natančno

**A more accurate factor.** $RT\ln 10/F$ at $298.15\,\mathrm{K}$ is equal to $0.059\,16\,\mathrm{V}$; at $37\,^\circ\mathrm{C}$ it is about $0.0615\,\mathrm{V}$, which physiological measurements take into account.

**Combining half-reactions.** An example for section 6 (we add the Gibbs energies): from $\mathrm{Fe^{3+} + e^- \to Fe^{2+}}$ ($+0.77\,\mathrm{V}$) and $\mathrm{Fe^{2+} + 2\,e^- \to Fe}$ ($-0.44\,\mathrm{V}$) we obtain for $\mathrm{Fe^{3+} + 3\,e^- \to Fe}$:

$$E^\circ = \frac{1 \cdot 0.77 + 2 \cdot (-0.44)}{3}\,\mathrm{V} = -0.037\,\mathrm{V} \approx -0.04\,\mathrm{V}.$$

**Effect of pH.** For half-reactions with $\mathrm{H^+}$, the potential depends on pH. For permanganate $E = E^\circ - \dfrac{0.0592}{5}\log\dfrac{[\mathrm{Mn^{2+}}]}{[\mathrm{MnO_4^-}][\mathrm{H^+}]^8}$, so the potential decreases by $8 \cdot 0.0592/5 \approx 0.095\,\mathrm{V}$ per pH unit. That is why permanganate is a much stronger oxidant in acidic solution, where it is reduced to $\mathrm{Mn^{2+}}$, whereas in neutral or basic solution it is reduced only to $\mathrm{MnO_2}$. For this reason biochemistry uses the potentials $E^{\circ\prime}$ at $\mathrm{pH} = 7$.

**Overpotential and kinetics.** Thermodynamics tells us whether a reaction can take place, but not how fast. In the electrolysis of water, $1.23\,\mathrm{V}$ is needed in theory, but more in practice, because electron transfer at the electrode needs activation energy (**overpotential**). That is why, in the electrolysis of an aqueous solution of $\mathrm{NaCl}$, chlorine is evolved at the anode even though oxygen has a lower potential, and at a mercury cathode sodium is deposited instead of hydrogen.

## Preveri se

? What is the oxidation number of sulfur in sodium thiosulfate $\mathrm{Na_2S_2O_3}$?
+ $+2$
- $+4$
~ You get this if you calculate as though there were only one sulfur atom in the formula: $2 + x - 6 = 0$. In $\mathrm{Na_2S_2O_3}$ there are two, so $2x = 4$.
- $+6$
~ Sulfur has $+6$ in sulfate $\mathrm{SO_4^{2-}}$. Thiosulfate is similar, but it has two sulfur atoms and only three oxygens, so the average oxidation number is lower.
> $2 \cdot (+1) + 2x + 3 \cdot (-2) = 0$, so $2x = 4$ and $x = +2$ (the average oxidation number of the two sulfur atoms).

? At which electrode of a galvanic cell does oxidation take place?
+ at the anode
- at the cathode
~ The concepts are swapped: at the cathode particles accept electrons, which is reduction. It may be confusing that the cathode is the positive terminal in a galvanic cell.
- in the salt bridge
~ The salt bridge completes the circuit, but in it ions only move and keep the solutions neutral; no electrons are transferred there.
> Oxidation always takes place at the anode, reduction at the cathode.

? What is the standard voltage of a cell made from a silver electrode ($E^\circ = +0.80\,\mathrm{V}$) and a zinc electrode ($E^\circ = -0.76\,\mathrm{V}$)?
- $0.04\,\mathrm{V}$
~ You added the potentials, $0.80 + (-0.76)$. The voltage is the difference cathode minus anode, so the minus of zinc turns into a plus.
+ $1.56\,\mathrm{V}$
- $2.36\,\mathrm{V}$
~ You multiplied the potential of silver by $2$, because the equation contains $2\,\mathrm{Ag^+}$. $E^\circ$ is an intensive quantity and is not multiplied by the coefficient.
> $E^\circ = E^\circ_\text{cathode} - E^\circ_\text{anode} = 0.80 - (-0.76) = 1.56\,\mathrm{V}$.

? Which of the particles listed is the strongest oxidant (see the table of potentials)?
- $\mathrm{Zn^{2+}}$
~ Zinc is indeed very reactive, but as a reductant (the metal $\mathrm{Zn}$). Its ion has the lowest potential ($-0.76\,\mathrm{V}$) and is the poorest at accepting electrons.
- $\mathrm{Cu^{2+}}$
~ $\mathrm{Cu^{2+}}$ is an oxidant (it oxidises zinc), but with a potential of only $+0.34\,\mathrm{V}$; permanganate is considerably higher on the scale.
+ $\mathrm{MnO_4^-}$ in acidic solution
> A stronger oxidant has a larger standard reduction potential: $\mathrm{MnO_4^-}$ $+1.51\,\mathrm{V}$, $\mathrm{Cu^{2+}}$ $+0.34\,\mathrm{V}$, $\mathrm{Zn^{2+}}$ $-0.76\,\mathrm{V}$.

? You place a tarnished silver spoon (a coating of $\mathrm{Ag_2S}$) on aluminium foil in hot water with washing soda, and within a few minutes it shines again. Why?
- The hot water with soda dissolves the black coating and rinses it off.
~ $\mathrm{Ag_2S}$ is insoluble in water, and without the foil the coating stays. The silver is not rinsed off but returns to the spoon as metal.
+ Aluminium gives up electrons, and the silver ions in the coating are reduced back to metallic silver.
- Silver gives electrons to the aluminium and is cleaned in this way.
~ The direction is reversed: the silver in the coating is already oxidised ($\mathrm{Ag^+}$). To become a metal again it must accept electrons, not give them up.
> Aluminium has a very low potential ($E^\circ(\mathrm{Al^{3+}/Al}) = -1.66\,\mathrm{V}$) and is a strong reductant, while $\mathrm{Ag^+}$ ($+0.80\,\mathrm{V}$) readily accepts electrons. The spoon and the foil in the soda solution form a small galvanic cell.

:::simboli
E | electrode potential or cell voltage | E = E^\circ - \frac{RT}{zF}\ln Q | V | E°: standard; E°(cell) = E°(cathode) − E°(anode)
\Delta_\mathrm{r} | change in a reaction (reaction quantity) | | | ΔᵣG: reaction Gibbs energy
G | Gibbs energy | | kJ/mol | ΔᵣG° = −zFE°; spontaneous when it is negative
z | number of electrons transferred | | – | in electrolysis: electrons per ion
F | Faraday constant | | C/mol | 96 485 C/mol
R | universal gas constant | | J/(mol K)
T | absolute temperature | | K
Q | reaction quotient | | – | in Q = I t, Q is the charge in C
K | equilibrium constant | | – | at equilibrium E = 0 and Q = K
m | mass of the substance deposited | m = \frac{I\,t\,M}{z\,F} | g
I | electric current | | A
t | electrolysis time | | s
M | molar mass of the substance deposited | | g/mol
n | amount of electrons | n(\mathrm{e^-}) = \frac{I\,t}{F} | mol
:::
