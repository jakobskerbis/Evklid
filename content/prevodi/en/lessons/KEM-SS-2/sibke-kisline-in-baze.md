---
izvirnik: 7a69afa1c46d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First, a puzzle. A tiler has two plastic bottles on the shelf. The first contains dilute hydrochloric acid, used to remove the cement film from tiles after laying them. The second contains acetic acid, used to remove limescale from taps. Both have the same concentration, $0.10\,\mathrm{mol/L}$.

For the hydrochloric acid the pH meter shows $1.00$, and for the acetic acid $2.88$.

Try it yourself before you read on: what fraction of the acetic acid molecules have actually donated a proton? Hint: the pH tells you the concentration of oxonium ions.

The answer will surprise you, and it explains why vinegar is safe in the kitchen but hydrochloric acid is not. You will meet a number that tells you how strong an acid is, and mixtures that keep the pH almost steady. Such mixtures are called buffers: without them blood would not work, and neither would the dyeing of wool or many processes in the workshop.

## Razlaga

**1. The solution to the puzzle.** For acetic acid $[\mathrm{H_3O^+}] = 10^{-2.88} \approx 1.3 \cdot 10^{-3}\,\mathrm{mol/L}$. This is only about $1.3\,\%$ of $0.10\,\mathrm{mol/L}$. So out of a thousand molecules, only about thirteen donate a proton. The others stay whole.

For hydrochloric acid, what you know from the lesson on pH holds: $[\mathrm{H_3O^+}] = c$. Every molecule donates its proton. Let us put the two acids side by side:

| | $\mathrm{HCl}$ (strong) | $\mathrm{CH_3COOH}$ (weak) |
|---|---|---|
| reaction with water | goes to completion, $\to$ | equilibrium, $\rightleftharpoons$ |
| fraction that donates a proton | almost $100\,\%$ | about $1\,\%$ |
| $[\mathrm{H_3O^+}]$ at $c = 0.10\,\mathrm{mol/L}$ | $0.10\,\mathrm{mol/L}$ | $1.3 \cdot 10^{-3}\,\mathrm{mol/L}$ |

A **weak acid** is an acid that donates its proton only partly in water; an equilibrium is established. Careful: “weak” means *a small fraction*, not *a low concentration*. Concentrated vinegar is a weak acid too.

At the particle level the difference is easy to see. In a hydrochloric acid solution there are no whole HCl molecules, only $\mathrm{H_3O^+}$ and $\mathrm{Cl^-}$ ions. In an acetic acid solution of the same concentration there are almost only whole $\mathrm{CH_3COOH}$ molecules, with a few $\mathrm{H_3O^+}$ and $\mathrm{CH_3COO^-}$ ions among them (at $0.10\,\mathrm{mol/L}$, thirteen pairs per thousand molecules).

**2. The acid dissociation constant.** You already know how to write a constant for an equilibrium. Let us write acetic acid in general form as $\mathrm{HA}$, and its conjugate base $\mathrm{CH_3COO^-}$ (the acetate ion) as $\mathrm{A^-}$:

$$\mathrm{HA} + \mathrm{H_2O} \rightleftharpoons \mathrm{H_3O^+} + \mathrm{A^-}$$

There is so much water in a dilute solution that its concentration practically does not change. So we do not write it in the expression; it is hidden in the constant. We get the **acid dissociation constant** $K_\mathrm{a}$:

$$K_\mathrm{a} = \frac{[\mathrm{H_3O^+}] \cdot [\mathrm{A^-}]}{[\mathrm{HA}]}$$

The larger the $K_\mathrm{a}$, the more products there are at equilibrium and the stronger the acid. Like every equilibrium constant, it depends only on temperature, not on concentration. As the numbers are very small, we often write them as $\mathrm{p}K_\mathrm{a} = -\log K_\mathrm{a}$, just like pH. For $\mathrm{p}K_\mathrm{a}$ the opposite holds: a smaller $\mathrm{p}K_\mathrm{a}$ means a stronger acid. Values at $25\,^\circ\mathrm{C}$:

