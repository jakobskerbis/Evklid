---
izvirnik: 193a2d9ff231
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle, before you read anything else. After a summer hailstorm, half of the roofs in a valley are damaged. The price of roof tiles rises by a third, yet more of them are sold than ever. Two years later a new brickworks starts operating. The price of roof tiles falls, and sales rise again.

Once a higher price and higher sales, the other time a lower price and higher sales. Don't buyers buy fewer roof tiles when they are more expensive? Try to explain both events with one rule.

If you cannot, you are not the only one. The solution requires two curves and the difference between a movement *along* a curve and a shift of the *whole* curve. This is the basic model of microeconomics. You will later build elasticity and consumer theory on it.

## Razlaga

We set up the model on the market for oak floorboards in one town. The price $P$ is in euros per square metre, the quantity $Q$ in square metres per week.

**Buyers: demand.** The demand function $Q_D(P)$ tells us how many boards buyers would buy at each price if everything else stays the same. When boards are more expensive, some people choose laminate, others postpone the renovation. So $Q_D$ is a decreasing function of price. This is the **law of demand**.

**Sellers: supply.** The supply function $Q_S(P)$ tells us how many boards joiners and sawmills would offer at each price. It has the same form as demand (price in, quantity out), but there are three differences:

| | Demand | Supply |
|---|---|---|
| who decides | buyers | producers |
| direction | decreasing | increasing |
| why this direction | more expensive → a substitute is preferred | more expensive → it pays to produce more |

The quantity supplied increases because at a higher price even more expensive production pays off: overtime, less efficient use of the timber, a less efficient workshop.

**Equilibrium.** We draw both curves on the same graph. By convention in economics, price is on the vertical axis and quantity on the horizontal axis. Demand slopes down, supply slopes up. They intersect at the point of **market equilibrium** $(Q^*, P^*)$, where

$$Q_D(P^*) = Q_S(P^*).$$

At the equilibrium price, every buyer who is willing to pay this price gets the good. Every seller who is willing to sell at this price sells it. Nobody has a reason to change the price.

**Out of equilibrium.** For our market, $Q_D = 1200 - 20P$ and $Q_S = -300 + 30P$:

| $P$ [€/m²] | $Q_D$ [m²] | $Q_S$ [m²] | $Q_D - Q_S$ |
|---|---|---|---|
| 20 | 800 | 300 | 500 (shortage) |
| 25 | 700 | 450 | 250 (shortage) |
| 30 | 600 | 600 | 0 |
| 35 | 500 | 750 | −250 (surplus) |

At a price above equilibrium, boards are left in the warehouse. There is **excess supply** and sellers lower their prices. Below equilibrium, buyers are left empty-handed. There is **excess demand** and the price rises.

:::premisli
The state legally caps the price of boards at $25$ €/m². Predict what will happen in the shops and how many boards will actually be sold.
---
At $25$ €/m² buyers want $700$ m², but joiners offer only $450$ m². $450$ m² will be sold, less than in equilibrium. There will be queues and a shortage of $250$ m², because the price is not allowed to rise.
:::

**Two kinds of “change”: the contrast that solves the puzzle.** On one curve only the price of this good changes. Everything else is frozen.

- **Movement along the curve.** The price of boards changes. The *quantity demanded* (or *quantity supplied*) changes. The curve stays where it is.
- **Shift of the curve.** Something other than the price of boards changes. At every price buyers want (or sellers offer) a different quantity. The whole curve shifts left or right.

What shifts which curve:

| Factor | Curve | Example on the board market |
|---|---|---|
| buyers' income | demand | higher wages → more renovations |
| price of a substitute or complement | demand | laminate more expensive → right |
| price of inputs | supply | logs more expensive → left |
| technology, number of suppliers | supply | new sawmill → right |

A shift to the **right** means more at every price (an increase), a shift to the **left** means less (a decrease). For supply, a shift to the left also appears on the graph as a shift **upwards**: for the same quantity, sellers demand a higher price.

Now the puzzle. The hailstorm shifts the *demand* for roof tiles to the right. The new equilibrium slides up along the same supply curve: price and quantity rise. The new brickworks shifts *supply* to the right. The new equilibrium slides down along the demand curve: the price falls, the quantity rises. The law of demand was never violated.

