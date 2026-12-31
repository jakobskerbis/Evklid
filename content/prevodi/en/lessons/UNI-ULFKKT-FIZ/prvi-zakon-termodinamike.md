---
izvirnik: 6bdf59385823
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Saw a dry board with a handsaw for half a minute, then carefully touch the blade: it is warm, although you did not hold it over a flame. A drill bit warms up in the same way after drilling into concrete, and so does sandpaper after sanding wood. The saw blade received its energy from the **work** of your hands; you would achieve the same temperature rise with **heat**, if you placed it on a hotplate for a moment. Both change the **internal energy** of a body, and no energy is lost in the process. The first law of thermodynamics is this conservation of energy, extended to heat. We use it to calculate the energy balance of compressors, engines, refrigerators, chemical reactions (calorimetry, enthalpies), organisms and the rising air from which clouds form.

## Razlaga

### From mechanical energy to internal energy

From mechanics you know the theorem on kinetic and potential energy: the work of external forces changes the mechanical energy of a body, while with friction energy seems to “disappear”. The first law shows where it goes: into internal energy. The differences between the old law and the new one:

| | mechanics | thermodynamics |
|---|---|---|
| which energy | $W_k + W_p$ of the body as a whole | internal energy $W_n$ (motion and bonds of the particles) |
| how we change it | by work | by work **and** by heat |
| friction | energy is “lost” | the energy remains, it increases $W_n$ |
| law | $A = \Delta W_k + \Delta W_p$ | $\Delta W_n = Q + A$ |

### Concepts and the work of a gas

**1. System and surroundings.** The system is the part of the world we are observing (gas in a cylinder, a reaction mixture, an organism); everything else is the surroundings. A **closed** system exchanges energy with its surroundings but not matter; an **isolated** system exchanges nothing. The state of a system is described by **state variables** ($p$, $V$, $T$, $n$). A quantity that depends only on the state, and not on how we reached that state, is a **state function**. Internal energy is a state function; work and heat are not: they depend on the path.

**2. Internal energy.** The internal energy $W_n$ (in chemistry and engineering $U$) is the sum of the kinetic energies of the random motion of the particles and the potential energies of their mutual bonds. The **molar heat capacity at constant volume** is $C_V = \frac{1}{n}\left(\frac{\partial W_n}{\partial T}\right)_V$, and the **molar heat capacity at constant pressure** $C_p$ is the heat that one mole receives at constant pressure per kelvin of temperature rise, so $Q_p = nC_p\Delta T$. The internal energy of an ideal gas depends only on temperature (in free expansion into a vacuum its temperature does not change). Let an ideal gas have constant $C_V$; then $W_n = nC_VT$ (up to a constant), so

$$\Delta W_n = nC_V\Delta T \quad\text{for every process of an ideal gas,}$$

even when the volume is not constant.

**3. Work in a change of volume.** Gas in a cylinder with a piston of area $S$ acts on the piston with a force $pS$. When the piston moves by $\mathrm{d}x$, the gas does work $pS\,\mathrm{d}x = p\,\mathrm{d}V$. In general, the work received by the gas is $A = -\int p_\text{ext}\,\mathrm{d}V$. In a **quasi-static (reversible)** process the gas is in equilibrium at all times and the external pressure equals the pressure of the gas, so the work that the **gas receives** from the surroundings is

$$A = -\int_{V_1}^{V_2} p\,\mathrm{d}V.$$

In compression ($\mathrm{d}V < 0$) the gas receives work ($A > 0$), in expansion it gives it out ($A < 0$). The work done by the gas is $A' = -A = \int p\,\mathrm{d}V$ and equals the **area under the curve** in the $p(V)$ diagram. At constant pressure $A = -p\,\Delta V$.

:::premisli
A gas expands from $1\,\mathrm{L}$ to $3\,\mathrm{L}$. When does it do more work: if the pressure stays at $2\,\mathrm{bar}$ throughout, or if it falls uniformly from $2\,\mathrm{bar}$ to $1\,\mathrm{bar}$ during the expansion?
---
At constant pressure: the area under the curve in the $p(V)$ diagram is larger, because the pressure stays at its highest value throughout. Work therefore depends not only on the initial and final volume but on the path, so work is not a state function.
:::

### The first law and special processes

**4. Heat.** Heat $Q$ is energy that passes between bodies because of a temperature difference. It is positive when the system **receives** it. Heat is not something that a body “contains”; a body has internal energy, and heat is only a way of transferring it.

**5. The first law of thermodynamics.** Let a closed system go from state 1 to state 2 and in doing so receive heat $Q$ and work $A$. Then the change in internal energy (final minus initial) is

$$\Delta W_n = Q + A,$$

and for a small change $\mathrm{d}W_n = \delta Q + \delta A$. The content of the law is not just a balance: $Q$ and $A$ each depend on the path, but their sum depends only on the initial and final states, so a state function $W_n$ exists. A consequence: for a cyclic process $Q + A = 0$, so a machine that would deliver work in a cycle without receiving heat (a perpetual motion machine of the first kind) is impossible.

