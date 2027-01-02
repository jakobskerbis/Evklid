---
izvirnik: d33cd1cd84bd
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The match is level, and coach Tine's team has one more free throw. Tine has to choose the shooter. In training Ana scored $7$ throws out of $12$, Maja $5$ out of $8$. Is Ana, who scored more, the better one?

Not necessarily, since Ana also threw more. What counts is the **proportion** of successful throws: $7 : 12$ for Ana and $5 : 8$ for Maja. For Maja the calculator shows $0.625$, for Ana $0.58333\ldots$, and the threes just keep repeating. So Maja is better, although she scored fewer.

Tine now has three questions. How do we write a quotient that is not an integer? Why do the decimals of $7 : 12$ not end? How do we compare two such quotients? In the set $\mathbb{Z}$ there are no such quotients: even the equation $3x = 1$ has no solution in it. We need a set in which division (except by $0$) always works. These are the **rational numbers**, which we denote by $\mathbb{Q}$ (from the word *quotient*).

## Razlaga

**1. What a rational number is.** Ana's proportion is the quotient $7 : 12$, which we write as a **fraction** $\dfrac{7}{12}$. A rational number is any number that we can write as a fraction $\dfrac{a}{b}$, where $a$ is an integer and $b$ a natural number:

$$\mathbb{Q} = \left\{ \frac{a}{b} \mid a \in \mathbb{Z},\ b \in \mathbb{N} \right\}$$

We call the number $a$ the **numerator** and the number $b$ the **denominator**. The denominator must not be $0$, because we do not divide by $0$. Every integer is also rational, since for example $5 = \dfrac{5}{1}$ and $-3 = \dfrac{-3}{1}$. So we have the chain of sets

$$\mathbb{N} \subset \mathbb{Z} \subset \mathbb{Q}.$$

**2. Equivalent fractions, simplifying and equality of fractions.** It may seem that fractions written with different numbers cannot be equal. But scoring $1$ out of $2$ throws is just as good as $3$ out of $6$. The same number can be written in many ways: $\dfrac{1}{2} = \dfrac{2}{4} = \dfrac{3}{6}$. We get an **equivalent fraction** if we multiply the numerator and the denominator by the same number (different from $0$). We **simplify** a fraction if we divide them by the same number. The value does not change. Two fractions are equal when

$$\frac{a}{b} = \frac{c}{d} \iff a \cdot d = b \cdot c.$$

The fractions $\dfrac{6}{9}$ and $\dfrac{10}{15}$ are equal, because $6 \cdot 15 = 90 = 9 \cdot 10$. A fraction is **in its lowest terms** if the numerator and the denominator are coprime, that is, if their highest common factor (HCF) is $D(a,b) = 1$. We simplify by the HCF, written D(a, b): $D(18, 30) = 6$, so $\dfrac{18}{30} = \dfrac{3}{5}$. We write the sign in front of the fraction or in the numerator; the denominator should be positive: $-\dfrac{3}{5} = \dfrac{-3}{5}$.

**3. Calculating with fractions.** It is most tempting to add the numerators and the denominators: $\dfrac{1}{2} + \dfrac{1}{3} = \dfrac{2}{5}$ (wrong). The result $0.4$ is smaller than $\dfrac{1}{2}$, so it cannot be right. A half and a third are pieces of different sizes. First we write them with pieces of the same size, with a **common denominator**: $\dfrac{3}{6} + \dfrac{2}{6} = \dfrac{5}{6}$. The **reciprocal** of the fraction $\dfrac{c}{d}$ (for $c \neq 0$) is $\dfrac{d}{c}$, since their product is $1$.

- **Sum and difference**, common denominator: $\dfrac{a}{b} \pm \dfrac{c}{d} = \dfrac{ad \pm bc}{bd}$. Example: $\dfrac{1}{2} + \dfrac{1}{3} = \dfrac{3 + 2}{6} = \dfrac{5}{6}$.
- **Product**, numerator times numerator, denominator times denominator: $\dfrac{a}{b} \cdot \dfrac{c}{d} = \dfrac{ac}{bd}$. Example: $\dfrac{2}{3} \cdot \dfrac{3}{8} = \dfrac{6}{24} = \dfrac{1}{4}$.
- **Quotient**, we multiply by the reciprocal: $\dfrac{a}{b} : \dfrac{c}{d} = \dfrac{a}{b} \cdot \dfrac{d}{c}$, $c \neq 0$. Example: $\dfrac{3}{4} : \dfrac{9}{8} = \dfrac{3}{4} \cdot \dfrac{8}{9} = \dfrac{2}{3}$.

For the common denominator it is best to take the **lowest common multiple** (LCM), written $v(b,d)$, so that the numbers are smaller. Always simplify the result. A fraction with a numerator greater than its denominator can be written as a **mixed number**: $\dfrac{19}{12} = 1\dfrac{7}{12}$, which means $1 + \dfrac{7}{12}$ (not a product!). The sum, difference, product and quotient of two rational numbers (for the quotient the divisor is not $0$) are again rational numbers. So in $\mathbb{Q}$ division always works, in $\mathbb{Z}$ it does not.

**4. Decimal form.** Many people think that every division ends sooner or later, like $5 : 8 = 0.625$. With Ana it did not. We convert a fraction to a decimal number by dividing the numerator by the denominator. We get two kinds of decimal form:

