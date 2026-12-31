---
izvirnik: a310ee1596c6
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Eva is drawing a route through the Andes on a map: she will spend the second night in Cusco at $3400\,\mathrm{m}$. Her doctor warns her that she will breathe faster there and lose more $\mathrm{CO_2}$ by exhaling, so the pH of her blood will rise. Blood has a pH between $7.35$ and $7.45$; even a deviation of a few tenths is life-threatening. Eva would like to know by how much the pH shifts and why the body copes with the first few days. The answer comes from a calculation with the equilibrium of a weak acid and its conjugate base. The same calculation decides whether an enzyme works, where a medicine is absorbed, whether a plant gets phosphorus from the soil and whether fish survive in a lake.

At secondary school you learnt about pH and distinguished between strong and weak acids. At university we learn to **calculate**:

- the pH of solutions of strong acids and bases,
- the pH of solutions of weak acids and bases from the acid dissociation constant $K_a$ or the base dissociation constant $K_b$,
- the pH of **buffers** (buffer solutions) and how the pH changes when we add an acid or a base to a buffer.

The same equilibrium logic that you will use here appears again in solubility, in complexes and in analytical chemistry in titrations.

## Razlaga

### First, a temptation

A very tempting thought: an acid with a concentration of $0.10\,\mathrm{mol/L}$ has a pH of $1$, no matter which acid it is. For $\mathrm{HCl}$ this is true, but for acetic acid of the same concentration we get a pH of around $2.9$ (Example 2). The difference lies not in the concentration but in what fraction of the molecules actually donates a proton. To correct the idea we need three things: what an acid is in the first place, how we measure acidity, and how we describe an acid that donates its proton only partially.

### The Brønsted-Lowry definition

**Definition (Brønsted and Lowry).** An **acid** is a particle (a molecule or an ion) that donates a proton ($\mathrm{H^+}$) in a reaction, that is, a proton donor; a **base** is a particle that accepts a proton, that is, a proton acceptor. An acid-base reaction is the transfer of a proton from an acid to a base, so an acid acts only in the presence of a base (in an aqueous solution this is water). When the acid $\mathrm{HA}$ donates a proton, its **conjugate base** $\mathrm{A^-}$ is formed:

$$\mathrm{HA + H_2O \rightleftharpoons H_3O^+ + A^-}.$$

The pairs $\mathrm{HA/A^-}$, $\mathrm{NH_4^+/NH_3}$, $\mathrm{H_3O^+/H_2O}$ are called **conjugate pairs**. Water is **amphoteric**: it is both an acid and a base.

### Autoprotolysis of water and pH

In pure water $\mathrm{2\,H_2O \rightleftharpoons H_3O^+ + OH^-}$ takes place, with the **ionic product of water**

$$K_w = [\mathrm{H_3O^+}][\mathrm{OH^-}] = 1.0 \cdot 10^{-14} \quad (\text{at } 25\,^\circ\mathrm{C}).$$

We define $\mathrm{pH} = -\log [\mathrm{H_3O^+}]$ and $\mathrm{pOH} = -\log [\mathrm{OH^-}]$, where the concentration is inserted in $\mathrm{mol/L}$ without the unit. Taking the logarithm of the equation for $K_w$ and multiplying by $-1$ gives $\mathrm{p}K_w = \mathrm{pH} + \mathrm{pOH}$; at $25\,^\circ\mathrm{C}$, $\mathrm{p}K_w = 14.00$. The equilibrium holds in every aqueous solution, not only in pure water.

A solution is **neutral** if $[\mathrm{H_3O^+}] = [\mathrm{OH^-}]$; then $\mathrm{pH} = \tfrac12\mathrm{p}K_w$. At $25\,^\circ\mathrm{C}$ it is therefore neutral at $\mathrm{pH} = 7$, acidic at $\mathrm{pH} < 7$ and basic at $\mathrm{pH} > 7$. Since the scale is logarithmic, a difference of one pH unit means a tenfold difference in the concentration of $\mathrm{H_3O^+}$.

### Strong acids and bases

Strong acids ($\mathrm{HCl}$, $\mathrm{HBr}$, $\mathrm{HI}$, $\mathrm{HNO_3}$, $\mathrm{HClO_4}$, the first stage of $\mathrm{H_2SO_4}$) and strong bases (the alkali metal hydroxides, $\mathrm{Ca(OH)_2}$, $\mathrm{Ba(OH)_2}$) are practically completely protolysed or dissociated in dilute solutions. Therefore:

$$[\mathrm{H_3O^+}] = c_{\text{acid}}, \qquad [\mathrm{OH^-}] = z \cdot c_{\text{base}},$$

where $z$ is the number of $\mathrm{OH^-}$ ions per formula unit (for $\mathrm{Ba(OH)_2}$, $z = 2$).

### Weak acids

Here the temptation from the beginning is resolved: a weak acid is only partially protolysed. The equilibrium is described by the **acid dissociation constant**

$$K_a = \frac{[\mathrm{H_3O^+}][\mathrm{A^-}]}{[\mathrm{HA}]}, \qquad \mathrm{p}K_a = -\log K_a.$$

A smaller $K_a$ (larger $\mathrm{p}K_a$) means a weaker acid. For a solution with **initial** concentration $c$ we draw up an initial-change-equilibrium table: $[\mathrm{H_3O^+}] = [\mathrm{A^-}] = x$, $[\mathrm{HA}] = c - x$, so

$$K_a = \frac{x^2}{c - x}.$$

**Proposition.** Let $\mathrm{HA}$ be a weak acid with initial concentration $c$. If only a small fraction is protolysed ($x \ll c$, in practice $x$ below $5\,\%$ of $c$) and $x$ is much larger than $10^{-7}\,\mathrm{mol/L}$ (the autoprotolysis of water may be neglected), then

