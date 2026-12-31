---
izvirnik: ab0534a92d87
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At a toll plaza with four booths, twice as many cars in light traffic means twice as many passages per hour. In a summer queue all the booths are occupied all the time, and a longer queue speeds nothing up. An enzyme in a test tube behaves in the same way: with more substrate the reaction at first runs faster, then the rate levels off, even though the substrate has not run out.

The common idea is a limited number of “booths”, which in an enzyme are the active sites. From this the Michaelis–Menten equation tells us how fast an enzyme works, how strongly it binds the substrate and how it is inhibited by drugs, e.g. how statins inhibit an enzyme in cholesterol synthesis and aspirin inhibits cyclooxygenase.

## Razlaga

### What we measure

The enzyme $E$ binds the substrate $S$ into the complex $ES$, which breaks down into the product $P$ and free enzyme:

$$E + S \rightleftharpoons ES \rightarrow E + P$$

We measure the **initial rate** $v_0$. This is the rate of product formation immediately after the start, when very little substrate has been consumed and there is hardly any product. In this way we know that $[S]$ equals the concentration we added.

### One enzyme, four measurements

We give more and more substrate to an enzyme with the maximum rate $V_\mathrm{max} = 120\,\mu\mathrm{mol/min}$:

| $[S]$ [mM] | $[S]/(2\,\mathrm{mM})$ | $v_0$ [µmol/min] | fraction of $V_\mathrm{max}$ |
|---|---|---|---|
| 0,5 | 0,25 | 24 | 20 % |
| 2 | 1 | 60 | 50 % |
| 6 | 3 | 90 | 75 % |
| 18 | 9 | 108 | 90 % |

We read three things from the table:

1. At $[S] = 2\,\mathrm{mM}$ the enzyme works at half the maximum rate. This concentration is called $K_\mathrm{M}$; here $K_\mathrm{M} = 2\,\mathrm{mM}$.
2. To go from $50\,\%$ to $90\,\%$ of the rate you need nine times more substrate. The curve approaches $V_\mathrm{max}$ very slowly.
3. The fraction of $V_\mathrm{max}$ depends only on the ratio $[S]/K_\mathrm{M}$ (second column): at a ratio of $1$ the fraction is $50\,\%$, at $3$ it is $75\,\%$, at $9$ it is $90\,\%$.

### Generalisation: saturation and the Michaelis–Menten equation

At a small $[S]$ most of the enzyme is free, so a double amount of substrate gives almost double the rate. At a large $[S]$ almost all the active sites are occupied. The enzyme is **saturated** and works at the **maximum rate** $V_\mathrm{max}$, just like a toll plaza when all the booths are occupied.

All three findings from the table are captured by a single hyperbola $v_0([S])$:

$$v_0 = \frac{V_\mathrm{max}\,[S]}{K_\mathrm{M} + [S]}$$

The **Michaelis constant** $K_\mathrm{M}$ is the substrate concentration at which $v_0 = \tfrac{1}{2}V_\mathrm{max}$. It has the unit of concentration (e.g. mM). A smaller $K_\mathrm{M}$ means that the enzyme reaches half the maximum rate already at a low $[S]$.

### Derivation of the Michaelis–Menten equation

Let the scheme $E + S \underset{k_{-1}}{\overset{k_1}{\rightleftharpoons}} ES \overset{k_2}{\rightarrow} E + P$ hold and let three conditions be fulfilled: (1) we measure the initial rate, so $[P] \approx 0$ and there is no reverse reaction from $P$; (2) $[S] \gg [E]_\mathrm{t}$ (the total enzyme concentration), so binding into the complex does not noticeably reduce the free $[S]$; (3) **steady state**: soon after the start $[ES]$ does not change, $\mathrm{d}[ES]/\mathrm{d}t = 0$. We then equate the formation and breakdown of $ES$ and insert the enzyme balance $[E] = [E]_\mathrm{t} - [ES]$:

$$k_1([E]_\mathrm{t} - [ES])[S] = (k_{-1} + k_2)[ES] \;\Rightarrow\; [ES] = \frac{[E]_\mathrm{t}[S]}{K_\mathrm{M} + [S]}, \quad K_\mathrm{M} = \frac{k_{-1} + k_2}{k_1}$$

The rate is $v_0 = k_2[ES]$; when all the enzyme is in $ES$, the rate is at its maximum, $V_\mathrm{max} = k_2[E]_\mathrm{t}$. This gives the Michaelis–Menten equation. At $[S] = K_\mathrm{M}$, $v_0 = V_\mathrm{max}K_\mathrm{M}/(2K_\mathrm{M}) = V_\mathrm{max}/2$, which proves that the constant from the derivation really is the concentration for half the maximum rate.

:::premisli
What fraction of $V_\mathrm{max}$ does the enzyme reach at $[S] = 99\,K_\mathrm{M}$? Predict before you calculate.
---
$99\,\%$: $\dfrac{99\,K_\mathrm{M}}{K_\mathrm{M} + 99\,K_\mathrm{M}} = \dfrac{99}{100}$. At a finite $[S]$ the enzyme never reaches $V_\mathrm{max}$; it only approaches it.
:::