- **terminating** decimal form: $\dfrac{3}{8} = 0.375$,
- **recurring** decimal form, where a group of digits repeats endlessly: $\dfrac{1}{3} = 0.333\ldots = 0{,}\overline{3}$ and $\dfrac{5}{11} = 0{,}\overline{45}$. The bar marks the **recurring block**. If the recurring block does not start immediately after the decimal point, we call the digits before it the non-recurring part: $\dfrac{1}{6} = 0.1\overline{6}$.

Every rational number has a terminating or recurring decimal form. When does it terminate? When a fraction **in its lowest terms** has only the primes $2$ and $5$ (or none) in the denominator. Then we can write it as an equivalent fraction with a denominator of $10$, $100$, $1000$, …, which are products of twos and fives only, e.g. $\dfrac{3}{8} = \dfrac{375}{1000}$. We call such a fraction a **decimal fraction**. The fraction $\dfrac{5}{12}$ is recurring, because $12 = 2 \cdot 2 \cdot 3$ and the prime $3$ occurs. Careful: the fraction $\dfrac{9}{15}$ has the factor $3$ in the denominator, but we can simplify it to $\dfrac{3}{5} = 0.6$, so it terminates. Always simplify first.

In the simulation below (“Recurring decimal form”) set the numerator to $1$ and the denominator first to $8$, then to $7$. Watch the column of remainders: with $8$ the remainder $0$ comes up and the division stops, while with $7$ the remainder $1$ returns after six steps and the digits start to repeat.

:::premisli
The denominator of the fraction $\dfrac{21}{28}$ is $28 = 2 \cdot 2 \cdot 7$. Predict: will the decimal form be terminating or recurring?
---
Terminating. The fraction is not in its lowest terms: $D(21, 28) = 7$, so $\dfrac{21}{28} = \dfrac{3}{4} = 0.75$. The seven disappears when we simplify; the rule holds only for the simplified denominator.
:::

**5. From decimal form back to a fraction.** The converse also holds: every terminating or recurring decimal number is rational:

- A terminating number: $0.35 = \dfrac{35}{100} = \dfrac{7}{20}$.
- A purely recurring number, e.g. $x = 2{,}\overline{18}$: the recurring block has two digits, so we multiply by $100$ to make the “tails” (the endless strings of digits after the decimal point) match: $100x = 218{,}\overline{18}$. We subtract $x$: $99x = 216$, so $x = \dfrac{216}{99} = \dfrac{24}{11}$.
- A mixed recurring number, e.g. $x = 0.1\overline{6}$: we multiply by $10$ and by $100$: $10x = 1{,}\overline{6}$ and $100x = 16{,}\overline{6}$. We subtract: $90x = 15$, so $x = \dfrac{15}{90} = \dfrac{1}{6}$.

In general: we multiply the number by two of the numbers $1$, $10$, $100$, … They differ by as many zeros as there are digits in the recurring block, so the “tails” match and disappear when we subtract.

**A proportion as a percentage.** One per cent is one hundredth: $1\,\% = \dfrac{1}{100} = 0.01$. To get a percentage, we write the proportion as a decimal number and multiply it by $100$: Maja's proportion is $\dfrac{5}{8} = 0.625 = 62.5\,\%$, and Ana's $\dfrac{7}{12} = 0.58\overline{3} \approx 58.3\,\%$. Conversely: $35\,\% = \dfrac{35}{100} = \dfrac{7}{20}$, so $35\,\%$ of $60$ is equal to $\dfrac{7}{20} \cdot 60 = 21$. You will take percentages further in the lesson on interest.

**6. Order.** When comparing we easily fall for two shortcuts: “$0.35 > 0.4$, because $35 > 4$” and “$-\dfrac{1}{2} > -\dfrac{1}{3}$, because $\dfrac{1}{2} > \dfrac{1}{3}$”. Both are wrong. For any rational numbers $p$ and $q$ exactly one of the possibilities holds: $p < q$, $p = q$ or $p > q$. On the number line the smaller number is to the left of the greater one:

$$-1 \;<\; -\tfrac{1}{2} \;<\; -\tfrac{1}{3} \;<\; 0 \;<\; 0.35 \;<\; 0.4 \;<\; 1$$

We draw the fraction $\dfrac{a}{b}$ on the line by dividing the unit into $b$ equal parts and measuring off $|a|$ such parts from $0$: to the right if the number is positive, to the left if it is negative (Example 5).

How do we compare?

- With the same positive denominator, the greater fraction is the one with the greater numerator: $\dfrac{3}{7} < \dfrac{5}{7}$.
- With the same positive numerator, the greater fraction is the one with the smaller denominator: $\dfrac{1}{8} < \dfrac{1}{5}$.
- In general for $b, d > 0$: $\dfrac{a}{b} < \dfrac{c}{d} \iff a \cdot d < b \cdot c$.
- We compare decimal numbers from the left: first we make the number of decimal places equal ($0.4 = 0.40$), then we compare.