| Acid | $K_\mathrm{a}$ [mol/L] | $\mathrm{p}K_\mathrm{a}$ |
|---|---|---|
| hydrofluoric, $\mathrm{HF}$ | $6.8 \cdot 10^{-4}$ | $3.17$ |
| formic, $\mathrm{HCOOH}$ | $1.8 \cdot 10^{-4}$ | $3.74$ |
| acetic, $\mathrm{CH_3COOH}$ | $1.8 \cdot 10^{-5}$ | $4.74$ |
| carbonic, $\mathrm{H_2CO_3}$ | $4.3 \cdot 10^{-7}$ | $6.37$ |

In the simulation “Strong and weak acids” below, choose HCl and then acetic acid at the same concentration. Compare the pH and the $\alpha$ bar: this is the fraction of molecules that have donated a proton (the simulation says that they have dissociated). Then dilute the acetic acid with the slider and watch what happens to $\alpha$.

:::premisli
We dilute vinegar with water. What happens to the **fraction** of molecules that donate a proton? Use Le Chatelier's principle to help you.
---
The fraction increases. Dilution lowers all the concentrations, and the equilibrium shifts in the direction with more dissolved particles: one $\mathrm{HA}$ molecule gives two ions. At $0.0010\,\mathrm{mol/L}$, as many as about $12.5\,\%$ of the molecules donate a proton. The concentration of $\mathrm{H_3O^+}$ still decreases, so the pH rises.
:::

**3. The pH of a weak acid.** For a strong acid the calculation was one step: $[\mathrm{H_3O^+}] = c$. For a weak one we need $K_\mathrm{a}$. Each molecule that donates a proton gives one $\mathrm{H_3O^+}$ ion and one $\mathrm{A^-}$ ion, so $[\mathrm{A^-}] = [\mathrm{H_3O^+}]$. As only a small fraction donate one, $[\mathrm{HA}] \approx c$. We substitute into the expression for $K_\mathrm{a}$ and get $K_\mathrm{a} \approx [\mathrm{H_3O^+}]^2 / c$, so:

$$[\mathrm{H_3O^+}] \approx \sqrt{K_\mathrm{a} \cdot c}$$

The approximation is good as long as less than about $5\,\%$ of the molecules donate a proton.

**4. Weak bases.** We reason in the same way for ammonia, which accepts a proton only partly:

$$\mathrm{NH_3} + \mathrm{H_2O} \rightleftharpoons \mathrm{NH_4^+} + \mathrm{OH^-}$$

The base dissociation constant is $K_\mathrm{b} = \dfrac{[\mathrm{NH_4^+}] \cdot [\mathrm{OH^-}]}{[\mathrm{NH_3}]} = 1.8 \cdot 10^{-5}\,\mathrm{mol/L}$. In the same way we get $[\mathrm{OH^-}] \approx \sqrt{K_\mathrm{b} \cdot c}$, then the pOH and $\mathrm{pH} = 14 - \mathrm{pOH}$. A window cleaner with $0.10\,\mathrm{mol/L}$ of ammonia therefore has a pH of about $11.1$, not $13$ like a solution of a strong base with the same concentration.

**5. Buffers.** Another comparison. We add $0.010\,\mathrm{mol}$ of $\mathrm{HCl}$ to $1.0\,\mathrm{L}$ of pure water: the pH falls from $7$ to $2$. We add the same amount to a litre of a mixture of acetic acid and sodium acetate: the pH changes by less than a tenth. Why?

The mixture contains **a weak acid and its conjugate base** in similar amounts. Such a mixture is called a **buffer** (or a buffer solution). Each part has its own job:

- added $\mathrm{H_3O^+}$ ions are captured by the base: $\mathrm{CH_3COO^-} + \mathrm{H_3O^+} \to \mathrm{CH_3COOH} + \mathrm{H_2O}$;
- added $\mathrm{OH^-}$ ions are captured by the acid: $\mathrm{CH_3COOH} + \mathrm{OH^-} \to \mathrm{CH_3COO^-} + \mathrm{H_2O}$.

In this way a strong acid or base is turned into a weak one, and the pH shifts only a little. We get the pH of a buffer from the same expression for $K_\mathrm{a}$, except that we solve it for $[\mathrm{H_3O^+}]$:

$$[\mathrm{H_3O^+}] = K_\mathrm{a} \cdot \frac{[\mathrm{HA}]}{[\mathrm{A^-}]}$$

