---
izvirnik: da313f2a7273
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A car engine and the gas turbine in a power station look like complete strangers: the first has a piston that moves up and down thousands of times a minute, the second has blades that spin without a break. Yet both perform the same sequence. First they compress cold air, then they heat it strongly, the hot gas expands and does work, and the rest of the heat goes to the surroundings. At the end the working fluid is back where it started.

Such a sequence is called a **cycle**. Anyone who understands it can answer the questions a designer asks: how much work a kilogram of air gives, what fraction of the heat of the fuel becomes work, and what limits both. In both machines the answer is surprisingly connected with materials: with the highest pressure the cylinder head can withstand, and with the highest temperature the turbine blades can withstand.

You need the first law of thermodynamics, adiabatic processes of an ideal gas, and the Carnot limit from the second law.

## Razlaga

**1. Where the simple picture fails.** It seems obvious: the more heat we supply and the hotter the fuel burns, the greater the efficiency of the engine. This lesson shows that for the ideal Otto engine this is **not true**: the efficiency depends only on how many times we compress the air. More heat gives more work, but not a better ratio. Temperature matters elsewhere, in the gas turbine, and there it is limited by the material.

**2. Definition.** A **cycle** is a sequence of processes after which the working fluid returns to its initial state. Since the internal energy is a function of state, $\Delta U = 0$ after one round. It follows from the first law that the work done equals the difference of the heats:

$$w = q_\mathrm{in} - q_\mathrm{out}.$$

Here $q_\mathrm{in}$, $q_\mathrm{out}$ and $w$ are **specific** quantities (per kilogram of working fluid) and all three are positive. The **thermal efficiency** is

$$\eta = \frac{w}{q_\mathrm{in}} = 1 - \frac{q_\mathrm{out}}{q_\mathrm{in}}.$$

The second law sets the upper limit: no cycle that receives heat at $T_\mathrm{max}$ at most and gives it out at $T_\mathrm{min}$ at least can exceed the Carnot efficiency $1 - \frac{T_\mathrm{min}}{T_\mathrm{max}}$.

**3. The air-standard cycle.** A real engine draws in air, burns fuel and expels gases. For the calculation we replace it with an idealisation: the working fluid is air as an ideal gas with constant $c_p = 1.005\,\mathrm{kJ/(kg\,K)}$ and $c_v = 0.718\,\mathrm{kJ/(kg\,K)}$ and with $\kappa = 1.4$; combustion is a supply of heat from outside; the exhaust is a rejection of heat; compression and expansion are reversible adiabatic (isentropic). For an adiabatic process $Tv^{\kappa - 1} = \mathrm{const.}$ and $Tp^{(1-\kappa)/\kappa} = \mathrm{const.}$

**4. The Otto cycle** (petrol engine). Four processes:

- 1–2 adiabatic compression,
- 2–3 isochoric heat supply (spark, very fast combustion),
- 3–4 adiabatic expansion (power stroke),
- 4–1 isochoric heat rejection (exhaust).

:::risba graf
opis: A p–V diagram of the Otto cycle. The horizontal axis is the volume, marked V₂ (smaller) and V₁ (larger), the vertical axis is the pressure. Point 1 is at the bottom right at V₁. The adiabatic curve 1–2 rises steeply to the left to point 2 at V₂. The vertical isochoric line 2–3 leads up to point 3, the highest pressure. The adiabatic curve 3–4 falls to the right to point 4 at V₁, which lies above point 1. The vertical isochoric line 4–1 closes the cycle.
x: 0 .. 5 | 1 | V
y: 0 .. 18 | 2 | p
oznake: ne
mreža: ne
oznakax: 1 | V_2
oznakax: 4 | V_1
f: (4/x)^(7/5) | modra | 1 .. 4
f: 16*(1/x)^(7/5) | oranžna | 1 .. 4
črta: 1; 6,964 -> 1; 16 | debelo
črta: 4; 2,297 -> 4; 1 | debelo
črta: 1; 0 -> 1; 6,964 | črtkano siva
črta: 4; 0 -> 4; 1 | črtkano siva
točka: 4; 1 | 1 | desno
točka: 1; 6,964 | 2 | levo
točka: 1; 16 | 3 | levo
točka: 4; 2,297 | 4 | desno
:::

The **compression ratio** is $\varepsilon = \frac{V_1}{V_2}$.

**Derivation.** For the isochoric processes $q_\mathrm{in} = c_v(T_3 - T_2)$ and $q_\mathrm{out} = c_v(T_4 - T_1)$. Both adiabatic processes run between the same two volumes, so $T_2 = T_1\varepsilon^{\kappa-1}$ and $T_3 = T_4\varepsilon^{\kappa-1}$. Hence $T_3 - T_2 = \varepsilon^{\kappa-1}(T_4 - T_1)$ and

$$\eta_\mathrm{O} = 1 - \frac{1}{\varepsilon^{\kappa - 1}}.$$

The formula contains neither $T_3$ nor $q_\mathrm{in}$. This corrects the wrong idea from point 1: the efficiency is determined by $\varepsilon$ alone. Its upper limit is set by self-ignition of the mixture (knocking), so petrol engines have $\varepsilon \approx 10$–$13$.