:::premisli
Buyers' incomes rise and, at the same time, a new sawmill opens. What do you know for certain about the equilibrium quantity of boards, and what about the price?
---
The quantity certainly rises, because both shifts pull to the right. About the price you know nothing: demand raises it, supply lowers it. The direction depends on which shift is larger.
:::

## Rešeni primeri

### Example 1 (easier): equilibrium on the board market

The demand for oak boards is $Q_D = 1200 - 20P$ and the supply is $Q_S = -300 + 30P$. Find the equilibrium price and quantity.

**Podatki:** $Q_D = 1200 - 20P$, $Q_S = -300 + 30P$, $P$ in €/m², $Q$ in m² per week
**Iščemo:** the equilibrium price $P^*$ and quantity $Q^*$

:::formula
$Q_D(P^*) = Q_S(P^*)$
:::

**Rešitev:**

1. Set them equal: $1200 - 20P = -300 + 30P$.
2. Collect the terms with $P$ on one side: $1500 = 50P$, so $P^* = 30$ €/m².
3. Substitute into demand: $Q^* = 1200 - 20 \cdot 30 = 600$ m².
4. Check with supply: $-300 + 30 \cdot 30 = 600$. It agrees.
5. Answer: the market is in equilibrium at $30$ €/m², and $600$ m² of boards are sold per week.

### Example 2: demand shifts

The municipality introduces a subsidy for the energy renovation of homes. At every price, buyers now want $250$ m² of boards more than before. Supply does not change. What is the new equilibrium, and how large a shortage would arise if the price stayed at the old level?

**Podatki:** new demand $Q_D = 1450 - 20P$, supply $Q_S = -300 + 30P$, old price $30$ €/m², old quantity $600$ m²
**Iščemo:** the new equilibrium $(Q^*, P^*)$ and the shortage at $30$ €/m²

:::formula
$Q_D(P^*) = Q_S(P^*)$; shortage $= Q_D - Q_S$ at the old price
:::

**Rešitev:**

1. At the old price: $Q_D = 1450 - 20 \cdot 30 = 850$, $Q_S = 600$. The shortage is $850 - 600 = 250$ m². So the price starts to rise.
2. New equilibrium: $1450 - 20P = -300 + 30P$, so $1750 = 50P$ and $P^* = 35$ €/m².
3. $Q^* = 1450 - 20 \cdot 35 = 750$ m².
4. Answer: the price rises to $35$ €/m², the quantity to $750$ m². Demand has shifted, supply has not: the growth in quantity is a movement *along* the supply curve.

### Example 3 (harder): more expensive timber

The price of logs rises. For every quantity of boards, joiners therefore demand $5$ €/m² more than before. Demand is as in Example 1. By how much does the price paid by buyers rise? Is it €$5$?

**Podatki:** $Q_D = 1200 - 20P$, old supply $Q_S = -300 + 30P$, supply shifts up by $5$ €/m², old equilibrium $P^* = 30$ €/m², $Q^* = 600$ m²
**Iščemo:** the new equilibrium and the change in price

:::formula
Supply shifts up by $5$: in $Q_S$ we replace $P$ with $P - 5$. Then $Q_D(P^*) = Q_S(P^*)$
:::

**Rešitev:**

1. A seller who receives $P$ decides as they would have done before at the price $P - 5$. So $Q_S = -300 + 30(P - 5) = -450 + 30P$.
2. Set them equal: $1200 - 20P = -450 + 30P$, so $1650 = 50P$ and $P^* = 33$ €/m².
3. $Q^* = 1200 - 20 \cdot 33 = 540$ m².
4. Change in price: $33 - 30 = 3$ €/m².
5. Answer: the price rises by only $3$ €/m², not by $5$. The remaining €$2$ is borne by the joiners, because at a higher price they would lose too many buyers. Sales fall from $600$ to $540$ m².

### Example 4: your turn

Both things happen at once: the subsidy from Example 2 ($Q_D = 1450 - 20P$) and the more expensive timber from Example 3 ($Q_S = -450 + 30P$). Find the new equilibrium.

