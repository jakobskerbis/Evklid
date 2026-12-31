---
izvirnik: d79b30fd783f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Two scenes from a shop.

**At the deli counter.** The assistant weighs a piece of cheese: the balance shows $0.436\,\text{kg}$ and the price is $13.90\,\text{€/kg}$. A calculator would display $6.0604\,\text{€}$, but the receipt says $6.06\,\text{€}$. Nobody expects to pay tenths of a cent.

**Splitting the bill.** A friend says: “Lunch cost about $12\,\text{€}$ and the coffee $1.80\,\text{€}$, so that makes $13.80\,\text{€}$ altogether.” It sounds precise, but it is not. Since you do not know the price of the lunch to the cent, you do not know the total to the cent either. The honest answer is “around $14\,\text{€}$”.

The scenes are different, but the idea is the same: **a result cannot be more precise than the least precise piece of data.**

In the laboratory this happens every day. The balance, the burette and the thermometer give numbers of limited precision, while the calculator displays ten decimal places. A report that says “yield $93.756457\,\%$” tells the reader that the writer does not know what was measured. So let us learn how to record a measurement, how to organise measurements in a table and a graph, and how to build a report that another chemist can repeat.

## Razlaga

**Reading a scale.** Imagine a burette near the end of a titration. The bottom of the meniscus is between the marks for $24.3$ and $24.4\,\text{mL}$, roughly in the middle:

:::risba skica
opis: Close-up of a burette. The upper scale mark is at 24.3 mL and the lower one at 24.4 mL, because the numbers on a burette increase downwards. The liquid surface curves downwards; the bottom of the meniscus is roughly halfway between the marks.
območje: 0; 0 .. 20; 6
lik: 4; 0 -> 4; 3,6 -> 4,5; 3,337 -> 5; 3,15 -> 5,5; 3,038 -> 6; 3 -> 6,5; 3,038 -> 7; 3,15 -> 7,5; 3,337 -> 8; 3,6 -> 8; 0 | modra
črta: 4; 3,6 -> 4,5; 3,337 -> 5; 3,15 -> 5,5; 3,038 -> 6; 3 -> 6,5; 3,038 -> 7; 3,15 -> 7,5; 3,337 -> 8; 3,6 | debelo
črta: 4; 0 -> 4; 6
črta: 8; 0 -> 8; 6
črta: 4; 5 -> 5,5; 5 | debelo
črta: 4; 1 -> 5,5; 1 | debelo
napis: 3,6; 5 | 24.3 mL | levo
napis: 3,6; 1 | 24.4 mL | levo
puščica: 9,6; 2 -> 6,15; 2,9
napis: 9,9; 2 | bottom of the meniscus | desno
:::

You write $24.35\,\text{mL}$. You read the first three digits ($2$, $4$, $3$) from the scale and **estimated** the last one ($5$). Together they are the **significant figures**: all the certain digits plus one estimated digit. The value $24.35\,\text{mL}$ has four significant figures. Writing $24.3500\,\text{mL}$ would be a lie, because it claims that you know the ten-thousandths of a millilitre.

**Which digits count.** The rules are easiest to see in a table:

| recorded value | significant figures | why |
|---|---|---|
| $24.35\,\text{mL}$ | 4 | all non-zero digits count |
| $0.0450\,\text{g}$ | 3 | leading zeros only show the position of the decimal point; the final zero is measured |
| $10.05\,\text{g}$ | 4 | zeros between non-zero digits count |
| $1200\,\text{mL}$ | 2, 3 or 4? | unclear; write $1.20 \cdot 10^3\,\text{mL}$ (3) |

Zeros at the beginning never count, while zeros at the end after the decimal point always do. When zeros at the end of a whole number cause doubt, use **scientific notation** $a \cdot 10^n$: all the digits in $a$ are significant.