$$[\mathrm{H_3O^+}] \approx \sqrt{K_a c}, \qquad \mathrm{pH} \approx \tfrac{1}{2}(\mathrm{p}K_a - \log c).$$

*Derivation:* for $x \ll c$, $c - x \approx c$, so $K_a \approx x^2/c$ and $x = \sqrt{K_a c}$. Taking the logarithm of the equation, multiplying by $-1$ and using $\mathrm{p}K_a = -\log K_a$, we get $\mathrm{pH} = \tfrac12(\mathrm{p}K_a - \log c)$.

At the end we always check the approximation; if it does not hold, we solve the quadratic equation $x^2 + K_a x - K_a c = 0$ and take the positive root. The fraction of protolysed molecules $\alpha = x/c$ is called the **degree of protolysis**. With $x = \alpha c$ we obtain **Ostwald's dilution law**

$$K_a = \frac{\alpha^2 c}{1 - \alpha}, \qquad \text{for } \alpha \ll 1: \ \alpha \approx \sqrt{K_a/c}.$$

Since $K_a$ is constant at a given temperature, $\alpha$ must increase when $c$ is smaller: the degree of protolysis increases on dilution.

:::premisli
You dilute a solution of $\mathrm{HCl}$ tenfold and the pH rises by $1$. By how much does the pH of acetic acid rise if you dilute it tenfold?
---
Only by approximately $0.5$: in $\mathrm{pH} \approx \tfrac{1}{2}(\mathrm{p}K_a - \log c)$, $\log c$ decreases by $1$ and the pH increases by half of that. On dilution a larger fraction of the molecules is protolysed, and this partly makes up for the loss of acid.
:::

### Weak bases

For a base $\mathrm{B + H_2O \rightleftharpoons BH^+ + OH^-}$ we have $K_b = \frac{[\mathrm{BH^+}][\mathrm{OH^-}]}{[\mathrm{B}]}$ and, analogously, $[\mathrm{OH^-}] \approx \sqrt{K_b c}$. From $\mathrm{pOH}$ we calculate $\mathrm{pH} = 14 - \mathrm{pOH}$. For a conjugate pair

$$K_a \cdot K_b = K_w, \qquad \mathrm{p}K_a + \mathrm{p}K_b = 14.00 \ (25\,^\circ\mathrm{C}).$$

*Proof:* the conjugate base reacts with water, $\mathrm{A^- + H_2O \rightleftharpoons HA + OH^-}$, so $K_b = \frac{[\mathrm{HA}][\mathrm{OH^-}]}{[\mathrm{A^-}]}$ and

$$K_aK_b = \frac{[\mathrm{H_3O^+}][\mathrm{A^-}]}{[\mathrm{HA}]} \cdot \frac{[\mathrm{HA}][\mathrm{OH^-}]}{[\mathrm{A^-}]} = [\mathrm{H_3O^+}][\mathrm{OH^-}] = K_w.$$

Taking logarithms gives the second relation. The stronger the acid, the weaker its conjugate base.

### Buffers

Here too there is a temptation: a buffer supposedly “locks” the pH. In reality it only moderates it. A **buffer** (buffer solution) contains a weak acid and its conjugate base in comparable amounts (e.g. $\mathrm{CH_3COOH}$ and $\mathrm{CH_3COONa}$ or $\mathrm{NH_3}$ and $\mathrm{NH_4Cl}$). Added acid reacts with the base of the buffer and added base with the acid of the buffer, so the pH changes only slightly. We calculate the pH of a buffer with the **Henderson-Hasselbalch equation**:

$$\mathrm{pH} = \mathrm{p}K_a + \log\frac{[\mathrm{A^-}]}{[\mathrm{HA}]} = \mathrm{p}K_a + \log\frac{n(\mathrm{A^-})}{n(\mathrm{HA})}.$$

*Derivation:* from $K_a$ we express $[\mathrm{H_3O^+}] = K_a[\mathrm{HA}]/[\mathrm{A^-}]$, take the logarithm and multiply by $-1$. We replace the equilibrium concentrations with the concentrations put in, because the common ion $\mathrm{A^-}$ almost completely suppresses the protolysis of $\mathrm{HA}$. The equation therefore holds if the concentrations of both components are much larger than $[\mathrm{H_3O^+}]$ and $[\mathrm{OH^-}]$ and the ratio is between $0.1$ and $10$. Since both substances are in the same volume, we may simply insert the ratio of amounts.

A buffer is most effective at $\mathrm{pH} \approx \mathrm{p}K_a$ (ratio $1 : 1$); it is usable approximately in the range $\mathrm{p}K_a \pm 1$. The **buffer capacity** is greater the higher the concentrations of both components.

When we add a strong base $\mathrm{OH^-}$ to a buffer, $\mathrm{HA + OH^- \to A^- + H_2O}$ takes place: $n(\mathrm{HA})$ decreases and $n(\mathrm{A^-})$ increases by the same amount. When a strong acid is added, the opposite happens.

:::premisli
You dilute a buffer with water to ten times its volume. What happens to the pH and what to the capacity?
---
The pH stays almost the same, because it depends only on the ratio $n(\mathrm{A^-})/n(\mathrm{HA})$, which does not change on dilution. The capacity, however, falls by a factor of approximately ten, because the concentrations of both components are ten times smaller: the same addition of $\mathrm{NaOH}$ now consumes a much larger fraction of the acid in the buffer.
:::

## Rešeni primeri

### Example 1 (easier)

Calculate the pH of a solution of $\mathrm{HCl}$ with a concentration of $0.020\,\mathrm{mol/L}$ and the pH of a solution of $\mathrm{Ba(OH)_2}$ with a concentration of $0.0050\,\mathrm{mol/L}$ at $25\,^\circ\mathrm{C}$.

