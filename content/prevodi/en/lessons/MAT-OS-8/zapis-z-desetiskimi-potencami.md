---
izvirnik: f44aa5633935
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

When in a quiet room you hear the quietest sound that the ear can still detect, your eardrum moves by approximately $0.00000000001\,\text{m}$. This is less than the size of a single atom. And yet you hear it.

At the other end there are enormous numbers. A successful song can have several billion plays online, for example $2\,500\,000\,000$. The ultrasound with which a doctor looks into the body vibrates several million times per second.

How many zeros are there in $0.00000000001$? If you are wrong by just one, the number is ten times too large or too small. That is why scientists, sound engineers and calculators write such numbers in a shorter way, with powers of the number $10$. This notation is clear, you do not have to count zeros, and you can compare sizes at a glance.

## Razlaga

**1. The temptation: “the exponent is the number of zeros”.** For powers of the number $10$ this is true: $10^3 = 1000$ has three zeros, $10^6 = 1\,000\,000$ has six. So it seems that it is always true.

But look at the number $4\,500\,000$. It has five zeros, but it is not equal to $4.5 \cdot 10^5 = 450\,000$. The correct form is $4\,500\,000 = 4.5 \cdot 10^6$, because $4.5 \cdot 1\,000\,000 = 4\,500\,000$.

So the exponent does not count zeros. It counts **by how many places you move the decimal point**. In $4\,500\,000$ the point is at the end. To get $4.5$ you move it $6$ places to the left, so the exponent is $6$.

**2. Writing a number with a power of ten.** We write a positive number in the form

$$a \cdot 10^n, \qquad 1 \le a < 10$$

The number $a$ has exactly one digit before the point, and that digit is not $0$. The exponent $n$ tells how many times $a$ must be multiplied by $10$ (or, for a negative $n$, divided by $10$) to get the original number. This form is also called **scientific notation**.

:::premisli
$45 \cdot 10^5$ has the right value, $4\,500\,000$. Why do we still not count it as scientific notation?
---
Because $a = 45$ is not less than $10$. The condition $1 \le a < 10$ makes sure that every number has only one such form and that you can read the size from the exponent alone.
:::

**3. What about very small numbers?** Look at the sequence of powers. Each step down divides by $10$, and the exponent decreases by $1$:

| Power | Value | As a fraction |
|---|---|---|
| $10^2$ | $100$ | |
| $10^1$ | $10$ | |
| $10^0$ | $1$ | |
| $10^{-1}$ | $0.1$ | $\frac{1}{10}$ |
| $10^{-2}$ | $0.01$ | $\frac{1}{100}$ |
| $10^{-3}$ | $0.001$ | $\frac{1}{1000}$ |

The pattern continues past zero. So we agree: $10^0 = 1$ and $10^{-n} = \dfrac{1}{10^n}$. In $10^{-n}$ the digit one stands in the $n$-th place after the decimal point.

Here is the second temptation: “a minus in the exponent makes the number negative”. It does not. $10^{-3}$ is not $-1000$ but $0.001$, a small positive number. A minus in the exponent means division by $10$, not the opposite number.

:::premisli
Which number is greater, $10^{-6}$ or $10^{-5}$? Predict before you look.
---
The greater one is $10^{-5} = 0.00001$. You get the number $10^{-6}$ by dividing $10^{-5}$ by $10$, so it is ten times smaller. With negative exponents, the larger the absolute value of the exponent, the smaller the number.
:::

**4. We write a small number** by moving the decimal point to the **right** until it stands after the first non-zero digit. The exponent is negative, and its absolute value is the number of moves:

$$0.0032 = 3.2 \cdot 10^{-3}$$

**5. Back to ordinary form.** For a positive $n$ you move the point $n$ places to the right, for a negative one the same number of places to the left. You fill the empty places with zeros: $3 \cdot 10^4 = 30\,000$, $7 \cdot 10^{-2} = 0.07$.

**6. Comparison.** With positive numbers you first compare the exponents: a larger exponent means a larger number. Only when the exponents are equal does $a$ decide. So $1.2 \cdot 10^5$ is greater than $9 \cdot 10^4$, even though $9 > 1.2$.