:::premisli
You convert a mass of $2.50\,\text{g}$ to milligrams. Is $2500\,\text{mg}$ a good way to write it? Predict before you look.
---
No. From $2500\,\text{mg}$ you cannot see whether the zeros were measured. Converting a unit does not change the precision, so you write $2.50 \cdot 10^3\,\text{mg}$, with three significant figures as before.
:::

**Absolute and relative uncertainty.** We write a measurement as $x \pm \Delta x$. The **absolute uncertainty** $\Delta x > 0$ has the unit of the measurement. The **relative uncertainty** is $\dfrac{\Delta x}{|x|}$ and has no unit; it is often given as a percentage. If no uncertainty is stated, the convention is that the last recorded digit is uncertain by at most one unit. We round the uncertainty to one (at most two) significant figures and the result to the same decimal place: $(2.5408 \pm 0.0002)\,\text{g}$, not $(2.54 \pm 0.0002)\,\text{g}$.

**Calculating with measurements.** Two rules that even a shop till knows:

- **Multiplication and division:** the result has as many *significant figures* as the value with the fewest significant figures. Cheese: $0.436$ (3) times $13.90$ (4) gives $6.06$ (3).
- **Addition and subtraction:** the result has as many *decimal places* as the value with the fewest decimal places. Lunch $12$ (0 decimal places) plus coffee $1.80$ (2 decimal places) gives $14$ (0 decimal places).

In a calculation with several steps, keep one or two extra digits in the intermediate results and **round only at the end**. Otherwise the rounding errors add up.

:::premisli
Why do we count decimal places when adding, but significant figures when multiplying?
---
When adding, the absolute uncertainties add up (e.g. $\pm 0.5\,\text{€}$), and these are tied to the position of the last digit. When multiplying, the relative uncertainties (in per cent) add up, and these depend on how many digits the value has.
:::

**Deriving the rules.** Let $x \pm \Delta x$ and $y \pm \Delta y$ be measurements with positive values and small uncertainties.

- *Sum and difference.* The true value of $x + y$ lies between $(x - \Delta x) + (y - \Delta y)$ and $(x + \Delta x) + (y + \Delta y)$. The true value of $x - y$ lies between $(x - \Delta x) - (y + \Delta y)$ and $(x + \Delta x) - (y - \Delta y)$. In both cases $\Delta(x \pm y) = \Delta x + \Delta y$. It is the absolute uncertainties that add up, and these are tied to the decimal place; so the value with the fewest decimal places decides.
- *Product.* $(x + \Delta x)(y + \Delta y) = xy + x\Delta y + y\Delta x + \Delta x\Delta y$. The term $\Delta x\Delta y$ is negligibly small, so $\Delta(xy) \approx x\Delta y + y\Delta x$, that is, $\dfrac{\Delta(xy)}{xy} \approx \dfrac{\Delta x}{x} + \dfrac{\Delta y}{y}$.
- *Quotient.* The largest value is $\dfrac{x + \Delta x}{y - \Delta y} = \dfrac{x}{y}\Big(1 + \dfrac{\Delta x}{x}\Big)\dfrac{1}{1 - \Delta y/y}$. Since $\dfrac{1}{1 - u} \approx 1 + u$ for small $u$ and we neglect the product $\dfrac{\Delta x}{x} \cdot \dfrac{\Delta y}{y}$, this is $\approx \dfrac{x}{y}\Big(1 + \dfrac{\Delta x}{x} + \dfrac{\Delta y}{y}\Big)$. Here too, the relative uncertainties add up.

The relative uncertainty determines the number of significant figures, so in multiplication and division the value with the fewest significant figures decides. For random independent errors the probable uncertainty is smaller: instead of the sum we take $\sqrt{\Delta x^2 + \Delta y^2}$ (for a product, the same with relative uncertainties). The two digit rules are a quick estimate; an uncertainty calculation gives the precise statement.

**Table.** First collect the measurements in a table. An example from a practical on solubility:

| $t$ / °C | $m(\text{KNO}_3)$ / g per $100\,\text{g}$ of water |
|---|---|
| 20 | 31.6 |
| 30 | 45.8 |
| 40 | 63.9 |
| 50 | 85.5 |

Rules: a table has a number and a title **above** it (“Table 1: Solubility of KNO$_3$ in water”). The column heading contains the quantity and its unit, separated by a slash ($t$ / °C), so that the cells contain only numbers. Each number has as many digits as the measurement gave.

**Graph.** From the table you draw a graph: the independent variable (the temperature you set) goes on the horizontal axis and the dependent one (the mass you measured) on the vertical axis. A good graph has axes labelled with a quantity and a unit ($t$ / °C, $m$ / g) and a scale that fills most of the area. The measurements are separate points (crosses or circles). Through them you draw a **smooth curve or a straight line of best fit**, not a broken line from point to point. The number and title of the figure go **below** it.

**Structure of the report.** The report must allow another chemist to repeat the experiment and check your conclusions. The usual sections:

1. **Title, author, date.**
2. **Aim:** one or two sentences on what you wanted to find out or prepare.
3. **Theory:** short, only the reactions and equations you need.
4. **Chemicals and apparatus:** with concentrations and accuracy classes.
5. **Procedure:** in the past tense, what actually happened (“The solution was heated to boiling”), not the instructions from the lab manual.
6. **Results:** tables, graphs, one example of each calculation, final results with units and the correct number of figures.
7. **Discussion:** explanation of the results, comparison with what was expected, sources of error.
8. **Conclusion** and **references.**

The results say *what* you obtained; the discussion says *why* it is so.

## Rešeni primeri

### Example 1: counting significant figures

A laboratory notebook contains the following: $0.0450\,\text{g}$ (analytical balance), $25.00\,\text{mL}$ (volumetric pipette), $1.020 \cdot 10^3\,\text{g}$ (top-pan balance for rough weighing) and $0.005\,\text{mol}$. How many significant figures does each value have?

**Podatki:** $0.0450\,\text{g}$; $25.00\,\text{mL}$; $1.020 \cdot 10^3\,\text{g}$; $0.005\,\text{mol}$
**Iščemo:** the number of significant figures in each value

:::formula
Leading zeros do not count; zeros between digits and zeros at the end after the decimal point do; in $a \cdot 10^n$ all the digits of $a$ count.
:::

**Rešitev:**

1. $0.0450$: the leading zeros do not count, which leaves $4$, $5$, $0$, so 3 significant figures.
2. $25.00$: the zeros after the decimal point are measured (the pipette is accurate to $0.01\,\text{mL}$), so 4.
3. $1.020 \cdot 10^3$: we count $1$, $0$, $2$, $0$, so 4.
4. $0.005$: only $5$, so 1 significant figure.
5. Answer: the values have 3, 4, 4 and 1 significant figures respectively.

### Example 2: walnuts on the balance

You weigh some walnuts in a shop. The balance shows $0.38\,\text{kg}$ (it displays to the nearest $10\,\text{g}$) and the price is $24.90\,\text{€/kg}$. How much do the walnuts cost, written with the correct number of significant figures? What is the uncertainty of the amount if the balance can be off by $5\,\text{g}$?

**Podatki:** $m = 0.38\,\text{kg}$ (2 significant figures), price $p = 24.90\,\text{€/kg}$ (4), uncertainty of the mass $\pm 0.005\,\text{kg}$
**Iščemo:** the amount $Z$ and its uncertainty

:::formula
$Z = m \cdot p$; when multiplying, as many significant figures as the least precise value.
:::

**Rešitev:**

1. Calculator: $0.38 \cdot 24.90 = 9.462$.
2. The mass has the fewest significant figures (2), so we round to 2: $Z \approx 9.5\,\text{€}$.
3. Uncertainty: $0.005 \cdot 24.90 = 0.1245$, so about $\pm 0.12\,\text{€}$. This confirms that the hundredths of a euro really are uncertain.
4. Answer: the walnuts cost about $9.5\,\text{€}$. The till will charge $9.46\,\text{€}$, because it simply calculates with the displayed mass; the scientifically honest value, however, is $9.5\,\text{€}$.

