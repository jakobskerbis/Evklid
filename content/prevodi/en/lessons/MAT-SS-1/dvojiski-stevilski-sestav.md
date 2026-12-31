---
izvirnik: 3bc935db5078
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

*(Higher Level) The Matura tests the binary number system only at the Higher Level.*

During break your classmate Matic claimed: “A computer knows only the digits $0$ and $1$. So it can't even write the number $2$, let alone $8$, which is how many planets there are in the Solar System.” Is he right?

No. A space probe far beyond Neptune sends photographs, temperature measurements and distances to Earth, all of it in a signal that knows only two states: there is a pulse or there is not. The message that was sent with the Arecibo radio telescope towards the star cluster M13 actually starts with the numbers from $1$ to $10$, written with only two symbols. How this is possible is explained by the **binary number system**. By the end of the lesson you will be able to show Matic that you can write every natural number with two digits.

## Razlaga

**1. What you already know: the decimal system.** The number $307$ means $3$ hundreds, $0$ tens and $7$ ones: $3 \cdot 100 + 0 \cdot 10 + 7 \cdot 1 = 307$. Each place has its own **place value**: $1$, $10$, $100$, $1000$ … Each is ten times larger than the one to its right. When you have used up all ten digits while counting (after $9$), you write $0$ and carry $1$ to the next place.

In the simulation below (“Place values of a digit”) use the arrows ▲ and ▼ to set the number $307$ and read the expansion $3 \cdot 100 + 7 \cdot 1$. Notice that the term $0 \cdot 10$ is not in the expansion, but the zero must stay in the number: without it we would have $37$. It will be the same with binary numbers such as $101$.

**2. Counting with two digits.** What if you have only the digits $0$ and $1$? You count by the same rule, except that you carry already after $1$. For $0$ and $1$ there is no problem. The number $2$ has no digit of its own, so you write $0$ and carry: $10$. Continue:

| number | written with $0$ and $1$ |
|---|---|
| $1$ | $1$ |
| $2$ | $10$ |
| $3$ | $11$ |
| $4$ | $100$ |
| $5$ | $101$ |
| $6$ | $110$ |
| $7$ | $111$ |
| $8$ | $1000$ |

Do you notice a pattern? $1$, $10$, $100$, $1000$ stand for the numbers $1$, $2$, $4$, $8$. Each next number written with a single one followed only by zeros is **twice** as large as the previous one.

:::premisli
Predict how $16$ is written and which number is written as $1111$.
---
$16$ is another doubling, so it is written $10000$. $1111$ is the number just before it: $8 + 4 + 2 + 1 = 15$.
:::

**3. The rule: the place values are powers of 2.** In the **binary** number system the base is $2$. The digits are $0$ and $1$; we call one digit a **bit**. From right to left the place values are $2^0 = 1$, $2^1 = 2$, $2^2 = 4$, $2^3 = 8$ and so on:

| place | value | decimal |
|---|---|---|
| 1. | $2^0$ | $1$ |
| 2. | $2^1$ | $2$ |
| 3. | $2^2$ | $4$ |
| 4. | $2^3$ | $8$ |
| 5. | $2^4$ | $16$ |
| 6. | $2^5$ | $32$ |
| 7. | $2^6$ | $64$ |
| 8. | $2^7$ | $128$ |

So that we do not confuse a binary number with a decimal one, we write the base at the bottom right in brackets: $1011_{(2)}$. Numbers without this mark are decimal. We read $1011_{(2)}$ as “one zero one one in the binary system”, never “one thousand and eleven”. In general, a number written $a_k \dots a_2 a_1 a_0$ in the binary system (each digit is $0$ or $1$, $a_0$ is the rightmost) has the value

$$n = a_k \cdot 2^k + \dots + a_2 \cdot 2^2 + a_1 \cdot 2 + a_0$$

**4. From binary to decimal.** Above each digit write its place value and add up those that have a $1$ below them. For $101101_{(2)}$:

