---
izvirnik: aba5c799fe45
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Maja is a cross-country skier and mixes herself a drink before a race. The sachet says to dissolve the powder in water to make up $500\,\mathrm{mL}$ of drink, but she tips it into a full $500\,\mathrm{mL}$ bottle of water, so the drink is more dilute than it should be. Next time, on a teammate's advice, she tips two sachets into the bottle “for more energy”, and halfway round the course she is doubled up with stomach cramps. An over-concentrated drink uses osmosis to draw water from the body into the gut, instead of the body receiving it. Both mistakes come from the content of this lesson: how much solute there is in how much **solution**, and how the number of dissolved particles moves water. In a laboratory or a pharmacy, a mistake by a factor of ten can be fatal.

Solutions also have properties that the pure solvent does not have: they freeze at a lower temperature, boil at a higher one, have a lower vapour pressure and cause osmosis. These **colligative properties** depend only on the number of dissolved particles, not on their kind. That is why we spread salt on roads, why infusion solutions must be isotonic with blood, and why we can determine the molar mass of an unknown substance from the freezing point depression.

You will be able to:

- express the composition of a solution using different concentrations and convert between them,
- prepare a solution from a solid and by dilution,
- calculate the freezing point depression, the boiling point elevation and the osmotic pressure.

## Razlaga

**1. Basic concepts.** A **solution** is a homogeneous mixture; the substance present in the larger amount (usually water) is the **solvent**, and the dissolved substance is the **solute**. A **saturated** solution contains the largest amount of solute that will still dissolve at the given temperature; the composition of a saturated solution is called the **solubility**.

**2. Ways of expressing composition.**

Every concentration is a fraction “how much solute / per how much of what”. They differ in the denominator, so read that first in the table:

| Quantity | Formula | Denominator | Unit |
|---|---|---|---|
| **amount concentration** (molarity) | $c = n(\text{solute})/V$ | volume of the **solution** | $\mathrm{mol/L}$ (symbol $\mathrm{M}$) |
| **mass concentration** | $\gamma = m(\text{solute})/V$ | volume of the **solution** | $\mathrm{g/L}$ |
| **mass fraction** | $w = m(\text{solute})/m$ | mass of the **solution** | none, often in $\%$ |
| **molality** | $b = n(\text{solute})/m(\text{solvent})$ | mass of the **solvent** | $\mathrm{mol/kg}$ |
| **mole fraction** | $x_i = n_i/n_{\text{total}}$ | total amount of substance | none; the sum of all the fractions is $1$ |

The quantities with volume in the denominator ($c$, $\gamma$) depend on temperature, because volume changes with temperature. Molality does not, which is why we use it for colligative properties.

**3. Conversions.** The bridge between the mass and the volume of a solution is the **density** $\rho = m(\text{solution})/V(\text{solution})$. From the mass fraction we calculate the amount concentration with

$$c = \frac{w\,\rho}{M}.$$

*Derivation:* take a volume $V$ of the solution. Its mass is $\rho V$, the mass of the solute is $w\rho V$ and the amount of the solute is $w\rho V/M$; dividing by $V$ gives $c = w\rho/M$. The result does not depend on the chosen $V$, because $c$ and $w$ are intensive quantities. (With $\rho$ in $\mathrm{g/L}$ and $M$ in $\mathrm{g/mol}$ we get $c$ in $\mathrm{mol/L}$; a density of $1.18\,\mathrm{g/mL}$ is $1180\,\mathrm{g/L}$.)

A safe route for every conversion: choose a simple basis (e.g. $1\,\mathrm{L}$ or $100\,\mathrm{g}$ of solution), calculate the mass, amount and volume of each component, and then put together the concentration you want.

**4. Preparing a solution from a solid.** For a volume $V$ with concentration $c$ we need $n = cV$ and $m = cVM$. We weigh out the substance, dissolve it in a smaller amount of solvent, transfer it to a **volumetric flask** and make up to the mark. (We do not add $V$ of solvent, because the volume changes on dissolving.)

**5. Dilution.** On dilution we add solvent, while the amount of solute stays the same:

$$c_1 V_1 = c_2 V_2.$$

Here $c_1$ is the concentration of the stock solution, $V_1$ is the volume that we pipette out, and $c_2$ and $V_2$ are the concentration and the **final** volume of the diluted solution. When two solutions of the same solute are mixed, $c_1V_1 + c_2V_2 = c\,(V_1 + V_2)$ holds if the volumes are additive (approximately true for dilute aqueous solutions). When diluting concentrated acids, always **pour the acid into the water**, not the other way round, because a lot of heat is released.

:::premisli
You dilute a sports drink concentrate in two ways: (a) you make $50\,\mathrm{mL}$ of concentrate up to $500\,\mathrm{mL}$ with water, (b) you add $50\,\mathrm{mL}$ of concentrate to $500\,\mathrm{mL}$ of water. By what factor does the concentration decrease in each case?
---
(a) By a factor of ten, because the final volume is $500\,\mathrm{mL}$, ten times more than $50\,\mathrm{mL}$. (b) By a factor of about eleven, because the final volume is around $550\,\mathrm{mL}$ (if the volumes are additive). In $c_1V_1 = c_2V_2$, $V_2$ is always the final volume.
:::

**6. Colligative properties.** First, a look at the thermometer. Solutions with the same molality $b = 0.500\,\mathrm{mol/kg}$ freeze at different temperatures, depending on how many particles the solute splits into:

