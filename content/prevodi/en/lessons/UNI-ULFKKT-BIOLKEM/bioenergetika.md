---
izvirnik: 01af5756539c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A volunteer lies in a magnet and squeezes the handle of a dynamometer for two minutes. Meanwhile a spectrometer uses phosphorus nuclear magnetic resonance to measure how much of each phosphate compound is in the forearm muscle. A typical result (creatine is calculated from its constant sum with phosphocreatine):

| Compound [mmol/L] | at rest | after exertion |
|---|---|---|
| ATP | $8.2$ | $8.2$ |
| phosphocreatine | $33$ | $17$ |
| creatine | $9$ | $25$ |
| phosphate $\mathrm{P_i}$ | $4$ | $20$ |

The muscle was consuming ATP all the time, yet its concentration did not move. What disappeared was phosphocreatine, which contraction does not consume directly. Enzyme kinetics tells us *how fast* an enzyme works. It does not tell us *in which direction* a reaction runs and why one compound is sacrificed for another.

To answer this we need to keep accounts of the energy in the cell. The same accounts are used by those who assess the age of stored blood, measure sugar in grape must, monitor racehorses or run a wastewater treatment plant. At the end of the worked examples we return to the muscle.

## Razlaga

**1. Which way does the reaction run?** The enzyme phosphoglucomutase links two sugar phosphates: glucose 1-phosphate ⇌ glucose 6-phosphate. Into three test tubes we put the same enzyme and different initial ratios $Q$ = [glucose 6-phosphate]/[glucose 1-phosphate].

| Initial $Q$ | What we observe | Direction |
|---|---|---|
| $1$ | glucose 1-phosphate disappears | right |
| $19$ | nothing changes | equilibrium |
| $100$ | glucose 1-phosphate is formed | left |

The enzyme is the same everywhere, but the direction is not. In all three test tubes the ratio finally stops at $19$. The reaction therefore always runs towards the **equilibrium constant** $K' = 19$: to the right if $Q < K'$, and to the left if $Q > K'$.

**2. The pattern gets a name.** We express the distance from equilibrium as energy.

**Definition.** The **change in Gibbs free energy** $\Delta G$ is the change in free energy per mole of conversion at given concentrations. At constant temperature and pressure $-\Delta G$ is the maximum useful work that the reaction can do (work due to the change in volume is not counted).

**Theorem (direction of a reaction).** At constant temperature and pressure and without any work supplied, a reaction runs spontaneously in the direction in which $\Delta G < 0$. At $\Delta G = 0$ it is at equilibrium, at $\Delta G > 0$ it runs in the opposite direction. We have
$$\Delta G = \Delta G^{\circ\prime} + RT\ln Q$$

A reaction with $\Delta G < 0$ is called **exergonic**, one with $\Delta G > 0$ **endergonic**.

**Definition.** The **biochemical standard change in free energy** $\Delta G^{\circ\prime}$ applies when all solutes are at a concentration of $1\,\mathrm{mol/L}$, gases at a pressure of $1\,\mathrm{bar}$, and the pH is $7$. The activities of water and of $\mathrm{H^+}$ ions (at pH $7$) are already included in $\Delta G^{\circ\prime}$, so we do not write them in $Q$. Concentrations in $Q$ are always inserted in $\mathrm{mol/L}$. The values in tables are usually for $25\,^\circ\mathrm{C}$.

**Derivation.** At equilibrium $\Delta G = 0$ and $Q = K'$. Therefore $0 = \Delta G^{\circ\prime} + RT\ln K'$, or
$$\Delta G^{\circ\prime} = -RT\ln K'$$

For our example at $298\,\mathrm{K}$, $RT = 2.478\,\mathrm{kJ/mol}$ and
$$\Delta G^{\circ\prime} = -2.478 \cdot \ln 19 \approx -7.3\,\mathrm{kJ/mol}.$$
At $Q = 1$, $\Delta G = -7.3$; at $Q = 19$ it is $0$, and at $Q = 100$ it is $+4.1\,\mathrm{kJ/mol}$. The sign agrees with the table.

:::risba graf
opis: Graph of ΔG in kJ/mol against the decimal logarithm of the ratio Q at 298 K. The straight line has a gradient of 5.7 kJ/mol per decade and the value {d} kJ/mol at Q = 1. It crosses the horizontal axis at log Q = {-d/5,7:.2}; this is the equilibrium. In the app a slider changes the standard value.
x: -4 .. 6 | 2 | log Q
y: -40 .. 40 | 10 | ΔG [kJ/mol]
drsnik: d | -15 .. 5 | 0,1 | -7,3 | standard change in free energy in kJ/mol
f: d + 5,7*x
točka: 0; d | Q = 1 | pod desno
točka: -d/5,7; 0 | equilibrium | nad levo
podnapis: To the left of equilibrium the reaction runs forwards, to the right of it backwards.
:::

Every tenfold change in $Q$ shifts $\Delta G$ by $5.7\,\mathrm{kJ/mol}$ (at $37\,^\circ\mathrm{C}$ by $5.9$). By means of concentrations the cell can therefore reverse a reaction with a moderately positive $\Delta G^{\circ\prime}$.

The enzyme changes nothing in this picture. It lowers the activation energy in both directions, so equilibrium is established sooner, but at the same $K'$.

:::premisli
A reaction has $\Delta G^{\circ\prime} = +5\,\mathrm{kJ/mol}$, yet it still runs forwards in the cell. How is this possible if nobody supplies energy?
---
The next enzyme in the pathway consumes the product as it is formed, so $Q$ is small and $RT\ln Q$ sufficiently negative. At $37\,^\circ\mathrm{C}$ it is already enough for there to be ten times less product than substrate: $5 - 5.9 < 0$. The direction is determined by $\Delta G$, not $\Delta G^{\circ\prime}$.
:::

**3. ATP.** **Adenosine 5'-triphosphate** (ATP) is made up of adenine, ribose and three phosphate groups. Between the phosphate groups there are two phosphoanhydride bonds. In hydrolysis the terminal group is split off:
$$\mathrm{ATP + H_2O \to ADP + P_i}$$
with $\Delta G^{\circ\prime} = -30.5\,\mathrm{kJ/mol}$. Two can also be split off at once: AMP and pyrophosphate ($\mathrm{PP_i}$) are formed, $\Delta G^{\circ\prime} = -45.6\,\mathrm{kJ/mol}$.