:::risba skica
opis: Six boxes with the digits 1, 0, 1, 1, 0, 1 from left to right. Above them are the place values 32, 16, 8, 4, 2, 1. The values above the ones (32, 8, 4 and 1) are highlighted.
območje: 0; 0 .. 6; 2,2
enota: 45
pravokotnik: 0; 0 .. 1; 1 | modra
pravokotnik: 1; 0 .. 2; 1 | siva
pravokotnik: 2; 0 .. 3; 1 | modra
pravokotnik: 3; 0 .. 4; 1 | modra
pravokotnik: 4; 0 .. 5; 1 | siva
pravokotnik: 5; 0 .. 6; 1 | modra
napis: 0,5; 0,5 | 1 | sredina | debelo
napis: 1,5; 0,5 | 0 | sredina
napis: 2,5; 0,5 | 1 | sredina | debelo
napis: 3,5; 0,5 | 1 | sredina | debelo
napis: 4,5; 0,5 | 0 | sredina
napis: 5,5; 0,5 | 1 | sredina | debelo
napis: 0,5; 1,5 | 32 | sredina | oranžna debelo
napis: 1,5; 1,5 | 16 | sredina | siva
napis: 2,5; 1,5 | 8 | sredina | oranžna debelo
napis: 3,5; 1,5 | 4 | sredina | oranžna debelo
napis: 4,5; 1,5 | 2 | sredina | siva
napis: 5,5; 1,5 | 1 | sredina | oranžna debelo
:::

We add $32 + 8 + 4 + 1 = 45$. So $101101_{(2)}$ is the number $45$.

**5. From decimal to binary: a sum of powers.** The way back: you write the number as a sum of different powers of $2$. Take the largest power that is not greater than the number and subtract it; repeat with the remainder. For $45$: the largest is $32$, leaving $13$; then $8$, leaving $5$; then $4$, leaving $1$; then $1$. So $45 = 32 + 8 + 4 + 1$. In the places $32$, $8$, $4$, $1$ you write ones, in the places $16$ and $2$ **zeros**: $101101_{(2)}$.

**6. From decimal to binary: repeated division by 2.** For large numbers, division is faster. Remember the division theorem: for natural numbers $a$ and $b$ there is exactly one quotient $q$ and exactly one remainder $r$ such that

$$a = q \cdot b + r, \quad 0 \le r < b$$

For $b = 2$ the remainder $r$ can only be $0$ or $1$, so exactly a binary digit. Why is it the **last** digit? All the place values except $1$ are even, so a number is even exactly when its last digit is $0$. The quotient $q$ has all the other digits, just moved one place to the right: $45 = 101101_{(2)}$ divided by $2$ gives the quotient $22 = 10110_{(2)}$ and the remainder $1$, so the final digit simply drops off. That is why you divide the quotient by $2$ again and so get the second-to-last digit. You repeat until you get the quotient $0$. You **read the remainders from bottom to top**, because the first remainder is the last digit.

:::premisli
A number written in binary ends in two zeros. What do you know for certain about this number? Why?
---
It is divisible by $4$. All the place values from the third place onwards ($4$, $8$, $16$ …) are multiples of $4$, and the last two places contribute nothing.
:::

**7. Why computers.** An electronic circuit most reliably distinguishes two states: there is a voltage or there is not, a pulse comes or it does not. Noise in a signal from Mars can distort “a little voltage” into “medium”, but it can hardly change “nothing” into “everything”. That is why probes, phones and computers write numbers in binary. With $k$ bits you can write the numbers from $0$ to $2^k - 1$, that is $2^k$ different numbers, just as a set with $k$ elements has $2^k$ subsets: each bit is a “yes or no” decision.

## Rešeni primeri

### Example 1 (easier): a message from a probe

A probe reports how many photographs it has taken with the binary number $101101_{(2)}$. How many photographs is this?

**Podatki:** binary number $101101_{(2)}$
**Iščemo:** the number of photographs in decimal

:::formula
$n = a_5 \cdot 2^5 + a_4 \cdot 2^4 + a_3 \cdot 2^3 + a_2 \cdot 2^2 + a_1 \cdot 2 + a_0$
:::

**Rešitev:**

1. The place values from the left: $32$, $16$, $8$, $4$, $2$, $1$, because the number has six digits.
2. We substitute the digits: $1 \cdot 32 + 0 \cdot 16 + 1 \cdot 8 + 1 \cdot 4 + 0 \cdot 2 + 1 \cdot 1 = 45$.
3. Answer: the probe took $45$ photographs.

