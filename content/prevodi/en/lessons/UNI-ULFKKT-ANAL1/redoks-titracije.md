---
izvirnik: f8c231f9d820
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the end of a hot July, anglers on a shallow lake notice fish gasping for air just below the surface. Warm water dissolves less oxygen, and algae consume it during the night. How much oxygen is really left in the water is measured by **iodometry**. How heavily a river is loaded with organic substances that consume oxygen is shown by **permanganometry**. Both are **redox titrations**: the titrant and the analyte exchange electrons.

“A titration is a titration,” says Luka before the lab session. “For $\mathrm{NaOH}$ and $\mathrm{HCl}$ the ratio is 1 : 1, and for EDTA too. So one mole of $\mathrm{KMnO_4}$ uses up one mole of iron.” If he calculated like this, all his results for iron would come out five times too small. We will clear up where he goes wrong along the way.

## Razlaga

You already know acid–base titrations. We build up the redox titration by going through the differences one by one:

| | acid–base | redox |
|---|---|---|
| what is transferred | proton $\mathrm{H^+}$ | electron $\mathrm{e^-}$ |
| strength of the reagent | $\mathrm{p}K_a$ | standard potential $E^\circ$ |
| measured on the curve | pH | potential $E$ |
| ratio | from the number of $\mathrm{H^+}$ | from the number of $\mathrm{e^-}$ |

**First difference: electrons instead of protons.** An acid donates a proton, a base accepts it. In a redox reaction the **reducing agent** donates electrons (it is oxidised, its oxidation number increases), and the **oxidising agent** accepts them (it is reduced, its oxidation number decreases). We split every reaction into two **half-reactions**:

$$\mathrm{MnO_4^- + 8\,H^+ + 5\,e^- \rightarrow Mn^{2+} + 4\,H_2O}$$

$$\mathrm{Fe^{2+} \rightarrow Fe^{3+} + e^-}$$

**Second difference: the ratio is not automatically 1 : 1.** With $\mathrm{HCl}$ and $\mathrm{NaOH}$ one proton goes to one base. EDTA always grips one metal ion. In a redox reaction, however, the number of electrons donated by the reducing agent must equal the number accepted by the oxidising agent. Permanganate accepts five electrons, an iron ion donates one, so:

$$\mathrm{MnO_4^- + 5\,Fe^{2+} + 8\,H^+ \rightarrow Mn^{2+} + 5\,Fe^{3+} + 4\,H_2O}$$

This is where Luka goes wrong: $n(\mathrm{Fe^{2+}}) = 5\,n(\mathrm{MnO_4^-})$.

**Rule for the equivalence point.** Let the reducing agent donate $z_\mathrm{red}$ electrons per particle in its half-reaction, and let the oxidising agent accept $z_\mathrm{ox}$ electrons per particle. Because electrons do not accumulate, at the equivalence point the number of electrons donated equals the number accepted:
$$z_\mathrm{red}\,n(\text{reducing agent}) = z_\mathrm{ox}\,n(\text{oxidising agent}).$$
For iron and permanganate: $1 \cdot n(\mathrm{Fe^{2+}}) = 5 \cdot n(\mathrm{MnO_4^-})$.

:::premisli
The oxalate ion is oxidised to carbon dioxide: $\mathrm{C_2O_4^{2-} \rightarrow 2\,CO_2 + 2\,e^-}$. Predict the ratio in which permanganate and oxalate react.
---
$2 : 5$. Two permanganates accept $10$ electrons, and five oxalates donate exactly as many: $\mathrm{2\,MnO_4^- + 5\,C_2O_4^{2-} + 16\,H^+ \rightarrow 2\,Mn^{2+} + 10\,CO_2 + 8\,H_2O}$.
:::

**Third difference: potential instead of pH.** The strength of an acid is given by $\mathrm{p}K_a$, the strength of an oxidising agent by the **standard electrode potential** $E^\circ$: the higher it is, the stronger the oxidising agent. The comparison of the equations (at $25\,^\circ\mathrm{C}$) is almost literal:

$$\mathrm{pH} = \mathrm{p}K_a + \log\frac{[\mathrm{A^-}]}{[\mathrm{HA}]}$$

$$E = E^\circ + \frac{0.0592\ \mathrm{V}}{n}\log\frac{[\mathrm{ox}]}{[\mathrm{red}]}$$

The second is the **Nernst equation**, where $n$ is the number of electrons exchanged (the same as $z$ above, not the amount of substance). Precisely: let the half-reaction $\mathrm{ox} + n\,\mathrm{e^-} \rightleftharpoons \mathrm{red}$ at the electrode be at equilibrium. Then $E = E^\circ + \dfrac{RT}{nF}\ln\dfrac{a_\mathrm{ox}}{a_\mathrm{red}}$; at $25\,^\circ\mathrm{C}$, $\dfrac{RT\ln 10}{F} = 0.0592\ \mathrm{V}$, and in dilute solutions we replace the activities by concentrations. If other species also take part in the half-reaction, they enter with their coefficients as powers, e.g. $E = E^\circ + \dfrac{0.0592\ \mathrm{V}}{5}\log\dfrac{[\mathrm{MnO_4^-}][\mathrm{H^+}]^8}{[\mathrm{Mn^{2+}}]}$. The potential of permanganate therefore depends strongly on the acidity.