**Podatki:** $Q_D = 1450 - 20P$, $Q_S = -450 + 30P$
**Iščemo:** $P^*$ and $Q^*$

:::formula
$Q_D(P^*) = Q_S(P^*)$
:::

**Rešitev:**

1. Set them equal: $1450 - 20P = -450 + 30P$, so $1900 = 50P$.
2. Calculate $P^*$ and $Q^*$ yourself, then check:

:::premisli
What are $P^*$ and $Q^*$? Compare with the original equilibrium $(600, 30)$.
---
$P^* = 38$ €/m² and $Q^* = 1450 - 20 \cdot 38 = 690$ m². Both shifts raise the price, so it has risen markedly. The quantity has risen because the demand shift increased it more than the supply shift reduced it.
:::

## Pogoste napake

**Confusing demand with quantity demanded.** “The price of boards rose, so demand decreased.” Wrong: a change in the price of this good is a movement along the curve, not a shift of the curve. Correct: “the quantity demanded decreased”, while demand (the whole curve) stayed the same.

**Circular reasoning.** “Demand rises, the price rises, so demand falls and the price falls again.” Here the higher price has been counted twice as a cause. Correct: the event shifts one curve, then you find the new intersection. The movement along the other curve is already included.

**“An upward shift is an increase in supply.”** When supply moves up on the graph, *less* is offered at every price. Correct: an increase means a shift to the right, a decrease a shift to the left (for supply, upwards).

**“A tax or a cost is passed on to the buyer in full.”** Example 3 shows that the price rises by only part of the cost. Correct: the split depends on the slopes of both curves.

**A conclusion about both variables when there are two shifts.** When both curves shift, one of $P$ and $Q$ is always undetermined without numbers. Correct: determine the direction of each shift separately and say what is ambiguous.

## Povzetek

- Demand $Q_D(P)$ falls with price, supply $Q_S(P)$ rises with it; both hold with other factors unchanged.
- Market equilibrium is the price $P^*$ at which $Q_D(P^*) = Q_S(P^*)$. Above it there is excess supply, below it excess demand.
- A change in the price of this good is a movement along the curve; a change in another factor shifts the curve.
- Demand to the right: $P$ and $Q$ rise. Supply to the right: $P$ falls, $Q$ rises. When both shift, one variable is undetermined.
- For linear curves you get the equilibrium by setting them equal; an upward shift of supply by $t$ means the replacement $P \to P - t$ in $Q_S$.

## Za izpit

You should be able to state:
- the definitions of the demand function $Q_D(P)$ and the supply function $Q_S(P)$ with the condition “other factors unchanged”, and the law of demand;
- the definition of market equilibrium $Q_D(P^*) = Q_S(P^*)$, what excess supply and excess demand are, and in which direction they push the price;
- the difference between a movement along the curve and a shift of the curve, and the factors that shift demand or supply;
- the direction of the change in $P^*$ and $Q^*$ when one curve shifts, and what is undetermined when both shift;
- the derivation of $P^* = \dfrac{a - c}{b + d}$ and $Q^* = \dfrac{ad + bc}{b + d}$ for linear curves, and how a cost $t$ is split between buyers and sellers.

### Task 1

On the market for wood pellets, demand is $Q_D = 2400 - 8P$ and supply is $Q_S = -600 + 12P$, where $P$ is the price in €/t and $Q$ the quantity in tonnes per week. (a) Find the equilibrium. (b) The state imposes an environmental levy of $25$ €/t on producers. Find the new equilibrium, the price that producers keep after paying the levy, the split of the levy between buyers and producers, and the state's weekly revenue. (c) On top of the levy there is a severe winter: at every price, buyers want $\Delta a$ tonnes more. How large must $\Delta a$ be for the quantity sold to return to the value from (a), and what is the price then? (d) In the situation from (c), the state caps the price at the equilibrium price from (a). How many pellets are sold, and how large is the shortage?

**Rešitev:**