**Podatki:** $c(\mathrm{HCl}) = 0.020\,\mathrm{mol/L}$, $c(\mathrm{Ba(OH)_2}) = 0.0050\,\mathrm{mol/L}$, $T = 25\,^\circ\mathrm{C}$, $K_w = 1.0 \cdot 10^{-14}$
**Iščemo:** the pH of both solutions

:::formula
Strong acid: $[\mathrm{H_3O^+}] = c$, $\mathrm{pH} = -\log[\mathrm{H_3O^+}]$. Strong base: $[\mathrm{OH^-}] = z\,c$, $\mathrm{pH} = 14 - \mathrm{pOH}$
:::

**Rešitev:**

1. $\mathrm{HCl}$ is completely protolysed: $[\mathrm{H_3O^+}] = 0.020\,\mathrm{mol/L}$.
2. $\mathrm{pH} = -\log 0.020 \approx 1.70$.
3. $\mathrm{Ba(OH)_2 \to Ba^{2+} + 2\,OH^-}$, so $[\mathrm{OH^-}] = 2 \cdot 0.0050\,\mathrm{mol/L} = 0.010\,\mathrm{mol/L}$.
4. $\mathrm{pOH} = -\log 0.010 = 2.00$, $\mathrm{pH} = 14.00 - 2.00 = 12.00$.
5. Answer: the $\mathrm{HCl}$ solution has a pH of approximately $1.70$ and the $\mathrm{Ba(OH)_2}$ solution a pH of $12.00$.

### Example 2

Calculate the pH and the degree of protolysis in a solution of acetic acid with a concentration of $0.10\,\mathrm{mol/L}$. The acid dissociation constant of acetic acid is $K_a = 1.8 \cdot 10^{-5}$.

**Podatki:** $c(\mathrm{CH_3COOH}) = 0.10\,\mathrm{mol/L}$, $K_a = 1.8 \cdot 10^{-5}$
**Iščemo:** the pH and the degree of protolysis $\alpha$

:::formula
$K_a = \dfrac{x^2}{c - x}$; for $x \ll c$: $x = [\mathrm{H_3O^+}] \approx \sqrt{K_a c}$; $\alpha = x/c$
:::

**Rešitev:**

1. Equilibrium: $\mathrm{CH_3COOH + H_2O \rightleftharpoons H_3O^+ + CH_3COO^-}$; $[\mathrm{H_3O^+}] = [\mathrm{CH_3COO^-}] = x$, $[\mathrm{CH_3COOH}] = 0.10 - x$.
2. Approximation: $x \approx \sqrt{1.8 \cdot 10^{-5} \cdot 0.10} = \sqrt{1.8 \cdot 10^{-6}} \approx 1.34 \cdot 10^{-3}\,\mathrm{mol/L}$.
3. We check the approximation: $\alpha = \dfrac{1.34 \cdot 10^{-3}}{0.10} \approx 0.013 = 1.3\,\% < 5\,\%$, so the approximation is justified.
4. $\mathrm{pH} = -\log(1.34 \cdot 10^{-3}) \approx 2.87$. (The exact solution of the quadratic equation gives $x \approx 1.33 \cdot 10^{-3}\,\mathrm{mol/L}$ and $\mathrm{pH} \approx 2.88$.)
5. Comparison: $\mathrm{HCl}$ of the same concentration would have $\mathrm{pH} = 1.00$.
6. Answer: the pH of the acetic acid solution is approximately $2.87$, and only about $1.3\,\%$ of the molecules are protolysed.

### Example 3 (harder)

We prepare a buffer by dissolving $0.100\,\mathrm{mol}$ of acetic acid and $0.080\,\mathrm{mol}$ of sodium acetate in water and making it up to $1.00\,\mathrm{L}$. What is the pH of the buffer? What is the pH after adding $0.010\,\mathrm{mol}$ of solid $\mathrm{NaOH}$ (the volume does not change)? Compare this with the change in pH if the same amount of $\mathrm{NaOH}$ is added to $1.00\,\mathrm{L}$ of pure water. What is the largest amount of $\mathrm{NaOH}$ that we may add to the original buffer so that the pH does not exceed $5.00$? $K_a = 1.8 \cdot 10^{-5}$.

**Podatki:** $n(\mathrm{CH_3COOH}) = 0.100\,\mathrm{mol}$, $n(\mathrm{CH_3COO^-}) = 0.080\,\mathrm{mol}$, $V = 1.00\,\mathrm{L}$, $n(\mathrm{NaOH}) = 0.010\,\mathrm{mol}$, $K_a = 1.8 \cdot 10^{-5}$, limit $\mathrm{pH} = 5.00$
**Iščemo:** the pH of the buffer, the pH after adding $\mathrm{NaOH}$, the pH of water with the same addition and the largest permitted amount of $\mathrm{NaOH}$

:::formula
$\mathrm{pH} = \mathrm{p}K_a + \log\dfrac{n(\mathrm{A^-})}{n(\mathrm{HA})}$, equivalently $\dfrac{n(\mathrm{A^-})}{n(\mathrm{HA})} = \dfrac{K_a}{[\mathrm{H_3O^+}]}$; after adding the base: $n(\mathrm{HA}) - n(\mathrm{OH^-})$, $n(\mathrm{A^-}) + n(\mathrm{OH^-})$
:::

**Rešitev:**