| Solution | Particles per formula unit | Freezes at |
|---|---|---|
| pure water | – | $0.00\,^\circ\mathrm{C}$ |
| glucose | $1$ | $-0.93\,^\circ\mathrm{C}$ |
| $\mathrm{NaCl}$ | $2$ (ideally) | about $-1.86\,^\circ\mathrm{C}$ |
| $\mathrm{CaCl_2}$ | $3$ (ideally) | about $-2.79\,^\circ\mathrm{C}$ |

Twice as many particles, twice as large a depression. The kind of particle does not matter, only the number counts: the dissolved particles (molecules or ions) reduce the “share” of the solvent in the solution. **Colligative properties** are properties of a dilute solution that depend only on the number of dissolved particles per quantity of solvent, not on their kind. They hold under these conditions: the solution is dilute (ideal), the solute is **non-volatile**, and on freezing **pure solvent** crystallises out of the solution.

- **Raoult's law.** Let the solution be ideal and the solute non-volatile. Then the vapour pressure above the solution is $p = x_1\,p^*$, where $x_1$ is the mole fraction of the solvent and $p^*$ is the vapour pressure of the pure solvent. Since $x_1 = 1 - x_2$, the vapour pressure lowering is $\Delta p = p^* - p = x_2\,p^*$: the relative lowering $\Delta p/p^*$ is equal to the mole fraction of the solute.
- **Boiling point elevation:** $\Delta T_v = i\,K_e\,b$; for water the ebullioscopic constant is $K_e = 0.512\,\mathrm{K\,kg/mol}$.
- **Freezing point depression (melting point lowering):** $\Delta T_t = i\,K_k\,b$; for water the cryoscopic constant is $K_k = 1.86\,\mathrm{K\,kg/mol}$.
- **Osmotic pressure:** $\Pi = i\,c\,RT$ (the van 't Hoff equation).

**Why molality appears.** Thermodynamics gives $\Delta T$ proportional to $x_2$ (see “More precisely”). If $n_2 \ll n_1$, then $x_2 = \dfrac{n_2}{n_1 + n_2} \approx \dfrac{n_2}{n_1} = \dfrac{n_2 M_1}{m_1} = M_1\,b$, where $M_1$ and $m_1$ are the molar mass and the mass of the solvent. So $\Delta T$ is proportional to $b$, and the constant $K_k = RT_t^{*2}M_1/\Delta_{\mathrm{fus}}H$ is a property of the **solvent** ($T_t^*$ is the freezing point of the pure solvent, $\Delta_{\mathrm{fus}}H$ is its enthalpy of fusion).

**Molar mass from cryoscopy.** From $\Delta T_t = K_k b$ and $b = m_2/(M\,m_1)$ it follows that $M = \dfrac{K_k\,m_2}{\Delta T_t\,m_1}$, where $m_2$ is the mass of the solute (for a non-electrolyte, $i = 1$).

**The van 't Hoff factor** $i$ is the ratio of the number of particles in the solution to the number of dissolved formula units: for non-electrolytes (glucose, sucrose, urea) $i = 1$, for $\mathrm{NaCl}$ it is ideally $2$, for $\mathrm{CaCl_2}$ ideally $3$. Let a formula unit split into $\nu$ ions and let $\alpha$ be the degree of dissociation. Of each unit, $1 - \alpha$ particles remain undissociated, and $\nu\alpha$ ions are formed, so

$$i = 1 + \alpha(\nu - 1).$$

For strong electrolytes the measured $i$ is somewhat smaller than $\nu$ because of the attraction between ions; the $\alpha$ calculated from it is the **apparent** degree of dissociation.

:::premisli
Which solution has the lower freezing point: urea ($M = 60\,\mathrm{g/mol}$) or sucrose ($M = 342\,\mathrm{g/mol}$), both with a molality of $0.10\,\mathrm{mol/kg}$?
---
The freezing points are equal. Both substances are non-electrolytes ($i = 1$), so a kilogram of water contains the same number of particles in both cases. The size and mass of the molecule do not matter for colligative properties; by mass, though, there is more than five times as much sucrose.
:::

**Osmosis** is the passage of solvent through a semipermeable membrane from a dilute solution into a more concentrated one. The osmotic pressure is the pressure we must apply to the solution to stop osmosis. Two solutions with equal osmotic pressure are **isotonic**. The van 't Hoff equation holds for a dilute solution and a membrane that lets only the solvent through. *Derivation in three lines:* at equilibrium the solvent has the same chemical potential on both sides (the molar Gibbs energy of the solvent, see “More precisely”), so the additional pressure $\Pi$ exactly compensates for the lowering caused by the solute: $\Pi V_{\mathrm{m},1} = -RT\ln x_1 \approx RT\,x_2$, where $V_{\mathrm{m},1}$ is the molar volume of the solvent. With $x_2 \approx n_2/n_1$ and $n_1V_{\mathrm{m},1} \approx V$ (the volume of the dilute solution) we get $\Pi V = n_2RT$, that is $\Pi = cRT$, and for electrolytes $icRT$.

## Rešeni primeri

### Example 1 (easier)

We have to prepare $250\,\mathrm{mL}$ of a $\mathrm{NaCl}$ solution with a concentration of $0.200\,\mathrm{mol/L}$. How much salt do we weigh out? The molar mass of $\mathrm{NaCl}$ is $58.44\,\mathrm{g/mol}$.

**Podatki:** $V = 250\,\mathrm{mL}$, $c = 0.200\,\mathrm{mol/L}$, $M(\mathrm{NaCl}) = 58.44\,\mathrm{g/mol}$
**Iščemo:** the mass $m(\mathrm{NaCl})$

:::formula
$n = c\,V$, $m = n\,M$
:::

**Rešitev:**

1. We convert the volume to litres, because $c$ is given in $\mathrm{mol/L}$: $V = 250\,\mathrm{mL} = 0.250\,\mathrm{L}$.
2. $n = 0.200\,\mathrm{mol/L} \cdot 0.250\,\mathrm{L} = 0.0500\,\mathrm{mol}$.
3. $m = 0.0500\,\mathrm{mol} \cdot 58.44\,\mathrm{g/mol} \approx 2.92\,\mathrm{g}$.
4. Procedure: we weigh out $2.92\,\mathrm{g}$ of $\mathrm{NaCl}$, dissolve it in about $150\,\mathrm{mL}$ of water, transfer it to a $250\,\mathrm{mL}$ volumetric flask and make up to the mark.
5. Answer: we must weigh out approximately $2.92\,\mathrm{g}$ of sodium chloride.

### Example 2

Concentrated hydrochloric acid has a mass fraction of $\mathrm{HCl}$ of $37\,\%$ and a density of $1.18\,\mathrm{g/mL}$. Calculate its amount concentration and the volume we need for $500\,\mathrm{mL}$ of a solution with a concentration of $0.100\,\mathrm{mol/L}$. $M(\mathrm{HCl}) = 36.46\,\mathrm{g/mol}$.

**Podatki:** $w(\mathrm{HCl}) = 0.37$, $\rho = 1.18\,\mathrm{g/mL}$, $M(\mathrm{HCl}) = 36.46\,\mathrm{g/mol}$, $V_2 = 500\,\mathrm{mL}$, $c_2 = 0.100\,\mathrm{mol/L}$
**Iščemo:** the concentration $c_1$ of the concentrated acid and the volume $V_1$

:::formula
$c = \dfrac{w\,\rho}{M}$, $c_1V_1 = c_2V_2$
:::

**Rešitev:**

1. As the basis we take $1\,\mathrm{L}$ of the concentrated acid, because we are looking for the amount per litre: the mass is $1000\,\mathrm{mL} \cdot 1.18\,\mathrm{g/mL} = 1180\,\mathrm{g}$.
2. Mass of $\mathrm{HCl}$: $0.37 \cdot 1180\,\mathrm{g} = 436.6\,\mathrm{g}$; amount: $436.6 / 36.46\,\mathrm{mol} \approx 11.97\,\mathrm{mol}$.
3. So $c_1 \approx 12.0\,\mathrm{mol/L}$.
4. Dilution (the amount of $\mathrm{HCl}$ is conserved, we only add water): $V_1 = \dfrac{c_2V_2}{c_1} = \dfrac{0.100\,\mathrm{mol/L} \cdot 500\,\mathrm{mL}}{11.97\,\mathrm{mol/L}} \approx 4.18\,\mathrm{mL}$.
5. Procedure: we pour some water into a $500\,\mathrm{mL}$ volumetric flask, add $4.18\,\mathrm{mL}$ of the concentrated acid and make up to the mark with water.
6. Answer: the concentrated acid has a concentration of approximately $12.0\,\mathrm{mol/L}$; for the preparation we need approximately $4.18\,\mathrm{mL}$ of this acid.

### Example 3 (harder)

An aqueous solution of an unknown non-electrolyte has a solute mass fraction of $4.76\,\%$ and a density of $1.016\,\mathrm{g/mL}$. It freezes at $-0.930\,^\circ\mathrm{C}$. Calculate the molar mass of the substance, the boiling point of the solution at standard atmospheric pressure and its osmotic pressure at $25\,^\circ\mathrm{C}$. For water, $K_k = 1.86\,\mathrm{K\,kg/mol}$, $K_e = 0.512\,\mathrm{K\,kg/mol}$, the freezing point is $0.00\,^\circ\mathrm{C}$ and the boiling point is $100.00\,^\circ\mathrm{C}$; $R = 8.314\,\mathrm{J/(mol\,K)}$.

**Podatki:** $w = 0.0476$, $\rho = 1.016\,\mathrm{g/mL}$, $t_t = -0.930\,^\circ\mathrm{C}$, $i = 1$, $K_k = 1.86\,\mathrm{K\,kg/mol}$, $K_e = 0.512\,\mathrm{K\,kg/mol}$, freezing point of water $0.00\,^\circ\mathrm{C}$, boiling point of water $100.00\,^\circ\mathrm{C}$, $T = 298.15\,\mathrm{K}$, $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** the molar mass $M$, the boiling point of the solution $t_v$ and the osmotic pressure $\Pi$

:::formula
$\Delta T_t = K_k\,b$, $b = \dfrac{n}{m(\text{solvent})}$, $M = \dfrac{m}{n}$, $\Delta T_v = K_e\,b$, $V = \dfrac{m}{\rho}$, $\Pi = cRT$
:::

**Rešitev:**

1. Basis: $100.0\,\mathrm{g}$ of solution, because the mass fraction is given. It contains $4.76\,\mathrm{g}$ of solute and $95.24\,\mathrm{g}$ of water.
2. Freezing point depression: $\Delta T_t = 0.00 - (-0.930) = 0.930\,\mathrm{K}$.
3. Molality (for a non-electrolyte $i = 1$): $b = \dfrac{0.930\,\mathrm{K}}{1.86\,\mathrm{K\,kg/mol}} = 0.500\,\mathrm{mol/kg}$.
4. Amount of solute in the basis: $n = 0.500\,\mathrm{mol/kg} \cdot 0.09524\,\mathrm{kg} = 0.04762\,\mathrm{mol}$.
5. Molar mass: $M = \dfrac{4.76\,\mathrm{g}}{0.04762\,\mathrm{mol}} \approx 100\,\mathrm{g/mol}$.
6. Boiling point elevation (the same molality): $\Delta T_v = 0.512 \cdot 0.500\,\mathrm{K} = 0.256\,\mathrm{K}$, so $t_v \approx 100.26\,^\circ\mathrm{C}$.
7. For the osmotic pressure we need $c$, not $b$. Volume of the basis: $V = 100.0\,\mathrm{g} / 1.016\,\mathrm{g/mL} \approx 98.43\,\mathrm{mL}$, so $c = 0.04762\,\mathrm{mol} / 0.09843\,\mathrm{L} \approx 0.4838\,\mathrm{mol/L} = 483.8\,\mathrm{mol/m^3}$.
8. $\Pi = 483.8\,\mathrm{mol/m^3} \cdot 8.314\,\mathrm{J/(mol\,K)} \cdot 298.15\,\mathrm{K} \approx 1.20 \cdot 10^6\,\mathrm{Pa}$.
9. Answer: the molar mass of the substance is $100\,\mathrm{g/mol}$, the solution boils at approximately $100.26\,^\circ\mathrm{C}$, and its osmotic pressure at $25\,^\circ\mathrm{C}$ is about $1.20\,\mathrm{MPa}$. The freezing point depression is more than three times larger than the boiling point elevation, so cryoscopy is the more accurate method; here $c$ and $b$ already differ by about $3\,\%$.

### Example 4: your turn

Maja is preparing a race drink from glucose and water only. How much glucose should she dissolve in water to make up $1.00\,\mathrm{L}$ of drink, so that its osmotic pressure at body temperature ($310\,\mathrm{K}$) is the same as in blood plasma, about $7.9 \cdot 10^5\,\mathrm{Pa}$? $M(\text{glucose}) = 180.16\,\mathrm{g/mol}$.

**Podatki:** $V = 1.00\,\mathrm{L}$, $\Pi = 7.9 \cdot 10^5\,\mathrm{Pa}$, $T = 310\,\mathrm{K}$, $M = 180.16\,\mathrm{g/mol}$, $R = 8.314\,\mathrm{J/(mol\,K)}$, glucose is a non-electrolyte
**Iščemo:** the mass of glucose $m$

:::formula
$\Pi = i\,c\,RT \Rightarrow c = \dfrac{\Pi}{iRT}$, $m = c\,V\,M$
:::

**Rešitev:**

1. Glucose does not split into ions in water, so $i = 1$.
2. $c = \dfrac{7.9 \cdot 10^5\,\mathrm{Pa}}{1 \cdot 8.314\,\mathrm{J/(mol\,K)} \cdot 310\,\mathrm{K}} \approx 307\,\mathrm{mol/m^3}$; the unit is $\mathrm{mol/m^3}$, because we substituted pascals.
3. Convert the concentration to $\mathrm{mol/L}$ and calculate the mass of glucose yourself.

:::premisli
How much glucose does Maja need for $1.00\,\mathrm{L}$ of drink?
---
$307\,\mathrm{mol/m^3} = 0.307\,\mathrm{mol/L}$, because there are $1000\,\mathrm{L}$ in a cubic metre. For $1.00\,\mathrm{L}$ we have $n = 0.307\,\mathrm{mol}$ and $m = 0.307\,\mathrm{mol} \cdot 180.16\,\mathrm{g/mol} \approx 55.3\,\mathrm{g}$ of glucose. Real isotonic drinks also contain salts, so they have less glucose.
:::

## Pogoste napake

- **Volume of the solvent instead of the solution.** For $c$ we divide by the volume of the **solution**. If we tip $2.92\,\mathrm{g}$ of salt into $250\,\mathrm{mL}$ of water, the solution does not have a volume of exactly $250\,\mathrm{mL}$.
- **Molarity and molality.** $c$ (per litre of solution) and $b$ (per kilogram of solvent) are numerically close for dilute aqueous solutions, but not for concentrated ones. The formulas for $\Delta T$ contain $b$.
- **Forgetting the van 't Hoff factor.** $0.1\,\mathrm{mol/kg}$ $\mathrm{NaCl}$ gives approximately twice as large a freezing point depression as $0.1\,\mathrm{mol/kg}$ glucose.
- **$V_2$ in a dilution taken as the added volume.** In $c_1V_1 = c_2V_2$, $V_2$ is the **final** volume, not the volume of the added water.
- **Mass fraction as a percentage in the formula.** Substitute $w = 0.37$, not $37$.
- **Units of density.** Multiply $\mathrm{g/mL}$ by $1000$ to get $\mathrm{g/L}$, otherwise $c$ is a thousand times too small.
- **Temperature in the osmotic pressure.** In $\Pi = icRT$, $T$ is in kelvins and $c$ is in $\mathrm{mol/m^3}$ if you want $\Pi$ in pascals.

## Povzetek

- $c = n/V_{\text{solution}}$, $\gamma = m/V_{\text{solution}}$, $w = m/m_{\text{solution}}$, $b = n/m_{\text{solvent}}$, $x_i = n_i/n$.
- Conversion: $c = w\rho/M$; for every conversion choose a basis ($1\,\mathrm{L}$ or $100\,\mathrm{g}$).
- Preparation: $m = cVM$ in a volumetric flask; dilution: $c_1V_1 = c_2V_2$ ($V_2$ is the final volume).
- Colligative properties depend on the number of particles: $p = x_{\text{solvent}}p^*$, $\Delta T_v = iK_eb$, $\Delta T_t = iK_kb$, $\Pi = icRT$.
- For water: $K_k = 1.86\,\mathrm{K\,kg/mol}$, $K_e = 0.512\,\mathrm{K\,kg/mol}$.
- From the freezing point depression or the osmotic pressure we determine the molar mass of the solute.

## Za izpit

You must be able to state:

- the precise definitions of $c$, $\gamma$, $w$, $b$ and $x_i$, which of them depend on temperature and why, and the derivation of $c = w\rho/M$;
- Raoult's law with its conditions (ideal solution, non-volatile solute) and the derivation of $\Delta p/p^* = x_2$;
- the definition of colligative properties, the formulas $\Delta T = iKb$ with their conditions, and the derivation of $x_2 \approx M_1 b$ (why molality appears and why $K$ is a property of the solvent);
- the definitions of osmosis, osmotic pressure and isotonicity, and the van 't Hoff equation with its conditions;
- the definition of the van 't Hoff factor and the derivation of $i = 1 + \alpha(\nu - 1)$.

### Task 1

We dissolve $2.41\,\mathrm{g}$ of magnesium sulfate ($M = 120.37\,\mathrm{g/mol}$) in $100.0\,\mathrm{g}$ of water. The solution freezes at $-0.484\,^\circ\mathrm{C}$. a) Calculate the van 't Hoff factor and the apparent degree of dissociation. b) How much glucose ($M = 180.16\,\mathrm{g/mol}$) must we dissolve in $100.0\,\mathrm{g}$ of water for the solution to freeze at the same temperature? c) Estimate the osmotic pressure of the $\mathrm{MgSO_4}$ solution at $25\,^\circ\mathrm{C}$, if the solution is so dilute that $c \approx b \cdot 1.00\,\mathrm{kg/L}$ holds. $K_k = 1.86\,\mathrm{K\,kg/mol}$, $R = 8.314\,\mathrm{J/(mol\,K)}$.

