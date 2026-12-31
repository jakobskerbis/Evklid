---
izvirnik: 4f319c828b46
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Eight bands compete at a festival. Each plays one duel against every other, the audience chooses the winner, and there are no draws. The results can be quite confusing: band A beats B, B beats C, and C beats A. There may be no best band at all.

And yet something surprising is true. At **every** such festival, whatever the results, there is a band that can say to every other band: “We beat you, or we beat somebody who beat you.” Such a band is called a **king** of the tournament.

It sounds too good to be true. But the proof is short if you look at the right band: the one with **the most wins**. This is the extremal principle. Out of finitely many possibilities you choose the largest or the smallest. Then you show: if the claim were not true, there would be an even more extreme possibility, which is impossible.

## Razlaga

**One tournament, four bands.** Let us start with specific results. Each pair of bands has played one duel, $\frac{4 \cdot 3}{2} = 6$ duels altogether:

| band | beat | wins |
|---|---|---|
| A | B, C | $2$ |
| B | C, D | $2$ |
| C | D | $1$ |
| D | A | $1$ |

No band beat all the others. Let us take a band with the most wins, say A, and check all the others. A beat B and C directly. It lost to D, but A beat B and B beat D. So A has a win over every band, either directly or in two steps: A is a king.

:::premisli
Would either of the bands with the fewest wins, C or D, also be a king? Predict, then check in the table.
---
D is a king: it beat A, and A beat B and C. C is not a king: it beat only D, and D did not beat B. So the fewest wins sometimes works and sometimes does not. The only reliable choice is the one for which the proof always works: the most wins.
:::

**From the example to the proof.** Let band X have the most wins, $m$. Suppose X is not a king. Then there is a band Y that X does not reach even in two steps. So X did not beat Y, and since there are no draws, Y beat X. Moreover, none of the $m$ bands that X beat has beaten Y, so Y beat all of these. So Y has at least $m + 1$ wins, more than X. This contradicts the choice of X. So X is a king.

**The general recipe.** The extremal principle always has the same three steps:

1. Choose an extreme object: the largest element, the point with the most edges, the longest path, the smallest solution. It must exist, so check that there are finitely many possibilities.
2. Assume that the claim is not true for it.
3. From this, build an object that is even more extreme. This contradicts the choice in step 1.

In the simulation below, “Degrees of the vertices of a graph”, add edges by clicking two points until every point has at least three edges (the number in a point tells you how many it has). Then find the longest path, that is, a sequence of connected points without repetition. Notice that all the neighbours of its end point are already on the path.

**Infinite descent.** In the previous lesson a strictly decreasing monovariant that is a non-negative integer guaranteed that a procedure ends. Infinite descent is the same idea turned into a proof that something **does not exist**. A sequence of positive integers cannot strictly decrease for ever. If from every solution of a problem you can build a smaller one, there is no solution.

A nice example comes from music. In equal temperament an octave is divided into $12$ equal semitones. Each semitone multiplies the frequency by the same factor $f$, and after $12$ semitones the frequency doubles. A tritone spans $6$ semitones, half an octave. If you go up a tritone twice in succession, you get an octave, so $f^6 \cdot f^6 = 2$ and a tritone multiplies the frequency by $\sqrt{2}$. The note a tritone above $440\,\mathrm{Hz}$ has a frequency of about $440 \cdot 1.4142 \approx 622.25\,\mathrm{Hz}$. A perfect fifth has the frequency ratio $3 : 2$, a ratio of two integers. Does the tritone have one too?

Suppose that $\sqrt{2} = \frac{p}{q}$ for positive integers $p$ and $q$. Out of all such expressions we choose the one with the smallest $p$. We square and get the equation $p^2 = 2q^2$. The right-hand side is even, but the square of an odd number is odd, so $p$ is even: $p = 2r$. We substitute and get $4r^2 = 2q^2$, so the equation $q^2 = 2r^2$. Now we also have $\sqrt{2} = \frac{q}{r}$, with $q < p$, because $q = \frac{p}{\sqrt{2}}$. We have found an expression with a smaller numerator, which contradicts the choice. The tritone in equal temperament does not have an integer ratio.

:::premisli
Try the same proof for $\sqrt{4} = \frac{p}{q}$. Where does the descent stop, and why?
---
We get the equation $p^2 = 4q^2$, so $p$ is even, $p = 2r$. We substitute and get the equation $4r^2 = 4q^2$, so $r = q$. The fraction $\frac{q}{r}$ is now equal to $1$, not $\sqrt{4}$, so we have not obtained a new expression with a smaller numerator. We learn nothing about whether $q$ is even. The descent stops in the very first step, which is as it should be: $\sqrt{4} = \frac{2}{1}$ really is a fraction.
:::

