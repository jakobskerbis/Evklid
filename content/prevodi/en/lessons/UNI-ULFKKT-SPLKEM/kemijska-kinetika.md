---
izvirnik: faa6b04dd8ed
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the mid-19th century, Ludwig Wilhelmy used a polarimeter to watch how a solution of sucrose in acid slowly turned into a mixture of glucose and fructose. He could measure the angle of rotation of polarised light every few minutes without disturbing the solution. He found that at every moment the rate is proportional to the amount of sucrose still left; this was the first rate law written as an equation. A few decades later, Svante Arrhenius was looking for the answer to another question: why does the same reaction speed up several times over when heated by a few degrees, although the molecules collide only slightly more often?

Both questions are now everyday business for a materials scientist. A manufacturer of adhesive or plastic pipes cannot wait twenty years to see when the material breaks down. So samples are aged at $70$ and $90\,^\circ\mathrm{C}$, and the Arrhenius equation is used to predict the lifetime at room temperature from the degradation rates. You will do such a calculation yourself in Example 3.

## Razlaga

### 1. What the concentration curve shows

Let us start with a picture; the symbols come at the end. For the decomposition of dinitrogen pentoxide, $2\,\mathrm{N_2O_5} \to 4\,\mathrm{NO_2} + \mathrm{O_2}$, at constant temperature we measure:

| $t$ / min | $[\mathrm{N_2O_5}]$ / (mol/L) |
|---|---|
| $0$ | $0.0200$ |
| $23$ | $0.0100$ |
| $46$ | $0.0050$ |
| $69$ | $0.0025$ |

On a graph of concentration against time this is a decreasing curve that is steep at first and then flattens out. You can see two things from the table. First, the rate is not constant: in the first $23$ minutes $0.0100\,\mathrm{mol/L}$ disappears, in the next only $0.0050$. Second, the concentration always halves in the same time, $23$ minutes, no matter where we start. We will put both observations precisely.

### 2. The rate of reaction

**Definition.** For the reaction $a\mathrm{A} + b\mathrm{B} \to c\mathrm{C} + d\mathrm{D}$ in a closed vessel of constant volume, the **rate of reaction** is

$$v = -\frac{1}{a}\frac{\mathrm{d}[\mathrm{A}]}{\mathrm{d}t} = \frac{1}{c}\frac{\mathrm{d}[\mathrm{C}]}{\mathrm{d}t}.$$

Dividing by the stoichiometric coefficient ensures that the reaction has a single rate, whichever substance we follow. The unit is $\mathrm{mol\,L^{-1}\,s^{-1}}$. The **average rate** in an interval is the gradient of the secant on the curve $[\mathrm{A}](t)$ (divided by $-a$), and the **instantaneous rate** is the gradient of the tangent.

### 3. The rate law and reaction order

**Definition.** The **rate law** is an experimentally determined relation between the rate and the concentrations, often of the form

$$v = k[\mathrm{A}]^m[\mathrm{B}]^n.$$

The exponent $m$ is the **order with respect to A**, $n$ the order with respect to B, and $m + n$ the **overall order**. The constant $k$ is the **rate constant**; it depends on the temperature and the catalyst, but not on the concentrations. Its unit depends on the order: $\mathrm{s^{-1}}$ for first order, $\mathrm{L\,mol^{-1}\,s^{-1}}$ for second order.

The order is a property of the **mechanism**, not of the way the equation is written: in general $m \ne a$. In the decomposition of $\mathrm{N_2O_5}$ the coefficient is $2$, but the order is $1$. We determine the order by measurement, for example by the **method of initial rates**: we change the initial concentration of one substance and observe by what factor the initial rate changes. If the rate quadruples when $[\mathrm{A}]$ is doubled, then $2^m = 4$ and $m = 2$.

:::premisli
When the concentration of substance A is doubled, the initial rate does not change. What do you conclude about the order with respect to A, and what does this say about the role of A in the slowest step of the mechanism?
---
$2^m = 1$, so $m = 0$: the rate does not depend on $[\mathrm{A}]$. A does not take part in the rate-determining step; it is consumed only in a fast step after it (or else the catalyst surface is saturated with A).
:::

### 4. Integrated rate laws and half-life

By integrating the rate law we find how the concentration changes with time. Below, the reaction is $\mathrm{A} \to$ products with $v = k[\mathrm{A}]^m$. For a reaction $a\mathrm{A} \to$ products, the consumption of A is $-\mathrm{d}[\mathrm{A}]/\mathrm{d}t = a\,v$, so in the relations below $k$ is replaced by $ak$ (the consumption constant of substance A). When you are given data, always check which constant is meant.

**Derivation for first order.** $-\dfrac{\mathrm{d}[\mathrm{A}]}{\mathrm{d}t} = k[\mathrm{A}]$. We separate the variables and integrate from $0$ to $t$: $\int \dfrac{\mathrm{d}[\mathrm{A}]}{[\mathrm{A}]} = -k\int\mathrm{d}t$, so $\ln\dfrac{[\mathrm{A}]}{[\mathrm{A}]_0} = -kt$ and

$$[\mathrm{A}] = [\mathrm{A}]_0\,e^{-kt}.$$

The **half-life** $t_{1/2}$ is the time in which the concentration falls to half. For first order, $\tfrac12 = e^{-kt_{1/2}}$ gives

$$t_{1/2} = \frac{\ln 2}{k},$$

which is independent of the initial concentration, exactly as for $\mathrm{N_2O_5}$ in the table (the consumption constant of $\mathrm{N_2O_5}$ is $\ln 2/23\,\mathrm{min} \approx 0.030\,\mathrm{min^{-1}}$).