Where does the energy come from? Not from breaking the bond, since that always *consumes* energy. The products are more stable than the reactants, for three reasons:

- the negative charges in ATP (at pH $7$ there are between three and four of them) repel each other, and after hydrolysis they move apart;
- free phosphate is more resonance-stabilised than bound phosphate;
- ADP and $\mathrm{P_i}$ are better hydrated.

Even so, ATP in water does not simply decompose by itself, because the activation energy is large. That is why it is useful: it gives up its energy only when an enzyme allows it.

**4. The phosphate ladder.** Let us compare several phosphorylated compounds. The height of a bar is the energy released on hydrolysis under standard conditions. We call it the **phosphoryl group transfer potential**.

:::risba stolpci
opis: Bars of the standard free energy of hydrolysis released, in kJ/mol. Phosphoenolpyruvate (PEP) 61.9; 1,3-bisphosphoglycerate (BPG) 49.4; phosphocreatine (PCr) 43.1; ATP 30.5; glucose 1-phosphate (G1P) 20.9; glucose 6-phosphate (G6P) 13.8.
stolpec: PEP | 61,9
stolpec: BPG | 49,4
stolpec: PCr | 43,1
stolpec: ATP | 30,5
stolpec: G1P | 20,9
stolpec: G6P | 13,8
os: −ΔG°′ [kJ/mol]
korak: 10
podnapis: PEP phosphoenolpyruvate, BPG 1,3-bisphosphoglycerate, PCr phosphocreatine, G1P and G6P glucose phosphates
:::

Under standard conditions phosphate passes from a higher bar to a lower one. ATP is in the middle, and that is precisely its advantage. Compounds above it give phosphate to ADP, and ATP gives it to the compounds below it. The highest compound could only give, the lowest only accept.

**5. ATP in the cell.** Standard conditions are far from the cell. In a red blood cell $[\mathrm{ATP}] = 2.25$, $[\mathrm{ADP}] = 0.25$ and $[\mathrm{P_i}] = 1.65\,\mathrm{mmol/L}$. The ratio
$$Q = \frac{[\mathrm{ADP}][\mathrm{P_i}]}{[\mathrm{ATP}]}$$
is therefore about $1.8 \cdot 10^{-4}$, while the equilibrium constant of hydrolysis is $K' \approx 2.2 \cdot 10^{5}$. The cell keeps ATP approximately nine orders of magnitude away from equilibrium. The $\Delta G$ of hydrolysis in it is about $-50$ to $-60\,\mathrm{kJ/mol}$, almost twice as much as under standard conditions. ATP is therefore not “full of energy” in itself: it is the distance from equilibrium that makes the work possible.

**6. Coupled reactions.** Let us check three enzymatic reactions and compare the measured $\Delta G^{\circ\prime}$ with the table of hydrolyses.

| Overall reaction | Partial values | Measured |
|---|---|---|
| glucose + ATP → G6P + ADP | $+13.8$; $-30.5$ | $-16.7$ |
| PEP + ADP → pyruvate + ATP | $-61.9$; $+30.5$ | $-31.4$ |
| phosphocreatine + ADP → creatine + ATP | $-43.1$; $+30.5$ | $-12.6$ |

The measured value is the sum of the partial values each time. This is no coincidence.

**Theorem (additivity).** If reaction 3 is the sum of reactions 1 and 2, which take place at the same temperature, then
$$\Delta G^{\circ\prime}_3 = \Delta G^{\circ\prime}_1 + \Delta G^{\circ\prime}_2$$
$$K'_3 = K'_1 \cdot K'_2$$
The actual values of $\Delta G$ add up in the same way.

**Proof.** Gibbs free energy is a state function: its change depends only on the initial and final states, not on the path. Conversion 3 can be carried out via conversions 1 and 2, so the changes add up. We insert $\Delta G^{\circ\prime} = -RT\ln K'$ and divide by $-RT$: $\ln K'_3 = \ln K'_1 + \ln K'_2 = \ln(K'_1 K'_2)$. Hence $K'_3 = K'_1 K'_2$. ∎

**Definition.** Two reactions are **coupled** if they are linked by a common intermediate or the same enzymatic mechanism, so that one cannot take place without the other.

The theorem tells us how much energy is available, the definition when we can actually use it. Hexokinase transfers phosphate *directly* from ATP to glucose.

:::premisli
To a solution of glucose and phosphate we add ATP and an enzyme that only hydrolyses ATP to ADP and $\mathrm{P_i}$. There is no hexokinase. Will glucose 6-phosphate be formed, given that the sum of the two $\Delta G^{\circ\prime}$ values is negative?
---
Not in a measurable amount. The sum applies to the overall reaction, but there is no such reaction here, because nothing carries out the transfer of phosphate to glucose. ATP is broken down and the solution warms up. The energy is used only if hydrolysis is built into the mechanism.
:::

How much work a coupled reaction can do depends on all three concentrations in $Q$. In muscle the calcium pump uses the energy of one ATP to transfer two $\mathrm{Ca^{2+}}$ ions from the cytosol into a membrane store, and for this in a relaxed muscle ($0.1\,\mathrm{\mu mol/L}$ in the cytosol, $1\,\mathrm{mmol/L}$ in the store) it needs at least $47.5\,\mathrm{kJ/mol}$. Change the concentrations and observe what stops it: a lack of ATP or the proximity of equilibrium. The sketch shows only whether there is enough energy, not how fast the pump works.

:::skica atp-razmerje/crpalka
opis: Interactive sketch of the calcium pump in muscle at 37 °C. The student changes the concentrations of ATP, ADP and phosphate. At the start they are 10, 0.02 and 5 mmol/L, ATP provides 60.2 kJ/mol, the pump needs 47.5 of them and works. If there is ten times less ATP, it provides 54.2 kJ/mol and the pump still works. Under standard conditions, when everything is at 1 mol/L, ATP provides only 30.5 kJ/mol and the pump stands still.
:::

Sometimes a pathway is driven to its goal by the removal of pyrophosphate. The enzyme pyrophosphatase splits it into $2\,\mathrm{P_i}$ ($\Delta G^{\circ\prime} \approx -19\,\mathrm{kJ/mol}$) and thereby pulls the preceding reaction forwards. This is how the cell activates fatty acids and builds nucleic acids.