### Example 3: yield of a synthesis

In the synthesis of a salt you weigh an empty beaker on an analytical balance: $52.3418\,\text{g}$. The beaker with the dry crystals weighs $54.8826\,\text{g}$. The theoretical yield, calculated from the mass of the reactant, is $(2.71 \pm 0.01)\,\text{g}$, and each balance reading has an uncertainty of $0.0001\,\text{g}$. What is the percentage yield, what is its uncertainty and how do you write it in the report?

**Podatki:** $m_\text{beaker} = 52.3418\,\text{g}$, $m_\text{beaker + crystals} = 54.8826\,\text{g}$, $m_\text{theor} = (2.71 \pm 0.01)\,\text{g}$, uncertainty of a reading $0.0001\,\text{g}$
**Iščemo:** the yield $\eta$ and its uncertainty $\Delta\eta$

:::formula
$m = m_\text{beaker + crystals} - m_\text{beaker}$, then $\eta = \dfrac{m}{m_\text{theor}} \cdot 100\,\%$; $\dfrac{\Delta\eta}{\eta} \approx \dfrac{\Delta m}{m} + \dfrac{\Delta m_\text{theor}}{m_\text{theor}}$
:::

**Rešitev:**

1. Subtraction (we count decimal places, both have 4): $54.8826 - 52.3418 = 2.5408$, so $m = 2.5408\,\text{g}$ with five significant figures.
2. Division (we count significant figures): $\eta = \dfrac{2.5408\,\text{g}}{2.71\,\text{g}} \cdot 100\,\% \approx 93.756\,\%$.
3. $2.71$ has the fewest significant figures (3), so we round to 3: $\eta \approx 93.8\,\%$.
4. Uncertainty of the mass: it is the difference of two readings, so $\Delta m = 2 \cdot 0.0001 = 0.0002\,\text{g}$; relative $\dfrac{0.0002}{2.5408} \approx 0.008\,\%$.
5. Relative uncertainty of the theoretical mass: $\dfrac{0.01}{2.71} \approx 0.37\,\%$. For a quotient the relative uncertainties add up: $0.008\,\% + 0.37\,\% \approx 0.38\,\%$.
6. $\Delta\eta \approx 0.0038 \cdot 93.76\,\% \approx 0.4\,\%$. The uncertainty of the theoretical mass dominates; more precise weighing would not improve the result.
7. Answer: in the results you write $\eta = (93.8 \pm 0.4)\,\%$, which confirms the value with three significant figures. In the discussion you explain why it is not $100\,\%$ (e.g. some of the salt remained in the mother liquor).

### Example 4: your turn – standard NaCl solution

For a standard solution you weigh out $0.5843\,\text{g}$ of NaCl ($M = 58.44\,\text{g/mol}$) and make it up to $100.0\,\text{mL}$ in a volumetric flask. What is the amount concentration?

**Podatki:** $m = 0.5843\,\text{g}$, $M = 58.44\,\text{g/mol}$, $V = 100.0\,\text{mL} = 0.1000\,\text{L}$
**Iščemo:** the concentration $c$ with the correct number of significant figures

:::formula
$n = \dfrac{m}{M}$, $c = \dfrac{n}{V}$
:::

**Rešitev:**

1. All three values have 4 significant figures, so the result will have 4 as well.
2. Intermediate result: $n = \dfrac{0.5843\,\text{g}}{58.44\,\text{g/mol}} \approx 0.0099983\,\text{mol}$ (unrounded, with a guard digit).
3. Calculate $c$ and round it yourself, then check:

:::premisli
What is $c = \dfrac{0.0099983\,\text{mol}}{0.1000\,\text{L}}$ to four significant figures?
---
$c \approx 0.09998\,\text{mol/L}$, that is, $9.998 \cdot 10^{-2}\,\text{mol/L}$. Writing $0.1\,\text{mol/L}$ would throw away three measured digits.
:::

## Pogoste napake

- **Copying the calculator.** “$c = 0.0999828884\,\text{mol/L}$” is wrong, because it claims a precision that neither the balance nor the volumetric flask provides. Round according to the rules and keep one estimated digit.
- **Counting significant figures when adding.** If you round $12.0 + 0.346$ to 3 significant figures, you get $12.3$ and are lucky; but for $102.0 + 0.346$ you get $102$ and throw away a measured tenth. When adding, the position of the last reliable decimal place decides: $102.0 + 0.346 \approx 102.3$.
- **Counting leading zeros.** $0.0215\,\text{L}$ does not have 5 significant figures, but 3. Leading zeros only shift the decimal point, as you can see from $21.5\,\text{mL}$.
- **Changing the precision when converting a unit.** $2.50\,\text{g} = 2500\,\text{mg}$ loses the information that the zero was measured. Use $2.50 \cdot 10^3\,\text{mg}$.
- **Explanation among the results.** The sentence “the yield is low because we lost product during filtration” does not belong in the results but in the discussion. Results are numbers; the discussion is the explanation.

## Povzetek

- Significant figures are all the certain digits plus one estimated digit. Leading zeros do not count, zeros at the end after the decimal point do; when in doubt, use scientific notation.
- Multiplication and division: as many significant figures as the least precise value. Addition and subtraction: as many decimal places as the least precise value.
- Round only at the end; keep a guard digit in the intermediate results.
- Table: number and title above it, quantity / unit in the heading. Graph: axes with a label and a unit, points and a smooth curve of best fit, title below the figure.
- Report: aim, theory, chemicals and apparatus, procedure in the past tense, results, discussion, conclusion, references.

## Za izpit

You must be able to state:

- the definition of significant figures and the rules for zeros, and why scientific notation removes doubt;
- the definition of absolute and relative uncertainty and the rule for writing $x \pm \Delta x$;
- the derivation of $\Delta(x \pm y) = \Delta x + \Delta y$ and $\dfrac{\Delta(xy)}{xy} \approx \dfrac{\Delta x}{x} + \dfrac{\Delta y}{y}$ (the same for a quotient), and why the digit rules follow from them;
- the rules for a table and a graph and the structure of a report; what belongs in the results and what in the discussion.

### Task 1

You standardise a NaOH solution with potassium hydrogen phthalate (KHP, $M = 204.22\,\text{g/mol}$), which reacts with NaOH in the ratio $1 : 1$. You weigh the KHP by difference: the weighing bottle reads $15.4382\,\text{g}$ before tipping and $14.9278\,\text{g}$ after tipping (each reading $\pm 0.0001\,\text{g}$). The burette shows $0.20\,\text{mL}$ at the start and $24.55\,\text{mL}$ when the indicator changes colour (each reading $\pm 0.02\,\text{mL}$). Calculate the concentration of NaOH and write it with its uncertainty; neglect the uncertainty of the molar mass.

**Rešitev:**

1. Mass of KHP: $15.4382 - 14.9278 = 0.5104\,\text{g}$, uncertainty $2 \cdot 0.0001 = 0.0002\,\text{g}$.
2. Volume: $24.55 - 0.20 = 24.35\,\text{mL}$, uncertainty $2 \cdot 0.02 = 0.04\,\text{mL}$.
3. Amount of substance: $n = \dfrac{0.5104\,\text{g}}{204.22\,\text{g/mol}} \approx 2.4993 \cdot 10^{-3}\,\text{mol}$ (with a guard digit); the amount of NaOH is the same.
4. Concentration: $c = \dfrac{2.4993 \cdot 10^{-3}\,\text{mol}}{0.02435\,\text{L}} \approx 0.10264\,\text{mol/L}$.
5. Relative uncertainties: $\dfrac{0.0002}{0.5104} \approx 0.039\,\%$ and $\dfrac{0.04}{24.35} \approx 0.164\,\%$; sum $\approx 0.20\,\%$.
6. $\Delta c \approx 0.0020 \cdot 0.10264 \approx 0.0002\,\text{mol/L}$; we round the result to the same decimal place.
7. Answer: $c(\text{NaOH}) = (0.1026 \pm 0.0002)\,\text{mol/L}$. The uncertainty is determined mainly by the burette.