So the pH depends on the **ratio** of acid to base, not on their amount. If the concentrations are equal, $[\mathrm{H_3O^+}] = K_\mathrm{a}$ and $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$. An acetate buffer therefore works best around pH $4.7$, while the $\mathrm{H_2CO_3}/\mathrm{HCO_3^-}$ buffer in blood, together with other buffers, keeps the pH at $7.4$.

:::premisli
We dilute a buffer with an equal volume of water. Predict two things: whether the pH changes, and whether the diluted buffer captures as much added acid as before. Justify your answer with the expression above.
---
Hardly at all. Both concentrations halve, but their ratio $\dfrac{[\mathrm{HA}]}{[\mathrm{A^-}]}$ stays the same. A diluted buffer, however, can take less added acid or base, because it has fewer particles to capture it.
:::

A buffer is not a magic box: when the added acid uses up almost all the $\mathrm{A^-}$, the pH falls steeply. How much acid or base a buffer can take is its **capacity**.

## Rešeni primeri

### Example 1: the constant from a measurement

Before cleaning off limescale, a tradesman measures the pH of an acetic acid solution with a concentration of $0.10\,\mathrm{mol/L}$. The meter shows $2.88$. What is the acid dissociation constant?

**Podatki:** $c = 0.10\,\mathrm{mol/L}$, $\mathrm{pH} = 2.88$
**Iščemo:** the acid dissociation constant $K_\mathrm{a}$

:::formula
$[\mathrm{H_3O^+}] = 10^{-\mathrm{pH}}$, $K_\mathrm{a} = \dfrac{[\mathrm{H_3O^+}] \cdot [\mathrm{A^-}]}{[\mathrm{HA}]}$
:::

**Rešitev:**

1. From the pH: $[\mathrm{H_3O^+}] = 10^{-2.88} \approx 1.32 \cdot 10^{-3}\,\mathrm{mol/L}$.
2. Each molecule that donates a proton also gives one acetate ion, so $[\mathrm{A^-}] \approx 1.32 \cdot 10^{-3}\,\mathrm{mol/L}$.
3. Whole molecules: $[\mathrm{HA}] = 0.10 - 0.00132 \approx 0.0987\,\mathrm{mol/L}$, because from the initial molecules we subtract those that have donated a proton.
4. $K_\mathrm{a} = \dfrac{(1.32 \cdot 10^{-3})^2}{0.0987} \approx 1.77 \cdot 10^{-5}\,\mathrm{mol/L}$.
5. Answer: the acid dissociation constant is about $1.8 \cdot 10^{-5}\,\mathrm{mol/L}$, which agrees with the value in the table.

### Example 2: vinegar for tiles

After grouting, a tiler wipes the tiles with an acetic acid solution with a concentration of $0.50\,\mathrm{mol/L}$. What is its pH? $K_\mathrm{a} = 1.8 \cdot 10^{-5}\,\mathrm{mol/L}$.

**Podatki:** $c = 0.50\,\mathrm{mol/L}$, $K_\mathrm{a} = 1.8 \cdot 10^{-5}\,\mathrm{mol/L}$
**Iščemo:** $\mathrm{pH}$

:::formula
$[\mathrm{H_3O^+}] \approx \sqrt{K_\mathrm{a} \cdot c}$, $\mathrm{pH} = -\log[\mathrm{H_3O^+}]$
:::

**Rešitev:**

1. $[\mathrm{H_3O^+}] \approx \sqrt{1.8 \cdot 10^{-5} \cdot 0.50} = 3.0 \cdot 10^{-3}\,\mathrm{mol/L}$.
2. We check the approximation: $\dfrac{0.0030}{0.50} = 0.006$, that is $0.6\,\%$, which is less than $5\,\%$. The approximation $[\mathrm{HA}] \approx c$ is good.
3. $\mathrm{pH} = -\log(3.0 \cdot 10^{-3}) \approx 2.52$.
4. Answer: the pH of the solution is $2.52$. As a strong acid it would have a pH of $0.30$.

### Example 3: a buffer in a dye bath