:::premisli
Tine compares $\dfrac{7}{12}$ and $\dfrac{5}{8}$ without a calculator: $7 \cdot 8 = 56$ and $12 \cdot 5 = 60$. Why may he compare these products instead of the fractions, and why does the rule require $b, d > 0$?
---
We multiply both sides of the inequality by the same positive number $12 \cdot 8 = 96$. From $\dfrac{7}{12}$ we get $7 \cdot 8 = 56$, and from $\dfrac{5}{8}$ we get $12 \cdot 5 = 60$. Multiplying by a positive number does not change the order, so $\dfrac{7}{12} < \dfrac{5}{8}$, because $56 < 60$: Maja's proportion is greater. With a negative $bd$ the inequality would be reversed, so we require $b, d > 0$ (we take positive denominators).
:::

The rational numbers are **dense**: between two different numbers $p < q$ there is at least their average $\dfrac{p+q}{2}$, e.g. $\dfrac{5}{12}$ between $\dfrac{1}{3}$ and $\dfrac{1}{2}$. So there is no “next” rational number, whereas with integers $5$ comes after $4$.

**7. Laws of arithmetic operations.** For all rational numbers $p$, $q$ and $r$ the same laws hold as for integers:

- commutativity: $p + q = q + p$ and $p \cdot q = q \cdot p$,
- associativity: $(p + q) + r = p + (q + r)$ and $(p \cdot q) \cdot r = p \cdot (q \cdot r)$,
- distributivity: $p \cdot (q + r) = p \cdot q + p \cdot r$,
- identity elements: $p + 0 = p$ and $p \cdot 1 = p$,
- opposite number: $p + (-p) = 0$; reciprocal: $p \cdot \dfrac{1}{p} = 1$ for $p \neq 0$.

The laws hold because we calculate with fractions through their numerators and denominators, which are integers. So $\dfrac{a}{b} \cdot \dfrac{c}{d} = \dfrac{a \cdot c}{b \cdot d} = \dfrac{c \cdot a}{d \cdot b} = \dfrac{c}{d} \cdot \dfrac{a}{b}$. Only the reciprocal is new: in $\mathbb{Z}$ only $1$ and $-1$ have one, while in $\mathbb{Q}$ every number except $0$ does. Subtraction and division are not commutative: $\dfrac{1}{2} : \dfrac{1}{4} = 2$, but $\dfrac{1}{4} : \dfrac{1}{2} = \dfrac{1}{2}$.

The laws shorten calculations. With commutativity and associativity: $\dfrac{5}{6} + \dfrac{2}{9} + \dfrac{1}{6} = \left(\dfrac{5}{6} + \dfrac{1}{6}\right) + \dfrac{2}{9} = 1 + \dfrac{2}{9} = \dfrac{11}{9}$. With distributivity: $\dfrac{3}{7} \cdot \dfrac{5}{8} + \dfrac{3}{7} \cdot \dfrac{3}{8} = \dfrac{3}{7} \cdot \left(\dfrac{5}{8} + \dfrac{3}{8}\right) = \dfrac{3}{7} \cdot 1 = \dfrac{3}{7}$.

## Rešeni primeri

### Example 1 (easier)

A pancake recipe needs $\dfrac{3}{4}$ of a litre of milk for the batter and $\dfrac{5}{6}$ of a litre of milk for the filling. How many litres of milk do you need altogether? Write the result as a fraction and as a mixed number.

**Podatki:** milk for the batter $\dfrac{3}{4}\,\text{l}$, milk for the filling $\dfrac{5}{6}\,\text{l}$
**Iščemo:** the total amount of milk $V$ (fraction and mixed number)

:::formula
We write the fractions with the common denominator $v$ (the lowest common multiple of the denominators) and add the numerators: $\dfrac{a}{b} + \dfrac{c}{d} = \dfrac{a' + c'}{v}$, where $a'$ and $c'$ are the numerators of the equivalent fractions
:::

**Rešitev:**

1. The lowest common multiple of the numbers $4$ and $6$ is $v(4{,}6) = 12$.
2. We write equivalent fractions: $\dfrac{3}{4} = \dfrac{3 \cdot 3}{4 \cdot 3} = \dfrac{9}{12}$ and $\dfrac{5}{6} = \dfrac{5 \cdot 2}{6 \cdot 2} = \dfrac{10}{12}$.
3. We add: $V = \dfrac{9}{12} + \dfrac{10}{12} = \dfrac{19}{12}$. The fraction is in its lowest terms, because $19$ is prime and does not divide the number $12$.
4. Mixed number: $19 = 1 \cdot 12 + 7$, so $\dfrac{19}{12} = 1\dfrac{7}{12}$.
5. Answer: altogether you need $\dfrac{19}{12}\,\text{l} = 1\dfrac{7}{12}\,\text{l}$ of milk, which is approximately $1.58\,\text{l}$.

### Example 2 (medium)

Write Ana's proportion of successful throws $\dfrac{7}{12}$ from the introduction as a decimal number. First justify whether the decimal form will be terminating or recurring, then carry out the division.

**Podatki:** the proportion $\dfrac{7}{12}$ ($7$ successful out of $12$ throws)
**Iščemo:** the decimal form of the number $\dfrac{7}{12}$ and its type (terminating or recurring)

:::formula
A fraction in its lowest terms has a terminating decimal form exactly when its denominator contains only the primes $2$ and $5$; otherwise the form is recurring. We get the decimal form by the division $a : b$.
:::