:::premisli
We supply the same engine with $\varepsilon = 9$ first with $600\,\mathrm{kJ/kg}$ and then with $1200\,\mathrm{kJ/kg}$ of heat. What happens to the efficiency, the work and the highest pressure in the cylinder?
---
The efficiency remains $0.585$, because it depends only on $\varepsilon$. The work doubles ($w = \eta q_\mathrm{in}$). The highest pressure $p_3$ increases greatly, because $T_3$ is higher at the same volume $V_2$. This is exactly the pressure the cylinder head must withstand.
:::

**5. The Diesel cycle.** A diesel engine compresses only air, so strongly that the injected fuel ignites by itself ($\varepsilon \approx 15$–$22$). The fuel burns while the piston moves, so the heat supply 2–3 is **isobaric**; the other three processes are as in the Otto cycle. The **cut-off ratio** (the ratio of isobaric expansion) is $\varphi = \frac{V_3}{V_2}$.

**Derivation.** Now $q_\mathrm{in} = c_p(T_3 - T_2)$, $q_\mathrm{out} = c_v(T_4 - T_1)$. From the isobaric process $T_3 = \varphi T_2$; the adiabatic process 3–4 leads from $V_3 = \varphi V_2$ to $V_1 = \varepsilon V_2$, so $T_4 = T_3\left(\frac{\varphi}{\varepsilon}\right)^{\kappa-1} = T_1\varphi^\kappa$. Substituting:

$$\eta_\mathrm{D} = 1 - \frac{1}{\varepsilon^{\kappa-1}} \cdot \frac{\varphi^\kappa - 1}{\kappa(\varphi - 1)}.$$

For $\varphi > 1$ the second factor is greater than $1$ (see Task 2). At **the same** $\varepsilon$ the Diesel cycle is therefore worse than the Otto cycle; in practice it is better, because it may have an $\varepsilon$ almost twice as large.

**6. The Joule cycle** (gas turbine, called the Brayton cycle in English-language literature). Air flows through the machines continuously: compressor (1–2 adiabatic), combustion chamber (2–3 isobaric), turbine (3–4 adiabatic), heat rejection (4–1 isobaric). The **pressure ratio** is $r_p = \frac{p_2}{p_1}$ (denoted by $\pi$ in some places).

**Derivation.** Both heats are isobaric, $q_\mathrm{in} = c_p(T_3 - T_2)$ and $q_\mathrm{out} = c_p(T_4 - T_1)$. The adiabatic processes run between the same two pressures, so $\frac{T_2}{T_1} = \frac{T_3}{T_4} = r_p^{(\kappa-1)/\kappa}$ and

$$\eta_\mathrm{J} = 1 - \frac{1}{r_p^{(\kappa-1)/\kappa}} = 1 - \frac{T_1}{T_2}.$$

Here too the efficiency does not depend on $T_3$. But the specific work is:

$$w = c_p\big[(T_3 - T_4) - (T_2 - T_1)\big].$$

The compressor uses a large part of the turbine work. If $T_3$ is low, nothing is left at a high $r_p$. **Theorem (maximum work).** For given $T_1$ and $T_3$, $w$ is greatest when $T_2 = T_4 = \sqrt{T_1T_3}$; then $w_\mathrm{max} = c_p\left(\sqrt{T_3} - \sqrt{T_1}\right)^2$. The proof is Task 1. A higher permissible $T_3$ (a better blade material) therefore allows a higher optimum $r_p$ and with it a higher efficiency. Here temperature really does pay off, but indirectly.

**7. The Rankine cycle** (steam power station). The working fluid is water, which evaporates and condenses during the cycle:

- 1–2 the feed pump compresses the liquid to the boiler pressure (adiabatic),
- 2–3 in the boiler the water is heated, evaporated and superheated at constant pressure,
- 3–4 the steam expands adiabatically in the turbine to the condenser pressure (wet steam is formed),
- 4–1 in the condenser the steam condenses at constant pressure to a saturated liquid.

Steam is not an ideal gas, so we read the enthalpies $h$ and entropies $s$ from steam tables. For machines with a flow (the first law for an open system) the work equals the drop in enthalpy, and the heat at constant pressure equals the rise in enthalpy:

$$\eta_\mathrm{R} = \frac{(h_3 - h_4) - (h_2 - h_1)}{h_3 - h_2}.$$

In isentropic expansion $s_4 = s_3$. From this we find the **dryness fraction** $x_4$ (the mass fraction of vapour) and $h_4 = h' + x_4(h'' - h')$, where $h'$ and $h''$ are the enthalpies of the saturated liquid and of the dry saturated vapour. The pump work is small: $w_\mathrm{p} \approx v'(p_2 - p_1)$.

:::premisli
Why does a steam power station compress water as a liquid and not as steam? What would happen to the efficiency if the steam were compressed with a compressor, as in a gas turbine?
---
The work of compression is $\int v\,dp$; at the low condenser pressure a liquid has a specific volume many thousands of times smaller than steam (at $0.1\,\mathrm{bar}$ about $14\,000$ times), so the pump uses only a few kJ/kg. If steam were compressed, the compressor would swallow a large part of the turbine work, as in the Joule cycle, and the efficiency would drop sharply.
:::