When wool is dyed with acid dyes, the pH of the bath must stay as constant as possible. A dyer prepares $1.0\,\mathrm{L}$ of bath with $0.10\,\mathrm{mol}$ of acetic acid and $0.18\,\mathrm{mol}$ of sodium acetate. What is the pH? What is the pH when $0.010\,\mathrm{mol}$ of a strong acid gets into the bath? Compare with the same addition to $1.0\,\mathrm{L}$ of water.

**Podatki:** $V = 1.0\,\mathrm{L}$, $n(\mathrm{HA}) = 0.10\,\mathrm{mol}$, $n(\mathrm{A^-}) = 0.18\,\mathrm{mol}$, added $n(\mathrm{H_3O^+}) = 0.010\,\mathrm{mol}$, $K_\mathrm{a} = 1.8 \cdot 10^{-5}\,\mathrm{mol/L}$
**Iščemo:** the pH before and after the addition; the pH of water after the same addition

:::formula
$[\mathrm{H_3O^+}] = K_\mathrm{a} \cdot \dfrac{[\mathrm{HA}]}{[\mathrm{A^-}]}$; the added $\mathrm{H_3O^+}$ converts $\mathrm{A^-}$ into $\mathrm{HA}$.
:::

**Rešitev:**

1. The volume is $1.0\,\mathrm{L}$, so the concentrations in mol/L are equal to the amounts.
2. Before the addition: $[\mathrm{H_3O^+}] = 1.8 \cdot 10^{-5} \cdot \dfrac{0.10}{0.18} = 1.0 \cdot 10^{-5}\,\mathrm{mol/L}$, so $\mathrm{pH} = 5.00$.
3. The added acid reacts with the acetate: $n(\mathrm{A^-}) = 0.18 - 0.010 = 0.17\,\mathrm{mol}$ and $n(\mathrm{HA}) = 0.10 + 0.010 = 0.11\,\mathrm{mol}$.
4. After the addition: $[\mathrm{H_3O^+}] = 1.8 \cdot 10^{-5} \cdot \dfrac{0.11}{0.17} \approx 1.16 \cdot 10^{-5}\,\mathrm{mol/L}$, so $\mathrm{pH} \approx 4.93$.
5. In water there is nothing to capture the protons: $[\mathrm{H_3O^+}] = 0.010\,\mathrm{mol/L}$, $\mathrm{pH} = 2.00$.
6. Answer: the pH of the bath is $5.00$, and after the addition it falls only to $4.93$. In water the same addition would lower the pH from $7$ to $2$.

### Example 4: your turn – a made-to-measure buffer

For another dye the dyer needs a pH of $4.50$. The concentration of acetic acid should be $0.10\,\mathrm{mol/L}$. What must the concentration of acetate be?

**Podatki:** $\mathrm{pH} = 4.50$, $[\mathrm{HA}] = 0.10\,\mathrm{mol/L}$, $K_\mathrm{a} = 1.8 \cdot 10^{-5}\,\mathrm{mol/L}$
**Iščemo:** $[\mathrm{A^-}]$

:::formula
$\dfrac{[\mathrm{A^-}]}{[\mathrm{HA}]} = \dfrac{K_\mathrm{a}}{[\mathrm{H_3O^+}]}$
:::

**Rešitev:**

1. $[\mathrm{H_3O^+}] = 10^{-4.50} \approx 3.16 \cdot 10^{-5}\,\mathrm{mol/L}$.
2. We rearrange the expression for $K_\mathrm{a}$ so that the ratio of base to acid is on its own on the left (the formula above).
3. Calculate the ratio and then $[\mathrm{A^-}]$ yourself, then check:

:::premisli
What is the ratio, and what is the concentration of acetate?
---
$\dfrac{[\mathrm{A^-}]}{[\mathrm{HA}]} = \dfrac{1.8 \cdot 10^{-5}}{3.16 \cdot 10^{-5}} \approx 0.57$, so $[\mathrm{A^-}] = 0.57 \cdot 0.10\,\mathrm{mol/L} = 0.057\,\mathrm{mol/L}$. There is less acetate than acid, because the desired pH is lower than $\mathrm{p}K_\mathrm{a} = 4.74$.
:::

## Pogoste napake