In the simulation below, “From the atom to the galaxy: powers of ten”, set the exponent to $2$, then to $-2$. Watch the longer form: the number does not become negative, but a small positive number (between $0$ and $1$). The point on the line moves to the left of $10^0$.

## Rešeni primeri

### Example 1: ultrasound

An ultrasound scanner emits sound with a frequency of $3\,500\,000\,\text{Hz}$. Write the frequency in scientific notation.

**Podatki:** frequency $3\,500\,000\,\text{Hz}$
**Iščemo:** the form $a \cdot 10^n$ with $1 \le a < 10$

:::formula
$a \cdot 10^n$, $n$ = the number of places by which you move the point to the left
:::

**Rešitev:**

1. The first digit is $3$, so $a = 3.5$ (we put the point after the three).
2. The point is at the end of the number. To get $3.5$ we move it $6$ places to the left.
3. The number is greater than $10$, so the exponent is positive: $n = 6$.
4. We check: $3.5 \cdot 10^6 = 3.5 \cdot 1\,000\,000 = 3\,500\,000$.
5. Answer: the frequency is $3.5 \cdot 10^6\,\text{Hz}$.

### Example 2: one oscillation of a string

A string tuned to the note A makes one oscillation in approximately $0.0023\,\text{s}$. Write this time in scientific notation.

**Podatki:** time of one oscillation $0.0023\,\text{s}$
**Iščemo:** the form $a \cdot 10^n$ with $1 \le a < 10$

:::formula
$a \cdot 10^{-n}$, $n$ = the number of places by which you move the point to the right
:::

**Rešitev:**

1. The first non-zero digit is $2$, so $a = 2.3$.
2. From $0.0023$ to $2.3$ we move the point $3$ places to the right (past $0$, $0$ and $2$).
3. The number is less than $1$, so the exponent is negative: $-3$.
4. We check: $2.3 \cdot 10^{-3} = 2.3 \cdot 0.001 = 0.0023$.
5. Answer: one oscillation lasts $2.3 \cdot 10^{-3}\,\text{s}$.

### Example 3 (harder): how long people listened to a song

A song lasts $200\,\text{s}$ and has been played online $15\,000\,000$ times. How many seconds of music have the listeners heard altogether? Do the calculation with powers of ten.

**Podatki:** length of the song $200\,\text{s}$, number of plays $15\,000\,000$
**Iščemo:** the total listening time in the form $a \cdot 10^n$

:::formula
$10^m \cdot 10^n = 10^{m+n}$
:::

**Rešitev:**

1. We write both numbers with powers: $200 = 2 \cdot 10^2$ and $15\,000\,000 = 1.5 \cdot 10^7$.
2. We can rearrange the multiplication: the numbers separately and the powers separately. $2 \cdot 1.5 = 3$.
3. We multiply powers with the same base by adding the exponents: $10^2 \cdot 10^7 = 10^9$.
4. Together: $3 \cdot 10^9\,\text{s}$. Since $3$ is between $1$ and $10$, the form is already correct.
5. Answer: the listeners have heard $3 \cdot 10^9\,\text{s}$ of music. This is approximately $95$ years of non-stop listening.

### Example 4: your turn – the highest note

The wavelength of the highest note that a young ear can still hear is approximately $0.017\,\text{m}$ in air. Write it in scientific notation.

**Podatki:** wavelength $0.017\,\text{m}$
**Iščemo:** the form $a \cdot 10^n$ with $1 \le a < 10$

:::formula
$a \cdot 10^{-n}$, $n$ = the number of places by which you move the point to the right
:::

**Rešitev:**

1. The first non-zero digit is $1$, so $a = 1.7$.
2. You move the point to the right until it stands after the one. Count the moves and write the result yourself, then check:

:::premisli
What is $0.017\,\text{m}$ in scientific notation?
---
We move the point $2$ places to the right (past $0$ and $1$), and the number is less than $1$: $0.017\,\text{m} = 1.7 \cdot 10^{-2}\,\text{m}$. Check: $1.7 \cdot 0.01 = 0.017$.
:::

## Pogoste napake