## Rešeni primeri

### Example 1 (easier): loudspeakers in a circle

Around a dance floor stand $12$ loudspeakers in a circle. The sound engineer has set the volumes so that the volume of each loudspeaker equals the average of the volumes of its two neighbours. Prove that all the loudspeakers are set equally loud.

**Podatki:** $12$ loudspeakers in a circle, volumes $g_1, g_2, \dots, g_{12}$; each is the average of its two neighbours
**Iščemo:** a proof that all the volumes are equal

:::formula
The condition for every $i$ (indices round the circle, $g_0 = g_{12}$ and $g_{13} = g_1$): $g_i = \frac{g_{i-1} + g_{i+1}}{2}$. The extreme object: the loudspeaker with the greatest volume $M$.
:::

**Rešitev:**

1. There are finitely many volumes, so one of them is the greatest. Let $M = g_i$.
2. Both neighbours have a volume of at most $M$. Their average equals $M$ only if both are equal to $M$. If one were smaller, the average would be smaller than $M$.
3. So the neighbours are also set to $M$. Because the neighbour now also has the volume $M$, the same conclusion holds for it: its next neighbour also has the volume $M$.
4. Step by step we go round the circle and reach all $12$ loudspeakers.
5. Answer: all the loudspeakers have the volume $M$, so they are equally loud.

### Example 2: duets at a music camp

There are $12$ musicians at a music camp. Each has played a duet with at least $3$ others. Prove that some of the musicians, at least $4$, can sit in a circle so that each has played a duet with both neighbours.

**Podatki:** $12$ musicians; each has played a duet with at least $3$ others
**Iščemo:** a circle of at least $4$ musicians in which each has played with both neighbours

:::formula
The extreme object: the longest path $v_1, v_2, \dots, v_k$. All the neighbours of the endpoint $v_1$ lie on this path.
:::

**Rešitev:**

1. We draw the musicians as points and a duet as an edge. The degree of a point is the number of its edges, here at least $3$.
2. A path is a sequence of different points in which consecutive points are connected. There are finitely many points, so there are also finitely many paths, and one is the longest: $v_1, v_2, \dots, v_k$.
3. Every neighbour of the point $v_1$ lies on the path. If one did not, we would add it before $v_1$ and get a longer path.
4. The point $v_1$ has at least $3$ different neighbours among $v_2, \dots, v_k$. Their indices are different and at least $2$, so the largest of them is at least $4$. Let us call it $j$.
5. The musicians $v_1, v_2, \dots, v_j$ sit in a circle in this order. Consecutive ones are connected along the path, and the last one, $v_j$, is a neighbour of the first one, $v_1$. In a graph such a closed ring of points is a cycle.
6. Answer: there are $j \ge 4$ musicians in the circle and each has played with both neighbours.

### Example 3 (harder): descent with remainders on division by $3$

Are there positive integers $x$, $y$ and $z$ for which the equation $x^2 + y^2 = 3z^2$ holds?

**Podatki:** the equation $x^2 + y^2 = 3z^2$; $x, y, z$ positive integers
**Iščemo:** whether a solution exists

:::formula
The square of an integer leaves the remainder $0$ or $1$ when divided by $3$. The extreme object: the solution with the smallest $z$.
:::

**Rešitev:**

1. Why only $0$ or $1$: a number of the form $3t$ has the square $9t^2$, and a number of the form $3t \pm 1$ has the square $9t^2 \pm 6t + 1$, which leaves the remainder $1$.
2. Suppose that solutions exist, and take the one with the smallest $z$.
3. The right-hand side $3z^2$ is divisible by $3$. The remainders of $x^2$ and $y^2$ are $0$ or $1$, and the sum of the remainders is divisible by $3$ only if both are $0$. So $x$ and $y$ are divisible by $3$: $x = 3a$, $y = 3b$.
4. We substitute: $9a^2 + 9b^2 = 3z^2$, so the equation $z^2 = 3(a^2 + b^2)$ holds. $z^2$ is also divisible by $3$, so by step 1 $z$ is divisible by $3$: $z = 3c$.
5. We substitute this too: $9c^2 = 3(a^2 + b^2)$, so the equation $a^2 + b^2 = 3c^2$ holds.
6. The numbers $a$, $b$, $c$ are positive integers and solve the same equation, with $c = \frac{z}{3} < z$. This contradicts the choice of the smallest $z$.
7. Answer: there are no positive integer solutions. The only integer solution is $x = y = z = 0$.