- **Treating a weak acid as a strong one.** For vinegar with $0.10\,\mathrm{mol/L}$ a student writes $[\mathrm{H_3O^+}] = c$ and gets pH $1.00$. This holds only if every molecule donates a proton. For a weak acid use $K_\mathrm{a}$: the pH is about $2.9$ (the meter showed $2.88$).
- **The forgotten square root.** From $K_\mathrm{a} \approx [\mathrm{H_3O^+}]^2/c$ someone writes $[\mathrm{H_3O^+}] = K_\mathrm{a} \cdot c$ and gets a pH that is almost neutral. There is a square in the expression, so you have to take the square root.
- **Confusing “weak” with “dilute”.** Strength tells you the fraction of molecules that donate a proton (this is measured by $K_\mathrm{a}$). Concentration tells you how much acid there is in a litre. Concentrated vinegar is still a weak acid.
- **“Every mixture of an acid and a salt is a buffer.”** A mixture of $\mathrm{HCl}$ and $\mathrm{NaCl}$ is not a buffer: $\mathrm{Cl^-}$ is too weak a base to capture added $\mathrm{H_3O^+}$ ions. A buffer is made up of a weak acid and its conjugate base (or a weak base and its conjugate acid).
- **“A buffer has pH 7.”** The pH of a buffer is close to the $\mathrm{p}K_\mathrm{a}$ of the chosen acid: about $4.7$ for an acetate buffer. A buffer does not neutralise the pH, it only keeps it steady.

## Povzetek

- A weak acid donates its proton only partly; in water the equilibrium $\mathrm{HA} + \mathrm{H_2O} \rightleftharpoons \mathrm{H_3O^+} + \mathrm{A^-}$ is established.
- Acid dissociation constant: $K_\mathrm{a} = \dfrac{[\mathrm{H_3O^+}][\mathrm{A^-}]}{[\mathrm{HA}]}$; a larger $K_\mathrm{a}$ (a smaller $\mathrm{p}K_\mathrm{a} = -\log K_\mathrm{a}$) means a stronger acid. It depends only on temperature.
- pH of a weak acid: $[\mathrm{H_3O^+}] \approx \sqrt{K_\mathrm{a} \cdot c}$, if less than about $5\,\%$ of the molecules donate a proton. For a weak base do the same with $K_\mathrm{b}$ and $[\mathrm{OH^-}]$.
- On dilution the fraction of molecules that donate a proton increases, but $[\mathrm{H_3O^+}]$ still decreases, so the pH rises.
- A buffer is a mixture of a weak acid and its conjugate base; it captures added acid or base.
- pH of a buffer: $[\mathrm{H_3O^+}] = K_\mathrm{a} \cdot \dfrac{[\mathrm{HA}]}{[\mathrm{A^-}]}$; at equal concentrations $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$. Dilution hardly changes the pH.

## Drugače: Na sliki

The bars show what happens to every thousand acid molecules in a solution with a concentration of $0.10\,\mathrm{mol/L}$.

:::risba stolpci
opis: Bar chart for 1000 acid molecules at a concentration of 0.10 mol/L. For HCl, 1000 of them donate a proton and none stays whole. For acetic acid, 13 donate a proton and 987 stay whole.
os: number of molecules out of 1000
korak: 200
stolpec: HCl, donated | 1000
stolpec: HCl, whole | 0
stolpec: acetic, donated | 13
stolpec: acetic, whole | 987
:::

For acetic acid the “donated” bar is barely visible. This low bar is precisely $[\mathrm{H_3O^+}]$, and the tall bar of whole molecules is the denominator in $K_\mathrm{a}$. When you dilute, the low bar becomes relatively taller.

## Drugače: Iz vsakdanjega življenja

A buffer in chemistry shares its name with the **buffers** that railway wagons have at their ends. When one wagon hits another, the buffer absorbs the jolt and the wagon moves only a little.

- Without a buffer (pure water), the whole jolt goes straight into the wagon: the pH jumps from $7$ to $2$.
- With a buffer, the jolt is spread out: the pH moves from $5.00$ to $4.93$.
- The buffer has two springs for two directions: acetate captures acid, acetic acid captures base.
- A railway buffer has its limit too. If the collision is too strong, it is compressed all the way; a chemical buffer fails when one of its two substances is used up.

## Preveri se