An overview of the three orders you meet most often (the linear graph reveals the order):

- **Zero order:** $[\mathrm{A}] = [\mathrm{A}]_0 - kt$; straight line of $[\mathrm{A}]$ against $t$; $t_{1/2} = [\mathrm{A}]_0/(2k)$.
- **First order:** $\ln[\mathrm{A}] = \ln[\mathrm{A}]_0 - kt$; straight line of $\ln[\mathrm{A}]$ against $t$; $t_{1/2} = \ln 2/k$.
- **Second order:** $1/[\mathrm{A}] = 1/[\mathrm{A}]_0 + kt$; straight line of $1/[\mathrm{A}]$ against $t$; $t_{1/2} = 1/(k[\mathrm{A}]_0)$.

For second order, each half-life is twice as long as the previous one, because $[\mathrm{A}]_0$ for the next interval has halved.

### 5. The mechanism in one paragraph

The equation of a reaction gives only the reactants and products. The **mechanism** is the sequence of **elementary reactions**, each of which takes place in a single collision or decomposition. For an elementary reaction the order is guaranteed to equal the **molecularity** (for a composite reaction they can agree only by chance): a unimolecular one ($\mathrm{A} \to$) is first order, a bimolecular one ($\mathrm{A} + \mathrm{B} \to$) second order. If one step is much slower than the others, it is the **rate-determining step**; the rate law of the overall reaction is then its rate law.

### 6. Temperature and activation energy

Imagine an energy diagram: the horizontal axis shows the progress of the reaction, the vertical axis the energy. The reactants are in one valley, the products in another, and between them there is a hill. The top of the hill is the **transition state** (activated complex), and the height of the hill above the reactants is the **activation energy** $E_a$. The difference between the valleys is the reaction enthalpy $\Delta H$; it does not affect the rate.

According to **collision theory**, only molecules that collide with a suitable orientation and with an energy of at least $E_a$ react. The fraction of collisions with enough energy is proportional to $e^{-E_a/RT}$. For $E_a = 50\,\mathrm{kJ/mol}$ this fraction is about $1.7 \cdot 10^{-9}$ at $25\,^\circ\mathrm{C}$, and $3.3 \cdot 10^{-9}$ at $35\,^\circ\mathrm{C}$: twice as many, although there are only about $2\,\%$ more collisions. This is Arrhenius's answer.

**The Arrhenius equation.**

$$k = A\,e^{-E_a/(RT)},$$

where $A$ is the pre-exponential (frequency) factor, $R = 8.314\,\mathrm{J\,mol^{-1}\,K^{-1}}$ and $T$ is the absolute temperature. Taking logarithms gives a straight line $\ln k = \ln A - \dfrac{E_a}{R}\cdot\dfrac{1}{T}$ with gradient $-E_a/R$. For two temperatures:

$$\ln\frac{k_2}{k_1} = \frac{E_a}{R}\left(\frac{1}{T_1} - \frac{1}{T_2}\right).$$

### 7. Catalysis

**Definition.** A **catalyst** is a substance that increases the rate of a reaction but is itself chemically unchanged after the reaction. It opens up another path for the reaction (a different mechanism) with a lower activation energy.

**Theorem.** A catalyst changes neither $\Delta H$ nor $\Delta G$ of the reaction, and therefore not the equilibrium constant $K$ either; it speeds up the reaction equally in both directions, so equilibrium is merely reached sooner.

**Justification.** $\Delta G^\circ = -RT\ln K$ is a difference between the states of the reactants and products, which the catalyst does not change. Since for an elementary step $K = k_{\to}/k_{\leftarrow}$ and both directions pass through the same lower transition state, both constants increase by the same factor.

**Homogeneous catalysis:** the catalyst is in the same phase as the reactants. Examples: iodide ions in the decomposition of hydrogen peroxide in water, acids in esterification.

**Heterogeneous catalysis:** the catalyst is in a different phase, usually a solid with gaseous or liquid reactants. The reaction takes place on the surface in steps: adsorption, reaction of the adsorbed particles, desorption of the products. Examples: platinum, palladium and rhodium in a car's catalytic converter, iron in ammonia synthesis, $\mathrm{MnO_2}$ in the decomposition of $\mathrm{H_2O_2}$. What matters is a large surface (porous supports, nanoparticles) and a clean surface: lead or sulfur **poison** the catalyst, because they occupy the active sites.

:::premisli
In the first few minutes after a cold start, a car's catalytic converter hardly works at all. Why, if a catalyst lowers the activation energy?
---
The lowered activation energy is still greater than zero; the rate constant on the surface still depends on temperature according to the Arrhenius equation. At a low temperature the surface reaction is too slow and the gases pass through almost unchanged. The catalyst starts to work effectively only at a few hundred degrees.
:::

## Rešeni primeri

### Example 1 (easier)

In the decomposition $2\,\mathrm{N_2O_5} \to 4\,\mathrm{NO_2} + \mathrm{O_2}$ at a higher temperature than in the table from the explanation, the concentration of $\mathrm{N_2O_5}$ falls from $0.0200$ to $0.0169\,\mathrm{mol/L}$ in $100\,\mathrm{s}$. What is the average rate of reaction in this interval, and at what average rates are $\mathrm{NO_2}$ and $\mathrm{O_2}$ formed?

**Podatki:** $[\mathrm{N_2O_5}]_0 = 0.0200\,\mathrm{mol/L}$, $[\mathrm{N_2O_5}] = 0.0169\,\mathrm{mol/L}$, $\Delta t = 100\,\mathrm{s}$, coefficients $2$; $4$; $1$
**Iščemo:** $v$, the rate of formation of $\mathrm{NO_2}$ and $\mathrm{O_2}$