**7. The second flow of energy: electrons.** When food is oxidised, the electrons are accepted by carriers, mainly **NAD⁺**, which turns into NADH. NADH absorbs light at $340\,\mathrm{nm}$, whereas NAD⁺ does not, so the transfer can be seen with a spectrophotometer. At pH $7$ we mix equal amounts:

- NADH and pyruvate (with an enzyme): the absorbance falls, lactate is formed;
- NAD⁺ and lactate (with the same enzyme): the absorbance hardly changes;
- NADH and oxygen (with the respiratory chain): the absorbance falls practically to zero.

Electrons readily pass from NADH to pyruvate, but not back. Each pair of an oxidised and a reduced form therefore has its own “desire” for electrons.

**Definition.** The **standard reduction potential** $E^{\circ\prime}$ of a couple is the potential of a half-cell with this couple against the standard hydrogen electrode, at pH $7$ and equal standard concentrations of the oxidised and reduced forms. A more positive $E^{\circ\prime}$ means a stronger tendency to accept electrons.

:::risba skica
opis: Vertical ladder of standard reduction potentials at pH 7, with the most negative at the top. From top to bottom: hydrogen ions and hydrogen −0.41 V; NAD⁺ and NADH −0.32 V; sulfate and sulfide −0.22 V; pyruvate and lactate −0.19 V; ubiquinone +0.05 V; cytochrome c +0.25 V; nitrate and nitrite +0.42 V; oxygen and water +0.82 V. An arrow shows that electrons flow downwards, from negative to positive.
območje: 0; 0 .. 330; 232
črta: 165; 8 -> 165; 214 | siva
točka: 165; 202 | H^+/H_2 −0,41 | levo
točka: 165; 188 | NAD^+/NADH −0.32 | desno
točka: 165; 173 | SO_4/HS^- −0.22 | levo
točka: 165; 167 | pyruvate/lactate −0.19 | desno
točka: 165; 133 | ubiquinone +0.05 | levo
točka: 165; 102 | cytochrome c +0.25 | desno
točka: 165; 77 | nitrate/nitrite +0.42 | levo
točka: 165; 18 | O_2/H_2O +0,82 | desno
puščica: 25; 150 -> 25; 40 | | | oranžna
napis: 32; 28 | electrons
napis: 165; 224 | potential [V]
:::

**Rule.** Under standard conditions electrons flow from the couple with the more negative $E^{\circ\prime}$ to the couple with the more positive one. A drop of $\Delta E^{\circ\prime}$ releases the energy
$$\Delta G^{\circ\prime} = -zF\,\Delta E^{\circ\prime}$$
$$\Delta E^{\circ\prime} = E^{\circ\prime}_\text{acceptor} - E^{\circ\prime}_\text{donor}$$
where $z$ is the number of electrons transferred and $F = 96\,485\,\mathrm{C/mol} = 96.5\,\mathrm{kJ/(mol\,V)}$ is the Faraday constant. The value of $E^{\circ\prime}$ for both couples is taken from a table of reductions, and neither of them is multiplied by the coefficients.

**Derivation.** The electrical work in transferring a charge $q$ across a voltage $\Delta E$ is $q\,\Delta E$. One mole of conversion transfers $z$ moles of electrons, i.e. a charge of magnitude $zF$. The maximum useful work equals $-\Delta G$, so $-\Delta G = zF\,\Delta E$.

**8. Potential in the cell.** Here too the actual concentrations are decisive. We insert $\Delta G = -zF\,\Delta E$ into $\Delta G = \Delta G^{\circ\prime} + RT\ln Q$ and for an individual couple obtain the **Nernst equation**:
$$E = E^{\circ\prime} + \frac{RT}{zF}\ln\frac{[\mathrm{oks}]}{[\mathrm{red}]}$$

At $z = 2$ and $298\,\mathrm{K}$ a tenfold change in the ratio shifts the potential by $0.030\,\mathrm{V}$.

The cell makes use of this. NADH and NADPH differ by only one phosphate group and have almost the same $E^{\circ\prime}$ ($-0.32\,\mathrm{V}$). The $\mathrm{NAD^+/NADH}$ couple in the cytosol is predominantly oxidised, so it *accepts* electrons from food. The $\mathrm{NADP^+/NADPH}$ couple is predominantly reduced. At a ratio of $1 : 100$ its potential is $-0.32 - 2 \cdot 0.030 = -0.38\,\mathrm{V}$, so it *gives* electrons for synthesis. A single couple could not do both at once.

**9. The two flows meet.** The oxidation of NADH by oxygen releases about $219\,\mathrm{kJ/mol}$, while the synthesis of ATP in the cell requires about $50$. The cell divides one large drop into several smaller ones and couples them to ATP synthesis. How it does this is the subject of metabolism.

## Rešeni primeri

### Example 1: a bag of blood in a transfusion centre

A laboratory is checking a red blood cell concentrate for transfusion. In a fresh bag the cells contain $2.25\,\mathrm{mmol/L}$ ATP, $0.25\,\mathrm{mmol/L}$ ADP and $1.65\,\mathrm{mmol/L}$ phosphate. After five weeks of cold storage the measured values are $0.90$; $0.40$ and $6.0\,\mathrm{mmol/L}$. How much energy does a mole of ATP provide in one bag and how much in the other when the cells are warmed to body temperature? Assume that the concentrations do not yet change during warming and that these are the free forms, not bound to proteins.

**Podatki:** fresh: $2.25$; $0.25$; $1.65\,\mathrm{mmol/L}$; old: $0.90$; $0.40$; $6.0\,\mathrm{mmol/L}$ (ATP; ADP; $\mathrm{P_i}$); $\Delta G^{\circ\prime} = -30.5\,\mathrm{kJ/mol}$ (taken to apply at $37\,^\circ\mathrm{C}$ as well); $T = 310\,\mathrm{K}$, $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** the $\Delta G$ of hydrolysis in both bags

:::formula
$\Delta G = \Delta G^{\circ\prime} + RT\ln\dfrac{[\mathrm{ADP}][\mathrm{P_i}]}{[\mathrm{ATP}]}$, concentrations in $\mathrm{mol/L}$
:::

**Rešitev:**