**Rešitev:**

1. Amount and molality: $n = 2.41/120.37\,\mathrm{mol} \approx 0.02002\,\mathrm{mol}$, $b \approx 0.02002\,\mathrm{mol}/0.1000\,\mathrm{kg} \approx 0.2002\,\mathrm{mol/kg}$.
2. Van 't Hoff factor: $i = \dfrac{\Delta T_t}{K_k b} = \dfrac{0.484}{1.86 \cdot 0.2002} \approx 1.30$.
3. $\mathrm{MgSO_4}$ splits into $\nu = 2$ ions, so from $i = 1 + \alpha(\nu - 1)$ it follows that $\alpha = i - 1 \approx 0.30$. The two doubly charged ions form many ion pairs $\mathrm{Mg^{2+}SO_4^{2-}}$, so $i$ is far from $2$.
4. b) For glucose $i = 1$: $b = 0.484/1.86\,\mathrm{mol/kg} \approx 0.2602\,\mathrm{mol/kg}$, $n = 0.02602\,\mathrm{mol}$, $m = 0.02602 \cdot 180.16\,\mathrm{g} \approx 4.69\,\mathrm{g}$.
5. c) $c \approx 0.2002\,\mathrm{mol/L} = 200.2\,\mathrm{mol/m^3}$; $\Pi = i\,cRT = 1.30 \cdot 200.2 \cdot 8.314 \cdot 298.15\,\mathrm{Pa} \approx 6.45 \cdot 10^5\,\mathrm{Pa}$.
6. Answer: $i \approx 1.30$, the apparent degree of dissociation is about $0.30$; we need about $4.69\,\mathrm{g}$ of glucose; the osmotic pressure is about $0.65\,\mathrm{MPa}$.