At the half-titration point of an acid, $\mathrm{pH} = \mathrm{p}K_a$. At the half-oxidation point of iron, $[\mathrm{Fe^{3+}}] = [\mathrm{Fe^{2+}}]$, the logarithm is $0$ and $E = E^\circ(\mathrm{Fe^{3+}/Fe^{2+}}) = 0.77\ \mathrm{V}$. The more the $E^\circ$ values of the titrant and the analyte differ, the higher the potential jump at the equivalence point, just as for acids the pH jump is larger for a stronger acid.

**Potential at the equivalence point.** *Theorem:* in the titration of $\mathrm{Fe^{2+}}$ with $\mathrm{MnO_4^-}$ at $[\mathrm{H^+}] = 1\ \mathrm{mol/L}$, $E_\mathrm{EP} = \dfrac{1 \cdot E^\circ_\mathrm{Fe} + 5 \cdot E^\circ_\mathrm{Mn}}{6}$. *Proof:* during the titration both couples are at equilibrium, so the solution has a single potential. We write $E = E^\circ_\mathrm{Fe} + 0.0592\log\dfrac{[\mathrm{Fe^{3+}}]}{[\mathrm{Fe^{2+}}]}$ and $5E = 5E^\circ_\mathrm{Mn} + 0.0592\log\dfrac{[\mathrm{MnO_4^-}][\mathrm{H^+}]^8}{[\mathrm{Mn^{2+}}]}$ and add the two equations. At the EP the stoichiometry gives $[\mathrm{Fe^{3+}}] = 5[\mathrm{Mn^{2+}}]$ and $[\mathrm{Fe^{2+}}] = 5[\mathrm{MnO_4^-}]$, so the argument of the combined logarithm is $[\mathrm{H^+}]^8 = 1$ and $6E = E^\circ_\mathrm{Fe} + 5E^\circ_\mathrm{Mn}$. Numerically: $E_\mathrm{EP} = (0.77 + 5 \cdot 1.51)/6\ \mathrm{V} \approx 1.39\ \mathrm{V}$. The same holds in general: if the first couple exchanges $z_1$ electrons and the second $z_2$, then $E_\mathrm{EP} = \dfrac{z_1E^\circ_1 + z_2E^\circ_2}{z_1 + z_2}$, whenever in each half-reaction the oxidised form has the same coefficient as the reduced form and all other species (e.g. $\mathrm{H^+}$) are at $1\ \mathrm{mol/L}$.

**Equilibrium constant.** When we equate the potentials of the two couples at equilibrium and multiply by $5$, we obtain $\dfrac{5(E^\circ_\mathrm{Mn} - E^\circ_\mathrm{Fe})}{0.0592\ \mathrm{V}} = \log\dfrac{[\mathrm{Mn^{2+}}][\mathrm{Fe^{3+}}]^5}{[\mathrm{MnO_4^-}][\mathrm{H^+}]^8[\mathrm{Fe^{2+}}]^5} = \log K$. In general $\log K = \dfrac{z\,\Delta E^\circ}{0.0592\ \mathrm{V}}$, where $z$ is the total number of electrons exchanged. For permanganate and iron $\log K = 5 \cdot 0.74/0.0592 = 62.5$: the reaction goes practically to completion.

**Fourth difference: the indicator.** An acid–base indicator is itself a weak acid. In redox titrations there are three options. A **self-indicator**: the titrant is coloured, the product is not. A **specific indicator**: starch forms a deep blue compound with iodine. A **redox indicator** (e.g. ferroin) changes colour at a particular potential.

**Permanganometry.** The titrant is $\mathrm{KMnO_4}$ ($E^\circ = 1.51\ \mathrm{V}$), a very strong oxidising agent. The $\mathrm{MnO_4^-}$ ion is purple, $\mathrm{Mn^{2+}}$ almost colourless. Up to the equivalence point every drop is decolourised immediately. The first drop in excess colours the solution permanently pink. For this we need:

- **a strongly acidic medium with $\mathrm{H_2SO_4}$**, otherwise brown $\mathrm{MnO_2}$ is formed and there are only 3 electrons;
- **not $\mathrm{HCl}$**, because permanganate would oxidise $\mathrm{Cl^-}$ to $\mathrm{Cl_2}$, and not $\mathrm{HNO_3}$, which is itself an oxidising agent;
- **standardisation**, because $\mathrm{KMnO_4}$ is not a primary standard: it decomposes slowly. It is standardised with sodium oxalate at $60$–$70\,^\circ\mathrm{C}$. The reaction is slow at first, but the $\mathrm{Mn^{2+}}$ formed speeds it up (**autocatalysis**).