This is the sign convention also used by IUPAC and in chemistry ($\Delta U = q + w$). In mechanical engineering people often write $\Delta U = Q - W$, where $W$ is the work **done by** the system; the physics is the same, only the sign of the work is reversed. In every problem, first find out which convention you are using.

**6. Special processes of an ideal gas.** For $n$ moles of an ideal gas:

- **Isochoric** ($V$ constant): $A = 0$, $Q = \Delta W_n = nC_V\Delta T$.
- **Isobaric** ($p$ constant): $A = -p\Delta V = -nR\Delta T$, $Q = nC_p\Delta T$, $\Delta W_n = nC_V\Delta T$. The first law gives $Q = \Delta W_n - A = nC_V\Delta T + nR\Delta T$; comparison with $Q = nC_p\Delta T$ gives **Mayer's relation** $C_p = C_V + R$.
- **Isothermal** ($T$ constant): $\Delta W_n = 0$, so $Q = -A$. In a reversible process $p = nRT/V$, so

$$A = -\int_{V_1}^{V_2}\frac{nRT}{V}\,\mathrm{d}V = -nRT\ln\frac{V_2}{V_1}.$$

  In isothermal expansion the gas converts all the heat it receives into work.
- **Adiabatic** (no exchange of heat, $Q = 0$): $\Delta W_n = A$. In compression the gas warms up, in expansion it cools down. For a slow (reversible) adiabatic process

$$pV^\kappa = \text{const.}, \qquad TV^{\kappa - 1} = \text{const.}, \qquad \kappa = \frac{C_p}{C_V}.$$

  Derivation (ideal gas, reversible, constant $C_V$): from $\delta Q = 0$ it follows that $nC_V\,\mathrm{d}T = -p\,\mathrm{d}V = -\frac{nRT}{V}\mathrm{d}V$. Since $R/C_V = (C_p - C_V)/C_V = \kappa - 1$, we have $\frac{\mathrm{d}T}{T} = -(\kappa - 1)\frac{\mathrm{d}V}{V}$; integration gives $TV^{\kappa-1} = \text{const.}$, and with $T = pV/(nR)$ also $pV^\kappa = \text{const.}$

  The work is $A = \Delta W_n = nC_V(T_2 - T_1) = \dfrac{p_2V_2 - p_1V_1}{\kappa - 1}$, because $nC_VT = \frac{C_V}{R}pV = \frac{pV}{\kappa - 1}$.

The adiabatic process is a good model for fast processes in which heat has no time to flow (compression in an engine, the propagation of sound, rising air), or for well-insulated systems. Since $\kappa > 1$, an adiabat in the $p(V)$ diagram is steeper than the isotherm through the same point.

:::premisli
The same gas is once in a rigid cylinder and once in a cylinder with a freely moving piston. We heat both by the same $\Delta T$. Which needs more heat, and where does the difference go?
---
At constant pressure the gas expands as it is heated and does work on the surroundings ($nR\Delta T$). The heat must cover the same increase in internal energy $nC_V\Delta T$ and this work as well, so $C_p = C_V + R$.
:::

### Enthalpy and cyclic processes

**7. Enthalpy.** **Enthalpy** is the state function $H = W_n + pV$. **Proposition:** if a closed system goes from one state to another at constant pressure $p$, equal to the external pressure, and does only pressure-volume work, then $\Delta H = Q_p$. *Proof:* $A = -p\Delta V$, so $Q_p = \Delta W_n - A = \Delta W_n + p\Delta V = \Delta(W_n + pV) = \Delta H$, because $p$ is constant. Chemical reactions in an open beaker take place at constant pressure, which is why tables in chemistry list reaction enthalpies.

**8. Cyclic process.** In a cyclic process the system returns to its initial state, so $\Delta W_n = 0$ and $Q_{\text{tot}} = -A_{\text{tot}}$. The work done by the gas in one cycle is the area enclosed by the cycle in the $p(V)$ diagram. Heat engines are based on this (more in the lesson on the second law of thermodynamics).

## Rešeni primeri

### Example 1 (easier)

The air in the pneumatic cylinder of a joiner's press expands at a constant pressure of $1.0 \cdot 10^5\,\mathrm{Pa}$ from $2.0\,\mathrm{L}$ to $5.0\,\mathrm{L}$ and receives $800\,\mathrm{J}$ of heat in doing so. How much work does the air receive, and by how much does its internal energy change?

**Podatki:** $p = 1.0 \cdot 10^5\,\mathrm{Pa}$, $V_1 = 2.0\,\mathrm{L}$, $V_2 = 5.0\,\mathrm{L}$, $Q = +800\,\mathrm{J}$
**Iščemo:** the work $A$ and the change in internal energy $\Delta W_n$