### Two extreme cases

At $[S] \ll K_\mathrm{M}$ only $K_\mathrm{M}$ remains in the denominator: $v_0 \approx \dfrac{V_\mathrm{max}}{K_\mathrm{M}}[S]$. The rate is directly proportional to $[S]$ (a first-order reaction). At $[S] \gg K_\mathrm{M}$, $v_0 \approx V_\mathrm{max}$, independent of $[S]$ (zero order).

### The catalytic constant

$V_\mathrm{max}$ depends on the amount of enzyme: $V_\mathrm{max} = k_\mathrm{cat}[E]_\mathrm{t}$, where $[E]_\mathrm{t}$ is the total enzyme concentration. The **catalytic constant** or **turnover number** $k_\mathrm{cat}$ tells us how many substrate molecules one active site converts into product per second when the enzyme is saturated; the unit is $\mathrm{s^{-1}}$. In our scheme $k_\mathrm{cat} = k_2$. The quotient $k_\mathrm{cat}/K_\mathrm{M}$ is the **catalytic efficiency**: we use it to compare which substrate the enzyme prefers to convert.

### The double reciprocal plot

It is difficult to read $V_\mathrm{max}$ accurately from a hyperbola. We therefore invert the equation, $\dfrac{1}{v_0} = \dfrac{K_\mathrm{M} + [S]}{V_\mathrm{max}[S]}$, and split the fraction into two terms (the Lineweaver–Burk form):

$$\frac{1}{v_0} = \frac{K_\mathrm{M}}{V_\mathrm{max}}\cdot\frac{1}{[S]} + \frac{1}{V_\mathrm{max}}$$

On the $x$ axis is $1/[S]$, on the $y$ axis $1/v_0$. The points lie on a straight line. The intercept on the $y$ axis is $1/V_\mathrm{max}$, the gradient is $K_\mathrm{M}/V_\mathrm{max}$, and the intersection with the $x$ axis is at $-1/K_\mathrm{M}$.

### Reversible inhibition

An **inhibitor** $I$ is a molecule that reduces the rate of an enzymatic reaction. A reversible inhibitor binds non-covalently and can dissociate. How strongly it binds is given by the **inhibition constant** $K_\mathrm{i}$ (a smaller $K_\mathrm{i}$ means stronger binding). The effect is written with the factor

$$\alpha = 1 + \frac{[I]}{K_\mathrm{i}}$$

According to where the inhibitor binds, we distinguish:

| type | where $I$ binds | $K_\mathrm{M}$ (apparent) | $V_\mathrm{max}$ (apparent) |
|---|---|---|---|
| competitive | to free $E$, in the active site | $\alpha K_\mathrm{M}$ (increases) | unchanged |
| non-competitive | to $E$ and $ES$ equally, elsewhere | unchanged | $V_\mathrm{max}/\alpha$ (decreases) |
| uncompetitive | only to $ES$ | $K_\mathrm{M}/\alpha'$ (decreases) | $V_\mathrm{max}/\alpha'$ (decreases) |

In uncompetitive inhibition $\alpha' = 1 + [I]/K_\mathrm{i}'$, where $K_\mathrm{i}'$ describes the binding to $ES$. If the inhibitor binds to $E$ and $ES$ with different strengths, we speak of **mixed inhibition**.

*Derivation for competitive inhibition.* Let $I$ bind only to free enzyme, $E + I \rightleftharpoons EI$ with $K_\mathrm{i} = \dfrac{[E][I]}{[EI]}$, and let $[I] \gg [E]_\mathrm{t}$, so that the free $[I]$ equals that added. The enzyme balance is now $[E]_\mathrm{t} = [E] + [ES] + [EI] = \alpha[E] + [ES]$. The steady state for $ES$ still gives $[E] = K_\mathrm{M}[ES]/[S]$. We substitute: $[E]_\mathrm{t} = [ES]\left(\dfrac{\alpha K_\mathrm{M}}{[S]} + 1\right)$, hence

$$v_0 = k_2[ES] = \frac{V_\mathrm{max}[S]}{\alpha K_\mathrm{M} + [S]}$$

The inhibitor therefore merely multiplies $K_\mathrm{M}$ by $\alpha$; as $[S] \to \infty$, $v_0 \to V_\mathrm{max}$.

On the double reciprocal plot they are distinguished as follows. In competitive inhibition the lines with and without the inhibitor intersect on the $y$ axis (the same $1/V_\mathrm{max}$). In non-competitive inhibition they intersect on the $x$ axis (the same $-1/K_\mathrm{M}$). In uncompetitive inhibition they are parallel (the same gradient).