**Iodometry.** Iodine is a weak oxidising agent ($E^\circ(\mathrm{I_2/I^-}) = 0.54\ \mathrm{V}$), so we take an indirect route. To a sample containing an **oxidising agent** we add an excess of $\mathrm{KI}$. The oxidising agent releases an equivalent amount of $\mathrm{I_2}$ from the iodide, and this is titrated with sodium thiosulfate:

$$\mathrm{I_2 + 2\,S_2O_3^{2-} \rightarrow 2\,I^- + S_4O_6^{2-}}$$

The excess of $\mathrm{KI}$ does not need to be measured accurately, since thiosulfate measures only the iodine released. In **iodimetry**, on the other hand, the titrant is iodine itself, and with it we directly titrate a **reducing agent** (e.g. vitamin C). Thiosulfate is standardised with $\mathrm{KIO_3}$, which is a primary standard: $\mathrm{IO_3^- + 5\,I^- + 6\,H^+ \rightarrow 3\,I_2 + 3\,H_2O}$.

:::premisli
During the titration of iodine with thiosulfate the solution fades from brown through yellow to colourless. Why do we add starch only when the solution is pale yellow, and not at the start?
---
At a high iodine concentration starch binds it strongly, and the binding is reversed only slowly. Some of the iodine would remain trapped, the blue colour would fade slowly and the end point would come too late. Just before the end there is little iodine, and the blue colour disappears sharply with a single drop.
:::

**Oxygen by the Winkler method.** We add $\mathrm{Mn^{2+}}$ and a base to the sample, so that white $\mathrm{Mn(OH)_2}$ precipitates. Oxygen oxidises $\mathrm{Mn(OH)_2}$ to brown $\mathrm{Mn(OH)_3}$, which after acidification releases iodine from iodide:

$$\mathrm{2\,Mn(OH)_2 + \tfrac{1}{2}\,O_2 + H_2O \rightarrow 2\,Mn(OH)_3}$$

$$\mathrm{2\,Mn(OH)_3 + 2\,I^- + 6\,H^+ \rightarrow 2\,Mn^{2+} + I_2 + 6\,H_2O}$$

Half a mole of $\mathrm{O_2}$ gives one mole of $\mathrm{I_2}$, which uses up two moles of thiosulfate. So $n(\mathrm{S_2O_3^{2-}}) = 4\,n(\mathrm{O_2})$.

## Rešeni primeri

### Example 1: iron in limonite

Limonite is a brown iron ore formed by the weathering of iron minerals in air and rainwater. A sample with a mass of $0.2500\ \mathrm{g}$ is dissolved, all the iron is reduced to $\mathrm{Fe^{2+}}$ and it is titrated with $\mathrm{KMnO_4}$ of concentration $0.02000\ \mathrm{mol/L}$. We use $22.40\ \mathrm{mL}$ to reach a permanent pink colour. What is the mass fraction of iron?

**Podatki:** $m(\text{sample}) = 0.2500\ \mathrm{g}$, $c(\mathrm{KMnO_4}) = 0.02000\ \mathrm{mol/L}$, $V = 22.40\ \mathrm{mL}$, $M(\mathrm{Fe}) = 55.845\ \mathrm{g/mol}$
**Iščemo:** mass fraction $w(\mathrm{Fe})$

:::formula
$n(\mathrm{Fe^{2+}}) = 5\,c(\mathrm{KMnO_4})\,V$, $\quad w(\mathrm{Fe}) = \dfrac{n(\mathrm{Fe})\,M(\mathrm{Fe})}{m(\text{sample})}$
:::

**Rešitev:**

1. Permanganate: $0.02000 \cdot 22.40 = 0.4480$, i.e. $0.4480\ \mathrm{mmol}$.
2. Each $\mathrm{MnO_4^-}$ accepts five electrons, each $\mathrm{Fe^{2+}}$ donates one: $5 \cdot 0.4480 = 2.240$, i.e. $2.240\ \mathrm{mmol}$ of iron.
3. Mass of iron: $2.240 \cdot 55.845 = 125.09$, i.e. $125.1\ \mathrm{mg}$.
4. Fraction: $\dfrac{125.09}{250.0} \cdot 100 = 50.04$.
5. Answer: the limonite contains $50.04\ \%$ iron. With Luka's 1 : 1 ratio we would get only $10.01\ \%$.

### Example 2: standardising thiosulfate

$0.1070\ \mathrm{g}$ of $\mathrm{KIO_3}$ is dissolved in a volumetric flask and made up to $250.0\ \mathrm{mL}$. An excess of $\mathrm{KI}$ and acid are added to an aliquot of $25.00\ \mathrm{mL}$. The iodine released uses up $29.85\ \mathrm{mL}$ of $\mathrm{Na_2S_2O_3}$ solution. What is the concentration of the thiosulfate?