:::formula
$A = -p\,\Delta V$, $\Delta W_n = Q + A$
:::

**Rešitev:**

1. $\Delta V = 3.0\,\mathrm{L} = 3.0 \cdot 10^{-3}\,\mathrm{m^3}$; in cubic metres, so that the work is in joules.
2. $A = -1.0 \cdot 10^5\,\mathrm{Pa} \cdot 3.0 \cdot 10^{-3}\,\mathrm{m^3} = -300\,\mathrm{J}$; the gas does $300\,\mathrm{J}$ of work on the surroundings.
3. By the first law you add the heat received and the work received: $\Delta W_n = 800\,\mathrm{J} - 300\,\mathrm{J} = 500\,\mathrm{J}$.
4. Answer: the gas receives work $-300\,\mathrm{J}$ (it itself does $300\,\mathrm{J}$ of work), and its internal energy increases by $500\,\mathrm{J}$.

### Example 2

$0.50\,\mathrm{mol}$ of an ideal gas expands slowly from $10\,\mathrm{L}$ to $30\,\mathrm{L}$ at a constant temperature of $300\,\mathrm{K}$. How much work does the gas do, how much heat does it receive and what is the change in internal energy? What is the final pressure?

**Podatki:** $n = 0.50\,\mathrm{mol}$, $T = 300\,\mathrm{K}$ (constant), $V_1 = 10\,\mathrm{L}$, $V_2 = 30\,\mathrm{L}$, $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** the work done by the gas $A' = -A$, the heat $Q$, $\Delta W_n$, the final pressure $p_2$

:::formula
$A = -nRT\ln\dfrac{V_2}{V_1}$, $\Delta W_n = 0$, $Q = -A$, $p = \dfrac{nRT}{V}$
:::

**Rešitev:**

1. $nRT = 0.50 \cdot 8.314 \cdot 300\,\mathrm{J} \approx 1247\,\mathrm{J}$; this product appears both in the work and in the pressure, so we calculate it first.
2. $A = -1247\,\mathrm{J} \cdot \ln 3 = -1247\,\mathrm{J} \cdot 1.099 \approx -1370\,\mathrm{J}$; the gas does $A' \approx 1370\,\mathrm{J}$ of work.
3. The temperature is constant, so $\Delta W_n = 0$ and $Q = -A \approx +1370\,\mathrm{J}$.
4. The final pressure from the ideal gas equation: $p_2 = 1247\,\mathrm{J} / 0.030\,\mathrm{m^3} \approx 4.16 \cdot 10^4\,\mathrm{Pa}$ (a third of the initial $1.25 \cdot 10^5\,\mathrm{Pa}$).
5. Answer: the gas does approximately $1.37\,\mathrm{kJ}$ of work and receives exactly as much heat; the internal energy does not change, and the final pressure is approximately $41.6\,\mathrm{kPa}$.

### Example 3 (harder)

In the cylinder of a diesel engine, air (an ideal diatomic gas, $\kappa = 1.40$) with volume $1.0\,\mathrm{L}$, pressure $1.0 \cdot 10^5\,\mathrm{Pa}$ and temperature $300\,\mathrm{K}$ is rapidly (adiabatically) compressed to $0.10\,\mathrm{L}$. What are the final temperature and pressure? How much work does the air receive? Compare with isothermal compression to the same volume. What compression ratio would be needed for the air to be heated to $800\,\mathrm{K}$?

**Podatki:** $V_1 = 1.0\,\mathrm{L}$, $p_1 = 1.0 \cdot 10^5\,\mathrm{Pa}$, $T_1 = 300\,\mathrm{K}$, $V_2 = 0.10\,\mathrm{L}$, $\kappa = 1.40$, $Q = 0$, $R = 8.314\,\mathrm{J/(mol\,K)}$, $T_2' = 800\,\mathrm{K}$
**Iščemo:** $T_2$, $p_2$, the work $A$; for comparison, $p_2$ and $A$ in isothermal compression; the ratio $V_1/V_2$ for $T_2'$