**Rešitev:**

1. The numbers $7$ and $12$ are coprime, so the fraction is in its lowest terms.
2. Factorisation of the denominator: $12 = 2 \cdot 2 \cdot 3$. The prime $3$ occurs, so the decimal form will be **recurring**.
3. We divide (long division): $7 : 12 = 0{,}\ldots$ At each step we write a zero after the remainder.
   - $70 : 12 = 5$, remainder $70 - 60 = 10$,
   - $100 : 12 = 8$, remainder $100 - 96 = 4$,
   - $40 : 12 = 3$, remainder $40 - 36 = 4$.
4. The remainder $4$ has come up again, so the digit $3$ will repeat endlessly.
5. Answer: $\dfrac{7}{12} = 0.58333\ldots = 0.58\overline{3}$. The decimal form is recurring with the non-recurring part $58$ and the recurring block $3$.

### Example 3 (harder)

At a five-a-side football tournament the teams are compared by their average goal difference per match (goals scored minus goals conceded, divided by the number of matches). Team A has $\dfrac{3}{5}$, team B $-\dfrac{2}{3}$, team C $0{,}\overline{6}$, team D $-0.7$ and team E $\dfrac{5}{8}$. Arrange the teams from worst to best.

**Podatki:** A: $\dfrac{3}{5}$, B: $-\dfrac{2}{3}$, C: $0{,}\overline{6}$, D: $-0.7$, E: $\dfrac{5}{8}$ (unit: goals per match)
**Iščemo:** the order of the teams from the smallest to the largest goal difference

:::formula
We convert the recurring number to a fraction and write all the numbers with a common denominator $v > 0$; with the same positive denominator the greater number is the one with the greater numerator.
:::

**Rešitev:**

1. We convert $x = 0{,}\overline{6}$: $10x = 6{,}\overline{6}$, we subtract $x$ and get $9x = 6$, so $x = \dfrac{6}{9} = \dfrac{2}{3}$.
2. We write $-0.7 = -\dfrac{7}{10}$.
3. The lowest common multiple of the denominators $5$, $3$, $10$ and $8$ is $v = 120$.
4. We write all the numbers with the denominator $120$:
   - $\dfrac{3}{5} = \dfrac{72}{120}$,
   - $-\dfrac{2}{3} = -\dfrac{80}{120}$,
   - $0{,}\overline{6} = \dfrac{2}{3} = \dfrac{80}{120}$,
   - $-0.7 = -\dfrac{7}{10} = -\dfrac{84}{120}$,
   - $\dfrac{5}{8} = \dfrac{75}{120}$.
5. The numerators in order of size: $-84 < -80 < 72 < 75 < 80$.
6. We have $-0.7 < -\dfrac{2}{3} < \dfrac{3}{5} < \dfrac{5}{8} < 0{,}\overline{6}$. The numbers of teams B and C are equally far from $0$, but the minus puts B far to the left.
7. Answer: from worst to best the teams are D, B, A, E and C.

### Example 4: your turn

For a team's proportion of wins the calculator shows $0.277777\ldots$ The team played $18$ matches. Write the proportion as a fraction in its lowest terms and find out how many matches the team won.

**Podatki:** proportion of wins $x = 0.2\overline{7}$, number of matches $18$
**Iščemo:** the fraction in its lowest terms for $x$ and the number of wins

:::formula
We multiply a mixed recurring number by $10$ and by $100$ so that the “tails” match, and subtract the products.
:::

**Rešitev:**

1. The non-recurring part has one digit and the recurring block one, so we multiply by $10$ and by $100$: $10x = 2{,}\overline{7}$ and $100x = 27{,}\overline{7}$.
2. Subtract, simplify and multiply by $18$ yourself, then check:

:::premisli
Which fraction is $x$, and how many wins does the team have?
---
$100x - 10x = 27 - 2$, so $90x = 25$ and $x = \dfrac{25}{90} = \dfrac{5}{18}$. The team won $5$ matches out of $18$.
:::

### Example 5: Rational numbers on the number line

Show the numbers $\dfrac{5}{4}$, $-\dfrac{3}{4}$ and $-1.5$ on the number line.

**Podatki:** the numbers $\dfrac{5}{4}$, $-\dfrac{3}{4}$ and $-1.5$
**Iščemo:** the positions of all three numbers on the number line

:::formula
For $\dfrac{a}{b}$ we divide the unit into $b$ equal parts and measure off $|a|$ parts from $0$: to the right for a positive number, to the left for a negative one.
:::

**Rešitev:**

1. We write the decimal number as a fraction: $-1.5 = -\dfrac{3}{2} = -\dfrac{6}{4}$. All three numbers have the denominator $4$, so we divide the unit into quarters.
2. $\dfrac{5}{4}$: from $0$ we measure off $5$ quarters to the right. This is one whole and one more quarter, $\dfrac{5}{4} = 1\dfrac{1}{4}$.
3. $-\dfrac{3}{4}$: from $0$ we measure off $3$ quarters to the left.
4. $-\dfrac{6}{4}$: from $0$ we measure off $6$ quarters to the left, which is halfway between $-2$ and $-1$.