**Podatki:** $m(\mathrm{KIO_3}) = 0.1070\ \mathrm{g}$, $M(\mathrm{KIO_3}) = 214.00\ \mathrm{g/mol}$, $V(\text{flask}) = 250.0\ \mathrm{mL}$, $V(\text{aliquot}) = 25.00\ \mathrm{mL}$, $V(\mathrm{S_2O_3^{2-}}) = 29.85\ \mathrm{mL}$
**Iščemo:** $c(\mathrm{Na_2S_2O_3})$

:::formula
$1\ \mathrm{IO_3^-} \rightarrow 3\ \mathrm{I_2} \rightarrow 6\ \mathrm{S_2O_3^{2-}}$, $\quad c = \dfrac{n(\mathrm{S_2O_3^{2-}})}{V(\mathrm{S_2O_3^{2-}})}$
:::

**Rešitev:**

1. Iodate in the flask: $\dfrac{0.1070}{214.00} = 0.0005000$, i.e. $0.5000\ \mathrm{mmol}$.
2. The aliquot contains one tenth: $0.05000\ \mathrm{mmol}$ of $\mathrm{IO_3^-}$.
3. One iodate releases three molecules of iodine: $3 \cdot 0.05000 = 0.1500$, i.e. $0.1500\ \mathrm{mmol}$ of $\mathrm{I_2}$.
4. Each $\mathrm{I_2}$ uses up two thiosulfates: $2 \cdot 0.1500 = 0.3000$, i.e. $0.3000\ \mathrm{mmol}$.
5. Concentration: $\dfrac{0.3000}{29.85} = 0.01005$.
6. Answer: the concentration of the thiosulfate is $0.01005\ \mathrm{mol/L}$.

### Example 3: oxygen in a lake after a hot day

With the standardised thiosulfate from Example 2 we determine the oxygen in the surface layer of a lake in the afternoon, when the water has warmed to $25\,^\circ\mathrm{C}$. A sample of $200.0\ \mathrm{mL}$ is treated by the Winkler method, and the iodine released uses up $19.90\ \mathrm{mL}$ of thiosulfate. What is the mass concentration of oxygen, and what percentage of saturation is this if water at $25\,^\circ\mathrm{C}$ dissolves at most $8.26\ \mathrm{mg/L}$ of oxygen? The next morning, at the same temperature, the saturation is only $40\ \%$. How many mL of the same thiosulfate will an equal sample use up?

**Podatki:** $V(\text{sample}) = 200.0\ \mathrm{mL}$, $c(\mathrm{S_2O_3^{2-}}) = 0.01005\ \mathrm{mol/L}$, $V(\mathrm{S_2O_3^{2-}}) = 19.90\ \mathrm{mL}$, $M(\mathrm{O_2}) = 32.00\ \mathrm{g/mol}$, $\gamma_{\text{sat}} = 8.26\ \mathrm{mg/L}$, morning saturation $40\ \%$
**Iščemo:** $\gamma(\mathrm{O_2})$, saturation in $\%$ and the morning consumption of thiosulfate

:::formula
$n(\mathrm{O_2}) = \dfrac{n(\mathrm{S_2O_3^{2-}})}{4}$, $\quad \gamma(\mathrm{O_2}) = \dfrac{n(\mathrm{O_2})\,M(\mathrm{O_2})}{V(\text{sample})}$, $\quad \text{saturation} = \dfrac{\gamma(\mathrm{O_2})}{\gamma_{\text{sat}}} \cdot 100\ \%$, $\quad V = \dfrac{n(\mathrm{S_2O_3^{2-}})}{c(\mathrm{S_2O_3^{2-}})}$
:::

**Rešitev:**

1. Thiosulfate: $0.01005 \cdot 19.90 \approx 0.2000$, i.e. $0.2000\ \mathrm{mmol}$.
2. One $\mathrm{O_2}$ uses up four thiosulfates via two $\mathrm{I_2}$: $\dfrac{0.2000}{4} = 0.05000$, i.e. $0.05000\ \mathrm{mmol}$ of oxygen.
3. Mass of oxygen: $0.05000 \cdot 32.00 = 1.600$, i.e. $1.600\ \mathrm{mg}$ in $0.2000\ \mathrm{L}$.
4. $\gamma(\mathrm{O_2}) = 1.600\ \mathrm{mg} / 0.2000\ \mathrm{L} = 8.00\ \mathrm{mg/L}$, saturation $8.00 / 8.26 \cdot 100\ \% \approx 97\ \%$.
5. The morning, the reverse route: $\gamma = 0.40 \cdot 8.26 = 3.304\ \mathrm{mg/L}$, so $0.2000\ \mathrm{L}$ contains $0.6608\ \mathrm{mg}$ of oxygen, which is $0.6608 / 32.00 = 0.02065\ \mathrm{mmol}$.
6. There is four times as much thiosulfate: $4 \cdot 0.02065 = 0.08260\ \mathrm{mmol}$, volume $0.08260 / 0.01005 \approx 8.22\ \mathrm{mL}$.
7. Answer: in the afternoon the water contains $8.00\ \mathrm{mg/L}$ of oxygen ($97\ \%$ of saturation), because algae produce it during the day; in the morning, after algae and decomposition have consumed it overnight, the same sample would use up only $8.22\ \mathrm{mL}$ of thiosulfate. Fish suffocate at night and in the morning.

