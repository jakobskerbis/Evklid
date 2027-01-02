---
izvirnik: d917e6cb6695
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An experiment for a clear evening: stretch out your arm and hold your little finger up against the sky. At this distance it covers approximately $1^\circ$ of the sky. When the Moon is full, try to hide it behind your little finger. You hide it completely, and there is still some room at the side. The Moon is only about half a degree wide in the sky.

A school protractor shows whole degrees, but this is not enough for astronomers, pilots and sailors. So we divide a degree into smaller parts, **arc minutes**. The apparent diameter of the Moon, that is how wide it looks in the sky, is approximately $31'$ (thirty-one arc minutes), and Ljubljana lies at a latitude of approximately $46^\circ 03'$.

You can already measure angles, and you know pairs of angles: supplementary angles measure $180^\circ$ together, complementary angles $90^\circ$. Now you will convert angles between degrees and minutes, and add, subtract, multiply and divide them by a natural number. You calculate in much the same way as with hours and minutes.

## Razlaga

**1. The arc minute.** We divide a degree into $60$ equal parts. One such part is an **arc minute**, and we denote it with the sign $'$:

$$1^\circ = 60'$$

We write an angle that measures $35$ degrees and $48$ minutes as $35^\circ 48'$ and read it “thirty-five degrees and forty-eight minutes”.