:::risba premica
opis: A number line from −2 to 2, each unit divided into quarters, with the integers labelled. The point −3/2 lies halfway between −2 and −1, the point −3/4 three quarters to the left of 0, and the point 5/4 one quarter to the right of 1.
od: -2
do: 2
korak: 0,25
oznake: 1
točka: -1,5 | −3/2 | modra
točka: -0,75 | −3/4 | modra
točka: 1,25 | 5/4 | modra
:::

5. Answer: from left to right the numbers lie in the order $-1.5 < -\dfrac{3}{4} < \dfrac{5}{4}$.

## Pogoste napake

- **Adding numerators and denominators: $\dfrac{1}{2} + \dfrac{1}{3} = \dfrac{2}{5}$.** The pieces are of different sizes, and $\dfrac{2}{5} = 0.4$ is even less than $\dfrac{1}{2}$. Correct: common denominator $6$, $\dfrac{3}{6} + \dfrac{2}{6} = \dfrac{5}{6}$.
- **Cancelling terms of a sum: $\dfrac{4 + 3}{4} = 3$.** We can cancel only common **factors** of the whole numerator and the whole denominator, not terms of a sum. Correct: $\dfrac{4 + 3}{4} = \dfrac{7}{4}$. In a product we can cancel: $\dfrac{4 \cdot 3}{4} = 3$.
- **Comparing negative fractions wrongly: $-\dfrac{1}{2} > -\dfrac{1}{3}$, because $\dfrac{1}{2} > \dfrac{1}{3}$.** The minus reverses the order. Correct: on the number line $-0.5$ is to the left of $-0.33\ldots$, so $-\dfrac{1}{2} < -\dfrac{1}{3}$.
- **Decimal numbers treated as integers: $0.35 > 0.4$, because $35 > 4$.** $0.35$ is $35$ hundredths, while $0.4$ is $40$ hundredths. Correct: make the number of decimal places equal, $0.35$ and $0.40$, then compare $35 < 40$.
- **A recurring number with the denominator $10$: $0{,}\overline{3} = \dfrac{3}{10}$.** The fraction $\dfrac{3}{10}$ is $0.3$, without repetition. Correct: $x = 0{,}\overline{3}$, $10x - x = 3$, so $9x = 3$ and $x = \dfrac{1}{3}$. For a purely recurring number the denominator before simplifying has as many nines as there are digits in the recurring block.

## Povzetek

A **rational number** has the form $\dfrac{a}{b}$, $a \in \mathbb{Z}$, $b \in \mathbb{N}$. We have:

$$\mathbb{N} \subset \mathbb{Z} \subset \mathbb{Q}$$

**Equality of fractions:**

$$\dfrac{a}{b} = \dfrac{c}{d} \iff ad = bc$$

- We **simplify** by the highest common factor (HCF); the result should be in its lowest terms.
- **Sum and difference**: common denominator.
- **Product**: $\dfrac{a}{b} \cdot \dfrac{c}{d} = \dfrac{ac}{bd}$.
- **Quotient**: multiply by the reciprocal.
- The **decimal form** is terminating or recurring.
- A fraction in its lowest terms has a terminating form exactly when it has only the primes $2$ and $5$ in the denominator.
- A **recurring number** to a fraction: multiply by $10$, $100$, … and subtract so that the “tail” disappears.

**Comparing**: common denominator or (for $b, d > 0$)

$$\dfrac{a}{b} < \dfrac{c}{d} \iff ad < bc$$

- Further left on the number line is smaller.
- **Density**: between rational numbers $p$ and $q$ there is always another one, e.g. $\dfrac{p+q}{2}$.
- In $\mathbb{Q}$ commutativity, associativity and distributivity hold.
- Every number except $0$ has a reciprocal.
- **One per cent** is one hundredth: $\dfrac{5}{8} = 62.5\,\%$.

## Ponovitev

**Formule**
- $\frac{a}{b} = \frac{c}{d} \iff ad = bc$ (learn by heart)
- $\frac{a}{b} \cdot \frac{c}{d} = \frac{ac}{bd}$, $\frac{a}{b} : \frac{c}{d} = \frac{a}{b} \cdot \frac{d}{c}$ (learn by heart)
- sum and difference: first a common denominator, ideally $v(b, d)$ (learn by heart)
- $\frac{a}{b} < \frac{c}{d} \iff ad < bc$ for $b, d > 0$ (learn by heart)
- terminating decimal form: only the primes $2$ and $5$ in the denominator of a fraction in its lowest terms (learn by heart)

**Postopek**
1. Write decimal and recurring numbers as fractions.
2. When adding find a common denominator, when dividing multiply by the reciprocal.
3. Cancel only common factors; the result should be in its lowest terms.
4. A recurring number: $x = 0{,}\overline{3}$, $10x - x = 3$, $x = \frac{1}{3}$.

**Pazi na**
- Do not add numerators and denominators: $\frac{1}{2} + \frac{1}{3} = \frac{5}{6}$.
- You cancel factors, not terms of a sum: $\frac{4 + 3}{4} = \frac{7}{4}$.
- The minus reverses the order: $-\frac{1}{2} < -\frac{1}{3}$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Write the number $0{,}\overline{135}$ as a fraction in its lowest terms. Then find out without a calculator which of the numbers $0{,}\overline{135}$ and $\dfrac{2}{15}$ is greater.

**Rešitev:**