### Task 2

Show that for a dilute solution of a non-volatile solute the relative vapour pressure lowering is proportional to the molality, and from $\Delta T_t = K_k b$ derive an expression for the molar mass of the solute. Then discuss, with reasons, whether cryoscopy is suitable for determining the molar mass of a protein with $M \approx 50\,000\,\mathrm{g/mol}$ if we dissolve $1.00\,\mathrm{g}$ of the protein in $100\,\mathrm{g}$ of water; compare it with osmometry at $25\,^\circ\mathrm{C}$ (take $c \approx b \cdot 1.00\,\mathrm{kg/L}$, $g = 9.81\,\mathrm{m/s^2}$, density of water $1000\,\mathrm{kg/m^3}$).

**Rešitev:**

1. Raoult's law (ideal solution, non-volatile solute): $p = x_1 p^* = (1 - x_2)p^*$, so $\Delta p/p^* = x_2$.
2. For a dilute solution $n_2 \ll n_1$: $x_2 \approx n_2/n_1 = n_2 M_1/m_1 = M_1 b$. So $\Delta p/p^* \approx M_1 b$, proportional to the molality.
3. From $\Delta T_t = K_k b$ and $b = m_2/(M\,m_1)$: $M = \dfrac{K_k\,m_2}{\Delta T_t\,m_1}$.
4. Protein: $n = 1.00/50\,000\,\mathrm{mol} = 2.0 \cdot 10^{-5}\,\mathrm{mol}$, $b = 2.0 \cdot 10^{-4}\,\mathrm{mol/kg}$, $\Delta T_t = 1.86 \cdot 2.0 \cdot 10^{-4}\,\mathrm{K} \approx 3.7 \cdot 10^{-4}\,\mathrm{K}$. This is below the precision of an ordinary cryoscope (about $10^{-3}\,\mathrm{K}$), and in addition a small impurity with a low molar mass would completely spoil the result.
5. Osmometry: $c \approx 0.20\,\mathrm{mol/m^3}$, $\Pi = 0.20 \cdot 8.314 \cdot 298.15\,\mathrm{Pa} \approx 496\,\mathrm{Pa}$, which corresponds to a water column of $h = \Pi/(\rho g) \approx 5.1\,\mathrm{cm}$ that we can easily measure. A membrane that does not let the protein through but does let small impurities through is “blind” to them.
6. Answer: cryoscopy is not suitable for the protein, because $\Delta T_t$ is too small; osmometry gives a measurable pressure of about $0.5\,\mathrm{kPa}$, so the molar masses of macromolecules are determined from the osmotic pressure.