## Pogoste napake

- **“Always 1 : 1”.** Luka carried the ratio over from acid–base titrations and EDTA. In redox titrations the ratio is determined by the number of electrons: $\mathrm{MnO_4^-}$ accepts 5, $\mathrm{Fe^{2+}}$ donates 1. First balance the electrons, only then calculate the amounts.
- **Acidifying with $\mathrm{HCl}$.** “An acid is an acid.” Permanganate also oxidises chloride, so we use too much titrant and get a result that is too high. In permanganometry we acidify with $\mathrm{H_2SO_4}$.
- **Starch at the start.** An early indicator seems safer. At a high iodine concentration, however, iodine becomes trapped in the starch and is released slowly, so the end point is delayed. Add starch when the colour is pale yellow.
- **Winkler 1 : 2.** Because $\mathrm{I_2}$ uses up two thiosulfates, students write $n(\mathrm{O_2}) = n(\mathrm{S_2O_3^{2-}})/2$. They forget that one $\mathrm{O_2}$ releases two $\mathrm{I_2}$. Correct: $n(\mathrm{O_2}) = n(\mathrm{S_2O_3^{2-}})/4$.
- **Confusing iodometry and iodimetry.** In iodometry the analyte is an oxidising agent and the titrant is thiosulfate; in iodimetry the analyte is a reducing agent and the titrant is iodine. First ask yourself: does the analyte release iodine or consume it?

## Povzetek

- A redox titration is based on electron transfer; the ratio follows from equating the electrons in the half-reactions and is not automatically 1 : 1.
- The Nernst equation $E = E^\circ + \dfrac{0.0592\ \mathrm{V}}{n}\log\dfrac{[\mathrm{ox}]}{[\mathrm{red}]}$ is the redox twin of the Henderson–Hasselbalch equation; a larger difference in $E^\circ$ gives a higher jump.
- Permanganometry: $\mathrm{KMnO_4}$ in $\mathrm{H_2SO_4}$, self-indicator (permanent pink), $n(\mathrm{Fe^{2+}}) = 5\,n(\mathrm{MnO_4^-})$, standardisation with oxalate (2 : 5).
- Iodometry: oxidising agent + excess $\mathrm{I^-}$ → $\mathrm{I_2}$, titration with thiosulfate ($\mathrm{I_2} : \mathrm{S_2O_3^{2-}} = 1 : 2$), starch just before the end; thiosulfate is standardised with $\mathrm{KIO_3}$ (1 : 6).
- Winkler: $n(\mathrm{S_2O_3^{2-}}) = 4\,n(\mathrm{O_2})$.

## Za izpit

You must be able to state:

- the definitions of oxidising agent, reducing agent and half-reaction, and the rule $z_\mathrm{red}\,n(\text{reducing agent}) = z_\mathrm{ox}\,n(\text{oxidising agent})$ at the equivalence point;
- the Nernst equation with its conditions (equilibrium, temperature, activities, the effect of $\mathrm{H^+}$);
- the derivation of the potential at the equivalence point $E_\mathrm{EP} = \dfrac{z_1E^\circ_1 + z_2E^\circ_2}{z_1 + z_2}$ and the condition under which it holds;
- the derivation of $\log K = z\,\Delta E^\circ / 0.0592\ \mathrm{V}$ and when a reaction is quantitative;
- the stoichiometry of permanganometry, iodometry and the Winkler method.

### Task 1

A $\mathrm{KMnO_4}$ solution is standardised with $0.1340\ \mathrm{g}$ of $\mathrm{Na_2C_2O_4}$ ($M = 134.00\ \mathrm{g/mol}$) in $\mathrm{H_2SO_4}$ at $70\,^\circ\mathrm{C}$; we use $20.15\ \mathrm{mL}$. Then $0.2000\ \mathrm{g}$ of limestone is dissolved in acid, the calcium is precipitated as $\mathrm{CaC_2O_4}$, and the precipitate is washed and dissolved in $\mathrm{H_2SO_4}$. The oxalate released uses up $31.40\ \mathrm{mL}$ of permanganate. Calculate the mass fraction of $\mathrm{CaCO_3}$ in the limestone ($M(\mathrm{CaCO_3}) = 100.09\ \mathrm{g/mol}$).

**Rešitev:**