1. $\mathrm{p}K_a = -\log(1.8 \cdot 10^{-5}) \approx 4.74$; in the intermediate calculations we keep one more decimal place, $4.745$.
2. Buffer: $\mathrm{pH} = 4.745 + \log\dfrac{0.080}{0.100} = 4.745 - 0.097 \approx 4.65$ (there is less base than acid, so the pH is below $\mathrm{p}K_a$).
3. $\mathrm{NaOH}$ reacts with the acid: $\mathrm{CH_3COOH + OH^- \to CH_3COO^- + H_2O}$. New amounts: $n(\mathrm{CH_3COOH}) = 0.100 - 0.010 = 0.090\,\mathrm{mol}$, $n(\mathrm{CH_3COO^-}) = 0.080 + 0.010 = 0.090\,\mathrm{mol}$.
4. $\mathrm{pH} = 4.74 + \log\dfrac{0.090}{0.090} = 4.74$. The change is only about $+0.10$.
5. In pure water: $[\mathrm{OH^-}] = 0.010\,\mathrm{mol/L}$, $\mathrm{pOH} = 2.00$, $\mathrm{pH} = 12.00$. The change from $7.00$ is $+5.00$.
6. The reverse question: at $\mathrm{pH} = 5.00$, $[\mathrm{H_3O^+}] = 1.0 \cdot 10^{-5}\,\mathrm{mol/L}$, so the ratio must be $\dfrac{n(\mathrm{A^-})}{n(\mathrm{HA})} = \dfrac{K_a}{[\mathrm{H_3O^+}]} = \dfrac{1.8 \cdot 10^{-5}}{1.0 \cdot 10^{-5}} = 1.8$ (without logarithms, so without the rounding error of $\mathrm{p}K_a$).
7. With an added amount $y$ we have $\dfrac{0.080 + y}{0.100 - y} = 1.8$, so $0.080 + y = 0.180 - 1.8\,y$ and $2.8\,y = 0.100$, $y \approx 0.036\,\mathrm{mol}$.
8. Answer: the buffer has a pH of approximately $4.65$ and, after adding $\mathrm{NaOH}$, $4.74$; in pure water the same addition would raise the pH from $7.00$ to $12.00$. The buffer stays below the limit $\mathrm{pH} = 5.00$ as long as we add at most about $0.036\,\mathrm{mol}$ of $\mathrm{NaOH}$.

### Example 4: your turn

At sea level the pH of Eva's blood is determined by the buffer $\mathrm{H_2CO_3/HCO_3^-}$ with $\mathrm{p}K_a = 6.1$ and the ratio $[\mathrm{HCO_3^-}] : [\mathrm{H_2CO_3}] = 20 : 1$. At $3400\,\mathrm{m}$ she breathes faster, so in the first few hours $[\mathrm{H_2CO_3}]$ falls to $80\,\%$ of its previous value, while $[\mathrm{HCO_3^-}]$ stays the same. What is the pH of her blood at sea level and at altitude?

**Podatki:** $\mathrm{p}K_a = 6.1$, $[\mathrm{HCO_3^-}] : [\mathrm{H_2CO_3}] = 20 : 1$ at sea level, at altitude $[\mathrm{H_2CO_3}] = 0.80$ of the previous value, $[\mathrm{HCO_3^-}]$ unchanged
**Iščemo:** the pH at sea level and at altitude

:::formula
$\mathrm{pH} = \mathrm{p}K_a + \log\dfrac{[\mathrm{HCO_3^-}]}{[\mathrm{H_2CO_3}]}$
:::

**Rešitev:**

1. At sea level: $\mathrm{pH} = 6.1 + \log 20 = 6.1 + 1.30 = 7.40$, which is the middle of the normal range.
2. At altitude the numerator stays the same and the denominator decreases, so the ratio increases: $\dfrac{20}{0.80} = 25$.
3. Calculate the pH at altitude yourself and judge whether it is still in the normal range, then check:

:::premisli
What is the pH of Eva's blood at $3400\,\mathrm{m}$ and what does it mean?
---
$\mathrm{pH} = 6.1 + \log 25 \approx 6.1 + 1.40 = 7.50$, which is above the upper limit of $7.45$ (mild alkalosis). Since the pH depends on the ratio, over a few days the kidneys excrete some of the $\mathrm{HCO_3^-}$ and the ratio returns towards $20 : 1$; that is why a gradual ascent is wise.
:::

## Pogoste napake

- **A weak acid treated as a strong one.** For $0.10\,\mathrm{mol/L}$ acetic acid a student writes $\mathrm{pH} = 1$. Acetic acid is only partially protolysed, so $K_a$ must be used.
- **The forgotten factor for bases with more than one $\mathrm{OH^-}$.** For $\mathrm{Ba(OH)_2}$ and $\mathrm{Ca(OH)_2}$, $[\mathrm{OH^-}] = 2c$.
- **The pH of a base straight from $-\log c$.** For a base we first get $\mathrm{pOH}$, then $\mathrm{pH} = 14 - \mathrm{pOH}$.
- **An approximation without a check.** $\sqrt{K_a c}$ holds only if $x$ is below approximately $5\,\%$ of $c$. For very dilute or relatively strong weak acids, solve the quadratic equation.
- **The ratio the wrong way round in the Henderson-Hasselbalch equation.** The **base** $\mathrm{A^-}$ is in the numerator and the **acid** $\mathrm{HA}$ in the denominator. If there is more base, $\mathrm{pH} > \mathrm{p}K_a$.
- **“A buffer is neutral.”** The weak acid and its conjugate base in a buffer do not react with each other; the pH of a buffer is close to $\mathrm{p}K_a$, not $7$.
- **A buffer from a strong acid and its salt.** $\mathrm{HCl}$ and $\mathrm{NaCl}$ are not a buffer: $\mathrm{Cl^-}$ is a negligibly weak base and does not bind added acid.
- **The constant $K_w = 10^{-14}$ at every temperature.** $K_w$ increases with temperature; at $37\,^\circ\mathrm{C}$ the neutral pH is around $6.8$.

## Povzetek