**8. Overview of the four cycles.**

- **Otto:** heat supply isochoric, heat rejection isochoric.
- **Diesel:** heat supply isobaric, heat rejection isochoric.
- **Joule:** heat supply isobaric, heat rejection isobaric.
- **Rankine:** heat supply isobaric with evaporation, heat rejection isobaric with condensation.

In all of them compression and expansion are ideally adiabatic.

## Rešeni primeri

### Example 1 (easier)

An ideal Otto engine has a compression ratio of $9$. We supply it with $900\,\mathrm{kJ}$ of heat per kilogram of air. Find the efficiency, the specific work and the heat rejected.

**Podatki:** $\varepsilon = 9$, $q_\mathrm{in} = 900\,\mathrm{kJ/kg}$, $\kappa = 1.4$
**Iščemo:** $\eta$, $w$, $q_\mathrm{out}$

:::formula
$\eta_\mathrm{O} = 1 - \frac{1}{\varepsilon^{\kappa-1}}$; $w = \eta\,q_\mathrm{in}$; $q_\mathrm{out} = q_\mathrm{in} - w$
:::

**Rešitev:**

1. The exponent is $\kappa - 1 = 0.4$, so $9^{0.4} = 2.408$.
2. Efficiency: $\eta = 1 - \frac{1}{2.408} = 0.585$.
3. Work: $w = 0.5848 \cdot 900\,\mathrm{kJ/kg} = 526.3\,\mathrm{kJ/kg}$.
4. Heat rejected: $q_\mathrm{out} = 900 - 526.3 = 373.7\,\mathrm{kJ/kg}$.
5. Answer: the efficiency is $58.5\,\%$, and the engine gives $526\,\mathrm{kJ}$ of work and $374\,\mathrm{kJ}$ of heat per kilogram of air.

### Example 2

A steam power station works on the ideal Rankine cycle. Steam enters the turbine at a pressure of $40\,\mathrm{bar}$ and a temperature of $400\,\mathrm{°C}$, where $h_3 = 3213.6\,\mathrm{kJ/kg}$ and $s_3 = 6.769\,\mathrm{kJ/(kg\,K)}$. The pressure in the condenser is $0.1\,\mathrm{bar}$; there $h' = 191.8\,\mathrm{kJ/kg}$, $h'' - h' = 2392.8\,\mathrm{kJ/kg}$, $s' = 0.6493\,\mathrm{kJ/(kg\,K)}$, $s'' - s' = 7.5009\,\mathrm{kJ/(kg\,K)}$ and $v' = 0.00101\,\mathrm{m^3/kg}$. Find the dryness fraction of the steam at the turbine outlet and the efficiency.

**Podatki:** $p_3 = 40\,\mathrm{bar}$, $h_3 = 3213.6\,\mathrm{kJ/kg}$, $s_3 = 6.769\,\mathrm{kJ/(kg\,K)}$; $p_1 = 0.1\,\mathrm{bar}$, $h' = 191.8\,\mathrm{kJ/kg}$, $h'' - h' = 2392.8\,\mathrm{kJ/kg}$, $s' = 0.6493\,\mathrm{kJ/(kg\,K)}$, $s'' - s' = 7.5009\,\mathrm{kJ/(kg\,K)}$, $v' = 0.00101\,\mathrm{m^3/kg}$
**Iščemo:** $x_4$, $\eta_\mathrm{R}$

:::formula
$s_4 = s_3$, $x_4 = \frac{s_4 - s'}{s'' - s'}$, $h_4 = h' + x_4(h'' - h')$; $w_\mathrm{p} = v'(p_2 - p_1)$; $\eta_\mathrm{R} = \frac{(h_3 - h_4) - w_\mathrm{p}}{h_3 - h_2}$
:::

**Rešitev:**

1. The expansion is isentropic: $x_4 = \frac{6.769 - 0.6493}{7.5009} = 0.816$.
2. Enthalpy at the outlet: $h_4 = 191.8 + 0.8159 \cdot 2392.8 = 2144.0\,\mathrm{kJ/kg}$.
3. Turbine work: $h_3 - h_4 = 3213.6 - 2144.0 = 1069.6\,\mathrm{kJ/kg}$.
4. Pump work ($1\,\mathrm{bar} = 100\,\mathrm{kPa}$, pressure difference $3990\,\mathrm{kPa}$): $w_\mathrm{p} = 0.00101 \cdot 3990 = 4.03\,\mathrm{kJ/kg}$.
5. After the pump $h_2 = h' + w_\mathrm{p} = 195.8\,\mathrm{kJ/kg}$; the heat supplied in the boiler is $q_\mathrm{in} = 3213.6 - 195.8 = 3017.8\,\mathrm{kJ/kg}$.
6. Efficiency: $\eta_\mathrm{R} = \frac{1069.6 - 4.03}{3017.8} = 0.353$.
7. Answer: at the turbine outlet there is $81.6\,\%$ of vapour (the rest is droplets), and the efficiency is $35.3\,\%$. The pump uses less than $0.4\,\%$ of the turbine work.