For even more precise measurements we divide a minute into $60$ **arc seconds** ($1' = 60''$). Here we will calculate only with degrees and minutes.

**2. The correct form.** In the correct form the number of minutes is always between $0$ and $59$. If you get $60$ minutes or more, you convert them into degrees:

$$62^\circ 73' = 62^\circ + 60' + 13' = 63^\circ 13'$$

**3. Converting degrees into minutes.** We multiply degrees by $60$:

- $3^\circ = 3 \cdot 60' = 180'$,
- $12^\circ 25' = 12 \cdot 60' + 25' = 720' + 25' = 745'$.

**4. Converting minutes into degrees.** We divide minutes by $60$; the quotient is the degrees, the remainder is the minutes:

- $150' = 2^\circ 30'$, because $150 : 60 = 2$, remainder $30$.

**5. Degrees as a decimal.** An angle can also be written with a decimal number, e.g. $15.4^\circ$. We multiply the decimal part by $60$:

- $15.4^\circ = 15^\circ + 0.4 \cdot 60' = 15^\circ 24'$,
- $0.5^\circ = 30'$, $\;0.25^\circ = 15'$, $\;0.75^\circ = 45'$.

The other way round: $45' = \dfrac{45}{60}{}^\circ = 0.75^\circ$.

**6. Addition.** Look at three sums. In the middle column the degrees and the minutes are added separately:

| sum | separately | correct form |
|---|---|---|
| $10^\circ 20' + 5^\circ 15'$ | $15^\circ 35'$ | $15^\circ 35'$ |
| $20^\circ 40' + 10^\circ 30'$ | $30^\circ 70'$ | $31^\circ 10'$ |
| $15^\circ 45' + 15^\circ 15'$ | $30^\circ 60'$ | $31^\circ 0'$ |

:::premisli
In which rows does the result change at the end, and why? Also predict how much $40^\circ 59' + 1'$ is.
---
In the second and the third, because there are $60$ minutes or more. Every $60'$ is $1^\circ$, so we carry them over to the degrees. $40^\circ 59' + 1' = 40^\circ 60' = 41^\circ 0'$.
:::

The rule: we add the degrees and the minutes separately. If there are $60$ minutes or more, we replace $60'$ with $1^\circ$.

**7. Subtraction.** We subtract the degrees and the minutes separately. But in $50^\circ 10' - 20^\circ 40'$ there are not enough minutes, because $10' - 40'$ does not work. Then we “borrow” one degree and change it into $60'$: $50^\circ 10' = 49^\circ 70'$.

:::premisli
How much is $180^\circ - 123^\circ 45'$? Hint: $180^\circ$ has no minutes, so first break one degree into $60'$.
---
$180^\circ = 179^\circ 60'$, so $179^\circ 60' - 123^\circ 45' = 56^\circ 15'$. Check: $56^\circ 15' + 123^\circ 45' = 179^\circ 60' = 180^\circ$.
:::

Two common examples of borrowing: $90^\circ = 89^\circ 60'$ and $180^\circ = 179^\circ 60'$.

**8. Multiplication by a natural number.** We multiply the degrees and the minutes by the same number, then tidy up the result.

**9. Division by a natural number.** First we divide the degrees. We convert the remainder of the degrees into minutes and add them to the minutes, then we divide the minutes too.

| Operation | Example | Method |
|---|---|---|
| addition | $20^\circ 40' + 10^\circ 30'$ | $30^\circ 70' = 31^\circ 10'$ |
| subtraction | $50^\circ 10' - 20^\circ 40'$ | $49^\circ 70' - 20^\circ 40' = 29^\circ 30'$ |
| multiplication | $2 \cdot 15^\circ 40'$ | $30^\circ 80' = 31^\circ 20'$ |
| division | $25^\circ 30' : 3$ | $24^\circ 90' : 3 = 8^\circ 30'$ |

In the simulation below (**Adding angles in degrees and minutes**) you use sliders to set the degrees and minutes of two angles. Set $35^\circ 40'$ and $54^\circ 20'$. Notice that there are exactly $60$ minutes altogether, so the sum becomes $90^\circ 0'$: the angles are complementary.

## Rešeni primeri

### Example 1 (easier)

The angle $\alpha$ measures $35^\circ 48'$, and the angle $\beta$ measures $27^\circ 25'$. What is the sum $\alpha + \beta$?

**Podatki:** $\alpha = 35^\circ 48'$, $\beta = 27^\circ 25'$
**Iščemo:** the sum $\alpha + \beta$

:::formula
We add degrees to degrees and minutes to minutes; then we use $60' = 1^\circ$.
:::

**Rešitev:**

1. We add the degrees: $35^\circ + 27^\circ = 62^\circ$.
2. We add the minutes: $48' + 25' = 73'$.
3. The result so far is $62^\circ 73'$. There are more than $60$ minutes, so $73' = 60' + 13' = 1^\circ 13'$.
4. $62^\circ 73' = 63^\circ 13'$.
5. We check in minutes: $35^\circ 48' = 2148'$, $27^\circ 25' = 1645'$, the sum $3793'$; $3793 : 60 = 63$, remainder $13$. ✓
6. Answer: the sum of the angles measures $63^\circ 13'$.

### Example 2 (medium)

The angle $\alpha$ measures $52^\circ 17'$. Work out its supplementary angle $\beta$ and its complementary angle $\gamma$.

**Podatki:** $\alpha = 52^\circ 17'$
**Iščemo:** the supplementary angle $\beta$ and the complementary angle $\gamma$

:::formula
$\beta = 180^\circ - \alpha$, $\quad \gamma = 90^\circ - \alpha$; when subtracting, use $180^\circ = 179^\circ 60'$ and $90^\circ = 89^\circ 60'$.
:::

**Rešitev:**

1. $180^\circ$ has no minutes, so we borrow one degree: $180^\circ = 179^\circ 60'$.
2. $\beta = 179^\circ 60' - 52^\circ 17' = 127^\circ 43'$.
3. The same for the complementary angle: $90^\circ = 89^\circ 60'$.
4. $\gamma = 89^\circ 60' - 52^\circ 17' = 37^\circ 43'$.
5. We check: $52^\circ 17' + 127^\circ 43' = 179^\circ 60' = 180^\circ$ ✓ and $52^\circ 17' + 37^\circ 43' = 89^\circ 60' = 90^\circ$ ✓.
6. Answer: the supplementary angle measures $127^\circ 43'$, and the complementary angle $37^\circ 43'$. Notice that they differ by exactly $90^\circ$.

### Example 3 (harder)

The angle $\alpha$ measures $24^\circ 38'$. The angle $\beta$ is three times as large as $\alpha$. The angle $\gamma$ is the supplementary angle of $\beta$. Work out $\beta$, $\gamma$ and one third of the angle $\gamma$.

**Podatki:** $\alpha = 24^\circ 38'$, $\beta = 3 \cdot \alpha$, $\gamma$ is the supplementary angle of $\beta$
**Iščemo:** $\beta$, $\gamma$ and $\gamma : 3$

:::formula
$\beta = 3 \cdot \alpha$, $\quad \gamma = 180^\circ - \beta$; when dividing, convert the remainder of the degrees into minutes ($1^\circ = 60'$).
:::

**Rešitev:**

1. Multiplication: $3 \cdot 24^\circ 38' = 72^\circ 114'$.
2. We tidy up: $114' = 60' + 54' = 1^\circ 54'$, so $\beta = 73^\circ 54'$.
3. Supplementary angle: $\gamma = 180^\circ - 73^\circ 54' = 179^\circ 60' - 73^\circ 54' = 106^\circ 6'$.
4. Dividing the degrees: $106 : 3 = 35$, remainder $1$ (because $3 \cdot 35 = 105$).
5. We add the remainder $1^\circ = 60'$ to the minutes: $60' + 6' = 66'$.
6. Dividing the minutes: $66' : 3 = 22'$. So $\gamma : 3 = 35^\circ 22'$.
7. We check: $3 \cdot 35^\circ 22' = 105^\circ 66' = 106^\circ 6'$. ✓
8. Answer: $\beta = 73^\circ 54'$, $\gamma = 106^\circ 6'$, and one third of the angle $\gamma$ measures $35^\circ 22'$.

### Example 4: your turn

At noon the Sun is highest in the sky. At latitude $\varphi$ it is at a height of $90^\circ - \varphi + 23^\circ 26'$ above the horizon at noon on 21 June, and at a height of $90^\circ - \varphi - 23^\circ 26'$ on 21 December. The angle $23^\circ 26'$ is the tilt of the Earth's axis. How high is the midday Sun in Ljubljana ($\varphi = 46^\circ 03'$) on these two days? How much higher is it in June?

**Podatki:** $\varphi = 46^\circ 03'$, the tilt of the axis $\varepsilon = 23^\circ 26'$
**Iščemo:** the height of the Sun $h_1$ (21 June), $h_2$ (21 December) and the difference $h_1 - h_2$

:::formula
$h_1 = 90^\circ - \varphi + \varepsilon$, $\quad h_2 = 90^\circ - \varphi - \varepsilon$
:::

**Rešitev:**

1. First the common part: $90^\circ - 46^\circ 03' = 89^\circ 60' - 46^\circ 03' = 43^\circ 57'$. This is the complementary angle of $\varphi$.
2. June: $h_1 = 43^\circ 57' + 23^\circ 26' = 66^\circ 83' = 67^\circ 23'$, because $83' = 1^\circ 23'$.
3. December: subtract $h_2 = 43^\circ 57' - 23^\circ 26'$ yourself.
4. Difference: work out $h_1 - h_2$; for the minutes you will have to borrow a degree.

:::premisli
What is $h_2$, and what is the difference $h_1 - h_2$?
---
$h_2 = 43^\circ 57' - 23^\circ 26' = 20^\circ 31'$. Difference: $67^\circ 23' - 20^\circ 31' = 66^\circ 83' - 20^\circ 31' = 46^\circ 52'$. This is exactly $2 \cdot 23^\circ 26' = 46^\circ 52'$, twice the tilt of the axis.
:::

## Pogoste napake

- **Calculating as if a degree had 100 minutes.** A pupil writes $62^\circ 73'$ as the final result, or thinks that $0.5^\circ = 50'$. Reason: a habit from the decimal system. Correct: a degree has $60'$, so $0.5^\circ = 30'$ and $62^\circ 73' = 63^\circ 13'$.
- **Forgetting to borrow when subtracting.** For $90^\circ - 34^\circ 25'$ a pupil writes $56^\circ 25'$ or $56^\circ 35'$. Reason: $90^\circ$ has no minutes, so the minutes “disappear”. Correct: $90^\circ = 89^\circ 60'$, so $89^\circ 60' - 34^\circ 25' = 55^\circ 35'$.
- **When borrowing you add 100 instead of 60.** For $50^\circ 10' - 20^\circ 40'$ a pupil writes $49^\circ 110'$. Reason: the method of written subtraction with decimal units. Correct: $1^\circ = 60'$, so $50^\circ 10' = 49^\circ 70'$ and the result is $29^\circ 30'$.
- **When dividing you throw away the remainder of the degrees.** For $25^\circ 30' : 3$ a pupil divides $25 : 3 = 8$ and $30' : 3 = 10'$ and gets $8^\circ 10'$. Reason: the remainder $1^\circ$ was not taken into account. Correct: $25^\circ 30' = 24^\circ 90'$, so $24^\circ 90' : 3 = 8^\circ 30'$.
- **You copy the decimal part as minutes.** $15.4^\circ$ is neither $15^\circ 4'$ nor $15^\circ 40'$. Reason: the decimals are tenths of a degree, not minutes. Correct: $0.4 \cdot 60' = 24'$, so $15.4^\circ = 15^\circ 24'$.

## Povzetek

- $1^\circ = 60'$ (and $1' = 60''$); we write an angle as $35^\circ 48'$.
- In the correct form there are from $0$ to $59$ minutes; we replace $60'$ with $1^\circ$.
- Degrees into minutes: we multiply by $60$; minutes into degrees: we divide by $60$ (the remainder is the minutes).
- We multiply the decimal part of a degree by $60$: $15.4^\circ = 15^\circ 24'$.
- We add and subtract degrees and minutes separately; when subtracting, $1^\circ \to 60'$ if necessary, e.g. $180^\circ = 179^\circ 60'$.
- When multiplying, we multiply both parts and tidy up; when dividing, we convert the remainder of the degrees into minutes.
- Supplementary angle: $180^\circ - \alpha$, complementary angle: $90^\circ - \alpha$.

## Drugače: Iz vsakdanjega življenja

The thing most similar to angles is **hours and minutes**. One hour has $60$ minutes, just as one degree has $60'$. If one film lasts $1$ hour $48$ minutes and another $1$ hour $25$ minutes, together they last $2$ hours $73$ minutes, which is $3$ hours $13$ minutes. We calculate with angles in exactly the same way.

You know borrowing too: from $10{:}15$ to $11{:}40$ is $1$ hour $25$ minutes, but from $10{:}40$ to $12{:}15$ you have to “break” one hour into $60$ minutes, and you get $1$ hour $35$ minutes.

You meet arc minutes on maps. We write the geographical position of places in degrees and minutes: Ljubljana lies at approximately $46^\circ 03'$ north latitude and $14^\circ 30'$ east longitude. Even today sailors and pilots work out direction and position in degrees and minutes.

## Drugače: Korak za korakom s številkami

You can solve every problem with the same recipe. Let us take $47^\circ 38' + 25^\circ 42'$ and $90^\circ - 34^\circ 25'$.

**Addition:**

1. Write degrees under degrees and minutes under minutes.
2. Degrees: $47 + 25 = 72$.
3. Minutes: $38 + 42 = 80$.
4. The result so far: $72^\circ 80'$.
5. Are there $60$ minutes or more? Yes: $80' = 1^\circ 20'$.
6. Result: $73^\circ 20'$.

**Subtraction:**

1. Does the first angle have enough minutes? $90^\circ$ has $0'$, we are subtracting $25'$, so no.
2. Borrow one degree: $90^\circ = 89^\circ 60'$.
3. Degrees: $89 - 34 = 55$.
4. Minutes: $60 - 25 = 35$.
5. Result: $55^\circ 35'$.
6. Check: $55^\circ 35' + 34^\circ 25' = 89^\circ 60' = 90^\circ$. ✓

**Converting a decimal:** $28.75^\circ$: there are $28$ whole degrees, the decimal part is $0.75 \cdot 60 = 45$, so $28^\circ 45'$.

## Drugače: Bolj natančno

Why $60$ and not $100$? The division into $60$ parts comes from the ancient Babylonians, who calculated in the **base-60 number system**. The number $60$ has many divisors: $1, 2, 3, 4, 5, 6, 10, 12, 15, 20, 30, 60$. So a degree can be divided without a remainder into halves, thirds, quarters, fifths, sixths and even more parts, which is very handy.

The complete system of units for angles is:

$$1^\circ = 60' = 3600'' \qquad 1' = 60''$$

Be careful when converting minutes into a decimal. $45' = 0.75^\circ$ is a terminating decimal, but $20' = \dfrac{20}{60}{}^\circ = \dfrac{1}{3}{}^\circ = 0.333\ldots^\circ$ is not. So a value in degrees and minutes is often more accurate than a rounded decimal. If you use a pocket calculator, it often has a special key for entering degrees, minutes and seconds.

An interesting fact: one arc minute of latitude corresponds to a distance of approximately $1.85\,\text{km}$ on the Earth's surface. This is where the **nautical mile** ($1852\,\text{m}$) comes from, which is used at sea and in aviation.

## Drugače: Kot zgodba

The sailor Maja is sailing on the Adriatic at night without satellite navigation. With a sextant she measures how high the North Star is above the horizon. From the measurement and a table of corrections she works out that she is at latitude $43^\circ 48'$.

She wants to land at a port at latitude $45^\circ 33'$, which lies to the north of her. How much further is it? Maja subtracts $45^\circ 33' - 43^\circ 48'$. There are not enough minutes ($33 < 48$), so she borrows a degree: $45^\circ 33' = 44^\circ 93'$. The difference is $44^\circ 93' - 43^\circ 48' = 1^\circ 45'$.

One arc minute of latitude is approximately one nautical mile ($1852\,\text{m}$). Because $1^\circ 45' = 105'$, there are still approximately $105$ nautical miles ahead of her, which is about $194\,\text{km}$. Her younger brother calculated as if these were decimal numbers: $45.33 - 43.48 = 1.85$. He got “$1^\circ 85'$”, but there is no such way of writing an angle, because there are always fewer than $60$ minutes.

## Preveri se

? How many arc minutes is $0.7^\circ$? Enter the number of minutes.
= 42
~ 70 | That would be true if a degree had $100$ minutes. It has $60$: $0.7 \cdot 60' = 42'$.
~ 7 | The decimals are tenths of a degree, not minutes. $0.7^\circ$ is seven tenths of $60'$.
> $1^\circ = 60'$, so $0.7^\circ = 0.7 \cdot 60' = 42'$.

? The picture shows a right angle divided into two parts. What is the size of the angle marked with a question mark?
:::risba skica
opis: A right angle with vertex O between a horizontal and a vertical arm. A ray inside divides it into two angles: the lower angle α next to the horizontal arm measures 34°25', the upper angle next to the vertical arm is marked with a question mark.
območje: -0,8; -0,5 .. 5; 4,5
enota: 50
črta: 0; 0 -> 4,5; 0 | puščica
črta: 0; 0 -> 0; 4,2 | puščica
črta: 0; 0 -> 3,3; 2,26 | modra puščica
napis: 1,6; 0,5 | α = 34°25' | desno
napis: 0,5; 2 | ? | desno
točka: 0; 0 | O | levo
:::
- $56^\circ 25'$
~ You subtracted only the degrees and copied the minutes. $90^\circ$ has no minutes, so $90^\circ = 89^\circ 60'$.
+ $55^\circ 35'$
- $56^\circ 35'$
~ You subtracted the minutes correctly ($60' - 25' = 35'$), but forgot that you had borrowed one degree: $89^\circ$ is left, not $90^\circ$.
- $145^\circ 35'$
~ That is the supplementary angle, up to $180^\circ$. The angles in the picture together form a right angle, so you calculate up to $90^\circ$.
> $90^\circ - 34^\circ 25' = 89^\circ 60' - 34^\circ 25' = 55^\circ 35'$.

? Order the angles from the smallest to the largest.
1. $15^\circ 20'$
2. $15.4^\circ$
3. $925'$
4. $15^\circ 40'$
> $15.4^\circ = 15^\circ 24'$, because $0.4 \cdot 60' = 24'$. $925' = 15^\circ 25'$, because $925 : 60 = 15$, remainder $25$. Anyone who reads $15.4^\circ$ as $15^\circ 40'$ puts it in the wrong place.

? Three times an angle measures $106^\circ 6'$. What is the size of the angle?
- $35^\circ 2'$
~ You threw away the remainder $1^\circ$ in $106 : 3$. Convert it into $60'$: $(60' + 6') : 3 = 22'$.
+ $35^\circ 22'$
- $318^\circ 18'$
~ That is $3 \cdot 106^\circ 6'$. We are looking for the angle that gives $106^\circ 6'$ when multiplied by three, so we divide by $3$.
> $106^\circ 6' = 105^\circ 66'$; $105 : 3 = 35$ and $66' : 3 = 22'$. Check: $3 \cdot 35^\circ 22' = 105^\circ 66' = 106^\circ 6'$.

? The Sun is approximately $32'$ wide in the sky. Approximately how many discs of the Sun would you line up from the horizon to the zenith (the point directly overhead), that is across $90^\circ$? Round the result to a whole number.
= 169 | 2
~ 281 | You calculated as if a degree had $100'$. Correct: $90^\circ = 90 \cdot 60' = 5400'$.
~ 3 | You must not divide degrees by minutes. First convert $90^\circ$ into minutes.
> $90^\circ = 5400'$ and $5400' : 32' = 168.75 \approx 169$.

<<RACUN
enako: 35+48/60+27+25/60 | 63+13/60
vrednost: 35*60+48+27*60+25 | 3793
enako: 180-(52+17/60) | 127+43/60
enako: 90-(52+17/60) | 37+43/60
enako: 3*(24+38/60) | 73+54/60
enako: 180-(73+54/60) | 106+6/60
enako: (106+6/60)/3 | 35+22/60
enako: 90-(46+3/60) | 43+57/60
enako: 43+57/60+23+26/60 | 67+23/60
enako: 43+57/60-(23+26/60) | 20+31/60
enako: 67+23/60-(20+31/60) | 46+52/60
enako: 180-(123+45/60) | 56+15/60
enako: 90-(34+25/60) | 55+35/60
enako: 15.4 | 15+24/60
enako: 925/60 | 15+25/60
vrednost: 90*60/32 | 168.75
enako: 45+33/60-(43+48/60) | 1+45/60
vrednost: 105*1.852 | 194.46
vrednost: 0.7*60 | 42
>>

:::simboli
\alpha | given angle | | ° | $1^\circ = 60'$ (arc minutes)
\beta | supplementary angle of $\alpha$ | \beta = 180^\circ - \alpha | ° | in Example 1 the second angle in the sum, in Example 3: $\beta = 3 \cdot \alpha$
\gamma | complementary angle of $\alpha$ | \gamma = 90^\circ - \alpha | ° | in Example 3 the supplementary angle of $\beta$
\varphi | latitude | | ° | Ljubljana: $46^\circ 03'$
\varepsilon | tilt of the Earth's axis | | ° | approximately $23^\circ 26'$
h_1 | height of the midday Sun on 21 June | h_1 = 90^\circ - \varphi + \varepsilon | °
h_2 | height of the midday Sun on 21 December | h_2 = 90^\circ - \varphi - \varepsilon | °
:::