### Example 2: division by 2

In one week a telescope detected $89$ meteors. Write $89$ in the binary system.

**Podatki:** $a = 89$ (decimal), base $b = 2$
**Iščemo:** the number $89$ in binary

:::formula
Repeated division: $a = q \cdot 2 + r$ with $r \in \{0, 1\}$; we read the remainders from bottom to top.
:::

**Rešitev:**

1. $89 = 44 \cdot 2 + 1$, remainder $1$ (the last digit; $89$ is odd).
2. $44 = 22 \cdot 2 + 0$, remainder $0$.
3. $22 = 11 \cdot 2 + 0$, remainder $0$.
4. $11 = 5 \cdot 2 + 1$, remainder $1$.
5. $5 = 2 \cdot 2 + 1$, remainder $1$.
6. $2 = 1 \cdot 2 + 0$, remainder $0$.
7. $1 = 0 \cdot 2 + 1$, remainder $1$; the quotient is $0$, so we stop.
8. We read the remainders from the last to the first: $1011001_{(2)}$.
9. Check with the place values: $64 + 16 + 8 + 1 = 89$.
10. Answer: we write $89$ meteors as $1011001_{(2)}$.

### Example 3 (harder): how many bits are enough

A sensor on a probe sends the distance in kilometres as a binary number with $8$ digits (eight bits; there may be zeros at the front). What is the largest number it can send? Can it send a distance of $300$ km?

**Podatki:** $k = 8$ bits, distance $300$ km
**Iščemo:** the largest number with $8$ bits; whether $300$ km can be sent

:::formula
The largest binary number with $k$ digits is all ones: $2^k - 1$.
:::

**Rešitev:**

1. The largest is $11111111_{(2)}$, all ones.
2. We add up the place values: $128 + 64 + 32 + 16 + 8 + 4 + 2 + 1 = 255$. Faster: the number that is $1$ larger would be $100000000_{(2)}$, which is $2^8 = 256$, so $2^8 - 1 = 255$.
3. Because $300 > 255$, eight bits are not enough.
4. How many digits would we need? We have $256 \le 300 < 512$, so the leading digit is in the place with value $256 = 2^8$, which is the ninth place.
5. We check with a sum of powers: $300 = 256 + 32 + 8 + 4$, so $100101100_{(2)}$, which really has $9$ digits.
6. Answer: with $8$ bits it can send at most $255$; for $300$ km it needs $9$ bits.

### Example 4: your turn – a sum of powers

A thermometer on a probe measured $58$ degrees above an agreed zero. Write $58$ in the binary system using a sum of powers of $2$.

**Podatki:** $58$ (decimal)
**Iščemo:** the number in binary

:::formula
Subtract the largest powers of $2$ that are not greater than the remainder; in the places of unused powers write $0$.
:::

**Rešitev:**

1. The largest power that is not greater than $58$ is $32$: $58 - 32 = 26$.
2. The next is $16$: $26 - 16 = 10$.
3. Continue with the remainder $10$ and write the digits for the places $32$, $16$, $8$, $4$, $2$, $1$.

:::premisli
How is the number $58$ written in binary?
---
$10 = 8 + 2$, so $58 = 32 + 16 + 8 + 2$. The places $4$ and $1$ get a zero: $111010_{(2)}$.
:::

## Pogoste napake

- **Remainders from top to bottom.** When dividing, a student writes the remainders in the order in which they were obtained. For $89$ this gives $1001101_{(2)}$, but that is $77$. The first remainder is the **last** digit, so read from bottom to top.
- **Place values starting from 2.** A student starts at the far right with $2$ instead of $1$ and all the values are twice too large: $101101_{(2)}$ gives $90$ instead of $45$. The rightmost place is $2^0 = 1$.
- **Forgotten zeros.** From $40 = 32 + 8$ a student writes $11_{(2)}$, which is only $3$. Every missing power between $32$ and $1$ gets a zero: $101000_{(2)}$.
- **Adding instead of doubling.** The place values are not $1, 2, 3, 4$ or $2, 4, 6, 8$ but $1, 2, 4, 8, 16$: each is **twice** the previous one.
- **Reading a binary number as a decimal.** If you read $1100_{(2)}$ as “one thousand one hundred”, you think it is a large number. In fact it is $8 + 4 = 12$. So never leave out the mark $_{(2)}$.