### Example 4: your turn

Prove that the equation $x^3 + 2y^3 = 4z^3$ has no solution in positive integers.

**Podatki:** the equation $x^3 + 2y^3 = 4z^3$; $x, y, z$ positive integers
**Iščemo:** a proof that there is no solution

:::formula
The cube of an odd number is odd. The extreme object: the solution with the smallest $z$.
:::

**Rešitev:**

1. Suppose that a solution exists, and take the one with the smallest $z$.
2. From the equation $x^3 = 4z^3 - 2y^3$ we see that $x^3$ is even, so $x$ is even: $x = 2a$. We substitute: $8a^3 + 2y^3 = 4z^3$, and after dividing by $2$ we get the equation $4a^3 + y^3 = 2z^3$.
3. Now $y^3$ is even, so $y = 2b$. We substitute: $4a^3 + 8b^3 = 2z^3$, and after dividing by $2$ we get the equation $2a^3 + 4b^3 = z^3$.
4. Do the last two steps yourself: what follows for $z$, and how does the proof end?

:::premisli
What follows for $z$, and where is the contradiction?
---
$z^3$ is even, so $z = 2c$. From $2a^3 + 4b^3 = 8c^3$, after dividing by $2$, we get the equation $a^3 + 2b^3 = 4c^3$. The triple $a$, $b$, $c$ is again a solution in positive integers, with $c = \frac{z}{2} < z$. This contradicts the choice of the smallest $z$, so there is no solution.
:::

## Pogoste napake

- **An extreme in an infinite set.** “Take the smallest positive rational number” or “the largest number in the interval $(0, 1)$”: there are none. Before choosing, always check that there are finitely many possibilities or that you are dealing with positive integers.
- **The wrong extreme.** For the king of a tournament, the band with the fewest wins does not always work (in the table above C is not a king). Choose an extreme for which the assumption “the claim is not true” creates an even more extreme object.
- **“There is only one extreme.”** There can be several bands with the most wins. The proof must work for whichever one is chosen.
- **Descent without a real decrease.** The new solution must again be positive and strictly smaller. For $\sqrt{4}$ the new fraction $\frac{q}{r}$ is no longer equal to $\sqrt{4}$, and for $x^2 + y^2 = 3z^2$ the triple $0, 0, 0$ turns into itself. That is why we require positive solutions.
- **“The longest path goes through all the points.”** Not necessarily. We use only the fact that it cannot be extended, so all the neighbours of an endpoint are on it.

## Povzetek

- Extremal principle: choose the largest or smallest object, assume that the claim is not true for it, and build an even more extreme one.
- The largest and the smallest element exist in a finite non-empty set, the smallest also in every non-empty set of positive integers, but not necessarily in an infinite set of real or rational numbers.
- King of a tournament: a band with the most wins beats every other directly or in two steps.
- The longest path in a graph: all the neighbours of an endpoint lie on the path. If every point has degree at least $d \ge 2$, there is a cycle with at least $d + 1$ points.
- Infinite descent: from every positive integer solution build a strictly smaller one, so there is no solution. Examples: $\sqrt{2}$ is not a fraction, $x^2 + y^2 = 3z^2$ and $x^3 + 2y^3 = 4z^3$ have no positive solutions.

## Drugače: Z analogijo

**The lowest key of a piano.** A piano has $88$ keys. You play a melody that goes down by at least a semitone with every note. Sooner or later you reach the lowest key and cannot go further. If somebody claims that their melody on the piano goes down for ever, you do not believe them, even without hearing it. Infinite descent is like this: the positive integers are like the keys, and the lowest is $1$.

**Where the analogy limps.** There are finitely many keys but infinitely many positive integers. You still cannot go down for ever, because at the bottom there is the limit $1$.

## Drugače: Bolj natančno

**The well-ordering principle.** Every non-empty set of natural numbers has a smallest element. This principle is equivalent to mathematical induction. A proof with a smallest counterexample is just induction written differently: if the claim failed somewhere, you take the smallest $n$ for which it fails, and with the smaller cases, where it still holds, you show that it also holds for $n$.

**When an extreme exists.** A finite non-empty set of real numbers has a largest and a smallest element. A non-empty set of positive integers always has a smallest element, but not necessarily a largest. In the interval $(0, 1)$ there is neither a largest nor a smallest number.