1. Let $x = 0{,}\overline{135}$. The recurring block has three digits, so $1000x = 135{,}\overline{135}$. We subtract $x$ and get $999x = 135$.
2. $x = \dfrac{135}{999} = \dfrac{5}{37}$, we simplified by $27$, since $135 = 27 \cdot 5$ and $999 = 27 \cdot 37$.
3. We compare $\dfrac{5}{37}$ and $\dfrac{2}{15}$: the denominators are positive, $5 \cdot 15 = 75$ and $37 \cdot 2 = 74$. Since $75 > 74$, we have $\dfrac{5}{37} > \dfrac{2}{15}$.
4. Answer: $0{,}\overline{135} = \dfrac{5}{37}$, and the greater number is $0{,}\overline{135}$.

**Točkovanje:** 1 mark for the equation $999x = 135$, 1 mark for the fraction in its lowest terms $\dfrac{5}{37}$, 1 mark for a justified comparison and the correct conclusion.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

In the morning a rainwater tank was filled to $\dfrac{3}{8}$ of its capacity. During the day more water flowed in, taking up $\dfrac{5}{12}$ of the capacity of the tank. In the evening $\dfrac{2}{3}$ of the water that was in the tank at that time was used for watering.

a) What fraction of the capacity of the tank was filled just before the watering? (2 marks)
b) What fraction of the capacity of the tank was filled after the watering? Write the result as a fraction in its lowest terms. (2 marks)
c) Without dividing, justify whether the fraction from b) has a terminating or a recurring decimal form. Then write it as a decimal number. (2 marks)
d) The capacity of the tank is $360$ litres. How many litres of water were left in the tank after the watering? (1 mark)

**Rešitev:**

1. a) The common denominator is $v(8, 12) = 24$: $\dfrac{3}{8} + \dfrac{5}{12} = \dfrac{9}{24} + \dfrac{10}{24} = \dfrac{19}{24}$.
2. b) They used $\dfrac{2}{3}$ of the water, so $1 - \dfrac{2}{3} = \dfrac{1}{3}$ of the water was left. This is $\dfrac{1}{3} \cdot \dfrac{19}{24} = \dfrac{19}{72}$ of the capacity.
3. b) The fraction is in its lowest terms, because $19$ is a prime that does not divide $72$.
4. c) $72 = 2^3 \cdot 3^2$. The fraction in its lowest terms also has the prime $3$ in its denominator, so the decimal form is recurring.
5. c) We divide $19 : 72$: $190 : 72 = 2$, remainder $46$; $460 : 72 = 6$, remainder $28$; $280 : 72 = 3$, remainder $64$; $640 : 72 = 8$, remainder $64$. The remainder comes up again, so the digit $8$ repeats: $\dfrac{19}{72} = 0.263\overline{8}$.
6. d) $\dfrac{19}{72} \cdot 360\,\text{l} = 19 \cdot 5\,\text{l} = 95\,\text{l}$.
7. Answer: before the watering $\dfrac{19}{24}$ of the capacity was filled, after the watering $\dfrac{19}{72} = 0.263\overline{8}$ of the capacity (recurring form), which is $95$ litres of water.

**Točkovanje:** a) 1 mark for writing equivalent fractions with a common denominator, 1 mark for $\dfrac{19}{24}$; b) 1 mark for the multiplication $\dfrac{1}{3} \cdot \dfrac{19}{24}$ (or the subtraction $\dfrac{19}{24} - \dfrac{2}{3} \cdot \dfrac{19}{24}$), 1 mark for $\dfrac{19}{72}$; c) 1 mark for the justification with the factorisation of the denominator $72 = 2^3 \cdot 3^2$, 1 mark for $0.263\overline{8}$; d) 1 mark for $95$ litres.

### Oral question 1

:::premisli
What is a rational number, and why do we extend the set of integers with rational numbers?
---
A rational number is a number that we can write as a fraction $\dfrac{a}{b}$, where $a$ is an integer and $b$ a natural number. In the set of integers division does not always work, since for example the equation $3x = 1$ has no solution in $\mathbb{Z}$. In the set $\mathbb{Q}$ the sum, difference, product and quotient of two rational numbers (for the quotient with a divisor different from $0$) are again rational numbers. Every integer is also rational, so $\mathbb{N} \subset \mathbb{Z} \subset \mathbb{Q}$.
:::

### Oral question 2

:::premisli
When does a fraction in its lowest terms have a terminating decimal form? Explain and give an example.
---
A fraction in its lowest terms has a terminating decimal form exactly when the prime factorisation of its denominator contains only the primes $2$ and $5$. Then we write it as an equivalent fraction with a denominator of $10$, $100$, $1000$ …, which are products of twos and fives only, for example $\dfrac{3}{8} = \dfrac{375}{1000} = 0.375$. Conversely, a number with $k$ decimal places is equal to a fraction with the denominator $10^k = 2^k \cdot 5^k$, so the denominator of the fraction in its lowest terms divides $10^k$ and has no prime factors other than $2$ and $5$. So if the denominator contains any other prime, the decimal form is not terminating but recurring, for example $\dfrac{1}{3} = 0{,}\overline{3}$. We have to simplify the fraction before we decide, since $\dfrac{9}{15} = \dfrac{3}{5} = 0.6$ has a terminating form, although the denominator $15$ contains the factor $3$.
:::