1. Calculation:
   $$RT = 8.314 \cdot 310\,\mathrm{J/mol} \approx 2.577\,\mathrm{kJ/mol},$$
   we convert joules because $\Delta G^{\circ\prime}$ is in kilojoules.
2. Fresh:
   $$Q = \dfrac{0.25 \cdot 10^{-3} \cdot 1.65 \cdot 10^{-3}}{2.25 \cdot 10^{-3}} \approx 1.83 \cdot 10^{-4}.$$
   There are two concentrations in the numerator, so the factor $10^{-3}$ does not cancel completely.
3. $\ln Q \approx -8.60$, so
   $$\Delta G = -30.5 + 2.577 \cdot (-8.60) \approx -52.7\,\mathrm{kJ/mol}.$$
4. Old: $Q \approx 2.67 \cdot 10^{-3}$, $\ln Q \approx -5.93$, so
   $$\Delta G = -30.5 + 2.577 \cdot (-5.93) \approx -45.8\,\mathrm{kJ/mol}.$$
5. Answer: a mole of ATP provides $52.7\,\mathrm{kJ}$ in the fresh bag and $45.8\,\mathrm{kJ}$ in the old one. In the old bag there is less ATP *and* each one is worth less, so the pumps in the membrane have a smaller energy reserve for maintaining the ion gradients.

### Example 2: glucose in grape must

A winemaker sends must to a food laboratory. Glucose is determined enzymatically: hexokinase converts it into glucose 6-phosphate (G6P), a second enzyme oxidises G6P, and this produces NADH, which is measured at $340\,\mathrm{nm}$. The diluted sample contains $0.050\,\mathrm{mmol/L}$ glucose, the reagent $1.00\,\mathrm{mmol/L}$ ATP. (a) Why does the reagent contain ATP and not simply phosphate at a concentration of $1\,\mathrm{mmol/L}$? (b) What fraction of the glucose remains unconverted already after the first step?

**Podatki:** glucose + $\mathrm{P_i}$ → G6P: $+13.8\,\mathrm{kJ/mol}$; hydrolysis of ATP: $-30.5\,\mathrm{kJ/mol}$; $T = 298\,\mathrm{K}$, $RT = 2.478\,\mathrm{kJ/mol}$; $[\mathrm{P_i}] = 1.0 \cdot 10^{-3}\,\mathrm{mol/L}$; glucose $0.050$, ATP $1.00\,\mathrm{mmol/L}$
**Iščemo:** the equilibrium ratio [G6P]/[glucose] with phosphate; the remaining fraction of glucose with ATP

:::formula
$\Delta G^{\circ\prime}_3 = \Delta G^{\circ\prime}_1 + \Delta G^{\circ\prime}_2$, $\quad K' = e^{-\Delta G^{\circ\prime}/(RT)}$
:::

**Rešitev:**

1. With phosphate: $K'_1 = e^{-13.8/2.478} \approx 3.8 \cdot 10^{-3}$.
2. The ratio is
   $$K'_1 \cdot [\mathrm{P_i}] = 3.8 \cdot 10^{-3} \cdot 1.0 \cdot 10^{-3} = 3.8 \cdot 10^{-6}.$$
   Only four molecules in a million are converted, so the second enzyme would have almost no substrate.
3. With ATP:
   $$\Delta G^{\circ\prime}_3 = 13.8 - 30.5 = -16.7\,\mathrm{kJ/mol}$$
   and $K'_3 = e^{16.7/2.478} \approx 845$.