:::formula
$v = -\dfrac{1}{2}\dfrac{\Delta[\mathrm{N_2O_5}]}{\Delta t} = \dfrac{1}{4}\dfrac{\Delta[\mathrm{NO_2}]}{\Delta t} = \dfrac{\Delta[\mathrm{O_2}]}{\Delta t}$
:::

**Rešitev:**

1. Change in concentration: $\Delta[\mathrm{N_2O_5}] = 0.0169 - 0.0200 = -0.0031\,\mathrm{mol/L}$.
2. We divide by the coefficient $2$ so that the rate of reaction does not depend on the substance chosen: $v = 0.0031/(2 \cdot 100)\,\mathrm{mol\,L^{-1}\,s^{-1}} = 1.55 \cdot 10^{-5}\,\mathrm{mol\,L^{-1}\,s^{-1}}$.
3. $\mathrm{NO_2}$ has coefficient $4$: it is formed at a rate of $4v = 6.2 \cdot 10^{-5}\,\mathrm{mol\,L^{-1}\,s^{-1}}$.
4. $\mathrm{O_2}$ has coefficient $1$: it is formed at a rate of $v = 1.55 \cdot 10^{-5}\,\mathrm{mol\,L^{-1}\,s^{-1}}$.
5. Answer: the average rate of reaction is $1.55 \cdot 10^{-5}\,\mathrm{mol\,L^{-1}\,s^{-1}}$; $\mathrm{NO_2}$ is formed four times as fast, and $\mathrm{O_2}$ at the same rate.

### Example 2

For the reaction $\mathrm{A} + \mathrm{B} \to \mathrm{P}$ the following initial rates were measured (concentrations in $\mathrm{mol/L}$, rates in $\mathrm{mol\,L^{-1}\,s^{-1}}$):

| $[\mathrm{A}]_0$ | $[\mathrm{B}]_0$ | $v_0$ |
|---|---|---|
| $0.10$ | $0.10$ | $2.0 \cdot 10^{-4}$ |
| $0.20$ | $0.10$ | $8.0 \cdot 10^{-4}$ |
| $0.10$ | $0.20$ | $4.0 \cdot 10^{-4}$ |

Determine the rate law, the rate constant with its unit, and the initial rate at $[\mathrm{A}]_0 = 0.15\,\mathrm{mol/L}$ and $[\mathrm{B}]_0 = 0.25\,\mathrm{mol/L}$.

**Podatki:** three measurements in the table; new initial concentrations $[\mathrm{A}]_0 = 0.15\,\mathrm{mol/L}$, $[\mathrm{B}]_0 = 0.25\,\mathrm{mol/L}$
**Iščemo:** $m$, $n$, $k$, the new $v_0$

:::formula
$v_0 = k[\mathrm{A}]_0^m[\mathrm{B}]_0^n$; from the ratio of two measurements in which only one concentration changes: $\dfrac{v_2}{v_1} = 2^m$
:::

**Rešitev:**

1. Measurements 1 and 2: $[\mathrm{B}]$ is the same, $[\mathrm{A}]$ doubles, the rate quadruples: $2^m = 4$, $m = 2$.
2. Measurements 1 and 3: $[\mathrm{A}]$ is the same, $[\mathrm{B}]$ doubles, the rate doubles: $n = 1$. The overall order is $3$.
3. From measurement 1: $k = \dfrac{2.0 \cdot 10^{-4}}{0.10^2 \cdot 0.10}\,\mathrm{L^2\,mol^{-2}\,s^{-1}} = 0.20\,\mathrm{L^2\,mol^{-2}\,s^{-1}}$. The unit follows from $\mathrm{mol\,L^{-1}\,s^{-1}} = [k]\,(\mathrm{mol/L})^3$.
4. New rate: $v_0 = 0.20 \cdot 0.15^2 \cdot 0.25\,\mathrm{mol\,L^{-1}\,s^{-1}} \approx 1.1 \cdot 10^{-3}\,\mathrm{mol\,L^{-1}\,s^{-1}}$.
5. Answer: $v = k[\mathrm{A}]^2[\mathrm{B}]$ with $k = 0.20\,\mathrm{L^2\,mol^{-2}\,s^{-1}}$; at the new concentrations the initial rate is about $1.1 \cdot 10^{-3}\,\mathrm{mol\,L^{-1}\,s^{-1}}$.

### Example 3 (harder)

A structural adhesive degrades by first-order kinetics. In accelerated ageing, the half-life of degradation is $2000\,\mathrm{h}$ at $70\,^\circ\mathrm{C}$ and $400\,\mathrm{h}$ at $90\,^\circ\mathrm{C}$. Calculate the activation energy and the pre-exponential factor, and predict how long it takes at $25\,^\circ\mathrm{C}$ for $10\,\%$ of the adhesive to degrade (this is the agreed limit of usability).

**Podatki:** first order; $T_1 = 343.15\,\mathrm{K}$, $t_{1/2{,}1} = 2000\,\mathrm{h}$; $T_2 = 363.15\,\mathrm{K}$, $t_{1/2{,}2} = 400\,\mathrm{h}$; $T_0 = 298.15\,\mathrm{K}$; limit: $90\,\%$ remains; $R = 8.314\,\mathrm{J\,mol^{-1}\,K^{-1}}$
**Iščemo:** $E_a$, $A$, the time $t_{10}$ at $25\,^\circ\mathrm{C}$