- An acid is a proton donor, a base a proton acceptor; $\mathrm{HA/A^-}$ is a conjugate pair.
- $\mathrm{pH} = -\log[\mathrm{H_3O^+}]$, $K_w = [\mathrm{H_3O^+}][\mathrm{OH^-}] = 1.0 \cdot 10^{-14}$, $\mathrm{pH} + \mathrm{pOH} = 14$ (at $25\,^\circ\mathrm{C}$).
- Strong acid: $[\mathrm{H_3O^+}] = c$; strong base: $[\mathrm{OH^-}] = zc$.
- Weak acid: $K_a = x^2/(c - x)$, for $x \ll c$ we have $[\mathrm{H_3O^+}] \approx \sqrt{K_a c}$; weak base analogously with $K_b$; $K_aK_b = K_w$.
- Buffer: a weak acid and its conjugate base; $\mathrm{pH} = \mathrm{p}K_a + \log(n(\mathrm{A^-})/n(\mathrm{HA}))$; best at $\mathrm{pH} \approx \mathrm{p}K_a$.
- Added strong base converts $\mathrm{HA}$ into $\mathrm{A^-}$, added acid converts $\mathrm{A^-}$ into $\mathrm{HA}$; the pH changes only slightly.

## Za izpit

You must be able to state:

- the Brønsted-Lowry definition of an acid, a base and a conjugate pair;
- the definitions of $K_w$, pH and $\mathrm{pOH}$ and the derivation of $\mathrm{pH} + \mathrm{pOH} = \mathrm{p}K_w$ and of the condition for neutrality $[\mathrm{H_3O^+}] = [\mathrm{OH^-}]$;
- the definition of $K_a$ and the derivation of $[\mathrm{H_3O^+}] \approx \sqrt{K_a c}$ with both conditions ($x \ll c$, autoprotolysis negligible), and Ostwald's dilution law;
- the proof of $K_aK_b = K_w$ for a conjugate pair;
- the derivation of the Henderson-Hasselbalch equation with its conditions of validity, and why a buffer is most effective at $\mathrm{pH} = \mathrm{p}K_a$.

### Problem 1

$25.0\,\mathrm{mL}$ of a solution of acetic acid with a concentration of $0.100\,\mathrm{mol/L}$ is titrated with a solution of $\mathrm{NaOH}$ with a concentration of $0.100\,\mathrm{mol/L}$ at $25\,^\circ\mathrm{C}$. Calculate the pH after adding $10.0\,\mathrm{mL}$, $12.5\,\mathrm{mL}$ and $25.0\,\mathrm{mL}$ of the $\mathrm{NaOH}$ solution ($K_a = 1.8 \cdot 10^{-5}$, $K_w = 1.0 \cdot 10^{-14}$). Which indicator (a dye that changes colour in the stated pH range) is suitable for determining the equivalence point (the amount of $\mathrm{OH^-}$ added equals the initial amount of acid): methyl orange (transition at $\mathrm{pH}$ $3.1$ to $4.4$) or phenolphthalein ($8.2$ to $10.0$)?

**Rešitev:**

1. Initial amount of acid: $n(\mathrm{CH_3COOH}) = 0.0250\,\mathrm{L} \cdot 0.100\,\mathrm{mol/L} = 2.50 \cdot 10^{-3}\,\mathrm{mol}$.
2. After $10.0\,\mathrm{mL}$: we have added $1.00 \cdot 10^{-3}\,\mathrm{mol}$ of $\mathrm{OH^-}$, which reacts completely with the acid. $n(\mathrm{HA}) = 1.50 \cdot 10^{-3}\,\mathrm{mol}$ remains and $n(\mathrm{A^-}) = 1.00 \cdot 10^{-3}\,\mathrm{mol}$ is formed: this is a buffer, so $\mathrm{pH} = \mathrm{p}K_a + \log\dfrac{1.00}{1.50} = 4.745 - 0.176 \approx 4.57$.
3. After $12.5\,\mathrm{mL}$ half of the acid has been neutralised, $n(\mathrm{HA}) = n(\mathrm{A^-}) = 1.25 \cdot 10^{-3}\,\mathrm{mol}$, so $\mathrm{pH} = \mathrm{p}K_a = 4.74$.
4. After $25.0\,\mathrm{mL}$ we are at the equivalence point: all the acid has been converted into $\mathrm{A^-}$, $n(\mathrm{A^-}) = 2.50 \cdot 10^{-3}\,\mathrm{mol}$ in $50.0\,\mathrm{mL}$, so $c(\mathrm{A^-}) = 0.0500\,\mathrm{mol/L}$.
5. Acetate is a weak base: $K_b = \dfrac{K_w}{K_a} = \dfrac{1.0 \cdot 10^{-14}}{1.8 \cdot 10^{-5}} \approx 5.6 \cdot 10^{-10}$.
6. $[\mathrm{OH^-}] \approx \sqrt{K_b c} = \sqrt{5.6 \cdot 10^{-10} \cdot 0.0500} = \sqrt{2.8 \cdot 10^{-11}} \approx 5.3 \cdot 10^{-6}\,\mathrm{mol/L}$; this is only $0.01\,\%$ of $c$ and much more than $10^{-7}$, so the approximation holds.
7. $\mathrm{pOH} = -\log(5.3 \cdot 10^{-6}) \approx 5.28$ and $\mathrm{pH} = 14.00 - 5.28 = 8.72$.
8. The equivalence point is in the basic range, because the conjugate base of a weak acid is basic. Methyl orange would change colour already in the buffer region (around $\mathrm{pH} \approx 4$), whereas phenolphthalein changes at $8.2$ to $10.0$, where the pH rises steeply at the equivalence point.
9. Answer: the pH is $4.57$, $4.74$ and $8.72$. The suitable indicator is phenolphthalein.