## Drugače: Na sliki

Picture dilution as the same number of solute “balls” in a larger vessel:

:::risba skica
opis: Dilution. On the left, a small vessel with 12 solute balls, volume V₁ = 10 mL, concentration c₁ = 1.0 mol/L. An arrow labelled “+ water” points to the right, to a vessel ten times larger with the same 12 balls, now spread apart: V₂ = 100 mL, c₂ = 0.10 mol/L.
območje: 0; -16 .. 320; 116
pravokotnik: 35; 20 .. 65; 65 | ozadje
pravokotnik: 130; 20 .. 310; 95 | ozadje
krog: 42; 26 | 2,5 | modra polno
krog: 50; 26 | 2,5 | modra polno
krog: 58; 26 | 2,5 | modra polno
krog: 42; 37 | 2,5 | modra polno
krog: 50; 37 | 2,5 | modra polno
krog: 58; 37 | 2,5 | modra polno
krog: 42; 48 | 2,5 | modra polno
krog: 50; 48 | 2,5 | modra polno
krog: 58; 48 | 2,5 | modra polno
krog: 42; 59 | 2,5 | modra polno
krog: 50; 59 | 2,5 | modra polno
krog: 58; 59 | 2,5 | modra polno
krog: 244,7; 30,3 | 2,5 | modra polno
krog: 195,1; 36,3 | 2,5 | modra polno
krog: 245,9; 75 | 2,5 | modra polno
krog: 199,1; 82,5 | 2,5 | modra polno
krog: 159; 83,9 | 2,5 | modra polno
krog: 271,9; 38,9 | 2,5 | modra polno
krog: 211,3; 57,2 | 2,5 | modra polno
krog: 250,2; 57,2 | 2,5 | modra polno
krog: 288,1; 53,6 | 2,5 | modra polno
krog: 291,2; 80,9 | 2,5 | modra polno
krog: 148,7; 35,7 | 2,5 | modra polno
krog: 149,3; 54,5 | 2,5 | modra polno
puščica: 72; 42 -> 122; 42 | + water | nad
napis: 50; 74 | before dilution
napis: 220; 106 | after dilution
napis: 50; 8 | V_1 = 10 mL
napis: 50; -8 | c_1 = 1.0 mol/L
napis: 220; 8 | V_2 = 100 mL
napis: 220; -8 | c_2 = 0.10 mol/L
:::