### Example 3 (harder)

An ideal Diesel engine draws in air at a pressure of $1\,\mathrm{bar}$ and a temperature of $300\,\mathrm{K}$; the compression ratio is $18$. Because of the material of the piston and the valves, the highest temperature must not exceed $2000\,\mathrm{K}$. Find the temperatures and the pressure at the characteristic points, the specific work and the efficiency. Compare it with the Carnot efficiency between $300\,\mathrm{K}$ and $2000\,\mathrm{K}$ and with the Otto efficiency at the same $\varepsilon$.

**Podatki:** $p_1 = 1\,\mathrm{bar}$, $T_1 = 300\,\mathrm{K}$, $\varepsilon = 18$, $T_3 = 2000\,\mathrm{K}$, $c_p = 1.005\,\mathrm{kJ/(kg\,K)}$, $c_v = 0.718\,\mathrm{kJ/(kg\,K)}$, $\kappa = 1.4$
**Iščemo:** $T_2$, $p_2$, $\varphi$, $T_4$, $w$, $\eta$

:::formula
$T_2 = T_1\varepsilon^{\kappa-1}$, $p_2 = p_1\varepsilon^\kappa$; $\varphi = \frac{T_3}{T_2}$; $T_4 = T_1\varphi^\kappa$; $q_\mathrm{in} = c_p(T_3 - T_2)$, $q_\mathrm{out} = c_v(T_4 - T_1)$
:::

**Rešitev:**

1. Adiabatic compression: $18^{0.4} = 3.178$, so $T_2 = 300 \cdot 3.178 = 953.3\,\mathrm{K}$.
2. Pressure after compression: $p_2 = 1\,\mathrm{bar} \cdot 18^{1.4} = 57.2\,\mathrm{bar}$. This pressure stays the same throughout the isobaric process 2–3.
3. From the isobaric process: $\varphi = \frac{2000}{953.3} = 2.098$.
4. After expansion: $T_4 = 300 \cdot 2.098^{1.4} = 846.5\,\mathrm{K}$. (A check along the adiabatic curve: $T_4 = 2000\left(\frac{2.098}{18}\right)^{0.4}$ gives the same.)
5. Heat supplied: $q_\mathrm{in} = 1.005 \cdot (2000 - 953.3) = 1051.9\,\mathrm{kJ/kg}$.
6. Heat rejected: $q_\mathrm{out} = 0.718 \cdot (846.5 - 300) = 392.4\,\mathrm{kJ/kg}$.
7. Work and efficiency: $w = 1051.9 - 392.4 = 659.5\,\mathrm{kJ/kg}$, $\eta = \frac{659.5}{1051.9} = 0.627$.
8. Carnot: $1 - \frac{300}{2000} = 0.85$. Otto at $\varepsilon = 18$: $1 - \frac{1}{3.178} = 0.685$.
9. Answer: $T_2 = 953\,\mathrm{K}$, $p_2 = 57.2\,\mathrm{bar}$, $\varphi = 2.10$, $T_4 = 847\,\mathrm{K}$; $w = 660\,\mathrm{kJ/kg}$ and $\eta = 62.7\,\%$. This is less than the Carnot limit ($85\,\%$), because the heat is not supplied at $2000\,\mathrm{K}$ all the time, and less than Otto at the same $\varepsilon$ (isobaric heat supply).

### Example 4: your turn

A gas turbine works on the ideal Joule cycle with a pressure ratio of $10$. Air enters the compressor at $300\,\mathrm{K}$ and the turbine at $1300\,\mathrm{K}$. Find the efficiency and the specific work.

**Podatki:** $r_p = 10$, $T_1 = 300\,\mathrm{K}$, $T_3 = 1300\,\mathrm{K}$, $c_p = 1.005\,\mathrm{kJ/(kg\,K)}$, $\kappa = 1.4$
**Iščemo:** $\eta_\mathrm{J}$, $w$

:::formula
$\frac{T_2}{T_1} = \frac{T_3}{T_4} = r_p^{(\kappa-1)/\kappa}$; $w = c_p\big[(T_3 - T_4) - (T_2 - T_1)\big]$
:::

**Rešitev:**

1. Temperature ratio: $10^{0.2857} = 1.931$.
2. After the compressor: $T_2 = 300 \cdot 1.931 = 579.2\,\mathrm{K}$; efficiency $\eta = 1 - \frac{300}{579.2} = 0.482$.
3. Calculate $T_4$, the work of the turbine and of the compressor, and $w$. What fraction of the turbine work does the compressor use?

:::premisli
What are $T_4$ and $w$?
---
$T_4 = \frac{1300}{1.931} = 673.3\,\mathrm{K}$. Turbine: $1.005 \cdot (1300 - 673.3) = 629.8\,\mathrm{kJ/kg}$; compressor: $1.005 \cdot (579.2 - 300) = 280.6\,\mathrm{kJ/kg}$; $w = 349.2\,\mathrm{kJ/kg}$. The compressor uses $45\,\%$ of the turbine work.
:::