### Oral question 3

:::premisli
Prove that between two different rational numbers there is always another rational number.
---
Let $p$ and $q$ be rational numbers with $p < q$. Their average $\dfrac{p + q}{2}$ is a rational number, because the sum and the quotient of rational numbers (with the divisor $2 \neq 0$) are again rational numbers. From $p < q$ it follows that $2p < p + q < 2q$, and after dividing by the positive number $2$ that $p < \dfrac{p + q}{2} < q$. We can repeat the procedure, so between $p$ and $q$ there are infinitely many rational numbers and there is no “next” rational number.
:::

## Drugače: Kot zgodba

Lana is training on a track beside which there are six posts labelled from $1$ to $6$. While running she divides $1 : 7$. She starts at post $1$, which is the first remainder. At each step she writes a zero after the remainder, divides by $7$, writes down the digit and runs to the new remainder:

- $10 : 7 = 1$, remainder $3$; $30 : 7 = 4$, remainder $2$; $20 : 7 = 2$, remainder $6$,
- $60 : 7 = 8$, remainder $4$; $40 : 7 = 5$, remainder $5$; $50 : 7 = 7$, remainder $1$.

She is at post $1$ again. From here on she runs the same lap and writes the same digits: $\dfrac{1}{7} = 0{,}\overline{142857}$.

There are only six posts, so sooner or later she must return to one of them, and a lap is at most six steps long. With $1 : 8$, however, after three steps she reaches the remainder $0$. This is not a post but the finish: there the run and the division end, $\dfrac{1}{8} = 0.125$.

## Drugače: Korak za korakom s številkami

Calculate $\left(\dfrac{2}{3} - \dfrac{5}{8}\right) : \dfrac{1}{4}$ and also write the result as a decimal number.

| Step | What we do | Result |
|---|---|---|
| 1 | First the calculation in brackets. The lowest common multiple of $3$ and $8$ is $24$. | $\dfrac{2}{3} = \dfrac{16}{24}$, $\dfrac{5}{8} = \dfrac{15}{24}$ |
| 2 | We subtract the numerators. | $\dfrac{16}{24} - \dfrac{15}{24} = \dfrac{1}{24}$ |
| 3 | We replace division with multiplication by the reciprocal. | $\dfrac{1}{24} \cdot \dfrac{4}{1}$ |
| 4 | We multiply and simplify by $4$. | $\dfrac{4}{24} = \dfrac{1}{6}$ |
| 5 | We divide $1 : 6$: $10 : 6 = 1$, remainder $4$; $40 : 6 = 6$, remainder $4$. The remainder comes up again, so the digit $6$ repeats. | $0.1\overline{6}$ |

The result is $\dfrac{1}{6} = 0.1\overline{6}$.

## Preveri se

? Which fraction does not belong with the others by its type of decimal form?
- $\dfrac{1}{3}$
~ $0.33$ is only a rounded form. The division $1 : 3$ never ends; the form is recurring, $0{,}\overline{3}$.
- $\dfrac{5}{12}$
~ The denominator $12$ is even, but it also contains the prime $3$, so the form is recurring: $0.41\overline{6}$.
+ $\dfrac{3}{8}$
- $\dfrac{2}{7}$
~ A long recurring block is not a different type. $\dfrac{2}{7} = 0{,}\overline{285714}$ is recurring like the others.
> $\dfrac{3}{8}$, which is in its lowest terms, has only the prime $2$ in its denominator $8 = 2 \cdot 2 \cdot 2$, so it is the only one that terminates: $0.375$. The others have $3$ or $7$ in the denominator and are recurring.

? Write the number $0{,}\overline{45}$ as a fraction in its lowest terms.
- $\dfrac{9}{20}$
~ $\dfrac{9}{20} = 0.45$, without repetition. A recurring number is not equal to a terminating one with the same digits.
- $\dfrac{1}{2}$
~ Perhaps you subtracted $100x - 10x$ as with a mixed recurring number. Here the recurring block starts immediately and has two digits, so subtract $100x - x$.
+ $\dfrac{5}{11}$
> Let $x = 0{,}\overline{45}$. The recurring block has two digits, so $100x = 45{,}\overline{45}$. We subtract $x$: $99x = 45$, so $x = \dfrac{45}{99} = \dfrac{5}{11}$.

? We increase the denominator of a positive fraction, while the numerator stays the same. What happens to its value?
- It increases.
~ Larger numbers do not mean a larger fraction. With a larger denominator the whole is divided into more, smaller pieces, while the numerator counts the same number of pieces.
+ It decreases.
- It stays the same.
~ The value stays the same only when we multiply the numerator and the denominator by the same number. Here only the denominator changes.
> With the same positive numerator the greater fraction is the one with the smaller denominator, e.g. $\dfrac{1}{5} > \dfrac{1}{8}$. So a larger denominator means a smaller value.