:::formula
$k = \dfrac{\ln 2}{t_{1/2}}$; $\ln\dfrac{k_2}{k_1} = \dfrac{E_a}{R}\left(\dfrac{1}{T_1} - \dfrac{1}{T_2}\right)$; $t_{10} = \dfrac{-\ln 0.90}{k_0}$
:::

**Rešitev:**

1. Rate constants: $k_1 = 0.6931/2000\,\mathrm{h^{-1}} \approx 3.47 \cdot 10^{-4}\,\mathrm{h^{-1}}$, $k_2 = 0.6931/400\,\mathrm{h^{-1}} \approx 1.73 \cdot 10^{-3}\,\mathrm{h^{-1}}$; ratio $k_2/k_1 = 5$.
2. Difference of the reciprocal temperatures: $1/343.15 - 1/363.15 \approx 1.605 \cdot 10^{-4}\,\mathrm{K^{-1}}$.
3. Activation energy: $E_a = \dfrac{8.314 \cdot \ln 5}{1.605 \cdot 10^{-4}}\,\mathrm{J/mol} \approx 8.34 \cdot 10^4\,\mathrm{J/mol} = 83.4\,\mathrm{kJ/mol}$.
4. Pre-exponential factor from $k_1$: $A = k_1\,e^{E_a/(RT_1)} \approx 3.47 \cdot 10^{-4} \cdot e^{29.22}\,\mathrm{h^{-1}} \approx 1.7 \cdot 10^9\,\mathrm{h^{-1}}$.
5. The constant at $25\,^\circ\mathrm{C}$ from the two-point form starting from $T_1$: $1/298.15 - 1/343.15 \approx 4.398 \cdot 10^{-4}\,\mathrm{K^{-1}}$, exponent $\dfrac{83\,373}{8.314} \cdot 4.398 \cdot 10^{-4} \approx 4.41$, so $k_0 = k_1/e^{4.41} \approx 3.47 \cdot 10^{-4}/82.3\,\mathrm{h^{-1}} \approx 4.21 \cdot 10^{-6}\,\mathrm{h^{-1}}$.
6. Degradation of $10\,\%$ means $[\mathrm{A}]/[\mathrm{A}]_0 = 0.90$: $t_{10} = \dfrac{-\ln 0.90}{k_0} = \dfrac{0.1054}{4.21 \cdot 10^{-6}}\,\mathrm{h} \approx 2.50 \cdot 10^4\,\mathrm{h}$.
7. In years: $2.50 \cdot 10^4/8760 \approx 2.9$ years.
8. Answer: $E_a \approx 83.4\,\mathrm{kJ/mol}$, $A \approx 1.7 \cdot 10^9\,\mathrm{h^{-1}}$; at $25\,^\circ\mathrm{C}$, $10\,\%$ of the adhesive degrades in about $2.5 \cdot 10^4\,\mathrm{h}$, that is, in just under three years. The prediction holds only if the degradation mechanism does not change between $25$ and $90\,^\circ\mathrm{C}$.

### Example 4: your turn

The decomposition of $\mathrm{N_2O_5}$ in solution is first order with $k = 5.0 \cdot 10^{-4}\,\mathrm{s^{-1}}$. The initial concentration is $0.050\,\mathrm{mol/L}$. What is the half-life, and what is the concentration after $30$ minutes?

**Podatki:** first order, $k = 5.0 \cdot 10^{-4}\,\mathrm{s^{-1}}$, $[\mathrm{A}]_0 = 0.050\,\mathrm{mol/L}$, $t = 30\,\mathrm{min}$
**Iščemo:** $t_{1/2}$, $[\mathrm{A}]$ after $30\,\mathrm{min}$

:::formula
$t_{1/2} = \dfrac{\ln 2}{k}$, $[\mathrm{A}] = [\mathrm{A}]_0\,e^{-kt}$
:::

**Rešitev:**

1. $t_{1/2} = 0.6931/(5.0 \cdot 10^{-4})\,\mathrm{s} \approx 1386\,\mathrm{s} \approx 23\,\mathrm{min}$.
2. Convert the time to seconds, because $k$ is in $\mathrm{s^{-1}}$: $t = 1800\,\mathrm{s}$, $kt = 0.90$.
3. Now you: calculate the remaining concentration and check whether the result makes sense given the half-life.

:::premisli
What is $[\mathrm{A}]$ after $30$ minutes?
---
$[\mathrm{A}] = 0.050 \cdot e^{-0.90}\,\mathrm{mol/L} \approx 0.050 \cdot 0.407\,\mathrm{mol/L} \approx 0.020\,\mathrm{mol/L}$. This makes sense: $30$ minutes is a little more than one half-life, so a little less than half remains.
:::

## Pogoste napake

- **Order from the stoichiometric coefficients.** “The reaction is $2\,\mathrm{N_2O_5} \to \ldots$, so it is second order.” The order is experimental and reflects the mechanism; it equals the coefficient only for an elementary reaction.
- **The half-life is constant for all reactions.** It is constant only for first order. For second order it gets longer with each halving, for zero order it gets shorter.
- **Temperature in °C in the Arrhenius equation.** Insert the absolute temperature in kelvins; with °C you get a wrong result, and at $0\,^\circ\mathrm{C}$ even a meaningless one.
- **A catalyst shifts the equilibrium.** A catalyst does not change $K$; equilibrium is merely reached sooner. In ammonia synthesis, the equilibrium yield is increased by high pressure; a higher temperature actually lowers it (the reaction is exothermic) and is needed only for the sake of the rate. The catalyst merely shortens the time to equilibrium.
- **A more exothermic reaction is faster.** The rate is determined by the height of the hill $E_a$, not by the difference between the valleys. A very exothermic reaction can be very slow (the burning of wood at room temperature).