:::formula
$T_2 = T_1\left(\dfrac{V_1}{V_2}\right)^{\kappa - 1}$, $p_2 = p_1\left(\dfrac{V_1}{V_2}\right)^{\kappa}$, $A = \Delta W_n = \dfrac{p_2V_2 - p_1V_1}{\kappa - 1}$; isothermal $A = nRT\ln\dfrac{V_1}{V_2}$; in reverse $\dfrac{V_1}{V_2} = \left(\dfrac{T_2'}{T_1}\right)^{1/(\kappa - 1)}$
:::

**Rešitev:**

1. The compression ratio is $V_1/V_2 = 10$; it appears in both adiabatic equations.
2. From $TV^{\kappa-1} = \text{const.}$: $T_2 = 300\,\mathrm{K} \cdot 10^{0.40} \approx 300\,\mathrm{K} \cdot 2.512 \approx 754\,\mathrm{K}$ (about $480\,^\circ\mathrm{C}$).
3. From $pV^\kappa = \text{const.}$: $p_2 = 1.0 \cdot 10^5\,\mathrm{Pa} \cdot 10^{1.40} \approx 2.51 \cdot 10^6\,\mathrm{Pa}$ (about $25\,\mathrm{bar}$).
4. $p_1V_1 = 100\,\mathrm{J}$, $p_2V_2 = 2.512 \cdot 10^6 \cdot 1.0 \cdot 10^{-4}\,\mathrm{J} \approx 251\,\mathrm{J}$, so $A = (251 - 100)/0.40\,\mathrm{J} \approx 378\,\mathrm{J}$; since $Q = 0$, all this work equals $\Delta W_n$.
5. Check: $n = p_1V_1/(RT_1) \approx 0.0401\,\mathrm{mol}$, $\Delta W_n = n\cdot\tfrac{5}{2}R\cdot(754 - 300)\,\mathrm{K} \approx 378\,\mathrm{J}$. ✓
6. Isothermal: $p_2 = 10\,p_1 = 1.0 \cdot 10^6\,\mathrm{Pa}$, $A = p_1V_1\ln 10 = 100\,\mathrm{J} \cdot 2.303 \approx 230\,\mathrm{J}$; the gas would give out this energy as heat as it was being compressed.
7. The reverse question: we solve the equation $TV^{\kappa-1} = \text{const.}$ for the ratio, $V_1/V_2 = (800/300)^{1/0.40} = 2.667^{2.5} \approx 11.6$. The temperature grows only as the power $0.40$ of the compression ratio, so for a temperature $46\,\mathrm{K}$ higher we need a ratio $16\,\%$ larger.
8. Answer: in adiabatic compression the air is heated to approximately $754\,\mathrm{K}$, the pressure rises to approximately $2.5 \cdot 10^6\,\mathrm{Pa}$, and the air receives approximately $378\,\mathrm{J}$ of work, all of which is stored in its internal energy. Isothermal compression would require only $230\,\mathrm{J}$ and give $10\,\mathrm{bar}$. For $800\,\mathrm{K}$ a compression ratio of about $11.6$ would be needed. The high temperature after adiabatic compression ignites the injected fuel.

### Example 4: your turn

The pneumatic cylinder of a press in a workshop stands next to a stove. The air in it ($0.40\,\mathrm{mol}$, an ideal diatomic gas) is heated by $50\,\mathrm{K}$ at constant pressure. How much heat does it receive, by how much does its internal energy increase and how much work does it receive?

**Podatki:** $n = 0.40\,\mathrm{mol}$, $\Delta T = 50\,\mathrm{K}$, $p$ constant, $C_V = \tfrac{5}{2}R$, $C_p = \tfrac{7}{2}R$, $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** the heat $Q$, the change in internal energy $\Delta W_n$, the work $A$

:::formula
$Q = nC_p\Delta T$, $\Delta W_n = nC_V\Delta T$, $A = -p\Delta V = -nR\Delta T$
:::

**Rešitev:**

1. The molar heat capacities of a diatomic gas: $C_p \approx 29.1\,\mathrm{J/(mol\,K)}$, $C_V \approx 20.8\,\mathrm{J/(mol\,K)}$.
2. The pressure is constant, so we calculate the heat with $C_p$: $Q = 0.40 \cdot 29.1 \cdot 50\,\mathrm{J} = 582\,\mathrm{J}$.
3. The internal energy of an ideal gas always changes by $nC_V\Delta T$: $\Delta W_n = 0.40 \cdot 20.8 \cdot 50\,\mathrm{J} = 416\,\mathrm{J}$.
4. Now you: calculate the work $A$ received by the air and check whether $\Delta W_n = Q + A$ holds.

:::premisli
How much work does the air receive, and does the energy balance add up?
---
$A = -nR\Delta T = -0.40 \cdot 8.314 \cdot 50\,\mathrm{J} \approx -166\,\mathrm{J}$: the air does about $166\,\mathrm{J}$ of work on the piston. Check: $Q + A \approx 582\,\mathrm{J} - 166\,\mathrm{J} = 416\,\mathrm{J} = \Delta W_n$. ✓ About $29\,\%$ of the heat received goes into work, and the rest stays in the air as internal energy.
:::

## Pogoste napake

- **Mixing up the signs of work.** Decide on one convention. Here $A$ is the work **received** by the system: in expansion it is negative.
- **Heat and temperature.** In adiabatic compression a gas warms up although it receives no heat. In isothermal expansion a gas receives heat, but its temperature does not change.
- **$\Delta W_n = nC_p\Delta T$ for an isobaric process.** The internal energy of an ideal gas always changes by $nC_V\Delta T$. $nC_p\Delta T$ is the heat at constant pressure.
- **Using $pV^\kappa$ for an isothermal process.** For an isothermal process $pV = \text{const.}$, for an adiabatic one $pV^\kappa = \text{const.}$ Confusing them gives the wrong pressure.
- **Temperature in $^\circ\mathrm{C}$ in $TV^{\kappa-1}$.** In all gas equations $T$ is in kelvins.
- **Litres in $p\Delta V$.** $1\,\mathrm{L} = 10^{-3}\,\mathrm{m^3}$; $\mathrm{Pa} \cdot \mathrm{m^3} = \mathrm{J}$.
- **The logarithm.** $nRT\ln(V_2/V_1)$ contains the natural logarithm, not the logarithm to base 10.

## Povzetek

- $\Delta W_n = Q + A$; $Q$ and $A$ are positive when the system receives them. $W_n$ is a state function, $Q$ and $A$ are not.
- Work of a gas: $A = -\int p\,\mathrm{d}V$; the area under the curve in the $p(V)$ diagram.
- Ideal gas: $\Delta W_n = nC_V\Delta T$ always.
- Isochoric: $A = 0$; isobaric: $A = -p\Delta V$, $Q = nC_p\Delta T$; isothermal: $\Delta W_n = 0$, $A = -nRT\ln(V_2/V_1)$; adiabatic: $Q = 0$, $pV^\kappa = \text{const.}$, $TV^{\kappa-1} = \text{const.}$
- Enthalpy $H = W_n + pV$, at constant pressure $\Delta H = Q_p$.

## Za izpit

You must be able to state:

- the first law for a closed system with its sign convention, and why it follows from it that $W_n$ is a state function while $Q$ and $A$ are not;
- the definition of work $A = -\int p\,\mathrm{d}V$ with the condition of reversibility, and the derivation of $A = -nRT\ln(V_2/V_1)$ for an isothermal process;
- the derivation of Mayer's relation $C_p = C_V + R$;
- the derivation of the adiabat equations $TV^{\kappa-1} = \text{const.}$ and $pV^\kappa = \text{const.}$ with all the conditions (ideal gas, reversible, $Q = 0$, constant $C_V$);
- the definition of enthalpy and the proof of $\Delta H = Q_p$ with its conditions.

### Problem 1

$0.10\,\mathrm{mol}$ of a diatomic ideal gas ($C_V = \tfrac52R$, $C_p = \tfrac72R$) is in state 1 at $T_1 = 300\,\mathrm{K}$ and $V_1 = 3.0\,\mathrm{L}$. We first compress the gas reversibly and isothermally to $V_2 = 1.0\,\mathrm{L}$, then let it expand at constant pressure back to $3.0\,\mathrm{L}$, and finally cool it at constant volume to state 1. For each step calculate the work and heat received, then the work done by the gas in one cycle and the efficiency $\eta = A'_\text{tot}/Q_\text{received}$, where $Q_\text{received}$ is the sum of the positive heats. $R = 8.314\,\mathrm{J/(mol\,K)}$.

**Rešitev:**

1. $nRT_1 = 0.10 \cdot 8.314 \cdot 300\,\mathrm{J} \approx 249.4\,\mathrm{J}$.
2. Isothermal $1 \to 2$: $A_{12} = -nRT_1\ln(V_2/V_1) = nRT_1\ln(V_1/V_2) = 249.4\,\mathrm{J} \cdot \ln 3 \approx 274.0\,\mathrm{J}$; $\Delta W_n = 0$, so $Q_{12} = -274.0\,\mathrm{J}$ (the gas gives out heat).
3. Pressure in state 2: $p_2 = nRT_1/V_2 = 249.4\,\mathrm{J}/1.0 \cdot 10^{-3}\,\mathrm{m^3} \approx 2.49 \cdot 10^5\,\mathrm{Pa}$.
4. Isobaric $2 \to 3$: the volume triples at constant pressure, so $T_3 = 3T_1 = 900\,\mathrm{K}$ and $\Delta T = 600\,\mathrm{K}$. $A_{23} = -nR\Delta T = -0.10 \cdot 8.314 \cdot 600\,\mathrm{J} \approx -498.8\,\mathrm{J}$, $Q_{23} = nC_p\Delta T = 0.10 \cdot 3.5 \cdot 8.314 \cdot 600\,\mathrm{J} \approx 1745.9\,\mathrm{J}$.
5. Isochoric $3 \to 1$: $A_{31} = 0$, $Q_{31} = nC_V(T_1 - T_3) = 0.10 \cdot 2.5 \cdot 8.314 \cdot (-600)\,\mathrm{J} \approx -1247.1\,\mathrm{J}$.
6. The cycle: $A_\text{tot} = 274.0\,\mathrm{J} - 498.8\,\mathrm{J} \approx -224.8\,\mathrm{J}$, so the gas does $A'_\text{tot} \approx 224.8\,\mathrm{J}$. Check using the first law ($\Delta W_n = 0$): $Q_\text{tot} = -274.0 + 1745.9 - 1247.1 \approx 224.8\,\mathrm{J} = -A_\text{tot}$. ✓
7. The heat is positive only in the step $2 \to 3$: $\eta = 224.8/1745.9 \approx 0.129$.
8. Answer: in one cycle the gas does approximately $225\,\mathrm{J}$ of work, and the efficiency is approximately $12.9\,\%$.

### Problem 2

State the first law of thermodynamics precisely and prove that for a reversible adiabatic process of an ideal gas with constant $C_V$, $pV^\kappa = \text{const.}$ Justify why an adiabat in the $p(V)$ diagram is steeper than the isotherm through the same point.

**Rešitev:**

1. If a closed system goes from state 1 to state 2 and receives heat $Q$ and work $A$, then $\Delta W_n = Q + A$; for a small change $\mathrm{d}W_n = \delta Q + \delta A$.
2. For an ideal gas $\mathrm{d}W_n = nC_V\,\mathrm{d}T$; in a reversible process $\delta A = -p\,\mathrm{d}V$, and in an adiabatic one $\delta Q = 0$.
3. So $nC_V\,\mathrm{d}T = -p\,\mathrm{d}V$. From $pV = nRT$ we take the differential $p\,\mathrm{d}V + V\,\mathrm{d}p = nR\,\mathrm{d}T$ and eliminate $\mathrm{d}T$: $C_V(p\,\mathrm{d}V + V\,\mathrm{d}p) = -Rp\,\mathrm{d}V$.
4. With $C_V + R = C_p$ we obtain $C_pp\,\mathrm{d}V + C_VV\,\mathrm{d}p = 0$, so $\kappa\frac{\mathrm{d}V}{V} + \frac{\mathrm{d}p}{p} = 0$.
5. Integration: $\kappa\ln V + \ln p = \text{const.}$, so $pV^\kappa = \text{const.}$
6. Gradient: from step 4, for the adiabat $\frac{\mathrm{d}p}{\mathrm{d}V} = -\kappa\frac{p}{V}$; from $pV = \text{const.}$, for the isotherm $-\frac{p}{V}$. Since $\kappa = C_p/C_V > 1$, the adiabat is $\kappa$ times steeper at the same point.
7. Physically: in adiabatic expansion the gas does work at the expense of its internal energy and cools down, so the pressure falls faster than at constant temperature.

### Problem 3

An ideal gas goes from the state $(p_1, V_1) = (2.0\,\mathrm{bar}, 1.0\,\mathrm{L})$ to the state $(p_2, V_2) = (1.0\,\mathrm{bar}, 2.0\,\mathrm{L})$ along two paths: (a) first isobarically at $2.0\,\mathrm{bar}$ to $2.0\,\mathrm{L}$, then isochorically to $1.0\,\mathrm{bar}$; (b) first isochorically to $1.0\,\mathrm{bar}$, then isobarically to $2.0\,\mathrm{L}$. Calculate the heat received by the gas along each path and justify whether heat is a state function.

**Rešitev:**

1. The initial and final states have the same product $pV = 200\,\mathrm{J}$, and therefore the same temperature; so for an ideal gas $\Delta W_n = 0$ along both paths.
2. Path (a): the gas does work only along the isobar, $A' = 2.0 \cdot 10^5\,\mathrm{Pa} \cdot 1.0 \cdot 10^{-3}\,\mathrm{m^3} = 200\,\mathrm{J}$, so $A = -200\,\mathrm{J}$ and $Q_a = \Delta W_n - A = 200\,\mathrm{J}$.
3. Path (b): $A' = 1.0 \cdot 10^5\,\mathrm{Pa} \cdot 1.0 \cdot 10^{-3}\,\mathrm{m^3} = 100\,\mathrm{J}$, so $Q_b = 100\,\mathrm{J}$.
4. Between the same two states the gas received different amounts of heat, so heat is not a state function (and neither is work). Only their sum $Q + A = \Delta W_n$ is a change in a state function, and it is $0$ along both paths.

## Drugače: Na sliki

In the $p(V)$ diagram draw an isotherm and an adiabat through the same initial point:

:::risba graf
opis: A p(V) diagram in relative units: V/V₁ on the horizontal axis and p/p₁ on the vertical axis. Two falling expansion curves start from the common initial point (1; 1). The isotherm p = p₁V₁/V falls more slowly and reaches 0.33 p₁ at V = 3V₁. The adiabat for κ = 1.4 is steeper and reaches only 0.21 p₁ at V = 3V₁, so it lies below the isotherm.
x: 0 .. 4 | 1 | V/V_1
y: 0 .. 1,2 | 0,2 | p/p_1
f: 1/x | modra | 1 .. 4
f: 1/x^1.4 | oranžna debelo | 1 .. 4
točka: 1; 1 | initial state | desno
napis: 2,6; 0,5 | isotherm | desno | modra
napis: 1,2; 0,25 | adiabat (steeper) | pod | oranžna
črta: 3; 0 -> 3; 0,333 | črtkano siva
podnapis: An isotherm and an adiabat (κ = 1.4) through the same initial state
:::

In expansion the adiabat falls faster than the isotherm, because the gas cools down at the same time. The area under the curve is the work done by the gas: in adiabatic expansion it is smaller than in isothermal expansion, because the gas receives no heat.

Think of the first law as a bank account: internal energy is the balance of the account, and heat and work are two ways of making a deposit or a withdrawal. The balance does not depend on whether you paid the money in as cash or by bank transfer; in the same way $\Delta W_n$ depends only on the initial and final states.

## Drugače: Uporaba v stroki

**The bomb calorimeter.** In a closed steel vessel (constant volume, $A = 0$) we measure $Q_V = \Delta W_n$ of combustion, but in tables we need $\Delta H = \Delta W_n + \Delta(pV) \approx \Delta W_n + \Delta n_{\text{gas}}RT$. In the combustion of benzoic acid, which is used to calibrate calorimeters, $\Delta n_{\text{gas}} = 7 - 7.5 = -0.5$ per mole, so at $25\,^\circ\mathrm{C}$, $\Delta H$ and $\Delta W_n$ differ only by about $1.24\,\mathrm{kJ/mol}$ out of almost $3230\,\mathrm{kJ/mol}$.

**Multistage compressors.** Adiabatic compression of air from $1$ to $9\,\mathrm{bar}$ heats it from $300\,\mathrm{K}$ to about $562\,\mathrm{K}$. If we compress in two stages, each with a ratio of $3$, and cool the air back to $300\,\mathrm{K}$ between them, it is heated only to about $411\,\mathrm{K}$ in each stage; the path comes closer to the isotherm and the compressor uses about $16\,\%$ less work (for a flow machine the work per mole is $C_p\Delta T$).

**Throttling and the liquefaction of gases.** In flow through a valve (the Joule-Thomson effect) enthalpy is conserved. The temperature of an ideal gas does not change, but real gases such as nitrogen and air cool down at room temperature; the Linde process for the liquefaction of air is based on this.

## Drugače: Korak za korakom s številkami

An ideal gas undergoes a cyclic process that is a rectangle in the $p(V)$ diagram: $p$ between $1.0 \cdot 10^5\,\mathrm{Pa}$ and $3.0 \cdot 10^5\,\mathrm{Pa}$, $V$ between $1.0\,\mathrm{L}$ and $4.0\,\mathrm{L}$. The cycle runs clockwise (the upper isobar during expansion).

1. **Expansion at $3.0 \cdot 10^5\,\mathrm{Pa}$:** the gas does $3.0 \cdot 10^5 \cdot 3.0 \cdot 10^{-3}\,\mathrm{J} = 900\,\mathrm{J}$.
2. **Isochoric cooling:** $\Delta V = 0$, no work.
3. **Compression at $1.0 \cdot 10^5\,\mathrm{Pa}$:** the gas receives $1.0 \cdot 10^5 \cdot 3.0 \cdot 10^{-3}\,\mathrm{J} = 300\,\mathrm{J}$.
4. **Isochoric heating:** again no work.
5. **Total work of the gas:** $900\,\mathrm{J} - 300\,\mathrm{J} = 600\,\mathrm{J}$, which is the area of the rectangle: $2.0 \cdot 10^5\,\mathrm{Pa} \cdot 3.0 \cdot 10^{-3}\,\mathrm{m^3} = 600\,\mathrm{J}$.
6. **The first law for the cycle:** $\Delta W_n = 0$, so the net heat received is $Q = 600\,\mathrm{J}$. The gas converted $600\,\mathrm{J}$ of heat into work; in doing so it had to receive heat and also give some of it out.

## Drugače: Bolj natančno

**Work and heat are not state functions.** In the language of differentials $\mathrm{d}W_n = \delta Q + \delta A$, where $\delta Q$ and $\delta A$ are “inexact” differentials: the integral $\int\delta A = -\int p\,\mathrm{d}V$ depends on the path in the $(V, p)$ plane. A numerical example is Problem 3 in the section “For the exam”.

**Derivation of the adiabat.** For $\delta Q = 0$ we have $nC_V\,\mathrm{d}T = -p\,\mathrm{d}V = -\frac{nRT}{V}\mathrm{d}V$. We separate the variables: $\frac{C_V}{R}\frac{\mathrm{d}T}{T} = -\frac{\mathrm{d}V}{V}$. We integrate and use $R/C_V = (C_p - C_V)/C_V = \kappa - 1$:

$$\ln T + (\kappa - 1)\ln V = \text{const.} \quad\Rightarrow\quad TV^{\kappa - 1} = \text{const.}$$

With $T = pV/(nR)$ we obtain $pV^\kappa = \text{const.}$ The gradient of the adiabat is $\frac{\mathrm{d}p}{\mathrm{d}V} = -\kappa\frac{p}{V}$ and that of the isotherm is $-\frac{p}{V}$; the adiabat is therefore $\kappa$ times steeper.

**Reversibility.** The formulas for $pV^\kappa$ and $nRT\ln(V_2/V_1)$ hold for **reversible** (quasi-static) processes, in which the gas is in internal equilibrium at all times and has a definite pressure. In sudden expansion into a vacuum (free expansion) the gas does no work and exchanges no heat, so the temperature of an ideal gas does not change, although the process is not isothermal in the usual sense and is not reversible. The first law always holds, but the special formulas hold only under their own conditions.

## Preveri se

? Which of these quantities is a state function?
- Heat $Q$
~ Heat depends on the path: between the same two states a gas receives different amounts of heat, depending on the process we take it through.
- Work $A$
~ Work is the area under the curve in the $p(V)$ diagram, and this depends on the path, not only on the initial and final states.
+ Internal energy $W_n$
> Internal energy depends only on the state (for an ideal gas, only on $T$). Heat and work describe the transfer of energy during a process, so they depend on the path.

? A gas receives $500\,\mathrm{J}$ of heat and in doing so does $200\,\mathrm{J}$ of work on the surroundings. By how much does its internal energy change?
- $700\,\mathrm{J}$
~ You added the heat and the work as if the gas had received the work. Work done by the gas takes energy away from it.
+ $300\,\mathrm{J}$
- $-300\,\mathrm{J}$
~ The sign is reversed: the gas received more energy ($500\,\mathrm{J}$) than it gave out ($200\,\mathrm{J}$), so its internal energy increases.
> $\Delta W_n = Q + A = 500\,\mathrm{J} + (-200\,\mathrm{J}) = 300\,\mathrm{J}$. Work done by the gas reduces its energy.

? What holds for the isothermal expansion of an ideal gas?
- The gas receives no heat.
~ That holds for an adiabatic process. Without a supply of heat the gas would cool down as it expands, and the temperature would not stay constant.
- The internal energy increases.
~ The internal energy of an ideal gas depends only on temperature. This is constant, so $\Delta W_n = 0$.
+ The heat received equals the work done by the gas.
> At constant temperature $\Delta W_n = 0$, so $Q = -A$: all the heat received is converted into work of the gas.

? We compress a gas rapidly (adiabatically). What happens to the temperature?
+ It rises.
- It stays the same.
~ “No heat” does not mean “no change in temperature”. During compression the gas receives work, which increases its internal energy.
- It falls.
~ The temperature falls in adiabatic expansion, when the gas gives out work. In compression it receives work.
> For $Q = 0$ we have $\Delta W_n = A > 0$, because the gas receives work during compression. The internal energy, and with it the temperature, rises.

? A gas expands by $3.0\,\mathrm{L}$ at a constant pressure of $2.0 \cdot 10^5\,\mathrm{Pa}$. How much work does it do?
- $6.0 \cdot 10^5\,\mathrm{J}$
~ You did not convert litres to cubic metres: $1\,\mathrm{L} = 10^{-3}\,\mathrm{m^3}$.
- $60\,\mathrm{J}$
~ You were wrong by a factor of 10 in the conversion: $3.0\,\mathrm{L} = 3.0 \cdot 10^{-3}\,\mathrm{m^3}$, not $3.0 \cdot 10^{-4}\,\mathrm{m^3}$.
+ $600\,\mathrm{J}$
> $A' = p\Delta V = 2.0 \cdot 10^5\,\mathrm{Pa} \cdot 3.0 \cdot 10^{-3}\,\mathrm{m^3} = 600\,\mathrm{J}$. You get $6.0 \cdot 10^5\,\mathrm{J}$ if you do not convert litres to cubic metres.

:::simboli
W_n | internal energy | W_n = nC_VT | J | ideal gas, up to an additive constant
\Delta W_n | change in internal energy | \Delta W_n = Q + A | J | ideal gas: ΔW_n = nC_V ΔT
Q | heat received by the gas | Q = \Delta W_n - A | J | negative when the gas gives out heat
A | work received by the gas | A = -\int_{V_1}^{V_2} p\,\mathrm{d}V | J | negative in expansion
A' | work given out by the gas (work done by the gas) | A' = -A | J
n | amount of gas | | mol
C_V | molar heat capacity at constant volume | | J/(mol K)
C_p | molar heat capacity at constant pressure | C_p = C_V + R | J/(mol K)
R | universal gas constant | | J/(mol K) | 8.314 J/(mol K)
p | pressure of the gas | p = \frac{nRT}{V} | Pa
p_1, p_2 | initial and final pressure | | Pa
V | volume of the gas | | m^3
V_1, V_2 | initial and final volume | | m^3
T | absolute temperature | | K
T_1, T_2 | initial and final temperature | | K | adiabatic: T₂ = T₁(V₁/V₂)^(κ−1)
\kappa | adiabatic index | \kappa = \frac{C_p}{C_V} | – | monatomic 5/3, diatomic 1.40
:::