### Problem 2

Let $\mathrm{HA}$ be a weak monoprotic acid with constant $K_a$ and initial concentration $c$ (neglect the autoprotolysis of water). Derive an exact expression for the degree of protolysis $\alpha$ without the approximation $x \ll c$, prove that $\alpha$ increases on dilution, and determine the limit of $\alpha$ as $c \to 0$. Justify whether the pH of an acid solution may exceed $7$ at very high dilution (at $25\,^\circ\mathrm{C}$).

**Rešitev:**

1. Equilibrium concentrations: $[\mathrm{H_3O^+}] = [\mathrm{A^-}] = \alpha c$, $[\mathrm{HA}] = (1 - \alpha)c$, so $K_a = \dfrac{\alpha^2 c}{1 - \alpha}$.
2. We rearrange this into the quadratic equation $c\alpha^2 + K_a\alpha - K_a = 0$. Since we must have $0 < \alpha < 1$, we take the positive root: $\alpha = \dfrac{-K_a + \sqrt{K_a^2 + 4K_ac}}{2c}$.
3. Monotonicity: from step 1, $f(\alpha) = \dfrac{\alpha^2}{1 - \alpha} = \dfrac{K_a}{c}$. The derivative $f'(\alpha) = \dfrac{\alpha(2 - \alpha)}{(1 - \alpha)^2}$ is positive on $(0, 1)$, so $f$ is increasing and invertible.
4. As $c$ decreases, $K_a/c$ increases, so $\alpha = f^{-1}(K_a/c)$ also increases: the degree of protolysis increases on dilution.
5. Limit: as $c \to 0$, $K_a/c \to \infty$, which is possible only if $1 - \alpha \to 0$. So $\alpha \to 1$: a very dilute weak acid is almost completely protolysed (when autoprotolysis is taken into account, $\alpha$ tends to $K_a/(K_a + 10^{-7})$, which for $K_a \gg 10^{-7}$ is almost $1$).
6. The pH, however, cannot exceed $7$. At such small concentrations we may no longer neglect autoprotolysis. The solution is electrically neutral, so there are as many positive charges as negative ones; this **charge balance** $[\mathrm{H_3O^+}] = [\mathrm{A^-}] + [\mathrm{OH^-}]$ gives $[\mathrm{H_3O^+}] > [\mathrm{OH^-}]$, because $[\mathrm{A^-}] > 0$, so $\mathrm{pH} < 7$.
7. Answer: $\alpha = \dfrac{-K_a + \sqrt{K_a^2 + 4K_ac}}{2c}$ increases on dilution and tends to $1$; on dilution the pH of an acid solution only approaches $7$ but does not exceed it.

## Drugače: Na sliki

The pH scale with familiar substances (each step to the left means ten times more $\mathrm{H_3O^+}$):

:::risba premica
opis: A pH scale from 0 to 14 in steps of 1. From 0 to 7 the range is acidic, at 7 the solution is neutral (at 25 °C), from 7 to 14 the range is basic.
od: 0
do: 14
interval: 0 .. 7 | acidic
interval: 7 .. 14 | basic
točka: 7 | neutral
:::

| Substance | pH (approximate) |
|---|---|
| gastric juice | $1.5$ to $2$ |
| acetic acid $0.10\,\mathrm{mol/L}$ (Example 2) | $2.9$ |
| acid rain | $4$ to $4.5$ |
| pure water at $25\,^\circ\mathrm{C}$ | $7.0$ |
| blood | $7.35$ to $7.45$ |
| ammonia $0.050\,\mathrm{mol/L}$ | $11.0$ |
| $\mathrm{NaOH}$ $0.10\,\mathrm{mol/L}$ | $13.0$ |

Picture a buffer as a vessel with two reservoirs: in one there is the acid $\mathrm{HA}$, which “devours” added $\mathrm{OH^-}$ ions, and in the other the base $\mathrm{A^-}$, which “devours” added $\mathrm{H_3O^+}$ ions. As long as both reservoirs are full enough, the pH hardly moves. When one of them runs empty, the buffer capacity is exhausted and the pH jumps.

## Drugače: Uporaba v stroki

**Titrations in analytical chemistry.** In the titration of a weak acid with a strong base the equivalence point is in the basic range (for acetic acid at $\mathrm{pH} \approx 8.7$, Problem 1), so the analyst chooses phenolphthalein. At half-neutralisation $\mathrm{pH} = \mathrm{p}K_a$; in this way we determine the $\mathrm{p}K_a$ of a new compound from the titration curve.

**Buffers in the biochemistry laboratory.** Enzyme reactions, cell culture and electrophoresis are carried out in buffers chosen so that $\mathrm{p}K_a$ is within $\pm 1$ of the desired pH: for $\mathrm{pH} = 7.4$ a phosphate buffer ($\mathrm{H_2PO_4^-/HPO_4^{2-}}$, $\mathrm{p}K_a \approx 7.2$) or HEPES ($\mathrm{p}K_a \approx 7.5$). For Tris ($\mathrm{p}K_a \approx 8.1$ at $25\,^\circ\mathrm{C}$) $\mathrm{p}K_a$ falls by about $0.03$ per degree, so a buffer adjusted at room temperature has a noticeably lower pH at $37\,^\circ\mathrm{C}$.

**Clinical chemistry.** A blood gas analyser measures the pH and $p(\mathrm{CO_2})$ and calculates the concentration of $\mathrm{HCO_3^-}$ with the Henderson-Hasselbalch equation ($\mathrm{p}K_a = 6.1$, $[\mathrm{H_2CO_3}] = 0.0307\,\mathrm{mmol/(L\,mmHg)} \cdot p(\mathrm{CO_2})$). At $p(\mathrm{CO_2}) = 40\,\mathrm{mmHg}$ this is about $1.2\,\mathrm{mmol/L}$; with $[\mathrm{HCO_3^-}] = 24\,\mathrm{mmol/L}$ the ratio is $20 : 1$ and $\mathrm{pH} = 6.1 + \log 20 \approx 7.40$.