4. Because $K'_3$ is large, we assume that almost all the glucose reacts: G6P and ADP $0.050$ each, ATP $0.95\,\mathrm{mmol/L}$.
5. Remaining glucose:
   $$\dfrac{[\mathrm{G6P}][\mathrm{ADP}]}{K'_3[\mathrm{ATP}]} = \dfrac{0.050 \cdot 0.050}{845 \cdot 0.95} \approx 3.1 \cdot 10^{-6}\,\mathrm{mmol/L}.$$
   The assumption was justified.
6. Fraction:
   $$\dfrac{3.1 \cdot 10^{-6}}{0.050} = 6.2 \cdot 10^{-5},$$
   i.e. $0.006\,\%$.
7. Answer: without ATP glucose practically does not react; with it only about $0.006\,\%$ remains. The second enzyme also removes G6P as it is formed, so the NADH produced reliably shows how much glucose was in the must.

### Example 3: a horse after a race

A vet measures the lactate/pyruvate ratio in the muscle of a racehorse: $10$ at rest, $50$ immediately after running. Lactate dehydrogenase in the cytosol keeps the reaction

$$\mathrm{pyruvate + NADH + H^+ \rightleftharpoons lactate + NAD^+}$$

close to equilibrium. (a) Calculate $\Delta G^{\circ\prime}$ and $K'$. (b) Estimate the ratio of free $\mathrm{NAD^+/NADH}$ in the cytosol before and after running. (c) What is the potential of the $\mathrm{NAD^+/NADH}$ couple in both cases and what does this tell us?

**Podatki:** $E^{\circ\prime}(\text{pyruvate/lactate}) = -0.19\,\mathrm{V}$, $E^{\circ\prime}(\mathrm{NAD^+/NADH}) = -0.32\,\mathrm{V}$, $z = 2$, $F = 96.485\,\mathrm{kJ/(mol\,V)}$, $T = 298\,\mathrm{K}$, $RT = 2.478\,\mathrm{kJ/mol}$; lactate/pyruvate $10$ and $50$, pH $7$
**Iščemo:** $\Delta G^{\circ\prime}$, $K'$, $[\mathrm{NAD^+}]/[\mathrm{NADH}]$ and $E$

:::formula
$\Delta G^{\circ\prime} = -zF\,\Delta E^{\circ\prime} = -RT\ln K'$, $\quad E = E^{\circ\prime} + \dfrac{RT}{zF}\ln\dfrac{[\mathrm{NAD^+}]}{[\mathrm{NADH}]}$
:::

**Rešitev:**

1. Pyruvate accepts the electrons, so it is the acceptor:
   $$\Delta E^{\circ\prime} = -0.19 - (-0.32) = 0.13\,\mathrm{V}.$$
2. Calculation:
   $$\Delta G^{\circ\prime} = -2 \cdot 96.485 \cdot 0.13 \approx -25.1\,\mathrm{kJ/mol}.$$
3. $\ln K' = 25.09/2.478 \approx 10.13$, so $K' \approx 2.5 \cdot 10^{4}$.
4. At equilibrium
   $$K' = \dfrac{[\text{lactate}]}{[\text{pyruvate}]} \cdot \dfrac{[\mathrm{NAD^+}]}{[\mathrm{NADH}]}.$$
   The unknown ratio is therefore $K'$ divided by lactate/pyruvate.
5. At rest: $2.5 \cdot 10^{4} : 10 = 2500$. After running: $2.5 \cdot 10^{4} : 50 = 500$.
6. At rest:
   $$E = -0.32 + \dfrac{2.478}{2 \cdot 96.485}\ln 2500 \approx -0.22\,\mathrm{V}.$$
   After running:
   $$E = -0.32 + 0.01284 \cdot \ln 500 \approx -0.24\,\mathrm{V}.$$
7. Check: at equilibrium the pyruvate/lactate couple must have the same potential. Indeed,
   $$-0.19 - 0.01284 \cdot \ln 10 \approx -0.22\,\mathrm{V}.$$
8. Answer: $\Delta G^{\circ\prime} \approx -25\,\mathrm{kJ/mol}$, $K' \approx 2.5 \cdot 10^{4}$. The $\mathrm{NAD^+/NADH}$ ratio falls from approximately $2500$ to $500$, the potential from $-0.22$ to $-0.24\,\mathrm{V}$. After running the cytosol is five times more reduced, because NADH is formed faster than the mitochondria oxidise it.

The estimate is sensitive: from the directly measured $K' \approx 9 \cdot 10^{3}$ we obtain about $900$ at rest. The difference corresponds to a mere $0.013\,\mathrm{V}$ in $\Delta E^{\circ\prime}$. The fivefold drop is independent of the choice of $K'$, so the *change* in the ratio is more reliable than an individual value. However, this holds only at constant pH: during severe exertion the muscle becomes acidic, $K'$ increases and the actual drop is smaller.

### Example 4: your turn – the muscle in the magnet

Let us return to the measurement from the introduction. Creatine kinase rapidly establishes the equilibrium phosphocreatine + ADP ⇌ creatine + ATP. How much free ADP is there in the muscle before and after squeezing the handle? Magnetic resonance does not detect it, because there is too little of it.

**Podatki:** $\Delta G^{\circ\prime} = -12.6\,\mathrm{kJ/mol}$, $RT = 2.478\,\mathrm{kJ/mol}$; at rest: ATP $8.2$, phosphocreatine (PCr) $33$, creatine (Cr) $9\,\mathrm{mmol/L}$; after exertion: $8.2$; $17$; $25\,\mathrm{mmol/L}$
**Iščemo:** $[\mathrm{ADP}]$ before and after exertion; an explanation of why ATP remains constant

:::formula
$K' = \dfrac{[\mathrm{Cr}][\mathrm{ATP}]}{[\mathrm{PCr}][\mathrm{ADP}]}$, $\quad [\mathrm{ADP}] = \dfrac{[\mathrm{Cr}][\mathrm{ATP}]}{[\mathrm{PCr}]\,K'}$
:::

**Rešitev:**

1. $K' = e^{12.6/2.478} \approx 162$; the equilibrium lies strongly on the side of ATP.
2. At rest:
   $$[\mathrm{ADP}] = \dfrac{9 \cdot 8.2}{33 \cdot 162} \approx 0.014\,\mathrm{mmol/L}.$$
3. Calculate the value after exertion and explain the measurement:

:::premisli
How much ADP is there after exertion and why did ATP stay at $8.2\,\mathrm{mmol/L}$?
---
$$[\mathrm{ADP}] = \dfrac{25 \cdot 8.2}{17 \cdot 162} \approx 0.074\,\mathrm{mmol/L},$$
approximately five times more. ATP changed by only about $0.06\,\mathrm{mmol/L}$, which is below the precision of the measurement. The ATP consumed was continuously regenerated: partly in the metabolism of fuels, partly from phosphocreatine, which stands higher on the ladder. $16\,\mathrm{mmol/L}$ of phosphocreatine disappeared, and phosphate increased by exactly the same amount: from $4$ to $20$. The table in the introduction is explained.
:::

## Pogoste napake

- **“The bonds of ATP store energy that is released when they are broken.”** Breaking any bond consumes energy. Energy is released because the products of hydrolysis are more stable and there is little of them in the cell. Speak of phosphate transfer and of the distance from equilibrium.
- **“A positive $\Delta G^{\circ\prime}$ means that the reaction does not run in the cell.”** This value applies only at concentrations of $1\,\mathrm{mol/L}$. Calculate $\Delta G$ with the actual $Q$ and look at its sign.
- **Millimoles in $Q$.** If you insert $\mathrm{mmol/L}$ for the hydrolysis of ATP, you get a result that is too positive by $RT\ln 1000 \approx 17.8\,\mathrm{kJ/mol}$. The units cancel only if there is an equal number of solutes on both sides.
- **“ATP nearby is enough.”** Hydrolysis on the side gives only heat. The reactions must have a common intermediate or the same enzyme.
- **Multiplying $E^{\circ\prime}$ by the coefficients.** Potential is energy *per charge* and does not change when the equation is doubled. What doubles is $z$ and $\Delta G^{\circ\prime}$.

## Povzetek

- The **direction** of a reaction is determined by the sign of $\Delta G$: it runs forwards when $\Delta G < 0$ or, equivalently, $Q < K'$.

$$\Delta G = \Delta G^{\circ\prime} + RT\ln Q$$

- The **standard value** is another way of writing the equilibrium constant:

$$\Delta G^{\circ\prime} = -RT\ln K'$$

- An **enzyme** speeds up the path to equilibrium but does not change $\Delta G$ or $K'$.
- **ATP**: hydrolysis has $\Delta G^{\circ\prime} = -30.5\,\mathrm{kJ/mol}$, in the cell about $-50$ to $-60\,\mathrm{kJ/mol}$.
- ATP is in the **middle** of the phosphate ladder, so it both accepts and gives phosphate.
- **Coupled reactions** are linked by a common intermediate or enzyme; the $\Delta G$ values add up, the $K'$ values multiply.
- **Electrons** flow to the couple with the more positive potential:

$$\Delta G^{\circ\prime} = -zF\,\Delta E^{\circ\prime}$$