:::premisli
Inhibitors A and B reduce the rate equally at a small $[S]$. At a very large $[S]$ the rate with A returns almost to $V_\mathrm{max}$, whereas with B it remains lower. Which one is competitive and why?
---
A is competitive, B non-competitive. A competitive inhibitor and the substrate compete for the same active site. At a very large $[S]$ the substrate displaces the inhibitor, so the enzyme reaches $V_\mathrm{max}$ again. A non-competitive inhibitor binds elsewhere and also deactivates the $ES$ complex. Part of the enzyme is therefore always switched off, regardless of $[S]$, and $V_\mathrm{max}$ remains lower.
:::

### Irreversible inhibition

Some inhibitors bind to the enzyme covalently and destroy it permanently. This is how aspirin works: it acetylates a serine in the active site of cyclooxygenase. Such an inhibitor cannot be displaced by more substrate.

## Rešeni primeri

### Example 1 (easier): rate from the equation

An enzyme has $V_\mathrm{max} = 120\,\mu\mathrm{mol/min}$ and $K_\mathrm{M} = 2\,\mathrm{mM}$. What is the initial rate at $[S] = 3\,\mathrm{mM}$?

**Podatki:** $V_\mathrm{max} = 120\,\mu\mathrm{mol/min}$, $K_\mathrm{M} = 2\,\mathrm{mM}$, $[S] = 3\,\mathrm{mM}$
**Iščemo:** the initial rate $v_0$

:::formula
$v_0 = \dfrac{V_\mathrm{max}\,[S]}{K_\mathrm{M} + [S]}$
:::

**Rešitev:**

1. The two concentrations have the same unit (mM), so no conversion is needed.
2. Denominator: $K_\mathrm{M} + [S] = 2 + 3 = 5\,\mathrm{mM}$.
3. $v_0 = \dfrac{120 \cdot 3}{5}\,\mu\mathrm{mol/min} = 72\,\mu\mathrm{mol/min}$.
4. We check that the result is reasonable: $[S] > K_\mathrm{M}$, so $v_0$ must be more than half of $V_\mathrm{max}$. Indeed, $72$ is $60\,\%$ of $120$.
5. Answer: the initial rate is $72\,\mu\mathrm{mol/min}$.

### Example 2: $K_\mathrm{M}$ and $V_\mathrm{max}$ from measurements

At a summer school in Piran, Ana was given an enzyme from marine bacteria and a portable spectrophotometer. At $[S] = 1\,\mathrm{mM}$ she measures $v_0 = 50\,\mu\mathrm{M/s}$, and at $[S] = 4\,\mathrm{mM}$, $v_0 = 80\,\mu\mathrm{M/s}$. Use a double reciprocal plot to determine $V_\mathrm{max}$ and $K_\mathrm{M}$.

**Podatki:** $[S]_1 = 1\,\mathrm{mM}$, $v_1 = 50\,\mu\mathrm{M/s}$; $[S]_2 = 4\,\mathrm{mM}$, $v_2 = 80\,\mu\mathrm{M/s}$
**Iščemo:** $V_\mathrm{max}$ and $K_\mathrm{M}$

:::formula
$\dfrac{1}{v_0} = \dfrac{K_\mathrm{M}}{V_\mathrm{max}}\cdot\dfrac{1}{[S]} + \dfrac{1}{V_\mathrm{max}}$
:::

**Rešitev:**

1. Reciprocal values: $1/[S]_1 = 1\,\mathrm{mM^{-1}}$, $1/v_1 = 0.02\,\mathrm{s/\mu M}$; $1/[S]_2 = 0.25\,\mathrm{mM^{-1}}$, $1/v_2 = 0.0125\,\mathrm{s/\mu M}$.
2. Gradient of the line through both points: $\dfrac{0.02 - 0.0125}{1 - 0.25} = \dfrac{0.0075}{0.75} = 0.01\,\mathrm{mM\cdot s/\mu M}$.
3. Intercept on the $y$ axis: $0.02 - 0.01 \cdot 1 = 0.01\,\mathrm{s/\mu M}$. This is $1/V_\mathrm{max}$, so $V_\mathrm{max} = 100\,\mu\mathrm{M/s}$.
4. The gradient is $K_\mathrm{M}/V_\mathrm{max}$, so $K_\mathrm{M} = 0.01 \cdot 100 = 1\,\mathrm{mM}$.
5. Check: at $[S] = K_\mathrm{M} = 1\,\mathrm{mM}$ we measured $50\,\mu\mathrm{M/s}$, which is indeed half of $100\,\mu\mathrm{M/s}$.
6. Answer: $V_\mathrm{max} = 100\,\mu\mathrm{M/s}$ and $K_\mathrm{M} = 1\,\mathrm{mM}$.

### Example 3 (harder): a competitive inhibitor and the reverse question