? Nina compares $-\dfrac{3}{4}$ and $-\dfrac{2}{3}$. (1) The common denominator is $12$. (2) $-\dfrac{3}{4} = -\dfrac{9}{12}$ and $-\dfrac{2}{3} = -\dfrac{8}{12}$. (3) Since $9 > 8$, we have $-\dfrac{3}{4} > -\dfrac{2}{3}$. Which step is wrong?
- Step (1)
~ $v(4, 3) = 12$, the step is correct.
- Step (2)
~ $\dfrac{3}{4} = \dfrac{9}{12}$ and $\dfrac{2}{3} = \dfrac{8}{12}$, the minus stays in front. The equivalent fractions are correct.
+ Step (3)
- All the steps are correct.
~ Nina compared the numbers without the minus. With negative numbers the smaller one is the one further from $0$.
> We have to compare the numerators $-9$ and $-8$. Since $-9 < -8$, we have $-\dfrac{3}{4} < -\dfrac{2}{3}$: it lies further to the left on the number line.

? In a volleyball league the teams are ranked by their proportion of wins. Team A won $11$ out of $15$ matches, team B $8$ out of $11$ and team C $13$ out of $18$. Which team is first?
+ Team A
- Team B
~ B does have the fewest defeats ($3$), but it played fewer matches. The proportion counts: $\dfrac{8}{11} = 0{,}\overline{72} < \dfrac{11}{15} = 0.7\overline{3}$.
- Team C
~ C has the most wins, but also the most matches. The proportion $\dfrac{13}{18} = 0.7\overline{2}$ is the smallest.
- All three are level.
~ To one decimal place all the proportions are indeed approximately $0.7$, but exactly they differ.
> $\dfrac{11}{15} > \dfrac{8}{11}$, because $11 \cdot 11 = 121 > 15 \cdot 8 = 120$, and $\dfrac{8}{11} > \dfrac{13}{18}$, because $8 \cdot 18 = 144 > 11 \cdot 13 = 143$. Team A is first.

? Which point on the line corresponds to the number $-\dfrac{7}{5}$?
:::risba premica
opis: A number line from −2 to 2, each unit divided into fifths, with the integers labelled. The point A lies two fifths to the left of −1, the point B two fifths to the left of 0, the point C two fifths to the right of 0, and the point D two fifths to the right of 1.
od: -2
do: 2
korak: 0,2
oznake: 1
točka: -1,4 | A | modra
točka: -0,4 | B | modra
točka: 0,4 | C | modra
točka: 1,4 | D | modra
:::
+ A
- B
~ B is $-\dfrac{2}{5}$. You have to measure off $7$ fifths, which is a whole unit and $2$ more fifths.
- C
~ C is $\dfrac{2}{5}$: both the direction and the size are wrong. A negative number lies to the left of $0$.
- D
~ D is $\dfrac{7}{5}$. The size is right, but a negative number lies to the left of $0$.
> $-\dfrac{7}{5} = -1\dfrac{2}{5}$: from $0$ we measure off $7$ fifths to the left, which is to $-1$ and two fifths further, the point A.

? (no calculator) Using distributivity calculate $\dfrac{3}{4} \cdot \dfrac{7}{9} + \dfrac{3}{4} \cdot \dfrac{2}{9}$. Enter the result as a decimal number.
= 0.75
~ 1.5 | You took the factor $\dfrac{3}{4}$ twice. With distributivity you take it out once: $\dfrac{3}{4} \cdot \left(\dfrac{7}{9} + \dfrac{2}{9}\right)$.
> $\dfrac{3}{4} \cdot \left(\dfrac{7}{9} + \dfrac{2}{9}\right) = \dfrac{3}{4} \cdot 1 = \dfrac{3}{4} = 0.75$.

? In a test Luka solved $17$ out of $20$ questions correctly. What percentage of the questions did he solve correctly?
= 85 % | 0
~ 17 | This is the number of questions, not the proportion.
~ 0.85 | This is the proportion. To get a percentage, multiply it by $100$.
> $\dfrac{17}{20} = \dfrac{85}{100} = 0.85 = 85\,\%$.

<<RACUN
vrednost: 5/8 | 0.625
vrednost: 35/100 | 7/20
vrednost: 7/20*60 | 21
vrednost: 5/6+2/9+1/6 | 11/9
vrednost: 3/7*5/8+3/7*3/8 | 3/7
vrednost: (1/2)/(1/4) | 2
vrednost: (1/4)/(1/2) | 1/2
vrednost: -1.5*4 | -6
vrednost: 3/4*7/9+3/4*2/9 | 0.75
vrednost: 17/20*100 | 85
vrednost: 7/12*100 | 58.3
vrednost: 5/4 | 1.25
vrednost: -7/5 | -1.4
resi: 999*x=135 | x | 5/37
vrednost: 135/999 | 5/37
vrednost: 5*15 | 75
vrednost: 37*2 | 74
vrednost: 3/8+5/12 | 19/24
vrednost: 1-2/3 | 1/3
vrednost: 1/3*19/24 | 19/72
vrednost: 19/24-2/3*19/24 | 19/72
vrednost: 19/72 | 0.2638889
vrednost: 19/72*360 | 95
>>

:::simboli
a | numerator of the fraction | | | integer
b | denominator of the fraction | | | natural number
c | numerator of the second fraction | | |
a', c' | numerators of the equivalent fractions with a common denominator | | |
d | denominator of the second fraction | | |
v | common denominator | | | lowest common multiple (LCM) of the denominators
p, q, r | rational numbers (order, density, laws of arithmetic operations) | | |
:::