**Pharmaceutical technology.** Acetylsalicylic acid ($\mathrm{p}K_a \approx 3.5$) is mostly undissociated in the stomach ($\mathrm{pH} \approx 1.5$ to $2$) and therefore passes through lipid membranes. Using the ratio $[\mathrm{A^-}]/[\mathrm{HA}] = 10^{\mathrm{pH} - \mathrm{p}K_a}$, pharmacists estimate where the active substance is absorbed.

**Environmental technology.** Acidic waste water and acidic soils ($\mathrm{pH} < 5$, where toxic aluminium is released) are neutralised with limestone $\mathrm{CaCO_3}$ or lime; limestone is also used to remove $\mathrm{SO_2}$, which causes acid rain, from flue gases.

## Drugače: Korak za korakom s številkami

Calculate the pH of an ammonia solution with a concentration of $0.050\,\mathrm{mol/L}$, $K_b = 1.8 \cdot 10^{-5}$.

1. **Equilibrium:** $\mathrm{NH_3 + H_2O \rightleftharpoons NH_4^+ + OH^-}$.
2. **Table:** initial $c = 0.050$, change $-x$, $+x$, $+x$; equilibrium $0.050 - x$, $x$, $x$.
3. **Constant:** $K_b = \dfrac{x^2}{0.050 - x}$.
4. **Approximation:** $x \approx \sqrt{1.8 \cdot 10^{-5} \cdot 0.050} = \sqrt{9.0 \cdot 10^{-7}} \approx 9.49 \cdot 10^{-4}\,\mathrm{mol/L}$.
5. **We check:** $\dfrac{9.49 \cdot 10^{-4}}{0.050} \approx 1.9\,\% < 5\,\%$, the approximation holds.
6. **pOH:** $-\log(9.49 \cdot 10^{-4}) \approx 3.02$.
7. **pH:** $14.00 - 3.02 = 10.98$.

In addition: the conjugate acid $\mathrm{NH_4^+}$ has $K_a = K_w/K_b = 1.0 \cdot 10^{-14}/1.8 \cdot 10^{-5} \approx 5.6 \cdot 10^{-10}$, $\mathrm{p}K_a \approx 9.26$. The buffer $\mathrm{NH_3/NH_4Cl}$ is therefore usable around $\mathrm{pH} \approx 9$ to $10$.

## Drugače: Bolj natančno

**Derivation of the Henderson-Hasselbalch equation.** From $K_a = \frac{[\mathrm{H_3O^+}][\mathrm{A^-}]}{[\mathrm{HA}]}$ it follows that $[\mathrm{H_3O^+}] = K_a\frac{[\mathrm{HA}]}{[\mathrm{A^-}]}$. We take the logarithm and multiply by $-1$: $\mathrm{pH} = \mathrm{p}K_a + \log\frac{[\mathrm{A^-}]}{[\mathrm{HA}]}$. We replace the equilibrium concentrations with the concentrations put in (analytical concentrations), which is justified because the presence of $\mathrm{A^-}$ almost completely suppresses the protolysis of $\mathrm{HA}$ (the common-ion effect). The approximation fails for very dilute buffers and for ratios far from $1$.

**Exact treatment with balances.** A solution of a weak acid is described exactly by a system: the equilibria $K_a$ and $K_w$, the mass balance $c = [\mathrm{HA}] + [\mathrm{A^-}]$ and the charge balance $[\mathrm{H_3O^+}] = [\mathrm{A^-}] + [\mathrm{OH^-}]$. Eliminating the unknowns leads to a cubic equation for $[\mathrm{H_3O^+}]$. All the “school” formulas are approximations of this equation.

**A very dilute strong acid.** For $\mathrm{HCl}$ with $c = 1.0 \cdot 10^{-8}\,\mathrm{mol/L}$ a naive calculation would give $\mathrm{pH} = 8$, which is nonsense (an acid cannot give a basic solution). The charge balance $[\mathrm{H_3O^+}] = c + [\mathrm{OH^-}] = c + K_w/[\mathrm{H_3O^+}]$ gives a quadratic equation with the solution

$$[\mathrm{H_3O^+}] = \frac{c + \sqrt{c^2 + 4K_w}}{2} \approx 1.05 \cdot 10^{-7}\,\mathrm{mol/L}, \qquad \mathrm{pH} \approx 6.98.$$

At such small concentrations the autoprotolysis of water dominates.

**Activities.** Strictly, $\mathrm{pH} = -\log a(\mathrm{H_3O^+})$, where $a = \gamma c/c^\circ$ is the activity and $\gamma$ the activity coefficient. In dilute solutions $\gamma \approx 1$; at a higher ionic strength (sea water, physiological solutions) $\gamma < 1$ and the measured pH differs from the one calculated from concentrations by a few hundredths to tenths.

**Buffer capacity.** We define it as $\beta = \frac{\mathrm{d}c_{\text{base}}}{\mathrm{d}\,\mathrm{pH}}$. For a buffer with total concentration $C = [\mathrm{HA}] + [\mathrm{A^-}]$, $\beta \approx 2.303\,C\frac{K_a[\mathrm{H_3O^+}]}{(K_a + [\mathrm{H_3O^+}])^2}$, which has a maximum at $[\mathrm{H_3O^+}] = K_a$, that is, at $\mathrm{pH} = \mathrm{p}K_a$.

## Preveri se