## Povzetek

- Rate of reaction: $v = -\frac{1}{a}\frac{\mathrm{d}[\mathrm{A}]}{\mathrm{d}t}$; unit $\mathrm{mol\,L^{-1}\,s^{-1}}$.
- Rate law $v = k[\mathrm{A}]^m[\mathrm{B}]^n$; the order is experimental (method of initial rates, linear graphs).
- First order: $[\mathrm{A}] = [\mathrm{A}]_0e^{-kt}$, $t_{1/2} = \ln 2/k$ (independent of $[\mathrm{A}]_0$); second order: $1/[\mathrm{A}] = 1/[\mathrm{A}]_0 + kt$, $t_{1/2} = 1/(k[\mathrm{A}]_0)$; zero order: $t_{1/2} = [\mathrm{A}]_0/(2k)$.
- Arrhenius: $k = Ae^{-E_a/(RT)}$; $\ln(k_2/k_1) = \frac{E_a}{R}(1/T_1 - 1/T_2)$; $T$ in kelvins.
- A catalyst opens a path with a lower $E_a$ and does not change $\Delta H$ and $K$; homogeneous and heterogeneous catalysis (adsorption, reaction, desorption; poisoning).

## Za izpit

You must be able to state:

- the definitions of rate of reaction, rate law, order, rate constant with its units, and half-life;
- the derivation of the first-order integrated rate law and half-life, and the zero-order and second-order integrated rate laws;
- the difference between order and molecularity, and the concept of the rate-determining step;
- the Arrhenius equation, the meaning of $E_a$ and $A$, and the two-point form;
- what a catalyst changes and what it does not, with reasons, and the difference between homogeneous and heterogeneous catalysis.

### Exercise 1

In the decomposition $2\,\mathrm{NO_2} \to 2\,\mathrm{NO} + \mathrm{O_2}$ at $600\,\mathrm{K}$, the following $[\mathrm{NO_2}]$ were measured: $t = 0$: $0.0100\,\mathrm{mol/L}$; $50\,\mathrm{s}$: $0.00787$; $100\,\mathrm{s}$: $0.00649$; $200\,\mathrm{s}$: $0.00481\,\mathrm{mol/L}$. (a) Find out whether the reaction is first or second order, and determine the consumption constant of $\mathrm{NO_2}$ ($-\mathrm{d}[\mathrm{NO_2}]/\mathrm{d}t = k[\mathrm{NO_2}]^m$) with its unit. (b) Calculate the half-life at this initial concentration. (c) A catalyst lowers the activation energy by $20\,\mathrm{kJ/mol}$ (the pre-exponential factor stays the same). By what factor does the rate increase at $600\,\mathrm{K}$, and how long does it take with the catalyst for the concentration to fall from $0.0100$ to $0.00481\,\mathrm{mol/L}$?

**Rešitev:**

1. Test for first order: $\ln[\mathrm{NO_2}]$ is $-4.605$; $-4.845$; $-5.037$; $-5.337$. Gradients over the intervals: $-0.240/50 \approx -0.0048$; $-0.192/50 \approx -0.0038$; $-0.300/100 \approx -0.0030\,\mathrm{s^{-1}}$. It is not a straight line, so the reaction is not first order.
2. Test for second order: $1/[\mathrm{NO_2}]$ is $100$; $127$; $154$; $208\,\mathrm{L/mol}$. Increments per $50\,\mathrm{s}$: $27$, $27$, $27$ (the last interval $54$ per $100\,\mathrm{s}$). A straight line, so second order.
3. (a) $k$ is the gradient: $k = (208 - 100)/200\,\mathrm{L\,mol^{-1}\,s^{-1}} = 0.54\,\mathrm{L\,mol^{-1}\,s^{-1}}$.
4. (b) $t_{1/2} = \dfrac{1}{k[\mathrm{NO_2}]_0} = \dfrac{1}{0.54 \cdot 0.0100}\,\mathrm{s} \approx 185\,\mathrm{s}$.
5. (c) With the same $A$, the ratio of the constants is $\dfrac{k_{cat}}{k} = e^{\Delta E_a/(RT)} = e^{20\,000/(8.314 \cdot 600)} = e^{4.01} \approx 55$.
6. For second order, the same fall in concentration requires $\Delta(1/[\mathrm{NO_2}]) = 108\,\mathrm{L/mol}$; the time is inversely proportional to $k$: $200\,\mathrm{s}/55 \approx 3.6\,\mathrm{s}$.
7. Answer: the reaction is second order, $k = 0.54\,\mathrm{L\,mol^{-1}\,s^{-1}}$, $t_{1/2} \approx 185\,\mathrm{s}$; the catalyst speeds it up about $55$ times, and the fall to $0.00481\,\mathrm{mol/L}$ takes only about $3.6\,\mathrm{s}$.

### Exercise 2

Derive the integrated rate law for a second-order reaction $\mathrm{A} \to$ products, and from it the half-life. Explain why the half-life is independent of the initial concentration for first order but not for second. Then explain precisely why a catalyst does not change the equilibrium constant.

**Rešitev:**