The number of balls is the same ($n = c_1V_1 = c_2V_2$) and the volume is ten times larger, so the concentration is ten times smaller.

Picture osmosis as a U-tube with a semipermeable membrane at the bottom. On the left is pure water, on the right a sugar solution. Water molecules pass in both directions, but more often to the right, so the level on the right rises. The height difference creates a hydrostatic pressure, which at equilibrium is equal to the osmotic pressure.

## Drugače: Uporaba v stroki

**Pharmacy: isotonic solutions.** An infusion solution of $\mathrm{NaCl}$ with a mass concentration of $9\,\mathrm{g/L}$ has $c = 9/58.44\,\mathrm{mol/L} \approx 0.154\,\mathrm{mol/L}$. With $i \approx 2$, the osmotic pressure at body temperature ($310\,\mathrm{K}$) is $\Pi \approx 2 \cdot 154\,\mathrm{mol/m^3} \cdot 8.314 \cdot 310\,\mathrm{Pa} \approx 7.9 \cdot 10^5\,\mathrm{Pa}$, approximately the same as in blood plasma, so erythrocytes in it neither swell nor shrink; in a hypotonic solution (pure water) they would swell and burst, in a hypertonic one they would shrivel. A pharmacist adjusts eye drops and injections to the same value by adding $\mathrm{NaCl}$ or glucose.

**Clinical laboratory: the osmometer.** The osmolality of plasma (about $0.290\,\mathrm{mol}$ of particles per kilogram of water) is measured with a freezing point osmometer: the sample freezes at about $-1.86 \cdot 0.290\,^\circ\mathrm{C} \approx -0.54\,^\circ\mathrm{C}$. The difference between the measured osmolality and the osmolality calculated from the concentrations of sodium, glucose and urea (the osmolal gap) reveals, for example, ethanol or methanol poisoning.

**Industry: reverse osmosis and coolants.** In desalination we apply to seawater a pressure greater than the osmotic pressure (for seawater about $2.5$ to $3\,\mathrm{MPa}$), so that water flows through the membrane from the salty side to the fresh side; ultrapure water for pharmacy and electronics is prepared in the same way. Coolants with ethylene glycol freeze far below $0\,^\circ\mathrm{C}$; at these concentrations the equation $\Delta T_t = K_kb$ gives only an estimate.

**Research: molar masses of polymers.** Membrane osmometry is used to determine the number-average molar mass of polymers and proteins (Task 2).

## Drugače: Korak za korakom s številkami