- **Counting zeros instead of moves.** For $4\,500\,000$ someone counts five zeros and writes $4.5 \cdot 10^5$. This is only $450\,000$. The exponent is the number of places by which you move the point, so $4.5 \cdot 10^6$.
- **A negative exponent as a negative number.** “$10^{-3}$ is $-1000$.” A minus in the exponent means division: $10^{-3} = \dfrac{1}{1000} = 0.001$. Do not confuse it with $-10^3 = -1000$.
- **The number $a$ outside the limits.** $25 \cdot 10^5$ or $0.5 \cdot 10^{-5}$ have the right value, but they are not written correctly, because $a$ is not between $1$ and $10$. Correct them: $2.5 \cdot 10^6$ and $5 \cdot 10^{-6}$.
- **Comparing only the number $a$.** “$9 \cdot 10^4$ is greater than $1.2 \cdot 10^5$, because $9 > 1.2$.” The exponent tells you more about the size than $a$ does: $90\,000 < 120\,000$. Compare the exponents first.
- **For $10^{-n}$: the larger $n$, the larger the number.** $10^{-6}$ is not greater than $10^{-5}$. Each step towards a more negative exponent divides by $10$.

## Povzetek

- Scientific notation: $a \cdot 10^n$, where $1 \le a < 10$ and $n$ is an integer.
- The exponent is not the number of zeros, but the number of places by which you move the point.
- A large number: the point goes to the left, the exponent is positive. A small number (less than $1$): the point goes to the right, the exponent is negative.
- $10^0 = 1$ and $10^{-n} = \dfrac{1}{10^n}$; a negative exponent gives a small positive number.
- Comparison: first the exponents, and with equal exponents the number $a$.
- When multiplying, you multiply the numbers $a$ and add the exponents.

## Drugače: Kot zgodba

Ana is recording sound for a school concert. The recording program shows her that there are $1.2 \cdot 10^7$ samples in the recording. Ana is alarmed: how many is that?

She remembers the rule: the exponent $7$ means that she moves the point in $1.2$ by $7$ places to the right. She writes $1.2$, then shifts the point: $12$, $120$, $1200$ and so on, until she has counted seven steps. She gets $12\,000\,000$, twelve million samples.

Then she looks at the microphone settings. With a quiet whisper the membrane moves by approximately $5 \cdot 10^{-9}\,\text{m}$. Here the exponent is negative, so she moves the point in $5$ to the left: $0.5$; $0.05$ and so on, nine times. She gets $0.000000005\,\text{m}$.

Ana notices that both numbers are equally short when written with powers. The size is hidden in the exponent: $7$ means “very large”, and $-9$ “very small”. To compare them she does not have to count zeros, it is enough to look at the exponents.

## Drugače: Korak za korakom s številkami

A recipe for scientific notation:

1. Find the first non-zero digit.
2. Put the point immediately after it. This gives you $a$.
3. Count by how many places you moved the point.
4. If the number was $10$ or more, the exponent is positive; if it is less than $1$, negative.

| Ordinary form | Move of the point | In scientific notation |
|---|---|---|
| $6\,300$ | $3$ places left | $6.3 \cdot 10^3$ |
| $520\,000$ | $5$ places left | $5.2 \cdot 10^5$ |
| $4.8$ | no move | $4.8 \cdot 10^0$ |
| $0.07$ | $2$ places right | $7 \cdot 10^{-2}$ |
| $0.000091$ | $5$ places right | $9.1 \cdot 10^{-5}$ |

The row with $4.8$ shows why we need $10^0 = 1$: with a number between $1$ and $10$ we do not move the point.

## Drugače: Bolj natančno

Why does moving the point correspond to a power of ten? Every place in the decimal system has the value of a power of the number $10$:

$$4\,500\,000 = 4 \cdot 10^6 + 5 \cdot 10^5$$

Since $10^5$ is a tenth of $10^6$, we have $5 \cdot 10^5 = 0.5 \cdot 10^6$. We take out $10^6$:

$$4 \cdot 10^6 + 0.5 \cdot 10^6 = 4.5 \cdot 10^6$$

The same holds for small numbers: $0.0032 = 3 \cdot 10^{-3} + 2 \cdot 10^{-4}$, and since $10^{-4}$ is a tenth of $10^{-3}$, this is $3.2 \cdot 10^{-3}$. Each move of the point by one place multiplies or divides the number by $10$, and the exponent makes up for this by changing by $1$.