To the enzyme from Example 1 ($V_\mathrm{max} = 120\,\mu\mathrm{mol/min}$, $K_\mathrm{M} = 2\,\mathrm{mM}$, $[S] = 3\,\mathrm{mM}$) we add a competitive inhibitor with the concentration $[I] = 0.5\,\mathrm{mM}$ and $K_\mathrm{i} = 0.25\,\mathrm{mM}$. What is the initial rate now? What $[S]$ would be needed for the enzyme to reach $72\,\mu\mathrm{mol/min}$ again in the presence of the inhibitor? At what inhibitor concentration would the rate at $[S] = 3\,\mathrm{mM}$ fall to half the original one ($36\,\mu\mathrm{mol/min}$)?

**Podatki:** $V_\mathrm{max} = 120\,\mu\mathrm{mol/min}$, $K_\mathrm{M} = 2\,\mathrm{mM}$, $[S] = 3\,\mathrm{mM}$, $[I] = 0.5\,\mathrm{mM}$, $K_\mathrm{i} = 0.25\,\mathrm{mM}$, target rate $v_0 = 72\,\mu\mathrm{mol/min}$
**Iščemo:** $v_0$ with the inhibitor, the $[S]$ needed and $[I]$ for half the rate

:::formula
$\alpha = 1 + \dfrac{[I]}{K_\mathrm{i}}$, $\quad v_0 = \dfrac{V_\mathrm{max}\,[S]}{\alpha K_\mathrm{M} + [S]}$

Rearranged form: $[S] = \dfrac{\alpha K_\mathrm{M}\,v_0}{V_\mathrm{max} - v_0}$
:::

**Rešitev:**

1. Factor: $\alpha = 1 + \dfrac{0.5}{0.25} = 3$.
2. Apparent $K_\mathrm{M}$: $\alpha K_\mathrm{M} = 3 \cdot 2 = 6\,\mathrm{mM}$. $V_\mathrm{max}$ stays the same, because the inhibition is competitive.
3. $v_0 = \dfrac{120 \cdot 3}{6 + 3}\,\mu\mathrm{mol/min} = 40\,\mu\mathrm{mol/min}$. The rate has fallen from $72$ to $40\,\mu\mathrm{mol/min}$.
4. For the reverse question we express $[S]$ from the equation: $v_0(\alpha K_\mathrm{M} + [S]) = V_\mathrm{max}[S]$, hence $[S] = \dfrac{\alpha K_\mathrm{M}\,v_0}{V_\mathrm{max} - v_0}$.
5. $[S] = \dfrac{6 \cdot 72}{120 - 72}\,\mathrm{mM} = 9\,\mathrm{mM}$.
6. Half the rate: from $36(\alpha K_\mathrm{M} + 3) = 120 \cdot 3$ it follows that $\alpha K_\mathrm{M} + 3 = 10$, i.e. $\alpha K_\mathrm{M} = 7\,\mathrm{mM}$ and $\alpha = 3.5$.
7. From $\alpha = 1 + [I]/K_\mathrm{i}$: $[I] = (\alpha - 1)K_\mathrm{i} = 2.5 \cdot 0.25\,\mathrm{mM} = 0.625\,\mathrm{mM}$. This is $K_\mathrm{i}(1 + [S]/K_\mathrm{M})$: the concentration for half inhibition depends on $[S]$.
8. Answer: with the inhibitor $v_0 = 40\,\mu\mathrm{mol/min}$. For the original $72\,\mu\mathrm{mol/min}$ we need $[S] = 9\,\mathrm{mM}$, three times more than without the inhibitor (which is exactly $\alpha$). The rate is halved at $[I] \approx 0.63\,\mathrm{mM}$.

### Example 4: your turn

The same enzyme ($V_\mathrm{max} = 120\,\mu\mathrm{mol/min}$, $K_\mathrm{M} = 2\,\mathrm{mM}$, $[S] = 3\,\mathrm{mM}$) is instead inhibited by a non-competitive inhibitor with the concentration $[I] = K_\mathrm{i}$. What is the initial rate?

**Podatki:** $V_\mathrm{max} = 120\,\mu\mathrm{mol/min}$, $K_\mathrm{M} = 2\,\mathrm{mM}$, $[S] = 3\,\mathrm{mM}$, $[I] = K_\mathrm{i}$, non-competitive inhibition
**Iščemo:** the initial rate $v_0$

:::formula
$\alpha = 1 + \dfrac{[I]}{K_\mathrm{i}}$, $\quad v_0 = \dfrac{(V_\mathrm{max}/\alpha)\,[S]}{K_\mathrm{M} + [S]}$
:::

**Rešitev:**

1. Because $[I] = K_\mathrm{i}$, $\alpha = 1 + 1 = 2$.
2. In non-competitive inhibition $K_\mathrm{M}$ remains $2\,\mathrm{mM}$, while the apparent $V_\mathrm{max}$ is $120/2 = 60\,\mu\mathrm{mol/min}$.
3. Insert into the equation and calculate it yourself, then check:

:::premisli
What is $v_0 = \dfrac{60 \cdot 3}{2 + 3}\,\mu\mathrm{mol/min}$? Would it help to triple $[S]$?
---
$v_0 = 36\,\mu\mathrm{mol/min}$, exactly half of $72$. A tripled $[S]$ would raise the rate only a little (to $\approx 49\,\mu\mathrm{mol/min}$) but would not repair the damage: even at a very large $[S]$ the enzyme would reach only $60\,\mu\mathrm{mol/min}$.
:::

## Pogoste napake

- **“$K_\mathrm{M}$ is half of $V_\mathrm{max}$.”** $K_\mathrm{M}$ is not a rate but the substrate concentration at which $v_0 = V_\mathrm{max}/2$. The unit is mM, not µmol/min. Check the unit before you write down the result.
- **“More enzyme increases $K_\mathrm{M}$.”** The amount of enzyme changes only $V_\mathrm{max} = k_\mathrm{cat}[E]_\mathrm{t}$. $K_\mathrm{M}$ is a property of the enzyme–substrate pair and is independent of $[E]_\mathrm{t}$.
- **“A large $K_\mathrm{M}$ means strong binding.”** Quite the opposite: with a large $K_\mathrm{M}$ you need a lot of substrate for half the maximum rate, which means a weaker (apparent) affinity. A small $K_\mathrm{M}$ means stronger binding.
- **Confusing the types of inhibition.** A competitive inhibitor does not lower $V_\mathrm{max}$ but increases the apparent $K_\mathrm{M}$. A non-competitive one lowers $V_\mathrm{max}$ and leaves $K_\mathrm{M}$ unchanged. Help yourself with the question: does a large $[S]$ displace it?
- **Misreading the double reciprocal plot.** The intercept on the $y$ axis is $1/V_\mathrm{max}$, not $V_\mathrm{max}$. The intersection with the $x$ axis is $-1/K_\mathrm{M}$. Always calculate the reciprocal value.

## Povzetek

- Michaelis–Menten equation: $v_0 = \dfrac{V_\mathrm{max}[S]}{K_\mathrm{M} + [S]}$; the graph is a hyperbola that approaches $V_\mathrm{max}$.
- $K_\mathrm{M}$ is the $[S]$ at which $v_0 = V_\mathrm{max}/2$; a smaller $K_\mathrm{M}$ means a higher affinity.
- $V_\mathrm{max} = k_\mathrm{cat}[E]_\mathrm{t}$; the catalytic efficiency is $k_\mathrm{cat}/K_\mathrm{M}$.
- Double reciprocal plot: the intercept on the $y$ axis is $1/V_\mathrm{max}$, the gradient $K_\mathrm{M}/V_\mathrm{max}$.
- $\alpha = 1 + [I]/K_\mathrm{i}$. Competitive: $K_\mathrm{M} \to \alpha K_\mathrm{M}$, $V_\mathrm{max}$ unchanged. Non-competitive: $V_\mathrm{max} \to V_\mathrm{max}/\alpha$, $K_\mathrm{M}$ unchanged. Uncompetitive: both decrease by a factor of $\alpha'$.
- Irreversible inhibitors bind covalently and switch the enzyme off permanently.

## Za izpit

You must be able to state:

- the Michaelis–Menten equation with all its assumptions (initial rate, $[S] \gg [E]_\mathrm{t}$, steady state) and its derivation;
- precise definitions of $K_\mathrm{M}$, $V_\mathrm{max}$, $k_\mathrm{cat}$ and $k_\mathrm{cat}/K_\mathrm{M}$ with their units, and when $K_\mathrm{M} \approx K_\mathrm{d}$;
- the derivation of the Lineweaver–Burk form and how to read the parameters from it;
- the derivation of the rate in competitive inhibition and the effect of all three types of reversible inhibition on the apparent $K_\mathrm{M}$, $V_\mathrm{max}$ and on the double reciprocal plot.

### Task 1

An enzyme with the total concentration $[E]_\mathrm{t} = 20\,\mathrm{nM}$ was measured without an inhibitor and with an inhibitor, $[I] = 0.40\,\mathrm{mM}$. Without the inhibitor: at $[S] = 2\,\mathrm{mM}$, $v_0 = 60\,\mu\mathrm{M/min}$; at $[S] = 6\,\mathrm{mM}$, $v_0 = 90\,\mu\mathrm{M/min}$. With the inhibitor at the same $[S]$ values: $30$ and $60\,\mu\mathrm{M/min}$. (a) Use a double reciprocal plot to determine $K_\mathrm{M}$ and $V_\mathrm{max}$ in both cases. (b) Determine the type of inhibition and $K_\mathrm{i}$. (c) Calculate $k_\mathrm{cat}$ and $k_\mathrm{cat}/K_\mathrm{M}$ in $\mathrm{M^{-1}s^{-1}}$.

**Rešitev:**