? Solutions of $\mathrm{HF}$ ($K_\mathrm{a} = 6.8 \cdot 10^{-4}\,\mathrm{mol/L}$) and acetic acid ($K_\mathrm{a} = 1.8 \cdot 10^{-5}\,\mathrm{mol/L}$) have the same concentration. Which has the lower pH?
+ The $\mathrm{HF}$ solution.
- The acetic acid solution.
~ A smaller $K_\mathrm{a}$ means a weaker acid, less $\mathrm{H_3O^+}$ and a higher pH.
- Both the same, because they have the same concentration.
~ For weak acids the pH is determined not only by the concentration but also by $K_\mathrm{a}$.
> $\mathrm{HF}$ has a larger $K_\mathrm{a}$, so a larger fraction of its molecules donate a proton, $[\mathrm{H_3O^+}]$ is higher and the pH lower.

? Which statement about the acid dissociation constant $K_\mathrm{a}$ is true?
- When we dilute an acid, $K_\mathrm{a}$ decreases.
~ Dilution changes the concentrations, not the constant. $K_\mathrm{a}$ depends only on temperature.
+ A larger $K_\mathrm{a}$ means that, at the same concentration, a larger fraction of the acid molecules donate a proton.
- A larger $\mathrm{p}K_\mathrm{a}$ means a stronger acid.
~ $\mathrm{p}K_\mathrm{a} = -\log K_\mathrm{a}$: a larger $K_\mathrm{a}$ gives a smaller $\mathrm{p}K_\mathrm{a}$, just as more $\mathrm{H_3O^+}$ gives a lower pH.
> $K_\mathrm{a}$ is an equilibrium constant: more products ($\mathrm{H_3O^+}$ and $\mathrm{A^-}$) mean a larger value and a stronger acid.

? A beekeeper uses formic acid with a concentration of $0.20\,\mathrm{mol/L}$, $K_\mathrm{a} = 1.8 \cdot 10^{-4}\,\mathrm{mol/L}$. What is its pH?
- $0.70$
~ This is the pH of a strong acid, $-\log 0.20$. Formic acid is weak, and only a small fraction of its molecules donate a proton.
+ $2.22$
- $4.44$
~ You get this if you forget to take the square root: $-\log(1.8 \cdot 10^{-4} \cdot 0.20)$.
- $3.74$
~ This is $\mathrm{p}K_\mathrm{a}$, not the pH. The pH also depends on the concentration.
> $[\mathrm{H_3O^+}] \approx \sqrt{1.8 \cdot 10^{-4} \cdot 0.20} = 6.0 \cdot 10^{-3}\,\mathrm{mol/L}$, $\mathrm{pH} = -\log(6.0 \cdot 10^{-3}) \approx 2.22$.

? Ana calculated the pH of acetic acid with $c = 0.010\,\mathrm{mol/L}$: “$[\mathrm{H_3O^+}] = K_\mathrm{a} \cdot c = 1.8 \cdot 10^{-7}\,\mathrm{mol/L}$, $\mathrm{pH} = 6.74$.” Where is the mistake?
- She should have used $[\mathrm{H_3O^+}] = c$, which gives pH $2.00$.
~ This holds for a strong acid. Acetic acid is weak.
+ She forgot to take the square root: $[\mathrm{H_3O^+}] = \sqrt{K_\mathrm{a} \cdot c}$, and the pH is $3.37$.
- There is no mistake; the pH of a weak acid is close to $7$.
~ An acid solution with $0.010\,\mathrm{mol/L}$ is not almost neutral. The result $6.74$ is a sign that there is a mistake in the calculation.
> From $K_\mathrm{a} \approx [\mathrm{H_3O^+}]^2/c$ it follows that $[\mathrm{H_3O^+}] \approx \sqrt{1.8 \cdot 10^{-7}} \approx 4.2 \cdot 10^{-4}\,\mathrm{mol/L}$ and $\mathrm{pH} \approx 3.37$.

? When you run, lactic acid enters the blood, but the pH of the blood stays almost $7.4$. What keeps it steady?
- Lactic acid is immediately broken down into water in the blood.
~ Lactic acid does not turn into water; something has to capture its protons.
- Blood is neutral and acids do not affect it.
~ Blood is not “immune” to acids: without buffers its pH would fall sharply.
+ The $\mathrm{HCO_3^-}$ ions of the buffer capture the protons, and the weak acid $\mathrm{H_2CO_3}$ forms.
> The $\mathrm{H_2CO_3}/\mathrm{HCO_3^-}$ buffer turns the added $\mathrm{H_3O^+}$ ions into a weak acid, and the ratio changes only a little, so the pH stays almost the same.