## Preveri se

? Professional recordings have $4.8 \cdot 10^4$ sound samples per second, that is, $48\,000$. What does the exponent $4$ tell in this form?
- How many zeros the number $48\,000$ has.
~ The number $48\,000$ has three zeros, not four. The exponent does not count zeros.
+ By how many places you move the point in $4.8$ to the right to get $48\,000$.
- That you multiply the number $4.8$ by $4$.
~ The exponent is not a factor: $10^4$ is $10 \cdot 10 \cdot 10 \cdot 10$, not $4$.
- How many digits the number $48\,000$ has.
~ The number has five digits. The exponent is the number of moves of the point.
> $4.8 \cdot 10^4 = 4.8 \cdot 10\,000 = 48\,000$: the point moves $4$ places to the right.

? Which order from the smallest to the largest is correct?
- $1.5 \cdot 10^{-2} < 3 \cdot 10^{-2} < 8 \cdot 10^{-3}$
~ You compared only the numbers $a$, or you thought that $10^{-3}$ is greater than $10^{-2}$. The opposite is true: $10^{-3} = 0.001 < 0.01$.
+ $8 \cdot 10^{-3} < 1.5 \cdot 10^{-2} < 3 \cdot 10^{-2}$
- $8 \cdot 10^{-3} < 3 \cdot 10^{-2} < 1.5 \cdot 10^{-2}$
~ You compared the exponents correctly, but with equal exponents $a$ decides: $1.5 < 3$.
> In ordinary form: $0.008 < 0.015 < 0.03$. The smallest exponent ($-3$) gives the smallest number, and with equal exponents $a$ decides.

? What happens to the number $2 \cdot 10^{-3}$ if we change the exponent to $-4$?
- It becomes ten times larger, because $4$ is more than $3$.
~ With negative exponents, $-4$ is less than $-3$. The number is divided by $10$.
+ It becomes ten times smaller.
- It becomes negative.
~ A negative exponent does not give a negative number. $2 \cdot 10^{-4} = 0.0002$ is positive.
- It decreases by $1$.
~ Changing the exponent by $1$ means multiplying or dividing by $10$, not subtracting $1$.
> $2 \cdot 10^{-3} = 0.002$; $2 \cdot 10^{-4} = 0.0002$. The point moves one more place to the left.

? The membrane of a microphone is $0.000005\,\text{m}$ thick. Which form is the correct scientific notation?
- $5 \cdot 10^{-5}\,\text{m}$
~ You counted the zeros after the point (five). You must count the moves of the point: six places to the right.
+ $5 \cdot 10^{-6}\,\text{m}$
- $5 \cdot 10^{6}\,\text{m}$
~ The number is less than $1$, so the exponent is negative. $5 \cdot 10^6$ is five million.
- $0.5 \cdot 10^{-5}\,\text{m}$
~ The value is right, but $a = 0.5$ is not between $1$ and $10$.
> We move the point $6$ places to the right, so that it stands after the five: $0.000005 = 5 \cdot 10^{-6}$.

? A concert is attended by $4 \cdot 10^4$ people, and each pays $5 \cdot 10^1$ euros for a ticket. What is the total income in scientific notation?
- $9 \cdot 10^5$ euros
~ You added the numbers $4$ and $5$. When multiplying, you multiply them: $4 \cdot 5 = 20$.
- $2 \cdot 10^5$ euros
~ You turned $20$ into $2$, but you did not increase the exponent. $20 = 2 \cdot 10^1$, so the exponent grows by $1$.
- $20 \cdot 10^5$ euros
~ The value is right, but $a = 20$ is not less than $10$. Write $20 = 2 \cdot 10$.
+ $2 \cdot 10^6$ euros
> $4 \cdot 5 = 20$ and $10^4 \cdot 10^1 = 10^5$, so $20 \cdot 10^5 = 2 \cdot 10^6 = 2\,000\,000$ euros.

:::simboli
a | number in front of the power of ten | | | $1 \le a < 10$
n | exponent of the power of ten | | | an integer; negative for numbers less than $1$
m | exponent of the first power | | | when multiplying, the exponents are added
:::