- The **Nernst equation** gives the potential at the actual ratio of the forms.
- In the cell NAD⁺ accepts electrons, NADPH gives them for syntheses.

## Za izpit

You must be able to state:

- the definitions of $\Delta G$ and $\Delta G^{\circ\prime}$ with their conditions (concentrations, pH, water) and the derivation of $\Delta G^{\circ\prime} = -RT\ln K'$;
- three reasons why the hydrolysis of ATP is exergonic, and why ATP is nevertheless stable;
- the additivity theorem with its proof and the condition for two reactions to be truly coupled;
- the definition of $E^{\circ\prime}$, the rule on the direction of electrons and the derivation of $\Delta G^{\circ\prime} = -zF\,\Delta E^{\circ\prime}$;
- the Nernst equation and the different roles of the NAD and NADP couples.

### Task 1

When a coronary artery is blocked, the heart muscle runs short of oxygen. In a healthy cell ATP is $10$, free ADP $0.05$ and $\mathrm{P_i}$ $1\,\mathrm{mmol/L}$; after a few minutes without flow they are $5$; $0.20$ and $15\,\mathrm{mmol/L}$. For the muscle to relax, the calcium pump must use the energy of one ATP to transfer two $\mathrm{Ca^{2+}}$ ions from the cytosol into the sarcoplasmic reticulum (the membrane store of calcium), where the concentration is $1\,\mathrm{mmol/L}$. There is no voltage across this membrane, so the work of transferring one mole of ions is $RT\ln(c_2/c_1)$. Use $T = 310\,\mathrm{K}$. (a) Calculate the $\Delta G$ of ATP hydrolysis in both states. (b) What is the lowest $c_1$ in the cytosol that the pump can reach? (c) A relaxed muscle needs $c_1 = 0.1\,\mathrm{\mu mol/L}$. What do you conclude?

**Rešitev:**

1. $RT = 2.577\,\mathrm{kJ/mol}$. Healthy cell:
   $$Q = \dfrac{0.05 \cdot 10^{-3} \cdot 1 \cdot 10^{-3}}{10 \cdot 10^{-3}} = 5 \cdot 10^{-6},$$
   $\ln Q \approx -12.21$.
2. Calculation:
   $$\Delta G = -30.5 - 2.577 \cdot 12.21 \approx -62.0\,\mathrm{kJ/mol}.$$
3. Without flow:
   $$Q = \dfrac{0.20 \cdot 10^{-3} \cdot 15 \cdot 10^{-3}}{5 \cdot 10^{-3}} = 6 \cdot 10^{-4},$$
   $\ln Q \approx -7.42$, $\Delta G \approx -49.6\,\mathrm{kJ/mol}$.
4. Coupling: the total $\Delta G$ is $2RT\ln(c_2/c_1) + \Delta G_\text{ATP}$. The pump stops when the sum is zero, so
   $$\ln(c_2/c_1)_\text{max} = \dfrac{-\Delta G_\text{ATP}}{2RT}.$$
5. Healthy cell:
   $$\dfrac{61.96}{5.155} \approx 12.02,$$
   ratio $\approx 1.7 \cdot 10^{5}$, lowest $c_1 \approx 0.006\,\mathrm{\mu mol/L}$.
6. Without flow:
   $$\dfrac{49.62}{5.155} \approx 9.63,$$
   ratio $\approx 1.5 \cdot 10^{4}$, lowest $c_1 \approx 0.066\,\mathrm{\mu mol/L}$.
7. For $0.1\,\mathrm{\mu mol/L}$ a ratio of $10^{4}$ is needed, i.e. $2 \cdot 2.577 \cdot \ln 10^{4} \approx 47.5\,\mathrm{kJ}$ per mole of ATP.
8. Answer: $62.0$ and $49.6\,\mathrm{kJ/mol}$ are available, respectively. In a healthy heart the reserve is about $14.5\,\mathrm{kJ/mol}$, without oxygen only about $2$. Half of the ATP is still in the cell, yet the pump is working right at the limit. The heart relaxes less well even before ATP runs out. What matters is the ratio $[\mathrm{ATP}]/([\mathrm{ADP}][\mathrm{P_i}])$, not the amount of ATP.

### Task 2

State precisely when $\Delta G^{\circ\prime}$ applies, derive its relationship with the equilibrium constant and prove that the equilibrium constants multiply when reactions are coupled. Then justify whether a new, better enzyme in a bioreactor can increase the *equilibrium* yield of the product.

**Rešitev:**

1. $\Delta G^{\circ\prime}$ applies to solutes at a concentration of $1\,\mathrm{mol/L}$ at pH $7$ and the stated temperature (usually $25\,^\circ\mathrm{C}$); the activities of water and $\mathrm{H^+}$ are included in the value.
2. $\Delta G = \Delta G^{\circ\prime} + RT\ln Q$. At equilibrium $\Delta G = 0$ and $Q = K'$, hence $\Delta G^{\circ\prime} = -RT\ln K'$.
3. $G$ is a state function, so
   $$\Delta G^{\circ\prime}_3 = \Delta G^{\circ\prime}_1 + \Delta G^{\circ\prime}_2.$$
   We insert point 2:
   $$-RT\ln K'_3 = -RT(\ln K'_1 + \ln K'_2),$$
   i.e. $K'_3 = K'_1 K'_2$.
4. An enzyme leaves the reaction unchanged. The initial and final states are the same, so $\Delta G^{\circ\prime}$ and $K'$ are the same too.
5. Answer: an enzyme does not increase the equilibrium yield; we only reach it sooner. The yield is increased by an excess of the cheaper substrate, continuous removal of the product or coupling to an exergonic reaction, e.g. regeneration of ATP from PEP.

### Task 3

In the mud at the bottom of a lake bacteria oxidise organic matter. They first give the electrons from NADH to oxygen, deeper down, where it runs out, to nitrate ($\mathrm{NO_3^-}$ to $\mathrm{NO_2^-}$), and only then to sulfate, from which foul-smelling sulfide is formed. Given: $E^{\circ\prime}$ for $\mathrm{NAD^+/NADH}$ $-0.32$; $\mathrm{O_2/H_2O}$ $+0.815$; $\mathrm{NO_3^-/NO_2^-}$ $+0.42$; $\mathrm{SO_4^{2-}/HS^-}$ $-0.22\,\mathrm{V}$. (a) Calculate $\Delta G^{\circ\prime}$ per mole of NADH for all three. (b) At most how many moles of ATP could be formed according to these standard values if their synthesis in the cell costs $50\,\mathrm{kJ/mol}$? (c) Explain the layers in the mud and say why the operator of a wastewater treatment plant must not blow air into the tank for nitrate removal.