## Povzetek

- The **binary system** has base $2$ and digits $0$, $1$ (**bit**). Written: $1011_{(2)}$.
- The **place values** from the right are $1, 2, 4, 8, 16, 32, 64, 128$ …, that is $2^0, 2^1, 2^2, \dots$
- **From binary to decimal:** add up the place values above the ones.
- **From decimal to binary**, method (a): write the number as a sum of the largest powers of $2$; missing powers get $0$.
- Method (b): divide repeatedly by $2$ using the theorem $a = q \cdot b + r$; read the remainders from bottom to top.
- The **last digit** is the remainder on division by $2$: $0$ for an even number, $1$ for an odd one.
- With $k$ bits you can write the numbers from $0$ to $2^k - 1$.

## Ponovitev

**Formule**
- Place values from the right: $2^0, 2^1, 2^2, \dots = 1, 2, 4, 8, \dots$ (learn by heart)
- $1011_{(2)} = 8 + 2 + 1 = 11$ (learn by heart)
- Division with remainder: $a = q \cdot 2 + r$, $r \in \{0, 1\}$ (learn by heart)
- With $k$ bits: the numbers from $0$ to $2^k - 1$ (learn by heart)

**Postopek**
1. From binary: above the digits write $1, 2, 4, 8, \dots$ from the right.
2. Add up the place values above the ones.
3. To binary: divide repeatedly by $2$ and write down the remainders.
4. Read the remainders from bottom to top (or write a sum of powers of $2$).
5. Check by converting back to decimal.

**Pazi na**
- Read the remainders from bottom to top: the first remainder is the last digit.
- The rightmost place is $2^0 = 1$, not $2$.
- Missing powers get a zero: $40 = 101000_{(2)}$.

## Za maturo

### Question 1 (Higher Level): shorter structured question, 7 marks, Paper 1 (no calculator)

A counter at the entrance to a museum shows the number of visitors in the binary system. At noon it showed $1110011_{(2)}$. In the whole day $200$ visitors came.

a) How many visitors came before noon? Write the result in decimal. (2 marks)
b) Write the number $200$ in the binary system using repeated division by $2$. (2 marks)
c) How many visitors came in the afternoon? Write the result in decimal and in binary. (2 marks)
d) Using only the binary number from b), justify whether the number $200$ is divisible by $8$. (1 mark)

**Rešitev:**

1. a) The number has $7$ digits, and the place values from the left are $64$, $32$, $16$, $8$, $4$, $2$, $1$. The ones are in the places $64$, $32$, $16$, $2$ and $1$: $64 + 32 + 16 + 2 + 1 = 115$.
2. b) $200 = 100 \cdot 2 + 0$, $100 = 50 \cdot 2 + 0$, $50 = 25 \cdot 2 + 0$, $25 = 12 \cdot 2 + 1$, $12 = 6 \cdot 2 + 0$, $6 = 3 \cdot 2 + 0$, $3 = 1 \cdot 2 + 1$, $1 = 0 \cdot 2 + 1$.
3. b) We read the remainders from bottom to top: $200 = 11001000_{(2)}$. Check: $128 + 64 + 8 = 200$.
4. c) In the afternoon $200 - 115 = 85$ visitors came. Because $85 = 64 + 16 + 4 + 1$, $85 = 1010101_{(2)}$.
5. d) $11001000_{(2)}$ ends in three zeros. All the place values from the fourth place onwards ($8$, $16$, $32$ …) are multiples of $8$, and the last three places contribute nothing. So $200$ is divisible by $8$.
6. Answer: $115$ visitors came before noon and $85 = 1010101_{(2)}$ in the afternoon; $200 = 11001000_{(2)}$ is divisible by $8$.

**Točkovanje:** a) 1 mark for the correct place values, 1 mark for $115$; b) 1 mark for the correct sequence of divisions with remainders, 1 mark for $11001000_{(2)}$; c) 1 mark for $85$, 1 mark for $1010101_{(2)}$; d) 1 mark for the justification with three final zeros.

### Question 2 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

A school gives each student a card number. The numbers are written in binary with the same number of bits (there may be zeros at the front) and start at $0$.