1. $-\dfrac{\mathrm{d}[\mathrm{A}]}{\mathrm{d}t} = k[\mathrm{A}]^2$. We separate the variables: $-\dfrac{\mathrm{d}[\mathrm{A}]}{[\mathrm{A}]^2} = k\,\mathrm{d}t$.
2. We integrate from $0$ to $t$: $\dfrac{1}{[\mathrm{A}]} - \dfrac{1}{[\mathrm{A}]_0} = kt$.
3. At $t = t_{1/2}$ we have $[\mathrm{A}] = [\mathrm{A}]_0/2$: $\dfrac{2}{[\mathrm{A}]_0} - \dfrac{1}{[\mathrm{A}]_0} = kt_{1/2}$, so $t_{1/2} = \dfrac{1}{k[\mathrm{A}]_0}$.
4. For first order, the relative rate $-\frac{1}{[\mathrm{A}]}\frac{\mathrm{d}[\mathrm{A}]}{\mathrm{d}t} = k$ is constant: the same fraction disappears in every equal interval. For second order, the relative rate is $k[\mathrm{A}]$ and falls as the concentration decreases, so halving takes longer and longer.
5. Catalyst: the equilibrium constant is determined by $\Delta G^\circ = -RT\ln K$, which is the difference between the Gibbs energies of the products and the reactants; a catalyst changes neither of these states. Kinetically: at equilibrium $k_{\to}[\ldots] = k_{\leftarrow}[\ldots]$, $K = k_{\to}/k_{\leftarrow}$; the new path has the same transition state for both directions, so $E_a$ is lowered by the same $\Delta E_a$ in both directions and (with unchanged pre-exponential factors) both constants increase by the same factor $e^{\Delta E_a/(RT)}$, so the ratio stays the same.

### Exercise 3

The proposed mechanism for the decomposition of $\mathrm{H_2O_2}$ with iodide is: (1) $\mathrm{H_2O_2} + \mathrm{I^-} \to \mathrm{H_2O} + \mathrm{IO^-}$ (slow); (2) $\mathrm{H_2O_2} + \mathrm{IO^-} \to \mathrm{H_2O} + \mathrm{O_2} + \mathrm{I^-}$ (fast). (a) Write the overall reaction and identify the catalyst, the intermediate and the molecularity of the steps. (b) Write the rate law predicted by the mechanism. (c) In an experiment, $k_1 = 0.0115\,\mathrm{L\,mol^{-1}\,s^{-1}}$, $[\mathrm{I^-}] = 0.10\,\mathrm{mol/L}$ and it does not change during the reaction. Show that the reaction is then pseudo-first-order, and calculate the half-life of $\mathrm{H_2O_2}$.

**Rešitev:**

1. (a) Sum: $2\,\mathrm{H_2O_2} \to 2\,\mathrm{H_2O} + \mathrm{O_2}$. $\mathrm{I^-}$ is consumed in step 1 and returned in step 2: a catalyst (homogeneous). $\mathrm{IO^-}$ is formed and consumed: an intermediate. Both steps are bimolecular.
2. (b) The slow step determines the rate, and for an elementary step the order equals the molecularity: $v = k_1[\mathrm{H_2O_2}][\mathrm{I^-}]$, first order with respect to each substance, second order overall.
3. (c) Each slow step is immediately followed by the fast one, which consumes one more molecule of $\mathrm{H_2O_2}$, so the consumption is $-\mathrm{d}[\mathrm{H_2O_2}]/\mathrm{d}t = 2v = 2k_1[\mathrm{I^-}][\mathrm{H_2O_2}]$. Since $[\mathrm{I^-}]$ is constant, this is $k'[\mathrm{H_2O_2}]$ with $k' = 2k_1[\mathrm{I^-}] = 2 \cdot 0.0115 \cdot 0.10\,\mathrm{s^{-1}} = 2.30 \cdot 10^{-3}\,\mathrm{s^{-1}}$: pseudo-first-order.
4. $t_{1/2} = \ln 2/k' = 0.6931/(2.30 \cdot 10^{-3})\,\mathrm{s} \approx 301\,\mathrm{s} \approx 5.0\,\mathrm{min}$.
5. Answer: iodide is the catalyst, $\mathrm{IO^-}$ the intermediate; $v = k_1[\mathrm{H_2O_2}][\mathrm{I^-}]$; at constant iodide, $\mathrm{H_2O_2}$ decomposes by pseudo-first-order kinetics with a half-life of about $5\,\mathrm{min}$. Doubling the iodide would halve it.

## Drugače: Na sliki

Energy diagram of the same reaction without and with a catalyst:

:::risba skica
opis: Energy diagram: the vertical axis is the energy E, the horizontal axis the progress of the reaction. Both curves start at the level of the reactants and end at the lower level of the products. The solid curve without a catalyst has a high peak, the dashed curve with a catalyst has a lower peak. Vertical arrows show the activation energy from the level of the reactants to the peak: the longer one (E with subscript a) without a catalyst, the shorter one with a catalyst. The difference between the levels of the reactants and products, ΔH, is the same for both paths.
območje: -0,5; -0,8 .. 15,6; 8,5
črta: 0; 0 -> 0; 8 | puščica
črta: 0; 0 -> 13,5; 0 | puščica
napis: 0,3; 8 | E | desno
napis: 12,5; -0,45 | progress of the reaction | levo
črta: 2; 3 -> 12,6; 3 | siva črtkano
črta: 1; 3 -> 2; 3 -> 2,25; 3,04 -> 2,5; 3,15 -> 2,75; 3,34 -> 3; 3,59 -> 3,25; 3,89 -> 3,5; 4,23 -> 3,75; 4,61 -> 4; 5 -> 4,25; 5,39 -> 4,5; 5,77 -> 4,75; 6,11 -> 5; 6,41 -> 5,25; 6,66 -> 5,5; 6,85 -> 5,75; 6,96 -> 6; 7 -> 6,25; 6,95 -> 6,5; 6,79 -> 6,75; 6,54 -> 7; 6,19 -> 7,25; 5,78 -> 7,5; 5,3 -> 7,75; 4,79 -> 8; 4,25 -> 8,25; 3,71 -> 8,5; 3,2 -> 8,75; 2,72 -> 9; 2,31 -> 9,25; 1,96 -> 9,5; 1,71 -> 9,75; 1,55 -> 10; 1,5 -> 11; 1,5 | modra debelo
črta: 1; 3 -> 2; 3 -> 2,25; 3,02 -> 2,5; 3,08 -> 2,75; 3,17 -> 3; 3,29 -> 3,25; 3,44 -> 3,5; 3,62 -> 3,75; 3,8 -> 4; 4 -> 4,25; 4,2 -> 4,5; 4,38 -> 4,75; 4,56 -> 5; 4,71 -> 5,25; 4,83 -> 5,5; 4,92 -> 5,75; 4,98 -> 6; 5 -> 6,25; 4,97 -> 6,5; 4,87 -> 6,75; 4,71 -> 7; 4,49 -> 7,25; 4,22 -> 7,5; 3,92 -> 7,75; 3,59 -> 8; 3,25 -> 8,25; 2,91 -> 8,5; 2,58 -> 8,75; 2,28 -> 9; 2,01 -> 9,25; 1,79 -> 9,5; 1,63 -> 9,75; 1,53 -> 10; 1,5 -> 11; 1,5 | oranžna črtkano debelo
napis: 0,2; 2,4 | reactants | desno
napis: 10,6; 0,9 | products
črta: 8,3; 7,7 -> 9,2; 7,7 | modra debelo
napis: 9,4; 7,7 | without catalyst | desno | modra
črta: 8,3; 6,8 -> 9,2; 6,8 | oranžna črtkano debelo
napis: 9,4; 6,8 | with catalyst | desno | oranžna
puščica: 5,85; 3 -> 5,85; 7 | | | modra
napis: 6; 7,95 | E_a | sredina | modra
puščica: 6,15; 3 -> 6,15; 5 | | | oranžna
napis: 6,3; 1,6 | E_a with cat. | sredina | oranžna
puščica: 12,2; 3 -> 12,2; 1,5 | ΔH | desno | siva
podnapis: The catalyst lowers the peak (the activation energy), while the levels of the reactants and products stay the same.
:::

The higher hill is the path without a catalyst, the lower one the path with a catalyst. Both paths start and end in the same valleys: $\Delta H$ is the same, the only difference is in the height of the hill $E_a$.

## Drugače: Z analogijo

**A hill between valleys.** Balls (molecules) jiggle about at random in a valley; only one that a collision kicks hard enough gets over the pass. A higher pass means that this happens rarely; heating means stronger and more frequent kicks, so the fraction of successful balls increases much more than the number of kicks. A catalyst is a cutting through the hill: the valleys stay at the same height, only the pass is lower.

**Popcorn and first order.** In the pot, each kernel pops independently of the others, with the same probability in every second. So in each second the same **fraction** of the kernels still whole pops, which is exactly first order; the half-life is the time in which half of the remaining kernels pop, however many there were.

**The dance floor and second order.** If a dancer has to find a partner for the “reaction”, the number of meetings is proportional to the square of the number of single dancers. When half of them are left, they meet four times less often, so each successive halving drags on longer.

## Drugače: Uporaba v stroki

**Accelerated ageing of materials.** Manufacturers of polymers, adhesives, cables and medicines store samples at an elevated temperature and use the Arrhenius equation to predict the lifetime in use, as in Example 3. For medicines this gives the shelf life. The condition is that the degradation mechanism does not change within the temperature range.

**The catalytic converter in a car.** A three-way catalytic converter made of Pt, Pd and Rh on a ceramic honeycomb with a large surface area oxidises $\mathrm{CO}$ and hydrocarbons and reduces $\mathrm{NO_x}$. That is why unleaded petrol is essential: lead poisons the catalyst.

**Setting of cement and epoxies.** The hydration of cement and the crosslinking of epoxy resins are chemical reactions whose rate increases with temperature. In winter, builders heat concrete or add accelerators, and in summer they cool it so that it does not set too quickly and crack.

**Ammonia synthesis.** An iron catalyst with promoters allows the reaction $\mathrm{N_2} + 3\,\mathrm{H_2} \to 2\,\mathrm{NH_3}$ to run fast enough in industry at about $400$ to $500\,^\circ\mathrm{C}$. Without a catalyst, equilibrium at this temperature would be reached only after a very long time.

## Drugače: Bolj natančno

**Transition state theory.** The Eyring equation $k = \dfrac{k_\mathrm{B}T}{h}e^{-\Delta G^\ddagger/(RT)}$ explains the pre-exponential factor by the entropy of activation: an ordered transition state (two molecules have to be precisely oriented) reduces $A$. The Arrhenius equation is a good approximation when $\Delta H^\ddagger$ is much larger than $RT$.

**The steady-state approximation.** For mechanisms without a single markedly slow step, we assume that after a short initial period the concentration of the intermediate is constant, $\mathrm{d}[\mathrm{I}]/\mathrm{d}t \approx 0$. This gives us rate laws such as the Michaelis-Menten equation for enzymes.

## Preveri se