1. Without the inhibitor: the points $(1/[S],\,1/v_0) = (0.5,\ 0.016667)$ and $(0.16667,\ 0.011111)$, in $\mathrm{mM^{-1}}$ and $\mathrm{min/\mu M}$.
2. Gradient $= \dfrac{0.016667 - 0.011111}{0.5 - 0.16667} \approx 0.016668$ (unrounded $1/60 \approx 0.016667$); intercept $= 0.016667 - 0.016667 \cdot 0.5 \approx 0.008333$. Therefore $V_\mathrm{max} = 1/0.008333 \approx 120\,\mu\mathrm{M/min}$ and $K_\mathrm{M} = 0.016667 \cdot 120 \approx 2.0\,\mathrm{mM}$.
3. With the inhibitor: the points $(0.5,\ 0.033333)$ and $(0.16667,\ 0.016667)$; gradient $= \dfrac{0.016667}{0.33333} = 0.05$, intercept $= 0.033333 - 0.025 \approx 0.008333$.
4. Apparent values: $V_\mathrm{max} \approx 120\,\mu\mathrm{M/min}$ (the same intercept), $K_\mathrm{M}' = 0.05 \cdot 120 = 6.0\,\mathrm{mM}$.
5. $V_\mathrm{max}$ stays the same, $K_\mathrm{M}$ increases: the lines intersect on the $y$ axis, so the inhibition is competitive. $\alpha = 6.0/2.0 = 3$.
6. $K_\mathrm{i} = \dfrac{[I]}{\alpha - 1} = \dfrac{0.40}{2}\,\mathrm{mM} = 0.20\,\mathrm{mM}$.
7. $V_\mathrm{max} = 120\,\mu\mathrm{M/min} = 2.0\,\mu\mathrm{M/s}$, so $k_\mathrm{cat} = \dfrac{2.0 \cdot 10^{-6}}{20 \cdot 10^{-9}}\,\mathrm{s^{-1}} = 100\,\mathrm{s^{-1}}$.
8. $k_\mathrm{cat}/K_\mathrm{M} = \dfrac{100\,\mathrm{s^{-1}}}{2.0 \cdot 10^{-3}\,\mathrm{M}} = 5.0 \cdot 10^{4}\,\mathrm{M^{-1}s^{-1}}$, far below the diffusion limit.
9. Answer: $K_\mathrm{M} = 2.0\,\mathrm{mM}$, $V_\mathrm{max} = 120\,\mu\mathrm{M/min}$; with the inhibitor $K_\mathrm{M}' = 6.0\,\mathrm{mM}$; competitive inhibition with $K_\mathrm{i} = 0.20\,\mathrm{mM}$; $k_\mathrm{cat} = 100\,\mathrm{s^{-1}}$, $k_\mathrm{cat}/K_\mathrm{M} = 5.0 \cdot 10^4\,\mathrm{M^{-1}s^{-1}}$.

### Task 2

State the assumptions precisely and derive the Michaelis–Menten equation for the scheme $E + S \rightleftharpoons ES \rightarrow E + P$. Prove that $K_\mathrm{M}$ is the substrate concentration at which $v_0 = V_\mathrm{max}/2$. Justify whether $K_\mathrm{M}$ is always equal to the dissociation constant of the $ES$ complex.

**Rešitev:**

1. Assumptions: initial rate ($[P] \approx 0$, no reverse reaction from $P$), $[S] \gg [E]_\mathrm{t}$ (the free $[S]$ equals that added), steady state $\mathrm{d}[ES]/\mathrm{d}t = 0$.
2. Steady state: $k_1[E][S] = (k_{-1} + k_2)[ES]$.
3. Enzyme balance: $[E] = [E]_\mathrm{t} - [ES]$. We substitute and rearrange: $[ES]\,(k_1[S] + k_{-1} + k_2) = k_1[E]_\mathrm{t}[S]$.
4. We divide by $k_1$: $[ES] = \dfrac{[E]_\mathrm{t}[S]}{K_\mathrm{M} + [S]}$ with $K_\mathrm{M} = \dfrac{k_{-1} + k_2}{k_1}$.
5. $v_0 = k_2[ES]$; when all the enzyme is in $ES$, $v_0 = V_\mathrm{max} = k_2[E]_\mathrm{t}$, so $v_0 = \dfrac{V_\mathrm{max}[S]}{K_\mathrm{M} + [S]}$.
6. At $[S] = K_\mathrm{M}$: $v_0 = \dfrac{V_\mathrm{max}K_\mathrm{M}}{2K_\mathrm{M}} = \dfrac{V_\mathrm{max}}{2}$; because $v_0$ increases strictly with $[S]$, this is the only such concentration.
7. The dissociation constant of the complex is the equilibrium constant for $ES \rightleftharpoons E + S$, $K_\mathrm{d} = \dfrac{k_{-1}}{k_1}$ (in the steady state the ratio $[E][S]/[ES]$ equals $K_\mathrm{M}$, not $K_\mathrm{d}$), so $K_\mathrm{M} = K_\mathrm{d} + \dfrac{k_2}{k_1} > K_\mathrm{d}$.
8. Answer: no; $K_\mathrm{M} \approx K_\mathrm{d}$ only when $k_2 \ll k_{-1}$ (the complex dissociates back much more often than it is converted into product).