a) How many different numbers can we write with $9$ bits? Which is the largest? Write it in decimal. (2 marks)
b) The school has $700$ students, who get the numbers from $0$ to $699$. What is the smallest number of bits it needs? Justify your answer. (2 marks)
c) A student has a card with the number $1001011010_{(2)}$. Convert it to the decimal system. (2 marks)
d) Write the largest number $699$ in the binary system using repeated division by $2$. (2 marks)
e) Without converting, write in binary the number that is twice the student's number from c). Justify the rule using $n = a_k \cdot 2^k + \dots + a_1 \cdot 2 + a_0$. (2 marks)

**Rešitev:**

1. a) Each of the $9$ bits is $0$ or $1$, so there are $2^9 = 512$ different numbers. The largest is all ones, $111111111_{(2)} = 2^9 - 1 = 511$.
2. b) With $9$ bits there are only $512$ numbers, which is less than $700$. With $10$ bits there are $2^{10} = 1\,024 \ge 700$ numbers, and the largest is $1\,023 \ge 699$. The school needs at least $10$ bits.
3. c) The place values of the ten-digit number from the left are $512$, $256$, $128$, $64$, $32$, $16$, $8$, $4$, $2$, $1$. The ones are in the places $512$, $64$, $16$, $8$ and $2$: $512 + 64 + 16 + 8 + 2 = 602$.
4. d) $699 = 349 \cdot 2 + 1$, $349 = 174 \cdot 2 + 1$, $174 = 87 \cdot 2 + 0$, $87 = 43 \cdot 2 + 1$, $43 = 21 \cdot 2 + 1$, $21 = 10 \cdot 2 + 1$, $10 = 5 \cdot 2 + 0$, $5 = 2 \cdot 2 + 1$, $2 = 1 \cdot 2 + 0$, $1 = 0 \cdot 2 + 1$.
5. d) We read the remainders from bottom to top: $699 = 1010111011_{(2)}$. Check: $512 + 128 + 32 + 16 + 8 + 2 + 1 = 699$.
6. e) If $n = a_k \cdot 2^k + \dots + a_1 \cdot 2 + a_0$, then $2n = a_k \cdot 2^{k+1} + \dots + a_1 \cdot 2^2 + a_0 \cdot 2 + 0$. Each digit moves one place to the left, and $0$ comes into the last place.
7. e) So twice the number $1001011010_{(2)}$ is $10010110100_{(2)}$. Check: $1\,024 + 128 + 32 + 16 + 4 = 1\,204 = 2 \cdot 602$.
8. Answer: with $9$ bits there are $512$ numbers, the largest is $511$; the school needs $10$ bits; the student has the number $602$; $699 = 1010111011_{(2)}$; twice the number $602$ is $10010110100_{(2)}$.

**Točkovanje:** a) 1 mark for $512$ numbers, 1 mark for $511$; b) 1 mark for the comparison $2^9 = 512 < 700 \le 2^{10}$, 1 mark for $10$ bits; c) 1 mark for the correct place values, 1 mark for $602$; d) 1 mark for the correct sequence of divisions with remainders, 1 mark for $1010111011_{(2)}$; e) 1 mark for $10010110100_{(2)}$, 1 mark for the justification using $2n$.

### Oral question 1

:::premisli
(Higher Level) How is the binary number system built, and how do we calculate the value of a number written in binary?
---
The binary system has base $2$ and only two digits, $0$ and $1$. From right to left the place values are powers of $2$: $2^0 = 1$, $2^1 = 2$, $2^2 = 4$ and so on, each twice the previous one. A number written $a_k \dots a_1 a_0$ has the value $n = a_k \cdot 2^k + \dots + a_1 \cdot 2 + a_0$. So we get the value by adding up the place values in the places where there is a one.
:::

### Oral question 2

:::premisli
(Higher Level) Describe the conversion of a decimal number to the binary system by repeated division by $2$ and justify the procedure.
---
We divide the number by $2$ with a remainder using the theorem $a = q \cdot 2 + r$, where the remainder $r$ is $0$ or $1$. The remainder is the last binary digit, because all the place values except $1$ are even. The quotient has the other digits, moved one place to the right, so we divide it by $2$ again and get the second-to-last digit. We repeat the procedure until the quotient is $0$, and we read the remainders from the last to the first.
:::