### Task 2

Let $x \pm \Delta x$ and $y \pm \Delta y$ be measurements with positive values and small uncertainties. (a) Derive the maximum absolute uncertainty of the difference $x - y$ and the relative uncertainty of the quotient $x/y$. (b) An empty beaker weighs $52.31\,\text{g}$ and with crystals $52.36\,\text{g}$ (each reading $\pm 0.01\,\text{g}$). Justify whether the mass of the crystals has four significant figures like the measurements, and calculate its relative uncertainty.

**Rešitev:**

1. The difference is largest for $(x + \Delta x) - (y - \Delta y)$ and smallest for $(x - \Delta x) - (y + \Delta y)$, so $\Delta(x - y) = \Delta x + \Delta y$.
2. The quotient is largest for $\dfrac{x + \Delta x}{y - \Delta y} = \dfrac{x}{y}\Big(1 + \dfrac{\Delta x}{x}\Big)\dfrac{1}{1 - \Delta y/y}$.
3. For small $u$ we have $\dfrac{1}{1 - u} \approx 1 + u$; we neglect the product $\dfrac{\Delta x}{x} \cdot \dfrac{\Delta y}{y}$. So $\dfrac{\Delta(x/y)}{x/y} \approx \dfrac{\Delta x}{x} + \dfrac{\Delta y}{y}$.
4. (b) $m = 52.36 - 52.31 = 0.05\,\text{g}$, $\Delta m = 0.01 + 0.01 = 0.02\,\text{g}$.
5. Relative uncertainty: $\dfrac{0.02}{0.05} = 0.4 = 40\,\%$.
6. Answer: no. Subtraction preserves decimal places, not significant figures, so $m = (0.05 \pm 0.02)\,\text{g}$ has only one significant figure and an uncertainty of $40\,\%$. Such a small difference must be weighed on an analytical balance.

## Drugače: Z analogijo

The result of a calculation is like a chain: it is only as strong as its **weakest link**. If you multiply a value with four reliable digits by one with two, the chain holds only two. The extra digits on the calculator are like gold links attached to a rusty one: they do not make the chain stronger, it only looks more expensive.

Addition is more like measuring a length with two rulers. If one ruler shows millimetres and the other only centimetres, the total length is not known to the millimetre. The coarsest scale decides.

## Drugače: Uporaba v stroki

- **Laboratory notebook.** Under good laboratory practice (GLP) you record every piece of data immediately, with the date and your signature. You cross out a mistake with a single line so that it stays legible, and you never erase it; the report must be traceable to the raw data.
- **Measurement uncertainty.** Laboratories accredited to the ISO/IEC 17025 standard must evaluate the measurement uncertainty and state it when it affects the validity of the result or when the customer requires it, for example $c = (0.1026 \pm 0.0002)\,\text{mol/L}$ as in Task 1.
- **Comparison with a specification.** In pharmaceutical quality control you first round the result to as many decimal places as the limit has, and only then compare it with the limit. With a limit of “at least $98.5\,\%$”, you round a content of $98.46\,\%$ to $98.5\,\%$, so the batch complies; writing it with more digits would lead to the wrong decision.
- **Publication.** Scientific journals require graphs with a label and a unit on the axes and with the uncertainty of the points shown (error bars).