1. Set them equal: $2400 - 8P = -600 + 12P$, so $3000 = 20P$ and $P^* = 150$ €/t.
2. Quantity: $Q^* = 2400 - 8 \cdot 150 = 1200$ t.
3. The levy shifts supply up by $25$: $Q_S = -600 + 12(P - 25) = -900 + 12P$.
4. For the new equilibrium, set them equal: $2400 - 8P = -900 + 12P$, so $3300 = 20P$ and $P^* = 165$ €/t.
5. Quantity: $Q^* = 2400 - 8 \cdot 165 = 1080$ t.
6. Producers keep $165 - 25 = 140$ €/t. Buyers pay $165 - 150 = 15$ €/t more, producers receive $150 - 140 = 10$ €/t less. Buyers bear $\frac{15}{25} = 0.6$ of the levy, which is exactly $\frac{d}{b + d} = \frac{12}{20}$.
7. State revenue: $25 \cdot 1080 = 27000$ euros per week.
8. For (c), supply must give $1200$ t: $-900 + 12P = 1200$, so $12P = 2100$ and $P = 175$ €/t.
9. At this price the quantity demanded must also be $1200$: $2400 + \Delta a - 8 \cdot 175 = 1200$, so $\Delta a = 1200 - 2400 + 1400 = 200$ t.
10. For (d), demand is $Q_D = 2600 - 8P$. At $P = 150$: $Q_D = 2600 - 8 \cdot 150 = 1400$ t, $Q_S = -900 + 12 \cdot 150 = 900$ t.
11. The smaller of the two quantities is sold, that is $900$ t. The shortage is $1400 - 900 = 500$ t.
12. Answer: (a) $150$ €/t and $1200$ t; (b) $165$ €/t and $1080$ t, producers keep $140$ €/t, buyers bear €$15$ and producers €$10$ of the levy, the state receives €$27000$ per week; (c) $\Delta a = 200$ t, the price is $175$ €/t; (d) $900$ t are sold, the shortage is $500$ t.

### Task 2

For the linear curves $Q_D = a - bP$ and $Q_S = c + dP$ ($b, d > 0$), derive the equilibrium price and quantity and state the conditions for both to be positive. Then derive by how much the price paid by buyers, the price kept by sellers and the quantity change when supply shifts up by $t$. Justify in which limiting cases buyers bear the whole cost and in which sellers do.

**Rešitev:**

1. Equilibrium condition: $a - bP^* = c + dP^*$. Collect the terms with $P^*$: $a - c = (b + d)P^*$, so $P^* = \dfrac{a - c}{b + d}$.
2. Substitute into demand: $Q^* = a - b\,\dfrac{a - c}{b + d} = \dfrac{a(b + d) - b(a - c)}{b + d} = \dfrac{ad + bc}{b + d}$.
3. Since $b + d > 0$, we have $P^* > 0$ if and only if $a > c$, and $Q^* > 0$ if and only if $ad + bc > 0$. The second condition matters when $c < 0$.
4. Supply shifts up by $t$: at the price $P$ the seller decides as before at $P - t$, so $Q_S = c + d(P - t)$, which means $c \to c - dt$.
5. New price: $P_1 = \dfrac{a - c + dt}{b + d}$. Buyers pay $\Delta P = P_1 - P^* = \dfrac{d}{b + d}\,t$ more.
6. Sellers keep $P_1 - t$. The change is $\Delta P - t = \dfrac{d - (b + d)}{b + d}\,t = -\dfrac{b}{b + d}\,t$.
7. The quantity moves along the demand curve: $\Delta Q = -b\,\Delta P = -\dfrac{bd}{b + d}\,t$.
8. The shares $\dfrac{d}{b + d}$ and $\dfrac{b}{b + d}$ lie between $0$ and $1$ and add up to $1$. Buyers bear the whole cost when $b \to 0$ (the quantity demanded does not respond to price) or when $d \to \infty$ (sellers offer any quantity at the same price). Sellers bear the whole cost when $b \to \infty$ or $d \to 0$.
9. Check with Example 3 ($b = 20$, $d = 30$, $t = 5$): $\Delta P = \frac{30}{50} \cdot 5 = 3$ and $\Delta Q = -\frac{20 \cdot 30}{50} \cdot 5 = -60$, which agrees with $33$ €/m² and $540$ m².