## Drugače: Na sliki

Draw a graph of $v_0$ ($y$ axis) against $[S]$ ($x$ axis). At the height $V_\mathrm{max}$ draw a horizontal dashed line. From the origin the curve first rises steeply, almost like a straight line, then it bends and slowly approaches the dashed line.

At half the height, at $V_\mathrm{max}/2$, draw a horizontal line to the curve and from there vertically downwards. Where you meet the $x$ axis, you read off $K_\mathrm{M}$.

Add a competitive inhibitor: the curve is stretched to the right (it reaches half the height later), but far out it approaches the same dashed line. With a non-competitive inhibitor the whole curve is compressed downwards towards a lower line, but it reaches half of its own height at the same $[S]$.

## Drugače: Uporaba v stroki

- **Clinical laboratory:** the activity of enzymes in serum (e.g. ALT and AST in liver damage) is measured at a saturating $[S]$, when $v_0 \approx V_\mathrm{max} = k_\mathrm{cat}[E]_\mathrm{t}$ is proportional to the amount of enzyme. The result is given in units of U/L ($1\,\mathrm{U} = 1\,\mu\mathrm{mol/min}$).
- **Drug development:** compounds are ranked by $K_\mathrm{i}$ and $\mathrm{IC_{50}}$ (the inhibitor concentration at which the rate falls to half). For a competitive inhibitor $\mathrm{IC_{50}} = K_\mathrm{i}(1 + [S]/K_\mathrm{M})$ holds (Example 3), so the protocol must state $[S]$. Statins are competitive inhibitors of HMG-CoA reductase.
- **Toxicology:** in methanol poisoning the patient is given fomepizole or ethanol, which competitively occupy alcohol dehydrogenase, so that less of the toxic products, formaldehyde and formic acid, is formed.
- **Biocatalysis in industry:** immobilised glucose isomerase in a column converts glucose into fructose; proteases and lipases for washing powders are selected by $k_\mathrm{cat}/K_\mathrm{M}$ and stability.

## Drugače: Bolj natančno

**Equilibrium or steady state.** In 1913 Michaelis and Menten assumed a rapid equilibrium $E + S \rightleftharpoons ES$; Briggs and Haldane replaced it with the more general steady state (derivation in the Explanation). In the one-step scheme $k_\mathrm{cat} = k_2$. Only when $k_2 \ll k_{-1}$ do we have $K_\mathrm{M} \approx k_{-1}/k_1 = K_\mathrm{d}$, i.e. the dissociation constant of the $ES$ complex. In general $K_\mathrm{M}$ is therefore only an *apparent* measure of affinity.

**The limit of efficiency.** At $[S] \ll K_\mathrm{M}$, $v_0 = \dfrac{k_\mathrm{cat}}{K_\mathrm{M}}[E][S]$. The constant $k_\mathrm{cat}/K_\mathrm{M}$ cannot exceed the rate of diffusional encounter, approximately $10^8$ to $10^9\,\mathrm{M^{-1}s^{-1}}$. Enzymes close to this limit (e.g. carbonic anhydrase) are “catalytically perfect”.

**General reversible inhibition.** If $I$ binds to $E$ with $K_\mathrm{i}$ and to $ES$ with $K_\mathrm{i}'$, then

