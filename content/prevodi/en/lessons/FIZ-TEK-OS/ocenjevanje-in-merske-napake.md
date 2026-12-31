---
izvirnik: 37869be5db37
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

“I measured the board five times and the calculator worked out the mean, $84.26\,\mathrm{cm}$. So the board is exactly that long, to a hundredth of a centimetre,” Jan boasts in his technology class. His carpenter's rule has divisions of one millimetre.

A joiner in her workshop would smile at him. A rule that shows millimetres cannot measure a hundredth of a centimetre, which is a tenth of a millimetre, no matter how many decimals the calculator displays. Every measurement has an error, and if you know how large it is, you also know whether the shelf will fit into the alcove. Problems with an estimate, a reading and an error are common in competitions, because they check whether you understand the numbers, not just whether you can type them in. At the end you will be able to show Jan how to write down a result honestly.

## Razlaga

The order is the same as in the workshop: first you estimate, then you measure, and finally you say how far you trust the measurement. After each step there is a quick test with the answer in brackets.

**1. The estimate.** Before you buy screws for a wooden fence, you do not need an exact number but a good **estimate**: an approximate value obtained with rounded data and a simple calculation. The fence is about $20\,\mathrm{m}$ long, there are $2$ boards per metre, and each needs $4$ screws. That is about $20 \cdot 2 \cdot 4 = 160$ screws, so you buy a pack of $200$ screws. Strategy: break the problem into steps that you can estimate, use round numbers and give the result to one or two digits.

**Hiter test.** A pack of $500$ sheets of paper is $5\,\mathrm{cm}$ thick. How thick is one sheet? *(About $\dfrac{50\,\mathrm{mm}}{500} = 0.1\,\mathrm{mm}$.)*

**2. The reading.** When you measure with a ruler, you **read off** the number on the scale. The smallest distance between two marks is the **smallest division** of the instrument. In the picture below, the screw starts at zero and its tip reaches the mark $3.4\,\mathrm{cm}$.

:::risba premica
opis: A ruler from 0 to 5 cm with millimetre divisions. The screw extends from 0 to 3.4 cm.
od: 0
do: 5
korak: 0,1
oznake: 1
interval: 0 .. 3,4 | screw
:::

The reading is reliable only to one division. That is why we write $l = (3.4 \pm 0.1)\,\mathrm{cm}$: the length is somewhere between $3.3$ and $3.5\,\mathrm{cm}$. When reading, look at the scale at right angles, otherwise **parallax** (the apparent shift when you look from the side) can put you wrong by a whole division. Also check that the object really starts at zero.