### Task 3

An analyst collects data on the coffee market: in five consecutive years the equilibrium price and the quantity sold rose every year. They conclude: “The demand curve for coffee is increasing; the law of demand does not hold here.” Justify whether the conclusion is valid. Then state precisely which combinations of curve shifts give (a) a higher price and a larger quantity, (b) a higher price and a smaller quantity, (c) an unchanged price and a larger quantity.

**Rešitev:**

1. The conclusion is not valid. The demand curve links price and quantity with other factors unchanged. The observed points are equilibria from different years, in which the other factors (income, taste, number of buyers) were changing.
2. Each observed point is the intersection for that year. If demand shifts to the right while supply stays put, the points lie on the increasing *supply* curve. So the analyst has traced out supply, not demand.
3. They could test the law of demand only with a change in price while demand stays put, that is with shifts of supply (harvest, price of inputs).
4. (a) Higher price and larger quantity: demand to the right with supply staying put; or both shifts at once, if the shift of demand to the right outweighs the shift of supply (right or left).
5. (b) Higher price and smaller quantity: supply to the left with demand staying put; or supply to the left and a sufficiently small shift of demand in either direction.
6. (c) Unchanged price and larger quantity: both curves to the right, and by the same quantity at the old price. For linear curves this means $\Delta a = \Delta c$, since $P^* = \dfrac{a - c}{b + d}$ depends only on the difference $a - c$.
7. Conclusion: from equilibrium points alone you cannot read off either curve until you know which one was shifting.

## Drugače: Na sliki

Draw a graph: the vertical axis is price, the horizontal axis quantity.

:::risba graf
opis: Graph of supply and demand on the board market. The horizontal axis shows the quantity Q from 0 to 1200 square metres, the vertical axis the price P from 0 to 60 euros. The demand line D falls from the point (0, 60) to (1200, 0). The supply line S rises from the point (0, 10) to (1200, 50). They intersect at the point X, in equilibrium at a quantity of 600 and a price of 30.
x: 0 .. 1200 | 200 | Q
y: 0 .. 60 | 10 | P
f: 60 - x/20 | modra
f: 10 + x/30 | oranžna
črta: 600; 0 -> 600; 30 -> 0; 30 | črtkano siva
točka: 600; 30
napis: 600; 32 | X | nad
napis: 1050; 10 | D | nad | modra
napis: 1050; 47 | S | nad | oranžna
podnapis: Demand D falls, supply S rises; the intersection X is the equilibrium (600, 30).
:::

- The line **D** slopes down (buyers), the line **S** slopes up (sellers). The intersection **X** is the equilibrium.
- For the subsidy from Example 2 you shift D parallel to the right. The new intersection lies higher and further to the right: $(750, 35)$.
- For the more expensive timber from Example 3 you shift S up by $5$. The new intersection lies higher and further to the left: $(540, 33)$. At the old quantity $600$ sellers would now demand $35$ €/m², but the new price does not reach that height, so the rise is smaller than $5$.

A rule for reading the graph: shift *one* line, the other stays. The new equilibrium slides along the one that stayed.

## Drugače: Uporaba v stroki

Think of an electricity exchange, where a trading firm's analyst forecasts the price for the next day every day.

- For every hour, power stations submit offers: how many megawatts and at what lowest price. The exchange ranks them from the cheapest upwards. This is the supply curve.
- Take an hour in which consumers need $1500$ MW. Hydroelectric and nuclear power stations offer $900$ MW at $10$ €/MWh, coal $400$ MW at $70$ €/MWh, gas $500$ MW at $110$ €/MWh. The first two groups give only $1300$ MW, so gas is needed too. The equilibrium price is $110$ €/MWh and applies to everyone.
- At a price of $70$ €/MWh, $200$ MW would be missing. This is excess demand, so the algorithm raises the price.

Now the wind picks up and wind turbines offer another $300$ MW almost for free. Supply shifts to the right. Without gas, $1600$ MW are available, which is enough. The price falls to $70$ €/MWh. The coal-fired power station has not changed anything; the market around it has changed.