## Preveri se

? A colleague writes in a report: “We attribute the lower yield to the loss of crystals during transfer to the filter paper.” Which section does this sentence belong in?
- Results
~ Results are measured and calculated values; explaining the causes belongs elsewhere.
- Procedure
~ The procedure describes what you did, not why the result is what it is.
+ Discussion
- Aim
~ The aim says what you wanted to find out before the experiment, not the explanation after it.
> The discussion explains the results and states the sources of error.

? Order the values by the number of significant figures from fewest to most: A $0.050\,\text{g}$, B $5.00 \cdot 10^2\,\text{g}$, C $50.05\,\text{g}$.
+ A, B, C
- C, B, A
~ This is the reverse order, from most to fewest: C has 4, B 3, A only 2.
- A, C, B
~ C has 4 significant figures (the zeros between the fives count), while B has 3.
- B, A, C
~ B has 3 significant figures (all those in $5.00$), while A has only 2.
> A has 2 ($5$ and the final $0$), B has 3, C has 4.

? What happens if, in a three-step calculation, you round every intermediate result to its significant figures as you go?
- Nothing, the result is always the same.
~ Not necessarily: each rounding adds a small error, and these can add up.
+ The final result may differ from the correct one in the last digit, because the rounding errors add up.
- The result is more precise, because you calculate with fewer digits.
~ Fewer digits do not mean greater precision; you throw away information that you had.
> Keep a guard digit in the intermediate results and round only the final result.

? You add $0.346\,\text{mL}$ of solution (micropipette) to a flask containing $25.0\,\text{mL}$ of water. How do you write the total volume?
- $25.346\,\text{mL}$
~ This is copied from the calculator; the first volume is known only to a tenth of a millilitre.
+ $25.3\,\text{mL}$
- $25\,\text{mL}$
~ You rounded too much: $25.0$ has one decimal place, so the sum keeps one too.
> Addition: the fewest decimal places decide. $25.0 + 0.346 = 25.346 \approx 25.3\,\text{mL}$.

? In a titration you use $21.5\,\text{mL}$ of NaOH solution with $c = 0.1000\,\text{mol/L}$. What is the amount of NaOH?
- $2.150 \cdot 10^{-3}\,\text{mol}$
~ Only the concentration has four significant figures; the volume has three, so the result has only three as well.
- $2.15\,\text{mol}$
~ You did not convert millilitres to litres: $21.5\,\text{mL} = 0.0215\,\text{L}$.
+ $2.15 \cdot 10^{-3}\,\text{mol}$
- $2 \cdot 10^{-3}\,\text{mol}$
~ Leading zeros do not count; $0.0215$ has 3 significant figures, not one.
> $n = c \cdot V = 0.1000\,\text{mol/L} \cdot 0.0215\,\text{L} = 2.15 \cdot 10^{-3}\,\text{mol}$, with three significant figures, like the volume.

:::simboli
a | the number in front of the power in scientific notation | | – | 1 ≤ a < 10; all its digits are significant
n | amount of substance | n = \dfrac{m}{M} | mol | in the notation a · 10ⁿ an integer exponent
Z | amount of money | Z = m \cdot p | € |
m | mass | | g | in the example with the price, in kg
p | price per kilogram | | €/kg |
m_\text{beaker + crystals} | mass of the beaker with crystals | | g |
m_\text{beaker} | mass of the empty beaker | | g |
\eta | yield | \eta = \dfrac{m}{m_\text{theor}} \cdot 100\,\% | \% |
m_\text{theor} | theoretical mass of the product | | g |
x | measured value | | unit of measurement | also y
\Delta x | absolute uncertainty of the measurement x | | unit of measurement | the relative uncertainty is Δx/x
\Delta\eta | uncertainty of the yield | | \% |
M | molar mass | | g/mol |
c | amount concentration | c = \dfrac{n}{V} | mol/L |
V | volume of the solution | | L |
:::