## Pogoste napake

- **“More heat, greater efficiency.”** In the Otto and Joule cycles $\eta$ does not depend on $q_\mathrm{in}$ or $T_3$; more heat only gives more work. First look at what is in the formula for $\eta$.
- **The wrong specific heat.** For an isochoric process $q = c_v\Delta T$, for an isobaric one $q = c_p\Delta T$. In the Diesel cycle heat supply is isobaric and heat rejection isochoric; anyone who takes $c_v$ both times gets the wrong $\eta$.
- **Mixed-up ratios.** For Otto $\frac{T_2}{T_1} = \varepsilon^{\kappa-1}$ (volume ratio), for Joule $\frac{T_2}{T_1} = r_p^{(\kappa-1)/\kappa}$ (pressure ratio). When $r_p = 10$, $10^{0.4} = 2.51$ is wrong and $1.93$ is right.
- **Degrees Celsius.** In the adiabatic equations and in the Carnot limit the temperatures are in kelvins. Substitute $T_1 = 27\,\mathrm{°C}$ as $300\,\mathrm{K}$.
- **The Carnot limit taken as the actual efficiency.** $1 - \frac{T_\mathrm{min}}{T_\mathrm{max}}$ holds only if all the heat is supplied at $T_\mathrm{max}$ and all of it is rejected at $T_\mathrm{min}$. In the Otto, Diesel and Joule cycles heat is supplied at a rising temperature and rejected at a falling one, so they are worse.
- **Rankine without entropy.** $h_4$ is not $h''$ at the condenser pressure; the steam from the turbine is wet. You get the dryness fraction from $s_4 = s_3$, not from the enthalpy.

## Povzetek

- Cycle: $\Delta U = 0$, $w = q_\mathrm{in} - q_\mathrm{out}$, $\eta = 1 - \frac{q_\mathrm{out}}{q_\mathrm{in}}$, the upper limit is Carnot.
- Otto (2 adiabatic, 2 isochoric processes): $\eta = 1 - \varepsilon^{1-\kappa}$, dependent only on the compression ratio.
- Diesel (isobaric heat supply): $\eta = 1 - \varepsilon^{1-\kappa}\frac{\varphi^\kappa - 1}{\kappa(\varphi - 1)}$; at the same $\varepsilon$ worse than Otto, in practice better because of a larger $\varepsilon$.
- Joule (2 adiabatic, 2 isobaric processes): $\eta = 1 - r_p^{(1-\kappa)/\kappa}$; maximum work at $T_2 = \sqrt{T_1T_3}$.
- Rankine (steam): $\eta = \frac{(h_3 - h_4) - (h_2 - h_1)}{h_3 - h_2}$; $x_4$ from $s_4 = s_3$; the pump uses little because it compresses a liquid.

## Za izpit

You must be able to state:

- the definition of a cycle, of thermal efficiency and of the Carnot limit,
- the assumptions of the air-standard cycle,
- the sequence of processes and the $p$–$V$ diagram for the Otto, Diesel and Joule cycles, and for the Rankine cycle also the role of the four devices,
- the derivation of the efficiencies of the Otto, Diesel and Joule cycles,
- the condition for the maximum work of the Joule cycle, with its proof.

### Task 1

Gas turbine blades made of a nickel superalloy can withstand a gas inlet temperature of $1400\,\mathrm{K}$; air enters the compressor at $290\,\mathrm{K}$. (a) Prove that for given $T_1$ and $T_3$ the specific work of the ideal Joule cycle is greatest when $T_2 = \sqrt{T_1T_3}$. (b) Calculate the optimum pressure ratio, the maximum work and the efficiency at this ratio. (c) A ceramic protective coating allows $1600\,\mathrm{K}$. By what percentage does the maximum work increase, and what is the new efficiency? Take $c_p = 1.005\,\mathrm{kJ/(kg\,K)}$, $\kappa = 1.4$.

**Rešitev:**