The same calculation of the intersection is made by a stock exchange in the opening auction and by the treasury when it sells treasury bills.

## Drugače: Bolj natančno

General linear curves: $Q_D = a - bP$, $Q_S = c + dP$, where $b, d > 0$. The equilibrium is

$$P^* = \frac{a - c}{b + d}, \qquad Q^* = \frac{ad + bc}{b + d}.$$

A shift of demand by $\Delta a$ changes the price by $\dfrac{\Delta a}{b + d}$. An upward shift of supply by $t$ (that is, $c \to c - dt$) changes the price by $\dfrac{d}{b + d}\,t$. For $b = 20$ and $d = 30$ this is $\dfrac{30}{50} \cdot 5 = 3$, as in Example 3. Buyers bear the share $\dfrac{d}{b+d}$ of the cost. It is larger when demand is less sensitive to price (small $b$). This is an introduction to elasticity.

## Preveri se

? Which statement about market equilibrium is correct?
- In equilibrium the price is the lowest possible.
~ Equilibrium is not the lowest price, but the one at which the two quantities match.
+ In equilibrium the quantity that buyers want to buy equals the quantity that sellers want to sell.
- In equilibrium the curves no longer shift.
~ The curves shift with every change in incomes, costs or technology. Equilibrium is only the intersection of the current curves.
> Equilibrium is defined by $Q_D(P^*) = Q_S(P^*)$; at this price there is neither a surplus nor a shortage.

? On the market for handmade chairs, $Q_D = 500 - 10P$ and $Q_S = 100 + 10P$. What is the equilibrium price?
- $25$
~ This is $500 / 20$: you forgot that $100$ has to be moved to the left-hand side.
+ $20$
- $30$
~ This is $600 / 20$: the term $100$ was added instead of subtracted.
> $500 - 10P = 100 + 10P$ gives $400 = 20P$, so $P^* = 20$ and $Q^* = 300$.

? A student solves a problem: “The price of timber falls. (1) Timber is an input for making wardrobes. (2) So the demand curve for wardrobes shifts to the right. (3) The price of wardrobes rises.” Where is the error?
- In step (1)
~ Timber is indeed an input; this step is correct.
+ In step (2)
- There is no error.
~ A cheaper input affects producers, not buyers, so the error comes before the conclusion about the price.
> A cheaper input shifts the *supply* of wardrobes to the right. The result: the price of wardrobes falls, the quantity rises.

? Compare two events on the brick market: (I) the price of bricks rises; (II) the price of cement, which is used together with bricks in building, rises. What is true of the demand curve for bricks?
- In both (I) and (II) it shifts to the left.
~ In (I) the price of bricks themselves changes, which is a movement along the curve, not a shift of the curve.
+ In (I) there is a movement along the curve, in (II) the curve shifts to the left.
- In (I) it shifts to the left, in (II) it stays where it is.
~ Just the opposite: a good's own price does not shift the curve, but the price of a complement does.
> Cement and bricks are complements. More expensive cement means less building and fewer bricks at every price.

? Joinery workshops buy computer-controlled milling machines on a large scale, which make kitchens cheaper to produce. What happens on the market for kitchens if nothing else changes?
- Price and quantity rise.
~ That would happen if demand increased. Technology affects supply.
- The price falls, and the quantity falls too.
~ A shift of supply to the right with unchanged demand increases the quantity sold.
+ The price falls, the quantity sold rises.
> Better technology shifts supply to the right. The equilibrium slides down along the demand curve: a lower price, a larger quantity.

:::simboli
Q_D | quantity demanded (demand function) | Q_D = a - bP | m^2/week | a decreasing function of price
Q_S | quantity supplied (supply function) | Q_S = c + dP | m^2/week | an increasing function of price
Q | quantity | | m^2/week | Q* equilibrium quantity
P | price | | €/m^2 | P* equilibrium price
a | quantity demanded at price 0 | | m^2/week
b | slope of demand (fall in quantity per €1 of price) | | | b > 0
c | quantity supplied at price 0 | | m^2/week | may be negative
d | slope of supply (rise in quantity per €1 of price) | | | d > 0
:::