? What is the pH of a solution of $\mathrm{HNO_3}$ with a concentration of $0.0010\,\mathrm{mol/L}$?
- $1.0$
~ You did not count the zeros correctly: $0.0010 = 10^{-3}$, not $10^{-1}$.
+ $3.0$
- $11.0$
~ You subtracted from $14$ as if it were a base; for an acid the pH is simply $-\log[\mathrm{H_3O^+}]$.
> $\mathrm{HNO_3}$ is a strong acid: $[\mathrm{H_3O^+}] = 1.0 \cdot 10^{-3}\,\mathrm{mol/L}$, $\mathrm{pH} = 3.0$. The value $11.0$ would be the pH of a strong base of the same concentration.

? A solution has $\mathrm{pH} = 4.0$. What is the concentration of $\mathrm{OH^-}$ at $25\,^\circ\mathrm{C}$?
- $1.0 \cdot 10^{-4}\,\mathrm{mol/L}$
~ This is $[\mathrm{H_3O^+}]$; the pH directly gives the oxonium ions, while for $\mathrm{OH^-}$ you have to go via $\mathrm{pOH}$.
+ $1.0 \cdot 10^{-10}\,\mathrm{mol/L}$
- $4.0 \cdot 10^{-10}\,\mathrm{mol/L}$
~ You copied the pH value into the number in front of the power; pOH is only the exponent: $[\mathrm{OH^-}] = 10^{-\mathrm{pOH}}$, without the factor $4$.
> $\mathrm{pOH} = 14.0 - 4.0 = 10.0$, so $[\mathrm{OH^-}] = 10^{-10}\,\mathrm{mol/L}$. $1.0 \cdot 10^{-4}\,\mathrm{mol/L}$ is the concentration of $\mathrm{H_3O^+}$.

? A buffer contains equal amounts of a weak acid ($\mathrm{p}K_a = 4.74$) and its conjugate base. What is its pH?
- $7.00$
~ You think that an acid and a base in equal amounts neutralise each other; in a buffer they do not react with each other and the pH is close to $\mathrm{p}K_a$.
- $2.37$
~ You took half of $\mathrm{p}K_a$ as for a solution of the weak acid alone; since the conjugate base is also present, the Henderson-Hasselbalch equation applies.
+ $4.74$
> The ratio is $1$, $\log 1 = 0$, so $\mathrm{pH} = \mathrm{p}K_a = 4.74$.

? Which pair of substances forms a buffer in water?
- $\mathrm{HCl}$ and $\mathrm{NaCl}$
~ The pair does contain an acid and its anion, but $\mathrm{HCl}$ is a strong acid; $\mathrm{Cl^-}$ is such a weak base that it does not bind added acid.
+ $\mathrm{NH_3}$ and $\mathrm{NH_4Cl}$
- $\mathrm{NaOH}$ and $\mathrm{NaCl}$
~ The mixture contains no weak acid that could consume added base, and $\mathrm{NaOH}$ is a strong base without a conjugate pair in the solution.
> A buffer is a weak base with its conjugate acid ($\mathrm{NH_3/NH_4^+}$) or a weak acid with its conjugate base. $\mathrm{Cl^-}$ is a negligibly weak base.

? Which of the acids listed is not a strong acid?
- $\mathrm{HNO_3}$
~ Nitric acid is completely protolysed in dilute solutions and is on the list of strong acids.
+ $\mathrm{CH_3COOH}$
- $\mathrm{HClO_4}$
~ Perchloric acid is in fact one of the strongest acids; perhaps you are misled by the fact that it is less well known than $\mathrm{HCl}$.
- $\mathrm{HBr}$
~ Perhaps you remember only $\mathrm{HCl}$; hydrogen bromide is also completely protolysed, since the $\mathrm{H{-}Br}$ bond is even weaker than $\mathrm{H{-}Cl}$.
> Acetic acid is a weak acid ($K_a = 1.8 \cdot 10^{-5}$); in a $0.10\,\mathrm{mol/L}$ solution only about $1.3\,\%$ of the molecules are protolysed. The other three are strong.

:::simboli
K_w | ionic product of water | K_w = [\mathrm{H_3O^+}][\mathrm{OH^-}] | – | 1.0 · 10⁻¹⁴ at 25 °C; increases with temperature
c_{\text{acid}} | concentration of the strong acid | | mol/L
c_{\text{base}} | concentration of the strong base | | mol/L
z | number of OH⁻ ions per formula unit of the base | | – | for Ba(OH)₂, z = 2
K_a | acid dissociation constant | K_a = \frac{[\mathrm{H_3O^+}][\mathrm{A^-}]}{[\mathrm{HA}]} | – | pKₐ = −log Kₐ; a larger pKₐ means a weaker acid
K_b | base dissociation constant | K_b = \frac{K_w}{K_a} | – | for an acid-base conjugate pair
\mathrm{p}K_a | negative decimal logarithm of the acid dissociation constant | \mathrm{p}K_a = -\log K_a | – | a larger pKₐ means a weaker acid
\mathrm{p}K_b | negative decimal logarithm of the base dissociation constant | \mathrm{p}K_b = -\log K_b | – | pKₐ + pK_b = 14.00 at 25 °C
\mathrm{pH} | pH of the solution | \mathrm{pH} = -\log[\mathrm{H_3O^+}] | – | 7 is neutral at 25 °C
\mathrm{pOH} | pOH of the solution | \mathrm{pOH} = -\log[\mathrm{OH^-}] | – | pH + pOH = 14.00 at 25 °C
x | equilibrium concentration of the H₃O⁺ and A⁻ ions | | mol/L
c | initial concentration of the acid | | mol/L
n | amount of substance in the buffer | | mol | n(A⁻) and n(HA)
\alpha | degree of protolysis | \alpha = \frac{x}{c} | – | increases on dilution
:::