1. Oxalate for the standardisation: $0.1340 / 134.00 = 0.001000\ \mathrm{mol} = 1.000\ \mathrm{mmol}$.
2. Permanganate accepts $5$ electrons and oxalate donates $2$, so $5\,n(\mathrm{MnO_4^-}) = 2\,n(\mathrm{C_2O_4^{2-}})$: $n(\mathrm{MnO_4^-}) = \tfrac25 \cdot 1.000 = 0.4000\ \mathrm{mmol}$.
3. $c(\mathrm{KMnO_4}) = 0.4000 / 20.15 = 0.019851\ \mathrm{mol/L}$.
4. In the analysis: $n(\mathrm{MnO_4^-}) = 0.019851 \cdot 31.40 = 0.62332\ \mathrm{mmol}$.
5. Oxalate: $n(\mathrm{C_2O_4^{2-}}) = \tfrac52 \cdot 0.62332 = 1.5583\ \mathrm{mmol}$. In $\mathrm{CaC_2O_4}$ the ratio is $1 : 1$, so there is the same amount of Ca and of $\mathrm{CaCO_3}$.
6. $m(\mathrm{CaCO_3}) = 1.5583 \cdot 100.09 = 155.97\ \mathrm{mg}$.
7. $w = 155.97 / 200.0 \cdot 100 = 77.99$.
8. Answer: the limestone contains $77.99\ \%$ $\mathrm{CaCO_3}$. Calcium itself is not redox active; we determined it indirectly via oxalate.

### Task 2