1. Let $a = \frac{T_2}{T_1} = \frac{T_3}{T_4}$. Then $T_4 = \frac{T_3}{a}$ and $w(a) = c_p\left[T_3\left(1 - \frac1a\right) - T_1(a - 1)\right]$.
2. Derivative: $w'(a) = c_p\left(\frac{T_3}{a^2} - T_1\right)$, with a zero at $a = \sqrt{T_3/T_1}$; $w''(a) = -\frac{2c_pT_3}{a^3} < 0$, so it is a maximum.
3. Then $T_2 = T_1a = \sqrt{T_1T_3}$ and $T_4 = \frac{T_3}{a} = \sqrt{T_1T_3}$. Substituting: $w_\mathrm{max} = c_p\left(T_3 - 2\sqrt{T_1T_3} + T_1\right) = c_p\left(\sqrt{T_3} - \sqrt{T_1}\right)^2$. This proves (a).
4. (b) $T_2 = \sqrt{290 \cdot 1400} = 637.2\,\mathrm{K}$; since $r_p = a^{\kappa/(\kappa-1)}$, we get $r_p = \left(\frac{1400}{290}\right)^{1.75} = 15.7$.
5. $w_\mathrm{max} = 1.005 \cdot (37.417 - 17.029)^2 = 417.7\,\mathrm{kJ/kg}$.
6. Efficiency: $\eta = 1 - \frac{290}{637.2} = 0.545$.
7. (c) For $T_3 = 1600\,\mathrm{K}$: $T_2 = \sqrt{290 \cdot 1600} = 681.2\,\mathrm{K}$, $r_p = \left(\frac{1600}{290}\right)^{1.75} = 19.9$.
8. $w_\mathrm{max} = 1.005 \cdot (40 - 17.029)^2 = 530.3\,\mathrm{kJ/kg}$, which is $\frac{530.3}{417.7} = 1.27$ times as much.
9. New efficiency: $\eta = 1 - \frac{290}{681.2} = 0.574$.
10. Answer: the optimum is at $r_p \approx 15.7$ with $w = 418\,\mathrm{kJ/kg}$ and $\eta = 54.5\,\%$; with the ceramic coating the optimum is at $r_p \approx 19.9$, the work rises by $27\,\%$ to $530\,\mathrm{kJ/kg}$ and the efficiency to $57.4\,\%$. A better material shows mainly in the work, that is, in a smaller and lighter turbine for the same power.

### Task 2

(a) Derive the efficiency of the ideal Otto cycle. (b) Justify that at the same compression ratio the ideal Diesel cycle is worse than the Otto cycle, i.e. that $\frac{\varphi^\kappa - 1}{\kappa(\varphi - 1)} > 1$ for $\varphi > 1$ and $\kappa > 1$.

**Rešitev:**