**Hiter test.** A builder's rule has divisions of $1\,\mathrm{cm}$, a carpenter's rule of $1\,\mathrm{mm}$. Which one gives a smaller reading error? *(The carpenter's rule, ten times smaller.)*

**3. Several measurements and the mean.** You measure a shelf for an alcove three times and get $60.2\,\mathrm{cm}$, $60.5\,\mathrm{cm}$ and $60.2\,\mathrm{cm}$. The measurements differ because you place the rule slightly differently each time. The best approximation of the true value is the **mean** (symbol $\bar{x}$, read “x bar”): we divide the sum of all $n$ measurements by their number.

$$\bar{x} = \frac{x_1 + x_2 + \dots + x_n}{n}$$

For the shelf: $\bar{x} = \dfrac{60.2 + 60.5 + 60.2}{3}\,\mathrm{cm} = 60.3\,\mathrm{cm}$.

**Hiter test.** Does the mean have to be equal to one of the measurements? *(No. Here no measurement is $60.3\,\mathrm{cm}$.)*

**4. Deviation and absolute error.** Each measurement $x_i$ differs from the mean by the **deviation** $|x_i - \bar{x}|$, which we always count as positive. For the shelf the deviations are $0.1\,\mathrm{cm}$, $0.2\,\mathrm{cm}$ and $0.1\,\mathrm{cm}$. The largest of them is the **absolute error** $\Delta x$, here $\Delta x = 0.2\,\mathrm{cm}$. It tells you by how much the true value can differ from the mean, upwards or downwards. In graphs of motion $\Delta$ meant a change; here $\Delta x$ means the error of the measurement.

:::premisli
Jan measures the same shelf three times with a builder's rule that has divisions of $1\,\mathrm{cm}$, and reads $60\,\mathrm{cm}$ each time. All the deviations are zero. Is his measurement free of error?
---
No. The measurements are the same only because the instrument is too coarse to show the differences. When all the measurements are the same, we take the smallest division as the absolute error: $l = (60 \pm 1)\,\mathrm{cm}$.
:::

**5. The result and the relative error.** We write the result as $x = \bar{x} \pm \Delta x$, for the shelf $l = (60.3 \pm 0.2)\,\mathrm{cm}$. Is an error of $0.2\,\mathrm{cm}$ large? That depends on what you are measuring. That is why we also calculate the **relative error** $\delta$, which compares the error with the measured value:

$$\delta = \frac{\Delta x}{\bar{x}}$$

For the shelf $\delta = \dfrac{0.2\,\mathrm{cm}}{60.3\,\mathrm{cm}} \approx 0.0033 = 0.33\,\%$. A smaller relative error means a better measurement.

:::premisli
With the same carpenter's rule (error $1\,\mathrm{mm}$) you measure the thickness of a board, $2\,\mathrm{cm}$, and its length, $2\,\mathrm{m}$. Which measurement is better, and how many times?
---
The length. For the thickness $\delta = \dfrac{1\,\mathrm{mm}}{20\,\mathrm{mm}} = 5\,\%$, for the length $\delta = \dfrac{1\,\mathrm{mm}}{2000\,\mathrm{mm}} = 0.05\,\%$. The same absolute error matters a hundred times less for a quantity that is a hundred times larger.
:::

**6. How many decimals.** Round the absolute error to the first digit that is not zero (for example $0.16 \to 0.2$ or $0.013 \to 0.01$), and the mean to the same decimal place as the error. Decimals after this place are made up: the calculator does not know how good your rule is.

**Hiter test.** How do you write the result if $\bar{x} = 12.5333\,\mathrm{cm}$ and $\Delta x = 0.13\,\mathrm{cm}$? *($(12.5 \pm 0.1)\,\mathrm{cm}$.)*

## Rešeni primeri

### Example 1: Jan's board

Jan measured the board five times: $84.2\,\mathrm{cm}$, $84.4\,\mathrm{cm}$, $84.3\,\mathrm{cm}$, $84.1\,\mathrm{cm}$, $84.3\,\mathrm{cm}$. Write down the result with the absolute error and calculate the relative error.

**Podatki:** $x_1 = 84.2\,\mathrm{cm}$; $x_2 = 84.4\,\mathrm{cm}$; $x_3 = 84.3\,\mathrm{cm}$; $x_4 = 84.1\,\mathrm{cm}$; $x_5 = 84.3\,\mathrm{cm}$; $n = 5$
**Iščemo:** the result $\bar{x} \pm \Delta x$ and the relative error $\delta$

:::formula
$\bar{x} = \dfrac{x_1 + x_2 + \dots + x_n}{n}$; $\Delta x$ is the largest deviation $|x_i - \bar{x}|$; $\delta = \dfrac{\Delta x}{\bar{x}}$
:::

**Rešitev:**

1. Sum: $84.2 + 84.4 + 84.3 + 84.1 + 84.3 = 421.3$, so $\bar{x} = \dfrac{421.3\,\mathrm{cm}}{5} = 84.26\,\mathrm{cm}$.
2. Deviations from the mean: $0.06$, $0.14$, $0.04$, $0.16$, $0.04$ (in cm).
3. The largest is $0.16\,\mathrm{cm}$, rounded to one digit $\Delta x = 0.2\,\mathrm{cm}$.
4. We round the mean to tenths, because the error is in tenths: $84.3\,\mathrm{cm}$.
5. Relative error: $\delta = \dfrac{0.2\,\mathrm{cm}}{84.3\,\mathrm{cm}} \approx 0.24\,\%$.
6. Answer: the board is $(84.3 \pm 0.2)\,\mathrm{cm}$ long, and the relative error is about $0.2\,\%$. Jan's $84.26\,\mathrm{cm}$ is written too precisely: even the tenths are uncertain.

### Example 2: the thickness of veneer (the stack strategy)

A veneer is a thin sheet of wood. A single one is too thin to measure with a rule. So you put $25$ identical sheets in a stack and measure its height: $15\,\mathrm{mm}$, with an error of $1\,\mathrm{mm}$. How thick is one sheet, and with what error?

**Podatki:** number of sheets $N = 25$; height of the stack $D = 15\,\mathrm{mm}$; error $\Delta D = 1\,\mathrm{mm}$
**Iščemo:** the thickness of one sheet $d$, its error $\Delta d$ and the relative error $\delta$

:::formula
$d = \dfrac{D}{N}$ and $\Delta d = \dfrac{\Delta D}{N}$; the relative error $\delta = \dfrac{\Delta D}{D}$ stays the same
:::

**Rešitev:**

1. Thickness of one sheet: $d = \dfrac{15\,\mathrm{mm}}{25} = 0.6\,\mathrm{mm}$.
2. The error of the stack is shared among all the sheets: $\Delta d = \dfrac{1\,\mathrm{mm}}{25} = 0.04\,\mathrm{mm}$.
3. Relative error: $\delta = \dfrac{1\,\mathrm{mm}}{15\,\mathrm{mm}} \approx 6.7\,\%$.
4. Comparison: a single sheet measured with the rule would give $0.6\,\mathrm{mm}$ with an error of $1\,\mathrm{mm}$; the error would be larger than the measured value.
5. Answer: one sheet is $(0.60 \pm 0.04)\,\mathrm{mm}$ thick. Measuring several identical objects at once reduces the absolute error per object.

### Example 3: a picture frame (two steps)

For a picture frame you measured the sides $a = (30.0 \pm 0.1)\,\mathrm{cm}$ and $b = (40.0 \pm 0.1)\,\mathrm{cm}$. How much moulding do you need for the perimeter, and is a moulding $1.40\,\mathrm{m}$ long certainly enough? Then also calculate the area of the glass with its error.

**Podatki:** $a = 30.0\,\mathrm{cm}$, $\Delta a = 0.1\,\mathrm{cm}$; $b = 40.0\,\mathrm{cm}$, $\Delta b = 0.1\,\mathrm{cm}$; moulding $140\,\mathrm{cm}$
**Iščemo:** the perimeter $o$ with its error, whether the moulding is enough, the area $S$ with its error

:::formula
$o = 2(a + b)$ and $S = a \cdot b$; you get the error by calculating with the smallest and with the largest sides
:::

**Rešitev:**

1. Perimeter: $o = 2 \cdot (30.0 + 40.0)\,\mathrm{cm} = 140.0\,\mathrm{cm}$.
2. The smallest possible perimeter: $2 \cdot (29.9 + 39.9)\,\mathrm{cm} = 139.6\,\mathrm{cm}$; the largest: $2 \cdot (30.1 + 40.1)\,\mathrm{cm} = 140.4\,\mathrm{cm}$. So $o = (140.0 \pm 0.4)\,\mathrm{cm}$: the errors of all four sides add up.
3. The moulding of $140\,\mathrm{cm}$ may not be enough, since the perimeter can be up to $140.4\,\mathrm{cm}$. It is safer to buy a longer one.
4. Area of the glass: $S = 30.0\,\mathrm{cm} \cdot 40.0\,\mathrm{cm} = 1200\,\mathrm{cm^2}$.
5. Calculate the smallest and the largest area yourself, then write down $S$ with its error:

:::premisli
What are the smallest and the largest area, and how do you write the result?
---
The smallest: $29.9 \cdot 39.9 = 1193.01\,\mathrm{cm^2}$; the largest: $30.1 \cdot 40.1 = 1207.01\,\mathrm{cm^2}$. Both are about $7\,\mathrm{cm^2}$ away from $1200\,\mathrm{cm^2}$, so $S = (1200 \pm 7)\,\mathrm{cm^2}$. The relative error is $\dfrac{7}{1200} \approx 0.58\,\%$.
:::

## Pogoste napake

- **More decimals mean a more precise result.** A calculator displays as many digits as it has room for, not as many as the rule measured. The precision is determined by the error: round the mean to its decimal place.
- **The error is the difference between the largest and the smallest measurement.** That is the range, which is larger than the largest deviation from the mean (at most twice as large). The absolute error is the largest deviation **from the mean**.
- **The deviations add up to the error.** The sum of the deviations generally grows with new measurements, even though the measurement is not worse. Take only the largest deviation.
- **Equal measurements have no error.** They only mean that the instrument is too coarse. In that case the error is the smallest division.
- **The same absolute error means an equally good measurement.** A millimetre is a lot for the thickness of a board, but almost nothing for the length of a room. Compare measurements using the relative error.

## Povzetek

- Estimate: break the problem into steps, use round figures, give the result to one or two digits.
- A reading is precise to the smallest division of the instrument; look at the scale at right angles and start at zero.
- The mean $\bar{x}$ is the sum of the measurements divided by their number $n$.
- The absolute error $\Delta x$ is the largest deviation of a measurement from the mean; if all the measurements are the same, it is the smallest division.
- Result: $x = \bar{x} \pm \Delta x$, the error to one digit, the mean to the same decimal place. Relative error $\delta = \dfrac{\Delta x}{\bar{x}}$.
- Strategies: a stack of several identical objects reduces the error per object; you estimate the error of a sum or product with the smallest and the largest values.

## Drugače: Na sliki

Draw Jan's five measurements of the board as dots on a number line. Two measurements are the same, $84.3\,\mathrm{cm}$, so there is the label “2×” next to this dot. The thick band on the line goes from $\bar{x} - \Delta x = 84.10\,\mathrm{cm}$ to $\bar{x} + \Delta x = 84.42\,\mathrm{cm}$ (with the error $0.16\,\mathrm{cm}$ before rounding) and covers all the dots.

:::risba premica
opis: Number line from 84.0 to 84.5 cm. The dots are at 84.1, 84.2, 84.3 (two measurements) and 84.4. The mean is 84.26. The band from 84.10 to 84.42 covers all the dots.
od: 84
do: 84,5
korak: 0,1
oznake: 0,1
interval: 84,1 .. 84,42 | | zelena
točka: 84,1
točka: 84,2
točka: 84,3 | 2×
točka: 84,4
:::

In the picture you see three things at once. The mean $84.26\,\mathrm{cm}$ lies in the middle of the band, in the middle of the cloud of dots. The error is the distance from the mean to the furthest dot, here to $84.1\,\mathrm{cm}$. A narrower band means that the measurements are closer together.

In the simulation “Measurements and measurement error” below, measure the pencil ten times with the ruler with centimetres, then ten times with the ruler with millimetres. Notice how the band gets narrower and how many times smaller the relative error becomes.

## Drugače: Bolj natančno

**Random and systematic errors.** Everything so far has been **random** errors: the measurements are scattered on both sides of the true value, and the mean partly evens them out. A **systematic** error shifts all the measurements in the same direction, for example a worn end of the rule that is missing $2\,\mathrm{mm}$. The mean does not remove such an error; you find it only if you compare the instrument with another one or with a known length.

**The error of a sum and a difference.** For a sum or difference of two measured lengths, the **absolute** errors add up. If you cut a piece of $(30.0 \pm 0.1)\,\mathrm{cm}$ off a moulding of $(100.0 \pm 0.1)\,\mathrm{cm}$, $(70.0 \pm 0.2)\,\mathrm{cm}$ is left. When you subtract the lengths, the errors are not subtracted.

**The error of a product.** For a product, the **relative** errors add up approximately. In Example 3 this is $\dfrac{0.1}{30} + \dfrac{0.1}{40} \approx 0.33\,\% + 0.25\,\% = 0.58\,\%$, the same as from the smallest and the largest area.

**Why more measurements help.** The largest deviation does not necessarily get smaller with more measurements, but the mean becomes more reliable, because the random deviations on both sides even out more and more. In secondary school you will learn about the standard deviation for this.

## Preveri se

? A classmate has measured a shelf five times and asks what the absolute error is. Which answer do you give her?
- It is the difference between the largest and the smallest measurement.
~ That is the range. It measures the distance between the two extreme measurements, whereas the error is the distance from the mean to the furthest measurement.
+ It is the largest deviation of a single measurement from the mean.
- It is the sum of all the deviations from the mean.
~ The sum would generally grow with additional measurements, even though the measurements are not worse. Only the largest deviation counts.
- It is always equal to the smallest division of the instrument.
~ We take the smallest division only when all the measurements are the same. Otherwise the error is determined by the deviations.
> The absolute error $\Delta x$ is the largest value of $|x_i - \bar{x}|$ among all the measurements.

? You measured a screw five times. The measurements are in the picture. What is the absolute error?
:::risba premica
opis: Number line from 3.3 to 3.8 cm. The dots are at 3.4, 3.5 (two measurements), 3.6 and 3.7 cm.
od: 3,3
do: 3,8
korak: 0,1
oznake: 0,1
točka: 3,4
točka: 3,5 | 2×
točka: 3,6
točka: 3,7
:::
= 0.16 cm | 0.045
~ 0.3 | That is the range, $3.7 - 3.4$. The error is the largest deviation from the mean, not the difference between the extreme measurements.
~ 0.1 | That is the smallest division. It counts as the error only when all the measurements are the same.
> Mean: $\dfrac{3.4 + 3.5 + 3.5 + 3.6 + 3.7}{5} = 3.54\,\mathrm{cm}$. The largest deviation is that of $3.7\,\mathrm{cm}$: $0.16\,\mathrm{cm}$, rounded $0.2\,\mathrm{cm}$. Result: $(3.5 \pm 0.2)\,\mathrm{cm}$.

? Find the mistake in the solution. Measurements: $12.4\,\mathrm{cm}$, $12.6\,\mathrm{cm}$, $12.6\,\mathrm{cm}$. (1) Mean: $12.5333\,\mathrm{cm}$. (2) Deviations: $0.13$, $0.07$, $0.07$ (in cm). (3) Absolute error: $0.13\,\mathrm{cm} \approx 0.1\,\mathrm{cm}$. (4) Result: $(12.5333 \pm 0.1)\,\mathrm{cm}$. In which step is the mistake?
- In step (1).
~ The mean is calculated correctly: $\dfrac{37.6}{3} = 12.5333\ldots$ The mistake is in how you write it at the end.
- In step (3).
~ The largest deviation really is $0.13\,\mathrm{cm}$ and, rounded, $0.1\,\mathrm{cm}$. We do not make up the error from the sum of the deviations.
+ In step (4): the mean must be rounded to tenths, $(12.5 \pm 0.1)\,\mathrm{cm}$.
> If the error is in tenths, the hundredths and thousandths of the mean are made up. Correct: $(12.5 \pm 0.1)\,\mathrm{cm}$.

? Put the measurements in order from the best to the worst, that is, from the smallest to the largest relative error.
1. the length of a room $(5.00 \pm 0.02)\,\mathrm{m}$
2. the length of a screw $(3.5 \pm 0.1)\,\mathrm{cm}$
3. the thickness of a board $(2.0 \pm 0.1)\,\mathrm{cm}$
> Relative errors: room $\dfrac{0.02}{5} = 0.4\,\%$, screw $\dfrac{0.1}{3.5} \approx 2.9\,\%$, board $\dfrac{0.1}{2} = 5\,\%$. The room has the largest absolute error, and yet it is the best measurement.

? A bricklayer is building a wall of $4\,\mathrm{m} \times 2\,\mathrm{m}$. One brick with mortar takes up $25\,\mathrm{cm} \times 8\,\mathrm{cm}$ of the wall. About how many bricks does he need?
- About $4$.
~ You used $1\,\mathrm{m^2} = 100\,\mathrm{cm^2}$. The correct value is $1\,\mathrm{m^2} = 100\,\mathrm{cm} \cdot 100\,\mathrm{cm} = 10\,000\,\mathrm{cm^2}$.
- About $40$.
~ You used $1\,\mathrm{m^2} = 1000\,\mathrm{cm^2}$. A square metre has $10\,000\,\mathrm{cm^2}$.
+ About $400$.
> Wall: $8\,\mathrm{m^2}$. Brick: $0.25\,\mathrm{m} \cdot 0.08\,\mathrm{m} = 0.02\,\mathrm{m^2}$. Number: $\dfrac{8}{0.02} = 400$. The bricklayer will buy a few more because of broken bricks.

:::simboli
x_1, x_2, x_n | individual measurements | | cm
x_i | any one of the measurements | | cm
l | measured length | | cm
n | number of measurements | | –
\bar{x} | mean of the measurements | \bar{x} = \dfrac{x_1 + x_2 + \dots + x_n}{n} | cm
\Delta x | absolute error | | cm | largest deviation from $\bar{x}$
\delta | relative error | \delta = \dfrac{\Delta x}{\bar{x}} | – | often in per cent
d | thickness of one sheet | d = \dfrac{D}{N} | mm
D | height of the stack | | mm
N | number of sheets | | –
\Delta d | error of the thickness of one sheet | \Delta d = \dfrac{\Delta D}{N} | mm
\Delta D | error of the height of the stack | | mm
o | perimeter of the frame | o = 2(a + b) | cm
S | area of the glass | S = a \cdot b | cm^2
a, b | sides of the frame | | cm
:::

<<RACUN
vrednost: 20*2*4 | 160
vrednost: 50/500 | 0.1
vrednost: (60.2+60.5+60.2)/3 | 60.3
vrednost: 0.2/60.3*100 | 0.33
vrednost: 1/20*100 | 5
vrednost: 1/2000*100 | 0.05
vrednost: (84.2+84.4+84.3+84.1+84.3)/5 | 84.26
vrednost: 84.26-84.1 | 0.16
vrednost: 0.2/84.3*100 | 0.24
vrednost: 15/25 | 0.6
vrednost: 1/25 | 0.04
vrednost: 1/15*100 | 6.7
vrednost: 2*(30+40) | 140
vrednost: 2*(29.9+39.9) | 139.6
vrednost: 2*(30.1+40.1) | 140.4
vrednost: 29.9*39.9 | 1193.01
vrednost: 30.1*40.1 | 1207.01
vrednost: 30*40 | 1200
vrednost: 7/1200*100 | 0.58
vrednost: (0.1/30+0.1/40)*100 | 0.58
vrednost: (3.4+3.5+3.5+3.6+3.7)/5 | 3.54
vrednost: 0.1/3.5*100 | 2.9
vrednost: 8/(0.25*0.08) | 400
>>