We dissolve $20.0\,\mathrm{g}$ of $\mathrm{NaOH}$ ($M = 40.00\,\mathrm{g/mol}$) in $180.0\,\mathrm{g}$ of water. The density of the solution is $1.109\,\mathrm{g/mL}$. Express the composition in all the ways. $M(\mathrm{H_2O}) = 18.02\,\mathrm{g/mol}$.

1. **Mass of the solution:** $20.0 + 180.0 = 200.0\,\mathrm{g}$.
2. **Mass fraction:** $w = 20.0 / 200.0 = 0.100 = 10.0\,\%$.
3. **Amount of $\mathrm{NaOH}$:** $n = 20.0 / 40.00 = 0.500\,\mathrm{mol}$.
4. **Volume of the solution:** $V = 200.0\,\mathrm{g} / 1.109\,\mathrm{g/mL} \approx 180.3\,\mathrm{mL}$. (Notice: almost equal to the volume of the water alone.)
5. **Amount concentration:** $c = 0.500\,\mathrm{mol} / 0.1803\,\mathrm{L} \approx 2.77\,\mathrm{mol/L}$. Check with $c = w\rho/M = 0.100 \cdot 1109 / 40.00 \approx 2.77\,\mathrm{mol/L}$.
6. **Mass concentration:** $\gamma = 20.0\,\mathrm{g} / 0.1803\,\mathrm{L} \approx 111\,\mathrm{g/L}$.
7. **Molality:** $b = 0.500\,\mathrm{mol} / 0.1800\,\mathrm{kg} \approx 2.78\,\mathrm{mol/kg}$.
8. **Mole fraction:** $n(\mathrm{H_2O}) = 180.0 / 18.02 \approx 9.99\,\mathrm{mol}$, $x(\mathrm{NaOH}) = 0.500 / (0.500 + 9.99) \approx 0.0477$.

## Drugače: Bolj natančno

**Origin of colligative properties.** In an ideal solution the chemical potential of the solvent is $\mu_1 = \mu_1^* + RT\ln x_1$. Since $x_1 < 1$, we have $\ln x_1 < 0$, and the solvent in the solution has a lower chemical potential than the pure solvent. That is why it has a lower vapour pressure (Raoult), the equilibrium with the solid solvent shifts to a lower temperature (freezing point depression), the equilibrium with the vapour shifts to a higher one (boiling point elevation), and pure solvent passes spontaneously into the solution (osmosis).

**Derivation of $\Delta T_t = K_kb$.** For a dilute solution $\ln x_1 = \ln(1 - x_2) \approx -x_2$. From the condition of equilibrium between the solid solvent and the solution and from the Gibbs-Helmholtz equation we get

$$\Delta T_t \approx \frac{RT_t^{*2}}{\Delta_{\mathrm{fus}}H}\,x_2 \approx \frac{RT_t^{*2}M_1}{\Delta_{\mathrm{fus}}H}\,b, \qquad K_k = \frac{RT_t^{*2}M_1}{\Delta_{\mathrm{fus}}H}.$$

For water ($T_t^* = 273.15\,\mathrm{K}$, $M_1 = 0.018\,02\,\mathrm{kg/mol}$, $\Delta_{\mathrm{fus}}H = 6.01\,\mathrm{kJ/mol}$) this gives $K_k \approx 1.86\,\mathrm{K\,kg/mol}$. So the constant is a property of the **solvent**, not of the solute.

**Raoult's law with numbers.** For a solution of $1.00\,\mathrm{mol}$ of sucrose in $1000\,\mathrm{g}$ of water, $n(\mathrm{H_2O}) \approx 55.5\,\mathrm{mol}$, $x_1 \approx 55.5/56.5 \approx 0.982$. At $25\,^\circ\mathrm{C}$ ($p^* = 3.17\,\mathrm{kPa}$) the vapour pressure is $p \approx 3.11\,\mathrm{kPa}$; the lowering is only about $0.06\,\mathrm{kPa}$, so measuring the vapour pressure is less sensitive than cryoscopy or osmometry.

**Real solutions of electrolytes.** The measured $i$ is smaller than the ideal one, because ions in solution partly associate into ion pairs and because they are surrounded by an ionic atmosphere (Debye-Hückel theory). For $0.1\,\mathrm{mol/kg}$ $\mathrm{NaCl}$, $i \approx 1.9$. In accurate calculations we replace the concentration by the activity, and the molality by the **osmolality** (the number of moles of particles per kilogram of solvent), which medical laboratories measure directly.

**Osmometry of polymers.** Because $\Pi$ is measurable even at low concentrations (a millimole per litre gives a few kilopascals), the osmotic pressure is used to determine the molar masses of proteins and polymers, for which the freezing point depression would be too small to measure.

## Preveri se

? $0.50\,\mathrm{mol}$ of a substance is dissolved in $250\,\mathrm{mL}$ of solution. What is the amount concentration?
- $0.125\,\mathrm{mol/L}$
~ You multiplied $0.50 \cdot 0.250$ instead of dividing; concentration is the amount per litre of solution.
- $0.50\,\mathrm{mol/L}$
~ You forgot to divide by the volume: $0.50\,\mathrm{mol}$ is in only a quarter of a litre, so there are four times as many moles in a litre.
+ $2.0\,\mathrm{mol/L}$
> $c = n/V = 0.50\,\mathrm{mol} / 0.250\,\mathrm{L} = 2.0\,\mathrm{mol/L}$. You get the answer $0.125$ if you multiply instead of dividing.