1. (a) The heats: $q_\mathrm{in} = c_v(T_3 - T_2)$, $q_\mathrm{out} = c_v(T_4 - T_1)$, so $\eta = 1 - \frac{T_4 - T_1}{T_3 - T_2}$.
2. The adiabatic processes 1–2 and 3–4 run between $V_1$ and $V_2$: from $TV^{\kappa-1} = \mathrm{const.}$ we get $T_2 = T_1\varepsilon^{\kappa-1}$ and $T_3 = T_4\varepsilon^{\kappa-1}$.
3. Subtract: $T_3 - T_2 = \varepsilon^{\kappa-1}(T_4 - T_1)$, so $\eta_\mathrm{O} = 1 - \varepsilon^{1-\kappa}$.
4. (b) Let $g(\varphi) = \varphi^\kappa - 1 - \kappa(\varphi - 1)$. Then $g(1) = 0$.
5. Derivative: $g'(\varphi) = \kappa\left(\varphi^{\kappa-1} - 1\right)$, which is positive for $\varphi > 1$ and $\kappa > 1$.
6. Therefore $g(\varphi) > 0$ for $\varphi > 1$, so $\varphi^\kappa - 1 > \kappa(\varphi - 1)$ and the quotient is greater than $1$ (this is Bernoulli's inequality).
7. Answer: $\eta_\mathrm{D} = 1 - \varepsilon^{1-\kappa} \cdot (\text{factor} > 1) < \eta_\mathrm{O}$. Physically: in isobaric heat supply the gas is already expanding while it is being heated, so part of the heat arrives when the gas is less “compressed” and is used less efficiently.

### Task 3

A petrol engine with $\varepsilon = 10$ draws in air at $1\,\mathrm{bar}$ and $300\,\mathrm{K}$. The cylinder head permits a maximum pressure of $80\,\mathrm{bar}$. What is the largest amount of heat per kilogram of air that we may supply in the ideal Otto cycle, and what are the work and the exhaust temperature $T_4$ in this case? Take $c_v = 0.718\,\mathrm{kJ/(kg\,K)}$, $\kappa = 1.4$.

**Rešitev:**

1. After compression: $T_2 = 300 \cdot 10^{0.4} = 753.6\,\mathrm{K}$ and $p_2 = 10^{1.4}\,\mathrm{bar} = 25.12\,\mathrm{bar}$.
2. Isochoric process 2–3: $\frac{p_3}{T_3} = \frac{p_2}{T_2}$, so for $p_3 = 80\,\mathrm{bar}$ we get $T_3 = 753.6 \cdot \frac{80}{25.12} = 2400\,\mathrm{K}$.
3. Largest amount of heat: $q_\mathrm{in} = 0.718 \cdot (2400 - 753.6) = 1182\,\mathrm{kJ/kg}$.
4. The efficiency is $\eta = 1 - \frac{1}{2.512} = 0.602$, so $w = 0.6019 \cdot 1182 = 711.5\,\mathrm{kJ/kg}$.
5. Exhaust: $T_4 = \frac{2400}{2.512} = 955.4\,\mathrm{K}$.
6. Answer: we can supply at most approximately $1180\,\mathrm{kJ/kg}$, the work is $712\,\mathrm{kJ/kg}$, and the gas before the exhaust is at about $955\,\mathrm{K}$. The pressure limit restricts the work per cycle, but not the efficiency.

## Drugače: Uporaba v stroki

- **Vehicle engines.** Petrol engines have $\varepsilon \approx 10$–$13$ because of knocking; diesel engines have $15$–$22$ and therefore lower fuel consumption. Aluminium alloy cylinder heads and pistons must withstand pressures of about $100$–$200\,\mathrm{bar}$.
- **Gas turbines and aircraft engines.** The turbine inlet temperature is the main figure of an engine. Blades made of single-crystal nickel superalloys with a ceramic thermal barrier and internal air cooling withstand gas that is considerably hotter than the melting point of the metal. Every rise in $T_3$ means more work per kilogram of air.
- **Combined-cycle power stations.** The exhaust of a gas turbine (about $600\,\mathrm{°C}$) heats steam for a Rankine cycle. Together they reach an efficiency of about $60\,\%$, more than either cycle on its own.
- **Thermal and nuclear power stations.** Both use the Rankine cycle; only the heat source differs. Nuclear power stations with light-water reactors have a lower steam temperature and an efficiency of about a third, while modern units with supercritical steam reach about $45\,\%$.

## Drugače: Korak za korakom s številkami

An Otto cycle with $\varepsilon = 8$, $p_1 = 1\,\mathrm{bar}$, $T_1 = 300\,\mathrm{K}$ and $q_\mathrm{in} = 1000\,\mathrm{kJ/kg}$, point by point:

1. $T_2 = 300 \cdot 8^{0.4} = 689.2\,\mathrm{K}$, $p_2 = 8^{1.4}\,\mathrm{bar} = 18.38\,\mathrm{bar}$.
2. Isochoric heat supply: $T_3 = 689.2 + \frac{1000}{0.718} = 2082\,\mathrm{K}$; $p_3 = 18.38 \cdot \frac{2082}{689.2} = 55.5\,\mathrm{bar}$.
3. Expansion: $T_4 = \frac{2082}{2.297} = 906.4\,\mathrm{K}$; $p_4 = \frac{55.5}{18.38} = 3.02\,\mathrm{bar}$.
4. Heat rejected: $q_\mathrm{out} = 0.718 \cdot (906.4 - 300) = 435.4\,\mathrm{kJ/kg}$.
5. Work $w = 1000 - 435.4 = 564.6\,\mathrm{kJ/kg}$, efficiency $0.565$.
6. Check with the formula: $1 - \frac{1}{2.297} = 0.565$. It agrees, as it must.

Notice: $\frac{T_4}{T_1} = \frac{T_3}{T_2}$. This is the reason why the temperatures cancel in the formula for the efficiency.

## Drugače: Bolj natančno

**Mean temperature of heat supply.** For a reversible process $q_\mathrm{in} = \int T\,ds$. If we introduce the mean temperatures $\bar T_\mathrm{in} = \frac{q_\mathrm{in}}{\Delta s}$ and $\bar T_\mathrm{out} = \frac{q_\mathrm{out}}{\Delta s}$, then for every cycle with two adiabatic processes $\eta = 1 - \frac{\bar T_\mathrm{out}}{\bar T_\mathrm{in}}$. All improvements to power stations are attempts to raise $\bar T_\mathrm{in}$ or lower $\bar T_\mathrm{out}$: a higher boiler pressure, superheating and reheating of the steam, regenerative preheating of the feedwater with extracted steam, a lower condenser pressure.

**Real machines.** Compression and expansion are not reversible. We take this into account with the **internal efficiency** (isentropic efficiency), for example for a turbine $\eta_\mathrm{T} = \frac{h_3 - h_4}{h_3 - h_{4s}}$. In the Joule cycle this is critical: because the compressor work is large, even a few per cent of losses reduce the useful work considerably. In an exact calculation $c_p$ and $\kappa$ also vary with temperature, and the composition of the gas changes after combustion.

## Preveri se

? In an aircraft engine the compressor compresses the air, it is heated in the combustion chamber at almost constant pressure, and then it expands in the turbine and the nozzle; the exhaust gases give out heat to the surroundings at ambient pressure. Which ideal cycle describes the engine?
- The Otto cycle
~ The Otto cycle has isochoric heat supply in a closed cylinder; here the air flows through the chamber at constant pressure.
- The Diesel cycle
~ The Diesel cycle does have isobaric heat supply, but its heat rejection is isochoric in a cylinder with a piston; here heat rejection is isobaric too.
+ The Joule cycle
- The Rankine cycle
~ The Rankine cycle has a working fluid that evaporates and condenses; here the air remains a gas.
> Two adiabatic processes (compressor, turbine) and two isobaric ones (combustion chamber, heat rejection at ambient pressure) make up the Joule (Brayton) cycle.

? Arrange the ideal cycles by efficiency from the greatest to the smallest: Otto with $\varepsilon = 8$, Diesel with $\varepsilon = 18$ and $\varphi = 2$, Joule with $r_p = 10$ ($\kappa = 1.4$ throughout).
- Otto, Diesel, Joule
~ At the same $\varepsilon$ Otto would be better, but here Diesel has a compression ratio more than twice as large.
+ Diesel, Otto, Joule
- Joule, Diesel, Otto
~ A pressure ratio of $10$ is not a compression ratio; the temperature ratio is only $10^{0.2857} = 1.93$.
- Diesel, Joule, Otto
~ Joule with $r_p = 10$ has $\eta = 0.482$, while Otto with $\varepsilon = 8$ has $0.565$.
> $\eta_\mathrm{D} = 0.632$, $\eta_\mathrm{O} = 1 - 8^{-0.4} = 0.565$, $\eta_\mathrm{J} = 1 - 10^{-0.2857} = 0.482$.

? What happens in an ideal gas turbine with a constant pressure ratio if new blades allow a higher inlet temperature $T_3$?
- The efficiency increases, the work stays the same.
~ The efficiency $1 - r_p^{(1-\kappa)/\kappa}$ does not contain $T_3$; at constant $r_p$ it does not change.
+ The efficiency stays the same, the specific work increases.
- The efficiency and the work stay the same.
~ The turbine work $c_p(T_3 - T_4)$ increases, the compressor work does not, so the useful work increases.
- The efficiency decreases, because more heat has to be rejected.
~ The heat rejected does increase, but in proportion to the heat supplied; the ratio stays the same.
> At constant $r_p$, $\eta$ is the same; $w$ increases because the difference $T_3 - T_4$ becomes larger. The efficiency would increase only if we also raised $r_p$ towards the new optimum.

? What is the efficiency of the ideal Otto cycle with a compression ratio of $11$ ($\kappa = 1.4$)?
- $0.909$
~ That is $1 - \frac{1}{11}$: the exponent $\kappa - 1$ is missing.
- $0.965$
~ That is $1 - 11^{-1.4}$: the exponent is $\kappa$ instead of $\kappa - 1$.
+ $0.617$
- $0.383$
~ That is $\frac{1}{11^{0.4}}$, the fraction of heat rejected, not the efficiency.
> $11^{0.4} = 2.609$, $\eta = 1 - \frac{1}{2.609} = 0.617$.

? In an ideal Rankine cycle $h_1 = 200\,\mathrm{kJ/kg}$, $h_2 = 205\,\mathrm{kJ/kg}$, $h_3 = 3400\,\mathrm{kJ/kg}$ and $h_4 = 2300\,\mathrm{kJ/kg}$. What is the efficiency?
+ $0.343$
- $0.322$
~ This is divided by $h_3$ instead of by the heat supplied $h_3 - h_2$.
- $0.657$
~ That is $\frac{h_4 - h_1}{h_3 - h_2}$, the fraction of the heat that goes to the condenser.
- $0.521$
~ The work is divided by the heat rejected $h_4 - h_1$; the efficiency is the work divided by the heat supplied.
> $w = (3400 - 2300) - (205 - 200) = 1095\,\mathrm{kJ/kg}$, $q_\mathrm{in} = 3400 - 205 = 3195\,\mathrm{kJ/kg}$, $\eta = 0.343$.

:::simboli
w | specific work of the cycle | w = q_\mathrm{in} - q_\mathrm{out} | kJ/kg
q_\mathrm{in} | specific heat supplied | | kJ/kg
q_\mathrm{out} | specific heat rejected | | kJ/kg | a positive quantity
\eta | thermal efficiency | \eta = \frac{w}{q_\mathrm{in}} | –
\eta_\mathrm{O} | efficiency of the Otto cycle | | –
\eta_\mathrm{D} | efficiency of the Diesel cycle | | –
\eta_\mathrm{J} | efficiency of the Joule cycle | | –
\eta_\mathrm{R} | efficiency of the Rankine cycle | | –
\varepsilon | compression ratio | \varepsilon = \frac{V_1}{V_2} | –
\varphi | cut-off ratio (ratio of isobaric expansion) | \varphi = \frac{V_3}{V_2} | –
r_p | pressure ratio | r_p = \frac{p_2}{p_1} | – | denoted by $\pi$ in some places
\kappa | ratio of specific heats | \kappa = \frac{c_p}{c_v} | – | 1.4 for air
c_p | specific heat at constant pressure | | kJ/(kg\,K)
c_v | specific heat at constant volume | | kJ/(kg\,K)
T_1, T_2, T_3, T_4 | temperatures at the characteristic points | | K
p_1, p_2, p_3, p_4 | pressures at the characteristic points | | bar
V_1, V_2, V_3 | volumes at the characteristic points | | m^3
h_1, h_2, h_3, h_4 | specific enthalpies at the points of the Rankine cycle | | kJ/kg
h' | enthalpy of the saturated liquid | | kJ/kg
h'' | enthalpy of the dry saturated vapour | | kJ/kg
s_3, s_4 | specific entropies before and after the turbine | | kJ/(kg\,K)
s' | entropy of the saturated liquid | | kJ/(kg\,K)
s'' | entropy of the dry saturated vapour | | kJ/(kg\,K)
x_4 | dryness fraction of the steam at the turbine outlet | x_4 = \frac{s_4 - s'}{s'' - s'} | – | mass fraction of vapour
w_\mathrm{p} | specific work of the pump | w_\mathrm{p} = v'(p_2 - p_1) | kJ/kg
v' | specific volume of the saturated liquid | | m^3/kg
:::