? Which change does NOT change the rate constant $k$ of a given reaction?
- Raising the temperature by $10\,^\circ\mathrm{C}$.
~ According to the Arrhenius equation, $k$ depends strongly on temperature.
- Adding a catalyst.
~ A catalyst opens a path with a lower $E_a$ and so increases $k$.
+ Doubling the initial concentration of the reactant.
- Replacing a homogeneous catalyst with a heterogeneous one.
~ A different catalyst means a different mechanism and a different $E_a$, and hence a different $k$.
> The rate constant depends on the temperature and the mechanism (catalyst), not on the concentrations. A higher concentration increases the rate $v$, but $k$ stays the same.

? A first-order reaction has a half-life of $12\,\mathrm{min}$. The initial concentration is $0.80\,\mathrm{mol/L}$. What is the concentration after $36\,\mathrm{min}$?
- $0.27\,\mathrm{mol/L}$
~ You divided the concentration by $3$ (the number of half-lives) instead of halving it three times.
+ $0.10\,\mathrm{mol/L}$
- $0.20\,\mathrm{mol/L}$
~ This is the concentration after two half-lives ($24\,\mathrm{min}$).
> $36\,\mathrm{min}$ is three half-lives: $0.80 \to 0.40 \to 0.20 \to 0.10\,\mathrm{mol/L}$; overall $0.80/2^3$.

? Why does the rate of many reactions approximately double when the temperature rises from $25$ to $35\,^\circ\mathrm{C}$?
- Because the number of collisions between molecules doubles.
~ Because of the higher speed of the molecules, the number of collisions increases by only about $2\,\%$.
+ Because the fraction of collisions with an energy of at least $E_a$ (proportional to $e^{-E_a/RT}$) approximately doubles for $E_a \approx 50\,\mathrm{kJ/mol}$.
- Because the activation energy decreases with temperature.
~ $E_a$ is a property of the mechanism and is constant over a narrow temperature range; what changes is the fraction of molecules that exceed it.
> For $E_a = 50\,\mathrm{kJ/mol}$, $e^{-E_a/RT}$ at $308\,\mathrm{K}$ is about $1.9$ times as large as at $298\,\mathrm{K}$, which explains almost all of the speeding up.

? A student determines the order of the reaction $2\,\mathrm{NO} + \mathrm{O_2} \to 2\,\mathrm{NO_2}$: “1. The coefficient of NO is $2$. 2. So the reaction is second order with respect to NO. 3. The coefficient of $\mathrm{O_2}$ is $1$, so first order. 4. Rate law: $v = k[\mathrm{NO}]^2[\mathrm{O_2}]$.” Which step is wrong as a piece of reasoning?
- Step 1.
~ The coefficient really is $2$; the mistake is in the conclusion the student draws from it.
+ Step 2: the order is determined not from the coefficients but from measurements.
- Step 4.
~ Step 4 is only a consequence of the previous ones; the final law happens to agree with the measurements here, but the reasoning is not valid.
> The order is an experimental property. For this reaction the measurements do give $v = k[\mathrm{NO}]^2[\mathrm{O_2}]$, but this does not follow from the coefficients (for $2\,\mathrm{N_2O_5}$ the order is $1$). Step 3 has the same mistake as step 2.

? Milk in the fridge ($4\,^\circ\mathrm{C}$) keeps several days longer than on the table ($22\,^\circ\mathrm{C}$). What is the best explanation?
- The cold kills the bacteria.
~ At $4\,^\circ\mathrm{C}$ most bacteria survive; it is just that their reactions run more slowly.
+ The enzyme reactions by which bacteria grow and sour the milk have an activation energy, so they are much slower at a lower temperature.
- At a lower temperature the equilibrium of souring shifts back.
~ Souring is almost irreversible; cold does not shift the equilibrium, it slows down the rate.
> According to the Arrhenius equation, rate constants decrease exponentially at a lower temperature. For typical $E_a$, a temperature lower by $18\,^\circ\mathrm{C}$ means reactions that are several times slower.

:::simboli
v | rate of reaction | v = -\frac{1}{a}\frac{\mathrm{d}[\mathrm{A}]}{\mathrm{d}t} | mol\,L^{-1}\,s^{-1}
v_0 | initial rate of reaction | | mol\,L^{-1}\,s^{-1}
a, b, c, d | stoichiometric coefficients | | –
\mathrm{A} | reactant A | | | $[\mathrm{A}]$ concentration in mol/L, $[\mathrm{A}]_0$ initial
\mathrm{B} | reactant B | | | $[\mathrm{B}]$ concentration in mol/L
\mathrm{C} | product C | | | $[\mathrm{C}]$ concentration in mol/L
e | base of natural logarithms | | | $e \approx 2.718$
k | rate constant | k = A\,e^{-E_a/(RT)} | | unit depends on the order
k_1, k_2 | rate constants at $T_1$ and $T_2$ | | h^{-1} | in Exercise 3: $k_1$ of the slow step
k_0 | rate constant at $25\,^\circ\mathrm{C}$ | | h^{-1}
m, n | orders with respect to A and B | | –
t | time | | s
\Delta t | time interval | | s
t_{1/2} | half-life | t_{1/2} = \frac{\ln 2}{k} | s | for first order
t_{10} | time for $10\,\%$ to degrade | t_{10} = \frac{-\ln 0.90}{k_0} | h
A | pre-exponential (frequency) factor | | | same unit as $k$
E_a | activation energy | | J/mol
R | molar gas constant | | J\,mol^{-1}\,K^{-1} | $8.314$
T | absolute temperature | | K
T_0, T_1, T_2 | temperatures in the calculation | | K
v_2, v_1 | initial rates of two measurements | | mol\,L^{-1}\,s^{-1}
:::