**Rešitev:**

1. Each NADH gives up two electrons, $z = 2$.
2. Oxygen: $\Delta E^{\circ\prime} = 0.815 + 0.32 = 1.135\,\mathrm{V}$,
   $$\Delta G^{\circ\prime} = -2 \cdot 96.485 \cdot 1.135 \approx -219\,\mathrm{kJ/mol}.$$
3. Nitrate: $\Delta E^{\circ\prime} = 0.42 + 0.32 = 0.74\,\mathrm{V}$,
   $$\Delta G^{\circ\prime} = -2 \cdot 96.485 \cdot 0.74 \approx -143\,\mathrm{kJ/mol}.$$
4. Sulfate: $\Delta E^{\circ\prime} = -0.22 + 0.32 = 0.10\,\mathrm{V}$,
   $$\Delta G^{\circ\prime} = -2 \cdot 96.485 \cdot 0.10 \approx -19.3\,\mathrm{kJ/mol}.$$
5. Upper limit for ATP: $219/50 \approx 4.4$; $143/50 \approx 2.9$; $19.3/50 \approx 0.4$ moles per mole of NADH. With sulfate one NADH does not pay for even a single ATP; the bacterium must first accumulate the energy of several transfers, which it can do with an ion gradient across the membrane.
6. Layers: an organism that uses an acceptor with a more positive $E^{\circ\prime}$ gets more ATP from the same food, grows faster and displaces its competitors. The acceptors are therefore used up in order from oxygen through nitrate to sulfate. The actual potentials at the concentrations in the mud differ from the standard ones, but the order of the three acceptors generally remains.
7. Wastewater treatment plant: in the presence of oxygen the same bacteria would give their electrons to oxygen, because this is energetically more favourable, and the nitrate would remain in the water. The tank is therefore stirred without air.

## Drugače: Korak za korakom s številkami

A procedure for every question of the type “does it run under these conditions”:

1. Write the equation and assemble it from known partial reactions. An example from biotechnology: ATP in a reactor is regenerated with PEP, i.e. PEP + ADP → pyruvate + ATP.
2. Add up the standard values. For a reversed reaction, reverse the sign:
   $$-61.9 + 30.5 = -31.4\,\mathrm{kJ/mol}.$$
3. Calculate $K' = e^{31.4/2.478} \approx 3 \cdot 10^{5}$. This value alone tells you where the reaction stops.
4. Write $Q$ in $\mathrm{mol/L}$, without water and $\mathrm{H^+}$. In the reactor the pyruvate/PEP ratio is $10$ and ATP/ADP $100$, so $Q = 1000$.
5. Calculation:
   $$RT\ln Q = 2.478 \cdot \ln 1000 \approx 17.1\,\mathrm{kJ/mol}.$$
6. Calculation:
   $$\Delta G = -31.4 + 17.1 = -14.3\,\mathrm{kJ/mol}.$$
   The sign is negative; the regeneration is still running.
7. Assess: $Q = 1000$ is less than $3 \cdot 10^{5}$, which says the same without a logarithm.

For redox reactions replace point 2 with $\Delta E^{\circ\prime}$ and $-zF\,\Delta E^{\circ\prime}$; everything else stays the same.

## Drugače: Uporaba v stroki

- **Diagnostics.** Many automated tests for glucose, lactate or the activity of liver enzymes are coupled to the formation or consumption of NADH and read at $340\,\mathrm{nm}$.
- **Hygiene in the food industry.** A surface swab is mixed with the enzyme luciferase and its substrate luciferin. The reaction consumes ATP and emits light. More light means more cells and food residues, and the result is known in half a minute.
- **Cosmetics and pharmacy.** Serums combine vitamins C and E. The vitamin E radical has a higher potential, so vitamin C can regenerate it with one electron. Vitamin C is consumed instead of vitamin E, but in water it is sensitive to air and light, so the packaging matters too.
- **Ecology.** The reduction potential of soil, measured with a platinum electrode, indicates whether respiration with oxygen, denitrification or the formation of sulfide is taking place in a marsh.

## Drugače: Bolj natančno

**Why the label “at pH 7” changes the values.** The chemical standard has $[\mathrm{H^+}] = 1\,\mathrm{mol/L}$. For the $\mathrm{2H^+/H_2}$ couple we then have $E^\circ = 0$. At pH $7$ the Nernst equation gives a shift of $-0.0591 \cdot 7 \approx -0.41\,\mathrm{V}$. Only couples in which reduction consumes protons are shifted; for $\mathrm{NAD^+/NADH}$ (one $\mathrm{H^+}$ per two electrons) the shift is half as large, for cytochrome $c$ there is hardly any.

**ATP and magnesium.** In the cell most ATP is bound to $\mathrm{Mg^{2+}}$, and most enzymes that consume ATP accept precisely this complex. $\Delta G^{\circ\prime}$ therefore also depends on the magnesium concentration and the ionic strength; in textbooks you will find values from $-30$ to $-36\,\mathrm{kJ/mol}$. In tasks use the value given.

**Rate and equilibrium are connected.** For an elementary reaction the ratio of the forward flux $J_+$ to the reverse flux $J_-$ equals
$$\frac{J_+}{J_-} = e^{-\Delta G/(RT)}$$
At $\Delta G = -5.9\,\mathrm{kJ/mol}$ and $37\,^\circ\mathrm{C}$ the forward flux is ten times larger. At a value close to zero the two fluxes are almost equal, so a change in enzyme activity has little effect on the net flux through such a step. As a rule, the cell regulates steps that are far from equilibrium.

## Preveri se