? $10\,\mathrm{mL}$ of a solution with a concentration of $1.0\,\mathrm{mol/L}$ is diluted with water to a final volume of $100\,\mathrm{mL}$. What is the new concentration?
+ $0.10\,\mathrm{mol/L}$
- $0.091\,\mathrm{mol/L}$
~ You calculate like this if you add $100\,\mathrm{mL}$ of water; in this task $100\,\mathrm{mL}$ is already the final volume.
- $10\,\mathrm{mol/L}$
~ The concentration cannot increase on dilution; you swapped $V_1$ and $V_2$.
> $c_2 = c_1V_1/V_2 = 1.0 \cdot 10 / 100\,\mathrm{mol/L} = 0.10\,\mathrm{mol/L}$. You would get $0.091$ if you added $100\,\mathrm{mL}$ of water (final volume $110\,\mathrm{mL}$).

? Which aqueous solution with a molality of $0.10\,\mathrm{mol/kg}$ has the lowest freezing point?
- glucose
~ Glucose is a non-electrolyte ($i = 1$) and gives the fewest particles, so it lowers the freezing point the least.
- $\mathrm{NaCl}$
~ $\mathrm{NaCl}$ splits into two ions, but $\mathrm{CaCl_2}$ into three, so the latter lowers the freezing point even more.
+ $\mathrm{CaCl_2}$
> The freezing point depression is proportional to $i\,b$: glucose $i = 1$, $\mathrm{NaCl}$ $i \approx 2$, $\mathrm{CaCl_2}$ $i \approx 3$. $\mathrm{CaCl_2}$ gives the most particles.

? What is molality?
- the amount of solute per litre of solution
~ That is the amount concentration (molarity); molality refers to the mass of the solvent, not the volume of the solution.
+ the amount of solute per kilogram of solvent
- the mass of solute per kilogram of solution
~ That is the mass fraction in $\mathrm{g/kg}$; molality counts the moles of solute per kilogram of solvent.
> Molality is $b = n(\text{solute})/m(\text{solvent})$ in $\mathrm{mol/kg}$; the amount per litre of solution is the amount concentration.

? Nik is preparing $500\,\mathrm{mL}$ of a $\mathrm{NaCl}$ solution with a concentration of $0.154\,\mathrm{mol/L}$ for rinsing grazes after a football match. His steps: (1) $V = 0.500\,\mathrm{L}$; (2) $n = 0.154 \cdot 0.500\,\mathrm{mol} = 0.0770\,\mathrm{mol}$; (3) $m = 0.0770 \cdot 58.44\,\mathrm{g} \approx 4.50\,\mathrm{g}$; (4) he dissolves $4.50\,\mathrm{g}$ of salt in $500\,\mathrm{mL}$ of water. Which step is wrong?
+ step 4
- step 2
~ Step 2 is correct: the amount is the concentration times the volume of the solution, $0.154 \cdot 0.500 = 0.0770$.
- step 3
~ Step 3 is correct: the mass is the amount times the molar mass, $0.0770 \cdot 58.44 \approx 4.50$.
> The salt must be dissolved in less water and then **made up to** $500\,\mathrm{mL}$ in a volumetric flask. If we tip it into $500\,\mathrm{mL}$ of water, the volume of the solution is not exactly $500\,\mathrm{mL}$ and the concentration is not $0.154\,\mathrm{mol/L}$.

:::simboli
c | amount concentration (molarity) | c = \frac{n}{V} | mol/L | from the mass fraction: c = wρ/M
w | mass fraction of the solute | w = \frac{m(\text{solute})}{m(\text{solution})} | – | often in %
\Pi | osmotic pressure | \Pi = i\,c\,RT | Pa | with Π in Pa we get c in mol/m³
\rho | density of the solution | | g/mL | in c = wρ/M substitute g/L
M | molar mass of the solute | M = \frac{m}{n} | g/mol
c_1 | concentration of the stock solution | | mol/L
V_1 | volume of stock solution pipetted out | | L
c_2 | concentration of the diluted solution | c_2 = \frac{c_1 V_1}{V_2} | mol/L
V_2 | final volume of the diluted solution | | L
n | amount of solute | n = c\,V | mol
V | volume of the solution | | L
m | mass of the solute | m = n\,M | g | in the expression for b: m(solvent) in kg
b | molality | b = \frac{n}{m(\text{solvent})} | mol/kg
\Delta T_t | freezing point depression (melting point lowering) | \Delta T_t = K_k\,b | K | for electrolytes also the factor i
\Delta T_v | boiling point elevation | \Delta T_v = K_e\,b | K | for electrolytes also the factor i
\Delta T | change in the freezing or boiling point of the solution | | K
K_k | cryoscopic constant of the solvent | | K\,kg/mol | for water 1.86 K kg/mol
K_e | ebullioscopic constant of the solvent | | K\,kg/mol | for water 0.512 K kg/mol
i | van 't Hoff factor | i = 1 + \alpha(\nu - 1) | – | number of particles into which a formula unit splits
\alpha | degree of dissociation | | – | fraction of formula units that have dissociated
\nu | number of ions from one formula unit | | – | for MgSO₄ 2, for CaCl₂ 3
T | absolute temperature | | K
R | universal gas constant | | J/(mol K)
T_t | freezing point of the pure solvent | | K | with an asterisk in the formula; for water 273.15 K
\Delta_{\mathrm{fus}} | change on melting | | | together with H: enthalpy of fusion of the solvent
H | enthalpy | | kJ/mol | on melting: enthalpy of fusion of the solvent, for water 6.01 kJ/mol
x_2 | mole fraction of the solute | | –
M_1 | molar mass of the solvent | | kg/mol | for water 0.018 02 kg/mol
:::