$$v_0 = \frac{V_\mathrm{max}[S]}{\alpha K_\mathrm{M} + \alpha'[S]}$$

with $\alpha = 1 + [I]/K_\mathrm{i}$ and $\alpha' = 1 + [I]/K_\mathrm{i}'$. Special cases: $\alpha' = 1$ competitive, $\alpha = 1$ uncompetitive, $\alpha = \alpha'$ non-competitive. In precise work the double reciprocal plot serves only as an overview, since it strongly amplifies measurement errors at a small $[S]$; today the parameters are determined by non-linear regression.

## Preveri se

? What is the Michaelis constant $K_\mathrm{M}$?
- Half the maximum rate, $V_\mathrm{max}/2$.
~ $V_\mathrm{max}/2$ is a rate. $K_\mathrm{M}$ is the substrate concentration at which the enzyme reaches this rate.
+ The substrate concentration at which $v_0 = V_\mathrm{max}/2$.
- The substrate concentration at which the enzyme reaches $V_\mathrm{max}$.
~ $V_\mathrm{max}$ is a limit that the enzyme does not reach at a finite $[S]$. $K_\mathrm{M}$ is defined by half the rate.
> At $[S] = K_\mathrm{M}$, $v_0 = \dfrac{V_\mathrm{max}K_\mathrm{M}}{2K_\mathrm{M}} = \dfrac{V_\mathrm{max}}{2}$.

? How does a competitive inhibitor affect the apparent $K_\mathrm{M}$ and $V_\mathrm{max}$?
- $K_\mathrm{M}$ stays the same, $V_\mathrm{max}$ decreases.
~ This is true for non-competitive inhibition, where $I$ binds elsewhere than the substrate.
+ $K_\mathrm{M}$ increases, $V_\mathrm{max}$ stays the same.
- Both decrease.
~ This is how an uncompetitive inhibitor works, which binds only to the $ES$ complex.
> A competitive inhibitor competes with the substrate for the active site: more substrate is needed for half the maximum rate ($\alpha K_\mathrm{M}$), but at a very large $[S]$ the substrate displaces it and the enzyme reaches the same $V_\mathrm{max}$.

? We add twice as much enzyme to the reaction mixture, and everything else stays the same. What happens?
- $V_\mathrm{max}$ and $K_\mathrm{M}$ double.
~ $K_\mathrm{M}$ is a property of the enzyme–substrate pair and does not depend on the amount of enzyme.
- $K_\mathrm{M}$ is halved, $V_\mathrm{max}$ stays the same.
~ More enzyme does not change the affinity for the substrate, but the number of active sites and thus $V_\mathrm{max}$.
+ $V_\mathrm{max}$ doubles, $K_\mathrm{M}$ stays the same.
> $V_\mathrm{max} = k_\mathrm{cat}[E]_\mathrm{t}$ is directly proportional to the amount of enzyme, $K_\mathrm{M}$ is not.

? An enzyme has $V_\mathrm{max} = 80\,\mu\mathrm{mol/min}$ and $K_\mathrm{M} = 4\,\mathrm{mM}$. What is $v_0$ at $[S] = 12\,\mathrm{mM}$?
- $240\,\mu\mathrm{mol/min}$
~ This is $\dfrac{80 \cdot 12}{4}$: $[S]$ is missing in the denominator. The correct denominator is $K_\mathrm{M} + [S]$.
+ $60\,\mu\mathrm{mol/min}$
- $40\,\mu\mathrm{mol/min}$
~ $40$ is $V_\mathrm{max}/2$, which is true only at $[S] = K_\mathrm{M}$. Here $[S]$ is three times larger.
> $v_0 = \dfrac{80 \cdot 12}{4 + 12} = \dfrac{960}{16} = 60\,\mu\mathrm{mol/min}$.

? A non-competitive inhibitor with a concentration of $0.6\,\mathrm{mM}$ lowers $V_\mathrm{max}$ from $100$ to $25\,\mu\mathrm{M/s}$. What is $K_\mathrm{i}$?
- $0.15\,\mathrm{mM}$
~ You get this if you take $\alpha = 4$ and calculate $[I]/\alpha$. But $\alpha = 1 + [I]/K_\mathrm{i}$, so $[I]/K_\mathrm{i} = \alpha - 1$.
+ $0.2\,\mathrm{mM}$
- $2.4\,\mathrm{mM}$
~ This is $[I] \cdot \alpha$. You obtain $K_\mathrm{i}$ by division: $K_\mathrm{i} = \dfrac{[I]}{\alpha - 1}$.
> $\alpha = \dfrac{100}{25} = 4$, so $\dfrac{[I]}{K_\mathrm{i}} = 3$ and $K_\mathrm{i} = \dfrac{0.6\,\mathrm{mM}}{3} = 0.2\,\mathrm{mM}$.

:::simboli
E | enzyme | | | [E]_t: total enzyme concentration
S | substrate | | | [S]: substrate concentration
P | product | | |
v_0 | initial rate of the reaction | v_0 = \frac{V_\mathrm{max}\,[S]}{K_\mathrm{M} + [S]} | µmol/min | Michaelis–Menten equation
V_\mathrm{max} | maximum rate of the reaction | | µmol/min | when the enzyme is saturated with substrate
K_\mathrm{M} | Michaelis constant | K_\mathrm{M} = \frac{k_{-1} + k_2}{k_1} | mM | [S] at which v₀ = V_max/2
I | inhibitor | | | [I]: inhibitor concentration
K_\mathrm{i} | inhibition constant | | mM | a smaller K_i means stronger binding
\alpha | inhibition factor | \alpha = 1 + \frac{[I]}{K_\mathrm{i}} | – | for binding of the inhibitor to free enzyme
\alpha' | inhibition factor for binding to ES | \alpha' = 1 + \frac{[I]}{K_\mathrm{i}'} | – | in uncompetitive and mixed inhibition
k_1 | rate constant for the formation of ES | | 1/(mM s)
k_{-1} | rate constant for the breakdown of ES back into E and S | | 1/s
k_2 | rate constant for the formation of product | | 1/s | k_cat = k₂
k_\mathrm{cat} | catalytic constant (turnover number) | k_\mathrm{cat} = \frac{V_\mathrm{max}}{[E]_\mathrm{t}} | 1/s |
K_\mathrm{d} | dissociation constant of the ES complex | K_\mathrm{d} = \frac{k_{-1}}{k_1} | mM |
:::