### Oral question 3

:::premisli
(Higher Level) How many different numbers can we write with $k$ bits and which is the largest? Justify your answer.
---
With $k$ bits we can write the numbers from $0$ to $2^k - 1$, that is $2^k$ different numbers. Each bit is $0$ or $1$ independently of the others, so the total number of ways of filling the places is $2 \cdot 2 \cdots 2 = 2^k$. The largest is the number made of all ones. If we add $1$ to it, we get a one with $k$ zeros, which is $2^k$, so the largest number is $2^k - 1$.
:::

## Drugače: Korak za korakom s številkami

Let us convert $150$ and check.

**Division by 2.** In each row we divide the quotient from the previous row:

| dividend | quotient | remainder |
|---|---|---|
| $150$ | $75$ | $0$ |
| $75$ | $37$ | $1$ |
| $37$ | $18$ | $1$ |
| $18$ | $9$ | $0$ |
| $9$ | $4$ | $1$ |
| $4$ | $2$ | $0$ |
| $2$ | $1$ | $0$ |
| $1$ | $0$ | $1$ |

We read the remainders from the bottom row upwards: $10010110_{(2)}$.

**Check.** The number has $8$ digits, so the place value of the leftmost one is $2^7 = 128$. The ones are in the places $128$, $16$, $4$ and $2$: $128 + 16 + 4 + 2 = 150$. It matches.

**Checking the last digit.** $150$ is even, so the number ends in $0$. This matches too.

## Drugače: Kot zgodba

The astronaut Eva has been on a space station for half a year. She has no calendar on the wall, because everything stuck there comes off and floats away. So she counts the days of the mission on the fingers of one hand. A finger that is stretched out means $1$, a bent one means $0$. The little finger is worth $1$, the ring finger $2$, the middle finger $4$, the index finger $8$, the thumb $16$.

On the first day she stretches out her little finger. On the second day she bends the little finger and stretches out the ring finger: this is $10_{(2)}$. On the third day she stretches out both. On the fourth day she bends both and stretches out the middle finger. In this way she “carries” every day like a car's mileage counter, except that each wheel has only two states.

When all the fingers are stretched out, it is day $16 + 8 + 4 + 2 + 1 = 31$. So one hand is enough for a month. When she uses the other hand as well, ten fingers count up to $2^{10} - 1 = 1023$ days, which is enough for almost three years in space. At this point Matic would probably admit that $0$ and $1$ are not so little after all.

## Preveri se

? Which statement about place values in the binary system is correct?
- The rightmost place has the value $2$.
~ The rightmost place is $2^0 = 1$, just as the rightmost place in the decimal system is the ones place.
- The place values are $1, 10, 100, 1000$ …
~ These are the place values of the decimal system. In binary they are only the way the numbers $1, 2, 4, 8$ are written.
+ Each place value is twice the one to its right.
- The place values are $1, 2, 3, 4$ …
~ The values do not increase by $1$; they double: $1, 2, 4, 8$ …
> The place values are powers of $2$: $1, 2, 4, 8, 16$ …; each is twice the previous one.

? (no calculator) Convert $110110_{(2)}$ to the decimal system.
= 54 | 0
~ 108 | You started with the place value $2$ instead of $1$, so the result is twice too large.
~ 27 | You read the digits in reverse order ($011011_{(2)}$). The rightmost digit has the value $1$.
> The ones are in the places $32$, $16$, $4$ and $2$: $32 + 16 + 4 + 2 = 54$.

? Luka converted the number $22$ by division: $22 = 11 \cdot 2 + 0$, $11 = 5 \cdot 2 + 1$, $5 = 2 \cdot 2 + 1$, $2 = 1 \cdot 2 + 0$, $1 = 0 \cdot 2 + 1$. He wrote: “So $22 = 01101_{(2)}$.” Where is the mistake?
- The very first division is wrong, because $22$ is not divisible by $2$.
~ $22$ is even, so the remainder $0$ is correct.
- When dividing $5$ by $2$ the remainder should be $0$.
~ $5 = 2 \cdot 2 + 1$, the remainder $1$ is correct.
+ He read the remainders from top to bottom; the correct answer is $10110_{(2)}$.
- Only the zero at the front is wrong; without it the number is correct.
~ Without the zero you get $1101_{(2)} = 13$, not $22$. The mistake is in the order of the remainders.
> The first remainder is the last digit. From bottom to top: $10110_{(2)}$, check $16 + 4 + 2 = 22$.