## Preveri se

? In the proof that every tournament without draws has a king, what is the extreme object that we choose?
- A band that beat all the others.
~ There may be no such band: in the cycle A beats B, B beats C, C beats A, none beats all the others.
- A band with the fewest wins.
~ It does not always work: in the table from the explanation C has the fewest wins but is not a king.
+ Any band with the most wins.
- The only band with the most wins.
~ There can be several bands with the most wins. The proof works for any of them and does not need uniqueness.
> If a band with the most wins were not a king, a band that it does not reach would have more wins than it.

? Put the steps of the proof that $\sqrt{2}$ is not a fraction in the correct order.
1. Suppose that $\sqrt{2} = \frac{p}{q}$, and choose the expression with the smallest $p$.
2. By squaring we get the equation $p^2 = 2q^2$, so $p$ is even.
3. We write $p = 2r$ and get the equation $q^2 = 2r^2$.
4. So $\sqrt{2} = \frac{q}{r}$ and $q < p$.
5. This contradicts the choice of the smallest $p$.
> First the choice of the extreme object, then the steps that give a smaller numerator, and finally the contradiction with the choice.

? What happens to the claim about the king if we also allow drawn duels in the tournament?
- It stays true, the proof is the same.
~ The proof uses the step “X did not beat Y, so Y beat X”. With draws this step no longer holds.
+ It can fail: if all the duels are drawn, no band has beaten any other.
- The king is then the band with the fewest draws.
~ The number of draws does not replace wins. If all the results are draws, there is no king at all.
> Without draws somebody wins every duel. Only for this reason does “Y beat X” follow from “X did not beat Y”.

? There are $8$ bands at a festival, and each plays one duel against every other, without draws. What is the smallest number of wins that a band with the most wins definitely has?
= 4 | 0.1
~ 3.5 | This is the average $\frac{28}{8}$. The number of wins is an integer and the largest number is at least the average, so at least $4$.
~ 3 | If all of them had at most $3$ wins, there would be at most $24$ wins, but there are $28$ duels.
~ 28 | This is the number of all the duels, not of the wins of one band.
> There are $\frac{8 \cdot 7}{2} = 28$ duels, and each gives one win. The average is $3.5$, and the largest number of wins is at least the average and an integer, so at least $4$. It is possible for four bands to have $4$ wins each and four to have $3$ each.

? At a camp each musician has played a duet with at least $4$ others. The proof with the longest path from Example 2 again gives a circle in which each has played with both neighbours. What is the smallest number of musicians that are definitely in this circle?
= 5
~ 4 | The endpoint has at least $4$ neighbours with indices from $2$ onwards, so the largest index is at least $5$, not $4$.
> The endpoint $v_1$ of the longest path has at least $4$ neighbours, all on the path with different indices from $2$ onwards. The largest is at least $5$, so the circle $v_1, \dots, v_j$ contains at least $5$ musicians.

<<RACUN
vrednost: 4*3/2 | 6
vrednost: 2+2+1+1 | 6
vrednost: 440*sqrt(2) | 622.25
enako: (2*r)^2 | 4*r^2
enako: 9*t^2+6*t+1 | (3*t+1)^2
enako: 9*t^2-6*t+1 | (3*t-1)^2
enako: (3*a)^2+(3*b)^2 | 9*(a^2+b^2)
enako: (2*a)^3 | 8*a^3
enako: (2*b)^3 | 8*b^3
enako: (2*c)^3 | 8*c^3
enako: (3*c)^2 | 9*c^2
vrednost: 8*7/2 | 28
vrednost: 28/8 | 3.5
vrednost: 4*4+4*3 | 28
vrednost: 8*3 | 24
>>

:::simboli
g_i | volume of the $i$-th loudspeaker | g_i = \frac{g_{i-1} + g_{i+1}}{2} | | the condition from Example 1
g_{i-1}, g_{i+1} | volumes of the two neighbours | | |
M | greatest volume | | |
v_1, v_k | endpoints of the longest path | | |
i | number of the loudspeaker | | |
g_0, g_{12} | volume of the twelfth loudspeaker | | | $g_0$ and $g_{12}$ are the same loudspeaker
g_1, g_{13} | volume of the first loudspeaker | | | $g_{13}$ and $g_1$ are the same loudspeaker
v_2 | second point of the longest path | | |
z | third unknown in the equation | | |
:::