? An ammonia solution has a concentration of $0.10\,\mathrm{mol/L}$, $K_\mathrm{b} = 1.8 \cdot 10^{-5}\,\mathrm{mol/L}$. What is its pH at $25\,^\circ\mathrm{C}$?
= 11.13 | 0.02
~ 2.87 | This is the pOH. The pH is $14 - \mathrm{pOH}$.
~ 13.00 | Ammonia is a weak base: $[\mathrm{OH^-}]$ is not equal to the concentration of the base but to $\sqrt{K_\mathrm{b} \cdot c}$.
> $[\mathrm{OH^-}] \approx \sqrt{1.8 \cdot 10^{-5} \cdot 0.10} \approx 1.34 \cdot 10^{-3}\,\mathrm{mol/L}$, $\mathrm{pOH} \approx 2.87$, $\mathrm{pH} \approx 14 - 2.87 = 11.13$.

? A buffer contains acetic acid with a concentration of $0.20\,\mathrm{mol/L}$ and acetate ions with a concentration of $0.10\,\mathrm{mol/L}$, $K_\mathrm{a} = 1.8 \cdot 10^{-5}\,\mathrm{mol/L}$. What is its pH?
= 4.44 | 0.02
~ 5.05 | You turned the ratio upside down: $[\mathrm{H_3O^+}] = K_\mathrm{a} \cdot \dfrac{[\mathrm{HA}]}{[\mathrm{A^-}]}$, the acid is in the numerator.
~ 4.74 | This is $\mathrm{p}K_\mathrm{a}$. The buffer would have this pH only if the concentrations of acid and base were equal.
> $[\mathrm{H_3O^+}] = 1.8 \cdot 10^{-5} \cdot \dfrac{0.20}{0.10} = 3.6 \cdot 10^{-5}\,\mathrm{mol/L}$, $\mathrm{pH} = -\log(3.6 \cdot 10^{-5}) \approx 4.44$. There is more acid, so the pH is below $\mathrm{p}K_\mathrm{a}$.