? Which number is the largest?
- $111111_{(2)}$
~ It has the most ones, but it is $32 + 16 + 8 + 4 + 2 + 1 = 63$. One higher place value outweighs all the lower ones together.
+ $1000000_{(2)}$
- $60$
~ This is the decimal $60$, which is less than $64$.
- $1100_{(2)}$
~ Do not read it as “one thousand one hundred”: $1100_{(2)} = 8 + 4 = 12$.
> $1000000_{(2)} = 2^6 = 64$, which is more than $63$, $60$ and $12$.

? On the receiver of a message from a probe there is a row of seven lights. A light that is on means $1$, one that is off means $0$. Which decimal number did the probe send?
:::risba skica
opis: A row of seven round lights from left to right. Below each is written whether it is on (1) or off (0): 1, 1, 0, 0, 1, 0, 1.
območje: 0; 0 .. 7; 1,6
enota: 40
krog: 0,5; 1 | 0,35 | oranžna polno
krog: 1,5; 1 | 0,35 | oranžna polno
krog: 2,5; 1 | 0,35 | siva
krog: 3,5; 1 | 0,35 | siva
krog: 4,5; 1 | 0,35 | oranžna polno
krog: 5,5; 1 | 0,35 | siva
krog: 6,5; 1 | 0,35 | oranžna polno
napis: 0,5; 0,3 | 1 | sredina | debelo
napis: 1,5; 0,3 | 1 | sredina | debelo
napis: 2,5; 0,3 | 0 | sredina
napis: 3,5; 0,3 | 0 | sredina
napis: 4,5; 0,3 | 1 | sredina | debelo
napis: 5,5; 0,3 | 0 | sredina
napis: 6,5; 0,3 | 1 | sredina | debelo
:::
= 101 | 0
~ 83 | You read from right to left. The rightmost light has the value $1$, the leftmost $64$.
~ 202 | You started with the value $2$ instead of $1$, so the result is twice too large.
> $1100101_{(2)}$: the ones are in the places $64$, $32$, $4$ and $1$, so $64 + 32 + 4 + 1 = 101$.

<<RACUN
vrednost: 8+4+2+1 | 15
vrednost: 1*2^5+0*2^4+1*2^3+1*2^2+0*2+1 | 45
vrednost: 44*2+1 | 89
vrednost: 64+16+8+1 | 89
vrednost: 2^8-1 | 255
vrednost: 256+32+8+4 | 300
vrednost: 32+16+8+2 | 58
vrednost: 64+8+4+1 | 77
vrednost: 32+16+4+2 | 54
vrednost: 16+4+2 | 22
vrednost: 64+32+4+1 | 101
vrednost: 128+16+4+2 | 150
vrednost: 2^10-1 | 1023
vrednost: 32+16+8+4+2+1 | 63
vrednost: 64+32+16+2+1 | 115
vrednost: 128+64+8 | 200
vrednost: 200-115 | 85
vrednost: 64+16+4+1 | 85
vrednost: 200/8 | 25
vrednost: 2^9 | 512
vrednost: 2^9-1 | 511
vrednost: 2^10 | 1024
vrednost: 512+64+16+8+2 | 602
vrednost: 512+128+32+16+8+2+1 | 699
vrednost: 2*602 | 1204
vrednost: 1024+128+32+16+4 | 1204
>>

:::simboli
n | natural number (decimal) | | |
a_0, a_1, a_2, a_3, a_4, a_5, a_k | binary digits | | | each is $0$ or $1$; $a_0$ is the rightmost
k | index of the place (we count from $0$ on the right) or number of bits | | | the digit $a_k$ has place value $2^k$
a | dividend | a = q \cdot b + r | |
b | divisor (in conversion $b = 2$) | | |
q | quotient | | |
r | remainder | | | $0 \le r < b$; for $b = 2$ it is $0$ or $1$
:::