Explain when the redox reaction $\mathrm{ox_1 + red_2 \rightarrow red_1 + ox_2}$, in which each couple exchanges $z$ electrons, is at least $99.9\ \%$ complete at the equivalence point. Derive the condition for $\Delta E^\circ$ and apply it to the titration of $\mathrm{Fe^{2+}}$ with $\mathrm{Ce^{4+}}$ (formal potential, i.e. the potential at $[\mathrm{Ce^{4+}}] = [\mathrm{Ce^{3+}}]$ in $1\ \mathrm{mol/L}$ $\mathrm{H_2SO_4}$: $E^\circ{}' = 1.44\ \mathrm{V}$; $E^\circ(\mathrm{Fe^{3+}/Fe^{2+}}) = 0.77\ \mathrm{V}$). Also calculate the potential at the equivalence point.

**Rešitev:**

1. At equilibrium the potentials of the two couples are equal: $E^\circ_1 + \dfrac{0.0592}{z}\log\dfrac{[\mathrm{ox_1}]}{[\mathrm{red_1}]} = E^\circ_2 + \dfrac{0.0592}{z}\log\dfrac{[\mathrm{ox_2}]}{[\mathrm{red_2}]}$.
2. Rearranging: $\log K = \log\dfrac{[\mathrm{red_1}][\mathrm{ox_2}]}{[\mathrm{ox_1}][\mathrm{red_2}]} = \dfrac{z(E^\circ_1 - E^\circ_2)}{0.0592\ \mathrm{V}}$.
3. At the equivalence point the initial amounts are equal. If $99.9\ \%$ has reacted, then $[\mathrm{red_1}] = [\mathrm{ox_2}] = 0.999\,c$ and $[\mathrm{ox_1}] = [\mathrm{red_2}] = 0.001\,c$.
4. Therefore we must have $K \geq (0.999/0.001)^2 \approx 10^6$, i.e. $\dfrac{z\,\Delta E^\circ}{0.0592\ \mathrm{V}} \geq 6$ and $\Delta E^\circ \geq \dfrac{6 \cdot 0.0592}{z}\ \mathrm{V} \approx \dfrac{0.36}{z}\ \mathrm{V}$.
5. For $\mathrm{Ce^{4+}/Fe^{2+}}$, $z = 1$ and $\Delta E^\circ = 1.44 - 0.77 = 0.67\ \mathrm{V}$, which is more than $0.36\ \mathrm{V}$; $\log K = 0.67/0.0592 \approx 11.3$.
6. Potential at the equivalence point: $E_\mathrm{EP} = \dfrac{0.77 + 1.44}{2}\ \mathrm{V} \approx 1.11\ \mathrm{V}$, in the middle of the jump, because both couples exchange one electron each.
7. Answer: the reaction is quantitative if $\Delta E^\circ \geq 0.36\ \mathrm{V}/z$; the cerimetric titration of iron meets this condition ($0.67\ \mathrm{V}$, $K \approx 10^{11.3}$), the potential at the equivalence point is about $1.11\ \mathrm{V}$, and the curve is symmetrical.

## Drugače: Na sliki

Put the two curves side by side. In the titration of a weak acid with a base the pH first rises slowly, at the halfway point it equals $\mathrm{p}K_a$, and then it jumps. In the titration of $\mathrm{Fe^{2+}}$ with permanganate (in $1\ \mathrm{mol/L}$ acid) it is the same, except that the potential rises on the vertical axis:

| fraction titrated | potential $E$ | what determines it |
|---|---|---|
| 50 % | $0.77\ \mathrm{V}$ | the $\mathrm{Fe^{3+}/Fe^{2+}}$ couple, both forms equally represented |
| 100 % | $\approx 1.39\ \mathrm{V}$ | equivalence point |
| 200 % | $\approx 1.51\ \mathrm{V}$ | the $\mathrm{MnO_4^-/Mn^{2+}}$ couple, both forms equally represented |

The potential at the equivalence point is a weighted mean: $\dfrac{1 \cdot 0.77 + 5 \cdot 1.51}{6}\ \mathrm{V} \approx 1.39\ \mathrm{V}$. Because permanganate exchanges more electrons, the point is not in the middle of the jump but closer to $1.51\ \mathrm{V}$. The curve is therefore asymmetrical, which you do not see in a 1 : 1 titration.

The potential on a scale:

:::risba skica
opis: A scale of standard potentials E° from 0 to 1.6 V. From left to right the couples are: tetrathionate/thiosulfate at 0.08 V, iodine/iodide at 0.54 V, Fe³⁺/Fe²⁺ at 0.77 V and MnO₄⁻/Mn²⁺ at 1.51 V. The stronger reducing agents are on the left, the stronger oxidising agents on the right.
območje: 0; 0 .. 20; 3,8
puščica: 0,2; 1,2 -> 17,4; 1,2
napis: 17,4; 1,2 | E°/V | desno
črta: 1,3; 1,2 -> 1,3; 2,6 | črtkano siva
črta: 15,6; 1,2 -> 15,6; 2,6 | črtkano siva
točka: 1,3; 1,2 | | | modra
točka: 5,9; 1,2 | | | modra
točka: 8,2; 1,2 | | | modra
točka: 15,6; 1,2 | | | modra
napis: 1,3; 1 | 0,08 | pod
napis: 5,9; 1 | 0,54 | pod
napis: 8,2; 1 | 0,77 | pod
napis: 15,6; 1 | 1,51 | pod
napis: 1,3; 2,6 | S₄O₆²⁻/S₂O₃²⁻ | nad desno
napis: 5,9; 1,4 | I₂/I⁻ | nad
napis: 8,2; 1,4 | Fe³⁺/Fe²⁺ | nad desno
napis: 15,6; 2,6 | MnO₄⁻/Mn²⁺ | nad levo
podnapis: E° in volts: stronger reducing agent on the left, stronger oxidising agent on the right
:::

Every oxidising agent oxidises all the reducing agents that lie to its left on the scale. That is why iodine oxidises thiosulfate, and permanganate oxidises iron (and unfortunately also chloride at $1.36\ \mathrm{V}$).

## Drugače: Uporaba v stroki

- **Oxygen and BOD.** The Winkler method is the reference method for dissolved oxygen; laboratories use it to check optical and electrochemical oxygen probes. The biochemical oxygen demand ($\mathrm{BOD_5}$) is obtained as the difference in oxygen before and after a five-day incubation of the sample in the dark at $20\,^\circ\mathrm{C}$.
- **Organic load of water.** The permanganate index of drinking water is permanganometry: the sample is boiled with a known excess of $\mathrm{KMnO_4}$ in $\mathrm{H_2SO_4}$, then oxalate is added and its excess is back-titrated with permanganate. For waste water the chemical oxygen demand (COD) is determined with dichromate, and the excess is titrated with $\mathrm{Fe^{2+}}$ using ferroin.
- **Food.** The peroxide value of oils (the degree of rancidity) is iodometry: peroxides release iodine from $\mathrm{KI}$, and this is titrated with thiosulfate.
- **Pharmacy.** Ascorbic acid in active ingredients and tablets is determined by iodimetry with starch, and water in active ingredients by Karl Fischer titration, in which iodine oxidises $\mathrm{SO_2}$ only in the presence of water.

## Preveri se

? We add $\mathrm{KI}$ and acid to a sample containing an unknown oxidising agent. How does this iodometric determination work?
- The analyte is a reducing agent, which is titrated directly with iodine solution.
~ That is iodimetry. In iodometry the analyte releases iodine, it does not consume it.
+ The analyte is an oxidising agent that releases iodine from excess $\mathrm{I^-}$; the iodine is titrated with thiosulfate.
- The excess of $\mathrm{KI}$ must be measured accurately to $0.01\ \mathrm{mL}$.
~ The measured quantity of $\mathrm{KI}$ does not affect the result, since it is in excess. What we measure accurately is the thiosulfate.
- Starch is added at the start so that we do not miss the end point.
~ At the start there is a lot of iodine and it becomes trapped in the starch; the end point is delayed.
> The oxidising agent releases an equivalent amount of $\mathrm{I_2}$, and thiosulfate measures it.

? $25.00\ \mathrm{mL}$ of a $\mathrm{Fe^{2+}}$ solution uses up $15.00\ \mathrm{mL}$ of $\mathrm{KMnO_4}$ with a concentration of $0.01000\ \mathrm{mol/L}$. What is $c(\mathrm{Fe^{2+}})$?
- $0.006000\ \mathrm{mol/L}$
~ This is the ratio 1 : 1. Permanganate accepts five electrons, so you multiply the amount by 5.
- $0.001200\ \mathrm{mol/L}$
~ You divided by 5. There is five times more iron, not permanganate.
+ $0.03000\ \mathrm{mol/L}$
> $n(\mathrm{Fe^{2+}}) = 5 \cdot 0.01000 \cdot 15.00 = 0.7500\ \mathrm{mmol}$, $c = 0.7500\ \mathrm{mmol} / 25.00\ \mathrm{mL} = 0.03000\ \mathrm{mol/L}$.

? For $100.0\ \mathrm{mL}$ of a river sample and $12.00\ \mathrm{mL}$ of thiosulfate ($0.01000\ \mathrm{mol/L}$) the laboratory technician of an angling club wrote: $n(\mathrm{O_2}) = 0.1200/2 = 0.06000\ \mathrm{mmol}$, $\gamma(\mathrm{O_2}) = 19.2\ \mathrm{mg/L}$. Is the calculation correct?
- There is no mistake; $19.2\ \mathrm{mg/L}$ is a usual value for a river.
~ At room temperature water dissolves only about $8$–$10\ \mathrm{mg/L}$ of oxygen, so the result is impossible.
- She forgot to convert mL to L, so the result is ten times too large.
~ The units are correct; the mistake is in the stoichiometry.
+ She should have divided by 4, because one $\mathrm{O_2}$ releases two $\mathrm{I_2}$; the correct value is $9.60\ \mathrm{mg/L}$.
> $n(\mathrm{O_2}) = 0.1200/4 = 0.03000\ \mathrm{mmol}$, $\gamma = 0.03000 \cdot 32.00\ \mathrm{mg} / 0.1000\ \mathrm{L} = 9.60\ \mathrm{mg/L}$.

? Compare permanganometry and an acid–base titration. Which statement is true?
- In both, the titrant : analyte ratio is always 1 : 1.
~ In a redox titration the ratio follows from the number of electrons; for $\mathrm{MnO_4^-}$ and $\mathrm{Fe^{2+}}$ it is 1 : 5.
+ In permanganometry the titrant itself acts as the indicator, whereas in an acid–base titration we need an added dye.
- In both, the titration curve follows the pH.
~ In a redox titration we follow the potential $E$, not the pH.
> $\mathrm{MnO_4^-}$ is purple, $\mathrm{Mn^{2+}}$ almost colourless, so the first drop in excess colours the solution pink.

? When a lake is sampled for the Winkler method, an air bubble remains in the bottle. How does this affect the result?
- Not at all; the bubble is too small to have an effect.
~ Oxygen from the bubble ($21\ \%$ of air) dissolves during the treatment and reacts with $\mathrm{Mn(OH)_2}$.
+ The result will be too high, because oxygen from the air also dissolves in the sample.
- The result will be too low, because oxygen escapes into the bubble.
~ Oxygen does not escape: $\mathrm{Mn(OH)_2}$ binds it, and the air in the bubble contains more oxygen than an equal volume of water.
> $\mathrm{Mn(OH)_2}$ binds all the available oxygen, including that from the bubble, so more thiosulfate is used up.

:::simboli
K_a | acid constant | | mol/L |
\mathrm{p}K_a | negative logarithm of the acid constant | \mathrm{p}K_a = -\log K_a | – | acid strength: the smaller the pKₐ, the stronger the acid
\mathrm{pH} | pH of the solution | \mathrm{pH} = \mathrm{p}K_a + \log\frac{[\mathrm{A^-}]}{[\mathrm{HA}]} | – | Henderson–Hasselbalch equation
E | electrode potential | E = E^\circ + \frac{0.0592\ \mathrm{V}}{n}\log\frac{[\mathrm{ox}]}{[\mathrm{red}]} | V | here n is the number of electrons exchanged; E° is the standard potential
n | amount of substance | | mol | in the Nernst equation: number of electrons exchanged
z_\mathrm{red} | number of electrons donated by one particle of the reducing agent | | – | Fe²⁺: 1, C₂O₄²⁻: 2
z_\mathrm{ox} | number of electrons accepted by one particle of the oxidising agent | | – | MnO₄⁻ in acidic solution: 5
c | amount concentration | c = \dfrac{n(\mathrm{S_2O_3^{2-}})}{V(\mathrm{S_2O_3^{2-}})} | mol/L
V | volume of titrant used | | mL
w | mass fraction of iron in the sample | w(\mathrm{Fe}) = \dfrac{n(\mathrm{Fe})\,M(\mathrm{Fe})}{m(\text{sample})} | –
M | molar mass | | g/mol
m | mass of the sample | | g
\gamma | mass concentration of oxygen | \gamma(\mathrm{O_2}) = \dfrac{n(\mathrm{O_2})\,M(\mathrm{O_2})}{V(\text{sample})} | mg/L
\gamma_{\text{sat}} | mass concentration of oxygen in saturated water | | mg/L | depends on temperature; at 25 °C 8.26 mg/L
:::