? The pictures show solutions of hydrochloric acid and acetic acid with the same concentration; water molecules are not drawn. A circle with $+$ is an $\mathrm{H_3O^+}$ ion, a circle with $-$ is an anion of the acid ($\mathrm{Cl^-}$ or $\mathrm{CH_3COO^-}$), and an H–A pair is a whole acid molecule. Which solution is which?
:::risba skica
opis: Particle picture of two acid solutions with the same concentration, with six units of acid in each. The left beaker X contains five whole acid molecules (a pair of circles H and A), one H₃O⁺ ion (a circle with a plus) and one anion (a circle with a minus). The right beaker Y contains no whole molecules, only six H₃O⁺ ions and six anions.
območje: 0; 0 .. 11; 6,5
enota: 28
črta: 0,3; 5,4 -> 0,3; 0,3 -> 5,2; 0,3 -> 5,2; 5,4 | siva
črta: 5,8; 5,4 -> 5,8; 0,3 -> 10,7; 0,3 -> 10,7; 5,4 | siva
napis: 2,75; 5,9 | X | sredina | debelo
napis: 8,25; 5,9 | Y | sredina | debelo
krog: 1; 4,5 | 0,4 | siva
napis: 1; 4,5 | H | sredina | siva
krog: 1,8; 4,5 | 0,4 | oranžna
napis: 1,8; 4,5 | A | sredina | oranžna
krog: 3,5; 4,6 | 0,4 | siva
napis: 3,5; 4,6 | H | sredina | siva
krog: 4,3; 4,6 | 0,4 | oranžna
napis: 4,3; 4,6 | A | sredina | oranžna
krog: 2,2; 3 | 0,4 | siva
napis: 2,2; 3 | H | sredina | siva
krog: 3; 3 | 0,4 | oranžna
napis: 3; 3 | A | sredina | oranžna
krog: 0,9; 1,3 | 0,4 | siva
napis: 0,9; 1,3 | H | sredina | siva
krog: 1,7; 1,3 | 0,4 | oranžna
napis: 1,7; 1,3 | A | sredina | oranžna
krog: 3,6; 1,2 | 0,4 | siva
napis: 3,6; 1,2 | H | sredina | siva
krog: 4,4; 1,2 | 0,4 | oranžna
napis: 4,4; 1,2 | A | sredina | oranžna
krog: 4,3; 3 | 0,4 | modra
napis: 4,3; 3 | + | sredina | modra
krog: 2,65; 1,6 | 0,4 | oranžna
napis: 2,65; 1,6 | − | sredina | oranžna
krog: 6,5; 4,6 | 0,4 | modra
napis: 6,5; 4,6 | + | sredina | modra
krog: 7,7; 4,6 | 0,4 | oranžna
napis: 7,7; 4,6 | − | sredina | oranžna
krog: 8,9; 4,6 | 0,4 | modra
napis: 8,9; 4,6 | + | sredina | modra
krog: 10,1; 4,6 | 0,4 | oranžna
napis: 10,1; 4,6 | − | sredina | oranžna
krog: 6,3; 3 | 0,4 | oranžna
napis: 6,3; 3 | − | sredina | oranžna
krog: 7,5; 3 | 0,4 | modra
napis: 7,5; 3 | + | sredina | modra
krog: 8,7; 3 | 0,4 | oranžna
napis: 8,7; 3 | − | sredina | oranžna
krog: 9,9; 3 | 0,4 | modra
napis: 9,9; 3 | + | sredina | modra
krog: 6,5; 1,3 | 0,4 | modra
napis: 6,5; 1,3 | + | sredina | modra
krog: 7,7; 1,3 | 0,4 | oranžna
napis: 7,7; 1,3 | − | sredina | oranžna
krog: 8,9; 1,3 | 0,4 | modra
napis: 8,9; 1,3 | + | sredina | modra
krog: 10,1; 1,3 | 0,4 | oranžna
napis: 10,1; 1,3 | − | sredina | oranžna
:::
- X is hydrochloric acid, because it contains acid molecules that can donate a proton.
~ Whole molecules mean that the acid has not donated its proton. The strong acid HCl donates a proton from every molecule, so there are no whole molecules in its solution.
+ X is acetic acid, because most of its molecules are whole; Y is hydrochloric acid, because all its molecules have donated a proton.
- Y is acetic acid, because it contains more particles and is therefore more dilute.
~ Both beakers contain the same number of acid units (six). Y has more particles because each molecule has split into two ions: this is a strong acid.
- It is impossible to decide, because the solutions have the same concentration.
~ At the same concentration, the acids differ in the fraction of molecules that donate a proton. This fraction can be seen in the picture.
> There are no whole molecules in Y, only $6$ $\mathrm{H_3O^+}$ ions and $6$ anions: this is the strong hydrochloric acid. In X only $1$ molecule out of $6$ has donated a proton: this is the weak acetic acid. The picture exaggerates the fraction; in reality, at $0.10\,\mathrm{mol/L}$ only $13$ molecules out of $1000$ donate a proton. As there are more $\mathrm{H_3O^+}$ ions in Y, Y has the lower pH.

:::simboli
K_\mathrm{a} | acid dissociation constant | K_\mathrm{a} = \frac{[\mathrm{H_3O^+}] \cdot [\mathrm{A^-}]}{[\mathrm{HA}]} | mol/L | larger $K_\mathrm{a}$, stronger acid
K_\mathrm{b} | base dissociation constant | K_\mathrm{b} = \frac{[\mathrm{NH_4^+}] \cdot [\mathrm{OH^-}]}{[\mathrm{NH_3}]} | mol/L |
\mathrm{p}K_\mathrm{a} | negative logarithm of the acid dissociation constant | \mathrm{p}K_\mathrm{a} = -\log K_\mathrm{a} | – | smaller $\mathrm{p}K_\mathrm{a}$, stronger acid
c | initial amount concentration of the acid or base | | mol/L | square brackets [ ] mean the equilibrium concentration
\mathrm{pH} | pH | \mathrm{pH} = -\log[\mathrm{H_3O^+}] | – |
:::