? The graph shows the $\Delta G$ of an enzymatic reaction in a bioreactor at different ratios $Q$ = [product]/[substrate]. Read off where the equilibrium is and enter the equilibrium constant $K'$.
:::risba graf
opis: Straight line of ΔG in kJ/mol against log Q. At log Q = 0, ΔG = −11.4. It crosses the horizontal axis at log Q = 2.
x: -2 .. 5 | 1 | log Q
y: -30 .. 20 | 10 | ΔG [kJ/mol]
f: -11,4 + 5,7*x
točka: 0; -11,4
točka: 2; 0
:::
= 100 | 5
~ 2 | This is $\log K'$. The axis shows the logarithm, so $K' = 10^2$.
~ -11.4 | This is $\Delta G^{\circ\prime}$, the value at $Q = 1$. Equilibrium is where $\Delta G = 0$.
~ 0.01 | You have mixed up the sign of the logarithm. The line crosses the axis at $+2$, not at $-2$.
> At equilibrium $\Delta G = 0$, which is at $\log Q = 2$, so $K' = 10^2 = 100$. Up to this ratio the reaction runs forwards.

? NADH ($-0.32\,\mathrm{V}$) gives up two electrons, each to its own molecule of cytochrome $c$ ($+0.25\,\mathrm{V}$). Estimate $\Delta G^{\circ\prime}$ in kJ/mol, with its sign.
= -110 | 3
~ 110 | The magnitude is right. Electrons flow to the more positive potential, so the reaction is exergonic and $\Delta G^{\circ\prime}$ is negative.
~ -55 | You calculated with one electron. NADH gives up two.
~ 13.5 | You added the potentials with their signs. You must take the difference: acceptor minus donor.
> $\Delta E^{\circ\prime} = 0.25 - (-0.32) = 0.57\,\mathrm{V}$, so $\Delta G^{\circ\prime} = -2 \cdot 96.5 \cdot 0.57 \approx -110\,\mathrm{kJ/mol}$.

? Why is it ATP that is suitable as the general energy carrier, and not the compound with the highest phosphate transfer potential?
- Because ATP has the strongest bonds and stores the most energy in them.
~ The energy does not come from the bonds, nor is ATP at the top of the ladder: PEP and phosphocreatine are higher.
+ Because it is in the middle of the ladder: ADP can accept phosphate from higher compounds, and ATP gives it to lower ones.
- Because in the cell it is in equilibrium with ADP and phosphate, so it does not run out.
~ At equilibrium ATP could do no work. It is useful because the cell keeps it far from equilibrium.
> The cell would find it hard to regenerate a compound from the top of the ladder, because it would have no donor with a higher potential.

? You isolate four electron carriers from an unknown bacterium. Under standard conditions C reduces A, A reduces B, and B reduces D. Arrange them from the most negative to the most positive $E^{\circ\prime}$.
1. carrier C
2. carrier A
3. carrier B
4. carrier D
> The one that reduces gives up electrons and has a more negative potential. The electrons flow in the order C → A → B → D.

? The vitamin E radical has $E^{\circ\prime} \approx +0.50\,\mathrm{V}$, the vitamin C radical $+0.28\,\mathrm{V}$ (both for the acceptance of one electron). A cosmetic serum contains both vitamins. What happens when vitamin E is oxidised while scavenging radicals?
- Vitamin E gives another electron to vitamin C.
~ The direction is reversed: the electron goes to the higher potential, and this belongs to the vitamin E radical.
- Nothing, because both potentials are positive.
~ The sign of an individual potential is not important. What counts is the difference between them, here $0.22\,\mathrm{V}$.
+ Vitamin C gives it an electron and regenerates it, while being oxidised itself.
> $\Delta E^{\circ\prime} = 0.50 - 0.28 = 0.22\,\mathrm{V}$ and $z = 1$, so $\Delta G^{\circ\prime} \approx -21\,\mathrm{kJ/mol}$. Vitamin C is consumed instead of vitamin E.

:::simboli
\Delta G | change in Gibbs free energy (with $^{\circ\prime}$: biochemical standard, pH 7) | \Delta G = \Delta G^{\circ\prime} + RT\ln Q | kJ/mol | the subscripts 1, 2, 3 denote the reactions
Q | ratio of the concentrations of products and reactants | | – | concentrations in mol/L
K | equilibrium constant (with $'$: at pH 7) | K' = e^{-\Delta G^{\circ\prime}/(RT)} | – | the subscripts 1, 2, 3 denote the reactions
R | universal gas constant | | J/(mol\,K)
T | temperature | | K
c_1 | concentration of the ion in the cytosol | | mol/L
c_2 | concentration of the ion in the sarcoplasmic reticulum | | mol/L
E | reduction potential (with $^{\circ\prime}$: standard at pH 7) | E = E^{\circ\prime} + \frac{RT}{zF}\ln\frac{[\mathrm{oks}]}{[\mathrm{red}]} | V
\Delta E | difference between the potentials of the acceptor and the donor | | V | acceptor minus donor
z | number of electrons transferred | | –
F | Faraday constant | | C/mol
J_+ | forward flux of the reaction | | mol/(L\,s)
J_- | reverse flux of the reaction | | mol/(L\,s)
e | base of the natural logarithm | | –
:::

<<RACUN
vrednost: -2.478*ln(19) | -7.3
vrednost: 0.25*1.65/2.25*10^-3 | 1.83*10^-4
vrednost: -30.5+2.577*ln(1.8333*10^-4) | -52.7
vrednost: -30.5+2.577*ln(0.4*6/0.9*10^-3) | -45.8
vrednost: exp(16.7/2.478) | 844.97
vrednost: 0.05*0.05/(845*0.95) | 3.1*10^-6
vrednost: -2*96.485*0.13 | -25.1
vrednost: -0.32+2.478/(2*96.485)*ln(2500) | -0.22
vrednost: -0.32+2.478/(2*96.485)*ln(500) | -0.24
vrednost: exp(12.6/2.478) | 161.5
vrednost: 9*8.2/(33*162) | 0.014
vrednost: 25*8.2/(17*162) | 0.074
vrednost: -30.5+2.577*ln(5*10^-6) | -62.0
vrednost: -30.5+2.577*ln(6*10^-4) | -49.6
vrednost: 1000/exp(49.62/5.155) | 0.066
vrednost: 2*2.577*ln(10^4) | 47.5
vrednost: -2*96.485*1.135 | -219
vrednost: -2*96.485*0.74 | -143
vrednost: -2*96.485*0.10 | -19.3
vrednost: -31.4+2.478*ln(1000) | -14.3
vrednost: -2*96.485*0.57 | -110
>>
